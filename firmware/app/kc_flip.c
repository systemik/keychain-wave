/* FLIP fluid simulation, see kc_flip.h and ANALYSIS.md section 8.
 * Fixed point, because the CH32V203 has no FPU and software float is far too slow. Numbers are Q8.24; positions and lengths are in grid cells (not metres). */
#include "kc_flip.h"

#define NX 17                      /* fNumX: 15 visible columns + 2 walls */
#define NY 18                      /* fNumY: 16 visible rows + 2 walls    */
#define NC (NX * NY)
#define NP 140                     /* particles */

typedef int32_t q24;
#define Q(x)   ((q24)((x) * 16777216.0 + ((x) < 0 ? -0.5 : 0.5)))     /* constants only */
#define ONE    (1 << 24)
#define HALF   (1 << 23)

#define CELL   0.045               /* cell size, metres */
#define R      (0.019 / CELL)      /* particle radius, cells */
#define DT     0.016
#define FLIP_RATIO      0.9
#define OVER_RELAX      1.9
#define PRESSURE_ITERS  8
#define SEPARATE_ITERS  1
#define WALL_BOUNCE     (-0.9)

enum { FLUID = 0, AIR = 1, SOLID = 2 };

static q24 u[NC], v[NC], du[NC], dv[NC], prev_u[NC], prev_v[NC], density[NC];
static uint8_t open_cell[NC];      /* s[] of the reference: 0 = wall, 1 = inside */
static uint8_t cell_type[NC];
static q24 pos[2 * NP], vel[2 * NP];
static q24 rest_density;
static uint8_t first_cell[NC + 1], cell_ids[NP];      /* NP < 256 */

static inline q24 mul(q24 a, q24 b) { return (q24)(((int64_t)a * b) >> 24); }
static inline int mini(int a, int b) { return a < b ? a : b; }
static inline int maxi(int a, int b) { return a > b ? a : b; }
static inline int clampi(int x, int lo, int hi) { return x < lo ? lo : (x > hi ? hi : x); }

static void zero(q24 *a, int n) { for (int i = 0; i < n; i++) a[i] = 0; }
static void copy(q24 *d, const q24 *src, int n) { for (int i = 0; i < n; i++) d[i] = src[i]; }

/* 1 / w as Q16 for w in [0.5, 128): about 15 significant bits, one hardware division. */
static inline uint32_t reciprocal(q24 w) { return 0xFFFFFFFFu / ((uint32_t)w >> 8); }
static inline q24 scale16(q24 a, uint32_t r) { return (q24)(((int64_t)a * r) >> 16); }

static uint32_t isqrt(uint32_t x)
{
    uint32_t r = 0, bit = 1u << 30;
    while (bit > x) bit >>= 2;
    for (; bit; bit >>= 2) {
        if (x >= r + bit) { x -= r + bit; r = (r >> 1) + bit; }
        else r >>= 1;
    }
    return r;
}

void kc_flip_init(void)
{
    for (int i = 0; i < NX; i++)
        for (int j = 0; j < NY; j++)
            open_cell[i * NY + j] = !(i == 0 || i == NX - 1 || j == 0 || j == NY - 1);
    zero(u, NC); zero(v, NC); zero(prev_u, NC); zero(prev_v, NC);
    zero(du, NC); zero(dv, NC); zero(density, NC); zero(vel, 2 * NP);

    /* hexagonal lattice, filled column by column from the left ("dam break") */
    int n = 0;
    for (int i = 0; i < NX && n < NP; i++)
        for (int j = 0; j < NY && n < NP; j++) {
            q24 x = Q(1 + R) + Q(2 * R) * i + ((j & 1) ? Q(R) : 0);
            q24 y = Q(1 + R) + Q(0.8660254 * 2 * R) * j;
            if (x < Q(NX - 1 - R) && y < Q(NY - 1 - R)) {
                pos[2 * n] = x;
                pos[2 * n + 1] = y;
                n++;
            }
        }
    rest_density = 0;
}

static void wall_clamp_axis(int axis, q24 max)
{
    for (int i = axis; i < 2 * NP; i += 2) {
        if (pos[i] <= Q(1 + R)) { vel[i] = mul(vel[i], Q(WALL_BOUNCE)); pos[i] = Q(1 + R); }
        else if (pos[i] > max)  { vel[i] = mul(vel[i], Q(WALL_BOUNCE)); pos[i] = max; }
    }
}

static void wall_clamp(void)
{
    wall_clamp_axis(0, Q(NX - 1 - R));
    wall_clamp_axis(1, Q(NY - 1 - R));
}

static void integrate(q24 dvx, q24 dvy)
{
    for (int i = 0; i < 2 * NP; i += 2) {
        vel[i]     += dvx;
        vel[i + 1] += dvy;
        pos[i]     += mul(vel[i], Q(DT / CELL));
        pos[i + 1] += mul(vel[i + 1], Q(DT / CELL));
    }
    wall_clamp();
}

static int cell_of(const q24 *p)
{
    return clampi(p[0] >> 24, 0, NX - 1) * NY + clampi(p[1] >> 24, 0, NY - 1);
}

static void push_apart(int iters)
{
    for (int c = 0; c <= NC; c++) first_cell[c] = 0;
    for (int i = 0; i < NP; i++) first_cell[cell_of(&pos[2 * i])]++;
    for (int c = 1; c <= NC; c++) first_cell[c] = (uint8_t)(first_cell[c] + first_cell[c - 1]);
    for (int i = 0; i < NP; i++) cell_ids[--first_cell[cell_of(&pos[2 * i])]] = (uint8_t)i;

    const q24 min_dist = Q(2 * R), min_dist2 = Q(4 * R * R);
    for (int it = 0; it < iters; it++)
        for (int i = 0; i < NP; i++) {
            q24 px = pos[2 * i], py = pos[2 * i + 1];
            int pxi = px >> 24, pyi = py >> 24;
            int x0 = maxi(pxi - 1, 0), y0 = maxi(pyi - 1, 0);
            int x1 = mini(pxi + 1, NX - 1), y1 = mini(pyi + 1, NY - 1);
            for (int xi = x0; xi <= x1; xi++) {
                /* cells y0..y1 of a column are consecutive, so are their particles */
                int k = first_cell[xi * NY + y0], end = first_cell[xi * NY + y1 + 1];
                for (; k < end; k++) {
                    int id = cell_ids[k];
                    if (id == i) continue;
                    q24 dx = pos[2 * id] - px, dy = pos[2 * id + 1] - py;
                    if (dx > min_dist || dx < -min_dist || dy > min_dist || dy < -min_dist) continue;
                    q24 d2 = mul(dx, dx) + mul(dy, dy);
                    if (d2 > min_dist2 || d2 == 0) continue;
                    /* sc = (min_dist - d) / (2 d), with d and sc in Q15 */
                    uint32_t d = isqrt((uint32_t)d2 << 6);
                    int32_t sc = ((int32_t)(((uint32_t)min_dist << 6) / d) - (1 << 15)) / 2;
                    dx = (q24)(((int64_t)dx * sc) >> 15);
                    dy = (q24)(((int64_t)dy * sc) >> 15);
                    pos[2 * i] -= dx;      pos[2 * i + 1] -= dy;
                    pos[2 * id] += dx;     pos[2 * id + 1] += dy;
                }
            }
        }
    wall_clamp();
}

/* Bilinear weights of a particle on the grid shifted by (ox, oy): cells nr[], weights w[]. */
static void weights(const q24 *p, q24 ox, q24 oy, int nr[4], q24 w[4])
{
    q24 x = clampi(p[0], ONE, (NX - 1) * ONE) - ox, y = clampi(p[1], ONE, (NY - 1) * ONE) - oy;
    int x0 = mini(x >> 24, NX - 2), y0 = mini(y >> 24, NY - 2);
    int x1 = mini(x0 + 1, NX - 2), y1 = mini(y0 + 1, NY - 2);
    q24 tx = x - x0 * ONE, ty = y - y0 * ONE;
    w[2] = mul(tx, ty);
    w[1] = tx - w[2];                       /* tx * (1 - ty) */
    w[3] = ty - w[2];                       /* (1 - tx) * ty */
    w[0] = ONE - tx - w[3];                 /* the four always add up to exactly 1 */
    nr[0] = x0 * NY + y0; nr[1] = x1 * NY + y0; nr[2] = x1 * NY + y1; nr[3] = x0 * NY + y1;
}

static void particles_to_grid(void)
{
    copy(prev_u, u, NC); copy(prev_v, v, NC);
    zero(du, NC); zero(dv, NC); zero(u, NC); zero(v, NC);
    for (int c = 0; c < NC; c++) cell_type[c] = open_cell[c] ? AIR : SOLID;
    for (int i = 0; i < NP; i++) {
        int c = cell_of(&pos[2 * i]);
        if (cell_type[c] == AIR) cell_type[c] = FLUID;
    }

    for (int comp = 0; comp < 2; comp++) {
        q24 *f = comp ? v : u, *d = comp ? dv : du;
        for (int i = 0; i < NP; i++) {
            int nr[4];
            q24 w[4], pv = vel[2 * i + comp];
            weights(&pos[2 * i], comp ? HALF : 0, comp ? 0 : HALF, nr, w);
            for (int k = 0; k < 4; k++) { f[nr[k]] += mul(pv, w[k]); d[nr[k]] += w[k]; }
        }
        for (int c = 0; c < NC; c++) {
            q24 a = f[c], w = d[c];
            if (w <= 0) continue;
            while (w < HALF) { w <<= 1; a *= 2; }       /* |a| <= speed * w: no overflow */
            f[c] = scale16(a, reciprocal(w));
        }
    }

    for (int i = 0; i < NX; i++)                        /* restore velocities on solid faces */
        for (int j = 0; j < NY; j++) {
            int c = i * NY + j;
            int solid = cell_type[c] == SOLID;
            if (solid || (i > 0 && cell_type[c - NY] == SOLID)) u[c] = prev_u[c];
            if (solid || (j > 0 && cell_type[c - 1] == SOLID)) v[c] = prev_v[c];
        }
}

static void grid_to_particles(void)
{
    for (int comp = 0; comp < 2; comp++) {
        const q24 *f = comp ? v : u, *pf = comp ? prev_v : prev_u;
        int off = comp ? 1 : NY;
        for (int i = 0; i < NP; i++) {
            int nr[4];
            q24 w[4], sum = 0, pic = 0, corr = 0;
            weights(&pos[2 * i], comp ? HALF : 0, comp ? 0 : HALF, nr, w);
            for (int k = 0; k < 4; k++) {
                int c = nr[k];
                if (cell_type[c] == AIR && cell_type[c - off] == AIR) continue;
                sum += w[k];
                pic += mul(w[k], f[c]);
                corr += mul(w[k], f[c] - pf[c]);
            }
            if (sum <= 0) continue;
            if (sum != ONE) {
                while (sum < HALF) { sum <<= 1; pic *= 2; corr *= 2; }
                uint32_t r = reciprocal(sum);
                pic = scale16(pic, r);
                corr = scale16(corr, r);
            }
            q24 flip = vel[2 * i + comp] + corr;
            vel[2 * i + comp] = flip + mul(pic - flip, Q(1 - FLIP_RATIO));
        }
    }
}

static void update_density(void)
{
    zero(density, NC);
    for (int i = 0; i < NP; i++) {
        int nr[4];
        q24 w[4];
        weights(&pos[2 * i], HALF, HALF, nr, w);
        for (int k = 0; k < 4; k++) density[nr[k]] += w[k];
    }
    if (rest_density == 0) {         /* computed once after each kc_flip_init() */
        int fluid = 0;
        int64_t sum = 0;
        for (int c = 0; c < NC; c++)
            if (cell_type[c] == FLUID) { sum += density[c]; fluid++; }
        /* The original sums in 32 bits (range +-128). With ~120 fluid cells the sum wraps negative,
         * so rest_density <= 0 and drift compensation stays off, which gives the original's look. */
        sum = (int32_t)(uint32_t)sum;
        if (fluid > 0) rest_density = (q24)(sum / fluid);
    }
}

static void solve_incompressibility(int iters)
{
    static const q24 RELAX[5] = { 0, Q(OVER_RELAX), Q(OVER_RELAX / 2), Q(OVER_RELAX / 3), Q(OVER_RELAX / 4) };
    copy(prev_u, u, NC); copy(prev_v, v, NC);
    for (int it = 0; it < iters; it++)
        for (int i = 1; i < NX - 1; i++)
            for (int j = 1; j < NY - 1; j++) {
                int c = i * NY + j;
                if (cell_type[c] != FLUID) continue;
                int left = c - NY, right = c + NY, bottom = c - 1, top = c + 1;
                int n = open_cell[left] + open_cell[right] + open_cell[bottom] + open_cell[top];
                q24 div = u[right] - u[c] + v[top] - v[c];
                if (rest_density > 0 && density[c] > rest_density)      /* drift compensation, k = 1 */
                    div -= density[c] - rest_density;
                q24 p = mul(-div, RELAX[n]);
                if (open_cell[left])   u[c] -= p;
                if (open_cell[right])  u[right] += p;
                if (open_cell[bottom]) v[c] -= p;
                if (open_cell[top])    v[top] += p;
            }
}

void kc_flip_prime(void)
{
    particles_to_grid();
    update_density();
}

void kc_flip_step(float gx, float gy)
{
    integrate((q24)(gx * (float)(DT * 16777216.0)), (q24)(gy * (float)(DT * 16777216.0)));
    push_apart(SEPARATE_ITERS);
    particles_to_grid();
    update_density();
    solve_incompressibility(PRESSURE_ITERS);
    grid_to_particles();
}

void kc_flip_render(uint8_t fb[KC_PIXELS])
{
    for (int i = 1; i <= KC_W; i++)
        for (int j = 1; j <= KC_H; j++)
            fb[(i - 1) * KC_H + (j - 1)] = cell_type[i * NY + j] == FLUID;
}

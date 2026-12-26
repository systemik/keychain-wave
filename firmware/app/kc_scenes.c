/* SAND, PONG and MAZE scenes, see kc_scenes.h. */
#include "kc_scenes.h"

#define PX(x, y) fb[(x) * KC_H + (y)]

static uint32_t rng_state = 0x1D872B41u;

void kc_scenes_seed(uint32_t noise)
{
    rng_state = (rng_state ^ noise) * 1664525u + 1013904223u;
    if (rng_state == 0) rng_state = 1;                  /* xorshift must not be 0 */
}

static uint32_t rnd(uint32_t n)                         /* 0 .. n-1 */
{
    rng_state ^= rng_state << 13;
    rng_state ^= rng_state >> 17;
    rng_state ^= rng_state << 5;
    return (rng_state >> 8) % n;
}

static void clear(uint8_t fb[KC_PIXELS])
{
    for (int i = 0; i < KC_PIXELS; i++) fb[i] = 0;
}

static float clampf(float v, float lo, float hi) { return v < lo ? lo : (v > hi ? hi : v); }

/* ---- SAND ------------------------------------------------------------------------------
 * The frame buffer itself is the sand grid, so this scene needs almost no RAM. */
#define SAND_MID_LEVEL (KC_W * KC_H / 2)    /* grains at rest that fill half of the screen */

static bool sand_draining;
static int8_t sand_source, sand_target;     /* column of the pouring stream, where it moves to */
static uint8_t sand_hole;                   /* half width of the drain */
static uint8_t sand_tick;

void kc_sand_init(uint8_t fb[KC_PIXELS])
{
    clear(fb);
    sand_draining = false;
    sand_source = sand_target = KC_W / 2;
    sand_hole = 1;
    sand_tick = 0;
}

void kc_sand_step(uint8_t fb[KC_PIXELS])
{
    int moved = 0, resting = 0;

    if (sand_draining)                                  /* grains above the hole leave */
        for (int x = KC_W / 2 - sand_hole; x <= KC_W / 2 + sand_hole; x++)
            if (x >= 0 && x < KC_W && PX(x, 0)) { PX(x, 0) = 0; moved++; }

    for (int y = 1; y < KC_H; y++) {                    /* bottom to top: one cell per frame */
        int flip = (int)rnd(2);                         /* no left/right bias */
        for (int i = 0; i < KC_W; i++) {
            int x = flip ? KC_W - 1 - i : i;
            if (!PX(x, y)) continue;
            int to = -1;
            if (!PX(x, y - 1)) to = x;
            else {
                int side = rnd(2) ? 1 : -1;
                for (int k = 0; k < 2 && to < 0; k++, side = -side)
                    if (x + side >= 0 && x + side < KC_W && !PX(x + side, y) && !PX(x + side, y - 1))
                        to = x + side;
            }
            if (to < 0) { resting++; continue; }
            PX(x, y) = 0;
            PX(to, y - 1) = 1;
            moved++;
        }
    }
    for (int x = 0; x < KC_W; x++) resting += PX(x, 0);

    sand_tick++;
    if (sand_draining) {
        if (moved) return;
        if (resting) sand_hole++;                       /* slopes are stable: open wider */
        else kc_sand_init(fb);                          /* empty: pour again */
        return;
    }
    if (resting >= SAND_MID_LEVEL) { sand_draining = true; return; }
    if (sand_tick % 4 == 0) {                           /* the stream wanders */
        if (sand_source == sand_target) sand_target = (int8_t)rnd(KC_W);
        else sand_source = (int8_t)(sand_source + (sand_target > sand_source ? 1 : -1));
    }
    if (sand_tick % 4 != 3) PX(sand_source, KC_H - 1) = 1;
}

/* ---- PONG ------------------------------------------------------------------------------ */
#define PONG_YOU_W       4
#define PONG_CPU_W       3
#define PONG_WIN_SCORE   5
#define PONG_SPEED       0.34f              /* pixels per frame, about 1.6 s to cross */
#define PONG_SPEED_MAX   0.60f
#define PONG_CPU_SPEED   0.17f              /* slower than an angled ball: it can be beaten */
#define PONG_TILT_GAIN   1.7f               /* about 30 degrees reaches the edges */
#define PONG_SCORE_FRAMES 28
#define PONG_END_FRAMES   75

static float pong_x, pong_y, pong_vx, pong_vy, pong_you_x, pong_cpu_x;
static uint8_t pong_you, pong_cpu, pong_pause;

static const uint8_t DIGITS[6][5] = {       /* 3x5, top row first, bit 2 = left */
    { 7, 5, 5, 5, 7 }, { 2, 6, 2, 2, 7 }, { 7, 1, 7, 4, 7 },
    { 7, 1, 7, 1, 7 }, { 5, 5, 7, 1, 1 }, { 7, 4, 7, 1, 7 },
};

static void pong_serve(bool to_you)
{
    pong_x = (KC_W - 1) / 2.0f;
    pong_y = (KC_H - 1) / 2.0f;
    pong_vx = 0.08f + 0.04f * (float)rnd(4);
    if (rnd(2)) pong_vx = -pong_vx;
    pong_vy = to_you ? -PONG_SPEED : PONG_SPEED;
}

static void draw_digit(uint8_t fb[KC_PIXELS], int d, int x0, int y_top)
{
    for (int r = 0; r < 5; r++)
        for (int c = 0; c < 3; c++)
            if (DIGITS[d][r] >> (2 - c) & 1) PX(x0 + c, y_top - r) = 1;
}

static void pong_draw(uint8_t fb[KC_PIXELS])
{
    clear(fb);
    if (pong_pause) {                       /* score: CPU above the net, you below */
        bool on = (pong_pause / 6) & 1;     /* the winner's score blinks */
        for (int x = 0; x < KC_W; x += 2) PX(x, 7) = 1;
        if (pong_cpu < PONG_WIN_SCORE || on) draw_digit(fb, pong_cpu, 6, 13);
        if (pong_you < PONG_WIN_SCORE || on) draw_digit(fb, pong_you, 6, 5);
        return;
    }
    for (int i = 0; i < PONG_YOU_W; i++) PX((int)(pong_you_x + 0.5f) + i, 0) = 1;
    for (int i = 0; i < PONG_CPU_W; i++) PX((int)(pong_cpu_x + 0.5f) + i, KC_H - 1) = 1;
    int y = (int)(clampf(pong_y, 0.0f, KC_H - 1) + 0.5f);
    PX((int)(pong_x + 0.5f), y) = 1;
}

void kc_pong_init(uint8_t fb[KC_PIXELS])
{
    pong_you = pong_cpu = pong_pause = 0;
    pong_you_x = (KC_W - PONG_YOU_W) / 2.0f;
    pong_cpu_x = (KC_W - PONG_CPU_W) / 2.0f;
    pong_serve(true);
    pong_draw(fb);
}

/* Ball at a paddle: returns true and sends it back, angled by where it hit. */
static bool pong_hit(float paddle, int width)
{
    float half = width / 2.0f;
    float off = (pong_x - (paddle + half - 0.5f)) / (half + 0.5f);      /* -1 .. 1 on the paddle */
    if (off < -1.0f || off > 1.0f) return false;
    pong_vx = clampf(off * 0.34f + ((float)rnd(7) - 3.0f) * 0.02f, -0.38f, 0.38f);
    pong_vy = clampf(-pong_vy * 1.08f, -PONG_SPEED_MAX, PONG_SPEED_MAX);
    return true;
}

static void pong_point(uint8_t *score, bool serve_to_you)
{
    (*score)++;
    pong_pause = *score >= PONG_WIN_SCORE ? PONG_END_FRAMES : PONG_SCORE_FRAMES;
    pong_serve(serve_to_you);
}

void kc_pong_step(uint8_t fb[KC_PIXELS], float gx)
{
    const float you_max = KC_W - PONG_YOU_W, cpu_max = KC_W - PONG_CPU_W;

    /* tilt sets the paddle position; moving half way per frame hides hand tremor */
    float target = clampf(you_max / 2.0f + gx * PONG_TILT_GAIN, 0.0f, you_max);
    pong_you_x += (target - pong_you_x) * 0.5f;

    if (pong_pause) {
        if (--pong_pause == 0 && (pong_you >= PONG_WIN_SCORE || pong_cpu >= PONG_WIN_SCORE))
            pong_you = pong_cpu = 0;                    /* new game */
        pong_draw(fb);
        return;
    }

    if (pong_vy > 0.0f) {                               /* CPU follows the ball coming to it */
        float d = pong_x - (PONG_CPU_W - 1) / 2.0f - pong_cpu_x;
        pong_cpu_x = clampf(pong_cpu_x + clampf(d, -PONG_CPU_SPEED, PONG_CPU_SPEED), 0.0f, cpu_max);
    }

    pong_x += pong_vx;
    pong_y += pong_vy;
    if (pong_x < 0.0f)        { pong_x = -pong_x; pong_vx = -pong_vx; }
    if (pong_x > KC_W - 1)    { pong_x = 2 * (KC_W - 1) - pong_x; pong_vx = -pong_vx; }

    if (pong_vy < 0.0f && pong_y <= 1.0f) {
        if (pong_y > 0.0f && pong_hit(pong_you_x, PONG_YOU_W)) pong_y = 1.0f;
        else if (pong_y < -0.5f) pong_point(&pong_cpu, true);
    } else if (pong_vy > 0.0f && pong_y >= KC_H - 2) {
        if (pong_y < KC_H - 1 && pong_hit(pong_cpu_x, PONG_CPU_W)) pong_y = KC_H - 2;
        else if (pong_y > KC_H - 0.5f) pong_point(&pong_you, false);
    }
    pong_draw(fb);
}

/* ---- MAZE ------------------------------------------------------------------------------
 * 7x7 cells at odd coordinates, walls between them: 15x15 pixels, y = 15 is outside. */
#define MAZE_N            7
#define MAZE_SIZE         (2 * MAZE_N + 1)
#define MAZE_MIN_TILT     1.5f              /* about 12 degrees from flat */
#define MAZE_FRAMES_PER_STEP 3              /* ball speed: one pixel per 120 ms */

static uint16_t maze_walls[KC_H];
static int8_t maze_x, maze_y;
static uint8_t maze_tick, maze_wipe;
static uint16_t mazes_solved;

static bool maze_free(int x, int y)
{
    return x >= 0 && x < KC_W && y >= 0 && y < KC_H && !(maze_walls[y] >> x & 1);
}

static void maze_open(int x, int y) { maze_walls[y] &= (uint16_t)~(1u << x); }

static void maze_generate(void)             /* depth-first: exactly one path between two cells */
{
    static const int8_t DX[4] = { 1, 0, -1, 0 }, DY[4] = { 0, 1, 0, -1 };
    uint8_t path[MAZE_N * MAZE_N];
    int n = 0;

    for (int y = 0; y < KC_H; y++) maze_walls[y] = y < MAZE_SIZE ? (1u << MAZE_SIZE) - 1u : 0;
    maze_open(1, 1);
    path[n++] = 0;
    while (n) {
        int cx = path[n - 1] % MAZE_N, cy = path[n - 1] / MAZE_N, d = (int)rnd(4), k;
        for (k = 0; k < 4; k++, d = (d + 1) & 3) {
            int nx = cx + DX[d], ny = cy + DY[d];
            if (nx < 0 || nx >= MAZE_N || ny < 0 || ny >= MAZE_N) continue;
            if (maze_free(2 * nx + 1, 2 * ny + 1)) continue;            /* already visited */
            maze_open(2 * cx + 1 + DX[d], 2 * cy + 1 + DY[d]);
            maze_open(2 * nx + 1, 2 * ny + 1);
            path[n++] = (uint8_t)(ny * MAZE_N + nx);
            break;
        }
        if (k == 4) n--;                                                /* dead end: go back */
    }
    maze_open(MAZE_SIZE - 2, MAZE_SIZE - 1);                            /* exit, top right */
    maze_x = maze_y = 1;
    maze_tick = maze_wipe = 0;
}

static void maze_draw(uint8_t fb[KC_PIXELS])
{
    for (int x = 0; x < KC_W; x++)
        for (int y = 0; y < KC_H; y++)
            PX(x, y) = (maze_walls[y] >> x & 1) || y >= KC_H - maze_wipe;
    if (maze_tick % 6 < 4) PX(maze_x, maze_y) = 1;                      /* blinking ball */
}

void kc_maze_init(uint8_t fb[KC_PIXELS])
{
    maze_generate();
    maze_draw(fb);
}

void kc_maze_step(uint8_t fb[KC_PIXELS], float gx, float gy)
{
    maze_tick++;
    if (maze_wipe) {                                    /* solved: fill the screen, new maze */
        if (++maze_wipe > KC_H) maze_generate();
    } else if (maze_tick % MAZE_FRAMES_PER_STEP == 0) {
        /* roll along the stronger axis of gravity, or along the other one if that is blocked */
        float ax = gx < 0.0f ? -gx : gx, ay = gy < 0.0f ? -gy : gy;
        int sx = ax < MAZE_MIN_TILT ? 0 : (gx > 0.0f ? 1 : -1);
        int sy = ay < MAZE_MIN_TILT ? 0 : (gy > 0.0f ? 1 : -1);
        bool can_x = sx && maze_free(maze_x + sx, maze_y);
        bool can_y = sy && maze_free(maze_x, maze_y + sy);
        if (can_x && (ax >= ay || !can_y)) maze_x = (int8_t)(maze_x + sx);
        else if (can_y) maze_y = (int8_t)(maze_y + sy);
        if (maze_y >= MAZE_SIZE) { mazes_solved++; maze_wipe = 1; }
    }
    maze_draw(fb);
}

kc_scenes_status_t kc_scenes_status(void)
{
    kc_scenes_status_t s = { sand_draining, pong_you, pong_cpu, pong_x, pong_y, pong_you_x,
                             maze_x, maze_y, mazes_solved, maze_walls };
    return s;
}

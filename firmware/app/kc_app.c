/* Portable key-chain application. Section and quirk numbers in comments refer to ANALYSIS.md, the
 * specification of the original firmware. No libc needed. */
#include "kc_app.h"
#include "kc_flip.h"
#include "kc_scenes.h"

#if defined(__GNUC__)
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wunused-variable"
#pragma GCC diagnostic ignored "-Wunused-const-variable"
#endif
#include "../port/keychain_data.h"
#if defined(__GNUC__)
#pragma GCC diagnostic pop
#endif

/* ---- tunables (section 15.2: keep identical for the same feel) ------------------------- */
#define ACCEL_SCALE        0.35f    /* gravity units per raw count (~7.3 per g) */
#define MOTION_THRESHOLD   4.0f     /* d1/d2 above this = moving */
#define GAME_THRESHOLD     1.2f     /* PONG/MAZE: d2 above this (~10 degrees) = playing */
#define SUSTAINED_MOTION_MS 179     /* moving for longer than this resets the idle timer */
#define IDLE_SLEEP_MS      9999     /* idle_ms above this = sleep (or heart crumble) */
#define IDLE_SLEEP_NEW_MS  29999    /* same for SAND, PONG and MAZE */
/* Shake gesture. A stroke is a deviation from the average gravity, not a change between two samples
 * like in the original, so the force needed does not depend on the scene's frame rate. */
#define SHAKE_THRESHOLD    5.8f     /* ~0.8 g away from the average = stroke */
#define SHAKE_AVERAGE_MS   250.0f   /* time constant of that average */
#define SHAKE_WINDOW_MS    2500
#define SHAKE_MAX_GAP_MS   550
#define SHAKE_MIN_GAP_MS   60
#define SHAKE_LOCKOUT_MS   1000     /* ignore shakes after a scene change... */
#define SHAKE_CALM_MS      300      /* ...and until the shaking has stopped for this long */
#define HEART_FRAME_MS     50
#define LOVE_FRAME_MS      40
#define LOVE_LETTER_MS     1099     /* timer +40 per frame, next letter above this */
#define CRUMBLE_SLEEP_MS   2499     /* fx_timer +50 per frame, sleep above this */
#define SETTINGS_MAGIC     0x464C4950u
#define HEART_MAX_PARTICLES 120

typedef struct { float x, y, vx, vy; uint8_t px, py, delay; } heart_particle_t;

static uint8_t fb[KC_PIXELS];
static int mode;
static bool sleeping;

/* motion tracking (section 6) */
static float last_gx, last_gy, ref_gx, ref_gy, cur_gx, cur_gy;
static uint32_t prev_ms, last_activity_ms, idle_ms, moving_ms;
static uint8_t shake_count;
static float shake_dx, shake_dy, avg_gx, avg_gy;
static uint32_t shake_last, shake_start, shake_lockout_until;

/* HEART (section 9) */
static heart_particle_t hp[HEART_MAX_PARTICLES];
static int hp_count;
static uint8_t fx_state;
static uint32_t heart_frame, fx_timer;

/* LOVE (section 10.1) */
static uint32_t love_timer;
static uint8_t love_letter;

static float absf(float x) { return x < 0.0f ? -x : x; }

/* ---- drawing ---------------------------------------------------------------------------- */
static void clear(void)
{
    for (int i = 0; i < KC_PIXELS; i++) fb[i] = 0;
}

static void set_px(int x, int y)
{
    if (x >= 0 && x < KC_W && y >= 0 && y < KC_H) fb[x * KC_H + y] = 1;
}

/* Bitmap rows: row 0 = top (y = 15), bit (14 - x) = column x (section 10.2). */
static void draw_bitmap(const uint16_t rows[KC_H])
{
    for (int r = 0; r < KC_H; r++)
        for (int x = 0; x < KC_W; x++)
            if (rows[r] >> (14 - x) & 1) set_px(x, KC_H - 1 - r);
}

/* "ERR" is 15x7 and drawn rotated 180 degrees at y = 4..10 (section 10.5). */
static void draw_err(void)
{
    for (int r = 0; r < 7; r++)
        for (int c = 0; c < KC_W; c++)
            if (BMP_ERR[r] >> (14 - c) & 1) set_px(14 - c, 4 + r);
}

static void show(void) { hal_display(fb); }

/* ---- settings (section 7.4) ------------------------------------------------------------- */
static int load_mode(void)
{
    uint32_t w[3];
    if (hal_nvm_read(w) && w[0] == SETTINGS_MAGIC && w[1] < KC_MODE_COUNT && w[2] == ~w[1]) return (int)w[1];
    return KC_MODE_WATER;
}

static void save_mode(int m)
{
    uint32_t w[3] = { SETTINGS_MAGIC, (uint32_t)m, ~(uint32_t)m };
    hal_nvm_write(w);
}

/* ---- motion helpers ------------------------------------------------------------------- */
static void read_accel(float *gx, float *gy)
{
    int16_t x = 0, y = 0;
    hal_accel_read(&x, &y);
    *gx = (float)x * ACCEL_SCALE;
    *gy = (float)(-y) * ACCEL_SCALE;
}

static void activity_reset(void)
{
    last_activity_ms = hal_millis();
    ref_gx = last_gx;
    ref_gy = last_gy;
    idle_ms = 0;
    moving_ms = 0;
}

static void shake_reset(void)
{
    shake_count = 0;
    shake_dx = shake_dy = 0.0f;
    shake_start = shake_last = 0;
}

static void go_to_sleep(void)
{
    clear();
    show();
    sleeping = true;
    hal_enter_sleep();           /* firmware: does not return */
}

/* ---- HEART -------------------------------------------------------------------------- */
static void heart_init(void)
{
    hp_count = 0;
    for (int r = 0; r < KC_H; r++)              /* row-major, top row first */
        for (int x = 0; x < KC_W; x++)
            if ((BMP_HEART_SMALL[r] >> (14 - x) & 1) && hp_count < HEART_MAX_PARTICLES) {
                heart_particle_t *p = &hp[hp_count++];
                p->px = (uint8_t)x;
                p->py = (uint8_t)(KC_H - 1 - r);
                p->x = p->px + 0.5f;
                p->y = p->py + 0.5f;
                p->vx = p->vy = 0.0f;
                p->delay = 0;
            }
    fx_state = 0;
    heart_frame = 0;
    fx_timer = 0;
    activity_reset();
}

static void heart_render_particles(void)
{
    clear();
    for (int k = 0; k < hp_count; k++) {
        /* drawn one pixel right and up of the bitmap heart, like the original (quirk 8) */
        int x = (int)(hp[k].x + 0.5f), y = (int)(hp[k].y + 0.5f);
        x = x < 0 ? 0 : (x > KC_W - 1 ? KC_W - 1 : x);
        y = y < 0 ? 0 : (y > KC_H - 1 ? KC_H - 1 : y);
        fb[x * KC_H + y] = 1;
    }
    show();
}

static void crumble_start(void)
{
    for (int k = 0; k < hp_count; k++) {        /* deterministic scatter (section 9.2) */
        heart_particle_t *p = &hp[k];
        p->delay = (uint8_t)((p->py * 5 + p->px * 3 + k * 7) % 18);
        p->vx = (float)(((p->px * 11 + k * 37 + p->py * 17) & 31) - 16) * 0.008f;
        p->vy = -(0.055f + 0.008f * (float)((k + p->px) & 7));
        p->x = p->px + 0.5f;
        p->y = p->py + 0.5f;
    }
    fx_state = 1;
    fx_timer = 0;
}

static void reassemble_start(void)
{
    for (int k = 0; k < hp_count; k++) {
        hp[k].delay = (uint8_t)((hp_count - k) & 7);
        hp[k].vx = hp[k].vy = 0.0f;
    }
    fx_state = 2;
    fx_timer = 0;
}

static uint32_t heart_frame_step(float d1)
{
    if (d1 > MOTION_THRESHOLD && fx_state == 1) reassemble_start();

    if (fx_state == 0) {                         /* heartbeat: big 2, small 3, big 2, small 29 */
        uint32_t c = heart_frame++ % 36;
        clear();
        draw_bitmap((c <= 1 || (c >= 5 && c <= 6)) ? BMP_HEART_BIG : BMP_HEART_SMALL);
        show();
        if (d1 <= MOTION_THRESHOLD && idle_ms > IDLE_SLEEP_MS) crumble_start();
        return HEART_FRAME_MS;
    }

    if (fx_state == 1) {                         /* crumble like sand */
        for (int k = 0; k < hp_count; k++) {
            heart_particle_t *p = &hp[k];
            if (p->delay) { p->delay--; continue; }
            p->vy -= 0.035f;
            p->x += p->vx;
            p->y += p->vy;
            if (p->x < 0.0f)  { p->x = 0.0f;  p->vx = -p->vx * 0.35f; }
            if (p->x > 14.0f) { p->x = 14.0f; p->vx = -p->vx * 0.35f; }
            if (p->y < 0.0f)  { p->y = 0.0f;  p->vy = 0.0f; p->vx *= 0.7f; }
        }
        heart_render_particles();
        fx_timer += HEART_FRAME_MS;
        if (fx_timer > CRUMBLE_SLEEP_MS) { go_to_sleep(); return 0; }
        return HEART_FRAME_MS;
    }

    /* fx_state == 2: particles fly back to their place */
    int arrived = 0;
    for (int k = 0; k < hp_count; k++) {
        heart_particle_t *p = &hp[k];
        if (p->delay) { p->delay--; continue; }
        float tx = p->px + 0.5f, ty = p->py + 0.5f;
        if (absf(tx - p->x) < 0.12f && absf(ty - p->y) < 0.12f) { p->x = tx; p->y = ty; arrived++; }
        else { p->x += (tx - p->x) * 0.38f; p->y += (ty - p->y) * 0.38f; }
    }
    heart_render_particles();
    if (arrived >= hp_count) { fx_state = 0; heart_frame = 0; fx_timer = 0; activity_reset(); }
    return HEART_FRAME_MS;
}

/* ---- LOVE --------------------------------------------------------------------------- */
static void love_start(void)
{
    love_letter = 0;
    love_timer = 0;
    clear();
    draw_bitmap(LOVE_LETTERS[0]);
    show();
}

static uint32_t love_frame_step(void)
{
    if (idle_ms > IDLE_SLEEP_MS) { go_to_sleep(); return 0; }
    love_timer += LOVE_FRAME_MS;
    if (love_timer > LOVE_LETTER_MS) { love_timer = 0; love_letter = (love_letter + 1) & 3; }
    clear();
    draw_bitmap(LOVE_LETTERS[love_letter]);
    show();
    return LOVE_FRAME_MS;
}

/* ---- WATER -------------------------------------------------------------------------- */
static uint32_t water_frame_step(float gx, float gy)
{
    if (idle_ms > IDLE_SLEEP_MS) { go_to_sleep(); return 0; }
    kc_flip_step(gx, gy);
    kc_flip_render(fb);
    show();
    return 0;
}

/* ---- SAND, PONG, MAZE (kc_scenes.c) --------------------------------------------------- */
static uint32_t idle_limit(void)
{
    return mode >= KC_MODE_SAND ? IDLE_SLEEP_NEW_MS : IDLE_SLEEP_MS;
}

static void scene_start(void)
{
    kc_scenes_seed(hal_millis());
    if (mode == KC_MODE_SAND) kc_sand_init(fb);
    else if (mode == KC_MODE_PONG) kc_pong_init(fb);
    else kc_maze_init(fb);
    show();
}

static uint32_t scene_frame_step(float gx, float gy)
{
    if (idle_ms > idle_limit()) { go_to_sleep(); return 0; }
    if (mode == KC_MODE_SAND) kc_sand_step(fb);
    else if (mode == KC_MODE_PONG) kc_pong_step(fb, gx);
    else kc_maze_step(fb, gx, gy);
    show();
    return KC_SCENE_FRAME_MS;
}

/* ---- modes: WATER -> LOVE -> HEART -> SAND -> PONG -> MAZE -> WATER ------------------- */
static void next_mode(void)
{
    switch (mode) {
    case KC_MODE_WATER: mode = KC_MODE_LOVE;  love_start();   break;
    case KC_MODE_LOVE:  mode = KC_MODE_HEART; heart_init();   break;
    case KC_MODE_MAZE:  mode = KC_MODE_WATER; kc_flip_init(); break;
    case KC_MODE_HEART: mode = KC_MODE_SAND;  scene_start();  break;
    default:            mode++;               scene_start();  break;   /* SAND, PONG */
    }
    shake_lockout_until = hal_millis() + SHAKE_LOCKOUT_MS;
    shake_reset();
    activity_reset();
    if (load_mode() != mode) save_mode(mode);
}

/* ---- public API -------------------------------------------------------------------- */
bool kc_init(void)
{
    sleeping = false;
    prev_ms = last_activity_ms = idle_ms = moving_ms = 0;
    shake_reset();
    shake_lockout_until = 0;
    clear();

    kc_flip_init();
    if (!hal_accel_init()) {
        clear();
        draw_err();
        show();
        return false;
    }
    kc_flip_prime();
    read_accel(&last_gx, &last_gy);
    ref_gx = cur_gx = avg_gx = last_gx;
    ref_gy = cur_gy = avg_gy = last_gy;

    mode = load_mode();
    switch (mode) {
    case KC_MODE_HEART: heart_init(); break;
    case KC_MODE_WATER: kc_flip_init(); kc_flip_prime(); activity_reset(); break;
    case KC_MODE_LOVE:  love_start(); break;
    default:            scene_start(); break;
    }
    return true;
}

uint32_t kc_step(void)
{
    if (sleeping) return 0;

    float gx, gy;
    read_accel(&gx, &gy);
    cur_gx = gx; cur_gy = gy;
    float dx = gx - last_gx, dy = gy - last_gy;
    float d1 = absf(dx) + absf(dy);                         /* change since last sample */
    float d2 = absf(gx - ref_gx) + absf(gy - ref_gy);       /* change since last activity */
    uint32_t now = hal_millis();
    uint32_t dt = now - prev_ms;
    prev_ms = now;
    last_gx = gx; last_gy = gy;
    kc_scenes_seed((uint32_t)(int32_t)(gx * 64.0f) ^ ((uint32_t)(int32_t)(gy * 64.0f) << 12));

    /* 6.1 activity / idle tracking */
    bool game = mode == KC_MODE_PONG || mode == KC_MODE_MAZE;   /* played with gentle tilts */
    if (d1 > MOTION_THRESHOLD || d2 > (game ? GAME_THRESHOLD : MOTION_THRESHOLD)) {
        if (moving_ms <= SUSTAINED_MOTION_MS) moving_ms += dt ? dt : 1;
        if (moving_ms > SUSTAINED_MOTION_MS) activity_reset();
        else idle_ms = now - last_activity_ms;
    } else {
        moving_ms = 0;
        idle_ms = now - last_activity_ms;
    }

    /* 6.2 shake gesture: alternating strokes, see SHAKE_THRESHOLD */
    float k = (float)dt / (SHAKE_AVERAGE_MS + (float)dt);
    avg_gx += (gx - avg_gx) * k;
    avg_gy += (gy - avg_gy) * k;
    float sx = gx - avg_gx, sy = gy - avg_gy, force2 = sx * sx + sy * sy;
    bool stroke = force2 >= SHAKE_THRESHOLD * SHAKE_THRESHOLD;

    if ((int32_t)(shake_lockout_until - now) > 0) {
        shake_reset();
        if (stroke && (int32_t)(shake_lockout_until - now) < SHAKE_CALM_MS)
            shake_lockout_until = now + SHAKE_CALM_MS;          /* still the same shake */
    } else {
        if (shake_count && now - shake_start > SHAKE_WINDOW_MS) shake_reset();
        if (stroke) {
            if (shake_count == 0 || now - shake_last > SHAKE_MAX_GAP_MS) {
                shake_start = shake_last = now;
                shake_count = 1;
                shake_dx = sx; shake_dy = sy;
            } else if (now - shake_last >= SHAKE_MIN_GAP_MS) {
                float dot = sx * shake_dx + sy * shake_dy;
                float n2 = shake_dx * shake_dx + shake_dy * shake_dy;
                if (dot < 0.0f && dot * dot >= 0.25f * force2 * n2) {   /* reversed, > 120 deg */
                    shake_count++;
                    shake_dx = sx; shake_dy = sy;
                    shake_last = now;
                }
            }
        }
        if (shake_count >= KC_SHAKE_JOLTS) {
            next_mode();
            return 0;
        }
    }

    /* 6.3 per-mode frame */
    switch (mode) {
    case KC_MODE_HEART: return heart_frame_step(d1);
    case KC_MODE_WATER: return water_frame_step(gx, gy);
    case KC_MODE_LOVE:  return love_frame_step();
    default:            return scene_frame_step(gx, gy);
    }
}

kc_status_t kc_status(void)
{
    kc_status_t s = { mode, sleeping, idle_ms, idle_limit(), shake_count, fx_state, cur_gx, cur_gy };
    return s;
}

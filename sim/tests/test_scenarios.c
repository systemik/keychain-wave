/* Scenario tests for the portable key-chain application (firmware/app) running on the
 * simulated HAL. The scenarios and expected values come from emulating the ORIGINAL firmware
 * (tools/sim_firmware.py, ANALYSIS.md section 16.1), so a pass means the rewrite behaves like
 * the original. Deliberate differences: a shake needs 4 strokes instead of 6 (so scene changes
 * come earlier), and SAND, PONG and MAZE are new. Build: see sim/README.md. Exit code 0 = all checks passed. */
#include <math.h>
#include <stdio.h>
#include <string.h>
#include "sim_hal.h"
#include "kc_scenes.h"
#include "../../firmware/port/keychain_data.h"

static int failures, checks;

static void check(int ok, const char *what, double got, double lo, double hi)
{
    checks++;
    if (!ok) failures++;
    printf("  [%s] %-52s %9.3f  (expected %.3f .. %.3f)\n", ok ? "PASS" : "FAIL", what, got, lo, hi);
}

static void check_range(const char *what, double got, double lo, double hi)
{
    check(got >= lo && got <= hi, what, got, lo, hi);
}

static int lit(void)
{
    int n = 0;
    for (int i = 0; i < KC_PIXELS; i++) n += g_sim.fb[i];
    return n;
}

static int column_height(int x)
{
    int n = 0;
    for (int y = 0; y < KC_H; y++) n += g_sim.fb[x * KC_H + y];
    return n;
}

static int row_count(int y)
{
    int n = 0;
    for (int x = 0; x < KC_W; x++) n += g_sim.fb[x * KC_H + y];
    return n;
}

static void print_frame(const char *title)
{
    printf("  -- %s (t=%.2f s, %d LEDs lit)\n", title, g_sim.now_ms / 1000.0, lit());
    for (int y = KC_H - 1; y >= 0; y--) {
        printf("     ");
        for (int x = 0; x < KC_W; x++) putchar(g_sim.fb[x * KC_H + y] ? '#' : '.');
        putchar('\n');
    }
}

/* ---- scenario driver ------------------------------------------------------------------ */
typedef struct {
    double mode_change[8]; int mode_to[8]; int n_mode;
    double sleep_t;
    double heart_state_t[3];        /* first time each heart state was entered after t0 */
    double letter_change[16]; int n_letter;
    double big_heart_start[16]; int n_big;
} events_t;

static int is_big_heart(void)       /* frame equals the big heart bitmap */
{
    for (int r = 0; r < KC_H; r++)
        for (int x = 0; x < KC_W; x++)
            if (g_sim.fb[x * KC_H + (KC_H - 1 - r)] != (BMP_HEART_BIG[r] >> (14 - x) & 1)) return 0;
    return 1;
}

/* Runs until t_end (s), applying shakes at the given times; calls `input` every 10 ms. */
static void run(events_t *ev, double t_end, const double *shakes, int n_shakes,
                void (*input)(double t))
{
    memset(ev, 0, sizeof *ev);
    ev->sleep_t = -1;
    for (int i = 0; i < 3; i++) ev->heart_state_t[i] = -1;
    int last_mode = kc_status().mode, last_state = 0, was_big = 0;
    uint8_t last_fb[KC_PIXELS];
    memcpy(last_fb, g_sim.fb, sizeof last_fb);
    int si = 0;
    for (uint32_t t = g_sim.now_ms; t < (uint32_t)(t_end * 1000); t += 10) {
        double ts = t / 1000.0;
        if (si < n_shakes && ts >= shakes[si]) { sim_shake(); si++; }
        if (input) input(ts);
        sim_run_until(t + 10);
        kc_status_t s = kc_status();
        if (g_sim.asleep) { if (ev->sleep_t < 0) ev->sleep_t = g_sim.now_ms / 1000.0; break; }
        if (s.mode != last_mode && ev->n_mode < 8) {
            ev->mode_change[ev->n_mode] = ts; ev->mode_to[ev->n_mode++] = s.mode; last_mode = s.mode;
        }
        if (s.mode == KC_MODE_HEART) {
            if (s.heart_state != last_state && ev->heart_state_t[s.heart_state] < 0)
                ev->heart_state_t[s.heart_state] = ts;
            last_state = s.heart_state;
            int big = s.heart_state == 0 && is_big_heart();
            if (big && !was_big && ev->n_big < 16) ev->big_heart_start[ev->n_big++] = ts;
            was_big = big;
        }
        if (s.mode == KC_MODE_LOVE && memcmp(last_fb, g_sim.fb, sizeof last_fb) && ev->n_letter < 16)
            ev->letter_change[ev->n_letter++] = ts;
        memcpy(last_fb, g_sim.fb, sizeof last_fb);
    }
}

static void upright(double t) { (void)t; g_sim.roll_deg = 0; g_sim.pitch_deg = 0; }
static void tilt_3_to_4(double t) { g_sim.roll_deg = (t >= 3 && t < 4) ? 45 : 0; }
static void jolt_at_18_6(double t) { g_sim.roll_deg = (t >= 18.6 && t < 19.2) ? 53 : 0; }

static void power_on(void)
{
    g_sim.accel_present = true;
    sim_init();
    upright(0);
}

/* ---- tests -------------------------------------------------------------------------------- */
static void test_idle_water(void)
{
    events_t ev;
    puts("\n== idle: WATER, device upright and still");
    power_on();
    run(&ev, 5.0, NULL, 0, upright);
    print_frame("water at rest");
    check_range("LEDs lit at rest", lit(), 70, 95);
    int full = 0;
    for (int y = 0; y < KC_H; y++) full += row_count(y) == KC_W;
    check_range("full rows at rest (user: ~5 lines)", full, 4, 6);
    run(&ev, 15.0, NULL, 0, upright);
    check_range("sleep time (original 10.06 s)", ev.sleep_t, 9.9, 10.4);
}

static void test_tilt(void)
{
    events_t ev;
    puts("\n== tilt: 45 deg clockwise from 3 s to 4 s");
    power_on();
    run(&ev, 3.9, NULL, 0, tilt_3_to_4);
    print_frame("tilted 45 deg");
    int left = 0, right = 0;
    for (int x = 0; x < 5; x++) left += column_height(x);
    for (int x = 10; x < 15; x++) right += column_height(x);
    check_range("right minus left water height (5 columns each)", right - left, 15, 80);
    run(&ev, 7.0, NULL, 0, tilt_3_to_4);
    print_frame("upright again, 3 s later");
    left = right = 0;
    for (int x = 0; x < 5; x++) left += column_height(x);
    for (int x = 10; x < 15; x++) right += column_height(x);
    /* the original still sloshes +-4..13 at 2.5-3 s after the tilt (emulated, same metric) */
    check_range("settling: right minus left (original +-13)", right - left, -13, 13);
}

static void test_shake_cycle(void)
{
    events_t ev;
    const double shakes[] = { 2, 5, 8, 11, 14, 17 };
    const int expect[6] = { KC_MODE_LOVE, KC_MODE_HEART, KC_MODE_SAND, KC_MODE_PONG, KC_MODE_MAZE,
                            KC_MODE_WATER };
    puts("\n== shake: every 3 s, through all six scenes");
    power_on();
    run(&ev, 20.0, shakes, 6, upright);
    check_range("number of mode changes (one per shake)", ev.n_mode, 6, 6);
    for (int i = 0; i < 6 && i < ev.n_mode; i++) {
        check_range("scene change after shake start (original 1.0 s)", ev.mode_change[i] - shakes[i], 0.3, 0.9);
        check(ev.mode_to[i] == expect[i], "  ...and the new mode is the expected one",
              ev.mode_to[i], expect[i], expect[i]);
    }
}

/* Start directly in a scene, as after a reset with that scene saved. */
static void start_in(int mode)
{
    power_on();
    const uint32_t w[3] = { 0x464C4950u, (uint32_t)mode, ~(uint32_t)mode };
    hal_nvm_write(w);
    sim_reset_button();
}

/* Smooth hand movement: g_peak * sin() sideways for `secs`. Returns the number of scene changes. */
static int wave(int mode, double hz, double g_peak, double secs)
{
    int n = 0, last = mode;
    start_in(mode);
    g_sim.use_raw = true;
    g_sim.raw_in_x = 0; g_sim.raw_in_y = SIM_COUNTS_PER_G;
    sim_run_until(g_sim.now_ms + 1000);
    uint32_t t0 = g_sim.now_ms;
    for (uint32_t t = 0; t < (secs + 1.0) * 1000; t += 5) {
        g_sim.raw_in_x = t < secs * 1000
            ? (float)(SIM_COUNTS_PER_G * g_peak * sin(6.2831853 * hz * t / 1000.0)) : 0.0f;
        sim_run_until(t0 + t + 5);
        if (kc_status().mode != last) { last = kc_status().mode; n++; }
    }
    return n;
}

static void test_shake_force(void)
{
    puts("\n== shake force: smooth sideways shakes (scene changes)");
    for (int m = 0; m < KC_MODE_COUNT; m++) {
        char what[64];
        snprintf(what, sizeof what, "mode %d: easy shake, 3 per second, 1.2 g, 1 s", m);
        check_range(what, wave(m, 3.0, 1.2, 1.0), 1, 1);
        snprintf(what, sizeof what, "mode %d: same but shaken for 4 s: still one", m);
        check_range(what, wave(m, 3.0, 1.2, 4.0), 1, 1);
        snprintf(what, sizeof what, "mode %d: rocking +-45 deg every second: none", m);
        check_range(what, wave(m, 1.0, 0.7, 5.0), 0, 0);
        snprintf(what, sizeof what, "mode %d: walking, 2 steps per second, 0.5 g: none", m);
        check_range(what, wave(m, 2.0, 0.5, 5.0), 0, 0);
    }
}

static void test_sand(void)
{
    puts("\n== SAND: pour to mid level, drain, start again");
    start_in(KC_MODE_SAND);
    int cycles = 0, was = 0, at_drain = 0, min_lit = 0, peak = 0;
    double drain_t = 0, first_fill = 0, longest_drain = 0;
    while (!g_sim.asleep && g_sim.now_ms < 60000) {
        sim_run_until(g_sim.now_ms + 10);
        if (g_sim.asleep) break;
        int d = kc_scenes_status().draining;
        if (d && !was) {
            drain_t = g_sim.now_ms / 1000.0;
            at_drain = lit();
            for (int x = 0; x < KC_W; x++) if (column_height(x) > peak) peak = column_height(x);
            if (!cycles) { first_fill = drain_t; print_frame("mid level reached, drain opens"); }
        }
        if (d && !cycles && g_sim.now_ms / 1000.0 > drain_t + 0.99 && g_sim.now_ms / 1000.0 < drain_t + 1.0)
            print_frame("draining, 1 s later");
        if (!d && was) {
            cycles++;
            if (g_sim.now_ms / 1000.0 - drain_t > longest_drain) longest_drain = g_sim.now_ms / 1000.0 - drain_t;
            if (lit() > min_lit) min_lit = lit();
        }
        was = d;
    }
    check_range("time to reach mid level (s)", first_fill, 4, 10);
    check_range("grains when the drain opens (half = 120)", at_drain, 120, 135);
    check_range("fullest column then, with falling grains (of 16)", peak, 8, 14);
    check_range("longest drain (s)", longest_drain, 1, 5);
    check_range("grains left after draining", min_lit, 0, 0);
    check_range("complete cycles before sleeping", cycles, 2, 5);
    check_range("sleep when still (s)", g_sim.now_ms / 1000.0, 29.9, 30.5);
}

static void test_pong(void)
{
    puts("\n== PONG");
    start_in(KC_MODE_PONG);
    g_sim.roll_deg = 30;  sim_run_until(g_sim.now_ms + 600);
    print_frame("tilted 30 deg right");
    check_range("paddle reaches the right edge (x = 11)", kc_scenes_status().paddle_x, 10.5, 11);
    g_sim.roll_deg = -30; sim_run_until(g_sim.now_ms + 600);
    check_range("paddle reaches the left edge (x = 0)", kc_scenes_status().paddle_x, 0, 0.5);

    start_in(KC_MODE_PONG);                         /* device left alone: the CPU wins */
    int cpu = 0, bad = 0;
    while (!g_sim.asleep && g_sim.now_ms < 60000) {
        sim_run_until(g_sim.now_ms + 40);
        kc_scenes_status_t s = kc_scenes_status();
        if (s.cpu > cpu) cpu = s.cpu;
    }
    check_range("CPU scores against a player who does nothing", cpu, 1, 5);
    check_range("sleep when nobody plays (s)", g_sim.now_ms / 1000.0, 29.9, 30.5);

    /* a player who follows the ball and hits it with the paddle's edge, for 5 minutes */
    start_in(KC_MODE_PONG);
    int won = 0, lost = 0, points = 0, last_you = 0, last_cpu = 0;
    for (int i = 0; i < 300 * 25 && !g_sim.asleep; i++) {
        sim_run_until(g_sim.now_ms + 40);
        kc_scenes_status_t s = kc_scenes_status();
        if (s.ball_x < -0.01f || s.ball_x > KC_W - 0.99f || s.you > 5 || s.cpu > 5) bad++;
        if (s.you != last_you && s.you) { points++; won += s.you == 5; }
        if (s.cpu != last_cpu && s.cpu) { points++; lost += s.cpu == 5; }
        last_you = s.you; last_cpu = s.cpu;
        float want = s.ball_x - 1.5f + ((i / 100) & 1 ? 1.4f : -1.4f);
        float sine = (want - 5.5f) / 1.7f / 7.28f;
        g_sim.roll_deg = (float)(asin(sine > 0.6f ? 0.6 : sine < -0.6f ? -0.6 : sine) * 57.29578);
    }
    print_frame("PONG in play");
    check_range("points played in 5 minutes", points, 20, 200);
    check_range("games a good player wins", won, 1, 60);
    printf("         (games lost: %d)\n", lost);
    check_range("ball or score out of range", bad, 0, 0);
    check(!g_sim.asleep && kc_status().mode == KC_MODE_PONG, "playing neither sleeps nor changes scene",
          kc_status().mode, KC_MODE_PONG, KC_MODE_PONG);
}

/* Breadth-first search from the exit. Returns the number of reachable pixels; next = the
 * direction to roll from the ball (0 right, 1 up, 2 left, 3 down). */
static int maze_solve(const kc_scenes_status_t *s, int *next)
{
    static const int DX[4] = { 1, 0, -1, 0 }, DY[4] = { 0, 1, 0, -1 };
    int dist[KC_W][KC_H], q[KC_PIXELS], h = 0, n = 0;
    memset(dist, -1, sizeof dist);
    dist[13][14] = 0; q[n++] = 13 * KC_H + 14;
    while (h < n) {
        int x = q[h] / KC_H, y = q[h++] % KC_H;
        for (int d = 0; d < 4; d++) {
            int a = x + DX[d], b = y + DY[d];
            if (a < 0 || a >= KC_W || b < 0 || b >= 15 || dist[a][b] >= 0 || (s->maze_walls[b] >> a & 1)) continue;
            dist[a][b] = dist[x][y] + 1; q[n++] = a * KC_H + b;
        }
    }
    *next = 1;
    if (s->maze_y < 15 && dist[s->maze_x][s->maze_y] > 0)
        for (int d = 0; d < 4; d++) {
            int a = s->maze_x + DX[d], b = s->maze_y + DY[d];
            if (b < 15 && dist[a][b] >= 0 && dist[a][b] < dist[s->maze_x][s->maze_y]) *next = d;
        }
    return n;
}

static void test_maze(void)
{
    puts("\n== MAZE");
    start_in(KC_MODE_MAZE);
    print_frame("new maze");
    kc_scenes_status_t s = kc_scenes_status();
    int solved0 = s.mazes_solved, seen = -1, bad = 0, next;
    uint16_t first[KC_H];
    memcpy(first, s.maze_walls, sizeof first);
    int differs = 0;
    g_sim.use_raw = true;                           /* device held nearly flat, tilted by 0.45 g */
    float x = 0, y = 0;
    uint32_t t0 = g_sim.now_ms;
    while (!g_sim.asleep && g_sim.now_ms < t0 + 600000 && kc_scenes_status().mazes_solved - solved0 < 20) {
        s = kc_scenes_status();
        /* 7x7 cells + 48 passages of a perfect maze + the exit pixel = 98 */
        if (s.mazes_solved != seen && s.maze_y < 15) {
            seen = s.mazes_solved;
            if (maze_solve(&s, &next) != 98) bad++;
            if (memcmp(first, s.maze_walls, sizeof first)) differs++;
        }
        if (s.maze_y < 15 && (s.maze_walls[s.maze_y] >> s.maze_x & 1)) bad++;
        maze_solve(&s, &next);
        float tx = next == 0 ? 9.4f : next == 2 ? -9.4f : 0, ty = next == 1 ? -9.4f : next == 3 ? 9.4f : 0;
        x += (tx - x) * 0.3f; y += (ty - y) * 0.3f;
        g_sim.raw_in_x = x; g_sim.raw_in_y = y;
        sim_run_until(g_sim.now_ms + 40);
    }
    int solved = kc_scenes_status().mazes_solved - solved0;
    check_range("mazes solved by tilting", solved, 20, 20);
    check_range("average time per maze for a perfect player (s)", (g_sim.now_ms - t0) / 1000.0 / 20, 3, 25);
    check_range("bad mazes (closed cells, loops, ball in a wall)", bad, 0, 0);
    check_range("mazes that differ from the first one", differs, 18, 20);
    check(kc_status().mode == KC_MODE_MAZE, "tilting does not change scene", kc_status().mode, 5, 5);
    g_sim.raw_in_x = g_sim.raw_in_y = 0;
    t0 = g_sim.now_ms;
    while (!g_sim.asleep && g_sim.now_ms < t0 + 60000) sim_run_until(g_sim.now_ms + 10);
    check_range("sleep when nobody plays (s)", (g_sim.now_ms - t0) / 1000.0, 29.5, 31);
}

static void test_love(void)
{
    events_t ev;
    const double shakes[] = { 2.0 };
    puts("\n== love_idle: one shake at 2 s, then still");
    power_on();
    run(&ev, 16.0, shakes, 1, upright);
    print_frame("last LOVE frame before sleep");
    double sum = 0; int n = 0;
    for (int i = 1; i < ev.n_letter; i++) { sum += ev.letter_change[i] - ev.letter_change[i - 1]; n++; }
    check_range("letter duration (original 1.10-1.15 s)", n ? sum / n : 0, 1.08, 1.17);
    check_range("sleep time (original 13.6 s)", ev.sleep_t, 13.3, 14.0);
}

static void test_heart_idle(void)
{
    events_t ev;
    const double shakes[] = { 2.0, 6.0 };
    puts("\n== heart_idle: two shakes (WATER -> LOVE -> HEART), then still");
    power_on();
    run(&ev, 26.0, shakes, 2, upright);
    /* two big hearts per beat: compare starts that are a whole number of beats apart */
    int beats = (ev.n_big - 2) / 2;
    double period = beats > 0 ? (ev.big_heart_start[1 + 2 * beats] - ev.big_heart_start[1]) / beats : 0;
    check_range("heartbeat period (original 1.835 s)", period, 1.78, 1.90);
    check_range("crumble starts at (original 17.7 s)", ev.heart_state_t[1], 17.3, 18.1);
    check_range("sleep after crumble start (original 2.8 s)", ev.sleep_t - ev.heart_state_t[1], 2.4, 3.0);
}

static void test_heart_wake(void)
{
    events_t ev;
    const double shakes[] = { 2.0, 6.0 };
    puts("\n== heart_wake: as heart_idle, plus a tilt at 18.6 s during the crumble");
    power_on();
    run(&ev, 18.9, shakes, 2, jolt_at_18_6);
    print_frame("heart crumbling / reassembling");
    run(&ev, 24.0, NULL, 0, jolt_at_18_6);
    check_range("reassembly back to heartbeat by (original 19.7 s)", ev.heart_state_t[0], 18.9, 20.2);
    check(ev.sleep_t < 0, "no sleep after reassembly", ev.sleep_t, -1, -1);
}

static void test_sleep_wake_persist(void)
{
    events_t ev;
    const double shakes[] = { 2.0 };
    puts("\n== sleep / wake: LOVE mode survives sleep, motion wakes, button resets");
    power_on();
    run(&ev, 16.0, shakes, 1, upright);
    check(g_sim.asleep, "asleep after idle", g_sim.asleep, 1, 1);
    uint32_t boots = g_sim.boots;
    g_sim.roll_deg = 0;
    sim_run_until(g_sim.now_ms + 2000);
    check(g_sim.asleep, "still asleep without motion", g_sim.asleep, 1, 1);
    g_sim.roll_deg = 90;                            /* turn the device: ~1 g change on X */
    sim_run_until(g_sim.now_ms + 300);
    check(!g_sim.asleep && g_sim.boots == boots + 1, "motion wakes (reset)", g_sim.boots - boots, 1, 1);
    check(kc_status().mode == KC_MODE_LOVE, "saved mode restored after wake (LOVE = 2)",
          kc_status().mode, KC_MODE_LOVE, KC_MODE_LOVE);
    g_sim.roll_deg = 0;
    sim_reset_button();
    check(kc_status().mode == KC_MODE_LOVE, "saved mode restored after button reset",
          kc_status().mode, KC_MODE_LOVE, KC_MODE_LOVE);
}

static void test_err(void)
{
    puts("\n== ERR: accelerometer missing");
    g_sim.accel_present = false;
    sim_init();
    print_frame("ERR screen");
    check(g_sim.error_screen && lit() > 20, "ERR screen shown", lit(), 21, 105);
    uint32_t boots = g_sim.boots;
    sim_run_until(g_sim.now_ms + 3050);
    check_range("resets every second (boots in 3 s)", g_sim.boots - boots, 3, 3);
    g_sim.accel_present = true;
}

int main(void)
{
    test_idle_water();
    test_tilt();
    test_shake_cycle();
    test_shake_force();
    test_sand();
    test_pong();
    test_maze();
    test_love();
    test_heart_idle();
    test_heart_wake();
    test_sleep_wake_persist();
    test_err();
    printf("\n%d/%d checks passed\n", checks - failures, checks);
    return failures ? 1 : 0;
}

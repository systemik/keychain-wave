/* Simulated HAL, see sim_hal.h. No libc needed (also builds for wasm32-freestanding). */
#include "sim_hal.h"

sim_t g_sim;

#define WAKE_THRESHOLD_COUNTS 19     /* ~0.93 g: INT1_THS = 5 at +-16 g (ANALYSIS.md 5.3) */
#define WAKE_POLL_MS          100    /* accelerometer at 10 Hz while asleep */
#define SHAKE_MS              1600
#define SHAKE_PERIOD_MS       200
#define SHAKE_G               2.5f

/* ---- small math (no libm) --------------------------------------------------------- */
static float wrap_deg(float d)
{
    while (d > 180.0f) d -= 360.0f;
    while (d < -180.0f) d += 360.0f;
    return d;
}

static float sin_deg(float d)      /* 7th-order Taylor series on [-90, 90] degrees */
{
    d = wrap_deg(d);
    if (d > 90.0f) d = 180.0f - d;
    if (d < -90.0f) d = -180.0f - d;
    float x = d * 0.017453293f, x2 = x * x;
    return x * (1.0f - x2 / 6.0f * (1.0f - x2 / 20.0f * (1.0f - x2 / 42.0f)));
}

static float cos_deg(float d) { return sin_deg(d + 90.0f); }

static int16_t to_i16(float v)
{
    if (v > 32767.0f) v = 32767.0f;
    if (v < -32768.0f) v = -32768.0f;
    return (int16_t)(v < 0.0f ? v - 0.5f : v + 0.5f);
}

/* ---- accelerometer model ------------------------------------------------------------ */
static void sensor(int16_t *x, int16_t *y)
{
    float fx, fy;
    if (g_sim.use_raw) {
        fx = g_sim.raw_in_x;
        fy = g_sim.raw_in_y;
    } else {
        float c = cos_deg(g_sim.pitch_deg);
        fx = SIM_COUNTS_PER_G * sin_deg(g_sim.roll_deg) * c;
        fy = SIM_COUNTS_PER_G * cos_deg(g_sim.roll_deg) * c;
    }
    uint32_t t = g_sim.now_ms;
    if (t >= g_sim.shake_start_ms && t < g_sim.shake_until_ms) {
        uint32_t k = (t - g_sim.shake_start_ms) / SHAKE_PERIOD_MS;
        fx += (k & 1 ? -SHAKE_G : SHAKE_G) * SIM_COUNTS_PER_G;
    }
    *x = to_i16(fx);
    *y = to_i16(fy);
}

/* ---- HAL implementation ------------------------------------------------------------- */
uint32_t hal_millis(void) { return g_sim.now_ms - g_sim.boot_ms; }

bool hal_accel_init(void) { return g_sim.accel_present; }

void hal_accel_read(int16_t *x, int16_t *y)
{
    sensor(x, y);
    g_sim.raw_x = *x;
    g_sim.raw_y = *y;
}

void hal_display(const uint8_t fb[KC_PIXELS])
{
    for (int i = 0; i < KC_PIXELS; i++) g_sim.fb[i] = fb[i];
}

bool hal_nvm_read(uint32_t words[3])
{
    if (!g_sim.nvm_valid) return false;
    for (int i = 0; i < 3; i++) words[i] = g_sim.nvm[i];
    return true;
}

void hal_nvm_write(const uint32_t words[3])
{
    for (int i = 0; i < 3; i++) g_sim.nvm[i] = words[i];
    g_sim.nvm_valid = true;
}

void hal_enter_sleep(void)
{
    for (int i = 0; i < KC_PIXELS; i++) g_sim.fb[i] = 0;
    g_sim.asleep = true;
    sensor(&g_sim.wake_ref_x, &g_sim.wake_ref_y);
    g_sim.next_wake_poll_ms = g_sim.now_ms + WAKE_POLL_MS;
}

/* ---- simulator control ------------------------------------------------------------------ */
uint32_t sim_frame_cost_ms(int mode)
{
    return mode == KC_MODE_WATER ? 14 : 1;   /* emulated original: water ~680k instructions */
}

static void boot(void)
{
    g_sim.boot_ms = g_sim.now_ms;
    g_sim.asleep = false;
    g_sim.boots++;
    g_sim.error_screen = !kc_init();
    /* ERR: the firmware waits 1 s then resets; normal boot: first step right away */
    g_sim.next_step_ms = g_sim.now_ms + (g_sim.error_screen ? 1000 : 1);
}

void sim_init(void)
{
    bool present = g_sim.accel_present;
    sim_t zero = {0};
    g_sim = zero;
    g_sim.accel_present = present;
    boot();
}

void sim_reset_button(void) { boot(); }

void sim_shake(void)
{
    g_sim.shake_start_ms = g_sim.now_ms;
    g_sim.shake_until_ms = g_sim.now_ms + SHAKE_MS;
}

static int16_t absi(int v) { return (int16_t)(v < 0 ? -v : v); }

void sim_run_until(uint32_t t_ms)
{
    while (g_sim.now_ms < t_ms) {
        if (g_sim.asleep) {
            if (g_sim.next_wake_poll_ms > t_ms) { g_sim.now_ms = t_ms; break; }
            g_sim.now_ms = g_sim.next_wake_poll_ms;
            int16_t x, y;
            sensor(&x, &y);
            if (absi(x - g_sim.wake_ref_x) > WAKE_THRESHOLD_COUNTS ||
                absi(y - g_sim.wake_ref_y) > WAKE_THRESHOLD_COUNTS) {
                boot();                      /* EXTI wake -> system reset */
                continue;
            }
            g_sim.wake_ref_x = x;            /* high-pass: compare with the previous sample */
            g_sim.wake_ref_y = y;
            g_sim.next_wake_poll_ms += WAKE_POLL_MS;
            continue;
        }
        if (g_sim.next_step_ms > t_ms) { g_sim.now_ms = t_ms; break; }
        g_sim.now_ms = g_sim.next_step_ms;
        if (g_sim.error_screen) { boot(); continue; }
        int mode = kc_status().mode;
        uint32_t delay = kc_step();
        if (g_sim.asleep) continue;
        g_sim.next_step_ms = g_sim.now_ms + sim_frame_cost_ms(mode) + delay;
    }
}

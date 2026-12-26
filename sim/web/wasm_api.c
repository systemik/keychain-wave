/* WebAssembly entry points for the web simulator: wraps the simulated HAL (sim/common) and the
 * portable firmware code (firmware/app). Built with wasm32-freestanding, no libc. */
#include "sim_hal.h"

#define EXPORT __attribute__((visibility("default")))

/* The compiler may emit calls to these for struct copies/zeroing. */
void *memset(void *d, int c, unsigned long n)
{
    unsigned char *p = d;
    while (n--) *p++ = (unsigned char)c;
    return d;
}

void *memcpy(void *d, const void *s, unsigned long n)
{
    unsigned char *p = d;
    const unsigned char *q = s;
    while (n--) *p++ = *q++;
    return d;
}

EXPORT void web_power_on(int accel_present)
{
    g_sim.accel_present = accel_present != 0;
    sim_init();
}

/* Restore the saved flash words (from localStorage) and reboot so the mode is loaded. */
EXPORT void web_load_flash(uint32_t w0, uint32_t w1, uint32_t w2)
{
    g_sim.nvm[0] = w0; g_sim.nvm[1] = w1; g_sim.nvm[2] = w2;
    g_sim.nvm_valid = true;
    sim_reset_button();
}

EXPORT void web_run_until(uint32_t t_ms) { sim_run_until(t_ms); }
EXPORT void web_set_tilt(float roll_deg, float pitch_deg)
{
    g_sim.use_raw = false;
    g_sim.roll_deg = roll_deg;
    g_sim.pitch_deg = pitch_deg;
}
EXPORT void web_set_raw(float x, float y)
{
    g_sim.use_raw = true;
    g_sim.raw_in_x = x;
    g_sim.raw_in_y = y;
}
EXPORT void web_shake(void) { sim_shake(); }
EXPORT void web_button(void) { sim_reset_button(); }

EXPORT const uint8_t *web_fb(void) { return g_sim.fb; }
EXPORT uint32_t web_now(void) { return g_sim.now_ms; }
EXPORT int web_mode(void) { return kc_status().mode; }
EXPORT int web_sleeping(void) { return g_sim.asleep; }
EXPORT int web_error(void) { return g_sim.error_screen; }
EXPORT uint32_t web_idle_ms(void) { return kc_status().idle_ms; }
EXPORT uint32_t web_idle_limit_ms(void) { return kc_status().idle_limit_ms; }
EXPORT int web_shake_count(void) { return kc_status().shake_count; }
EXPORT int web_heart_state(void) { return kc_status().heart_state; }
EXPORT int web_shaking(void)       /* -1 / +1 while a simulated shake is running, else 0 */
{
    if (g_sim.now_ms < g_sim.shake_start_ms || g_sim.now_ms >= g_sim.shake_until_ms) return 0;
    return ((g_sim.now_ms - g_sim.shake_start_ms) / 200) & 1 ? -1 : 1;
}
EXPORT int web_nvm_valid(void) { return g_sim.nvm_valid; }
EXPORT uint32_t web_nvm(int i) { return (i >= 0 && i < 3) ? g_sim.nvm[i] : 0; }

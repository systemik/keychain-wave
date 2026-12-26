/* Simulated hardware for the key-chain application (kc_app.c), shared by the PC simulator,
 * the web simulator and the scenario tests.
 *
 * - Virtual clock: each kc_step() costs the CPU time the original firmware needs for that mode
 *   (WATER ~14 ms per frame, measured by emulating the original binary) plus the delay it asks for.
 * - Accelerometer: built from the device orientation (roll = turning the display like a steering
 *   wheel, pitch = laying it flat) plus a shake impulse, in raw LIS3DH counts (20.8 per g).
 * - Sleep: LEDs off; the accelerometer is polled at 10 Hz like the original low-power setting and a
 *   change > ~0.93 g on X or Y wakes the device (system reset -> kc_init). The button is a reset.
 * - Flash: 3 words kept in memory (the front-end may persist them).
 */
#pragma once
#include <stdbool.h>
#include <stdint.h>
#include "kc_app.h"

#define SIM_COUNTS_PER_G 20.8f

typedef struct {
    /* inputs set by the front-end */
    float roll_deg;          /* 0 = upright; + = turned clockwise (water flows right) */
    float pitch_deg;         /* 0 = upright; 90 = lying flat (no gravity in the display plane) */
    bool  use_raw;           /* true: raw_in_x/raw_in_y are used instead of roll/pitch (phone sensor) */
    float raw_in_x, raw_in_y;
    bool  accel_present;     /* false: kc_init() shows "ERR" and the device resets every second */

    /* outputs */
    uint32_t now_ms;         /* virtual time since the simulator started */
    uint32_t boot_ms;        /* hal_millis() = now_ms - boot_ms */
    bool     asleep;
    bool     error_screen;
    uint32_t boots;
    uint8_t  fb[KC_PIXELS];
    uint32_t nvm[3];
    bool     nvm_valid;
    int16_t  raw_x, raw_y;   /* last values returned to the application */

    /* internal */
    uint32_t next_step_ms;
    uint32_t shake_until_ms, shake_start_ms;
    uint32_t next_wake_poll_ms;
    int16_t  wake_ref_x, wake_ref_y;
} sim_t;

extern sim_t g_sim;

void sim_init(void);                     /* power on: clears flash, boots */
void sim_reset_button(void);             /* the board's button (wired to reset) */
void sim_shake(void);                    /* 1.6 s of alternating +-2.5 g jolts, 200 ms apart */
void sim_run_until(uint32_t t_ms);       /* advance virtual time, running kc_step() as needed */
uint32_t sim_frame_cost_ms(int mode);    /* modelled CPU time of one kc_step() */

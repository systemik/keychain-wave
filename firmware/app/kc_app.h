/* Portable key-chain application: motion tracking, shake gesture, idle sleep and the
 * scenes. WATER, LOVE and HEART are re-implemented from ANALYSIS.md; SAND, PONG and MAZE are new.
 *
 * Firmware main loop:
 *     if (!kc_init()) { delay_ms(1000); system_reset(); }   // "ERR" screen
 *     for (;;) delay_ms(kc_step());
 */
#pragma once
#include <stdbool.h>
#include <stdint.h>
#include "kc_hal.h"

/* Stored in flash: 0..2 are the original firmware's values, so do not renumber. */
enum kc_mode {
    KC_MODE_HEART = 0, KC_MODE_WATER = 1, KC_MODE_LOVE = 2,
    KC_MODE_SAND = 3, KC_MODE_PONG = 4, KC_MODE_MAZE = 5,
    KC_MODE_COUNT
};

#define KC_SHAKE_JOLTS 4       /* back-and-forth strokes that make a shake (original: 6) */

/* Boot: load the saved mode, initialise it, draw the first frame.
 * Returns false if the accelerometer is missing (the "ERR" screen is displayed). */
bool kc_init(void);

/* One main-loop iteration. Returns the number of milliseconds to wait before the next call
 * (HEART 50, WATER 0, others 40; 0 = run again as soon as possible). */
uint32_t kc_step(void);

/* State for simulators and debugging. */
typedef struct {
    int      mode;             /* enum kc_mode */
    bool     sleeping;         /* hal_enter_sleep() was called */
    uint32_t idle_ms;          /* time since the last sustained motion */
    uint32_t idle_limit_ms;    /* idle time after which this scene sleeps (HEART: crumbles) */
    uint8_t  shake_count;      /* strokes in the current gesture (KC_SHAKE_JOLTS = next mode) */
    uint8_t  heart_state;      /* 0 heartbeat, 1 crumble, 2 reassemble */
    float    gx, gy;           /* gravity vector given to the water simulation */
} kc_status_t;

kc_status_t kc_status(void);

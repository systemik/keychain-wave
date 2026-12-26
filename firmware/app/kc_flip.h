/* FLIP fluid simulation for the WATER mode (ANALYSIS.md section 8).
 * Algorithm: Matthias Mueller, "Ten Minute Physics" 18-flip.html (MIT licence),
 * with the grid size, constants and Q8.24 fixed point of the original firmware.
 * Based on 18-flip.html, Copyright 2022 Matthias Mueller - Ten Minute Physics, MIT License (same terms as
 * the LICENSE file). */
#pragma once
#include <stdint.h>
#include "kc_hal.h"

void kc_flip_init(void);                 /* dam-break column on the left, rest density reset */
void kc_flip_prime(void);                /* transfer to grid + density once (boot) */
void kc_flip_step(float gx, float gy);   /* one frame, dt = 0.016 */
void kc_flip_render(uint8_t fb[KC_PIXELS]);  /* LED on = cell contains fluid */

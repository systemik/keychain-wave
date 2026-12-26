/* Hardware abstraction used by the portable key-chain application (kc_app.c).
 *
 * Every target implements these functions:
 *   - the board (firmware/ch32v203): timers, I2C accelerometer, LED matrix, flash
 *   - the PC simulator (sim/pc): SDL2 window, mouse/keyboard tilt and shake
 *   - the web simulator (sim/web): WebAssembly imports, phone motion sensor
 * See ANALYSIS.md section 15.1.
 */
#pragma once
#include <stdbool.h>
#include <stdint.h>

#define KC_W      15                 /* columns, x = 0..14 left -> right */
#define KC_H      16                 /* rows,    y = 0..15 bottom -> top */
#define KC_PIXELS (KC_W * KC_H)      /* frame buffer index = x * 16 + y  */

/* Milliseconds since boot (wraps after 49 days). */
uint32_t hal_millis(void);

/* Detect and configure the accelerometer (LIS3DH-compatible, WHO_AM_I = 0x33,
 * +-16 g, 200 Hz, motion interrupt on INT1). Returns false if it does not answer. */
bool hal_accel_init(void);

/* Raw X/Y acceleration in sensor units: 16-bit register value >> 6,
 * about 20.8 counts per g. Convention (device held upright, display facing you):
 * y = +20.8 when upright; x > 0 makes the water flow to the right (x = 14). */
void hal_accel_read(int16_t *x, int16_t *y);

/* Show a complete frame: fb[x * 16 + y] = 1 for a lit LED. */
void hal_display(const uint8_t fb[KC_PIXELS]);

/* Non-volatile settings: 3 words (magic, mode, ~mode), flash address 0x0800FC00 on the board.
 * hal_nvm_read returns false if the storage cannot be read (treated as "no settings"). */
bool hal_nvm_read(uint32_t words[3]);
void hal_nvm_write(const uint32_t words[3]);

/* Blank the LEDs, put the accelerometer in low-power motion-detect mode and sleep.
 * Firmware: never returns (STOP mode, wake on accelerometer interrupt -> system reset).
 * Simulators: may return; kc_step() then does nothing until kc_init() is called again. */
void hal_enter_sleep(void);

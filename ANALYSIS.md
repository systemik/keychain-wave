# Key-Chain firmware — full functional analysis

Reverse-engineering specification of the original firmware of the CH32V203 LED key-chain,
written so that a functionally equivalent firmware can be re-implemented from scratch and
ported to another MCU (e.g. Puya PY32F403, STM32, RP2040…).

- Source binary: `firmware/original_firmware_CH32V203C8T6.bin`, not included (see [`README.md`](README.md#the-factory-firmware))
  (SHA-256 `676da8fe72562033c879c965b117dda02be69e69b687f4397e87d2763b8321f7`)
- Annotated disassembly: `firmware/disasm/firmware.S`, symbols: `firmware/disasm/symbols.txt`
- Extracted data tables (C header, ready to use): `firmware/port/keychain_data.h`
- Emulation of the original firmware: `tools/sim_firmware.py`, results in `firmware/sim/sim_results.txt`

**Confidence tags used below**

| Tag | Meaning |
|---|---|
| **[E]** | Verified by running the original binary in the emulator (Unicorn + mocked hardware) |
| **[S]** | Read from the disassembly (static analysis), consistent with surrounding code |
| **[I]** | Inferred (hardware not visible in code, naming, intent) — verify on the real board |

---

## 1. Observed behaviour (user description) vs firmware

| User description | Firmware reality |
|---|---|
| LEDs behave like water with gravity, ~5 full lines lit | ✅ 2-D **FLIP fluid simulation**, 140 particles, LED on = grid cell contains fluid. At rest the water is 5–6 rows high **[E]** |
| Tilting makes waves that slow down when still | ✅ Gravity vector = accelerometer X/Y; FLIP gives sloshing waves with damping **[E]** |
| Shake → next item | ✅ Shake gesture = ≥ 6 alternating strong jolts within 2.5 s **[E]** |
| Order water → heart → LOVE | ⚠️ **Actual order is WATER → LOVE → HEART → WATER** **[E]** (`next_mode`, §7.3) |
| LOVE shows one letter at a time | ✅ L, O, V, E, ~1.1 s each, looping **[E]** |
| Heart display | ✅ "lub-dub" heartbeat between a big and a small heart, period 1.835 s **[E]** |
| Shutdown after a while without touching | ✅ 10 s without motion → STOP-mode sleep. In HEART mode the heart first **crumbles like sand** for 2.5 s, then sleeps **[E][S]** |
| Button wakes the device | ⚠️ The firmware never reads a button. The button is most likely wired to **NRST** (reset); any reset restarts the firmware, which resumes the saved mode **[I]** |
| Moving the device wakes it | ✅ The accelerometer stays powered (10 Hz) with a motion interrupt on INT1 → PA7 → EXTI7 wakes the MCU, which then does a software reset **[S]** |

Hidden features not in the description:
- The current mode is **saved in flash** and restored at every boot/wake **[S]**.
- In HEART mode, moving the device while the heart is crumbling makes the particles **fly back and reassemble** the heart **[S]**.
- If the accelerometer is not detected: an **"ERR"** screen for 1 s, then reset (retry forever) **[S]**.

---

## 2. Hardware

### 2.1 MCU and clocks
| Item | Value |
|---|---|
| MCU | WCH CH32V203C8T6, RISC-V QingKe V4B (RV32IMAC + WCH "XW" compressed extension), 64 KB flash, 20 KB SRAM |
| System clock | **72 MHz** (`SystemCoreClock` = 72 000 000 in .data) **[S]** |
| Flash use | code 0x0000–0x40B0, constant data 0x40B0–0x59AC, .data image 0x59AC–0x5A68, **settings page 0x0800FC00** (last 1 KB page) |
| SDK | WCH CH32V20x standard peripheral library (GPIO_Init, TIM_TimeBaseInit, DMA_Init, EXTI_Init, NVIC_Init, FLASH_*, PWR_EnterSTOPMode…) |
| Math | soft-float (libgcc) **and** TI-style IQmath **Q8.24** fixed point (`_IQ24mpy`, `_IQ24div`, `_IQ24sqrt`, `_IQ24toF`) — all identified by emulation **[E]** |

### 2.2 Pin map
| Pin | Function | Config | Tag |
|---|---|---|---|
| **PB0–PB15** | LED matrix, 16-pin **charlieplexing** (16 × 15 = 240 LEDs) | dynamically switched between push-pull output 50 MHz (mode `0x3`) and analog/Hi-Z (mode `0x0`) by DMA | [S][E] |
| **PA3** | I²C **SDA** (software / bit-banged) | open-drain output 50 MHz, read via IDR bit 3 | [S] |
| **PA4** | I²C **SCL** (software) | open-drain output 50 MHz | [S] |
| **PA7** | Accelerometer **INT1** → wake-up | floating input, EXTI line 7, rising edge, IRQ 39 (EXTI9_5) | [S] |
| PA13/PA14 | SWD (SWDIO/SWCLK) | **disabled (remapped to GPIO) before sleep** → the debugger can only connect while the firmware is awake (or after a reset) | [S] |
| PA11/PA12 | USB | **not used** by the firmware (USB-C = power/charge only) | [S] |
| NRST | Push button? | not referenced by firmware | [I] |
| — | LED1 (near R19) | not driven by the firmware → probably the charge indicator of the Li-ion charger IC (SOT-23-5 next to it) | [I] |

### 2.3 Accelerometer (U2)
LIS3DH-compatible 3-axis accelerometer: `WHO_AM_I` (reg 0x0F) must read **0x33**. I²C address **0x32**
(8-bit write address, 7-bit 0x19), fallback **0x30** (0x18) if the first does not answer. **[S]**

---

## 3. Software architecture

```
handle_reset ──► SystemInit (72 MHz) ──► main()
main():
  ├─ if reset cause == IWDG: configure wake-up and go straight to STOP (never returns)
  ├─ TIM2 = 1 kHz tick (millis), NVIC
  ├─ all GPIO low-power, EXTI wake config, FLIP init, LED matrix driver init/start
  ├─ accel_init()  ── fail ──► show "ERR" 1 s ──► system reset
  ├─ read accel (baseline), load mode from flash (default WATER), init that mode
  └─ loop forever:
       read accel → motion/idle tracking → shake gesture detection
       ├─ shake complete → next_mode() (+ save to flash)
       └─ per-mode frame:
            HEART  : heartbeat / crumble (idle) / reassemble (motion) → sleep after crumble
            WATER  : FLIP step + render; sleep if idle > 10 s
            LOVE   : letter tick; sleep if idle > 10 s
sleep: blank LEDs, accel → low-power + motion interrupt, all GPIO low-power,
       STOP mode (WFI) ── PA7 rising edge ──► software system reset
```

Interrupts:
| IRQ | Handler | Job |
|---|---|---|
| TIM2 (44) | `TIM2_IRQHandler` | `millis++` (1 kHz) |
| TIM1_UP (41), TIM1_CC (43) | only clear flags | LED refresh is done by **DMA**, these IRQs just exist (they wake the CPU from `wfi` in the water loop). Disabled while computing a frame |
| EXTI9_5 (39) | `EXTI9_5_IRQHandler` | clears EXTI7, sets a flag (never read — dead code) |

---

## 4. Boot sequence (`main`, 0x2098) [S][E]

1. `NVIC_PriorityGroupConfig(1)`, `SystemCoreClockUpdate()`, `Delay_Init()`.
2. If `RCC_GetFlagStatus(RCC_FLAG_IWDGRST)`: reload IWDG, clear flags, all GPIO low-power,
   `accel_init()`, clear accel interrupt, EXTI config, enable PWR clock, then loop
   { clear PWR wake flag; STOP mode; system reset }. (The firmware never starts the IWDG itself,
   so this path only runs if a hardware watchdog is enabled in the option bytes.)
3. `RCC_ClearFlag()`, enable PWR clock.
4. **TIM2**: prescaler = `SystemCoreClock/10000 − 1` (7199), period = 9 → **1 kHz** update IRQ,
   NVIC preemption 2 / sub 2. Handler increments `millis` (uint32).
5. All GPIO → input pull-up (low power), `USART_Printf_Init(115200)` (empty stub), EXTI/PA7 config.
6. `flip_init()` (water particles in their initial position), `matrix_init()`, `matrix_start()`.
7. `accel_init()`; if it fails → draw "ERR" (§10.5), `Delay_Ms(1000)`, **system reset**.
8. FLIP: `transfer_to_grid()`, `update_density()` once.
9. Read accelerometer → initialise `last_g` and `ref_g`.
10. `mode = load_mode()` (§7.4); init the mode: HEART → `heart_particles_init()`;
    WATER → `flip_init()`, `transfer_to_grid()`, `update_density()`, `activity_reset()`;
    LOVE → `love_start()`.
11. Enter the main loop (§6).

---

## 5. Accelerometer driver

### 5.1 Software I²C [S]
- SDA = PA3, SCL = PA4, both open-drain; pin high = `BSHR` write, low = `BCR` write.
- Every edge is followed by `Delay_Us(2)` → SCL ≈ 100–125 kHz.
- START: SCL=1, SDA=1, SDA=0, SCL=0. STOP: SCL=0, SDA=0, SCL=1, SDA=1.
- Write byte: MSB first, then one clock for ACK (ACK value is read but **ignored**).
- Read byte: release SDA, 8 clocks sampling IDR bit 3, then ACK (more bytes) or NACK (last).
- Register read: START, addr, `reg | 0x80` (auto-increment), repeated START, `addr | 1`, read N bytes, STOP.
- Register write: START, addr, reg, value, STOP.

### 5.2 Initialisation (`accel_init`, 0x0426) [S]
1. Enable GPIOA clock, PA3/PA4 open-drain, both high.
2. Read WHO_AM_I @0x32; if ≠ 0x33 try address 0x30; if still ≠ 0x33 → return error.
3. Register writes (LIS3DH names):

| Reg | Name | Value | Meaning |
|---|---|---|---|
| 0x21 | CTRL_REG2 | 0x00 | |
| 0x22 | CTRL_REG3 | 0x00 | |
| 0x23 | CTRL_REG4 | **0x30** | full scale **±16 g**, normal mode |
| 0x20 | CTRL_REG1 | **0x67** | **200 Hz**, X/Y/Z enabled |
| 0x22 | CTRL_REG3 | 0x40 | AOI1 interrupt routed to **INT1** |
| 0x30 | INT1_CFG | 0x0A | OR of **X-high** and **Y-high** events |
| 0x21 | CTRL_REG2 | 0x31 | high-pass filter (cut-off HPCF=11) applied to INT1 |
| 0x24 | CTRL_REG5 | 0x08 | INT1 **latched** |
| 0x32 | INT1_THS | 0x02 | threshold 2 LSB (≈ 0.37 g at ±16 g) |
| 0x33 | INT1_DURATION | 0x00 | |
| 0x31 | INT1_SRC | read | clears the latched interrupt |

### 5.3 Sleep configuration (`accel_sleep_config`, 0x04EC) [S]
| Reg | Value | Meaning |
|---|---|---|
| CTRL_REG1 | **0x27** | **10 Hz**, X/Y/Z (keeps running during sleep) |
| CTRL_REG5 | 0x00 | INT1 not latched |
| INT1_THS | **0x05** | ≈ 0.93 g high-passed motion on X or Y wakes the device |
| INT1_DURATION | 0x00 | |
| INT1_SRC | read | clear |

### 5.4 Reading and scaling (`read_accel`, 0x2034) [S][E]
- Read 6 bytes from OUT_X_L (0x28 | 0x80): int16 X, Y, Z, each **arithmetically shifted right by 6**
  (10-bit, ±16 g normal mode ≈ 48 mg/LSB ≈ 20.8 LSB/g). Z is read but never used.
- Converted to the simulation gravity vector in Q24:
  - `gx = (int32)( (float)X        * 0.35f * 16777216.0f )`
  - `gy = (int32)( (float)(-Y)     * 0.35f * 16777216.0f )`
  - i.e. **g ≈ 7.3 units per real g**. Display "down" (y = 0 row) corresponds to +Y raw.
- All motion thresholds below are in these units (Q24 value / 2²⁴).

---

## 6. Main loop (0x21E8) — motion processing [S][E]

All quantities in units of `gx/gy` (≈ 7.3 per g). `millis` from TIM2.

```c
for (;;) {
    read_accel(&gx, &gy);
    d1 = |gx - last_gx| + |gy - last_gy|;      // change since previous sample (jerk)
    d2 = |gx - ref_gx|  + |gy - ref_gy|;       // change since last "activity" reference
    dx = gx - last_gx;  dy = gy - last_gy;
    dt = millis - prev_ms;  prev_ms = millis;
    last_gx = gx; last_gy = gy;

    /* 6.1 activity / idle tracking */
    if (d1 > 4.0 || d2 > 4.0) {                // moving
        if (moving_ms <= 179) moving_ms += (dt ? dt : 1);
        if (moving_ms > 179) activity_reset(); // sustained motion > ~180 ms
        else idle_ms = millis - last_activity_ms;
    } else {                                   // still
        moving_ms = 0;
        idle_ms = millis - last_activity_ms;
    }
    /* activity_reset(): last_activity_ms = millis; ref_g = last_g; idle_ms = 0; moving_ms = 0 */

    /* 6.2 shake gesture */
    if ((int32_t)(shake_lockout_until - millis) > 0) {
        shake_reset();                          // ignore everything for 1.5 s after a mode change
    } else {
        if (shake_count && millis - shake_start > 2500) shake_reset();   // gesture timeout
        if (d1 >= 9.0) {                         // strong jolt
            if (shake_count == 0 || millis - shake_last > 550) {
                shake_start = shake_last = millis; shake_count = 1;  shake_dir = (dx, dy);
            } else if (millis - shake_last >= 100) {
                dot = dx*shake_dir.x + dy*shake_dir.y;              // float math
                if (dot < 0 && dot*dot >= 0.6 * |d|^2 * |shake_dir|^2) { // reversal, angle > ~141°
                    shake_count++; shake_dir = (dx, dy); shake_last = millis;
                }
            }                                    // < 100 ms after previous jolt: ignored
        }
        if (shake_count > 5) {                   // 6 alternating jolts
            shake_reset();
            next_mode();                          // §7.3, also sets lockout = millis + 1500
            continue;                             // restart loop
        }
    }

    /* 6.3 per-mode frame */
    switch (mode) { case HEART: heart_frame(d1); break;
                    case WATER: water_frame(gx, gy); break;
                    case LOVE:  love_frame(); break; }
}
```

Thresholds in physical units (≈ 7.3 units per g): motion **4.0 ≈ 0.55 g** change, jolt **9.0 ≈ 1.2 g**
change between two consecutive samples (note: the sampling interval is the frame time,
~14 ms in WATER, ~50 ms in HEART, ~40 ms in LOVE).

Emulation [E]: a shake of alternating ±2.5 g X jolts every 200 ms is recognised **~1.0 s** after it
starts (6th reversal).

---

## 7. Modes

### 7.1 Mode values
| Value | Mode | Init function | Frame function | Idle behaviour |
|---|---|---|---|---|
| 0 | **HEART** | `heart_particles_init` (0x1CEC) | `heart_frame` (main 0x2330…) | 10 s idle → crumble 2.5 s → sleep |
| 1 | **WATER** (default) | `flip_init` (0x064A) | FLIP step (main 0x27FE…) | 10 s idle → sleep |
| 2 | **LOVE** | `love_start` (0x05EA) | `love_tick` (0x0600) | 10 s idle → sleep |

### 7.2 State diagram
```
            shake               shake               shake
   WATER(1) ──────► LOVE(2) ──────► HEART(0) ──────► WATER(1) …
      │                │                 │
      │ idle 10 s      │ idle 10 s       │ idle 10 s ──► CRUMBLE (2.5 s) ──► SLEEP
      ▼                ▼                 │                 │ motion (d1>4)
    SLEEP            SLEEP               │                 ▼
                                         └──────────── REASSEMBLE ──► heartbeat
SLEEP ── accel INT1 (motion) / reset button ──► reset ──► boot ──► saved mode
```

### 7.3 `next_mode()` (0x1E3A) [S][E]
```c
switch (mode) {
  case HEART: mode = WATER; flip_init();  break;
  case WATER: mode = LOVE;  love_start(); break;
  default:    mode = HEART; heart_particles_init(); break;
}
shake_lockout_until = millis + 1500;   shake_reset();   activity_reset();
if (load_mode() != mode) save_mode(mode);            // flash write, interrupts masked
```

### 7.4 Mode persistence (flash page 0x0800FC00) [S]
| Address | Content |
|---|---|
| 0x0800FC00 | magic **0x464C4950** (ASCII "PILF" little-endian) |
| 0x0800FC04 | mode (0..2) |
| 0x0800FC08 | ~mode (bitwise complement) |

`load_mode()`: if magic OK and mode < 3 and word2 == ~mode → mode, else **1 (WATER)**.
`save_mode()`: mask interrupts (CSR 0x800 bits 0x88), unlock, erase page 0x0800FC00, program the
3 words, lock, unmask. Only written when the mode actually changes.

---

## 8. WATER mode — FLIP fluid simulation

### 8.1 Origin
The algorithm, data layout and constants match **Matthias Müller's "Ten Minute Physics" FLIP
fluid demo** (`18-flip.html`, MIT licence), ported to Q8.24 fixed point. Re-implementing from that
reference with the parameters below (in float on an FPU MCU) reproduces the behaviour.

### 8.2 Geometry and parameters [S]
| Parameter | Value | Notes |
|---|---|---|
| Grid | **fNumX = 17, fNumY = 18** cells (index `i*18 + j`) | border cells are solid walls → interior **15 × 16** = the LED matrix |
| Cell size h | **0.045** | `fInvSpacing = 1/h = 22.22` |
| Particle radius r | **0.019** | |
| Particles | **140** | |
| dt | **0.016** (fixed per frame) | |
| Gravity | `(gx, gy)` from accelerometer (§5.4), ≈ 7.3 per g | |
| Flip ratio | **0.9** (FLIP 0.9 / PIC 0.1) | |
| Over-relaxation | **1.9** | |
| Pressure iterations | **8** | |
| Particle separation iterations | **1** | |
| Drift compensation | coded (stiffness k = 1.0, rest density = mean density of fluid cells, computed once after each `flip_init`), but **effectively disabled**: the Q8.24 sum of the densities overflows (> 128) and the rest density ends up ≤ 0, so the `restDensity > 0` test fails (quirk 9) | **[E]** |
| Wall collision | clamp to [h + r, (fNumX−1)·h − r] × [h + r, (fNumY−1)·h − r] = [0.064, 0.701] × [0.064, 0.746]; the velocity component is multiplied by **−0.9** (bounce) | differs from the reference (which zeroes it) |

### 8.3 Initial state (`flip_init`) [S][E]
- `s[i][j] = 0` on the border (i = 0, i = 16, j = 0, j = 17), `1` inside. All velocities 0.
- Hexagonal lattice, filled column by column from the left (a "dam break"):
  `dx = 2r = 0.038`, `dy = √3/2·dx = 0.0329`;
  for `i = 0..16`, `j = 0..17`: `x = h + r + dx·i + (j odd ? r : 0)`, `y = h + r + dy·j`;
  keep the particle if `x < 16h − r` and `y < 17h − r`; stop at 140 particles.
- Result: a full-height column on the left 7–8 LEDs that collapses into a 5–6 row deep pool **[E]**.

### 8.4 Frame (`water_frame`) [S][E]
```c
if (idle_ms > 9999) goto_sleep();
disable TIM1 IRQs;
integrate_particles(gx, gy);      // 0x0840  v += g*dt; p += v*dt; wall clamp/bounce
push_particles_apart(1);          // 0x093C  spatial hash on the same 17x18 grid, min dist 2r, + wall clamp
transfer_velocities_to_grid();    // 0x0E56  also classifies cells: SOLID(s==0) / FLUID(has particle) / AIR
update_particle_density();        // 0x0C90  bilinear splat (cell-centred), rest density computed once
solve_incompressibility(8);       // 0x1224  Gauss-Seidel, over-relaxation 1.9, drift compensation
transfer_velocities_to_particles(0.9); // 0x138C  FLIP/PIC blend
render_cells();                    // 0x1742
enable TIM1 IRQs;
wfi x3;                            // tiny pause (next TIM1/TIM2 interrupts)
```
Frame time on the real MCU ≈ 680 000 instructions ≈ **10–15 ms (~70–90 fps)** **[E]** (no explicit
frame limiter; the simulation advances 0.016 per frame).

### 8.5 Rendering [S][E]
For each interior cell `i = 1..15, j = 1..16`: LED `(x = i−1, y = j−1)` is **on iff `cellType` is
FLUID** (≥ 1 particle in the cell). No brightness levels, no particle smoothing.

---

## 9. HEART mode

### 9.1 Data
- `BMP_HEART_BIG` (0x46BC) and `BMP_HEART_SMALL` (0x47AC), 15 × 16 (see `keychain_data.h`).
- Up to **120 particles** (`struct { float x, y, vx, vy; uint8 px, py, delay; }`, 20 bytes,
  RAM 0x200033D0), built from the lit pixels of `BMP_HEART_SMALL` (row-major, top row first):
  `px = column (0..14)`, `py = 15 − row`, `x = px + 0.5`, `y = py + 0.5`, `v = 0`, `delay = 0`.
  `fx_state = 0`, `heart_frame = 0`, `fx_timer = 0`, `activity_reset()`.

### 9.2 Heart sub-states (`fx_state`)
Each frame ends with `Delay_Ms(50)` (except the final crumble frame) → ~20 fps.

**State 0 — heartbeat [S][E]**
```c
c = heart_frame++ % 36;
bmp = (c <= 1 || (c >= 5 && c <= 6)) ? BMP_HEART_BIG : BMP_HEART_SMALL;
draw(bmp);
```
"Lub-dub" double beat: big heart for 2 frames, small for 3, big for 2, small for 29 →
period 36 frames. Measured in emulation: big 102 ms, small 153 ms, big 102 ms, small 1478 ms,
**period 1.835 s (≈ 33 bpm)** **[E]**.
Transition: if `d1 <= 4.0` (no jolt this frame) **and** `idle_ms > 9999` → initialise the crumble
and go to state 1.

**Crumble initialisation (state 0 → 1) [S]** — deterministic pseudo-random scatter, for particle k:
```c
p.delay = (py*5 + px*3 + k*7) % 18;               // frames before it starts falling
p.vx    = ((px*11 + k*37 + py*17) & 31) - 16) * 0.008f;   // -0.128 .. +0.120
p.vy    = -(0.055f + 0.008f * ((k + px) & 7));     // initial downward speed
p.x = px + 0.5f;  p.y = py + 0.5f;
fx_state = 1;  fx_timer = 0;
```

**State 1 — crumble ("sand") [S]**
```c
for each particle:
   if (p.delay) { p.delay--; continue; }
   p.vy -= 0.035f;                 // gravity (pixels/frame^2)
   p.x += p.vx;  p.y += p.vy;
   if (p.x < 0)  { p.x = 0;  p.vx = -p.vx * 0.35f; }
   if (p.x > 14) { p.x = 14; p.vx = -p.vx * 0.35f; }
   if (p.y < 0)  { p.y = 0;  p.vy = 0; p.vx *= 0.7f; }   // floor + friction, no ceiling
render particles;   // LED (clamp((int)(x+0.5),0,14), clamp((int)(y+0.5),0,15)); particles may overlap
```
- If `d1 > 4.0` (motion) during state 1 → **reassemble** (state 2): every particle gets
  `delay = (remaining_index & 7)`, `vx = vy = 0`; `fx_timer = 0`.
- Else `fx_timer += 50`; when `fx_timer > 2499` (50 frames ≈ **2.5 s**) → **sleep**.

**State 2 — reassemble [S]**
```c
arrived = 0;
for each particle:
   if (p.delay) { p.delay--; continue; }
   tx = p.px + 0.5f; ty = p.py + 0.5f;
   if (|tx - p.x| < 0.12f && |ty - p.y| < 0.12f) { p.x = tx; p.y = ty; arrived++; }
   else { p.x += (tx - p.x) * 0.38f;  p.y += (ty - p.y) * 0.38f; }
if (arrived >= count) { fx_state = 0; heart_frame = 0; fx_timer = 0; activity_reset(); }
render particles;
```

---

## 10. LOVE mode and other screens

### 10.1 LOVE [S][E]
```c
love_start(): letter = 0; timer = 0; clear(); draw(LOVE_LETTERS[0]); matrix_start();
love_tick():  if (idle_ms > 9999) goto_sleep();
              timer += 40;
              if (timer > 1099) { timer = 0; letter = (letter + 1) & 3; }
              clear(); draw(LOVE_LETTERS[letter]); Delay_Ms(40);
```
Letter order **L, O, V, E**, each 28 frames × ~40.6 ms ≈ **1.10–1.15 s** (measured) **[E]**.

### 10.2 Bitmap drawing convention [S]
`draw(bmp)`: for bitmap row `r = 0..15` (top to bottom) and column `c = 0..14`, pixel
`(x = c, y = 15 − r)`, i.e. index `c*16 + (15 − r)`. Only lit pixels are set (after a clear).

### 10.3 Pixel coordinates
`idx = x*16 + y`, `x = 0..14` left→right, `y = 0..15` bottom→top (y = 0 is the "floor" for the
water and the heart crumble).

### 10.4 Glyphs
The 4 letter glyphs are independent 15×16 images.

### 10.5 "ERR" screen [S]
`BMP_ERR` is **15 × 7** (0x4650). It is drawn **rotated 180°** compared with the other bitmaps:
stored row `r = 0..6` → `y = 4 + r`, stored column `c` → `x = 14 − c`. Shown for 1 s, then
system reset.

---

## 11. LED matrix driver (charlieplexing with TIM1 + DMA)

### 11.1 Principle
16 pins PB0..PB15. The display is scanned one **"high" pin** at a time (16 phases). During phase
`k`, pin `k` drives **1**, the pins of the LEDs to light in that phase drive **0**, every other pin is
**Hi-Z** (analog input). 16 × 15 = 240 LEDs. The CPU never touches the pins during refresh: TIM1
events trigger 5 DMA channels in **circular mode** (16 entries each).

### 11.2 LED addressing [S][E]
```c
code = LED_MAP[idx];            // keychain_data.h, permutation of 0..239
high = code / 15;               // pin driven 1 (LED anode, assumed)
slot = code % 15;
low  = slot + (slot >= high);   // pin driven 0 (LED cathode)
```

### 11.3 Per-phase buffers (RAM) [S]
| Buffer | Size | Content for phase k |
|---|---|---|
| `cfg_lo[16]` (0x20000040) | u32 | GPIOB **CFGLR** image (pins 0–7): nibble `0x3` (output PP 50 MHz) for pin k and each LED cathode of phase k, `0x0` elsewhere |
| `cfg_hi[16]` (0x20000000) | u32 | GPIOB **CFGHR** image (pins 8–15), same |
| `out[16]` (0x20003370) | u32 | `1 << k` (OUTDR value: only the high pin is 1) |
| `allhigh[16]` (0x20003330) | u32 | `0xFFFFFFFF` (BSHR: set all outputs to 1 = blank) |
| `ccr3[16]` (0x200033B0) | u16 | compare value for the light-on instant (brightness compensation) |

Initial `cfg_*`: only pin k's own nibble = 0x3 (from .data). `set_pixel(idx, on)` sets/clears the
cathode nibble in phase `high` and recomputes `ccr3[high]`.

### 11.4 Timer and DMA [S][E]
- **TIM1**: prescaler 20 (÷21), period 599 → 600 ticks per phase, **5714 phases/s → 357 Hz full refresh**.
- CCR1 = 1, CCR2 = 1, CCR4 = 1, CCR3 = per-phase value (loaded by DMA). DMA requests: UP, CC1..CC4.

| TIM1 event | DMA1 channel | Memory → peripheral | Effect |
|---|---|---|---|
| UP (t = 0) | CH5 | `allhigh[k]` → GPIOB_BSHR | all outputs 1 → no current (blank) |
| CC1 (t = 1) | CH2 | `cfg_lo[k]` → GPIOB_CFGLR | select output pins of phase k |
| CC2 (t = 1) | CH3 | `cfg_hi[k]` → GPIOB_CFGHR | idem pins 8–15 |
| CC4 (t = 1) | CH4 | `ccr3[k]` (16-bit) → TIM1_CH3CVR | set the light-on time |
| CC3 (t = ccr3) | CH6 | `out[k]` → GPIOB_OUTDR | high pin = 1, cathodes = 0 → **LEDs on** until next UP |

DMA config for all: memory increment, peripheral fixed, 32-bit (CH4: 16-bit), circular, high
priority, 16 transfers.

### 11.5 Brightness compensation [E]
`ccr3[k] = 598 − n` where `n` = number of LEDs lit in phase k → on-time = **n + 2 ticks**
(0.29 µs per tick). More LEDs sharing one high-side pin → proportionally longer on-time, so all
LEDs look equally bright. (The on-time is a small fraction of the 600-tick slot: the display runs at
a low duty cycle, which saves power. The exact visual brightness should be checked on hardware
before copying the numbers.)

### 11.6 Start / stop [S]
- `matrix_init()` (0x1972): enable GPIOB/TIM1 (APB2) and DMA1 (AHB) clocks, GPIOB all 16 pins
  `GPIO_Init` mode analog/Hi-Z (0x0), fill `out[k] = 1<<k`, `ccr3[k] = 600`, `allhigh[] = 0xFF…`,
  clear all 240 pixels, init DMA CH6/CH2/CH3/CH5/CH4 (§11.4), TIM1 base (PSC 20, ARR 599),
  CCR1 = CCR2 = CCR4 = 1, CCR3 = 600, `TIM_DMACmd(UP|CC1|CC2|CC3|CC4)`, `TIM_ITConfig(UP|CC1|CC3)`,
  enable TIM1_UP/TIM1_CC IRQs.
- `matrix_start()` (0x1B5A): disable DMA channels, re-arm TIM1 DMA/IRQ, enable DMA CH2–CH6,
  reset TIM1 counter, enable TIM1. Called after every frame change in HEART/LOVE (resynchronises
  the 5 circular DMA pointers to phase 0).
- `matrix_off()` (0x1C00): TIM1 DMA/IRQ off, TIM1 off, DMA off, GPIOB `BCR = 0xFFFF`,
  `CFGLR = CFGHR = 0` (all Hi-Z).

### 11.7 Porting advice
Any method that can drive 16 tri-state pins works. A simple portable implementation: a timer ISR
at ~6 kHz that, for phase k, sets all 16 pins Hi-Z, then configures pin k = 1 and the phase's
cathodes = 0 for a time proportional to the number of LEDs in that phase. Keep **one high pin at a
time** (the GPIO current limits assume it).

---

## 12. Power management

### 12.1 Sleep entry (`goto_sleep`, 0x1FDE) [S][E]
1. `GPIO_PinRemapConfig(GPIO_Remap_SWJ_Disable, ENABLE)` — SWD pins become GPIO.
2. Clear all pixels, `matrix_start()`, `Delay_Ms(5)` (shows a blank frame), `matrix_off()`.
3. `accel_sleep_config()` (§5.3) — accelerometer stays on at 10 Hz with motion interrupt.
4. All GPIO ports A–D: `OUTDR = 0xFFFF`, all pins **input pull-up**.
5. `matrix_off()` again (GPIOB back to Hi-Z/analog).
6. EXTI: PA7 floating input, EXTI7 rising edge, NVIC IRQ 39 enabled.
7. Enable PWR clock, `PWR_EnterSTOPMode(PWR_Regulator_LowPower, PWR_STOPEntry_WFI)`.
8. On wake-up (any EXTI7 edge): `PFIC->CFGR = 0xBEEF0080` → **system reset** → normal boot,
   saved mode restored.

### 12.2 Wake sources
- **Motion**: accelerometer INT1 (X or Y high-pass > ~0.93 g) → PA7 rising edge **[S]**.
- **Button**: reset (NRST) — not handled in software **[I]**.

### 12.3 Idle timeout
`idle_ms > 9999` (10 s without sustained motion, §6.1) in WATER and LOVE → sleep immediately.
In HEART → crumble animation (2.5 s), then sleep. **[E]**

---

## 13. RAM variables (for reference) [S]

| Address | Name | Type | Notes |
|---|---|---|---|
| 0x20000000 / 0x20000040 | cfg_hi[16] / cfg_lo[16] | u32 | LED phase config images (.data initialised) |
| 0x20000080 | i2c_addr | u8 | 0x32 default, 0x30 fallback |
| 0x20000084 | mode | u32 | 0 HEART, 1 WATER, 2 LOVE (.data default 1) |
| 0x20000088 | SystemCoreClock | u32 | 72 000 000 |
| 0x20000090–B8 | float constants | f32 | 0.5, 0.35, 2²⁴, 0.6, 0.008, 0.055, 0.035, 14.0, 0.7, 0.12, 0.38 |
| 0x200000BC / C0 | love_timer / love_letter | u32 / u8 | |
| 0x200000C4 / C8 / CC / D0 | flip maxY / maxX / restDensity / invSpacing | Q24 | |
| 0x200000D8 | wfi_count | u32 | water frame pacing |
| 0x200000DC | prev_ms | u32 | |
| 0x200000E0 / E4 / E8 | fx_state / heart_frame / fx_count | u8 / u32 / u16 | heart effect |
| 0x200000EC / F0 | shake_dir y / x | Q24 | |
| 0x200000F4 | shake_count | u8 | |
| 0x200000F8 / FC / 100 | shake_last / shake_start / shake_lockout_until | ms | |
| 0x20000108 | fx_timer | u32 | crumble duration (+50 per frame) |
| 0x2000010C / 110 / 114 | last_activity_ms / idle_ms / moving_ms | ms | |
| 0x20000118 / 11C | ref_gy / ref_gx | Q24 | |
| 0x20000120 / 124 | last_gy / last_gx | Q24 | |
| 0x20000128 | millis | u32 | TIM2 |
| 0x2000013C / 1C8 | cellParticleIds[140] / firstCellParticle[307] | u8 | FLIP spatial hash |
| 0x200002FC | cellType[306] | u8 | 0 FLUID, 1 AIR, 2 SOLID |
| 0x20000430 | s[306] | Q24 | 1 open / 0 wall |
| 0x200008F8 | particleDensity[306] | Q24 | |
| 0x20000DC0 / 1288 | dv / du (weights) | Q24 | |
| 0x20001750 / 1C18 | prevV / prevU | Q24 | |
| 0x200020E0 / 25A8 | v / u | Q24 | |
| 0x20002A70 / 2ED0 | particleVel / particlePos [140][2] | Q24 | |
| 0x20003330 / 3370 / 33B0 | allhigh[16] / out[16] / ccr3[16] | | LED DMA buffers |
| 0x200033D0 | heart particles[120] | 20 B each | |
| 0x20005000 | top of stack | | |

---

## 14. Quirks and bugs found
1. **Mode order** differs from the user's description (WATER → LOVE → HEART).
2. "ERR" bitmap is drawn rotated 180° compared with all other bitmaps.
3. `set_pixel()` counts lit LEDs into a register that is not cleared first; with the values that
   actually occur the result is still `598 − n` (checked by emulation), but a re-implementation
   should simply count the LEDs.
4. Dead variables: EXTI flag (0xEB), matrix re-init flag (0xEA, never set), 0x104 and 0x12C
   (written, never read), brightness-compensation disable flag (0xD4, always 0).
5. IWDG-reset path exists but the firmware never starts the IWDG.
6. SWD is disabled before every sleep → to reflash, connect while awake or keep the board in
   reset/boot mode. The new firmware leaves SWD enabled.
7. In HEART crumble, particles do not collide with each other: they pile up on the bottom row
   (several particles can share one LED).
8. Particle positions are `px + 0.5` and are rendered at `(int)(x + 0.5)` = `px + 1`, so the particle heart
   (crumble/reassemble) is drawn **one pixel right and one pixel up** compared with the bitmap heart.
   When reassembly ends, the bitmap heart reappears and the image jumps by one pixel **[E]**.
   A re-implementation can render with `(int)x` to avoid this (or keep it for an exact copy).
9. FLIP rest density overflow (`flip_update_density`, 0x0E04–0x0E34): the densities of all fluid cells
   are summed in Q8.24 (range ±128). With ~120 fluid cells the sum wraps negative, so
   `restDensity` ≈ −1.4 and drift compensation never runs. A float re-implementation that keeps
   compensation enabled gives visibly livelier water (~100 LEDs lit at rest instead of 75–90).
   `firmware/app/kc_flip.c` reproduces the overflow.

---

## 15. Porting guide

### 15.1 Hardware abstraction needed
| HAL function | Original implementation |
|---|---|
| `millis()` | TIM2 1 kHz IRQ |
| `delay_ms(n)` / `delay_us(n)` | SysTick busy wait |
| `accel_read_reg / accel_write_reg` | bit-banged I²C PA3/PA4 (any I²C works) |
| `accel_read_xy(int16*x, int16*y)` | 6-byte burst from 0x28, `>> 6` |
| `led_set(idx, on)`, `led_clear()`, `led_show()` | charlieplex driver §11 |
| `settings_load() / settings_save(mode)` | flash page, format §7.4 (any NVM) |
| `sleep_until_motion()` | accel low-power config + EXTI + STOP + reset |

### 15.2 Things to keep identical for the same "feel"
- Gravity scale `0.35 × raw` with raw ≈ 20.8 LSB/g (i.e. ≈ 7.3 units per g); sign convention
  `gx = +X`, `gy = −Y` (adapt to the new accelerometer mounting).
- FLIP parameters (§8.2) and fixed `dt = 0.016` per frame at roughly 60–90 fps.
- Motion thresholds 4.0 / 9.0, 180 ms sustained motion, 10 s idle, shake = 6 reversals,
  100–550 ms between jolts, 2.5 s window, 1.5 s lockout.
- Frame delays: HEART 50 ms, LOVE 40 ms (+ draw time).

### 15.3 Notes for a Cortex-M4F target (e.g. PY32F403)
- The FLIP code can use native `float` instead of IQ24: same algorithm, simpler code,
  and likely faster on an FPU.
- The CH32 "TIM1 events → DMA → GPIO CFG registers" trick depends on STM32-F1-style
  CRL/CRH registers. On MCUs with a MODER register (2 bits per pin), the same scheme works by
  DMA-writing MODER/ODR, or use the ISR approach of §11.7.
- Keep the flash settings in the last page of the new MCU's flash, with the same magic/complement
  check.

---

## 16. Verification by emulation (how to reproduce)

`tools/sim_firmware.py` runs the original binary from `main()` in Unicorn with the WCH XW
instructions emulated (`tools/xw.py`), a mocked accelerometer (scenario functions), `millis`
driven by executed instructions and delays, and LED frames captured from `set_pixel()`.

```sh
tools/.venv-macos/bin/python -I tools/sim_firmware.py firmware/original_firmware_CH32V203C8T6.bin \
    shake love_idle heart_idle heart_wake idle tilt > firmware/sim/sim_results.txt
```

Results are in `firmware/sim/sim_results.txt` (event log + ASCII frames). Summary in §16.1.

### 16.1 Results

Accelerometer input is in raw counts (20.8 counts per g). "Shake" means alternating ±2.5 g X jolts every
200 ms for 1.6 s. Timing uses a CPU-time scale; heart and LOVE timings come from runs at 1.5 cycles/instruction.

| Scenario | Input | Observed (emulated original firmware) |
|---|---|---|
| `idle` | device upright, no motion | WATER: dam-break column collapses into a 5–6 row pool (77–92 LEDs lit); **sleep at 10.06 s** |
| `tilt` | upright, 45° tilt at 3–4 s, upright again | Water surface slants towards +X while tilted, then sloshes back (visible waves), settles in ~1–2 s |
| `shake` | shakes at 2, 6, 10 s | mode **WATER → LOVE (3.0 s) → HEART (7.0 s) → WATER (11.0 s)**; each shake is recognised ~1.0 s after it starts; the water splashes up during the shake |
| `love_idle` | one shake, then still | LOVE: L/O/V/E, **1.10–1.15 s per letter** (40.6 ms frames); sleep 10 s after the last motion (13.6 s) |
| `heart_idle` | two shakes, then still | HEART heartbeat: **big 102 ms, small 153 ms, big 102 ms, small 1478 ms (period 1.835 s)**; crumble starts 10 s after the last motion (17.7 s); **sleep 2.8 s later** (20.5 s) |
| `heart_wake` | as above + tilt at 18.6 s | crumble at 17.7 s, **reassemble at 18.7 s**, back to heartbeat at 19.7 s (≈1 s) |

Example frames (from `sim_results.txt`, `#` = LED on, top row = y 15):
```
WATER at rest        WATER tilted 45°     HEART (small)        LOVE "O"
...............      ...............      ...............      ...............
...............      ...............      ...............      ...#########...
...............      ..............#      ...............      ..###########..
...............      ..............#      ...###...###...      .###.......###.
...............      ..............#      ..####...####..      .##.........##.
...............      .............##      .######.######.      .##.........##.
...............      ............###      .#############.      .##.........##.
...............      ...........####      .#############.      .##.........##.
...............      ...........####      ..###########..      .##.........##.
...............      .........######      ...#########...      .##.........##.
.#.###..#.#.###      ........#######      ....#######....      .##.........##.
.##.###########      .......########      .....#####.....      .##.........##.
###############      ......#########      ......###......      .###.......###.
###############      .....#.########      .......#.......      ..###########..
###############      ....###########      ...............      ...#########...
###############      ...############      ...............      ...............
```

---

## 17. Status on the real board
The new firmware (`firmware/ch32v203`), which uses the LED addressing, LED timing and accelerometer axes described
here, was flashed on 2026-12-26 and works as expected on the board.

Not checked: button wiring (NRST?), LED1 function (charger status?), and measured values for the LED duty cycle
and the water frame rate.

---

## 18. Memory map and tools

### 18.1 Flash of the original firmware
| Range | Content |
|---|---|
| `0x0000` | `j handle_reset` (0x2B04) |
| `0x0004–0x00FF` | Vector table (mtvec = 0x4, vectored mode) |
| `0x0100–0x40B0` | Code (~16 KB, 115 functions, GCC `-Os -msave-restore`, WCH SDK) |
| `0x40B0–0x4470` | 4 glyphs 15×16, 1 byte/pixel, stored E, V, O, L (shown one at a time in the order L, O, V, E) |
| `0x4470–0x4650` | `u16[240]`, a permutation of 0..239: logical pixel → charlieplex pin pair |
| `0x4650–0x46BC` | "ERR" bitmap (15×7) |
| `0x46BC–0x489C` | Big heart and small heart bitmaps (15×16) |
| `0x48AC–0x58AC` | IQmath square-root table |
| `0x58AC` | `__clz_tab` (libgcc) |
| `0x59AC–0x5A68` | `.data` initial values (copied to 0x20000000), several float constants |
| `0x5A68–0xFFFF` | Erased |

Erased flash reads as `0xE339E339`, not `0xFF`.

Interrupt handlers: NMI 0x178C, HardFault 0x178E, TIM1_UP 0x1C70, TIM1_CC 0x1C82,
EXTI9_5 0x29A2, TIM2 0x29BA, everything else → `Default_Handler` 0x2B02 (infinite loop).

### 18.2 Other parts on the PCB
- USB-C connector: power and charging only, USB is not used by the firmware
- SOT-23-5 IC (regulator or Li-ion charger), battery wire on the `+` pad
- Debug pads `dio` / `vcc` / `gnd` / `clk`, extra pads `3V3` and `G`

### 18.3 Tools
Run them with `tools/.venv-macos/bin/python` (setup in `README.md`).

| Tool | Purpose |
|---|---|
| `tools/disasm_ch32.py` | Recursive-descent disassembler → `firmware/disasm/` (`firmware.S`, `functions.txt`); names come from `symbols.txt`, those ending in `?` are guesses |
| `tools/xw.py` | Decoder for WCH's **XW** instructions (compressed byte/halfword load/store), unknown to capstone and Unicorn |
| `tools/emu_ch32.py` | Unicorn harness: call any function of the original firmware |
| `tools/sim_firmware.py` | Runs the whole original firmware with a simulated accelerometer → `firmware/sim/sim_results.txt` |
| `tools/extract_data.py` | Writes the LED map and bitmaps → `firmware/port/keychain_data.h` |

```sh
P="tools/.venv-macos/bin/python"; FW=firmware/original_firmware_CH32V203C8T6.bin
$P tools/disasm_ch32.py $FW firmware/disasm 40B0 firmware/disasm/symbols.txt
```

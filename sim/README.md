# Key-chain simulators

Try the firmware on a computer or a phone before flashing it. The simulators run **the same C code** as the board:

```
firmware/app/          portable firmware code (no libc, no hardware access)
  kc_app.c/.h          motion tracking, shake gesture, idle sleep, WATER / LOVE / HEART
  kc_scenes.c/.h       SAND, PONG, MAZE
  kc_flip.c/.h         FLIP water simulation (Q8.24 fixed point)
  kc_hal.h             the 7 hardware functions each target implements
firmware/port/keychain_data.h   bitmaps + LED map
sim/common/sim_hal.c   simulated board: clock, accelerometer, sleep/wake, flash
sim/pc/                PC simulator (SDL2)
sim/web/               web / phone simulator (WebAssembly)
sim/tests/             scenario tests
```

## New scenes

The order of all scenes is in the [main README](../README.md).

| Scene | What it does |
|---|---|
| SAND | Grains pour from a wandering point at the top. When half the screen is filled, a drain opens at the bottom and widens until the screen is empty, then it starts again |
| PONG | Tilt left/right to move the bottom paddle (about 30° reaches the edges); the top paddle is the CPU. The score shows after each point (CPU above, you below); first to 5 wins |
| MAZE | The blinking ball rolls with gravity, about 8 pixels per second. Turn the key-chain to bring it out through the gap at the top right; a new random maze follows |

These three sleep after 30 s without motion instead of 10 s. In PONG and MAZE, tilting by about 10° counts as motion.

**Shake gesture:** 4 back-and-forth strokes of about 1 g within 2.5 s, in the plane of the display
(sideways or up/down, not towards you). After a scene change, shakes are ignored for 1 s and until the
shaking stops.

## PC simulator (Windows, macOS, Linux)

**Windows** (no Visual Studio needed; uses the Zig C compiler from pip and downloads SDL2 once):

```powershell
powershell -ExecutionPolicy Bypass -File sim\pc\build_windows.ps1
build\keychain_sim.exe
```

**macOS**: `brew install sdl2-compat`, then `sh sim/pc/build_unix.sh && ./build/keychain_sim`
**Linux**: `sudo apt install build-essential libsdl2-dev`, then the same script.

| Control | Action |
|---|---|
| Mouse drag around the key-chain, or ← → | turn it (the water follows gravity) |
| ↑ ↓ | lay it flat / stand it up |
| Space | shake (next scene) |
| B | press the button (reset; also wakes it) |
| 0 | upright · **C** LED colour · **Esc** quit |

The window title shows the scene, the idle time and the shake progress. The bar at the top fills
up until sleep, and the 4 squares count the strokes of a shake. The scene is saved in
`keychain_sim_flash.bin`, in the folder you start it from. Options: `--no-accel` (ERR screen),
`--speed 2` (run twice as fast).

## Web / phone simulator

`sim/web/keychain_sim.html` is a single file: open it in any browser. Rebuild it after changing the C
code with `tools/.venv-macos/bin/python sim/web/build_web.py` (or any Python with `ziglang`, or `zig` in PATH).

Controls: drag on the key-chain, the Turn and Lay flat sliders, the Shake and Press button buttons,
and the same keys as on the PC. On a phone, **Use phone motion** feeds the phone's own
accelerometer to the firmware: tilt the phone to move the water, shake it to change scene. Phone
browsers only allow motion access on an https page, so use the online version linked in the [main README](../README.md).
If the water flows the wrong way, press **Flip axes**. Lock the screen in portrait.

`.github/workflows/pages.yml` publishes the file on GitHub Pages each time it changes on `master` or `main`.

## Scenario tests

```sh
./build/test_scenarios        # build\test_scenarios.exe on Windows
```

It covers all scenes and the shake gesture. The checks for WATER, LOVE and HEART come from running the
**original firmware binary** in the emulator (`tools/sim_firmware.py`, ANALYSIS.md §16.1) with the same inputs:

| Check | Original firmware | Rewrite |
|---|---|---|
| Water at rest | 5 full rows, 75–92 LEDs | 5 full rows, ~76 LEDs |
| Sleep when still | 10.06 s | 10.02 s |
| Shake to scene change | 1.0 s | about 0.6 s (easier on purpose) |
| LOVE letter time | 1.10–1.15 s | 1.14 s |
| Heartbeat period | 1.835 s | 1.836 s |
| Heart crumble → sleep | starts 17.7 s, sleeps 2.8 s later | 17.8 s, 2.6 s later |
| Motion during crumble | reassembled by 19.7 s | 19.4 s |
| Sleep, wake on motion, scene restored, ERR screen | yes | yes |

The water was also compared step by step with the original's own functions in the emulator: the particles match
closely for the first 10 frames, then drift apart because the fluid is chaotic. The water level and the sloshing
after a tilt stay the same.

## What the simulators model, and what they don't

- **Time:** a WATER frame takes 14 ms, like on the board. Other scenes take 1 ms plus their own delay (HEART 50 ms,
  others 40 ms).
- **Accelerometer:** about 20.8 counts per g, like the original's ±16 g setting. A shake is
  modelled as alternating ±2.5 g jolts, 200 ms apart, for 1.6 s.
- **Sleep and wake:** while asleep, the sensor is polled at 10 Hz, and a change of more than
  ~0.93 g on X or Y wakes the device, like the board's low-power interrupt setting. The real
  interrupt uses the chip's high-pass filter, so waking on the board may feel slightly different.
- **Not modelled:** the LED driver (TIM1 + DMA charlieplexing), the real I²C bus, STOP mode, and
  the flash erase/program. `tools/test_board_port.py` checks those with the real firmware binary.

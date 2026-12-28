# Keychain Wave

New firmware for a small LED key-chain: a 15 × 16 LED matrix, an accelerometer and a CH32V203 RISC-V
microcontroller. The board's original firmware was reverse engineered, rewritten in portable C and extended with
new scenes and an easier shake gesture.

<img src="images/keychain-model.jpg" alt="The small LED key-chain, showing a wave; insets show its heart and L, O, V, E screens" width="480">

*The supported key-chain, in the seller's product picture.*

## Which key-chain is this for?

This firmware is for the **small model** shown above, which can be bought on AliExpress.

**Do not flash it on the big model:** that one has a different chip and needs a different custom firmware, which is in
a separate repository.

### ▶ [Try it in your browser](https://systemik.github.io/keychain-wave/)

It runs the same C code as the board, compiled to WebAssembly. On a phone, press **Use phone motion**, then tilt and
shake the phone itself. You can also download [`sim/web/keychain_sim.html`](sim/web/keychain_sim.html) and open it
offline.

![The web simulator showing the WATER scene](images/web-simulator.jpg)

## Scenes

A light shake goes to the next scene: about 4 back-and-forth strokes, sideways or up/down.

**WATER → LOVE → HEART → SAND → PONG → MAZE → WATER**

| Scene | What it does |
|---|---|
| WATER | Fluid simulation: the water follows gravity |
| LOVE | The letters L, O, V, E, one at a time |
| HEART | A heartbeat; left alone, the heart crumbles like sand before sleeping |
| SAND | Sand piles up to mid level, then drains through the bottom |
| PONG | Tilt left/right to move the bottom paddle; first to 5 wins |
| MAZE | Turn the key-chain to roll the blinking ball out through the gap at the top right |

Without motion the key-chain sleeps after 10 s (30 s in SAND, PONG and MAZE). Moving it or pressing its button
wakes it in the same scene. An "ERR" screen means that the accelerometer does not answer.

![The six scenes: WATER, LOVE, HEART, SAND, PONG and MAZE](images/scenes.png)

## Project layout

| Path | Content |
|---|---|
| `firmware/app/` | The firmware's behaviour, in portable C (no libc, no hardware access) |
| `firmware/ch32v203/` | PlatformIO project for the board: hardware support + `firmware/app` |
| `sim/` | Desktop and web/phone simulators and scenario tests, see [`sim/README.md`](sim/README.md) |
| `tools/` | Flashing, tests and reverse-engineering tools |
| [`ANALYSIS.md`](ANALYSIS.md) | Full specification of the original firmware and hardware |

## Hardware

![The board: CH32V203 in the middle, debug pads on the left, button on the right, USB-C at the bottom](images/board.jpg)

| Part | Detail |
|---|---|
| Microcontroller | WCH CH32V203C8T6: 32-bit RISC-V, 64 KB flash, 20 KB RAM, no FPU, run at 72 MHz |
| Display | 15 × 16 LEDs, charlieplexed on PB0–PB15 (other side of the board) |
| Accelerometer (U2) | LIS3DH-compatible, I²C on PA3 (SDA) and PA4 (SCL), interrupt on PA7 |
| Power | Battery wires at the top left; USB-C, not used for data by the firmware |
| Debug pads | `dio`, `vcc`, `gnd`, `clk` |

To flash it you need a **WCH-Link** probe, and pogo pins or soldered wires to reach the pads.

**Check that your board matches before flashing.** The [big model](#which-key-chain-is-this-for) has a different
chip, and other similar-looking key-chains may differ too. Make a
[backup](#back-up-your-board) first.

## Setup

### macOS (Apple Silicon)

Needs the Xcode command line tools, [Homebrew](https://brew.sh) and [PlatformIO](https://platformio.org).

```sh
git clone https://github.com/systemik/keychain-wave.git && cd keychain-wave
brew install sdl2-compat
pio pkg install -g -p https://github.com/Community-PIO-CH32V/platform-ch32v.git
python3 -m venv tools/.venv-macos
tools/.venv-macos/bin/pip install capstone==5.0.9 unicorn==2.1.4 ziglang==0.17.1
```

To flash, also download `wlink-v0.1.3-macos-arm64.tar.gz` from the
[wlink releases](https://github.com/ch32-rs/wlink/releases/tag/v0.1.3) and put the `wlink` program in
`tools/wlink/wlink-macos-arm64/`. The probe needs no driver.

### Windows

1. Install [Git](https://git-scm.com) and [Python](https://www.python.org), then in PowerShell:

   ```powershell
   git clone https://github.com/systemik/keychain-wave.git
   cd keychain-wave
   py -m pip install platformio
   py -m platformio pkg install -g -p https://github.com/Community-PIO-CH32V/platform-ch32v.git
   ```

2. Download `wlink-v0.1.3-win-x64.zip` from the [wlink releases](https://github.com/ch32-rs/wlink/releases/tag/v0.1.3)
   and extract it into `tools\wlink\`, which gives `tools\wlink\wlink-win-x64\wlink.exe`.
3. Check that the probe is in [RV mode](#the-probe). Do this before the next step, because WCH's own tool no longer sees
   the probe afterwards.
4. Give the probe the **WinUSB** driver with [Zadig](https://zadig.akeo.ie):
   - Options → List All Devices
   - Select `WCH-LinkRV (Interface 0)`, USB ID `1A86 8010 00`. Leave Interface 1 alone: it is the probe's serial port.
   - Choose WinUSB → Replace Driver
5. `tools\wlink\wlink-win-x64\wlink.exe list` must now show the probe.

To go back to WCH's driver: Device Manager → WCH-LinkRV → Update driver → Browse my computer → Let me pick → WCH's
driver. According to wlink's documentation, its x86 build (`win-x86.zip`) works with WCH's driver, without Zadig; this
was not tried here.

The simulators build on [Windows and Linux](sim/README.md) too.

## Build, test and flash

**The board only answers while it is awake:** start the flash command, then shake the board or press its button.

### macOS

```sh
sh sim/pc/build_unix.sh && ./build/test_scenarios       # behaviour tests
./build/keychain_sim                                    # try it on the desktop

pio run -d firmware/ch32v203                            # build for the board
tools/.venv-macos/bin/python tools/test_board_port.py   # run that binary on simulated hardware
tools/flash_board.sh                                    # wait for the board, flash, verify
```

`flash_board.sh` can also write another image, for example [your own backup](#back-up-your-board) of the factory firmware:

```sh
tools/flash_board.sh a.bin
```

### Windows

In PowerShell, from the project folder. Paste all the lines together: the `do` line waits for the board, so shake it or
press its button, and the flashing follows at once:

```powershell
py -m platformio run -d firmware/ch32v203
$W = ".\tools\wlink\wlink-win-x64\wlink.exe"
do { & $W --chip CH32V20X --speed low status } until ($LASTEXITCODE -eq 0)
& $W --chip CH32V20X --speed low flash --address 0x08000000 firmware\ch32v203\.pio\build\keychain\firmware.bin
```

To write your own backup instead, replace the file name in the last command with `a.bin`.

### Tuning

Settings worth knowing: `SHAKE_THRESHOLD` (`kc_app.c`) and `KC_SHAKE_JOLTS` (`kc_app.h`) for the shake, and the
`PONG_*` and `MAZE_*` values in `kc_scenes.c`.

## Connecting the board

| WCH-Link probe | Board pad |
|---|---|
| SWDIO | `dio` |
| SWCLK | `clk` |
| GND | `gnd` |
| 3V3 | `vcc` (only if the board has no other power) |

The pads are **not in the same order** as the probe's pins, so follow the names.

### The probe

Use the pins labelled SWCLK and SWDIO. The other side of the same connector has the serial port (RX, TX), which is not
needed here.

| Debug side: use this one | Serial port side |
|---|---|
| ![WCH-Link, side with the SWCLK, SWDIO, GND, 3V3 and 5V labels](images/wch-link-swd-side.jpg) | ![WCH-Link, side with the RX, TX, GND, 3V3 and 5V labels](images/wch-link-uart-side.jpg) |

It must be in **RV mode**: `wlink list` shows it, and the blue LED is off when idle. A blue LED that stays on means
DAP (ARM) mode. To change it:

- **macOS:** the original CH549 WCH-Link needs other firmware, see [`tools/wlink-iap/README.md`](tools/wlink-iap/README.md).
- **Windows:** use WCH's free [WCH-LinkUtility](https://www.wch.cn/downloads/WCH-LinkUtility_ZIP.html). Choose
  WCH-LinkRV as the link mode, then click Set. It needs WCH's driver, so do this before using Zadig. These steps come
  from [WCH's manual](https://www.wch.cn/uploads/file/20220627/1656295134107429.pdf) (in Chinese) and were not tried here.

### Pogo pins

The four debug pads are in one row, so a 4-pin, **2.54 mm pitch** pogo-pin probe reaches them without soldering. Two
models that fit:

| Clip | Handheld |
|---|---|
| <img src="images/pogo-pins-clip.jpg" alt="Clip with 2.54 mm pogo pins" width="560"> | <img src="images/pogo-pins-handheld.jpg" alt="Handheld probe with four 2.54 mm pogo pins" width="110"> |

### If it does not connect

- A loose contact gives failed connections and corrupted reads: press the pins firmly, or solder wires.
- Error `0x55 [0x81, 0x55, 0x01, 0x01]` means that the chip does not answer: it is asleep, unpowered or badly wired.
- WCH-LinkUtility says `the chip type is not matched or status of chip is wrong`: same causes.
- Windows, `wlink` does not find the probe: check the WinUSB driver on Interface 0 (see [Windows setup](#windows)).

### Back up your board

Read the whole flash twice and compare, with the board awake. Keep the file somewhere safe.

macOS:

```sh
W="tools/wlink/wlink-macos-arm64/wlink --chip CH32V20X --speed low"
sh -c "$W dump 0x08000000 0x10000 -o a.bin; $W dump 0x08000000 0x10000 -o b.bin; cmp a.bin b.bin && echo OK"
```

Windows (PowerShell), the two hashes must be equal:

```powershell
$W = ".\tools\wlink\wlink-win-x64\wlink.exe"
do { & $W --chip CH32V20X --speed low status } until ($LASTEXITCODE -eq 0)
& $W --chip CH32V20X --speed low dump 0x08000000 0x10000 -o a.bin
& $W --chip CH32V20X --speed low dump 0x08000000 0x10000 -o b.bin
Get-FileHash a.bin, b.bin
```

## Next step

Port the board support (`firmware/ch32v203/src/main.c`) to the PY32F403.

## The factory firmware

It is not included, because it belongs to its manufacturer. **Back up your board before flashing: that is the only way
back.** The new firmware, the simulators and the scenario tests do not need it. The analysis tools do, and
`tools/test_board_port.py` skips its comparisons with the original LED driver without it. To use them, save your backup
as `firmware/original_firmware_CH32V203C8T6.bin` (git ignores it). The dump used here has the checksum in the `.sha256`
file; yours can differ, because the flash also holds the last scene.

## Credits

- Water simulation: based on Matthias Müller's [Ten Minute Physics](https://matthias-research.github.io/pages/tenMinutePhysics/) FLIP demo (MIT)
- Flashing: [wlink](https://github.com/ch32-rs/wlink)
- Probe firmware update: [wlink-iap](https://github.com/cjacker/wlink-iap) by cjacker (MIT), modified in `tools/wlink-iap/`
- PlatformIO support for the CH32V: [Community-PIO-CH32V](https://github.com/Community-PIO-CH32V/platform-ch32v)

## License

[MIT](LICENSE) for this project's own code and documentation. Third-party material keeps its own terms: see the credits
above and the disclaimer below.

## Disclaimer

This is an independent hobby project, not affiliated with the key-chain's manufacturer or with WCH. The disassembly
of the factory firmware and the data extracted from it belong to their authors, the product picture belongs to its seller, and the probe firmware in
`tools/wlink-iap/firmwares/` belongs to WCH. They are included for repair and study only. Flashing is at your own risk.

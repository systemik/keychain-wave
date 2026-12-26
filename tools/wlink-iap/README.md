# wlink-iap (patched): change the firmware of the WCH-Link probe

For the original **CH549 WCH-Link** only. Its RV (RISC-V) and DAP (ARM) modes are separate
firmwares, so `wlink mode-switch` cannot change them. Based on https://github.com/cjacker/wlink-iap.

Changes from the original: write/verify errors reported by the probe stop the update (the original
ignored them), other probe models are refused, `-p` only prints the probe's type and version, and
the exit status is non-zero on failure.

These commands are for macOS. On Windows, use WCH-LinkUtility instead, see the [main README](../../README.md#the-probe).

```sh
cd tools/wlink-iap
cc -O1 $(pkg-config --cflags libusb-1.0) main.c usb.c $(pkg-config --libs libusb-1.0) -o wlink-iap   # brew install libusb pkgconf
(cd firmwares && shasum -a 256 -c SHA256SUMS)
./wlink-iap -p                                          # read only
./wlink-iap -f firmwares/FIRMWARE_CH549_v2.12.bin       # RV mode: needed for the CH32V203
./wlink-iap -f firmwares/FIRMWARE_DAP_CH549_v2.11.bin   # DAP mode: ARM chips
```

Do not unplug the probe during an update. `./wlink-iap -q` leaves update mode, but do not use it after
a failed update. The firmware files are WCH's, copied from the repository above.

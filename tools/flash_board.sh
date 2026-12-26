#!/bin/bash
# Wait for the key-chain board, flash a firmware image, read it back and check that it runs.
# Usage: tools/flash_board.sh [image.bin] [seconds to wait]    (default: the ch32v203 build, 60 s)
# The board only answers while awake: shake it or press its button after starting this script.
cd "$(dirname "$0")/.." || exit 1
BUILD=firmware/ch32v203/.pio/build/keychain
IMAGE=${1:-$BUILD/firmware.bin}
WAIT=${2:-60}
WLINK=tools/wlink/wlink-macos-arm64/wlink
NM=~/.platformio/packages/toolchain-riscv-xpack/bin/riscv-none-elf-nm
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT

wl() { "$WLINK" --chip CH32V20X --speed low "$@" >"$TMP/log" 2>&1; }
retry() { local end=$((SECONDS + $1)); shift; until wl "$@"; do [ $SECONDS -ge $end ] && return 1; sleep 0.3; done; }
fail() { echo "FAILED: $1"; tail -8 "$TMP/log"; exit 1; }

[ -s "$IMAGE" ] || { echo "no image $IMAGE (run: pio run -d firmware/ch32v203)"; exit 1; }
SIZE=$(stat -f %z "$IMAGE")
"$WLINK" list 2>&1 | grep -q 'RV mode' || { echo "no WCH-Link probe in RV mode"; exit 1; }
echo "Waiting up to $WAIT s for the board: shake it or press its button..."
retry "$WAIT" status || fail "the board does not answer, nothing was written"
echo "Board found. Flashing $IMAGE ($SIZE bytes)..."
retry 10 flash --address 0x08000000 "$IMAGE" || fail "flashing; run this script again"
grep -E 'Flash|Erase|protect' "$TMP/log"
sleep 1
retry 20 dump 0x08000000 "$SIZE" -o "$TMP/back.bin" || fail "reading back"
head -c "$SIZE" "$TMP/back.bin" | cmp - "$IMAGE" || fail "the board's flash differs from the image"
echo "Read-back identical."

[ "$IMAGE" = "$BUILD/firmware.bin" ] || exit 0
sym() { "$NM" "$BUILD/firmware.elf" | awk -v n="$1" '$3 == n { print "0x" $1 }'; }
word() { retry 5 dump "$(sym "$1")" 4 -o "$TMP/w.bin" && od -An -tu4 "$TMP/w.bin" | tr -d ' '; }
a=$(word kc_frames); sleep 1; b=$(word kc_frames); busy=$(word kc_busy_us)
echo "Frame counter: $a -> $b, last frame took $busy us, scene $(word mode) (0 heart, 1 water, 2 love, 3 sand, 4 pong, 5 maze)"
[ -n "$b" ] && [ "$b" != "$a" ] && echo "The firmware is running." || fail "the frame counter does not move"

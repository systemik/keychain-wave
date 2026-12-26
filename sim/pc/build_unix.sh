#!/bin/sh
# Build the key-chain PC simulator and the scenario tests on macOS or Linux.
#   macOS:  brew install sdl2            (Xcode command line tools give "cc")
#   Debian/Ubuntu: sudo apt install build-essential libsdl2-dev
#   sh sim/pc/build_unix.sh && ./build/keychain_sim
set -e
cd "$(dirname "$0")/../.."
CC=${CC:-cc}
mkdir -p build
CORE="firmware/app/kc_app.c firmware/app/kc_flip.c firmware/app/kc_scenes.c sim/common/sim_hal.c"
FLAGS="-std=c11 -O2 -Wall -Wextra -Ifirmware/app -Isim/common"

echo "Building build/test_scenarios"
$CC $FLAGS $CORE sim/tests/test_scenarios.c -o build/test_scenarios

if command -v sdl2-config >/dev/null 2>&1; then
    SDL_CFLAGS=$(sdl2-config --cflags); SDL_LIBS=$(sdl2-config --libs)
elif pkg-config --exists sdl2 2>/dev/null; then
    SDL_CFLAGS=$(pkg-config --cflags sdl2); SDL_LIBS=$(pkg-config --libs sdl2)
else
    echo "SDL2 not found: macOS 'brew install sdl2', Linux 'sudo apt install libsdl2-dev'" >&2
    exit 1
fi
echo "Building build/keychain_sim"
# shellcheck disable=SC2086
$CC $FLAGS $SDL_CFLAGS $CORE sim/pc/main.c $SDL_LIBS -lm -o build/keychain_sim
echo "Done. Run: ./build/test_scenarios   and   ./build/keychain_sim"

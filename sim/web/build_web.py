"""Build the web simulator: compile the firmware C code to WebAssembly and embed it in one HTML file.

Usage (from anywhere):  python sim/web/build_web.py
Needs a Zig compiler: `zig` in PATH, or the pip package `ziglang` (pip install ziglang).

Outputs:
  sim/web/keychain_sim.html        standalone page, open it in any browser (no server needed)
  build/keychain_sim.fragment.html the same page without <html>/<head>, for publishing as an Artifact
"""
import base64
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SOURCES = ["firmware/app/kc_app.c", "firmware/app/kc_flip.c", "firmware/app/kc_scenes.c",
           "sim/common/sim_hal.c", "sim/web/wasm_api.c"]
FLAGS = ["-target", "wasm32-freestanding", "-O2", "-std=c11", "-Wall", "-Wextra",
         "-Wno-unused-const-variable", "-Wno-unused-variable", "-fvisibility=hidden", "-nostdlib",
         "-Wl,--no-entry", "-Wl,--export-dynamic", "-Wl,--strip-all",
         "-Ifirmware/app", "-Isim/common"]
HEAD = ('<!doctype html>\n<html lang="en">\n<head>\n<meta charset="utf-8">\n'
        '<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">\n'
        '<style>body{margin:0}[hidden]{display:none!important}</style>\n</head>\n<body>\n')


def zig_command():
    if shutil.which("zig"):
        return ["zig"]
    try:
        import ziglang  # noqa: F401
        return [sys.executable, "-m", "ziglang"]
    except ImportError:
        sys.exit("No Zig compiler: install it with  pip install ziglang  (or put zig in PATH)")


def main():
    build = ROOT / "build"
    build.mkdir(exist_ok=True)
    wasm = build / "keychain.wasm"
    cmd = zig_command() + ["cc"] + FLAGS + SOURCES + ["-o", str(wasm)]
    subprocess.run(cmd, cwd=ROOT, check=True)
    b64 = base64.b64encode(wasm.read_bytes()).decode("ascii")
    template = (ROOT / "sim/web/index.template.html").read_text(encoding="utf-8")
    assert "__WASM_BASE64__" in template
    fragment = template.replace("__WASM_BASE64__", b64)
    (build / "keychain_sim.fragment.html").write_text(fragment, encoding="utf-8")
    (ROOT / "sim/web/keychain_sim.html").write_text(HEAD + fragment + "\n</body>\n</html>\n", encoding="utf-8")
    print(f"wasm {wasm.stat().st_size} bytes -> sim/web/keychain_sim.html, build/keychain_sim.fragment.html")


if __name__ == "__main__":
    main()

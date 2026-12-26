# Build the key-chain PC simulator and the scenario tests on Windows.
# Needs no Visual Studio: uses the Zig C compiler (pip package "ziglang") and the official
# SDL2 MinGW development package (downloaded on first run into sim/pc/third_party).
#
#   powershell -ExecutionPolicy Bypass -File sim\pc\build_windows.ps1
#   build\keychain_sim.exe
$ErrorActionPreference = "Stop"
$root = Resolve-Path "$PSScriptRoot\..\.."
Set-Location $root

# --- C compiler: zig in PATH, else the project venv, else install ziglang into the venv --------
$zig = $null
if (Get-Command zig -ErrorAction SilentlyContinue) { $zig = @("zig") }
else {
    $py = Join-Path $root "tools\.venv\Scripts\python.exe"
    if (-not (Test-Path $py)) { python -m venv (Join-Path $root "tools\.venv"); }
    & $py -c "import ziglang" 2>$null
    if ($LASTEXITCODE -ne 0) { & $py -m pip install --disable-pip-version-check -q ziglang }
    $zig = @($py, "-m", "ziglang")
}
function Invoke-Zig { param([string[]]$ZigArgs)
    $exe = $zig[0]; $pre = @(); if ($zig.Count -gt 1) { $pre = $zig[1..($zig.Count - 1)] }
    & $exe @pre @ZigArgs
    if ($LASTEXITCODE -ne 0) { throw "compiler failed" }
}

# --- SDL2 ------------------------------------------------------------------------------------------
$sdlVer = "2.30.10"
$sdl = Join-Path $root "sim\pc\third_party\SDL2-$sdlVer\x86_64-w64-mingw32"
if (-not (Test-Path $sdl)) {
    $tp = Join-Path $root "sim\pc\third_party"
    New-Item -ItemType Directory -Force $tp | Out-Null
    $tgz = Join-Path $tp "sdl2.tar.gz"
    Write-Host "Downloading SDL2 $sdlVer ..."
    Invoke-WebRequest "https://github.com/libsdl-org/SDL/releases/download/release-$sdlVer/SDL2-devel-$sdlVer-mingw.tar.gz" -OutFile $tgz
    tar -xzf $tgz -C $tp
    Remove-Item $tgz
}

New-Item -ItemType Directory -Force (Join-Path $root "build") | Out-Null
$core = @("firmware/app/kc_app.c", "firmware/app/kc_flip.c", "firmware/app/kc_scenes.c", "sim/common/sim_hal.c")
$flags = @("-std=c11", "-O2", "-Wall", "-Wextra", "-Ifirmware/app", "-Isim/common")

Write-Host "Building build\test_scenarios.exe"
Invoke-Zig (@("cc") + $flags + $core + @("sim/tests/test_scenarios.c", "-o", "build/test_scenarios.exe"))

Write-Host "Building build\keychain_sim.exe"
Invoke-Zig (@("cc", "-target", "x86_64-windows-gnu") + $flags + @("-I$sdl/include/SDL2") + $core +
            @("sim/pc/main.c", "$sdl/lib/libSDL2.dll.a", "-o", "build/keychain_sim.exe"))
Copy-Item "$sdl\bin\SDL2.dll" "build\" -Force
Get-ChildItem build -Filter *.pdb | Remove-Item -ErrorAction SilentlyContinue
Write-Host "Done. Run: build\test_scenarios.exe   and   build\keychain_sim.exe"

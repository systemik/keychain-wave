"""Run the original key-chain firmware in Unicorn from main(), with mocked hardware.

Mocks:
  - accelerometer: accel_read_xyz (0x0516) returns values from a scenario function
    (raw LIS3DH counts after >>6, i.e. 10-bit, +-16 g, ~20.8 counts per g),
    accel_read_reg (0x0344) answers WHO_AM_I = 0x33, accel_write_reg (0x03A0) is logged
  - time: millis (SRAM+0x128) advances by Delay_Ms() and by executed instructions
    (CYCLES_PER_INSN / 72 MHz), standing in for the TIM2 1 kHz interrupt
  - LEDs: set_pixel (0x1886) calls are mirrored into a 15x16 framebuffer
  - sleep: enter_sleep_then_reset (0x1FDE) and the water-mode sleep path stop the run
Usage: python sim_firmware.py <firmware.bin> [scenario]   (scenarios: see SCENARIOS)
"""
import struct
import sys
from pathlib import Path

from unicorn import UC_HOOK_CODE, UcError
from unicorn.riscv_const import (UC_RISCV_REG_A0, UC_RISCV_REG_A1, UC_RISCV_REG_A2,
                                 UC_RISCV_REG_PC, UC_RISCV_REG_RA, UC_RISCV_REG_SP,
                                 UC_RISCV_REG_GP)

sys.path.insert(0, str(Path(__file__).resolve().parent))
from emu_ch32 import Emu, GP  # noqa: E402

MILLIS = 0x20000128
MODE = 0x20000084
FX_STATE = 0x200000E0
CPU_HZ = 72_000_000
CYCLES_PER_INSN = 1.5          # rough: QingKe V4B + flash wait states
G = 20.8                       # counts per g (LIS3DH normal mode, +-16 g: 48 mg/digit)
MODE_NAMES = {0: "HEART", 1: "WATER", 2: "LOVE"}


class FirmwareSim:
    def __init__(self, fw, scenario, max_ms, cycles_per_insn=CYCLES_PER_INSN):
        self.cpi = cycles_per_insn
        self.e = Emu(fw)
        uc = self.uc = self.e.uc
        uc.mem_map(0x08000000, 0x10000)
        uc.mem_write(0x08000000, Path(fw).read_bytes())
        self.scenario, self.max_ms = scenario, max_ms
        self.fb = [0] * 240
        self.insns = 0
        self.frac_ms = 0.0
        self.events = []
        self.frames = []
        self.stop_reason = None
        self.last_mode = None
        self.last_fx = None
        for addr, handler in self.HOOKS.items():
            uc.hook_add(UC_HOOK_CODE, self._dispatch, user_data=handler, begin=addr, end=addr)

    # -- helpers -------------------------------------------------------------------
    def ms(self):
        return self.e.rd32(MILLIS)

    def add_ms(self, n):
        self.e.wr32(MILLIS, self.ms() + int(n))

    def ret(self, a0=None):
        if a0 is not None:
            self.uc.reg_write(UC_RISCV_REG_A0, a0 & 0xFFFFFFFF)
        self.uc.reg_write(UC_RISCV_REG_PC, self.uc.reg_read(UC_RISCV_REG_RA))

    def log(self, msg):
        self.events.append((self.ms(), msg))

    # -- address hooks -------------------------------------------------------------
    def _dispatch(self, uc, addr, size, handler):
        handler(self)

    def h_accel_xyz(self):
        x, y, z = self.scenario(self.ms() / 1000.0)
        a0, a1, a2 = (self.uc.reg_read(r) for r in (UC_RISCV_REG_A0, UC_RISCV_REG_A1, UC_RISCV_REG_A2))
        for ptr, v in ((a0, x), (a1, y), (a2, z)):
            self.uc.mem_write(ptr, struct.pack("<h", int(round(v))))
        self.ret()

    def h_read_reg(self):
        reg = self.uc.reg_read(UC_RISCV_REG_A0)
        buf = self.uc.reg_read(UC_RISCV_REG_A1)
        n = self.uc.reg_read(UC_RISCV_REG_A2)
        data = bytes([0x33 if reg == 0x0F else 0] * n)
        self.uc.mem_write(buf, data)
        self.ret()

    def h_write_reg(self):
        self.ret()

    def h_delay_ms(self):
        self.add_ms(self.uc.reg_read(UC_RISCV_REG_A0))
        self.ret()

    def h_delay_us(self):
        self.ret()

    def h_set_pixel(self):
        idx = self.uc.reg_read(UC_RISCV_REG_A0) & 0xFFFF
        on = self.uc.reg_read(UC_RISCV_REG_A1) & 0xFF
        if idx < 240:
            self.fb[idx] = 1 if on == 1 else 0

    def h_matrix_start(self):       # sub_1B5A: called after each frame is drawn
        self.snapshot("frame")

    def h_sleep(self):
        self.log("ENTER SLEEP (STOP mode, wake on PA7/INT1 -> system reset)")
        self.stop_reason = "sleep"
        self.snapshot("sleep")
        self.uc.emu_stop()

    def h_wfi(self):
        self.uc.reg_write(UC_RISCV_REG_PC, 0x287C)

    def h_skip_csr(self):
        pc = self.uc.reg_read(UC_RISCV_REG_PC)
        self.uc.reg_write(UC_RISCV_REG_PC, pc + 4)

    def h_flash_save(self):         # skip FLASH erase/program in sub_1E3A
        self.log(f"save mode {self.e.rd32(MODE)} to flash 0x0800FC00")
        self.uc.reg_write(UC_RISCV_REG_PC, 0x1F04)

    def h_loop(self):               # main loop top (0x21E8)
        mode = self.e.rd32(MODE)
        fx = self.uc.mem_read(FX_STATE, 1)[0]
        if mode != self.last_mode:
            self.log(f"mode -> {mode} ({MODE_NAMES.get(mode)})")
            self.last_mode = mode
        if fx != self.last_fx and mode == 0:
            self.log(f"heart fx_state -> {fx}")
        self.last_fx = fx
        if mode == 1:
            self.snapshot("frame")
        if self.ms() >= self.max_ms:
            self.stop_reason = "time"
            self.uc.emu_stop()

    HOOKS = {
        0x0516: h_accel_xyz, 0x0344: h_read_reg, 0x03A0: h_write_reg,
        0x32BE: h_delay_ms, 0x3288: h_delay_us, 0x1886: h_set_pixel,
        0x1B5A: h_matrix_start, 0x1FDE: h_sleep, 0x2878: h_wfi,
        0x1EA0: h_skip_csr, 0x1F00: h_skip_csr, 0x1EA8: h_flash_save, 0x21E8: h_loop,
    }

    def snapshot(self, kind):
        t = self.ms()
        if self.frames and self.frames[-1][0] == t and self.frames[-1][2] == self.fb:
            return
        self.frames.append((t, kind, list(self.fb), self.e.rd32(MODE)))

    def run(self, chunk=20_000):
        """Execute in fixed instruction chunks; each chunk advances millis by its CPU time."""
        uc = self.uc
        uc.reg_write(UC_RISCV_REG_GP, GP)
        uc.reg_write(UC_RISCV_REG_SP, 0x20005000)
        uc.reg_write(UC_RISCV_REG_RA, 0x00FFF000)
        pc = 0x2098
        ms_per_chunk = chunk * self.cpi / CPU_HZ * 1000
        while self.stop_reason is None:
            try:
                uc.emu_start(pc, 0x00FFF000, count=chunk)
            except UcError as e:
                self.stop_reason = f"emu error at 0x{uc.reg_read(UC_RISCV_REG_PC):x}: {e}"
                break
            self.insns += chunk
            self.frac_ms += ms_per_chunk
            if self.frac_ms >= 1:
                self.add_ms(int(self.frac_ms))
                self.frac_ms -= int(self.frac_ms)
            pc = uc.reg_read(UC_RISCV_REG_PC)
            if pc == 0x00FFF000:
                self.stop_reason = "main returned"
        return self


def render(fb):
    """fb index = x*16 + y, x 0..14 left->right, y 0..15 bottom->top."""
    return ["".join("#" if fb[x * 16 + y] else "." for x in range(15)) for y in range(15, -1, -1)]


def lit(fb):
    return sum(fb)


# -- scenarios: functions t(s) -> raw accel counts (x, y, z) -------------------------
def upright(t):
    return (0.0, G, 0.0)                       # gravity along +Y raw -> gy negative (down)


def tilt_then_still(t):
    if t < 3:
        return upright(t)
    if t < 4:
        return (G * 0.7, G * 0.7, 0)           # tilt 45 deg
    return upright(t)


def shake_at(times, base=upright):
    def f(t):
        for t0 in times:
            if t0 <= t < t0 + 1.6:            # 8 alternating jolts, 200 ms apart
                k = int((t - t0) / 0.2)
                sign = 1 if k % 2 == 0 else -1
                return (sign * 2.5 * G, G, 0)
        return base(t)
    return f


def shake_then(times, still_after=None, move_at=()):
    """Shakes at `times`; optional jolts (single tilts) at `move_at` seconds."""
    base = shake_at(times)

    def f(t):
        for t0 in move_at:
            if t0 <= t < t0 + 0.6:
                return (G * 0.8, G * 0.6, 0)
        return base(t)
    return f


SCENARIOS = {
    # name: (accel function, max simulated ms, cycles-per-instruction scale)
    "idle": (upright, 15_000, 6.0),
    "tilt": (tilt_then_still, 6_000, 1.5),
    "shake": (shake_at([2.0, 6.0, 10.0]), 13_000, 6.0),
    "heart_idle": (shake_at([2.0, 6.0]), 26_000, 6.0),
    "heart_wake": (shake_then([2.0, 6.0], move_at=[18.6]), 24_000, 6.0),
    "love_idle": (shake_at([2.0]), 16_000, 6.0),
}


def main():
    fw = sys.argv[1]
    names = sys.argv[2:] or list(SCENARIOS)
    for name in names:
        scen, max_ms, cpi = SCENARIOS[name]
        sim = FirmwareSim(fw, scen, max_ms, cpi).run()
        print(f"=== scenario={name} stop={sim.stop_reason} t={sim.ms()} ms "
              f"insns={sim.insns} cpi_scale={cpi}", flush=True)
        for t, m in sim.events:
            print(f"  {t:6d} ms  {m}")
        shown, last_t = 0, -10_000
        for t, kind, fb, mode in sim.frames:
            if t - last_t >= 1000 or kind == "sleep":
                print(f"  -- frame t={t} ms mode={MODE_NAMES.get(mode)} lit={lit(fb)} ({kind})")
                print("\n".join("     " + r for r in render(fb)))
                last_t = t
        print(flush=True)


if __name__ == "__main__":
    main()

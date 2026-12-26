"""Run the board firmware (firmware/ch32v203) in Unicorn with simulated hardware, before flashing it.

Simulated: SysTick time, a LIS3DH on bit-banged I2C (PA3/PA4), flash erase/program, RCC ready bits.
Checks: LED signals (DMA buffers, TIM1/DMA registers) against the ORIGINAL firmware's own driver,
accelerometer registers, shake -> all six scenes, saved scene, sleep state, wake-up reset, ERR, stack.

Usage: python test_board_port.py [scene_seconds]     (needs: pio run -d firmware/ch32v203)
"""
import math
import struct
import subprocess
import sys
from pathlib import Path

from unicorn import (UC_ARCH_RISCV, UC_HOOK_BLOCK, UC_HOOK_CODE, UC_HOOK_MEM_READ, UC_HOOK_MEM_WRITE,
                     UC_MODE_RISCV32, Uc, UcError)
from unicorn import riscv_const as rc

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools"))
from emu_ch32 import Emu  # noqa: E402

BUILD = ROOT / "firmware/ch32v203/.pio/build/keychain"
ORIGINAL = ROOT / "firmware/original_firmware_CH32V203C8T6.bin"     # not published, see README.md
NM = Path.home() / ".platformio/packages/toolchain-riscv-xpack/bin/riscv-none-elf-nm"
X = [getattr(rc, f"UC_RISCV_REG_X{i}") for i in range(32)]
PC = rc.UC_RISCV_REG_PC
GPIOA, GPIOB, TIM1, DMA = 0x40010800, 0x40010C00, 0x40012C00, 0x40020000
RCC, FLASHC, EXTI, PFIC, SYSTICK = 0x40021000, 0x40022000, 0x40010400, 0xE000E000, 0xE000F000
NAMES = ["HEART", "WATER", "LOVE", "SAND", "PONG", "MAZE"]
MHZ, CPI = 72, 1.5
fails = 0


def check(ok, what, info=""):
    global fails
    fails += not ok
    print(f"  [{'PASS' if ok else 'FAIL'}] {what} {info}")


class Lis3dh:
    def __init__(self, present=True):
        self.regs = bytearray(128)
        self.regs[0x0F] = 0x33
        self.present, self.log = present, []
        self.scl = self.sda = 1
        self.out = 1                # what the sensor drives on SDA
        self.state = "idle"
        self.bits = self.val = 0
        self.g = lambda: (0.0, 1.0)

    def lines(self, sda, scl):
        if self.scl and scl and sda != self.sda:
            self.state = "idle" if sda else "addr"
            self.bits = self.val = 0
            self.out = 1
        elif scl and not self.scl:                                  # rising: sample
            if self.state in ("addr", "reg", "write"):
                if self.bits < 8:
                    self.val = self.val << 1 | sda
                self.bits += 1
            elif self.state == "read":
                if self.bits == 8 and sda:
                    self.state = "idle"
                self.bits += 1
        elif not scl and self.scl and self.state != "idle":         # falling: change output
            if self.state == "read":
                if self.bits == 9:
                    self.ptr, self.bits = self.ptr + 1, 0
                    self.load()
                self.out = self.val >> (7 - self.bits) & 1 if self.bits < 8 else 1
            elif self.bits == 8:
                self.out = 0
            elif self.bits == 9:
                self.byte()
        self.sda, self.scl = sda, scl

    def load(self):
        if self.ptr == 0x28:
            for i, g in enumerate(self.g()):
                struct.pack_into("<h", self.regs, 0x28 + 2 * i, max(-512, min(511, round(g * 20.8))) << 6)
        self.val = self.regs[self.ptr & 127]

    def byte(self):
        v, self.bits, self.val, self.out = self.val, 0, 0, 1
        if self.state == "addr":
            if not self.present or v & 0xFE != 0x32:
                self.state = "idle"
            elif v & 1:
                self.state = "read"
                self.load()
                self.out = self.val >> 7 & 1
            else:
                self.state = "reg"
        elif self.state == "reg":
            self.ptr, self.state = v & 0x7F, "write"
        else:
            self.regs[self.ptr] = v
            self.log.append((self.ptr, v))


class Board:
    def __init__(self, present=True, flash=None):
        fw = (BUILD / "firmware.bin").read_bytes()
        out = subprocess.run([NM, BUILD / "firmware.elf"], capture_output=True, text=True, check=True).stdout
        self.sym = {p[2]: int(p[0], 16) for p in (li.split() for li in out.splitlines()) if len(p) == 3}
        self.names = sorted((a, n) for n, a in self.sym.items())
        self.uc = uc = Uc(UC_ARCH_RISCV, UC_MODE_RISCV32)
        image = flash or (fw + b"\x39\xe3" * ((0x10000 - len(fw)) // 2 + 1))[:0x10000]
        uc.mem_map(0, 0x10000)
        uc.mem_write(0, image)
        uc.mem_map(0x08000000, 0x10000)
        uc.mem_write(0x08000000, image)
        uc.mem_map(0x20000000, 0x5000)                      # exactly 20 KB: overflow = fault
        uc.mem_write(0x20000000, b"\xA5" * 0x5000)
        uc.mem_map(0x40000000, 0x30000)
        uc.mem_map(0xE000E000, 0x2000)
        s = self.sym
        uc.mem_write(s["_data_vma"], image[s["_data_lma"]:s["_data_lma"] + s["_edata"] - s["_data_vma"]])
        uc.mem_write(s["_sbss"], b"\0" * (s["_ebss"] - s["_sbss"]))
        self.us, self.insns, self.accel = 0.0, 0, Lis3dh(present)
        self.stop, self.flash_ops, self.busy = None, [], []
        self.lines = [1, 1]
        uc.hook_add(UC_HOOK_BLOCK, self.block)
        uc.hook_add(UC_HOOK_CODE, self.delay, begin=s["delay_us"], end=s["delay_us"])
        uc.hook_add(UC_HOOK_MEM_READ, self.rd, begin=0x40000000, end=0xE000FFFF)
        uc.hook_add(UC_HOOK_MEM_WRITE, self.wr, begin=0x40000000, end=0xE000FFFF)
        uc.hook_add(UC_HOOK_MEM_WRITE, self.wrflash, begin=0x08000000, end=0x0800FFFF)
        uc.reg_write(X[3], s["__global_pointer$"])
        uc.reg_write(X[2], s["_eusrstack"])

    def u32(self, a, n=None):
        v = struct.unpack(f"<{n or 1}I", self.uc.mem_read(a, 4 * (n or 1)))
        return v if n else v[0]

    def var(self, name):
        return self.u32(self.sym[name])

    def block(self, uc, addr, size, _):
        self.insns += size / 3
        self.us += size / 3 * CPI / MHZ

    def delay(self, uc, addr, size, _):
        self.us += uc.reg_read(X[10])
        uc.reg_write(PC, uc.reg_read(X[1]))
        if self.until(self):
            uc.emu_stop()

    def rd(self, uc, _, addr, size, value, __):
        if addr == SYSTICK + 8:
            uc.mem_write(addr, struct.pack("<I", int(self.us * 9) & 0xFFFFFFFF))
        elif addr == GPIOA + 8:
            uc.mem_write(addr, struct.pack("<I", (self.lines[0] & self.accel.out) << 3 | self.lines[1] << 4))
        elif addr == RCC:
            uc.mem_write(addr, struct.pack("<I", self.u32(addr) | 0x02000002))
        elif addr == RCC + 4:
            v = self.u32(addr)
            uc.mem_write(addr, struct.pack("<I", v & ~0xC | (v & 3) << 2))
        elif addr == FLASHC + 0x0C:
            uc.mem_write(addr, struct.pack("<I", 0))

    def wr(self, uc, _, addr, size, value, __):
        value &= 0xFFFFFFFF
        if addr in (GPIOA + 0x10, GPIOA + 0x14):
            for i, bit in ((0, 8), (1, 16)):
                if value & bit:
                    self.lines[i] = int(addr == GPIOA + 0x10)
            self.accel.lines(*self.lines)
        elif addr == FLASHC + 0x10 and value & 0x42 == 0x42:
            page = self.u32(FLASHC + 0x14) & 0xF000
            self.flash_ops.append(("erase", page))
            uc.mem_write(0x08000000 + page, b"\x39\xe3" * 0x800)
        elif addr == PFIC + 0xD10 and value & 4:
            self.stop = "sleep"
            uc.emu_stop()
        elif addr == PFIC + 0x48 and value == 0xBEEF0080:
            self.stop = "reset"
            uc.emu_stop()

    def wrflash(self, uc, _, addr, size, value, __):
        self.flash_ops.append(("write", addr, size, value & 0xFFFF))

    def run(self, entry=None, until=lambda b: False):
        self.until, self.stop = until, None
        pc = self.sym[entry] if entry else self.uc.reg_read(PC)
        try:
            self.uc.emu_start(pc, 0xFFFE)
        except UcError as e:
            pc = self.uc.reg_read(PC)
            fn = max((a, n) for a, n in self.names if a <= pc)[1]
            raise SystemExit(f"FAIL: {e} at 0x{pc:x} in {fn}, sp=0x{self.uc.reg_read(X[2]):x}")

    def led_buffers(self):
        ch = {c: self.u32(DMA + 8 + 20 * (c - 1) + 12) for c in (2, 3, 4, 6)}
        return (self.u32(ch[2], 16), self.u32(ch[3], 16), self.u32(ch[6], 16),
                struct.unpack("<16H", self.uc.mem_read(ch[4], 32)))

    def fb(self):
        return bytes(self.uc.mem_read(self.sym["fb"], 240))


class Original:
    """The original firmware's own LED driver, as the reference for the pin signals."""
    def __init__(self):
        self.e = Emu(ORIGINAL)
        self.e.call(0x1972)
        self.e.call(0x1B5A)

    def regs(self):
        return [self.e.rd32(TIM1 + 4 * i) for i in (0, 10, 11, 13, 14, 15, 16)], \
               [self.e.rd32(DMA + 8 + 20 * (c - 1) + o) for c in range(2, 7) for o in (0, 4, 8)]

    def buffers(self, fb):
        for i in range(240):
            self.e.call(0x1886, i, fb[i])
        w = lambda a: tuple(self.e.rd32(a + 4 * i) for i in range(16))
        return w(0x20000040), w(0x20000000), w(0x20003370), struct.unpack("<16H", self.e.uc.mem_read(0x200033B0, 32))


def picture(fb):
    return "\n".join("     " + "".join(".#"[fb[x * 16 + y]] for x in range(15)) for y in range(15, -1, -1))


def shaker(b, until):
    t0 = b.us
    b.accel.g = lambda: (1.2 * math.sin(2 * math.pi * 3 * (b.us - t0) / 1e6), 1.0)
    b.run(until=until)
    b.accel.g = lambda: (0.0, 1.0)


def main():
    secs = float(sys.argv[1]) if len(sys.argv) > 1 else 0.5
    orig = Original() if ORIGINAL.exists() else None
    if not orig:
        print(f"NOTE: no {ORIGINAL.name}: comparisons with the original LED driver are skipped")
    print("== clock setup")
    b = Board()
    b.uc.reg_write(X[1], 0xFFFE)
    b.run("SystemInit")
    check(b.u32(RCC + 4) & 0x3F0003 == 0x1C0002 and b.u32(0x40023800) & 0x10, "72 MHz from HSI, like the original",
          f"CFGR0={b.u32(RCC + 4):08x}")

    print("== boot and scenes")
    b = Board()
    b.run("main", until=lambda b: b.var("kc_frames") >= 3)
    check(b.var("mode") == 1, "blank settings start in WATER")
    want = [(0x21, 0), (0x22, 0), (0x23, 0x30), (0x20, 0x67), (0x22, 0x40), (0x30, 0x0A), (0x21, 0x31),
            (0x24, 8), (0x32, 2), (0x33, 0)]
    check(b.accel.log == want, "accelerometer set up like the original", f"{len(b.accel.log)} registers")
    if orig:
        tim, dma = orig.regs()
        mt = [b.u32(TIM1 + 4 * i) for i in (0, 10, 11, 13, 14, 15, 16)]
        md = [b.u32(DMA + 8 + 20 * (c - 1) + o) for c in range(2, 7) for o in (0, 4, 8)]
        dma[9] &= ~0x80                                     # CH5: we repeat one word, no increment
        check(mt == tim and md == dma, "TIM1 and DMA registers equal the original's")
    check(b.u32(TIM1 + 12) == 0x1F00, "TIM1 DMA requests on, no interrupts")
    order = [2, 0, 3, 4, 5, 1]
    for m in order:
        b.run(until=lambda b, end=b.us + 1.1e6: b.us > end)
        shaker(b, lambda b, end=b.us + 1.5e6: b.us > end or b.var("mode") == m)
        check(b.var("mode") == m, f"easy 1.2 g shake -> {NAMES[m]}")
        saved = struct.unpack("<3I", b.uc.mem_read(0x0800FC00, 12))
        check(saved == (0x464C4950, m, ~m & 0xFFFFFFFF), "  scene saved in flash")
        f0, i0, end = b.var("kc_frames"), b.insns, b.us + secs * 1e6
        b.run(until=lambda b: b.us > end)
        fb = b.fb()
        if orig:
            check(b.led_buffers() == orig.buffers(fb), "  LED pin signals equal the original driver's", f"{sum(fb)} LEDs lit")
        n = b.var("kc_frames") - f0
        print(f"         ~{(b.insns - i0) / n / 1000:.0f}k instructions/frame, {n / secs:.0f} frames/s")
        print(picture(fb))
    pages = {op[1] for op in b.flash_ops if op[0] == "erase"}
    addrs = [op[1] for op in b.flash_ops if op[0] == "write"]
    check(pages == {0xF000} and min(addrs) >= 0x0800FC00, "flash writes stay in the settings sector",
          f"image ends at 0x{(BUILD / 'firmware.bin').stat().st_size:x}")

    print("== sleep and wake")
    b.uc.mem_write(b.sym["last_activity_ms"], struct.pack("<I", (b.var("last_activity_ms") - 9800) & 0xFFFFFFFF))
    b.accel.log.clear()
    b.run(until=lambda b, end=b.us + 2e6: b.us > end)
    check(b.stop == "sleep", "goes to STOP mode when idle")
    check(b.u32(TIM1) == 0 and b.u32(GPIOB) == 0 and b.u32(GPIOB + 4) == 0, "LED pins are all off (Hi-Z)")
    check(b.accel.log == [(0x20, 0x27), (0x24, 0), (0x32, 5), (0x33, 0)], "accelerometer in motion wake-up mode")
    check(b.u32(EXTI) & 0x80 and b.u32(EXTI + 8) & 0x80 and not b.u32(0x4001000C) & 0xF000
          and b.u32(PFIC + 0x104) == 1 << (39 - 32), "PA7 rising edge wake-up enabled")
    vec = b.u32(b.sym["_vector_base"] + 4 * 39)
    check(vec == b.sym["EXTI9_5_IRQHandler"], "interrupt vector 39 is the wake-up handler")
    used = bytes(b.uc.mem_read(b.sym["_ebss"], 0x20005000 - b.sym["_ebss"]))
    free = len(used) - len(used.lstrip(b"\xA5"))
    check(free > 512, "stack never got close to the variables", f"{len(used) - free} bytes used, {free} spare")
    b.run("EXTI9_5_IRQHandler")
    check(b.stop == "reset", "motion interrupt resets the chip")
    b2 = Board(flash=bytes(b.uc.mem_read(0x08000000, 0x10000)))
    b2.run("main", until=lambda b: b.var("kc_frames") >= 2)
    check(b2.var("mode") == 1, "saved scene restored after wake-up")

    print("== accelerometer missing")
    b = Board(present=False)
    b.run("main", until=lambda b: b.us > 5e6)
    check(b.stop == "reset" and 0.9e6 < b.us < 1.5e6 and sum(b.fb()) > 20, "shows ERR for 1 s, then resets")
    print(f"\n{('ALL PASSED' if orig else 'PASSED, original comparisons skipped') if not fails else f'{fails} FAILED'}")
    return fails


if __name__ == "__main__":
    sys.exit(main())

"""Minimal Unicorn harness to call functions of the CH32V203 firmware dump.

Import and use `Emu(fw_path).call(addr, *args)`; returns a0 (and a1 via .reg('a1')).
Flash is mapped at 0x00000000, SRAM at 0x20000000 (.data initialised like handle_reset),
peripheral space is plain zeroed RAM (no side effects). gp = 0x20000880 as set by handle_reset.
"""
import struct
from pathlib import Path

import sys

from unicorn import UC_ARCH_RISCV, UC_HOOK_CODE, UC_MODE_RISCV32, Uc, UcError
from unicorn.riscv_const import (UC_RISCV_REG_A0, UC_RISCV_REG_A1, UC_RISCV_REG_A2,
                                 UC_RISCV_REG_A3, UC_RISCV_REG_GP, UC_RISCV_REG_PC,
                                 UC_RISCV_REG_RA, UC_RISCV_REG_SP)

sys.path.insert(0, str(Path(__file__).resolve().parent))
import xw  # noqa: E402
from unicorn import riscv_const as rc  # noqa: E402

XREG = [getattr(rc, f"UC_RISCV_REG_X{i}") for i in range(32)]
GP = 0x20000880
DATA_LMA, DATA_VMA, DATA_LEN = 0x59AC, 0x20000000, 0xBC
RET_TRAP = 0x00FFF000  # fake return address (mapped, never executed)
ARGS = [UC_RISCV_REG_A0, UC_RISCV_REG_A1, UC_RISCV_REG_A2, UC_RISCV_REG_A3]


def f2u(x):
    return struct.unpack("<I", struct.pack("<f", x))[0]


def u2f(u):
    return struct.unpack("<f", struct.pack("<I", u & 0xFFFFFFFF))[0]


class Emu:
    def __init__(self, fw_path):
        self.fw = Path(fw_path).read_bytes()
        self.uc = Uc(UC_ARCH_RISCV, UC_MODE_RISCV32)
        self.uc.mem_map(0x00000000, 0x01000000)          # flash alias + trap page
        self.uc.mem_write(0, self.fw)
        self.uc.mem_map(0x20000000, 0x10000)              # SRAM (generous)
        self.uc.mem_write(DATA_VMA, self.fw[DATA_LMA:DATA_LMA + DATA_LEN])
        for base, size in ((0x40000000, 0x30000), (0xE000E000, 0x2000)):
            self.uc.mem_map(base, size)
        # WCH XW instructions are unknown to Unicorn: emulate them in a code hook.
        self.xw_addrs = {}
        for a in range(0x100, 0x40B0, 2):
            hw = struct.unpack_from("<H", self.fw, a)[0]
            d = xw.decode(hw) if hw & 3 != 3 else None
            if d:
                self.xw_addrs[a] = d
        for a in self.xw_addrs:  # one hook per XW site: no per-instruction Python cost
            self.uc.hook_add(UC_HOOK_CODE, self._hook, begin=a, end=a)

    def _hook(self, uc, addr, size, _):
        d = self.xw_addrs.get(addr)
        if d is None or size != 2:
            return
        _, reg, base, off, width, store = d
        ea = (uc.reg_read(XREG[base]) + off) & 0xFFFFFFFF
        if store:
            val = uc.reg_read(XREG[reg]) & ((1 << (8 * width)) - 1)
            uc.mem_write(ea, val.to_bytes(width, "little"))
        else:
            val = int.from_bytes(uc.mem_read(ea, width), "little")
            if reg:
                uc.reg_write(XREG[reg], val)
        uc.reg_write(UC_RISCV_REG_PC, addr + 2)

    def call(self, addr, *args, max_insns=2_000_000):
        uc = self.uc
        for reg, val in zip(ARGS, args):
            uc.reg_write(reg, val & 0xFFFFFFFF)
        uc.reg_write(UC_RISCV_REG_GP, GP)
        uc.reg_write(UC_RISCV_REG_SP, 0x2000F000)
        uc.reg_write(UC_RISCV_REG_RA, RET_TRAP)
        try:
            uc.emu_start(addr, RET_TRAP, count=max_insns)
        except UcError as e:
            raise RuntimeError(f"emulation error at pc=0x{uc.reg_read(UC_RISCV_REG_PC):x}: {e}")
        return uc.reg_read(UC_RISCV_REG_A0)

    def reg(self, name):
        return self.uc.reg_read({"a0": UC_RISCV_REG_A0, "a1": UC_RISCV_REG_A1}[name])

    def rd32(self, addr):
        return struct.unpack("<I", self.uc.mem_read(addr, 4))[0]

    def wr32(self, addr, val):
        self.uc.mem_write(addr, struct.pack("<I", val & 0xFFFFFFFF))

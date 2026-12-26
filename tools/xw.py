"""Decoder for the WCH QingKe "XW" compressed extension (byte/halfword load/store).

Encodings were inferred from this firmware (validated against WCH SDK functions with
known register/struct offsets: TIM_TimeBaseInit, TIM_ITConfig, NVIC_Init, GPIO_Init...).
They reuse the RV32 C.FLD/C.FSD/C.FLDSP/C.FSDSP slots (no FPU on this core) plus the
reserved quadrant-0 funct3=100 slot for sp-relative forms.

decode(hw) -> (mnemonic, reg, base, offset, size, is_store) or None
  reg/base are integer register numbers (x0..x31).
"""


def _b(hw, n):
    return (hw >> n) & 1


def decode(hw):
    q, f3 = hw & 3, hw >> 13
    rb = 8 + ((hw >> 2) & 7)        # rd' / rs2'
    ra = 8 + ((hw >> 7) & 7)        # rs1'
    if q == 0 and f3 in (1, 5):     # c.lbu / c.sb
        off = _b(hw, 12) | _b(hw, 5) << 1 | _b(hw, 6) << 2 | _b(hw, 10) << 3 | _b(hw, 11) << 4
        return ("c.lbu" if f3 == 1 else "c.sb", rb, ra, off, 1, f3 == 5)
    if q == 2 and f3 in (1, 5):     # c.lhu / c.sh
        off = _b(hw, 5) << 1 | _b(hw, 6) << 2 | _b(hw, 10) << 3 | _b(hw, 11) << 4 | _b(hw, 12) << 5
        return ("c.lhu" if f3 == 1 else "c.sh", rb, ra, off, 2, f3 == 5)
    if q == 0 and f3 == 4:          # sp-relative: bits 6:5 = 00 lbusp, 01 lhusp, 10 sbsp, 11 shsp
        kind = (hw >> 5) & 3
        if kind in (0, 2):
            off = _b(hw, 7) | _b(hw, 8) << 1 | _b(hw, 9) << 2 | _b(hw, 10) << 3 | _b(hw, 11) << 4 | _b(hw, 12) << 5
            return ("c.lbusp" if kind == 0 else "c.sbsp", rb, 2, off, 1, kind == 2)
        off = _b(hw, 8) << 1 | _b(hw, 9) << 2 | _b(hw, 10) << 3 | _b(hw, 7) << 4 | _b(hw, 11) << 5 | _b(hw, 12) << 6
        return ("c.lhusp" if kind == 1 else "c.shsp", rb, 2, off, 2, kind == 3)
    return None


REG_NAMES = ["zero", "ra", "sp", "gp", "tp", "t0", "t1", "t2", "s0", "s1", "a0", "a1", "a2",
             "a3", "a4", "a5", "a6", "a7", "s2", "s3", "s4", "s5", "s6", "s7", "s8", "s9",
             "s10", "s11", "t3", "t4", "t5", "t6"]


def text(hw):
    d = decode(hw)
    if not d:
        return None
    mn, reg, base, off, _, _ = d
    return mn, f"{REG_NAMES[reg]}, 0x{off:x}({REG_NAMES[base]})"

"""Annotated recursive-descent disassembler for CH32V20x raw flash dumps.

Usage: python disasm_ch32.py <firmware.bin> <out_dir> [code_end_hex] [symbols.txt]

symbols.txt: one "0xADDR name" per line (# comments); named addresses are also
used as extra code entry points.

Code is assumed linked at 0x00000000 (WCH SDK default; flash is aliased there).
Produces:
  <out_dir>/firmware.S       annotated listing (code + data regions)
  <out_dir>/functions.txt    vector table, per-function peripherals and callees
"""
import struct
import sys
from collections import defaultdict
from pathlib import Path

import capstone as cs

sys.path.insert(0, str(Path(__file__).resolve().parent))
import xw  # noqa: E402

GP_VALUE = 0x20000880  # set by handle_reset (auipc gp)

PERIPHERALS = {
    0x40000000: "TIM2", 0x40000400: "TIM3", 0x40000800: "TIM4",
    0x40002800: "RTC", 0x40002C00: "WWDG", 0x40003000: "IWDG",
    0x40003800: "SPI2", 0x40004400: "USART2", 0x40004800: "USART3",
    0x40005400: "I2C1", 0x40005800: "I2C2", 0x40005C00: "USBD",
    0x40006000: "USBD_PMA", 0x40006400: "CAN1", 0x40006C00: "BKP",
    0x40007000: "PWR", 0x40010000: "AFIO", 0x40010400: "EXTI",
    0x40010800: "GPIOA", 0x40010C00: "GPIOB", 0x40011000: "GPIOC",
    0x40011400: "GPIOD", 0x40012400: "ADC1", 0x40012800: "ADC2",
    0x40012C00: "TIM1", 0x40013000: "SPI1", 0x40013800: "USART1",
    0x40020000: "DMA1", 0x40021000: "RCC", 0x40022000: "FLASH",
    0x40023000: "CRC", 0x40023800: "EXTEN", 0x50000000: "USBFS",
    0xE000E000: "PFIC", 0xE000F000: "SysTick", 0x1FFFF700: "ESIG/OB",
}
PERIPH_SIZE = 0x400
VECTOR_TABLE_END = 0x100

# Offsets as observed in this dump: core vectors, then external IRQs from 0x44.
VECTOR_NAMES = {
    0x0C: "NMI_Handler", 0x10: "HardFault_Handler", 0x18: "Ecall_M_Handler",
    0x24: "Ecall_U_Handler", 0x28: "Break_Point_Handler", 0x34: "SysTick_Handler",
    0x3C: "SW_Handler",
}
EXT_IRQS = ["WWDG", "PVD", "TAMPER", "RTC", "FLASH", "RCC", "EXTI0", "EXTI1", "EXTI2",
            "EXTI3", "EXTI4", "DMA1_Ch1", "DMA1_Ch2", "DMA1_Ch3", "DMA1_Ch4", "DMA1_Ch5",
            "DMA1_Ch6", "DMA1_Ch7", "ADC1_2", "USB_HP_CAN1_TX", "USB_LP_CAN1_RX0",
            "CAN1_RX1", "CAN1_SCE", "EXTI9_5", "TIM1_BRK", "TIM1_UP", "TIM1_TRG_COM",
            "TIM1_CC", "TIM2", "TIM3", "TIM4", "I2C1_EV", "I2C1_ER", "I2C2_EV", "I2C2_ER",
            "SPI1", "SPI2", "USART1", "USART2", "USART3", "EXTI15_10", "RTCAlarm",
            "USBWakeUp", "USBFS", "USBFSWakeUp"]
for _i, _n in enumerate(EXT_IRQS):
    VECTOR_NAMES[0x44 + 4 * _i] = f"{_n}_IRQHandler"

CALLS = {"jal", "c.jal"}
JUMPS = {"j", "c.j"}
BRANCHES = {"beq", "bne", "blt", "bge", "bltu", "bgeu", "beqz", "bnez", "blez", "bgez",
            "bltz", "bgtz", "bgt", "ble", "bgtu", "bleu", "c.beqz", "c.bnez"}
TERMINATORS = {"ret", "c.jr", "jr", "mret", "c.ebreak", "ebreak", "c.unimp", "unimp"}


RAM_SYMBOLS = {}


def periph_name(addr):
    if addr in RAM_SYMBOLS:
        return RAM_SYMBOLS[addr]
    for base, name in PERIPHERALS.items():
        if base <= addr < base + PERIPH_SIZE:
            return f"{name}+0x{addr - base:X}"
    if 0x20000000 <= addr < 0x20005000:
        return f"SRAM+0x{addr - 0x20000000:X}"
    return None


def ops_of(op_str):
    return [p.strip() for p in op_str.split(",")] if op_str else []


def target_of(pc, op_str):
    """Capstone prints RISC-V jal/branch immediates as pc-relative offsets."""
    try:
        return (pc + int(ops_of(op_str)[-1], 0)) & 0xFFFFFFFF
    except (ValueError, IndexError):
        return None


class Disassembler:
    def __init__(self, data, code_end, symbols=None):
        self.symbols = symbols or {}
        self.data = data
        self.code_end = code_end
        self.md = cs.Cs(cs.CS_ARCH_RISCV, cs.CS_MODE_RISCV32 | cs.CS_MODE_RISCVC)
        self.insns = {}            # addr -> (size, raw, mnemonic, op_str)
        self.funcs = set()
        self.calls = defaultdict(set)
        self.labels = {0: "_start"}
        self.handlers = defaultdict(list)
        self.unknown = 0
        self.xw_count = 0

    def decode(self, pc):
        if pc in self.insns:
            return self.insns[pc]
        hw = struct.unpack_from("<H", self.data, pc)[0]
        if hw & 3 != 3:
            # WCH XW extension (c.lbu/c.sb/c.lhu/c.sh + sp forms): capstone either fails
            # or shows them as C.FLD/C.FSD/C.FLDSP/C.FSDSP (impossible: no FPU).
            xt = xw.text(hw)
            if xt:
                self.insns[pc] = (2, self.data[pc:pc + 2], "xw." + xt[0], xt[1])
                self.xw_count += 1
                return self.insns[pc]
        got = next(self.md.disasm(self.data[pc:pc + 4], pc, 1), None)
        if got is None:
            if hw & 3 != 3 and hw != 0:
                self.insns[pc] = (2, self.data[pc:pc + 2], ".xw?", f"0x{hw:04x}")
                self.unknown += 1
                return self.insns[pc]
            return None
        self.insns[pc] = (got.size, bytes(got.bytes), got.mnemonic, got.op_str)
        return self.insns[pc]

    def in_code(self, a):
        return (a == 0 or VECTOR_TABLE_END <= a < self.code_end) and a % 2 == 0

    def explore(self, entries):
        work = list(entries)
        seen = set()
        while work:
            pc = work.pop()
            while self.in_code(pc) and pc not in seen:
                seen.add(pc)
                ins = self.decode(pc)
                if ins is None:
                    break
                size, _, mn, ops = ins
                tgt = target_of(pc, ops)
                if mn in CALLS and tgt is not None and self.in_code(tgt):
                    self.funcs.add(tgt)
                    work.append(tgt)
                elif mn in JUMPS and tgt is not None:
                    if self.in_code(tgt):
                        work.append(tgt)
                    break
                elif mn in BRANCHES and tgt is not None and self.in_code(tgt):
                    work.append(tgt)
                elif mn in TERMINATORS or (mn == "jalr" and ops_of(ops)[0] == "zero"):
                    break
                pc += size

    def pointer_candidates(self):
        """Code addresses built with lui/addi (function pointers / callbacks)."""
        found = set()
        regs = {}
        for a in sorted(self.insns):
            _, _, mn, ops = self.insns[a]
            p = ops_of(ops)
            try:
                if mn in ("lui", "c.lui") and len(p) == 2:
                    regs[p[0]] = (int(p[1], 0) << 12) & 0xFFFFFFFF
                elif mn == "auipc" and len(p) == 2:
                    regs[p[0]] = (a + (int(p[1], 0) << 12)) & 0xFFFFFFFF
                elif mn in ("addi", "c.addi", "c.li", "li") and len(p) >= 2:
                    base = regs.get(p[-2], 0 if mn in ("c.li", "li") else None)
                    if base is not None:
                        v = (base + int(p[-1], 0)) & 0xFFFFFFFF
                        if self.in_code(v) and v >= VECTOR_TABLE_END and v not in self.insns:
                            found.add(v)
            except ValueError:
                pass
        return found

    def run(self):
        entries = [0]
        for off in range(4, VECTOR_TABLE_END, 4):
            tgt = struct.unpack_from("<I", self.data, off)[0]
            if tgt and self.in_code(tgt):
                self.handlers[tgt].append(VECTOR_NAMES.get(off, f"vec_0x{off:02X}"))
        for tgt, names in self.handlers.items():
            self.labels[tgt] = names[0] if len(names) == 1 else "Default_Handler"
            self.funcs.add(tgt)
            entries.append(tgt)
        self.funcs.add(0)
        for a, name in self.symbols.items():
            self.labels[a] = name
            if self.in_code(a):
                self.funcs.add(a)
                entries.append(a)
        self.explore(entries)
        for _ in range(3):  # follow function pointers discovered in code
            extra = {c for c in self.pointer_candidates() if self.looks_like_prologue(c)}
            if not extra:
                break
            for c in extra:
                self.labels.setdefault(c, f"ptr_{c:04X}")
            self.funcs |= extra
            self.explore(extra)
        for _ in range(3):  # function-pointer tables stored as data words
            extra = set()
            for off in range(VECTOR_TABLE_END, len(self.data) - 3, 4):
                if any(o in self.insns for o in (off, off + 2)):
                    continue
                w = struct.unpack_from("<I", self.data, off)[0]
                if self.in_code(w) and w >= VECTOR_TABLE_END and w not in self.insns \
                        and self.looks_like_prologue(w):
                    extra.add(w)
            if not extra:
                break
            for c in extra:
                self.labels.setdefault(c, f"ptr_{c:04X}")
            self.funcs |= extra
            self.explore(extra)
        for f in self.funcs:
            self.labels.setdefault(f, f"sub_{f:04X}")

    def looks_like_prologue(self, a):
        """First instruction allocates a stack frame or calls a millicode save routine."""
        ins = self.decode(a)
        if ins is None:
            self.insns.pop(a, None)
            return False
        _, _, mn, ops = ins
        ok = (mn in ("c.addi16sp", "addi", "c.addi") and ops.startswith("sp, sp, -")) or \
             (mn == "jal" and ops.startswith("t0,"))
        if not ok:
            self.insns.pop(a, None)
        return ok


def emit(dis, src_name, out_dir):
    data, labels = dis.data, dis.labels
    funcs = sorted(dis.funcs)
    periph_use = defaultdict(set)
    lines = [f"; {src_name}: base 0x00000000, analysed range 0x0000-0x{dis.code_end:04X}",
             "; recursive descent from reset + vector table; '.word' = not reached as code", ""]

    lines.append("_vector_table:")
    for off in range(4, VECTOR_TABLE_END, 4):
        w = struct.unpack_from("<I", data, off)[0]
        name = VECTOR_NAMES.get(off, "")
        tgt = labels.get(w, "") if w else ""
        lines.append(f"  {off:05x}:  .word 0x{w:08x}      ; {name:<28} {('-> ' + tgt) if tgt else ''}".rstrip())
    lines.append("")

    pc, cur_func, regs = 0, None, {}
    data_run = []

    def flush_data():
        if not data_run:
            return
        start = data_run[0]
        blob = data[start:data_run[-1] + 2]
        for i in range(0, len(blob), 16):
            seg = blob[i:i + 16]
            asc = "".join(chr(b) if 32 <= b < 127 else "." for b in seg)
            lines.append(f"  {start + i:05x}:  .byte {seg.hex(' '):<47} ; {asc}")
        data_run.clear()

    while pc < dis.code_end:
        if pc == 4:
            pc = VECTOR_TABLE_END
            continue
        ins = dis.insns.get(pc)
        if ins is None:
            data_run.append(pc)
            pc += 2
            continue
        flush_data()
        if pc in labels:
            lines += ["", f"{labels[pc]}:"]
            if pc in dis.funcs:
                cur_func = pc
            regs.clear()
            regs["gp"] = GP_VALUE
        size, raw, mn, ops = ins
        p = ops_of(ops)
        comment = ""
        try:
            if mn in ("lui", "c.lui", "auipc") and len(p) == 2:
                base_pc = pc if mn == "auipc" else 0
                regs[p[0]] = (base_pc + (int(p[1], 0) << 12)) & 0xFFFFFFFF
                n = periph_name(regs[p[0]])
                comment = f"0x{regs[p[0]]:08X}" + (f" {n.split('+')[0]}" if n else "")
            elif mn in ("addi", "c.addi") and len(p) >= 2 and p[-2] in regs:
                v = (regs[p[-2]] + int(p[-1], 0)) & 0xFFFFFFFF
                regs[p[0]] = v
                n = periph_name(v)
                comment = f"= 0x{v:08X}" + (f" {n}" if n else "") + (f" &{labels[v]}" if v in labels else "")
            elif "(" in ops:
                off, base = p[-1].split("(")
                base = base.rstrip(")")
                if base in regs:
                    v = (regs[base] + int(off or "0", 0)) & 0xFFFFFFFF
                    n = periph_name(v)
                    if n:
                        comment = n
                        if not n.startswith("SRAM") and not n.startswith("g_"):
                            periph_use[cur_func].add(n.split("+")[0])
                if mn.startswith(("l", "c.l")) and p:
                    regs.pop(p[0], None)
            elif p and mn not in ("sw", "sh", "sb", "c.sw") and mn not in BRANCHES | JUMPS:
                regs.pop(p[0], None)
        except ValueError:
            pass
        tgt = target_of(pc, ops)
        if tgt is not None and mn in CALLS | JUMPS | BRANCHES:
            comment = f"-> {labels.get(tgt, hex(tgt))}"
            if mn in CALLS:
                dis.calls[cur_func].add(tgt)
        shown = f"{','.join(p[:-1])}{', ' if len(p) > 1 else ''}0x{tgt:x}" if (tgt is not None and mn in CALLS | JUMPS | BRANCHES) else ops
        line = f"  {pc:05x}:  {raw.hex():<10} {mn:<9} {shown}"
        lines.append(f"{line:<62} ; {comment}" if comment else line)
        if mn in TERMINATORS | JUMPS:
            regs.clear()
        regs["gp"] = GP_VALUE
        pc += size
    flush_data()
    (out_dir / "firmware.S").write_text("\n".join(lines) + "\n", encoding="utf-8")

    code_bytes = sum(i[0] for i in dis.insns.values())
    summ = [f"Code reached: {code_bytes} bytes in {len(dis.insns)} instructions, {len(funcs)} functions",
            f"Undecoded 16-bit words (likely WCH XW extension, shown as '.xw?'): {dis.unknown}",
            "", "Vector table handlers:"]
    for tgt, names in sorted(dis.handlers.items()):
        desc = ", ".join(names) if len(names) < 4 else f"{len(names)} vectors (default handler)"
        summ.append(f"  0x{tgt:04X}  {desc}")
    summ += ["", "Functions: address name | peripherals | callees"]
    for f in funcs:
        per = ", ".join(sorted(periph_use.get(f, ())))
        cal = ", ".join(labels.get(t, hex(t)) for t in sorted(dis.calls.get(f, ())))
        summ.append(f"  0x{f:04X} {labels[f]:<24} | {per:<30} | {cal}")
    (out_dir / "functions.txt").write_text("\n".join(summ) + "\n", encoding="utf-8")
    return code_bytes


def main():
    src, out_dir = Path(sys.argv[1]), Path(sys.argv[2])
    code_end = int(sys.argv[3], 16) if len(sys.argv) > 3 else 0x6000
    out_dir.mkdir(parents=True, exist_ok=True)
    symbols = {}
    if len(sys.argv) > 4:
        for line in Path(sys.argv[4]).read_text(encoding="utf-8").splitlines():
            line = line.split("#")[0].strip()
            if line:
                addr, name = line.split(None, 1)
                symbols[int(addr, 16)] = name.strip()
    for a in [a for a in symbols if a >= 0x20000000]:
        RAM_SYMBOLS[a] = symbols.pop(a)
    dis = Disassembler(src.read_bytes(), code_end, symbols)
    dis.run()
    code_bytes = emit(dis, src.name, out_dir)
    print(f"{len(dis.insns)} instructions ({code_bytes} bytes), {len(dis.funcs)} functions, "
          f"{dis.xw_count} XW instructions, {dis.unknown} undecoded -> {out_dir}")


if __name__ == "__main__":
    main()

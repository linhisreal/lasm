//! FPCR and FPSR, which AArch32 calls FPSCR. Only a program that names them passes the control word
//! to its float instructions and collects the exceptions they raise.

use lasm_ir::{BinOp, Cond as IrCond, Diagnostic, Op, Reg, Value};

use super::ops::{Lowerer, ZERO};
use super::sve::TPIDR;
use super::{FPCR, FPSR, NZCV};
use crate::a64::parser::{Item, ItemKind, Operand};

type Result<T> = std::result::Result<T, Diagnostic>;

/// Bits of FPCR and FPSR.
const DEFAULT_NAN: u32 = 1 << 25;
const FLUSH: u32 = 1 << 24;
const SATURATED: u32 = 1 << 27;
const FLUSH_16: u32 = 1 << 19;
const ALTERNATIVE_16: u32 = 1 << 26;
/// In the control word: f16 as numbers all the way up, without infinities and NaNs, and f16
/// denormals as zero.
pub(crate) const ALTERNATIVE: u32 = 1 << 15;
pub(crate) const FLUSH_HALF: u32 = 1 << 16;
/// In the control word: the flags are read back, so none may be skipped.
pub(crate) const TRACKED: u32 = 1 << 17;

pub(crate) fn tracks(items: &[Item]) -> bool {
    items.iter().any(|item| {
        let ItemKind::Instr(i) = &item.kind else {
            return false;
        };
        let named = |name: &str| {
            (i.operands.iter())
                .any(|o| matches!(o, Operand::Sym(s, 0) if s.eq_ignore_ascii_case(name)))
        };
        match i.mnemonic.as_str() {
            "mrs" | "msr" => named("fpcr") || named("fpsr"),
            m if m.starts_with("vmsr") || m.starts_with("vjcvt") => true,
            m if m.starts_with("vmrs") => !named("apsr_nzcv"),
            _ => false,
        }
    })
}

/// Whether `tpidr_el0` may be other than 0 where the source reads it. Code the program writes may
/// set it too.
pub(crate) fn sets_thread(items: &[Item], rewrites: bool) -> bool {
    items.iter().any(|item| match &item.kind {
        ItemKind::Instr(i) if i.mnemonic == "msr" || rewrites && i.mnemonic == "mrs" => {
            (i.operands.iter())
                .any(|o| matches!(o, Operand::Sym(s, 0) if s.eq_ignore_ascii_case("tpidr_el0")))
        }
        _ => false,
    })
}

impl Lowerer<'_> {
    /// Adds exceptions, in the runtime's order, to the ones already collected.
    pub(crate) fn raise(&mut self, flags: Value) {
        if self.tracks && flags != ZERO {
            let flags = self.counted_flags(flags);
            let all = self.bin(BinOp::Or, Value::Reg(Reg(FPSR)), flags);
            self.mov(Reg(FPSR), all);
        }
    }

    /// `flags` if the lane being worked out is on.
    pub(crate) fn counted_flags(&mut self, flags: Value) -> Value {
        let Some((on, lane)) = self.raising else {
            return flags;
        };
        let bit = self.bin(BinOp::And, on, Value::Imm(1 << (lane * self.at)));
        self.select((IrCond::Ne, bit, ZERO), flags, ZERO)
    }

    /// Sets QC where `test` holds.
    pub(crate) fn saturates(&mut self, (cond, a, b): (IrCond, Value, Value)) {
        if self.tracks {
            let hit = self.set(cond, a, b);
            let bit = self.bin(BinOp::Sll, hit, Value::Imm(27));
            self.raise(bit);
        }
    }

    /// Lowers what `f` does without its exceptions.
    pub(crate) fn quietly<T>(&mut self, f: impl FnOnce(&mut Self) -> T) -> T {
        let tracks = std::mem::replace(&mut self.tracks, false);
        let r = f(self);
        self.tracks = tracks;
        r
    }

    // Bits `from` of `v`, moved to `to`.
    fn moved(&mut self, v: Value, from: u32, to: u32) -> Value {
        let bits = self.bin(BinOp::And, v, Value::Imm(from));
        let (a, b) = (from.trailing_zeros(), to.trailing_zeros());
        if a > b {
            self.bin(BinOp::Srl, bits, Value::Imm(a - b))
        } else {
            self.bin(BinOp::Sll, bits, Value::Imm(b - a))
        }
    }

    fn gathered(&mut self, v: Value, moves: &[(u32, u32)], start: u32) -> Value {
        let gathered = self.settled(1, |s| {
            let mut all = Value::Imm(start);
            for &(from, to) in moves {
                let part = s.moved(v, from, to);
                all = s.bin(BinOp::Or, all, part);
            }
            vec![all]
        });
        gathered[0]
    }

    /// FPCR from the control word: rounding up is 1 and down 2 there, the other way round here.
    pub(crate) fn read_fpcr(&mut self) -> Value {
        let moves = [
            (1, 2 << 22),
            (2, 1 << 22),
            (4, FLUSH),
            (1 << 14, DEFAULT_NAN),
            (ALTERNATIVE, ALTERNATIVE_16),
            (FLUSH_HALF, FLUSH_16),
        ];
        self.gathered(Value::Reg(Reg(FPCR)), &moves, 0)
    }

    pub(crate) fn write_fpcr(&mut self, v: Value) {
        let moves = [
            (2 << 22, 1),
            (1 << 22, 2),
            (FLUSH, 4),
            (FLUSH, 8),
            (DEFAULT_NAN, 1 << 14),
            (ALTERNATIVE_16, ALTERNATIVE),
            (FLUSH_16, FLUSH_HALF),
        ];
        let word = self.gathered(v, &moves, TRACKED);
        self.mov(Reg(FPCR), word);
    }

    /// FPSR from the runtime's IE DE ZE OE UE PE: IOC DZC OFC UFC IXC, and IDC in bit 7.
    pub(crate) fn read_fpsr(&mut self) -> Value {
        let moves = [(1, 1), (0x3C, 0x1E), (2, 0x80), (SATURATED, SATURATED)];
        self.gathered(Value::Reg(Reg(FPSR)), &moves, 0)
    }

    pub(crate) fn write_fpsr(&mut self, v: Value) {
        let moves = [(1, 1), (0x1E, 0x3C), (0x80, 2), (SATURATED, SATURATED)];
        let flags = self.gathered(v, &moves, 0);
        self.mov(Reg(FPSR), flags);
    }

    /// `mrs` and `msr` of the registers a program can use without an operating system.
    pub(crate) fn system_register(&mut self, read: bool, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        if let ([Operand::Sym(name, 0), Operand::Imm(by)], false) = (ops, read)
            && name.eq_ignore_ascii_case("tco")
        {
            self.write_checks(Value::Imm(*by as u32 & 1));
            return Ok(());
        }
        let (general, special) = if read { (0, 1) } else { (1, 0) };
        if let Some(Operand::Sym(name, 0)) = ops.get(special)
            && self.mode_register(read, name, ops)?
        {
            return Ok(());
        }
        let g = self.reg(ops, general)?;
        let name = match ops.get(special) {
            Some(Operand::Sym(name, 0)) => name.to_ascii_lowercase(),
            _ => return Err(self.error_at(special, "expected a system register")),
        };
        match (name.as_str(), read) {
            ("fpcr", true) => {
                let v = self.read_fpcr();
                self.write(g, &[v, ZERO]);
            }
            ("fpsr", true) => {
                let v = self.read_fpsr();
                self.write(g, &[v, ZERO]);
            }
            ("nzcv", true) => {
                let flags = std::array::from_fn(|n| Value::Reg(Reg(NZCV + n as u16)));
                let v = self.pack_nzcv(flags);
                self.write(g, &[v, ZERO]);
            }
            ("tco", true) => {
                let v = self.read_checks();
                self.write(g, &[v, ZERO]);
            }
            // Cache lines of 64 bytes, which `dc zva` clears too.
            ("ctr_el0", true) => self.write(g, &[Value::Imm(0x8444_C004), ZERO]),
            ("tpidr_el0", true) => {
                let words = if self.program.thread {
                    [Value::Reg(Reg(TPIDR)), Value::Reg(Reg(TPIDR + 1))]
                } else {
                    [ZERO, ZERO]
                };
                self.write(g, &words);
            }
            ("tpidr_el0", false) => {
                let new = self.read(g);
                self.mov(Reg(TPIDR), new[0]);
                self.mov(Reg(TPIDR + 1), new.get(1).copied().unwrap_or(ZERO));
            }
            // Microseconds, as the runtime's clock counts.
            ("cntfrq_el0", true) => self.write(g, &[Value::Imm(1_000_000), ZERO]),
            ("cntvct_el0", true) => {
                let now = [self.temp(), self.temp()];
                self.push(Op::Clock { dst: now.to_vec() });
                self.write(g, &now.map(Value::Reg));
            }
            ("dczid_el0", true) => self.write(g, &[Value::Imm(4), ZERO]),
            ("tco", false) => {
                let v = self.read(g)[0];
                let off = self.bin(BinOp::Srl, v, Value::Imm(25));
                self.write_checks(off);
            }
            ("fpcr", false) => {
                let v = self.read(g)[0];
                self.write_fpcr(v);
            }
            ("fpsr", false) => {
                let v = self.read(g)[0];
                self.write_fpsr(v);
            }
            ("nzcv", false) => {
                let v = self.read(g)[0];
                let flags = std::array::from_fn(|n| {
                    let down = self.bin(BinOp::Srl, v, Value::Imm(31 - n as u32));
                    self.bin(BinOp::And, down, Value::Imm(1))
                });
                self.set_nzcv(flags);
            }
            _ => {
                let message = format!("`{name}` is not supported yet");
                return Err(self.error_at(special, message));
            }
        }
        Ok(())
    }
}

use lasm_ir::{Access, BinOp, Cond as IrCond, Diagnostic, Op, Reg, Terminator, Value, WideOp};

use super::decode::{Decoded, decode, is_barrier, plain, thread_pointer};
use super::native::pc_value;
use super::{covered_by, skips, writes_pc};
use crate::a64::lower::flags::{CARRY, Kind};
use crate::a64::lower::ops::{Lowerer, ZERO, slot};
use crate::a64::lower::{END_OF_TEXT, NZCV, xlo};
use crate::a64::parser::{Gpr, Modifier, Offset, Operand, PC, Reloc, SP, Shift, ZR};
use crate::common::cond::Cond;

type Result<T> = std::result::Result<T, Diagnostic>;

const LR: Gpr = Gpr { n: 14, wide: false };
const NONE: Gpr = Gpr { n: ZR, wide: false };
pub(crate) const STACK: Gpr = Gpr { n: SP, wide: false };

const NOTHING: &[&str] = &[
    "nop", "dmb", "dsb", "isb", "yield", "pld", "pldw", "pli", "clrex", "sev", "wfe", "wfi",
    "sevl", "csdb", "dbg",
];

fn negate(c: IrCond) -> IrCond {
    match c {
        IrCond::Eq => IrCond::Ne,
        IrCond::Ne => IrCond::Eq,
        IrCond::Lt => IrCond::Ge,
        IrCond::Ge => IrCond::Lt,
        IrCond::Ltu => IrCond::Geu,
        IrCond::Geu => IrCond::Ltu,
        IrCond::Gt => IrCond::Le,
        IrCond::Le => IrCond::Gt,
        IrCond::Gtu => IrCond::Leu,
        IrCond::Leu => IrCond::Gtu,
    }
}

// The rotation an assembler would give `v`: `None` for an 8-bit value, which leaves C alone.
fn rotated(v: u32) -> Option<bool> {
    if v <= 0xFF {
        return None;
    }
    let encodable = |x: u32| (0..16).any(|r| x.rotate_left(2 * r) <= 0xFF);
    if encodable(v) {
        return Some(v >> 31 == 1);
    }
    // `ands r0, #0xFFFFFF00` assembles as `bics r0, #0xFF`, which leaves C alone.
    if (!v) <= 0xFF {
        return None;
    }
    Some((!v) >> 31 == 1)
}

impl Lowerer<'_> {
    pub(crate) fn a32(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<Option<Terminator>> {
        if mnemonic == END_OF_TEXT {
            return Ok(Some(Terminator::EndOfText));
        }
        if let ".divu64" | ".divs64" = mnemonic {
            self.divide64(mnemonic == ".divs64");
            return Ok(None);
        }
        if self.convert64(mnemonic) {
            return Ok(None);
        }
        let plain = mnemonic.trim_end_matches(".w").trim_end_matches(".n");
        // The instructions an `it` covers carry their conditions themselves.
        if covered_by(plain) > 0 || NOTHING.contains(&plain) {
            return Ok(None);
        }
        let d = decode(mnemonic)
            .ok_or_else(|| self.error(format!("`{mnemonic}` is not supported yet")))?;
        if d.cond == Cond::Al {
            return self.a32_body(&d, ops);
        }
        let (cond, a, b) = self.test(d.cond);
        if d.base == "b" {
            self.count(ops, &[1])?;
            return Ok(Some(Terminator::Branch {
                cond,
                a,
                b,
                target: self.target(ops, 0)?,
                fallthrough: self.next,
            }));
        }
        if skips(&d) || writes_pc(&d, ops) {
            let target = self.next;
            self.push(Op::Exit {
                cond: negate(cond),
                a,
                b,
                target,
            });
            return self.a32_body(&d, ops);
        }
        // Test once, before the instruction can change what the test reads.
        let holds = self.set(cond, a, b);
        self.guard = Some((IrCond::Ne, holds, ZERO));
        let lowered = self.a32_body(&d, ops);
        self.guard = None;
        if self.produced.is_some() {
            self.produced = Some(None);
        }
        lowered
    }

    fn a32_body(&mut self, d: &Decoded, ops: &[Operand]) -> Result<Option<Terminator>> {
        let d = &Decoded {
            base: plain(d.base),
            ..*d
        };
        match d.base {
            "and" | "eor" | "orr" | "orn" | "bic" | "add" | "adc" | "sub" | "sbc" | "rsb"
            | "rsc" | "mov" | "mvn" | "tst" | "teq" | "cmp" | "cmn" | "neg" => self.data(d, ops),
            "lsl" | "lsr" | "asr" | "ror" | "rrx" => self.shift_instr(d, ops),
            "mul" | "mla" | "mls" => {
                self.multiply32(d, ops)?;
                Ok(None)
            }
            "umull" | "smull" | "umlal" | "smlal" => {
                self.multiply_long(d, ops)?;
                Ok(None)
            }
            "sdiv" | "udiv" => {
                self.count(ops, &[2, 3])?;
                let rd = self.reg(ops, 0)?;
                let (n, m) = if ops.len() == 3 { (1, 2) } else { (0, 1) };
                let a = self.read(self.reg(ops, n)?)[0];
                let b = self.read(self.reg(ops, m)?)[0];
                let op = if d.base == "sdiv" {
                    BinOp::Div
                } else {
                    BinOp::Divu
                };
                // A zero divisor gives 0.
                let q = self.bin(op, a, b);
                let r = self.select((IrCond::Eq, b, ZERO), ZERO, q);
                self.write(rd, &[r]);
                Ok(None)
            }
            "movw" | "movt" => {
                self.count(ops, &[2])?;
                let rd = self.reg(ops, 0)?;
                let half = match ops.get(1) {
                    Some(Operand::Imm(v)) if (0..=0xFFFF).contains(v) => *v as u32,
                    Some(Operand::Reloc(Reloc::Lower16 | Reloc::Upper16, name, offset)) => {
                        let addr = self.symbol(1, name, *offset)?;
                        match ops.get(1) {
                            Some(Operand::Reloc(Reloc::Upper16, ..)) => addr >> 16,
                            _ => addr & 0xFFFF,
                        }
                    }
                    _ => {
                        return Err(self.error_at(1, "expected a 16-bit immediate or `:lower16:`"));
                    }
                };
                let r = if d.base == "movw" {
                    Value::Imm(half)
                } else {
                    let low = self.read(rd)[0];
                    let kept = self.bin(BinOp::And, low, Value::Imm(0xFFFF));
                    self.bin(BinOp::Or, kept, Value::Imm(half << 16))
                };
                self.write(rd, &[r]);
                Ok(None)
            }
            "b" => {
                self.count(ops, &[1])?;
                Ok(Some(Terminator::Jump(self.target(ops, 0)?)))
            }
            "bl" => {
                self.count(ops, &[1])?;
                let target = self.target(ops, 0)?;
                self.mov(xlo(LR.n), Value::Imm(self.link));
                Ok(Some(Terminator::Jump(target)))
            }
            "cbz" | "cbnz" => {
                self.count(ops, &[2])?;
                let a = self.read(self.reg(ops, 0)?)[0];
                Ok(Some(Terminator::Branch {
                    cond: if d.base == "cbz" {
                        IrCond::Eq
                    } else {
                        IrCond::Ne
                    },
                    a,
                    b: ZERO,
                    target: self.target(ops, 1)?,
                    fallthrough: self.next,
                }))
            }
            "tbb" | "tbh" => self.table_branch(d.base == "tbh", ops),
            "bx" | "blx" => {
                self.count(ops, &[1])?;
                if d.base == "blx" && !matches!(ops.first(), Some(Operand::Reg(_))) {
                    let target = self.target(ops, 0)?;
                    self.mov(xlo(LR.n), Value::Imm(self.link));
                    return Ok(Some(Terminator::Jump(target)));
                }
                let rm = self.reg(ops, 0)?;
                let base = match slot(rm) {
                    Some(r) => r,
                    None => self.value_reg(self.read(rm)[0]),
                };
                let base = if self.program.rewrites {
                    base
                } else if self.program.odd_links || self.program.interworks && rm.n != LR.n {
                    let even = self.bin(BinOp::And, Value::Reg(base), Value::Imm(!1));
                    self.value_reg(even)
                } else {
                    base
                };
                let link = (d.base == "blx").then_some((xlo(LR.n), self.link));
                Ok(Some(Terminator::JumpIndirect {
                    base,
                    offset: 0,
                    link,
                }))
            }
            "ldr" | "ldrb" | "ldrh" | "ldrsb" | "ldrsh" | "ldrd" | "str" | "strb" | "strh"
            | "strd" => self.transfer(d, ops),
            b if b.starts_with("ldm") || b.starts_with("stm") || b == "push" || b == "pop" => {
                self.multiple(d, ops)
            }
            "clz" | "rev" | "rev16" | "rbit" => {
                self.bits(d.base, ops)?;
                Ok(None)
            }
            "revsh" => {
                self.count(ops, &[2])?;
                let rd = self.reg(ops, 0)?;
                let x = self.read(self.reg(ops, 1)?)[0];
                let swapped = self.bin(BinOp::Bswap, x, ZERO);
                let r = self.bin(BinOp::Sra, swapped, Value::Imm(16));
                self.write(rd, &[r]);
                Ok(None)
            }
            "ubfx" | "sbfx" | "bfi" | "bfc" => {
                self.bitfield(d.base, ops)?;
                Ok(None)
            }
            "uxtb" | "uxth" | "sxtb" | "sxth" | "uxtab" | "uxtah" | "sxtab" | "sxtah" => {
                let add = d.base.len() == 5;
                let rd = self.reg(ops, 0)?;
                let (at, base) = if add {
                    (2, Some(self.reg(ops, 1)?))
                } else {
                    (1, None)
                };
                let rm = if ops.len() > at {
                    self.reg(ops, at)?
                } else {
                    rd
                };
                let x = self.read(rm)[0];
                let x = match ops.get(at + 1) {
                    None => x,
                    Some(Operand::Modifier(Modifier::Shift(Shift::Ror, k @ (0 | 8 | 16 | 24)))) => {
                        self.shifted(x, Modifier::Shift(Shift::Ror, *k), false, at + 1)?
                            .0
                    }
                    Some(_) => {
                        return Err(self.error_at(at + 1, "expected `ror #8`, `#16` or `#24`"));
                    }
                };
                self.count(ops, &[at + 1, at + 2])?;
                let bytes = if d.base.ends_with('b') { 1 } else { 2 };
                let mut r = self.extend(&[x], bytes, d.base.starts_with('s'), 1)[0];
                if let Some(base) = base {
                    let a = self.read(base)[0];
                    r = self.bin(BinOp::Add, a, r);
                }
                self.write(rd, &[r]);
                Ok(None)
            }
            "smmul" | "smmulr" | "smmla" | "smmlar" | "smmls" | "smmlsr" | "umaal" => {
                self.multiply_high(d, ops)?;
                Ok(None)
            }
            "ssat" | "usat" => {
                self.saturate(d.base == "ssat", ops)?;
                Ok(None)
            }
            b if super::dsp::BASES.contains(&b) => {
                self.dsp(d, ops)?;
                Ok(None)
            }
            b if b.starts_with("smul") || b.starts_with("smla") => {
                self.multiply_halves(b, ops)?;
                Ok(None)
            }
            "adr" => {
                self.count(ops, &[2])?;
                let rd = self.reg(ops, 0)?;
                let addr = self.target(ops, 1)?;
                self.write(rd, &[Value::Imm(addr)]);
                Ok(None)
            }
            "ldrex" | "ldrexb" | "ldrexh" | "ldrexd" | "strex" | "strexb" | "strexh" | "strexd" => {
                self.exclusive(d, ops)
            }
            "mrs" => {
                self.count(ops, &[2])?;
                let rd = self.reg(ops, 0)?;
                match ops.get(1) {
                    Some(Operand::Sym(name, 0))
                        if matches!(name.to_ascii_lowercase().as_str(), "apsr" | "cpsr") => {}
                    _ => return Err(self.error_at(1, "expected `apsr`")),
                }
                let flags = self.nzcv();
                let nzcv = self.pack_nzcv(flags);
                let rest = self.pack_q_ge();
                let r = self.bin(BinOp::Or, nzcv, rest);
                self.write(rd, &[r]);
                Ok(None)
            }
            "msr" => {
                self.write_apsr(ops)?;
                Ok(None)
            }
            "svc" | "swi" => {
                let mut reads: Vec<Reg> = (0..6).map(xlo).collect();
                reads.push(xlo(7));
                self.push(Op::Syscall {
                    reads,
                    writes: vec![xlo(0)],
                });
                Ok(None)
            }
            "nop" => Ok(None),
            "mcr" if is_barrier(ops) => Ok(None),
            "mrc" if thread_pointer(ops).is_some() => {
                let rd = self.reg(ops, 2)?;
                self.write(rd, &[ZERO]);
                Ok(None)
            }
            "udf" | "bkpt" => {
                let code = match ops.first() {
                    Some(Operand::Imm(n)) => format!(" #{n:#x}"),
                    _ => String::new(),
                };
                self.push(Op::Trap(format!("`{}{code}` reached", d.base)));
                Ok(None)
            }
            b if super::extension::BASES.contains(&b) => {
                self.a32_extension(d, ops)?;
                Ok(None)
            }
            v if v.starts_with('v') => {
                self.vfp(d, ops)?;
                Ok(None)
            }
            _ => Err(self.error(format!("`{}` is not supported yet", self.mnemonic()))),
        }
    }

    // A value as a register an op can name.
    pub(crate) fn value_reg(&mut self, v: Value) -> Reg {
        match v {
            Value::Reg(r) => r,
            imm => {
                let t = self.temp();
                self.mov(t, imm);
                t
            }
        }
    }

    // Writes `r` to `dst`; for `pc`, jumps to it.
    fn result(&mut self, dst: Gpr, r: Value) -> Option<Terminator> {
        if dst.n != PC {
            self.write(dst, &[r]);
            return None;
        }
        let r = match r {
            Value::Reg(_) if self.program.odd_links && !self.program.rewrites => {
                self.bin(BinOp::And, r, Value::Imm(!1))
            }
            _ => r,
        };
        let base = self.value_reg(r);
        Some(Terminator::JumpIndirect {
            base,
            offset: 0,
            link: None,
        })
    }

    // Arithmetic on `pc` stays in Thumb whatever the address says.
    fn computed(&mut self, dst: Gpr, r: Value) -> Option<Terminator> {
        let stays = self.program.rewrites && self.thumb && dst.n == PC;
        let r = if stays {
            self.bin(BinOp::Or, r, Value::Imm(1))
        } else {
            r
        };
        self.result(dst, r)
    }

    fn data(&mut self, d: &Decoded, ops: &[Operand]) -> Result<Option<Terminator>> {
        let compare = matches!(d.base, "tst" | "teq" | "cmp" | "cmn");
        let (dst, rn, at) = if compare {
            (NONE, Some(self.reg(ops, 0)?), 1)
        } else if matches!(d.base, "mov" | "mvn" | "neg") {
            (self.reg(ops, 0)?, None, 1)
        } else {
            let rd = self.reg(ops, 0)?;
            if ops.len() >= 3 && !matches!(ops[2], Operand::Modifier(_)) {
                (rd, Some(self.reg(ops, 1)?), 2)
            } else {
                (rd, Some(rd), 1)
            }
        };
        let logical = matches!(
            d.base,
            "and" | "eor" | "orr" | "orn" | "bic" | "mov" | "mvn" | "tst" | "teq"
        );
        let flags = d.s || compare;
        let (b, carry) = self.operand2(ops, at, logical && flags)?;
        let a = match rn {
            Some(r) if r.n == PC && matches!(ops.get(at), Some(Operand::Imm(_))) => {
                Value::Imm(pc_value(self.pc, self.thumb, true))
            }
            Some(r) => self.read(r)[0],
            None => ZERO,
        };
        if logical {
            let r = match d.base {
                "and" | "tst" => self.bin(BinOp::And, a, b),
                "eor" | "teq" => self.bin(BinOp::Xor, a, b),
                "orr" => self.bin(BinOp::Or, a, b),
                "mov" => b,
                _ => {
                    let nb = self.bin(BinOp::Xor, b, Value::Imm(u32::MAX));
                    match d.base {
                        "orn" => self.bin(BinOp::Or, a, nb),
                        "bic" => self.bin(BinOp::And, a, nb),
                        _ => nb,
                    }
                }
            };
            if flags && dst.n != PC {
                self.produce_nz(dst, r, carry);
                return Ok(None);
            }
            return Ok(self.computed(dst, r));
        }
        let (x, y) = match d.base {
            "rsb" | "rsc" | "neg" => (b, a),
            _ => (a, b),
        };
        if matches!(d.base, "adc" | "sbc" | "rsc") {
            let y = if d.base == "adc" {
                y
            } else {
                self.bin(BinOp::Xor, y, Value::Imm(u32::MAX))
            };
            let (r, c, v) = self.add_carry(x, y, CARRY);
            if flags && dst.n != PC {
                let n = self.set(IrCond::Lt, r, ZERO);
                let z = self.set(IrCond::Eq, r, ZERO);
                self.write(dst, &[r]);
                self.set_nzcv([n, z, c, v]);
                return Ok(None);
            }
            return Ok(self.computed(dst, r));
        }
        let add = matches!(d.base, "add" | "cmn");
        let r = if add {
            self.bin(BinOp::Add, x, y)
        } else {
            self.bin(BinOp::Sub, x, y)
        };
        if flags && dst.n != PC {
            let kind = if add { Kind::Add } else { Kind::Sub };
            self.produce(kind, dst, &[x], &[y], &[r]);
            return Ok(None);
        }
        Ok(self.computed(dst, r))
    }

    /// Operand2 at `ops[i]`: its value and, when `carry` asks, the shifter's carry out, `None`
    /// where C stays as it was.
    fn operand2(
        &mut self,
        ops: &[Operand],
        i: usize,
        carry: bool,
    ) -> Result<(Value, Option<Value>)> {
        match ops.get(i) {
            Some(Operand::Imm(n)) => {
                self.count(ops, &[i + 1])?;
                let v = *n as u32;
                let c = if carry {
                    rotated(v).map(|bit| Value::Imm(bit as u32))
                } else {
                    None
                };
                Ok((Value::Imm(v), c))
            }
            Some(Operand::Reg(r)) => {
                let x = self.read(*r)[0];
                match ops.get(i + 1) {
                    None => Ok((x, None)),
                    Some(Operand::Modifier(m)) => {
                        self.count(ops, &[i + 2])?;
                        self.shifted(x, *m, carry, i + 1)
                    }
                    Some(_) => Err(self.error_at(i + 1, "expected a shift")),
                }
            }
            _ => Err(self.error_at(i, "expected a register or an immediate")),
        }
    }

    pub(super) fn shifted(
        &mut self,
        x: Value,
        m: Modifier,
        carry: bool,
        at: usize,
    ) -> Result<(Value, Option<Value>)> {
        let bit = |this: &mut Self, at: Value| {
            let moved = this.bin(BinOp::Srl, x, at);
            this.bin(BinOp::And, moved, Value::Imm(1))
        };
        let imm = Value::Imm;
        match m {
            Modifier::Shift(kind, amount) => {
                let k = amount as u32;
                let (value, c) = match (kind, k) {
                    (_, 0) => (x, None),
                    (Shift::Lsl, 1..=31) => {
                        let v = self.bin(BinOp::Sll, x, imm(k));
                        (v, carry.then(|| bit(self, imm(32 - k))))
                    }
                    (Shift::Lsr, 1..=31) => {
                        let v = self.bin(BinOp::Srl, x, imm(k));
                        (v, carry.then(|| bit(self, imm(k - 1))))
                    }
                    (Shift::Lsr, 32) => (ZERO, carry.then(|| bit(self, imm(31)))),
                    (Shift::Asr, 1..=32) => {
                        let v = self.bin(BinOp::Sra, x, imm(k.min(31)));
                        (v, carry.then(|| bit(self, imm(k - 1))))
                    }
                    (Shift::Ror, 1..=31) => {
                        let low = self.bin(BinOp::Srl, x, imm(k));
                        let high = self.bin(BinOp::Sll, x, imm(32 - k));
                        let v = self.bin(BinOp::Or, low, high);
                        (v, carry.then(|| bit(self, imm(k - 1))))
                    }
                    _ => return Err(self.error_at(at, format!("shift amount {k} out of range"))),
                };
                Ok((value, c))
            }
            Modifier::Rrx => {
                let low = self.bin(BinOp::Srl, x, imm(1));
                let top = self.bin(BinOp::Sll, CARRY, imm(31));
                let v = self.bin(BinOp::Or, low, top);
                Ok((v, carry.then(|| bit(self, ZERO))))
            }
            Modifier::ShiftReg(kind, rs) => {
                let by = self.read(rs)[0];
                let amount = self.bin(BinOp::And, by, imm(0xFF));
                let under = (IrCond::Ltu, amount, imm(32));
                let value = match kind {
                    Shift::Lsl | Shift::Lsr => {
                        let op = if kind == Shift::Lsl {
                            BinOp::Sll
                        } else {
                            BinOp::Srl
                        };
                        let v = self.bin(op, x, amount);
                        self.select(under, v, ZERO)
                    }
                    Shift::Asr => {
                        let v = self.bin(BinOp::Sra, x, amount);
                        let fill = self.bin(BinOp::Sra, x, imm(31));
                        self.select(under, v, fill)
                    }
                    Shift::Ror => {
                        let k = self.bin(BinOp::And, amount, imm(31));
                        let low = self.bin(BinOp::Srl, x, k);
                        let back = self.bin(BinOp::Sub, imm(32), k);
                        let high = self.bin(BinOp::Sll, x, back);
                        let rotated = self.bin(BinOp::Or, low, high);
                        // A rotate by 0 shifts left by 32, which the IR reads as 0.
                        self.select((IrCond::Eq, k, ZERO), x, rotated)
                    }
                };
                if !carry {
                    return Ok((value, None));
                }
                // The last bit shifted out; a shift by 0 keeps C.
                let out = match kind {
                    Shift::Lsl => {
                        let at = self.bin(BinOp::Sub, imm(32), amount);
                        let c = bit(self, at);
                        self.select((IrCond::Leu, amount, imm(32)), c, ZERO)
                    }
                    Shift::Lsr => {
                        let at = self.bin(BinOp::Sub, amount, imm(1));
                        let c = bit(self, at);
                        self.select((IrCond::Leu, amount, imm(32)), c, ZERO)
                    }
                    Shift::Asr => {
                        let at = self.bin(BinOp::Sub, amount, imm(1));
                        let c = bit(self, at);
                        let sign = bit(self, imm(31));
                        self.select((IrCond::Leu, amount, imm(32)), c, sign)
                    }
                    Shift::Ror => self.bin(BinOp::Srl, value, imm(31)),
                };
                let c = self.select((IrCond::Eq, amount, ZERO), CARRY, out);
                Ok((value, Some(c)))
            }
            _ => Err(self.error_at(at, "expected `lsl`, `lsr`, `asr`, `ror` or `rrx`")),
        }
    }

    // `lsl rd, rm, #n` and the rest are `mov rd, rm, lsl #n`.
    fn shift_instr(&mut self, d: &Decoded, ops: &[Operand]) -> Result<Option<Terminator>> {
        let rd = self.reg(ops, 0)?;
        let (rm, by) = match (d.base, ops.len()) {
            ("rrx", 2) => (self.reg(ops, 1)?, None),
            ("rrx", _) => return Err(self.error("`rrx` takes 2 operands")),
            (_, 3) => (self.reg(ops, 1)?, Some(&ops[2])),
            (_, 2) => (rd, Some(&ops[1])),
            _ => return Err(self.error(format!("`{}` takes 2 or 3 operands", d.base))),
        };
        let kind = match d.base {
            "lsl" => Shift::Lsl,
            "lsr" => Shift::Lsr,
            "asr" => Shift::Asr,
            _ => Shift::Ror,
        };
        let modifier = match by {
            None => Modifier::Rrx,
            Some(Operand::Imm(n)) if (0..=32).contains(n) => Modifier::Shift(kind, *n as u8),
            Some(Operand::Reg(rs)) => Modifier::ShiftReg(kind, *rs),
            Some(_) => return Err(self.error_at(ops.len() - 1, "expected a shift amount")),
        };
        let x = self.read(rm)[0];
        let (r, carry) = self.shifted(x, modifier, d.s, ops.len() - 1)?;
        if d.s && rd.n != PC {
            self.produce_nz(rd, r, carry);
            return Ok(None);
        }
        Ok(self.result(rd, r))
    }

    fn multiply32(&mut self, d: &Decoded, ops: &[Operand]) -> Result<()> {
        let rd = self.reg(ops, 0)?;
        let (n, m) = match (d.base, ops.len()) {
            ("mul", 2) => (rd, self.reg(ops, 1)?),
            ("mul", 3) | (_, 4) => (self.reg(ops, 1)?, self.reg(ops, 2)?),
            _ => return Err(self.error(format!("`{}` takes the wrong operands", d.base))),
        };
        let (a, b) = (self.read(n)[0], self.read(m)[0]);
        let product = self.bin(BinOp::Mul, a, b);
        let r = match d.base {
            "mul" => product,
            _ => {
                let acc = self.read(self.reg(ops, 3)?)[0];
                let op = if d.base == "mla" {
                    BinOp::Add
                } else {
                    BinOp::Sub
                };
                self.bin(op, acc, product)
            }
        };
        if d.s {
            self.produce_nz(rd, r, None);
        } else {
            self.write(rd, &[r]);
        }
        Ok(())
    }

    fn multiply_long(&mut self, d: &Decoded, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[4])?;
        let (lo, hi) = (self.reg(ops, 0)?, self.reg(ops, 1)?);
        let a = self.read(self.reg(ops, 2)?)[0];
        let b = self.read(self.reg(ops, 3)?)[0];
        let high = if d.base.starts_with('s') {
            BinOp::Mulh
        } else {
            BinOp::Mulhu
        };
        let mut r = vec![self.bin(BinOp::Mul, a, b), self.bin(high, a, b)];
        if d.base.ends_with("lal") {
            let acc = [self.read(lo)[0], self.read(hi)[0]];
            r = self.add(&acc, &r);
        }
        self.write(lo, &[r[0]]);
        self.write(hi, &[r[1]]);
        if d.s {
            let n = self.set(IrCond::Lt, r[1], ZERO);
            let any = self.bin(BinOp::Or, r[0], r[1]);
            let z = self.set(IrCond::Eq, any, ZERO);
            self.mov(Reg(NZCV), n);
            self.mov(Reg(NZCV + 1), z);
            self.produced = Some(None);
        }
        Ok(())
    }

    // `.divu64` and `.divs64`, for the prelude: r1:r0 / r3:r2, the quotient back in r1:r0 and
    // the remainder in r3:r2, as `__aeabi_uldivmod` returns them.
    fn divide64(&mut self, signed: bool) {
        let r = |n| Value::Reg(xlo(n));
        let (op, high) = if signed {
            (WideOp::DivS, self.bin(BinOp::Sra, r(1), Value::Imm(31)))
        } else {
            (WideOp::DivU, ZERO)
        };
        let out = self.wide(
            op,
            vec![r(0), r(1), high, high, r(2), r(3), Value::Imm(64)],
            4,
        );
        for (n, v) in out.into_iter().enumerate() {
            self.mov(xlo(n as u8), v);
        }
    }

    // The high word of a signed product, optionally rounded and with an accumulator; `umaal`
    // adds two words to an unsigned product.
    fn multiply_high(&mut self, d: &Decoded, ops: &[Operand]) -> Result<()> {
        let accumulates = d.base != "smmul" && d.base != "smmulr";
        self.count(ops, if accumulates { &[4] } else { &[3] })?;
        if d.base == "umaal" {
            let (lo, hi) = (self.reg(ops, 0)?, self.reg(ops, 1)?);
            let a = self.read(self.reg(ops, 2)?)[0];
            let b = self.read(self.reg(ops, 3)?)[0];
            let product = [self.bin(BinOp::Mul, a, b), self.bin(BinOp::Mulhu, a, b)];
            let r = self.add(&product, &[self.read(lo)[0], ZERO]);
            let r = self.add(&r, &[self.read(hi)[0], ZERO]);
            self.write(lo, &[r[0]]);
            self.write(hi, &[r[1]]);
            return Ok(());
        }
        let rd = self.reg(ops, 0)?;
        let a = self.read(self.reg(ops, 1)?)[0];
        let b = self.read(self.reg(ops, 2)?)[0];
        let product = [self.bin(BinOp::Mul, a, b), self.bin(BinOp::Mulh, a, b)];
        let mut r = product.to_vec();
        if accumulates {
            let acc = [ZERO, self.read(self.reg(ops, 3)?)[0]];
            r = if d.base.starts_with("smmls") {
                self.sub(&acc, &r)
            } else {
                self.add(&acc, &r)
            };
        }
        if d.base.ends_with('r') {
            r = self.add(&r, &[Value::Imm(0x8000_0000), ZERO]);
        }
        self.write(rd, &[r[1]]);
        Ok(())
    }

    // One thread, so an exclusive store always succeeds and writes 0 to its status register.
    fn exclusive(&mut self, d: &Decoded, ops: &[Operand]) -> Result<Option<Terminator>> {
        let store = d.base.starts_with("st");
        let status = if store { Some(self.reg(ops, 0)?) } else { None };
        let first = usize::from(store);
        let size = match d.base.as_bytes()[d.base.len() - 1] {
            b'b' => 1,
            b'h' => 2,
            _ => 4,
        };
        let pair = d.base.ends_with('d');
        let at = first + 1 + usize::from(pair);
        self.count(ops, &[at + 1])?;
        let (base, offset, _) = self.a32_address(ops, at)?;
        let regs: Vec<Gpr> = (first..at)
            .map(|i| self.reg(ops, i))
            .collect::<Result<_>>()?;
        for (k, &g) in regs.iter().enumerate() {
            let offset = offset + 4 * k as i32;
            if store {
                let src = self.read(g)[0];
                self.push(Op::Store {
                    src,
                    base,
                    offset,
                    size,
                });
            } else {
                let v = self.load_words(base, offset, size, false, false)[0];
                self.write(g, &[v]);
            }
        }
        if let Some(status) = status {
            self.write(status, &[ZERO]);
        }
        Ok(None)
    }

    // `tables` in a32/mod.rs has turned a table after `[pc, r0]` into addresses; one behind
    // another base register still holds halfword offsets.
    fn table_branch(&mut self, halves: bool, ops: &[Operand]) -> Result<Option<Terminator>> {
        let target = match ops {
            [Operand::Sym(table, _), Operand::Reg(index)] => {
                let start = self.symbol(0, table, 0)?;
                let index = self.read(*index)[0];
                let at = self.bin(BinOp::Sll, index, Value::Imm(2));
                let at = self.bin(BinOp::Add, at, Value::Imm(start));
                let at = self.value_reg(at);
                self.load_word(at, 0, 4)
            }
            _ => {
                let (base, offset, _) = self.a32_address(ops, 0)?;
                let entry = self.load_word(base, offset, if halves { 2 } else { 1 });
                let bytes = self.bin(BinOp::Sll, entry, Value::Imm(1));
                self.bin(BinOp::Add, bytes, Value::Imm(self.pc_value()))
            }
        };
        let base = self.value_reg(target);
        Ok(Some(Terminator::JumpIndirect {
            base,
            offset: 0,
            link: None,
        }))
    }

    // `smulbt` and its kind: each letter picks the bottom or top half of a source. `smulw` and
    // `smlaw` take a whole first source and keep the product's top 32 of 48 bits.
    fn multiply_halves(&mut self, base: &str, ops: &[Operand]) -> Result<()> {
        let half = |s: &mut Self, x: Value, letter: u8| {
            let up = if letter == b't' {
                x
            } else {
                s.bin(BinOp::Sll, x, Value::Imm(16))
            };
            s.bin(BinOp::Sra, up, Value::Imm(16))
        };
        let letters = &base.as_bytes()[base.len() - 2..];
        let long = base.starts_with("smlal");
        let adds = base.starts_with("smla");
        self.count(ops, if adds { &[4] } else { &[3] })?;
        let from = if long { 2 } else { 1 };
        let a = self.read(self.reg(ops, from)?)[0];
        let b = self.read(self.reg(ops, from + 1)?)[0];
        let b = half(self, b, letters[1]);
        let product = if letters[0] == b'w' {
            let b = self.bin(BinOp::Sll, b, Value::Imm(16));
            self.bin(BinOp::Mulh, a, b)
        } else {
            let a = half(self, a, letters[0]);
            self.bin(BinOp::Mul, a, b)
        };
        if long {
            let (lo, hi) = (self.reg(ops, 0)?, self.reg(ops, 1)?);
            let sign = self.bin(BinOp::Sra, product, Value::Imm(31));
            let acc = [self.read(lo)[0], self.read(hi)[0]];
            let r = self.add(&acc, &[product, sign]);
            self.write(lo, &[r[0]]);
            self.write(hi, &[r[1]]);
            return Ok(());
        }
        let r = if adds {
            let acc = self.read(self.reg(ops, 3)?)[0];
            self.add_sticky(product, acc)
        } else {
            product
        };
        self.write(self.reg(ops, 0)?, &[r]);
        Ok(())
    }

    fn saturate(&mut self, signed: bool, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3, 4])?;
        let rd = self.reg(ops, 0)?;
        let bits = if signed {
            self.int(ops, 1, 1, 32)?
        } else {
            self.int(ops, 1, 0, 31)?
        };
        let x = self.read(self.reg(ops, 2)?)[0];
        let x = match ops.get(3) {
            None => x,
            Some(Operand::Modifier(m)) => self.shifted(x, *m, false, 3)?.0,
            Some(_) => return Err(self.error_at(3, "expected `lsl` or `asr`")),
        };
        let (lo, hi) = if signed {
            (-(1i64 << (bits - 1)), (1i64 << (bits - 1)) - 1)
        } else {
            (0, (1i64 << bits) - 1)
        };
        let (lo, hi) = (Value::Imm(lo as u32), Value::Imm(hi as u32));
        let floor = self.select((IrCond::Lt, x, lo), lo, x);
        let r = self.select((IrCond::Gt, floor, hi), hi, floor);
        self.stick_changed(r, x);
        self.write(rd, &[r]);
        Ok(())
    }

    // An index register with its optional shift, as a value.
    fn index(&mut self, g: Gpr, m: Option<Modifier>, at: usize) -> Result<Value> {
        let x = self.read(g)[0];
        match m {
            None => Ok(x),
            Some(m) => Ok(self.shifted(x, m, false, at)?.0),
        }
    }

    /// Where a single load or store goes: a base register, an offset from it, and the base's
    /// new value when the access writes it back.
    pub(crate) fn a32_address(
        &mut self,
        ops: &[Operand],
        at: usize,
    ) -> Result<(Reg, i32, Option<Value>)> {
        let Some(Operand::Mem { base, offset, pre }) = ops.get(at) else {
            return Err(self.error_at(at, "expected a memory operand like `[r0, #4]`"));
        };
        let base_reg = match slot(*base) {
            Some(r) => r,
            None => {
                let word = matches!(offset, Offset::Imm(_));
                self.value_reg(Value::Imm(pc_value(self.pc, self.thumb, word)))
            }
        };
        let post_shift = match ops.get(at + 2) {
            Some(Operand::Modifier(m)) => Some(*m),
            _ => None,
        };
        let post = match ops.get(at + 1) {
            None => None,
            Some(Operand::Imm(n)) => Some((Value::Imm(*n as u32), false)),
            Some(Operand::Reg(g)) => Some((self.index(*g, post_shift, at + 2)?, false)),
            Some(Operand::Neg(g)) => Some((self.index(*g, post_shift, at + 2)?, true)),
            Some(_) => return Err(self.error_at(at + 1, "expected a post-index offset")),
        };
        let max = at + 1 + usize::from(post.is_some()) + usize::from(post_shift.is_some());
        self.count(ops, &[max])?;
        let step = |this: &mut Self, by: Value, minus: bool| {
            let op = if minus { BinOp::Sub } else { BinOp::Add };
            this.bin(op, Value::Reg(base_reg), by)
        };
        if let Some((by, minus)) = post {
            if *pre || *offset != Offset::Imm(0) {
                return Err(self.error_at(at + 1, "unexpected post-index"));
            }
            let new = step(self, by, minus);
            self.access = Some(Access {
                base: Some(base_reg),
                index: None,
                offset: 0,
            });
            return Ok((base_reg, 0, Some(new)));
        }
        match offset {
            Offset::Imm(n) => {
                let disp =
                    i32::try_from(*n).map_err(|_| self.error_at(at, "offset out of range"))?;
                self.access = Some(Access {
                    base: Some(base_reg),
                    index: None,
                    offset: disp.into(),
                });
                let new = pre.then(|| step(self, Value::Imm(disp as u32), false));
                Ok((base_reg, disp, new))
            }
            Offset::Reg(g, m) | Offset::Sub(g, m) => {
                let idx = self.index(*g, *m, at)?;
                let minus = matches!(offset, Offset::Sub(..));
                let addr = step(self, idx, minus);
                let scale = match m {
                    None => Some(1u8),
                    Some(Modifier::Shift(Shift::Lsl, k)) if *k < 8 => Some(1u8 << k),
                    _ => None,
                };
                self.access = Some(Access {
                    base: Some(base_reg),
                    index: match (minus, scale, self.read(*g)[0]) {
                        (false, Some(s), Value::Reg(r)) => Some((r, s)),
                        _ => None,
                    },
                    offset: 0,
                });
                let addr_reg = self.value_reg(addr);
                Ok((addr_reg, 0, pre.then_some(addr)))
            }
            Offset::Reloc(..) | Offset::Aligned(_) | Offset::Vectors(_) | Offset::Lanes(..) => {
                Err(self.error_at(at, "unexpected memory operand"))
            }
        }
    }

    fn transfer(&mut self, d: &Decoded, ops: &[Operand]) -> Result<Option<Terminator>> {
        let load = d.base.starts_with("ld");
        let (size, signed) = match d.base {
            "ldrb" | "strb" => (1, false),
            "ldrh" | "strh" => (2, false),
            "ldrsb" => (1, true),
            "ldrsh" => (2, true),
            _ => (4, false),
        };
        let rt = self.reg(ops, 0)?;
        let (rt2, at) = if d.base.ends_with('d') {
            match ops.get(1) {
                Some(Operand::Reg(g)) => (Some(*g), 2),
                _ => (Some(Gpr { n: rt.n + 1, ..rt }), 1),
            }
        } else {
            (None, 1)
        };
        if load && rt2.is_none() {
            match ops.get(1) {
                Some(Operand::Literal(value)) => {
                    self.count(ops, &[2])?;
                    if let Some(at) = self.pool {
                        let base = self.value_reg(Value::Imm(at));
                        let v = self.load_words(base, 0, 4, false, false)[0];
                        return Ok(self.result(rt, v));
                    }
                    let v = match value.as_ref() {
                        Operand::Imm(v) => *v as u32,
                        Operand::Sym(name, offset) => self.symbol(1, name, *offset)?,
                        _ => return Err(self.error_at(1, "expected `=` and a number or symbol")),
                    };
                    return Ok(self.result(rt, Value::Imm(v)));
                }
                Some(Operand::Sym(name, offset)) => {
                    self.count(ops, &[2])?;
                    let addr = self.symbol(1, name, *offset)?;
                    let base = self.value_reg(Value::Imm(addr));
                    let v = self.load_words(base, 0, size, signed, false)[0];
                    return Ok(self.result(rt, v));
                }
                _ => {}
            }
        }
        if let (true, Some(rt2), Some(Operand::Sym(name, offset))) = (load, rt2, ops.get(at)) {
            self.count(ops, &[at + 1])?;
            let base = Value::Imm(self.symbol(at, name, *offset)?);
            let base = self.value_reg(base);
            let words = self.load_words(base, 0, 8, false, true);
            self.write(rt, &words[..1]);
            self.write(rt2, &words[1..]);
            return Ok(None);
        }
        let (base, offset, writeback) = self.a32_address(ops, at)?;
        let Some(Operand::Mem { base: base_gpr, .. }) = ops.get(at) else {
            unreachable!()
        };
        if load {
            let first = self.load_words(base, offset, size, signed, false)[0];
            let second =
                rt2.map(|_| self.load_words(base, offset.wrapping_add(4), 4, false, false)[0]);
            if let Some(new) = writeback {
                self.write(*base_gpr, &[new]);
            }
            if let (Some(rt2), Some(v)) = (rt2, second) {
                self.write(rt2, &[v]);
            }
            // A table of Thumb addresses holds odd ones; a return address on the stack is even.
            let first = if rt.n == PC
                && self.program.interworks
                && !self.program.rewrites
                && base_gpr.n != SP
            {
                self.bin(BinOp::And, first, Value::Imm(!1))
            } else {
                first
            };
            return Ok(self.result(rt, first));
        }
        let src = self.read(rt)[0];
        self.push(Op::Store {
            src,
            base,
            offset,
            size,
        });
        if let Some(rt2) = rt2 {
            let src = self.read(rt2)[0];
            self.push(Op::Store {
                src,
                base,
                offset: offset.wrapping_add(4),
                size: 4,
            });
        }
        if let Some(new) = writeback {
            self.write(*base_gpr, &[new]);
        }
        Ok(None)
    }

    // `ldm`, `stm`, `push` and `pop`: registers in number order at consecutive words.
    fn multiple(&mut self, d: &Decoded, ops: &[Operand]) -> Result<Option<Terminator>> {
        let (base, writeback, list) = match d.base {
            "push" | "pop" => {
                self.count(ops, &[1])?;
                (STACK, true, 0)
            }
            _ => {
                self.count(ops, &[2])?;
                match ops.first() {
                    Some(Operand::Writeback(g)) => (*g, true, 1),
                    Some(Operand::Reg(g)) => (*g, false, 1),
                    _ => return Err(self.error_at(0, "expected a base register")),
                }
            }
        };
        let regs = match ops.get(list) {
            Some(Operand::Regs(regs)) => regs.clone(),
            _ => return Err(self.error_at(list, "expected a register list such as `{r4, lr}`")),
        };
        let load = d.base.starts_with("ld") || d.base == "pop";
        let mode = match d.base {
            "push" | "ldmdb" | "ldmea" | "stmdb" | "stmfd" => "db",
            "ldmib" | "ldmed" | "stmib" | "stmfa" => "ib",
            "ldmda" | "ldmfa" | "stmda" | "stmed" => "da",
            _ => "ia",
        };
        let bytes = 4 * regs.len() as i32;
        let start = match mode {
            "ia" => 0,
            "ib" => 4,
            "da" => 4 - bytes,
            _ => -bytes,
        };
        let delta = if matches!(mode, "ia" | "ib") {
            bytes
        } else {
            -bytes
        };
        let base_reg =
            slot(base).ok_or_else(|| self.error_at(0, "`pc` cannot be the base register"))?;
        let new =
            writeback.then(|| self.bin(BinOp::Add, Value::Reg(base_reg), Value::Imm(delta as u32)));
        if !load {
            for (k, &g) in regs.iter().enumerate() {
                let src = self.read(g)[0];
                self.push(Op::Store {
                    src,
                    base: base_reg,
                    offset: start + 4 * k as i32,
                    size: 4,
                });
            }
            if let Some(new) = new {
                self.write(base, &[new]);
            }
            return Ok(None);
        }
        let values: Vec<Value> = (0..regs.len())
            .map(|k| self.load_words(base_reg, start + 4 * k as i32, 4, false, false)[0])
            .collect();
        if let Some(new) = new
            && !regs.contains(&base)
        {
            self.write(base, &[new]);
        }
        let mut jump = None;
        for (&g, &v) in regs.iter().zip(&values) {
            if g.n == PC {
                jump = Some(v);
            } else {
                self.write(g, &[v]);
            }
        }
        Ok(jump.and_then(|v| self.result(Gpr { n: PC, wide: false }, v)))
    }
}

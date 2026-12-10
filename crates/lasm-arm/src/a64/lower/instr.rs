use lasm_ir::{Access, BinOp, Cond as IrCond, Diagnostic, Op, Reg, Terminator, Value, WideOp};

use super::extension::plain;
use super::flags::{CARRY, Kind};
use super::ops::{Lowerer, Words, ZERO, slot};
use super::{END_OF_TEXT, X8, X30, xlo};
use crate::a64::parser::{Gpr, Modifier, Offset, Operand, Reloc, Shift, ZR};
use crate::common::cond::Cond;

type Result<T> = std::result::Result<T, Diagnostic>;

/// The base register an access updates afterwards, and by how much.
pub(crate) type Writeback = Option<(Gpr, i64)>;

const NOTHING: &[&str] = &[
    "nop", "hint", "bti", "yield", "dmb", "dsb", "isb", "prfm", "prfum", "clrex", "sevl", "sev",
    "csdb", "ssbb", "sb", "dgh", "wfe", "wfi",
];

fn mask(width: u32) -> i64 {
    if width >= 64 {
        -1
    } else {
        ((1u64 << width) - 1) as i64
    }
}

impl Lowerer<'_> {
    pub(crate) fn instr(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<Option<Terminator>> {
        if self.signature(mnemonic, ops)? || self.tagging(mnemonic, ops)? {
            return Ok(None);
        }
        if self.sve(mnemonic, ops)? {
            return Ok(None);
        }
        let mnemonic = plain(mnemonic);
        if ops
            .iter()
            .any(|o| matches!(o, Operand::Vector(_) | Operand::List(_)))
        {
            self.vector(mnemonic, ops)?;
            return Ok(None);
        }
        if let Some(name) = mnemonic.strip_prefix("b.") {
            let c = Cond::named(name)
                .ok_or_else(|| self.error(format!("unknown condition `{name}`")))?;
            return self.branch_if(c, ops).map(Some);
        }
        if NOTHING.contains(&mnemonic) {
            return Ok(None);
        }
        if let Some(copy) = super::copy::parse(mnemonic) {
            return self.copy(copy, ops);
        }
        if self.atomic(mnemonic, ops)? || self.general_extension(mnemonic, ops)? {
            return Ok(None);
        }
        match mnemonic {
            END_OF_TEXT => return Ok(Some(Terminator::EndOfText)),
            "mov" => self.mov_instr(ops)?,
            "movz" | "movn" | "movk" => self.move_wide(mnemonic, ops)?,
            "mvn" => {
                self.count(ops, &[2, 3])?;
                let d = self.reg(ops, 0)?;
                let value = self.op2(ops, 1, d.wide)?;
                let result = self.not(&value);
                self.write(d, &result);
            }
            "add" | "adds" | "sub" | "subs" | "cmp" | "cmn" | "neg" | "negs" => {
                self.arith(mnemonic, ops)?
            }
            "adc" | "adcs" | "sbc" | "sbcs" | "ngc" | "ngcs" => self.carried(mnemonic, ops)?,
            "and" | "ands" | "orr" | "eor" | "bic" | "bics" | "orn" | "eon" | "tst" => {
                self.logical(mnemonic, ops)?
            }
            "lsl" | "lsr" | "asr" | "ror" | "lslv" | "lsrv" | "asrv" | "rorv" => {
                self.shift(mnemonic, ops)?
            }
            "mul" | "madd" | "msub" | "mneg" | "smull" | "umull" | "smaddl" | "umaddl"
            | "smsubl" | "umsubl" | "smnegl" | "umnegl" | "smulh" | "umulh" => {
                self.multiply(mnemonic, ops)?
            }
            "udiv" | "sdiv" => self.divide(mnemonic == "sdiv", ops)?,
            "sxtb" | "sxth" | "sxtw" | "uxtb" | "uxth" => {
                self.extension_of(mnemonic, ops)?;
            }
            "ubfx" | "sbfx" | "ubfiz" | "sbfiz" | "bfi" | "bfxil" | "bfc" => {
                self.bitfield(mnemonic, ops)?
            }
            "extr" => {
                self.extract_pair(ops)?;
            }
            "mrs" | "msr" => self.system_register(mnemonic == "mrs", ops)?,
            "clz" | "cls" | "rev" | "rev16" | "rev32" | "rev64" | "rbit" => {
                self.bits(mnemonic, ops)?
            }
            "csel" | "csinc" | "csinv" | "csneg" | "cset" | "csetm" | "cinc" | "cinv" | "cneg" => {
                self.cond_select(mnemonic, ops)?
            }
            "ccmp" | "ccmn" => self.cond_compare(mnemonic == "ccmn", ops)?,
            // Memory is always coherent, so there is nothing to clean.
            "dc" | "ic" => {}
            "adr" | "adrp" => {
                self.address_of(mnemonic, ops)?;
            }
            "ldr" | "ldrb" | "ldrh" | "ldrsb" | "ldrsh" | "ldrsw" | "ldur" | "ldurb" | "ldurh"
            | "ldursb" | "ldursh" | "ldursw" | "ldp" | "ldpsw" | "ldnp" | "ldar" | "ldarb"
            | "ldarh" | "ldxr" | "ldxrb" | "ldxrh" | "ldaxr" | "ldaxrb" | "ldaxrh" | "ldapr"
            | "ldxp" | "ldaxp" => self.load(mnemonic, ops)?,
            "str" | "strb" | "strh" | "stur" | "sturb" | "sturh" | "stp" | "stnp" | "stlr"
            | "stlrb" | "stlrh" => self.store(mnemonic, ops, 0)?,
            "stxr" | "stxrb" | "stxrh" | "stlxr" | "stlxrb" | "stlxrh" | "stxp" | "stlxp" => {
                // One thread: an exclusive store always succeeds.
                let status = self.reg(ops, 0)?;
                self.store(mnemonic, ops, 1)?;
                self.write(status, &[ZERO]);
            }
            "b" => {
                self.count(ops, &[1])?;
                return Ok(Some(Terminator::Jump(self.target(ops, 0)?)));
            }
            "bl" => {
                self.count(ops, &[1])?;
                let target = self.target(ops, 0)?;
                self.mov(xlo(30), Value::Imm(self.pc + 4));
                self.mov(Reg(X30 + 1), ZERO);
                return Ok(Some(Terminator::Jump(target)));
            }
            "br" | "blr" | "ret" => return self.jump_to_register(mnemonic, ops).map(Some),
            "cbz" | "cbnz" => {
                self.count(ops, &[2])?;
                let value = self.read(self.reg(ops, 0)?);
                let (_, x, y) = self.is_zero(&value);
                let cond = if mnemonic == "cbz" {
                    IrCond::Eq
                } else {
                    IrCond::Ne
                };
                return self.branch((cond, x, y), ops, 1).map(Some);
            }
            "tbz" | "tbnz" => return self.test_and_branch(mnemonic, ops).map(Some),
            "svc" => {
                self.system_call()?;
            }
            "brk" | "udf" | "hlt" => {
                let code = match ops.first() {
                    Some(Operand::Imm(n)) => format!(" #{n:#x}"),
                    _ => String::new(),
                };
                self.push(Op::Trap(format!("`{mnemonic}{code}` reached")));
            }
            _ => return Err(self.error(format!("`{mnemonic}` is not supported yet"))),
        }
        Ok(None)
    }

    fn extension_of(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let (d, n) = (self.reg(ops, 0)?, self.reg(ops, 1)?);
        let (bytes, signed) = match mnemonic {
            "sxtb" => (1, true),
            "sxth" => (2, true),
            "sxtw" => (4, true),
            "uxtb" => (1, false),
            _ => (2, false),
        };
        let value = self.read(n);
        let result = self.extend(&value, bytes, signed, if d.wide { 2 } else { 1 });
        self.write(d, &result);
        Ok(())
    }

    fn extract_pair(&mut self, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[4])?;
        let d = self.reg(ops, 0)?;
        let (n, m) = (self.reg(ops, 1)?, self.reg(ops, 2)?);
        let width = if d.wide { 64 } else { 32 };
        let lsb = self.int(ops, 3, 0, width - 1)? as u32;
        let (n, m) = (self.read(n), self.read(m));
        let result = if lsb == 0 {
            m
        } else {
            let low = self.shift_const(Shift::Lsr, &m, lsb);
            let high = self.shift_const(Shift::Lsl, &n, width as u32 - lsb);
            self.logic(BinOp::Or, &low, &high)
        };
        self.write(d, &result);
        Ok(())
    }

    fn address_of(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let d = self.reg(ops, 0)?;
        let addr = match &ops[1] {
            Operand::Sym(name, offset) | Operand::Reloc(Reloc::Got, name, offset) => {
                self.symbol(1, name, *offset)?
            }
            _ => return Err(self.error_at(1, "expected a label")),
        };
        let addr = if mnemonic == "adrp" {
            addr & !0xFFF
        } else {
            addr
        };
        let value = self.imm(addr as i64, true);
        self.write(d, &value);
        Ok(())
    }

    fn jump_to_register(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<Terminator> {
        let base = match ops {
            [] if mnemonic == "ret" => xlo(30),
            // `braa` names what the signature was made with too.
            [_] | [_, Operand::Reg(_)] => slot(self.reg(ops, 0)?)
                .ok_or_else(|| self.error_at(0, "cannot jump through the zero register"))?,
            _ => return Err(self.error(format!("`{mnemonic}` takes 1 operand"))),
        };
        let link = if mnemonic == "blr" {
            self.mov(Reg(X30 + 1), ZERO);
            Some((xlo(30), self.pc + 4))
        } else {
            None
        };
        Ok(Terminator::JumpIndirect {
            base,
            offset: 0,
            link,
        })
    }

    fn test_and_branch(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<Terminator> {
        self.count(ops, &[3])?;
        let r = self.reg(ops, 0)?;
        let bit = self.int(ops, 1, 0, if r.wide { 63 } else { 31 })? as u32;
        let value = self.read(r);
        let word = value[(bit / 32) as usize];
        let set = self.bin(BinOp::And, word, Value::Imm(1 << (bit % 32)));
        let cond = if mnemonic == "tbz" {
            IrCond::Eq
        } else {
            IrCond::Ne
        };
        self.branch((cond, set, ZERO), ops, 2)
    }

    fn system_call(&mut self) -> Result<()> {
        self.leave_streaming();
        let mut reads: Vec<Reg> = (0..6).map(xlo).collect();
        reads.extend([Reg(xlo(1).0 + 1), Reg(X8), Reg(X8 + 1)]);
        let mut writes = vec![xlo(0), Reg(xlo(0).0 + 1)];
        if self.program.interprets {
            // A new length turns `za` off.
            writes.push(Reg(super::sve::SVCR));
        }
        self.push(Op::Syscall { reads, writes });
        Ok(())
    }

    // Operands.

    pub(crate) fn count(&self, ops: &[Operand], counts: &[usize]) -> Result<()> {
        if counts.contains(&ops.len()) {
            return Ok(());
        }
        let expected = (counts.iter().map(|c| c.to_string()))
            .collect::<Vec<_>>()
            .join(" or ");
        Err(self.error(format!(
            "`{}` takes {expected} operands, got {}",
            self.mnemonic(),
            ops.len()
        )))
    }

    pub(crate) fn reg(&self, ops: &[Operand], i: usize) -> Result<Gpr> {
        match ops.get(i) {
            Some(Operand::Reg(g)) => Ok(*g),
            _ => Err(self.error_at(i, "expected a register")),
        }
    }

    pub(crate) fn int(&self, ops: &[Operand], i: usize, min: i64, max: i64) -> Result<i64> {
        match ops.get(i) {
            Some(Operand::Imm(v)) if (min..=max).contains(v) => Ok(*v),
            Some(Operand::Imm(v)) => {
                Err(self.error_at(i, format!("immediate {v} is outside {min}..={max}")))
            }
            _ => Err(self.error_at(i, "expected an immediate")),
        }
    }

    pub(crate) fn cond(&self, ops: &[Operand], i: usize) -> Result<Cond> {
        match ops.get(i) {
            Some(Operand::Sym(name, 0)) => Cond::named(&name.to_ascii_lowercase())
                .ok_or_else(|| self.error_at(i, format!("unknown condition `{name}`"))),
            _ => Err(self.error_at(i, "expected a condition such as `eq`")),
        }
    }

    pub(crate) fn target(&self, ops: &[Operand], i: usize) -> Result<u32> {
        match ops.get(i) {
            Some(Operand::Sym(name, offset)) => self.symbol(i, name, *offset),
            _ => Err(self.error_at(i, "expected a label")),
        }
    }

    /// A register's words at the width of the operation.
    pub(crate) fn read_as(&self, g: Gpr, wide: bool) -> Words {
        let mut words = self.read(g);
        words.resize(if wide { 2 } else { 1 }, ZERO);
        words
    }

    /// The flexible second operand: a register with an optional shift or extend, or an
    /// immediate with an optional `lsl #12`.
    fn op2(&mut self, ops: &[Operand], i: usize, wide: bool) -> Result<Words> {
        let words = if wide { 2 } else { 1 };
        let modifier = match ops.get(i + 1) {
            Some(Operand::Modifier(m)) => Some(*m),
            None => None,
            Some(_) => return Err(self.error_at(i + 1, "expected a shift or extend")),
        };
        match (&ops.get(i), modifier) {
            (Some(Operand::Reg(g)), None) => Ok(self.read_as(*g, wide)),
            (Some(Operand::Reg(g)), Some(Modifier::Shift(kind, amount))) => {
                let value = self.read_as(*g, wide);
                Ok(self.shift_const(kind, &value, amount as u32))
            }
            (Some(Operand::Reg(g)), Some(Modifier::Extend(ext, amount))) => {
                let value = self.read(*g);
                let value = self.extend_by(&value, ext, words);
                Ok(self.shift_const(Shift::Lsl, &value, amount as u32))
            }
            (Some(Operand::Imm(v)), None) => Ok(self.imm(*v, wide)),
            (Some(Operand::Imm(v)), Some(Modifier::Shift(Shift::Lsl, amount))) => {
                Ok(self.imm(v.wrapping_shl(amount as u32), wide))
            }
            (Some(Operand::Reloc(Reloc::Lo12, name, offset)), None) => {
                let addr = self.symbol(i, name, *offset)?;
                Ok(self.imm((addr & 0xFFF) as i64, wide))
            }
            (
                Some(Operand::Reloc(Reloc::Hi12, name, offset)),
                None | Some(Modifier::Shift(Shift::Lsl, 12)),
            ) => {
                let addr = self.symbol(i, name, *offset)?;
                Ok(self.imm((addr & 0xFF_F000) as i64, wide))
            }
            (Some(_), _) => Err(self.error_at(i, "expected a register or an immediate")),
            (None, _) => Err(self.error(format!("`{}` is missing an operand", self.mnemonic()))),
        }
    }

    // Moves.

    fn mov_instr(&mut self, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let d = self.reg(ops, 0)?;
        let value = match &ops[1] {
            Operand::Reg(n) => self.read_as(*n, d.wide),
            Operand::Imm(v) => self.imm(*v, d.wide),
            _ => return Err(self.error_at(1, "expected a register or an immediate")),
        };
        self.write(d, &value);
        Ok(())
    }

    fn move_wide(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2, 3])?;
        let d = self.reg(ops, 0)?;
        let imm = self.int(ops, 1, 0, 0xFFFF)?;
        let shift = match ops.get(2) {
            None => 0,
            Some(Operand::Modifier(Modifier::Shift(Shift::Lsl, s)))
                if s % 16 == 0 && (*s < 32 || d.wide) =>
            {
                *s as u32
            }
            Some(_) => return Err(self.error_at(2, "expected `lsl #0`, `#16`, `#32` or `#48`")),
        };
        let value = imm << shift;
        let words = match mnemonic {
            "movz" => self.imm(value, d.wide),
            "movn" => self.imm(!value, d.wide),
            _ => {
                let mut words = self.read(d);
                let w = (shift / 32) as usize;
                let part = shift % 32;
                let kept = self.bin(BinOp::And, words[w], Value::Imm(!(0xFFFF << part)));
                words[w] = self.bin(BinOp::Or, kept, Value::Imm((imm as u32) << part));
                words
            }
        };
        self.write(d, &words);
        Ok(())
    }

    // Arithmetic and logic.

    fn arith(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        let (dst, a_at) = match mnemonic {
            "cmp" | "cmn" => {
                let first = self.reg(ops, 0)?;
                (Gpr { n: ZR, ..first }, 0)
            }
            "neg" | "negs" => (self.reg(ops, 0)?, usize::MAX),
            _ => (self.reg(ops, 0)?, 1),
        };
        let wide = dst.wide;
        let (a, b) = if a_at == usize::MAX {
            (
                vec![ZERO; if wide { 2 } else { 1 }],
                self.op2(ops, 1, wide)?,
            )
        } else {
            let a = self.read_as(self.reg(ops, a_at)?, wide);
            (a, self.op2(ops, a_at + 1, wide)?)
        };
        let add = matches!(mnemonic, "add" | "adds" | "cmn");
        let r = if add {
            self.add(&a, &b)
        } else {
            self.sub(&a, &b)
        };
        if matches!(mnemonic, "adds" | "subs" | "cmp" | "cmn" | "negs") {
            let kind = if add { Kind::Add } else { Kind::Sub };
            self.produce(kind, dst, &a, &b, &r);
        } else {
            self.write(dst, &r);
        }
        Ok(())
    }

    fn carried(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        let alone = mnemonic.starts_with("ngc");
        self.count(ops, &[if alone { 2 } else { 3 }])?;
        let dst = self.reg(ops, 0)?;
        let a = if alone {
            vec![ZERO; if dst.wide { 2 } else { 1 }]
        } else {
            self.read_as(self.reg(ops, 1)?, dst.wide)
        };
        let mut b = self.read_as(self.reg(ops, ops.len() - 1)?, dst.wide);
        if !mnemonic.starts_with("adc") {
            b = self.not(&b);
        }
        let (mut r, mut carry, mut over) = (Vec::new(), CARRY, ZERO);
        for (&x, &y) in a.iter().zip(&b) {
            let (word, c, v) = self.add_carry(x, y, carry);
            r.push(word);
            (carry, over) = (c, v);
        }
        if mnemonic.ends_with('s') {
            let n = self.set(IrCond::Lt, r[r.len() - 1], ZERO);
            let zero = self.is_zero(&r);
            let z = self.set(zero.0, zero.1, zero.2);
            self.write(dst, &r);
            self.set_nzcv([n, z, carry, over]);
        } else {
            self.write(dst, &r);
        }
        Ok(())
    }

    fn logical(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        let (dst, a_at) = if mnemonic == "tst" {
            let first = self.reg(ops, 0)?;
            (Gpr { n: ZR, ..first }, 0)
        } else {
            (self.reg(ops, 0)?, 1)
        };
        let a = self.read_as(self.reg(ops, a_at)?, dst.wide);
        let mut b = self.op2(ops, a_at + 1, dst.wide)?;
        if matches!(mnemonic, "bic" | "bics" | "orn" | "eon") {
            b = self.not(&b);
        }
        let op = match mnemonic {
            "orr" | "orn" => BinOp::Or,
            "eor" | "eon" => BinOp::Xor,
            _ => BinOp::And,
        };
        let r = self.logic(op, &a, &b);
        if matches!(mnemonic, "ands" | "bics" | "tst") {
            self.produce(Kind::Logic, dst, &a, &b, &r);
        } else {
            self.write(dst, &r);
        }
        Ok(())
    }

    fn shift(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let d = self.reg(ops, 0)?;
        let value = self.read_as(self.reg(ops, 1)?, d.wide);
        let kind = match &mnemonic[..3] {
            "lsl" => Shift::Lsl,
            "lsr" => Shift::Lsr,
            "asr" => Shift::Asr,
            _ => Shift::Ror,
        };
        let result = match &ops[2] {
            Operand::Imm(_) => {
                let amount = self.int(ops, 2, 0, if d.wide { 63 } else { 31 })?;
                self.shift_const(kind, &value, amount as u32)
            }
            Operand::Reg(g) => {
                let amount = self.read(*g)[0];
                self.shift_var(kind, &value, amount)
            }
            _ => return Err(self.error_at(2, "expected a register or an immediate")),
        };
        self.write(d, &result);
        Ok(())
    }

    fn multiply(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        let d = self.reg(ops, 0)?;
        let (n, m) = (self.reg(ops, 1)?, self.reg(ops, 2)?);
        let long = mnemonic.starts_with('s') || mnemonic.starts_with('u');
        let product = if matches!(mnemonic, "smulh" | "umulh") {
            self.count(ops, &[3])?;
            let (a, b) = (self.read_as(n, true), self.read_as(m, true));
            self.mul_high(&a, &b, mnemonic == "smulh")
        } else if long {
            // 32 x 32 to 64 bits.
            let (a, b) = (self.read(n)[0], self.read(m)[0]);
            let high = if mnemonic.starts_with('s') {
                BinOp::Mulh
            } else {
                BinOp::Mulhu
            };
            let lo = self.bin(BinOp::Mul, a, b);
            vec![lo, self.bin(high, a, b)]
        } else {
            let (a, b) = (self.read_as(n, d.wide), self.read_as(m, d.wide));
            self.mul(&a, &b)
        };
        let result = match mnemonic {
            "madd" | "smaddl" | "umaddl" | "msub" | "smsubl" | "umsubl" => {
                self.count(ops, &[4])?;
                let acc = self.read_as(self.reg(ops, 3)?, d.wide);
                if mnemonic.contains("add") {
                    self.add(&acc, &product)
                } else {
                    self.sub(&acc, &product)
                }
            }
            "mneg" | "smnegl" | "umnegl" => {
                self.count(ops, &[3])?;
                self.neg(&product)
            }
            _ => {
                self.count(ops, &[3])?;
                product
            }
        };
        self.write(d, &result);
        Ok(())
    }

    // A64 division never traps: a zero divisor gives 0 and MIN / -1 gives MIN.
    fn divide(&mut self, signed: bool, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let d = self.reg(ops, 0)?;
        let a = self.read_as(self.reg(ops, 1)?, d.wide);
        let b = self.read_as(self.reg(ops, 2)?, d.wide);
        let result = self.quotient(&a, &b, signed);
        self.write(d, &result);
        Ok(())
    }

    /// `a / b`, and 0 for a division by zero.
    pub(crate) fn quotient(&mut self, a: &[Value], b: &[Value], signed: bool) -> Words {
        let zero = self.is_zero(b);
        if a.len() == 1 {
            let op = if signed { BinOp::Div } else { BinOp::Divu };
            let q = self.bin(op, a[0], b[0]);
            return vec![self.select(zero, ZERO, q)];
        }
        let zero = {
            let flag = self.set(zero.0, zero.1, zero.2);
            (IrCond::Ne, flag, ZERO)
        };
        // Run the divide on a safe divisor and pick the right answer afterwards.
        let minus_one = if signed {
            let both = self.bin(BinOp::And, b[0], b[1]);
            let flag = self.set(IrCond::Eq, both, Value::Imm(u32::MAX));
            Some((IrCond::Ne, flag, ZERO))
        } else {
            None
        };
        let unsafe_divisor = match minus_one {
            Some(m) => {
                let flag = self.bin(BinOp::Or, zero.1, m.1);
                (IrCond::Ne, flag, ZERO)
            }
            None => zero,
        };
        let safe = [
            self.select(unsafe_divisor, Value::Imm(1), b[0]),
            self.select(unsafe_divisor, ZERO, b[1]),
        ];
        let (op, top) = if signed {
            (WideOp::DivS, self.bin(BinOp::Sra, a[1], Value::Imm(31)))
        } else {
            (WideOp::DivU, ZERO)
        };
        let q = self.wide(
            op,
            vec![a[0], a[1], top, top, safe[0], safe[1], Value::Imm(64)],
            4,
        );
        let mut result = vec![q[0], q[1]];
        if let Some(m) = minus_one {
            let negated = self.neg(a);
            result = (0..2)
                .map(|w| self.select(m, negated[w], result[w]))
                .collect();
        }
        (0..2).map(|w| self.select(zero, ZERO, result[w])).collect()
    }

    pub(crate) fn bitfield(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        let fill = mnemonic == "bfc";
        self.count(ops, if fill { &[3] } else { &[4] })?;
        let d = self.reg(ops, 0)?;
        let width_bits: i64 = if d.wide { 64 } else { 32 };
        let at = if fill { 1 } else { 2 };
        let lsb = self.int(ops, at, 0, width_bits - 1)?;
        let width = self.int(ops, at + 1, 1, width_bits - lsb)?;
        let (lsb, width, total) = (lsb as u32, width as u32, width_bits as u32);
        let field_mask = self.imm(mask(width), d.wide);
        let source = if fill {
            vec![ZERO; field_mask.len()]
        } else {
            self.read_as(self.reg(ops, 1)?, d.wide)
        };
        let result = match mnemonic {
            "ubfx" => {
                let down = self.shift_const(Shift::Lsr, &source, lsb);
                self.logic(BinOp::And, &down, &field_mask)
            }
            "sbfx" => {
                let up = self.shift_const(Shift::Lsl, &source, total - lsb - width);
                self.shift_const(Shift::Asr, &up, total - width)
            }
            "ubfiz" => {
                let field = self.logic(BinOp::And, &source, &field_mask);
                self.shift_const(Shift::Lsl, &field, lsb)
            }
            "sbfiz" => {
                let up = self.shift_const(Shift::Lsl, &source, total - width);
                let field = self.shift_const(Shift::Asr, &up, total - width);
                self.shift_const(Shift::Lsl, &field, lsb)
            }
            _ => {
                // bfi, bfxil and bfc keep the destination's other bits.
                let (field, placed) = if mnemonic == "bfxil" {
                    let down = self.shift_const(Shift::Lsr, &source, lsb);
                    (self.logic(BinOp::And, &down, &field_mask), 0)
                } else {
                    (self.logic(BinOp::And, &source, &field_mask), lsb)
                };
                let field = self.shift_const(Shift::Lsl, &field, placed);
                let hole = self.imm(!(mask(width) << placed), d.wide);
                let old = self.read_as(d, d.wide);
                let kept = self.logic(BinOp::And, &old, &hole);
                self.logic(BinOp::Or, &kept, &field)
            }
        };
        self.write(d, &result);
        Ok(())
    }

    pub(crate) fn bits(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let d = self.reg(ops, 0)?;
        let mut value = self.read_as(self.reg(ops, 1)?, d.wide);
        if mnemonic == "cls" {
            // The leading bits like the sign are leading zeros of the value xor itself moved by one.
            let moved = self.shift_const(Shift::Asr, &value, 1);
            value = self.logic(BinOp::Xor, &value, &moved);
        }
        let result = match mnemonic {
            "cls" if d.wide => {
                let high = self.bin(BinOp::Clz, value[1], ZERO);
                let low = self.bin(BinOp::Clz, value[0], ZERO);
                let low = self.bin(BinOp::Add, low, Value::Imm(32));
                let zeros = self.select((IrCond::Eq, value[1], ZERO), low, high);
                vec![self.bin(BinOp::Sub, zeros, Value::Imm(1)), ZERO]
            }
            "cls" => {
                let zeros = self.bin(BinOp::Clz, value[0], ZERO);
                vec![self.bin(BinOp::Sub, zeros, Value::Imm(1))]
            }
            "clz" if !d.wide => vec![self.bin(BinOp::Clz, value[0], ZERO)],
            "clz" => {
                let high = self.bin(BinOp::Clz, value[1], ZERO);
                let low = self.bin(BinOp::Clz, value[0], ZERO);
                let low = self.bin(BinOp::Add, low, Value::Imm(32));
                vec![self.select((IrCond::Eq, value[1], ZERO), low, high), ZERO]
            }
            "rev" | "rev64" => {
                let swapped: Words = (value.iter().rev())
                    .map(|&w| self.bin(BinOp::Bswap, w, ZERO))
                    .collect();
                swapped
            }
            "rev32" => {
                if !d.wide {
                    return Err(self.error_at(0, "`rev32` takes an x register"));
                }
                (value.iter())
                    .map(|&w| self.bin(BinOp::Bswap, w, ZERO))
                    .collect()
            }
            "rev16" => (value.iter())
                .map(|&w| {
                    let down = self.bin(BinOp::Srl, w, Value::Imm(8));
                    let down = self.bin(BinOp::And, down, Value::Imm(0x00FF_00FF));
                    let up = self.bin(BinOp::Sll, w, Value::Imm(8));
                    let up = self.bin(BinOp::And, up, Value::Imm(0xFF00_FF00));
                    self.bin(BinOp::Or, down, up)
                })
                .collect(),
            _ => {
                // rbit: reverse the bits of each word, then the words.
                let reversed: Words = (value.iter())
                    .map(|&w| {
                        let x = self.reverse_in_bytes(w);
                        self.bin(BinOp::Bswap, x, ZERO)
                    })
                    .collect();
                reversed.into_iter().rev().collect()
            }
        };
        self.write(d, &result);
        Ok(())
    }

    /// Reverses the bits of each byte of a word.
    pub(crate) fn reverse_in_bytes(&mut self, w: Value) -> Value {
        let mut x = w;
        for (shift, m) in [(1, 0x5555_5555), (2, 0x3333_3333), (4, 0x0F0F_0F0F)] {
            let down = self.bin(BinOp::Srl, x, Value::Imm(shift));
            let down = self.bin(BinOp::And, down, Value::Imm(m));
            let keep = self.bin(BinOp::And, x, Value::Imm(m));
            let up = self.bin(BinOp::Sll, keep, Value::Imm(shift));
            x = self.bin(BinOp::Or, down, up);
        }
        x
    }

    fn cond_select(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        let d = self.reg(ops, 0)?;
        let words = if d.wide { 2 } else { 1 };
        let one = self.imm(1, d.wide);
        let (c, then, otherwise) = match mnemonic {
            "cset" | "csetm" => {
                self.count(ops, &[2])?;
                let c = self.cond(ops, 1)?;
                let value = if mnemonic == "cset" { 1 } else { -1 };
                (c, self.imm(value, d.wide), vec![ZERO; words])
            }
            "cinc" | "cinv" | "cneg" => {
                self.count(ops, &[3])?;
                let n = self.read_as(self.reg(ops, 1)?, d.wide);
                let c = self.cond(ops, 2)?;
                let changed = match mnemonic {
                    "cinc" => self.add(&n, &one),
                    "cinv" => self.not(&n),
                    _ => self.neg(&n),
                };
                (c, changed, n)
            }
            _ => {
                self.count(ops, &[4])?;
                let n = self.read_as(self.reg(ops, 1)?, d.wide);
                let m = self.read_as(self.reg(ops, 2)?, d.wide);
                let c = self.cond(ops, 3)?;
                let m = match mnemonic {
                    "csinc" => self.add(&m, &one),
                    "csinv" => self.not(&m),
                    "csneg" => self.neg(&m),
                    _ => m,
                };
                (c, n, m)
            }
        };
        let test = self.test(c);
        // `cset` of one word is a plain compare.
        let result: Words = if then == [Value::Imm(1)] && otherwise == [ZERO] {
            vec![self.set(test.0, test.1, test.2)]
        } else {
            (0..words)
                .map(|w| self.select(test, then[w], otherwise[w]))
                .collect()
        };
        self.write(d, &result);
        Ok(())
    }

    fn cond_compare(&mut self, add: bool, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[4])?;
        let n = self.reg(ops, 0)?;
        let a = self.read(n);
        let b = match &ops[1] {
            Operand::Imm(_) => self.imm(self.int(ops, 1, 0, 31)?, n.wide),
            Operand::Reg(g) => self.read_as(*g, n.wide),
            _ => return Err(self.error_at(1, "expected a register or an immediate")),
        };
        let nzcv = self.int(ops, 2, 0, 15)? as u32;
        let test = self.test(self.cond(ops, 3)?);
        let r = if add {
            self.add(&a, &b)
        } else {
            self.sub(&a, &b)
        };
        let kind = if add { Kind::Add } else { Kind::Sub };
        let flags = self.nzcv_of(kind, &a, &b, &r);
        let chosen = std::array::from_fn(|i| {
            let fixed = Value::Imm(nzcv >> (3 - i) & 1);
            self.select(test, flags[i], fixed)
        });
        self.set_nzcv(chosen);
        Ok(())
    }

    // Branches.

    fn branch_if(&mut self, c: Cond, ops: &[Operand]) -> Result<Terminator> {
        self.count(ops, &[1])?;
        if c == Cond::Al {
            return Ok(Terminator::Jump(self.target(ops, 0)?));
        }
        let test = self.test(c);
        self.branch(test, ops, 0)
    }

    fn branch(
        &mut self,
        test: (IrCond, Value, Value),
        ops: &[Operand],
        at: usize,
    ) -> Result<Terminator> {
        let (cond, a, b) = test;
        Ok(Terminator::Branch {
            cond,
            a,
            b,
            target: self.target(ops, at)?,
            fallthrough: self.pc + 4,
        })
    }

    // Memory.

    /// The size of one access, whether it sign-extends, and whether it is a pair.
    fn access_size(&self, mnemonic: &str, rt: Gpr) -> (u8, bool, bool) {
        let pair = matches!(
            mnemonic,
            "ldp" | "stp" | "ldpsw" | "ldnp" | "stnp" | "ldxp" | "ldaxp" | "stxp" | "stlxp"
        );
        let (size, signed) = if mnemonic.ends_with("sw") {
            (4, true)
        } else if mnemonic.ends_with("sb") {
            (1, true)
        } else if mnemonic.ends_with("sh") {
            (2, true)
        } else if mnemonic.ends_with('b') {
            (1, false)
        } else if mnemonic.ends_with('h') {
            (2, false)
        } else {
            (if rt.wide { 8 } else { 4 }, false)
        };
        (size, signed, pair)
    }

    /// Where an access goes: the base slot, its offset, and the base update after it, if any.
    pub(crate) fn address(&mut self, ops: &[Operand], at: usize) -> Result<(Reg, i32, Writeback)> {
        let Some(Operand::Mem { base, offset, pre }) = ops.get(at) else {
            return Err(self.error_at(at, "expected a memory operand like `[x0, #8]`"));
        };
        let base_slot =
            slot(*base).ok_or_else(|| self.error_at(at, "the zero register cannot be a base"))?;
        let post = match ops.get(at + 1) {
            None => None,
            Some(Operand::Imm(n)) => Some(*n),
            Some(_) => return Err(self.error_at(at + 1, "expected a post-index immediate")),
        };
        let (reg, disp) = match offset {
            Offset::Imm(n) => (base_slot, *n),
            Offset::Reloc(Reloc::Lo12, name, off) => {
                (base_slot, (self.symbol(at, name, *off)? & 0xFFF) as i64)
            }
            Offset::Reloc(..)
            | Offset::Sub(..)
            | Offset::Aligned(_)
            | Offset::Vectors(_)
            | Offset::Lanes(..) => {
                return Err(self.error_at(at, "unexpected memory operand"));
            }
            Offset::Reg(index, modifier) => {
                let amount = match modifier {
                    None => 0,
                    Some(Modifier::Shift(Shift::Lsl, a)) => *a,
                    Some(Modifier::Extend(ext, a)) if ext.width().0 >= 4 => *a,
                    Some(_) => return Err(self.error_at(at, "expected `lsl`, `uxtw` or `sxtw`")),
                };
                let idx = self.read(*index)[0];
                let scaled = if amount == 0 {
                    idx
                } else {
                    self.bin(BinOp::Sll, idx, Value::Imm(amount as u32))
                };
                let addr = self.bin(BinOp::Add, Value::Reg(base_slot), scaled);
                let Value::Reg(addr) = addr else {
                    unreachable!()
                };
                self.access = Some(Access {
                    base: Some(base_slot),
                    index: match idx {
                        Value::Reg(r) => Some((r, 1u8 << amount)),
                        Value::Imm(_) => None,
                    },
                    offset: 0,
                });
                return Ok((addr, 0, None));
            }
        };
        let writeback = match (pre, post) {
            (true, None) => Some((*base, disp)),
            (false, Some(n)) => Some((*base, n)),
            (false, None) => None,
            (true, Some(_)) => return Err(self.error_at(at + 1, "unexpected post-index")),
        };
        let disp = if post.is_some() { 0 } else { disp };
        let disp = i32::try_from(disp).map_err(|_| self.error_at(at, "offset out of range"))?;
        self.access = Some(Access {
            base: Some(base_slot),
            index: None,
            offset: disp.into(),
        });
        Ok((reg, disp, writeback))
    }

    pub(crate) fn update_base(&mut self, writeback: Writeback) {
        if let Some((base, by)) = writeback {
            let old = self.read_as(base, true);
            let step = self.imm(by, true);
            let new = self.add(&old, &step);
            self.write(Gpr { wide: true, ..base }, &new);
        }
    }

    pub(crate) fn load_words(
        &mut self,
        base: Reg,
        offset: i32,
        size: u8,
        signed: bool,
        wide: bool,
    ) -> Words {
        let load = |this: &mut Self, offset: i32, size: u8, signed: bool| {
            let dst = this.temp();
            this.push(Op::Load {
                dst,
                base,
                offset,
                size,
                signed,
            });
            Value::Reg(dst)
        };
        if size == 8 {
            let lo = load(self, offset, 4, false);
            return vec![lo, load(self, offset.wrapping_add(4), 4, false)];
        }
        let lo = load(self, offset, size, signed);
        if !wide {
            return vec![lo];
        }
        let hi = if signed {
            self.bin(BinOp::Sra, lo, Value::Imm(31))
        } else {
            ZERO
        };
        vec![lo, hi]
    }

    /// The words of the constant after `=`.
    pub(crate) fn pooled(&mut self, value: &Operand, wide: bool) -> Result<Words> {
        if let Some(at) = self.pool {
            let base = self.value_reg(Value::Imm(at));
            return Ok(self.load_words(base, 0, if wide { 8 } else { 4 }, false, wide));
        }
        let value = self.literal(value)?;
        Ok(self.imm(value, wide))
    }

    /// The constant after `=`.
    pub(crate) fn literal(&self, value: &Operand) -> Result<i64> {
        match value {
            Operand::Imm(v) => Ok(*v),
            Operand::Sym(name, offset) => Ok(self.symbol(1, name, *offset)? as i64),
            _ => Err(self.error_at(1, "expected `=` and a number or symbol")),
        }
    }

    fn load(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        let rt = self.reg(ops, 0)?;
        let (size, signed, pair) = self.access_size(mnemonic, rt);
        if !pair {
            match ops.get(1) {
                Some(Operand::Literal(value)) => {
                    self.count(ops, &[2])?;
                    let words = if let Some(at) = self.pool {
                        let base = self.value_reg(Value::Imm(at));
                        self.load_words(base, 0, size, signed, rt.wide)
                    } else {
                        let mut value = self.literal(value)?;
                        if signed {
                            value = value as i32 as i64;
                        }
                        self.imm(value, rt.wide)
                    };
                    self.write(rt, &words);
                    return Ok(());
                }
                Some(Operand::Sym(name, offset)) => {
                    // A load from a label: the address is a constant.
                    self.count(ops, &[2])?;
                    let addr = self.symbol(1, name, *offset)?;
                    let base = self.temp();
                    self.mov(base, Value::Imm(addr));
                    let words = self.load_words(base, 0, size, signed, rt.wide);
                    self.write(rt, &words);
                    return Ok(());
                }
                Some(Operand::Mem {
                    offset: Offset::Reloc(Reloc::GotLo12, name, offset),
                    ..
                }) => {
                    // A GOT load reads the symbol's address, which lasm knows already.
                    self.count(ops, &[2])?;
                    let addr = self.symbol(1, name, *offset)?;
                    let words = self.imm(addr as i64, rt.wide);
                    self.write(rt, &words);
                    return Ok(());
                }
                _ => {}
            }
        }
        let at = if pair { 2 } else { 1 };
        self.count(ops, &[at + 1, at + 2])?;
        let (base, offset, writeback) = self.address(ops, at)?;
        let first = self.load_words(base, offset, size, signed, rt.wide);
        let second = if pair {
            let rt2 = self.reg(ops, 1)?;
            let next = offset.wrapping_add(size as i32);
            Some((rt2, self.load_words(base, next, size, signed, rt2.wide)))
        } else {
            None
        };
        self.update_base(writeback);
        self.write(rt, &first);
        if let Some((rt2, words)) = second {
            self.write(rt2, &words);
        }
        Ok(())
    }

    fn store(&mut self, mnemonic: &str, ops: &[Operand], first: usize) -> Result<()> {
        let rt = self.reg(ops, first)?;
        let (size, _, pair) = self.access_size(mnemonic, rt);
        let at = first + if pair { 2 } else { 1 };
        self.count(ops, &[at + 1, at + 2])?;
        let (base, offset, writeback) = self.address(ops, at)?;
        let mut regs = vec![rt];
        if pair {
            regs.push(self.reg(ops, first + 1)?);
        }
        for (k, r) in regs.into_iter().enumerate() {
            let words = self.read(r);
            let at = offset.wrapping_add(k as i32 * size as i32);
            if size == 8 {
                self.push(Op::Store {
                    src: words[0],
                    base,
                    offset: at,
                    size: 4,
                });
                self.push(Op::Store {
                    src: words.get(1).copied().unwrap_or(ZERO),
                    base,
                    offset: at.wrapping_add(4),
                    size: 4,
                });
            } else {
                self.push(Op::Store {
                    src: words[0],
                    base,
                    offset: at,
                    size,
                });
            }
        }
        self.update_base(writeback);
        Ok(())
    }
}

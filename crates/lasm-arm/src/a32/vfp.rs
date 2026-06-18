//! VFP on `s` and `d` registers. They share A64's vector slots: `sN` is word N of the bank and
//! `dN` words 2N and 2N+1, so a write never touches a neighbour.

use lasm_ir::{BinOp, Cond as IrCond, Diagnostic, FloatOp, Op, Reg, Value};

use super::decode::Decoded;
use crate::a64::lower::NZCV;
use crate::a64::lower::float::{
    AWAY, CURRENT, DOWN, NO_INEXACT, NUMBER, SIGNALING, UP, ZERO_WARD, fields, float_words,
};
use crate::a64::lower::ops::{Lowerer, Words, ZERO};
use crate::a64::lower::xlo;
use crate::a64::parser::{Form, Operand, Vreg};
use crate::common::cond::Cond;

type Result<T> = std::result::Result<T, Diagnostic>;

/// The last `vcmp`'s order, in the slot A64 uses for x0's high word, until `vmrs` reads it.
pub(crate) const FPSCR: u8 = 1;
/// `vmsr` leaves the NZCV it wrote there instead, plus this.
pub(crate) const WRITTEN: u32 = 4;

fn float_bits(kind: &str) -> Option<u8> {
    match kind {
        "f16" => Some(16),
        "f32" => Some(32),
        "f64" => Some(64),
        _ => None,
    }
}

fn rounding(letter: u8) -> u32 {
    match letter {
        b'a' => AWAY,
        b'm' => DOWN,
        b'p' => UP,
        b'z' => ZERO_WARD,
        b'n' => 0,
        _ => CURRENT,
    }
}

impl Lowerer<'_> {
    pub(crate) fn vfp(&mut self, d: &Decoded, ops: &[Operand]) -> Result<()> {
        let mnemonic = self.mnemonic().to_string();
        let types: Vec<&str> = mnemonic.split('.').skip(1).collect();
        match d.base {
            "vldr" | "vstr" => return self.vfp_transfer(d.base == "vldr", &types, ops),
            "vpush" | "vpop" | "vldm" | "vldmia" | "vldmdb" | "vstm" | "vstmia" | "vstmdb" => {
                return self.vfp_multiple(d.base, ops);
            }
            "vand" | "vorr" | "veor" | "vbic" | "vorn" | "vmvn" => {
                return self.vfp_logic(d.base, &types, ops);
            }
            "vmrs" | "vmsr" => return self.vfp_status(d.base, ops),
            "vmov" => return self.vfp_move(&types, ops),
            "vcvtb" | "vcvtt" => return self.vfp_convert_half(d.base == "vcvtt", &types, ops),
            "vmovx" | "vins" => {
                self.count(ops, &[2])?;
                let to = self.vfp_half(ops, 0, d.base == "vins")?;
                let from = self.vfp_half(ops, 1, d.base == "vmovx")?;
                let half = self.read_vector(from);
                if d.base == "vins" {
                    self.write_vector(to, &half);
                } else {
                    let to = self.vfp_register(ops, 0, 16)?;
                    self.write_vector(to, &half);
                }
                return Ok(());
            }
            _ if self.is_neon(d, &types, ops) => return self.vneon(d, &types, ops),
            "vcvt" | "vcvtr" | "vcvta" | "vcvtn" | "vcvtp" | "vcvtm" => {
                return self.vfp_convert(d.base, &types, ops);
            }
            _ => {}
        }
        let bits = match types.as_slice() {
            [kind] => float_bits(kind),
            _ => None,
        }
        .ok_or_else(|| self.error(format!("`{mnemonic}` is not supported yet")))?;
        if matches!(d.base, "vcmp" | "vcmpe") {
            self.count(ops, &[2])?;
            let a = self.vfp_read(ops, 0, bits)?;
            let b = match ops.get(1) {
                Some(Operand::Imm(0)) => float_words(0.0, bits),
                Some(Operand::Float(x)) if *x == 0.0 => float_words(0.0, bits),
                _ => self.vfp_read(ops, 1, bits)?,
            };
            let control = (d.base == "vcmpe").then_some(SIGNALING);
            let order = self.fop(FloatOp::Compare, bits, [a, b].concat(), control)[0];
            self.mov(Reg(FPSCR), order);
            return Ok(());
        }
        if let Some(condition) = d.base.strip_prefix("vsel") {
            self.count(ops, &[3])?;
            let dst = self.vfp_register(ops, 0, bits)?;
            let a = self.vfp_read(ops, 1, bits)?;
            let b = self.vfp_read(ops, 2, bits)?;
            let condition = Cond::parse(condition).unwrap_or(Cond::Al);
            let test = self.test(condition);
            let r = self.choose(test, &a, &b);
            self.write_vector(dst, &r);
            return Ok(());
        }
        let unary = matches!(d.base, "vabs" | "vneg" | "vsqrt") || d.base.starts_with("vrint");
        // `vadd.f32 s0, s1` is `vadd.f32 s0, s0, s1`.
        let (first, second) = match (unary, ops.len()) {
            (true, 2) => (1, 1),
            (false, 2) => (0, 1),
            (false, 3) => (1, 2),
            _ => return Err(self.error(format!("`{mnemonic}` takes the wrong operands"))),
        };
        let dst = self.vfp_register(ops, 0, bits)?;
        let a = self.vfp_read(ops, first, bits)?;
        let b = self.vfp_read(ops, second, bits)?;
        let r = match d.base {
            "vabs" | "vneg" => {
                let mut r = a;
                let top = r.len() - 1;
                r[top] = if d.base == "vabs" {
                    self.bin(BinOp::And, r[top], Value::Imm(fields(bits).0 - 1))
                } else {
                    self.bin(BinOp::Xor, r[top], Value::Imm(fields(bits).0))
                };
                r
            }
            "vsqrt" => self.fop(FloatOp::Sqrt, bits, a, None),
            "vadd" | "vsub" | "vmul" | "vdiv" | "vnmul" => {
                let op = match d.base {
                    "vadd" => FloatOp::Add,
                    "vsub" => FloatOp::Sub,
                    "vdiv" => FloatOp::Div,
                    _ => FloatOp::Mul,
                };
                let r = self.fop(op, bits, [a, b].concat(), None);
                if d.base == "vnmul" {
                    self.negate(&r, bits)
                } else {
                    r
                }
            }
            "vmaxnm" | "vminnm" => {
                let op = if d.base == "vmaxnm" {
                    FloatOp::Max
                } else {
                    FloatOp::Min
                };
                self.fop(op, bits, [a, b].concat(), Some(NUMBER))
            }
            "vmla" | "vmls" | "vnmla" | "vnmls" => {
                // These round the product, then the sum.
                let mut product = self.fop(FloatOp::Mul, bits, [a, b].concat(), None);
                let mut acc = self.vfp_read(ops, 0, bits)?;
                if matches!(d.base, "vmls" | "vnmla") {
                    product = self.negate(&product, bits);
                }
                if d.base.starts_with("vn") {
                    acc = self.negate(&acc, bits);
                }
                self.fop(FloatOp::Add, bits, [acc, product].concat(), None)
            }
            "vfma" | "vfms" | "vfnma" | "vfnms" => {
                // Bit 0 negates the product, bit 1 the addend.
                let neg = match d.base {
                    "vfma" => 0,
                    "vfms" => 1,
                    "vfnma" => 3,
                    _ => 2,
                };
                let acc = self.vfp_read(ops, 0, bits)?;
                let args = [a, b, acc, vec![Value::Imm(neg)]].concat();
                self.fop(FloatOp::Fma, bits, args, None)
            }
            _ => {
                let mut mode = rounding(d.base.as_bytes()[5]);
                if d.base != "vrintx" {
                    mode |= NO_INEXACT;
                }
                self.fop(FloatOp::Integral, bits, a, Some(mode))
            }
        };
        self.write_vector(dst, &r);
        Ok(())
    }

    fn vfp_register(&self, ops: &[Operand], i: usize, bits: u8) -> Result<Vreg> {
        match ops.get(i) {
            // An f16 fills its `s` register, with zeros above it.
            Some(Operand::Vector(v)) if v.bytes() * 8 == bits.max(32) => Ok(*v),
            _ => {
                let kind = if bits == 64 { "a `d`" } else { "an `s`" };
                Err(self.error_at(i, format!("expected {kind} register")))
            }
        }
    }

    fn vfp_read(&mut self, ops: &[Operand], i: usize, bits: u8) -> Result<Words> {
        let v = if bits == 16 {
            self.vfp_half(ops, i, false)?
        } else {
            self.vfp_register(ops, i, bits)?
        };
        Ok(self.read_vector(v))
    }

    /// The top or bottom half of an `s` register.
    fn vfp_half(&self, ops: &[Operand], i: usize, top: bool) -> Result<Vreg> {
        let v = self.vfp_register(ops, i, 32)?;
        let word = match v.form {
            Form::Element(_, word) => word,
            _ => 0,
        };
        Ok(Vreg {
            n: v.n,
            form: Form::Element(2, 2 * word + top as u8),
        })
    }

    /// `vcvtb` and `vcvtt`: between an f32 or f64 and one half of an `s` register.
    fn vfp_convert_half(&mut self, top: bool, types: &[&str], ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        match *types {
            ["f16", from @ ("f32" | "f64")] => {
                let bits = if from == "f64" { 64 } else { 32 };
                let to = self.vfp_half(ops, 0, top)?;
                let a = self.vfp_read(ops, 1, bits)?;
                let r = self.fop(FloatOp::Halve, bits, a, None);
                self.write_vector(to, &r);
            }
            ["bf16", "f32"] => {
                let to = self.vfp_half(ops, 0, top)?;
                let a = self.vfp_read(ops, 1, 32)?;
                let r = self.fop(FloatOp::Brain, 32, a, None);
                self.write_vector(to, &r);
            }
            [to @ ("f32" | "f64"), "f16"] => {
                let from = self.vfp_half(ops, 1, top)?;
                let a = self.read_vector(from);
                let (r, bits) = if to == "f64" {
                    (self.widen_twice(a), 64)
                } else {
                    (self.fop(FloatOp::Widen, 16, a, None), 32)
                };
                let to = self.vfp_register(ops, 0, bits)?;
                self.write_vector(to, &r);
            }
            _ => return Err(self.error("expected `.f16` and `.f32` or `.f64`")),
        }
        Ok(())
    }

    fn vfp_move(&mut self, types: &[&str], ops: &[Operand]) -> Result<()> {
        if let (Some(Operand::Vector(v)), [_, Operand::Float(_) | Operand::Imm(_)]) =
            (ops.first(), ops)
        {
            let v = *v;
            let bytes = v.bytes();
            let words = match (types, &ops[1]) {
                (["f16"], Operand::Float(x)) if bytes == 4 => float_words(*x, 16),
                ([kind], Operand::Float(x)) if float_bits(kind).is_some() => {
                    let lane = float_words(*x, float_bits(kind).unwrap_or(32));
                    self.replicate(&lane, lane.len() as u8 * 4, bytes)
                }
                ([kind], Operand::Imm(n)) if float_bits(kind).is_some() => {
                    let lane = float_words(*n as f64, float_bits(kind).unwrap_or(32));
                    self.replicate(&lane, lane.len() as u8 * 4, bytes)
                }
                ([kind], Operand::Imm(n)) if bytes >= 8 => {
                    self.vector_immediate(kind, *n, bytes)?
                }
                _ => return Err(self.error_at(1, "expected a floating-point immediate")),
            };
            self.write_vector(v, &words);
            return Ok(());
        }
        if types == ["f16"] {
            match ops {
                [Operand::Vector(_), Operand::Reg(g)] => {
                    let to = self.vfp_register(ops, 0, 16)?;
                    let word = self.read(*g)[0];
                    let half = self.bin(BinOp::And, word, Value::Imm(0xFFFF));
                    self.write_vector(to, &[half]);
                }
                [Operand::Reg(g), Operand::Vector(_)] => {
                    let half = self.vfp_read(ops, 1, 16)?;
                    self.write(*g, &half);
                }
                _ => return Err(self.error("`vmov.f16` takes the wrong operands")),
            }
            return Ok(());
        }
        // Core registers and VFP words, copied in order from one side to the other.
        let mut from = Vec::new();
        let mut to = Vec::new();
        let vector_first = matches!(ops.first(), Some(Operand::Vector(_)));
        let split = match ops {
            [Operand::Vector(_), Operand::Reg(_), Operand::Reg(_)] => 1,
            [Operand::Reg(_), Operand::Reg(_), Operand::Vector(_)] => 2,
            [_, _, _, _] => 2,
            [Operand::Lane(..), Operand::Reg(_)] | [Operand::Reg(_), Operand::Lane(..)] => {
                return self.vfp_lane(types, ops);
            }
            [_, _] => 1,
            _ => return Err(self.error("`vmov` takes the wrong operands")),
        };
        for (i, op) in ops.iter().enumerate() {
            let source = i >= split;
            match op {
                Operand::Reg(g) if source => from.push(self.read(*g)[0]),
                Operand::Reg(g) => to.push(crate::a64::lower::ops::slot(*g)),
                Operand::Vector(v) if source => from.extend(self.read_vector(*v)),
                Operand::Vector(v) => {
                    let words = self.read_vector(*v);
                    to.extend(words.into_iter().map(|w| match w {
                        Value::Reg(r) => Some(r),
                        Value::Imm(_) => None,
                    }));
                }
                _ => return Err(self.error_at(i, "expected a register")),
            }
        }
        if from.len() != to.len() || (!vector_first && from.is_empty()) {
            return Err(self.error("`vmov` needs the same size on both sides"));
        }
        // Go through temps, as `vmov s0, s1, r0, r1` and `vmov q0, q0` may name a slot twice.
        let held: Vec<Value> = if from.len() == 1 {
            from
        } else {
            (from.into_iter())
                .map(|v| {
                    let t = self.temp();
                    self.mov(t, v);
                    Value::Reg(t)
                })
                .collect()
        };
        for (r, v) in to.into_iter().zip(held) {
            let r = r.ok_or_else(|| self.error("`pc` cannot be used here"))?;
            self.mov(r, v);
        }
        Ok(())
    }

    // `vmov.32 d0[1], r0` and `vmov.u8 r0, d0[3]`.
    fn vfp_lane(&mut self, types: &[&str], ops: &[Operand]) -> Result<()> {
        let (bytes, signed) = match types {
            [] | ["32"] => (4u8, false),
            ["8" | "u8"] => (1, false),
            ["s8"] => (1, true),
            ["16" | "u16"] => (2, false),
            ["s16"] => (2, true),
            _ => return Err(self.error("expected a lane size of 8, 16 or 32")),
        };
        let lane = |this: &Self, v: &Vreg, index: u8, at: usize| {
            let start = match v.form {
                Form::Element(size, n) => size * n,
                _ => 0,
            };
            if index * bytes >= 8 {
                return Err(this.error_at(at, format!("lane {index} is past the register")));
            }
            let form = Form::Element(bytes, start / bytes + index);
            Ok(Vreg { n: v.n, form })
        };
        match ops {
            [Operand::Lane(v, index), Operand::Reg(g)] => {
                let v = lane(self, v, *index, 0)?;
                let words = self.read(*g);
                self.write_vector(v, &words);
            }
            [Operand::Reg(g), Operand::Lane(v, index)] => {
                let v = lane(self, v, *index, 1)?;
                let words = self.read_vector(v);
                let r = self.extend(&words, bytes, signed, 1);
                self.write(*g, &r);
            }
            _ => return Err(self.error("`vmov` takes the wrong operands")),
        }
        Ok(())
    }

    fn vfp_convert(&mut self, base: &str, types: &[&str], ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2, 3])?;
        let (to, from) = match types {
            [to, from] => (*to, *from),
            _ => return Err(self.error("expected two types, as in `vcvt.s32.f32`")),
        };
        let r = match (float_bits(to), float_bits(from)) {
            (Some(64), Some(32)) => {
                let a = self.vfp_read(ops, 1, 32)?;
                self.fop(FloatOp::Widen, 32, a, None)
            }
            (Some(32), Some(64)) => {
                let a = self.vfp_read(ops, 1, 64)?;
                self.fop(FloatOp::Narrow, 64, a, None)
            }
            (Some(bits), None) if matches!(from, "s32" | "u32" | "s16" | "u16") => {
                let signed = from.starts_with('s');
                let half = from.ends_with("16");
                // A fixed-point source is the low part of the destination's own register.
                let fraction = self.fraction(ops, if half { 16 } else { 32 })?;
                let mut x = match ops.get(1) {
                    Some(Operand::Vector(v)) if fraction > 0 => self.read_vector(*v)[0],
                    _ if half => return Err(self.error("this conversion needs `#fbits`")),
                    _ => self.vfp_read(ops, 1, 32)?[0],
                };
                if half {
                    x = self.extend(&[x], 2, signed, 1)[0];
                }
                // A fixed-point source always rounds to nearest.
                let rounding = (fraction > 0).then_some(0);
                self.fixed_to_float(&[x], false, bits, signed, rounding, fraction)
            }
            (None, Some(bits)) if matches!(to, "s32" | "u32" | "s16" | "u16") => {
                let signed = to.starts_with('s');
                let half = to.ends_with("16");
                let a = self.vfp_read(ops, 1, bits)?;
                let fraction = self.fraction(ops, if half { 16 } else { 32 })?;
                if half && fraction == 0 {
                    return Err(self.error("this conversion needs `#fbits`"));
                }
                let (a, bits) = self.scaled_up(a, bits, fraction);
                let mode = base.as_bytes().get(4).map(|&letter| rounding(letter));
                let r = if half {
                    self.float_to_half(&a, bits, mode, signed)
                } else {
                    self.float_to_int(&a, bits, mode, signed, false)
                };
                if fraction > 0 && bits == 64 {
                    // The result fills the `d` register it came from.
                    let high = if signed {
                        self.bin(BinOp::Sra, r[0], Value::Imm(31))
                    } else {
                        ZERO
                    };
                    vec![r[0], high]
                } else {
                    r
                }
            }
            _ => {
                let name = format!("{base}.{to}.{from}");
                return Err(self.error(format!("`{name}` is not supported yet")));
            }
        };
        let dst = self.vfp_register(ops, 0, r.len() as u8 * 32)?;
        self.write_vector(dst, &r);
        Ok(())
    }

    fn vfp_status(&mut self, base: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let named = |i: usize, name: &str| matches!(ops.get(i), Some(Operand::Sym(s, 0)) if s.eq_ignore_ascii_case(name));
        let write = base == "vmsr";
        if !named(1 - write as usize, "fpscr") {
            return Err(self.error("only `fpscr` is supported yet"));
        }
        let order = Reg(FPSCR);
        if write {
            let v = self.read(self.reg(ops, 1)?)[0];
            self.write_fpcr(v);
            self.write_fpsr(v);
            let flags = self.bin(BinOp::Srl, v, Value::Imm(28));
            let flags = self.bin(BinOp::Add, flags, Value::Imm(WRITTEN));
            self.mov(order, flags);
            return Ok(());
        }
        let order = Value::Reg(order);
        let mut flags = self.compared(order);
        if self.tracks {
            let given = self.bin(BinOp::Sub, order, Value::Imm(WRITTEN));
            for (n, flag) in flags.iter_mut().enumerate() {
                let bit = self.bin(BinOp::Srl, given, Value::Imm(3 - n as u32));
                let bit = self.bin(BinOp::And, bit, Value::Imm(1));
                *flag = self.select((IrCond::Ltu, order, Value::Imm(WRITTEN)), *flag, bit);
            }
        }
        if named(0, "apsr_nzcv") {
            if self.tracks {
                self.set_nzcv(flags);
            } else {
                self.produce_order(order, flags);
            }
            return Ok(());
        }
        let rt = self.reg(ops, 0)?;
        let mut r = self.pack_nzcv(flags);
        for part in [Self::read_fpcr, Self::read_fpsr] {
            let part = part(self);
            r = self.bin(BinOp::Or, r, part);
        }
        self.write(rt, &[r]);
        Ok(())
    }

    /// The flags as `mrs` and `vmrs` put them in a register: N in bit 31 down to V in bit 28.
    pub(crate) fn pack_nzcv(&mut self, flags: [Value; 4]) -> Value {
        let mut r = ZERO;
        for (n, flag) in flags.into_iter().enumerate() {
            let bit = self.bin(BinOp::Sll, flag, Value::Imm(31 - n as u32));
            r = self.bin(BinOp::Or, r, bit);
        }
        r
    }

    fn vfp_transfer(&mut self, load: bool, types: &[&str], ops: &[Operand]) -> Result<()> {
        let v = match ops.first() {
            Some(Operand::Vector(v)) if matches!(v.form, Form::Element(4 | 8, _)) => *v,
            _ => return Err(self.error_at(0, "expected an `s` or `d` register")),
        };
        if let (true, Some(Operand::Literal(value))) = (load, ops.get(1)) {
            self.count(ops, &[2])?;
            let value = self.literal(value)?;
            let words = self.imm(value, v.bytes() == 8);
            self.write_vector(v, &words);
            return Ok(());
        }
        let (base, offset) = match ops.get(1) {
            Some(Operand::Sym(name, offset)) => {
                self.count(ops, &[2])?;
                let addr = self.symbol(1, name, *offset)?;
                (self.value_reg(Value::Imm(addr)), 0)
            }
            _ => {
                let (base, offset, writeback) = self.a32_address(ops, 1)?;
                if writeback.is_some() {
                    return Err(self.error_at(1, "this load or store can't write its base back"));
                }
                (base, offset)
            }
        };
        if types == ["16"] {
            let to = self.vfp_register(ops, 0, 16)?;
            if load {
                let half = self.load_lane(base, offset, 2);
                self.write_vector(to, &half);
            } else {
                let half = self.vfp_read(ops, 0, 16)?;
                self.store_lane(base, offset, 2, &half);
            }
            return Ok(());
        }
        self.move_words(load, &[v], base, offset);
        Ok(())
    }

    /// `n` in every lane of `kind`, across `bytes` bytes.
    fn vector_immediate(&mut self, kind: &str, n: i64, bytes: u8) -> Result<Words> {
        let lane = match kind {
            "i8" => 1,
            "i16" => 2,
            "i32" => 4,
            "i64" => 8,
            _ => return Err(self.error("expected `.i8`, `.i16`, `.i32` or `.i64`")),
        };
        let value = self.imm(n, lane == 8);
        Ok(self.replicate(&value, lane, bytes))
    }

    fn vfp_logic(&mut self, base: &str, types: &[&str], ops: &[Operand]) -> Result<()> {
        let (ops, immediate) = match ops {
            [regs @ .., Operand::Imm(n)] if !regs.is_empty() => (regs, Some(*n)),
            _ => (ops, None),
        };
        let mut regs = Vec::new();
        for (i, op) in ops.iter().enumerate() {
            match op {
                Operand::Vector(v) if v.bytes() >= 8 => regs.push(*v),
                _ => return Err(self.error_at(i, "expected a `d` or `q` register")),
            }
        }
        let (dst, a, b) = match (base, regs.as_slice()) {
            (_, &[d]) if immediate.is_some() => (d, d, d),
            ("vmvn", &[d, m]) if immediate.is_none() => (d, m, m),
            ("vmvn", _) => return Err(self.error("`vmvn` takes 2 operands")),
            (_, &[d, m]) if immediate.is_some() => (d, m, m),
            (_, &[d, m]) => (d, d, m),
            (_, &[d, n, m]) if immediate.is_none() => (d, n, m),
            _ => return Err(self.error(format!("`{base}` takes 2 or 3 operands"))),
        };
        if a.bytes() != dst.bytes() || b.bytes() != dst.bytes() {
            return Err(self.error("the registers must be the same size"));
        }
        let (a, mut b) = (self.read_vector(a), self.read_vector(b));
        if let Some(n) = immediate {
            b = self.vector_immediate(types.first().unwrap_or(&""), n, dst.bytes())?;
        }
        if matches!(base, "vbic" | "vorn" | "vmvn") {
            b = self.not(&b);
        }
        let r = match base {
            "vand" | "vbic" => self.logic(BinOp::And, &a, &b),
            "veor" => self.logic(BinOp::Xor, &a, &b),
            "vmvn" => b,
            _ => self.logic(BinOp::Or, &a, &b),
        };
        self.write_vector(dst, &r);
        Ok(())
    }

    /// Loads or stores `regs` one after another from `base + offset`.
    pub(crate) fn move_words(&mut self, load: bool, regs: &[Vreg], base: Reg, offset: i32) {
        let mut at = offset;
        let mut loaded = Vec::new();
        for &v in regs {
            if load {
                let words: Words = (0..v.bytes() / 4)
                    .map(|w| self.load_word(base, at.wrapping_add(4 * w as i32), 4))
                    .collect();
                loaded.push((v, words));
            } else {
                for (w, src) in self.read_vector(v).into_iter().enumerate() {
                    self.push(Op::Store {
                        src,
                        base,
                        offset: at.wrapping_add(4 * w as i32),
                        size: 4,
                    });
                }
            }
            at = at.wrapping_add(v.bytes() as i32);
        }
        for (v, words) in loaded {
            self.write_vector(v, &words);
        }
    }

    fn vfp_multiple(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        let stack = matches!(mnemonic, "vpush" | "vpop");
        let (base, writeback, list) = match ops.first() {
            _ if stack => {
                self.count(ops, &[1])?;
                (super::lower::STACK, true, 0)
            }
            Some(Operand::Writeback(g)) => (*g, true, 1),
            Some(Operand::Reg(g)) => (*g, false, 1),
            _ => return Err(self.error_at(0, "expected a base register")),
        };
        self.count(ops, &[list + 1])?;
        let Some(Operand::List(regs)) = ops.get(list) else {
            return Err(self.error_at(list, "expected a register list such as `{d8, d9}`"));
        };
        let load = mnemonic == "vpop" || mnemonic.starts_with("vld");
        let bytes: i32 = regs.iter().map(|v| v.bytes() as i32).sum();
        let down = mnemonic == "vpush" || mnemonic.ends_with("db");
        let base_reg = crate::a64::lower::ops::slot(base)
            .ok_or_else(|| self.error_at(0, "`pc` cannot be the base register"))?;
        let step = if down { -bytes } else { bytes };
        self.move_words(load, regs, base_reg, if down { -bytes } else { 0 });
        if writeback {
            let new = self.bin(BinOp::Add, Value::Reg(base_reg), Value::Imm(step as u32));
            self.write(base, &[new]);
        }
        Ok(())
    }

    /// The prelude's 64-bit conversions, on r1:r0 or r0 as the run-time ABI passes them.
    pub(crate) fn convert64(&mut self, mnemonic: &str) -> bool {
        let r = |n| Value::Reg(xlo(n));
        let out = match mnemonic {
            ".l2d" => self.int_to_float(&[r(0), r(1)], true, 64, true, None),
            ".ul2d" => self.int_to_float(&[r(0), r(1)], true, 64, false, None),
            ".l2f" => self.int_to_float(&[r(0), r(1)], true, 32, true, None),
            ".ul2f" => self.int_to_float(&[r(0), r(1)], true, 32, false, None),
            ".d2lz" => self.float_to_int(&[r(0), r(1)], 64, None, true, true),
            ".d2ulz" => self.float_to_int(&[r(0), r(1)], 64, None, false, true),
            ".f2lz" => self.float_to_int(&[r(0)], 32, None, true, true),
            ".f2ulz" => self.float_to_int(&[r(0)], 32, None, false, true),
            _ => return false,
        };
        for (n, v) in out.into_iter().enumerate() {
            self.mov(xlo(n as u8), v);
        }
        true
    }

    /// The flags as four values, for `mrs`.
    pub(crate) fn nzcv(&self) -> [Value; 4] {
        std::array::from_fn(|n| Value::Reg(Reg(NZCV + n as u8)))
    }
}

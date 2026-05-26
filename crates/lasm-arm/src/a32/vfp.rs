//! VFP on `s` and `d` registers. They share A64's vector slots: `sN` is word N of the bank and
//! `dN` words 2N and 2N+1, so a write never touches a neighbour.

use lasm_ir::{Access, BinOp, Diagnostic, FloatOp, Op, Reg, Value};

use super::decode::Decoded;
use crate::a64::lower::NZCV;
use crate::a64::lower::float::{AWAY, DOWN, NUMBER, UP, ZERO_WARD};
use crate::a64::lower::ops::{Lowerer, Words, ZERO};
use crate::a64::lower::xlo;
use crate::a64::parser::{Form, Offset, Operand, Vreg};

type Result<T> = std::result::Result<T, Diagnostic>;

/// The last `vcmp`'s order, in the slot A64 uses for x0's high word, until `vmrs` reads it.
pub(crate) const FPSCR: u8 = 1;

const SIGNALING: u32 = 16;

fn float_bits(kind: &str) -> Option<u8> {
    match kind {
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
        _ => 0,
    }
}

fn constant(x: f64, bits: u8) -> Words {
    if bits == 64 {
        let b = x.to_bits();
        vec![Value::Imm(b as u32), Value::Imm((b >> 32) as u32)]
    } else {
        vec![Value::Imm((x as f32).to_bits())]
    }
}

impl Lowerer<'_> {
    pub(crate) fn vfp(&mut self, d: &Decoded, ops: &[Operand]) -> Result<()> {
        let mnemonic = self.mnemonic().to_string();
        let types: Vec<&str> = mnemonic.split('.').skip(1).collect();
        match d.base {
            "vldr" | "vstr" => return self.vfp_transfer(d.base == "vldr", ops),
            "vpush" | "vpop" | "vldm" | "vldmia" | "vldmdb" | "vstm" | "vstmia" | "vstmdb" => {
                return self.vfp_multiple(d.base, ops);
            }
            "vld1" | "vst1" => return self.vfp_list(d.base == "vld1", ops),
            "vand" | "vorr" | "veor" | "vbic" | "vorn" | "vmvn" => {
                return self.vfp_logic(d.base, ops);
            }
            "vmrs" | "vmsr" => return self.vfp_status(d.base, ops),
            "vmov" => return self.vfp_move(&types, ops),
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
                Some(Operand::Imm(0)) => constant(0.0, bits),
                Some(Operand::Float(x)) if *x == 0.0 => constant(0.0, bits),
                _ => self.vfp_read(ops, 1, bits)?,
            };
            let control = (d.base == "vcmpe").then_some(SIGNALING);
            let order = self.fop(FloatOp::Compare, bits, [a, b].concat(), control)[0];
            self.mov(Reg(FPSCR), order);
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
                    self.bin(BinOp::And, r[top], Value::Imm(0x7FFF_FFFF))
                } else {
                    self.bin(BinOp::Xor, r[top], Value::Imm(0x8000_0000))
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
                    self.negate(&r)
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
                let mut acc = self.read_vector(dst);
                if matches!(d.base, "vmls" | "vnmla") {
                    product = self.negate(&product);
                }
                if d.base.starts_with("vn") {
                    acc = self.negate(&acc);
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
                let acc = self.read_vector(dst);
                let args = [a, b, acc, vec![Value::Imm(neg)]].concat();
                self.fop(FloatOp::Fma, bits, args, None)
            }
            _ => {
                let mode = rounding(d.base.as_bytes()[5]);
                self.fop(FloatOp::Integral, bits, a, Some(mode))
            }
        };
        self.write_vector(dst, &r);
        Ok(())
    }

    fn vfp_register(&self, ops: &[Operand], i: usize, bits: u8) -> Result<Vreg> {
        match ops.get(i) {
            Some(Operand::Vector(v)) if v.bytes() * 8 == bits => Ok(*v),
            Some(Operand::Vector(_)) => Err(self.error("NEON vectors are not supported yet")),
            _ => {
                let kind = if bits == 64 { "a `d`" } else { "an `s`" };
                Err(self.error_at(i, format!("expected {kind} register")))
            }
        }
    }

    fn vfp_read(&mut self, ops: &[Operand], i: usize, bits: u8) -> Result<Words> {
        let v = self.vfp_register(ops, i, bits)?;
        Ok(self.read_vector(v))
    }

    fn vfp_move(&mut self, types: &[&str], ops: &[Operand]) -> Result<()> {
        if let (Some(Operand::Vector(v)), [_, Operand::Float(_) | Operand::Imm(_)]) =
            (ops.first(), ops)
        {
            let v = *v;
            let bytes = v.bytes();
            let words = match (types, &ops[1]) {
                ([kind], Operand::Float(x)) if float_bits(kind).is_some() => {
                    let lane = constant(*x, float_bits(kind).unwrap_or(32));
                    self.replicate(&lane, lane.len() as u8 * 4, bytes)
                }
                ([kind], Operand::Imm(n)) if float_bits(kind).is_some() => {
                    let lane = constant(*n as f64, float_bits(kind).unwrap_or(32));
                    self.replicate(&lane, lane.len() as u8 * 4, bytes)
                }
                ([kind], Operand::Imm(n)) if bytes >= 8 => {
                    let lane = match *kind {
                        "i8" => 1,
                        "i16" => 2,
                        "i32" => 4,
                        "i64" => 8,
                        _ => return Err(self.error("expected `.i8`, `.i16`, `.i32` or `.i64`")),
                    };
                    let value = self.imm(*n, lane == 8);
                    self.replicate(&value, lane, bytes)
                }
                _ => return Err(self.error_at(1, "expected a floating-point immediate")),
            };
            self.write_vector(v, &words);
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
            (Some(bits), None) if matches!(from, "s32" | "u32") => {
                // A fixed-point source is the low word of the destination's own register.
                let scale = self.fraction(ops, 32, -1)?.map(|_| ());
                let x = match (scale, ops.get(1)) {
                    (Some(()), Some(Operand::Vector(v))) => self.read_vector(*v)[0],
                    _ => self.vfp_read(ops, 1, 32)?[0],
                };
                let mut r = self.int_to_float(&[x], false, bits, from == "s32");
                if scale.is_some()
                    && let Some(Operand::Imm(n)) = ops.get(2)
                {
                    let p = constant(2f64.powi(-(*n as i32)), bits);
                    r = self.fop(FloatOp::Mul, bits, [r, p].concat(), None);
                }
                r
            }
            (None, Some(bits)) if matches!(to, "s32" | "u32") => {
                let mut a = self.vfp_read(ops, 1, bits)?;
                let fixed = self.fraction(ops, 32, 1)?.is_some();
                if let (true, Some(Operand::Imm(n))) = (fixed, ops.get(2)) {
                    let p = constant(2f64.powi(*n as i32), bits);
                    a = self.fop(FloatOp::Mul, bits, [a, p].concat(), None);
                }
                let mode = base.as_bytes().get(4).map(|&letter| rounding(letter));
                let r = self.float_to_int(&a, bits, mode, to == "s32", false);
                if fixed && bits == 64 {
                    // The result fills the `d` register it came from.
                    let high = if to == "s32" {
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
        if base == "vmsr" || !named(1, "fpscr") {
            return Err(self.error("only `vmrs` from `fpscr` is supported yet"));
        }
        let order = Value::Reg(Reg(FPSCR));
        let flags = self.compared(order);
        if named(0, "apsr_nzcv") {
            self.produce_order(order, flags);
            return Ok(());
        }
        let rt = self.reg(ops, 0)?;
        let r = self.pack_nzcv(flags);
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

    fn vfp_transfer(&mut self, load: bool, ops: &[Operand]) -> Result<()> {
        let v = match ops.first() {
            Some(Operand::Vector(v)) if matches!(v.form, Form::Element(4 | 8, _)) => *v,
            _ => return Err(self.error_at(0, "expected an `s` or `d` register")),
        };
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
        self.move_words(load, &[v], base, offset);
        Ok(())
    }

    // `vld1.32 {d16, d17}, [r1]!`: whole registers, whatever the lane size.
    fn vfp_list(&mut self, load: bool, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2, 3])?;
        let (Some(Operand::List(regs)), Some(Operand::Mem { base, offset, pre })) =
            (ops.first(), ops.get(1))
        else {
            return Err(self.error("expected a register list and an address"));
        };
        let base_reg = match (crate::a64::lower::ops::slot(*base), offset) {
            (Some(r), Offset::Imm(0)) => r,
            _ => return Err(self.error_at(1, "expected an address such as `[r0]`")),
        };
        let bytes: u32 = regs.iter().map(|v| v.bytes() as u32).sum();
        let step = match ops.get(2) {
            Some(Operand::Reg(g)) => Some(self.read(*g)[0]),
            Some(_) => return Err(self.error_at(2, "expected a register")),
            None => pre.then_some(Value::Imm(bytes)),
        };
        self.access = Some(Access {
            base: Some(base_reg),
            index: None,
            offset: 0,
        });
        self.move_words(load, regs, base_reg, 0);
        if let Some(step) = step {
            let new = self.bin(BinOp::Add, Value::Reg(base_reg), step);
            self.write(*base, &[new]);
        }
        Ok(())
    }

    fn vfp_logic(&mut self, base: &str, ops: &[Operand]) -> Result<()> {
        let mut regs = Vec::new();
        for (i, op) in ops.iter().enumerate() {
            match op {
                Operand::Vector(v) if v.bytes() >= 8 => regs.push(*v),
                _ => return Err(self.error_at(i, "expected a `d` or `q` register")),
            }
        }
        let (dst, a, b) = match (base, regs.as_slice()) {
            ("vmvn", &[d, m]) => (d, m, m),
            ("vmvn", _) => return Err(self.error("`vmvn` takes 2 operands")),
            (_, &[d, m]) => (d, d, m),
            (_, &[d, n, m]) => (d, n, m),
            _ => return Err(self.error(format!("`{base}` takes 2 or 3 operands"))),
        };
        if a.bytes() != dst.bytes() || b.bytes() != dst.bytes() {
            return Err(self.error("the registers must be the same size"));
        }
        let (a, mut b) = (self.read_vector(a), self.read_vector(b));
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
    fn move_words(&mut self, load: bool, regs: &[Vreg], base: Reg, offset: i32) {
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
            ".l2d" => self.int_to_float(&[r(0), r(1)], true, 64, true),
            ".ul2d" => self.int_to_float(&[r(0), r(1)], true, 64, false),
            ".l2f" => self.int_to_float(&[r(0), r(1)], true, 32, true),
            ".ul2f" => self.int_to_float(&[r(0), r(1)], true, 32, false),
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

//! Scalar floating point on `h`, `s` and `d` registers, through `Op::Float`. Conversions to integers
//! saturate and give 0 for NaN, as AArch64 does, and `fcmp` sets NZCV from the comparison.

use lasm_ir::{BinOp, Cond as IrCond, Diagnostic, FloatOp, Op, Reg, Value};

use super::flags::Test;
use super::ops::{Lowerer, Words, ZERO};
use super::status::{ALTERNATIVE, FLUSH_HALF, TRACKED};
use super::{FPCR, FPSR};
use crate::a64::parser::{Form, Operand, Vreg};

type Result<T> = std::result::Result<T, Diagnostic>;

pub(crate) const SIGN: u32 = 0x8000_0000;
/// The control word's bits: rounding down, up, toward zero, ties away, and no inexact.
pub(crate) const DOWN: u32 = 1;
pub(crate) const UP: u32 = 2;
pub(crate) const ZERO_WARD: u32 = 3;
pub(crate) const AWAY: u32 = 128;
pub(crate) const NO_INEXACT: u32 = 32;
pub(crate) const DAZ: u32 = 8;
pub(crate) const SIGNALING: u32 = 16;
/// `ArmFloat`'s min and max let a number beat a quiet NaN with this bit.
pub(crate) const NUMBER: u32 = 64;
// AArch32 NEON: denormals are zero, by a result's size before rounding, and NaNs are the default.
pub(crate) const NEON: u32 = 0x400C;

/// Marks a rounding that follows FPCR instead of naming its own; never reaches the runtime.
pub(crate) const CURRENT: u32 = 1 << 31;
/// Not in the word: FPCR.AHP doesn't apply, as in SVE's conversions.
pub(crate) const IEEE: u32 = 1 << 30;
pub(crate) const IE: u32 = 1;
pub(crate) const DE: u32 = 2;
pub(crate) const UE: u32 = 16;

/// The sign, the exponent field and that field's lowest bit, in a float's top word.
pub(crate) fn fields(bits: u8) -> (u32, u32, u32) {
    match bits {
        64 => (SIGN, 0x7FF0_0000, 0x0010_0000),
        32 => (SIGN, 0x7F80_0000, 0x0080_0000),
        _ => (0x8000, 0x7C00, 0x0400),
    }
}

/// `x` as a float of `bits` bits, in words. An f16 has to be zero or a normal number.
pub(crate) fn float_words(x: f64, bits: u8) -> Words {
    if bits == 64 {
        let b = x.to_bits();
        return vec![Value::Imm(b as u32), Value::Imm((b >> 32) as u32)];
    }
    let b = (x as f32).to_bits();
    if bits == 32 {
        return vec![Value::Imm(b)];
    }
    let size = (b & !SIGN) >> 13;
    vec![Value::Imm(b >> 31 << 15 | size.saturating_sub(0x1C000))]
}

fn zeros(bits: u8) -> Words {
    vec![ZERO; (bits as usize / 32).max(1)]
}

impl Lowerer<'_> {
    /// Lowers `mnemonic` if it is a scalar floating-point instruction, and says whether it was.
    pub(crate) fn float(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        match mnemonic {
            "fadd" | "fsub" | "fmul" | "fdiv" | "fnmul" | "fmin" | "fmax" | "fminnm" | "fmaxnm" => {
                self.float_arithmetic(mnemonic, ops)?;
            }
            "fabs" | "fneg" | "fsqrt" => {
                self.float_unary(mnemonic, ops)?;
            }
            "fmadd" | "fmsub" | "fnmadd" | "fnmsub" => {
                self.float_multiply_add(mnemonic, ops)?;
            }
            "fcmp" | "fcmpe" => {
                self.float_compare(mnemonic, ops)?;
            }
            "fccmp" | "fccmpe" => {
                self.float_cond_compare(mnemonic, ops)?;
            }
            "fcsel" => {
                self.float_select(ops)?;
            }
            "fmov" if matches!(ops.get(1), Some(Operand::Float(_))) => {
                self.count(ops, &[2])?;
                let (d, bits) = self.scalar(ops, 0)?;
                let Some(Operand::Float(x)) = ops.get(1) else {
                    unreachable!()
                };
                self.write_vector(d, &float_words(*x, bits));
            }
            "fcvt" => {
                self.float_resize(ops)?;
            }
            "fcvtxn" => {
                self.count(ops, &[2])?;
                let (d, _) = self.scalar(ops, 0)?;
                let a = self.fvalue(ops, 1, 64)?;
                let r = self.narrow_to_odd(a);
                self.write_vector(d, &r);
            }
            "scvtf" | "ucvtf" => {
                self.float_from_int(mnemonic, ops)?;
            }
            "frintn" | "frinta" | "frintm" | "frintp" | "frintz" | "frintx" | "frinti" => {
                self.float_round(mnemonic, ops)?;
            }
            _ => {
                let Some(rest) = mnemonic.strip_prefix("fcvt") else {
                    return Ok(false);
                };
                let mut chars = rest.chars();
                let (Some(mode), Some(sign), None) = (chars.next(), chars.next(), chars.next())
                else {
                    return Ok(false);
                };
                let rounding = match mode {
                    'z' => None,
                    'n' => Some(0),
                    'a' => Some(AWAY),
                    'm' => Some(DOWN),
                    'p' => Some(UP),
                    _ => return Ok(false),
                };
                let signed = match sign {
                    's' => true,
                    'u' => false,
                    _ => return Ok(false),
                };
                self.count(ops, &[2, 3])?;
                let (_, bits) = self.scalar(ops, 1)?;
                let a = self.fvalue(ops, 1, bits)?;
                let limit = self.integer_bits(ops, 0, bits);
                let fraction = self.fraction(ops, limit)?;
                let (a, bits) = self.scaled_up(a, bits, fraction);
                match ops.first() {
                    Some(Operand::Reg(g)) => {
                        let r = self.float_to_int(&a, bits, rounding, signed, g.wide);
                        self.write(*g, &r);
                    }
                    _ => {
                        let (d, to) = self.scalar(ops, 0)?;
                        let r = if to == 16 {
                            self.float_to_half(&a, bits, rounding, signed)
                        } else {
                            self.float_to_int(&a, bits, rounding, signed, to == 64)
                        };
                        self.write_vector(d, &r);
                    }
                }
            }
        }
        Ok(true)
    }

    fn float_arithmetic(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let (d, bits) = self.scalar(ops, 0)?;
        let a = self.fvalue(ops, 1, bits)?;
        let b = self.fvalue(ops, 2, bits)?;
        let (op, control) = match mnemonic {
            "fadd" => (FloatOp::Add, None),
            "fsub" => (FloatOp::Sub, None),
            "fmul" | "fnmul" => (FloatOp::Mul, None),
            "fdiv" => (FloatOp::Div, None),
            "fmin" => (FloatOp::Min, Some(0)),
            "fmax" => (FloatOp::Max, Some(0)),
            "fminnm" => (FloatOp::Min, Some(NUMBER)),
            _ => (FloatOp::Max, Some(NUMBER)),
        };
        let mut r = self.fop(op, bits, [a, b].concat(), control);
        if mnemonic == "fnmul" {
            r = self.negate(&r, bits);
        }
        self.write_vector(d, &r);
        Ok(())
    }

    fn float_unary(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let (d, bits) = self.scalar(ops, 0)?;
        let a = self.fvalue(ops, 1, bits)?;
        let r = match mnemonic {
            "fabs" => {
                let mut r = a.clone();
                let top = r.len() - 1;
                r[top] = self.bin(BinOp::And, a[top], Value::Imm(fields(bits).0 - 1));
                r
            }
            "fneg" => self.negate(&a, bits),
            _ => self.fop(FloatOp::Sqrt, bits, a, None),
        };
        self.write_vector(d, &r);
        Ok(())
    }

    fn float_multiply_add(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[4])?;
        let (d, bits) = self.scalar(ops, 0)?;
        let n = self.fvalue(ops, 1, bits)?;
        let m = self.fvalue(ops, 2, bits)?;
        let a = self.fvalue(ops, 3, bits)?;
        // Bit 0 negates the product, bit 1 the addend.
        let neg = match mnemonic {
            "fmadd" => 0,
            "fmsub" => 1,
            "fnmadd" => 3,
            _ => 2,
        };
        let args = [n, m, a, vec![Value::Imm(neg)]].concat();
        let r = self.fop(FloatOp::Fma, bits, args, None);
        self.write_vector(d, &r);
        Ok(())
    }

    fn float_compare(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let (_, bits) = self.scalar(ops, 0)?;
        let a = self.fvalue(ops, 0, bits)?;
        let b = self.fvalue(ops, 1, bits)?;
        let signaling = (mnemonic == "fcmpe").then_some(SIGNALING);
        let order = self.fop(FloatOp::Compare, bits, [a, b].concat(), signaling)[0];
        let flags = self.compared(order);
        self.produce_order(order, flags);
        Ok(())
    }

    fn float_cond_compare(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[4])?;
        let (_, bits) = self.scalar(ops, 0)?;
        let a = self.fvalue(ops, 0, bits)?;
        let b = self.fvalue(ops, 1, bits)?;
        let nzcv = self.int(ops, 2, 0, 15)? as u32;
        let c = self.cond(ops, 3)?;
        let test = self.test(c);
        let signaling = (mnemonic == "fccmpe").then_some(SIGNALING);
        let order = self.fop(FloatOp::Compare, bits, [a, b].concat(), signaling)[0];
        let compared = self.compared(order);
        let flags = std::array::from_fn(|n| {
            let otherwise = Value::Imm(nzcv >> (3 - n) & 1);
            self.select(test, compared[n], otherwise)
        });
        self.set_nzcv(flags);
        Ok(())
    }

    fn float_select(&mut self, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[4])?;
        let (d, bits) = self.scalar(ops, 0)?;
        let a = self.fvalue(ops, 1, bits)?;
        let b = self.fvalue(ops, 2, bits)?;
        let c = self.cond(ops, 3)?;
        let test = self.test(c);
        let r: Words = a
            .iter()
            .zip(&b)
            .map(|(&x, &y)| self.select(test, x, y))
            .collect();
        self.write_vector(d, &r);
        Ok(())
    }

    fn float_resize(&mut self, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let (d, to) = self.scalar(ops, 0)?;
        let (_, from) = self.scalar(ops, 1)?;
        let a = self.fvalue(ops, 1, from)?;
        let r = match (from, to) {
            (32, 64) => self.fop(FloatOp::Widen, 32, a, None),
            (64, 32) => self.fop(FloatOp::Narrow, 64, a, None),
            (16, 32) => self.fop(FloatOp::Widen, 16, a, None),
            (16, 64) => self.widen_twice(a, None),
            (_, 16) => self.fop(FloatOp::Halve, from, a, None),
            _ => a,
        };
        self.write_vector(d, &r);
        Ok(())
    }

    fn float_from_int(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2, 3])?;
        let (d, bits) = self.scalar(ops, 0)?;
        let limit = self.integer_bits(ops, 1, bits);
        let fraction = self.fraction(ops, limit)?;
        let signed = mnemonic == "scvtf";
        let (x, wide) = match ops.get(1) {
            Some(Operand::Reg(g)) => (self.read(*g), g.wide),
            _ => {
                let (v, from) = self.scalar(ops, 1)?;
                let mut x = self.read_vector(v);
                if from == 16 {
                    x = self.extend(&x, 2, signed, 1);
                }
                (x, from == 64)
            }
        };
        let r = self.fixed_to_float(&x, wide, bits, signed, None, fraction);
        self.write_vector(d, &r);
        Ok(())
    }

    fn float_round(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let (d, bits) = self.scalar(ops, 0)?;
        let a = self.fvalue(ops, 1, bits)?;
        let control = match mnemonic {
            "frintn" => NO_INEXACT,
            "frinti" => NO_INEXACT | CURRENT,
            "frinta" => AWAY | NO_INEXACT,
            "frintm" => DOWN | NO_INEXACT,
            "frintp" => UP | NO_INEXACT,
            "frintz" => ZERO_WARD | NO_INEXACT,
            _ => CURRENT,
        };
        let r = self.fop(FloatOp::Integral, bits, a, Some(control));
        self.write_vector(d, &r);
        Ok(())
    }

    pub(crate) fn scalar(&self, ops: &[Operand], i: usize) -> Result<(Vreg, u8)> {
        match ops.get(i) {
            Some(Operand::Vector(
                v @ Vreg {
                    form: Form::Scalar(bytes @ (2 | 4 | 8)),
                    ..
                },
            )) => Ok((*v, bytes * 8)),
            Some(Operand::Vector(Vreg {
                form: Form::Lanes(..),
                ..
            })) => Err(self.error("vector floating point is not supported yet")),
            _ => Err(self.error_at(i, "expected an `h`, `s` or `d` register")),
        }
    }

    // A float operand of `bits` bits, where `#0.0` is allowed for a comparison.
    pub(crate) fn fvalue(&mut self, ops: &[Operand], i: usize, bits: u8) -> Result<Words> {
        match ops.get(i) {
            Some(Operand::Float(x)) if *x == 0.0 => Ok(zeros(bits)),
            Some(Operand::Imm(0)) => Ok(zeros(bits)),
            Some(Operand::Vector(_)) => {
                let (v, b) = self.scalar(ops, i)?;
                if b != bits {
                    return Err(self.error_at(i, "the registers must be the same size"));
                }
                Ok(self.read_vector(v))
            }
            _ => Err(self.error_at(i, "expected an `h`, `s` or `d` register")),
        }
    }

    /// The result words of `op`; the exceptions it raises go to FPSR if the program reads that.
    pub(crate) fn fop(
        &mut self,
        op: FloatOp,
        bits: u8,
        args: Vec<Value>,
        control: Option<u32>,
    ) -> Words {
        let (words, raised) = self.fop_raised(op, bits, args, control);
        if self.one_nan {
            return match op {
                FloatOp::Add | FloatOp::Sub | FloatOp::Mul | FloatOp::Fma => {
                    self.with_one_nan(&words, bits)
                }
                FloatOp::Narrow => self.with_one_nan(&words, 32),
                _ => words,
            };
        }
        if let Some(raised) = raised {
            self.raise(raised);
        }
        words
    }

    /// As `fop`, with the exceptions left to the caller; `None` without a control word.
    pub(crate) fn fop_raised(
        &mut self,
        op: FloatOp,
        bits: u8,
        mut args: Vec<Value>,
        control: Option<u32>,
    ) -> (Words, Option<Value>) {
        let results = match op {
            FloatOp::Compare | FloatOp::Narrow | FloatOp::Halve | FloatOp::Brain => 1,
            FloatOp::Truncate | FloatOp::Round => 2,
            FloatOp::Widen => bits as usize / 16,
            _ => (bits as usize / 32).max(1),
        };
        let mut dst: Vec<_> = (0..results).map(|_| self.temp()).collect();
        let mut raised = None;
        if let Some(word) = self.control_word(op, bits, control) {
            args.push(word);
            if self.tracks || self.float_mode == 0 {
                let r = self.temp();
                dst.push(r);
                raised = Some(Value::Reg(r));
            }
        }
        let words = dst[..results].iter().map(|&r| Value::Reg(r)).collect();
        self.push(Op::Float {
            op,
            bits,
            dst,
            args,
        });
        (words, raised)
    }

    fn control_word(&mut self, op: FloatOp, bits: u8, control: Option<u32>) -> Option<Value> {
        // Only the exceptions tell `fcmpe` from `fcmp`.
        let named = (control.map(|c| c & !(CURRENT | IEEE)))
            .filter(|_| self.tracks || op != FloatOp::Compare);
        if self.float_mode != 0
            && (self.tracks || !matches!(op, FloatOp::FromInt | FloatOp::Truncate))
        {
            let tracked = if self.tracks { TRACKED } else { 0 };
            let word = Value::Imm(named.unwrap_or(0) | self.float_mode | tracked);
            if self.tracks && (bits == 16 || op == FloatOp::Halve) {
                // NEON's fixed mode leaves these two to FPSCR.
                let own = Value::Reg(Reg(FPCR));
                let own = self.bin(BinOp::And, own, Value::Imm(FLUSH_HALF | ALTERNATIVE));
                return Some(self.bin(BinOp::Or, own, word));
            }
            return Some(word);
        }
        if !self.tracks {
            return named.filter(|_| op != FloatOp::FromInt).map(Value::Imm);
        }
        let mut word = Value::Reg(Reg(FPCR));
        if matches!(
            op,
            FloatOp::Integral | FloatOp::Round | FloatOp::FromInt | FloatOp::Narrow
        ) && control.is_some_and(|c| c & CURRENT == 0)
        {
            word = self.bin(BinOp::And, word, Value::Imm(!ZERO_WARD));
        }
        if control.is_some_and(|c| c & IEEE != 0) {
            word = self.bin(BinOp::And, word, Value::Imm(!ALTERNATIVE));
        }
        Some(match named {
            None | Some(0) => word,
            Some(bits) => self.bin(BinOp::Or, word, Value::Imm(bits)),
        })
    }

    /// The integer `x` over 2^`fraction`, rounded once.
    pub(crate) fn fixed_to_float(
        &mut self,
        x: &[Value],
        wide: bool,
        bits: u8,
        signed: bool,
        rounding: Option<u32>,
        fraction: u8,
    ) -> Words {
        if bits == 16 {
            return self.fixed_to_half(x, wide, signed, rounding, fraction);
        }
        let r = self.int_to_float(x, wide, bits, signed, rounding);
        if fraction == 0 {
            return r;
        }
        // Exact, as the result is far from the smallest normal number.
        let p = float_words(2f64.powi(-i32::from(fraction)), bits);
        self.quietly(|s| s.fop(FloatOp::Mul, bits, [r, p].concat(), None))
    }

    // An f16 is too narrow to scale after the conversion, so the runtime does both at once.
    fn fixed_to_half(
        &mut self,
        x: &[Value],
        wide: bool,
        signed: bool,
        rounding: Option<u32>,
        fraction: u8,
    ) -> Words {
        let shape = |intbits: u32, fraction: u8| Value::Imm(intbits + 256 * u32::from(fraction));
        let args = if !wide {
            vec![x[0], ZERO, shape(if signed { 32 } else { 64 }, fraction)]
        } else if signed {
            vec![x[0], x[1], shape(64, fraction)]
        } else {
            let (big, lo, hi) = self.below_2_63(x);
            let less = shape(64, fraction.saturating_sub(1));
            let shape = self.select(big, less, shape(64, fraction));
            vec![lo, hi, shape]
        };
        self.fop(FloatOp::FromInt, 16, args, rounding)
    }

    /// `x * 2^fraction` to convert to an integer, with its width: an f16 becomes an f32. An
    /// overflow is left to the conversion that follows.
    pub(crate) fn scaled_up(&mut self, x: Words, bits: u8, fraction: u8) -> (Words, u8) {
        let (x, bits) = if bits == 16 {
            // This bit asks for the value alone: FZ16 flushes it, and AHP doesn't apply.
            let control = Some(NO_INEXACT);
            (self.fop_raised(FloatOp::Widen, 16, x, control).0, 32)
        } else {
            (x, bits)
        };
        if fraction == 0 {
            return (x, bits);
        }
        let p = float_words(2f64.powi(i32::from(fraction)), bits);
        let (r, raised) = self.fop_raised(FloatOp::Mul, bits, [x, p].concat(), None);
        if let Some(raised) = raised.filter(|_| self.tracks) {
            let kept = self.bin(BinOp::And, raised, Value::Imm(IE | DE));
            self.raise(kept);
        }
        (r, bits)
    }

    /// f16 to f64, where only the first step can raise anything.
    pub(crate) fn widen_twice(&mut self, a: Words, control: Option<u32>) -> Words {
        let single = self.fop(FloatOp::Widen, 16, a, control);
        self.quietly(|s| s.fop(FloatOp::Widen, 32, single, None))
    }

    // How wide operand `i`, a conversion's integer, is: a general register's own size.
    fn integer_bits(&self, ops: &[Operand], i: usize, bits: u8) -> u8 {
        match ops.get(i) {
            Some(Operand::Reg(g)) => 32 << g.wide as u8,
            _ => bits,
        }
    }

    /// `fcvtxn`: toward zero, with the last bit set if anything was dropped.
    pub(crate) fn narrow_to_odd(&mut self, a: Words) -> Words {
        let (r, raised) = self.fop_raised(FloatOp::Narrow, 64, a, Some(ZERO_WARD));
        let raised = raised.unwrap_or(ZERO);
        self.raise(raised);
        let inexact = self.bin(BinOp::Srl, raised, Value::Imm(5));
        vec![self.bin(BinOp::Or, r[0], inexact)]
    }

    /// A fixed-point conversion's `#fbits`, or 0 without one.
    pub(crate) fn fraction(&self, ops: &[Operand], limit: u8) -> Result<u8> {
        match ops.get(2) {
            Some(_) => Ok(self.int(ops, 2, 1, limit as i64)? as u8),
            None => Ok(0),
        }
    }

    pub(crate) fn negate(&mut self, a: &[Value], bits: u8) -> Words {
        let mut r = a.to_vec();
        let top = r.len() - 1;
        r[top] = self.bin(BinOp::Xor, a[top], Value::Imm(fields(bits).0));
        r
    }

    // NZCV from a comparison's order: greater 0010, less 1000, equal 0110, unordered 0011.
    pub(crate) fn compared(&mut self, order: Value) -> [Value; 4] {
        let n = self.set(IrCond::Eq, order, Value::Imm(1));
        let z = self.set(IrCond::Eq, order, Value::Imm(2));
        let c = self.set(IrCond::Ne, order, Value::Imm(1));
        let v = self.set(IrCond::Eq, order, Value::Imm(3));
        [n, z, c, v]
    }

    /// `rounding` is only what a program that sets FPCR can tell apart; `None` follows it.
    pub(crate) fn int_to_float(
        &mut self,
        x: &[Value],
        wide: bool,
        bits: u8,
        signed: bool,
        rounding: Option<u32>,
    ) -> Words {
        if !wide {
            let intbits = if signed { 32 } else { 64 };
            let args = vec![x[0], ZERO, Value::Imm(intbits)];
            return self.fop(FloatOp::FromInt, bits, args, rounding);
        }
        let (lo, hi) = (x[0], x[1]);
        if signed {
            let args = vec![lo, hi, Value::Imm(64)];
            return self.fop(FloatOp::FromInt, bits, args, rounding);
        }
        // Above 2^63, convert half, then double it.
        let (big, arg_lo, arg_hi) = self.below_2_63(x);
        let args = vec![arg_lo, arg_hi, Value::Imm(64)];
        let r = self.fop(FloatOp::FromInt, bits, args, rounding);
        let twice = [r.clone(), r.clone()].concat();
        let doubled = self.quietly(|s| s.fop(FloatOp::Add, bits, twice, None));
        (r.iter().zip(&doubled))
            .map(|(&one, &two)| self.select(big, two, one))
            .collect()
    }

    // `x`, halved from 2^63 up with the dropped bit kept as a sticky bit, and the test for that.
    fn below_2_63(&mut self, x: &[Value]) -> (Test, Value, Value) {
        let (lo, hi) = (x[0], x[1]);
        let big = (IrCond::Lt, hi, ZERO);
        let down = self.bin(BinOp::Srl, lo, Value::Imm(1));
        let carried = self.bin(BinOp::Sll, hi, Value::Imm(31));
        let sticky = self.bin(BinOp::And, lo, Value::Imm(1));
        let half = self.bin(BinOp::Or, down, carried);
        let half_lo = self.bin(BinOp::Or, half, sticky);
        let half_hi = self.bin(BinOp::Srl, hi, Value::Imm(1));
        let arg_lo = self.select(big, half_lo, lo);
        let arg_hi = self.select(big, half_hi, hi);
        (big, arg_lo, arg_hi)
    }

    // Rounds `a` to an integer and saturates it to the register; NaN gives 0.
    pub(crate) fn float_to_int(
        &mut self,
        a: &[Value],
        bits: u8,
        rounding: Option<u32>,
        signed: bool,
        wide: bool,
    ) -> Words {
        let op = if rounding.is_some() {
            FloatOp::Round
        } else {
            FloatOp::Truncate
        };
        let round = |this: &mut Self, x: Words| -> (Words, Value) {
            let args = [x, vec![Value::Imm(64)]].concat();
            let (r, raised) = this.fop_raised(op, bits, args, rounding);
            (r, raised.unwrap_or(ZERO))
        };
        let (t, raised) = round(self, a.to_vec());
        let (lo, hi) = (t[0], t[1]);
        let against_zero = [a.to_vec(), zeros(bits)].concat();
        let order = self.quietly(|s| s.fop(FloatOp::Compare, bits, against_zero, None))[0];
        let greater = (IrCond::Eq, order, ZERO);
        let less = (IrCond::Eq, order, Value::Imm(1));
        match (signed, wide) {
            (true, false) => {
                let fits = self.bin(BinOp::Sra, lo, Value::Imm(31));
                let high = self.select(greater, Value::Imm(SIGN - 1), ZERO);
                let saturated = self.select(less, Value::Imm(SIGN), high);
                let fits = (IrCond::Eq, hi, fits);
                self.raise_if(fits, raised);
                vec![self.select(fits, lo, saturated)]
            }
            (false, false) => {
                let saturated = self.select(greater, Value::Imm(u32::MAX), ZERO);
                let fits = (IrCond::Eq, hi, ZERO);
                self.raise_if(fits, raised);
                vec![self.select(fits, lo, saturated)]
            }
            (true, true) => {
                self.raise(raised);
                let flipped = self.bin(BinOp::Xor, hi, Value::Imm(SIGN));
                let indefinite = (IrCond::Eq, self.bin(BinOp::Or, flipped, lo), ZERO);
                let sat_lo = self.select(greater, Value::Imm(u32::MAX), ZERO);
                let below = self.select(less, Value::Imm(SIGN), ZERO);
                let sat_hi = self.select(greater, Value::Imm(SIGN - 1), below);
                vec![
                    self.select(indefinite, sat_lo, lo),
                    self.select(indefinite, sat_hi, hi),
                ]
            }
            (false, true) => {
                // From 2^63 up, round `a - 2^63`, which is exact there, and set the top bit.
                let limit = float_words(2f64.powi(63), bits);
                let args = [a.to_vec(), limit].concat();
                let above = self.quietly(|s| s.fop(FloatOp::Compare, bits, args.clone(), None))[0];
                let shifted = self.quietly(|s| s.fop(FloatOp::Sub, bits, args, None));
                let (t2, raised2) = round(self, shifted);
                let flipped = self.bin(BinOp::Xor, t2[1], Value::Imm(SIGN));
                let overflow = (IrCond::Eq, t2[1], Value::Imm(SIGN));
                let big_lo = self.select(overflow, Value::Imm(u32::MAX), t2[0]);
                let big_hi = self.select(overflow, Value::Imm(u32::MAX), flipped);
                // `above` is 0 or 2 from 2^63 up; `order` 0 or 2 for a positive value or zero.
                let high = self.bin(BinOp::And, above, Value::Imm(1));
                let big = (IrCond::Eq, high, ZERO);
                let positive = self.bin(BinOp::And, order, Value::Imm(1));
                let keep = (IrCond::Eq, positive, ZERO);
                if self.tracks {
                    // Below zero, only what rounds to zero fits.
                    let left = self.bin(BinOp::Or, lo, hi);
                    let below = self.select((IrCond::Eq, left, ZERO), raised, Value::Imm(IE));
                    let small = self.select(keep, raised, below);
                    let raised = self.select(big, raised2, small);
                    self.raise(raised);
                }
                let small_lo = self.select(keep, lo, ZERO);
                let small_hi = self.select(keep, hi, ZERO);
                vec![
                    self.select(big, big_lo, small_lo),
                    self.select(big, big_hi, small_hi),
                ]
            }
        }
    }

    /// As `float_to_int` for a 16-bit result, extended to a word.
    pub(crate) fn float_to_half(
        &mut self,
        a: &[Value],
        bits: u8,
        rounding: Option<u32>,
        signed: bool,
    ) -> Words {
        let before = Value::Reg(Reg(FPSR));
        let before = self.tracks.then(|| {
            let held = self.temp();
            self.mov(held, before);
            Value::Reg(held)
        });
        let r = self.float_to_int(a, bits, rounding, signed, false)[0];
        let kept = if signed {
            self.clamp(r, -0x8000, 0x7FFF)
        } else {
            let top = Value::Imm(0xFFFF);
            self.select((IrCond::Gtu, r, top), top, r)
        };
        if let Some(before) = before {
            let invalid = self.counted_flags(Value::Imm(IE));
            let invalid = self.bin(BinOp::Or, before, invalid);
            let all = self.select((IrCond::Eq, kept, r), Value::Reg(Reg(FPSR)), invalid);
            self.mov(Reg(FPSR), all);
        }
        vec![kept]
    }

    // A conversion's exceptions: its own if the result fits, else only invalid.
    fn raise_if(&mut self, fits: Test, raised: Value) {
        if self.tracks {
            let raised = self.select(fits, raised, Value::Imm(IE));
            self.raise(raised);
        }
    }
}

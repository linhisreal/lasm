//! Scalar floating point on `s` and `d` registers, through `Op::Float`. Conversions to integers
//! saturate and give 0 for NaN, as AArch64 does, and `fcmp` sets NZCV from the comparison.

use lasm_ir::{BinOp, Cond as IrCond, Diagnostic, FloatOp, Op, Value};

use super::ops::{Lowerer, Words, ZERO};
use crate::a64::parser::{Form, Operand, Vreg};

type Result<T> = std::result::Result<T, Diagnostic>;

pub(crate) const SIGN: u32 = 0x8000_0000;
/// The control word's bits: rounding down, up, toward zero, ties away, and no inexact.
pub(crate) const DOWN: u32 = 1;
pub(crate) const UP: u32 = 2;
pub(crate) const ZERO_WARD: u32 = 3;
pub(crate) const AWAY: u32 = 128;
pub(crate) const NO_INEXACT: u32 = 32;
const SIGNALING: u32 = 16;
/// `ArmFloat`'s min and max let a number beat a quiet NaN with this bit.
pub(crate) const NUMBER: u32 = 64;
// AArch32 NEON: denormals are zero, by a result's size before rounding, and NaNs are the default.
pub(crate) const NEON: u32 = 0x400C;

/// 2^63 as a float of `bits` bits, in words.
fn two_63(bits: u8) -> Words {
    if bits == 64 {
        vec![ZERO, Value::Imm(0x43E0_0000)]
    } else {
        vec![Value::Imm(0x5F00_0000)]
    }
}

fn zeros(bits: u8) -> Words {
    vec![ZERO; bits as usize / 32]
}

impl Lowerer<'_> {
    /// Lowers `mnemonic` if it is a scalar floating-point instruction, and says whether it was.
    pub(crate) fn float(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        match mnemonic {
            "fadd" | "fsub" | "fmul" | "fdiv" | "fnmul" | "fmin" | "fmax" | "fminnm" | "fmaxnm" => {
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
                    r = self.negate(&r);
                }
                self.write_vector(d, &r);
            }
            "fabs" | "fneg" | "fsqrt" => {
                self.count(ops, &[2])?;
                let (d, bits) = self.scalar(ops, 0)?;
                let a = self.fvalue(ops, 1, bits)?;
                let r = match mnemonic {
                    "fabs" => {
                        let mut r = a.clone();
                        let top = r.len() - 1;
                        r[top] = self.bin(BinOp::And, a[top], Value::Imm(!SIGN));
                        r
                    }
                    "fneg" => self.negate(&a),
                    _ => self.fop(FloatOp::Sqrt, bits, a, None),
                };
                self.write_vector(d, &r);
            }
            "fmadd" | "fmsub" | "fnmadd" | "fnmsub" => {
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
            }
            "fcmp" | "fcmpe" => {
                self.count(ops, &[2])?;
                let (_, bits) = self.scalar(ops, 0)?;
                let a = self.fvalue(ops, 0, bits)?;
                let b = self.fvalue(ops, 1, bits)?;
                let signaling = (mnemonic == "fcmpe").then_some(SIGNALING);
                let order = self.fop(FloatOp::Compare, bits, [a, b].concat(), signaling)[0];
                let flags = self.compared(order);
                self.produce_order(order, flags);
            }
            "fccmp" | "fccmpe" => {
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
            }
            "fcsel" => {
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
            }
            "fmov" if matches!(ops.get(1), Some(Operand::Float(_))) => {
                self.count(ops, &[2])?;
                let (d, bits) = self.scalar(ops, 0)?;
                let Some(Operand::Float(x)) = ops.get(1) else {
                    unreachable!()
                };
                let words = if bits == 64 {
                    let b = x.to_bits();
                    vec![Value::Imm(b as u32), Value::Imm((b >> 32) as u32)]
                } else {
                    vec![Value::Imm((*x as f32).to_bits())]
                };
                self.write_vector(d, &words);
            }
            "fcvt" => {
                self.count(ops, &[2])?;
                let (d, to) = self.scalar(ops, 0)?;
                let (_, from) = self.scalar(ops, 1)?;
                let a = self.fvalue(ops, 1, from)?;
                let r = match (from, to) {
                    (32, 64) => self.fop(FloatOp::Widen, 32, a, None),
                    (64, 32) => self.fop(FloatOp::Narrow, 64, a, None),
                    _ => a,
                };
                self.write_vector(d, &r);
            }
            "scvtf" | "ucvtf" => {
                self.count(ops, &[2, 3])?;
                let (d, bits) = self.scalar(ops, 0)?;
                let scale = self.fraction(ops, bits, -1)?;
                let (x, wide) = match ops.get(1) {
                    Some(Operand::Reg(g)) => (self.read(*g), g.wide),
                    _ => {
                        let (v, from) = self.scalar(ops, 1)?;
                        (self.read_vector(v), from == 64)
                    }
                };
                let mut r = self.int_to_float(&x, wide, bits, mnemonic == "scvtf");
                if let Some(p) = scale {
                    r = self.fop(FloatOp::Mul, bits, [r, p].concat(), None);
                }
                self.write_vector(d, &r);
            }
            "frintn" | "frinta" | "frintm" | "frintp" | "frintz" | "frintx" | "frinti" => {
                self.count(ops, &[2])?;
                let (d, bits) = self.scalar(ops, 0)?;
                let a = self.fvalue(ops, 1, bits)?;
                let control = match mnemonic {
                    "frintn" | "frinti" => NO_INEXACT,
                    "frinta" => AWAY | NO_INEXACT,
                    "frintm" => DOWN | NO_INEXACT,
                    "frintp" => UP | NO_INEXACT,
                    "frintz" => ZERO_WARD | NO_INEXACT,
                    _ => 0,
                };
                let r = self.fop(FloatOp::Integral, bits, a, Some(control));
                self.write_vector(d, &r);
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
                let mut a = self.fvalue(ops, 1, bits)?;
                if let Some(p) = self.fraction(ops, bits, 1)? {
                    a = self.fop(FloatOp::Mul, bits, [a, p].concat(), None);
                }
                match ops.first() {
                    Some(Operand::Reg(g)) => {
                        let r = self.float_to_int(&a, bits, rounding, signed, g.wide);
                        self.write(*g, &r);
                    }
                    _ => {
                        let (d, to) = self.scalar(ops, 0)?;
                        let r = self.float_to_int(&a, bits, rounding, signed, to == 64);
                        self.write_vector(d, &r);
                    }
                }
            }
        }
        Ok(true)
    }

    fn scalar(&self, ops: &[Operand], i: usize) -> Result<(Vreg, u8)> {
        match ops.get(i) {
            Some(Operand::Vector(
                v @ Vreg {
                    form: Form::Scalar(bytes @ (4 | 8)),
                    ..
                },
            )) => Ok((*v, bytes * 8)),
            Some(Operand::Vector(Vreg {
                form: Form::Lanes(..),
                ..
            })) => Err(self.error("vector floating point is not supported yet")),
            Some(Operand::Vector(Vreg {
                form: Form::Scalar(2),
                ..
            })) => Err(self.error_at(i, "half precision is not supported yet")),
            _ => Err(self.error_at(i, "expected an `s` or `d` register")),
        }
    }

    // A float operand of `bits` bits, where `#0.0` is allowed for a comparison.
    fn fvalue(&mut self, ops: &[Operand], i: usize, bits: u8) -> Result<Words> {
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
            _ => Err(self.error_at(i, "expected an `s` or `d` register")),
        }
    }

    /// The result words of `op`; a control word adds its raised exceptions, which are dropped.
    pub(crate) fn fop(
        &mut self,
        op: FloatOp,
        bits: u8,
        mut args: Vec<Value>,
        control: Option<u32>,
    ) -> Words {
        let results = match op {
            FloatOp::Compare | FloatOp::Narrow => 1,
            FloatOp::Truncate | FloatOp::Round | FloatOp::Widen => 2,
            _ => bits as usize / 32,
        };
        let mut dst: Vec<_> = (0..results).map(|_| self.temp()).collect();
        if self.float_mode != 0 && !matches!(op, FloatOp::FromInt | FloatOp::Truncate) {
            args.push(Value::Imm(control.unwrap_or(0) | self.float_mode));
        } else if let Some(word) = control {
            args.push(Value::Imm(word));
            dst.push(self.temp());
        }
        let words = dst[..results].iter().map(|&r| Value::Reg(r)).collect();
        self.push(Op::Float {
            op,
            bits,
            dst,
            args,
        });
        words
    }

    /// For a fixed-point conversion's `#fbits`, 2^(sign * fbits) as a float of `bits` bits.
    pub(crate) fn fraction(&self, ops: &[Operand], bits: u8, sign: i32) -> Result<Option<Words>> {
        let Some(_) = ops.get(2) else {
            return Ok(None);
        };
        let n = self.int(ops, 2, 1, bits as i64)? as i32 * sign;
        let x = 2f64.powi(n);
        Ok(Some(if bits == 64 {
            let b = x.to_bits();
            vec![Value::Imm(b as u32), Value::Imm((b >> 32) as u32)]
        } else {
            vec![Value::Imm((x as f32).to_bits())]
        }))
    }

    pub(crate) fn negate(&mut self, a: &[Value]) -> Words {
        let mut r = a.to_vec();
        let top = r.len() - 1;
        r[top] = self.bin(BinOp::Xor, a[top], Value::Imm(SIGN));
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

    pub(crate) fn int_to_float(
        &mut self,
        x: &[Value],
        wide: bool,
        bits: u8,
        signed: bool,
    ) -> Words {
        if !wide {
            let intbits = if signed { 32 } else { 64 };
            let args = vec![x[0], ZERO, Value::Imm(intbits)];
            return self.fop(FloatOp::FromInt, bits, args, None);
        }
        let (lo, hi) = (x[0], x[1]);
        if signed {
            let args = vec![lo, hi, Value::Imm(64)];
            return self.fop(FloatOp::FromInt, bits, args, None);
        }
        // Above 2^63, convert half with the dropped bit kept as a sticky bit, then double it.
        let big = (IrCond::Lt, hi, ZERO);
        let down = self.bin(BinOp::Srl, lo, Value::Imm(1));
        let carried = self.bin(BinOp::Sll, hi, Value::Imm(31));
        let sticky = self.bin(BinOp::And, lo, Value::Imm(1));
        let half = self.bin(BinOp::Or, down, carried);
        let half_lo = self.bin(BinOp::Or, half, sticky);
        let half_hi = self.bin(BinOp::Srl, hi, Value::Imm(1));
        let arg_lo = self.select(big, half_lo, lo);
        let arg_hi = self.select(big, half_hi, hi);
        let args = vec![arg_lo, arg_hi, Value::Imm(64)];
        let r = self.fop(FloatOp::FromInt, bits, args, None);
        let doubled = self.fop(FloatOp::Add, bits, [r.clone(), r.clone()].concat(), None);
        (r.iter().zip(&doubled))
            .map(|(&one, &two)| self.select(big, two, one))
            .collect()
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
        let round = |this: &mut Self, x: Words| -> Words {
            let args = [x, vec![Value::Imm(64)]].concat();
            this.fop(op, bits, args, rounding)
        };
        let t = round(self, a.to_vec());
        let (lo, hi) = (t[0], t[1]);
        let order = self.fop(
            FloatOp::Compare,
            bits,
            [a.to_vec(), zeros(bits)].concat(),
            None,
        )[0];
        let greater = (IrCond::Eq, order, ZERO);
        let less = (IrCond::Eq, order, Value::Imm(1));
        match (signed, wide) {
            (true, false) => {
                let fits = self.bin(BinOp::Sra, lo, Value::Imm(31));
                let high = self.select(greater, Value::Imm(SIGN - 1), ZERO);
                let saturated = self.select(less, Value::Imm(SIGN), high);
                vec![self.select((IrCond::Eq, hi, fits), lo, saturated)]
            }
            (false, false) => {
                let saturated = self.select(greater, Value::Imm(u32::MAX), ZERO);
                vec![self.select((IrCond::Eq, hi, ZERO), lo, saturated)]
            }
            (true, true) => {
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
                let limit = two_63(bits);
                let above = self.fop(
                    FloatOp::Compare,
                    bits,
                    [a.to_vec(), limit.clone()].concat(),
                    None,
                )[0];
                let shifted = self.fop(FloatOp::Sub, bits, [a.to_vec(), limit].concat(), None);
                let t2 = round(self, shifted);
                let flipped = self.bin(BinOp::Xor, t2[1], Value::Imm(SIGN));
                let overflow = (IrCond::Eq, t2[1], Value::Imm(SIGN));
                let big_lo = self.select(overflow, Value::Imm(u32::MAX), t2[0]);
                let big_hi = self.select(overflow, Value::Imm(u32::MAX), flipped);
                // `above` is 0 or 2 from 2^63 up; `order` 0 or 2 for a positive value or zero.
                let high = self.bin(BinOp::And, above, Value::Imm(1));
                let big = (IrCond::Eq, high, ZERO);
                let positive = self.bin(BinOp::And, order, Value::Imm(1));
                let keep = (IrCond::Eq, positive, ZERO);
                let small_lo = self.select(keep, lo, ZERO);
                let small_hi = self.select(keep, hi, ZERO);
                vec![
                    self.select(big, big_lo, small_lo),
                    self.select(big, big_hi, small_hi),
                ]
            }
        }
    }
}

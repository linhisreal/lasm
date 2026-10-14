//! NEON floating point.

use lasm_ir::{BinOp, Cond as IrCond, FloatOp, Value};

use super::super::float::{
    AWAY, CURRENT, DOWN, NO_INEXACT, NUMBER, SIGN, SIGNALING, UP, ZERO_WARD, fields,
};
use super::super::ops::{Lowerer, Words, ZERO};
use super::{Result, Shape, Source, whole};
use crate::a64::parser::{Operand, Vreg};

fn control(m: &str) -> Option<u32> {
    match m {
        "fmax" | "fmin" | "fmaxp" | "fminp" | "fmaxv" | "fminv" => Some(0),
        "fmaxnm" | "fminnm" | "fmaxnmp" | "fminnmp" | "fmaxnmv" | "fminnmv" => Some(NUMBER),
        _ => None,
    }
}

fn op_of(m: &str) -> FloatOp {
    match m {
        "fadd" | "faddp" | "faddv" => FloatOp::Add,
        "fsub" | "fabd" => FloatOp::Sub,
        "fmul" => FloatOp::Mul,
        "fdiv" => FloatOp::Div,
        m if m.starts_with("fmax") => FloatOp::Max,
        _ => FloatOp::Min,
    }
}

impl Lowerer<'_> {
    /// The f32 `z` plus or minus the product of the f16 `x` and `y`, rounded once.
    pub(crate) fn multiply_add_halves(
        &mut self,
        x: Words,
        y: Words,
        z: Words,
        minus: bool,
    ) -> Words {
        // Unlike in a conversion, FZ16 counts and AHP doesn't.
        let control = self.tracks.then_some(NO_INEXACT);
        let [x, y] = [x, y].map(|half| {
            let wide = self.fop(FloatOp::Widen, 16, half.clone(), control)[0];
            if self.float_mode != 0 || self.one_nan {
                return vec![wide];
            }
            // A signaling NaN stays one, so it wins over the quiet ones among the operands.
            let size = self.bin(BinOp::And, half[0], Value::Imm(0x7FFF));
            let past = self.bin(BinOp::Sub, size, Value::Imm(0x7C01));
            let signaling = self.set(IrCond::Ltu, past, Value::Imm(0x1FF));
            let loud = self.bin(BinOp::Xor, wide, Value::Imm(1 << 22));
            // With FPCR.DN `wide` has lost the payload, and without one it would be infinity.
            let payload = self.bin(BinOp::And, half[0], Value::Imm(0x1FF));
            let payload = self.bin(BinOp::Sll, payload, Value::Imm(13));
            let loud = self.bin(BinOp::Or, loud, payload);
            vec![self.select((IrCond::Ne, signaling, ZERO), loud, wide)]
        });
        let args = [x, y, z, vec![Value::Imm(minus.into())]].concat();
        self.fop(FloatOp::Fma, 32, args, None)
    }

    /// The sum, larger or smaller of two floats, as `faddv` or `fmaxnmp` takes it.
    pub(crate) fn combine_floats(&mut self, m: &str, x: &[Value], y: &[Value], bits: u8) -> Words {
        self.fop(op_of(m), bits, [x, y].concat(), control(m))
    }

    fn float_lanes(&self, shape: Shape, i: usize) -> Result<()> {
        if matches!(shape.lane, 2 | 4 | 8) {
            Ok(())
        } else {
            Err(self.error_at(i, "expected `h`, `s` or `d` lanes"))
        }
    }

    pub(super) fn float_vector(
        &mut self,
        mnemonic: &str,
        high: bool,
        ops: &[Operand],
    ) -> Result<bool> {
        let (d, shape) = self.arranged(ops, 0)?;
        let bits = shape.bits() as u8;
        let words = (shape.lane as usize / 4).max(1);
        match mnemonic {
            "fadd" | "fsub" | "fmul" | "fdiv" | "fmax" | "fmin" | "fmaxnm" | "fminnm" | "fabd"
            | "fmulx" | "fmla" | "fmls" | "fcmeq" | "fcmgt" | "fcmge" | "fcmle" | "fcmlt"
            | "facge" | "facgt" => {
                self.float_lanes_of_two(mnemonic, d, shape, ops)?;
            }
            "fmlal" | "fmlsl" => {
                self.float_multiply_long(mnemonic, high, d, shape, ops)?;
            }
            "faddp" | "fmaxp" | "fminp" | "fmaxnmp" | "fminnmp" => {
                self.float_pairs(mnemonic, d, shape, ops)?;
            }
            "fmaxv" | "fminv" | "fmaxnmv" | "fminnmv" => {
                self.float_across(mnemonic, d, bits, ops)?;
            }
            "fneg" | "fabs" => {
                self.float_signs(mnemonic, d, shape, ops)?;
            }
            "fsqrt" | "frintn" | "frinta" | "frintm" | "frintp" | "frintz" | "frintx"
            | "frinti" => {
                self.float_rounds(mnemonic, d, shape, ops)?;
            }
            "scvtf" | "ucvtf" => {
                self.floats_from_ints(mnemonic, d, shape, ops)?;
            }
            "fcvtl" => {
                self.float_lengthen(high, d, shape, ops)?;
            }
            "fcvtn" | "fcvtxn" => {
                self.float_narrow(mnemonic, high, d, shape, ops)?;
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
                self.float_lanes(shape, 0)?;
                let a = self.operand(ops, 1, shape)?;
                let fraction = self.fraction(ops, bits)?;
                let r = self.build(shape, |s, k| {
                    let x = s.lane(&a, shape.lane, k, false);
                    let (x, bits) = s.scaled_up(x, bits, fraction);
                    if shape.lane == 2 {
                        s.float_to_half(&x, bits, rounding, signed)
                    } else {
                        s.float_to_int(&x, bits, rounding, signed, words == 2)
                    }
                });
                self.write_vector(d, &r);
            }
        }
        Ok(true)
    }

    fn float_lanes_of_two(
        &mut self,
        mnemonic: &str,
        d: Vreg,
        shape: Shape,
        ops: &[Operand],
    ) -> Result<()> {
        let bits = shape.bits() as u8;
        let words = (shape.lane as usize / 4).max(1);

        self.count(ops, &[3])?;
        self.float_lanes(shape, 0)?;
        let a = self.operand(ops, 1, shape)?;
        let b = self.operand(ops, 2, shape)?;
        let acc = Source::Lanes(whole(d));
        let r = self.build(shape, |s, k| {
            let x = s.lane(&a, shape.lane, k, false);
            let y = s.lane(&b, shape.lane, k, false);
            match mnemonic {
                "fmla" | "fmls" => {
                    let z = s.lane(&acc, shape.lane, k, false);
                    let neg = Value::Imm((mnemonic == "fmls") as u32);
                    let args = [x, y, z, vec![neg]].concat();
                    s.fop(FloatOp::Fma, bits, args, None)
                }
                "fcmeq" | "fcmgt" | "fcmge" | "fcmle" | "fcmlt" | "facge" | "facgt" => {
                    let (x, y) = if mnemonic.starts_with("fac") {
                        (s.magnitude(&x, bits), s.magnitude(&y, bits))
                    } else {
                        (x, y)
                    };
                    let control = (mnemonic != "fcmeq").then_some(SIGNALING);
                    let order = s.fop(FloatOp::Compare, bits, [x, y].concat(), control)[0];
                    let test = match mnemonic {
                        "fcmeq" => (IrCond::Eq, order, Value::Imm(2)),
                        "fcmgt" | "facgt" => (IrCond::Eq, order, ZERO),
                        "fcmlt" => (IrCond::Eq, order, Value::Imm(1)),
                        "fcmle" => {
                            let o = s.bin(BinOp::Sub, order, Value::Imm(1));
                            (IrCond::Ltu, o, Value::Imm(2))
                        }
                        _ => {
                            let o = s.bin(BinOp::And, order, Value::Imm(1));
                            (IrCond::Eq, o, ZERO)
                        }
                    };
                    s.ones(test, words)
                }
                "fmulx" => s.multiply_extended(&x, &y, bits),
                _ => {
                    let r = s.fop(op_of(mnemonic), bits, [x, y].concat(), control(mnemonic));
                    if mnemonic == "fabd" {
                        s.magnitude(&r, bits)
                    } else {
                        r
                    }
                }
            }
        });
        self.write_vector(d, &r);
        Ok(())
    }

    fn float_multiply_long(
        &mut self,
        mnemonic: &str,
        high: bool,
        d: Vreg,
        shape: Shape,
        ops: &[Operand],
    ) -> Result<()> {
        self.count(ops, &[3])?;
        let half = shape.half();
        if shape.lane != 4 || self.arranged(ops, 1)?.1 != half {
            return Err(self.error_at(1, "the lanes must be half the result's"));
        }
        let a = self.operand(ops, 1, half)?;
        let b = self.operand(ops, 2, half)?;
        let acc = Source::Lanes(whole(d));
        let offset = if high { shape.count } else { 0 };
        let r = self.build(shape, |s, k| {
            let x = s.lane(&a, half.lane, offset + k, false);
            let y = s.lane(&b, half.lane, offset + k, false);
            let z = s.lane(&acc, shape.lane, k, false);
            s.multiply_add_halves(x, y, z, mnemonic == "fmlsl")
        });
        self.write_vector(d, &r);
        Ok(())
    }

    fn float_pairs(
        &mut self,
        mnemonic: &str,
        d: Vreg,
        shape: Shape,
        ops: &[Operand],
    ) -> Result<()> {
        let bits = shape.bits() as u8;

        if ops.len() == 2 {
            let (n, from) = self.arranged(ops, 1)?;
            let a = whole(n);
            let x = self.get(&a, from.lane, 0, false);
            let y = self.get(&a, from.lane, 1, false);
            let r = self.fop(op_of(mnemonic), bits, [x, y].concat(), control(mnemonic));
            self.write_vector(d, &r);
            return Ok(());
        }
        self.count(ops, &[3])?;
        self.float_lanes(shape, 0)?;
        let a = self.operand(ops, 1, shape)?;
        let b = self.operand(ops, 2, shape)?;
        let half = shape.count / 2;
        let r = self.build(shape, |s, k| {
            let (src, i) = if k < half {
                (&a, 2 * k)
            } else {
                (&b, 2 * (k - half))
            };
            let x = s.lane(src, shape.lane, i, false);
            let y = s.lane(src, shape.lane, i + 1, false);
            s.fop(op_of(mnemonic), bits, [x, y].concat(), control(mnemonic))
        });
        self.write_vector(d, &r);
        Ok(())
    }

    fn float_across(&mut self, mnemonic: &str, d: Vreg, bits: u8, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let (n, from) = self.arranged(ops, 1)?;
        if !matches!((from.count, from.lane), (4, 4) | (4 | 8, 2)) {
            return Err(self.error_at(1, "expected `.4h`, `.8h` or `.4s` lanes"));
        }
        let a = whole(n);
        let mut lanes: Vec<Words> = (0..from.count)
            .map(|k| self.get(&a, from.lane, k, false))
            .collect();
        while lanes.len() > 1 {
            lanes = (lanes.chunks(2))
                .map(|pair| self.fop(op_of(mnemonic), bits, pair.concat(), control(mnemonic)))
                .collect();
        }
        self.write_vector(d, &lanes[0]);
        Ok(())
    }

    fn float_signs(
        &mut self,
        mnemonic: &str,
        d: Vreg,
        shape: Shape,
        ops: &[Operand],
    ) -> Result<()> {
        let words = (shape.lane as usize / 4).max(1);

        self.count(ops, &[2])?;
        self.float_lanes(shape, 0)?;
        let (n, _) = self.arranged(ops, 1)?;
        let src = self.read_vector(n);
        let sign = if shape.lane == 2 { 0x8000_8000 } else { SIGN };
        let r = src
            .iter()
            .enumerate()
            .map(|(w, &x)| {
                if words == 2 && w % 2 == 0 {
                    x
                } else if mnemonic == "fneg" {
                    self.bin(BinOp::Xor, x, Value::Imm(sign))
                } else {
                    self.bin(BinOp::And, x, Value::Imm(!sign))
                }
            })
            .collect::<Words>();
        self.write_vector(d, &r);
        Ok(())
    }

    fn float_rounds(
        &mut self,
        mnemonic: &str,
        d: Vreg,
        shape: Shape,
        ops: &[Operand],
    ) -> Result<()> {
        let bits = shape.bits() as u8;

        self.count(ops, &[2])?;
        self.float_lanes(shape, 0)?;
        let a = self.operand(ops, 1, shape)?;
        let rounding = match mnemonic {
            "frintn" => Some(NO_INEXACT),
            "frinti" => Some(NO_INEXACT | CURRENT),
            "frinta" => Some(AWAY | NO_INEXACT),
            "frintm" => Some(DOWN | NO_INEXACT),
            "frintp" => Some(UP | NO_INEXACT),
            "frintz" => Some(ZERO_WARD | NO_INEXACT),
            "frintx" => Some(CURRENT),
            _ => None,
        };
        let r = self.build(shape, |s, k| {
            let x = s.lane(&a, shape.lane, k, false);
            match rounding {
                Some(c) => s.fop(FloatOp::Integral, bits, x, Some(c)),
                None => s.fop(FloatOp::Sqrt, bits, x, None),
            }
        });
        self.write_vector(d, &r);
        Ok(())
    }

    fn floats_from_ints(
        &mut self,
        mnemonic: &str,
        d: Vreg,
        shape: Shape,
        ops: &[Operand],
    ) -> Result<()> {
        let bits = shape.bits() as u8;
        let words = (shape.lane as usize / 4).max(1);

        self.count(ops, &[2, 3])?;
        self.float_lanes(shape, 0)?;
        let a = self.operand(ops, 1, shape)?;
        let fraction = self.fraction(ops, bits)?;
        let signed = mnemonic == "scvtf";
        let r = self.build(shape, |s, k| {
            let x = s.lane(&a, shape.lane, k, signed);
            s.fixed_to_float(&x, words == 2, bits, signed, None, fraction)
        });
        self.write_vector(d, &r);
        Ok(())
    }

    fn float_lengthen(&mut self, high: bool, d: Vreg, shape: Shape, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let (n, from) = self.arranged(ops, 1)?;
        if !matches!(from.lane, 2 | 4) || shape.lane != 2 * from.lane {
            return Err(self.error_at(1, "the lanes must be half the result's"));
        }
        let a = Source::Lanes(whole(n));
        let offset = if high { shape.count } else { 0 };
        let r = self.build(shape, |s, k| {
            let x = s.lane(&a, from.lane, offset + k, false);
            s.fop(FloatOp::Widen, from.bits() as u8, x, None)
        });
        self.write_vector(d, &r);
        Ok(())
    }

    fn float_narrow(
        &mut self,
        mnemonic: &str,
        high: bool,
        d: Vreg,
        shape: Shape,
        ops: &[Operand],
    ) -> Result<()> {
        self.count(ops, &[2])?;
        let (n, from) = self.arranged(ops, 1)?;
        let halves = from.lane == 4 && mnemonic == "fcvtn";
        if !halves && from.lane != 8 || shape.lane * 2 != from.lane {
            return Err(self.error_at(1, "the lanes must be twice the result's"));
        }
        let a = Source::Lanes(whole(n));
        let out = Shape {
            count: 8 / shape.lane,
            lane: shape.lane,
        };
        let r = self.build(out, |s, k| {
            let x = s.lane(&a, from.lane, k, false);
            if mnemonic == "fcvtxn" {
                s.narrow_to_odd(x)
            } else if halves {
                s.fop(FloatOp::Halve, 32, x, None)
            } else {
                s.fop(FloatOp::Narrow, 64, x, None)
            }
        });
        self.write_half(d, high, &r);
        Ok(())
    }

    pub(crate) fn magnitude(&mut self, x: &[Value], bits: u8) -> Words {
        let mut r = x.to_vec();
        let top = r.len() - 1;
        r[top] = self.bin(BinOp::And, x[top], Value::Imm(fields(bits).0 - 1));
        r
    }
}

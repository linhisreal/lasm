//! NEON's saturating, rounding, high-half, polynomial and estimate instructions.

use lasm_ir::{BinOp, Cond as IrCond, Diagnostic, FloatOp, Op, SimdOp, Value};

use super::float::SIGN;
use super::neon::{Shape, Source, mask, whole};
use super::ops::{Lowerer, Words, ZERO};
use crate::a64::parser::{Operand, Shift};

type Result<T> = std::result::Result<T, Diagnostic>;

pub(crate) const DOUBLED: &[&str] = &["sqdmull", "sqdmlal", "sqdmlsl"];
pub(crate) const HIGH_HALF: &[&str] = &["addhn", "subhn", "raddhn", "rsubhn"];
pub(crate) const ESTIMATES: &[&str] = &["frecpe", "frsqrte", "frecps", "frsqrts"];

/// How a shift by a register treats what it drops.
#[derive(Clone, Copy)]
pub(crate) struct Keep {
    pub(crate) signed: bool,
    pub(crate) rounds: bool,
    pub(crate) saturates: bool,
}

fn range(bits: u32, signed: bool) -> (i64, i64) {
    if signed {
        (-(1i64 << (bits - 1)), (1i64 << (bits - 1)) - 1)
    } else {
        (0, (1i64 << bits) - 1)
    }
}

impl Lowerer<'_> {
    /// `x` saturated to a `bits`-wide lane narrower than it is.
    pub(crate) fn saturate_to(
        &mut self,
        x: &[Value],
        bits: u32,
        from_signed: bool,
        to_signed: bool,
    ) -> Value {
        if let [v] = *x {
            if from_signed {
                let (lo, hi) = range(bits, to_signed);
                return self.clamp(v, lo, hi);
            }
            let top = Value::Imm(mask(bits));
            return self.select((IrCond::Gtu, v, top), top, v);
        }
        let all = Value::Imm(u32::MAX);
        if to_signed {
            let fits = self.bin(BinOp::Sra, x[0], Value::Imm(31));
            let sat = self.select(
                (IrCond::Lt, x[1], ZERO),
                Value::Imm(SIGN),
                Value::Imm(SIGN - 1),
            );
            return self.select((IrCond::Eq, x[1], fits), x[0], sat);
        }
        let big = self.select((IrCond::Eq, x[1], ZERO), x[0], all);
        if from_signed {
            self.select((IrCond::Lt, x[1], ZERO), ZERO, big)
        } else {
            big
        }
    }

    /// Signed `x + y` or `x - y` on whole words, kept at the far end on overflow.
    pub(crate) fn saturating_add(&mut self, add: bool, x: &[Value], y: &[Value]) -> Words {
        let r = if add { self.add(x, y) } else { self.sub(x, y) };
        let top = x.len() - 1;
        // Overflow when the result's sign differs from what the operands allow.
        let from_x = self.bin(BinOp::Xor, x[top], r[top]);
        let from_other = if add {
            self.bin(BinOp::Xor, y[top], r[top])
        } else {
            self.bin(BinOp::Xor, x[top], y[top])
        };
        let both = self.bin(BinOp::And, from_x, from_other);
        let saturated = self.saturated(x, x.len());
        self.choose((IrCond::Lt, both, ZERO), &saturated, &r)
    }

    // Keeps what `f` gives in `words` temps and frees the rest it took.
    fn settled(&mut self, words: usize, f: impl FnOnce(&mut Self) -> Words) -> Words {
        let held: Vec<_> = (0..words).map(|_| self.temp()).collect();
        let mark = self.mark();
        let found = f(self);
        for (&r, &v) in held.iter().zip(&found) {
            self.mov(r, v);
        }
        self.release(mark);
        held.into_iter().map(Value::Reg).collect()
    }

    /// `x` shifted left by the signed `amount`, or right when it is negative.
    pub(crate) fn shift_by(&mut self, x: &[Value], amount: Value, bits: u32, keep: Keep) -> Words {
        let right = match amount {
            Value::Imm(n) if n < 128 => None,
            _ => Some(self.settled(x.len(), |s| s.shift_right_by(x, amount, bits, keep))),
        };
        let left = self.settled(x.len(), |s| s.shift_left_by(x, amount, bits, keep));
        match right {
            Some(right) => self.choose((IrCond::Lt, amount, ZERO), &right, &left),
            None => left,
        }
    }

    fn shift_right_by(&mut self, x: &[Value], amount: Value, bits: u32, keep: Keep) -> Words {
        let words = x.len();
        let kind = if keep.signed { Shift::Asr } else { Shift::Lsr };
        let zero = vec![ZERO; words];
        let width = Value::Imm(bits);
        let back = self.bin(BinOp::Sub, ZERO, amount);
        let right = self.settled(words, |s| {
            let fill = if keep.signed {
                vec![s.bin(BinOp::Sra, x[words - 1], Value::Imm(31)); words]
            } else {
                zero.clone()
            };
            let right = s.shift_var(kind, x, back);
            s.choose((IrCond::Ge, back, width), &fill, &right)
        });
        if !keep.rounds {
            return right;
        }
        let mut bit = self.settled(words, |s| {
            let before = s.bin(BinOp::Sub, back, Value::Imm(1));
            s.shift_var(kind, x, before)
        });
        bit = vec![self.bin(BinOp::And, bit[0], Value::Imm(1))];
        bit.resize(words, ZERO);
        let rounded = self.add(&right, &bit);
        self.choose((IrCond::Gt, back, width), &zero, &rounded)
    }

    fn shift_left_by(&mut self, x: &[Value], amount: Value, bits: u32, keep: Keep) -> Words {
        let words = x.len();
        let kind = if keep.signed { Shift::Asr } else { Shift::Lsr };
        let zero = vec![ZERO; words];
        let big = (IrCond::Ge, amount, Value::Imm(bits));
        let left = self.settled(words, |s| s.shift_var(Shift::Lsl, x, amount));
        if !keep.saturates {
            return self.choose(big, &zero, &left);
        }
        let limit = if bits < 32 {
            let (lo, hi) = range(bits, keep.signed);
            let hi = Value::Imm(hi as u32);
            if keep.signed {
                let below = (IrCond::Lt, x[0], ZERO);
                vec![self.select(below, Value::Imm(lo as u32), hi)]
            } else {
                vec![hi]
            }
        } else if keep.signed {
            self.saturated(x, words)
        } else {
            vec![Value::Imm(u32::MAX); words]
        };
        let near = self.settled(words, |s| {
            if bits < 32 {
                return vec![s.saturate_to(&left, bits, keep.signed, keep.signed)];
            }
            let again = s.shift_var(kind, &left, amount);
            let same = s.equal(&again, x);
            s.choose(same, &left, &limit)
        });
        let none = self.is_zero(x);
        let far = self.choose(none, &zero, &limit);
        self.choose(big, &far, &near)
    }

    /// `sqshl`, `uqshl` and `sqshlu` by a constant.
    pub(crate) fn saturating_shift(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let (d, shape) = self.arranged(ops, 0)?;
        let a = self.operand(ops, 1, shape)?;
        let amount = Value::Imm(self.int(ops, 2, 0, shape.bits() as i64 - 1)? as u32);
        let keep = Keep {
            signed: mnemonic == "sqshl",
            rounds: false,
            saturates: true,
        };
        let r = self.build(shape, |s, k| {
            let mut x = s.lane(&a, shape.lane, k, mnemonic != "uqshl");
            if mnemonic == "sqshlu" {
                let below = s.negative(&x);
                x = s.choose(below, &vec![ZERO; x.len()], &x);
            }
            s.shift_by(&x, amount, shape.bits(), keep)
        });
        self.write_vector(d, &r);
        Ok(())
    }

    /// The doubled product's high half: `sqdmulh`, and `sqrdmulh`, which rounds.
    pub(crate) fn doubled_high(&mut self, rounds: bool, lane: u8, x: Value, y: Value) -> Value {
        let lo = self.bin(BinOp::Mul, x, y);
        if lane == 2 {
            let p = if rounds {
                self.bin(BinOp::Add, lo, Value::Imm(0x4000))
            } else {
                lo
            };
            let r = self.bin(BinOp::Sra, p, Value::Imm(15));
            let top = Value::Imm(0x7FFF);
            return self.select((IrCond::Gt, r, top), top, r);
        }
        let mut p = vec![lo, self.bin(BinOp::Mulh, x, y)];
        // Only the most negative number squared doesn't fit.
        let over = (IrCond::Eq, p[1], Value::Imm(0x4000_0000));
        if rounds {
            p = self.add(&p, &[Value::Imm(0x4000_0000), ZERO]);
        }
        let r = self.shift_const(Shift::Lsr, &p, 31)[0];
        self.select(over, Value::Imm(SIGN - 1), r)
    }

    /// `sqdmull`, `sqdmlal` and `sqdmlsl`.
    pub(crate) fn doubled_long(
        &mut self,
        mnemonic: &str,
        high: bool,
        ops: &[Operand],
    ) -> Result<()> {
        self.count(ops, &[3])?;
        let (d, out) = self.arranged(ops, 0)?;
        if !matches!(out.lane, 4 | 8) {
            return Err(self.error_at(0, "expected `.4s` or `.2d` lanes"));
        }
        let narrow = out.half();
        let a = self.operand(ops, 1, narrow)?;
        let b = self.operand(ops, 2, narrow)?;
        let acc = Source::Lanes(whole(d));
        let offset = if high { out.count } else { 0 };
        let r = self.build(out, |s, k| {
            let x = s.lane(&a, narrow.lane, offset + k, true)[0];
            let y = s.lane(&b, narrow.lane, offset + k, true)[0];
            let lo = s.bin(BinOp::Mul, x, y);
            let mut p = vec![lo];
            if out.lane == 8 {
                p.push(s.bin(BinOp::Mulh, x, y));
            }
            // Only the most negative number squared doesn't fit once doubled.
            let top = p[p.len() - 1];
            let doubled = s.shift_const(Shift::Lsl, &p, 1);
            let mut most = vec![Value::Imm(u32::MAX); p.len()];
            most[p.len() - 1] = Value::Imm(SIGN - 1);
            let over = (IrCond::Eq, top, Value::Imm(0x4000_0000));
            let doubled = s.choose(over, &most, &doubled);
            if mnemonic == "sqdmull" {
                return doubled;
            }
            let z = s.lane(&acc, out.lane, k, false);
            s.saturating_add(mnemonic == "sqdmlal", &z, &doubled)
        });
        self.write_vector(d, &r);
        Ok(())
    }

    /// The high half of each sum or difference: `addhn` and its kind.
    pub(crate) fn high_half(&mut self, mnemonic: &str, high: bool, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let (d, dshape) = self.arranged(ops, 0)?;
        let (_, wide) = self.arranged(ops, 1)?;
        let a = self.operand(ops, 1, wide)?;
        let b = self.operand(ops, 2, wide)?;
        let out = Shape {
            count: wide.count,
            lane: dshape.lane,
        };
        let bits = out.bits();
        let r = self.build(out, |s, k| {
            let x = s.lane(&a, wide.lane, k, false);
            let y = s.lane(&b, wide.lane, k, false);
            let mut sum = if mnemonic.ends_with("addhn") {
                s.add(&x, &y)
            } else {
                s.sub(&x, &y)
            };
            if mnemonic.starts_with('r') {
                let mut half = vec![ZERO; sum.len()];
                half[0] = Value::Imm(1 << (bits - 1));
                sum = s.add(&sum, &half);
            }
            vec![s.shift_const(Shift::Lsr, &sum, bits)[0]]
        });
        self.write_half(d, high, &r);
        Ok(())
    }

    /// `sqrdmlah` and `sqrdmlsh`: the doubled product's rounded high half added to the lane, with
    /// one saturation at the end.
    pub(crate) fn doubled_high_add(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let (d, shape) = self.arranged(ops, 0)?;
        if !matches!(shape.lane, 2 | 4) {
            return Err(self.error_at(0, "expected halfword or word lanes"));
        }
        let a = self.operand(ops, 1, shape)?;
        let b = self.operand(ops, 2, shape)?;
        let acc = Source::Lanes(whole(d));
        let bits = shape.bits();
        let half = Value::Imm(1 << (bits - 2));
        let r = self.build(shape, |s, k| {
            let x = s.lane(&a, shape.lane, k, true)[0];
            let y = s.lane(&b, shape.lane, k, true)[0];
            let z = s.lane(&acc, shape.lane, k, true)[0];
            let lo = s.bin(BinOp::Mul, x, y);
            let mut p = vec![lo];
            if shape.lane == 4 {
                p.push(s.bin(BinOp::Mulh, x, y));
            }
            let mut rounding = vec![ZERO; p.len()];
            rounding[0] = half;
            p = if mnemonic == "sqrdmlah" {
                s.add(&rounding, &p)
            } else {
                s.sub(&rounding, &p)
            };
            let high = s.shift_const(Shift::Asr, &p, bits - 1);
            let mut wide = vec![z];
            if shape.lane == 4 {
                wide.push(s.bin(BinOp::Sra, z, Value::Imm(31)));
            }
            let sum = s.add(&wide, &high);
            vec![s.saturate_to(&sum, bits, true, true)]
        });
        self.write_vector(d, &r);
        Ok(())
    }

    /// The 128-bit carry-less product of two 64-bit lanes: `pmull` into `.1q`.
    fn polynomial_wide(&mut self, high: bool, ops: &[Operand]) -> Result<()> {
        let (d, _) = self.arranged(ops, 0)?;
        let mut args = Vec::with_capacity(9);
        for i in 1..3 {
            let (v, from) = self.arranged(ops, i)?;
            if from.lane != 8 || from.count != 1 + high as u8 {
                return Err(self.error_at(i, "expected 64-bit lanes"));
            }
            let from = if high { 2 } else { 0 };
            args.extend_from_slice(&whole(v)[from..from + 2]);
            args.extend([ZERO; 2]);
        }
        args.push(ZERO);
        let dst: Vec<_> = (0..4).map(|_| self.temp()).collect();
        let words: Words = dst.iter().map(|&r| Value::Reg(r)).collect();
        self.push(Op::Simd {
            op: SimdOp::ClMul,
            bits: 64,
            dst,
            args,
        });
        self.write_vector(d, &words);
        Ok(())
    }

    /// Carry-less byte products, a word of lanes at a time: `pmul`, and `pmull` into halfwords.
    pub(crate) fn polynomial(&mut self, mnemonic: &str, high: bool, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let (d, out) = self.arranged(ops, 0)?;
        let long = mnemonic == "pmull";
        if long && out.lane == 16 {
            return self.polynomial_wide(high, ops);
        }
        if out.lane != 1 + long as u8 {
            return Err(self.error("only byte polynomials are supported"));
        }
        let from = Shape {
            count: out.count,
            lane: 1,
        };
        let a = self.operand(ops, 1, from)?;
        let b = self.operand(ops, 2, from)?;
        let offset = if long && high { out.count } else { 0 };
        let width = out.bits();
        let every = |lane: u32| {
            if long {
                lane * 0x1_0001
            } else {
                lane * 0x101_0101
            }
        };
        let gather = |s: &mut Self, source: &Source| match source {
            Source::Lanes(words) if !long => words[..d.bytes() as usize / 4].to_vec(),
            _ => s.build(out, |s, k| s.lane(source, 1, offset + k, false)),
        };
        let x = gather(self, &a);
        let y = gather(self, &b);
        let words = Shape {
            count: x.len() as u8,
            lane: 4,
        };
        let r = self.build(words, |s, k| {
            let (x, y) = (x[k as usize], y[k as usize]);
            let r = s.temp();
            s.mov(r, ZERO);
            for i in 0..8 {
                let mark = s.mark();
                let bit = s.bin(BinOp::Srl, y, Value::Imm(i));
                let bit = s.bin(BinOp::And, bit, Value::Imm(every(1)));
                let up = s.bin(BinOp::Sll, bit, Value::Imm(width));
                let taken = s.bin(BinOp::Sub, up, bit);
                let moved = s.bin(BinOp::Sll, x, Value::Imm(i));
                let kept = every(mask(width) & !mask(i));
                let moved = s.bin(BinOp::And, moved, Value::Imm(kept));
                let term = s.bin(BinOp::And, moved, taken);
                let sum = s.bin(BinOp::Xor, Value::Reg(r), term);
                s.mov(r, sum);
                s.release(mark);
            }
            vec![Value::Reg(r)]
        });
        self.write_vector(d, &r);
        Ok(())
    }

    /// `urecpe` and `ursqrte`: the float estimate's fraction for `x` read as a fraction of 2^32.
    pub(crate) fn integer_estimate(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let (d, shape) = self.arranged(ops, 0)?;
        if shape.lane != 4 {
            return Err(self.error_at(0, "expected `.2s` or `.4s` lanes"));
        }
        let a = self.operand(ops, 1, shape)?;
        let root = mnemonic == "ursqrte";
        let r = self.build(shape, |s, k| {
            let x = s.lane(&a, 4, k, false)[0];
            let up = s.bin(BinOp::Srl, x, Value::Imm(8));
            let up = s.bin(BinOp::And, up, Value::Imm(0x7F_FFFF));
            let mut float = s.bin(BinOp::Or, up, Value::Imm(0x3F00_0000));
            if root {
                let up = s.bin(BinOp::Srl, x, Value::Imm(7));
                let up = s.bin(BinOp::And, up, Value::Imm(0x7F_FFFF));
                let small = s.bin(BinOp::Or, up, Value::Imm(0x3E80_0000));
                float = s.select((IrCond::Lt, x, ZERO), float, small);
            }
            let op = if root {
                FloatOp::RecipSqrt
            } else {
                FloatOp::Recip
            };
            let estimate = s.fop(op, 32, vec![float], None)[0];
            let r = s.bin(BinOp::Sll, estimate, Value::Imm(8));
            let r = s.bin(BinOp::Or, r, Value::Imm(SIGN));
            let least = Value::Imm(if root { 0x4000_0000 } else { SIGN });
            vec![s.select((IrCond::Ltu, x, least), Value::Imm(u32::MAX), r)]
        });
        self.write_vector(d, &r);
        Ok(())
    }

    /// `frecpe`, `frsqrte` and the Newton steps `frecps` (2 - ab) and `frsqrts` ((3 - ab) / 2).
    pub(crate) fn estimate(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        let step = mnemonic.ends_with('s');
        self.count(ops, &[if step { 3 } else { 2 }])?;
        let (d, shape) = self.arranged(ops, 0)?;
        let bits = shape.bits() as u8;
        if !matches!(shape.lane, 4 | 8) {
            return Err(self.error_at(0, "half precision is not supported yet"));
        }
        let float = |x: f64| -> Words {
            if bits == 64 {
                let b = x.to_bits();
                vec![Value::Imm(b as u32), Value::Imm((b >> 32) as u32)]
            } else {
                vec![Value::Imm((x as f32).to_bits())]
            }
        };
        let a = self.operand(ops, 1, shape)?;
        let b = if step {
            Some(self.operand(ops, 2, shape)?)
        } else {
            None
        };
        let root = mnemonic.starts_with("frsqrt");
        let r = self.build(shape, |s, k| {
            let x = s.lane(&a, shape.lane, k, false);
            let Some(b) = &b else {
                let op = if root {
                    FloatOp::RecipSqrt
                } else {
                    FloatOp::Recip
                };
                return s.fop(op, bits, x, None);
            };
            let y = s.lane(b, shape.lane, k, false);
            let undefined = s.infinity_by_zero(&x, &y, bits);
            let least = float(if root { 1.5 } else { 2.0 });
            let r = if s.float_mode != 0 {
                // A32 rounds the product first.
                let p = s.fop(FloatOp::Mul, bits, [x, y].concat(), None);
                let from = float(if root { 3.0 } else { 2.0 });
                let r = s.fop(FloatOp::Sub, bits, [from, p].concat(), None);
                if root {
                    s.fop(FloatOp::Mul, bits, [r, float(0.5)].concat(), None)
                } else {
                    r
                }
            } else {
                let (mut x, mut y) = (x, y);
                if root {
                    // Halving the larger one is exact whenever the product matters.
                    let top = x.len() - 1;
                    let size_x = s.bin(BinOp::And, x[top], Value::Imm(!SIGN));
                    let size_y = s.bin(BinOp::And, y[top], Value::Imm(!SIGN));
                    let smaller = (IrCond::Ltu, size_x, size_y);
                    let half_x = s.fop(FloatOp::Mul, bits, [&x[..], &float(0.5)].concat(), None);
                    let half_y = s.fop(FloatOp::Mul, bits, [&y[..], &float(0.5)].concat(), None);
                    x = s.choose(smaller, &x, &half_x);
                    y = s.choose(smaller, &half_y, &y);
                }
                let args = [x, y, least.clone(), vec![Value::Imm(1)]].concat();
                s.fop(FloatOp::Fma, bits, args, None)
            };
            s.choose(undefined, &least, &r)
        });
        self.write_vector(d, &r);
        Ok(())
    }

    // Whether one is an infinity and the other a zero, or a denormal where those count as zero.
    fn infinity_by_zero(&mut self, x: &[Value], y: &[Value], bits: u8) -> (IrCond, Value, Value) {
        let top = x.len() - 1;
        let exponent = if bits == 64 { 0x7FF0_0000 } else { 0x7F80_0000 };
        let flushes = self.float_mode != 0;
        let mut found = ZERO;
        for (a, b) in [(x, y), (y, x)] {
            let mut size = self.bin(BinOp::And, a[top], Value::Imm(!SIGN));
            size = self.bin(BinOp::Xor, size, Value::Imm(exponent));
            let zero = if flushes { exponent } else { !SIGN };
            let mut rest = self.bin(BinOp::And, b[top], Value::Imm(zero));
            for w in 0..top {
                size = self.bin(BinOp::Or, size, a[w]);
                rest = self.bin(BinOp::Or, rest, b[w]);
            }
            let both = self.bin(BinOp::Or, size, rest);
            let hit = self.set(IrCond::Eq, both, ZERO);
            found = self.bin(BinOp::Or, found, hit);
        }
        (IrCond::Ne, found, ZERO)
    }
}

//! NEON's saturating, rounding, high-half, polynomial and estimate instructions.

use lasm_ir::{BinOp, Cond as IrCond, Diagnostic, FloatOp, Op, Reg, SimdOp, Value};

use super::FPCR;
use super::float::{DAZ, DE, SIGN, fields, float_words};
use super::neon::{Shape, Source, inverse, mask, whole};
use super::ops::{Lowerer, Words, ZERO};
use super::status::FLUSH_HALF;
use crate::a64::parser::{Operand, Shift};

type Result<T> = std::result::Result<T, Diagnostic>;

pub(crate) const DOUBLED: &[&str] = &["sqdmull", "sqdmlal", "sqdmlsl"];
pub(crate) const HIGH_HALF: &[&str] = &["addhn", "subhn", "raddhn", "rsubhn"];
pub(crate) const ESTIMATES: &[&str] = &["frecpe", "frsqrte", "frecpx", "frecps", "frsqrts"];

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
    /// `x` saturated to a `bits`-wide lane narrower than it is, setting QC if it had to be.
    pub(crate) fn saturate_to(
        &mut self,
        x: &[Value],
        bits: u32,
        from_signed: bool,
        to_signed: bool,
    ) -> Value {
        let r = self.kept_within(x, bits, from_signed, to_signed);
        if self.tracks {
            let changed = match *x {
                [v] => (IrCond::Ne, r, v),
                _ if to_signed => {
                    let fits = self.bin(BinOp::Sra, x[0], Value::Imm(31));
                    (IrCond::Ne, x[1], fits)
                }
                _ => (IrCond::Ne, x[1], ZERO),
            };
            self.saturates(changed);
        }
        r
    }

    pub(crate) fn kept_within(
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
        self.saturates((IrCond::Lt, both, ZERO));
        self.choose((IrCond::Lt, both, ZERO), &saturated, &r)
    }

    /// `suqadd` and `usqadd`: `x` plus a `y` of the other signedness, saturated as `x` is.
    pub(crate) fn mixed_add(
        &mut self,
        x: &[Value],
        y: &[Value],
        bits: u32,
        y_signed: bool,
    ) -> Words {
        if bits < 32 {
            let sum = self.add(x, y);
            return vec![self.saturate_to(&sum, bits, true, !y_signed)];
        }
        let words = x.len();
        if y_signed {
            let r = self.add(x, y);
            let up = self.less(&r, x, false);
            let up = self.set(up.0, up.1, up.2);
            let down = self.less(x, &r, false);
            let down = self.set(down.0, down.1, down.2);
            let below = self.negative(y);
            let wrapped = self.select(below, down, up);
            let far = self.select(below, ZERO, Value::Imm(u32::MAX));
            let test = (IrCond::Ne, wrapped, ZERO);
            self.saturates(test);
            return self.choose(test, &vec![far; words], &r);
        }
        // With the sign bit flipped the sum saturates as an unsigned one.
        let mut biased = x.to_vec();
        biased[words - 1] = self.bin(BinOp::Xor, x[words - 1], Value::Imm(SIGN));
        let mut r = self.add(&biased, y);
        let over = self.less(&r, &biased, false);
        self.saturates(over);
        r = self.choose(over, &vec![Value::Imm(u32::MAX); words], &r);
        r[words - 1] = self.bin(BinOp::Xor, r[words - 1], Value::Imm(SIGN));
        r
    }

    /// `fmulx`: a product where infinity times zero is 2.
    pub(crate) fn multiply_extended(&mut self, x: &[Value], y: &[Value], bits: u8) -> Words {
        let words = x.len();
        let x = self.settled(words, |s| s.flushed(x, bits));
        let y = self.settled(words, |s| s.flushed(y, bits));
        let undefined = self.infinity_by_zero(&x, &y, bits);
        let top = x.len() - 1;
        let sign = self.bin(BinOp::Xor, x[top], y[top]);
        let sign = self.bin(BinOp::And, sign, Value::Imm(fields(bits).0));
        let mut two = float_words(2.0, bits);
        two[top] = self.bin(BinOp::Or, sign, two[top]);
        let r = self.fop_unless(undefined, FloatOp::Mul, bits, [x, y].concat());
        self.choose(undefined, &two, &r)
    }

    // `frecpx`: 2 to minus the exponent, roughly, with the sign.
    fn reciprocal_exponent(&mut self, x: &[Value], bits: u8) -> Words {
        let top = x.len() - 1;
        let (sign, exponent, unit) = fields(bits);
        let size = Value::Imm(sign - 1);
        let same = self.fop(FloatOp::Max, bits, [x, x].concat(), Some(0));
        let sign = self.bin(BinOp::And, x[top], Value::Imm(sign));
        let field = self.bin(BinOp::And, x[top], Value::Imm(exponent));
        let turned = self.bin(BinOp::Xor, field, Value::Imm(exponent));
        let least = (IrCond::Eq, field, ZERO);
        let turned = self.select(least, Value::Imm(exponent - unit), turned);
        let mut r = vec![ZERO; x.len()];
        r[top] = self.bin(BinOp::Or, sign, turned);
        let size = self.bin(BinOp::And, x[top], size);
        let size = [x[..top].to_vec(), vec![size]].concat();
        let infinity = [vec![ZERO; top], vec![Value::Imm(exponent)]].concat();
        let nan = self.less(&infinity, &size, false);
        self.choose(nan, &same, &r)
    }

    /// Keeps what `f` gives in `words` temps and frees the rest it took.
    pub(crate) fn settled(&mut self, words: usize, f: impl FnOnce(&mut Self) -> Words) -> Words {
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
        if self.tracks && keep.saturates {
            // Saturated exactly when shifting back doesn't give `x`; past the width, unless zero.
            let kind = if keep.signed { Shift::Asr } else { Shift::Lsr };
            let changed = self.settled(1, |s| {
                let back = s.shift_var(kind, &left, amount);
                let same = s.equal(&back, x);
                let near = s.set(inverse(same.0), same.1, same.2);
                let none = s.is_zero(x);
                let far = s.set(inverse(none.0), none.1, none.2);
                let left = s.select((IrCond::Geu, amount, Value::Imm(bits)), far, near);
                vec![s.select((IrCond::Lt, amount, ZERO), ZERO, left)]
            });
            self.saturates((IrCond::Ne, changed[0], ZERO));
        }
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
                return vec![s.kept_within(&left, bits, keep.signed, keep.signed)];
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
                s.saturates(below);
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
            self.saturates((IrCond::Gt, r, top));
            return self.select((IrCond::Gt, r, top), top, r);
        }
        let mut p = vec![lo, self.bin(BinOp::Mulh, x, y)];
        // Only the most negative number squared doesn't fit.
        let over = (IrCond::Eq, p[1], Value::Imm(0x4000_0000));
        if rounds {
            p = self.add(&p, &[Value::Imm(0x4000_0000), ZERO]);
        }
        let r = self.shift_const(Shift::Lsr, &p, 31)[0];
        self.saturates(over);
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
        // Only SVE doubles bytes.
        if !matches!(out.lane, 4 | 8) && (out.lane != 2 || self.caught.is_none()) {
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
            if out.lane == 2 {
                let doubled = s.bin(BinOp::Sll, lo, Value::Imm(1));
                let doubled = s.clamp(doubled, -0x8000, 0x7FFF);
                if mnemonic == "sqdmull" {
                    return vec![doubled];
                }
                let z = s.lane(&acc, 2, k, true);
                return s.bounded_add(mnemonic == "sqdmlal", true, &z, &[doubled], 16);
            }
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
            s.saturates(over);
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
        let r = self.build(shape, |s, k| {
            let x = s.lane(&a, shape.lane, k, true)[0];
            let y = s.lane(&b, shape.lane, k, true)[0];
            let z = s.lane(&acc, shape.lane, k, true)[0];
            vec![s.doubled_high_lane(z, x, y, shape.lane, mnemonic == "sqrdmlsh")]
        });
        self.write_vector(d, &r);
        Ok(())
    }

    /// One lane of that, up to 4 bytes wide.
    pub(crate) fn doubled_high_lane(
        &mut self,
        z: Value,
        x: Value,
        y: Value,
        lane: u8,
        minus: bool,
    ) -> Value {
        let bits = 8 * u32::from(lane);
        let lo = self.bin(BinOp::Mul, x, y);
        let mut p = vec![lo];
        if lane == 4 {
            p.push(self.bin(BinOp::Mulh, x, y));
        }
        let mut rounding = vec![ZERO; p.len()];
        rounding[0] = Value::Imm(1 << (bits - 2));
        p = if minus {
            self.sub(&rounding, &p)
        } else {
            self.add(&rounding, &p)
        };
        let high = self.shift_const(Shift::Asr, &p, bits - 1);
        let mut wide = vec![z];
        if lane == 4 {
            wide.push(self.bin(BinOp::Sra, z, Value::Imm(31)));
        }
        let sum = self.add(&wide, &high);
        self.saturate_to(&sum, bits, true, true)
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
            let estimate = s.quietly(|s| s.fop(op, 32, vec![float], None))[0];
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
        if !matches!(shape.lane, 2 | 4 | 8) {
            return Err(self.error_at(0, "expected `h`, `s` or `d` lanes"));
        }
        let float = |x: f64| float_words(x, bits);
        let a = self.operand(ops, 1, shape)?;
        let b = if step {
            Some(self.operand(ops, 2, shape)?)
        } else {
            None
        };
        let root = mnemonic.starts_with("frsqrt");
        let r = self.build(shape, |s, k| {
            let x = s.lane(&a, shape.lane, k, false);
            if mnemonic == "frecpx" {
                return s.reciprocal_exponent(&x, bits);
            }
            let Some(b) = &b else {
                let op = if root {
                    FloatOp::RecipSqrt
                } else {
                    FloatOp::Recip
                };
                return s.fop(op, bits, x, None);
            };
            let words = x.len();
            let x = s.settled(words, |s| s.flushed(&x, bits));
            let y = s.settled(words, |s| {
                let y = s.lane(b, shape.lane, k, false);
                s.flushed(&y, bits)
            });
            let undefined = s.infinity_by_zero(&x, &y, bits);
            let least = float(if root { 1.5 } else { 2.0 });
            let r = if s.float_mode != 0 {
                // A32 rounds the product first.
                let p = s.fop_unless(undefined, FloatOp::Mul, bits, [x, y].concat());
                let from = float(if root { 3.0 } else { 2.0 });
                let r = s.fop_unless(undefined, FloatOp::Sub, bits, [from, p].concat());
                if root {
                    s.fop_unless(undefined, FloatOp::Mul, bits, [r, float(0.5)].concat())
                } else {
                    r
                }
            } else {
                let (mut x, mut y) = (x, y);
                if root {
                    // Halving the larger one is exact whenever the product matters.
                    let top = words - 1;
                    let halves = s.settled(2, |s| {
                        let size = Value::Imm(fields(bits).0 - 1);
                        let size_x = s.bin(BinOp::And, x[top], size);
                        let size_y = s.bin(BinOp::And, y[top], size);
                        let smaller = (IrCond::Ltu, size_x, size_y);
                        let (half_x, half_y) = (s.halved(&x, bits), s.halved(&y, bits));
                        vec![
                            s.select(smaller, x[top], half_x),
                            s.select(smaller, half_y, y[top]),
                        ]
                    });
                    (x[top], y[top]) = (halves[0], halves[1]);
                }
                let args = [x, y, least.clone(), vec![Value::Imm(1)]].concat();
                s.fop_unless(undefined, FloatOp::Fma, bits, args)
            };
            s.choose(undefined, &least, &r)
        });
        self.write_vector(d, &r);
        Ok(())
    }

    // A denormal as the zero it counts as, where flushing can be on and its flag is wanted.
    pub(crate) fn flushed(&mut self, x: &[Value], bits: u8) -> Words {
        if !self.tracks {
            return x.to_vec();
        }
        let top = x.len() - 1;
        let (sign, exponent, _) = fields(bits);
        let field = self.bin(BinOp::And, x[top], Value::Imm(exponent));
        let small = self.set(IrCond::Eq, field, ZERO);
        let on = if self.float_mode != 0 && bits != 16 {
            Value::Imm(1)
        } else {
            let at = if bits == 16 { FLUSH_HALF } else { DAZ };
            let at = Value::Imm(at.trailing_zeros());
            let bit = self.bin(BinOp::Srl, Value::Reg(Reg(FPCR)), at);
            self.bin(BinOp::And, bit, Value::Imm(1))
        };
        let flushes = self.bin(BinOp::And, small, on);
        // An f16 is flushed without a word.
        if bits != 16 {
            let mut rest = self.bin(BinOp::And, x[top], Value::Imm(!SIGN));
            if top == 1 {
                rest = self.bin(BinOp::Or, rest, x[0]);
            }
            let denormal = self.select((IrCond::Ne, rest, ZERO), Value::Imm(DE), ZERO);
            let raised = self.select((IrCond::Ne, flushes, ZERO), denormal, ZERO);
            self.raise(raised);
        }
        let sign = self.bin(BinOp::And, x[top], Value::Imm(sign));
        let mut zero = vec![ZERO; x.len()];
        zero[top] = sign;
        self.choose((IrCond::Ne, flushes, ZERO), &zero, x)
    }

    // The top word of `x / 2`, unless that isn't a normal number.
    fn halved(&mut self, x: &[Value], bits: u8) -> Value {
        let top = x[x.len() - 1];
        let (_, exponent, unit) = fields(bits);
        let field = self.bin(BinOp::And, top, Value::Imm(exponent));
        let above = self.bin(BinOp::Sub, field, Value::Imm(2 * unit));
        let less = self.bin(BinOp::Sub, top, Value::Imm(unit));
        let normal = (IrCond::Ltu, above, Value::Imm(exponent - 2 * unit));
        self.select(normal, less, top)
    }

    // `op`, raising nothing where `never` holds.
    pub(crate) fn fop_unless(
        &mut self,
        never: (IrCond, Value, Value),
        op: FloatOp,
        bits: u8,
        args: Vec<Value>,
    ) -> Words {
        let (r, raised) = self.fop_raised(op, bits, args, None);
        if let Some(raised) = raised.filter(|_| self.tracks) {
            let raised = self.select(never, ZERO, raised);
            self.raise(raised);
        }
        r
    }

    // Whether one is an infinity and the other a zero, or a denormal where those count as zero.
    pub(crate) fn infinity_by_zero(
        &mut self,
        x: &[Value],
        y: &[Value],
        bits: u8,
    ) -> (IrCond, Value, Value) {
        let top = x.len() - 1;
        let (sign, exponent, _) = fields(bits);
        let flushes = self.float_mode != 0 && bits != 16;
        let found = self.settled(1, |s| {
            let mut found = ZERO;
            for (a, b) in [(x, y), (y, x)] {
                let mut size = s.bin(BinOp::And, a[top], Value::Imm(sign - 1));
                size = s.bin(BinOp::Xor, size, Value::Imm(exponent));
                let zero = if flushes { exponent } else { sign - 1 };
                let mut rest = s.bin(BinOp::And, b[top], Value::Imm(zero));
                for w in 0..top {
                    size = s.bin(BinOp::Or, size, a[w]);
                    rest = s.bin(BinOp::Or, rest, b[w]);
                }
                let both = s.bin(BinOp::Or, size, rest);
                let hit = s.set(IrCond::Eq, both, ZERO);
                found = s.bin(BinOp::Or, found, hit);
            }
            vec![found]
        });
        (IrCond::Ne, found[0], ZERO)
    }
}

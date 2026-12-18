//! NEON integer instructions whose result has wider or narrower lanes, and shifts.

use lasm_ir::{BinOp, Value};

use super::super::ops::{Lowerer, Words, ZERO};
use super::super::vector::word;
use super::{Result, Shape, Source, WIDE, WIDEN, mask, whole};
use crate::a64::parser::{Form, Operand, Shift, Vreg};

impl Lowerer<'_> {
    // Widening ops: `out` lanes from half-width ones, the low or (with `2`) the high half.
    pub(super) fn long(&mut self, mnemonic: &str, high: bool, ops: &[Operand]) -> Result<()> {
        let alias = matches!(mnemonic, "sxtl" | "uxtl");
        let shifted = WIDEN.contains(&mnemonic);
        self.count(ops, &[if alias { 2 } else { 3 }])?;
        let (d, out) = self.arranged(ops, 0)?;
        let narrow = out.half();
        let wide = WIDE.contains(&mnemonic);
        let signed = mnemonic.starts_with('s');
        let offset = if high { out.count } else { 0 };
        let (a, a_lane) = if wide {
            (self.operand(ops, 1, out)?, out.lane)
        } else {
            (self.operand(ops, 1, narrow)?, narrow.lane)
        };
        let b = if shifted {
            None
        } else {
            Some(self.operand(ops, 2, narrow)?)
        };
        let amount = if shifted && !alias {
            // `shll` shifts by the whole width of the source's lanes.
            let bits = narrow.bits() as i64;
            let (least, most) = if mnemonic == "shll" {
                (bits, bits)
            } else {
                (0, bits - 1)
            };
            self.int(ops, 2, least, most)? as u32
        } else {
            0
        };
        let acc = Source::Lanes(whole(d));
        let words = (out.lane as usize / 4).max(1);
        let r = self.build(out, |s, k| {
            let ext = |s: &mut Self, src: &Source, lane: u8, i: u8| -> Words {
                let v = s.lane(src, lane, i, signed);
                if words == 2 && lane == 4 {
                    s.extend(&v, 4, signed, 2)
                } else {
                    v
                }
            };
            let x = if wide {
                ext(s, &a, a_lane, k)
            } else {
                let i = if matches!(a, Source::Each(_)) {
                    0
                } else {
                    offset + k
                };
                ext(s, &a, a_lane, i)
            };
            let Some(b) = &b else {
                return s.shift_const(Shift::Lsl, &x, amount);
            };
            let i = if matches!(b, Source::Each(_)) {
                0
            } else {
                offset + k
            };
            let y = ext(s, b, narrow.lane, i);
            let z = |s: &mut Self| s.lane(&acc, out.lane, k, false);
            match mnemonic {
                "saddl" | "uaddl" | "saddw" | "uaddw" => s.add(&x, &y),
                "ssubl" | "usubl" | "ssubw" | "usubw" => s.sub(&x, &y),
                "smull" | "umull" => s.mul(&x, &y),
                "smlal" | "umlal" => {
                    let p = s.mul(&x, &y);
                    let z = z(s);
                    s.add(&z, &p)
                }
                "smlsl" | "umlsl" => {
                    let p = s.mul(&x, &y);
                    let z = z(s);
                    s.sub(&z, &p)
                }
                "sabdl" | "uabdl" => s.difference(&x, &y, signed),
                _ => {
                    let diff = s.difference(&x, &y, signed);
                    let z = z(s);
                    s.add(&z, &diff)
                }
            }
        });
        self.write_vector(d, &r);
        Ok(())
    }

    pub(super) fn pairwise_long(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let (d, out) = self.arranged(ops, 0)?;
        let narrow = out.half();
        let (n, _) = self.arranged(ops, 1)?;
        let a = Source::Lanes(whole(n));
        let acc = Source::Lanes(whole(d));
        let signed = mnemonic.starts_with('s');
        let words = (out.lane as usize / 4).max(1);
        let r = self.build(out, |s, k| {
            let mut pair = Vec::new();
            for i in [2 * k, 2 * k + 1] {
                let v = s.lane(&a, narrow.lane, i, signed);
                pair.push(if words == 2 {
                    s.extend(&v, 4, signed, 2)
                } else {
                    v
                });
            }
            let sum = s.add(&pair[0], &pair[1]);
            if mnemonic.contains("dal") {
                let z = s.lane(&acc, out.lane, k, false);
                s.add(&z, &sum)
            } else {
                sum
            }
        });
        self.write_vector(d, &r);
        Ok(())
    }

    // Narrowing ops write the low half, or with `2` the high half and keep the low one.
    pub(super) fn narrow(&mut self, mnemonic: &str, high: bool, ops: &[Operand]) -> Result<()> {
        let shifted = mnemonic.contains("shr");
        self.count(ops, &[if shifted { 3 } else { 2 }])?;
        let (d, dshape) = self.arranged(ops, 0)?;
        let (n, wide) = self.arranged(ops, 1)?;
        let out = Shape {
            count: wide.count,
            lane: dshape.lane,
        };
        let amount = if shifted {
            self.int(ops, 2, 1, out.bits() as i64)? as u32
        } else {
            0
        };
        let a = Source::Lanes(whole(n));
        let bits = out.bits();
        let saturates = mnemonic.contains('q');
        let signed = saturates && mnemonic.starts_with('s');
        let kind = if signed { Shift::Asr } else { Shift::Lsr };
        let r = self.build(out, |s, k| {
            let mut x = s.lane(&a, wide.lane, k, signed);
            if amount > 0 {
                let mut r = s.shift_const(kind, &x, amount);
                if mnemonic.contains("rshr") {
                    let bit = s.shift_const(kind, &x, amount - 1);
                    let mut one = vec![ZERO; x.len()];
                    one[0] = s.bin(BinOp::And, bit[0], Value::Imm(1));
                    r = s.add(&r, &one);
                }
                x = r;
            }
            if saturates {
                vec![s.saturate_to(&x, bits, signed, signed && !mnemonic.contains("un"))]
            } else {
                vec![x[0]]
            }
        });
        self.write_half(d, high, &r);
        Ok(())
    }

    // Writes a 64-bit result to the low half, clearing the high one, or to the high half.
    pub(crate) fn write_half(&mut self, d: Vreg, high: bool, words: &[Value]) {
        if high {
            for (w, &v) in words.iter().enumerate() {
                self.mov(word(d, 2 + w as u8), v);
            }
        } else if matches!(d.form, Form::Scalar(_)) {
            self.write_vector(d, words);
        } else {
            let low = Vreg {
                form: Form::Scalar(8),
                ..d
            };
            self.write_vector(low, words);
        }
    }

    pub(super) fn shift_lanes(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let (d, shape) = self.arranged(ops, 0)?;
        let (n, _) = self.arranged(ops, 1)?;
        let bits = shape.bits();
        let left = matches!(mnemonic, "shl" | "sli");
        let (lo, hi) = if left { (0, bits - 1) } else { (1, bits) };
        let amount = self.int(ops, 2, lo as i64, hi as i64)? as u32;
        let a = Source::Lanes(whole(n));
        let acc = Source::Lanes(whole(d));
        let signed = mnemonic.starts_with('s') && mnemonic != "sli" && mnemonic != "sri";
        let words = (shape.lane as usize / 4).max(1);
        let r = self.build(shape, |s, k| {
            let x = s.lane(&a, shape.lane, k, signed);
            let right = |s: &mut Self, x: &[Value], by: u32| -> Words {
                if by >= bits {
                    if signed {
                        s.shift_const(Shift::Asr, x, bits - 1)
                    } else {
                        vec![ZERO; words]
                    }
                } else if signed {
                    s.shift_const(Shift::Asr, x, by)
                } else {
                    s.shift_const(Shift::Lsr, x, by)
                }
            };
            match mnemonic {
                "shl" => s.shift_const(Shift::Lsl, &x, amount),
                "ushr" | "sshr" => right(s, &x, amount),
                "usra" | "ssra" => {
                    let r = right(s, &x, amount);
                    let z = s.lane(&acc, shape.lane, k, false);
                    s.add(&z, &r)
                }
                "srshr" | "urshr" | "srsra" | "ursra" => {
                    let r = right(s, &x, amount);
                    let bit = right(s, &x, amount - 1);
                    let mut one = vec![ZERO; words];
                    one[0] = Value::Imm(1);
                    let bit = s.logic(BinOp::And, &bit, &one);
                    let r = s.add(&r, &bit);
                    if mnemonic.ends_with("sra") {
                        let z = s.lane(&acc, shape.lane, k, false);
                        s.add(&z, &r)
                    } else {
                        r
                    }
                }
                _ => {
                    // sli keeps the destination's low `amount` bits; sri its high ones.
                    let z = s.lane(&acc, shape.lane, k, false);
                    let full = s.imm(if bits == 64 { -1 } else { mask(bits) as i64 }, words == 2);
                    let moved = if mnemonic == "sli" {
                        s.shift_const(Shift::Lsl, &x, amount)
                    } else if amount >= bits {
                        vec![ZERO; words]
                    } else {
                        s.shift_const(Shift::Lsr, &x, amount)
                    };
                    let field = if mnemonic == "sli" {
                        s.shift_const(Shift::Lsl, &full, amount)
                    } else if amount >= bits {
                        vec![ZERO; words]
                    } else {
                        s.shift_const(Shift::Lsr, &full, amount)
                    };
                    let keep = s.not(&field);
                    let kept = s.logic(BinOp::And, &z, &keep);
                    s.logic(BinOp::Or, &kept, &moved)
                }
            }
        });
        self.write_vector(d, &r);
        Ok(())
    }
}

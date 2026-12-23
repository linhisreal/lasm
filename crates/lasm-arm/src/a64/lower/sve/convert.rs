//! Conversions between lanes of different sizes. The larger size sets how many there are; a
//! smaller operand or result sits in the low part of its lane, and the rest is filled.

use lasm_ir::{BinOp, Cond as IrCond, FloatOp, Value};

use super::super::float::{IE, IEEE, SIGN, fields};
use super::super::neon::{Source, whole};
use super::super::ops::{Lowerer, Words, ZERO};
use super::{Result, shape};
use crate::a64::parser::Operand;

impl Lowerer<'_> {
    pub(super) fn conversion(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        // `nt` writes the high part of each lane, `lt` reads it.
        let (writes_top, reads_top) = match mnemonic {
            "fcvtnt" | "fcvtxnt" | "bfcvtnt" => (true, false),
            "fcvtlt" => (false, true),
            "fcvt" | "fcvtx" | "bfcvt" | "fcvtzs" | "fcvtzu" | "scvtf" | "ucvtf" | "flogb" => {
                (false, false)
            }
            _ => return Ok(false),
        };
        self.count(ops, &[3])?;
        let d = self.zreg(ops, 0)?;
        let governor = self.governor(ops, 1);
        let (to, from) = (self.zlane(ops, 0)?, self.zlane(ops, 2)?);
        let lane = to.max(from);
        let source = Source::Lanes(whole(self.zreg(ops, 2)?));
        let per = lane / from;
        let signed = matches!(mnemonic, "scvtf" | "fcvtzs");
        let old = Source::Lanes(whole(d));
        let words = self.under(governor, lane, |s| {
            s.build(shape(lane), |s, k| {
                let at = k * per + if reads_top { per - 1 } else { 0 };
                let x = s.lane(&source, from, at, mnemonic == "scvtf");
                let r = s.converted(mnemonic, &x, from, to);
                if writes_top {
                    let below = s.lane(&old, to, k * lane / to, false);
                    if to == 4 {
                        return vec![below[0], r[0]];
                    }
                    let up = s.bin(BinOp::Sll, r[0], Value::Imm(16));
                    return vec![s.bin(BinOp::Or, below[0], up)];
                }
                s.extend(
                    &r,
                    to,
                    signed && mnemonic != "scvtf",
                    usize::from(lane / 4).max(1),
                )
            })
        });
        self.put_under(d, governor, lane, &words);
        Ok(true)
    }

    pub(super) fn converted(&mut self, mnemonic: &str, x: &[Value], from: u8, to: u8) -> Words {
        let (bits, x) = (8 * from, x.to_vec());
        let ieee = self.tracks.then_some(IEEE);
        match mnemonic {
            "fcvtx" | "fcvtxnt" => self.narrow_to_odd(x),
            "bfcvt" | "bfcvtnt" => self.fop(FloatOp::Brain, 32, x, None),
            "scvtf" | "ucvtf" => {
                self.fixed_to_float(&x, from == 8, 8 * to, mnemonic == "scvtf", None, 0)
            }
            "fcvtzs" | "fcvtzu" => {
                let signed = mnemonic == "fcvtzs";
                let (x, bits) = self.scaled_up(x, bits, 0);
                if to == 2 {
                    self.float_to_half(&x, bits, None, signed)
                } else {
                    self.float_to_int(&x, bits, None, signed, to == 8)
                }
            }
            "flogb" => self.exponent_of(&x, bits),
            _ => match (from, to) {
                (2, 8) => self.widen_twice(x, ieee),
                (2, _) => self.fop(FloatOp::Widen, bits, x, ieee),
                (4, 8) => self.fop(FloatOp::Widen, bits, x, None),
                (8, 4) => self.fop(FloatOp::Narrow, 64, x, None),
                _ => self.fop(FloatOp::Halve, bits, x, ieee),
            },
        }
    }

    // The exponent of a float as an integer.
    fn exponent_of(&mut self, x: &[Value], bits: u8) -> Words {
        let x = self.flushed(x, bits);
        let top = x.len() - 1;
        let (sign, exponent, unit) = fields(bits);
        let bias = exponent / unit / 2;
        let size = self.bin(BinOp::And, x[top], Value::Imm(sign - 1));
        let field = self.bin(BinOp::Srl, size, Value::Imm(unit.trailing_zeros()));
        let normal = self.bin(BinOp::Sub, field, Value::Imm(bias));
        // A denormal counts the zeros above its first bit.
        let above = unit.leading_zeros();
        let mut zeros = self.bin(BinOp::Clz, size, ZERO);
        if top == 1 {
            let low = self.bin(BinOp::Clz, x[0], ZERO);
            let low = self.bin(BinOp::Add, low, Value::Imm(32));
            zeros = self.select((IrCond::Eq, size, ZERO), low, zeros);
        }
        let least = Value::Imm(1u32.wrapping_sub(bias).wrapping_add(above));
        let small = self.bin(BinOp::Sub, least, zeros);
        let r = self.select((IrCond::Eq, field, ZERO), small, normal);
        let mut rest = size;
        let mut below = ZERO;
        if top == 1 {
            rest = self.bin(BinOp::Or, size, x[0]);
            below = self.set(IrCond::Ne, x[0], ZERO);
        }
        let zero = self.set(IrCond::Eq, rest, ZERO);
        let past = self.bin(BinOp::Or, size, below);
        let nan = self.set(IrCond::Gtu, past, Value::Imm(exponent));
        let none = self.bin(BinOp::Or, zero, nan);
        let raised = self.select((IrCond::Ne, none, ZERO), Value::Imm(IE), ZERO);
        self.raise(raised);
        let most = if top == 1 { SIGN } else { sign };
        let infinite = (IrCond::Eq, past, Value::Imm(exponent));
        let none = (IrCond::Ne, none, ZERO);
        let mut out = Words::new();
        if top == 1 {
            let low = self.select(infinite, Value::Imm(u32::MAX), r);
            out.push(self.select(none, ZERO, low));
        }
        let high = if top == 1 {
            self.bin(BinOp::Sra, r, Value::Imm(31))
        } else {
            r
        };
        let high = self.select(infinite, Value::Imm(most - 1), high);
        out.push(self.select(none, Value::Imm(most), high));
        out
    }
}

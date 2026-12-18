//! NEON immediates, permutes, table lookups and reductions across a vector.

use lasm_ir::{BinOp, Cond as IrCond, Reg, Value};

use super::super::ops::{Lowerer, Words, ZERO};
use super::{Result, Shape, Source, mask, whole};
use crate::a64::parser::{Modifier, Operand, Shift};

impl Lowerer<'_> {
    // `movi`/`mvni` with a shift, and `orr`/`bic` with an immediate.
    pub(super) fn immediate(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2, 3])?;
        let (d, shape) = self.arranged(ops, 0)?;
        let imm = self.int(ops, 1, 0, 0xFF)? as u32;
        let value = match ops.get(2) {
            None => imm,
            Some(Operand::Modifier(Modifier::Shift(Shift::Lsl, s))) => imm << s,
            Some(Operand::Modifier(Modifier::Msl(s))) => imm << s | mask(*s as u32),
            _ => return Err(self.error_at(2, "expected `lsl #n` or `msl #n`")),
        };
        let value = match mnemonic {
            "mvni" | "bic" => !value & mask(shape.bits()),
            _ => value,
        };
        let lane = vec![Value::Imm(value)];
        let pattern = self.replicate(&lane, shape.lane, d.bytes());
        let words = match mnemonic {
            "orr" | "bic" => {
                let current = self.read_vector(d);
                let op = if mnemonic == "orr" {
                    BinOp::Or
                } else {
                    BinOp::And
                };
                self.logic(op, &current, &pattern)
            }
            _ => pattern,
        };
        self.write_vector(d, &words);
        Ok(())
    }

    pub(super) fn permute(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[if mnemonic == "ext" { 4 } else { 3 }])?;
        let (d, shape) = self.arranged(ops, 0)?;
        let (n, _) = self.arranged(ops, 1)?;
        let (m, _) = self.arranged(ops, 2)?;
        let a = Source::Lanes(whole(n));
        let b = Source::Lanes(whole(m));
        let r = if mnemonic == "ext" {
            let total = d.bytes();
            let imm = self.int(ops, 3, 0, total as i64 - 1)? as u8;
            let lane = [4u8, 2, 1]
                .into_iter()
                .find(|g| imm.is_multiple_of(*g))
                .unwrap_or(1);
            let count = total / lane;
            let shape = Shape { count, lane };
            self.build(shape, |s, k| {
                let i = k + imm / lane;
                if i < count {
                    s.lane(&a, lane, i, false)
                } else {
                    s.lane(&b, lane, i - count, false)
                }
            })
        } else {
            let odd = mnemonic.ends_with('2') as u8;
            let half = shape.count / 2;
            self.build(shape, |s, k| {
                let (src, i) = match &mnemonic[..3] {
                    "uzp" if k < half => (&a, 2 * k + odd),
                    "uzp" => (&b, 2 * (k - half) + odd),
                    "zip" => (if k % 2 == 0 { &a } else { &b }, odd * half + k / 2),
                    _ => (if k % 2 == 0 { &a } else { &b }, k - k % 2 + odd),
                };
                s.lane(src, shape.lane, i, false)
            })
        };
        self.write_vector(d, &r);
        Ok(())
    }

    // Across-lane ops into a scalar, one lane at a time into an accumulator.
    pub(super) fn reduce(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let (d, out) = self.arranged(ops, 0)?;
        let (n, shape) = self.arranged(ops, 1)?;
        let long = mnemonic.ends_with("lv");
        let expected = if long { shape.lane * 2 } else { shape.lane };
        if out.lane != expected {
            return Err(self.error_at(0, "the result has the wrong size for these lanes"));
        }
        let a = Source::Lanes(whole(n));
        let signed = mnemonic.starts_with('s');
        let words = (out.lane as usize / 4).max(1);
        let acc: Vec<Reg> = (0..words).map(|_| self.temp()).collect();
        let held: Words = acc.iter().map(|&r| Value::Reg(r)).collect();
        for k in 0..shape.count {
            let mark = self.mark();
            let mut x = self.lane(&a, shape.lane, k, signed);
            if words == 2 && shape.lane == 4 {
                x = self.extend(&x, 4, signed, 2);
            }
            let next = if k == 0 {
                x
            } else {
                self.combine(mnemonic, &held, &x, signed)
            };
            for (&r, &v) in acc.iter().zip(&next) {
                self.mov(r, v);
            }
            self.release(mark);
        }
        self.write_vector(d, &held);
        Ok(())
    }

    // Each index byte picks a table byte; one past the table gives 0, or for `tbx` keeps `d`.
    pub(super) fn table(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let (d, shape) = self.arranged(ops, 0)?;
        let Some(Operand::List(regs)) = ops.get(1) else {
            return Err(self.error_at(1, "expected a register list such as `{ v1.16b }`"));
        };
        let table: Words = (regs.iter())
            .flat_map(|v| whole(*v).into_iter().take(v.bytes() as usize / 4))
            .collect();
        let (m, _) = self.arranged(ops, 2)?;
        let index = Source::Lanes(whole(m));
        let acc = Source::Lanes(whole(d));
        let limit = Value::Imm(4 * table.len() as u32);
        let r = self.build(shape, |s, k| {
            let i = s.lane(&index, 1, k, false)[0];
            let w = s.bin(BinOp::Srl, i, Value::Imm(2));
            let picked = s.pick_word(&table, w, 0, table.len());
            let byte = s.bin(BinOp::And, i, Value::Imm(3));
            let shift = s.bin(BinOp::Sll, byte, Value::Imm(3));
            let moved = s.bin(BinOp::Srl, picked, shift);
            let value = s.bin(BinOp::And, moved, Value::Imm(0xFF));
            let outside = if mnemonic == "tbx" {
                s.lane(&acc, 1, k, false)[0]
            } else {
                ZERO
            };
            vec![s.select((IrCond::Ltu, i, limit), value, outside)]
        });
        self.write_vector(d, &r);
        Ok(())
    }

    pub(crate) fn pick_word(&mut self, table: &[Value], w: Value, lo: usize, hi: usize) -> Value {
        if hi - lo == 1 {
            return table[lo];
        }
        let mid = (lo + hi) / 2;
        let left = self.pick_word(table, w, lo, mid);
        let right = self.pick_word(table, w, mid, hi);
        self.select((IrCond::Ltu, w, Value::Imm(mid as u32)), left, right)
    }
}

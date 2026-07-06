//! One value from all the lanes that are on.

use lasm_ir::{BinOp, Cond as IrCond, FloatOp, Value};

use super::super::float::{SIGN, fields};
use super::super::neon::{mask, whole};
use super::super::ops::{Lowerer, Words, ZERO};
use super::{Result, every};
use crate::a64::parser::{Form, Operand, Vreg};

/// What a lane that is off counts as.
fn no_integer(name: &str, lane: u8) -> Words {
    let words = usize::from(lane / 4).max(1);
    let bits = 8 * u32::from(lane);
    let top = Value::Imm(mask(bits.min(32)));
    match name {
        "andv" | "uminv" => vec![top; words],
        "smaxv" if words == 2 => vec![ZERO, Value::Imm(SIGN)],
        "smaxv" => vec![Value::Imm(!(mask(bits) >> 1))],
        "sminv" if words == 2 => vec![Value::Imm(u32::MAX), Value::Imm(SIGN - 1)],
        "sminv" => vec![Value::Imm(mask(bits) >> 1)],
        _ => vec![ZERO; words],
    }
}

fn no_float(name: &str, lane: u8) -> Words {
    let words = usize::from(lane / 4).max(1);
    let (sign, infinity, unit) = fields(8 * lane);
    let mut none = vec![ZERO; words];
    none[words - 1] = Value::Imm(match name {
        "faddv" => 0,
        "fmaxv" => sign | infinity,
        "fminv" => infinity,
        _ => infinity | (unit / 2),
    });
    none
}

impl Lowerer<'_> {
    pub(super) fn reduction(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        match mnemonic {
            "andv" | "orv" | "eorv" | "smaxv" | "sminv" | "umaxv" | "uminv" | "saddv" | "uaddv" => {
                self.reduced(mnemonic, ops)?
            }
            "faddv" | "fmaxv" | "fminv" | "fmaxnmv" | "fminnmv" => {
                self.reduced_floats(mnemonic, ops)?
            }
            _ if mnemonic.ends_with("qv") => {
                // Each lane is a reduction of its own.
                self.count(ops, &[3])?;
                let lane = self.zlane(ops, 2)?;
                let from = whole(self.zreg(ops, 2)?);
                let name = mnemonic.replacen("qv", "v", 1);
                let none = if name.starts_with('f') {
                    no_float(&name, lane)
                } else {
                    no_integer(&name, lane)
                };
                let (d, _) = self.arranged(ops, 0)?;
                let p = self.flags_of(ops, 1)?;
                let none = self.replicate(&none, lane, 16);
                let words = self.merged(p, lane, &from, &none);
                self.write_vector(d, &words);
            }
            "fadda" => self.added_in_order(ops)?,
            "lasta" | "lastb" | "clasta" | "clastb" => self.last(mnemonic, ops)?,
            _ => return Ok(false),
        }
        Ok(true)
    }

    fn scalar_result(&self, ops: &[Operand], i: usize) -> Result<Vreg> {
        match ops.get(i) {
            Some(Operand::Vector(
                v @ Vreg {
                    form: Form::Scalar(_),
                    ..
                },
            )) => Ok(*v),
            _ => Err(self.error_at(i, "expected a scalar register such as `s0`")),
        }
    }

    fn reduced(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let d = self.scalar_result(ops, 0)?;
        let p = self.flags_of(ops, 1)?;
        let lane = self.zlane(ops, 2)?;
        let from = self.source(ops, 2, lane)?;
        let signed = mnemonic.starts_with('s');
        let sums = mnemonic.ends_with("addv");
        let words = if sums {
            2
        } else {
            usize::from(lane / 4).max(1)
        };
        let mut none = no_integer(mnemonic, lane);
        none.resize(words, ZERO);
        let r = self.settled(words, |s| {
            let held: Vec<_> = (0..words).map(|_| s.temp()).collect();
            let so_far: Words = held.iter().map(|&r| Value::Reg(r)).collect();
            for (&r, &v) in held.iter().zip(&none) {
                s.mov(r, v);
            }
            for k in 0..16 / lane {
                let mark = s.mark();
                let x = s.lane(&from, lane, k, signed);
                let x = if sums && lane < 8 {
                    s.extend(&x, 4, signed, 2)
                } else {
                    x
                };
                let on = s.active(p, lane, k);
                let x = s.choose(on, &x, &none);
                let next = match mnemonic {
                    "andv" => s.logic(BinOp::And, &so_far, &x),
                    "orv" => s.logic(BinOp::Or, &so_far, &x),
                    "eorv" => s.logic(BinOp::Xor, &so_far, &x),
                    _ => s.combine(mnemonic, &so_far, &x, signed),
                };
                for (&r, &v) in held.iter().zip(&next) {
                    s.mov(r, v);
                }
                s.release(mark);
            }
            so_far
        });
        self.write_vector(d, &r);
        Ok(())
    }

    fn reduced_floats(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let d = self.scalar_result(ops, 0)?;
        let p = self.flags_of(ops, 1)?;
        let lane = self.zlane(ops, 2)?;
        let from = self.source(ops, 2, lane)?;
        let words = usize::from(lane / 4).max(1);
        let none = no_float(mnemonic, lane);
        let mut lanes = Vec::new();
        for k in 0..16 / lane {
            lanes.push(self.settled(words, |s| {
                let x = s.lane(&from, lane, k, false);
                let on = s.active(p, lane, k);
                s.choose(on, &x, &none)
            }));
        }
        while lanes.len() > 1 {
            lanes = (lanes.chunks(2))
                .map(|pair| {
                    self.settled(words, |s| {
                        s.combine_floats(mnemonic, &pair[0], &pair[1], 8 * lane)
                    })
                })
                .collect();
        }
        self.write_vector(d, &lanes[0]);
        Ok(())
    }

    fn added_in_order(&mut self, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[4])?;
        let d = self.scalar_result(ops, 0)?;
        let p = self.flags_of(ops, 1)?;
        let lane = self.zlane(ops, 3)?;
        let from = self.source(ops, 3, lane)?;
        let start = self.scalar_result(ops, 2)?;
        let mut sum = self.read_vector(start);
        for k in 0..16 / lane {
            sum = self.settled(sum.len(), |s| {
                s.at = k;
                let x = s.lane(&from, lane, k, false);
                let args = [&sum[..], &x].concat();
                s.raising = Some((p, lane));
                let r = s.fop(FloatOp::Add, 8 * lane, args, None);
                s.raising = None;
                let on = s.active(p, lane, k);
                s.choose(on, &r, &sum)
            });
        }
        self.write_vector(d, &sum);
        Ok(())
    }

    // `lastb` takes the last lane that is on, `lasta` the one after it.
    fn last(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        let keeps = mnemonic.starts_with('c');
        self.count(ops, &[if keeps { 4 } else { 3 }])?;
        let p = self.flags_of(ops, 1)?;
        let i = ops.len() - 1;
        let lane = self.zlane(ops, i)?;
        let table = whole(self.zreg(ops, i)?);
        let on = self.bin(BinOp::And, p, Value::Imm(every(lane)));
        let last = self.highest(on);
        let at = if mnemonic.ends_with('a') {
            // One past the end, or none at all, is the first lane.
            let next = self.bin(BinOp::Add, last, Value::Imm(lane.into()));
            let next = self.select((IrCond::Eq, on, ZERO), ZERO, next);
            self.bin(BinOp::And, next, Value::Imm(15))
        } else {
            self.bin(BinOp::And, last, Value::Imm(u32::from(16 - lane)))
        };
        let words = usize::from(lane / 4).max(1);
        let found = self.settled(words, |s| s.pick(&table, at, lane));
        let none = (IrCond::Eq, on, ZERO);
        match &ops[0] {
            Operand::Reg(d) => {
                let d = *d;
                let r = if keeps {
                    let old = self.read(d);
                    let old = self.extend(&old, lane, false, words);
                    self.choose(none, &old, &found)
                } else {
                    found
                };
                self.write(d, &[r[0], r.get(1).copied().unwrap_or(ZERO)]);
            }
            Operand::Scalable(d) => {
                let d = *d;
                let all = self.replicate(&found, lane, 16);
                let r = self.choose(none, &whole(d), &all);
                self.put(d, &r);
            }
            _ => {
                let d = self.scalar_result(ops, 0)?;
                let r = if keeps {
                    let old = self.read_vector(d);
                    self.choose(none, &old, &found)
                } else {
                    found
                };
                self.write_vector(d, &r);
            }
        }
        Ok(())
    }
}

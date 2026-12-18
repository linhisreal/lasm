//! `ld1`, `st1` and the rest: loads and stores of whole vectors, lanes and structures.

use lasm_ir::{Op, Reg, Value};

use super::super::ops::{Lowerer, Words};
use super::{Result, Shape, Source, whole};
use crate::a64::parser::{Form, Gpr, Operand, Vreg};

impl Lowerer<'_> {
    // `ld1`-`ld4` and `st1`-`st4`, whole registers, single lanes and `ldNr` replicates.
    pub(super) fn structure(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        let Some(Operand::List(regs)) = ops.first() else {
            return Err(self.error_at(0, "expected a register list such as `{ v0.4s }`"));
        };
        let regs = regs.clone();
        let load = mnemonic.starts_with("ld");
        let replicate = mnemonic.ends_with('r');
        let unknown = || self.error(format!("unknown instruction `{mnemonic}`"));
        let digit = mnemonic.get(2..3).and_then(|n| n.parse::<u8>().ok());
        let n = digit.ok_or_else(unknown)?;
        if !matches!(&mnemonic[..2], "ld" | "st")
            || mnemonic.len() != 3 + replicate as usize
            || !(1..=4).contains(&n)
            || (replicate && !load)
        {
            return Err(unknown());
        }
        if n > 1 && regs.len() != n as usize || regs.is_empty() || regs.len() > 4 {
            return Err(self.error_at(0, format!("`{mnemonic}` takes {n} registers")));
        }
        let post = match ops.get(2) {
            Some(Operand::Reg(g)) => Some(*g),
            _ => None,
        };
        let cut = if post.is_some() { 2 } else { ops.len() };
        self.count(ops, &[2, 3])?;
        let (base, offset, writeback) = self.address(&ops[..cut], 1)?;
        let Some(Operand::Mem { base: base_reg, .. }) = ops.get(1) else {
            unreachable!()
        };
        let base_reg = *base_reg;
        let first = regs[0];
        let lane = match first.form {
            Form::Lanes(_, b) | Form::Element(b, _) => b,
            Form::Scalar(_) | Form::Alternate(..) => {
                return Err(self.error_at(0, "expected lanes such as `v0.4s`"));
            }
        };
        let at = |k: u32| offset.wrapping_add(k as i32);
        match first.form {
            Form::Element(_, index) => {
                for (r, v) in regs.iter().enumerate() {
                    let start = at(r as u32 * lane as u32);
                    if load {
                        let words = self.load_lane(base, start, lane);
                        self.write_vector(*v, &words);
                    } else {
                        let e = Vreg {
                            form: Form::Element(lane, index),
                            ..*v
                        };
                        let words = self.read_vector(e);
                        self.store_lane(base, start, lane, &words);
                    }
                }
            }
            _ if replicate => {
                let mut values = Vec::new();
                for r in 0..regs.len() as u32 {
                    values.push(self.load_lane(base, at(r * lane as u32), lane));
                }
                for (v, value) in regs.iter().zip(values) {
                    let words = self.replicate(&value, lane, v.bytes());
                    self.write_vector(*v, &words);
                }
            }
            _ => {
                let bytes = first.bytes() as u32;
                let count = first.bytes() / lane;
                let total = bytes * regs.len() as u32;
                let shape = Shape { count, lane };
                if load {
                    let loaded: Words = (0..total / 4)
                        .map(|w| self.load_word(base, at(4 * w), 4))
                        .collect();
                    let memory = Source::Lanes(loaded);
                    let per = bytes as usize / 4;
                    let mut results = Vec::new();
                    for r in 0..regs.len() as u8 {
                        let words = if n == 1 {
                            let Source::Lanes(w) = &memory else {
                                unreachable!()
                            };
                            w[r as usize * per..(r as usize + 1) * per].to_vec()
                        } else {
                            self.build(shape, |s, k| s.lane(&memory, lane, k * n + r, false))
                        };
                        results.push(words);
                    }
                    for (v, words) in regs.iter().zip(results) {
                        self.write_vector(*v, &words);
                    }
                } else {
                    let sources: Vec<Source> =
                        regs.iter().map(|v| Source::Lanes(whole(*v))).collect();
                    let all = Shape {
                        count: count * regs.len() as u8,
                        lane,
                    };
                    let words = if n == 1 {
                        sources
                            .iter()
                            .flat_map(|s| match s {
                                Source::Lanes(w) => w[..bytes as usize / 4].to_vec(),
                                _ => unreachable!(),
                            })
                            .collect()
                    } else {
                        self.build(all, |s, k| {
                            s.lane(&sources[(k % n) as usize], lane, k / n, false)
                        })
                    };
                    for (w, &src) in words.iter().enumerate() {
                        self.push(Op::Store {
                            src,
                            base,
                            offset: at(4 * w as u32),
                            size: 4,
                        });
                    }
                }
            }
        }
        match post {
            Some(g) => {
                let old = self.read_as(base_reg, true);
                let step = self.read_as(g, true);
                let new = self.add(&old, &step);
                self.write(
                    Gpr {
                        wide: true,
                        ..base_reg
                    },
                    &new,
                );
            }
            None => self.update_base(writeback),
        }
        Ok(())
    }

    pub(crate) fn load_lane(&mut self, base: Reg, offset: i32, lane: u8) -> Words {
        (0..i32::from(lane.div_ceil(4)))
            .map(|w| self.load_word(base, offset.wrapping_add(4 * w), lane.min(4)))
            .collect()
    }

    pub(crate) fn store_lane(&mut self, base: Reg, offset: i32, lane: u8, words: &[Value]) {
        let size = lane.min(4);
        for (w, &src) in words.iter().enumerate() {
            self.push(Op::Store {
                src,
                base,
                offset: offset.wrapping_add(4 * w as i32),
                size,
            });
        }
    }
}

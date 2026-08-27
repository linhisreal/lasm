//! Counts of lanes, and what adds them to a register.

use lasm_ir::{BinOp, Value};

use super::super::neon::whole;
use super::super::ops::{Lowerer, ZERO};
use super::{Result, plain, shape};
use crate::a64::parser::{Form, Gpr, Modifier, Operand, Preg, Use};

/// `sqincd` as `sqinc` and the bytes of a lane; `incp` counts a predicate's and gives 0.
fn parts(mnemonic: &str) -> Option<(&str, u8)> {
    let (name, last) = mnemonic.split_at_checked(mnemonic.len().checked_sub(1)?)?;
    let lane = match last {
        "b" => 1,
        "h" => 2,
        "w" => 4,
        "d" => 8,
        "p" => 0,
        _ => return None,
    };
    let known = match name {
        "cnt" => lane > 0,
        "inc" | "dec" | "sqinc" | "sqdec" | "uqinc" | "uqdec" => true,
        _ => false,
    };
    known.then_some((name, lane))
}

const SIZES: &[&str] = &["rdvl", "addvl", "addpl", "rdsvl", "addsvl", "addspl"];

pub(super) fn is_count(mnemonic: &str) -> bool {
    parts(mnemonic).is_some() || SIZES.contains(&mnemonic)
}

impl Lowerer<'_> {
    pub(super) fn counted(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        if SIZES.contains(&mnemonic) {
            let reads = mnemonic.starts_with("rd");
            self.count(ops, &[if reads { 2 } else { 3 }])?;
            let d = self.reg(ops, 0)?;
            let n = self.int(ops, ops.len() - 1, -32, 31)?;
            let bytes = if mnemonic.ends_with("vl") { 16 } else { 2 };
            let by = self.imm(n * bytes, true);
            let r = if reads {
                by
            } else {
                let x = self.read(self.reg(ops, 1)?);
                self.add(&x, &by)
            };
            self.write(d, &r);
            return Ok(true);
        }
        let Some((name, lane)) = parts(mnemonic) else {
            return Ok(false);
        };
        let by = match lane {
            0 => {
                let Preg {
                    form: Use::Lanes(lane),
                    ..
                } = self.preg(ops, 1)?
                else {
                    return Err(self.error_at(1, "expected lanes such as `p0.s`"));
                };
                let p = self.flags_of(ops, 1)?;
                self.lanes_on(p, lane)
            }
            _ => {
                let narrow = matches!(ops.get(1), Some(Operand::Reg(_)));
                let i = 1 + usize::from(narrow);
                let mul = match ops.get(i + 1) {
                    None => 1,
                    Some(Operand::Modifier(Modifier::Mul(n))) => u32::from(*n),
                    Some(_) => return Err(self.error_at(i + 1, "expected `mul #n`")),
                };
                Value::Imm(self.pattern(ops, i, 16 / lane)? * mul)
            }
        };
        if name == "cnt" {
            let d = self.reg(ops, 0)?;
            self.write(d, &[by, ZERO]);
            return Ok(true);
        }
        let add = name.ends_with("inc");
        let (saturates, signed) = (name.contains('q'), name.starts_with('s'));
        if let Some(Operand::Scalable(d)) = ops.first() {
            let d = *d;
            let Form::Lanes(_, lane) = d.form else {
                return Err(self.error_at(0, "expected lanes such as `z0.s`"));
            };
            let from = self.source(&[plain(&ops[0])], 0, lane)?;
            debug_assert_eq!(whole(d).len(), 4);
            let r = self.quietly(|s| {
                s.build(shape(lane), |s, k| {
                    let x = s.lane(&from, lane, k, signed);
                    let by = &[by, ZERO][..x.len()];
                    match (saturates, add) {
                        (true, _) => s.bounded_add(add, signed, &x, by, 8 * u32::from(lane)),
                        (_, true) => s.add(&x, by),
                        _ => s.sub(&x, by),
                    }
                })
            });
            self.put(d, &r);
            return Ok(true);
        }
        let d = self.reg(ops, 0)?;
        // `sqincb x0, w0` counts in 32 bits and extends the result.
        let narrow = !d.wide
            || matches!(ops.get(if lane == 0 { 2 } else { 1 }), Some(Operand::Reg(g)) if !g.wide);
        let x = self.read(Gpr { wide: !narrow, ..d });
        let by = &[by, ZERO][..x.len()];
        let r = if saturates {
            self.quietly(|s| s.bounded_add(add, signed, &x, by, 32 * by.len() as u32))
        } else if add {
            self.add(&x, by)
        } else {
            self.sub(&x, by)
        };
        let high = match r.get(1) {
            Some(&high) => high,
            None if signed => self.bin(BinOp::Sra, r[0], Value::Imm(31)),
            None => ZERO,
        };
        self.write(Gpr { wide: true, ..d }, &[r[0], high]);
        Ok(true)
    }
}

//! LSE atomics. With one thread they are a load, an operation and a store.

use lasm_ir::{BinOp, Cond as IrCond, Diagnostic, Op, Value};

use super::ops::{Lowerer, Words};
use crate::a64::parser::{Gpr, Operand, ZR};

type Result<T> = std::result::Result<T, Diagnostic>;

const OPS: &[&str] = &["add", "clr", "eor", "set", "smax", "smin", "umax", "umin"];

impl Lowerer<'_> {
    /// Lowers `ld<op>`, `st<op>`, `swp` and `cas` in all their orderings and sizes.
    pub(crate) fn atomic(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        let (rest, size) = match mnemonic.strip_suffix('b') {
            Some(r) => (r, Some(1)),
            None => match mnemonic.strip_suffix('h') {
                Some(r) => (r, Some(2)),
                None => (mnemonic, None),
            },
        };
        let base = ["al", "a", "l"]
            .iter()
            .find_map(|o| rest.strip_suffix(o).filter(|b| known(b)))
            .unwrap_or(rest);
        if !known(base) {
            return Ok(false);
        }
        let store_only = base.starts_with("st");
        self.count(ops, &[if store_only { 2 } else { 3 }])?;
        let rs = self.reg(ops, 0)?;
        let rt = if store_only {
            Gpr { n: ZR, ..rs }
        } else {
            self.reg(ops, 1)?
        };
        let wide = rs.wide && size.is_none();
        let size = size.unwrap_or(if wide { 8 } else { 4 });
        let at = if store_only { 1 } else { 2 };
        let (addr, offset, _) = self.address(ops, at)?;
        let old = self.load_words(addr, offset, size, false, wide);
        let s = self.read_as(rs, wide);
        let new = match base {
            "swp" => s.clone(),
            "cas" => {
                let expected = self.narrowed(&s, size);
                let t = self.read_as(rt, wide);
                let test = if wide {
                    self.test64(IrCond::Eq, &old, &expected)
                } else {
                    (IrCond::Eq, old[0], expected[0])
                };
                old.iter()
                    .zip(&t)
                    .map(|(&o, &v)| self.select(test, v, o))
                    .collect()
            }
            _ => {
                let op = &base[2..];
                match op {
                    "add" => self.add(&old, &s),
                    "clr" => {
                        let ns = self.not(&s);
                        self.logic(BinOp::And, &old, &ns)
                    }
                    "eor" => self.logic(BinOp::Xor, &old, &s),
                    "set" => self.logic(BinOp::Or, &old, &s),
                    _ => {
                        let signed = op.starts_with('s');
                        let (a, b) = if signed && size < 4 {
                            (
                                self.extend(&old, size, true, 1),
                                self.extend(&s, size, true, 1),
                            )
                        } else {
                            (old.clone(), self.narrowed(&s, size))
                        };
                        let less = match (signed, wide) {
                            (true, true) => self.test64(IrCond::Lt, &a, &b),
                            (false, true) => self.test64(IrCond::Ltu, &a, &b),
                            (true, false) => (IrCond::Lt, a[0], b[0]),
                            (false, false) => (IrCond::Ltu, a[0], b[0]),
                        };
                        let max = op.ends_with("max");
                        old.iter()
                            .zip(&s)
                            .map(|(&o, &v)| {
                                if max {
                                    self.select(less, v, o)
                                } else {
                                    self.select(less, o, v)
                                }
                            })
                            .collect()
                    }
                }
            }
        };
        if size == 8 {
            for (w, &src) in new.iter().enumerate() {
                self.push(Op::Store {
                    src,
                    base: addr,
                    offset: offset.wrapping_add(4 * w as i32),
                    size: 4,
                });
            }
        } else {
            self.push(Op::Store {
                src: new[0],
                base: addr,
                offset,
                size,
            });
        }
        let result = if base == "cas" { rs } else { rt };
        self.write(result, &old);
        Ok(true)
    }

    // The low `size` bytes of `a`, which a byte or halfword compare reads.
    fn narrowed(&mut self, a: &[Value], size: u8) -> Words {
        match size {
            1 => vec![self.bin(BinOp::And, a[0], Value::Imm(0xFF))],
            2 => vec![self.bin(BinOp::And, a[0], Value::Imm(0xFFFF))],
            _ => a.to_vec(),
        }
    }
}

fn known(base: &str) -> bool {
    matches!(base, "swp" | "cas")
        || ["ld", "st"]
            .iter()
            .any(|p| base.strip_prefix(p).is_some_and(|op| OPS.contains(&op)))
}

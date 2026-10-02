//! LSE atomics. With one thread they are a load, an operation and a store.

use lasm_ir::{BinOp, Cond as IrCond, Diagnostic, Op, Value};

use super::ops::{Lowerer, Words};
use crate::a64::parser::{Gpr, Operand, ZR};

type Result<T> = std::result::Result<T, Diagnostic>;

const OPS: &[&str] = &["add", "clr", "eor", "set", "smax", "smin", "umax", "umin"];

impl Lowerer<'_> {
    /// Lowers `ld<op>`, `st<op>`, `swp` and `cas` in all their orderings and sizes.
    pub(crate) fn atomic(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        if let "casp" | "caspa" | "caspl" | "caspal" = mnemonic {
            self.compare_and_swap_pair(ops)?;
            return Ok(true);
        }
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

    /// `casp x0, x1, x2, x3, [x4]`: both registers of a pair or neither.
    fn compare_and_swap_pair(&mut self, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[5])?;
        let regs = [0, 1, 2, 3].map(|at| self.reg(ops, at));
        let [s, s2, t, t2] = regs;
        let (s, s2, t, t2) = (s?, s2?, t?, t2?);
        let pair = |a: Gpr, b: Gpr| a.n.is_multiple_of(2) && (b.n == a.n + 1 || a.n == 30);
        let wide = s.wide;
        if !pair(s, s2) || !pair(t, t2) || [s2, t, t2].iter().any(|r| r.wide != wide) {
            return Err(
                self.error("`casp` takes two pairs of registers, each an even one and the next")
            );
        }
        let (addr, offset, _) = self.address(ops, 4)?;
        let size = if wide { 8 } else { 4 };
        let mut old = self.load_words(addr, offset, size, false, wide);
        old.extend(self.load_words(addr, offset.wrapping_add(size.into()), size, false, wide));
        let mut expected = self.read_as(s, wide);
        expected.extend(self.read_as(s2, wide));
        let mut new = self.read_as(t, wide);
        new.extend(self.read_as(t2, wide));
        let mut differ = Value::Imm(0);
        for (&a, &b) in old.iter().zip(&expected) {
            let bits = self.bin(BinOp::Xor, a, b);
            differ = self.bin(BinOp::Or, differ, bits);
        }
        let same = (IrCond::Eq, differ, Value::Imm(0));
        for (w, (&o, &v)) in old.iter().zip(&new).enumerate() {
            let src = self.select(same, v, o);
            self.push(Op::Store {
                src,
                base: addr,
                offset: offset.wrapping_add(4 * w as i32),
                size: 4,
            });
        }
        let (low, high) = old.split_at(old.len() / 2);
        self.write(s, low);
        self.write(s2, high);
        Ok(())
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

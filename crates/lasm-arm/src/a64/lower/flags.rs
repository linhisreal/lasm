//! NZCV. Every flag-setting instruction writes the four flag slots, and the optimizer drops
//! those writes where nothing reads them. A reader later in the same block instead compares the
//! producer's operands directly, so `cmp w0, w1` + `b.lt` becomes one branch on `w0 < w1`.

use lasm_ir::{BinOp, Cond as IrCond, Reg, Value};

use super::ops::{Lowerer, Words, ZERO, slot};
use super::{FIRST_TEMP, NZCV, SAVED};
use crate::a64::parser::Gpr;
use crate::common::cond::Cond;

/// How the flags came from the operands.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub(crate) enum Kind {
    /// `a - b`: `subs`, `cmp`, `negs`.
    Sub,
    /// `a + b`: `adds`, `cmn`.
    Add,
    /// A logical result with C and V clear: `ands`, `tst`, `bics`.
    Logic,
    /// `fcmp`: `r` is the comparison's order, 0 greater, 1 less, 2 equal, 3 unordered.
    Float,
    /// An A32 logical result: N and Z from it, C from the shifter or kept, V kept.
    Nz,
}

/// A flag producer that a later reader in its block can compare directly.
#[derive(Debug, Clone)]
pub(crate) struct Fusion {
    kind: Kind,
    a: Words,
    b: Words,
    r: Words,
}

impl Fusion {
    /// The registers the fused form reads; writing any of them ends it.
    pub(crate) fn reads(&self) -> Vec<Reg> {
        (self.a.iter().chain(&self.b).chain(&self.r))
            .filter_map(|v| match v {
                Value::Reg(r) => Some(*r),
                Value::Imm(_) => None,
            })
            .collect()
    }
}

/// A condition as one IR comparison.
pub(crate) type Test = (IrCond, Value, Value);

/// The C flag's slot.
pub(crate) const CARRY: Value = Value::Reg(Reg(NZCV + 2));

const ALWAYS: Test = (IrCond::Eq, ZERO, ZERO);
const NEVER: Test = (IrCond::Ne, ZERO, ZERO);

fn flag(n: u16) -> Value {
    Value::Reg(Reg(NZCV + n))
}

impl Lowerer<'_> {
    /// `a + b + carry`, its carry out and its signed overflow.
    pub(crate) fn add_carry(&mut self, a: Value, b: Value, carry: Value) -> (Value, Value, Value) {
        let t = self.bin(BinOp::Add, a, b);
        let c1 = self.set(IrCond::Ltu, t, a);
        let r = self.bin(BinOp::Add, t, carry);
        let c2 = self.set(IrCond::Ltu, r, t);
        let c = self.bin(BinOp::Or, c1, c2);
        let x = self.bin(BinOp::Xor, a, r);
        let y = self.bin(BinOp::Xor, b, r);
        let both = self.bin(BinOp::And, x, y);
        let v = self.bin(BinOp::Srl, both, Value::Imm(31));
        (r, c, v)
    }

    /// N, Z, C and V of `r`, which is `a - b`, `a + b` or a logical result.
    pub(crate) fn nzcv_of(
        &mut self,
        kind: Kind,
        a: &[Value],
        b: &[Value],
        r: &[Value],
    ) -> [Value; 4] {
        let top = r.len() - 1;
        let n = self.set(IrCond::Lt, r[top], ZERO);
        let zero = self.is_zero(r);
        let z = self.set(zero.0, zero.1, zero.2);
        let (c, v) = match kind {
            Kind::Logic | Kind::Float | Kind::Nz => (ZERO, ZERO),
            Kind::Sub => {
                // C is "no borrow": a >= b unsigned.
                let c = if a.len() == 1 {
                    self.set(IrCond::Geu, a[0], b[0])
                } else {
                    let below = self.compare64(IrCond::Ltu, a, b);
                    self.bin(BinOp::Xor, below, Value::Imm(1))
                };
                let x = self.bin(BinOp::Xor, a[top], b[top]);
                let y = self.bin(BinOp::Xor, a[top], r[top]);
                let both = self.bin(BinOp::And, x, y);
                (c, self.bin(BinOp::Srl, both, Value::Imm(31)))
            }
            Kind::Add => {
                // C is the carry out: the sum wrapped below `a`.
                let c = if a.len() == 1 {
                    self.set(IrCond::Ltu, r[0], a[0])
                } else {
                    self.compare64(IrCond::Ltu, r, a)
                };
                let x = self.bin(BinOp::Xor, a[top], r[top]);
                let y = self.bin(BinOp::Xor, b[top], r[top]);
                let both = self.bin(BinOp::And, x, y);
                (c, self.bin(BinOp::Srl, both, Value::Imm(31)))
            }
        };
        [n, z, c, v]
    }

    /// Writes `r` to `dst` and the flags of `r` to NZCV, and leaves the fused form for readers.
    pub(crate) fn produce(&mut self, kind: Kind, dst: Gpr, a: &[Value], b: &[Value], r: &[Value]) {
        let flags = self.nzcv_of(kind, a, b, r);
        // The fused form must still hold after this instruction, so it may not name a temp or
        // a register this instruction overwrites.
        let written: Vec<Reg> = slot(dst).map_or(Vec::new(), |lo| vec![lo, Reg(lo.0 + 1)]);
        let keep = |words: &[Value], at: u16, this: &mut Self| -> Words {
            (words.iter().enumerate())
                .map(|(w, &v)| match v {
                    Value::Reg(reg) if reg.0 >= FIRST_TEMP || written.contains(&reg) => {
                        let saved = Reg(SAVED + at + w as u16);
                        this.mov(saved, v);
                        Value::Reg(saved)
                    }
                    other => other,
                })
                .collect()
        };
        let a_kept = keep(a, 0, self);
        let b_kept = keep(b, 2, self);
        let r_kept = if slot(dst).is_some() {
            None
        } else {
            Some(keep(r, 4, self))
        };
        self.write(dst, r);
        let r_kept = r_kept.unwrap_or_else(|| self.read(dst));
        for (n, value) in flags.into_iter().enumerate() {
            self.mov(Reg(NZCV + n as u16), value);
        }
        self.produced = Some(Some(Fusion {
            kind,
            a: a_kept,
            b: b_kept,
            r: r_kept,
        }));
    }

    /// Writes `r` to `dst`, N and Z of `r`, and C if the shifter gave one; V stays.
    pub(crate) fn produce_nz(&mut self, dst: Gpr, r: Value, carry: Option<Value>) {
        let n = self.set(IrCond::Lt, r, ZERO);
        let z = self.set(IrCond::Eq, r, ZERO);
        let kept = match (slot(dst), r) {
            (Some(_), _) | (None, Value::Imm(_)) => None,
            (None, v) => {
                let saved = Reg(SAVED + 4);
                self.mov(saved, v);
                Some(Value::Reg(saved))
            }
        };
        self.write(dst, &[r]);
        let r_kept = kept.unwrap_or_else(|| match slot(dst) {
            Some(_) => self.read(dst)[0],
            None => r,
        });
        self.mov(Reg(NZCV), n);
        self.mov(Reg(NZCV + 1), z);
        if let Some(c) = carry {
            self.mov(Reg(NZCV + 2), c);
        }
        self.produced = Some(Some(Fusion {
            kind: Kind::Nz,
            a: Vec::new(),
            b: Vec::new(),
            r: vec![r_kept],
        }));
    }

    /// Sets NZCV from a float comparison and leaves its order for fused readers.
    pub(crate) fn produce_order(&mut self, order: Value, flags: [Value; 4]) {
        let saved = Reg(SAVED + 4);
        self.mov(saved, order);
        for (n, value) in flags.into_iter().enumerate() {
            self.mov(Reg(NZCV + n as u16), value);
        }
        self.produced = Some(Some(Fusion {
            kind: Kind::Float,
            a: Vec::new(),
            b: Vec::new(),
            r: vec![Value::Reg(saved)],
        }));
    }

    /// Sets NZCV to given values, with no fused form.
    pub(crate) fn set_nzcv(&mut self, flags: [Value; 4]) {
        for (n, value) in flags.into_iter().enumerate() {
            self.mov(Reg(NZCV + n as u16), value);
        }
        self.produced = Some(None);
    }

    /// The condition `c` on the current flags, as one comparison.
    pub(crate) fn test(&mut self, c: Cond) -> Test {
        if c == Cond::Al {
            return ALWAYS;
        }
        if let Some(fusion) = self.fusion.clone()
            && let Some(test) = self.fused(&fusion, c)
        {
            return test;
        }
        self.on_nzcv(c)
    }

    fn on_nzcv(&mut self, c: Cond) -> Test {
        let (n, z, carry, v) = (flag(0), flag(1), flag(2), flag(3));
        match c {
            Cond::Eq => (IrCond::Ne, z, ZERO),
            Cond::Ne => (IrCond::Eq, z, ZERO),
            Cond::Hs => (IrCond::Ne, carry, ZERO),
            Cond::Lo => (IrCond::Eq, carry, ZERO),
            Cond::Mi => (IrCond::Ne, n, ZERO),
            Cond::Pl => (IrCond::Eq, n, ZERO),
            Cond::Vs => (IrCond::Ne, v, ZERO),
            Cond::Vc => (IrCond::Eq, v, ZERO),
            // C set and Z clear: C > Z as 0 or 1.
            Cond::Hi => (IrCond::Gtu, carry, z),
            Cond::Ls => (IrCond::Leu, carry, z),
            Cond::Ge => (IrCond::Eq, n, v),
            Cond::Lt => (IrCond::Ne, n, v),
            Cond::Gt | Cond::Le => {
                let differ = self.bin(BinOp::Xor, n, v);
                let either = self.bin(BinOp::Or, differ, z);
                let cond = if c == Cond::Gt {
                    IrCond::Eq
                } else {
                    IrCond::Ne
                };
                (cond, either, ZERO)
            }
            Cond::Al => ALWAYS,
        }
    }

    fn fused(&mut self, f: &Fusion, c: Cond) -> Option<Test> {
        let wide = f.r.len() == 2;
        match f.kind {
            Kind::Float => {
                let order = f.r[0];
                let is = |cond, n| Some((cond, order, Value::Imm(n)));
                match c {
                    Cond::Eq => is(IrCond::Eq, 2),
                    Cond::Ne => is(IrCond::Ne, 2),
                    Cond::Mi | Cond::Lo => is(IrCond::Eq, 1),
                    Cond::Pl | Cond::Hs => is(IrCond::Ne, 1),
                    Cond::Gt => is(IrCond::Eq, 0),
                    Cond::Le => is(IrCond::Ne, 0),
                    Cond::Vs => is(IrCond::Eq, 3),
                    Cond::Vc => is(IrCond::Ne, 3),
                    // Greater or equal is an even order, less or unordered an odd one.
                    Cond::Ge | Cond::Lt => {
                        let odd = self.bin(BinOp::And, order, Value::Imm(1));
                        let cond = if c == Cond::Ge {
                            IrCond::Eq
                        } else {
                            IrCond::Ne
                        };
                        Some((cond, odd, ZERO))
                    }
                    // Greater or unordered is order 0 or 3, which `order - 1` wraps to 2 or more.
                    Cond::Hi | Cond::Ls => {
                        let less = self.bin(BinOp::Sub, order, Value::Imm(1));
                        let cond = if c == Cond::Hi {
                            IrCond::Geu
                        } else {
                            IrCond::Ltu
                        };
                        Some((cond, less, Value::Imm(2)))
                    }
                    Cond::Al => None,
                }
            }
            Kind::Sub => {
                let ir = match c {
                    Cond::Eq => IrCond::Eq,
                    Cond::Ne => IrCond::Ne,
                    Cond::Hs => IrCond::Geu,
                    Cond::Lo => IrCond::Ltu,
                    Cond::Hi => IrCond::Gtu,
                    Cond::Ls => IrCond::Leu,
                    Cond::Ge => IrCond::Ge,
                    Cond::Lt => IrCond::Lt,
                    Cond::Gt => IrCond::Gt,
                    Cond::Le => IrCond::Le,
                    _ => return None,
                };
                if !wide {
                    return Some((ir, f.a[0], f.b[0]));
                }
                Some(self.test64(ir, &f.a, &f.b))
            }
            Kind::Add | Kind::Logic | Kind::Nz if matches!(c, Cond::Eq | Cond::Ne) => {
                let (_, x, y) = self.is_zero(&f.r);
                let ir = if c == Cond::Eq {
                    IrCond::Eq
                } else {
                    IrCond::Ne
                };
                Some((ir, x, y))
            }
            Kind::Add => None,
            Kind::Nz => match c {
                Cond::Mi => Some((IrCond::Lt, f.r[0], ZERO)),
                Cond::Pl => Some((IrCond::Ge, f.r[0], ZERO)),
                _ => None,
            },
            Kind::Logic => {
                let top = f.r[f.r.len() - 1];
                Some(match c {
                    Cond::Mi | Cond::Lt => (IrCond::Lt, top, ZERO),
                    Cond::Pl | Cond::Ge => (IrCond::Ge, top, ZERO),
                    Cond::Gt if !wide => (IrCond::Gt, top, ZERO),
                    Cond::Le if !wide => (IrCond::Le, top, ZERO),
                    Cond::Gt | Cond::Le => {
                        let ir = if c == Cond::Gt {
                            IrCond::Gt
                        } else {
                            IrCond::Le
                        };
                        self.test64(ir, &f.r, &[ZERO, ZERO])
                    }
                    Cond::Hs | Cond::Hi | Cond::Vs => NEVER,
                    Cond::Lo | Cond::Ls | Cond::Vc => ALWAYS,
                    _ => return None,
                })
            }
        }
    }

    /// Any comparison of two 64-bit values, as one IR comparison.
    pub(crate) fn test64(&mut self, ir: IrCond, a: &[Value], b: &[Value]) -> Test {
        let (strict, negate) = match ir {
            IrCond::Eq | IrCond::Ne => {
                let x = self.bin(BinOp::Xor, a[0], b[0]);
                let y = self.bin(BinOp::Xor, a[1], b[1]);
                let any = self.bin(BinOp::Or, x, y);
                return (ir, any, ZERO);
            }
            // Against zero, the sign of the high word decides.
            IrCond::Lt | IrCond::Ge if b == [ZERO, ZERO] => return (ir, a[1], ZERO),
            IrCond::Lt => (IrCond::Lt, false),
            IrCond::Ge => (IrCond::Lt, true),
            IrCond::Gt => (IrCond::Gt, false),
            IrCond::Le => (IrCond::Gt, true),
            IrCond::Ltu => (IrCond::Ltu, false),
            IrCond::Geu => (IrCond::Ltu, true),
            IrCond::Gtu => (IrCond::Gtu, false),
            IrCond::Leu => (IrCond::Gtu, true),
        };
        let holds = self.compare64(strict, a, b);
        (if negate { IrCond::Eq } else { IrCond::Ne }, holds, ZERO)
    }

    /// 1 if `a < b` or `a > b` (as `strict` says, signed or not) for 64-bit values, else 0.
    pub(crate) fn compare64(&mut self, strict: IrCond, a: &[Value], b: &[Value]) -> Value {
        let low = match strict {
            IrCond::Lt | IrCond::Ltu => IrCond::Ltu,
            _ => IrCond::Gtu,
        };
        let high = self.set(strict, a[1], b[1]);
        let tie = self.set(IrCond::Eq, a[1], b[1]);
        let below = self.set(low, a[0], b[0]);
        let tied = self.bin(BinOp::And, tie, below);
        self.bin(BinOp::Or, high, tied)
    }
}

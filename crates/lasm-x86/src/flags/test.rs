use lasm_ir::{BinOp, Cond, Diagnostic, Op, Value};

use super::{Flags, Kind, Test};
use crate::lower::Lowerer;

pub(crate) fn base(name: &str) -> Option<(&'static str, bool)> {
    Some(match name {
        "o" => ("o", false),
        "no" => ("o", true),
        "b" | "c" | "nae" => ("b", false),
        "ae" | "nb" | "nc" => ("b", true),
        "e" | "z" => ("e", false),
        "ne" | "nz" => ("e", true),
        "be" | "na" => ("be", false),
        "a" | "nbe" => ("be", true),
        "s" => ("s", false),
        "ns" => ("s", true),
        "p" | "pe" => ("p", false),
        "np" | "po" => ("p", true),
        "l" | "nge" => ("l", false),
        "ge" | "nl" => ("l", true),
        "le" | "ng" => ("le", false),
        "g" | "nle" => ("le", true),
        _ => return None,
    })
}

impl Lowerer<'_> {
    pub(crate) fn set(&mut self, test: Test) -> Value {
        let dst = self.temp();
        self.push(Op::Set {
            dst,
            cond: test.cond,
            a: test.a,
            b: test.b,
        });
        Value::Reg(dst)
    }

    pub(crate) fn truthy(&self, value: Value) -> Test {
        Test {
            cond: Cond::Ne,
            a: value,
            b: Value::Imm(0),
        }
    }

    fn signed_words(&mut self, words: &[Value], size: u8) -> Vec<Value> {
        if size >= 4 {
            return words.to_vec();
        }
        self.sign_extend(words[0], size, 4)
    }

    fn equal(&mut self, a: &[Value], b: &[Value]) -> Test {
        if a.len() == 1 {
            return Test {
                cond: Cond::Eq,
                a: a[0],
                b: b[0],
            };
        }
        let lo = self.bin(BinOp::Xor, a[0], b[0]);
        let hi = self.bin(BinOp::Xor, a[1], b[1]);
        let any = self.bin(BinOp::Or, lo, hi);
        Test {
            cond: Cond::Eq,
            a: any,
            b: Value::Imm(0),
        }
    }

    fn less(&mut self, a: &[Value], b: &[Value], signed: bool) -> Test {
        let high = if signed { Cond::Lt } else { Cond::Ltu };
        if a.len() == 1 {
            return Test {
                cond: high,
                a: a[0],
                b: b[0],
            };
        }
        let above = self.set(Test {
            cond: high,
            a: a[1],
            b: b[1],
        });
        let same = self.set(Test {
            cond: Cond::Eq,
            a: a[1],
            b: b[1],
        });
        let low = self.set(Test {
            cond: Cond::Ltu,
            a: a[0],
            b: b[0],
        });
        let both = self.bin(BinOp::And, same, low);
        let result = self.bin(BinOp::Or, above, both);
        self.truthy(result)
    }

    pub(crate) fn top_word(words: &[Value]) -> Value {
        words[words.len() - 1]
    }

    fn negative(&mut self, words: &[Value], size: u8) -> Test {
        let top = Self::top_word(words);
        if size >= 4 {
            return Test {
                cond: Cond::Lt,
                a: top,
                b: Value::Imm(0),
            };
        }
        let bit = self.bin(BinOp::And, top, Value::Imm(1 << (8 * size - 1)));
        self.truthy(bit)
    }

    pub(crate) fn zero(&mut self, words: &[Value]) -> Test {
        let zeros = vec![Value::Imm(0); words.len()];
        self.equal(words, &zeros)
    }

    fn either(&mut self, x: Test, y: Test) -> Test {
        let (x, y) = (self.set(x), self.set(y));
        let any = self.bin(BinOp::Or, x, y);
        self.truthy(any)
    }

    fn differ(&mut self, x: Test, y: Test) -> Test {
        let (x, y) = (self.set(x), self.set(y));
        let diff = self.bin(BinOp::Xor, x, y);
        self.truthy(diff)
    }

    pub(crate) fn masked(&mut self, words: Vec<Value>, size: u8) -> Vec<Value> {
        if size >= 4 {
            return words;
        }
        vec![self.bin(BinOp::And, words[0], Value::Imm((1 << (8 * size)) - 1))]
    }

    fn overflow(&mut self, f: &Flags) -> Test {
        let (a, b, r) = (
            Self::top_word(&f.a),
            Self::top_word(&f.b),
            Self::top_word(&f.r),
        );
        let ar = self.bin(BinOp::Xor, a, r);
        let other = match f.kind {
            Kind::Add { .. } | Kind::Carried { sub: false } => {
                let br = self.bin(BinOp::Xor, b, r);
                self.bin(BinOp::And, ar, br)
            }
            _ => {
                let ab = self.bin(BinOp::Xor, a, b);
                self.bin(BinOp::And, ar, ab)
            }
        };
        self.negative(&[other], f.size)
    }

    pub(crate) fn test(&mut self, name: &str, f: &Flags) -> Result<Test, Diagnostic> {
        let Some((base, negated)) = base(name) else {
            return Err(self.error(format!("unknown condition `{name}`")));
        };
        let unsupported = || format!("`{name}` after `{}` is not supported", f.mnemonic);
        let reads_carry = matches!(base, "b" | "be");
        let test = match f.kind {
            Kind::Opaque => return Err(self.error(unsupported())),
            Kind::Test | Kind::Bits if base == "p" => Test::always(false),
            Kind::Saved if base == "p" => {
                let bit = self.bin(BinOp::Srl, f.r[0], Value::Imm(4));
                let bit = self.bin(BinOp::And, bit, Value::Imm(1));
                self.truthy(bit)
            }
            Kind::Bits | Kind::Saved => {
                let code = f.r[0];
                let bits = match base {
                    "b" => code,
                    "e" => self.bin(BinOp::Srl, code, Value::Imm(1)),
                    "s" => self.bin(BinOp::Srl, code, Value::Imm(2)),
                    "o" => self.bin(BinOp::Srl, code, Value::Imm(3)),
                    "be" => self.bin(BinOp::And, code, Value::Imm(3)),
                    _ => {
                        let sign = self.bin(BinOp::Srl, code, Value::Imm(2));
                        let over = self.bin(BinOp::Srl, code, Value::Imm(3));
                        let less = self.bin(BinOp::Xor, sign, over);
                        if base == "l" {
                            less
                        } else {
                            let zero = self.bin(BinOp::Srl, code, Value::Imm(1));
                            self.bin(BinOp::Or, less, zero)
                        }
                    }
                };
                let bit = if base == "be" {
                    bits
                } else {
                    self.bin(BinOp::And, bits, Value::Imm(1))
                };
                self.truthy(bit)
            }
            Kind::Compare | Kind::Test => {
                let code = f.r[0];
                match base {
                    "e" | "le" => Test {
                        cond: Cond::Geu,
                        a: code,
                        b: Value::Imm(2),
                    },
                    "b" => {
                        let odd = self.bin(BinOp::And, code, Value::Imm(1));
                        self.truthy(odd)
                    }
                    "be" => self.truthy(code),
                    "p" => Test {
                        cond: Cond::Eq,
                        a: code,
                        b: Value::Imm(3),
                    },
                    _ => Test::always(false),
                }
            }
            Kind::Logic if base == "p" && f.mnemonic == "popcnt" => Test::always(false),
            _ if base == "p" => self.parity(f.r[0]),
            Kind::Shift if !matches!(base, "e" | "s") => return Err(self.error(unsupported())),
            Kind::Sub { carry: false } | Kind::Add { carry: false } if reads_carry => {
                return Err(self.error(unsupported()));
            }
            Kind::Sub { .. } => match base {
                "e" => self.equal(&f.a.clone(), &f.b.clone()),
                "b" => self.less(&f.a.clone(), &f.b.clone(), false),
                "be" => self.less(&f.b.clone(), &f.a.clone(), false).not(),
                "l" | "le" => {
                    let a = self.signed_words(&f.a, f.size);
                    let b = self.signed_words(&f.b, f.size);
                    if base == "l" {
                        self.less(&a, &b, true)
                    } else {
                        self.less(&b, &a, true).not()
                    }
                }
                "s" => self.negative(&f.r.clone(), f.size),
                _ => {
                    let a = self.signed_words(&f.a, f.size);
                    let b = self.signed_words(&f.b, f.size);
                    let lt = self.less(&a, &b, true);
                    let sign = self.negative(&f.r.clone(), f.size);
                    self.differ(lt, sign)
                }
            },
            Kind::Add { .. } => {
                let r = f.r.clone();
                match base {
                    "e" => self.zero(&r),
                    "b" => self.less(&r, &f.a.clone(), false),
                    "be" => {
                        let carry = self.less(&r, &f.a.clone(), false);
                        let zero = self.zero(&r);
                        self.either(carry, zero)
                    }
                    "s" => self.negative(&r, f.size),
                    "o" => self.overflow(f),
                    "l" | "le" => {
                        let sign = self.negative(&r, f.size);
                        let over = self.overflow(f);
                        let less = self.differ(sign, over);
                        if base == "l" {
                            less
                        } else {
                            let zero = self.zero(&r);
                            self.either(less, zero)
                        }
                    }
                    _ => unreachable!("base conditions are listed above"),
                }
            }
            Kind::Carried { sub } => {
                let r = f.r.clone();
                match base {
                    "e" => self.zero(&r),
                    "s" => self.negative(&r, f.size),
                    "o" => self.overflow(f),
                    "b" => self.carry_out(f, sub),
                    "be" => {
                        let carry = self.carry_out(f, sub);
                        let zero = self.zero(&r);
                        self.either(carry, zero)
                    }
                    _ => {
                        let sign = self.negative(&r, f.size);
                        let over = self.overflow(f);
                        let less = self.differ(sign, over);
                        if base == "l" {
                            less
                        } else {
                            let zero = self.zero(&r);
                            self.either(less, zero)
                        }
                    }
                }
            }
            Kind::Logic | Kind::Shift => {
                let r = f.r.clone();
                match base {
                    "o" | "b" => Test::always(false),
                    "e" | "be" => self.zero(&r),
                    "s" | "l" => self.negative(&r, f.size),
                    _ => {
                        let sign = self.negative(&r, f.size);
                        let zero = self.zero(&r);
                        self.either(sign, zero)
                    }
                }
            }
        };
        Ok(if negated { test.not() } else { test })
    }

    fn parity(&mut self, r: Value) -> Test {
        // PF is set when the low byte has an even number of one bits.
        let mut x = self.bin(BinOp::And, r, Value::Imm(0xFF));
        for shift in [4, 2, 1] {
            let y = self.bin(BinOp::Srl, x, Value::Imm(shift));
            x = self.bin(BinOp::Xor, x, y);
        }
        let odd = self.bin(BinOp::And, x, Value::Imm(1));
        Test {
            cond: Cond::Eq,
            a: odd,
            b: Value::Imm(0),
        }
    }

    fn carry_out(&mut self, f: &Flags, sub: bool) -> Test {
        // sbb: `a < b`, or `a == b` with a borrow in; adc: `r < a`, or `r == a` with a carry in.
        let (x, y) = if sub {
            (f.a.clone(), f.b.clone())
        } else {
            (f.r.clone(), f.a.clone())
        };
        let other = if sub { f.r[0] } else { f.b[0] };
        let diff = self.bin(BinOp::Sub, x[0], y[0]);
        let diff = self.bin(BinOp::Sub, diff, other);
        let carry_in = self.bin(BinOp::And, diff, Value::Imm(1));
        let below = self.less(&x, &y, false);
        let below = self.set(below);
        let same = self.equal(&x, &y);
        let same = self.set(same);
        let tie = self.bin(BinOp::And, same, carry_in);
        let any = self.bin(BinOp::Or, below, tie);
        self.truthy(any)
    }
}

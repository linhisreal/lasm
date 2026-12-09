use lasm_ir::{BinOp, Cond, Diagnostic, Op, Reg, Value, WideOp};

use super::{Flags, Kind, SLOTS, Test};
use crate::lower::Lowerer;

// AF in the saved flags, worked out only in programs that can see it.
const ADJUST: u32 = 1 << 5;

impl Lowerer<'_> {
    pub fn record(&mut self, a: &[Value], b: &[Value], r: &[Value]) {
        if !self.snapshot {
            return;
        }
        if self.save {
            self.save_flags(a, b, r);
        }
        let words = [(0u16, a), (2, b), (4, r)];
        for (offset, values) in words {
            for (i, &value) in values.iter().enumerate() {
                self.push(Op::Mov {
                    dst: Reg(SLOTS + offset + i as u16),
                    src: value,
                });
            }
        }
    }

    // Flags lasm doesn't model after this producer save as clear; inc and dec keep CF.
    fn save_flags(&mut self, a: &[Value], b: &[Value], r: &[Value]) {
        let Ok((kind, mnemonic, size)) = self.producer_shape(self.item) else {
            return;
        };
        if kind == Kind::Shift {
            return;
        }
        let keep = match kind {
            Kind::Add { carry: false } | Kind::Sub { carry: false } => 1,
            _ => 0,
        };
        let adjust = self.program.adjust
            && matches!(
                kind,
                Kind::Add { .. } | Kind::Sub { .. } | Kind::Carried { .. }
            );
        let f = Flags {
            kind,
            mnemonic,
            size,
            a: a.to_vec(),
            b: b.to_vec(),
            r: r.to_vec(),
        };
        let mut saved = Value::Imm(0);
        for (bit, name) in ["b", "e", "s", "o", "p"].into_iter().enumerate() {
            if keep & (1 << bit) != 0 {
                continue;
            }
            let Ok(test) = self.test(name, &f) else {
                continue;
            };
            let set = self.set(test);
            let set = self.bin(BinOp::Sll, set, Value::Imm(bit as u32));
            saved = self.bin(BinOp::Or, saved, set);
        }
        if adjust {
            let x = self.bin(BinOp::Xor, a[0], b[0]);
            let x = self.bin(BinOp::Xor, x, r[0]);
            let x = self.bin(BinOp::Sll, x, Value::Imm(1));
            let x = self.bin(BinOp::And, x, Value::Imm(ADJUST));
            saved = self.bin(BinOp::Or, saved, x);
        }
        self.write_word(saved, keep);
    }

    // An instruction that keeps some of the flags lasm follows leaves AF alone too.
    pub fn save_word(&mut self, word: Value, keep: u32) {
        let adjust = if keep != 0 && self.program.adjust {
            ADJUST
        } else {
            0
        };
        self.write_word(word, keep | adjust);
    }

    fn write_word(&mut self, word: Value, keep: u32) {
        if !self.save {
            return;
        }
        let saved = Reg(crate::lower::SAVED_FLAGS);
        let word = if keep == 0 {
            word
        } else {
            let kept = self.bin(BinOp::And, Value::Reg(saved), Value::Imm(keep));
            self.bin(BinOp::Or, kept, word)
        };
        self.push(Op::Mov {
            dst: saved,
            src: word,
        });
        self.stored = true;
    }

    // CF and OF are set when `hi` isn't the extension of `lo`.
    pub fn save_mul(&mut self, signed: bool, lo: &[Value], hi: &[Value]) {
        let expected = if signed {
            self.bin(BinOp::Sra, Self::top_word(lo), Value::Imm(31))
        } else {
            Value::Imm(0)
        };
        let mut differ = Value::Imm(0);
        for &word in hi {
            let x = self.bin(BinOp::Xor, word, expected);
            differ = self.bin(BinOp::Or, differ, x);
        }
        let wide = self.set(self.truthy(differ));
        self.save_overflow(wide);
    }

    pub fn save_short_mul(&mut self, signed: bool, product: Value, size: u8) {
        let wide = if signed {
            let narrow = self.sign_extend(product, size, 4)[0];
            self.set(Test {
                cond: Cond::Ne,
                a: narrow,
                b: product,
            })
        } else {
            let high = self.bin(BinOp::Srl, product, Value::Imm(8 * size as u32));
            self.set(self.truthy(high))
        };
        self.save_overflow(wide);
    }

    pub fn save_imul(&mut self, a: &[Value], b: &[Value], size: u8) {
        if size <= 2 {
            let x = self.sign_extend(a[0], size, 4)[0];
            let y = self.sign_extend(b[0], size, 4)[0];
            let product = self.bin(BinOp::Mul, x, y);
            return self.save_short_mul(true, product, size);
        }
        if size == 4 {
            let lo = self.bin(BinOp::Mul, a[0], b[0]);
            let hi = self.bin(BinOp::Mulh, a[0], b[0]);
            return self.save_mul(true, &[lo], &[hi]);
        }
        let p = self.mul128(true, [a[0], a[1]], [b[0], b[1]]);
        self.save_mul(true, &p[..2], &p[2..]);
    }

    fn save_overflow(&mut self, wide: Value) {
        let both = self.bin(BinOp::Mul, wide, Value::Imm(0b1001));
        self.save_word(both, 0);
    }

    // A `%cl` count of 0 keeps every flag.
    pub fn save_rotate(&mut self, left: bool, r: &[Value], size: u8, count: Result<u32, Value>) {
        let untouched = 0b10110 | if self.program.adjust { ADJUST } else { 0 };
        let top = Self::top_word(r);
        let sign = if size >= 4 { 31 } else { 8 * size as u32 - 1 };
        let msb = self.bin(BinOp::Srl, top, Value::Imm(sign));
        let msb = self.bin(BinOp::And, msb, Value::Imm(1));
        let (carry, other) = if left {
            let low = self.bin(BinOp::And, r[0], Value::Imm(1));
            (low, low)
        } else {
            let next = self.bin(BinOp::Srl, top, Value::Imm(sign - 1));
            (msb, self.bin(BinOp::And, next, Value::Imm(1)))
        };
        let over = self.bin(BinOp::Xor, msb, other);
        let over = self.bin(BinOp::Sll, over, Value::Imm(3));
        let word = self.bin(BinOp::Or, carry, over);
        let Err(cl) = count else {
            return self.save_word(word, untouched);
        };
        let saved = Value::Reg(Reg(crate::lower::SAVED_FLAGS));
        let kept = self.bin(BinOp::And, saved, Value::Imm(untouched));
        let rotated = self.bin(BinOp::Or, kept, word);
        let mask = if size == 8 { 63 } else { 31 };
        let moved = self.bin(BinOp::And, cl, Value::Imm(mask));
        let word = self.select(moved, rotated, saved);
        self.save_word(word, 0);
    }

    // A `%cl` count of 0 keeps every flag.
    pub fn save_shift(
        &mut self,
        op: WideOp,
        a: &[Value],
        r: &[Value],
        size: u8,
        count: Result<u32, Value>,
    ) {
        let bits = 8 * size as u32;
        let mask = if size == 8 { 63 } else { 31 };
        // The last bit shifted out is the top or bottom bit of `a` shifted one place less.
        let last = match count {
            Ok(1) => a.to_vec(),
            Ok(n) if size == 8 => self.shift64(op, a, n - 1),
            Ok(n) => {
                let (binop, value) = match op {
                    WideOp::Shl => (BinOp::Sll, a[0]),
                    WideOp::Shr => (BinOp::Srl, a[0]),
                    _ => (BinOp::Sra, self.sign_extend(a[0], size, 4)[0]),
                };
                vec![self.bin(binop, value, Value::Imm(n - 1))]
            }
            Err(cl) => {
                let less = self.bin(BinOp::Sub, cl, Value::Imm(1));
                let less = self.bin(BinOp::And, less, Value::Imm(mask));
                let hi = a.get(1).copied().unwrap_or(Value::Imm(0));
                let out = self.wide(op, vec![a[0], hi, less, Value::Imm(bits)], 2);
                out[..a.len()].to_vec()
            }
        };
        let sign = if size >= 4 { 31 } else { bits - 1 };
        let top = |this: &mut Self, words: &[Value]| {
            let bit = this.bin(BinOp::Srl, Self::top_word(words), Value::Imm(sign));
            this.bin(BinOp::And, bit, Value::Imm(1))
        };
        let carry = match op {
            WideOp::Shl => top(self, &last),
            _ => self.bin(BinOp::And, last[0], Value::Imm(1)),
        };
        let over = match op {
            WideOp::Shl => {
                let msb = top(self, r);
                self.bin(BinOp::Xor, msb, carry)
            }
            WideOp::Shr => top(self, a),
            _ => Value::Imm(0),
        };
        let f = Flags {
            kind: Kind::Shift,
            mnemonic: String::new(),
            size,
            a: a.to_vec(),
            b: a.to_vec(),
            r: r.to_vec(),
        };
        let mut word = carry;
        for (bit, name) in [(1, "e"), (2, "s"), (4, "p")] {
            let Ok(test) = self.test(name, &f) else {
                continue;
            };
            let set = self.set(test);
            let set = self.bin(BinOp::Sll, set, Value::Imm(bit));
            word = self.bin(BinOp::Or, word, set);
        }
        let over = self.bin(BinOp::Sll, over, Value::Imm(3));
        let word = self.bin(BinOp::Or, word, over);
        let Err(cl) = count else {
            return self.save_word(word, 0);
        };
        let moved = self.bin(BinOp::And, cl, Value::Imm(mask));
        let saved = Value::Reg(Reg(crate::lower::SAVED_FLAGS));
        let word = self.select(moved, word, saved);
        self.save_word(word, 0);
    }

    // A repeated compare may run no times, so the flag slots start as the earlier flags.
    pub fn keep_flags_if_empty(&mut self, previous: usize, size: u8) -> Result<(), Diagnostic> {
        let old = self.producer_flags(previous, false)?;
        let flag = |this: &mut Self, name: &str| -> Result<Value, Diagnostic> {
            let test = this.test(name, &old)?;
            Ok(this.set(test))
        };
        let [zero, carry, less, sign, even] = [
            flag(self, "e")?,
            flag(self, "b")?,
            flag(self, "l")?,
            flag(self, "s")?,
            flag(self, "p")?,
        ];
        let not = |this: &mut Self, v: Value| this.bin(BinOp::Xor, v, Value::Imm(1));
        let both = |this: &mut Self, x: Value, y: Value| this.bin(BinOp::And, x, y);
        let (nonzero, nocarry, more) = (not(self, zero), not(self, carry), not(self, less));
        let above = both(self, nonzero, nocarry);
        let below = both(self, nonzero, carry);
        let a = (both(self, above, more), both(self, above, less));
        let b = (both(self, below, less), both(self, below, more));
        let odd = not(self, even);
        let low = if size == 1 {
            self.bin(BinOp::Xor, odd, sign)
        } else {
            odd
        };
        let r = (low, sign);
        let top = if size >= 4 { 31 } else { 8 * size as u32 - 1 };
        for (offset, (one, negative)) in [(0u16, a), (2, b), (4, r)] {
            let negative = self.bin(BinOp::Sll, negative, Value::Imm(top));
            let words = if size == 8 {
                vec![one, negative]
            } else {
                vec![self.bin(BinOp::Or, one, negative)]
            };
            for (i, word) in words.into_iter().enumerate() {
                self.push(Op::Mov {
                    dst: Reg(SLOTS + offset + i as u16),
                    src: word,
                });
            }
        }
        Ok(())
    }

    pub fn recorded(&self, kind: Kind, mnemonic: &str, size: u8) -> Flags {
        let words = if size == 8 { 2 } else { 1 };
        let slots = |offset: u16| -> Vec<Value> {
            (0..words)
                .map(|i| Value::Reg(Reg(SLOTS + offset + i)))
                .collect()
        };
        Flags {
            kind,
            mnemonic: mnemonic.to_string(),
            size,
            a: slots(0),
            b: slots(2),
            r: slots(4),
        }
    }

    pub fn narrow(&mut self, words: Vec<Value>, size: u8) -> Vec<Value> {
        self.masked(words, size)
    }
}

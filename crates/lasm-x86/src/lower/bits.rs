use lasm_ir::{BinOp, Cond, Diagnostic, Op, Reg, Value, WideOp};

use super::{Instr, Lowerer, SAVED_FLAGS, split};
use crate::flags::{Flags, Kind};
use crate::parser::Operand;

pub(crate) const BIT_OPS: &[&str] = &[
    "bt", "bts", "btr", "btc", "bsr", "bsf", "rep bsf", "tzcnt", "rep bsr", "lzcnt", "bswap",
    "andn", "blsi", "blsmsk", "blsr", "bextr", "bzhi", "shlx", "shrx", "sarx", "rorx", "pdep",
    "pext", "shld", "shrd", "mulx", "adcx", "adox",
];

const SAVED: Value = Value::Reg(Reg(SAVED_FLAGS));

impl Lowerer<'_> {
    pub(crate) fn bit_op(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        match instr.mnemonic {
            "bswap" => self.bswap(instr),
            "bt" | "bts" | "btr" | "btc" => self.bit_test(instr),
            "bsr" | "bsf" | "rep bsf" | "tzcnt" | "rep bsr" | "lzcnt" => self.bit_scan(instr),
            "shld" | "shrd" => self.double_shift(instr),
            "mulx" => self.mulx(instr),
            "adcx" | "adox" => self.add_carry(instr),
            _ => self.bmi(instr),
        }
    }

    fn bswap(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        self.expect_operands(ops, &[1])?;
        let size = self.size(instr)?;
        let src = self.read(&ops[0], size)?;
        let mut words: Vec<Value> = src
            .iter()
            .rev()
            .map(|&w| self.bin(BinOp::Bswap, w, Value::Imm(0)))
            .collect();
        if size == 4 {
            words.push(Value::Imm(0));
        }
        self.write(&ops[0], 8, &words)
    }

    fn bit_test(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let (ops, mnemonic) = (instr.operands, instr.mnemonic);
        self.expect_operands(ops, &[2])?;
        let size = self.size(instr)?;
        let width = 8 * size as u32;
        let mut words = self.read(&ops[0], size)?;
        let masks: Vec<Value> = match &ops[1] {
            Operand::Imm(expr) => {
                let bit = self.value(expr)? as u32 & (width - 1);
                let mask = Value::Imm(1 << (bit % 32));
                let word = (bit / 32) as usize;
                if self.save {
                    let old = self.bin(BinOp::Srl, words[word], Value::Imm(bit % 32));
                    let old = self.bin(BinOp::And, old, Value::Imm(1));
                    self.save_word(old, 0b11110);
                }
                words[word] = match mnemonic {
                    "bt" => return Ok(()),
                    "bts" => self.bin(BinOp::Or, words[word], mask),
                    "btr" => self.bin(BinOp::And, words[word], Value::Imm(!(1 << (bit % 32)))),
                    _ => self.bin(BinOp::Xor, words[word], mask),
                };
                return self.write(&ops[0], size, &words);
            }
            Operand::Reg(_) if matches!(ops[0], Operand::Reg(_)) => {
                let index = self.read(&ops[1], size)?[0];
                let bit = self.bin(BinOp::And, index, Value::Imm(width - 1));
                let low = self.bin(BinOp::And, bit, Value::Imm(31));
                let mask = self.bin(BinOp::Sll, Value::Imm(1), low);
                if words.len() == 1 {
                    vec![mask]
                } else {
                    let high = self.bin(BinOp::Srl, bit, Value::Imm(5));
                    let lo = self.select(high, Value::Imm(0), mask);
                    let hi = self.select(high, mask, Value::Imm(0));
                    vec![lo, hi]
                }
            }
            _ => {
                return Err(self.error_at(1, "the bit index must be an immediate or a register"));
            }
        };
        if self.save {
            let hits = self.logic(BinOp::And, &words, &masks);
            let any = self.any(&hits);
            let old = self.is(Cond::Ne, any, Value::Imm(0));
            self.save_word(old, 0b11110);
        }
        let words = match mnemonic {
            "bt" => return Ok(()),
            "bts" => self.logic(BinOp::Or, &words, &masks),
            "btr" => {
                let ones = vec![Value::Imm(u32::MAX); masks.len()];
                let cleared = self.logic(BinOp::Xor, &masks, &ones);
                self.logic(BinOp::And, &words, &cleared)
            }
            _ => self.logic(BinOp::Xor, &words, &masks),
        };
        self.write(&ops[0], size, &words)
    }

    // bsr/bsf leave the destination alone for a zero source; lzcnt/tzcnt give the width.
    fn bit_scan(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let (ops, mnemonic) = (instr.operands, instr.mnemonic);
        self.expect_operands(ops, &[2])?;
        let size = self.size(instr)?;
        let width = 8 * size as u32;
        let mut src = self.read(&ops[1], size)?;
        let any = self.any(&src);
        let leading = matches!(mnemonic, "bsr" | "lzcnt" | "rep bsr");
        let counts = !matches!(mnemonic, "bsr" | "bsf");
        if !leading && size == 2 {
            src[0] = self.bin(BinOp::Or, src[0], Value::Imm(0x1_0000));
        }
        let zeros = |l: &mut Self, w| l.bin(BinOp::Clz, w, Value::Imm(0));
        let mut result = match (leading, src.get(1).copied()) {
            (true, None) => zeros(self, src[0]),
            (true, Some(hi)) => {
                let high = zeros(self, hi);
                let low = zeros(self, src[0]);
                let low = self.bin(BinOp::Add, low, Value::Imm(32));
                self.select(hi, high, low)
            }
            (false, None) => self.bin(BinOp::Ctz, src[0], Value::Imm(0)),
            (false, Some(hi)) => {
                let low = self.bin(BinOp::Ctz, src[0], Value::Imm(0));
                let high = self.bin(BinOp::Ctz, hi, Value::Imm(0));
                let high = self.bin(BinOp::Add, high, Value::Imm(32));
                self.select(src[0], low, high)
            }
        };
        let span = 32 * src.len() as u32;
        if leading && !counts {
            result = self.bin(BinOp::Sub, Value::Imm(span - 1), result);
        } else if leading && span != width {
            result = self.bin(BinOp::Sub, result, Value::Imm(span - width));
        }
        if self.save {
            let empty = self.is(Cond::Eq, any, Value::Imm(0));
            let word = if counts {
                let zero = self.is(Cond::Eq, result, Value::Imm(0));
                let zero = self.bin(BinOp::Sll, zero, Value::Imm(1));
                self.bin(BinOp::Or, empty, zero)
            } else {
                self.bin(BinOp::Sll, empty, Value::Imm(1))
            };
            self.save_word(word, 0);
        }
        let words = &[result, Value::Imm(0)][..src.len()];
        let words = if counts {
            words.to_vec()
        } else {
            let old = self.read(&ops[0], size)?;
            (words.iter().zip(&old))
                .map(|(&w, &o)| self.select(any, w, o))
                .collect()
        };
        self.write(&ops[0], size, &words)
    }

    fn bmi(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let (ops, mnemonic) = (instr.operands, instr.mnemonic);
        let unary = matches!(mnemonic, "blsi" | "blsmsk" | "blsr");
        self.expect_operands(ops, if unary { &[2] } else { &[3] })?;
        let size = self.size(instr)?;
        let bits = 8 * size as u32;
        let src = self.read(&ops[1], size)?;
        let n = src.len();
        let result = match mnemonic {
            "andn" => {
                let b = self.read(&ops[2], size)?;
                let ones = vec![Value::Imm(u32::MAX); n];
                let inverted = self.logic(BinOp::Xor, &src, &ones);
                let r = self.logic(BinOp::And, &inverted, &b);
                self.save_result(&r, size, Value::Imm(0));
                r
            }
            "blsi" | "blsmsk" | "blsr" => {
                let one = split(1);
                let less = self.sub(&src, &one[..n]);
                let r = match mnemonic {
                    "blsi" => {
                        let negated = self.sub(&[Value::Imm(0); 2][..n], &src);
                        self.logic(BinOp::And, &src, &negated)
                    }
                    "blsmsk" => self.logic(BinOp::Xor, &src, &less),
                    _ => self.logic(BinOp::And, &src, &less),
                };
                if self.save {
                    let any = self.any(&src);
                    let cond = if mnemonic == "blsi" {
                        Cond::Ne
                    } else {
                        Cond::Eq
                    };
                    let carry = self.is(cond, any, Value::Imm(0));
                    self.save_result(&r, size, carry);
                }
                r
            }
            "bextr" => {
                let control = self.read(&ops[2], size)?[0];
                let start = self.bin(BinOp::And, control, Value::Imm(0xFF));
                let len = self.bin(BinOp::Srl, control, Value::Imm(8));
                let len = self.bin(BinOp::And, len, Value::Imm(0xFF));
                let shifted = self.wide_words(WideOp::Shr, &src, start, bits);
                let shifted: Vec<Value> = (shifted.iter())
                    .map(|&w| self.pick(Cond::Ltu, start, Value::Imm(bits), w, Value::Imm(0)))
                    .collect();
                let r = self.low_bits(&shifted, len, bits);
                self.save_result(&r, size, Value::Imm(0));
                r
            }
            "bzhi" => {
                let index = self.read(&ops[2], size)?[0];
                let index = self.bin(BinOp::And, index, Value::Imm(0xFF));
                let r = self.low_bits(&src, index, bits);
                if self.save {
                    let carry = self.is(Cond::Geu, index, Value::Imm(bits));
                    self.save_result(&r, size, carry);
                }
                r
            }
            "rorx" => {
                let Operand::Imm(expr) = &ops[2] else {
                    return Err(self.error_at(2, "the count must be an immediate"));
                };
                let count = Value::Imm(self.value(expr)? as u32);
                self.wide_words(WideOp::Ror, &src, count, bits)
            }
            "pdep" | "pext" => {
                let mask = self.read(&ops[2], size)?;
                let op = if mnemonic == "pdep" {
                    WideOp::Deposit
                } else {
                    WideOp::Extract
                };
                let pad = |w: &[Value]| w.get(1).copied().unwrap_or(Value::Imm(0));
                let args = vec![src[0], pad(&src), mask[0], pad(&mask)];
                self.wide(op, args, 2)[..n].to_vec()
            }
            _ => {
                let count = self.read(&ops[2], size)?[0];
                let op = match mnemonic {
                    "shlx" => WideOp::Shl,
                    "shrx" => WideOp::Shr,
                    _ => WideOp::Sar,
                };
                self.wide_words(op, &src, count, bits)
            }
        };
        self.write(&ops[0], size, &result)
    }

    // A count of 0 leaves the destination and the flags alone.
    fn double_shift(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let (ops, mnemonic) = (instr.operands, instr.mnemonic);
        self.expect_operands(ops, &[2, 3])?;
        let size = self.size(instr)?;
        let bits = 8 * size as u32;
        let mask = if size == 8 { 63 } else { 31 };
        let dst = self.read(&ops[0], size)?;
        let src = self.read(&ops[1], size)?;
        let count = match ops.get(2) {
            Some(Operand::Imm(expr)) => Value::Imm(self.value(expr)? as u32 & mask),
            Some(Operand::Reg(r)) if r.slot == super::RCX && r.size == 1 && !r.high8 => {
                let cl = self.read_reg(*r, 1)[0];
                self.bin(BinOp::And, cl, Value::Imm(mask))
            }
            None => {
                let cl = Value::Reg(Reg(super::RCX));
                self.bin(BinOp::And, cl, Value::Imm(mask))
            }
            _ => return Err(self.error_at(2, "a shift count must be an immediate or `%cl`")),
        };
        let rest = self.bin(BinOp::Sub, Value::Imm(bits), count);
        let (into, from) = if mnemonic == "shld" {
            (WideOp::Shl, WideOp::Shr)
        } else {
            (WideOp::Shr, WideOp::Shl)
        };
        let a = self.wide_words(into, &dst, count, bits);
        let b = self.wide_words(from, &src, rest, bits);
        let r = self.logic(BinOp::Or, &a, &b);
        if self.save {
            let last = if mnemonic == "shld" {
                rest
            } else {
                self.bin(BinOp::Sub, count, Value::Imm(1))
            };
            let out = self.wide_words(WideOp::Shr, &dst, last, bits);
            let carry = self.bin(BinOp::And, out[0], Value::Imm(1));
            let word = self.result_flags(&r, size, carry);
            let word = self.select(count, word, SAVED);
            self.save_word(word, 0);
        }
        let words: Vec<Value> = (r.iter().zip(&dst))
            .map(|(&w, &d)| self.select(count, w, d))
            .collect();
        self.write(&ops[0], size, &words)
    }

    fn mulx(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        self.expect_operands(ops, &[3])?;
        let size = self.size(instr)?;
        let b = self.read(&ops[2], size)?;
        let a = self.read_reg(super::gpr(super::RDX, size), size);
        let (lo, hi) = if size == 8 {
            let p = self.mul128(false, [a[0], a[1]], [b[0], b[1]]);
            (p[..2].to_vec(), p[2..].to_vec())
        } else {
            let lo = self.bin(BinOp::Mul, a[0], b[0]);
            (vec![lo], vec![self.bin(BinOp::Mulhu, a[0], b[0])])
        };
        self.write(&ops[1], size, &lo)?;
        self.write(&ops[0], size, &hi)
    }

    // adcx adds with CF and sets only CF; adox does the same with OF.
    fn add_carry(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let (ops, mnemonic) = (instr.operands, instr.mnemonic);
        self.expect_operands(ops, &[2])?;
        let size = self.size(instr)?;
        let a = self.read(&ops[0], size)?;
        let b = self.read(&ops[1], size)?;
        let flags = self.flags()?;
        let flag = if mnemonic == "adcx" { "b" } else { "o" };
        let test = self.test(flag, &flags)?;
        let carry_in = self.set(test);
        let sum = self.add(&a, &b);
        let carry = [carry_in, Value::Imm(0)];
        let total = self.add(&sum, &carry[..a.len()]);
        if self.save {
            let first = self.carried(&sum, &a);
            let second = self.carried(&total, &sum);
            let out = self.bin(BinOp::Or, first, second);
            if mnemonic == "adcx" {
                self.save_word(out, 0b11110);
            } else {
                let out = self.bin(BinOp::Sll, out, Value::Imm(3));
                self.save_word(out, 0b10111);
            }
        }
        self.write(&ops[0], size, &total)
    }

    // 1 when `r` is below `a` as an unsigned number, the carry out of an add.
    fn carried(&mut self, r: &[Value], a: &[Value]) -> Value {
        let top = r.len() - 1;
        let below = self.is(Cond::Ltu, r[top], a[top]);
        if top == 0 {
            return below;
        }
        let same = self.is(Cond::Eq, r[1], a[1]);
        let low = self.is(Cond::Ltu, r[0], a[0]);
        let low = self.bin(BinOp::And, same, low);
        self.bin(BinOp::Or, below, low)
    }

    pub(crate) fn wide_words(
        &mut self,
        op: WideOp,
        words: &[Value],
        amount: Value,
        bits: u32,
    ) -> Vec<Value> {
        let hi = words.get(1).copied().unwrap_or(Value::Imm(0));
        let out = self.wide(op, vec![words[0], hi, amount, Value::Imm(bits)], 2);
        out[..words.len()].to_vec()
    }

    // The low `len` bits of `words`, or all of them once `len` reaches `bits`.
    fn low_bits(&mut self, words: &[Value], len: Value, bits: u32) -> Vec<Value> {
        let n = words.len();
        let one = split(1);
        let top = self.wide_words(WideOp::Shl, &one[..n], len, bits);
        let mask = self.sub(&top, &one[..n]);
        let masked = self.logic(BinOp::And, words, &mask);
        (masked.iter().zip(words))
            .map(|(&m, &w)| self.pick(Cond::Ltu, len, Value::Imm(bits), m, w))
            .collect()
    }

    fn any(&mut self, words: &[Value]) -> Value {
        (words[1..].iter()).fold(words[0], |acc, &w| self.bin(BinOp::Or, acc, w))
    }

    fn is(&mut self, cond: Cond, a: Value, b: Value) -> Value {
        let dst = self.temp();
        self.push(Op::Set { dst, cond, a, b });
        Value::Reg(dst)
    }

    fn pick(&mut self, cond: Cond, a: Value, b: Value, then: Value, otherwise: Value) -> Value {
        let dst = self.temp();
        self.push(Op::Select {
            dst,
            cond,
            a,
            b,
            then,
            otherwise,
        });
        Value::Reg(dst)
    }

    // ZF, SF and PF from the result, CF from `carry`, OF clear.
    fn result_flags(&mut self, r: &[Value], size: u8, carry: Value) -> Value {
        let f = Flags {
            kind: Kind::Logic,
            mnemonic: "and".to_string(),
            size,
            a: r.to_vec(),
            b: r.to_vec(),
            r: r.to_vec(),
        };
        self.zero_sign_parity(&f, carry)
    }

    /// `word` with ZF, SF and PF of `f` in the bits they are saved in.
    pub(crate) fn zero_sign_parity(&mut self, f: &Flags, mut word: Value) -> Value {
        for (bit, name) in [(1, "e"), (2, "s"), (4, "p")] {
            let Ok(test) = self.test(name, f) else {
                continue;
            };
            let set = self.set(test);
            let set = self.bin(BinOp::Sll, set, Value::Imm(bit));
            word = self.bin(BinOp::Or, word, set);
        }
        word
    }

    fn save_result(&mut self, r: &[Value], size: u8, carry: Value) {
        if self.save {
            let word = self.result_flags(r, size, carry);
            self.save_word(word, 0);
        }
    }
}

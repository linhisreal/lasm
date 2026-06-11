use lasm_ir::{Addr, BinOp, Cond, Diagnostic, Op, Reg, Terminator, Value, WideOp};

use super::string::string_op;
use super::{Instr, Lowerer, RAX, RCX, RDX, SAVED_FLAGS, gpr, reg};
use crate::flags::{self, Flags, Kind, Test};
use crate::parser::{Instruction, Item, ItemKind, Operand, RegRef};

impl Lowerer<'_> {
    pub fn add(&mut self, a: &[Value], b: &[Value]) -> Vec<Value> {
        let lo = self.bin(BinOp::Add, a[0], b[0]);
        if a.len() == 1 {
            return vec![lo];
        }
        let carry = self.temp();
        self.push(Op::Set {
            dst: carry,
            cond: lasm_ir::Cond::Ltu,
            a: lo,
            b: a[0],
        });
        let hi = self.bin(BinOp::Add, a[1], b[1]);
        let hi = self.bin(BinOp::Add, hi, Value::Reg(carry));
        vec![lo, hi]
    }

    pub fn sub(&mut self, a: &[Value], b: &[Value]) -> Vec<Value> {
        let lo = self.bin(BinOp::Sub, a[0], b[0]);
        if a.len() == 1 {
            return vec![lo];
        }
        let borrow = self.temp();
        self.push(Op::Set {
            dst: borrow,
            cond: lasm_ir::Cond::Ltu,
            a: a[0],
            b: b[0],
        });
        let hi = self.bin(BinOp::Sub, a[1], b[1]);
        let hi = self.bin(BinOp::Sub, hi, Value::Reg(borrow));
        vec![lo, hi]
    }

    // The highest set bit's index for bsr, the trailing zero count (32 for zero) otherwise.
    pub(crate) fn scan(&mut self, high: bool, w: Value) -> Value {
        if high {
            let mut smeared = w;
            for shift in [1, 2, 4, 8, 16] {
                let s = self.bin(BinOp::Srl, smeared, Value::Imm(shift));
                smeared = self.bin(BinOp::Or, smeared, s);
            }
            let bits = self.count_bits(smeared);
            return self.bin(BinOp::Sub, bits, Value::Imm(1));
        }
        let negated = self.bin(BinOp::Sub, Value::Imm(0), w);
        let lowest = self.bin(BinOp::And, w, negated);
        let below = self.bin(BinOp::Sub, lowest, Value::Imm(1));
        self.count_bits(below)
    }

    pub(crate) fn swap_bytes(&mut self, w: Value) -> Value {
        let low = self.bin(BinOp::Sll, w, Value::Imm(24));
        let high = self.bin(BinOp::Srl, w, Value::Imm(24));
        let mid_up = self.bin(BinOp::And, w, Value::Imm(0xFF00));
        let mid_up = self.bin(BinOp::Sll, mid_up, Value::Imm(8));
        let mid_down = self.bin(BinOp::Srl, w, Value::Imm(8));
        let mid_down = self.bin(BinOp::And, mid_down, Value::Imm(0xFF00));
        let outer = self.bin(BinOp::Or, low, high);
        let inner = self.bin(BinOp::Or, mid_up, mid_down);
        self.bin(BinOp::Or, outer, inner)
    }

    pub(crate) fn count_bits(&mut self, w: Value) -> Value {
        let half = self.bin(BinOp::Srl, w, Value::Imm(1));
        let half = self.bin(BinOp::And, half, Value::Imm(0x5555_5555));
        let pairs = self.bin(BinOp::Sub, w, half);
        let low = self.bin(BinOp::And, pairs, Value::Imm(0x3333_3333));
        let high = self.bin(BinOp::Srl, pairs, Value::Imm(2));
        let high = self.bin(BinOp::And, high, Value::Imm(0x3333_3333));
        let nibbles = self.bin(BinOp::Add, low, high);
        let shifted = self.bin(BinOp::Srl, nibbles, Value::Imm(4));
        let bytes = self.bin(BinOp::Add, nibbles, shifted);
        let mut x = self.bin(BinOp::And, bytes, Value::Imm(0x0F0F_0F0F));
        for shift in [8, 16] {
            let y = self.bin(BinOp::Srl, x, Value::Imm(shift));
            x = self.bin(BinOp::Add, x, y);
        }
        self.bin(BinOp::And, x, Value::Imm(0x3F))
    }

    pub fn logic(&mut self, op: BinOp, a: &[Value], b: &[Value]) -> Vec<Value> {
        a.iter().zip(b).map(|(&x, &y)| self.bin(op, x, y)).collect()
    }

    pub fn sign_extend(&mut self, word: Value, from: u8, to: u8) -> Vec<Value> {
        let lo = if from < 4 {
            let shift = Value::Imm(32 - 8 * from as u32);
            let up = self.bin(BinOp::Sll, word, shift);
            self.bin(BinOp::Sra, up, shift)
        } else {
            word
        };
        if to < 8 {
            return vec![lo];
        }
        let hi = self.bin(BinOp::Sra, lo, Value::Imm(31));
        vec![lo, hi]
    }

    pub(crate) fn flags(&mut self) -> Result<Flags, Diagnostic> {
        let Some((producer, fused)) = self.reads else {
            if self.saved {
                return Ok(Flags {
                    kind: Kind::Saved,
                    mnemonic: "a label or call".to_string(),
                    size: 4,
                    a: Vec::new(),
                    b: Vec::new(),
                    r: vec![Value::Reg(Reg(SAVED_FLAGS))],
                });
            }
            return Err(self.error("flags read here have no producer"));
        };
        self.producer_flags(producer, fused)
    }

    pub fn producer_shape(&self, item: &Item) -> Result<(Kind, String, u8), Diagnostic> {
        let ItemKind::Instr(Instruction {
            mnemonic,
            size,
            src_size,
            operands,
        }) = &item.kind
        else {
            unreachable!("flag producers are instructions")
        };
        let instr = Instr {
            mnemonic,
            size: *size,
            src_size: *src_size,
            operands,
        };
        let kind = flags::kind_of(mnemonic);
        let size = match string_op(mnemonic) {
            Some(op) => op.size,
            None if matches!(kind, Kind::Compare | Kind::Test | Kind::Bits) => 4,
            None => self.size(&instr)?,
        };
        Ok((kind, mnemonic.clone(), size))
    }

    pub(crate) fn producer_flags(
        &mut self,
        producer: usize,
        fused: bool,
    ) -> Result<Flags, Diagnostic> {
        let item = &self.items[producer];
        let (kind, mnemonic, size) = self.producer_shape(item)?;
        let ItemKind::Instr(Instruction { operands, .. }) = &item.kind else {
            unreachable!("flag producers are instructions")
        };
        let mnemonic = mnemonic.as_str();
        if !fused {
            return Ok(self.recorded(kind, mnemonic, size));
        }
        let start = self.ops.len();
        let pc = std::mem::replace(&mut self.pc, self.pcs[producer]);
        let checks = std::mem::replace(&mut self.check_addresses, false);
        let a = self.read(&operands[0], size);
        let b = self.read(&operands[1], size);
        (self.pc, self.check_addresses) = (pc, checks);
        let (a, b) = (a?, b?);
        let r = if mnemonic == "test" {
            self.logic(BinOp::And, &a, &b)
        } else {
            self.sub(&a, &b)
        };
        let r = self.narrow(r, size);
        if start == 0 {
            self.retest = self.ops.len();
        }
        Ok(Flags {
            kind,
            mnemonic: mnemonic.to_string(),
            size,
            a,
            b,
            r,
        })
    }

    pub(crate) fn conditional(
        &mut self,
        mnemonic: &str,
        test: Test,
        instr: &Instr,
    ) -> Result<Option<Terminator>, Diagnostic> {
        let ops = instr.operands;
        if mnemonic.starts_with('j') {
            self.expect_operands(ops, &[1])?;
            let Operand::Target(expr) = &ops[0] else {
                return Err(self.error_at(0, "a conditional jump needs a label"));
            };
            return Ok(Some(Terminator::Branch {
                cond: test.cond,
                a: test.a,
                b: test.b,
                target: self.value(expr)? as Addr,
                fallthrough: self.pc + 4,
            }));
        }
        if mnemonic.starts_with("set") {
            self.expect_operands(ops, &[1])?;
            let bit = self.set(test);
            self.write(&ops[0], 1, &[bit])?;
            return Ok(None);
        }
        self.expect_operands(ops, &[2])?;
        let size = self.size(instr)?;
        let src = self.read(&ops[1], size)?;
        let dst = self.read(&ops[0], size)?;
        let picked: Vec<Value> = src
            .iter()
            .zip(&dst)
            .map(|(&then, &otherwise)| {
                let t = self.temp();
                self.push(Op::Select {
                    dst: t,
                    cond: test.cond,
                    a: test.a,
                    b: test.b,
                    then,
                    otherwise,
                });
                Value::Reg(t)
            })
            .collect();
        self.write(&ops[0], size, &picked)?;
        Ok(None)
    }

    pub(crate) fn mul_low(&mut self, a: &[Value], b: &[Value]) -> Vec<Value> {
        let lo = self.bin(BinOp::Mul, a[0], b[0]);
        if a.len() == 1 {
            return vec![lo];
        }
        let carry = self.bin(BinOp::Mulhu, a[0], b[0]);
        let cross = self.bin(BinOp::Mul, a[0], b[1]);
        let hi = self.bin(BinOp::Add, carry, cross);
        let cross = self.bin(BinOp::Mul, a[1], b[0]);
        vec![lo, self.bin(BinOp::Add, hi, cross)]
    }

    pub(crate) fn mul128(&mut self, signed: bool, a: [Value; 2], b: [Value; 2]) -> Vec<Value> {
        let mut part = |x: Value, y: Value| {
            let lo = self.bin(BinOp::Mul, x, y);
            [lo, self.bin(BinOp::Mulhu, x, y)]
        };
        let [l0, h0] = part(a[0], b[0]);
        let [l1, h1] = part(a[0], b[1]);
        let [l2, h2] = part(a[1], b[0]);
        let [l3, h3] = part(a[1], b[1]);
        let (w1, c1) = self.sum(&[h0, l1, l2], Value::Imm(0));
        let (w2, c2) = self.sum(&[h1, h2, l3], c1);
        let w3 = self.bin(BinOp::Add, h3, c2);
        if !signed {
            return vec![l0, w1, w2, w3];
        }
        let mut high = vec![w2, w3];
        for (x, y) in [(a, b), (b, a)] {
            let negative = self.bin(BinOp::Sra, x[1], Value::Imm(31));
            let y = [
                self.bin(BinOp::And, y[0], negative),
                self.bin(BinOp::And, y[1], negative),
            ];
            high = self.sub(&high, &y);
        }
        vec![l0, w1, high[0], high[1]]
    }

    fn sum(&mut self, words: &[Value], carry: Value) -> (Value, Value) {
        let mut total = carry;
        let mut out = Value::Imm(0);
        for &word in words {
            let next = self.bin(BinOp::Add, total, word);
            let wrapped = self.bin(BinOp::Sltu, next, word);
            out = self.bin(BinOp::Add, out, wrapped);
            total = next;
        }
        (total, out)
    }

    pub(crate) fn wide(&mut self, op: WideOp, args: Vec<Value>, results: usize) -> Vec<Value> {
        let dst: Vec<Reg> = (0..results).map(|_| self.temp()).collect();
        let values = dst.iter().map(|&r| Value::Reg(r)).collect();
        self.push(Op::Wide { op, dst, args });
        values
    }

    pub(crate) fn extend64(&mut self, word: Value, size: u8, signed: bool) -> [Value; 2] {
        if !signed {
            return [word, Value::Imm(0)];
        }
        let wide = self.sign_extend(word, size, 8);
        [wide[0], wide[1]]
    }

    // At byte width the product lands in ax, not rdx:rax.
    pub(crate) fn widening_mul(
        &mut self,
        signed: bool,
        src: &Operand,
        size: u8,
    ) -> Result<(), Diagnostic> {
        let b = self.read(src, size)?;
        let a = self.read_reg(gpr(RAX, size), size);
        if size <= 2 {
            let (a, b) = if signed {
                (
                    self.sign_extend(a[0], size, 4)[0],
                    self.sign_extend(b[0], size, 4)[0],
                )
            } else {
                (a[0], b[0])
            };
            let product = self.bin(BinOp::Mul, a, b);
            if self.save {
                self.save_short_mul(signed, product, size);
            }
            if size == 1 {
                self.write_reg(gpr(RAX, 2), 2, &[product]);
            } else {
                let high = self.bin(BinOp::Srl, product, Value::Imm(16));
                self.write_reg(gpr(RAX, 2), 2, &[product]);
                self.write_reg(gpr(RDX, 2), 2, &[high]);
            }
            return Ok(());
        }
        let p = if size == 8 {
            self.mul128(signed, [a[0], a[1]], [b[0], b[1]])
        } else {
            let high = if signed { BinOp::Mulh } else { BinOp::Mulhu };
            vec![self.bin(BinOp::Mul, a[0], b[0]), self.bin(high, a[0], b[0])]
        };
        if self.save {
            let half = if size == 8 { 2 } else { 1 };
            self.save_mul(signed, &p[..half], &p[half..2 * half]);
        }
        if size == 8 {
            self.write_reg(gpr(RAX, 8), 8, &p[..2]);
            self.write_reg(gpr(RDX, 8), 8, &p[2..]);
        } else {
            self.write_reg(gpr(RAX, 4), 4, &p[..1]);
            self.write_reg(gpr(RDX, 4), 4, &p[1..2]);
        }
        Ok(())
    }

    // A quotient that doesn't fit the width traps, as #DE does.
    pub(crate) fn divide(
        &mut self,
        signed: bool,
        src: &Operand,
        size: u8,
    ) -> Result<(), Diagnostic> {
        let d = self.read(src, size)?;
        let d = if size == 8 {
            [d[0], d[1]]
        } else {
            self.extend64(d[0], size, signed)
        };
        let n = match size {
            8 => vec![reg(RAX), reg(RAX + 1), reg(RDX), reg(RDX + 1)],
            _ => {
                let low = match size {
                    4 => vec![reg(RAX), reg(RDX)],
                    2 => {
                        let ax = self.bin(BinOp::And, reg(RAX), Value::Imm(0xFFFF));
                        let dx = self.bin(BinOp::Sll, reg(RDX), Value::Imm(16));
                        vec![self.bin(BinOp::Or, dx, ax)]
                    }
                    _ => vec![self.bin(BinOp::And, reg(RAX), Value::Imm(0xFFFF))],
                };
                let top = match low.len() {
                    1 => self.sign_extend(low[0], if size == 1 { 2 } else { 4 }, 4)[0],
                    _ => low[1],
                };
                let fill = if signed {
                    self.bin(BinOp::Sra, top, Value::Imm(31))
                } else {
                    Value::Imm(0)
                };
                let first = if signed && size == 1 { top } else { low[0] };
                let mut words = vec![first];
                words.extend(low.get(1).copied());
                words.resize(4, fill);
                words
            }
        };
        let op = if signed { WideOp::DivS } else { WideOp::DivU };
        let mut args = n;
        args.extend([d[0], d[1], Value::Imm(8 * size as u32)]);
        let out = self.wide(op, args, 4);
        match size {
            8 => {
                self.write_reg(gpr(RAX, 8), 8, &out[..2]);
                self.write_reg(gpr(RDX, 8), 8, &out[2..]);
            }
            1 => {
                self.write_reg(gpr(RAX, 1), 1, &out[..1]);
                let ah = RegRef {
                    high8: true,
                    ..gpr(RAX, 1)
                };
                self.write_reg(ah, 1, &out[2..3]);
            }
            _ => {
                self.write_reg(gpr(RAX, size), size, &out[..1]);
                self.write_reg(gpr(RDX, size), size, &out[2..3]);
            }
        }
        Ok(())
    }

    pub(crate) fn shift(
        &mut self,
        mnemonic: &str,
        ops: &[Operand],
        size: u8,
    ) -> Result<(), Diagnostic> {
        let a = self.read(&ops[0], size)?;
        let bits = 8 * size as u32;
        let count = match ops.get(1) {
            None => Ok(1),
            Some(Operand::Imm(expr)) => {
                Ok(self.value(expr)? as u32 & if size == 8 { 63 } else { 31 })
            }
            Some(Operand::Reg(r)) if r.slot == RCX && r.size == 1 && !r.high8 => {
                Err(self.read_reg(*r, 1)[0])
            }
            Some(_) => return Err(self.error_at(1, "a shift count must be an immediate or `%cl`")),
        };
        if count == Ok(0) {
            return Ok(());
        }
        let op = match mnemonic {
            "shl" | "sal" => WideOp::Shl,
            "shr" => WideOp::Shr,
            "sar" => WideOp::Sar,
            "rol" => WideOp::Rol,
            _ => WideOp::Ror,
        };
        let inline = matches!(op, WideOp::Shl | WideOp::Shr | WideOp::Sar);
        let result = match count {
            Ok(n) if inline && size == 8 => self.shift64(op, &a, n),
            Ok(n) if inline => {
                let (binop, value) = match op {
                    WideOp::Shl => (BinOp::Sll, a[0]),
                    WideOp::Shr => (BinOp::Srl, a[0]),
                    _ => (BinOp::Sra, self.sign_extend(a[0], size, 4)[0]),
                };
                vec![self.bin(binop, value, Value::Imm(n))]
            }
            _ => {
                let amount = match count {
                    Ok(n) => Value::Imm(n),
                    Err(cl) => cl,
                };
                let hi = a.get(1).copied().unwrap_or(Value::Imm(0));
                let out = self.wide(op, vec![a[0], hi, amount, Value::Imm(bits)], 2);
                out[..a.len()].to_vec()
            }
        };
        let result = self.stash(result);
        if self.save {
            let r = self.narrow(result.clone(), size);
            if inline {
                self.save_shift(op, &a, &r, size, count);
            } else {
                self.save_rotate(mnemonic == "rol", &r, size, count);
            }
        }
        if self.snapshot && inline {
            let mut r = self.narrow(result.clone(), size);
            if let (Err(cl), Some(previous)) = (count, self.previous) {
                r = self.keep_flags_if_zero(cl, previous, &r, size)?;
            }
            self.record(&a, &a, &r);
        }
        self.write(&ops[0], size, &result)
    }

    // A shift by zero keeps the flags, so the old ZF, SF and PF are folded into a stand-in result.
    fn keep_flags_if_zero(
        &mut self,
        cl: Value,
        previous: usize,
        r: &[Value],
        size: u8,
    ) -> Result<Vec<Value>, Diagnostic> {
        let old = self.producer_flags(previous, false)?;
        let flag = |this: &mut Self, name: &str| -> Result<Value, Diagnostic> {
            let test = this.test(name, &old)?;
            Ok(this.set(test))
        };
        let zero = flag(self, "e")?;
        let sign = flag(self, "s")?;
        let even = flag(self, "p")?;
        let low = self.select(even, Value::Imm(3), Value::Imm(1));
        let low = self.select(zero, Value::Imm(0), low);
        let stand_in = match size {
            1 => {
                let signed = self.select(even, Value::Imm(0x81), Value::Imm(0x80));
                vec![self.select(sign, signed, low)]
            }
            8 => vec![
                low,
                self.select(sign, Value::Imm(0x8000_0000), Value::Imm(0)),
            ],
            _ => {
                let bit = self.select(sign, Value::Imm(1 << (8 * size - 1)), Value::Imm(0));
                vec![self.bin(BinOp::Or, low, bit)]
            }
        };
        let mask = if size == 8 { 63 } else { 31 };
        let count = self.bin(BinOp::And, cl, Value::Imm(mask));
        let shifted = self.set(Test {
            cond: Cond::Ne,
            a: count,
            b: Value::Imm(0),
        });
        Ok(r.iter()
            .zip(stand_in)
            .map(|(&new, old)| self.select(shifted, new, old))
            .collect())
    }

    pub(crate) fn shift64(&mut self, op: WideOp, a: &[Value], n: u32) -> Vec<Value> {
        let (lo, hi) = (a[0], a[1]);
        let imm = Value::Imm;
        match (op, n) {
            (WideOp::Shl, 32) => vec![imm(0), lo],
            (WideOp::Shl, n) if n > 32 => vec![imm(0), self.bin(BinOp::Sll, lo, imm(n - 32))],
            (WideOp::Shl, n) => {
                let up = self.bin(BinOp::Sll, hi, imm(n));
                let carried = self.bin(BinOp::Srl, lo, imm(32 - n));
                let hi = self.bin(BinOp::Or, up, carried);
                vec![self.bin(BinOp::Sll, lo, imm(n)), hi]
            }
            (_, n) if n >= 32 => {
                let fill = if op == WideOp::Sar {
                    self.bin(BinOp::Sra, hi, imm(31))
                } else {
                    imm(0)
                };
                let shift = if op == WideOp::Sar {
                    BinOp::Sra
                } else {
                    BinOp::Srl
                };
                let lo = if n == 32 {
                    hi
                } else {
                    self.bin(shift, hi, imm(n - 32))
                };
                vec![lo, fill]
            }
            (_, n) => {
                let down = self.bin(BinOp::Srl, lo, imm(n));
                let carried = self.bin(BinOp::Sll, hi, imm(32 - n));
                let lo = self.bin(BinOp::Or, down, carried);
                let shift = if op == WideOp::Sar {
                    BinOp::Sra
                } else {
                    BinOp::Srl
                };
                vec![lo, self.bin(shift, hi, imm(n))]
            }
        }
    }
}

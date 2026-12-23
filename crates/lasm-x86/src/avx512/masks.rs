use lasm_ir::{BinOp, Cond, Diagnostic, Op, Value};

use super::ZERO;
use crate::lower::{Instr, Lowerer};
use crate::parser::{Decor, K, Mem, Operand, RegRef, is_mask};

const ALL: Value = Value::Imm(u32::MAX);

impl Lowerer<'_> {
    fn cut_mask(&mut self, words: [Value; 2], bits: u8) -> [Value; 2] {
        match bits {
            64 => words,
            32 => [words[0], ZERO],
            _ => [
                self.bin(BinOp::And, words[0], Value::Imm((1 << bits) - 1)),
                ZERO,
            ],
        }
    }

    fn read_mask(&mut self, op: &Operand, bits: u8) -> Result<[Value; 2], Diagnostic> {
        let words = match op {
            Operand::Reg(r) if is_mask(*r) => [r.low(), r.high()],
            Operand::Reg(r) if r.size >= 16 => {
                return Err(self.error("a mask doesn't come from a vector register"));
            }
            _ => {
                let mut words = self.read(op, bits / 8)?;
                words.resize(2, ZERO);
                [words[0], words[1]]
            }
        };
        Ok(self.cut_mask(words, bits))
    }

    pub(crate) fn write_mask(&mut self, op: &Operand, words: [Value; 2]) -> Result<(), Diagnostic> {
        match op {
            Operand::Reg(r) if is_mask(*r) => {
                self.write_reg(RegRef { size: 8, ..*r }, 8, &words);
                Ok(())
            }
            _ => Err(self.error_at(0, "the destination must be a mask register")),
        }
    }

    fn is_zero(&mut self, words: [Value; 2]) -> Value {
        let any = self.bin(BinOp::Or, words[0], words[1]);
        let dst = self.temp();
        self.push(Op::Set {
            dst,
            cond: Cond::Eq,
            a: any,
            b: ZERO,
        });
        Value::Reg(dst)
    }

    pub(super) fn mask_op(&mut self, instr: &Instr, op: &str, bits: u8) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let count = match op {
            "kmov" | "knot" | "kortest" | "ktest" => 2,
            _ => 3,
        };
        self.expect_operands(ops, &[count])?;
        if self.evex.decor != Decor::default() {
            return Err(self.error(format!("`{op}` takes no mask or rounding")));
        }
        let general = |op: &&Operand| matches!(op, Operand::Reg(r) if !is_mask(*r));
        if op == "kmov" {
            let size = if bits == 64 { 8 } else { 4 };
            let wrong =
                |op: &Operand| matches!(op, Operand::Reg(r) if general(&op) && r.size != size);
            if let Some(i) = ops.iter().position(
                |op| matches!(op, Operand::Mem(Mem { size: Some(s), .. }) if *s != bits / 8),
            ) {
                return Err(self.error_at(i, format!("this operand must be {} bytes", bits / 8)));
            }
            if ops.iter().filter(general).count() > 1
                || !ops
                    .iter()
                    .any(|op| matches!(op, Operand::Reg(r) if is_mask(*r)))
                || ops.iter().any(wrong)
            {
                return Err(self.error(format!(
                    "a {bits}-bit `kmov` takes masks, memory or one {}-bit register",
                    size as u32 * 8
                )));
            }
        } else if let Some(i) = ops
            .iter()
            .position(|op| general(&op) || matches!(op, Operand::Mem(_)))
        {
            return Err(self.error_at(i, "this operand must be a mask register"));
        }
        if op == "kmov" {
            let words = self.read_mask(&ops[1], bits)?;
            return match &ops[0] {
                Operand::Reg(r) if is_mask(*r) => self.write_mask(&ops[0], words),
                Operand::Reg(r) if r.size == 4 || r.size == 8 => {
                    self.write_reg(RegRef { size: 8, ..*r }, 8, &words);
                    Ok(())
                }
                Operand::Mem(_) => self.write(&ops[0], bits / 8, &words),
                _ => Err(self.error_at(
                    0,
                    "`kmov` writes a mask, a 32- or 64-bit register or memory",
                )),
            };
        }
        let both = |this: &mut Self, op: BinOp, a: [Value; 2], b: [Value; 2]| {
            [this.bin(op, a[0], b[0]), this.bin(op, a[1], b[1])]
        };
        if op == "kortest" || op == "ktest" {
            let a = self.read_mask(&ops[0], bits)?;
            let b = self.read_mask(&ops[1], bits)?;
            let (zero, carry) = if op == "ktest" {
                let not = both(self, BinOp::Xor, a, [ALL; 2]);
                let and = both(self, BinOp::And, a, b);
                (and, both(self, BinOp::And, not, b))
            } else {
                let or = both(self, BinOp::Or, a, b);
                let not = both(self, BinOp::Xor, or, [ALL; 2]);
                (or, self.cut_mask(not, bits))
            };
            let zero = self.is_zero(zero);
            let carry = self.is_zero(carry);
            let twice = self.bin(BinOp::Sll, zero, Value::Imm(1));
            let code = [self.bin(BinOp::Or, twice, carry)];
            self.record(&code, &code, &code);
            return Ok(());
        }
        let a = self.read_mask(&ops[1], bits)?;
        let words = match op {
            "knot" => both(self, BinOp::Xor, a, [ALL; 2]),
            "kshiftl" | "kshiftr" => {
                let by = self.imm(ops.last(), 2)? as u32 & 0xFF;
                self.shift_mask(a, by, bits, op == "kshiftl")
            }
            _ => {
                let b = self.read_mask(&ops[2], if op == "kunpck" { bits / 2 } else { bits })?;
                match op {
                    "kand" => both(self, BinOp::And, a, b),
                    "kandn" => {
                        let not = both(self, BinOp::Xor, a, [ALL; 2]);
                        both(self, BinOp::And, not, b)
                    }
                    "kor" => both(self, BinOp::Or, a, b),
                    "kxor" => both(self, BinOp::Xor, a, b),
                    "kxnor" => {
                        let differ = both(self, BinOp::Xor, a, b);
                        both(self, BinOp::Xor, differ, [ALL; 2])
                    }
                    "kunpck" => {
                        let up = self.shift_mask(a, bits as u32 / 2, bits, true);
                        both(self, BinOp::Or, up, b)
                    }
                    _ => {
                        let sum = self.add(&a, &b);
                        [sum[0], sum[1]]
                    }
                }
            }
        };
        let words = self.cut_mask(words, bits);
        self.write_mask(&ops[0], words)
    }

    fn shift_mask(&mut self, a: [Value; 2], by: u32, bits: u8, left: bool) -> [Value; 2] {
        if by >= bits as u32 {
            return [ZERO; 2];
        } else if by == 0 {
            return a;
        }
        let op = if left { BinOp::Sll } else { BinOp::Srl };
        let back = if left { BinOp::Srl } else { BinOp::Sll };
        // `far` is the word whose bits move into the other, `near`.
        let (far, near) = if left { (a[0], a[1]) } else { (a[1], a[0]) };
        let (own, other) = if by >= 32 {
            let moved = if by == 32 {
                far
            } else {
                self.bin(op, far, Value::Imm(by - 32))
            };
            (ZERO, moved)
        } else {
            let own = self.bin(op, far, Value::Imm(by));
            let carried = self.bin(back, far, Value::Imm(32 - by));
            let kept = self.bin(op, near, Value::Imm(by));
            (own, self.bin(BinOp::Or, kept, carried))
        };
        if left { [own, other] } else { [other, own] }
    }

    /// The register after `r`, for the pair that `vp2intersect` writes.
    pub(super) fn mask_pair(r: RegRef) -> [RegRef; 2] {
        let even = K + (r.slot - K) / 4 * 4;
        [even, even + 2].map(|slot| RegRef { slot, ..r })
    }
}

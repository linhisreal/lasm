use lasm_ir::{Addr, BinOp, Diagnostic, Op, Reg, Value};

use super::{Lowerer, RSP, reg};
use crate::parser::Operand;

impl Lowerer<'_> {
    pub(crate) fn adjust_rsp(&mut self, delta: i64) {
        let op = if delta < 0 { BinOp::Sub } else { BinOp::Add };
        self.push(Op::Bin {
            op,
            dst: Reg(RSP),
            a: reg(RSP),
            b: Value::Imm(delta.unsigned_abs() as u32),
        });
    }

    pub(crate) fn push_words(&mut self, words: &[Value]) {
        self.adjust_rsp(-8);
        for (i, &word) in words.iter().enumerate() {
            self.push(Op::Store {
                src: word,
                base: Reg(RSP),
                offset: 4 * i as i32,
                size: 4,
            });
        }
    }

    pub(crate) fn pop_words(&mut self) -> Vec<Value> {
        let words = (0..2)
            .map(|i| {
                let dst = self.temp();
                self.push(Op::Load {
                    dst,
                    base: Reg(RSP),
                    offset: 4 * i,
                    size: 4,
                    signed: false,
                });
                Value::Reg(dst)
            })
            .collect();
        self.adjust_rsp(8);
        words
    }

    pub(crate) fn target(&mut self, operand: &Operand) -> Result<Result<Addr, Reg>, Diagnostic> {
        match operand {
            Operand::Target(expr) => Ok(Ok(self.value(expr)? as Addr)),
            Operand::Indirect(inner) => {
                let word = self.read(inner, 8)?[0];
                let t = self.temp();
                self.mov(t.0, word);
                Ok(Err(t))
            }
            _ => Err(self.error_at(0, "expected a jump target")),
        }
    }
}

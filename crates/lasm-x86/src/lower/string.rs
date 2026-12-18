use lasm_ir::{BinOp, Block, Cond, Diagnostic, Terminator, Value};

use super::{DIRECTION, Lowerer, RAX, RCX, RDI, RSI, gpr, reg};
use crate::parser::{Expr, Mem, Operand};

#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub enum Repeat {
    Once,
    Count,
    WhileEqual,
    WhileNotEqual,
}

#[derive(Clone, Copy, Debug)]
pub struct StringOp<'a> {
    pub repeat: Repeat,
    pub name: &'a str,
    pub size: u8,
}

/// Splits `rep movsq`, `repne scasb`, `lodsl` and the like into prefix, operation and size.
pub fn string_op(mnemonic: &str) -> Option<StringOp<'_>> {
    let (repeat, rest) = match mnemonic.split_once(' ') {
        Some(("rep", rest)) => (Repeat::Count, rest),
        Some(("repe" | "repz", rest)) => (Repeat::WhileEqual, rest),
        Some(("repne" | "repnz", rest)) => (Repeat::WhileNotEqual, rest),
        Some(_) => return None,
        None => (Repeat::Once, mnemonic),
    };
    let name = ["movs", "stos", "lods", "cmps", "scas"]
        .into_iter()
        .find(|name| rest.starts_with(name))?;
    let size = match &rest[name.len()..] {
        "b" => 1,
        "w" => 2,
        "l" | "d" => 4,
        "q" => 8,
        _ => return None,
    };
    let repeat = match (repeat, name) {
        (Repeat::Count, "cmps" | "scas") => Repeat::WhileEqual,
        (Repeat::WhileEqual | Repeat::WhileNotEqual, "movs" | "stos" | "lods") => Repeat::Count,
        _ => repeat,
    };
    Some(StringOp { repeat, name, size })
}

impl Lowerer<'_> {
    // The step runs in a block at address + 2, which no instruction can have.
    pub(crate) fn string(&mut self, op: StringOp) -> Result<Option<Terminator>, Diagnostic> {
        let size = op.size;
        let at = |slot| {
            Operand::Mem(Mem {
                fs: false,
                base: Some(gpr(slot, 8)),
                index: None,
                scale: 1,
                disp: Expr::default(),
                rip: false,
                size: Some(size),
            })
        };
        let acc = Operand::Reg(gpr(RAX, size));
        let mut equal = None;
        match op.name {
            "movs" => {
                let words = self.read(&at(RSI), size)?;
                self.write(&at(RDI), size, &words)?;
            }
            "stos" => {
                let words = self.read(&acc, size)?;
                self.write(&at(RDI), size, &words)?;
            }
            "lods" => {
                let words = self.read(&at(RSI), size)?;
                self.write(&acc, size, &words)?;
            }
            _ => {
                let a = if op.name == "cmps" { at(RSI) } else { acc };
                let a = self.read(&a, size)?;
                let b = self.read(&at(RDI), size)?;
                let r = self.sub(&a, &b);
                let r = self.narrow(r, size);
                self.record(&a, &b, &r);
                let test = self.zero(&r);
                equal = Some(self.set(test));
            }
        }
        if matches!(op.name, "movs" | "lods" | "cmps") {
            self.step(RSI, size);
        }
        if op.name != "lods" {
            self.step(RDI, size);
        }
        if op.repeat == Repeat::Once {
            return Ok(None);
        }
        self.advance(RCX, u32::MAX);
        let (pc, next) = (self.pc, self.pc + 4);
        let term = match (op.repeat, equal) {
            (Repeat::WhileEqual, Some(eq)) | (Repeat::WhileNotEqual, Some(eq)) => {
                let cond = if op.repeat == Repeat::WhileEqual {
                    Cond::Ne
                } else {
                    Cond::Eq
                };
                Terminator::Branch {
                    cond,
                    a: eq,
                    b: Value::Imm(0),
                    target: pc,
                    fallthrough: next,
                }
            }
            _ => Terminator::Jump(pc),
        };
        let body = std::mem::take(&mut self.ops);
        if self.snapshot
            && let Some(previous) = self.previous
            && equal.is_some()
        {
            self.keep_flags_if_empty(previous, size)?;
        }
        self.extra = Some(Block {
            addr: pc + 2,
            ops: body,
            term,
        });
        let count = self.bin(BinOp::Or, reg(RCX), reg(RCX + 1));
        Ok(Some(Terminator::Branch {
            cond: Cond::Eq,
            a: count,
            b: Value::Imm(0),
            target: next,
            fallthrough: pc + 2,
        }))
    }

    // Moves a string pointer by one element, backward when the direction flag is set.
    fn step(&mut self, slot: u8, size: u8) {
        if !self.direction {
            return self.advance(slot, size as u32);
        }
        let down = self.bin(BinOp::Sub, Value::Imm(0), reg(DIRECTION));
        let back = self.bin(BinOp::And, down, Value::Imm(!(2 * size as u32 - 1)));
        let lo = self.bin(BinOp::Add, back, Value::Imm(size as u32));
        let words = self.add(&[reg(slot), reg(slot + 1)], &[lo, down]);
        self.write_reg(gpr(slot, 8), 8, &words);
    }

    fn advance(&mut self, slot: u8, by: u32) {
        let high = if by == u32::MAX { u32::MAX } else { 0 };
        let words = self.add(
            &[reg(slot), reg(slot + 1)],
            &[Value::Imm(by), Value::Imm(high)],
        );
        self.write_reg(gpr(slot, 8), 8, &words);
    }
}

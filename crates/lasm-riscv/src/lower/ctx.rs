use std::collections::HashMap;

use lasm_ir::{Addr, Diagnostic, Reg, Value};

use super::{hi, lo};
use crate::parser::{Instruction, Item, ItemKind, Operand};

pub(crate) struct Ctx<'a> {
    pub(crate) item: &'a Item,
    pub(crate) symbols: Option<&'a HashMap<String, Addr>>,
    pub(crate) pcrel: Option<&'a HashMap<Addr, Addr>>,
    pub(crate) pc: Addr,
    /// The address of the instruction after this one.
    pub(crate) next: Addr,
    pub(crate) fcsr: bool,
    pub(crate) doubles: u32,
    pub(crate) guards: bool,
}

impl Ctx<'_> {
    pub(crate) fn error_at_item(&self, message: impl Into<String>) -> Diagnostic {
        Diagnostic::new(self.item.line, self.item.col, message)
    }

    pub(crate) fn error_at(&self, index: usize, message: impl Into<String>) -> Diagnostic {
        let col = self
            .item
            .operand_cols
            .get(index)
            .copied()
            .unwrap_or(self.item.col);
        Diagnostic::new(self.item.line, col, message)
    }

    // During layout symbols are not known yet; any address works because only sizes matter.
    fn symbol(&self, index: usize, name: &str, offset: i64) -> Result<Addr, Diagnostic> {
        match self.symbols {
            None => Ok(0),
            Some(symbols) => symbols
                .get(name)
                .map(|addr| addr.wrapping_add(offset as u32))
                .ok_or_else(|| self.error_at(index, format!("undefined symbol `{name}`"))),
        }
    }

    // `%pcrel_lo(L)` is the low part of what the `auipc` at L addressed, relative to L.
    fn pcrel_lo(&self, index: usize, label: &str) -> Result<Addr, Diagnostic> {
        let (Some(_), Some(pcrel)) = (self.symbols, self.pcrel) else {
            return Ok(0);
        };
        let at = self.symbol(index, label, 0)?;
        pcrel
            .get(&at)
            .map(|target| target.wrapping_sub(at))
            .ok_or_else(|| {
                self.error_at(
                    index,
                    format!("`{label}` does not label a `%pcrel_hi` auipc"),
                )
            })
    }

    pub(crate) fn expect_count(
        &self,
        operands: &[Operand],
        counts: &[usize],
    ) -> Result<(), Diagnostic> {
        if counts.contains(&operands.len()) {
            return Ok(());
        }
        let ItemKind::Instr(Instruction { mnemonic, .. }) = &self.item.kind else {
            unreachable!()
        };
        let expected = counts
            .iter()
            .map(|c| c.to_string())
            .collect::<Vec<_>>()
            .join(" or ");
        Err(self.error_at_item(format!(
            "`{mnemonic}` takes {expected} operands, got {}",
            operands.len()
        )))
    }

    pub(crate) fn reg(&self, operands: &[Operand], index: usize) -> Result<Reg, Diagnostic> {
        match operands[index] {
            Operand::Reg(r) => Ok(Reg(r.into())),
            _ => Err(self.error_at(index, "expected a register")),
        }
    }

    pub(crate) fn value(&self, operands: &[Operand], index: usize) -> Result<Value, Diagnostic> {
        Ok(match self.reg(operands, index)? {
            Reg(0) => Value::Imm(0),
            r => Value::Reg(r),
        })
    }

    pub(crate) fn imm(
        &self,
        operands: &[Operand],
        index: usize,
        min: i64,
        max: i64,
    ) -> Result<i64, Diagnostic> {
        let value = match &operands[index] {
            Operand::Imm(v) => *v,
            Operand::Lo(sym, offset) => lo(self.symbol(index, sym, *offset)?),
            Operand::Hi(sym, offset) => hi(self.symbol(index, sym, *offset)?),
            Operand::PcrelHi(sym, offset) => {
                hi(self.symbol(index, sym, *offset)?.wrapping_sub(self.pc))
            }
            Operand::PcrelLo(label) => lo(self.pcrel_lo(index, label)?),
            _ => return Err(self.error_at(index, "expected an immediate")),
        };
        if (min..=max).contains(&value) {
            Ok(value)
        } else {
            Err(self.error_at(index, format!("immediate {value} is outside {min}..={max}")))
        }
    }

    pub(crate) fn target(&self, operands: &[Operand], index: usize) -> Result<Addr, Diagnostic> {
        match &operands[index] {
            Operand::Sym(name, offset) => self.symbol(index, name, *offset),
            _ => Err(self.error_at(index, "expected a label")),
        }
    }

    pub(crate) fn mem(&self, operands: &[Operand], index: usize) -> Result<(Reg, i32), Diagnostic> {
        let Operand::Mem { offset, base } = &operands[index] else {
            return Err(self.error_at(index, "expected a memory operand like `8(sp)`"));
        };
        let offset = self
            .imm(std::slice::from_ref(offset), 0, -2048, 2047)
            .map_err(|mut e| {
                e.col = self.error_at(index, "").col;
                e
            })?;
        Ok((Reg((*base).into()), offset as i32))
    }
}

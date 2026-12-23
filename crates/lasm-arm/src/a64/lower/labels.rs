use std::collections::HashMap;

use lasm_ir::Addr;

use super::data::DIALECT;
use super::layout::ends_block;
use crate::a64::parser::{Arg, Expr, Instruction, Item, ItemKind, Offset, Operand};
use crate::common::Isa;

fn operand_symbol(operand: &mut Operand) -> Option<&mut String> {
    match operand {
        Operand::Sym(name, _) | Operand::Reloc(_, name, _) => Some(name),
        Operand::Literal(inner) => operand_symbol(inner),
        Operand::Mem {
            offset: Offset::Reloc(_, name, _),
            ..
        } => Some(name),
        _ => None,
    }
}

pub(crate) fn dots(items: Vec<Item>) -> Vec<Item> {
    lasm_asm::labels::dots(items, instruction_symbols, &DIALECT)
}

pub(crate) fn instruction_symbols(instr: &mut Instruction) -> Vec<(usize, &mut String)> {
    instr
        .operands
        .iter_mut()
        .enumerate()
        .filter_map(|(position, operand)| operand_symbol(operand).map(|name| (position, name)))
        .collect()
}

pub(crate) fn named(operand: &Operand) -> Option<(&String, i64)> {
    match operand {
        Operand::Sym(name, offset) | Operand::Reloc(_, name, offset) => Some((name, *offset)),
        Operand::Literal(inner) => named(inner),
        Operand::Mem {
            offset: Offset::Reloc(_, name, offset),
            ..
        } => Some((name, *offset)),
        _ => None,
    }
}

// A label named other than as a branch target may be reached through a register.
pub(crate) fn taken(
    items: &[Item],
    symbols: &HashMap<String, Addr>,
    isa: Isa,
    is_code: &dyn Fn(Addr) -> bool,
) -> Vec<Addr> {
    let mut taken: Vec<Addr> = Vec::new();
    for item in items {
        match &item.kind {
            ItemKind::Directive { args, .. } => {
                for arg in args {
                    if let Arg::Expr(Expr {
                        sym: Some(name),
                        offset,
                        ..
                    }) = arg
                        && let Some(at) = symbols.get(name)
                    {
                        taken.push(at.wrapping_add(*offset as u32));
                    }
                }
            }
            ItemKind::Instr(instr @ Instruction { operands, .. }) => {
                let branch = ends_block(instr, isa);
                for operand in operands {
                    if branch && matches!(operand, Operand::Sym(..)) {
                        continue;
                    }
                    if let Some((name, offset)) = named(operand)
                        && let Some(at) = symbols.get(name)
                    {
                        taken.push(at.wrapping_add(offset as u32));
                    }
                }
            }
            ItemKind::Label(_) => {}
        }
    }
    // The low bit of an A32 code address says the code is Thumb.
    if isa == Isa::A32 {
        taken.iter_mut().for_each(|at| *at &= !1);
    }
    taken.retain(|&at| is_code(at));
    taken.sort_unstable();
    taken.dedup();
    taken
}

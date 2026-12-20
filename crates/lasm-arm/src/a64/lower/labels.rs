use std::collections::HashMap;

use lasm_ir::Addr;

use super::data::DIALECT;
use super::layout::ends_block;
use crate::a64::parser::{Instruction, Item, ItemKind, Offset, Operand};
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

pub(crate) fn taken(
    items: &[Item],
    symbols: &HashMap<String, Addr>,
    isa: Isa,
    is_code: &dyn Fn(Addr) -> bool,
) -> Vec<Addr> {
    // A label named other than as a branch target may be reached through a register.
    let mut taken: Vec<Addr> = Vec::new();
    let mut take = |(name, offset): (&String, i64)| {
        let at = symbols.get(name).map(|at| at.wrapping_add(offset as u32));
        // The low bit of an A32 code address says the code is Thumb.
        let at = at.map(|at| if isa == Isa::A32 { at & !1 } else { at });
        taken.extend(at.filter(|&at| is_code(at)));
    };
    for item in items {
        match &item.kind {
            ItemKind::Directive { args, .. } => lasm_asm::named(args).for_each(&mut take),
            ItemKind::Instr(instr) => {
                let branch = ends_block(instr, isa);
                (instr.operands.iter())
                    .filter(|o| !(branch && matches!(o, Operand::Sym(..))))
                    .filter_map(named)
                    .for_each(&mut take);
            }
            ItemKind::Label(_) => {}
        }
    }
    taken.sort_unstable();
    taken.dedup();
    taken
}

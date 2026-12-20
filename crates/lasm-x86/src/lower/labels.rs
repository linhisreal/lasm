use std::collections::HashMap;

use lasm_ir::{Addr, TEXT_BASE};

use super::prelude::referenced_symbols;
use crate::parser::{Instruction, Item, Operand};

pub(crate) fn taken(items: &[Item], symbols: &HashMap<String, Addr>) -> Vec<Addr> {
    // A label named other than as a jump or call target may be reached through a register.
    let mut taken: Vec<Addr> = items
        .iter()
        .flat_map(|item| referenced_symbols(item, false))
        .filter_map(|name| symbols.get(name).copied())
        .filter(|&at| at >= TEXT_BASE)
        .collect();
    taken.sort_unstable();
    taken.dedup();
    taken
}

pub(crate) fn instruction_symbols(instr: &mut Instruction) -> Vec<(usize, &mut String)> {
    instr
        .operands
        .iter_mut()
        .enumerate()
        .flat_map(|(position, operand)| {
            operand_symbols(operand)
                .into_iter()
                .map(move |n| (position, n))
        })
        .collect()
}

fn operand_symbols(operand: &mut Operand) -> Vec<&mut String> {
    let expr = match operand {
        Operand::Imm(e) | Operand::Target(e) => e,
        Operand::Mem(m) => &mut m.disp,
        Operand::Indirect(inner) => return operand_symbols(inner),
        Operand::Reg(_) => return Vec::new(),
    };
    expr.sym.iter_mut().chain(expr.minus.iter_mut()).collect()
}

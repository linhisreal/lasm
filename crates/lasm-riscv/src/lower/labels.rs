use std::collections::HashMap;

use lasm_ir::{Addr, TEXT_BASE};

use super::layout::ends_block;
use crate::parser::{Arg, Expr, Instruction, Item, ItemKind, Operand};

pub(crate) fn instruction_symbols(instr: &mut Instruction) -> Vec<(usize, &mut String)> {
    instr
        .operands
        .iter_mut()
        .enumerate()
        .filter_map(|(position, operand)| match operand {
            Operand::Sym(name, _)
            | Operand::Hi(name, _)
            | Operand::Lo(name, _)
            | Operand::PcrelHi(name, _)
            | Operand::PcrelLo(name) => Some((position, name)),
            Operand::Mem { offset, .. } => match offset.as_mut() {
                Operand::Lo(name, _) | Operand::Sym(name, _) | Operand::PcrelLo(name) => {
                    Some((position, name))
                }
                _ => None,
            },
            _ => None,
        })
        .collect()
}

// A label named other than as a jump or branch target may be reached through a register.
pub(crate) fn taken(items: &[Item], symbols: &HashMap<String, Addr>) -> Vec<Addr> {
    let mut taken: Vec<Addr> = Vec::new();
    for item in items {
        let (operands, jumps) = match &item.kind {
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
                continue;
            }
            ItemKind::Instr(Instruction {
                mnemonic, operands, ..
            }) => (operands, ends_block(mnemonic)),
            ItemKind::Label(_) => continue,
        };
        for operand in operands {
            let named = match operand {
                Operand::Sym(name, offset) if !jumps => Some((name, offset)),
                Operand::Hi(name, offset)
                | Operand::Lo(name, offset)
                | Operand::PcrelHi(name, offset) => Some((name, offset)),
                Operand::Mem { offset, .. } => match offset.as_ref() {
                    Operand::Sym(name, offset) | Operand::Lo(name, offset) => Some((name, offset)),
                    _ => None,
                },
                _ => None,
            };
            if let Some((name, offset)) = named
                && let Some(at) = symbols.get(name)
            {
                taken.push(at.wrapping_add(*offset as u32));
            }
        }
    }
    taken.retain(|&at| at >= TEXT_BASE);
    taken.sort_unstable();
    taken.dedup();
    taken
}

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

/// Gives each line that names `.`, its own address, a label for it to name instead.
pub(crate) fn dots(items: Vec<Item>) -> Vec<Item> {
    let mut out = Vec::with_capacity(items.len());
    for mut item in items {
        let label = format!(".#{}", out.len());
        let is_dot = |name: &String| name == ".";
        let mut found = false;
        match &mut item.kind {
            ItemKind::Instr(instr) => {
                for (_, name) in instruction_symbols(instr) {
                    if is_dot(name) {
                        *name = label.clone();
                        found = true;
                    }
                }
            }
            ItemKind::Directive { name, args } => {
                let width = DIALECT.widths.iter().find(|(n, _)| n == name);
                let width = width.map_or(0, |&(_, bytes)| bytes as i64);
                for (index, arg) in args.iter_mut().enumerate() {
                    let Arg::Expr(e) = arg else { continue };
                    let past = width * index as i64;
                    if e.sym.as_ref().is_some_and(is_dot) {
                        e.sym = Some(label.clone());
                        e.offset += past;
                        found = true;
                    }
                    if e.minus.as_ref().is_some_and(is_dot) {
                        e.minus = Some(label.clone());
                        e.offset -= past;
                        found = true;
                    }
                }
            }
            ItemKind::Label(_) => {}
        }
        if found {
            out.push(Item {
                line: item.line,
                col: item.col,
                kind: ItemKind::Label(label),
                operand_cols: Vec::new(),
            });
        }
        out.push(item);
    }
    out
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

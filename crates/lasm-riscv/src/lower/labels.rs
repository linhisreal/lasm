use std::collections::HashMap;

use lasm_ir::{Addr, Diagnostic, TEXT_BASE};

use super::layout::ends_block;
use crate::parser::{Arg, Expr, Instruction, Item, ItemKind, Operand};

// Numeric labels repeat, so each gets a unique name; `#` can't appear in a real symbol.
pub(crate) fn resolve_local_labels(items: &[Item]) -> Result<Vec<Item>, Diagnostic> {
    let is_numeric = |name: &str| !name.is_empty() && name.chars().all(|c| c.is_ascii_digit());
    let mut definitions: HashMap<String, Vec<usize>> = HashMap::new();
    for (index, item) in items.iter().enumerate() {
        if let ItemKind::Label(name) = &item.kind
            && is_numeric(name)
        {
            definitions.entry(name.clone()).or_default().push(index);
        }
    }
    if definitions.is_empty() {
        return Ok(items.to_vec());
    }
    let unique = |name: &str, position: usize| format!("{name}#{position}");

    let mut out = items.to_vec();
    for (index, item) in out.iter_mut().enumerate() {
        let names: Vec<(usize, &mut String)> = match &mut item.kind {
            ItemKind::Label(name) if is_numeric(name) => {
                *name = unique(name, index);
                continue;
            }
            ItemKind::Label(_) => continue,
            ItemKind::Directive { args, .. } => args
                .iter_mut()
                .enumerate()
                .filter_map(|(position, arg)| match arg {
                    Arg::Expr(Expr {
                        sym: Some(name), ..
                    }) => Some((position, name)),
                    _ => None,
                })
                .collect(),
            ItemKind::Instr(Instruction { operands, .. }) => operands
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
                .collect(),
        };
        for (position, name) in names {
            let (label, direction) = name.split_at(name.len().saturating_sub(1));
            if !is_numeric(label) || !matches!(direction, "b" | "f") {
                continue;
            }
            let found = definitions.get(label).and_then(|defs| match direction {
                "b" => defs.iter().rev().find(|&&d| d < index),
                _ => defs.iter().find(|&&d| d > index),
            });
            let Some(&definition) = found else {
                let col = item.operand_cols.get(position).copied().unwrap_or(item.col);
                let side = if direction == "b" { "before" } else { "after" };
                return Err(Diagnostic::new(
                    item.line,
                    col,
                    format!("no `{label}:` label {side} `{name}`"),
                ));
            };
            *name = unique(label, definition);
        }
    }
    Ok(out)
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
            ItemKind::Instr(Instruction { mnemonic, operands }) => (operands, ends_block(mnemonic)),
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

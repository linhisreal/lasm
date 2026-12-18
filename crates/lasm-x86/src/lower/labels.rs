use std::collections::HashMap;

use lasm_ir::{Addr, Diagnostic, TEXT_BASE};

use super::prelude::referenced_symbols;
use crate::parser::{Arg, Instruction, Item, ItemKind, Operand};

// A label named other than as a jump or call target may be reached through a register.
pub(crate) fn taken(items: &[Item], symbols: &HashMap<String, Addr>) -> Vec<Addr> {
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

// Numeric labels repeat, so each gets a unique name; `#` can't appear in a real symbol.
pub(crate) fn resolve_local_labels(mut items: Vec<Item>) -> Result<Vec<Item>, Diagnostic> {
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
        return Ok(items);
    }
    let unique = |name: &str, position: usize| format!("{name}#{position}");
    for (index, item) in items.iter_mut().enumerate() {
        let mut names: Vec<&mut String> = Vec::new();
        match &mut item.kind {
            ItemKind::Label(name) if is_numeric(name) => {
                *name = unique(name, index);
                continue;
            }
            ItemKind::Label(_) => continue,
            ItemKind::Directive { args, .. } => {
                for arg in args {
                    if let Arg::Expr(e) = arg {
                        names.extend(e.sym.as_mut());
                        names.extend(e.minus.as_mut());
                    }
                }
            }
            ItemKind::Instr(Instruction { operands, .. }) => {
                for operand in operands {
                    names.extend(operand_symbols(operand));
                }
            }
        }
        for name in names {
            let (label, direction) = name.split_at(name.len().saturating_sub(1));
            if !is_numeric(label) || !matches!(direction, "b" | "f") {
                continue;
            }
            let found = definitions.get(label).and_then(|defs| match direction {
                "b" => defs.iter().rev().find(|&&d| d < index),
                _ => defs.iter().find(|&&d| d > index),
            });
            let Some(&definition) = found else {
                let side = if direction == "b" { "before" } else { "after" };
                return Err(Diagnostic::new(
                    item.line,
                    item.col,
                    format!("no `{label}:` label {side} `{name}`"),
                ));
            };
            *name = unique(label, definition);
        }
    }
    Ok(items)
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

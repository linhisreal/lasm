use std::collections::{HashMap, HashSet};

use super::END_OF_TEXT;
use crate::parser::{Arg, Expr, Instruction, Item, ItemKind, Operand};

pub(crate) const PRELUDE: &str = include_str!("../prelude.s");

// Appends the prelude functions the program reaches but doesn't define.
pub(crate) fn link_prelude(mut items: Vec<Item>, abi: Option<crate::FloatAbi>) -> Vec<Item> {
    let hard_float = match abi {
        Some(abi) => abi == crate::FloatAbi::Double,
        None => items.iter().any(uses_float_registers),
    };
    let mut chunks: Option<HashMap<String, Vec<Item>>> = None;
    let mut marked = false;
    loop {
        let defined: HashSet<&str> = items
            .iter()
            .filter_map(|item| match &item.kind {
                ItemKind::Label(name) => Some(name.as_str()),
                _ => None,
            })
            .collect();
        let mut wanted: Vec<String> = items
            .iter()
            .flat_map(referenced_symbols)
            .filter(|sym| !defined.contains(sym.as_str()))
            .cloned()
            .collect();
        let chunks = chunks.get_or_insert_with(|| prelude_chunks(hard_float));
        wanted.retain(|name| chunks.contains_key(name));
        if wanted.is_empty() {
            return items;
        }
        wanted.sort();
        wanted.dedup();
        if !marked {
            marked = true;
            items.push(directive_item(".text"));
            items.push(Item {
                line: 0,
                col: 0,
                kind: ItemKind::Instr(Instruction {
                    mnemonic: END_OF_TEXT.into(),
                    operands: Vec::new(),
                }),
                operand_cols: Vec::new(),
            });
        }
        for name in wanted {
            if let Some(chunk) = chunks.remove(&name) {
                let code = chunk
                    .iter()
                    .any(|i| matches!(i.kind, ItemKind::Instr(Instruction { .. })));
                items.push(directive_item(if code { ".text" } else { ".data" }));
                items.extend(chunk);
            }
        }
    }
}

fn directive_item(name: &str) -> Item {
    Item {
        line: 0,
        col: 0,
        kind: ItemKind::Directive {
            name: name.into(),
            args: Vec::new(),
        },
        operand_cols: Vec::new(),
    }
}

// A program passes floats in float registers (ilp32d) if it names one or its `.attribute arch`
// has F or D; the libm functions come in that ABI's form.
fn uses_float_registers(item: &Item) -> bool {
    match &item.kind {
        ItemKind::Instr(Instruction { operands, .. }) => {
            operands.iter().any(|o| matches!(o, Operand::FReg(_)))
        }
        ItemKind::Directive { name, args } if name == ".attribute" => match args.as_slice() {
            [Arg::Expr(tag), Arg::Str(arch)] if tag.sym.is_some() || tag.offset == 5 => {
                let arch = String::from_utf8_lossy(arch).to_ascii_lowercase();
                let mut parts = arch.split('_');
                let base = parts.next().unwrap_or("");
                let letters = base.get(4..).unwrap_or("");
                let named =
                    |p: &str| p.starts_with(['f', 'd']) && p[1..].starts_with(char::is_numeric);
                letters.contains(['f', 'd', 'g']) || parts.any(named)
            }
            _ => false,
        },
        _ => false,
    }
}

// Each chunk runs from a global label to the next; `name.ilp32` replaces `name` for programs
// that pass floats in integer registers.
fn prelude_chunks(hard_float: bool) -> HashMap<String, Vec<Item>> {
    let mut chunks: Vec<(String, Vec<Item>)> = Vec::new();
    for mut item in crate::parser::parse(PRELUDE).expect("the prelude parses") {
        if let ItemKind::Label(name) = &item.kind
            && !name.starts_with('.')
            && !name.starts_with(|c: char| c.is_ascii_digit())
        {
            chunks.push((name.clone(), Vec::new()));
        }
        if let ItemKind::Instr(Instruction { mnemonic, .. }) = &mut item.kind
            && let Some(internal) = mnemonic.strip_prefix("__lasm_")
        {
            *mnemonic = format!(".{internal}");
        }
        if let Some((_, chunk)) = chunks.last_mut() {
            chunk.push(item);
        }
    }
    chunks.sort_by_key(|(name, _)| name.ends_with(".ilp32"));
    let mut map = HashMap::new();
    for (name, mut chunk) in chunks {
        match name.strip_suffix(".ilp32") {
            Some(_) if hard_float => {}
            Some(base) => {
                chunk[0].kind = ItemKind::Label(base.to_string());
                map.insert(base.to_string(), chunk);
            }
            None => {
                map.insert(name, chunk);
            }
        }
    }
    map
}

fn referenced_symbols(item: &Item) -> Vec<&String> {
    let operands = match &item.kind {
        ItemKind::Instr(Instruction { operands, .. }) => operands,
        ItemKind::Directive { args, .. } => {
            return args
                .iter()
                .filter_map(|arg| match arg {
                    Arg::Expr(Expr {
                        sym: Some(name), ..
                    }) => Some(name),
                    _ => None,
                })
                .collect();
        }
        ItemKind::Label(_) => return Vec::new(),
    };
    operands
        .iter()
        .filter_map(|operand| match operand {
            Operand::Sym(name, _)
            | Operand::Hi(name, _)
            | Operand::Lo(name, _)
            | Operand::PcrelHi(name, _) => Some(name),
            Operand::Mem { offset, .. } => match offset.as_ref() {
                Operand::Sym(name, _) | Operand::Lo(name, _) => Some(name),
                _ => None,
            },
            _ => None,
        })
        .collect()
}

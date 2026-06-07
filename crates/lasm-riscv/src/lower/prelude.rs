use std::collections::HashMap;

use super::END_OF_TEXT;
use crate::parser::{Arg, Expr, Instruction, Item, ItemKind, Operand};

pub(crate) const PRELUDE: &str = include_str!("../prelude.s");

// Appends the prelude functions the program reaches but doesn't define.
pub(crate) fn link_prelude(items: Vec<Item>, abi: Option<crate::FloatAbi>) -> Vec<Item> {
    let hard_float = match abi {
        Some(abi) => abi == crate::FloatAbi::Double,
        None => items.iter().any(uses_float_registers),
    };
    let end = Instruction {
        mnemonic: END_OF_TEXT.into(),
        operands: Vec::new(),
    };
    lasm_asm::prelude::link(
        items,
        || prelude_chunks(hard_float),
        referenced_symbols,
        end,
    )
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
    let mut items = crate::parser::parse(PRELUDE).expect("the prelude parses");
    for item in &mut items {
        if let ItemKind::Instr(Instruction { mnemonic, .. }) = &mut item.kind
            && let Some(internal) = mnemonic.strip_prefix("__lasm_")
        {
            *mnemonic = format!(".{internal}");
        }
    }
    let mut chunks = lasm_asm::prelude::chunks(items);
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

use lasm_asm::prelude::{ROUNDS, uses_fenv};

use super::{END_OF_TEXT, touches_fcsr};
use crate::parser::{Arg, Expr, Instruction, Item, ItemKind, Operand};

pub(crate) const PRELUDE: &str = concat!(include_str!("../prelude.s"), include_str!("../libc.s"));

pub(crate) fn link_prelude(items: Vec<Item>, abi: Option<crate::FloatAbi>) -> Vec<Item> {
    let hard_float = match abi {
        Some(abi) => abi == crate::FloatAbi::Double,
        None => items.iter().any(uses_float_registers),
    };
    let rounds = (items.iter())
        .any(|item| touches_fcsr(item) || referenced_symbols(item).iter().any(|s| uses_fenv(s)));
    let mut suffixes = Vec::from_iter(rounds.then_some(ROUNDS));
    suffixes.extend((!hard_float).then_some(".ilp32"));
    let end = Instruction {
        mnemonic: END_OF_TEXT.into(),
        operands: Vec::new(),
        compressed: false,
    };
    lasm_asm::prelude::link(
        items,
        lasm_asm::prelude::finder(PRELUDE, suffixes, parsed),
        referenced_symbols,
        end,
    )
}

// Libm functions come in the program's ABI: ilp32d if it names a float register or has F or D,
// and otherwise as the prelude's `name.ilp32`, which passes floats in integer registers.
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

fn parsed(text: &str) -> Vec<Item> {
    let mut items = crate::parser::parse(text).expect("the prelude parses");
    for item in &mut items {
        if let ItemKind::Instr(Instruction { mnemonic, .. }) = &mut item.kind
            && let Some(internal) = mnemonic.strip_prefix("__lasm_")
        {
            *mnemonic = format!(".{internal}");
        }
    }
    items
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

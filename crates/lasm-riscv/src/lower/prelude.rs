use std::sync::LazyLock;

use lasm_asm::prelude::{Prelude, ROUNDS, unhide, uses_fenv};

use super::data::DIALECT;
use super::labels::named;
use super::{END_OF_TEXT, touches_fcsr};
use crate::parser::{Arg, Instruction, Item, ItemKind, Operand};

pub(crate) static PRELUDE: LazyLock<Prelude> = LazyLock::new(|| {
    Prelude::new(concat!(
        include_str!("../prelude.s"),
        include_str!("../libc.s")
    ))
});

pub(crate) fn link_prelude(mut items: Vec<Item>, abi: Option<crate::FloatAbi>) -> Vec<Item> {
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
    // Data may leave .text at an address no instruction can have.
    lasm_asm::place::align_end(&DIALECT, &mut items);
    lasm_asm::prelude::link(
        items,
        PRELUDE.finder(suffixes, parsed),
        referenced_symbols,
        end,
    )
}

fn uses_float_registers(item: &Item) -> bool {
    // Without float registers the libm functions are `name.ilp32`, which pass floats in integer ones.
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
        if let ItemKind::Instr(Instruction { mnemonic, .. }) = &mut item.kind {
            unhide(mnemonic);
        }
    }
    items
}

pub(super) fn referenced_symbols(item: &Item) -> Vec<&String> {
    match &item.kind {
        ItemKind::Instr(Instruction { operands, .. }) => {
            operands.iter().filter_map(named).map(|(n, _)| n).collect()
        }
        ItemKind::Directive { args, .. } => lasm_asm::named(args).map(|(n, _)| n).collect(),
        ItemKind::Label(_) => Vec::new(),
    }
}

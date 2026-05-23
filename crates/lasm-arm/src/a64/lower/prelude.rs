use std::collections::HashMap;

use super::END_OF_TEXT;
use super::labels::named;
use crate::a64::parser::{Arg, Expr, Instruction, Item, ItemKind};
use crate::common::Isa;

const A64: &str = include_str!("../prelude.s");
const A32: &str = include_str!("../../a32/prelude.s");

pub(crate) fn text(isa: Isa) -> &'static str {
    match isa {
        Isa::A64 => A64,
        Isa::A32 => A32,
    }
}

pub(crate) fn link_prelude(items: Vec<Item>, isa: Isa) -> Vec<Item> {
    let end = Instruction {
        mnemonic: END_OF_TEXT.into(),
        operands: Vec::new(),
    };
    lasm_asm::prelude::link(items, || chunks(isa), referenced_symbols, end)
}

fn chunks(isa: Isa) -> HashMap<String, Vec<Item>> {
    let mut items = crate::a64::parser::parse_as(text(isa), isa).expect("the prelude parses");
    for item in &mut items {
        if let ItemKind::Instr(Instruction { mnemonic, .. }) = &mut item.kind
            && let Some(internal) = mnemonic.strip_prefix("__lasm_")
        {
            *mnemonic = format!(".{internal}");
        }
    }
    lasm_asm::prelude::chunks(items).into_iter().collect()
}

fn referenced_symbols(item: &Item) -> Vec<&String> {
    match &item.kind {
        ItemKind::Instr(Instruction { operands, .. }) => operands
            .iter()
            .filter_map(|o| named(o).map(|(name, _)| name))
            .collect(),
        ItemKind::Directive { args, .. } => args
            .iter()
            .filter_map(|arg| match arg {
                Arg::Expr(Expr {
                    sym: Some(name), ..
                }) => Some(name),
                _ => None,
            })
            .collect(),
        ItemKind::Label(_) => Vec::new(),
    }
}

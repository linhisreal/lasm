use std::collections::HashMap;

use super::END_OF_TEXT;
use super::labels::named;
use crate::a64::parser::{Arg, Expr, Instruction, Item, ItemKind};

pub(crate) const PRELUDE: &str = include_str!("../prelude.s");

pub(crate) fn link_prelude(items: Vec<Item>) -> Vec<Item> {
    let end = Instruction {
        mnemonic: END_OF_TEXT.into(),
        operands: Vec::new(),
    };
    lasm_asm::prelude::link(items, chunks, referenced_symbols, end)
}

fn chunks() -> HashMap<String, Vec<Item>> {
    let items = crate::a64::parser::parse(PRELUDE).expect("the prelude parses");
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

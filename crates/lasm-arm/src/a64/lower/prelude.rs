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
    let soft = isa == Isa::A32 && crate::a32::passes_floats_in_core(&items);
    lasm_asm::prelude::link(items, || chunks(isa, soft), referenced_symbols, end)
}

// `name.soft` replaces `name` for programs that pass floats in core registers.
fn chunks(isa: Isa, soft: bool) -> HashMap<String, Vec<Item>> {
    let mut items = crate::a64::parser::parse_as(text(isa), isa).expect("the prelude parses");
    for item in &mut items {
        if let ItemKind::Instr(Instruction { mnemonic, .. }) = &mut item.kind
            && let Some(internal) = mnemonic.strip_prefix("__lasm_")
        {
            *mnemonic = format!(".{internal}");
        }
    }
    let mut chunks = lasm_asm::prelude::chunks(items);
    chunks.sort_by_key(|(name, _)| name.ends_with(".soft"));
    let mut map = HashMap::new();
    for (name, mut chunk) in chunks {
        match name.strip_suffix(".soft") {
            Some(_) if !soft => {}
            Some(base) => {
                chunk[0].kind = ItemKind::Label(base.into());
                map.insert(base.into(), chunk);
            }
            None => {
                map.insert(name, chunk);
            }
        }
    }
    map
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

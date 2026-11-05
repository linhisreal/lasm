use lasm_asm::prelude::{ROUNDS, uses_fenv};

use super::END_OF_TEXT;
use super::labels::named;
use crate::a64::parser::{Arg, Expr, Instruction, Item, ItemKind};
use crate::common::Isa;

const A64: &str = concat!(include_str!("../prelude.s"), include_str!("../libc.s"));
const A32: &str = concat!(
    include_str!("../../a32/prelude.s"),
    include_str!("../../a32/libc.s")
);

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
    // `name.soft` replaces `name` for programs that pass floats in core registers.
    let mut suffixes = Vec::from_iter(soft.then_some(".soft"));
    let sets = |item: &Item| referenced_symbols(item).iter().any(|s| uses_fenv(s));
    if super::status::tracks(&items) || items.iter().any(sets) {
        suffixes.push(ROUNDS);
    }
    let find = lasm_asm::prelude::finder(text(isa), suffixes, |text| parsed(text, isa));
    lasm_asm::prelude::link(items, find, referenced_symbols, end)
}

fn parsed(text: &str, isa: Isa) -> Vec<Item> {
    let mut items = crate::a64::parser::parse_as(text, isa).expect("the prelude parses");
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

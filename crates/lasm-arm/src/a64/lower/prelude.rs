use std::sync::LazyLock;

use lasm_asm::prelude::{Prelude, ROUNDS, unhide, uses_fenv};

use super::END_OF_TEXT;
use super::labels::named;
use crate::a64::parser::{Instruction, Item, ItemKind};
use crate::common::Isa;

static A64: LazyLock<Prelude> = LazyLock::new(|| {
    Prelude::new(concat!(
        include_str!("../prelude.s"),
        include_str!("../libc.s")
    ))
});
static A32: LazyLock<Prelude> = LazyLock::new(|| {
    Prelude::new(concat!(
        include_str!("../../a32/prelude.s"),
        include_str!("../../a32/libc.s")
    ))
});

pub(crate) fn of(isa: Isa) -> &'static Prelude {
    match isa {
        Isa::A64 => &A64,
        Isa::A32 => &A32,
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
    let find = of(isa).finder(suffixes, |text| parsed(text, isa));
    lasm_asm::prelude::link(items, find, referenced_symbols, end)
}

fn parsed(text: &str, isa: Isa) -> Vec<Item> {
    let mut items = crate::a64::parser::parse_as(text, isa).expect("the prelude parses");
    for item in &mut items {
        if let ItemKind::Instr(Instruction { mnemonic, .. }) = &mut item.kind {
            unhide(mnemonic);
        }
    }
    items
}

fn referenced_symbols(item: &Item) -> Vec<&String> {
    match &item.kind {
        ItemKind::Instr(Instruction { operands, .. }) => {
            operands.iter().filter_map(named).map(|(n, _)| n).collect()
        }
        ItemKind::Directive { args, .. } => lasm_asm::named(args).map(|(n, _)| n).collect(),
        ItemKind::Label(_) => Vec::new(),
    }
}

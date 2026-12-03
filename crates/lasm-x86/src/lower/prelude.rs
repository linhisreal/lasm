use std::sync::LazyLock;

use lasm_asm::prelude::{Prelude, ROUNDS, uses_fenv};
use lasm_asm::unwind::{THROWS, drop_tables};

use super::END_OF_TEXT;
use crate::parser::{Arg, Decor, Expr, Instruction, Item, ItemKind, Operand};

pub(crate) static PRELUDE: LazyLock<Prelude> = LazyLock::new(|| {
    Prelude::new(
        concat!(include_str!("../prelude.s"), include_str!("../libc.s")),
        &[include_str!("../libstdc++.s"), include_str!("../cow.s")],
    )
});

pub(crate) fn link_prelude(items: Vec<Item>, catches: bool) -> Vec<Item> {
    let rounds = items.iter().any(|item| {
        let loads = |m: &str| {
            m.ends_with("mxcsr")
                || matches!(m, "fldcw" | "fldenv" | "frstor" | "fxrstor" | "fxrstor64")
        };
        matches!(&item.kind, ItemKind::Instr(i) if loads(&i.mnemonic))
            || (referenced_symbols(item, true).iter()).any(|s| uses_fenv(s))
    });
    let mut suffixes = Vec::from_iter(rounds.then_some(ROUNDS));
    suffixes.extend(catches.then_some(THROWS));
    let find = PRELUDE.finder(suffixes, |text| {
        let items = crate::parser::parse(text).expect("the prelude parses");
        if catches { items } else { drop_tables(items) }
    });
    let end = Instruction {
        mnemonic: END_OF_TEXT.into(),
        decor: Decor::default(),
        size: None,
        src_size: None,
        operands: Vec::new(),
        prefixes: 0,
        locked: false,
        evex: None,
    };
    lasm_asm::prelude::link(items, find, |item| referenced_symbols(item, true), end)
}

pub(crate) fn referenced_symbols(item: &Item, targets: bool) -> Vec<&String> {
    fn of_operand(operand: &Operand, targets: bool) -> Option<&Expr> {
        match operand {
            Operand::Imm(e) => Some(e),
            Operand::Target(e) => targets.then_some(e),
            Operand::Mem(m) => Some(&m.disp),
            Operand::Indirect(inner) => of_operand(inner, targets),
            Operand::Reg(_) => None,
        }
    }
    let exprs: Vec<&Expr> = match &item.kind {
        ItemKind::Instr(Instruction { operands, .. }) => operands
            .iter()
            .filter_map(|operand| of_operand(operand, targets))
            .collect(),
        ItemKind::Directive { args, .. } => args
            .iter()
            .filter_map(|arg| match arg {
                Arg::Expr(e) => Some(e),
                _ => None,
            })
            .collect(),
        ItemKind::Label(_) => Vec::new(),
    };
    exprs
        .into_iter()
        .flat_map(|e| e.sym.iter().chain(e.minus.iter()))
        .collect()
}

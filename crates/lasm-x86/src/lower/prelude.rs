use super::END_OF_TEXT;
use crate::parser::{Arg, Expr, Instruction, Item, ItemKind, Operand};

pub(crate) const PRELUDE: &str = include_str!("../prelude.s");

// Appends the prelude functions the program reaches but doesn't define.
pub(crate) fn link_prelude(items: Vec<Item>) -> Vec<Item> {
    let chunks = || {
        lasm_asm::prelude::chunks(crate::parser::parse(PRELUDE).expect("the prelude parses"))
            .into_iter()
            .collect()
    };
    let end = Instruction {
        mnemonic: END_OF_TEXT.into(),
        size: None,
        src_size: None,
        operands: Vec::new(),
    };
    lasm_asm::prelude::link(items, chunks, |item| referenced_symbols(item, true), end)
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

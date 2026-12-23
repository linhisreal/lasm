use super::END_OF_TEXT;
use crate::parser::{Arg, Decor, Expr, Instruction, Item, ItemKind, Operand};

pub(crate) const PRELUDE: &str = concat!(include_str!("../prelude.s"), include_str!("../libc.s"));

pub(crate) fn link_prelude(items: Vec<Item>) -> Vec<Item> {
    let find = lasm_asm::prelude::finder(PRELUDE, None, |text| {
        crate::parser::parse(text).expect("the prelude parses")
    });
    let end = Instruction {
        mnemonic: END_OF_TEXT.into(),
        decor: Decor::default(),
        size: None,
        src_size: None,
        operands: Vec::new(),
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

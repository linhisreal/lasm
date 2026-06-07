use std::collections::{HashMap, HashSet};

use super::END_OF_TEXT;
use crate::parser::{Arg, Expr, Instruction, Item, ItemKind, Operand};

pub(crate) const PRELUDE: &str = include_str!("../prelude.s");

// Appends the prelude functions the program reaches but doesn't define.
pub(crate) fn link_prelude(mut items: Vec<Item>) -> Vec<Item> {
    let mut chunks: Option<HashMap<String, Vec<Item>>> = None;
    let mut marked = false;
    loop {
        let defined: HashSet<&str> = items
            .iter()
            .filter_map(|item| match &item.kind {
                ItemKind::Label(name) => Some(name.as_str()),
                _ => None,
            })
            .collect();
        let mut wanted: Vec<String> = items
            .iter()
            .flat_map(|item| referenced_symbols(item, true))
            .filter(|sym| !defined.contains(sym.as_str()))
            .cloned()
            .collect();
        if wanted.is_empty() {
            return items;
        }
        let chunks = chunks.get_or_insert_with(prelude_chunks);
        wanted.retain(|name| chunks.contains_key(name));
        if wanted.is_empty() {
            return items;
        }
        wanted.sort();
        wanted.dedup();
        if !marked {
            marked = true;
            items.push(text_directive_item());
            items.push(Item {
                line: 0,
                col: 0,
                kind: ItemKind::Instr(Instruction {
                    mnemonic: END_OF_TEXT.into(),
                    size: None,
                    src_size: None,
                    operands: Vec::new(),
                }),
                operand_cols: Vec::new(),
            });
        }
        for name in wanted {
            if let Some(chunk) = chunks.remove(&name) {
                items.push(text_directive_item());
                items.extend(chunk);
            }
        }
    }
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

fn text_directive_item() -> Item {
    Item {
        line: 0,
        col: 0,
        kind: ItemKind::Directive {
            name: ".text".into(),
            args: Vec::new(),
        },
        operand_cols: Vec::new(),
    }
}

fn prelude_chunks() -> HashMap<String, Vec<Item>> {
    let mut chunks: HashMap<String, Vec<Item>> = HashMap::new();
    let mut current = None;
    for item in crate::parser::parse(PRELUDE).expect("the prelude parses") {
        if let ItemKind::Label(name) = &item.kind
            && !name.starts_with('.')
            && !name.starts_with(|c: char| c.is_ascii_digit())
        {
            current = Some(name.clone());
        }
        if let Some(name) = &current {
            chunks.entry(name.clone()).or_default().push(item);
        }
    }
    chunks
}

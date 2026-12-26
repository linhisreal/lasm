use std::collections::{HashMap, HashSet};

use lasm_asm::image::{Image, Symbols};
use lasm_asm::labels::{alias, resolve_aliases};
use lasm_asm::sections::{Section, Sections};
use lasm_asm::{or_next, threads};
use lasm_ir::{Addr, DATA_BASE, Diagnostic, TEXT_BASE};

use super::END_OF_TEXT;
use super::data::DIALECT;
use super::labels::{asks, is_system_call};
use crate::parser::{Expr, Instruction, Item, ItemKind, Operand};

pub(crate) struct Layout {
    pub(crate) symbols: HashMap<String, Addr>,
    pub(crate) block_starts: HashSet<Addr>,
    pub(crate) pcrel: HashMap<Addr, Addr>,
    pub(crate) pcs: Vec<Addr>,
    pub(crate) image_len: usize,
    pub(crate) constants: Addr,
    // Whether .text is in memory, as it holds data.
    pub(crate) in_memory: bool,
}

impl Layout {
    pub(crate) fn is_code(&self, at: Addr) -> bool {
        at >= TEXT_BASE || self.in_memory && self.block_starts.contains(&at)
    }
}

pub(crate) fn layout(items: &[Item]) -> (Layout, Vec<Diagnostic>) {
    let (layout, problems) = arrange(items, TEXT_BASE);
    let image = layout.image_len;
    match lasm_asm::place::start_in_memory(&DIALECT, items, image) {
        Some(start) if problems.is_empty() => arrange(items, start),
        _ => (layout, problems),
    }
}

fn arrange(items: &[Item], start: Addr) -> (Layout, Vec<Diagnostic>) {
    let mut problems = Vec::new();
    let mut symbols = Symbols::default();
    let mut block_starts = HashSet::new();
    let mut code = HashSet::new();
    let mut auipcs = Vec::new();
    let mut aliases = Vec::new();
    let mut image = Image::default();
    let mut sections = Sections::new();
    let pcs = super::length::place(items, start);
    let zero = &|_: &_| Ok(0);
    let (mut places, wrong) = image.constants(&DIALECT, items, zero);
    problems.extend(wrong);
    let constants = image.end();

    for (index, item) in items.iter().enumerate() {
        let (pc, next) = (pcs[index], pcs[index + 1]);
        if or_next!(problems, sections.apply(item)) {
            continue;
        }
        if let Some(found) = or_next!(problems, alias(item)) {
            aliases.push(found);
            continue;
        }
        let section = sections.current;
        match &item.kind {
            _ if section == Section::Drop => {}
            ItemKind::Label(name) => {
                let defined = match section {
                    Section::Text => symbols.define(item, name, pc),
                    Section::Bss => symbols.define_bss(item, name, image.bss),
                    Section::Rodata => symbols.define(item, name, places.next().unwrap_or(0)),
                    _ => symbols.define(item, name, image.end()),
                };
                or_next!(problems, defined);
                if section == Section::Text {
                    block_starts.insert(pc);
                }
            }
            ItemKind::Directive { name, args } => {
                if section == Section::Text && !DIALECT.is_data(name) {
                    code.insert(pc);
                }
                if let Some((label, start)) = or_next!(problems, image.common(item, name, args)) {
                    or_next!(problems, symbols.define_bss(item, label, start));
                    continue;
                }
                or_next!(
                    problems,
                    image.directive(&DIALECT, section, (item, name, args), zero)
                );
            }
            ItemKind::Instr(Instruction {
                mnemonic, operands, ..
            }) => {
                code.insert(pc);
                if let [_, Operand::PcrelHi(name, offset)] = operands.as_slice() {
                    auipcs.push((pc, name, *offset, item));
                }
                if ends_block(mnemonic) {
                    block_starts.insert(next);
                }
            }
        }
    }

    let in_memory = start < TEXT_BASE;
    if in_memory {
        let end = pcs[items.len()];
        image.data.resize((end - DATA_BASE) as usize, 0);
        block_starts.retain(|at| code.contains(at));
    }
    image.align_bss();
    let mut symbols = symbols.finish(image.end());
    problems.extend(resolve_aliases(aliases, &mut symbols, value));
    let mut pcrel = HashMap::new();
    for (pc, name, offset, item) in auipcs {
        match symbols.get(name) {
            Some(target) => {
                pcrel.insert(pc, target.wrapping_add(offset as u32));
            }
            None => problems.push(item.error_at(1, format!("undefined symbol `{name}`"))),
        }
    }
    block_starts.extend(threads::calls(items, &pcs, asks(items), is_system_call));
    let layout = Layout {
        symbols,
        block_starts,
        pcrel,
        pcs,
        image_len: image.data.len(),
        constants,
        in_memory,
    };
    (layout, problems)
}

pub(crate) fn value(symbols: &HashMap<String, Addr>, e: &Expr) -> Result<i64, String> {
    match e.value(symbols) {
        Ok(value) => Ok((value as u32).into()),
        Err(name) => Err(format!("undefined symbol `{name}`")),
    }
}

pub(crate) fn ends_block(mnemonic: &str) -> bool {
    matches!(
        mnemonic,
        END_OF_TEXT
            | "j"
            | "jal"
            | "jump"
            | "jalr"
            | "cm.jt"
            | "cm.jalt"
            | "jr"
            | "call"
            | "tail"
            | "ret"
            | "beq"
            | "bne"
            | "blt"
            | "bge"
            | "bltu"
            | "bgeu"
            | "beqz"
            | "bnez"
            | "blez"
            | "bgez"
            | "bltz"
            | "bgtz"
            | "bgt"
            | "ble"
            | "bgtu"
            | "bleu"
    )
}

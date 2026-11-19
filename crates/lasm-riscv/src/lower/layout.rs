use std::collections::{HashMap, HashSet};

use lasm_asm::data::{align_up, bss_directive, data_directive, section_size, text_directive};
use lasm_asm::labels::{alias, resolve_aliases};
use lasm_asm::or_next;
use lasm_asm::sections::{Section, Sections};
use lasm_ir::{Addr, DATA_BASE, Diagnostic};

use super::END_OF_TEXT;
use super::data::DIALECT;
use crate::parser::{Arg, Expr, Instruction, Item, ItemKind, Operand};

pub(crate) struct Layout {
    pub(crate) symbols: HashMap<String, Addr>,
    pub(crate) block_starts: HashSet<Addr>,
    pub(crate) pcrel: HashMap<Addr, Addr>,
    /// The address of every item, and the end of the code last.
    pub(crate) pcs: Vec<Addr>,
}

pub(crate) fn layout(items: &[Item]) -> (Layout, Vec<Diagnostic>) {
    let mut problems = Vec::new();
    let mut symbols = HashMap::new();
    let mut text_labels = Vec::new();
    let mut bss_labels = Vec::new();
    let mut block_starts = HashSet::new();
    let mut auipcs = Vec::new();
    let mut aliases = Vec::new();
    let mut data = Vec::new();
    let mut bss_size = 0;
    let mut sections = Sections::new();
    let pcs = super::length::place(items);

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
                if symbols.contains_key(name) || bss_labels.iter().any(|(n, _)| n == name) {
                    let message = format!("`{name}` is defined twice");
                    problems.push(Diagnostic::new(item.line, item.col, message));
                    continue;
                }
                match section {
                    Section::Text => {
                        symbols.insert(name.clone(), pc);
                        text_labels.push(pc);
                    }
                    Section::Data | Section::Rodata => {
                        symbols.insert(name.clone(), DATA_BASE + data.len() as Addr);
                    }
                    Section::Bss => bss_labels.push((name.clone(), bss_size)),
                    Section::Drop => {}
                }
            }
            ItemKind::Directive { name, args } => {
                if let Some((label, start, end)) =
                    or_next!(problems, common(item, name, args, bss_size))
                {
                    if symbols.contains_key(&label) || bss_labels.iter().any(|(n, _)| *n == label) {
                        let col = item.operand_cols.first().copied().unwrap_or(item.col);
                        let message = format!("`{label}` is defined twice");
                        problems.push(Diagnostic::new(item.line, col, message));
                        continue;
                    }
                    bss_labels.push((label, start));
                    bss_size = end;
                    continue;
                }
                match section {
                    Section::Text => or_next!(problems, text_directive(&DIALECT, item, name)),
                    Section::Data | Section::Rodata => {
                        let zero = &|_: &_| Ok(0);
                        or_next!(
                            problems,
                            data_directive(&DIALECT, item, name, args, &mut data, zero)
                        )
                    }
                    Section::Bss => {
                        let end = bss_directive(&DIALECT, item, name, args, bss_size as u64);
                        bss_size = or_next!(problems, end) as u32
                    }
                    Section::Drop => {}
                }
            }
            ItemKind::Instr(Instruction {
                mnemonic, operands, ..
            }) => {
                if let [_, Operand::PcrelHi(name, offset)] = operands.as_slice() {
                    auipcs.push((pc, name.clone(), *offset, item));
                }
                if ends_block(mnemonic) {
                    block_starts.insert(next);
                }
            }
        }
    }

    let bss_base = DATA_BASE + data.len() as Addr;
    for (name, offset) in bss_labels {
        symbols.insert(name, bss_base + offset);
    }
    if let Err(problem) = resolve_aliases(aliases, &mut symbols, value) {
        problems.push(problem);
    }
    block_starts.extend(text_labels);
    let mut pcrel = HashMap::new();
    for (pc, name, offset, item) in auipcs {
        let Some(target) = symbols.get(&name) else {
            problems.push(Diagnostic::new(
                item.line,
                item.operand_cols.get(1).copied().unwrap_or(item.col),
                format!("undefined symbol `{name}`"),
            ));
            continue;
        };
        pcrel.insert(pc, target.wrapping_add(offset as u32));
    }
    let layout = Layout {
        symbols,
        block_starts,
        pcrel,
        pcs,
    };
    (layout, problems)
}

/// The 32-bit value of an expression.
pub(crate) fn value(symbols: &HashMap<String, Addr>, e: &Expr) -> Result<i64, String> {
    let addr = |name: &String| {
        let found = symbols.get(name).copied();
        found.ok_or_else(|| format!("undefined symbol `{name}`"))
    };
    let mut value = e.offset as u32;
    if let Some(sym) = &e.sym {
        value = value.wrapping_add(addr(sym)?);
    }
    if let Some(minus) = &e.minus {
        value = value.wrapping_sub(addr(minus)?);
    }
    Ok(value as i64)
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

pub(crate) fn common(
    item: &Item,
    name: &str,
    args: &[Arg],
    bss_size: u32,
) -> Result<Option<(String, u32, u32)>, Diagnostic> {
    let Some((label, size, align)) = lasm_asm::data::common(item, name, args)? else {
        return Ok(None);
    };
    let start = section_size(item, align_up(bss_size as u64, align))?;
    let end = section_size(item, start + size)?;
    Ok(Some((label, start as u32, end as u32)))
}

use std::collections::{HashMap, HashSet};

use lasm_asm::data::{align_up, bss_directive, data_directive, section_size, text_directive};
use lasm_asm::sections::{Section, Sections};
use lasm_ir::{Addr, DATA_BASE, Diagnostic, TEXT_BASE};

use super::END_OF_TEXT;
use super::data::DIALECT;
use crate::parser::{Arg, Instruction, Item, ItemKind, Operand};

pub(crate) struct Layout {
    pub(crate) symbols: HashMap<String, Addr>,
    pub(crate) block_starts: HashSet<Addr>,
    pub(crate) pcrel: HashMap<Addr, Addr>,
}

pub(crate) fn layout(items: &[Item]) -> Result<Layout, Diagnostic> {
    let mut symbols = HashMap::new();
    let mut text_labels = Vec::new();
    let mut bss_labels = Vec::new();
    let mut block_starts = HashSet::new();
    let mut auipcs = Vec::new();
    let mut data = Vec::new();
    let mut bss_size = 0;
    let mut sections = Sections::new();
    let mut pc = TEXT_BASE;

    for item in items {
        if sections.apply(item)? {
            continue;
        }
        let section = sections.current;
        match &item.kind {
            _ if section == Section::Drop => {}
            ItemKind::Label(name) => {
                if symbols.contains_key(name) || bss_labels.iter().any(|(n, _)| n == name) {
                    return Err(Diagnostic::new(
                        item.line,
                        item.col,
                        format!("`{name}` is defined twice"),
                    ));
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
                if let Some((label, start, end)) = common(item, name, args, bss_size)? {
                    if symbols.contains_key(&label) || bss_labels.iter().any(|(n, _)| *n == label) {
                        let col = item.operand_cols.first().copied().unwrap_or(item.col);
                        let message = format!("`{label}` is defined twice");
                        return Err(Diagnostic::new(item.line, col, message));
                    }
                    bss_labels.push((label, start));
                    bss_size = end;
                    continue;
                }
                match section {
                    Section::Text => text_directive(&DIALECT, item, name)?,
                    Section::Data | Section::Rodata => {
                        data_directive(&DIALECT, item, name, args, &mut data, &|_| Ok(0))?
                    }
                    Section::Bss => {
                        bss_size =
                            bss_directive(&DIALECT, item, name, args, bss_size as u64)? as u32
                    }
                    Section::Drop => {}
                }
            }
            ItemKind::Instr(Instruction { mnemonic, operands }) => {
                if let [_, Operand::PcrelHi(name, offset)] = operands.as_slice() {
                    auipcs.push((pc, name.clone(), *offset, item));
                }
                if ends_block(mnemonic) {
                    block_starts.insert(pc + 4);
                }
                pc += 4;
            }
        }
    }

    let bss_base = DATA_BASE + data.len() as Addr;
    for (name, offset) in bss_labels {
        symbols.insert(name, bss_base + offset);
    }
    block_starts.extend(text_labels);
    let mut pcrel = HashMap::new();
    for (pc, name, offset, item) in auipcs {
        let Some(target) = symbols.get(&name) else {
            return Err(Diagnostic::new(
                item.line,
                item.operand_cols.get(1).copied().unwrap_or(item.col),
                format!("undefined symbol `{name}`"),
            ));
        };
        pcrel.insert(pc, target.wrapping_add(offset as u32));
    }
    Ok(Layout {
        symbols,
        block_starts,
        pcrel,
    })
}

pub(crate) fn ends_block(mnemonic: &str) -> bool {
    matches!(
        mnemonic,
        END_OF_TEXT
            | "j"
            | "jal"
            | "jump"
            | "jalr"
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

// `.comm name, size[, align]` puts `name` in .bss wherever it appears; returns the name, where
// it starts and the new bss size.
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

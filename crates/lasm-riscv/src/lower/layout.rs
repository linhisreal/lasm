use std::collections::{HashMap, HashSet};

use lasm_asm::data::{MAX_SECTION_SIZE, bss_directive, data_directive, text_directive};
use lasm_ir::{Addr, DATA_BASE, Diagnostic, TEXT_BASE};

use super::data::DIALECT;
use super::{Ctx, END_OF_TEXT};
use crate::parser::{Arg, Expr, Instruction, Item, ItemKind, Operand};

#[derive(Clone, Copy, PartialEq)]
pub(crate) enum Section {
    Text,
    Data,
    Bss,
    Drop,
}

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
    let mut section = Section::Text;
    let mut pc = TEXT_BASE;

    for item in items {
        match &item.kind {
            _ if section == Section::Drop && !is_section_switch(item) => {}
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
                    Section::Data => {
                        symbols.insert(name.clone(), DATA_BASE + data.len() as Addr);
                    }
                    Section::Bss => bss_labels.push((name.clone(), bss_size)),
                    Section::Drop => {}
                }
            }
            ItemKind::Directive { name, args } => {
                if let Some(next) = section_switch(name, args) {
                    section = next;
                    continue;
                }
                let ctx = Ctx {
                    item,
                    symbols: None,
                    pcrel: None,
                    pc,
                    fcsr: false,
                    doubles: 0,
                };
                if name == ".comm" || name == ".lcomm" {
                    let (label, size) = common(&ctx, args, bss_size)?;
                    if symbols.contains_key(&label) || bss_labels.iter().any(|(n, _)| *n == label) {
                        return Err(ctx.error_at(0, format!("`{label}` is defined twice")));
                    }
                    bss_labels.push((label, size - ctx.count(&args[1..])?));
                    bss_size = size;
                    continue;
                }
                match section {
                    Section::Text => text_directive(&DIALECT, item, name)?,
                    Section::Data => {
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

pub(crate) fn section_switch(name: &str, args: &[Arg]) -> Option<Section> {
    let target = match name {
        ".section" => match args.first() {
            Some(Arg::Expr(Expr { sym: Some(s), .. })) => s.as_str(),
            Some(Arg::Str(s)) => std::str::from_utf8(s).unwrap_or(""),
            _ => return None,
        },
        ".text" | ".data" | ".rodata" | ".bss" => name,
        _ => return None,
    };
    let base = target.split('.').nth(1).unwrap_or("");
    Some(match base {
        "text" => Section::Text,
        "bss" | "sbss" | "tbss" => Section::Bss,
        "note" | "comment" | "debug_abbrev" | "debug_info" | "debug_line" | "debug_str"
        | "eh_frame" | "riscv" | "llvm_addrsig" => Section::Drop,
        _ if base.starts_with("debug") || base.starts_with("llvm") => Section::Drop,
        _ => Section::Data,
    })
}

pub(crate) fn is_section_switch(item: &Item) -> bool {
    matches!(&item.kind, ItemKind::Directive { name, args } if section_switch(name, args).is_some())
}

// `.comm name, size[, align]` puts `name` in .bss wherever it appears; returns the name and the new bss size.
pub(crate) fn common(ctx: &Ctx, args: &[Arg], bss_size: u32) -> Result<(String, u32), Diagnostic> {
    let (
        Some(Arg::Expr(Expr {
            sym: Some(name),
            minus: None,
            offset: 0,
        })),
        2 | 3,
    ) = (args.first(), args.len())
    else {
        return Err(ctx.error_at_item("expected `.comm name, size[, align]`"));
    };
    let size = ctx.count(&args[1..])?;
    let to = match args.get(2) {
        Some(_) => ctx.count(&args[2..])?.max(1),
        None => 1,
    };
    if !to.is_power_of_two() {
        return Err(ctx.error_at(2, "alignment must be a power of two"));
    }
    let start = section_size(ctx, align(bss_size as u64, to))?;
    Ok((name.clone(), section_size(ctx, start as u64 + size as u64)?))
}

pub(crate) fn section_size(ctx: &Ctx, size: u64) -> Result<u32, Diagnostic> {
    if size > MAX_SECTION_SIZE {
        return Err(ctx.error_at(0, format!("section grows past {MAX_SECTION_SIZE:#x} bytes")));
    }
    Ok(size as u32)
}

pub(crate) fn align(value: u64, to: u32) -> u64 {
    value.div_ceil(to as u64) * to as u64
}

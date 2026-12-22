use std::collections::{HashMap, HashSet};

use lasm_asm::data::{align_up, bss_directive, data_directive, section_size, text_directive};
use lasm_asm::or_next;
use lasm_asm::sections::{Section, Sections};
use lasm_ir::{Addr, DATA_BASE, Diagnostic, TEXT_BASE};

use super::END_OF_TEXT;
use super::data::DIALECT;
use super::extension::plain;
use crate::a64::parser::{Arg, Expr, Instruction, Item, ItemKind};
use crate::common::Isa;

pub(crate) struct Layout {
    pub(crate) symbols: HashMap<String, Addr>,
    pub(crate) block_starts: HashSet<Addr>,
    /// Each item's address in .text; for an item elsewhere, where .text had got to.
    pub(crate) addresses: Vec<Addr>,
    /// Where the program's own data ends.
    pub(crate) end: Addr,
}

/// `sizes` holds each .text item's length when .text is part of the data image.
pub(crate) fn layout(items: &[Item], isa: Isa, sizes: Option<&[u32]>) -> (Layout, Vec<Diagnostic>) {
    let mut problems = Vec::new();
    let mut symbols = HashMap::new();
    let mut text_labels = Vec::new();
    // Labels whose code hasn't come yet; the ones before data in .text are dropped.
    let mut named = Vec::new();
    let mut addresses = Vec::with_capacity(items.len());
    let mut bss_labels: Vec<(String, u32)> = Vec::new();
    let mut block_starts = HashSet::new();
    let mut data = Vec::new();
    let mut bss_size = 0;
    let mut sections = Sections::new();
    let mut pc = TEXT_BASE;
    let mut aliases: Vec<(&Item, String, Expr)> = Vec::new();

    for (index, item) in items.iter().enumerate() {
        if or_next!(problems, sections.apply(item)) {
            continue;
        }
        let section = sections.current;
        if sizes.is_some() && section == Section::Text {
            pc = DATA_BASE + data.len() as Addr;
        }
        addresses.resize(index, pc);
        addresses.push(pc);
        let defined = |name: &str, symbols: &HashMap<String, Addr>, bss: &[(String, u32)]| {
            symbols.contains_key(name) || bss.iter().any(|(n, _)| n == name)
        };
        match &item.kind {
            _ if section == Section::Drop => {}
            ItemKind::Label(name) => {
                if defined(name, &symbols, &bss_labels) {
                    let message = format!("`{name}` is defined twice");
                    problems.push(Diagnostic::new(item.line, item.col, message));
                    continue;
                }
                match section {
                    Section::Text => {
                        symbols.insert(name.clone(), pc);
                        named.push(pc);
                    }
                    Section::Data | Section::Rodata => {
                        symbols.insert(name.clone(), DATA_BASE + data.len() as Addr);
                    }
                    Section::Bss => bss_labels.push((name.clone(), bss_size)),
                    Section::Drop => {}
                }
            }
            ItemKind::Directive { name, args } if is_alias(name) => match args.as_slice() {
                [
                    Arg::Expr(Expr {
                        sym: Some(alias),
                        minus: None,
                        offset: 0,
                        shift: 0,
                    }),
                    Arg::Expr(value),
                ] => aliases.push((item, alias.clone(), value.clone())),
                _ => problems.push(Diagnostic::new(
                    item.line,
                    item.col,
                    format!("expected `{name} name, value`"),
                )),
            },
            ItemKind::Directive { name, args } => {
                if let Some((label, start, end)) =
                    or_next!(problems, common(item, name, args, bss_size))
                {
                    if defined(&label, &symbols, &bss_labels) {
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
                    Section::Text if sizes.is_some() => {
                        if crate::a32::native::is_data(name) {
                            named.clear();
                        }
                        let bytes = sizes.map_or(0, |s| s[index]);
                        let zero = &|_: &_| Ok(0);
                        or_next!(
                            problems,
                            native_directive(item, name, args, &mut data, bytes, zero)
                        )
                    }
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
            ItemKind::Instr(instr) => {
                text_labels.append(&mut named);
                let bytes = sizes.map_or(4, |s| s[index]);
                if ends_block(instr, isa) {
                    block_starts.insert(pc + bytes);
                }
                pc += bytes;
                if sizes.is_some() && section == Section::Text {
                    data.resize(data.len() + bytes as usize, 0);
                }
            }
        }
    }

    let bss_base = DATA_BASE + data.len() as Addr;
    for (name, offset) in bss_labels {
        symbols.insert(name, bss_base + offset);
    }
    // An alias may name another alias, so resolve them until none is left.
    while !aliases.is_empty() {
        let before = aliases.len();
        aliases.retain(|(item, alias, value)| {
            let known = |name: &Option<String>| match name {
                None => Some(0i64),
                Some(name) => symbols.get(name).map(|&a| a as i64),
            };
            let (Some(plus), Some(minus)) = (known(&value.sym), known(&value.minus)) else {
                return true;
            };
            if symbols.contains_key(alias) {
                let message = format!("`{alias}` is defined twice");
                problems.push(Diagnostic::new(item.line, item.col, message));
                return false;
            }
            symbols.insert(
                alias.clone(),
                ((plus - minus + value.offset) >> value.shift) as Addr,
            );
            false
        });
        if aliases.len() == before {
            for (item, _, value) in aliases {
                let name = value.sym.or(value.minus).unwrap_or_default();
                let message = format!("undefined symbol `{name}`");
                problems.push(Diagnostic::new(item.line, item.col, message));
            }
            break;
        }
    }
    text_labels.append(&mut named);
    block_starts.extend(text_labels);
    (
        Layout {
            symbols,
            block_starts,
            addresses,
            end: bss_base + bss_size,
        },
        problems,
    )
}

/// A directive in a .text that is part of the data image.
pub(crate) fn native_directive(
    item: &Item,
    name: &str,
    args: &[Arg],
    data: &mut Vec<u8>,
    bytes: u32,
    resolve: &dyn Fn(&Expr) -> Result<i64, String>,
) -> Result<(), Diagnostic> {
    if matches!(name, ".align" | ".balign" | ".p2align") {
        data.resize(data.len() + bytes as usize, 0);
        return Ok(());
    }
    data_directive(&DIALECT, item, name, args, data, resolve)
}

pub(crate) fn is_alias(name: &str) -> bool {
    matches!(name, ".set" | ".equ" | ".equiv")
}

/// Whether the code after `instr` may have been changed by then: on A32 a system call flushes.
pub(crate) fn synchronizes(instr: &Instruction, isa: Isa) -> bool {
    let (name, _) = crate::reads::base(instr, isa);
    name == "isb" || isa == Isa::A32 && matches!(name, "svc" | "swi")
}

pub(crate) fn ends_block(instr: &Instruction, isa: Isa) -> bool {
    let mnemonic = instr.mnemonic.as_str();
    if isa == Isa::A32 {
        return mnemonic == END_OF_TEXT || crate::a32::ends_block(instr);
    }
    let mnemonic = plain(mnemonic);
    mnemonic == END_OF_TEXT
        || mnemonic.starts_with("b.")
        || super::copy::parse(mnemonic).is_some_and(|(_, stage, _)| stage > 0)
        || matches!(
            mnemonic,
            "b" | "bl" | "br" | "blr" | "ret" | "cbz" | "cbnz" | "tbz" | "tbnz"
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

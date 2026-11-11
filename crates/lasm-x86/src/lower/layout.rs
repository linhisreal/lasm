use std::collections::{HashMap, HashSet};

use lasm_asm::data::{
    align_up, alignment, bss_directive, common, data_directive, section_size, text_directive,
};
use lasm_asm::or_next;
use lasm_asm::sections::{Section, Sections};
use lasm_ir::{Addr, DATA_BASE, Diagnostic, TEXT_BASE};

use super::data::DIALECT;
use super::string::{Repeat, string_op};
use super::{END_OF_TEXT, err, resolve};
use crate::parser::{Arg, Expr, Instruction, Item, ItemKind, THREAD};

const TLS_SIZE: u32 = 64;

pub(crate) fn drop_ignored_sections(items: Vec<Item>) -> Result<Vec<Item>, Diagnostic> {
    let mut sections = Sections::new();
    let mut out = Vec::with_capacity(items.len());
    for item in items {
        if !sections.apply(&item)? && sections.current == Section::Drop {
            continue;
        }
        out.push(item);
    }
    Ok(out)
}

fn ends_block(mnemonic: &str) -> bool {
    mnemonic == END_OF_TEXT
        || mnemonic == "call"
        || mnemonic == "ret"
        || mnemonic.starts_with('j')
        || mnemonic.starts_with("loop")
        || string_op(mnemonic).is_some_and(|s| s.repeat != Repeat::Once)
}

pub(crate) struct Layout {
    pub(crate) symbols: HashMap<String, Addr>,
    pub(crate) block_starts: HashSet<Addr>,
    pub(crate) rodata_base: Addr,
    pub(crate) tls_base: Addr,
    pub(crate) image_len: usize,
    pub(crate) bss_size: u32,
}

pub(crate) fn layout(items: &[Item]) -> (Layout, Vec<Diagnostic>) {
    let mut problems = Vec::new();
    let mut sections = Sections::new();
    let mut aliases: Vec<(&Item, String, Expr)> = Vec::new();
    let mut pc = TEXT_BASE;
    let mut sizes: HashMap<&str, u64> = HashMap::new();
    let mut scratch = Vec::new();
    let mut placed: Vec<(String, Section, u64)> = Vec::new();
    let mut block_starts = HashSet::new();
    let mut bss_len: u64 = 0;
    let mut bss_align: u64 = 16;
    let zero = |_: &Expr| Ok(0);

    for item in items {
        if or_next!(problems, sections.apply(item)) {
            continue;
        }
        let section = sections.current;
        if let ItemKind::Directive { name, args } = &item.kind
            && matches!(name.as_str(), ".set" | ".equ" | ".equiv")
        {
            let (
                Some(Arg::Expr(Expr {
                    sym: Some(alias),
                    minus: None,
                    offset: 0,
                    shift: 0,
                })),
                Some(Arg::Expr(value)),
                None,
            ) = (args.first(), args.get(1), args.get(2))
            else {
                problems.push(err(item, format!("`{name}` takes a symbol and a value")));
                continue;
            };
            aliases.push((item, alias.clone(), value.clone()));
            continue;
        }
        let offset = match section {
            Section::Text => (pc - TEXT_BASE) as u64,
            Section::Data => sizes.get("data").copied().unwrap_or(0),
            Section::Rodata => sizes.get("rodata").copied().unwrap_or(0),
            Section::Bss => bss_len,
            Section::Drop => 0,
        };
        match &item.kind {
            ItemKind::Label(name) => {
                if placed.iter().any(|(n, ..)| n == name) {
                    problems.push(err(item, format!("`{name}` is defined twice")));
                    continue;
                }
                placed.push((name.clone(), section, offset));
                if section == Section::Text {
                    block_starts.insert(pc);
                }
            }
            ItemKind::Instr(Instruction { mnemonic, .. }) => {
                if section != Section::Text {
                    problems.push(err(item, "instructions belong in .text"));
                    pc += 4;
                    continue;
                }
                if ends_block(mnemonic) && string_op(mnemonic).is_some() {
                    block_starts.insert(pc);
                }
                pc += 4;
                if ends_block(mnemonic) {
                    block_starts.insert(pc);
                }
            }
            ItemKind::Directive { name, args } => {
                if let Some((symbol, size, align)) = or_next!(problems, common(item, name, args)) {
                    bss_align = bss_align.max(align);
                    bss_len = or_next!(
                        problems,
                        section_size(item, align_up(bss_len, align) + size)
                    );
                    placed.push((symbol, Section::Bss, bss_len - size));
                    continue;
                }
                let key = match section {
                    Section::Data => "data",
                    Section::Rodata => "rodata",
                    _ => "",
                };
                if key.is_empty() {
                    if section == Section::Bss {
                        if let Some(to) = or_next!(problems, alignment(&DIALECT, item, name, args))
                        {
                            bss_align = bss_align.max(to);
                        }
                        let end =
                            or_next!(problems, bss_directive(&DIALECT, item, name, args, bss_len));
                        bss_len = or_next!(problems, section_size(item, end));
                    } else {
                        or_next!(problems, text_directive(&DIALECT, item, name));
                    }
                    continue;
                }
                scratch.clear();
                scratch.resize(offset as usize, 0);
                or_next!(
                    problems,
                    data_directive(&DIALECT, item, name, args, &mut scratch, &zero)
                );
                sizes.insert(
                    key,
                    or_next!(problems, section_size(item, scratch.len() as u64)),
                );
            }
        }
    }

    let data_len = sizes.get("data").copied().unwrap_or(0);
    let rodata_offset = align_up(data_len, 16);
    let image_len = rodata_offset + sizes.get("rodata").copied().unwrap_or(0);
    let bss_offset = align_up(DATA_BASE as u64 + image_len, bss_align) - DATA_BASE as u64;
    let tls_offset = align_up(bss_offset + bss_len, 16);
    let base = DATA_BASE as u64;
    let mut symbols: HashMap<String, Addr> = placed
        .into_iter()
        .filter_map(|(name, section, offset)| {
            let addr = match section {
                Section::Text => TEXT_BASE as u64 + offset,
                Section::Data => base + offset,
                Section::Rodata => base + rodata_offset + offset,
                Section::Bss => base + bss_offset + offset,
                Section::Drop => return None,
            };
            Some((name, addr as Addr))
        })
        .collect();
    symbols.insert(THREAD.to_string(), (base + tls_offset) as Addr);
    while !aliases.is_empty() {
        let before = aliases.len();
        let mut failure = None;
        aliases.retain(|(item, alias, value)| match resolve(&symbols, value, 0) {
            Ok(v) => {
                symbols.insert(alias.clone(), v as Addr);
                false
            }
            Err(message) => {
                failure = Some(err(item, message));
                true
            }
        });
        if aliases.len() == before {
            problems.push(failure.expect("an alias failed"));
            break;
        }
    }
    let layout = Layout {
        symbols,
        block_starts,
        rodata_base: (base + rodata_offset) as Addr,
        tls_base: (base + tls_offset) as Addr,
        image_len: image_len as usize,
        bss_size: (tls_offset - image_len) as u32 + TLS_SIZE,
    };
    (layout, problems)
}

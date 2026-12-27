use std::collections::{HashMap, HashSet};

use lasm_asm::data::{align_up, alignment, bss_directive, common, data_directive, text_directive};
use lasm_asm::labels::{alias, resolve_aliases};
use lasm_asm::or_next;
use lasm_asm::sections::{Section, Sections};
use lasm_asm::threads::{self, BLOCK};
use lasm_ir::{Addr, DATA_BASE, Diagnostic, TEXT_BASE};

use super::data::DIALECT;
use super::labels::{asks, is_system_call};
use super::string::{Repeat, string_op};
use super::{END_OF_TEXT, resolve};
use crate::parser::{Expr, GOT, Instruction, Item, ItemKind, Operand, Segment, THREAD};

const TLS_SIZE: u32 = 64;
const LARGEST_TLS: i64 = 4096;

pub(crate) fn thread_size(items: &[Item]) -> u32 {
    // `-fsplit-stack` reads its stack's limit at `%fs:112`, which is 0 here.
    let ends = items.iter().flat_map(|item| match &item.kind {
        ItemKind::Instr(i) => i.operands.as_slice(),
        _ => &[],
    });
    let ends = ends.filter_map(|o| match o {
        Operand::Mem(m) if m.segment == Some(Segment::Fs) && m.disp.sym.is_none() => {
            Some(m.disp.offset + 8).filter(|end| (0..=LARGEST_TLS).contains(end))
        }
        _ => None,
    });
    let end = ends.max().unwrap_or(0) as u32;
    end.next_multiple_of(16).max(TLS_SIZE)
}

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
    pub(crate) constants: Addr,
    pub(crate) tls_base: Addr,
    pub(crate) image_len: usize,
    pub(crate) bss_size: u32,
    pub(crate) pcs: Vec<Addr>,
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
    match lasm_asm::place::start_in_memory(&DIALECT, items, layout.image_len) {
        Some(start) if problems.is_empty() => arrange(items, start),
        _ => (layout, problems),
    }
}

fn arrange(items: &[Item], start: Addr) -> (Layout, Vec<Diagnostic>) {
    let mut problems = Vec::new();
    let mut sections = Sections::new();
    let mut aliases = Vec::new();
    let pcs = super::length::place(items, start);
    let (mut data, mut rodata) = (Vec::new(), Vec::new());
    let mut placed: HashMap<&str, (Section, u64)> = HashMap::new();
    let mut block_starts = HashSet::new();
    let mut code = HashSet::new();
    let mut bss_len: u64 = 0;
    let (mut data_align, mut bss_align) = (16u64, 16u64);
    let zero = |_: &Expr| Ok(0);

    for (index, item) in items.iter().enumerate() {
        let (pc, next) = (pcs[index], pcs[index + 1]);
        if or_next!(problems, sections.apply(item)) {
            continue;
        }
        let section = sections.current;
        if let Some(found) = or_next!(problems, alias(item)) {
            aliases.push(found);
            continue;
        }
        match &item.kind {
            ItemKind::Label(name) => {
                if placed.contains_key(name.as_str()) {
                    problems.push(item.error(format!("`{name}` is defined twice")));
                    continue;
                }
                let offset = match section {
                    Section::Text => (pc - start).into(),
                    Section::Data => data.len() as u64,
                    Section::Rodata => rodata.len() as u64,
                    Section::Bss => bss_len,
                    Section::Drop => 0,
                };
                placed.insert(name, (section, offset));
                if section == Section::Text {
                    block_starts.insert(pc);
                }
            }
            ItemKind::Instr(Instruction { mnemonic, .. }) => {
                if section != Section::Text {
                    problems.push(item.error("instructions belong in .text"));
                    continue;
                }
                code.insert(pc);
                if ends_block(mnemonic) {
                    block_starts.insert(next);
                    if string_op(mnemonic).is_some() {
                        block_starts.insert(pc);
                    }
                }
            }
            ItemKind::Directive { name, args } => {
                if section == Section::Text && !DIALECT.is_data(name) {
                    code.insert(pc);
                }
                if let Some(common) = or_next!(problems, common(item, name, args, bss_len)) {
                    bss_align = bss_align.max(common.align);
                    bss_len = common.end;
                    placed.insert(common.name, (Section::Bss, common.start));
                    continue;
                }
                let done = match section {
                    Section::Data => {
                        let to = or_next!(problems, alignment(&DIALECT, item, name, args));
                        data_align = data_align.max(to.unwrap_or(1));
                        data_directive(&DIALECT, item, name, args, &mut data, &zero)
                    }
                    Section::Rodata => {
                        data_directive(&DIALECT, item, name, args, &mut rodata, &zero)
                    }
                    Section::Bss => {
                        let to = or_next!(problems, alignment(&DIALECT, item, name, args));
                        bss_align = bss_align.max(to.unwrap_or(1));
                        let end = bss_directive(&DIALECT, item, name, args, bss_len);
                        end.map(|end| bss_len = end)
                    }
                    _ => text_directive(&DIALECT, item, name),
                };
                or_next!(problems, done);
            }
        }
    }

    // Constants come first, so that a store has only one address to compare with.
    let base = u64::from(DATA_BASE);
    let data_offset = align_up(base + rodata.len() as u64, data_align) - base;
    let mut image_len = data_offset + data.len() as u64;
    let in_memory = start < TEXT_BASE;
    if in_memory {
        image_len = u64::from(pcs[items.len()]) - base;
        block_starts.retain(|at| code.contains(at));
    }
    let bss_offset = align_up(base + image_len, bss_align) - base;
    let tls_offset = align_up(bss_offset + bss_len, 16);
    let mut symbols: HashMap<String, Addr> = placed
        .into_iter()
        .filter_map(|(name, (section, offset))| {
            let start = match section {
                Section::Text => start.into(),
                Section::Data => base + data_offset,
                Section::Rodata => base,
                Section::Bss => base + bss_offset,
                Section::Drop => return None,
            };
            Some((name.to_string(), (start + offset) as Addr))
        })
        .collect();
    symbols.insert(GOT.to_string(), 0);
    // A program with threads has the block after its thread-local variables.
    let own = symbols.get(BLOCK).copied();
    let tls_base = own.unwrap_or((base + tls_offset) as Addr);
    symbols.insert(THREAD.to_string(), tls_base);
    problems.extend(resolve_aliases(aliases, &mut symbols, resolve));
    block_starts.extend(threads::calls(items, &pcs, asks(items), is_system_call));
    let layout = Layout {
        symbols,
        block_starts,
        constants: (base + data_offset) as Addr,
        tls_base,
        image_len: image_len as usize,
        bss_size: (tls_offset - image_len) as u32 + own.map_or_else(|| thread_size(items), |_| 0),
        pcs,
        in_memory,
    };
    (layout, problems)
}

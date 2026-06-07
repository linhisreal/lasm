use std::collections::{HashMap, HashSet};

use lasm_asm::data::{MAX_SECTION_SIZE, alignment, bss_directive, data_directive, text_directive};
use lasm_ir::{Addr, DATA_BASE, Diagnostic, TEXT_BASE};

use super::data::DIALECT;
use super::string::{Repeat, string_op};
use super::{END_OF_TEXT, err, resolve};
use crate::parser::{Arg, Expr, Instruction, Item, ItemKind};

#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub(crate) enum Section {
    Text,
    Data,
    Rodata,
    Bss,
    Drop,
}

const TLS_SIZE: u32 = 64;

fn section_of(name: &str) -> Option<Section> {
    let matches = |prefix: &str| name == prefix || name.starts_with(&format!("{prefix}."));
    if matches(".text") {
        Some(Section::Text)
    } else if matches(".data") {
        Some(Section::Data)
    } else if matches(".rodata") {
        Some(Section::Rodata)
    } else if matches(".bss") {
        Some(Section::Bss)
    } else if [".note", ".comment", ".eh_frame", ".debug"]
        .iter()
        .any(|p| matches(p) || name.starts_with(p))
    {
        Some(Section::Drop)
    } else {
        None
    }
}

/// The current section, with what `.previous` and `.popsection` go back to.
pub(crate) struct Sections {
    pub(crate) current: Section,
    previous: Section,
    stack: Vec<(Section, Section)>,
}

impl Sections {
    pub(crate) fn new() -> Self {
        Sections {
            current: Section::Text,
            previous: Section::Text,
            stack: Vec::new(),
        }
    }

    /// Applies a section directive and reports whether `item` was one.
    pub(crate) fn apply(&mut self, item: &Item) -> Result<bool, Diagnostic> {
        if let ItemKind::Directive { name, .. } = &item.kind {
            match name.as_str() {
                ".previous" => {
                    std::mem::swap(&mut self.current, &mut self.previous);
                    return Ok(true);
                }
                ".popsection" => {
                    let (current, previous) = self
                        .stack
                        .pop()
                        .ok_or_else(|| err(item, "`.popsection` without `.pushsection`"))?;
                    self.current = current;
                    self.previous = previous;
                    return Ok(true);
                }
                ".pushsection" => self.stack.push((self.current, self.previous)),
                _ => {}
            }
        }
        let Some(next) = section_switch(item)? else {
            return Ok(false);
        };
        self.previous = self.current;
        self.current = next;
        Ok(true)
    }
}

fn section_switch(item: &Item) -> Result<Option<Section>, Diagnostic> {
    let ItemKind::Directive { name, args } = &item.kind else {
        return Ok(None);
    };
    match name.as_str() {
        ".text" => Ok(Some(Section::Text)),
        ".data" => Ok(Some(Section::Data)),
        ".bss" => Ok(Some(Section::Bss)),
        ".section" | ".pushsection" => {
            let section = match args.first() {
                Some(Arg::Expr(Expr { sym: Some(s), .. })) => s.clone(),
                Some(Arg::Str(bytes)) => String::from_utf8_lossy(bytes).into_owned(),
                _ => return Err(err(item, "expected a section name")),
            };
            section_of(&section)
                .map(Some)
                .ok_or_else(|| err(item, format!("section `{section}` is not supported")))
        }
        _ => Ok(None),
    }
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

pub(crate) fn align_up(value: u64, to: u64) -> u64 {
    value.div_ceil(to) * to
}

fn section_size(item: &Item, size: u64) -> Result<u64, Diagnostic> {
    if size > MAX_SECTION_SIZE {
        return Err(err(
            item,
            format!("section grows past {MAX_SECTION_SIZE:#x} bytes"),
        ));
    }
    Ok(size)
}

pub(crate) fn layout(items: &[Item]) -> Result<Layout, Diagnostic> {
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
        if sections.apply(item)? {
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
                })),
                Some(Arg::Expr(value)),
                None,
            ) = (args.first(), args.get(1), args.get(2))
            else {
                return Err(err(item, format!("`{name}` takes a symbol and a value")));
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
                    return Err(err(item, format!("`{name}` is defined twice")));
                }
                placed.push((name.clone(), section, offset));
                if section == Section::Text {
                    block_starts.insert(pc);
                }
            }
            ItemKind::Instr(Instruction { mnemonic, .. }) => {
                if section != Section::Text {
                    return Err(err(item, "instructions belong in .text"));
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
                if let Some((symbol, size, align)) = common(item, name, args)? {
                    bss_align = bss_align.max(align);
                    bss_len = section_size(item, align_up(bss_len, align) + size)?;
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
                        if let Some(to) = alignment(&DIALECT, item, name, args)? {
                            bss_align = bss_align.max(to);
                        }
                        bss_len = section_size(
                            item,
                            bss_directive(&DIALECT, item, name, args, bss_len)?,
                        )?;
                    } else {
                        text_directive(&DIALECT, item, name)?;
                    }
                    continue;
                }
                scratch.clear();
                scratch.resize(offset as usize, 0);
                data_directive(&DIALECT, item, name, args, &mut scratch, &zero)?;
                sizes.insert(key, section_size(item, scratch.len() as u64)?);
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
            return Err(failure.expect("an alias failed"));
        }
    }
    Ok(Layout {
        symbols,
        block_starts,
        rodata_base: (base + rodata_offset) as Addr,
        tls_base: (base + tls_offset) as Addr,
        image_len: image_len as usize,
        bss_size: (tls_offset - image_len) as u32 + TLS_SIZE,
    })
}

pub(crate) fn common(
    item: &Item,
    name: &str,
    args: &[Arg],
) -> Result<Option<(String, u64, u64)>, Diagnostic> {
    if name != ".comm" && name != ".lcomm" {
        return Ok(None);
    }
    let (
        Some(Arg::Expr(Expr {
            sym: Some(symbol), ..
        })),
        Some(Arg::Expr(size)),
    ) = (args.first(), args.get(1))
    else {
        return Err(err(item, format!("`{name}` takes a symbol and a size")));
    };
    let align = match args.get(2) {
        Some(Arg::Expr(a)) if a.offset > 0 => a.offset as u64,
        _ => 1,
    };
    Ok(Some((symbol.clone(), size.offset.max(0) as u64, align)))
}

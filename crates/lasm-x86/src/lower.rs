use std::collections::{HashMap, HashSet};

use lasm_ir::{
    Addr, Arch, BinOp, Block, Cond, DATA_BASE, Diagnostic, Op, Program, Reg, SimdOp, Slot,
    SlotKind, Source, TEXT_BASE, Terminator, Value, WideOp, source_text,
};

use crate::flags::{self, Flags, Kind, Test};
use crate::parser::{Arg, Expr, Item, ItemKind, Mem, Operand, RegRef};
use crate::sse;

#[derive(Clone, Copy, PartialEq, Eq, Debug)]
enum Section {
    Text,
    Data,
    Rodata,
    Bss,
    Drop,
}

const RAX: u8 = 0;
const RCX: u8 = 2;
const RSI: u8 = 12;
pub const RDI: u8 = 14;
const RDX: u8 = 4;
pub const RSP: u8 = 8;
const RBP: u8 = 10;
pub const MXCSR: u8 = 102;
pub const CONTROL: u8 = 103;
const YMM_UPPER: u8 = 104;
pub const SAVED_FLAGS: u8 = 168;
const DIRECTION: u8 = 169;
const FIRST_TEMP: u8 = 170;
const LAST_TEMP: u8 = 255;
const TLS_SIZE: u32 = 64;
const MAX_SECTION_SIZE: u64 = 0x1000_0000;

pub fn lower(items: Vec<Item>, src: &str, check_addresses: bool) -> Result<Program, Diagnostic> {
    let items = drop_ignored_sections(items)?;
    let user = items.len();
    let items = link_prelude(items);
    let items = resolve_local_labels(items)?;
    let layout = layout(&items)?;
    let (user_lines, prelude_lines): (Vec<&str>, Vec<&str>) =
        (src.lines().collect(), PRELUDE.lines().collect());
    let text = |index: usize, line: u32| -> String {
        if line == 0 {
            return "prelude: end of .text".to_string();
        }
        let (lines, prefix) = if index < user {
            (&user_lines, "")
        } else {
            (&prelude_lines, "prelude: ")
        };
        let line = lines.get(line as usize - 1).copied().unwrap_or("");
        format!("{prefix}{}", source_text(line))
    };
    let mut program = emit(&items, &layout, &text, check_addresses)?;
    for source in &mut program.sources {
        if source.text.starts_with("prelude: ") {
            source.line = 0;
        }
    }
    Ok(program)
}

const GPRS: [&str; 16] = [
    "rax", "rcx", "rdx", "rbx", "rsp", "rbp", "rsi", "rdi", "r8", "r9", "r10", "r11", "r12", "r13",
    "r14", "r15",
];

fn slots() -> Vec<Slot> {
    (0..=255u8)
        .map(|n| {
            let (name, kind) = match n {
                0..32 => {
                    let half = if n % 2 == 0 { "lo" } else { "hi" };
                    (
                        format!("{}_{half}", GPRS[n as usize / 2]),
                        SlotKind::Register,
                    )
                }
                32..96 => (format!("xmm{}_{}", (n - 32) / 4, n % 4), SlotKind::Register),
                96..102 => (format!("flag{}", n - 96), SlotKind::Register),
                MXCSR => ("mxcsr".to_string(), SlotKind::Register),
                103 => ("control".to_string(), SlotKind::Register),
                YMM_UPPER..SAVED_FLAGS => (
                    format!("ymm{}_{}", (n - YMM_UPPER) / 4, 4 + n % 4),
                    SlotKind::Register,
                ),
                SAVED_FLAGS => ("flags".to_string(), SlotKind::Register),
                DIRECTION => ("df".to_string(), SlotKind::Register),
                _ => (format!("t{n}"), SlotKind::Temp),
            };
            Slot { name, kind }
        })
        .collect()
}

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
struct Sections {
    current: Section,
    previous: Section,
    stack: Vec<(Section, Section)>,
}

impl Sections {
    fn new() -> Self {
        Sections {
            current: Section::Text,
            previous: Section::Text,
            stack: Vec::new(),
        }
    }

    /// Applies a section directive and reports whether `item` was one.
    fn apply(&mut self, item: &Item) -> Result<bool, Diagnostic> {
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

const PRELUDE: &str = include_str!("prelude.s");

// Appends the prelude functions the program reaches but doesn't define.
fn link_prelude(mut items: Vec<Item>) -> Vec<Item> {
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
                kind: ItemKind::Instr {
                    mnemonic: END_OF_TEXT.into(),
                    size: None,
                    src_size: None,
                    operands: Vec::new(),
                },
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

// A label named other than as a jump or call target may be reached through a register.
fn taken(items: &[Item], symbols: &HashMap<String, Addr>) -> Vec<Addr> {
    let mut taken: Vec<Addr> = items
        .iter()
        .flat_map(|item| referenced_symbols(item, false))
        .filter_map(|name| symbols.get(name).copied())
        .filter(|&at| at >= TEXT_BASE)
        .collect();
    taken.sort_unstable();
    taken.dedup();
    taken
}

fn referenced_symbols(item: &Item, targets: bool) -> Vec<&String> {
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
        ItemKind::Instr { operands, .. } => operands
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

// The parser reads a name starting with `.` as a directive, so no source can write this.
const END_OF_TEXT: &str = ".end_of_text";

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

fn err(item: &Item, message: impl Into<String>) -> Diagnostic {
    Diagnostic::new(item.line, item.col, message)
}

fn drop_ignored_sections(items: Vec<Item>) -> Result<Vec<Item>, Diagnostic> {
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

// Numeric labels repeat, so each gets a unique name; `#` can't appear in a real symbol.
fn resolve_local_labels(mut items: Vec<Item>) -> Result<Vec<Item>, Diagnostic> {
    let is_numeric = |name: &str| !name.is_empty() && name.chars().all(|c| c.is_ascii_digit());
    let mut definitions: HashMap<String, Vec<usize>> = HashMap::new();
    for (index, item) in items.iter().enumerate() {
        if let ItemKind::Label(name) = &item.kind
            && is_numeric(name)
        {
            definitions.entry(name.clone()).or_default().push(index);
        }
    }
    if definitions.is_empty() {
        return Ok(items);
    }
    let unique = |name: &str, position: usize| format!("{name}#{position}");
    for (index, item) in items.iter_mut().enumerate() {
        let mut names: Vec<&mut String> = Vec::new();
        match &mut item.kind {
            ItemKind::Label(name) if is_numeric(name) => {
                *name = unique(name, index);
                continue;
            }
            ItemKind::Label(_) => continue,
            ItemKind::Directive { args, .. } => {
                for arg in args {
                    if let Arg::Expr(e) = arg {
                        names.extend(e.sym.as_mut());
                        names.extend(e.minus.as_mut());
                    }
                }
            }
            ItemKind::Instr { operands, .. } => {
                for operand in operands {
                    names.extend(operand_symbols(operand));
                }
            }
        }
        for name in names {
            let (label, direction) = name.split_at(name.len().saturating_sub(1));
            if !is_numeric(label) || !matches!(direction, "b" | "f") {
                continue;
            }
            let found = definitions.get(label).and_then(|defs| match direction {
                "b" => defs.iter().rev().find(|&&d| d < index),
                _ => defs.iter().find(|&&d| d > index),
            });
            let Some(&definition) = found else {
                let side = if direction == "b" { "before" } else { "after" };
                return Err(Diagnostic::new(
                    item.line,
                    item.col,
                    format!("no `{label}:` label {side} `{name}`"),
                ));
            };
            *name = unique(label, definition);
        }
    }
    Ok(items)
}

fn operand_symbols(operand: &mut Operand) -> Vec<&mut String> {
    let expr = match operand {
        Operand::Imm(e) | Operand::Target(e) => e,
        Operand::Mem(m) => &mut m.disp,
        Operand::Indirect(inner) => return operand_symbols(inner),
        Operand::Reg(_) => return Vec::new(),
    };
    expr.sym.iter_mut().chain(expr.minus.iter_mut()).collect()
}

pub fn is_vector(operand: &Operand) -> bool {
    matches!(operand, Operand::Reg(r) if r.size >= 16)
}

/// The slot holding word `i` of an xmm or ymm register; words 4 to 7 are the ymm upper half.
pub fn vector_slot(r: RegRef, i: u8) -> u8 {
    if i < 4 {
        r.slot + i
    } else {
        YMM_UPPER + r.slot - 32 + i - 4
    }
}

fn ends_block(mnemonic: &str) -> bool {
    mnemonic == END_OF_TEXT
        || mnemonic == "call"
        || mnemonic == "ret"
        || mnemonic.starts_with('j')
        || string_op(mnemonic).is_some_and(|s| s.repeat != Repeat::Once)
}

#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub enum Repeat {
    Once,
    Count,
    WhileEqual,
    WhileNotEqual,
}

#[derive(Clone, Copy, Debug)]
pub struct StringOp<'a> {
    pub repeat: Repeat,
    pub name: &'a str,
    pub size: u8,
}

/// Splits `rep movsq`, `repne scasb`, `lodsl` and the like into prefix, operation and size.
pub fn string_op(mnemonic: &str) -> Option<StringOp<'_>> {
    let (repeat, rest) = match mnemonic.split_once(' ') {
        Some(("rep", rest)) => (Repeat::Count, rest),
        Some(("repe" | "repz", rest)) => (Repeat::WhileEqual, rest),
        Some(("repne" | "repnz", rest)) => (Repeat::WhileNotEqual, rest),
        Some(_) => return None,
        None => (Repeat::Once, mnemonic),
    };
    let name = ["movs", "stos", "lods", "cmps", "scas"]
        .into_iter()
        .find(|name| rest.starts_with(name))?;
    let size = match &rest[name.len()..] {
        "b" => 1,
        "w" => 2,
        "l" | "d" => 4,
        "q" => 8,
        _ => return None,
    };
    let repeat = match (repeat, name) {
        (Repeat::Count, "cmps" | "scas") => Repeat::WhileEqual,
        (Repeat::WhileEqual | Repeat::WhileNotEqual, "movs" | "stos" | "lods") => Repeat::Count,
        _ => repeat,
    };
    Some(StringOp { repeat, name, size })
}

struct Layout {
    symbols: HashMap<String, Addr>,
    block_starts: HashSet<Addr>,
    rodata_base: Addr,
    tls_base: Addr,
    image_len: usize,
    bss_size: u32,
}

fn align_up(value: u64, to: u64) -> u64 {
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

fn layout(items: &[Item]) -> Result<Layout, Diagnostic> {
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
            ItemKind::Instr { mnemonic, .. } => {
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
                        if let Some(to) = alignment(item, name, args)? {
                            bss_align = bss_align.max(to);
                        }
                        bss_len = section_size(item, bss_directive(item, name, args, bss_len)?)?;
                    } else {
                        text_directive(item, name)?;
                    }
                    continue;
                }
                scratch.clear();
                scratch.resize(offset as usize, 0);
                data_directive(item, name, args, &mut scratch, &zero)?;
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

fn common(item: &Item, name: &str, args: &[Arg]) -> Result<Option<(String, u64, u64)>, Diagnostic> {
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

const IGNORED: &[&str] = &[
    ".globl",
    ".global",
    ".local",
    ".weak",
    ".hidden",
    ".protected",
    ".type",
    ".size",
    ".file",
    ".ident",
    ".loc",
    ".addrsig",
    ".addrsig_sym",
    ".set",
    ".equ",
    ".equiv",
];

fn ignored(name: &str) -> bool {
    IGNORED.contains(&name) || name.starts_with(".cfi_")
}

fn text_directive(item: &Item, name: &str) -> Result<(), Diagnostic> {
    if ignored(name) || matches!(name, ".align" | ".balign" | ".p2align") {
        return Ok(());
    }
    Err(err(item, format!("`{name}` is not supported in .text")))
}

fn count(item: &Item, args: &[Arg], index: usize) -> Result<u64, Diagnostic> {
    match args.get(index) {
        Some(Arg::Expr(Expr {
            sym: None,
            minus: None,
            offset,
        })) if *offset >= 0 => Ok(*offset as u64),
        _ => Err(err(item, "expected a non-negative number")),
    }
}

fn alignment(item: &Item, name: &str, args: &[Arg]) -> Result<Option<u64>, Diagnostic> {
    let to = match name {
        ".align" | ".balign" => count(item, args, 0)?,
        ".p2align" => 1 << count(item, args, 0)?.min(16),
        _ => return Ok(None),
    };
    Ok(Some(to.max(1)))
}

fn bss_directive(item: &Item, name: &str, args: &[Arg], size: u64) -> Result<u64, Diagnostic> {
    if ignored(name) {
        return Ok(size);
    }
    if let Some(to) = alignment(item, name, args)? {
        return Ok(align_up(size, to));
    }
    match name {
        ".zero" | ".skip" | ".space" => Ok(size + count(item, args, 0)?),
        _ => Err(err(item, format!("`{name}` is not supported in .bss"))),
    }
}

type Resolver<'a> = dyn Fn(&Expr) -> Result<i64, String> + 'a;

fn data_directive(
    item: &Item,
    name: &str,
    args: &[Arg],
    out: &mut Vec<u8>,
    resolve: &Resolver,
) -> Result<(), Diagnostic> {
    if ignored(name) {
        return Ok(());
    }
    if let Some(to) = alignment(item, name, args)? {
        out.resize(align_up(out.len() as u64, to) as usize, 0);
        return Ok(());
    }
    let width = match name {
        ".byte" => 1,
        ".value" | ".short" | ".word" | ".hword" | ".2byte" => 2,
        ".long" | ".int" | ".4byte" => 4,
        ".quad" | ".8byte" => 8,
        ".ascii" | ".asciz" | ".string" => {
            for arg in args {
                let Arg::Str(bytes) = arg else {
                    return Err(err(item, format!("`{name}` takes strings")));
                };
                out.extend_from_slice(bytes);
                if name != ".ascii" {
                    out.push(0);
                }
            }
            return Ok(());
        }
        ".double" | ".float" | ".single" => {
            for arg in args {
                let value = match arg {
                    Arg::Float(v) => *v,
                    Arg::Expr(e) if e.sym.is_none() && e.minus.is_none() => e.offset as f64,
                    _ => return Err(err(item, format!("`{name}` takes numbers"))),
                };
                if name == ".double" {
                    out.extend_from_slice(&value.to_le_bytes());
                } else {
                    out.extend_from_slice(&(value as f32).to_le_bytes());
                }
            }
            return Ok(());
        }
        ".zero" | ".skip" | ".space" => {
            let fill = match args.get(1) {
                Some(Arg::Expr(e)) => e.offset as u8,
                _ => 0,
            };
            let n = count(item, args, 0)? as usize;
            out.resize(out.len() + n, fill);
            return Ok(());
        }
        _ => return Err(err(item, format!("unknown directive `{name}`"))),
    };
    for arg in args {
        let Arg::Expr(expr) = arg else {
            return Err(err(item, format!("`{name}` takes numbers or symbols")));
        };
        let value = resolve(expr).map_err(|m| err(item, m))?;
        if width < 8 {
            let bits = width * 8;
            let (min, max) = (-(1i64 << (bits - 1)), (1i64 << bits) - 1);
            if value < min || value > max {
                return Err(err(
                    item,
                    format!("{value} does not fit in {bits} bits for `{name}`"),
                ));
            }
        }
        out.extend_from_slice(&value.to_le_bytes()[..width]);
    }
    Ok(())
}

fn emit(
    items: &[Item],
    layout: &Layout,
    text: &dyn Fn(usize, u32) -> String,
    check_addresses: bool,
) -> Result<Program, Diagnostic> {
    let mut sources = Vec::new();
    let mut labels = Vec::new();
    let mut sections = Sections::new();
    let mut pc = TEXT_BASE;
    let mut data = Vec::new();
    let mut rodata = Vec::new();
    let mut builder = BlockBuilder::default();
    let mut proven = HashSet::new();
    let symbols = &layout.symbols;
    let plan = flags::analyze(items)?;
    let uses = |name: &dyn Fn(&str) -> bool| {
        (items.iter())
            .any(|item| matches!(&item.kind, ItemKind::Instr { mnemonic, .. } if name(mnemonic)))
    };
    let mxcsr = uses(&|m| m.ends_with("mxcsr"));
    let direction = uses(&|m| m == "std");
    let mut next_pc = TEXT_BASE;
    let pcs: Vec<Addr> = items
        .iter()
        .map(|item| {
            let pc = next_pc;
            if matches!(item.kind, ItemKind::Instr { .. }) {
                next_pc += 4;
            }
            pc
        })
        .collect();

    for (index, item) in items.iter().enumerate() {
        if sections.apply(item)? {
            continue;
        }
        let section = sections.current;
        match &item.kind {
            ItemKind::Label(name) => {
                if section == Section::Text {
                    labels.push((
                        pc,
                        name.split_once('#')
                            .map_or(name.as_str(), |(n, _)| n)
                            .to_string(),
                    ));
                }
            }
            ItemKind::Directive { name, args } => {
                if common(item, name, args)?.is_some() {
                    continue;
                }
                let out = match section {
                    Section::Data => &mut data,
                    Section::Rodata => &mut rodata,
                    _ => continue,
                };
                let here = match section {
                    Section::Data => DATA_BASE as i64 + out.len() as i64,
                    _ => layout.rodata_base as i64 + out.len() as i64,
                };
                let resolve = |e: &Expr| resolve(symbols, e, here);
                data_directive(item, name, args, out, &resolve)?;
            }
            ItemKind::Instr {
                mnemonic,
                size,
                src_size,
                operands,
            } => {
                if layout.block_starts.contains(&pc) {
                    builder.split(pc);
                    proven.clear();
                }
                let mut lowerer = Lowerer {
                    item,
                    pc,
                    symbols,
                    tls_base: layout.tls_base,
                    ops: Vec::new(),
                    next_temp: FIRST_TEMP,
                    items,
                    reads: plan.readers.get(&index).copied(),
                    saved: plan.saved.contains(&index),
                    save: plan.saves.contains(&index),
                    stored: false,
                    snapshot: plan.snapshot.contains(&index) || plan.saves.contains(&index),
                    mxcsr,
                    previous: plan.previous.get(&index).copied().flatten(),
                    extra: None,
                    trap: None,
                    check_addresses,
                    direction,
                    proven: std::mem::take(&mut proven),
                    pcs: &pcs,
                    retest: 0,
                };
                let instr = Instr {
                    mnemonic,
                    size: *size,
                    src_size: *src_size,
                    operands,
                };
                let term = lowerer.instr(&instr)?;
                proven = std::mem::take(&mut lowerer.proven);
                for w in lowerer.ops.iter().flat_map(Op::writes) {
                    proven.retain(|&slot| w.0 & !1 != slot);
                }
                if term.is_some() {
                    proven.clear();
                }
                if lowerer.save && !lowerer.stored {
                    lowerer.ops.push(Op::Mov {
                        dst: Reg(SAVED_FLAGS),
                        src: Value::Imm(0),
                    });
                }
                let adjacent = plan.readers.get(&index).is_some_and(|&(producer, _)| {
                    pcs[producer] + 4 == pc && !layout.block_starts.contains(&pc)
                });
                let split = if adjacent { lowerer.retest } else { 0 };
                let mut rest = lowerer.ops.split_off(split);
                let mut ops = lowerer.ops;
                ops.push(Op::Source(sources.len() as u32));
                ops.append(&mut rest);
                sources.push(Source {
                    addr: pc,
                    line: item.line,
                    text: text(index, item.line),
                    note: crate::describe::describe(mnemonic, operands),
                });
                builder.push(pc, ops, term);
                builder.blocks.extend(lowerer.extra);
                builder.blocks.extend(lowerer.trap);
                pc += 4;
            }
        }
    }
    builder.finish(pc);

    let mut image = data;
    image.resize(image.len().next_multiple_of(16), 0);
    image.extend(rodata);
    debug_assert_eq!(image.len(), layout.image_len);
    // Linux starts `_start` 8 bytes below where `main` expects rsp, at a zero argc.
    let entry = match (symbols.get("_start"), symbols.get("main")) {
        (Some(&start), _) => {
            let stub = pc + 2;
            builder.blocks.push(Block {
                addr: stub,
                ops: vec![Op::Bin {
                    op: BinOp::Sub,
                    dst: Reg(RSP),
                    a: Value::Reg(Reg(RSP)),
                    b: Value::Imm(8),
                }],
                term: Terminator::Jump(start),
            });
            stub
        }
        (None, Some(&main)) => main,
        (None, None) => TEXT_BASE,
    };
    Ok(Program {
        arch: Arch::X86_64,
        entry,
        rodata: layout.rodata_base..(DATA_BASE + layout.image_len as Addr),
        data: image,
        bss_size: layout.bss_size,
        blocks: builder.blocks,
        slots: slots(),
        sources,
        labels,
        taken: taken(items, symbols),
        exit: Reg(0),
    })
}

fn resolve(symbols: &HashMap<String, Addr>, expr: &Expr, here: i64) -> Result<i64, String> {
    let lookup = |name: &String| -> Result<i64, String> {
        if name == "." {
            return Ok(here);
        }
        symbols
            .get(name)
            .map(|&a| a as i64)
            .ok_or_else(|| format!("undefined symbol `{name}` (lasm links no libc)"))
    };
    let mut value = expr.offset;
    if let Some(sym) = &expr.sym {
        value = value.wrapping_add(lookup(sym)?);
    }
    if let Some(minus) = &expr.minus {
        value = value.wrapping_sub(lookup(minus)?);
    }
    Ok(value)
}

pub struct Instr<'a> {
    pub mnemonic: &'a str,
    pub size: Option<u8>,
    pub src_size: Option<u8>,
    pub operands: &'a [Operand],
}

pub struct Lowerer<'a> {
    pub(crate) item: &'a Item,
    pc: Addr,
    symbols: &'a HashMap<String, Addr>,
    pub tls_base: Addr,
    pub ops: Vec<Op>,
    next_temp: u8,
    items: &'a [Item],
    reads: Option<(usize, bool)>,
    /// Whether this reader reads the saved flags, not a known producer's.
    saved: bool,
    /// Whether this producer saves its flags for readers that can't know it.
    pub save: bool,
    pub stored: bool,
    pub snapshot: bool,
    /// Whether the program touches MXCSR, so float ops take the control word and record the
    /// exceptions they raise.
    pub mxcsr: bool,
    previous: Option<usize>,
    extra: Option<Block>,
    // The block at address + 1 a checked memory operand exits to when its address is past 4 GiB.
    trap: Option<Block>,
    pub check_addresses: bool,
    // Whether the program sets the direction flag, so string instructions must read it.
    direction: bool,
    // Base registers this block has already shown to fit in 32 signed bits.
    proven: HashSet<u8>,
    pcs: &'a [Addr],
    retest: usize,
}

fn gpr(slot: u8, size: u8) -> RegRef {
    RegRef {
        slot,
        size,
        high8: false,
    }
}

fn reg(slot: u8) -> Value {
    Value::Reg(Reg(slot))
}

fn split(value: u64) -> [Value; 2] {
    [Value::Imm(value as u32), Value::Imm((value >> 32) as u32)]
}

fn mask(size: u8) -> u32 {
    match size {
        1 => 0xFF,
        2 => 0xFFFF,
        _ => u32::MAX,
    }
}

impl Lowerer<'_> {
    pub fn error(&self, message: impl Into<String>) -> Diagnostic {
        err(self.item, message)
    }

    pub fn error_at(&self, operand: usize, message: impl Into<String>) -> Diagnostic {
        let col = self
            .item
            .operand_cols
            .get(operand)
            .copied()
            .unwrap_or(self.item.col);
        Diagnostic::new(self.item.line, col, message)
    }

    pub fn temp(&mut self) -> Reg {
        let t = Reg(self.next_temp);
        assert!(self.next_temp < LAST_TEMP, "x86 lowering ran out of temps");
        self.next_temp += 1;
        t
    }

    pub fn push(&mut self, op: Op) {
        self.ops.push(op);
    }

    pub fn bin(&mut self, op: BinOp, a: Value, b: Value) -> Value {
        let dst = self.temp();
        self.push(Op::Bin { op, dst, a, b });
        Value::Reg(dst)
    }

    fn mov(&mut self, dst: u8, src: Value) {
        self.push(Op::Mov { dst: Reg(dst), src });
    }

    pub fn value(&self, expr: &Expr) -> Result<i64, Diagnostic> {
        resolve(self.symbols, expr, self.pc as i64).map_err(|m| self.error(m))
    }

    pub fn expect_operands(
        &self,
        operands: &[Operand],
        counts: &[usize],
    ) -> Result<(), Diagnostic> {
        if counts.contains(&operands.len()) {
            return Ok(());
        }
        let wanted: Vec<String> = counts.iter().map(|c| c.to_string()).collect();
        Err(self.error(format!(
            "expected {} operands, found {}",
            wanted.join(" or "),
            operands.len()
        )))
    }

    /// The operand size: the suffix or `PTR` size, else the first general register's size.
    pub fn size(&self, instr: &Instr) -> Result<u8, Diagnostic> {
        if let Some(size) = instr.size {
            return Ok(size);
        }
        for operand in instr.operands {
            match operand {
                Operand::Reg(r) if r.size <= 8 => return Ok(r.size),
                Operand::Mem(Mem { size: Some(s), .. }) => return Ok(*s),
                _ => {}
            }
        }
        Err(self.error("operand size is ambiguous; add a size suffix or `PTR`"))
    }

    /// Low 32 bits of the effective address, as a base register and offset for a load or store.
    pub fn address(&mut self, mem: &Mem) -> Result<(Reg, i32), Diagnostic> {
        if mem.index.is_some_and(|i| i.size >= 16) {
            return Err(self.error("a vector index works only in a gather"));
        }
        let mut disp = self.value(&mem.disp)?;
        if mem.rip && mem.disp.sym.is_none() {
            disp = disp.wrapping_add(self.pc as i64 + 4);
        }
        if mem.fs {
            disp = disp.wrapping_add(self.tls_base as i64);
        }
        let offset = disp as u32 as i32;
        if self.check_addresses && (mem.base.is_some() || mem.index.is_some()) {
            self.check_address(mem, offset);
        }
        let base = match (mem.base, mem.index) {
            (Some(base), None) => return Ok((Reg(base.slot), offset)),
            (base, Some(index)) => {
                let shift = mem.scale.trailing_zeros();
                let scaled = if shift == 0 {
                    reg(index.slot)
                } else {
                    self.bin(BinOp::Sll, reg(index.slot), Value::Imm(shift))
                };
                match base {
                    Some(base) => self.bin(BinOp::Add, scaled, reg(base.slot)),
                    None => scaled,
                }
            }
            (None, None) => {
                let t = self.temp();
                self.mov(t.0, Value::Imm(offset as u32));
                return Ok((t, 0));
            }
        };
        let Value::Reg(base) = base else {
            unreachable!("address math lands in a temp")
        };
        Ok((base, offset))
    }

    fn check_address(&mut self, mem: &Mem, offset: i32) {
        if let (Some(base), None, true) = (mem.base, mem.index, offset >= -(1 << 30))
            && !self.proven.insert(base.slot)
        {
            return;
        }
        let index = mem.index.map(|i| [reg(i.slot), reg(i.slot + 1)]);
        let shift = mem.scale.trailing_zeros();
        self.check_sum(mem.base.map(|b| b.slot), index, shift, offset, None);
    }

    // Memory is a buffer of at most 1 GiB, so with an offset in [-2^30, 2^31) the access is past
    // 4 GiB only if base + index * scale doesn't fit in 32 signed bits; `at` catches the rest.
    /// Exits to a trap block when base + (index << shift) + offset, in 64 bits, is past 4 GiB and
    /// `active`, if given, is nonzero.
    pub fn check_sum(
        &mut self,
        base: Option<u8>,
        index: Option<[Value; 2]>,
        shift: u32,
        offset: i32,
        active: Option<Value>,
    ) {
        let near = offset >= -(1 << 30);
        let words = |slot: u8| [reg(slot), reg(slot + 1)];
        let mut sum = match (base, near) {
            (Some(base), true) => words(base),
            (base, _) => {
                let disp = [Value::Imm(offset as u32), Value::Imm((offset >> 31) as u32)];
                match base {
                    Some(base) => {
                        let added = self.add(&disp, &words(base));
                        [added[0], added[1]]
                    }
                    None => disp,
                }
            }
        };
        if let Some([lo, hi]) = index {
            let scaled = if shift == 0 {
                [lo, hi]
            } else {
                let up = self.bin(BinOp::Sll, hi, Value::Imm(shift));
                let carried = self.bin(BinOp::Srl, lo, Value::Imm(32 - shift));
                let hi = self.bin(BinOp::Or, up, carried);
                [self.bin(BinOp::Sll, lo, Value::Imm(shift)), hi]
            };
            let added = self.add(&sum, &scaled);
            sum = [added[0], added[1]];
        }
        let expected = if near {
            self.bin(BinOp::Sra, sum[0], Value::Imm(31))
        } else {
            Value::Imm(0)
        };
        let (a, b) = match active {
            Some(active) => {
                let wrong = self.bin(BinOp::Xor, sum[1], expected);
                (self.bin(BinOp::And, wrong, active), Value::Imm(0))
            }
            None => (sum[1], expected),
        };
        let trap = self.pc + 1;
        self.push(Op::Exit {
            cond: Cond::Ne,
            a,
            b,
            target: trap,
        });
        let message = format!("memory address past 4 GiB at {:#010x}", self.pc);
        self.trap.get_or_insert_with(|| Block {
            addr: trap,
            ops: vec![Op::Trap(message)],
            term: Terminator::EndOfText,
        });
    }

    /// Reads an operand as 32-bit words, low first: one word up to 4 bytes, two for 8, four for 16.
    /// Values narrower than 4 bytes come back zero-extended.
    pub fn read(&mut self, operand: &Operand, size: u8) -> Result<Vec<Value>, Diagnostic> {
        match operand {
            Operand::Reg(r) => Ok(self.read_reg(*r, size)),
            Operand::Imm(expr) => {
                let value = self.value(expr)? as u64;
                Ok(match size {
                    8 => split(value).to_vec(),
                    _ => vec![Value::Imm(value as u32 & mask(size))],
                })
            }
            Operand::Mem(mem) => {
                let (base, offset) = self.address(mem)?;
                if size < 4 {
                    let dst = self.temp();
                    self.push(Op::Load {
                        dst,
                        base,
                        offset,
                        size,
                        signed: false,
                    });
                    return Ok(vec![Value::Reg(dst)]);
                }
                Ok((0..size as i32 / 4)
                    .map(|word| {
                        let dst = self.temp();
                        self.push(Op::Load {
                            dst,
                            base,
                            offset: offset.wrapping_add(4 * word),
                            size: 4,
                            signed: false,
                        });
                        Value::Reg(dst)
                    })
                    .collect())
            }
            Operand::Indirect(_) | Operand::Target(_) => {
                Err(self.error("a jump target can't be used as a value"))
            }
        }
    }

    fn read_reg(&mut self, r: RegRef, size: u8) -> Vec<Value> {
        let size = size.min(r.size);
        let low = reg(r.slot);
        match size {
            16 | 32 => (0..size / 4).map(|i| reg(vector_slot(r, i))).collect(),
            8 => vec![low, reg(r.slot + 1)],
            4 => vec![low],
            _ if r.high8 => {
                let shifted = self.bin(BinOp::Srl, low, Value::Imm(8));
                vec![self.bin(BinOp::And, shifted, Value::Imm(0xFF))]
            }
            _ => vec![self.bin(BinOp::And, low, Value::Imm(mask(size)))],
        }
    }

    /// Writes words to an operand. A 4-byte register write clears the high half;
    /// 1- and 2-byte writes keep the rest of the register.
    pub fn write(
        &mut self,
        operand: &Operand,
        size: u8,
        words: &[Value],
    ) -> Result<(), Diagnostic> {
        match operand {
            Operand::Reg(r) => {
                self.write_reg(*r, size, words);
                Ok(())
            }
            Operand::Mem(mem) => {
                let (base, offset) = self.address(mem)?;
                if size < 4 {
                    self.push(Op::Store {
                        src: words[0],
                        base,
                        offset,
                        size,
                    });
                    return Ok(());
                }
                for (i, &word) in words.iter().enumerate().take(size as usize / 4) {
                    self.push(Op::Store {
                        src: word,
                        base,
                        offset: offset.wrapping_add(4 * i as i32),
                        size: 4,
                    });
                }
                Ok(())
            }
            _ => Err(self.error("the destination must be a register or memory")),
        }
    }

    fn write_reg(&mut self, r: RegRef, size: u8, words: &[Value]) {
        let slot = r.slot;
        if r.size >= 16 {
            let given = (size as usize / 4).max(1);
            for i in 0..size.clamp(16, r.size) / 4 {
                let word = match words.get(i as usize) {
                    Some(&word) if (i as usize) < given => word,
                    _ => Value::Imm(0),
                };
                self.mov(vector_slot(r, i), word);
            }
            return;
        }
        match size {
            8 => {
                self.mov(slot, words[0]);
                self.mov(slot + 1, words[1]);
            }
            4 => {
                self.mov(slot, words[0]);
                self.mov(slot + 1, Value::Imm(0));
            }
            _ => {
                let (keep, shift) = match (size, r.high8) {
                    (1, true) => (0xFFFF_00FF, 8),
                    (1, false) => (0xFFFF_FF00, 0),
                    _ => (0xFFFF_0000, 0),
                };
                let mut value = self.bin(BinOp::And, words[0], Value::Imm(mask(size)));
                if shift > 0 {
                    value = self.bin(BinOp::Sll, value, Value::Imm(shift));
                }
                let kept = self.bin(BinOp::And, reg(slot), Value::Imm(keep));
                self.push(Op::Bin {
                    op: BinOp::Or,
                    dst: Reg(slot),
                    a: kept,
                    b: value,
                });
            }
        }
    }

    /// Copies register words into temps, for instructions that write before they finish reading.
    pub fn stash(&mut self, words: Vec<Value>) -> Vec<Value> {
        words
            .into_iter()
            .map(|w| match w {
                Value::Reg(r) if r.0 < FIRST_TEMP => {
                    let t = self.temp();
                    self.mov(t.0, w);
                    Value::Reg(t)
                }
                _ => w,
            })
            .collect()
    }

    pub fn add(&mut self, a: &[Value], b: &[Value]) -> Vec<Value> {
        let lo = self.bin(BinOp::Add, a[0], b[0]);
        if a.len() == 1 {
            return vec![lo];
        }
        let carry = self.temp();
        self.push(Op::Set {
            dst: carry,
            cond: lasm_ir::Cond::Ltu,
            a: lo,
            b: a[0],
        });
        let hi = self.bin(BinOp::Add, a[1], b[1]);
        let hi = self.bin(BinOp::Add, hi, Value::Reg(carry));
        vec![lo, hi]
    }

    pub fn sub(&mut self, a: &[Value], b: &[Value]) -> Vec<Value> {
        let lo = self.bin(BinOp::Sub, a[0], b[0]);
        if a.len() == 1 {
            return vec![lo];
        }
        let borrow = self.temp();
        self.push(Op::Set {
            dst: borrow,
            cond: lasm_ir::Cond::Ltu,
            a: a[0],
            b: b[0],
        });
        let hi = self.bin(BinOp::Sub, a[1], b[1]);
        let hi = self.bin(BinOp::Sub, hi, Value::Reg(borrow));
        vec![lo, hi]
    }

    fn count_bits(&mut self, w: Value) -> Value {
        let half = self.bin(BinOp::Srl, w, Value::Imm(1));
        let half = self.bin(BinOp::And, half, Value::Imm(0x5555_5555));
        let pairs = self.bin(BinOp::Sub, w, half);
        let low = self.bin(BinOp::And, pairs, Value::Imm(0x3333_3333));
        let high = self.bin(BinOp::Srl, pairs, Value::Imm(2));
        let high = self.bin(BinOp::And, high, Value::Imm(0x3333_3333));
        let nibbles = self.bin(BinOp::Add, low, high);
        let shifted = self.bin(BinOp::Srl, nibbles, Value::Imm(4));
        let bytes = self.bin(BinOp::Add, nibbles, shifted);
        let mut x = self.bin(BinOp::And, bytes, Value::Imm(0x0F0F_0F0F));
        for shift in [8, 16] {
            let y = self.bin(BinOp::Srl, x, Value::Imm(shift));
            x = self.bin(BinOp::Add, x, y);
        }
        self.bin(BinOp::And, x, Value::Imm(0x3F))
    }

    pub fn logic(&mut self, op: BinOp, a: &[Value], b: &[Value]) -> Vec<Value> {
        a.iter().zip(b).map(|(&x, &y)| self.bin(op, x, y)).collect()
    }

    /// Sign-extends the low `from` bytes of a zero-extended word to `to` bytes.
    pub fn sign_extend(&mut self, word: Value, from: u8, to: u8) -> Vec<Value> {
        let lo = if from < 4 {
            let shift = Value::Imm(32 - 8 * from as u32);
            let up = self.bin(BinOp::Sll, word, shift);
            self.bin(BinOp::Sra, up, shift)
        } else {
            word
        };
        if to < 8 {
            return vec![lo];
        }
        let hi = self.bin(BinOp::Sra, lo, Value::Imm(31));
        vec![lo, hi]
    }

    fn adjust_rsp(&mut self, delta: i64) {
        let op = if delta < 0 { BinOp::Sub } else { BinOp::Add };
        self.push(Op::Bin {
            op,
            dst: Reg(RSP),
            a: reg(RSP),
            b: Value::Imm(delta.unsigned_abs() as u32),
        });
    }

    pub fn push_words(&mut self, words: &[Value]) {
        self.adjust_rsp(-8);
        for (i, &word) in words.iter().enumerate() {
            self.push(Op::Store {
                src: word,
                base: Reg(RSP),
                offset: 4 * i as i32,
                size: 4,
            });
        }
    }

    pub fn pop_words(&mut self) -> Vec<Value> {
        let words = (0..2)
            .map(|i| {
                let dst = self.temp();
                self.push(Op::Load {
                    dst,
                    base: Reg(RSP),
                    offset: 4 * i,
                    size: 4,
                    signed: false,
                });
                Value::Reg(dst)
            })
            .collect();
        self.adjust_rsp(8);
        words
    }

    fn target(&mut self, operand: &Operand) -> Result<Result<Addr, Reg>, Diagnostic> {
        match operand {
            Operand::Target(expr) => Ok(Ok(self.value(expr)? as Addr)),
            Operand::Indirect(inner) => {
                let word = self.read(inner, 8)?[0];
                let t = self.temp();
                self.mov(t.0, word);
                Ok(Err(t))
            }
            _ => Err(self.error_at(0, "expected a jump target")),
        }
    }

    fn instr(&mut self, instr: &Instr) -> Result<Option<Terminator>, Diagnostic> {
        let ops = instr.operands;
        let mnemonic = instr.mnemonic;
        match mnemonic {
            "nop" | "endbr64" => {}
            "std" | "cld" => {
                if self.direction {
                    self.push(Op::Mov {
                        dst: Reg(DIRECTION),
                        src: Value::Imm((mnemonic == "std") as u32),
                    });
                }
            }
            END_OF_TEXT => return Ok(Some(Terminator::EndOfText)),
            "syscall" => self.push(Op::Syscall {
                reads: [0, 1, 14, 15, 12, 13, 4, 5, 20, 21, 16, 17, 18, 19]
                    .map(Reg)
                    .to_vec(),
                writes: vec![Reg(0), Reg(1)],
            }),
            "ud2" | "hlt" => self.push(Op::Trap(format!("illegal instruction `{mnemonic}`"))),
            "mov" | "movabs" => {
                self.expect_operands(ops, &[2])?;
                let size = self.size(instr)?;
                let words = self.read(&ops[1], size)?;
                self.write(&ops[0], size, &words)?;
            }
            "movq" | "movd" => {
                self.expect_operands(ops, &[2])?;
                let size = if mnemonic == "movq" { 8 } else { 4 };
                let words = self.read(&ops[1], size)?;
                self.write(&ops[0], size, &words)?;
            }
            "movdqu" | "movdqa" | "movups" | "movaps" | "movupd" | "movapd" => {
                self.expect_operands(ops, &[2])?;
                if !ops.iter().any(is_vector) {
                    return Err(self.error(format!("`{mnemonic}` needs an xmm register")));
                }
                let words = self.read(&ops[1], 16)?;
                self.write(&ops[0], 16, &words)?;
            }
            "pxor" | "xorps" | "xorpd"
                if ops.len() == 2 && is_vector(&ops[0]) && ops[0] == ops[1] =>
            {
                self.write(&ops[0], 16, &[Value::Imm(0); 4])?;
            }
            "bts" | "btr" | "btc" => {
                self.expect_operands(ops, &[2])?;
                let size = self.size(instr)?;
                let Operand::Imm(expr) = &ops[1] else {
                    return Err(self.error_at(1, "the bit index must be an immediate"));
                };
                let bit = self.value(expr)? as u32 & (8 * size as u32 - 1);
                let mut words = self.read(&ops[0], size)?;
                let (word, mask) = ((bit / 32) as usize, 1u32 << (bit % 32));
                if self.save {
                    let old = self.bin(BinOp::Srl, words[word], Value::Imm(bit % 32));
                    let old = self.bin(BinOp::And, old, Value::Imm(1));
                    self.save_word(old, 0b11110);
                }
                words[word] = match mnemonic {
                    "bts" => self.bin(BinOp::Or, words[word], Value::Imm(mask)),
                    "btr" => self.bin(BinOp::And, words[word], Value::Imm(!mask)),
                    _ => self.bin(BinOp::Xor, words[word], Value::Imm(mask)),
                };
                self.write(&ops[0], size, &words)?;
            }
            "movzx" | "movsx" | "movsxd" => {
                self.expect_operands(ops, &[2])?;
                let to = self.size(instr)?;
                let from = match (instr.src_size, &ops[1]) {
                    (Some(s), _) => s,
                    (None, Operand::Reg(r)) => r.size,
                    (None, Operand::Mem(Mem { size: Some(s), .. })) => *s,
                    _ if mnemonic == "movsxd" => 4,
                    _ => return Err(self.error("source size is ambiguous; add a size suffix")),
                };
                let word = self.read(&ops[1], from)?[0];
                let words = if mnemonic == "movzx" {
                    vec![word, Value::Imm(0)]
                } else {
                    self.sign_extend(word, from, to)
                };
                self.write(&ops[0], to, &words)?;
            }
            "imul" if ops.len() > 1 => {
                self.expect_operands(ops, &[2, 3])?;
                let size = self.size(instr)?;
                let (x, y) = if ops.len() == 3 {
                    (&ops[1], &ops[2])
                } else {
                    (&ops[0], &ops[1])
                };
                let a = self.read(x, size)?;
                let b = self.read(y, size)?;
                let product = self.mul_low(&a, &b);
                if self.save {
                    self.save_imul(&a, &b, size);
                }
                self.write(&ops[0], size, &product)?;
            }
            "mul" | "imul" => {
                self.expect_operands(ops, &[1])?;
                let size = self.size(instr)?;
                self.widening_mul(mnemonic == "imul", &ops[0], size)?;
            }
            "div" | "idiv" => {
                self.expect_operands(ops, &[1])?;
                let size = self.size(instr)?;
                self.divide(mnemonic == "idiv", &ops[0], size)?;
            }
            "shl" | "sal" | "shr" | "sar" | "rol" | "ror" => {
                self.expect_operands(ops, &[1, 2])?;
                let size = self.size(instr)?;
                self.shift(mnemonic, ops, size)?;
            }
            "cbw" | "cwde" | "cdqe" | "cwd" | "cdq" | "cqo" => {
                let (from, to) = match mnemonic {
                    "cbw" => (1, 2),
                    "cwde" | "cwd" => (2, 4),
                    _ => (4, 8),
                };
                if mnemonic == "cqo" {
                    let sign = self.bin(BinOp::Sra, reg(RAX + 1), Value::Imm(31));
                    self.write_reg(gpr(RDX, 8), 8, &[sign, sign]);
                    return Ok(None);
                }
                let source = self.read_reg(gpr(RAX, from), from)[0];
                let wide = self.sign_extend(source, from, to.max(4));
                if matches!(mnemonic, "cbw" | "cwde" | "cdqe") {
                    self.write_reg(gpr(RAX, to), to, &wide);
                } else {
                    let size = if mnemonic == "cwd" { 2 } else { from };
                    let sign =
                        self.bin(BinOp::Sra, *wide.last().unwrap_or(&source), Value::Imm(31));
                    self.write_reg(gpr(RDX, size), size, &[sign, sign]);
                }
            }
            "lea" => {
                self.expect_operands(ops, &[2])?;
                let Operand::Mem(mem) = &ops[1] else {
                    return Err(self.error_at(1, "`lea` needs a memory operand"));
                };
                let size = self.size(instr)?;
                let words = self.effective_address(mem, size)?;
                self.write(&ops[0], size, &words)?;
            }
            "add" | "sub" | "and" | "or" | "xor" | "cmp" | "test" | "adc" | "sbb" => {
                self.expect_operands(ops, &[2])?;
                let size = self.size(instr)?;
                let a = self.read(&ops[0], size)?;
                let b = self.read(&ops[1], size)?;
                let carry = if matches!(mnemonic, "adc" | "sbb") {
                    let flags = self.flags()?;
                    let test = self.test("b", &flags)?;
                    let bit = self.set(test);
                    Some([bit, Value::Imm(0)])
                } else {
                    None
                };
                let result = match mnemonic {
                    "add" | "adc" => self.add(&a, &b),
                    "sub" | "cmp" | "sbb" => self.sub(&a, &b),
                    "and" | "test" => self.logic(BinOp::And, &a, &b),
                    "or" => self.logic(BinOp::Or, &a, &b),
                    _ => self.logic(BinOp::Xor, &a, &b),
                };
                let result = match carry {
                    Some(bit) if mnemonic == "adc" => self.add(&result, &bit[..a.len()]),
                    Some(bit) => self.sub(&result, &bit[..a.len()]),
                    None => result,
                };
                if self.snapshot {
                    let r = self.narrow(result.clone(), size);
                    self.record(&a, &b, &r);
                }
                if !matches!(mnemonic, "cmp" | "test") {
                    self.write(&ops[0], size, &result)?;
                }
            }
            "crc32" => {
                self.expect_operands(ops, &[2])?;
                let width = match &ops[0] {
                    Operand::Reg(r) if matches!(r.size, 4 | 8) => r.size,
                    _ => return Err(self.error_at(0, "`crc32` writes a 32- or 64-bit register")),
                };
                let size = match (instr.size, &ops[1]) {
                    (Some(size), _) => size,
                    (None, Operand::Reg(r)) => r.size,
                    (None, Operand::Mem(Mem { size: Some(s), .. })) => *s,
                    _ => {
                        return Err(
                            self.error("operand size is ambiguous; add a size suffix or `PTR`")
                        );
                    }
                };
                let crc = self.read(&ops[0], 4)?[0];
                let mut data = self.read(&ops[1], size)?;
                data.resize(2, Value::Imm(0));
                let out = self.simd_call(SimdOp::Crc, size * 8, 1, [vec![crc], data].concat());
                let words = [out[0], Value::Imm(0)];
                self.write(&ops[0], width, &words[..width as usize / 4])?;
            }
            "popcnt" => {
                self.expect_operands(ops, &[2])?;
                let size = self.size(instr)?;
                let src = self.read(&ops[1], size)?;
                let counts: Vec<Value> = src.iter().map(|&w| self.count_bits(w)).collect();
                let mut result = vec![counts[0]];
                if let Some(&high) = counts.get(1) {
                    result[0] = self.bin(BinOp::Add, counts[0], high);
                    result.push(Value::Imm(0));
                }
                self.record(&src, &src, &result);
                self.write(&ops[0], size, &result)?;
            }
            "not" | "neg" | "inc" | "dec" => {
                self.expect_operands(ops, &[1])?;
                let size = self.size(instr)?;
                let a = self.read(&ops[0], size)?;
                let words = if size == 8 { 2 } else { 1 };
                let zero = [Value::Imm(0); 2];
                let one = split(1);
                let (x, y): (&[Value], &[Value]) = match mnemonic {
                    "neg" => (&zero[..words], &a),
                    "not" => (&a, &[Value::Imm(u32::MAX); 2][..words]),
                    _ => (&a, &one[..words]),
                };
                let result = match mnemonic {
                    "not" => self.logic(BinOp::Xor, x, y),
                    "inc" => self.add(x, y),
                    _ => self.sub(x, y),
                };
                if self.snapshot {
                    let r = self.narrow(result.clone(), size);
                    self.record(x, y, &r);
                }
                self.write(&ops[0], size, &result)?;
            }
            _ if flags::condition(mnemonic).is_some() => {
                let name = flags::condition(mnemonic).unwrap_or_default();
                let flags = self.flags()?;
                let test = self.test(name, &flags)?;
                return self.conditional(mnemonic, test, instr);
            }
            "xchg" => {
                self.expect_operands(ops, &[2])?;
                let size = self.size(instr)?;
                let a = self.read(&ops[0], size)?;
                let a = self.stash(a);
                let b = self.read(&ops[1], size)?;
                let b = self.stash(b);
                self.write(&ops[0], size, &b)?;
                self.write(&ops[1], size, &a)?;
            }
            "push" => {
                self.expect_operands(ops, &[1])?;
                let words = match &ops[0] {
                    Operand::Imm(expr) => split(self.value(expr)? as u64).to_vec(),
                    other => self.read(other, 8)?,
                };
                let words = self.stash(words);
                self.push_words(&words);
            }
            "pop" => {
                self.expect_operands(ops, &[1])?;
                let words = self.pop_words();
                self.write(&ops[0], 8, &words)?;
            }
            "leave" => {
                self.mov(RSP, reg(RBP));
                self.mov(RSP + 1, reg(RBP + 1));
                let words = self.pop_words();
                self.mov(RBP, words[0]);
                self.mov(RBP + 1, words[1]);
            }
            "call" => {
                self.expect_operands(ops, &[1])?;
                let target = self.target(&ops[0])?;
                self.push_words(&split(self.pc as u64 + 4));
                return Ok(Some(match target {
                    Ok(addr) => Terminator::Jump(addr),
                    Err(base) => Terminator::JumpIndirect {
                        base,
                        offset: 0,
                        link: None,
                    },
                }));
            }
            "jmp" => {
                self.expect_operands(ops, &[1])?;
                return Ok(Some(match self.target(&ops[0])? {
                    Ok(addr) => Terminator::Jump(addr),
                    Err(base) => Terminator::JumpIndirect {
                        base,
                        offset: 0,
                        link: None,
                    },
                }));
            }
            "ret" => {
                self.expect_operands(ops, &[0, 1])?;
                let words = self.pop_words();
                if let Some(Operand::Imm(expr)) = ops.first() {
                    let extra = self.value(expr)?;
                    self.adjust_rsp(extra);
                }
                let Value::Reg(base) = words[0] else {
                    unreachable!("popped words are temps")
                };
                return Ok(Some(Terminator::JumpIndirect {
                    base,
                    offset: 0,
                    link: None,
                }));
            }
            "vzeroupper" | "vzeroall" => self.sse(instr)?,
            _ if !ops.is_empty() && sse::handles(mnemonic) => self.sse(instr)?,
            _ if ops.is_empty() && string_op(mnemonic).is_some() => {
                let op = string_op(mnemonic).expect("checked above");
                return self.string(op);
            }
            _ if mnemonic.starts_with("rep") => {
                return Err(self.error(format!("string instruction `{mnemonic}` is not supported")));
            }
            _ if ops.iter().any(is_vector) => {
                return Err(self.error(format!("SSE instruction `{mnemonic}` is not supported")));
            }
            _ => return Err(self.error(format!("unknown instruction `{mnemonic}`"))),
        }
        Ok(None)
    }

    /// The flags this reader sees: re-read from a fused `cmp`/`test`, else from the flag slots.
    fn flags(&mut self) -> Result<Flags, Diagnostic> {
        let Some((producer, fused)) = self.reads else {
            if self.saved {
                return Ok(Flags {
                    kind: Kind::Saved,
                    mnemonic: "a label or call".to_string(),
                    size: 4,
                    a: Vec::new(),
                    b: Vec::new(),
                    r: vec![Value::Reg(Reg(SAVED_FLAGS))],
                });
            }
            return Err(self.error("flags read here have no producer"));
        };
        self.producer_flags(producer, fused)
    }

    /// A producer's kind, mnemonic and the operand size its flags are read at.
    pub fn producer_shape(&self, item: &Item) -> Result<(Kind, String, u8), Diagnostic> {
        let ItemKind::Instr {
            mnemonic,
            size,
            src_size,
            operands,
        } = &item.kind
        else {
            unreachable!("flag producers are instructions")
        };
        let instr = Instr {
            mnemonic,
            size: *size,
            src_size: *src_size,
            operands,
        };
        let kind = flags::kind_of(mnemonic);
        let size = match string_op(mnemonic) {
            Some(op) => op.size,
            None if matches!(kind, Kind::Compare | Kind::Test | Kind::Bits) => 4,
            None => self.size(&instr)?,
        };
        Ok((kind, mnemonic.clone(), size))
    }

    pub(crate) fn producer_flags(
        &mut self,
        producer: usize,
        fused: bool,
    ) -> Result<Flags, Diagnostic> {
        let item = &self.items[producer];
        let (kind, mnemonic, size) = self.producer_shape(item)?;
        let ItemKind::Instr { operands, .. } = &item.kind else {
            unreachable!("flag producers are instructions")
        };
        let mnemonic = mnemonic.as_str();
        if !fused {
            return Ok(self.recorded(kind, mnemonic, size));
        }
        let start = self.ops.len();
        let pc = std::mem::replace(&mut self.pc, self.pcs[producer]);
        let checks = std::mem::replace(&mut self.check_addresses, false);
        let a = self.read(&operands[0], size);
        let b = self.read(&operands[1], size);
        (self.pc, self.check_addresses) = (pc, checks);
        let (a, b) = (a?, b?);
        let r = if mnemonic == "test" {
            self.logic(BinOp::And, &a, &b)
        } else {
            self.sub(&a, &b)
        };
        let r = self.narrow(r, size);
        if start == 0 {
            self.retest = self.ops.len();
        }
        Ok(Flags {
            kind,
            mnemonic: mnemonic.to_string(),
            size,
            a,
            b,
            r,
        })
    }

    fn conditional(
        &mut self,
        mnemonic: &str,
        test: Test,
        instr: &Instr,
    ) -> Result<Option<Terminator>, Diagnostic> {
        let ops = instr.operands;
        if mnemonic.starts_with('j') {
            self.expect_operands(ops, &[1])?;
            let Operand::Target(expr) = &ops[0] else {
                return Err(self.error_at(0, "a conditional jump needs a label"));
            };
            return Ok(Some(Terminator::Branch {
                cond: test.cond,
                a: test.a,
                b: test.b,
                target: self.value(expr)? as Addr,
                fallthrough: self.pc + 4,
            }));
        }
        if mnemonic.starts_with("set") {
            self.expect_operands(ops, &[1])?;
            let bit = self.set(test);
            self.write(&ops[0], 1, &[bit])?;
            return Ok(None);
        }
        self.expect_operands(ops, &[2])?;
        let size = self.size(instr)?;
        let src = self.read(&ops[1], size)?;
        let dst = self.read(&ops[0], size)?;
        let picked: Vec<Value> = src
            .iter()
            .zip(&dst)
            .map(|(&then, &otherwise)| {
                let t = self.temp();
                self.push(Op::Select {
                    dst: t,
                    cond: test.cond,
                    a: test.a,
                    b: test.b,
                    then,
                    otherwise,
                });
                Value::Reg(t)
            })
            .collect();
        self.write(&ops[0], size, &picked)?;
        Ok(None)
    }

    fn mul_low(&mut self, a: &[Value], b: &[Value]) -> Vec<Value> {
        let lo = self.bin(BinOp::Mul, a[0], b[0]);
        if a.len() == 1 {
            return vec![lo];
        }
        let carry = self.bin(BinOp::Mulhu, a[0], b[0]);
        let cross = self.bin(BinOp::Mul, a[0], b[1]);
        let hi = self.bin(BinOp::Add, carry, cross);
        let cross = self.bin(BinOp::Mul, a[1], b[0]);
        vec![lo, self.bin(BinOp::Add, hi, cross)]
    }

    /// The 128-bit product of two 64-bit values, low word first.
    pub(crate) fn mul128(&mut self, signed: bool, a: [Value; 2], b: [Value; 2]) -> Vec<Value> {
        let mut part = |x: Value, y: Value| {
            let lo = self.bin(BinOp::Mul, x, y);
            [lo, self.bin(BinOp::Mulhu, x, y)]
        };
        let [l0, h0] = part(a[0], b[0]);
        let [l1, h1] = part(a[0], b[1]);
        let [l2, h2] = part(a[1], b[0]);
        let [l3, h3] = part(a[1], b[1]);
        let (w1, c1) = self.sum(&[h0, l1, l2], Value::Imm(0));
        let (w2, c2) = self.sum(&[h1, h2, l3], c1);
        let w3 = self.bin(BinOp::Add, h3, c2);
        if !signed {
            return vec![l0, w1, w2, w3];
        }
        let mut high = vec![w2, w3];
        for (x, y) in [(a, b), (b, a)] {
            let negative = self.bin(BinOp::Sra, x[1], Value::Imm(31));
            let y = [
                self.bin(BinOp::And, y[0], negative),
                self.bin(BinOp::And, y[1], negative),
            ];
            high = self.sub(&high, &y);
        }
        vec![l0, w1, high[0], high[1]]
    }

    // Adds words and a carry in, giving the low word and the carry out.
    fn sum(&mut self, words: &[Value], carry: Value) -> (Value, Value) {
        let mut total = carry;
        let mut out = Value::Imm(0);
        for &word in words {
            let next = self.bin(BinOp::Add, total, word);
            let wrapped = self.bin(BinOp::Sltu, next, word);
            out = self.bin(BinOp::Add, out, wrapped);
            total = next;
        }
        (total, out)
    }

    pub(crate) fn wide(&mut self, op: WideOp, args: Vec<Value>, results: usize) -> Vec<Value> {
        let dst: Vec<Reg> = (0..results).map(|_| self.temp()).collect();
        let values = dst.iter().map(|&r| Value::Reg(r)).collect();
        self.push(Op::Wide { op, dst, args });
        values
    }

    /// Widens a value to a signed or unsigned 64-bit pair.
    pub(crate) fn extend64(&mut self, word: Value, size: u8, signed: bool) -> [Value; 2] {
        if !signed {
            return [word, Value::Imm(0)];
        }
        let wide = self.sign_extend(word, size, 8);
        [wide[0], wide[1]]
    }

    // At byte width the product lands in ax, not rdx:rax.
    fn widening_mul(&mut self, signed: bool, src: &Operand, size: u8) -> Result<(), Diagnostic> {
        let b = self.read(src, size)?;
        let a = self.read_reg(gpr(RAX, size), size);
        if size <= 2 {
            let (a, b) = if signed {
                (
                    self.sign_extend(a[0], size, 4)[0],
                    self.sign_extend(b[0], size, 4)[0],
                )
            } else {
                (a[0], b[0])
            };
            let product = self.bin(BinOp::Mul, a, b);
            if self.save {
                self.save_short_mul(signed, product, size);
            }
            if size == 1 {
                self.write_reg(gpr(RAX, 2), 2, &[product]);
            } else {
                let high = self.bin(BinOp::Srl, product, Value::Imm(16));
                self.write_reg(gpr(RAX, 2), 2, &[product]);
                self.write_reg(gpr(RDX, 2), 2, &[high]);
            }
            return Ok(());
        }
        let p = if size == 8 {
            self.mul128(signed, [a[0], a[1]], [b[0], b[1]])
        } else {
            let high = if signed { BinOp::Mulh } else { BinOp::Mulhu };
            vec![self.bin(BinOp::Mul, a[0], b[0]), self.bin(high, a[0], b[0])]
        };
        if self.save {
            let half = if size == 8 { 2 } else { 1 };
            self.save_mul(signed, &p[..half], &p[half..2 * half]);
        }
        if size == 8 {
            self.write_reg(gpr(RAX, 8), 8, &p[..2]);
            self.write_reg(gpr(RDX, 8), 8, &p[2..]);
        } else {
            self.write_reg(gpr(RAX, 4), 4, &p[..1]);
            self.write_reg(gpr(RDX, 4), 4, &p[1..2]);
        }
        Ok(())
    }

    // A quotient that doesn't fit the width traps, as #DE does.
    fn divide(&mut self, signed: bool, src: &Operand, size: u8) -> Result<(), Diagnostic> {
        let d = self.read(src, size)?;
        let d = if size == 8 {
            [d[0], d[1]]
        } else {
            self.extend64(d[0], size, signed)
        };
        let n = match size {
            8 => vec![reg(RAX), reg(RAX + 1), reg(RDX), reg(RDX + 1)],
            _ => {
                let low = match size {
                    4 => vec![reg(RAX), reg(RDX)],
                    2 => {
                        let ax = self.bin(BinOp::And, reg(RAX), Value::Imm(0xFFFF));
                        let dx = self.bin(BinOp::Sll, reg(RDX), Value::Imm(16));
                        vec![self.bin(BinOp::Or, dx, ax)]
                    }
                    _ => vec![self.bin(BinOp::And, reg(RAX), Value::Imm(0xFFFF))],
                };
                let top = match low.len() {
                    1 => self.sign_extend(low[0], if size == 1 { 2 } else { 4 }, 4)[0],
                    _ => low[1],
                };
                let fill = if signed {
                    self.bin(BinOp::Sra, top, Value::Imm(31))
                } else {
                    Value::Imm(0)
                };
                let first = if signed && size == 1 { top } else { low[0] };
                let mut words = vec![first];
                words.extend(low.get(1).copied());
                words.resize(4, fill);
                words
            }
        };
        let op = if signed { WideOp::DivS } else { WideOp::DivU };
        let mut args = n;
        args.extend([d[0], d[1], Value::Imm(8 * size as u32)]);
        let out = self.wide(op, args, 4);
        match size {
            8 => {
                self.write_reg(gpr(RAX, 8), 8, &out[..2]);
                self.write_reg(gpr(RDX, 8), 8, &out[2..]);
            }
            1 => {
                self.write_reg(gpr(RAX, 1), 1, &out[..1]);
                let ah = RegRef {
                    high8: true,
                    ..gpr(RAX, 1)
                };
                self.write_reg(ah, 1, &out[2..3]);
            }
            _ => {
                self.write_reg(gpr(RAX, size), size, &out[..1]);
                self.write_reg(gpr(RDX, size), size, &out[2..3]);
            }
        }
        Ok(())
    }

    fn shift(&mut self, mnemonic: &str, ops: &[Operand], size: u8) -> Result<(), Diagnostic> {
        let a = self.read(&ops[0], size)?;
        let bits = 8 * size as u32;
        let count = match ops.get(1) {
            None => Ok(1),
            Some(Operand::Imm(expr)) => {
                Ok(self.value(expr)? as u32 & if size == 8 { 63 } else { 31 })
            }
            Some(Operand::Reg(r)) if r.slot == RCX && r.size == 1 && !r.high8 => {
                Err(self.read_reg(*r, 1)[0])
            }
            Some(_) => return Err(self.error_at(1, "a shift count must be an immediate or `%cl`")),
        };
        if count == Ok(0) {
            return Ok(());
        }
        let op = match mnemonic {
            "shl" | "sal" => WideOp::Shl,
            "shr" => WideOp::Shr,
            "sar" => WideOp::Sar,
            "rol" => WideOp::Rol,
            _ => WideOp::Ror,
        };
        let inline = matches!(op, WideOp::Shl | WideOp::Shr | WideOp::Sar);
        let result = match count {
            Ok(n) if inline && size == 8 => self.shift64(op, &a, n),
            Ok(n) if inline => {
                let (binop, value) = match op {
                    WideOp::Shl => (BinOp::Sll, a[0]),
                    WideOp::Shr => (BinOp::Srl, a[0]),
                    _ => (BinOp::Sra, self.sign_extend(a[0], size, 4)[0]),
                };
                vec![self.bin(binop, value, Value::Imm(n))]
            }
            _ => {
                let amount = match count {
                    Ok(n) => Value::Imm(n),
                    Err(cl) => cl,
                };
                let hi = a.get(1).copied().unwrap_or(Value::Imm(0));
                let out = self.wide(op, vec![a[0], hi, amount, Value::Imm(bits)], 2);
                out[..a.len()].to_vec()
            }
        };
        let result = self.stash(result);
        if self.save {
            let r = self.narrow(result.clone(), size);
            if inline {
                self.save_shift(op, &a, &r, size, count);
            } else {
                self.save_rotate(mnemonic == "rol", &r, size, count);
            }
        }
        if self.snapshot && inline {
            let mut r = self.narrow(result.clone(), size);
            if let (Err(cl), Some(previous)) = (count, self.previous) {
                r = self.keep_flags_if_zero(cl, previous, &r, size)?;
            }
            self.record(&a, &a, &r);
        }
        self.write(&ops[0], size, &result)
    }

    // The step runs in a block at address + 2, which no instruction can have.
    fn string(&mut self, op: StringOp) -> Result<Option<Terminator>, Diagnostic> {
        let size = op.size;
        let at = |slot| {
            Operand::Mem(Mem {
                fs: false,
                base: Some(gpr(slot, 8)),
                index: None,
                scale: 1,
                disp: Expr::default(),
                rip: false,
                size: Some(size),
            })
        };
        let acc = Operand::Reg(gpr(RAX, size));
        let mut equal = None;
        match op.name {
            "movs" => {
                let words = self.read(&at(RSI), size)?;
                self.write(&at(RDI), size, &words)?;
            }
            "stos" => {
                let words = self.read(&acc, size)?;
                self.write(&at(RDI), size, &words)?;
            }
            "lods" => {
                let words = self.read(&at(RSI), size)?;
                self.write(&acc, size, &words)?;
            }
            _ => {
                let a = if op.name == "cmps" { at(RSI) } else { acc };
                let a = self.read(&a, size)?;
                let b = self.read(&at(RDI), size)?;
                let r = self.sub(&a, &b);
                let r = self.narrow(r, size);
                self.record(&a, &b, &r);
                let test = self.zero(&r);
                equal = Some(self.set(test));
            }
        }
        if matches!(op.name, "movs" | "lods" | "cmps") {
            self.step(RSI, size);
        }
        if op.name != "lods" {
            self.step(RDI, size);
        }
        if op.repeat == Repeat::Once {
            return Ok(None);
        }
        self.advance(RCX, u32::MAX);
        let (pc, next) = (self.pc, self.pc + 4);
        let term = match (op.repeat, equal) {
            (Repeat::WhileEqual, Some(eq)) | (Repeat::WhileNotEqual, Some(eq)) => {
                let cond = if op.repeat == Repeat::WhileEqual {
                    Cond::Ne
                } else {
                    Cond::Eq
                };
                Terminator::Branch {
                    cond,
                    a: eq,
                    b: Value::Imm(0),
                    target: pc,
                    fallthrough: next,
                }
            }
            _ => Terminator::Jump(pc),
        };
        let body = std::mem::take(&mut self.ops);
        if self.snapshot
            && let Some(previous) = self.previous
            && equal.is_some()
        {
            self.keep_flags_if_empty(previous, size)?;
        }
        self.extra = Some(Block {
            addr: pc + 2,
            ops: body,
            term,
        });
        let count = self.bin(BinOp::Or, reg(RCX), reg(RCX + 1));
        Ok(Some(Terminator::Branch {
            cond: Cond::Eq,
            a: count,
            b: Value::Imm(0),
            target: next,
            fallthrough: pc + 2,
        }))
    }

    // Moves a string pointer by one element, backward when the direction flag is set.
    fn step(&mut self, slot: u8, size: u8) {
        if !self.direction {
            return self.advance(slot, size as u32);
        }
        let down = self.bin(BinOp::Sub, Value::Imm(0), reg(DIRECTION));
        let back = self.bin(BinOp::And, down, Value::Imm(!(2 * size as u32 - 1)));
        let lo = self.bin(BinOp::Add, back, Value::Imm(size as u32));
        let words = self.add(&[reg(slot), reg(slot + 1)], &[lo, down]);
        self.write_reg(gpr(slot, 8), 8, &words);
    }

    fn advance(&mut self, slot: u8, by: u32) {
        let high = if by == u32::MAX { u32::MAX } else { 0 };
        let words = self.add(
            &[reg(slot), reg(slot + 1)],
            &[Value::Imm(by), Value::Imm(high)],
        );
        self.write_reg(gpr(slot, 8), 8, &words);
    }

    // A shift by zero keeps the flags, so the old ZF, SF and PF are folded into a stand-in result.
    fn keep_flags_if_zero(
        &mut self,
        cl: Value,
        previous: usize,
        r: &[Value],
        size: u8,
    ) -> Result<Vec<Value>, Diagnostic> {
        let old = self.producer_flags(previous, false)?;
        let flag = |this: &mut Self, name: &str| -> Result<Value, Diagnostic> {
            let test = this.test(name, &old)?;
            Ok(this.set(test))
        };
        let zero = flag(self, "e")?;
        let sign = flag(self, "s")?;
        let even = flag(self, "p")?;
        let low = self.select(even, Value::Imm(3), Value::Imm(1));
        let low = self.select(zero, Value::Imm(0), low);
        let stand_in = match size {
            1 => {
                let signed = self.select(even, Value::Imm(0x81), Value::Imm(0x80));
                vec![self.select(sign, signed, low)]
            }
            8 => vec![
                low,
                self.select(sign, Value::Imm(0x8000_0000), Value::Imm(0)),
            ],
            _ => {
                let bit = self.select(sign, Value::Imm(1 << (8 * size - 1)), Value::Imm(0));
                vec![self.bin(BinOp::Or, low, bit)]
            }
        };
        let mask = if size == 8 { 63 } else { 31 };
        let count = self.bin(BinOp::And, cl, Value::Imm(mask));
        let shifted = self.set(Test {
            cond: Cond::Ne,
            a: count,
            b: Value::Imm(0),
        });
        Ok(r.iter()
            .zip(stand_in)
            .map(|(&new, old)| self.select(shifted, new, old))
            .collect())
    }

    pub fn select(&mut self, flag: Value, then: Value, otherwise: Value) -> Value {
        let dst = self.temp();
        self.push(Op::Select {
            dst,
            cond: Cond::Ne,
            a: flag,
            b: Value::Imm(0),
            then,
            otherwise,
        });
        Value::Reg(dst)
    }

    pub(crate) fn shift64(&mut self, op: WideOp, a: &[Value], n: u32) -> Vec<Value> {
        let (lo, hi) = (a[0], a[1]);
        let imm = Value::Imm;
        match (op, n) {
            (WideOp::Shl, 32) => vec![imm(0), lo],
            (WideOp::Shl, n) if n > 32 => vec![imm(0), self.bin(BinOp::Sll, lo, imm(n - 32))],
            (WideOp::Shl, n) => {
                let up = self.bin(BinOp::Sll, hi, imm(n));
                let carried = self.bin(BinOp::Srl, lo, imm(32 - n));
                let hi = self.bin(BinOp::Or, up, carried);
                vec![self.bin(BinOp::Sll, lo, imm(n)), hi]
            }
            (_, n) if n >= 32 => {
                let fill = if op == WideOp::Sar {
                    self.bin(BinOp::Sra, hi, imm(31))
                } else {
                    imm(0)
                };
                let shift = if op == WideOp::Sar {
                    BinOp::Sra
                } else {
                    BinOp::Srl
                };
                let lo = if n == 32 {
                    hi
                } else {
                    self.bin(shift, hi, imm(n - 32))
                };
                vec![lo, fill]
            }
            (_, n) => {
                let down = self.bin(BinOp::Srl, lo, imm(n));
                let carried = self.bin(BinOp::Sll, hi, imm(32 - n));
                let lo = self.bin(BinOp::Or, down, carried);
                let shift = if op == WideOp::Sar {
                    BinOp::Sra
                } else {
                    BinOp::Srl
                };
                vec![lo, self.bin(shift, hi, imm(n))]
            }
        }
    }

    /// The full effective address of `lea`, at the destination's width.
    fn effective_address(&mut self, mem: &Mem, size: u8) -> Result<Vec<Value>, Diagnostic> {
        let mut disp = self.value(&mem.disp)?;
        if mem.rip && mem.disp.sym.is_none() {
            disp = disp.wrapping_add(self.pc as i64 + 4);
        }
        if mem.fs {
            disp = disp.wrapping_add(self.tls_base as i64);
        }
        let words = if size == 8 { 2 } else { 1 };
        let mut acc: Vec<Value> = split(disp as u64)[..words].to_vec();
        if let Some(base) = mem.base {
            let b = self.read_reg(RegRef { size: 8, ..base }, size.max(4));
            acc = self.add(&acc, &b);
        }
        if let Some(index) = mem.index {
            let i = self.read_reg(RegRef { size: 8, ..index }, size.max(4));
            let shift = mem.scale.trailing_zeros();
            let scaled = if shift == 0 {
                i
            } else if words == 1 {
                vec![self.bin(BinOp::Sll, i[0], Value::Imm(shift))]
            } else {
                let lo = self.bin(BinOp::Sll, i[0], Value::Imm(shift));
                let up = self.bin(BinOp::Sll, i[1], Value::Imm(shift));
                let carry = self.bin(BinOp::Srl, i[0], Value::Imm(32 - shift));
                vec![lo, self.bin(BinOp::Or, up, carry)]
            };
            acc = self.add(&acc, &scaled);
        }
        Ok(acc)
    }
}

#[derive(Default)]
struct BlockBuilder {
    blocks: Vec<Block>,
    current: Option<(Addr, Vec<Op>)>,
}

impl BlockBuilder {
    fn split(&mut self, addr: Addr) {
        if let Some((start, ops)) = self.current.take() {
            self.blocks.push(Block {
                addr: start,
                ops,
                term: Terminator::Next(addr),
            });
        }
    }

    fn push(&mut self, pc: Addr, ops: Vec<Op>, term: Option<Terminator>) {
        let (_, current) = self.current.get_or_insert_with(|| (pc, Vec::new()));
        current.extend(ops);
        if let Some(term) = term {
            let (start, ops) = self.current.take().expect("block is open");
            self.blocks.push(Block {
                addr: start,
                ops,
                term,
            });
        }
    }

    // A last branch or call can fall through to `end`, which must run off .text, not fail lookup.
    fn finish(&mut self, end: Addr) {
        let (addr, ops) = match self.current.take() {
            Some(open) => open,
            None if self.reaches(end) => (end, Vec::new()),
            None => return,
        };
        self.blocks.push(Block {
            addr,
            ops,
            term: Terminator::EndOfText,
        });
    }

    fn reaches(&self, end: Addr) -> bool {
        self.blocks.iter().any(|block| {
            let pushes_end = block
                .ops
                .iter()
                .any(|op| matches!(op, Op::Store { src: Value::Imm(a), .. } if *a == end));
            pushes_end
                || match block.term {
                    Terminator::Next(a) | Terminator::Jump(a) => a == end,
                    Terminator::Branch {
                        target,
                        fallthrough,
                        ..
                    } => target == end || fallthrough == end,
                    Terminator::JumpIndirect { .. } | Terminator::EndOfText => false,
                }
        })
    }
}

use std::collections::{HashMap, HashSet};

use lasm_ir::{
    Addr, Arch, BinOp, Block, Cond, DATA_BASE, Diagnostic, Op, Program, Reg, Slot, SlotKind,
    Source, TEXT_BASE, Terminator, Value, source_text,
};

use crate::ext::FIRST_TEMP;
use crate::parser::{ABI, FABI, Item, ItemKind, Operand};

#[derive(Clone, Copy, PartialEq)]
enum Section {
    Text,
    Data,
    Bss,
    Drop,
}

struct Layout {
    symbols: HashMap<String, Addr>,
    block_starts: HashSet<Addr>,
    pcrel: HashMap<Addr, Addr>,
}

pub fn lower(
    items: &[Item],
    src: &str,
    abi: Option<crate::FloatAbi>,
) -> Result<Program, Diagnostic> {
    let items: Vec<Item> = items
        .iter()
        .map(crate::ext::expand_compressed)
        .collect::<Result<_, _>>()?;
    let user = items.len();
    let items = link_prelude(items, abi);
    let items = &resolve_local_labels(&items)?;
    let layout = layout(items)?;
    let fcsr = items.iter().any(touches_fcsr);
    let doubles = items
        .iter()
        .filter_map(crate::float::double_written)
        .fold(0, |mask, f| mask | 1 << f);
    let counts = items.iter().any(crate::ext::reads_count);
    let mut pending = 0;
    let mut data = Vec::new();
    let mut bss_size = 0;
    let mut section = Section::Text;
    let mut pc = TEXT_BASE;
    let mut builder = BlockBuilder::default();
    let (user_lines, prelude_lines): (Vec<&str>, Vec<&str>) =
        (src.lines().collect(), PRELUDE.lines().collect());
    let mut sources = Vec::new();
    let mut labels = Vec::new();

    for (index, item) in items.iter().enumerate() {
        match &item.kind {
            ItemKind::Label(name) => {
                if section == Section::Text {
                    labels.push((pc, shown_label(name)));
                }
            }
            _ if section == Section::Drop && !is_section_switch(item) => {}
            ItemKind::Directive { name, args } => {
                if let Some(next) = section_switch(name, args) {
                    section = next;
                    continue;
                }
                let ctx = Ctx {
                    item,
                    symbols: Some(&layout.symbols),
                    pcrel: Some(&layout.pcrel),
                    pc,
                    fcsr,
                    doubles,
                };
                if name == "comm" || name == "lcomm" {
                    bss_size = common(&ctx, args, bss_size)?.1;
                    continue;
                }
                match section {
                    Section::Text => text_directive(&ctx, name)?,
                    Section::Data => data_directive(&ctx, name, args, &mut data)?,
                    Section::Bss => bss_size = bss_directive(&ctx, name, args, bss_size)?,
                    Section::Drop => {}
                }
            }
            ItemKind::Instr { mnemonic, operands } => {
                if section != Section::Text {
                    return Err(Diagnostic::new(
                        item.line,
                        item.col,
                        "instructions belong in .text",
                    ));
                }
                if layout.block_starts.contains(&pc) {
                    if pending > 0 {
                        builder.extend(crate::ext::count(pending));
                        pending = 0;
                    }
                    builder.split(pc);
                }
                let ctx = Ctx {
                    item,
                    symbols: Some(&layout.symbols),
                    pcrel: Some(&layout.pcrel),
                    pc,
                    fcsr,
                    doubles,
                };
                let (mut ops, term) = lower_instr(&ctx, mnemonic, operands)?;
                if counts {
                    pending += crate::ext::hardware_size(&ctx, mnemonic, operands);
                    let before = if term.is_some() {
                        std::mem::take(&mut pending)
                    } else if crate::ext::reads_count(item) {
                        std::mem::replace(&mut pending, 1) - 1
                    } else {
                        0
                    };
                    if before > 0 {
                        ops.splice(0..0, crate::ext::count(before));
                    }
                }
                ops.insert(0, Op::Source(sources.len() as u32));
                let (line, text) = match (index < user, item.line) {
                    (_, 0) => (0, "prelude: end of .text".to_string()),
                    (true, line) => {
                        let text = user_lines.get(line as usize - 1).copied().unwrap_or("");
                        (line, source_text(text))
                    }
                    (false, line) => {
                        let text = prelude_lines.get(line as usize - 1).copied().unwrap_or("");
                        (0, format!("prelude: {}", source_text(text)))
                    }
                };
                sources.push(Source {
                    addr: pc,
                    line,
                    text,
                    note: crate::describe::describe(mnemonic, operands),
                });
                builder.push(pc, ops, term);
                pc += 4;
            }
        }
    }
    if pending > 0 {
        builder.extend(crate::ext::count(pending));
    }
    builder.finish(pc);
    for block in &mut builder.blocks {
        narrow_syscalls(block);
    }

    let entry = ["_start", "main"]
        .iter()
        .find_map(|name| layout.symbols.get(*name).copied())
        .unwrap_or(TEXT_BASE);
    Ok(Program {
        arch: Arch::Riscv32,
        entry,
        data,
        bss_size,
        rodata: 0..0,
        blocks: builder.blocks,
        slots: slots(),
        sources,
        labels,
        taken: taken(items, &layout.symbols),
        exit: Reg(10),
    })
}

// x0-x31, then f0-f31 as two words each, the float CSR state, and temps.
fn slots() -> Vec<Slot> {
    let register = |name: String| Slot {
        name,
        kind: SlotKind::Register,
    };
    let mut slots: Vec<Slot> = ABI.iter().map(|name| register(name.to_string())).collect();
    for name in FABI {
        slots.push(register(format!("{name}_0")));
        slots.push(register(format!("{name}_1")));
    }
    for name in [
        "fflags",
        "frm",
        "control",
        "reservation",
        "instret",
        "instreth",
    ] {
        slots.push(register(name.to_string()));
    }
    slots.extend((FIRST_TEMP..=255).map(|n| Slot {
        name: format!("t{n}"),
        kind: SlotKind::Temp,
    }));
    slots
}

// With the number in a7 known, a syscall reads only its own arguments, and the ones that
// return nothing leave a0 alone; the runtime's handlers ignore the other argument slots.
fn narrow_syscalls(block: &mut Block) {
    let mut number = None;
    for op in &mut block.ops {
        if let Op::Syscall { reads, writes } = op
            && let Some(n) = number
        {
            let (args, result) = match n {
                64 => (3, true),
                93 | 0x1000 => (1, false),
                0x1001 => (2, true),
                0x1002..=0x1004 => (4, false),
                _ => continue,
            };
            *reads = (10..10 + args).chain([17]).map(Reg).collect();
            if !result {
                writes.clear();
            }
        }
        if op.writes().contains(&Reg(17)) {
            number = match op {
                Op::Mov {
                    src: Value::Imm(n), ..
                } => Some(*n),
                _ => None,
            };
        }
    }
}

const PRELUDE: &str = include_str!("prelude.s");

// The parser reads a name starting with `.` as a directive, so no source can write this.
const END_OF_TEXT: &str = ".end_of_text";

// Appends the prelude functions the program reaches but doesn't define.
fn link_prelude(mut items: Vec<Item>, abi: Option<crate::FloatAbi>) -> Vec<Item> {
    let hard_float = match abi {
        Some(abi) => abi == crate::FloatAbi::Double,
        None => items.iter().any(uses_float_registers),
    };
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
            .flat_map(referenced_symbols)
            .filter(|sym| !defined.contains(sym.as_str()))
            .cloned()
            .collect();
        let chunks = chunks.get_or_insert_with(|| prelude_chunks(hard_float));
        wanted.retain(|name| chunks.contains_key(name));
        if wanted.is_empty() {
            return items;
        }
        wanted.sort();
        wanted.dedup();
        if !marked {
            marked = true;
            items.push(directive_item("text"));
            items.push(Item {
                line: 0,
                col: 0,
                kind: ItemKind::Instr {
                    mnemonic: END_OF_TEXT.into(),
                    operands: Vec::new(),
                },
                operand_cols: Vec::new(),
            });
        }
        for name in wanted {
            if let Some(chunk) = chunks.remove(&name) {
                let code = chunk
                    .iter()
                    .any(|i| matches!(i.kind, ItemKind::Instr { .. }));
                items.push(directive_item(if code { "text" } else { "data" }));
                items.extend(chunk);
            }
        }
    }
}

fn directive_item(name: &str) -> Item {
    Item {
        line: 0,
        col: 0,
        kind: ItemKind::Directive {
            name: name.into(),
            args: Vec::new(),
        },
        operand_cols: Vec::new(),
    }
}

// A program passes floats in float registers (ilp32d) if it names one or its `.attribute arch`
// has F or D; the libm functions come in that ABI's form.
fn uses_float_registers(item: &Item) -> bool {
    match &item.kind {
        ItemKind::Instr { operands, .. } => operands.iter().any(|o| matches!(o, Operand::FReg(_))),
        ItemKind::Directive { name, args } if name == "attribute" => match args.as_slice() {
            [Operand::Imm(5) | Operand::Sym(..), Operand::Str(arch)] => {
                let arch = String::from_utf8_lossy(arch).to_ascii_lowercase();
                let mut parts = arch.split('_');
                let base = parts.next().unwrap_or("");
                let letters = base.get(4..).unwrap_or("");
                let named =
                    |p: &str| p.starts_with(['f', 'd']) && p[1..].starts_with(char::is_numeric);
                letters.contains(['f', 'd', 'g']) || parts.any(named)
            }
            _ => false,
        },
        _ => false,
    }
}

// Each chunk runs from a global label to the next; `name.ilp32` replaces `name` for programs
// that pass floats in integer registers.
fn prelude_chunks(hard_float: bool) -> HashMap<String, Vec<Item>> {
    let mut chunks: Vec<(String, Vec<Item>)> = Vec::new();
    for mut item in crate::parser::parse(PRELUDE).expect("the prelude parses") {
        if let ItemKind::Label(name) = &item.kind
            && !name.starts_with('.')
            && !name.starts_with(|c: char| c.is_ascii_digit())
        {
            chunks.push((name.clone(), Vec::new()));
        }
        if let ItemKind::Instr { mnemonic, .. } = &mut item.kind
            && let Some(internal) = mnemonic.strip_prefix("__lasm_")
        {
            *mnemonic = format!(".{internal}");
        }
        if let Some((_, chunk)) = chunks.last_mut() {
            chunk.push(item);
        }
    }
    chunks.sort_by_key(|(name, _)| name.ends_with(".ilp32"));
    let mut map = HashMap::new();
    for (name, mut chunk) in chunks {
        match name.strip_suffix(".ilp32") {
            Some(_) if hard_float => {}
            Some(base) => {
                chunk[0].kind = ItemKind::Label(base.to_string());
                map.insert(base.to_string(), chunk);
            }
            None => {
                map.insert(name, chunk);
            }
        }
    }
    map
}

fn referenced_symbols(item: &Item) -> Vec<&String> {
    let operands = match &item.kind {
        ItemKind::Instr { operands, .. } => operands,
        ItemKind::Directive { args, .. } => args,
        ItemKind::Label(_) => return Vec::new(),
    };
    operands
        .iter()
        .filter_map(|operand| match operand {
            Operand::Sym(name, _)
            | Operand::Hi(name, _)
            | Operand::Lo(name, _)
            | Operand::PcrelHi(name, _) => Some(name),
            Operand::Mem { offset, .. } => match offset.as_ref() {
                Operand::Sym(name, _) | Operand::Lo(name, _) => Some(name),
                _ => None,
            },
            _ => None,
        })
        .collect()
}

// Programs that never read or set the float CSRs round to nearest and skip tracking exceptions.
fn touches_fcsr(item: &Item) -> bool {
    let ItemKind::Instr { mnemonic, operands } = &item.kind else {
        return false;
    };
    if matches!(
        mnemonic.as_str(),
        "frflags" | "fsflags" | "fsflagsi" | "frrm" | "fsrm" | "fsrmi" | "frcsr" | "fscsr"
    ) {
        return true;
    }
    let at = usize::from(mnemonic.starts_with("csrr"));
    mnemonic.starts_with("csr")
        && match operands.get(at) {
            Some(Operand::Sym(name, 0)) => matches!(name.as_str(), "fflags" | "frm" | "fcsr"),
            Some(Operand::Imm(n)) => (1..=3).contains(n),
            _ => false,
        }
}

fn shown_label(name: &str) -> String {
    name.split_once('#').map_or(name, |(n, _)| n).to_string()
}

// Numeric labels repeat, so each gets a unique name; `#` can't appear in a real symbol.
fn resolve_local_labels(items: &[Item]) -> Result<Vec<Item>, Diagnostic> {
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
        return Ok(items.to_vec());
    }
    let unique = |name: &str, position: usize| format!("{name}#{position}");

    let mut out = items.to_vec();
    for (index, item) in out.iter_mut().enumerate() {
        let operands = match &mut item.kind {
            ItemKind::Label(name) if is_numeric(name) => {
                *name = unique(name, index);
                continue;
            }
            ItemKind::Label(_) => continue,
            ItemKind::Directive { args, .. } => args,
            ItemKind::Instr { operands, .. } => operands,
        };
        for (position, operand) in operands.iter_mut().enumerate() {
            let name = match operand {
                Operand::Sym(name, _)
                | Operand::Hi(name, _)
                | Operand::Lo(name, _)
                | Operand::PcrelHi(name, _)
                | Operand::PcrelLo(name) => name,
                Operand::Mem { offset, .. } => match offset.as_mut() {
                    Operand::Lo(name, _) | Operand::Sym(name, _) | Operand::PcrelLo(name) => name,
                    _ => continue,
                },
                _ => continue,
            };
            let (label, direction) = name.split_at(name.len().saturating_sub(1));
            if !is_numeric(label) || !matches!(direction, "b" | "f") {
                continue;
            }
            let found = definitions.get(label).and_then(|defs| match direction {
                "b" => defs.iter().rev().find(|&&d| d < index),
                _ => defs.iter().find(|&&d| d > index),
            });
            let Some(&definition) = found else {
                let col = item.operand_cols.get(position).copied().unwrap_or(item.col);
                let side = if direction == "b" { "before" } else { "after" };
                return Err(Diagnostic::new(
                    item.line,
                    col,
                    format!("no `{label}:` label {side} `{name}`"),
                ));
            };
            *name = unique(label, definition);
        }
    }
    Ok(out)
}

fn layout(items: &[Item]) -> Result<Layout, Diagnostic> {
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
                if name == "comm" || name == "lcomm" {
                    let (label, size) = common(&ctx, args, bss_size)?;
                    if symbols.contains_key(&label) || bss_labels.iter().any(|(n, _)| *n == label) {
                        return Err(ctx.error_at(0, format!("`{label}` is defined twice")));
                    }
                    bss_labels.push((label, size - ctx.count(&args[1..])?));
                    bss_size = size;
                    continue;
                }
                match section {
                    Section::Text => text_directive(&ctx, name)?,
                    Section::Data => data_directive(&ctx, name, args, &mut data)?,
                    Section::Bss => bss_size = bss_directive(&ctx, name, args, bss_size)?,
                    Section::Drop => {}
                }
            }
            ItemKind::Instr { mnemonic, operands } => {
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

// A label named other than as a jump or branch target may be reached through a register.
fn taken(items: &[Item], symbols: &HashMap<String, Addr>) -> Vec<Addr> {
    let mut taken: Vec<Addr> = Vec::new();
    for item in items {
        let (operands, jumps) = match &item.kind {
            ItemKind::Directive { args, .. } => (args, false),
            ItemKind::Instr { mnemonic, operands } => (operands, ends_block(mnemonic)),
            ItemKind::Label(_) => continue,
        };
        for operand in operands {
            let named = match operand {
                Operand::Sym(name, offset) if !jumps => Some((name, offset)),
                Operand::Hi(name, offset)
                | Operand::Lo(name, offset)
                | Operand::PcrelHi(name, offset) => Some((name, offset)),
                Operand::Mem { offset, .. } => match offset.as_ref() {
                    Operand::Sym(name, offset) | Operand::Lo(name, offset) => Some((name, offset)),
                    _ => None,
                },
                _ => None,
            };
            if let Some((name, offset)) = named
                && let Some(at) = symbols.get(name)
            {
                taken.push(at.wrapping_add(*offset as u32));
            }
        }
    }
    taken.retain(|&at| at >= TEXT_BASE);
    taken.sort_unstable();
    taken.dedup();
    taken
}

fn ends_block(mnemonic: &str) -> bool {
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

fn section_switch(name: &str, args: &[Operand]) -> Option<Section> {
    let target = match name {
        "section" => match args.first() {
            Some(Operand::Sym(s, _)) => s.as_str(),
            Some(Operand::Str(s)) => std::str::from_utf8(s).unwrap_or(""),
            _ => return None,
        },
        "text" => ".text",
        "data" => ".data",
        "rodata" => ".rodata",
        "bss" => ".bss",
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

fn is_section_switch(item: &Item) -> bool {
    matches!(&item.kind, ItemKind::Directive { name, args } if section_switch(name, args).is_some())
}

// `.comm name, size[, align]` puts `name` in .bss wherever it appears; returns the name and the new bss size.
fn common(ctx: &Ctx, args: &[Operand], bss_size: u32) -> Result<(String, u32), Diagnostic> {
    let (Some(Operand::Sym(name, 0)), 2 | 3) = (args.first(), args.len()) else {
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

const IGNORED_DIRECTIVES: &[&str] = &[
    "globl",
    "global",
    "local",
    "weak",
    "hidden",
    "protected",
    "internal",
    "type",
    "size",
    "file",
    "loc",
    "option",
    "attribute",
    "ident",
    "addrsig",
    "addrsig_sym",
];

fn ignored(name: &str) -> bool {
    IGNORED_DIRECTIVES.contains(&name) || name.starts_with("cfi_")
}

fn text_directive(ctx: &Ctx, name: &str) -> Result<(), Diagnostic> {
    if ignored(name) || matches!(name, "align" | "p2align" | "balign") {
        Ok(())
    } else {
        Err(ctx.error_at_item(format!("`.{name}` is not supported in .text")))
    }
}

fn data_directive(
    ctx: &Ctx,
    name: &str,
    args: &[Operand],
    data: &mut Vec<u8>,
) -> Result<(), Diagnostic> {
    match name {
        "byte" | "half" | "short" | "2byte" | "word" | "long" | "4byte" => {
            let size = match name {
                "byte" => 1,
                "half" | "short" | "2byte" => 2,
                _ => 4,
            };
            let bits = 8 * size as u32;
            let (min, max) = (-(1i64 << (bits - 1)), (1i64 << bits) - 1);
            for (index, arg) in args.iter().enumerate() {
                let value = ctx.data_value(index, arg)?;
                if !(min..=max).contains(&value) {
                    return Err(ctx.error_at(index, format!("{value} does not fit in .{name}")));
                }
                data.extend_from_slice(&(value as u32).to_le_bytes()[..size]);
            }
        }
        "quad" | "dword" | "8byte" => {
            for (index, arg) in args.iter().enumerate() {
                let value = ctx.data_value(index, arg)?;
                let value = match arg {
                    Operand::Sym(..) => value as u32 as u64,
                    _ => value as u64,
                };
                data.extend_from_slice(&value.to_le_bytes());
            }
        }
        "double" | "float" | "single" => {
            for (index, arg) in args.iter().enumerate() {
                let value = match *arg {
                    Operand::Float(v) => v,
                    Operand::Imm(v) => v as f64,
                    _ => return Err(ctx.error_at(index, "expected a number")),
                };
                if name == "double" {
                    data.extend_from_slice(&value.to_le_bytes());
                } else {
                    data.extend_from_slice(&(value as f32).to_le_bytes());
                }
            }
        }
        "ascii" | "asciz" | "string" => {
            for (index, arg) in args.iter().enumerate() {
                let Operand::Str(bytes) = arg else {
                    return Err(ctx.error_at(index, "expected a string"));
                };
                data.extend_from_slice(bytes);
                if name != "ascii" {
                    data.push(0);
                }
            }
        }
        "zero" | "space" | "skip" => {
            let size = section_size(ctx, data.len() as u64 + ctx.count(args)? as u64)?;
            data.resize(size as usize, 0);
        }
        "align" | "p2align" | "balign" => {
            let aligned = align(data.len() as u64, alignment(ctx, name, args)?);
            data.resize(section_size(ctx, aligned)? as usize, 0);
        }
        _ if ignored(name) => {}
        _ => return Err(ctx.error_at_item(format!("unknown directive `.{name}`"))),
    }
    Ok(())
}

fn bss_directive(ctx: &Ctx, name: &str, args: &[Operand], size: u32) -> Result<u32, Diagnostic> {
    match name {
        "zero" | "space" | "skip" => section_size(ctx, size as u64 + ctx.count(args)? as u64),
        "byte" | "half" | "short" | "2byte" | "word" | "long" | "4byte" | "quad" | "dword"
        | "8byte" => {
            if args.iter().any(|arg| !matches!(arg, Operand::Imm(0))) {
                return Err(ctx.error_at_item("a .bss value must be zero"));
            }
            let each = match name {
                "byte" => 1,
                "half" | "short" | "2byte" => 2,
                "quad" | "dword" | "8byte" => 8,
                _ => 4,
            };
            section_size(ctx, size as u64 + each * args.len() as u64)
        }
        "align" | "p2align" | "balign" => {
            section_size(ctx, align(size as u64, alignment(ctx, name, args)?))
        }
        _ if ignored(name) => Ok(size),
        _ => Err(ctx.error_at_item(format!("`.{name}` is not supported in .bss"))),
    }
}

fn alignment(ctx: &Ctx, name: &str, args: &[Operand]) -> Result<u32, Diagnostic> {
    let n = ctx.count(args)?;
    if name == "balign" {
        return Ok(n.max(1));
    }
    if n > 16 {
        return Err(ctx.error_at(0, "alignment too large"));
    }
    Ok(1 << n)
}

// A Luau buffer tops out at 1 GiB, so anything near this could never load anyway.
const MAX_SECTION_SIZE: u64 = 0x1000_0000;

fn section_size(ctx: &Ctx, size: u64) -> Result<u32, Diagnostic> {
    if size > MAX_SECTION_SIZE {
        return Err(ctx.error_at(
            0,
            format!("section too large (over {MAX_SECTION_SIZE} bytes)"),
        ));
    }
    Ok(size as u32)
}

fn align(value: u64, to: u32) -> u64 {
    value.div_ceil(to as u64) * to as u64
}

pub(crate) struct Ctx<'a> {
    item: &'a Item,
    symbols: Option<&'a HashMap<String, Addr>>,
    pcrel: Option<&'a HashMap<Addr, Addr>>,
    pc: Addr,
    pub(crate) fcsr: bool,
    pub(crate) doubles: u32,
}

impl Ctx<'_> {
    pub(crate) fn error_at_item(&self, message: impl Into<String>) -> Diagnostic {
        Diagnostic::new(self.item.line, self.item.col, message)
    }

    pub(crate) fn error_at(&self, index: usize, message: impl Into<String>) -> Diagnostic {
        let col = self
            .item
            .operand_cols
            .get(index)
            .copied()
            .unwrap_or(self.item.col);
        Diagnostic::new(self.item.line, col, message)
    }

    // During layout symbols are not known yet; any address works because only sizes matter.
    fn symbol(&self, index: usize, name: &str, offset: i64) -> Result<Addr, Diagnostic> {
        match self.symbols {
            None => Ok(0),
            Some(symbols) => symbols
                .get(name)
                .map(|addr| addr.wrapping_add(offset as u32))
                .ok_or_else(|| self.error_at(index, format!("undefined symbol `{name}`"))),
        }
    }

    // `%pcrel_lo(L)` is the low part of what the `auipc` at L addressed, relative to L.
    fn pcrel_lo(&self, index: usize, label: &str) -> Result<Addr, Diagnostic> {
        let (Some(_), Some(pcrel)) = (self.symbols, self.pcrel) else {
            return Ok(0);
        };
        let at = self.symbol(index, label, 0)?;
        pcrel
            .get(&at)
            .map(|target| target.wrapping_sub(at))
            .ok_or_else(|| {
                self.error_at(
                    index,
                    format!("`{label}` does not label a `%pcrel_hi` auipc"),
                )
            })
    }

    fn data_value(&self, index: usize, arg: &Operand) -> Result<i64, Diagnostic> {
        match arg {
            Operand::Imm(v) => Ok(*v),
            Operand::Sym(name, offset) => Ok(self.symbol(index, name, *offset)? as i64),
            _ => Err(self.error_at(index, "expected a number or symbol")),
        }
    }

    fn count(&self, args: &[Operand]) -> Result<u32, Diagnostic> {
        match args.first() {
            Some(Operand::Imm(v)) if (0..=0x1000_0000).contains(v) => Ok(*v as u32),
            _ => Err(self.error_at(0, "expected a non-negative size")),
        }
    }

    pub(crate) fn expect_count(
        &self,
        operands: &[Operand],
        counts: &[usize],
    ) -> Result<(), Diagnostic> {
        if counts.contains(&operands.len()) {
            return Ok(());
        }
        let ItemKind::Instr { mnemonic, .. } = &self.item.kind else {
            unreachable!()
        };
        let expected = counts
            .iter()
            .map(|c| c.to_string())
            .collect::<Vec<_>>()
            .join(" or ");
        Err(self.error_at_item(format!(
            "`{mnemonic}` takes {expected} operands, got {}",
            operands.len()
        )))
    }

    pub(crate) fn reg(&self, operands: &[Operand], index: usize) -> Result<Reg, Diagnostic> {
        match operands[index] {
            Operand::Reg(r) => Ok(Reg(r)),
            _ => Err(self.error_at(index, "expected a register")),
        }
    }

    pub(crate) fn value(&self, operands: &[Operand], index: usize) -> Result<Value, Diagnostic> {
        Ok(match self.reg(operands, index)? {
            Reg(0) => Value::Imm(0),
            r => Value::Reg(r),
        })
    }

    pub(crate) fn imm(
        &self,
        operands: &[Operand],
        index: usize,
        min: i64,
        max: i64,
    ) -> Result<i64, Diagnostic> {
        let value = match &operands[index] {
            Operand::Imm(v) => *v,
            Operand::Lo(sym, offset) => lo(self.symbol(index, sym, *offset)?),
            Operand::Hi(sym, offset) => hi(self.symbol(index, sym, *offset)?),
            Operand::PcrelHi(sym, offset) => {
                hi(self.symbol(index, sym, *offset)?.wrapping_sub(self.pc))
            }
            Operand::PcrelLo(label) => lo(self.pcrel_lo(index, label)?),
            _ => return Err(self.error_at(index, "expected an immediate")),
        };
        if (min..=max).contains(&value) {
            Ok(value)
        } else {
            Err(self.error_at(index, format!("immediate {value} is outside {min}..={max}")))
        }
    }

    pub(crate) fn target(&self, operands: &[Operand], index: usize) -> Result<Addr, Diagnostic> {
        match &operands[index] {
            Operand::Sym(name, offset) => self.symbol(index, name, *offset),
            _ => Err(self.error_at(index, "expected a label")),
        }
    }

    pub(crate) fn mem(&self, operands: &[Operand], index: usize) -> Result<(Reg, i32), Diagnostic> {
        let Operand::Mem { offset, base } = &operands[index] else {
            return Err(self.error_at(index, "expected a memory operand like `8(sp)`"));
        };
        let offset = self
            .imm(std::slice::from_ref(offset), 0, -2048, 2047)
            .map_err(|mut e| {
                e.col = self.error_at(index, "").col;
                e
            })?;
        Ok((Reg(*base), offset as i32))
    }
}

fn hi(addr: Addr) -> i64 {
    (addr.wrapping_add(0x800) >> 12) as i64
}

fn lo(addr: Addr) -> i64 {
    ((addr << 20) as i32 >> 20) as i64
}

fn imm_value(v: i64) -> Value {
    Value::Imm(v as u32)
}

pub(crate) type Lowered = (Vec<Op>, Option<Terminator>);

fn mov(dst: Reg, src: Value) -> Vec<Op> {
    if dst == Reg(0) {
        vec![]
    } else {
        vec![Op::Mov { dst, src }]
    }
}

fn bin(op: BinOp, dst: Reg, a: Value, b: Value) -> Vec<Op> {
    if dst == Reg(0) {
        vec![]
    } else {
        vec![Op::Bin { op, dst, a, b }]
    }
}

fn r_type(mnemonic: &str) -> Option<BinOp> {
    Some(match mnemonic {
        "add" => BinOp::Add,
        "sub" => BinOp::Sub,
        "sll" => BinOp::Sll,
        "slt" => BinOp::Slt,
        "sltu" => BinOp::Sltu,
        "xor" => BinOp::Xor,
        "srl" => BinOp::Srl,
        "sra" => BinOp::Sra,
        "or" => BinOp::Or,
        "and" => BinOp::And,
        "mul" => BinOp::Mul,
        "mulh" => BinOp::Mulh,
        "mulhsu" => BinOp::Mulhsu,
        "mulhu" => BinOp::Mulhu,
        "div" => BinOp::Div,
        "divu" => BinOp::Divu,
        "rem" => BinOp::Rem,
        "remu" => BinOp::Remu,
        _ => return None,
    })
}

fn i_type(mnemonic: &str) -> Option<(BinOp, i64, i64)> {
    Some(match mnemonic {
        "addi" => (BinOp::Add, -2048, 2047),
        "slti" => (BinOp::Slt, -2048, 2047),
        "sltiu" => (BinOp::Sltu, -2048, 2047),
        "xori" => (BinOp::Xor, -2048, 2047),
        "ori" => (BinOp::Or, -2048, 2047),
        "andi" => (BinOp::And, -2048, 2047),
        "slli" => (BinOp::Sll, 0, 31),
        "srli" => (BinOp::Srl, 0, 31),
        "srai" => (BinOp::Sra, 0, 31),
        _ => return None,
    })
}

// `zero` compares against x0, `Some(true)` putting it first: `blez a0` is `bge x0, a0`.
fn branch(mnemonic: &str) -> Option<(Cond, bool, Option<bool>)> {
    Some(match mnemonic {
        "beq" => (Cond::Eq, false, None),
        "bne" => (Cond::Ne, false, None),
        "blt" => (Cond::Lt, false, None),
        "bge" => (Cond::Ge, false, None),
        "bltu" => (Cond::Ltu, false, None),
        "bgeu" => (Cond::Geu, false, None),
        "bgt" => (Cond::Lt, true, None),
        "ble" => (Cond::Ge, true, None),
        "bgtu" => (Cond::Ltu, true, None),
        "bleu" => (Cond::Geu, true, None),
        "beqz" => (Cond::Eq, false, Some(false)),
        "bnez" => (Cond::Ne, false, Some(false)),
        "bltz" => (Cond::Lt, false, Some(false)),
        "bgez" => (Cond::Ge, false, Some(false)),
        "blez" => (Cond::Ge, false, Some(true)),
        "bgtz" => (Cond::Lt, false, Some(true)),
        _ => return None,
    })
}

fn load(mnemonic: &str) -> Option<(u8, bool)> {
    Some(match mnemonic {
        "lb" => (1, true),
        "lh" => (2, true),
        "lw" => (4, false),
        "lbu" => (1, false),
        "lhu" => (2, false),
        _ => return None,
    })
}

fn store(mnemonic: &str) -> Option<u8> {
    Some(match mnemonic {
        "sb" => 1,
        "sh" => 2,
        "sw" => 4,
        _ => return None,
    })
}

fn lower_instr(ctx: &Ctx, mnemonic: &str, ops: &[Operand]) -> Result<Lowered, Diagnostic> {
    let next = ctx.pc + 4;
    let none = |ops: Vec<Op>| Ok((ops, None));

    if let Some(op) = r_type(mnemonic) {
        ctx.expect_count(ops, &[3])?;
        return none(bin(
            op,
            ctx.reg(ops, 0)?,
            ctx.value(ops, 1)?,
            ctx.value(ops, 2)?,
        ));
    }
    if let Some((op, min, max)) = i_type(mnemonic) {
        ctx.expect_count(ops, &[3])?;
        let imm = imm_value(ctx.imm(ops, 2, min, max)?);
        return none(bin(op, ctx.reg(ops, 0)?, ctx.value(ops, 1)?, imm));
    }
    if let Some((size, signed)) = load(mnemonic) {
        ctx.expect_count(ops, &[2])?;
        let dst = ctx.reg(ops, 0)?;
        if let Operand::Sym(..) = ops[1] {
            let addr = Value::Imm(ctx.target(ops, 1)?);
            if dst == Reg(0) {
                return none(vec![]);
            }
            return none(vec![
                Op::Mov { dst, src: addr },
                Op::Load {
                    dst,
                    base: dst,
                    offset: 0,
                    size,
                    signed,
                },
            ]);
        }
        let (base, offset) = ctx.mem(ops, 1)?;
        if dst == Reg(0) {
            return none(vec![]);
        }
        return none(vec![Op::Load {
            dst,
            base,
            offset,
            size,
            signed,
        }]);
    }
    if let Some(size) = store(mnemonic) {
        if let [_, Operand::Sym(..), _] = ops {
            let scratch = ctx.reg(ops, 2)?;
            return none(vec![
                Op::Mov {
                    dst: scratch,
                    src: Value::Imm(ctx.target(ops, 1)?),
                },
                Op::Store {
                    src: ctx.value(ops, 0)?,
                    base: scratch,
                    offset: 0,
                    size,
                },
            ]);
        }
        ctx.expect_count(ops, &[2])?;
        let (base, offset) = ctx.mem(ops, 1)?;
        return none(vec![Op::Store {
            src: ctx.value(ops, 0)?,
            base,
            offset,
            size,
        }]);
    }
    if let Some((cond, swap, zero)) = branch(mnemonic) {
        let (a, b, target) = match zero {
            None => {
                ctx.expect_count(ops, &[3])?;
                (ctx.value(ops, 0)?, ctx.value(ops, 1)?, ctx.target(ops, 2)?)
            }
            Some(zero_first) => {
                ctx.expect_count(ops, &[2])?;
                let reg = ctx.value(ops, 0)?;
                let zero = Value::Imm(0);
                let (a, b) = if zero_first { (zero, reg) } else { (reg, zero) };
                (a, b, ctx.target(ops, 1)?)
            }
        };
        let (a, b) = if swap { (b, a) } else { (a, b) };
        return Ok((
            vec![],
            Some(Terminator::Branch {
                cond,
                a,
                b,
                target,
                fallthrough: next,
            }),
        ));
    }

    let link = |rd: Reg| mov(rd, Value::Imm(next));
    match mnemonic {
        "nop" => {
            ctx.expect_count(ops, &[0])?;
            none(vec![])
        }
        "ecall" => {
            ctx.expect_count(ops, &[0])?;
            none(vec![Op::Syscall {
                reads: [10, 11, 12, 13, 14, 15, 17].map(Reg).to_vec(),
                writes: vec![Reg(10)],
            }])
        }
        "lui" => {
            ctx.expect_count(ops, &[2])?;
            let imm = ctx.imm(ops, 1, 0, 0xF_FFFF)?;
            none(mov(ctx.reg(ops, 0)?, imm_value(imm << 12)))
        }
        "auipc" => {
            ctx.expect_count(ops, &[2])?;
            let imm = ctx.imm(ops, 1, 0, 0xF_FFFF)?;
            let addr = ctx.pc.wrapping_add((imm as u32) << 12);
            none(mov(ctx.reg(ops, 0)?, Value::Imm(addr)))
        }
        "li" => {
            ctx.expect_count(ops, &[2])?;
            let imm = ctx.imm(ops, 1, i32::MIN as i64, u32::MAX as i64)?;
            none(mov(ctx.reg(ops, 0)?, imm_value(imm)))
        }
        "la" | "lla" => {
            ctx.expect_count(ops, &[2])?;
            none(mov(ctx.reg(ops, 0)?, Value::Imm(ctx.target(ops, 1)?)))
        }
        "mv" => {
            ctx.expect_count(ops, &[2])?;
            none(mov(ctx.reg(ops, 0)?, ctx.value(ops, 1)?))
        }
        "not" => {
            ctx.expect_count(ops, &[2])?;
            none(bin(
                BinOp::Xor,
                ctx.reg(ops, 0)?,
                ctx.value(ops, 1)?,
                Value::Imm(u32::MAX),
            ))
        }
        "neg" => {
            ctx.expect_count(ops, &[2])?;
            none(bin(
                BinOp::Sub,
                ctx.reg(ops, 0)?,
                Value::Imm(0),
                ctx.value(ops, 1)?,
            ))
        }
        "seqz" => {
            ctx.expect_count(ops, &[2])?;
            none(bin(
                BinOp::Sltu,
                ctx.reg(ops, 0)?,
                ctx.value(ops, 1)?,
                Value::Imm(1),
            ))
        }
        "snez" => {
            ctx.expect_count(ops, &[2])?;
            none(bin(
                BinOp::Sltu,
                ctx.reg(ops, 0)?,
                Value::Imm(0),
                ctx.value(ops, 1)?,
            ))
        }
        END_OF_TEXT => Ok((Vec::new(), Some(Terminator::EndOfText))),
        "j" | "tail" | "jump" => {
            ctx.expect_count(ops, &[if mnemonic == "jump" { 2 } else { 1 }])?;
            Ok((vec![], Some(Terminator::Jump(ctx.target(ops, 0)?))))
        }
        "call" => {
            ctx.expect_count(ops, &[1])?;
            Ok((link(Reg(1)), Some(Terminator::Jump(ctx.target(ops, 0)?))))
        }
        "jal" => {
            ctx.expect_count(ops, &[1, 2])?;
            let (rd, target) = match ops.len() {
                1 => (Reg(1), ctx.target(ops, 0)?),
                _ => (ctx.reg(ops, 0)?, ctx.target(ops, 1)?),
            };
            Ok((link(rd), Some(Terminator::Jump(target))))
        }
        "jr" | "ret" | "jalr" => {
            let (rd, base, offset) = match (mnemonic, ops.len()) {
                ("ret", _) => {
                    ctx.expect_count(ops, &[0])?;
                    (Reg(0), Reg(1), 0)
                }
                ("jr", _) => {
                    ctx.expect_count(ops, &[1])?;
                    (Reg(0), ctx.reg(ops, 0)?, 0)
                }
                (_, 1) => (Reg(1), ctx.reg(ops, 0)?, 0),
                (_, 2) => {
                    let (base, offset) = ctx.mem(ops, 1)?;
                    (ctx.reg(ops, 0)?, base, offset)
                }
                (_, 3) => (
                    ctx.reg(ops, 0)?,
                    ctx.reg(ops, 1)?,
                    ctx.imm(ops, 2, -2048, 2047)? as i32,
                ),
                _ => {
                    ctx.expect_count(ops, &[1, 2, 3])?;
                    unreachable!()
                }
            };
            let link = (rd != Reg(0)).then_some((rd, next));
            Ok((
                vec![],
                Some(Terminator::JumpIndirect { base, offset, link }),
            ))
        }
        _ => crate::ext::lower(ctx, mnemonic, ops)?
            .ok_or_else(|| ctx.error_at_item(format!("unknown instruction `{mnemonic}`"))),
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

    fn extend(&mut self, ops: Vec<Op>) {
        if let Some((_, current)) = &mut self.current {
            current.extend(ops);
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
            let links_to_end = block
                .ops
                .iter()
                .any(|op| matches!(op, Op::Mov { src: Value::Imm(a), .. } if *a == end));
            links_to_end
                || match block.term {
                    Terminator::Next(a) | Terminator::Jump(a) => a == end,
                    Terminator::Branch {
                        target,
                        fallthrough,
                        ..
                    } => target == end || fallthrough == end,
                    Terminator::JumpIndirect { link, .. } => link.is_some_and(|(_, a)| a == end),
                    Terminator::EndOfText => false,
                }
        })
    }
}

#[cfg(test)]
mod tests {
    use lasm_ir::{Block, Cond, Op, Reg, Terminator, Value};

    use crate::compile;

    fn code(src: &str) -> Result<lasm_ir::Program, lasm_ir::Diagnostic> {
        let mut p = compile(src)?;
        for b in &mut p.blocks {
            b.ops.retain(|o| !matches!(o, Op::Source(_)));
        }
        Ok(p)
    }

    #[test]
    fn straight_line_is_one_block() {
        let p = code("main: li a0, 1\naddi a0, a0, 2\nret").unwrap();
        assert_eq!(p.blocks.len(), 1);
        assert_eq!(p.blocks[0].addr, 0x8000_0000);
        assert_eq!(p.blocks[0].ops.len(), 2);
        assert_eq!(
            p.blocks[0].term,
            Terminator::JumpIndirect {
                base: Reg(1),
                offset: 0,
                link: None
            }
        );
    }

    #[test]
    fn x0_writes_dropped() {
        let p = code("addi x0, x0, 5\nmv a0, x0").unwrap();
        assert_eq!(
            p.blocks[0].ops,
            vec![Op::Mov {
                dst: Reg(10),
                src: Value::Imm(0)
            }]
        );
    }

    #[test]
    fn branch_splits_blocks() {
        let p = code("loop: addi t0, t0, -1\nbnez t0, loop\nret").unwrap();
        assert_eq!(p.blocks.len(), 2);
        assert_eq!(
            p.blocks[0].term,
            Terminator::Branch {
                cond: Cond::Ne,
                a: Value::Reg(Reg(5)),
                b: Value::Imm(0),
                target: 0x8000_0000,
                fallthrough: 0x8000_0008,
            }
        );
        assert_eq!(p.blocks[1].addr, 0x8000_0008);
    }

    #[test]
    fn call_sets_return_address() {
        let p = code("main: call f\nret\nf: ret").unwrap();
        assert_eq!(
            p.blocks[0],
            Block {
                addr: 0x8000_0000,
                ops: vec![Op::Mov {
                    dst: Reg(1),
                    src: Value::Imm(0x8000_0004)
                }],
                term: Terminator::Jump(0x8000_0008),
            }
        );
    }

    #[test]
    fn la_and_data() {
        let p = code(".data\nmsg: .asciz \"hi\"\n.text\nmain: la a0, msg").unwrap();
        assert_eq!(p.data, b"hi\0");
        assert_eq!(
            p.blocks[0].ops,
            vec![Op::Mov {
                dst: Reg(10),
                src: Value::Imm(0x1000)
            }]
        );
    }

    #[test]
    fn hi_lo_resolve() {
        let src = ".data\n.zero 0x800\nx: .word 1\n.text\nlui a0, %hi(x)\naddi a0, a0, %lo(x)";
        let p = code(src).unwrap();
        assert_eq!(
            p.blocks[0].ops[0],
            Op::Mov {
                dst: Reg(10),
                src: Value::Imm(0x2000)
            }
        );
        let Op::Bin { b, .. } = p.blocks[0].ops[1] else {
            panic!()
        };
        assert_eq!(b, Value::Imm(0xFFFF_F800));
    }

    #[test]
    fn undefined_label_errors() {
        let err = code("j nowhere").unwrap_err();
        assert_eq!((err.line, err.col), (1, 3));
    }

    #[test]
    fn unknown_mnemonic_errors() {
        let err = code("frob a0").unwrap_err();
        assert_eq!((err.line, err.col), (1, 1));
        assert!(err.message.contains("frob"), "{}", err.message);
    }

    #[test]
    fn addi_range_errors() {
        let err = code("addi a0, a0, 2048").unwrap_err();
        assert_eq!((err.line, err.col), (1, 14));
    }

    #[test]
    fn wrong_operand_count_errors() {
        let err = code("add a0, a1").unwrap_err();
        assert_eq!((err.line, err.col), (1, 1));
    }

    #[test]
    fn final_branch_falls_into_end_of_text() {
        let p = code("main: bnez zero, main").unwrap();
        let last = p.blocks.last().unwrap();
        assert_eq!(
            (last.addr, &last.term),
            (0x8000_0004, &Terminator::EndOfText)
        );
    }

    #[test]
    fn float_data_directives() {
        let p = code(".data\nx: .double 1.5\ny: .float -0.25, 3\n.text\nmain:\nret").unwrap();
        let mut want = 1.5f64.to_le_bytes().to_vec();
        want.extend((-0.25f32).to_le_bytes());
        want.extend(3.0f32.to_le_bytes());
        assert_eq!(p.data, want);
    }

    #[test]
    fn compiler_data_directives() {
        let src = "\t.section \".note.GNU-stack\",\"\",@progbits\nignored: .word 9\n\
            \t.section .rodata.str1.1,\"aMS\",@progbits,1\ns: .asciz \"\\001\\b\\0007\"\n\
            .data\nq: .quad 0x8000000000000001, -2, s\n.4byte 3\n.2byte 4\n\
            .section .sbss,\"aw\",@nobits\nz: .quad 0\n.comm c, 8, 8\n\
            .text\nmain: la a0, c\nla a1, z";
        let p = code(src).unwrap();
        let mut want = vec![1, 8, 0, b'7', 0];
        want.extend(0x8000_0000_0000_0001u64.to_le_bytes());
        want.extend((-2i64).to_le_bytes());
        want.extend(0x1000u64.to_le_bytes());
        want.extend([3, 0, 0, 0, 4, 0]);
        assert_eq!(p.data, want);
        assert_eq!(p.bss_size, 16);
        let bss = 0x1000 + want.len() as u32;
        assert_eq!(
            p.blocks[0].ops,
            vec![
                Op::Mov {
                    dst: Reg(10),
                    src: Value::Imm(bss + 8)
                },
                Op::Mov {
                    dst: Reg(11),
                    src: Value::Imm(bss)
                },
            ]
        );
        assert!(code(".comm c, 4\n.comm c, 4").is_err());
    }

    #[test]
    fn pcrel_resolves_against_the_auipc() {
        let src = ".data\n.zero 0x7F0\nx: .word 1\n.text\nmain: nop\n\
            1: auipc a0, %pcrel_hi(x)\naddi a0, a0, %pcrel_lo(1b)\nlw a1, %pcrel_lo(1b)(a0)";
        let p = code(src).unwrap();
        let ops: Vec<_> = p.blocks.iter().flat_map(|b| &b.ops).collect();
        let target = 0x17F0u32.wrapping_sub(0x8000_0004);
        let hi = target.wrapping_add(0x800) & !0xFFF;
        assert_eq!(
            *ops[0],
            Op::Mov {
                dst: Reg(10),
                src: Value::Imm(0x8000_0004u32.wrapping_add(hi))
            }
        );
        let Op::Bin { b, .. } = ops[1] else { panic!() };
        assert_eq!(
            0x8000_0004u32.wrapping_add(hi).wrapping_add(match b {
                Value::Imm(v) => *v,
                _ => panic!(),
            }),
            0x17F0
        );
        assert!(code("main: addi a0, a0, %pcrel_lo(main)").is_err());
    }

    #[test]
    fn data_values_must_fit() {
        let err = code(".data\n.byte 1, 300").unwrap_err();
        assert_eq!((err.line, err.col), (2, 10));
        assert!(code(".data\n.half 70000").is_err());
        assert!(code(".data\n.word 0x100000000").is_err());
        let p = code(".data\n.byte -1, 255\n.half -32768, 65535").unwrap();
        assert_eq!(p.data, [0xFF, 0xFF, 0x00, 0x80, 0xFF, 0xFF]);
    }

    #[test]
    fn symbol_offsets_resolve() {
        let src = ".data\nmsg: .ascii \"hello\"\n.word msg+4\n.text\nla a0, msg+1\n\
                   lui a1, %hi(msg+2)\naddi a1, a1, %lo(msg-1)";
        let p = code(src).unwrap();
        assert_eq!(&p.data[5..], &0x1004u32.to_le_bytes());
        assert_eq!(
            p.blocks[0].ops[0],
            Op::Mov {
                dst: Reg(10),
                src: Value::Imm(0x1001)
            }
        );
        assert_eq!(
            p.blocks[0].ops[1],
            Op::Mov {
                dst: Reg(11),
                src: Value::Imm(0x1000)
            }
        );
        let Op::Bin { b, .. } = p.blocks[0].ops[2] else {
            panic!()
        };
        assert_eq!(b, Value::Imm(0xFFFF_FFFF));
    }

    #[test]
    fn numeric_local_labels_resolve() {
        let p = code("1: addi t0, t0, -1\nbnez t0, 1b\nj 1f\n1: ret").unwrap();
        let Terminator::Branch { target, .. } = p.blocks[0].term else {
            panic!()
        };
        assert_eq!(target, 0x8000_0000);
        assert_eq!(p.blocks[1].term, Terminator::Jump(0x8000_000C));
    }

    #[test]
    fn missing_local_label_errors() {
        let err = code("1: nop\nj 1f").unwrap_err();
        assert_eq!((err.line, err.col), (2, 3));
    }

    #[test]
    fn oversized_bss_errors() {
        let src = ".bss\n".to_string() + &".zero 0x10000000\n".repeat(16);
        let err = code(&src).unwrap_err();
        assert!(err.message.contains("too large"), "{}", err.message);
    }

    #[test]
    fn jalr_links_after_reading_target() {
        let p = code("jalr ra, 0(ra)").unwrap();
        assert_eq!(
            p.blocks[0].term,
            Terminator::JumpIndirect {
                base: Reg(1),
                offset: 0,
                link: Some((Reg(1), 0x8000_0004))
            }
        );
    }

    #[test]
    fn syscall_lists_abi_registers() {
        let p = compile("main: mv a7, a0\necall\nret").unwrap();
        let call = p.blocks[0].ops.iter().find_map(|o| match o {
            Op::Syscall { reads, writes } => Some((reads.clone(), writes.clone())),
            _ => None,
        });
        let regs = |s: &[u8]| s.iter().map(|&r| Reg(r)).collect::<Vec<_>>();
        assert_eq!(
            call,
            Some((regs(&[10, 11, 12, 13, 14, 15, 17]), regs(&[10])))
        );
    }

    #[test]
    fn slots_are_named() {
        let p = compile("main: ret").unwrap();
        let names: Vec<&str> = p.slots.iter().map(|s| s.name.as_str()).collect();
        assert_eq!(names[..3], ["zero", "ra", "sp"]);
        assert_eq!(names[10], "a0");
        assert_eq!(names[31], "t6");
        assert_eq!(names[32..34], ["ft0_0", "ft0_1"]);
        assert_eq!(
            names[96..102],
            [
                "fflags",
                "frm",
                "control",
                "reservation",
                "instret",
                "instreth"
            ]
        );
        assert_eq!(p.slots[102].kind, lasm_ir::SlotKind::Temp);
        assert_eq!(p.slots.len(), 256);
        assert_eq!(p.exit, Reg(10));
    }

    #[test]
    fn text_labels_are_recorded() {
        let p = compile(".data\nx: .word 1\n.text\nmain:\nnop\n1: j 1b").unwrap();
        assert_eq!(
            p.labels,
            [
                (0x8000_0000, "main".to_string()),
                (0x8000_0004, "1".to_string())
            ]
        );
    }

    #[test]
    fn labels_named_outside_jumps_are_taken() {
        let p = compile(
            ".data\nt: .word two\n.text\nmain:\nj one\none:\nlui t0, %hi(three)\ntwo:\nbeqz t0, one\nthree:\nret",
        )
        .unwrap();
        assert_eq!(p.taken, [0x8000_0008, 0x8000_000C]);
    }

    #[test]
    fn sources_mark_each_instruction() {
        let p = compile("main:\n\taddi\ta0, a0, 1\n  ret").unwrap();
        let first = p.sources.first().unwrap();
        assert_eq!((first.addr, first.line), (0x8000_0000, 2));
        assert_eq!(first.text, "addi a0, a0, 1");
        assert_eq!(p.blocks[0].ops[0], Op::Source(0));
    }

    #[test]
    fn every_program_passes_the_checker() {
        let root = concat!(env!("CARGO_MANIFEST_DIR"), "/../../tests/programs");
        let mut count = 0;
        for entry in std::fs::read_dir(root).unwrap() {
            let path = entry.unwrap().path();
            if path.extension().is_none_or(|x| x != "s") {
                continue;
            }
            let p = compile(&std::fs::read_to_string(&path).unwrap()).unwrap();
            lasm_ir::check::check(&p).unwrap_or_else(|e| panic!("{}: {e}", path.display()));
            count += 1;
        }
        assert!(count > 0);
    }

    #[test]
    fn instructions_are_described() {
        let note = |instr: &str| {
            let p = compile(&format!("main:\n{instr}\nl: ret\n.data\nx: .word 0")).unwrap();
            p.sources[0].note.clone()
        };
        for (instr, want) in [
            ("addi a0, a0, 1", "a0 = a0 + 1"),
            ("add a0, a1, a2", "a0 = a1 + a2"),
            ("sub t0, t1, t2", "t0 = t1 - t2"),
            ("mul a0, a0, a1", "a0 = a0 * a1"),
            ("slli a0, a1, 2", "a0 = a1 << 2"),
            ("srai a0, a1, 2", "a0 = a1 >> 2 (signed)"),
            ("li a7, 64", "a7 = 64"),
            ("mv a0, s1", "a0 = s1"),
            ("la a1, x", "a1 = &x"),
            ("lw a0, 8(sp)", "a0 = [sp + 8]"),
            ("sw a0, -4(sp)", "[sp - 4] = a0"),
            ("beq a0, zero, l", "if a0 == zero goto l"),
            ("bltu a0, a1, l", "if a0 < a1 (unsigned) goto l"),
            ("j l", "goto l"),
            ("call l", "call l"),
            ("ret", "return"),
            ("ecall", "syscall a7"),
        ] {
            assert_eq!(note(instr).as_deref(), Some(want), "{instr}");
        }
    }

    #[test]
    fn optimize_folds_upper_and_lower_halves() {
        let mut p =
            compile("main:\nlui a0, 0x12345\naddi a0, a0, 0x678\naddi a1, a0, 1\necall\nret")
                .unwrap();
        crate::optimize(&mut p);
        let ops: Vec<&Op> = p.blocks[0]
            .ops
            .iter()
            .filter(|o| matches!(o, Op::Mov { .. }))
            .collect();
        assert_eq!(
            ops,
            [
                &Op::Mov {
                    dst: Reg(10),
                    src: Value::Imm(0x1234_5678)
                },
                &Op::Mov {
                    dst: Reg(11),
                    src: Value::Imm(0x1234_5679)
                }
            ]
        );
    }

    #[test]
    fn ebreak_and_unimp_trap() {
        for (src, message) in [
            ("ebreak", "ebreak"),
            ("unimp", "illegal instruction `unimp`"),
        ] {
            let p = code(src).unwrap();
            assert_eq!(p.blocks[0].ops, vec![Op::Trap(message.into())]);
        }
    }

    #[test]
    fn counters_read_the_clock() {
        let p = code("rdtimeh a0").unwrap();
        assert_eq!(
            p.blocks[0].ops,
            vec![
                Op::Clock {
                    dst: vec![Reg(102), Reg(103)]
                },
                Op::Mov {
                    dst: Reg(10),
                    src: Value::Reg(Reg(103))
                }
            ]
        );
    }

    #[test]
    fn float_ops_track_flags_only_with_fcsr() {
        let add = |dst: Vec<Reg>, args: Vec<Value>| Op::Float {
            op: lasm_ir::FloatOp::Add,
            bits: 64,
            dst,
            args,
        };
        let words = vec![
            Value::Reg(Reg(52)),
            Value::Reg(Reg(53)),
            Value::Reg(Reg(54)),
            Value::Reg(Reg(55)),
        ];
        let p = code("fadd.d fa0, fa0, fa1").unwrap();
        assert_eq!(
            p.blocks[0].ops,
            vec![add(vec![Reg(52), Reg(53)], words.clone())]
        );
        let p = code("fadd.d fa0, fa0, fa1\nfrflags a0").unwrap();
        let mut args = words;
        args.push(Value::Reg(Reg(98)));
        assert_eq!(
            p.blocks[0].ops[0],
            add(vec![Reg(52), Reg(53), Reg(102)], args)
        );
        assert_eq!(
            p.blocks[0].ops[1],
            Op::Bin {
                op: lasm_ir::BinOp::Or,
                dst: Reg(96),
                a: Value::Reg(Reg(96)),
                b: Value::Reg(Reg(102))
            }
        );
    }

    #[test]
    fn sc_stores_only_at_the_reserved_address() {
        let p = code("lr.w a0, (a1)\nsc.w a2, a3, (a1)").unwrap();
        let ops = &p.blocks[0].ops;
        assert!(ops.contains(&Op::Mov {
            dst: Reg(99),
            src: Value::Reg(Reg(11))
        }));
        assert!(ops.contains(&Op::Select {
            dst: Reg(104),
            cond: Cond::Eq,
            a: Value::Reg(Reg(99)),
            b: Value::Reg(Reg(11)),
            then: Value::Imm(0),
            otherwise: Value::Imm(1),
        }));
        assert_eq!(
            ops[ops.len() - 2..],
            [
                Op::Mov {
                    dst: Reg(99),
                    src: Value::Imm(0)
                },
                Op::Mov {
                    dst: Reg(12),
                    src: Value::Reg(Reg(104))
                }
            ]
        );
    }

    #[test]
    fn instret_counts_each_block_once() {
        let p =
            code("main: rdinstret a0\nloop: addi a0, a0, 1\naddi a1, a1, 1\nbnez a1, loop\nret")
                .unwrap();
        let adds = |b: &Block| {
            b.ops
                .iter()
                .filter_map(|o| match o {
                    Op::Bin {
                        op: lasm_ir::BinOp::Add,
                        dst: Reg(100),
                        b: Value::Imm(n),
                        ..
                    } => Some(*n),
                    _ => None,
                })
                .collect::<Vec<_>>()
        };
        assert_eq!(adds(&p.blocks[0]), [1]);
        assert_eq!(adds(&p.blocks[1]), [3]);
        assert_eq!(adds(&p.blocks[2]), [1]);
        assert!(p.blocks[0].ops.contains(&Op::Mov {
            dst: Reg(10),
            src: Value::Reg(Reg(100))
        }));
        let sizes = code("main: rdinstret a0\nli a1, 5\nli a1, 0x12345\nli a1, 0x12000\nla a1, main\nlw a1, main\ncall main")
            .unwrap();
        assert_eq!(adds(&sizes.blocks[0]), [1 + 1 + 2 + 1 + 2 + 2 + 2]);
        let quiet = code("main: rdtime a0\nloop: addi a1, a1, 1\nbnez a1, loop").unwrap();
        assert!(quiet.blocks.iter().all(|b| adds(b).is_empty()));
    }

    #[test]
    fn syscalls_read_only_their_arguments() {
        let syscall = |src| {
            code(src).unwrap().blocks[0]
                .ops
                .iter()
                .find_map(|o| match o {
                    Op::Syscall { reads, writes } => Some((reads.clone(), writes.clone())),
                    _ => None,
                })
                .unwrap()
        };
        let regs = |r: &[u8]| r.iter().map(|&n| Reg(n)).collect::<Vec<_>>();
        assert_eq!(
            syscall("li a7, 64\necall"),
            (regs(&[10, 11, 12, 17]), regs(&[10]))
        );
        assert_eq!(syscall("li a7, 93\necall"), (regs(&[10, 17]), vec![]));
        assert_eq!(
            syscall("li a7, 0x1003\necall"),
            (regs(&[10, 11, 12, 13, 17]), vec![])
        );
        let all = (regs(&[10, 11, 12, 13, 14, 15, 17]), regs(&[10]));
        assert_eq!(syscall("ecall"), all);
        assert_eq!(syscall("li a7, 64\nmv a7, a0\necall"), all);
        assert_eq!(syscall("li a7, 500\necall"), all);
    }

    #[test]
    fn f32_results_are_nan_boxed() {
        let p = code("flw ft0, 4(a0)\nfmv.w.x ft1, a1").unwrap();
        let ops = &p.blocks[0].ops;
        assert_eq!(
            ops[1],
            Op::Mov {
                dst: Reg(33),
                src: Value::Imm(u32::MAX)
            }
        );
        assert_eq!(
            ops[3],
            Op::Mov {
                dst: Reg(35),
                src: Value::Imm(u32::MAX)
            }
        );
    }

    #[test]
    fn f32_inputs_check_nan_boxing_only_where_a_double_was_written() {
        let selects = |src| {
            code(src).unwrap().blocks[0]
                .ops
                .iter()
                .filter(|o| matches!(o, Op::Select { .. }))
                .count()
        };
        assert_eq!(selects("flw ft0, 0(a0)\nfadd.s ft1, ft0, ft2"), 0);
        assert_eq!(selects("fadd.s ft1, ft0, ft2\nfld ft0, 0(a0)"), 1);
        assert_eq!(selects("fadd.s ft1, ft0, ft0\nfcvt.d.w ft0, a0"), 1);
        assert_eq!(selects("fmv.x.w a0, ft0\nfld ft0, 0(a0)"), 0);
    }

    #[test]
    fn float_errors() {
        for (src, needle) in [
            ("fadd.d fa0, fa1, a2", "expected a float register"),
            ("fadd.d fa0, fa1, fa2, up", "expected a rounding mode"),
            ("fmin.d fa0, fa1", "takes 3 operands"),
        ] {
            let err = code(src).unwrap_err();
            assert!(err.message.contains(needle), "{src}: {}", err.message);
        }
    }

    #[test]
    fn prelude_links_what_is_called() {
        let p = code("main: call memset\nret").unwrap();
        let labels: Vec<&str> = p.labels.iter().map(|(_, name)| name.as_str()).collect();
        assert_eq!(labels[..2], ["main", "memset"]);
        assert!(p.blocks.iter().any(|b| b.term == Terminator::EndOfText));
        assert!(p.sources.iter().any(|s| s.text.starts_with("prelude: ")));
        assert_eq!(code("main: ret").unwrap().labels.len(), 1);
        assert!(code("main: call __lasm_divu64").is_err());
    }

    #[test]
    fn prelude_libm_follows_the_float_abi() {
        let soft = code("main: call sqrt\nret").unwrap();
        let hard = code("main: fmv.d fa0, fa1\ncall sqrt\nret").unwrap();
        let attribute = code(".attribute 5, \"rv32i2p1_f2p2_d2p2\"\nmain: call sqrt\nret").unwrap();
        let sqrt = |p: &lasm_ir::Program| {
            p.sources
                .iter()
                .filter(|s| s.text.starts_with("prelude: ") && s.text != "prelude: end of .text")
                .map(|s| s.text.clone())
                .collect::<Vec<_>>()
        };
        assert_eq!(sqrt(&hard), ["prelude: fsqrt.d fa0, fa0", "prelude: ret"]);
        assert_eq!(sqrt(&attribute), sqrt(&hard));
        assert_eq!(sqrt(&soft)[0], "prelude: fmvp.d.x ft0, a0, a1");
        let forced = |src, abi| crate::compile_with(src, Some(abi)).unwrap();
        assert_eq!(
            sqrt(&forced("main: call sqrt\nret", crate::FloatAbi::Double)),
            sqrt(&hard)
        );
        assert_eq!(
            sqrt(&forced(
                "main: fmv.d fa0, fa1\ncall sqrt\nret",
                crate::FloatAbi::Soft
            )),
            sqrt(&soft)
        );
    }

    #[test]
    fn prelude_divides_with_wide_ops() {
        let p = code("main: call __divdi3\nret").unwrap();
        let wide = p
            .blocks
            .iter()
            .flat_map(|b| &b.ops)
            .find_map(|op| match op {
                Op::Wide { op, args, .. } => Some((*op, args.clone())),
                _ => None,
            });
        let (op, args) = wide.unwrap();
        assert_eq!(op, lasm_ir::WideOp::DivS);
        assert_eq!(args[6], Value::Imm(64));
        assert_eq!(args[2], args[3]);
    }

    #[test]
    fn csr_errors() {
        for (src, needle) in [
            ("csrw cycle, a0", "read-only"),
            ("csrr a0, mstatus", "unknown CSR `mstatus`"),
            ("csrr a0, 0x300", "not supported"),
            ("amoadd.w a0, a1, 4(a2)", "no offset"),
            ("c.frob a0", "unknown instruction `c.frob`"),
        ] {
            let err = code(src).unwrap_err();
            assert!(err.message.contains(needle), "{src}: {}", err.message);
        }
        assert!(code("csrrs a0, cycle, zero").is_ok());
    }

    #[test]
    fn compressed_expands_to_base() {
        assert_eq!(
            code("c.addi a0, 3").unwrap().blocks,
            code("addi a0, a0, 3").unwrap().blocks
        );
        assert_eq!(
            code("c.addi16sp sp, -16").unwrap().blocks,
            code("addi sp, sp, -16").unwrap().blocks
        );
        assert_eq!(
            code("c.lwsp a0, 4(sp)").unwrap().blocks,
            code("lw a0, 4(sp)").unwrap().blocks
        );
    }
}

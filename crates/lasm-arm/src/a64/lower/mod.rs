mod atomic;
pub(crate) mod copy;
pub(crate) mod data;
pub(crate) mod extension;
pub(crate) mod flags;
pub(crate) mod float;
pub(crate) mod instr;
pub(crate) mod labels;
pub(crate) mod layout;
pub(crate) mod neon;
pub(crate) mod ops;
mod pointers;
mod prelude;
mod saturate;
mod sign;
pub(crate) mod status;
pub(crate) mod sve;
mod syscalls;
mod tags;
mod vector;

use std::collections::{HashMap, HashSet};

use lasm_asm::blocks::BlockBuilder;
use lasm_asm::data::{bss_directive, data_directive, text_directive};
use lasm_asm::labels::resolve_local_labels;
use lasm_asm::or_next;
use lasm_asm::prelude::locate;
use lasm_asm::sections::{Section, Sections};
use lasm_ir::{
    Access, Addr, Arch, Block, DATA_BASE, Diagnostic, Op, Program, Reg, Rewrites, Slot, SlotKind,
    Source, TEXT_BASE, Terminator, Value, source_text,
};

use crate::a64::parser::{Arg, Expr, Instruction, Item, ItemKind};
use crate::common::Isa;
use data::DIALECT;
use extension::plain;
use flags::Fusion;
use labels::{instruction_symbols, taken};
use layout::{common, is_alias, layout, native_directive, synchronizes};
use ops::Lowerer;
use pointers::Signs;
use prelude::link_prelude;
use syscalls::narrow_syscalls;

// Slot layout. It is fixed from the first phase so that adding SIMD later renumbers nothing.
/// `x0`–`x30` take two slots each, low word first: `xN` is slots `2N` and `2N + 1`.
pub(crate) const fn xlo(n: u8) -> Reg {
    Reg(2 * n as u16)
}
pub(crate) const X8: u16 = 16;
pub(crate) const X30: u16 = 60;
pub(crate) const SP: u16 = 62;
/// N, Z, C and V, each 0 or 1.
pub(crate) const NZCV: u16 = 64;
/// Copies of a flag producer's operands and result that a later reader in the block compares.
pub(crate) const SAVED: u16 = 68;
/// The runtime's float control word, and the exceptions raised so far in its order with QC.
pub(crate) const FPCR: u16 = 74;
pub(crate) const FPSR: u16 = 75;
pub(crate) const VECTORS: u16 = 76;
pub(crate) const FIRST_TEMP: u16 = VECTORS + 32 * 4;
pub(crate) const LAST_TEMP: u16 = 255;

// The parser reads a name starting with `.` as a directive, so no source can write this.
pub(crate) const END_OF_TEXT: &str = ".end_of_text";

/// `native` puts .text in the data image, laid out as an assembler would. `vector` is the bytes of
/// an SVE vector.
pub fn lower(
    items: Vec<Item>,
    src: &str,
    isa: Isa,
    native: bool,
    vector: u32,
) -> Result<Program, Vec<Diagnostic>> {
    let one = |d: Diagnostic| vec![d];
    let mut problems = Vec::new();
    let user = items.len();
    let items = link_prelude(items, isa);
    let items = &resolve_local_labels(items, instruction_symbols).map_err(one)?;
    let sizes = native.then(|| crate::a32::native::sizes(items, user));
    let (mut layout, early) = layout(items, isa, sizes.as_deref());
    let plan = match native {
        true if isa == Isa::A64 => crate::a64::native::plan(&items[..user]),
        true => crate::a32::native::plan(&items[..user]),
        false => Default::default(),
    };
    let code: HashSet<Addr> = match native {
        true => (items.iter().zip(&layout.addresses))
            .filter(|(item, _)| matches!(item.kind, ItemKind::Instr(_)))
            .map(|(_, at)| *at)
            .collect(),
        false => HashSet::new(),
    };
    let (mut landings, computed) =
        crate::a32::native::reached(&plan, &items[..user], &|i| layout.addresses[i]);
    landings.retain(|at| code.contains(at));
    let open = plan.open || computed.iter().any(|at| code.contains(at));
    if native {
        landings.extend(offsets(items, &layout.symbols).filter(|at| code.contains(at)));
        if plan.rewrites {
            // Return addresses with the Thumb bit set don't show that the code there is entered.
            let enters = |i: &Instruction| {
                synchronizes(i, isa) || isa == Isa::A32 && crate::a32::is_call(&i.mnemonic)
            };
            for (item, &at) in items[..user].iter().zip(&layout.addresses[1..]) {
                if matches!(&item.kind, ItemKind::Instr(i) if enters(i)) {
                    landings.push(at);
                }
            }
        }
        layout.block_starts.extend(&landings);
    }
    let layout = layout;
    let image = native.then(|| {
        let user = user.min(items.len());
        crate::encode::Image::new(items, user, isa, &plan, &layout.symbols, &layout.addresses)
    });
    let mut stubs = Vec::new();
    let mut blocks_inside = Vec::new();
    let mut falls = false;
    problems.extend(early.into_iter().map(locate));
    let mut data = Vec::new();
    let mut bss_size = 0;
    let mut sections = Sections::new();
    let mut pc = TEXT_BASE;
    let mut text_start = None;
    let resolve = |e: &Expr| -> Result<i64, String> {
        let addr = |name: &String| {
            layout
                .symbols
                .get(name)
                .copied()
                .ok_or_else(|| format!("undefined symbol `{name}`"))
        };
        let mut value = e.offset;
        if let Some(sym) = &e.sym {
            value = value.wrapping_add(addr(sym)? as i64);
        }
        if let Some(minus) = &e.minus {
            value = value.wrapping_sub(addr(minus)? as i64);
        }
        // A32 addresses are 32 bits, so a difference of them wraps.
        if isa == Isa::A32 && e.sym.is_some() && e.minus.is_some() {
            value = value as i32 as i64;
        }
        Ok(value >> e.shift)
    };
    let mut builder = BlockBuilder::default();
    let (user_lines, prelude_lines): (Vec<&str>, Vec<&str>) =
        (src.lines().collect(), prelude::text(isa).lines().collect());
    let mut sources = Vec::new();
    let mut labels = Vec::new();
    let mut fusion: Option<Fusion> = None;
    let interworks = isa == Isa::A32
        && (items[..user.min(items.len())].iter())
            .any(|i| crate::a32::sets_thumb(&i.kind) == Some(true));
    // Code the program writes may ask what earlier instructions raised.
    let tracks = plan.rewrites || status::tracks(items);
    let signs = match isa {
        Isa::A64 => pointers::signs(items),
        Isa::A32 => Default::default(),
    };
    let tagged = isa == Isa::A64 && tags::uses(items);
    let scalable = isa == Isa::A64 && sve::uses(items);
    // Code the program writes may use SVE where the source doesn't.
    let wide = vector > sve::SHORT.into() && (scalable || plan.rewrites);
    let interprets = wide && (vector > sve::LONG.into() || sve::resizes(items));
    let long = wide && !interprets;
    let thread = isa == Isa::A64 && status::sets_thread(items, plan.rewrites);
    let scalable = scalable || wide || thread;
    // SME's own memory comes last, 16-aligned.
    let za = (isa == Isa::A64 && sve::uses_za(items)).then(|| (layout.end + 15) & !15);
    let (sees_ge, sees_q) = match isa {
        Isa::A32 if plan.rewrites => (true, true),
        Isa::A32 => crate::a32::dsp::sees(items),
        Isa::A64 => (false, false),
    };
    let odd_links = !plan.inline_data.is_empty() && interworks;
    let mut thumb = false;

    // Prelude data the program writes comes after its code.
    let mut read_only = 0;

    for (index, item) in items.iter().enumerate() {
        if sections.current != Section::Data {
            read_only = data.len();
        }
        if or_next!(problems, sections.apply(item).map_err(locate)) {
            continue;
        }
        let section = sections.current;
        if native && section == Section::Text {
            pc = DATA_BASE + data.len() as Addr;
            text_start.get_or_insert(pc);
        }
        let bytes = sizes.as_ref().map_or(4, |s| s[index]);
        // The prelude is A32 code, whatever the program ends in.
        thumb = index < user && crate::a32::sets_thumb(&item.kind).unwrap_or(thumb);
        match &item.kind {
            ItemKind::Label(name) => {
                if section == Section::Text && layout.block_starts.contains(&pc) {
                    labels.push((pc, shown_label(name)));
                }
            }
            _ if section == Section::Drop => {}
            ItemKind::Directive { name, .. } if is_alias(name) => {}
            ItemKind::Directive { name, args } => {
                if let Some((_, _, end)) =
                    or_next!(problems, common(item, name, args, bss_size).map_err(locate))
                {
                    bss_size = end;
                    continue;
                }
                match section {
                    Section::Text if native => {
                        let from = data.len();
                        let done = native_directive(item, name, args, &mut data, bytes, &resolve);
                        or_next!(problems, done.map_err(locate));
                        if let Some(image) = &image
                            && crate::a32::native::is_align(name)
                        {
                            data[from..].copy_from_slice(&image.padding(args, bytes, thumb));
                        }
                        if crate::a32::native::is_data(name) {
                            if falls {
                                let message = "ran into data in .text".to_string();
                                builder.split(pc);
                                builder.push(
                                    pc,
                                    vec![Op::Trap(message)],
                                    Some(Terminator::EndOfText),
                                );
                                fusion = None;
                            }
                            falls = false;
                        } else if bytes > 0
                            && code.contains(&(pc + bytes))
                            && (open || layout.block_starts.contains(&pc))
                        {
                            builder.split(pc);
                            builder.push(pc, Vec::new(), Some(Terminator::Next(pc + bytes)));
                            fusion = None;
                        }
                    }
                    Section::Text => or_next!(
                        problems,
                        text_directive(&DIALECT, item, name).map_err(locate)
                    ),
                    Section::Data | Section::Rodata => {
                        let done = data_directive(&DIALECT, item, name, args, &mut data, &resolve);
                        or_next!(problems, done.map_err(locate))
                    }
                    Section::Bss => {
                        let end = bss_directive(&DIALECT, item, name, args, bss_size as u64);
                        bss_size = or_next!(problems, end.map_err(locate)) as u32
                    }
                    Section::Drop => {}
                }
            }
            ItemKind::Instr(instr @ Instruction { mnemonic, operands }) => {
                if section != Section::Text {
                    let d = Diagnostic::new(item.line, item.col, "instructions belong in .text");
                    problems.push(locate(d));
                    pc += 4;
                    continue;
                }
                if layout.block_starts.contains(&pc) {
                    builder.split(pc);
                    fusion = None;
                }
                let make = |fusion| {
                    let mut lowerer = Lowerer::new(item, pc, &layout.symbols, fusion);
                    lowerer.isa = isa;
                    lowerer.thumb = thumb;
                    lowerer.interworks = interworks;
                    lowerer.odd_links = odd_links;
                    lowerer.rewrites = plan.rewrites;
                    lowerer.tracks = tracks;
                    lowerer.za = za.unwrap_or(0);
                    if long {
                        (lowerer.vector, lowerer.span) = (sve::LONG, sve::LONG);
                    }
                    lowerer.interprets = interprets;
                    lowerer.tagged = tagged;
                    lowerer.sees_ge = sees_ge;
                    lowerer.sees_q = sees_q;
                    lowerer.thread = thread;
                    lowerer.signs = signs;
                    lowerer.next = pc + bytes;
                    lowerer.pool = (image.as_ref().filter(|_| plan.rewrites))
                        .and_then(|image| image.pool(index));
                    // The data after such a call starts at `lr`, with the Thumb bit as on hardware.
                    let odd = thumb && (plan.rewrites || plan.inline_data.contains(&index));
                    lowerer.link = lowerer.next | u32::from(odd);
                    // The prelude's functions stand in for a library with streaming versions.
                    if za.is_some() && index < user {
                        lowerer.check_mode(instr);
                    }
                    let mut lowered = match isa {
                        Isa::A64 if signs == Signs::Nothing => lowerer.instr(mnemonic, operands),
                        Isa::A64 => lowerer
                            .check_pointers(mnemonic, operands)
                            .and_then(|()| lowerer.instr(mnemonic, operands)),
                        Isa::A32 => lowerer.a32(mnemonic, operands),
                    };
                    lowerer.clear_uppers(operands);
                    lowerer.check_stack(operands);
                    if tagged {
                        lowerer.check_tags(mnemonic, operands);
                    }
                    // The runtime looks up what a jump through a register leads to.
                    if plan.rewrites && matches!(lowered, Ok(None)) && synchronizes(instr, isa) {
                        let base = lowerer.value_reg(Value::Imm(lowerer.next));
                        lowered = Ok(Some(Terminator::JumpIndirect {
                            base,
                            offset: 0,
                            link: None,
                        }));
                    }
                    (lowerer, lowered)
                };
                if open
                    && !layout.block_starts.contains(&pc)
                    && let (lowerer, Ok(term)) = make(None)
                {
                    blocks_inside.extend(lowerer.extra);
                    let mut ops = lowerer.ops;
                    ops.insert(0, Op::Source(sources.len() as u32));
                    stubs.push(Block {
                        addr: pc,
                        ops,
                        term: term.unwrap_or(Terminator::Next(pc + bytes)),
                    });
                }
                if let Some(image) = &image {
                    let code = image.instruction(instr, index, pc, bytes, thumb);
                    data.extend(code.unwrap_or_else(|message| {
                        problems.push(locate(Diagnostic::new(item.line, item.col, message)));
                        vec![0; bytes as usize]
                    }));
                }
                let (mut lowerer, lowered) = make(fusion.take());
                let (mut ops, term) = match lowered {
                    Ok(term) => (std::mem::take(&mut lowerer.ops), term),
                    Err(d) => {
                        let labels = &items[..user.min(items.len())];
                        problems.push(lasm_asm::near::suggest_label(locate(d), labels));
                        pc += bytes;
                        continue;
                    }
                };
                blocks_inside.extend(lowerer.extra.take());
                fusion = lowerer.fusion_after(&ops);
                let access: Option<Access> = lowerer.access;
                ops.insert(0, Op::Source(sources.len() as u32));
                let (line, text) = match (index < user, item.line) {
                    (_, 0) => (0, "prelude: end of .text".to_string()),
                    (true, line) => {
                        let text = user_lines.get(line as usize - 1).copied().unwrap_or("");
                        (line, source_text(text))
                    }
                    (false, line) => {
                        let line = line - lasm_asm::prelude::PRELUDE_LINE;
                        let text = prelude_lines.get(line as usize - 1).copied().unwrap_or("");
                        (0, format!("prelude: {}", source_text(text)))
                    }
                };
                let (call, note) = match isa {
                    Isa::A64 => (
                        matches!(plain(mnemonic), "bl" | "blr"),
                        crate::a64::describe::describe(mnemonic, operands),
                    ),
                    Isa::A32 => (crate::a32::is_call(mnemonic), None),
                };
                sources.push(Source {
                    addr: pc,
                    end: pc + bytes,
                    line,
                    text,
                    note,
                    access,
                    call,
                });
                falls = call || matches!(term, None | Some(Terminator::Branch { .. }));
                builder.push(pc, ops, term);
                pc += bytes;
            }
        }
    }
    if !problems.is_empty() {
        return Err(lasm_asm::tidy(problems));
    }
    builder.finish(pc);
    builder.blocks.append(&mut blocks_inside);
    let mut taken = {
        let is_code = |at| {
            if native {
                code.contains(&at)
            } else {
                at >= TEXT_BASE
            }
        };
        taken(items, &layout.symbols, isa, &is_code)
    };
    let copies = if plan.reads.is_empty() {
        Vec::new()
    } else {
        let place = |index: usize| {
            let bytes = sizes.as_ref().map_or(4, |s| s[index]);
            let pool = image.as_ref().and_then(|image| image.pool(index));
            (layout.addresses[index], bytes, pool)
        };
        crate::reads::copies(
            &items[..user],
            isa,
            plan.rewrites,
            &layout.symbols,
            &place,
            &taken,
        )
    };
    if native {
        let starts: HashSet<Addr> = builder.blocks.iter().map(|b| b.addr).collect();
        stubs.retain(|b| !starts.contains(&b.addr));
        taken.extend(landings);
        taken.extend(stubs.iter().map(|b| b.addr));
        if open {
            taken.extend(starts.iter().filter(|at| code.contains(at)));
        }
        taken.sort_unstable();
        taken.dedup();
        builder.blocks.append(&mut stubs);
    }
    for block in &mut builder.blocks {
        narrow_syscalls(block, isa);
    }

    let entry = ["_start", "main"]
        .iter()
        .find_map(|name| layout.symbols.get(*name).copied())
        .or_else(|| sources.first().map(|s: &Source| s.addr))
        .unwrap_or(TEXT_BASE);
    let mut data_labels = lasm_asm::data::data_labels(&layout.symbols);
    data_labels.retain(|(at, name)| !layout.block_starts.contains(at) && !name.contains("#pool"));
    // The kernel maps .text read-only.
    if sections.current != Section::Data {
        read_only = data.len();
    }
    let end = DATA_BASE + data.len() as Addr;
    let rodata = text_start.map_or(0..0, |start| start..DATA_BASE + read_only as Addr);
    if let Some(za) = za {
        bss_size = za + sve::hidden(vector) - end;
    }
    Ok(Program {
        arch: match isa {
            Isa::A64 => Arch::Aarch64,
            Isa::A32 => Arch::Arm,
        },
        entry,
        data,
        bss_size,
        rodata,
        protects: match isa {
            Isa::A64 => lasm_ir::protects(&builder.blocks, xlo(8), xlo(2), &[222, 226]),
            Isa::A32 => lasm_ir::protects(&builder.blocks, xlo(7), xlo(2), &[192, 125]),
        },
        blocks: builder.blocks,
        slots: slots(isa, scalable, long),
        sources,
        labels,
        taken,
        data_labels,
        exit: xlo(0),
        copies,
        rewrites: plan.rewrites.then(|| Rewrites {
            state: state(isa, scalable, long),
            odd: odd_code(&items[..user], &layout.addresses),
        }),
        za,
        flags: None,
        vector: wide.then_some(vector),
        resizes: interprets,
    })
}

/// The registers an instruction may read: all but what one leaves for the next in its block.
fn state(isa: Isa, scalable: bool, long: bool) -> Vec<Reg> {
    let kept = match isa {
        Isa::A64 => (0..NZCV).collect::<Vec<u16>>(),
        Isa::A32 => {
            let core = (0..15).map(|n| 2 * n);
            core.chain([
                crate::a32::vfp::FPSCR,
                crate::a32::dsp::GREATER,
                crate::a32::dsp::STICKY,
                SP,
            ])
            .collect()
        }
    };
    (kept.into_iter())
        .chain(NZCV..SAVED)
        .chain(FPCR..FIRST_TEMP)
        .chain((sve::PREDICATES..sve::SLOTS).filter(|_| scalable))
        .chain((sve::UPPER..sve::MORE_TEMPS).filter(|_| long))
        .map(Reg)
        .collect()
}

/// Where the Thumb code is.
fn odd_code(items: &[Item], addresses: &[Addr]) -> Vec<std::ops::Range<Addr>> {
    let mut out: Vec<std::ops::Range<Addr>> = Vec::new();
    let mut thumb = false;
    for ((item, &from), &to) in items.iter().zip(addresses).zip(&addresses[1..]) {
        thumb = crate::a32::sets_thumb(&item.kind).unwrap_or(thumb);
        if !thumb || from >= to {
            continue;
        }
        match out.last_mut() {
            Some(last) if last.end == from => last.end = to,
            _ => out.push(from..to),
        }
    }
    out
}

// Addresses the source names as a label plus a number.
fn offsets<'a>(
    items: &'a [Item],
    symbols: &'a HashMap<String, Addr>,
) -> impl Iterator<Item = Addr> + 'a {
    items.iter().flat_map(move |item| {
        let named: Vec<(&String, i64)> = match &item.kind {
            ItemKind::Instr(i) => i.operands.iter().filter_map(labels::named).collect(),
            ItemKind::Directive { args, .. } => (args.iter())
                .filter_map(|a| match a {
                    Arg::Expr(e) if e.minus.is_none() => Some((e.sym.as_ref()?, e.offset)),
                    _ => None,
                })
                .collect(),
            ItemKind::Label(_) => Vec::new(),
        };
        (named.into_iter())
            .filter(|(_, offset)| *offset != 0)
            .filter_map(|(name, offset)| Some(symbols.get(name)?.wrapping_add(offset as u32) & !1))
    })
}

/// `scalable` adds what only SVE and SME have, and `tpidr_el0`.
pub(crate) fn slots(isa: Isa, scalable: bool, long: bool) -> Vec<Slot> {
    if isa == Isa::A32 {
        return crate::a32::slots();
    }
    let register = |name: String, role| Slot {
        name,
        kind: SlotKind::Register,
        role,
    };
    let roles = |n: u8| -> Option<&'static str> {
        Some(match n {
            0 => "return value / 1st argument",
            1 => "2nd argument",
            2 => "3rd argument",
            3 => "4th argument",
            4 => "5th argument",
            5 => "6th argument",
            6 => "7th argument",
            7 => "8th argument",
            8 => "syscall number",
            29 => "frame pointer",
            30 => "return address",
            _ => return None,
        })
    };
    let mut slots = Vec::with_capacity(256);
    for n in 0..31u8 {
        slots.push(register(format!("x{n}"), roles(n)));
        slots.push(register(format!("x{n}_hi"), None));
    }
    slots.push(register("sp".into(), Some("stack")));
    slots.push(register("sp_hi".into(), None));
    for name in ["n", "z", "c", "v"] {
        slots.push(register(name.into(), None));
    }
    for name in [
        "cmp_a", "cmp_a_hi", "cmp_b", "cmp_b_hi", "cmp_r", "cmp_r_hi",
    ] {
        slots.push(register(name.into(), None));
    }
    debug_assert_eq!(slots.len(), FPCR as usize);
    slots.push(register("fpcr".into(), None));
    slots.push(register("fpsr".into(), None));
    for v in 0..32 {
        for w in 0..4 {
            slots.push(register(format!("v{v}_{w}"), None));
        }
    }
    debug_assert_eq!(slots.len(), FIRST_TEMP as usize);
    let temp = |n: u16| Slot {
        name: format!("t{n}"),
        kind: SlotKind::Temp,
        role: None,
    };
    slots.extend((FIRST_TEMP..=LAST_TEMP).map(temp));
    if scalable {
        // The runtime keeps its own between these and the temps.
        for n in slots.len() as u16..sve::PREDICATES {
            slots.push(register(format!("r{n}"), None));
        }
        slots.extend((0..16).map(|n| register(format!("p{n}"), None)));
        for name in ["ffr", "svcr", "tpidr2", "tpidr2_hi", "tpidr", "tpidr_hi"] {
            slots.push(register(name.into(), None));
        }
        debug_assert_eq!(slots.len(), sve::SLOTS as usize);
    }
    if long {
        for n in slots.len() as u16..sve::UPPER {
            slots.push(register(format!("r{n}"), None));
        }
        for v in 0..32 {
            slots.extend((4..8).map(|w| register(format!("v{v}_{w}"), None)));
        }
        slots.extend((sve::MORE_TEMPS..sve::LONG_SLOTS).map(temp));
    }
    slots
}

fn shown_label(name: &str) -> String {
    name.split_once('#').map_or(name, |(n, _)| n).to_string()
}

pub(crate) fn ignored(items: &[Item]) -> usize {
    DIALECT.ignored_in(items)
}

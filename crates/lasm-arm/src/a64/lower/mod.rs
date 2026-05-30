mod atomic;
pub(crate) mod data;
pub(crate) mod flags;
pub(crate) mod float;
pub(crate) mod instr;
mod labels;
pub(crate) mod layout;
pub(crate) mod neon;
pub(crate) mod ops;
mod prelude;
mod saturate;
mod syscalls;
mod vector;

use lasm_asm::blocks::BlockBuilder;
use lasm_asm::data::{bss_directive, data_directive, text_directive};
use lasm_asm::labels::resolve_local_labels;
use lasm_asm::or_next;
use lasm_asm::prelude::locate;
use lasm_asm::sections::{Section, Sections};
use lasm_ir::{
    Access, Arch, Diagnostic, Op, Program, Reg, Slot, SlotKind, Source, TEXT_BASE, source_text,
};

use crate::a64::parser::{Expr, Instruction, Item, ItemKind};
use crate::common::Isa;
use data::DIALECT;
use flags::Fusion;
use labels::{instruction_symbols, taken};
use layout::{common, is_alias, layout};
use ops::Lowerer;
use prelude::link_prelude;
use syscalls::narrow_syscalls;

// Slot layout. It is fixed from the first phase so that adding SIMD later renumbers nothing.
/// `x0`–`x30` take two slots each, low word first: `xN` is slots `2N` and `2N + 1`.
pub(crate) const fn xlo(n: u8) -> Reg {
    Reg(2 * n)
}
pub(crate) const X8: u8 = 16;
pub(crate) const X30: u8 = 60;
pub(crate) const SP: u8 = 62;
/// N, Z, C and V, each 0 or 1.
pub(crate) const NZCV: u8 = 64;
/// Copies of a flag producer's operands and result that a later reader in the block compares.
pub(crate) const SAVED: u8 = 68;
pub(crate) const FPCR: u8 = 74;
pub(crate) const VECTORS: u8 = 76;
pub(crate) const FIRST_TEMP: u8 = VECTORS + 32 * 4;
pub(crate) const LAST_TEMP: u8 = 255;

// The parser reads a name starting with `.` as a directive, so no source can write this.
pub(crate) const END_OF_TEXT: &str = ".end_of_text";

pub fn lower(items: Vec<Item>, src: &str, isa: Isa) -> Result<Program, Vec<Diagnostic>> {
    let one = |d: Diagnostic| vec![d];
    let mut problems = Vec::new();
    let user = items.len();
    let items = link_prelude(items, isa);
    let items = &resolve_local_labels(items, instruction_symbols).map_err(one)?;
    let (layout, early) = layout(items, isa);
    problems.extend(early.into_iter().map(locate));
    let mut data = Vec::new();
    let mut bss_size = 0;
    let mut sections = Sections::new();
    let mut pc = TEXT_BASE;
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
    let mut thumb = false;

    for (index, item) in items.iter().enumerate() {
        if or_next!(problems, sections.apply(item).map_err(locate)) {
            continue;
        }
        let section = sections.current;
        // The prelude is A32 code, whatever the program ends in.
        thumb = index < user && crate::a32::sets_thumb(&item.kind).unwrap_or(thumb);
        match &item.kind {
            ItemKind::Label(name) => {
                if section == Section::Text {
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
            ItemKind::Instr(Instruction { mnemonic, operands }) => {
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
                let mut lowerer = Lowerer::new(item, pc, &layout.symbols, fusion.take());
                lowerer.isa = isa;
                lowerer.thumb = thumb;
                lowerer.interworks = interworks;
                let lowered = match isa {
                    Isa::A64 => lowerer.instr(mnemonic, operands),
                    Isa::A32 => lowerer.a32(mnemonic, operands),
                };
                let (mut ops, term) = match lowered {
                    Ok(term) => (std::mem::take(&mut lowerer.ops), term),
                    Err(d) => {
                        let labels = &items[..user.min(items.len())];
                        problems.push(lasm_asm::near::suggest_label(locate(d), labels));
                        pc += 4;
                        continue;
                    }
                };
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
                        matches!(mnemonic.as_str(), "bl" | "blr"),
                        crate::a64::describe::describe(mnemonic, operands),
                    ),
                    Isa::A32 => (crate::a32::is_call(mnemonic), None),
                };
                sources.push(Source {
                    addr: pc,
                    line,
                    text,
                    note,
                    access,
                    call,
                });
                builder.push(pc, ops, term);
                pc += 4;
            }
        }
    }
    if !problems.is_empty() {
        return Err(lasm_asm::tidy(problems));
    }
    builder.finish(pc);
    for block in &mut builder.blocks {
        narrow_syscalls(block, isa);
    }

    let entry = ["_start", "main"]
        .iter()
        .find_map(|name| layout.symbols.get(*name).copied())
        .unwrap_or(TEXT_BASE);
    Ok(Program {
        arch: match isa {
            Isa::A64 => Arch::Aarch64,
            Isa::A32 => Arch::Arm,
        },
        entry,
        data,
        bss_size,
        rodata: 0..0,
        blocks: builder.blocks,
        slots: slots(isa),
        sources,
        labels,
        taken: taken(items, &layout.symbols, isa),
        data_labels: lasm_asm::data::data_labels(&layout.symbols),
        exit: xlo(0),
        flags: None,
    })
}

pub(crate) fn slots(isa: Isa) -> Vec<Slot> {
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
    slots.extend((FIRST_TEMP..=LAST_TEMP).map(|n| Slot {
        name: format!("t{n}"),
        kind: SlotKind::Temp,
        role: None,
    }));
    slots
}

fn shown_label(name: &str) -> String {
    name.split_once('#').map_or(name, |(n, _)| n).to_string()
}

pub(crate) fn ignored(items: &[Item]) -> usize {
    DIALECT.ignored_in(items)
}

mod ctx;
mod data;
mod instr;
mod labels;
mod layout;
mod length;
mod prelude;
mod syscalls;

use std::collections::HashMap;

use lasm_asm::blocks::BlockBuilder;
use lasm_asm::data::{bss_directive, data_directive, text_directive};
use lasm_asm::labels::{dots, resolve_local_labels};
use lasm_asm::or_next;
use lasm_asm::prelude::locate;
use lasm_asm::sections::{Section, Sections};
use lasm_ir::{
    Access, Addr, Arch, BinOp, Diagnostic, Op, Program, Reg, Slot, SlotKind, Source, TEXT_BASE,
    Terminator, Value, source_text,
};

use crate::ext::{FIRST_TEMP, SHADOW_STACK};
use crate::parser::{ABI, Expr, FABI, Instruction, Item, ItemKind, Operand};

pub(crate) use ctx::Ctx;
use data::DIALECT;
pub(crate) use instr::lower_instr;
use labels::{instruction_symbols, taken};
use layout::{common, layout, value};
use prelude::{PRELUDE, link_prelude};
use syscalls::narrow_syscalls;

/// Where a program's own labels are, if they can be laid out.
pub(crate) fn label_addresses(items: Vec<Item>) -> Option<HashMap<String, Addr>> {
    let items = dots(items, instruction_symbols, &DIALECT);
    let items = resolve_local_labels(items, instruction_symbols).ok()?;
    Some(layout(&items).0.symbols)
}

pub fn lower(
    items: &[Item],
    src: &str,
    abi: Option<crate::FloatAbi>,
) -> Result<Program, Vec<Diagnostic>> {
    let one = |d: Diagnostic| vec![d];
    let mut problems = Vec::new();
    let items: Vec<Item> = items
        .iter()
        .map(crate::ext::expand_compressed)
        .collect::<Result<_, _>>()
        .map_err(one)?;
    let items = dots(items, instruction_symbols, &DIALECT);
    let user = items.len();
    let items = link_prelude(items, abi);
    let items = &resolve_local_labels(items, instruction_symbols).map_err(one)?;
    let (layout, early) = layout(items);
    problems.extend(early.into_iter().map(lasm_asm::prelude::locate));
    let fcsr = items.iter().any(touches_fcsr);
    let doubles = items
        .iter()
        .filter_map(crate::float::double_written)
        .fold(0, |mask, f| mask | 1 << f);
    let guards = crate::ext::uses_guards(items);
    let counts = items.iter().any(crate::ext::reads_count);
    let mut pending = 0;
    let mut data = Vec::new();
    let mut bss_size = 0;
    let mut sections = Sections::new();
    let resolve = |e: &Expr| value(&layout.symbols, e);
    let mut builder = BlockBuilder::default();
    let (user_lines, prelude_lines): (Vec<&str>, Vec<&str>) =
        (src.lines().collect(), PRELUDE.lines().collect());
    let mut sources = Vec::new();
    let mut labels = Vec::new();

    for (index, item) in items.iter().enumerate() {
        let (pc, next) = (layout.pcs[index], layout.pcs[index + 1]);
        if or_next!(problems, sections.apply(item).map_err(locate)) {
            continue;
        }
        let section = sections.current;
        match &item.kind {
            ItemKind::Label(name) => {
                if section == Section::Text {
                    labels.push((pc, shown_label(name)));
                }
            }
            _ if section == Section::Drop => {}
            ItemKind::Directive { name, args } => {
                if section == Section::Text && next > pc {
                    builder.pad(pc, labels.last().is_some_and(|&(at, _)| at == pc));
                }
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
            ItemKind::Instr(Instruction {
                mnemonic, operands, ..
            }) => {
                if section != Section::Text {
                    let d = Diagnostic::new(item.line, item.col, "instructions belong in .text");
                    problems.push(locate(d));
                    continue;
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
                    next,
                    fcsr,
                    doubles,
                    guards,
                };
                let access = operands
                    .iter()
                    .position(|o| matches!(o, Operand::Mem { .. }))
                    .and_then(|i| ctx.mem(operands, i).ok())
                    .map(|(base, offset)| Access {
                        base: Some(base),
                        index: None,
                        offset: offset.into(),
                    });
                let (mut ops, term) = match lower_instr(&ctx, mnemonic, operands) {
                    Ok(lowered) => lowered,
                    Err(d) => {
                        let labels = &items[..user.min(items.len())];
                        let d = lasm_asm::prelude::locate(d);
                        problems.push(lasm_asm::near::suggest_label(d, labels));
                        continue;
                    }
                };
                if guards {
                    ops.extend(crate::ext::leave(term.as_ref()));
                    if layout.block_starts.contains(&pc) && mnemonic != "lpad" {
                        ops.insert(0, crate::ext::arrive(index >= user));
                    }
                }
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
                        let line = line - lasm_asm::prelude::PRELUDE_LINE;
                        let text = prelude_lines.get(line as usize - 1).copied().unwrap_or("");
                        (0, format!("prelude: {}", source_text(text)))
                    }
                };
                let ra = Reg(1);
                let call = match term {
                    Some(Terminator::Jump(_)) => ops.iter().any(|o| o.writes().contains(&ra)),
                    Some(Terminator::JumpIndirect { link, .. }) => {
                        link.is_some_and(|(dst, _)| dst == ra)
                    }
                    _ => false,
                };
                sources.push(Source {
                    addr: pc,
                    end: next,
                    line,
                    text,
                    note: crate::describe::describe(mnemonic, operands),
                    access,
                    call,
                });
                builder.push(pc, ops, term);
            }
        }
    }
    if !problems.is_empty() {
        return Err(lasm_asm::tidy(problems));
    }
    if pending > 0 {
        builder.extend(crate::ext::count(pending));
    }
    builder.finish(layout.pcs[items.len()]);
    for block in &mut builder.blocks {
        narrow_syscalls(block);
    }

    // The shadow stack is the read-only part of memory, so only its own instructions write it.
    let mut rodata = 0..0;
    if guards {
        let end = lasm_ir::DATA_BASE + data.len() as Addr + bss_size;
        let base = end.next_multiple_of(16);
        bss_size += base - end + SHADOW_STACK;
        rodata = base..base + SHADOW_STACK;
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
        rodata,
        protects: lasm_ir::protects(&builder.blocks, Reg(17), Reg(12), &[222, 226]),
        blocks: builder.blocks,
        slots: slots(),
        sources,
        labels,
        taken: taken(items, &layout.symbols),
        data_labels: lasm_asm::data::data_labels(&layout.symbols),
        exit: Reg(10),
        copies: Vec::new(),
        rewrites: None,
        flags: None,
        vector: items.iter().any(crate::vector::uses_vectors).then_some(16),
        resizes: false,
        za: None,
    })
}

fn slots() -> Vec<Slot> {
    let register = |name: String| Slot {
        name,
        kind: SlotKind::Register,
        role: None,
    };
    let mut slots: Vec<Slot> = ABI.iter().map(|name| register(name.to_string())).collect();
    slots[1].role = Some("return address");
    slots[2].role = Some("stack");
    for (n, role) in [
        "return value / 1st argument",
        "2nd argument",
        "3rd argument",
        "4th argument",
        "5th argument",
        "6th argument",
    ]
    .into_iter()
    .enumerate()
    {
        slots[10 + n].role = Some(role);
    }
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
        role: None,
    }));
    slots.push(register("jvt".to_string()));
    slots.push(register("landing".to_string()));
    slots
}

// The parser reads a name starting with `.` as a directive, so no source can write this.
const END_OF_TEXT: &str = ".end_of_text";

// Programs that never read or set the float CSRs round to nearest and skip tracking exceptions.
fn touches_fcsr(item: &Item) -> bool {
    let ItemKind::Instr(Instruction {
        mnemonic, operands, ..
    }) = &item.kind
    else {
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

impl Ctx<'_> {}

#[cfg(test)]
mod tests;

pub(crate) fn ignored(items: &[Item]) -> usize {
    data::DIALECT.ignored_in(items)
}

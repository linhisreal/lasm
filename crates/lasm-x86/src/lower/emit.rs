use std::collections::HashSet;

use lasm_asm::blocks::BlockBuilder;
use lasm_asm::data::common;
use lasm_asm::data::data_directive;
use lasm_asm::or_next;
use lasm_asm::sections::{Section, Sections};
use lasm_ir::{
    Addr, Arch, BinOp, Block, DATA_BASE, Diagnostic, Op, Program, Reg, Source, TEXT_BASE,
    Terminator, Value,
};

use super::data::DIALECT;
use super::labels::taken;
use super::layout::Layout;
use super::{FIRST_TEMP, Instr, Lowerer, RAX, RDX, RSP, SAVED_FLAGS, resolve, slots};
use crate::avx512::{Evex, needs};
use crate::flags;
use crate::parser::{Expr, Instruction, Item, ItemKind, Operand, Segment, THREAD};

pub(crate) fn emit(
    items: &[Item],
    layout: &Layout,
    early: Vec<Diagnostic>,
    text: &dyn Fn(usize, u32) -> String,
    check_addresses: bool,
    debug: bool,
) -> Result<Program, Vec<Diagnostic>> {
    let mut problems = early;
    // A reader of a failed flag producer would re-read its bad operands, so it is skipped too.
    let mut failed = HashSet::new();
    let mut sources = Vec::new();
    let mut labels = Vec::new();
    let mut sections = Sections::new();
    let mut pc = TEXT_BASE;
    let mut data = Vec::new();
    let mut rodata = Vec::new();
    let mut builder = BlockBuilder::default();
    let mut proven = HashSet::new();
    let symbols = &layout.symbols;
    let plan = match flags::analyze(items) {
        Ok(plan) => plan,
        Err(d) => {
            problems.push(d);
            return Err(lasm_asm::tidy(problems));
        }
    };
    let uses = |name: &dyn Fn(&str) -> bool| {
        (items.iter())
            .any(|item| matches!(&item.kind, ItemKind::Instr(Instruction { mnemonic, .. }) if name(mnemonic)))
    };
    let mxcsr = uses(&|m| m.ends_with("mxcsr") || m.starts_with("fxrstor"));
    let direction = uses(&|m| matches!(m, "std" | "popf" | "popfq"));
    let adjust = uses(&flags::reads_every_flag);
    let prctl = (0..items.len()).any(|at| may_call_prctl(items, at));
    let moves_fs = prctl || uses(&|m| m == "wrfsbase");
    let moves_gs = prctl || uses(&|m| m == "wrgsbase");
    let wide = (items.iter()).any(|item| {
        matches!(&item.kind, ItemKind::Instr(i) if needs(&i.mnemonic, &i.decor, &i.operands))
    });
    let mut next_pc = TEXT_BASE;
    let pcs: Vec<Addr> = items
        .iter()
        .map(|item| {
            let pc = next_pc;
            if matches!(item.kind, ItemKind::Instr(Instruction { .. })) {
                next_pc += 4;
            }
            pc
        })
        .collect();

    for (index, item) in items.iter().enumerate() {
        if or_next!(problems, sections.apply(item)) {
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
                if or_next!(problems, common(item, name, args)).is_some() {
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
                or_next!(
                    problems,
                    data_directive(&DIALECT, item, name, args, out, &resolve)
                );
            }
            ItemKind::Instr(Instruction {
                mnemonic,
                size,
                src_size,
                operands,
                decor,
            }) => {
                if layout.block_starts.contains(&pc) {
                    builder.split(pc);
                    proven.clear();
                }
                if (plan.readers.get(&index)).is_some_and(|(producer, _)| failed.contains(producer))
                {
                    failed.insert(index);
                    pc += 4;
                    continue;
                }
                let tracked = debug && plan.producers.contains(&index);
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
                    save: plan.saves.contains(&index) || tracked,
                    stored: false,
                    snapshot: plan.snapshot.contains(&index)
                        || plan.saves.contains(&index)
                        || tracked,
                    mxcsr,
                    previous: plan.previous.get(&index).copied().flatten(),
                    extra: None,
                    trap: None,
                    check_addresses,
                    direction,
                    adjust,
                    prctl,
                    moves_fs,
                    moves_gs,
                    proven: std::mem::take(&mut proven),
                    pcs: &pcs,
                    retest: 0,
                    access: None,
                    wide,
                    evex: Evex::new(*decor),
                };
                let instr = Instr {
                    mnemonic,
                    size: *size,
                    src_size: *src_size,
                    operands,
                };
                let term = match lowerer.instr(&instr) {
                    Ok(term) => term,
                    Err(d) => {
                        problems.push(d);
                        failed.insert(index);
                        proven = HashSet::new();
                        pc += 4;
                        continue;
                    }
                };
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
                    access: lowerer.access,
                    call: mnemonic == "call",
                });
                builder.push(pc, ops, term);
                builder.blocks.extend(lowerer.extra);
                builder.blocks.extend(lowerer.trap);
                pc += 4;
            }
        }
    }
    if !problems.is_empty() {
        return Err(lasm_asm::tidy(problems));
    }
    builder.finish(pc);

    let mut image = data;
    image.resize(image.len().next_multiple_of(16), 0);
    image.extend(rodata);
    debug_assert_eq!(image.len(), layout.image_len);
    let mut first = Vec::new();
    // Linux starts `_start` 8 bytes below where `main` expects rsp, at a zero argc.
    if symbols.contains_key("_start") {
        first.push(Op::Bin {
            op: BinOp::Sub,
            dst: Reg(RSP),
            a: Value::Reg(Reg(RSP)),
            b: Value::Imm(8),
        });
    }
    // Code finds its thread-local variables through the pointer at the start of `%fs` to itself.
    if items.iter().any(reads_thread_pointer) {
        first.push(Op::Mov {
            dst: Reg(FIRST_TEMP),
            src: Value::Imm(layout.tls_base),
        });
        first.push(Op::Store {
            src: Value::Reg(Reg(FIRST_TEMP)),
            base: Reg(FIRST_TEMP),
            offset: 0,
            size: 4,
        });
    }
    let mut entry = (symbols.get("_start").or(symbols.get("main"))).map_or(TEXT_BASE, |&at| at);
    if !first.is_empty() {
        let stub = pc + 2;
        builder.blocks.push(Block {
            addr: stub,
            ops: first,
            term: Terminator::Jump(entry),
        });
        entry = stub;
    }
    let mut data_labels = lasm_asm::data::data_labels(symbols);
    data_labels.retain(|(_, name)| name != THREAD);
    Ok(Program {
        arch: Arch::X86_64,
        entry,
        rodata: layout.rodata_base..(DATA_BASE + layout.image_len as Addr),
        data: image,
        bss_size: layout.bss_size,
        // The last two are for `int 0x80`.
        protects: lasm_ir::protects(&builder.blocks, Reg(RAX), Reg(RDX), &[9, 10, 125, 192]),
        blocks: builder.blocks,
        slots: slots(wide),
        sources,
        labels,
        taken: taken(items, symbols),
        data_labels,
        exit: Reg(0),
        copies: Vec::new(),
        rewrites: None,
        flags: Some((Reg(SAVED_FLAGS), &["CF", "ZF", "SF", "OF", "PF"])),
        vector: wide.then_some(64),
        resizes: false,
        za: None,
    })
}

fn reads_thread_pointer(item: &Item) -> bool {
    let ItemKind::Instr(i) = &item.kind else {
        return false;
    };
    i.operands.iter().any(|o| match o {
        Operand::Mem(m) => {
            m.segment == Some(Segment::Fs)
                && m.base.is_none()
                && m.disp.sym.is_none()
                && m.disp.offset == 0
        }
        _ => false,
    })
}

// Whether the item is a `syscall` whose number is 158, `arch_prctl`, or can't be read off the lines
// before it.
fn may_call_prctl(items: &[Item], at: usize) -> bool {
    const READS: [&str; 4] = ["push", "test", "cmp", "nop"];
    const WRITES: [&str; 17] = [
        "mov", "movabs", "movzx", "movsx", "movsxd", "lea", "xor", "add", "sub", "and", "or",
        "shl", "shr", "sar", "inc", "dec", "pop",
    ];
    if !matches!(&items[at].kind, ItemKind::Instr(i) if i.mnemonic == "syscall") {
        return false;
    }
    for item in items[..at].iter().rev() {
        let i = match &item.kind {
            ItemKind::Instr(i) => i,
            ItemKind::Directive { .. } => continue,
            ItemKind::Label(_) => return true,
        };
        let full = |o: &Operand| matches!(o, Operand::Reg(r) if r.slot == RAX && r.size >= 4);
        match (i.mnemonic.as_str(), i.operands.as_slice()) {
            ("mov" | "movabs", [to, Operand::Imm(e)]) if full(to) => {
                return e.sym.is_some() || e.offset == 158;
            }
            ("xor", [to, from]) if full(from) && full(to) => return false,
            _ => {}
        }
        let keeps = match i.operands.first() {
            _ if READS.contains(&i.mnemonic.as_str()) => true,
            Some(Operand::Reg(to)) if to.slot == RAX => false,
            _ => WRITES.contains(&i.mnemonic.as_str()),
        };
        if !keeps {
            return true;
        }
    }
    true
}

use std::collections::HashSet;

use super::prelude::referenced_symbols;
use lasm_asm::blocks::BlockBuilder;
use lasm_asm::data::{data_directive, is_common};
use lasm_asm::labels::shown;
use lasm_asm::or_next;
use lasm_asm::place::Code;
use lasm_asm::prelude::watches_faults;
use lasm_asm::prelude::{Listing, locate};
use lasm_asm::sections::{Section, Sections};
use lasm_asm::threads;
use lasm_ir::{
    Addr, Arch, BinOp, Block, Diagnostic, Op, Program, Reg, Source, TEXT_BASE, Terminator, Value,
};

use super::data::DIALECT;
use super::labels::{asks, taken};
use super::layout::Layout;
use super::prelude::PRELUDE;
use super::{
    DIRECTION, END_OF_TEXT, FIRST_TEMP, Instr, Lowerer, RAX, RDX, RSP, SAVED_FLAGS, resolve, slots,
};
use crate::avx512::{Evex, needs};
use crate::flags::{self, Plan};
use crate::parser::{Instruction, Item, ItemKind, Operand, Segment, THREAD};

#[derive(Clone, Copy)]
pub(crate) struct Traits {
    pub(crate) mxcsr: bool,
    pub(crate) direction: bool,
    pub(crate) adjust: bool,
    // Whether a handler may look at the flags after a fault.
    pub(crate) faults: bool,
    pub(crate) prctl: bool,
    pub(crate) moves_fs: bool,
    pub(crate) moves_gs: bool,
    pub(crate) wide: bool,
}

impl Traits {
    fn new(items: &[Item], user: usize) -> Self {
        let uses = |name: &dyn Fn(&str) -> bool| {
            (items.iter()).any(|item| matches!(&item.kind, ItemKind::Instr(i) if name(&i.mnemonic)))
        };
        let wide = |i: &Instruction| needs(&i.mnemonic, &i.decor, &i.operands);
        let prctl = (0..items.len()).any(|at| may_call_prctl(items, at));
        let threads = threads::starts(items);
        let faults = watches_faults(&items[..user], |i| referenced_symbols(i, true));
        Traits {
            mxcsr: uses(&|m| m.ends_with("mxcsr") || m.starts_with("fxrstor")),
            direction: uses(&|m| matches!(m, "std" | "popf" | "popfq")),
            adjust: faults || uses(&flags::reads_every_flag),
            faults,
            prctl,
            moves_fs: prctl || threads || uses(&|m| m == "wrfsbase"),
            moves_gs: prctl || uses(&|m| m == "wrgsbase"),
            wide: (items.iter()).any(|item| matches!(&item.kind, ItemKind::Instr(i) if wide(i))),
        }
    }
}

pub(crate) struct Emitter<'a> {
    items: &'a [Item],
    user: usize,
    layout: &'a Layout,
    listing: Listing<'a>,
    traits: Traits,
    plan: Plan,
    check_addresses: bool,
    debug: bool,
    pub(super) problems: Vec<Diagnostic>,
    // A reader of a flag producer among these is skipped too, as it reads the same bad operands.
    failed: HashSet<usize>,
    proven: HashSet<u16>,
    data: Vec<u8>,
    rodata: Vec<u8>,
    code: Code,
    builder: BlockBuilder,
    sources: Vec<Source>,
    labels: Vec<(Addr, String)>,
}

impl<'a> Emitter<'a> {
    pub(crate) fn new(
        items: &'a [Item],
        user: usize,
        src: &'a str,
        layout: &'a Layout,
        plan: Plan,
        check_addresses: bool,
        debug: bool,
    ) -> Self {
        Emitter {
            items,
            user,
            layout,
            listing: Listing::new(src, &PRELUDE),
            traits: Traits::new(items, user),
            plan,
            check_addresses,
            debug,
            problems: Vec::new(),
            failed: HashSet::new(),
            proven: HashSet::new(),
            data: Vec::new(),
            rodata: Vec::new(),
            code: Code {
                start: layout.pcs[0],
                bytes: Vec::new(),
            },
            builder: BlockBuilder::default(),
            sources: Vec::new(),
            labels: Vec::new(),
        }
    }

    pub(crate) fn run(&mut self) {
        let mut sections = Sections::new();
        for (index, item) in self.items.iter().enumerate() {
            if or_next!(self.problems, sections.apply(item)) {
                continue;
            }
            let section = sections.current;
            let pc = self.layout.pcs[index];
            match &item.kind {
                ItemKind::Label(name) => {
                    if section == Section::Text {
                        self.labels.push((pc, shown(name).to_string()));
                    }
                }
                ItemKind::Directive { name, args } => {
                    let resolve = |e: &_| resolve(&self.layout.symbols, e);
                    if section == Section::Text && DIALECT.is_data(name) {
                        if self.builder.runs_into(pc) {
                            self.ran_into_data(index, item);
                        }
                        self.proven.clear();
                        let line = (item, name.as_str(), args.as_slice());
                        let done = self.code.directive(&DIALECT, pc, line, &resolve);
                        or_next!(self.problems, done);
                        continue;
                    }
                    if section == Section::Text && self.layout.pcs[index + 1] > pc {
                        let labelled = self.labels.last().is_some_and(|&(at, _)| at == pc);
                        self.builder.pad(pc, labelled);
                        self.proven.clear();
                    }
                    let out = match section {
                        _ if is_common(name) => continue,
                        Section::Data => &mut self.data,
                        Section::Rodata => &mut self.rodata,
                        _ => continue,
                    };
                    let done = data_directive(&DIALECT, item, name, args, out, &resolve);
                    or_next!(self.problems, done);
                }
                ItemKind::Instr(instr) => {
                    if let Err(problem) = self.instruction(index, item, instr) {
                        self.problems.push(problem);
                        self.failed.insert(index);
                        self.proven.clear();
                    }
                }
            }
        }
    }

    fn ran_into_data(&mut self, index: usize, item: &Item) {
        let (line, text) = self.listing.line(item.line);
        let source = Op::Source(self.sources.len() as u32);
        let trap = Op::Trap("ran into data in .text".to_string());
        let pc = self.layout.pcs[index];
        self.sources.push(Source {
            addr: pc,
            end: self.layout.pcs[index + 1],
            line,
            text,
            note: None,
            access: None,
            call: false,
            syncs: false,
        });
        self.builder
            .push(pc, vec![source, trap], Some(Terminator::EndOfText));
    }

    fn instruction(
        &mut self,
        index: usize,
        item: &'a Item,
        instr: &'a Instruction,
    ) -> Result<(), Diagnostic> {
        let (pc, next) = (self.layout.pcs[index], self.layout.pcs[index + 1]);
        let starts = self.layout.block_starts.contains(&pc);
        if starts {
            self.builder.split(pc);
            self.proven.clear();
        }
        let plan = &self.plan;
        let reads = plan.readers.get(&index).copied();
        if reads.is_some_and(|(producer, _)| self.failed.contains(&producer)) {
            self.failed.insert(index);
            return Ok(());
        }
        let save = plan.saves.contains(&index)
            || (self.debug || self.traits.faults) && plan.producers.contains(&index);
        let mut lowerer = Lowerer {
            item,
            pc,
            next,
            symbols: &self.layout.symbols,
            program: self.traits,
            tls_base: self.layout.tls_base,
            ops: Vec::new(),
            next_temp: FIRST_TEMP,
            items: self.items,
            pcs: &self.layout.pcs,
            reads,
            saved: plan.saved.contains(&index),
            save,
            stored: false,
            snapshot: save || plan.snapshot.contains(&index),
            previous: plan.previous.get(&index).copied().flatten(),
            extra: None,
            trap: None,
            check_addresses: self.check_addresses,
            proven: std::mem::take(&mut self.proven),
            retest: 0,
            access: None,
            evex: Evex::new(instr.decor),
        };
        let term = lowerer.instr(&Instr {
            mnemonic: &instr.mnemonic,
            size: instr.size,
            src_size: instr.src_size,
            operands: &instr.operands,
        })?;
        if term.is_none() {
            self.proven = lowerer.proven;
            for w in lowerer.ops.iter().flat_map(Op::writes) {
                self.proven.remove(&(w.0 & !1));
            }
        }
        let mut ops = lowerer.ops;
        if lowerer.save && !lowerer.stored {
            ops.push(Op::Mov {
                dst: Reg(SAVED_FLAGS),
                src: Value::Imm(0),
            });
        }
        // The test a flag reader repeats from the instruction right before it counts as that one's.
        let adjacent =
            reads.is_some_and(|(producer, _)| self.layout.pcs[producer + 1] == pc && !starts);
        let at = if adjacent { lowerer.retest } else { 0 };
        ops.insert(at, Op::Source(self.sources.len() as u32));
        let (line, text) = self.listing.line(item.line);
        self.sources.push(Source {
            addr: pc,
            end: next,
            line,
            text,
            note: crate::describe::describe(&instr.mnemonic, &instr.operands),
            access: lowerer.access,
            call: instr.mnemonic == "call",
            syncs: syncs(instr),
        });
        self.builder.push(pc, ops, term);
        self.builder.blocks.extend(lowerer.extra);
        self.builder.blocks.extend(lowerer.trap);
        Ok(())
    }

    fn prologue(&self) -> Vec<Op> {
        let mut ops = Vec::new();
        // Linux starts `_start` 8 bytes below where `main` expects rsp, at a zero argc.
        if self.layout.symbols.contains_key("_start") {
            ops.push(Op::Bin {
                op: BinOp::Sub,
                dst: Reg(RSP),
                a: Value::Reg(Reg(RSP)),
                b: Value::Imm(8),
            });
        }
        // Code finds its thread-local variables through the pointer at the start of `%fs` to itself.
        if self.items.iter().any(reads_thread_pointer) {
            let base = Reg(FIRST_TEMP);
            ops.push(Op::Mov {
                dst: base,
                src: Value::Imm(self.layout.tls_base),
            });
            ops.push(Op::Store {
                src: Value::Reg(base),
                base,
                offset: 0,
                size: 4,
            });
        }
        ops
    }

    pub(crate) fn finish(mut self) -> Result<Program, Vec<Diagnostic>> {
        let (items, layout) = (self.items, self.layout);
        if !self.problems.is_empty() {
            return Err(reported(self.problems, &items[..self.user]));
        }
        let end = layout.pcs[items.len()];
        self.builder.finish(end);

        let symbols = &layout.symbols;
        let mut entry = (lasm_asm::starts::ENTRIES.iter())
            .find_map(|name| symbols.get(*name).copied())
            .or_else(|| self.sources.first().map(|s| s.addr))
            .unwrap_or(TEXT_BASE);
        let ops = self.prologue();
        let mut blocks = self.builder.blocks;
        if !ops.is_empty() {
            let addr = end + 2;
            blocks.push(Block {
                addr,
                ops,
                term: Terminator::Jump(entry),
            });
            entry = addr;
        }
        let mut data = self.rodata;
        data.resize((layout.constants - lasm_ir::DATA_BASE) as usize, 0);
        data.extend(self.data);
        let mut rodata = 0..0;
        if layout.in_memory {
            self.code.append(end, &mut data);
            rodata = layout.pcs[0]..end;
        }
        debug_assert_eq!(data.len(), layout.image_len);
        let mut data_labels = lasm_asm::data::data_labels(symbols);
        data_labels.retain(|(at, name)| name != THREAD && !layout.block_starts.contains(at));
        let wide = self.traits.wide;
        Ok(Program {
            arch: Arch::X86_64,
            entry,
            rodata,
            constants: layout.constants,
            data,
            bss_size: layout.bss_size,
            // The last two are for `int 0x80`.
            protects: lasm_ir::protects(&blocks, Reg(RAX), Reg(RDX), &[9, 10, 125, 192]),
            faults: match self.traits.faults {
                true => (0..96)
                    .chain([102, SAVED_FLAGS, DIRECTION])
                    .map(Reg)
                    .collect(),
                false => Vec::new(),
            },
            blocks,
            slots: slots(wide),
            sources: self.sources,
            labels: self.labels,
            taken: taken(items, layout),
            data_labels,
            exit: Reg(0),
            copies: Vec::new(),
            odd: Vec::new(),
            rewrites: None,
            flags: Some((Reg(SAVED_FLAGS), &["CF", "ZF", "SF", "OF", "PF"])),
            vector: wide.then_some(64),
            resizes: false,
            za: None,
            threads: threads::starts(items),
            asks: asks(items),
            library: threads::library(items, &layout.pcs, |i| i.mnemonic == END_OF_TEXT),
        })
    }
}

pub(crate) fn reported(problems: Vec<Diagnostic>, user: &[Item]) -> Vec<Diagnostic> {
    let shown = lasm_asm::tidy(problems.into_iter().map(locate).collect());
    lasm_asm::near::suggest_labels(shown, user)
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

fn syncs(i: &Instruction) -> bool {
    // An exchange with memory locks it without a prefix, and AMX keeps its state outside the slots.
    let memory = || i.operands.iter().any(|o| matches!(o, Operand::Mem(_)));
    i.locked
        || i.mnemonic == "mfence"
        || i.mnemonic == "pause"
        || i.mnemonic.starts_with("xchg") && memory()
        || crate::tiles::handles(&i.mnemonic)
}

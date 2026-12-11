use std::collections::HashSet;

use lasm_asm::blocks::BlockBuilder;
use lasm_asm::data::{data_directive, is_common};
use lasm_asm::labels::shown;
use lasm_asm::or_next;
use lasm_asm::prelude::{Listing, locate};
use lasm_asm::sections::{Section, Sections};
use lasm_ir::{
    Addr, Arch, BinOp, Block, DATA_BASE, Diagnostic, Op, Program, Reg, Source, TEXT_BASE,
    Terminator, Value,
};

use super::data::DIALECT;
use super::labels::taken;
use super::layout::Layout;
use super::prelude::PRELUDE;
use super::{FIRST_TEMP, Instr, Lowerer, RAX, RDX, RSP, SAVED_FLAGS, resolve, slots};
use crate::avx512::{Evex, needs};
use crate::flags::{self, Plan};
use crate::parser::{Instruction, Item, ItemKind, Operand, Segment, THREAD};

/// What a program does anywhere that changes how each of its instructions is lowered.
#[derive(Clone, Copy)]
pub(crate) struct Traits {
    /// It reads or writes MXCSR.
    pub(crate) mxcsr: bool,
    /// It may set the direction flag.
    pub(crate) direction: bool,
    /// It reads the auxiliary carry flag.
    pub(crate) adjust: bool,
    /// It may call `arch_prctl`.
    pub(crate) prctl: bool,
    pub(crate) moves_fs: bool,
    pub(crate) moves_gs: bool,
    /// It has AVX-512 registers.
    pub(crate) wide: bool,
}

impl Traits {
    fn new(items: &[Item]) -> Self {
        let uses = |name: &dyn Fn(&str) -> bool| {
            (items.iter()).any(|item| matches!(&item.kind, ItemKind::Instr(i) if name(&i.mnemonic)))
        };
        let wide = |i: &Instruction| needs(&i.mnemonic, &i.decor, &i.operands);
        let prctl = (0..items.len()).any(|at| may_call_prctl(items, at));
        Traits {
            mxcsr: uses(&|m| m.ends_with("mxcsr") || m.starts_with("fxrstor")),
            direction: uses(&|m| matches!(m, "std" | "popf" | "popfq")),
            adjust: uses(&flags::reads_every_flag),
            prctl,
            moves_fs: prctl || uses(&|m| m == "wrfsbase"),
            moves_gs: prctl || uses(&|m| m == "wrgsbase"),
            wide: (items.iter()).any(|item| matches!(&item.kind, ItemKind::Instr(i) if wide(i))),
        }
    }
}

/// Lowers the items one after another into the blocks and data of a program.
pub(crate) struct Emitter<'a> {
    items: &'a [Item],
    /// How many items are the program's own; the prelude comes after them.
    user: usize,
    layout: &'a Layout,
    listing: Listing<'a>,
    traits: Traits,
    plan: Plan,
    check_addresses: bool,
    debug: bool,
    pub(super) problems: Vec<Diagnostic>,
    /// The instructions with a problem. A reader of a flag producer among them would read its bad
    /// operands again, so it is skipped too.
    failed: HashSet<usize>,
    /// The registers checked to hold an address below 4 GiB since they were last written.
    proven: HashSet<u16>,
    data: Vec<u8>,
    rodata: Vec<u8>,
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
            traits: Traits::new(items),
            plan,
            check_addresses,
            debug,
            problems: Vec::new(),
            failed: HashSet::new(),
            proven: HashSet::new(),
            data: Vec::new(),
            rodata: Vec::new(),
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
                    let resolve = |e: &_| resolve(&self.layout.symbols, e);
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
        let save = plan.saves.contains(&index) || self.debug && plan.producers.contains(&index);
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
        });
        self.builder.push(pc, ops, term);
        self.builder.blocks.extend(lowerer.extra);
        self.builder.blocks.extend(lowerer.trap);
        Ok(())
    }

    /// What has to run before the program does, for it to find memory as Linux leaves it.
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
        let named = symbols.get("_start").or(symbols.get("main"));
        let mut entry = named.copied().unwrap_or(TEXT_BASE);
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
        let mut data = self.data;
        data.resize(data.len().next_multiple_of(16), 0);
        data.extend(self.rodata);
        debug_assert_eq!(data.len(), layout.image_len);
        let mut data_labels = lasm_asm::data::data_labels(symbols);
        data_labels.retain(|(_, name)| name != THREAD);
        let wide = self.traits.wide;
        Ok(Program {
            arch: Arch::X86_64,
            entry,
            rodata: layout.rodata_base..(DATA_BASE + layout.image_len as Addr),
            data,
            bss_size: layout.bss_size,
            // The last two are for `int 0x80`.
            protects: lasm_ir::protects(&blocks, Reg(RAX), Reg(RDX), &[9, 10, 125, 192]),
            blocks,
            slots: slots(wide),
            sources: self.sources,
            labels: self.labels,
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
}

/// The problems as the build shows them, with labels of `user` that a name may have meant.
pub(crate) fn reported(problems: Vec<Diagnostic>, user: &[Item]) -> Vec<Diagnostic> {
    let shown = |d| lasm_asm::near::suggest_label(locate(d), user);
    lasm_asm::tidy(problems.into_iter().map(shown).collect())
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

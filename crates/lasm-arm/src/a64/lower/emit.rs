use std::collections::{HashMap, HashSet};

use super::slots::{FIRST_TEMP, FPCR, SAVED};
use lasm_asm::blocks::BlockBuilder;
use lasm_asm::image::Image;
use lasm_asm::labels::{is_alias, shown};
use lasm_asm::or_next;
use lasm_asm::prelude::{Listing, locate};
use lasm_asm::sections::{Section, Sections};
use lasm_asm::threads;
use lasm_ir::Reg;
use lasm_ir::{
    Addr, Arch, Block, DATA_BASE, Diagnostic, Op, Program, Rewrites, Source, TEXT_BASE, Terminator,
    Value,
};

use super::data::DIALECT;
use super::extension::plain;
use super::flags::Fusion;
use super::labels::{named, taken};
use super::layout::{Layout, asks, is_system_call, native_directive, synchronizes, value};
use super::ops::Lowerer;
use super::pointers::Signs;
use super::program::Traits;
use super::syscalls::narrow_syscalls;
use super::{END_OF_TEXT, prelude, slots, state, sve, xlo};
use crate::a32::native::{Plan, is_align, is_data, reached};
use crate::a32::sets_thumb;
use crate::a64::parser::{Arg, Instruction, Item, ItemKind};
use crate::common::Isa;
use crate::encode;

pub(super) struct Entered {
    code: HashSet<Addr>,
    pub(super) landings: Vec<Addr>,
    open: bool,
}

pub(super) struct Native<'a> {
    entered: Entered,
    sizes: Vec<u32>,
    encoded: encode::Image<'a>,
}

impl<'a> Native<'a> {
    pub(super) fn entered(
        items: &[Item],
        user: usize,
        isa: Isa,
        plan: &Plan,
        layout: &Layout,
    ) -> Entered {
        let code: HashSet<Addr> = (items.iter().zip(&layout.addresses))
            .filter(|(item, _)| matches!(item.kind, ItemKind::Instr(_)))
            .map(|(_, &at)| at)
            .collect();
        let (mut landings, computed) = reached(plan, &items[..user], &|i| layout.addresses[i]);
        landings.extend(offsets(items, &layout.symbols));
        landings.retain(|at| code.contains(at));
        if plan.rewrites {
            // Return addresses with the Thumb bit set don't show that the code there is entered.
            let enters = |i: &Instruction| {
                synchronizes(i, isa) || isa == Isa::A32 && crate::a32::is_call(&i.mnemonic)
            };
            let after = items[..user].iter().zip(&layout.addresses[1..]);
            landings.extend(
                after
                    .filter(|(item, _)| matches!(&item.kind, ItemKind::Instr(i) if enters(i)))
                    .map(|(_, &at)| at),
            );
        }
        let open = plan.open || computed.iter().any(|at| code.contains(at));
        Entered {
            code,
            landings,
            open,
        }
    }

    pub(super) fn new(
        items: &[Item],
        user: usize,
        isa: Isa,
        plan: &Plan,
        layout: &'a Layout,
        entered: Entered,
        sizes: Vec<u32>,
    ) -> Self {
        let (symbols, addresses) = (&layout.symbols, &layout.addresses);
        Native {
            entered,
            sizes,
            encoded: encode::Image::new(items, user, isa, plan, symbols, addresses),
        }
    }
}

pub(super) struct Emitter<'a> {
    items: &'a [Item],
    user: usize,
    traits: Traits,
    plan: &'a Plan,
    layout: &'a Layout,
    native: Option<Native<'a>>,
    listing: Listing<'a>,
    pub(super) problems: Vec<Diagnostic>,
    image: Image,
    builder: BlockBuilder,
    inside: Vec<Block>,
    stubs: Vec<Block>,
    sources: Vec<Source>,
    labels: Vec<(Addr, String)>,
    fusion: Option<Fusion>,
    falls: bool,
    thumb: bool,
    text_start: Option<Addr>,
    read_only: usize,
}

impl<'a> Emitter<'a> {
    pub(super) fn new(
        items: &'a [Item],
        user: usize,
        src: &'a str,
        traits: Traits,
        plan: &'a Plan,
        layout: &'a Layout,
        native: Option<Native<'a>>,
    ) -> Self {
        Emitter {
            items,
            user,
            traits,
            plan,
            layout,
            native,
            listing: Listing::new(src, prelude::of(traits.isa)),
            problems: Vec::new(),
            image: Image::default(),
            builder: BlockBuilder::default(),
            inside: Vec::new(),
            stubs: Vec::new(),
            sources: Vec::new(),
            labels: Vec::new(),
            fusion: None,
            falls: false,
            thumb: false,
            text_start: None,
            read_only: 0,
        }
    }

    pub(super) fn run(&mut self) {
        let resolve = |e: &_| value(&self.layout.symbols, e, self.traits.isa);
        let (_, problems) = self.image.constants(&DIALECT, self.items, &resolve);
        self.problems.extend(problems);
        let mut sections = Sections::new();
        for (index, item) in self.items.iter().enumerate() {
            // The kernel maps .text read-only. Prelude data the program writes comes after it.
            if sections.current == Section::Text {
                self.read_only = self.image.data.len();
            }
            if or_next!(self.problems, sections.apply(item)) {
                continue;
            }
            let section = sections.current;
            let pc = self.layout.addresses[index];
            if self.native.is_some() && section == Section::Text {
                self.text_start.get_or_insert(pc);
            }
            // The prelude is A32 code, whatever the program ends in.
            self.thumb = index < self.user && sets_thumb(&item.kind).unwrap_or(self.thumb);
            match &item.kind {
                ItemKind::Label(name) => {
                    if section == Section::Text && self.layout.block_starts.contains(&pc) {
                        self.labels.push((pc, shown(name).to_string()));
                    }
                }
                _ if section == Section::Drop => {}
                ItemKind::Directive { name, .. } if is_alias(name) => {}
                ItemKind::Directive { name, args } => {
                    let done = self.directive(section, index, (item, name, args));
                    or_next!(self.problems, done);
                }
                ItemKind::Instr(_) if section != Section::Text => {
                    let problem = item.error("instructions belong in .text");
                    self.problems.push(problem);
                }
                ItemKind::Instr(instr) => {
                    let done = self.instruction(index, item, instr);
                    or_next!(self.problems, done);
                }
            }
        }
        if sections.current == Section::Text {
            self.read_only = self.image.data.len();
        }
    }

    fn directive(
        &mut self,
        section: Section,
        index: usize,
        line: (&Item, &str, &[Arg]),
    ) -> Result<(), Diagnostic> {
        let (item, name, args) = line;
        if self.image.common(item, name, args)?.is_some() {
            return Ok(());
        }
        let resolve = |e: &_| value(&self.layout.symbols, e, self.traits.isa);
        let Some(native) = self.native.as_ref().filter(|_| section == Section::Text) else {
            return self.image.directive(&DIALECT, section, line, &resolve);
        };
        let (pc, bytes) = (self.layout.addresses[index], native.sizes[index]);
        let data = &mut self.image.data;
        let from = data.len();
        native_directive(line, data, bytes, &resolve)?;
        if is_align(name) {
            data[from..].copy_from_slice(&native.encoded.padding(args, bytes, self.thumb));
        }
        let Entered { code, open, .. } = &native.entered;
        let entered = *open || self.layout.block_starts.contains(&pc);
        if is_data(name) {
            if std::mem::take(&mut self.falls) {
                let message = "ran into data in .text".to_string();
                self.block(pc, vec![Op::Trap(message)], Terminator::EndOfText);
            }
        } else if is_align(name) && bytes > 0 && entered && code.contains(&(pc + bytes)) {
            self.block(pc, Vec::new(), Terminator::Next(pc + bytes));
        }
        Ok(())
    }

    fn block(&mut self, pc: Addr, ops: Vec<Op>, term: Terminator) {
        self.builder.split(pc);
        self.builder.push(pc, ops, Some(term));
        self.fusion = None;
    }

    fn instruction(
        &mut self,
        index: usize,
        item: &'a Item,
        instr: &'a Instruction,
    ) -> Result<(), Diagnostic> {
        let Instruction { mnemonic, operands } = instr;
        let pc = self.layout.addresses[index];
        let bytes = self.native.as_ref().map_or(4, |n| n.sizes[index]);
        let source = Op::Source(self.sources.len() as u32);
        let starts = self.layout.block_starts.contains(&pc);
        if starts {
            self.builder.split(pc);
            self.fusion = None;
        }
        if self.native.as_ref().is_some_and(|n| n.entered.open)
            && !starts
            && let (lowerer, Ok(term)) = self.lowered(index, item, instr, None)
        {
            self.inside.extend(lowerer.extra);
            let mut ops = lowerer.ops;
            ops.insert(0, source.clone());
            self.stubs.push(Block {
                addr: pc,
                ops,
                term: term.unwrap_or(Terminator::Next(pc + bytes)),
            });
        }
        if let Some(native) = &self.native {
            let code = (native.encoded).instruction(instr, index, pc, bytes, self.thumb);
            self.image.data.extend(code.unwrap_or_else(|message| {
                self.problems.push(item.error(message));
                vec![0; bytes as usize]
            }));
        }
        let fusion = self.fusion.take();
        let (mut lowerer, term) = self.lowered(index, item, instr, fusion);
        let term = term?;
        let mut ops = std::mem::take(&mut lowerer.ops);
        self.inside.extend(lowerer.extra.take());
        self.fusion = lowerer.fusion_after(&ops);
        let access = lowerer.access;
        ops.insert(0, source);
        let (line, text) = self.listing.line(item.line);
        let (call, note) = match self.traits.isa {
            Isa::A64 => (
                matches!(plain(mnemonic), "bl" | "blr"),
                crate::a64::describe::describe(mnemonic, operands),
            ),
            Isa::A32 => (crate::a32::is_call(mnemonic), None),
        };
        self.sources.push(Source {
            addr: pc,
            end: pc + bytes,
            line,
            text,
            note,
            access,
            call,
            syncs: syncs(mnemonic, self.traits.isa),
        });
        self.falls = call || matches!(term, None | Some(Terminator::Branch { .. }));
        self.builder.push(pc, ops, term);
        Ok(())
    }

    fn lowered(
        &self,
        index: usize,
        item: &'a Item,
        instr: &'a Instruction,
        fusion: Option<Fusion>,
    ) -> (Lowerer<'a>, Result<Option<Terminator>, Diagnostic>) {
        let Instruction { mnemonic, operands } = instr;
        let Traits {
            isa,
            rewrites,
            signs,
            tagged,
            za,
            ..
        } = self.traits;
        let pc = self.layout.addresses[index];
        let mut lowerer = Lowerer::new(item, pc, &self.layout.symbols, self.traits, fusion);
        lowerer.thumb = self.thumb;
        if let Some(native) = &self.native {
            lowerer.next = pc + native.sizes[index];
            lowerer.pool = native.encoded.pool(index).filter(|_| rewrites);
        }
        // The data after such a call starts at `lr`, with the Thumb bit as on hardware.
        let odd = self.thumb && (rewrites || self.plan.inline_data.contains(&index));
        lowerer.link = lowerer.next | u32::from(odd);
        // The prelude's functions stand in for a library with streaming versions.
        if za.is_some() && index < self.user {
            lowerer.check_mode(instr);
        }
        let mut lowered = match isa {
            Isa::A64 if signs == Signs::Nothing => lowerer.instr(mnemonic, operands),
            Isa::A64 => (lowerer.check_pointers(mnemonic, operands))
                .and_then(|()| lowerer.instr(mnemonic, operands)),
            Isa::A32 => lowerer.a32(mnemonic, operands),
        };
        lowerer.clear_uppers(operands);
        lowerer.check_stack(operands);
        if tagged {
            lowerer.check_tags(mnemonic, operands);
        }
        // The runtime looks up what a jump through a register leads to.
        if rewrites && matches!(lowered, Ok(None)) && synchronizes(instr, isa) {
            let base = lowerer.value_reg(Value::Imm(lowerer.next));
            lowered = Ok(Some(Terminator::JumpIndirect {
                base,
                offset: 0,
                link: None,
            }));
        }
        (lowerer, lowered)
    }

    fn landings(&mut self, taken: &mut Vec<Addr>) {
        let Some(Native { entered, .. }) = &self.native else {
            return;
        };
        let starts: HashSet<Addr> = self.builder.blocks.iter().map(|b| b.addr).collect();
        self.stubs.retain(|b| !starts.contains(&b.addr));
        taken.extend(&entered.landings);
        taken.extend(self.stubs.iter().map(|b| b.addr));
        if entered.open {
            taken.extend(starts.iter().filter(|at| entered.code.contains(at)));
        }
        taken.sort_unstable();
        taken.dedup();
        self.builder.blocks.append(&mut self.stubs);
    }

    fn copies(&self, taken: &[Addr]) -> Vec<(Addr, std::ops::Range<Addr>)> {
        let Some(native) = self.native.as_ref().filter(|_| !self.plan.reads.is_empty()) else {
            return Vec::new();
        };
        let place = |index: usize| {
            let pool = native.encoded.pool(index);
            (self.layout.addresses[index], native.sizes[index], pool)
        };
        crate::reads::copies(
            &self.items[..self.user],
            self.traits.isa,
            self.plan.rewrites,
            &self.layout.symbols,
            &place,
            taken,
        )
    }

    pub(super) fn finish(mut self) -> Result<Program, Vec<Diagnostic>> {
        let (items, layout) = (self.items, self.layout);
        let user = &items[..self.user];
        if !self.problems.is_empty() {
            let problems = lasm_asm::tidy(self.problems.into_iter().map(locate).collect());
            return Err(lasm_asm::near::suggest_labels(problems, user));
        }
        let Traits { isa, vector, .. } = self.traits;
        self.builder.finish(layout.addresses[items.len()]);
        self.builder.blocks.append(&mut self.inside);
        let mut taken = {
            let is_code = |at| match &self.native {
                Some(native) => native.entered.code.contains(&at),
                None => at >= TEXT_BASE,
            };
            taken(items, &layout.symbols, isa, &is_code)
        };
        let copies = self.copies(&taken);
        let calls = |i: &Instruction| is_system_call(i, isa);
        taken.extend(threads::calls(
            items,
            &layout.addresses,
            asks(items, isa),
            calls,
        ));
        self.landings(&mut taken);
        for block in &mut self.builder.blocks {
            narrow_syscalls(block, isa);
        }

        let entry = lasm_asm::starts::ENTRIES
            .iter()
            .find_map(|name| layout.symbols.get(*name).copied())
            .or_else(|| self.sources.first().map(|s| s.addr))
            .unwrap_or(TEXT_BASE);
        let mut data_labels = lasm_asm::data::data_labels(&layout.symbols);
        data_labels
            .retain(|(at, name)| !layout.block_starts.contains(at) && !name.contains("#pool"));
        let read_only = DATA_BASE + self.read_only as Addr;
        self.image.align_bss();
        if let Some(za) = self.traits.za {
            self.image.bss = za + sve::hidden(vector) - self.image.end();
        }
        let blocks = self.builder.blocks;
        let (arch, protects) = match isa {
            Isa::A64 => (
                Arch::Aarch64,
                lasm_ir::protects(&blocks, xlo(8), xlo(2), &[222, 226]),
            ),
            Isa::A32 => (
                Arch::Arm,
                lasm_ir::protects(&blocks, xlo(7), xlo(2), &[192, 125]),
            ),
        };
        let Traits { scalable, za, .. } = self.traits;
        let long = self.traits.long();
        Ok(Program {
            arch,
            entry,
            data: self.image.data,
            bss_size: self.image.bss,
            rodata: self.text_start.map_or(0..0, |start| start..read_only),
            constants: layout.constants,
            protects,
            faults: match self.traits.faults {
                true => (0..SAVED).chain(FPCR..FIRST_TEMP).map(Reg).collect(),
                false => Vec::new(),
            },
            blocks,
            slots: slots(isa, scalable, long),
            sources: self.sources,
            labels: self.labels,
            taken,
            data_labels,
            exit: xlo(0),
            copies,
            odd: match self.plan.rewrites || self.traits.faults {
                true => odd_code(user, &layout.addresses),
                false => Vec::new(),
            },
            rewrites: self.plan.rewrites.then(|| Rewrites {
                state: state(isa, scalable, long),
            }),
            za,
            flags: None,
            vector: self.traits.wide().then_some(vector),
            resizes: self.traits.interprets,
            threads: threads::starts(items),
            asks: asks(items, isa),
            library: threads::library(items, &layout.addresses, |i| i.mnemonic == END_OF_TEXT),
        })
    }
}

fn odd_code(items: &[Item], addresses: &[Addr]) -> Vec<std::ops::Range<Addr>> {
    let mut out: Vec<std::ops::Range<Addr>> = Vec::new();
    let mut thumb = false;
    for ((item, &from), &to) in items.iter().zip(addresses).zip(&addresses[1..]) {
        thumb = sets_thumb(&item.kind).unwrap_or(thumb);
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

fn offsets<'a>(
    items: &'a [Item],
    symbols: &'a HashMap<String, Addr>,
) -> impl Iterator<Item = Addr> + 'a {
    items.iter().flat_map(move |item| {
        let named: Vec<(&String, i64)> = match &item.kind {
            ItemKind::Instr(i) => i.operands.iter().filter_map(named).collect(),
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

fn syncs(mnemonic: &str, isa: Isa) -> bool {
    let both = ["dmb", "dsb", "yield", "wfe", "swp"];
    let own: &[&str] = match isa {
        Isa::A64 => &[
            "ldar", "ldapr", "ldlar", "stlr", "stllr", "ldxr", "ldaxr", "ldxp", "ldaxp", "stxr",
            "stlxr", "stxp", "stlxp", "cas", "ldadd", "ldclr", "ldset", "ldeor", "ldsmax",
            "ldsmin", "ldumax", "ldumin", "stadd", "stclr", "stset", "steor", "stsmax", "stsmin",
            "stumax", "stumin",
        ],
        Isa::A32 => &["ldrex", "strex", "lda", "stl", "mcr"],
    };
    (both.iter().chain(own)).any(|start| mnemonic.starts_with(start))
}

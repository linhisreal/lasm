use super::prelude::referenced_symbols;
use lasm_asm::blocks::BlockBuilder;
use lasm_asm::image::Image;
use lasm_asm::labels::shown;
use lasm_asm::or_next;
use lasm_asm::place::Code;
use lasm_asm::prelude::watches_faults;
use lasm_asm::prelude::{Listing, locate};
use lasm_asm::sections::{Section, Sections};
use lasm_asm::threads;
use lasm_ir::{Access, Addr, Arch, Diagnostic, Op, Program, Reg, Source, TEXT_BASE, Terminator};

use super::data::DIALECT;
use super::labels::{asks, taken};
use super::layout::{Layout, value};
use super::prelude::PRELUDE;
use super::syscalls::narrow_syscalls;
use super::{Ctx, END_OF_TEXT, lower_instr, slots, touches_fcsr};
use crate::ext::{self, SHADOW_STACK};
use crate::parser::{Instruction, Item, ItemKind, Operand};

pub(super) struct Emitter<'a> {
    items: &'a [Item],
    user: usize,
    layout: &'a Layout,
    listing: Listing<'a>,
    fcsr: bool,
    doubles: u32,
    guards: bool,
    counts: bool,
    pending: u32,
    pub(super) problems: Vec<Diagnostic>,
    image: Image,
    code: Code,
    builder: BlockBuilder,
    sources: Vec<Source>,
    labels: Vec<(Addr, String)>,
}

impl<'a> Emitter<'a> {
    pub(super) fn new(items: &'a [Item], user: usize, src: &'a str, layout: &'a Layout) -> Self {
        Emitter {
            items,
            user,
            layout,
            listing: Listing::new(src, &PRELUDE),
            fcsr: items.iter().any(touches_fcsr),
            doubles: (items.iter().filter_map(crate::float::double_written))
                .fold(0, |mask, f| mask | 1 << f),
            guards: ext::uses_guards(items),
            counts: items.iter().any(ext::reads_count),
            pending: 0,
            problems: Vec::new(),
            image: Image::default(),
            code: Code {
                start: layout.pcs[0],
                bytes: Vec::new(),
            },
            builder: BlockBuilder::default(),
            sources: Vec::new(),
            labels: Vec::new(),
        }
    }

    pub(super) fn run(&mut self) {
        let resolve = |e: &_| value(&self.layout.symbols, e);
        let (_, problems) = self.image.constants(&DIALECT, self.items, &resolve);
        self.problems.extend(problems);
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
                _ if section == Section::Drop => {}
                ItemKind::Directive { name, args } => {
                    let resolve = |e: &_| value(&self.layout.symbols, e);
                    let line = (item, name.as_str(), args.as_slice());
                    if section == Section::Text && DIALECT.is_data(name) {
                        if self.builder.runs_into(pc) {
                            self.ran_into_data(index, item);
                        }
                        let done = self.code.directive(&DIALECT, pc, line, &resolve);
                        or_next!(self.problems, done);
                        continue;
                    }
                    if section == Section::Text && self.layout.pcs[index + 1] > pc {
                        let labelled = self.labels.last().is_some_and(|&(at, _)| at == pc);
                        self.builder.pad(pc, labelled);
                    }
                    if or_next!(self.problems, self.image.common(item, name, args)).is_some() {
                        continue;
                    }
                    let done = self.image.directive(&DIALECT, section, line, &resolve);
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
        item: &Item,
        instr: &Instruction,
    ) -> Result<(), Diagnostic> {
        let Instruction {
            mnemonic, operands, ..
        } = instr;
        let (pc, next) = (self.layout.pcs[index], self.layout.pcs[index + 1]);
        let starts = self.layout.block_starts.contains(&pc);
        if starts {
            self.count_pending();
            self.builder.split(pc);
        }
        let ctx = Ctx {
            item,
            symbols: Some(&self.layout.symbols),
            pcrel: Some(&self.layout.pcrel),
            pc,
            next,
            fcsr: self.fcsr,
            doubles: self.doubles,
            guards: self.guards,
            monitor: self.layout.symbols.get(threads::MONITOR).copied(),
        };
        let (mut ops, term) = lower_instr(&ctx, mnemonic, operands)?;
        if self.guards {
            ops.extend(ext::leave(term.as_ref()));
            if starts && mnemonic != "lpad" {
                ops.insert(0, ext::arrive(index >= self.user));
            }
        }
        if self.counts {
            self.pending += ext::hardware_size(&ctx, mnemonic, operands);
            let before = if term.is_some() {
                std::mem::take(&mut self.pending)
            } else if ext::reads_count(item) {
                std::mem::replace(&mut self.pending, 1) - 1
            } else {
                0
            };
            if before > 0 {
                ops.splice(0..0, ext::count(before));
            }
        }
        ops.insert(0, Op::Source(self.sources.len() as u32));
        let (line, text) = self.listing.line(item.line);
        let ra = Reg(1);
        let call = match term {
            Some(Terminator::Jump(_)) => ops.iter().any(|o| o.writes().contains(&ra)),
            Some(Terminator::JumpIndirect { link, .. }) => link.is_some_and(|(dst, _)| dst == ra),
            _ => false,
        };
        self.sources.push(Source {
            addr: pc,
            end: next,
            line,
            text,
            note: crate::describe::describe(mnemonic, operands),
            access: access(&ctx, operands),
            call,
            syncs: syncs(mnemonic),
        });
        self.builder.push(pc, ops, term);
        Ok(())
    }

    fn count_pending(&mut self) {
        if self.pending > 0 {
            self.builder.extend(ext::count(self.pending));
            self.pending = 0;
        }
    }

    pub(super) fn finish(mut self) -> Result<Program, Vec<Diagnostic>> {
        let (items, symbols) = (self.items, &self.layout.symbols);
        if !self.problems.is_empty() {
            let user = &items[..self.user];
            let problems = lasm_asm::tidy(self.problems.into_iter().map(locate).collect());
            return Err(lasm_asm::near::suggest_labels(problems, user));
        }
        self.count_pending();
        self.builder.finish(self.layout.pcs[items.len()]);
        let mut blocks = self.builder.blocks;
        blocks.iter_mut().for_each(narrow_syscalls);

        // The shadow stack is the read-only part of memory, so only its own instructions write it.
        let mut rodata = 0..0;
        if self.layout.in_memory {
            let (start, end) = (self.layout.pcs[0], self.layout.pcs[items.len()]);
            self.code.append(end, &mut self.image.data);
            rodata = start..end;
        }
        self.image.align_bss();
        if self.guards {
            let end = self.image.end() + self.image.bss;
            let base = end.next_multiple_of(16);
            self.image.bss += base - end + SHADOW_STACK;
            rodata = base..base + SHADOW_STACK;
        }

        let entry = lasm_asm::starts::ENTRIES
            .iter()
            .find_map(|name| symbols.get(*name).copied())
            .or_else(|| self.sources.first().map(|s| s.addr))
            .unwrap_or(TEXT_BASE);
        let mut data_labels = lasm_asm::data::data_labels(symbols);
        data_labels.retain(|(at, _)| !self.layout.block_starts.contains(at));
        Ok(Program {
            arch: Arch::Riscv32,
            entry,
            data: self.image.data,
            bss_size: self.image.bss,
            rodata,
            constants: self.layout.constants,
            protects: lasm_ir::protects(&blocks, Reg(17), Reg(12), &[222, 226]),
            faults: match watches_faults(&items[..self.user], referenced_symbols) {
                true => (1..98).map(Reg).collect(),
                false => Vec::new(),
            },
            blocks,
            slots: slots(),
            sources: self.sources,
            labels: self.labels,
            taken: taken(items, self.layout),
            data_labels,
            exit: Reg(10),
            copies: Vec::new(),
            odd: Vec::new(),
            rewrites: None,
            flags: None,
            vector: (items.iter().any(crate::vector::uses_vectors)).then_some(16),
            resizes: false,
            za: None,
            threads: threads::starts(items),
            asks: asks(items),
            library: threads::library(items, &self.layout.pcs, |i| i.mnemonic == END_OF_TEXT),
        })
    }
}

fn access(ctx: &Ctx, operands: &[Operand]) -> Option<Access> {
    let at = (operands.iter()).position(|o| matches!(o, Operand::Mem { .. }))?;
    let (base, offset) = ctx.mem(operands, at).ok()?;
    Some(Access {
        base: Some(base),
        index: None,
        offset: offset.into(),
    })
}

fn syncs(mnemonic: &str) -> bool {
    // The vector unit's registers aren't in slots.
    let starts = [
        "fence",
        "pause",
        "wrs.",
        "lr.",
        "sc.",
        "amo",
        "ssamoswap",
        "v",
    ];
    let ordered = [".aq", ".rl", ".aqrl"];
    starts.iter().any(|s| mnemonic.starts_with(s)) || ordered.iter().any(|s| mnemonic.ends_with(s))
}

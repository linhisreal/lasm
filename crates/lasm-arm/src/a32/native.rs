//! The layout a real assembler gives .text, for programs that count bytes from `pc`.
//!
//! lasm normally gives each instruction 4 bytes and moves literal pools out of .text. A program
//! that adds a number to `pc` needs the true offsets, so its .text goes into the data image with
//! every instruction as long as the assembler makes it and its literals in between.

use std::collections::{HashMap, HashSet};

use lasm_asm::data::{align_up, alignment, count, data_directive};
use lasm_asm::sections::{Section, Sections};
use lasm_asm::{Arg, Expr, Item as AsmItem, ItemKind};
use lasm_ir::Addr;

use super::decode::{Decoded, decode};
use super::{covered_by, sets_thumb, writes_pc};
use crate::a64::lower::data::DIALECT;
use crate::a64::lower::labels::named;
use crate::a64::parser::{Gpr, Instruction, Item, Modifier, Offset, Operand, PC, SP, Shift};
use crate::common::Isa;
use crate::common::cond::Cond;
use crate::encode::constant_move;
use crate::reads::{Read, reads};
use crate::rewrites::rewrites;

const LR: u8 = 14;
const POOL: &str = "#pool:";
const CASE_HELPER: &str = "__gnu_thumb1_case_";

/// What a program's `pc` arithmetic asks of the layout.
#[derive(Debug, Default)]
pub(crate) struct Plan {
    /// Some value depends on byte offsets, so the true layout is needed.
    pub(crate) needed: bool,
    /// A jump may land on any instruction.
    pub(crate) open: bool,
    /// Items that make a code address `pc + offset`, and whether it is computed on further.
    pub(crate) points: Vec<(usize, i64, bool)>,
    /// Items a jump reaches without naming a label.
    pub(crate) landings: Vec<usize>,
    /// Calls followed by inline data, whose callee finds it through `lr`.
    pub(crate) inline_data: HashSet<usize>,
    /// The program's loads from its own instructions.
    pub(crate) reads: Vec<Read>,
    /// The program may run code it writes, or change its own.
    pub(crate) rewrites: bool,
}

pub(crate) struct Line<'a> {
    pub(crate) index: usize,
    pub(crate) kind: &'a ItemKind<Instruction>,
    thumb: bool,
}

pub(crate) fn text(items: &[Item]) -> Vec<Line<'_>> {
    let mut sections = Sections::new();
    let mut thumb = false;
    let mut out = Vec::new();
    for (index, item) in items.iter().enumerate() {
        thumb = sets_thumb(&item.kind).unwrap_or(thumb);
        if sections.apply(item).unwrap_or(true) || sections.current != Section::Text {
            continue;
        }
        out.push(Line {
            index,
            kind: &item.kind,
            thumb,
        });
    }
    out
}

pub(crate) fn is_align(name: &str) -> bool {
    matches!(name, ".align" | ".balign" | ".p2align")
}

pub(crate) fn is_data(name: &str) -> bool {
    DIALECT.widths.iter().any(|(w, _)| *w == name)
        || matches!(
            name,
            ".ascii"
                | ".asciz"
                | ".string"
                | ".space"
                | ".zero"
                | ".skip"
                | ".float"
                | ".single"
                | ".double"
                | ".float16"
        )
}

fn is_pc(o: Option<&Operand>) -> bool {
    matches!(o, Some(Operand::Reg(g)) if g.n == PC)
}

fn instr<'a>(line: Option<&Line<'a>>) -> Option<(&'a Instruction, Decoded)> {
    match line?.kind {
        ItemKind::Instr(i) => Some((i, decode(&i.mnemonic)?)),
        _ => None,
    }
}

fn mentions(o: &Operand, n: u8) -> bool {
    let is = |g: &Gpr| g.n == n;
    match o {
        Operand::Reg(g) | Operand::Writeback(g) | Operand::Neg(g) => is(g),
        Operand::Regs(regs) => regs.iter().any(is),
        Operand::Modifier(Modifier::Shift(..)) => false,
        Operand::Mem { base, offset, .. } => {
            is(base) || matches!(offset, Offset::Reg(g, _) | Offset::Sub(g, _) if is(g))
        }
        _ => false,
    }
}

/// Whether the code address just put in `reg` is only ever jumped to: the next instruction that
/// touches `reg` branches to it, or a branch elsewhere comes first and it is a return address.
fn settles(lines: &[Line], at: usize, reg: u8) -> bool {
    for line in &lines[at + 1..] {
        let ItemKind::Instr(i) = line.kind else {
            if matches!(line.kind, ItemKind::Directive { name, .. } if is_data(name)) {
                return false;
            }
            continue;
        };
        let Some(d) = decode(&i.mnemonic) else {
            continue;
        };
        let touched = i.operands.iter().any(|o| mentions(o, reg));
        let jumps = writes_pc(&d, &i.operands) || matches!(d.base, "bx" | "blx" | "b");
        if touched {
            let plain = matches!(d.base, "bx" | "blx")
                || d.base == "mov" && is_pc(i.operands.first()) && i.operands.len() == 2;
            return plain;
        }
        if jumps {
            return reg == LR;
        }
    }
    false
}

/// Whether the lines after `at` hold a table of label distances, as after `tbb [pc, r0]`.
fn label_table(lines: &[Line], at: usize) -> bool {
    let table = lines[at + 1..].iter().find_map(|l| match l.kind {
        ItemKind::Directive { name, args } if is_data(name) => Some(Some(args)),
        ItemKind::Instr(_) => Some(None),
        _ => None,
    });
    let named = |a: &Arg| matches!(a, Arg::Expr(e) if e.sym.is_some() && e.minus.is_some());
    table.flatten().is_some_and(|args| args.iter().all(named))
}

pub(crate) struct Labels<'a> {
    /// The ones in front of an instruction.
    pub(crate) code: HashSet<&'a str>,
    /// The ones data counts distances from.
    pub(crate) measured: HashSet<&'a str>,
    /// Data names an address past a code label.
    pub(crate) inside: bool,
}

pub(crate) fn labels<'a>(items: &'a [Item], lines: &[Line<'a>]) -> Labels<'a> {
    let mut code: HashSet<&str> = HashSet::new();
    let mut pending: Vec<&str> = Vec::new();
    for line in lines {
        match line.kind {
            ItemKind::Label(name) => pending.push(name),
            ItemKind::Instr(_) => code.extend(pending.drain(..)),
            ItemKind::Directive { name, .. } if is_data(name) => pending.clear(),
            _ => {}
        }
    }
    let mut measured: HashSet<&str> = HashSet::new();
    let mut inside = false;
    let mut sections = Sections::new();
    for item in items {
        let skipped = sections.apply(item).unwrap_or(true) || sections.current == Section::Drop;
        if let ItemKind::Directive { args, .. } = &item.kind
            && !skipped
        {
            for arg in args {
                let Arg::Expr(e) = arg else { continue };
                measured.extend(e.minus.as_deref());
                let past = e.minus.is_none() && !matches!(e.offset, 0 | 1);
                inside |= past && e.sym.as_deref().is_some_and(|s| code.contains(s));
            }
        }
    }
    Labels {
        code,
        measured,
        inside,
    }
}

/// Finds what in `items` depends on the byte layout of .text.
pub(crate) fn plan(items: &[Item]) -> Plan {
    let lines = text(items);
    let Labels {
        code,
        measured,
        inside,
    } = labels(items, &lines);
    let mut plan = Plan {
        needed: inside,
        ..Plan::default()
    };
    let adds_to_pc = |i: &Instruction, d: &Decoded| {
        writes_pc(d, &i.operands) && !matches!(d.base, "mov" | "ldr" | "pop") && {
            !d.base.starts_with("ldm")
        }
    };
    let computes = (lines.iter()).any(|l| instr(Some(l)).is_some_and(|(i, d)| adds_to_pc(i, &d)));

    for (at, line) in lines.iter().enumerate() {
        let Some((i, d)) = instr(Some(line)) else {
            continue;
        };
        let ops = &i.operands;
        let branch = matches!(d.base, "b" | "bl" | "blx" | "cbz" | "cbnz");
        for o in ops {
            let Some((name, offset)) = named(o) else {
                continue;
            };
            if !code.contains(name.as_str()) {
                continue;
            }
            plan.needed |= !matches!(offset, 0 | 1);
            if branch {
                continue;
            }
            let computed = match (d.base, ops.first()) {
                ("adr", Some(Operand::Reg(g))) => !settles(&lines, at, g.n),
                _ => computes,
            };
            plan.needed |= computed;
            plan.open |= computed;
        }
        if matches!(d.base, "bl" | "blx") {
            let helper = ops
                .iter()
                .filter_map(named)
                .any(|(n, _)| n.starts_with(CASE_HELPER));
            let data = lines[at + 1..]
                .iter()
                .find(|l| !matches!(l.kind, ItemKind::Directive { name, .. } if is_align(name)));
            let data = matches!(data.map(|l| l.kind),
                Some(ItemKind::Directive { name, .. }) if is_data(name));
            if helper {
                plan.needed = true;
                plan.open |= !label_table(&lines, at);
            } else if data {
                plan.needed = true;
                plan.inline_data.insert(line.index);
                let after = lines[at + 1..].iter();
                let after = after.clone().find(|l| matches!(l.kind, ItemKind::Instr(_)));
                plan.landings.extend(after.map(|l| l.index));
            }
        }
        // A callee that steps its return address over more than the data after the call.
        if matches!(d.base, "add" | "sub")
            && matches!(ops.as_slice(), [Operand::Reg(g), ..] if g.n == LR)
            && ops[1..].iter().any(|o| matches!(o, Operand::Reg(_)))
            && (ops.len() == 2 || matches!(ops[1], Operand::Reg(g) if g.n == LR))
            && settles(&lines, at, LR)
        {
            plan.open |= !plan.inline_data.is_empty() || plan.needed;
        }

        let written = usize::from(!d.base.starts_with("st") && !matches!(d.base, "cmp" | "push"));
        let two = ops.len() == 2 && matches!(d.base, "add" | "sub") && is_pc(ops.first());
        let reads = (ops.iter().enumerate())
            .any(|(k, o)| (k >= written || two) && mentions(o, PC) && !matches!(d.base, "pop"))
            && !(d.base.starts_with("ldm")
                && !matches!(ops.first(), Some(Operand::Reg(g)) if g.n == PC));
        let table_branch = matches!(d.base, "tbb" | "tbh");
        if !(reads || table_branch && ops.iter().any(|o| mentions(o, PC))) {
            continue;
        }
        // A constant measured from a label here holds in any layout.
        let labelled = lines[..at].iter().rev();
        let labelled = labelled
            .map_while(|l| match l.kind {
                ItemKind::Label(name) => Some(name.as_str()),
                _ => None,
            })
            .any(|name| measured.contains(name));
        if table_branch {
            if !label_table(&lines, at) {
                plan.needed = true;
                plan.open = true;
            }
            continue;
        }
        let counted = ops.iter().any(|o| {
            matches!(
                o,
                Operand::Imm(_)
                    | Operand::Mem {
                        offset: Offset::Imm(_),
                        ..
                    }
            )
        });
        if labelled && !counted && !is_pc(ops.first()) {
            continue;
        }
        if ops.iter().any(|o| matches!(o, Operand::Mem { .. })) && !d.base.starts_with("st") {
            plan.needed = true;
            continue;
        }
        let returns = !line.thumb
            && d.base == "mov"
            && matches!(ops.first(), Some(Operand::Reg(g)) if g.n == LR)
            && instr(lines.get(at + 1))
                .is_some_and(|(n, e)| writes_pc(&e, &n.operands) || e.base == "bx");
        if returns {
            continue;
        }
        plan.needed = true;
        let rd = match ops.first() {
            Some(Operand::Reg(g)) => g.n,
            _ => PC,
        };
        let constant = match (d.base, ops.as_slice()) {
            ("mov", [_, Operand::Reg(_)]) => Some(0),
            ("add", [_, Operand::Imm(n)] | [_, Operand::Reg(_), Operand::Imm(n)]) => Some(*n),
            ("sub", [_, Operand::Imm(n)] | [_, Operand::Reg(_), Operand::Imm(n)]) => Some(-*n),
            _ => None,
        };
        if let Some(offset) = constant {
            let computed = rd != PC && !settles(&lines, at, rd);
            plan.points.push((line.index, offset, computed));
            continue;
        }
        match bounded(&lines, at, &d, ops) {
            Some((step, last)) => {
                let points = (0..=last).map(|k| (line.index, k * step, false));
                plan.points.extend(points);
            }
            None => plan.open = true,
        }
    }
    plan.reads = reads(items, &lines, &code, Isa::A32);
    plan.rewrites = rewrites(&lines, Isa::A32);
    plan.needed |= plan.rewrites || !plan.reads.is_empty();
    plan
}

/// The step and last index of `cmp r0, #N` then `addls pc, pc, r0, lsl #2`.
fn bounded(lines: &[Line], at: usize, d: &Decoded, ops: &[Operand]) -> Option<(i64, i64)> {
    let (index, shift) = match ops {
        [_, Operand::Reg(p), Operand::Reg(g)] if p.n == PC => (g, 0),
        [
            _,
            Operand::Reg(p),
            Operand::Reg(g),
            Operand::Modifier(Modifier::Shift(Shift::Lsl, k)),
        ] if p.n == PC => (g, *k),
        _ => return None,
    };
    let before = (lines[..at].iter().rev()).find_map(|l| match l.kind {
        ItemKind::Instr(i) if i.mnemonic.starts_with("it") => None,
        ItemKind::Instr(i) => Some(Some(i)),
        ItemKind::Label(_) => Some(None),
        _ => None,
    })??;
    let [Operand::Reg(g), Operand::Imm(limit)] = before.operands.as_slice() else {
        return None;
    };
    let last = match d.cond {
        Cond::Ls => *limit,
        Cond::Lo => *limit - 1,
        _ => return None,
    };
    let compares =
        matches!(decode(&before.mnemonic), Some(c) if c.base == "cmp" && c.cond == Cond::Al);
    (d.base == "add" && compares && g.n == index.n && (0..4096).contains(&last) && shift < 8)
        .then_some((1 << shift, last))
}

fn made(at: &Item, kind: ItemKind<Instruction>) -> Item {
    AsmItem {
        line: at.line,
        col: at.col,
        kind,
        operand_cols: Vec::new(),
    }
}

fn directive(name: &str, args: Vec<Arg>) -> ItemKind<Instruction> {
    ItemKind::Directive {
        name: name.into(),
        args,
    }
}

/// Alignment filled with zeros, as GAS puts in front of a literal pool.
fn aligned(bytes: i64) -> ItemKind<Instruction> {
    let e = |offset| {
        Arg::Expr(Expr {
            offset,
            ..Expr::default()
        })
    };
    directive(".balign", vec![e(bytes), e(0)])
}

/// Puts .text in one piece after the other sections, with the literal pools `ldr r0, =x` fills.
pub(crate) fn arrange(items: Vec<Item>, isa: Isa) -> Vec<Item> {
    let thumb1 = thumb1_only(&items);
    let bss = items.iter().any(|item| {
        matches!(&item.kind, ItemKind::Directive { name, args }
            if matches!(name.as_str(), ".bss" | ".comm" | ".lcomm")
                || text_name(item).is_some_and(|s| s.starts_with(".bss")) && !args.is_empty())
    });
    let mut sections = Sections::new();
    let mut thumb = false;
    let mut widest = 4;
    let mut rest = Vec::new();
    let mut out = Vec::new();
    let mut pool = Pool::new(isa);
    let mut last = None;
    let mut current = ".text".to_string();
    for item in items {
        let was_thumb = thumb;
        thumb = sets_thumb(&item.kind).unwrap_or(thumb);
        if sections.apply(&item).unwrap_or(true) {
            let name = match sections.current {
                Section::Text => {
                    let name = text_name(&item).unwrap_or_else(|| current.clone());
                    // Going back to the same section carries on where it stopped.
                    if name != current {
                        pool.flush(&mut out, &item);
                        out.push(made(&item, aligned(4)));
                        current = name;
                    }
                    continue;
                }
                Section::Data => ".data",
                Section::Rodata => ".rodata",
                Section::Bss => ".bss",
                Section::Drop => {
                    let note = Arg::Str(b".comment".to_vec());
                    rest.push(made(&item, directive(".section", vec![note])));
                    continue;
                }
            };
            rest.push(made(&item, directive(name, Vec::new())));
            continue;
        }
        if sections.current != Section::Text {
            rest.push(item);
            continue;
        }
        if was_thumb && !thumb {
            out.push(made(&item, aligned(4)));
        }
        match &item.kind {
            ItemKind::Instr(i) => {
                if let Some(Operand::Literal(value)) = i.operands.get(1) {
                    let size = match isa {
                        Isa::A32 if is_vector(i) => constant_move(i)
                            .is_none()
                            .then(|| crate::a64::native::literal_size(i)),
                        Isa::A32 => pooled(value, thumb, thumb1).then_some(4),
                        Isa::A64 => Some(crate::a64::native::literal_size(i)),
                    };
                    if let Some(size) = size {
                        pool.add(value, size);
                    }
                }
            }
            ItemKind::Directive { name, .. } if matches!(name.as_str(), ".ltorg" | ".pool") => {
                pool.flush(&mut out, &item);
            }
            ItemKind::Directive { name, args } => {
                if let Ok(Some(to)) = alignment(&DIALECT, &item, name, args) {
                    widest = widest.max(to as i64);
                }
            }
            ItemKind::Label(_) => {}
        }
        last = Some(item.clone());
        out.push(item);
    }
    let Some(last) = last else { return rest };
    pool.flush(&mut out, &last);
    // `sizes` counts from the start of .text, so what comes before it does the aligning.
    rest.push(made(&last, directive(".data", Vec::new())));
    rest.push(made(&last, aligned(widest)));
    rest.push(made(&last, directive(".text", Vec::new())));
    rest.append(&mut out);
    // .bss comes next, and it counts from an aligned start too.
    if bss {
        rest.push(made(&last, directive(".data", Vec::new())));
        rest.push(made(&last, aligned(16)));
    }
    rest
}

fn is_vector(i: &Instruction) -> bool {
    matches!(i.operands.first(), Some(Operand::Vector(_)))
}

// The section a directive names, or `None` for `.previous` and `.popsection`.
fn text_name(item: &Item) -> Option<String> {
    let ItemKind::Directive { name, args } = &item.kind else {
        return None;
    };
    match (name.as_str(), args.first()) {
        (".text", _) => Some(".text".into()),
        (_, Some(Arg::Expr(Expr { sym: Some(s), .. }))) => Some(s.clone()),
        (_, Some(Arg::Str(bytes))) => Some(String::from_utf8_lossy(bytes).into_owned()),
        _ => None,
    }
}

fn pool_value(value: &Operand, size: u8) -> String {
    format!("{size}:{value:?}")
}

/// The value a pool label stands for; the number in front tells two pools' copies apart.
pub(crate) fn literal_label(name: &str) -> Option<&str> {
    Some(name.strip_prefix(POOL)?.split_once(':')?.1)
}

/// What `literal_label` gives for the literal `i` loads.
pub(crate) fn literal(i: &Instruction, isa: Isa) -> Option<String> {
    let Some(Operand::Literal(value)) = i.operands.get(1) else {
        return None;
    };
    let size = match isa {
        Isa::A32 if !is_vector(i) => 4,
        _ => crate::a64::native::literal_size(i),
    };
    Some(pool_value(value, size))
}

/// The literals waiting for the next pool.
struct Pool {
    isa: Isa,
    /// With each one's size.
    values: Vec<(Operand, u8)>,
    /// On A32, where in `values` each literal is that some instruction loads.
    names: Vec<(usize, String)>,
    /// The one of `values` that only aligns the next.
    gap: Option<usize>,
}

impl Pool {
    fn new(isa: Isa) -> Self {
        Pool {
            isa,
            values: Vec::new(),
            names: Vec::new(),
            gap: None,
        }
    }

    fn add(&mut self, value: &Operand, size: u8) {
        if self.isa == Isa::A64 {
            let entry = (value.clone(), size);
            if !self.values.contains(&entry) {
                self.values.push(entry);
            }
            return;
        }
        let name = pool_value(value, size);
        if self.names.iter().any(|(_, known)| *known == name) {
            return;
        }
        // GAS splits a long literal into words, which others may then share.
        let words = match value {
            Operand::Imm(n) if size == 8 => {
                let n = *n as u64;
                vec![
                    Operand::Imm((n as u32).into()),
                    Operand::Imm((n >> 32) as i64),
                ]
            }
            _ => vec![value.clone()],
        };
        let long = words.len() == 2;
        let mut at = 0;
        while at < self.values.len() {
            if !long && self.gap == Some(at) {
                self.gap = None;
                self.values[at] = (value.clone(), 4);
                break;
            }
            let here = self.values[at..].iter().map(|(v, _)| v);
            if (!long || at % 2 == 0)
                && at + words.len() <= self.values.len()
                && here.zip(&words).all(|(a, b)| a == b)
            {
                break;
            }
            at += 1;
        }
        if at == self.values.len() {
            if long && at % 2 == 1 {
                self.gap = Some(at);
                self.values.push((Operand::Imm(0), 4));
                at += 1;
            }
            self.values.extend(words.into_iter().map(|w| (w, 4)));
        }
        self.names.push((at, name));
    }

    fn flush(&mut self, out: &mut Vec<Item>, at: &Item) {
        let mut names = std::mem::take(&mut self.names);
        self.gap = None;
        // On AArch64 GAS keeps a pool for each size, smallest first.
        self.values.sort_by_key(|&(_, size)| size);
        if names.iter().any(|(_, name)| name.starts_with("8:")) {
            out.push(made(at, aligned(8)));
        }
        let mut last = 0;
        for (index, (value, size)) in self.values.drain(..).enumerate() {
            if size != last {
                out.push(made(at, aligned(size.into())));
                last = size;
            }
            let mut e = match &value {
                Operand::Sym(name, offset) => Expr {
                    sym: Some(name.clone()),
                    offset: *offset,
                    ..Expr::default()
                },
                Operand::Imm(v) => Expr {
                    offset: *v,
                    ..Expr::default()
                },
                _ => continue,
            };
            if self.isa == Isa::A64 {
                names.push((index, pool_value(&value, size)));
            }
            for (_, name) in names.iter().filter(|(k, _)| *k == index) {
                let label = format!("{POOL}{}:{name}", out.len());
                out.push(made(at, ItemKind::Label(label)));
            }
            if size == 4 {
                if e.sym.is_none() {
                    e.offset = e.offset as u32 as i64;
                }
                out.push(made(at, directive(".4byte", vec![Arg::Expr(e)])));
                continue;
            }
            let mut words = vec![Arg::Expr(e)];
            words.resize_with(size as usize / 8, || Arg::Expr(Expr::default()));
            out.push(made(at, directive(".8byte", words)));
        }
    }
}

fn arm_immediate(v: u32) -> bool {
    (0..16).any(|r| v.rotate_left(2 * r) <= 0xFF)
}

fn thumb_immediate(v: u32) -> bool {
    let b = v & 0xFF;
    let high = v >> 8 & 0xFF;
    v <= 0xFF
        || v == b * 0x0001_0001
        || v == high * 0x0100_0100
        || v == b * 0x0101_0101
        || (v << v.leading_zeros()) & 0x00FF_FFFF == 0
}

/// Whether `ldr r0, =value` needs a literal rather than turning into a `mov`.
fn pooled(value: &Operand, thumb: bool, thumb1: bool) -> bool {
    let Operand::Imm(v) = value else { return true };
    let v = *v as u32;
    if !thumb {
        return !arm_immediate(v) && !arm_immediate(!v);
    }
    if thumb1 {
        return v > 0xFF;
    }
    v > 0xFFFF && !thumb_immediate(v) && !thumb_immediate(!v)
}

/// What the last `.arch` or `.cpu` names.
fn core(items: &[Item]) -> Option<&Vec<Arg>> {
    items.iter().rev().find_map(|item| match &item.kind {
        ItemKind::Directive { name, args } if name == ".arch" || name == ".cpu" => Some(args),
        _ => None,
    })
}

/// Whether the core has `nop` instructions; older ones use a `mov`.
pub(crate) struct Nops {
    pub(crate) arm: bool,
    pub(crate) thumb2: bool,
}

pub(crate) fn nops(items: &[Item]) -> Nops {
    let names = |start: &str| {
        let is = |a: &Arg| matches!(a, Arg::Word(w) if w.starts_with(start));
        core(items).is_some_and(|args| args.iter().any(is))
    };
    let thumb2 = !thumb1_only(items);
    Nops {
        arm: thumb2 && !names("armv6t2") || names("armv6k") || names("armv6z"),
        thumb2,
    }
}

/// Whether `.arch` or `.cpu` names a core without Thumb-2, whose `ldr r0, =n` differs.
fn thumb1_only(items: &[Item]) -> bool {
    let words = core(items);
    let old = |w: &str| {
        ["armv4", "armv5", "armv6"].iter().any(|v| w.starts_with(v)) && !w.starts_with("armv6t2")
            || matches!(w, "m0" | "m0plus" | "m1" | "arm7tdmi" | "arm9tdmi")
    };
    words.is_some_and(|args| args.iter().any(|a| matches!(a, Arg::Word(w) if old(w))))
}

enum Size {
    Fixed(u32),
    /// Two bytes while the target is within the range of the short branch.
    Branch(usize, i64, i64),
    /// Two bytes while the word is aligned and up to 1020 bytes ahead.
    Ahead(usize, i64),
    Align(u64, u64),
}

fn grown(size: &Size, pc: u64, at: &[u64]) -> u32 {
    match *size {
        Size::Fixed(n) => n,
        Size::Branch(target, offset, reach) => {
            let away = at[target] as i64 + offset - (pc as i64 + 4);
            if (-reach..=reach - 2).contains(&away) {
                2
            } else {
                4
            }
        }
        Size::Ahead(target, offset) => {
            let away = at[target] as i64 + offset - ((pc as i64 + 4) & !3);
            if (0..=1020).contains(&away) && away % 4 == 0 {
                2
            } else {
                4
            }
        }
        Size::Align(to, most) => {
            let pad = align_up(pc, to) - pc;
            if pad > most { 0 } else { pad as u32 }
        }
    }
}

/// How many bytes each of the program's own .text items takes; other items get 4.
pub(crate) fn sizes(items: &[Item], user: usize) -> Vec<u32> {
    let user = &items[..user.min(items.len())];
    let lines = text(user);
    let thumb1 = thumb1_only(user);
    let mut global: HashSet<&str> = HashSet::new();
    for item in user {
        if let ItemKind::Directive { name, args } = &item.kind
            && matches!(name.as_str(), ".globl" | ".global" | ".weak")
        {
            global.extend(args.iter().filter_map(|a| match a {
                Arg::Word(w) => Some(w.as_str()),
                _ => None,
            }));
        }
    }
    let labels: HashMap<&str, usize> = (lines.iter().enumerate())
        .filter_map(|(at, l)| match l.kind {
            ItemKind::Label(name) => Some((name.as_str(), at)),
            _ => None,
        })
        .collect();
    let mut sizes: Vec<Size> = Vec::with_capacity(lines.len());
    let mut covered = 0;
    for (at, line) in lines.iter().enumerate() {
        let size = match line.kind {
            ItemKind::Label(_) => Size::Fixed(0),
            ItemKind::Directive { name, args } => {
                let item = &user[line.index];
                match alignment(&DIALECT, item, name, args) {
                    Ok(Some(to)) => Size::Align(to, count(item, args, 2).unwrap_or(u64::MAX)),
                    _ if is_data(name) => {
                        let mut bytes = Vec::new();
                        let zero = &|_: &_| Ok(0);
                        // The layout pass reports a bad directive.
                        let _ = data_directive(&DIALECT, item, name, args, &mut bytes, zero);
                        Size::Fixed(bytes.len() as u32)
                    }
                    _ => Size::Fixed(0),
                }
            }
            // A32 has conditions on the instructions themselves, so `it` is only a check.
            ItemKind::Instr(i) if !line.thumb && i.mnemonic.starts_with("it") => Size::Fixed(0),
            ItemKind::Instr(_) if !line.thumb => Size::Fixed(4),
            ItemKind::Instr(i) => {
                let covers = covered_by(&i.mnemonic);
                if covers > 0 {
                    covered = covers;
                    sizes.push(Size::Fixed(2));
                    continue;
                }
                let in_it = covered > 0;
                covered = covered.saturating_sub(1);
                let to = |name: &String| {
                    let known = labels.get(name.as_str()).copied();
                    known.filter(|_| !global.contains(name.as_str()))
                };
                match &i.operands[..] {
                    [Operand::Reg(g), Operand::Literal(value)] => {
                        let wanted = pool_value(value, 4);
                        let pool = lines[at..].iter().position(|l| {
                            matches!(l.kind, ItemKind::Label(n)
                                if literal_label(n) == Some(wanted.as_str()))
                        });
                        match pool {
                            Some(k)
                                if g.n < 8
                                    && !i.mnemonic.ends_with(".w")
                                    && pooled(value, true, thumb1) =>
                            {
                                Size::Ahead(at + k, 0)
                            }
                            None if thumb1 => Size::Fixed(2),
                            _ => Size::Fixed(4),
                        }
                    }
                    _ => thumb_size(i, in_it, &to),
                }
            }
        };
        sizes.push(size);
    }
    let mut taken: Vec<u32> = (sizes.iter())
        .map(|s| match s {
            Size::Fixed(n) => *n,
            Size::Align(..) => 0,
            _ => 2,
        })
        .collect();
    // Short branches only ever grow, so this ends.
    loop {
        let mut start = Vec::with_capacity(lines.len());
        let mut pc = 0u64;
        for (size, bytes) in sizes.iter().zip(&mut taken) {
            if let Size::Align(..) = size {
                *bytes = grown(size, pc, &[]);
            }
            start.push(pc);
            pc += u64::from(*bytes);
        }
        let mut changed = false;
        for (k, size) in sizes.iter().enumerate() {
            if let Size::Branch(..) | Size::Ahead(..) = size
                && taken[k] == 2
                && grown(size, start[k], &start) == 4
            {
                taken[k] = 4;
                changed = true;
            }
        }
        if !changed {
            break;
        }
    }
    let mut out = vec![4; items.len()];
    for (line, bytes) in lines.iter().zip(taken) {
        out[line.index] = bytes;
    }
    out
}

/// The size of a Thumb instruction, by the rules GAS picks the 16-bit encoding with.
fn thumb_size(i: &Instruction, in_it: bool, to: &dyn Fn(&String) -> Option<usize>) -> Size {
    use Operand::{Imm, Mem, Reg, Regs, Sym, Writeback};
    let plain = i.mnemonic.trim_end_matches(".w").trim_end_matches(".n");
    let hint = matches!(plain, "nop" | "yield" | "wfe" | "wfi" | "sev" | "sevl");
    if i.mnemonic.ends_with(".n") {
        return Size::Fixed(2);
    }
    if i.mnemonic.ends_with(".w") && !i.mnemonic.starts_with('v') {
        return Size::Fixed(4);
    }
    if hint {
        return Size::Fixed(2);
    }
    let Some(d) = decode(&i.mnemonic) else {
        return Size::Fixed(4);
    };
    // Outside an `it` block the short forms set the flags; inside one they don't.
    let flags = d.s != in_it;
    let low = |g: &Gpr| g.n < 8;
    let word = |n: i64, most: i64| (0..=most).contains(&n) && n % 4 == 0;
    let ops = i.operands.as_slice();
    let wide_name = i.mnemonic.starts_with("addw") || i.mnemonic.starts_with("subw");
    let short = match (d.base, ops) {
        ("b", [Sym(name, offset)]) => {
            let reach = if d.cond == Cond::Al || in_it {
                2048
            } else {
                256
            };
            return to(name).map_or(Size::Fixed(4), |t| Size::Branch(t, *offset, reach));
        }
        ("bx" | "blx", [Reg(_)]) | ("cbz" | "cbnz" | "bkpt" | "svc" | "swi" | "udf", _) => true,
        ("ldr", [Reg(g), Sym(name, offset)]) | ("adr", [Reg(g), Sym(name, offset)]) if low(g) => {
            return to(name).map_or(Size::Fixed(4), |t| Size::Ahead(t, *offset));
        }
        ("mov", [Reg(g), Reg(m)]) => !d.s || low(g) && low(m) && !in_it,
        ("mov", [Reg(g), Imm(n)]) => low(g) && (0..256).contains(n) && flags,
        ("mov", [Reg(g), Reg(m), Operand::Modifier(Modifier::Shift(kind, _))]) => {
            low(g) && low(m) && flags && *kind != Shift::Ror
        }
        ("mvn" | "neg", [Reg(g), Reg(m)]) => low(g) && low(m) && flags,
        ("rsb", [Reg(g), Imm(0)]) => low(g) && flags,
        ("rsb", [Reg(g), Reg(m), Imm(0)]) => low(g) && low(m) && flags,
        ("and" | "eor" | "orr" | "adc", [Reg(g), Reg(m)] | [Reg(g), Reg(m), Reg(_)])
            if ops.len() == 2 || g == m =>
        {
            low(g) && flags && ops[1..].iter().all(|o| matches!(o, Reg(m) if low(m)))
        }
        ("and" | "eor" | "orr" | "adc", [Reg(g), Reg(n), Reg(m)]) => {
            g == m && low(g) && low(n) && flags
        }
        ("bic" | "sbc", [Reg(g), Reg(m)]) => low(g) && low(m) && flags,
        ("bic" | "sbc", [Reg(g), Reg(n), Reg(m)]) => g == n && low(g) && low(m) && flags,
        ("add" | "sub", _) if wide_name => false,
        ("add" | "sub", [Reg(g), Imm(n)]) if g.n == SP => word(*n, 508) && !d.s,
        ("add" | "sub", [Reg(g), Reg(n), Imm(k)]) if g.n == SP && n.n == SP => {
            word(*k, 508) && !d.s
        }
        ("add", [Reg(g), Reg(n), Imm(k)]) if n.n == SP || n.n == PC => {
            low(g) && word(*k, 1020) && !d.s
        }
        ("add" | "sub", [Reg(g), Imm(k)]) => low(g) && (0..256).contains(k) && flags,
        ("add" | "sub", [Reg(g), Reg(n), Imm(k)]) => {
            low(g) && low(n) && flags && (0..if g == n { 256 } else { 8 }).contains(k)
        }
        ("add", [Reg(g), Reg(m)]) => !d.s || low(g) && low(m) && flags,
        ("add", [Reg(g), Reg(n), Reg(m)]) => {
            low(g) && low(n) && low(m) && flags || !d.s && (g == n || g == m)
        }
        ("sub", [Reg(g), Reg(m)]) => low(g) && low(m) && flags,
        ("sub", [Reg(g), Reg(n), Reg(m)]) => low(g) && low(n) && low(m) && flags,
        ("cmp", [Reg(n), Imm(k)]) => low(n) && (0..256).contains(k),
        ("cmp", [Reg(_), Reg(_)]) => true,
        ("cmn" | "tst", [Reg(n), Reg(m)]) => low(n) && low(m),
        ("lsl" | "lsr" | "asr", [Reg(g), Imm(_)]) => low(g) && flags,
        ("lsl" | "lsr" | "asr", [Reg(g), Reg(m), Imm(_)]) => low(g) && low(m) && flags,
        ("lsl" | "lsr" | "asr" | "ror", [Reg(g), Reg(s)]) => low(g) && low(s) && flags,
        ("lsl" | "lsr" | "asr" | "ror", [Reg(g), Reg(n), Reg(s)]) => {
            g == n && low(g) && low(s) && flags
        }
        ("mul", [Reg(g), Reg(m)]) => low(g) && low(m) && flags,
        ("mul", [Reg(g), Reg(n), Reg(m)]) => {
            (g == n || g == m) && low(g) && low(n) && low(m) && flags
        }
        (
            "uxtb" | "uxth" | "sxtb" | "sxth" | "rev" | "rev16" | "revsh",
            [Reg(g)] | [Reg(g), Reg(_)],
        ) => low(g) && ops[1..].iter().all(|o| matches!(o, Reg(m) if low(m))),
        (_, [Reg(t), Mem { base, offset, pre }]) => {
            let load = d.base.starts_with("ldr");
            match offset {
                _ if *pre || !low(t) => false,
                Offset::Imm(n) if base.n == SP => matches!(d.base, "ldr" | "str") && word(*n, 1020),
                Offset::Imm(n) if base.n == PC => d.base == "ldr" && word(*n, 1020),
                Offset::Imm(n) if low(base) => match d.base {
                    "ldr" | "str" => word(*n, 124),
                    "ldrh" | "strh" => (0..=62).contains(n) && n % 2 == 0,
                    "ldrb" | "strb" => (0..=31).contains(n),
                    _ => false,
                },
                Offset::Reg(m, None) => {
                    let single = load && d.base != "ldrd" && !d.base.starts_with("ldrex")
                        || matches!(d.base, "str" | "strb" | "strh");
                    single && low(base) && low(m)
                }
                _ => false,
            }
        }
        ("push", [Regs(regs)]) => regs.iter().all(|g| low(g) || g.n == LR),
        ("pop", [Regs(regs)]) => regs.iter().all(|g| low(g) || g.n == PC),
        ("ldm" | "ldmia" | "ldmfd", [Writeback(b), Regs(regs)]) => {
            regs.iter().all(low) && (b.n == SP || low(b) && !regs.contains(b))
        }
        ("ldm" | "ldmia" | "ldmfd", [Reg(b), Regs(regs)]) => {
            low(b) && regs.iter().all(low) && (regs.contains(b) || regs.len() == 1)
        }
        ("stm" | "stmia" | "stmea", [Writeback(b), Regs(regs)]) => {
            (b.n == SP || low(b)) && regs.iter().all(low)
        }
        ("stm" | "stmia" | "stmea", [Reg(b), Regs(regs)]) => {
            low(b) && regs.len() == 1 && regs.iter().all(low)
        }
        _ => false,
    };
    Size::Fixed(if short { 2 } else { 4 })
}

/// The code addresses `plan` says a jump can reach, given each item's address.
pub(crate) fn reached(
    plan: &Plan,
    items: &[Item],
    address: &dyn Fn(usize) -> Addr,
) -> (Vec<Addr>, Vec<Addr>) {
    let mut thumb = false;
    let states: Vec<bool> = (items.iter())
        .map(|item| {
            thumb = sets_thumb(&item.kind).unwrap_or(thumb);
            thumb
        })
        .collect();
    let mut all: Vec<Addr> = plan.landings.iter().map(|&i| address(i)).collect();
    let mut computed = Vec::new();
    for &(index, offset, further) in &plan.points {
        let pc = pc_value(address(index), states[index], offset != 0);
        let to = pc.wrapping_add(offset as u32) & !1;
        all.push(to);
        if further {
            computed.push(to);
        }
    }
    (all, computed)
}

/// What `pc` reads as; a constant offset in Thumb code counts from the word it is in.
pub(crate) fn pc_value(at: Addr, thumb: bool, word: bool) -> Addr {
    let pc = at.wrapping_add(if thumb { 4 } else { 8 });
    if thumb && word { pc & !3 } else { pc }
}

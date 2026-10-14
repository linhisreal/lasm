//! The layout a real assembler gives .text, for programs that count bytes from `pc`.
//!
//! lasm normally gives each instruction 4 bytes and moves literal pools out of .text. A program
//! that adds a number to `pc` needs the true offsets, so its .text goes into the data image with
//! every instruction as long as the assembler makes it and its literals in between.

mod pool;
mod sizes;

use std::collections::HashSet;

use lasm_asm::data::alignment;
use lasm_asm::sections::{Section, Sections};
use lasm_asm::{Arg, Expr, Item as AsmItem, ItemKind};
use lasm_ir::Addr;

use super::decode::{Decoded, decode};
use super::{sets_thumb, writes_pc};
use crate::a64::lower::data::DIALECT;
use crate::a64::lower::labels::named;
use crate::a64::parser::{Gpr, Instruction, Item, Modifier, Offset, Operand, PC, Shift};
use crate::common::Isa;
use crate::common::cond::Cond;
use crate::encode::constant_move;
use crate::reads::{Read, reads};
use crate::rewrites::rewrites;
use pool::Pool;
use sizes::thumb1_only;

pub(crate) use sizes::{Nops, nops, sizes};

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
    let adds_to_pc = |i: &Instruction, d: &Decoded| {
        writes_pc(d, &i.operands) && !matches!(d.base, "mov" | "ldr" | "pop") && {
            !d.base.starts_with("ldm")
        }
    };
    let computes = (lines.iter()).any(|l| instr(Some(l)).is_some_and(|(i, d)| adds_to_pc(i, &d)));
    let mut scan = Scan {
        lines,
        code,
        measured,
        computes,
        plan: Plan {
            needed: inside,
            ..Plan::default()
        },
    };
    for at in 0..scan.lines.len() {
        let Some((i, d)) = instr(scan.lines.get(at)) else {
            continue;
        };
        scan.labels(at, &d, &i.operands);
        if matches!(d.base, "bl" | "blx") {
            scan.call(at, &i.operands);
        }
        scan.moved_return(at, &d, &i.operands);
        scan.pc(at, &d, &i.operands);
    }
    let Scan {
        lines,
        code,
        mut plan,
        ..
    } = scan;
    plan.reads = reads(items, &lines, &code, Isa::A32);
    plan.rewrites = rewrites(&lines, Isa::A32);
    plan.needed |= plan.rewrites || !plan.reads.is_empty();
    plan
}

struct Scan<'a> {
    lines: Vec<Line<'a>>,
    code: HashSet<&'a str>,
    measured: HashSet<&'a str>,
    /// Some instruction does arithmetic on `pc` and jumps to the result.
    computes: bool,
    plan: Plan,
}

impl Scan<'_> {
    /// The code labels an instruction names.
    fn labels(&mut self, at: usize, d: &Decoded, ops: &[Operand]) {
        let branch = matches!(d.base, "b" | "bl" | "blx" | "cbz" | "cbnz");
        for o in ops {
            let Some((name, offset)) = named(o) else {
                continue;
            };
            if !self.code.contains(name.as_str()) {
                continue;
            }
            self.plan.needed |= !matches!(offset, 0 | 1);
            if branch {
                continue;
            }
            let computed = match (d.base, ops.first()) {
                ("adr", Some(Operand::Reg(g))) => !settles(&self.lines, at, g.n),
                _ => self.computes,
            };
            self.plan.needed |= computed;
            self.plan.open |= computed;
        }
    }

    /// A call that data follows, or one of a compiler's `switch` helpers.
    fn call(&mut self, at: usize, ops: &[Operand]) {
        let helper = (ops.iter().filter_map(named)).any(|(n, _)| n.starts_with(CASE_HELPER));
        let mut after = self.lines[at + 1..].iter();
        let data = (after.clone())
            .find(|l| !matches!(l.kind, ItemKind::Directive { name, .. } if is_align(name)));
        let data = matches!(data.map(|l| l.kind),
                Some(ItemKind::Directive { name, .. }) if is_data(name));
        if helper {
            self.plan.needed = true;
            self.plan.open |= !label_table(&self.lines, at);
        } else if data {
            self.plan.needed = true;
            self.plan.inline_data.insert(self.lines[at].index);
            let next = after.find(|l| matches!(l.kind, ItemKind::Instr(_)));
            self.plan.landings.extend(next.map(|l| l.index));
        }
    }

    /// A callee that steps its return address over more than the data after the call.
    fn moved_return(&mut self, at: usize, d: &Decoded, ops: &[Operand]) {
        if matches!(d.base, "add" | "sub")
            && matches!(ops, [Operand::Reg(g), ..] if g.n == LR)
            && ops[1..].iter().any(|o| matches!(o, Operand::Reg(_)))
            && (ops.len() == 2 || matches!(ops[1], Operand::Reg(g) if g.n == LR))
            && settles(&self.lines, at, LR)
        {
            self.plan.open |= !self.plan.inline_data.is_empty() || self.plan.needed;
        }
    }

    /// An instruction that reads `pc`.
    fn pc(&mut self, at: usize, d: &Decoded, ops: &[Operand]) {
        let line = &self.lines[at];
        let written = usize::from(!d.base.starts_with("st") && !matches!(d.base, "cmp" | "push"));
        let two = ops.len() == 2 && matches!(d.base, "add" | "sub") && is_pc(ops.first());
        let reads = (ops.iter().enumerate())
            .any(|(k, o)| (k >= written || two) && mentions(o, PC) && !matches!(d.base, "pop"))
            && !(d.base.starts_with("ldm")
                && !matches!(ops.first(), Some(Operand::Reg(g)) if g.n == PC));
        let table_branch = matches!(d.base, "tbb" | "tbh");
        if !(reads || table_branch && ops.iter().any(|o| mentions(o, PC))) {
            return;
        }
        // A constant measured from a label here holds in any layout.
        let labelled = self.lines[..at].iter().rev();
        let labelled = labelled
            .map_while(|l| match l.kind {
                ItemKind::Label(name) => Some(name.as_str()),
                _ => None,
            })
            .any(|name| self.measured.contains(name));
        if table_branch {
            if !label_table(&self.lines, at) {
                self.plan.needed = true;
                self.plan.open = true;
            }
            return;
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
            return;
        }
        if ops.iter().any(|o| matches!(o, Operand::Mem { .. })) && !d.base.starts_with("st") {
            self.plan.needed = true;
            return;
        }
        let returns = !line.thumb
            && d.base == "mov"
            && matches!(ops.first(), Some(Operand::Reg(g)) if g.n == LR)
            && instr(self.lines.get(at + 1))
                .is_some_and(|(n, e)| writes_pc(&e, &n.operands) || e.base == "bx");
        if returns {
            return;
        }
        self.plan.needed = true;
        let rd = match ops.first() {
            Some(Operand::Reg(g)) => g.n,
            _ => PC,
        };
        let constant = match (d.base, ops) {
            ("mov", [_, Operand::Reg(_)]) => Some(0),
            ("add", [_, Operand::Imm(n)] | [_, Operand::Reg(_), Operand::Imm(n)]) => Some(*n),
            ("sub", [_, Operand::Imm(n)] | [_, Operand::Reg(_), Operand::Imm(n)]) => Some(-*n),
            _ => None,
        };
        if let Some(offset) = constant {
            let computed = rd != PC && !settles(&self.lines, at, rd);
            self.plan.points.push((line.index, offset, computed));
            return;
        }
        match bounded(&self.lines, at, d, ops) {
            Some((step, last)) => {
                let points = (0..=last).map(|k| (line.index, k * step, false));
                self.plan.points.extend(points);
            }
            None => self.plan.open = true,
        }
    }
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

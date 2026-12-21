mod copies;
mod cycles;
mod frame;
mod memory;
mod points;
mod transfer;
mod walk;

use std::collections::{HashMap, HashSet};

use lasm_asm::sections::{Section, Sections};
use lasm_asm::starts::ENTRIES;
use lasm_asm::{Arg, ItemKind};

use crate::a32::decode::decode;
use crate::a32::native::{Line, is_data};
use crate::a64::lower::copy::{self, Kind};
use crate::a64::lower::extension::plain;
use crate::a64::lower::labels::named;
use crate::a64::parser::{GOT_SLOT, Instruction, Item, Offset, Operand, PC, SP};
use crate::common::Isa;
use crate::common::cond::Cond;
pub(crate) use copies::copies;
use memory::Memory;
use transfer::{Transfer, pair, transfer};

// How far past the label it loads, or `None` if that changes as the program runs.
pub(crate) type Read = (String, Option<i64>);

// Where A32 `bl` leaves the return address.
const LR: u8 = 14;

const COPIES: [&str; 6] = [
    "memcpy",
    "memmove",
    "__aeabi_memcpy",
    "__aeabi_memmove",
    "__aeabi_memcpy4",
    "__aeabi_memcpy8",
];
// These return their first argument, or memory with the same in it.
const SAME: [&str; 5] = ["realloc", "memset", "memcpy", "memmove", "__memcpy_chk"];
const READERS: [&str; 2] = ["memcmp", "write"];

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
enum Place {
    Reg(u8),
    Vec(u8, i64),
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
enum Root<'a> {
    Label(&'a str),
    Call(usize),
    Frame(usize),
    // Any address that has no other address in memory near it.
    Plain,
}

type Goes<'a> = HashMap<usize, Vec<&'a str>>;

struct Step<'a> {
    ops: &'a [Operand],
    name: &'a str,
    always: bool,
    named: u64,
    transfer: Option<Transfer>,
}

impl<'a> Step<'a> {
    fn new(i: &'a Instruction, isa: Isa) -> Self {
        let (name, always) = base(i, isa);
        let changes_all = is_call(name) || matches!(name, "svc" | "swi");
        Step {
            ops: &i.operands,
            name,
            always,
            named: if changes_all {
                u64::MAX
            } else {
                registers(&i.operands)
                    | pair(name, &i.operands, isa).map_or(0, |n| 1 << n)
                    | match name {
                        "push" | "pop" | "vpush" | "vpop" => 1 << SP,
                        _ => 0,
                    }
            },
            transfer: transfer(name, &i.operands, isa),
        }
    }
}

struct Search<'a> {
    lines: &'a [Line<'a>],
    steps: Vec<Option<Step<'a>>>,
    code: &'a HashSet<&'a str>,
    isa: Isa,
    memory: Memory<'a>,
    functions: HashSet<&'a str>,
    calls: HashMap<&'a str, Vec<usize>>,
    jumps: HashMap<&'a str, Vec<usize>>,
    tabled: HashSet<&'a str>,
    in_data: Vec<&'a str>,
    labels: HashMap<&'a str, usize>,
    taken: Vec<&'a str>,
    indirect: Vec<usize>,
    framed: HashMap<(usize, u8), (usize, i64)>,
    variadic: HashSet<usize>,
    // Whether the program can get to each line.
    live: Vec<bool>,
}

pub(crate) fn base(i: &Instruction, isa: Isa) -> (&str, bool) {
    if isa == Isa::A64 {
        return (plain(&i.mnemonic), true);
    }
    match decode(&i.mnemonic) {
        Some(d) => (d.base, d.cond == Cond::Al),
        None => (&i.mnemonic, true),
    }
}

fn is_call(name: &str) -> bool {
    matches!(name, "bl" | "blx" | "blr")
}

fn is_jump(name: &str) -> bool {
    matches!(name, "b" | "cbz" | "cbnz" | "tbz" | "tbnz") || name.starts_with("b.")
}

fn copied(step: &Step) -> Option<(u8, u8)> {
    if is_call(step.name) {
        let named =
            matches!(step.ops.first(), Some(Operand::Sym(to, 0)) if COPIES.contains(&to.as_str()));
        return named.then_some((0, 1));
    }
    match (copy::parse(step.name)?, step.ops) {
        (
            (Kind::Copy | Kind::CopyForward, 0, _),
            [
                Operand::Mem { base: to, .. },
                Operand::Mem { base: from, .. },
                _,
            ],
        ) => Some((to.n, from.n)),
        _ => None,
    }
}

fn to_pc(o: &Operand) -> bool {
    match o {
        Operand::Reg(g) => g.n == PC,
        Operand::Regs(list) => list.iter().any(|g| g.n == PC),
        _ => false,
    }
}

fn computes(step: &Step) -> bool {
    match step.name {
        "br" | "tbb" | "tbh" => true,
        "mov" | "ldr" | "add" | "sub" => step.ops.first().is_some_and(to_pc) && !returns(step),
        _ => false,
    }
}

fn leaves(step: &Step) -> bool {
    step.always && (step.name == "b" || returns(step) || computes(step))
}

fn returns(step: &Step) -> bool {
    match (step.name, step.ops) {
        ("ret" | "bx", _) => true,
        ("mov", [pc, Operand::Reg(lr)]) => to_pc(pc) && lr.n == LR,
        ("ldr", [pc, Operand::Mem { base, .. }, ..]) => to_pc(pc) && base.n == SP,
        ("pop", [list]) => to_pc(list),
        (name, [_, list]) => name.starts_with("ldm") && to_pc(list),
        _ => false,
    }
}

fn is_number(name: &str) -> bool {
    matches!(name, "clz" | "cls" | "cset" | "mrs")
}

fn is_indirect(step: &Step) -> bool {
    match (step.name, step.ops) {
        ("blr" | "blx" | "br", [Operand::Reg(_)]) => true,
        ("bx", [Operand::Reg(g)]) => g.n != LR,
        _ => false,
    }
}

fn index(ops: &[Operand]) -> Option<u8> {
    ops.iter().find_map(|o| match o {
        Operand::Mem {
            offset: Offset::Reg(g, None),
            ..
        } => Some(g.n),
        _ => None,
    })
}

fn registers(ops: &[Operand]) -> u64 {
    let vector = |n: u8| 1u64 << (33 + (n & 31).min(30));
    let general = |n: u8| if n > SP { 0 } else { 1u64 << n };
    ops.iter().fold(0, |all, o| {
        all | match o {
            Operand::Reg(g) | Operand::Writeback(g) | Operand::Neg(g) => general(g.n),
            Operand::Mem { base, offset, .. } => {
                general(base.n)
                    | match offset {
                        Offset::Reg(g, _) | Offset::Sub(g, _) => general(g.n),
                        _ => 0,
                    }
            }
            Operand::Regs(list) => list.iter().fold(0, |all, g| all | general(g.n)),
            Operand::Vector(v) | Operand::Lane(v, _) => vector(v.n),
            Operand::List(list) | Operand::LaneList(list, _) => {
                list.iter().fold(0, |all, v| all | vector(v.n))
            }
            _ => 0,
        }
    })
}

impl Place {
    fn bit(self) -> u64 {
        match self {
            Place::Reg(n) => 1 << n,
            Place::Vec(n, _) => 1 << (33 + (n & 31).min(30)),
        }
    }
}

pub(crate) fn reads<'a>(
    items: &'a [Item],
    lines: &'a [Line<'a>],
    code: &'a HashSet<&'a str>,
    isa: Isa,
    any: bool,
) -> Vec<Read> {
    // Code normally isn't in memory, so a program that loads its own needs the real layout.
    let steps: Vec<Option<Step>> = (lines.iter())
        .map(|line| match line.kind {
            ItemKind::Instr(i) => Some(Step::new(i, isa)),
            _ => None,
        })
        .collect();
    let memory = Memory::new(items, isa);
    let mut taken: Vec<&str> = memory.names().collect();
    for s in steps.iter().flatten() {
        if !is_call(s.name) && !is_jump(s.name) {
            taken.extend(s.ops.iter().filter_map(named).map(|(n, _)| n.as_str()));
        }
    }
    for name in &mut taken {
        *name = memory.label_of(name.trim_end_matches(GOT_SLOT)).0;
    }
    taken.retain(|n| code.contains(n));
    if taken.is_empty() {
        return Vec::new();
    }
    taken.sort_unstable();
    taken.dedup();
    let every = taken.clone();
    taken.retain(|n| !n.starts_with(".L"));
    let mut search = Search {
        lines,
        code,
        isa,
        memory,
        functions: functions(items),
        calls: HashMap::new(),
        jumps: HashMap::new(),
        tabled: tabled(items),
        in_data: in_data(items),
        labels: HashMap::new(),
        taken,
        indirect: Vec::new(),
        framed: HashMap::new(),
        variadic: HashSet::new(),
        live: Vec::new(),
        steps: Vec::new(),
    };
    for (at, line) in lines.iter().enumerate() {
        if let ItemKind::Label(name) = line.kind {
            search.labels.insert(name, at);
        }
    }
    search.live = search.live(&steps, None);
    for (at, step) in steps.iter().enumerate() {
        let Some(step) = step.as_ref().filter(|_| search.live[at]) else {
            continue;
        };
        if is_indirect(step) {
            search.indirect.push(at);
        }
        let Some((to, _)) = step.ops.last().and_then(named) else {
            continue;
        };
        let to = search.memory.label_of(to).0;
        if is_call(step.name) {
            search.functions.insert(to);
            search.calls.entry(to).or_default().push(at);
        } else if is_jump(step.name) {
            search.jumps.entry(to).or_default().push(at);
        }
    }
    search.steps = steps;
    (search.framed, search.variadic) = search.framed();
    let Some(mut found) = points::found(&search, any) else {
        return every.iter().map(|name| (name.to_string(), None)).collect();
    };
    found.sort();
    found.dedup();
    found
}

fn tabled(items: &[Item]) -> HashSet<&str> {
    let mut found = HashSet::new();
    for item in items {
        if let ItemKind::Directive { name, args } = &item.kind
            && is_data(name)
        {
            found.extend(args.iter().filter_map(symbol));
        }
    }
    found
}

fn symbol(arg: &Arg) -> Option<&str> {
    match arg {
        Arg::Expr(e) => e.sym.as_deref(),
        _ => None,
    }
}

// The names in data outside `.text`; a pool there counts only if live code reads it.
fn in_data(items: &[Item]) -> Vec<&str> {
    let mut sections = Sections::new();
    let mut found = Vec::new();
    for item in items {
        if sections.apply(item).unwrap_or(true)
            || matches!(sections.current, Section::Text | Section::Drop)
        {
            continue;
        }
        if let ItemKind::Directive { name, args } = &item.kind
            && is_data(name)
        {
            found.extend(args.iter().filter_map(symbol));
        }
    }
    found
}

fn functions(items: &[Item]) -> HashSet<&str> {
    let mut found = HashSet::new();
    for item in items {
        if let ItemKind::Directive { name, args } = &item.kind
            && matches!(name.as_str(), ".globl" | ".global" | ".type")
            && !matches!(args.get(1), Some(Arg::Word(kind)) if kind.ends_with("object"))
        {
            found.extend(args.first().and_then(|a| match a {
                Arg::Word(w) => Some(w.as_str()),
                Arg::Expr(e) => e.sym.as_deref(),
                _ => None,
            }));
        }
    }
    found
}

impl<'a> Search<'a> {
    // Every address in data may be used, unless `goes` tells where each computed call goes.
    fn live(&self, steps: &[Option<Step<'a>>], goes: Option<&Goes<'a>>) -> Vec<bool> {
        let entry = ENTRIES.iter().find_map(|name| self.labels.get(name));
        let Some(&entry) = entry else {
            return vec![true; steps.len()];
        };
        let at = |name| self.labels.get(self.memory.label_of(name).0).copied();
        let mut live = vec![false; steps.len()];
        let mut left: Vec<usize> = (self.in_data.iter())
            .filter(|name| goes.is_none() || !self.functions.contains(*name))
            .filter_map(|name| at(name))
            .collect();
        left.push(entry);
        while let Some(from) = left.pop() {
            let mut data = false;
            for line in from..steps.len() {
                if std::mem::replace(&mut live[line], true) {
                    break;
                }
                match (self.lines[line].kind, &steps[line]) {
                    (ItemKind::Directive { name, args }, _) if is_data(name) => {
                        data = true;
                        left.extend(args.iter().filter_map(symbol).filter_map(at));
                    }
                    (_, Some(_)) if data => {
                        // A literal pool ends where code starts again.
                        live[line] = false;
                        break;
                    }
                    (_, Some(step)) => {
                        let names = step.ops.iter().filter_map(named);
                        let names = names.map(|(name, _)| name.trim_end_matches(GOT_SLOT));
                        left.extend(names.filter_map(at));
                        let targets = goes.and_then(|goes| goes.get(&line));
                        left.extend(targets.into_iter().flatten().filter_map(|name| at(name)));
                        if leaves(step) {
                            break;
                        }
                    }
                    _ => {}
                }
            }
        }
        live
    }

    fn addresses(&self, at: usize, step: &Step) -> Vec<(u8, Option<i64>)> {
        if matches!(step.name, "svc" | "swi") {
            let read = match (self.isa, self.number(at)) {
                (Isa::A64, Some(64)) | (Isa::A32, Some(4)) => 1..2,
                (Isa::A64, Some(93 | 94)) | (Isa::A32, Some(1 | 248)) => 0..0,
                _ => 0..6,
            };
            return read.map(|n| (n, None)).collect();
        }
        if let Some((_, from)) = copied(step) {
            return vec![(from, None)];
        }
        if is_call(step.name) {
            let reads = matches!(step.ops.first(), Some(Operand::Sym(to, 0)) if READERS.contains(&to.as_str()));
            return if reads {
                vec![(0, None), (1, None)]
            } else {
                Vec::new()
            };
        }
        let mut out = Vec::new();
        if let Some(t) = step.transfer.as_ref().filter(|t| !t.store) {
            out.push((t.base, t.offset));
            out.extend(index(step.ops).filter(|_| t.base != PC).map(|g| (g, None)));
        }
        out
    }

    fn number(&self, at: usize) -> Option<i64> {
        self.constant(at, if self.isa == Isa::A64 { 8 } else { 7 })
    }

    fn constant(&self, at: usize, holds: u8) -> Option<i64> {
        for at in (0..at).rev() {
            match (self.lines[at].kind, &self.steps[at]) {
                (ItemKind::Label(_), _) => return None,
                (_, Some(step)) => match step.ops {
                    [Operand::Reg(g), rest @ ..] if g.n == holds => match rest {
                        [Operand::Imm(n)] if step.always && step.name.starts_with("mov") => {
                            return Some(*n);
                        }
                        _ => return None,
                    },
                    _ if step.named >> holds & 1 != 0 => return None,
                    _ => {}
                },
                _ => {}
            }
        }
        None
    }

    fn kept(&self, n: u8) -> bool {
        if self.isa == Isa::A64 {
            (19..30).contains(&n)
        } else {
            (4..12).contains(&n)
        }
    }

    fn computed(&self, at: usize) -> Vec<usize> {
        let starts = |&k: &usize| matches!(self.lines[k].kind, ItemKind::Label(name) if self.functions.contains(name.as_str()));
        let start = (0..at).rev().find(starts).unwrap_or(0);
        let end = (at..self.lines.len()).find(starts);
        (start..end.unwrap_or(self.lines.len()))
            .filter(|&k| self.steps[k].as_ref().is_some_and(computes))
            .collect()
    }

    // Whether code runs on into this label, or another label is at the same place.
    fn follows(&self, at: usize) -> bool {
        let above = (0..at)
            .rev()
            .find_map(|k| match (self.lines[k].kind, &self.steps[k]) {
                (ItemKind::Label(_), _) => Some(true),
                (_, step) => step.as_ref().map(|step| !leaves(step)),
            });
        above == Some(true)
    }

    fn cut(&self, at: usize, name: &str) -> bool {
        !self.follows(at) && (self.functions.contains(name) || self.jumps.contains_key(name))
    }
}

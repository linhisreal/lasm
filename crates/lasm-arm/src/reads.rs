//! Finds where a program loads from its own instructions.
//!
//! Code normally isn't in memory, so such a program needs .text laid out in the data image with
//! the real machine code in it.
//!
//! From each load this walks back to where the address came from: through registers, the stack,
//! arguments and results of calls, and memory, which holds what the data directives put there and
//! what the program's own stores and copies do.

mod copies;
mod frame;
mod memory;
mod transfer;

use std::cell::Cell;
use std::collections::{HashMap, HashSet};

use lasm_asm::{Arg, ItemKind};

use crate::a32::decode::decode;
use crate::a32::native::{Line, is_data};
use crate::a64::lower::extension::plain;
use crate::a64::lower::labels::named;
use crate::a64::parser::{GOT_SLOT, Instruction, Item, Offset, Operand, PC, Reloc, SP};
use crate::common::Isa;
use crate::common::cond::Cond;
pub(crate) use copies::copies;
use memory::Memory;
use transfer::{Transfer, transfer};

/// A load from a code label: how far past it, or `None` if that changes as the program runs.
pub(crate) type Read = (String, Option<i64>);

/// Where A32 `bl` leaves the return address.
const LR: u8 = 14;

/// Library functions that copy memory to their first argument from their second.
const COPIES: [&str; 6] = [
    "memcpy",
    "memmove",
    "__aeabi_memcpy",
    "__aeabi_memmove",
    "__aeabi_memcpy4",
    "__aeabi_memcpy8",
];
/// Others that read what their first two arguments point to.
const READERS: [&str; 2] = ["memcmp", "write"];

/// The most loads followed one after another, as in `a->b->c`.
const DEPTH: usize = 4;
/// The most offsets followed at one place before taking the offset for one that changes.
const OFFSETS: usize = 4;

/// Something that holds an address: a register, or eight bytes of a vector register.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
enum Place {
    Reg(u8),
    Vec(u8, i64),
}

/// What happens to a value before the program reads through it: each number is added, with a load
/// between one and the next. `None` stands for any number.
type Chain = Vec<Option<i64>>;

/// Where an address starts from.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
enum Root<'a> {
    Label(&'a str),
    /// What the call at a line returned.
    Call(usize),
    /// `sp` when the function at a line was entered.
    Frame(usize),
}

enum Todo<'a> {
    /// The value of a place just before a line.
    Walk(usize, Place, Chain),
    Reach(Root<'a>, Chain),
}

/// An instruction with what the walk asks about it over and over.
struct Step<'a> {
    ops: &'a [Operand],
    name: &'a str,
    /// Whether it runs whatever the flags are.
    always: bool,
    /// The registers it names, vector ones from bit 33.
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
                    | match name {
                        "push" | "pop" | "vpush" | "vpop" => 1 << SP,
                        _ => 0,
                    }
            },
            transfer: transfer(name, &i.operands, isa),
        }
    }
}

/// A store of a register or a copy, by where its address starts.
struct Store<'a> {
    at: usize,
    root: Root<'a>,
    offset: Option<i64>,
}

struct Search<'a> {
    lines: &'a [Line<'a>],
    steps: Vec<Option<Step<'a>>>,
    code: &'a HashSet<&'a str>,
    isa: Isa,
    memory: Memory<'a>,
    functions: HashSet<&'a str>,
    /// Where each label is called from, and where it is jumped to from.
    calls: HashMap<&'a str, Vec<usize>>,
    jumps: HashMap<&'a str, Vec<usize>>,
    /// The labels whose address is in a table.
    tabled: HashSet<&'a str>,
    labels: HashMap<&'a str, usize>,
    stores: Vec<Store<'a>>,
    /// The stores and copies to an address a fixed distance from some function's `sp`.
    framed: HashMap<usize, (usize, i64)>,
    /// Whether the walk came to memory whose stores it doesn't know.
    asked: Cell<bool>,
}

/// The name without condition and width, and whether the instruction always runs.
fn base(i: &Instruction, isa: Isa) -> (&str, bool) {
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

fn is_copy(step: &Step) -> bool {
    is_call(step.name)
        && matches!(step.ops.first(), Some(Operand::Sym(to, 0)) if COPIES.contains(&to.as_str()))
}

fn to_pc(o: &Operand) -> bool {
    match o {
        Operand::Reg(g) => g.n == PC,
        Operand::Regs(list) => list.iter().any(|g| g.n == PC),
        _ => false,
    }
}

/// Whether this jumps to an address from a table or worked out.
fn computes(step: &Step) -> bool {
    match step.name {
        "br" | "tbb" | "tbh" => true,
        "mov" | "ldr" | "add" | "sub" => step.ops.first().is_some_and(to_pc) && !returns(step),
        _ => false,
    }
}

/// Whether nothing runs on into the next line.
fn leaves(step: &Step) -> bool {
    step.always && (step.name == "b" || returns(step) || computes(step))
}

/// Whether this goes back to the caller.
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

/// The register `[x1, x2]` adds to the base, when either may be the address.
fn index(ops: &[Operand]) -> Option<u8> {
    ops.iter().find_map(|o| match o {
        Operand::Mem {
            offset: Offset::Reg(g, None),
            ..
        } => Some(g.n),
        _ => None,
    })
}

/// Every register an instruction names.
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

/// `chain` with `by` added to the value it starts from.
fn plus(mut chain: Chain, by: Option<i64>) -> Chain {
    chain[0] = chain[0].zip(by).map(|(a, b)| a + b);
    chain
}

/// The chain of an address that a value with this `chain` is loaded from.
fn loaded(offset: Option<i64>, chain: &Chain) -> Chain {
    let mut out = Vec::with_capacity(chain.len() + 1);
    out.push(offset);
    out.extend_from_slice(chain);
    out
}

/// The loads in `lines` that may read one of the `code` labels' instructions.
pub(crate) fn reads<'a>(
    items: &'a [Item],
    lines: &'a [Line<'a>],
    code: &'a HashSet<&'a str>,
    isa: Isa,
) -> Vec<Read> {
    let steps: Vec<Option<Step>> = (lines.iter())
        .map(|line| match line.kind {
            ItemKind::Instr(i) => Some(Step::new(i, isa)),
            _ => None,
        })
        .collect();
    let memory = Memory::new(items, isa);
    let is_code = |name: &str| code.contains(name.trim_end_matches(GOT_SLOT));
    let taken = memory.names().any(is_code)
        || steps.iter().flatten().any(|s| {
            !is_call(s.name)
                && !is_jump(s.name)
                && (s.ops.iter().filter_map(named)).any(|(n, _)| is_code(n))
        });
    if !taken {
        return Vec::new();
    }
    let mut search = Search {
        lines,
        code,
        isa,
        memory,
        functions: functions(items),
        calls: HashMap::new(),
        jumps: HashMap::new(),
        tabled: tabled(items),
        labels: HashMap::new(),
        stores: Vec::new(),
        framed: HashMap::new(),
        asked: Cell::new(false),
        steps: Vec::new(),
    };
    for (at, line) in lines.iter().enumerate() {
        if let ItemKind::Label(name) = line.kind {
            search.labels.insert(name, at);
        }
        let Some(step) = &steps[at] else { continue };
        let Some((to, _)) = step.ops.last().and_then(named) else {
            continue;
        };
        if is_call(step.name) {
            search.functions.insert(to);
            search.calls.entry(to).or_default().push(at);
        } else if is_jump(step.name) {
            search.jumps.entry(to).or_default().push(at);
        }
    }
    search.steps = steps;
    let mut found = search.found();
    if search.asked.get() {
        search.framed = search.framed();
        // The second time also finds the stores through a pointer that was stored itself.
        for _ in 0..2 {
            search.stores = search.stores();
        }
        found = search.found();
    }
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
            found.extend(args.iter().filter_map(|a| match a {
                Arg::Expr(e) => e.sym.as_deref(),
                _ => None,
            }));
        }
    }
    found
}

/// The labels said to be functions.
fn functions(items: &[Item]) -> HashSet<&str> {
    let mut found = HashSet::new();
    for item in items {
        if let ItemKind::Directive { name, args } = &item.kind
            && matches!(name.as_str(), ".globl" | ".global" | ".type")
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
    fn found(&self) -> Vec<Read> {
        let mut left = Vec::new();
        for (at, step) in self.steps.iter().enumerate() {
            if let Some(step) = step {
                self.starts(at, step, &mut left);
            }
        }
        let mut found = Vec::new();
        for (root, offset) in self.roots(left) {
            if let Root::Label(name) = root
                && self.code.contains(name)
            {
                found.push((name.to_string(), offset));
            }
        }
        found
    }

    /// The addresses `step` reads from.
    fn starts(&self, at: usize, step: &Step<'a>, left: &mut Vec<Todo<'a>>) {
        let mut reg = |n: u8, offset| {
            if n < SP {
                left.push(Todo::Walk(at, Place::Reg(n), vec![offset]));
            }
        };
        if matches!(step.name, "svc" | "swi") {
            (0..6).for_each(|n| reg(n, None));
        } else if is_copy(step) {
            reg(1, None);
        } else if is_call(step.name) {
            if matches!(step.ops.first(), Some(Operand::Sym(to, 0)) if READERS.contains(&to.as_str()))
            {
                reg(0, None);
                reg(1, None);
            }
        } else if let Some(t) = step.transfer.as_ref().filter(|t| !t.store) {
            reg(t.base, t.offset);
            if let Some(g) = index(step.ops).filter(|_| t.base != PC) {
                reg(g, None);
            }
            for o in step.ops {
                match o {
                    Operand::Mem {
                        offset: Offset::Reloc(Reloc::Lo12, name, by),
                        ..
                    }
                    | Operand::Sym(name, by) => {
                        left.push(Todo::Reach(Root::Label(name), vec![Some(*by)]));
                    }
                    _ => {}
                }
            }
        }
    }

    /// Where the address of each store and copy starts.
    fn stores(&self) -> Vec<Store<'a>> {
        let mut out = Vec::new();
        for (at, step) in self.steps.iter().enumerate() {
            let Some(step) = step else { continue };
            let start = match &step.transfer {
                Some(t) if t.store && !t.pieces.is_empty() => (t.base, t.offset),
                None if is_copy(step) => (0, Some(0)),
                _ => continue,
            };
            if let Some(&(frame, by)) = self.framed.get(&at)
                && let Some(offset) = start.1
            {
                out.push(Store {
                    at,
                    root: Root::Frame(frame),
                    offset: Some(by + offset),
                });
                continue;
            }
            let mut left = Vec::new();
            if start.0 <= SP {
                left.push(Todo::Walk(at, Place::Reg(start.0), vec![start.1]));
            }
            for o in step.ops {
                if let Operand::Mem {
                    offset: Offset::Reloc(Reloc::Lo12, name, by),
                    ..
                } = o
                {
                    left.push(Todo::Reach(Root::Label(name), vec![Some(*by)]));
                }
            }
            let roots = self.roots(left).into_iter();
            out.extend(roots.map(|(root, offset)| Store { at, root, offset }));
        }
        out
    }

    /// Follows each value back to where it starts.
    fn roots(&self, mut left: Vec<Todo<'a>>) -> HashSet<(Root<'a>, Option<i64>)> {
        let mut found = HashSet::new();
        let mut reached = HashSet::new();
        let mut seen = Seen::default();
        while let Some(todo) = left.pop() {
            match todo {
                Todo::Walk(_, _, chain) if chain.len() > DEPTH => {}
                Todo::Walk(from, place, chain) => {
                    self.walk(from, place, chain, &mut seen, &mut left);
                }
                Todo::Reach(root, chain) if chain.len() == 1 => {
                    found.insert((root, chain[0]));
                }
                Todo::Reach(root, chain) => {
                    if reached.insert((root, chain.clone())) {
                        self.load(root, chain, &mut left);
                    }
                }
            }
        }
        found
    }

    /// Goes on from what memory may hold at `root` plus the first number of `chain`.
    fn load(&self, root: Root<'a>, chain: Chain, left: &mut Vec<Todo<'a>>) {
        let (offset, rest) = (chain[0], chain[1..].to_vec());
        if let Root::Label(name) = root {
            if let Some(symbol) = name.strip_suffix(GOT_SLOT) {
                left.push(Todo::Reach(Root::Label(symbol), rest));
                return;
            }
            for (name, by) in self.memory.words(name, offset) {
                left.push(Todo::Reach(Root::Label(name), plus(rest.clone(), by)));
            }
        }
        self.asked.set(true);
        for store in &self.stores {
            let Some(past) = self.past((root, offset), (store.root, store.offset)) else {
                continue;
            };
            let step = self.steps[store.at].as_ref();
            match step.and_then(|s| s.transfer.as_ref()) {
                Some(t) => {
                    let places = t.at(past).into_iter();
                    left.extend(places.map(|p| Todo::Walk(store.at, p, rest.clone())));
                }
                None if past.is_none_or(|n| n >= 0) => {
                    left.push(Todo::Walk(store.at, Place::Reg(1), loaded(past, &rest)));
                }
                None => {}
            }
        }
    }

    /// How far one address is past another, if they may be in the same thing: `None` inside is
    /// any distance.
    fn past(&self, a: (Root<'a>, Option<i64>), b: (Root<'a>, Option<i64>)) -> Option<Option<i64>> {
        match (a.0, b.0) {
            (Root::Label(x), Root::Label(y)) if x != y => self.memory.past((x, a.1), (y, b.1)),
            (x, y) => (x == y).then(|| a.1.zip(b.1).map(|(m, n)| m - n)),
        }
    }

    fn walk(
        &self,
        from: usize,
        place: Place,
        mut chain: Chain,
        seen: &mut Seen,
        left: &mut Vec<Todo<'a>>,
    ) {
        for at in (0..from).rev() {
            if let ItemKind::Label(name) = self.lines[at].kind {
                if !seen.first(at, place, &mut chain) {
                    return;
                }
                if self.enter(at, name, place, &chain, left) {
                    return;
                }
                continue;
            }
            let Some(step) = &self.steps[at] else {
                continue;
            };
            if step.named & place.bit() == 0 {
                continue;
            }
            if !seen.first(at, place, &mut chain) {
                return;
            }
            let ends = match place {
                Place::Reg(n) => self.register(at, step, n, &mut chain, left),
                Place::Vec(..) => vector(at, step, place, &chain, left),
            };
            if ends && step.always {
                return;
            }
        }
        if place == Place::Reg(SP) {
            left.push(Todo::Reach(Root::Frame(0), chain));
        }
    }

    /// Goes on to where the label at `at` is reached from, and reports whether that's all of it.
    fn enter(
        &self,
        at: usize,
        name: &str,
        place: Place,
        chain: &Chain,
        left: &mut Vec<Todo<'a>>,
    ) -> bool {
        let function = self.functions.contains(name);
        let jumps = self.jumps.get(name).map_or(&[][..], Vec::as_slice);
        if place == Place::Reg(SP) && function {
            left.push(Todo::Reach(Root::Frame(at), chain.clone()));
            return true;
        }
        let args = if self.isa == Isa::A64 { 8 } else { 4 };
        let calls = match place {
            Place::Reg(n) if n < args => self.calls.get(name).map_or(&[][..], Vec::as_slice),
            _ => &[],
        };
        let sites = jumps.iter().chain(calls);
        left.extend(sites.map(|&site| Todo::Walk(site, place, chain.clone())));
        let mut above = (0..at).rev().filter_map(|k| self.steps[k].as_ref());
        if above.next().is_some_and(|step| !leaves(step)) {
            return false;
        }
        let tables = if self.tabled.contains(name) && !function {
            self.computed(at)
        } else {
            Vec::new()
        };
        left.extend((tables.iter()).map(|&site| Todo::Walk(site, place, chain.clone())));
        // Any other label nobody names in a jump may still be reached somehow.
        function || !jumps.is_empty() || !tables.is_empty()
    }

    /// Goes on from where `step` got register `n` from, changing `chain` for what it adds to it.
    /// Reports whether the value before `step` is of no more interest.
    fn register(
        &self,
        at: usize,
        step: &Step<'a>,
        n: u8,
        chain: &mut Chain,
        left: &mut Vec<Todo<'a>>,
    ) -> bool {
        let reg = |n: u8, chain: Chain| Todo::Walk(at, Place::Reg(n), chain);
        if is_call(step.name) || matches!(step.name, "svc" | "swi") {
            if n == 0 {
                left.push(Todo::Reach(Root::Call(at), chain.clone()));
                self.results(step, chain, left);
            }
            let kept = self.kept(n);
            return !(kept || n == SP || !is_call(step.name) && n != 0);
        }
        if let Some(t) = &step.transfer {
            if !t.store && t.pieces.iter().any(|p| p.place == Place::Reg(n)) {
                load(at, step, t, Place::Reg(n), chain, left);
                return true;
            }
            if n != t.base {
                return !t.store && matches!(step.ops.first(), Some(Operand::Reg(g)) if g.n == n);
            }
            if let Some(by) = t.change {
                *chain = plus(std::mem::take(chain), by);
            }
            if !t.store || chain.len() == 1 {
                return false;
            }
            let past = chain[0].zip(t.offset).map(|(a, b)| a - b);
            let places = t.at(past);
            let all = past.is_some() && !places.is_empty();
            left.extend(
                (places.into_iter()).map(|place| Todo::Walk(at, place, chain[1..].to_vec())),
            );
            return all;
        }
        let compares = matches!(
            step.name,
            "cmp" | "cmn" | "tst" | "teq" | "ccmp" | "ccmn" | "cbz" | "cbnz" | "tbz" | "tbnz"
        );
        let writes = matches!(step.ops.first(), Some(Operand::Reg(g)) if g.n == n);
        if compares || !writes {
            return false;
        }
        let plain = step.name.trim_end_matches('s');
        let moves = matches!(plain, "mov" | "movw" | "adr" | "adrp" | "csel");
        let sums = matches!(
            plain,
            "add" | "sub" | "bic" | "and" | "orr" | "movt" | "movk"
        );
        if !(moves || sums) {
            return true;
        }
        let values = step.ops.iter();
        let values = values.filter(|o| !matches!(o, Operand::Modifier(_)));
        let alone = values.clone().count() == 2 && sums;
        let by = match (plain, step.ops.last()) {
            ("add", Some(Operand::Imm(n))) => Some(*n),
            ("sub", Some(Operand::Imm(n))) => Some(-*n),
            ("add" | "sub", Some(Operand::Reg(_) | Operand::Modifier(_))) => None,
            _ => Some(0),
        };
        if alone {
            left.push(reg(n, plus(chain.clone(), by)));
        }
        for o in values.skip(1) {
            match (o, named(o)) {
                (Operand::Reg(g), _) if g.n <= SP => {
                    left.push(reg(g.n, plus(chain.clone(), by)));
                }
                // The low half of an address comes with the high half.
                (Operand::Reloc(..), _) if sums => {}
                (_, Some((name, by))) => {
                    let chain = plus(chain.clone(), Some(by));
                    left.push(Todo::Reach(Root::Label(name), chain));
                }
                _ => {}
            }
        }
        true
    }

    /// Whether functions leave register `n` as it was.
    fn kept(&self, n: u8) -> bool {
        if self.isa == Isa::A64 {
            (19..30).contains(&n)
        } else {
            (4..12).contains(&n)
        }
    }

    /// The computed jumps in the function around `at`.
    fn computed(&self, at: usize) -> Vec<usize> {
        let starts = |&k: &usize| matches!(self.lines[k].kind, ItemKind::Label(name) if self.functions.contains(name.as_str()));
        let start = (0..at).rev().find(starts).unwrap_or(0);
        let end = (at..self.lines.len()).find(starts);
        (start..end.unwrap_or(self.lines.len()))
            .filter(|&k| self.steps[k].as_ref().is_some_and(computes))
            .collect()
    }

    /// Whether the label at `at` is only reached by jumps and calls.
    fn cut(&self, at: usize, name: &str) -> bool {
        let mut above = (0..at).rev().filter_map(|k| self.steps[k].as_ref());
        above.next().is_none_or(leaves)
            && (self.functions.contains(name) || self.jumps.contains_key(name))
    }

    /// Goes on from what the function `step` calls returns, if it is in the program.
    fn results(&self, step: &Step, chain: &Chain, left: &mut Vec<Todo<'a>>) {
        let Some(Operand::Sym(to, 0)) = step.ops.first() else {
            return;
        };
        let Some(&start) = self.labels.get(to.as_str()) else {
            return;
        };
        for at in start + 1..self.lines.len() {
            match (self.lines[at].kind, &self.steps[at]) {
                (ItemKind::Label(name), _) if self.functions.contains(name.as_str()) => break,
                (_, Some(step)) if returns(step) => {
                    left.push(Todo::Walk(at, Place::Reg(0), chain.clone()));
                }
                _ => {}
            }
        }
    }
}

/// Goes on from the address `step` loads `place` from.
fn load<'a>(
    at: usize,
    step: &Step<'a>,
    t: &Transfer,
    place: Place,
    chain: &Chain,
    left: &mut Vec<Todo<'a>>,
) {
    let past = t.pieces.iter().find_map(|p| p.holds(place));
    let mut reg = |n: u8, offset| {
        if n <= SP {
            left.push(Todo::Walk(at, Place::Reg(n), loaded(offset, chain)));
        }
    };
    let Some(address) = step.ops.iter().find(|o| {
        matches!(
            o,
            Operand::Mem { .. } | Operand::Sym(..) | Operand::Literal(_)
        )
    }) else {
        reg(t.base, t.offset.zip(past).map(|(a, b)| a + b));
        return;
    };
    match address {
        Operand::Literal(value) => {
            if let Some((name, by)) = named(value) {
                let chain = plus(chain.clone(), Some(by));
                left.push(Todo::Reach(Root::Label(name), chain));
            }
        }
        Operand::Sym(name, by) => {
            let offset = past.map(|past| by + past);
            left.push(Todo::Reach(Root::Label(name), loaded(offset, chain)));
        }
        Operand::Mem {
            offset: Offset::Reloc(reloc, name, by),
            ..
        } => {
            let chain = if *reloc == Reloc::GotLo12 {
                plus(chain.clone(), Some(*by))
            } else {
                loaded(past.map(|past| by + past), chain)
            };
            left.push(Todo::Reach(Root::Label(name), chain));
        }
        Operand::Mem { .. } => {
            reg(t.base, t.offset.zip(past).map(|(a, b)| a + b));
            if let Some(g) = index(step.ops) {
                reg(g, None);
            }
        }
        _ => {}
    }
}

/// Goes on from where `step` got part of a vector register from, and reports whether it did.
fn vector<'a>(
    at: usize,
    step: &Step<'a>,
    place: Place,
    chain: &Chain,
    left: &mut Vec<Todo<'a>>,
) -> bool {
    match &step.transfer {
        Some(t) if t.store => false,
        Some(t) => {
            let loads = t.pieces.iter().any(|p| p.holds(place).is_some());
            if loads {
                load(at, step, t, place, chain, left);
            }
            loads
        }
        None => {
            let first = std::slice::from_ref(match step.ops.first() {
                Some(o) if !is_call(step.name) => o,
                _ => return is_call(step.name),
            });
            registers(first) & place.bit() != 0
        }
    }
}

/// The offsets already followed from each place and what is loaded after them.
#[derive(Default)]
struct Seen(HashMap<(usize, Place, Chain), Vec<Option<i64>>>);

impl Seen {
    /// Whether this is new. An offset that keeps changing, as in a loop, becomes `None`.
    fn first(&mut self, at: usize, place: Place, chain: &mut Chain) -> bool {
        let offsets = self.0.entry((at, place, chain[1..].to_vec())).or_default();
        if offsets.contains(&None) || offsets.contains(&chain[0]) {
            return false;
        }
        if offsets.len() == OFFSETS {
            chain[0] = None;
        }
        offsets.push(chain[0]);
        true
    }
}

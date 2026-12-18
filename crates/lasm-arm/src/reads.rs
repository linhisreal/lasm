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

use std::cell::{Cell, RefCell};
use std::collections::{HashMap, HashSet};
use std::rc::Rc;

use lasm_asm::{Arg, ItemKind};

use crate::a32::decode::decode;
use crate::a32::native::{Line, is_data};
use crate::a64::lower::copy::{self, Kind};
use crate::a64::lower::extension::plain;
use crate::a64::lower::labels::named;
use crate::a64::parser::{Form, GOT_SLOT, Instruction, Item, Offset, Operand, PC, Reloc, SP};
use crate::common::Isa;
use crate::common::cond::Cond;
pub(crate) use copies::copies;
use memory::Memory;
use transfer::{Transfer, pair, pieces, transfer};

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

/// The most loads followed one by one, as in `a->b->c`. Longer paths stand for any with the same
/// start and end.
const DEPTH: usize = 4;
/// The most offsets followed at one place before taking the offset for one that changes.
const OFFSETS: usize = 4;

/// Something that holds an address: a register, or eight bytes of a vector register.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
enum Place {
    Reg(u8),
    Vec(u8, i64),
}

/// What happens to a value before the program reads through it: each link adds its number, with a
/// load between one and the next. The first link is never one of `many`.
type Chain = Vec<Link>;

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
struct Link {
    /// `None` stands for any number.
    by: Option<i64>,
    /// Whether this stands for one or more such links, as in a loop over a list.
    many: bool,
}

fn link(by: Option<i64>) -> Link {
    Link { by, many: false }
}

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
    /// The value of a register at every indirect call, and at every return from one.
    Passed(u8, Chain),
    Returned(u8, Chain),
}

type Roots<'a> = HashSet<(Root<'a>, Option<i64>)>;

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

/// What roots must have in common to be in the same thing.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
enum Home {
    Section(Option<usize>),
    Call(usize),
    Frame(usize),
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
    /// The functions whose address the program takes, and the calls and jumps that may go there.
    taken: Vec<&'a str>,
    indirect: Vec<usize>,
    /// Where each function called so far returns.
    ends: RefCell<HashMap<&'a str, Rc<[usize]>>>,
    stores: Vec<Store<'a>>,
    /// The stores to each root, with those to labels under the section.
    stored: HashMap<Home, Vec<usize>>,
    /// Where what indirect calls pass and return starts, which many walks come to.
    shared: RefCell<HashMap<(bool, u8, Chain), Rc<Roots<'a>>>>,
    /// The stores and copies to an address a fixed distance from some function's `sp`.
    framed: HashMap<usize, (usize, i64)>,
    /// The functions that may go through their arguments in memory.
    variadic: HashSet<usize>,
    /// Whether the walk came to memory whose stores it doesn't know.
    asked: Cell<bool>,
    /// Whether it came to memory nothing it knows of writes.
    lost: Cell<bool>,
}

/// The name without condition and width, and whether the instruction always runs.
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

/// The registers with the target and the source of a copy: a call, or the first of the `cpy`
/// instructions, before which both are where the copy starts.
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

/// Whether the result is a number that no address can be worked out from.
fn is_number(name: &str) -> bool {
    matches!(name, "clz" | "cls" | "cset" | "mrs")
}

/// Whether this goes to a function by its address.
fn is_indirect(step: &Step) -> bool {
    match (step.name, step.ops) {
        ("blr" | "blx" | "br", [Operand::Reg(_)]) => true,
        ("bx", [Operand::Reg(g)]) => g.n != LR,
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
    chain[0].by = chain[0].by.zip(by).map(|(a, b)| a + b);
    chain
}

/// The chain of an address that a value with this `chain` is loaded from.
fn loaded(offset: Option<i64>, chain: &Chain) -> Chain {
    let mut out = Vec::with_capacity(chain.len() + 1);
    if let [a, b, ..] = chain[..]
        && a.by == offset
        && b.by == offset
    {
        out.extend_from_slice(chain);
        out[1].many = true;
        return out;
    }
    out.push(link(offset));
    out.extend_from_slice(chain);
    if out.len() > DEPTH {
        let any = Link {
            by: None,
            many: true,
        };
        out.splice(DEPTH - 2..out.len() - 1, [any]);
    }
    out
}

/// What is left of a chain after its first load.
fn rest(chain: &Chain) -> Vec<Chain> {
    let mut once = chain[1..].to_vec();
    let Some(next) = once.first_mut().filter(|l| l.many) else {
        return vec![once];
    };
    next.many = false;
    let mut again = vec![*next];
    again.extend_from_slice(&chain[1..]);
    vec![once, again]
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
    taken.retain(|n| !n.starts_with(".L"));
    taken.sort_unstable();
    taken.dedup();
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
        taken,
        indirect: Vec::new(),
        ends: RefCell::default(),
        stores: Vec::new(),
        stored: HashMap::new(),
        shared: RefCell::default(),
        framed: HashMap::new(),
        variadic: HashSet::new(),
        asked: Cell::new(false),
        lost: Cell::new(false),
        steps: Vec::new(),
    };
    for (at, line) in lines.iter().enumerate() {
        if let ItemKind::Label(name) = line.kind {
            search.labels.insert(name, at);
        }
        let Some(step) = &steps[at] else { continue };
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
    let mut found = search.found();
    let mut strays = Vec::new();
    if search.asked.get() {
        (search.framed, search.variadic) = search.framed();
        // The second time also finds the stores through a pointer that was stored itself.
        for _ in 0..2 {
            search.stores = search.stores(&mut strays);
            search.stored.clear();
            for (k, store) in search.stores.iter().enumerate() {
                let home = search.home(store.root);
                search.stored.entry(home).or_default().push(k);
            }
            search.shared.borrow_mut().clear();
        }
        search.lost.set(false);
        found = search.found();
        found.extend(search.stored_code(&strays));
    }
    // Something stored where it can't tell may be what the program then loads from there.
    if search.lost.get() && !strays.is_empty() {
        found.extend(search.taken.iter().map(|name| (name.to_string(), None)));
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
        for (root, offset) in self.roots(left, false) {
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
                left.push(Todo::Walk(at, Place::Reg(n), vec![link(offset)]));
            }
        };
        if matches!(step.name, "svc" | "swi") {
            let read = match (self.isa, self.number(at)) {
                (Isa::A64, Some(64)) | (Isa::A32, Some(4)) => 1..2,
                (Isa::A64, Some(93 | 94)) | (Isa::A32, Some(1 | 248)) => 0..0,
                _ => 0..6,
            };
            read.for_each(|n| reg(n, None));
        } else if let Some((_, from)) = copied(step) {
            reg(from, None);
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
                        left.push(Todo::Reach(Root::Label(name), vec![link(Some(*by))]));
                    }
                    _ => {}
                }
            }
        }
    }

    /// The number of the system call at a line, if it was just set.
    fn number(&self, at: usize) -> Option<i64> {
        let holds = if self.isa == Isa::A64 { 8 } else { 7 };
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

    /// The code addresses that the stores at some lines may put in memory.
    fn stored_code(&self, at: &[usize]) -> Vec<Read> {
        let mut left = Vec::new();
        for &at in at {
            let step = self.steps[at].as_ref();
            for piece in step
                .and_then(|s| s.transfer.as_ref())
                .iter()
                .flat_map(|t| &t.pieces)
            {
                left.push(Todo::Walk(at, piece.place, vec![link(Some(0))]));
            }
        }
        let labels = self
            .roots(left, false)
            .into_iter()
            .filter_map(|(root, _)| match root {
                Root::Label(name) if self.taken.binary_search(&name).is_ok() => {
                    Some((name.to_string(), None))
                }
                _ => None,
            });
        labels.collect()
    }

    /// Where the address of each store and copy starts. Those that start nowhere known go in
    /// `strays`.
    fn stores(&self, strays: &mut Vec<usize>) -> Vec<Store<'a>> {
        let mut out = Vec::new();
        strays.clear();
        for (at, step) in self.steps.iter().enumerate() {
            let Some(step) = step else { continue };
            let start = match (&step.transfer, copied(step)) {
                (Some(t), _) if t.store && !t.pieces.is_empty() => (t.base, t.offset),
                (None, Some((to, _))) => (to, Some(0)),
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
                left.push(Todo::Walk(at, Place::Reg(start.0), vec![link(start.1)]));
            }
            for o in step.ops {
                if let Operand::Mem {
                    offset: Offset::Reloc(Reloc::Lo12, name, by),
                    ..
                } = o
                {
                    left.push(Todo::Reach(Root::Label(name), vec![link(Some(*by))]));
                }
            }
            let roots = self.roots(left, true);
            if roots.is_empty() {
                strays.push(at);
            }
            let roots = roots.into_iter();
            out.extend(roots.map(|(root, offset)| Store { at, root, offset }));
        }
        out
    }

    /// Follows each value back to where it starts.
    fn roots(&self, mut left: Vec<Todo<'a>>, share: bool) -> Roots<'a> {
        let mut found = HashSet::new();
        let mut reached = HashSet::new();
        let mut shared = HashSet::new();
        let mut seen = Seen::default();
        while let Some(todo) = left.pop() {
            let todo = match todo {
                Todo::Reach(Root::Label(name), chain) => {
                    let (name, past) = self.memory.label_of(name);
                    Todo::Reach(Root::Label(name), plus(chain, Some(past)))
                }
                walk => walk,
            };
            let passed = matches!(todo, Todo::Passed(..));
            match todo {
                Todo::Walk(from, place, chain) => {
                    self.walk(from, place, chain, &mut seen, &mut left);
                }
                Todo::Passed(n, chain) | Todo::Returned(n, chain) if share => {
                    let key = (passed, n, chain);
                    if !shared.insert(key.clone()) {
                        continue;
                    }
                    let known = self.shared.borrow().get(&key).cloned();
                    let roots = known.unwrap_or_else(|| {
                        let (_, n, chain) = key.clone();
                        let start = if passed {
                            Todo::Passed(n, chain)
                        } else {
                            Todo::Returned(n, chain)
                        };
                        let roots = Rc::new(self.roots(vec![start], false));
                        self.shared.borrow_mut().insert(key, roots.clone());
                        roots
                    });
                    found.extend(roots.iter().copied());
                }
                Todo::Passed(n, chain) | Todo::Returned(n, chain) => {
                    if shared.insert((passed, n, chain.clone())) {
                        let ends;
                        let sites = if passed {
                            &self.indirect[..]
                        } else {
                            ends = self.ends("");
                            &ends
                        };
                        let walk = |&at: &usize| Todo::Walk(at, Place::Reg(n), chain.clone());
                        left.extend(sites.iter().map(walk));
                    }
                }
                Todo::Reach(root, chain) if chain.len() == 1 => {
                    found.insert((root, chain[0].by));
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
        let offset = chain[0].by;
        let before = left.len();
        if let Root::Label(name) = root {
            if let Some(symbol) = name.strip_suffix(GOT_SLOT) {
                let rest = rest(&chain).into_iter();
                left.extend(rest.map(|rest| Todo::Reach(Root::Label(symbol), rest)));
                return;
            }
            for (name, by) in self.memory.words(name, offset) {
                for rest in rest(&chain) {
                    left.push(Todo::Reach(Root::Label(name), plus(rest, by)));
                }
            }
        }
        // Arguments that didn't fit in registers are the caller's.
        if let Root::Frame(at) = root
            && offset.map_or(self.variadic.contains(&at), |n| n >= 0)
            && let ItemKind::Label(name) = self.lines[at].kind
        {
            self.callers(name, SP, &chain, left);
        }
        self.asked.set(true);
        let stores = self
            .stored
            .get(&self.home(root))
            .map_or(&[][..], Vec::as_slice);
        for store in stores.iter().map(|&k| &self.stores[k]) {
            let Some(past) = self.past((root, offset), (store.root, store.offset)) else {
                continue;
            };
            let step = self.steps[store.at].as_ref();
            for rest in rest(&chain) {
                match step.and_then(|s| s.transfer.as_ref()) {
                    Some(t) => {
                        let places = t.at(past).into_iter();
                        left.extend(places.map(|p| Todo::Walk(store.at, p, rest.clone())));
                    }
                    None if past.is_none_or(|n| n >= 0) => {
                        let from = step.and_then(copied).map_or(1, |(_, from)| from);
                        left.push(Todo::Walk(store.at, Place::Reg(from), loaded(past, &rest)));
                    }
                    None => {}
                }
            }
        }
        if left.len() == before {
            self.lost.set(true);
        }
    }

    fn home(&self, root: Root) -> Home {
        match root {
            Root::Label(name) => Home::Section(self.memory.section(name)),
            Root::Call(at) => Home::Call(at),
            Root::Frame(at) => Home::Frame(at),
        }
    }

    /// Goes on from register `n` at the calls that may go to a function.
    fn callers(&self, name: &str, n: u8, chain: &Chain, left: &mut Vec<Todo<'a>>) {
        let direct = self.calls.get(name).map_or(&[][..], Vec::as_slice);
        left.extend((direct.iter()).map(|&at| Todo::Walk(at, Place::Reg(n), chain.clone())));
        if self.taken.binary_search(&name).is_ok() {
            left.push(Todo::Passed(n, chain.clone()));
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
                Place::Vec(..) => self.vector(at, step, place, &chain, left),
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
        // x8 holds where to put a large result.
        let args = if self.isa == Isa::A64 { 9 } else { 4 };
        if let Place::Reg(n) = place
            && n < args
        {
            self.callers(name, n, chain, left);
        }
        left.extend((jumps.iter()).map(|&site| Todo::Walk(site, place, chain.clone())));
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
            }
            if n < 2 && is_call(step.name) {
                match step.ops.first() {
                    Some(Operand::Sym(to, 0)) => {
                        let ends = self.ends(self.memory.label_of(to).0);
                        let walk = |&at: &usize| Todo::Walk(at, Place::Reg(n), chain.clone());
                        left.extend(ends.iter().map(walk));
                    }
                    Some(Operand::Reg(_)) => left.push(Todo::Returned(n, chain.clone())),
                    _ => {}
                }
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
            let past = chain[0].by.zip(t.offset).map(|(a, b)| a - b);
            let places = t.at(past);
            for rest in rest(chain) {
                left.extend((places.iter()).map(|&place| Todo::Walk(at, place, rest.clone())));
            }
            // Something else may have written there since.
            return false;
        }
        if copy::parse(step.name).is_some() {
            *chain = plus(std::mem::take(chain), None);
            return false;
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
        let moves = matches!(
            plain,
            "mov" | "movw" | "adr" | "adrp" | "csel" | "fmov" | "umov" | "vmov"
        );
        let sums = matches!(
            plain,
            "add" | "sub" | "bic" | "and" | "orr" | "movt" | "movk"
        );
        if is_number(step.name) {
            return true;
        }
        // Whatever else is done to an address, it may be undone later.
        let other = !(moves || sums);
        let values = step.ops.iter();
        let values = values.filter(|o| !matches!(o, Operand::Modifier(_)));
        let alone = values.clone().count() == 2 && !moves
            || matches!(plain, "bfi" | "bfxil" | "bfc" | "bfm");
        let by = match (plain, step.ops.last()) {
            _ if other => None,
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
                (Operand::Vector(_) | Operand::Lane(..), _) => {
                    let places = places(o).into_iter();
                    left.extend(places.map(|p| Todo::Walk(at, p, plus(chain.clone(), by))));
                }
                // The low half of an address comes with the high half.
                (Operand::Reloc(reloc, ..), _) if sums && *reloc != Reloc::Hi12 => {}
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

    /// Where a function returns, also from others it jumps to; for no name, any with its address
    /// taken.
    fn ends(&self, name: &'a str) -> Rc<[usize]> {
        if let Some(known) = self.ends.borrow().get(name) {
            return known.clone();
        }
        let mut ends = Vec::new();
        let mut seen = HashSet::from([name]);
        let mut left = vec![name];
        while let Some(name) = left.pop() {
            let mut add = |name: &'a str| {
                if seen.insert(name) {
                    left.push(name);
                }
            };
            if name.is_empty() {
                self.taken.iter().for_each(|name| add(name));
                continue;
            }
            let Some(&start) = self.labels.get(name) else {
                continue;
            };
            for at in start + 1..self.lines.len() {
                match (self.lines[at].kind, &self.steps[at]) {
                    (ItemKind::Label(name), _) if self.functions.contains(name.as_str()) => break,
                    (_, Some(step)) if is_indirect(step) && !is_call(step.name) => add(""),
                    (_, Some(step)) if returns(step) => ends.push(at),
                    (_, Some(step)) if is_jump(step.name) => {
                        if let Some(Operand::Sym(to, 0)) = step.ops.last()
                            && self.functions.contains(to.as_str())
                        {
                            add(to);
                        }
                    }
                    _ => {}
                }
            }
        }
        let ends: Rc<[usize]> = ends.into();
        self.ends.borrow_mut().insert(name, ends.clone());
        ends
    }

    /// Goes on from where `step` got part of a vector register from, and reports whether the value
    /// before `step` is of no more interest.
    fn vector(
        &self,
        at: usize,
        step: &Step<'a>,
        place: Place,
        chain: &Chain,
        left: &mut Vec<Todo<'a>>,
    ) -> bool {
        if let Some(t) = &step.transfer {
            let loads = !t.store && t.pieces.iter().any(|p| p.holds(place).is_some());
            if loads {
                load(at, step, t, place, chain, left);
            }
            return loads;
        }
        if is_call(step.name) {
            return true;
        }
        let Some(first) = step.ops.first() else {
            return false;
        };
        let mut written = Vec::new();
        pieces(first, &mut written, &mut 0);
        let Some(past) = written.iter().find_map(|p| p.holds(place)) else {
            // A write to a scalar clears the rest.
            return self.isa == Isa::A64
                && matches!(first, Operand::Vector(v) if !matches!(v.form, Form::Element(..)))
                && registers(std::slice::from_ref(first)) & place.bit() != 0;
        };
        let moves = matches!(
            step.name,
            "mov" | "fmov" | "vmov" | "dup" | "vdup" | "ins" | "umov"
        );
        let by = moves.then_some(0);
        for o in &step.ops[1..] {
            match o {
                Operand::Reg(g) if g.n <= SP => {
                    let chain = plus(chain.clone(), by);
                    left.push(Todo::Walk(at, Place::Reg(g.n), chain));
                }
                _ => {
                    let mut from = Vec::new();
                    pieces(o, &mut from, &mut 0);
                    let whole = matches!(o, Operand::Vector(v) if v.bytes() as i64 > past);
                    let past = (moves && whole).then_some(past);
                    let places = transfer::at(&from, past).into_iter();
                    left.extend(places.map(|p| Todo::Walk(at, p, plus(chain.clone(), by))));
                }
            }
        }
        true
    }
}

/// Every part of the vector registers an operand names.
fn places(o: &Operand) -> Vec<Place> {
    let mut all = Vec::new();
    pieces(o, &mut all, &mut 0);
    transfer::at(&all, None)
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

/// The offsets already followed from each place and what is loaded after them.
#[derive(Default)]
struct Seen(HashMap<(usize, Place, Chain), Vec<Option<i64>>>);

impl Seen {
    /// Whether this is new. An offset that keeps changing, as in a loop, becomes `None`.
    fn first(&mut self, at: usize, place: Place, chain: &mut Chain) -> bool {
        let offsets = self.0.entry((at, place, chain[1..].to_vec())).or_default();
        if offsets.contains(&None) || offsets.contains(&chain[0].by) {
            return false;
        }
        if offsets.len() == OFFSETS {
            chain[0].by = None;
        }
        offsets.push(chain[0].by);
        true
    }
}

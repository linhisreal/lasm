use std::collections::hash_map::Entry;
use std::collections::{BTreeMap, HashMap, HashSet, VecDeque};

use lasm_asm::ItemKind;

use super::cycles::cycles;
use super::memory::Span;
use super::{Place, Read, Root, Search, copied, is_call};
use crate::a64::parser::{GOT_SLOT, Offset, Operand, Reloc, SP};

// Past this many offsets at one place, the offset counts as one that changes.
const OFFSETS: usize = 16;

// Nodes that feed each other are first merged at this many edges.
const MERGE: usize = 2000;

pub(super) type By = Option<i64>;

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
pub(super) enum Key<'a> {
    // What a place holds just before a line, or the memory this far past where it points.
    Value(usize, Place),
    Loaded(usize, Place, By),
    Cell(Home<'a>, Span),
    // What stores put somewhere in a part of a home, and what all its stores put there.
    Blurred(Home<'a>, Span),
    Every(Home<'a>),
    // Register `n` at every call or return that could be of any function whose address is taken.
    Passed(u8, Option<By>),
    Returned(u8, Option<By>),
    // Where a store goes.
    Store(usize),
    Read,
    Stray,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
pub(super) enum Home<'a> {
    Section(usize),
    Unplaced(&'a str),
    Call(usize),
    Frame(usize),
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
pub(super) enum Then {
    Add(By),
    Load(By),
}

#[derive(Clone, Copy)]
pub(super) enum Want {
    Value(By),
    Memory(By),
}

struct Node<'a> {
    key: Key<'a>,
    held: Vec<usize>,
    told: usize,
    seen: Vec<u64>,
    offsets: HashMap<usize, usize>,
    out: Vec<(usize, Then)>,
    filled: bool,
}

pub(super) struct Points<'s, 'a> {
    pub(super) search: &'s Search<'a>,
    nodes: Vec<Node<'a>>,
    merged: Vec<usize>,
    merge_at: usize,
    index: HashMap<Key<'a>, usize>,
    edges: HashSet<(usize, usize, Then)>,
    offsets: HashMap<(usize, Place), Vec<By>>,
    cells: HashMap<Home<'a>, Vec<(usize, Span)>>,
    ranges: HashMap<Home<'a>, Vec<(usize, Span)>>,
    stores: HashMap<Home<'a>, BTreeMap<i64, Vec<(usize, Place)>>>,
    copies: HashMap<Home<'a>, Vec<(usize, Span)>>,
    blurred: HashMap<Home<'a>, Vec<(usize, Span)>>,
    roots: HashMap<Root<'a>, usize>,
    facts: HashMap<(usize, By), usize>,
    known: Vec<(Root<'a>, usize, By)>,
    anywhere: Vec<usize>,
    new: Vec<usize>,
    grown: VecDeque<usize>,
}

pub(super) fn sum(a: By, b: By) -> By {
    a.zip(b).map(|(a, b)| a + b)
}

impl Node<'_> {
    fn sees(&self, fact: usize) -> bool {
        (self.seen.get(fact / 64)).is_some_and(|word| word >> (fact % 64) & 1 != 0)
    }

    fn see(&mut self, fact: usize) -> bool {
        if self.seen.len() <= fact / 64 {
            self.seen.resize(fact / 64 + 1, 0);
        }
        let word = &mut self.seen[fact / 64];
        let new = *word >> (fact % 64) & 1 == 0;
        *word |= 1 << (fact % 64);
        new
    }
}

impl Want {
    pub(super) fn plus(self, by: By) -> Want {
        match self {
            Want::Value(b) => Want::Value(sum(b, by)),
            Want::Memory(b) => Want::Memory(sum(b, by)),
        }
    }

    pub(super) fn offset(self) -> Option<By> {
        match self {
            Want::Value(_) => None,
            Want::Memory(by) => Some(by),
        }
    }
}

pub(super) fn found(search: &Search) -> Vec<Read> {
    let mut points = Points {
        search,
        nodes: Vec::new(),
        merged: Vec::new(),
        merge_at: MERGE,
        index: HashMap::new(),
        edges: HashSet::new(),
        offsets: HashMap::new(),
        cells: HashMap::new(),
        ranges: HashMap::new(),
        stores: HashMap::new(),
        copies: HashMap::new(),
        blurred: HashMap::new(),
        roots: HashMap::new(),
        facts: HashMap::new(),
        known: Vec::new(),
        anywhere: Vec::new(),
        new: Vec::new(),
        grown: VecDeque::new(),
    };
    let read = points.node(Key::Read);
    let stray = points.node(Key::Stray);
    for (at, step) in search.steps.iter().enumerate() {
        if let Some(step) = step {
            points.starts(read, at, step);
        }
    }
    points.solve();
    let mut strays = Vec::new();
    if points.index.keys().any(|key| matches!(key, Key::Cell(..))) {
        let stores = points.add_stores();
        points.solve();
        strays.extend((stores.iter()).filter(|&&(_, node)| points.nodes[node].held.is_empty()));
        for &(at, _) in &strays {
            let step = search.steps[at].as_ref();
            let moved = step.and_then(|s| s.transfer.as_ref());
            for piece in moved.iter().flat_map(|t| &t.pieces) {
                points.go(stray, at, piece.place, Want::Value(Some(0)));
            }
        }
        points.solve();
    }
    // Something stored where it can't tell may be what the program then loads from there.
    if !strays.is_empty() && points.loses(&[read, stray]) {
        return (search.taken.iter())
            .map(|name| (name.to_string(), None))
            .chain(points.labels(read))
            .collect();
    }
    let hidden = points.labels(stray).into_iter();
    let hidden = hidden.filter(|(name, _)| search.taken.binary_search(&name.as_str()).is_ok());
    let mut found: Vec<Read> = hidden.map(|(name, _)| (name, None)).collect();
    found.extend(points.labels(read));
    found
}

impl<'a> Points<'_, 'a> {
    fn labels(&self, node: usize) -> Vec<Read> {
        let held = self.nodes[node].held.iter().map(|&fact| self.known[fact]);
        held.filter_map(|(root, _, by)| match root {
            Root::Label(name) if self.search.code.contains(name) => Some((name.to_string(), by)),
            _ => None,
        })
        .collect()
    }

    fn loses(&mut self, sinks: &[usize]) -> bool {
        let mut from = vec![Vec::new(); self.nodes.len()];
        let mut empty: Vec<bool> = (self.nodes.iter())
            .map(|n| matches!(n.key, Key::Cell(..)) && !n.filled)
            .collect();
        for (a, b, _) in std::mem::take(&mut self.edges) {
            let (above, to) = (self.find(a), self.find(b));
            from[to].push(above);
            if matches!(self.nodes[a].key, Key::Every(_)) && self.nodes[above].filled {
                empty[to] = false;
            }
        }
        let mut seen = vec![false; self.nodes.len()];
        let mut left = sinks.to_vec();
        while let Some(node) = left.pop() {
            if std::mem::replace(&mut seen[node], true) {
                continue;
            }
            if empty[node] {
                return true;
            }
            left.extend(&from[node]);
        }
        false
    }

    pub(super) fn node(&mut self, key: Key<'a>) -> usize {
        match self.index.entry(key) {
            Entry::Occupied(e) => *e.get(),
            Entry::Vacant(e) => {
                let id = *e.insert(self.nodes.len());
                self.merged.push(id);
                self.nodes.push(Node {
                    key,
                    held: Vec::new(),
                    told: 0,
                    seen: Vec::new(),
                    offsets: HashMap::new(),
                    out: Vec::new(),
                    filled: false,
                });
                self.new.push(id);
                id
            }
        }
    }

    fn find(&mut self, mut node: usize) -> usize {
        while self.merged[node] != node {
            self.merged[node] = self.merged[self.merged[node]];
            node = self.merged[node];
        }
        node
    }

    fn merge(&mut self) {
        let mut copies = vec![Vec::new(); self.nodes.len()];
        for (node, to) in copies.iter_mut().enumerate() {
            for k in 0..self.nodes[node].out.len() {
                if let (next, Then::Add(Some(0))) = self.nodes[node].out[k] {
                    to.push(self.find(next));
                }
            }
        }
        for group in cycles(&copies) {
            let into = group[0];
            for &node in &group[1..] {
                self.merged[node] = into;
                let node = &mut self.nodes[node];
                let held = std::mem::take(&mut node.held);
                let mut out = std::mem::take(&mut node.out);
                node.seen = Vec::new();
                self.nodes[into].out.append(&mut out);
                held.into_iter().for_each(|fact| self.hold(into, fact));
            }
            let mut out = std::mem::take(&mut self.nodes[into].out);
            out.iter_mut().for_each(|(to, _)| *to = self.find(*to));
            out.retain(|edge| *edge != (into, Then::Add(Some(0))));
            let mut had = HashSet::new();
            out.retain(|edge| had.insert(*edge));
            self.edges
                .extend(out.iter().map(|&(to, then)| (into, to, then)));
            let node = &mut self.nodes[into];
            node.out = out;
            node.told = 0;
            node.filled = true;
            self.grown.push_back(into);
        }
        self.merge_at = self.edges.len() * 3 / 2 + MERGE;
    }

    pub(super) fn edge(&mut self, from: usize, to: usize, then: Then) {
        let (from, to) = (self.find(from), self.find(to));
        if from == to && then == Then::Add(Some(0)) {
            return;
        }
        if !self.edges.insert((from, to, then)) {
            return;
        }
        self.nodes[from].out.push((to, then));
        self.nodes[to].filled |= !matches!(self.nodes[from].key, Key::Every(_));
        for k in 0..self.nodes[from].told {
            self.follow(self.nodes[from].held[k], to, then);
        }
    }

    fn fact(&mut self, root: Root<'a>, by: By) -> usize {
        let next = self.roots.len();
        let id = *self.roots.entry(root).or_insert(next);
        if id == next {
            self.anywhere.push(self.known.len());
            self.facts.insert((id, None), self.known.len());
            self.known.push((root, id, None));
        }
        *self.facts.entry((id, by)).or_insert_with(|| {
            self.known.push((root, id, by));
            self.known.len() - 1
        })
    }

    fn follow(&mut self, fact: usize, to: usize, then: Then) {
        match then {
            Then::Add(Some(0)) => self.hold(to, fact),
            Then::Add(more) => {
                let (root, _, by) = self.known[fact];
                self.insert(to, root, sum(by, more));
            }
            Then::Load(more) => {
                let (root, _, by) = self.known[fact];
                let cell = self.cell(root, sum(by, more));
                self.edge(cell, to, Then::Add(Some(0)));
            }
        }
    }

    fn insert(&mut self, to: usize, root: Root<'a>, by: By) {
        let fact = self.fact(root, by);
        self.hold(to, fact);
    }

    fn hold(&mut self, to: usize, fact: usize) {
        let to = self.find(to);
        self.nodes[to].filled = true;
        if !self.nodes[to].see(fact) {
            return;
        }
        let (_, id, by) = self.known[fact];
        let any = self.anywhere[id];
        let node = &mut self.nodes[to];
        if by.is_some() {
            if node.sees(any) {
                return;
            }
            let count = node.offsets.entry(id).or_default();
            *count += 1;
            if *count > OFFSETS && node.key != Key::Read {
                return self.hold(to, any);
            }
        }
        if node.held.len() == node.told {
            self.grown.push_back(to);
        }
        node.held.push(fact);
    }

    fn solve(&mut self) {
        loop {
            if let Some(node) = self.new.pop() {
                self.expand(node);
            } else if self.edges.len() >= self.merge_at {
                self.merge();
            } else if let Some(node) = self.grown.pop_front() {
                let node = self.find(node);
                self.tell(node);
            } else {
                return;
            }
        }
    }

    fn tell(&mut self, node: usize) {
        let first = self.nodes[node].told;
        let end = self.nodes[node].held.len();
        self.nodes[node].told = end;
        if let Key::Store(at) = self.nodes[node].key {
            for k in first..end {
                let (root, _, by) = self.known[self.nodes[node].held[k]];
                self.stored(at, root, by);
            }
        }
        let mut words: Vec<(usize, u64)> = Vec::new();
        let mut held = self.nodes[node].held[first..end].to_vec();
        held.sort_unstable();
        for fact in held {
            match words.last_mut() {
                Some((at, bits)) if *at == fact / 64 => *bits |= 1 << (fact % 64),
                _ => words.push((fact / 64, 1 << (fact % 64))),
            }
        }
        for edge in 0..self.nodes[node].out.len() {
            let (to, then) = self.nodes[node].out[edge];
            let to = self.find(to);
            if then == Then::Add(Some(0)) {
                for &(at, bits) in &words {
                    let seen = self.nodes[to].seen.get(at).copied();
                    let mut left = bits & !seen.unwrap_or(0);
                    while left != 0 {
                        self.hold(to, at * 64 + left.trailing_zeros() as usize);
                        left &= left - 1;
                    }
                }
                continue;
            }
            for k in first..end {
                self.follow(self.nodes[node].held[k], to, then);
            }
        }
    }

    fn expand(&mut self, node: usize) {
        match self.nodes[node].key {
            Key::Value(at, place) => self.walk(node, at, place, Want::Value(Some(0))),
            Key::Loaded(at, place, by) => self.walk(node, at, place, Want::Memory(by)),
            Key::Passed(n, offset) => {
                let want = offset.map_or(Want::Value(Some(0)), Want::Memory);
                for &at in &self.search.indirect {
                    self.go(node, at, Place::Reg(n), want);
                }
            }
            Key::Returned(n, offset) => {
                let want = offset.map_or(Want::Value(Some(0)), Want::Memory);
                for &at in self.search.ends("").iter() {
                    self.go(node, at, Place::Reg(n), want);
                }
            }
            Key::Cell(..)
            | Key::Blurred(..)
            | Key::Every(_)
            | Key::Store(_)
            | Key::Read
            | Key::Stray => {}
        }
    }

    pub(super) fn go(&mut self, to: usize, at: usize, place: Place, want: Want) {
        match want {
            Want::Value(by) => {
                let from = self.node(Key::Value(at, place));
                self.edge(from, to, Then::Add(by));
            }
            Want::Memory(by) => {
                let from = self.memory(at, place, by);
                self.edge(from, to, Then::Add(Some(0)));
            }
        }
    }

    pub(super) fn memory(&mut self, at: usize, place: Place, mut by: By) -> usize {
        let known = self.offsets.entry((at, place)).or_default();
        if !known.contains(&by) {
            // In a loop it would never end.
            if known.len() >= OFFSETS {
                by = None;
            } else {
                known.push(by);
            }
        }
        self.node(Key::Loaded(at, place, by))
    }

    pub(super) fn reach(&mut self, to: usize, root: Root<'a>, want: Want) {
        match want {
            Want::Value(by) => {
                let (root, past) = self.root(root);
                self.insert(to, root, sum(by, Some(past)));
            }
            Want::Memory(by) => {
                let cell = self.cell(root, by);
                self.edge(cell, to, Then::Add(Some(0)));
            }
        }
    }

    pub(super) fn loaded(&mut self, to: usize, from: usize, want: Want) {
        let then = match want {
            Want::Value(by) => Then::Add(by),
            Want::Memory(by) => Then::Load(by),
        };
        self.edge(from, to, then);
    }

    fn root(&self, root: Root<'a>) -> (Root<'a>, i64) {
        match root {
            Root::Label(name) => {
                let (name, past) = self.search.memory.label_of(name);
                (Root::Label(name), past)
            }
            root => (root, 0),
        }
    }

    fn spot(&self, root: Root<'a>, by: By) -> (Home<'a>, Span) {
        let span = by.map_or(Span::ALL, Span::at);
        match root {
            Root::Label(name) => match self.search.memory.spot(name, by) {
                Some((section, span)) => (Home::Section(section), span),
                None => (Home::Unplaced(name), span),
            },
            Root::Call(at) => (Home::Call(at), span),
            Root::Frame(at) => (Home::Frame(at), span),
        }
    }

    pub(super) fn cell(&mut self, root: Root<'a>, by: By) -> usize {
        let (root, past) = self.root(root);
        let by = sum(by, Some(past));
        let (home, span) = self.spot(root, by);
        let key = Key::Cell(home, span);
        if let Some(&known) = self.index.get(&key) {
            return known;
        }
        let cell = self.node(key);
        if let Root::Label(name) = root
            && let Some(symbol) = name.strip_suffix(GOT_SLOT)
        {
            self.reach(cell, Root::Label(symbol), Want::Value(Some(0)));
            return cell;
        }
        if let Home::Section(section) = home {
            for (name, by) in self.search.memory.words(section, span) {
                self.reach(cell, Root::Label(name), Want::Value(by));
            }
        }
        // Arguments that didn't fit in registers are the caller's.
        if let Root::Frame(at) = root
            && by.map_or(self.search.variadic.contains(&at), |n| n >= 0)
            && let ItemKind::Label(name) = self.search.lines[at].kind
        {
            self.callers(cell, name, SP, Want::Memory(by));
        }
        if span == Span::ALL {
            let every = self.node(Key::Every(home));
            self.edge(every, cell, Then::Add(Some(0)));
            return cell;
        }
        for (blurred, of) in self.blurred.get(&home).cloned().unwrap_or_default() {
            if of.past(span).is_some() {
                self.edge(blurred, cell, Then::Add(Some(0)));
            }
        }
        self.cells.entry(home).or_default().push((cell, span));
        if span.byte().is_none() {
            self.ranges.entry(home).or_default().push((cell, span));
        }
        let stores = self.stores.get(&home).into_iter();
        let stores = stores.flat_map(|all| all.range(span.bytes()));
        let stores: Vec<_> = stores.flat_map(|(_, all)| all.clone()).collect();
        for (at, place) in stores {
            self.go(cell, at, place, Want::Value(Some(0)));
        }
        for (at, to) in self.copies.get(&home).cloned().unwrap_or_default() {
            self.connect(cell, span, at, to);
        }
        cell
    }

    fn stored(&mut self, at: usize, root: Root<'a>, by: By) {
        let (home, span) = self.spot(root, by);
        let every = self.node(Key::Every(home));
        self.connect(every, Span::ALL, at, span);
        if span.byte().is_none() {
            let new = !self.index.contains_key(&Key::Blurred(home, span));
            let blurred = self.node(Key::Blurred(home, span));
            self.connect(blurred, Span::ALL, at, span);
            if new {
                self.blurred.entry(home).or_default().push((blurred, span));
                for (cell, of) in self.cells.get(&home).cloned().unwrap_or_default() {
                    if of.past(span).is_some() {
                        self.edge(blurred, cell, Then::Add(Some(0)));
                    }
                }
            }
            return;
        }
        let search = self.search;
        let transfer = search.steps[at].as_ref().and_then(|s| s.transfer.as_ref());
        if let (Some(first), Some(t)) = (span.byte(), transfer) {
            for (place, past) in t.spots() {
                let byte = first + past;
                let stores = self.stores.entry(home).or_default();
                stores.entry(byte).or_default().push((at, place));
                if let Some(&cell) = self.index.get(&Key::Cell(home, Span::at(byte))) {
                    self.go(cell, at, place, Want::Value(Some(0)));
                }
                for cell in self.ranges_with(home, byte) {
                    self.go(cell, at, place, Want::Value(Some(0)));
                }
            }
            return;
        }
        self.copies.entry(home).or_default().push((at, span));
        for (cell, of) in self.cells.get(&home).cloned().unwrap_or_default() {
            self.connect(cell, of, at, span);
        }
    }

    fn ranges_with(&self, home: Home<'a>, byte: i64) -> Vec<usize> {
        let cells = self.ranges.get(&home).into_iter().flatten();
        let cells = cells.filter(|(_, span)| span.has(byte));
        cells.map(|&(cell, _)| cell).collect()
    }

    fn connect(&mut self, cell: usize, span: Span, at: usize, to: Span) {
        let Some(past) = span.past(to) else { return };
        let Some(step) = &self.search.steps[at] else {
            return;
        };
        let length = is_call(step.name).then(|| self.search.constant(at, 2));
        let length = length.flatten();
        if let Some(t) = &step.transfer {
            for place in t.at(past) {
                self.go(cell, at, place, Want::Value(Some(0)));
            }
        } else if past.is_none_or(|n| n >= 0 && length.is_none_or(|size| n < size)) {
            let from = copied(step).map_or(1, |(_, from)| from);
            self.go(cell, at, Place::Reg(from), Want::Memory(past));
        }
    }

    fn add_stores(&mut self) -> Vec<(usize, usize)> {
        let mut out = Vec::new();
        for (at, step) in self.search.steps.iter().enumerate() {
            let Some(step) = step else { continue };
            let (base, offset) = match (&step.transfer, copied(step)) {
                (Some(t), _) if t.store && !t.pieces.is_empty() => (t.base, t.offset),
                (None, Some((to, _))) => (to, Some(0)),
                _ => continue,
            };
            let node = self.node(Key::Store(at));
            out.push((at, node));
            if let Some(&(frame, by)) = self.search.framed.get(&at)
                && let Some(offset) = offset
            {
                self.insert(node, Root::Frame(frame), Some(by + offset));
                continue;
            }
            if base <= SP {
                self.go(node, at, Place::Reg(base), Want::Value(offset));
            }
            for o in step.ops {
                if let Operand::Mem {
                    offset: Offset::Reloc(Reloc::Lo12, name, by),
                    ..
                } = o
                {
                    self.reach(node, Root::Label(name), Want::Value(Some(*by)));
                }
            }
        }
        out
    }
}

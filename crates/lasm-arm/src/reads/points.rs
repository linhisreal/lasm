use std::collections::hash_map::Entry;
use std::collections::{BTreeMap, BTreeSet, HashMap, HashSet, VecDeque};

use lasm_asm::ItemKind;
use lasm_asm::sections::Section;

use super::cycles::cycles;
use super::memory::Span;
use super::{
    Goes, Place, Read, Root, SAME, Search, copied, is_call, is_indirect, is_jump, returns,
};
use crate::a64::parser::{GOT_SLOT, Offset, Operand, Reloc, SP};

// Past this many offsets at one place, the offset counts as one that changes.
const OFFSETS: usize = 16;

// Past this many offsets of one address in all, new ones count so too: of code, and of data.
const CODE_OFFSETS: usize = 16;
const DATA_OFFSETS: usize = 128;

// With this many addresses in all, telling them apart costs more than it finds.
const FACTS: usize = 2000;
const FEW_OFFSETS: usize = 8;

// Nodes that feed each other are first merged at this many edges.
const MERGE: usize = 2000;

// How much it may work out before it says that all code may be read: to know whether any is, which
// changes how the program is laid out, and to tell which.
const MOST_TO_KNOW: usize = 4_000_000;
const MOST_TO_TELL: usize = 500_000;

pub(super) type By = Option<i64>;

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
pub(super) enum Key<'a> {
    // What a place holds just before a line, or the memory this far past where it points.
    Value(usize, Place),
    Loaded(usize, Place, By),
    // What a load that has to be moved on from gives.
    Taken(usize, u8, By),
    Cell(Home<'a>, Span),
    // What stores put somewhere in a part of a home, and what all its stores put there.
    Blurred(Home<'a>, Span),
    Every(Home<'a>),
    // What register a call or jump goes to, and register `n` once a call there or a function returns.
    Target(usize),
    Returned(usize, u8),
    Ends(&'a str, u8),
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
    Plain,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
pub(super) enum Then {
    Add(By),
    Load(By),
}

struct Node<'a> {
    key: Key<'a>,
    held: Facts,
    fresh: Vec<usize>,
    out: Vec<(usize, Then)>,
    filled: bool,
    // Where all it holds comes from, unless `open`: then more may come, or some is its own.
    from: Vec<usize>,
    open: bool,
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
    // Loads from bytes that nothing is known to have been put in.
    waiting: HashMap<Home<'a>, BTreeMap<i64, BTreeSet<usize>>>,
    blurred: HashMap<Home<'a>, Vec<(usize, Span)>>,
    roots: HashMap<Root<'a>, usize>,
    facts: HashMap<(usize, By), usize>,
    known: Vec<(Root<'a>, usize, By)>,
    anywhere: Vec<usize>,
    exact: Vec<Vec<usize>>,
    targets: Vec<(usize, usize)>,
    called: HashMap<&'a str, Vec<usize>>,
    goes: Goes<'a>,
    asked: HashMap<&'a str, Vec<(usize, u8, Then)>>,
    awaited: HashMap<usize, Vec<(usize, u8)>>,
    guessed: HashSet<usize>,
    results: Vec<(usize, usize, usize, By)>,
    // Whether one read is enough to know, and one was found.
    any: bool,
    count: usize,
    done: bool,
    new: Vec<usize>,
    same: Vec<usize>,
    loads: HashMap<(usize, By), usize>,
    grown: VecDeque<usize>,
}

pub(super) fn sum(a: By, b: By) -> By {
    a.zip(b).map(|(a, b)| a + b)
}

#[derive(Default, Clone)]
struct Facts(Vec<u64>);

impl Facts {
    fn has(&self, fact: usize) -> bool {
        (self.0.get(fact / 64)).is_some_and(|word| word >> (fact % 64) & 1 != 0)
    }

    fn add(&mut self, fact: usize) {
        if self.0.len() <= fact / 64 {
            self.0.resize(fact / 64 + 1, 0);
        }
        self.0[fact / 64] |= 1 << (fact % 64);
    }

    fn drop(&mut self, fact: usize) {
        if let Some(word) = self.0.get_mut(fact / 64) {
            *word &= !(1 << (fact % 64));
        }
    }

    fn is_empty(&self) -> bool {
        self.0.iter().all(|word| *word == 0)
    }

    fn iter(&self) -> impl Iterator<Item = usize> {
        self.0.iter().enumerate().flat_map(|(at, &word)| {
            let bits = std::iter::successors(Some(word), |left| Some(left & left.wrapping_sub(1)));
            bits.take_while(|left| *left != 0)
                .map(move |left| at * 64 + left.trailing_zeros() as usize)
        })
    }
}

pub(super) fn found(search: &Search, any: bool) -> Option<Vec<Read>> {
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
        waiting: HashMap::new(),
        blurred: HashMap::new(),
        roots: HashMap::new(),
        facts: HashMap::new(),
        known: Vec::new(),
        anywhere: Vec::new(),
        exact: Vec::new(),
        targets: Vec::new(),
        called: HashMap::new(),
        goes: HashMap::new(),
        asked: HashMap::new(),
        awaited: HashMap::new(),
        guessed: HashSet::new(),
        results: Vec::new(),
        any,
        count: 0,
        done: false,
        new: Vec::new(),
        same: Vec::new(),
        loads: HashMap::new(),
        grown: VecDeque::new(),
    };
    let read = points.node(Key::Read);
    let stray = points.node(Key::Stray);
    for (at, step) in search.steps.iter().enumerate() {
        if let Some(step) = step.as_ref().filter(|_| search.live[at]) {
            points.starts(read, at, step);
        }
    }
    points.solve();
    let mut strays: Vec<usize> = Vec::new();
    let loads = !points.waiting.is_empty()
        || (points.index.keys()).any(|key| {
            matches!(
                key,
                Key::Cell(..) | Key::Loaded(..) | Key::Taken(..) | Key::Target(_)
            )
        });
    if loads {
        let stores = points.add_stores();
        points.solve();
        points.unknown_results();
        loop {
            strays = points.strays(&stores);
            // With every store known, a call through what nothing was put in never happens.
            if points.full() || strays.is_empty() || !points.guess() {
                break;
            }
            points.solve();
        }
        for &at in &strays {
            let step = search.steps[at].as_ref();
            let moved = step.and_then(|s| s.transfer.as_ref());
            for piece in moved.iter().flat_map(|t| &t.pieces) {
                points.go(stray, at, piece.place, Some(0));
            }
        }
        points.solve();
    }
    if points.full() {
        return None;
    }
    // Something stored where it can't tell may be what the program then loads from there.
    if !strays.is_empty() && points.loses(&[read, stray]) {
        let taken = search.taken.iter().map(|name| (name.to_string(), None));
        return Some(taken.chain(points.labels(read)).collect());
    }
    let hidden = points.labels(stray).into_iter();
    let hidden = hidden.filter(|(name, _)| search.taken.binary_search(&name.as_str()).is_ok());
    let mut found: Vec<Read> = hidden.map(|(name, _)| (name, None)).collect();
    found.extend(points.labels(read));
    Some(found)
}

impl<'a> Points<'_, 'a> {
    fn labels(&self, node: usize) -> Vec<Read> {
        let held = self.nodes[node].held.iter().map(|fact| self.known[fact]);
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
        let waiting = std::mem::take(&mut self.waiting);
        for (home, bytes) in &waiting {
            let blurred = self.blurred.get(home).map_or(&[][..], Vec::as_slice);
            let unknown = bytes
                .iter()
                .filter(|(byte, _)| !blurred.iter().any(|(_, of)| of.has(**byte)));
            let unknown: Vec<usize> = unknown.flat_map(|(_, to)| to).copied().collect();
            for to in unknown {
                let to = self.find(to);
                empty[to] = true;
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
                    held: Facts::default(),
                    fresh: Vec::new(),
                    out: Vec::new(),
                    filled: false,
                    from: Vec::new(),
                    open: !matches!(key, Key::Value(..)),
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

    fn join(&mut self, node: usize, into: usize) {
        self.merged[node] = into;
        let node = &mut self.nodes[node];
        node.fresh = Vec::new();
        let filled = node.filled;
        let (held, out) = (
            std::mem::take(&mut node.held),
            std::mem::take(&mut node.out),
        );
        self.nodes[into].filled |= filled;
        held.iter().for_each(|fact| self.hold(into, fact));
        for (to, then) in out {
            self.edge(into, to, then);
            self.same.push(to);
        }
    }

    // A value that comes from one place alone is what is there.
    fn join_same(&mut self) {
        while let Some(node) = self.same.pop() {
            let node = self.find(node);
            if self.nodes[node].open {
                continue;
            }
            let mut from = std::mem::take(&mut self.nodes[node].from);
            from.iter_mut().for_each(|n| *n = self.find(*n));
            from.sort_unstable();
            from.dedup();
            from.retain(|&n| n != node);
            if let [only] = from[..] {
                self.join(node, only);
            } else {
                self.nodes[node].from = from;
            }
        }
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
            let open = group.iter().any(|&node| self.nodes[node].open);
            for &node in &group[1..] {
                let mut from = std::mem::take(&mut self.nodes[node].from);
                self.nodes[into].from.append(&mut from);
                self.merged[node] = into;
                let node = &mut self.nodes[node];
                let held = std::mem::take(&mut node.held);
                let mut out = std::mem::take(&mut node.out);
                node.fresh = Vec::new();
                self.nodes[into].out.append(&mut out);
                held.iter().for_each(|fact| self.hold(into, fact));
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
            node.fresh = node.held.iter().collect();
            node.filled = true;
            node.open = open;
            self.grown.push_back(into);
            self.same.push(into);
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
        if let Then::Load(by) = then
            && matches!(self.nodes[to].key, Key::Loaded(..))
        {
            let first = *self.loads.entry((from, by)).or_insert(to);
            let first = self.find(first);
            if first != to {
                return self.join(to, first);
            }
        }
        if !self.nodes[to].open {
            match then {
                Then::Add(Some(0)) => self.nodes[to].from.push(from),
                _ => self.nodes[to].open = true,
            }
        }
        self.nodes[from].out.push((to, then));
        self.nodes[to].filled |= !matches!(self.nodes[from].key, Key::Every(_));
        if self.nodes[from].held.is_empty() {
            return;
        }
        for word in 0..self.nodes[from].held.0.len() {
            let mut left = self.nodes[from].held.0[word];
            if then == Then::Add(Some(0)) {
                let to = self.find(to);
                left &= !self.nodes[to].held.0.get(word).copied().unwrap_or(0);
            }
            while left != 0 {
                self.follow(word * 64 + left.trailing_zeros() as usize, to, then);
                left &= left - 1;
            }
        }
    }

    fn fact(&mut self, root: Root<'a>, by: By) -> usize {
        let by = by.filter(|_| root != Root::Plain);
        let next = self.roots.len();
        let id = *self.roots.entry(root).or_insert(next);
        if id == next {
            self.anywhere.push(self.known.len());
            self.facts.insert((id, None), self.known.len());
            self.known.push((root, id, None));
            self.exact.push(Vec::new());
        }
        if let Some(&fact) = self.facts.get(&(id, by)) {
            return fact;
        }
        let most = match root {
            Root::Label(name) if self.search.code.contains(name) => CODE_OFFSETS,
            _ if self.known.len() > FACTS => FEW_OFFSETS,
            _ => DATA_OFFSETS,
        };
        if self.exact[id].len() >= most {
            return self.anywhere[id];
        }
        self.exact[id].push(self.known.len());
        self.facts.insert((id, by), self.known.len());
        self.known.push((root, id, by));
        self.known.len() - 1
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
                self.read(to, root, sum(by, more));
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
        if self.nodes[to].held.has(fact) {
            return;
        }
        let (root, id, by) = self.known[fact];
        let any = self.anywhere[id];
        let node = &mut self.nodes[to];
        if by.is_none() && node.key != Key::Read {
            // It stands for each of them.
            self.exact[id].iter().for_each(|&fact| node.held.drop(fact));
        } else if by.is_some() {
            if node.held.has(any) {
                return;
            }
            let others = self.exact[id].iter().filter(|&&fact| node.held.has(fact));
            if self.exact[id].len() >= OFFSETS && others.count() >= OFFSETS && node.key != Key::Read
            {
                return self.hold(to, any);
            }
        }
        if node.fresh.is_empty() {
            self.grown.push_back(to);
        }
        self.done |= self.any
            && node.key == Key::Read
            && matches!(root, Root::Label(name) if self.search.code.contains(name));
        node.held.add(fact);
        self.count += 1;
        node.fresh.push(fact);
    }

    // What a function returns that nothing is known about is memory of its own.
    fn unknown_results(&mut self) {
        for (from, to, at, by) in std::mem::take(&mut self.results) {
            let from = self.find(from);
            if self.nodes[from].held.is_empty() {
                self.reach(to, Root::Call(at), by);
            }
        }
        self.solve();
    }

    fn strays(&mut self, stores: &[(usize, usize)]) -> Vec<usize> {
        // A function in a table that no call reaches isn't run.
        let live = self.search.live(&self.search.steps, Some(&self.goes));
        let unknown = |&&(at, node): &&(usize, usize)| live[at] && self.nodes[node].held.is_empty();
        stores.iter().filter(unknown).map(|(at, _)| *at).collect()
    }

    // A call that nothing is known to reach may be of any function whose address is taken.
    fn guess(&mut self) -> bool {
        let mut some = false;
        for (at, node) in self.targets.clone() {
            let node = self.find(node);
            if self.nodes[node].held.is_empty() && self.guessed.insert(at) {
                some = true;
                self.calls(at, "");
                for name in &self.search.taken {
                    self.calls(at, name);
                }
            }
        }
        some
    }

    pub(super) fn target(&mut self, at: usize) {
        let step = self.search.steps[at].as_ref();
        if let Some(Operand::Reg(g)) = step.and_then(|s| s.ops.first())
            && !self.index.contains_key(&Key::Target(at))
        {
            let node = self.node(Key::Target(at));
            self.targets.push((at, node));
            self.go(node, at, Place::Reg(g.n), Some(0));
        }
    }

    pub(super) fn ask(&mut self, to: usize, name: &'a str, n: u8, then: Then) {
        for &at in &self.search.indirect {
            self.target(at);
        }
        self.nodes[to].open = true;
        self.asked.entry(name).or_default().push((to, n, then));
        for at in self.called.get(name).cloned().unwrap_or_default() {
            self.passed(to, at, n, then);
        }
    }

    pub(super) fn passed(&mut self, to: usize, at: usize, n: u8, then: Then) {
        match then {
            Then::Add(by) => self.go(to, at, Place::Reg(n), by),
            Then::Load(by) => {
                // A caller puts them in its own part of the stack; a jump leaves the ones it got.
                let own = |&(_, past): &(usize, i64)| by.is_none_or(|by| by + past < 0);
                let calls = self.search.steps[at]
                    .as_ref()
                    .is_some_and(|s| is_call(s.name));
                if !calls || self.search.framed.get(&(at, n)).is_none_or(own) {
                    self.load(to, at, n, by);
                }
            }
        }
    }

    fn calls(&mut self, at: usize, name: &'a str) {
        let known = self.goes.entry(at).or_default();
        if known.contains(&name) {
            return;
        }
        known.push(name);
        self.called.entry(name).or_default().push(at);
        for (to, n, then) in self.asked.get(name).cloned().unwrap_or_default() {
            self.passed(to, at, n, then);
        }
        for (to, n) in self.awaited.get(&at).cloned().unwrap_or_default() {
            self.returned(to, at, name, n, Some(0));
        }
    }

    pub(super) fn returned(&mut self, to: usize, at: usize, name: &'a str, n: u8, by: By) {
        if self.search.labels.contains_key(name) {
            let from = self.node(Key::Ends(name, n));
            self.edge(from, to, Then::Add(by));
            if n == 0 {
                self.nodes[to].open = true;
                self.results.push((from, to, at, by));
            }
        } else if n == 0 {
            self.reach(to, Root::Call(at), by);
            if SAME.contains(&name) {
                self.go(to, at, Place::Reg(0), by);
            }
        }
    }

    fn await_return(&mut self, to: usize, at: usize, n: u8) {
        self.target(at);
        self.awaited.entry(at).or_default().push((to, n));
        for name in self.goes.get(&at).cloned().unwrap_or_default() {
            self.returned(to, at, name, n, Some(0));
        }
    }

    fn full(&self) -> bool {
        let most = if self.any { MOST_TO_KNOW } else { MOST_TO_TELL };
        self.count >= most
    }

    fn solve(&mut self) {
        while !self.done && !self.full() {
            if let Some(node) = self.new.pop() {
                self.expand(node);
                self.same.push(node);
            } else if !self.same.is_empty() {
                self.join_same();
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
        let mut fresh = std::mem::take(&mut self.nodes[node].fresh);
        fresh.retain(|&fact| self.nodes[node].held.has(fact));
        if let Key::Store(at) = self.nodes[node].key {
            for &fact in &fresh {
                let (root, _, by) = self.known[fact];
                self.stored(at, root, by);
            }
        }
        if matches!(self.nodes[node].key, Key::Target(_) | Key::Stray) {
            for &fact in &fresh {
                let (root, _, _) = self.known[fact];
                let Root::Label(name) = root else { continue };
                let taken = self.search.taken.binary_search(&name).is_ok();
                match self.nodes[node].key {
                    Key::Target(at) if taken || !self.search.labels.contains_key(name) => {
                        self.calls(at, name);
                    }
                    _ if !taken => {}
                    // It may be called from wherever that memory is read.
                    _ => {
                        for &at in &self.search.indirect {
                            self.calls(at, name);
                        }
                    }
                }
            }
        }
        for edge in 0..self.nodes[node].out.len() {
            let (to, then) = self.nodes[node].out[edge];
            let to = self.find(to);
            for &fact in &fresh {
                self.follow(fact, to, then);
            }
        }
    }

    fn expand(&mut self, node: usize) {
        match self.nodes[node].key {
            Key::Value(at, place) => self.walk(node, at, place),
            Key::Loaded(at, place, by) => {
                let from = self.node(Key::Value(at, place));
                self.edge(from, node, Then::Load(by));
            }
            Key::Taken(at, n, by) => self.load(node, at, n, by),
            Key::Returned(at, n) => self.await_return(node, at, n),
            Key::Ends(name, n) => self.ends(node, name, n),
            // Arguments that didn't fit in registers are the caller's.
            Key::Cell(Home::Frame(at), span) => {
                let by = span.byte();
                if by.map_or(self.search.variadic.contains(&at), |n| n >= 0)
                    && let ItemKind::Label(name) = self.search.lines[at].kind
                {
                    self.callers(node, name, SP, Then::Load(by));
                    let jumps = self.search.jumps.get(name.as_str());
                    for &at in jumps.map_or(&[][..], Vec::as_slice) {
                        self.load(node, at, SP, by);
                    }
                }
            }
            Key::Cell(..)
            | Key::Blurred(..)
            | Key::Every(_)
            | Key::Store(_)
            | Key::Target(_)
            | Key::Read
            | Key::Stray => {}
        }
    }

    fn ends(&mut self, to: usize, name: &'a str, n: u8) {
        let search = self.search;
        let Some(&start) = search.labels.get(name) else {
            return;
        };
        for at in start + 1..search.lines.len() {
            match (search.lines[at].kind, &search.steps[at]) {
                (ItemKind::Label(name), _) if search.functions.contains(name.as_str()) => return,
                (_, Some(step)) if is_indirect(step) && !is_call(step.name) => {
                    let from = self.node(Key::Returned(at, n));
                    self.edge(from, to, Then::Add(Some(0)));
                }
                (_, Some(step)) if returns(step) => self.go(to, at, Place::Reg(n), Some(0)),
                (_, Some(step)) if is_jump(step.name) => {
                    if let Some(Operand::Sym(name, 0)) = step.ops.last()
                        && search.functions.contains(name.as_str())
                    {
                        let from = self.node(Key::Ends(name, n));
                        self.edge(from, to, Then::Add(Some(0)));
                    }
                }
                _ => {}
            }
        }
    }

    pub(super) fn go(&mut self, to: usize, at: usize, place: Place, by: By) {
        let from = self.node(Key::Value(at, place));
        self.edge(from, to, Then::Add(by));
    }

    fn memory(&mut self, at: usize, place: Place, mut by: By) -> usize {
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

    pub(super) fn reach(&mut self, to: usize, root: Root<'a>, by: By) {
        let (root, past) = self.root(root);
        self.nodes[to].open = true;
        self.insert(to, root, sum(by, Some(past)));
    }

    // What is in memory this far past where a register points.
    pub(super) fn load(&mut self, to: usize, at: usize, n: u8, by: By) {
        if let Some(&(frame, past)) = self.search.framed.get(&(at, n))
            && by.is_some()
        {
            return self.read(to, Root::Frame(frame), sum(by, Some(past)));
        }
        let (at, by) = self.stored_before(to, at, n, by);
        let from = self.memory(at, Place::Reg(n), by);
        self.edge(from, to, Then::Add(Some(0)));
    }

    fn root(&self, root: Root<'a>) -> (Root<'a>, i64) {
        match root {
            Root::Label(name) => {
                let (name, past) = self.search.memory.label_of(name);
                if self.search.memory.is_plain(name) {
                    return (Root::Plain, 0);
                }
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
            Root::Plain => (Home::Plain, Span::ALL),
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
            self.reach(cell, Root::Label(symbol), Some(0));
            return cell;
        }
        if let Home::Section(section) = home {
            for (name, by) in self.search.memory.words(section, span) {
                self.reach(cell, Root::Label(name), by);
            }
        }
        self.fill(cell, home, span);
        cell
    }

    // Loads from memory that only stores to unknown places have reached share those.
    fn read(&mut self, to: usize, root: Root<'a>, by: By) {
        self.nodes[to].open = true;
        let (root, past) = self.root(root);
        let by = sum(by, Some(past));
        let (home, span) = self.spot(root, by);
        let Some(byte) = span.byte().filter(|_| !self.holds(root, home, span)) else {
            let cell = self.cell(root, by);
            return self.edge(cell, to, Then::Add(Some(0)));
        };
        let waiting = self.waiting.entry(home).or_default();
        if waiting.entry(byte).or_default().insert(to) {
            for (blurred, of) in self.blurred.get(&home).cloned().unwrap_or_default() {
                if of.has(byte) {
                    self.edge(blurred, to, Then::Add(Some(0)));
                }
            }
        }
    }

    fn holds(&self, root: Root<'a>, home: Home<'a>, span: Span) -> bool {
        self.index.contains_key(&Key::Cell(home, span))
            || match (root, home) {
                (Root::Label(name), _) if name.ends_with(GOT_SLOT) => true,
                (_, Home::Section(n)) => !self.search.memory.words(n, span).is_empty(),
                (Root::Frame(_), _) => span.byte().is_none_or(|n| n >= 0),
                _ => false,
            }
            || (self.stores.get(&home)).is_some_and(|s| s.range(span.bytes()).next().is_some())
            || (self.copies.get(&home).into_iter().flatten())
                .any(|&(at, to)| self.copied_to(at, span, to))
    }

    fn arrived(&mut self, home: Home<'a>, byte: i64) {
        let waiting = self.waiting.get_mut(&home);
        let Some(waiting) = waiting.and_then(|w| w.remove(&byte)) else {
            return;
        };
        let span = Span::at(byte);
        let cell = self.node(Key::Cell(home, span));
        self.fill(cell, home, span);
        for to in waiting {
            self.edge(cell, to, Then::Add(Some(0)));
        }
    }

    fn fill(&mut self, cell: usize, home: Home<'a>, span: Span) {
        if span == Span::ALL {
            let every = self.node(Key::Every(home));
            self.edge(every, cell, Then::Add(Some(0)));
            return;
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
            self.go(cell, at, place, Some(0));
        }
        for (at, to) in self.copies.get(&home).cloned().unwrap_or_default() {
            self.connect(cell, span, at, to);
        }
    }

    fn stored(&mut self, at: usize, root: Root<'a>, by: By) {
        let (home, span) = self.spot(root, by);
        // Code and constants can't be written.
        const FIXED: [Home; 3] = [
            Home::Plain,
            Home::Section(Section::Text as usize),
            Home::Section(Section::Rodata as usize),
        ];
        if FIXED.contains(&home) {
            return;
        }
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
                let waiting = self.waiting.get(&home).into_iter();
                let waiting = waiting.flat_map(|w| w.range(span.bytes()));
                let waiting: Vec<usize> = waiting.flat_map(|(_, to)| to).copied().collect();
                for to in waiting {
                    self.edge(blurred, to, Then::Add(Some(0)));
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
                self.arrived(home, byte);
                if let Some(&cell) = self.index.get(&Key::Cell(home, Span::at(byte))) {
                    self.go(cell, at, place, Some(0));
                }
                for cell in self.ranges_with(home, byte) {
                    self.go(cell, at, place, Some(0));
                }
            }
            return;
        }
        self.copies.entry(home).or_default().push((at, span));
        let waiting = self.waiting.get(&home).into_iter().flat_map(|w| w.keys());
        let waiting = waiting.filter(|&&byte| self.copied_to(at, Span::at(byte), span));
        for byte in waiting.copied().collect::<Vec<_>>() {
            self.arrived(home, byte);
        }
        for (cell, of) in self.cells.get(&home).cloned().unwrap_or_default() {
            self.connect(cell, of, at, span);
        }
    }

    fn ranges_with(&self, home: Home<'a>, byte: i64) -> Vec<usize> {
        let cells = self.ranges.get(&home).into_iter().flatten();
        let cells = cells.filter(|(_, span)| span.has(byte));
        cells.map(|&(cell, _)| cell).collect()
    }

    fn copied_to(&self, at: usize, span: Span, to: Span) -> bool {
        let Some(past) = span.past(to) else {
            return false;
        };
        let call = self.search.steps[at].as_ref().map(|s| is_call(s.name));
        let length = (call == Some(true)).then(|| self.search.constant(at, 2));
        past.is_none_or(|n| n >= 0 && length.flatten().is_none_or(|size| n < size))
    }

    fn connect(&mut self, cell: usize, span: Span, at: usize, to: Span) {
        let Some(past) = span.past(to) else { return };
        let Some(step) = &self.search.steps[at] else {
            return;
        };
        if let Some(t) = &step.transfer {
            for place in t.at(past) {
                self.go(cell, at, place, Some(0));
            }
        } else if self.copied_to(at, span, to) {
            let from = copied(step).map_or(1, |(_, from)| from);
            self.load(cell, at, from, past);
        }
    }

    fn add_stores(&mut self) -> Vec<(usize, usize)> {
        let mut out = Vec::new();
        for (at, step) in self.search.steps.iter().enumerate() {
            let Some(step) = step.as_ref().filter(|_| self.search.live[at]) else {
                continue;
            };
            let (base, offset) = match (&step.transfer, copied(step)) {
                (Some(t), _) if t.store && !t.pieces.is_empty() => (t.base, t.offset),
                (None, Some((to, _))) => (to, Some(0)),
                _ => continue,
            };
            let node = self.node(Key::Store(at));
            out.push((at, node));
            if let Some(&(frame, by)) = self.search.framed.get(&(at, base))
                && let Some(offset) = offset
            {
                self.insert(node, Root::Frame(frame), Some(by + offset));
                continue;
            }
            if base <= SP {
                self.go(node, at, Place::Reg(base), offset);
            }
            for o in step.ops {
                if let Operand::Mem {
                    offset: Offset::Reloc(Reloc::Lo12, name, by),
                    ..
                } = o
                {
                    self.reach(node, Root::Label(name), Some(*by));
                }
            }
        }
        out
    }
}

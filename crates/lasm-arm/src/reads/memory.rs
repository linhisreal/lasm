//! What the data directives put in memory, as far as it holds addresses.

use std::collections::{BTreeMap, BTreeSet, HashMap};

use lasm_asm::data::{common, data_directive};
use lasm_asm::sections::{Section, Sections};
use lasm_asm::{Arg, ItemKind};

use crate::a64::lower::data::DIALECT;
use crate::a64::lower::layout::is_alias;
use crate::a64::parser::Item;
use crate::common::Isa;

/// A section and a number of bytes into it.
type Spot = (usize, i64);

#[derive(Default)]
pub(super) struct Memory<'a> {
    labels: HashMap<&'a str, Spot>,
    /// Where the labels of each section are.
    starts: [BTreeSet<i64>; 5],
    /// Each symbol a word names, with what is added to it, by section and place.
    words: [BTreeMap<i64, (&'a str, Option<i64>)>; 5],
    /// What `.set` makes each name stand for.
    aliases: HashMap<&'a str, (&'a str, i64)>,
}

impl<'a> Memory<'a> {
    pub(super) fn new(items: &'a [Item], isa: Isa) -> Self {
        let mut memory = Memory::default();
        let mut sizes: [Vec<u8>; 5] = Default::default();
        let mut sections = Sections::new();
        let address = if isa == Isa::A64 { 8 } else { 4 };
        for item in items {
            if sections.apply(item).unwrap_or(true) || sections.current == Section::Drop {
                continue;
            }
            let section = sections.current as usize;
            let size = &mut sizes[section];
            match &item.kind {
                ItemKind::Label(name) => memory.label(name, section, size.len() as i64),
                // The distance between two literals is all that counts here, not .text's layout.
                ItemKind::Instr(_) => size.resize(size.len() + 4, 0),
                ItemKind::Directive { name, args } if is_alias(name) => {
                    if let [Arg::Expr(alias), Arg::Expr(value)] = &args[..]
                        && let (Some(alias), Some(to), None) =
                            (&alias.sym, &value.sym, &value.minus)
                    {
                        memory.aliases.insert(alias, (to, value.offset));
                    }
                }
                ItemKind::Directive { name, args } => {
                    if let Ok(Some((_, bytes, _))) = common(item, name, args) {
                        let bss = &mut sizes[Section::Bss as usize];
                        let at = bss.len();
                        bss.resize(at + bytes as usize, 0);
                        if let Some(Arg::Expr(e)) = args.first()
                            && let Some(symbol) = &e.sym
                        {
                            memory.label(symbol, Section::Bss as usize, at as i64);
                        }
                        continue;
                    }
                    let width = DIALECT.widths.iter().find(|(w, _)| w == name);
                    let _ = data_directive(&DIALECT, item, name, args, size, &|_| Ok(0));
                    let Some((_, width)) = width.filter(|(_, w)| *w as i64 == address) else {
                        continue;
                    };
                    let first = size.len().saturating_sub(args.len() * width);
                    for (k, arg) in args.iter().enumerate() {
                        if let Arg::Expr(e) = arg
                            && let Some(symbol) = &e.sym
                        {
                            let by = (e.minus.is_none() && e.shift == 0).then_some(e.offset);
                            let at = (first + k * width) as i64;
                            memory.words[section].insert(at, (symbol, by));
                        }
                    }
                }
            }
        }
        memory
    }

    fn label(&mut self, name: &'a str, section: usize, at: i64) {
        self.labels.insert(name, (section, at));
        self.starts[section].insert(at);
    }

    pub(super) fn section(&self, label: &str) -> Option<usize> {
        self.labels.get(label).map(|spot| spot.0)
    }

    /// The label that `name` stands for, and how far past it.
    pub(super) fn label_of(&self, name: &'a str) -> (&'a str, i64) {
        let (mut name, mut past) = (name, 0);
        // A name can't stand for itself, so this ends.
        for _ in 0..self.aliases.len() {
            let Some(&(to, by)) = self.aliases.get(name) else {
                break;
            };
            (name, past) = (to, past + by);
        }
        (name, past)
    }

    /// Every symbol some word names.
    pub(super) fn names(&self) -> impl Iterator<Item = &'a str> {
        self.words.iter().flat_map(|w| w.values()).map(|(n, _)| *n)
    }

    /// From a place to the next label.
    fn extent(&self, (section, at): Spot) -> std::ops::Range<i64> {
        let next = self.starts[section].range(at + 1..).next();
        at..next.copied().unwrap_or(i64::MAX)
    }

    /// The symbols in the words at `label` plus `offset`; for `None`, up to the next label.
    pub(super) fn words(&self, label: &str, offset: Option<i64>) -> Vec<(&'a str, Option<i64>)> {
        let Some(&(section, at)) = self.labels.get(label) else {
            return Vec::new();
        };
        let words = &self.words[section];
        match offset {
            Some(offset) => words.get(&(at + offset)).copied().into_iter().collect(),
            None => {
                let found = words.range(self.extent((section, at)));
                found.map(|(_, w)| *w).collect()
            }
        }
    }

    /// How far `a` is past `b`, if they may be the same address; `None` inside for any distance.
    pub(super) fn past(
        &self,
        a: (&str, Option<i64>),
        b: (&str, Option<i64>),
    ) -> Option<Option<i64>> {
        let (&x, &y) = (self.labels.get(a.0)?, self.labels.get(b.0)?);
        if x.0 != y.0 {
            return None;
        }
        let range = |spot: Spot, offset: Option<i64>| match offset {
            Some(n) => spot.1 + n..spot.1 + n + 1,
            None => self.extent(spot),
        };
        if let (Some(m), Some(n)) = (a.1, b.1) {
            return Some(Some(x.1 + m - y.1 - n));
        }
        let (p, q) = (range(x, a.1), range(y, b.1));
        (p.start < q.end && q.start < p.end).then_some(None)
    }
}

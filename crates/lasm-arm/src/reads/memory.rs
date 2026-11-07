use std::collections::{BTreeMap, BTreeSet, HashMap, HashSet};

use lasm_asm::data::{common, data_directive};
use lasm_asm::labels::is_alias;
use lasm_asm::sections::{Section, Sections};
use lasm_asm::{Arg, ItemKind};

use crate::a64::lower::data::DIALECT;
use crate::a64::parser::Item;
use crate::common::Isa;

type Spot = (usize, i64);

// Where an address may be: from the first byte up to the second.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
pub(super) struct Span(i64, i64);

impl Span {
    pub(super) const ALL: Span = Span(i64::MIN, i64::MAX);

    pub(super) fn at(offset: i64) -> Span {
        Span(offset, offset + 1)
    }

    pub(super) fn byte(self) -> Option<i64> {
        (self != Span::ALL && self.0 + 1 == self.1).then_some(self.0)
    }

    pub(super) fn has(self, byte: i64) -> bool {
        (self.0..self.1).contains(&byte)
    }

    pub(super) fn bytes(self) -> std::ops::Range<i64> {
        self.0..self.1
    }

    pub(super) fn past(self, to: Span) -> Option<Option<i64>> {
        if let (Some(byte), Some(to)) = (self.byte(), to.byte()) {
            return Some(Some(byte - to));
        }
        (self.0 < to.1 && to.0 < self.1).then_some(None)
    }
}

#[derive(Default)]
pub(super) struct Memory<'a> {
    labels: HashMap<&'a str, Spot>,
    starts: [BTreeSet<i64>; 5],
    words: [BTreeMap<i64, (&'a str, Option<i64>)>; 5],
    aliases: HashMap<&'a str, (&'a str, i64)>,
    // Where strings and a compiler's own tables of numbers are.
    plain: HashSet<&'a str>,
}

impl<'a> Memory<'a> {
    pub(super) fn new(items: &'a [Item], isa: Isa) -> Self {
        let mut memory = Memory::default();
        let mut sizes: [Vec<u8>; 5] = Default::default();
        let mut sections = Sections::new();
        let address = if isa == Isa::A64 { 8 } else { 4 };
        let mut above: Vec<&str> = Vec::new();
        for item in items {
            if sections.apply(item).unwrap_or(true) || sections.current == Section::Drop {
                continue;
            }
            let section = sections.current as usize;
            let size = &mut sizes[section];
            match &item.kind {
                ItemKind::Label(name) => above.push(name),
                ItemKind::Directive { name, .. } => {
                    let text = matches!(name.as_str(), ".ascii" | ".asciz" | ".string");
                    for name in std::mem::take(&mut above) {
                        if section != Section::Text as usize
                            && (text || [".LJTI", ".LCPI"].iter().any(|own| name.starts_with(own)))
                        {
                            memory.plain.insert(name);
                        }
                    }
                }
                ItemKind::Instr(_) => above.clear(),
            }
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
                    let bss = Section::Bss as usize;
                    let used = sizes[bss].len() as u64;
                    if let Ok(Some(common)) = common(item, name, args, used) {
                        sizes[bss].resize(common.end as usize, 0);
                        memory.label(common.name, bss, common.start as i64);
                        continue;
                    }
                    let size = &mut sizes[section];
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

    pub(super) fn is_plain(&self, name: &str) -> bool {
        self.plain.contains(name)
    }

    pub(super) fn names(&self) -> impl Iterator<Item = &'a str> {
        self.words.iter().flat_map(|w| w.values()).map(|(n, _)| *n)
    }

    pub(super) fn spot(&self, label: &str, offset: Option<i64>) -> Option<(usize, Span)> {
        let &(section, at) = self.labels.get(label)?;
        let span = offset.map_or_else(
            || {
                let next = self.starts[section].range(at + 1..).next();
                Span(at, next.copied().unwrap_or(i64::MAX))
            },
            |offset| Span::at(at + offset),
        );
        Some((section, span))
    }

    pub(super) fn words(&self, section: usize, span: Span) -> Vec<(&'a str, Option<i64>)> {
        let found = self.words[section].range(span.bytes());
        found.map(|(_, w)| *w).collect()
    }
}

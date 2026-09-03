//! Sections and the sorts subsections in them, whose lines come in the order of the numbers.

use std::collections::{BTreeMap, HashMap};

use super::Line;
use super::fold::{definition, renumber};
use super::scan::Parts;

#[derive(Debug, Clone, PartialEq)]
struct Place {
    section: String,
    part: u32,
}

pub(super) struct Places {
    current: Place,
    previous: Place,
    stack: Vec<(Place, Place)>,
    /// Each section's name, the directive that first went there and where it starts.
    sections: Vec<(String, String, usize)>,
    /// Where each stretch of lines in one place starts.
    changes: Vec<(usize, Place)>,
    /// Whether to put each section's lines together, as subsections and `.org` need.
    pub(super) sorts: bool,
}

/// The subsection that `.data 1` or `.subsection 1` goes to.
fn part(text: &str) -> u32 {
    text.trim().parse().unwrap_or(0)
}

/// The section and the subsection that `.pushsection .data, 1` goes to.
fn named(text: &str) -> (&str, u32) {
    let (section, rest) = text.split_once(',').unwrap_or((text, ""));
    (section.trim(), part(rest.split(',').next().unwrap_or("")))
}

/// Whether a line needs its section's lines in one piece.
pub(super) fn sorts(parts: &Parts) -> bool {
    match parts.word.to_ascii_lowercase().as_str() {
        ".subsection" | ".org" => true,
        ".text" | ".data" | ".bss" => part(parts.rest) > 0,
        ".section" | ".pushsection" => named(parts.rest).1 > 0,
        _ => definition(parts).is_some_and(|(name, _)| name == "."),
    }
}

impl Places {
    pub(super) fn new(sorts: bool) -> Self {
        let text = Place {
            section: ".text".into(),
            part: 0,
        };
        Places {
            current: text.clone(),
            previous: text.clone(),
            stack: Vec::new(),
            sections: vec![(".text".into(), " .text".into(), 0)],
            changes: vec![(0, text)],
            sorts,
        }
    }

    /// The line the current section starts at: that of its directive if lines are to be sorted.
    pub(super) fn start(&self) -> usize {
        self.start_of(&self.current.section)
    }

    fn start_of(&self, section: &str) -> usize {
        match self.sections.iter().position(|(name, ..)| name == section) {
            // Line 0 may be a directive that starts another section.
            Some(0) if self.sorts => usize::MAX,
            Some(at) => self.sections[at].2,
            None => 0,
        }
    }

    /// Follows a directive on line `at` that goes to another section, and gives what to write.
    pub(super) fn go(&mut self, word: &str, text: &str, at: usize) -> Option<String> {
        let text = text.trim();
        let to = |section: &str, part: u32| Place {
            section: section.trim_matches('"').to_string(),
            part,
        };
        let (section, number) = named(text);
        let next = match word {
            ".text" | ".data" | ".bss" => to(word, part(text)),
            ".section" => to(section, number),
            ".pushsection" => {
                (self.stack).push((self.current.clone(), self.previous.clone()));
                to(section, number)
            }
            ".subsection" => to(&self.current.section, part(text)),
            ".previous" => self.previous.clone(),
            ".popsection" => {
                let (current, previous) = self.stack.pop()?;
                self.current = current.clone();
                self.previous = previous;
                current
            }
            _ => return None,
        };
        if !self.sections.iter().any(|(name, ..)| *name == next.section) {
            let directive = match word {
                ".section" | ".pushsection" if number > 0 => format!(" .section {section}"),
                ".section" | ".pushsection" => format!(" .section {text}"),
                _ => format!(" {word}"),
            };
            (self.sections).push((
                next.section.clone(),
                directive,
                at + usize::from(!self.sorts),
            ));
        }
        if word != ".popsection" {
            self.previous = std::mem::replace(&mut self.current, next);
        }
        self.changes.push((at, self.current.clone()));
        let known = |(name, ..): &&(String, String, usize)| *name == self.current.section;
        let directive = self.sections.iter().find(known)?.1.clone();
        self.sorts.then_some(directive)
    }

    /// The lines with those of a section together, in the order of its subsections.
    pub(super) fn sort(self, lines: Vec<Line>) -> Vec<Line> {
        if !self.sorts {
            return lines;
        }
        let mut groups: BTreeMap<(usize, u32), Vec<(usize, Line)>> = BTreeMap::new();
        let mut changes = self.changes.iter().peekable();
        let mut place = &self.current;
        for (at, line) in lines.into_iter().enumerate() {
            while let Some((_, next)) = changes.next_if(|(from, _)| *from <= at) {
                place = next;
            }
            let of = |s: &(String, String, usize)| s.0 == place.section;
            let section = self.sections.iter().position(of).unwrap_or(0);
            let group = groups.entry((section, place.part)).or_insert_with(|| {
                let directive = Line {
                    text: self.sections[section].1.clone(),
                    line: 0,
                };
                vec![(usize::MAX, directive)]
            });
            group.push((at, line));
        }
        self.renumber(groups.into_values().flatten().collect())
    }

    /// Makes the marks in the text name the lines' new places.
    fn renumber(&self, lines: Vec<(usize, Line)>) -> Vec<Line> {
        let mut places = HashMap::new();
        let mut starts = HashMap::new();
        for (new, (old, _)) in lines.iter().enumerate() {
            let after = self.changes.partition_point(|(from, _)| from <= old).max(1);
            let (from, place) = &self.changes[after - 1];
            places.insert(*old, new);
            // A section starts at its first line after a directive, whichever part that is in.
            if *old < usize::MAX && (from != old || after == 1) {
                starts.entry(self.start_of(&place.section)).or_insert(new);
            }
        }
        let new = |old: usize| *starts.get(&old).or(places.get(&old)).unwrap_or(&old);
        let lines = lines.into_iter();
        lines
            .map(|(_, line)| Line {
                text: renumber(&line.text, &new),
                ..line
            })
            .collect()
    }
}

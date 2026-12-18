//! Where each instruction is when it is as long as the assembler makes it.

use std::collections::HashMap;

use lasm_ir::{Addr, TEXT_BASE};

use crate::data::{Dialect, alignment, number};
use crate::sections::{Section, Sections};
use crate::{Arg, Expr, Item, ItemKind};

/// The length of an instruction: `bytes`, or for a jump the first of its forms that reaches.
pub struct Length<'a> {
    pub bytes: u32,
    pub jump: Option<(Target<'a>, &'a [Reach])>,
}

/// The label a jump goes to and what is added to it, if it goes to one.
pub type Target<'a> = Option<(&'a str, i64)>;

/// A jump `bytes` long whose target is from `back` before its start to `ahead` after it.
pub struct Reach {
    pub bytes: u32,
    pub back: i64,
    pub ahead: i64,
}

enum Part<'a> {
    None,
    Label(&'a str, u32),
    Align {
        to: u64,
        most: u64,
    },
    Fixed(u32),
    Jump {
        to: Target<'a>,
        forms: &'a [Reach],
        form: usize,
        section: u32,
    },
}

/// The address of every item, and the end of the code last. Items outside `.text` take no room.
pub fn place<'a, I>(
    d: &Dialect,
    items: &'a [Item<I>],
    length: impl Fn(usize, &'a I) -> Length<'a>,
) -> Vec<Addr> {
    settle(&mut parts(d, items, length))
}

/// What each item adds to the code.
fn parts<'a, I>(
    d: &Dialect,
    items: &'a [Item<I>],
    length: impl Fn(usize, &'a I) -> Length<'a>,
) -> Vec<Part<'a>> {
    let mut sections = Sections::new();
    let mut names: Vec<&[u8]> = vec![b".text"];
    let mut name = 0;
    let mut parts: Vec<Part> = Vec::with_capacity(items.len());
    for item in items {
        if sections.apply(item).unwrap_or(false) {
            let named = match &item.kind {
                ItemKind::Directive { args, .. } => match args.first() {
                    Some(Arg::Expr(Expr {
                        sym: Some(name), ..
                    })) => name.as_bytes(),
                    Some(Arg::Str(name)) => name,
                    _ => b".text",
                },
                _ => b".text",
            };
            name = names.iter().position(|n| *n == named).unwrap_or_else(|| {
                names.push(named);
                names.len() - 1
            });
            parts.push(Part::None);
            continue;
        }
        if sections.current != Section::Text {
            parts.push(Part::None);
            continue;
        }
        parts.push(match &item.kind {
            ItemKind::Label(label) => Part::Label(label, name as u32),
            ItemKind::Directive { name, args } => match alignment(d, item, name, args) {
                Ok(Some(to)) => Part::Align {
                    to,
                    most: args.get(2).and_then(number).map_or(to, |n| n as u64),
                },
                _ => Part::Fixed((d.width(name).unwrap_or(0) * args.len()) as u32),
            },
            ItemKind::Instr(i) => {
                let length = length(parts.len(), i);
                match length.jump {
                    Some((to, forms)) => Part::Jump {
                        to,
                        forms,
                        form: 0,
                        section: name as u32,
                    },
                    None => Part::Fixed(length.bytes),
                }
            }
        });
    }
    parts
}

/// Grows jumps until each reaches its target.
///
/// Like GNU `as`: every jump starts short and never shrinks, and a pass moves what follows a
/// change by `stretch`, which an alignment on the way to a later label may take up.
fn settle(parts: &mut [Part]) -> Vec<Addr> {
    let mut labels = HashMap::new();
    let mut regions = Vec::with_capacity(parts.len());
    let mut region = 0;
    let mut places = Vec::with_capacity(parts.len() + 1);
    let mut pc = TEXT_BASE as i64;
    for (index, part) in parts.iter().enumerate() {
        places.push(pc);
        regions.push(region);
        match part {
            Part::None => {}
            Part::Label(name, section) => {
                labels.insert(*name, (index, *section));
            }
            Part::Align { to, most } => {
                region += 1;
                pc += gap(pc, *to, *most);
            }
            Part::Fixed(bytes) => pc += *bytes as i64,
            Part::Jump { forms, form, .. } => pc += forms[*form].bytes as i64,
        }
    }
    places.push(pc);
    loop {
        let mut stretch = 0;
        let mut moved = false;
        for (index, part) in parts.iter_mut().enumerate() {
            let old = places[index];
            let at = old + stretch;
            places[index] = at;
            let growth = match part {
                Part::Align { to, most } => gap(at, *to, *most) - gap(old, *to, *most),
                Part::Jump {
                    to,
                    forms,
                    form,
                    section,
                } => {
                    let target = to
                        .and_then(|(name, offset)| Some((labels.get(name)?, offset)))
                        .filter(|((_, other), _)| other == section)
                        .map(|(&(label, _), offset)| {
                            let near = regions[label] == regions[index];
                            let shift = if label > index && (stretch < 0 || near) {
                                stretch
                            } else {
                                0
                            };
                            let place = places[label] + shift;
                            (if label > index { place.max(at) } else { place }) + offset
                        });
                    let before = forms[*form].bytes;
                    let reaches =
                        |f: &Reach| target.is_some_and(|t| (-f.back..=f.ahead).contains(&(t - at)));
                    while *form + 1 < forms.len() && !reaches(&forms[*form]) {
                        *form += 1;
                    }
                    (forms[*form].bytes - before) as i64
                }
                _ => 0,
            };
            stretch += growth;
            moved |= growth != 0;
        }
        places[parts.len()] += stretch;
        if !moved {
            return places.into_iter().map(|at| at as Addr).collect();
        }
    }
}

fn gap(at: i64, to: u64, most: u64) -> i64 {
    let gap = (at as u64).next_multiple_of(to) as i64 - at;
    if gap as u64 <= most { gap } else { 0 }
}

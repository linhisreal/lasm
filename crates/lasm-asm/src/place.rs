use std::collections::HashMap;

use lasm_ir::{Addr, DATA_BASE, Diagnostic};

use crate::data::{Dialect, align_up, alignment, data_directive, number};
use crate::prelude::directive;
use crate::sections::{Section, Sections};
use crate::{Arg, Expr, Item, ItemKind};

// `bytes`, or for a jump the first of its forms that reaches.
pub struct Length<'a> {
    pub bytes: u32,
    pub jump: Option<(Target<'a>, &'a [Reach])>,
}

pub type Target<'a> = Option<(&'a str, i64)>;

// The target is from `back` before the jump's start to `ahead` after it.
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

pub fn place<'a, I>(
    d: &Dialect,
    items: &'a [Item<I>],
    start: Addr,
    length: impl Fn(usize, &'a I) -> Length<'a>,
) -> Vec<Addr> {
    settle(&mut parts(d, items, length), start)
}

// The largest alignment in .text if there is data in it.
fn aligned_among_data<I>(d: &Dialect, items: &[Item<I>]) -> Option<u64> {
    let mut sections = Sections::new();
    let mut most = 16;
    let mut data = false;
    for item in items {
        if sections.apply(item).unwrap_or(true) || sections.current != Section::Text {
            continue;
        }
        if let ItemKind::Directive { name, args } = &item.kind {
            data |= d.is_data(name);
            most = most.max(alignment(d, item, name, args).ok().flatten().unwrap_or(1));
        }
    }
    data.then_some(most)
}

// A program with data among its code has all of .text in memory, after its `image` bytes of data.
pub fn start_in_memory<I>(d: &Dialect, items: &[Item<I>], image: usize) -> Option<Addr> {
    let most = aligned_among_data(d, items)?;
    Some(align_up(u64::from(DATA_BASE) + image as u64, most) as Addr)
}

pub fn align_end<I>(d: &Dialect, items: &mut Vec<Item<I>>) {
    if aligned_among_data(d, items).is_some() {
        let four = Expr {
            offset: 4,
            ..Expr::default()
        };
        items.push(directive(".text", Vec::new()));
        items.push(directive(".balign", vec![Arg::Expr(four)]));
    }
}

// The bytes of .text in memory: zeros but for its data.
#[derive(Default)]
pub struct Code {
    pub start: Addr,
    pub bytes: Vec<u8>,
}

impl Code {
    pub fn directive<I>(
        &mut self,
        d: &Dialect,
        pc: Addr,
        (item, name, args): (&Item<I>, &str, &[Arg]),
        resolve: &dyn Fn(&Expr) -> Result<i64, String>,
    ) -> Result<(), Diagnostic> {
        self.bytes.resize((pc - self.start) as usize, 0);
        data_directive(d, item, name, args, &mut self.bytes, resolve)
    }

    pub fn append(mut self, end: Addr, image: &mut Vec<u8>) {
        self.bytes.resize((end - self.start) as usize, 0);
        image.resize((self.start - DATA_BASE) as usize, 0);
        image.append(&mut self.bytes);
    }
}

fn parts<'a, I>(
    d: &Dialect,
    items: &'a [Item<I>],
    length: impl Fn(usize, &'a I) -> Length<'a>,
) -> Vec<Part<'a>> {
    let mut sections = Sections::new();
    let mut names: Vec<&[u8]> = vec![b".text"];
    // Where each section starts in `parts`, and its largest alignment, which GNU `as` starts it at.
    let mut widths = vec![(None, 1)];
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
                widths.push((Some(parts.len()), 1));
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
            ItemKind::Directive {
                name: directive,
                args,
            } => match alignment(d, item, directive, args) {
                Ok(Some(to)) => {
                    widths[name].1 = to.max(widths[name].1);
                    Part::Align {
                        to,
                        most: args.get(2).and_then(number).map_or(to, |n| n as u64),
                    }
                }
                _ => Part::Fixed(size(d, item, directive, args)),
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
    for (start, to) in widths {
        if let Some(start) = start
            && to > 1
        {
            parts[start] = Part::Align { to, most: to };
        }
    }
    parts
}

fn size<I>(d: &Dialect, item: &Item<I>, name: &str, args: &[Arg]) -> u32 {
    if let Some(width) = d.width(name) {
        return (width * args.len()) as u32;
    }
    let mut bytes = Vec::new();
    if d.is_data(name) {
        // The layout pass reports a bad directive.
        let _ = data_directive(d, item, name, args, &mut bytes, &|_: &_| Ok(0));
    }
    bytes.len() as u32
}

fn settle(parts: &mut [Part], start: Addr) -> Vec<Addr> {
    // Like GNU `as`, a jump starts short and never shrinks, and a pass moves what follows by `stretch`.
    let mut labels = HashMap::new();
    let mut regions = Vec::with_capacity(parts.len());
    let mut region = 0;
    let mut places = Vec::with_capacity(parts.len() + 1);
    let mut pc = start as i64;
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

use std::collections::HashSet;

use lasm_ir::{Addr, Diagnostic};

use crate::data::{Dialect, alignment};
use crate::prelude::directive;
use crate::sections::Sections;
use crate::{Arg, Expr, Item, ItemKind};

// The C library's word for exclusive accesses, linked only into programs that start threads.
pub const MONITOR: &str = "__lasm_monitor";
// Where a signal from another process arrives, linked only into programs that may catch one.
const ARRIVED: &str = "__lasm_arrived";
// What makes a process, linked only into programs that make one.
const FORK: &str = "__lasm_fork";
// Where x86-64's `%fs` points, after the program's thread-local variables.
pub const BLOCK: &str = "__lasm_tls_block";

const LEAST_ALIGN: u64 = 64;

fn has<I>(items: &[Item<I>], label: &str) -> bool {
    (items.iter()).any(|item| matches!(&item.kind, ItemKind::Label(name) if name == label))
}

pub fn starts<I>(items: &[Item<I>]) -> bool {
    has(items, MONITOR)
}

pub fn library<I>(items: &[Item<I>], pcs: &[Addr], ends: impl Fn(&I) -> bool) -> Option<Addr> {
    let end = |item: &Item<I>| matches!(&item.kind, ItemKind::Instr(i) if ends(i));
    let library = pcs[items.iter().position(end)? + 1];
    (starts(items) || has(items, ARRIVED)).then_some(library)
}

pub fn asks<I>(
    items: &[Item<I>],
    ends: impl Fn(&I) -> bool,
    calls: impl Fn(&I) -> bool,
    names: impl Fn(&I) -> bool,
) -> bool {
    // A program that asks Linux for processes or signals itself goes on from any of its system calls.
    let own = (items.iter())
        .filter_map(|item| match &item.kind {
            ItemKind::Instr(i) => Some(i),
            _ => None,
        })
        .take_while(|&i| !ends(i));
    let (mut called, mut named) = (false, false);
    for i in own {
        called |= calls(i);
        named |= names(i);
    }
    called && named
}

// A process made in a signal's handler may have to make the interrupted system call again, so in
// such programs each starts a block that can be entered.
pub fn calls<'a, I>(
    items: &'a [Item<I>],
    pcs: &'a [Addr],
    asks: bool,
    calls: impl Fn(&I) -> bool + 'a,
) -> impl Iterator<Item = Addr> + 'a {
    let again = asks || has(items, ARRIVED) && has(items, FORK);
    (items.iter().zip(pcs))
        .filter(move |(item, _)| again && matches!(&item.kind, ItemKind::Instr(i) if calls(i)))
        .map(|(_, &pc)| pc)
}

#[derive(Clone, Copy, PartialEq)]
enum Kind {
    Filled,
    Zero,
    Other,
}

fn kind(section: &str) -> Kind {
    match section.split('.').nth(1) {
        Some("tdata") => Kind::Filled,
        Some("tbss") => Kind::Zero,
        _ => Kind::Other,
    }
}

#[derive(Clone, Copy, PartialEq)]
enum Use {
    Code,
    Changes,
    Other,
}

fn usage(section: &str) -> Use {
    match section.split('.').nth(1) {
        Some("text") => Use::Code,
        Some("data") if !section.starts_with(".data.rel.ro") => Use::Changes,
        Some("bss") => Use::Changes,
        _ => Use::Other,
    }
}

// The library's functions that use its variables start with a fence, as one thread at a time runs
// them. `user` is how many items are the program's own.
pub fn mark<I: Clone>(
    items: Vec<Item<I>>,
    user: usize,
    names: impl Fn(&Item<I>) -> Vec<&String>,
    fence: &Item<I>,
) -> Vec<Item<I>> {
    let mut variables = HashSet::new();
    let (mut start, mut marked) = (None, HashSet::new());
    for pass in 0..2 {
        let mut sections = Sections::sorted_by(usage);
        for (index, item) in items.iter().enumerate() {
            if sections.apply(item) == Ok(true) || index < user {
                continue;
            }
            match (&item.kind, sections.current) {
                (ItemKind::Label(name), Use::Changes) if pass == 0 => {
                    variables.insert(name);
                }
                _ if pass == 0 => {}
                (ItemKind::Label(name), Use::Code) if !name.starts_with('.') => {
                    start = Some(index);
                }
                (ItemKind::Instr(_), Use::Code)
                    if names(item).iter().any(|name| variables.contains(name)) =>
                {
                    marked.extend(start);
                }
                _ => {}
            }
        }
    }
    let mut out = Vec::with_capacity(items.len() + marked.len());
    for (index, item) in items.into_iter().enumerate() {
        out.push(item);
        if marked.contains(&index) {
            out.push(fence.clone());
        }
    }
    out
}

// Each thread has a copy of the thread-local variables, so they go next to each other, with what
// they start as beside them. `user` is how many items are the program's own.
pub fn gather<I: Clone>(
    d: &Dialect,
    items: Vec<Item<I>>,
    user: usize,
    word: &str,
    block: Option<u32>,
) -> Result<(Vec<Item<I>>, usize), Diagnostic> {
    let mut sections = Sections::sorted_by(kind);
    let (mut rest, mut filled, mut zeros) = (Vec::with_capacity(items.len()), vec![], vec![]);
    let (mut align, mut left) = (LEAST_ALIGN, user);
    for (index, item) in items.into_iter().enumerate() {
        let changed = sections.apply(&item) == Ok(true);
        // Common storage is .bss, whatever section names it.
        let common = matches!(&item.kind, ItemKind::Directive { name, .. }
            if matches!(name.as_str(), ".comm" | ".lcomm" | ".local"));
        if changed || common || sections.current == Kind::Other {
            rest.push(item);
            continue;
        }
        if let ItemKind::Directive { name, args } = &item.kind {
            align = align.max(alignment(d, &item, name, args)?.unwrap_or(1));
        }
        left -= usize::from(index < user);
        match sections.current {
            Kind::Filled => filled.push(item),
            _ => zeros.push(item),
        }
    }
    let number = |n: u64| {
        Arg::Expr(Expr {
            offset: n as i64,
            ..Expr::default()
        })
    };
    let named = |name: &str| {
        Arg::Expr(Expr {
            sym: Some(name.into()),
            ..Expr::default()
        })
    };
    let label = |name: &str| Item {
        kind: ItemKind::Label(name.into()),
        ..directive("", Vec::new())
    };
    let values = filled.iter().filter(|item| match &item.kind {
        ItemKind::Directive { name, .. } => name.contains("align") || d.is_data(name),
        _ => false,
    });
    let values: Vec<_> = values.cloned().collect();
    let aligned = || directive(".balign", vec![number(align)]);
    rest.extend([
        directive(".data", Vec::new()),
        aligned(),
        label("__lasm_tls_from"),
    ]);
    rest.append(&mut filled);
    rest.append(&mut zeros);
    if let Some(size) = block {
        rest.extend([
            directive(".balign", vec![number(16)]),
            label(BLOCK),
            directive(".zero", vec![number(size.into())]),
        ]);
    }
    rest.extend([label("__lasm_tls_to"), aligned(), label("__lasm_tls_image")]);
    rest.extend(values);
    rest.extend([
        label("__lasm_tls_filled"),
        directive(".balign", vec![number(16)]),
        label("__lasm_tls"),
    ]);
    let place = if block.is_some() {
        named(BLOCK)
    } else {
        number(0)
    };
    let words = ["from", "to", "image", "filled"].map(|end| named(&format!("__lasm_tls_{end}")));
    let words = words.into_iter().chain([place, number(align)]);
    rest.extend(words.map(|w| directive(word, vec![w])));
    Ok((rest, left))
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::data::Align;

    fn named(name: &str) -> Arg {
        Arg::Expr(Expr {
            sym: Some(name.into()),
            ..Expr::default()
        })
    }

    fn label(name: &str) -> Item<&'static str> {
        Item {
            kind: ItemKind::Label(name.into()),
            ..directive("", Vec::new())
        }
    }

    fn code(uses: &'static str) -> Item<&'static str> {
        Item {
            kind: ItemKind::Instr(uses),
            ..directive("", Vec::new())
        }
    }

    fn section(name: &str) -> Item<&'static str> {
        directive(".section", vec![named(name)])
    }

    fn shape(items: &[Item<&'static str>]) -> Vec<String> {
        (items.iter())
            .map(|item| match &item.kind {
                ItemKind::Label(name) => format!("{name}:"),
                ItemKind::Directive { name, .. } => name.clone(),
                ItemKind::Instr(uses) => uses.to_string(),
            })
            .collect()
    }

    #[test]
    fn thread_local_variables_go_next_to_each_other_with_a_copy_of_their_values() {
        let items = vec![
            section(".tdata"),
            label("seven"),
            directive(".word", Vec::new()),
            section(".tbss.zero"),
            label("zero"),
            directive(".zero", Vec::new()),
            directive(".comm", vec![named("plain")]),
            section(".text"),
            code("last"),
        ];
        let count = items.len();
        let d = Dialect {
            align: Align::Bytes,
            widths: &[(".word", 4)],
            ignored: &[],
        };
        let (items, user) = gather(&d, items, count, ".word", None).unwrap();
        let shape = shape(&items);
        assert_eq!(user, 5, "{shape:?}");
        assert_eq!(shape[2..5], [".comm", ".section", "last"]);
        let own = shape.iter().position(|s| s == "__lasm_tls_from:").unwrap();
        assert_eq!(
            shape[own + 1..own + 9],
            [
                "seven:",
                ".word",
                "zero:",
                ".zero",
                "__lasm_tls_to:",
                ".balign",
                "__lasm_tls_image:",
                ".word"
            ]
        );
    }

    #[test]
    fn library_functions_that_use_its_variables_start_with_a_fence() {
        let library = |kind: &str| {
            vec![
                label("main"),
                code("count"),
                label("reads"),
                code("other"),
                label(".l0"),
                code("count"),
                label("pure"),
                code("other"),
                section(kind),
                label("count"),
            ]
        };
        fn names<'a>(item: &'a Item<&'static str>) -> Vec<&'a String> {
            match &item.kind {
                ItemKind::Instr("count") => vec![&*NAME],
                _ => Vec::new(),
            }
        }
        static NAME: std::sync::LazyLock<String> = std::sync::LazyLock::new(|| "count".into());
        let fence = code("fence");
        let changed = shape(&mark(library(".bss"), 2, names, &fence));
        assert_eq!(changed[..5], ["main:", "count", "reads:", "fence", "other"]);
        assert_eq!(changed.iter().filter(|s| *s == "fence").count(), 1);
        for kind in [".data.rel.ro", ".tbss"] {
            assert_eq!(mark(library(kind), 2, names, &fence).len(), 10, "{kind}");
        }
    }
}

use std::collections::BTreeMap;

use crate::prelude::directive;
use crate::sections::Sections;
use crate::{Arg, Expr, Item, ItemKind};

pub const ENTRIES: [&str; 3] = ["_start", "__lasm_start", "main"];

const LISTS: [&str; 3] = ["preinit_array", "init_array", "fini_array"];

// What only works after `__lasm_start`: functions to run at the end, and the program's name.
const NEEDS_START: [&str; 23] = [
    "wordexp",
    "openlog",
    "syslog",
    "__syslog_chk",
    "vsyslog",
    "atexit",
    "__cxa_atexit",
    "__aeabi_atexit",
    "__cxa_thread_atexit",
    "program_invocation_name",
    "program_invocation_short_name",
    "__progname",
    "__progname_full",
    "err",
    "errx",
    "verr",
    "verrx",
    "warn",
    "warnx",
    "vwarn",
    "vwarnx",
    "error",
    "error_at_line",
];

// What a compiler calls at the start of each function for `-pg`.
const COUNTS: [&str; 4] = ["mcount", "_mcount", "__fentry__", "__gnu_mcount_nc"];

type Place = Option<(usize, u32)>;

fn place(section: &str) -> Place {
    let name = section.strip_prefix('.')?;
    let (list, priority) = name.split_once('.').unwrap_or((name, ""));
    let list = LISTS.iter().position(|&known| known == list)?;
    // Functions without a priority run after those with one.
    Some((list, priority.parse().unwrap_or(u32::MAX)))
}

pub fn gather<I>(
    items: Vec<Item<I>>,
    pointer: &'static str,
    names: impl Fn(&Item<I>) -> Vec<&String>,
) -> Vec<Item<I>> {
    let mut sections = Sections::sorted_by(place);
    let mut functions: BTreeMap<(usize, u32), Vec<Item<I>>> = BTreeMap::new();
    let mut rest = Vec::with_capacity(items.len());
    let (mut has_main, mut has_start, mut needs, mut named) = (false, false, false, false);
    let (mut counted, mut own) = (false, false);
    for item in items {
        if let ItemKind::Label(name) = &item.kind {
            has_main |= name == "main";
            has_start |= name == "_start";
            own |= COUNTS.contains(&name.as_str());
        }
        for name in names(&item) {
            needs |= NEEDS_START.contains(&name.as_str());
            counted |= COUNTS.contains(&name.as_str());
            named |= name.contains("_array_");
        }
        // A bad section directive stays, for the pass that reports it.
        let list = sections.current;
        match (list, sections.apply(&item)) {
            (Some(place), Ok(false)) => functions.entry(place).or_default().push(item),
            _ => rest.push(item),
        }
    }
    counted &= has_main && !has_start && !own;
    if counted {
        let start = Expr {
            sym: Some("__lasm_profile_start".into()),
            ..Expr::default()
        };
        // Before anything else, which it may want to count.
        let cell = directive(pointer, vec![Arg::Expr(start)]);
        functions.entry((0, 0)).or_default().insert(0, cell);
    }
    let starts = has_main && !has_start && (needs || !functions.is_empty());
    if !starts && !named && functions.is_empty() {
        return rest;
    }
    let sixteen = Expr {
        offset: 16,
        ..Expr::default()
    };
    rest.push(directive(".data", Vec::new()));
    rest.push(directive(".balign", vec![Arg::Expr(sixteen)]));
    let mut functions: Vec<_> = functions.into_iter().collect();
    for (list, name) in LISTS.iter().enumerate() {
        rest.push(label(format!("__{name}_start")));
        let from = functions.iter().take_while(|((of, _), _)| *of == list);
        for (_, items) in functions.drain(..from.count()) {
            rest.extend(items);
        }
        rest.push(label(format!("__{name}_end")));
    }
    if starts {
        let start = Expr {
            sym: Some(ENTRIES[1].into()),
            ..Expr::default()
        };
        rest.push(directive(".globl", vec![Arg::Expr(start)]));
    }
    rest
}

fn label<I>(name: String) -> Item<I> {
    Item {
        kind: ItemKind::Label(name),
        ..directive("", Vec::new())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn named(name: &str) -> Arg {
        Arg::Expr(Expr {
            sym: Some(name.into()),
            ..Expr::default()
        })
    }

    fn shape(items: Vec<Item<()>>) -> Vec<String> {
        let names = |item: &Item<()>| match &item.kind {
            ItemKind::Directive { args, .. } => {
                crate::named(args).map(|(n, _)| n.clone()).collect()
            }
            _ => Vec::new(),
        };
        let gathered = gather(items, ".word", |item| match &item.kind {
            ItemKind::Directive { args, .. } => crate::named(args).map(|(n, _)| n).collect(),
            _ => Vec::new(),
        });
        (gathered.iter())
            .map(|item| match &item.kind {
                ItemKind::Label(name) => format!("{name}:"),
                ItemKind::Directive { name, .. } => format!("{name} {}", names(item).join(" ")),
                ItemKind::Instr(()) => "instr".into(),
            })
            .collect()
    }

    #[test]
    fn functions_run_in_the_order_of_their_priority() {
        let items = vec![
            label("main".into()),
            directive(".section", vec![named(".init_array")]),
            directive(".word", vec![named("plain")]),
            directive(".pushsection", vec![named(".init_array.00200")]),
            directive(".word", vec![named("second")]),
            directive(".popsection", Vec::new()),
            directive(".word", vec![named("other")]),
            directive(".section", vec![named(".fini_array.101")]),
            directive(".word", vec![named("last")]),
            directive(".section", vec![named(".init_array.101")]),
            directive(".word", vec![named("first")]),
            directive(".text", Vec::new()),
        ];
        let shape = shape(items);
        let from = shape.iter().position(|s| s == "__init_array_start:");
        assert_eq!(
            shape[from.unwrap()..],
            [
                "__init_array_start:",
                ".word first",
                ".word second",
                ".word plain",
                ".word other",
                "__init_array_end:",
                "__fini_array_start:",
                ".word last",
                "__fini_array_end:",
                ".globl __lasm_start",
            ]
        );
    }

    #[test]
    fn a_program_with_its_own_start_runs_them_itself() {
        let items = vec![
            label("_start".into()),
            label("main".into()),
            directive(".section", vec![named(".init_array")]),
            directive(".word", vec![named("f")]),
        ];
        assert!(!shape(items).contains(&".globl __lasm_start".to_string()));
    }

    #[test]
    fn a_program_without_them_stays_as_it_is() {
        let items = vec![label("main".into()), directive(".word", vec![named("f")])];
        assert_eq!(shape(items), ["main:", ".word f"]);
    }
}

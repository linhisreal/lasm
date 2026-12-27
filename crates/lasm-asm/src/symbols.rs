use std::collections::{BTreeMap, HashMap, HashSet};

use crate::labels::is_alias;
use crate::prelude::directive;
use crate::sections::Sections;
use crate::{Arg, Expr, Item, ItemKind};

const RESOLVED: &str = "gnu_indirect_function";

pub(crate) fn defined<'a, I: 'a>(items: impl Iterator<Item = &'a Item<I>>) -> HashSet<&'a str> {
    items
        .filter_map(|item| match &item.kind {
            ItemKind::Label(name) => Some(name.as_str()),
            ItemKind::Directive { name, args } if is_alias(name) => first(args),
            _ => None,
        })
        .collect()
}

fn first(args: &[Arg]) -> Option<&str> {
    match args.first() {
        Some(Arg::Expr(e)) => e.sym.as_deref(),
        Some(Arg::Word(name)) => Some(name),
        _ => None,
    }
}

fn label<I>(name: String) -> Item<I> {
    Item {
        kind: ItemKind::Label(name),
        ..directive("", Vec::new())
    }
}

fn named(name: &str) -> Arg {
    Arg::Expr(Expr {
        sym: Some(name.into()),
        ..Expr::default()
    })
}

pub fn absent<I>(mut items: Vec<Item<I>>) -> Vec<Item<I>> {
    // A weak symbol that nothing defines, the C library included, is at address 0.
    let mut weak: Vec<String> = Vec::new();
    for item in &items {
        if let ItemKind::Directive { name, args } = &item.kind
            && name == ".weak"
        {
            let names = args
                .iter()
                .filter_map(|arg| first(std::slice::from_ref(arg)));
            weak.extend(names.map(String::from));
        }
    }
    if weak.is_empty() {
        return items;
    }
    weak.sort_unstable();
    weak.dedup();
    let known = defined(items.iter());
    weak.retain(|name| !known.contains(name.as_str()));
    items.extend(
        weak.iter()
            .map(|name| directive(".set", vec![named(name), Arg::Expr(Expr::default())])),
    );
    items
}

pub fn bounds<I>(items: Vec<Item<I>>, names: impl Fn(&Item<I>) -> Vec<&String>) -> Vec<Item<I>> {
    // The linker gives `__start_x` and `__stop_x` to a section `x`, so its parts go next to each other.
    let mut asked: Vec<String> = Vec::new();
    for item in &items {
        for name in names(item) {
            let section = name.strip_prefix("__start_");
            asked.extend((section.or_else(|| name.strip_prefix("__stop_"))).map(String::from));
        }
    }
    if asked.is_empty() {
        return items;
    }
    asked.sort_unstable();
    asked.dedup();
    let known = defined(items.iter());
    asked.retain(|name| !known.contains(format!("__start_{name}").as_str()));
    let mut parts: BTreeMap<usize, Vec<Item<I>>> = BTreeMap::new();
    let mut rest = Vec::with_capacity(items.len());
    let place = asked.clone();
    let mut sections = Sections::sorted_by(move |name| place.iter().position(|n| n == name));
    for item in items {
        let section = sections.current;
        if let ItemKind::Directive { name, args } = &item.kind
            && matches!(name.as_str(), ".section" | ".pushsection")
            && let Some(n) = asked.iter().position(|n| Some(n.as_str()) == first(args))
        {
            parts.entry(n).or_default();
        }
        // A bad section directive stays, for the pass that reports it.
        match (section, sections.apply(&item)) {
            (Some(n), Ok(false)) => parts.entry(n).or_default().push(item),
            _ => rest.push(item),
        }
    }
    for (n, items) in parts {
        let name = &asked[n];
        rest.push(directive(".data", Vec::new()));
        // The section starts at its largest alignment.
        for item in &items {
            if let ItemKind::Directive { name, args } = &item.kind
                && name.contains("align")
            {
                rest.push(directive(name, args.clone()));
            }
        }
        rest.push(label(format!("__start_{name}")));
        rest.extend(items);
        rest.push(label(format!("__stop_{name}")));
    }
    rest
}

pub fn resolvers<I>(
    mut items: Vec<Item<I>>,
    write: impl Fn(&str, &str, &str) -> Vec<Item<I>>,
) -> Vec<Item<I>> {
    // `write` gives the code of a function that jumps to what its resolver returned.
    let mut chosen: HashMap<String, String> = HashMap::new();
    for item in &items {
        if let ItemKind::Directive { name, args } = &item.kind
            && name == ".type"
            && matches!(args.get(1), Some(Arg::Word(kind)) if kind.ends_with(RESOLVED))
            && let Some(name) = first(args)
        {
            chosen.insert(name.into(), format!("__lasm_choose_{name}"));
        }
    }
    if chosen.is_empty() {
        return items;
    }
    for item in &mut items {
        match &mut item.kind {
            ItemKind::Label(name) => {
                if let Some(other) = chosen.get(name) {
                    name.clone_from(other);
                }
            }
            ItemKind::Directive { name, args } if is_alias(name) => {
                if let Some(Arg::Expr(Expr {
                    sym: Some(name), ..
                })) = args.first_mut()
                    && let Some(other) = chosen.get(name)
                {
                    name.clone_from(other);
                }
            }
            _ => {}
        }
    }
    let mut chosen: Vec<_> = chosen.into_iter().collect();
    chosen.sort_unstable();
    for (name, resolver) in chosen {
        let mut code = write(&name, &resolver, &format!("__lasm_chosen_{name}"));
        code.iter_mut().for_each(|item| item.line = 0);
        items.extend(code);
    }
    items
}

#[cfg(test)]
mod tests {
    use super::*;

    fn word(name: &str) -> Arg {
        Arg::Word(name.into())
    }

    fn shape(items: &[Item<()>]) -> Vec<String> {
        (items.iter())
            .map(|item| match &item.kind {
                ItemKind::Label(name) => format!("{name}:"),
                ItemKind::Directive { name, args } => {
                    format!(
                        "{name} {}",
                        args.first().and_then(|_| first(args)).unwrap_or("")
                    )
                }
                ItemKind::Instr(()) => "instr".into(),
            })
            .collect()
    }

    fn names(item: &Item<()>) -> Vec<&String> {
        match &item.kind {
            ItemKind::Directive { args, .. } => crate::named(args).map(|(n, _)| n).collect(),
            _ => Vec::new(),
        }
    }

    #[test]
    fn only_weak_symbols_that_nothing_defines_become_0() {
        let items = vec![
            directive(".weak", vec![word("gone"), word("here")]),
            directive(".weak", vec![word("other")]),
            label("here".into()),
            directive(".set", vec![named("other"), named("here")]),
        ];
        let shape = shape(&absent(items));
        assert_eq!(shape[4..], [".set gone"]);
    }

    #[test]
    fn the_parts_of_a_section_with_bounds_go_next_to_each_other() {
        let items = vec![
            directive(".section", vec![named("list")]),
            directive(".word", vec![named("a")]),
            directive(".text", Vec::new()),
            directive(".word", vec![named("__start_list")]),
            directive(".word", vec![named("__stop_none")]),
            directive(".section", vec![named("list")]),
            directive(".balign", vec![Arg::Expr(Expr::default())]),
            directive(".word", vec![named("b")]),
        ];
        let shape = shape(&bounds(items, names));
        assert_eq!(
            shape[5..],
            [
                ".data ",
                ".balign ",
                "__start_list:",
                ".word a",
                ".balign ",
                ".word b",
                "__stop_list:"
            ]
        );
    }

    #[test]
    fn a_resolver_gives_its_name_to_the_code_that_jumps() {
        let items = vec![
            directive(".type", vec![word("f"), word("gnu_indirect_function")]),
            directive(".set", vec![named("f"), named("pick")]),
            directive(".type", vec![word("g"), word("gnu_indirect_function")]),
            label("g".into()),
        ];
        let write = |name: &str, choose: &str, chosen: &str| {
            vec![label(format!("{name}/{choose}/{chosen}"))]
        };
        let shape = shape(&resolvers(items, write));
        assert_eq!(shape[1], ".set __lasm_choose_f");
        assert_eq!(
            shape[3..],
            [
                "__lasm_choose_g:",
                "f/__lasm_choose_f/__lasm_chosen_f:",
                "g/__lasm_choose_g/__lasm_chosen_g:"
            ]
        );
    }
}

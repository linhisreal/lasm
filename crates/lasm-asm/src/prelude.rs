use std::collections::{HashMap, HashSet};

use lasm_ir::Diagnostic;

use crate::{Item, ItemKind};

/// Prelude lines are numbered from here, so they never look like a line of the user's file.
pub const PRELUDE_LINE: u32 = 1 << 24;

/// Splits a prelude at its global labels; lines before the first are dropped.
pub fn chunks<I>(items: Vec<Item<I>>) -> Vec<(String, Vec<Item<I>>)> {
    let mut chunks: Vec<(String, Vec<Item<I>>)> = Vec::new();
    for mut item in items {
        if item.line > 0 {
            item.line += PRELUDE_LINE;
        }
        if let ItemKind::Label(name) = &item.kind
            && !name.starts_with('.')
            && !name.starts_with(|c: char| c.is_ascii_digit())
        {
            chunks.push((name.clone(), Vec::new()));
        }
        if let Some((_, chunk)) = chunks.last_mut() {
            chunk.push(item);
        }
    }
    chunks
}

fn directive<I>(name: &str) -> Item<I> {
    Item {
        line: 0,
        col: 0,
        kind: ItemKind::Directive {
            name: name.into(),
            args: Vec::new(),
        },
        operand_cols: Vec::new(),
    }
}

/// Appends the prelude chunks the program names but doesn't define, and those they name.
pub fn link<I>(
    mut items: Vec<Item<I>>,
    prelude: impl FnOnce() -> HashMap<String, Vec<Item<I>>>,
    names: impl Fn(&Item<I>) -> Vec<&String>,
    end_of_text: I,
) -> Vec<Item<I>> {
    let mut prelude = Some(prelude);
    let mut chunks: Option<HashMap<String, Vec<Item<I>>>> = None;
    let mut end_of_text = Some(end_of_text);
    loop {
        let defined: HashSet<&str> = items
            .iter()
            .filter_map(|item| match &item.kind {
                ItemKind::Label(name) => Some(name.as_str()),
                _ => None,
            })
            .collect();
        let mut wanted: Vec<String> = items
            .iter()
            .flat_map(&names)
            .filter(|sym| !defined.contains(sym.as_str()))
            .cloned()
            .collect();
        if wanted.is_empty() {
            return items;
        }
        let chunks = chunks.get_or_insert_with(|| prelude.take().expect("read once")());
        wanted.retain(|name| chunks.contains_key(name));
        if wanted.is_empty() {
            return items;
        }
        wanted.sort();
        wanted.dedup();
        if let Some(end) = end_of_text.take() {
            items.push(directive(".text"));
            items.push(Item {
                line: 0,
                col: 0,
                kind: ItemKind::Instr(end),
                operand_cols: Vec::new(),
            });
        }
        for name in wanted {
            if let Some(chunk) = chunks.remove(&name) {
                let code = chunk.iter().any(|i| matches!(i.kind, ItemKind::Instr(_)));
                items.push(directive(if code { ".text" } else { ".data" }));
                items.extend(chunk);
            }
        }
    }
}

/// Moves a diagnostic on a prelude line to line 0, which the report shows as the built-in prelude.
pub fn locate(mut d: Diagnostic) -> Diagnostic {
    if d.line >= PRELUDE_LINE {
        d.line = 0;
        d.col = 0;
    }
    d
}

#[cfg(test)]
mod tests {
    use super::*;

    type Line = Item<Vec<String>>;

    fn line(kind: ItemKind<Vec<String>>) -> Line {
        Item {
            line: 0,
            col: 0,
            kind,
            operand_cols: Vec::new(),
        }
    }

    fn label(name: &str) -> Line {
        line(ItemKind::Label(name.into()))
    }

    fn call(names: &[&str]) -> Line {
        line(ItemKind::Instr(
            names.iter().map(|n| n.to_string()).collect(),
        ))
    }

    fn word() -> Line {
        line(ItemKind::Directive {
            name: ".word".into(),
            args: Vec::new(),
        })
    }

    fn named(item: &Line) -> Vec<&String> {
        match &item.kind {
            ItemKind::Instr(names) => names.iter().collect(),
            _ => Vec::new(),
        }
    }

    fn prelude() -> HashMap<String, Vec<Line>> {
        let lines = vec![
            label("a"),
            call(&["b"]),
            label(".La"),
            label("b"),
            call(&[]),
            label("c"),
            call(&[]),
            label("table"),
            word(),
        ];
        chunks(lines).into_iter().collect()
    }

    fn shape(items: &[Line]) -> Vec<String> {
        items
            .iter()
            .map(|item| match &item.kind {
                ItemKind::Label(name) => format!("{name}:"),
                ItemKind::Directive { name, .. } => name.clone(),
                ItemKind::Instr(names) => format!("call {}", names.join(" ")),
            })
            .collect()
    }

    #[test]
    fn chunks_split_at_global_labels() {
        let chunks = prelude();
        assert_eq!(shape(&chunks["a"]), ["a:", "call b", ".La:"]);
        assert_eq!(shape(&chunks["table"]), ["table:", ".word"]);
        assert_eq!(chunks.len(), 4);
    }

    #[test]
    fn a_chunk_named_only_by_another_chunk_is_linked() {
        let program = vec![label("main"), call(&["a", "table"])];
        let linked = link(program, prelude, named, vec!["END".into()]);
        assert_eq!(
            shape(&linked),
            [
                "main:",
                "call a table",
                ".text",
                "call END",
                ".text",
                "a:",
                "call b",
                ".La:",
                ".data",
                "table:",
                ".word",
                ".text",
                "b:",
                "call ",
            ]
        );
    }

    #[test]
    fn a_program_that_names_no_prelude_symbol_links_nothing() {
        let program = vec![label("main"), call(&["main"])];
        let unused = || -> HashMap<String, Vec<Line>> { panic!("the prelude was read") };
        let linked = link(program.clone(), unused, named, vec!["END".into()]);
        assert_eq!(linked, program);
        let linked = link(vec![call(&["x"])], prelude, named, vec!["END".into()]);
        assert_eq!(shape(&linked), ["call x"]);
    }
}

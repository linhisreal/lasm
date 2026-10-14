use std::collections::{HashMap, HashSet};

use lasm_ir::{Diagnostic, source_text};

use crate::{Arg, Expr, Item, ItemKind};

/// Prelude lines are numbered from here, so they never look like a line of the user's file.
pub const PRELUDE_LINE: u32 = 1 << 24;

/// The functions an ISA's programs can use without defining them.
pub struct Prelude {
    lines: Vec<&'static str>,
    /// Each global label's text up to the next one, and the number of lines before it.
    chunks: HashMap<&'static str, (u32, &'static str)>,
}

impl Prelude {
    pub fn new(text: &'static str) -> Self {
        let mut lines = Vec::new();
        let mut chunks = HashMap::new();
        let mut open: Option<(&str, u32, usize)> = None;
        let mut at = 0;
        for (n, whole) in text.split_inclusive('\n').enumerate() {
            let line = whole.strip_suffix('\n').unwrap_or(whole);
            lines.push(line);
            if line.starts_with(|c: char| c.is_ascii_alphabetic() || c == '_')
                && let Some(name) = line.strip_suffix(':')
            {
                if let Some((name, before, start)) = open {
                    chunks.insert(name, (before, &text[start..at]));
                }
                open = Some((name, n as u32, at));
            }
            at += whole.len();
        }
        if let Some((name, before, start)) = open {
            chunks.insert(name, (before, &text[start..]));
        }
        Prelude { lines, chunks }
    }

    /// Looks up functions by the global label each starts with, and parses only those. The first of
    /// `name` plus a suffix that the prelude has stands in for `name`.
    pub fn finder<I>(
        &self,
        suffixes: Vec<&'static str>,
        parse: impl Fn(&str) -> Vec<Item<I>>,
    ) -> impl FnMut(&str) -> Option<Vec<Item<I>>> {
        move |name| {
            let other = (suffixes.iter())
                .find_map(|suffix| self.chunks.get(format!("{name}{suffix}").as_str()));
            let &(before, chunk) = other.or_else(|| self.chunks.get(name))?;
            let mut items = parse(chunk);
            for item in &mut items {
                if item.line > 0 {
                    item.line += PRELUDE_LINE + before;
                }
            }
            items[0].kind = ItemKind::Label(name.into());
            Some(items)
        }
    }
}

fn directive<I>(name: &str, args: Vec<Arg>) -> Item<I> {
    Item {
        line: 0,
        col: 0,
        kind: ItemKind::Directive {
            name: name.into(),
            args,
        },
        operand_cols: Vec::new(),
    }
}

/// Chunks for programs that may set how numbers round or read exceptions; others get plain ones.
pub const ROUNDS: &str = ".rounds";

/// Whether a function sets how the processor rounds, or has to do with exceptions.
pub fn uses_fenv(name: &str) -> bool {
    let rest = name.strip_prefix("fe").unwrap_or("");
    [
        "setround",
        "getenv",
        "setenv",
        "holdexcept",
        "updateenv",
        "setmode",
    ]
    .contains(&rest)
        || rest.contains("except")
}

/// Appends the prelude chunks the program names but doesn't define, and those they name.
pub fn link<I>(
    mut items: Vec<Item<I>>,
    mut find: impl FnMut(&str) -> Option<Vec<Item<I>>>,
    names: impl Fn(&Item<I>) -> Vec<&String>,
    end_of_text: I,
) -> Vec<Item<I>> {
    let mut missing: HashSet<String> = HashSet::new();
    let mut end_of_text = Some(end_of_text);
    let mut data = Vec::new();
    loop {
        let defined: HashSet<&str> = items
            .iter()
            .chain(&data)
            .filter_map(|item| match &item.kind {
                ItemKind::Label(name) => Some(name.as_str()),
                _ => None,
            })
            .collect();
        let mut wanted: Vec<String> = items
            .iter()
            .chain(&data)
            .flat_map(&names)
            .filter(|sym| !defined.contains(sym.as_str()) && !missing.contains(*sym))
            .cloned()
            .collect();
        wanted.sort();
        wanted.dedup();
        let mut found = Vec::new();
        for name in wanted {
            match find(&name) {
                Some(chunk) => found.push(chunk),
                None => {
                    missing.insert(name);
                }
            }
        }
        if found.is_empty() {
            items.append(&mut data);
            return items;
        }
        if let Some(end) = end_of_text.take() {
            items.push(directive(".text", Vec::new()));
            items.push(Item {
                line: 0,
                col: 0,
                kind: ItemKind::Instr(end),
                operand_cols: Vec::new(),
            });
        }
        for chunk in found {
            if chunk.iter().any(|i| matches!(i.kind, ItemKind::Instr(_))) {
                items.push(directive(".text", Vec::new()));
                items.extend(chunk);
            } else {
                let sixteen = Expr {
                    offset: 16,
                    ..Expr::default()
                };
                data.push(directive(".data", Vec::new()));
                data.push(directive(".balign", vec![Arg::Expr(sixteen)]));
                data.extend(chunk);
            }
        }
    }
}

/// Gives an instruction only the prelude can name its real name: `.divu64` for `__lasm_divu64`.
pub fn unhide(mnemonic: &mut String) {
    if let Some(name) = mnemonic.strip_prefix("__lasm_") {
        *mnemonic = format!(".{name}");
    }
}

/// The text of a program's lines and of its prelude's.
pub struct Listing<'a> {
    program: Vec<&'a str>,
    prelude: &'a Prelude,
}

impl<'a> Listing<'a> {
    pub fn new(program: &'a str, prelude: &'a Prelude) -> Self {
        Listing {
            program: program.lines().collect(),
            prelude,
        }
    }

    /// The program's line number, 0 for one of the prelude's, and the line's text.
    pub fn line(&self, line: u32) -> (u32, String) {
        let text = |lines: &[&str], line: u32| {
            source_text(lines.get(line as usize - 1).copied().unwrap_or(""))
        };
        match line {
            0 => (0, "prelude: end of .text".to_string()),
            1..PRELUDE_LINE => (line, text(&self.program, line)),
            _ => {
                let text = text(&self.prelude.lines, line - PRELUDE_LINE);
                (0, format!("prelude: {text}"))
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
            names.iter().map(ToString::to_string).collect(),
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

    const PRELUDE: &str = "\
# text
a:
    call b
.La:
b:
    call
b.soft:
    call c
table:
    word
";

    fn parse(text: &str) -> Vec<Line> {
        (1..)
            .zip(text.lines())
            .map(|(n, text)| {
                let mut item = match text.split_whitespace().collect::<Vec<_>>()[..] {
                    ["word"] => word(),
                    ["call", ref names @ ..] => call(names),
                    _ => label(text.trim_end_matches(':')),
                };
                item.line = n;
                item
            })
            .collect()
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
    fn a_function_is_found_by_its_global_label() {
        let prelude = Prelude::new(PRELUDE);
        let mut find = prelude.finder(Vec::new(), parse);
        let a = find("a").unwrap();
        assert_eq!(shape(&a), ["a:", "call b", ".La:"]);
        assert_eq!(a[1].line, PRELUDE_LINE + 3);
        assert_eq!(shape(&find("table").unwrap()), ["table:", ".word"]);
        assert!(find(".La").is_none());
    }

    #[test]
    fn a_suffix_picks_the_other_version_where_there_is_one() {
        let prelude = Prelude::new(PRELUDE);
        let mut find = prelude.finder(vec![".soft"], parse);
        assert_eq!(shape(&find("b").unwrap()), ["b:", "call c"]);
        assert_eq!(shape(&find("a").unwrap()), ["a:", "call b", ".La:"]);
    }

    #[test]
    fn a_chunk_named_only_by_another_chunk_is_linked() {
        let program = vec![label("main"), call(&["a", "table"])];
        let linked = link(
            program,
            Prelude::new(PRELUDE).finder(Vec::new(), parse),
            named,
            vec!["END".into()],
        );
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
                ".text",
                "b:",
                "call ",
                ".data",
                ".balign",
                "table:",
                ".word",
            ]
        );
    }

    #[test]
    fn a_program_that_names_no_prelude_symbol_links_nothing() {
        let program = vec![label("main"), call(&["main"])];
        let unused = |_: &str| -> Option<Vec<Line>> { panic!("the prelude was read") };
        let linked = link(program.clone(), unused, named, vec!["END".into()]);
        assert_eq!(linked, program);
        let linked = link(
            vec![call(&["x"])],
            Prelude::new(PRELUDE).finder(Vec::new(), parse),
            named,
            vec!["END".into()],
        );
        assert_eq!(shape(&linked), ["call x"]);
    }
}

use std::collections::HashMap;

use lasm_ir::{Addr, Diagnostic};

use crate::data::Dialect;
use crate::{Arg, Expr, Item, ItemKind};

/// A name that `.set` gives a value, and the line that does.
pub type Alias<'a, I> = (&'a Item<I>, String, Expr);

/// Whether a directive gives a name a value.
pub fn is_alias(name: &str) -> bool {
    matches!(name, ".set" | ".equ" | ".equiv")
}

/// The name and the value of a `.set`, `.equ` or `.equiv`.
pub fn alias<I>(item: &Item<I>) -> Result<Option<Alias<'_, I>>, Diagnostic> {
    let ItemKind::Directive { name, args } = &item.kind else {
        return Ok(None);
    };
    if !is_alias(name) {
        return Ok(None);
    }
    let [
        Arg::Expr(Expr {
            sym: Some(alias),
            minus: None,
            offset: 0,
            shift: 0,
        }),
        Arg::Expr(value),
    ] = &args[..]
    else {
        return Err(item.error(format!("`{name}` takes a symbol and a value")));
    };
    Ok(Some((item, alias.clone(), value.clone())))
}

/// Adds names to `symbols` as their values become known, since one may be given in terms of another.
pub fn resolve_aliases<I>(
    mut aliases: Vec<Alias<I>>,
    symbols: &mut HashMap<String, Addr>,
    resolve: impl Fn(&HashMap<String, Addr>, &Expr) -> Result<i64, String>,
) -> Vec<Diagnostic> {
    let mut problems = Vec::new();
    while !aliases.is_empty() {
        let before = aliases.len();
        let mut failures = Vec::new();
        aliases.retain(|(item, alias, value)| match resolve(symbols, value) {
            Ok(_) if symbols.contains_key(alias) => {
                problems.push(item.error(format!("`{alias}` is defined twice")));
                false
            }
            Ok(value) => {
                symbols.insert(alias.clone(), value as Addr);
                false
            }
            Err(message) => {
                failures.push(item.error(message));
                true
            }
        });
        if aliases.len() == before {
            problems.append(&mut failures);
            break;
        }
    }
    problems
}

/// A label as the source has it, without the `#` part that tells numeric ones apart.
pub fn shown(name: &str) -> &str {
    name.split_once('#').map_or(name, |(name, _)| name)
}

/// Gives each line that names `.`, its own address, a label for it to name instead.
pub fn dots<I>(
    items: Vec<Item<I>>,
    names: impl Fn(&mut I) -> Vec<(usize, &mut String)>,
    dialect: &Dialect,
) -> Vec<Item<I>> {
    let mut out = Vec::with_capacity(items.len());
    for mut item in items {
        let label = format!(".#{}", out.len());
        let is_dot = |name: &String| name == ".";
        let mut found = false;
        match &mut item.kind {
            ItemKind::Instr(instr) => {
                for (_, name) in names(instr) {
                    if is_dot(name) {
                        name.clone_from(&label);
                        found = true;
                    }
                }
            }
            ItemKind::Directive { name, args } if !dialect.ignores(name) => {
                let width = dialect.width(name).unwrap_or(0) as i64;
                for (index, arg) in args.iter_mut().enumerate() {
                    let Arg::Expr(e) = arg else { continue };
                    let past = width * index as i64;
                    if e.sym.as_ref().is_some_and(is_dot) {
                        e.sym = Some(label.clone());
                        e.offset += past;
                        found = true;
                    }
                    if e.minus.as_ref().is_some_and(is_dot) {
                        e.minus = Some(label.clone());
                        e.offset -= past;
                        found = true;
                    }
                }
            }
            _ => {}
        }
        if found {
            out.push(Item {
                line: item.line,
                col: item.col,
                kind: ItemKind::Label(label),
                operand_cols: Vec::new(),
            });
        }
        out.push(item);
    }
    out
}

/// Gives numeric labels and their `Nb`/`Nf` references unique `#` names, which no symbol has.
pub fn resolve_local_labels<I>(
    mut items: Vec<Item<I>>,
    names: impl Fn(&mut I) -> Vec<(usize, &mut String)>,
) -> Result<Vec<Item<I>>, Diagnostic> {
    let is_numeric = |name: &str| !name.is_empty() && name.chars().all(|c| c.is_ascii_digit());
    let mut definitions: HashMap<String, Vec<usize>> = HashMap::new();
    for (index, item) in items.iter().enumerate() {
        if let ItemKind::Label(name) = &item.kind
            && is_numeric(name)
        {
            definitions.entry(name.clone()).or_default().push(index);
        }
    }
    if definitions.is_empty() {
        return Ok(items);
    }
    let unique = |name: &str, position: usize| format!("{name}#{position}");
    for (index, item) in items.iter_mut().enumerate() {
        let named: Vec<(usize, &mut String)> = match &mut item.kind {
            ItemKind::Label(name) if is_numeric(name) => {
                *name = unique(name, index);
                continue;
            }
            ItemKind::Label(_) => continue,
            ItemKind::Directive { args, .. } => args
                .iter_mut()
                .enumerate()
                .flat_map(|(position, arg)| match arg {
                    Arg::Expr(e) => e
                        .sym
                        .iter_mut()
                        .chain(e.minus.iter_mut())
                        .map(|n| (position, n))
                        .collect(),
                    _ => Vec::new(),
                })
                .collect(),
            ItemKind::Instr(instr) => names(instr),
        };
        for (position, name) in named {
            let (label, direction) = name.split_at(name.len().saturating_sub(1));
            if !is_numeric(label) || !matches!(direction, "b" | "f") {
                continue;
            }
            let found = definitions.get(label).and_then(|defs| match direction {
                "b" => defs.iter().rev().find(|&&d| d < index),
                _ => defs.iter().find(|&&d| d > index),
            });
            let Some(&definition) = found else {
                let side = if direction == "b" { "before" } else { "after" };
                let message = format!("no `{label}:` label {side} `{name}`");
                return Err(item.error_at(position, message));
            };
            *name = unique(label, definition);
        }
    }
    Ok(items)
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{Item, ItemKind};

    fn item(kind: ItemKind<Vec<String>>, col: u32) -> Item<Vec<String>> {
        Item {
            line: 1,
            col,
            kind,
            operand_cols: vec![col + 4, col + 8],
        }
    }

    fn label(name: &str) -> Item<Vec<String>> {
        item(ItemKind::Label(name.into()), 1)
    }

    fn jump(targets: &[&str]) -> Item<Vec<String>> {
        item(
            ItemKind::Instr(targets.iter().map(ToString::to_string).collect()),
            5,
        )
    }

    fn resolve(items: Vec<Item<Vec<String>>>) -> Result<Vec<Item<Vec<String>>>, Diagnostic> {
        resolve_local_labels(items, |names| names.iter_mut().enumerate().collect())
    }

    #[test]
    fn numeric_labels_resolve_backward_and_forward() {
        let items = resolve(vec![
            label("1"),
            jump(&["1b", "1f"]),
            label("1"),
            jump(&["1b", "main"]),
        ])
        .unwrap();
        assert_eq!(items[0].kind, ItemKind::Label("1#0".into()));
        assert_eq!(
            items[1].kind,
            ItemKind::Instr(vec!["1#0".into(), "1#2".into()])
        );
        assert_eq!(
            items[3].kind,
            ItemKind::Instr(vec!["1#2".into(), "main".into()])
        );
    }

    #[test]
    fn a_missing_local_label_is_reported_at_its_operand() {
        let err = resolve(vec![label("1"), jump(&["x", "1f"])]).unwrap_err();
        assert_eq!(err.col, 13);
        assert_eq!(err.message, "no `1:` label after `1f`");
    }

    #[test]
    fn aliases_resolve_in_any_order_and_a_label_keeps_its_name() {
        let line = label("");
        let alias = |name: &str, sym: &str| {
            let sym = Some(sym.to_string());
            (
                &line,
                name.to_string(),
                Expr {
                    sym,
                    ..Expr::default()
                },
            )
        };
        let mut symbols = HashMap::from([("main".to_string(), 16)]);
        let problems = resolve_aliases(
            vec![alias("b", "a"), alias("a", "main"), alias("main", "a")],
            &mut symbols,
            |symbols, e| e.value(symbols).map_err(str::to_string),
        );
        assert_eq!((symbols["a"], symbols["b"], symbols["main"]), (16, 16, 16));
        let messages: Vec<&str> = problems.iter().map(|d| d.message.as_str()).collect();
        assert_eq!(messages, ["`main` is defined twice"]);
    }
}

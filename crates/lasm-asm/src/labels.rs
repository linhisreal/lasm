use std::collections::HashMap;

use lasm_ir::{Addr, Diagnostic};

use crate::data::Dialect;
use crate::{Arg, Expr, Item, ItemKind};

/// A name that `.set` gives a value, and the line that does.
pub type Alias<'a, I> = (&'a Item<I>, String, Expr);

/// The name and the value of a `.set`, `.equ` or `.equiv`.
pub fn alias<I>(item: &Item<I>) -> Result<Option<Alias<'_, I>>, Diagnostic> {
    let ItemKind::Directive { name, args } = &item.kind else {
        return Ok(None);
    };
    if !matches!(name.as_str(), ".set" | ".equ" | ".equiv") {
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
        let message = format!("`{name}` takes a symbol and a value");
        return Err(Diagnostic::new(item.line, item.col, message));
    };
    Ok(Some((item, alias.clone(), value.clone())))
}

/// Adds names to `symbols` in the order their values become known.
pub fn resolve_aliases<I>(
    mut aliases: Vec<Alias<I>>,
    symbols: &mut HashMap<String, Addr>,
    resolve: impl Fn(&HashMap<String, Addr>, &Expr) -> Result<i64, String>,
) -> Result<(), Diagnostic> {
    while !aliases.is_empty() {
        let before = aliases.len();
        let mut failure = None;
        aliases.retain(|(item, alias, value)| match resolve(symbols, value) {
            Ok(v) => {
                symbols.insert(alias.clone(), v as Addr);
                false
            }
            Err(message) => {
                failure = Some(Diagnostic::new(item.line, item.col, message));
                true
            }
        });
        if aliases.len() == before {
            return Err(failure.expect("an alias failed"));
        }
    }
    Ok(())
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
                        *name = label.clone();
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
                let col = item.operand_cols.get(position).copied().unwrap_or(item.col);
                let side = if direction == "b" { "before" } else { "after" };
                return Err(Diagnostic::new(
                    item.line,
                    col,
                    format!("no `{label}:` label {side} `{name}`"),
                ));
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
            ItemKind::Instr(targets.iter().map(|t| t.to_string()).collect()),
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
}

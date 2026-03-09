use std::collections::HashMap;

use lasm_ir::Diagnostic;

use crate::{Arg, Item, ItemKind};

/// Renames numeric labels, which repeat, and their `Nb`/`Nf` references to unique names with a
/// `#`, which no real symbol has. `names` gives the symbols an instruction names, each with the
/// index of its operand.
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

use lasm_ir::Diagnostic;

use crate::{Item, ItemKind};

/// Adds "did you mean" to an undefined-symbol diagnostic, from the labels in `items`.
pub fn suggest_label<I>(mut d: Diagnostic, items: &[Item<I>]) -> Diagnostic {
    let Some(name) = d
        .message
        .strip_prefix("undefined symbol `")
        .and_then(|rest| rest.split('`').next())
    else {
        return d;
    };
    let mut labels: Vec<(&str, u32)> = items
        .iter()
        .filter_map(|item| match &item.kind {
            ItemKind::Label(label) if !label.contains('#') && item.line > 0 => {
                Some((label.as_str(), item.line))
            }
            _ => None,
        })
        .collect();
    labels.sort_unstable();
    if let Some(found) = nearest(name, labels.iter().map(|&(label, _)| label)) {
        let line = labels
            .iter()
            .find(|&&(label, _)| label == found)
            .map_or(0, |&(_, l)| l);
        d.help = Some(format!("did you mean `{found}` (line {line})?"));
    }
    d
}

/// The name closest to `name` by edit distance, if it is at most 2 edits and fewer than `name` has letters.
pub fn nearest<'a>(name: &str, names: impl Iterator<Item = &'a str>) -> Option<&'a str> {
    let limit = 2.min(name.chars().count().saturating_sub(1));
    names
        .map(|candidate| (distance(name, candidate), candidate))
        .filter(|&(d, _)| d <= limit)
        .min_by_key(|&(d, _)| d)
        .map(|(_, candidate)| candidate)
}

fn distance(a: &str, b: &str) -> usize {
    let b: Vec<char> = b.chars().collect();
    let mut row: Vec<usize> = (0..=b.len()).collect();
    for (i, ca) in a.chars().enumerate() {
        let mut diagonal = row[0];
        row[0] = i + 1;
        for (j, &cb) in b.iter().enumerate() {
            let above = row[j + 1];
            row[j + 1] = (diagonal + usize::from(ca != cb))
                .min(above + 1)
                .min(row[j] + 1);
            diagonal = above;
        }
    }
    row[b.len()]
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn nearest_picks_a_close_name() {
        assert_eq!(
            nearest("prnt", ["main", "print", "fib"].into_iter()),
            Some("print")
        );
    }

    #[test]
    fn nearest_skips_names_too_far_off() {
        assert_eq!(nearest("x", ["main"].into_iter()), None);
        assert_eq!(nearest("ab", ["xy"].into_iter()), None);
    }
}

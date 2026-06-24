use std::fmt::Write;

use lasm_ir::{Block, Program};

use super::{Dump, Names, ir};

// Past this many line pairs a block's diff isn't worth its cost to compute.
const MOST: usize = 4_000_000;

fn lines(program: &Program, b: &Block) -> Vec<String> {
    b.ops.iter().filter_map(|o| ir::op(program, o)).collect()
}

// The lines of `a` and `b` marked `-`, `+` or ` ` along their longest common subsequence.
fn diff(a: &[String], b: &[String]) -> Vec<(char, String)> {
    let (n, m) = (a.len(), b.len());
    let mut keep = vec![vec![0u32; m + 1]; n + 1];
    for i in (0..n).rev() {
        for j in (0..m).rev() {
            keep[i][j] = if a[i] == b[j] {
                keep[i + 1][j + 1] + 1
            } else {
                keep[i + 1][j].max(keep[i][j + 1])
            };
        }
    }
    let (mut i, mut j, mut out) = (0, 0, Vec::new());
    while i < n || j < m {
        if i < n && j < m && a[i] == b[j] {
            out.push((' ', a[i].clone()));
            (i, j) = (i + 1, j + 1);
        } else if i < n && (j == m || keep[i + 1][j] >= keep[i][j + 1]) {
            out.push(('-', a[i].clone()));
            i += 1;
        } else {
            out.push(('+', b[j].clone()));
            j += 1;
        }
    }
    out
}

fn delta(n: i64) -> String {
    match n {
        0 => String::new(),
        n if n < 0 => format!("−{}", -n),
        n => format!("+{n}"),
    }
}

/// The lowered program, then each pass that changed it, with its name.
fn steps<'a>(d: &Dump<'a>) -> Vec<(String, &'a Program)> {
    let mut steps: Vec<(String, &Program)> = vec![("lowered".to_string(), d.lowered)];
    let mut round = 0;
    for (name, program) in d.passes {
        if name == "coalesce" {
            round += 1;
        }
        if *program == **steps.last().map(|(_, p)| p).unwrap() {
            continue;
        }
        let name = if round > 1 && name != "duplicate" && name != "merge" {
            format!("{name}, round {round}")
        } else {
            name.clone()
        };
        steps.push((name, program));
    }
    steps
}

/// Each step's name, op count and block count as a JSON array.
pub(crate) fn json(d: &Dump) -> String {
    let rows: Vec<String> = (steps(d).iter())
        .map(|(name, p)| {
            format!(
                "{{\"pass\":{},\"ops\":{},\"blocks\":{}}}",
                crate::json::quote(name),
                lasm_codegen::op_count(p),
                p.blocks.len()
            )
        })
        .collect();
    format!("[{}]", rows.join(","))
}

/// Op and block counts after each pass that changed something, then what it changed per block.
pub(crate) fn passes(d: &Dump) -> String {
    let steps = steps(d);
    let width = steps
        .iter()
        .map(|(n, _)| n.chars().count())
        .max()
        .unwrap_or(0);
    let mut out = String::from("Passes\n");
    let mut before = None;
    for (name, program) in &steps {
        let ops = lasm_codegen::op_count(program) as i64;
        let change = before.map(|b| delta(ops - b)).unwrap_or_default();
        let row = format!(
            "  {name:width$}  {ops:>6} ops  {:>5} blocks  {change}",
            program.blocks.len()
        );
        let _ = writeln!(out, "{}", row.trim_end());
        before = Some(ops);
    }
    for pair in steps.windows(2) {
        let ((_, old), (name, new)) = (&pair[0], &pair[1]);
        let names = Names::new(new);
        for b in new.blocks.iter().filter(|b| d.shows(b.addr)) {
            let was = old.blocks.iter().find(|o| o.addr == b.addr);
            if was == Some(b) {
                continue;
            }
            let (a, z) = (
                was.map(|o| lines(old, o)).unwrap_or_default(),
                lines(new, b),
            );
            let owner = names.owner(b.addr).0;
            let _ = writeln!(
                out,
                "\n{} changed {owner} (block 0x{:08x})",
                d.paint(super::BOLD, name),
                b.addr
            );
            if a.len() * z.len() > MOST {
                let _ = writeln!(
                    out,
                    "  {} ops became {}, too many to compare",
                    a.len(),
                    z.len()
                );
                continue;
            }
            for (mark, line) in diff(&a, &z) {
                match mark {
                    ' ' => {}
                    '-' => {
                        let _ = writeln!(out, "  {}", d.paint(super::DIM, &format!("− {line}")));
                    }
                    _ => {
                        let _ = writeln!(out, "  + {line}");
                    }
                }
            }
        }
        for o in old.blocks.iter().filter(|o| d.shows(o.addr)) {
            if !new.blocks.iter().any(|b| b.addr == o.addr) {
                let _ = writeln!(
                    out,
                    "\n{} removed block 0x{:08x}, joined into the one before",
                    d.paint(super::BOLD, name),
                    o.addr
                );
            }
        }
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::dump::listing::tests::{FIB, dump};

    #[test]
    fn passes_fib() {
        let lowered = lasm_x86::compile(FIB).unwrap();
        let mut program = lowered.clone();
        let mut steps = Vec::new();
        lasm_ir::opt::run_observed(&mut program, &mut |name, p| {
            steps.push((name.to_string(), p.clone()))
        });
        let mut d = dump(&program);
        d.lowered = &lowered;
        d.passes = &steps;
        insta::assert_snapshot!(passes(&d));
    }

    #[test]
    fn no_opt_has_one_row() {
        let lowered = lasm_x86::compile(FIB).unwrap();
        let d = dump(&lowered);
        let text = passes(&d);
        assert_eq!(text.lines().count(), 2, "{text}");
        assert!(
            text.lines().nth(1).unwrap().starts_with("  lowered "),
            "{text}"
        );
    }

    #[test]
    fn diff_keeps_common_lines() {
        let s = |xs: &[&str]| xs.iter().map(|x| x.to_string()).collect::<Vec<_>>();
        let marks: String = diff(&s(&["a", "b", "c"]), &s(&["a", "x", "c"]))
            .iter()
            .map(|(m, _)| *m)
            .collect();
        assert_eq!(marks, " -+ ");
    }
}

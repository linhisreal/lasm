use std::fmt::Write;

use lasm_ir::{Addr, Block, Program};

use super::{Dump, Names, ir};

// Past this many line pairs a block's diff isn't worth its cost to compute.
const MOST: usize = 4_000_000;

fn lines(program: &Program, b: &Block) -> Vec<String> {
    b.ops.iter().filter_map(|o| ir::op(program, o)).collect()
}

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

enum What {
    Diff(Vec<(char, String)>),
    TooMany(usize, usize),
    Removed,
}

struct Change {
    step: usize,
    at: Addr,
    owner: String,
    what: What,
}

fn changes(d: &Dump, steps: &[(String, &Program)]) -> Vec<Change> {
    let mut out = Vec::new();
    for (step, pair) in steps.windows(2).enumerate() {
        let (old, new) = (pair[0].1, pair[1].1);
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
            let what = if a.len() * z.len() > MOST {
                What::TooMany(a.len(), z.len())
            } else {
                What::Diff(diff(&a, &z))
            };
            out.push(Change {
                step: step + 1,
                at: b.addr,
                owner: names.owner(b.addr).0.to_string(),
                what,
            });
        }
        for o in old.blocks.iter().filter(|o| d.shows(o.addr)) {
            if !new.blocks.iter().any(|b| b.addr == o.addr) {
                out.push(Change {
                    step: step + 1,
                    at: o.addr,
                    owner: String::new(),
                    what: What::Removed,
                });
            }
        }
    }
    out
}

/// Each step's name, op count, block count and changed blocks as a JSON array.
pub(crate) fn json(d: &Dump) -> String {
    use crate::json::quote;
    let steps = steps(d);
    let changes = changes(d, &steps);
    let rows: Vec<String> = (steps.iter().enumerate())
        .map(|(i, (name, p))| {
            let mine: Vec<String> = (changes.iter().filter(|c| c.step == i))
                .map(|c| {
                    let what = match &c.what {
                        What::Removed => "\"removed\":true".to_string(),
                        What::TooMany(a, z) => format!("\"before\":{a},\"after\":{z}"),
                        What::Diff(lines) => {
                            let lines: Vec<String> = (lines.iter())
                                .filter(|(mark, _)| *mark != ' ')
                                .map(|(mark, op)| {
                                    format!("{{\"mark\":\"{mark}\",\"op\":{}}}", quote(op))
                                })
                                .collect();
                            format!("\"diff\":[{}]", lines.join(","))
                        }
                    };
                    format!(
                        "{{\"block\":\"0x{:08x}\",\"label\":{},{what}}}",
                        c.at,
                        quote(&c.owner)
                    )
                })
                .collect();
            format!(
                "{{\"pass\":{},\"ops\":{},\"blocks\":{},\"changes\":[{}]}}",
                quote(name),
                lasm_codegen::op_count(p),
                p.blocks.len(),
                mine.join(",")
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
    let mut out = format!("{}\n", d.paint(super::BOLD, "Passes"));
    let mut before = None;
    for (name, program) in &steps {
        let ops = lasm_codegen::op_count(program) as i64;
        let change = before.map(|b| delta(ops - b)).unwrap_or_default();
        let change = match change.chars().next() {
            Some('+') => d.paint(super::GREEN, &change),
            Some(_) => d.paint(super::RED, &change),
            None => change,
        };
        let row = format!(
            "  {name:width$}  {ops:>6} {:3}  {:>5} {:6}  {change}",
            super::noun(ops as usize, "op"),
            program.blocks.len(),
            super::noun(program.blocks.len(), "block"),
        );
        let _ = writeln!(out, "{}", row.trim_end());
        before = Some(ops);
    }
    for c in changes(d, &steps) {
        let name = d.paint(super::BOLD, &steps[c.step].0);
        match c.what {
            What::Removed => {
                let _ = writeln!(
                    out,
                    "\n{name} removed block 0x{:08x}, joined into the one before",
                    c.at
                );
            }
            What::TooMany(a, z) => {
                let _ = writeln!(out, "\n{name} changed {} (block 0x{:08x})", c.owner, c.at);
                let _ = writeln!(out, "  {a} ops became {z}, too many to compare");
            }
            What::Diff(lines) => {
                let _ = writeln!(out, "\n{name} changed {} (block 0x{:08x})", c.owner, c.at);
                for (mark, line) in lines {
                    match mark {
                        ' ' => {}
                        '-' => {
                            let _ =
                                writeln!(out, "  {}", d.paint(super::RED, &format!("− {line}")));
                        }
                        _ => {
                            let _ =
                                writeln!(out, "  {}", d.paint(super::GREEN, &format!("+ {line}")));
                        }
                    }
                }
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
    fn json_carries_each_pass_changes() {
        let lowered = lasm_x86::compile(FIB).unwrap();
        let mut program = lowered.clone();
        let mut steps = Vec::new();
        lasm_ir::opt::run_observed(&mut program, &mut |name, p| {
            steps.push((name.to_string(), p.clone()))
        });
        let mut d = dump(&program);
        d.lowered = &lowered;
        d.passes = &steps;
        let out = json(&d);
        assert!(out.contains("\"changes\":[{\"block\":\"0x"), "{out}");
        assert!(out.contains("{\"mark\":\"+\",\"op\":"), "{out}");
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

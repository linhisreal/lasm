use std::fmt::Write;

use lasm_ir::{Addr, Block, Op, Program, Terminator};

use super::listing::{next, reasons};
use super::{Dump, Names, sources};

// Each place a block can go to: branch target first, then the fallthrough or jump, then early exits.
fn targets(b: &Block) -> Vec<Addr> {
    let mut out = match b.term {
        Terminator::Jump(t) | Terminator::Next(t) => vec![t],
        Terminator::Branch {
            target,
            fallthrough,
            ..
        } => vec![target, fallthrough],
        Terminator::JumpIndirect { .. } | Terminator::EndOfText => Vec::new(),
    };
    for op in &b.ops {
        if let Op::Exit { target, .. } = op
            && !out.contains(target)
        {
            out.push(*target);
        }
    }
    out
}

fn lines(program: &Program, b: &Block, dash: &str) -> String {
    let shown: Vec<u32> = (sources(&b.ops).iter())
        .map(|&i| program.sources[i as usize].line)
        .filter(|&l| l > 0)
        .collect();
    match (shown.iter().min(), shown.iter().max()) {
        (Some(a), Some(z)) if a == z => format!("line {a}"),
        (Some(a), Some(z)) => format!("lines {a}{dash}{z}"),
        _ if sources(&b.ops).is_empty() => "no source".to_string(),
        _ => "prelude".to_string(),
    }
}

fn owner(names: &Names, b: &Block) -> String {
    if sources(&b.ops).is_empty() {
        "startup".to_string()
    } else {
        names.owner(b.addr).0.to_string()
    }
}

/// Blocks by function with where each goes and why it was kept, then the loop regions.
pub(crate) fn cfg(d: &Dump) -> String {
    let program = d.program;
    let names = Names::new(program);
    let reasons = reasons(program, &names);
    let mut groups: Vec<(String, Vec<[String; 4]>)> = Vec::new();
    for b in &program.blocks {
        let shown: Vec<String> = targets(b)
            .iter()
            .map(|&t| names.target(t, b.addr))
            .collect();
        let to = if shown.is_empty() {
            next(program, &names, b.addr, &b.ops, &b.term)
        } else {
            shown.join(", ")
        };
        let row = [
            format!("0x{:08x}", b.addr),
            lines(program, b, "–"),
            format!("→ {to}"),
            format!("kept: {}", reasons[&b.addr]),
        ];
        let name = owner(&names, b);
        match groups.last_mut() {
            Some((last, rows)) if *last == name => rows.push(row),
            _ => groups.push((name, vec![row])),
        }
    }
    let width = |k: usize| {
        (groups.iter())
            .flat_map(|(_, rows)| rows.iter().map(move |r| r[k].chars().count()))
            .max()
            .unwrap_or(0)
    };
    let (w1, w2) = (width(1), width(2));
    let mut out = String::new();
    for (name, rows) in &groups {
        let _ = writeln!(out, "{}", d.paint(super::BOLD, name));
        for [at, span, to, why] in rows {
            let _ = writeln!(
                out,
                "  {at}  {span:w1$}  {to:w2$}  {}",
                d.paint(super::DIM, why)
            );
        }
        out.push('\n');
    }
    let regions = lasm_codegen::loop_regions(program);
    let mut loops = Vec::new();
    for (head, members) in &regions {
        let shown: Vec<String> = members.iter().map(|&m| names.target(m, *head)).collect();
        let (name, _) = names.owner(*head);
        loops.push(format!(
            "  {name}: {}, run as one function",
            shown.join(", ")
        ));
    }
    for b in &program.blocks {
        let inside = regions.iter().any(|(_, m)| m.contains(&b.addr));
        if !inside && targets(b).contains(&b.addr) {
            loops.push(format!(
                "  {}: jumps back to itself",
                names.target(b.addr, b.addr)
            ));
        }
    }
    if !loops.is_empty() {
        out.push_str("Loops\n");
        for line in loops {
            let _ = writeln!(out, "{line}");
        }
        out.push('\n');
    }
    out.trim_end().to_string() + "\n"
}

/// The control flow as Graphviz input, one node per block and edges in block order.
pub(crate) fn dot(d: &Dump) -> String {
    let program = d.program;
    let names = Names::new(program);
    let known: Vec<Addr> = program.blocks.iter().map(|b| b.addr).collect();
    let mut out = String::from("digraph lasm {\n");
    for b in &program.blocks {
        let label = format!("{}\\n{}", owner(&names, b), lines(program, b, "-"));
        let _ = writeln!(out, "  \"0x{:08x}\" [label=\"{label}\"];", b.addr);
    }
    for b in &program.blocks {
        let mnemonic = (sources(&b.ops).last())
            .map(|&i| {
                program.sources[i as usize]
                    .text
                    .trim_start_matches("prelude: ")
            })
            .and_then(|t| t.split_whitespace().next())
            .unwrap_or("");
        for (k, t) in targets(b).into_iter().enumerate() {
            if !known.contains(&t) {
                continue;
            }
            let label = match b.term {
                Terminator::Branch { .. } if k == 0 => format!(" [label=\"{mnemonic}\"]"),
                _ => String::new(),
            };
            let _ = writeln!(out, "  \"0x{:08x}\" -> \"0x{t:08x}\"{label};", b.addr);
        }
    }
    out.push_str("}\n");
    out
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::dump::listing::tests::{FIB, dump};

    const LOOP: &str = "main:\n    movl $5, %ecx\n1:\n    decl %ecx\n    jnz 1b\n    ret\n";

    #[test]
    fn cfg_with_loop() {
        let program = lasm_x86::compile(LOOP).unwrap();
        let one = cfg(&dump(&program));
        let program = lasm_x86::compile(FIB).unwrap();
        insta::assert_snapshot!(one + "\n" + &cfg(&dump(&program)));
    }

    #[test]
    fn cfg_dot_fib() {
        let program = lasm_x86::compile(FIB).unwrap();
        insta::assert_snapshot!(dot(&dump(&program)));
    }
}

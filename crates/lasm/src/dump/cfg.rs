use std::fmt::Write;

use lasm_ir::{Addr, Block, Op, Program, Terminator};

use super::listing::{ending, reasons};
use super::{Dump, Names, sources};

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

fn owner(program: &Program, names: &Names, b: &Block) -> String {
    if sources(&b.ops).is_empty() {
        "startup".to_string()
    } else if super::guard(program, &b.ops) {
        super::GUARD.to_string()
    } else {
        names.owner(b.addr).0.to_string()
    }
}

/// One cfg row: function, block, its lines, where it goes and why it was kept.
pub(crate) struct Row {
    pub(crate) owner: String,
    pub(crate) at: Addr,
    pub(crate) lines: String,
    pub(crate) to: Vec<String>,
    pub(crate) reason: String,
}

pub(crate) fn rows(d: &Dump) -> Vec<Row> {
    let program = d.program;
    let names = Names::new(program);
    let reasons = reasons(program, &names);
    (program.blocks.iter())
        .filter(|b| d.shows(b.addr))
        .map(|b| {
            let mut to: Vec<String> = targets(b)
                .iter()
                .map(|&t| names.target(t, b.addr))
                .collect();
            if matches!(
                b.term,
                Terminator::JumpIndirect { .. } | Terminator::EndOfText
            ) {
                to.push(ending(program, &names, b.addr, &b.ops, &b.term));
            }
            Row {
                owner: owner(program, &names, b),
                at: b.addr,
                lines: lines(program, b, "–"),
                to,
                reason: reasons[&b.addr].clone(),
            }
        })
        .collect()
}

/// The cfg rows as a JSON array.
pub(crate) fn json(d: &Dump) -> String {
    use crate::json::{quote, strings};
    let rows: Vec<String> = (rows(d).iter())
        .map(|r| {
            format!(
                "{{\"block\":\"0x{:08x}\",\"label\":{},\"lines\":{},\"to\":{},\"kept\":{}}}",
                r.at,
                quote(&r.owner),
                quote(&r.lines),
                strings(&r.to),
                quote(&r.reason)
            )
        })
        .collect();
    format!("[{}]", rows.join(","))
}

/// Blocks by function with where each goes and why it was kept, then the loop regions.
pub(crate) fn cfg(d: &Dump) -> String {
    let program = d.program;
    let names = Names::new(program);
    let mut groups: Vec<(String, Vec<[String; 4]>)> = Vec::new();
    for r in rows(d) {
        let row = [
            format!("0x{:08x}", r.at),
            r.lines,
            format!("→ {}", r.to.join(", ")),
            format!("kept: {}", r.reason),
        ];
        match groups.last_mut() {
            Some((last, rows)) if *last == r.owner => rows.push(row),
            _ => groups.push((r.owner, vec![row])),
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
                "  {}  {span:w1$}  {}  {}",
                d.paint(super::CYAN, at),
                d.paint(super::GREEN, &format!("{to:w2$}")),
                d.paint(super::DIM, why)
            );
        }
        out.push('\n');
    }
    let regions = lasm_codegen::loop_regions(program);
    let mut loops = Vec::new();
    for (head, members) in regions.iter().filter(|(head, _)| d.shows(*head)) {
        let shown: Vec<String> = members.iter().map(|&m| names.target(m, *head)).collect();
        let (name, _) = names.owner(*head);
        loops.push(format!(
            "  {name}: {}, run as one function",
            shown.join(", ")
        ));
    }
    for b in program.blocks.iter().filter(|b| d.shows(b.addr)) {
        let inside = regions.iter().any(|(_, m)| m.contains(&b.addr));
        if !inside && targets(b).contains(&b.addr) {
            loops.push(format!(
                "  {}: jumps back to itself",
                names.target(b.addr, 0)
            ));
        }
    }
    if !loops.is_empty() {
        out.push_str(&format!("{}\n", d.paint(super::BOLD, "Loops")));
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
    let known: Vec<Addr> = (program.blocks.iter())
        .map(|b| b.addr)
        .filter(|&at| d.shows(at))
        .collect();
    let mut out = String::from("digraph lasm {\n");
    for b in program.blocks.iter().filter(|b| d.shows(b.addr)) {
        let label = format!("{}\\n{}", owner(program, &names, b), lines(program, b, "-"));
        let _ = writeln!(out, "  \"0x{:08x}\" [label=\"{label}\"];", b.addr);
    }
    for b in program.blocks.iter().filter(|b| d.shows(b.addr)) {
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
    fn cfg_keeps_the_return_after_an_early_exit() {
        let src = "main:\n    beqz a0, z\n    li a0, 1\n    ret\nz:\n    li a0, 2\n    ret\n";
        let mut program = lasm_riscv::compile(src).unwrap();
        lasm_ir::opt::run(&mut program);
        let d = crate::dump::listing::tests::dump(&program);
        assert_eq!(rows(&d)[0].to, ["z", "returns"]);
    }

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

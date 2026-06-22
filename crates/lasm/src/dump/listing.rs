use std::collections::{HashMap, HashSet};
use std::fmt::Write;

use lasm_ir::{Addr, Block, Op, Program, Terminator};

use super::{Dump, Names, prelude, sources};

const TEXT: usize = 32;

/// Why each block starts where it does, in the words the listing uses after "starts here because".
pub(crate) fn reasons(program: &Program, names: &Names) -> HashMap<Addr, String> {
    let mut callers: HashMap<Addr, Vec<String>> = HashMap::new();
    let mut returns = HashSet::new();
    let mut jumps = HashSet::new();
    for b in &program.blocks {
        let last = sources(&b.ops)
            .last()
            .map(|&i| &program.sources[i as usize]);
        if let (Some(s), Terminator::Jump(t)) = (last, &b.term)
            && s.call
        {
            let caller = names.owner(b.addr).0.to_string();
            let list = callers.entry(*t).or_default();
            if !list.contains(&caller) {
                list.push(caller);
            }
            returns.insert(s.addr + 4);
        }
        match b.term {
            Terminator::Jump(t) | Terminator::Branch { target: t, .. } => {
                jumps.insert(t);
            }
            _ => {}
        }
        for op in &b.ops {
            if let Op::Exit { target, .. } = op {
                jumps.insert(*target);
            }
        }
    }
    let taken: HashSet<Addr> = program.taken.iter().copied().collect();
    let mut out = HashMap::new();
    for b in &program.blocks {
        let at = b.addr;
        let reason = if at == program.entry {
            "the program starts here".to_string()
        } else if let Some(list) = callers.get(&at) {
            match list.as_slice() {
                [one] => format!("{one} calls it"),
                [a, b] => format!("{a} and {b} call it"),
                many => format!("{} functions call it", many.len()),
            }
        } else if taken.contains(&at) {
            "a jump table points here".to_string()
        } else if returns.contains(&at) {
            "a call returns here".to_string()
        } else if jumps.contains(&at) {
            "it's a jump target".to_string()
        } else {
            "a branch falls through here".to_string()
        };
        out.insert(at, reason);
    }
    out
}

/// Where a block goes when it ends, as the listing's `next:` line says it.
pub(crate) fn next(
    program: &Program,
    names: &Names,
    at: Addr,
    ops: &[Op],
    term: &Terminator,
) -> String {
    let name = |t: Addr| names.target(t, at);
    match *term {
        Terminator::Jump(t) | Terminator::Next(t) => name(t),
        Terminator::Branch {
            target,
            fallthrough,
            ..
        } => format!("{} or {}", name(target), name(fallthrough)),
        Terminator::JumpIndirect { base, link, .. } => {
            let last = sources(ops)
                .last()
                .map(|&i| program.sources[i as usize].text.as_str());
            let word =
                last.and_then(|t| t.trim_start_matches("prelude: ").split_whitespace().next());
            if link.is_none() && word.is_some_and(|w| w.starts_with("ret")) {
                "returns".to_string()
            } else {
                let reg = &program.slots[base.0 as usize].name;
                format!("wherever {reg} points")
            }
        }
        Terminator::EndOfText => "end of code".to_string(),
    }
}

fn cut(text: &str, width: usize) -> String {
    if text.chars().count() <= width {
        return text.to_string();
    }
    let mut short: String = text.chars().take(width - 1).collect();
    short.push('…');
    short
}

// Drops a function's first and last line and turns its indent past the body's into two spaces a level.
fn body(lines: &[(Option<u32>, String)]) -> Vec<(Option<u32>, String)> {
    let inner = &lines[1.min(lines.len())..lines.len().saturating_sub(1)];
    let depth = |l: &str| l.len() - l.trim_start_matches('\t').len();
    let base = inner.iter().map(|(_, l)| depth(l)).min().unwrap_or(0);
    inner
        .iter()
        .map(|(tag, l)| {
            (
                *tag,
                format!(
                    "{}{}",
                    "  ".repeat(depth(l) - base),
                    l.trim_start_matches('\t')
                ),
            )
        })
        .collect()
}

pub(crate) fn listing(d: &Dump) -> String {
    let options = lasm_codegen::Options {
        comments: false,
        ops_before: None,
        debug: false,
    };
    let functions: Vec<(Addr, lasm_codegen::Lines)> =
        lasm_codegen::emit_blocks(d.program, &options)
            .into_iter()
            .map(|(at, lines)| (at, body(&lines)))
            .collect();
    columns(d, &|b| {
        if let Some((_, lines)) = functions.iter().find(|(at, _)| *at == b.addr) {
            return lines.clone();
        }
        let shown = sources(&b.ops);
        let mine = |(t, _): &(Option<u32>, String)| t.is_some_and(|t| shown.contains(&t));
        (functions.iter())
            .find(|(_, lines)| lines.iter().any(mine))
            .map(|(_, lines)| lines.iter().filter(|l| mine(l)).cloned().collect())
            .unwrap_or_default()
    })
}

/// Blocks in the listing layout: heading, each source line with `code`'s lines for it on the
/// right (untagged ones first), and where the block goes next; lasm's own blocks come last.
pub(crate) fn columns(d: &Dump, code: &dyn Fn(&Block) -> lasm_codegen::Lines) -> String {
    let program = d.program;
    let names = Names::new(program);
    let reasons = reasons(program, &names);
    let text = |i: u32| {
        let s = &program.sources[i as usize];
        s.text
            .strip_prefix("prelude: ")
            .unwrap_or(&s.text)
            .to_string()
    };
    let width = (program.sources.iter())
        .map(|s| s.text.trim_start_matches("prelude: ").chars().count())
        .max()
        .unwrap_or(0)
        .min(TEXT);
    let blank = " ".repeat(width);
    let mut user = String::new();
    let mut built_in = String::new();
    for b in &program.blocks {
        let shown = sources(&b.ops);
        let lines = code(b);
        let out = if prelude(program, &b.ops) {
            &mut built_in
        } else {
            &mut user
        };
        let (owner, _) = names.owner(b.addr);
        let (k, n) = names.place(b.addr);
        let (owner, place) = if shown.is_empty() {
            ("startup", "lasm's own code".to_string())
        } else {
            (owner, format!("block {k} of {n}"))
        };
        let why = format!("{place} · starts here because {}", reasons[&b.addr]);
        let _ = writeln!(
            out,
            "{}  {}",
            d.paint(super::BOLD, owner),
            d.paint(super::DIM, &why)
        );
        for (_, line) in lines.iter().filter(|(t, _)| t.is_none()) {
            let _ = writeln!(out, "        │ {blank} │ {line}");
        }
        for &i in &shown {
            let line = program.sources[i as usize].line;
            let number = if line == 0 {
                String::new()
            } else {
                line.to_string()
            };
            let right: Vec<&str> = (lines.iter())
                .filter(|(t, _)| *t == Some(i))
                .map(|(_, l)| l.as_str())
                .collect();
            let source = format!("{:width$}", cut(&text(i), width));
            let first = right.first().copied().unwrap_or("");
            let _ = writeln!(out, "{number:>7} │ {source} │ {first}");
            for more in right.iter().skip(1) {
                let _ = writeln!(out, "        │ {blank} │ {more}");
            }
        }
        let next = next(program, &names, b.addr, &b.ops, &b.term);
        let _ = writeln!(
            out,
            "        {}",
            d.paint(super::DIM, &format!("next: {next}"))
        );
        out.push('\n');
    }
    let mut out = user;
    if !built_in.is_empty() {
        out.push_str("built-in prelude\n\n");
        out.push_str(&built_in);
    }
    out.trim_end().to_string() + "\n"
}

#[cfg(test)]
pub(crate) mod tests {
    use super::*;

    pub(crate) const FIB: &str = "main:\n    movq $10, %rdi\n    call fib\n    ret\nfib:\n    cmpq $2, %rdi\n    jl 1f\n    pushq %rbx\n    movq %rdi, %rbx\n    leaq -1(%rdi), %rdi\n    call fib\n    popq %rbx\n    ret\n1:\n    movq %rdi, %rax\n    ret\n";

    pub(crate) fn dump(program: &Program) -> Dump<'_> {
        Dump {
            file: "fib.s",
            lines: 16,
            optimized: false,
            program,
            lowered: program,
            passes: &[],
            color: false,
        }
    }

    #[test]
    fn listing_fib() {
        let program = lasm_x86::compile(FIB).unwrap();
        insta::assert_snapshot!(listing(&dump(&program)));
    }
}

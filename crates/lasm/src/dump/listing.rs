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
            let after = sources(&b.ops).last().map(|&i| i as usize + 1);
            let next = after.and_then(|i| program.sources.get(i));
            returns.insert(next.map_or(s.addr + 4, |n| n.addr));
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
    let mut out: Vec<String> = Vec::new();
    for op in ops {
        if let Op::Exit { target, .. } = op {
            let shown = names.target(*target, at);
            if !out.contains(&shown) {
                out.push(shown);
            }
        }
    }
    out.push(ending(program, names, at, ops, term));
    out.join(" or ")
}

/// Where a block goes once it runs to its end, ignoring early exits.
pub(crate) fn ending(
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
    columns(d, &luau(d))
}

/// One block as the listing shows it.
pub(crate) struct Shown {
    pub(crate) at: Addr,
    pub(crate) owner: String,
    pub(crate) place: String,
    pub(crate) reason: String,
    /// Code that belongs to no source line, shown first.
    pub(crate) preamble: Vec<String>,
    /// Each source line: its number (0 for the prelude), text and code.
    pub(crate) rows: Vec<(u32, String, Vec<String>)>,
    /// Code after the last source line that belongs to none, such as a loop's close.
    pub(crate) closing: Vec<String>,
    pub(crate) next: String,
    pub(crate) built_in: bool,
}

/// The blocks `--only` keeps, each with `code`'s lines for its source lines.
pub(crate) fn shown(d: &Dump, code: &dyn Fn(&Block) -> lasm_codegen::Lines) -> Vec<Shown> {
    let program = d.program;
    let names = Names::new(program);
    let reasons = reasons(program, &names);
    let mut out = Vec::new();
    for b in program.blocks.iter().filter(|b| d.shows(b.addr)) {
        let shown = sources(&b.ops);
        let lines = code(b);
        let (owner, _) = names.owner(b.addr);
        let (k, n) = names.place(b.addr);
        let (owner, place) = if shown.is_empty() {
            ("startup", "lasm's own code".to_string())
        } else if super::guard(program, &b.ops) {
            (super::GUARD, "lasm's own code".to_string())
        } else {
            (owner, format!("block {k} of {n}"))
        };
        let rows = (shown.iter())
            .map(|&i| {
                let s = &program.sources[i as usize];
                let text = s
                    .text
                    .strip_prefix("prelude: ")
                    .unwrap_or(&s.text)
                    .to_string();
                let code = (lines.iter())
                    .filter(|(t, _)| *t == Some(i))
                    .map(|(_, l)| l.clone())
                    .collect();
                (s.line, text, code)
            })
            .collect();
        out.push(Shown {
            at: b.addr,
            owner: owner.to_string(),
            place,
            reason: reasons[&b.addr].clone(),
            preamble: (lines.iter())
                .take_while(|(t, _)| t.is_none())
                .map(|(_, l)| l.clone())
                .collect(),
            closing: (lines.iter())
                .skip(
                    lines
                        .iter()
                        .rposition(|(t, _)| t.is_some())
                        .map_or(lines.len(), |i| i + 1),
                )
                .map(|(_, l)| l.clone())
                .collect(),
            rows,
            next: next(program, &names, b.addr, &b.ops, &b.term),
            built_in: prelude(program, &b.ops),
        });
    }
    out
}

/// Blocks in the listing layout: heading, each source line with `code`'s lines for it on the
/// right (untagged ones first), and where the block goes next; lasm's own blocks come last.
pub(crate) fn columns(d: &Dump, code: &dyn Fn(&Block) -> lasm_codegen::Lines) -> String {
    let blocks = shown(d, code);
    let width = (d.program.sources.iter())
        .map(|s| s.text.trim_start_matches("prelude: ").chars().count())
        .max()
        .unwrap_or(0)
        .min(TEXT);
    let blank = " ".repeat(width);
    let mut user = String::new();
    let mut built_in = String::new();
    let gutter = d.paint(super::DIM, "        │");
    for b in &blocks {
        let out = if b.built_in { &mut built_in } else { &mut user };
        let why = format!("{} · starts here because {}", b.place, b.reason);
        let _ = writeln!(
            out,
            "{}  {}",
            d.paint(super::BOLD, &b.owner),
            d.paint(super::DIM, &why)
        );
        for line in &b.preamble {
            let _ = writeln!(out, "{gutter} {blank} │ {line}");
        }
        for (line, text, code) in &b.rows {
            let number = if *line == 0 {
                String::new()
            } else {
                line.to_string()
            };
            let source = format!("{:width$}", cut(text, width));
            let first = code.first().map_or("", String::as_str);
            let number = d.paint(super::DIM, &format!("{number:>7} │"));
            let row = format!("{number} {source} │ {first}");
            let _ = writeln!(out, "{}", row.trim_end());
            for more in code.iter().skip(1) {
                let _ = writeln!(out, "{gutter} {blank} │ {more}");
            }
        }
        for line in &b.closing {
            let _ = writeln!(out, "{gutter} {blank} │ {line}");
        }
        let _ = writeln!(
            out,
            "        {}",
            d.paint(super::DIM, &format!("next: {}", b.next))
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

/// The listing as a JSON array, the code of each line under `key`.
pub(crate) fn columns_json(
    d: &Dump,
    code: &dyn Fn(&Block) -> lasm_codegen::Lines,
    key: &str,
) -> String {
    use crate::json::{quote, strings};
    let blocks: Vec<String> = (shown(d, code).iter())
        .map(|b| {
            let rows: Vec<String> = (b.rows.iter())
                .map(|(line, text, code)| {
                    format!(
                        "{{\"line\":{line},\"text\":{},\"{key}\":{}}}",
                        quote(text),
                        strings(code)
                    )
                })
                .collect();
            format!(
                "{{\"block\":\"0x{:08x}\",\"label\":{},\"reason\":{},\"preamble\":{},\"lines\":[{}],\"closing\":{},\"next\":{}}}",
                b.at,
                quote(&b.owner),
                quote(&b.reason),
                strings(&b.preamble),
                rows.join(","),
                strings(&b.closing),
                quote(&b.next)
            )
        })
        .collect();
    format!("[{}]", blocks.join(","))
}

/// The Luau of each block, by source line.
pub(crate) fn luau(d: &Dump) -> impl Fn(&Block) -> lasm_codegen::Lines {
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
    move |b: &Block| {
        let shown = sources(&b.ops);
        let mine = |(t, _): &(Option<u32>, String)| t.is_some_and(|t| shown.contains(&t));
        let Some((at, lines)) =
            (functions.iter()).find(|(at, lines)| *at == b.addr || lines.iter().any(mine))
        else {
            return Vec::new();
        };
        let end = lines
            .iter()
            .rposition(|(t, _)| t.is_some())
            .map_or(0, |i| i + 1);
        let last = lines[..end].last().is_some_and(mine);
        let mut out: Vec<_> = if *at == b.addr {
            lines[..end].to_vec()
        } else {
            lines[..end].iter().filter(|l| mine(l)).cloned().collect()
        };
        if last || end == 0 {
            out.extend_from_slice(&lines[end..]);
        }
        out
    }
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
            only: None,
            color: false,
        }
    }

    #[test]
    fn next_names_early_exits() {
        let src = "main:\n    beqz a0, z\n    li a0, 1\n    ret\nz:\n    li a0, 2\n    ret\n";
        let mut program = lasm_riscv::compile(src).unwrap();
        lasm_ir::opt::run(&mut program);
        let text = listing(&dump(&program));
        assert!(text.contains("next: z or returns"), "{text}");
    }

    #[test]
    fn the_end_of_text_guard_is_not_part_of_a_function() {
        let src = "main:\n    jne 1f\n    ret\n1:\n    call __stack_chk_fail\n";
        let mut program = lasm_x86::compile(src).unwrap();
        lasm_ir::opt::run(&mut program);
        let d = dump(&program);
        let blocks = shown(&d, &|_| Vec::new());
        let owners: Vec<(&str, &str)> = (blocks.iter())
            .map(|b| (b.owner.as_str(), b.place.as_str()))
            .collect();
        assert_eq!(
            owners[..3],
            [
                ("main", "block 1 of 2"),
                ("main", "block 2 of 2"),
                ("end of .text", "lasm's own code")
            ]
        );
    }

    #[test]
    fn a_loop_region_closing_lines_belong_to_no_source_line() {
        let src = "main:\n    li t0, 3\nloop:\n    andi t1, t0, 1\n    beqz t1, even\n    j next\neven:\n    addi a0, a0, 1\nnext:\n    addi t0, t0, -1\n    bnez t0, loop\n    ret\n";
        let mut program = lasm_riscv::compile(src).unwrap();
        lasm_ir::opt::run(&mut program);
        let d = dump(&program);
        let blocks = shown(&d, &luau(&d));
        let last = blocks.iter().find(|b| b.owner == "next").unwrap();
        let (_, _, code) = last.rows.last().unwrap();
        assert!(!code.iter().any(|l| l.contains("return pc")), "{code:?}");
        assert!(
            last.closing.iter().any(|l| l.contains("return pc, 64")),
            "{:?}",
            last.closing
        );
    }

    fn plain(text: &str) -> String {
        let mut out = String::new();
        let mut rest = text;
        while let Some(i) = rest.find('\x1b') {
            out.push_str(&rest[..i]);
            rest = &rest[i + rest[i..].find('m').unwrap() + 1..];
        }
        out + rest
    }

    #[test]
    fn color_only_adds_escapes() {
        let mut program = lasm_x86::compile(FIB).unwrap();
        lasm_ir::opt::run(&mut program);
        let d = dump(&program);
        let lit = Dump {
            color: true,
            ..dump(&program)
        };
        for (name, lit_text, text) in [
            ("listing", listing(&lit), listing(&d)),
            (
                "cfg",
                super::super::cfg::cfg(&lit),
                super::super::cfg::cfg(&d),
            ),
            (
                "data",
                super::super::data::data(&lit),
                super::super::data::data(&d),
            ),
        ] {
            assert_eq!(plain(&lit_text), text, "{name}");
        }
        let text = listing(&lit);
        assert!(text.contains("\x1b[2m      9 │\x1b[0m"), "{text}");
        let text = super::super::cfg::cfg(&lit);
        assert!(text.contains("\x1b[36m0x80000000\x1b[0m"), "{text}");
        assert!(text.contains("\x1b[32m→ fib"), "{text}");
    }

    #[test]
    fn listing_fib() {
        let program = lasm_x86::compile(FIB).unwrap();
        insta::assert_snapshot!(listing(&dump(&program)));
    }
}

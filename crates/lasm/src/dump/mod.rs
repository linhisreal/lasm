use std::collections::{HashMap, HashSet};

use clap::ValueEnum;
use lasm_ir::{Addr, Arch, Op, Program};

mod cfg;
mod data;
mod ir;
mod listing;
mod passes;

pub(crate) const DIM: &str = "\x1b[2m";
pub(crate) const BOLD: &str = "\x1b[1m";
pub(crate) const RED: &str = "\x1b[31m";
pub(crate) const GREEN: &str = "\x1b[32m";
pub(crate) const CYAN: &str = "\x1b[36m";
const RESET: &str = "\x1b[0m";

#[derive(Clone, Copy, PartialEq, Eq, ValueEnum)]
pub(crate) enum View {
    Listing,
    ListingIr,
    Ir,
    Cfg,
    CfgDot,
    Passes,
    Data,
}

/// What every view reads: the program as shown and how it was built.
pub(crate) struct Dump<'a> {
    pub(crate) file: &'a str,
    pub(crate) lines: usize,
    pub(crate) optimized: bool,
    pub(crate) program: &'a Program,
    /// The program as the frontend lowered it, before any pass.
    pub(crate) lowered: &'a Program,
    /// Each optimizer pass's name and the program after it, in order.
    pub(crate) passes: &'a [(String, Program)],
    /// With `--only`, the blocks to show.
    pub(crate) only: Option<HashSet<Addr>>,
    pub(crate) color: bool,
}

impl Dump<'_> {
    pub(crate) fn shows(&self, at: Addr) -> bool {
        self.only.as_ref().is_none_or(|only| only.contains(&at))
    }

    pub(crate) fn paint(&self, code: &str, text: &str) -> String {
        if self.color {
            format!("{code}{text}{RESET}")
        } else {
            text.to_string()
        }
    }
}

pub(crate) fn arch_name(arch: Arch) -> &'static str {
    match arch {
        Arch::Riscv32 => "riscv32",
        Arch::X86_64 => "x86-64",
        Arch::Aarch64 => "aarch64",
        Arch::Arm => "armv7",
    }
}

pub(crate) fn noun(n: usize, word: &str) -> String {
    if n == 1 {
        word.to_string()
    } else {
        format!("{word}s")
    }
}

pub(crate) fn headline(d: &Dump) -> String {
    let p = d.program;
    let build = if d.optimized { "-O2" } else { "--no-opt" };
    let (blocks, ops) = (p.blocks.len(), lasm_codegen::op_count(p));
    let stats = format!(
        " {} · {build} · {} {} → {blocks} {} → {ops} Luau {}",
        arch_name(p.arch),
        d.lines,
        noun(d.lines, "line"),
        noun(blocks, "block"),
        noun(ops, "op"),
    );
    format!(
        "{} {}\n",
        d.paint(BOLD, &format!("{} compiled", d.file)),
        d.paint(DIM, &stats)
    )
}

/// The views in the order given, after one headline, separated by a blank line.
pub(crate) fn render(d: &Dump, views: &[View]) -> String {
    // Graphviz reads `//` lines as comments, so a dot-only dump stays valid input.
    let mut out = if views == [View::CfgDot] {
        format!("// {}", headline(d))
    } else {
        headline(d)
    };
    for view in views {
        let text = match view {
            View::Listing => listing::listing(d),
            View::Ir | View::ListingIr => ir::ir(d),
            View::Cfg => cfg::cfg(d),
            View::CfgDot => cfg::dot(d),
            View::Passes => passes::passes(d),
            View::Data => data::data(d),
        };
        if !text.trim().is_empty() {
            out.push('\n');
            out.push_str(&text);
        }
    }
    out
}

/// The views as one JSON object, under keys named like the text sections.
pub(crate) fn render_json(d: &Dump, views: &[View]) -> String {
    let mut parts = Vec::new();
    for view in views {
        let (key, value) = match view {
            View::Listing => (
                "listing",
                listing::columns_json(d, &listing::luau(d), "luau"),
            ),
            View::Ir | View::ListingIr => (
                "ir",
                listing::columns_json(d, &|b| ir::ops(d.program, b), "ir"),
            ),
            View::Cfg => ("cfg", cfg::json(d)),
            View::CfgDot => ("cfg-dot", crate::json::quote(&cfg::dot(d))),
            View::Passes => ("passes", passes::json(d)),
            View::Data => ("data", data::json(d)),
        };
        let part = format!("\"{key}\":{value}");
        if !parts.contains(&part) {
            parts.push(part);
        }
    }
    format!(
        "{{\"file\":{},\"arch\":\"{}\",\"views\":{{{}}}}}\n",
        crate::json::quote(d.file),
        arch_name(d.program.arch),
        parts.join(",")
    )
}

fn local(name: &str) -> bool {
    name.starts_with(".L") || name.chars().all(|c| c.is_ascii_digit())
}

/// Names blocks the way a reader of the source would: by function and place in it.
pub(crate) struct Names {
    starts: Vec<(Addr, String)>,
    exact: HashMap<Addr, String>,
    index: HashMap<Addr, (usize, usize)>,
    guards: HashSet<Addr>,
}

impl Names {
    pub(crate) fn new(program: &Program) -> Self {
        let mut starts: Vec<(Addr, String)> = (program.labels.iter())
            .filter(|(_, name)| !local(name))
            .cloned()
            .collect();
        starts.sort_by_key(|(at, _)| *at);
        starts.dedup_by_key(|(at, _)| *at);
        let mut exact: HashMap<Addr, String> = HashMap::new();
        for (at, name) in &program.labels {
            match exact.get(at) {
                Some(have) if !local(have) || local(name) => {}
                _ => {
                    exact.insert(*at, name.clone());
                }
            }
        }
        let mut names = Names {
            starts,
            exact,
            index: HashMap::new(),
            guards: (program.blocks.iter())
                .filter(|b| guard(program, &b.ops))
                .map(|b| b.addr)
                .collect(),
        };
        let mut count: HashMap<Addr, usize> = HashMap::new();
        let blocks: Vec<&lasm_ir::Block> = (program.blocks.iter())
            .filter(|b| !names.guards.contains(&b.addr))
            .collect();
        let owners: Vec<Addr> = blocks.iter().map(|b| names.owner(b.addr).1).collect();
        for (b, owner) in blocks.iter().zip(&owners) {
            let k = count.entry(*owner).or_default();
            *k += 1;
            names.index.insert(b.addr, (*k, 0));
        }
        for (b, owner) in blocks.iter().zip(&owners) {
            names.index.get_mut(&b.addr).unwrap().1 = count[owner];
        }
        names
    }

    /// The function a text address belongs to, and where it starts.
    pub(crate) fn owner(&self, at: Addr) -> (&str, Addr) {
        match self.starts.iter().rev().find(|(start, _)| *start <= at) {
            Some((start, name)) => (name, *start),
            None => ("code", lasm_ir::TEXT_BASE),
        }
    }

    /// The block's number in its function and the function's block count.
    pub(crate) fn place(&self, at: Addr) -> (usize, usize) {
        self.index.get(&at).copied().unwrap_or((0, 0))
    }

    /// A jump target as seen from the block at `from`.
    pub(crate) fn target(&self, at: Addr, from: Addr) -> String {
        let (owner, start) = self.owner(at);
        if let Some(name) = self.exact.get(&at) {
            if name.chars().all(|c| c.is_ascii_digit()) {
                return format!("{owner}.{name}");
            }
            return name.clone();
        }
        if self.guards.contains(&at) {
            return GUARD.to_string();
        }
        let (k, _) = self.place(at);
        if k == 0 {
            return format!("0x{at:08x}");
        }
        if self.owner(from).1 == start {
            format!("block {k}")
        } else {
            format!("{owner} block {k}")
        }
    }
}

/// The source indices of a block, in order.
pub(crate) fn sources(ops: &[Op]) -> Vec<u32> {
    ops.iter()
        .filter_map(|o| match o {
            Op::Source(i) => Some(*i),
            _ => None,
        })
        .collect()
}

pub(crate) const GUARD: &str = "end of .text";

/// Whether a block is only the guard that stops execution running past the end of the code.
pub(crate) fn guard(program: &Program, ops: &[Op]) -> bool {
    let shown = sources(ops);
    !shown.is_empty()
        && (shown.iter()).all(|&i| program.sources[i as usize].text == "prelude: end of .text")
}

/// Whether a block is lasm's code (the prelude, or startup code with no source) rather than the user's.
pub(crate) fn prelude(program: &Program, ops: &[Op]) -> bool {
    (sources(ops).iter()).all(|&i| program.sources[i as usize].line == 0)
}

/// The blocks from `label` up to the next label (a function runs past its local labels), and every block of a loop one of them is in.
pub(crate) fn select(program: &Program, label: &str) -> Result<HashSet<Addr>, String> {
    let Some(&(start, _)) = program.labels.iter().find(|(_, n)| n == label) else {
        if program.data_labels.iter().any(|(_, n)| n == label) {
            return Err(format!(
                "error: `{label}` is a data label, and --only picks code; `--show data` lists it"
            ));
        }
        let names = program.labels.iter().map(|(_, n)| n.as_str());
        let near = lasm_asm::near::nearest(label, names)
            .map(|n| format!("; did you mean `{n}`?"))
            .unwrap_or_default();
        return Err(format!("error: no label `{label}` in the program{near}"));
    };
    let end = (program.labels.iter())
        .filter(|(_, n)| local(label) || !local(n))
        .map(|(at, _)| *at)
        .filter(|&at| at > start)
        .min()
        .unwrap_or(Addr::MAX);
    let mut chosen: HashSet<Addr> = (program.blocks.iter())
        .map(|b| b.addr)
        .filter(|at| (start..end).contains(at))
        .collect();
    for (_, members) in lasm_codegen::loop_regions(program) {
        if members.iter().any(|m| chosen.contains(m)) {
            chosen.extend(members);
        }
    }
    Ok(chosen)
}

#[cfg(test)]
mod tests {
    use super::*;

    const REGION: &str = "main:\n    movl $5, %ecx\ntop:\n    decl %ecx\n    jz done\nmid:\n    incl %eax\n    jmp top\ndone:\n    ret\n";

    #[test]
    fn empty_views_are_left_out() {
        let program = lasm_riscv::compile("").unwrap();
        let d = crate::dump::listing::tests::dump(&program);
        let out = render(&d, &[View::Listing, View::Ir, View::Cfg]);
        assert_eq!(out, headline(&d));
    }

    #[test]
    fn one_of_a_thing_is_singular() {
        let program = lasm_riscv::compile("main:\n    ret\n").unwrap();
        let d = crate::dump::listing::tests::dump(&program);
        let line = headline(&d);
        assert!(line.contains("→ 1 block →"), "{line}");
        assert!(!passes::passes(&d).contains("1 blocks"));
    }

    #[test]
    fn json_gives_each_view_once_with_its_preamble() {
        let src = "main:\n    li t0, 3\nloop:\n    andi t1, t0, 1\n    beqz t1, even\n    j next\neven:\n    addi a0, a0, 1\nnext:\n    addi t0, t0, -1\n    bnez t0, loop\n    ret\n";
        let mut program = lasm_riscv::compile(src).unwrap();
        lasm_ir::opt::run(&mut program);
        let d = crate::dump::listing::tests::dump(&program);
        let out = render_json(&d, &[View::ListingIr, View::Ir, View::Listing]);
        assert_eq!(out.matches("\"ir\":[{\"block\"").count(), 1, "{out}");
        assert!(
            out.contains("\"preamble\":[\"local pc = start\",\"for turn"),
            "{out}"
        );
    }

    #[test]
    fn only_takes_a_label_up_to_the_next_one() {
        let program = lasm_x86::compile(REGION).unwrap();
        let done = select(&program, "done").unwrap();
        assert_eq!(done.len(), 1);
    }

    #[test]
    fn only_takes_the_whole_loop_a_label_is_in() {
        let program = lasm_x86::compile(REGION).unwrap();
        let mid = select(&program, "mid").unwrap();
        let top = program.labels.iter().find(|(_, n)| n == "top").unwrap().0;
        assert!(mid.contains(&top), "{mid:?}");
    }

    #[test]
    fn only_an_unknown_label_suggests_the_closest() {
        let program = lasm_x86::compile(REGION).unwrap();
        let err = select(&program, "mud").unwrap_err();
        assert_eq!(
            err,
            "error: no label `mud` in the program; did you mean `mid`?"
        );
    }

    #[test]
    fn only_a_function_runs_past_its_local_labels() {
        let program = lasm_x86::compile(crate::dump::listing::tests::FIB).unwrap();
        let one = program.labels.iter().find(|(_, n)| n == "1").unwrap().0;
        assert!(select(&program, "fib").unwrap().contains(&one));
    }

    #[test]
    fn a_shared_address_is_named_by_its_function() {
        let program =
            lasm_x86::compile("main:\n    call f\n    ret\n.LFE:\nf:\n    ret\n").unwrap();
        let f = program.labels.iter().find(|(_, n)| n == "f").unwrap().0;
        assert_eq!(Names::new(&program).target(f, lasm_ir::TEXT_BASE), "f");
    }

    #[test]
    fn only_a_data_label_says_so() {
        let program = lasm_x86::compile(".data\nmsg: .long 1\n.text\nmain:\n    ret\n").unwrap();
        assert_eq!(
            select(&program, "msg").unwrap_err(),
            "error: `msg` is a data label, and --only picks code; `--show data` lists it"
        );
    }

    #[test]
    fn only_can_pick_prelude_code() {
        let program = lasm_x86::compile("main:\n    call memcpy\n    ret\n").unwrap();
        assert!(!select(&program, "memcpy").unwrap().is_empty());
    }
}

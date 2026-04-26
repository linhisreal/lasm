use std::collections::HashMap;

use clap::ValueEnum;
use lasm_ir::{Addr, Arch, Op, Program};

mod cfg;
mod ir;
mod listing;
mod passes;

pub(crate) const DIM: &str = "\x1b[2m";
pub(crate) const BOLD: &str = "\x1b[1m";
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
    pub(crate) color: bool,
}

impl Dump<'_> {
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
    }
}

pub(crate) fn headline(d: &Dump) -> String {
    let p = d.program;
    let build = if d.optimized { "-O2" } else { "--no-opt" };
    let stats = format!(
        " {} · {build} · {} lines → {} blocks → {} Luau ops",
        arch_name(p.arch),
        d.lines,
        p.blocks.len(),
        lasm_codegen::op_count(p)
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
        out.push('\n');
        out.push_str(&match view {
            View::Listing => listing::listing(d),
            View::Ir | View::ListingIr => ir::ir(d),
            View::Cfg => cfg::cfg(d),
            View::CfgDot => cfg::dot(d),
            View::Passes => passes::passes(d),
            _ => String::new(),
        });
    }
    out
}

fn local(name: &str) -> bool {
    name.starts_with(".L") || name.chars().all(|c| c.is_ascii_digit())
}

/// Names blocks the way a reader of the source would: by function and place in it.
pub(crate) struct Names {
    starts: Vec<(Addr, String)>,
    exact: HashMap<Addr, String>,
    index: HashMap<Addr, (usize, usize)>,
}

impl Names {
    pub(crate) fn new(program: &Program) -> Self {
        let mut starts: Vec<(Addr, String)> = (program.labels.iter())
            .filter(|(_, name)| !local(name))
            .cloned()
            .collect();
        starts.sort_by_key(|(at, _)| *at);
        starts.dedup_by_key(|(at, _)| *at);
        let exact = program.labels.iter().rev().cloned().collect();
        let mut names = Names {
            starts,
            exact,
            index: HashMap::new(),
        };
        let mut count: HashMap<Addr, usize> = HashMap::new();
        let owners: Vec<Addr> = (program.blocks.iter())
            .map(|b| names.owner(b.addr).1)
            .collect();
        for (b, owner) in program.blocks.iter().zip(&owners) {
            let k = count.entry(*owner).or_default();
            *k += 1;
            names.index.insert(b.addr, (*k, 0));
        }
        for (b, owner) in program.blocks.iter().zip(&owners) {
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

/// Whether a block is lasm's code (the prelude, or startup code with no source) rather than the user's.
pub(crate) fn prelude(program: &Program, ops: &[Op]) -> bool {
    (sources(ops).iter()).all(|&i| program.sources[i as usize].line == 0)
}

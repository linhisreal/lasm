use std::fmt::Write;

use lasm_ir::{Addr, Op, Program};

mod block;
mod branch;
mod debug;
mod emitter;
mod float;
mod int;
mod loops;
mod memory;
mod module;
mod names;

use crate::emitter::Emitter;
use crate::loops::{Loops, regions};
pub use crate::module::emit;

/// What `emit` writes besides the code.
pub struct Options {
    /// Comment the module with its stats, block labels and source instructions.
    pub comments: bool,
    /// The op count before cleanup, shown in the header next to the count after.
    pub ops_before: Option<usize>,
    /// Keep registers in `r`, track the running instruction and name registers, for crash dumps.
    pub debug: bool,
}

/// Counts IR ops, leaving out source markers.
pub fn op_count(program: &Program) -> usize {
    program
        .blocks
        .iter()
        .flat_map(|b| &b.ops)
        .filter(|o| !matches!(o, Op::Source(_)))
        .count()
}

/// Each loop region `emit` runs as one function: its head's address and its members', in order.
pub fn loop_regions(program: &Program) -> Vec<(Addr, Vec<Addr>)> {
    (regions(program).iter())
        .map(|members| {
            let addrs: Vec<Addr> = members.iter().map(|&m| program.blocks[m].addr).collect();
            (addrs[0], addrs)
        })
        .collect()
}

/// Lines of Luau, each with the `Program::sources` index whose ops it comes from.
pub type Lines = Vec<(Option<u32>, String)>;

/// Each function `emit` writes for the program, under its block's (or loop head's) address, as
/// lines tagged with the `Program::sources` index whose ops they come from.
pub fn emit_blocks(program: &Program, options: &Options) -> Vec<(Addr, Lines)> {
    let mut emitter = Emitter::new(program, options.debug);
    emitter.marks = true;
    let regions = module::regions_of(program, options);
    let loops = Loops::new(program, &mut emitter, &regions);
    let mut code: Vec<(Addr, String)> = Vec::new();
    for (i, b) in program.blocks.iter().enumerate() {
        if !loops.of.contains_key(&i) {
            code.push((b.addr, emitter.block(b, &program.sources)));
        } else if let Some(function) = loops.functions.iter().find(|(head, _)| *head == b.addr) {
            code.push(function.clone());
        }
    }
    code.into_iter()
        .map(|(at, text)| {
            let mut tag = None;
            let mut lines = Vec::new();
            for line in text.lines() {
                match line.trim_start().strip_prefix(emitter::MARK) {
                    Some(n) => tag = n.parse().ok(),
                    None => lines.push((tag, line.to_string())),
                }
            }
            (at, lines)
        })
        .collect()
}

fn addr(a: u32) -> String {
    format!("0x{a:08X}")
}

fn escape(bytes: &[u8]) -> String {
    let mut out = String::with_capacity(bytes.len());
    for &b in bytes {
        match b {
            b'\\' => out.push_str("\\\\"),
            b'\n' => out.push_str("\\n"),
            b'\t' => out.push_str("\\t"),
            b'\r' => out.push_str("\\r"),
            0x20..=0x7E if b != b'"' => out.push(b as char),
            // Three digits so a following digit can't extend it; quotes too, or StyLua re-quotes.
            _ => {
                let _ = write!(out, "\\{b:03}");
            }
        }
    }
    out
}

#[cfg(test)]
mod tests;

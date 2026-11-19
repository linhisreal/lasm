mod coalesce;
mod constants;
mod forward;
mod live;
mod merge;
#[cfg(test)]
mod tests;

use crate::{Addr, Op, Program, Reg, Slot, SlotKind, Terminator, Value};
use coalesce::coalesce;
use constants::{Rom, constants};
use forward::forward;
use live::sweep;
pub use merge::{duplicate, landings, merge, skip};
use std::collections::HashSet;

/// Folds constants, forwards copies and drops writes nothing reads, until nothing changes.
pub fn run(program: &mut Program) {
    run_observed(program, &mut |_, _| {});
}

/// `run`, calling `observe` with each pass's name and the program after it, in order.
pub fn run_observed(program: &mut Program, observe: &mut dyn FnMut(&str, &Program)) {
    if skip(program) {
        observe("skip", program);
    }
    duplicate(program);
    observe("duplicate", program);
    merge(program);
    observe("merge", program);
    loop {
        let mut changed = false;
        let entry = constants(program);
        for block in &mut program.blocks {
            changed |= coalesce(block, &program.slots);
        }
        observe("coalesce", program);
        let rom = Rom {
            data: &program.data,
            // Code can be made writable while the program runs.
            range: match program.rewrites {
                Some(_) => 0..0,
                None => program.rodata.clone(),
            },
        };
        for block in &mut program.blocks {
            let held = entry.get(&block.addr).cloned().unwrap_or_default();
            changed |= forward(block, &rom, held);
        }
        observe("forward", program);
        changed |= sweep(program);
        observe("sweep", program);
        if !changed {
            break;
        }
    }
}

// Codegen declares a local per temp and per unread single result; Luau allows 200 a function.
const MAX_LOCALS: usize = 150;

fn locals(ops: &[Op], term: &Terminator, slots: &[Slot]) -> usize {
    let temp = |r: &Reg| slots[r.0 as usize].kind == SlotKind::Temp;
    let read: HashSet<Reg> = ops
        .iter()
        .flat_map(Op::reads)
        .chain(term.reads())
        .filter(temp)
        .collect();
    let mut declared = HashSet::new();
    let mut n = 0;
    for op in ops {
        let writes = op.writes();
        for w in writes.iter().filter(|w| temp(w)) {
            if !read.contains(w) {
                n += (writes.len() == 1) as usize;
            } else if declared.insert(*w) {
                n += 1;
            }
        }
    }
    n
}

fn values(op: &Op) -> Vec<Value> {
    match op {
        Op::Mov { src, .. } => vec![*src],
        Op::Bin { a, b, .. } | Op::Set { a, b, .. } | Op::Exit { a, b, .. } => vec![*a, *b],
        Op::Store { src, .. } => vec![*src],
        Op::LoadIf { when, .. } => vec![*when],
        Op::StoreIf { when, src, .. } => vec![*when, *src],
        Op::Select {
            a,
            b,
            then,
            otherwise,
            ..
        } => vec![*a, *b, *then, *otherwise],
        Op::Wide { args, .. }
        | Op::Float { args, .. }
        | Op::Simd { args, .. }
        | Op::Tag { args, .. }
        | Op::Guard { args, .. }
        | Op::Extended { args, .. }
        | Op::Vector { args, .. } => args.clone(),
        Op::Pointer { args, .. } => args.to_vec(),
        Op::Require { value, .. } => vec![*value],
        Op::Load { .. }
        | Op::Probe { .. }
        | Op::Syscall { .. }
        | Op::Interpret { .. }
        | Op::Trap(_)
        | Op::Clock { .. }
        | Op::Random { .. }
        | Op::Source(_) => Vec::new(),
    }
}

fn imms(values: &[Value]) -> impl Iterator<Item = Addr> + '_ {
    values.iter().filter_map(|v| match v {
        Value::Imm(i) => Some(*i),
        Value::Reg(_) => None,
    })
}

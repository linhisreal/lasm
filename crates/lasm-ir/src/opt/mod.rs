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
pub use merge::{duplicate, landings, merge};
use std::collections::HashSet;

/// Folds constants, forwards copies and drops writes nothing reads, until nothing changes.
pub fn run(program: &mut Program) {
    duplicate(program);
    merge(program);
    loop {
        let mut changed = false;
        let rom = Rom {
            data: &program.data,
            range: program.rodata.clone(),
        };
        let entry = constants(program);
        for block in &mut program.blocks {
            changed |= coalesce(block, &program.slots);
            let held = entry.get(&block.addr).cloned().unwrap_or_default();
            changed |= forward(block, &rom, held);
        }
        changed |= sweep(program);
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
        Op::Select {
            a,
            b,
            then,
            otherwise,
            ..
        } => vec![*a, *b, *then, *otherwise],
        Op::Wide { args, .. } | Op::Float { args, .. } | Op::Simd { args, .. } => args.clone(),
        Op::Load { .. } | Op::Syscall { .. } | Op::Trap(_) | Op::Clock { .. } | Op::Source(_) => {
            Vec::new()
        }
    }
}

fn imms(values: &[Value]) -> impl Iterator<Item = Addr> + '_ {
    values.iter().filter_map(|v| match v {
        Value::Imm(i) => Some(*i),
        Value::Reg(_) => None,
    })
}

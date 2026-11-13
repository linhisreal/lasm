use crate::{Block, Op, Reg, Slot, SlotKind, Value};

pub(crate) fn coalesce(block: &mut Block, slots: &[Slot]) -> bool {
    let mut dead = vec![false; block.ops.len()];
    for i in 0..block.ops.len() {
        if let Op::Mov {
            dst,
            src: Value::Reg(t),
        } = block.ops[i]
            && dst != t
            && slots[t.0 as usize].kind == SlotKind::Temp
            && let Some(j) = definition(block, &dead, i, t, dst)
        {
            rename(&mut block.ops[j], t, dst);
            dead[i] = true;
        }
    }
    if !dead.contains(&true) {
        return false;
    }
    let mut dead = dead.into_iter();
    block.ops.retain(|_| !dead.next().unwrap_or(false));
    true
}

fn definition(block: &Block, dead: &[bool], i: usize, t: Reg, a: Reg) -> Option<usize> {
    let live = |range: std::ops::Range<usize>| range.filter(|&k| !dead[k]).map(|k| &block.ops[k]);
    let j = (0..i)
        .rev()
        .find(|&j| !dead[j] && block.ops[j].writes().contains(&t))?;
    let def = &block.ops[j];
    if def.writes().contains(&a) || matches!(def, Op::Syscall { .. } | Op::Interpret { .. }) {
        return None;
    }
    // An exit between them would see `a` already written.
    if live(j + 1..i).any(|op| matches!(op, Op::Exit { .. })) {
        return None;
    }
    let touches = |op: &Op, r: Reg| op.reads().contains(&r) || op.writes().contains(&r);
    if live(j + 1..i).any(|op| touches(op, a) || op.reads().contains(&t)) {
        return None;
    }
    for op in &block.ops[i + 1..] {
        if op.reads().contains(&t) {
            return None;
        }
        if op.writes().contains(&t) {
            return Some(j);
        }
    }
    (!block.term.reads().contains(&t)).then_some(j)
}

fn rename(op: &mut Op, from: Reg, to: Reg) {
    match op {
        Op::Mov { dst, .. }
        | Op::Bin { dst, .. }
        | Op::Load { dst, .. }
        | Op::LoadIf { dst, .. }
        | Op::Probe { dst, .. }
        | Op::Set { dst, .. }
        | Op::Select { dst, .. } => *dst = to,
        Op::Wide { dst, .. }
        | Op::Float { dst, .. }
        | Op::Simd { dst, .. }
        | Op::Tag { dst, .. }
        | Op::Guard { dst, .. }
        | Op::Extended { dst, .. }
        | Op::Vector { dst, .. }
        | Op::Clock { dst }
        | Op::Random { dst } => {
            for d in dst.iter_mut().filter(|d| **d == from) {
                *d = to;
            }
        }
        Op::Store { .. }
        | Op::StoreIf { .. }
        | Op::Pointer { .. }
        | Op::Require { .. }
        | Op::Syscall { .. }
        | Op::Interpret { .. }
        | Op::Trap(_)
        | Op::Exit { .. }
        | Op::Source(_) => {}
    }
}

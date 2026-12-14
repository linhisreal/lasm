use super::live::may_trap;
use crate::{Block, Op, Reg, Slot, SlotKind, Value};

pub(crate) fn coalesce(block: &mut Block, slots: &[Slot], seen: &[Reg]) -> bool {
    let mut dead = vec![false; block.ops.len()];
    for i in 0..block.ops.len() {
        if let Op::Mov {
            dst,
            src: Value::Reg(t),
        } = block.ops[i]
            && dst != t
            && slots[t.0 as usize].kind == SlotKind::Temp
            && let Some(j) = definition(block, &dead, i, t, dst, seen.contains(&dst))
        {
            for slot in block.ops[j].writes_mut() {
                if *slot == t {
                    *slot = dst;
                }
            }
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

fn definition(block: &Block, dead: &[bool], i: usize, t: Reg, a: Reg, seen: bool) -> Option<usize> {
    let live = |range: std::ops::Range<usize>| range.filter(|&k| !dead[k]).map(|k| &block.ops[k]);
    let j = (0..i)
        .rev()
        .find(|&j| !dead[j] && block.ops[j].writes().contains(&t))?;
    let def = &block.ops[j];
    if def.writes().contains(&a) || matches!(def, Op::Syscall { .. } | Op::Interpret { .. }) {
        return None;
    }
    // An exit or a fault between them would see `a` already written.
    if live(j + 1..i).any(|op| matches!(op, Op::Exit { .. }) || seen && may_trap(op)) {
        return None;
    }
    let touches = |op: &Op, r: Reg| op.reads().any(|x| x == r) || op.writes().contains(&r);
    if live(j + 1..i).any(|op| touches(op, a) || op.reads().any(|x| x == t)) {
        return None;
    }
    for op in &block.ops[i + 1..] {
        if op.reads().any(|x| x == t) {
            return None;
        }
        if op.writes().contains(&t) {
            return Some(j);
        }
    }
    (!block.term.reads().any(|x| x == t)).then_some(j)
}

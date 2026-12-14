use std::collections::HashMap;

use super::places;
use crate::{Addr, Block, MAX_SLOTS, Op, Program, Reg, SlotKind, Terminator, WideOp};

#[derive(Clone, Copy, PartialEq, Eq, Default)]
struct Live([u64; MAX_SLOTS / 64]);

impl Live {
    fn has(&self, r: Reg) -> bool {
        self.0[r.0 as usize / 64] & 1 << (r.0 % 64) != 0
    }
    fn add(&mut self, r: Reg) {
        self.0[r.0 as usize / 64] |= 1 << (r.0 % 64);
    }
    fn remove(&mut self, r: Reg) {
        self.0[r.0 as usize / 64] &= !(1 << (r.0 % 64));
    }
    fn union(&mut self, other: Live) {
        for (a, b) in self.0.iter_mut().zip(other.0) {
            *a |= b;
        }
    }
    fn intersect(mut self, other: Live) -> Live {
        for (a, b) in self.0.iter_mut().zip(other.0) {
            *a &= b;
        }
        self
    }
}

impl FromIterator<Reg> for Live {
    fn from_iter<T: IntoIterator<Item = Reg>>(regs: T) -> Live {
        let mut live = Live::default();
        regs.into_iter().for_each(|r| live.add(r));
        live
    }
}

pub fn may_trap(op: &Op) -> bool {
    !removable(op)
        && !matches!(
            op,
            Op::Exit { .. } | Op::Source(_) | Op::Clock { .. } | Op::Random { .. }
        )
}

fn removable(op: &Op) -> bool {
    match op {
        Op::Mov { .. }
        | Op::Bin { .. }
        | Op::Set { .. }
        | Op::Select { .. }
        | Op::Simd { .. }
        | Op::Probe { .. } => true,
        Op::Wide { op, .. } => !matches!(op, WideOp::DivU | WideOp::DivS),
        Op::Float { op, bits, args, .. } => match args.get(op.operands(*bits)) {
            None => true,
            // Bits 8-13 unmask exceptions, which trap.
            Some(word) => matches!(word, crate::Value::Imm(w) if w & 0x3F00 == 0),
        },
        _ => false,
    }
}

type Unread = Vec<(usize, Vec<Reg>)>;

fn backward(
    block: &Block,
    out: Live,
    seen: Live,
    at: impl Fn(Addr) -> Live,
) -> (Live, Vec<bool>, Unread) {
    let mut live = out;
    if let Terminator::JumpIndirect {
        link: Some((link, _)),
        ..
    } = block.term
    {
        live.remove(link);
    }
    for r in block.term.reads() {
        live.add(r);
    }
    let mut dead = vec![false; block.ops.len()];
    let mut unread = Vec::new();
    for (i, op) in block.ops.iter().enumerate().rev() {
        if let Op::Exit { target, .. } = *op {
            live.union(at(target));
        }
        let writes = op.writes();
        if removable(op) && !writes.is_empty() && writes.iter().all(|w| !live.has(*w)) {
            dead[i] = true;
            continue;
        }
        if let Op::Syscall { .. } | Op::Interpret { .. } = op {
            let skip: Vec<Reg> = writes.iter().copied().filter(|w| !live.has(*w)).collect();
            if !skip.is_empty() {
                unread.push((i, skip));
            }
        }
        for &w in writes {
            live.remove(w);
        }
        for r in op.reads() {
            live.add(r);
        }
        if may_trap(op) {
            live.union(seen);
        }
    }
    (live, dead, unread)
}

fn outside(program: &Program) -> Live {
    if let Some(rewrites) = &program.rewrites {
        return rewrites.state.iter().copied().collect();
    }
    // It reads only what an op names, so a register nothing reads is dead.
    let read: Live = (program.blocks.iter())
        .flat_map(|b| b.ops.iter().flat_map(Op::reads).chain(b.term.reads()))
        .chain([program.exit])
        .collect();
    let registers: Live = (0..)
        .zip(&program.slots)
        .filter(|(_, slot)| slot.kind == SlotKind::Register)
        .map(|(n, _)| Reg(n))
        .collect();
    let mut all = registers.intersect(read);
    all.union(program.faults.iter().copied().collect());
    all
}

struct Flow {
    index: HashMap<Addr, usize>,
    registers: Live,
    // What a handler may look at after a fault.
    seen: Live,
    live_in: Vec<Live>,
    // Any block may be replaced, so what the next one reads doesn't matter.
    rewrites: bool,
}

impl Flow {
    fn at(&self, to: Addr) -> Live {
        match self.index.get(&to) {
            Some(&i) if !self.rewrites => self.live_in[i].intersect(self.registers),
            _ => self.registers,
        }
    }

    fn after(&self, block: &Block) -> Live {
        if let Terminator::JumpIndirect { .. } | Terminator::EndOfText = block.term {
            return self.registers;
        }
        let mut out = Live::default();
        for to in block.term.targets() {
            out.union(self.at(to));
        }
        out
    }

    fn backward(&self, block: &Block) -> (Live, Vec<bool>, Unread) {
        backward(block, self.after(block), self.seen, |to| self.at(to))
    }
}

pub(crate) fn sweep(program: &mut Program) -> bool {
    let mut flow = Flow {
        index: places(program),
        registers: outside(program),
        seen: program.faults.iter().copied().collect(),
        live_in: vec![Live::default(); program.blocks.len()],
        rewrites: program.rewrites.is_some(),
    };
    let mut before = vec![Vec::new(); program.blocks.len()];
    for (i, b) in program.blocks.iter().enumerate() {
        for to in b.term.targets().chain(b.exits()) {
            if let Some(&next) = flow.index.get(&to) {
                before[next].push(i);
            }
        }
    }
    let mut stale = vec![true; program.blocks.len()];
    while stale.contains(&true) {
        for i in (0..program.blocks.len()).rev() {
            if !std::mem::take(&mut stale[i]) {
                continue;
            }
            let (live, ..) = flow.backward(&program.blocks[i]);
            if live != flow.live_in[i] {
                flow.live_in[i] = live;
                before[i].iter().for_each(|&b| stale[b] = true);
            }
        }
    }
    let mut removed = false;
    for block in &mut program.blocks {
        let (_, dead, unread) = flow.backward(block);
        for (j, skip) in unread {
            if let Op::Syscall { writes, .. } | Op::Interpret { writes, .. } = &mut block.ops[j] {
                writes.retain(|w| !skip.contains(w));
                removed = true;
            }
        }
        if dead.contains(&true) {
            removed = true;
            let mut dead = dead.into_iter();
            block.ops.retain(|_| !dead.next().unwrap_or(false));
        }
    }
    removed
}

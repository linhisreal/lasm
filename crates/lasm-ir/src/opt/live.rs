use std::collections::HashMap;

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

fn backward(block: &Block, out: Live, at: &dyn Fn(Addr) -> Live) -> (Live, Vec<bool>, Unread) {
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
        for w in writes {
            live.remove(w);
        }
        for r in op.reads() {
            live.add(r);
        }
    }
    (live, dead, unread)
}

pub(crate) fn sweep(program: &mut Program) -> bool {
    // Code outside these blocks reads only what an op names, so a register nothing reads is dead.
    let mut read = Live::default();
    read.add(program.exit);
    for b in &program.blocks {
        for r in b.ops.iter().flat_map(Op::reads).chain(b.term.reads()) {
            read.add(r);
        }
    }
    let mut registers = Live::default();
    for (n, s) in program.slots.iter().enumerate() {
        if s.kind == SlotKind::Register {
            registers.add(Reg(n as u16));
        }
    }
    let registers = match &program.rewrites {
        None => registers.intersect(read),
        Some(rewrites) => {
            let mut state = Live::default();
            rewrites.state.iter().for_each(|&r| state.add(r));
            state
        }
    };
    let rewrites = program.rewrites.is_some();
    let index: HashMap<Addr, usize> = program
        .blocks
        .iter()
        .enumerate()
        .map(|(i, b)| (b.addr, i))
        .collect();
    let successors: Vec<Option<Vec<usize>>> = program
        .blocks
        .iter()
        .map(|b| {
            let targets = match b.term {
                Terminator::Jump(t) | Terminator::Next(t) => vec![t],
                Terminator::Branch {
                    target,
                    fallthrough,
                    ..
                } => vec![target, fallthrough],
                Terminator::JumpIndirect { .. } | Terminator::EndOfText => return None,
            };
            targets.iter().map(|t| index.get(t).copied()).collect()
        })
        .collect();
    let mut live_in = vec![Live::default(); program.blocks.len()];
    // Any block may be replaced, so what the next one reads doesn't matter.
    let live_out = |live_in: &[Live], i: usize| match &successors[i] {
        _ if rewrites => registers,
        None => registers,
        Some(next) => {
            let mut out = Live::default();
            for &s in next {
                out.union(live_in[s]);
            }
            out.intersect(registers)
        }
    };
    let at = |live_in: &[Live], t: Addr| {
        index
            .get(&t)
            .filter(|_| !rewrites)
            .map_or(registers, |&s| live_in[s].intersect(registers))
    };
    loop {
        let mut changed = false;
        for i in (0..program.blocks.len()).rev() {
            let (live, ..) = backward(&program.blocks[i], live_out(&live_in, i), &|t| {
                at(&live_in, t)
            });
            if live != live_in[i] {
                live_in[i] = live;
                changed = true;
            }
        }
        if !changed {
            break;
        }
    }
    let mut removed = false;
    for i in 0..program.blocks.len() {
        let (_, dead, unread) = backward(&program.blocks[i], live_out(&live_in, i), &|t| {
            at(&live_in, t)
        });
        for (j, skip) in unread {
            if let Op::Syscall { writes, .. } | Op::Interpret { writes, .. } =
                &mut program.blocks[i].ops[j]
            {
                writes.retain(|w| !skip.contains(w));
                removed = true;
            }
        }
        if dead.contains(&true) {
            removed = true;
            let mut flags = dead.into_iter();
            program.blocks[i]
                .ops
                .retain(|_| !flags.next().unwrap_or(false));
        }
    }
    removed
}

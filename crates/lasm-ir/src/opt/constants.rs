use std::collections::HashMap;

use super::merge::landings;
use crate::{Addr, Op, Program, Reg, SlotKind, Terminator, Value};

pub(crate) struct Rom<'a> {
    pub(crate) data: &'a [u8],
    pub(crate) range: std::ops::Range<Addr>,
}

// A landing can be entered from anywhere, so it starts with no known constants.
pub(crate) fn constants(program: &Program) -> HashMap<Addr, HashMap<Reg, Value>> {
    let mut entry: HashMap<Addr, HashMap<Reg, Value>> = HashMap::new();
    if !program.taken.is_empty() || program.rewrites.is_some() {
        return entry;
    }
    for addr in landings(program) {
        entry.insert(addr, HashMap::new());
    }
    let kept = |r: &Reg| {
        program
            .slots
            .get(r.0 as usize)
            .is_some_and(|s| s.kind == SlotKind::Register)
    };
    let index: HashMap<Addr, usize> = program
        .blocks
        .iter()
        .enumerate()
        .map(|(i, b)| (b.addr, i))
        .collect();
    let mut work: Vec<Addr> = entry.keys().copied().collect();
    while let Some(addr) = work.pop() {
        let Some(&i) = index.get(&addr) else {
            continue;
        };
        let b = &program.blocks[i];
        let mut state = entry[&addr].clone();
        let mut edges = Vec::new();
        for op in &b.ops {
            if let Op::Exit { target, .. } = *op {
                edges.push((target, state.clone()));
            }
            for w in op.writes() {
                state.remove(&w);
            }
            if let Op::Mov {
                dst,
                src: src @ Value::Imm(_),
            } = *op
                && kept(&dst)
            {
                state.insert(dst, src);
            }
        }
        match b.term {
            Terminator::Jump(t) | Terminator::Next(t) => edges.push((t, state)),
            Terminator::Branch {
                target,
                fallthrough,
                ..
            } => {
                edges.push((target, state.clone()));
                edges.push((fallthrough, state));
            }
            _ => {}
        }
        for (t, state) in edges {
            let next = match entry.get(&t) {
                None => state,
                Some(old) => old
                    .iter()
                    .filter(|&(r, v)| state.get(r) == Some(v))
                    .map(|(&r, &v)| (r, v))
                    .collect(),
            };
            if entry.get(&t) != Some(&next) {
                entry.insert(t, next);
                work.push(t);
            }
        }
    }
    entry
}

impl Rom<'_> {
    pub(crate) fn read(&self, addr: Addr, size: u8, signed: bool) -> Option<u32> {
        let end = u64::from(addr) + u64::from(size);
        if addr < self.range.start || end > u64::from(self.range.end) {
            return None;
        }
        let at = (addr - crate::DATA_BASE) as usize;
        let mut bytes = [0u8; 4];
        bytes[..size as usize].copy_from_slice(self.data.get(at..at + size as usize)?);
        let v = u32::from_le_bytes(bytes);
        Some(match (size, signed) {
            (1, true) => v as u8 as i8 as u32,
            (2, true) => v as u16 as i16 as u32,
            _ => v,
        })
    }
}

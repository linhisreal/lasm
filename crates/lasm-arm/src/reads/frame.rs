//! Which registers hold an address a fixed distance from `sp` as it was on entry.
//!
//! Most stores are to the stack, and in a long function the walk back to its start is long too.

use std::collections::{HashMap, HashSet};

use lasm_asm::ItemKind;

use super::{Place, Search, Step, copied, is_call, is_jump};
use crate::a64::lower::copy;
use crate::a64::parser::{Operand, SP};
use crate::common::Isa;

/// For each register, the function whose `sp` it counts from and how far it is past it.
type Frames = [Option<(usize, i64)>; SP as usize + 1];

impl Search<'_> {
    /// By store or copy, the function and offset. Also the functions that work out the address of
    /// arguments the caller left in memory.
    pub(super) fn framed(&self) -> (HashMap<usize, (usize, i64)>, HashSet<usize>) {
        let mut entries: HashMap<usize, Frames> = HashMap::new();
        loop {
            let mut found = HashMap::new();
            let mut variadic = HashSet::new();
            let mut changed = false;
            let mut now = Some(entry(0));
            for (at, line) in self.lines.iter().enumerate() {
                if let ItemKind::Label(name) = line.kind {
                    if self.functions.contains(name.as_str()) {
                        now = Some(entry(at));
                    } else if self.jumps.contains_key(name.as_str()) {
                        let passed = now.filter(|_| !self.cut(at, name));
                        changed |= passed.is_some_and(|now| meet(&mut entries, at, &now));
                        now = entries.get(&at).copied();
                    }
                }
                // Nothing is known to come here yet.
                let (Some(step), Some(frames)) = (&self.steps[at], &mut now) else {
                    continue;
                };
                let to = match (&step.transfer, copied(step)) {
                    (Some(t), _) if t.store => t.base,
                    (None, Some((to, _))) => to,
                    _ => u8::MAX,
                };
                if let Some(Some(frame)) = frames.get(to as usize) {
                    found.insert(at, *frame);
                }
                if !is_call(step.name)
                    && let Some(Operand::Sym(name, _)) = step.ops.last()
                    && self.jumps.contains_key(name.as_str())
                    && let Some(&target) = self.labels.get(name.as_str())
                {
                    changed |= meet(&mut entries, target, frames);
                }
                self.apply(step, frames);
                // A32 functions put arguments from registers just below those in memory.
                let saved = if self.isa == Isa::A64 { 0 } else { -16 };
                let past = (frames[..SP as usize].iter().enumerate())
                    .filter(|&(n, _)| self.isa == Isa::A64 || !matches!(n, 7 | 11))
                    .filter_map(|(_, frame)| *frame)
                    .filter(|&(_, offset)| offset >= saved);
                variadic.extend(past.map(|(at, _)| at));
            }
            if !changed {
                return (found, variadic);
            }
        }
    }

    fn apply(&self, step: &Step, frames: &mut Frames) {
        if is_call(step.name) {
            for n in 0..SP {
                if !self.kept(n) {
                    frames[n as usize] = None;
                }
            }
            return;
        }
        let read = *frames;
        let from = |n: u8, by: i64| {
            let frame = read.get(n as usize).copied().flatten();
            frame.map(|(at, past)| (at, past + by))
        };
        let mut set = |n: u8, value| {
            if let Some(frame) = frames.get_mut(n as usize) {
                *frame = value;
            }
        };
        // Under a condition, either value may be there.
        let always = |value: Option<_>| value.filter(|_| step.always);
        if let Some(t) = &step.transfer {
            if let Some(by) = t.change {
                set(t.base, always(by.and_then(|by| from(t.base, by))));
            }
            for piece in t.pieces.iter().filter(|_| !t.store) {
                if let Place::Reg(n) = piece.place {
                    set(n, None);
                }
            }
        }
        let value = match (step.name.trim_end_matches('s'), step.ops) {
            ("mov", [_, Operand::Reg(g)]) => from(g.n, 0),
            ("add", [_, Operand::Reg(g), Operand::Imm(n)]) => from(g.n, *n),
            ("sub", [_, Operand::Reg(g), Operand::Imm(n)]) => from(g.n, -*n),
            ("add", [Operand::Reg(g), Operand::Imm(n)]) => from(g.n, *n),
            ("sub", [Operand::Reg(g), Operand::Imm(n)]) => from(g.n, -*n),
            // These write nothing, or only what the pieces above say.
            ("cmp" | "cmn" | "tst" | "teq" | "ccmp" | "ccmn" | "bx" | "br", _) => return,
            _ if step.transfer.as_ref().is_some_and(|t| t.store) || is_jump(step.name) => return,
            _ => None,
        };
        // The second is written by a long multiply.
        let second = matches!(step.ops.get(1), Some(Operand::Reg(_))) && step.name.ends_with('l');
        for o in &step.ops[..step.ops.len().min(1 + usize::from(second))] {
            if let Operand::Reg(g) = o {
                set(g.n, always(value));
            }
        }
        if copy::parse(step.name).is_some() {
            for o in step.ops {
                if let Operand::Mem { base: g, .. } | Operand::Writeback(g) = o {
                    set(g.n, None);
                }
            }
        }
    }
}

fn entry(at: usize) -> Frames {
    let mut frames = [None; SP as usize + 1];
    frames[SP as usize] = Some((at, 0));
    frames
}

/// Joins `now` into what is known on entry to a label, and reports whether that changed it.
fn meet(entries: &mut HashMap<usize, Frames>, at: usize, now: &Frames) -> bool {
    let Some(entry) = entries.get_mut(&at) else {
        entries.insert(at, *now);
        return true;
    };
    let mut changed = false;
    for (old, new) in entry.iter_mut().zip(now) {
        if old.is_some() && old != new {
            *old = None;
            changed = true;
        }
    }
    changed
}

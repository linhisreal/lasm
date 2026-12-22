//! Which registers hold an address a fixed distance from `sp` as it was on entry.
//!
//! Most stores are to the stack, and in a long function the walk back to its start is long too.

use std::collections::HashMap;

use lasm_asm::ItemKind;

use super::{Place, Search, Step, is_call, is_copy, is_jump};
use crate::a64::parser::{Operand, SP};

/// For each register, the function whose `sp` it counts from and how far it is past it.
type Frames = [Option<(usize, i64)>; SP as usize + 1];

impl Search<'_> {
    pub(super) fn framed(&self) -> HashMap<usize, (usize, i64)> {
        let mut entries: HashMap<usize, Frames> = HashMap::new();
        loop {
            let mut found = HashMap::new();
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
                let to = match &step.transfer {
                    Some(t) if t.store => t.base,
                    None if is_copy(step) => 0,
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
            }
            if !changed {
                return found;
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

use std::collections::{HashMap, HashSet};

use super::{MAX_LOCALS, imms, locals, values};
use crate::{Addr, Block, Op, Program, Terminator};

/// Addresses reached other than by a direct jump or branch.
pub fn landings(program: &Program) -> HashSet<Addr> {
    let mut taken: HashSet<Addr> = program.taken.iter().copied().collect();
    taken.insert(program.entry);
    for b in &program.blocks {
        match b.term {
            Terminator::Branch { a, b, .. } => taken.extend(imms(&[a, b])),
            Terminator::JumpIndirect { link, .. } => taken.extend(link.map(|(_, ret)| ret)),
            _ => {}
        }
        for op in &b.ops {
            taken.extend(imms(&values(op)));
        }
    }
    taken
}

/// Sends jumps to an empty block, such as the padding before an aligned label, to what follows it.
pub fn skip(program: &mut Program) -> bool {
    let after: HashMap<Addr, Addr> = (program.blocks.iter())
        .filter_map(|b| match b.term {
            Terminator::Next(to) | Terminator::Jump(to) if b.ops.is_empty() && to > b.addr => {
                Some((b.addr, to))
            }
            _ => None,
        })
        .collect();
    if after.is_empty() {
        return false;
    }
    let skip = |at: &mut Addr| {
        while let Some(&to) = after.get(at) {
            *at = to;
        }
    };
    for b in &mut program.blocks {
        match &mut b.term {
            Terminator::Jump(to) | Terminator::Next(to) => skip(to),
            Terminator::Branch {
                target,
                fallthrough,
                ..
            } => {
                skip(target);
                skip(fallthrough);
            }
            Terminator::JumpIndirect { .. } | Terminator::EndOfText => {}
        }
    }
    if program.taken.is_empty() {
        let kept = landings(program);
        (program.blocks).retain(|b| !after.contains_key(&b.addr) || kept.contains(&b.addr));
    }
    true
}

/// Joins a block reached only by a branch's fallthrough into the block before it.
pub fn merge(program: &mut Program) -> bool {
    let mut preds: HashMap<Addr, usize> = HashMap::new();
    let taken = landings(program);
    let computed = !program.taken.is_empty();
    for b in &program.blocks {
        let edges = match b.term {
            Terminator::Jump(t) | Terminator::Next(t) => vec![t],
            Terminator::Branch {
                target,
                fallthrough,
                ..
            } => vec![target, fallthrough],
            Terminator::JumpIndirect { .. } | Terminator::EndOfText => Vec::new(),
        };
        let exits = b.ops.iter().filter_map(|op| match *op {
            Op::Exit { target, .. } => Some(target),
            _ => None,
        });
        for t in edges.into_iter().chain(exits) {
            *preds.entry(t).or_default() += 1;
        }
    }
    let index: HashMap<Addr, usize> = program
        .blocks
        .iter()
        .enumerate()
        .map(|(i, b)| (b.addr, i))
        .collect();
    let mut blocks: Vec<Option<Block>> = program.blocks.drain(..).map(Some).collect();
    let mut changed = false;
    for i in 0..blocks.len() {
        let Some(mut head) = blocks[i].take() else {
            continue;
        };
        while let Terminator::Branch {
            cond,
            a,
            b,
            target,
            fallthrough,
        } = head.term
            && fallthrough != head.addr
            && !taken.contains(&fallthrough)
            && preds.get(&fallthrough) == Some(&1)
            && let Some(&j) = index.get(&fallthrough)
            && let Some(next) = &blocks[j]
        {
            let mut ops = head.ops.clone();
            ops.push(Op::Exit { cond, a, b, target });
            ops.extend(next.ops.iter().cloned());
            if locals(&ops, &next.term, &program.slots) > MAX_LOCALS {
                break;
            }
            head.ops = ops;
            head.term = next.term.clone();
            if !computed {
                blocks[j] = None;
            }
            changed = true;
        }
        blocks[i] = Some(head);
    }
    program.blocks = blocks.into_iter().flatten().collect();
    changed
}

/// Copies a small loop test into the block before it, so that block jumps to itself.
pub fn duplicate(program: &mut Program) -> bool {
    let index: HashMap<Addr, usize> = program
        .blocks
        .iter()
        .enumerate()
        .map(|(i, b)| (b.addr, i))
        .collect();
    let mut changed = false;
    for i in 0..program.blocks.len() {
        let (Terminator::Jump(t) | Terminator::Next(t)) = program.blocks[i].term else {
            continue;
        };
        let Some(&j) = index.get(&t) else {
            continue;
        };
        let (head, test) = (&program.blocks[i], &program.blocks[j]);
        let back = matches!(test.term, Terminator::Branch { target, fallthrough, .. }
            if target == head.addr || fallthrough == head.addr);
        let size = test
            .ops
            .iter()
            .filter(|op| !matches!(op, Op::Source(_)))
            .count();
        if i == j || !back || size > MAX_COPIED {
            continue;
        }
        let ops: Vec<Op> = head.ops.iter().chain(&test.ops).cloned().collect();
        if locals(&ops, &test.term, &program.slots) > MAX_LOCALS {
            continue;
        }
        let term = test.term.clone();
        program.blocks[i].ops = ops;
        program.blocks[i].term = term;
        changed = true;
    }
    changed
}

const MAX_COPIED: usize = 24;

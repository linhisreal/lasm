use std::collections::{HashMap, HashSet};
use std::fmt::Write;

use lasm_ir::{Addr, Block, FloatOp, Op, Program, Reg, Source, Terminator, Value};

use crate::addr;
use crate::emitter::Emitter;
use crate::float::{Double, Leaves, MAX_DOUBLES, controlled_inline};

// A block that jumps to itself turns at most this many times per call and returns its turns.
pub(crate) const LOOP_BUDGET: u32 = 64;

const REGION_BLOCKS: usize = 16;
const REGION_OPS: usize = 600;

pub(crate) fn targets(b: &Block) -> Vec<Addr> {
    let mut targets: Vec<Addr> = b
        .ops
        .iter()
        .filter_map(|op| match *op {
            Op::Exit { target, .. } => Some(target),
            _ => None,
        })
        .collect();
    match b.term {
        Terminator::Jump(t) | Terminator::Next(t) => targets.push(t),
        Terminator::Branch {
            target,
            fallthrough,
            ..
        } => targets.extend([target, fallthrough]),
        _ => {}
    }
    targets
}

// Blocks that branch back to each other, keyed by the first; jumps from outside still need entries.
pub(crate) fn regions(program: &Program) -> HashMap<usize, Vec<usize>> {
    let index: HashMap<Addr, usize> = program
        .blocks
        .iter()
        .enumerate()
        .map(|(i, b)| (b.addr, i))
        .collect();
    let edges: Vec<Vec<usize>> = program
        .blocks
        .iter()
        .map(|b| {
            targets(b)
                .iter()
                .filter_map(|t| index.get(t).copied())
                .collect()
        })
        .collect();
    let mut preds = vec![Vec::new(); edges.len()];
    for (i, next) in edges.iter().enumerate() {
        for &n in next {
            preds[n].push(i);
        }
    }
    let reach = |from: usize, graph: &[Vec<usize>]| {
        let mut seen = vec![false; graph.len()];
        let mut stack = vec![from];
        while let Some(n) = stack.pop() {
            for &m in &graph[n] {
                if !seen[m] {
                    seen[m] = true;
                    stack.push(m);
                }
            }
        }
        seen
    };
    let mut taken = vec![false; edges.len()];
    let mut regions = HashMap::new();
    for head in 0..edges.len() {
        if taken[head] {
            continue;
        }
        let (ahead, behind) = (reach(head, &edges), reach(head, &preds));
        let mut members: Vec<usize> = (0..edges.len())
            .filter(|&m| m != head && ahead[m] && behind[m] && !taken[m])
            .collect();
        if members.is_empty() || members.len() >= REGION_BLOCKS {
            continue;
        }
        members.insert(0, head);
        let ops: usize = members
            .iter()
            .flat_map(|&m| &program.blocks[m].ops)
            .filter(|op| !matches!(op, Op::Source(_)))
            .count();
        if ops > REGION_OPS {
            continue;
        }
        for &m in &members {
            taken[m] = true;
        }
        regions.insert(head, members);
    }
    regions
}

// Indents a loop body by `tabs` and makes every return also give the turns run.
// Splits each block at its side exits into the loop, so the walk sees them as branches. The
// pieces after a split get addresses below the data, which no jump can name.
fn split_exits(members: &[&Block], inside: &[Addr]) -> Vec<(Block, Vec<Reg>)> {
    let mut pieces = Vec::new();
    let mut fresh: Addr = 2;
    for b in members {
        let (mut addr, mut rest) = (b.addr, &b.ops[..]);
        while let Some(i) = rest
            .iter()
            .position(|o| matches!(o, Op::Exit { target, .. } if inside.contains(target)))
        {
            let Op::Exit {
                cond,
                a,
                b: other,
                target,
            } = rest[i]
            else {
                unreachable!("position found an exit")
            };
            let later = rest[i + 1..]
                .iter()
                .flat_map(Op::reads)
                .chain(b.term.reads())
                .collect();
            let term = Terminator::Branch {
                cond,
                a,
                b: other,
                target,
                fallthrough: fresh,
            };
            pieces.push((
                Block {
                    addr,
                    ops: rest[..i].to_vec(),
                    term,
                },
                later,
            ));
            (addr, rest, fresh) = (fresh, &rest[i + 1..], fresh + 4);
        }
        pieces.push((
            Block {
                addr,
                ops: rest.to_vec(),
                term: b.term.clone(),
            },
            Vec::new(),
        ));
    }
    pieces
}

pub(crate) fn indent(out: &str) -> String {
    out.lines().map(|l| format!("\t{l}\n")).collect()
}

pub(crate) fn counted(out: &str, tabs: usize) -> (String, &'static str) {
    let mut body = String::new();
    let mut leaves = false;
    let indent = "\t".repeat(tabs);
    for line in out.lines() {
        if line.trim_start().starts_with("return ") {
            leaves = true;
            let _ = writeln!(body, "{indent}{line}, turn");
        } else {
            let _ = writeln!(body, "{indent}{line}");
        }
    }
    (body, if leaves { "turn" } else { "_" })
}

pub(crate) fn loops(b: &Block) -> bool {
    let to_self = |t: Addr| t == b.addr;
    b.ops
        .iter()
        .any(|op| matches!(*op, Op::Exit { target, .. } if to_self(target)))
        || match b.term {
            Terminator::Jump(t) | Terminator::Next(t) => to_self(t),
            Terminator::Branch {
                target,
                fallthrough,
                ..
            } => to_self(target) || to_self(fallthrough),
            _ => false,
        }
}

// Ops from this index on run only on the way out of the loop.
fn stays(b: &Block, inside: &[Addr]) -> usize {
    let leaves = match b.term {
        Terminator::Jump(t) | Terminator::Next(t) => !inside.contains(&t),
        Terminator::Branch {
            target,
            fallthrough,
            ..
        } => !inside.contains(&target) && !inside.contains(&fallthrough),
        _ => true,
    };
    if !leaves {
        return b.ops.len();
    }
    b.ops
        .iter()
        .rposition(|o| matches!(*o, Op::Exit { target, .. } if inside.contains(&target)))
        .map_or(0, |i| i + 1)
}

fn writes_any(b: &Block, words: &[Reg]) -> bool {
    b.ops
        .iter()
        .any(|o| o.writes().iter().any(|r| words.contains(r)))
}

impl Emitter {
    pub(crate) fn preload(&mut self, members: &[&Block]) -> String {
        self.carried = self.carry(members);
        let mut lines = String::new();
        for (words, _) in self.carried.clone() {
            self.uses.doubles = true;
            let (lo, hi) = (self.reg(words[0]), self.reg(words[1]));
            self.uses.f64 = true;
            let name = self.double_of(words[0]);
            let _ = writeln!(lines, "\t\t\t\tlocal {name} = f64({lo}, {hi})");
        }
        lines
    }

    pub(crate) fn unload(&mut self) -> String {
        let carried = std::mem::take(&mut self.carried);
        self.doubles = carried
            .into_iter()
            .filter(|(_, written)| *written)
            .map(|(words, _)| Double {
                name: self.double_of(words[0]),
                words,
                dirty: true,
            })
            .collect();
        let mut lines = String::new();
        for line in self.settle(&[], &[], Leaves::Block) {
            let _ = writeln!(lines, "\t\t\t\t{line}");
        }
        lines
    }

    // Only pairs no op in the loop needs as words stay doubles across turns.
    fn carry(&self, members: &[&Block]) -> Vec<(Vec<Reg>, bool)> {
        let mut pairs: Vec<Vec<Reg>> = Vec::new();
        let mut slots = vec![HashSet::new(); members.len()];
        for (m, o) in members
            .iter()
            .enumerate()
            .flat_map(|(m, b)| b.ops.iter().map(move |o| (m, o)))
        {
            let Op::Float {
                op,
                bits,
                ref dst,
                ref args,
            } = *o
            else {
                continue;
            };
            let w = if bits == 64 { 2 } else { 1 };
            if op != FloatOp::FromInt {
                slots[m].extend(args.chunks(w).filter_map(|c| match c[0] {
                    Value::Reg(r) => Some(r),
                    Value::Imm(_) => None,
                }));
            }
            slots[m].extend(dst.first().copied());
            if bits != 64 || !self.inlines(o) {
                continue;
            }
            let floats = if op == FloatOp::FromInt {
                &[][..]
            } else {
                &args[..]
            };
            for c in floats.chunks(2) {
                if let [Value::Reg(lo), Value::Reg(hi)] = *c {
                    let pair = vec![lo, hi];
                    if !pairs.contains(&pair) {
                        pairs.push(pair);
                    }
                }
            }
            let out = &dst[..dst.len().min(2)];
            if out.len() == 2 && !pairs.iter().any(|p| p == out) {
                pairs.push(out.to_vec());
            }
        }
        let inside: Vec<Addr> = members.iter().map(|b| b.addr).collect();
        let written = |pair: &[Reg]| members.iter().any(|b| writes_any(b, pair));
        pairs.retain(|pair| {
            members.iter().all(|b| {
                let term = b.term.reads();
                !(written(pair) && pair.iter().any(|r| term.contains(r)))
                    && b.ops[..stays(b, &inside)].iter().all(|o| {
                        let touches = o
                            .reads()
                            .iter()
                            .chain(&o.writes())
                            .any(|r| pair.contains(r));
                        !touches || self.uses_whole(o, pair)
                    })
            })
        });
        let fits = slots.iter().all(|own| {
            let extra = pairs.iter().filter(|p| !own.contains(&p[0])).count();
            own.len() + extra + 2 <= MAX_DOUBLES
        });
        if !fits {
            return Vec::new();
        }
        pairs
            .into_iter()
            .map(|pair| {
                let w = written(&pair);
                (pair, w)
            })
            .collect()
    }

    fn inlines(&self, o: &Op) -> bool {
        let Op::Float {
            op,
            bits,
            ref dst,
            ref args,
        } = *o
        else {
            return false;
        };
        let w = if bits == 64 { 2 } else { 1 };
        let finite = |words: &[Value]| match *words {
            [Value::Imm(lo), Value::Imm(hi)] => {
                f64::from_bits(u64::from(hi) << 32 | u64::from(lo)).is_finite()
            }
            [Value::Imm(w)] => f32::from_bits(w).is_finite(),
            _ => words.iter().all(|v| matches!(v, Value::Reg(_))),
        };
        if bits == 64 && args.len() == op.operands(bits) + 1 && dst.len() == 3 {
            let args = &args[..args.len() - 1];
            return self.words_out(&dst[..2], 2)
                && match op {
                    FloatOp::FromInt => args[2] == Value::Imm(32),
                    _ => controlled_inline(op, args),
                };
        }
        if (bits != 64 && bits != 32) || args.len() != op.operands(bits) {
            return false;
        }
        match op {
            FloatOp::Add
            | FloatOp::Sub
            | FloatOp::Mul
            | FloatOp::Div
            | FloatOp::Sqrt
            | FloatOp::Min
            | FloatOp::Max => self.words_out(dst, w) && args.chunks(w).all(finite),
            FloatOp::Compare => dst.len() == 1 && args.chunks(w).all(finite),
            FloatOp::Widen => bits == 32 && self.words_out(dst, 2) && finite(args),
            FloatOp::Narrow => bits == 64 && self.words_out(dst, 1) && finite(args),
            FloatOp::FromInt => {
                self.words_out(dst, w)
                    && matches!(args[2], Value::Imm(n) if n == 32 || (n == 64 && bits == 64))
            }
            _ => false,
        }
    }

    fn uses_whole(&self, o: &Op, pair: &[Reg]) -> bool {
        let Op::Float {
            op,
            bits: 64,
            ref dst,
            ref args,
        } = *o
        else {
            return false;
        };
        let part = |regs: &[Reg]| regs != pair && regs.iter().any(|r| pair.contains(r));
        let floats = if op == FloatOp::FromInt {
            &args[..0]
        } else {
            &args[..]
        };
        let split = floats.chunks(2).any(|c| {
            let regs: Vec<Reg> = c
                .iter()
                .filter_map(|v| match v {
                    Value::Reg(r) => Some(*r),
                    Value::Imm(_) => None,
                })
                .collect();
            part(&regs) || (regs.len() < c.len() && regs.iter().any(|r| pair.contains(r)))
        });
        let as_int = op == FloatOp::FromInt
            && args
                .iter()
                .any(|v| matches!(v, Value::Reg(r) if pair.contains(r)));
        self.inlines(o) && !split && !as_int && !part(&dst[..dst.len().min(2)])
    }

    /// The blocks of a loop run in one function, picked by a local `pc`; each counts as a turn.
    /// Also gives the members that got an arm: the loop returns with `pc` at one of them.
    pub(crate) fn region(
        &mut self,
        members: &[&Block],
        entries: &[Addr],
        sources: &[Source],
    ) -> (String, Vec<Addr>) {
        self.inside = members.iter().map(|b| b.addr).collect();
        self.region = true;
        self.limit = 92;
        let before = self.preload(members);
        let small = members.iter().map(|b| b.ops.len()).sum::<usize>() <= REGION_OPS / 2;
        self.arms = entries.to_vec();
        let mut arms: Vec<Option<String>> = vec![None; members.len()];
        while let Some(i) =
            (0..members.len()).find(|&i| arms[i].is_none() && self.arms.contains(&members[i].addr))
        {
            let b = members[i];
            let out = if i == 0 && small {
                let pieces = split_exits(members, &self.inside);
                let refs: Vec<&Block> = pieces.iter().map(|(p, _)| p).collect();
                self.later = pieces.iter().map(|(p, r)| (p.addr, r.clone())).collect();
                let mut seen = vec![b.addr];
                self.fresh_scope();
                let out = self.walk(&refs, 0, None, &mut seen, sources);
                self.later.clear();
                out
            } else {
                self.body(b, sources)
            };
            arms[i] = Some(counted(&out, 2).0);
        }
        self.arms.clear();
        let mut chain = String::new();
        let mut armed = Vec::new();
        for (b, arm) in members.iter().zip(&arms) {
            if let Some(arm) = arm {
                armed.push(b.addr);
                let keyword = if chain.is_empty() { "if" } else { "elseif" };
                let _ = writeln!(chain, "\t\t\t\t\t{keyword} pc == {} then", addr(b.addr));
                chain.push_str(arm);
            }
        }
        let after = self.unload();
        let region = format!(
            "\t\t\tfunction(start: number): (number?, number)\n{before}\t\t\t\tlocal pc = start\n\t\t\t\tfor turn = 1, {LOOP_BUDGET} do\n{chain}\t\t\t\t\tend\n\t\t\t\tend\n{after}\t\t\t\treturn pc, {LOOP_BUDGET}\n\t\t\tend,\n"
        );
        (region, armed)
    }
}

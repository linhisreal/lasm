use std::collections::{HashMap, HashSet};
use std::fmt::Write;

use lasm_ir::{Addr, Block, FloatOp, Op, Program, Reg, Source, Terminator, Value};

use crate::addr;
use crate::emitter::Emitter;
use crate::float::{Double, Leaves, MAX_DOUBLES, controlled_inline};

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

/// The blocks that branch back to each other, as indices in order, the first being the head.
pub(crate) fn regions(program: &Program) -> Vec<Vec<usize>> {
    let blocks = &program.blocks;
    let index: HashMap<Addr, usize> = blocks.iter().zip(0..).map(|(b, i)| (b.addr, i)).collect();
    let edges: Vec<Vec<usize>> = (blocks.iter())
        .map(|b| (targets(b).iter().filter_map(|t| index.get(t).copied())).collect())
        .collect();
    let mut regions = cycles(&edges);
    regions.retain(|members| {
        let ops = members.iter().flat_map(|&m| &blocks[m].ops);
        (2..=REGION_BLOCKS).contains(&members.len())
            && ops.filter(|op| !matches!(op, Op::Source(_))).count() <= REGION_OPS
    });
    regions
}

/// The strongly connected parts of a graph, by their first node, as Kosaraju's algorithm finds them.
fn cycles(edges: &[Vec<usize>]) -> Vec<Vec<usize>> {
    let mut back = vec![Vec::new(); edges.len()];
    for (from, next) in edges.iter().enumerate() {
        for &to in next {
            back[to].push(from);
        }
    }
    let mut finished = Vec::with_capacity(edges.len());
    let mut seen = vec![false; edges.len()];
    for start in 0..edges.len() {
        let mut stack = vec![(start, 0)];
        if std::mem::replace(&mut seen[start], true) {
            continue;
        }
        while let Some((node, done)) = stack.last_mut() {
            match edges[*node].get(*done) {
                Some(&next) => {
                    *done += 1;
                    if !std::mem::replace(&mut seen[next], true) {
                        stack.push((next, 0));
                    }
                }
                None => {
                    finished.push(*node);
                    stack.pop();
                }
            }
        }
    }
    let mut parts = Vec::new();
    for &root in finished.iter().rev() {
        let mut part = Vec::new();
        let mut stack = vec![root];
        while let Some(node) = stack.pop() {
            if std::mem::replace(&mut seen[node], false) {
                part.push(node);
                stack.extend(&back[node]);
            }
        }
        if !part.is_empty() {
            part.sort_unstable();
            parts.push(part);
        }
    }
    parts.sort_unstable();
    parts
}

/// The functions that run the loop regions.
pub(crate) struct Loops {
    /// Each one's code, under the address of its head.
    pub(crate) functions: Vec<(Addr, String)>,
    /// The number of the function that runs each block in one, from 1.
    pub(crate) of: HashMap<usize, usize>,
    /// The blocks a function can be entered at.
    pub(crate) entered: HashSet<Addr>,
}

impl Loops {
    pub(crate) fn new(program: &Program, emitter: &mut Emitter, regions: &[Vec<usize>]) -> Self {
        let mut of: HashMap<usize, usize> = HashMap::new();
        for (region, number) in regions.iter().zip(1..) {
            of.extend(region.iter().map(|&m| (m, number)));
        }
        let member: HashMap<Addr, usize> = of
            .iter()
            .map(|(&m, &number)| (program.blocks[m].addr, number))
            .collect();
        let mut landings = lasm_ir::opt::landings(program);
        for (i, b) in program.blocks.iter().enumerate() {
            let outside = |t: &Addr| member.contains_key(t) && member.get(t) != of.get(&i);
            landings.extend(targets(b).into_iter().filter(outside));
        }
        let mut functions = Vec::new();
        let mut entered = HashSet::new();
        for region in regions {
            let members: Vec<&Block> = region.iter().map(|&m| &program.blocks[m]).collect();
            let head = members[0].addr;
            let entries: Vec<Addr> = (members.iter().map(|m| m.addr))
                .filter(|at| *at == head || landings.contains(at))
                .collect();
            let (code, arms) = emitter.region(&members, &entries, &program.sources);
            functions.push((head, code));
            entered.extend(arms);
        }
        Loops {
            functions,
            of,
            entered,
        }
    }
}

// Pieces after a split get addresses below the data, which no jump can name.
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

    fn carry(&self, members: &[&Block]) -> Vec<(Vec<Reg>, bool)> {
        let inside: Vec<Addr> = members.iter().map(|b| b.addr).collect();
        let turns: Vec<usize> = members.iter().map(|b| stays(b, &inside)).collect();
        let mut pairs: Vec<Vec<Reg>> = Vec::new();
        let mut slots = vec![HashSet::new(); members.len()];
        for (m, at, o) in (members.iter().enumerate())
            .flat_map(|(m, b)| b.ops.iter().enumerate().map(move |(at, o)| (m, at, o)))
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
            if at >= turns[m] || bits != 64 || !self.inlines(o) {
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
        let written = |pair: &[Reg]| members.iter().any(|b| writes_any(b, pair));
        pairs.retain(|pair| {
            members.iter().zip(&turns).all(|(b, &turn)| {
                let term = b.term.reads();
                !(written(pair) && pair.iter().any(|r| term.contains(r)))
                    && b.ops[..turn].iter().all(|o| {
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

    // The loop can return with `pc` at any member that got an arm.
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
        if self.marks {
            let _ = writeln!(chain, "{}-", crate::emitter::MARK);
        }
        let after = self.unload();
        let region = format!(
            "\t\t\tfunction(start: number): (number?, number)\n{before}\t\t\t\tlocal pc = start\n\t\t\t\tfor turn = 1, {LOOP_BUDGET} do\n{chain}\t\t\t\t\tend\n\t\t\t\tend\n{after}\t\t\t\treturn pc, {LOOP_BUDGET}\n\t\t\tend,\n"
        );
        (region, armed)
    }
}

#[cfg(test)]
mod tests {
    use super::cycles;

    #[test]
    fn cycles_are_the_nodes_that_reach_each_other() {
        // 0 -> 1 -> 2 -> 1, 2 -> 3, 3 -> 3, 4 <-> 5
        let edges = [vec![1], vec![2], vec![1, 3], vec![3], vec![5], vec![4]];
        let parts = cycles(&edges);
        assert_eq!(parts, [vec![0], vec![1, 2], vec![3], vec![4, 5]]);
    }
}

use std::collections::{HashMap, HashSet};

use crate::{
    Addr, BinOp, Block, Cond, Op, Program, Reg, Slot, SlotKind, Terminator, Value, WideOp,
};

/// Folds constants, forwards copies and drops writes nothing reads, until nothing changes.
/// Temps are dead at the end of their block; an indirect jump keeps every register alive.
pub fn run(program: &mut Program) {
    duplicate(program);
    merge(program);
    loop {
        let mut changed = false;
        let rom = Rom {
            data: &program.data,
            range: program.rodata.clone(),
        };
        let entry = constants(program);
        for block in &mut program.blocks {
            changed |= coalesce(block, &program.slots);
            let held = entry.get(&block.addr).cloned().unwrap_or_default();
            changed |= forward(block, &rom, held);
        }
        changed |= sweep(program);
        if !changed {
            break;
        }
    }
}

/// Addresses reached other than by a direct jump or branch: the entry, taken labels, return
/// addresses and any constant that may be a text address.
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

/// Joins a block reached only by the fallthrough of a conditional branch into the block
/// before it, turning the branch into an `Exit`. A block in `landings` keeps its own entry, and
/// so does every joined block of a program that takes a label's address, since arithmetic on
/// that address can land anywhere.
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

/// Copies a small loop test into the block that falls or jumps into it, when the test branches
/// back to that block, so the block jumps to itself and codegen runs it as a loop. The test
/// block keeps its own entry.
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

// Codegen declares a local per temp and per unread single result; Luau allows 200 a function.
const MAX_LOCALS: usize = 150;

fn locals(ops: &[Op], term: &Terminator, slots: &[Slot]) -> usize {
    let temp = |r: &Reg| slots[r.0 as usize].kind == SlotKind::Temp;
    let read: HashSet<Reg> = ops
        .iter()
        .flat_map(Op::reads)
        .chain(term.reads())
        .filter(temp)
        .collect();
    let mut declared = HashSet::new();
    let mut n = 0;
    for op in ops {
        let writes = op.writes();
        for w in writes.iter().filter(|w| temp(w)) {
            if !read.contains(w) {
                n += (writes.len() == 1) as usize;
            } else if declared.insert(*w) {
                n += 1;
            }
        }
    }
    n
}

fn values(op: &Op) -> Vec<Value> {
    match op {
        Op::Mov { src, .. } => vec![*src],
        Op::Bin { a, b, .. } | Op::Set { a, b, .. } | Op::Exit { a, b, .. } => vec![*a, *b],
        Op::Store { src, .. } => vec![*src],
        Op::Select {
            a,
            b,
            then,
            otherwise,
            ..
        } => vec![*a, *b, *then, *otherwise],
        Op::Wide { args, .. } | Op::Float { args, .. } | Op::Simd { args, .. } => args.clone(),
        Op::Load { .. } | Op::Syscall { .. } | Op::Trap(_) | Op::Clock { .. } | Op::Source(_) => {
            Vec::new()
        }
    }
}

fn imms(values: &[Value]) -> impl Iterator<Item = Addr> + '_ {
    values.iter().filter_map(|v| match v {
        Value::Imm(i) => Some(*i),
        Value::Reg(_) => None,
    })
}

// `t = x op y; a = t` becomes `a = x op y` when the temp `t` is read nowhere else.
fn coalesce(block: &mut Block, slots: &[Slot]) -> bool {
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

/// The op before `i` that writes temp `t`, if `a` can take its place there. Ops marked `dead`
/// are already gone.
fn definition(block: &Block, dead: &[bool], i: usize, t: Reg, a: Reg) -> Option<usize> {
    let live = |range: std::ops::Range<usize>| range.filter(|&k| !dead[k]).map(|k| &block.ops[k]);
    let j = (0..i)
        .rev()
        .find(|&j| !dead[j] && block.ops[j].writes().contains(&t))?;
    let def = &block.ops[j];
    if def.writes().contains(&a) || matches!(def, Op::Syscall { .. }) {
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
        | Op::Set { dst, .. }
        | Op::Select { dst, .. } => *dst = to,
        Op::Wide { dst, .. } | Op::Float { dst, .. } | Op::Simd { dst, .. } | Op::Clock { dst } => {
            for d in dst.iter_mut().filter(|d| **d == from) {
                *d = to;
            }
        }
        Op::Store { .. } | Op::Syscall { .. } | Op::Trap(_) | Op::Exit { .. } | Op::Source(_) => {}
    }
}

// The image and its read-only part, whose bytes a load can be folded from.
struct Rom<'a> {
    data: &'a [u8],
    range: std::ops::Range<Addr>,
}

impl Rom<'_> {
    fn read(&self, addr: Addr, size: u8, signed: bool) -> Option<u32> {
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

/// The registers that hold the same constant on every path into a block. A landing can be
/// entered from anywhere, so it starts with none, and so does every block of a program that
/// computes text addresses.
fn constants(program: &Program) -> HashMap<Addr, HashMap<Reg, Value>> {
    let mut entry: HashMap<Addr, HashMap<Reg, Value>> = HashMap::new();
    if !program.taken.is_empty() {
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

// Constants held on entry are used only where they fold an op away or turn a multiply into one
// by a constant: Luau compares a local faster than a constant.
fn forward(block: &mut Block, rom: &Rom, mut held: HashMap<Reg, Value>) -> bool {
    let before = (block.ops.clone(), block.term.clone());
    let mut known: HashMap<Reg, Value> = HashMap::new();
    // A repeated load can't trap, since its address already passed, so it becomes a copy.
    let mut loaded: Vec<(Reg, i32, u8, bool, Reg)> = Vec::new();
    // Bits a register may have set, and registers that hold another one with a mask applied.
    let mut bits: HashMap<Reg, u32> = HashMap::new();
    let mut masked: HashMap<Reg, (Reg, u32)> = HashMap::new();
    for op in &mut block.ops {
        substitute(op, &known);
        fold(op);
        if !held.is_empty() {
            let mut with = op.clone();
            substitute(&mut with, &held);
            fold(&mut with);
            let pays = match (&*op, &with) {
                (Op::Bin { .. } | Op::Set { .. } | Op::Select { .. }, Op::Mov { .. }) => true,
                (Op::Bin { op: BinOp::Mul, .. }, Op::Bin { .. }) => true,
                (Op::Exit { .. }, Op::Exit { cond, a, b, .. }) => test(*cond, *a, *b).is_some(),
                _ => false,
            };
            if pays {
                *op = with;
            }
        }
        if let Op::Load {
            dst,
            base,
            offset,
            size,
            signed,
        } = *op
            && let Some(&Value::Imm(a)) = known.get(&base).or_else(|| held.get(&base))
            && let Some(v) = rom.read(a.wrapping_add(offset as u32), size, signed)
        {
            *op = Op::Mov {
                dst,
                src: Value::Imm(v),
            };
        }
        if let Op::Bin {
            op: BinOp::And,
            dst,
            a: Value::Reg(a),
            b: Value::Imm(m),
        } = *op
            && bits.get(&a).is_some_and(|b| b & !(m) == 0)
        {
            *op = Op::Mov {
                dst,
                src: Value::Reg(a),
            };
        }
        if let Op::Store {
            src: Value::Reg(t),
            size: size @ (1 | 2),
            base,
            offset,
        } = *op
            && let Some(&(a, m)) = masked.get(&t)
            && m | (u32::MAX << (size * 8)) == u32::MAX
        {
            *op = Op::Store {
                src: Value::Reg(a),
                base,
                offset,
                size,
            };
        }
        let mask = match *op {
            Op::Load {
                size: size @ (1 | 2),
                signed: false,
                ..
            } => Some((1u32 << (size * 8)) - 1),
            Op::Bin {
                op: BinOp::And,
                a,
                b: Value::Imm(m),
                ..
            } => Some(m & reach(a, &bits)),
            Op::Set { .. } => Some(1),
            Op::Mov { src, .. } => Some(reach(src, &bits)),
            _ => None,
        };
        let pair = match *op {
            Op::Bin {
                op: BinOp::And,
                dst,
                a: Value::Reg(a),
                b: Value::Imm(m),
            } if dst != a => Some((a, m)),
            _ => None,
        };
        let mut fresh = None;
        if let Op::Load {
            dst,
            base,
            offset,
            size,
            signed,
        } = *op
        {
            let key = (base, offset, size, signed);
            if let Some(&(.., held)) = loaded.iter().find(|l| (l.0, l.1, l.2, l.3) == key) {
                *op = Op::Mov {
                    dst,
                    src: Value::Reg(held),
                };
            }
            fresh = (dst != base).then_some((base, offset, size, signed, dst));
        }
        if matches!(
            op,
            Op::Store { .. }
                | Op::Syscall { .. }
                | Op::Wide { .. }
                | Op::Float { .. }
                | Op::Simd { .. }
        ) {
            loaded.clear();
        }
        for w in op.writes() {
            bits.remove(&w);
            masked.remove(&w);
            masked.retain(|_, (a, _)| *a != w);
            if let Some(m) = mask.filter(|&m| m != u32::MAX) {
                bits.insert(w, m);
            }
            if let Some(p) = pair {
                masked.insert(w, p);
            }
            known.remove(&w);
            known.retain(|_, v| *v != Value::Reg(w));
            held.remove(&w);
            loaded.retain(|l| l.0 != w && l.4 != w);
        }
        loaded.extend(fresh);
        if let Op::Mov { dst, src } = *op
            && src != Value::Reg(dst)
        {
            known.insert(dst, src);
        }
    }
    block
        .ops
        .retain(|op| !matches!(*op, Op::Mov { dst, src: Value::Reg(s) } if dst == s));
    block.ops.retain(
        |op| !matches!(*op, Op::Exit { cond, a, b, .. } if test(cond, a, b) == Some(false)),
    );
    if let Some(i) = block
        .ops
        .iter()
        .position(|op| matches!(*op, Op::Exit { cond, a, b, .. } if test(cond, a, b) == Some(true)))
    {
        let Op::Exit { target, .. } = block.ops[i] else {
            unreachable!()
        };
        block.ops.truncate(i);
        block.term = Terminator::Jump(target);
    }
    match &mut block.term {
        Terminator::Branch { cond, a, b, .. } => {
            *a = value(*a, &known);
            *b = value(*b, &known);
            let (x, y) = (value(*a, &held), value(*b, &held));
            if test(*cond, x, y).is_some() {
                (*a, *b) = (x, y);
            }
        }
        Terminator::JumpIndirect { base, .. } => *base = slot(*base, &known),
        _ => {}
    }
    if let Terminator::Branch {
        cond,
        a,
        b,
        target,
        fallthrough,
    } = block.term
        && let Some(taken) = test(cond, a, b)
    {
        block.term = Terminator::Jump(if taken { target } else { fallthrough });
    }
    (&block.ops, &block.term) != (&before.0, &before.1)
}

fn reach(v: Value, bits: &HashMap<Reg, u32>) -> u32 {
    match v {
        Value::Reg(r) => bits.get(&r).copied().unwrap_or(u32::MAX),
        Value::Imm(i) => i,
    }
}

fn value(v: Value, known: &HashMap<Reg, Value>) -> Value {
    match v {
        Value::Reg(r) => known.get(&r).copied().unwrap_or(v),
        Value::Imm(_) => v,
    }
}

// Where only a slot can go, a copy is forwarded but a constant is not.
fn slot(r: Reg, known: &HashMap<Reg, Value>) -> Reg {
    match known.get(&r) {
        Some(Value::Reg(source)) => *source,
        _ => r,
    }
}

fn substitute(op: &mut Op, known: &HashMap<Reg, Value>) {
    let v = |x: &mut Value| *x = value(*x, known);
    match op {
        Op::Mov { src, .. } => v(src),
        Op::Bin { a, b, .. } | Op::Set { a, b, .. } | Op::Exit { a, b, .. } => {
            v(a);
            v(b);
        }
        Op::Select {
            a,
            b,
            then,
            otherwise,
            ..
        } => {
            for x in [a, b, then, otherwise] {
                v(x);
            }
        }
        Op::Load { base, .. } => *base = slot(*base, known),
        Op::Store { src, base, .. } => {
            v(src);
            *base = slot(*base, known);
        }
        Op::Wide { args, .. } | Op::Float { args, .. } | Op::Simd { args, .. } => {
            args.iter_mut().for_each(v);
        }
        Op::Syscall { .. } | Op::Trap(_) | Op::Clock { .. } | Op::Source(_) => {}
    }
}

fn fold(op: &mut Op) {
    let folded = match *op {
        Op::Bin { op, dst, a, b } => simplify(op, a, b).map(|src| Op::Mov { dst, src }),
        Op::Set { dst, cond, a, b } => test(cond, a, b).map(|t| Op::Mov {
            dst,
            src: Value::Imm(t as u32),
        }),
        Op::Select {
            dst,
            cond,
            a,
            b,
            then,
            otherwise,
        } => test(cond, a, b).map(|t| Op::Mov {
            dst,
            src: if t { then } else { otherwise },
        }),
        _ => None,
    };
    if let Some(folded) = folded {
        *op = folded;
    }
}

fn eval(op: BinOp, a: u32, b: u32) -> Option<u32> {
    Some(match op {
        BinOp::Add => a.wrapping_add(b),
        BinOp::Sub => a.wrapping_sub(b),
        BinOp::And => a & b,
        BinOp::Or => a | b,
        BinOp::Xor => a ^ b,
        BinOp::Sll => a << (b % 32),
        BinOp::Srl => a >> (b % 32),
        BinOp::Sra => ((a as i32) >> (b % 32)) as u32,
        BinOp::Slt => ((a as i32) < (b as i32)) as u32,
        BinOp::Sltu => (a < b) as u32,
        BinOp::Mul => a.wrapping_mul(b),
        _ => return None,
    })
}

fn simplify(op: BinOp, a: Value, b: Value) -> Option<Value> {
    use Value::Imm;
    if let (Imm(x), Imm(y)) = (a, b) {
        return eval(op, x, y).map(Imm);
    }
    let same = a == b;
    Some(match (op, a, b) {
        (BinOp::Add | BinOp::Or | BinOp::Xor, x, Imm(0))
        | (BinOp::Add | BinOp::Or | BinOp::Xor, Imm(0), x) => x,
        (BinOp::Sub, x, Imm(0)) => x,
        (BinOp::Sub | BinOp::Xor, ..) if same => Imm(0),
        (BinOp::And | BinOp::Or, x, _) if same => x,
        (BinOp::And, x, Imm(u32::MAX)) | (BinOp::And, Imm(u32::MAX), x) => x,
        (BinOp::And | BinOp::Mul, _, Imm(0)) | (BinOp::And | BinOp::Mul, Imm(0), _) => Imm(0),
        (BinOp::Mul, x, Imm(1)) | (BinOp::Mul, Imm(1), x) => x,
        (BinOp::Sll | BinOp::Srl | BinOp::Sra, x, Imm(n)) if n % 32 == 0 => x,
        (BinOp::Sll | BinOp::Srl | BinOp::Sra, Imm(0), _) => Imm(0),
        (BinOp::Sltu, _, Imm(0)) => Imm(0),
        _ => return None,
    })
}

fn test(cond: Cond, a: Value, b: Value) -> Option<bool> {
    if let (Value::Imm(x), Value::Imm(y)) = (a, b) {
        let (sx, sy) = (x as i32, y as i32);
        return Some(match cond {
            Cond::Eq => x == y,
            Cond::Ne => x != y,
            Cond::Lt => sx < sy,
            Cond::Ge => sx >= sy,
            Cond::Gt => sx > sy,
            Cond::Le => sx <= sy,
            Cond::Ltu => x < y,
            Cond::Geu => x >= y,
            Cond::Gtu => x > y,
            Cond::Leu => x <= y,
        });
    }
    match (cond, b) {
        (Cond::Ltu, Value::Imm(0)) => Some(false),
        (Cond::Geu, Value::Imm(0)) => Some(true),
        (Cond::Eq | Cond::Ge | Cond::Le | Cond::Geu | Cond::Leu, _) if a == b => Some(true),
        (Cond::Ne | Cond::Lt | Cond::Gt | Cond::Ltu | Cond::Gtu, _) if a == b => Some(false),
        _ => None,
    }
}

#[derive(Clone, Copy, PartialEq, Eq, Default)]
struct Live([u64; 4]);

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

// Ops that never trap and touch nothing but the slots they write.
fn removable(op: &Op) -> bool {
    match op {
        Op::Mov { .. } | Op::Bin { .. } | Op::Set { .. } | Op::Select { .. } | Op::Simd { .. } => {
            true
        }
        Op::Wide { op, .. } => !matches!(op, WideOp::DivU | WideOp::DivS),
        Op::Float { op, bits, args, .. } => args.len() <= op.operands(*bits),
        _ => false,
    }
}

// Each syscall's index in its block, with the results it writes that nothing reads.
type Unread = Vec<(usize, Vec<Reg>)>;

/// The slots live on entry to `block` given those live on exit, which ops are dead, and the
/// results of each syscall that nothing reads. `at` gives the slots live where an `Exit` goes.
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
        if let Op::Syscall { .. } = op {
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

fn sweep(program: &mut Program) -> bool {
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
            registers.add(Reg(n as u8));
        }
    }
    let registers = registers.intersect(read);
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
    let live_out = |live_in: &[Live], i: usize| match &successors[i] {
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
            if let Op::Syscall { writes, .. } = &mut program.blocks[i].ops[j] {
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

#[cfg(test)]
mod tests {
    use super::*;
    use crate::{
        Arch, BinOp, Block, Cond, FloatOp, Op, Program, Reg, Slot, SlotKind, Terminator, Value,
        WideOp,
    };

    const A: Reg = Reg(0);
    const B: Reg = Reg(1);
    const C: Reg = Reg(2);
    const T: Reg = Reg(5);
    const U: Reg = Reg(6);

    fn r(n: Reg) -> Value {
        Value::Reg(n)
    }

    fn imm(n: u32) -> Value {
        Value::Imm(n)
    }

    fn mov(dst: Reg, src: Value) -> Op {
        Op::Mov { dst, src }
    }

    fn bin(op: BinOp, dst: Reg, a: Value, b: Value) -> Op {
        Op::Bin { op, dst, a, b }
    }

    // Tests watch register writes, so an unreachable block reads every register.
    fn program(mut blocks: Vec<Block>) -> Program {
        let reads = (0..5).map(Reg).collect();
        let watch = Op::Syscall {
            reads,
            writes: Vec::new(),
        };
        blocks.push(block(0xF000, vec![watch], ret()));
        bare(blocks)
    }

    fn bare(blocks: Vec<Block>) -> Program {
        Program {
            arch: Arch::X86_64,
            entry: 0x10,
            data: Vec::new(),
            bss_size: 0,
            rodata: 0..0,
            blocks,
            slots: (0..8)
                .map(|n| Slot {
                    name: format!("s{n}"),
                    kind: if n < 5 {
                        SlotKind::Register
                    } else {
                        SlotKind::Temp
                    },
                })
                .collect(),
            sources: Vec::new(),
            labels: Vec::new(),
            taken: Vec::new(),
            exit: A,
        }
    }

    fn block(addr: u32, ops: Vec<Op>, term: Terminator) -> Block {
        Block { addr, ops, term }
    }

    fn ret() -> Terminator {
        Terminator::JumpIndirect {
            base: Reg(4),
            offset: 0,
            link: None,
        }
    }

    fn optimized(ops: Vec<Op>, term: Terminator) -> Block {
        let mut p = program(vec![block(0x10, ops, term)]);
        run(&mut p);
        p.blocks.remove(0)
    }

    #[test]
    fn constants_fold() {
        let b = optimized(
            vec![
                mov(T, imm(6)),
                bin(BinOp::Add, A, r(T), imm(4)),
                bin(BinOp::Sub, B, imm(1), imm(3)),
                bin(BinOp::Sra, C, imm(0x8000_0000), imm(33)),
            ],
            ret(),
        );
        assert_eq!(
            b.ops,
            vec![
                mov(A, imm(10)),
                mov(B, imm(0xFFFF_FFFE)),
                mov(C, imm(0xC000_0000))
            ]
        );
    }

    #[test]
    fn a_constant_set_before_a_loop_reaches_its_body() {
        let mut p = program(vec![
            block(0x10, vec![mov(A, imm(3))], Terminator::Jump(0x14)),
            block(
                0x14,
                vec![bin(BinOp::Mul, B, r(B), r(A))],
                Terminator::Branch {
                    cond: Cond::Ltu,
                    a: r(B),
                    b: r(A),
                    target: 0x14,
                    fallthrough: 0x18,
                },
            ),
            block(0x18, Vec::new(), ret()),
        ]);
        run(&mut p);
        let body = p.blocks.iter().find(|b| b.addr == 0x14).unwrap();
        assert_eq!(body.ops[0], bin(BinOp::Mul, B, r(B), imm(3)));
        assert!(
            matches!(
                body.ops[1],
                Op::Exit {
                    a: Value::Reg(A),
                    ..
                } | Op::Exit {
                    b: Value::Reg(A),
                    ..
                }
            ),
            "{:?}",
            body.ops
        );
    }

    #[test]
    fn a_select_a_held_constant_decides_folds() {
        let select = Op::Select {
            dst: B,
            cond: Cond::Eq,
            a: r(A),
            b: imm(u32::MAX),
            then: r(C),
            otherwise: imm(0x7FC0_0000),
        };
        let mut p = program(vec![
            block(0x10, vec![mov(A, imm(u32::MAX))], Terminator::Jump(0x14)),
            block(
                0x14,
                vec![select, bin(BinOp::Add, C, r(B), imm(1))],
                Terminator::Branch {
                    cond: Cond::Ne,
                    a: r(C),
                    b: imm(0),
                    target: 0x14,
                    fallthrough: 0x18,
                },
            ),
            block(0x18, Vec::new(), ret()),
        ]);
        run(&mut p);
        let body = p.blocks.iter().find(|b| b.addr == 0x14).unwrap();
        assert_eq!(body.ops[0], mov(B, r(C)));
    }

    #[test]
    fn a_register_set_differently_on_two_paths_stays_a_register() {
        let mut p = program(vec![
            block(
                0x10,
                vec![mov(A, imm(3))],
                Terminator::Branch {
                    cond: Cond::Ne,
                    a: r(C),
                    b: imm(0),
                    target: 0x18,
                    fallthrough: 0x14,
                },
            ),
            block(0x14, vec![mov(A, imm(4))], Terminator::Jump(0x18)),
            block(
                0x18,
                vec![bin(BinOp::Mul, B, r(B), r(A))],
                Terminator::Jump(0x1C),
            ),
            block(0x1C, Vec::new(), ret()),
        ]);
        run(&mut p);
        let join = p.blocks.iter().find(|b| b.addr == 0x18).unwrap();
        assert_eq!(join.ops, vec![bin(BinOp::Mul, B, r(B), r(A))]);
    }

    #[test]
    fn a_syscall_result_overwritten_before_any_read_is_not_written() {
        let mut p = program(vec![block(
            0x10,
            vec![
                Op::Syscall {
                    reads: vec![A, B],
                    writes: vec![A],
                },
                mov(A, imm(0)),
                Op::Syscall {
                    reads: vec![A, B],
                    writes: vec![A],
                },
            ],
            ret(),
        )]);
        run(&mut p);
        let writes: Vec<Vec<Reg>> = p.blocks[0]
            .ops
            .iter()
            .filter_map(|op| match op {
                Op::Syscall { writes, .. } => Some(writes.clone()),
                _ => None,
            })
            .collect();
        assert_eq!(writes, vec![vec![], vec![A]]);
    }

    #[test]
    fn identities_fold() {
        let b = optimized(
            vec![
                bin(BinOp::Add, A, imm(0), r(C)),
                bin(BinOp::Xor, B, r(C), r(C)),
                bin(BinOp::Sltu, Reg(3), r(C), imm(0)),
                bin(BinOp::And, Reg(4), r(C), imm(0xFFFF_FFFF)),
            ],
            Terminator::Jump(0),
        );
        assert_eq!(
            b.ops,
            vec![
                mov(A, r(C)),
                mov(B, imm(0)),
                mov(Reg(3), imm(0)),
                mov(Reg(4), r(C))
            ]
        );
    }

    #[test]
    fn copies_through_temps_disappear() {
        let b = optimized(
            vec![
                bin(BinOp::Add, T, r(B), imm(1)),
                mov(A, r(T)),
                mov(U, r(A)),
                Op::Store {
                    src: r(U),
                    base: A,
                    offset: 0,
                    size: 4,
                },
            ],
            ret(),
        );
        assert_eq!(
            b.ops,
            vec![
                bin(BinOp::Add, A, r(B), imm(1)),
                Op::Store {
                    src: r(A),
                    base: A,
                    offset: 0,
                    size: 4
                },
            ]
        );
    }

    #[test]
    fn a_copy_dies_when_its_source_is_overwritten() {
        let b = optimized(vec![mov(T, r(A)), mov(A, imm(1)), mov(B, r(T))], ret());
        assert_eq!(b.ops, vec![mov(B, r(A)), mov(A, imm(1))]);
    }

    #[test]
    fn known_branches_become_jumps() {
        let b = optimized(
            vec![mov(A, imm(3))],
            Terminator::Branch {
                cond: Cond::Lt,
                a: r(A),
                b: imm(0xFFFF_FFFF),
                target: 0x20,
                fallthrough: 0x30,
            },
        );
        assert_eq!(b.term, Terminator::Jump(0x30));
    }

    #[test]
    fn overwritten_stores_are_dropped() {
        let b = optimized(vec![mov(A, r(B)), mov(A, r(C)), mov(T, imm(1))], ret());
        assert_eq!(b.ops, vec![mov(A, r(C))]);
    }

    #[test]
    fn liveness_follows_static_successors() {
        let mut p = program(vec![
            block(
                0x10,
                vec![mov(A, imm(1)), mov(B, imm(2))],
                Terminator::Jump(0x20),
            ),
            block(
                0x20,
                vec![mov(B, imm(3)), mov(C, r(A))],
                Terminator::Next(0x30),
            ),
            block(0x30, vec![], ret()),
        ]);
        run(&mut p);
        assert_eq!(p.blocks[0].ops, vec![mov(A, imm(1))]);
    }

    #[test]
    fn a_syscall_keeps_what_it_reads() {
        let b = optimized(
            vec![
                mov(B, imm(7)),
                Op::Syscall {
                    reads: vec![B],
                    writes: vec![A],
                },
                mov(B, imm(0)),
                mov(A, imm(0)),
            ],
            ret(),
        );
        assert_eq!(b.ops[0], mov(B, imm(7)));
        assert!(matches!(b.ops[1], Op::Syscall { .. }));
    }

    #[test]
    fn a_syscall_ends_what_is_known_about_its_writes() {
        let b = optimized(
            vec![
                mov(A, imm(7)),
                Op::Syscall {
                    reads: vec![],
                    writes: vec![A],
                },
                mov(B, r(A)),
            ],
            ret(),
        );
        assert_eq!(b.ops.last(), Some(&mov(B, r(A))));
    }

    #[test]
    fn effects_and_traps_stay() {
        let ops = vec![
            Op::Load {
                dst: T,
                base: A,
                offset: 0,
                size: 4,
                signed: false,
            },
            Op::Wide {
                op: WideOp::DivU,
                dst: vec![T, U],
                args: vec![imm(1); 7],
            },
            Op::Float {
                op: FloatOp::Add,
                bits: 32,
                dst: vec![T, U],
                args: vec![imm(1), imm(2), r(B)],
            },
            Op::Trap("x".into()),
            Op::Source(0),
        ];
        assert_eq!(optimized(ops.clone(), ret()).ops, ops);
    }

    #[test]
    fn pure_calls_with_dead_results_go() {
        let b = optimized(
            vec![
                Op::Wide {
                    op: WideOp::Shl,
                    dst: vec![T, U],
                    args: vec![imm(1); 4],
                },
                Op::Float {
                    op: FloatOp::Add,
                    bits: 32,
                    dst: vec![T],
                    args: vec![imm(1), imm(2)],
                },
            ],
            ret(),
        );
        assert_eq!(b.ops, vec![]);
    }

    #[test]
    fn indirect_jumps_keep_every_register_the_program_reads() {
        let mut p = program(vec![
            block(0x10, vec![mov(A, imm(1)), mov(C, imm(2))], ret()),
            block(0x20, vec![mov(B, r(C))], ret()),
        ]);
        run(&mut p);
        assert_eq!(p.blocks[0].ops.len(), 2);
    }

    #[test]
    fn writes_to_a_register_nothing_reads_go() {
        let mut p = bare(vec![block(
            0x10,
            vec![mov(A, imm(1)), mov(C, imm(2))],
            ret(),
        )]);
        run(&mut p);
        assert_eq!(p.blocks[0].ops, vec![mov(A, imm(1))]);
    }

    fn branch(a: Value, b: Value, target: u32, fallthrough: u32) -> Terminator {
        Terminator::Branch {
            cond: Cond::Lt,
            a,
            b,
            target,
            fallthrough,
        }
    }

    fn exit(a: Value, b: Value, target: u32) -> Op {
        Op::Exit {
            cond: Cond::Lt,
            a,
            b,
            target,
        }
    }

    fn chain(second: Vec<Op>) -> Program {
        bare(vec![
            block(0x10, vec![mov(A, imm(1))], branch(r(A), r(B), 0x30, 0x20)),
            block(0x20, second, Terminator::Jump(0x30)),
            block(0x30, Vec::new(), ret()),
        ])
    }

    #[test]
    fn fallthrough_after_branch_joins_its_block() {
        let mut p = chain(vec![mov(B, imm(2))]);
        assert!(merge(&mut p));
        assert_eq!(p.blocks.len(), 2);
        assert_eq!(
            p.blocks[0],
            block(
                0x10,
                vec![mov(A, imm(1)), exit(r(A), r(B), 0x30), mov(B, imm(2))],
                Terminator::Jump(0x30)
            )
        );
    }

    #[test]
    fn labeled_fallthrough_joins_its_block() {
        let mut p = chain(vec![mov(B, imm(2))]);
        p.labels.push((0x20, "x".into()));
        assert!(merge(&mut p));
        assert_eq!(p.blocks.len(), 2);
    }

    #[test]
    fn taken_fallthrough_stays_separate() {
        let mut p = chain(vec![mov(B, imm(2))]);
        p.taken.push(0x20);
        assert!(!merge(&mut p));
        assert_eq!(p.blocks.len(), 3);
    }

    #[test]
    fn block_with_two_predecessors_stays_separate() {
        let mut p = chain(vec![mov(B, imm(2))]);
        p.blocks
            .push(block(0x40, Vec::new(), Terminator::Jump(0x20)));
        assert!(!merge(&mut p));
        assert_eq!(p.blocks.len(), 4);
    }

    #[test]
    fn merged_blocks_keep_every_address_taken_entry() {
        let mut p = chain(vec![mov(B, imm(2))]);
        p.blocks[0].ops.push(Op::Store {
            src: imm(0x20),
            base: C,
            offset: 0,
            size: 4,
        });
        assert!(!merge(&mut p));
        assert_eq!(p.blocks.len(), 3);
    }

    #[test]
    fn joined_blocks_keep_their_entry_when_a_label_is_taken() {
        let mut p = chain(vec![mov(B, imm(2))]);
        p.taken = vec![0x30];
        assert!(merge(&mut p));
        let addrs: Vec<Addr> = p.blocks.iter().map(|b| b.addr).collect();
        assert_eq!(addrs, [0x10, 0x20, 0x30]);
        assert_eq!(p.blocks[0].ops.len(), 3);
    }

    #[test]
    fn merge_stops_before_local_limit() {
        let unread = |n| vec![mov(T, imm(1)); n];
        let mut p = chain(unread(50));
        p.blocks[0].ops = unread(100);
        assert!(merge(&mut p));
        let mut p = chain(unread(51));
        p.blocks[0].ops = unread(100);
        assert!(!merge(&mut p));
    }

    #[test]
    fn exit_keeps_writes_its_target_reads() {
        let mut p = chain(vec![mov(A, imm(2))]);
        p.blocks[0].term = branch(r(C), imm(0), 0x30, 0x20);
        run(&mut p);
        assert_eq!(
            p.blocks[0].ops,
            vec![mov(A, imm(1)), exit(r(C), imm(0), 0x30), mov(A, imm(2))]
        );
    }

    #[test]
    fn known_exit_folds() {
        let taken = optimized(vec![exit(imm(1), imm(2), 0x30), mov(A, imm(5))], ret());
        assert_eq!((taken.ops, taken.term), (vec![], Terminator::Jump(0x30)));
        let never = optimized(vec![exit(imm(2), imm(1), 0x30), mov(A, imm(5))], ret());
        assert_eq!(never.ops, vec![mov(A, imm(5))]);
    }

    fn load(dst: Reg) -> Op {
        Op::Load {
            dst,
            base: C,
            offset: 4,
            size: 4,
            signed: false,
        }
    }

    #[test]
    fn repeated_load_is_reused() {
        let b = optimized(vec![load(A), load(B)], ret());
        assert_eq!(b.ops, vec![load(A), mov(B, r(A))]);
    }

    #[test]
    fn loads_reload_after_any_store_or_call() {
        let b = optimized(
            vec![
                load(A),
                Op::Store {
                    src: imm(1),
                    base: C,
                    offset: 8,
                    size: 4,
                },
                load(B),
                Op::Syscall {
                    reads: Vec::new(),
                    writes: Vec::new(),
                },
                load(Reg(3)),
                Op::Simd {
                    op: crate::SimdOp::Add,
                    bits: 32,
                    dst: vec![A],
                    args: vec![imm(0); 8],
                },
                load(Reg(4)),
            ],
            ret(),
        );
        let loads = b
            .ops
            .iter()
            .filter(|op| matches!(op, Op::Load { .. }))
            .count();
        assert_eq!(loads, 4, "{:?}", b.ops);
    }

    #[test]
    fn a_load_into_its_base_is_not_reused() {
        let into_base = Op::Load {
            dst: C,
            base: C,
            offset: 4,
            size: 4,
            signed: false,
        };
        let b = optimized(vec![into_base.clone(), into_base.clone()], ret());
        assert_eq!(b.ops, vec![into_base.clone(), into_base]);
    }

    fn test_loop(test_ops: Vec<Op>, back: u32) -> Program {
        let mut p = bare(vec![
            block(0x10, vec![mov(A, imm(1))], Terminator::Next(0x20)),
            block(0x20, test_ops, branch(r(A), r(B), back, 0x30)),
            block(0x30, Vec::new(), ret()),
        ]);
        p.labels.push((0x20, "test".into()));
        p
    }

    #[test]
    fn loop_test_is_copied_into_its_body() {
        let mut p = test_loop(vec![mov(B, imm(2))], 0x10);
        assert!(duplicate(&mut p));
        assert_eq!(
            p.blocks[0],
            block(
                0x10,
                vec![mov(A, imm(1)), mov(B, imm(2))],
                branch(r(A), r(B), 0x10, 0x30)
            )
        );
        assert_eq!(p.blocks.len(), 3);
    }

    #[test]
    fn large_test_block_is_not_copied() {
        let mut p = test_loop(vec![mov(B, imm(2)); 25], 0x10);
        assert!(!duplicate(&mut p));
    }

    #[test]
    fn copy_needs_a_branch_back() {
        let mut p = test_loop(vec![mov(B, imm(2))], 0x30);
        assert!(!duplicate(&mut p));
    }

    fn rom(ops: Vec<Op>) -> Block {
        let mut p = program(vec![block(0x10, ops, ret())]);
        p.data = vec![1, 2, 3, 4, 0xF0, 0xFF, 0, 0];
        p.rodata = 0x1004..0x1008;
        run(&mut p);
        p.blocks.remove(0)
    }

    fn rom_load(dst: Reg, offset: i32, size: u8, signed: bool) -> Op {
        Op::Load {
            dst,
            base: T,
            offset,
            size,
            signed,
        }
    }

    #[test]
    fn loads_from_rodata_fold() {
        let b = rom(vec![
            mov(T, imm(0x1000)),
            rom_load(A, 4, 4, false),
            rom_load(B, 4, 1, true),
            rom_load(C, 5, 2, false),
        ]);
        assert_eq!(
            b.ops,
            vec![
                mov(A, imm(0xFFF0)),
                mov(B, imm(0xFFFF_FFF0)),
                mov(C, imm(0xFF))
            ]
        );
    }

    #[test]
    fn loads_from_data_or_across_rodata_stay() {
        let b = rom(vec![
            mov(T, imm(0x1000)),
            rom_load(A, 0, 4, false),
            rom_load(B, 6, 4, false),
        ]);
        assert_eq!(
            b.ops
                .iter()
                .filter(|o| matches!(o, Op::Load { .. }))
                .count(),
            2,
            "{:?}",
            b.ops
        );
    }

    #[test]
    fn mask_of_a_narrow_load_goes() {
        let byte = Op::Load {
            dst: A,
            base: C,
            offset: 0,
            size: 1,
            signed: false,
        };
        let b = optimized(
            vec![byte.clone(), bin(BinOp::And, B, r(A), imm(0xFF))],
            ret(),
        );
        assert_eq!(b.ops, vec![byte, mov(B, r(A))]);
    }

    #[test]
    fn narrow_store_skips_its_mask() {
        let store = |src| Op::Store {
            src,
            base: C,
            offset: 0,
            size: 1,
        };
        let b = optimized(
            vec![bin(BinOp::And, T, r(A), imm(0xFF)), store(r(T))],
            ret(),
        );
        assert_eq!(b.ops, vec![store(r(A))]);
    }

    #[test]
    fn a_mask_that_clears_unknown_bits_stays() {
        let b = optimized(vec![bin(BinOp::And, B, r(A), imm(0xFF))], ret());
        assert_eq!(b.ops, vec![bin(BinOp::And, B, r(A), imm(0xFF))]);
    }

    #[test]
    fn link_is_written_after_the_target_is_read() {
        let b = optimized(
            vec![mov(Reg(4), imm(0x40))],
            Terminator::JumpIndirect {
                base: Reg(4),
                offset: 0,
                link: Some((Reg(4), 0x14)),
            },
        );
        assert_eq!(b.ops, vec![mov(Reg(4), imm(0x40))]);
    }
}

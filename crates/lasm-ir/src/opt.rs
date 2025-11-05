use std::collections::HashMap;

use crate::{
    Addr, BinOp, Block, Cond, Op, Program, Reg, Slot, SlotKind, Terminator, Value, WideOp,
};

/// Folds constants, forwards copies and drops writes nothing reads, until nothing changes.
/// Temps are dead at the end of their block; an indirect jump keeps every register alive.
pub fn run(program: &mut Program) {
    loop {
        let mut changed = false;
        for block in &mut program.blocks {
            changed |= coalesce(block, &program.slots);
            changed |= forward(block);
        }
        changed |= sweep(program);
        if !changed {
            break;
        }
    }
}

// `t = x op y; a = t` becomes `a = x op y` when the temp `t` is read nowhere else.
fn coalesce(block: &mut Block, slots: &[Slot]) -> bool {
    let mut changed = false;
    let mut i = 0;
    while i < block.ops.len() {
        if let Op::Mov {
            dst,
            src: Value::Reg(t),
        } = block.ops[i]
            && dst != t
            && slots[t.0 as usize].kind == SlotKind::Temp
            && let Some(j) = definition(block, i, t, dst)
        {
            rename(&mut block.ops[j], t, dst);
            block.ops.remove(i);
            changed = true;
            continue;
        }
        i += 1;
    }
    changed
}

/// The op before `i` that writes temp `t`, if `a` can take its place there.
fn definition(block: &Block, i: usize, t: Reg, a: Reg) -> Option<usize> {
    let j = (0..i).rev().find(|&j| block.ops[j].writes().contains(&t))?;
    let def = &block.ops[j];
    if def.writes().contains(&a) || matches!(def, Op::Syscall { .. }) {
        return None;
    }
    let touches = |op: &Op, r: Reg| op.reads().contains(&r) || op.writes().contains(&r);
    if block.ops[j + 1..i]
        .iter()
        .any(|op| touches(op, a) || op.reads().contains(&t))
    {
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
        Op::Wide { dst, .. } | Op::Float { dst, .. } | Op::Simd { dst, .. } => {
            for d in dst.iter_mut().filter(|d| **d == from) {
                *d = to;
            }
        }
        Op::Store { .. } | Op::Syscall { .. } | Op::Trap(_) | Op::Source(_) => {}
    }
}

fn forward(block: &mut Block) -> bool {
    let before = (block.ops.clone(), block.term.clone());
    let mut known: HashMap<Reg, Value> = HashMap::new();
    for op in &mut block.ops {
        substitute(op, &known);
        fold(op);
        for w in op.writes() {
            known.remove(&w);
            known.retain(|_, v| *v != Value::Reg(w));
        }
        if let Op::Mov { dst, src } = *op
            && src != Value::Reg(dst)
        {
            known.insert(dst, src);
        }
    }
    block
        .ops
        .retain(|op| !matches!(*op, Op::Mov { dst, src: Value::Reg(s) } if dst == s));
    match &mut block.term {
        Terminator::Branch { a, b, .. } => {
            *a = value(*a, &known);
            *b = value(*b, &known);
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
        Op::Bin { a, b, .. } | Op::Set { a, b, .. } => {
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
        Op::Syscall { .. } | Op::Trap(_) | Op::Source(_) => {}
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

/// The slots live on entry to `block` given those live on exit, and which ops are dead.
fn backward(block: &Block, out: Live) -> (Live, Vec<bool>) {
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
    for (i, op) in block.ops.iter().enumerate().rev() {
        let writes = op.writes();
        if removable(op) && !writes.is_empty() && writes.iter().all(|w| !live.has(*w)) {
            dead[i] = true;
            continue;
        }
        for w in writes {
            live.remove(w);
        }
        for r in op.reads() {
            live.add(r);
        }
    }
    (live, dead)
}

fn sweep(program: &mut Program) -> bool {
    let mut registers = Live::default();
    for (n, s) in program.slots.iter().enumerate() {
        if s.kind == SlotKind::Register {
            registers.add(Reg(n as u8));
        }
    }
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
    loop {
        let mut changed = false;
        for i in (0..program.blocks.len()).rev() {
            let (live, _) = backward(&program.blocks[i], live_out(&live_in, i));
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
        let (_, dead) = backward(&program.blocks[i], live_out(&live_in, i));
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

    fn program(blocks: Vec<Block>) -> Program {
        Program {
            arch: Arch::X86_64,
            entry: 0x10,
            data: Vec::new(),
            bss_size: 0,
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
                    op: WideOp::MulU,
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
    fn indirect_jumps_keep_every_register() {
        let b = optimized(vec![mov(A, imm(1)), mov(C, imm(2))], ret());
        assert_eq!(b.ops.len(), 2);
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

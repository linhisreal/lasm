use std::collections::HashMap;

use super::constants::Rom;
use crate::{BinOp, Block, Cond, Op, Reg, Terminator, Value};

// Luau compares a local faster than a constant, so held constants are used only to fold.
pub(crate) fn forward(block: &mut Block, rom: &Rom, mut held: HashMap<Reg, Value>) -> bool {
    let before = (block.ops.clone(), block.term.clone());
    let mut known: HashMap<Reg, Value> = HashMap::new();
    // A repeated load can't trap, since its address already passed, so it becomes a copy.
    let mut loaded: Vec<(Reg, i32, u8, bool, Reg)> = Vec::new();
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
                (Op::Pointer { .. }, Op::Pointer { args, .. }) => args[1] == Value::Imm(0),
                (Op::LoadIf { .. }, Op::Load { .. } | Op::Mov { .. }) => true,
                (
                    Op::StoreIf { .. },
                    Op::Store { .. }
                    | Op::StoreIf {
                        when: Value::Imm(0),
                        ..
                    },
                ) => true,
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
                | Op::StoreIf { .. }
                | Op::Syscall { .. }
                | Op::Interpret { .. }
                | Op::Wide { .. }
                | Op::Float { .. }
                | Op::Simd { .. }
                | Op::Vector { .. }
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
    drop_checked(&mut block.ops);
    block.ops.retain(|op| match *op {
        Op::Mov {
            dst,
            src: Value::Reg(s),
        } => dst != s,
        Op::StoreIf {
            when: Value::Imm(0),
            ..
        } => false,
        _ => true,
    });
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
        Op::Load { base, .. } | Op::Probe { base, .. } => *base = slot(*base, known),
        Op::LoadIf { when, base, .. } => {
            v(when);
            *base = slot(*base, known);
        }
        Op::StoreIf {
            when, src, base, ..
        } => {
            v(when);
            v(src);
            *base = slot(*base, known);
        }
        Op::Store { src, base, .. } => {
            v(src);
            *base = slot(*base, known);
        }
        Op::Wide { args, .. }
        | Op::Float { args, .. }
        | Op::Simd { args, .. }
        | Op::Tag { args, .. }
        | Op::Guard { args, .. }
        | Op::Extended { args, .. }
        | Op::Vector { args, .. } => {
            args.iter_mut().for_each(v);
        }
        Op::Pointer { args, .. } => args.iter_mut().for_each(v),
        Op::Require { value, .. } => v(value),
        Op::Syscall { .. }
        | Op::Interpret { .. }
        | Op::Trap(_)
        | Op::Clock { .. }
        | Op::Random { .. }
        | Op::Source(_) => {}
    }
}

// Once a base passed, it passes at any fixed distance: an offset that brings the upper bits back
// to zero for one distance leaves an address out of range for another, which the access reports.
fn drop_checked(ops: &mut Vec<Op>) {
    let mut passed: Vec<[Value; 5]> = Vec::new();
    let mut required: Vec<(Value, u32, u32)> = Vec::new();
    ops.retain(|op| {
        if let Op::Pointer { args, .. } = op {
            let fixed = matches!(args[3], Value::Imm(0 | u32::MAX));
            let known = |p: &[Value; 5]| p == args || fixed && p[1] == args[1] && p[0] == args[0];
            if fixed && args[1] == Value::Imm(0) || passed.iter().any(known) {
                return false;
            }
            passed.push(*args);
        }
        if let Op::Require {
            value, mask, is, ..
        } = *op
        {
            let met = matches!(value, Value::Imm(n) if n & mask == is);
            if met || required.contains(&(value, mask, is)) {
                return false;
            }
            required.push((value, mask, is));
        }
        let writes = op.writes();
        required.retain(|r| !writes.iter().any(|&w| r.0 == Value::Reg(w)));
        passed.retain(|p| !writes.iter().any(|&w| p.contains(&Value::Reg(w))));
        true
    });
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
        Op::LoadIf {
            when: Value::Imm(0),
            dst,
            ..
        } => Some(Op::Mov {
            dst,
            src: Value::Imm(0),
        }),
        Op::LoadIf {
            when: Value::Imm(_),
            dst,
            base,
            offset,
            size,
            signed,
        } => Some(Op::Load {
            dst,
            base,
            offset,
            size,
            signed,
        }),
        Op::StoreIf {
            when: Value::Imm(1..),
            src,
            base,
            offset,
            size,
        } => Some(Op::Store {
            src,
            base,
            offset,
            size,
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
        BinOp::Clz => a.leading_zeros(),
        BinOp::Ctz => a.trailing_zeros(),
        BinOp::Bswap => a.swap_bytes(),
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

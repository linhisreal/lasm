use std::collections::BTreeMap;

use super::constants::Rom;
use crate::{BinOp, Block, Cond, Op, Reg, Terminator, Value};

pub(crate) type Values = BTreeMap<Reg, Value>;

/// What is known at one point in a block.
struct Facts<'a> {
    rom: &'a Rom<'a>,
    /// Slots that hold another slot's value or a constant, from this block.
    known: Values,
    /// Constants from before the block. Luau compares a local faster than a constant, so these are
    /// used only to fold.
    held: Values,
    /// Loads whose result is still in a slot.
    loaded: Vec<(Place, Reg)>,
    /// The bits a slot may have set.
    bits: BTreeMap<Reg, u32>,
    /// Slots that are another slot and a mask.
    masked: BTreeMap<Reg, (Reg, u32)>,
}

/// A load's base, offset, size and whether it is signed.
type Place = (Reg, i32, u8, bool);

pub(crate) fn forward(block: &mut Block, rom: &Rom, held: Values) -> bool {
    let before = (block.ops.clone(), block.term.clone());
    let mut facts = Facts {
        rom,
        known: Values::new(),
        held,
        loaded: Vec::new(),
        bits: BTreeMap::new(),
        masked: BTreeMap::new(),
    };
    for op in &mut block.ops {
        substitute(op, &facts.known);
        fold(op);
        facts.fold_held(op);
        facts.read_rom(op);
        facts.drop_mask(op);
        facts.step(op);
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
        _ => taken(op) != Some(false),
    });
    if let Some(i) = block.ops.iter().position(|op| taken(op) == Some(true))
        && let Op::Exit { target, .. } = block.ops[i]
    {
        block.ops.truncate(i);
        block.term = Terminator::Jump(target);
    }
    facts.finish(&mut block.term);
    (&block.ops, &block.term) != (&before.0, &before.1)
}

/// Whether an exit is always or never taken, if that is known.
fn taken(op: &Op) -> Option<bool> {
    match *op {
        Op::Exit { cond, a, b, .. } => test(cond, a, b),
        _ => None,
    }
}

impl Facts<'_> {
    fn fold_held(&self, op: &mut Op) {
        if self.held.is_empty() {
            return;
        }
        let mut with = op.clone();
        substitute(&mut with, &self.held);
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
            (Op::Exit { .. }, _) => taken(&with).is_some(),
            _ => false,
        };
        if pays {
            *op = with;
        }
    }

    /// A load from read-only data is a constant.
    fn read_rom(&self, op: &mut Op) {
        if let Op::Load {
            dst,
            base,
            offset,
            size,
            signed,
        } = *op
            && let Some(&Value::Imm(a)) = self.known.get(&base).or_else(|| self.held.get(&base))
            && let Some(v) = (self.rom).read(a.wrapping_add(offset as u32), size, signed)
        {
            *op = Op::Mov {
                dst,
                src: Value::Imm(v),
            };
        }
    }

    /// Drops a mask of bits that are clear already, or that a narrow store leaves out.
    fn drop_mask(&self, op: &mut Op) {
        match op {
            &mut Op::Bin {
                op: BinOp::And,
                dst,
                a: a @ Value::Reg(_),
                b: Value::Imm(m),
            } if self.reach(a) & !m == 0 && self.reach(a) != u32::MAX => {
                *op = Op::Mov { dst, src: a };
            }
            Op::Store {
                src: src @ Value::Reg(_),
                size: size @ (1 | 2),
                ..
            } => {
                if let Some(&(a, m)) = src.reg().and_then(|t| self.masked.get(&t))
                    && m | (u32::MAX << (*size * 8)) == u32::MAX
                {
                    *src = Value::Reg(a);
                }
            }
            _ => {}
        }
    }

    /// The bits `v` may have set.
    fn reach(&self, v: Value) -> u32 {
        match v {
            Value::Reg(r) => self.bits.get(&r).copied().unwrap_or(u32::MAX),
            Value::Imm(i) => i,
        }
    }

    /// Goes past `op`, which becomes a copy if it repeats a load: that can't trap, as its address
    /// already passed.
    fn step(&mut self, op: &mut Op) {
        let bits = match *op {
            Op::Load {
                size: size @ (1 | 2),
                signed: false,
                ..
            } => (1u32 << (size * 8)) - 1,
            Op::Bin {
                op: BinOp::And,
                a,
                b: Value::Imm(m),
                ..
            } => m & self.reach(a),
            Op::Set { .. } => 1,
            Op::Mov { src, .. } => self.reach(src),
            _ => u32::MAX,
        };
        let masked = match *op {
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
            let place = (base, offset, size, signed);
            if let Some(&(_, held)) = self.loaded.iter().find(|l| l.0 == place) {
                *op = Op::Mov {
                    dst,
                    src: Value::Reg(held),
                };
            }
            fresh = (dst != base).then_some((place, dst));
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
            self.loaded.clear();
        }
        for &w in op.writes() {
            self.forget(w);
            if bits != u32::MAX {
                self.bits.insert(w, bits);
            }
            if let Some(m) = masked {
                self.masked.insert(w, m);
            }
        }
        self.loaded.extend(fresh);
        if let Op::Mov { dst, src } = *op
            && src != Value::Reg(dst)
        {
            self.known.insert(dst, src);
        }
    }

    fn forget(&mut self, written: Reg) {
        self.bits.remove(&written);
        self.masked.remove(&written);
        self.masked.retain(|_, (a, _)| *a != written);
        self.known.remove(&written);
        self.known.retain(|_, v| *v != Value::Reg(written));
        self.held.remove(&written);
        (self.loaded).retain(|&((base, ..), held)| base != written && held != written);
    }

    fn finish(&self, term: &mut Terminator) {
        match term {
            Terminator::Branch {
                cond,
                a,
                b,
                target,
                fallthrough,
            } => {
                *a = value(*a, &self.known);
                *b = value(*b, &self.known);
                if let Some(taken) = test(*cond, value(*a, &self.held), value(*b, &self.held)) {
                    *term = Terminator::Jump(if taken { *target } else { *fallthrough });
                }
            }
            Terminator::JumpIndirect { base, .. } => *base = slot(*base, &self.known),
            _ => {}
        }
    }
}

fn value(v: Value, known: &Values) -> Value {
    v.reg().and_then(|r| known.get(&r)).copied().unwrap_or(v)
}

// Where only a slot can go, a copy is forwarded but a constant is not.
fn slot(r: Reg, known: &Values) -> Reg {
    match known.get(&r) {
        Some(Value::Reg(source)) => *source,
        _ => r,
    }
}

fn substitute(op: &mut Op, known: &Values) {
    for v in op.values_mut() {
        *v = value(*v, known);
    }
    if let Some(base) = op.base_mut() {
        *base = slot(*base, known);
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

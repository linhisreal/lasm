use std::fmt::Write;

use lasm_ir::{BinOp, Op, Reg, Terminator, Value};

use crate::branch::reads_after;
use crate::emitter::Emitter;
use crate::names::Helper;

pub(crate) fn step(op: &Op, base: Reg) -> Option<i64> {
    match *op {
        Op::Bin {
            op: op @ (BinOp::Add | BinOp::Sub),
            dst,
            a: Value::Reg(a),
            b: Value::Imm(c),
        } if dst == base && a == base => {
            let c = i64::from(c as i32);
            Some(if op == BinOp::Add { c } else { -c })
        }
        _ => None,
    }
}

pub(crate) fn stored_later(load: &Op, rest: &[Op]) -> bool {
    // A load checked as a store traps at the same address, unless a syscall or exit comes between.
    let Op::Load {
        dst,
        base,
        offset,
        size,
        ..
    } = *load
    else {
        return false;
    };
    if dst == base {
        return false;
    }
    for op in rest {
        match *op {
            Op::Syscall { .. }
            | Op::Interpret { .. }
            | Op::Exit { .. }
            | Op::Trap(_)
            | Op::Require { .. }
            | Op::Tag { .. }
            | Op::Guard { .. }
            | Op::Extended { .. }
            | Op::Vector { .. }
            | Op::LoadIf { .. }
            | Op::StoreIf { .. } => return false,
            Op::Store {
                base: b,
                offset: k,
                size: n,
                ..
            } if b == base
                && offset <= k
                && i64::from(k) + i64::from(n) <= i64::from(offset) + i64::from(size) =>
            {
                return true;
            }
            _ if op.writes().contains(&base) => return false,
            _ => {}
        }
    }
    false
}

impl Emitter {
    pub(crate) fn address_sum(
        &mut self,
        o: &Op,
        rest: &[Op],
        term: &Terminator,
        later: &[Reg],
    ) -> Option<(Reg, String)> {
        // `at` wraps base + offset itself, so a sum read only as the next address needs no wrap.
        let Op::Bin {
            op: op @ (BinOp::Add | BinOp::Sub),
            dst,
            a,
            b,
        } = *o
        else {
            return None;
        };
        let next = rest.iter().find(|o| !matches!(o, Op::Source(_)))?;
        let feeds = match *next {
            Op::Load { base, .. } => base == dst,
            Op::Store { base, src, .. } => base == dst && src != Value::Reg(dst),
            _ => false,
        };
        if !self.temp[dst.0 as usize] || !feeds || reads_after(dst, rest, term, later) != 1 {
            return None;
        }
        let sum = self.bin(op, a, b);
        let sum = sum
            .strip_prefix("bit32.bor(")?
            .strip_suffix(", 0) :: number")?;
        Some((dst, sum.to_string()))
    }

    fn proven(&self, base: Reg, offset: i32, size: u8, store: bool) -> bool {
        self.checked.iter().any(|&(b, k, s, w)| {
            b == base
                && (w || !store)
                && k <= offset
                && i64::from(offset) + i64::from(size) <= i64::from(k) + i64::from(s)
        })
    }

    pub(crate) fn span_guard(&mut self, o: &Op, rest: &[Op]) -> String {
        // If the shared check fails, each access's own check runs in order, so the first fault traps.
        if self.debug || self.faults {
            return String::new();
        }
        let (base, offset, size, store) = match *o {
            Op::Load {
                base, offset, size, ..
            } => (base, offset, size, false),
            Op::Store {
                base, offset, size, ..
            } => (base, offset, size, true),
            _ => return String::new(),
        };
        if (store && self.rodata)
            || o.writes().contains(&base)
            || self.fused.as_ref().is_some_and(|(r, _)| *r == base)
            || self.proven(base, offset, size, store && self.constants)
        {
            return String::new();
        }
        let mut accesses = vec![(base, i64::from(offset), size, store)];
        let mut written = o.writes().to_vec();
        let mut shift = 0;
        for op in rest {
            match *op {
                Op::Source(_) => continue,
                Op::Load {
                    base: b,
                    offset,
                    size,
                    ..
                }
                | Op::Store {
                    base: b,
                    offset,
                    size,
                    ..
                } => {
                    if written.contains(&b) || (self.rodata && matches!(op, Op::Store { .. })) {
                        break;
                    }
                    let moved = if b == base { shift } else { 0 };
                    let store = matches!(op, Op::Store { .. });
                    accesses.push((b, moved + i64::from(offset), size, store));
                }
                Op::Mov { .. } | Op::Bin { .. } | Op::Set { .. } | Op::Select { .. } => {}
                _ => break,
            }
            if let Some(d) = step(op, base) {
                shift += d;
                continue;
            }
            let w = op.writes();
            if w.contains(&base) {
                break;
            }
            written.extend(w);
        }
        while accesses.last().is_some_and(|a| a.0 != base) {
            accesses.pop();
        }
        let own = accesses.iter().filter(|a| a.0 == base);
        let lo = own.clone().map(|a| a.1).min().unwrap_or(0);
        let hi = own.map(|a| a.1 + i64::from(a.2)).max().unwrap_or(0);
        let first = (i64::from(offset), i64::from(offset) + i64::from(size));
        let fits = |k: i64| i32::try_from(k).is_ok();
        if (lo, hi) == first || !accesses.iter().all(|a| fits(a.1)) || !fits(hi - lo) {
            return String::new();
        }
        let mut seen = Vec::new();
        accesses.retain(|a| {
            let new = !seen.contains(a);
            seen.push(*a);
            new
        });
        let name = self.reg(base);
        // The constants at the start of memory make the lowest address of a store higher.
        let stores = self.constants && accesses.iter().any(|a| a.3);
        let test = if stores { "stores" } else { "span" };
        self.uses
            .add(if stores { Helper::Stores } else { Helper::Span });
        let mut guard = format!("if not {test}({name}, {lo}, {}) then", hi - lo);
        for (b, k, n, store) in accesses {
            let b = self.reg(b);
            let (at, helper) = if store && self.constants {
                ("atStore", Helper::AtStore)
            } else {
                ("at", Helper::At)
            };
            self.uses.add(helper);
            let _ = write!(guard, "\n\t\t\t\t\t{at}({b}, {k}, {n})");
        }
        guard.push_str("\n\t\t\t\tend\n\t\t\t\t");
        self.checked
            .push((base, lo as i32, (hi - lo) as u32, stores));
        guard
    }

    pub(crate) fn address(&mut self, base: Reg, offset: i32, size: u8, store: bool) -> String {
        // A store into .rodata must trap, so a range checked for a load proves no store.
        let store = store && (self.rodata || self.constants);
        if let Some((_, sum)) = self.fused.take_if(|(r, _)| *r == base) {
            if store {
                self.uses.add(Helper::AtStore);
                return format!("atStore({sum}, {offset}, {size})");
            }
            self.uses.add(Helper::At);
            return format!("at({sum}, {offset}, {size})");
        }
        let proven = self.proven(base, offset, size, store);
        let name = self.reg(base);
        if proven {
            return match offset {
                0 => name,
                o if o < 0 => self.wrap(format!("{name} - {}", o.unsigned_abs())),
                o => self.wrap(format!("{name} + {o}")),
            };
        }
        self.checked.push((base, offset, size.into(), store));
        if store {
            self.uses.add(Helper::AtStore);
            return format!("atStore({name}, {offset}, {size})");
        }
        self.uses.add(Helper::At);
        format!("at({name}, {offset}, {size})")
    }
}

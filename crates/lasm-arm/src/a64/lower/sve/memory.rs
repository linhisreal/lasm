//! Loads and stores that touch memory only for the lanes that are on.

use lasm_ir::{Access, BinOp, Cond as IrCond, Op, Reg, TagOp, Value};

use super::super::neon::Source;
use super::super::ops::{Lowerer, Words, ZERO, slot};
use super::super::pointers::Signs;
use super::super::pointers::{Index, name};
use super::{FFR, Governor, LONG, PREDICATES, Result, SHORT, every};
use crate::a64::parser::{Extend, Form, Gpr, Modifier, Offset, Operand, Shift};

/// How a load treats lanes it can't read.
#[derive(Clone, Copy, PartialEq, Eq)]
pub(super) enum Fault {
    Traps,
    /// The first lane traps; a later one ends the load and is noted in `ffr`.
    First,
    /// Any lane does that.
    Never,
}

/// A load or store taken apart: `ld3w` is three registers of 4 bytes.
pub(super) struct Transfer {
    load: bool,
    regs: u8,
    /// Bytes in memory.
    size: u8,
    signed: bool,
    fault: Fault,
    /// `ld1rw`: one number for every lane.
    repeats: bool,
    /// `ld1rqw`: these bytes for each part of the register that has as many.
    row: u8,
}

impl Transfer {
    /// Lanes of `size` bytes as they are in memory.
    pub(super) fn whole(load: bool, size: u8) -> Transfer {
        Transfer {
            load,
            regs: 1,
            size,
            signed: false,
            fault: Fault::Traps,
            repeats: false,
            row: LONG,
        }
    }
}

fn transfer(mnemonic: &str) -> Option<Transfer> {
    let (load, rest) = match mnemonic.split_at_checked(2)? {
        ("ld", rest) => (true, rest),
        ("st", rest) => (false, rest),
        _ => return None,
    };
    let mut fault = Fault::Traps;
    let rest = if let Some(rest) = rest.strip_prefix("ff") {
        fault = Fault::First;
        rest
    } else if let Some(rest) = rest.strip_prefix("nf") {
        fault = Fault::Never;
        rest
    } else {
        rest.strip_prefix("nt").unwrap_or(rest)
    };
    let regs = rest.chars().next()?.to_digit(10)? as u8;
    let mut rest = &rest[1..];
    let mut repeats = false;
    let mut row = LONG;
    if let Some(all) = rest.strip_prefix("rq") {
        (rest, row) = (all, SHORT);
    } else if let Some(all) = rest.strip_prefix("ro") {
        rest = all;
    } else if let Some(one) = rest.strip_prefix('r') {
        (rest, repeats) = (one, true);
    }
    let (signed, rest) = match rest.strip_prefix('s') {
        Some(rest) => (true, rest),
        None => (false, rest),
    };
    let size = super::predicate::lanes_per(rest)?;
    Some(Transfer {
        load,
        regs,
        size,
        signed,
        fault,
        repeats,
        row,
    })
}

/// Where lane 0 is, or a register with each lane's address and what to add to it.
pub(super) enum Place {
    Row(Reg, i32),
    Lanes {
        index: Words,
        by: u32,
        /// Whether the index is the low half of a lane, and whether that is signed.
        narrow: bool,
        signed: bool,
        /// Two words.
        base: Words,
        /// Whether each lane is a whole address, with its own tag.
        pointers: bool,
        name: u8,
    },
}

impl Lowerer<'_> {
    pub(super) fn scalable_memory(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        if mnemonic.starts_with("prf") {
            return Ok(true);
        }
        if matches!(mnemonic, "ldr" | "str") {
            self.whole_register(mnemonic == "ldr", ops)?;
            return Ok(true);
        }
        let Some(Operand::Scalables(regs)) = ops.first() else {
            return Ok(false);
        };
        if mnemonic.starts_with("ld1ro") && self.span == SHORT {
            return Err(self.error(format!("`{mnemonic}` needs vectors of 256 bits")));
        }
        let Some(t) = transfer(mnemonic) else {
            return Ok(false);
        };
        self.count(ops, &[3])?;
        if regs.len() != usize::from(t.regs) {
            return Err(self.error_at(0, format!("`{mnemonic}` takes {} registers", t.regs)));
        }
        let Form::Lanes(_, lane) = regs[0].form else {
            return Err(self.error_at(0, "expected lanes such as `z0.s`"));
        };
        if t.size > lane || t.regs > 1 && t.size != lane || t.signed && t.size == lane {
            return Err(self.error_at(0, format!("`{mnemonic}` can't use lanes of this size")));
        }
        let Some(Governor { bits: p, .. }) = self.governor(ops, 1) else {
            return Err(self.error_at(1, "expected a predicate such as `p0/z`"));
        };
        let place = self.place(ops, 2, self.span / lane * t.size)?;
        if t.fault != Fault::Never {
            let lanes = if t.row == SHORT {
                every(lane)
            } else {
                self.every(lane)
            };
            let on = self.bin(BinOp::And, p, Value::Imm(lanes));
            self.check_row(&ops[2], on);
        }
        let regs = regs.clone();
        if t.repeats {
            let Place::Row(base, offset) = place else {
                return Err(self.error_at(2, "expected an address such as `[x0, #8]`"));
            };
            let on = self.bin(BinOp::And, p, Value::Imm(self.every(lane)));
            let x = self.loaded(on, base, offset, &t, lane);
            let words = self.replicate(&x, lane, self.span);
            let words = self.merged(p, lane, &words, &self.nothing());
            self.put(regs[0], &words);
        } else if t.fault != Fault::Traps {
            let base = match &ops[2] {
                Operand::Mem { base, .. } => *base,
                _ => Gpr { n: 0, wide: true },
            };
            let words = self.load_while_it_works(p, lane, &t, &place, base);
            self.put(regs[0], &words);
        } else if t.row < self.span {
            let vector = std::mem::replace(&mut self.span, t.row);
            let words = self.load_row(p, lane, &t, &place, 0);
            self.span = vector;
            self.put(regs[0], &words.repeat(usize::from(vector / t.row)));
        } else if t.load {
            let mut all = Vec::new();
            for r in 0..t.regs {
                all.push(self.load_row(p, lane, &t, &place, r));
            }
            for (d, words) in regs.iter().zip(&all) {
                self.put(*d, words);
            }
        } else {
            for (r, v) in regs.iter().enumerate() {
                self.store_row(p, lane, &t, &place, r as u8, &self.all(*v));
            }
        }
        Ok(true)
    }

    // `ldr` and `str` of a whole vector or predicate register.
    fn whole_register(&mut self, load: bool, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let (regs, size) = match &ops[0] {
            Operand::Predicate(p) => {
                let p = Value::Reg(Reg(PREDICATES + u16::from(p.n)));
                (vec![p], self.span / 8)
            }
            _ => (self.all(self.zreg(ops, 0)?), 4),
        };
        let Place::Row(base, offset) = self.place(ops, 1, regs.len() as u8 * size)? else {
            return Err(self.error_at(1, "expected an address such as `[x0]`"));
        };
        self.check_row(&ops[1], Value::Imm(1));
        for (w, &at) in regs.iter().enumerate() {
            let offset = offset.wrapping_add(4 * w as i32);
            let Value::Reg(dst) = at else { unreachable!() };
            self.push(if load {
                Op::Load {
                    dst,
                    base,
                    offset,
                    size,
                    signed: false,
                }
            } else {
                Op::Store {
                    src: at,
                    base,
                    offset,
                    size,
                }
            });
        }
        Ok(())
    }

    /// `row` is how many bytes `mul vl` counts.
    pub(super) fn place(&mut self, ops: &[Operand], i: usize, row: u8) -> Result<Place> {
        match ops.get(i) {
            Some(Operand::Mem {
                base,
                offset: Offset::Lanes(index, modifier),
                ..
            }) => {
                let base = slot(*base)
                    .ok_or_else(|| self.error_at(i, "the zero register cannot be a base"))?;
                let signed = matches!(modifier, Some(Modifier::Extend(Extend::Sxtw, _)));
                let by = match modifier {
                    None => 0,
                    Some(Modifier::Shift(Shift::Lsl, by) | Modifier::Extend(_, by)) => *by,
                    Some(_) => return Err(self.error_at(i, "expected `lsl`, `uxtw` or `sxtw`")),
                };
                self.access = Some(Access {
                    base: Some(base),
                    index: None,
                    offset: 0,
                });
                Ok(Place::Lanes {
                    index: self.all(*index),
                    by: by.into(),
                    narrow: matches!(modifier, Some(Modifier::Extend(..))),
                    signed,
                    base: vec![Value::Reg(base), Value::Reg(Reg(base.0 + 1))],
                    pointers: false,
                    name: index.n,
                })
            }
            Some(Operand::Scattered(base, offset)) => {
                let by = match offset {
                    Offset::Imm(n) => vec![Value::Imm(*n as u32), Value::Imm((*n >> 32) as u32)],
                    Offset::Reg(g, None) => self.read_as(*g, true),
                    _ => return Err(self.error_at(i, "expected an address such as `[z0.d, #8]`")),
                };
                Ok(Place::Lanes {
                    index: self.all(*base),
                    by: 0,
                    narrow: false,
                    signed: false,
                    base: by,
                    pointers: true,
                    name: base.n,
                })
            }
            Some(Operand::Mem { base, offset, pre }) => {
                let offset = match offset {
                    Offset::Vectors(n) => Offset::Imm(n * i64::from(row)),
                    offset => offset.clone(),
                };
                let mem = Operand::Mem {
                    base: *base,
                    offset,
                    pre: *pre,
                };
                let (base, offset, writeback) = self.address(&[mem], 0)?;
                if writeback.is_some() {
                    return Err(self.error_at(i, "this load or store can't update its base"));
                }
                Ok(Place::Row(base, offset))
            }
            _ => Err(self.error_at(i, "expected an address such as `[x0]`")),
        }
    }

    /// The address of number `n` of a row, or of lane `n`.
    fn spot(&mut self, place: &Place, lane: u8, size: u8, n: u8) -> (Reg, i32) {
        match place {
            Place::Row(base, offset) => {
                (*base, offset.wrapping_add(i32::from(n) * i32::from(size)))
            }
            Place::Lanes {
                index, by, base, ..
            } => {
                let i = index[usize::from(n * (lane / 4))];
                let i = self.bin(BinOp::Sll, i, Value::Imm(*by));
                let sum = self.bin(BinOp::Add, i, base[0]);
                let at = self.temp();
                self.mov(at, sum);
                (at, 0)
            }
        }
    }

    /// Checks the base every lane shares where `when` isn't zero.
    pub(super) fn check_row(&mut self, op: &Operand, when: Value) {
        let Operand::Mem { base, offset, .. } = op else {
            return;
        };
        if self.program.signs != Signs::Pointers || matches!(offset, Offset::Lanes(..)) {
            return;
        }
        let index = match offset {
            Offset::Reg(g, modifier) => self.added(*g, *modifier),
            _ => Index::number(0),
        };
        let x = self.read_as(*base, true);
        let high = self.high_when(when, x[1]);
        let index = Index {
            high: self.high_when(when, index.high),
            ..index
        };
        self.check_address(&name(*base), [x[0], high], index);
    }

    /// What lane `n` adds to the base, for the check of its address.
    fn lane_index(&mut self, place: &Place, lane: u8, n: u8) -> Option<([Value; 2], Index, u8)> {
        let Place::Lanes {
            index,
            by,
            narrow,
            signed,
            base,
            name,
            ..
        } = place
        else {
            return None;
        };
        if self.program.signs != Signs::Pointers {
            return None;
        }
        let at = usize::from(n * (lane / 4));
        let low = index[at];
        let high = if *signed {
            self.bin(BinOp::Sra, low, Value::Imm(31))
        } else if lane == 8 && !*narrow {
            index[at + 1]
        } else {
            ZERO
        };
        Some(([base[0], base[1]], Index { low, high, by: *by }, *name))
    }

    /// Checks lane `n`'s own address where `on` isn't zero.
    fn check_lane(&mut self, place: &Place, lane: u8, n: u8, on: Value) {
        let mark = self.mark();
        if let Some((base, index, name)) = self.lane_index(place, lane, n) {
            let high = self.high_when(on, base[1]);
            let index = Index {
                high: self.high_when(on, index.high),
                ..index
            };
            self.check_address(&format!("z{name}"), [base[0], high], index);
        }
        self.release(mark);
    }

    /// The upper word of the address in lane `n`, whose tag the memory has to have.
    fn lane_tag(&mut self, place: &Place, lane: u8, n: u8) -> Option<Value> {
        let Place::Lanes {
            index,
            base,
            pointers: true,
            ..
        } = place
        else {
            return None;
        };
        if !self.program.tagged {
            return None;
        }
        let at = usize::from(n * (lane / 4));
        let high = if lane == 8 { index[at + 1] } else { ZERO };
        Some(self.add(&[index[at], high], base)[1])
    }

    /// Checks the tag of lane `n`'s own address where `when` isn't zero.
    fn check_lane_tag(
        &mut self,
        high: Option<Value>,
        when: Value,
        (base, offset): (Reg, i32),
        size: u8,
    ) {
        let Some(high) = high else {
            return;
        };
        let bytes = self.select((IrCond::Ne, when, ZERO), Value::Imm(size.into()), ZERO);
        self.push(Op::Tag {
            op: TagOp::Check,
            dst: Vec::new(),
            args: vec![Value::Reg(base), Value::Imm(offset as u32), high, bytes],
        });
    }

    // A lane read from memory where `when` isn't zero.
    fn loaded(&mut self, when: Value, base: Reg, offset: i32, t: &Transfer, lane: u8) -> Words {
        let mut words = Words::new();
        for w in 0..t.size.div_ceil(4) {
            let dst = self.temp();
            self.push(Op::LoadIf {
                when,
                dst,
                base,
                offset: offset.wrapping_add(4 * i32::from(w)),
                size: t.size.min(4),
                signed: t.signed && t.size < 4,
            });
            words.push(Value::Reg(dst));
        }
        if t.signed && lane == 8 && words.len() == 1 {
            words.push(self.bin(BinOp::Sra, words[0], Value::Imm(31)));
        }
        words.resize(words.len().max(usize::from(lane / 4)), ZERO);
        words
    }

    /// For lanes that sit in memory as they do in a register, four bytes at a time: a word's
    /// predicate bits if some but not all are on, and whether all are.
    fn word_bits(&mut self, p: Value, lane: u8, w: u8) -> (Value, Value) {
        let mask = every(lane) & 15;
        let bits = Value::Imm(mask << (4 * w));
        let on = self.bin(BinOp::And, p, bits);
        let all = self.set(IrCond::Eq, on, bits);
        let some = self.select((IrCond::Ne, all, ZERO), ZERO, on);
        (some, all)
    }

    pub(super) fn load_row(
        &mut self,
        p: Value,
        lane: u8,
        t: &Transfer,
        place: &Place,
        r: u8,
    ) -> Words {
        if let (Place::Row(base, offset), true) = (place, lane == t.size && lane < 4 && t.regs == 1)
        {
            return self.build(self.shape(4), |s, w| {
                let at = offset.wrapping_add(4 * i32::from(w));
                let (some, all) = s.word_bits(p, lane, w);
                let word = Transfer { size: 4, ..*t };
                let mut r = s.loaded(all, *base, at, &word, 4)[0];
                for k in 0..4 / lane {
                    let bit = Value::Imm(1 << (4 * w + k * lane));
                    let on = s.bin(BinOp::And, some, bit);
                    let x = s.loaded(on, *base, at + i32::from(k * lane), t, lane)[0];
                    let up = s.bin(BinOp::Sll, x, Value::Imm(8 * u32::from(k * lane)));
                    r = s.bin(BinOp::Or, r, up);
                }
                vec![r]
            });
        }
        self.build(self.shape(lane), |s, k| {
            let on = s.bin(BinOp::And, p, Value::Imm(1 << (k * lane)));
            s.check_lane(place, lane, k, on);
            let (base, offset) = s.spot(place, lane, t.size, k * t.regs + r);
            let high = s.lane_tag(place, lane, k);
            s.check_lane_tag(high, on, (base, offset), t.size);
            s.loaded(on, base, offset, t, lane)
        })
    }

    fn load_while_it_works(
        &mut self,
        p: Value,
        lane: u8,
        t: &Transfer,
        place: &Place,
        base: Gpr,
    ) -> Words {
        let [seen, failed, kept] = std::array::from_fn(|_| self.temp());
        self.mov(seen, Value::Imm((t.fault == Fault::Never).into()));
        self.mov(failed, ZERO);
        self.mov(kept, Value::Reg(Reg(FFR)));
        // A fixed distance from the base can't bring its upper bits back to zero.
        let row = match place {
            Place::Row(..) if self.program.signs == Signs::Pointers && t.fault == Fault::Never => {
                let x = self.read_as(base, true);
                Some(self.strays([x[0], x[1]], Index::number(0)))
            }
            _ => None,
        };
        let words = self.build(self.shape(lane), |s, k| {
            let at = u32::from(k * lane);
            let on = s.bin(BinOp::Srl, p, Value::Imm(at));
            let on = s.bin(BinOp::And, on, Value::Imm(1));
            let (base, offset) = s.spot(place, lane, t.size, k);
            let probe = s.temp();
            s.push(Op::Probe {
                dst: probe,
                base,
                offset,
                size: t.size,
            });
            let high = s.lane_tag(place, lane, k);
            if let Some(high) = high {
                let same = s.temp();
                s.push(Op::Tag {
                    op: TagOp::Match,
                    dst: vec![same],
                    args: vec![
                        Value::Reg(base),
                        Value::Imm(offset as u32),
                        high,
                        Value::Imm(t.size.into()),
                    ],
                });
                let both = s.bin(BinOp::And, Value::Reg(probe), Value::Reg(same));
                s.mov(probe, both);
            }
            let missing = s.bin(BinOp::Xor, Value::Reg(probe), Value::Imm(1));
            if t.fault == Fault::First {
                let first = s.select((IrCond::Eq, Value::Reg(seen), ZERO), on, ZERO);
                s.check_lane(place, lane, k, first);
            }
            let strays = match (s.lane_index(place, lane, k), row) {
                (Some((base, index, _)), _) => s.strays(base, index),
                (None, Some(strays)) => strays,
                _ => ZERO,
            };
            let missing = s.bin(BinOp::Or, missing, strays);
            let quiet = s.bin(BinOp::And, on, Value::Reg(seen));
            let fails = s.bin(BinOp::And, quiet, missing);
            let fails = s.bin(BinOp::Or, Value::Reg(failed), fails);
            s.mov(failed, fails);
            let before = s.bin(BinOp::And, Value::Reg(kept), Value::Imm((1 << at) - 1));
            let left = s.select((IrCond::Ne, fails, ZERO), before, Value::Reg(kept));
            s.mov(kept, left);
            let any = s.bin(BinOp::Or, Value::Reg(seen), on);
            s.mov(seen, any);
            let works = s.bin(BinOp::Xor, fails, Value::Imm(1));
            let works = s.bin(BinOp::And, works, on);
            s.check_lane_tag(high, works, (base, offset), t.size);
            s.loaded(works, base, offset, t, lane)
        });
        self.mov(Reg(FFR), Value::Reg(kept));
        words
    }

    pub(super) fn store_row(
        &mut self,
        p: Value,
        lane: u8,
        t: &Transfer,
        place: &Place,
        r: u8,
        words: &[Value],
    ) {
        let store = |s: &mut Self, when, src, base, offset, size| {
            s.push(Op::StoreIf {
                when,
                src,
                base,
                offset,
                size,
            });
        };
        if let (Place::Row(base, offset), true) = (place, lane == t.size && lane < 4 && t.regs == 1)
        {
            for w in 0..self.span / 4 {
                let mark = self.mark();
                let at = offset.wrapping_add(4 * i32::from(w));
                let (some, all) = self.word_bits(p, lane, w);
                let word = words[usize::from(w)];
                store(self, all, word, *base, at, 4);
                for k in 0..4 / lane {
                    let on = self.bin(BinOp::And, some, Value::Imm(1 << (4 * w + k * lane)));
                    let x = self.bin(BinOp::Srl, word, Value::Imm(8 * u32::from(k * lane)));
                    store(self, on, x, *base, at + i32::from(k * lane), lane);
                }
                self.release(mark);
            }
            return;
        }
        let from = Source::Lanes(words.to_vec());
        for k in 0..self.span / lane {
            let mark = self.mark();
            let on = self.bin(BinOp::And, p, Value::Imm(1 << (k * lane)));
            let x = self.lane(&from, lane, k, false);
            self.check_lane(place, lane, k, on);
            let (base, offset) = self.spot(place, lane, t.size, k * t.regs + r);
            let high = self.lane_tag(place, lane, k);
            self.check_lane_tag(high, on, (base, offset), t.size);
            for w in 0..t.size.div_ceil(4) {
                let at = offset.wrapping_add(4 * i32::from(w));
                store(self, on, x[usize::from(w)], base, at, t.size.min(4));
            }
            self.release(mark);
        }
    }
}

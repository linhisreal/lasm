//! SME2: instructions on groups of vectors, on rows of `za` and on `zt0`. Most do what an SVE
//! instruction does once for each vector, so they run that with its result caught.

use lasm_ir::{BinOp, Cond as IrCond, Reg, Value};

use super::super::neon::Source;
use super::super::ops::{Lowerer, Words, ZERO};
use super::super::saturate::Keep;
use super::super::{FIRST_TEMP, LAST_TEMP};
use super::matrix::hidden;
use super::memory::{Place, Transfer};
use super::{ALWAYS, MORE_TEMPS, Result, SHORT, every};
use crate::a64::parser::{
    Counter, CounterUse, Form, Operand, Preg, Shift, Slice, Table, Tile, Use, Vreg,
};
use crate::encode::scalable::encode;

/// The bytes of `zt0`, which sits after `za`.
pub(super) const ZT0: u32 = 64;

fn group(o: &Operand) -> &[Vreg] {
    match o {
        Operand::Scalable(v) => std::slice::from_ref(v),
        Operand::Scalables(all) => all,
        _ => &[],
    }
}

/// Register `r` of a list; anything else is the same for every one.
fn member(o: &Operand, r: usize) -> Operand {
    match o {
        Operand::Scalables(all) => Operand::Scalable(all[r]),
        o => o.clone(),
    }
}

pub(super) fn is_several(mnemonic: &str, ops: &[Operand]) -> bool {
    let moves = ["ld", "st"].iter().any(|p| mnemonic.starts_with(p));
    let narrows = mnemonic.contains("cvt") || mnemonic.contains("shr");
    let own = |o: &Operand| match o {
        Operand::Tile(Tile { slice: Some(s), .. }) => s.of_array() || s.count > 1,
        Operand::Counter(_) | Operand::Predicates(_) | Operand::Table(_) | Operand::Part(..) => {
            true
        }
        _ => false,
    };
    matches!(mnemonic, "movaz" | "pmov")
        || ops.iter().any(own)
        || match ops {
            [Operand::Scalables(_), ..] => !moves,
            [Operand::Scalable(_), Operand::Scalables(_), ..] => narrows,
            _ => false,
        }
}

impl Lowerer<'_> {
    pub(super) fn several(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        if !is_several(mnemonic, ops) {
            return Ok(false);
        }
        if encode(mnemonic, ops).is_none() {
            return Err(self.error(format!("`{mnemonic}` does not take these operands")));
        }
        match (mnemonic, ops) {
            ("zero", [Operand::Table(_)]) => {
                let base = self.za_base();
                for at in (0..ZT0).step_by(self.span.into()) {
                    self.write_row(base, (self.zt0() + at) as i32, &self.nothing());
                }
            }
            ("ldr" | "str", [Operand::Table(_), _]) => {
                let Place::Row(place, offset) = self.place(ops, 1, 64)? else {
                    return Err(self.error_at(1, "expected an address such as `[x0]`"));
                };
                self.check_row(&ops[1], Value::Imm(1));
                let table = self.za_base();
                for at in (0..ZT0 as i32).step_by(self.span.into()) {
                    let mark = self.mark();
                    let ours = (table, self.zt0() as i32 + at);
                    let theirs = (place, offset.wrapping_add(at));
                    let (from, to) = if mnemonic == "ldr" {
                        (theirs, ours)
                    } else {
                        (ours, theirs)
                    };
                    let words = self.read_row(from.0, from.1);
                    self.write_row(to.0, to.1, &words);
                    self.release(mark);
                }
            }
            ("movt", [Operand::Reg(d), Operand::Table(Table::At(at))]) => {
                let base = self.za_base();
                let x = self.load_lane(base, self.zt0() as i32 + i32::from(*at), 8);
                self.write(*d, &x);
            }
            ("movt", [Operand::Table(Table::At(at)), Operand::Reg(n)]) => {
                let base = self.za_base();
                let x = self.read_as(*n, true);
                self.store_lane(base, self.zt0() as i32 + i32::from(*at), 8, &x);
            }
            ("luti2" | "luti4", [d, _, Operand::Part(n, part)]) => {
                let bits = if mnemonic == "luti2" { 2 } else { 4 };
                let d = group(d);
                let found = self.looked_up(d, bits, *n, *part);
                self.put_all(d, &found);
            }
            (
                "zero",
                [
                    Operand::Tile(Tile {
                        slice: Some(slice), ..
                    }),
                ],
            ) => {
                let groups = slice.groups.max(1);
                let base = self.array_rows(slice, groups);
                for r in 0..groups * slice.count {
                    let (r, i) = (r / slice.count, r % slice.count);
                    self.write_row(
                        base,
                        self.row_at(r * (self.span / groups) + i),
                        &self.nothing(),
                    );
                }
            }
            ("mov" | "mova" | "movaz", [d, Operand::Tile(tile)]) => {
                self.read_storage(group(d), tile, mnemonic == "movaz")?
            }
            ("mov" | "mova", [Operand::Tile(tile), n]) => {
                let regs = group(n);
                self.enough_slices(tile)?;
                match &tile.slice {
                    Some(slice) if slice.of_array() => {
                        let base = self.array_rows(slice, regs.len() as u8);
                        for (r, v) in regs.iter().enumerate() {
                            self.write_row(
                                base,
                                self.row_at(r as u8 * (self.span / regs.len() as u8)),
                                &self.all(*v),
                            );
                        }
                    }
                    _ => {
                        for (r, v) in regs.iter().enumerate() {
                            let mark = self.mark();
                            self.write_slice(&nth_slice(tile, r), 0, &self.all(*v))?;
                            self.release(mark);
                        }
                    }
                }
            }
            (_, [Operand::Tile(tile), ..]) => self.on_array(mnemonic, tile, ops)?,
            _ if self.by_counters(mnemonic, ops)? => {}
            (_, [Operand::Scalables(d), rest @ ..]) => {
                if let Some(found) = self.mixed_lists(mnemonic, d, ops)? {
                    self.put_all(d, &found);
                    return Ok(true);
                }
                // A register that others are worked out from is written after them.
                let read = |r: usize| {
                    (0..d.len()).any(|k| {
                        k != r
                            && rest.iter().any(|o| {
                                group(&member(o, k)).first().is_some_and(|v| v.n == d[r].n)
                            })
                    })
                };
                let (last, first): (Vec<_>, Vec<_>) = (0..d.len()).partition(|&r| read(r));
                for r in first {
                    let mark = self.mark();
                    let words = self.on_member(mnemonic, ops, r)?;
                    self.put(d[r], &words);
                    self.release(mark);
                }
                let mut found = Vec::new();
                for &r in &last {
                    found.push(self.on_member(mnemonic, ops, r)?);
                }
                for (r, words) in last.into_iter().zip(found) {
                    self.put(d[r], &words);
                }
            }
            (_, [Operand::Scalable(d), Operand::Scalables(n), ..]) => {
                let words = self.packed_lists(mnemonic, n, ops)?;
                self.put(*d, &words);
            }
            _ => return Ok(false),
        }
        Ok(true)
    }

    /// Where `zt0` is after the start of `za`.
    fn zt0(&self) -> u32 {
        hidden(self.span.into()) - ZT0
    }

    fn put_all(&mut self, d: &[Vreg], words: &[Words]) {
        for (d, words) in d.iter().zip(words) {
            self.put(*d, words);
        }
    }

    /// What `f` gives, in temps that an instruction can name as a register.
    fn held(&mut self, lane: u8, f: impl FnOnce(&mut Self) -> Words) -> Vreg {
        let words = u16::from(self.span / 4);
        while !(self.mark() - FIRST_TEMP).is_multiple_of(4)
            || (LAST_TEMP - words + 1..MORE_TEMPS).contains(&self.mark())
        {
            self.temp();
        }
        let n = 32 + ((self.mark() - FIRST_TEMP) / 4) as u8;
        self.settled(words.into(), f);
        let form = Form::Lanes(SHORT / lane, lane);
        Vreg { n, form }
    }

    /// What an instruction on single vectors would write to its first operand.
    fn single(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<Words> {
        let mut done = Ok(false);
        let words = self.settled(usize::from(self.span / 4), |s| {
            let outer = s.kept.replace(Vec::new());
            done = s.any_lanes(mnemonic, ops);
            let mut words = std::mem::replace(&mut s.kept, outer).unwrap_or_default();
            words.resize(usize::from(s.span / 4), ZERO);
            words
        });
        match done? {
            true => Ok(words),
            false => Err(self.error(format!("`{mnemonic}` with these operands is not supported"))),
        }
    }

    /// The address of the first row `za.s[w8, 1, vgx2]` names. Each of the `groups` starts at the
    /// same row of its own part of `za`.
    fn array_rows(&mut self, slice: &Slice, groups: u8) -> Reg {
        let index = self.read(slice.index)[0];
        let k = self.bin(BinOp::Add, index, Value::Imm(slice.offset.into()));
        let kept = u32::from(self.span / groups - 1) & !u32::from(slice.count - 1);
        let k = self.bin(BinOp::And, k, Value::Imm(kept));
        let k = self.shift_const(Shift::Lsl, &[k], self.span.ilog2())[0];
        let at = self.bin(BinOp::Add, k, Value::Imm(self.za()));
        let base = self.temp();
        self.mov(base, at);
        base
    }

    fn enough_slices(&self, tile: &Tile) -> Result<()> {
        match tile.slice {
            Some(s) if !s.of_array() && s.count > self.span / tile.lane.max(1) => {
                Err(self.error("four slices of 64-bit lanes need vectors of 256 bits"))
            }
            _ => Ok(()),
        }
    }

    // `mov` from rows or slices of `za`, and `movaz`, which leaves zeros there.
    fn read_storage(&mut self, d: &[Vreg], tile: &Tile, clears: bool) -> Result<()> {
        self.enough_slices(tile)?;
        let words = usize::from(self.span / 4);
        let mut found = Vec::new();
        match &tile.slice {
            Some(slice) if slice.of_array() => {
                let base = self.array_rows(slice, d.len() as u8);
                for r in 0..d.len() {
                    let at = self.row_at(r as u8 * (self.span / d.len() as u8));
                    found.push(self.settled(words, |s| s.read_row(base, at)));
                    if clears {
                        self.write_row(base, at, &self.nothing());
                    }
                }
            }
            _ => {
                for r in 0..d.len() {
                    let slice = nth_slice(tile, r);
                    let mut done = Ok(());
                    found.push(self.settled(words, |s| {
                        s.read_slice(&slice, 1).unwrap_or_else(|e| {
                            done = Err(e);
                            Words::new()
                        })
                    }));
                    done?;
                    if clears {
                        let mark = self.mark();
                        self.write_slice(&slice, 1, &self.nothing())?;
                        self.release(mark);
                    }
                }
            }
        }
        self.put_all(d, &found);
        Ok(())
    }

    // Arithmetic whose results are rows of `za`.
    fn on_array(&mut self, mnemonic: &str, tile: &Tile, ops: &[Operand]) -> Result<()> {
        let Some(slice) = &tile.slice else {
            return Err(self.error_at(0, "expected rows such as `za.s[w8, 0]`"));
        };
        let (lane, groups) = (tile.lane, group(&ops[1]).len() as u8);
        let base = self.array_rows(slice, groups);
        let float = mnemonic.starts_with('f') || mnemonic.starts_with("bf");
        let outer = std::mem::replace(&mut self.one_nan, float);
        for r in 0..groups {
            for i in 0..slice.count {
                let mark = self.mark();
                let at = self.row_at(r * (self.span / groups) + i);
                let from: Vec<Operand> = (ops[1..].iter())
                    .map(|o| member(o, usize::from(r)))
                    .collect();
                let words = if let ("add" | "sub", [n, m]) = (mnemonic, &from[..]) {
                    self.single(mnemonic, &[n.clone(), n.clone(), m.clone()])?
                } else {
                    let old = Operand::Scalable(self.held(lane, |s| s.read_row(base, at)));
                    if let [m] = &from[..] {
                        self.single(mnemonic, &[old.clone(), old, m.clone()])?
                    } else if mnemonic.ends_with("ll") {
                        let ops = [&[old], &from[..]].concat();
                        self.settled_or(|s| s.quarter_products(mnemonic, &ops, i))?
                    } else if slice.count == 2 {
                        let half = if i == 0 { 'b' } else { 't' };
                        self.single(&format!("{mnemonic}{half}"), &[&[old], &from[..]].concat())?
                    } else if let Some((signs, _)) = mnemonic.split_once("vdot") {
                        let n = self.turned(group(&ops[1]), r);
                        let ops = [old, Operand::Scalable(n), from[1].clone()];
                        self.single(&format!("{signs}dot"), &ops)?
                    } else {
                        self.single(mnemonic, &[&[old], &from[..]].concat())?
                    }
                };
                self.write_row(base, at, &words);
                self.release(mark);
            }
        }
        self.one_nan = outer;
        Ok(())
    }

    fn settled_or(&mut self, f: impl FnOnce(&mut Self) -> Result<Words>) -> Result<Words> {
        let mut done = Ok(());
        let words = self.settled(usize::from(self.span / 4), |s| {
            f(s).unwrap_or_else(|e| {
                done = Err(e);
                Words::new()
            })
        });
        done.map(|()| words)
    }

    /// Lane `r` of each group of lanes in every register, side by side.
    fn turned(&mut self, regs: &[Vreg], r: u8) -> Vreg {
        let Form::Lanes(_, lane) = regs[0].form else {
            unreachable!()
        };
        let from: Vec<Source> = (regs.iter()).map(|v| Source::Lanes(self.all(*v))).collect();
        let count = regs.len() as u8;
        self.held(lane, |s| {
            s.build(s.shape(lane), |s, k| {
                let from = &from[usize::from(k % count)];
                s.lane(from, lane, k / count * count + r, false)
            })
        })
    }

    // `smlall`: row `i` of four takes the products of lane `i` in each group of four.
    fn quarter_products(&mut self, name: &str, ops: &[Operand], i: u8) -> Result<Words> {
        let (signs, minus) = match name.split_once("mlall") {
            Some((signs, _)) => (signs, false),
            None => (name.trim_end_matches("mlsll"), true),
        };
        let (one, two) = (signs.starts_with('s'), matches!(signs, "s" | "us"));
        let lane = self.zlane(ops, 0)?;
        let from = lane / 4;
        let sum = self.source(ops, 0, lane)?;
        let a = self.source(ops, 1, from)?;
        let (b, index) = self.grouped(ops, 2, from)?;
        Ok(self.build(self.shape(lane), |s, k| {
            let x = s.lane(&a, from, 4 * k + i, one)[0];
            // An index counts from the start of each 128 bits.
            let at = index.map_or(4 * k + i, |n| k / (SHORT / lane) * (SHORT / from) + n);
            let y = s.lane(&b, from, at, two)[0];
            let old = s.lane(&sum, lane, k, false);
            let p = s.bin(BinOp::Mul, x, y);
            let p = s.extend(&[p], 4, one || two, old.len());
            if minus {
                s.sub(&old, &p)
            } else {
                s.add(&old, &p)
            }
        }))
    }

    // Lanes of `count` registers, by their place in all of them.
    fn spread_over(
        &mut self,
        count: usize,
        lane: u8,
        mut f: impl FnMut(&mut Self, u8) -> Words,
    ) -> Vec<Words> {
        (0..count as u8)
            .map(|r| {
                self.settled(usize::from(self.span / 4), |s| {
                    let per = s.span / lane;
                    s.build(s.shape(lane), |s, k| f(s, r * per + k))
                })
            })
            .collect()
    }

    fn on_member(&mut self, mnemonic: &str, ops: &[Operand], r: usize) -> Result<Words> {
        let mut ops: Vec<Operand> = ops.iter().map(|o| member(o, r)).collect();
        if mnemonic.contains("cvt") {
            ops.insert(1, Operand::Predicate(ALWAYS));
        }
        self.single(mnemonic, &ops)
    }

    // Instructions that move lanes from one register to another.
    fn mixed_lists(
        &mut self,
        mnemonic: &str,
        d: &[Vreg],
        ops: &[Operand],
    ) -> Result<Option<Vec<Words>>> {
        let Form::Lanes(_, lane) = d[0].form else {
            return Err(self.error_at(0, "expected lanes such as `{z0.s, z1.s}`"));
        };
        let from: Vec<Source> = (ops[1..].iter().flat_map(group))
            .map(|v| Source::Lanes(self.all(*v)))
            .collect();
        let count = from.len() as u8;
        let (vector, per) = (self.span, self.span / lane);
        let every_lane = |k: u8, lane: u8| {
            let per = vector / lane;
            (usize::from(k / per), k % per)
        };
        Ok(Some(match mnemonic {
            "zip" | "uzp" => {
                if per < count {
                    let message = format!(
                        "`{mnemonic}` on whole vectors needs vectors of {} bits",
                        u32::from(count) * 128
                    );
                    return Err(self.error(message));
                }
                self.spread_over(d.len(), lane, |s, k| {
                    let (r, k) = if mnemonic == "zip" {
                        (usize::from(k % count), k / count)
                    } else {
                        let (r, k) = every_lane(k, lane);
                        every_lane(count * k + r as u8, lane)
                    };
                    s.lane(&from[r], lane, k, false)
                })
            }
            "sunpk" | "uunpk" => {
                let signed = mnemonic == "sunpk";
                self.spread_over(d.len(), lane, |s, k| {
                    let (r, k) = every_lane(k, lane / 2);
                    let x = s.lane(&from[r], lane / 2, k, signed);
                    s.extend(&x, lane / 2, signed, usize::from(lane / 4).max(1))
                })
            }
            "fcvt" | "fcvtl" => self.spread_over(d.len(), lane, |s, k| {
                let at = if mnemonic == "fcvtl" {
                    let (r, k) = every_lane(k, lane);
                    2 * k + r as u8
                } else {
                    k
                };
                let x = s.lane(&from[0], lane / 2, at, false);
                s.converted("fcvt", &x, lane / 2, lane)
            }),
            _ => return Ok(None),
        }))
    }

    // Two or four registers into the lanes of one: side by side, or with an `n`, in turn.
    fn packed_lists(&mut self, mnemonic: &str, n: &[Vreg], ops: &[Operand]) -> Result<Words> {
        let lane = self.zlane(ops, 0)?;
        let from: Vec<Source> = n.iter().map(|v| Source::Lanes(self.all(*v))).collect();
        let count = n.len() as u8;
        let wide = lane * count;
        let name = mnemonic.trim_end_matches('n');
        let signed = name.starts_with('s');
        let to_signed = signed && !name.ends_with('u');
        let by = match ops.get(2) {
            Some(_) => self.int(ops, 2, 1, i64::from(8 * wide))? as u32,
            None => 0,
        };
        Ok(self.build(self.shape(lane), |s, k| {
            let (r, k) = if mnemonic.ends_with('n') {
                (k % count, k / count)
            } else {
                (k / (s.span / wide), k % (s.span / wide))
            };
            let mut x = s.lane(&from[usize::from(r)], wide, k, signed);
            if name.ends_with("cvt") && !name.contains('q') {
                return s.converted(name, &x, wide, lane);
            }
            if by > 0 {
                let keep = Keep {
                    signed,
                    rounds: true,
                    saturates: false,
                };
                let amount = Value::Imm(by.wrapping_neg());
                x = s.shift_by(&x, amount, 8 * u32::from(wide), keep);
            }
            let mut signed = signed;
            if x.len() == 2 {
                x = vec![s.kept_within(&x, 32, signed, to_signed)];
                signed = to_signed;
            }
            vec![s.kept_within(&x, 8 * u32::from(lane), signed, to_signed)]
        }))
    }

    // Numbers of 2 or 4 bits pick from the 16 words of `zt0`.
    fn looked_up(&mut self, d: &[Vreg], bits: u8, n: u8, part: u8) -> Vec<Words> {
        let Form::Lanes(_, lane) = d[0].form else {
            unreachable!()
        };
        let per = self.span / lane;
        let parts = 8 * lane / (bits * d.len() as u8);
        let first = usize::from(part % parts) * d.len() * usize::from(per);
        let from = self.all(Vreg {
            n,
            form: Form::Scalar(16),
        });
        let table = self.za() + self.zt0();
        self.spread_over(d.len(), lane, |s, k| {
            let at = (first + usize::from(k)) * usize::from(bits);
            let down = s.bin(BinOp::Srl, from[at / 32], Value::Imm(at as u32 % 32));
            let i = s.bin(BinOp::And, down, Value::Imm((1 << bits) - 1));
            let i = s.bin(BinOp::Sll, i, Value::Imm(2));
            let i = s.value_reg(i);
            vec![s.load_word(i, table as i32, lane)]
        })
    }

    /// The lanes `pn` turns on in register `r` of a group, as a predicate.
    fn counted_lanes(&mut self, pn: Counter, r: u8) -> Value {
        let p = Value::Reg(Reg(super::PREDICATES + u16::from(pn.n)));
        self.settled(1, |s| {
            // The lowest bit gives the lanes' size, the bits above it their number, and bit 15
            // whether those are the ones left out.
            let low = s.bin(BinOp::And, p, Value::Imm(15));
            let back = s.bin(BinOp::Sub, ZERO, low);
            let size = s.bin(BinOp::And, low, back);
            let rest = s.bin(BinOp::And, p, Value::Imm(8 * u32::from(s.span) - 1));
            let above = s.bin(BinOp::Xor, rest, size);
            let bytes = s.bin(BinOp::Srl, above, Value::Imm(1));
            let bytes = s.bin(
                BinOp::Sub,
                bytes,
                Value::Imm(u32::from(s.span) * u32::from(r)),
            );
            let bytes = s.clamp(bytes, 0, s.span.into());
            let past = s.bits_from(bytes);
            let turned = s.bin(BinOp::And, p, Value::Imm(0x8000));
            let first = s.bin(BinOp::Xor, past, Value::Imm(u32::MAX));
            let on = s.select((IrCond::Ne, turned, ZERO), past, first);
            let mut lanes = ZERO;
            for lane in [8, 4, 2, 1] {
                let this = (IrCond::Eq, size, Value::Imm(lane.into()));
                lanes = s.select(this, Value::Imm(s.every(lane)), lanes);
            }
            vec![s.bin(BinOp::And, on, lanes)]
        })[0]
    }

    // Predicates that hold a count, pairs of predicates, and masks kept in a vector.
    fn by_counters(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        let vectors = match ops.last() {
            Some(Operand::Sym(s, 0)) if s == "vlx4" => 4,
            _ => 2,
        };
        match (mnemonic, ops) {
            ("ptrue", [Operand::Counter(d)]) => {
                let CounterUse::Lanes(lane) = d.form else {
                    return Ok(false);
                };
                self.set_counter(*d, Value::Imm(0x8000 | u32::from(lane)));
            }
            ("cntp", [Operand::Reg(d), Operand::Counter(n), _]) => {
                let CounterUse::Lanes(lane) = n.form else {
                    return Ok(false);
                };
                let mut sum = ZERO;
                for r in 0..vectors {
                    sum = self.settled(1, |s| {
                        let on = s.counted_lanes(*n, r);
                        let more = s.lanes_on(on, lane);
                        vec![s.bin(BinOp::Add, sum, more)]
                    })[0];
                }
                self.write(*d, &[sum, ZERO]);
            }
            ("pext", [d, Operand::Counter(n)]) => {
                let CounterUse::Part(part) = n.form else {
                    return Ok(false);
                };
                let d = match d {
                    Operand::Predicate(d) => vec![*d],
                    Operand::Predicates(pair) => pair.to_vec(),
                    _ => return Ok(false),
                };
                let count = d.len() as u8;
                let found: Words = (0..count)
                    .map(|r| self.counted_lanes(*n, part * count + r))
                    .collect();
                for (d, on) in d.iter().zip(found) {
                    let Use::Lanes(lane) = d.form else {
                        return Ok(false);
                    };
                    let on = self.bin(BinOp::And, on, Value::Imm(self.every(lane)));
                    self.set_predicate(*d, on);
                }
            }
            ("pmov", _) => return self.moved_mask(ops),
            ("sel", [Operand::Scalables(d), Operand::Counter(p), n, m]) => {
                let Form::Lanes(_, lane) = d[0].form else {
                    return Ok(false);
                };
                let mut found = Vec::new();
                for r in 0..d.len() {
                    let on = self.counted_lanes(*p, r as u8);
                    let (n, m) = (self.all(group(n)[r]), self.all(group(m)[r]));
                    let words = usize::from(self.span / 4);
                    found.push(self.settled(words, |s| s.merged(on, lane, &n, &m)));
                }
                self.put_all(d, &found);
            }
            (_, [Operand::Scalables(regs), Operand::Counter(p), at]) => {
                let Form::Lanes(_, lane) = regs[0].form else {
                    return Ok(false);
                };
                let transfer = Transfer::whole(mnemonic.starts_with("ld"), lane);
                let Place::Row(base, offset) = self.place(ops, 2, self.span)? else {
                    return Err(self.error_at(2, "expected an address such as `[x0]`"));
                };
                let on: Words = (0..regs.len())
                    .map(|r| self.counted_lanes(*p, r as u8))
                    .collect();
                let mut any = ZERO;
                for &on in &on {
                    let on = self.bin(BinOp::And, on, Value::Imm(self.every(lane)));
                    any = self.bin(BinOp::Or, any, on);
                }
                self.check_row(at, any);
                for (r, v) in regs.iter().enumerate() {
                    let mark = self.mark();
                    let place = Place::Row(base, offset.wrapping_add(self.row_at(r as u8)));
                    if mnemonic.starts_with("ld") {
                        let words = self.load_row(on[r], lane, &transfer, &place, 0);
                        self.put(*v, &words);
                    } else {
                        self.store_row(on[r], lane, &transfer, &place, 0, &self.all(*v));
                    }
                    self.release(mark);
                }
            }
            (_, [d, ..]) if mnemonic.starts_with("while") => {
                let how = &mnemonic[5..];
                let lane = match d {
                    Operand::Counter(Counter {
                        form: CounterUse::Lanes(lane),
                        ..
                    }) => *lane,
                    Operand::Predicates([d, _]) => match d.form {
                        Use::Lanes(lane) => lane,
                        _ => return Ok(false),
                    },
                    _ => return Ok(false),
                };
                let total = u32::from(vectors * (self.span / lane));
                let (count, down) = self.lanes_until(how, total, &ops[..3])?;
                match d {
                    Operand::Counter(d) => self.count_up_to(*d, lane, count, total, down),
                    Operand::Predicates(pair) => self.pair_up_to(pair, lane, count, down),
                    _ => return Ok(false),
                }
            }
            _ => return Ok(false),
        }
        Ok(true)
    }

    fn set_counter(&mut self, d: Counter, value: Value) {
        self.mov(Reg(super::PREDICATES + u16::from(d.n)), value);
    }

    /// NZCV for `count` of `total` lanes on, the first ones or the last.
    fn count_flags(&mut self, count: Value, total: u32, down: bool) {
        let all = Value::Imm(total);
        let z = self.set(IrCond::Eq, count, ZERO);
        let (n, c) = if down {
            (self.set(IrCond::Eq, count, all), z)
        } else {
            (
                self.set(IrCond::Ne, count, ZERO),
                self.set(IrCond::Ne, count, all),
            )
        };
        self.set_nzcv([n, z, c, ZERO]);
    }

    fn count_up_to(&mut self, d: Counter, lane: u8, count: Value, total: u32, down: bool) {
        let (none, all) = (
            (IrCond::Eq, count, ZERO),
            (IrCond::Eq, count, Value::Imm(total)),
        );
        let left = if down {
            self.bin(BinOp::Sub, Value::Imm(total), count)
        } else {
            self.select(all, ZERO, count)
        };
        let turned = if down {
            Value::Imm(0x8000)
        } else {
            self.select(all, Value::Imm(0x8000), ZERO)
        };
        let up = self.bin(BinOp::Mul, left, Value::Imm(2 * u32::from(lane)));
        let value = self.bin(BinOp::Or, up, Value::Imm(lane.into()));
        let value = self.bin(BinOp::Or, value, turned);
        let value = self.select(none, ZERO, value);
        self.count_flags(count, total, down);
        self.set_counter(d, value);
    }

    fn pair_up_to(&mut self, pair: &[Preg; 2], lane: u8, count: Value, down: bool) {
        let bytes = self.bin(BinOp::Mul, count, Value::Imm(lane.into()));
        let mut found = [ZERO; 2];
        for (r, on) in found.iter_mut().enumerate() {
            // Counting down fills the second register first.
            let before = u32::from(self.span) * if down { 1 - r } else { r } as u32;
            let part = self.bin(BinOp::Sub, bytes, Value::Imm(before));
            let part = self.clamp(part, 0, self.span.into());
            *on = if down {
                self.last_bits(part, lane)
            } else {
                self.first_bits(part, lane)
            };
        }
        if self.span > SHORT {
            self.count_flags(count, u32::from(2 * (self.span / lane)), down);
        } else {
            let up = self.bin(BinOp::Sll, found[1], Value::Imm(16));
            let both = self.bin(BinOp::Or, found[0], up);
            self.predicate_flags(Value::Imm(every(lane) * 0x1_0001), both);
        }
        for (d, on) in pair.iter().zip(found) {
            self.set_predicate(*d, on);
        }
    }

    // `pmov`: a predicate's lanes as neighbouring bits of a vector, and back.
    fn moved_mask(&mut self, ops: &[Operand]) -> Result<bool> {
        let place = |o: &Operand| match o {
            Operand::Scalable(v) => Some((v.n, 0)),
            Operand::Part(n, part) => Some((*n, *part)),
            _ => None,
        };
        let register = |n| Vreg {
            n,
            form: Form::Scalar(16),
        };
        let lane_of = |p: &Preg| match p.form {
            Use::Lanes(lane) => lane,
            _ => 1,
        };
        match ops {
            [Operand::Predicate(d), n] => {
                let (Some((n, part)), lane) = (place(n), lane_of(d)) else {
                    return Ok(false);
                };
                let from = self.all(register(n))[0];
                let first = part * (self.span / lane);
                let on = self.laid_out(self.span / lane, 1, lane, |k| (from, first + k));
                self.set_predicate(*d, on);
            }
            [d, Operand::Predicate(n)] => {
                let (Some((d, part)), lane) = (place(d), lane_of(n)) else {
                    return Ok(false);
                };
                let from = Value::Reg(Reg(super::PREDICATES + u16::from(n.n)));
                let (count, first) = (self.span / lane, u32::from(part * (self.span / lane)));
                let bits = self.laid_out(count, 1, 1, |k| (from, k * lane));
                let d = register(d);
                let mut words = self.nothing();
                words[0] = bits;
                // Only the first part clears the others.
                if part > 0 {
                    words = self.all(d);
                    let kept = !((((1u64 << count) - 1) as u32) << first);
                    let old = self.bin(BinOp::And, words[0], Value::Imm(kept));
                    let new = self.bin(BinOp::Sll, bits, Value::Imm(first));
                    words[0] = self.bin(BinOp::Or, old, new);
                }
                self.put(d, &words);
            }
            _ => return Ok(false),
        }
        Ok(true)
    }
}

/// Slice `r` of a group.
fn nth_slice(tile: &Tile, r: usize) -> Tile {
    let slice = tile.slice.map(|s| Slice {
        offset: s.offset + r as u8,
        ..s
    });
    Tile { slice, ..*tile }
}

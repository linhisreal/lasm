mod convert;
mod count;
mod lanes;
mod matrix;
mod memory;
mod mixed;
mod mode;
mod multi;
mod predicate;
mod reduce;
mod run;
mod wide;

pub(crate) use matrix::{hidden, uses_za};
pub(crate) use run::resizes;

use lasm_ir::{BinOp, Cond as IrCond, Diagnostic, Reg, Value};

use super::float::float_words;
use super::neon::{Shape, Source, whole};
use super::ops::{Lowerer, Words, ZERO};
use super::vector::word;
use super::{FIRST_TEMP, VECTORS};
use crate::a64::parser::{Form, Item, ItemKind, Modifier, Offset, Operand, Preg, Shift, Use, Vreg};

type Result<T> = std::result::Result<T, Diagnostic>;
type Test = (IrCond, Value, Value);

// `p0` to `p15`, then the first-fault register and SVCR.
pub(crate) const PREDICATES: u16 = 270;
pub(crate) const FFR: u16 = PREDICATES + 16;
pub(crate) const SVCR: u16 = FFR + 1;
pub(crate) const TPIDR2: u16 = SVCR + 1;
pub(crate) const TPIDR: u16 = TPIDR2 + 2;
pub(crate) const SLOTS: u16 = TPIDR + 2;

pub(crate) const SHORT: u8 = 16;
pub(crate) const LONG: u8 = 32;
const UPPER_HALVES: u8 = 64;
pub(crate) const UPPER: u16 = VECTORS + 4 * UPPER_HALVES as u16;
pub(crate) const MORE_TEMPS: u16 = UPPER + 32 * 4;
pub(crate) const LONG_SLOTS: u16 = 512;

const ALWAYS: Preg = Preg {
    n: u8::MAX,
    form: Use::Merging,
};

fn every(lane: u8) -> u32 {
    match lane {
        1 => 0xFFFF,
        2 => 0x5555,
        4 => 0x1111,
        8 => 0x0101,
        _ => 1,
    }
}

fn upper(v: Vreg) -> Vreg {
    let past = if v.n < 32 { UPPER_HALVES } else { 1 };
    Vreg { n: v.n + past, ..v }
}

fn crosses(mnemonic: &str, ops: &[Operand]) -> bool {
    let lane = match ops.first() {
        Some(Operand::Scalable(Vreg {
            form: Form::Lanes(_, lane),
            ..
        })) => *lane,
        _ => 0,
    };
    match mnemonic {
        "mov" | "fmov" | "dup" | "dupm" | "fdup" | "cpy" | "fcpy" | "sel" | "rev" | "index"
        | "insr" | "ext" | "tbl" | "tbx" | "splice" | "compact" | "histcnt" | "zip1" | "zip2"
        | "uzp1" | "uzp2" | "sunpklo" | "sunpkhi" | "uunpklo" | "uunpkhi" | "fadda" | "lasta"
        | "lastb" | "clasta" | "clastb" => true,
        "trn1" | "trn2" => lane == 16,
        "fmmla" => lane == 8,
        _ => reduce::is_reduction(mnemonic),
    }
}

fn of_operand(o: &Operand) -> bool {
    matches!(
        o,
        Operand::Scalable(_)
            | Operand::Scalables(_)
            | Operand::Part(..)
            | Operand::Predicate(_)
            | Operand::Predicates(_)
            | Operand::Counter(_)
            | Operand::Table(_)
            | Operand::Scattered(..)
            | Operand::Tile(_)
            | Operand::Tiles(_)
            | Operand::Mem {
                offset: Offset::Vectors(_) | Offset::Lanes(..),
                ..
            }
    )
}

pub(crate) fn is_sve(mnemonic: &str, ops: &[Operand]) -> bool {
    ops.iter().any(of_operand)
        || count::is_count(mnemonic)
        || matches!(
            mnemonic,
            "setffr" | "ctermeq" | "ctermne" | "smstart" | "smstop"
        )
}

pub(crate) fn uses(items: &[Item]) -> bool {
    items.iter().any(|item| match &item.kind {
        ItemKind::Instr(i) => {
            is_sve(&i.mnemonic, &i.operands)
                || (i.operands.iter())
                    .any(|o| matches!(o, Operand::Sym(s, 0) if matrix::is_mode(s)))
        }
        _ => false,
    })
}

#[derive(Clone, Copy)]
struct Governor {
    bits: Value,
    zeroing: bool,
}

impl Lowerer<'_> {
    pub(crate) fn sve(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        if self.run(mnemonic, ops)? {
            return Ok(true);
        }
        if !is_sve(mnemonic, ops) {
            return Ok(false);
        }
        let float =
            mnemonic.starts_with('f') || mnemonic.starts_with("bf") || mnemonic.ends_with("cvtf");
        // Only NEON's saturating instructions set FPSR.QC.
        let done = if float {
            self.several(mnemonic, ops)?
        } else {
            self.quietly(|s| s.several(mnemonic, ops))?
        };
        if done
            || self.tiles(mnemonic, ops)?
            || self.scalable_memory(mnemonic, ops)?
            || self.counted(mnemonic, ops)?
            || self.on_predicates(mnemonic, ops)?
        {
            return Ok(true);
        }
        let done = if float {
            self.any_lanes(mnemonic, ops)?
        } else {
            self.quietly(|s| s.any_lanes(mnemonic, ops))?
        };
        if done {
            return Ok(true);
        }
        Err(self.error(format!("`{mnemonic}` with these operands is not supported")))
    }

    fn any_lanes(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        if self.span > SHORT && !crosses(mnemonic, ops) {
            return self.each_half(ops, |s, ops| s.any_lanes(mnemonic, ops));
        }
        Ok(self.reduction(mnemonic, ops)?
            || self.wide_lanes(mnemonic, ops)?
            || self.conversion(mnemonic, ops)?
            || self.mixed(mnemonic, ops)?
            || self.lanes(mnemonic, ops)?)
    }

    fn each_half(
        &mut self,
        ops: &[Operand],
        mut f: impl FnMut(&mut Self, &[Operand]) -> Result<bool>,
    ) -> Result<bool> {
        let whole = std::mem::replace(&mut self.span, SHORT);
        let mut kept = self.kept.is_some().then(Words::new);
        let mut done = Ok(true);
        for half in 0..whole / SHORT {
            let mark = self.mark();
            let own: Vec<Operand> = (ops.iter())
                .map(|o| match o {
                    Operand::Scalable(v) if half > 0 => Operand::Scalable(upper(*v)),
                    Operand::Scalables(regs) if half > 0 => {
                        Operand::Scalables(regs.iter().map(|v| upper(*v)).collect())
                    }
                    o => o.clone(),
                })
                .collect();
            for o in ops {
                if let Operand::Predicate(p) = o
                    && *p != ALWAYS
                {
                    let both = Value::Reg(Reg(PREDICATES + u16::from(p.n)));
                    let bits = match half {
                        0 => self.bin(BinOp::And, both, Value::Imm(every(1))),
                        _ => self.bin(BinOp::Srl, both, Value::Imm(SHORT.into())),
                    };
                    self.halves.push((p.n, bits));
                }
            }
            if let Some(kept) = &mut kept {
                kept.extend(self.settled(4, |s| {
                    done = f(s, &own);
                    s.kept.replace(Vec::new()).unwrap_or_default()
                }));
            } else {
                done = f(self, &own);
                self.release(mark);
            }
            self.halves.clear();
            if !matches!(done, Ok(true)) {
                break;
            }
        }
        self.span = whole;
        if kept.is_some() {
            self.kept = kept;
        }
        done
    }

    pub(crate) fn clear_uppers(&mut self, ops: &[Operand]) {
        use Operand::{Part, Scalable, Scalables};
        if self.program.interprets {
            self.run_clear();
        }
        if !self.program.long() || matches!(ops, [Scalable(_) | Scalables(_) | Part(..), ..]) {
            return;
        }
        let written: Vec<u16> = (self.ops.iter().flat_map(lasm_ir::Op::writes))
            .map(|r| r.0)
            .collect();
        // Only SVE's own instructions write all of a longer vector.
        for v in 0..32 {
            let (low, high) = (VECTORS + 4 * v, UPPER + 4 * v);
            let wrote = |from: u16| written.iter().any(|r| (from..from + 4).contains(r));
            if wrote(low) && !wrote(high) {
                for w in 0..4 {
                    self.mov(Reg(high + w), ZERO);
                }
            }
        }
    }

    fn all(&self, v: Vreg) -> Words {
        let mut words = whole(v);
        if self.span > SHORT {
            words.extend(whole(upper(v)));
        }
        words
    }

    fn nothing(&self) -> Words {
        vec![ZERO; usize::from(self.span / 4)]
    }

    fn all_on(&self) -> Value {
        Value::Imm(self.every(1))
    }

    fn shape(&self, lane: u8) -> Shape {
        Shape {
            count: self.span / lane,
            lane,
        }
    }

    fn every(&self, lane: u8) -> u32 {
        match self.span {
            SHORT => every(lane),
            _ => every(lane) * 0x1_0001,
        }
    }

    fn element(&self, v: Vreg) -> Vreg {
        match v.form {
            Form::Element(lane, i) if lane * i >= SHORT && lane * i < self.span => {
                let form = Form::Element(lane, i - SHORT / lane);
                upper(Vreg { form, ..v })
            }
            _ => v,
        }
    }

    fn bits_from(&mut self, n: Value) -> Value {
        let above = self.bin(BinOp::Sll, Value::Imm(u32::MAX), n);
        if self.span == SHORT {
            return above;
        }
        self.select((IrCond::Geu, n, Value::Imm(32)), ZERO, above)
    }

    fn zreg(&self, ops: &[Operand], i: usize) -> Result<Vreg> {
        match ops.get(i) {
            Some(Operand::Scalable(v)) => Ok(*v),
            _ => Err(self.error_at(i, "expected a register such as `z0.s`")),
        }
    }

    fn zlane(&self, ops: &[Operand], i: usize) -> Result<u8> {
        match self.zreg(ops, i)?.form {
            Form::Lanes(_, lane) => Ok(lane),
            _ => Err(self.error_at(i, "expected lanes such as `z0.s`")),
        }
    }

    fn preg(&self, ops: &[Operand], i: usize) -> Result<Preg> {
        match ops.get(i) {
            Some(Operand::Predicate(p)) => Ok(*p),
            _ => Err(self.error_at(i, "expected a predicate such as `p0`")),
        }
    }

    fn flags_of(&self, ops: &[Operand], i: usize) -> Result<Value> {
        Ok(self.flags_in(self.preg(ops, i)?))
    }

    fn flags_in(&self, p: Preg) -> Value {
        (self.halves.iter())
            .find(|(n, _)| *n == p.n)
            .map_or(Value::Reg(Reg(PREDICATES + u16::from(p.n))), |(_, v)| *v)
    }

    fn governor(&self, ops: &[Operand], i: usize) -> Option<Governor> {
        match ops.get(i) {
            Some(Operand::Predicate(p)) if *p == ALWAYS => Some(Governor {
                bits: self.all_on(),
                zeroing: false,
            }),
            Some(Operand::Predicate(p)) => Some(Governor {
                bits: self.flags_in(*p),
                zeroing: p.form == Use::Zeroing,
            }),
            _ => None,
        }
    }

    fn active(&mut self, p: Value, lane: u8, k: u8) -> Test {
        let bit = self.bin(BinOp::And, p, Value::Imm(1 << (lane * k)));
        (IrCond::Ne, bit, ZERO)
    }

    fn word_mask(&mut self, p: Value, lane: u8, w: u8) -> Value {
        let down = self.bin(BinOp::Srl, p, Value::Imm(4 * u32::from(w)));
        let (keep, spread, ones, fill) = match lane {
            1 => (15, 0x20_4081, 0x0101_0101, 0xFF),
            _ => (5, 0x4001, 0x1_0001, 0xFFFF),
        };
        let bits = self.bin(BinOp::And, down, Value::Imm(keep));
        let apart = self.bin(BinOp::Mul, bits, Value::Imm(spread));
        let ones = self.bin(BinOp::And, apart, Value::Imm(ones));
        self.bin(BinOp::Mul, ones, Value::Imm(fill))
    }

    fn merged(&mut self, p: Value, lane: u8, new: &[Value], old: &[Value]) -> Words {
        if p == self.all_on() {
            return new.to_vec();
        }
        let mut test = (IrCond::Ne, ZERO, ZERO);
        (0..self.span / 4)
            .map(|w| {
                let (n, o) = (new[w as usize], old[w as usize]);
                if lane >= 4 {
                    if w.is_multiple_of(lane / 4) {
                        test = self.active(p, 4, w);
                    }
                    return self.select(test, n, o);
                }
                self.settled(1, |s| {
                    let mask = s.word_mask(p, lane, w);
                    if o == ZERO {
                        return vec![s.bin(BinOp::And, n, mask)];
                    }
                    let differ = s.bin(BinOp::Xor, n, o);
                    let taken = s.bin(BinOp::And, differ, mask);
                    vec![s.bin(BinOp::Xor, o, taken)]
                })[0]
            })
            .collect()
    }

    fn put(&mut self, d: Vreg, words: &[Value]) {
        if let Some(kept) = &mut self.kept {
            *kept = words.to_vec();
            return;
        }
        let to: Vec<Reg> = (0..4).map(|w| word(d, w)).collect();
        let to = if words.len() > 4 {
            let more = (0..4).map(|w| word(upper(d), w));
            to.into_iter().chain(more).collect()
        } else {
            to
        };
        let held: Words = (words.iter().enumerate())
            .map(|(w, &v)| match v {
                Value::Reg(Reg(r))
                    if ((VECTORS..FIRST_TEMP).contains(&r) || (UPPER..MORE_TEMPS).contains(&r))
                        && Reg(r) != to[w] =>
                {
                    let t = self.temp();
                    self.mov(t, v);
                    Value::Reg(t)
                }
                _ => v,
            })
            .collect();
        for (w, &v) in held.iter().enumerate() {
            self.mov(to[w], v);
        }
    }

    fn put_under(&mut self, d: Vreg, governor: Option<Governor>, lane: u8, words: &[Value]) {
        let words = match governor {
            None => words.to_vec(),
            Some(g) => {
                let old = if g.zeroing {
                    self.nothing()
                } else {
                    self.all(d)
                };
                self.merged(g.bits, lane, words, &old)
            }
        };
        self.put(d, &words);
    }

    fn neon_words(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<Words> {
        let mut done = Ok(());
        let words = self.settled(4, |s| {
            s.caught = Some(Vec::new());
            done = s.vector(mnemonic, ops).map(|_| ());
            let mut words = s.caught.take().unwrap_or_default();
            words.resize(4, ZERO);
            words
        });
        done.map(|()| words)
    }

    fn under<T>(
        &mut self,
        governor: Option<Governor>,
        lane: u8,
        f: impl FnOnce(&mut Self) -> T,
    ) -> T {
        self.raising = governor.map(|g| (g.bits, lane));
        let r = f(self);
        self.raising = None;
        r
    }

    fn lanes_where(&mut self, lane: u8, mut f: impl FnMut(&mut Self, u8) -> Test) -> Value {
        let found = self.temp();
        self.mov(found, ZERO);
        for k in 0..self.span / lane {
            let mark = self.mark();
            self.at = k;
            let test = f(self, k);
            let bit = self.select(test, Value::Imm(1 << (lane * k)), ZERO);
            let all = self.bin(BinOp::Or, Value::Reg(found), bit);
            self.mov(found, all);
            self.release(mark);
        }
        Value::Reg(found)
    }

    fn predicate_flags(&mut self, mask: Value, r: Value) {
        let kept = self.bin(BinOp::And, r, mask);
        let back = self.bin(BinOp::Sub, ZERO, mask);
        let first = self.bin(BinOp::And, mask, back);
        let first = self.bin(BinOp::And, kept, first);
        let n = self.set(IrCond::Ne, first, ZERO);
        let z = self.set(IrCond::Eq, kept, ZERO);
        // The last lane decides which of the two is larger.
        let missing = self.bin(BinOp::Xor, mask, kept);
        let c = self.set(IrCond::Geu, missing, kept);
        self.set_nzcv([n, z, c, ZERO]);
    }

    fn highest(&mut self, bits: Value) -> Value {
        let zeros = self.bin(BinOp::Clz, bits, ZERO);
        self.bin(BinOp::Sub, Value::Imm(31), zeros)
    }

    fn pick(&mut self, words: &[Value], at: Value, lane: u8) -> Words {
        if lane == 8 {
            let w = self.bin(BinOp::Srl, at, Value::Imm(3));
            return (0..2)
                .map(|half| {
                    let every: Words = words.iter().skip(half).step_by(2).copied().collect();
                    self.pick_word(&every, w, 0, every.len())
                })
                .collect();
        }
        let w = self.bin(BinOp::Srl, at, Value::Imm(2));
        let word = self.pick_word(words, w, 0, words.len());
        if lane == 4 {
            return vec![word];
        }
        let byte = self.bin(BinOp::And, at, Value::Imm(3));
        let shift = self.bin(BinOp::Sll, byte, Value::Imm(3));
        let down = self.bin(BinOp::Srl, word, shift);
        let mask = if lane == 1 { 0xFF } else { 0xFFFF };
        vec![self.bin(BinOp::And, down, Value::Imm(mask))]
    }

    fn sources(&mut self, ops: &[Operand], from: usize, lane: u8) -> Result<Vec<Source>> {
        (from..ops.len())
            .map(|i| self.source(ops, i, lane))
            .collect()
    }

    fn source(&mut self, ops: &[Operand], i: usize, lane: u8) -> Result<Source> {
        match ops[i] {
            Operand::Imm(n) => return Ok(Source::Each(self.lane_number(n, lane))),
            Operand::Float(x) => return Ok(Source::Each(float_words(x, 8 * lane))),
            Operand::Scalable(Vreg {
                form: Form::Element(bytes, index),
                ..
            }) if bytes * index >= SHORT => {
                return Err(self.error_at(i, format!("lane {index} is past the register")));
            }
            _ => {}
        }
        let found = self
            .operand(&[plain(&ops[i])], 0, self.shape(lane))
            .map_err(|d| self.error_at(i, d.message))?;
        Ok(match (found, &ops[i]) {
            (Source::Lanes(_), Operand::Scalable(v)) => Source::Lanes(self.all(*v)),
            (found, _) => found,
        })
    }
}

fn plain(o: &Operand) -> Operand {
    match o {
        Operand::Scalable(v) => Operand::Vector(*v),
        Operand::Scalables(regs) => Operand::List(regs.clone()),
        o => o.clone(),
    }
}

fn alternate(v: Vreg, first: u8) -> Operand {
    Operand::Vector(match v.form {
        Form::Lanes(_, lane) => Vreg {
            form: Form::Alternate(lane, first),
            ..v
        },
        _ => v,
    })
}

fn shifted(ops: &[Operand]) -> Vec<Operand> {
    match ops {
        [
            rest @ ..,
            Operand::Imm(n),
            Operand::Modifier(Modifier::Shift(Shift::Lsl, by)),
        ] => {
            let mut out = rest.to_vec();
            out.push(Operand::Imm(n << by));
            out
        }
        _ => ops.to_vec(),
    }
}

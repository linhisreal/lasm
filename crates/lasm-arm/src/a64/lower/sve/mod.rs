//! SVE and SME with 128-bit vectors. `zN` is `vN`'s own slots, so most instructions are a NEON
//! lowering whose result is caught before it is written and merged under a predicate. A predicate
//! holds one bit per byte of a vector; a lane is on if the bit of its lowest byte is.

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
mod wide;

pub(crate) use matrix::{HIDDEN, uses_za};

use lasm_ir::{BinOp, Cond as IrCond, Diagnostic, Reg, Value};

use super::float::float_words;
use super::neon::{Shape, Source, whole};
use super::ops::{Lowerer, Words, ZERO};
use super::vector::word;
use super::{FIRST_TEMP, VECTORS};
use crate::a64::parser::{Form, Item, ItemKind, Modifier, Offset, Operand, Preg, Shift, Use, Vreg};

type Result<T> = std::result::Result<T, Diagnostic>;
type Test = (IrCond, Value, Value);

/// `p0`–`p15`, then the first-fault register and SME's two mode bits.
pub(crate) const PREDICATES: u16 = 270;
pub(crate) const FFR: u16 = PREDICATES + 16;
pub(crate) const SVCR: u16 = FFR + 1;
/// `tpidr2_el0`, where a function keeps what it saves of `za`.
pub(crate) const TPIDR2: u16 = SVCR + 1;
pub(crate) const SLOTS: u16 = TPIDR2 + 2;

const ALL: Value = Value::Imm(0xFFFF);
/// A predicate with every lane on, for the parts of an instruction that has none.
const ALWAYS: Preg = Preg {
    n: u8::MAX,
    form: Use::Merging,
};

/// The bits that lanes of `lane` bytes look at.
fn every(lane: u8) -> u32 {
    match lane {
        1 => 0xFFFF,
        2 => 0x5555,
        4 => 0x1111,
        8 => 0x0101,
        _ => 1,
    }
}

fn shape(lane: u8) -> Shape {
    Shape {
        count: 16 / lane,
        lane,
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

/// Whether any instruction needs the slots past the temps.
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

/// The lanes an instruction works on, and what the others get.
#[derive(Clone, Copy)]
struct Governor {
    bits: Value,
    zeroing: bool,
}

impl Lowerer<'_> {
    /// Lowers `mnemonic` if it is an SVE or SME instruction, and says whether it was.
    pub(crate) fn sve(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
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
        Ok(self.reduction(mnemonic, ops)?
            || self.wide_lanes(mnemonic, ops)?
            || self.conversion(mnemonic, ops)?
            || self.mixed(mnemonic, ops)?
            || self.lanes(mnemonic, ops)?)
    }

    fn zreg(&self, ops: &[Operand], i: usize) -> Result<Vreg> {
        match ops.get(i) {
            Some(Operand::Scalable(v)) => Ok(*v),
            _ => Err(self.error_at(i, "expected a register such as `z0.s`")),
        }
    }

    /// The bytes of each lane of operand `i`.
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
        Ok(Value::Reg(
            Reg(PREDICATES + u16::from(self.preg(ops, i)?.n)),
        ))
    }

    /// The instruction's predicate if operand `i` is one.
    fn governor(&self, ops: &[Operand], i: usize) -> Option<Governor> {
        match ops.get(i) {
            Some(Operand::Predicate(p)) if *p == ALWAYS => Some(Governor {
                bits: ALL,
                zeroing: false,
            }),
            Some(Operand::Predicate(Preg { n, form })) => Some(Governor {
                bits: Value::Reg(Reg(PREDICATES + u16::from(*n))),
                zeroing: *form == Use::Zeroing,
            }),
            _ => None,
        }
    }

    fn active(&mut self, p: Value, lane: u8, k: u8) -> Test {
        let bit = self.bin(BinOp::And, p, Value::Imm(1 << (lane * k)));
        (IrCond::Ne, bit, ZERO)
    }

    /// All ones in word `w` where a lane of 1 or 2 bytes is on.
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

    /// `new` where a lane is on, `old` where it isn't.
    fn merged(&mut self, p: Value, lane: u8, new: &[Value], old: &[Value]) -> Words {
        if p == ALL {
            return new.to_vec();
        }
        let mut test = (IrCond::Ne, ZERO, ZERO);
        (0..4u8)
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

    /// Writes a whole register. `words` may name registers.
    fn put(&mut self, d: Vreg, words: &[Value]) {
        if let Some(kept) = &mut self.kept {
            *kept = words.to_vec();
            return;
        }
        let first = word(d, 0).0;
        let held: Words = (words.iter().enumerate())
            .map(|(w, &v)| match v {
                Value::Reg(Reg(r))
                    if (VECTORS..FIRST_TEMP).contains(&r) && r != first + w as u16 =>
                {
                    let t = self.temp();
                    self.mov(t, v);
                    Value::Reg(t)
                }
                _ => v,
            })
            .collect();
        for (w, &v) in held.iter().enumerate() {
            self.mov(Reg(first + w as u16), v);
        }
    }

    /// Writes `words` to `d` where its lanes are on.
    fn put_under(&mut self, d: Vreg, governor: Option<Governor>, lane: u8, words: &[Value]) {
        let words = match governor {
            None => words.to_vec(),
            Some(g) => {
                let old = if g.zeroing { vec![ZERO; 4] } else { whole(d) };
                self.merged(g.bits, lane, words, &old)
            }
        };
        self.put(d, &words);
    }

    /// What `mnemonic` as a NEON instruction would write to its first operand.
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

    /// Runs `f` with its float exceptions counted only for the lanes that are on.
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

    /// A bit for each lane where `f`'s test holds.
    fn lanes_where(&mut self, lane: u8, mut f: impl FnMut(&mut Self, u8) -> Test) -> Value {
        let found = self.temp();
        self.mov(found, ZERO);
        for k in 0..16 / lane {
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

    /// NZCV of `r` under `mask`: whether the first lane that is on is set, none is, and the last
    /// isn't. Both have only the bits of their lanes.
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

    /// The highest set bit's number, or -1.
    fn highest(&mut self, bits: Value) -> Value {
        let zeros = self.bin(BinOp::Clz, bits, ZERO);
        self.bin(BinOp::Sub, Value::Imm(31), zeros)
    }

    /// The `lane` bytes at `at`, a multiple of them, among `words`.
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

    /// A register's lanes, or a lane or number that every lane reads.
    fn source(&mut self, ops: &[Operand], i: usize, lane: u8) -> Result<Source> {
        match ops[i] {
            Operand::Imm(n) => return Ok(Source::Each(self.lane_number(n, lane))),
            Operand::Float(x) => return Ok(Source::Each(float_words(x, 8 * lane))),
            Operand::Scalable(Vreg {
                form: Form::Element(bytes, index),
                ..
            }) if bytes * index >= 16 => {
                return Err(self.error_at(i, format!("lane {index} is past the register")));
            }
            _ => {}
        }
        self.operand(&[plain(&ops[i])], 0, shape(lane))
            .map_err(|d| self.error_at(i, d.message))
    }
}

/// The NEON operand that names the same bytes.
fn plain(o: &Operand) -> Operand {
    match o {
        Operand::Scalable(v) => Operand::Vector(*v),
        Operand::Scalables(regs) => Operand::List(regs.clone()),
        o => o.clone(),
    }
}

/// Every other lane of `v`, from `first`, as an operand of a NEON instruction that widens.
fn alternate(v: Vreg, first: u8) -> Operand {
    Operand::Vector(match v.form {
        Form::Lanes(_, lane) => Vreg {
            form: Form::Alternate(lane, first),
            ..v
        },
        _ => v,
    })
}

/// `#1, lsl #8` as one number.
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

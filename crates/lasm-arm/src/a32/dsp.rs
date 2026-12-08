//! Armv6's DSP instructions: arithmetic on the bytes and halves of a register, all inline.

use lasm_ir::{BinOp, Cond as IrCond, Diagnostic, Reg, Value};

use super::decode::Decoded;
use crate::a64::lower::ops::{Lowerer, ZERO};
use crate::a64::parser::{Gpr, Item, ItemKind, Modifier, Operand, Shift};

type Result<T> = std::result::Result<T, Diagnostic>;

/// The slots of APSR.GE, as a mask of whole bytes, and of APSR.Q, which are free in A32.
pub(crate) const GREATER: u16 = 3;
pub(crate) const STICKY: u16 = 5;

const ONES: Value = Value::Imm(!0);

pub(crate) const BASES: &[&str] = &[
    "sadd16", "sasx", "ssax", "ssub16", "sadd8", "ssub8", "qadd16", "qasx", "qsax", "qsub16",
    "qadd8", "qsub8", "shadd16", "shasx", "shsax", "shsub16", "shadd8", "shsub8", "uadd16", "uasx",
    "usax", "usub16", "uadd8", "usub8", "uqadd16", "uqasx", "uqsax", "uqsub16", "uqadd8", "uqsub8",
    "uhadd16", "uhasx", "uhsax", "uhsub16", "uhadd8", "uhsub8", "qadd", "qsub", "qdadd", "qdsub",
    "sel", "usad8", "usada8", "smuad", "smuadx", "smusd", "smusdx", "smlad", "smladx", "smlsd",
    "smlsdx", "smlald", "smlaldx", "smlsld", "smlsldx", "pkhbt", "pkhtb", "ssat16", "usat16",
    "sxtb16", "uxtb16", "sxtab16", "uxtab16",
];

/// How a parallel instruction treats a lane that doesn't fit.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub(crate) enum Kind {
    Wrap,
    Saturate,
    Halve,
}

/// `uqadd8` as whether it is signed, its kind and its operation.
pub(crate) fn parallel(base: &str) -> Option<(bool, Kind, &str)> {
    let kinds = [
        ("sh", true, Kind::Halve),
        ("uq", false, Kind::Saturate),
        ("uh", false, Kind::Halve),
        ("s", true, Kind::Wrap),
        ("q", true, Kind::Saturate),
        ("u", false, Kind::Wrap),
    ];
    kinds.iter().find_map(|&(prefix, signed, kind)| {
        let op = base.strip_prefix(prefix)?;
        ["add16", "asx", "sax", "sub16", "add8", "sub8"]
            .contains(&op)
            .then_some((signed, kind, op))
    })
}

/// The fields of APSR that `mrs` and `msr` name, as whether they have NZCVQ and GE.
pub(crate) fn fields(name: &str) -> Option<(bool, bool)> {
    match name.to_ascii_lowercase().as_str() {
        "apsr_nzcvq" | "cpsr_f" => Some((true, false)),
        "apsr_g" | "cpsr_s" => Some((false, true)),
        "apsr_nzcvqg" | "cpsr_fs" | "cpsr_sf" => Some((true, true)),
        _ => None,
    }
}

/// Whether the program can see GE and Q: neither is worked out for one that can't.
pub(crate) fn sees(items: &[Item]) -> (bool, bool) {
    let has = |names: &[&str]| {
        items.iter().any(|item| match &item.kind {
            ItemKind::Instr(i) => {
                super::decode::decode(&i.mnemonic).is_some_and(|d| names.contains(&d.base))
            }
            _ => false,
        })
    };
    (has(&["mrs", "sel"]), has(&["mrs"]))
}

/// Lanes of 8, 16 or 32 bits, by the top bit of each.
#[derive(Clone, Copy)]
struct Lanes {
    bits: u32,
    tops: Value,
}

fn lanes(bits: u32) -> Lanes {
    let tops = match bits {
        8 => 0x8080_8080,
        16 => 0x8000_8000,
        _ => 0x8000_0000,
    };
    Lanes {
        bits,
        tops: Value::Imm(tops),
    }
}

impl Lanes {
    /// The bits of `v` in every lane but its lowest `n`.
    fn above(self, n: u32) -> Value {
        let Value::Imm(tops) = self.tops else {
            unreachable!()
        };
        let low = tops >> (self.bits - 1);
        Value::Imm(!(low * ((1 << n) - 1)))
    }
}

impl Lowerer<'_> {
    fn flipped(&mut self, x: Value) -> Value {
        self.bin(BinOp::Xor, x, ONES)
    }

    // Every bit of the lanes whose top bit is set in `tops`.
    fn spread(&mut self, l: Lanes, tops: Value) -> Value {
        let up = self.bin(BinOp::Sll, tops, Value::Imm(1));
        let low = self.bin(BinOp::Srl, tops, Value::Imm(l.bits - 1));
        self.bin(BinOp::Sub, up, low)
    }

    // The sum or difference in each lane, and the carries or borrows out of them as top bits.
    fn lane_sum(&mut self, l: Lanes, minus: bool, a: Value, b: Value) -> (Value, Value) {
        let below = Value::Imm(match l.tops {
            Value::Imm(tops) => !tops,
            _ => unreachable!(),
        });
        let differ = self.bin(BinOp::Xor, a, b);
        let low = self.bin(BinOp::And, b, below);
        let (sum, turned) = if minus {
            let a = self.bin(BinOp::Or, a, l.tops);
            (self.bin(BinOp::Sub, a, low), self.flipped(differ))
        } else {
            let a = self.bin(BinOp::And, a, below);
            (self.bin(BinOp::Add, a, low), differ)
        };
        let turned = self.bin(BinOp::And, turned, l.tops);
        let sum = self.bin(BinOp::Xor, sum, turned);
        // Out of a top bit where both have it, or one has it and the result lost it.
        let first = if minus { self.flipped(a) } else { a };
        let both = self.bin(BinOp::And, first, b);
        let one = self.bin(BinOp::Or, first, b);
        let lost = if minus { sum } else { self.flipped(sum) };
        let one = self.bin(BinOp::And, one, lost);
        let out = self.bin(BinOp::Or, both, one);
        (sum, self.bin(BinOp::And, out, l.tops))
    }

    // One operation on all lanes: the result, and GE where it wraps.
    fn on_lanes(
        &mut self,
        l: Lanes,
        minus: bool,
        signed: bool,
        kind: Kind,
        a: Value,
        b: Value,
    ) -> (Value, Value) {
        if kind == Kind::Halve {
            // Flipping the top bits makes signed lanes unsigned ones in the same order.
            let (a, b) = if signed {
                (
                    self.bin(BinOp::Xor, a, l.tops),
                    self.bin(BinOp::Xor, b, l.tops),
                )
            } else {
                (a, b)
            };
            let b = if minus { self.flipped(b) } else { b };
            let differ = self.bin(BinOp::Xor, a, b);
            let half = self.bin(BinOp::And, differ, l.above(1));
            let half = self.bin(BinOp::Srl, half, Value::Imm(1));
            let r = if minus {
                let any = self.bin(BinOp::Or, a, b);
                self.bin(BinOp::Sub, any, half)
            } else {
                let both = self.bin(BinOp::And, a, b);
                self.bin(BinOp::Add, both, half)
            };
            return if minus || signed {
                (self.bin(BinOp::Xor, r, l.tops), ZERO)
            } else {
                (r, ZERO)
            };
        }
        let (sum, out) = self.lane_sum(l, minus, a, b);
        match (kind, signed) {
            (Kind::Saturate, true) => (self.lane_limit(l, minus, a, b, sum).0, ZERO),
            (Kind::Saturate, false) => {
                let past = self.spread(l, out);
                if minus {
                    let kept = self.flipped(past);
                    (self.bin(BinOp::And, sum, kept), ZERO)
                } else {
                    (self.bin(BinOp::Or, sum, past), ZERO)
                }
            }
            _ => {
                let reached = if signed {
                    // The sign the result would have with one more bit.
                    let sign = self.bin(BinOp::Xor, a, b);
                    let sign = self.bin(BinOp::Xor, sign, out);
                    self.flipped(sign)
                } else if minus {
                    self.flipped(out)
                } else {
                    out
                };
                let reached = self.bin(BinOp::And, reached, l.tops);
                (sum, self.spread(l, reached))
            }
        }
    }

    // `sum` with the lanes that overflowed at their limits, and the overflows as top bits.
    fn lane_limit(
        &mut self,
        l: Lanes,
        minus: bool,
        a: Value,
        b: Value,
        sum: Value,
    ) -> (Value, Value) {
        let differ = self.bin(BinOp::Xor, a, b);
        let may = if minus { differ } else { self.flipped(differ) };
        let changed = self.bin(BinOp::Xor, a, sum);
        let over = self.bin(BinOp::And, may, changed);
        let over = self.bin(BinOp::And, over, l.tops);
        let negative = self.bin(BinOp::And, a, l.tops);
        let negative = self.bin(BinOp::Srl, negative, Value::Imm(l.bits - 1));
        let Value::Imm(tops) = l.tops else {
            unreachable!()
        };
        let limit = self.bin(BinOp::Add, negative, Value::Imm(!tops));
        let mask = self.spread(l, over);
        let limit = self.bin(BinOp::And, limit, mask);
        let kept = self.flipped(mask);
        let kept = self.bin(BinOp::And, sum, kept);
        (self.bin(BinOp::Or, kept, limit), over)
    }

    /// Sets Q where `bit`, 0 or 1, is 1.
    fn stick(&mut self, bit: Value) {
        if self.program.sees_q {
            let q = self.bin(BinOp::Or, Value::Reg(Reg(STICKY)), bit);
            self.mov(Reg(STICKY), q);
        }
    }

    /// Sets Q where `a` and `b` differ.
    pub(crate) fn stick_changed(&mut self, a: Value, b: Value) {
        if self.program.sees_q {
            let bit = self.set(IrCond::Ne, a, b);
            self.stick(bit);
        }
    }

    /// `a + b`, setting Q where that overflows as signed numbers.
    pub(crate) fn add_sticky(&mut self, a: Value, b: Value) -> Value {
        let sum = self.bin(BinOp::Add, a, b);
        if self.program.sees_q {
            let x = self.bin(BinOp::Xor, a, sum);
            let y = self.bin(BinOp::Xor, b, sum);
            let over = self.bin(BinOp::And, x, y);
            let bit = self.bin(BinOp::Srl, over, Value::Imm(31));
            self.stick(bit);
        }
        sum
    }

    fn saturating(&mut self, minus: bool, a: Value, b: Value) -> Value {
        let op = if minus { BinOp::Sub } else { BinOp::Add };
        let sum = self.bin(op, a, b);
        let (r, over) = self.lane_limit(lanes(32), minus, a, b, sum);
        let bit = self.bin(BinOp::Srl, over, Value::Imm(31));
        self.stick(bit);
        r
    }

    // The two halves of `x` as signed numbers, low first.
    fn signed_halves(&mut self, x: Value) -> [Value; 2] {
        let low = self.extend(&[x], 2, true, 1)[0];
        [low, self.bin(BinOp::Sra, x, Value::Imm(16))]
    }

    fn turn(&mut self, x: Value, by: u32) -> Value {
        if by == 0 {
            return x;
        }
        let low = self.bin(BinOp::Srl, x, Value::Imm(by));
        let high = self.bin(BinOp::Sll, x, Value::Imm(32 - by));
        self.bin(BinOp::Or, low, high)
    }

    pub(crate) fn dsp(&mut self, d: &Decoded, ops: &[Operand]) -> Result<()> {
        let base = d.base;
        if matches!(base, "ssat16" | "usat16") {
            return self.saturate_halves(base == "ssat16", ops);
        }
        if base.contains("xt") {
            return self.extend_halves(base, ops);
        }
        if base.starts_with("pkh") {
            return self.pack(base == "pkhtb", ops);
        }
        if base.starts_with("sml") || base.starts_with("smu") {
            return self.multiply_both(base, ops);
        }
        let (rd, a, b) = self.three(ops, base == "usada8")?;
        if let Some((signed, kind, op)) = parallel(base) {
            let l = lanes(if op.ends_with('8') { 8 } else { 16 });
            let (r, ge) = match op {
                "asx" | "sax" => {
                    let b = self.turn(b, 16);
                    // Each needs many temps, so they are given back in between.
                    let [up, down] = ["sax", "asx"].map(|minus| {
                        self.settled(2, |s| {
                            let (r, ge) = s.on_lanes(l, op == minus, signed, kind, a, b);
                            vec![r, ge]
                        })
                    });
                    (
                        self.halves_of(up[0], down[0]),
                        self.halves_of(up[1], down[1]),
                    )
                }
                _ => self.on_lanes(l, op.starts_with("sub"), signed, kind, a, b),
            };
            self.write(rd, &[r]);
            if kind == Kind::Wrap && self.program.sees_ge {
                self.mov(Reg(GREATER), ge);
            }
            return Ok(());
        }
        let r = match base {
            "qadd" | "qsub" => self.saturating(base == "qsub", a, b),
            "qdadd" | "qdsub" => {
                let b = self.saturating(false, b, b);
                self.saturating(base == "qdsub", a, b)
            }
            "sel" => {
                let mask = Value::Reg(Reg(GREATER));
                let first = self.bin(BinOp::And, a, mask);
                let other = self.flipped(mask);
                let second = self.bin(BinOp::And, b, other);
                self.bin(BinOp::Or, first, second)
            }
            _ => {
                let l = lanes(8);
                let up = self.on_lanes(l, true, false, Kind::Saturate, a, b).0;
                let down = self.on_lanes(l, true, false, Kind::Saturate, b, a).0;
                let away = self.bin(BinOp::Or, up, down);
                let even = self.bin(BinOp::And, away, Value::Imm(0x00FF_00FF));
                let odd = self.bin(BinOp::Srl, away, Value::Imm(8));
                let odd = self.bin(BinOp::And, odd, Value::Imm(0x00FF_00FF));
                let two = self.bin(BinOp::Add, even, odd);
                let high = self.bin(BinOp::Srl, two, Value::Imm(16));
                let sum = self.bin(BinOp::Add, two, high);
                let sum = self.bin(BinOp::And, sum, Value::Imm(0xFFFF));
                if base == "usada8" {
                    let acc = self.read(self.reg(ops, 3)?)[0];
                    self.bin(BinOp::Add, acc, sum)
                } else {
                    sum
                }
            }
        };
        self.write(rd, &[r]);
        Ok(())
    }

    // `rd, rn, rm`, where two operands leave out the first source.
    fn three(&mut self, ops: &[Operand], fourth: bool) -> Result<(Gpr, Value, Value)> {
        self.count(ops, if fourth { &[4] } else { &[2, 3] })?;
        let rd = self.reg(ops, 0)?;
        let at = ops.len().min(3) - 2;
        let a = self.read(self.reg(ops, at)?)[0];
        let b = self.read(self.reg(ops, at + 1)?)[0];
        Ok((rd, a, b))
    }

    fn halves_of(&mut self, high: Value, low: Value) -> Value {
        let high = self.bin(BinOp::And, high, Value::Imm(0xFFFF_0000));
        let low = self.bin(BinOp::And, low, Value::Imm(0xFFFF));
        self.bin(BinOp::Or, high, low)
    }

    fn pack(&mut self, top_first: bool, ops: &[Operand]) -> Result<()> {
        let shift = match ops.last() {
            Some(Operand::Modifier(m)) => Some(*m),
            _ => None,
        };
        let front = &ops[..ops.len() - usize::from(shift.is_some())];
        let (rd, a, b) = self.three(front, false)?;
        let wanted = if top_first { Shift::Asr } else { Shift::Lsl };
        let b = match shift {
            None => b,
            Some(m @ Modifier::Shift(kind, _)) if kind == wanted => {
                self.shifted(b, m, false, ops.len() - 1)?.0
            }
            _ => {
                let name = if top_first { "asr" } else { "lsl" };
                return Err(self.error_at(ops.len() - 1, format!("expected `{name}`")));
            }
        };
        let r = if top_first {
            self.halves_of(a, b)
        } else {
            self.halves_of(b, a)
        };
        self.write(rd, &[r]);
        Ok(())
    }

    fn saturate_halves(&mut self, signed: bool, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let rd = self.reg(ops, 0)?;
        let (least, most) = if signed {
            let top = 1i64 << (self.int(ops, 1, 1, 16)? - 1);
            (-top, top - 1)
        } else {
            (0, (1i64 << self.int(ops, 1, 0, 15)?) - 1)
        };
        let (least, most) = (Value::Imm(least as u32), Value::Imm(most as u32));
        let x = self.read(self.reg(ops, 2)?)[0];
        let [low, high] = self.signed_halves(x).map(|half| {
            let r = self.select((IrCond::Lt, half, least), least, half);
            self.select((IrCond::Gt, r, most), most, r)
        });
        let high = self.bin(BinOp::Sll, high, Value::Imm(16));
        let r = self.halves_of(high, low);
        self.stick_changed(r, x);
        self.write(rd, &[r]);
        Ok(())
    }

    fn extend_halves(&mut self, base: &str, ops: &[Operand]) -> Result<()> {
        let (front, by) = match ops {
            [
                front @ ..,
                Operand::Modifier(Modifier::Shift(Shift::Ror, k @ (0 | 8 | 16 | 24))),
            ] => (front, u32::from(*k)),
            [front @ .., Operand::Modifier(_)] => {
                return Err(self.error_at(front.len(), "expected `ror #8`, `#16` or `#24`"));
            }
            _ => (ops, 0),
        };
        let adds = base.contains("xta");
        self.count(front, if adds { &[2, 3] } else { &[1, 2] })?;
        let rd = self.reg(front, 0)?;
        let x = self.read(self.reg(front, front.len() - 1)?)[0];
        let x = self.turn(x, by);
        let mut r = self.bin(BinOp::And, x, Value::Imm(0x00FF_00FF));
        if base.starts_with('s') {
            // The sign of each byte, copied into the byte above it.
            let signs = self.bin(BinOp::And, r, Value::Imm(0x0080_0080));
            let filled = self.bin(BinOp::Sll, signs, Value::Imm(9));
            let low = self.bin(BinOp::Sll, signs, Value::Imm(1));
            let filled = self.bin(BinOp::Sub, filled, low);
            r = self.bin(BinOp::Or, r, filled);
        }
        if adds {
            let a = self.read(self.reg(front, front.len() - 2)?)[0];
            r = self.lane_sum(lanes(16), false, a, r).0;
        }
        self.write(rd, &[r]);
        Ok(())
    }

    // `smlad` and its kind: the products of the low halves and of the high ones, added or
    // subtracted.
    fn multiply_both(&mut self, base: &str, ops: &[Operand]) -> Result<()> {
        let crossed = base.ends_with('x');
        let name = base.trim_end_matches('x');
        let long = matches!(name, "smlald" | "smlsld");
        let minus = matches!(name, "smusd" | "smlsd" | "smlsld");
        let adds = name.starts_with("sml");
        self.count(ops, if adds { &[4] } else { &[2, 3] })?;
        let from = if long { 2 } else { ops.len().min(3) - 2 };
        let a = self.read(self.reg(ops, from)?)[0];
        let b = self.read(self.reg(ops, from + 1)?)[0];
        let a = self.signed_halves(a);
        let [low, high] = self.signed_halves(b);
        let b = if crossed { [high, low] } else { [low, high] };
        let first = self.bin(BinOp::Mul, a[0], b[0]);
        let second = self.bin(BinOp::Mul, a[1], b[1]);
        let rd = self.reg(ops, 0)?;
        if !long && !self.program.sees_q {
            let op = if minus { BinOp::Sub } else { BinOp::Add };
            let mut r = self.bin(op, first, second);
            if adds {
                let acc = self.read(self.reg(ops, 3)?)[0];
                r = self.bin(BinOp::Add, r, acc);
            }
            self.write(rd, &[r]);
            return Ok(());
        }
        let [first, second] = [first, second].map(|x| self.widened(x));
        let mut r = if minus {
            self.sub(&first, &second)
        } else {
            self.add(&first, &second)
        };
        if long {
            let hi = self.reg(ops, 1)?;
            let acc = [self.read(rd)[0], self.read(hi)[0]];
            r = self.add(&acc, &r);
            self.write(rd, &[r[0]]);
            self.write(hi, &[r[1]]);
            return Ok(());
        }
        if adds {
            let acc = self.read(self.reg(ops, 3)?)[0];
            let acc = self.widened(acc);
            r = self.add(&acc, &r);
        }
        let sign = self.bin(BinOp::Sra, r[0], Value::Imm(31));
        self.stick_changed(sign, r[1]);
        self.write(rd, &[r[0]]);
        Ok(())
    }

    fn widened(&mut self, x: Value) -> [Value; 2] {
        [x, self.bin(BinOp::Sra, x, Value::Imm(31))]
    }

    /// Q and GE as `mrs` puts them in a register.
    pub(crate) fn pack_q_ge(&mut self) -> Value {
        let mut r = self.bin(BinOp::Sll, Value::Reg(Reg(STICKY)), Value::Imm(27));
        for n in 0..4 {
            let bit = self.bin(
                BinOp::And,
                Value::Reg(Reg(GREATER)),
                Value::Imm(1 << (8 * n)),
            );
            let bit = if n < 3 {
                self.bin(BinOp::Sll, bit, Value::Imm(16 - 7 * n))
            } else {
                self.bin(BinOp::Srl, bit, Value::Imm(5))
            };
            r = self.bin(BinOp::Or, r, bit);
        }
        r
    }

    pub(crate) fn write_apsr(&mut self, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let named = match ops.first() {
            Some(Operand::Sym(name, 0)) => fields(name),
            _ => None,
        };
        let Some((flags, greater)) = named else {
            return Err(self.error_at(0, "expected `apsr_nzcvq`, `apsr_g` or `apsr_nzcvqg`"));
        };
        let x = match ops.get(1) {
            Some(Operand::Imm(n)) => Value::Imm(*n as u32),
            _ => self.read(self.reg(ops, 1)?)[0],
        };
        let bit = |s: &mut Self, n: u32| {
            let down = s.bin(BinOp::Srl, x, Value::Imm(n));
            s.bin(BinOp::And, down, Value::Imm(1))
        };
        if greater && self.program.sees_ge {
            let mut mask = ZERO;
            for n in 0..4 {
                let one = bit(self, 16 + n);
                let up = self.bin(BinOp::Sll, one, Value::Imm(8 * n));
                mask = self.bin(BinOp::Or, mask, up);
            }
            let tops = self.bin(BinOp::Sll, mask, Value::Imm(7));
            let mask = self.spread(lanes(8), tops);
            self.mov(Reg(GREATER), mask);
        }
        if flags {
            let q = bit(self, 27);
            if self.program.sees_q {
                self.mov(Reg(STICKY), q);
            }
            let nzcv = std::array::from_fn(|n| bit(self, 31 - n as u32));
            self.set_nzcv(nzcv);
        }
        Ok(())
    }
}

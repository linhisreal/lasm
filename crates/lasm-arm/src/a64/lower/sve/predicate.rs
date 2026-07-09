//! What makes, combines and tests predicates.

use lasm_ir::{BinOp, Cond as IrCond, FloatOp, Reg, Value};

use super::super::NZCV;
use super::super::float::SIGNALING;
use super::super::neon::{Source, inverse};
use super::super::ops::{Lowerer, Words, ZERO};
use super::{FFR, Governor, PREDICATES, Result, SHORT};
use crate::a64::parser::{Form, Operand, Preg, Use};

const LOGIC: &[&str] = &[
    "and", "bic", "eor", "nand", "nor", "orn", "orr", "sel", "not", "mov",
];

impl Lowerer<'_> {
    pub(super) fn on_predicates(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        if self.predicate_tests(mnemonic, ops)? {
            return Ok(true);
        }
        let Some(Operand::Predicate(d)) = ops.first() else {
            return Ok(false);
        };
        let d = *d;
        if let Operand::Predicate(_) = ops.last().unwrap_or(&ops[0])
            && self.between_predicates(mnemonic, d, ops)?
        {
            return Ok(true);
        }
        let Use::Lanes(lane) = d.form else {
            return Err(self.error_at(0, "expected lanes such as `p0.s`"));
        };
        if let Some(rest) = mnemonic.strip_prefix("while") {
            let r = self.counting_up_to(rest, lane, ops)?;
            self.set_predicate(d, r);
            self.predicate_flags(Value::Imm(self.every(lane)), r);
            return Ok(true);
        }
        let Some(governor) = self.governor(ops, 1) else {
            return Ok(false);
        };
        let r = if mnemonic.starts_with('f') {
            self.under(Some(governor), lane, |s| {
                s.compared_floats(mnemonic, lane, ops)
            })?
        } else if let "match" | "nmatch" = mnemonic {
            self.matched(lane, ops)?
        } else {
            self.compared_lanes(mnemonic, lane, ops)?
        };
        let r = if mnemonic == "nmatch" {
            self.bin(BinOp::Xor, r, Value::Imm(self.every(lane)))
        } else {
            r
        };
        let on = self.bin(BinOp::And, governor.bits, Value::Imm(self.every(lane)));
        let r = self.bin(BinOp::And, r, on);
        let mask = if mnemonic.starts_with('f') {
            None
        } else {
            Some(on)
        };
        if let Some(mask) = mask {
            self.predicate_flags(mask, r);
        }
        self.set_predicate(d, r);
        Ok(true)
    }

    pub(super) fn set_predicate(&mut self, d: Preg, r: Value) {
        self.mov(Reg(PREDICATES + u16::from(d.n)), r);
    }

    fn lanes_of(&self, ops: &[Operand], i: usize) -> Result<u8> {
        match self.preg(ops, i)?.form {
            Use::Lanes(lane) | Use::Flag(lane, ..) => Ok(lane),
            _ => Err(self.error_at(i, "expected lanes such as `p0.s`")),
        }
    }

    // `ptrue`, `ptest`, `cntp` and the others that take no lanes from vectors.
    fn predicate_tests(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        match mnemonic {
            "ptrue" | "ptrues" => {
                self.count(ops, &[1, 2])?;
                let (d, lane) = (self.preg(ops, 0)?, self.lanes_of(ops, 0)?);
                let n = self.pattern(ops, 1, self.span / lane)?;
                let bits = ((1u64 << (n * u32::from(lane))) - 1) as u32;
                let r = Value::Imm(bits & self.every(lane));
                self.set_predicate(d, r);
                if mnemonic == "ptrues" {
                    self.predicate_flags(r, r);
                }
            }
            "pfalse" => {
                self.count(ops, &[1])?;
                let d = self.preg(ops, 0)?;
                self.set_predicate(d, ZERO);
            }
            "setffr" => {
                self.count(ops, &[0])?;
                self.mov(Reg(FFR), self.all_on());
            }
            "wrffr" => {
                self.count(ops, &[1])?;
                let p = self.flags_of(ops, 0)?;
                self.mov(Reg(FFR), p);
            }
            "rdffr" | "rdffrs" => {
                self.count(ops, &[1, 2])?;
                let d = self.preg(ops, 0)?;
                let mut r = Value::Reg(Reg(FFR));
                if let Some(g) = self.governor(ops, 1) {
                    r = self.bin(BinOp::And, r, g.bits);
                    if mnemonic == "rdffrs" {
                        self.predicate_flags(g.bits, r);
                    }
                }
                self.set_predicate(d, r);
            }
            "ptest" => {
                self.count(ops, &[2])?;
                let (g, n) = (self.flags_of(ops, 0)?, self.flags_of(ops, 1)?);
                self.predicate_flags(g, n);
            }
            "cntp" => {
                self.count(ops, &[3])?;
                let d = self.reg(ops, 0)?;
                let on = self.flags_of(ops, 1)?;
                let (n, lane) = (self.flags_of(ops, 2)?, self.lanes_of(ops, 2)?);
                let both = self.bin(BinOp::And, on, n);
                let r = self.lanes_on(both, lane);
                self.write(d, &[r, ZERO]);
            }
            "ctermeq" | "ctermne" => {
                self.count(ops, &[2])?;
                let (a, b) = (self.reg(ops, 0)?, self.reg(ops, 1)?);
                let (a, b) = (self.read(a), self.read(b));
                let mut test = self.equal(&a, &b);
                if mnemonic == "ctermne" {
                    test.0 = inverse(test.0);
                }
                let ends = self.set(test.0, test.1, test.2);
                let (z, c) = (Value::Reg(Reg(NZCV + 1)), Value::Reg(Reg(NZCV + 2)));
                let either = self.bin(BinOp::Or, ends, c);
                let v = self.bin(BinOp::Xor, either, Value::Imm(1));
                self.set_nzcv([ends, z, c, v]);
            }
            _ => return Ok(false),
        }
        Ok(true)
    }

    /// How many lanes of a vector of `lanes` a pattern such as `vl4` or `mul3` takes.
    pub(super) fn pattern(&self, ops: &[Operand], i: usize, lanes: u8) -> Result<u32> {
        let name = match ops.get(i) {
            None => return Ok(lanes.into()),
            Some(Operand::Sym(name, 0)) => name.to_ascii_lowercase(),
            Some(Operand::Imm(n)) if (0..32).contains(n) => match n {
                0 => "pow2".into(),
                1..=8 => format!("vl{n}"),
                9..=13 => format!("vl{}", 1 << (n - 5)),
                29 => "mul4".into(),
                30 => "mul3".into(),
                31 => "all".into(),
                _ => return Ok(0),
            },
            _ => return Err(self.error_at(i, "expected a pattern such as `vl4`")),
        };
        let lanes = u32::from(lanes);
        Ok(match name.as_str() {
            "pow2" | "all" => lanes,
            "mul3" => lanes - lanes % 3,
            "mul4" => lanes - lanes % 4,
            _ => {
                let n = (name.strip_prefix("vl")).and_then(|n| n.parse::<u32>().ok());
                let n = n.filter(|n| matches!(n, 1..=8 | 16 | 32 | 64 | 128 | 256));
                let n = n.ok_or_else(|| self.error_at(i, format!("unknown pattern `{name}`")))?;
                if n <= lanes { n } else { 0 }
            }
        })
    }

    /// How many lanes are on.
    pub(super) fn lanes_on(&mut self, p: Value, lane: u8) -> Value {
        let on = self.bin(BinOp::And, p, Value::Imm(self.every(lane)));
        let bytes = self.bits_in_bytes(on);
        if self.span > SHORT {
            let all = self.bin(BinOp::Mul, bytes, Value::Imm(0x0101_0101));
            return self.bin(BinOp::Srl, all, Value::Imm(24));
        }
        let high = self.bin(BinOp::Srl, bytes, Value::Imm(8));
        let sum = self.bin(BinOp::Add, bytes, high);
        self.bin(BinOp::And, sum, Value::Imm(31))
    }

    // Operations with a predicate for every operand.
    fn between_predicates(&mut self, mnemonic: &str, d: Preg, ops: &[Operand]) -> Result<bool> {
        let (name, sets) = match mnemonic.strip_suffix('s') {
            Some(name) if LOGIC.contains(&name) || name.starts_with("brk") => (name, true),
            _ => (mnemonic, false),
        };
        if name.starts_with("brk") {
            self.breaks(name, sets, d, ops)?;
            return Ok(true);
        }
        if LOGIC.contains(&name) {
            let governor = self.governor(ops, 1).filter(|_| ops.len() > 2);
            let first = if governor.is_some() { 2 } else { 1 };
            let n = self.flags_of(ops, first)?;
            let r = match (name, governor) {
                ("mov", _) => n,
                ("not", _) => self.bin(BinOp::Xor, n, self.all_on()),
                ("sel", Some(g)) => {
                    let m = self.flags_of(ops, 3)?;
                    let differ = self.bin(BinOp::Xor, n, m);
                    let taken = self.bin(BinOp::And, differ, g.bits);
                    self.bin(BinOp::Xor, m, taken)
                }
                _ => {
                    let mut m = self.flags_of(ops, first + 1)?;
                    if matches!(name, "bic" | "orn") {
                        m = self.bin(BinOp::Xor, m, self.all_on());
                    }
                    let op = match name {
                        "and" | "nand" | "bic" => BinOp::And,
                        "eor" => BinOp::Xor,
                        _ => BinOp::Or,
                    };
                    let r = self.bin(op, n, m);
                    if name.starts_with('n') {
                        self.bin(BinOp::Xor, r, self.all_on())
                    } else {
                        r
                    }
                }
            };
            let r = match governor {
                Some(g) if g.zeroing => self.bin(BinOp::And, r, g.bits),
                Some(g) if name == "mov" => {
                    let old = Value::Reg(Reg(PREDICATES + u16::from(d.n)));
                    let differ = self.bin(BinOp::Xor, r, old);
                    let taken = self.bin(BinOp::And, differ, g.bits);
                    self.bin(BinOp::Xor, old, taken)
                }
                _ => r,
            };
            if sets {
                self.predicate_flags(governor.map_or(n, |g| g.bits), r);
            }
            self.set_predicate(d, r);
            return Ok(true);
        }
        let r = match name {
            "pfirst" => {
                self.count(ops, &[3])?;
                let (g, n) = (self.flags_of(ops, 1)?, self.flags_of(ops, 2)?);
                let back = self.bin(BinOp::Sub, ZERO, g);
                let first = self.bin(BinOp::And, g, back);
                let r = self.bin(BinOp::Or, n, first);
                self.predicate_flags(g, r);
                r
            }
            "pnext" => {
                self.count(ops, &[3])?;
                let lane = self.lanes_of(ops, 0)?;
                let on = Value::Imm(self.every(lane));
                let (g, n) = (self.flags_of(ops, 1)?, self.flags_of(ops, 2)?);
                let g = self.bin(BinOp::And, g, on);
                let n = self.bin(BinOp::And, n, on);
                let last = self.highest(n);
                let past = self.bin(BinOp::Add, last, Value::Imm(1));
                let above = self.bits_from(past);
                let left = self.bin(BinOp::And, g, above);
                let back = self.bin(BinOp::Sub, ZERO, left);
                let r = self.bin(BinOp::And, left, back);
                self.predicate_flags(g, r);
                r
            }
            "psel" => {
                self.count(ops, &[3])?;
                let n = self.flags_of(ops, 1)?;
                let Preg {
                    n: m,
                    form: Use::Flag(lane, index, offset),
                } = self.preg(ops, 2)?
                else {
                    return Err(self.error_at(2, "expected one flag such as `p2.s[w12, 0]`"));
                };
                let index = self.read(index)[0];
                let k = self.bin(BinOp::Add, index, Value::Imm(offset.into()));
                let k = self.bin(BinOp::And, k, Value::Imm(u32::from(self.span / lane) - 1));
                let at = self.bin(BinOp::Mul, k, Value::Imm(lane.into()));
                let m = Value::Reg(Reg(PREDICATES + u16::from(m)));
                let down = self.bin(BinOp::Srl, m, at);
                let bit = self.bin(BinOp::And, down, Value::Imm(1));
                self.select((IrCond::Ne, bit, ZERO), n, ZERO)
            }
            "rev" | "trn1" | "trn2" | "uzp1" | "uzp2" | "zip1" | "zip2" => {
                let lane = self.lanes_of(ops, 0)?;
                let a = self.flags_of(ops, 1)?;
                let b = if name == "rev" {
                    a
                } else {
                    self.flags_of(ops, 2)?
                };
                let (count, odd) = (self.span / lane, u8::from(name.ends_with('2')));
                self.laid_out(count, lane, lane, |k| match &name[..3] {
                    "rev" => (a, count - 1 - k),
                    "uzp" if k < count / 2 => (a, 2 * k + odd),
                    "uzp" => (b, 2 * k - count + odd),
                    "zip" => (if k % 2 == 0 { a } else { b }, odd * count / 2 + k / 2),
                    _ => (if k % 2 == 0 { a } else { b }, k - k % 2 + odd),
                })
            }
            "punpklo" | "punpkhi" => {
                self.count(ops, &[2])?;
                let n = self.flags_of(ops, 1)?;
                let half = self.span / 2;
                let from = if name == "punpkhi" { half } else { 0 };
                self.laid_out(half, 1, 2, |k| (n, from + k))
            }
            _ => return Ok(false),
        };
        self.set_predicate(d, r);
        Ok(true)
    }

    // `count` groups of `size` bits, each from the place `from` names, `apart` bits apart.
    pub(super) fn laid_out(
        &mut self,
        count: u8,
        size: u8,
        apart: u8,
        from: impl Fn(u8) -> (Value, u8),
    ) -> Value {
        let r = self.temp();
        self.mov(r, ZERO);
        for k in 0..count {
            let mark = self.mark();
            let (source, i) = from(k);
            let (at, to) = (u32::from(i * size), u32::from(k * apart));
            let bits = Value::Imm(((1u32 << size) - 1) << at);
            let bits = self.bin(BinOp::And, source, bits);
            let moved = if to >= at {
                self.bin(BinOp::Sll, bits, Value::Imm(to - at))
            } else {
                self.bin(BinOp::Srl, bits, Value::Imm(at - to))
            };
            let all = self.bin(BinOp::Or, Value::Reg(r), moved);
            self.mov(r, all);
            self.release(mark);
        }
        Value::Reg(r)
    }

    // `brka` keeps the lanes up to the first that is on, `brkb` those before it.
    fn breaks(&mut self, name: &str, sets: bool, d: Preg, ops: &[Operand]) -> Result<()> {
        let Some(Governor { bits: g, zeroing }) = self.governor(ops, 1) else {
            return Err(self.error_at(1, "expected a predicate such as `p0/z`"));
        };
        let n = self.flags_of(ops, 2)?;
        let after_last = |s: &mut Self, r: Value| {
            let last = s.highest(g);
            let there = s.bin(BinOp::Srl, n, last);
            let there = s.bin(BinOp::And, there, Value::Imm(1));
            let some = s.set(IrCond::Ne, g, ZERO);
            let both = s.bin(BinOp::And, there, some);
            s.select((IrCond::Ne, both, ZERO), r, ZERO)
        };
        if name == "brkn" {
            self.count(ops, &[4])?;
            let old = self.flags_of(ops, 3)?;
            let r = after_last(self, old);
            if sets {
                self.predicate_flags(self.all_on(), r);
            }
            self.set_predicate(d, r);
            return Ok(());
        }
        let pair = matches!(name, "brkpa" | "brkpb");
        self.count(ops, &[if pair { 4 } else { 3 }])?;
        let from = if pair { self.flags_of(ops, 3)? } else { n };
        let hits = self.bin(BinOp::And, from, g);
        let back = self.bin(BinOp::Sub, ZERO, hits);
        let first = self.bin(BinOp::And, hits, back);
        let mut before = self.bin(BinOp::Sub, first, Value::Imm(1));
        if name.ends_with('a') {
            before = self.bin(BinOp::Or, before, first);
        }
        let mut r = self.bin(BinOp::And, before, g);
        if pair {
            r = after_last(self, r);
        } else if !zeroing {
            let others = self.bin(BinOp::Xor, g, self.all_on());
            let old = Value::Reg(Reg(PREDICATES + u16::from(d.n)));
            let kept = self.bin(BinOp::And, old, others);
            r = self.bin(BinOp::Or, r, kept);
        }
        if sets {
            self.predicate_flags(g, r);
        }
        self.set_predicate(d, r);
        Ok(())
    }

    fn compared_lanes(&mut self, mnemonic: &str, lane: u8, ops: &[Operand]) -> Result<Value> {
        self.count(ops, &[4])?;
        let how = mnemonic.strip_prefix("cmp").unwrap_or_default();
        let signed = matches!(how, "eq" | "ne" | "ge" | "gt" | "le" | "lt");
        if !signed && !matches!(how, "hs" | "hi" | "ls" | "lo") {
            return Err(self.error(format!("`{mnemonic}` does not give a predicate")));
        }
        let a = self.source(ops, 2, lane)?;
        // The second operand may have 64-bit lanes whatever the first has.
        let wide = lane < 8
            && matches!(&ops[3], Operand::Scalable(v) if matches!(v.form, Form::Lanes(2, 8)));
        let b = self.source(ops, 3, if wide { 8 } else { lane })?;
        Ok(self.lanes_where(lane, |s, k| {
            let mut x = s.lane(&a, lane, k, signed);
            let y = if wide {
                x = s.extend(&x, 4, signed, 2);
                s.lane(&b, 8, k * lane / 8, signed)
            } else {
                s.lane(&b, lane, k, signed)
            };
            match how {
                "eq" => s.equal(&x, &y),
                "ne" => {
                    let (c, p, q) = s.equal(&x, &y);
                    (inverse(c), p, q)
                }
                "gt" | "hi" => s.less(&y, &x, signed),
                "lt" | "lo" => s.less(&x, &y, signed),
                _ => {
                    let (c, p, q) = if matches!(how, "ge" | "hs") {
                        s.less(&x, &y, signed)
                    } else {
                        s.less(&y, &x, signed)
                    };
                    (inverse(c), p, q)
                }
            }
        }))
    }

    fn compared_floats(&mut self, mnemonic: &str, lane: u8, ops: &[Operand]) -> Result<Value> {
        self.count(ops, &[4])?;
        let bits = 8 * lane;
        let absolute = mnemonic.starts_with("fac");
        let how = &mnemonic[mnemonic.len() - 2..];
        let a = self.source(ops, 2, lane)?;
        let b = self.source(ops, 3, lane)?;
        let quiet = matches!(how, "eq" | "ne" | "uo");
        Ok(self.lanes_where(lane, |s, k| {
            let mut x = s.lane(&a, lane, k, false);
            let mut y = s.lane(&b, lane, k, false);
            if absolute {
                (x, y) = (s.magnitude(&x, bits), s.magnitude(&y, bits));
            }
            let control = (!quiet).then_some(SIGNALING);
            let order = s.fop(FloatOp::Compare, bits, [x, y].concat(), control)[0];
            let is = |cond, n| (cond, order, Value::Imm(n));
            match how {
                "eq" => is(IrCond::Eq, 2),
                "ne" => is(IrCond::Ne, 2),
                "uo" => is(IrCond::Eq, 3),
                "gt" => is(IrCond::Eq, 0),
                "lt" => is(IrCond::Eq, 1),
                "le" => {
                    let less = s.bin(BinOp::Sub, order, Value::Imm(1));
                    (IrCond::Ltu, less, Value::Imm(2))
                }
                _ => {
                    let odd = s.bin(BinOp::And, order, Value::Imm(1));
                    (IrCond::Eq, odd, ZERO)
                }
            }
        }))
    }

    // Lanes equal to any lane of the other register.
    fn matched(&mut self, lane: u8, ops: &[Operand]) -> Result<Value> {
        self.count(ops, &[4])?;
        let a = self.source(ops, 2, lane)?;
        let m = self.all(self.zreg(ops, 3)?);
        let b = Source::Lanes(m.clone());
        Ok(self.lanes_where(lane, |s, k| {
            let x = s.lane(&a, lane, k, false);
            let mut found = ZERO;
            // Each 128 bits look at their own.
            let first = usize::from(k * lane / SHORT) * 4;
            if lane == 1 {
                let x = s.bin(BinOp::Mul, x[0], Value::Imm(0x0101_0101));
                for &w in &m[first..first + 4] {
                    let same = s.zero_bytes(w, x);
                    found = s.bin(BinOp::Or, found, same);
                }
            } else {
                for j in 0..SHORT / lane {
                    let y = s.lane(&b, lane, k / (SHORT / lane) * (SHORT / lane) + j, false);
                    let same = s.set(IrCond::Eq, x[0], y[0]);
                    found = s.bin(BinOp::Or, found, same);
                }
            }
            (IrCond::Ne, found, ZERO)
        }))
    }

    // The `while` instructions: as many lanes as the counter has steps left.
    fn counting_up_to(&mut self, how: &str, lane: u8, ops: &[Operand]) -> Result<Value> {
        self.count(ops, &[3])?;
        if let "wr" | "rw" = how {
            let (a, b) = (self.reg(ops, 1)?, self.reg(ops, 2)?);
            let (a, b) = (self.read(a), self.read(b));
            let up = self.sub(&b, &a);
            let below = self.less(&a, &b, false);
            let other = if how == "rw" {
                self.sub(&a, &b)
            } else {
                vec![ZERO; 2]
            };
            let apart = self.choose(below, &up, &other);
            let bytes = self.bin(BinOp::And, apart[0], Value::Imm(!(u32::from(lane) - 1)));
            let some = self.bin(BinOp::Or, bytes, apart[1]);
            let near = self.at_most(&[bytes, apart[1]], self.span.into());
            let count = self.select((IrCond::Eq, some, ZERO), Value::Imm(self.span.into()), near);
            return Ok(self.first_bits(count, lane));
        }
        let (count, down) = self.lanes_until(how, u32::from(self.span / lane), ops)?;
        let bytes = self.bin(BinOp::Mul, count, Value::Imm(lane.into()));
        Ok(if down {
            self.last_bits(bytes, lane)
        } else {
            self.first_bits(bytes, lane)
        })
    }

    fn at_most(&mut self, x: &[Value], most: u32) -> Value {
        let near = (IrCond::Ltu, x[0], Value::Imm(most));
        let low = self.select(near, x[0], Value::Imm(most));
        match x.get(1) {
            Some(&high) => self.select((IrCond::Eq, high, ZERO), low, Value::Imm(most)),
            None => low,
        }
    }

    /// How many of `lanes` lanes `whilelt` and its kind turn on, and whether those are the last.
    pub(super) fn lanes_until(
        &mut self,
        how: &str,
        lanes: u32,
        ops: &[Operand],
    ) -> Result<(Value, bool)> {
        let (a, b) = (self.reg(ops, 1)?, self.reg(ops, 2)?);
        let wide = a.wide;
        let (a, b) = (self.read(a), self.read(b));
        let signed = matches!(how, "lt" | "le" | "gt" | "ge");
        let down = matches!(how, "gt" | "ge" | "hi" | "hs");
        let equal = matches!(how, "le" | "ls" | "ge" | "hs");
        let (from, to) = if down { (&b, &a) } else { (&a, &b) };
        let apart = self.sub(to, from);
        let count = if equal {
            let near = self.at_most(&apart, lanes - 1);
            let near = self.bin(BinOp::Add, near, Value::Imm(1));
            let (c, p, q) = self.less(to, from, signed);
            let count = self.select((c, p, q), ZERO, near);
            // Counting past the last number wraps, and the loop never ends.
            let top = match (signed, down) {
                (true, true) => 1 << 31,
                (true, false) => u32::MAX >> 1,
                (false, true) => 0,
                (false, false) => u32::MAX,
            };
            let low = if down { 0 } else { u32::MAX };
            let end: Words = if wide {
                vec![Value::Imm(low), Value::Imm(top)]
            } else {
                vec![Value::Imm(top)]
            };
            let forever = self.equal(&b, &end);
            self.select(forever, Value::Imm(lanes), count)
        } else {
            let near = self.at_most(&apart, lanes);
            let more = self.less(from, to, signed);
            self.select(more, near, ZERO)
        };
        Ok((count, down))
    }

    /// The lanes in the last `bytes` bytes.
    pub(super) fn last_bits(&mut self, bytes: Value, lane: u8) -> Value {
        let rest = self.bin(BinOp::Sub, Value::Imm(self.span.into()), bytes);
        let above = self.bits_from(rest);
        self.bin(BinOp::And, above, Value::Imm(self.every(lane)))
    }

    /// The lanes in the first `bytes` bytes.
    pub(super) fn first_bits(&mut self, bytes: Value, lane: u8) -> Value {
        let above = self.bits_from(bytes);
        let below = self.bin(BinOp::Xor, above, Value::Imm(u32::MAX));
        self.bin(BinOp::And, below, Value::Imm(self.every(lane)))
    }
}

/// The number of 64-bit lanes and so on that `cntd` counts.
pub(super) fn lanes_per(suffix: &str) -> Option<u8> {
    Some(match suffix {
        "b" => 1,
        "h" => 2,
        "w" => 4,
        "d" => 8,
        "q" => 16,
        _ => return None,
    })
}

//! NEON: vector instructions, lowered lane by lane with the scalar helpers. A lane under four
//! bytes is held zero- or sign-extended in one word, an 8-byte lane in two. Each output lane gets
//! fresh scratch temps that the next lane reuses, and the result is written only once every lane
//! is built, so a destination may also be a source.

use lasm_ir::{BinOp, Cond as IrCond, Diagnostic, FloatOp, Op, Reg, Value};

use super::float::{
    AWAY, CURRENT, DOWN, NO_INEXACT, NUMBER, SIGN, SIGNALING, UP, ZERO_WARD, fields, float_words,
};
use super::ops::{Lowerer, Words, ZERO};
use super::saturate::{DOUBLED, ESTIMATES, HIGH_HALF, Keep};
use super::vector::word;
use crate::a64::parser::{Form, Gpr, Modifier, Operand, Shift, Vreg};

type Result<T> = std::result::Result<T, Diagnostic>;

type Test = (IrCond, Value, Value);

#[derive(Clone, Copy, PartialEq, Eq)]
pub(crate) struct Shape {
    pub(crate) count: u8,
    pub(crate) lane: u8,
}

impl Shape {
    pub(crate) fn bits(self) -> u32 {
        8 * self.lane as u32
    }

    pub(crate) fn half(self) -> Shape {
        Shape {
            count: self.count,
            lane: self.lane / 2,
        }
    }
}

pub(crate) fn mask(bits: u32) -> u32 {
    if bits >= 32 {
        u32::MAX
    } else {
        (1 << bits) - 1
    }
}

pub(crate) fn whole(v: Vreg) -> Words {
    (0..4).map(|w| Value::Reg(word(v, w))).collect()
}

pub(crate) fn inverse(c: IrCond) -> IrCond {
    match c {
        IrCond::Eq => IrCond::Ne,
        IrCond::Ne => IrCond::Eq,
        IrCond::Lt => IrCond::Ge,
        IrCond::Ge => IrCond::Lt,
        IrCond::Ltu => IrCond::Geu,
        IrCond::Geu => IrCond::Ltu,
        IrCond::Gt => IrCond::Le,
        IrCond::Le => IrCond::Gt,
        IrCond::Gtu => IrCond::Leu,
        IrCond::Leu => IrCond::Gtu,
    }
}

const LONG: &[&str] = &[
    "saddl", "uaddl", "ssubl", "usubl", "smull", "umull", "smlal", "umlal", "smlsl", "umlsl",
    "sabdl", "uabdl", "sabal", "uabal",
];
const WIDE: &[&str] = &["saddw", "uaddw", "ssubw", "usubw"];
const WIDEN: &[&str] = &["sshll", "ushll", "sxtl", "uxtl", "shll"];
const NARROW: &[&str] = &[
    "xtn", "sqxtn", "uqxtn", "sqxtun", "shrn", "rshrn", "sqshrn", "uqshrn", "sqshrun", "sqrshrn",
    "uqrshrn", "sqrshrun",
];
/// Float instructions whose scalar forms work as one lane.
const ONE_LANE: &[&str] = &[
    "fabd", "fmulx", "fcmeq", "fcmgt", "fcmge", "fcmle", "fcmlt", "facge", "facgt",
];
const FLOAT_LONG: &[&str] = &["fcvtl", "fcvtn", "fcvtxn", "fmlal", "fmlsl"];

impl Lowerer<'_> {
    /// Lowers `mnemonic` if it is a NEON instruction; `Ok(false)` leaves it to the scalar code.
    pub(crate) fn neon(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        if matches!(mnemonic, "tbl" | "tbx") {
            self.table(mnemonic, ops)?;
            return Ok(true);
        }
        if ops.iter().any(|o| matches!(o, Operand::List(_))) {
            self.structure(mnemonic, ops)?;
            return Ok(true);
        }
        let vector = ops.iter().any(|o| {
            matches!(
                o,
                Operand::Vector(Vreg {
                    form: Form::Lanes(..) | Form::Element(..),
                    ..
                })
            )
        });
        let (base, high) = match mnemonic.strip_suffix('2') {
            Some(b)
                if [LONG, WIDE, WIDEN, NARROW, FLOAT_LONG, DOUBLED, HIGH_HALF]
                    .iter()
                    .any(|set| set.contains(&b))
                    || b == "pmull" =>
            {
                (b, true)
            }
            _ => (mnemonic, false),
        };
        let float = mnemonic.starts_with('f') || mnemonic.ends_with("cvtf");
        if float && !vector && !ESTIMATES.contains(&base) && !ONE_LANE.contains(&base) {
            return Ok(false);
        }
        match base {
            "and" | "eor" | "bic" | "orn" | "bsl" | "bit" | "bif" | "orr"
                if !matches!(ops.get(1), Some(Operand::Imm(_))) =>
            {
                self.bitwise(base, ops)?
            }
            "orr" | "bic" => self.immediate(base, ops)?,
            "movi" if ops.len() == 3 => self.immediate(base, ops)?,
            "mvni" => self.immediate(base, ops)?,
            "fmov" => {
                let Some(Operand::Float(x)) = ops.get(1) else {
                    return Ok(false);
                };
                self.count(ops, &[2])?;
                let (d, shape) = self.arranged(ops, 0)?;
                let value = float_words(*x, shape.bits() as u8);
                let words = self.replicate(&value, shape.lane, d.bytes());
                self.write_vector(d, &words);
            }
            "smov" => {
                self.count(ops, &[2])?;
                let Some(Operand::Reg(g)) = ops.first() else {
                    return Err(self.error_at(0, "expected a general register"));
                };
                let Some(Operand::Vector(
                    e @ Vreg {
                        form: Form::Element(bytes, _),
                        ..
                    },
                )) = ops.get(1)
                else {
                    return Err(self.error_at(1, "expected an element such as `v0.h[1]`"));
                };
                let value = self.read_vector(*e);
                let words = self.extend(&value, *bytes, true, if g.wide { 2 } else { 1 });
                self.write(*g, &words);
            }
            "add" | "sub" | "mul" | "mla" | "mls" | "smax" | "smin" | "umax" | "umin" | "sabd"
            | "uabd" | "saba" | "uaba" | "cmeq" | "cmgt" | "cmge" | "cmhi" | "cmhs" | "cmtst"
            | "cmle" | "cmlt" | "sqadd" | "uqadd" | "sqsub" | "uqsub" | "shadd" | "uhadd"
            | "urhadd" | "srhadd" | "shsub" | "uhsub" | "sshl" | "ushl" | "srshl" | "urshl"
            | "sqrshl" | "uqrshl" | "sqdmulh" | "sqrdmulh" => self.elementwise(base, ops)?,
            "sqshl" | "uqshl" if matches!(ops.last(), Some(Operand::Vector(_))) => {
                self.elementwise(base, ops)?
            }
            "sqshl" | "uqshl" | "sqshlu" => self.saturating_shift(base, ops)?,
            "sqrdmlah" | "sqrdmlsh" => self.doubled_high_add(base, ops)?,
            "pmul" | "pmull" => self.polynomial(base, high, ops)?,
            "urecpe" | "ursqrte" => self.integer_estimate(base, ops)?,
            b if ESTIMATES.contains(&b) => self.estimate(b, ops)?,
            b if DOUBLED.contains(&b) => self.doubled_long(b, high, ops)?,
            b if HIGH_HALF.contains(&b) => self.high_half(b, high, ops)?,
            "addp" | "smaxp" | "umaxp" | "sminp" | "uminp" if ops.len() == 3 => {
                self.pairwise(base, ops)?
            }
            "abs" | "neg" | "sqabs" | "sqneg" | "suqadd" | "usqadd" | "mvn" | "not" | "cnt"
            | "rbit" | "rev16" | "rev32" | "rev64" | "clz" | "cls" => self.unary(base, ops)?,
            "shl" | "ushr" | "sshr" | "usra" | "ssra" | "srshr" | "urshr" | "srsra" | "ursra"
            | "sli" | "sri" => self.shift_lanes(base, ops)?,
            b if LONG.contains(&b) || WIDE.contains(&b) || WIDEN.contains(&b) => {
                self.long(b, high, ops)?
            }
            "saddlp" | "uaddlp" | "sadalp" | "uadalp" => self.pairwise_long(base, ops)?,
            b if NARROW.contains(&b) => self.narrow(b, high, ops)?,
            "uzp1" | "uzp2" | "zip1" | "zip2" | "trn1" | "trn2" | "ext" => {
                self.permute(base, ops)?
            }
            "addv" | "smaxv" | "umaxv" | "sminv" | "uminv" | "saddlv" | "uaddlv" | "addp" => {
                self.reduce(base, ops)?
            }
            _ if float => {
                return self.float_vector(base, high, ops);
            }
            _ => return Ok(false),
        }
        Ok(true)
    }

    pub(crate) fn arranged(&self, ops: &[Operand], i: usize) -> Result<(Vreg, Shape)> {
        match ops.get(i) {
            Some(Operand::Vector(v @ Vreg { form, .. })) => match *form {
                Form::Lanes(count, lane) => Ok((*v, Shape { count, lane })),
                Form::Scalar(lane) => Ok((*v, Shape { count: 1, lane })),
                Form::Alternate(lane, _) => {
                    let count = 8 / lane;
                    Ok((*v, Shape { count, lane }))
                }
                Form::Element(..) => Err(self.error_at(i, "expected a whole register")),
            },
            _ => Err(self.error_at(i, "expected a SIMD register such as `v0.4s`")),
        }
    }

    // An operand all lanes read: a register's words, an element repeated, or `#0`.
    pub(crate) fn operand(&mut self, ops: &[Operand], i: usize, shape: Shape) -> Result<Source> {
        match ops.get(i) {
            Some(Operand::Vector(
                e @ Vreg {
                    form: Form::Element(..),
                    ..
                },
            )) => Ok(Source::Each(self.read_vector(*e))),
            Some(Operand::Vector(v)) => {
                let (_, s) = self.arranged(ops, i)?;
                if s.lane != shape.lane {
                    return Err(self.error_at(i, "the lanes must be the same size"));
                }
                Ok(match v.form {
                    Form::Alternate(_, first) => Source::Alternate(whole(*v), first),
                    _ => Source::Lanes(whole(*v)),
                })
            }
            Some(Operand::Imm(n)) if self.caught.is_some() => {
                Ok(Source::Each(self.lane_number(*n, shape.lane)))
            }
            Some(Operand::Float(x)) if self.caught.is_some() => {
                Ok(Source::Each(float_words(*x, shape.bits() as u8)))
            }
            Some(Operand::Imm(0)) => Ok(Source::Each(vec![ZERO; (shape.lane as usize / 4).max(1)])),
            Some(Operand::Float(x)) if *x == 0.0 => {
                Ok(Source::Each(vec![ZERO; (shape.lane as usize / 4).max(1)]))
            }
            _ => Err(self.error_at(i, "expected a SIMD register")),
        }
    }

    pub(crate) fn lane_number(&self, n: i64, lane: u8) -> Words {
        match lane {
            1 | 2 => vec![Value::Imm(n as u32 & mask(8 * u32::from(lane)))],
            _ => self.imm(n, lane == 8),
        }
    }

    /// Lane `i` of `words` split into `lane`-byte lanes.
    fn get(&mut self, words: &[Value], lane: u8, i: u8, signed: bool) -> Words {
        match lane {
            16 => words[4 * i as usize..][..4].to_vec(),
            8 => vec![words[2 * i as usize], words[2 * i as usize + 1]],
            4 => vec![words[i as usize]],
            _ => {
                let bits = 8 * lane as u32;
                let per = 4 / lane;
                let source = words[(i / per) as usize];
                let at = bits * (i % per) as u32;
                if signed {
                    let up = if at + bits == 32 {
                        source
                    } else {
                        self.bin(BinOp::Sll, source, Value::Imm(32 - bits - at))
                    };
                    vec![self.bin(BinOp::Sra, up, Value::Imm(32 - bits))]
                } else {
                    let down = if at == 0 {
                        source
                    } else {
                        self.bin(BinOp::Srl, source, Value::Imm(at))
                    };
                    vec![if at + bits == 32 {
                        down
                    } else {
                        self.bin(BinOp::And, down, Value::Imm(mask(bits)))
                    }]
                }
            }
        }
    }

    pub(crate) fn lane(&mut self, source: &Source, lane: u8, i: u8, signed: bool) -> Words {
        match source {
            Source::Lanes(words) => self.get(words, lane, i, signed),
            Source::Alternate(words, first) => self.get(words, lane, 2 * i + first, signed),
            Source::Each(value) if lane < 4 => {
                let bits = 8 * lane as u32;
                let v = value[0];
                if signed {
                    let up = self.bin(BinOp::Sll, v, Value::Imm(32 - bits));
                    vec![self.bin(BinOp::Sra, up, Value::Imm(32 - bits))]
                } else {
                    vec![v]
                }
            }
            Source::Each(value) => value.clone(),
        }
    }

    /// The words of `out`, lane `k` given by `f`.
    pub(crate) fn build(&mut self, out: Shape, mut f: impl FnMut(&mut Self, u8) -> Words) -> Words {
        let per = (4 / out.lane).max(1);
        let group = (out.lane as usize / 4).max(1);
        let mut words = Vec::new();
        for first in (0..out.count).step_by(per as usize) {
            let staged: Vec<Reg> = (0..group).map(|_| self.temp()).collect();
            for k in first..(first + per).min(out.count) {
                let mark = self.mark();
                self.at = k;
                let lane = f(self, k);
                if out.lane >= 4 {
                    for (&r, &v) in staged.iter().zip(&lane) {
                        self.mov(r, v);
                    }
                } else {
                    let bits = out.bits();
                    let at = bits * (k - first) as u32;
                    let mut v = lane[0];
                    if at + bits < 32 {
                        v = self.bin(BinOp::And, v, Value::Imm(mask(bits)));
                    }
                    if at > 0 {
                        v = self.bin(BinOp::Sll, v, Value::Imm(at));
                    }
                    if k > first {
                        v = self.bin(BinOp::Or, Value::Reg(staged[0]), v);
                    }
                    self.mov(staged[0], v);
                }
                self.release(mark);
            }
            words.extend(staged.into_iter().map(Value::Reg));
        }
        words
    }

    // Lane comparisons, as a test for `select` or `set`.

    pub(crate) fn less(&mut self, a: &[Value], b: &[Value], signed: bool) -> Test {
        let c = if signed { IrCond::Lt } else { IrCond::Ltu };
        if a.len() == 1 {
            return (c, a[0], b[0]);
        }
        let hi = self.set(c, a[1], b[1]);
        let same = self.set(IrCond::Eq, a[1], b[1]);
        let lo = self.set(IrCond::Ltu, a[0], b[0]);
        let low = self.bin(BinOp::And, same, lo);
        (IrCond::Ne, self.bin(BinOp::Or, hi, low), ZERO)
    }

    pub(crate) fn equal(&mut self, a: &[Value], b: &[Value]) -> Test {
        if a.len() == 1 {
            return (IrCond::Eq, a[0], b[0]);
        }
        let lo = self.bin(BinOp::Xor, a[0], b[0]);
        let hi = self.bin(BinOp::Xor, a[1], b[1]);
        (IrCond::Eq, self.bin(BinOp::Or, lo, hi), ZERO)
    }

    fn ones(&mut self, (c, a, b): Test, words: usize) -> Words {
        let bit = self.set(c, a, b);
        let all = self.bin(BinOp::Sub, ZERO, bit);
        vec![all; words]
    }

    pub(crate) fn choose(&mut self, test: Test, then: &[Value], otherwise: &[Value]) -> Words {
        then.iter()
            .zip(otherwise)
            .map(|(&t, &o)| self.select(test, t, o))
            .collect()
    }

    /// A signed lane as a word, kept just past the lane's width on either side.
    fn near_amount(&mut self, y: &[Value], lane: u8) -> Value {
        let past = 8 * i64::from(lane) + 1;
        let low = self.extend(y, lane.min(4), true, 1)[0];
        let low = self.clamp(low, -past, past);
        let Some(&high) = y.get(1) else {
            return low;
        };
        let fits = self.bin(BinOp::Sra, y[0], Value::Imm(31));
        let far = self.select(
            (IrCond::Lt, high, ZERO),
            Value::Imm(-past as u32),
            Value::Imm(past as u32),
        );
        self.select((IrCond::Eq, high, fits), low, far)
    }

    pub(crate) fn negative(&mut self, a: &[Value]) -> Test {
        (IrCond::Lt, a[a.len() - 1], ZERO)
    }

    pub(crate) fn difference(&mut self, a: &[Value], b: &[Value], signed: bool) -> Words {
        let below = self.less(a, b, signed);
        let down = self.sub(b, a);
        let up = self.sub(a, b);
        self.choose(below, &down, &up)
    }

    pub(crate) fn clamp(&mut self, v: Value, lo: i64, hi: i64) -> Value {
        let lo = Value::Imm(lo as u32);
        let hi = Value::Imm(hi as u32);
        let floor = self.select((IrCond::Lt, v, lo), lo, v);
        self.select((IrCond::Gt, floor, hi), hi, floor)
    }

    fn bitwise(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let (d, _) = self.arranged(ops, 0)?;
        let (n, _) = self.arranged(ops, 1)?;
        let (m, _) = self.arranged(ops, 2)?;
        let words = d.bytes() / 4;
        let mut out = Vec::new();
        for w in 0..words {
            let (dv, a, b) = (
                Value::Reg(word(d, w)),
                Value::Reg(word(n, w)),
                Value::Reg(word(m, w)),
            );
            let not = |s: &mut Self, x: Value| s.bin(BinOp::Xor, x, Value::Imm(u32::MAX));
            let r = match mnemonic {
                "and" => self.bin(BinOp::And, a, b),
                "orr" => self.bin(BinOp::Or, a, b),
                "eor" => self.bin(BinOp::Xor, a, b),
                "bic" => {
                    let nb = not(self, b);
                    self.bin(BinOp::And, a, nb)
                }
                "orn" => {
                    let nb = not(self, b);
                    self.bin(BinOp::Or, a, nb)
                }
                // bsl picks n where d is set; bit inserts n where m is set, bif where it isn't.
                _ => {
                    let (sel, x, y) = match mnemonic {
                        "bsl" => (dv, a, b),
                        "bit" => (b, a, dv),
                        _ => (b, dv, a),
                    };
                    let diff = self.bin(BinOp::Xor, x, y);
                    let picked = self.bin(BinOp::And, diff, sel);
                    self.bin(BinOp::Xor, y, picked)
                }
            };
            let t = self.temp();
            self.mov(t, r);
            out.push(Value::Reg(t));
        }
        self.write_vector(d, &out);
        Ok(())
    }

    // `movi`/`mvni` with a shift, and `orr`/`bic` with an immediate.
    fn immediate(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2, 3])?;
        let (d, shape) = self.arranged(ops, 0)?;
        let imm = self.int(ops, 1, 0, 0xFF)? as u32;
        let value = match ops.get(2) {
            None => imm,
            Some(Operand::Modifier(Modifier::Shift(Shift::Lsl, s))) => imm << s,
            Some(Operand::Modifier(Modifier::Msl(s))) => imm << s | mask(*s as u32),
            _ => return Err(self.error_at(2, "expected `lsl #n` or `msl #n`")),
        };
        let value = match mnemonic {
            "mvni" | "bic" => !value & mask(shape.bits()),
            _ => value,
        };
        let lane = vec![Value::Imm(value)];
        let pattern = self.replicate(&lane, shape.lane, d.bytes());
        let words = match mnemonic {
            "orr" | "bic" => {
                let current = self.read_vector(d);
                let op = if mnemonic == "orr" {
                    BinOp::Or
                } else {
                    BinOp::And
                };
                self.logic(op, &current, &pattern)
            }
            _ => pattern,
        };
        self.write_vector(d, &words);
        Ok(())
    }

    fn elementwise(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let (d, shape) = self.arranged(ops, 0)?;
        let a = self.operand(ops, 1, shape)?;
        let b = self.operand(ops, 2, shape)?;
        let acc = Source::Lanes(whole(d));
        let bits = shape.bits();
        let words = (shape.lane as usize / 4).max(1);
        let signed =
            mnemonic.starts_with('s') || matches!(mnemonic, "cmgt" | "cmge" | "cmle" | "cmlt");
        if mnemonic.ends_with("dmulh") && !matches!(shape.lane, 2 | 4) {
            return Err(self.error_at(0, "expected halfword or word lanes"));
        }
        if matches!(mnemonic, "add" | "sub") && shape.lane < 4 {
            let r = self.packed_add(mnemonic == "add", d, shape, &a, &b);
            self.write_vector(d, &r);
            return Ok(());
        }
        let r = self.build(shape, |s, k| {
            let x = s.lane(&a, shape.lane, k, signed);
            let y = s.lane(&b, shape.lane, k, signed);
            match mnemonic {
                "add" => s.add(&x, &y),
                "sub" => s.sub(&x, &y),
                "mul" => s.mul(&x, &y),
                "mla" | "mls" => {
                    let p = s.mul(&x, &y);
                    let z = s.lane(&acc, shape.lane, k, false);
                    if mnemonic == "mla" {
                        s.add(&z, &p)
                    } else {
                        s.sub(&z, &p)
                    }
                }
                "smax" | "umax" => {
                    let t = s.less(&x, &y, signed);
                    s.choose(t, &y, &x)
                }
                "smin" | "umin" => {
                    let t = s.less(&x, &y, signed);
                    s.choose(t, &x, &y)
                }
                "sabd" | "uabd" => s.difference(&x, &y, signed),
                "saba" | "uaba" => {
                    let diff = s.difference(&x, &y, signed);
                    let z = s.lane(&acc, shape.lane, k, false);
                    s.add(&z, &diff)
                }
                "cmeq" => {
                    let t = s.equal(&x, &y);
                    s.ones(t, words)
                }
                "cmgt" | "cmhi" => {
                    let t = s.less(&y, &x, signed);
                    s.ones(t, words)
                }
                "cmge" | "cmhs" => {
                    let (c, p, q) = s.less(&x, &y, signed);
                    s.ones((inverse(c), p, q), words)
                }
                "cmle" => {
                    let (c, p, q) = s.less(&y, &x, signed);
                    s.ones((inverse(c), p, q), words)
                }
                "cmlt" => {
                    let t = s.less(&x, &y, signed);
                    s.ones(t, words)
                }
                "cmtst" => {
                    let both = s.logic(BinOp::And, &x, &y);
                    let (c, p, q) = s.is_zero(&both);
                    s.ones((inverse(c), p, q), words)
                }
                "sqadd" | "uqadd" | "sqsub" | "uqsub" => {
                    s.bounded_add(mnemonic.ends_with("add"), signed, &x, &y, bits)
                }
                "sqdmulh" | "sqrdmulh" => {
                    vec![s.doubled_high(mnemonic == "sqrdmulh", shape.lane, x[0], y[0])]
                }
                "shadd" | "uhadd" | "urhadd" | "srhadd" | "shsub" | "uhsub" => {
                    let kind = if signed { Shift::Asr } else { Shift::Lsr };
                    if shape.lane < 4 {
                        let mut r = if mnemonic.contains("sub") {
                            s.sub(&x, &y)[0]
                        } else {
                            s.add(&x, &y)[0]
                        };
                        if mnemonic.contains('r') {
                            r = s.bin(BinOp::Add, r, Value::Imm(1));
                        }
                        return vec![s.bin(BinOp::Sra, r, Value::Imm(1))];
                    }
                    let hx = s.shift_const(kind, &x, 1);
                    let hy = s.shift_const(kind, &y, 1);
                    let low = match mnemonic {
                        "urhadd" | "srhadd" => s.bin(BinOp::Or, x[0], y[0]),
                        "shsub" | "uhsub" => {
                            let nx = s.bin(BinOp::Xor, x[0], Value::Imm(u32::MAX));
                            s.bin(BinOp::And, nx, y[0])
                        }
                        _ => s.bin(BinOp::And, x[0], y[0]),
                    };
                    let mut low = vec![s.bin(BinOp::And, low, Value::Imm(1))];
                    low.resize(words, ZERO);
                    if mnemonic.contains("sub") {
                        let r = s.sub(&hx, &hy);
                        s.sub(&r, &low)
                    } else {
                        let r = s.add(&hx, &hy);
                        s.add(&r, &low)
                    }
                }
                _ => {
                    // The low byte of each `b` lane, signed, shifts left or right; for SVE it is
                    // the whole lane.
                    let amount = if s.caught.is_some() {
                        s.near_amount(&y, shape.lane)
                    } else {
                        s.extend(&y, 1, true, 1)[0]
                    };
                    let keep = Keep {
                        signed,
                        rounds: mnemonic.contains("rshl"),
                        saturates: mnemonic.contains('q'),
                    };
                    s.shift_by(&x, amount, bits, keep)
                }
            }
        });
        self.write_vector(d, &r);
        Ok(())
    }

    /// `x + y` or `x - y`, kept within a lane.
    pub(crate) fn bounded_add(
        &mut self,
        add: bool,
        signed: bool,
        x: &[Value],
        y: &[Value],
        bits: u32,
    ) -> Words {
        if signed && bits >= 32 {
            return self.saturating_add(add, x, y);
        }
        let r = if add { self.add(x, y) } else { self.sub(x, y) };
        if bits < 32 {
            let half = 1i64 << (bits - 1);
            let (lo, hi) = if signed {
                (-half, half - 1)
            } else {
                (0, 2 * half - 1)
            };
            let kept = self.clamp(r[0], lo, hi);
            self.saturates((IrCond::Ne, kept, r[0]));
            return vec![kept];
        }
        let past = if add {
            self.less(&r, x, false)
        } else {
            self.less(x, y, false)
        };
        self.saturates(past);
        let far = if add { Value::Imm(u32::MAX) } else { ZERO };
        self.choose(past, &vec![far; x.len()], &r)
    }

    // The value a signed saturating op gives on overflow: the far end on `x`'s side.
    pub(crate) fn saturated(&mut self, x: &[Value], words: usize) -> Words {
        let neg = self.negative(x);
        let mut low = vec![ZERO; words];
        low[words - 1] = Value::Imm(SIGN);
        let mut high = vec![Value::Imm(u32::MAX); words];
        high[words - 1] = Value::Imm(SIGN - 1);
        self.choose(neg, &low, &high)
    }

    // Bytes and halfwords add a word at a time, keeping carries out of the top bit of each lane.
    fn packed_add(&mut self, add: bool, d: Vreg, shape: Shape, a: &Source, b: &Source) -> Words {
        let top = if shape.lane == 1 {
            0x8080_8080
        } else {
            0x8000_8000
        };
        let low = Value::Imm(!top);
        let top = Value::Imm(top);
        let words = (d.bytes() as usize).div_ceil(4);
        let spread = |s: &mut Self, source: &Source| -> Words {
            match source {
                Source::Lanes(w) => w[..words].to_vec(),
                Source::Each(v) => s.replicate(v, shape.lane, d.bytes()),
                Source::Alternate(..) => {
                    s.build(shape, |s, k| s.lane(source, shape.lane, k, false))
                }
            }
        };
        let a = spread(self, a);
        let b = spread(self, b);
        (0..words)
            .map(|w| {
                let (x, y) = (a[w], b[w]);
                let r = if add {
                    let lx = self.bin(BinOp::And, x, low);
                    let ly = self.bin(BinOp::And, y, low);
                    let sum = self.bin(BinOp::Add, lx, ly);
                    let tops = self.bin(BinOp::Xor, x, y);
                    let tops = self.bin(BinOp::And, tops, top);
                    self.bin(BinOp::Xor, sum, tops)
                } else {
                    let hx = self.bin(BinOp::Or, x, top);
                    let ly = self.bin(BinOp::And, y, low);
                    let diff = self.bin(BinOp::Sub, hx, ly);
                    let ny = self.bin(BinOp::Xor, y, Value::Imm(u32::MAX));
                    let tops = self.bin(BinOp::Xor, x, ny);
                    let tops = self.bin(BinOp::And, tops, top);
                    self.bin(BinOp::Xor, diff, tops)
                };
                let t = self.temp();
                self.mov(t, r);
                Value::Reg(t)
            })
            .collect()
    }

    fn pairwise(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        let (d, shape) = self.arranged(ops, 0)?;
        let a = self.operand(ops, 1, shape)?;
        let b = self.operand(ops, 2, shape)?;
        let signed = mnemonic.starts_with('s');
        let half = shape.count / 2;
        let r = self.build(shape, |s, k| {
            let (src, i) = if k < half {
                (&a, 2 * k)
            } else {
                (&b, 2 * (k - half))
            };
            let x = s.lane(src, shape.lane, i, signed);
            let y = s.lane(src, shape.lane, i + 1, signed);
            s.combine(mnemonic, &x, &y, signed)
        });
        self.write_vector(d, &r);
        Ok(())
    }

    pub(crate) fn combine(
        &mut self,
        mnemonic: &str,
        x: &[Value],
        y: &[Value],
        signed: bool,
    ) -> Words {
        if mnemonic.contains("max") {
            let t = self.less(x, y, signed);
            self.choose(t, y, x)
        } else if mnemonic.contains("min") {
            let t = self.less(x, y, signed);
            self.choose(t, x, y)
        } else {
            self.add(x, y)
        }
    }

    fn unary(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let (d, shape) = self.arranged(ops, 0)?;
        let (n, _) = self.arranged(ops, 1)?;
        let a = Source::Lanes(whole(n));
        let bits = shape.bits();
        let r = match mnemonic {
            "mvn" | "not" => {
                let src = self.read_vector(n);
                self.not(&src)
            }
            "cnt" => {
                let src = self.read_vector(n);
                src.iter().map(|&x| self.bits_in_bytes(x)).collect()
            }
            "rbit" => {
                let src = self.read_vector(n);
                let words = Shape {
                    count: src.len() as u8,
                    lane: 4,
                };
                self.build(words, |s, k| vec![s.reverse_in_bytes(src[k as usize])])
            }
            "rev16" | "rev32" | "rev64" => {
                let container: u8 = mnemonic[3..].parse::<u8>().unwrap_or(64) / 8;
                let group = container / shape.lane;
                self.build(shape, |s, k| {
                    let i = k / group * group + (group - 1 - k % group);
                    s.lane(&a, shape.lane, i, false)
                })
            }
            _ => {
                let signed = matches!(
                    mnemonic,
                    "abs" | "neg" | "cls" | "sqabs" | "sqneg" | "usqadd"
                );
                let acc = Source::Lanes(whole(d));
                self.build(shape, |s, k| {
                    let x = s.lane(&a, shape.lane, k, signed);
                    match mnemonic {
                        "abs" => {
                            let neg = s.neg(&x);
                            let t = s.negative(&x);
                            s.choose(t, &neg, &x)
                        }
                        "neg" => s.neg(&x),
                        "suqadd" | "usqadd" => {
                            let z = s.lane(&acc, shape.lane, k, !signed);
                            s.mixed_add(&z, &x, bits, signed)
                        }
                        "sqabs" | "sqneg" => {
                            let zero = vec![ZERO; x.len()];
                            let neg = if shape.lane < 4 {
                                let r = s.neg(&x);
                                let kept = s.clamp(r[0], -(1 << 31), (1 << (bits - 1)) - 1);
                                s.saturates((IrCond::Ne, kept, r[0]));
                                vec![kept]
                            } else {
                                s.saturating_add(false, &zero, &x)
                            };
                            if mnemonic == "sqneg" {
                                return neg;
                            }
                            let t = s.negative(&x);
                            s.choose(t, &neg, &x)
                        }
                        "clz" | "cls" => {
                            let mut v = x[0];
                            if mnemonic == "cls" {
                                let sign = s.bin(BinOp::Sra, v, Value::Imm(31));
                                v = s.bin(BinOp::Xor, v, sign);
                            }
                            let zeros = s.bin(BinOp::Clz, v, ZERO);
                            let fixed = 32 - bits + (mnemonic == "cls") as u32;
                            vec![s.bin(BinOp::Sub, zeros, Value::Imm(fixed))]
                        }
                        _ => unreachable!(),
                    }
                })
            }
        };
        self.write_vector(d, &r);
        Ok(())
    }

    fn shift_lanes(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let (d, shape) = self.arranged(ops, 0)?;
        let (n, _) = self.arranged(ops, 1)?;
        let bits = shape.bits();
        let left = matches!(mnemonic, "shl" | "sli");
        let (lo, hi) = if left { (0, bits - 1) } else { (1, bits) };
        let amount = self.int(ops, 2, lo as i64, hi as i64)? as u32;
        let a = Source::Lanes(whole(n));
        let acc = Source::Lanes(whole(d));
        let signed = mnemonic.starts_with('s') && mnemonic != "sli" && mnemonic != "sri";
        let words = (shape.lane as usize / 4).max(1);
        let r = self.build(shape, |s, k| {
            let x = s.lane(&a, shape.lane, k, signed);
            let right = |s: &mut Self, x: &[Value], by: u32| -> Words {
                if by >= bits {
                    if signed {
                        s.shift_const(Shift::Asr, x, bits - 1)
                    } else {
                        vec![ZERO; words]
                    }
                } else if signed {
                    s.shift_const(Shift::Asr, x, by)
                } else {
                    s.shift_const(Shift::Lsr, x, by)
                }
            };
            match mnemonic {
                "shl" => s.shift_const(Shift::Lsl, &x, amount),
                "ushr" | "sshr" => right(s, &x, amount),
                "usra" | "ssra" => {
                    let r = right(s, &x, amount);
                    let z = s.lane(&acc, shape.lane, k, false);
                    s.add(&z, &r)
                }
                "srshr" | "urshr" | "srsra" | "ursra" => {
                    let r = right(s, &x, amount);
                    let bit = right(s, &x, amount - 1);
                    let mut one = vec![ZERO; words];
                    one[0] = Value::Imm(1);
                    let bit = s.logic(BinOp::And, &bit, &one);
                    let r = s.add(&r, &bit);
                    if mnemonic.ends_with("sra") {
                        let z = s.lane(&acc, shape.lane, k, false);
                        s.add(&z, &r)
                    } else {
                        r
                    }
                }
                _ => {
                    // sli keeps the destination's low `amount` bits; sri its high ones.
                    let z = s.lane(&acc, shape.lane, k, false);
                    let full = s.imm(if bits == 64 { -1 } else { mask(bits) as i64 }, words == 2);
                    let moved = if mnemonic == "sli" {
                        s.shift_const(Shift::Lsl, &x, amount)
                    } else if amount >= bits {
                        vec![ZERO; words]
                    } else {
                        s.shift_const(Shift::Lsr, &x, amount)
                    };
                    let field = if mnemonic == "sli" {
                        s.shift_const(Shift::Lsl, &full, amount)
                    } else if amount >= bits {
                        vec![ZERO; words]
                    } else {
                        s.shift_const(Shift::Lsr, &full, amount)
                    };
                    let keep = s.not(&field);
                    let kept = s.logic(BinOp::And, &z, &keep);
                    s.logic(BinOp::Or, &kept, &moved)
                }
            }
        });
        self.write_vector(d, &r);
        Ok(())
    }

    // Widening ops: `out` lanes from half-width ones, the low or (with `2`) the high half.
    fn long(&mut self, mnemonic: &str, high: bool, ops: &[Operand]) -> Result<()> {
        let alias = matches!(mnemonic, "sxtl" | "uxtl");
        let shifted = WIDEN.contains(&mnemonic);
        self.count(ops, &[if alias { 2 } else { 3 }])?;
        let (d, out) = self.arranged(ops, 0)?;
        let narrow = out.half();
        let wide = WIDE.contains(&mnemonic);
        let signed = mnemonic.starts_with('s');
        let offset = if high { out.count } else { 0 };
        let (a, a_lane) = if wide {
            (self.operand(ops, 1, out)?, out.lane)
        } else {
            (self.operand(ops, 1, narrow)?, narrow.lane)
        };
        let b = if shifted {
            None
        } else {
            Some(self.operand(ops, 2, narrow)?)
        };
        let amount = if shifted && !alias {
            // `shll` shifts by the whole width of the source's lanes.
            let bits = narrow.bits() as i64;
            let (least, most) = if mnemonic == "shll" {
                (bits, bits)
            } else {
                (0, bits - 1)
            };
            self.int(ops, 2, least, most)? as u32
        } else {
            0
        };
        let acc = Source::Lanes(whole(d));
        let words = (out.lane as usize / 4).max(1);
        let r = self.build(out, |s, k| {
            let ext = |s: &mut Self, src: &Source, lane: u8, i: u8| -> Words {
                let v = s.lane(src, lane, i, signed);
                if words == 2 && lane == 4 {
                    s.extend(&v, 4, signed, 2)
                } else {
                    v
                }
            };
            let x = if wide {
                ext(s, &a, a_lane, k)
            } else {
                let i = if matches!(a, Source::Each(_)) {
                    0
                } else {
                    offset + k
                };
                ext(s, &a, a_lane, i)
            };
            let Some(b) = &b else {
                return s.shift_const(Shift::Lsl, &x, amount);
            };
            let i = if matches!(b, Source::Each(_)) {
                0
            } else {
                offset + k
            };
            let y = ext(s, b, narrow.lane, i);
            let z = |s: &mut Self| s.lane(&acc, out.lane, k, false);
            match mnemonic {
                "saddl" | "uaddl" | "saddw" | "uaddw" => s.add(&x, &y),
                "ssubl" | "usubl" | "ssubw" | "usubw" => s.sub(&x, &y),
                "smull" | "umull" => s.mul(&x, &y),
                "smlal" | "umlal" => {
                    let p = s.mul(&x, &y);
                    let z = z(s);
                    s.add(&z, &p)
                }
                "smlsl" | "umlsl" => {
                    let p = s.mul(&x, &y);
                    let z = z(s);
                    s.sub(&z, &p)
                }
                "sabdl" | "uabdl" => s.difference(&x, &y, signed),
                _ => {
                    let diff = s.difference(&x, &y, signed);
                    let z = z(s);
                    s.add(&z, &diff)
                }
            }
        });
        self.write_vector(d, &r);
        Ok(())
    }

    fn pairwise_long(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let (d, out) = self.arranged(ops, 0)?;
        let narrow = out.half();
        let (n, _) = self.arranged(ops, 1)?;
        let a = Source::Lanes(whole(n));
        let acc = Source::Lanes(whole(d));
        let signed = mnemonic.starts_with('s');
        let words = (out.lane as usize / 4).max(1);
        let r = self.build(out, |s, k| {
            let mut pair = Vec::new();
            for i in [2 * k, 2 * k + 1] {
                let v = s.lane(&a, narrow.lane, i, signed);
                pair.push(if words == 2 {
                    s.extend(&v, 4, signed, 2)
                } else {
                    v
                });
            }
            let sum = s.add(&pair[0], &pair[1]);
            if mnemonic.contains("dal") {
                let z = s.lane(&acc, out.lane, k, false);
                s.add(&z, &sum)
            } else {
                sum
            }
        });
        self.write_vector(d, &r);
        Ok(())
    }

    // Narrowing ops write the low half, or with `2` the high half and keep the low one.
    fn narrow(&mut self, mnemonic: &str, high: bool, ops: &[Operand]) -> Result<()> {
        let shifted = mnemonic.contains("shr");
        self.count(ops, &[if shifted { 3 } else { 2 }])?;
        let (d, dshape) = self.arranged(ops, 0)?;
        let (n, wide) = self.arranged(ops, 1)?;
        let out = Shape {
            count: wide.count,
            lane: dshape.lane,
        };
        let amount = if shifted {
            self.int(ops, 2, 1, out.bits() as i64)? as u32
        } else {
            0
        };
        let a = Source::Lanes(whole(n));
        let bits = out.bits();
        let saturates = mnemonic.contains('q');
        let signed = saturates && mnemonic.starts_with('s');
        let kind = if signed { Shift::Asr } else { Shift::Lsr };
        let r = self.build(out, |s, k| {
            let mut x = s.lane(&a, wide.lane, k, signed);
            if amount > 0 {
                let mut r = s.shift_const(kind, &x, amount);
                if mnemonic.contains("rshr") {
                    let bit = s.shift_const(kind, &x, amount - 1);
                    let mut one = vec![ZERO; x.len()];
                    one[0] = s.bin(BinOp::And, bit[0], Value::Imm(1));
                    r = s.add(&r, &one);
                }
                x = r;
            }
            if saturates {
                vec![s.saturate_to(&x, bits, signed, signed && !mnemonic.contains("un"))]
            } else {
                vec![x[0]]
            }
        });
        self.write_half(d, high, &r);
        Ok(())
    }

    // Writes a 64-bit result to the low half, clearing the high one, or to the high half.
    pub(crate) fn write_half(&mut self, d: Vreg, high: bool, words: &[Value]) {
        if high {
            for (w, &v) in words.iter().enumerate() {
                self.mov(word(d, 2 + w as u8), v);
            }
        } else if matches!(d.form, Form::Scalar(_)) {
            self.write_vector(d, words);
        } else {
            let low = Vreg {
                form: Form::Scalar(8),
                ..d
            };
            self.write_vector(low, words);
        }
    }

    fn permute(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[if mnemonic == "ext" { 4 } else { 3 }])?;
        let (d, shape) = self.arranged(ops, 0)?;
        let (n, _) = self.arranged(ops, 1)?;
        let (m, _) = self.arranged(ops, 2)?;
        let a = Source::Lanes(whole(n));
        let b = Source::Lanes(whole(m));
        let r = if mnemonic == "ext" {
            let total = d.bytes();
            let imm = self.int(ops, 3, 0, total as i64 - 1)? as u8;
            let lane = [4u8, 2, 1]
                .into_iter()
                .find(|g| imm.is_multiple_of(*g))
                .unwrap_or(1);
            let count = total / lane;
            let shape = Shape { count, lane };
            self.build(shape, |s, k| {
                let i = k + imm / lane;
                if i < count {
                    s.lane(&a, lane, i, false)
                } else {
                    s.lane(&b, lane, i - count, false)
                }
            })
        } else {
            let odd = mnemonic.ends_with('2') as u8;
            let half = shape.count / 2;
            self.build(shape, |s, k| {
                let (src, i) = match &mnemonic[..3] {
                    "uzp" if k < half => (&a, 2 * k + odd),
                    "uzp" => (&b, 2 * (k - half) + odd),
                    "zip" => (if k % 2 == 0 { &a } else { &b }, odd * half + k / 2),
                    _ => (if k % 2 == 0 { &a } else { &b }, k - k % 2 + odd),
                };
                s.lane(src, shape.lane, i, false)
            })
        };
        self.write_vector(d, &r);
        Ok(())
    }

    // Across-lane ops into a scalar, one lane at a time into an accumulator.
    fn reduce(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let (d, out) = self.arranged(ops, 0)?;
        let (n, shape) = self.arranged(ops, 1)?;
        let long = mnemonic.ends_with("lv");
        let expected = if long { shape.lane * 2 } else { shape.lane };
        if out.lane != expected {
            return Err(self.error_at(0, "the result has the wrong size for these lanes"));
        }
        let a = Source::Lanes(whole(n));
        let signed = mnemonic.starts_with('s');
        let words = (out.lane as usize / 4).max(1);
        let acc: Vec<Reg> = (0..words).map(|_| self.temp()).collect();
        let held: Words = acc.iter().map(|&r| Value::Reg(r)).collect();
        for k in 0..shape.count {
            let mark = self.mark();
            let mut x = self.lane(&a, shape.lane, k, signed);
            if words == 2 && shape.lane == 4 {
                x = self.extend(&x, 4, signed, 2);
            }
            let next = if k == 0 {
                x
            } else {
                self.combine(mnemonic, &held, &x, signed)
            };
            for (&r, &v) in acc.iter().zip(&next) {
                self.mov(r, v);
            }
            self.release(mark);
        }
        self.write_vector(d, &held);
        Ok(())
    }

    /// The f32 `z` plus or minus the product of the f16 `x` and `y`, rounded once.
    pub(crate) fn multiply_add_halves(
        &mut self,
        x: Words,
        y: Words,
        z: Words,
        minus: bool,
    ) -> Words {
        // Unlike in a conversion, FZ16 counts and AHP doesn't.
        let control = self.tracks.then_some(NO_INEXACT);
        let [x, y] = [x, y].map(|half| {
            let wide = self.fop(FloatOp::Widen, 16, half.clone(), control)[0];
            if self.float_mode != 0 || self.one_nan {
                return vec![wide];
            }
            // A signaling NaN stays one, so it wins over the quiet ones among the operands.
            let size = self.bin(BinOp::And, half[0], Value::Imm(0x7FFF));
            let past = self.bin(BinOp::Sub, size, Value::Imm(0x7C01));
            let signaling = self.set(IrCond::Ltu, past, Value::Imm(0x1FF));
            let loud = self.bin(BinOp::Xor, wide, Value::Imm(1 << 22));
            // With FPCR.DN `wide` has lost the payload, and without one it would be infinity.
            let payload = self.bin(BinOp::And, half[0], Value::Imm(0x1FF));
            let payload = self.bin(BinOp::Sll, payload, Value::Imm(13));
            let loud = self.bin(BinOp::Or, loud, payload);
            vec![self.select((IrCond::Ne, signaling, ZERO), loud, wide)]
        });
        let args = [x, y, z, vec![Value::Imm(minus.into())]].concat();
        self.fop(FloatOp::Fma, 32, args, None)
    }

    /// The sum, larger or smaller of two floats, as `faddv` or `fmaxnmp` takes it.
    pub(crate) fn combine_floats(&mut self, m: &str, x: &[Value], y: &[Value], bits: u8) -> Words {
        self.fop(op_of(m), bits, [x, y].concat(), control(m))
    }

    fn float_lanes(&self, shape: Shape, i: usize) -> Result<()> {
        if matches!(shape.lane, 2 | 4 | 8) {
            Ok(())
        } else {
            Err(self.error_at(i, "expected `h`, `s` or `d` lanes"))
        }
    }

    fn float_vector(&mut self, mnemonic: &str, high: bool, ops: &[Operand]) -> Result<bool> {
        let (d, shape) = self.arranged(ops, 0)?;
        let bits = shape.bits() as u8;
        let words = (shape.lane as usize / 4).max(1);
        match mnemonic {
            "fadd" | "fsub" | "fmul" | "fdiv" | "fmax" | "fmin" | "fmaxnm" | "fminnm" | "fabd"
            | "fmulx" | "fmla" | "fmls" | "fcmeq" | "fcmgt" | "fcmge" | "fcmle" | "fcmlt"
            | "facge" | "facgt" => {
                self.float_lanes_of_two(mnemonic, d, shape, ops)?;
            }
            "fmlal" | "fmlsl" => {
                self.float_multiply_long(mnemonic, high, d, shape, ops)?;
            }
            "faddp" | "fmaxp" | "fminp" | "fmaxnmp" | "fminnmp" => {
                self.float_pairs(mnemonic, d, shape, ops)?;
            }
            "fmaxv" | "fminv" | "fmaxnmv" | "fminnmv" => {
                self.float_across(mnemonic, d, bits, ops)?;
            }
            "fneg" | "fabs" => {
                self.float_signs(mnemonic, d, shape, ops)?;
            }
            "fsqrt" | "frintn" | "frinta" | "frintm" | "frintp" | "frintz" | "frintx"
            | "frinti" => {
                self.float_rounds(mnemonic, d, shape, ops)?;
            }
            "scvtf" | "ucvtf" => {
                self.floats_from_ints(mnemonic, d, shape, ops)?;
            }
            "fcvtl" => {
                self.float_lengthen(high, d, shape, ops)?;
            }
            "fcvtn" | "fcvtxn" => {
                self.float_narrow(mnemonic, high, d, shape, ops)?;
            }
            _ => {
                let Some(rest) = mnemonic.strip_prefix("fcvt") else {
                    return Ok(false);
                };
                let mut chars = rest.chars();
                let (Some(mode), Some(sign), None) = (chars.next(), chars.next(), chars.next())
                else {
                    return Ok(false);
                };
                let rounding = match mode {
                    'z' => None,
                    'n' => Some(0),
                    'a' => Some(AWAY),
                    'm' => Some(DOWN),
                    'p' => Some(UP),
                    _ => return Ok(false),
                };
                let signed = match sign {
                    's' => true,
                    'u' => false,
                    _ => return Ok(false),
                };
                self.count(ops, &[2, 3])?;
                self.float_lanes(shape, 0)?;
                let a = self.operand(ops, 1, shape)?;
                let fraction = self.fraction(ops, bits)?;
                let r = self.build(shape, |s, k| {
                    let x = s.lane(&a, shape.lane, k, false);
                    let (x, bits) = s.scaled_up(x, bits, fraction);
                    if shape.lane == 2 {
                        s.float_to_half(&x, bits, rounding, signed)
                    } else {
                        s.float_to_int(&x, bits, rounding, signed, words == 2)
                    }
                });
                self.write_vector(d, &r);
            }
        }
        Ok(true)
    }

    fn float_lanes_of_two(
        &mut self,
        mnemonic: &str,
        d: Vreg,
        shape: Shape,
        ops: &[Operand],
    ) -> Result<()> {
        let bits = shape.bits() as u8;
        let words = (shape.lane as usize / 4).max(1);

        self.count(ops, &[3])?;
        self.float_lanes(shape, 0)?;
        let a = self.operand(ops, 1, shape)?;
        let b = self.operand(ops, 2, shape)?;
        let acc = Source::Lanes(whole(d));
        let r = self.build(shape, |s, k| {
            let x = s.lane(&a, shape.lane, k, false);
            let y = s.lane(&b, shape.lane, k, false);
            match mnemonic {
                "fmla" | "fmls" => {
                    let z = s.lane(&acc, shape.lane, k, false);
                    let neg = Value::Imm((mnemonic == "fmls") as u32);
                    let args = [x, y, z, vec![neg]].concat();
                    s.fop(FloatOp::Fma, bits, args, None)
                }
                "fcmeq" | "fcmgt" | "fcmge" | "fcmle" | "fcmlt" | "facge" | "facgt" => {
                    let (x, y) = if mnemonic.starts_with("fac") {
                        (s.magnitude(&x, bits), s.magnitude(&y, bits))
                    } else {
                        (x, y)
                    };
                    let control = (mnemonic != "fcmeq").then_some(SIGNALING);
                    let order = s.fop(FloatOp::Compare, bits, [x, y].concat(), control)[0];
                    let test = match mnemonic {
                        "fcmeq" => (IrCond::Eq, order, Value::Imm(2)),
                        "fcmgt" | "facgt" => (IrCond::Eq, order, ZERO),
                        "fcmlt" => (IrCond::Eq, order, Value::Imm(1)),
                        "fcmle" => {
                            let o = s.bin(BinOp::Sub, order, Value::Imm(1));
                            (IrCond::Ltu, o, Value::Imm(2))
                        }
                        _ => {
                            let o = s.bin(BinOp::And, order, Value::Imm(1));
                            (IrCond::Eq, o, ZERO)
                        }
                    };
                    s.ones(test, words)
                }
                "fmulx" => s.multiply_extended(&x, &y, bits),
                _ => {
                    let r = s.fop(op_of(mnemonic), bits, [x, y].concat(), control(mnemonic));
                    if mnemonic == "fabd" {
                        s.magnitude(&r, bits)
                    } else {
                        r
                    }
                }
            }
        });
        self.write_vector(d, &r);
        Ok(())
    }

    fn float_multiply_long(
        &mut self,
        mnemonic: &str,
        high: bool,
        d: Vreg,
        shape: Shape,
        ops: &[Operand],
    ) -> Result<()> {
        self.count(ops, &[3])?;
        let half = shape.half();
        if shape.lane != 4 || self.arranged(ops, 1)?.1 != half {
            return Err(self.error_at(1, "the lanes must be half the result's"));
        }
        let a = self.operand(ops, 1, half)?;
        let b = self.operand(ops, 2, half)?;
        let acc = Source::Lanes(whole(d));
        let offset = if high { shape.count } else { 0 };
        let r = self.build(shape, |s, k| {
            let x = s.lane(&a, half.lane, offset + k, false);
            let y = s.lane(&b, half.lane, offset + k, false);
            let z = s.lane(&acc, shape.lane, k, false);
            s.multiply_add_halves(x, y, z, mnemonic == "fmlsl")
        });
        self.write_vector(d, &r);
        Ok(())
    }

    fn float_pairs(
        &mut self,
        mnemonic: &str,
        d: Vreg,
        shape: Shape,
        ops: &[Operand],
    ) -> Result<()> {
        let bits = shape.bits() as u8;

        if ops.len() == 2 {
            let (n, from) = self.arranged(ops, 1)?;
            let a = whole(n);
            let x = self.get(&a, from.lane, 0, false);
            let y = self.get(&a, from.lane, 1, false);
            let r = self.fop(op_of(mnemonic), bits, [x, y].concat(), control(mnemonic));
            self.write_vector(d, &r);
            return Ok(());
        }
        self.count(ops, &[3])?;
        self.float_lanes(shape, 0)?;
        let a = self.operand(ops, 1, shape)?;
        let b = self.operand(ops, 2, shape)?;
        let half = shape.count / 2;
        let r = self.build(shape, |s, k| {
            let (src, i) = if k < half {
                (&a, 2 * k)
            } else {
                (&b, 2 * (k - half))
            };
            let x = s.lane(src, shape.lane, i, false);
            let y = s.lane(src, shape.lane, i + 1, false);
            s.fop(op_of(mnemonic), bits, [x, y].concat(), control(mnemonic))
        });
        self.write_vector(d, &r);
        Ok(())
    }

    fn float_across(&mut self, mnemonic: &str, d: Vreg, bits: u8, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let (n, from) = self.arranged(ops, 1)?;
        if !matches!((from.count, from.lane), (4, 4) | (4 | 8, 2)) {
            return Err(self.error_at(1, "expected `.4h`, `.8h` or `.4s` lanes"));
        }
        let a = whole(n);
        let mut lanes: Vec<Words> = (0..from.count)
            .map(|k| self.get(&a, from.lane, k, false))
            .collect();
        while lanes.len() > 1 {
            lanes = (lanes.chunks(2))
                .map(|pair| self.fop(op_of(mnemonic), bits, pair.concat(), control(mnemonic)))
                .collect();
        }
        self.write_vector(d, &lanes[0]);
        Ok(())
    }

    fn float_signs(
        &mut self,
        mnemonic: &str,
        d: Vreg,
        shape: Shape,
        ops: &[Operand],
    ) -> Result<()> {
        let words = (shape.lane as usize / 4).max(1);

        self.count(ops, &[2])?;
        self.float_lanes(shape, 0)?;
        let (n, _) = self.arranged(ops, 1)?;
        let src = self.read_vector(n);
        let sign = if shape.lane == 2 { 0x8000_8000 } else { SIGN };
        let r = src
            .iter()
            .enumerate()
            .map(|(w, &x)| {
                if words == 2 && w % 2 == 0 {
                    x
                } else if mnemonic == "fneg" {
                    self.bin(BinOp::Xor, x, Value::Imm(sign))
                } else {
                    self.bin(BinOp::And, x, Value::Imm(!sign))
                }
            })
            .collect::<Words>();
        self.write_vector(d, &r);
        Ok(())
    }

    fn float_rounds(
        &mut self,
        mnemonic: &str,
        d: Vreg,
        shape: Shape,
        ops: &[Operand],
    ) -> Result<()> {
        let bits = shape.bits() as u8;

        self.count(ops, &[2])?;
        self.float_lanes(shape, 0)?;
        let a = self.operand(ops, 1, shape)?;
        let rounding = match mnemonic {
            "frintn" => Some(NO_INEXACT),
            "frinti" => Some(NO_INEXACT | CURRENT),
            "frinta" => Some(AWAY | NO_INEXACT),
            "frintm" => Some(DOWN | NO_INEXACT),
            "frintp" => Some(UP | NO_INEXACT),
            "frintz" => Some(ZERO_WARD | NO_INEXACT),
            "frintx" => Some(CURRENT),
            _ => None,
        };
        let r = self.build(shape, |s, k| {
            let x = s.lane(&a, shape.lane, k, false);
            match rounding {
                Some(c) => s.fop(FloatOp::Integral, bits, x, Some(c)),
                None => s.fop(FloatOp::Sqrt, bits, x, None),
            }
        });
        self.write_vector(d, &r);
        Ok(())
    }

    fn floats_from_ints(
        &mut self,
        mnemonic: &str,
        d: Vreg,
        shape: Shape,
        ops: &[Operand],
    ) -> Result<()> {
        let bits = shape.bits() as u8;
        let words = (shape.lane as usize / 4).max(1);

        self.count(ops, &[2, 3])?;
        self.float_lanes(shape, 0)?;
        let a = self.operand(ops, 1, shape)?;
        let fraction = self.fraction(ops, bits)?;
        let signed = mnemonic == "scvtf";
        let r = self.build(shape, |s, k| {
            let x = s.lane(&a, shape.lane, k, signed);
            s.fixed_to_float(&x, words == 2, bits, signed, None, fraction)
        });
        self.write_vector(d, &r);
        Ok(())
    }

    fn float_lengthen(&mut self, high: bool, d: Vreg, shape: Shape, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let (n, from) = self.arranged(ops, 1)?;
        if !matches!(from.lane, 2 | 4) || shape.lane != 2 * from.lane {
            return Err(self.error_at(1, "the lanes must be half the result's"));
        }
        let a = Source::Lanes(whole(n));
        let offset = if high { shape.count } else { 0 };
        let r = self.build(shape, |s, k| {
            let x = s.lane(&a, from.lane, offset + k, false);
            s.fop(FloatOp::Widen, from.bits() as u8, x, None)
        });
        self.write_vector(d, &r);
        Ok(())
    }

    fn float_narrow(
        &mut self,
        mnemonic: &str,
        high: bool,
        d: Vreg,
        shape: Shape,
        ops: &[Operand],
    ) -> Result<()> {
        self.count(ops, &[2])?;
        let (n, from) = self.arranged(ops, 1)?;
        let halves = from.lane == 4 && mnemonic == "fcvtn";
        if !halves && from.lane != 8 || shape.lane * 2 != from.lane {
            return Err(self.error_at(1, "the lanes must be twice the result's"));
        }
        let a = Source::Lanes(whole(n));
        let out = Shape {
            count: 8 / shape.lane,
            lane: shape.lane,
        };
        let r = self.build(out, |s, k| {
            let x = s.lane(&a, from.lane, k, false);
            if mnemonic == "fcvtxn" {
                s.narrow_to_odd(x)
            } else if halves {
                s.fop(FloatOp::Halve, 32, x, None)
            } else {
                s.fop(FloatOp::Narrow, 64, x, None)
            }
        });
        self.write_half(d, high, &r);
        Ok(())
    }

    pub(crate) fn magnitude(&mut self, x: &[Value], bits: u8) -> Words {
        let mut r = x.to_vec();
        let top = r.len() - 1;
        r[top] = self.bin(BinOp::And, x[top], Value::Imm(fields(bits).0 - 1));
        r
    }

    // Each index byte picks a table byte; one past the table gives 0, or for `tbx` keeps `d`.
    fn table(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let (d, shape) = self.arranged(ops, 0)?;
        let Some(Operand::List(regs)) = ops.get(1) else {
            return Err(self.error_at(1, "expected a register list such as `{ v1.16b }`"));
        };
        let table: Words = (regs.iter())
            .flat_map(|v| whole(*v).into_iter().take(v.bytes() as usize / 4))
            .collect();
        let (m, _) = self.arranged(ops, 2)?;
        let index = Source::Lanes(whole(m));
        let acc = Source::Lanes(whole(d));
        let limit = Value::Imm(4 * table.len() as u32);
        let r = self.build(shape, |s, k| {
            let i = s.lane(&index, 1, k, false)[0];
            let w = s.bin(BinOp::Srl, i, Value::Imm(2));
            let picked = s.pick_word(&table, w, 0, table.len());
            let byte = s.bin(BinOp::And, i, Value::Imm(3));
            let shift = s.bin(BinOp::Sll, byte, Value::Imm(3));
            let moved = s.bin(BinOp::Srl, picked, shift);
            let value = s.bin(BinOp::And, moved, Value::Imm(0xFF));
            let outside = if mnemonic == "tbx" {
                s.lane(&acc, 1, k, false)[0]
            } else {
                ZERO
            };
            vec![s.select((IrCond::Ltu, i, limit), value, outside)]
        });
        self.write_vector(d, &r);
        Ok(())
    }

    pub(crate) fn pick_word(&mut self, table: &[Value], w: Value, lo: usize, hi: usize) -> Value {
        if hi - lo == 1 {
            return table[lo];
        }
        let mid = (lo + hi) / 2;
        let left = self.pick_word(table, w, lo, mid);
        let right = self.pick_word(table, w, mid, hi);
        self.select((IrCond::Ltu, w, Value::Imm(mid as u32)), left, right)
    }

    // `ld1`-`ld4` and `st1`-`st4`, whole registers, single lanes and `ldNr` replicates.
    fn structure(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        let Some(Operand::List(regs)) = ops.first() else {
            return Err(self.error_at(0, "expected a register list such as `{ v0.4s }`"));
        };
        let regs = regs.clone();
        let load = mnemonic.starts_with("ld");
        let replicate = mnemonic.ends_with('r');
        let n: u8 = mnemonic[2..3]
            .parse()
            .map_err(|_| self.error(format!("unknown instruction `{mnemonic}`")))?;
        if !matches!(&mnemonic[..2], "ld" | "st")
            || mnemonic.len() != 3 + replicate as usize
            || !(1..=4).contains(&n)
            || (replicate && !load)
        {
            return Err(self.error(format!("unknown instruction `{mnemonic}`")));
        }
        if n > 1 && regs.len() != n as usize || regs.is_empty() || regs.len() > 4 {
            return Err(self.error_at(0, format!("`{mnemonic}` takes {n} registers")));
        }
        let post = match ops.get(2) {
            Some(Operand::Reg(g)) => Some(*g),
            _ => None,
        };
        let cut = if post.is_some() { 2 } else { ops.len() };
        self.count(ops, &[2, 3])?;
        let (base, offset, writeback) = self.address(&ops[..cut], 1)?;
        let Some(Operand::Mem { base: base_reg, .. }) = ops.get(1) else {
            unreachable!()
        };
        let base_reg = *base_reg;
        let first = regs[0];
        let lane = match first.form {
            Form::Lanes(_, b) | Form::Element(b, _) => b,
            Form::Scalar(_) | Form::Alternate(..) => {
                return Err(self.error_at(0, "expected lanes such as `v0.4s`"));
            }
        };
        let at = |k: u32| offset.wrapping_add(k as i32);
        match first.form {
            Form::Element(_, index) => {
                for (r, v) in regs.iter().enumerate() {
                    let start = at(r as u32 * lane as u32);
                    if load {
                        let words = self.load_lane(base, start, lane);
                        self.write_vector(*v, &words);
                    } else {
                        let e = Vreg {
                            form: Form::Element(lane, index),
                            ..*v
                        };
                        let words = self.read_vector(e);
                        self.store_lane(base, start, lane, &words);
                    }
                }
            }
            _ if replicate => {
                let mut values = Vec::new();
                for r in 0..regs.len() as u32 {
                    values.push(self.load_lane(base, at(r * lane as u32), lane));
                }
                for (v, value) in regs.iter().zip(values) {
                    let words = self.replicate(&value, lane, v.bytes());
                    self.write_vector(*v, &words);
                }
            }
            _ => {
                let bytes = first.bytes() as u32;
                let count = first.bytes() / lane;
                let total = bytes * regs.len() as u32;
                let shape = Shape { count, lane };
                if load {
                    let loaded: Words = (0..total / 4)
                        .map(|w| self.load_word(base, at(4 * w), 4))
                        .collect();
                    let memory = Source::Lanes(loaded);
                    let per = bytes as usize / 4;
                    let mut results = Vec::new();
                    for r in 0..regs.len() as u8 {
                        let words = if n == 1 {
                            let Source::Lanes(w) = &memory else {
                                unreachable!()
                            };
                            w[r as usize * per..(r as usize + 1) * per].to_vec()
                        } else {
                            self.build(shape, |s, k| s.lane(&memory, lane, k * n + r, false))
                        };
                        results.push(words);
                    }
                    for (v, words) in regs.iter().zip(results) {
                        self.write_vector(*v, &words);
                    }
                } else {
                    let sources: Vec<Source> =
                        regs.iter().map(|v| Source::Lanes(whole(*v))).collect();
                    let all = Shape {
                        count: count * regs.len() as u8,
                        lane,
                    };
                    let words = if n == 1 {
                        sources
                            .iter()
                            .flat_map(|s| match s {
                                Source::Lanes(w) => w[..bytes as usize / 4].to_vec(),
                                _ => unreachable!(),
                            })
                            .collect()
                    } else {
                        self.build(all, |s, k| {
                            s.lane(&sources[(k % n) as usize], lane, k / n, false)
                        })
                    };
                    for (w, &src) in words.iter().enumerate() {
                        self.push(Op::Store {
                            src,
                            base,
                            offset: at(4 * w as u32),
                            size: 4,
                        });
                    }
                }
            }
        }
        match post {
            Some(g) => {
                let old = self.read_as(base_reg, true);
                let step = self.read_as(g, true);
                let new = self.add(&old, &step);
                self.write(
                    Gpr {
                        wide: true,
                        ..base_reg
                    },
                    &new,
                );
            }
            None => self.update_base(writeback),
        }
        Ok(())
    }

    pub(crate) fn load_lane(&mut self, base: Reg, offset: i32, lane: u8) -> Words {
        (0..i32::from(lane.div_ceil(4)))
            .map(|w| self.load_word(base, offset.wrapping_add(4 * w), lane.min(4)))
            .collect()
    }

    pub(crate) fn store_lane(&mut self, base: Reg, offset: i32, lane: u8, words: &[Value]) {
        let size = lane.min(4);
        for (w, &src) in words.iter().enumerate() {
            self.push(Op::Store {
                src,
                base,
                offset: offset.wrapping_add(4 * w as i32),
                size,
            });
        }
    }
}

fn control(m: &str) -> Option<u32> {
    match m {
        "fmax" | "fmin" | "fmaxp" | "fminp" | "fmaxv" | "fminv" => Some(0),
        "fmaxnm" | "fminnm" | "fmaxnmp" | "fminnmp" | "fmaxnmv" | "fminnmv" => Some(NUMBER),
        _ => None,
    }
}

fn op_of(m: &str) -> FloatOp {
    match m {
        "fadd" | "faddp" | "faddv" => FloatOp::Add,
        "fsub" | "fabd" => FloatOp::Sub,
        "fmul" => FloatOp::Mul,
        "fdiv" => FloatOp::Div,
        m if m.starts_with("fmax") => FloatOp::Max,
        _ => FloatOp::Min,
    }
}

pub(crate) enum Source {
    /// A whole register's four words.
    Lanes(Words),
    /// The same, read at every other lane from the first or second.
    Alternate(Words, u8),
    /// One element's value, read by every lane.
    Each(Words),
}

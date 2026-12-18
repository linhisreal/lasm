//! NEON: vector instructions, lowered lane by lane with the scalar helpers. A lane under four
//! bytes is held zero- or sign-extended in one word, an 8-byte lane in two. Each output lane gets
//! fresh scratch temps that the next lane reuses, and the result is written only once every lane
//! is built, so a destination may also be a source.

mod float;
mod memory;
mod moves;
mod widths;

use lasm_ir::{BinOp, Cond as IrCond, Diagnostic, Reg, Value};

use super::float::{SIGN, float_words};
use super::ops::{Lowerer, Words, ZERO};
use super::saturate::{DOUBLED, ESTIMATES, HIGH_HALF, Keep};
use super::vector::word;
use crate::a64::parser::{Form, Operand, Shift, Vreg};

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
                self.bitwise(base, ops)?;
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
                self.elementwise(base, ops)?;
            }
            "sqshl" | "uqshl" | "sqshlu" => self.saturating_shift(base, ops)?,
            "sqrdmlah" | "sqrdmlsh" => self.doubled_high_add(base, ops)?,
            "pmul" | "pmull" => self.polynomial(base, high, ops)?,
            "urecpe" | "ursqrte" => self.integer_estimate(base, ops)?,
            b if ESTIMATES.contains(&b) => self.estimate(b, ops)?,
            b if DOUBLED.contains(&b) => self.doubled_long(b, high, ops)?,
            b if HIGH_HALF.contains(&b) => self.high_half(b, high, ops)?,
            "addp" | "smaxp" | "umaxp" | "sminp" | "uminp" if ops.len() == 3 => {
                self.pairwise(base, ops)?;
            }
            "abs" | "neg" | "sqabs" | "sqneg" | "suqadd" | "usqadd" | "mvn" | "not" | "cnt"
            | "rbit" | "rev16" | "rev32" | "rev64" | "clz" | "cls" => self.unary(base, ops)?,
            "shl" | "ushr" | "sshr" | "usra" | "ssra" | "srshr" | "urshr" | "srsra" | "ursra"
            | "sli" | "sri" => self.shift_lanes(base, ops)?,
            b if LONG.contains(&b) || WIDE.contains(&b) || WIDEN.contains(&b) => {
                self.long(b, high, ops)?;
            }
            "saddlp" | "uaddlp" | "sadalp" | "uadalp" => self.pairwise_long(base, ops)?,
            b if NARROW.contains(&b) => self.narrow(b, high, ops)?,
            "uzp1" | "uzp2" | "zip1" | "zip2" | "trn1" | "trn2" | "ext" => {
                self.permute(base, ops)?;
            }
            "addv" | "smaxv" | "umaxv" | "sminv" | "uminv" | "saddlv" | "uaddlv" | "addp" => {
                self.reduce(base, ops)?;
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
                    form: Form::Element(lane, _),
                    ..
                },
            )) => {
                if *lane != shape.lane {
                    return Err(self.error_at(i, "the lanes must be the same size"));
                }
                Ok(Source::Each(self.read_vector(*e)))
            }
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
                    s.ones((c.inverse(), p, q), words)
                }
                "cmle" => {
                    let (c, p, q) = s.less(&y, &x, signed);
                    s.ones((c.inverse(), p, q), words)
                }
                "cmlt" => {
                    let t = s.less(&x, &y, signed);
                    s.ones(t, words)
                }
                "cmtst" => {
                    let both = s.logic(BinOp::And, &x, &y);
                    let (c, p, q) = s.is_zero(&both);
                    s.ones((c.inverse(), p, q), words)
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
                if container <= shape.lane {
                    return Err(self.error(format!("`{mnemonic}` needs smaller lanes")));
                }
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
}

pub(crate) enum Source {
    /// A whole register's four words.
    Lanes(Words),
    /// The same, read at every other lane from the first or second.
    Alternate(Words, u8),
    /// One element's value, read by every lane.
    Each(Words),
}

//! Instructions whose operands have half or twice the result's lanes. Where NEON reads one half of
//! a register, these read every other lane: `b` the even ones, `t` the odd ones.

use lasm_ir::{BinOp, SimdOp, Value};

use super::super::neon::Source;
use super::super::ops::{Lowerer, Words, ZERO};
use super::super::saturate::{DOUBLED, HIGH_HALF};
use super::{Result, SHORT, alternate, plain};
use crate::a64::parser::{Form, Operand, Vreg};

const LONG: &[&str] = &[
    "saddl", "uaddl", "ssubl", "usubl", "sabdl", "uabdl", "sabal", "uabal", "smull", "umull",
    "smlal", "umlal", "smlsl", "umlsl", "sshll", "ushll", "fmlal", "fmlsl",
];
const WIDE: &[&str] = &["saddw", "uaddw", "ssubw", "usubw"];
const NARROW: &[&str] = &[
    "sqxtn", "uqxtn", "sqxtun", "shrn", "rshrn", "sqshrn", "uqshrn", "sqrshrn", "uqrshrn",
    "sqshrun", "sqrshrun",
];

impl Lowerer<'_> {
    pub(super) fn wide_lanes(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        let (name, first) = match mnemonic.split_at_checked(mnemonic.len().max(1) - 1) {
            Some((name, "b")) => (name, 0),
            Some((name, "t")) => (name, 1),
            _ => (mnemonic, 0),
        };
        let words = match mnemonic {
            "sunpklo" | "sunpkhi" | "uunpklo" | "uunpkhi" => {
                self.count(ops, &[2])?;
                let neon = match mnemonic {
                    "sunpklo" => "sxtl",
                    "sunpkhi" => "sxtl2",
                    "uunpklo" => "uxtl",
                    _ => "uxtl2",
                };
                if self.span > SHORT {
                    let lane = self.zlane(ops, 0)?;
                    let from = self.source(ops, 1, lane / 2)?;
                    let first = if mnemonic.ends_with("hi") {
                        self.span / lane
                    } else {
                        0
                    };
                    let signed = mnemonic.starts_with('s');
                    self.build(self.shape(lane), |s, k| {
                        let x = s.lane(&from, lane / 2, first + k, signed);
                        s.extend(&x, lane / 2, signed, usize::from(lane / 4).max(1))
                    })
                } else {
                    self.neon_words(neon, &[plain(&ops[0]), plain(&ops[1])])?
                }
            }
            "saddlbt" | "ssublbt" | "sqdmlalbt" | "sqdmlslbt" => {
                let name = &mnemonic[..mnemonic.len() - 2];
                self.halves(name, ops, 0, 1)?
            }
            "ssubltb" => self.halves("ssubl", ops, 1, 0)?,
            "eorbt" | "eortb" => {
                self.count(ops, &[3])?;
                let top = u8::from(mnemonic == "eortb");
                let lane = self.zlane(ops, 0)?;
                let from = self.sources(ops, 0, lane)?;
                self.build(self.shape(lane), |s, k| {
                    if k % 2 != top {
                        return s.lane(&from[0], lane, k, false);
                    }
                    let x = s.lane(&from[1], lane, k, false);
                    let y = s.lane(&from[2], lane, k ^ 1, false);
                    s.logic(BinOp::Xor, &x, &y)
                })
            }
            "adclb" | "adclt" | "sbclb" | "sbclt" => {
                self.count(ops, &[3])?;
                let lane = self.zlane(ops, 0)?;
                let from = self.sources(ops, 0, lane)?;
                let mut out = Words::new();
                for pair in 0..self.span / 2 / lane {
                    let words = usize::from(lane / 4);
                    out.extend(self.settled(2 * words, |s| {
                        let x = s.lane(&from[0], lane, 2 * pair, false);
                        let mut y = s.lane(&from[1], lane, 2 * pair + first, false);
                        if name == "sbcl" {
                            y = s.not(&y);
                        }
                        let start = s.lane(&from[2], lane, 2 * pair + 1, false)[0];
                        let mut carry = s.bin(BinOp::And, start, Value::Imm(1));
                        let mut sum = Words::new();
                        for (&a, &b) in x.iter().zip(&y) {
                            let (r, c, _) = s.add_carry(a, b, carry);
                            sum.push(r);
                            carry = c;
                        }
                        sum.push(carry);
                        sum.resize(2 * words, ZERO);
                        sum
                    }));
                }
                out
            }
            "pmullb" | "pmullt" => {
                self.count(ops, &[3])?;
                match self.zlane(ops, 0)? {
                    2 => self.halves("pmull", ops, first, first)?,
                    8 => {
                        let from = self.sources(&ops[1..], 0, 4)?;
                        self.build(self.shape(8), |s, k| {
                            let at = 2 * k + first;
                            let (x, y) = (
                                s.lane(&from[0], 4, at, false),
                                s.lane(&from[1], 4, at, false),
                            );
                            s.product_without_carries(&[x[0], ZERO], &[y[0], ZERO], 2)
                        })
                    }
                    _ => {
                        let from = usize::from(2 * first);
                        let x = self.all(self.zreg(ops, 1)?);
                        let y = self.all(self.zreg(ops, 2)?);
                        self.product_without_carries(&x[from..from + 2], &y[from..from + 2], 4)
                    }
                }
            }
            _ if name == mnemonic => return Ok(false),
            _ if WIDE.contains(&name) => {
                self.count(ops, &[3])?;
                let narrow = self.half_of(ops, 2, first);
                self.neon_words(name, &[plain(&ops[0]), plain(&ops[1]), narrow])?
            }
            _ if LONG.contains(&name) || DOUBLED.contains(&name) => {
                self.halves(name, ops, first, first)?
            }
            _ if NARROW.contains(&name) || HIGH_HALF.contains(&name) => {
                let from: Vec<Operand> = ops.iter().map(plain).collect();
                let packed = self.neon_words(name, &from)?;
                let lane = self.zlane(ops, 0)?;
                self.apart(ops, &packed, lane, first)?
            }
            _ => return Ok(false),
        };
        let d = self.zreg(ops, 0)?;
        self.put(d, &words);
        Ok(true)
    }

    // A NEON instruction on the even or odd lanes of both operands.
    fn halves(&mut self, name: &str, ops: &[Operand], first: u8, second: u8) -> Result<Words> {
        let mut from = vec![plain(&ops[0]), self.half_of(ops, 1, first)];
        match ops.get(2) {
            Some(Operand::Scalable(Vreg {
                form: Form::Lanes(..),
                ..
            })) => from.push(self.half_of(ops, 2, second)),
            Some(o) => from.push(plain(o)),
            None => {}
        }
        self.neon_words(name, &from)
    }

    /// The operand as an instruction reads its even or odd lanes.
    fn half_of(&self, ops: &[Operand], i: usize, first: u8) -> Operand {
        match ops.get(i) {
            Some(Operand::Scalable(v)) => alternate(*v, first),
            Some(o) => o.clone(),
            None => Operand::Imm(0),
        }
    }

    /// Packed narrow lanes in the even places above zeros, or in the odd ones above what was there.
    pub(super) fn apart(
        &mut self,
        ops: &[Operand],
        packed: &[Value],
        lane: u8,
        first: u8,
    ) -> Result<Words> {
        let packed = Source::Lanes(packed.to_vec());
        let old = Source::Lanes(self.all(self.zreg(ops, 0)?));
        Ok(
            self.build(self.shape(lane), |s, k| match (k % 2 == first, first) {
                (true, _) => s.lane(&packed, lane, k / 2, false),
                (false, 1) => s.lane(&old, lane, k, false),
                _ => vec![ZERO],
            }),
        )
    }

    /// The low `words` words of a carry-less product of 64-bit numbers.
    fn product_without_carries(&mut self, x: &[Value], y: &[Value], words: usize) -> Words {
        let args = vec![x[0], x[1], ZERO, ZERO, y[0], y[1], ZERO, ZERO, ZERO];
        let mut r = self.simd(SimdOp::ClMul, 64, args, 4);
        r.truncate(words);
        r
    }
}

//! Instructions that work lane by lane: most are NEON's, and the rest are here.

use lasm_ir::{BinOp, Cond as IrCond, FloatOp, Value, WideOp};

use super::super::float::ZERO_WARD;
use super::super::neon::{Source, mask, whole};
use super::super::ops::{Lowerer, Words, ZERO};
use super::{Result, SHORT, plain, shifted, upper};
use crate::a64::parser::{Extend, Form, Modifier, Offset, Operand, Shift, Vreg};

/// Instructions that take their two operands the other way round.
const REVERSED: &[(&str, &str)] = &[
    ("subr", "sub"),
    ("sdivr", "sdiv"),
    ("udivr", "udiv"),
    ("asrr", "asr"),
    ("lslr", "lsl"),
    ("lsrr", "lsr"),
    ("fsubr", "fsub"),
    ("fdivr", "fdiv"),
    ("shsubr", "shsub"),
    ("uhsubr", "uhsub"),
    ("sqsubr", "sqsub"),
    ("uqsubr", "uqsub"),
    ("srshlr", "srshl"),
    ("urshlr", "urshl"),
    ("sqshlr", "sqshl"),
    ("uqshlr", "uqshl"),
    ("sqrshlr", "sqrshl"),
    ("uqrshlr", "uqrshl"),
];

/// The multiply-adds: which operand is added, and whether the product and it are negated.
const FUSED: &[(&str, bool, u32)] = &[
    ("fmla", true, 0),
    ("fmls", true, 1),
    ("fnmla", true, 3),
    ("fnmls", true, 2),
    ("fmad", false, 0),
    ("fmsb", false, 1),
    ("fnmad", false, 3),
    ("fnmsb", false, 2),
];

fn bitwise_immediate(name: &str) -> bool {
    matches!(name, "and" | "orr" | "eor" | "bic" | "orn" | "eon")
}

impl Lowerer<'_> {
    pub(super) fn lanes(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        let ops = &shifted(ops)[..];
        // Halves of a longer vector get here one at a time, so there is one segment.
        let mnemonic = match mnemonic {
            "tblq" | "tbxq" | "uzpq1" | "uzpq2" | "zipq1" | "zipq2" => {
                &mnemonic.replacen('q', "", 1)
            }
            "dupq" => "dup",
            "extq" => "ext",
            _ => mnemonic,
        };
        let d = self.zreg(ops, 0)?;
        if self.moved_lanes(mnemonic, d, ops)? || self.rearranged(mnemonic, d, ops)? {
            return Ok(true);
        }
        let lane = self.zlane(ops, 0)?;
        let governor = self.governor(ops, 1);
        let mut rest = ops.to_vec();
        if governor.is_some() {
            rest.remove(1);
        }
        let name = match REVERSED.iter().find(|(name, _)| *name == mnemonic) {
            Some((_, name)) => {
                self.count(&rest, &[3])?;
                rest.swap(1, 2);
                name
            }
            None => mnemonic,
        };
        let words = self.under(governor, lane, |s| s.lane_words(name, lane, &rest))?;
        self.put_under(d, governor, lane, &words);
        Ok(true)
    }

    /// What an instruction gives for every lane; `ops` has no predicate.
    fn lane_words(&mut self, name: &str, lane: u8, ops: &[Operand]) -> Result<Words> {
        let bits = 8 * u32::from(lane);
        if let Some((_, own, neg)) = FUSED.iter().find(|(n, ..)| *n == name) {
            self.count(ops, &[3])?;
            let from = [ops[0].clone(), ops[1].clone(), ops[2].clone()];
            return self.each(&from, lane, false, |s, x| {
                let (a, b, c) = if *own {
                    (&x[1], &x[2], &x[0])
                } else {
                    (&x[0], &x[1], &x[2])
                };
                let args = [&a[..], b, c, &[Value::Imm(*neg)]].concat();
                s.fop(FloatOp::Fma, bits as u8, args, None)
            });
        }
        if let Some(rest) = name.strip_prefix("bf") {
            return self.brain_lanes(rest, lane, ops);
        }
        let signed = name.starts_with('s');
        let of_one = matches!(
            name,
            "cnt" | "clz" | "cls" | "cnot" | "sxtb" | "sxth" | "sxtw" | "uxtb" | "uxth" | "uxtw"
        );
        if of_one {
            self.count(ops, &[2])?;
        }
        match name {
            "fclamp" => {
                self.count(ops, &[3])?;
                self.each(ops, lane, false, |s, x| {
                    let raised = s.combine_floats("fmaxnm", &x[1], &x[0], bits as u8);
                    s.combine_floats("fminnm", &raised, &x[2], bits as u8)
                })
            }
            "mad" | "msb" => {
                self.count(ops, &[3])?;
                let turned = [&ops[2], &ops[0], &ops[1]].map(plain);
                self.neon_words(if name == "mad" { "mla" } else { "mls" }, &turned)
            }
            _ if bitwise_immediate(name) && matches!(ops.last(), Some(Operand::Imm(_))) => {
                self.logic_with_immediate(name, lane, ops)
            }
            "asr" | "lsl" | "lsr" => self.shifted_lanes(name, lane, ops),
            "asrd" => self.shift_to_divide(lane, ops),
            "smulh" | "umulh" => {
                self.count(ops, &[3])?;
                self.each(&ops[1..], lane, signed, |s, x| {
                    s.high_product(&x[0], &x[1], lane, signed)
                })
            }
            "sdiv" | "udiv" => {
                self.count(ops, &[3])?;
                self.each(&ops[1..], lane, signed, |s, x| {
                    s.quotient(&x[0], &x[1], signed)
                })
            }
            "cnt" if lane > 1 => self.each(&ops[1..], lane, false, |s, x| {
                let mut sum = ZERO;
                for &w in &x[0] {
                    let bytes = s.bits_in_bytes(w);
                    sum = s.bin(BinOp::Add, sum, bytes);
                }
                let all = s.bin(BinOp::Mul, sum, Value::Imm(0x0101_0101));
                let all = s.bin(BinOp::Srl, all, Value::Imm(24));
                vec![all, ZERO][..x[0].len()].to_vec()
            }),
            "clz" | "cls" if lane == 8 => self.each(&ops[1..], lane, false, |s, x| {
                let mut x = x[0].clone();
                if name == "cls" {
                    let sign = s.bin(BinOp::Sra, x[1], Value::Imm(31));
                    x = s.logic(BinOp::Xor, &x, &[sign; 2]);
                }
                let low = s.bin(BinOp::Clz, x[0], ZERO);
                let low = s.bin(BinOp::Add, low, Value::Imm(32));
                let high = s.bin(BinOp::Clz, x[1], ZERO);
                let n = s.select((IrCond::Eq, x[1], ZERO), low, high);
                let less = Value::Imm(u32::from(name == "cls"));
                vec![s.bin(BinOp::Sub, n, less), ZERO]
            }),
            "cnot" => self.each(&ops[1..], lane, false, |s, x| {
                let (c, a, b) = s.is_zero(&x[0]);
                let one = s.set(c, a, b);
                vec![one, ZERO][..x[0].len()].to_vec()
            }),
            "rbit" => {
                let from = self.all(self.zreg(ops, 1)?);
                let turned = self.build(self.shape(4), |s, k| {
                    vec![s.reverse_in_bytes(from[k as usize])]
                });
                Ok(self.swapped(&turned, 1, lane))
            }
            "revb" | "revh" | "revw" => {
                let from = self.all(self.zreg(ops, 1)?);
                let piece = match name {
                    "revb" => 1,
                    "revh" => 2,
                    _ => 4,
                };
                if piece >= lane {
                    return Err(self.error(format!("`{name}` needs larger lanes")));
                }
                Ok(self.swapped(&from, piece, lane))
            }
            "sxtb" | "sxth" | "sxtw" | "uxtb" | "uxth" | "uxtw" => {
                let bytes = match &name[3..] {
                    "b" => 1,
                    "h" => 2,
                    _ => 4,
                };
                self.each(&ops[1..], lane, false, |s, x| {
                    s.extend(&x[0], bytes, signed, x[0].len())
                })
            }
            "sclamp" | "uclamp" => {
                self.count(ops, &[3])?;
                self.each(ops, lane, signed, |s, x| {
                    let low = s.less(&x[0], &x[1], signed);
                    let raised = s.choose(low, &x[1], &x[0]);
                    let high = s.less(&x[2], &raised, signed);
                    s.choose(high, &x[2], &raised)
                })
            }
            "suqadd" | "usqadd" => {
                self.count(ops, &[3])?;
                self.neon_words(name, &[plain(&ops[0]), plain(&ops[2])])
            }
            // The number isn't signed, so it may be past what a lane holds.
            "sqadd" | "sqsub" if lane < 4 && matches!(ops, [_, _, Operand::Imm(_)]) => {
                let by = self.int(ops, 2, 0, 0xFF00)? as u32;
                let op = if name == "sqadd" {
                    BinOp::Add
                } else {
                    BinOp::Sub
                };
                self.each(&ops[1..2], lane, true, |s, x| {
                    let r = s.bin(op, x[0][0], Value::Imm(by));
                    vec![s.saturate_to(&[r], bits, true, true)]
                })
            }
            "sqdmulh" | "sqrdmulh" if matches!(lane, 1 | 8) => {
                self.doubled_high_lanes(name, lane, ops)
            }
            "sqrdmlah" | "sqrdmlsh" => {
                self.count(ops, &[3])?;
                self.each(ops, lane, true, |s, x| {
                    s.doubled_high_sum(&x[0], &x[1], &x[2], lane, name == "sqrdmlsh")
                })
            }
            "addp" | "smaxp" | "sminp" | "umaxp" | "uminp" | "faddp" | "fmaxp" | "fminp"
            | "fmaxnmp" | "fminnmp" => self.pairwise_lanes(name, lane, ops),
            "bsl" | "bsl1n" | "bsl2n" | "nbsl" => self.select_bits(name, ops),
            "xar" => self.xor_and_rotate(lane, ops),
            "aese" | "aesd" | "sm4e" => {
                self.count(ops, &[3])?;
                self.neon_words(name, &[plain(&ops[0]), plain(&ops[2])])
            }
            "bdep" | "bext" | "bgrp" => {
                self.count(ops, &[3])?;
                self.each(&ops[1..], lane, false, |s, x| {
                    s.gathered_bits(name, &x[0], &x[1], bits)
                })
            }
            _ => {
                let rest: Vec<Operand> = ops.iter().map(plain).collect();
                self.neon_words(name, &rest)
            }
        }
    }

    fn logic_with_immediate(&mut self, name: &str, lane: u8, ops: &[Operand]) -> Result<Words> {
        let n = self.zreg(ops, 1)?;
        let value = self.int(ops, 2, i64::MIN, i64::MAX)?;
        let value = if matches!(name, "bic" | "orn" | "eon") {
            !value
        } else {
            value
        };
        let op = match name {
            "and" | "bic" => BinOp::And,
            "orr" | "orn" => BinOp::Or,
            _ => BinOp::Xor,
        };
        let pattern = self.replicate(&self.imm(value, lane == 8), lane, self.span);
        Ok(self.logic(op, &self.all(n), &pattern))
    }

    fn shift_to_divide(&mut self, lane: u8, ops: &[Operand]) -> Result<Words> {
        let bits = 8 * u32::from(lane);

        let by = self.int(ops, 2, 1, i64::from(bits))? as u32;
        self.each(&ops[1..2], lane, true, |s, x| {
            if by == bits {
                return vec![ZERO; x[0].len()];
            }
            let sign = s.bin(BinOp::Sra, x[0][x[0].len() - 1], Value::Imm(31));
            let low = s.imm(((1u64 << by) - 1) as i64, lane == 8);
            let bias = s.logic(BinOp::And, &vec![sign; low.len()], &low);
            let sum = s.add(&x[0], &bias);
            s.shift_const(Shift::Asr, &sum, by)
        })
    }

    fn doubled_high_lanes(&mut self, name: &str, lane: u8, ops: &[Operand]) -> Result<Words> {
        self.count(ops, &[3])?;
        let rounds = name == "sqrdmulh";
        self.each(&ops[1..], lane, true, |s, x| {
            if lane == 1 {
                let p = s.bin(BinOp::Mul, x[0][0], x[1][0]);
                let half = if rounds { 0x40 } else { 0 };
                let p = s.bin(BinOp::Add, p, Value::Imm(half));
                let r = s.bin(BinOp::Sra, p, Value::Imm(7));
                return vec![s.clamp(r, -128, 127)];
            }
            s.doubled_high_wide(&[ZERO; 2], &x[0], &x[1], rounds, false)
        })
    }

    fn pairwise_lanes(&mut self, name: &str, lane: u8, ops: &[Operand]) -> Result<Words> {
        let bits = 8 * u32::from(lane);
        let signed = name.starts_with('s');

        self.count(ops, &[3])?;
        let from = self.sources(ops, 1, lane)?;
        Ok(self.build(self.shape(lane), |s, k| {
            let source = &from[usize::from(k % 2)];
            let x = s.lane(source, lane, k & !1, signed);
            let y = s.lane(source, lane, k | 1, signed);
            if name.starts_with('f') {
                s.combine_floats(name, &x, &y, bits as u8)
            } else {
                s.combine(name, &x, &y, signed)
            }
        }))
    }

    fn select_bits(&mut self, name: &str, ops: &[Operand]) -> Result<Words> {
        self.count(ops, &[4])?;
        let mut x = self.all(self.zreg(ops, 1)?);
        let mut y = self.all(self.zreg(ops, 2)?);
        let pick = self.all(self.zreg(ops, 3)?);
        if name == "bsl1n" {
            x = self.not(&x);
        }
        if name == "bsl2n" {
            y = self.not(&y);
        }
        let differ = self.logic(BinOp::Xor, &x, &y);
        let taken = self.logic(BinOp::And, &differ, &pick);
        let r = self.logic(BinOp::Xor, &y, &taken);
        Ok(if name == "nbsl" { self.not(&r) } else { r })
    }

    fn xor_and_rotate(&mut self, lane: u8, ops: &[Operand]) -> Result<Words> {
        let bits = 8 * u32::from(lane);

        let by = self.int(ops, 3, 1, i64::from(bits))? as u32 % bits;
        self.each(&ops[1..3], lane, false, |s, x| {
            let x = s.logic(BinOp::Xor, &x[0], &x[1]);
            if lane >= 4 {
                return s.shift_const(Shift::Ror, &x, by);
            }
            let down = s.bin(BinOp::Srl, x[0], Value::Imm(by));
            let up = s.bin(BinOp::Sll, x[0], Value::Imm(bits - by));
            vec![s.bin(BinOp::Or, down, up)]
        })
    }

    /// Arithmetic on bf16, the upper half of an f32. Rounding a sum or a product twice is the same
    /// as once, as an f32 has more than twice the bits.
    fn brain_lanes(&mut self, name: &str, lane: u8, ops: &[Operand]) -> Result<Words> {
        if lane != 2 || matches!(name, "mlalb" | "mlalt" | "mlslb" | "mlslt" | "mmla") {
            let from: Vec<Operand> = ops.iter().map(plain).collect();
            return self.neon_words(&format!("bf{name}"), &from);
        }
        self.count(ops, &[3])?;
        self.each(ops, 2, false, |s, x| {
            if let "mla" | "mls" = name {
                return s.brain_sum(&[x[1][0], x[2][0], x[0][0]], name == "mls");
            }
            let up: Vec<Words> = (x.iter())
                .map(|x| vec![s.bin(BinOp::Sll, x[0], Value::Imm(16))])
                .collect();
            let r = if name == "clamp" {
                let raised = s.combine_floats("fmaxnm", &up[1], &up[0], 32);
                s.combine_floats("fminnm", &raised, &up[2], 32)
            } else {
                s.combine_floats(&format!("f{name}"), &up[1], &up[2], 32)
            };
            s.fop(FloatOp::Brain, 32, r, None)
        })
    }

    /// `x * y + z` on bf16, or `z - x * y`, rounded once: first to odd, so that the second rounding
    /// sees what the first one dropped.
    pub(super) fn brain_sum(&mut self, xyz: &[Value; 3], minus: bool) -> Words {
        let mut args: Words = (xyz.iter())
            .map(|&x| self.bin(BinOp::Sll, x, Value::Imm(16)))
            .collect();
        args.push(Value::Imm(minus.into()));
        let (mut r, raised) = self.fop_raised(FloatOp::Fma, 32, args, Some(ZERO_WARD));
        let raised = raised.unwrap_or(ZERO);
        let dropped = self.bin(BinOp::Srl, raised, Value::Imm(5));
        let dropped = self.bin(BinOp::And, dropped, Value::Imm(1));
        r[0] = self.bin(BinOp::Or, r[0], dropped);
        if self.one_nan {
            r = self.with_one_nan(&r, 32);
        } else {
            self.raise(raised);
        }
        self.fop(FloatOp::Brain, 32, r, None)
    }

    /// Each lane from the same lane of every operand.
    pub(super) fn each(
        &mut self,
        ops: &[Operand],
        lane: u8,
        signed: bool,
        mut f: impl FnMut(&mut Self, &[Words]) -> Words,
    ) -> Result<Words> {
        let from = self.sources(ops, 0, lane)?;
        Ok(self.build(self.shape(lane), |s, k| {
            let x: Vec<Words> = from.iter().map(|a| s.lane(a, lane, k, signed)).collect();
            f(s, &x)
        }))
    }

    // Shifts by a number, by each lane of a register, or by its 64-bit lanes. All the bits of an
    // amount count.
    fn shifted_lanes(&mut self, name: &str, lane: u8, ops: &[Operand]) -> Result<Words> {
        self.count(ops, &[3])?;
        let bits = 8 * u32::from(lane);
        let n = plain(&ops[1]);
        if let Operand::Imm(_) = ops[2] {
            let by = [ops[0].clone(), ops[1].clone(), ops[2].clone()].map(|o| plain(&o));
            let neon = match name {
                "asr" => "sshr",
                "lsr" => "ushr",
                _ => "shl",
            };
            return self.neon_words(neon, &by);
        }
        let by = self.zlane(ops, 2)?;
        let kind = match name {
            "asr" => Shift::Asr,
            "lsr" => Shift::Lsr,
            _ => Shift::Lsl,
        };
        let signed = kind == Shift::Asr;
        let x = self.source(&[n], 0, lane)?;
        let amounts = self.all(self.zreg(ops, 2)?);
        Ok(self.build(self.shape(lane), |s, k| {
            let x = s.lane(&x, lane, k, signed);
            let source = Source::Lanes(amounts.clone());
            let amount = s.lane(&source, by, k * lane / by, false);
            let mut far = s.set(IrCond::Geu, amount[0], Value::Imm(bits));
            if let Some(&high) = amount.get(1) {
                far = s.bin(BinOp::Or, far, high);
            }
            let fill = if signed {
                s.bin(BinOp::Sra, x[x.len() - 1], Value::Imm(31))
            } else {
                ZERO
            };
            let near = s.shift_var(kind, &x, amount[0]);
            s.choose((IrCond::Ne, far, ZERO), &vec![fill; x.len()], &near)
        }))
    }

    fn high_product(&mut self, x: &[Value], y: &[Value], lane: u8, signed: bool) -> Words {
        match lane {
            8 => self.mul_high(x, y, signed),
            4 => {
                let op = if signed { BinOp::Mulh } else { BinOp::Mulhu };
                vec![self.bin(op, x[0], y[0])]
            }
            _ => {
                let p = self.bin(BinOp::Mul, x[0], y[0]);
                vec![self.bin(BinOp::Srl, p, Value::Imm(8 * u32::from(lane)))]
            }
        }
    }

    /// `z` plus or minus the high half of twice the product, rounded and saturated once.
    pub(super) fn doubled_high_sum(
        &mut self,
        z: &[Value],
        x: &[Value],
        y: &[Value],
        lane: u8,
        minus: bool,
    ) -> Words {
        if lane == 8 {
            return self.doubled_high_wide(z, x, y, true, minus);
        }
        vec![self.doubled_high_lane(z[0], x[0], y[0], lane, minus)]
    }

    /// The same on 64-bit lanes.
    fn doubled_high_wide(
        &mut self,
        z: &[Value],
        x: &[Value],
        y: &[Value],
        rounds: bool,
        minus: bool,
    ) -> Words {
        let p = self.settled(4, |s| {
            let low = s.mul(x, y);
            let high = s.mul_high(x, y, true);
            [low, high].concat()
        });
        // Dropping the low 63 bits after adding half of them rounds to the nearest.
        let half = [ZERO, Value::Imm(if rounds { 0x4000_0000 } else { 0 })];
        let start = [half[0], half[1], ZERO, ZERO];
        let p = self.settled(4, |s| s.long_add(&start, &p, minus));
        let high = self.settled(3, |s| {
            let mut out = Vec::new();
            for w in 0..2 {
                let down = s.bin(BinOp::Srl, p[w + 1], Value::Imm(31));
                let up = s.bin(BinOp::Sll, p[w + 2], Value::Imm(1));
                out.push(s.bin(BinOp::Or, down, up));
            }
            out.push(s.bin(BinOp::Sra, p[3], Value::Imm(31)));
            out
        });
        let sum = self.settled(3, |s| {
            let sign = s.bin(BinOp::Sra, z[1], Value::Imm(31));
            s.long_add(&[z[0], z[1], sign], &high, false)
        });
        let fits = self.bin(BinOp::Sra, sum[1], Value::Imm(31));
        let far = self.bin(BinOp::Xor, sum[2], Value::Imm(1 << 31));
        let far = self.bin(BinOp::Sra, far, Value::Imm(31));
        let test = (IrCond::Eq, sum[2], fits);
        let top = self.bin(BinOp::Xor, far, Value::Imm(1 << 31));
        vec![
            self.select(test, sum[0], far),
            self.select(test, sum[1], top),
        ]
    }

    /// `x + y`, or `x - y`, on any number of words.
    pub(super) fn long_add(&mut self, x: &[Value], y: &[Value], minus: bool) -> Words {
        let mut carry = Value::Imm(minus.into());
        let mut out = Vec::new();
        for (&a, &b) in x.iter().zip(y) {
            let sum = self.settled(2, |s| {
                let b = if minus {
                    s.bin(BinOp::Xor, b, Value::Imm(u32::MAX))
                } else {
                    b
                };
                let (r, c, _) = s.add_carry(a, b, carry);
                vec![r, c]
            });
            out.push(sum[0]);
            carry = sum[1];
        }
        out
    }

    fn gathered_bits(&mut self, name: &str, x: &[Value], m: &[Value], bits: u32) -> Words {
        let words = x.len();
        let wide = |v: &[Value]| [v[0], v.get(1).copied().unwrap_or(ZERO)];
        let (x, m) = (wide(x), wide(m));
        let op = if name == "bdep" {
            WideOp::Deposit
        } else {
            WideOp::Extract
        };
        let mut r = self.wide(op, [x, m].concat(), 2);
        if name == "bgrp" {
            let mut left = self.not(&m);
            if bits < 64 {
                left = vec![self.bin(BinOp::And, left[0], Value::Imm(mask(bits))), ZERO];
            }
            let rest = self.wide(op, [x.to_vec(), left].concat(), 2);
            let mut count = ZERO;
            for w in m {
                let bytes = self.bits_in_bytes(w);
                count = self.bin(BinOp::Add, count, bytes);
            }
            let count = self.bin(BinOp::Mul, count, Value::Imm(0x0101_0101));
            let count = self.bin(BinOp::Srl, count, Value::Imm(24));
            // All 64 bits picked leaves nothing to move.
            let moved = self.shift_var(Shift::Lsl, &rest, count);
            r = self.logic(BinOp::Or, &r, &moved);
        }
        r.truncate(words);
        r
    }

    /// `words` with the pieces of each lane in the opposite order.
    pub(super) fn swapped(&mut self, words: &[Value], piece: u8, lane: u8) -> Words {
        let from = Source::Lanes(words.to_vec());
        let group = lane / piece;
        self.build(self.shape(piece), |s, k| {
            s.lane(
                &from,
                piece,
                k / group * group + (group - 1 - k % group),
                false,
            )
        })
    }

    /// A number, a general or scalar register or one lane, in every lane.
    fn repeated(&mut self, ops: &[Operand], i: usize, lane: u8) -> Result<Words> {
        let value = match &ops[i] {
            Operand::Reg(g) => self.read(*g),
            Operand::Scalable(Vreg {
                form: Form::Element(bytes, index),
                ..
            }) if bytes * index >= self.span => return Ok(self.nothing()),
            Operand::Vector(Vreg {
                n,
                form: Form::Scalar(_),
            })
            | Operand::Scalable(Vreg {
                n,
                form: Form::Element(16, 0),
            }) => whole(Vreg {
                n: *n,
                form: Form::Scalar(16),
            }),
            Operand::Scalable(
                v @ Vreg {
                    form: Form::Element(16, _),
                    ..
                },
            ) => whole(upper(*v)),
            Operand::Scalable(v) => {
                match self.source(&[Operand::Scalable(self.element(*v))], 0, lane)? {
                    Source::Each(value) => value,
                    _ => return Err(self.error_at(i, "expected one value")),
                }
            }
            _ => match self.source(ops, i, lane)? {
                Source::Each(value) => value,
                _ => return Err(self.error_at(i, "expected one value")),
            },
        };
        if lane == 16 {
            return Ok(value.repeat(usize::from(self.span / 16)));
        }
        Ok(self.replicate(&value, lane, self.span))
    }

    // `mov`, `dup`, `cpy`, `sel` and their kind.
    fn moved_lanes(&mut self, mnemonic: &str, d: Vreg, ops: &[Operand]) -> Result<bool> {
        if matches!(
            mnemonic,
            "zip1" | "zip2" | "uzp1" | "uzp2" | "trn1" | "trn2"
        ) && matches!(d.form, Form::Lanes(_, 16))
            && self.span == SHORT
        {
            let message = format!("`{mnemonic}` on whole vectors needs vectors of 256 bits");
            return Err(self.error(message));
        }
        if !matches!(
            mnemonic,
            "mov" | "fmov" | "dup" | "dupm" | "fdup" | "cpy" | "fcpy" | "movprfx" | "sel"
        ) {
            return Ok(false);
        }
        let lane = match d.form {
            Form::Lanes(_, lane) => lane,
            _ => 8,
        };
        if mnemonic == "sel" {
            self.count(ops, &[4])?;
            let p = self.flags_of(ops, 1)?;
            let (n, m) = (self.all(self.zreg(ops, 2)?), self.all(self.zreg(ops, 3)?));
            let words = self.merged(p, lane, &n, &m);
            self.put(d, &words);
            return Ok(true);
        }
        let governor = self.governor(ops, 1);
        let at = 1 + usize::from(governor.is_some());
        self.count(ops, &[at + 1])?;
        let words = match &ops[at] {
            Operand::Scalable(v) if !matches!(v.form, Form::Element(..)) => self.all(*v),
            _ => self.repeated(ops, at, lane)?,
        };
        self.put_under(d, governor, lane, &words);
        Ok(true)
    }

    // Instructions whose lanes come from other places than their own.
    fn rearranged(&mut self, mnemonic: &str, d: Vreg, ops: &[Operand]) -> Result<bool> {
        let Form::Lanes(_, lane) = d.form else {
            return Err(self.error_at(0, "expected lanes such as `z0.s`"));
        };
        let words = match mnemonic {
            "rev" => {
                self.count(ops, &[2])?;
                let from = self.all(self.zreg(ops, 1)?);
                self.swapped(&from, lane, self.span)
            }
            "revd" => {
                self.count(ops, &[3])?;
                let from = self.all(self.zreg(ops, 2)?);
                let turned = vec![from[2], from[3], from[0], from[1]];
                let governor = self.governor(ops, 1);
                self.put_under(d, governor, 16, &turned);
                return Ok(true);
            }
            "index" => {
                self.count(ops, &[3])?;
                let start = self.number_or_register(ops, 1, lane)?;
                let step = self.number_or_register(ops, 2, lane)?;
                self.build(self.shape(lane), |s, k| {
                    let times = s.imm(k.into(), lane == 8);
                    let past = s.mul(&step, &times);
                    s.add(&start, &past)
                })
            }
            "insr" => {
                self.count(ops, &[2])?;
                let value = self.repeated(ops, 1, lane)?;
                let old = self.all(d);
                let from = Source::Lanes(old);
                self.build(self.shape(lane), |s, k| match k {
                    0 => {
                        let first = Source::Lanes(value.clone());
                        s.lane(&first, lane, 0, false)
                    }
                    _ => s.lane(&from, lane, k - 1, false),
                })
            }
            "ext" => {
                let (n, m) = match ops.get(1) {
                    Some(Operand::Scalables(pair)) if pair.len() == 2 => (pair[0], pair[1]),
                    _ => (self.zreg(ops, 1)?, self.zreg(ops, 2)?),
                };
                let from = self.int(ops, ops.len() - 1, 0, 255)?;
                // Past the register, it is as if the number were 0.
                let from = if from < self.span.into() { from } else { 0 };
                if self.span > SHORT {
                    let table = [self.all(n), self.all(m)].concat();
                    let words = self.extracted(&table, from as usize);
                    self.put(d, &words);
                    return Ok(true);
                }
                let from = Operand::Imm(from);
                let ops = [d, n, m].map(Operand::Vector);
                self.neon_words("ext", &[&ops[..], &[from]].concat())?
            }
            "tbl" | "tbx" => {
                self.count(ops, &[3])?;
                let table: Words = match ops.get(1) {
                    Some(Operand::Scalables(regs)) => {
                        regs.iter().flat_map(|v| self.all(*v)).collect()
                    }
                    _ => self.all(self.zreg(ops, 1)?),
                };
                let index = self.source(ops, 2, lane)?;
                let limit = Value::Imm(4 * table.len() as u32 / u32::from(lane));
                let old = Source::Lanes(self.all(d));
                self.build(self.shape(lane), |s, k| {
                    let i = s.lane(&index, lane, k, false);
                    let at = s.bin(BinOp::Mul, i[0], Value::Imm(lane.into()));
                    let found = s.pick(&table, at, lane);
                    let outside = if mnemonic == "tbx" {
                        s.lane(&old, lane, k, false)
                    } else {
                        vec![ZERO; found.len()]
                    };
                    let mut far = s.set(IrCond::Geu, i[0], limit);
                    if let Some(&high) = i.get(1) {
                        far = s.bin(BinOp::Or, far, high);
                    }
                    s.choose((IrCond::Ne, far, ZERO), &outside, &found)
                })
            }
            "zip1" | "zip2" | "uzp1" | "uzp2" | "trn1" | "trn2" if self.span > SHORT => {
                self.count(ops, &[3])?;
                let from = self.sources(ops, 1, lane)?;
                let (count, odd) = (self.span / lane, u8::from(mnemonic.ends_with('2')));
                self.build(self.shape(lane), |s, k| {
                    let (r, k) = match &mnemonic[..3] {
                        "uzp" => (2 * k / count, 2 * k % count + odd),
                        "zip" => (k % 2, k / 2 + odd * count / 2),
                        _ => (k % 2, k - k % 2 + odd),
                    };
                    s.lane(&from[usize::from(r)], lane, k, false)
                })
            }
            "splice" => {
                let p = self.flags_of(ops, 1)?;
                let (n, m) = match ops.get(2) {
                    Some(Operand::Scalables(pair)) if pair.len() == 2 => (pair[0], pair[1]),
                    _ => (self.zreg(ops, 2)?, self.zreg(ops, 3)?),
                };
                self.spliced(p, lane, n, m)
            }
            "compact" => {
                self.count(ops, &[3])?;
                let p = self.flags_of(ops, 1)?;
                let from = self.source(ops, 2, lane)?;
                self.packed_lanes(p, lane, &from)
            }
            "histcnt" => {
                self.count(ops, &[4])?;
                let p = self.flags_of(ops, 1)?;
                let (n, m) = (self.source(ops, 2, lane)?, self.source(ops, 3, lane)?);
                let counts = self.build(self.shape(lane), |s, k| {
                    let x = s.lane(&n, lane, k, false);
                    let mut sum = ZERO;
                    for j in 0..=k {
                        let y = s.lane(&m, lane, j, false);
                        let same = s.equal(&x, &y);
                        let same = s.set(same.0, same.1, same.2);
                        let on = s.bin(BinOp::Srl, p, Value::Imm((lane * j).into()));
                        let both = s.bin(BinOp::And, same, on);
                        sum = s.bin(BinOp::Add, sum, both);
                    }
                    vec![sum, ZERO][..x.len()].to_vec()
                });
                self.merged(p, lane, &counts, &self.nothing())
            }
            "histseg" => {
                self.count(ops, &[3])?;
                let n = self.source(ops, 1, 1)?;
                let m = self.all(self.zreg(ops, 2)?);
                self.build(self.shape(1), |s, k| {
                    let x = s.lane(&n, 1, k, false);
                    let x = s.bin(BinOp::Mul, x[0], Value::Imm(0x0101_0101));
                    let mut sum = ZERO;
                    for &w in &m {
                        let same = s.zero_bytes(w, x);
                        sum = s.bin(BinOp::Add, sum, same);
                    }
                    let all = s.bin(BinOp::Mul, sum, Value::Imm(0x0101_0101));
                    vec![s.bin(BinOp::Srl, all, Value::Imm(24))]
                })
            }
            "adr" => {
                self.count(ops, &[2])?;
                let Some(Operand::Scattered(base, Offset::Lanes(index, modifier))) = ops.get(1)
                else {
                    return Err(self.error_at(1, "expected an address such as `[z1.d, z2.d]`"));
                };
                let (from, by) = (Source::Lanes(self.all(*index)), *modifier);
                let base = Source::Lanes(self.all(*base));
                self.build(self.shape(lane), |s, k| {
                    let x = s.lane(&base, lane, k, false);
                    let i = s.lane(&from, lane, k, false);
                    let i = s.scaled(&i, by);
                    s.add(&x, &i)
                })
            }
            _ => return Ok(false),
        };
        self.put(d, &words);
        Ok(true)
    }

    /// An index after its `lsl #3` or `sxtw #2`.
    pub(super) fn scaled(&mut self, i: &[Value], by: Option<Modifier>) -> Words {
        match by {
            Some(Modifier::Shift(Shift::Lsl, by)) => self.shift_const(Shift::Lsl, i, by.into()),
            Some(Modifier::Extend(extend, by)) => {
                let low = self.extend(i, 4, extend == Extend::Sxtw, i.len());
                self.shift_const(Shift::Lsl, &low, by.into())
            }
            _ => i.to_vec(),
        }
    }

    fn number_or_register(&self, ops: &[Operand], i: usize, lane: u8) -> Result<Words> {
        match &ops[i] {
            Operand::Reg(g) => Ok(self.read(*g)),
            Operand::Imm(n) => Ok(self.imm(*n, lane == 8)),
            _ => Err(self.error_at(i, "expected a register or a number")),
        }
    }

    /// A 1 in each byte of `x` that is the same in `y`.
    pub(super) fn zero_bytes(&mut self, x: Value, y: Value) -> Value {
        let low = Value::Imm(0x7F7F_7F7F);
        let differ = self.bin(BinOp::Xor, x, y);
        let rest = self.bin(BinOp::And, differ, low);
        let carried = self.bin(BinOp::Add, rest, low);
        let some = self.bin(BinOp::Or, carried, differ);
        let top = self.bin(BinOp::Srl, some, Value::Imm(7));
        let ones = Value::Imm(0x0101_0101);
        let some = self.bin(BinOp::And, top, ones);
        self.bin(BinOp::Xor, some, ones)
    }

    /// From the first lane of `n` that is on to the last, then as much of `m` as fits.
    fn spliced(&mut self, p: Value, lane: u8, n: Vreg, m: Vreg) -> Words {
        let [first, count] = self.settled(2, |s| {
            let on = s.bin(BinOp::And, p, Value::Imm(s.every(lane)));
            let first = s.bin(BinOp::Ctz, on, ZERO);
            let last = s.highest(on);
            let span = s.bin(BinOp::Sub, last, first);
            let count = s.bin(BinOp::Add, span, Value::Imm(lane.into()));
            vec![first, s.select((IrCond::Eq, on, ZERO), ZERO, count)]
        })[..] else {
            unreachable!()
        };
        let table = [self.all(n), self.all(m)].concat();
        self.build(self.shape(lane), |s, k| {
            let at = Value::Imm((k * lane).into());
            let inside = s.bin(BinOp::Add, first, at);
            let rest = s.bin(BinOp::Sub, at, count);
            let rest = s.bin(BinOp::Add, rest, Value::Imm(s.span.into()));
            let from = s.select((IrCond::Ltu, at, count), inside, rest);
            s.pick(&table, from, lane)
        })
    }

    /// Half the bytes of `table`, from number `first`.
    fn extracted(&mut self, table: &[Value], first: usize) -> Words {
        let (word, bits) = (first / 4, 8 * (first as u32 % 4));
        self.build(self.shape(4), |s, w| {
            let w = word + usize::from(w);
            if bits == 0 {
                return vec![table[w]];
            }
            let low = s.bin(BinOp::Srl, table[w], Value::Imm(bits));
            let high = s.bin(BinOp::Sll, table[w + 1], Value::Imm(32 - bits));
            vec![s.bin(BinOp::Or, low, high)]
        })
    }

    /// The lanes that are on, moved to the front, then zeros.
    fn packed_lanes(&mut self, p: Value, lane: u8, from: &Source) -> Words {
        let count = self.span / lane;
        self.build(self.shape(lane), |s, k| {
            // The (k+1)th lane that is on, if there is one.
            let mut left = s.bin(BinOp::And, p, Value::Imm(s.every(lane)));
            for _ in 0..k {
                let less = s.bin(BinOp::Sub, left, Value::Imm(1));
                left = s.bin(BinOp::And, left, less);
            }
            let lowest = s.bin(BinOp::Ctz, left, ZERO);
            let mut r = vec![ZERO; (lane / 4) as usize];
            for j in (k..count).rev() {
                let x = s.lane(from, lane, j, false);
                r = s.choose((IrCond::Eq, lowest, Value::Imm((j * lane).into())), &x, &r);
            }
            r
        })
    }
}

//! Dot products, matrices and complex numbers, and the helpers for sines and powers.

use lasm_ir::{BinOp, Cond as IrCond, FloatOp, Op, Reg, Value};

use super::super::FPCR;
use super::super::float::{NO_INEXACT, UE, fields, float_words};
use super::super::neon::{Source, mask};
use super::super::ops::{Lowerer, Words, ZERO};
use super::super::status::{ALTERNATIVE, FLUSH_HALF};
use super::{Result, SHORT, plain};
use crate::a64::parser::{Form, Operand, Shift, Vreg};

/// The fraction bits of 2^(i / 32) and 2^(i / 64), which `fexpa` looks up.
const POWERS_16: [u16; 32] = [
    0x000, 0x016, 0x02D, 0x045, 0x05D, 0x075, 0x08E, 0x0A8, 0x0C2, 0x0DC, 0x0F8, 0x114, 0x130,
    0x14D, 0x16B, 0x189, 0x1A8, 0x1C8, 0x1E8, 0x209, 0x22B, 0x24E, 0x271, 0x295, 0x2BA, 0x2E0,
    0x306, 0x32E, 0x356, 0x37F, 0x3A9, 0x3D4,
];
const POWERS_32: [u32; 64] = [
    0x000000, 0x0164D2, 0x02CD87, 0x043A29, 0x05AAC3, 0x071F62, 0x08980F, 0x0A14D5, 0x0B95C2,
    0x0D1ADF, 0x0EA43A, 0x1031DC, 0x11C3D3, 0x135A2B, 0x14F4F0, 0x16942D, 0x1837F0, 0x19E046,
    0x1B8D3A, 0x1D3EDA, 0x1EF532, 0x20B051, 0x227043, 0x243516, 0x25FED7, 0x27CD94, 0x29A15B,
    0x2B7A3A, 0x2D583F, 0x2F3B79, 0x3123F6, 0x3311C4, 0x3504F3, 0x36FD92, 0x38FBAF, 0x3AFF5B,
    0x3D08A4, 0x3F179A, 0x412C4D, 0x4346CD, 0x45672A, 0x478D75, 0x49B9BE, 0x4BEC15, 0x4E248C,
    0x506334, 0x52A81E, 0x54F35B, 0x5744FD, 0x599D16, 0x5BFBB8, 0x5E60F5, 0x60CCDF, 0x633F89,
    0x65B907, 0x68396A, 0x6AC0C7, 0x6D4F30, 0x6FE4BA, 0x728177, 0x75257D, 0x77D0DF, 0x7A83B3,
    0x7D3E0C,
];
const POWERS_64: [u64; 64] = [
    0x0000000000000,
    0x02C9A3E778061,
    0x059B0D3158574,
    0x0874518759BC8,
    0x0B5586CF9890F,
    0x0E3EC32D3D1A2,
    0x11301D0125B51,
    0x1429AAEA92DE0,
    0x172B83C7D517B,
    0x1A35BEB6FCB75,
    0x1D4873168B9AA,
    0x2063B88628CD6,
    0x2387A6E756238,
    0x26B4565E27CDD,
    0x29E9DF51FDEE1,
    0x2D285A6E4030B,
    0x306FE0A31B715,
    0x33C08B26416FF,
    0x371A7373AA9CB,
    0x3A7DB34E59FF7,
    0x3DEA64C123422,
    0x4160A21F72E2A,
    0x44E086061892D,
    0x486A2B5C13CD0,
    0x4BFDAD5362A27,
    0x4F9B2769D2CA7,
    0x5342B569D4F82,
    0x56F4736B527DA,
    0x5AB07DD485429,
    0x5E76F15AD2148,
    0x6247EB03A5585,
    0x6623882552225,
    0x6A09E667F3BCD,
    0x6DFB23C651A2F,
    0x71F75E8EC5F74,
    0x75FEB564267C9,
    0x7A11473EB0187,
    0x7E2F336CF4E62,
    0x82589994CCE13,
    0x868D99B4492ED,
    0x8ACE5422AA0DB,
    0x8F1AE99157736,
    0x93737B0CDC5E5,
    0x97D829FDE4E50,
    0x9C49182A3F090,
    0xA0C667B5DE565,
    0xA5503B23E255D,
    0xA9E6B5579FDBF,
    0xAE89F995AD3AD,
    0xB33A2B84F15FB,
    0xB7F76F2FB5E47,
    0xBCC1E904BC1D2,
    0xC199BDD85529C,
    0xC67F12E57D14B,
    0xCB720DCEF9069,
    0xD072D4A07897C,
    0xD5818DCFBA487,
    0xDA9E603DB3285,
    0xDFC97337B9B5F,
    0xE502EE78B3FF6,
    0xEA4AFA2A490DA,
    0xEFA1BEE615A27,
    0xF50765B6E4540,
    0xFA7C1819E90D8,
];

/// `ftmad`'s steps of the series for the sine, then for the cosine.
const STEPS_16: [u16; 16] = [
    0x3C00, 0xB155, 0x2030, 0, 0, 0, 0, 0, 0x3C00, 0xB800, 0x293A, 0, 0, 0, 0, 0,
];
const STEPS_32: [u32; 16] = [
    0x3F80_0000,
    0xBE2A_AAAB,
    0x3C08_8886,
    0xB950_08B9,
    0x3636_9D6D,
    0,
    0,
    0,
    0x3F80_0000,
    0xBF00_0000,
    0x3D2A_AAA6,
    0xBAB6_0705,
    0x37CD_37CC,
    0,
    0,
    0,
];
const STEPS_64: [u64; 16] = [
    0x3FF0_0000_0000_0000,
    0xBFC5_5555_5555_5543,
    0x3F81_1111_1110_F30C,
    0xBF2A_01A0_19B9_2FC6,
    0x3EC7_1DE3_51F3_D22B,
    0xBE5A_E5E2_B60F_7B91,
    0x3DE5_D840_8868_552F,
    0,
    0x3FF0_0000_0000_0000,
    0xBFE0_0000_0000_0000,
    0x3FA5_5555_5555_5536,
    0xBF56_C16C_16C1_3A0B,
    0x3EFA_01A0_19B1_E8D8,
    0xBE92_7E4F_7282_F468,
    0x3E21_EE96_D264_1B13,
    0xBDA8_F763_80FB_B401,
];

/// Entry `i` of the table for `lane` bytes, as words.
fn entry(lane: u8, i: usize, tables: (&[u16], &[u32], &[u64])) -> Words {
    match lane {
        2 => vec![Value::Imm(tables.0[i].into())],
        4 => vec![Value::Imm(tables.1[i])],
        _ => {
            let x = tables.2[i];
            vec![Value::Imm(x as u32), Value::Imm((x >> 32) as u32)]
        }
    }
}

impl Lowerer<'_> {
    pub(super) fn mixed(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        let governor = self.governor(ops, 1);
        let lane = match ops.first() {
            Some(Operand::Scalable(Vreg {
                form: Form::Lanes(_, lane),
                ..
            })) => *lane,
            _ => return Ok(false),
        };
        let bits = 8 * lane;
        let words = match mnemonic {
            "sdot" | "udot" if lane == 8 || self.zlane(ops, 1)? == 2 => {
                self.dot_of_halves(mnemonic == "sdot", lane, ops)?
            }
            "fdot" => {
                self.count(ops, &[3])?;
                if (lane, self.zlane(ops, 1)?) != (4, 2) {
                    return Ok(false);
                }
                let sum = self.source(ops, 0, 4)?;
                let a = self.source(ops, 1, 2)?;
                let (b, one) = self.grouped(ops, 2, 2)?;
                self.build(self.shape(4), |s, k| {
                    let pairs = [0, 1].map(|i| {
                        let x = s.lane(&a, 2, 2 * k + i, false)[0];
                        vec![x, s.lane(&b, 2, 2 * one.unwrap_or(k) + i, false)[0]]
                    });
                    let mut products = s.exact_halves(&pairs);
                    if !s.one_nan {
                        let inputs = [0, 1].map(|j| [pairs[0][j], pairs[1][j]]).concat();
                        let nan = s.first_nan_half(&inputs);
                        let widened = s.settled(1, |s| {
                            let control = Some(NO_INEXACT);
                            s.fop_raised(FloatOp::Widen, 16, vec![nan], control).0
                        })[0];
                        products = s.select((IrCond::Ne, nan, ZERO), widened, products);
                    }
                    let old = s.lane(&sum, 4, k, false)[0];
                    s.fop(FloatOp::Add, 32, vec![old, products], None)
                })
            }
            "sdot" | "udot" | "usdot" | "sudot" | "bfdot" => {
                let mut from: Vec<Operand> = ops.iter().map(plain).collect();
                // An index picks as many lanes as one sum takes, four bytes.
                if let Some(Operand::Vector(v)) = from.last_mut()
                    && let Form::Element(_, i) = v.form
                {
                    v.form = Form::Element(4, i);
                }
                self.neon_words(mnemonic, &from)?
            }
            "cdot" => self.complex_dot(ops)?,
            "cmla" | "sqrdcmlah" => self.complex_integers(mnemonic == "cmla", ops)?,
            "cadd" | "sqcadd" => {
                self.count(ops, &[4])?;
                let turn = self.quarters(ops)?;
                if turn % 2 == 0 {
                    return Err(self.error_at(3, "expected `#90` or `#270`"));
                }
                let from = [self.source(ops, 1, lane)?, self.source(ops, 2, lane)?];
                let saturates = mnemonic == "sqcadd";
                self.build(self.shape(lane), |s, k| {
                    let x = s.lane(&from[0], lane, k, saturates);
                    let y = s.lane(&from[1], lane, k ^ 1, saturates);
                    let add = (turn == 1) == (k % 2 == 1);
                    match (saturates, add) {
                        (true, _) => s.bounded_add(add, true, &x, &y, bits.into()),
                        (_, true) => s.add(&x, &y),
                        _ => s.sub(&x, &y),
                    }
                })
            }
            "fmmla" => {
                self.count(ops, &[3])?;
                if lane != 4 && self.span == SHORT {
                    return Err(self.error("`fmmla` on doubles needs vectors of 256 bits"));
                }
                let from = self.sources(ops, 0, lane)?;
                self.build(self.shape(lane), |s, k| {
                    let (row, column) = (k / 2 * 2, k % 2 * 2);
                    let mut products = Words::new();
                    for i in 0..2 {
                        let x = s.lane(&from[1], lane, row + i, false);
                        let y = s.lane(&from[2], lane, column + i, false);
                        products.extend(s.fop(FloatOp::Mul, bits, [x, y].concat(), None));
                    }
                    let sum = s.fop(FloatOp::Add, bits, products, None);
                    let z = s.lane(&from[0], lane, k, false);
                    s.fop(FloatOp::Add, bits, [z, sum].concat(), None)
                })
            }
            "fexpa" => {
                self.count(ops, &[2])?;
                let from = self.source(ops, 1, lane)?;
                let (index, low, fraction) = match lane {
                    2 => (5, 10, 10),
                    4 => (6, 23, 23),
                    _ => (6, 52, 20),
                };
                let exponent = mask(8 * u32::from(lane.min(4)) - 1 - fraction);
                debug_assert_eq!(low % 32, fraction);
                let tables = (&POWERS_16[..], &POWERS_32[..], &POWERS_64[..]);
                let entries: Vec<Words> = (0..1 << index).map(|i| entry(lane, i, tables)).collect();
                self.build(self.shape(lane), |s, k| {
                    let x = s.lane(&from, lane, k, false)[0];
                    let i = s.bin(BinOp::And, x, Value::Imm(mask(index)));
                    let mut r = s.chosen(&entries, i);
                    let up = s.bin(BinOp::Srl, x, Value::Imm(index));
                    let up = s.bin(BinOp::And, up, Value::Imm(exponent));
                    let up = s.bin(BinOp::Sll, up, Value::Imm(fraction));
                    let top = r.len() - 1;
                    r[top] = s.bin(BinOp::Or, r[top], up);
                    r
                })
            }
            "ftsmul" | "ftssel" => {
                self.count(ops, &[3])?;
                let from = self.sources(ops, 1, lane)?;
                let (sign, exponent, _) = fields(bits);
                self.build(self.shape(lane), |s, k| {
                    let x = s.lane(&from[0], lane, k, false);
                    let how = s.lane(&from[1], lane, k, false)[0];
                    let odd = s.bin(BinOp::And, how, Value::Imm(1));
                    let top = x.len() - 1;
                    if mnemonic == "ftsmul" {
                        let mut r = s.fop(FloatOp::Mul, bits, [&x[..], &x].concat(), None);
                        let mut size = s.bin(BinOp::And, r[top], Value::Imm(sign - 1));
                        if top == 1 {
                            let rest = s.set(IrCond::Ne, r[0], ZERO);
                            size = s.bin(BinOp::Or, size, rest);
                        }
                        let up = s.bin(BinOp::Sll, odd, Value::Imm(sign.trailing_zeros()));
                        let signed = s.bin(BinOp::And, r[top], Value::Imm(sign - 1));
                        let signed = s.bin(BinOp::Or, signed, up);
                        let nan = (IrCond::Gtu, size, Value::Imm(exponent));
                        r[top] = s.select(nan, r[top], signed);
                        return r;
                    }
                    let mut r = s.choose((IrCond::Ne, odd, ZERO), &float_words(1.0, bits), &x);
                    let turn = s.bin(BinOp::And, how, Value::Imm(2));
                    let turn = s.bin(BinOp::Sll, turn, Value::Imm(sign.trailing_zeros() - 1));
                    r[top] = s.bin(BinOp::Xor, r[top], turn);
                    r
                })
            }
            "ftmad" => {
                self.count(ops, &[4])?;
                let step = self.int(ops, 3, 0, 7)? as usize;
                let from = self.sources(&ops[1..3], 0, lane)?;
                let tables = (&STEPS_16[..], &STEPS_32[..], &STEPS_64[..]);
                let (sine, cosine) = (entry(lane, step, tables), entry(lane, step + 8, tables));
                self.build(self.shape(lane), |s, k| {
                    let x = s.lane(&from[0], lane, k, false);
                    let y = s.lane(&from[1], lane, k, false);
                    let sign = s.bin(BinOp::And, y[y.len() - 1], Value::Imm(fields(bits).0));
                    let start = s.choose((IrCond::Ne, sign, ZERO), &cosine, &sine);
                    let y = s.magnitude(&y, bits);
                    s.fop(FloatOp::Fma, bits, [x, y, start, vec![ZERO]].concat(), None)
                })
            }
            "fscale" => {
                self.count(ops, &[4])?;
                let from = self.sources(ops, 2, lane)?;
                self.under(governor, lane, |s| {
                    s.build(s.shape(lane), |s, k| {
                        let x = s.lane(&from[0], lane, k, false);
                        let by = s.lane(&from[1], lane, k, true);
                        s.scaled_float(&x, &by, bits)
                    })
                })
            }
            _ => return Ok(false),
        };
        let d = self.zreg(ops, 0)?;
        self.put_under(d, governor, lane, &words);
        Ok(true)
    }

    fn chosen(&mut self, entries: &[Words], i: Value) -> Words {
        (0..entries[0].len())
            .map(|w| {
                let column: Words = entries.iter().map(|e| e[w]).collect();
                self.one_of(&column, i, 0)
            })
            .collect()
    }

    fn one_of(&mut self, table: &[Value], i: Value, from: u32) -> Value {
        if let [value] = table {
            return *value;
        }
        let (left, right) = table.split_at(table.len() / 2);
        let middle = from + left.len() as u32;
        self.settled(1, |s| {
            let left = s.one_of(left, i, from);
            let right = s.one_of(right, i, middle);
            vec![s.select((IrCond::Ltu, i, Value::Imm(middle)), left, right)]
        })[0]
    }

    /// The rotation as quarter turns.
    fn quarters(&self, ops: &[Operand]) -> Result<u8> {
        let i = ops.len() - 1;
        match self.int(ops, i, 0, 270)? {
            n if n % 90 == 0 => Ok((n / 90) as u8),
            _ => Err(self.error_at(i, "expected a rotation such as `#90`")),
        }
    }

    /// The lanes of operand `i`, `group` of them for each sum, and whether an index picks one
    /// group for all.
    pub(super) fn grouped(
        &mut self,
        ops: &[Operand],
        i: usize,
        lane: u8,
    ) -> Result<(Source, Option<u8>)> {
        match self.zreg(ops, i)? {
            Vreg {
                n,
                form: Form::Element(from, index),
            } if from == lane => {
                let all = Vreg {
                    n,
                    form: Form::Lanes(SHORT / lane, lane),
                };
                if index * lane >= SHORT {
                    return Err(self.error_at(i, format!("lane {index} is past the register")));
                }
                Ok((Source::Lanes(self.all(all)), Some(index)))
            }
            _ => Ok((self.source(ops, i, lane)?, None)),
        }
    }

    /// The first signaling NaN among some f16 values, else the first quiet one, else 0.
    fn first_nan_half(&mut self, halves: &[Value]) -> Value {
        let mut found = ZERO;
        for signaling in [false, true] {
            for &x in halves.iter().rev() {
                found = self.settled(1, |s| {
                    // Turning the quiet bit over puts signaling NaNs above all else.
                    let (turned, above) = if signaling {
                        (0x200, 0x7E00)
                    } else {
                        (0, 0x7C00)
                    };
                    let size = s.bin(BinOp::And, x, Value::Imm(0x7FFF));
                    let size = s.bin(BinOp::Xor, size, Value::Imm(turned));
                    let one = (IrCond::Gtu, size, Value::Imm(above));
                    vec![s.select(one, x, found)]
                })[0];
            }
        }
        found
    }

    // Two products of halfwords in each 32-bit sum, or four in each 64-bit one.
    fn dot_of_halves(&mut self, signed: bool, lane: u8, ops: &[Operand]) -> Result<Words> {
        self.count(ops, &[3])?;
        let (per, words) = (lane / 2, usize::from(lane / 4));
        let acc = self.source(ops, 0, lane)?;
        let a = self.source(ops, 1, 2)?;
        let (b, one) = self.grouped(ops, 2, 2)?;
        Ok(self.build(self.shape(lane), |s, k| {
            let mut sum = s.lane(&acc, lane, k, false);
            for i in 0..per {
                sum = s.settled(words, |s| {
                    let x = s.lane(&a, 2, per * k + i, signed)[0];
                    let y = s.lane(&b, 2, per * one.unwrap_or(k) + i, signed)[0];
                    let p = s.bin(BinOp::Mul, x, y);
                    let p = s.extend(&[p], 4, signed, words);
                    s.add(&sum, &p)
                });
            }
            sum
        }))
    }

    // Two products of complex numbers, or their real or imaginary parts, in each sum.
    fn complex_dot(&mut self, ops: &[Operand]) -> Result<Words> {
        self.count(ops, &[4])?;
        let turn = self.quarters(ops)?;
        let out = self.zlane(ops, 0)?;
        let lane = out / 4;
        if lane == 0 {
            return Err(self.error_at(0, "expected `.s` or `.d` lanes"));
        }
        let acc = self.source(ops, 0, out)?;
        let a = self.source(ops, 1, lane)?;
        let (b, one) = self.grouped(ops, 2, lane)?;
        let minus = matches!(turn, 0 | 3);
        let words = usize::from(out / 4);
        Ok(self.build(self.shape(out), |s, k| {
            let mut sum = s.lane(&acc, out, k, false);
            for i in 0..4 {
                sum = s.settled(words, |s| {
                    let x = s.lane(&a, lane, 4 * k + i, true)[0];
                    let at = 4 * one.unwrap_or(k) + (i ^ (turn & 1));
                    let y = s.lane(&b, lane, at, true)[0];
                    let p = s.bin(BinOp::Mul, x, y);
                    let p = s.extend(&[p], 4, true, words);
                    if minus && i % 2 == 1 {
                        s.sub(&sum, &p)
                    } else {
                        s.add(&sum, &p)
                    }
                });
            }
            sum
        }))
    }

    // `cmla`, and `sqrdcmlah` with the doubled high half of each product.
    fn complex_integers(&mut self, plainly: bool, ops: &[Operand]) -> Result<Words> {
        self.count(ops, &[4])?;
        let turn = self.quarters(ops)?;
        let lane = self.zlane(ops, 0)?;
        let acc = self.source(ops, 0, lane)?;
        let a = self.source(ops, 1, lane)?;
        let (b, one) = self.grouped(ops, 2, lane)?;
        let odd = turn & 1;
        Ok(self.build(self.shape(lane), |s, k| {
            let (pair, imaginary) = (k / 2, k % 2);
            let z = s.lane(&acc, lane, k, true);
            let x = s.lane(&a, lane, 2 * pair + odd, true);
            let y = s.lane(&b, lane, 2 * one.unwrap_or(pair) + (odd ^ imaginary), true);
            let minus = if imaginary == 0 {
                matches!(turn, 1 | 2)
            } else {
                turn >= 2
            };
            if !plainly {
                return s.doubled_high_sum(&z, &x, &y, lane, minus);
            }
            let p = s.mul(&x, &y);
            if minus { s.sub(&z, &p) } else { s.add(&z, &p) }
        }))
    }

    /// `x * 2^by`, rounded once.
    // An f64 as the f16 an arithmetic instruction gives: FZ16 makes a denormal zero before it is
    // rounded, which `fcvt` doesn't do.
    fn halve_flushing(&mut self, x: &[Value]) -> Words {
        let size = self.bin(BinOp::Sll, x[1], Value::Imm(1));
        let least = Value::Imm((1023 - 14) << 21);
        let below = self.bin(BinOp::Sub, size, Value::Imm(1));
        let mut tiny = self.set(IrCond::Ltu, below, least);
        let on = Value::Imm(FLUSH_HALF.trailing_zeros());
        let on = self.bin(BinOp::Srl, Value::Reg(Reg(FPCR)), on);
        tiny = self.bin(BinOp::And, tiny, on);
        let test = (IrCond::Ne, tiny, ZERO);
        let word = Value::Imm(!(FLUSH_HALF | ALTERNATIVE));
        let word = self.bin(BinOp::And, Value::Reg(Reg(FPCR)), word);
        let (r, raised) = (self.temp(), self.temp());
        self.push(Op::Float {
            op: FloatOp::Halve,
            bits: 64,
            dst: vec![r, raised],
            args: vec![x[0], x[1], word],
        });
        let raised = self.select(test, Value::Imm(UE), Value::Reg(raised));
        self.raise(raised);
        let sign = self.bin(BinOp::Srl, x[1], Value::Imm(16));
        let sign = self.bin(BinOp::And, sign, Value::Imm(0x8000));
        vec![self.select(test, sign, Value::Reg(r))]
    }

    fn scaled_float(&mut self, x: &[Value], by: &[Value], bits: u8) -> Words {
        let far = 5000;
        let by = if bits == 64 {
            let near = self.clamp(by[0], -far, far);
            let fits = self.bin(BinOp::Sra, by[0], Value::Imm(31));
            let past = self.select(
                (IrCond::Lt, by[1], ZERO),
                Value::Imm(-far as u32),
                Value::Imm(far as u32),
            );
            self.select((IrCond::Eq, by[1], fits), near, past)
        } else {
            // A double holds every float scaled this far, and rounding comes with the narrowing.
            self.clamp(by[0], -400, 400)
        };
        if bits != 64 {
            let wide = if bits == 16 {
                // This bit asks for the value alone: FZ16 flushes it, and AHP doesn't apply.
                let single = self.fop(FloatOp::Widen, 16, x.to_vec(), Some(NO_INEXACT));
                self.quietly(|s| s.fop(FloatOp::Widen, 32, single, None))
            } else {
                self.fop(FloatOp::Widen, 32, x.to_vec(), None)
            };
            let exponent = self.bin(BinOp::Add, by, Value::Imm(1023));
            let factor = self.bin(BinOp::Sll, exponent, Value::Imm(20));
            let args = vec![wide[0], wide[1], ZERO, factor];
            let r = self.fop(FloatOp::Mul, 64, args, None);
            if bits == 16 && self.tracks {
                return self.halve_flushing(&r);
            }
            let narrow = if bits == 16 {
                FloatOp::Halve
            } else {
                FloatOp::Narrow
            };
            return self.fop(narrow, 64, r, None);
        }
        let x = self.settled(2, |s| s.flushed(x, 64));
        let (_, exponent, _) = fields(64);
        let field = |s: &mut Self, top: Value| {
            let field = s.bin(BinOp::And, top, Value::Imm(exponent));
            s.bin(BinOp::Srl, field, Value::Imm(20))
        };
        // A denormal is made normal first.
        let [low, high, e] = self.settled(3, |s| {
            let up = [&x[..], &float_words(2f64.powi(64), 64)].concat();
            let up = s.quietly(|s| s.fop(FloatOp::Mul, 64, up, None));
            let own = field(s, x[1]);
            let raised = field(s, up[1]);
            let raised = s.bin(BinOp::Sub, raised, Value::Imm(64));
            let small = (IrCond::Eq, own, ZERO);
            vec![
                s.select(small, up[0], x[0]),
                s.select(small, up[1], x[1]),
                s.select(small, raised, own),
            ]
        })[..] else {
            unreachable!()
        };
        // Zero, infinity and NaN stay as they are.
        let special = {
            let size = self.bin(BinOp::And, x[1], Value::Imm(exponent));
            let endless = self.set(IrCond::Eq, size, Value::Imm(exponent));
            let size = self.bin(BinOp::Sll, x[1], Value::Imm(1));
            let rest = self.bin(BinOp::Or, size, x[0]);
            let zero = self.set(IrCond::Eq, rest, ZERO);
            let either = self.bin(BinOp::Or, endless, zero);
            (IrCond::Ne, either, ZERO)
        };
        // One last multiplication does all the rounding.
        let to = self.bin(BinOp::Add, e, by);
        let to = self.clamp(to, -64, 0x7FF);
        let under = (IrCond::Le, to, ZERO);
        let over = (IrCond::Eq, to, Value::Imm(0x7FF));
        let lifted = self.bin(BinOp::Add, to, Value::Imm(70));
        let to = self.select(under, lifted, to);
        let to = self.select(over, Value::Imm(0x7FE), to);
        let factor = self.select(under, Value::Imm((1023 - 70) << 20), Value::Imm(1023 << 20));
        let factor = self.select(over, Value::Imm(1024 << 20), factor);
        let kept = self.bin(BinOp::And, high, Value::Imm(!exponent));
        let to = self.shift_const(Shift::Lsl, &[to], 20)[0];
        let moved = self.bin(BinOp::Or, kept, to);
        let args = vec![
            self.select(special, x[0], low),
            self.select(special, x[1], moved),
            ZERO,
            self.select(special, Value::Imm(1023 << 20), factor),
        ];
        self.fop(FloatOp::Mul, 64, args, None)
    }
}

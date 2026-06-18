//! The optional extensions: checksums, ciphers and hashes, dot products, complex numbers, and
//! the small ones of Armv8.3 to Armv8.5.

use lasm_ir::{BinOp, Cond as IrCond, Diagnostic, FloatOp, Op, SimdOp, Value};

use super::NZCV;
use super::float::{CURRENT, ZERO_WARD, float_words};
use super::neon::{Shape, Source, whole};
use super::ops::{Lowerer, Words, ZERO};
use crate::a64::parser::{Form, Operand, Shift, Vreg};

type Result<T> = std::result::Result<T, Diagnostic>;

/// The invalid-operation flag in the runtime's order.
const INVALID: u32 = 1;

/// Instructions the runtime does whole: the lane size, and the operands in the order it takes
/// them.
const WHOLE: &[(&str, SimdOp, u8, &[usize])] = &[
    ("aesmc", SimdOp::AesMc, 8, &[1]),
    ("aesimc", SimdOp::AesImc, 8, &[1]),
    ("sha1su1", SimdOp::Sha1Su1, 32, &[0, 1]),
    ("sha256h", SimdOp::Sha256H, 32, &[0, 1, 2]),
    ("sha256h2", SimdOp::Sha256H2, 32, &[1, 0, 2]),
    ("sha256su0", SimdOp::Sha256Su0, 32, &[0, 1]),
    ("sha256su1", SimdOp::Sha256Su1, 32, &[0, 1, 2]),
    ("sha512h", SimdOp::Sha512H, 64, &[0, 1, 2]),
    ("sha512h2", SimdOp::Sha512H2, 64, &[0, 1, 2]),
    ("sha512su0", SimdOp::Sha512Su0, 64, &[0, 1]),
    ("sha512su1", SimdOp::Sha512Su1, 64, &[0, 1, 2]),
    ("sm3partw1", SimdOp::Sm3PartW1, 32, &[0, 1, 2]),
    ("sm3partw2", SimdOp::Sm3PartW2, 32, &[0, 1, 2]),
    ("sm4e", SimdOp::Sm4E, 32, &[0, 1]),
    ("sm4ekey", SimdOp::Sm4EKey, 32, &[1, 2]),
];

impl Lowerer<'_> {
    /// Lowers `mnemonic` if it is a vector instruction of an extension, and says whether it was.
    pub(crate) fn extension(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        if let Some((_, op, bits, order)) = WHOLE.iter().find(|(name, ..)| *name == mnemonic) {
            let count = 1 + *order.iter().max().unwrap_or(&0);
            self.count(ops, &[count])?;
            let mut args = Vec::new();
            for &i in *order {
                args.extend(whole(self.arranged(ops, i)?.0));
            }
            let r = self.simd(*op, *bits, args, 4);
            self.write_whole(ops, &r)?;
            return Ok(true);
        }
        match mnemonic {
            "aese" | "aesd" => {
                self.count(ops, &[2])?;
                let (d, n) = (self.arranged(ops, 0)?.0, self.arranged(ops, 1)?.0);
                // x86 adds the key after the round, ARM before it.
                let mut args = self.logic(BinOp::Xor, &whole(d), &whole(n));
                args.extend([ZERO; 4]);
                let op = if mnemonic == "aese" {
                    SimdOp::AesEncLast
                } else {
                    SimdOp::AesDecLast
                };
                let r = self.simd(op, 8, args, 4);
                self.write_vector(d, &r);
            }
            "sha1c" | "sha1p" | "sha1m" => {
                self.count(ops, &[3])?;
                let (d, n) = (self.arranged(ops, 0)?.0, self.arranged(ops, 1)?.0);
                let mut args = whole(d);
                args.push(whole(n)[0]);
                args.extend(whole(self.arranged(ops, 2)?.0));
                let op = match mnemonic {
                    "sha1c" => SimdOp::Sha1C,
                    "sha1p" => SimdOp::Sha1P,
                    _ => SimdOp::Sha1M,
                };
                let r = self.simd(op, 32, args, 4);
                self.write_whole(ops, &r)?;
            }
            "sha1h" => {
                self.count(ops, &[2])?;
                let n = whole(self.arranged(ops, 1)?.0)[0];
                let r = self.rotate(n, 30);
                self.write_whole(ops, &[r, ZERO, ZERO, ZERO])?;
            }
            "sha1su0" => {
                self.count(ops, &[3])?;
                let d = whole(self.arranged(ops, 0)?.0);
                let n = whole(self.arranged(ops, 1)?.0);
                let m = whole(self.arranged(ops, 2)?.0);
                let next = [d[2], d[3], n[0], n[1]];
                let r = self.logic(BinOp::Xor, &d, &next);
                let r = self.logic(BinOp::Xor, &r, &m);
                self.write_settled(ops, r)?;
            }
            "eor3" | "bcax" => {
                self.count(ops, &[4])?;
                let n = whole(self.arranged(ops, 1)?.0);
                let m = whole(self.arranged(ops, 2)?.0);
                let mut a = whole(self.arranged(ops, 3)?.0);
                let first = if mnemonic == "bcax" {
                    a = self.not(&a);
                    self.logic(BinOp::And, &m, &a)
                } else {
                    self.logic(BinOp::Xor, &m, &a)
                };
                let r = self.logic(BinOp::Xor, &n, &first);
                self.write_settled(ops, r)?;
            }
            "rax1" | "xar" => {
                self.count(ops, &[if mnemonic == "xar" { 4 } else { 3 }])?;
                let n = whole(self.arranged(ops, 1)?.0);
                let m = whole(self.arranged(ops, 2)?.0);
                let r = if mnemonic == "xar" {
                    let by = self.int(ops, 3, 0, 63)? as u32;
                    let both = self.logic(BinOp::Xor, &n, &m);
                    let low = self.shift_const(Shift::Ror, &both[..2], by);
                    let high = self.shift_const(Shift::Ror, &both[2..], by);
                    [low, high].concat()
                } else {
                    let low = self.shift_const(Shift::Ror, &m[..2], 63);
                    let high = self.shift_const(Shift::Ror, &m[2..], 63);
                    self.logic(BinOp::Xor, &n, &[low, high].concat())
                };
                self.write_settled(ops, r)?;
            }
            "sm3ss1" => {
                self.count(ops, &[4])?;
                let n = whole(self.arranged(ops, 1)?.0)[3];
                let m = whole(self.arranged(ops, 2)?.0)[3];
                let a = whole(self.arranged(ops, 3)?.0)[3];
                let turned = self.rotate(n, 12);
                let sum = self.bin(BinOp::Add, turned, m);
                let sum = self.bin(BinOp::Add, sum, a);
                let r = self.rotate(sum, 7);
                self.write_whole(ops, &[ZERO, ZERO, ZERO, r])?;
            }
            "sm3tt1a" | "sm3tt1b" | "sm3tt2a" | "sm3tt2b" => {
                self.count(ops, &[3])?;
                let mut args = whole(self.arranged(ops, 0)?.0);
                args.push(whole(self.arranged(ops, 1)?.0)[3]);
                let word = Shape { count: 4, lane: 4 };
                match self.operand(ops, 2, word)? {
                    Source::Each(w) => args.extend(w),
                    Source::Lanes(_) => {
                        return Err(self.error_at(2, "expected a lane such as `v2.s[0]`"));
                    }
                }
                let op = match mnemonic {
                    "sm3tt1a" => SimdOp::Sm3Tt1A,
                    "sm3tt1b" => SimdOp::Sm3Tt1B,
                    "sm3tt2a" => SimdOp::Sm3Tt2A,
                    _ => SimdOp::Sm3Tt2B,
                };
                let r = self.simd(op, 32, args, 4);
                self.write_whole(ops, &r)?;
            }
            "sdot" | "udot" | "usdot" | "sudot" => self.dot(mnemonic, ops)?,
            "smmla" | "ummla" | "usmmla" => self.matrix(mnemonic, ops)?,
            "bfcvt" => {
                self.count(ops, &[2])?;
                let (d, to) = self.scalar(ops, 0)?;
                let (_, from) = self.scalar(ops, 1)?;
                if (to, from) != (16, 32) {
                    return Err(self.error("expected `h0, s1`"));
                }
                let x = self.fvalue(ops, 1, 32)?;
                let r = self.fop(FloatOp::Brain, 32, x, None);
                self.write_vector(d, &r);
            }
            "bfcvtn" | "bfcvtn2" => {
                self.count(ops, &[2])?;
                let (d, shape) = self.arranged(ops, 0)?;
                let four = Shape { count: 4, lane: 4 };
                let high = mnemonic.ends_with('2');
                if shape.lane != 2 || (shape.count == 8) != high {
                    return Err(self.error_at(0, "expected `.4h`, or `.8h` for `bfcvtn2`"));
                }
                let a = self.operand(ops, 1, four)?;
                let r = self.build(Shape { count: 4, lane: 2 }, |s, k| {
                    let x = s.lane(&a, 4, k, false);
                    s.fop(FloatOp::Brain, 32, x, None)
                });
                self.write_half(d, high, &r);
            }
            "bfdot" | "bfmmla" => self.brain_dot(mnemonic == "bfmmla", ops)?,
            "bfmlalb" | "bfmlalt" => {
                self.count(ops, &[3])?;
                let (d, shape) = self.arranged(ops, 0)?;
                let halves = Shape { count: 8, lane: 2 };
                if shape != (Shape { count: 4, lane: 4 }) {
                    return Err(self.error_at(0, "expected `.4s` lanes"));
                }
                let a = self.operand(ops, 1, halves)?;
                let b = self.operand(ops, 2, halves)?;
                let top = u8::from(mnemonic == "bfmlalt");
                let r = self.build(shape, |s, k| {
                    let mut args = Vec::new();
                    for from in [&a, &b] {
                        let half = s.lane(from, 2, 2 * k + top, false)[0];
                        args.push(s.bin(BinOp::Sll, half, Value::Imm(16)));
                    }
                    args.extend([s.acc(d, k), ZERO]);
                    s.fop(FloatOp::Fma, 32, args, None)
                });
                self.write_vector(d, &r);
            }
            "fcmla" | "fcadd" => self.complex(mnemonic == "fcmla", ops)?,
            "frint32z" | "frint32x" | "frint64z" | "frint64x" => {
                self.round_within(mnemonic, ops)?
            }
            "fjcvtzs" => {
                self.count(ops, &[2])?;
                let d = self.reg(ops, 0)?;
                let (n, shape) = self.arranged(ops, 1)?;
                if shape.lane != 8 {
                    return Err(self.error_at(1, "expected a `d` register"));
                }
                let x = self.read_vector(n);
                let (r, exact) = self.convert_js(&x);
                self.write(d, &[r]);
                self.set_nzcv([ZERO, exact, ZERO, ZERO]);
            }
            _ => return Ok(false),
        }
        Ok(true)
    }

    /// The same for the ones on general registers.
    pub(crate) fn general_extension(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<bool> {
        match mnemonic {
            "cfinv" | "axflag" | "xaflag" => {
                self.count(ops, &[0])?;
                let [n, z, c, v] = std::array::from_fn(|k| self.flag(k as u8));
                let one = Value::Imm(1);
                let flags = match mnemonic {
                    "cfinv" => [n, z, self.bin(BinOp::Xor, c, one), v],
                    "axflag" => {
                        let ordered = self.bin(BinOp::Xor, v, one);
                        let equal = self.bin(BinOp::Or, z, v);
                        [ZERO, equal, self.bin(BinOp::And, c, ordered), ZERO]
                    }
                    _ => {
                        let below = self.bin(BinOp::Xor, c, one);
                        let differs = self.bin(BinOp::Xor, z, one);
                        [
                            self.bin(BinOp::And, below, differs),
                            self.bin(BinOp::And, z, c),
                            self.bin(BinOp::Or, c, z),
                            self.bin(BinOp::And, below, z),
                        ]
                    }
                };
                self.set_nzcv(flags);
            }
            "rmif" => {
                self.count(ops, &[3])?;
                let value = self.read(self.reg(ops, 0)?);
                let by = self.int(ops, 1, 0, 63)? as u32;
                let which = self.int(ops, 2, 0, 15)? as u32;
                let low = self.shift_const(Shift::Ror, &value, by)[0];
                let flags = std::array::from_fn(|k| {
                    let bit = 3 - k as u32;
                    if which >> bit & 1 == 0 {
                        return self.flag(k as u8);
                    }
                    let down = self.bin(BinOp::Srl, low, Value::Imm(bit));
                    self.bin(BinOp::And, down, Value::Imm(1))
                });
                self.set_nzcv(flags);
            }
            "setf8" | "setf16" => {
                self.count(ops, &[1])?;
                let value = self.read(self.reg(ops, 0)?)[0];
                let bits = if mnemonic == "setf8" { 8 } else { 16 };
                let mut bit = |at: u32| {
                    let down = self.bin(BinOp::Srl, value, Value::Imm(at));
                    self.bin(BinOp::And, down, Value::Imm(1))
                };
                let (n, above) = (bit(bits - 1), bit(bits));
                let low = self.bin(BinOp::And, value, Value::Imm((1 << bits) - 1));
                let z = self.set(IrCond::Eq, low, ZERO);
                let v = self.bin(BinOp::Xor, n, above);
                self.set_nzcv([n, z, self.flag(2), v]);
            }
            "abs" => {
                self.count(ops, &[2])?;
                let (d, n) = (self.reg(ops, 0)?, self.reg(ops, 1)?);
                let value = self.read(n);
                let sign = self.bin(BinOp::Sra, value[value.len() - 1], Value::Imm(31));
                let signs = vec![sign; value.len()];
                let turned = self.logic(BinOp::Xor, &value, &signs);
                let r = self.sub(&turned, &signs);
                self.write(d, &r);
            }
            "ctz" => {
                self.count(ops, &[2])?;
                let (d, n) = (self.reg(ops, 0)?, self.reg(ops, 1)?);
                let value = self.read(n);
                let mut r = self.bin(BinOp::Ctz, value[0], ZERO);
                if d.wide {
                    let high = self.bin(BinOp::Ctz, value[1], ZERO);
                    let high = self.bin(BinOp::Add, high, Value::Imm(32));
                    r = self.select((IrCond::Eq, value[0], ZERO), high, r);
                }
                self.write(d, &[r, ZERO]);
            }
            "cnt" => {
                self.count(ops, &[2])?;
                let (d, n) = (self.reg(ops, 0)?, self.reg(ops, 1)?);
                let mut sum = ZERO;
                for w in self.read(n) {
                    let bytes = self.bits_in_bytes(w);
                    sum = self.bin(BinOp::Add, sum, bytes);
                }
                let sum = self.bin(BinOp::Mul, sum, Value::Imm(0x0101_0101));
                let r = self.bin(BinOp::Srl, sum, Value::Imm(24));
                self.write(d, &[r, ZERO]);
            }
            "smax" | "smin" | "umax" | "umin" => {
                self.count(ops, &[3])?;
                let (d, n) = (self.reg(ops, 0)?, self.reg(ops, 1)?);
                let signed = mnemonic.starts_with('s');
                let a = self.read(n);
                let b = match &ops[2] {
                    Operand::Reg(m) => self.read(*m),
                    _ => {
                        let (min, max) = if signed { (-128, 127) } else { (0, 255) };
                        let value = self.int(ops, 2, min, max)?;
                        self.imm(value, d.wide)
                    }
                };
                let less = self.less(&a, &b, signed);
                let (first, second) = if mnemonic.ends_with("max") {
                    (b, a)
                } else {
                    (a, b)
                };
                let r: Words = (first.iter().zip(&second))
                    .map(|(&x, &y)| self.select(less, x, y))
                    .collect();
                self.write(d, &r);
            }
            "crc32b" | "crc32h" | "crc32w" | "crc32x" | "crc32cb" | "crc32ch" | "crc32cw"
            | "crc32cx" => {
                self.count(ops, &[3])?;
                let d = self.reg(ops, 0)?;
                let bits = match mnemonic.as_bytes()[mnemonic.len() - 1] {
                    b'b' => 8,
                    b'h' => 16,
                    b'w' => 32,
                    _ => 64,
                };
                let op = if mnemonic.len() > 6 {
                    SimdOp::Crc
                } else {
                    SimdOp::CrcIeee
                };
                let start = self.read(self.reg(ops, 1)?)[0];
                let mut data = self.read(self.reg(ops, 2)?);
                data.resize(2, ZERO);
                let r = self.simd(op, bits, vec![start, data[0], data[1]], 1);
                self.write(d, &r);
            }
            _ => return Ok(signs(mnemonic)),
        }
        Ok(true)
    }

    /// How many bits are set in each byte of `x`.
    pub(crate) fn bits_in_bytes(&mut self, x: Value) -> Value {
        let half = self.bin(BinOp::Srl, x, Value::Imm(1));
        let half = self.bin(BinOp::And, half, Value::Imm(0x5555_5555));
        let pairs = self.bin(BinOp::Sub, x, half);
        let lo = self.bin(BinOp::And, pairs, Value::Imm(0x3333_3333));
        let hi = self.bin(BinOp::Srl, pairs, Value::Imm(2));
        let hi = self.bin(BinOp::And, hi, Value::Imm(0x3333_3333));
        let nibbles = self.bin(BinOp::Add, lo, hi);
        let up = self.bin(BinOp::Srl, nibbles, Value::Imm(4));
        let sum = self.bin(BinOp::Add, nibbles, up);
        self.bin(BinOp::And, sum, Value::Imm(0x0F0F_0F0F))
    }

    fn flag(&self, n: u8) -> Value {
        Value::Reg(lasm_ir::Reg(NZCV + n))
    }

    fn simd(&mut self, op: SimdOp, bits: u8, args: Vec<Value>, results: usize) -> Words {
        let dst: Vec<_> = (0..results).map(|_| self.temp()).collect();
        let words = dst.iter().map(|&r| Value::Reg(r)).collect();
        self.push(Op::Simd {
            op,
            bits,
            dst,
            args,
        });
        words
    }

    fn rotate(&mut self, x: Value, by: u32) -> Value {
        let up = self.bin(BinOp::Sll, x, Value::Imm(by));
        let down = self.bin(BinOp::Srl, x, Value::Imm(32 - by));
        self.bin(BinOp::Or, up, down)
    }

    fn write_whole(&mut self, ops: &[Operand], words: &[Value]) -> Result<()> {
        let mut d = self.arranged(ops, 0)?.0;
        d.form = Form::Lanes(4, 4);
        self.write_vector(d, words);
        Ok(())
    }

    // For words that may name registers the write itself changes.
    fn write_settled(&mut self, ops: &[Operand], words: Words) -> Result<()> {
        let words = self.settled(4, |_| words);
        self.write_whole(ops, &words)
    }

    fn acc(&mut self, d: Vreg, k: u8) -> Value {
        self.lane(&Source::Lanes(whole(d)), 4, k, false)[0]
    }

    fn dot(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let (d, shape) = self.arranged(ops, 0)?;
        let bytes = Shape {
            count: shape.count * 4,
            lane: 1,
        };
        if shape.lane != 4 {
            return Err(self.error_at(0, "expected `.2s` or `.4s` lanes"));
        }
        let a = self.operand(ops, 1, bytes)?;
        // `v2.4b[1]` is the same four bytes for every lane.
        let (b, one) = match ops.get(2) {
            Some(Operand::Vector(
                v @ Vreg {
                    form: Form::Element(4, _),
                    ..
                },
            )) => (Source::Lanes(self.read_vector(*v)), true),
            _ => (self.operand(ops, 2, bytes)?, false),
        };
        let r = self.build(shape, |s, k| {
            let mut sum = s.acc(d, k);
            for i in 0..4 {
                let x = s.lane(&a, 1, 4 * k + i, matches!(mnemonic, "sdot" | "sudot"))[0];
                let at = if one { i } else { 4 * k + i };
                let y = s.lane(&b, 1, at, matches!(mnemonic, "sdot" | "usdot"))[0];
                let p = s.bin(BinOp::Mul, x, y);
                sum = s.bin(BinOp::Add, sum, p);
            }
            vec![sum]
        });
        self.write_vector(d, &r);
        Ok(())
    }

    /// `smmla`: two rows of eight bytes times two columns, added to a 2 by 2 matrix.
    fn matrix(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let (d, shape) = self.arranged(ops, 0)?;
        let bytes = Shape { count: 16, lane: 1 };
        let a = self.operand(ops, 1, bytes)?;
        let b = self.operand(ops, 2, bytes)?;
        let r = self.build(shape, |s, k| {
            let mut sum = s.acc(d, k);
            for i in 0..8 {
                let mark = s.mark();
                let x = s.lane(&a, 1, k / 2 * 8 + i, mnemonic == "smmla")[0];
                let y = s.lane(&b, 1, k % 2 * 8 + i, mnemonic != "ummla")[0];
                let p = s.bin(BinOp::Mul, x, y);
                let next = s.bin(BinOp::Add, sum, p);
                s.release(mark);
                let held = s.temp();
                s.mov(held, next);
                sum = Value::Reg(held);
            }
            vec![sum]
        });
        self.write_vector(d, &r);
        Ok(())
    }

    /// `bfdot`: two bf16 products added to each lane; `bfmmla` multiplies 2 by 2 matrices of
    /// pairs. Neither looks at the control register or raises anything.
    fn brain_dot(&mut self, matrix: bool, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[3])?;
        let (d, shape) = self.arranged(ops, 0)?;
        if shape.lane != 4 || matrix && shape.count != 4 {
            return Err(self.error_at(0, "expected `.2s` or `.4s` lanes"));
        }
        let halves = Shape {
            count: shape.count * 2,
            lane: 2,
        };
        self.operand(ops, 1, halves)?;
        let a = self.pairs(ops, 1)?;
        let (b, one) = match ops.get(2) {
            Some(Operand::Vector(
                v @ Vreg {
                    form: Form::Element(4, _),
                    ..
                },
            )) if !matrix => (Source::Lanes(self.read_vector(*v)), true),
            _ => {
                self.operand(ops, 2, halves)?;
                (self.pairs(ops, 2)?, false)
            }
        };
        let r = self.build(shape, |s, k| {
            let mut sum = s.acc(d, k);
            let steps: &[(u8, u8)] = if matrix {
                let (row, column) = (k / 2 * 2, k % 2 * 2);
                &[(row, column), (row + 1, column + 1)]
            } else {
                &[(k, if one { 0 } else { k })]
            };
            for &(i, j) in steps {
                let (x, y) = (s.lane(&a, 4, i, false)[0], s.lane(&b, 4, j, false)[0]);
                let r = s.temp();
                s.push(Op::Float {
                    op: FloatOp::BrainDot,
                    bits: 32,
                    dst: vec![r],
                    args: vec![sum, x, y],
                });
                sum = Value::Reg(r);
            }
            vec![sum]
        });
        self.write_vector(d, &r);
        Ok(())
    }

    /// The register's words, each a pair of halves.
    fn pairs(&mut self, ops: &[Operand], i: usize) -> Result<Source> {
        Ok(Source::Lanes(whole(self.arranged(ops, i)?.0)))
    }

    /// `fcmla` and `fcadd` on pairs of lanes, real part first, turned by a multiple of 90 degrees.
    fn complex(&mut self, multiply: bool, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[4])?;
        let (d, shape) = self.arranged(ops, 0)?;
        let bits = shape.bits() as u8;
        let turn = self.int(ops, 3, 0, 270)?;
        if turn % 90 != 0 || !multiply && turn % 180 == 0 {
            return Err(self.error_at(3, "expected a rotation such as `#90`"));
        }
        let a = self.operand(ops, 1, shape)?;
        // An index picks a pair.
        let (b, one) = match ops.get(2) {
            Some(Operand::Vector(Vreg {
                n,
                form: Form::Element(lane, index),
            })) if *lane == shape.lane => {
                let all = Vreg {
                    n: *n,
                    form: Form::Lanes(shape.count, *lane),
                };
                if 2 * index * lane >= 16 {
                    return Err(self.error_at(2, "the lane is past the register"));
                }
                (Source::Lanes(whole(all)), Some(2 * index))
            }
            _ => (self.operand(ops, 2, shape)?, None),
        };
        let acc = Source::Lanes(whole(d));
        let r = self.build(shape, |s, k| {
            let (pair, imaginary) = (k - k % 2, k % 2);
            let from = one.unwrap_or(pair);
            if !multiply {
                let x = s.lane(&a, shape.lane, k, false);
                let mut y = s.lane(&b, shape.lane, from + 1 - imaginary, false);
                if (turn == 90) == (imaginary == 0) {
                    y = s.negate(&y, bits);
                }
                return s.fop(FloatOp::Add, bits, [x, y].concat(), None);
            }
            let odd = u8::from(turn % 180 != 0);
            let x = s.lane(&a, shape.lane, pair + odd, false);
            let mut y = s.lane(&b, shape.lane, from + (imaginary ^ odd), false);
            if match turn {
                0 => false,
                90 => imaginary == 0,
                180 => true,
                _ => imaginary == 1,
            } {
                y = s.negate(&y, bits);
            }
            let z = s.lane(&acc, shape.lane, k, false);
            let args = [x, y, z, vec![ZERO]].concat();
            s.fop(FloatOp::Fma, bits, args, None)
        });
        self.write_vector(d, &r);
        Ok(())
    }

    /// `frint32z` and its family: what doesn't fit the integer gives its lowest value.
    fn round_within(&mut self, mnemonic: &str, ops: &[Operand]) -> Result<()> {
        self.count(ops, &[2])?;
        let (d, shape) = self.arranged(ops, 0)?;
        let bits = shape.bits() as u8;
        let a = self.operand(ops, 1, shape)?;
        let limit = 2f64.powi(if mnemonic.contains("32") { 31 } else { 63 });
        let control = if mnemonic.ends_with('z') {
            ZERO_WARD
        } else {
            CURRENT
        };
        let r = self.build(shape, |s, k| {
            let x = s.lane(&a, shape.lane, k, false);
            let (r, raised) = s.fop_raised(FloatOp::Integral, bits, x, Some(control));
            let low = float_words(-limit, bits);
            let above = [r.clone(), float_words(limit, bits)].concat();
            let above = s.quietly(|s| s.fop(FloatOp::Compare, bits, above, None))[0];
            let below = [r.clone(), low.clone()].concat();
            let below = s.quietly(|s| s.fop(FloatOp::Compare, bits, below, None))[0];
            // Less than the limit, and not less than its negative or unordered.
            let past = s.bin(BinOp::Xor, above, Value::Imm(1));
            let under = s.bin(BinOp::And, below, Value::Imm(1));
            let test = (IrCond::Ne, s.bin(BinOp::Or, past, under), ZERO);
            if let Some(raised) = raised {
                let raised = s.select(test, Value::Imm(INVALID), raised);
                s.raise(raised);
            }
            s.choose(test, &low, &r)
        });
        self.write_vector(d, &r);
        Ok(())
    }

    /// JavaScript's conversion to 32 bits, modulo 2^32, and whether it was exact.
    pub(crate) fn convert_js(&mut self, x: &[Value]) -> (Value, Value) {
        // The ordinary conversion raises the same exceptions.
        if self.tracks {
            self.float_to_int(x, 64, None, true, false);
        }
        let (lo, hi) = (x[0], x[1]);
        let exponent = self.bin(BinOp::Srl, hi, Value::Imm(20));
        let exponent = self.bin(BinOp::And, exponent, Value::Imm(0x7FF));
        let top = self.bin(BinOp::And, hi, Value::Imm(0xF_FFFF));
        let top = self.bin(BinOp::Or, top, Value::Imm(0x10_0000));
        let left = self.bin(BinOp::Sub, exponent, Value::Imm(1075));
        let right = self.bin(BinOp::Sub, ZERO, left);
        let up = self.bin(BinOp::Sll, lo, left);
        let up = self.select((IrCond::Ltu, left, Value::Imm(32)), up, ZERO);
        let down = self.shift_var(Shift::Lsr, &[lo, top], right)[0];
        let down = self.select((IrCond::Ltu, right, Value::Imm(53)), down, up);
        let negated = self.bin(BinOp::Sub, ZERO, down);
        let r = self.select((IrCond::Lt, hi, ZERO), negated, down);
        let back = vec![r, ZERO, Value::Imm(32)];
        let back = self.quietly(|s| s.fop(FloatOp::FromInt, 64, back, None));
        let (cond, a, b) = self.equal(&back, x);
        (r, self.set(cond, a, b))
    }
}

/// The plain instruction one with a signature or a weaker ordering does the work of here.
pub(crate) fn plain(mnemonic: &str) -> &str {
    match mnemonic {
        "retaa" | "retab" => "ret",
        "blraa" | "blraaz" | "blrab" | "blrabz" => "blr",
        "braa" | "braaz" | "brab" | "brabz" => "br",
        "ldraa" | "ldrab" => "ldr",
        "ldaprb" => "ldarb",
        "ldaprh" => "ldarh",
        "ldapur" => "ldur",
        "ldapurb" => "ldurb",
        "ldapurh" => "ldurh",
        "ldapursb" => "ldursb",
        "ldapursh" => "ldursh",
        "ldapursw" => "ldursw",
        "stlur" => "stur",
        "stlurb" => "sturb",
        "stlurh" => "sturh",
        _ => mnemonic,
    }
}

/// Whether this signs or checks a pointer, which here leaves it as it is.
fn signs(mnemonic: &str) -> bool {
    let key = |rest: &str| {
        matches!(
            rest,
            "ia" | "ib" | "da" | "db" | "iza" | "izb" | "dza" | "dzb"
        )
    };
    matches!(mnemonic, "xpaci" | "xpacd")
        || mnemonic.strip_prefix("pac").is_some_and(key)
        || mnemonic.strip_prefix("aut").is_some_and(key)
}

mod extra;
mod table;

use lasm_ir::{BinOp, Diagnostic, FloatOp, Op, SimdOp, Value};

use crate::lower::{Instr, Lowerer, is_vector};
use crate::parser::{Operand, RegRef};
use crate::sse::width;

use Shape::*;
pub use extra::{HASHES, VEX_EXTRAS};
pub use table::{Entry, Shape, entry};

impl Lowerer<'_> {
    pub fn simd_call(
        &mut self,
        op: SimdOp,
        bits: u8,
        results: usize,
        args: Vec<Value>,
    ) -> Vec<Value> {
        let dst: Vec<_> = (0..results).map(|_| self.temp()).collect();
        self.push(Op::Simd {
            op,
            bits,
            dst: dst.clone(),
            args,
        });
        dst.into_iter().map(Value::Reg).collect()
    }

    fn per_lane(&mut self, e: Entry, sources: &[&[Value]], extra: &[Value]) -> Vec<Value> {
        let lanes = sources[0].len() / 4;
        let mut out = Vec::new();
        for h in 0..lanes {
            let mut args: Vec<Value> = sources
                .iter()
                .flat_map(|s| s[4 * h..4 * h + 4].to_vec())
                .collect();
            args.extend_from_slice(extra);
            out.extend(self.simd_call(e.op, e.bits, 4, args));
        }
        out
    }

    pub fn simd(&mut self, instr: &Instr, e: Entry, vex: bool) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let mnemonic = instr.mnemonic;
        let size = width(ops);
        let mode = self.mode();
        match e.shape {
            Binary | BinaryImm | Horizontal(_) | AddSub | Dot | BlendV => {
                let imm = matches!(e.shape, BinaryImm | Dot);
                let n = match (e.shape, vex) {
                    (BlendV, true) => 4,
                    (BlendV, false) => {
                        self.expect_operands(ops, &[2, 3])?;
                        ops.len()
                    }
                    _ => 2 + vex as usize + imm as usize,
                };
                self.expect_operands(ops, &[n])?;
                let dst = self.vector_dst(&ops[0], mnemonic)?;
                let (a, b) = if vex {
                    (&ops[1], &ops[2])
                } else {
                    (&ops[0], &ops[1])
                };
                let a = self.read(a, size)?;
                let b = self.read(b, size)?;
                let words = match e.shape {
                    Binary => self.per_lane(e, &[&a, &b], &[]),
                    BinaryImm => {
                        let imm = self.imm(Some(&ops[n - 1]), n - 1)? as u32;
                        let per = match e.op {
                            SimdOp::Blend if e.bits != 16 => 128 / e.bits as u32,
                            SimdOp::MpSad => 3,
                            _ => 0,
                        };
                        let mut out = Vec::new();
                        for h in 0..a.len() / 4 {
                            let args = [&a[4 * h..4 * h + 4], &b[4 * h..4 * h + 4]].concat();
                            let lane = imm >> (per * h as u32);
                            out.extend(self.per_lane(
                                e,
                                &[&args[..4], &args[4..]],
                                &[Value::Imm(lane)],
                            ));
                        }
                        out
                    }
                    BlendV => {
                        let mask = if vex {
                            self.read(&ops[3], size)?
                        } else {
                            let xmm0 = Operand::Reg(RegRef {
                                slot: 32,
                                size: 16,
                                high8: false,
                            });
                            if ops.len() == 3 && ops[2] != xmm0 {
                                return Err(self
                                    .error_at(2, format!("`{mnemonic}` takes its mask in xmm0")));
                            }
                            self.read(&xmm0, 16)?
                        };
                        self.per_lane(e, &[&a, &b, &mask], &[])
                    }
                    Horizontal(op) => self.horizontal(op, e.bits, &a, &b, &mode),
                    AddSub => self.add_sub(e.bits, &a, &b, &mode),
                    _ => {
                        let imm = self.imm(Some(&ops[n - 1]), n - 1)? as u32;
                        self.dot(e.bits, &a, &b, imm, &mode)
                    }
                };
                self.finish(dst, &words, vex);
            }
            Unary | UnaryImm | Extend(_) | Broadcast => {
                let n = 2 + (e.shape == UnaryImm) as usize;
                self.expect_operands(ops, &[n])?;
                let dst = self.vector_dst(&ops[0], mnemonic)?;
                let size = dst.size;
                let words = match e.shape {
                    Unary => {
                        let src = self.read(&ops[1], size)?;
                        self.per_lane(e, &[&src], &[])
                    }
                    UnaryImm => {
                        let src = self.read(&ops[1], size)?;
                        let imm = self.imm(Some(&ops[2]), 2)? as u32;
                        self.per_lane(e, &[&src], &[Value::Imm(imm)])
                    }
                    Extend(to) => {
                        let bytes = (size as u32 * e.bits as u32 / to as u32) as u8;
                        let mut src = if is_vector(&ops[1]) {
                            self.read(&ops[1], bytes.max(16))?
                        } else {
                            self.read(&ops[1], bytes)?
                        };
                        src.resize(src.len().next_multiple_of(4), Value::Imm(0));
                        let mut out = Vec::new();
                        for h in 0..size as u32 / 16 {
                            let whole = 128 / e.bits as u32;
                            let first = h * 128 / to as u32;
                            let from = 4 * (first / whole) as usize;
                            let first = first % whole;
                            out.extend(
                                self.simd_call(
                                    e.op,
                                    e.bits,
                                    4,
                                    [
                                        &src[from..from + 4],
                                        &[Value::Imm(to as u32), Value::Imm(first)],
                                    ]
                                    .concat(),
                                ),
                            );
                        }
                        out
                    }
                    _ => {
                        let unit = (e.bits / 8).max(4);
                        let src = if is_vector(&ops[1]) {
                            self.read(&ops[1], 16)?
                        } else {
                            let mut s = self.read(&ops[1], e.bits / 8)?;
                            s.resize(2, Value::Imm(0));
                            s
                        };
                        let word = match e.bits {
                            8 => {
                                let x = self.bin(BinOp::And, src[0], Value::Imm(0xFF));
                                self.bin(BinOp::Mul, x, Value::Imm(0x0101_0101))
                            }
                            16 => {
                                let x = self.bin(BinOp::And, src[0], Value::Imm(0xFFFF));
                                self.bin(BinOp::Mul, x, Value::Imm(0x0001_0001))
                            }
                            _ => src[0],
                        };
                        let pattern = if unit == 8 {
                            vec![word, src[1]]
                        } else {
                            vec![word]
                        };
                        (0..size as usize / 4)
                            .map(|i| pattern[i % pattern.len()])
                            .collect()
                    }
                };
                self.finish(dst, &words, vex);
            }
            Shift | ShiftBytes => {
                let n = 2 + vex as usize;
                self.expect_operands(ops, &[n])?;
                let dst = self.vector_dst(&ops[0], mnemonic)?;
                let src = self.read(&ops[n - 2], size)?;
                let count = match &ops[n - 1] {
                    Operand::Imm(_) => vec![
                        Value::Imm(self.imm(Some(&ops[n - 1]), n - 1)? as u32),
                        Value::Imm(0),
                    ],
                    _ if e.shape == ShiftBytes => {
                        return Err(self.error_at(n - 1, "expected an immediate"));
                    }
                    other => self.read(other, 8)?,
                };
                let extra = if e.shape == ShiftBytes {
                    &count[..1]
                } else {
                    &count[..]
                };
                let words = self.per_lane(e, &[&src], extra);
                self.finish(dst, &words, vex);
            }
            MoveMask => {
                self.expect_operands(ops, &[2])?;
                let src = self.read(&ops[1], size)?;
                let mut mask = Value::Imm(0);
                let per = 128 / e.bits as u32;
                for (h, lane) in src.chunks(4).enumerate() {
                    let m = self.simd_call(e.op, e.bits, 1, lane.to_vec())[0];
                    mask = if h == 0 {
                        m
                    } else {
                        let shifted = self.bin(BinOp::Sll, m, Value::Imm(per * h as u32));
                        self.bin(BinOp::Or, mask, shifted)
                    };
                }
                let width = match &ops[0] {
                    Operand::Reg(r) if matches!(r.size, 4 | 8) => r.size,
                    _ => {
                        return Err(self
                            .error_at(0, format!("`{mnemonic}` needs a 32- or 64-bit register")));
                    }
                };
                let mut words = vec![mask];
                words.resize(width as usize / 4, Value::Imm(0));
                self.write(&ops[0], width, &words)?;
            }
            Insert | InsertFloat => {
                let n = 3 + vex as usize;
                self.expect_operands(ops, &[n])?;
                let dst = self.vector_dst(&ops[0], mnemonic)?;
                let a = self.read(if vex { &ops[1] } else { &ops[0] }, 16)?;
                let src = &ops[n - 2];
                let imm = self.imm(Some(&ops[n - 1]), n - 1)? as u32;
                let words = if e.shape == InsertFloat {
                    let value = if is_vector(src) {
                        self.read(src, 16)?[(imm >> 6 & 3) as usize]
                    } else {
                        self.read(src, 4)?[0]
                    };
                    let mut w = a.clone();
                    w[(imm >> 4 & 3) as usize] = value;
                    for (i, word) in w.iter_mut().enumerate() {
                        if imm >> i & 1 != 0 {
                            *word = Value::Imm(0);
                        }
                    }
                    w
                } else {
                    let width = match src {
                        Operand::Reg(r) => r.size,
                        _ => e.bits / 8,
                    };
                    let mut value = self.read(src, width)?;
                    value.resize(2, Value::Imm(0));
                    self.simd_call(e.op, e.bits, 4, [a, value, vec![Value::Imm(imm)]].concat())
                };
                self.finish(dst, &words, vex);
            }
            Extract => {
                self.expect_operands(ops, &[3])?;
                let src = self.read(&ops[1], 16)?;
                let imm = self.imm(Some(&ops[2]), 2)? as u32;
                let value = self.simd_call(e.op, e.bits, 2, [src, vec![Value::Imm(imm)]].concat());
                let width = match &ops[0] {
                    Operand::Reg(r) => r.size,
                    _ => e.bits / 8,
                };
                let words = &value[..(width as usize).div_ceil(4)];
                self.write(&ops[0], width, words)?;
            }
            Test => {
                self.expect_operands(ops, &[2])?;
                let a = self.read(&ops[0], size)?;
                let b = self.read(&ops[1], size)?;
                let code = self.simd_call(e.op, e.bits, 1, [a, b].concat());
                self.record(&code, &code, &code);
            }
            Strings { explicit, mask } => {
                self.expect_operands(ops, &[3])?;
                let gpr = |slot: u16| {
                    Operand::Reg(RegRef {
                        slot,
                        size: 4,
                        high8: false,
                    })
                };
                let a = self.read(&ops[0], 16)?;
                let b = self.read(&ops[1], 16)?;
                let imm = self.imm(Some(&ops[2]), 2)? as u32 & 0xFF;
                let lengths = if explicit {
                    vec![self.read(&gpr(0), 4)?[0], self.read(&gpr(4), 4)?[0]]
                } else {
                    vec![Value::Imm(0), Value::Imm(0)]
                };
                let control = Value::Imm(imm | if explicit { 0 } else { 0x100 });
                let bits = if imm & 1 == 0 { 8 } else { 16 };
                let out = self.simd_call(e.op, bits, 6, [a, b, lengths, vec![control]].concat());
                if mask {
                    let xmm0 = Operand::Reg(RegRef {
                        slot: 32,
                        size: 16,
                        high8: false,
                    });
                    let dst = self.vector_dst(&xmm0, mnemonic)?;
                    self.finish(dst, &out[..4], vex);
                } else {
                    self.write(&gpr(2), 4, &out[4..5])?;
                }
                self.record(&out[5..], &out[5..], &out[5..]);
            }
            Permute8 => {
                self.expect_operands(ops, &[3])?;
                let dst = self.vector_dst(&ops[0], mnemonic)?;
                let index = self.read(&ops[1], 32)?;
                let table = self.read(&ops[2], 32)?;
                let words = self.simd_call(e.op, e.bits, 8, [table, index].concat());
                self.finish(dst, &words, vex);
            }
        }
        Ok(())
    }

    fn horizontal(
        &mut self,
        op: FloatOp,
        bits: u8,
        a: &[Value],
        b: &[Value],
        mode: &[Value],
    ) -> Vec<Value> {
        let w = bits as usize / 32;
        let mut out = Vec::new();
        for h in 0..a.len() / 4 {
            for src in [&a[4 * h..4 * h + 4], &b[4 * h..4 * h + 4]] {
                for pair in src.chunks(2 * w) {
                    let args = [pair, mode].concat();
                    out.extend(self.float(op, bits, w, args));
                }
            }
        }
        out
    }

    fn add_sub(&mut self, bits: u8, a: &[Value], b: &[Value], mode: &[Value]) -> Vec<Value> {
        let w = bits as usize / 32;
        let mut out = Vec::new();
        for i in 0..a.len() / w {
            let op = if i % 2 == 0 {
                FloatOp::Sub
            } else {
                FloatOp::Add
            };
            let args = [&a[w * i..w * (i + 1)], &b[w * i..w * (i + 1)], mode].concat();
            out.extend(self.float(op, bits, w, args));
        }
        out
    }

    fn dot(&mut self, bits: u8, a: &[Value], b: &[Value], imm: u32, mode: &[Value]) -> Vec<Value> {
        let w = bits as usize / 32;
        let n = 4 / w;
        let zero = vec![Value::Imm(0); w];
        let mut out = Vec::new();
        for h in 0..a.len() / 4 {
            let (a, b) = (&a[4 * h..4 * h + 4], &b[4 * h..4 * h + 4]);
            let products: Vec<Vec<Value>> = (0..n)
                .map(|i| {
                    if imm >> (4 + i) & 1 == 0 {
                        return zero.clone();
                    }
                    let args = [&a[w * i..w * (i + 1)], &b[w * i..w * (i + 1)], mode].concat();
                    self.float(FloatOp::Mul, bits, w, args)
                })
                .collect();
            // Hardware sums in a different order for each lane, which shows in which NaN wins.
            for j in 0..n {
                let total = if imm >> j & 1 == 0 {
                    zero.clone()
                } else if n == 2 {
                    let args = [&products[j][..], &products[1 - j], mode].concat();
                    self.float(FloatOp::Add, bits, w, args)
                } else {
                    let (first, second) = (1 - j % 2, j % 2);
                    let mut pair = |m: usize| {
                        let args = [
                            &products[2 * m + first][..],
                            &products[2 * m + second],
                            mode,
                        ];
                        self.float(FloatOp::Add, bits, w, args.concat())
                    };
                    let own = pair(j / 2);
                    let other = pair(1 - j / 2);
                    self.float(FloatOp::Add, bits, w, [own, other, mode.to_vec()].concat())
                };
                out.extend(total);
            }
        }
        out
    }
}

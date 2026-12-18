use lasm_ir::{BinOp, Diagnostic, FloatOp, SimdOp, Value};

use crate::lower::{CONTROL, Instr, Lowerer, is_vector, reg};
use crate::parser::{Operand, RegRef};
use crate::sse::width;

pub(crate) const HASHES: [&str; 7] = [
    "sha1rnds4",
    "sha1nexte",
    "sha1msg1",
    "sha1msg2",
    "sha256rnds2",
    "sha256msg1",
    "sha256msg2",
];

pub(crate) const VEX_EXTRAS: [&str; 6] = [
    "cvtph2ps", "cvtps2ph", "pdpbusd", "pdpbusds", "pdpwssd", "pdpwssds",
];

const ZERO: Value = Value::Imm(0);

fn reversed(words: &[Value]) -> Vec<Value> {
    words.iter().rev().copied().collect()
}

impl Lowerer<'_> {
    // The SHA instructions keep the newest word on top, the reverse of ARM's, whose ops these use.
    pub(crate) fn hash(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let name = instr.mnemonic;
        let counts: &[usize] = match name {
            "sha1rnds4" => &[3],
            "sha256rnds2" => &[2, 3],
            _ => &[2],
        };
        self.expect_operands(ops, counts)?;
        let dst = self.vector_dst(&ops[0], name)?;
        let a = self.read(&ops[0], 16)?;
        let b = self.read(&ops[1], 16)?;
        let words = match name {
            "sha1rnds4" => {
                let (op, constant) = match self.imm(ops.get(2), 2)? & 3 {
                    0 => (SimdOp::Sha1C, 0x5A82_7999),
                    1 => (SimdOp::Sha1P, 0x6ED9_EBA1),
                    2 => (SimdOp::Sha1M, 0x8F1B_BCDC),
                    _ => (SimdOp::Sha1P, 0xCA62_C1D6),
                };
                let mut args = reversed(&a);
                args.push(ZERO);
                for word in reversed(&b) {
                    args.push(self.bin(BinOp::Add, word, Value::Imm(constant)));
                }
                reversed(&self.simd_call(op, 32, 4, args))
            }
            "sha1nexte" => {
                let e = self.rotate_left(a[3], 30);
                vec![b[0], b[1], b[2], self.bin(BinOp::Add, b[3], e)]
            }
            "sha1msg1" => [(b[2], a[0]), (b[3], a[1]), (a[0], a[2]), (a[1], a[3])]
                .map(|(x, y)| self.bin(BinOp::Xor, x, y))
                .to_vec(),
            "sha1msg2" => {
                let mut next = |x, y| {
                    let word = self.bin(BinOp::Xor, x, y);
                    self.rotate_left(word, 1)
                };
                let w16 = next(a[3], b[2]);
                let w17 = next(a[2], b[1]);
                let w18 = next(a[1], b[0]);
                vec![next(a[0], w16), w18, w17, w16]
            }
            "sha256rnds2" => {
                let xmm0 = Operand::Reg(RegRef {
                    slot: 32,
                    size: 16,
                    high8: false,
                });
                if ops.get(2).is_some_and(|key| *key != xmm0) {
                    return Err(self.error_at(2, "`sha256rnds2` takes its words in xmm0"));
                }
                let keys = self.read(&xmm0, 8)?;
                // After four rounds, c d g h are the a b e f of two rounds.
                let state = [b[3], b[2], a[3], a[2], b[1], b[0], a[1], a[0]];
                let args = [&state[..], &keys, &[ZERO, ZERO]].concat();
                let top = self.simd_call(SimdOp::Sha256H, 32, 4, args.clone());
                let low = self.simd_call(SimdOp::Sha256H2, 32, 4, args);
                vec![low[3], low[2], top[3], top[2]]
            }
            "sha256msg1" => self.simd_call(SimdOp::Sha256Su0, 32, 4, [a, b].concat()),
            _ => {
                let m = [ZERO, ZERO, b[2], b[3]];
                let args = [&a[..], &[ZERO; 4], &m].concat();
                self.simd_call(SimdOp::Sha256Su1, 32, 4, args)
            }
        };
        self.finish(dst, &words, false);
        Ok(())
    }

    fn rotate_left(&mut self, word: Value, by: u32) -> Value {
        let up = self.bin(BinOp::Sll, word, Value::Imm(by));
        let down = self.bin(BinOp::Srl, word, Value::Imm(32 - by));
        self.bin(BinOp::Or, up, down)
    }

    pub(crate) fn vex_extra(&mut self, instr: &Instr, name: &str) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        match name {
            "cvtph2ps" => self.widen_halves(instr),
            "cvtps2ph" => self.narrow_halves(instr),
            _ => {
                self.expect_operands(ops, &[3])?;
                let dst = self.vector_dst(&ops[0], instr.mnemonic)?;
                let size = width(ops);
                let sum = self.read(&ops[0], size)?;
                let a = self.read(&ops[1], size)?;
                let b = self.read(&ops[2], size)?;
                let saturate = name.ends_with("ds");
                let mut words = Vec::new();
                for lane in (0..sum.len()).step_by(4) {
                    let at = lane..lane + 4;
                    words.extend(self.dot_product(
                        name.starts_with("pdpb"),
                        saturate,
                        &sum[at.clone()],
                        &a[at.clone()],
                        &b[at],
                    ));
                }
                self.finish(dst, &words, true);
                Ok(())
            }
        }
    }

    fn dot_product(
        &mut self,
        of_bytes: bool,
        saturate: bool,
        sum: &[Value],
        a: &[Value],
        b: &[Value],
    ) -> Vec<Value> {
        let four = |this: &mut Self, op, bits, x: &[Value], y: &[Value]| {
            this.simd_call(op, bits, 4, [x, y].concat())
        };
        let accumulate = if saturate { SimdOp::AddS } else { SimdOp::Add };
        if of_bytes {
            let halves = [0, 8].map(|first| {
                let part = [Value::Imm(16), Value::Imm(first)];
                let x = four(self, SimdOp::ExtendU, 8, a, &part);
                let y = four(self, SimdOp::ExtendS, 8, b, &part);
                four(self, SimdOp::MaddWd, 16, &x, &y)
            });
            let dots = four(self, SimdOp::HAdd, 32, &halves[0], &halves[1]);
            return four(self, accumulate, 32, sum, &dots);
        }
        let dots = four(self, SimdOp::MaddWd, 16, a, b);
        if !saturate {
            return four(self, accumulate, 32, sum, &dots);
        }
        // Two products of -32768 make 2^31, which wraps, so 1 of it is added on its own.
        let lowest = [Value::Imm(0x8000_0000); 4];
        let wrapped = four(self, SimdOp::Eq, 32, &dots, &lowest);
        let dots = four(self, SimdOp::Add, 32, &dots, &wrapped);
        let sum = four(self, SimdOp::AddS, 32, sum, &dots);
        four(self, SimdOp::SubS, 32, &sum, &wrapped)
    }

    fn halves(&mut self, words: &[Value]) -> Vec<Value> {
        (words.iter())
            .flat_map(|&w| {
                [
                    self.bin(BinOp::And, w, Value::Imm(0xFFFF)),
                    self.bin(BinOp::Srl, w, Value::Imm(16)),
                ]
            })
            .collect()
    }

    fn widen_halves(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        self.expect_operands(ops, &[2])?;
        let dst = self.vector_dst(&ops[0], instr.mnemonic)?;
        let source = self.read(&ops[1], dst.size / 2)?;
        let words: Vec<Value> = (self.halves(&source).into_iter())
            .map(|half| self.float(FloatOp::Widen, 16, 1, vec![half])[0])
            .collect();
        self.finish(dst, &words, true);
        Ok(())
    }

    // Bit 2 of the immediate picks MXCSR's rounding; flush to zero never applies here.
    fn narrow_halves(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        self.expect_operands(ops, &[3])?;
        let imm = self.imm(ops.get(2), 2)? as u32;
        if !is_vector(&ops[1]) {
            return Err(self.error_at(1, "`vcvtps2ph` reads a vector register"));
        }
        let size = width(&ops[1..2]);
        let source = self.read(&ops[1], size)?;
        let (keep, set): (u32, u32) = if imm & 4 != 0 { (!4, 0) } else { (!7, imm & 3) };
        let mode = if self.program.mxcsr {
            let traps = if self.evex.decor.sae { 0x3F00 } else { 0 };
            let kept = self.bin(BinOp::And, reg(CONTROL), Value::Imm(keep & !traps));
            vec![self.bin(BinOp::Or, kept, Value::Imm(set))]
        } else if set != 0 {
            vec![Value::Imm(set)]
        } else {
            Vec::new()
        };
        let halves: Vec<Value> = (source.into_iter())
            .map(|word| {
                let args = [&[word][..], &mode].concat();
                self.float(FloatOp::Halve, 32, 1, args)[0]
            })
            .collect();
        let mut words: Vec<Value> = (halves.chunks(2))
            .map(|pair| {
                let high = self.bin(BinOp::Sll, pair[1], Value::Imm(16));
                self.bin(BinOp::Or, pair[0], high)
            })
            .collect();
        match &ops[0] {
            Operand::Reg(r) if r.size == (size / 2).max(16) => {
                self.evex.lanes = Some(size as usize / 4);
                words.resize(words.len().max(4), ZERO);
                self.finish(self.redirected(*r), &words, true);
                Ok(())
            }
            Operand::Mem(_) => self.write(&ops[0], size / 2, &words),
            _ => Err(self.error_at(
                0,
                "`vcvtps2ph` writes a vector register half as wide, or memory",
            )),
        }
    }
}

use lasm_ir::{BinOp, Diagnostic, FloatOp, Op, SimdOp, Value};

use super::MM;
use crate::lower::{Instr, Lowerer, RDI, is_vector};
use crate::parser::Operand;
use crate::simd::{Shape, entry};

const CONVERSIONS: [&str; 6] = [
    "cvtpi2ps",
    "cvtpi2pd",
    "cvtps2pi",
    "cvttps2pi",
    "cvtpd2pi",
    "cvttpd2pi",
];

const NAMED: [&str; 5] = ["movntq", "maskmovq", "movq2dq", "movdq2q", "pshufw"];

// What SSE3 and later added for 128 bits only.
const WIDE_ONLY: [&str; 18] = [
    "pmulld",
    "pmuldq",
    "pcmpeqq",
    "pcmpgtq",
    "pminsb",
    "pminsd",
    "pminuw",
    "pminud",
    "pmaxsb",
    "pmaxsd",
    "pmaxuw",
    "pmaxud",
    "packusdw",
    "punpcklqdq",
    "punpckhqdq",
    "pclmulqdq",
    "gf2p8mulb",
    "pblendw",
];

pub(super) fn handles(name: &str) -> bool {
    CONVERSIONS.contains(&name) || NAMED.contains(&name)
}

fn mm(operand: &Operand) -> Option<u32> {
    match operand {
        Operand::Reg(r) if (MM..MM + 8).contains(&r.slot) => Some((r.slot - MM) as u32),
        _ => None,
    }
}

const ZERO: Value = Value::Imm(0);

impl Lowerer<'_> {
    fn mm_read(&mut self, operand: &Operand) -> Result<Vec<Value>, Diagnostic> {
        match (mm(operand), operand) {
            (Some(n), _) => Ok(self.extended("mmx", 2, &[Value::Imm(n)])),
            (None, Operand::Mem(_)) => self.read(operand, 8),
            _ => Err(self.error("expected an MMX register or memory")),
        }
    }

    fn mm_write(&mut self, n: u32, words: &[Value]) {
        self.extended("setmmx", 0, &[Value::Imm(n), words[0], words[1]]);
    }

    fn mm_dst(&self, instr: &Instr) -> Result<u32, Diagnostic> {
        (instr.operands.first().and_then(mm)).ok_or_else(|| {
            let message = format!(
                "`{}` needs an MMX register as its destination",
                instr.mnemonic
            );
            self.error_at(0, message)
        })
    }

    pub(super) fn mmx(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let name = instr.mnemonic;
        if ops.iter().any(|o| super::st(o).is_some()) {
            return Err(self.error(format!("`{name}` can't use an x87 register")));
        }
        if ops.iter().any(|o| mm(o).is_some()) {
            self.extended("usemmx", 0, &[]);
        }
        match name {
            "movq" | "movd" | "movntq" => {
                self.expect_operands(ops, &[2])?;
                if let Some(n) = mm(&ops[0]) {
                    let words = match &ops[1] {
                        op if mm(op).is_some() => self.mm_read(op)?,
                        Operand::Reg(r) if r.size == 8 => self.read(&ops[1], 8)?,
                        op if name == "movq" => self.read(op, 8)?,
                        op => vec![self.read(op, 4)?[0], ZERO],
                    };
                    self.mm_write(n, &words);
                    return Ok(());
                }
                let words = self.mm_read(&ops[1])?;
                let wide = name != "movd" || matches!(ops[0], Operand::Reg(r) if r.size == 8);
                self.write(&ops[0], if wide { 8 } else { 4 }, &words)?;
            }
            "movq2dq" => {
                self.expect_operands(ops, &[2])?;
                let dst = self.vector_dst(&ops[0], name)?;
                let mut words = self.mm_read(&ops[1])?;
                words.resize(4, ZERO);
                self.finish(dst, &words, false);
            }
            "movdq2q" => {
                self.expect_operands(ops, &[2])?;
                let n = self.mm_dst(instr)?;
                if !is_vector(&ops[1]) {
                    return Err(self.error_at(1, "`movdq2q` reads an xmm register"));
                }
                let words = self.read(&ops[1], 16)?;
                self.mm_write(n, &words);
            }
            "maskmovq" => {
                self.expect_operands(ops, &[2])?;
                let data = self.mm_read(&ops[0])?;
                let mask = self.mm_read(&ops[1])?;
                for i in 0..8 {
                    let (k, shift) = (i / 4, 8 * (i % 4) as u32);
                    let when = self.bin(BinOp::And, mask[k], Value::Imm(0x80 << shift));
                    let src = self.bin(BinOp::Srl, data[k], Value::Imm(shift));
                    self.push(Op::StoreIf {
                        when,
                        src,
                        base: lasm_ir::Reg(RDI),
                        offset: i as i32,
                        size: 1,
                    });
                }
            }
            "pand" | "pandn" | "por" | "pxor" => {
                self.expect_operands(ops, &[2])?;
                let n = self.mm_dst(instr)?;
                let a = self.mm_read(&ops[0])?;
                let b = self.mm_read(&ops[1])?;
                let words: Vec<Value> = (a.into_iter().zip(b))
                    .map(|(x, y)| match name {
                        "pand" => self.bin(BinOp::And, x, y),
                        "por" => self.bin(BinOp::Or, x, y),
                        "pxor" => self.bin(BinOp::Xor, x, y),
                        _ => {
                            let x = self.bin(BinOp::Xor, x, Value::Imm(u32::MAX));
                            self.bin(BinOp::And, x, y)
                        }
                    })
                    .collect();
                self.mm_write(n, &words);
            }
            "pshufw" => {
                self.expect_operands(ops, &[3])?;
                let n = self.mm_dst(instr)?;
                let mut args = self.mm_read(&ops[1])?;
                args.extend([
                    ZERO,
                    ZERO,
                    Value::Imm(self.imm(ops.get(2), 2)? as u32 & 0xFF),
                ]);
                let words = self.simd_call(SimdOp::ShuffleLow, 16, 4, args);
                self.mm_write(n, &words);
            }
            _ if CONVERSIONS.contains(&name) => self.mm_convert(instr)?,
            _ => self.mm_lanes(instr)?,
        }
        Ok(())
    }

    fn mm_convert(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let name = instr.mnemonic;
        self.expect_operands(ops, &[2])?;
        let mode = self.mode();
        if name.starts_with("cvtpi") {
            let dst = self.vector_dst(&ops[0], name)?;
            let bits = if name.ends_with('d') { 64 } else { 32 };
            let mut words = Vec::new();
            for word in self.mm_read(&ops[1])? {
                let mut args = vec![word, ZERO, Value::Imm(32)];
                if bits == 32 {
                    args.extend_from_slice(&mode);
                }
                words.extend(self.float(FloatOp::FromInt, bits, bits as usize / 32, args));
            }
            self.finish(dst, &words, false);
            return Ok(());
        }
        let n = self.mm_dst(instr)?;
        let bits: u8 = if name.contains("pd") { 64 } else { 32 };
        let source = self.read(&ops[1], bits / 4)?;
        let mut words = Vec::new();
        for lane in source.chunks(bits as usize / 32) {
            let mut args = [lane, &[Value::Imm(32)]].concat();
            let op = if name.starts_with("cvtt") {
                FloatOp::Truncate
            } else {
                args.extend_from_slice(&mode);
                FloatOp::Round
            };
            words.push(self.float(op, bits, 2, args)[0]);
        }
        self.mm_write(n, &words);
        Ok(())
    }

    fn mm_lanes(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        // The 128-bit operation runs on registers whose upper half is empty.
        let ops = instr.operands;
        let name = instr.mnemonic;
        let Some(e) = entry(name).filter(|e| !e.vex_only && !WIDE_ONLY.contains(&name)) else {
            return Err(self.error(format!("`{name}` can't use an MMX register")));
        };
        let wide = |words: &[Value]| [words, &[ZERO, ZERO]].concat();
        match e.shape {
            Shape::Binary => {
                self.expect_operands(ops, &[2])?;
                let n = self.mm_dst(instr)?;
                let a = self.mm_read(&ops[0])?;
                let mut b = self.mm_read(&ops[1])?;
                let both = [&a[..], &b].concat();
                let (op, args, from) = match e.op {
                    SimdOp::PackS
                    | SimdOp::PackU
                    | SimdOp::HAdd
                    | SimdOp::HSub
                    | SimdOp::HAddS
                    | SimdOp::HSubS => (e.op, [&both[..], &both].concat(), 0),
                    SimdOp::UnpackHi => (SimdOp::UnpackLo, [wide(&a), wide(&b)].concat(), 2),
                    _ => {
                        if e.op == SimdOp::ShuffleBytes {
                            b = (b.into_iter())
                                .map(|w| self.bin(BinOp::And, w, Value::Imm(0x8787_8787)))
                                .collect();
                        }
                        (e.op, [wide(&a), wide(&b)].concat(), 0)
                    }
                };
                let words = self.simd_call(op, e.bits, 4, args);
                self.mm_write(n, &words[from..]);
            }
            Shape::Unary => {
                self.expect_operands(ops, &[2])?;
                let n = self.mm_dst(instr)?;
                let a = self.mm_read(&ops[1])?;
                let words = self.simd_call(e.op, e.bits, 4, wide(&a));
                self.mm_write(n, &words);
            }
            Shape::BinaryImm if e.op == SimdOp::AlignRight => {
                self.expect_operands(ops, &[3])?;
                let n = self.mm_dst(instr)?;
                let a = self.mm_read(&ops[0])?;
                let b = self.mm_read(&ops[1])?;
                let by = Value::Imm((self.imm(ops.get(2), 2)? as u32 & 0xFF).min(16));
                let words = self.simd_call(SimdOp::ShrBytes, 8, 4, [b, a, vec![by]].concat());
                self.mm_write(n, &words);
            }
            Shape::Shift => {
                self.expect_operands(ops, &[2])?;
                let n = self.mm_dst(instr)?;
                let a = self.mm_read(&ops[0])?;
                let count = match &ops[1] {
                    Operand::Imm(_) => {
                        vec![Value::Imm(self.imm(ops.get(1), 1)? as u32 & 0xFF), ZERO]
                    }
                    count => self.mm_read(count)?,
                };
                let words = self.simd_call(e.op, e.bits, 4, [wide(&a), count].concat());
                self.mm_write(n, &words);
            }
            Shape::MoveMask if e.bits == 8 => {
                self.expect_operands(ops, &[2])?;
                let a = self.mm_read(&ops[1])?;
                let mask = self.simd_call(e.op, 8, 1, wide(&a))[0];
                self.write(&ops[0], 4, &[mask])?;
            }
            Shape::Insert if e.bits == 16 => {
                self.expect_operands(ops, &[3])?;
                let n = self.mm_dst(instr)?;
                let a = self.mm_read(&ops[0])?;
                let size = if matches!(ops[1], Operand::Mem(_)) {
                    2
                } else {
                    4
                };
                let value = self.read(&ops[1], size)?[0];
                let index = Value::Imm(self.imm(ops.get(2), 2)? as u32 & 3);
                let args = [wide(&a), vec![value, ZERO, index]].concat();
                let words = self.simd_call(e.op, 16, 4, args);
                self.mm_write(n, &words);
            }
            Shape::Extract if e.bits == 16 => {
                self.expect_operands(ops, &[3])?;
                let a = self.mm_read(&ops[1])?;
                let index = Value::Imm(self.imm(ops.get(2), 2)? as u32 & 3);
                let words = self.simd_call(e.op, 16, 2, [wide(&a), vec![index]].concat());
                self.write(&ops[0], 4, &words[..1])?;
            }
            _ => return Err(self.error(format!("`{name}` can't use an MMX register"))),
        }
        Ok(())
    }
}

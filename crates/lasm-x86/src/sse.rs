use lasm_ir::{BinOp, Diagnostic, FloatOp, Op, Reg, Value};

use crate::lower::{Instr, Lowerer, is_xmm};
use crate::parser::{Operand, RegRef};

/// Whether `mnemonic` is an SSE instruction that `Lowerer::sse` lowers.
pub fn handles(mnemonic: &str) -> bool {
    arithmetic(mnemonic).is_some()
        || matches!(
            mnemonic,
            "andpd"
                | "andps"
                | "pand"
                | "andnpd"
                | "andnps"
                | "pandn"
                | "orpd"
                | "orps"
                | "por"
                | "xorpd"
                | "xorps"
                | "pxor"
                | "movsd"
                | "movss"
                | "unpcklpd"
                | "unpckhpd"
                | "unpcklps"
                | "unpckhps"
                | "movlhps"
                | "movhlps"
                | "shufps"
                | "shufpd"
                | "pshufd"
                | "cvtsi2sd"
                | "cvtsi2ss"
                | "cvttsd2si"
                | "cvtsd2si"
                | "cvttss2si"
                | "cvtss2si"
                | "cvtsd2ss"
                | "cvtss2sd"
                | "ucomisd"
                | "comisd"
                | "ucomiss"
                | "comiss"
        )
}

/// Splits `addsd`, `mulps` and the like into the operation, float width and whether it is packed.
fn arithmetic(mnemonic: &str) -> Option<(FloatOp, u8, bool)> {
    let (name, kind) = mnemonic.split_at(mnemonic.len().checked_sub(2)?);
    let op = match name {
        "add" => FloatOp::Add,
        "sub" => FloatOp::Sub,
        "mul" => FloatOp::Mul,
        "div" => FloatOp::Div,
        "min" => FloatOp::Min,
        "max" => FloatOp::Max,
        "sqrt" => FloatOp::Sqrt,
        _ => return None,
    };
    let (bits, packed) = match kind {
        "sd" => (64, false),
        "ss" => (32, false),
        "pd" => (64, true),
        "ps" => (32, true),
        _ => return None,
    };
    Some((op, bits, packed))
}

impl Lowerer<'_> {
    fn xmm_dst(&self, instr: &Instr) -> Result<RegRef, Diagnostic> {
        match instr.operands.first() {
            Some(Operand::Reg(r)) if r.size == 16 => Ok(*r),
            _ => Err(self.error_at(
                0,
                format!(
                    "`{}` needs an xmm register as its destination",
                    instr.mnemonic
                ),
            )),
        }
    }

    /// Writes words into an xmm register starting at word `from`, leaving the other words alone.
    /// Words still to be read from the same register are copied first.
    fn put(&mut self, dst: RegRef, from: u8, words: &[Value]) {
        let range = dst.slot..dst.slot + 4;
        let words: Vec<Value> = words
            .iter()
            .map(|&w| match w {
                Value::Reg(r) if range.contains(&r.0) => {
                    let t = self.temp();
                    self.push(Op::Mov { dst: t, src: w });
                    Value::Reg(t)
                }
                _ => w,
            })
            .collect();
        for (i, &word) in words.iter().enumerate() {
            self.push(Op::Mov {
                dst: Reg(dst.slot + from + i as u8),
                src: word,
            });
        }
    }

    fn float(&mut self, op: FloatOp, bits: u8, results: usize, args: Vec<Value>) -> Vec<Value> {
        let dst: Vec<Reg> = (0..results).map(|_| self.temp()).collect();
        self.push(Op::Float {
            op,
            bits,
            dst: dst.clone(),
            args,
        });
        dst.into_iter().map(Value::Reg).collect()
    }

    pub fn sse(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let mnemonic = instr.mnemonic;
        if let Some((op, bits, packed)) = arithmetic(mnemonic) {
            self.expect_operands(ops, &[2])?;
            let dst = self.xmm_dst(instr)?;
            let width = bits / 32;
            let size = if packed { 16 } else { bits / 8 };
            let a = self.read(&ops[0], size)?;
            let b = self.read(&ops[1], size)?;
            for lane in 0..(size / 4 / width) as usize {
                let words = lane * width as usize..(lane + 1) * width as usize;
                let args = if op == FloatOp::Sqrt {
                    b[words].to_vec()
                } else {
                    [&a[words.clone()], &b[words]].concat()
                };
                self.push(Op::Float {
                    op,
                    bits,
                    dst: (0..width)
                        .map(|i| Reg(dst.slot + lane as u8 * width + i))
                        .collect(),
                    args,
                });
            }
            return Ok(());
        }
        match mnemonic {
            "movsd" | "movss" => {
                self.expect_operands(ops, &[2])?;
                if !ops.iter().any(is_xmm) {
                    return Err(self.error(format!("`{mnemonic}` needs an xmm register")));
                }
                let size = if mnemonic == "movsd" { 8 } else { 4 };
                let words = self.read(&ops[1], size)?;
                match (&ops[0], is_xmm(&ops[1])) {
                    (Operand::Reg(dst), true) if dst.size == 16 => self.put(*dst, 0, &words),
                    _ => self.write(&ops[0], size, &words)?,
                }
            }
            "ucomisd" | "comisd" | "ucomiss" | "comiss" => {
                self.expect_operands(ops, &[2])?;
                let bits = if mnemonic.ends_with('d') { 64 } else { 32 };
                let a = self.read(&ops[0], bits / 8)?;
                let b = self.read(&ops[1], bits / 8)?;
                let code = self.float(FloatOp::Compare, bits, 1, [a, b].concat());
                self.record(&code, &code, &code);
            }
            "cvtsi2sd" | "cvtsi2ss" => {
                self.expect_operands(ops, &[2])?;
                let dst = self.xmm_dst(instr)?;
                let size = self.size(&Instr {
                    operands: &ops[1..],
                    ..*instr
                })?;
                let mut args = self.read(&ops[1], size)?;
                args.resize(2, Value::Imm(0));
                args.push(Value::Imm(8 * size as u32));
                let bits = if mnemonic.ends_with('d') { 64 } else { 32 };
                let words = self.float(FloatOp::FromInt, bits, bits as usize / 32, args);
                self.put(dst, 0, &words);
            }
            "cvttsd2si" | "cvtsd2si" | "cvttss2si" | "cvtss2si" => {
                self.expect_operands(ops, &[2])?;
                let size = self.size(instr)?;
                let bits = if mnemonic.contains("sd") { 64 } else { 32 };
                let mut args = self.read(&ops[1], bits / 8)?;
                args.push(Value::Imm(8 * size as u32));
                let op = if mnemonic.starts_with("cvtt") {
                    FloatOp::Truncate
                } else {
                    FloatOp::Round
                };
                let words = self.float(op, bits, 2, args);
                self.write(&ops[0], size, &words)?;
            }
            "cvtsd2ss" | "cvtss2sd" => {
                self.expect_operands(ops, &[2])?;
                let dst = self.xmm_dst(instr)?;
                let (op, bits, results) = if mnemonic == "cvtsd2ss" {
                    (FloatOp::Narrow, 64, 1)
                } else {
                    (FloatOp::Widen, 32, 2)
                };
                let args = self.read(&ops[1], bits / 8)?;
                let words = self.float(op, bits, results, args);
                self.put(dst, 0, &words);
            }
            _ => {
                let three = matches!(mnemonic, "shufps" | "shufpd" | "pshufd");
                self.expect_operands(ops, &[if three { 3 } else { 2 }])?;
                let dst = self.xmm_dst(instr)?;
                let d = self.read(&ops[0], 16)?;
                let s = self.read(&ops[1], 16)?;
                let imm = match ops.get(2) {
                    Some(Operand::Imm(expr)) => self.value(expr)? as usize,
                    Some(_) => return Err(self.error_at(2, "expected an immediate")),
                    None => 0,
                };
                let pick = |n: usize| (imm >> (2 * n)) & 3;
                let words = match mnemonic {
                    "unpcklpd" | "movlhps" => vec![d[0], d[1], s[0], s[1]],
                    "unpckhpd" => vec![d[2], d[3], s[2], s[3]],
                    "unpcklps" => vec![d[0], s[0], d[1], s[1]],
                    "unpckhps" => vec![d[2], s[2], d[3], s[3]],
                    "movhlps" => vec![s[2], s[3], d[2], d[3]],
                    "shufps" => vec![d[pick(0)], d[pick(1)], s[pick(2)], s[pick(3)]],
                    "shufpd" => {
                        let (x, y) = (2 * (imm & 1), 2 * ((imm >> 1) & 1));
                        vec![d[x], d[x + 1], s[y], s[y + 1]]
                    }
                    "pshufd" => vec![s[pick(0)], s[pick(1)], s[pick(2)], s[pick(3)]],
                    _ => {
                        let (op, invert) = match mnemonic {
                            "andpd" | "andps" | "pand" => (BinOp::And, false),
                            "andnpd" | "andnps" | "pandn" => (BinOp::And, true),
                            "orpd" | "orps" | "por" => (BinOp::Or, false),
                            _ => (BinOp::Xor, false),
                        };
                        d.iter()
                            .zip(&s)
                            .map(|(&x, &y)| {
                                let x = if invert {
                                    self.bin(BinOp::Xor, x, Value::Imm(u32::MAX))
                                } else {
                                    x
                                };
                                self.bin(op, x, y)
                            })
                            .collect()
                    }
                };
                self.put(dst, 0, &words);
            }
        }
        Ok(())
    }
}

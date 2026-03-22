use lasm_ir::{Diagnostic, FloatOp, Value};

use crate::lower::{Instr, Lowerer};
use crate::parser::{Mem, Operand};

impl Lowerer<'_> {
    pub(crate) fn convert(
        &mut self,
        instr: &Instr,
        name: &str,
        vex: bool,
        src_size: Option<u8>,
    ) -> Result<(), Diagnostic> {
        let (dst, src, _) = self.unary(instr, false)?;
        let dst = self.vector_dst(dst, instr.mnemonic)?;
        let mode = self.mode();
        let mut words = Vec::new();
        match name {
            "cvtdq2pd" | "cvtps2pd" => {
                let n = dst.size as usize / 8;
                let b = self.read(src, 4 * n as u8)?;
                for &word in &b[..n] {
                    words.extend(if name == "cvtdq2pd" {
                        let args = vec![word, Value::Imm(0), Value::Imm(32)];
                        self.float(FloatOp::FromInt, 64, 2, args)
                    } else {
                        self.float(FloatOp::Widen, 32, 2, vec![word])
                    });
                }
            }
            "cvtdq2ps" | "cvttps2dq" | "cvtps2dq" => {
                for word in self.read(src, dst.size)? {
                    let (op, results, mut args) = match name {
                        "cvtdq2ps" => (
                            FloatOp::FromInt,
                            1,
                            vec![word, Value::Imm(0), Value::Imm(32)],
                        ),
                        "cvttps2dq" => (FloatOp::Truncate, 2, vec![word, Value::Imm(32)]),
                        _ => (FloatOp::Round, 2, vec![word, Value::Imm(32)]),
                    };
                    if op != FloatOp::Truncate {
                        args.extend_from_slice(&mode);
                    }
                    words.push(self.float(op, 32, results, args)[0]);
                }
            }
            _ => {
                let bytes = match src {
                    Operand::Reg(r) => r.size,
                    Operand::Mem(Mem { size: Some(s), .. }) => *s,
                    _ => src_size.unwrap_or(16),
                };
                for pair in self.read(src, bytes)?.chunks(2) {
                    let mut args = pair.to_vec();
                    let (op, results) = match name {
                        "cvtpd2ps" => (FloatOp::Narrow, 1),
                        "cvttpd2dq" => (FloatOp::Truncate, 2),
                        _ => (FloatOp::Round, 2),
                    };
                    if op != FloatOp::Narrow {
                        args.push(Value::Imm(32));
                    }
                    if op != FloatOp::Truncate {
                        args.extend_from_slice(&mode);
                    }
                    words.push(self.float(op, 64, results, args)[0]);
                }
                words.resize(4, Value::Imm(0));
            }
        }
        self.finish(dst, &words, vex);
        Ok(())
    }
}

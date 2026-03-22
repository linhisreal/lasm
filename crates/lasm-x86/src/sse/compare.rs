use lasm_ir::{BinOp, Diagnostic, FloatOp, Value};

use super::names::PREDICATES;
use super::width;
use crate::lower::{Instr, Lowerer};

impl Lowerer<'_> {
    pub(crate) fn compare(
        &mut self,
        instr: &Instr,
        vex: bool,
        predicate: Option<usize>,
        bits: u8,
        packed: bool,
    ) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        let (dst, a, b, imm) = self.binary(instr, vex, predicate.is_none())?;
        let n = match predicate {
            Some(n) => n,
            None => {
                let n = self.imm(imm, ops.len() - 1)?;
                if n >= if vex { 32 } else { 8 } {
                    return Err(self.error_at(ops.len() - 1, "unknown compare predicate"));
                }
                n
            }
        };
        let mask = PREDICATES[n].1;
        let signaling = matches!(n & 3, 1 | 2) != (n & 16 != 0);
        let control = self.control(if signaling { 16 } else { 0 });
        let w = bits as usize / 32;
        let size = if packed { width(ops) } else { 16 };
        let a = self.read(a, size)?;
        let b = self.read(b, if packed { size } else { bits / 8 })?;
        let count = if packed { size as usize / 4 / w } else { 1 };
        let mut words = Vec::new();
        for lane in 0..count {
            let range = lane * w..(lane + 1) * w;
            let mut args = [&a[range.clone()], &b[range]].concat();
            args.extend_from_slice(&control);
            let code = self.float(FloatOp::Compare, bits, 1, args)[0];
            let shifted = self.bin(BinOp::Srl, Value::Imm(mask), code);
            let bit = self.bin(BinOp::And, shifted, Value::Imm(1));
            let all = self.bin(BinOp::Sub, Value::Imm(0), bit);
            words.extend(std::iter::repeat_n(all, w));
        }
        if packed {
            self.finish(dst, &words, vex);
        } else {
            self.scalar(dst, &words, &a, vex);
        }
        Ok(())
    }
}

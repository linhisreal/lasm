use lasm_ir::{BinOp, Diagnostic, Value};

use super::{ZERO, names};
use crate::lower::{Instr, Lowerer};
use crate::parser::{Mem, Operand, is_mask};
use crate::sse::width;

impl Lowerer<'_> {
    pub(super) fn set_mask(&mut self, instr: &Instr, name: &str) -> Result<(), Diagnostic> {
        // The mask of what is compared is ANDed with the result, so off lanes give 0.
        let ops = instr.operands;
        let size = match ops.last() {
            _ if self.evex.scalar => 16,
            _ if width(ops) > 16 => width(ops),
            _ => {
                let given = ops.iter().find_map(|op| match op {
                    Operand::Mem(Mem { size, .. }) => size.filter(|s| *s >= 16),
                    _ => None,
                });
                let repeated = self
                    .evex
                    .decor
                    .broadcast
                    .map(|n| n * (self.evex.source / 8));
                given
                    .or(instr.src_size)
                    .or(repeated.filter(|&n| n >= 16))
                    .unwrap_or(16)
            }
        };
        if let Some((predicate, bits, packed)) = names::float_compare(name) {
            self.expect_operands(ops, &[3 + predicate.is_none() as usize])?;
            let predicate = match predicate {
                Some(p) => p as u32,
                None => self.imm(ops.last(), 3)? as u32,
            };
            if predicate >= 32 {
                return Err(self.error_at(3, "unknown compare predicate"));
            }
            self.evex.source = bits;
            self.evex.quiet_faults = true;
            if self.evex.decor.mask.is_some() && self.program.mxcsr {
                self.evex.filler = Some(self.one(name));
            }
            let read = if packed { size } else { bits / 8 };
            let words = (read as usize / 4).max(1);
            let mut a = self.read(&ops[1], read)?;
            let mut b = self.read(&ops[2], read)?;
            a.truncate(words);
            b.truncate(words);
            let lanes = read as usize * 8 / bits as usize;
            let f = format!("cmp{bits}");
            let out = self.lane_call(&f, lanes, true, Some(predicate), &[&a, &b], 2);
            return self.finish_mask(&ops[0], [out[0], out[1]]);
        }
        if let Some((predicate, bits, signed)) = names::int_compare(name) {
            // `vpcmpgt` came before predicates and means `nle`.
            self.expect_operands(ops, &[3 + predicate.is_none() as usize])?;
            let predicate = match predicate {
                Some(p) => p,
                None => self.imm(ops.last(), 3)? as u32 & 7,
            };
            self.evex.source = bits;
            self.evex.quiet_faults = true;
            let a = self.read(&ops[1], size)?;
            let b = self.read(&ops[2], size)?;
            let lanes = size as usize * 8 / bits as usize;
            let sign = if signed { "s" } else { "u" };
            let out = self.lane_call(
                &format!("test{sign}{bits}"),
                lanes,
                false,
                Some(predicate),
                &[&a, &b],
                2,
            );
            return self.finish_mask(&ops[0], [out[0], out[1]]);
        }
        let bits = self.evex.source;
        let lanes = size as usize * 8 / bits.max(8) as usize;
        match name {
            _ if name.starts_with("ptest") => {
                self.expect_operands(ops, &[3])?;
                self.evex.quiet_faults = true;
                let a = self.read(&ops[1], size)?;
                let b = self.read(&ops[2], size)?;
                let both: Vec<Value> = (a.iter().zip(&b))
                    .map(|(&a, &b)| self.bin(BinOp::And, a, b))
                    .collect();
                let predicate = if name.starts_with("ptestn") { 0 } else { 4 };
                let zeros = vec![ZERO; both.len()];
                let f = format!("testu{bits}");
                let out = self.lane_call(&f, lanes, false, Some(predicate), &[&both, &zeros], 2);
                self.finish_mask(&ops[0], [out[0], out[1]])
            }
            _ if name.starts_with("fpclass") => {
                self.expect_operands(ops, &[3])?;
                let scalar = self.evex.scalar;
                self.evex.quiet_faults = true;
                let read = if scalar { bits / 8 } else { size };
                let mut a = self.read(&ops[1], read)?;
                a.truncate((read as usize / 4).max(1));
                let imm = self.imm(ops.last(), 2)? as u32;
                let lanes = if scalar { 1 } else { lanes };
                let word = self.control_word();
                let args = [&[Value::Imm(lanes as u32), Value::Imm(imm), word][..], &a].concat();
                let out = self.vector_call(&format!("class{bits}"), 2, args, false);
                self.finish_mask(&ops[0], [out[0], out[1]])
            }
            "pmovb2m" | "pmovw2m" | "pmovd2m" | "pmovq2m" => {
                self.expect_operands(ops, &[2])?;
                let a = self.read(&ops[1], size)?;
                let bits = match name.as_bytes()[4] {
                    b'b' => 8,
                    b'w' => 16,
                    b'd' => 32,
                    _ => 64,
                };
                let lanes = size as usize * 8 / bits;
                let zeros = vec![ZERO; a.len()];
                let out = self.lane_call(
                    &format!("tests{bits}"),
                    lanes,
                    false,
                    Some(1),
                    &[&a, &zeros],
                    2,
                );
                self.finish_mask(&ops[0], [out[0], out[1]])
            }
            "pshufbitqmb" => {
                self.expect_operands(ops, &[3])?;
                self.evex.source = 8;
                self.evex.quiet_faults = true;
                let a = self.read(&ops[1], size)?;
                let b = self.read(&ops[2], size)?;
                let out = self.lane_call("bits", size as usize, false, None, &[&a, &b], 2);
                self.finish_mask(&ops[0], [out[0], out[1]])
            }
            "p2intersectd" | "p2intersectq" => {
                self.expect_operands(ops, &[3])?;
                let a = self.read(&ops[1], size)?;
                let b = self.read(&ops[2], size)?;
                let f = format!("intersect{bits}");
                let out = self.lane_call(&f, lanes, false, None, &[&a, &b], 2);
                let Operand::Reg(k) = ops[0] else {
                    unreachable!("a mask destination")
                };
                for (r, word) in Self::mask_pair(k).into_iter().zip(out) {
                    self.write_mask(&Operand::Reg(r), [word, ZERO])?;
                }
                Ok(())
            }
            _ => Err(self.error(format!("`{}` doesn't write a mask", instr.mnemonic))),
        }
    }

    fn finish_mask(&mut self, dst: &Operand, words: [Value; 2]) -> Result<(), Diagnostic> {
        let words = match self.evex.decor.mask {
            Some(k) => {
                debug_assert!(is_mask(k));
                [
                    self.bin(BinOp::And, words[0], k.low()),
                    self.bin(BinOp::And, words[1], k.high()),
                ]
            }
            None => words,
        };
        self.write_mask(dst, words)
    }
}

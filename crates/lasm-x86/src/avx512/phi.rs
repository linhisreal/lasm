use lasm_ir::{Diagnostic, Reg, Value};

use super::ZERO;
use super::names::Four;
use crate::lower::{Instr, Lowerer};
use crate::parser::{Decor, Operand, RegRef, vector};

impl Lowerer<'_> {
    pub(super) fn four(
        &mut self,
        instr: &Instr,
        kind: Four,
        scalar: bool,
    ) -> Result<(), Diagnostic> {
        // The memory is one block of four elements, read whole if any lane is on.
        let ops = instr.operands;
        let size = if scalar { 16 } else { 64 };
        let (Operand::Reg(dst), Operand::Reg(first), Operand::Mem(mem)) = (match ops {
            [a, b, c] => (a, b, c),
            _ => return self.expect_operands(ops, &[3]),
        }) else {
            return Err(self.error(format!(
                "`{}` takes two vector registers and memory",
                instr.mnemonic
            )));
        };
        for (i, r) in [dst, first].into_iter().enumerate() {
            if r.size != size {
                let what = if scalar { "an xmm" } else { "a zmm" };
                return Err(self.error_at(i, format!("this operand must be {what} register")));
            }
        }
        if mem.size.is_some_and(|s| s != 16) {
            return Err(self.error_at(2, "this operand must be 16 bytes"));
        }
        let Decor { mask, zero, .. } = self.evex.decor;
        if zero && mask.is_none() {
            return Err(self.error("`{z}` needs a mask and a vector register to write"));
        }
        if self.evex.decor.broadcast.is_some() || self.evex.decor.sae {
            return Err(self.error(format!(
                "`{}` takes no broadcast or rounding mode",
                instr.mnemonic
            )));
        }
        self.evex.scalar = scalar;
        self.evex.source = 32;
        self.evex.any = true;
        self.evex.lanes = Some(if scalar { 1 } else { 16 });
        let by = self.read(&ops[2], 16)?;
        self.evex.any = false;
        self.evex.lanes = None;
        let lanes = if scalar { 1 } else { 16 };
        let base = (0..32).find(|&n| vector(n) == first.slot).unwrap_or(0) & !3;
        let (kind, neg, float) = match kind {
            Four::Fused(neg) => (0, neg, true),
            Four::Dot(saturate) => (1 + saturate as u32, 0, false),
        };
        let own = (0..4).find(|m| vector(base + m) == dst.slot);
        let k = match mask {
            Some(k) => Value::Reg(Reg(k.slot)),
            None => Value::Imm(0xFFFF),
        };
        let word = if float { self.control_word() } else { ZERO };
        let whole = self.read_reg(*dst, size);
        let mut args = vec![Value::Imm(kind), Value::Imm(lanes as u32), k];
        args.extend([Value::Imm(neg), word]);
        args.push(Value::Imm(own.map_or(0, |m| m as u32 + 1)));
        args.extend(by);
        args.extend_from_slice(&whole[..lanes]);
        for m in 0..4 {
            let slot = vector(base + m);
            let words = self.read_reg(RegRef { slot, ..*first }, size);
            args.extend_from_slice(&words[..lanes]);
        }
        let mut sum = self.vector_call("four", lanes, args, float);
        if scalar {
            sum.extend_from_slice(&whole[1..4]);
        }
        match mask {
            Some(k) => self.merge(*dst, &sum, k, 32),
            None => self.finish(*dst, &sum, true),
        }
        Ok(())
    }

    pub(super) fn prefetch_vector(&self, instr: &Instr, name: &str) -> Result<(), Diagnostic> {
        self.expect_operands(instr.operands, &[1])?;
        let size = if name.ends_with("dpd") { 32 } else { 64 };
        let index = match &instr.operands[0] {
            Operand::Mem(mem) => mem.index,
            _ => None,
        };
        if index.is_none_or(|i| i.size != size) {
            let what = if size == 32 { "a ymm" } else { "a zmm" };
            return Err(self.error(format!("`v{name}` needs {what} index")));
        }
        if self.evex.decor.mask.is_none() {
            return Err(self.error(format!("`v{name}` needs a mask")));
        }
        Ok(())
    }
}

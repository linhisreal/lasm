use lasm_ir::{Diagnostic, Value};

use super::ZERO;
use crate::lower::{Instr, Lowerer};
use crate::parser::{Operand, RegRef};

fn kind(name: &str) -> &'static str {
    match name {
        "sh" => "f16",
        "ss" => "f32",
        _ => "f64",
    }
}

impl Lowerer<'_> {
    /// Conversions of one element that AVX doesn't have. False if `name` isn't one.
    pub(super) fn convert_scalar(&mut self, instr: &Instr, name: &str) -> Result<bool, Diagnostic> {
        let Some((from, to)) = name
            .strip_prefix("cvt")
            .and_then(|rest| rest.split_once('2'))
        else {
            return Ok(false);
        };
        let ops = instr.operands;
        let (truncate, from) = match from.strip_prefix('t') {
            Some(from) => ("t", from),
            None => ("", from),
        };
        let float = |k: &str| matches!(k, "sh" | "ss" | "sd");
        let bits = |k: &str| match k {
            "sh" => 16,
            "ss" => 32,
            _ => 64u8,
        };
        if float(from) && matches!(to, "si" | "usi") {
            if to == "si" && from != "sh" {
                return Ok(false);
            }
            self.expect_operands(ops, &[2])?;
            let size = self.size(instr)?;
            let mut src = self.read(&ops[1], bits(from) / 8)?;
            src.truncate(bits(from).div_ceil(32) as usize);
            let sign = if to == "si" { 'i' } else { 'u' };
            let f = format!("{truncate}{}to{sign}{}", kind(from), 8 * size);
            let results = size as usize / 4;
            let words = self.lane_call(&f, 1, true, None, &[&src], results);
            self.write(&ops[0], size, &words)?;
            return Ok(true);
        }
        let to_float = matches!(from, "si" | "usi") && float(to);
        let between = float(from) && float(to) && (from == "sh" || to == "sh");
        if !(to_float || between) || (from == "si" && to != "sh") {
            return Ok(false);
        }
        self.expect_operands(ops, &[3])?;
        let Operand::Reg(dst) = ops[0] else {
            return Err(self.error_at(0, "the destination must be an xmm register"));
        };
        let dst: RegRef = self.redirected(dst);
        let rest = self.read(&ops[1], 16)?;
        let (f, src) = if to_float {
            let size = self.size(&Instr {
                operands: std::slice::from_ref(&ops[2]),
                ..*instr
            })?;
            let sign = if from == "si" { 'i' } else { 'u' };
            let src = self.read(&ops[2], size)?;
            (format!("{sign}{}to{}", 8 * size, kind(to)), src)
        } else {
            let mut src = self.read(&ops[2], bits(from) / 8)?;
            src.truncate(bits(from).div_ceil(32) as usize);
            (format!("{}to{}", kind(from), kind(to)), src)
        };
        let results = bits(to).div_ceil(32) as usize;
        let low = self.lane_call(&f, 1, true, None, &[&src], results);
        self.finish_scalar(dst, &low, &rest, bits(to));
        Ok(true)
    }

    /// `vcvtne2ps2bf16`: the second source gives the low half.
    pub(super) fn narrow_two(&mut self, instr: &Instr) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        self.expect_operands(ops, &[3])?;
        let dst = self.vector_dst(&ops[0], instr.mnemonic)?;
        let a = self.read(&ops[1], dst.size)?;
        let b = self.read(&ops[2], dst.size)?;
        let count = 2 * a.len();
        let words: Vec<Value> = self.lane_call("f32tobf16", count, false, None, &[&b, &a], a.len());
        self.finish(dst, &words, true);
        Ok(())
    }

    /// `vpmovwb` and its kind: what is past the last element is 0.
    pub(super) fn narrow_lanes(
        &mut self,
        instr: &Instr,
        (from, to, mode): (u8, u8, u32),
    ) -> Result<(), Diagnostic> {
        let ops = instr.operands;
        self.expect_operands(ops, &[2])?;
        let dst = self.vector_dst(&ops[0], instr.mnemonic)?;
        let Operand::Reg(src) = ops[1] else {
            return Err(self.error_at(1, "expected a vector register"));
        };
        let a = self.read(&ops[1], src.size)?;
        let lanes = 8 * src.size as usize / from as usize;
        self.evex.lanes = Some(lanes);
        let results = (lanes * to as usize).div_ceil(32);
        let f = format!("narrow{from}to{to}");
        let mut words = self.lane_call(&f, lanes, false, Some(mode), &[&a], results);
        words.resize(results.max(4), ZERO);
        self.finish(dst, &words, true);
        Ok(())
    }
}

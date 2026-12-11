use lasm_ir::{Reg, Value};

use super::{MAX_DOUBLES, TINY};
use crate::emitter::Emitter;
use crate::names::Helper;

impl Emitter {
    pub(crate) fn inline_convert(
        &mut self,
        bits: u8,
        dst: &[Reg],
        args: &[Value],
    ) -> Option<Vec<String>> {
        // f32 to f64 is exact, and `writef32` rounds f64 to f32 to nearest.
        self.uses.doubles = true;
        let mut lines = Vec::new();
        let names = self.operands(args, args.len(), &mut lines)?;
        self.uses.add(Helper::Float);
        let fx = self.fx();
        let fallback = self.dirty_args(args);
        self.forget(dst, &mut lines);
        lines.push(format!("{fx} = {}", names[0]));
        let function = if bits == 64 {
            "fp.narrow64"
        } else {
            "fp.widen32"
        };
        let gone = (bits == 64).then(|| TINY.to_string());
        self.check(gone, function, fallback, dst, args, &mut lines);
        Some(lines)
    }

    pub(crate) fn inline_from_int(
        &mut self,
        bits: u8,
        dst: &[Reg],
        args: &[Value],
    ) -> Option<Vec<String>> {
        // A signed high word times 2^32 is exact, so adding the low word rounds once, as cvtsi2sd does.
        let intbits = match args[2] {
            Value::Imm(n @ (32 | 64)) if bits == 64 || n == 32 => n,
            _ => return None,
        };
        if self.double_names.len() + 2 > MAX_DOUBLES {
            return None;
        }
        self.uses.doubles = true;
        let mut lines = Vec::new();
        let fx = self.fx();
        self.forget(dst, &mut lines);
        let signed = |v: &str| format!("if {v} >= 0x80000000 then {v} - 4294967296 else {v}");
        let lo = self.value(args[0]);
        let constant = match (args[0], args[1]) {
            (Value::Imm(lo), _) if intbits == 32 => Some(f64::from(lo as i32)),
            (Value::Imm(lo), Value::Imm(hi)) => {
                Some((u64::from(hi) << 32 | u64::from(lo)) as i64 as f64)
            }
            _ => None,
        };
        if let Some(x) = constant {
            lines.push(format!("{fx} = {x:?}"));
        } else if intbits == 32 {
            lines.push(format!("{fx} = {}", signed(&lo)));
        } else {
            let hi = self.value(args[1]);
            lines.push(format!("{fx} = {}", signed(&hi)));
            lines.push(format!("fx = fx * 4294967296 + {lo}"));
        }
        if bits == 64 {
            self.keep(dst, &mut lines);
        } else {
            let word = self.reg(dst[0]);
            lines.extend(self.round32(&word));
        }
        Some(lines)
    }

    pub(crate) fn inline_truncate(
        &mut self,
        bits: u8,
        dst: &[Reg],
        args: &[Value],
    ) -> Option<Vec<String>> {
        // NaN and out-of-range values give the width's minimum, which the same split turns into words.
        let w = if bits == 64 { 2 } else { 1 };
        let (low, high) = match args[w] {
            Value::Imm(32) => ("> -2147483649", "2147483648"),
            Value::Imm(64) => (">= -9223372036854775808", "9223372036854775808"),
            _ => return None,
        };
        let mut lines = Vec::new();
        let x = self.operands(&args[..w], w, &mut lines)?.remove(0);
        if let Ok(c) = x.parse::<f64>() {
            let wide = high != "2147483648";
            let min = if wide { i64::MIN } else { i64::from(i32::MIN) };
            let t = c.trunc();
            let v = if t >= min as f64 && t < -(min as f64) {
                t as i64
            } else {
                min
            };
            self.forget(dst, &mut lines);
            let bits = if wide { v as u64 } else { u64::from(v as u32) };
            let lo = self.dst(dst[0]);
            lines.push(format!("{lo} = {}", bits as u32));
            let hi = self.dst(dst[1]);
            if hi != "local _" {
                lines.push(format!("{hi} = {}", bits >> 32));
            }
            return Some(lines);
        }
        let fx = self.fx();
        lines.push(format!("{fx} = -{high}"));
        lines.push(format!("if {x} {low} and {x} < {high} then"));
        lines.push(format!(
            "\tfx = if {x} < 0 then -math.floor(-{x}) else math.floor({x})"
        ));
        lines.push("end".to_string());
        self.forget(dst, &mut lines);
        let lo = self.dst(dst[0]);
        lines.push(format!("{lo} = bit32.bor(fx, 0)"));
        let hi = self.dst(dst[1]);
        if hi != "local _" {
            let value = if high == "2147483648" {
                "0"
            } else {
                "bit32.bor(fx // 4294967296, 0)"
            };
            lines.push(format!("{hi} = {value}"));
        }
        Some(lines)
    }
}

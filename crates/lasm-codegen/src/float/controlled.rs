use lasm_ir::{FloatOp, Reg, Value};

use super::{MAX_DOUBLES, controlled_inline};
use crate::emitter::Emitter;
use crate::names::{Helper, float_name};

impl Emitter {
    pub(crate) fn inline_controlled(
        &mut self,
        op: FloatOp,
        dst: &[Reg],
        args: &[Value],
    ) -> Option<Vec<String>> {
        // Far from subnormal and overflow under default rounding, FTZ and DAZ change nothing.
        let (&control, args) = args.split_last()?;
        let raised = dst[2];
        let n = raised.0 as usize;
        if !self.words_out(&dst[..2], 2) || !self.temp[n] || !self.read[n] {
            return None;
        }
        if op == FloatOp::FromInt {
            if args[2] != Value::Imm(32) {
                return None;
            }
            let mut lines = self.inline_from_int(64, &dst[..2], args)?;
            let raised = self.dst(raised);
            lines.push(format!("{raised} = 0"));
            return Some(lines);
        }
        if !controlled_inline(op, args) {
            return None;
        }
        let new = ["ok", "mode"]
            .iter()
            .filter(|n| !self.double_names.iter().any(|d| d == *n))
            .count();
        if self.double_names.len() + new + args.len() / 2 + 2 > MAX_DOUBLES {
            return None;
        }
        self.uses.doubles = true;
        let mut lines = Vec::new();
        let names = self.operands(args, 2, &mut lines)?;
        self.uses.add(Helper::Float);
        let fx = self.fx();
        let fallback = self.dirty_args(args);
        self.forget(&dst[..2], &mut lines);
        let (a, b) = (names[0].clone(), names.get(1).cloned().unwrap_or_default());
        lines.push(match op {
            FloatOp::Add => format!("{fx} = {a} + {b}"),
            FloatOp::Sub => format!("{fx} = {a} - {b}"),
            FloatOp::Mul => format!("{fx} = {a} * {b}"),
            FloatOp::Div => format!("{fx} = {a} / {b}"),
            _ => format!("{fx} = math.sqrt({a})"),
        });
        if self.mode != Some(control) {
            let mode = self.local_once("mode");
            let word = self.value(control);
            lines.push(format!("{mode} = bit32.band({word}, 0xFFF3) == 0"));
            self.mode = Some(control);
        }
        let ok = self.local_once("ok");
        lines.push(format!("{ok} = mode"));
        let mut checked: Vec<&str> = Vec::new();
        for v in names.iter().map(String::as_str).chain(["fx"]) {
            if v.parse::<f64>().is_err() && !checked.contains(&v) {
                checked.push(v);
                lines.push(format!(
                    "ok = ok and math.abs({v}) >= 1e-290 and math.abs({v}) <= 1e299"
                ));
            }
        }
        if !self.declared[n] {
            self.declared[n] = true;
            lines.push(format!("local {}: number", self.names[n]));
        }
        let flag = self.reg(raised);
        lines.push("if ok then".to_string());
        let split = |x: &str, y: &str, p: &str| {
            [
                format!("local c = 134217729 * {x}"),
                format!("local ah = c - (c - {x})"),
                format!("c = 134217729 * {y}"),
                format!("local bh = c - (c - {y})"),
                format!("local al, bl = {x} - ah, {y} - bh"),
                format!("local err = ah * bh - {p} + ah * bl + al * bh + al * bl"),
            ]
        };
        let exact: Vec<String> = match op {
            FloatOp::Add => vec![
                format!("local e = fx - {a}"),
                format!("{flag} = if {a} - (fx - e) + ({b} - e) == 0 then 0 else 32"),
            ],
            FloatOp::Sub => vec![
                format!("local e = fx - {a}"),
                format!("{flag} = if {a} - (fx - e) - ({b} + e) == 0 then 0 else 32"),
            ],
            FloatOp::Mul => {
                let mut v = split(&a, &b, "fx").to_vec();
                v.push(format!("{flag} = if err == 0 then 0 else 32"));
                v
            }
            FloatOp::Div => {
                let mut v = vec![format!("local p = fx * {b}")];
                v.extend(split("fx", &b, "p"));
                v.push(format!("{flag} = if p == {a} and err == 0 then 0 else 32"));
                v
            }
            _ => {
                let mut v = vec!["local p = fx * fx".to_string()];
                v.extend(split("fx", "fx", "p"));
                v.push(format!("{flag} = if p == {a} and err == 0 then 0 else 32"));
                v
            }
        };
        lines.extend(exact.into_iter().map(|l| format!("\t{l}")));
        let mut slow = fallback;
        let saved = self.limit;
        self.limit -= 4;
        let function = format!("fp.{}64", float_name(op));
        let call = self.call(dst, &function, &[args, &[control]].concat());
        self.limit = saved;
        slow.extend(call.split("\n\t\t\t\t").map(str::to_string));
        let (lo, hi) = (self.reg(dst[0]), self.reg(dst[1]));
        self.uses.f64 = true;
        slow.push(format!("fx = f64({lo}, {hi})"));
        lines.push("else".to_string());
        lines.extend(slow.into_iter().map(|l| format!("\t{l}")));
        lines.push("end".to_string());
        self.keep(&dst[..2], &mut lines);
        Some(lines)
    }
}

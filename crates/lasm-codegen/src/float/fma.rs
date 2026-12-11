use lasm_ir::{Reg, Value};

use super::TINY;
use crate::emitter::Emitter;
use crate::names::Helper;

impl Emitter {
    pub(crate) fn inline_fma(
        &mut self,
        bits: u8,
        dst: &[Reg],
        args: &[Value],
    ) -> Option<Vec<String>> {
        let w = if bits == 64 { 2 } else { 1 };
        let (&Value::Imm(neg), terms) = args.split_last()? else {
            return None;
        };
        self.uses.doubles = true;
        let mut lines = Vec::new();
        let names = self.operands(terms, w, &mut lines)?;
        // With these limits no step's result is subnormal, which Roblox's servers would make 0.
        let fits = |n: &String, most: f64| {
            (n.parse::<f64>()).map_or(true, |v| v == 0.0 || (1e-290..=most).contains(&v.abs()))
        };
        if bits == 64 && !(fits(&names[0], 1e40) && fits(&names[1], 1e40) && fits(&names[2], 1e299))
        {
            return None;
        }
        self.uses.add(Helper::Float);
        let fx = self.fx();
        // a*b+c must round once, so only exactly representable double sums run inline.
        let ok = self.local_once("ok");
        let fallback = self.dirty_args(args);
        self.forget(dst, &mut lines);
        let (a, b, c) = (&names[0], &names[1], &names[2]);
        let (plus, t) = if neg & 2 == 0 {
            ("+", format!("local t = (fx - (s - bb)) + ({c} - bb)"))
        } else {
            ("-", format!("local t = (fx - (s - bb)) - ({c} + bb)"))
        };
        let sum = [
            format!("local s = fx {plus} {c}"),
            "local bb = s - fx".to_string(),
            t,
        ];
        lines.push(format!("{fx} = {a} * {b}"));
        if bits == 32 {
            if neg & 1 != 0 {
                lines.push("fx = -fx".to_string());
            }
            if ok.starts_with("local") {
                lines.push(format!("{ok} = false"));
            }
            lines.push("do".to_string());
            lines.extend(sum.map(|l| format!("\t{l}")));
            lines.push("\tok = t == 0".to_string());
            lines.push("\tfx = s".to_string());
            lines.push("end".to_string());
        } else {
            let mut checks: Vec<String> = Vec::new();
            for (v, most) in [(a, "1e40"), (b, "1e40"), (c, "1e299")] {
                let check = format!("math.abs({v}) <= {most}");
                if v.parse::<f64>().is_err() && !checks.contains(&check) {
                    checks.push(check);
                }
            }
            if c.parse::<f64>().is_err() {
                checks.push(format!("(math.abs({c}) >= 1e-290 or {c} == 0)"));
            }
            let checks: Vec<String> = checks
                .into_iter()
                .chain([
                    "math.abs(fx) >= 1e-250".to_string(),
                    "math.abs(fx) <= 1e299".to_string(),
                ])
                .collect();
            let line = format!("{ok} = {}", checks.join(" and "));
            if 16 + line.len() <= self.limit {
                lines.push(line);
            } else {
                lines.push(format!("{ok} = {}", checks[0]));
                lines.extend(checks[1..].iter().map(|c| format!("\tand {c}")));
            }
            lines.push("if ok then".to_string());
            let mut exact = vec![
                format!("local c = 134217729 * {a}"),
                format!("local ah = c - (c - {a})"),
                format!("c = 134217729 * {b}"),
                format!("local bh = c - (c - {b})"),
                format!("local al, bl = {a} - ah, {b} - bh"),
                "local err = ah * bh - fx + ah * bl + al * bh + al * bl".to_string(),
            ];
            if neg & 1 != 0 {
                exact.push("fx, err = -fx, -err".to_string());
            }
            exact.extend(sum);
            exact.extend([
                "local u = t + err".to_string(),
                "local bv = u - t".to_string(),
                "ok = (t - (u - bv)) + (err - bv) == 0".to_string(),
                "fx = s + u".to_string(),
            ]);
            lines.extend(exact.into_iter().map(|l| format!("\t{l}")));
            lines.push("end".to_string());
        }
        let function = format!("fp.fma{bits}");
        let condition = if bits == 32 {
            format!("not ok or {TINY}")
        } else {
            "not ok or fx ~= fx".to_string()
        };
        self.fall_back(&condition, &function, fallback, dst, args, &mut lines);
        Some(lines)
    }
}

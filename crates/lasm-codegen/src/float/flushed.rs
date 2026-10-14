use lasm_ir::{FloatOp, Op, Reg, Value};

use crate::branch::if_then;
use crate::emitter::Emitter;
use crate::names::{Helper, float_name};

// FTZ, DAZ, and bit 14: underflow judged before rounding, NaN results always the default one.
const FLUSH: u32 = 0x400C;
const NORMAL: &str = "1.1754943508222875e-38";

pub(crate) fn flushes(o: &Op) -> bool {
    let Op::Float {
        op, bits: 32, args, ..
    } = o
    else {
        return false;
    };
    args.len() == op.operands(32) + 1 && args.last() == Some(&Value::Imm(FLUSH))
}

pub(crate) fn inlines(op: FloatOp) -> bool {
    matches!(
        op,
        FloatOp::Add | FloatOp::Sub | FloatOp::Mul | FloatOp::Fma | FloatOp::Compare
    )
}

impl Emitter {
    pub(crate) fn inline_flushed(
        &mut self,
        op: FloatOp,
        dst: &[Reg],
        args: &[Value],
    ) -> Option<Vec<String>> {
        // The double is right unless something tiny took part; those and NaNs go to the runtime.
        if !inlines(op) || dst.len() != 1 || op != FloatOp::Compare && !self.words_out(dst, 1) {
            return None;
        }
        let terms = match op {
            FloatOp::Fma => &args[..3],
            _ => &args[..2],
        };
        let neg = match (op, args[args.len() - 2]) {
            (FloatOp::Fma, Value::Imm(neg)) => neg,
            (FloatOp::Fma, _) => return None,
            _ => 0,
        };
        self.uses.doubles = true;
        let mut lines = Vec::new();
        let names = self.operands(terms, 1, &mut lines)?;
        let fx = self.fx();
        let normal = |x: &str| format!("math.abs({x}) >= {NORMAL}");
        if op == FloatOp::Compare {
            self.forget(dst, &mut lines);
            let (a, b) = (&names[0], &names[1]);
            let tiny = |x: &str| format!("math.abs({x}) < {NORMAL}");
            lines.push(format!("{fx} = 3"));
            lines.extend(if_then(&format!("{} and {}", tiny(a), tiny(b)), self.limit));
            lines.extend([
                "\tfx = 2".to_string(),
                format!("elseif {a} < {b} then"),
                "\tfx = 1".to_string(),
                format!("elseif {a} > {b} then"),
                "\tfx = 0".to_string(),
                format!("elseif {a} == {b} then"),
                "\tfx = 2".to_string(),
                "end".to_string(),
            ]);
            let dst = self.dst(dst[0]);
            lines.push(format!("{dst} = fx"));
            return Some(lines);
        }
        self.uses.add(Helper::Float);
        let ok = self.local_once("ok");
        let fallback = self.dirty_args(args);
        self.forget(dst, &mut lines);
        let (a, b) = (&names[0], &names[1]);
        match op {
            // From 2^-100 up, a subnormal term is under half the last place of the other.
            FloatOp::Add | FloatOp::Sub => {
                let sign = if op == FloatOp::Add { "+" } else { "-" };
                lines.push(format!("{fx} = {a} {sign} {b}"));
                lines.push(format!(
                    "{ok} = math.abs(fx) >= 7.888609052210118e-31 or fx == 0"
                ));
            }
            FloatOp::Mul => {
                lines.push(format!("{fx} = {a} * {b}"));
                lines.push(format!("{ok} = {}", normal(a)));
                lines.push(format!("ok = ok and {}", normal(b)));
                lines.push(format!("ok = ok and {} or fx == 0", normal("fx")));
            }
            _ => {
                let c = &names[2];
                lines.push(format!("{fx} = {a} * {b}"));
                if neg & 1 != 0 {
                    lines.push("fx = -fx".to_string());
                }
                lines.push(format!("{ok} = {}", normal(a)));
                lines.push(format!("ok = ok and {} or fx == 0", normal(b)));
                lines.push(format!("ok = ok and ({} or {c} == 0)", normal(c)));
                let (sign, rest) = if neg & 2 == 0 {
                    ("+", format!("({c} - bb)"))
                } else {
                    ("-", format!("({c} + bb)"))
                };
                lines.extend([
                    "do".to_string(),
                    format!("\tlocal s = fx {sign} {c}"),
                    "\tlocal bb = s - fx".to_string(),
                    format!("\tok = ok and (fx - (s - bb)) {sign} {rest} == 0"),
                    format!("\tok = ok and ({} or s == 0)", normal("s")),
                    "\tfx = s".to_string(),
                    "end".to_string(),
                ]);
            }
        }
        let function = format!("fp.{}32", float_name(op));
        self.fall_back(
            "not ok or fx ~= fx",
            &function,
            fallback,
            dst,
            args,
            &mut lines,
        );
        Some(lines)
    }
}

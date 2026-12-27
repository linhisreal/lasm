use std::fmt::Write;

use lasm_ir::{BinOp, Reg, Value};

use crate::branch::left;
use crate::emitter::Emitter;
use crate::names::Helper;

pub(crate) fn assign(
    depth: usize,
    limit: usize,
    head: &str,
    function: &str,
    args: &[String],
    tail: &str,
) -> String {
    let call = format!("{function}({})", args.join(", "));
    let tabs = |n: usize| "\t".repeat(n);
    if 4 * depth + head.len() + 1 + call.len() + tail.len() <= limit {
        format!("{head} {call}{tail}")
    } else {
        let inline = 4 * depth + head.len() + 1 + function.len() < limit;
        let (start, at) = if inline {
            (format!("{head} "), depth)
        } else {
            (format!("{head}\n{}", tabs(depth + 1)), depth + 1)
        };
        let lines: Vec<String> = args
            .iter()
            .map(|a| format!("{}{a}", tabs(at + 1)))
            .collect();
        format!(
            "{start}{function}(\n{}\n{}){tail}",
            lines.join(",\n"),
            tabs(at)
        )
    }
}

impl Emitter {
    pub(crate) fn int32(&mut self, name: &str, a: Value, b: Value) -> String {
        self.uses.add(Helper::Int32);
        format!("i32.{name}({}, {}) :: number", self.value(a), self.value(b))
    }

    pub(crate) fn mul_high(&mut self, op: BinOp, dst: Reg, a: Value, b: Value) -> String {
        // From 16-bit halves, so no partial product passes 2^53.
        let n = dst.0 as usize;
        if self.temp[n] && !self.read[n] {
            return String::new();
        }
        let mut declare = String::new();
        if self.temp[n] && !self.declared[n] {
            self.declared[n] = true;
            let _ = write!(declare, "local {}: number\n\t\t\t\t", self.names[n]);
        }
        let side = |name: &str, v: String, signed: bool| {
            if signed {
                format!("local {name} = bit32.bxor({v}, 0x80000000) - 0x80000000")
            } else {
                format!("local {name} = {v}")
            }
        };
        let x = side("x", self.value(a), op != BinOp::Mulhu);
        let y = side("y", self.value(b), op == BinOp::Mulh);
        let dst = self.reg(dst);
        let halves = ["x % 65536", "x // 65536", "y % 65536", "y // 65536"];
        let line = format!("local xl, xh, yl, yh = {}", halves.join(", "));
        let line = if 20 + line.len() <= self.limit {
            line
        } else {
            let halves = halves.join(",\n\t\t\t\t\t\t");
            format!("local xl, xh, yl, yh =\n\t\t\t\t\t\t{halves}")
        };
        format!(
            "{declare}do\n\t\t\t\t\t{x}\n\t\t\t\t\t{y}\n\t\t\t\t\t\
             {line}\n\t\t\t\t\t\
             local mid = xl * yh + xh * yl + xl * yl // 65536\n\t\t\t\t\t\
             {dst} = bit32.bor(xh * yh + mid // 65536, 0)\n\t\t\t\tend"
        )
    }

    fn shift_amount(&mut self, v: Value) -> String {
        match v {
            Value::Imm(i) => (i % 32).to_string(),
            Value::Reg(_) => format!("{} % 32", self.value(v)),
        }
    }

    pub(crate) fn bin(&mut self, op: BinOp, a: Value, b: Value) -> String {
        match op {
            BinOp::Add => match (a, b) {
                (other, Value::Imm(i)) | (Value::Imm(i), other) if i >= 0x8000_0000 => {
                    let v = self.value(other);
                    self.wrapped(format!("{v} - {}", i.wrapping_neg()))
                }
                _ => {
                    let (va, vb) = (self.value(a), self.value(b));
                    self.wrapped(format!("{va} + {vb}"))
                }
            },
            BinOp::Sub => match b {
                Value::Imm(i) if i >= 0x8000_0000 => {
                    let va = self.value(a);
                    self.wrapped(format!("{va} + {}", i.wrapping_neg()))
                }
                _ => {
                    let (va, vb) = (self.value(a), self.value(b));
                    self.wrapped(format!("{va} - {vb}"))
                }
            },
            BinOp::And | BinOp::Or | BinOp::Xor => {
                let name = match op {
                    BinOp::And => "band",
                    BinOp::Or => "bor",
                    _ => "bxor",
                };
                format!(
                    "bit32.{name}({}, {}) :: number",
                    self.value(a),
                    self.value(b)
                )
            }
            BinOp::Sll | BinOp::Srl | BinOp::Sra => {
                let name = match op {
                    BinOp::Sll => "lshift",
                    BinOp::Srl => "rshift",
                    _ => "arshift",
                };
                format!(
                    "bit32.{name}({}, {}) :: number",
                    self.value(a),
                    self.shift_amount(b)
                )
            }
            BinOp::Clz | BinOp::Ctz | BinOp::Bswap => {
                let name = match op {
                    BinOp::Clz => "countlz",
                    BinOp::Ctz => "countrz",
                    _ => "byteswap",
                };
                format!("bit32.{name}({}) :: number", self.value(a))
            }
            BinOp::Slt => {
                let (a, b) = (self.signed(a), self.signed(b));
                format!("if {} < {b} then 1 else 0", left(a))
            }
            BinOp::Sltu => format!("if {} < {} then 1 else 0", self.value(a), self.value(b)),
            // Below 2^21 the product of a word stays under 2^53, so a double holds it exactly.
            BinOp::Mul => match (a, b) {
                (other, Value::Imm(c)) | (Value::Imm(c), other) if c < 1 << 21 => {
                    let (x, c) = (self.value(other), self.value(Value::Imm(c)));
                    self.wrapped(format!("{x} * {c}"))
                }
                _ => self.int32("mul", a, b),
            },
            BinOp::Mulh => self.int32("mulh", a, b),
            BinOp::Mulhsu => self.int32("mulhsu", a, b),
            BinOp::Mulhu => self.int32("mulhu", a, b),
            BinOp::Div => self.int32("div", a, b),
            BinOp::Divu => self.int32("divu", a, b),
            BinOp::Rem => self.int32("rem", a, b),
            BinOp::Remu => self.int32("remu", a, b),
        }
    }

    pub(crate) fn effect(&mut self, dst: &[Reg], function: &str, args: &[Value]) -> String {
        // Typed results keep Luau's solver from spending a constraint on each call stored in `r`.
        if dst.is_empty() {
            let args: Vec<String> = args.iter().map(|&v| self.value(v)).collect();
            return format!("{function}({})", args.join(", "));
        }
        self.call(dst, function, args)
    }

    pub(crate) fn call(&mut self, dst: &[Reg], function: &str, args: &[Value]) -> String {
        let args: Vec<String> = args.iter().map(|&v| self.value(v)).collect();
        if let [dst] = dst {
            let dst = self.dst(*dst);
            return assign(
                4,
                self.limit,
                &format!("{dst} ="),
                function,
                &args,
                " :: number",
            );
        }
        let mut declare = String::new();
        let (mut names, mut kept, mut locals) = (Vec::new(), Vec::new(), Vec::new());
        for (i, &r) in dst.iter().enumerate() {
            let n = r.0 as usize;
            if self.temp[n] && !self.read[n] {
                locals.push(format!("_w{}: number", i + 1));
                continue;
            }
            if self.temp[n] && !self.declared[n] {
                self.declared[n] = true;
                let _ = write!(declare, "local {}: number\n\t\t\t\t", self.names[n]);
            }
            locals.push(format!("w{}: number", i + 1));
            names.push(format!("w{}", i + 1));
            kept.push(self.reg(r));
        }
        let bind = assign(
            5,
            self.limit,
            &format!("local {} =", locals.join(", ")),
            function,
            &args,
            "",
        );
        let (dst, names) = (kept.join(", "), names.join(", "));
        let set = if dst.is_empty() {
            String::new()
        } else if 20 + dst.len() + 3 + names.len() <= self.limit {
            format!("\n\t\t\t\t\t{dst} = {names}")
        } else {
            format!("\n\t\t\t\t\t{dst} =\n\t\t\t\t\t\t{names}")
        };
        format!("{declare}do\n\t\t\t\t\t{bind}{set}\n\t\t\t\tend")
    }
}

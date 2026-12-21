use lasm_ir::{BinOp, Cond, FloatOp, Op, Reg, Terminator, Value};

use crate::emitter::Emitter;

pub(crate) fn left(operand: String) -> String {
    // `x :: number < y` would parse as a generic type.
    if operand.contains("::") {
        format!("({operand})")
    } else {
        operand
    }
}

pub(crate) fn comparison(test: &str) -> Option<usize> {
    let mut depth = 0i32;
    let bytes = test.as_bytes();
    for (i, &c) in bytes.iter().enumerate() {
        match c {
            b'(' => depth += 1,
            b')' => depth -= 1,
            b' ' if depth == 0 => {
                // instar breaks a condition before its comparison operator outside parentheses.
                let rest = &test[i + 1..];
                if ["== ", "~= ", "< ", "> ", "<= ", ">= "]
                    .iter()
                    .any(|op| rest.starts_with(op))
                {
                    return Some(i);
                }
            }
            _ => {}
        }
    }
    None
}

pub(crate) fn reads_after(r: Reg, rest: &[Op], term: &Terminator, later: &[Reg]) -> usize {
    let mut reads = 0;
    for o in rest {
        reads += o.reads().filter(|&x| x == r).count();
        if o.writes().contains(&r) {
            return reads;
        }
    }
    reads
        + (term.reads().chain(later.iter().copied()))
            .filter(|&x| x == r)
            .count()
}

fn only_reader(
    r: Reg,
    keep: &[Reg],
    rest: &[Op],
    term: &Terminator,
    later: &[Reg],
) -> Option<Option<usize>> {
    if reads_after(r, rest, term, later) != 1 {
        return None;
    }
    for (k, o) in rest.iter().enumerate() {
        if o.reads().any(|x| x == r) {
            return Some(Some(k));
        }
        if o.writes().iter().any(|w| *w == r || keep.contains(w)) {
            return None;
        }
    }
    term.reads().any(|x| x == r).then_some(None)
}

fn branch_test(at: Option<usize>, rest: &[Op], term: &Terminator) -> Option<(Cond, Value, Value)> {
    match (at, term) {
        (Some(k), _) => match rest[k] {
            Op::Exit { cond, a, b, .. } => Some((cond, a, b)),
            _ => None,
        },
        (None, &Terminator::Branch { cond, a, b, .. }) => Some((cond, a, b)),
        _ => None,
    }
}

pub(crate) struct Fused {
    pub(crate) code: Reg,
    // The temp its bit goes into, and that temp once it holds it.
    pub(crate) into: Option<Reg>,
    pub(crate) bit: Option<Reg>,
    pub(crate) x: String,
    pub(crate) y: String,
}

impl Fused {
    fn test(&self, c: Cond, a: Value, b: Value) -> Option<String> {
        // Codes are 0 greater, 1 less, 2 equal, 3 unordered, so every test is false for NaN.
        let (x, y) = (&self.x, &self.y);
        let Value::Reg(r) = a else { return None };
        let test = match (Some(r) == self.bit, r == self.code, c, b) {
            (true, _, Cond::Eq, Value::Imm(0)) => format!("{x} >= {y}"),
            (true, _, Cond::Ne, Value::Imm(0)) => format!("not ({x} >= {y})"),
            (false, true, Cond::Eq, Value::Imm(0)) => format!("{x} > {y}"),
            (false, true, Cond::Ne, Value::Imm(0)) => format!("not ({x} > {y})"),
            (false, true, Cond::Ltu, Value::Imm(2)) => format!("{x} < {y} or {x} > {y}"),
            (false, true, Cond::Geu, Value::Imm(2)) => format!("not ({x} < {y} or {x} > {y})"),
            _ => return None,
        };
        Some(test)
    }

    pub(crate) fn lasts(&mut self, o: &Op) -> bool {
        if let Op::Bin { op, dst, a, b } = *o
            && (op, Some(dst), a, b)
                == (BinOp::And, self.into, Value::Reg(self.code), Value::Imm(1))
        {
            self.bit = self.into;
            return true;
        }
        !(o.writes().iter()).any(|&w| w == self.code || Some(w) == self.bit)
    }
}

pub(crate) fn negate(test: &str) -> String {
    let inner = test.strip_prefix("not (").and_then(|t| t.strip_suffix(')'));
    let whole = inner.is_some_and(|t| {
        t.chars()
            .try_fold(0i32, |depth, c| match c {
                '(' => Some(depth + 1),
                ')' => (depth > 0).then(|| depth - 1),
                _ => Some(depth),
            })
            .is_some()
    });
    match inner {
        Some(t) if whole => t.to_string(),
        _ => format!("not ({test})"),
    }
}

pub(crate) fn if_then(test: &str, limit: usize) -> Vec<String> {
    if 16 + "if  then".len() + test.len() <= limit {
        return vec![format!("if {test} then")];
    }
    let mut lines = vec!["if".to_string()];
    lines.extend(hang(test, 20, limit).into_iter().map(|l| format!("\t{l}")));
    lines.push("then".to_string());
    lines
}

pub(crate) fn hang(test: &str, column: usize, limit: usize) -> Vec<String> {
    let both = test.find(" and ");
    if both.is_none() && column + test.len() <= limit {
        return vec![test.to_string()];
    }
    if let Some(inner) = test.strip_prefix("not (").and_then(|t| t.strip_suffix(')')) {
        let inner = hang(inner, column + 4, limit);
        let mut lines = vec!["not (".to_string()];
        lines.extend(inner.into_iter().map(|l| format!("\t{l}")));
        lines.push(")".to_string());
        return lines;
    }
    match both.or_else(|| comparison(test)) {
        Some(at) => vec![test[..at].to_string(), test[at + 1..].to_string()],
        None => vec![test.to_string()],
    }
}

impl Emitter {
    pub(crate) fn cond(&mut self, c: Cond, a: Value, b: Value) -> String {
        if let Some(test) = self.compare.as_ref().and_then(|f| f.test(c, a, b)) {
            return test;
        }
        match c {
            Cond::Eq => format!("{} == {}", self.value(a), self.value(b)),
            Cond::Ne => format!("{} ~= {}", self.value(a), self.value(b)),
            Cond::Lt => {
                let (a, b) = (self.signed(a), self.signed(b));
                format!("{} < {b}", left(a))
            }
            Cond::Ge => {
                let (a, b) = (self.signed(a), self.signed(b));
                format!("{} >= {b}", left(a))
            }
            Cond::Ltu => format!("{} < {}", self.value(a), self.value(b)),
            Cond::Geu => format!("{} >= {}", self.value(a), self.value(b)),
            Cond::Gt => {
                let (a, b) = (self.signed(a), self.signed(b));
                format!("{} > {b}", left(a))
            }
            Cond::Le => {
                let (a, b) = (self.signed(a), self.signed(b));
                format!("{} <= {b}", left(a))
            }
            Cond::Gtu => format!("{} > {}", self.value(a), self.value(b)),
            Cond::Leu => format!("{} <= {}", self.value(a), self.value(b)),
        }
    }

    pub(crate) fn fused_compare(
        &mut self,
        o: &Op,
        rest: &[Op],
        term: &Terminator,
        later: &[Reg],
    ) -> Option<Vec<String>> {
        let Op::Float {
            op: FloatOp::Compare,
            bits: bits @ (32 | 64),
            ref dst,
            ref args,
        } = *o
        else {
            return None;
        };
        let [code] = dst[..] else { return None };
        if args.len() != FloatOp::Compare.operands(bits) || !self.temp[code.0 as usize] {
            return None;
        }
        let keep: Vec<Reg> = args
            .iter()
            .filter_map(|v| match v {
                Value::Reg(r) => Some(*r),
                Value::Imm(_) => None,
            })
            .collect();
        let probe = Fused {
            code,
            into: None,
            bit: None,
            x: String::new(),
            y: String::new(),
        };
        let at = only_reader(code, &keep, rest, term, later)?;
        let into = match at.map(|k| &rest[k]) {
            Some(&Op::Bin {
                op: BinOp::And,
                dst: bit,
                a,
                b: Value::Imm(1),
            }) if a == Value::Reg(code) && self.temp[bit.0 as usize] && bit != code => {
                let k = at.unwrap_or_default() + 1;
                let at = only_reader(bit, &keep, &rest[k..], term, later)?;
                let (c, a, b) = branch_test(at, &rest[k..], term)?;
                let probe = Fused {
                    bit: Some(bit),
                    ..probe
                };
                probe.test(c, a, b)?;
                Some(bit)
            }
            _ => {
                let (c, a, b) = branch_test(at, rest, term)?;
                probe.test(c, a, b)?;
                None
            }
        };
        let w = if bits == 64 { 2 } else { 1 };
        let mut lines = Vec::new();
        let names = self.operands(args, w, &mut lines)?;
        self.forget(&[code], &mut lines);
        self.compare = Some(Fused {
            code,
            into,
            bit: None,
            x: names[0].clone(),
            y: names[1].clone(),
        });
        Some(lines)
    }
}

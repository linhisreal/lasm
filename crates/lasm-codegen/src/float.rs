use lasm_ir::{FloatOp, Op, Reg, Value};

use crate::emitter::Emitter;

// Whether a later inline float op reads the one-word result of `op` before anything rewrites
// it; other readers see the word, which is always written at once.
pub(crate) fn reread_later(op: &Op, rest: &[Op], inline: impl Fn(&Op) -> bool) -> bool {
    let Op::Float { bits: 32, dst, .. } = op else {
        return false;
    };
    let [word] = dst[..] else {
        return false;
    };
    for later in rest {
        if let Op::Float { bits: 32, args, .. } = later
            && args.contains(&Value::Reg(word))
            && inline(later)
        {
            return true;
        }
        if later.writes().contains(&word) {
            return false;
        }
    }
    false
}

// The f64 ops that run inline under a control word, given operands without it.
pub(crate) fn controlled_inline(op: FloatOp, args: &[Value]) -> bool {
    let in_range = |words: &[Value]| match *words {
        [Value::Imm(lo), Value::Imm(hi)] => {
            let x = f64::from_bits(u64::from(hi) << 32 | u64::from(lo)).abs();
            (1e-290..=1e299).contains(&x)
        }
        _ => true,
    };
    matches!(
        op,
        FloatOp::Add | FloatOp::Sub | FloatOp::Mul | FloatOp::Div | FloatOp::Sqrt
    ) && args.len() == op.operands(64)
        && args.chunks(2).all(in_range)
}

pub(crate) struct Double {
    pub(crate) words: Vec<Reg>,
    pub(crate) name: String,
    pub(crate) dirty: bool,
}

// Temps stay under 150 locals a block, which leaves room for these under Luau's 200.
pub(crate) const MAX_DOUBLES: usize = 24;

#[derive(Clone, Copy)]
pub(crate) enum Leaves {
    No,
    Turn,
    Block,
}

impl Emitter {
    fn encode(&mut self, d: usize) -> Vec<String> {
        self.uses.doubles = true;
        let (name, words) = (self.doubles[d].name.clone(), self.doubles[d].words.clone());
        self.doubles[d].dirty = false;
        let lo = self.reg(words[0]);
        let hi = self.reg(words[1]);
        self.uses.words = true;
        vec![format!("{lo}, {hi} = words({name})")]
    }

    // Writes back the words an op is about to see, and forgets doubles whose words it changes.
    pub(crate) fn settle(&mut self, reads: &[Reg], writes: &[Reg], leaves: Leaves) -> Vec<String> {
        let mut lines = Vec::new();
        for d in 0..self.doubles.len() {
            let words = &self.doubles[d].words;
            let touched = words
                .iter()
                .any(|w| reads.contains(w) || writes.contains(w));
            let ends = match leaves {
                Leaves::No => false,
                Leaves::Turn => !self.carried.iter().any(|c| &c.0 == words),
                Leaves::Block => true,
            };
            if self.doubles[d].dirty && (ends || touched) {
                lines.extend(self.encode(d));
            }
        }
        self.doubles
            .retain(|d| !d.words.iter().any(|w| writes.contains(w)));
        lines
    }

    // The pair xmm0_0, xmm0_1 as a double is xmm0.
    pub(crate) fn double_of(&self, word: Reg) -> String {
        match self
            .slots
            .get(word.0 as usize)
            .and_then(|n| n.strip_suffix("_0"))
        {
            Some(name) => name.to_string(),
            None => format!("d{}", word.0),
        }
    }

    fn double_name(&mut self, slot: Reg) -> Option<(String, bool)> {
        let name = self.double_of(slot);
        if self.double_names.contains(&name) {
            return Some((name, false));
        }
        if self.double_names.len() >= MAX_DOUBLES {
            return None;
        }
        self.double_names.push(name.clone());
        Some((name, true))
    }

    // An operand as a double: a cached one, a literal, or words decoded into a new cached local.
    fn operand(&mut self, words: &[Value], lines: &mut Vec<String>) -> Option<String> {
        let regs: Vec<Reg> = words
            .iter()
            .filter_map(|w| match w {
                Value::Reg(r) => Some(*r),
                Value::Imm(_) => None,
            })
            .collect();
        if regs.len() == words.len() {
            if let Some(d) = self.doubles.iter().find(|d| d.words == regs) {
                return Some(d.name.clone());
            }
            for line in self.settle(&regs, &[], Leaves::No) {
                lines.push(line);
            }
            self.doubles
                .retain(|d| !d.words.iter().any(|w| regs.contains(w)));
            let (name, new) = self.double_name(regs[0])?;
            self.uses.doubles = true;
            let local = if new { "local " } else { "" };
            if let [lo, hi] = regs[..] {
                let (lo, hi) = (self.reg(lo), self.reg(hi));
                self.uses.f64 = true;
                lines.push(format!("{local}{name} = f64({lo}, {hi})"));
            } else {
                let w = self.reg(regs[0]);
                lines.push(format!("buffer.writeu32(fb, 0, {w})"));
                lines.push(format!("{local}{name} = buffer.readf32(fb, 0)"));
            }
            self.doubles.push(Double {
                words: regs,
                name: name.clone(),
                dirty: false,
            });
            return Some(name);
        }
        let x = match *words {
            [Value::Imm(lo), Value::Imm(hi)] => f64::from_bits(u64::from(hi) << 32 | u64::from(lo)),
            [Value::Imm(w)] => f64::from(f32::from_bits(w)),
            _ => return None,
        };
        x.is_finite().then(|| format!("{x:?}"))
    }

    // Each rounds once in a double, then to f32; a NaN result takes the runtime's x86 NaN rules.
    pub(crate) fn inline_float(&mut self, o: &Op) -> Option<Vec<String>> {
        let Op::Float {
            op,
            bits,
            ref dst,
            ref args,
        } = *o
        else {
            return None;
        };
        if bits == 64 && args.len() == op.operands(bits) + 1 && dst.len() == 3 {
            return self.inline_controlled(op, dst, args);
        }
        if (bits != 64 && bits != 32) || args.len() != op.operands(bits) {
            return None;
        }
        let w = if bits == 64 { 2 } else { 1 };
        match op {
            FloatOp::Add | FloatOp::Sub | FloatOp::Mul | FloatOp::Div | FloatOp::Sqrt
                if self.words_out(dst, w) =>
            {
                self.inline_arith(op, bits, dst, args)
            }
            FloatOp::Min | FloatOp::Max if self.words_out(dst, w) => {
                self.inline_pick(op == FloatOp::Min, bits, dst, args)
            }
            FloatOp::Fma if self.words_out(dst, w) => self.inline_fma(bits, dst, args),
            FloatOp::Compare if dst.len() == 1 => self.inline_compare(bits, dst[0], args),
            FloatOp::FromInt if self.words_out(dst, w) => self.inline_from_int(bits, dst, args),
            FloatOp::Truncate if dst.len() == 2 => self.inline_truncate(bits, dst, args),
            FloatOp::Widen if bits == 32 && self.words_out(dst, 2) => {
                self.inline_convert(bits, dst, args)
            }
            FloatOp::Narrow if bits == 64 && self.words_out(dst, 1) => {
                self.inline_convert(bits, dst, args)
            }
            _ => None,
        }
    }

    // Whether `inline_float` takes a 32-bit op without a control word.
    pub(crate) fn inlinable(&self, o: &Op) -> bool {
        let Op::Float {
            op,
            bits: 32,
            ref dst,
            ref args,
        } = *o
        else {
            return false;
        };
        if args.len() != op.operands(32) {
            return false;
        }
        match op {
            FloatOp::Add
            | FloatOp::Sub
            | FloatOp::Mul
            | FloatOp::Div
            | FloatOp::Sqrt
            | FloatOp::Min
            | FloatOp::Max
            | FloatOp::Fma
            | FloatOp::FromInt => self.words_out(dst, 1),
            FloatOp::Widen => self.words_out(dst, 2),
            FloatOp::Compare => dst.len() == 1,
            FloatOp::Truncate => dst.len() == 2,
            _ => false,
        }
    }

    pub(crate) fn words_out(&self, dst: &[Reg], w: usize) -> bool {
        dst.len() == w && dst.iter().all(|r| !self.temp[r.0 as usize])
    }

    // Checks every operand before touching the cache, so a refusal leaves nothing half done.
    pub(crate) fn operands(
        &mut self,
        args: &[Value],
        w: usize,
        lines: &mut Vec<String>,
    ) -> Option<Vec<String>> {
        let usable = |words: &[Value]| match *words {
            [Value::Imm(lo), Value::Imm(hi)] => {
                f64::from_bits(u64::from(hi) << 32 | u64::from(lo)).is_finite()
            }
            [Value::Imm(w)] => f32::from_bits(w).is_finite(),
            _ => words.iter().all(|v| matches!(v, Value::Reg(_))),
        };
        let named = |slot: &Value| matches!(slot, Value::Reg(r) if self.double_names.contains(&self.double_of(*r)));
        let need = args.chunks(w).filter(|c| !named(&c[0])).count() + 2;
        if !args.chunks(w).all(usable) || self.double_names.len() + need > MAX_DOUBLES {
            return None;
        }
        args.chunks(w)
            .map(|words| self.operand(words, lines))
            .collect()
    }

    fn local_once(&mut self, name: &str) -> String {
        if self.double_names.iter().any(|n| n == name) {
            return name.to_string();
        }
        self.double_names.push(name.to_string());
        format!("local {name}")
    }

    fn fx(&mut self) -> String {
        self.local_once("fx")
    }

    // Keeps an f64 result in `fx` as the cached double of `dst`; its words are written later.
    fn keep(&mut self, dst: &[Reg], lines: &mut Vec<String>) {
        let Some((name, new)) = self.double_name(dst[0]) else {
            unreachable!("operands reserved room for the result")
        };
        let local = if new { "local " } else { "" };
        lines.push(format!("{local}{name} = fx"));
        self.doubles.push(Double {
            words: dst.to_vec(),
            name,
            dirty: true,
        });
    }

    pub(crate) fn forget(&mut self, dst: &[Reg], lines: &mut Vec<String>) {
        self.doubles.retain(|d| d.words != dst);
        lines.extend(self.settle(&[], dst, Leaves::No));
    }

    fn inline_arith(
        &mut self,
        op: FloatOp,
        bits: u8,
        dst: &[Reg],
        args: &[Value],
    ) -> Option<Vec<String>> {
        self.uses.doubles = true;
        let w = if bits == 64 { 2 } else { 1 };
        let mut lines = Vec::new();
        let names = self.operands(args, w, &mut lines)?;
        self.uses.float = true;
        let fx = self.fx();
        let fallback = self.dirty_args(args);
        self.forget(dst, &mut lines);
        let symbol = match op {
            FloatOp::Add => "+",
            FloatOp::Sub => "-",
            FloatOp::Mul => "*",
            _ => "/",
        };
        lines.push(match names.as_slice() {
            [a] => format!("{fx} = math.sqrt({a})"),
            [a, b] => format!("{fx} = {a} {symbol} {b}"),
            _ => unreachable!("one or two operands"),
        });
        let function = format!("fp.{}{bits}", self.float_name(op));
        self.nan_check(&function, fallback, dst, args, &mut lines);
        Some(lines)
    }

    // With default rounding and operands and result far from subnormal and overflow, FTZ and DAZ
    // change nothing and only inexact can be raised, which an exact error term shows.
    fn inline_controlled(
        &mut self,
        op: FloatOp,
        dst: &[Reg],
        args: &[Value],
    ) -> Option<Vec<String>> {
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
        self.uses.float = true;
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
        let function = format!("fp.{}64", self.float_name(op));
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

    // a*b+c rounds once. In f64 that is s + u, the double sum of the product, its exact error
    // and c, when s and u hold that sum exactly; in f32 it is the double sum when that is exact.
    // Anything else, or operands near subnormal or overflow, calls `fp`.
    fn inline_fma(&mut self, bits: u8, dst: &[Reg], args: &[Value]) -> Option<Vec<String>> {
        let w = if bits == 64 { 2 } else { 1 };
        let (&Value::Imm(neg), terms) = args.split_last()? else {
            return None;
        };
        self.uses.doubles = true;
        let mut lines = Vec::new();
        let names = self.operands(terms, w, &mut lines)?;
        if names
            .iter()
            .any(|n| n.parse::<f64>().is_ok_and(|v| v.abs() > 1e299))
        {
            return None;
        }
        self.uses.float = true;
        let fx = self.fx();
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
            let mut operands: Vec<&str> = Vec::new();
            for v in [a.as_str(), b, c] {
                if v.parse::<f64>().is_err() && !operands.contains(&v) {
                    operands.push(v);
                }
            }
            let checks: Vec<String> = operands
                .into_iter()
                .map(|v| format!("math.abs({v}) <= 1e299"))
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

    // f32 to f64 is exact and f64 to f32 rounds to nearest in `writef32`; NaNs keep x86's payload rules.
    fn inline_convert(&mut self, bits: u8, dst: &[Reg], args: &[Value]) -> Option<Vec<String>> {
        self.uses.doubles = true;
        let mut lines = Vec::new();
        let names = self.operands(args, args.len(), &mut lines)?;
        self.uses.float = true;
        let fx = self.fx();
        let fallback = self.dirty_args(args);
        self.forget(dst, &mut lines);
        lines.push(format!("{fx} = {}", names[0]));
        let function = if bits == 64 {
            "fp.narrow64"
        } else {
            "fp.widen32"
        };
        self.nan_check(function, fallback, dst, args, &mut lines);
        Some(lines)
    }

    // Writes back the cached doubles the runtime call on the NaN path reads as words.
    fn dirty_args(&mut self, args: &[Value]) -> Vec<String> {
        let mut fallback = Vec::new();
        for d in 0..self.doubles.len() {
            let words = self.doubles[d].words.clone();
            let read = args
                .iter()
                .any(|a| matches!(a, Value::Reg(r) if words.contains(r)));
            if self.doubles[d].dirty && read {
                fallback.extend(self.encode(d));
                self.doubles[d].dirty = true;
            }
        }
        fallback
    }

    // A NaN in `fx` goes to the runtime for x86's NaN rules; the result lands in `dst` either way.
    fn nan_check(
        &mut self,
        function: &str,
        fallback: Vec<String>,
        dst: &[Reg],
        args: &[Value],
        lines: &mut Vec<String>,
    ) {
        self.fall_back("fx ~= fx", function, fallback, dst, args, lines);
    }

    // Calls `function` for the result when `condition` holds, else rounds `fx` into the words.
    fn fall_back(
        &mut self,
        condition: &str,
        function: &str,
        mut fallback: Vec<String>,
        dst: &[Reg],
        args: &[Value],
        lines: &mut Vec<String>,
    ) {
        let saved = self.limit;
        self.limit -= 4;
        let call = self.call(dst, function, args);
        self.limit = saved;
        fallback.extend(call.split("\n\t\t\t\t").map(str::to_string));
        let words: Vec<String> = dst.iter().map(|&r| self.reg(r)).collect();
        let mut rounded = Vec::new();
        if let [lo, hi] = &words[..] {
            self.uses.f64 = true;
            fallback.push(format!("fx = f64({lo}, {hi})"));
        } else {
            fallback.push(format!("buffer.writeu32(fb, 0, {})", words[0]));
            fallback.push("fx = buffer.readf32(fb, 0)".to_string());
            rounded = self.round32(&words[0]);
            if self.reread {
                rounded.push("fx = buffer.readf32(fb, 0)".to_string());
            }
        }
        lines.push(format!("if {condition} then"));
        lines.extend(fallback.into_iter().map(|l| format!("\t{l}")));
        if !rounded.is_empty() {
            lines.push("else".to_string());
            lines.extend(rounded.into_iter().map(|l| format!("\t{l}")));
        }
        lines.push("end".to_string());
        if dst.len() == 2 {
            self.keep(dst, lines);
        } else if self.reread && self.double_names.len() < MAX_DOUBLES {
            self.keep(dst, lines);
            if let Some(d) = self.doubles.last_mut() {
                d.dirty = false;
            }
        }
    }

    fn round32(&mut self, word: &str) -> Vec<String> {
        self.uses.doubles = true;
        vec![
            "buffer.writef32(fb, 0, fx)".to_string(),
            format!("{word} = buffer.readu32(fb, 0)"),
        ]
    }

    // minsd/maxsd give the second operand unless the first is strictly smaller or larger: NaN, ±0.
    fn inline_pick(
        &mut self,
        min: bool,
        bits: u8,
        dst: &[Reg],
        args: &[Value],
    ) -> Option<Vec<String>> {
        let w = if bits == 64 { 2 } else { 1 };
        let mut lines = Vec::new();
        let names = self.operands(args, w, &mut lines)?;
        let fx = self.fx();
        self.forget(dst, &mut lines);
        let (a, b) = (&names[0], &names[1]);
        let test = if min {
            format!("{a} < {b}")
        } else {
            format!("{a} > {b}")
        };
        if bits == 64 {
            lines.push(format!("{fx} = {b}"));
            lines.push(format!("if {test} then"));
            lines.push(format!("\tfx = {a}"));
            lines.push("end".to_string());
            self.keep(dst, &mut lines);
        } else {
            let (aw, bw, word) = (self.value(args[0]), self.value(args[1]), self.reg(dst[0]));
            lines.push(format!("{fx} = {bw}"));
            lines.push(format!("if {test} then"));
            lines.push(format!("\tfx = {aw}"));
            lines.push("end".to_string());
            lines.push(format!("{word} = fx"));
        }
        Some(lines)
    }

    fn inline_compare(&mut self, bits: u8, dst: Reg, args: &[Value]) -> Option<Vec<String>> {
        let w = if bits == 64 { 2 } else { 1 };
        let mut lines = Vec::new();
        let names = self.operands(args, w, &mut lines)?;
        let fx = self.fx();
        self.forget(&[dst], &mut lines);
        let (a, b) = (&names[0], &names[1]);
        lines.push(format!("{fx} = 3"));
        lines.push(format!("if {a} < {b} then"));
        lines.push("\tfx = 1".to_string());
        lines.push(format!("elseif {a} > {b} then"));
        lines.push("\tfx = 0".to_string());
        lines.push(format!("elseif {a} == {b} then"));
        lines.push("\tfx = 2".to_string());
        lines.push("end".to_string());
        let dst = self.dst(dst);
        lines.push(format!("{dst} = fx"));
        Some(lines)
    }

    // A signed high word times 2^32 is exact, so adding the low word rounds once, as cvtsi2sd does.
    fn inline_from_int(&mut self, bits: u8, dst: &[Reg], args: &[Value]) -> Option<Vec<String>> {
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

    // NaN and out-of-range values give the width's minimum, which the same split turns into words.
    fn inline_truncate(&mut self, bits: u8, dst: &[Reg], args: &[Value]) -> Option<Vec<String>> {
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
        self.uses.modulo = true;
        let lo = self.dst(dst[0]);
        lines.push(format!("{lo} = fx % M"));
        let hi = self.dst(dst[1]);
        if hi != "local _" {
            let value = if high == "2147483648" {
                "0"
            } else {
                "(fx // 4294967296) % M"
            };
            lines.push(format!("{hi} = {value}"));
        }
        Some(lines)
    }

    pub(crate) fn float_name(&self, op: FloatOp) -> &'static str {
        match op {
            FloatOp::Add => "add",
            FloatOp::Sub => "sub",
            FloatOp::Mul => "mul",
            FloatOp::Div => "div",
            FloatOp::Min => "min",
            FloatOp::Max => "max",
            FloatOp::Sqrt => "sqrt",
            FloatOp::Compare => "compare",
            FloatOp::FromInt => "fromInt",
            FloatOp::Truncate => "truncate",
            FloatOp::Round => "round",
            FloatOp::Integral => "integral",
            FloatOp::Widen => "widen",
            FloatOp::Narrow => "narrow",
            FloatOp::Fma => "fma",
            FloatOp::Recip => "rcp",
            FloatOp::RecipSqrt => "rsqrt",
        }
    }
}

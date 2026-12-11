mod controlled;
mod convert;
mod flushed;
mod fma;

use lasm_ir::{FloatOp, Op, Reg, Value};

use crate::emitter::Emitter;
use crate::names::{Helper, float_name};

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

pub(crate) fn controlled_inline(op: FloatOp, args: &[Value]) -> bool {
    let in_range = |words: &[Value]| match *words {
        [Value::Imm(lo), Value::Imm(hi)] => {
            let x = f64::from_bits(u64::from(hi) << 32 | u64::from(lo)).abs();
            (1e-250..=1e299).contains(&x)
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

// One comparison finds both a NaN and what is too small for a normal f32.
pub(crate) const TINY: &str = "not (fx * fx > 1.4e-76) and fx ~= 0";

fn nonzero(names: &[&String]) -> Option<String> {
    let constants = names.iter().filter_map(|n| n.parse::<f64>().ok());
    if constants.into_iter().any(|x| x == 0.0) {
        return None;
    }
    let unknown = names.iter().filter(|n| n.parse::<f64>().is_err());
    let tests: Vec<String> = unknown.map(|n| format!("{n} ~= 0")).collect();
    Some(tests.join(" and "))
}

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

    pub(crate) fn double_of(&self, word: Reg) -> String {
        match self
            .slots
            .get(word.0 as usize)
            .and_then(|n| n.strip_suffix("_0"))
        {
            Some(name) => name.to_string(),
            // On ARM some of these are registers.
            None if self.slots.contains(&format!("d{}_0", word.0)) => format!("fd{}", word.0),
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

    pub(crate) fn inline_float(&mut self, o: &Op) -> Option<Vec<String>> {
        // Each rounds once in a double, then to f32; a NaN result takes the runtime's x86 NaN rules.
        let Op::Float {
            op,
            bits,
            ref dst,
            ref args,
        } = *o
        else {
            return None;
        };
        if self.debug {
            return None;
        }
        if bits == 64 && args.len() == op.operands(bits) + 1 && dst.len() == 3 {
            return self.inline_controlled(op, dst, args);
        }
        if flushed::flushes(o) {
            return self.inline_flushed(op, dst, args);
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

    pub(crate) fn inlinable(&self, o: &Op) -> bool {
        if self.debug {
            return false;
        }
        let Op::Float {
            op,
            bits: 32,
            ref dst,
            ref args,
        } = *o
        else {
            return false;
        };
        if flushed::flushes(o) {
            return match op {
                FloatOp::Compare => dst.len() == 1,
                _ => flushed::inlines(op) && self.words_out(dst, 1),
            };
        }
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
        // `x` and `-x` have one low word, which names the local.
        let clashes = |i: usize| {
            let (before, now) = (args[..i * w].chunks(w), &args[i * w..(i + 1) * w]);
            before.into_iter().any(|c| c[0] == now[0] && c != now)
        };
        // Every operand is checked before the cache is touched, so a refusal leaves nothing half done.
        let count = args.len() / w;
        let clashing = (0..count).filter(|&i| clashes(i)).count();
        let need = args.chunks(w).filter(|c| !named(&c[0])).count() + clashing + 2;
        if !args.chunks(w).all(usable) || self.double_names.len() + need > MAX_DOUBLES {
            return None;
        }
        (args.chunks(w).enumerate())
            .map(|(i, words)| match *words {
                [Value::Reg(lo), Value::Reg(hi)] if clashes(i) => {
                    Some(self.second(lo, hi, i, lines))
                }
                _ => self.operand(words, lines),
            })
            .collect()
    }

    fn second(&mut self, lo: Reg, hi: Reg, place: usize, lines: &mut Vec<String>) -> String {
        lines.extend(self.settle(&[lo, hi], &[], Leaves::No));
        let name = format!("{}{}", self.double_of(lo), ["a", "b", "c"][place]);
        let local = self.local_once(&name);
        let (lo, hi) = (self.reg(lo), self.reg(hi));
        lines.push(format!("{local} = f64({lo}, {hi})"));
        name
    }

    pub(crate) fn local_once(&mut self, name: &str) -> String {
        if self.double_names.iter().any(|n| n == name) {
            return name.to_string();
        }
        self.double_names.push(name.to_string());
        format!("local {name}")
    }

    pub(crate) fn fx(&mut self) -> String {
        self.local_once("fx")
    }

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
        self.uses.add(Helper::Float);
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
        // Roblox's servers make a subnormal result 0, so a 0 that can't be right goes to the runtime.
        let gone = match (op, names.as_slice()) {
            _ if bits == 32 => Some(TINY.to_string()),
            (FloatOp::Add, [a, b]) => Some(match b.strip_prefix('-') {
                Some(b) => format!("{a} ~= {b}"),
                None => format!("{a} ~= -{b}"),
            }),
            (FloatOp::Sub, [a, b]) => Some(format!("{a} ~= {b}")),
            (FloatOp::Mul, [a, b]) if a != b => nonzero(&[a, b]),
            (FloatOp::Mul | FloatOp::Div, [a, _]) => nonzero(&[a]),
            _ => None,
        };
        let function = format!("fp.{}{bits}", float_name(op));
        self.check(gone, &function, fallback, dst, args, &mut lines);
        Some(lines)
    }

    pub(crate) fn dirty_args(&mut self, args: &[Value]) -> Vec<String> {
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

    fn check(
        &mut self,
        gone: Option<String>,
        function: &str,
        fallback: Vec<String>,
        dst: &[Reg],
        args: &[Value],
        lines: &mut Vec<String>,
    ) {
        // A NaN in `fx` goes to the runtime for x86's NaN rules; the result lands in `dst` either way.
        let condition = match gone {
            Some(gone) if gone.is_empty() => "fx == 0 or fx ~= fx".to_string(),
            Some(gone) if dst.len() == 2 => format!("fx == 0 and {gone} or fx ~= fx"),
            Some(gone) => gone,
            None => "fx ~= fx".to_string(),
        };
        self.fall_back(&condition, function, fallback, dst, args, lines);
    }

    pub(crate) fn fall_back(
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
        // minsd/maxsd give the second operand unless the first is strictly smaller or larger: NaN, ±0.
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
}

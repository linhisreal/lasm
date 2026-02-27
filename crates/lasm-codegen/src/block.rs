use std::fmt::Write;

use lasm_ir::{Addr, BinOp, Block, Op, Reg, SimdOp, Source, Terminator, Value, WideOp};

use crate::branch::{comparison, negate};
use crate::emitter::Emitter;
use crate::float::{Double, Leaves, reread_later};
use crate::loops::{LOOP_BUDGET, counted, indent, loops};
use crate::memory::{step, stored_later};
use crate::{addr, escape};

// Splits an if-expression assignment over lines the way StyLua does past `limit` columns.
pub(crate) fn wrap_if(line: String, limit: usize) -> String {
    if 16 + line.len() <= limit {
        return line;
    }
    match line.split_once(" then ") {
        Some((test, rest)) if test.contains(" = if ") => {
            let (then, otherwise) = rest.split_once(" else ").expect("if has an else");
            let test = match comparison(test) {
                Some(at) if 16 + test.len() + " then".len() > limit => {
                    format!("{}\n\t\t\t\t\t\t{}", &test[..at], &test[at + 1..])
                }
                _ => test.to_string(),
            };
            format!("{test}\n\t\t\t\t\tthen {then}\n\t\t\t\t\telse {otherwise}")
        }
        _ => line,
    }
}

// An instruction that became one line of code is commented at its end; any other gets its full
// comment, address and note included, on a line of its own.
fn place(out: &mut String, pending: Option<(usize, String, String)>) {
    let Some((at, full, short)) = pending else {
        return;
    };
    let body = &out[at..];
    if body.matches('\n').count() == 1 && !body.contains("--") {
        out.insert_str(out.len() - 1, &format!(" -- {short}"));
    } else {
        out.insert_str(at, &format!("\t\t\t\t-- {full}\n"));
    }
}

// A branch right after a codeless instruction carries that instruction's test, so its comment
// goes at the end of the branch's first line.
fn closing(
    out: &mut String,
    pending: &mut Option<(usize, String, String)>,
    quiet: &mut Option<(usize, String, String)>,
    slot: (Addr, Addr),
) -> String {
    if quiet.is_none() || slot.0 + 4 != slot.1 || pending.as_ref().is_none_or(|p| p.0 != out.len())
    {
        return String::new();
    }
    place(out, pending.take());
    quiet
        .take()
        .map(|(_, _, short)| format!(" -- {short}"))
        .unwrap_or_default()
}

// The first block both sides of a branch reach by plain jumps, where an if/else meets again.
fn join(members: &[&Block], target: Addr, fallthrough: Addr) -> Option<Addr> {
    let straight = |mut x: Addr| {
        let mut path = Vec::new();
        while x != members[0].addr && !path.contains(&x) {
            let Some(b) = members.iter().find(|b| b.addr == x) else {
                break;
            };
            path.push(x);
            match b.term {
                Terminator::Jump(n) | Terminator::Next(n) => x = n,
                _ => break,
            }
        }
        path
    };
    let taken = straight(target);
    straight(fallthrough)
        .into_iter()
        .find(|x| taken.contains(x))
}

impl Emitter {
    // jalr clears bit 0 of the target, so `jalr x0, 1(t0)` lands on t0.
    fn jump_target(&mut self, base: Reg, offset: i32) -> String {
        let base = self.reg(base);
        let sum = match offset {
            0 => base,
            o if o < 0 => format!("{base} - {}", o.unsigned_abs()),
            o => format!("{base} + {o}"),
        };
        format!("bit32.band({sum}, 4294967294) :: number")
    }

    fn op(&mut self, o: &Op) -> String {
        match *o {
            Op::Mov { dst, src } => {
                let dst = self.dst(dst);
                format!("{dst} = {}", self.value(src))
            }
            Op::Bin {
                op: op @ (BinOp::Mulh | BinOp::Mulhu | BinOp::Mulhsu),
                dst,
                a,
                b,
            } => self.mul_high(op, dst, a, b),
            Op::Bin {
                op: BinOp::Mul,
                dst,
                a,
                b,
            } if !matches!((a, b), (_, Value::Imm(c)) | (Value::Imm(c), _) if c < 1 << 21) => {
                let dst = self.dst(dst);
                let line = match (a, b) {
                    (other, Value::Imm(c)) | (Value::Imm(c), other) => {
                        let (x, low, high) = (self.value(other), c % 65536, c / 65536);
                        if low == 0 {
                            format!("{dst} = {x} * {high} % 65536 * 65536")
                        } else {
                            format!("{dst} = ({x} * {low} + {x} * {high} % 65536 * 65536) % M")
                        }
                    }
                    _ => {
                        let (x, y) = (self.value(a), self.value(b));
                        format!(
                            "{dst} = ({x} % 65536 * {y} + {x} // 65536 * {y} % 65536 * 65536) % M"
                        )
                    }
                };
                if 16 + line.len() <= self.limit {
                    self.uses.modulo |= line.contains("% M");
                    return line;
                }
                if matches!((a, b), (Value::Imm(_), _) | (_, Value::Imm(_))) {
                    return format!("{dst} = {}", self.int32("mul", a, b));
                }
                self.uses.modulo = true;
                let (x, y) = (self.value(a), self.value(b));
                let (declare, name) = match dst.strip_prefix("local ") {
                    Some("_") => return String::new(),
                    Some(name) => (format!("local {name}: number\n\t\t\t\t"), name),
                    None => (String::new(), dst.as_str()),
                };
                format!(
                    "{declare}do\n\t\t\t\t\tlocal high = {x} // 65536 * {y} % 65536\n\t\t\t\t\t\
                     {name} = ({x} % 65536 * {y} + high * 65536) % M\n\t\t\t\tend"
                )
            }
            Op::Bin { op, dst, a, b } => {
                let dst = self.dst(dst);
                wrap_if(format!("{dst} = {}", self.bin(op, a, b)), self.limit)
            }
            Op::Load {
                dst,
                base,
                offset,
                size,
                signed,
            } => {
                let n = dst.0 as usize;
                if self.temp[n] && !self.read[n] {
                    let at = self.address(base, offset, size, self.store_ahead);
                    let checks = at.starts_with("at(") || at.starts_with("atStore(");
                    return if checks { at } else { String::new() };
                }
                self.uses.mem = true;
                let read = match (size, signed) {
                    (1, false) => "readu8",
                    (1, true) => "readi8",
                    (2, false) => "readu16",
                    (2, true) => "readi16",
                    _ => "readu32",
                };
                let load = format!(
                    "buffer.{read}(m, {}) :: number",
                    self.address(base, offset, size, self.store_ahead)
                );
                let dst = self.dst(dst);
                if signed {
                    self.uses.modulo = true;
                    format!("{dst} = {load} % M")
                } else {
                    format!("{dst} = {load}")
                }
            }
            Op::Store {
                src,
                base,
                offset,
                size,
            } => {
                self.uses.mem = true;
                let (write, mask) = match size {
                    1 => ("writeu8", Some(0xFF)),
                    2 => ("writeu16", Some(0xFFFF)),
                    _ => ("writeu32", None),
                };
                // buffer.writeu8 and writeu16 keep only the low bits themselves.
                let v = match (src, mask) {
                    (Value::Imm(i), Some(mask)) => (i & mask).to_string(),
                    _ => self.value(src),
                };
                format!(
                    "buffer.{write}(m, {}, {v})",
                    self.address(base, offset, size, true)
                )
            }
            Op::Syscall {
                ref reads,
                ref writes,
            } => {
                self.uses.sys = true;
                let mut lines = Vec::new();
                for r in reads.iter().filter(|r| self.local[r.0 as usize]) {
                    self.uses.regs = true;
                    lines.push(format!("r[{}] = {}", r.0, self.names[r.0 as usize]));
                }
                lines.push("if not sys() then\n\t\t\t\t\treturn nil\n\t\t\t\tend".to_string());
                for r in writes.iter().filter(|r| self.local[r.0 as usize]) {
                    lines.push(format!("{} = r[{}]", self.names[r.0 as usize], r.0));
                }
                lines.join("\n\t\t\t\t")
            }
            Op::Set { dst, cond, a, b } => {
                let test = self.cond(cond, a, b);
                wrap_if(
                    format!("{} = if {test} then 1 else 0", self.dst(dst)),
                    self.limit,
                )
            }
            Op::Select {
                dst,
                cond,
                a,
                b,
                then,
                otherwise,
            } => {
                let test = self.cond(cond, a, b);
                let (then, otherwise) = (self.value(then), self.value(otherwise));
                let line = format!("{} = if {test} then {then} else {otherwise}", self.dst(dst));
                wrap_if(line, self.limit)
            }
            Op::Wide {
                op,
                ref dst,
                ref args,
            } => {
                self.uses.int64 = true;
                let name = match op {
                    WideOp::DivU => "divu",
                    WideOp::DivS => "divs",
                    WideOp::Shl => "shl",
                    WideOp::Shr => "shr",
                    WideOp::Sar => "sar",
                    WideOp::Rol => "rol",
                    WideOp::Ror => "ror",
                };
                self.call(dst, &format!("i64.{name}"), args)
            }
            Op::Float {
                op,
                bits,
                ref dst,
                ref args,
            } => {
                self.uses.float = true;
                let name = self.float_name(op);
                self.call(dst, &format!("fp.{name}{bits}"), args)
            }
            Op::Simd {
                op,
                bits,
                ref dst,
                ref args,
            } => {
                self.uses.simd = true;
                let name = match op {
                    SimdOp::Add => "add",
                    SimdOp::Sub => "sub",
                    SimdOp::AddS => "adds",
                    SimdOp::SubS => "subs",
                    SimdOp::AddU => "addu",
                    SimdOp::SubU => "subu",
                    SimdOp::MulLo => "mullo",
                    SimdOp::MulHi => "mulhi",
                    SimdOp::MulHiU => "mulhiu",
                    SimdOp::MulHrs => "mulhrs",
                    SimdOp::MulWide => "mulwide",
                    SimdOp::MulWideS => "mulwides",
                    SimdOp::MaddWd => "maddwd",
                    SimdOp::MaddUbs => "maddubs",
                    SimdOp::Eq => "eq",
                    SimdOp::Gt => "gt",
                    SimdOp::Min => "min",
                    SimdOp::Max => "max",
                    SimdOp::MinU => "minu",
                    SimdOp::MaxU => "maxu",
                    SimdOp::Abs => "abs",
                    SimdOp::Sign => "sign",
                    SimdOp::Avg => "avg",
                    SimdOp::Sad => "sad",
                    SimdOp::Shl => "shl",
                    SimdOp::Shr => "shr",
                    SimdOp::Sar => "sar",
                    SimdOp::ShlV => "shlv",
                    SimdOp::ShrV => "shrv",
                    SimdOp::SarV => "sarv",
                    SimdOp::ShlBytes => "shlbytes",
                    SimdOp::ShrBytes => "shrbytes",
                    SimdOp::PackS => "packs",
                    SimdOp::PackU => "packu",
                    SimdOp::UnpackLo => "unpacklo",
                    SimdOp::UnpackHi => "unpackhi",
                    SimdOp::ShuffleBytes => "shufflebytes",
                    SimdOp::AlignRight => "alignright",
                    SimdOp::ShuffleLow => "shufflelow",
                    SimdOp::ShuffleHigh => "shufflehigh",
                    SimdOp::HAdd => "hadd",
                    SimdOp::HSub => "hsub",
                    SimdOp::HAddS => "hadds",
                    SimdOp::HSubS => "hsubs",
                    SimdOp::MoveMask => "movemask",
                    SimdOp::ExtendS => "extends",
                    SimdOp::ExtendU => "extendu",
                    SimdOp::Blend => "blend",
                    SimdOp::BlendV => "blendv",
                    SimdOp::PermuteV => "permutev",
                    SimdOp::Permute8 => "permute8",
                    SimdOp::Insert => "insert",
                    SimdOp::Extract => "extract",
                    SimdOp::Test => "test",
                    SimdOp::MinPos => "minpos",
                    SimdOp::MpSad => "mpsad",
                    SimdOp::CmpStr => "cmpstr",
                    SimdOp::AesEnc => "aesenc",
                    SimdOp::AesEncLast => "aesenclast",
                    SimdOp::AesDec => "aesdec",
                    SimdOp::AesDecLast => "aesdeclast",
                    SimdOp::AesImc => "aesimc",
                    SimdOp::AesKeyGen => "aeskeygen",
                    SimdOp::ClMul => "clmul",
                    SimdOp::Crc => "crc",
                };
                self.call(dst, &format!("simd.{name}{bits}"), args)
            }
            Op::Clock { ref dst } => {
                self.uses.clock = true;
                self.call(dst, "clock", &[])
            }
            Op::Trap(ref message) => {
                let message = escape(format!("lasm: {message}").as_bytes());
                format!("error(\"{message}\", 0)")
            }
            Op::Exit { cond, a, b, target } => format!(
                "if {} then\n\t\t\t\t\treturn {}\n\t\t\t\tend",
                self.cond(cond, a, b),
                addr(target)
            ),
            Op::Source(_) => String::new(),
        }
    }

    // A jump to a block this function runs itself stays in its loop.
    fn jump(&mut self, t: Addr) -> Vec<String> {
        if !self.inside.contains(&t) {
            vec![format!("return {}", addr(t))]
        } else if self.region {
            self.arms.push(t);
            vec![format!("pc = {}", addr(t)), "continue".to_string()]
        } else {
            vec!["continue".to_string()]
        }
    }

    fn tail(&mut self) -> String {
        self.tail
            .take()
            .map(|c| format!(" -- {c}"))
            .unwrap_or_default()
    }

    fn terminator(&mut self, t: &Terminator) -> Vec<String> {
        let mut lines = match *t {
            Terminator::Jump(target) | Terminator::Next(target) => self.jump(target),
            Terminator::Branch {
                cond,
                a,
                b,
                target,
                fallthrough,
            } => {
                let test = self.cond(cond, a, b);
                let mut lines = vec![format!("if {test} then{}", self.tail())];
                lines.extend(self.jump(target).into_iter().map(|l| format!("\t{l}")));
                lines.push("end".to_string());
                lines.extend(self.jump(fallthrough));
                lines
            }
            Terminator::JumpIndirect {
                base,
                offset,
                link: None,
            } => {
                vec![format!("return {}", self.jump_target(base, offset))]
            }
            Terminator::JumpIndirect {
                base,
                offset,
                link: Some((dst, ret)),
            } => vec![
                format!("local target = {}", self.jump_target(base, offset)),
                format!("{} = {}", self.reg(dst), addr(ret)),
                "return target".to_string(),
            ],
            Terminator::EndOfText => {
                vec!["error(\"lasm: execution ran past the end of .text\", 0)".to_string()]
            }
        };
        if lines.last().is_some_and(|l| l == "continue") {
            lines.pop();
        }
        lines
    }

    fn ops(&mut self, b: &Block, sources: &[Source]) -> String {
        self.read = [false; 256];
        let later = self.later.get(&b.addr).cloned().unwrap_or_default();
        for r in b
            .ops
            .iter()
            .flat_map(Op::reads)
            .chain(b.term.reads())
            .chain(later.iter().copied())
        {
            self.read[r.0 as usize] = true;
        }
        self.checked.clear();
        self.mode = None;
        self.compare = None;
        self.doubles = self
            .carried
            .iter()
            .map(|(words, written)| Double {
                words: words.clone(),
                name: self.double_of(words[0]),
                dirty: *written,
            })
            .collect();
        let mut out = String::new();
        let mut pending: Option<(usize, String, String)> = None;
        let mut quiet: Option<(usize, String, String)> = None;
        let mut slot = (0, 0);
        for (i, o) in b.ops.iter().enumerate() {
            self.store_ahead = self.rodata && stored_later(o, &b.ops[i + 1..]);
            self.reread = reread_later(o, &b.ops[i + 1..], |later| self.inlinable(later));
            let lines = match self.fused_compare(o, &b.ops[i + 1..], &b.term, &later) {
                Some(lines) => Some(lines),
                None => self.inline_float(o),
            };
            if let Some(lines) = lines {
                for line in lines {
                    let _ = writeln!(out, "\t\t\t\t{line}");
                }
                continue;
            }
            let leaves = match *o {
                Op::Exit { target, .. } if self.inside.contains(&target) => Leaves::Turn,
                Op::Exit { .. } | Op::Syscall { .. } | Op::Trap(_) => Leaves::Block,
                _ => Leaves::No,
            };
            for line in self.settle(&o.reads(), &o.writes(), leaves) {
                let _ = writeln!(out, "\t\t\t\t{line}");
            }
            match (o, &self.source) {
                (&Op::Source(i), Some(file)) => {
                    let mut prev = pending.take();
                    if let Some((at, full, _)) = quiet.take() {
                        let len = out.len();
                        out.insert_str(at, &format!("\t\t\t\t-- {full}\n"));
                        if let Some(p) = prev.as_mut() {
                            p.0 += out.len() - len;
                        }
                    }
                    if prev.as_ref().is_some_and(|p| p.0 == out.len()) {
                        quiet = prev;
                    } else {
                        place(&mut out, prev);
                    }
                    let s = &sources[i as usize];
                    slot = (slot.1, s.addr);
                    let at = if s.line == 0 {
                        String::new()
                    } else {
                        format!("{file}:{} ", s.line)
                    };
                    let note = s
                        .note
                        .as_ref()
                        .map(|n| format!("  {n}"))
                        .unwrap_or_default();
                    let full = format!("{} {at} {}{note}", addr(s.addr), s.text);
                    let short = format!("{at} {}", s.text);
                    pending = Some((out.len(), full, short.trim_start().to_string()));
                }
                (Op::Source(_), None) => {}
                (&Op::Exit { cond, a, b, target }, _) if self.inside.contains(&target) => {
                    let tail = closing(&mut out, &mut pending, &mut quiet, slot);
                    let _ = writeln!(out, "\t\t\t\tif {} then{tail}", self.cond(cond, a, b));
                    for line in self.jump(target) {
                        let _ = writeln!(out, "\t\t\t\t\t{line}");
                    }
                    let _ = writeln!(out, "\t\t\t\tend");
                }
                _ => {
                    let bit = self.compare.as_ref().and_then(|f| f.bit);
                    let line = match self.address_sum(o, &b.ops[i + 1..], &b.term, &later) {
                        Some(fused) => {
                            self.fused = Some(fused);
                            String::new()
                        }
                        None if bit.is_some()
                            && o.writes() == bit.into_iter().collect::<Vec<_>>() =>
                        {
                            String::new()
                        }
                        None => {
                            let guard = self.span_guard(o, &b.ops[i + 1..]);
                            guard + &self.op(o)
                        }
                    };
                    let line = match o {
                        Op::Exit { .. } => {
                            let tail = closing(&mut out, &mut pending, &mut quiet, slot);
                            line.replacen('\n', &format!("{tail}\n"), 1)
                        }
                        _ => line,
                    };
                    if !line.is_empty() {
                        let _ = writeln!(out, "\t\t\t\t{line}");
                    }
                }
            }
            let writes = o.writes();
            self.checked.retain_mut(|c| match step(o, c.0) {
                Some(d) => i32::try_from(i64::from(c.1) - d).is_ok_and(|k| {
                    c.1 = k;
                    true
                }),
                None => !writes.contains(&c.0),
            });
            if matches!(self.mode, Some(Value::Reg(r)) if writes.contains(&r)) {
                self.mode = None;
            }
        }
        let closes = pending.as_ref().is_some_and(|p| p.0 == out.len()) && slot.0 + 4 == slot.1;
        place(&mut out, pending);
        match quiet {
            Some((_, _, short)) if closes && matches!(b.term, Terminator::Branch { .. }) => {
                self.tail = Some(short);
            }
            Some((at, full, _)) => out.insert_str(at, &format!("\t\t\t\t-- {full}\n")),
            None => {}
        }
        for line in self.settle(&[], &[], Leaves::Turn) {
            let _ = writeln!(out, "\t\t\t\t{line}");
        }
        out
    }

    // Runs a loop member and the members after it as structured code: a branch whose sides meet
    // again becomes if/else, a jump to the head `continue`, and anything else falls back to `pc`.
    pub(crate) fn walk(
        &mut self,
        members: &[&Block],
        i: usize,
        stop: Option<Addr>,
        seen: &mut Vec<Addr>,
        sources: &[Source],
    ) -> String {
        let b = members[i];
        let mut out = self.ops(b, sources);
        match b.term {
            Terminator::Jump(t) | Terminator::Next(t) => {
                out.push_str(&self.follow(members, t, stop, seen, sources));
            }
            Terminator::Branch {
                cond,
                a,
                b: other,
                target,
                fallthrough,
            } => {
                let test = self.cond(cond, a, other);
                let tail = self.tail();
                let join = join(members, target, fallthrough).filter(|j| !seen.contains(j));
                let outer = (self.declared, self.double_names.clone());
                self.limit -= 4;
                let then = self.follow(members, target, join, seen, sources);
                (self.declared, self.double_names) = outer.clone();
                let otherwise = match join {
                    Some(j) => self.follow(members, fallthrough, Some(j), seen, sources),
                    None => String::new(),
                };
                (self.declared, self.double_names) = outer;
                self.limit += 4;
                let (then, otherwise) = (indent(&then), indent(&otherwise));
                if then.is_empty() {
                    let _ = writeln!(out, "\t\t\t\tif {} then{tail}", negate(&test));
                    out.push_str(&otherwise);
                } else {
                    let _ = writeln!(out, "\t\t\t\tif {test} then{tail}");
                    out.push_str(&then);
                    if !otherwise.is_empty() {
                        out.push_str("\t\t\t\telse\n");
                        out.push_str(&otherwise);
                    }
                }
                out.push_str("\t\t\t\tend\n");
                let next = join.unwrap_or(fallthrough);
                out.push_str(&self.follow(members, next, stop, seen, sources));
            }
            _ => {
                let lines = self.terminator(&b.term);
                out.push_str(&self.finish(lines));
            }
        }
        out
    }

    fn follow(
        &mut self,
        members: &[&Block],
        t: Addr,
        stop: Option<Addr>,
        seen: &mut Vec<Addr>,
        sources: &[Source],
    ) -> String {
        if Some(t) == stop {
            return String::new();
        }
        if t == members[0].addr {
            return "\t\t\t\tcontinue\n".to_string();
        }
        match members.iter().position(|m| m.addr == t) {
            Some(k) if !seen.contains(&t) => {
                seen.push(t);
                self.walk(members, k, stop, seen, sources)
            }
            _ => {
                let lines = self.jump(t);
                self.finish(lines)
            }
        }
    }

    pub(crate) fn body(&mut self, b: &Block, sources: &[Source]) -> String {
        self.fresh_scope();
        let mut out = self.ops(b, sources);
        if !matches!(b.ops.last(), Some(Op::Trap(_))) {
            let lines = self.terminator(&b.term);
            out.push_str(&self.finish(lines));
        }
        out
    }

    // Lines that leave the block, with carried doubles written back before each return.
    fn finish(&mut self, lines: Vec<String>) -> String {
        let mut out = String::new();
        for line in lines {
            let code = line.trim_start();
            if code.starts_with("return ") {
                let dirty: Vec<bool> = self.doubles.iter().map(|d| d.dirty).collect();
                let indent = &line[..line.len() - code.len()];
                for flush in self.settle(&[], &[], Leaves::Block) {
                    let _ = writeln!(out, "\t\t\t\t{indent}{flush}");
                }
                for (d, dirty) in self.doubles.iter_mut().zip(&dirty) {
                    d.dirty = *dirty;
                }
            }
            let _ = writeln!(out, "\t\t\t\t{line}");
        }
        out
    }

    pub(crate) fn block(&mut self, b: &Block, sources: &[Source]) -> String {
        let looped = loops(b);
        self.inside = if looped { vec![b.addr] } else { Vec::new() };
        self.region = false;
        self.limit = if looped { 96 } else { 100 };
        if !looped {
            let out = self.body(b, sources);
            return format!(
                "\t\t\t[{}] = function(): number?\n{out}\t\t\tend,\n",
                addr(b.addr)
            );
        }
        let before = self.preload(&[b]);
        let out = self.body(b, sources);
        let after = self.unload();
        let (body, turn) = counted(&out, 1);
        format!(
            "\t\t\t[{0}] = function(): (number?, number)\n{before}\t\t\t\tfor {turn} = 1, {LOOP_BUDGET} do\n{body}\t\t\t\tend\n{after}\t\t\t\treturn {0}, {LOOP_BUDGET}\n\t\t\tend,\n",
            addr(b.addr)
        )
    }
}

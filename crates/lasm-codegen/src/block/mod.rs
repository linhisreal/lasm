mod op;
mod walk;

use std::fmt::Write;

use lasm_ir::opt::may_trap;
use lasm_ir::{Addr, Block, MAX_SLOTS, Op, Source, Terminator, Value};

use crate::addr;
use crate::branch::{hang, if_then};
use crate::emitter::Emitter;
use crate::float::{Double, Leaves, reread_later};
use crate::loops::{LOOP_BUDGET, counted, loops};
use crate::memory::{step, stored_later};

pub(crate) fn wrap_if(line: String, limit: usize) -> String {
    if 16 + line.len() <= limit {
        return line;
    }
    // instar gives each part of an if-expression a line past `limit` columns.
    match line.split_once(" then ") {
        Some((test, rest)) if test.contains(" = if ") => {
            let (then, otherwise) = rest.split_once(" else ").expect("if has an else");
            let start = if 16 + test.len() + " then".len() <= limit {
                format!("{test} then")
            } else {
                let (head, test) = test.split_once(" = if ").expect("an if");
                let test = hang(test, 24, limit).join("\n\t\t\t\t\t\t");
                format!("{head} = if\n\t\t\t\t\t\t{test}\n\t\t\t\t\tthen")
            };
            format!("{start}\n\t\t\t\t\t\t{then}\n\t\t\t\t\telse\n\t\t\t\t\t\t{otherwise}")
        }
        _ => line,
    }
}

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

fn closing(
    out: &mut String,
    pending: &mut Option<(usize, String, String)>,
    quiet: &mut Option<(usize, String, String)>,
    slot: (Addr, Addr),
) -> String {
    // The branch carries a codeless instruction's test, so its comment goes on the branch.
    if quiet.is_none() || slot.0 != slot.1 || pending.as_ref().is_none_or(|p| p.0 != out.len()) {
        return String::new();
    }
    place(out, pending.take());
    quiet
        .take()
        .map(|(_, _, short)| format!(" -- {short}"))
        .unwrap_or_default()
}

fn own(rest: &[Op]) -> impl Iterator<Item = &Op> {
    rest.iter().take_while(|o| !matches!(o, Op::Source(_)))
}

impl Emitter {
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
                let mut lines = if_then(&test, self.limit);
                lines.last_mut().expect("an if").push_str(&self.tail());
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
        self.read = [false; MAX_SLOTS];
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
        self.spill(b);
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
        let mut end = 0;
        for (i, o) in b.ops.iter().enumerate() {
            self.store_ahead = (self.rodata || self.constants)
                && !self.debug
                && !self.faults
                && stored_later(o, &b.ops[i + 1..]);
            if self.compare.as_ref().is_some_and(|f| f.replaced_by(o)) {
                self.compare = None;
            }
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
                _ if self.faults && may_trap(o) => Leaves::Block,
                _ => Leaves::No,
            };
            for line in self.settle(&o.reads().collect::<Vec<_>>(), o.writes(), leaves) {
                let _ = writeln!(out, "\t\t\t\t{line}");
            }
            if let (true, &Op::Source(i)) = (self.marks, o) {
                let _ = writeln!(out, "\t\t\t\t{}{i}", crate::emitter::MARK);
            }
            let marked = self.debug || self.faults && own(&b.ops[i + 1..]).any(may_trap);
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
                    slot = (end, s.addr);
                    end = s.end;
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
                    if marked {
                        let _ = writeln!(out, "\t\t\t\tpos = {}", addr(s.addr));
                    }
                }
                (&Op::Source(i), None) if marked => {
                    let _ = writeln!(out, "\t\t\t\tpos = {}", addr(sources[i as usize].addr));
                }
                (Op::Source(_), None) => {}
                (&Op::Exit { cond, a, b, target }, _) if self.inside.contains(&target) => {
                    let tail = closing(&mut out, &mut pending, &mut quiet, slot);
                    let test = self.cond(cond, a, b);
                    let _ = writeln!(out, "\t\t\t\t{}{tail}", self.if_line(&test));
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
                        None if bit.is_some_and(|bit| o.writes() == [bit]) => String::new(),
                        None => {
                            let guard = self.span_guard(o, &b.ops[i + 1..]);
                            guard + &self.op(o)
                        }
                    };
                    let line = match o {
                        Op::Exit { .. } => {
                            let tail = closing(&mut out, &mut pending, &mut quiet, slot);
                            // instar moves a comment after a bare `if` to its own line.
                            match line.strip_prefix("if\n") {
                                Some(test) if !tail.is_empty() => {
                                    format!("if\n\t\t\t\t\t{}\n{test}", tail.trim_start())
                                }
                                _ => line.replacen('\n', &format!("{tail}\n"), 1),
                            }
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
        let closes = pending.as_ref().is_some_and(|p| p.0 == out.len()) && slot.0 == slot.1;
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

    pub(crate) fn body(&mut self, b: &Block, sources: &[Source]) -> String {
        self.fresh_scope();
        let mut out = self.ops(b, sources);
        if !matches!(b.ops.last(), Some(Op::Trap(_))) {
            let lines = self.terminator(&b.term);
            out.push_str(&self.finish(lines));
        }
        out
    }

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
        let looped = loops(b) && !self.debug;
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
            "\t\t\t[{0}] = function(): ...number?\n{before}\t\t\t\tfor {turn} = 1, {LOOP_BUDGET} do\n{body}\t\t\t\tend\n{after}\t\t\t\treturn {0}, {LOOP_BUDGET}\n\t\t\tend,\n",
            addr(b.addr)
        )
    }
}

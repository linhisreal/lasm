use std::fmt::Write;

use lasm_ir::{Addr, Block, Source, Terminator};

use crate::branch::negate;
use crate::emitter::Emitter;
use crate::loops::indent;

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
    pub(crate) fn walk(
        &mut self,
        members: &[&Block],
        i: usize,
        stop: Option<Addr>,
        seen: &mut Vec<Addr>,
        sources: &[Source],
    ) -> String {
        // Anything the structured walk can't place falls back to setting `pc`.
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
                    let _ = writeln!(out, "\t\t\t\t{}{tail}", self.if_line(&negate(&test)));
                    out.push_str(&otherwise);
                } else {
                    let _ = writeln!(out, "\t\t\t\t{}{tail}", self.if_line(&test));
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
}

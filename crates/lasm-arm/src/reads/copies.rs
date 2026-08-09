//! How much of .text a copy of a function has to match to do what the function does.

use std::collections::{HashMap, HashSet};
use std::ops::Range;

use lasm_asm::ItemKind;
use lasm_ir::Addr;

use super::{Step, computes, functions, is_call, is_jump, leaves, returns};
use crate::a32::native::pc_value;
use crate::a32::sets_thumb;
use crate::a64::lower::labels::named;
use crate::a64::parser::{Item, Offset, Operand, PC};
use crate::common::Isa;

struct Line<'a> {
    at: Addr,
    end: Addr,
    step: Step<'a>,
    /// Where the constant is that `ldr r0, =value` loads.
    pool: Option<Addr>,
    thumb: bool,
}

/// For each of the `entries`, everything its code runs or loads at a fixed distance from itself.
/// Entries that leave .text or can't be followed are left out.
pub(crate) fn copies(
    items: &[Item],
    isa: Isa,
    symbols: &HashMap<String, Addr>,
    place: &dyn Fn(usize) -> (Addr, u32, Option<Addr>),
    entries: &[Addr],
) -> Vec<(Addr, Range<Addr>)> {
    let mut lines = Vec::new();
    let mut thumb = false;
    for (index, item) in items.iter().enumerate() {
        thumb = sets_thumb(&item.kind).unwrap_or(thumb);
        if let ItemKind::Instr(i) = &item.kind {
            let (at, bytes, pool) = place(index);
            lines.push(Line {
                at,
                end: at + bytes,
                step: Step::new(i, isa),
                pool,
                thumb,
            });
        }
    }
    let through_register = |l: &Line| {
        matches!(l.step.name, "blr" | "br" | "bx" | "blx")
            && matches!(l.step.ops, [Operand::Reg(g)] if isa == Isa::A64 || g.n != super::LR)
    };
    if !lines.iter().any(through_register) {
        return Vec::new();
    }
    let mut starts = functions(items);
    for l in lines.iter().filter(|l| is_call(l.step.name)) {
        starts.extend(l.step.ops.last().and_then(named).map(|(n, _)| n.as_str()));
    }
    let starts: HashSet<Addr> = (starts.iter())
        .filter_map(|name| Some(symbols.get(*name)? & !1))
        .collect();
    let search = Search {
        index: lines.iter().enumerate().map(|(k, l)| (l.at, k)).collect(),
        lines,
        symbols,
        starts,
    };
    (entries.iter())
        .filter_map(|&at| Some((at, search.extent(at)?)))
        .collect()
}

struct Search<'a> {
    lines: Vec<Line<'a>>,
    index: HashMap<Addr, usize>,
    symbols: &'a HashMap<String, Addr>,
    /// Where functions start.
    starts: HashSet<Addr>,
}

impl Search<'_> {
    fn extent(&self, entry: Addr) -> Option<Range<Addr>> {
        let mut extent = entry..entry;
        let mut left = vec![*self.index.get(&entry)?];
        let mut seen = HashSet::new();
        while let Some(k) = left.pop() {
            if !seen.insert(k) {
                continue;
            }
            let line = &self.lines[k];
            let mut cover = |range: Range<Addr>| {
                extent.start = extent.start.min(range.start);
                extent.end = extent.end.max(range.end);
            };
            cover(line.at..line.end);
            let step = &line.step;
            let goes = is_call(step.name) || is_jump(step.name);
            let loads = step.transfer.as_ref().map(|t| match step.name {
                "ldrsw" => 4,
                _ => t.size().max(4),
            });
            if let Some(at) = line.pool {
                cover(at..at + loads.unwrap_or(4));
            }
            for o in step.ops {
                if let Operand::Mem {
                    base,
                    offset: Offset::Imm(n),
                    ..
                } = o
                    && base.n == PC
                {
                    let at = pc_value(line.at, line.thumb, true).wrapping_add(*n as Addr);
                    cover(at..at + loads.unwrap_or(4));
                }
                let Operand::Sym(name, by) = o else { continue };
                if step.name == "adrp" {
                    continue;
                }
                // A condition such as `csel`'s last operand reads as a symbol too.
                let to = match self.symbols.get(name) {
                    Some(to) => to.wrapping_add(*by as Addr) & !1,
                    None if goes => return None,
                    None => continue,
                };
                match self.index.get(&to) {
                    Some(&k) => left.push(k),
                    None if goes => return None,
                    None if loads.is_some() => cover(to..to + loads.unwrap_or(4)),
                    // What `adr` points to goes on to the next label or instruction.
                    None => {
                        let labels = self.symbols.values().copied();
                        let marks = labels.chain(self.lines.iter().map(|l| l.at));
                        cover(to..marks.filter(|&at| at > to).min()?);
                    }
                }
            }
            if computes(step) {
                // The table may lead anywhere in the function.
                let start = (0..=k)
                    .rev()
                    .find(|&k| self.starts.contains(&self.lines[k].at));
                let rest = start.unwrap_or(0)..self.lines.len();
                let end = rest
                    .clone()
                    .skip(1)
                    .find(|&k| self.starts.contains(&self.lines[k].at));
                left.extend(rest.start..end.unwrap_or(rest.end));
            } else if !(leaves(step) || returns(step) && step.always) {
                left.push((k + 1 < self.lines.len()).then_some(k + 1)?);
            }
        }
        Some(extent)
    }
}

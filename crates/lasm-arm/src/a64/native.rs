//! What an AArch64 program's `pc` arithmetic and inline data ask of the layout.
//!
//! Every instruction is 4 bytes in any layout, so only data in .text and jumps to addresses the
//! program works out need .text laid out in the data image, as `a32::native` does it.

use std::collections::HashSet;

use lasm_asm::ItemKind;

use super::lower::extension::plain;
use super::lower::labels::named;
use super::parser::{Form, Gpr, Instruction, Item, Offset, Operand};
use crate::a32::native::{Labels, Line, Plan, is_align, is_data, labels, text};
use crate::common::Isa;
use crate::reads::reads;
use crate::rewrites::rewrites;

const LR: u8 = 30;

/// The size of the literal `ldr x0, =value` loads.
pub(crate) fn literal_size(i: &Instruction) -> u8 {
    match i.operands.first() {
        Some(Operand::Vector(v)) => match v.form {
            Form::Scalar(bytes) | Form::Element(bytes, _) => bytes.max(4),
            _ => 16,
        },
        Some(Operand::Reg(g)) if g.wide && i.mnemonic != "ldrsw" => 8,
        _ => 4,
    }
}

/// Finds what in `items` depends on the byte layout of .text.
pub(crate) fn plan(items: &[Item]) -> Plan {
    let lines = text(items);
    let Labels {
        code,
        measured,
        inside,
    } = labels(items, &lines);
    let mut plan = Plan {
        needed: inside,
        ..Plan::default()
    };
    let functions = functions(items, &lines);
    let search = Search {
        lines: &lines,
        measured: &measured,
        functions: &functions,
    };
    let mut skips = HashSet::new();
    for (at, line) in lines.iter().enumerate() {
        let i = match line.kind {
            ItemKind::Instr(i) => i,
            ItemKind::Directive { name, .. } => {
                plan.needed |= is_data(name);
                continue;
            }
            ItemKind::Label(_) => continue,
        };
        for o in &i.operands {
            let Some((name, offset)) = named(o) else {
                continue;
            };
            plan.needed |= offset != 0 && code.contains(name.as_str());
        }
        match (plain(&i.mnemonic), i.operands.first()) {
            ("bl" | "blr", _) => {
                let mut after = lines[at + 1..].iter();
                let next = after.find(
                    |l| !matches!(l.kind, ItemKind::Directive { name, .. } if is_align(name)),
                );
                if matches!(next.map(|l| l.kind), Some(ItemKind::Directive { name, .. }) if is_data(name))
                {
                    plan.inline_data.insert(line.index);
                    let code = after.find(|l| matches!(l.kind, ItemKind::Instr(_)));
                    plan.landings.extend(code.map(|l| l.index));
                }
            }
            ("br", Some(Operand::Reg(g))) => search.jump(at, g.n, &mut plan, &mut skips),
            ("ret", None) => search.jump(at, LR, &mut plan, &mut skips),
            ("ret", Some(Operand::Reg(g))) => search.jump(at, g.n, &mut plan, &mut skips),
            _ => {}
        }
        if let ("blr", Some(Operand::Reg(g))) = (plain(&i.mnemonic), i.operands.first()) {
            search.jump(at, g.n, &mut plan, &mut skips);
        }
    }
    for line in &lines {
        if matches!(line.kind, ItemKind::Instr(i) if matches!(plain(&i.mnemonic), "bl" | "blr")) {
            // `reached` counts from what A32's `pc` reads, 8 past the instruction.
            let points = skips.iter().map(|skip| (line.index, skip - 4, false));
            plan.points.extend(points);
        }
    }
    plan.reads = reads(items, &lines, &code, Isa::A64);
    plan.rewrites = rewrites(&lines, Isa::A64);
    plan.needed |= plan.rewrites || plan.open || !skips.is_empty() || !plan.reads.is_empty();
    plan
}

/// The labels functions start at, as far as calls, `.globl` and `.type` tell.
fn functions<'a>(items: &'a [Item], lines: &[Line<'a>]) -> HashSet<&'a str> {
    let mut found = HashSet::new();
    for line in lines {
        if let ItemKind::Instr(i) = line.kind
            && i.mnemonic == "bl"
            && let Some(Operand::Sym(name, 0)) = i.operands.first()
        {
            found.insert(name.as_str());
        }
    }
    for item in items {
        if let ItemKind::Directive { name, args } = &item.kind
            && matches!(name.as_str(), ".globl" | ".global" | ".type")
        {
            found.extend(args.first().and_then(|a| match a {
                lasm_asm::Arg::Word(w) => Some(w.as_str()),
                lasm_asm::Arg::Expr(e) => e.sym.as_deref(),
                _ => None,
            }));
        }
    }
    found
}

/// Where a register's value comes from.
#[derive(Clone, Copy, PartialEq)]
enum Origin<'a> {
    /// The return address the function was called with.
    Link,
    Label(&'a str),
    Unknown,
}

struct Search<'a> {
    lines: &'a [Line<'a>],
    measured: &'a HashSet<&'a str>,
    functions: &'a HashSet<&'a str>,
}

impl<'a> Search<'a> {
    /// Notes where the jump at `at` through `reg` can land.
    fn jump(&self, at: usize, reg: u8, plan: &mut Plan, skips: &mut HashSet<i64>) {
        let mut seen = HashSet::new();
        let mut left = vec![(at, reg)];
        while let Some((at, reg)) = left.pop() {
            if !seen.insert((at, reg)) {
                continue;
            }
            let Some((at, i)) = self.writer(at, reg) else {
                continue;
            };
            match (plain(&i.mnemonic), i.operands.as_slice()) {
                ("mov", [_, Operand::Reg(from)]) => left.push((at, from.n)),
                ("csel", [_, Operand::Reg(a), Operand::Reg(b), _]) => {
                    left.extend([(at, a.n), (at, b.n)]);
                }
                ("add", [_, _, Operand::Reloc(..)]) => {}
                ("add", [_, Operand::Reg(base), Operand::Imm(n)])
                    if self.origin(at, base.n) == Origin::Link =>
                {
                    skips.insert(*n);
                }
                (
                    "add" | "sub" | "and" | "bic" | "orr" | "eor" | "madd" | "umaddl" | "smaddl",
                    [_, sources @ ..],
                ) => {
                    // Data holds the distances from a measured label, and names every target.
                    let table = sources.iter().any(|o| match o {
                        Operand::Reg(g) => matches!(self.origin(at, g.n),
                            Origin::Label(name) if self.measured.contains(name)),
                        _ => false,
                    });
                    plan.open |= !table;
                }
                _ => {}
            }
        }
    }

    fn origin(&self, mut at: usize, mut reg: u8) -> Origin<'a> {
        loop {
            let Some((from, i)) = self.writer(at, reg) else {
                return if reg == LR {
                    Origin::Link
                } else {
                    Origin::Unknown
                };
            };
            at = from;
            reg = match (plain(&i.mnemonic), i.operands.as_slice()) {
                ("adr" | "adrp", [_, Operand::Sym(name, 0)]) => return Origin::Label(name),
                ("mov", [_, Operand::Reg(g)]) => g.n,
                ("add", [_, Operand::Reg(g), Operand::Reloc(..)]) => g.n,
                _ => return Origin::Unknown,
            };
        }
    }

    /// The nearest instruction before `at` in its function that writes `reg`.
    fn writer(&self, at: usize, reg: u8) -> Option<(usize, &'a Instruction)> {
        for (k, line) in self.lines[..at].iter().enumerate().rev() {
            match line.kind {
                ItemKind::Label(name) if self.functions.contains(name.as_str()) => return None,
                ItemKind::Instr(i) if writes(i, reg) => return Some((k, i)),
                _ => {}
            }
        }
        None
    }
}

fn writes(i: &Instruction, reg: u8) -> bool {
    let name = plain(&i.mnemonic);
    if matches!(name, "bl" | "blr") {
        return reg <= 18 || reg == LR;
    }
    let is = |o: Option<&Operand>| matches!(o, Some(Operand::Reg(Gpr { n, .. })) if *n == reg);
    let steps = i.operands.iter().enumerate().any(|(k, o)| match o {
        Operand::Mem { base, offset, pre } => {
            let post = matches!(i.operands.get(k + 1), Some(Operand::Imm(_)));
            base.n == reg && (post || *pre && matches!(offset, Offset::Imm(_)))
        }
        _ => false,
    });
    let reads = name.starts_with("st") && !name.contains('x')
        || name.starts_with("cb")
        || name.starts_with("tb")
        || matches!(
            name,
            "cmp" | "cmn" | "tst" | "ccmp" | "ccmn" | "br" | "ret" | "msr"
        );
    steps
        || !reads
            && (is(i.operands.first())
                || (name.starts_with("ldp") || name.ends_with("xp")) && is(i.operands.get(1)))
}

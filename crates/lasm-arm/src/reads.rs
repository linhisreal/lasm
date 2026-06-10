//! Finds where a program loads from its own instructions.
//!
//! Code normally isn't in memory, so such a program needs .text laid out in the data image with
//! the real machine code in it.

use std::collections::{HashMap, HashSet};

use lasm_asm::{Arg, ItemKind};

use crate::a32::decode::decode;
use crate::a32::native::{Line, is_data};
use crate::a64::lower::labels::named;
use crate::a64::parser::{GOT_SLOT, Gpr, Instruction, Offset, Operand, PC, Reloc, SP};
use crate::common::Isa;
use crate::common::cond::Cond;

/// A load from a code label: how far past it, or `None` if that changes as the program runs.
pub(crate) type Read = (String, Option<i64>);

/// Library functions that read what their first two arguments point to.
const READERS: [&str; 6] = [
    "memcpy",
    "memmove",
    "memcmp",
    "__aeabi_memcpy",
    "__aeabi_memmove",
    "write",
];

/// Something that holds an address: a register, or a stack slot named by base and offset.
#[derive(Clone, Copy, PartialEq, Eq, Hash)]
enum Place {
    Reg(u8),
    Slot(u8, i64),
    /// What a register points to, followed only as far as the global offset table.
    Pointed(u8),
}

struct Search<'a> {
    lines: &'a [Line<'a>],
    code: &'a HashSet<&'a str>,
    isa: Isa,
    /// Where each function is called or jumped to from.
    calls: HashMap<&'a str, Vec<usize>>,
    /// The code labels that literals in .text hold the address of, by the literal's label.
    literals: HashMap<&'a str, Vec<Option<&'a String>>>,
    /// Labels a later line jumps back to.
    loops: HashSet<&'a str>,
}

/// The name without condition and width, and whether the instruction always runs.
fn base(i: &Instruction, isa: Isa) -> (&str, bool) {
    if isa == Isa::A64 {
        return (&i.mnemonic, true);
    }
    match decode(&i.mnemonic) {
        Some(d) => (d.base, d.cond == Cond::Al),
        None => (&i.mnemonic, true),
    }
}

fn is_load(name: &str) -> bool {
    name.starts_with("ld") || name.starts_with("vld")
}

fn is_store(name: &str) -> bool {
    name.starts_with("st") || name.starts_with("vst") || name == "push"
}

fn is_call(name: &str) -> bool {
    matches!(name, "bl" | "blx" | "blr")
}

/// Whether an operand is the global offset table's entry for a symbol.
fn is_got(o: &Operand) -> bool {
    matches!(
        o,
        Operand::Mem {
            offset: Offset::Reloc(Reloc::GotLo12, ..),
            ..
        }
    )
}

fn literals<'a>(lines: &'a [Line<'a>]) -> HashMap<&'a str, Vec<Option<&'a String>>> {
    let mut found: HashMap<&str, Vec<Option<&String>>> = HashMap::new();
    let mut labels: Vec<&str> = Vec::new();
    for line in lines {
        match line.kind {
            ItemKind::Label(name) => labels.push(name),
            ItemKind::Directive { name, args } if is_data(name) => {
                let symbols = args.iter().map(|a| match a {
                    Arg::Expr(e) => e.sym.as_ref(),
                    _ => None,
                });
                let symbols: Vec<_> = symbols.collect();
                for label in &labels {
                    found.entry(label).or_default().extend(&symbols);
                }
            }
            ItemKind::Directive { .. } => {}
            ItemKind::Instr(_) => labels.clear(),
        }
    }
    found
}

/// The loads in `lines` that may read one of the `code` labels' instructions.
pub(crate) fn reads<'a>(lines: &'a [Line<'a>], code: &'a HashSet<&'a str>, isa: Isa) -> Vec<Read> {
    let instrs = || {
        lines.iter().enumerate().filter_map(|(at, l)| match l.kind {
            ItemKind::Instr(i) => Some((at, i, base(i, isa).0)),
            _ => None,
        })
    };
    let jumps = |name: &str| {
        is_call(name) || name == "b" || name.starts_with("b.") || {
            matches!(name, "cbz" | "cbnz" | "tbz" | "tbnz")
        }
    };
    let literals = literals(lines);
    let in_literal = literals.values().flatten().flatten();
    let taken = in_literal
        .into_iter()
        .any(|n| code.contains(n.trim_end_matches(GOT_SLOT)))
        || instrs().any(|(_, i, name)| {
            !jumps(name)
                && (i.operands.iter().filter_map(named)).any(|(n, _)| code.contains(n.as_str()))
        });
    if !taken {
        return Vec::new();
    }
    let mut calls: HashMap<&str, Vec<usize>> = HashMap::new();
    let mut loops = HashSet::new();
    let mut passed = HashSet::new();
    for (at, line) in lines.iter().enumerate() {
        match line.kind {
            ItemKind::Label(name) => {
                passed.insert(name.as_str());
            }
            ItemKind::Instr(i) if jumps(base(i, isa).0) => {
                let Some((name, _)) = i.operands.last().and_then(named) else {
                    continue;
                };
                if is_call(base(i, isa).0) {
                    calls.entry(name).or_default().push(at);
                } else if passed.contains(name.as_str()) {
                    loops.insert(name.as_str());
                }
            }
            _ => {}
        }
    }
    // A plain jump to a function passes it arguments too.
    for (at, i, name) in instrs() {
        if name == "b"
            && let Some((to, _)) = i.operands.last().and_then(named)
            && let Some(sites) = calls.get_mut(to.as_str())
        {
            sites.push(at);
        }
    }
    let search = Search {
        lines,
        code,
        isa,
        calls,
        literals,
        loops,
    };
    let mut found = Vec::new();
    let mut left = Vec::new();
    for (at, i, name) in instrs() {
        left.extend(search.bases(i, name).into_iter().map(|(g, n)| (at, g, n)));
        if is_load(name) {
            let labels = i.operands.iter();
            let labels = labels.filter(|o| !matches!(o, Operand::Literal(_)) && !is_got(o));
            let own = labels.filter_map(named);
            let own = own.filter(|(n, _)| code.contains(n.as_str()));
            found.extend(own.map(|(n, offset)| (n.clone(), Some(offset))));
        }
    }
    search.trace(left, &mut found);
    found.sort();
    found.dedup();
    found
}

impl<'a> Search<'a> {
    /// The places whose value `i` reads memory at, with the offset it adds.
    fn bases(&self, i: &Instruction, name: &str) -> Vec<(Place, Option<i64>)> {
        let reg = |g: &Gpr| Place::Reg(g.n);
        if matches!(name, "svc" | "swi") {
            return (0..6).map(|n| (Place::Reg(n), None)).collect();
        }
        if is_call(name) {
            let known = matches!(i.operands.first(), Some(Operand::Sym(to, 0))
                if READERS.contains(&to.trim_end_matches(['4', '8'])));
            let both = [(Place::Reg(0), None), (Place::Reg(1), None)];
            return if known { both.to_vec() } else { Vec::new() };
        }
        if !is_load(name) {
            return Vec::new();
        }
        let mut out = Vec::new();
        let last = i.operands.len().saturating_sub(1);
        for (k, o) in i.operands.iter().enumerate() {
            match o {
                Operand::Mem { base, .. } if matches!(base.n, SP | PC) => {}
                got if is_got(got) => {}
                Operand::Mem { base, offset, .. } => match offset {
                    Offset::Imm(n) => out.push((reg(base), (k == last).then_some(*n))),
                    Offset::Reg(g, None) => out.extend([(reg(base), None), (reg(g), None)]),
                    _ => out.push((reg(base), None)),
                },
                Operand::Writeback(g) if g.n != SP => out.push((reg(g), None)),
                Operand::Reg(g)
                    if k == 0 && matches!(i.operands.get(1), Some(Operand::Regs(_))) =>
                {
                    out.push((reg(g), None));
                }
                _ => {}
            }
        }
        out
    }

    /// Follows each place back to the labels its value comes from.
    fn trace(&self, mut left: Vec<(usize, Place, Option<i64>)>, found: &mut Vec<Read>) {
        let mut seen = HashSet::new();
        while let Some((from, place, mut offset)) = left.pop() {
            for at in (0..from).rev() {
                match self.lines[at].kind {
                    ItemKind::Label(name) => {
                        if self.loops.contains(name.as_str()) {
                            offset = None;
                        }
                        if let Some(sites) = self.calls.get(name.as_str()) {
                            let args = if self.isa == Isa::A64 { 8 } else { 4 };
                            if matches!(place, Place::Reg(n) if n < args) {
                                left.extend(sites.iter().map(|&site| (site, place, None)));
                            }
                            break;
                        }
                    }
                    ItemKind::Instr(i) => {
                        if !seen.insert((at, place, offset)) {
                            break;
                        }
                        let (name, always) = base(i, self.isa);
                        let Some(sources) = self.sources(i, name, place) else {
                            continue;
                        };
                        for (source, step) in sources {
                            let offset = offset.zip(step).map(|(a, b)| a + b);
                            match source {
                                Ok(Place::Reg(n)) if matches!(place, Place::Pointed(_)) => {
                                    left.push((at, Place::Pointed(n), offset));
                                }
                                Ok(place) => left.push((at, place, offset)),
                                Err(slot) if matches!(place, Place::Pointed(_)) => {
                                    if let Some(name) = slot.strip_suffix(GOT_SLOT)
                                        && self.code.contains(name)
                                    {
                                        found.push((name.to_string(), None));
                                    }
                                }
                                Err(label) if self.code.contains(label.as_str()) => {
                                    found.push((label.clone(), offset));
                                }
                                Err(_) => {}
                            }
                        }
                        if always {
                            break;
                        }
                    }
                    ItemKind::Directive { .. } => {}
                }
            }
        }
    }

    /// What `place` gets its value from in `i`, with what is added; `None` if `i` leaves it alone.
    #[allow(clippy::type_complexity)]
    fn sources(
        &self,
        i: &'a Instruction,
        name: &str,
        place: Place,
    ) -> Option<Vec<(Result<Place, &'a String>, Option<i64>)>> {
        let ops = i.operands.as_slice();
        let word = if self.isa == Isa::A64 { 8 } else { 4 };
        let is = |o: Option<&Operand>, n: u8| matches!(o, Some(Operand::Reg(g)) if g.n == n);
        let (reg, slot) = match place {
            Place::Reg(n) | Place::Pointed(n) => (n, None),
            Place::Slot(base, offset) => (base, Some(offset)),
        };
        if is_store(name) {
            let Some(Operand::Mem {
                base,
                offset: Offset::Imm(n),
                ..
            }) = ops.iter().find(|o| matches!(o, Operand::Mem { .. }))
            else {
                return None;
            };
            let k = (0..2).find(|&k| slot == Some(n + word * k) && base.n == reg)?;
            return match ops.get(k as usize) {
                Some(Operand::Reg(g)) => Some(vec![(Ok(Place::Reg(g.n)), Some(0))]),
                _ => None,
            };
        }
        if slot.is_some() {
            return is(ops.first(), reg).then(Vec::new);
        }
        if is_call(name) {
            let kept = if self.isa == Isa::A64 {
                (19..30).contains(&reg)
            } else {
                (4..12).contains(&reg)
            };
            return (!kept).then(Vec::new);
        }
        if is_load(name) {
            let k = (0..2).find(|&k| is(ops.get(k as usize), reg))?;
            let pointed = matches!(place, Place::Pointed(_));
            return Some(match ops.iter().find(|o| !matches!(o, Operand::Reg(_))) {
                Some(Operand::Mem { base, .. }) if pointed && base.n != SP => Vec::new(),
                Some(got) if is_got(got) => named(got)
                    .map(|(n, _)| (Err(n), Some(0)))
                    .into_iter()
                    .collect(),
                Some(Operand::Sym(label, by)) => {
                    let words = self.literals.get(label.as_str());
                    let word = words.and_then(|w| *w.get((by / word) as usize)?);
                    word.map(|n| (Err(n), None)).into_iter().collect()
                }
                Some(Operand::Literal(value)) => named(value)
                    .map(|(n, by)| (Err(n), Some(by)))
                    .into_iter()
                    .collect(),
                Some(Operand::Mem {
                    base,
                    offset: Offset::Imm(n),
                    ..
                }) => vec![
                    (Ok(Place::Slot(base.n, n + word * k)), Some(0)),
                    (Ok(Place::Pointed(base.n)), Some(0)),
                ],
                Some(Operand::Mem {
                    base,
                    offset: Offset::Reg(g, None),
                    ..
                }) => [base.n, g.n]
                    .map(|n| (Ok(Place::Pointed(n)), None))
                    .to_vec(),
                _ => Vec::new(),
            });
        }
        let compares = matches!(
            name,
            "cmp" | "cmn" | "tst" | "teq" | "ccmp" | "ccmn" | "cbz" | "cbnz" | "tbz" | "tbnz"
        );
        if compares || !is(ops.first(), reg) {
            return None;
        }
        let plain = name.trim_end_matches('s');
        let moves = matches!(plain, "mov" | "movw" | "adr" | "adrp" | "csel");
        let sums = matches!(
            plain,
            "add" | "sub" | "bic" | "and" | "orr" | "movt" | "movk"
        );
        if !(moves || sums) {
            return Some(Vec::new());
        }
        let values = ops.iter().filter(|o| !matches!(o, Operand::Modifier(_)));
        let alone = values.clone().count() == 2 && sums;
        let step = match (plain, ops.last()) {
            ("add", Some(Operand::Imm(n))) => Some(*n),
            ("sub", Some(Operand::Imm(n))) => Some(-*n),
            ("add" | "sub", Some(Operand::Reg(_) | Operand::Modifier(_))) => None,
            _ => Some(0),
        };
        let mut out = Vec::new();
        if alone {
            out.push((Ok(place), step));
        }
        for o in values.skip(1) {
            match (o, named(o)) {
                (Operand::Reg(g), _) => out.push((Ok(Place::Reg(g.n)), step)),
                // The low half of an address comes with the high half.
                (Operand::Reloc(..), _) if sums => {}
                (_, Some((label, by))) => out.push((Err(label), Some(by))),
                _ => {}
            }
        }
        Some(out)
    }
}

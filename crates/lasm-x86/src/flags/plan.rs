use std::collections::{HashMap, HashSet};

use lasm_ir::Diagnostic;

use super::test::base;
use super::{Kind, condition, kind_of, loops_on_zero, producer, reads_every_flag, reads_flags};
use crate::lower::Repeat;
use crate::parser::{Expr, Instruction, Item, ItemKind, Operand};

#[derive(Default)]
pub(crate) struct Plan {
    // Reader to (producer, fused).
    pub readers: HashMap<usize, (usize, bool)>,
    pub live: HashSet<usize>,
    pub snapshot: HashSet<usize>,
    pub saved: HashSet<usize>,
    pub saves: HashSet<usize>,
    pub previous: HashMap<usize, Option<usize>>,
    pub producers: HashSet<usize>,
}

enum Count {
    Zero,
    Register,
    Other,
}

fn shift_count(item: &Item) -> Count {
    let ItemKind::Instr(Instruction {
        mnemonic,
        size,
        operands,
        ..
    }) = &item.kind
    else {
        return Count::Other;
    };
    if !matches!(
        mnemonic.as_str(),
        "shl" | "sal" | "shr" | "sar" | "rol" | "ror"
    ) {
        return Count::Other;
    }
    let width = size.or(match operands.first() {
        Some(Operand::Reg(r)) => Some(r.size),
        Some(Operand::Mem(m)) => m.size,
        _ => None,
    });
    let mask = if width == Some(8) { 63 } else { 31 };
    match operands.get(1) {
        Some(Operand::Imm(Expr {
            sym: None,
            minus: None,
            offset,
            shift: 0,
        })) if offset & mask == 0 => Count::Zero,
        Some(Operand::Reg(_)) => Count::Register,
        _ => Count::Other,
    }
}

pub(crate) fn analyze(items: &[Item]) -> Result<Plan, Diagnostic> {
    let mut plan = Plan::default();
    let mut current: Option<(usize, bool)> = None;
    for (index, item) in items.iter().enumerate() {
        let mnemonic = match &item.kind {
            ItemKind::Label(_) => {
                // A label or call starts a path with unknown flags, so its readers read the saved ones.
                current = None;
                continue;
            }
            ItemKind::Directive { .. } => continue,
            ItemKind::Instr(Instruction { mnemonic, .. }) => mnemonic.as_str(),
        };
        if reads_flags(mnemonic) && current.is_none() {
            plan.saved.insert(index);
        }
        if reads_flags(mnemonic)
            && let Some((producer, clean)) = current
        {
            let other = match mnemonic {
                "adox" => "o",
                _ if loops_on_zero(mnemonic) => "e",
                _ => "b",
            };
            let read = condition(mnemonic).map_or(Some(other), |c| base(c).map(|(b, _)| b));
            let kind = kind_of(producer_mnemonic(items, producer));
            if reads_every_flag(mnemonic)
                || read.is_some_and(|b| !direct(kind, b))
                || broken(&plan.previous, items, producer)
            {
                plan.saved.insert(index);
            } else {
                let fusable = clean && matches!(producer_mnemonic(items, producer), "cmp" | "test");
                plan.readers.insert(index, (producer, fusable));
                plan.live.insert(producer);
                if !fusable {
                    plan.snapshot.insert(producer);
                }
                let mut shift = producer;
                while let Some(&Some(previous)) = plan.previous.get(&shift) {
                    plan.live.insert(previous);
                    plan.snapshot.insert(previous);
                    shift = previous;
                }
            }
        }
        if let Some((_, clean)) = &mut current
            && !mnemonic.starts_with('j')
        {
            *clean = false;
        }
        if producer(mnemonic).is_some() {
            match shift_count(item) {
                Count::Zero => {}
                Count::Register => {
                    plan.producers.insert(index);
                    plan.previous.insert(index, current.map(|(p, _)| p));
                    current = Some((index, true));
                }
                Count::Other => {
                    plan.producers.insert(index);
                    if repeated(mnemonic) {
                        plan.previous.insert(index, current.map(|(p, _)| p));
                    }
                    current = Some((index, true));
                }
            }
        }
        if matches!(mnemonic, "call" | "ret" | "jmp") {
            current = None;
        }
    }
    let broken: Vec<usize> = (plan.previous.keys().copied())
        .filter(|&p| broken(&plan.previous, items, p))
        .collect();
    for p in broken {
        plan.previous.remove(&p);
    }
    if !plan.saved.is_empty() {
        plan.saves = saving(items, &plan.saved);
    }
    Ok(plan)
}

fn direct(kind: Kind, base: &str) -> bool {
    match kind {
        Kind::Opaque => false,
        Kind::Shift => matches!(base, "e" | "s" | "p"),
        Kind::Add { carry: false } | Kind::Sub { carry: false } => !matches!(base, "b" | "be"),
        _ => true,
    }
}

fn broken(previous: &HashMap<usize, Option<usize>>, items: &[Item], mut node: usize) -> bool {
    // A `%cl` shift by 0 keeps the earlier flags, so each such producer back must be re-readable.
    while let Some(&before) = previous.get(&node) {
        let Some(before) = before else {
            return true;
        };
        let kind = kind_of(producer_mnemonic(items, before));
        let repeat = repeated(producer_mnemonic(items, node));
        // Only these can leave ZF set with CF or SF != OF, which no subtraction can rebuild.
        if repeat && matches!(kind, Kind::Compare | Kind::Test | Kind::Bits) {
            return true;
        }
        let needs: &[&str] = if repeat {
            &["b", "e", "l", "s", "p"]
        } else {
            &["e", "s", "p"]
        };
        if needs.iter().any(|&base| !direct(kind, base)) {
            return true;
        }
        node = before;
    }
    false
}

fn repeated(mnemonic: &str) -> bool {
    // A repeated compare that runs no times keeps the flags before it.
    crate::lower::string_op(mnemonic)
        .is_some_and(|op| op.repeat != Repeat::Once && matches!(op.name, "cmps" | "scas"))
}

fn saving(items: &[Item], readers: &HashSet<usize>) -> HashSet<usize> {
    // A producer that keeps some flags passes the need to save on to the one before it.
    let n = items.len();
    let (anywhere, returns) = (n, n + 1);
    let labels: HashMap<&str, usize> = (items.iter().enumerate())
        .filter_map(|(index, item)| match &item.kind {
            ItemKind::Label(name) => Some((name.as_str(), index)),
            _ => None,
        })
        .collect();
    let mut preds = vec![Vec::new(); n + 2];
    let mut points = Vec::new();
    for (index, item) in items.iter().enumerate() {
        let mut next = vec![index + 1];
        if let ItemKind::Instr(Instruction {
            mnemonic, operands, ..
        }) = &item.kind
        {
            let target = match operands.first() {
                Some(Operand::Target(Expr {
                    sym: Some(name),
                    minus: None,
                    offset: 0,
                    shift: 0,
                })) => labels.get(name.as_str()).copied(),
                _ => None,
            };
            if matches!(mnemonic.as_str(), "ret" | "jmp" | "call") {
                next.clear();
            }
            if mnemonic == "ret" {
                next.push(returns);
            } else if mnemonic.starts_with('j')
                || mnemonic.starts_with("loop")
                || mnemonic == "call"
            {
                next.push(target.unwrap_or(anywhere));
            }
            if mnemonic == "call" {
                points.push(index + 1);
            }
        }
        for to in next.into_iter().filter(|&to| to < n || to >= anywhere) {
            preds[to].push(index);
        }
    }
    for &point in points.iter().filter(|&&p| p < n) {
        preds[point].push(returns);
        preds[point].push(anywhere);
    }
    for &label in labels.values() {
        preds[label].push(anywhere);
    }
    let passes = |index: usize| match items.get(index).map(|item| &item.kind) {
        Some(ItemKind::Instr(Instruction { mnemonic, .. })) if producer(mnemonic).is_some() => {
            keeps(mnemonic)
                || repeated(mnemonic)
                || !matches!(shift_count(&items[index]), Count::Other)
        }
        _ => true,
    };
    let mut live_in = vec![false; n + 2];
    let mut live_out = vec![false; n + 2];
    let mut work: Vec<usize> = readers.iter().copied().collect();
    for &r in &work {
        live_in[r] = true;
    }
    while let Some(to) = work.pop() {
        for &from in &preds[to] {
            live_out[from] = true;
            if !live_in[from] && passes(from) {
                live_in[from] = true;
                work.push(from);
            }
        }
    }
    (0..n)
        .filter(|&i| live_out[i])
        .filter(|&i| match &items[i].kind {
            ItemKind::Instr(Instruction { mnemonic, .. }) => {
                producer(mnemonic).is_some() && !matches!(shift_count(&items[i]), Count::Zero)
            }
            _ => false,
        })
        .collect()
}

fn keeps(mnemonic: &str) -> bool {
    // These keep some flags from before them, so the producer before them saves too.
    matches!(
        mnemonic,
        "inc"
            | "dec"
            | "rol"
            | "ror"
            | "bt"
            | "bts"
            | "btr"
            | "btc"
            | "shld"
            | "shrd"
            | "adcx"
            | "adox"
            | "rcl"
            | "rcr"
            | "cmpxchg8b"
            | "cmpxchg16b"
            | "stc"
            | "clc"
            | "cmc"
            | "sahf"
    )
}

fn producer_mnemonic(items: &[Item], index: usize) -> &str {
    match &items[index].kind {
        ItemKind::Instr(Instruction { mnemonic, .. }) => mnemonic,
        _ => "",
    }
}

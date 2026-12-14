use std::sync::LazyLock;

use lasm_asm::prelude::{Prelude, ROUNDS, unhide, uses_fenv};
use lasm_asm::unwind::{THROWS, drop_tables};

use super::END_OF_TEXT;
use super::labels::named;
use crate::a64::native::writes;
use crate::a64::parser::{Instruction, Item, ItemKind, Offset, Operand};
use crate::common::Isa;

static A64: LazyLock<Prelude> = LazyLock::new(|| {
    Prelude::new(
        concat!(include_str!("../prelude.s"), include_str!("../libc.s")),
        &[include_str!("../libstdc++.s"), include_str!("../cow.s")],
    )
});
static A32: LazyLock<Prelude> = LazyLock::new(|| {
    Prelude::new(
        concat!(
            include_str!("../../a32/prelude.s"),
            include_str!("../../a32/libc.s")
        ),
        &[
            include_str!("../../a32/libstdc++.s"),
            include_str!("../../a32/cow.s"),
        ],
    )
});

pub(crate) fn of(isa: Isa) -> &'static Prelude {
    match isa {
        Isa::A64 => &A64,
        Isa::A32 => &A32,
    }
}

pub(crate) fn link_prelude(items: Vec<Item>, isa: Isa, catches: bool) -> Vec<Item> {
    let end = Instruction {
        mnemonic: END_OF_TEXT.into(),
        operands: Vec::new(),
    };
    let soft = match isa {
        Isa::A64 => passes_floats_in_general(&items),
        Isa::A32 => crate::a32::passes_floats_in_core(&items),
    };
    let mut suffixes = Vec::new();
    if catches {
        suffixes.extend(soft.then_some("_throws.soft"));
        suffixes.push(THROWS);
    }
    suffixes.extend(soft.then_some(".soft"));
    let sets = |item: &Item| referenced_symbols(item).iter().any(|s| uses_fenv(s));
    if super::status::tracks(&items) || items.iter().any(sets) {
        suffixes.push(ROUNDS);
    }
    let find = of(isa).finder(suffixes, |text| match catches {
        true => parsed(text, isa),
        false => drop_tables(parsed(text, isa)),
    });
    lasm_asm::prelude::link(items, find, referenced_symbols, end)
}

fn passes_floats_in_general(items: &[Item]) -> bool {
    let calls = |item: &Item| referenced_symbols(item).iter().any(|s| is_soft_helper(s));
    let general = |o: &Operand| {
        use Operand::*;
        !matches!(
            o,
            Vector(_)
                | List(_)
                | Lane(..)
                | LaneList(..)
                | Scalable(_)
                | Scalables(_)
                | Part(..)
                | Scattered(..)
                | Tile(_)
                | Tiles(_)
        )
    };
    items.iter().any(calls)
        || items.iter().all(|item| match &item.kind {
            ItemKind::Instr(i) => i.operands.iter().all(general),
            _ => true,
        }) && !loses_floats(items)
}

fn loses_floats(items: &[Item]) -> bool {
    // A program for float registers may name none, but then it takes `x0` for something else after a call that gives one.
    const GIVES: [&str; 11] = [
        "atof", "strtod", "strtof", "strtold", "wcstod", "wcstof", "wcstold", "difftime",
        "drand48", "erand48", "nan",
    ];
    let (mut fresh, mut passed, mut lost) = (false, false, false);
    for item in items {
        let ItemKind::Instr(i) = &item.kind else {
            continue;
        };
        let to = match (i.mnemonic.as_str(), i.operands.first()) {
            ("bl", Some(Operand::Sym(name, 0))) => Some(name.as_str()),
            _ => None,
        };
        if to.is_some_and(|name| GIVES.contains(&name)) {
            (fresh, passed) = (true, false);
        } else if to.is_some() {
            // Another call that takes the float as it is may give one too.
            (fresh, passed) = (false, fresh || passed);
        } else if matches!(i.mnemonic.as_str(), "ret" | "b" | "br" | "blr") {
            (fresh, passed) = (false, false);
        } else if (fresh || passed) && i.operands.iter().any(|o| holds(o, 0)) {
            let over = writes(i, 0) && i.operands[1..].iter().all(|o| !holds(o, 0));
            if fresh && !over {
                return false;
            }
            lost |= over;
            (fresh, passed) = (false, false);
        }
    }
    lost
}

fn holds(operand: &Operand, reg: u8) -> bool {
    match operand {
        Operand::Reg(r) | Operand::Writeback(r) | Operand::Neg(r) => r.n == reg,
        Operand::Regs(all) => all.iter().any(|r| r.n == reg),
        Operand::Mem { base, offset, .. } => {
            base.n == reg || matches!(offset, Offset::Reg(r, _) | Offset::Sub(r, _) if r.n == reg)
        }
        _ => false,
    }
}

fn is_soft_helper(name: &str) -> bool {
    // `__powidf2` and what works on `long double` are called with float registers too.
    const TWO: [&str; 4] = ["add", "sub", "mul", "div"];
    const ORDER: [&str; 7] = ["eq", "ne", "lt", "le", "gt", "ge", "unord"];
    const FLOATS: [&str; 2] = ["df", "sf"];
    const WHOLE: [&str; 2] = ["si", "di"];
    let Some(name) = name.strip_prefix("__") else {
        return false;
    };
    let pair = |name: &str, from: &[&str], to: &[&str]| {
        name.split_at_checked(2)
            .is_some_and(|(a, b)| from.contains(&a) && to.contains(&b))
    };
    if let Some(rest) = name.strip_prefix("fix") {
        return pair(rest.strip_prefix("uns").unwrap_or(rest), &FLOATS, &WHOLE);
    } else if let Some(rest) = name.strip_prefix("float") {
        return pair(rest.strip_prefix("un").unwrap_or(rest), &WHOLE, &FLOATS);
    }
    let ends =
        |count: &str| (FLOATS.iter()).find_map(|kind| name.strip_suffix(count)?.strip_suffix(kind));
    matches!(
        name,
        "extendsfdf2" | "truncdfsf2" | "gnu_h2f_ieee" | "gnu_f2h_ieee"
    ) || ends("3").is_some_and(|op| TWO.contains(&op))
        || ends("2").is_some_and(|op| ORDER.contains(&op))
}

fn parsed(text: &str, isa: Isa) -> Vec<Item> {
    let mut items = crate::a64::parser::parse_as(text, isa).expect("the prelude parses");
    for item in &mut items {
        if let ItemKind::Instr(Instruction { mnemonic, .. }) = &mut item.kind {
            unhide(mnemonic);
        }
    }
    items
}

pub(crate) fn referenced_symbols(item: &Item) -> Vec<&String> {
    match &item.kind {
        ItemKind::Instr(Instruction { operands, .. }) => {
            operands.iter().filter_map(named).map(|(n, _)| n).collect()
        }
        ItemKind::Directive { args, .. } => lasm_asm::named(args).map(|(n, _)| n).collect(),
        ItemKind::Label(_) => Vec::new(),
    }
}

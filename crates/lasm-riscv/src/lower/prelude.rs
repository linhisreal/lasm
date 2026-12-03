use std::sync::LazyLock;

use lasm_asm::prelude::{Prelude, ROUNDS, unhide, uses_fenv};
use lasm_asm::unwind::{THROWS, drop_tables};

use super::data::DIALECT;
use super::labels::named;
use super::{END_OF_TEXT, touches_fcsr};
use crate::FloatAbi;
use crate::parser::{Arg, Instruction, Item, ItemKind, Operand};

pub(crate) static PRELUDE: LazyLock<Prelude> = LazyLock::new(|| {
    Prelude::new(
        concat!(include_str!("../prelude.s"), include_str!("../libc.s")),
        &[include_str!("../libstdc++.s"), include_str!("../cow.s")],
    )
});

pub(crate) fn link_prelude(
    mut items: Vec<Item>,
    abi: Option<FloatAbi>,
    catches: bool,
) -> Vec<Item> {
    let abi = abi.unwrap_or_else(|| float_abi(&items));
    let rounds = (items.iter())
        .any(|item| touches_fcsr(item) || referenced_symbols(item).iter().any(|s| uses_fenv(s)));
    let mut suffixes = Vec::from_iter(rounds.then_some(ROUNDS));
    if catches {
        match abi {
            FloatAbi::Soft => suffixes.push("_throws.ilp32"),
            FloatAbi::Single => suffixes.extend(["_throws.ilp32f", "_throws.ilp32"]),
            FloatAbi::Double => {}
        }
        suffixes.push(THROWS);
    }
    match abi {
        FloatAbi::Soft => suffixes.push(".ilp32"),
        FloatAbi::Single => suffixes.extend([".ilp32f", ".ilp32"]),
        FloatAbi::Double => {}
    }
    let end = Instruction {
        mnemonic: END_OF_TEXT.into(),
        operands: Vec::new(),
        compressed: false,
    };
    // Data may leave .text at an address no instruction can have.
    lasm_asm::place::align_end(&DIALECT, &mut items);
    lasm_asm::prelude::link(
        items,
        PRELUDE.finder(suffixes, |text| match catches {
            true => parsed(text),
            false => drop_tables(parsed(text)),
        }),
        referenced_symbols,
        end,
    )
}

// The functions with floats differ by how they take them, `name.ilp32` in integer registers and
// `name.ilp32f` only doubles.
fn float_abi(items: &[Item]) -> FloatAbi {
    let mut found = FloatAbi::Soft;
    let mut soft_doubles = false;
    for item in items {
        soft_doubles |= referenced_symbols(item)
            .iter()
            .any(|name| matches!(name.strip_prefix("__"), Some(rest) if rest.contains("df")));
        match &item.kind {
            ItemKind::Instr(Instruction {
                mnemonic, operands, ..
            }) if operands.iter().any(|o| matches!(o, Operand::FReg(_))) => {
                let doubles = mnemonic.contains(".d") || matches!(mnemonic.as_str(), "fld" | "fsd");
                let doubles = doubles || mnemonic.starts_with("c.f") && mnemonic.contains('d');
                let uses = if doubles {
                    FloatAbi::Double
                } else {
                    FloatAbi::Single
                };
                found = found.max(uses);
            }
            ItemKind::Directive { name, args } if name == ".attribute" => {
                if let [Arg::Expr(tag), Arg::Str(arch)] = args.as_slice()
                    && (tag.sym.is_some() || tag.offset == 5)
                {
                    return named_abi(&String::from_utf8_lossy(arch));
                }
            }
            _ => {}
        }
    }
    // With no word on the processor, code for floats alone fits either.
    if found == FloatAbi::Single && !soft_doubles {
        return FloatAbi::Double;
    }
    found
}

fn named_abi(arch: &str) -> FloatAbi {
    let arch = arch.to_ascii_lowercase();
    let mut parts = arch.split('_');
    let base = parts.next().unwrap_or("");
    let letters = base.get(4..).unwrap_or("");
    let parts: Vec<&str> = parts.collect();
    let has = |letter: char| {
        let numbered = |p: &&str| {
            p.strip_prefix(letter)
                .is_some_and(|rest| rest.starts_with(char::is_numeric))
        };
        letters.contains(letter) || parts.iter().any(numbered)
    };
    if has('d') || has('g') {
        FloatAbi::Double
    } else if has('f') {
        FloatAbi::Single
    } else {
        FloatAbi::Soft
    }
}

fn parsed(text: &str) -> Vec<Item> {
    let mut items = crate::parser::parse(text).expect("the prelude parses");
    for item in &mut items {
        if let ItemKind::Instr(Instruction { mnemonic, .. }) = &mut item.kind {
            unhide(mnemonic);
        }
    }
    items
}

pub(super) fn referenced_symbols(item: &Item) -> Vec<&String> {
    match &item.kind {
        ItemKind::Instr(Instruction { operands, .. }) => {
            operands.iter().filter_map(named).map(|(n, _)| n).collect()
        }
        ItemKind::Directive { args, .. } => lasm_asm::named(args).map(|(n, _)| n).collect(),
        ItemKind::Label(_) => Vec::new(),
    }
}

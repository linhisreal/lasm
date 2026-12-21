mod atomic;
pub(crate) mod copy;
pub(crate) mod data;
mod emit;
pub(crate) mod extension;
pub(crate) mod flags;
pub(crate) mod float;
pub(crate) mod instr;
pub(crate) mod labels;
pub(crate) mod layout;
pub(crate) mod neon;
pub(crate) mod ops;
mod pointers;
pub(crate) mod prelude;
mod program;
mod saturate;
mod sign;
mod slots;
pub(crate) mod status;
pub(crate) mod sve;
mod syscalls;
mod tags;
mod vector;

use lasm_asm::labels::resolve_local_labels;
use lasm_asm::{symbols, threads, unwind};
use lasm_ir::{Diagnostic, Program};

use crate::a64::parser::{Instruction, Item};
use crate::common::Isa;
use crate::common::cond::Cond;
use data::DIALECT;
use emit::{Emitter, Native};
use labels::instruction_symbols;
use layout::layout;
use prelude::link_prelude;
use program::Traits;
pub(crate) use slots::*;

// The parser reads a name starting with `.` as a directive, so no source can write this.
pub(crate) const END_OF_TEXT: &str = ".end_of_text";

pub(crate) fn lower(
    items: Vec<Item>,
    src: &str,
    isa: Isa,
    native: bool,
    vector: u32,
) -> Result<Program, Vec<Diagnostic>> {
    let one = |d: Diagnostic| vec![d];
    let mut user = items.len();
    let catches = unwind::catches(&items, prelude::referenced_symbols);
    let mut items = symbols::absent(link_prelude(items, isa, catches));
    if catches {
        let calls = |i: &Instruction| calls(&i.mnemonic, isa);
        (items, user) = unwind::tables(items, user, machine(isa, vector), calls).map_err(one)?;
    }
    if threads::starts(&items) {
        let fence = crate::a64::parser::parse_as("dmb ish", isa).expect("a fence parses");
        items = threads::mark(items, user, prelude::referenced_symbols, &fence[0]);
        let word = if isa == Isa::A64 { ".xword" } else { ".word" };
        (items, user) = threads::gather(&DIALECT, items, user, word, None).map_err(one)?;
    }
    let items = resolve_local_labels(items, instruction_symbols).map_err(one)?;
    let sizes = native.then(|| crate::a32::native::sizes(&items, user));
    let (mut layout, problems) = layout(&items, isa, sizes.as_deref());
    let plan = match native {
        true if isa == Isa::A64 => crate::a64::native::plan(&items[..user]),
        true => crate::a32::native::plan(&items[..user]),
        false => Default::default(),
    };
    let entered = (sizes.as_ref()).map(|_| Native::entered(&items, user, isa, &plan, &layout));
    if let Some(entered) = &entered {
        layout.block_starts.extend(&entered.landings);
    }
    let native = (entered.zip(sizes))
        .map(|(entered, sizes)| Native::new(&items, user, isa, &plan, &layout, entered, sizes));
    let traits = Traits::new(&items, user, isa, &plan, vector, layout.end);
    let mut emitter = Emitter::new(&items, user, src, traits, &plan, &layout, native);
    emitter.problems = problems;
    emitter.run();
    emitter.finish()
}

fn calls(mnemonic: &str, isa: Isa) -> bool {
    match isa {
        Isa::A64 => mnemonic.starts_with("bl"),
        Isa::A32 => {
            let rest = mnemonic.strip_prefix("blx").or(mnemonic.strip_prefix("bl"));
            rest.is_some_and(|c| c.is_empty() || Cond::parse(c).is_some())
        }
    }
}

fn machine(isa: Isa, vector: u32) -> unwind::Machine {
    match isa {
        Isa::A64 => unwind::Machine {
            vector: vector / 8,
            register: |name| {
                let (kind, n) = name.split_at_checked(1)?;
                let n: u32 = match name {
                    "sp" | "wsp" => return Some(31),
                    "lr" => return Some(30),
                    "fp" => return Some(29),
                    "vg" => return Some(46),
                    _ => n.parse().ok()?,
                };
                match kind {
                    "x" | "w" => Some(n),
                    "z" => Some(96 + n),
                    "p" => Some(48 + n),
                    _ => Some(64 + n),
                }
            },
            stack: 31,
            pushed: None,
        },
        Isa::A32 => unwind::Machine {
            vector: vector / 8,
            register: |name| {
                let doubles = || Some(256 + name.strip_prefix('d')?.parse::<u32>().ok()?);
                match crate::a64::parser::a32_register(name).map(|r| r.n) {
                    Some(crate::a64::parser::SP) => Some(13),
                    Some(crate::a64::parser::PC) => Some(15),
                    Some(n) => Some(n.into()),
                    None => doubles(),
                }
            },
            stack: 13,
            pushed: None,
        },
    }
}

pub(crate) fn ignored(items: &[Item]) -> usize {
    DIALECT.ignored_in(items)
}

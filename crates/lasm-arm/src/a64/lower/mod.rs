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
mod prelude;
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
use lasm_ir::{Diagnostic, Program};

use crate::a64::parser::Item;
use crate::common::Isa;
use data::DIALECT;
use emit::{Emitter, Native};
use labels::instruction_symbols;
use layout::layout;
use prelude::link_prelude;
use program::Traits;
pub(crate) use slots::*;

// The parser reads a name starting with `.` as a directive, so no source can write this.
pub(crate) const END_OF_TEXT: &str = ".end_of_text";

/// `native` puts .text in the data image, laid out as an assembler would. `vector` is the bytes of
/// an SVE vector.
pub(crate) fn lower(
    items: Vec<Item>,
    src: &str,
    isa: Isa,
    native: bool,
    vector: u32,
) -> Result<Program, Vec<Diagnostic>> {
    let user = items.len();
    let items = link_prelude(items, isa);
    let items = resolve_local_labels(items, instruction_symbols).map_err(|d| vec![d])?;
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

pub(crate) fn ignored(items: &[Item]) -> usize {
    DIALECT.ignored_in(items)
}

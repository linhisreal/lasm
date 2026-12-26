pub(crate) mod constants;
mod describe;
pub(crate) mod lower;
pub(crate) mod native;
pub mod parser;

use lasm_asm::labels::resolve_local_labels;
use lasm_asm::unwind;

use crate::common::Isa;

pub fn compile(src: &str) -> Result<lasm_ir::Program, lasm_ir::Diagnostic> {
    compile_report(src, 128, false).map_err(|mut problems| problems.swap_remove(0))
}

pub fn compile_report(
    src: &str,
    vector_bits: u32,
    in_memory: bool,
) -> Result<lasm_ir::Program, Vec<lasm_ir::Diagnostic>> {
    let items = parser::parse(src).map_err(|d| vec![d])?;
    let items = lower::labels::dots(kept(items));
    let items =
        resolve_local_labels(items, lower::labels::instruction_symbols).map_err(|d| vec![d])?;
    let items = lasm_asm::starts::gather(items, lower::prelude::referenced_symbols);
    let native = in_memory || native::needed(&items);
    let items = if native {
        crate::a32::native::arrange(items, Isa::A64)
    } else {
        items
    };
    lower::lower(items, src, Isa::A64, native, vector_bits / 8)
}

pub(crate) fn kept(items: Vec<parser::Item>) -> Vec<parser::Item> {
    match unwind::catches(&items, lower::prelude::referenced_symbols) {
        true => unwind::keep_tables(items),
        false => unwind::drop_tables(items),
    }
}

pub fn ignored_directives(src: &str) -> usize {
    parser::parse(src).map_or(0, |items| lower::ignored(&items))
}

#[cfg(test)]
mod tests;

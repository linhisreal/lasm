//! AArch64 (A64) assembly in GNU syntax, as `gcc -S` and `clang -S` write it.

mod constants;
mod describe;
mod lexer;
pub(crate) mod lower;
pub(crate) mod native;
pub mod parser;

use lasm_asm::labels::resolve_local_labels;

use crate::common::Isa;

/// Compiles AArch64 assembly to lasm IR.
pub fn compile(src: &str) -> Result<lasm_ir::Program, lasm_ir::Diagnostic> {
    compile_report(src, 128, false).map_err(|mut problems| problems.swap_remove(0))
}

/// Like `compile`, reporting every instruction that fails, up to `lasm_ir::MAX_PROBLEMS`.
/// SVE vectors have `vector_bits` bits, a power of two from 128
/// to 2048. With `in_memory` the code is in memory even
/// if nothing seems to load from it.
pub fn compile_report(
    src: &str,
    vector_bits: u32,
    in_memory: bool,
) -> Result<lasm_ir::Program, Vec<lasm_ir::Diagnostic>> {
    let items = lower::labels::dots(parser::parse(src).map_err(|d| vec![d])?);
    let items =
        resolve_local_labels(items, lower::labels::instruction_symbols).map_err(|d| vec![d])?;
    let native = in_memory || native::plan(&items).needed;
    let items = if native {
        crate::a32::native::arrange(items, Isa::A64)
    } else {
        items
    };
    lower::lower(items, src, Isa::A64, native, vector_bits / 8)
}

/// How many directives in `src` do nothing, for the build-error footer; 0 if it doesn't parse.
pub fn ignored_directives(src: &str) -> usize {
    parser::parse(src).map_or(0, |items| lower::ignored(&items))
}

/// Cleans a compiled program with the IR passes in `lasm_ir::opt`.
pub fn optimize(program: &mut lasm_ir::Program) {
    lasm_ir::opt::run(program);
}

#[cfg(test)]
mod tests;

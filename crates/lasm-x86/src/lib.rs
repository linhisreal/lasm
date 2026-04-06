mod describe;
mod flags;
#[cfg(test)]
mod interp;
mod lexer;
mod lower;
pub mod parser;
mod simd;
mod sse;
#[cfg(test)]
mod tests;

/// Compiles x86-64 assembly, in AT&T or Intel syntax, to lasm IR.
pub fn compile(src: &str) -> Result<lasm_ir::Program, lasm_ir::Diagnostic> {
    compile_with(src, false)
}

/// Like `compile`; with `check_addresses`, an address past 4 GiB traps instead of wrapping.
pub fn compile_with(
    src: &str,
    check_addresses: bool,
) -> Result<lasm_ir::Program, lasm_ir::Diagnostic> {
    compile_report(src, check_addresses).map_err(|mut problems| problems.swap_remove(0))
}

/// Like `compile_with`, reporting every instruction that fails, up to `lasm_ir::MAX_PROBLEMS`.
pub fn compile_report(
    src: &str,
    check_addresses: bool,
) -> Result<lasm_ir::Program, Vec<lasm_ir::Diagnostic>> {
    lower::lower(
        parser::parse(src).map_err(|d| vec![d])?,
        src,
        check_addresses,
    )
}

/// Cleans a compiled program with the IR passes in `lasm_ir::opt`.
pub fn optimize(program: &mut lasm_ir::Program) {
    lasm_ir::opt::run(program);
}

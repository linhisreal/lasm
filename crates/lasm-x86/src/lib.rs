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

/// Compiles like `compile`; with `check_addresses`, a memory operand whose full 64-bit address
/// is past 4 GiB traps instead of wrapping to its low 32 bits.
pub fn compile_with(
    src: &str,
    check_addresses: bool,
) -> Result<lasm_ir::Program, lasm_ir::Diagnostic> {
    lower::lower(parser::parse(src)?, src, check_addresses)
}

/// Cleans a compiled program with the IR passes in `lasm_ir::opt`.
pub fn optimize(program: &mut lasm_ir::Program) {
    lasm_ir::opt::run(program);
}

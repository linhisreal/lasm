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
    lower::lower(parser::parse(src)?, src)
}

/// Cleans a compiled program: the generic IR passes, after anything only x86 knows.
pub fn optimize(program: &mut lasm_ir::Program) {
    lasm_ir::opt::run(program);
}

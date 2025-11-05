mod describe;
mod lexer;
mod lower;
pub mod parser;

pub fn compile(src: &str) -> Result<lasm_ir::Program, lasm_ir::Diagnostic> {
    lower::lower(&parser::parse(src)?, src)
}

/// Cleans a compiled program: the generic IR passes, after anything only RISC-V knows.
pub fn optimize(program: &mut lasm_ir::Program) {
    lasm_ir::opt::run(program);
}

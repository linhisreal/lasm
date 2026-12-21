mod describe;
mod ext;
mod float;
mod lexer;
mod lower;
pub mod parser;

pub fn compile(src: &str) -> Result<lasm_ir::Program, lasm_ir::Diagnostic> {
    compile_with(src, None)
}

/// How the prelude's float functions take and return floats.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum FloatAbi {
    /// ilp32: in integer registers.
    Soft,
    /// ilp32d: in float registers.
    Double,
}

/// Compiles with the given float ABI, or one guessed from the program when `None`.
pub fn compile_with(
    src: &str,
    abi: Option<FloatAbi>,
) -> Result<lasm_ir::Program, lasm_ir::Diagnostic> {
    compile_report(src, abi).map_err(|mut problems| problems.swap_remove(0))
}

/// Like `compile_with`, reporting every instruction that fails, up to `lasm_ir::MAX_PROBLEMS`.
pub fn compile_report(
    src: &str,
    abi: Option<FloatAbi>,
) -> Result<lasm_ir::Program, Vec<lasm_ir::Diagnostic>> {
    lower::lower(&parser::parse(src).map_err(|d| vec![d])?, src, abi)
}

/// How many directives in `src` do nothing, for the build-error footer; 0 if it doesn't parse.
pub fn ignored_directives(src: &str) -> usize {
    parser::parse(src).map_or(0, |items| lower::ignored(&items))
}

/// Cleans a compiled program with the IR passes in `lasm_ir::opt`.
pub fn optimize(program: &mut lasm_ir::Program) {
    lasm_ir::opt::run(program);
}

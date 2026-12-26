mod describe;
mod ext;
mod float;
mod lower;
pub mod parser;
mod vector;

pub fn compile(src: &str) -> Result<lasm_ir::Program, lasm_ir::Diagnostic> {
    compile_with(src, None)
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum FloatAbi {
    Soft,
    Single,
    Double,
}

pub fn compile_with(
    src: &str,
    abi: Option<FloatAbi>,
) -> Result<lasm_ir::Program, lasm_ir::Diagnostic> {
    compile_report(src, abi, 128).map_err(|mut problems| problems.swap_remove(0))
}

pub fn compile_report(
    src: &str,
    abi: Option<FloatAbi>,
    vector_bits: u32,
) -> Result<lasm_ir::Program, Vec<lasm_ir::Diagnostic>> {
    let mut program = lower::lower(&parser::parse(src).map_err(|d| vec![d])?, src, abi)?;
    program.vector = program.vector.map(|_| vector_bits / 8);
    Ok(program)
}

pub fn ignored_directives(src: &str) -> usize {
    parser::parse(src).map_or(0, |items| lower::ignored(&items))
}

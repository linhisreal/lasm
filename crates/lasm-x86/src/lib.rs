mod avx512;
mod describe;
mod flags;
#[cfg(test)]
mod interp;
mod lower;
pub mod parser;
mod simd;
mod sse;
#[cfg(test)]
mod tests;
mod tiles;
mod x87;

pub fn compile(src: &str) -> Result<lasm_ir::Program, lasm_ir::Diagnostic> {
    compile_with(src, false)
}

pub fn compile_with(
    src: &str,
    check_addresses: bool,
) -> Result<lasm_ir::Program, lasm_ir::Diagnostic> {
    compile_report(src, check_addresses, false).map_err(|mut problems| problems.swap_remove(0))
}

pub fn compile_report(
    src: &str,
    check_addresses: bool,
    debug: bool,
) -> Result<lasm_ir::Program, Vec<lasm_ir::Diagnostic>> {
    lower::lower(
        parser::parse(src).map_err(|d| vec![d])?,
        src,
        check_addresses,
        debug,
    )
}

pub fn ignored_directives(src: &str) -> usize {
    parser::parse(src).map_or(0, |items| lower::ignored(&items))
}

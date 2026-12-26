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
    (parser::parse(src).map_err(|d| vec![d]))
        .and_then(|items| lower::lower(items, src, check_addresses, debug))
        .map_err(|mut problems| {
            if looks_intel(src) {
                problems.truncate(1);
                problems[0].help = Some(INTEL.to_string());
            }
            problems
        })
}

const INTEL: &str = "this looks like Intel syntax: put `.intel_syntax noprefix` on the first line \
                     (Compiler Explorer's \"Directives\" filter takes it away)";

fn looks_intel(src: &str) -> bool {
    // In AT&T syntax a register has a `%`.
    let named = |line: &str| {
        let first = line
            .trim()
            .split_once([' ', '\t'])
            .map_or("", |(_, rest)| rest);
        let first = first.split(',').next().unwrap_or("").trim();
        parser::register(first).is_some() || first.contains("PTR [")
    };
    !src.contains('%') && !src.contains(".intel_syntax") && src.lines().any(named)
}

pub fn ignored_directives(src: &str) -> usize {
    parser::parse(src).map_or(0, |items| lower::ignored(&items))
}

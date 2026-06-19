use super::*;

const TWO_BLOCKS: &str = "main:\n    movq $1, %rax\n    call print_u64\n    ret\nprint_u64:\n    leaq 23(%rdi), %rsi\n    movb $10, 0(%rsi)\n    ret\n";

fn table(out: &str) -> &str {
    let start = out.find("\tdebug = {").expect(out);
    let end = start + out[start..].find("\n\t},\n").unwrap() + 4;
    &out[start..end]
}

#[test]
fn debug_table_maps_blocks_to_lines() {
    let out = emit(&lasm_x86::compile(TWO_BLOCKS).unwrap(), "fib.s", &COMMENTED);
    insta::assert_snapshot!(table(&out));
}

#[test]
fn debug_table_without_comments_has_no_text() {
    let out = emit(&lasm_x86::compile(TWO_BLOCKS).unwrap(), "fib.s", &PLAIN);
    let t = table(&out);
    assert!(t.contains("lines = {"), "{t}");
    assert!(!t.contains("text = {"), "{t}");
}

#[test]
fn debug_build_keeps_registers_in_r_and_sets_pos() {
    let program = lasm_x86::compile(TWO_BLOCKS).unwrap();
    let out = emit(
        &program,
        "fib.s",
        &Options {
            debug: true,
            ..PLAIN
        },
    );
    insta::assert_snapshot!(out);
}

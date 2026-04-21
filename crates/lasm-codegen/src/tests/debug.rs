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

#[test]
fn debug_build_lists_call_instructions() {
    let out = emit(
        &lasm_x86::compile(TWO_BLOCKS).unwrap(),
        "fib.s",
        &Options {
            debug: true,
            ..PLAIN
        },
    );
    assert!(
        table(&out).contains("calls = {\n\t\t\t[0x80000004] = true,\n\t\t},"),
        "{}",
        table(&out)
    );
}

#[test]
fn loop_region_entries_cover_every_member_line() {
    let src = "main:\n    li t0, 0\n    li t1, 100\n    li a1, 0x1000\nloop:\n    addi t0, t0, 1\n    andi t2, t0, 1\n    beqz t2, even\n    addi a1, a1, 4\n    j next\neven:\n    lw a2, 0(a1)\n    li t3, 0x40000\n    add a1, a1, t3\nnext:\n    blt t0, t1, loop\n    li a0, 0\n    ret\n";
    let mut program = lasm_riscv::compile(src).unwrap();
    lasm_riscv::optimize(&mut program);
    let out = emit(&program, "loop.s", &PLAIN);
    let t = table(&out);
    assert!(out.contains("loops["), "{out}");
    assert!(t.contains("[0x8000000C] = { 6, 18 },"), "{t}");
}

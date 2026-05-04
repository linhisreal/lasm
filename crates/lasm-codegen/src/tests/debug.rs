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
fn debug_build_names_the_registers_of_divides_and_float_ops() {
    let src = "main:\n    movl $7, %eax\n    xorl %edx, %edx\n    movl $0, %ecx\n    divl %ecx\n    divsd %xmm1, %xmm0\n    ret\n";
    let out = emit(
        &lasm_x86::compile(src).unwrap(),
        "d.s",
        &Options {
            debug: true,
            ..PLAIN
        },
    );
    let t = table(&out);
    assert!(
        t.contains("divides = {\n\t\t\t[0x8000000C] = { dividend = { 4, 0 }, divisor = 2, set = 4 },\n\t\t},"),
        "{t}"
    );
    assert!(
        t.contains("floats = {\n\t\t\t[0x80000010] = { bits = 64, args = { 32, 36 } },\n\t\t},"),
        "{t}"
    );
}

#[test]
fn debug_build_lists_data_labels_and_float_writers() {
    let src = ".data\nmsg: .long 1\nend: .long 2\n.text\nmain:\n    addss %xmm1, %xmm0\n    paddd %xmm2, %xmm0\n    addsd %xmm1, %xmm3\n    ret\n";
    let out = emit(
        &lasm_x86::compile(src).unwrap(),
        "v.s",
        &Options {
            debug: true,
            ..PLAIN
        },
    );
    let t = table(&out);
    assert!(
        t.contains(
            "dataLabels = {\n\t\t\t[0x00001000] = \"msg\",\n\t\t\t[0x00001004] = \"end\",\n\t\t},"
        ),
        "{t}"
    );
    assert!(
        t.contains("floatViews = {\n\t\t\t[0x80000000] = { { 0x80000000, 32, \"f32\" }, { 0x80000004, 32, \"int\" }, { 0x80000008, 44, \"f64\" } },\n\t\t},"),
        "{t}"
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

#[test]
fn emit_blocks_gives_the_same_code_tagged_by_source() {
    let mut program = lasm_riscv::compile(BRANCHES).unwrap();
    lasm_riscv::optimize(&mut program);
    let out = emit(&program, "b.s", &PLAIN);
    let blocks = emit_blocks(&program, &PLAIN);
    assert_eq!(blocks[0].0, program.blocks[0].addr);
    let mut tags = std::collections::BTreeSet::new();
    for (_, lines) in &blocks {
        let text: String = lines.iter().map(|(_, l)| format!("{l}\n")).collect();
        assert!(out.contains(&text), "{text}\nnot in\n{out}");
        tags.extend(lines.iter().filter_map(|(t, _)| *t));
    }
    let sources: std::collections::BTreeSet<u32> = (program.blocks.iter())
        .flat_map(|b| &b.ops)
        .filter_map(|o| match o {
            Op::Source(i) => Some(*i),
            _ => None,
        })
        .collect();
    assert_eq!(tags, sources);
}

#[test]
fn debug_build_names_the_flag_bits() {
    let debug = Options {
        debug: true,
        ..PLAIN
    };
    let x86 = emit(&lasm_x86::compile(TWO_BLOCKS).unwrap(), "f.s", &debug);
    assert!(
        table(&x86).contains(
            "flags = { 168, { \"carry\", \"zero\", \"sign\", \"overflow\", \"parity\" } },"
        ),
        "{x86}"
    );
    let riscv = emit(
        &lasm_riscv::compile("main:\n ret\n").unwrap(),
        "f.s",
        &debug,
    );
    assert!(!table(&riscv).contains("flags ="), "{riscv}");
}

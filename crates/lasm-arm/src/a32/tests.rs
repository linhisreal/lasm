use std::path::Path;

use crate::interp::{A32, Run, execute};

fn run(src: &str) -> Result<Run, String> {
    let program =
        super::compile(src).map_err(|d| format!("{}:{}: {}", d.line, d.col, d.message))?;
    lasm_ir::check::check(&program)?;
    let mut optimized = program.clone();
    lasm_ir::opt::run(&mut optimized);
    lasm_ir::check::check(&optimized)?;
    let plain = execute(&program, &A32)?;
    let fast = execute(&optimized, &A32)?;
    if plain != fast {
        return Err(format!("optimized run differs: {plain:?} vs {fast:?}"));
    }
    Ok(plain)
}

fn returns(body: &str) -> i32 {
    run(&format!("main:\n{body}\n    bx lr\n")).unwrap().exit
}

#[test]
fn programs() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../tests/programs/arm");
    let mut inputs: Vec<_> = [root.clone(), root.join("c")]
        .iter()
        .flat_map(|dir| std::fs::read_dir(dir).unwrap())
        .map(|e| e.unwrap().path())
        .filter(|p| p.extension().is_some_and(|e| e == "s"))
        .collect();
    inputs.sort();
    assert!(!inputs.is_empty());
    let mut failures = Vec::new();
    for input in &inputs {
        let src = std::fs::read_to_string(input).unwrap();
        let stem = input.file_stem().unwrap().to_string_lossy().into_owned();
        let program = stem.split('-').next().unwrap();
        // The interpreter has no f16, bf16, exception flags, hashes, heap, input, clock or run-time code.
        if matches!(
            program,
            "fenv"
                | "heap"
                | "status"
                | "half"
                | "bf16"
                | "halves"
                | "fmlal"
                | "fmlal_control"
                | "extensions"
                | "made_code"
                | "made_thread"
                | "callbacks"
                | "usage"
                | "changed_copy"
                | "changed_copy_thumb"
                | "fork_written"
                | "fault_flags"
                | "fault_flags_thumb"
                | "threads_written"
                | "fork_in_handler_written"
                | "patched_pool"
                | "patched_pool_thumb"
                | "neon_handwritten"
                | "standard_streams"
        ) {
            continue;
        }
        let expected = std::fs::read_to_string(input.with_file_name(format!("{program}.out")))
            .unwrap_or_default();
        let exit = src
            .lines()
            .next()
            .and_then(|l| l.strip_prefix("# exit:"))
            .map_or(0, |c| c.trim().parse().unwrap());
        match run(&src) {
            Ok(run) if String::from_utf8_lossy(&run.out) == expected && run.exit == exit => {}
            Ok(run) => {
                let out = String::from_utf8_lossy(&run.out);
                let first = (out.lines().zip(expected.lines()).enumerate())
                    .find(|(_, (got, want))| got != want);
                failures.push(format!(
                    "{stem}: exited {}, expected {exit}; first wrong line {first:?}",
                    run.exit
                ));
            }
            Err(e) => failures.push(format!("{stem}: {e}")),
        }
    }
    assert!(failures.is_empty(), "{}", failures.join("\n"));
}

#[test]
fn conditional_instructions_run_only_when_their_test_holds() {
    assert_eq!(
        returns("    mov r0, #1\n    cmp r0, #2\n    movlt r0, #7\n    movge r0, #9"),
        7
    );
    assert_eq!(
        returns("    mov r0, #5\n    cmp r0, #5\n    cmpne r0, #9\n    moveq r0, #3"),
        3
    );
    assert_eq!(
        returns("    mov r1, #0\n    mov r0, #4\n    cmp r0, #4\n    ldrne r0, [r1]"),
        4
    );
}

#[test]
fn logical_flags_take_carry_from_the_shifter() {
    // `movs` with `lsl #1` moves bit 31 into C; `adc` then adds it.
    assert_eq!(
        returns(
            "    mov r1, #0x80000001\n    movs r2, r1, lsl #1\n    mov r0, #0\n    adc r0, r0, #0"
        ),
        1
    );
    assert_eq!(
        returns(
            "    mov r1, #0\n    cmp r1, #0\n    mov r3, #0\n    movs r2, r1, lsr r3\n    mov r0, #0\n    adc r0, r0, #0"
        ),
        1
    );
    assert_eq!(
        returns(
            "    mov r1, #0x80000000\n    mov r3, #40\n    lsl r0, r1, r3\n    movs r2, r1, lsr #32\n    adc r0, r0, #2"
        ),
        3
    );
}

#[test]
fn pc_reads_as_the_address_plus_eight_and_writes_jump() {
    assert_eq!(
        returns("    mov r0, pc\n    sub r0, r0, pc\n    add r0, r0, #12"),
        8
    );
    assert_eq!(
        returns("    push {lr}\n    bl 1f\n    pop {pc}\n1:\n    mov r0, #6\n    mov pc, lr"),
        6
    );
}

#[test]
fn reports_unsupported() {
    let err = super::compile("main:\n    frob r0\n").unwrap_err();
    assert_eq!(
        (err.line, err.message.as_str()),
        (2, "`frob` is not supported yet")
    );
}

#[test]
fn literal_pools_in_text_are_data() {
    let src = "
main:
    mov r1, #2
    ldr r0, .LCPI0_0
.LPC0_0:
    add r0, pc, r0
    ldr r0, [r0, r1, lsl #2]
    ldr r1, .Lnum
    add r0, r0, r1
    bx lr
    .p2align 2
.LCPI0_0:
    .long .Ltable-(.LPC0_0+8)
.Lnum:
    .long 1000
    .section .rodata
.Ltable:
    .long 5, 6, 7, 8
";
    assert_eq!(run(src).unwrap().exit, 1007);
}

#[test]
fn add_pc_jumps_into_a_branch_table() {
    let table = "    mov r1, #2
    cmp r1, #3
    addls pc, pc, r1, lsl #2
    b 9f
    b 1f
    b 2f
    b 3f
    b 4f
1:  mov r0, #10
    bx lr
2:  mov r0, #20
    bx lr
3:  mov r0, #30
    bx lr
4:  mov r0, #40
    bx lr
9:  mov r0, #99";
    assert_eq!(returns(table), 30);
}

#[test]
fn every_memory_helper_name_links() {
    for f in ["memcpy", "memmove", "memset", "memclr"] {
        for size in ["", "4", "8"] {
            let (r1, r2, expected) = match f {
                "memset" => ("mov r1, #8", "mov r2, #7", 7),
                "memclr" => ("mov r1, #8", "mov r2, #7", 0),
                _ => ("ldr r1, =from", "mov r2, #8", 5),
            };
            let src = format!(
                "    .data\nfrom: .byte 1, 2, 3, 4, 5, 6, 7, 8\nto: .word -1, -1\n    .text
main:
    push {{r4, lr}}
    ldr r0, =to
    {r1}
    {r2}
    bl __aeabi_{f}{size}
    ldr r0, =to
    ldrb r0, [r0, #4]
    pop {{r4, pc}}\n"
            );
            let exit = run(&src).map(|r| r.exit);
            assert_eq!(exit, Ok(expected), "__aeabi_{f}{size}");
        }
    }
}

#[test]
fn neon_reports_operands_that_do_not_fit() {
    for (line, message) in [
        ("vadd.i32 q0, q1, d2", "the register has the wrong size"),
        ("vmull.s16 d0, d1, d2", "the register has the wrong size"),
        ("vmla.i16 q0, q1, d2[4]", "the lane is past the register"),
        ("vadd.i32 s0, s1, s2", "`vadd.i32` is not supported yet"),
        ("vmull.p16 q0, d0, d1", "`vmull.p16` is not supported yet"),
        (
            "vld2.8 {d0, d1, d2}, [r0]",
            "the register list doesn't fit this instruction",
        ),
        (
            "vld2.8 {d0[1], d1[2]}, [r0]",
            "every register must name the same lane",
        ),
    ] {
        let found = super::compile(&format!("main:\n    {line}\n    bx lr\n")).unwrap_err();
        assert_eq!(found.message, message, "{line}");
    }
}

#[test]
fn a_dot_is_the_address_of_its_own_line() {
    let src = "
    .data
    .word 7
    .set .LANCHOR0, . + 0
    .word 11, 12
gap: .word ., . - .LANCHOR0
    .text
main:
    ldr r1, =.LANCHOR0
    ldr r0, [r1, #4]
    ldr r1, =gap
    ldr r2, [r1]
    sub r2, r2, r1
    ldr r1, [r1, #4]
    add r0, r0, r1
    add r0, r0, r2
    bx lr
";
    assert_eq!(run(src).unwrap().exit, 12 + 12);
}

#[test]
fn pic_code_reads_the_got() {
    let src = "
    .data
g:  .word 40
    .text
main:
    push {r4, lr}
    ldr r4, .L4
    ldr r2, .L4+4
.LPIC0:
    add r4, pc, r4
    ldr r2, [r4, r2]
    ldr r0, [r2]
    ldr r3, .L4+8
    add r3, r4, r3
    ldr r3, [r3]
    add r0, r0, r3
    ldr r3, .Lclang
.LPC0_0:
    ldr r3, [pc, r3]
    blx r3
    bl two(PLT)
    pop {r4, pc}
two:
    add r0, r0, #2
    bx lr
    .align 2
.L4:
    .word _GLOBAL_OFFSET_TABLE_-(.LPIC0+8)
    .word g(GOT)
    .word g(GOTOFF)
.Lclang:
.Ltmp0:
    .long two(GOT_PREL)-((.LPC0_0+8)-.Ltmp0)
";
    assert_eq!(run(src).unwrap().exit, 84);
}

#[test]
fn libgcc_bit_helpers_link() {
    for (body, expected) in [
        ("mov r0, #0x1000\n bl __clzsi2", 19),
        ("mov r0, #1\n mov r1, #0\n bl __clzdi2", 63),
        ("mov r0, #0\n mov r1, #8\n bl __clzdi2", 28),
        ("mov r0, #0x1000\n bl __ctzsi2", 12),
        ("mov r0, #0\n mov r1, #8\n bl __ctzdi2", 35),
        ("mov r0, #6\n mov r1, #0\n bl __ctzdi2", 1),
        ("mov r0, #0x05000000\n bl __bswapsi2", 5),
        ("mov r0, #0\n mov r1, #0x05000000\n bl __bswapdi2", 5),
        ("mvn r0, #15\n bl __popcountsi2", 28),
        ("mvn r0, #15\n mov r1, #3\n bl __popcountdi2", 30),
        ("mov r0, #7\n bl __paritysi2", 1),
        ("mov r0, #7\n mov r1, #1\n bl __paritydi2", 0),
        ("mov r0, #0\n bl __ffssi2", 0),
        ("mov r0, #8\n bl __ffssi2", 4),
        ("mov r0, #0\n mov r1, #1\n bl __ffsdi2", 33),
        ("mov r0, #0\n mov r1, #0\n bl __ffsdi2", 0),
    ] {
        let src = format!("main:\n push {{r4, lr}}\n {body}\n pop {{r4, pc}}\n");
        assert_eq!(run(&src).map(|r| r.exit), Ok(expected), "{body}");
    }
}

#[test]
fn thumb_instructions_have_the_assemblers_size() {
    let cases = [
        (
            2,
            "
            adds r0, r1, r2
            add r0, r0, r8
            add r8, r8, r1
            adds r0, r1, #7
            adds r0, r0, #255
            add r0, sp, #1020
            add sp, sp, #508
            sub sp, #8
            ands r0, r0, r1
            ands r0, r1, r0
            subs r0, r1, r0
            rsbs r0, r1, #0
            muls r0, r1, r0
            lsls r0, r1, #31
            lsls r0, r0, r1
            rors r0, r0, r1
            movs r0, #255
            mov r0, r8
            mvns r0, r1
            cmp r0, #255
            cmp r8, r0
            tst r0, r1
            uxtb r0, r1
            rev r0, r1
            ldr r0, [r2, #124]
            ldr r0, [sp, #1020]
            ldrb r0, [r2, #31]
            ldrh r0, [r2, #62]
            ldrsb r0, [r2, r1]
            push {r1, lr}
            pop {r1, pc}
            ldmia r0!, {r1}
            stmia r0!, {r1, r2}
            ldmia sp!, {r1, r2}
            nop
            bx lr
            blx r3
            udf #1
            svc #0
            add r0, pc, #4
            add r0, pc
            add r8, pc
            ldr r0, [pc, #4]
            mov r0, pc
            b near
            beq near
            cbz r0, near
            ldr r0, =0x12345678
",
        ),
        (
            4,
            "
            add r0, r1, r2
            adds r0, r1, #8
            adds r0, r0, #256
            add r0, sp, #6
            add sp, sp, #512
            and r0, r0, r1
            mul r0, r1, r0
            lsl r0, r1, #3
            rors r0, r1, #1
            mov r0, #5
            movs r0, r8
            cmp r0, #256
            cmp r8, #1
            teq r0, r1
            uxtb r0, r8
            clz r0, r1
            ldr r0, [r2, #128]
            ldrb r0, [r2, #32]
            ldrh r0, [r2, #1]
            ldrsb r0, [r2]
            str r0, [r2], #4
            ldrd r0, r1, [r2]
            push {r8}
            pop {r1, lr}
            ldmia r0, {r1, r2}
            stmdb sp!, {r1, lr}
            nop.w
            dmb ish
            movw r0, #4
            udiv r0, r1, r2
            vadd.f32 s0, s1, s2
            add.w r0, r0, r1
            ldr r8, [pc, #4]
            bl near
            b.w near
            ldr r0, =5
            ldr r0, =0x1234
            ldr r8, =0x12345678
",
        ),
    ];
    for (want, code) in cases {
        for line in code.lines().filter(|l| !l.trim().is_empty()) {
            let src = format!(".thumb\nmain:\n{line}\nnear: nop\n");
            let items = crate::a64::parser::parse_as(&src, crate::common::Isa::A32).unwrap();
            let items = super::native::arrange(items, crate::common::Isa::A32);
            let at = items
                .iter()
                .position(|i| matches!(i.kind, lasm_asm::ItemKind::Instr(_)))
                .unwrap();
            let sizes = super::native::sizes(&items, items.len());
            assert_eq!(sizes[at], want, "{line}");
        }
    }
}

#[test]
fn an_undefined_got_symbol_names_its_line() {
    let src = "
main:
    ldr r0, .L1
    bx lr
.L1:
    .word nowhere(GOT)
";
    assert!(run(src).unwrap_err().starts_with("6:"));
}

#[test]
fn code_without_pc_arithmetic_keeps_the_plain_layout() {
    let plain = super::compile(".thumb\nmain:\n movs r0, #1\n bx lr\n").unwrap();
    assert_eq!(plain.entry, lasm_ir::TEXT_BASE);
    let native = super::compile(".thumb\nmain:\n mov r0, pc\n bx lr\n").unwrap();
    assert_eq!(native.entry, lasm_ir::DATA_BASE);
}

#[test]
fn no_two_blocks_share_an_address() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../tests/programs/arm/pc.s");
    let program = super::compile(&std::fs::read_to_string(root).unwrap()).unwrap();
    let mut seen = std::collections::HashSet::new();
    for b in &program.blocks {
        assert!(seen.insert(b.addr), "two blocks at {:#x}", b.addr);
    }
}

#[test]
fn running_into_data_in_text_traps() {
    let src = "main:\n add r1, pc, #0\n mov r0, #1\n .word 7\n bx lr\n";
    let error = run(src).unwrap_err();
    assert!(error.contains("ran into data"), "{error}");
}

#[test]
fn a_literal_can_be_in_two_pools() {
    let src = "main:\n ldr r1, [pc]\n ldr r0, =0x12345678\n b 1f\n .ltorg\n1: ldr r2, =0x12345678\n bx lr\n";
    let program = super::compile(src).unwrap();
    let word = 0x1234_5678u32.to_le_bytes();
    assert_eq!(program.data.chunks(4).filter(|w| *w == word).count(), 2);
}

#[test]
fn native_text_starts_aligned_and_so_does_arm_code_after_thumb() {
    let src = ".data\nx: .byte 1, 2, 3\n.text\n.thumb\nmain:\n ldr r0, [pc]\n nop\n nop\n.arm\nf: bx lr\n";
    let program = super::compile(src).unwrap();
    assert_eq!(program.entry, 0x1004);
    assert_eq!(
        program.data[4..],
        [0, 0x48, 0, 0xBF, 0, 0xBF, 0, 0, 0x1E, 0xFF, 0x2F, 0xE1]
    );
}

#[test]
fn alignment_in_code_is_filled_with_nops() {
    let code = |src: &str| super::compile(src).unwrap().data;
    let arm = code("main:\n ldr r0, [pc]\n .balign 8\n bx lr\n");
    assert_eq!(arm[4..8], [0x00, 0xF0, 0x20, 0xE3]);
    let old = code(".arch armv5t\nmain:\n ldr r0, [pc]\n .balign 8\n bx lr\n");
    assert_eq!(old[4..8], [0x00, 0x00, 0xA0, 0xE1]);
    let thumb = code(".thumb\nmain:\n ldr r0, [pc]\n .balign 8\n bx lr\n");
    assert_eq!(thumb[2..8], [0x00, 0xBF, 0xAF, 0xF3, 0x00, 0x80]);
    let filled = code("main:\n ldr r0, [pc]\n .balign 8, 0xAA\n bx lr\n");
    assert_eq!(filled[4..8], [0xAA; 4]);
}

#[test]
fn a_function_section_starts_as_aligned_as_its_widest_part() {
    let src = ".thumb
.section .text.one,\"ax\"
one:
    b.w one
.section .text.two,\"ax\"
two:
    movs r0, #0
    .align 3
wide:
    nop
";
    let at = crate::a64::constants::label_addresses(src, crate::common::Isa::A32).unwrap();
    assert_eq!(at["two"] - at["one"], 8);
    assert_eq!(at["wide"] - at["two"], 8);
}

#[test]
fn reading_code_gets_the_native_layout() {
    let entry = |body: &str| {
        let src = format!("main:\n{body}\n bx lr\nother:\n bx lr\n");
        super::compile(&src).unwrap().entry
    };
    assert_eq!(
        entry(" ldr r0, =other\n bl other\n ldr r1, [r2]"),
        lasm_ir::TEXT_BASE
    );
    for body in [
        " ldr r1, =other\n ldr r0, [r1]",
        " movw r1, #:lower16:other\n movt r1, #:upper16:other\n ldrb r0, [r1, #1]",
        " adr r1, other\n bic r1, r1, #1\n ldmia r1!, {r2, r3}",
        " ldr r1, =other\n str r1, [sp, #4]\n ldr r3, [sp, #4]\n ldrh r0, [r3]",
        " ldr r1, =other\n bl memcpy",
        " ldr r3, 1f\n0: add r3, pc, r3\n ldr r2, 2f\n ldr r4, [r3, r2]\n ldr r0, [r4]\n bx lr
1: .word _GLOBAL_OFFSET_TABLE_-(0b+8)\n2: .word other(GOT)",
        " ldr r1, 1f\n.Lp: ldr r1, [pc, r1]\n ldr r0, [r1]\n bx lr\n1:\n.Lt: .word other(GOT_PREL)-((.Lp+8)-.Lt)",
        " ldr r1, 1f\n0: add r1, pc, r1\n ldrb r0, [r1], #1\n bx lr\n1: .word other-(0b+8)\n2:",
        " ldr r2, =t\n ldr r1, [r2, r3, lsl #2]\n ldrh r0, [r1]\n bx lr\n .data\nt: .word 0, other\n .text",
        " ldr r2, =t\n ldm r2!, {r3, r4}\n ldr r5, [r2, #4]\n ldr r0, [r5]\n bx lr\n .data
t: .word 0, 1, 2, other\n .text",
        " ldr r1, =other\n push {r1, r2}\n pop {r3, r4}\n ldr r0, [r3]",
        " ldr r1, =t\n vldmia r1, {d16-d17}\n vst1.32 {d16-d17}, [sp]\n ldr r3, [sp, #12]\n ldr r0, [r3]
 bx lr\n .data\nt: .word 0, 1, 2, other\n .text",
        " ldr r1, =t\n mov r0, sp\n mov r2, #8\n bl memcpy\n ldr r3, [sp, #4]\n ldr r0, [r3]\n bx lr
 .data\nt: .word 0, other\n .text",
        " bl get\n ldr r0, [r0]\n bx lr\nget: ldr r0, =other\n bx lr",
        " ldr r2, =t\n ldrd r0, [r2]\n blx r0\n bx lr\nget: ldr r0, [r1]\n bx lr
 .data\nt: .word get, other\n .text",
        // Arguments kept below those in memory, as a variadic function does.
        " ldr r3, =other\n ldr r2, =v\n str r3, [sp, #-8]!\n bl last\n bx lr
last: push {r0, r1, r2, r3}\n add r1, sp, #4\n1: ldr r2, [r1], #4\n subs r0, r0, #1\n bne 1b
 ldr r0, [r2]\n add sp, sp, #16\n bx lr\n .bss\nv: .skip 4\n .text",
        " push {r0, r1, r2, lr}\n mov r0, sp\n bl fill\n ldr r1, [sp, #4]\n ldr r0, [r1]\n add sp, sp, #12
 pop {pc}\nfill: ldr r2, =other\n stm r0, {r1, r2}\n bx lr",
    ] {
        assert_ne!(entry(body), lasm_ir::TEXT_BASE, "{body}");
    }
}

#[test]
fn a_mode_set_in_another_section_holds_in_text() {
    let src = "main:\n adr r1, f\n ldr r0, [r1]\n bx lr\n.section .note.GNU-stack,\"\"\n.thumb\n\
        .text\nf: movs r3, #1\n movs r4, #2\n bx lr\n";
    assert_eq!(run(src).unwrap().exit, 0x2402_2301);
}

#[test]
fn a_length_over_thumb_code_is_the_assemblers() {
    let program = |code: &str| {
        let src =
            format!(".thumb\nmain:\n mov r0, #(b - a)\n bx lr\na:\n{code}\nb:\n nop\n bx lr\n");
        run(&src).map(|r| r.exit)
    };
    assert_eq!(program(".word 1, 2"), Ok(8));
    assert_eq!(program(" adds r0, #1"), Ok(2));
    assert_eq!(program(" add r8, r9, #(b - a)\n adds r0, #1"), Ok(6));
    assert_eq!(returns(" mov r0, #(b - a)\n bx lr\na:\n nop\n nop\nb:"), 8);
}

#[test]
fn vldr_loads_a_literal() {
    let body = " vldr d1, =0x3ff8000000000000\n vldr s0, =0x40000000\n vcvt.f64.f32 d0, s0
 vadd.f64 d0, d0, d1\n vadd.f64 d0, d0, d0\n vcvt.s32.f64 s0, d0\n vmov r0, s0";
    assert_eq!(returns(body), 7);
}

#[test]
fn a_program_that_changes_its_code_keeps_the_thumb_bit() {
    let program = |body: &str| {
        let src = format!(
            ".thumb\n.thumb_func\nmain:\n push {{r4, lr}}\n{body}\n.thumb_func\nmap:\n mov r2, #7
 mov r7, #192\n svc #0\n bx lr\n"
        );
        assert!(super::compile(&src).unwrap().rewrites.is_some());
        run(&src).unwrap().exit
    };
    let link = " bl link\n and r0, r0, #1\n pop {r4, pc}\n.thumb_func\nlink:\n mov r0, lr\n bx lr";
    assert_eq!(program(link), 1);
    let table = " movs r0, #1\n bl __gnu_thumb1_case_uqi\n.Lt: .byte (.La - .Lt) / 2
 .byte (.Lb - .Lt) / 2\n.La: movs r0, #5\n pop {r4, pc}\n.Lb: movs r0, #6\n pop {r4, pc}";
    assert_eq!(program(table), 6);
}

#[test]
fn every_library_function_links() {
    let calls = [
        include_str!("prelude.s"),
        include_str!("libc.s"),
        include_str!("libstdc++.s"),
        include_str!("cow.s"),
    ]
    .into_iter()
    .flat_map(str::lines)
    .filter_map(|line| line.strip_suffix(':'))
    .filter(|name| name.starts_with(|c: char| c == '_' || c.is_alphabetic()))
    .filter(|name| !name.contains('.') && !name.ends_with("_throws"))
    .map(|name| format!("    b {name}\n"))
    .collect::<String>();
    super::compile(&format!("main:\n{calls}")).unwrap();
    super::compile(&format!("main:\n vmov.f32 s0, s1\n{calls}")).unwrap();
}

#[test]
fn ldrd_loads_from_a_label() {
    for mode in [".arm", ".thumb"] {
        for load in [
            "ldrd r0, r1, pair",
            "ldrd r0, pair",
            "ldrd r0, r1, pair - 8 + 8",
        ] {
            let src = format!(
                "{mode}\nmain:\n    {load}\n    sub r0, r0, r1\n    bx lr\n    .balign 8\npair: .word 50, 8\n"
            );
            assert_eq!(run(&src).unwrap().exit, 42, "{mode} {load}");
            let native = src.replace("main:\n", "main:\n    mov r2, pc\n");
            assert_eq!(run(&native).unwrap().exit, 42, "{mode} {load}");
        }
    }
}

#[test]
fn thumb_set_names_a_function_again() {
    let src = ".thumb\nmain:\n    push {lr}\n    bl g\n    pop {pc}\n    .thumb_func\nf:  movs r0, #9\n    bx lr\n    .thumb_set g, f";
    assert_eq!(run(src).unwrap().exit, 9);
}

#[test]
fn gnu2_thread_locals() {
    let body = "    mrc p15, 0, r4, c13, c0, 3\n    ldr r0, .L1\n.LPIC2:\n    bl v(tlscall)\n    ldr r0, [r4, r0]\n    bx lr\n.L1:\n    .word v(tlsdesc) + (. - .LPIC2 + 1)\n    .section .tdata\nv:  .word 6\n    .text\nf:";
    assert_eq!(returns(body), 6);
}

#[test]
fn unwinding_tables_are_left_out() {
    let src = "main:\n.fnstart\nmov r0, #7\nbx lr\n.personality __gxx_personality_v0\n.handlerdata\n.p2align 2\n.Lt:\n.uleb128 .Le-main\n.long nowhere(target2)\n.fnend\nnext:\n.fnstart\n.Le: bx lr\n.fnend";
    assert_eq!(run(src).unwrap().exit, 7);
}

#[test]
fn target2_is_the_distance_to_a_slot() {
    let src = "main:\nldr r0, =x\nldr r1, [r0]\nldr r1, [r0, r1]\nldr r0, [r1]\nbx lr\n.data\nx: .long y(target2)\ny: .long 9";
    assert_eq!(run(src).unwrap().exit, 9);
}

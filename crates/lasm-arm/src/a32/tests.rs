//! Runs A32 programs through the IR interpreter, plain and optimized.

use std::path::Path;

use crate::interp::{A32, Run, execute};

fn run(src: &str) -> Result<Run, String> {
    let program =
        super::compile(src).map_err(|d| format!("{}:{}: {}", d.line, d.col, d.message))?;
    lasm_ir::check::check(&program)?;
    let mut optimized = program.clone();
    super::optimize(&mut optimized);
    lasm_ir::check::check(&optimized)?;
    let plain = execute(&program, &A32)?;
    let fast = execute(&optimized, &A32)?;
    if plain != fast {
        return Err(format!("optimized run differs: {plain:?} vs {fast:?}"));
    }
    Ok(plain)
}

// Runs `body` as `main` and returns its exit code, the low byte of r0 as an i32.
fn returns(body: &str) -> i32 {
    run(&format!("main:\n{body}\n    bx lr\n")).unwrap().exit
}

/// Every program in `tests/programs/arm`, with its `.out` and `# exit:` line.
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
    // A conditional flag setter keeps the old flags when it doesn't run.
    assert_eq!(
        returns("    mov r0, #5\n    cmp r0, #5\n    cmpne r0, #9\n    moveq r0, #3"),
        3
    );
    // A conditional load is skipped, so its bad address never traps.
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
    // A shift by a register of 0 keeps C.
    assert_eq!(
        returns(
            "    mov r1, #0\n    cmp r1, #0\n    mov r3, #0\n    movs r2, r1, lsr r3\n    mov r0, #0\n    adc r0, r0, #0"
        ),
        1
    );
    // A shift by 32 or more clears the value; lsr #32 moves bit 31 to C.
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
fn loads_based_on_pc_need_a_label() {
    let err = super::compile("main:\n    ldr r0, [pc, #4]\n    bx lr\n").unwrap_err();
    assert_eq!(err.line, 2);
    assert!(err.message.contains("label"), "{}", err.message);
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
        ("vmull.p64 q0, d0, d1", "`vmull.p64` is not supported yet"),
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
fn thumb_code_cannot_copy_pc() {
    let found = super::compile("    .thumb\nmain:\n    mov r0, pc\n    bx lr\n").unwrap_err();
    assert!(found.message.contains("use `adr`"), "{}", found.message);
}

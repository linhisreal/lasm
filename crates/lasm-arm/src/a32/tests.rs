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
    let mut inputs: Vec<_> = std::fs::read_dir(&root)
        .unwrap()
        .map(|e| e.unwrap().path())
        .filter(|p| p.extension().is_some_and(|e| e == "s"))
        .collect();
    inputs.sort();
    assert!(!inputs.is_empty());
    let mut failures = Vec::new();
    for input in &inputs {
        let src = std::fs::read_to_string(input).unwrap();
        let stem = input.file_stem().unwrap().to_string_lossy().into_owned();
        let expected = std::fs::read_to_string(input.with_extension("out")).unwrap_or_default();
        let exit = src
            .lines()
            .next()
            .and_then(|l| l.strip_prefix("# exit:"))
            .map_or(0, |c| c.trim().parse().unwrap());
        match run(&src) {
            Ok(run) if String::from_utf8_lossy(&run.out) == expected && run.exit == exit => {}
            Ok(run) => failures.push(format!(
                "{stem}: printed {:?} and exited {}, expected {expected:?} and {exit}",
                String::from_utf8_lossy(&run.out),
                run.exit
            )),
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

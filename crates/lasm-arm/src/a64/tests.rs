use std::path::Path;

use lasm_ir::{Op, Program, Reg, TagOp, Value};

use crate::interp::Run;

fn execute(program: &Program) -> Result<Run, String> {
    crate::interp::execute(program, &crate::interp::A64)
}

fn run(src: &str) -> Result<Run, String> {
    let program =
        super::compile(src).map_err(|d| format!("{}:{}: {}", d.line, d.col, d.message))?;
    lasm_ir::check::check(&program)?;
    let mut optimized = program.clone();
    lasm_ir::opt::run(&mut optimized);
    lasm_ir::check::check(&optimized)?;
    let plain = execute(&program)?;
    let fast = execute(&optimized)?;
    if plain != fast {
        return Err(format!("optimized run differs: {plain:?} vs {fast:?}"));
    }
    Ok(plain)
}

fn output(src: &str) -> String {
    let run = run(src).unwrap();
    String::from_utf8(run.out).unwrap()
}

fn exit_code(src: &str) -> i32 {
    run(src).unwrap().exit
}

fn returns(body: &str) -> u64 {
    let src = format!("main:\n{body}\n    ret\n");
    let program = super::compile(&src).unwrap();
    let mut results = Vec::new();
    for optimize in [false, true] {
        // The exit code is only x0's low word, so a second run names the high one as the exit slot.
        let mut words = [0u64; 2];
        for (w, word) in words.iter_mut().enumerate() {
            let mut probe = program.clone();
            probe.exit = Reg(w as u16);
            if optimize {
                lasm_ir::opt::run(&mut probe);
            }
            *word = execute(&probe).unwrap().exit as u32 as u64;
        }
        results.push(words[0] | words[1] << 32);
    }
    assert_eq!(results[0], results[1], "optimized run differs for\n{src}");
    results[0]
}

#[test]
fn hello() {
    let src = "
    .data
msg: .ascii \"hi\\n\"
    .text
_start:
    mov x0, #1
    adrp x1, msg
    add x1, x1, :lo12:msg
    mov x2, #3
    mov x8, #64
    svc #0
    mov x0, #7
    mov x8, #93
    svc #0
";
    let run = run(src).unwrap();
    assert_eq!((run.out.as_slice(), run.exit), (&b"hi\n"[..], 7));
}

#[test]
fn moves_and_wide_arithmetic() {
    assert_eq!(returns("    mov x0, #-1"), u64::MAX);
    assert_eq!(returns("    mov w0, #-1"), 0xFFFF_FFFF);
    assert_eq!(
        returns("    movz x0, #0x1234, lsl #32\n    movk x0, #0x5678, lsl #16"),
        0x1234_5678_0000
    );
    assert_eq!(returns("    movn x0, #0"), u64::MAX);
    assert_eq!(returns("    mov x1, #-1\n    add x0, x1, #2"), 1);
    assert_eq!(returns("    mov x1, #0\n    sub x0, x1, #1"), u64::MAX);
    assert_eq!(returns("    mov x1, #3\n    sub w0, w1, #5"), 0xFFFF_FFFE);
    assert_eq!(
        returns("    mov x1, #1\n    add x0, x1, x1, lsl #40"),
        (1 << 40) + 1
    );
    assert_eq!(
        returns("    mov w1, #-2\n    mov x2, #10\n    add x0, x2, w1, sxtw"),
        8
    );
    assert_eq!(
        returns("    mov w1, #-2\n    mov x2, #10\n    add x0, x2, w1, uxtw #1"),
        10 + 0x1_FFFF_FFFC
    );
    assert_eq!(
        returns("    ldr x1, =0x123456789abcdef0\n    neg x0, x1"),
        0x1234_5678_9abc_def0u64.wrapping_neg()
    );
    assert_eq!(returns("    mov x1, #0xff00\n    mvn x0, x1"), !0xff00);
}

#[test]
fn shifts_and_bits() {
    let v = "    ldr x1, =0xF0E0D0C0B0A09080\n";
    for (k, op) in [
        (0, "lsl"),
        (4, "lsl"),
        (32, "lsl"),
        (36, "lsl"),
        (63, "lsr"),
        (8, "asr"),
        (40, "asr"),
        (12, "ror"),
        (44, "ror"),
    ] {
        let expected = {
            let x = 0xF0E0D0C0B0A09080u64;
            match op {
                "lsl" => x << k,
                "lsr" => x >> k,
                "asr" => ((x as i64) >> k) as u64,
                _ => x.rotate_right(k),
            }
        };
        assert_eq!(
            returns(&format!("{v}    {op} x0, x1, #{k}")),
            expected,
            "{op} {k}"
        );
        assert_eq!(
            returns(&format!("{v}    mov x2, #{}\n    {op} x0, x1, x2", k + 64)),
            expected,
            "{op} by register {k}"
        );
    }
    assert_eq!(returns(&format!("{v}    ubfx x0, x1, #28, #12")), 0xC0B);
    assert_eq!(returns(&format!("{v}    sbfx x0, x1, #60, #4")), u64::MAX);
    assert_eq!(
        returns(&format!("{v}    ubfiz x0, x1, #40, #8")),
        0x80 << 40
    );
    assert_eq!(
        returns(&format!("{v}    mov x0, #0\n    bfi x0, x1, #4, #8")),
        0x800
    );
    assert_eq!(
        returns(&format!("{v}    mov x0, #-1\n    bfxil x0, x1, #0, #16")),
        0xFFFF_FFFF_FFFF_9080
    );
    assert_eq!(returns(&format!("{v}    clz x0, x1")), 0);
    assert_eq!(returns("    mov x1, #1\n    clz x0, x1"), 63);
    assert_eq!(returns(&format!("{v}    rev x0, x1")), 0x8090A0B0C0D0E0F0);
    assert_eq!(
        returns(&format!("{v}    rbit x0, x1")),
        0xF0E0D0C0B0A09080u64.reverse_bits()
    );
    assert_eq!(
        returns(&format!("{v}    sxtb x0, w1")),
        0xFFFF_FFFF_FFFF_FF80
    );
    assert_eq!(returns(&format!("{v}    sxth w0, w1")), 0xFFFF_9080);
    assert_eq!(
        returns(&format!("{v}    extr x0, x1, x1, #8")),
        0x80F0E0D0C0B0A090
    );
}

#[test]
fn multiply_and_divide() {
    let pair = "    ldr x1, =0xFEDCBA9876543210\n    ldr x2, =0x0123456789ABCDEF\n";
    let (a, b) = (0xFEDCBA9876543210u64, 0x0123456789ABCDEFu64);
    assert_eq!(
        returns(&format!("{pair}    mul x0, x1, x2")),
        a.wrapping_mul(b)
    );
    assert_eq!(
        returns(&format!("{pair}    umulh x0, x1, x2")),
        ((a as u128 * b as u128) >> 64) as u64
    );
    assert_eq!(
        returns(&format!("{pair}    smulh x0, x1, x2")),
        ((a as i64 as i128 * b as i64 as i128) >> 64) as u64
    );
    assert_eq!(returns(&format!("{pair}    udiv x0, x1, x2")), a / b);
    assert_eq!(
        returns(&format!("{pair}    sdiv x0, x1, x2")),
        (a as i64 / b as i64) as u64
    );
    assert_eq!(
        returns(&format!(
            "{pair}    udiv x3, x1, x2\n    msub x0, x3, x2, x1"
        )),
        a % b
    );
    assert_eq!(returns("    mov x1, #9\n    udiv x0, x1, xzr"), 0);
    assert_eq!(returns("    mov w1, #9\n    sdiv w0, w1, wzr"), 0);
    assert_eq!(
        returns("    mov x1, #1\n    lsl x1, x1, #63\n    mov x2, #-1\n    sdiv x0, x1, x2"),
        1 << 63
    );
    assert_eq!(
        returns("    mov w1, #-3\n    mov w2, #5\n    smull x0, w1, w2"),
        (-15i64) as u64
    );
    assert_eq!(
        returns("    mov w1, #-3\n    mov w2, #5\n    umull x0, w1, w2"),
        0xFFFF_FFFD * 5
    );
}

#[test]
fn flags_fused_and_not() {
    // x0 is 1 when the condition holds: by a fused branch, a `cset` and a reader in another block.
    let cases: &[(&str, &str, &str, bool)] = &[
        ("x", "-1", "1", true), // lt
        ("w", "-1", "1", true),
        ("x", "5", "5", false),
    ];
    for &(r, a, b, _) in cases {
        for cond in [
            "eq", "ne", "lt", "ge", "gt", "le", "lo", "hs", "hi", "ls", "mi", "pl", "vs", "vc",
        ] {
            let (x, y): (i64, i64) = (a.parse().unwrap(), b.parse().unwrap());
            let (ux, uy) = if r == "w" {
                (x as u32 as u64, y as u32 as u64)
            } else {
                (x as u64, y as u64)
            };
            let (sx, sy) = if r == "w" {
                (x as i32 as i64, y as i32 as i64)
            } else {
                (x, y)
            };
            let diff = if r == "w" {
                (sx as i32).wrapping_sub(sy as i32) as i64
            } else {
                sx.wrapping_sub(sy)
            };
            let overflow = if r == "w" {
                (sx as i32).checked_sub(sy as i32).is_none()
            } else {
                sx.checked_sub(sy).is_none()
            };
            let expected = match cond {
                "eq" => ux == uy,
                "ne" => ux != uy,
                "lt" => sx < sy,
                "ge" => sx >= sy,
                "gt" => sx > sy,
                "le" => sx <= sy,
                "lo" => ux < uy,
                "hs" => ux >= uy,
                "hi" => ux > uy,
                "ls" => ux <= uy,
                "mi" => diff < 0,
                "pl" => diff >= 0,
                "vs" => overflow,
                _ => !overflow,
            } as u64;
            let setup = format!("    mov x1, #{a}\n    mov x2, #{b}\n    cmp {r}1, {r}2\n");
            let fused =
                format!("{setup}    mov x0, #0\n    b.{cond} 1f\n    b 2f\n1:\n    mov x0, #1\n2:");
            let set = format!("{setup}    cset x0, {cond}");
            let apart = format!("{setup}    b 1f\n1:\n    cset w0, {cond}");
            for body in [&fused, &set, &apart] {
                assert_eq!(returns(body), expected, "{cond} on {r} {a}, {b}:\n{body}");
            }
        }
    }
}

#[test]
fn conditional_select_and_compare() {
    let src = "    mov x1, #3\n    mov x2, #4\n    cmp x1, x2\n    csel x0, x1, x2, lt";
    assert_eq!(returns(src), 3);
    let src = "    mov x1, #3\n    mov x2, #4\n    cmp x1, x2\n    csinc x0, x1, x2, gt";
    assert_eq!(returns(src), 5);
    let src = "    mov x1, #3\n    cmp x1, #3\n    csetm x0, eq";
    assert_eq!(returns(src), u64::MAX);
    let chain = |b: i32| {
        format!(
            "    mov x1, #3\n    mov x2, #{b}\n    cmp x1, #3\n    ccmp x2, #5, #0, eq\n    cset x0, eq"
        )
    };
    assert_eq!(returns(&chain(5)), 1);
    assert_eq!(returns(&chain(6)), 0);
    let src = "    mov x1, #0\n    tst x1, #1\n    cinc x0, x1, eq";
    assert_eq!(returns(src), 1);
}

#[test]
fn memory_forms() {
    let src = "
    .data
buf: .xword 0x1122334455667788, 2, 3
    .text
main:
    adrp x1, buf
    add x1, x1, :lo12:buf
    ldr w0, [x1, #4]
    ldrb w2, [x1], #1
    ldrsb x3, [x1, #6]
    ldp x4, x5, [x1, #7]!
    add x0, x0, x2
    add x0, x0, x3
    add x0, x0, x4
    add x0, x0, x5
    mov x6, #2
    ldr x7, [x1, x6, lsl #3]
    add x0, x0, x7
    stp x0, x7, [sp, #-16]!
    ldr x0, [sp], #16
    ret
";
    // The word at 4, the first byte, the signed byte at 7, the pair at 8, and 0 past the data.
    let expected = 0x11223344u64 + 0x88 + 0x11 + 2 + 3;
    let run = run(src).unwrap();
    assert_eq!(run.exit as u32 as u64, expected as u32 as u64);
}

#[test]
fn calls_and_returns() {
    let src = "
main:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    mov w0, #10
    bl twice
    adr x1, twice
    blr x1
    ldp x29, x30, [sp], #16
    ret
twice:
    lsl w0, w0, #1
    ret
";
    assert_eq!(exit_code(src), 40);
}

#[test]
fn reports_unknown_and_missing() {
    let err = super::compile("main:\n    frob x0\n").unwrap_err();
    assert_eq!(
        (err.line, err.message.as_str()),
        (2, "`frob` is not supported yet")
    );
    let err = super::compile("main:\n    b nowhere\n").unwrap_err();
    assert!(err.message.contains("nowhere"), "{}", err.message);
    let err = super::compile("main:\n    frob v0.4s, v1.4s, v2.4s\n").unwrap_err();
    assert!(err.message.contains("not supported yet"), "{}", err.message);
}

#[test]
fn prelude_functions() {
    let src = "
    .data
a: .ascii \"abcdefghijklmnopq\"
b: .zero 24
    .text
main:
    stp x29, x30, [sp, #-16]!
    adrp x0, b
    add x0, x0, :lo12:b
    adrp x1, a
    add x1, x1, :lo12:a
    mov x2, #17
    bl memcpy
    mov w1, #0x7a
    mov x2, #3
    bl memset
    bl strlen
    mov x19, x0
    adrp x0, b
    add x0, x0, :lo12:b
    mov x1, x0
    add x0, x0, #2
    mov x2, #9
    bl memmove
    adrp x0, b
    add x0, x0, :lo12:b
    mov x1, x0
    mov x2, #17
    mov x8, #64
    mov x0, #1
    svc #0
    mov x0, x19
    ldp x29, x30, [sp], #16
    ret
";
    let run = run(src).unwrap();
    assert_eq!(String::from_utf8(run.out).unwrap(), "zzzzzdefghilmnopq");
    assert_eq!(run.exit, 17);
}

#[test]
fn programs() {
    let root = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../tests/programs/aarch64");
    let mut count = 0;
    let mut failures = Vec::new();
    for dir in [root.clone(), root.join("c")] {
        let mut inputs: Vec<_> = std::fs::read_dir(&dir)
            .unwrap()
            .map(|e| e.unwrap().path())
            .filter(|p| p.extension().is_some_and(|e| e == "s"))
            .collect();
        inputs.sort();
        for input in inputs {
            count += 1;
            let src = std::fs::read_to_string(&input).unwrap();
            let stem = input.file_stem().unwrap().to_string_lossy().into_owned();
            let program = stem.split('-').next().unwrap();
            // The interpreter has no f16, bf16, exception flags, hashes or run-time code.
            if matches!(
                program,
                "fenv"
                    | "status"
                    | "half"
                    | "bf16"
                    | "casp"
                    | "copied_address"
                    | "made_streaming"
                    | "vector_length"
                    | "fork_sme"
                    | "threads_sme"
                    | "fork_tags"
                    | "fork_written"
                    | "fault_flags"
                    | "threads_written"
                    | "heap"
                    | "memory_tags"
                    | "syscall_pointers"
                    | "tags_code"
                    | "halves"
                    | "fmlal"
                    | "fmlal_control"
                    | "extensions"
                    | "inst_vectors"
                    | "made_code"
                    | "changed_copy"
                    | "made_flags"
                    | "patched_pool"
                    | "sve"
                    | "sve_lanes"
                    | "sve_floats"
                    | "sve_memory"
                    | "sme"
                    | "sme_tiles"
                    | "sme_products"
                    | "sme_call"
                    | "lazy_za"
                    | "sme_written"
                    | "sve_tags"
                    | "made_thread"
                    | "fork_in_handler_written"
                    | "callbacks"
                    | "usage"
                    | "sve_written"
                    | "sve2p1"
                    | "wide_arguments"
                    | "sve2p1_written"
                    | "sme2"
                    | "sme2_written"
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
                Ok(run) => failures.push(format!(
                    "{stem}: printed {:?} and exited {}, expected {expected:?} and {exit}",
                    String::from_utf8_lossy(&run.out),
                    run.exit
                )),
                Err(e) => failures.push(format!("{stem}: {e}")),
            }
        }
    }
    assert!(count > 0);
    assert!(
        failures.is_empty(),
        "{} of {count} failed:\n{}",
        failures.len(),
        failures.join("\n")
    );
}

#[test]
fn printing_works() {
    assert_eq!(
        output("_start:\n    mov x0, #1\n    mov x8, #93\n    svc #0\n"),
        ""
    );
}

#[test]
fn float_conversions_saturate_and_give_zero_for_nan() {
    let nan = "    movz x1, #0x7ff8, lsl #48\n    fmov d0, x1\n";
    assert_eq!(returns(&format!("{nan}    fcvtzs x0, d0")), 0);
    assert_eq!(returns(&format!("{nan}    fcvtzu w0, d0")), 0);
    assert_eq!(returns("    fmov d0, #-1.0\n    fcvtzu x0, d0"), 0);
    assert_eq!(
        returns("    movz x1, #0x4330, lsl #48\n    fmov d0, x1\n    fcvtzs w0, d0"),
        0x7FFF_FFFF
    );
    assert_eq!(
        returns("    movz x1, #0xc330, lsl #48\n    fmov d0, x1\n    fcvtzs w0, d0"),
        0x8000_0000
    );
    assert_eq!(
        returns("    movz x1, #0x43f0, lsl #48\n    fmov d0, x1\n    fcvtzu x0, d0"),
        u64::MAX
    );
    assert_eq!(
        returns("    movz x1, #0x43e0, lsl #48\n    fmov d0, x1\n    fcvtzu x0, d0"),
        1 << 63
    );
    assert_eq!(returns("    fmov d0, #2.5\n    fcvtas x0, d0"), 3);
    assert_eq!(returns("    fmov d0, #2.5\n    fcvtns x0, d0"), 2);
    assert_eq!(
        returns("    fmov s0, #-2.5\n    fcvtms w0, s0"),
        0xFFFF_FFFD
    );
    assert_eq!(
        returns("    mov x1, #-1\n    ucvtf d0, x1\n    fmov x0, d0"),
        0x43F0_0000_0000_0000
    );
}

#[test]
fn fcmp_sets_nzcv_and_unordered_sets_v() {
    let nan = "    movz x1, #0x7ff8, lsl #48\n    fmov d1, x1\n";
    assert_eq!(
        returns("    fmov d0, #1.0\n    fmov d1, #2.0\n    fcmp d0, d1\n    cset w0, mi"),
        1
    );
    assert_eq!(
        returns("    fmov d0, #2.0\n    fcmp d0, #0.0\n    cset w0, gt"),
        1
    );
    assert_eq!(
        returns(&format!("{nan}    fcmp d1, d1\n    cset w0, vs")),
        1
    );
    assert_eq!(
        returns(&format!("{nan}    fcmp d1, d1\n    cset w0, lt")),
        1
    );
    assert_eq!(
        returns(&format!("{nan}    fcmp d1, d1\n    cset w0, mi")),
        0
    );
    assert_eq!(
        returns("    fmov s0, #1.0\n    fmov s1, #2.0\n    fccmp s0, s1, #4, eq\n    cset w0, eq"),
        1
    );
    assert_eq!(
        returns(
            "    fmov s0, #1.0\n    fmov s1, #1.0\n    cmp x0, x0\n    fccmp s0, s1, #0, eq\n    cset w0, eq"
        ),
        1
    );
}

#[test]
fn scalar_writes_clear_the_rest_of_the_register() {
    let src = "    movi v0.2d, #-1\n    fmov d1, #1.0\n    fadd s0, s1, s1\n    mov x0, v0.d[1]";
    assert_eq!(returns(src), 0);
    assert_eq!(
        returns("    fmov d0, #1.5\n    fnmul d0, d0, d0\n    fmov x0, d0"),
        (-2.25f64).to_bits()
    );
}

#[test]
fn prelude_math_functions() {
    let call = |setup: &str, name: &str| {
        returns(&format!(
            "    stp x29, x30, [sp, #-16]!\n{setup}\n    bl {name}\n    fmov x0, d0\n    ldp x29, x30, [sp], #16"
        ))
    };
    let d = |x: f64| x.to_bits();
    assert_eq!(call("    fmov d0, #4.0", "sqrt"), d(2.0));
    assert_eq!(call("    fmov d0, #-2.5", "fabs"), d(2.5));
    assert_eq!(call("    fmov d0, #-2.5", "floor"), d(-3.0));
    assert_eq!(call("    fmov d0, #-2.5", "ceil"), d(-2.0));
    assert_eq!(call("    fmov d0, #-2.5", "trunc"), d(-2.0));
    assert_eq!(call("    fmov d0, #2.5", "rint"), d(2.0));
    assert_eq!(call("    fmov d0, #1.0\n    fmov d1, #2.0", "fmin"), d(1.0));
    assert_eq!(call("    fmov d0, #1.0\n    fmov d1, #2.0", "fmax"), d(2.0));
    assert_eq!(
        call(
            "    fmov d0, #2.0\n    fmov d1, #3.0\n    fmov d2, #1.0",
            "fma"
        ),
        d(7.0)
    );
    assert_eq!(
        returns(
            "    stp x29, x30, [sp, #-16]!\n    fmov d0, #-2.5\n    bl lrint\n    ldp x29, x30, [sp], #16"
        ),
        (-2i64) as u64
    );
}

#[test]
fn fixed_point_conversions_scale_by_a_power_of_two() {
    assert_eq!(
        returns("    mov w1, #10\n    scvtf s0, w1, #2\n    fmov w0, s0"),
        2.5f32.to_bits() as u64
    );
    assert_eq!(
        returns("    mov x1, #-3\n    scvtf d0, x1, #1\n    fmov x0, d0"),
        (-1.5f64).to_bits()
    );
    assert_eq!(returns("    fmov d0, #2.75\n    fcvtzs w0, d0, #3"), 22);
    assert_eq!(returns("    fmov s0, #1.5\n    fcvtzu x0, s0, #4"), 24);
}

#[test]
fn lse_atomics_read_modify_write() {
    // `x9` points at a stack slot holding `x3`; the result packs the old value and the new one.
    let run = |setup: &str, op: &str, wide: bool| {
        let new = if wide { "x4" } else { "w4" };
        returns(&format!(
            "    sub sp, sp, #16\n    mov x9, sp\n{setup}\n    str x3, [x9]\n    {op}\n    ldr {new}, [x9]\n    add sp, sp, #16\n    mov w2, w2\n    orr x0, x2, x4, lsl #32"
        ))
    };
    let pack = |old: u64, new: u64| old | new << 32;
    assert_eq!(
        run("    mov x3, #5\n    mov x1, #3", "ldadd x1, x2, [x9]", true),
        pack(5, 8)
    );
    assert_eq!(
        run(
            "    mov x3, #0xf5\n    mov w1, #0x0f",
            "ldclrb w1, w2, [x9]",
            false
        ),
        pack(0xf5, 0xf0)
    );
    assert_eq!(
        run(
            "    mov x3, #0x1f0\n    mov w1, #0x0f",
            "ldsetalh w1, w2, [x9]",
            false
        ),
        pack(0x1f0, 0x1ff)
    );
    assert_eq!(
        run(
            "    mov x3, #0xfffe\n    mov w1, #3",
            "ldsmaxh w1, w2, [x9]",
            false
        ),
        pack(0xfffe, 3)
    );
    assert_eq!(
        run(
            "    mov x3, #7\n    mov w1, #-1",
            "ldumin w1, w2, [x9]",
            false
        ),
        pack(7, 7)
    );
    assert_eq!(
        run(
            "    mov x3, #7\n    mov w1, #-1",
            "ldsmina w1, w2, [x9]",
            false
        ),
        pack(7, 0xffff_ffff)
    );
    assert_eq!(
        run(
            "    mov x3, #0x66\n    mov w1, #0x0f",
            "ldeorlb w1, w2, [x9]",
            false
        ),
        pack(0x66, 0x69)
    );
    assert_eq!(
        run(
            "    mov x3, #9\n    mov w1, #4",
            "swpal w1, w2, [x9]",
            false
        ),
        pack(9, 4)
    );
    assert_eq!(
        run(
            "    mov x3, #9\n    mov w2, #9\n    mov w1, #6",
            "cas w2, w1, [x9]",
            false
        ),
        pack(9, 6)
    );
    assert_eq!(
        run(
            "    mov x3, #9\n    mov w2, #8\n    mov w1, #6",
            "casal w2, w1, [x9]",
            false
        ),
        pack(9, 9)
    );
    assert_eq!(
        run(
            "    mov x3, #0x1ff\n    mov w2, #0xff\n    mov w1, #1",
            "casb w2, w1, [x9]",
            false
        ),
        pack(0xff, 0x101)
    );
    assert_eq!(
        run(
            "    mov x3, #10\n    mov w2, #0\n    mov w1, #5",
            "staddl w1, [x9]",
            false
        ),
        pack(0, 15)
    );
}

#[test]
fn halves_change_places_within_one_register() {
    let shifted = |op: &str| {
        let src = format!(
            "main:\n    mov x0, #0x1234\n    movk x0, #7, lsl #32\n    {op}\n    lsr x1, x0, #32\n    add x0, x0, x1, lsl #4\n    ret\n"
        );
        run(&src).unwrap().exit
    };
    assert_eq!(shifted("lsl x0, x0, #32"), 0x12340);
    assert_eq!(shifted("ror x0, x0, #32"), 0x12347);
    assert_eq!(shifted("lsr x0, x0, #32"), 7);
}

#[test]
fn a_branch_takes_its_condition_without_a_dot() {
    let src = "
main:
    mov w0, #3
    mov w1, #0
1:  add w1, w1, #2
    subs w0, w0, #1
    bne 1b
    mov w0, w1
    ret
";
    assert_eq!(run(src).unwrap().exit, 6);
}

#[test]
fn only_code_that_needs_it_gets_the_native_layout() {
    let entry = |body: &str| {
        let src = format!("main:\n{body}\n    ret\nother:\n    ret\n");
        super::compile(&src).unwrap().entry
    };
    let plain = [
        "    adrp x0, other\n    add x0, x0, :lo12:other\n    br x0",
        "    adr x0, other\n    adr x1, main\n    csel x0, x0, x1, eq\n    br x0",
        "    add x1, x1, #4\n    ldr x0, [x1]\n    blr x0",
        "    adr x0, other\n    bl other\n    ldr x1, [x2]",
        "    adrp x0, :got:other\n    ldr x0, [x0, :got_lo12:other]\n    br x0",
        "    ldr x0, =t\n    ldr x1, [x0, x2, lsl #3]\n    blr x1\n    ldr x3, [x0]
    .data\nt:  .quad other, main\n    .text",
        "    ldr x0, =t\n    ldr x1, [x0, #8]\n    ldr w1, [x1]
    .data\nt:  .quad other, u\nu:  .quad other\n    .text",
        "    bl other\n    adr x1, other\n    str x1, [x0, #8]\n    ldr x2, [x0]\n    ldr x2, [x2]",
        "    adr x3, other\n    mov x1, sp\n    mov x8, #64\n    svc #0\n    adr x0, other\n    mov x8, #93\n    svc #0",
        "    ldr x0, =t\n    ldr x9, [x0, #8]\n    ldr x0, [x0]\n    blr x9
    .data\nt:  .quad u, other\nu:  .quad 0\n    .text",
        "    adr x1, 1f\n    add x1, x1, w0, sxth #2\n    br x1\n1:  nop
    .section .rodata\n    .hword (1b - 1b) >> 2, (other - 1b) >> 2\n    .text",
    ];
    for body in plain {
        assert_eq!(entry(body), lasm_ir::TEXT_BASE, "{body}");
    }
    let native = [
        "    ldr w0, 1f\n    ret\n1:  .word 5",
        "    b .+8\n    nop",
        "    adr x0, other + 4\n    br x0",
        "    adr x1, 1f\n    add x1, x1, x0, lsl #2\n    br x1\n1:  nop",
        "    add x30, x30, #4",
        "    adr x1, other\n    ldr w0, [x1]",
        "    adrp x1, other\n    ldrb w0, [x1, :lo12:other]",
        "    ldr x1, =other\n    mov x20, x1\n    bl 1f\n    ldr w0, [x20, x3]\n1:  ret",
        "    adr x1, other\n    str x1, [sp, #8]\n    ldr x4, [sp, #8]\n    ldr w0, [x4]",
        "    adr x0, other\n    bl sum\n    ret\nsum:\n    ldr w1, [x0], #4\n    cbnz w1, sum",
        "    adr x1, other\n    bl memcpy",
        "    adrp x0, :got:other\n    ldr x0, [x0, :got_lo12:other]\n    ldr w0, [x0]",
        "    ldr x0, =t\n    ldr x1, [x0, x2, lsl #3]\n    ldr w0, [x1]
    .data\nt:  .quad 0, other\n    .text",
        "    adrp x0, t\n    ldr x1, [x0, :lo12:t]\n    ldr x1, [x1, #8]\n    ldr w0, [x1]
    .data\nu:  .quad 0, other\nt:  .quad u\n    .text",
        "    ldr x0, =t\n    ldp x1, x2, [x0, #16]\n    ldrb w0, [x2]
    .data\nt:  .quad 1, 2\n    .quad 3, other\n    .text",
        "    adr x1, other\n    ldr x2, =v\n    str x1, [x2, #8]\n    ldr x3, =v + 8
    ldr x4, [x3]\n    ldr w0, [x4]\n    .bss\nv:  .skip 16\n    .text",
        "    adr x1, other\n    str x1, [sp, #16]\n    add x0, sp, #8\n    bl 1f\n    ret
1:  ldr x1, [x0, #8]\n    ldr w0, [x1]",
        "    bl other\n    adr x1, other\n    str x1, [x0, #8]\n    mov x20, x0\n    bl other
    ldr x1, [x20, #8]\n    ldr w0, [x1]",
        "    bl other\n    ldr x2, =v\n    str x0, [x2]\n    adr x1, other\n    str x1, [x0, #8]
    ldr x3, =v\n    ldr x3, [x3]\n    ldr x1, [x3, #8]\n    ldr w0, [x1]
    .bss\nv:  .skip 8\n    .text",
        // Passed to a function called through a pointer, in a register and on the stack.
        "    adr x0, other\n    ldr x9, =t\n    ldr x9, [x9]\n    blr x9\n    ret
get:\n    ldr w0, [x0]\n    ret\n    .data\nt:  .quad get\n    .text",
        "    adr x0, other\n    adr x9, get\n    str x0, [sp, #-16]!\n    blr x9\n    ret
get:\n    ldr x1, [sp]\n    ldr w0, [x1]\n    ret",
        "    adr x0, other\n    str x0, [sp, #-16]!\n    b get\n    .type get, %function
get:\n1:  ldr x1, [sp], #8\n    ldr w0, [x1]\n    cbnz w0, 1b",
        "    adr x0, other\n    adr x9, sum\n    blr x9\n    ret\n    .type sum, %function
sum:\n1:  ldr w1, [x0], #4\n    cbnz w1, 1b",
        "    adr x9, get\n    blr x9\n    ldr w0, [x0]\n    ret\nget:\n    adr x0, other\n    ret",
        "    bl get\n    ldr w0, [x1]\n    ret\nget:\n    b pair\npair:\n    adr x1, other\n    ret",
        "    ldr x0, =a\n    ldr x0, [x0]\n    ldr x0, [x0, #8]\n    ldr x0, [x0]\n    ldr x0, [x0]
    ldr x0, [x0, #8]\n    ldr w0, [x0]\n    ret\n    .data\na:  .quad b\nb:  .quad 0, c\nc:  .quad d
d:  .quad e\ne:  .quad 0, other\n    .text",
        "    ldr x0, =a\n1:  mov x1, x0\n    ldr x0, [x0]\n    cbnz x0, 1b\n    ldr x1, [x1, #8]
    ldr w0, [x1]\n    .data\na:  .quad b, 0\nb:  .quad c, 0\nc:  .quad d, 0\nd:  .quad e, 0
e:  .quad f, 0\nf:  .quad 0, other\n    .text",
        // Worked out from other bits, or moved through a vector.
        "    adr x1, other\n    eor x1, x1, x5\n    str x1, [sp]\n    ldr x2, [sp]\n    eor x2, x2, x5
    ldr w0, [x2]",
        "    adr x1, other\n    lsr x1, x1, #2\n    lsl x1, x1, #2\n    ldr w0, [x1]",
        "    adr x1, other\n    fmov d0, x1\n    mov v0.d[1], x1\n    str q0, [sp]\n    ldr x2, [sp, #8]
    ldr w0, [x2]",
        "    adr x1, other\n    ldr x3, =mid
    str x1, [x3]\n    ldr x2, =v\n    ldr x2, [x2, #8]\n    ldr w0, [x2]
    .bss\nv:  .skip 16\n    .set mid, v + 8\n    .text",
    ];
    for body in native {
        assert_ne!(entry(body), lasm_ir::TEXT_BASE, "{body}");
    }
}

#[test]
fn bss_is_aligned_after_code() {
    let src = "main:\n    adr x1, main\n    ldr w1, [x1]\n    ldr x0, [x2, :lo12:v]\n    .bss\n    .p2align 3\nv:  .skip 8\n";
    let program = super::compile(src).unwrap();
    assert_eq!(program.data.len() % 16, 0);
}

#[test]
fn reading_code_lasm_cannot_encode_is_an_error() {
    let src = |load: &str| {
        format!("main:\n    adr x1, main\n    {load}\n    ret\n    fmov d0, #0.1\n    ret\n")
    };
    let problem = super::compile(&src("ldr w0, [x1, x2]")).unwrap_err();
    assert_eq!(problem.line, 5);
    assert!(
        problem
            .message
            .contains("machine code, which lasm can't give for `fmov`"),
        "{problem:?}"
    );
    assert!(super::compile(&src("ldr w0, [x1, #12]")).is_err());
    let program = super::compile(&src("ldr w0, [x1, #4]")).unwrap();
    assert_eq!(program.data[4..8], 0xB940_0420u32.to_le_bytes());
    assert_eq!(program.rodata, 0x1000..0x1000 + program.data.len() as u32);
}

#[test]
fn a_got_load_is_encoded_as_the_relaxed_add() {
    let src = "main:\n    adr x1, main\n    ldr w0, [x1, x2]\n    adrp x3, :got:v\n    ldr x3, [x3, :got_lo12:v]\n    ret\n    .data\nv:  .word 1\n";
    let program = super::compile(src).unwrap();
    let code = &program.data[(program.rodata.start - lasm_ir::DATA_BASE) as usize + 8..];
    assert_eq!(code[..4], 0x9000_0003u32.to_le_bytes());
    assert_eq!(code[4..8], 0x9100_0063u32.to_le_bytes());
}

#[test]
fn literals_load_into_vector_registers() {
    assert_eq!(
        returns(
            "    ldr d0, 1f\n    fmov x0, d0\n    b 2f\n    .balign 8\n1:  .xword 0x1234567890\n2:"
        ),
        0x12_3456_7890
    );
    assert_eq!(returns("    ldr s0, =0x40400000\n    fcvtzs x0, s0"), 3);
    assert_eq!(returns("    ldrsw x0, =0xfffffffe"), -2i64 as u64);
}

#[test]
fn names_for_numbers_work_in_operands() {
    let program = |head: &str, body: &str| {
        let src = format!("{head}\n.text\nmain:\n{body}\n ret\n");
        run(&src).map(|r| r.exit)
    };
    let head = ".equ N, 1 << 4 | 1\nM = N * 2";
    assert_eq!(program(head, "mov x0, #M + 1"), Ok(35));
    assert_eq!(program(head, "mov x0, #1\n lsl x0, x0, #(N - 12)"), Ok(32));
    let body = ".set K, 1\n mov x0, K\n .set K, K + 5\n add x0, x0, K";
    assert_eq!(program("", body), Ok(7));
    let head = ".data\n1: .word 1, 2, 3\nsize = . - 1b\n1: .word 4";
    assert_eq!(program(head, "mov x0, size"), Ok(12));
    // An address isn't a number that fits an instruction.
    let head = ".data\n.byte 0\nx: .byte 1\ny = x + 1";
    assert!(program(head, "mov x0, #y").is_err());
}

#[test]
fn operands_that_do_not_fit_are_errors() {
    for (body, wanted) in [
        ("umulh z1.d", "takes 3 operands"),
        ("udiv z0.s", "takes 3 operands"),
        ("bgrp z1.d, z2.d", "takes 3 operands"),
        ("sqdmulh z4.d", "takes 3 operands"),
        ("cnt z1.d", "takes 2 operands"),
        ("uxtw z1.d", "takes 2 operands"),
        ("sqsub z0.h", "takes 3 operands"),
        ("revh z0.b, p0/m, z2.b", "`revh` needs larger lanes"),
        ("rev16 v0.2d, v1.2d", "`rev16` needs smaller lanes"),
        (
            "udivr z4.d, z3.h[1], z4.d",
            "the lanes must be the same size",
        ),
        ("dc {v0.4s}, {v0.4s}", "unknown instruction `dc`"),
    ] {
        let error = run(&format!("main:\n {body}\n ret\n")).unwrap_err();
        assert!(error.contains(wanted), "{body}: {error}");
    }
}

#[test]
fn an_unknown_inst_word_is_an_error() {
    let error = run("main:\n nop\n .inst 0x02000000\n ret\n").unwrap_err();
    assert!(error.starts_with("3:") && error.contains("0x02000000"));
    // Clang puts this at the start of a function.
    let body = " .inst 0xd503233f\n mov x0, #3\n .inst 0xd50323bf";
    assert_eq!(returns(body), 3);
}

#[test]
fn a_copy_covers_what_the_function_reaches() {
    let copies = |body: &str, call: &str| {
        let src = format!(
            "main:\n    adr x1, work\n    ldr w2, [x1]\n    {call}\n    ret\n{body}\nlast:\n    ret\n"
        );
        let program = super::compile(&src).unwrap();
        let sizes = program
            .copies
            .iter()
            .map(|(at, all)| (at - all.start, all.end - all.start));
        sizes.collect::<Vec<_>>()
    };
    let loops = "work:\n    csneg w0, w0, w1, mi\n    cbnz w0, work\n    ret";
    assert_eq!(copies(loops, "blr x3"), [(0, 12)]);
    assert_eq!(copies(loops, "bl __clear_cache"), []);
    let calls = "help:\n    ldr w0, n\n    ret\nn:  .word 7\nwork:\n    bl help\n    ret";
    assert_eq!(copies(calls, "blr x3"), [(12, 20)]);
    let leaves = "work:\n    b __clear_cache";
    assert_eq!(copies(leaves, "blr x3"), []);
}

#[test]
fn a_copy_that_gives_its_own_address_away_is_not_run_as_the_original() {
    let copied = |body: &str| {
        let src = format!(
            "main:\n    mov x2, #7\n    mov x8, #222\n    svc #0\n    adr x1, work\n    ldr w2, [x1]\n    blr x3\n    ret\nwork:\n{body}\nlast:\n    ret\n"
        );
        !super::compile(&src).unwrap().copies.is_empty()
    };
    assert!(copied("    add x0, x0, #1\n    ret"));
    assert!(copied(
        "    adr x9, n\n    ldr w0, [x9]\n    ret\nn:  .word 7"
    ));
    let switch = "    adr x9, 1f\n    add x9, x9, x1, lsl #2\n    br x9\n1:  nop\n    ret";
    assert!(copied(switch));
    assert!(!copied("    adr x0, work\n    ret"));
    assert!(!copied("    adr x9, work\n    str x9, [x1]\n    ret"));
    assert!(!copied(
        "    adr x9, work\n    add x10, x9, #4\n    cmp x10, x1\n    ret"
    ));
}

#[test]
fn only_a_program_that_asks_for_code_it_can_write_is_ready_to_change() {
    let ready = |src: &str| super::compile(src).unwrap().rewrites.is_some();
    let map = |more: &str| ready(&format!("main:\n mov x8, #222\n{more} svc #0\n ret\n"));
    assert!(map(" mov x2, #7\n"));
    assert!(!map(" mov x2, #3\n"));
    assert!(map(" mov w2, w5\n"));
    assert!(!ready("main:\n mov x2, #7\n mov x8, #64\n svc #0\n ret\n"));
    // A wrapper that is given the number, in a program that has such a number or hasn't.
    let wrapper = |n: u32| {
        ready(&format!(
            "main:\n mov x0, #{n}\n b call\ncall:\n mov x8, x0\n mov x2, x3\n svc #0\n ret\n"
        ))
    };
    assert!(wrapper(226));
    assert!(!wrapper(64));
    let library = |right: u32| ready(&format!("main:\n mov w2, #{right}\n bl mprotect\n ret\n"));
    assert!(library(5));
    assert!(!library(3));
}

#[test]
fn extensions_report_operands_that_do_not_fit() {
    for (src, at) in [
        ("fcmla v0.4s, v1.4s, v2.4s, #45", "rotation"),
        ("fcadd v0.4s, v1.4s, v2.4s, #180", "rotation"),
        ("fcmla v0.4s, v1.4s, v2.s[2], #90", "past the register"),
        ("sdot v0.4s, v1.16b, v2.4b[4]", "past the register"),
        ("sm3tt1a v0.4s, v1.4s, v2.4s", "lane"),
    ] {
        let error = run(&format!("main: {src}\n ret\n")).unwrap_err();
        assert!(error.contains(at), "{src}: {error}");
    }
}

#[test]
fn pointers_with_a_wrong_signature_trap() {
    let run = |body: &str| {
        run(&format!(
            "main:\n    adr x1, f\n    mov x9, #3\n    mov x20, x30\n{body}\n    mov x30, x20\n    ret\n\
             f:\n    mov w0, #7\n    ret\n"
        ))
    };
    assert_eq!(run("pacia x1, x9\n blraa x1, x9").unwrap().exit, 7);
    for (body, at) in [
        (
            "pacia x1, sp\n blraa x1, x9",
            "`blraa` found a wrong signature on the pointer in x1",
        ),
        ("pacia x1, x9\n blrab x1, x9", "in x1"),
        ("blraaz x1", "in x1"),
        (
            "retaa",
            "`retaa` found a wrong signature on the pointer in x30",
        ),
        ("paciasp\n eor x30, x30, #4\n autiasp", "in x30"),
        ("pacda x1, x9\n autda x1, x20", "in x1"),
        ("pacda x1, x9\n ldraa x0, [x1]", "in x1"),
    ] {
        let error = run(body).unwrap_err();
        assert!(error.contains(at), "{body}: {error}");
    }
}

#[test]
fn accesses_check_their_tag_in_programs_that_use_tags() {
    let checks = |body: &str| {
        let program = super::compile(&format!("main:\n{body}\n    ret\n")).unwrap();
        let ops = program.blocks.iter().flat_map(|b| &b.ops);
        ops.filter(|op| {
            matches!(
                op,
                Op::Tag {
                    op: TagOp::Check,
                    ..
                }
            )
        })
        .count()
    };
    assert_eq!(checks("ldr w0, [x1]"), 0);
    assert_eq!(checks("irg x1, x1\n ldr w0, [x1]"), 1);
    assert_eq!(checks("irg x1, x1\n ldr w0, [sp, #8]"), 0);
    assert_eq!(checks("irg x1, x1\n ldr w0, [sp, #8]!"), 1);
    assert_eq!(checks("irg x1, x1\n ldr w0, [sp, x2]"), 1);
    assert_eq!(checks("stg x1, [x1]\n stzg x1, [x1, #16]"), 0);
    assert_eq!(checks("irg x1, x1\n ld1d {z0.d}, p0/z, [z1.d]"), 2);
}

#[test]
fn only_programs_with_scalable_vectors_carry_their_slots() {
    let names = |src: &str| {
        let program = super::compile(src).unwrap();
        let names = program.slots.iter().map(|s| s.name.clone());
        names.collect::<Vec<_>>()
    };
    let has = |src: &str| names(src).iter().any(|n| n == "p0");
    assert!(has("main: ptrue p0.b\n ret\n"));
    assert!(!has("main: add v0.4s, v1.4s, v2.4s\n ret\n"));
}

#[test]
fn some_instructions_need_vectors_of_256_bits() {
    let error = |line: &str, bits: u32| {
        super::compile_report(&format!("main: {line}\n ret\n"), bits, false)
            .err()
            .map(|problems| problems[0].message.clone())
    };
    for line in [
        "zip1 z0.q, z1.q, z2.q",
        "uzp {z0.q, z1.q}, z2.q, z3.q",
        "ld1rob {z0.b}, p0/z, [x0]",
        "fmmla z0.d, z1.d, z2.d",
    ] {
        let short = error(line, 128).expect(line);
        assert!(short.ends_with("needs vectors of 256 bits"), "{short}");
        assert_eq!(error(line, 256), None);
    }
    let four = "zip {z0.q-z3.q}, {z4.q-z7.q}";
    let message = "`zip` on whole vectors needs vectors of 512 bits";
    assert_eq!(error(four, 256).as_deref(), Some(message));
}

#[test]
fn only_programs_with_scalable_vectors_get_longer_ones() {
    let vector = |src: &str| super::compile_report(src, 256, false).unwrap().vector;
    assert_eq!(vector("main: ptrue p0.b\n ret\n"), Some(32));
    assert_eq!(vector("main: add v0.4s, v1.4s, v2.4s\n ret\n"), None);
}

fn interpreted(src: &str, bits: u32) -> Vec<(u32, Vec<u16>, Vec<u16>)> {
    let slots = |regs: &[Reg]| regs.iter().map(|r| r.0).collect();
    let p = super::compile_report(src, bits, false).unwrap();
    (p.blocks.iter().flat_map(|b| &b.ops))
        .filter_map(|op| match op {
            Op::Interpret {
                code,
                reads,
                writes,
            } => Some((*code, slots(reads), slots(writes))),
            _ => None,
        })
        .collect()
}

#[test]
fn vectors_past_256_bits_are_left_to_the_runtime() {
    let add = "main: add z1.s, z2.s, z3.s\n ret\n";
    assert!(interpreted(add, 256).is_empty());
    let low = |n: u16| 76 + 4 * n..80 + 4 * n;
    assert_eq!(
        interpreted(add, 512),
        [(
            0x04A3_0041,
            low(1).chain(low(2)).chain(low(3)).collect(),
            low(1).collect()
        )]
    );
    let next = interpreted("main: whilelt p1.b, x0, x1\n b.mi main\n ret\n", 2048);
    let flags = 64..68;
    assert_eq!(
        next,
        [(
            0x2521_1401,
            (0..4).chain(flags.clone()).collect(),
            flags.collect()
        )]
    );
    let error = super::compile_report("main: add z1.s, z2.s, #300\n", 512, false).unwrap_err();
    assert!(error[0].message.contains("not supported"), "{}", error[0]);
}

#[test]
fn neon_clears_what_the_runtime_keeps_of_a_vector() {
    let src = "main: add v3.4s, v1.4s, v2.4s\n ptrue p0.b\n ret\n";
    let p = super::compile_report(src, 1024, false).unwrap();
    let cleared: Vec<_> = (p.blocks.iter().flat_map(|b| &b.ops))
        .filter_map(|op| match op {
            Op::Vector { name, args, .. } => Some((name.as_str(), args.clone())),
            _ => None,
        })
        .collect();
    assert_eq!(cleared, [("clear", vec![Value::Imm(3)])]);
}

#[test]
fn a_program_that_asks_for_other_lengths_leaves_them_to_the_runtime() {
    let asks = "main: mov x0, #50\n mov x8, #167\n svc #0\n ptrue p0.b\n ret\n";
    let program = |src: &str, bits| super::compile_report(src, bits, false).unwrap();
    assert!(program(asks, 256).resizes);
    assert!(!program(asks, 128).resizes);
    assert!(!program(&asks.replace("#50", "#51"), 256).resizes);
}

#[test]
fn a_program_with_za_has_room_for_it_after_its_data() {
    let bss = |src: &str| super::compile(src).unwrap().bss_size;
    let data = ".bss\nx: .skip 20\n";
    let plain = bss(&format!("main: ptrue p0.b\n ret\n{data}"));
    let tiles = bss(&format!(
        "main: smstart\n zero {{za}}\n smstop\n ret\n{data}"
    ));
    assert!((320..336).contains(&(tiles - plain)), "{plain} {tiles}");
}

#[test]
fn an_instruction_on_groups_needs_streaming_mode_even_where_nothing_starts_it() {
    let checks = |line: &str| {
        let program = super::compile(&format!("main: {line}\n ret\n")).unwrap();
        let ops = program.blocks.iter().flat_map(|b| &b.ops);
        ops.filter(|op| matches!(op, Op::Require { .. })).count()
    };
    assert_eq!(checks("fclamp {z0.s, z1.s}, z2.s, z3.s"), 1);
    assert_eq!(checks("ld1w {z0.s, z1.s}, pn8/z, [x0]"), 0);
}

#[test]
fn only_what_a_program_signs_is_checked() {
    let checks = |body: &str| {
        let program = super::compile(&format!("main:\n{body}\n    ret\n")).unwrap();
        let ops = program.blocks.iter().flat_map(|b| &b.ops);
        ops.filter_map(|op| match op {
            Op::Pointer { name, .. } => Some(name.clone()),
            _ => None,
        })
        .collect::<Vec<_>>()
    };
    let none: [&str; 0] = [];
    assert_eq!(checks("ldr x0, [x1]\n xpaci x1\n pacga x2, x3, x4"), none);
    let body = "paciasp\n str x30, [sp, #-16]!\n ldr x0, [x1]\n ldr x30, [sp], #16\n autiasp";
    assert_eq!(checks(body), ["x30"]);
    let body = "pacda x2, x3\n ldr x0, [x1]\n ldr x0, [x1, #8]\n ldr x4, [sp, #8]";
    assert_eq!(checks(body), ["x1", "x1", "x30"]);
}

#[test]
fn casp_wants_register_pairs() {
    let build = |ops: &str| super::compile(&format!("main:\n    casp {ops}, [x5]\n    ret\n"));
    assert!(build("x0, x1, x2, x3").is_ok());
    for ops in ["x1, x2, x2, x3", "x0, x2, x2, x3", "x0, x1, w2, w3"] {
        let problem = build(ops).unwrap_err();
        assert!(problem.message.contains("two pairs"), "{}", problem.message);
    }
}

#[test]
fn every_library_function_links() {
    let src = [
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
    super::compile(&format!("main:\n{src}")).unwrap();
}

#[test]
fn floats_in_general_registers_pick_the_other_library() {
    let half = "    mov x19, x30\n    mov x0, #0x3fe0000000000000\n";
    let soft = format!("{half}    mov x1, x0\n    bl __adddf3\n    bl floor\n    ret x19");
    assert_eq!(returns(&soft), 1f64.to_bits());
    let hard = format!("{half}    fmov d0, x0\n    bl ceil\n    fcvtzs x0, d0\n    ret x19");
    assert_eq!(returns(&hard), 1);
    // Neither names a float register: only what becomes of `x0` tells them apart.
    let call = "    mov x19, x30\n    adrp x0, .Ltext\n    add x0, x0, :lo12:.Ltext\n    bl atof\n";
    let text = "    ret x19\n.data\n.Ltext: .asciz \"1.5\"\n.text\n";
    assert_eq!(
        returns(&format!("{call}    lsr x0, x0, #48\n{text}")),
        0x3ff8
    );
    let hard = format!("{call}    mov x0, #7\n    bl lround\n{text}");
    assert_eq!(returns(&hard), 2);
}

#[test]
fn the_clock_reads_in_microseconds() {
    assert_eq!(returns("    mrs x0, cntfrq_el0"), 1_000_000);
    let program = super::compile("main:\n    mrs x1, cntvct_el0\n    ret\n").unwrap();
    let mut ops = program.blocks.iter().flat_map(|b| &b.ops);
    assert!(ops.any(|op| matches!(op, Op::Clock { .. })));
}

#[test]
fn thread_locals_are_at_their_address_from_a_thread_pointer_of_0() {
    let data = "    ret\n    .section .tdata,\"awT\",@progbits\nv:  .word 30\n    .section .tbss,\"awT\",@nobits\nw:  .word 0\n    .text\nmain_end:";
    let forms = [
        "    mrs x8, tpidr_el0\n    add x8, x8, :tprel_hi12:v\n    add x8, x8, :tprel_lo12_nc:v\n    ldr w0, [x8]",
        "    mrs x8, tpidr_el0\n    adrp x9, :gottprel:v\n    ldr x9, [x9, :gottprel_lo12:v]\n    ldr w0, [x8, x9]",
        "    str x30, [sp, #-16]!\n    adrp x0, :tlsdesc:v\n    ldr x1, [x0, :tlsdesc_lo12:v]\n    add x0, x0, :tlsdesc_lo12:v\n    .tlsdesccall v\n    blr x1\n    mrs x8, tpidr_el0\n    ldr w0, [x8, x0]\n    ldr x30, [sp], #16",
    ];
    for form in forms {
        assert_eq!(returns(&format!("{form}\n{data}")), 30, "{form}");
    }
}

#[test]
fn a_symbol_may_share_a_registers_other_name() {
    let src = "    adrp x8, fp\n    ldr w0, [x8, :lo12:fp]\n    ldr x9, 1f\n    ldr w9, [x9]\n    add w0, w0, w9\n    ret\n    .balign 8\n1:  .xword lr\n    .data\nfp: .word 40\nlr: .word 2\n    .text\nmain_end:";
    assert_eq!(returns(src), 42);
}

#[test]
fn an_address_in_four_parts() {
    let src = "    movz x8, #:abs_g3:v\n    movk x8, #:abs_g2_nc:v\n    movk x8, #:abs_g1_nc:v\n    movk x8, #:abs_g0_nc:v+4\n    ldr w0, [x8]\n    ret\n    .data\nv:  .word 1, 42\n    .text\nmain_end:";
    assert_eq!(returns(src), 42);
    let mixed = src.replace(
        "ldr w0, [x8]",
        "ldr w0, [x8]\n    ldr w1, k\n    add w0, w0, w1\n    ret\nk:  .word 1",
    );
    assert_eq!(returns(&mixed), 43);
}

#[test]
fn a_missing_symbol_is_the_only_problem_where_code_is_read() {
    let src = "main:\n    bl gone\n    adr x8, main\n    ldr w0, [x8]\n    ret\n";
    let problems = crate::a64::compile_report(src, 128, false).unwrap_err();
    let messages: Vec<&str> = problems.iter().map(|d| d.message.as_str()).collect();
    assert_eq!(messages, ["undefined symbol `gone`"]);
}

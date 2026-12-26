use super::*;
use crate::branch::if_then;

#[test]
fn header_asks_for_native_code() {
    let program = lasm_riscv::compile(HELLO).unwrap();
    let out = emit(&program, "hello.s", &PLAIN);
    assert!(
        out.starts_with("--!strict\n--!native\n--!optimize 2\n"),
        "{out}"
    );
}

#[test]
fn long_if_conditions_split_as_instar_does() {
    let line = "t169 = if (i32.signed(rdx_lo) :: number) >= i32.signed(aaaaaaaaaaaaa) :: number then rdx_lo else rax_lo";
    assert_eq!(
        wrap_if(line.to_string(), 92),
        "t169 = if\n\t\t\t\t\t\t(i32.signed(rdx_lo) :: number)\n\t\t\t\t\t\t>= i32.signed(aaaaaaaaaaaaa) :: number\n\t\t\t\t\tthen\n\t\t\t\t\t\trdx_lo\n\t\t\t\t\telse\n\t\t\t\t\t\trax_lo"
    );
    let fits = "t169 = if (i32.signed(rdx_lo) :: number) >= i32.signed(aaaa) :: number then rdx_lo else rax_lo";
    assert_eq!(
        wrap_if(fits.to_string(), 92),
        "t169 = if (i32.signed(rdx_lo) :: number) >= i32.signed(aaaa) :: number then\n\t\t\t\t\t\trdx_lo\n\t\t\t\t\telse\n\t\t\t\t\t\trax_lo"
    );
}

#[test]
fn long_if_statements_split_as_instar_does() {
    let test = "(bit32.bxor(cmp_a, 0x80000000) :: number) >= bit32.bxor(x9, 0x80000000) :: number";
    let split =
        "\t(bit32.bxor(cmp_a, 0x80000000) :: number)\n\t>= bit32.bxor(x9, 0x80000000) :: number";
    let lines = |test: &str, limit| if_then(test, limit).join("\n");
    assert_eq!(lines(test, 120), format!("if {test} then"));
    assert_eq!(lines(test, 104), format!("if\n\t{test}\nthen"));
    assert_eq!(lines(test, 96), format!("if\n{split}\nthen"));
    assert_eq!(
        lines(&format!("not ({test})"), 96),
        format!("if\n\tnot (\n\t{}\n\t)\nthen", split.replace('\n', "\n\t"))
    );
    assert_eq!(
        lines("math.abs(a) < 1.5 and math.abs(b) < 1.5", 50),
        "if\n\tmath.abs(a) < 1.5\n\tand math.abs(b) < 1.5\nthen"
    );
}

#[test]
fn long_wide_lines_wrap_as_instar_does() {
    let r = |n| Value::Reg(Reg(n));
    let program = Program {
        arch: Arch::X86_64,
        entry: 0x8000_0000,
        data: Vec::new(),
        bss_size: 0,
        rodata: 0..0,
        constants: lasm_ir::DATA_BASE,
        protects: false,
        faults: Vec::new(),
        slots: Vec::new(),
        sources: Vec::new(),
        labels: Vec::new(),
        taken: Vec::new(),
        data_labels: Vec::new(),
        exit: Reg(10),
        copies: Vec::new(),
        odd: Vec::new(),
        rewrites: None,
        flags: None,
        vector: None,
        resizes: false,
        za: None,
        threads: false,
        asks: false,
        library: None,
        blocks: vec![Block {
            addr: 0x8000_0000,
            ops: vec![Op::Wide {
                op: WideOp::DivS,
                dst: vec![Reg(106), Reg(107), Reg(108), Reg(109)],
                args: vec![r(0), r(4), r(105), r(105), r(2), r(104), Value::Imm(32)],
            }],
            term: Terminator::EndOfText,
        }],
    };
    let out = emit(&program, "w.s", &PLAIN);
    assert!(
        out.contains("w4: number = i64.divs(\n\t\t\t\t\t\tr[0],\n\t\t\t\t\t\tr[4],"),
        "{out}"
    );
    assert!(out.lines().all(|l| l.replace('\t', "    ").len() <= 100));
}

#[test]
fn trap_raises_error() {
    let program = Program {
        arch: Arch::X86_64,
        entry: 0x8000_0000,
        data: Vec::new(),
        bss_size: 0,
        rodata: 0..0,
        constants: lasm_ir::DATA_BASE,
        protects: false,
        faults: Vec::new(),
        slots: Vec::new(),
        sources: Vec::new(),
        labels: Vec::new(),
        taken: Vec::new(),
        data_labels: Vec::new(),
        exit: Reg(10),
        copies: Vec::new(),
        odd: Vec::new(),
        rewrites: None,
        flags: None,
        vector: None,
        resizes: false,
        za: None,
        threads: false,
        asks: false,
        library: None,
        blocks: vec![Block {
            addr: 0x8000_0000,
            ops: vec![Op::Trap("illegal instruction".into())],
            term: Terminator::EndOfText,
        }],
    };
    let out = emit(&program, "t.s", &PLAIN);
    assert!(out.contains("error(\"lasm: illegal instruction\", 0)"));
    assert!(!out.contains("past the end of .text"), "{out}");
}

#[test]
fn trap_message_is_escaped() {
    let program = Program {
        arch: Arch::X86_64,
        entry: 0x8000_0000,
        data: Vec::new(),
        bss_size: 0,
        rodata: 0..0,
        constants: lasm_ir::DATA_BASE,
        protects: false,
        faults: Vec::new(),
        slots: Vec::new(),
        sources: Vec::new(),
        labels: Vec::new(),
        taken: Vec::new(),
        data_labels: Vec::new(),
        exit: Reg(10),
        copies: Vec::new(),
        odd: Vec::new(),
        rewrites: None,
        flags: None,
        vector: None,
        resizes: false,
        za: None,
        threads: false,
        asks: false,
        library: None,
        blocks: vec![Block {
            addr: 0x8000_0000,
            ops: vec![Op::Trap("bad \"x\" \\ y".into())],
            term: Terminator::EndOfText,
        }],
    };
    assert!(emit(&program, "t.s", &PLAIN).contains(r#"error("lasm: bad \034x\034 \\ y", 0)"#));
}

#[test]
fn registers_are_locals_named_after_the_isa() {
    let out = emit(&lasm_riscv::compile(HELLO).unwrap(), "hello.s", &PLAIN);
    assert!(out.contains("\t\tlocal a0: number = r[10]\n"), "{out}");
    assert!(out.contains("\t\t\t\ta7 = 64\n"), "{out}");
}

#[test]
fn syscall_writes_back_its_reads() {
    let out = emit(&lasm_riscv::compile(HELLO).unwrap(), "hello.s", &PLAIN);
    assert!(
        out.contains("r[10] = a0\n\t\t\t\tr[11] = a1\n\t\t\t\tr[12] = a2\n\t\t\t\tr[17] = a7\n\t\t\t\tif not sys() then"),
        "{out}"
    );
    assert!(out.contains("\t\t\t\tend\n\t\t\t\ta0 = r[10]\n"), "{out}");
}

#[test]
fn exit_block_stores_the_exit_register() {
    let out = emit(
        &lasm_riscv::compile(BRANCHES).unwrap(),
        "branches.s",
        &PLAIN,
    );
    assert!(
        out.contains(
            "[0x00000000] = function(): number?\n\t\t\t\tr[10] = a0\n\t\t\t\treturn nil\n"
        ),
        "{out}"
    );
}

#[test]
fn temps_are_block_locals() {
    let r = |n| Value::Reg(Reg(n));
    let program = named(
        2,
        2..4,
        vec![
            Op::Mov {
                dst: Reg(2),
                src: r(1),
            },
            Op::Simd {
                op: SimdOp::Add,
                bits: 32,
                dst: vec![Reg(2), Reg(3)],
                args: vec![r(2), r(2), r(2), r(2), r(1), r(1), r(1), r(1)],
            },
            Op::Mov {
                dst: Reg(0),
                src: r(3),
            },
        ],
    );
    let out = emit(&program, "t.s", &PLAIN);
    assert!(out.contains("\t\t\t\tlocal t2 = r[1]\n"), "{out}");
    assert!(
        out.contains("\t\t\t\tlocal t3: number\n\t\t\t\tdo\n"),
        "{out}"
    );
    assert!(out.contains("t2, t3 = w1, w2"), "{out}");
    assert!(out.contains("\t\t\t\ts0 = t3\n"), "{out}");
    assert!(!out.contains("local t2: number = r[2]"), "{out}");
}

#[test]
fn temps_the_block_never_reads_go_to_underscore() {
    let r = |n| Value::Reg(Reg(n));
    let program = named(
        2,
        2..4,
        vec![
            Op::Mov {
                dst: Reg(2),
                src: r(1),
            },
            Op::Wide {
                op: WideOp::Shl,
                dst: vec![Reg(0), Reg(3)],
                args: vec![r(0), r(1), r(0), r(1)],
            },
        ],
    );
    let out = emit(&program, "t.s", &PLAIN);
    assert!(out.contains("\t\t\t\tlocal _ = r[1]\n"), "{out}");
    assert!(
        out.contains("local w1: number, _w2: number = i64.shl("),
        "{out}"
    );
    assert!(out.contains("\t\t\t\t\ts0 = w1\n\t\t\t\tend"), "{out}");
}

#[test]
fn registers_past_the_local_limit_stay_in_the_table() {
    let ops = (0..190)
        .map(|n| Op::Bin {
            op: BinOp::Add,
            dst: Reg(n),
            a: Value::Reg(Reg(n)),
            b: Value::Imm(1),
        })
        .collect();
    let out = emit(&named(190, 0..0, ops), "t.s", &PLAIN);
    assert!(out.contains("local s179: number = r[179]"), "{out}");
    assert!(!out.contains("local s180"), "{out}");
    assert!(
        out.contains(
            "\t\t\t\ts179 = bit32.bor(s179 + 1, 0) :: number\n\t\t\t\tr[180] = bit32.bor(r[180] + 1, 0) :: number\n"
        ),
        "{out}"
    );
}

#[test]
fn long_calls_put_each_argument_on_its_own_line() {
    let args: Vec<String> = (0..8).map(|i| format!("xmm{}_{}", i / 4, i % 4)).collect();
    let line = assign(4, 100, "t168 =", "simd.test8", &args, " :: number");
    assert_eq!(
        line,
        "t168 = simd.test8(\n\t\t\t\t\txmm0_0,\n\t\t\t\t\txmm0_1,\n\t\t\t\t\txmm0_2,\n\t\t\t\t\txmm0_3,\n\t\t\t\t\txmm1_0,\n\t\t\t\t\txmm1_1,\n\t\t\t\t\txmm1_2,\n\t\t\t\t\txmm1_3\n\t\t\t\t) :: number"
    );
}

#[test]
fn header_names_the_arch_version_and_counts() {
    let out = emit(&lasm_riscv::compile(HELLO).unwrap(), "hello.s", &COMMENTED);
    let version = env!("CARGO_PKG_VERSION");
    assert!(out.contains("-- arch: riscv32\n"), "{out}");
    assert!(out.contains(&format!("-- lasm {version}\n")), "{out}");
    assert!(
        out.contains(
            "-- 8 instructions, 1 block, 4 registers in locals, 8 ops (12 before cleanup)\n"
        ),
        "{out}"
    );
}

#[test]
fn blocks_are_headed_by_their_labels() {
    let out = emit(&lasm_riscv::compile(BRANCHES).unwrap(), "b.s", &COMMENTED);
    assert!(out.contains("\t\t\t-- main\n\t\t\t[0x80000000] ="), "{out}");
    assert!(out.contains("\t\t\t-- loop\n\t\t\t[0x80000008] ="), "{out}");
    assert!(out.contains("\t\t\tend,\n\t\t\t[0x80000010] ="), "{out}");
}

#[test]
fn one_line_instructions_are_commented_at_the_end() {
    let out = emit(&lasm_riscv::compile(HELLO).unwrap(), "hello.s", &COMMENTED);
    assert!(
        out.contains("\t\t\t\ta0 = 1 -- hello.s:7  li a0, 1\n"),
        "{out}"
    );
    assert!(
        out.contains("\t\t\t\ta1 = 4096 -- hello.s:8  la a1, msg\n"),
        "{out}"
    );
    assert!(
        out.contains("\t\t\t\t-- 0x80000014 hello.s:11  ecall  syscall a7\n\t\t\t\tr[10] = a0\n"),
        "{out}"
    );
}

#[test]
fn a_compare_folded_into_a_branch_is_commented_on_its_test() {
    let src = "main:\n    movl $3, %ecx\n.Lloop:\n    subl $1, %ecx\n    cmpl $0, %ecx\n    jne .Lloop\n    ret\n";
    let mut program = lasm_x86::compile(src).unwrap();
    lasm_ir::opt::run(&mut program);
    let out = emit(&program, "c.s", &COMMENTED);
    assert!(
        out.contains(
            "-- 0x8000000B c.s:6  jne .Lloop  if not equal goto .Lloop\n\t\t\t\t\tif rcx_lo ~= 0 then -- c.s:5  cmpl $0, %ecx\n"
        ),
        "{out}"
    );
    assert!(!out.contains("-- 0x80000008 c.s:5"), "{out}");
}

#[test]
fn a_folded_compare_comments_its_own_branch_in_a_loop() {
    let src = "main:\n    movl $3, %ecx\n.Lloop:\n    testl %ecx, %ecx\n    jne .Lbody\n    ret\n.Lbody:\n    subl $1, %ecx\n    cmpl $9, %ecx\n    jle .Lloop\n    ret\n";
    let mut program = lasm_x86::compile(src).unwrap();
    lasm_ir::opt::run(&mut program);
    let out = emit(&program, "c.s", &COMMENTED);
    let line = |text: &str| out.lines().find(|l| l.contains(text)).unwrap_or_default();
    assert!(
        line("c.s:4  testl").trim_start().starts_with("if "),
        "{out}"
    );
    assert!(line("c.s:9  cmpl").trim_start().starts_with("if "), "{out}");
}

#[test]
fn the_header_maps_labels_and_their_loops() {
    let src = "main:\n    li t0, 10\nloop:\n    andi t1, t0, 1\n    beqz t1, even\n    addi a0, a0, 3\n    j next\neven:\n    addi a0, a0, 1\nnext:\n    addi t0, t0, -1\n    bnez t0, loop\n    ret\n";
    let out = emit(&lasm_riscv::compile(src).unwrap(), "r.s", &COMMENTED);
    let map = "-- Labels:\n\
               --   main  0x80000000-0x80000003\n\
               --   loop  0x80000004-0x80000013  loop 1\n\
               --   even  0x80000014-0x80000017  loop 1\n\
               --   next  0x80000018-0x80000023  loop 1\n\
               return {";
    assert!(out.contains(map), "{out}");
    let plain = emit(&lasm_riscv::compile(src).unwrap(), "r.s", &PLAIN);
    assert!(!plain.contains("-- Labels"), "{plain}");
}

#[test]
fn comments_can_be_left_out() {
    let out = emit(&lasm_riscv::compile(BRANCHES).unwrap(), "b.s", &PLAIN);
    let comments: Vec<&str> = out
        .lines()
        .filter(|l| l.trim_start().starts_with("--") && !l.starts_with("--!"))
        .collect();
    assert_eq!(comments.len(), 1, "{out}");
}

#[test]
fn escapes_data() {
    let program = lasm_riscv::compile(".data\n.byte 97, 34, 92, 10, 255, 0, 49").unwrap();
    assert!(emit(&program, "x.s", &PLAIN).contains(r#"data = "a\034\\\n\255\0001","#));
}

#[test]
fn large_constants_read_as_small_negatives_or_hex() {
    let bin = |op, a, b| Op::Bin {
        op,
        dst: Reg(0),
        a,
        b,
    };
    let ops = vec![
        bin(BinOp::Add, Value::Imm(0xFFFF_FFFF), Value::Reg(Reg(1))),
        bin(BinOp::Sub, Value::Reg(Reg(1)), Value::Imm(0xFFFF_FFFE)),
        Op::Mov {
            dst: Reg(1),
            src: Value::Imm(0xFFFF_FFFF),
        },
        Op::Mov {
            dst: Reg(1),
            src: Value::Imm(65535),
        },
    ];
    let out = emit(&named(2, 0..0, ops), "t.s", &PLAIN);
    assert!(out.contains("s0 = bit32.bor(s1 - 1, 0)"), "{out}");
    assert!(out.contains("s0 = bit32.bor(s1 + 2, 0)"), "{out}");
    assert!(out.contains("s1 = 0xFFFFFFFF"), "{out}");
    assert!(out.contains("s1 = 65535"), "{out}");
    assert!(!out.contains("4294967295"), "{out}");
}

#[test]
fn a_program_that_changes_its_code_says_what_each_block_runs() {
    let five = Op::Mov {
        dst: Reg(0),
        src: Value::Imm(5),
    };
    let mut p = named(2, 0..0, vec![Op::Source(0), five, Op::Source(1)]);
    let instruction = |addr| Source {
        addr,
        end: addr + 2,
        line: 1,
        text: String::new(),
        note: None,
        access: None,
        call: false,
        syncs: false,
    };
    p.sources = vec![instruction(0x1000), instruction(0x1002)];
    p.blocks[0].addr = 0x1000;
    p.blocks[0].term = Terminator::JumpIndirect {
        base: Reg(1),
        offset: 0,
        link: None,
    };
    p.entry = 0x1000;
    p.rodata = 0x1000..0x1006;
    p.odd = std::iter::once(0x1000..0x1006).collect();
    p.rewrites = Some(Rewrites {
        state: vec![Reg(0), Reg(1)],
    });
    p.za = Some(0x2000);
    let out = emit(&p, "test.s", &PLAIN);
    assert!(out.contains("odd = { 0x00001000, 0x00001006 },"), "{out}");
    assert!(out.contains("za = 0x00002000,"), "{out}");
    assert!(
        out.contains("[0x00001000] = { 0x00001000, 0x00001006 },"),
        "{out}"
    );
    assert!(
        out.contains("rt.save = function()") && out.contains("r[0] = s0"),
        "{out}"
    );
    assert!(
        out.contains("rt.load = function()") && out.contains("s0 = r[0]"),
        "{out}"
    );
    // The low bit of the address says which kind of code is there.
    assert!(out.contains("return r[1]\n"), "{out}");
}

#[test]
fn temps_past_the_local_limit_stay_in_the_register_table() {
    let emitted = |one: &str| {
        let source = format!("main:\nstmxcsr -4(%rsp)\n{one}\nret\n");
        emit(&lasm_x86::compile(&source).unwrap(), "t.s", &PLAIN)
    };
    let kept = |out: &str| (692..1024).any(|n| out.contains(&format!("r[{n}] = ")));
    assert!(kept(&emitted("vfmadd231ph %zmm1, %zmm2, %zmm3{%k1}")));
    assert!(!kept(&emitted("vpaddd %zmm1, %zmm2, %zmm3{%k1}")));
}

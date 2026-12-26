use super::*;

#[test]
fn call_results_are_typed_for_the_luau_solver() {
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
            ops: vec![
                Op::Load {
                    dst: Reg(5),
                    base: Reg(4),
                    offset: 0,
                    size: 4,
                    signed: false,
                },
                Op::Float {
                    op: FloatOp::Add,
                    bits: 64,
                    dst: vec![Reg(32), Reg(33)],
                    args: vec![r(32), r(33), r(36), r(37)],
                },
            ],
            term: Terminator::EndOfText,
        }],
    };
    let out = emit(&program, "t.s", &PLAIN);
    assert!(
        out.contains("r[5] = buffer.readu32(m, at(r[4], 0, 4)) :: number"),
        "{out}"
    );
    assert!(
        out.contains("local w1: number, w2: number = fp.add64("),
        "{out}"
    );
    assert!(out.contains("r[32], r[33] = w1, w2"), "{out}");
}

#[test]
fn clock_and_random_call_the_runtime() {
    let mut slots: Vec<Slot> = (0..12)
        .map(|n| Slot {
            name: format!("x{n}"),
            kind: SlotKind::Register,
            role: None,
        })
        .collect();
    slots[11].kind = SlotKind::Temp;
    let program = Program {
        arch: Arch::Riscv32,
        entry: 0x8000_0000,
        data: Vec::new(),
        bss_size: 0,
        rodata: 0..0,
        constants: lasm_ir::DATA_BASE,
        protects: false,
        faults: Vec::new(),
        slots,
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
            ops: vec![
                Op::Clock {
                    dst: vec![Reg(10), Reg(11)],
                },
                Op::Random {
                    dst: vec![Reg(12), Reg(13)],
                },
            ],
            term: Terminator::Jump(0),
        }],
    };
    let out = emit(&program, "t.s", &PLAIN);
    assert!(out.contains("local clock = rt.clock"), "{out}");
    assert!(out.contains("= clock()"), "{out}");
    assert!(out.contains("local random = rt.random"), "{out}");
    assert!(out.contains("= random()"), "{out}");
}

#[test]
fn small_constant_multiply_is_inline() {
    let mul = |dst, c| Op::Bin {
        op: BinOp::Mul,
        dst: Reg(dst),
        a: Value::Reg(Reg(1)),
        b: Value::Imm(c),
    };
    let ops = vec![
        mul(2, 12),
        mul(3, 0x1F_FFFF),
        mul(1, 0x20_0000),
        mul(2, 0xFFFF_FFFE),
    ];
    let out = emit(&named(4, 0..0, ops), "c.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    assert!(out.contains("s2 = bit32.bor(s1 * 12, 0)"), "{out}");
    assert!(out.contains("s3 = bit32.bor(s1 * 0x001FFFFF, 0)"), "{out}");
    assert!(out.contains("s1 = s1 * 32 % 65536 * 65536"), "{out}");
    assert!(
        out.contains("s2 = bit32.bor(s1 * 65534 + s1 * 65535 % 65536 * 65536, 0)"),
        "{out}"
    );
}

#[test]
fn multiplies_run_inline() {
    let bin = |op, dst| Op::Bin {
        op,
        dst: Reg(dst),
        a: Value::Reg(Reg(1)),
        b: Value::Reg(Reg(2)),
    };
    let ops = vec![
        bin(BinOp::Mul, 3),
        bin(BinOp::Mulhu, 4),
        bin(BinOp::Mulh, 5),
        bin(BinOp::Mulhsu, 6),
    ];
    let out = emit(&named(7, 0..0, ops), "c.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    assert!(!out.contains("i32."), "{out}");

    assert!(
        out.contains("s3 = bit32.bor(s1 % 65536 * s2 + s1 // 65536 * s2 % 65536 * 65536, 0)"),
        "{out}"
    );
    assert!(
        out.contains("local x = bit32.bxor(s1, 0x80000000) - 0x80000000"),
        "{out}"
    );
    assert!(
        out.contains("local y = bit32.bxor(s2, 0x80000000) - 0x80000000"),
        "{out}"
    );
    assert!(
        out.contains("local mid = xl * yh + xh * yl + xl * yl // 65536"),
        "{out}"
    );
    assert!(
        out.contains("s4 = bit32.bor(xh * yh + mid // 65536, 0)"),
        "{out}"
    );
}

#[test]
fn signed_compares_flip_the_sign_bit_inline() {
    let slt = |dst, b| Op::Bin {
        op: BinOp::Slt,
        dst: Reg(dst),
        a: Value::Reg(Reg(1)),
        b,
    };
    let ops = vec![slt(2, Value::Reg(Reg(3))), slt(4, Value::Imm(0xFFFF_FFFF))];
    let out = emit(&named(5, 0..0, ops), "c.s", &PLAIN)
        .replace("r[", "s")
        .replace("]", "");
    assert!(!out.contains("i32."), "{out}");
    assert!(
        out.contains(
            "s2 = if\n\t\t\t\t\t\t(bit32.bxor(s1, 0x80000000) :: number)\n\t\t\t\t\t\t< bit32.bxor(s3, 0x80000000) :: number\n"
        ),
        "{out}"
    );
    assert!(
        out.contains("s4 = if (bit32.bxor(s1, 0x80000000) :: number) < 0x7FFFFFFF then 1 else 0"),
        "{out}"
    );
}

#[test]
fn a_multiply_too_wide_for_one_line_splits_in_a_block() {
    let mut program = named(
        4,
        0..0,
        vec![
            Op::Mov {
                dst: Reg(1),
                src: Value::Imm(5),
            },
            Op::Mov {
                dst: Reg(2),
                src: Value::Imm(7),
            },
            Op::Bin {
                op: BinOp::Mul,
                dst: Reg(3),
                a: Value::Reg(Reg(1)),
                b: Value::Reg(Reg(2)),
            },
            Op::Mov {
                dst: Reg(0),
                src: Value::Reg(Reg(3)),
            },
        ],
    );
    program.slots[1].name = "a_long_register_name".to_string();
    program.slots[2].name = "another_long_name".to_string();
    let out = emit(&program, "c.s", &PLAIN);
    let has = |text: &str| out.contains(&text.replace('\n', "\n\t\t\t\t"));
    assert!(!out.contains("i32."), "{out}");
    assert!(
        has(
            "do\n\tlocal high = a_long_register_name // 65536 * another_long_name % 65536\n\t\
             s3 = bit32.bor(a_long_register_name % 65536 * another_long_name + high * 65536, 0)\nend"
        ),
        "{out}"
    );
}

#[test]
fn bit_counts_and_byte_swaps_use_bit32() {
    let src = ".attribute arch, \"rv32i2p1_zbb1p0\"\n.globl _start\n_start:\nclz a1, a0\nctz a2, a0\nrev8 a3, a0\nli a7, 93\necall\n";
    let out = emit(&lasm_riscv::compile(src).unwrap(), "t.s", &PLAIN);
    for name in ["countlz", "countrz", "byteswap"] {
        assert!(
            out.contains(&format!("bit32.{name}(r[10])")),
            "{name}\n{out}"
        );
    }
    let src = "main:\nlzcntl %edi, %eax\ntzcntl %edi, %ecx\nbswapl %edi\nret\n";
    let out = emit(&lasm_x86::compile(src).unwrap(), "t.s", &PLAIN);
    for name in ["countlz", "countrz", "byteswap"] {
        assert!(out.contains(&format!("bit32.{name}(")), "{name}\n{out}");
    }
}

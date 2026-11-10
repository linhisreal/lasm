use super::*;

#[test]
fn sse_copies() {
    let m = run(".data\ns: .quad 1, 2\nd: .zero 16\n.text\nmain:\n\
        movdqu s(%rip), %xmm0\nmovaps %xmm0, %xmm1\nmovups %xmm1, d(%rip)\n\
        movq d+8(%rip), %rbx\nmovq %rbx, %xmm2\nmovq %xmm2, %rcx\nmovd %xmm2, %eax\n\
        pxor %xmm1, %xmm1\nmovdqa %xmm1, s(%rip)\nmovq s(%rip), %rdx\nret\n")
    .unwrap();
    assert_eq!(m.reg64(RBX), 2);
    assert_eq!(m.reg64(RCX), 2);
    assert_eq!(m.reg64(RAX), 2);
    assert_eq!(m.reg64(4), 0);
}

const UPPER: &str = ".data\nup: .long 0, 0, 0x11111111, 0x22222222\n.text\n";

#[test]
fn scalar_double_ops() {
    let pairs = [
        (1.5, 2.25),
        (0.1, 0.2),
        (-3.0, 0.0),
        (1e308, 10.0),
        (-0.0, 0.0),
        (0.0, 0.0),
    ];
    for (a, b) in pairs {
        let cases: [(&str, f64); 6] = [
            ("addsd", a + b),
            ("subsd", a - b),
            ("mulsd", a * b),
            ("divsd", a / b),
            ("minsd", if a < b { a } else { b }),
            ("maxsd", if a > b { a } else { b }),
        ];
        for (op, want) in cases {
            let src = format!(
                "{UPPER}main:\nmovdqu up(%rip), %xmm0\n{}movsd %xmm2, %xmm0\n{}{op} %xmm1, %xmm0\nret",
                set_sd(2, a),
                set_sd(1, b)
            );
            let m = run(&src).unwrap_or_else(|e| panic!("{e}\n{src}"));
            let want = if want.is_nan() {
                0xFFF8_0000_0000_0000
            } else {
                want.to_bits()
            };
            assert_eq!(sd(&m, 0), want, "{op} {a} {b}");
            assert_eq!(
                xmm(&m, 0)[2..],
                [0x1111_1111, 0x2222_2222],
                "{op} keeps the upper lane"
            );
        }
    }
}

#[test]
fn scalar_float_ops() {
    for (a, b) in [(0.1f32, 0.2f32), (1.0, 3.0), (-2.5, 1e-40), (3e38, 3e38)] {
        let cases: [(&str, f32); 6] = [
            ("addss", a + b),
            ("subss", a - b),
            ("mulss", a * b),
            ("divss", a / b),
            ("minss", if a < b { a } else { b }),
            ("maxss", if a > b { a } else { b }),
        ];
        for (op, want) in cases {
            let src = format!("{}{}{op} %xmm1, %xmm0", set_ss(0, a), set_ss(1, b));
            assert_eq!(ok(&src).r[32], want.to_bits(), "{op} {a} {b}");
        }
    }
    let m = ok(&format!(
        "{}sqrtss %xmm1, %xmm0\n{}sqrtsd %xmm2, %xmm3",
        set_ss(1, 2.0),
        set_sd(2, 2.0)
    ));
    assert_eq!(m.r[32], 2f32.sqrt().to_bits());
    assert_eq!(sd(&m, 3), 2f64.sqrt().to_bits());
}

#[test]
fn sse_memory_operands() {
    let m = run(&format!(
        ".data\nx: .quad {}\ny: .long {}\nout: .zero 12\n.text\nmain:\n\
         movdqu x(%rip), %xmm0\nmovsd x(%rip), %xmm0\naddsd x(%rip), %xmm0\n\
         movss y(%rip), %xmm1\nmulss y(%rip), %xmm1\n\
         movsd %xmm0, out(%rip)\nmovss %xmm1, out+8(%rip)\nret",
        1.25f64.to_bits(),
        3f32.to_bits()
    ))
    .unwrap();
    assert_eq!(xmm(&m, 0)[2..], [0, 0], "a load clears the upper lane");
    assert_eq!(sd(&m, 0), 2.5f64.to_bits());
    assert_eq!(m.r[36], 9f32.to_bits());
    let out = 0x1000 + 12;
    assert_eq!(&m.mem[out..out + 8], &2.5f64.to_bits().to_le_bytes());
    assert_eq!(&m.mem[out + 8..out + 12], &9f32.to_bits().to_le_bytes());
}

#[test]
fn packed_ops_work_per_lane() {
    let m = run(&format!(
        ".data\na: .quad {}, {}\nb: .long {}, {}, {}, {}\n.text\nmain:\n\
         movupd a(%rip), %xmm0\naddpd a(%rip), %xmm0\nmovaps b(%rip), %xmm1\nmulps %xmm1, %xmm1\nret",
        1.5f64.to_bits(),
        (-4.0f64).to_bits(),
        1f32.to_bits(),
        2f32.to_bits(),
        3f32.to_bits(),
        0.5f32.to_bits()
    ))
    .unwrap();
    assert_eq!(m.reg64(32), 3f64.to_bits());
    assert_eq!(m.reg64(34), (-8f64).to_bits());
    let squares: Vec<u32> = [1f32, 4.0, 9.0, 0.25].iter().map(|f| f.to_bits()).collect();
    assert_eq!(xmm(&m, 1).to_vec(), squares);
}

#[test]
fn sse_bitwise_ops() {
    let mask = ".data\nmask: .quad 0x7fffffffffffffff, -1\n.text\nmain:\n";
    let m = run(&format!(
        "{mask}{}andpd mask(%rip), %xmm0\nret",
        set_sd(0, -2.5)
    ))
    .unwrap();
    assert_eq!(sd(&m, 0), 2.5f64.to_bits());
    let m = run(&format!(
        "{mask}{}{}xorpd %xmm1, %xmm0\nmovapd %xmm0, %xmm2\nandnpd %xmm1, %xmm2\n\
         movaps %xmm0, %xmm3\norps %xmm1, %xmm3\nmovdqa %xmm0, %xmm4\npand %xmm1, %xmm4\nret",
        set_sd(0, 1.0),
        set_sd(1, -0.0)
    ))
    .unwrap();
    assert_eq!(sd(&m, 0), (-1f64).to_bits());
    assert_eq!(sd(&m, 2), 0, "andn: ~a & b");
    assert_eq!(sd(&m, 3), (-1f64).to_bits());
    assert_eq!(sd(&m, 4), (-0f64).to_bits());
}

#[test]
fn sse_conversions() {
    let m =
        ok("movq $-7, %rax\ncvtsi2sdq %rax, %xmm0\ncvtsi2ssl %eax, %xmm1\ncvtsi2sdl %eax, %xmm2");
    assert_eq!(sd(&m, 0), (-7f64).to_bits());
    assert_eq!(m.r[36], (-7f32).to_bits());
    assert_eq!(sd(&m, 2), (-7f64).to_bits());
    let m = ok(&format!(
        "{}cvttsd2siq %xmm0, %rbx\ncvtsd2si %xmm0, %rcx\ncvttsd2si %xmm0, %edx\ncvtsd2ss %xmm0, %xmm1",
        set_sd(0, -2.5)
    ));
    assert_eq!(m.reg64(RBX), -2i64 as u64);
    assert_eq!(m.reg64(RCX), -2i64 as u64);
    assert_eq!(m.reg64(4), -2i32 as u32 as u64);
    assert_eq!(m.r[36], (-2.5f32).to_bits());
    let m = ok(&format!(
        "{}cvttss2si %xmm0, %ebx\ncvtss2si %xmm0, %rcx\ncvtss2sd %xmm0, %xmm2\n{}cvttsd2si %xmm3, %eax",
        set_ss(0, 3.5),
        set_sd(3, 1e10)
    ));
    assert_eq!(m.reg64(RBX), 3);
    assert_eq!(m.reg64(RCX), 4);
    assert_eq!(sd(&m, 2), 3.5f64.to_bits());
    assert_eq!(
        m.reg64(RAX),
        0x8000_0000,
        "out of range gives the integer indefinite"
    );
}

#[test]
fn float_compares_set_flags() {
    let values = [1.0, 2.0, f64::NAN, -0.0, 0.0];
    let conds = [
        "a", "ae", "b", "be", "e", "ne", "p", "np", "g", "ge", "l", "le", "s", "o",
    ];
    for &x in &values {
        for &y in &values {
            let (zf, pf, cf) = if x.is_nan() || y.is_nan() {
                (true, true, true)
            } else {
                (x == y, false, x < y)
            };
            for cond in conds {
                let want = match cond {
                    "a" => !cf && !zf,
                    "ae" => !cf,
                    "b" => cf,
                    "be" => cf || zf,
                    "e" => zf,
                    "ne" => !zf,
                    "p" => pf,
                    "np" => !pf,
                    "g" => !zf,
                    "ge" => true,
                    "l" => false,
                    "le" => zf,
                    _ => false,
                };
                for op in ["ucomisd", "comisd"] {
                    let src = format!(
                        "{}{}movl $0, %ebx\n{op} %xmm1, %xmm0\nset{cond} %bl",
                        set_sd(0, x),
                        set_sd(1, y)
                    );
                    assert_eq!(ok(&src).r[RBX] & 1, want as u32, "{x} {op} {y} set{cond}");
                }
            }
            let src = format!(
                "{}{}movl $0, %ebx\nucomiss %xmm1, %xmm0\nsetb %bl",
                set_ss(0, x as f32),
                set_ss(1, y as f32)
            );
            assert_eq!(ok(&src).r[RBX], cf as u32, "{x} ucomiss {y}");
        }
    }
}

#[test]
fn float_compare_branches() {
    let src = format!(
        "{}{}movl $1, %eax\nucomisd %xmm1, %xmm0\njp done\njbe done\nmovl $2, %eax\ndone:",
        set_sd(0, 3.0),
        set_sd(1, 2.0)
    );
    assert_eq!(ok(&src).reg64(RAX), 2);
}

#[test]
fn sse_shuffles() {
    let setup = ".data\nx: .long 1, 2, 3, 4\ny: .long 5, 6, 7, 8\n.text\nmain:\n";
    let cases: [(&str, [u32; 4]); 9] = [
        ("unpcklpd %xmm1, %xmm0", [1, 2, 5, 6]),
        ("unpckhpd %xmm1, %xmm0", [3, 4, 7, 8]),
        ("unpcklps %xmm1, %xmm0", [1, 5, 2, 6]),
        ("unpckhps %xmm1, %xmm0", [3, 7, 4, 8]),
        ("movlhps %xmm1, %xmm0", [1, 2, 5, 6]),
        ("movhlps %xmm1, %xmm0", [7, 8, 3, 4]),
        ("shufps $0x1b, %xmm1, %xmm0", [4, 3, 6, 5]),
        ("shufps $0x1b, %xmm0, %xmm0", [4, 3, 2, 1]),
        ("pshufd $0x4e, %xmm1, %xmm0", [7, 8, 5, 6]),
    ];
    for (op, want) in cases {
        let src = format!("{setup}movdqu x(%rip), %xmm0\nmovdqu y(%rip), %xmm1\n{op}\nret");
        let m = run(&src).unwrap_or_else(|e| panic!("{e}\n{src}"));
        assert_eq!(xmm(&m, 0), want, "{op}");
    }
}

#[test]
fn unsupported_sse_errors() {
    for src in [
        "rcppd %xmm1, %xmm0",
        "vrsqrtsd %xmm1, %xmm2, %xmm0",
        "addsd %xmm0, %rax",
    ] {
        let message = error(&format!("main:\n{src}\nret"));
        assert!(
            message.contains("not supported") || message.contains("vector register"),
            "{src}: {message}"
        );
    }
}

#[test]
fn operands_too_small_for_the_instruction_are_errors() {
    for (src, wanted) in [
        ("paddd $1, %xmm2", "a constant can't be used here"),
        (
            "vfnmadd231pd $1, (%rax), %xmm1",
            "a constant can't be used here",
        ),
        ("punpckhwd %rbx, %xmm1", "this register is too small"),
        ("and %dl, %rbx", "this register is too small"),
        ("addq %cx, %rbx", "this register is too small"),
        ("imulq %eax", "this register is too small"),
        ("divq %eax", "this register is too small"),
        ("salq %eax", "this register is too small"),
        ("vcvtps2pd %xmm2", "`vcvtps2pd` needs more operands"),
        ("vbroadcastss $1", "`vbroadcastss` needs more operands"),
        ("vpinsrd $1", "`vpinsrd` needs more operands"),
    ] {
        let message = error(&format!("main:\n{src}\nret"));
        assert!(message.contains(wanted), "{src}: {message}");
    }
}

#[test]
fn nan_operands_keep_their_payload() {
    let nan = f64::from_bits(0x7FF0_0000_0000_0001);
    let m = ok(&format!(
        "{}{}addsd %xmm1, %xmm0\ncvtsd2ss %xmm1, %xmm2",
        set_sd(0, 1.0),
        set_sd(1, nan)
    ));
    assert_eq!(sd(&m, 0), 0x7FF8_0000_0000_0001);
    let m = ok(&format!(
        "{}{}subsd %xmm1, %xmm0",
        set_sd(0, f64::INFINITY),
        set_sd(1, f64::INFINITY)
    ));
    assert_eq!(
        sd(&m, 0),
        0xFFF8_0000_0000_0000,
        "invalid gives the default NaN"
    );
}

const VECTORS: &str = ".data\n.p2align 5\n\
    v1: .quad 0x3ff8000000000000, 0xc004000000000000, 0x400a000000000000, 0x7e37e43c8800759c\n\
    v2: .quad 0x3fe0000000000000, 0xc004000000000000, 0xc020000000000000, 0x7e37e43c8800759c\n\
    f1: .long 0x3fc00000, 0xc0200000, 0x40500000, 0x7149f2ca, 0x40000000, 0x80000000, 0x40e00000, 0x3e800000\n\
    i1: .long 7, -3, 2147483647, -2147483648, 1, 2, 3, 4\n\
    .text\n";

#[test]
fn compare_predicates_write_masks() {
    let nan = f64::NAN;
    let pairs = [(1.0, 2.0), (2.0, 1.0), (3.0, 3.0), (nan, 1.0), (1.0, nan)];
    type Predicate = fn(f64, f64) -> bool;
    let named: [(&str, u8, Predicate); 8] = [
        ("eq", 0, |a, b| a == b),
        ("lt", 1, |a, b| a < b),
        ("le", 2, |a, b| a <= b),
        ("unord", 3, |a, b| a.is_nan() || b.is_nan()),
        ("neq", 4, |a, b| a != b),
        ("nlt", 5, |a, b| a >= b || a.is_nan() || b.is_nan()),
        ("nle", 6, |a, b| a > b || a.is_nan() || b.is_nan()),
        ("ord", 7, |a, b| !a.is_nan() && !b.is_nan()),
    ];
    for (a, b) in pairs {
        for (pred, imm, f) in named {
            let want = if f(a, b) { u64::MAX } else { 0 };
            let setup = format!(
                "{UPPER}main:\nmovdqu up(%rip), %xmm0\n{}movsd %xmm2, %xmm0\n{}",
                set_sd(2, a),
                set_sd(1, b)
            );
            for src in [
                format!("{setup}cmp{pred}sd %xmm1, %xmm0\nret"),
                format!("{setup}cmpsd ${imm}, %xmm1, %xmm0\nret"),
            ] {
                let m = run(&src).unwrap();
                assert_eq!(sd(&m, 0), want, "{a} {pred} {b}");
                assert_eq!(xmm(&m, 0)[2..], [0x1111_1111, 0x2222_2222]);
            }
        }
    }
}

#[test]
fn vex_compare_predicates() {
    let cases: [(u8, f64, f64, bool); 6] = [
        (0x1e, 2.0, 1.0, true),
        (0x1e, 1.0, 2.0, false),
        (0x0d, 1.0, 1.0, true),
        (0x0b, 1.0, 1.0, false),
        (0x0f, 1.0, 2.0, true),
        (0x18, f64::NAN, 1.0, true),
    ];
    for (imm, a, b, hit) in cases {
        let m = ok(&format!(
            "{}{}vcmpsd ${imm}, %xmm1, %xmm0, %xmm2",
            set_sd(0, a),
            set_sd(1, b)
        ));
        assert_eq!(
            sd(&m, 2),
            if hit { u64::MAX } else { 0 },
            "{imm:#x} {a} {b}"
        );
    }
    let m = run(&format!(
        "{VECTORS}main:\nvmovupd v1(%rip), %ymm0\nvcmpltpd v2(%rip), %ymm0, %ymm1\nret"
    ))
    .unwrap();
    assert_eq!(ymm(&m, 1), [0, 0, 0, 0, 0, 0, 0, 0]);
    let m = run(&format!(
        "{VECTORS}main:\nvmovupd v2(%rip), %ymm0\nvcmplepd v1(%rip), %ymm0, %ymm1\nret"
    ))
    .unwrap();
    assert_eq!(ymm(&m, 1), [!0, !0, !0, !0, !0, !0, !0, !0]);
}

#[test]
fn packed_conversions() {
    let m = run(&format!(
        "{VECTORS}main:\nmovdqu i1(%rip), %xmm0\ncvtdq2pd %xmm0, %xmm1\ncvtdq2ps %xmm0, %xmm2\n\
         movups f1(%rip), %xmm3\ncvtps2pd %xmm3, %xmm4\ncvttps2dq %xmm3, %xmm5\ncvtps2dq %xmm3, %xmm6\n\
         movupd v1(%rip), %xmm7\ncvtpd2ps %xmm7, %xmm8\ncvttpd2dq %xmm7, %xmm9\ncvtpd2dq %xmm7, %xmm10\nret"
    ))
    .unwrap();
    let d = |n: usize, i: usize| f64::from_bits(m.reg64(32 + 4 * n + 2 * i));
    assert_eq!((d(1, 0), d(1, 1)), (7.0, -3.0));
    assert_eq!(
        xmm(&m, 2).map(f32::from_bits),
        [7.0, -3.0, 2147483647.0, -2147483648.0]
    );
    assert_eq!((d(4, 0), d(4, 1)), (1.5, -2.5));
    assert_eq!(xmm(&m, 5).map(|v| v as i32), [1, -2, 3, i32::MIN]);
    assert_eq!(xmm(&m, 6).map(|v| v as i32), [2, -2, 3, i32::MIN]);
    assert_eq!(xmm(&m, 8), [1.5f32.to_bits(), (-2.5f32).to_bits(), 0, 0]);
    assert_eq!(xmm(&m, 9).map(|v| v as i32), [1, -2, 0, 0]);
    assert_eq!(xmm(&m, 10).map(|v| v as i32), [2, -2, 0, 0]);
    let m = run(&format!(
        "{VECTORS}main:\nvcvtdq2pd i1(%rip), %ymm0\nvmovupd v1(%rip), %ymm1\nvcvtpd2psy %ymm1, %xmm2\nret"
    ))
    .unwrap();
    let want: Vec<u32> = [7.0f64, -3.0, 2147483647.0, -2147483648.0]
        .iter()
        .flat_map(|v| [v.to_bits() as u32, (v.to_bits() >> 32) as u32])
        .collect();
    assert_eq!(ymm(&m, 0).to_vec(), want);
    assert_eq!(
        ymm(&m, 2),
        [
            1.5f32.to_bits(),
            (-2.5f32).to_bits(),
            3.25f32.to_bits(),
            f32::INFINITY.to_bits(),
            0,
            0,
            0,
            0
        ]
    );
}

#[test]
fn round_immediates() {
    for (v, want) in [
        (2.5, [2.0, 2.0, 3.0, 2.0]),
        (-2.5, [-2.0, -3.0, -2.0, -2.0]),
        (1.75, [2.0, 1.0, 2.0, 1.0]),
    ] {
        for (imm, w) in want.iter().enumerate() {
            let m = ok(&format!("{}roundsd ${imm}, %xmm0, %xmm1", set_sd(0, v)));
            assert_eq!(f64::from_bits(sd(&m, 1)), *w, "roundsd {imm} {v}");
            let m = ok(&format!(
                "{}roundss ${imm}, %xmm0, %xmm1",
                set_ss(0, v as f32)
            ));
            assert_eq!(
                f32::from_bits(xmm(&m, 1)[0]),
                *w as f32,
                "roundss {imm} {v}"
            );
        }
    }
    let m = run(&format!(
        "{VECTORS}main:\nmovupd v1(%rip), %xmm0\nroundpd $1, %xmm0, %xmm1\nvroundps $2, f1(%rip), %ymm2\nret"
    ))
    .unwrap();
    assert_eq!(f64::from_bits(sd(&m, 1)), 1.0);
    assert_eq!(f64::from_bits(m.reg64(32 + 4 + 2)), -3.0);
    assert_eq!(
        ymm(&m, 2).map(f32::from_bits),
        [2.0, -2.0, 4.0, 1e30, 2.0, -0.0, 7.0, 1.0]
    );
}

fn with_mxcsr(rc: u32, body: &str) -> Machine {
    ok(&mxcsr_program(0x1F80 | (rc << 13), body))
}

fn mxcsr_program(mxcsr: u32, body: &str) -> String {
    format!(
        "subq $8, %rsp\nmovl ${mxcsr}, (%rsp)\nldmxcsr (%rsp)\n{body}stmxcsr 4(%rsp)\nmovl 4(%rsp), %ebx\naddq $8, %rsp"
    )
}

#[test]
fn mxcsr_rounding_modes() {
    let tiny = 2f64.powi(-60);
    let one = 1f64.to_bits();
    for (rc, sum, conv, narrow) in [
        (0, one, 2i64, 0x3F80_0000u32),
        (1, one, 2, 0x3F80_0000),
        (2, one + 1, 3, 0x3F80_0001),
        (3, one, 2, 0x3F80_0000),
    ] {
        let m = with_mxcsr(
            rc,
            &format!(
                "{}{}addsd %xmm1, %xmm0\n{}cvtsd2si %xmm2, %rcx\ncvtsd2ss %xmm0, %xmm3\n",
                set_sd(0, 1.0),
                set_sd(1, tiny),
                set_sd(2, 2.1)
            ),
        );
        assert_eq!(sd(&m, 0), sum, "rc {rc}");
        assert_eq!(m.reg64(RCX) as i64, conv, "rc {rc}");
        assert_eq!(xmm(&m, 3)[0], narrow, "rc {rc}");
        assert_eq!(
            m.reg64(RBX),
            0x1FA0 | (rc as u64) << 13,
            "inexact is raised"
        );
        let m = with_mxcsr(
            rc,
            &format!("{}roundsd $4, %xmm0, %xmm1\n", set_sd(0, -2.5)),
        );
        assert_eq!(
            f64::from_bits(sd(&m, 1)),
            [-2.0, -3.0, -2.0, -2.0][rc as usize]
        );
    }
    let m = ok("stmxcsr -4(%rsp)\nmovl -4(%rsp), %eax");
    assert_eq!(m.reg64(RAX), 0x1F80);
}

#[test]
fn vex_scalar_and_ymm_ops() {
    let m = run(&format!(
        "{VECTORS}main:\nvmovupd v1(%rip), %ymm1\nvmovupd v2(%rip), %ymm2\n\
         vaddsd %xmm2, %xmm1, %xmm0\nvaddpd %ymm2, %ymm1, %ymm3\nvmulpd v1(%rip), %ymm1, %ymm4\nret"
    ))
    .unwrap();
    let d = |words: &[u32]| f64::from_bits(words[0] as u64 | (words[1] as u64) << 32);
    let y0 = ymm(&m, 0);
    assert_eq!(d(&y0[0..2]), 2.0);
    assert_eq!(d(&y0[2..4]), -2.5, "upper lane comes from the first source");
    assert_eq!(y0[4..], [0, 0, 0, 0], "VEX zeroes the ymm upper half");
    let y3 = ymm(&m, 3);
    let sums: Vec<f64> = (0..4).map(|i| d(&y3[2 * i..])).collect();
    assert_eq!(sums, [2.0, -5.0, -4.75, 2e300]);
    let y4 = ymm(&m, 4);
    assert_eq!(d(&y4[6..8]), f64::INFINITY);
}

#[test]
fn legacy_sse_keeps_ymm_upper() {
    let m = run(&format!(
        "{VECTORS}main:\nvmovupd v1(%rip), %ymm0\naddpd %xmm0, %xmm0\nvmovupd v1(%rip), %ymm1\n\
         vaddpd %xmm1, %xmm1, %xmm1\nret"
    ))
    .unwrap();
    assert_ne!(ymm(&m, 0)[4..], [0, 0, 0, 0]);
    assert_eq!(ymm(&m, 1)[4..], [0, 0, 0, 0]);
    let m = run(&format!(
        "{VECTORS}main:\nvmovupd v1(%rip), %ymm2\nvzeroupper\nret"
    ))
    .unwrap();
    assert_eq!(ymm(&m, 2)[4..], [0, 0, 0, 0]);
    assert_ne!(ymm(&m, 2)[..4], [0, 0, 0, 0]);
}

#[test]
fn avx_lane_moves() {
    let m = run(&format!(
        "{VECTORS}main:\nvbroadcastsd v1+8(%rip), %ymm0\nvbroadcastss f1+4(%rip), %xmm1\n\
         vmovupd v1(%rip), %ymm2\nvextractf128 $1, %ymm2, %xmm3\nvinsertf128 $1, %xmm2, %ymm2, %ymm4\n\
         vperm2f128 $0x01, %ymm2, %ymm2, %ymm5\nvpermilpd $5, %ymm2, %ymm6\nvpermpd $0x1b, %ymm2, %ymm7\nret"
    ))
    .unwrap();
    let neg = (-2.5f64).to_bits();
    let pair = [neg as u32, (neg >> 32) as u32];
    assert_eq!(ymm(&m, 0).to_vec(), pair.repeat(4));
    assert_eq!(
        ymm(&m, 1),
        [
            (-2.5f32).to_bits(),
            (-2.5f32).to_bits(),
            (-2.5f32).to_bits(),
            (-2.5f32).to_bits(),
            0,
            0,
            0,
            0
        ]
    );
    let y2 = ymm(&m, 2);
    assert_eq!(xmm(&m, 3), [y2[4], y2[5], y2[6], y2[7]]);
    assert_eq!(ymm(&m, 3)[4..], [0, 0, 0, 0]);
    assert_eq!(ymm(&m, 4)[4..], y2[..4]);
    assert_eq!(ymm(&m, 5)[..4], y2[4..]);
    assert_eq!(ymm(&m, 5)[4..], y2[..4]);
    assert_eq!(
        ymm(&m, 6),
        [y2[2], y2[3], y2[0], y2[1], y2[6], y2[7], y2[4], y2[5]]
    );
    assert_eq!(
        ymm(&m, 7),
        [y2[6], y2[7], y2[4], y2[5], y2[2], y2[3], y2[0], y2[1]]
    );
}

#[test]
fn intel_ymmword_operands() {
    let att = compile(&format!(
        "{VECTORS}main:\nvmovupd v1(%rip), %ymm0\nvaddpd %ymm0, %ymm0, %ymm1\nret"
    ))
    .unwrap();
    let intel = compile(&format!(
        ".intel_syntax noprefix\n{VECTORS}main:\nvmovupd ymm0, YMMWORD PTR v1[rip]\nvaddpd ymm1, ymm0, ymm0\nret"
    ))
    .unwrap();
    assert_eq!(att.blocks, intel.blocks);
}

#[test]
fn mxcsr_records_exceptions() {
    let tiny = f64::from_bits(1);
    for (body, flags) in [
        (
            format!("{}{}divsd %xmm1, %xmm0\n", set_sd(0, 1.0), set_sd(1, 0.0)),
            0x4,
        ),
        (format!("{}sqrtsd %xmm0, %xmm0\n", set_sd(0, -1.0)), 0x1),
        (
            format!(
                "{}{}mulsd %xmm1, %xmm0\n",
                set_sd(0, f64::MAX),
                set_sd(1, 2.0)
            ),
            0x28,
        ),
        (
            format!(
                "{}{}mulsd %xmm1, %xmm0\n",
                set_sd(0, 1e-300),
                set_sd(1, 1e-20)
            ),
            0x30,
        ),
        (
            format!("{}{}addsd %xmm1, %xmm0\n", set_sd(0, tiny), set_sd(1, 0.0)),
            0x2,
        ),
        (
            format!(
                "{}{}ucomisd %xmm1, %xmm0\n",
                set_sd(0, f64::NAN),
                set_sd(1, 0.0)
            ),
            0,
        ),
        (
            format!(
                "{}{}comisd %xmm1, %xmm0\n",
                set_sd(0, f64::NAN),
                set_sd(1, 0.0)
            ),
            0x1,
        ),
    ] {
        let m = with_mxcsr(0, &body);
        assert_eq!(m.reg64(RBX) & 0x3F, flags, "{body}");
    }
}

#[test]
fn flush_to_zero_and_denormals_are_zero() {
    let body = format!(
        "{}{}mulsd %xmm1, %xmm0\n",
        set_sd(0, 1e-300),
        set_sd(1, 1e-20)
    );
    let m = ok(&mxcsr_program(0x9F80, &body));
    assert_eq!(sd(&m, 0), 0, "flushed");
    assert_eq!(m.reg64(RBX) & 0x3F, 0x30);
    let tiny = f64::from_bits(1);
    let body = format!("{}{}addsd %xmm1, %xmm0\n", set_sd(0, tiny), set_sd(1, 0.0));
    let m = ok(&mxcsr_program(0x1FC0, &body));
    assert_eq!(sd(&m, 0), 0, "denormal read as zero");
    assert_eq!(m.reg64(RBX) & 0x3F, 0, "and raises nothing");
}

#[test]
fn unmasked_exception_stops_the_program() {
    let body = format!("{}{}divsd %xmm1, %xmm0\n", set_sd(0, 1.0), set_sd(1, 0.0));
    let err = run(&format!("main:\n{}\nret", mxcsr_program(0x1D80, &body)))
        .expect_err("divide by zero traps");
    assert!(err.ends_with("lasm: floating-point exception: ZE"), "{err}");
    assert_eq!(
        ok(&mxcsr_program(0x1D80, &set_sd(0, 1.0))).reg64(RBX) & 0x3F,
        0
    );
}

#[test]
fn sse3_duplicates() {
    let m = run(".data\nx: .long 1, 2, 3, 4\n.text\nmain:\nmovdqu x(%rip), %xmm1\n\
        movddup %xmm1, %xmm0\nmovshdup %xmm1, %xmm2\nmovsldup %xmm1, %xmm3\nmovddup x+8(%rip), %xmm4\nret")
    .unwrap();
    assert_eq!(xmm(&m, 0), [1, 2, 1, 2]);
    assert_eq!(xmm(&m, 2), [2, 2, 4, 4]);
    assert_eq!(xmm(&m, 3), [1, 1, 3, 3]);
    assert_eq!(xmm(&m, 4), [3, 4, 3, 4]);
}

#[test]
fn dpps_lanes_pick_their_own_nan() {
    let m = run(
        ".data\na: .long 0x7fc00001, 0x7fc00002, 0x7fc00003, 0x7fc00004\n\
        b: .long 0x3f800000, 0x3f800000, 0x3f800000, 0x3f800000\n.text\nmain:\n\
        movdqu a(%rip), %xmm0\nmovdqu b(%rip), %xmm1\ndpps $0xff, %xmm1, %xmm0\nret",
    )
    .unwrap();
    assert_eq!(xmm(&m, 0).map(|w| w & 0xf), [2, 1, 4, 3]);
}

#[test]
fn fma_rounds_once() {
    let m = ok(&format!(
        "{}{}{}vfmadd231sd %xmm1, %xmm2, %xmm0",
        set_sd(0, -1.0),
        set_sd(1, 0.1),
        set_sd(2, 10.0)
    ));
    assert_eq!(f64::from_bits(sd(&m, 0)), 0.1f64.mul_add(10.0, -1.0));
    assert_ne!(f64::from_bits(sd(&m, 0)), 0.0);
    let m = ok(&format!(
        "{}{}{}vfmsub132ss %xmm1, %xmm2, %xmm0\nvfnmadd213sd %xmm1, %xmm1, %xmm3",
        set_ss(0, 3.0),
        set_ss(1, 0.5),
        set_ss(2, 0.25)
    ));
    assert_eq!(f32::from_bits(xmm(&m, 0)[0]), 3.0f32.mul_add(0.5, -0.25));
}

#[test]
fn fma_nan_priority_follows_the_formula() {
    let nan = |k: u64| f64::from_bits(0x7ff8_0000_0000_0000 | k);
    let cases = [
        ("vfmadd132sd", [nan(1), nan(2), nan(3)], 1),
        ("vfmadd213sd", [nan(1), nan(2), nan(3)], 2),
        ("vfmadd231sd", [nan(1), nan(2), nan(3)], 2),
        ("vfmadd231sd", [nan(1), 1.0, nan(3)], 3),
        ("vfmadd132sd", [1.0, nan(2), nan(3)], 3),
        ("vfnmsub231sd", [1.0, nan(2), 1.0], 2),
    ];
    for (op, [a, b, c], want) in cases {
        let m = ok(&format!(
            "{}{}{}{op} %xmm2, %xmm1, %xmm0",
            set_sd(0, a),
            set_sd(1, b),
            set_sd(2, c)
        ));
        assert_eq!(sd(&m, 0), 0x7ff8_0000_0000_0000 | want, "{op}");
    }
}

#[test]
fn fma_packed_and_directed() {
    let m = run(".data\n.p2align 5\nx: .quad 0x3ff0000000000000, 0x4000000000000000, 0x4008000000000000, 0x4010000000000000\n.text\nmain:\n\
        vmovupd x(%rip), %ymm0\nvmovupd x(%rip), %ymm1\nvmovupd x(%rip), %ymm2\n\
        vfmaddsub231pd %ymm1, %ymm2, %ymm0\nret")
    .unwrap();
    let y = ymm(&m, 0);
    let d: Vec<f64> = (0..4)
        .map(|i| f64::from_bits(y[2 * i] as u64 | (y[2 * i + 1] as u64) << 32))
        .collect();
    assert_eq!(d, [0.0, 6.0, 6.0, 20.0]);
    let tiny = 2f64.powi(-60);
    let m = with_mxcsr(
        2,
        &format!(
            "{}{}{}vfmadd231sd %xmm1, %xmm2, %xmm0\n",
            set_sd(0, tiny),
            set_sd(1, 1.0),
            set_sd(2, 1.0)
        ),
    );
    assert_eq!(sd(&m, 0), 1f64.to_bits() + 1);
}

#[test]
fn fma_of_subnormals_rounds_up_to_the_smallest() {
    let tiny = f64::from_bits(1);
    let m = with_mxcsr(
        2,
        &format!(
            "{}{}{}vfmadd231sd %xmm1, %xmm2, %xmm0\n",
            set_sd(0, 0.0),
            set_sd(1, tiny),
            set_sd(2, tiny)
        ),
    );
    assert_eq!(sd(&m, 0), 1);
}

#[test]
fn rcp_and_rsqrt_match_the_cpu() {
    let data = ".data\n.p2align 5\nv: .long 0x40400000, 0xBDCCCCCD, 1, 0x7F800000\n\
        .long 0x7F800001, 0x7E967699, 0x40800000, 0xBF800000\nup: .long 0x5F80\n.text\n";
    let rcp = [
        0x3EAAA000, 0xC1200000, 0x7F800000, 0, 0x7FC00001, 0, 0x3E7FF000, 0xBF7FF000,
    ];
    let rsqrt = [
        0x3F13C800, 0xFFC00000, 0x7F800000, 0, 0x7FC00001, 0x1FEC2000, 0x3EFFF000, 0xFFC00000,
    ];
    let m = ok_with(
        data,
        "ldmxcsr up(%rip)\nvmovdqa v(%rip), %ymm1\nrcpps %xmm1, %xmm0\nvrcpps %ymm1, %ymm2\n\
         rsqrtps v(%rip), %xmm3\nvrsqrtps v(%rip), %ymm4\n",
    );
    assert_eq!(xmm(&m, 0), rcp[..4]);
    assert_eq!(ymm(&m, 2), rcp);
    assert_eq!(xmm(&m, 3), rsqrt[..4]);
    assert_eq!(ymm(&m, 4), rsqrt);
    let m = ok_with(
        data,
        "movdqa v(%rip), %xmm0\nmovdqa %xmm0, %xmm1\nrcpss %xmm0, %xmm0\nvrsqrtss %xmm1, %xmm1, %xmm2\n",
    );
    assert_eq!(xmm(&m, 0), [0x3EAAA000, 0xBDCCCCCD, 1, 0x7F800000]);
    assert_eq!(xmm(&m, 2), [0x3F13C800, 0xBDCCCCCD, 1, 0x7F800000]);
}

#[test]
fn vmovddup_reads_8_bytes_for_an_xmm_register() {
    let m = ok(
        ".intel_syntax noprefix\nsub rsp, 32\nmov qword ptr [rsp], 5\nmov qword ptr [rsp + 16], 7\nvmovddup xmm0, qword ptr [rsp]\nvmovddup ymm1, ymmword ptr [rsp]\nadd rsp, 32",
    );
    assert_eq!(xmm(&m, 0), [5, 0, 5, 0]);
    assert_eq!(ymm(&m, 1), [5, 0, 5, 0, 7, 0, 7, 0]);
    let wrong = "main:\n.intel_syntax noprefix\nvmovddup xmm0, xmmword ptr [rsp]\nret";
    assert!(error(wrong).contains("must be 8 bytes"));
}

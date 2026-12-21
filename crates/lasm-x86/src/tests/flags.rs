use super::*;

const CONDS: [&str; 16] = [
    "o", "no", "b", "ae", "e", "ne", "be", "a", "s", "ns", "l", "ge", "le", "g", "p", "np",
];

fn parity(r: u64) -> bool {
    (r & 0xFF).count_ones().is_multiple_of(2)
}

fn reference(op: &str, a: u64, b: u64, bits: u32) -> [bool; 16] {
    let mask = if bits == 64 {
        u64::MAX
    } else {
        (1 << bits) - 1
    };
    let (a, b) = (a & mask, b & mask);
    let sign = |v: u64| (v >> (bits - 1)) & 1 == 1;
    let (r, cf, of) = match op {
        "cmp" | "sub" => {
            let r = a.wrapping_sub(b) & mask;
            (r, a < b, sign((a ^ b) & (a ^ r)))
        }
        "add" => {
            let r = a.wrapping_add(b) & mask;
            (r, r < a, sign(!(a ^ b) & (a ^ r)))
        }
        _ => (a & b, false, false),
    };
    let (zf, sf) = (r == 0, sign(r));
    [
        of,
        !of,
        cf,
        !cf,
        zf,
        !zf,
        cf || zf,
        !cf && !zf,
        sf,
        !sf,
        sf != of,
        sf == of,
        zf || sf != of,
        !zf && sf == of,
        parity(r),
        !parity(r),
    ]
}

#[test]
fn conditions_match_x86() {
    const VALUES: [u64; 13] = [
        0,
        1,
        5,
        0x7F,
        0x80,
        0xFF,
        0x8000,
        0x7FFF_FFFF,
        0x8000_0000,
        0xFFFF_FFFF,
        0x1_0000_0000,
        0x8000_0000_0000_0000,
        u64::MAX,
    ];
    let widths = [
        (1, "b", "cl", "al"),
        (2, "w", "cx", "ax"),
        (4, "l", "ecx", "eax"),
        (8, "q", "rcx", "rax"),
    ];
    for op in ["cmp", "sub", "add", "test", "and"] {
        for (bytes, suffix, src, dst) in widths {
            for fused in [true, false] {
                for a in VALUES {
                    for b in VALUES {
                        let mut src_text = format!(
                            "main:\nmovabsq ${a}, %rax\nmovabsq ${b}, %rcx\n{op}{suffix} %{src}, %{dst}\n"
                        );
                        if !fused {
                            src_text.push_str("nop\n");
                        }
                        for (i, cond) in CONDS.iter().enumerate() {
                            src_text.push_str(&format!("set{cond} -{}(%rsp)\n", i + 1));
                        }
                        src_text.push_str("ret\n");
                        let m = run(&src_text).unwrap_or_else(|e| panic!("{e}\n{src_text}"));
                        let want = reference(op, a, b, bytes * 8);
                        for (i, cond) in CONDS.iter().enumerate() {
                            let got = m.mem[MEMORY - 8 - (i + 1)];
                            assert_eq!(
                                got, want[i] as u8,
                                "{op}{suffix} a={a:#x} b={b:#x} set{cond} fused={fused}"
                            );
                        }
                    }
                }
            }
        }
    }
}

fn writes_flag_slots(src: &str) -> bool {
    compile(src)
        .unwrap()
        .blocks
        .iter()
        .flat_map(|b| &b.ops)
        .any(|op| match op {
            lasm_ir::Op::Mov { dst, .. }
            | lasm_ir::Op::Bin { dst, .. }
            | lasm_ir::Op::Set { dst, .. } => (96..104).contains(&dst.0),
            _ => false,
        })
}

#[test]
fn cmp_jcc_fuses() {
    assert!(!writes_flag_slots("main:\ncmpq %rsi, %rdi\njl x\nx: ret"));
}

#[test]
fn dead_flags_dropped() {
    assert!(!writes_flag_slots(
        "main:\naddq $1, %rax\nsubq %rcx, %rax\nret"
    ));
}

#[test]
fn cmp_read_twice() {
    let program = |rdi: i32| {
        format!(
            "main:\nmovl ${rdi}, %edi\nmovl $7, %esi\ncmpl %esi, %edi\nje a\njl b\nmovl $1, %eax\nret\n\
             a: movl $2, %eax\nret\nb: movl $3, %eax\nret"
        )
    };
    assert_eq!(run(&program(5)).unwrap().reg64(RAX), 3);
    assert_eq!(run(&program(7)).unwrap().reg64(RAX), 2);
    assert_eq!(run(&program(9)).unwrap().reg64(RAX), 1);
}

#[test]
fn loop_counts_down() {
    let m = ok("movl $10, %ecx\nxorl %eax, %eax\nagain: addq %rcx, %rax\nsubq $1, %rcx\njne again");
    assert_eq!(m.reg64(RAX), 55);
}

#[test]
fn flags_cross_a_label() {
    let src = |a: i32| {
        format!(
            "main:\nmovl ${a}, %eax\ncmpl $3, %eax\njmp 1f\n1:\njg 2f\n\
             movl $0, %eax\nret\n2:\nmovl $1, %eax\nret\n"
        )
    };
    assert_eq!(run(&src(5)).unwrap().exit, Some(1));
    assert_eq!(run(&src(-5)).unwrap().exit, Some(0));
}

#[test]
fn flags_after_mul_rotates_inc_and_dec_survive_a_label() {
    let cases = [
        ("movl $0x10000, %eax\nmovl %eax, %ecx\nmull %ecx", "c", 1),
        ("movl $0x10000, %eax\nmovl %eax, %ecx\nmull %ecx", "o", 1),
        ("movl $3, %eax\nmovl $5, %ecx\nmull %ecx", "c", 0),
        ("movb $16, %al\nmovb $16, %cl\nmulb %cl", "c", 1),
        ("movq $-3, %rax\nmovq $5, %rcx\nimulq %rcx", "o", 0),
        ("movq $-1, %rax\nmovq $-1, %rcx\nmulq %rcx", "o", 1),
        ("movq $0x100000000, %rax\nimulq %rax, %rax", "o", 1),
        ("movl $-3, %eax\nimull $5, %eax, %ecx", "c", 0),
        ("movl $0x40000000, %eax\nimull $2, %eax", "o", 1),
        ("movw $300, %ax\nimulw $300, %ax", "o", 1),
        ("movl $0x80000000, %eax\nroll $1, %eax", "c", 1),
        ("movl $0x80000000, %eax\nroll $1, %eax", "o", 1),
        ("movl $1, %eax\nrorl $1, %eax", "c", 1),
        ("movq $1, %rax\nrorq $1, %rax", "c", 1),
        ("movb $0x81, %al\nrolb $4, %al", "c", 0),
        ("xorl %eax, %eax\nmovl $1, %ecx\nroll $1, %ecx", "e", 1),
        ("xorl %eax, %eax\nmovl $1, %ecx\nroll $1, %ecx", "c", 0),
        (
            "movl $5, %eax\ncmpl $9, %eax\nmovb $0, %cl\nroll %cl, %eax",
            "b",
            1,
        ),
        (
            "movl $5, %eax\ncmpl $9, %eax\nmovb $1, %cl\nroll %cl, %eax",
            "b",
            0,
        ),
        ("movl $1, %eax\ncmpl $2, %eax\nincl %eax", "b", 1),
        ("movl $1, %eax\ncmpl $2, %eax\nincl %eax", "e", 0),
        ("movl $-1, %eax\naddl $1, %eax\ndecl %eax", "c", 1),
        ("movl $-1, %eax\naddl $1, %eax\ndecl %eax", "s", 1),
        (
            "movl $1, %eax\ncmpl $2, %eax\njmp 3f\n3:\nincl %eax",
            "b",
            1,
        ),
        (
            "movl $3, %eax\ncmpl $2, %eax\njmp 3f\n3:\nincl %eax\ndecl %eax",
            "b",
            0,
        ),
    ];
    for (body, cond, expected) in cases {
        let src = format!(
            "main:\n{body}\njmp 1f\n1:\nj{cond} 2f\nmovl $0, %eax\nret\n2:\nmovl $1, %eax\nret\n"
        );
        let exit = run(&src)
            .unwrap_or_else(|e| panic!("{body} j{cond}: {e}"))
            .exit;
        assert_eq!(exit, Some(expected), "{body} j{cond}");
    }
}

#[test]
fn only_flags_a_later_read_can_see_are_saved() {
    let src = "main:\nmovl $5, %edi\ncmpl $1, %edi\njmp 1f\n1:\njne 2f\nnop\n2:\n\
               cmpl $100, %edi\njne 3f\norl $16, %ebx\n3:\nmovl %ebx, %eax\nret\n";
    let program = crate::compile(src).unwrap();
    let saves = program
        .blocks
        .iter()
        .flat_map(|b| &b.ops)
        .filter(|op| matches!(op, Op::Mov { dst, .. } if dst.0 == crate::lower::SAVED_FLAGS))
        .count();
    assert_eq!(saves, 1);
    assert_eq!(run(src).unwrap().exit, Some(0));
}

#[test]
fn flags_cross_a_call_and_return() {
    let src = |a: i32| {
        format!(
            "main:\nmovl ${a}, %edi\ncall f\njb 1f\nmovl $7, %eax\nret\n1:\nmovl $9, %eax\nret\n\
             f:\ncmpl $3, %edi\nret\n"
        )
    };
    assert_eq!(run(&src(2)).unwrap().exit, Some(9));
    assert_eq!(run(&src(4)).unwrap().exit, Some(7));
}

#[test]
fn every_flag_survives_a_label_from_each_kind_of_producer() {
    let producers = [
        "movl $5, %eax\ncmpl $9, %eax",
        "movl $-1, %eax\naddl $1, %eax",
        "movl $0x7f, %eax\naddb $1, %al",
        "movq $-2, %rax\nsubq $3, %rax",
        "movl $6, %eax\ntestl $3, %eax",
        "movl $3, %eax\nincl %eax",
        "movl $0, %eax\ndecl %eax",
        "movl $1, %eax\nnegl %eax",
        "movl $-1, %eax\naddl $1, %eax\nadcl $-1, %eax",
        "movl $1, %eax\nsubl $2, %eax\nsbbl $2, %eax",
        "movl $0x80000000, %eax\nshll $1, %eax",
    ];
    let conditions = [
        "e", "ne", "b", "ae", "be", "a", "s", "ns", "l", "ge", "le", "g", "o", "no", "p", "np",
    ];
    for producer in producers {
        for cond in conditions {
            let direct = format!("main:\n{producer}\nset{cond} %dl\nmovzbl %dl, %eax\nret\n");
            let crossed =
                format!("main:\n{producer}\njmp 1f\n1:\nset{cond} %dl\nmovzbl %dl, %eax\nret\n");
            let Ok(want) = run(&direct).map(|m| m.exit) else {
                continue;
            };
            assert_eq!(
                run(&crossed).unwrap().exit,
                want,
                "{producer} then set{cond}"
            );
        }
    }
}

#[test]
fn a_loop_head_reads_flags_from_either_way_in() {
    let src = "main:\nxorl %ecx, %ecx\nxorl %eax, %eax\ntestl %ecx, %ecx\n\
               again:\njne done\naddl $1, %eax\naddl $1, %ecx\ncmpl $4, %ecx\njmp again\n\
               done:\nret\n";
    assert_eq!(run(src).unwrap().exit, Some(1));
}

#[test]
fn every_flag_reads_in_line_after_mul_shifts_rotates_bit_ops_inc_and_dec() {
    let cases = [
        ("movl $0x10000, %eax\nmovl %eax, %ecx\nmull %ecx", "c", 1),
        ("movl $0x10000, %eax\nmovl %eax, %ecx\nmull %ecx", "o", 1),
        ("movl $3, %eax\nmovl $5, %ecx\nmull %ecx", "c", 0),
        ("movq $0x100000000, %rax\nimulq %rax, %rax", "o", 1),
        ("movl $0x80000000, %eax\nroll $1, %eax", "c", 1),
        ("xorl %eax, %eax\nmovl $1, %ecx\nroll $1, %ecx", "e", 1),
        ("movl $1, %eax\ncmpl $2, %eax\nincl %eax", "b", 1),
        ("movl $1, %eax\ncmpl $2, %eax\nincl %eax", "a", 0),
        ("movl $4, %eax\nbtsl $2, %eax", "c", 1),
        ("movl $0, %eax\nbtrl $2, %eax", "c", 0),
        ("movq $0, %rax\nbtcq $40, %rax\nbtcq $40, %rax", "c", 1),
        ("xorl %ecx, %ecx\nmovl $0, %eax\nbtsl $3, %eax", "e", 1),
        ("movl $0x80000001, %eax\nshll $1, %eax", "c", 1),
        ("movl $0x80000001, %eax\nshll $1, %eax", "o", 1),
        ("movl $0x40000000, %eax\nshll $1, %eax", "o", 1),
        ("movl $0x40000000, %eax\nshll $1, %eax", "c", 0),
        ("movl $3, %eax\nshrl $1, %eax", "c", 1),
        ("movl $0x80000000, %eax\nshrl $1, %eax", "o", 1),
        ("movl $6, %eax\nshrl $2, %eax", "c", 1),
        ("movl $-1, %eax\nsarl $1, %eax", "c", 1),
        ("movl $-1, %eax\nsarl $1, %eax", "o", 0),
        ("movl $-4, %eax\nsarl $1, %eax", "l", 1),
        ("movq $1, %rax\nshlq $63, %rax\nshlq $1, %rax", "c", 1),
        ("movq $0x100000000, %rax\nshrq $33, %rax", "c", 1),
        ("movb $0x81, %al\nshlb $1, %al", "c", 1),
        ("movw $0x8000, %ax\nsarw $15, %ax", "c", 0),
        ("movl $5, %eax\nmovb $1, %cl\nshrl %cl, %eax", "c", 1),
        (
            "movl $5, %eax\ncmpl $9, %eax\nmovb $0, %cl\nshrl %cl, %eax",
            "b",
            1,
        ),
        (
            "movq $0x100000000, %rax\nmovb $33, %cl\nshrq %cl, %rax",
            "c",
            1,
        ),
        (
            "movl $5, %eax\ncmpl $9, %eax\njmp 3f\n3:\nmovb $0, %cl\nshll %cl, %eax",
            "b",
            1,
        ),
        (
            "movl $5, %eax\ncmpl $9, %eax\njmp 3f\n3:\nmovb $0, %cl\nshll %cl, %eax",
            "e",
            0,
        ),
        (
            "movl $5, %eax\nmull %eax\nmovb $1, %cl\nshll %cl, %eax",
            "e",
            0,
        ),
    ];
    for (body, cond, expected) in cases {
        let src =
            format!("main:\n{body}\nj{cond} 2f\nmovl $0, %eax\nret\n2:\nmovl $1, %eax\nret\n");
        let exit = run(&src)
            .unwrap_or_else(|e| panic!("{body} j{cond}: {e}"))
            .exit;
        assert_eq!(exit, Some(expected), "{body} j{cond}");
    }
}

#[test]
fn cmov_and_setcc() {
    let m = ok(
        "movq $-1, %rax\nmovl $5, %ecx\nmovl $9, %edx\ncmpl %edx, %ecx\n\
         cmovll %edx, %eax\nsetg %bl\nmovq $-1, %rsi\ncmovgq %rcx, %rsi\ncmovgel %ecx, %edi",
    );
    assert_eq!(m.reg64(RAX), 9);
    assert_eq!(m.r[RBX] & 0xFF, 0);
    assert_eq!(m.reg64(12), u64::MAX);
    assert_eq!(m.reg64(14), 0);
}

#[test]
fn adc_uses_carry() {
    let src = "movq $5, %rdi\nmovq $3, %rsi\nmovq $10, %rdx\nmovq $1, %rcx\n\
         cmpq %rdi, %rsi\nmovq %rcx, %rax\nadcq %rdx, %rax";
    assert_eq!(ok(src).reg64(RAX), 12);
    let src =
        "movl $0xFFFFFFFF, %eax\nmovl $0, %edx\naddl $1, %eax\nadcl $0, %edx\nsbbq %rcx, %rcx";
    let m = ok(src);
    assert_eq!(m.reg64(4), 1);
    assert_eq!(m.reg64(RCX), 0);
}

#[test]
fn carried_conditions_match_x86() {
    const VALUES: [u64; 9] = [
        0,
        1,
        0x7F,
        0x80,
        0xFF,
        0x7FFF_FFFF,
        0xFFFF_FFFF,
        0x8000_0000_0000_0000,
        u64::MAX,
    ];
    let widths = [
        (1, "b", "cl", "al"),
        (2, "w", "cx", "ax"),
        (4, "l", "ecx", "eax"),
        (8, "q", "rcx", "rax"),
    ];
    for op in ["adc", "sbb"] {
        for (bytes, suffix, src, dst) in widths {
            let bits = bytes * 8;
            let mask = if bits == 64 {
                u64::MAX
            } else {
                (1 << bits) - 1
            };
            let sign = |v: u64| (v >> (bits - 1)) & 1 == 1;
            for carry in [0u64, 1] {
                for a in VALUES {
                    for b in VALUES {
                        let mut text = format!(
                            "main:\nmovabsq ${a}, %rax\nmovabsq ${b}, %rcx\nxorl %edx, %edx\n\
                             cmpl ${carry}, %edx\n{op}{suffix} %{src}, %{dst}\n"
                        );
                        for (i, cond) in CONDS.iter().enumerate() {
                            text.push_str(&format!("set{cond} -{}(%rsp)\n", i + 1));
                        }
                        text.push_str("ret\n");
                        let m = run(&text).unwrap_or_else(|e| panic!("{e}\n{text}"));
                        let (x, y) = ((a & mask) as u128, (b & mask) as u128);
                        let (r, cf, of) = if op == "adc" {
                            let full = x + y + carry as u128;
                            let r = full as u64 & mask;
                            (r, full > mask as u128, sign(!(a ^ b) & (a ^ r) & mask))
                        } else {
                            let r = (x as u64).wrapping_sub(y as u64).wrapping_sub(carry) & mask;
                            (r, x < y + carry as u128, sign((a ^ b) & (a ^ r) & mask))
                        };
                        let (zf, sf) = (r == 0, sign(r));
                        let want = [
                            of,
                            !of,
                            cf,
                            !cf,
                            zf,
                            !zf,
                            cf || zf,
                            !cf && !zf,
                            sf,
                            !sf,
                            sf != of,
                            sf == of,
                            zf || sf != of,
                            !zf && sf == of,
                            parity(r),
                            !parity(r),
                        ];
                        let result = m.reg64(RAX) & mask;
                        assert_eq!(result, r, "{op}{suffix} a={a:#x} b={b:#x} cin={carry}");
                        for (i, cond) in CONDS.iter().enumerate() {
                            assert_eq!(
                                m.mem[MEMORY - 8 - (i + 1)],
                                want[i] as u8,
                                "{op}{suffix} a={a:#x} b={b:#x} cin={carry} set{cond}"
                            );
                        }
                    }
                }
            }
        }
    }
}

#[test]
fn shift_sets_zero_flag() {
    let m = ok("movl $16, %edi\nxorl %eax, %eax\nagain: incl %eax\nshrl $1, %edi\njne again");
    assert_eq!(m.reg64(RAX), 5);
}

#[test]
fn zero_count_shift_keeps_flags() {
    let run_bl = |body: &str| ok(body).reg64(RBX) & 0xFF;
    assert_eq!(
        run_bl("movl $5, %eax\ncmpl $4, %eax\nshll $0, %eax\nsete %bl"),
        0
    );
    for (count, want) in [(0, 1), (1, 0)] {
        let src =
            format!("movl ${count}, %ecx\nmovl $5, %eax\ncmpl $5, %eax\nshll %cl, %eax\nsete %bl");
        assert_eq!(run_bl(&src), want, "{src}");
    }
    for (count, want) in [(0, 0), (1, 1)] {
        let src = format!(
            "movl ${count}, %ecx\nmovq $1, %rax\ntestq %rax, %rax\nmovl $0xC0, %eax\n\
             shlb %cl, %al\nsets %bl"
        );
        assert_eq!(run_bl(&src), want, "{src}");
    }
    for (size, reg) in [("b", "al"), ("l", "eax"), ("q", "rax")] {
        let src = format!(
            "movl $0, %ecx\nmovl $3, %eax\ncmpl $0, %eax\nmovl $1, %eax\nshl{size} %cl, %{reg}\nsetp %bl"
        );
        assert_eq!(run_bl(&src), 1, "{src}");
    }
    let m = ok("movl $0, %ecx\nmovl $2, %eax\nshll %cl, %eax\nsete %bl");
    assert_eq!(m.r[RBX] & 0xFF, 0);
}

#[test]
fn fused_reader_uses_producer_address() {
    let m = ok("movl $main, %eax\ncmpl $.-4, %eax\nsete %bl");
    assert_eq!(m.reg64(RBX) & 0xFF, 1);
}

#[test]
fn a_flag_test_belongs_to_the_instruction_right_before_it() {
    let p = compile("main:\ntestl $3, %ecx\njz 1f\ncmpl $1, %eax\nnop\njne 1f\n1:\nret").unwrap();
    let ops = &p.blocks[0].ops;
    let jz = ops.iter().position(|o| *o == Op::Source(1)).unwrap();
    let and = |o: &Op| matches!(o, Op::Bin { op: BinOp::And, .. });
    assert!(!ops[jz..].iter().any(and), "{ops:?}");
    let next = &p.blocks[1].ops;
    assert_eq!(next[0], Op::Source(2), "{next:?}");
}

#[test]
fn debug_builds_save_every_producer_but_a_zero_shift() {
    let src = "main:\nmovl $5, %edi\ncmpl $1, %edi\njmp 1f\n1:\njne 2f\nnop\n2:\n\
               cmpl $100, %edi\njne 3f\norl $16, %ebx\nshll $0, %ebx\n3:\nmovl %ebx, %eax\nret\n";
    let program = crate::compile_report(src, false, true).unwrap();
    let saves = program
        .blocks
        .iter()
        .flat_map(|b| &b.ops)
        .filter(|op| matches!(op, Op::Mov { dst, .. } if dst.0 == crate::lower::SAVED_FLAGS))
        .count();
    assert_eq!(saves, 3);
}

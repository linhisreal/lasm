use super::*;

#[test]
fn mov_32_zeroes_high() {
    let m = ok("movq $-1, %rax\nmovl $5, %eax");
    assert_eq!(m.reg64(RAX), 5);
}

#[test]
fn popcnt_counts_bits() {
    let m = ok(
        "movq $-1, %rbx\nmovq $0x8000000300000001, %rax\npopcntq %rax, %rcx\n\
                popcntl %eax, %edx\npopcntw %bx, %bx\nmovq $-1, %rsi\npopcnt %rax, %rsi",
    );
    assert_eq!(
        (m.reg64(RCX), m.reg64(4), m.reg64(RBX), m.reg64(12)),
        (4, 1, 0xFFFF_FFFF_FFFF_0010, 4)
    );
}

#[test]
fn popcnt_sets_zero_and_clears_the_rest() {
    for (value, flags) in [(0, 0b0010), (7, 0)] {
        let m = ok(&format!(
            "movl $-1, %eax\naddl $1, %eax\nmovl ${value}, %edx\npopcntl %edx, %ecx\n\
             setc %r8b\nsetz %r9b\nsets %r10b\nsetp %r11b\nmovzbl %r8b, %ebx\n\
             movzbl %r9b, %r9d\nmovzbl %r10b, %r10d\nmovzbl %r11b, %r11d\n\
             leal (%rbx,%r9,2), %ebx\nleal (%rbx,%r10,4), %ebx\nleal (%rbx,%r11,8), %ebx"
        ));
        assert_eq!(m.reg64(RBX), flags, "{value}");
    }
}

#[test]
fn bit_scans_find_the_highest_and_lowest_set_bit() {
    let m = ok(
        "movq $0x0000010000000000, %rax\nbsrq %rax, %rbx\nbsfq %rax, %rcx\n\
                movl $0x80000010, %edx\nbsrl %edx, %esi\nrep bsfl %edx, %edi\n\
                movl $0, %r8d\nmovq $-1, %r9\ntzcntl %r8d, %r9d\nmovq $1, %r10\nbsr %r10, %r10",
    );
    assert_eq!(
        (
            m.reg64(RBX),
            m.reg64(RCX),
            m.reg64(12),
            m.reg64(14),
            m.reg64(18),
            m.reg64(20)
        ),
        (40, 40, 31, 4, 32, 0)
    );
}

#[test]
fn bit_scan_of_zero_keeps_the_destination() {
    let m = ok("movq $-1, %rax\nxorl %ecx, %ecx\nbsrq %rcx, %rax\nmovq $7, %rdx\nbsfl %ecx, %edx");
    assert_eq!((m.reg64(RAX), m.reg64(RDX)), (u64::MAX, 7));
}

#[test]
fn bswap_reverses_bytes() {
    let m = ok(
        "movq $0x0102030405060708, %rax\nbswapq %rax\nmovq $-1, %rcx\nmovl $0x11223344, %ecx\nbswap %ecx",
    );
    assert_eq!(
        (m.reg64(RAX), m.reg64(RCX)),
        (0x0807060504030201, 0x44332211)
    );
}

#[test]
fn mov_8_merges() {
    let m = ok("movq $-1, %rax\nmovb $1, %al");
    assert_eq!(m.reg64(RAX), 0xFFFF_FFFF_FFFF_FF01);
}

#[test]
fn mov_16_merges() {
    let m = ok("movq $-1, %rax\nmovw $0x1234, %ax");
    assert_eq!(m.reg64(RAX), 0xFFFF_FFFF_FFFF_1234);
}

#[test]
fn mov_ah_merges() {
    let m = ok("movq $0x55, %rax\nmovb $0x12, %ah\nmovl $0, %ebx\nmovb %ah, %bl");
    assert_eq!(m.reg64(RAX), 0x1255);
    assert_eq!(m.reg64(RBX), 0x12);
}

#[test]
fn movabs_loads_64_bits() {
    let m = ok("movabsq $0x123456789abcdef0, %rax");
    assert_eq!(m.reg64(RAX), 0x1234_5678_9abc_def0);
}

#[test]
fn add_64_carries() {
    let m = ok("movl $0xFFFFFFFF, %eax\nmovl $1, %ecx\naddq %rcx, %rax");
    assert_eq!(m.reg64(RAX), 0x1_0000_0000);
}

#[test]
fn add_to_itself() {
    let m = ok("movq $0x80000000, %rax\naddq %rax, %rax");
    assert_eq!(m.reg64(RAX), 0x1_0000_0000);
}

#[test]
fn sub_64_borrows() {
    let m = ok("xorl %eax, %eax\nsubq $1, %rax");
    assert_eq!(m.reg64(RAX), u64::MAX);
}

#[test]
fn neg_not_and_logic() {
    let m =
        ok("movq $5, %rax\nnegq %rax\nmovq $0xF0, %rcx\nnotb %cl\norq $3, %rbx\nxorq %rbx, %rbx");
    assert_eq!(m.reg64(RAX), (-5i64) as u64);
    assert_eq!(m.reg64(RCX), 0x0F);
    assert_eq!(m.reg64(RBX), 0);
}

#[test]
fn inc_dec_32_wraps() {
    let m = ok("movl $0xFFFFFFFF, %eax\nincl %eax\nmovq $0, %rcx\ndecq %rcx");
    assert_eq!(m.reg64(RAX), 0);
    assert_eq!(m.reg64(RCX), u64::MAX);
}

#[test]
fn push_pop_roundtrip() {
    let m = ok("movq $-2, %rax\npushq %rax\npushq $7\npopq %rcx\npopq %rbx");
    assert_eq!(m.reg64(RBX), (-2i64) as u64);
    assert_eq!(m.reg64(RCX), 7);
    assert_eq!(m.reg64(RSP), MEMORY as u64);
}

#[test]
fn call_pushes_return_address() {
    let m = run("main:\ncall f\nret\nf:\nmovq (%rsp), %rax\nret\n").unwrap();
    assert_eq!(m.reg64(RAX), 0x8000_0005);
}

#[test]
fn lea_is_64_bit_math() {
    let m = ok("movq $-1, %rcx\nleaq -1(%rcx), %rax\nmovl $3, %ebx\nleaq 8(%rbx,%rbx,4), %rcx");
    assert_eq!(m.reg64(RAX), (-2i64) as u64);
    assert_eq!(m.reg64(RCX), 23);
}

#[test]
fn memory_roundtrip_and_rip() {
    let m = ok(".data\nx: .quad 0x1122334455667788\ny: .zero 8\n.text\n\
         movq x(%rip), %rax\nleaq y(%rip), %rbx\nmovq %rax, (%rbx)\nmovl 4(%rbx), %ecx");
    assert_eq!(m.reg64(RAX), 0x1122_3344_5566_7788);
    assert_eq!(m.reg64(RCX), 0x1122_3344);
}

#[test]
fn xchg_and_leave() {
    let m = ok(
        "pushq %rbp\nmovq %rsp, %rbp\nsubq $32, %rsp\nmovq $1, %rax\nmovq $2, %rcx\n\
         xchgq %rax, %rcx\nleave",
    );
    assert_eq!((m.reg64(RAX), m.reg64(RCX)), (2, 1));
    assert_eq!(m.reg64(RSP), MEMORY as u64);
}

#[test]
fn indirect_call_and_jump() {
    let m = run("main:\nleaq f(%rip), %rcx\ncall *%rcx\njmp *table(%rip)\n\
         f: movq $9, %rax\nret\nend: ret\n.data\ntable: .quad end\n")
    .unwrap();
    assert_eq!(m.reg64(RAX), 9);
}

#[test]
fn syscall_writes() {
    let m = run(
        ".data\nmsg: .ascii \"hi\\n\"\n.text\n_start:\nmovl $1, %eax\nmovl $1, %edi\n\
         leaq msg(%rip), %rsi\nmovl $3, %edx\nsyscall\nmovl $60, %eax\nmovl $4, %edi\nsyscall\n",
    )
    .unwrap();
    assert_eq!(m.out, b"hi\n");
    assert_eq!(m.exit, Some(4));
}

#[test]
fn movzx_and_movsx() {
    let m = ok(
        ".data\nb: .byte 0xF0\n.text\nmovzbl b(%rip), %eax\nmovsbq b(%rip), %rcx\n\
         movl $-1, %ebx\nmovslq %ebx, %rbx",
    );
    assert_eq!(m.reg64(RAX), 0xF0);
    assert_eq!(m.reg64(RCX), (-16i64) as u64);
    assert_eq!(m.reg64(RBX), u64::MAX);
}

#[test]
fn ambiguous_size_errors() {
    assert!(error("main: mov $1, (%rax)").contains("operand size is ambiguous"));
    let intel = error(".intel_syntax noprefix\nmain: mov [rax], 1");
    assert!(intel.contains("PTR"), "{intel}");
}

#[test]
fn unknown_register_errors() {
    assert!(error("main: movq %rxx, %rax").contains("unknown register `%rxx`"));
}

#[test]
fn undefined_symbol_errors() {
    assert!(error("main: call ptrace").contains("undefined symbol `ptrace`"));
}

#[test]
fn ud2_traps() {
    assert!(
        run("main: ud2\nret")
            .unwrap_err()
            .contains("illegal instruction")
    );
}

fn wide_ops(src: &str) -> Vec<Op> {
    compile(src)
        .unwrap()
        .blocks
        .into_iter()
        .flat_map(|b| b.ops)
        .filter(|op| matches!(op, Op::Wide { .. }))
        .collect()
}

#[test]
fn idiv_64_uses_wide() {
    let ops = wide_ops("main:\ncqto\nidivq %rcx\nret");
    assert_eq!(ops.len(), 1);
    let Op::Wide { op, args, .. } = &ops[0] else {
        unreachable!()
    };
    assert_eq!(*op, lasm_ir::WideOp::DivS);
    assert_eq!(args.len(), 7);
}

#[test]
fn widening_multiply_runs_inline() {
    for op in ["mull %ecx", "imull %ecx", "mulq %rcx", "imulq %rcx"] {
        assert!(wide_ops(&format!("main:\n{op}\nret")).is_empty(), "{op}");
    }
}

#[test]
fn shl_by_cl_uses_wide() {
    assert_eq!(wide_ops("main:\nshlq %cl, %rax\nret").len(), 1);
    assert!(wide_ops("main:\nshlq $3, %rax\nret").is_empty());
}

const SAMPLES: [u64; 10] = [
    0,
    1,
    7,
    0x80,
    0xFFFF,
    0x8000_0000,
    0xFFFF_FFFF,
    0x1234_5678_9ABC_DEF0,
    0x8000_0000_0000_0000,
    u64::MAX,
];

const WIDTHS: [(u32, &str, &str); 4] = [
    (8, "b", "al"),
    (16, "w", "ax"),
    (32, "l", "eax"),
    (64, "q", "rax"),
];

fn width_mask(bits: u32) -> u64 {
    if bits == 64 {
        u64::MAX
    } else {
        (1 << bits) - 1
    }
}

fn shift_reference(op: &str, value: u64, count: u32, bits: u32) -> u64 {
    let mask = width_mask(bits);
    let v = value & mask;
    let n = count & if bits == 64 { 63 } else { 31 };
    let signed = ((v << (64 - bits)) as i64) >> (64 - bits);
    let out = match op {
        "shl" => v.checked_shl(n).unwrap_or(0),
        "shr" => v.checked_shr(n).unwrap_or(0),
        "sar" => signed.checked_shr(n).unwrap_or(signed >> 63) as u64,
        "rol" | "ror" => {
            let n = n % bits;
            let n = if op == "ror" && n != 0 { bits - n } else { n };
            if n == 0 {
                v
            } else {
                (v << n) | (v >> (bits - n))
            }
        }
        _ => unreachable!(),
    };
    out & mask
}

#[test]
fn shifts_match_x86() {
    for op in ["shl", "shr", "sar", "rol", "ror"] {
        for (bits, suffix, reg) in WIDTHS {
            for value in SAMPLES {
                for count in [0u32, 1, 4, 7, 8, 15, 16, 31, 32, 33, 63, 64] {
                    let keep = value.rotate_left(17);
                    for by_cl in [false, true] {
                        let amount = if by_cl {
                            "%cl, ".to_string()
                        } else {
                            format!("${count}, ")
                        };
                        let src = format!(
                            "main:\nmovabsq ${keep}, %rax\nmovabsq ${value}, %rdx\nmov{suffix} %{}, %{reg}\n\
                             movl ${count}, %ecx\n{op}{suffix} {amount}%{reg}\nret\n",
                            match bits {
                                8 => "dl",
                                16 => "dx",
                                32 => "edx",
                                _ => "rdx",
                            }
                        );
                        let m = run(&src).unwrap_or_else(|e| panic!("{e}\n{src}"));
                        let base = if bits == 32 {
                            0
                        } else {
                            keep & !width_mask(bits)
                        };
                        let want = base | shift_reference(op, value, count, bits);
                        assert_eq!(
                            m.reg64(RAX),
                            want,
                            "{op}{suffix} {value:#x} by {count} cl={by_cl}"
                        );
                    }
                }
            }
        }
    }
}

#[test]
fn shift_by_one_without_count() {
    assert_eq!(ok("movl $6, %eax\nsarl %eax").reg64(RAX), 3);
}

#[test]
fn multiply_matches_x86() {
    for (bits, suffix, _) in WIDTHS {
        for a in SAMPLES {
            for b in SAMPLES {
                let mask = width_mask(bits);
                let (am, bm) = (a & mask, b & mask);
                let sx = |v: u64| (((v << (64 - bits)) as i64) >> (64 - bits)) as i128;
                let src = format!(
                    "main:\nmovabsq ${a}, %rax\nmovabsq ${b}, %rcx\nmovabsq ${a}, %rdi\nmovabsq ${b}, %rsi\n\
                     mul{suffix} {}\nmovq %rax, %r8\nmovq %rdx, %r9\nmovq %rdi, %rax\nmovabsq ${a}, %rdx\n\
                     imul{suffix} {}\n{}\nret\n",
                    reg_name("rcx", bits),
                    reg_name("rsi", bits),
                    if bits == 8 {
                        "nop".to_string()
                    } else {
                        format!(
                            "imul{suffix} {}, {}",
                            reg_name("rsi", bits),
                            reg_name("rdi", bits)
                        )
                    },
                );
                let m = run(&src).unwrap_or_else(|e| panic!("{e}\n{src}"));
                let unsigned = am as u128 * bm as u128;
                let signed = (sx(am) * sx(bm)) as u128;
                let (lo_u, hi_u, lo_s, hi_s) = match bits {
                    8 => {
                        let ax = |p: u128, base: u64| (base & !0xFFFF) | (p as u64 & 0xFFFF);
                        (ax(unsigned, a), None, ax(signed, a), None)
                    }
                    _ => {
                        let lo = |p: u128, base: u64| {
                            if bits == 32 {
                                p as u64 & mask
                            } else {
                                (base & !mask) | (p as u64 & mask)
                            }
                        };
                        let hi = |p: u128, base: u64| {
                            let h = (p >> bits) as u64 & mask;
                            if bits == 32 { h } else { (base & !mask) | h }
                        };
                        (
                            lo(unsigned, a),
                            Some(hi(unsigned, 0)),
                            lo(signed, a),
                            Some(hi(signed, a)),
                        )
                    }
                };
                let ctx = format!("{bits} {a:#x}*{b:#x}");
                assert_eq!(m.reg64(16), lo_u, "mul low {ctx}");
                if let Some(h) = hi_u {
                    assert_eq!(m.reg64(18), h, "mul high {ctx}");
                }
                assert_eq!(m.reg64(RAX), lo_s, "imul low {ctx}");
                if let Some(h) = hi_s {
                    assert_eq!(m.reg64(RDX), h, "imul high {ctx}");
                    let two = (sx(am).wrapping_mul(sx(bm))) as u64 & mask;
                    let want = if bits == 32 { two } else { (a & !mask) | two };
                    assert_eq!(m.reg64(14), want, "imul two-operand {ctx}");
                }
            }
        }
    }
}

fn reg_name(reg64: &str, bits: u32) -> String {
    let n = ["rax", "rcx", "rdx", "rbx", "rsp", "rbp", "rsi", "rdi"]
        .iter()
        .position(|r| *r == reg64)
        .unwrap();
    let names: [&[&str]; 4] = [
        &["al", "cl", "dl", "bl", "spl", "bpl", "sil", "dil"],
        &["ax", "cx", "dx", "bx", "sp", "bp", "si", "di"],
        &["eax", "ecx", "edx", "ebx", "esp", "ebp", "esi", "edi"],
        &["rax", "rcx", "rdx", "rbx", "rsp", "rbp", "rsi", "rdi"],
    ];
    format!("%{}", names[bits.trailing_zeros() as usize - 3][n])
}

#[test]
fn divide_matches_x86() {
    let values: [i64; 9] = [0, 1, -1, 7, -7, 100, i32::MIN as i64, i64::MAX, i64::MIN];
    let divisors: [i64; 6] = [1, -1, 2, -3, 1000, i64::MIN];
    for (bits, suffix, _) in WIDTHS {
        let mask = width_mask(bits);
        let sx = |v: u64| ((v << (64 - bits)) as i64) >> (64 - bits);
        for &n in &values {
            for &d in &divisors {
                let (nm, dm) = (n as u64 & mask, d as u64 & mask);
                if dm == 0 {
                    continue;
                }
                let (setup, signed_setup) = match bits {
                    8 => ("movzbl %al, %eax", "movsbw %al, %ax"),
                    16 => ("xorl %edx, %edx", "cwtd"),
                    32 => ("xorl %edx, %edx", "cltd"),
                    _ => ("xorl %edx, %edx", "cqto"),
                };
                let divisor = reg_name("rcx", bits);
                let src = format!(
                    "main:\nmovabsq ${n}, %rax\nmovabsq ${d}, %rcx\n{setup}\ndiv{suffix} {divisor}\n\
                     movq %rax, %r8\nmovq %rdx, %r9\nmovabsq ${n}, %rax\n{signed_setup}\n\
                     idiv{suffix} {divisor}\nret\n"
                );
                let result = run(&src);
                let ctx = format!("{bits} {n}/{d}");
                let (sn, sd) = (sx(nm), sx(dm));
                let signed_fits = sn.checked_div(sd).is_some_and(|q| q == sx(q as u64 & mask));
                let m = match result {
                    Err(e) => {
                        assert!(!signed_fits, "{ctx}: {e}");
                        assert!(e.contains("divide error"), "{ctx}: {e}");
                        continue;
                    }
                    Ok(m) => m,
                };
                assert!(signed_fits, "{ctx} should trap");
                let (uq, ur) = (nm / dm, nm % dm);
                let (sq, sr) = ((sn / sd) as u64 & mask, (sn % sd) as u64 & mask);
                if bits == 8 {
                    assert_eq!(m.reg64(16) & 0xFFFF, uq | ur << 8, "div {ctx}");
                    assert_eq!(m.reg64(RAX) & 0xFFFF, sq | sr << 8, "idiv {ctx}");
                } else {
                    assert_eq!(m.reg64(16) & mask, uq, "div q {ctx}");
                    assert_eq!(m.reg64(18) & mask, ur, "div r {ctx}");
                    assert_eq!(m.reg64(RAX) & mask, sq, "idiv q {ctx}");
                    assert_eq!(m.reg64(RDX) & mask, sr, "idiv r {ctx}");
                }
            }
        }
    }
}

#[test]
fn quotient_overflow_traps() {
    let err =
        run("main:\nmovl $0, %eax\nmovl $1, %edx\nmovl $1, %ecx\ndivl %ecx\nret").unwrap_err();
    assert_eq!(
        err,
        "lasm: divide error: 0x100000000 / 0x1, unsigned 32-bit quotient"
    );
    let err =
        run("main:\nxorl %edx, %edx\nmovq $5, %rax\nxorl %ecx, %ecx\ndivq %rcx\nret").unwrap_err();
    assert_eq!(
        err,
        "lasm: divide error: 0x5 / 0x0, unsigned 64-bit quotient"
    );
}

#[test]
fn sign_extensions() {
    let m = ok(
        "movl $0x80, %eax\ncbtw\nmovq %rax, %rbx\nmovl $0x8000, %eax\ncwtl\nmovq %rax, %rcx\n\
         movl $0x80000000, %eax\ncltq\nmovq %rax, %rsi\ncqto",
    );
    assert_eq!(m.reg64(RBX), 0xFF80);
    assert_eq!(m.reg64(RCX), 0xFFFF_8000);
    assert_eq!(m.reg64(12), 0xFFFF_FFFF_8000_0000);
    assert_eq!(m.reg64(RDX), u64::MAX);
}

#[test]
fn bit_complement_set_and_reset() {
    let m = ok("movq $5, %rax\nbtcq $63, %rax\nbtsl $4, %ebx\nmovq $-1, %rcx\nbtrq $33, %rcx");
    assert_eq!(m.reg64(RAX), 0x8000_0000_0000_0005);
    assert_eq!(m.reg64(RBX), 0x10);
    assert_eq!(m.reg64(RCX), !(1u64 << 33));
    let m =
        run(".data\nx: .quad 0\n.text\nmain:\nbtsq $40, x(%rip)\nmovq x(%rip), %rax\nret").unwrap();
    assert_eq!(m.reg64(RAX), 1 << 40);
    assert!(
        error(".data\nx: .quad 0\n.text\nmain:\nbtcq %rcx, x(%rip)\nret").contains("immediate")
    );
}

#[test]
fn compare_exchange_keeps_what_it_leaves_alone() {
    let m = ok(
        "movq $-1, %rax\nmovq $-1, %rbx\nmovl $7, %edx\ncmpxchgl %edx, %ebx\nsete %cl\n\
         movq $-1, %rsi\nmovq $5, %rdi\ncmpxchgq %rdx, %rdi",
    );
    assert_eq!((m.reg64(RBX), m.reg64(RCX) & 1), (7, 1));
    assert_eq!((m.reg64(RAX), m.reg64(14)), (5, 5));
    let m = ok("movl $1, %eax\nmovabsq $0x700000002, %rbx\ncmpxchgl %edx, %ebx");
    assert_eq!((m.reg64(RAX), m.reg64(RBX)), (2, 0x7_0000_0002));
}

#[test]
fn carry_instructions_change_only_cf() {
    let m = ok(
        "xorl %eax, %eax\nstc\nsetz %bl\nadcl $0, %eax\ncmpl $1, %eax\ncmc\n\
         sete %cl\nadcl $0, %eax\nstc\nclc\nadcl $0, %eax",
    );
    assert_eq!(
        (m.reg64(RAX), m.reg64(RBX) & 1, m.reg64(RCX) & 1),
        (2, 1, 1)
    );
}

#[test]
fn enter_takes_its_operands_in_one_order() {
    for src in ["enter $16, $1", ".intel_syntax noprefix\nenter 16, 1"] {
        let m = ok(&format!("movq %rsp, %rcx\n{src}\n"));
        // 32 bytes, less the 8 the closing `ret` pops.
        assert_eq!(m.reg64(RCX) - m.reg64(8), 24, "{src}");
    }
}

#[test]
fn machine_instruction_errors() {
    for (src, needle) in [
        ("int $3", "only `int 0x80`"),
        ("cmpxchg16b %rax", "only with memory"),
        ("prefetcht0 %rax", "needs a memory operand"),
        ("rclq %rax, %rbx", "must be an immediate or `%cl`"),
        ("loop *%rax", "needs a label"),
        ("mfence %rax", "expected 0 operands"),
        ("movlps %xmm0, %xmm1", "needs a memory operand"),
    ] {
        let problems =
            crate::compile_report(&format!("main:\n {src}\n ret\n"), false, false).unwrap_err();
        assert!(
            problems[0].message.contains(needle),
            "{src}: {}",
            problems[0].message
        );
    }
}

#[test]
fn ud1_and_ud0_trap() {
    for src in [
        "ud1l 2(%eax), %eax",
        "ud1 %ecx, %eax",
        "ud2b (%rax), %rcx",
        "ud0l (%rax), %ecx",
        ".intel_syntax noprefix\nud1 eax, dword ptr [eax + 2]",
    ] {
        let failed = run(&format!("main: {src}\nret")).unwrap_err();
        assert!(failed.contains("illegal instruction `ud"), "{failed}");
    }
}

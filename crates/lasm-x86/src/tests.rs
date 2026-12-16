use crate::compile;
use crate::interp::{MEMORY, Machine, run};
use lasm_ir::{BinOp, Op, Reg, SlotKind};

const RAX: usize = 0;
const RCX: usize = 2;
const RBX: usize = 6;
const RSP: usize = 8;

fn ok(src: &str) -> Machine {
    run(&format!("main:\n{src}\nret\n")).unwrap_or_else(|e| panic!("{e}\n{src}"))
}

fn error(src: &str) -> String {
    compile(src).unwrap_err().to_string()
}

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
    assert_eq!(m.reg64(RAX), 0x8000_0004);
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
fn float_data_directives() {
    let m = ok(
        ".data\nx: .double 1.5, -2\ny: .float 2.5e-1\nz: .single -1E3\n.text\n\
         movq x(%rip), %rax\nmovq x+8(%rip), %rcx\nmovl y(%rip), %edx\nmovl z(%rip), %ebx",
    );
    assert_eq!(m.reg64(RAX), 1.5f64.to_bits());
    assert_eq!(m.reg64(RCX), (-2.0f64).to_bits());
    assert_eq!(m.reg64(RDX), u64::from(0.25f32.to_bits()));
    assert_eq!(m.reg64(RBX), u64::from((-1000.0f32).to_bits()));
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
    assert!(error("main: call printf").contains("undefined symbol `printf`"));
}

#[test]
fn ud2_traps() {
    assert!(
        run("main: ud2\nret")
            .unwrap_err()
            .contains("illegal instruction")
    );
}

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
fn intel_outer_brackets() {
    let att =
        compile("main:\ncall *8(%rbp)\njmp *table(,%rax,8)\n.data\ntable: .quad 0\n").unwrap();
    let intel = compile(
        ".intel_syntax noprefix\nmain:\ncall [QWORD PTR 8[rbp]]\n\
         notrack jmp [QWORD PTR table[0+rax*8]]\n.data\ntable: .quad 0\n",
    )
    .unwrap();
    assert_eq!(att.blocks, intel.blocks);
}

#[test]
fn fortify_checks() {
    let src = ".data\nd: .zero 8\ns: .ascii \"abcdefgh\"\n.text\nmain:\n\
        leaq d(%rip), %rdi\nleaq s(%rip), %rsi\nmovl $4, %edx\nmovl $8, %ecx\ncall __memcpy_chk\n\
        leaq d+4(%rip), %rdi\nmovl $'z', %esi\nmovl $2, %edx\nmovl $4, %ecx\ncall __memset_chk\n\
        leaq d(%rip), %rdi\nleaq 1(%rdi), %rsi\nmovl $2, %edx\nmovl $8, %ecx\ncall __memmove_chk\n\
        xorl %eax, %eax\nret\n";
    let m = run(src).unwrap();
    assert_eq!(&m.mem[0x1000..0x1008], b"bccdzz\0\0");
    let m = run(&src.replace(
        "movl $8, %ecx\ncall __memcpy_chk",
        "movl $2, %ecx\ncall __memcpy_chk",
    ))
    .unwrap();
    assert_eq!(m.out, b"buffer overflow detected\n");
    assert_eq!(m.exit, Some(134));
}

const RDX: usize = 4;

fn wide_ops(src: &str) -> Vec<lasm_ir::Op> {
    compile(src)
        .unwrap()
        .blocks
        .into_iter()
        .flat_map(|b| b.ops)
        .filter(|op| matches!(op, lasm_ir::Op::Wide { .. }))
        .collect()
}

#[test]
fn idiv_64_uses_wide() {
    let ops = wide_ops("main:\ncqto\nidivq %rcx\nret");
    assert_eq!(ops.len(), 1);
    let lasm_ir::Op::Wide { op, args, .. } = &ops[0] else {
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
    assert!(err.contains("divide error"), "{err}");
    let err =
        run("main:\nxorl %edx, %edx\nmovq $5, %rax\nxorl %ecx, %ecx\ndivq %rcx\nret").unwrap_err();
    assert!(err.contains("divide error"), "{err}");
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
fn shift_sets_zero_flag() {
    let m = ok("movl $16, %edi\nxorl %eax, %eax\nagain: incl %eax\nshrl $1, %edi\njne again");
    assert_eq!(m.reg64(RAX), 5);
}

#[test]
fn att_and_intel_lower_identically() {
    let pairs = [
        ("movl $5, %eax", "mov eax, 5"),
        ("movq %rsp, %rbp", "mov rbp, rsp"),
        ("movl $7, -4(%rbp)", "mov DWORD PTR -4[rbp], 7"),
        ("movl $7, -4(%rbp)", "mov DWORD PTR [rbp-4], 7"),
        ("movq -16(%rbp), %rax", "mov rax, QWORD PTR -16[rbp]"),
        ("movb %al, (%rbx,%rcx)", "mov BYTE PTR [rbx+rcx], al"),
        ("movw 2(%rbx,%rcx,2), %dx", "mov dx, WORD PTR [rbx+rcx*2+2]"),
        (
            "movl table(,%rax,4), %eax",
            "mov eax, DWORD PTR table[0+rax*4]",
        ),
        ("leaq table(%rip), %rax", "lea rax, table[rip]"),
        ("leaq table(%rip), %rax", "lea rax, [rip+table]"),
        ("movl $table, %eax", "mov eax, OFFSET FLAT:table"),
        ("movl table, %eax", "mov eax, DWORD PTR table"),
        ("movabsq $0x123456789, %rax", "movabs rax, 0x123456789"),
        ("movzbl (%rbx), %eax", "movzx eax, BYTE PTR [rbx]"),
        ("movswq %ax, %rcx", "movsx rcx, ax"),
        ("movslq -4(%rbp), %rax", "movsxd rax, DWORD PTR -4[rbp]"),
        ("addq $8, %rsp", "add rsp, 8"),
        ("subl %ebx, %eax", "sub eax, ebx"),
        ("cmpl $3, -4(%rbp)", "cmp DWORD PTR -4[rbp], 3"),
        ("imull $3, %ebx, %eax", "imul eax, ebx, 3"),
        ("idivl %ecx", "idiv ecx"),
        ("shlq $2, %rax", "shl rax, 2"),
        ("sarl %cl, %eax", "sar eax, cl"),
        ("cltq", "cdqe"),
        ("cqto", "cqo"),
        ("pushq %rbp", "push rbp"),
        ("pushq $1", "push 1"),
        ("popq %rbp", "pop rbp"),
        ("call *%rax", "call rax"),
        ("jmp *8(%rax)", "jmp QWORD PTR 8[rax]"),
        ("movq %fs:40, %rax", "mov rax, QWORD PTR fs:40"),
        ("movq %fs:40, %rax", "mov rax, QWORD PTR fs:[40]"),
        ("xorl %eax, %eax\nsete %al", "xor eax, eax\nsete al"),
        ("addsd %xmm1, %xmm0", "addsd xmm0, xmm1"),
        ("movsd 8(%rbp), %xmm0", "movsd xmm0, QWORD PTR 8[rbp]"),
        ("movss %xmm2, -4(%rbp)", "movss DWORD PTR -4[rbp], xmm2"),
        ("cvtsi2sdq %rax, %xmm0", "cvtsi2sd xmm0, rax"),
        (
            "cvtsi2ssl -4(%rbp), %xmm1",
            "cvtsi2ss xmm1, DWORD PTR -4[rbp]",
        ),
        ("cvttsd2sil %xmm0, %eax", "cvttsd2si eax, xmm0"),
        ("shufps $27, %xmm1, %xmm0", "shufps xmm0, xmm1, 27"),
        (
            "ucomisd %xmm1, %xmm0\nseta %al",
            "ucomisd xmm0, xmm1\nseta al",
        ),
    ];
    let wrap = |body: &str| format!("main:\n{body}\nret\n.data\ntable: .long 1, 2, 3, 4\n");
    for (att, intel) in pairs {
        let att_program = compile(&wrap(att)).unwrap_or_else(|e| panic!("{att}: {e}"));
        let intel_src = wrap(&format!(".intel_syntax noprefix\n{intel}\n.att_syntax"));
        let intel_program = compile(&intel_src).unwrap_or_else(|e| panic!("{intel}: {e}"));
        assert_eq!(att_program.blocks, intel_program.blocks, "{att} vs {intel}");
    }
}

#[test]
fn intel_prefix_errors() {
    for src in [".intel_syntax prefix\n", ".intel_syntax\n"] {
        assert!(
            error(src).contains("only `.intel_syntax noprefix` is supported"),
            "{src}"
        );
    }
}

#[test]
fn gcc_directives_ignored() {
    let src = "\t.file\t\"hello.c\"\n\t.text\n\t.section\t.rodata\n.LC0:\n\t.string\t\"hi\"\n\
        \t.text\n\t.globl\tmain\n\t.type\tmain, @function\nmain:\n.LFB0:\n\t.cfi_startproc\n\
        \tendbr64\n\tpushq\t%rbp\n\t.cfi_def_cfa_offset 16\n\t.cfi_offset 6, -16\n\
        \tmovq\t%rsp, %rbp\n\tmovl\t$7, %eax\n\tpopq\t%rbp\n\t.cfi_def_cfa 7, 8\n\tret\n\
        \t.cfi_endproc\n.LFE0:\n\t.size\tmain, .-main\n\
        \t.ident\t\"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04) 13.3.0\"\n\
        \t.section\t.note.GNU-stack,\"\",@progbits\n\t.section\t.note.gnu.property,\"a\"\n\
        \t.align 8\n\t.long\t1f - 0f\n\t.long\t4f - 1f\n\t.long\t5\n0:\n\t.string\t\"GNU\"\n1:\n\
        \t.align 8\n\t.long\t0xc0000002\n\t.long\t3f - 2f\n2:\n\t.long\t0x3\n3:\n\t.align 8\n4:\n";
    let m = run(src).unwrap();
    assert_eq!(m.exit, Some(7));
}

#[test]
fn jump_table_label_difference() {
    let src = "main:\nmovl $1, %eax\nleaq .L4(%rip), %rdx\nmovslq (%rdx,%rax,4), %rax\n\
        addq %rdx, %rax\njmp *%rax\n.L3:\nmovl $10, %eax\nret\n.L5:\nmovl $20, %eax\nret\n\
        .section .rodata\n.align 4\n.L4:\n.long .L3-.L4\n.long .L5-.L4\n";
    assert_eq!(run(src).unwrap().exit, Some(20));
}

#[test]
fn plt_suffix_stripped() {
    let src = "main:\ncall f@PLT\nmovq f@GOTPCREL(%rip), %rcx\ncall *f@GOTPCREL(%rip)\nret\n\
        f:\naddl $3, %eax\nret\n";
    let m = run(src).unwrap();
    assert_eq!(m.exit, Some(6));
    assert_eq!(m.reg64(RCX), 0x8000_0010);
    let intel = ".intel_syntax noprefix\nmain:\nmov rcx, QWORD PTR f@GOTPCREL[rip]\nret\nf:\nret\n";
    assert_eq!(run(intel).unwrap().reg64(RCX), 0x8000_0008);
}

#[test]
fn undefined_symbol_mentions_libc() {
    assert!(
        error("main:\ncall puts@PLT\nret\n")
            .contains("undefined symbol `puts` (lasm links no libc)")
    );
}

#[test]
fn fs_canary_reads_tls() {
    let m = ok("movq $77, %fs:40\nmovq %fs:40, %rbx\nmovq %fs:40, %rax\nxorq %fs:40, %rax");
    assert_eq!(m.reg64(RBX), 77);
    assert_eq!(m.reg64(RAX), 0);
    assert!(error("main: movq %gs:40, %rax").contains("segment `%gs` is not supported"));
}

#[test]
fn prelude_linked_only_when_called() {
    let plain = compile("main:\nret\n").unwrap();
    assert_eq!(plain.blocks.len(), 1);

    let src = ".data\nsrc: .asciz \"hello\"\ndst: .zero 8\n.text\nmain:\n\
        leaq dst(%rip), %rdi\nleaq src(%rip), %rsi\nmovl $6, %edx\ncall memcpy@PLT\n\
        leaq dst(%rip), %rdi\ncall strlen\nret\n";
    let m = run(src).unwrap();
    assert_eq!(m.exit, Some(5));
    let program = compile(src).unwrap();
    let with_memset = compile(&src.replace("call strlen", "call memset")).unwrap();
    assert_ne!(program.blocks.len(), with_memset.blocks.len());

    let m = run("main:\ncall __stack_chk_fail\nret\n").unwrap();
    assert_eq!(m.out, b"stack smashing detected\n");
    assert_eq!(m.exit, Some(134));
}

#[test]
fn prelude_functions_match_libc() {
    let src = ".data\na: .ascii \"abcdefgh\"\nb: .ascii \"abcxefgh\"\n.text\nmain:\n\
        leaq a(%rip), %rdi\nleaq 2(%rdi), %rsi\nmovl $5, %edx\ncall memmove\n\
        leaq a(%rip), %rdi\nmovl $'z', %esi\nmovl $2, %edx\ncall memset\n\
        leaq a(%rip), %rdi\nleaq b(%rip), %rsi\nmovl $8, %edx\ncall memcmp\nret\n";
    let m = run(src).unwrap();
    let a = &m.mem[0x1000..0x1008];
    let mut expected = *b"abcdefgh";
    expected.copy_within(2..7, 0);
    expected[..2].copy_from_slice(b"zz");
    assert_eq!(a, expected);
    assert!(m.r[0] as i32 > 0);
}

#[test]
fn prelude_copies_and_fills_words_at_a_time() {
    let src = ".data\na: .zero 1003\nb: .zero 1003\n.text\nmain:\n\
        leaq a(%rip), %rdi\nmovl $7, %esi\nmovl $1003, %edx\ncall memset\n\
        movb $9, a+1000(%rip)\n\
        leaq b(%rip), %rdi\nleaq a(%rip), %rsi\nmovl $1003, %edx\ncall memcpy\n\
        leaq b+1(%rip), %rdi\nleaq b(%rip), %rsi\nmovl $1001, %edx\ncall memmove\n\
        leaq b(%rip), %rdi\nleaq b+2(%rip), %rsi\nmovl $1001, %edx\ncall memmove\n\
        ret\n";
    let m = run(src).unwrap();
    let mut a = vec![7u8; 1003];
    a[1000] = 9;
    let mut b = a.clone();
    b.copy_within(0..1001, 1);
    b.copy_within(2..1003, 0);
    assert_eq!(&m.mem[0x1000..0x1000 + 1003], &a[..]);
    assert_eq!(&m.mem[0x1000 + 1003..0x1000 + 2006], &b[..]);
    assert!(m.dispatches < 1200, "{} dispatches", m.dispatches);
}

#[test]
fn a_huge_block_builds_in_linear_time() {
    let body = "addq %rcx, %rax\nadcq %rdx, %rbx\nshrq $3, %rax\ncmpq %rax, %rbx\n";
    let time = |n: usize| {
        let src = format!("main:\n{}ret\n", body.repeat(n));
        let start = std::time::Instant::now();
        let mut program = compile(&src).unwrap();
        crate::optimize(&mut program);
        start.elapsed().as_secs_f64()
    };
    let (small, large) = (time(500), time(4000));
    assert!(
        large < small * 24.0,
        "{small:.3}s for 2000 instructions, {large:.3}s for 16000"
    );
}

#[test]
fn checked_addresses_trap_past_4_gib() {
    let checked = |body: &str| {
        let src = format!(".data\nv: .long 7\n.text\nmain:\n{body}\nret\n");
        let program = crate::compile_with(&src, true).unwrap();
        crate::interp::execute(&program)
    };
    let high = "movl $1, %eax\nshlq $32, %rax\norq $0x1000, %rax\n";
    assert_eq!(
        run(&format!("main:\n{high}movl (%rax), %eax\nret"))
            .unwrap()
            .exit,
        Some(0)
    );
    let e = checked(&format!("{high}movl (%rax), %eax")).unwrap_err();
    assert_eq!(e, "lasm: memory address past 4 GiB at 0x8000000c");
    let e = checked(&format!("{high}xorl %ebx, %ebx\nmovl %ebx, (%rbx,%rax)")).unwrap_err();
    assert!(e.contains("past 4 GiB"), "{e}");
    let wraps = "movq $-16, %rax\nmovl 0x1010(%rax), %eax";
    assert_eq!(checked(wraps).unwrap().exit, Some(7));
    let scaled = "movq $-2, %rcx\nleaq v+8(%rip), %rbx\nmovl (%rbx,%rcx,4), %eax";
    assert_eq!(checked(scaled).unwrap().exit, Some(7));
    assert_eq!(checked("movl v(%rip), %eax").unwrap().exit, Some(7));
    let far = "movl $0x80001000, %eax\nmovl -0x80000000(%rax), %eax";
    assert_eq!(checked(far).unwrap().exit, Some(7));
    let fused = "leaq v(%rip), %rax\nmovl $1, %ebx\ncmpl $7, (%rax)\nje 1f\nmovl $2, %ebx\n1:\nmovl %ebx, %eax";
    let program = crate::compile_with(
        &format!(".data\nv: .long 7\n.text\nmain:\n{fused}\nret\n"),
        true,
    )
    .unwrap();
    let mut addrs: Vec<_> = program.blocks.iter().map(|b| b.addr).collect();
    addrs.sort();
    addrs.dedup();
    assert_eq!(addrs.len(), program.blocks.len());
    assert_eq!(checked(fused).unwrap().exit, Some(1));
}

#[test]
fn a_checked_base_is_checked_once_until_it_changes() {
    let src = ".data\nv: .long 7, 8\n.text\nmain:\nleaq v(%rip), %rbx\nmovl (%rbx), %eax\n\
               addl 4(%rbx), %eax\nmovl %eax, 4(%rbx,%rcx)\naddq $4, %rbx\nmovl (%rbx), %ecx\nret\n";
    let program = crate::compile_with(src, true).unwrap();
    let main = program
        .blocks
        .iter()
        .find(|b| b.addr == program.entry)
        .unwrap();
    let exits = main
        .ops
        .iter()
        .filter(|o| matches!(o, Op::Exit { .. }))
        .count();
    assert_eq!(exits, 3, "{:?}", main.ops);
    assert_eq!(crate::interp::execute(&program).unwrap().exit, Some(15));
}

#[test]
fn checked_gathers_trap_on_an_active_element_past_4_gib() {
    let src = |mask_high: u32| {
        format!(
            ".data\nv: .long 7, 8\nidx: .quad 4, 0x100000000\nmask: .long 0xffffffff, 0xffffffff, 0, {mask_high}\n\
             .text\nmain:\nleaq v(%rip), %rax\nmovdqu idx(%rip), %xmm3\nmovdqu mask(%rip), %xmm10\n\
             vpgatherqq %xmm10, (%rax,%xmm3,1), %xmm11\nmovd %xmm11, %eax\nret\n"
        )
    };
    let checked = |src: &str| crate::interp::execute(&crate::compile_with(src, true).unwrap());
    assert_eq!(checked(&src(0)).unwrap().exit, Some(8));
    let e = checked(&src(0x8000_0000)).unwrap_err();
    assert!(e.contains("past 4 GiB"), "{e}");
}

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
fn rep_movs_and_stos() {
    let m = run(".data\ns: .quad 1, 2, 3\nd: .zero 24\n.text\nmain:\n\
        leaq s(%rip), %rsi\nleaq d(%rip), %rdi\nmovl $3, %ecx\nrep movsq\n\
        movq %rcx, %rbx\nleaq d+8(%rip), %rdi\nmovl $0x41, %eax\nmovl $4, %ecx\nrep stosb\n\
        xorl %ecx, %ecx\nrep stosb\nmovq d(%rip), %rax\nret\n")
    .unwrap();
    assert_eq!(m.reg64(RBX), 0);
    assert_eq!(
        &m.mem[0x1018..0x1030],
        &[
            1, 0, 0, 0, 0, 0, 0, 0, 0x41, 0x41, 0x41, 0x41, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0
        ]
    );
    assert_eq!(m.reg64(14), 0x1018 + 12);
}

#[test]
fn lods_and_scas() {
    let m = run(".data\ns: .asciz \"abc\"\n.text\nmain:\n\
        leaq s(%rip), %rsi\nlodsb\nlodsb\nmovzbl %al, %ebx\n\
        leaq s(%rip), %rdi\nxorl %eax, %eax\nmovq $-1, %rcx\nrepne scasb\nnotq %rcx\ndecq %rcx\n\
        movq %rcx, %rax\nret\n")
    .unwrap();
    assert_eq!(m.reg64(RBX), u64::from(b'b'));
    assert_eq!(m.reg64(RAX), 3);
}

#[test]
fn an_empty_repeated_compare_keeps_the_flags_before_it() {
    let setups = [
        "movl $5, %eax\ncmpl $9, %eax",
        "movl $9, %eax\ncmpl $9, %eax",
        "movl $-3, %eax\ncmpl $9, %eax",
        "movl $9, %eax\ncmpl $-3, %eax",
        "movl $0x7fffffff, %eax\naddl $1, %eax",
        "movl $0x80000000, %eax\ncmpl $1, %eax",
        "movl $6, %eax\ntestl %eax, %eax",
        "movl $0xC0000000, %eax\nshll $1, %eax",
        "movl $3, %eax\ncmpl $2, %eax\njmp 3f\n3:",
        "pxor %xmm0, %xmm0\nptest %xmm0, %xmm0",
        "pcmpeqd %xmm0, %xmm0\nucomisd %xmm0, %xmm0",
    ];
    let conds = [
        "b", "ae", "e", "ne", "be", "a", "l", "ge", "le", "g", "s", "ns", "o", "p",
    ];
    let text = |setup: &str, rep: &str, cond: &str| {
        format!(
            ".data\nx: .byte 1\n.text\nmain:\nleaq x(%rip), %rsi\nleaq x(%rip), %rdi\n\
             movl $0, %ecx\n{setup}\n{rep}\nset{cond} %al\nmovzbl %al, %eax\nret\n"
        )
    };
    for setup in setups {
        for cond in conds {
            let want = run(&text(setup, "nop", cond)).unwrap().exit;
            for rep in ["repe cmpsb", "repne scasb"] {
                let got = run(&text(setup, rep, cond))
                    .unwrap_or_else(|e| panic!("{setup} {rep} set{cond}: {e}"))
                    .exit;
                assert_eq!(got, want, "{setup} {rep} set{cond}");
            }
        }
    }
}

#[test]
fn repe_cmps_sets_flags() {
    for (b, above, below) in [("abcd", 0, 0), ("abce", 0, 1), ("abcc", 1, 0)] {
        let src = format!(
            ".data\nx: .ascii \"abcd\"\ny: .ascii \"{b}\"\n.text\nmain:\n\
             leaq x(%rip), %rsi\nleaq y(%rip), %rdi\nmovl $4, %ecx\nrepz cmpsb\n\
             seta %al\nsetb %bl\nret\n"
        );
        let m = run(&src).unwrap();
        assert_eq!(
            (m.reg64(RAX) & 0xFF, m.reg64(RBX) & 0xFF),
            (above, below),
            "{b}"
        );
    }
}

#[test]
fn intel_rep_stosq() {
    let m = run(".intel_syntax noprefix\n.bss\nd: .zero 16\n.text\nmain:\n\
        lea rdi, d[rip]\nmov rax, -1\nmov ecx, 2\nrep stosq\nmov rax, QWORD PTR d[rip+8]\nret\n")
    .unwrap();
    assert_eq!(m.reg64(RAX), u64::MAX);
}

#[test]
fn running_off_text_stops_before_prelude() {
    let e = run("_start:\nxorl %edx, %edx\ncall memset\nmovl $7, %eax\n").unwrap_err();
    assert!(e.contains("ran past the end of .text"), "{e}");
}

#[test]
fn prelude_linked_by_address() {
    let m = run(".data\ns: .asciz \"four\"\nf: .quad strlen\n.text\nmain:\n\
        leaq s(%rip), %rdi\ncall *f(%rip)\nmovq %rax, %rbx\nleaq s(%rip), %rdi\n\
        leaq memset(%rip), %rcx\nmovl $'x', %esi\nmovl $1, %edx\ncall *%rcx\nmovzbl s(%rip), %eax\nret\n")
    .unwrap();
    assert_eq!(m.reg64(RBX), 4);
    assert_eq!(m.reg64(RAX), u64::from(b'x'));
}

#[test]
fn set_and_equ_define_symbols() {
    let m = run(".set N, 5\n.equ M, N+2\n.data\nv: .long 1, 2\n.set second, v+4\n.text\n\
        .set f.localalias, f\nmain:\ncall f.localalias\nmovl second(%rip), %ebx\naddl $M, %ebx\nret\n\
        f:\nmovl $N, %eax\nret\n")
    .unwrap();
    assert_eq!(m.reg64(RAX), 5);
    assert_eq!(m.reg64(RBX), 9);
}

#[test]
fn popsection_and_previous_restore() {
    let m = run(
        "main:\n.pushsection .data\nv: .long 9\n.popsection\nmovl v(%rip), %eax\n\
        .section .rodata\nw: .long 3\n.previous\naddl w(%rip), %eax\nret\n",
    )
    .unwrap();
    assert_eq!(m.reg64(RAX), 12);
}

#[test]
fn fused_reader_uses_producer_address() {
    let m = ok("movl $main, %eax\ncmpl $.-4, %eax\nsete %bl");
    assert_eq!(m.reg64(RBX) & 0xFF, 1);
}

#[test]
fn start_is_16_byte_aligned() {
    let exit = |src: &str| run(src).unwrap().exit;
    assert_eq!(
        exit(
            "_start:\nmovq %rsp, %rdi\nandl $15, %edi\naddl (%rsp), %edi\nmovl $60, %eax\nsyscall\n"
        ),
        Some(0)
    );
    assert_eq!(
        exit("main:\nmovq %rsp, %rax\nandl $15, %eax\nret\n"),
        Some(8)
    );
}

#[test]
fn std_runs_string_instructions_backward() {
    let m = run(".data\nsrc: .ascii \"abcd\"\ndst: .space 4\n.text\nmain:\n\
                 leaq src+3(%rip), %rsi\nleaq dst+3(%rip), %rdi\nmovl $4, %ecx\nstd\nrep movsb\n\
                 cld\nmovl dst(%rip), %eax\nmovq %rsi, %rbx\nleaq src(%rip), %rdx\n\
                 leaq src+1(%rip), %rsi\nstd\nlodsb\nmovzbl %al, %r8d\ncld\nlodsb\nmovzbl %al, %r9d\nret\n")
    .unwrap();
    assert_eq!(m.reg64(RAX), 0x6463_6261);
    assert_eq!(m.reg64(RBX), m.reg64(RDX) - 1);
    assert_eq!(m.reg64(16), 0x62);
    assert_eq!(m.reg64(18), 0x61);
    let m = run(
        ".data\ns: .ascii \"xaxbc\"\n.text\nmain:\nleaq s+4(%rip), %rdi\nmovb $'x', %al\n\
                 movl $5, %ecx\nstd\nrepne scasb\ncld\nmovq %rcx, %rax\nret\n",
    )
    .unwrap();
    assert_eq!(m.reg64(RAX), 2);
}

fn set_sd(n: usize, v: f64) -> String {
    format!(
        "movabsq ${}, %rax\nmovq %rax, %xmm{n}\n",
        v.to_bits() as i64
    )
}

fn set_ss(n: usize, v: f32) -> String {
    format!("movl ${}, %eax\nmovd %eax, %xmm{n}\n", v.to_bits() as i32)
}

fn xmm(m: &Machine, n: usize) -> [u32; 4] {
    let s = 32 + 4 * n;
    [m.r[s], m.r[s + 1], m.r[s + 2], m.r[s + 3]]
}

fn sd(m: &Machine, n: usize) -> u64 {
    m.reg64(32 + 4 * n)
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
fn float_prelude() {
    let call = |setup: String, func: &str| -> u64 {
        let m = ok(&format!("{setup}call {func}"));
        sd(&m, 0)
    };
    let two = |x: f64, y: f64| format!("{}{}", set_sd(0, x), set_sd(1, y));
    assert_eq!(call(set_sd(0, 2.0), "sqrt"), 2f64.sqrt().to_bits());
    assert_eq!(call(set_sd(0, -2.5), "fabs"), 2.5f64.to_bits());
    assert_eq!(call(two(1.0, 2.0), "fmin"), 1f64.to_bits());
    assert_eq!(call(two(f64::NAN, 2.0), "fmin"), 2f64.to_bits());
    assert_eq!(call(two(1.0, f64::NAN), "fmax"), 1f64.to_bits());
    assert_eq!(call(two(1.0, 2.0), "fmax"), 2f64.to_bits());
    let calls = |setup: String, func: &str| ok(&format!("{setup}call {func}")).r[32];
    let twof = |x: f32, y: f32| format!("{}{}", set_ss(0, x), set_ss(1, y));
    assert_eq!(calls(set_ss(0, 2.0), "sqrtf"), 2f32.sqrt().to_bits());
    assert_eq!(calls(set_ss(0, -2.5), "fabsf"), 2.5f32.to_bits());
    assert_eq!(calls(twof(f32::NAN, 2.0), "fminf"), 2f32.to_bits());
    assert_eq!(calls(twof(3.0, 2.0), "fmaxf"), 3f32.to_bits());
}

#[test]
fn unsupported_sse_errors() {
    for src in [
        "sha256rnds2 %xmm1, %xmm0",
        "rcppd %xmm1, %xmm0",
        "vrsqrtsd %xmm1, %xmm2, %xmm0",
        "addsd %xmm0, %rax",
    ] {
        let message = error(&format!("main:\n{src}\nret"));
        assert!(
            message.contains("not supported") || message.contains("xmm"),
            "{src}: {message}"
        );
    }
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
    assert!(error("main:\nbtcq %rcx, %rax\nret").contains("immediate"));
}

#[test]
fn intel_movsd_string_form_is_rejected() {
    let src = "main:\n.intel_syntax noprefix\nmovsd DWORD PTR [rdi], DWORD PTR [rsi]\nret";
    assert!(error(src).contains("xmm"), "{}", error(src));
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

fn ymm(m: &Machine, n: usize) -> [u32; 8] {
    let (lo, hi) = (32 + 4 * n, 104 + 4 * n);
    [
        m.r[lo],
        m.r[lo + 1],
        m.r[lo + 2],
        m.r[lo + 3],
        m.r[hi],
        m.r[hi + 1],
        m.r[hi + 2],
        m.r[hi + 3],
    ]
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
    assert!(err.contains("floating-point exception"), "{err}");
    assert_eq!(
        ok(&mxcsr_program(0x1D80, &set_sd(0, 1.0))).reg64(RBX) & 0x3F,
        0
    );
}

#[test]
fn fetestexcept_and_feclearexcept() {
    let m = ok(&format!(
        "{}{}divsd %xmm1, %xmm0\nmovl $0x3d, %edi\ncall fetestexcept\nmovq %rax, %rbx\n\
         movl $4, %edi\ncall feclearexcept\nmovq %rax, %rcx\nmovl $0x3d, %edi\ncall fetestexcept",
        set_sd(0, 1.0),
        set_sd(1, 0.0)
    ));
    assert_eq!(m.reg64(RBX), 4, "divide by zero raised");
    assert_eq!(m.reg64(RCX), 0);
    assert_eq!(m.reg64(RAX), 0, "and cleared");
}

#[test]
fn fesetround_changes_float_results() {
    let tiny = 2f64.powi(-60);
    for (mode, up) in [(0, false), (0x400, false), (0x800, true), (0xc00, false)] {
        let m = ok(&format!(
            "movl ${mode}, %edi\ncall fesetround\nmovq %rax, %rbx\ncall fegetround\nmovq %rax, %rcx\n{}{}addsd %xmm1, %xmm0",
            set_sd(0, 1.0),
            set_sd(1, tiny)
        ));
        assert_eq!(m.reg64(RBX), 0, "fesetround({mode:#x})");
        assert_eq!(m.reg64(RCX), mode, "fegetround after {mode:#x}");
        assert_eq!(sd(&m, 0), 1f64.to_bits() + up as u64, "{mode:#x}");
    }
    let m = ok(
        "movl $0x400, %edi\ncall fesetround\nmovl $1, %edi\ncall fesetround\nmovq %rax, %rbx\ncall fegetround",
    );
    assert_ne!(m.reg64(RBX), 0, "an unknown mode fails");
    assert_eq!(m.reg64(RAX), 0x400, "and leaves the mode alone");
}

#[test]
fn comm_inside_data_goes_to_bss() {
    let m = run(".data\nx: .long 7\n.local a\n.comm a,64,32\n.text\nmain:\n\
        leaq a(%rip), %rax\nmovl x(%rip), %ecx\nmovl %ecx, 60(%rax)\nret")
    .unwrap();
    assert_eq!(m.reg64(RAX) % 32, 0);
    assert!(m.reg64(RAX) >= 0x1004);
    assert_eq!(m.reg64(RCX), 7);
}

#[test]
fn rounding_prelude() {
    for v in [2.5, -2.5, 1.25, -0.75] {
        let call = |func: &str| sd(&ok(&format!("{}call {func}", set_sd(0, v))), 0);
        assert_eq!(call("rint"), v.round_ties_even().to_bits(), "rint {v}");
        assert_eq!(call("floor"), v.floor().to_bits(), "floor {v}");
        assert_eq!(call("ceil"), v.ceil().to_bits(), "ceil {v}");
        assert_eq!(call("trunc"), v.trunc().to_bits(), "trunc {v}");
        let m = ok(&format!("{}call lrint", set_sd(0, v)));
        assert_eq!(m.reg64(RAX) as i64, v.round_ties_even() as i64, "lrint {v}");
    }
    let m = ok(&format!(
        "movl $0x800, %edi\ncall fesetround\n{}call rint",
        set_sd(0, 1.25)
    ));
    assert_eq!(
        f64::from_bits(sd(&m, 0)),
        2.0,
        "rint follows the rounding mode"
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

const INTS: &str = ".data\n.p2align 5\n\
    p: .long 0x04030201, 0x08070605, 0x0c0b0a09, 0x100f0e0d, 0x80, 0xff, 0x7fff, 0x8000\n\
    q: .long 0x7f7f7f7f, 0x80808080, 3, 0xffffffff, 1, 2, 3, 4\n\
    .text\n";

#[test]
fn integer_simd_ops() {
    let m = run(&format!(
        "{INTS}main:\nmovdqu p(%rip), %xmm0\nmovdqu q(%rip), %xmm1\nmovdqa %xmm0, %xmm2\n\
         paddsb %xmm1, %xmm2\nmovdqa %xmm0, %xmm3\npslldq $1, %xmm3\nmovdqa %xmm0, %xmm4\n\
         pshufb %xmm1, %xmm4\npmovmskb %xmm1, %eax\npextrb $5, %xmm0, %ecx\nret"
    ))
    .unwrap();
    assert_eq!(xmm(&m, 2), [0x7f7f7f7f, 0x88878685, 0x0c0b0a0c, 0x0f0e0d0c]);
    assert_eq!(xmm(&m, 3), [0x03020100, 0x07060504, 0x0b0a0908, 0x0f0e0d0c]);
    assert_eq!(xmm(&m, 4), [0x10101010, 0, 0x01010104, 0]);
    assert_eq!(m.reg64(RAX), 0xf0f0);
    assert_eq!(m.reg64(RCX), 6);
}

#[test]
fn avx2_integer_lanes() {
    let m = run(&format!(
        "{INTS}main:\nvmovdqu p(%rip), %ymm0\nvmovdqu q(%rip), %ymm1\n\
         vpaddd %ymm1, %ymm0, %ymm2\nvpermd %ymm0, %ymm1, %ymm3\nvpmovsxbd p+16(%rip), %ymm4\n\
         vpmovmskb %ymm1, %eax\nvpbroadcastw p(%rip), %ymm5\nret"
    ))
    .unwrap();
    assert_eq!(
        ymm(&m, 2),
        [
            0x83828180, 0x88878685, 0x0c0b0a0c, 0x100f0e0c, 0x81, 0x101, 0x8002, 0x8004
        ]
    );
    let p = ymm(&m, 0);
    assert_eq!(ymm(&m, 3), [p[7], p[0], p[3], p[7], p[1], p[2], p[3], p[4]]);
    assert_eq!(ymm(&m, 4), [0xffff_ff80, 0, 0, 0, u32::MAX, 0, 0, 0]);
    assert_eq!(m.reg64(RAX), 0xf0f0);
    assert_eq!(ymm(&m, 5), [0x0201_0201; 8]);
}

#[test]
fn ptest_sets_zero_and_carry() {
    for (a, b, zf, cf) in [(1, 2, 1, 0), (3, 1, 0, 1), (0, 0, 1, 1), (1, 3, 0, 0)] {
        let m = ok(&format!(
            "movl ${a}, %eax\nmovd %eax, %xmm0\nmovl ${b}, %eax\nmovd %eax, %xmm1\n\
             movl $0, %ebx\nmovl $0, %ecx\nmovl $0, %edx\nptest %xmm1, %xmm0\n\
             setz %bl\nsetc %cl\nsetp %dl"
        ));
        assert_eq!(
            (m.reg64(RBX), m.reg64(RCX), m.reg64(2 * 2)),
            (zf, cf, 0),
            "{a} {b}"
        );
    }
}

const STRINGS: &str = ".data\n.p2align 4\n\
    text: .asciz \"hello, world\"\n.p2align 4\n\
    set: .asciz \",o\"\n.p2align 4\n\
    lo: .asciz \"lo\"\n.p2align 4\n\
    az: .ascii \"az\"\n.p2align 4\n\
    one: .asciz \"abcX\"\n.p2align 4\n\
    two: .asciz \"abcY\"\n.p2align 4\n\
    .text\n";

// Flags as bits: CF 1, ZF 2, SF 4, OF 8.
const FLAGS: &str = "setc %r8b\nsetz %r9b\nsets %r10b\nseto %r11b\nmovzbl %r8b, %ebx\n\
    movzbl %r9b, %r9d\nmovzbl %r10b, %r10d\nmovzbl %r11b, %r11d\nleal (%rbx,%r9,2), %ebx\n\
    leal (%rbx,%r10,4), %ebx\nleal (%rbx,%r11,8), %ebx\n";

fn ok_with(data: &str, body: &str) -> Machine {
    run(&format!("{data}main:\n{body}ret\n")).unwrap_or_else(|e| panic!("{e}\n{body}"))
}

fn strings(body: &str) -> Machine {
    run(&format!("{STRINGS}main:\n{body}{FLAGS}ret\n")).unwrap_or_else(|e| panic!("{e}\n{body}"))
}

#[test]
fn pcmpistri_finds_any_of_a_set() {
    let m = strings(
        "movdqa set(%rip), %xmm0\nmovdqa text(%rip), %xmm1\npcmpistri $0x00, %xmm1, %xmm0\n",
    );
    assert_eq!((m.reg64(RCX), m.reg64(RBX)), (4, 0b0111));
}

#[test]
fn pcmpistri_finds_a_substring() {
    let m = strings("movdqa lo(%rip), %xmm0\npcmpistri $0x0c, text(%rip), %xmm0\n");
    assert_eq!((m.reg64(RCX), m.reg64(RBX)), (3, 0b0111));
}

#[test]
fn pcmpistri_finds_where_strings_differ() {
    for imm in [0x18, 0x38] {
        let m = strings(&format!(
            "movdqa one(%rip), %xmm0\nmovdqa two(%rip), %xmm1\npcmpistri ${imm}, %xmm1, %xmm0\n"
        ));
        assert_eq!((m.reg64(RCX), m.reg64(RBX)), (3, 0b0111), "{imm:#x}");
    }
}

#[test]
fn pcmpistri_without_a_match_gives_the_element_count() {
    let m = strings("movq $-1, %rcx\nmovdqa set(%rip), %xmm0\npcmpistri $0x01, two(%rip), %xmm0\n");
    assert_eq!((m.reg64(RCX), m.reg64(RBX)), (8, 0b0110));
}

#[test]
fn pcmpestrm_marks_a_range_with_explicit_lengths() {
    let m = strings(
        "movdqa az(%rip), %xmm1\nmovl $2, %eax\nmovl $-5, %edx\n\
         pcmpestrm $0x44, text(%rip), %xmm1\n",
    );
    assert_eq!(xmm(&m, 0), [0xFFFF_FFFF, 0x0000_00FF, 0, 0]);
    assert_eq!(m.reg64(RBX), 0b1111);
    let m = strings(
        "movdqa az(%rip), %xmm1\nmovl $2, %eax\nmovl $40, %edx\n\
         vpcmpestrm $0x04, text(%rip), %xmm1\n",
    );
    assert_eq!(xmm(&m, 0), [0x0F9F, 0, 0, 0]);
    assert_eq!(m.reg64(RBX), 0b1101);
}

#[test]
fn pcmpistri_flags_drive_jumps() {
    let m = ok_with(
        STRINGS,
        "movl $0, %eax\nmovdqa set(%rip), %xmm0\npcmpistri $0x00, text(%rip), %xmm0\n\
         ja 1f\njc 2f\nmovl $1, %eax\njmp 3f\n1:\nmovl $2, %eax\njmp 3f\n2:\nmovl $5, %eax\n3:\n",
    );
    assert_eq!(m.reg64(RAX), 5);
}

const BYTES: &str = ".data\n.p2align 5\nbytes: .byte 0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15\n\
    .byte 16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31\n.text\n";

fn crypto(body: &str) -> Machine {
    ok_with(
        BYTES,
        &format!("movdqa bytes(%rip), %xmm0\nmovdqa bytes+16(%rip), %xmm1\n{body}"),
    )
}

#[test]
fn aes_rounds_match_the_cpu() {
    for (mnemonic, want) in [
        ("aesenc", [0x564E7B7A, 0x46257838, 0x7A47C0A8, 0x433F813B]),
        (
            "aesenclast",
            [0x65757A73, 0x6CBD14E6, 0xDE6DCE28, 0x347161E2],
        ),
        ("aesdec", [0x0F84B203, 0x793F0C3A, 0xA9E8560F, 0x4E85A0DA]),
        (
            "aesdeclast",
            [0x2BB1E242, 0x89C11C24, 0xE0702FA7, 0xCABB5D9D],
        ),
    ] {
        let m = crypto(&format!(
            "{mnemonic} %xmm1, %xmm0\nv{mnemonic} %xmm1, %xmm2, %xmm3\n"
        ));
        assert_eq!(xmm(&m, 0), want, "{mnemonic}");
        let m = crypto(&format!(
            "movdqa %xmm0, %xmm2\nv{mnemonic} %xmm1, %xmm2, %xmm3\n"
        ));
        assert_eq!(xmm(&m, 3), want, "v{mnemonic}");
    }
}

#[test]
fn aes_key_helpers_match_the_cpu() {
    let m = crypto("aesimc %xmm0, %xmm2\naeskeygenassist $0x36, %xmm0, %xmm3\n");
    assert_eq!(xmm(&m, 2), [0x0D080F0A, 0x090C0B0E, 0x05000702, 0x01040306]);
    assert_eq!(xmm(&m, 3), [0xC56F6BF2, 0xF2C56F5D, 0x76ABD7FE, 0xFE76ABE1]);
}

#[test]
fn pclmulqdq_picks_halves_by_immediate() {
    for (imm, want) in [
        (0x00, [0x00311000, 0x00751044, 0x00211010, 0x00651054]),
        (0x01, [0x00A91880, 0x00CD18E4, 0x00B91890, 0x00DD18F4]),
        (0x10, [0x00291800, 0x004D1864, 0x00391810, 0x005D1874]),
        (0x11, [0x00F110C0, 0x00B51084, 0x00E110D0, 0x00A51094]),
    ] {
        let m = crypto(&format!(
            "vpclmulqdq ${imm}, %xmm1, %xmm0, %xmm2\npclmulqdq ${imm}, %xmm1, %xmm0\n"
        ));
        assert_eq!((xmm(&m, 0), xmm(&m, 2)), (want, want), "{imm:#x}");
    }
    let m = crypto("pcmpeqd %xmm0, %xmm0\npclmulqdq $0, %xmm0, %xmm0\n");
    assert_eq!(xmm(&m, 0), [0x55555555; 4]);
}

#[test]
fn crc32_uses_the_castagnoli_polynomial() {
    let m = ok(
        "movl $-1, %eax\nmovb $0x61, %bl\ncrc32b %bl, %eax\nmovl $1, %ecx\nmovw $0x6261, %dx\n\
         crc32w %dx, %ecx\nmovq $-1, %rsi\nmovl $0x12345678, %esi\nmovl $0x64636261, %edi\n\
         crc32l %edi, %esi\nmovl $-1, %edi\nmovabsq $0x3837363534333231, %r8\ncrc32q %r8, %rdi",
    );
    assert_eq!(
        (m.reg64(RAX), m.reg64(RCX), m.reg64(12), m.reg64(14)),
        (0x3E2FBCCF, 0x0061C693, 0x20DB17C2, 0x9F787F65)
    );
}

#[test]
fn variable_permutes_and_blends() {
    let m = run(&format!(
        "{INTS}main:\nmovdqu p(%rip), %xmm1\nmovdqu q+16(%rip), %xmm2\n\
         vpermilps %xmm2, %xmm1, %xmm3\nmovdqu q(%rip), %xmm0\nmovdqa %xmm1, %xmm4\n\
         blendvps %xmm2, %xmm4\nmovdqa %xmm1, %xmm5\npblendvb %xmm0, %xmm2, %xmm5\nret"
    ))
    .unwrap();
    let p = xmm(&m, 1);
    assert_eq!(xmm(&m, 3), [p[1], p[2], p[3], p[0]]);
    assert_eq!(xmm(&m, 4), [p[0], 2, p[2], 4]);
    assert_eq!(xmm(&m, 5), [0x04030201, 2, 0x0c0b0a09, 4]);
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
fn intel_symbol_named_like_a_register() {
    let m = run(".intel_syntax noprefix\n.data\nsi: .long 7\ncl: .long 9\n.text\nmain:\n\
        lea rax, si[rip]\nmov ecx, DWORD PTR si[rip]\nmov edx, DWORD PTR cl[rip+0]\nadd ecx, edx\nret")
    .unwrap();
    assert_eq!(m.reg64(RAX), 0x1000);
    assert_eq!(m.reg64(RCX), 16);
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
fn fma_prelude() {
    let m = ok(&format!(
        "{}{}{}call fma",
        set_sd(0, 0.1),
        set_sd(1, 10.0),
        set_sd(2, -1.0)
    ));
    assert_eq!(f64::from_bits(sd(&m, 0)), 0.1f64.mul_add(10.0, -1.0));
    let m = ok(&format!(
        "{}{}{}call fmaf",
        set_ss(0, 0.1),
        set_ss(1, 10.0),
        set_ss(2, -1.0)
    ));
    assert_eq!(f32::from_bits(xmm(&m, 0)[0]), 0.1f32.mul_add(10.0, -1.0));
}

#[test]
fn syscall_lists_abi_registers() {
    let p = compile("main:\nmovl $1, %eax\nsyscall\nret").unwrap();
    let call = p
        .blocks
        .iter()
        .flat_map(|b| &b.ops)
        .find_map(|o| match o {
            Op::Syscall { reads, writes } => Some((reads.clone(), writes.clone())),
            _ => None,
        })
        .unwrap();
    let regs = |s: &[u8]| s.iter().map(|&r| Reg(r)).collect::<Vec<_>>();
    assert_eq!(
        call.0,
        regs(&[0, 1, 14, 15, 12, 13, 4, 5, 20, 21, 16, 17, 18, 19])
    );
    assert_eq!(call.1, regs(&[0, 1]));
}

#[test]
fn slots_are_named() {
    let p = compile("main:\nret").unwrap();
    assert_eq!(p.slots[0].name, "rax_lo");
    assert_eq!(p.slots[15].name, "rdi_hi");
    assert_eq!(p.slots[33].name, "xmm0_1");
    assert_eq!(p.slots[104].name, "ymm0_4");
    assert_eq!(p.slots[0].kind, SlotKind::Register);
    assert_eq!(p.slots[167].name, "ymm15_7");
    assert_eq!(p.slots[168].name, "flags");
    assert_eq!(p.slots[168].kind, SlotKind::Register);
    assert_eq!(p.slots[169].name, "df");
    assert_eq!(p.slots[170].kind, SlotKind::Temp);
    assert_eq!(p.slots.len(), 256);
    assert_eq!(p.exit, Reg(0));
}

#[test]
fn sources_mark_each_instruction() {
    let p = compile("main:\n  movl $1, %eax   # one\nret").unwrap();
    let marks: Vec<u32> = p.blocks[0]
        .ops
        .iter()
        .filter_map(|o| match o {
            Op::Source(i) => Some(*i),
            _ => None,
        })
        .collect();
    assert_eq!(marks.len(), 2);
    let first = &p.sources[marks[0] as usize];
    assert_eq!((first.addr, first.line), (0x8000_0000, 2));
    assert_eq!(first.text, "movl $1, %eax # one");
    assert_eq!(p.sources[marks[1] as usize].text, "ret");
}

#[test]
fn text_labels_are_recorded() {
    let p = compile(".data\nx: .long 1\n.text\nmain:\n1: decl %eax\n  jnz 1b\nret").unwrap();
    let user: Vec<_> = p.labels.iter().take(2).cloned().collect();
    assert_eq!(
        user,
        [
            (0x8000_0000, "main".to_string()),
            (0x8000_0000, "1".to_string())
        ]
    );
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
fn labels_named_outside_jumps_are_taken() {
    let p = compile(
        "main:\njmp .L1\n.L1:\nleaq .L2(%rip), %rax\n.L2:\nmovl $.L3, %ecx\n.L3:\njmp .L5\n.L5:\nret\n.section .rodata\n.L4: .long .L2-.L4\n",
    )
    .unwrap();
    assert_eq!(p.taken, [0x8000_0008, 0x8000_000C]);
}

fn corpus() -> Vec<(String, String)> {
    let root = concat!(env!("CARGO_MANIFEST_DIR"), "/../../tests/programs/x86_64");
    let mut files: Vec<_> = [root.to_string(), format!("{root}/c")]
        .iter()
        .flat_map(|dir| std::fs::read_dir(dir).unwrap())
        .map(|e| e.unwrap().path())
        .filter(|p| p.extension().is_some_and(|x| x == "s"))
        .collect();
    files.sort();
    files
        .into_iter()
        .map(|p| {
            (
                p.display().to_string(),
                std::fs::read_to_string(&p).unwrap(),
            )
        })
        .collect()
}

#[test]
fn every_program_passes_the_checker() {
    for (name, src) in corpus() {
        let p = compile(&src).unwrap_or_else(|e| panic!("{name}: {e}"));
        lasm_ir::check::check(&p).unwrap_or_else(|e| panic!("{name}: {e}"));
    }
}

fn note(instr: &str) -> Option<String> {
    let p = compile(&format!("main:\n{instr}\nret\nf:\nret\n.data\nx: .quad 0")).unwrap();
    p.sources[instr.lines().count() - 1].note.clone()
}

#[test]
fn instructions_are_described() {
    for (instr, want) in [
        ("addq %rsi, %rax", "rax += rsi; sets CF ZF SF OF"),
        ("movq %rdx, %rax", "rax = rdx"),
        ("movl $1, %eax", "eax = 1"),
        ("cmpl $3, %eax", "compare eax with 3"),
        ("xorl %eax, %eax", "eax = 0"),
        ("leaq -8(%rbp,%rcx,4), %rdi", "rdi = &[rbp + rcx*4 - 8]"),
        ("movq x(%rip), %rax", "rax = [x]"),
        ("movb %ah, (%rdi)", "[rdi] = ah"),
        ("call f", "call f"),
        ("cmpq %rcx, %rax\njle f", "if less or equal goto f"),
        ("cmpq %rcx, %rax\nsete %al", "al = equal"),
        ("pushq %rbp", "push rbp"),
        ("ret", "return"),
        ("addsd %xmm1, %xmm0", "xmm0 += xmm1 (f64)"),
        ("mulss %xmm2, %xmm3", "xmm3 *= xmm2 (f32)"),
        ("shrq $3, %r8", "r8 >>= 3"),
    ] {
        assert_eq!(note(instr).as_deref(), Some(want), "{instr}");
    }
    assert_eq!(note("pshufb %xmm1, %xmm0"), None);
}

#[test]
fn optimized_programs_behave_the_same() {
    for (name, src) in corpus() {
        if let Err(e) = run(&src)
            && e.contains("optimized run differs")
        {
            panic!("{name}: {e}");
        }
    }
}

#[test]
fn mpsadbw_slides_blocks_by_immediate() {
    let data = ".data\n.p2align 5\na: .byte 200,3,77,9,140,255,0,18,99,61,250,4,33,128,7,190\n\
        .byte 5,66,210,13,90,1,170,44,251,8,120,36,77,188,2,99\n\
        b: .byte 10,250,33,140,0,99,201,17,64,7,180,222,15,128,49,3\n\
        .byte 77,6,199,58,241,120,9,33,160,2,88,213,40,11,177,95\n.text\n";
    for (imm, want) in [
        (0, [0x00CC0264, 0x01D90212, 0x02270122, 0x01290183]),
        (5, [0x026B01F2, 0x018700E3, 0x01A900C7, 0x00990270]),
        (7, [0x01EF013C, 0x012300E9, 0x00F30161, 0x00BD01F4]),
    ] {
        let m = ok_with(
            data,
            &format!(
                "movdqa a(%rip), %xmm0\nmovdqa a(%rip), %xmm2\nmpsadbw ${imm}, b(%rip), %xmm0\n\
                 vmpsadbw ${imm}, b(%rip), %xmm2, %xmm3\n"
            ),
        );
        assert_eq!(xmm(&m, 0), want, "mpsadbw {imm}");
        assert_eq!(xmm(&m, 3), want, "vmpsadbw {imm}");
    }
    let m = ok_with(
        data,
        "vmovdqa a(%rip), %ymm1\nvmovdqa b(%rip), %ymm2\nvmpsadbw $0x2E, %ymm2, %ymm1, %ymm0\n",
    );
    assert_eq!(
        ymm(&m, 0),
        [
            0x01E302C4, 0x011D013D, 0x02630179, 0x016101AE, 0x021F01BA, 0x01A0019E, 0x013000EC,
            0x01CA01AC
        ]
    );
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

const MASKED_DATA: &str = ".data\n\
    .p2align 5\n\
    v: .long 1, 2, 3, 4, 5, 6, 7, 8\n\
    m: .long -1, 0, 0x80000000, 1, 0, -1, 0x7fffffff, 0xF0000000\n\
    q: .quad -1, 0, 0, -1\n\
    out: .long 11, 12, 13, 14, 15, 16, 17, 18\n\
    out2: .long 21, 22, 23, 24, 25, 26, 27, 28\n\
    bytes: .byte 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16\n\
    bmask: .byte 0x80,0,0xFF,0x7F,0,0x81,0,0,0xC0,0,0,0,0x80,0x80,1,0\n\
    out3: .byte 0xAA,0xAA,0xAA,0xAA,0xAA,0xAA,0xAA,0xAA,0xAA,0xAA,0xAA,0xAA,0xAA,0xAA,0xAA,0xAA\n\
    t: .long 100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115\n\
    .long 116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131\n\
    di: .long 0, -5, 7, 2, -16, 9, 1, 15\n\
    qi: .quad -3, 4, 10, -8\n\
    gm: .long -1, -1, 0, -1, 0x80000000, 0, -1, -1\n\
    fill: .long 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0xEE, 0xEE\n\
    .text\n\
    ";

#[test]
fn masked_moves_skip_cleared_elements() {
    let m = ok_with(
        MASKED_DATA,
        "vmovdqu m(%rip), %ymm1\n\
         vmovdqu fill(%rip), %ymm0\n\
         vmaskmovps v(%rip), %xmm1, %xmm0\n\
         vmaskmovps v(%rip), %ymm1, %ymm2\n\
         vmovdqu q(%rip), %ymm3\n\
         vpmaskmovq v(%rip), %ymm3, %ymm4\n\
         vpmaskmovd v(%rip), %xmm1, %xmm8\n\
         vmaskmovpd v(%rip), %xmm3, %xmm9\n\
         vmovdqu v(%rip), %ymm5\n\
         vmaskmovps %ymm5, %ymm1, out(%rip)\n\
         vmaskmovpd %xmm5, %xmm3, out2(%rip)\n\
         vpmaskmovq %ymm5, %ymm3, out2+0(%rip)\n\
         vmovdqu out(%rip), %ymm6\n\
         vmovdqu out2(%rip), %ymm7\n\
         leaq out3(%rip), %rdi\n\
         movdqu bytes(%rip), %xmm10\n\
         movdqu bmask(%rip), %xmm11\n\
         maskmovdqu %xmm11, %xmm10\n\
         vmovdqu out3(%rip), %xmm12\n",
    );
    assert_eq!(ymm(&m, 0), [1, 0, 3, 0, 0, 0, 0, 0], "ymm0");
    assert_eq!(ymm(&m, 2), [1, 0, 3, 0, 0, 6, 0, 8], "ymm2");
    assert_eq!(ymm(&m, 4), [1, 2, 0, 0, 0, 0, 7, 8], "ymm4");
    assert_eq!(ymm(&m, 6), [1, 0xC, 3, 0xE, 0xF, 6, 0x11, 8], "ymm6");
    assert_eq!(ymm(&m, 7), [1, 2, 0x17, 0x18, 0x19, 0x1A, 7, 8], "ymm7");
    assert_eq!(ymm(&m, 8), [1, 0, 3, 0, 0, 0, 0, 0], "ymm8");
    assert_eq!(ymm(&m, 9), [1, 2, 0, 0, 0, 0, 0, 0], "ymm9");
    assert_eq!(
        ymm(&m, 12),
        [0xAA03AA01, 0xAAAA06AA, 0xAAAAAA09, 0xAAAA0E0D, 0, 0, 0, 0],
        "ymm12"
    );
}

#[test]
fn gathers_reject_a_repeated_register() {
    for regs in [
        "%xmm1, (%rax,%xmm2,4), %xmm1",
        "%xmm1, (%rax,%xmm1,4), %xmm3",
        "%xmm5, (%rax,%xmm2,4), %xmm2",
    ] {
        let e = error(&format!("main:\nvpgatherdd {regs}\nret"));
        assert!(e.contains("must all differ"), "{regs}: {e}");
    }
}

#[test]
fn gathers_match_the_cpu() {
    let m = ok_with(
        MASKED_DATA,
        "leaq t+64(%rip), %rax\n\
         vmovdqu di(%rip), %ymm2\n\
         vmovdqu qi(%rip), %ymm3\n\
         vmovdqu gm(%rip), %ymm4\n\
         vmovdqu fill(%rip), %ymm0\n\
         vgatherdps %ymm4, 8(%rax,%ymm2,4), %ymm0\n\
         vmovdqu gm(%rip), %ymm5\n\
         vmovdqu fill(%rip), %ymm1\n\
         vpgatherdd %xmm5, (%rax,%xmm2,4), %xmm1\n\
         vmovdqu gm(%rip), %ymm6\n\
         vmovdqu fill(%rip), %ymm7\n\
         vgatherdpd %ymm6, (%rax,%xmm2,8), %ymm7\n\
         vmovdqu gm(%rip), %ymm8\n\
         vmovdqu fill(%rip), %ymm9\n\
         vpgatherqd %xmm8, -4(%rax,%ymm3,4), %xmm9\n\
         vmovdqu gm(%rip), %ymm10\n\
         vmovdqu fill(%rip), %ymm11\n\
         vpgatherqq %xmm10, (%rax,%xmm3,8), %xmm11\n\
         vmovdqu gm(%rip), %ymm12\n\
         vmovdqu fill(%rip), %ymm13\n\
         vgatherqps %xmm12, (%rax,%xmm3,4), %xmm13\n\
         vmovdqu gm(%rip), %ymm14\n\
         vmovdqu fill(%rip), %ymm15\n\
         vpgatherdq %ymm14, (%rax,%xmm2,4), %ymm15\n",
    );
    assert_eq!(
        ymm(&m, 0),
        [0x76, 0x71, 0xEE, 0x78, 0x66, 0xEE, 0x77, 0xFFFFFFFB],
        "ymm0"
    );
    assert_eq!(ymm(&m, 1), [0x74, 0x6F, 0xEE, 0x76, 0, 0, 0, 0], "ymm1");
    assert_eq!(ymm(&m, 4), [0, 0, 0, 0, 0, 0, 0, 0], "ymm4");
    assert_eq!(ymm(&m, 5), [0, 0, 0, 0, 0, 0, 0, 0], "ymm5");
    assert_eq!(ymm(&m, 6), [0, 0, 0, 0, 0, 0, 0, 0], "ymm6");
    assert_eq!(
        ymm(&m, 7),
        [0x74, 0x75, 0x6A, 0x6B, 0xEE, 0xEE, 0x78, 0x79],
        "ymm7"
    );
    assert_eq!(ymm(&m, 8), [0, 0, 0, 0, 0, 0, 0, 0], "ymm8");
    assert_eq!(ymm(&m, 9), [0x70, 0x77, 0xEE, 0x6B, 0, 0, 0, 0], "ymm9");
    assert_eq!(ymm(&m, 10), [0, 0, 0, 0, 0, 0, 0, 0], "ymm10");
    assert_eq!(ymm(&m, 11), [0x6E, 0x6F, 0x7C, 0x7D, 0, 0, 0, 0], "ymm11");
    assert_eq!(ymm(&m, 12), [0, 0, 0, 0, 0, 0, 0, 0], "ymm12");
    assert_eq!(ymm(&m, 13), [0x71, 0x78, 0, 0, 0, 0, 0, 0], "ymm13");
    assert_eq!(ymm(&m, 14), [0, 0, 0, 0, 0, 0, 0, 0], "ymm14");
    assert_eq!(
        ymm(&m, 15),
        [0x74, 0x75, 0x6F, 0x70, 0xEE, 0xEE, 0x76, 0x77],
        "ymm15"
    );
}
#[test]
fn masked_out_elements_never_touch_memory() {
    let m = ok_with(
        ".data\nmask: .long -1, 0, 0, 0, 0, 0, 0, 0\nidx: .long 0, 1, 2, 3, 4, 5, 6, 7\n.text\n",
        "movl $7, 4(%rsp)\nvmovdqu mask(%rip), %ymm1\nvmaskmovps 4(%rsp), %ymm1, %ymm0\n\
         vmaskmovps %ymm1, %ymm1, 4(%rsp)\nleaq 4(%rsp), %rax\nvmovdqu idx(%rip), %ymm3\n\
         vpxor %xmm2, %xmm2, %xmm2\nvpgatherdd %ymm1, (%rax,%ymm3,4), %ymm2\nmovl $0, 4(%rsp)\n",
    );
    assert_eq!(ymm(&m, 0), [7, 0, 0, 0, 0, 0, 0, 0]);
    assert_eq!(ymm(&m, 2), [0xFFFFFFFF, 0, 0, 0, 0, 0, 0, 0]);
    assert_eq!(ymm(&m, 1), [0; 8]);
}

#[test]
fn vector_index_needs_a_gather() {
    assert!(error("main:\nmovl (%rax,%xmm1,4), %eax\nret").contains("gather"));
}

#[test]
fn masked_moves_take_negative_displacements() {
    let m = ok_with(
        ".data\nv: .long 5, 6, 7, 8\nmask: .long -1, 0, -1, 0\n.text\n",
        "leaq v+4(%rip), %rax\nmovdqu mask(%rip), %xmm1\nvmaskmovps -4(%rax), %xmm1, %xmm0\n\
         vmaskmovps %xmm1, %xmm1, -4(%rax)\nmovdqu v(%rip), %xmm2\n",
    );
    assert_eq!(xmm(&m, 0), [5, 0, 7, 0]);
    assert_eq!(xmm(&m, 2), [0xFFFFFFFF, 6, 0xFFFFFFFF, 8]);
}

#[test]
fn rodata_range_covers_the_rodata_section() {
    let p =
        compile(".data\nv: .long 1\n.section .rodata\nw: .long 3\n.text\nmain:\nret\n").unwrap();
    assert_eq!(p.rodata, 0x1010..0x1014);
}

#[test]
fn store_to_rodata_traps() {
    let e = run("main:\nmovl $1, w+2(%rip)\nret\n.section .rodata\nw: .long 3, 4\n").unwrap_err();
    assert!(e.contains("write to read-only memory at 0x00001002"), "{e}");
}

#[test]
fn masked_store_with_rodata_first_does_not_touch_it() {
    let m = run(
        "main:\nvxorps %xmm1, %xmm1, %xmm1\nvmaskmovps %xmm5, %xmm1, out(%rip)\nmovl c(%rip), %eax\nret\n\
         .section .rodata\nc: .long 7\n.bss\nout: .zero 16\n",
    )
    .unwrap();
    assert_eq!(m.exit, Some(7));
}

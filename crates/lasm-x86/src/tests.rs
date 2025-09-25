use crate::compile;
use crate::interp::{MEMORY, Machine, run};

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

const CONDS: [&str; 14] = [
    "o", "no", "b", "ae", "e", "ne", "be", "a", "s", "ns", "l", "ge", "le", "g",
];

fn reference(op: &str, a: u64, b: u64, bits: u32) -> [bool; 14] {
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
            | lasm_ir::Op::Set { dst, .. } => (112..120).contains(&dst.0),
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
fn flags_across_label_error() {
    assert!(error("main:\ncmpq %rsi, %rdi\nx: jl x").contains("set before a label"));
}

#[test]
fn flags_after_call_error() {
    assert!(error("main:\ncmpq %rsi, %rdi\ncall f\njl f\nf: ret").contains("set before a label"));
}

#[test]
fn parity_errors() {
    assert!(error("main:\ncmpl %eax, %ebx\njp main").contains("parity flag is not supported"));
}

#[test]
fn carry_after_inc_errors() {
    assert!(error("main:\nincq %rax\njb main").contains("after `inc` is not supported"));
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

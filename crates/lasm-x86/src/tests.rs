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

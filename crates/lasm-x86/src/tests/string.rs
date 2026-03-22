use super::*;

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

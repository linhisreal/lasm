use super::*;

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
fn intel_code_without_its_directive_gets_a_hint() {
    let help = |src: &str| compile(src).unwrap_err().help;
    for src in [
        "main:\n mov rbp, rsp\n mov DWORD PTR [rbp-4], 5\n ret",
        "main:\n mov eax, 5\n ret",
    ] {
        assert!(
            help(src).unwrap().contains(".intel_syntax noprefix"),
            "{src}"
        );
    }
    assert_eq!(help("main:\n movl %eax\n ret"), None);
    assert_eq!(help(".intel_syntax noprefix\nmain:\n mov eax\n ret"), None);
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
    assert_eq!(m.reg64(RCX), 0x8000_0013);
    let intel = ".intel_syntax noprefix\nmain:\nmov rcx, QWORD PTR f@GOTPCREL[rip]\nret\nf:\nret\n";
    assert_eq!(run(intel).unwrap().reg64(RCX), 0x8000_0008);
}

#[test]
fn fs_canary_reads_tls() {
    let m = ok("movq $77, %fs:40\nmovq %fs:40, %rbx\nmovq %fs:40, %rax\nxorq %fs:40, %rax");
    assert_eq!(m.reg64(RBX), 77);
    assert_eq!(m.reg64(RAX), 0);
    assert!(error("main: movq %ts:40, %rax").contains("segment `%ts` is not supported"));
}

#[test]
fn a_huge_block_builds_in_linear_time() {
    let body = "addq %rcx, %rax\nadcq %rdx, %rbx\nshrq $3, %rax\ncmpq %rax, %rbx\n";
    let time = |n: usize| {
        let src = format!("main:\n{}ret\n", body.repeat(n));
        let start = std::time::Instant::now();
        let mut program = compile(&src).unwrap();
        lasm_ir::opt::run(&mut program);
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
    assert_eq!(e, "lasm: memory address past 4 GiB at 0x8000000f");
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
    addrs.sort_unstable();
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
fn running_off_text_stops_before_prelude() {
    let e = run("_start:\nxorl %edx, %edx\ncall memset\nmovl $7, %eax\n").unwrap_err();
    assert!(e.contains("ran past the end of .text"), "{e}");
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
fn a_string_instruction_takes_only_its_own_operands() {
    let m = run(
        ".data\nx: .long 7, 0\n.text\nmain:\n    leaq x(%rip), %rsi\n    leaq 4(%rsi), %rdi\n\
        .intel_syntax noprefix\nmovsd DWORD PTR [rdi], DWORD PTR [rsi]\nmov eax, [rdi-4]\nret",
    )
    .unwrap();
    assert_eq!(m.reg64(RAX), 7);
    let src = "main:\n.intel_syntax noprefix\nmovsd DWORD PTR [rsi], DWORD PTR [rdi]\nret";
    assert!(error(src).contains("xmm"), "{}", error(src));
    assert!(error("main: rep movsq %fs:(%rsi), (%rdi)").contains("is not supported"));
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
fn intel_symbol_named_like_a_register() {
    let m = run(".intel_syntax noprefix\n.data\nsi: .long 7\ncl: .long 9\n.text\nmain:\n\
        lea rax, si[rip]\nmov ecx, DWORD PTR si[rip]\nmov edx, DWORD PTR cl[rip+0]\nadd ecx, edx\nret")
    .unwrap();
    assert_eq!(m.reg64(RAX), 0x1000);
    assert_eq!(m.reg64(RCX), 16);
}

#[test]
fn constants_come_first_in_memory() {
    let p =
        compile(".data\nv: .long 1\n.section .rodata\nw: .long 3\n.text\nmain:\nret\n").unwrap();
    assert_eq!((p.constants, p.data[16]), (0x1010, 1));
}

#[test]
fn store_to_rodata_traps() {
    let e = run("main:\nmovl $1, w+2(%rip)\nret\n.section .rodata\nw: .long 3, 4\n").unwrap_err();
    assert!(e.contains("write to read-only memory at 0x00001002"), "{e}");
}

#[test]
fn x86_reports_every_bad_instruction() {
    let problems =
        crate::compile_report("main:\n call prnt\n frob\n ret\n", false, false).unwrap_err();
    let found: Vec<(u32, bool)> = problems
        .iter()
        .map(|d| (d.line, d.message.starts_with("undefined symbol `prnt`")))
        .collect();
    assert_eq!(found, [(2, true), (3, false)]);
    assert!(
        problems[1]
            .message
            .starts_with("unknown instruction `frob`")
    );
}

#[test]
fn reports_stop_at_twenty() {
    let src = "main:\n".to_string() + &" frob\n".repeat(25);
    assert_eq!(
        crate::compile_report(&src, false, false).unwrap_err().len(),
        20
    );
}

#[test]
fn an_unknown_symbol_suggests_the_closest_label() {
    let problems =
        crate::compile_report("main:\n call prnt\n ret\nprint:\n ret\n", false, false).unwrap_err();
    assert_eq!(
        problems[0].help.as_deref(),
        Some("did you mean `print` (line 4)?")
    );
}

#[test]
fn a_failed_flag_producer_reports_once_without_panicking() {
    for src in [
        "main:\n cmpq %rax\n jne main\n ret\n",
        "main:\n cmpq\n jne main\n ret\n",
        "main:\n testq %rax\n sete %al\n ret\n",
        "main:\n cmpq $1, nosuch(%rip)\n jne main\n ret\nnosuc:\n ret\n",
    ] {
        let problems = crate::compile_report(src, false, false).unwrap_err();
        let lines: Vec<u32> = problems.iter().map(|d| d.line).collect();
        assert_eq!(lines, [2], "{src}");
    }
}

#[test]
fn a_problem_in_the_prelude_has_no_user_line() {
    let src = "main:\n call __stack_chk_fail\n ret\n.Llasm_smashed:\n ret\n".to_string()
        + &" nop\n".repeat(120);
    let problems = crate::compile_report(&src, false, false).unwrap_err();
    assert_eq!(problems[0].line, 0, "{:?}", problems[0]);
}

#[test]
fn x86_slots_have_roles() {
    let p = compile("main:\nret\n").unwrap();
    let role = |n: usize| p.slots[n].role;
    assert_eq!(role(0), Some("return value"));
    assert_eq!(role(14), Some("1st argument"));
    assert_eq!(role(12), Some("2nd argument"));
    assert_eq!(role(4), Some("3rd argument"));
    assert_eq!(role(2), Some("4th argument"));
    assert_eq!(role(16), Some("5th argument"));
    assert_eq!(role(18), Some("6th argument"));
    assert_eq!(role(8), Some("stack"));
    assert_eq!(role(1), None);
}

#[test]
fn x86_memory_operand_records_access() {
    let p = compile("main:\nmovb $10, 0x200000(%rsi)\nmovl (%rax,%rcx,4), %edx\nret\n").unwrap();
    assert_eq!(
        p.sources[0].access,
        Some(lasm_ir::Access {
            base: Some(Reg(12)),
            index: None,
            offset: 0x200000
        })
    );
    assert_eq!(
        p.sources[1].access,
        Some(lasm_ir::Access {
            base: Some(Reg(0)),
            index: Some((Reg(2), 4)),
            offset: 0
        })
    );
    assert_eq!(p.sources[2].access, None);
}

#[test]
fn x86_call_marks_its_source() {
    let p = compile("main:\ncall f\nret\nf:\njmp g\ng:\nret\n").unwrap();
    let calls: Vec<bool> = p.sources.iter().map(|s| s.call).collect();
    assert_eq!(calls, [true, false, false, false]);
}

#[test]
fn a_bad_directive_keeps_earlier_problems() {
    let src = "main:
 frob
 ret
.data
.ascii 5
.quad nowhere
";
    let problems = crate::compile_report(src, false, false).unwrap_err();
    let lines: Vec<u32> = problems.iter().map(|d| d.line).collect();
    assert_eq!(lines, [2, 5, 6]);
}

#[test]
fn counts_directives_that_do_nothing() {
    let src = "\t.file \"a.c\"\n\t.globl main\nmain:\n\t.cfi_startproc\n\tret\n\t.cfi_endproc\n\t.data\nx: .long 1\n";
    assert_eq!(crate::ignored_directives(src), 4);
    assert_eq!(crate::ignored_directives("main: ret )\n"), 0);
}

#[test]
fn an_unknown_label_points_at_the_label() {
    let problems = crate::compile_report("main:\n call prnt\n movq $1, sym(%rip)\n", false, false)
        .unwrap_err();
    assert_eq!((problems[0].line, problems[0].col), (2, 7));
    assert_eq!((problems[1].line, problems[1].col), (3, 11));
}

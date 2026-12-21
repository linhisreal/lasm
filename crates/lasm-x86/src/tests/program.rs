use super::*;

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
    let regs = |s: &[u16]| s.iter().map(|&r| Reg(r)).collect::<Vec<_>>();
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
    assert_eq!(p.slots[258].name, "gsbase_0");
    assert_eq!(p.slots[170].kind, SlotKind::Temp);
    assert_eq!(p.slots.len(), 260);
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
fn labels_named_outside_jumps_are_taken() {
    let p = compile(
        "main:\njmp .L1\n.L1:\nleaq .L2(%rip), %rax\n.L2:\nmovl $.L3, %ecx\n.L3:\njmp .L5\n.L5:\nret\n.section .rodata\n.L4: .long .L2-.L4\n",
    )
    .unwrap();
    assert_eq!(p.taken, [0x8000_0009, 0x8000_000E]);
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
fn arch_prctl_moves_the_segment_bases() {
    let src = "main:\n mov $158, %eax\n syscall\n mov %fs:0, %eax\n ret\n";
    let program = compile(src).unwrap();
    let names_fs = |p: &lasm_ir::Program| format!("{p:?}").contains("256");
    assert!(names_fs(&program));
    let plain = compile(&src.replace("158", "159")).unwrap();
    assert!(!names_fs(&plain));
    // A number that can't be seen in the lines before the call may be 158.
    for (number, may) in [
        ("mov n(%rip), %eax", true),
        ("mov $157, %eax\n inc %eax", true),
        ("mov $158, %eax\n mov $1, %al", true),
        (
            "mov $60, %eax\n mov $1, %edi\n lea n(%rip), %rsi\n push %rcx",
            false,
        ),
        ("mov $158, %eax\n xor %eax, %eax", false),
        ("mov $60, %eax\n cpuid", true),
        ("mov $60, %eax\n1:", true),
    ] {
        let program = src.replace("mov $158, %eax", number) + ".data\nn: .long 158\n";
        assert_eq!(names_fs(&compile(&program).unwrap()), may, "{number}");
    }
}

#[test]
fn tiles_take_their_rows_from_the_index() {
    let program = compile("main: tileloadd 8(%rdi,%rsi,4), %tmm3\nret").unwrap();
    let calls: Vec<_> = (program.blocks.iter().flat_map(|b| &b.ops))
        .filter_map(|op| match op {
            Op::Vector { name, args, .. } => Some((name.as_str(), args[0])),
            _ => None,
        })
        .collect();
    assert_eq!(calls, [("tile_load", lasm_ir::Value::Imm(3))]);
    for (source, message) in [
        ("tdpbssd %tmm1, %tmm1, %tmm0", "three different tiles"),
        ("tileloadd x(%rip), %tmm0", "need a base register"),
        ("tilezero %xmm0", "expected a tile register"),
        ("ttmmultf32ps %tmm1, %tmm2, %tmm1", "three different tiles"),
        ("tcvtrowd2ps $1, %tmm1, %ymm2", "a zmm register"),
        ("tilemovrow %rcx, %tmm1, %zmm2", "a 32-bit register"),
        ("vmovrsd %zmm1, %zmm2", "from memory"),
        ("movrs %rax, %rcx", "from memory"),
        ("addq %tmm0, %rax", "`add` doesn't take tile registers"),
    ] {
        let e = compile(&format!("main: {source}\nret\n.data\nx: .quad 0")).unwrap_err();
        assert!(e.message.contains(message), "{}", e.message);
    }
}

#[test]
fn thread_locals_are_offsets_from_the_thread_pointer() {
    let data = ".section .tdata,\"awT\",@progbits\nv: .long 7\n.section .tbss,\"awT\",@nobits\nw: .long 0\n.text\n";
    for body in [
        "movl %fs:v@tpoff, %eax\n",
        "movq %fs:0, %rcx\nmovl v@tpoff(%rcx), %eax\n",
        "movq v@gottpoff(%rip), %rcx\nmovl %fs:(%rcx), %eax\n",
        "leaq v@tlsdesc(%rip), %rax\ncall *v@tlscall(%rax)\nmovl %fs:(%rax), %eax\n",
        ".intel_syntax noprefix\nmov eax, dword ptr fs:[v@TPOFF]\n",
        "data16 leaq v@tlsgd(%rip), %rdi\n.value 0x6666\nrex64\ncall __tls_get_addr@PLT\nmovl (%rax), %eax\n",
        "leaq v@tlsld(%rip), %rdi\ncall __tls_get_addr@PLT\nmovl v@dtpoff(%rax), %eax\n",
    ] {
        assert_eq!(ok_with(data, body).r[0], 7, "{body}");
    }
}

#[test]
fn code_goes_in_any_section_marked_executable() {
    let m = run("main: call f\nret\n.section .ltext,\"axl\",@progbits\nf: movl $7, %eax\nret\n.section mine,\"ax\"\nmovl $1, %eax\n.text\n.section mine\nret").unwrap();
    assert_eq!(m.r[RAX], 7);
    let large = "main: movabsq $x, %rax\nmovl (%rax), %eax\naddl y, %eax\naddl z, %eax\nret\n.section .ldata,\"awl\"\nx: .long 3\n.section .lrodata,\"al\"\ny: .long 4\n.section .lbss,\"awl\",@nobits\nz: .zero 4";
    assert_eq!(run(large).unwrap().r[RAX], 7);
}

#[test]
fn split_stacks_never_run_out() {
    let src = "main: cmpq %fs:112, %rsp\njae 1f\ncall __morestack\nret\n1: movl $5, %eax\nret\n.section .note.GNU-split-stack,\"\",@progbits";
    let program = compile(src).unwrap();
    assert_eq!(program.bss_size, 128);
    assert_eq!(run(src).unwrap().r[RAX], 5);
}

#[test]
fn text_with_data_in_it_is_in_memory() {
    let src = ".long 9\n.type f, @function\nf: movl $30, %eax\nret\n.p2align 4\nmain: leaq f(%rip), %rcx\ncmpl $9, -4(%rcx)\njne 1f\ncall *%rcx\naddl table+4(%rip), %eax\naddl d(%rip), %eax\n1: ret\n.balign 8\ntable: .long 1, 2\n.ascii \"abc\"\n.data\nd: .byte 5, 0, 0, 0, 1";
    let program = compile(src).unwrap();
    let text = program.text();
    assert!(text.start < lasm_ir::TEXT_BASE);
    assert!(program.rodata.end as usize == lasm_ir::DATA_BASE as usize + program.data.len());
    assert_eq!(program.rodata.start % 16, 0);
    assert_eq!(run(src).unwrap().r[RAX], 37);
    let falls = run("main: nop\n.byte 1\nret").unwrap_err();
    assert!(falls.contains("ran into data in .text"), "{falls}");
}

#[test]
fn the_large_model_reaches_data_through_the_table() {
    let src = "main: leaq main(%rip), %rax\nmovabsq $_GLOBAL_OFFSET_TABLE_-main, %r11\naddq %r11, %rax\nmovabsq $x@GOTOFF, %rcx\nmovl (%rax,%rcx), %edx\nmovabsq $y@GOT, %rcx\nmovq (%rax,%rcx), %rcx\naddl (%rcx), %edx\nmovl %edx, %eax\nret\n.data\nx: .long 3\ny: .long 4";
    assert_eq!(run(src).unwrap().r[RAX], 7);
}

#[test]
fn a_read_of_the_address_table_keeps_its_size() {
    let src = ".intel_syntax noprefix\nmain: xor eax, eax\ncmp QWORD PTR x@GOTPCREL[rip], 0\nsetne al\ncmp QWORD PTR gone@GOTPCREL[rip], 0\njne 1f\nadd eax, 2\n1: ret\n.weak gone\n.data\nx: .long 3";
    assert_eq!(run(src).unwrap().r[RAX], 3);
}

#[test]
fn constants_leave_data_at_its_alignment() {
    let src = "main: leaq x(%rip), %rax\nandl $63, %eax\naddl x(%rip), %eax\nret\n.section .rodata\n.quad 1, 2, 3\n.data\n.byte 9\n.p2align 6\nx: .long 5";
    assert_eq!(run(src).unwrap().r[RAX], 5);
}

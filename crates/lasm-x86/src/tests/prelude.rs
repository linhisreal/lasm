use super::*;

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

#[test]
fn undefined_symbol_mentions_libc() {
    assert!(
        error("main:\ncall fopen@PLT\nret\n")
            .contains("undefined symbol `fopen` (not in lasm's C library either)")
    );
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
fn prelude_linked_by_address() {
    let m = run(".data\ns: .asciz \"four\"\nf: .quad strlen\n.text\nmain:\n\
        leaq s(%rip), %rdi\ncall *f(%rip)\nmovq %rax, %rbx\nleaq s(%rip), %rdi\n\
        leaq memset(%rip), %rcx\nmovl $'x', %esi\nmovl $1, %edx\ncall *%rcx\nmovzbl s(%rip), %eax\nret\n")
    .unwrap();
    assert_eq!(m.reg64(RBX), 4);
    assert_eq!(m.reg64(RAX), u64::from(b'x'));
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
fn every_library_function_links() {
    let calls = [include_str!("../prelude.s"), include_str!("../libc.s")]
        .into_iter()
        .flat_map(str::lines)
        .filter_map(|line| line.strip_suffix(':'))
        .filter(|name| name.starts_with(|c: char| c == '_' || c.is_alphabetic()))
        .filter(|name| !name.contains('.'))
        .map(|name| format!("    jmp {name}\n"))
        .collect::<String>();
    compile(&format!("main:\n{calls}")).unwrap();
}

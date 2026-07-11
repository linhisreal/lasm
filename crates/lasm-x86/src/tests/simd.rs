use super::*;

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
fn masked_store_with_rodata_first_does_not_touch_it() {
    let m = run(
        "main:\nvxorps %xmm1, %xmm1, %xmm1\nvmaskmovps %xmm5, %xmm1, out(%rip)\nmovl c(%rip), %eax\nret\n\
         .section .rodata\nc: .long 7\n.bss\nout: .zero 16\n",
    )
    .unwrap();
    assert_eq!(m.exit, Some(7));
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
fn vex_marks_an_encoding_and_changes_nothing() {
    let ops = |src: &str| {
        let program = compile(&format!("main:\n{src}\nret\n")).unwrap();
        let mut ops = program.blocks[0].ops.clone();
        ops.retain(|op| !matches!(op, Op::Source(_)));
        ops
    };
    assert_eq!(
        ops("{vex} vpdpbusd %ymm2, %ymm1, %ymm0"),
        ops("vpdpbusd %ymm2, %ymm1, %ymm0")
    );
}

#[test]
fn vector_extension_errors() {
    for (src, needle) in [
        ("sha256rnds2 %xmm3, %xmm2, %xmm1", "takes its words in xmm0"),
        ("vsha1nexte %xmm3, %xmm2, %xmm1", "is not supported"),
        (
            "vcvtps2ph $0, %ymm1, %ymm0",
            "writes an xmm register or memory",
        ),
        (
            "vcvtps2ph $0, (%rsp), %xmm0",
            "reads an xmm or ymm register",
        ),
    ] {
        let message = error(&format!("main:\n{src}\nret\n"));
        assert!(message.contains(needle), "{src}: {message}");
    }
}

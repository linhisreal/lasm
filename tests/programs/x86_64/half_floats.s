    .intel_syntax noprefix
    .bss
    .p2align 5
a: .zero 32
b: .zero 32
c: .zero 32
control: .zero 4
text: .zero 17
    .text
    .globl _start
_start:
# vcvtph2ps
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x4003c00fe15fe15
    mov [rdi+0], rax
    movabs rax, 0x8001040079cb9e86
    mov [rdi+8], rax
    movabs rax, 0x7c018000000103ff
    mov [rdi+16], rax
    movabs rax, 0xa66b0d38a7677796
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x3c00800002000000
    mov [rdi+0], rax
    movabs rax, 0x7c00fe1599809225
    mov [rdi+8], rax
    movabs rax, 0xfd55fbff02003c00
    mov [rdi+16], rax
    movabs rax, 0x17e00fe150001
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x834c687a50b601fc
    mov [rdi+0], rax
    movabs rax, 0x7c01fbff80010001
    mov [rdi+8], rax
    movabs rax, 0xfd55800000000000
    mov [rdi+16], rax
    movabs rax, 0x7bff3c007e007c01
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtph2ps ymm0, xmm1
    vcvtph2ps xmm2, qword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x80017e007c00fbff
    mov [rdi+0], rax
    movabs rax, 0x400fd5500008001
    mov [rdi+8], rax
    movabs rax, 0x7e0003fffe153c00
    mov [rdi+16], rax
    movabs rax, 0x3c007c018001
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x80017c010000fbff
    mov [rdi+0], rax
    movabs rax, 0x7c0000003c0003ff
    mov [rdi+8], rax
    movabs rax, 0x3c00000162dc08d6
    mov [rdi+16], rax
    movabs rax, 0xfe15fc000000bc00
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x2ecdcc0a03fffd55
    mov [rdi+0], rax
    movabs rax, 0x3fdf2348bc00fbff
    mov [rdi+8], rax
    movabs rax, 0xf0be600d2891dd3c
    mov [rdi+16], rax
    movabs rax, 0x80007e00fd557c01
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtph2ps ymm0, xmm1
    vcvtph2ps xmm2, qword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x3d0840fb02008000
    mov [rdi+0], rax
    movabs rax, 0xfbfffd5564409ddb
    mov [rdi+8], rax
    movabs rax, 0x7bff000103ff0001
    mov [rdi+16], rax
    movabs rax, 0xfe157e0000003c00
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x3ff020004008000
    mov [rdi+0], rax
    movabs rax, 0xa82cb2cdfe1503ff
    mov [rdi+8], rax
    movabs rax, 0x800003ff859dcac8
    mov [rdi+16], rax
    movabs rax, 0xb372c56b798c06fe
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xfd55000100008000
    mov [rdi+0], rax
    movabs rax, 0x100017c00fbff
    mov [rdi+8], rax
    movabs rax, 0xbcb1cec48000fc00
    mov [rdi+16], rax
    movabs rax, 0xea3d9be72129d338
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtph2ps ymm0, xmm1
    vcvtph2ps xmm2, qword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xdf007dfafd550001
    mov [rdi+0], rax
    movabs rax, 0xdd0c8b94f1b9ab7c
    mov [rdi+8], rax
    movabs rax, 0x100007c010000
    mov [rdi+16], rax
    movabs rax, 0xba6bc77c7bff8001
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x2000001fe15fe15
    mov [rdi+0], rax
    movabs rax, 0xfd55000107a04e64
    mov [rdi+8], rax
    movabs rax, 0xa8fe622afd558001
    mov [rdi+16], rax
    movabs rax, 0x5e320f4a417e16c9
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xfe157c0002003c00
    mov [rdi+0], rax
    movabs rax, 0x3c007bff7c00bc00
    mov [rdi+8], rax
    movabs rax, 0x3c007c003c003c00
    mov [rdi+16], rax
    movabs rax, 0xd945bbf3fc00fd55
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtph2ps ymm0, xmm1
    vcvtph2ps xmm2, qword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x1ce262d67bff0001
    mov [rdi+0], rax
    movabs rax, 0x61eeac373c007bff
    mov [rdi+8], rax
    movabs rax, 0xd786e4667c00fd55
    mov [rdi+16], rax
    movabs rax, 0x7bff800073d58e1c
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xfc007bff0a9efbc1
    mov [rdi+0], rax
    movabs rax, 0x3c0003ff0000
    mov [rdi+8], rax
    movabs rax, 0x800003ff44339c10
    mov [rdi+16], rax
    movabs rax, 0x1fc001d849e2b
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xfd550000fd553c00
    mov [rdi+0], rax
    movabs rax, 0x200fc0004008000
    mov [rdi+8], rax
    movabs rax, 0xb3257dda7c010400
    mov [rdi+16], rax
    movabs rax, 0x3ff7c0116535f4c
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtph2ps ymm0, xmm1
    vcvtph2ps xmm2, qword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x7c00020000003c00
    mov [rdi+0], rax
    movabs rax, 0xd17f17d280013c00
    mov [rdi+8], rax
    movabs rax, 0x369a9ad7ec9a5dc8
    mov [rdi+16], rax
    movabs rax, 0x8975fcdb00017c01
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xfc000000eea93b6f
    mov [rdi+0], rax
    movabs rax, 0x7bff7e00fe158000
    mov [rdi+8], rax
    movabs rax, 0x106607dc3c000000
    mov [rdi+16], rax
    movabs rax, 0xfd5503ff04008000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xb07aa74602000200
    mov [rdi+0], rax
    movabs rax, 0x707df76f0001fd55
    mov [rdi+8], rax
    movabs rax, 0xfbff7bff0400fbff
    mov [rdi+16], rax
    movabs rax, 0xf7ebb520fbff3c00
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtph2ps ymm0, xmm1
    vcvtph2ps xmm2, qword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x2008001fd557bff
    mov [rdi+0], rax
    movabs rax, 0x200800000007c01
    mov [rdi+8], rax
    movabs rax, 0x9018081e8b435ef0
    mov [rdi+16], rax
    movabs rax, 0x7e00fe1504000001
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x44eb31e4cce6a106
    mov [rdi+0], rax
    movabs rax, 0x200fd5503fffd55
    mov [rdi+8], rax
    movabs rax, 0x3ff7bff7e003c00
    mov [rdi+16], rax
    movabs rax, 0x3ff3c00fa2f0afd
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x3e955df77c00fbff
    mov [rdi+0], rax
    movabs rax, 0x1f6ebaa5fd558001
    mov [rdi+8], rax
    movabs rax, 0x2003c009f9f6563
    mov [rdi+16], rax
    movabs rax, 0x2007e0005f3b66c
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtph2ps ymm0, xmm1
    vcvtph2ps xmm2, qword ptr c[rip]
    call mix
    call show
# vcvtps2ph 0
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0xb340000033800000
    mov [rdi+0], rax
    movabs rax, 0x338000007fc00001
    mov [rdi+8], rax
    movabs rax, 0x380000007f800000
    mov [rdi+16], rax
    movabs rax, 0xb80dd1af477ff000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x7fc000017fc00001
    mov [rdi+0], rax
    movabs rax, 0x38000000b524961d
    mov [rdi+8], rax
    movabs rax, 0x35ffffffc77ff001
    mov [rdi+16], rax
    movabs rax, 0x7fc00001bbb142f9
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x348972e400000001
    mov [rdi+0], rax
    movabs rax, 0x427e7a34477ff000
    mov [rdi+8], rax
    movabs rax, 0x477fefff387ff000
    mov [rdi+16], rax
    movabs rax, 0x3fd872ab00000001
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 0
    vcvtps2ph qword ptr c[rip], xmm2, 0
    vcvtps2ph xmmword ptr a[rip], ymm2, 0
    call mix
    lea rdi, a[rip]
    movabs rax, 0x3380000000000000
    mov [rdi+0], rax
    movabs rax, 0x7fc0000133000000
    mov [rdi+8], rax
    movabs rax, 0xff8000007fc00001
    mov [rdi+16], rax
    movabs rax, 0x80000000c1d48d09
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x3c00100000000001
    mov [rdi+0], rax
    movabs rax, 0x387ff000c77ff001
    mov [rdi+8], rax
    movabs rax, 0x7fc00001
    mov [rdi+16], rax
    movabs rax, 0x35e67a8580000000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x7fc0000138000000
    mov [rdi+0], rax
    movabs rax, 0xbf800000
    mov [rdi+8], rax
    movabs rax, 0xbe4655ab3f800000
    mov [rdi+16], rax
    movabs rax, 0x33000001bd11f765
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 0
    vcvtps2ph qword ptr c[rip], xmm2, 0
    vcvtps2ph xmmword ptr a[rip], ymm2, 0
    call mix
    lea rdi, a[rip]
    movabs rax, 0xbfe08c6733000000
    mov [rdi+0], rax
    movabs rax, 0x3c001000bf800000
    mov [rdi+8], rax
    movabs rax, 0x477fefffc77ff001
    mov [rdi+16], rax
    movabs rax, 0x3f3e60e93e1de553
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x3c00300038000000
    mov [rdi+0], rax
    movabs rax, 0x477ff000387fdfff
    mov [rdi+8], rax
    movabs rax, 0xffd54321c1717a66
    mov [rdi+16], rax
    movabs rax, 0x13da851bb
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xc77ff001ff800000
    mov [rdi+0], rax
    movabs rax, 0x807fffff387fdfff
    mov [rdi+8], rax
    movabs rax, 0x335d790bc77ff001
    mov [rdi+16], rax
    movabs rax, 0x387fe00038000000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 0
    vcvtps2ph qword ptr c[rip], xmm2, 0
    vcvtps2ph xmmword ptr a[rip], ymm2, 0
    call mix
    lea rdi, a[rip]
    movabs rax, 0x3d5e3f4d80000000
    mov [rdi+0], rax
    movabs rax, 0x477fefffffd54321
    mov [rdi+8], rax
    movabs rax, 0x387ff000387ff000
    mov [rdi+16], rax
    movabs rax, 0x3c003000bf800000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x3c00100033800000
    mov [rdi+0], rax
    movabs rax, 0x392ca815b92ec9ea
    mov [rdi+8], rax
    movabs rax, 0x3300000140b0d586
    mov [rdi+16], rax
    movabs rax, 0x387ff000387fdfff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x477fe000477fe000
    mov [rdi+0], rax
    movabs rax, 0x477fe000ffd54321
    mov [rdi+8], rax
    movabs rax, 0x38000000
    mov [rdi+16], rax
    movabs rax, 0x387fc0003c5f782c
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 0
    vcvtps2ph qword ptr c[rip], xmm2, 0
    vcvtps2ph xmmword ptr a[rip], ymm2, 0
    call mix
    lea rdi, a[rip]
    movabs rax, 0x3ef94b9a393d420b
    mov [rdi+0], rax
    movabs rax, 0xb42d12d338000000
    mov [rdi+8], rax
    movabs rax, 0x3c001000b9df4be4
    mov [rdi+16], rax
    movabs rax, 0x3c003000387ff000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x35ffffff387fe000
    mov [rdi+0], rax
    movabs rax, 0x33000001807fffff
    mov [rdi+8], rax
    movabs rax, 0x80000000bf800000
    mov [rdi+16], rax
    movabs rax, 0x387fe0007f800000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xffd54321387fc000
    mov [rdi+0], rax
    movabs rax, 0x3c00100000000001
    mov [rdi+8], rax
    movabs rax, 0x423dfe3135ffffff
    mov [rdi+16], rax
    movabs rax, 0x387ff0007f812345
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 0
    vcvtps2ph qword ptr c[rip], xmm2, 0
    vcvtps2ph xmmword ptr a[rip], ymm2, 0
    call mix
    lea rdi, a[rip]
    movabs rax, 0x477ff000bf8c8766
    mov [rdi+0], rax
    movabs rax, 0x3300000033000001
    mov [rdi+8], rax
    movabs rax, 0x3c0010007fc00001
    mov [rdi+16], rax
    movabs rax, 0xb34000007f812345
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x80000000c10f77d8
    mov [rdi+0], rax
    movabs rax, 0x33000001ffd54321
    mov [rdi+8], rax
    movabs rax, 0x3f8000007f812345
    mov [rdi+16], rax
    movabs rax, 0x7f812345c19b2ebf
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x477ff000477ff000
    mov [rdi+0], rax
    movabs rax, 0x7f800000477fefff
    mov [rdi+8], rax
    movabs rax, 0x3c003000b430861d
    mov [rdi+16], rax
    movabs rax, 0x3a1c02d3c0686785
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 0
    vcvtps2ph qword ptr c[rip], xmm2, 0
    vcvtps2ph xmmword ptr a[rip], ymm2, 0
    call mix
    lea rdi, a[rip]
    movabs rax, 0x38e7381cc77ff001
    mov [rdi+0], rax
    movabs rax, 0x3380000033000001
    mov [rdi+8], rax
    movabs rax, 0xb3400000c037f05b
    mov [rdi+16], rax
    movabs rax, 0x477fefffbf800000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x330000003f800000
    mov [rdi+0], rax
    movabs rax, 0x35ffffff00000001
    mov [rdi+8], rax
    movabs rax, 0x134379eed
    mov [rdi+16], rax
    movabs rax, 0x38000000807fffff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x368002d3383f47cf
    mov [rdi+0], rax
    movabs rax, 0xbf800000477fefff
    mov [rdi+8], rax
    movabs rax, 0x1387fe000
    mov [rdi+16], rax
    movabs rax, 0x37e050c8ba0204a2
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 0
    vcvtps2ph qword ptr c[rip], xmm2, 0
    vcvtps2ph xmmword ptr a[rip], ymm2, 0
    call mix
    call show
# vcvtps2ph 1
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0xbead35b8c77ff001
    mov [rdi+0], rax
    movabs rax, 0x477ff0003f800000
    mov [rdi+8], rax
    movabs rax, 0xc77ff00100000001
    mov [rdi+16], rax
    movabs rax, 0xc77ff001bed241f8
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xff80000035ffffff
    mov [rdi+0], rax
    movabs rax, 0x477fe0003c001000
    mov [rdi+8], rax
    movabs rax, 0xff800000b68a331e
    mov [rdi+16], rax
    movabs rax, 0x3c00300000000000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x3c00300033000000
    mov [rdi+0], rax
    movabs rax, 0x38000000477fefff
    mov [rdi+8], rax
    movabs rax, 0xb3400000477fefff
    mov [rdi+16], rax
    movabs rax, 0xb3400000bf800000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 1
    vcvtps2ph qword ptr c[rip], xmm2, 1
    vcvtps2ph xmmword ptr a[rip], ymm2, 1
    call mix
    lea rdi, a[rip]
    movabs rax, 0x3c001000807fffff
    mov [rdi+0], rax
    movabs rax, 0x477ff000b8692318
    mov [rdi+8], rax
    movabs rax, 0x387fdfff477fefff
    mov [rdi+16], rax
    movabs rax, 0x807fffff3c003000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x35ffffff80000000
    mov [rdi+0], rax
    movabs rax, 0xc77ff001b8962e66
    mov [rdi+8], rax
    movabs rax, 0x3d3e8f464137e5d8
    mov [rdi+16], rax
    movabs rax, 0xbf800000807fffff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xb6ee7878387fc000
    mov [rdi+0], rax
    movabs rax, 0xff800000b3400000
    mov [rdi+8], rax
    movabs rax, 0x477fe000c77ff001
    mov [rdi+16], rax
    movabs rax, 0x3800000080000000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 1
    vcvtps2ph qword ptr c[rip], xmm2, 1
    vcvtps2ph xmmword ptr a[rip], ymm2, 1
    call mix
    lea rdi, a[rip]
    movabs rax, 0xff800000b3400000
    mov [rdi+0], rax
    movabs rax, 0x387fdfff3f0cd76a
    mov [rdi+8], rax
    movabs rax, 0xff8000003394fd95
    mov [rdi+16], rax
    movabs rax, 0x807fffff33000000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xff800000387ff000
    mov [rdi+0], rax
    movabs rax, 0x41ff6475397095dc
    mov [rdi+8], rax
    movabs rax, 0xffd5432135ffffff
    mov [rdi+16], rax
    movabs rax, 0xb879239dc77ff001
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x7f8123453f800000
    mov [rdi+0], rax
    movabs rax, 0xbfd29b517fc00001
    mov [rdi+8], rax
    movabs rax, 0x3f63009a387ff000
    mov [rdi+16], rax
    movabs rax, 0x41466e9db3ed4fe4
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 1
    vcvtps2ph qword ptr c[rip], xmm2, 1
    vcvtps2ph xmmword ptr a[rip], ymm2, 1
    call mix
    lea rdi, a[rip]
    movabs rax, 0x7f812345417bd139
    mov [rdi+0], rax
    movabs rax, 0x39a7015333000001
    mov [rdi+8], rax
    movabs rax, 0xbff5cb233550d9d0
    mov [rdi+16], rax
    movabs rax, 0xb7439f2538000000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xff8000007f800000
    mov [rdi+0], rax
    movabs rax, 0xb562683535ffffff
    mov [rdi+8], rax
    movabs rax, 0x807fffff477ff000
    mov [rdi+16], rax
    movabs rax, 0x3f800000387fdfff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x37db8581bc62d9c5
    mov [rdi+0], rax
    movabs rax, 0xb474831239abe942
    mov [rdi+8], rax
    movabs rax, 0x387ff0003655a3f3
    mov [rdi+16], rax
    movabs rax, 0x380ebd1a35ffffff
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 1
    vcvtps2ph qword ptr c[rip], xmm2, 1
    vcvtps2ph xmmword ptr a[rip], ymm2, 1
    call mix
    lea rdi, a[rip]
    movabs rax, 0x387fe00033800000
    mov [rdi+0], rax
    movabs rax, 0x13f800000
    mov [rdi+8], rax
    movabs rax, 0x387fe00000000001
    mov [rdi+16], rax
    movabs rax, 0x3d7686143c003000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x387fdfffc77ff001
    mov [rdi+0], rax
    movabs rax, 0x3c00100033000000
    mov [rdi+8], rax
    movabs rax, 0x330000013c003000
    mov [rdi+16], rax
    movabs rax, 0x33800000b3400000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xbbe3ab72477fefff
    mov [rdi+0], rax
    movabs rax, 0x380000007fc00001
    mov [rdi+8], rax
    movabs rax, 0x3c01434a477fe000
    mov [rdi+16], rax
    movabs rax, 0xc77ff001477fefff
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 1
    vcvtps2ph qword ptr c[rip], xmm2, 1
    vcvtps2ph xmmword ptr a[rip], ymm2, 1
    call mix
    lea rdi, a[rip]
    movabs rax, 0x7f8000007f800000
    mov [rdi+0], rax
    movabs rax, 0x7fc00001807fffff
    mov [rdi+8], rax
    movabs rax, 0x807fffff35ffffff
    mov [rdi+16], rax
    movabs rax, 0xbf8000007f812345
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x35ffffff3c001000
    mov [rdi+0], rax
    movabs rax, 0x7fc00001387ff000
    mov [rdi+8], rax
    movabs rax, 0x477fefffc0234219
    mov [rdi+16], rax
    movabs rax, 0x330000013cf7eae7
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xbd904cb93c003000
    mov [rdi+0], rax
    movabs rax, 0x7fc0000100000000
    mov [rdi+8], rax
    movabs rax, 0x33800000b3400000
    mov [rdi+16], rax
    movabs rax, 0x477fe000387ff000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 1
    vcvtps2ph qword ptr c[rip], xmm2, 1
    vcvtps2ph xmmword ptr a[rip], ymm2, 1
    call mix
    lea rdi, a[rip]
    movabs rax, 0x3c001000bcc87265
    mov [rdi+0], rax
    movabs rax, 0x477ff000477fe000
    mov [rdi+8], rax
    movabs rax, 0x807fffff387ff000
    mov [rdi+16], rax
    movabs rax, 0xbe4f252d387ff000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x1bc13f1c4
    mov [rdi+0], rax
    movabs rax, 0x387fdfff3f800000
    mov [rdi+8], rax
    movabs rax, 0x3f800000807fffff
    mov [rdi+16], rax
    movabs rax, 0xbf80000038c7787d
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x3300000038000000
    mov [rdi+0], rax
    movabs rax, 0xffd5432133800000
    mov [rdi+8], rax
    movabs rax, 0x4014868238000000
    mov [rdi+16], rax
    movabs rax, 0x330f8f6dbf800000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 1
    vcvtps2ph qword ptr c[rip], xmm2, 1
    vcvtps2ph xmmword ptr a[rip], ymm2, 1
    call mix
    call show
# vcvtps2ph 2
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x33000000477ff000
    mov [rdi+0], rax
    movabs rax, 0x33800000ff800000
    mov [rdi+8], rax
    movabs rax, 0x3c0030003a4505d4
    mov [rdi+16], rax
    movabs rax, 0x477fe000c207f718
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xbcd7f11cc08eca65
    mov [rdi+0], rax
    movabs rax, 0x7fc000013c001000
    mov [rdi+8], rax
    movabs rax, 0xc77ff00180000000
    mov [rdi+16], rax
    movabs rax, 0x387ff000c77ff001
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x477fefff7f812345
    mov [rdi+0], rax
    movabs rax, 0x13c003000
    mov [rdi+8], rax
    movabs rax, 0xbf800000b9736a98
    mov [rdi+16], rax
    movabs rax, 0xc19be076387fc000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 2
    vcvtps2ph qword ptr c[rip], xmm2, 2
    vcvtps2ph xmmword ptr a[rip], ymm2, 2
    call mix
    lea rdi, a[rip]
    movabs rax, 0xbac5caf7387fc000
    mov [rdi+0], rax
    movabs rax, 0xb98b5906c0696ffa
    mov [rdi+8], rax
    movabs rax, 0x387ff00033000000
    mov [rdi+16], rax
    movabs rax, 0x387ff000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x3300000180000000
    mov [rdi+0], rax
    movabs rax, 0x3c0010003eb64ccc
    mov [rdi+8], rax
    movabs rax, 0x36e8d3a5c11f1e31
    mov [rdi+16], rax
    movabs rax, 0x428f9034b6e0a72b
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x7f812345bf800000
    mov [rdi+0], rax
    movabs rax, 0x7f81234500000001
    mov [rdi+8], rax
    movabs rax, 0x1c2fd09a3
    mov [rdi+16], rax
    movabs rax, 0x3c00300033800000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 2
    vcvtps2ph qword ptr c[rip], xmm2, 2
    vcvtps2ph xmmword ptr a[rip], ymm2, 2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x33000000b3400000
    mov [rdi+0], rax
    movabs rax, 0x3c0030003f800000
    mov [rdi+8], rax
    movabs rax, 0x387fe00033800000
    mov [rdi+16], rax
    movabs rax, 0x7f812345
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x387fe0003f800000
    mov [rdi+0], rax
    movabs rax, 0x33000000395b27c9
    mov [rdi+8], rax
    movabs rax, 0x477fefff477fe000
    mov [rdi+16], rax
    movabs rax, 0x3c001000387fdfff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x477fe000ba8fefbd
    mov [rdi+0], rax
    movabs rax, 0x477fefffbe1491f1
    mov [rdi+8], rax
    movabs rax, 0xff800000b8aa9d65
    mov [rdi+16], rax
    movabs rax, 0xb63b6f33807fffff
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 2
    vcvtps2ph qword ptr c[rip], xmm2, 2
    vcvtps2ph xmmword ptr a[rip], ymm2, 2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x429ece057fc00001
    mov [rdi+0], rax
    movabs rax, 0x477fefff477fe000
    mov [rdi+8], rax
    movabs rax, 0x7f800000b761dcb2
    mov [rdi+16], rax
    movabs rax, 0x3f8000003c001000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x807fffff477fe000
    mov [rdi+0], rax
    movabs rax, 0x387ff000ff800000
    mov [rdi+8], rax
    movabs rax, 0x3c0030003c003000
    mov [rdi+16], rax
    movabs rax, 0x7f812345bf800000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x7f812345c153e552
    mov [rdi+0], rax
    movabs rax, 0x387fe000b3400000
    mov [rdi+8], rax
    movabs rax, 0x387ff000ba0ba5a1
    mov [rdi+16], rax
    movabs rax, 0x33800000b31c94c8
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 2
    vcvtps2ph qword ptr c[rip], xmm2, 2
    vcvtps2ph xmmword ptr a[rip], ymm2, 2
    call mix
    lea rdi, a[rip]
    movabs rax, 0xff8000003c003000
    mov [rdi+0], rax
    movabs rax, 0xff8000003c001000
    mov [rdi+8], rax
    movabs rax, 0x3c00300033800000
    mov [rdi+16], rax
    movabs rax, 0x387fe000c2cdc52a
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x387fdfff3c5bbb9d
    mov [rdi+0], rax
    movabs rax, 0xb34000003f800000
    mov [rdi+8], rax
    movabs rax, 0x80000000b82201ac
    mov [rdi+16], rax
    movabs rax, 0xbd27e041387ff000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x33000001bee8ea95
    mov [rdi+0], rax
    movabs rax, 0x7f81234535a48ea6
    mov [rdi+8], rax
    movabs rax, 0xbf95c4a133800000
    mov [rdi+16], rax
    movabs rax, 0x7f81234536c66763
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 2
    vcvtps2ph qword ptr c[rip], xmm2, 2
    vcvtps2ph xmmword ptr a[rip], ymm2, 2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x7fc000013ca71e5c
    mov [rdi+0], rax
    movabs rax, 0x387fe000807fffff
    mov [rdi+8], rax
    movabs rax, 0x35e16ea7
    mov [rdi+16], rax
    movabs rax, 0x387fe0003c003000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xbf8000003c003000
    mov [rdi+0], rax
    movabs rax, 0x3c003000bc1a33f6
    mov [rdi+8], rax
    movabs rax, 0x477fe00033000001
    mov [rdi+16], rax
    movabs rax, 0x33000001807fffff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x330000003c001000
    mov [rdi+0], rax
    movabs rax, 0x35bedf85b3400000
    mov [rdi+8], rax
    movabs rax, 0x1ff800000
    mov [rdi+16], rax
    movabs rax, 0x387fc0003f9657c6
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 2
    vcvtps2ph qword ptr c[rip], xmm2, 2
    vcvtps2ph xmmword ptr a[rip], ymm2, 2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x80000000807fffff
    mov [rdi+0], rax
    movabs rax, 0x42c76b473c001000
    mov [rdi+8], rax
    movabs rax, 0x80000000387fe000
    mov [rdi+16], rax
    movabs rax, 0x3543c783387fc000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x3f800000477fe000
    mov [rdi+0], rax
    movabs rax, 0x38000000bde0ae96
    mov [rdi+8], rax
    movabs rax, 0x33800000477fe000
    mov [rdi+16], rax
    movabs rax, 0x7f81234539b18578
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xc1c54669477fefff
    mov [rdi+0], rax
    movabs rax, 0xb3400000ff800000
    mov [rdi+8], rax
    movabs rax, 0x330000003ecc8516
    mov [rdi+16], rax
    movabs rax, 0xc1f78da435d62300
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 2
    vcvtps2ph qword ptr c[rip], xmm2, 2
    vcvtps2ph xmmword ptr a[rip], ymm2, 2
    call mix
    call show
# vcvtps2ph 3
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x36723f27c77ff001
    mov [rdi+0], rax
    movabs rax, 0x3fddcecfff800000
    mov [rdi+8], rax
    movabs rax, 0x387fe000c77ff001
    mov [rdi+16], rax
    movabs rax, 0xb34000003a8fa27c
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xc77ff001387fdfff
    mov [rdi+0], rax
    movabs rax, 0x477ff00080000000
    mov [rdi+8], rax
    movabs rax, 0x380000003cef7d69
    mov [rdi+16], rax
    movabs rax, 0xb3400000c77ff001
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x80000000ffd54321
    mov [rdi+0], rax
    movabs rax, 0x3c0010003c001000
    mov [rdi+8], rax
    movabs rax, 0xb3538c2035ffffff
    mov [rdi+16], rax
    movabs rax, 0xc77ff001c77ff001
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 3
    vcvtps2ph qword ptr c[rip], xmm2, 3
    vcvtps2ph xmmword ptr a[rip], ymm2, 3
    call mix
    lea rdi, a[rip]
    movabs rax, 0x3db520973c001000
    mov [rdi+0], rax
    movabs rax, 0x8000000033000001
    mov [rdi+8], rax
    movabs rax, 0x80000000387ff000
    mov [rdi+16], rax
    movabs rax, 0x33800000387fc000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xffd54321387ff000
    mov [rdi+0], rax
    movabs rax, 0x7f800000387fe000
    mov [rdi+8], rax
    movabs rax, 0x387fe000405a843e
    mov [rdi+16], rax
    movabs rax, 0x477ff000c77ff001
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x33000001477fe000
    mov [rdi+0], rax
    movabs rax, 0xbef422b880000000
    mov [rdi+8], rax
    movabs rax, 0xc29c101300000000
    mov [rdi+16], rax
    movabs rax, 0x7fc0000100000001
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 3
    vcvtps2ph qword ptr c[rip], xmm2, 3
    vcvtps2ph xmmword ptr a[rip], ymm2, 3
    call mix
    lea rdi, a[rip]
    movabs rax, 0x3c001000477ff000
    mov [rdi+0], rax
    movabs rax, 0x3f800000b6c0ec57
    mov [rdi+8], rax
    movabs rax, 0x387fdfff34eabdd2
    mov [rdi+16], rax
    movabs rax, 0x807fffff477fefff
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x363b0e0cff800000
    mov [rdi+0], rax
    movabs rax, 0x387ff000b89c8ae3
    mov [rdi+8], rax
    movabs rax, 0x3fddfa8d477fefff
    mov [rdi+16], rax
    movabs rax, 0x33800000ffd54321
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x34ecea1d00000000
    mov [rdi+0], rax
    movabs rax, 0xc77ff001419945e4
    mov [rdi+8], rax
    movabs rax, 0x3800000033000000
    mov [rdi+16], rax
    movabs rax, 0x80000000ffd54321
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 3
    vcvtps2ph qword ptr c[rip], xmm2, 3
    vcvtps2ph xmmword ptr a[rip], ymm2, 3
    call mix
    lea rdi, a[rip]
    movabs rax, 0xffd54321477ff000
    mov [rdi+0], rax
    movabs rax, 0xc77ff00141316391
    mov [rdi+8], rax
    movabs rax, 0x807fffff477ff000
    mov [rdi+16], rax
    movabs rax, 0x330000013f57f3f6
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xffd5432133000001
    mov [rdi+0], rax
    movabs rax, 0xb91c2aba387fe000
    mov [rdi+8], rax
    movabs rax, 0x387ff000b39c3431
    mov [rdi+16], rax
    movabs rax, 0x387fdfff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xffd543217fc00001
    mov [rdi+0], rax
    movabs rax, 0x338000007f812345
    mov [rdi+8], rax
    movabs rax, 0xb3400000330e5306
    mov [rdi+16], rax
    movabs rax, 0xc1257b77b443c1eb
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 3
    vcvtps2ph qword ptr c[rip], xmm2, 3
    vcvtps2ph xmmword ptr a[rip], ymm2, 3
    call mix
    lea rdi, a[rip]
    movabs rax, 0x477ff0003c003000
    mov [rdi+0], rax
    movabs rax, 0x807fffff00000000
    mov [rdi+8], rax
    movabs rax, 0x7fc00001c77ff001
    mov [rdi+16], rax
    movabs rax, 0x387fdfff358d2fe3
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x477ff00037b2e7a7
    mov [rdi+0], rax
    movabs rax, 0xb340000033800000
    mov [rdi+8], rax
    movabs rax, 0x387ff000477fefff
    mov [rdi+16], rax
    movabs rax, 0x4015d9303f800000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xbb329b2637f67874
    mov [rdi+0], rax
    movabs rax, 0x387fc00080000000
    mov [rdi+8], rax
    movabs rax, 0x387ff00033dae591
    mov [rdi+16], rax
    movabs rax, 0x807fffff807fffff
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 3
    vcvtps2ph qword ptr c[rip], xmm2, 3
    vcvtps2ph xmmword ptr a[rip], ymm2, 3
    call mix
    lea rdi, a[rip]
    movabs rax, 0x477fefff477ff000
    mov [rdi+0], rax
    movabs rax, 0x330000003c001000
    mov [rdi+8], rax
    movabs rax, 0x807fffffbc145a17
    mov [rdi+16], rax
    movabs rax, 0x3fd1df6d38000000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x477fe000c77ff001
    mov [rdi+0], rax
    movabs rax, 0xba8ca2b0ff800000
    mov [rdi+8], rax
    movabs rax, 0x3523d5123c003000
    mov [rdi+16], rax
    movabs rax, 0x1387fc000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x33c77ac900000001
    mov [rdi+0], rax
    movabs rax, 0x3619cf55bf800000
    mov [rdi+8], rax
    movabs rax, 0x34ec1db633800000
    mov [rdi+16], rax
    movabs rax, 0x40b05dfd00000000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 3
    vcvtps2ph qword ptr c[rip], xmm2, 3
    vcvtps2ph xmmword ptr a[rip], ymm2, 3
    call mix
    lea rdi, a[rip]
    movabs rax, 0x3c0030003f800000
    mov [rdi+0], rax
    movabs rax, 0x380000003d64be67
    mov [rdi+8], rax
    movabs rax, 0x330000003c001000
    mov [rdi+16], rax
    movabs rax, 0x477fe000807fffff
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xbf8000003559ace1
    mov [rdi+0], rax
    movabs rax, 0x39ec05bbffd54321
    mov [rdi+8], rax
    movabs rax, 0x3300000000000000
    mov [rdi+16], rax
    movabs rax, 0x477fefffb3400000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x33800000387fdfff
    mov [rdi+0], rax
    movabs rax, 0x80000000
    mov [rdi+8], rax
    movabs rax, 0xff800000b7f30d65
    mov [rdi+16], rax
    movabs rax, 0xb63c3b167f800000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 3
    vcvtps2ph qword ptr c[rip], xmm2, 3
    vcvtps2ph xmmword ptr a[rip], ymm2, 3
    call mix
    call show
# vcvtps2ph 4
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x3c0030003abf81a3
    mov [rdi+0], rax
    movabs rax, 0x3380000033800000
    mov [rdi+8], rax
    movabs rax, 0xffd5432135ffffff
    mov [rdi+16], rax
    movabs rax, 0xc2e89ff3477fe000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x33c078df35ffffff
    mov [rdi+0], rax
    movabs rax, 0x1421d7db3
    mov [rdi+8], rax
    movabs rax, 0x33800000477ff000
    mov [rdi+16], rax
    movabs rax, 0x7fc00001387ff000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x387ff000477ff000
    mov [rdi+0], rax
    movabs rax, 0x3ec435f97f812345
    mov [rdi+8], rax
    movabs rax, 0x13c003000
    mov [rdi+16], rax
    movabs rax, 0x387fdfffc2c66a62
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 4
    vcvtps2ph qword ptr c[rip], xmm2, 4
    vcvtps2ph xmmword ptr a[rip], ymm2, 4
    call mix
    lea rdi, a[rip]
    movabs rax, 0x33000001807fffff
    mov [rdi+0], rax
    movabs rax, 0x477fefff33000000
    mov [rdi+8], rax
    movabs rax, 0xffd54321477ff000
    mov [rdi+16], rax
    movabs rax, 0x477ff000b8d5bc58
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xb82560d03f800000
    mov [rdi+0], rax
    movabs rax, 0xff800000477fefff
    mov [rdi+8], rax
    movabs rax, 0x477fe00038000000
    mov [rdi+16], rax
    movabs rax, 0x7f800000ff800000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x477ff000
    mov [rdi+0], rax
    movabs rax, 0xbf800000387ff000
    mov [rdi+8], rax
    movabs rax, 0x3f2f119e33800000
    mov [rdi+16], rax
    movabs rax, 0x3c001000ff800000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 4
    vcvtps2ph qword ptr c[rip], xmm2, 4
    vcvtps2ph xmmword ptr a[rip], ymm2, 4
    call mix
    lea rdi, a[rip]
    movabs rax, 0x39e1b90c33000000
    mov [rdi+0], rax
    movabs rax, 0x807fffff36839b6a
    mov [rdi+8], rax
    movabs rax, 0xc77ff0014000573d
    mov [rdi+16], rax
    movabs rax, 0x477ff000b827d5f6
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xb340000000000000
    mov [rdi+0], rax
    movabs rax, 0x33000001b3400000
    mov [rdi+8], rax
    movabs rax, 0x3d0ed6ab387fe000
    mov [rdi+16], rax
    movabs rax, 0xb4f15f1133000000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x138000000
    mov [rdi+0], rax
    movabs rax, 0x7f81234535ffffff
    mov [rdi+8], rax
    movabs rax, 0x387ff00033800000
    mov [rdi+16], rax
    movabs rax, 0x477fe000bb738f34
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 4
    vcvtps2ph qword ptr c[rip], xmm2, 4
    vcvtps2ph xmmword ptr a[rip], ymm2, 4
    call mix
    lea rdi, a[rip]
    movabs rax, 0x477fefff33000001
    mov [rdi+0], rax
    movabs rax, 0xffd54321387fe000
    mov [rdi+8], rax
    movabs rax, 0x387fdfff477fefff
    mov [rdi+16], rax
    movabs rax, 0xb506ebda396efcf8
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x35ffffff3adb7777
    mov [rdi+0], rax
    movabs rax, 0xbf800000bfa38b5d
    mov [rdi+8], rax
    movabs rax, 0x340984523b2f85ec
    mov [rdi+16], rax
    movabs rax, 0x3c0030003e62de46
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x387fc0007fc00001
    mov [rdi+0], rax
    movabs rax, 0x36d10661ffd54321
    mov [rdi+8], rax
    movabs rax, 0xbada1fb9387fe000
    mov [rdi+16], rax
    movabs rax, 0x800000003c003000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 4
    vcvtps2ph qword ptr c[rip], xmm2, 4
    vcvtps2ph xmmword ptr a[rip], ymm2, 4
    call mix
    lea rdi, a[rip]
    movabs rax, 0xbfbf8850bbc9dc40
    mov [rdi+0], rax
    movabs rax, 0x477fefff477ff000
    mov [rdi+8], rax
    movabs rax, 0xb6836ce6477ff000
    mov [rdi+16], rax
    movabs rax, 0xc77ff001387fc000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x387fdfff00000001
    mov [rdi+0], rax
    movabs rax, 0xb3400000b3400000
    mov [rdi+8], rax
    movabs rax, 0xbbf5a2ad38000000
    mov [rdi+16], rax
    movabs rax, 0x3e329e80390d2d96
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x7fc000014222888d
    mov [rdi+0], rax
    movabs rax, 0xb5be8761ff800000
    mov [rdi+8], rax
    movabs rax, 0xbf80000080000000
    mov [rdi+16], rax
    movabs rax, 0x477ff000477ff000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 4
    vcvtps2ph qword ptr c[rip], xmm2, 4
    vcvtps2ph xmmword ptr a[rip], ymm2, 4
    call mix
    lea rdi, a[rip]
    movabs rax, 0x3e11053b00000000
    mov [rdi+0], rax
    movabs rax, 0x3f5114e9477ff000
    mov [rdi+8], rax
    movabs rax, 0x387fc0003f800000
    mov [rdi+16], rax
    movabs rax, 0x387fe00033000001
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xb88aa99dbf800000
    mov [rdi+0], rax
    movabs rax, 0xbf8000007f812345
    mov [rdi+8], rax
    movabs rax, 0xb44028c5477fe000
    mov [rdi+16], rax
    movabs rax, 0x3933bbb57f812345
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xb340000033000001
    mov [rdi+0], rax
    movabs rax, 0x33000000387fc000
    mov [rdi+8], rax
    movabs rax, 0x807fffffffd54321
    mov [rdi+16], rax
    movabs rax, 0x387fc00033000001
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 4
    vcvtps2ph qword ptr c[rip], xmm2, 4
    vcvtps2ph xmmword ptr a[rip], ymm2, 4
    call mix
    lea rdi, a[rip]
    movabs rax, 0x3706c9da33000000
    mov [rdi+0], rax
    movabs rax, 0x3c001000477fefff
    mov [rdi+8], rax
    movabs rax, 0x387fe00033800000
    mov [rdi+16], rax
    movabs rax, 0x477ff000b46a06cf
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x477ff00033000000
    mov [rdi+0], rax
    movabs rax, 0xbdb002dbc00d0e59
    mov [rdi+8], rax
    movabs rax, 0x387fe0003f800000
    mov [rdi+16], rax
    movabs rax, 0x33000001387fdfff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xc2e1b4ca7f812345
    mov [rdi+0], rax
    movabs rax, 0x3380000035ffffff
    mov [rdi+8], rax
    movabs rax, 0x387fe00080000000
    mov [rdi+16], rax
    movabs rax, 0x7fc000013c003000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 4
    vcvtps2ph qword ptr c[rip], xmm2, 4
    vcvtps2ph xmmword ptr a[rip], ymm2, 4
    call mix
    call show
    xor edi, edi
    mov eax, 60
    syscall

mix:
    movabs r13, 0x9e3779b97f4a7c15
    mov eax, control[rip]
    add r15, rax
    call fold
    vmovdqu ymmword ptr a[rip], ymm0
    call fold
    vmovdqu ymmword ptr a[rip], ymm1
    call fold
    vmovdqu ymmword ptr a[rip], ymm2
fold:
    lea rdi, a[rip]
    mov ecx, 12
2:  xor r15, [rdi]
    imul r15, r13
    rol r15, 29
    add rdi, 8
    dec ecx
    jnz 2b
    ret

show:
    lea rsi, text[rip]
    mov byte ptr [rsi+16], 10
    mov ecx, 16
2:  mov eax, r15d
    and eax, 15
    cmp al, 10
    sbb edx, edx
    and edx, -39
    lea eax, [rax+rdx+87]
    mov byte ptr [rsi+rcx-1], al
    shr r15, 4
    dec ecx
    jnz 2b
    mov edx, 17
    mov edi, 1
    mov eax, 1
    syscall
    ret

# exit: 0
# vector-bits: 512
.arch armv9.4-a+sve2-sm4+sve2-sha3+sve2-bitperm+f64mm+f32mm+bf16+i8mm+fp16+sve2p1+sve2-aes+sme2p1+b16b16+sme-f16f16+sme-f64f64+sme-i16i64
.text
.global _start
_start:
    mov x0, #0
    ldr x1, =4096
    mov x2, #7
    mov x3, #0x22
    mov x4, #-1
    mov x5, #0
    mov x8, #222
    svc #0
    mov x28, x0
    adr x1, made
    ldr x2, =2560
1:  ldr w3, [x1], #4
    str w3, [x0], #4
    subs x2, x2, #4
    b.ne 1b
    ic ivau, x28
    dsb ish
    isb
    mov w27, #0
    mov x25, #0
next:
    bl seed
    blr x28
    add x28, x28, #20
    bl sum
    add x25, x25, #1
    tst x25, #7
    b.ne next
    bl print
    cmp x25, #128
    b.ne next

    mov x0, #0
    mov x8, #93
    svc #0

made:
    fadda d10, p3, d10, z22.d
    sminv h22, p4, z0.h
    cmplo p9.s, p1/z, z22.s, z27.d
    sxtw z26.d, p1/m, z26.d
    ret
    ext z9.b, {z24.b, z25.b}, #0xd2
    adclb z20.s, z25.s, z17.s
    uqsubr z8.h, p7/m, z8.h, z5.h
    uqshrnb z8.h, z27.s, #0xf
    ret
    insr z12.d, d23
    sqrshlr z24.b, p7/m, z24.b, z24.b
    shsubr z2.s, p6/m, z2.s, z5.s
    uaba z7.d, z0.d, z11.d
    ret
    sqdecd x6, vl8, mul #0x4
    bfmla z17.h, p7/m, z2.h, z22.h
    fmls z2.s, p3/m, z16.s, z6.s
    shrnb z21.b, z24.h, #0x8
    ret
    cntd x4, #0x10, mul #0xe
    fminnm z18.s, p6/m, z18.s, #1.0
    sabdlt z5.h, z26.b, z26.b
    mad z0.h, p0/m, z13.h, z1.h
    ret
    st1q {z17.q}, p0, [z31.d, x11]
    st4h {z13.h - z16.h}, p4, [x10, #0x14, mul vl]
    sadalp z27.h, p4/m, z10.b
    fmax z4.d, p2/m, z4.d, z23.d
    ret
    histseg z1.b, z25.b, z4.b
    brkn p10.b, p0/z, p12.b, p10.b
    revd z3.q, p0/m, z22.q
    uqdech x2, vl8, mul #0x9
    ret
    fneg z3.d, p5/m, z23.d
    flogb z13.s, p4/m, z21.s
    fcmle p15.h, p7/z, z14.h, #0.0
    orrs p0.b, p10/z, p6.b, p11.b
    ret
    ld2d {z18.d, z19.d}, p3/z, [x10]
    fdivr z4.h, p4/m, z4.h, z22.h
    sdot z10.s, z9.b, z6.b[0]
    stnt1h {z4.h}, p0, [x10, #-6, mul vl]
    ret
    rsubhnt z17.h, z5.s, z9.s
    sdivr z0.s, p3/m, z0.s, z0.s
    sm4e z0.s, z0.s, z7.s
    whilelo p1.s, w1, w3
    ret
    aesd z3.b, z3.b, z21.b
    usqadd z22.b, p5/m, z22.b, z15.b
    raddhnb z27.s, z5.d, z25.d
    sqsubr z27.h, p6/m, z27.h, z23.h
    ret
    bfmlslb z5.s, z24.h, z7.h[6]
    fcvtzs z18.s, p7/m, z22.h
    rdvl x2, #0x4
    uqincw z15.s, #0x10
    ret
    smax z2.h, z2.h, #-60
    sri z21.s, z10.s, #0x12
    uadalp z7.s, p6/m, z23.h
    bfmlslt z16.s, z7.h, z21.h
    ret
    addp z4.h, p3/m, z4.h, z19.h
    ld1rsh {z6.d}, p7/z, [x10]
    usubwb z15.h, z3.h, z27.b
    facgt p13.d, p6/z, z26.d, z19.d
    ret
    nor p5.b, p4/z, p0.b, p5.b
    uqsub z6.h, p2/m, z6.h, z8.h
    cdot z13.s, z9.b, z6.b[0], #270
    cmphi p13.b, p3/z, z4.b, #0x57
    ret
    brkpbs p3.b, p15/z, p2.b, p6.b
    asr z9.d, z3.d, #0x30
    histcnt z2.s, p1/z, z24.s, z0.s
    uhsubr z3.h, p2/m, z3.h, z25.h
    ret
    uqdecd z27.d, #0x19, mul #0x5
    ctermne x6, x0
    sqcvtun z15.h, {z16.s, z17.s}
    incp z20.d, p10.d
    ret
    fmaxv h31, p2, z17.h
    compact z27.s, p3, z19.s
    whilehi p3.d, w6, w0
    uxth z24.d, p3/m, z22.d
    ret
    uxtb z10.h, p6/m, z7.h
    saddlt z15.h, z0.b, z13.b
    sxth z25.d, p6/m, z18.d
    uqshlr z23.h, p2/m, z23.h, z5.h
    ret
    cmpls p1.b, p6/z, z3.b, z5.d
    index z1.d, x5, x1
    shrnt z12.h, z11.s, #0xf
    urshlr z15.d, p4/m, z15.d, z5.d
    ret
    ld4w {z16.s - z19.s}, p5/z, [x10, x11, lsl #2]
    fnmla z15.h, p0/m, z23.h, z1.h
    uqincb w5, #0x14, mul #0x2
    fmaxnmv d15, p1, z11.d
    ret
    smlslt z1.s, z17.h, z11.h
    ld3b {z5.b - z7.b}, p7/z, [x10, #0x6, mul vl]
    cmpgt p3.s, p1/z, z1.s, z27.s
    stnt1w {z24.s - z27.s}, pn11, [x10, #-20, mul vl]
    ret
    ld3q {z18.q - z20.q}, p1/z, [x10, #0xf, mul vl]
    whilegt p9.b, x6, x2
    usdot z23.s, z24.b, z8.b
    uzp2 z20.d, z25.d, z6.d
    ret
    asrr z18.b, p3/m, z18.b, z16.b
    uabalb z2.h, z18.b, z8.b
    bsl2n z23.d, z23.d, z0.d, z15.d
    uaddlt z17.s, z15.h, z20.h
    ret
    umaxp z26.h, p0/m, z26.h, z14.h
    aesimc z12.b, z12.b
    ld1w {z8.s, z9.s}, pn9/z, [x10, #-14, mul vl]
    sqshlr z0.h, p6/m, z0.h, z21.h
    ret
    bfmlalb z7.s, z11.h, z7.h[1]
    uzp1 z20.q, z23.q, z11.q
    brkbs p9.b, p2/z, p14.b
    frinti z1.d, p5/m, z15.d
    ret
    smaxqv v3.8h, p4, z3.h
    brkb p12.b, p1/m, p4.b
    fcmla z2.s, p6/m, z9.s, z26.s, #90
    ld1rb {z18.b}, p5/z, [x10, #0x13]
    ret
    urecpe z12.s, p4/m, z24.s
    fclamp z18.h, z12.h, z14.h
    uhsub z18.h, p3/m, z18.h, z17.h
    addhnb z5.h, z5.s, z17.s
    ret
    zipq1 z0.h, z3.h, z9.h
    fmsb z22.h, p1/m, z10.h, z5.h
    splice z3.s, p1, z3.s, z25.s
    faddqv v24.8h, p0, z16.h
    ret
    uaddv d31, p5, z25.d
    neg z27.s, p2/m, z24.s
    ld1rh {z0.h}, p6/z, [x10, #0x44]
    whilewr p7.b, x3, x0
    ret
    bext z16.d, z2.d, z14.d
    brkpas p6.b, p8/z, p7.b, p4.b
    fmaxqv v26.4s, p6, z8.s
    aese z9.b, z9.b, z21.b
    ret
    sqinch z2.h, #0xf, mul #0xf
    fdiv z15.h, p2/m, z15.h, z18.h
    smlalt z2.s, z0.h, z4.h[0]
    fmla z15.d, z13.d, z12.d[1]
    ret
    fmlslt z25.s, z1.h, z11.h
    whilelt p9.s, x2, x2
    st1d {z22.d}, p6, [z31.d, #0xf8]
    brkpb p2.b, p1/z, p14.b, p7.b
    ret
    mls z12.s, p3/m, z11.s, z12.s
    rev p3.s, p5.s
    fminp z18.h, p3/m, z18.h, z3.h
    nors p2.b, p9/z, p9.b, p14.b
    ret
    fmlalb z10.s, z8.h, z20.h
    ld1sb {z0.d}, p6/z, [x10, x11]
    mla z22.h, z2.h, z3.h[2]
    sqincd z1.d, all, mul #0x2
    ret
    uunpklo z5.s, z7.h
    ld1sh {z1.d}, p3/z, [x10, x11, lsl #1]
    bgrp z9.d, z10.d, z22.d
    sel z26.d, p8, z9.d, z15.d
    ret
    abs z5.d, p3/m, z25.d
    uqrshlr z24.h, p7/m, z24.h, z8.h
    saddv d26, p5, z17.h
    fcmgt p0.h, p0/z, z6.h, #0.0
    ret
    revb z17.s, p0/m, z22.s
    whilels {p6.s, p7.s}, x4, x1
    srshl z15.h, p0/m, z15.h, z9.h
    uabdlt z14.d, z1.s, z6.s
    ret
    bdep z23.h, z27.h, z9.h
    cnth x4, #0x1a, mul #0x2
    umin z16.d, z16.d, #0xd2
    sqshrunb z5.b, z7.h, #0x8
    ret
    eor3 z25.d, z25.d, z12.d, z24.d
    ldnt1h {z12.d}, p7/z, [z31.d, x11]
    eortb z17.b, z12.b, z16.b
    whilege p1.d, x5, x0
    ret
    fcmeq p8.s, p5/z, z16.s, #0.0
    dupq z10.b, z13.b[11]
    fnmls z18.s, p2/m, z26.s, z25.s
    revh z21.d, p3/m, z26.d
    ret
    ld4q {z9.q - z12.q}, p3/z, [x10, #-28, mul vl]
    decw x7, vl8, mul #0x9
    fcadd z24.d, p6/m, z24.d, z22.d, #270
    whilehs pn13.b, x4, x5, vlx2
    ret
    psel p3, p3, p2.h[w15, 3]
    tbxq z3.b, z19.b, z14.b
    pfirst p9.b, p10, p9.b
    sqincp x6, p6.s
    ret
    match p15.h, p2/z, z4.h, z15.h
    bfcvtnt z24.h, p5/m, z5.s
    rdsvl x1, #-28
    decp x4, p14.d
    ret
    nmatch p12.h, p5/z, z12.h, z13.h
    sshllb z25.d, z22.s, #0x4
    lastb w5, p0, z25.s
    sqdech z9.h, #0x12, mul #0x5
    ret
    ldnt1sh {z18.d}, p6/z, [z31.d, x11]
    ssubwt z8.h, z17.h, z17.b
    bfcvt z22.h, p4/m, z5.s
    saddwb z5.d, z11.d, z18.s
    ret
    bfclamp z18.h, z4.h, z11.h
    ftmad z20.h, z20.h, z5.h, #0x6
    eorqv v11.4s, p1, z10.s
    sqshrunt z6.b, z25.h, #0x8
    ret
    not z12.b, p2/m, z12.b
    umax z19.h, z19.h, #0xbc
    add z0.b, z0.b, #0xe2
    nand p4.b, p13/z, p5.b, p1.b
    ret
    srhadd z3.d, p0/m, z3.d, z3.d
    ld4b {z1.b - z4.b}, p1/z, [x10, #-12, mul vl]
    sudot z15.s, z22.b, z0.b[3]
    uclamp z16.b, z7.b, z23.b
    ret
    uqinch z15.h, vl16
    umullb z14.d, z8.s, z11.s
    ftssel z21.s, z25.s, z24.s
    udiv z6.s, p4/m, z6.s, z10.s
    ret
    eorv h15, p1, z15.h
    pext {p12.d, p13.d}, pn10[0]
    stnt1b {z22.b, z23.b}, pn13, [x10, #-2, mul vl]
    ld4h {z22.h - z25.h}, p7/z, [x10, x11, lsl #1]
    ret
    smullt z11.s, z18.h, z1.h
    cntp x6, pn12.b, vlx4
    ldnt1d {z20.d, z21.d}, pn14/z, [x10, x11, lsl #3]
    fcmge p9.d, p4/z, z1.d, #0.0
    ret
    fcmne p7.h, p4/z, z16.h, z13.h
    sqxtunb z23.b, z23.h
    rshrnt z21.s, z6.d, #0x16
    ssublbt z23.s, z22.h, z8.h
    ret
    uminqv v24.8h, p4, z16.h
    addpl x3, x3, #0x15
    decd x6, #0x1b, mul #0x2
    uabdlb z18.s, z20.h, z1.h
    ret
    addqv v20.8h, p3, z2.h
    tblq z11.d, {z4.d}, z0.d
    sunpkhi z26.d, z9.s
    sqadd z6.h, p7/m, z6.h, z21.h
    ret
    fcvtx z12.s, p1/m, z4.d
    umlslb z24.s, z12.h, z4.h[6]
    fsqrt z5.s, p5/m, z22.s
    urshr z3.s, p0/m, z3.s, #0x1c
    ret
    ld1rob {z0.b}, p5/z, [x10, #-256]
    cntw x6, #0x14, mul #0xc
    uqincp w4, p9.b
    extq z15.b, z15.b, z19.b, #0xb
    ret
    umaxv s1, p6, z17.s
    fscale z10.d, p0/m, z10.d, z3.d
    usubwt z13.h, z11.h, z16.b
    frecpe z13.s, z16.s
    ret
    sshllt z4.h, z20.b, #0x1
    sminqv v15.8h, p0, z16.h
    bfmmla z19.s, z26.h, z20.h
    fabs z6.s, p5/m, z15.s
    ret
    fcvtnt z3.s, p5/m, z26.d
    sqdmlslt z18.s, z1.h, z17.h
    orns p0.b, p1/z, p2.b, p9.b
    st3d {z3.d - z5.d}, p3, [x10, x11, lsl #3]
    ret
    sbclb z14.s, z10.s, z24.s
    st4w {z12.s - z15.s}, p1, [x10, #-8, mul vl]
    eors p9.b, p15/z, p8.b, p14.b
    srshlr z13.d, p6/m, z13.d, z6.d
    ret
    eor z19.b, p3/m, z19.b, z18.b
    fadd z14.d, p3/m, z14.d, #1.0
    frintx z7.s, p6/m, z16.s
    sunpklo z1.d, z5.s
    ret
    lsl z12.h, p5/m, z12.h, z18.h
    revw z14.d, p4/m, z23.d
    cnot z6.b, p7/m, z17.b
    dupm z5.b, #0xaa
    ret
    saddwt z18.s, z20.s, z19.h
    sabd z26.d, p3/m, z26.d, z26.d
    clz z16.d, p2/m, z23.d
    ldnt1sb {z26.d}, p7/z, [z31.d, x11]
    ret
    usmmla z2.s, z20.b, z0.b
    sqshrnt z3.h, z14.s, #0xa
    st1h {z13.d}, p7, [x10, #-2, mul vl]
    rax1 z4.d, z7.d, z12.d
    ret
    fabd z19.s, p6/m, z19.s, z1.s
    cmphs p9.b, p7/z, z18.b, z20.d
    saba z17.s, z24.s, z5.s
    saddlbt z5.d, z18.s, z6.s
    ret
    ld1rqb {z22.b}, p7/z, [x10]
    sqrdmlah z27.h, z6.h, z13.h
    sqdmulh z12.h, z2.h, z6.h[6]
    sbclt z3.d, z3.d, z23.d
    ret
    addsvl x7, x5, #0x19
    fnmad z3.d, p1/m, z7.d, z2.d
    adclt z24.d, z13.d, z6.d
    ursra z6.s, z16.s, #0x1a
    ret
    umullt z13.h, z19.b, z23.b
    usra z2.b, z24.b, #0x4
    fmaxp z17.d, p6/m, z17.d, z13.d
    bfminnm z5.h, p3/m, z5.h, z6.h
    ret
    andv s14, p2, z10.s
    sqdecp z9.h, p0.h
    sqcadd z27.b, z27.b, z25.b, #270
    cmpge p3.h, p0/z, z23.h, z10.h
    ret
    rshrnb z2.s, z5.d, #0x18
    smullb z7.d, z10.s, z13.s[2]
    bfmaxnm z7.h, p7/m, z7.h, z3.h
    asrd z27.h, p0/m, z27.h, #0x9
    ret
    orr z8.h, p3/m, z8.h, z9.h
    sqshlu z12.s, p3/m, z12.s, #0x1
    st2d {z23.d, z24.d}, p7, [x10]
    udot z22.d, z0.h, z12.h
    ret
    bfadd z10.h, p7/m, z10.h, z0.h
    cmple p3.s, p3/z, z12.s, #-1
    uaddwt z12.d, z1.d, z6.s
    dech x6, vl3, mul #0xc
    ret
    cnt z1.h, p3/m, z23.h
    sqdecw x0, w0, #0x1b, mul #0x2
    lsrr z14.h, p3/m, z14.h, z25.h
    sqxtnt z10.s, z18.d
    ret
    rbit z2.s, p5/m, z27.s
    ld1rsw {z6.d}, p3/z, [x10, #0x6c]
    sm4ekey z6.s, z22.s, z17.s
    sabalt z18.s, z17.h, z3.h
    ret
    sqxtunt z27.h, z27.s
    ssubwb z16.d, z16.d, z5.s
    pmul z14.b, z14.b, z17.b
    incb x3, #0x13
    ret
    frintz z18.d, p0/m, z3.d
    usublb z0.d, z14.s, z15.s
    nbsl z0.d, z0.d, z12.d, z3.d
    sqdmlalt z18.d, z9.s, z12.s
    ret
    uqxtnb z14.h, z21.s
    raddhnt z3.s, z17.d, z7.d
    st2q {z23.q, z24.q}, p3, [x10, x11, lsl #4]
    mul z23.s, z23.s, #0x6c
    ret
    ld3w {z4.s - z6.s}, p4/z, [x10, x11, lsl #2]
    st1b {z20.d}, p2, [z31.d, #0x1b]
    umaxqv v29.8h, p1, z17.h
    cntb x1, #0x17, mul #0x3
    ret
    sqxtnb z21.b, z2.h
    fminqv v31.2d, p2, z16.d
    fcvtlt z2.d, p2/m, z22.s
    andqv v0.8h, p3, z22.h
    ret
    fcmuo p1.s, p3/z, z13.s, z23.s
    fmul z1.h, p5/m, z1.h, #2.0
    fdot z17.s, z7.h, z11.h
    urshl z11.h, p1/m, z11.h, z1.h
    ret
    fcmlt p2.d, p5/z, z7.d, #0.0
    fcvtzu z24.s, p5/m, z27.s
    st4q {z23.q - z26.q}, p0, [x10, #-4, mul vl]
    tbl z22.b, {z22.b, z23.b}, z24.b
    ret
    sqabs z0.d, p6/m, z11.d
    uminp z2.s, p4/m, z2.s, z0.s
    fmad z16.d, p6/m, z2.d, z19.d
    ld1rqw {z12.s}, p2/z, [x10, #-48]
    ret
    bfmlalt z13.s, z5.h, z11.h
    orqv v21.8h, p1, z12.h
    uaddlb z19.s, z13.h, z4.h
    sqdecb x3, w3, #0x17, mul #0x4
    ret
    fmmla z23.s, z3.s, z8.s
    frintm z15.s, p4/m, z7.s
    fexpa z17.h, z20.h
    umulh z2.s, z11.s, z23.s
    ret
    frsqrte z17.h, z13.h
    sqneg z17.d, p1/m, z27.d
    zipq2 z9.h, z10.h, z24.h
    ld1q {z5.q}, p2/z, [z31.d, x11]
    ret
    ucvtf z22.h, p1/m, z1.d
    fsubr z27.s, p1/m, z27.s, z23.s
    nots p15.b, p10/z, p13.b
    smin z23.h, z23.h, #-47
    ret
    ldnt1sw {z18.d}, p2/z, [z31.d, x11]
    bic z12.d, z25.d, z0.d
    uqshrnt z26.b, z4.h, #0x5
    fmaxnmqv v16.4s, p7, z10.s
    ret
    bfmls z7.h, z15.h, z5.h[3]
    stnt1d {z8.d, z9.d}, pn15, [x10, #-2, mul vl]
    smlalb z26.d, z2.s, z16.s
    uqdecw x0, #0x16
    ret
    bfmax z1.h, p6/m, z1.h, z13.h
    fmulx z26.s, p6/m, z26.s, z24.s
    ushllb z25.h, z0.b, #0x2
    sub z23.d, z18.d, z24.d
    ret
    addspl x4, x2, #-16
    and z27.h, z27.h, #0xffc7
    sqrshl z9.s, p7/m, z9.s, z12.s
    frecps z26.s, z18.s, z25.s
    ret
    ld2b {z3.b, z4.b}, p0/z, [x10, x11]
    lsr z5.h, p3/m, z5.h, z3.d
    eorbt z18.b, z5.b, z23.b
    smaxv b12, p2, z2.b
    ret
    ldnt1w {z24.s - z27.s}, pn8/z, [x10, x11, lsl #2]
    st4b {z19.b - z22.b}, p0, [x10, x11]
    st4d {z11.d - z14.d}, p0, [x10, x11, lsl #3]
    ld2w {z0.s, z1.s}, p6/z, [x10, x11, lsl #2]
    ret
    brka p15.b, p9/z, p11.b
    bsl1n z1.d, z1.d, z8.d, z1.d
    ld1d {z15.q}, p0/z, [x10, x11, lsl #3]
    fnmsb z24.h, p7/m, z0.h, z13.h
    ret
    ld3h {z22.h - z24.h}, p5/z, [x10, x11, lsl #1]
    uxtw z2.d, p6/m, z4.d
    punpkhi p15.h, p5.b
    cmla z23.h, z11.h, z6.h[2], #270
    ret
    uminv s10, p1, z15.s
    sqincb x0, vl32, mul #0x7
    brkns p12.b, p2/z, p8.b, p12.b
    uaddwb z12.d, z13.d, z1.s
    ret
    ld1roh {z21.h}, p1/z, [x10, #0x60]
    msb z12.b, p7/m, z14.b, z2.b
    pmullb z21.h, z6.b, z2.b
    ld2q {z25.q, z26.q}, p7/z, [x10]
    ret
    pnext p10.b, p1, p10.b
    srshr z18.b, p3/m, z18.b, #0x3
    urhadd z18.s, p2/m, z18.s, z8.s
    brkpa p13.b, p8/z, p11.b, p10.b
    ret
    ssra z20.s, z3.s, #0x18
    cmplt p12.h, p0/z, z19.h, z7.d
    st2w {z0.s, z1.s}, p0, [x10, x11, lsl #2]
    clasta w0, p1, w0, z15.b
    ret
    bfsub z10.h, z20.h, z26.h
    uqdecp z2.d, p4.d
    sabalb z3.s, z6.h, z22.h
    facge p12.h, p5/z, z24.h, z0.h
    ret
    punpklo p9.h, p2.b
    sqrdmlsh z21.h, z15.h, z21.h
    fminnmp z0.d, p4/m, z0.d, z3.d
    uzpq2 z5.h, z7.h, z11.h
    ret
    frecpx z3.d, p7/m, z4.d
    cmpne p14.s, p6/z, z3.s, z16.d
    uabd z14.h, p2/m, z14.h, z27.h
    frintp z24.h, p6/m, z2.h
    ret
    sqcvtn z24.h, {z24.s, z25.s}
    ld1b {z22.d}, p6/z, [x10, #-6, mul vl]
    uqcvtn z17.h, {z4.s, z5.s}
    st3h {z23.h - z25.h}, p6, [x10, x11, lsl #1]
    ret
    ldnt1b {z12.b, z13.b}, pn15/z, [x10, #-16, mul vl]
    srsra z8.b, z6.b, #0x6
    st2b {z1.b, z2.b}, p3, [x10, x11]
    bsl z17.d, z17.d, z18.d, z14.d
    ret
    uqshl z8.b, p4/m, z8.b, #0x3
    scvtf z2.s, p1/m, z3.s
    fminnmqv v10.8h, p1, z21.h
    uhadd z20.d, p2/m, z20.d, z4.d
    ret
    usublt z12.d, z22.s, z22.s
    ssublt z6.h, z24.b, z17.b
    fminnmv s7, p7, z10.s
    fsub z9.h, p7/m, z9.h, #0.5
    ret
    umlslt z6.h, z6.b, z23.b
    rsubhnb z0.h, z20.s, z6.s
    lslr z12.s, p1/m, z12.s, z18.s
    nands p12.b, p6/z, p11.b, p10.b
    ret
    faddp z26.s, p3/m, z26.s, z26.s
    sminp z17.b, p1/m, z17.b, z8.b
    ld1h {z0.h - z3.h}, pn12/z, [x10, #0x14, mul vl]
    udivr z26.d, p6/m, z26.d, z20.d
    ret
    addvl x4, x1, #0xc
    subhnt z27.h, z12.s, z11.s
    cmpeq p4.s, p4/z, z27.s, z6.d
    uabalt z5.d, z3.s, z21.s
    ret
    st1w {z10.s}, p0, [x10]
    shsub z2.b, p5/m, z2.b, z13.b
    sqsub z1.s, z1.s, #0x53
    sqshl z8.h, p3/m, z8.h, z11.h
    ret
    faddv s10, p4, z1.s
    bcax z11.d, z11.d, z2.d, z14.d
    movs p6.b, p9/z, p10.b
    bfmin z4.h, p6/m, z4.h, z14.h
    ret
    brkas p10.b, p8/z, p7.b
    fmlalt z27.s, z6.h, z5.h[0]
    incd x6, vl128, mul #0x4
    uqdecb x5, vl2, mul #0x5
    ret
    ushllt z8.s, z5.h, #0x9
    smlslb z20.h, z7.b, z6.b
    ummla z9.s, z24.b, z18.b
    trn1 z11.h, z10.h, z6.h
    ret
    whilele pn11.s, x6, x2, vlx2
    ld3d {z22.d - z24.d}, p0/z, [x10, #-6, mul vl]
    st3q {z0.q - z2.q}, p1, [x10, #0x6, mul vl]
    ctermeq w3, w3
    ret
    fmaxnm z12.s, p5/m, z12.s, z2.s
    ftsmul z17.d, z3.d, z2.d
    sclamp z9.s, z13.s, z23.s
    smmla z17.s, z1.b, z9.b
    ret
    sqdmlalb z1.s, z27.h, z2.h[3]
    fminv s2, p1, z10.s
    bfdot z1.s, z17.h, z7.h[3]
    ld1rqh {z23.h}, p5/z, [x10, #-64]
    ret
    zip2 z5.h, z1.h, z22.h
    frsqrts z12.h, z1.h, z1.h
    uqxtnt z2.b, z5.h
    zip1 p14.s, p15.s, p1.s
    ret
    fmov z10.h, p14/m, #18.00000000
    saddlb z21.h, z27.b, z1.b
    st3b {z3.b - z5.b}, p2, [x10, x11]
    uqadd z22.s, p4/m, z22.s, z7.s
    ret
    ld1rd {z12.d}, p5/z, [x10, #0x1b8]
    ssubltb z13.h, z15.b, z6.b
    cls z19.b, p5/m, z12.b
    orn p5.b, p8/z, p3.b, p1.b
    ret
    uunpkhi z25.s, z26.h
    sqdmlalbt z13.s, z6.h, z16.h
    sqdmlslbt z17.h, z2.b, z19.b
    ld1rod {z12.d}, p7/z, [x10]
    ret
    frinta z4.d, p0/m, z24.d
    ld2h {z6.h, z7.h}, p2/z, [x10, #0x6, mul vl]
    ld1row {z20.s}, p0/z, [x10, x11, lsl #2]
    smulh z17.s, z23.s, z12.s
    ret
    uzpq1 z24.h, z21.h, z27.h
    orv s27, p2, z24.s
    ld4d {z19.d - z22.d}, p5/z, [x10, x11, lsl #3]
    uqincd x7, #0x17
    ret
    decb x4, #0x12
    suqadd z18.d, p5/m, z18.d, z5.d
    subhnb z2.b, z18.h, z9.h
    frintn z24.d, p2/m, z3.d
    ret
    pfalse p11.b
    ptest p5, p3.b
    addhnt z14.b, z25.h, z10.h
    sqshrnb z22.s, z12.d, #0x11
    ret
    umlalt z24.h, z10.b, z25.b
    st2h {z0.h, z1.h}, p6, [x10, x11, lsl #1]
    sqdmullb z14.d, z2.s, z23.s
    cadd z1.s, z1.s, z13.s, #90
    ret
    smaxp z15.b, p3/m, z15.b, z25.b
    ld1rw {z4.s}, p7/z, [x10, #0x78]
    lasta s9, p3, z1.s
    aesmc z14.b, z14.b
    ret
    fcvtxnt z2.s, p2/m, z8.d
    sqrdcmlah z20.d, z8.d, z22.d, #0
    bics p12.b, p1/z, p1.b, p6.b
    fmaxnmp z25.s, p1/m, z25.s, z26.s
    ret
    ld1rsb {z0.d}, p4/z, [x10, #0x30]
    tbx z6.b, z3.b, z27.b
    xar z24.b, z24.b, z21.b, #0x4
    st3w {z20.s - z22.s}, p4, [x10, x11, lsl #2]
    ret

// Fills the registers from `data`, a vector further on each of 16 times.
seed:
    and x0, x25, #15
    ldr x16, =data
    add x16, x16, x0, lsl #6
    ldr x17, =flags
    and x0, x25, #1
    add x17, x17, x0, lsl #7
    ldr p0, [x17, #0, mul vl]
    ldr p1, [x17, #1, mul vl]
    ldr p2, [x17, #2, mul vl]
    ldr p3, [x17, #3, mul vl]
    ldr p4, [x17, #4, mul vl]
    ldr p5, [x17, #5, mul vl]
    ldr p6, [x17, #6, mul vl]
    ldr p7, [x17, #7, mul vl]
    ldr p8, [x17, #8, mul vl]
    ldr p9, [x17, #9, mul vl]
    ldr p10, [x17, #10, mul vl]
    ldr p11, [x17, #11, mul vl]
    ldr p12, [x17, #12, mul vl]
    ldr p13, [x17, #13, mul vl]
    ldr p14, [x17, #14, mul vl]
    ldr p15, [x17, #15, mul vl]
    ldr z0, [x16, #0, mul vl]
    ldr z1, [x16, #1, mul vl]
    ldr z2, [x16, #2, mul vl]
    ldr z3, [x16, #3, mul vl]
    ldr z4, [x16, #4, mul vl]
    ldr z5, [x16, #5, mul vl]
    ldr z6, [x16, #6, mul vl]
    ldr z7, [x16, #7, mul vl]
    ldr z8, [x16, #8, mul vl]
    ldr z9, [x16, #9, mul vl]
    ldr z10, [x16, #10, mul vl]
    ldr z11, [x16, #11, mul vl]
    ldr z12, [x16, #12, mul vl]
    ldr z13, [x16, #13, mul vl]
    ldr z14, [x16, #14, mul vl]
    ldr z15, [x16, #15, mul vl]
    ldr z16, [x16, #16, mul vl]
    ldr z17, [x16, #17, mul vl]
    ldr z18, [x16, #18, mul vl]
    ldr z19, [x16, #19, mul vl]
    ldr z20, [x16, #20, mul vl]
    ldr z21, [x16, #21, mul vl]
    ldr z22, [x16, #22, mul vl]
    ldr z23, [x16, #23, mul vl]
    ldr z24, [x16, #24, mul vl]
    ldr z25, [x16, #25, mul vl]
    ldr z26, [x16, #26, mul vl]
    ldr z27, [x16, #27, mul vl]
    ldr x10, =buffer + 2048
    mov x11, #5
    mov x12, #24
    index z31.d, x10, x12
    ldp x0, x1, [x16]
    ldp x2, x3, [x16, #40]
    ldp x4, x5, [x16, #96]
    ldp x6, x7, [x16, #240]
    mov w8, #3
    mov w9, #14
    msr nzcv, x6
    msr fpsr, xzr
    ret

// Adds the registers, and the memory a store may change, to the checksum in x27.
sum:
    mrs x20, nzcv
    mrs x21, fpsr
    ldr x16, =saved
    stp x0, x1, [x16], #16
    stp x2, x3, [x16], #16
    stp x4, x5, [x16], #16
    stp x6, x7, [x16], #16
    stp x20, x21, [x16], #16
    str z0, [x16, #0, mul vl]
    str z1, [x16, #1, mul vl]
    str z2, [x16, #2, mul vl]
    str z3, [x16, #3, mul vl]
    str z4, [x16, #4, mul vl]
    str z5, [x16, #5, mul vl]
    str z6, [x16, #6, mul vl]
    str z7, [x16, #7, mul vl]
    str z8, [x16, #8, mul vl]
    str z9, [x16, #9, mul vl]
    str z10, [x16, #10, mul vl]
    str z11, [x16, #11, mul vl]
    str z12, [x16, #12, mul vl]
    str z13, [x16, #13, mul vl]
    str z14, [x16, #14, mul vl]
    str z15, [x16, #15, mul vl]
    str z16, [x16, #16, mul vl]
    str z17, [x16, #17, mul vl]
    str z18, [x16, #18, mul vl]
    str z19, [x16, #19, mul vl]
    str z20, [x16, #20, mul vl]
    str z21, [x16, #21, mul vl]
    str z22, [x16, #22, mul vl]
    str z23, [x16, #23, mul vl]
    str z24, [x16, #24, mul vl]
    str z25, [x16, #25, mul vl]
    str z26, [x16, #26, mul vl]
    str z27, [x16, #27, mul vl]
    add x16, x16, #896
    add x16, x16, #896
    str p0, [x16, #0, mul vl]
    str p1, [x16, #1, mul vl]
    str p2, [x16, #2, mul vl]
    str p3, [x16, #3, mul vl]
    str p4, [x16, #4, mul vl]
    str p5, [x16, #5, mul vl]
    str p6, [x16, #6, mul vl]
    str p7, [x16, #7, mul vl]
    str p8, [x16, #8, mul vl]
    str p9, [x16, #9, mul vl]
    str p10, [x16, #10, mul vl]
    str p11, [x16, #11, mul vl]
    str p12, [x16, #12, mul vl]
    str p13, [x16, #13, mul vl]
    str p14, [x16, #14, mul vl]
    str p15, [x16, #15, mul vl]
    ldr x16, =saved
    ldr x17, =saved + 2000
2:  ldr x18, [x16], #8
    crc32x w27, w27, x18
    cmp x16, x17
    b.ne 2b
    ldr x16, =buffer
    ldr x17, =buffer + 4096
3:  ldr x18, [x16], #8
    crc32x w27, w27, x18
    cmp x16, x17
    b.ne 3b
    ret

// Prints the checksum in hex.
print:
    ldr x16, =saved
    mov w17, #28
4:  lsr w18, w27, w17
    and w18, w18, #15
    cmp w18, #10
    add w19, w18, #48
    add w18, w18, #87
    csel w18, w19, w18, lo
    strb w18, [x16], #1
    subs w17, w17, #4
    b.pl 4b
    mov w18, #10
    strb w18, [x16]
    mov x0, #1
    ldr x1, =saved
    mov x2, #9
    mov x8, #64
    svc #0
    ret
    .ltorg

    .data
    .balign 64
buffer:
    .quad 0xf819632227111a9e, 0x4ad3644a5c3cc0ec, 0x324f3aa43eb94123, 0xd19f130ab92710bb
    .quad 0xcc2c77e0596cf30e, 0x1345f3883e0ccba9, 0x436e6e71b99aeaa7, 0xb3e1512d5bd4c58e
    .quad 0xd31f5f5c7350dbbf, 0x656d2c49d74b7123, 0xe9c8a798ba0f887, 0x219b2bfdd099def7
    .quad 0x4d6786ea4d12c769, 0xab089dfacbd808e7, 0x456f17cf971c8c27, 0xaeeab8e9518f4d5c
    .quad 0xc42527b72fd1d694, 0x37486b70409ccd8e, 0xf3dcaacae2fca617, 0x343d1d58b36d287f
    .quad 0x9791dcdd932ba53a, 0x1b32441e56338db5, 0x542b2d9e5105258e, 0xdb2f7575b07ebd35
    .quad 0xff5abc5830ad43b8, 0x6950e2c003a28095, 0x14f0f05a196cf991, 0xdbb4e2c0fd776f5f
    .quad 0x9918c3636d24fbe6, 0xdf0dde90aea41df, 0x91a8e0aa876d6af4, 0xe27d948977af7e4c
    .quad 0x8403a3c7ab94b290, 0xf20c72e363264170, 0xa1ac1eb8f70fcaf2, 0x748d901bd7e749cf
    .quad 0xde6e1bd8efcee1b1, 0x840e3052e37581d, 0xfdd230d1ed1a96fe, 0x7b438e919ea0b30f
    .quad 0x9992ae5a61ebc1ca, 0xc01adbd0a77f75f8, 0xd91490481aab3521, 0xe836c75f44c4ea94
    .quad 0xdf0b3b4a4e4e2247, 0xa65c172dca7b11b5, 0xba8b5c13a217dc61, 0x605ad5aa343793f
    .quad 0xd790ea87252430b, 0x5c782abfbdc2b267, 0xfa400223fc429db4, 0x78650bbae6c5ab19
    .quad 0x6fa14885db03555, 0x5210031b82535a, 0x20455464f125e5d3, 0xf0362029f8610bec
    .quad 0x32b0392e6aaf9855, 0x335beaf95f6de201, 0x79dff846eecc6df8, 0xccec59933966c420
    .quad 0x95b0ac241281beb1, 0x7cee4e6a79948aa7, 0x28ab7da1622ef254, 0x1106afb589ece4f1
    .quad 0xed82ad04361e4d50, 0xc8932ee21ca8f743, 0x94b37ff6fd3ac481, 0xac5b4baa9e716f0d
    .quad 0x115364baa0686fa1, 0x498bbd9498a3d317, 0x81a2cb7376e1d3bb, 0xedac507e091d2c11
    .quad 0xb3281dffbe40ea2e, 0x699a10a25eb0938a, 0x737b1648b12ccfa8, 0x1ca51b574213eb80
    .quad 0x6e951e50c21e91e6, 0x5bfa39cd3ad1d86e, 0xfc57e655fc4de4de, 0xac76d313f3f72efe
    .quad 0x9aa63608f800e5fb, 0xecf31c8c03b4efe6, 0xd55fc8c299970345, 0x476939a42d55bd32
    .quad 0x4f894ec05bf27989, 0xb68d6f4f41820eab, 0xf6da4d9788981dc3, 0xda87ebeb38d21bab
    .quad 0x4de628ad520e124c, 0xadc91aa0f36b0b1b, 0x5814ce6c415f086e, 0x264bd8200993e1e8
    .quad 0x2badf5590ae717ab, 0x174eae892478a364, 0x6e55a80506fd2b7e, 0x6dcb774e7da48b6f
    .quad 0x83b9f355ccafce5b, 0x2f9db29512498d35, 0x688eadd5ec80ec24, 0xdae0a4afa9429c3a
    .quad 0xf1c343056ce2e19, 0x8e728e0c5c8eadc, 0xc8bc5574bb1044d7, 0x5a8012d900aad656
    .quad 0x509641dea56864f9, 0xcb0a4cc5048a110b, 0x1302abef400ed4c5, 0xc26920e6971b2de1
    .quad 0xc7b17b45e7b6ae, 0x2b403a7eec4fe9bb, 0x2ff37173c7acd51f, 0xc8b1367f7eb38c71
    .quad 0x953c743958e050f6, 0xd83a93d11d1f6f8b, 0xced62f32c0519789, 0x14ec6a7be8f5636f
    .quad 0x840e9e8b327d28d4, 0x77bef52d106d0fe8, 0x942d7723ac2b5098, 0xfb1bf445a46bc926
    .quad 0x73e2d1f7008f57b2, 0x20cfbf41f8ad0cdc, 0x491b0dc61d2fd279, 0x3c6489cd91c57503
    .quad 0x47f5b6e981298e55, 0x7e358635d0ab591a, 0x9af908c583d0dc4d, 0x62da83a7ae33ef65
    .quad 0xc1ca79b610d8747f, 0xf12360bf3cb18fc0, 0x376d396cf6cccd8b, 0x19023713bab90473
    .quad 0xd81adf8d8a7d6c6f, 0x1e688fd6da857109, 0x6bba778ce7da6e11, 0xaec45b0cec4effad
    .quad 0x3cb0ec0f1139938a, 0xb2fe4b0a50563c47, 0x432e37ac06cc41f3, 0xe19fb9a1ba8ac0e0
    .quad 0xe85b23669d0788df, 0x7914d3a48c91f85, 0xd1c76821f33a25e7, 0xedf4cb1c40f26975
    .quad 0xe78d91e6cadef187, 0x3a155e0fcd6fa5b7, 0xd7141d419e6d2291, 0x41d41d7cac8def17
    .quad 0x69b564faa898e45e, 0x897e6541d09a5c09, 0x309da5b7fe262dae, 0xb74b485b70d13c7
    .quad 0x3f3ddf6ea2fbb6f8, 0x73a2dd8ef23a6d72, 0x19d48afba81035bf, 0xfceb8c6a96e4ab75
    .quad 0xc4a4645048a48b38, 0x35aba5ad6dacb29e, 0xc2673c3a7dd3d730, 0x61a4b8255dddf655
    .quad 0xed77167b690895e, 0xa3c96fba4775660, 0xedf89df485135f8b, 0x519e57940620acbd
    .quad 0x1b018ceb10580fc0, 0x35f4468eb137a41c, 0x2a801b9593ff3de7, 0x273be2df677a3767
    .quad 0xcc0d9420086e8645, 0xfd14421baa696149, 0xb62cf8e9f1e57c50, 0xcd3a8795ecfc483a
    .quad 0x2cc4e334ddc0d8d9, 0x15912651abfde7a6, 0xb6491f5c42d4c427, 0xbfc72fcbe359871
    .quad 0x7932bb15fb513e99, 0x9f04091b4d5d3dff, 0x98b99f76a47bb067, 0x9111bece55007d4e
    .quad 0x2c660371be3b37bf, 0xfe720e8b89ab33a8, 0xf8e623fe4cd6fa9d, 0xdd89e4a3e2332308
    .quad 0x33d4eeb0ba4e6e81, 0xdd8631f410d4ed52, 0xc6004a871361c004, 0x6d21dd60d8694ca
    .quad 0xe20d128e8a787fb6, 0x371bc837fdff48db, 0x3dc60ab3855cf74d, 0xda1736959d73b2b0
    .quad 0x3b264ba780bf7408, 0x79574218a694e3ca, 0x2634042a9e5dfa1e, 0x2220043eff0d12ea
    .quad 0x7d47b8b064354bdf, 0x1041f076c6698281, 0x3500609b06b2b8cb, 0x4b5b68d3e282799e
    .quad 0xb89d454804d0e237, 0x85a1374d3c262154, 0xe05b210918264966, 0xf293d756c17207ae
    .quad 0x7106240b746cb074, 0xac4253b76f04020e, 0x99275eac0a72248e, 0x6cab956606b5b2ab
    .quad 0x24791c0d680425c4, 0xf8af3dd7c7691291, 0xe3f1122488b48cf1, 0xaab5e85ac3ddfb01
    .quad 0xf89a296f1d9c8294, 0xde4917e8eec6b718, 0x6ab4be43df4812c1, 0x78b517653799cf38
    .quad 0x45c512b681552e21, 0x2f69f722154917f6, 0x7b78561f72c869a6, 0x64936417f2cccb41
    .quad 0x31c87a739b3a39a7, 0x9674e80441eeab0e, 0x69e9b50999c3204, 0xfa163a1f3c0e26c8
    .quad 0xfd6fe70ff3a9c75d, 0x2a232f57b5a2e635, 0x444b3ba0deed2519, 0xa1d558a414d48d2c
    .quad 0xb6f4552af1448b98, 0x5d22e1ed75c189ce, 0xd12dffb36102932b, 0xdf6b35acd851bbce
    .quad 0x6d1d52544d1c9f4c, 0x83a7da14d110c288, 0x74c6eb7ae7ee1d17, 0x92a8526bc2688601
    .quad 0xa666bfa8aadb2e5a, 0xda2c6415b0a240c3, 0xcd612062a32c0c91, 0x7b469e7a41b653af
    .quad 0xe20f10b75c708116, 0x4abf05891f70a2d3, 0x9832ab37ceaccaf4, 0xb4da0b4ec22756b8
    .quad 0xb4e405aaf488afd4, 0xd9b78d86ed8e7eb5, 0x2ecd5eb97755b09b, 0xd2d05764583ffa13
    .quad 0x654e9546d5b9dce0, 0x87dae778663e8965, 0x66f82b0210a0a5f, 0xeab39c848231e36e
    .quad 0xca7771f685663368, 0x61da7a4844bb862c, 0x8038916da600ae7d, 0xe0b5cab6288031f4
    .quad 0x1afde336cc1ea13c, 0x8060f406b1b7742c, 0x432f1e1ee7c3e2ed, 0x729c04479f288042
    .quad 0xb63ad517f151567d, 0x35e893966065d6f6, 0xc4548bdede71c064, 0xca8fed4f703bf553
    .quad 0x11ec2230c6e1d5ff, 0x460753042340dc36, 0xa92cd81c4fe89fad, 0x5e0783add8aa6636
    .quad 0xc8964b95845779f0, 0xb5db0b57422e7947, 0xbf2df1cb51cad2cc, 0x91762d8797a08fbd
    .quad 0x849977e224120230, 0x4702d13cfd3d8b9, 0xc35e8cc5b051f50b, 0x74403c902aaf1d8d
    .quad 0xf6045c9dca75c379, 0x12c1ff76c776bac3, 0x93ef498ef0ab8953, 0x3934f9d7761e4909
    .quad 0x2fa9b20626722a9c, 0xe998e2d2572a363e, 0xb68bc489d0e30a2, 0x563317944ec55e51
    .quad 0xfe815a985e4e2004, 0xf7e745e9377e1084, 0xf0d8204aeb172afc, 0x8e2bc99bb43f6216
    .quad 0x64d1e929b591c43, 0xef84253081a8fa45, 0xc85a12c8b06a81fa, 0x7156d3d298a52870
    .quad 0xf2ad9ebf746a4b83, 0x87b5988602c83f37, 0xce81c75042eb429e, 0x11183fc2f3e1a9db
    .quad 0xb17b0ad55378e7d6, 0xd610e3df0e820502, 0x9ec6c21ed3855c03, 0xe6ed2e3ee54a7949
    .quad 0x8498a3642209aea4, 0x9fb0733b44c31b76, 0xd9cc45710e628100, 0xff7fcc6a21a84e61
    .quad 0xac81dd11e3a7bc3e, 0xb93db8b8c8b0c7fa, 0x5a3d90755f03750c, 0xdb49bc0544167641
    .quad 0xc4d33fb7fd9a4693, 0xa1822c3ca171221d, 0x177d7a7b32be856f, 0x1e6b86318cedaf6b
    .quad 0x4bf7907416f7997f, 0xaf7ac781e809b416, 0xbe9e80efae041552, 0xb8bb4e52c13d6c47
    .quad 0xd6a91f6ca31e4bba, 0xcc6f0d37d61beb48, 0x967e6f3271c4f9d5, 0xcb7b1c15a2a36752
    .quad 0x599e745497d30e28, 0x1c0e70ce47aa209c, 0xdcf2c827cbf9598c, 0xcec1ca14223f80c2
    .quad 0x84aadb8bf3a5d4f1, 0xf21f279e50aed47c, 0xc2e1541bcce47d35, 0x125baa5e109e915c
    .quad 0x15b6123c889a19fb, 0x89bdd60058e5546f, 0x21b7838f24479459, 0xda6418e1bc31eda8
    .quad 0x7ebec8cd99eb29f1, 0x36f8a51345085d58, 0xbd7c72680fe335fa, 0xa68e7d23e96ff712
    .quad 0xd481f536d1a0e203, 0xebad9284312ae498, 0xe1dc8febe94e7c04, 0x733b1057d2e23e35
    .quad 0xd4999ac451e0b2c9, 0x28d258916efe0433, 0x76a4c9f367f42202, 0x5af07850936bb26d
    .quad 0xd9cd8a9ac7ff5c0b, 0xc2dbdb86ac99b27e, 0xf8499a76f513eb81, 0xb071af6418a32595
    .quad 0xfe11dd19ef121118, 0x9660ba45117c5ee0, 0x21dbe6c9ed72b980, 0x1801288563f1ad54
    .quad 0x3ce331797537169a, 0xf77c2f944bc351ee, 0x7ad5d646d0cf6f21, 0x1aa6cda9e8282a83
    .quad 0xf45b8150c2951c1f, 0xda83416bb4807739, 0xc52defce128da8db, 0x48804f3a999c3aa4
    .quad 0xd1f1a089edee2637, 0x9d00acac3dff6703, 0x2a85ece71f190375, 0x6a0ecc75a81488e0
    .quad 0x887564cbe1f14cd0, 0xfc6257e6494fb420, 0xdada2473c1d1de1f, 0x9de7781ab5f7f45f
    .quad 0x9ffb70e750ce5fa1, 0xe34d3060cfc45d5f, 0x3f43b2272d9d3b2b, 0x312be521f1a7b99d
    .quad 0x9b98283cdb3145f1, 0xa80ab95d50aad29b, 0x70e265d91c030edf, 0x5a9a0ae764f11914
    .quad 0x65e599bed6f97031, 0xcbcc3ec0659e2fc8, 0x254d64347b0555b8, 0x5878bc6b91107097
    .quad 0x8e7f26c9ea093c1d, 0xb5311f6a5d572de4, 0x615901e9fe8ddfca, 0x6f6b70200f709ae4
    .quad 0xd4140ce8b6b1a30c, 0xbc3ce9b44e653846, 0xa44bbe7c494128d4, 0xc3d2e0a06f5d66a
    .quad 0xcc8264ce0b571c1c, 0x194be240c83acf5a, 0x5dc4146f5fc427a9, 0x5b40566cffb77053
    .quad 0x7154f80e30dd2817, 0xca95c5a317479c28, 0xeedada37c7fb1a58, 0x5c262ad63f6a1ab7
    .quad 0x56b63ca389d03051, 0x55389526e986b031, 0x16cb0f7f2407bc31, 0x756c351fd1c3595e
    .quad 0x50f54b22330ca2b4, 0xee3c530c0b82f957, 0xa5f61f37e159f86, 0xaba7b205cf45d385
    .quad 0xbeebd87f2daf88df, 0x839b3410fa82a465, 0x660703f4286ea4cb, 0x9d5827b6de1bca44
    .quad 0xe92e486199cec6f6, 0x3de85e2b95f86100, 0x97d710d2080fb3a4, 0x3e00ba7f672e55bd
    .quad 0xf288295352d4cecd, 0x69914d412d6a696c, 0xd336122e0fc2845f, 0xa0c0ee14b757d5e3
    .quad 0xc7b30dedf58f1dc8, 0xb351c30d2b105004, 0x9ebfc61f6e0b3b21, 0x23515e1d30c2026b
    .quad 0x10bbad0e571c5290, 0x5fe19687071c4e09, 0x3e22ed1210c89360, 0xb303f20d94859c95
    .quad 0x65c69606311af4bf, 0x1bfe4549c8658333, 0x9da4d2a30f700bd6, 0x5c2e9e92426df752
    .quad 0x91d8ef3100d1ec09, 0x1ac382688d5b66a9, 0x5cc89aef24f1e577, 0xdc4abc0a6b867d8a
    .quad 0x71c262db3bc502c9, 0x3cf6f88509499716, 0x72b736ca067190bf, 0x9ee689068afcc7c
    .quad 0x1b7438d68caba757, 0xfe0561b14dffb675, 0x3dbaeac00be47f54, 0x2dc0631d69f83cb9
    .quad 0x2b8a862a8d27cc62, 0x70b67c9362337569, 0xa0cb3d9c2b8d4d, 0xc5b477916441fe82
    .quad 0x88a0db88a16733f2, 0x60b27970f56184c5, 0x58ae4ff804057ee3, 0xd68908c1c849638b
    .quad 0x88fa218432c52669, 0x4cf46938d505cb5d, 0xd429fa0b82650e86, 0x813e19f985711df6
    .quad 0xe5411b249d6d75de, 0xee905c2229c39e7b, 0x747f09f4a0edab51, 0xaf3e84d66d66e1ae
    .quad 0x653f9da1555408e4, 0x2c82a8f9053040d5, 0x506eee666c674da9, 0xff43cadf1cd7ff78
    .quad 0x551849aed3978567, 0x1720d74ed5328000, 0x3d94d14587761ead, 0x2c1df7f264cd9a03
    .quad 0x7b2249a1f97a452c, 0x837a0898e4014e68, 0x6f1df12b2874cb1e, 0xdea687754feb0029
    .quad 0x1ebe44e0ea5fad3b, 0xc83dfbc1ca28787f, 0xa1180f9efb10aaed, 0x5c2309e5458bfc5e
    .quad 0x3636b9fc0abc0b16, 0xe20dbe95378babb6, 0x5bbcbc9056002def, 0x9d5b92c8200f5bbc
    .quad 0xb8c12567468db484, 0xd5447851382f3468, 0xf9a09f8db6642096, 0xbf45c6c594a5d403
    .quad 0x7d8e8e7c2e775353, 0x1dc0e0f458062a95, 0xa0c43489fac39dd2, 0xfd840e760508a252
    .quad 0xa16cf4c28b7ac82d, 0xbeb58c4f505fab70, 0x8bdd01fc8bb86f69, 0xe62179311444e662
    .quad 0xab6c62e46f951022, 0x13692d04a003ca93, 0x9a5a19f312c62626, 0x74eacb0b2b977d68
    .quad 0xb3a18be16655c3, 0xfb46514909d88341, 0x7f6b435cfb647584, 0xe51da84dac3c7a27
    .quad 0x6d5cfea5895c0042, 0x6a3ed97b1522a247, 0x60b756f85f03ad15, 0x22e18c215677a0db
    .quad 0x3dd54d57d5e23473, 0x2efaade778b90adb, 0x9b13620f00b93b29, 0x84437e688347c748
    .quad 0xd462d49849f24fdf, 0xa5c7242b13a16ac, 0xdc9243e4e7c31068, 0x194c091f9a2b8253
    .quad 0x9460b93044340b31, 0x40a8af7af33c72bf, 0x45ada9596cd383c6, 0x99dc6052ac440519
data:
    .quad 0x7f800000c1f71eb8, 0xbf86c8b480000000, 0x38a040494a5ac0e0, 0xc8c1d1ca7e01c0e0
    .quad 0x1eff09060e807f81, 0x7fff8980ffff057f, 0xc043310624dd2f1b, 0xf195590c0362022d
    .quad 0xbf7126e941b347ae, 0x80000000415d47ae, 0xc0e03e344049c770, 0xc0e0524f41005562
    .quad 0xcff808053ecff04, 0x807fff7f23037f08, 0x4013bf7ced916873, 0x1590beb85
    .quad 0x8000000041883d71, 0x3fc000003fc00000, 0x404940493b3ed52b, 0x41003b6844104049
    .quad 0x37f7fa0ff070f7f, 0x80807f07877f7fc5, 0x7390a29d4dee5d0f, 0xc036eac083126e98
    .quad 0x3fe66666c18547ae, 0x3fc0000041535c29, 0x34474049404950f6, 0xbbe9d3ad30f64100
    .quad 0x800b0bfb80ff7f46, 0x7f7f0aff1f75807f, 0xddbf7dea9775723c, 0x9156245c865a5246
    .quad 0x3f84fdf47f800000, 0xc1f6666680000000, 0xc0e0451f40493aa7, 0x545fc0a54049c0e0
    .quad 0x807f7f807f7f7f80, 0x7f8004ff407f3fe0, 0x892d65b1, 0x40408db22d0e5604
    .quad 0x7f8000003fc00000, 0xbe9e353fc1a8cccd, 0xc0e04100c0f7c0e0, 0x4d5044aa549ebadc
    .quad 0xff0d807f8003ff06, 0x60ff807f747f0d53, 0x400e7ae147ae147b, 0xc04178d4fdf3b646
    .quad 0x3fc000007f800000, 0xc1815c297f800000, 0xc439b66742b23d2a, 0x7e013ff041004049
    .quad 0xe58009808000ff80, 0x47f80f9807f7f2e, 0x429a5453, 0xdad4a0bb
    .quad 0xc19533337f800000, 0x8000000080000000, 0x410040494100b97a, 0xb6eeb24bc0e04049
    .quad 0x7f12ff0dff0c0f80, 0x80ff06800eff80ff, 0xa1b310b477622468, 0x4032d89374bc6a7f
    .quad 0x3f41893740d9eb85, 0xc1d66666c20a3333, 0xc0e0c736c0e04049, 0x40494100c0e0c0e0
    .quad 0xc09ff8061808080, 0x8080ff03ff80807f, 0xc02b9a9fbe76c8b4, 0x4043983126e978d5
    .quad 0x41063d713fc00000, 0x7f8000007f800000, 0x472241005362bae9, 0x32c43548c0e0c0e0
    .quad 0x808023ffff807f0a, 0x28080ff14ff8074, 0xe68faea7312d81f3, 0xdd36968e
    .quad 0x420acccd80000000, 0x3fc00000c103ae14, 0x39c239993477c0e0, 0x7e01c0e0c0e020c5
    .quad 0x9d0f8080ff06007f, 0xbffffffff75ff0d, 0xfe77b36f, 0x8e86d13617c6424b
    .quad 0x80000000c1e10a3d, 0xc20a333380000000, 0xd23d3a5fc0e0c196, 0x48083406414bc6d7
    .quad 0x2e80045fff090d7f, 0x7f807f017fff0880, 0x114c1b0b9, 0xfd9d2cae58e48bb3
    .quad 0x3fc0000041dee148, 0x3d4ccccd7f800000, 0x4100a8feb1564100, 0x40497e014049c348
    .quad 0x33138080ffff8004, 0xcaa3ff80ebec7f80, 0x140a103cc, 0x6a4854a3431cff31
    .quad 0x3f953f7dc1dfae14, 0x41f8147b7f800000, 0x4049d0864049ba4c, 0x353b404948bfc0e0
    .quad 0x80a4138005a17f, 0xff80ff01ff7f7f80, 0x15f87d4a5, 0x3b4fd5e459608598
    .quad 0x800000003fc00000, 0x7f80000080000000, 0x410041007e014049, 0x4100c0e0c0e07e01
    .quad 0x68008800bff8080, 0xff16808080ffff7f, 0xc00c0e5604189375, 0x1acccaace
    .quad 0x3fc000003fc00000, 0x800000007f800000, 0xcd22404941004100, 0x47c5b939bbbfc0e0
    .quad 0x7f7f80ae80ff5f7f, 0x7e7f7f801e7f8066, 0xb7318078dd113b8, 0x9d9570bd330eda7f
    .quad 0xc0c75c29c1fc51ec, 0xbe1374bc3f972b02, 0x2fc07e01b5be5260, 0x404941007e014100
    .quad 0x810f5aff908080ff, 0xab47807f807f800e, 0xcd347ad8, 0xb6d170972fe5891c
    .quad 0x41f9333340fd70a4, 0x7f800000c1d851ec, 0x4049d3b341003c7a, 0xb8c33e644100c0e0
    .quad 0x7f0e7fff80807f7f, 0x80ff0c800ca8060a, 0x12ba88395, 0x8b466393c5368623
    .quad 0x80000000c17c51ec, 0xbf076c8b7f800000, 0x41004049369cb430, 0x3bfd4100d34f3a47
    .quad 0xc0affffff067f80, 0xf604b800180ffff, 0x132cc0938, 0x1a97bb6f1
    .quad 0x3fa49ba641b31eb8, 0xc1bae14880000000, 0x456ad50f3aaf4049, 0xd5157e014049d46e
    .quad 0x7f7f80ff15807fb2, 0x7f007fff0f80807f, 0x65aa2d6d4808bf1, 0xd5d6853d39b0fac4
    .quad 0x41931eb83ede353f, 0x3fc00000421f6666, 0x5508ce09c443c81f, 0x4049467dc837c0e0
    .quad 0x7f7f567f05800416, 0x80000a68807f07ff, 0xd28544cdd1a16319, 0x1b2499bdb
    .quad 0x3fc0000041c63d71, 0xbed1eb85c123d70a, 0x360e556ab4904100, 0x53b6b874d42d4100
    .quad 0xffff967fab80ec, 0x807ff706ffff807f, 0x403fb53f7ced9168, 0x63938364ee0652d6
    .quad 0x80000000c1bd47ae, 0x3fc000003fbed917, 0x7e01c8747e01c0e0, 0xc0e0bd7148184049
    .quad 0xaa7ffff80807f08, 0x7f7f7f807f07257f, 0xce396621718a8436, 0x8323bc3
    .quad 0x41dc51ec80000000, 0x3fb5c28f3fc00000, 0x4100487fc0e07e01, 0xc0e07e01baefc851
    .quad 0x7f17247f7fff067f, 0x1eff4a97801a800c, 0xe798028daab5d976, 0x400ab851eb851eb8
    .quad 0x4114f5c380000000, 0x3fc00000c1b31eb8, 0xc0e0c09bc58d4049, 0x4100c0e04049511e
    .quad 0x7fff8080ff7fff7f, 0xf7f807fffff7f0d, 0x355df928927d6c9b, 0x403e90e560418937
    .quad 0x3fc000003fc8d4fe, 0x3fc00000bff70a3d, 0x41004100c0e04049, 0xc13941007e017e01
    .quad 0x800f80ff80ff7f7f, 0xc7f92010a7f7fff, 0x40433810624dd2f2, 0x8a6db8825d41aa48
    .quad 0x3d89374cc17f5c29, 0x7f800000bff28f5c, 0x536f4ea2d3bb4049, 0x33073bd740494049
    .quad 0x87f800403808080, 0xff4a030180e5000a, 0x4a6db5f1885f4932, 0xc03bfb22d0e56042
    .quad 0x3f7333337f800000, 0x800000007f800000, 0xc0e0c0e041007e01, 0xc49cc5d8b40e423f
    .quad 0x80ff097f807f8007, 0xf4800380800e4f7f, 0xefbd0513, 0x10072fa46
    .quad 0x3fc000003e978d50, 0x7f8000007f800000, 0x4100c0e046c07e01, 0x3a5c48153ae63b0e
    .quad 0xc57fff7fb1920c7f, 0x38080ff68ff8007, 0x48d091a1, 0x1022c6f730737ea3
    .quad 0x800000007f800000, 0x41170a3d4210e148, 0xc78741007e01c0e0, 0x41005251c0e0c0e0
    .quad 0xe280ffffffff6980, 0xe7f7fd735027f7f, 0x63026ccc9b4fc1bf, 0x40465b22d0e56042
    .quad 0x8000000041e66666, 0xc10570a480000000, 0x44857e0134f3c0e0, 0x404940493efcc4df
    .quad 0x7fffd57fff800011, 0x497f7f7fff84667f, 0x5e00c93e531771d4, 0xbd06f5056de37b7e
    .quad 0x8000000080000000, 0x3fc000007f800000, 0x4049407fd3983987, 0x7e017e014049390e
    .quad 0xff7f307fffe51f80, 0x12ffffff7fffff07, 0x4045f66666666666, 0x218c40d5
    .quad 0x7f8000003fc00000, 0x3f25e3543e147ae1, 0x33e6c0e07e014049, 0x41534100c060c2c9
    .quad 0xda7f49ffc336076d, 0x7104ff807ff4ff7f, 0x1e48f7c8, 0x1d1236f63
    .quad 0xbe72b0217f800000, 0x3fc000003fc00000, 0x4100410040494100, 0xc0e04049c0e04100
    .quad 0xad8080ff0c7fff7f, 0x7fff80ff80be7fcd, 0x746eb556fdf691db, 0x1d1d75340c3fa9b9
    .quad 0xbfc6a7f03f683127, 0x3f3e353f80000000, 0xd22db13d52d3c0e0, 0xc0e04100488e4eba
    .quad 0xc8008ff7f7f7fff, 0x9ff7f060080ffff, 0x1aa2c400a, 0xc0187ced916872b0
    .quad 0x4081eb8580000000, 0x3fc000003fc00000, 0xc0e0372740497e01, 0xb91ec85a41007e01
    .quad 0x80427fdd7f7fffff, 0x800d807f3b7f7f4a, 0xc0461cac083126e9, 0xc048e1eb851eb852
    .quad 0x3fc000003fc00000, 0xbeb3b646c1e4f5c3, 0xc0e07e017e014100, 0x4d1f4fd7d47d7e01
    .quad 0xff7f7f80ffe80080, 0x7f0d7f0304e8d906, 0x6cf5ff4aba0b0318, 0xc0427c49ba5e353f
    .quad 0x412ccccd7f800000, 0x7f80000080000000, 0x40494049bcf951e9, 0xc7dbc0e045e4ad3a
    .quad 0x7f830d7fc9808004, 0x806c05ffffb6ffff, 0x22ed6a9d9ee84261, 0x5155c12121c0156c
    .quad 0x8000000080000000, 0x3fc00000bff66666, 0x7e01c83ac671c43a, 0x54147e017e017e01
    .quad 0x7f7fff7f0fff0380, 0xb25ff0f0ee00e80, 0x4037cb020c49ba5e, 0xf44be210
    .quad 0xbf995810bfa00000, 0x3f9c49babff70a3d, 0xd507d2ab3b6d7e01, 0xceca4b174049c0e0
    .quad 0x7f28ffff7fffff7f, 0xa7f0a07ffce8080, 0x40b0b4b31626624a, 0xac33d82e756de509
    .quad 0x3fc000003fc00000, 0x3fc000003fc00000, 0xba4dc0e0d0124100, 0x41007e01404936d3
    .quad 0xffff8280ffffffff, 0x80ffff7f807f8003, 0x10def5c03, 0x541b4d03
    .quad 0xbfccac087f800000, 0x3fc9fbe780000000, 0x7e01b28ed5797e01, 0xc0e0cea7b786c0e0
    .quad 0x7f7fac80097fff7f, 0xffff7fe713bb0e80, 0x279db1b98a2bc6b4, 0x10f1b4ea8
    .quad 0x7f80000080000000, 0x800000007f800000, 0x40497e013ba4c0e0, 0x4100ba0fb1e7c0e0
    .quad 0x8ffff80ffff807f, 0xf90709ffff7f0580, 0x759e039b359ddcf0, 0x17198f1b
    .quad 0xc1030a3dc213f5c3, 0x3fc00000c1d6e148, 0x40497e014100c0e0, 0xc0e07e01ac3d4cbd
    .quad 0xb77fff20f980ff02, 0x800f0c80d5807f08, 0x7342956e909c6a6, 0xcf9458c2bb30c55b
    .quad 0x3fc000007f800000, 0x800000007f800000, 0xc0e0d077c0e04100, 0x7e017e017e014100
    .quad 0xffff7f7f7f807fff, 0x7ff5ff7f097f6f, 0x3f015d00b57c9ab, 0x1c0221cba
    .quad 0x7f800000bc656042, 0x7f80000080000000, 0x3a9d359a40494049, 0xd2437e017e0138c7
    .quad 0xff80820c6a8ae1, 0x7ffffff807f23ff, 0xf745e651, 0x197d50b6b244d8b0
    .quad 0x3f8fdf3b41ed851f, 0x7f80000080000000, 0xd400b9f1c5f07e01, 0x37eb4100b2dc4100
    .quad 0xff7f7f7fff807fff, 0x7f08087f80ffa3ff, 0x4040f020c49ba5e3, 0xc029b645a1cac083
    .quad 0x800000007f800000, 0xc2017ae1bfd22d0e, 0x7e01445a40493871, 0x44557e0141004e49
    .quad 0xff050b7fffff06ff, 0xcff4c7fff7fff00, 0x1dbde6f3b, 0x404319db22d0e560
flags:
    .word 0x77770028, 0x5a5aa3c5, 0x80088008, 0x80120f0f, 0x80080016, 0x80268008, 0x3cc3a5, 0x8004002f
    .word 0x28001a, 0xc3a5001a, 0x3c002f, 0x8009a3c5, 0x80010016, 0x8012a3c5, 0x285a5a, 0x80090038
    .word 0x2f0101, 0xffc3a5, 0x80080101, 0x1010ffff, 0x1ac3a5, 0x168001, 0x165a5a, 0x80260028
    .word 0x80268012, 0x388008, 0x28001a, 0x10108012, 0x1a0028, 0x1018008, 0x1010002f, 0x1018004
    .word 0x1010028, 0x80018034, 0x80188018, 0x80010038, 0x101001a, 0x80268018, 0x80341010, 0x8001ffff
    .word 0x3b6d003c, 0x77773b6d, 0x5a5a00ff, 0xa3c58018, 0x80180016, 0x2f8009, 0x160038, 0x77778018
    .word 0x287777, 0x8012003c, 0xffc3a5, 0x101002f, 0x80348034, 0xffff8004, 0x16002f, 0x1010f0f
    .word 0x388008, 0x1111ffff, 0x80267777, 0x8004002f, 0x1011010, 0x80011111, 0x1010028, 0x3b6d5a5a

    .bss
    .balign 16
saved: .skip 6160

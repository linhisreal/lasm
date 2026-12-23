# exit: 0
.arch armv9.4-a+sve2-sm4+sve2-sha3+sve2-bitperm+f64mm+f32mm+bf16+i8mm+fp16+sve2p1+sve2-aes+sme2p1+b16b16+sme-f16f16+sme-f64f64+sme-i16i64
.text
.global _start
_start:
    mov w27, #0
    mov x25, #0
    bl seed
    fadda d10, p3, d10, z22.d
    sminv h22, p4, z0.h
    cmplo p9.s, p1/z, z22.s, z27.d
    sxtw z26.d, p1/m, z26.d
    bl sum
    add x25, x25, #1
    bl seed
    ext z9.b, {z24.b, z25.b}, #0xd2
    adclb z20.s, z25.s, z17.s
    uqsubr z8.h, p7/m, z8.h, z5.h
    uqshrnb z8.h, z27.s, #0xf
    bl sum
    add x25, x25, #1
    bl seed
    insr z12.d, d23
    sqrshlr z24.b, p7/m, z24.b, z24.b
    shsubr z2.s, p6/m, z2.s, z5.s
    uaba z7.d, z0.d, z11.d
    bl sum
    add x25, x25, #1
    bl seed
    sqdecd x6, vl8, mul #0x4
    bfmla z17.h, p7/m, z2.h, z22.h
    fmls z2.s, p3/m, z16.s, z6.s
    shrnb z21.b, z24.h, #0x8
    bl sum
    add x25, x25, #1
    bl seed
    cntd x4, #0x10, mul #0xe
    fminnm z18.s, p6/m, z18.s, #1.0
    sabdlt z5.h, z26.b, z26.b
    mad z0.h, p0/m, z13.h, z1.h
    bl sum
    add x25, x25, #1
    bl seed
    st1q {z17.q}, p0, [z31.d, x11]
    st4h {z13.h - z16.h}, p4, [x10, #0x14, mul vl]
    sadalp z27.h, p4/m, z10.b
    fmax z4.d, p2/m, z4.d, z23.d
    bl sum
    add x25, x25, #1
    bl seed
    histseg z1.b, z25.b, z4.b
    brkn p10.b, p0/z, p12.b, p10.b
    revd z3.q, p0/m, z22.q
    uqdech x2, vl8, mul #0x9
    bl sum
    add x25, x25, #1
    bl seed
    fneg z3.d, p5/m, z23.d
    flogb z13.s, p4/m, z21.s
    fcmle p15.h, p7/z, z14.h, #0.0
    orrs p0.b, p10/z, p6.b, p11.b
    bl sum
    add x25, x25, #1
    bl print
    bl seed
    ld2d {z18.d, z19.d}, p3/z, [x10]
    fdivr z4.h, p4/m, z4.h, z22.h
    sdot z10.s, z9.b, z6.b[0]
    stnt1h {z4.h}, p0, [x10, #-6, mul vl]
    bl sum
    add x25, x25, #1
    bl seed
    rsubhnt z17.h, z5.s, z9.s
    sdivr z0.s, p3/m, z0.s, z0.s
    sm4e z0.s, z0.s, z7.s
    whilelo p1.s, w1, w3
    bl sum
    add x25, x25, #1
    bl seed
    aesd z3.b, z3.b, z21.b
    usqadd z22.b, p5/m, z22.b, z15.b
    raddhnb z27.s, z5.d, z25.d
    sqsubr z27.h, p6/m, z27.h, z23.h
    bl sum
    add x25, x25, #1
    bl seed
    bfmlslb z5.s, z24.h, z7.h[6]
    fcvtzs z18.s, p7/m, z22.h
    rdvl x2, #0x4
    uqincw z15.s, #0x10
    bl sum
    add x25, x25, #1
    bl seed
    smax z2.h, z2.h, #-60
    sri z21.s, z10.s, #0x12
    uadalp z7.s, p6/m, z23.h
    bfmlslt z16.s, z7.h, z21.h
    bl sum
    add x25, x25, #1
    bl seed
    addp z4.h, p3/m, z4.h, z19.h
    ld1rsh {z6.d}, p7/z, [x10]
    usubwb z15.h, z3.h, z27.b
    facgt p13.d, p6/z, z26.d, z19.d
    bl sum
    add x25, x25, #1
    bl seed
    nor p5.b, p4/z, p0.b, p5.b
    uqsub z6.h, p2/m, z6.h, z8.h
    cdot z13.s, z9.b, z6.b[0], #270
    cmphi p13.b, p3/z, z4.b, #0x57
    bl sum
    add x25, x25, #1
    bl seed
    brkpbs p3.b, p15/z, p2.b, p6.b
    asr z9.d, z3.d, #0x30
    histcnt z2.s, p1/z, z24.s, z0.s
    uhsubr z3.h, p2/m, z3.h, z25.h
    bl sum
    add x25, x25, #1
    bl print
    bl seed
    uqdecd z27.d, #0x19, mul #0x5
    ctermne x6, x0
    sqcvtun z15.h, {z16.s, z17.s}
    incp z20.d, p10.d
    bl sum
    add x25, x25, #1
    bl seed
    fmaxv h31, p2, z17.h
    compact z27.s, p3, z19.s
    whilehi p3.d, w6, w0
    uxth z24.d, p3/m, z22.d
    bl sum
    add x25, x25, #1
    bl seed
    uxtb z10.h, p6/m, z7.h
    saddlt z15.h, z0.b, z13.b
    sxth z25.d, p6/m, z18.d
    uqshlr z23.h, p2/m, z23.h, z5.h
    bl sum
    add x25, x25, #1
    bl seed
    cmpls p1.b, p6/z, z3.b, z5.d
    index z1.d, x5, x1
    shrnt z12.h, z11.s, #0xf
    urshlr z15.d, p4/m, z15.d, z5.d
    bl sum
    add x25, x25, #1
    bl seed
    ld4w {z16.s - z19.s}, p5/z, [x10, x11, lsl #2]
    fnmla z15.h, p0/m, z23.h, z1.h
    uqincb w5, #0x14, mul #0x2
    fmaxnmv d15, p1, z11.d
    bl sum
    add x25, x25, #1
    bl seed
    smlslt z1.s, z17.h, z11.h
    ld3b {z5.b - z7.b}, p7/z, [x10, #0x6, mul vl]
    cmpgt p3.s, p1/z, z1.s, z27.s
    stnt1w {z24.s - z27.s}, pn11, [x10, #-20, mul vl]
    bl sum
    add x25, x25, #1
    bl seed
    ld3q {z18.q - z20.q}, p1/z, [x10, #0xf, mul vl]
    whilegt p9.b, x6, x2
    usdot z23.s, z24.b, z8.b
    uzp2 z20.d, z25.d, z6.d
    bl sum
    add x25, x25, #1
    bl seed
    asrr z18.b, p3/m, z18.b, z16.b
    uabalb z2.h, z18.b, z8.b
    bsl2n z23.d, z23.d, z0.d, z15.d
    uaddlt z17.s, z15.h, z20.h
    bl sum
    add x25, x25, #1
    bl print
    bl seed
    umaxp z26.h, p0/m, z26.h, z14.h
    aesimc z12.b, z12.b
    ld1w {z8.s, z9.s}, pn9/z, [x10, #-14, mul vl]
    sqshlr z0.h, p6/m, z0.h, z21.h
    bl sum
    add x25, x25, #1
    bl seed
    bfmlalb z7.s, z11.h, z7.h[1]
    uzp1 z20.q, z23.q, z11.q
    brkbs p9.b, p2/z, p14.b
    frinti z1.d, p5/m, z15.d
    bl sum
    add x25, x25, #1
    bl seed
    smaxqv v3.8h, p4, z3.h
    brkb p12.b, p1/m, p4.b
    fcmla z2.s, p6/m, z9.s, z26.s, #90
    ld1rb {z18.b}, p5/z, [x10, #0x13]
    bl sum
    add x25, x25, #1
    bl seed
    urecpe z12.s, p4/m, z24.s
    fclamp z18.h, z12.h, z14.h
    uhsub z18.h, p3/m, z18.h, z17.h
    addhnb z5.h, z5.s, z17.s
    bl sum
    add x25, x25, #1
    bl seed
    zipq1 z0.h, z3.h, z9.h
    fmsb z22.h, p1/m, z10.h, z5.h
    splice z3.s, p1, z3.s, z25.s
    faddqv v24.8h, p0, z16.h
    bl sum
    add x25, x25, #1
    bl seed
    uaddv d31, p5, z25.d
    neg z27.s, p2/m, z24.s
    ld1rh {z0.h}, p6/z, [x10, #0x44]
    whilewr p7.b, x3, x0
    bl sum
    add x25, x25, #1
    bl seed
    bext z16.d, z2.d, z14.d
    brkpas p6.b, p8/z, p7.b, p4.b
    fmaxqv v26.4s, p6, z8.s
    aese z9.b, z9.b, z21.b
    bl sum
    add x25, x25, #1
    bl seed
    sqinch z2.h, #0xf, mul #0xf
    fdiv z15.h, p2/m, z15.h, z18.h
    smlalt z2.s, z0.h, z4.h[0]
    fmla z15.d, z13.d, z12.d[1]
    bl sum
    add x25, x25, #1
    bl print
    bl seed
    fmlslt z25.s, z1.h, z11.h
    whilelt p9.s, x2, x2
    st1d {z22.d}, p6, [z31.d, #0xf8]
    brkpb p2.b, p1/z, p14.b, p7.b
    bl sum
    add x25, x25, #1
    bl seed
    mls z12.s, p3/m, z11.s, z12.s
    rev p3.s, p5.s
    fminp z18.h, p3/m, z18.h, z3.h
    nors p2.b, p9/z, p9.b, p14.b
    bl sum
    add x25, x25, #1
    bl seed
    fmlalb z10.s, z8.h, z20.h
    ld1sb {z0.d}, p6/z, [x10, x11]
    mla z22.h, z2.h, z3.h[2]
    sqincd z1.d, all, mul #0x2
    bl sum
    add x25, x25, #1
    bl seed
    uunpklo z5.s, z7.h
    ld1sh {z1.d}, p3/z, [x10, x11, lsl #1]
    bgrp z9.d, z10.d, z22.d
    sel z26.d, p8, z9.d, z15.d
    bl sum
    add x25, x25, #1
    bl seed
    abs z5.d, p3/m, z25.d
    uqrshlr z24.h, p7/m, z24.h, z8.h
    saddv d26, p5, z17.h
    fcmgt p0.h, p0/z, z6.h, #0.0
    bl sum
    add x25, x25, #1
    bl seed
    revb z17.s, p0/m, z22.s
    whilels {p6.s, p7.s}, x4, x1
    srshl z15.h, p0/m, z15.h, z9.h
    uabdlt z14.d, z1.s, z6.s
    bl sum
    add x25, x25, #1
    bl seed
    bdep z23.h, z27.h, z9.h
    cnth x4, #0x1a, mul #0x2
    umin z16.d, z16.d, #0xd2
    sqshrunb z5.b, z7.h, #0x8
    bl sum
    add x25, x25, #1
    bl seed
    eor3 z25.d, z25.d, z12.d, z24.d
    ldnt1h {z12.d}, p7/z, [z31.d, x11]
    eortb z17.b, z12.b, z16.b
    whilege p1.d, x5, x0
    bl sum
    add x25, x25, #1
    bl print
    bl seed
    fcmeq p8.s, p5/z, z16.s, #0.0
    dupq z10.b, z13.b[11]
    fnmls z18.s, p2/m, z26.s, z25.s
    revh z21.d, p3/m, z26.d
    bl sum
    add x25, x25, #1
    bl seed
    ld4q {z9.q - z12.q}, p3/z, [x10, #-28, mul vl]
    decw x7, vl8, mul #0x9
    fcadd z24.d, p6/m, z24.d, z22.d, #270
    whilehs pn13.b, x4, x5, vlx2
    bl sum
    add x25, x25, #1
    bl seed
    psel p3, p3, p2.h[w15, 3]
    tbxq z3.b, z19.b, z14.b
    pfirst p9.b, p10, p9.b
    sqincp x6, p6.s
    bl sum
    add x25, x25, #1
    bl seed
    match p15.h, p2/z, z4.h, z15.h
    bfcvtnt z24.h, p5/m, z5.s
    rdsvl x1, #-28
    decp x4, p14.d
    bl sum
    add x25, x25, #1
    bl seed
    nmatch p12.h, p5/z, z12.h, z13.h
    sshllb z25.d, z22.s, #0x4
    lastb w5, p0, z25.s
    sqdech z9.h, #0x12, mul #0x5
    bl sum
    add x25, x25, #1
    bl seed
    ldnt1sh {z18.d}, p6/z, [z31.d, x11]
    ssubwt z8.h, z17.h, z17.b
    bfcvt z22.h, p4/m, z5.s
    saddwb z5.d, z11.d, z18.s
    bl sum
    add x25, x25, #1
    bl seed
    bfclamp z18.h, z4.h, z11.h
    ftmad z20.h, z20.h, z5.h, #0x6
    eorqv v11.4s, p1, z10.s
    sqshrunt z6.b, z25.h, #0x8
    bl sum
    add x25, x25, #1
    bl seed
    not z12.b, p2/m, z12.b
    umax z19.h, z19.h, #0xbc
    add z0.b, z0.b, #0xe2
    nand p4.b, p13/z, p5.b, p1.b
    bl sum
    add x25, x25, #1
    bl print
    bl seed
    srhadd z3.d, p0/m, z3.d, z3.d
    ld4b {z1.b - z4.b}, p1/z, [x10, #-12, mul vl]
    sudot z15.s, z22.b, z0.b[3]
    uclamp z16.b, z7.b, z23.b
    bl sum
    add x25, x25, #1
    bl seed
    uqinch z15.h, vl16
    umullb z14.d, z8.s, z11.s
    ftssel z21.s, z25.s, z24.s
    udiv z6.s, p4/m, z6.s, z10.s
    bl sum
    add x25, x25, #1
    bl seed
    eorv h15, p1, z15.h
    pext {p12.d, p13.d}, pn10[0]
    stnt1b {z22.b, z23.b}, pn13, [x10, #-2, mul vl]
    ld4h {z22.h - z25.h}, p7/z, [x10, x11, lsl #1]
    bl sum
    add x25, x25, #1
    bl seed
    smullt z11.s, z18.h, z1.h
    cntp x6, pn12.b, vlx4
    ldnt1d {z20.d, z21.d}, pn14/z, [x10, x11, lsl #3]
    fcmge p9.d, p4/z, z1.d, #0.0
    bl sum
    add x25, x25, #1
    bl seed
    fcmne p7.h, p4/z, z16.h, z13.h
    sqxtunb z23.b, z23.h
    rshrnt z21.s, z6.d, #0x16
    ssublbt z23.s, z22.h, z8.h
    bl sum
    add x25, x25, #1
    bl seed
    uminqv v24.8h, p4, z16.h
    addpl x3, x3, #0x15
    decd x6, #0x1b, mul #0x2
    uabdlb z18.s, z20.h, z1.h
    bl sum
    add x25, x25, #1
    bl seed
    addqv v20.8h, p3, z2.h
    tblq z11.d, {z4.d}, z0.d
    sunpkhi z26.d, z9.s
    sqadd z6.h, p7/m, z6.h, z21.h
    bl sum
    add x25, x25, #1
    bl seed
    fcvtx z12.s, p1/m, z4.d
    umlslb z24.s, z12.h, z4.h[6]
    fsqrt z5.s, p5/m, z22.s
    urshr z3.s, p0/m, z3.s, #0x1c
    bl sum
    add x25, x25, #1
    bl print
    bl seed
    ld1rob {z0.b}, p5/z, [x10, #-256]
    cntw x6, #0x14, mul #0xc
    uqincp w4, p9.b
    extq z15.b, z15.b, z19.b, #0xb
    bl sum
    add x25, x25, #1
    bl seed
    umaxv s1, p6, z17.s
    fscale z10.d, p0/m, z10.d, z3.d
    usubwt z13.h, z11.h, z16.b
    frecpe z13.s, z16.s
    bl sum
    add x25, x25, #1
    bl seed
    sshllt z4.h, z20.b, #0x1
    sminqv v15.8h, p0, z16.h
    bfmmla z19.s, z26.h, z20.h
    fabs z6.s, p5/m, z15.s
    bl sum
    add x25, x25, #1
    bl seed
    fcvtnt z3.s, p5/m, z26.d
    sqdmlslt z18.s, z1.h, z17.h
    orns p0.b, p1/z, p2.b, p9.b
    st3d {z3.d - z5.d}, p3, [x10, x11, lsl #3]
    bl sum
    add x25, x25, #1
    bl seed
    sbclb z14.s, z10.s, z24.s
    st4w {z12.s - z15.s}, p1, [x10, #-8, mul vl]
    eors p9.b, p15/z, p8.b, p14.b
    srshlr z13.d, p6/m, z13.d, z6.d
    bl sum
    add x25, x25, #1
    bl seed
    eor z19.b, p3/m, z19.b, z18.b
    fadd z14.d, p3/m, z14.d, #1.0
    frintx z7.s, p6/m, z16.s
    sunpklo z1.d, z5.s
    bl sum
    add x25, x25, #1
    bl seed
    lsl z12.h, p5/m, z12.h, z18.h
    revw z14.d, p4/m, z23.d
    cnot z6.b, p7/m, z17.b
    dupm z5.b, #0xaa
    bl sum
    add x25, x25, #1
    bl seed
    saddwt z18.s, z20.s, z19.h
    sabd z26.d, p3/m, z26.d, z26.d
    clz z16.d, p2/m, z23.d
    ldnt1sb {z26.d}, p7/z, [z31.d, x11]
    bl sum
    add x25, x25, #1
    bl print
    bl seed
    usmmla z2.s, z20.b, z0.b
    sqshrnt z3.h, z14.s, #0xa
    st1h {z13.d}, p7, [x10, #-2, mul vl]
    rax1 z4.d, z7.d, z12.d
    bl sum
    add x25, x25, #1
    bl seed
    fabd z19.s, p6/m, z19.s, z1.s
    cmphs p9.b, p7/z, z18.b, z20.d
    saba z17.s, z24.s, z5.s
    saddlbt z5.d, z18.s, z6.s
    bl sum
    add x25, x25, #1
    bl seed
    ld1rqb {z22.b}, p7/z, [x10]
    sqrdmlah z27.h, z6.h, z13.h
    sqdmulh z12.h, z2.h, z6.h[6]
    sbclt z3.d, z3.d, z23.d
    bl sum
    add x25, x25, #1
    bl seed
    addsvl x7, x5, #0x19
    fnmad z3.d, p1/m, z7.d, z2.d
    adclt z24.d, z13.d, z6.d
    ursra z6.s, z16.s, #0x1a
    bl sum
    add x25, x25, #1
    bl seed
    umullt z13.h, z19.b, z23.b
    usra z2.b, z24.b, #0x4
    fmaxp z17.d, p6/m, z17.d, z13.d
    bfminnm z5.h, p3/m, z5.h, z6.h
    bl sum
    add x25, x25, #1
    bl seed
    andv s14, p2, z10.s
    sqdecp z9.h, p0.h
    sqcadd z27.b, z27.b, z25.b, #270
    cmpge p3.h, p0/z, z23.h, z10.h
    bl sum
    add x25, x25, #1
    bl seed
    rshrnb z2.s, z5.d, #0x18
    smullb z7.d, z10.s, z13.s[2]
    bfmaxnm z7.h, p7/m, z7.h, z3.h
    asrd z27.h, p0/m, z27.h, #0x9
    bl sum
    add x25, x25, #1
    bl seed
    orr z8.h, p3/m, z8.h, z9.h
    sqshlu z12.s, p3/m, z12.s, #0x1
    st2d {z23.d, z24.d}, p7, [x10]
    udot z22.d, z0.h, z12.h
    bl sum
    add x25, x25, #1
    bl print
    bl seed
    bfadd z10.h, p7/m, z10.h, z0.h
    cmple p3.s, p3/z, z12.s, #-1
    uaddwt z12.d, z1.d, z6.s
    dech x6, vl3, mul #0xc
    bl sum
    add x25, x25, #1
    bl seed
    cnt z1.h, p3/m, z23.h
    sqdecw x0, w0, #0x1b, mul #0x2
    lsrr z14.h, p3/m, z14.h, z25.h
    sqxtnt z10.s, z18.d
    bl sum
    add x25, x25, #1
    bl seed
    rbit z2.s, p5/m, z27.s
    ld1rsw {z6.d}, p3/z, [x10, #0x6c]
    sm4ekey z6.s, z22.s, z17.s
    sabalt z18.s, z17.h, z3.h
    bl sum
    add x25, x25, #1
    bl seed
    sqxtunt z27.h, z27.s
    ssubwb z16.d, z16.d, z5.s
    pmul z14.b, z14.b, z17.b
    incb x3, #0x13
    bl sum
    add x25, x25, #1
    bl seed
    frintz z18.d, p0/m, z3.d
    usublb z0.d, z14.s, z15.s
    nbsl z0.d, z0.d, z12.d, z3.d
    sqdmlalt z18.d, z9.s, z12.s
    bl sum
    add x25, x25, #1
    bl seed
    uqxtnb z14.h, z21.s
    raddhnt z3.s, z17.d, z7.d
    st2q {z23.q, z24.q}, p3, [x10, x11, lsl #4]
    mul z23.s, z23.s, #0x6c
    bl sum
    add x25, x25, #1
    bl seed
    ld3w {z4.s - z6.s}, p4/z, [x10, x11, lsl #2]
    st1b {z20.d}, p2, [z31.d, #0x1b]
    umaxqv v29.8h, p1, z17.h
    cntb x1, #0x17, mul #0x3
    bl sum
    add x25, x25, #1
    bl seed
    sqxtnb z21.b, z2.h
    fminqv v31.2d, p2, z16.d
    fcvtlt z2.d, p2/m, z22.s
    andqv v0.8h, p3, z22.h
    bl sum
    add x25, x25, #1
    bl print
    bl seed
    fcmuo p1.s, p3/z, z13.s, z23.s
    fmul z1.h, p5/m, z1.h, #2.0
    fdot z17.s, z7.h, z11.h
    urshl z11.h, p1/m, z11.h, z1.h
    bl sum
    add x25, x25, #1
    bl seed
    fcmlt p2.d, p5/z, z7.d, #0.0
    fcvtzu z24.s, p5/m, z27.s
    st4q {z23.q - z26.q}, p0, [x10, #-4, mul vl]
    tbl z22.b, {z22.b, z23.b}, z24.b
    bl sum
    add x25, x25, #1
    bl seed
    sqabs z0.d, p6/m, z11.d
    uminp z2.s, p4/m, z2.s, z0.s
    fmad z16.d, p6/m, z2.d, z19.d
    ld1rqw {z12.s}, p2/z, [x10, #-48]
    bl sum
    add x25, x25, #1
    bl seed
    bfmlalt z13.s, z5.h, z11.h
    orqv v21.8h, p1, z12.h
    uaddlb z19.s, z13.h, z4.h
    sqdecb x3, w3, #0x17, mul #0x4
    bl sum
    add x25, x25, #1
    bl seed
    fmmla z23.s, z3.s, z8.s
    frintm z15.s, p4/m, z7.s
    fexpa z17.h, z20.h
    umulh z2.s, z11.s, z23.s
    bl sum
    add x25, x25, #1
    bl seed
    frsqrte z17.h, z13.h
    sqneg z17.d, p1/m, z27.d
    zipq2 z9.h, z10.h, z24.h
    ld1q {z5.q}, p2/z, [z31.d, x11]
    bl sum
    add x25, x25, #1
    bl seed
    ucvtf z22.h, p1/m, z1.d
    fsubr z27.s, p1/m, z27.s, z23.s
    nots p15.b, p10/z, p13.b
    smin z23.h, z23.h, #-47
    bl sum
    add x25, x25, #1
    bl seed
    ldnt1sw {z18.d}, p2/z, [z31.d, x11]
    bic z12.d, z25.d, z0.d
    uqshrnt z26.b, z4.h, #0x5
    fmaxnmqv v16.4s, p7, z10.s
    bl sum
    add x25, x25, #1
    bl print
    bl seed
    bfmls z7.h, z15.h, z5.h[3]
    stnt1d {z8.d, z9.d}, pn15, [x10, #-2, mul vl]
    smlalb z26.d, z2.s, z16.s
    uqdecw x0, #0x16
    bl sum
    add x25, x25, #1
    bl seed
    bfmax z1.h, p6/m, z1.h, z13.h
    fmulx z26.s, p6/m, z26.s, z24.s
    ushllb z25.h, z0.b, #0x2
    sub z23.d, z18.d, z24.d
    bl sum
    add x25, x25, #1
    bl seed
    addspl x4, x2, #-16
    and z27.h, z27.h, #0xffc7
    sqrshl z9.s, p7/m, z9.s, z12.s
    frecps z26.s, z18.s, z25.s
    bl sum
    add x25, x25, #1
    bl seed
    ld2b {z3.b, z4.b}, p0/z, [x10, x11]
    lsr z5.h, p3/m, z5.h, z3.d
    eorbt z18.b, z5.b, z23.b
    smaxv b12, p2, z2.b
    bl sum
    add x25, x25, #1
    bl seed
    ldnt1w {z24.s - z27.s}, pn8/z, [x10, x11, lsl #2]
    st4b {z19.b - z22.b}, p0, [x10, x11]
    st4d {z11.d - z14.d}, p0, [x10, x11, lsl #3]
    ld2w {z0.s, z1.s}, p6/z, [x10, x11, lsl #2]
    bl sum
    add x25, x25, #1
    bl seed
    brka p15.b, p9/z, p11.b
    bsl1n z1.d, z1.d, z8.d, z1.d
    ld1d {z15.q}, p0/z, [x10, x11, lsl #3]
    fnmsb z24.h, p7/m, z0.h, z13.h
    bl sum
    add x25, x25, #1
    bl seed
    ld3h {z22.h - z24.h}, p5/z, [x10, x11, lsl #1]
    uxtw z2.d, p6/m, z4.d
    punpkhi p15.h, p5.b
    cmla z23.h, z11.h, z6.h[2], #270
    bl sum
    add x25, x25, #1
    bl seed
    uminv s10, p1, z15.s
    sqincb x0, vl32, mul #0x7
    brkns p12.b, p2/z, p8.b, p12.b
    uaddwb z12.d, z13.d, z1.s
    bl sum
    add x25, x25, #1
    bl print
    bl seed
    ld1roh {z21.h}, p1/z, [x10, #0x60]
    msb z12.b, p7/m, z14.b, z2.b
    pmullb z21.h, z6.b, z2.b
    ld2q {z25.q, z26.q}, p7/z, [x10]
    bl sum
    add x25, x25, #1
    bl seed
    pnext p10.b, p1, p10.b
    srshr z18.b, p3/m, z18.b, #0x3
    urhadd z18.s, p2/m, z18.s, z8.s
    brkpa p13.b, p8/z, p11.b, p10.b
    bl sum
    add x25, x25, #1
    bl seed
    ssra z20.s, z3.s, #0x18
    cmplt p12.h, p0/z, z19.h, z7.d
    st2w {z0.s, z1.s}, p0, [x10, x11, lsl #2]
    clasta w0, p1, w0, z15.b
    bl sum
    add x25, x25, #1
    bl seed
    bfsub z10.h, z20.h, z26.h
    uqdecp z2.d, p4.d
    sabalb z3.s, z6.h, z22.h
    facge p12.h, p5/z, z24.h, z0.h
    bl sum
    add x25, x25, #1
    bl seed
    punpklo p9.h, p2.b
    sqrdmlsh z21.h, z15.h, z21.h
    fminnmp z0.d, p4/m, z0.d, z3.d
    uzpq2 z5.h, z7.h, z11.h
    bl sum
    add x25, x25, #1
    bl seed
    frecpx z3.d, p7/m, z4.d
    cmpne p14.s, p6/z, z3.s, z16.d
    uabd z14.h, p2/m, z14.h, z27.h
    frintp z24.h, p6/m, z2.h
    bl sum
    add x25, x25, #1
    bl seed
    sqcvtn z24.h, {z24.s, z25.s}
    ld1b {z22.d}, p6/z, [x10, #-6, mul vl]
    uqcvtn z17.h, {z4.s, z5.s}
    st3h {z23.h - z25.h}, p6, [x10, x11, lsl #1]
    bl sum
    add x25, x25, #1
    bl seed
    ldnt1b {z12.b, z13.b}, pn15/z, [x10, #-16, mul vl]
    srsra z8.b, z6.b, #0x6
    st2b {z1.b, z2.b}, p3, [x10, x11]
    bsl z17.d, z17.d, z18.d, z14.d
    bl sum
    add x25, x25, #1
    bl print
    bl seed
    uqshl z8.b, p4/m, z8.b, #0x3
    scvtf z2.s, p1/m, z3.s
    fminnmqv v10.8h, p1, z21.h
    uhadd z20.d, p2/m, z20.d, z4.d
    bl sum
    add x25, x25, #1
    bl seed
    usublt z12.d, z22.s, z22.s
    ssublt z6.h, z24.b, z17.b
    fminnmv s7, p7, z10.s
    fsub z9.h, p7/m, z9.h, #0.5
    bl sum
    add x25, x25, #1
    bl seed
    umlslt z6.h, z6.b, z23.b
    rsubhnb z0.h, z20.s, z6.s
    lslr z12.s, p1/m, z12.s, z18.s
    nands p12.b, p6/z, p11.b, p10.b
    bl sum
    add x25, x25, #1
    bl seed
    faddp z26.s, p3/m, z26.s, z26.s
    sminp z17.b, p1/m, z17.b, z8.b
    ld1h {z0.h - z3.h}, pn12/z, [x10, #0x14, mul vl]
    udivr z26.d, p6/m, z26.d, z20.d
    bl sum
    add x25, x25, #1
    bl seed
    addvl x4, x1, #0xc
    subhnt z27.h, z12.s, z11.s
    cmpeq p4.s, p4/z, z27.s, z6.d
    uabalt z5.d, z3.s, z21.s
    bl sum
    add x25, x25, #1
    bl seed
    st1w {z10.s}, p0, [x10]
    shsub z2.b, p5/m, z2.b, z13.b
    sqsub z1.s, z1.s, #0x53
    sqshl z8.h, p3/m, z8.h, z11.h
    bl sum
    add x25, x25, #1
    bl seed
    faddv s10, p4, z1.s
    bcax z11.d, z11.d, z2.d, z14.d
    movs p6.b, p9/z, p10.b
    bfmin z4.h, p6/m, z4.h, z14.h
    bl sum
    add x25, x25, #1
    bl seed
    brkas p10.b, p8/z, p7.b
    fmlalt z27.s, z6.h, z5.h[0]
    incd x6, vl128, mul #0x4
    uqdecb x5, vl2, mul #0x5
    bl sum
    add x25, x25, #1
    bl print
    bl seed
    ushllt z8.s, z5.h, #0x9
    smlslb z20.h, z7.b, z6.b
    ummla z9.s, z24.b, z18.b
    trn1 z11.h, z10.h, z6.h
    bl sum
    add x25, x25, #1
    bl seed
    whilele pn11.s, x6, x2, vlx2
    ld3d {z22.d - z24.d}, p0/z, [x10, #-6, mul vl]
    st3q {z0.q - z2.q}, p1, [x10, #0x6, mul vl]
    ctermeq w3, w3
    bl sum
    add x25, x25, #1
    bl seed
    fmaxnm z12.s, p5/m, z12.s, z2.s
    ftsmul z17.d, z3.d, z2.d
    sclamp z9.s, z13.s, z23.s
    smmla z17.s, z1.b, z9.b
    bl sum
    add x25, x25, #1
    bl seed
    sqdmlalb z1.s, z27.h, z2.h[3]
    fminv s2, p1, z10.s
    bfdot z1.s, z17.h, z7.h[3]
    ld1rqh {z23.h}, p5/z, [x10, #-64]
    bl sum
    add x25, x25, #1
    bl seed
    zip2 z5.h, z1.h, z22.h
    frsqrts z12.h, z1.h, z1.h
    uqxtnt z2.b, z5.h
    zip1 p14.s, p15.s, p1.s
    bl sum
    add x25, x25, #1
    bl seed
    fmov z10.h, p14/m, #18.00000000
    saddlb z21.h, z27.b, z1.b
    st3b {z3.b - z5.b}, p2, [x10, x11]
    uqadd z22.s, p4/m, z22.s, z7.s
    bl sum
    add x25, x25, #1
    bl seed
    ld1rd {z12.d}, p5/z, [x10, #0x1b8]
    ssubltb z13.h, z15.b, z6.b
    cls z19.b, p5/m, z12.b
    orn p5.b, p8/z, p3.b, p1.b
    bl sum
    add x25, x25, #1
    bl seed
    uunpkhi z25.s, z26.h
    sqdmlalbt z13.s, z6.h, z16.h
    sqdmlslbt z17.h, z2.b, z19.b
    ld1rod {z12.d}, p7/z, [x10]
    bl sum
    add x25, x25, #1
    bl print
    bl seed
    frinta z4.d, p0/m, z24.d
    ld2h {z6.h, z7.h}, p2/z, [x10, #0x6, mul vl]
    ld1row {z20.s}, p0/z, [x10, x11, lsl #2]
    smulh z17.s, z23.s, z12.s
    bl sum
    add x25, x25, #1
    bl seed
    uzpq1 z24.h, z21.h, z27.h
    orv s27, p2, z24.s
    ld4d {z19.d - z22.d}, p5/z, [x10, x11, lsl #3]
    uqincd x7, #0x17
    bl sum
    add x25, x25, #1
    bl seed
    decb x4, #0x12
    suqadd z18.d, p5/m, z18.d, z5.d
    subhnb z2.b, z18.h, z9.h
    frintn z24.d, p2/m, z3.d
    bl sum
    add x25, x25, #1
    bl seed
    pfalse p11.b
    ptest p5, p3.b
    addhnt z14.b, z25.h, z10.h
    sqshrnb z22.s, z12.d, #0x11
    bl sum
    add x25, x25, #1
    bl seed
    umlalt z24.h, z10.b, z25.b
    st2h {z0.h, z1.h}, p6, [x10, x11, lsl #1]
    sqdmullb z14.d, z2.s, z23.s
    cadd z1.s, z1.s, z13.s, #90
    bl sum
    add x25, x25, #1
    bl seed
    smaxp z15.b, p3/m, z15.b, z25.b
    ld1rw {z4.s}, p7/z, [x10, #0x78]
    lasta s9, p3, z1.s
    aesmc z14.b, z14.b
    bl sum
    add x25, x25, #1
    bl seed
    fcvtxnt z2.s, p2/m, z8.d
    sqrdcmlah z20.d, z8.d, z22.d, #0
    bics p12.b, p1/z, p1.b, p6.b
    fmaxnmp z25.s, p1/m, z25.s, z26.s
    bl sum
    add x25, x25, #1
    bl seed
    ld1rsb {z0.d}, p4/z, [x10, #0x30]
    tbx z6.b, z3.b, z27.b
    xar z24.b, z24.b, z21.b, #0x4
    st3w {z20.s - z22.s}, p4, [x10, x11, lsl #2]
    bl sum
    add x25, x25, #1
    bl print
    mov x0, #0
    mov x8, #93
    svc #0

// Fills the registers from `data`, a vector further on each of 16 times.
seed:
    and x0, x25, #15
    ldr x16, =data
    add x16, x16, x0, lsl #5
    ldr x17, =flags
    and x0, x25, #1
    add x17, x17, x0, lsl #6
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
    ldr x10, =buffer + 1024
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
    ldr x17, =saved + 1040
2:  ldr x18, [x16], #8
    crc32x w27, w27, x18
    cmp x16, x17
    b.ne 2b
    ldr x16, =buffer
    ldr x17, =buffer + 2048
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
    .quad 0x57e7d8e40b7a9bc0, 0xd6705a853ec1309e, 0x8697547c253e4292, 0xe518c93dceb3f7cd
    .quad 0xcb2e42a206e46c3, 0x85a61f90b29fcf95, 0x6e996e9fbf678c5e, 0xf3da60da1e516bb8
    .quad 0xb8da6c23f557ac29, 0x8a1ef785a586df3d, 0x4e956cb74faf3083, 0x9c7ed8c0f98f0ce2
    .quad 0xab57f233cf9ad5d4, 0xfa3f1d245f10dcc6, 0x9e3cca800db5a3a5, 0xb1d1d9db9eb64a5d
    .quad 0x5f1620e9b5907f0d, 0xfc13cd2e1e3cc303, 0x9af0497943d8a579, 0x30ae57fc6cbed9b
    .quad 0x767be357421f9d4e, 0xfb6a791f78ff6317, 0x34ffc14415072f7a, 0x7c221cc136fd9161
    .quad 0x906182674b121881, 0x91f1dc04199a871c, 0x700b76fec1a0a826, 0x9826614f254b5ee0
    .quad 0xd62c4316acda6057, 0x8932c188371a3c07, 0x43fcb7aed16f5fdd, 0x997ab5da8cc25a1e
    .quad 0x79ef5981ac414864, 0x1f1b90d8933c9589, 0x6a9a394ff6cd329a, 0xda303fae62efed16
    .quad 0x18a27afea0c845b6, 0xd1c896469ed5e60a, 0x2a1148a4f4b57835, 0xca1753647c27a4e9
    .quad 0x973a6ebcc194c67b, 0xfc9b4ee8faaf5a31, 0x84cab8a9f0b5c7bc, 0xff4e4a302cf29f26
    .quad 0x9ffaedf1c462940e, 0x8a14a6f6683a7bdb, 0x889f3b3fbf526805, 0x3da586500a8ffa0b
    .quad 0x8489486892fea551, 0xffa7500d5ead3c2f, 0x144f52fd4ca88ea7, 0xba1f9126661c2106
    .quad 0xf15cc692112d25e2, 0x528cac842aa3eb1d, 0x894657af7969bf87, 0x249bf226563387a0
    .quad 0xee2415ba5cc2a96d, 0x121f3fa3930d4796, 0x1ba028a0384a18f3, 0xa1826e7d7e4025a6
    .quad 0x4b442153755f7ff1, 0xf36d7a7d3188a745, 0x3302348cbf6e2793, 0x4365b9073f2a8bcd
    .quad 0x6e7f81431a3e06fd, 0xa85f24846bd375c8, 0x8a772589bf0a5b1, 0xcb71fd75ac2e9052
    .quad 0xcdf287c79ecefb24, 0x68d1d8cf14680a34, 0x60d16509faf1be4c, 0xb886b279072bc97f
    .quad 0x807c8a837f5b248, 0xc5a48420b66ffb20, 0x947d8ba77b10fde6, 0xb4eccab172bd905f
    .quad 0x8f8aaa25c0c3f08c, 0x234625aa82cad74d, 0x4635c320404025, 0xa9f65fc20d209cb1
    .quad 0xfd906bcbec16e2ce, 0x52e5688a887dbbb2, 0x9b61f1fd851272e5, 0xa17cf29fd37a3f74
    .quad 0x280b241cac442b8e, 0xb724c3e6c512d230, 0x2f1669b5d5af2589, 0x5578f07bb1f657a5
    .quad 0x163918a619ceaea2, 0xe598009b086fcb8d, 0x5807f456d4d5fcd5, 0x4b15d4101768ae64
    .quad 0xd534cd056f9425fb, 0xd011f08ce3f6e654, 0x7f8d48814c843f77, 0xdb9d592123dbc4f6
    .quad 0x8a4cdfb7841ea703, 0x9d491d00aa580e55, 0xabcb6edd3d2b4261, 0x17e54ba93f5edd08
    .quad 0x15071cca79e9dc47, 0xe21938ea11bac4cf, 0x88bb5fddb327cc5c, 0x308eef83c5be07cf
    .quad 0xb0868b4045f45d8c, 0xa21de00d389774b3, 0x9e8d07d7cd89d9d9, 0x1642dd1e08c714dd
    .quad 0x11fc05c7b476200e, 0x155e1b1fe77807fb, 0xdeb2316944b9bf83, 0xbed41ecb11446186
    .quad 0x9f3e530ad90fcd6a, 0x7662e7d41b0fec0d, 0x7cf827c6cdc7d978, 0x3d9362b29cf5c567
    .quad 0x132b2f470c17bc8e, 0x5ed1b963904c2c64, 0xf02bc8472992ec8, 0x6ccfd13f99314bc
    .quad 0xb8ed396a11aedf09, 0xd3bbed708673e45b, 0x598b2b25aeba1c3d, 0xb2f08f19751ce768
    .quad 0xfb03e30b889cc6b8, 0x33272dafbd4ea306, 0x9a77312c44a247e8, 0x73502df44431bd31
    .quad 0xe43715ec2309f0b, 0xf350f27736f31801, 0xf222de3ebb559c93, 0x2345e700618bb880
    .quad 0xe7108ffe9972432, 0xb44d7a09c7280530, 0x644fbf224591bc04, 0x32431a101b785bff
    .quad 0x921d79817d72b51b, 0xcb55e7879d021d58, 0x32b2d3e88c9b4084, 0x20300028a860e2ab
    .quad 0xb374e336e730eb94, 0x2954a3076a30c952, 0x5a5b4506f4e1ee58, 0xef5c4453b9daad6e
    .quad 0xfb593d02fb323562, 0xb45fb3e66c22feed, 0x5efb544cf36d0068, 0xb7d3e4bde82d9314
    .quad 0xb02f5353d0a7feb4, 0xa0788e9a46866596, 0xd2b089a3f35128fa, 0xd5c8a2f508877783
    .quad 0xc518e9bfae19f991, 0xa0f4761102b4bdb3, 0x66c22de99114d71b, 0x981267556cc8dc61
    .quad 0xb255f65357726a12, 0xe590d7d428c1df30, 0x3838a715945f4264, 0xe727fbce653e98a0
    .quad 0x46b4ab82dce025a3, 0x89676c0960d37f94, 0xdf697f502a9b2643, 0xf61a47cc3a994668
    .quad 0x70ffb882fcab6a79, 0x8f006b38cbd3d0da, 0x707d56bbbfdb0e0b, 0x89757f371d806e21
    .quad 0x793dbef2c1615a0d, 0x5686af69e98d30ea, 0x7676bd72b51df193, 0xd36d6e640e9dbfbc
    .quad 0xe8201732c2b39b7d, 0x778f71f1faf86ce2, 0x8683e84cebe12c69, 0x9897e5688a6fa04e
    .quad 0x7cd27457c3208631, 0x82f4574449cbef20, 0x952a51c1c7f25294, 0xe71a5bc4bf7d07c3
    .quad 0xbff4324fb02a0c6f, 0xd70c593622660950, 0xbe9d3e6e1259e555, 0x9b47be7b7f58ac52
    .quad 0xb843a9fa3c97d3d0, 0x819ce4046a22e925, 0x416db2b922fa74be, 0x24ddf488e9527665
    .quad 0xfff7b5fb4ec8e558, 0x9fa643440d95e2b0, 0xb6d42b8349742c38, 0x59309dcffade0609
    .quad 0x906bcfdb49d82b21, 0x9b6774c37fd72c36, 0x7c00ebedde3d6d7f, 0x162c53abbe86ea0a
    .quad 0xf1ccd01aeebb1b46, 0xd32e3d5545d274ce, 0xcd8e5e83eb2aa448, 0x6252cd7ed980ed29
    .quad 0x508121bd63bd7b24, 0xbee0c07dfe6c5951, 0xae5ee845c8e7344a, 0x43d0d342c3490c2e
    .quad 0xfe34a5ab4d15e9a5, 0x3382d8a5518e56df, 0x5a48933256e9cf40, 0x283de7298160cae2
    .quad 0xde46040bbc86a834, 0x3edd51f1ffe12fbd, 0x2c6b8014163ea20c, 0xd20f972c47e3ae9e
    .quad 0xd4441d865472e0a8, 0x1999a8416f95cb68, 0x97a5187d09bc0b81, 0xc121129d885a7c7e
    .quad 0x5738e7d093ea155b, 0x343c4dc5fca18893, 0x537bf6432dabe982, 0x4265f32f4fde257c
    .quad 0x7e965fd5e8b769e2, 0xb1013fa0a14754ee, 0x24488191b339c742, 0xfc8ca3c6e478634b
    .quad 0x56994b90b3b73715, 0xf2816c38f8f78c94, 0x7c2c4d11afaa4c71, 0x332d8ff04e0e9284
    .quad 0x24135616b9907c0, 0x531bd50a0742149, 0x21e9cea3db5f8f87, 0x4d51d8a614515811
    .quad 0x2a27d912e58a5b66, 0x75174c39e69cac79, 0x3925047cafe62b3f, 0x1c8cb959f3bc51ae
    .quad 0x67a7f96119d22368, 0xbac6176f2851c55a, 0x4ed90eeda6b7274, 0x7e1bfd13d8b8f684
    .quad 0x302d9fbdf63aba38, 0x4129f30837142667, 0x5af45b38d4617b15, 0x1c137ba001000b4
    .quad 0x3650d916738f802b, 0x7727991e44638438, 0x7eda4306e8d96f58, 0x858114abaeeaf2ed
    .quad 0x96d68b8aeac20623, 0xf956778641666431, 0x3753de580d9b437e, 0x605626da59cb206c
    .quad 0xfededa1071c314ef, 0xdabe46c18dc389b2, 0xa6d11410e1e9a33, 0x91e692ff796fe7ef
data:
    .quad 0x7f800000bfbc49ba, 0x800000007f800000, 0x7e0140493af0d462, 0x410041007e014100
    .quad 0x7f7f05ffff80807f, 0x303c6ff08030f08, 0x4ce59f988b906385, 0xa531263c1fc8d462
    .quad 0x3fc000007f800000, 0x8000000080000000, 0x54a97e017e014790, 0x4e254cfa7e017e01
    .quad 0xffff0e09ff7f807f, 0x770b8080cf8080e7, 0xc004851eb851eb85, 0x13b317233
    .quad 0x7f8000007f800000, 0x7f80000041e6b852, 0x7e01cc8bc6dd7e01, 0xc0e0410040497e01
    .quad 0x17fff7fff80ff01, 0x80cf1effd2ffffef, 0xc032e978d4fdf3b6, 0xa30f6c97acbc0b6e
    .quad 0x80000000c0f3851f, 0xbecac0833fdc0831, 0x44674049d4c94100, 0xc8674100c639c0e0
    .quad 0x7fff800d0e8033bb, 0x2390e7f7f217fff, 0xe7ef3325, 0x91780debf60f8fad
    .quad 0xc1826666bfa126e9, 0x3fe645a2bfa47ae1, 0x410040494049d4ff, 0xc0e0c0cac0e04049
    .quad 0x701ff80077f3e7f, 0x80807fff0fff7fff, 0x66e31899, 0xd678cf694631e99c
    .quad 0x800000003fc1a9fc, 0x7f800000c0370a3d, 0x7e0141007e014049, 0x4049c0e0c0e0504d
    .quad 0x7f067f9d7f80f1ff, 0x7fff7f8080ffff06, 0x82e4e2bffdd1b17c, 0x4725425a
    .quad 0x3faf5c2980000000, 0x3fd851ec80000000, 0xc7b250bb7e01c490, 0xc0e0c56e40494100
    .quad 0xc37ffa10b317f80, 0x19e800fff808080, 0x5948c99993d3b98a, 0xc02be45a1cac0831
    .quad 0xbf20c49c80000000, 0x3fc000007f800000, 0x41004100d436cea9, 0x7e01bef4d3417e01
    .quad 0x808080ff0a7f037f, 0x7f02ebff0dff020e, 0x404048d4fdf3b646, 0xb71148ca301a390c
    .quad 0x7f8000003fc00000, 0x3fc000003fc00000, 0xbb3d40492dfe4049, 0x4100c0e07e012e84
    .quad 0x80010e93ff09a27f, 0x57f8e7f7f7f0aff, 0xc03e09ba5e353f7d, 0x12e6490a4
    .quad 0x41e80000420dd70a, 0x800000007f800000, 0xc3e47e0143b8c5ec, 0xd001c0e0c0e04049
    .quad 0x97f7f807fff7fa8, 0x7f7f08890dff807f, 0x51138a5f, 0x288690b06f222a15
    .quad 0x3fc000003fc00000, 0xc216d70ac0c8a3d7, 0x3897361ac7f345fe, 0xc0e0d4b04100b987
    .quad 0xc17f807f067f7f09, 0xff017fc680ffe309, 0x1b670fe7, 0xc04392f1a9fbe76d
    .quad 0x800000007f800000, 0x3fc0000040a23d71, 0xcaf840493abd4487, 0x410038ba4049c528
    .quad 0x67fff800e7fff0a, 0xff7f0b040ee78080, 0x15088f74c, 0x8cc05677
    .quad 0x3fc000003fc00000, 0x3fb6c8b43ed70a3d, 0x38b17e014049c0e0, 0x7e0140494100c0e0
    .quad 0xff807f7f0e7f7fff, 0x2a072bc0e80ff7f, 0x1b7a82cb4, 0xa80cfa0083a5be2f
    .quad 0x8000000080000000, 0x800000003fc00000, 0xd0f5bfdd41003030, 0xc414bb57c0e03b75
    .quad 0x80ff0c0d0a808002, 0x2ffffff7f80ff7f, 0x742807a577f9611a, 0x1492e48b0
    .quad 0x7f80000041a4e148, 0x7f800000bfa6a7f0, 0xc0e0d44ac0e026ae, 0xc5117e01c0e04100
    .quad 0xdb069fc87fff0080, 0x3c10d80037f8080, 0xc015b851eb851eb8, 0x17b7c8af1
    .quad 0x3e5e353f80000000, 0xbfb958103fc00000, 0x410041004100c0e0, 0x7e01c0e0c0e0c0e0
    .quad 0xc00b080008ff8080, 0x7107f7f06ff5a7f, 0x118232d11, 0x51d692a839387ae0
    .quad 0x3fda9fbe80000000, 0x8000000041c68f5c, 0xd4414049c0e0b6e1, 0x3696bcc04049ce7e
    .quad 0x80230f44ff8067fb, 0xbeffb4807f0d7f80, 0x99a3ec5338c1e894, 0x140380de1
    .quad 0x3fc000004126e148, 0x3fc0000041ec0000, 0x4100ba113bb54049, 0x4100c0e03b027e01
    .quad 0x80800a7fd5b0e40e, 0xffff8080ff7f807f, 0x1018ce1ea, 0x9c379ed0
    .quad 0xc1ffeb857f800000, 0x8000000041c828f6, 0xc0e040492b76553c, 0x4100c0e03a554049
    .quad 0xeff07ff7f7fff59, 0xff57f8003808080, 0x403dcbc6a7ef9db2, 0xc03622d0e5604189
    .quad 0x80000000406a3d71, 0x3fc000003fd374bc, 0x4049bb5cc0e0c0e0, 0x4100bb13cf7ad467
    .quad 0x7f0f80ff7f807fff, 0xbff167f060f0380, 0x21be6197, 0x4026f95810624dd3
    .quad 0x7f80000080000000, 0x800000003fcac083, 0xc0c94100c0e0481f, 0x47a63611bef37e01
    .quad 0x7f097f070effff22, 0xff0b4044cf035f80, 0xc02674395810624e, 0x49f51df6
    .quad 0xbfdb43967f800000, 0x3fc0000080000000, 0x4049c5424100d517, 0x410040497e01c0e0
    .quad 0xad01807f7fff8003, 0x4077f8e0300ffff, 0xd3c27deed53617ca, 0xc07a76b11f4b4702
    .quad 0x7f8000003fff5c29, 0x7f800000419fae14, 0x40493a624049552f, 0xc0e07e01a9c7ba85
    .quad 0xff6ba880ffe997ff, 0x80ff00807fff077f, 0x134497b21, 0x400e666666666666
    .quad 0xc21c147b3fc00000, 0x3fc00000bf1d70a4, 0xc0e05059bb194849, 0x3036502540494049
    .quad 0x7f807f078002ff7f, 0x80ff7fffff80885b, 0x403fe7ae147ae148, 0x38abbc05f41ff420
flags:
    .word 0xa3c5ffff, 0x77775a5a, 0xffff1111, 0x80010101
    .word 0x001600ff, 0x0014a3c5, 0x80187777, 0x0011ffff
    .word 0x80128001, 0x003c0016, 0x00280014, 0x10108018
    .word 0x0f0f0011, 0xffff8012, 0x0001003c, 0x3b6d0028
    .word 0xffff1010, 0x00000f0f, 0xc3a5ffff, 0x002f0001
    .word 0x80263b6d, 0x8004ffff, 0x00380000, 0x8009c3a5
    .word 0x001a002f, 0x80348026, 0x80088004, 0xffff0038
    .word 0x5a5a8009, 0x1111001a, 0x01018034, 0x00ff8008

    .bss
    .balign 16
saved: .skip 2176

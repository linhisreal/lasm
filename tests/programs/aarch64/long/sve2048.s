# exit: 0
# vector-bits: 2048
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
    add x16, x16, x0, lsl #8
    ldr x17, =flags
    and x0, x25, #1
    add x17, x17, x0, lsl #9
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
    ldr x10, =buffer + 8192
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
    add x16, x16, #3584
    add x16, x16, #3584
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
    ldr x17, =saved + 7760
2:  ldr x18, [x16], #8
    crc32x w27, w27, x18
    cmp x16, x17
    b.ne 2b
    ldr x16, =buffer
    ldr x17, =buffer + 16384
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
    .quad 0x2cc010381f2169c3, 0x9b6174bd85ed6593, 0xfa2ba181fcf9952d, 0x3eef5ff4723b1cbe
    .quad 0xd105183e442c565b, 0x5ff0bbe47210a879, 0x44ea35921b1c068a, 0x84e648322109db46
    .quad 0x17519c622f586e28, 0x7fad4cb4d1d0cad7, 0x371cf249f037b5ff, 0x83964f130e24c7c
    .quad 0x72cd28dbacec83d1, 0xd121c4292ec75f93, 0x2d4cebcc5b13d1ee, 0x512fbba64308b843
    .quad 0x21ba1bbd423e7be2, 0xa1a0336c3245bc1c, 0x29a1183af0fd6384, 0xa62326194ce73e19
    .quad 0x1f0d5271e71b4c8b, 0x715c8dae48cdd9a5, 0x91b74f2910f8b065, 0x812eb1875e81982b
    .quad 0x1eef61fef4158aeb, 0x109324f510f5253d, 0xac7295d6bc7bace7, 0x80ae0167bfeaec16
    .quad 0x1932f828904adf2, 0x9c5184bccf8cf398, 0xc7a2c988305b7101, 0x7dc86d584d7ab97f
    .quad 0x1243afe1635864f1, 0x3ca04a478524dfb7, 0x8024d8d4583f7238, 0x739aebc9a821dc1c
    .quad 0x1897f87b65341c71, 0xa6c1acd2652ed8f3, 0x2a0576f66783aba0, 0x75565f6948d7f081
    .quad 0x52fb3b355eccd250, 0x62c2548257790eff, 0x8efa3b9e92d3b20f, 0xdd156ed1e44f4478
    .quad 0x8f15dc7cb6d823b1, 0x698f6163681eae35, 0x1e883458560c1f0d, 0x6e7e45e108d512c
    .quad 0x7efa3c662d447206, 0x8695bdded9bbb62a, 0x6b438aefc6c30f8d, 0x888f30a26a272287
    .quad 0x21d4b9a24ca6f86e, 0x534c3f0f26df6ebf, 0xbce0bfe9ca2b83f4, 0x3617826d97607267
    .quad 0xe1b588b94db52d40, 0x77270e00450b1296, 0xb396e109b1b5dd5e, 0x37109ca4e80b5bad
    .quad 0x28156d6997fca2b8, 0xade127da0fc08e01, 0x6fba160e6d1670d, 0x77b86491e5e49f85
    .quad 0xf910fdd8e9544f65, 0x664cdea3acf55008, 0xc9299a1043151767, 0xcdf3ebee31a49689
    .quad 0x672d7e660acf24bb, 0x704553c5557d7863, 0x3ac47d7e6a13264f, 0xa1093d35a38987c5
    .quad 0xfb1d1b719f7be186, 0xb3986c5327c4e636, 0xde07e0f56ff21520, 0x15d31be27d210252
    .quad 0xb719c311a468a25d, 0xfec06a4a8f2f127, 0x23ce76ff439d6f7e, 0x28262bd7fcba6f0a
    .quad 0xd48e5290680f8e68, 0x5945aba59c9d85c0, 0x407c46d0ed8c4d37, 0x5629b75e1c03109c
    .quad 0x7699099c43588126, 0x8b812004721c2ad0, 0xf3494b21e2bb108a, 0x91f605998a11e7f5
    .quad 0x23722f195344fcf9, 0x805103d158a3794b, 0xd502f364d3363a2d, 0xe8867fb943cbdc4
    .quad 0xa00670cc032e7c47, 0xb95ab7d5cf939eb4, 0x8a506c8c4c93a353, 0x2cf5bd042982a6c6
    .quad 0xe12b5ddab039dab2, 0x802bbe1916f557a9, 0x7fd73a9ffbcb83b7, 0xc4dce36f99811f48
    .quad 0x47f666e5dc9f5519, 0x7d556b243db86491, 0xe42f49c2402d8ef, 0x74dd2cfa3bc3303b
    .quad 0x91a6af9875c7c5ed, 0x851f883356f87e0b, 0xb94bf873387f068b, 0x5a40ca038baff9b4
    .quad 0xd002f33b9eac98d7, 0x1c5a81df94dfcd7b, 0x887966e3e52c6878, 0x5c7d2e44d646da6c
    .quad 0xa7d0875b3b62e03a, 0x4b14163f7f7683a9, 0x784f0777a6c24e87, 0x51749d7da06ae854
    .quad 0x15beed9b8efde7eb, 0x32df0d63594c9332, 0xb002f9f32487febd, 0xa0acd3c2ac526ebe
    .quad 0xd49c391937f177de, 0xb2fbf47a57230358, 0xf60ff6e5788d5a52, 0x77a540ae8057b90a
    .quad 0xaf304e5b36e6aa2a, 0x4a51a6597f989f19, 0x8b4953c6023134f3, 0xbc15a0a91f27327b
    .quad 0xcc94a04729b788a3, 0xdb684cb2ac82decf, 0x60018f9b7ae07dc1, 0x814d205cd96e9c17
    .quad 0xdf54dd6cc6bdf965, 0xdafeff949382fdfd, 0x1147f089c9e246d8, 0xa784811e67d50598
    .quad 0xb73461c10210a723, 0x3f3cf9ecff4082bc, 0xb4eb16e16c81aa17, 0xa8a1a48f521ab430
    .quad 0x1a0c21127eaab5c9, 0xd7a27219850e4350, 0x6e1466998ee65e47, 0x661e78125c97e4a1
    .quad 0xadc0f5963206142a, 0xc932e87cbe796fb8, 0xee871e1518be5556, 0xd70b5050f2215a3f
    .quad 0x91d0c212fa70fbd8, 0xa6e7390ef9bd2d1b, 0xcc7ace32fe3067c3, 0xa2cca5ad657f3c68
    .quad 0xe65214d06c2e854c, 0xc16e3b36e57f1297, 0x46b1e6040c4fc664, 0xb8215993acff3209
    .quad 0x4287b835c6eeb, 0x1ea18e16ecf87331, 0x70c62e710a341b57, 0xc5a4f34d0b5ed6b9
    .quad 0x7a10f9c86bcd5a17, 0xea8be8095a6ce320, 0x5d7c2a6b4c7b4c6f, 0x8000650068cddf4b
    .quad 0x6765b12d75bd8b7d, 0xc718f5e6841dd165, 0xe11191e4efe11619, 0xb7658ae6b25cdf03
    .quad 0x78e74a92943a1f98, 0xbcae546facf3d755, 0x36a4802e10d1e02e, 0x6137fe219f1c4ac
    .quad 0xa177466e7b0bb068, 0x10945f3c130b30ce, 0xba6aa3ca42c796b8, 0x99bb3d87993bb328
    .quad 0x3fbac0a4275dcd5, 0x3dbfaea812bcc0, 0xd34207a4debfc3f1, 0x2810e638fe095705
    .quad 0x73e6e50c23b7308c, 0x440c8852972e14a0, 0x435a1d7434df656b, 0xbc49a9144a51c069
    .quad 0x37a18bdc46a7f9bb, 0x9179a1e7d4e52b9e, 0x2b6f0aae0c5db9a1, 0x26deddb88d0ec9
    .quad 0x29b9835b24abcbcc, 0x6c6f3f6000454b9, 0x83ed5ef0bf462731, 0xecf30abf4af5bedb
    .quad 0xc80a2d51e8df54b0, 0x863e59394dd007ab, 0xadc7674980e8fa95, 0x34aac4afa9703c1e
    .quad 0x686b3a250f7484d3, 0xe88b00b0980cd7c3, 0x9a8a9a2d52fa12d6, 0xcd470d1abf5f1a60
    .quad 0x523e097b475e533c, 0xec2984f58a65b958, 0xefc78b8e3326a0d1, 0x882e00cc52f633d1
    .quad 0xdc0d5a016ff185cc, 0x9b66d3aa0ce1dd56, 0x6a6ec94171c0e8b0, 0xf07f1bc9ee522b90
    .quad 0x1c33015ecce0b60c, 0x47943c3f681ef083, 0x4c14e2195596d3ad, 0xdcbcbf20a16da0b7
    .quad 0x6c3661cc65b9f43a, 0x5831cd2bda1434b9, 0x1c0d5485a370b452, 0xfc86545a6b8dc664
    .quad 0xf62398fa9e8bf75c, 0x8b7a4af1fca804c2, 0x19ab4ae05f087172, 0x4ebadf9a937c490b
    .quad 0x3ffbb45a375acb28, 0xf7bde3f692406d6e, 0x69ce339b41bc90d6, 0x4a024e449627d1f5
    .quad 0x507798e0123146f3, 0xbf3f444947c0351c, 0x286fa480aecb2f51, 0xc2b76f63ad46d5b0
    .quad 0x6b47ba0f607553c9, 0x43900715b65ad513, 0x499a709fd501a803, 0xb37106994c0e1d86
    .quad 0x30f49aa2b0561101, 0x4c22bb0d61c9ff4c, 0x9996274b2a1027ea, 0x60007b4398b30f64
    .quad 0x67ea025576b015b2, 0xab9ee12ea8c5438a, 0x5d736bf83649a6f9, 0x1a8d4bf5072aafaf
    .quad 0x94f33fa3affff430, 0x76a3e8175fad7426, 0xea8ed08f92ccb367, 0x6a578989baee48d
    .quad 0x3dd74c0d09786049, 0xd7f4010aeac10a71, 0x63b8947f590c8231, 0x351842a5c593848a
    .quad 0x380af0c95e855457, 0x8882de162eecc1a7, 0xa01b82681b75de3c, 0xecc54d355352bd54
    .quad 0xbf26826ac0c2c1b8, 0x15ccac829082ba93, 0x2dcbc05c18dd7778, 0xaeb9e2a1e4c5979
    .quad 0x3fe092748e3a5016, 0x586ccddd74cab763, 0xf53acf6e30cf3676, 0xbbf97f62f04f0f19
    .quad 0x600f230fda31b588, 0xc7a45b4d7ac8bfa9, 0xa7a8a4b931512ba5, 0x4930d4aa8d3536b4
    .quad 0x8acb003d756346bb, 0x8a4ef71d63e918a7, 0x4bdcecd3d71dae0e, 0xc03e3c23a3358d51
    .quad 0xd96228bc44defc61, 0x763b0d099c7392b5, 0x5d911b2825af0c20, 0x3f847b35ba6742f
    .quad 0xe650673510b68063, 0xdb108cf826f591b5, 0xeb5cf8e77dd93b92, 0x910e92815c39c16f
    .quad 0xab3bfa15db310805, 0x8b8bd0de318f3e92, 0xeb6f8ba187f66662, 0x9bcb405583403b87
    .quad 0x443b39fa5e2c5e1a, 0xc73f5c9c0aa7dff7, 0xb1f5ec522cf73b47, 0xdd95f8c69358f782
    .quad 0x94ba1a82a0f69598, 0x946ead92c4c7cce7, 0x41ad316cf4bb9bd7, 0x3fea2d701e47285e
    .quad 0xda4a23f214c91d7c, 0xb40c037b321788a1, 0x5e461610829e9cc3, 0xbae33d5689861db8
    .quad 0xe833f5be79b3e0eb, 0xfda65ed6cafe3d71, 0x54ed739fc0a1292, 0x8b3af7ae8a171c50
    .quad 0xf89c842e32a1dc15, 0x82a883ac738ecdb7, 0x8cf83501e9ed645c, 0x749edb9a3b3f954e
    .quad 0x79402c3e19054a3, 0xd8ad2b11010190bd, 0x180e644a880cef25, 0xadd78c4c0bcf9f9c
    .quad 0x53e5f782e274f247, 0xe4b7e2bcef9a2b6c, 0x3a409bc50a6480de, 0x1c06c59d90455c46
    .quad 0x680dc84fce3112b1, 0xdf3a523d705ee42c, 0xd7a668a5bfd9e311, 0x678be4c3a81d9b2c
    .quad 0xb1fb8e0ec7fd5e37, 0x2d6dd070f9a9e709, 0x9d0556c64e55aaf9, 0x5f425d0e2778114d
    .quad 0x81af1c35937a7291, 0x1c4733b013808157, 0xfc44cf7498c27477, 0x5c31dfc198cd49ec
    .quad 0xf6d23ea996004e0, 0xcb99f362c692c8c, 0xba1d258360406dac, 0xdc6102e88873e831
    .quad 0x8c7e7a1e10f08995, 0xaf8db9dfc12f7b4, 0x43ae441f7d118d6, 0xfae7b796c3471f6e
    .quad 0x1e2d5302378c7c5e, 0xcde68cf0c13706a1, 0x75f9e92603357d0d, 0xcc96e6eedeb23dc0
    .quad 0x4140bd9be3b99a67, 0xe7ed34ff7050564, 0x1f226db731af3337, 0x7bf4ed4795a0846e
    .quad 0x134348c063770f3b, 0x7a5fa5e5653e1d92, 0xb925ff602b6b5a88, 0x722aff1e18ca13a8
    .quad 0x9819dc51eb6b9b6a, 0xc5a184ee7bc2b90c, 0xd6608dbb329cc127, 0x9a54314aed5d31f4
    .quad 0x2265682fac642324, 0xb36f30c2d75c6a8b, 0xb707218bb85e45d7, 0xbe6f02baa7885a5b
    .quad 0xd22caabc80ed5440, 0xf6dbcd739ec0a983, 0xeb2ddca0a16b814, 0x6813708891284374
    .quad 0xd4ead479c717e8e3, 0xd1868f0c99c02962, 0xff5232f4ac44e52c, 0x9034c6d503a5b5a0
    .quad 0x52053fd2cdfd4278, 0xaf1f7fd5601bf2ac, 0xf842dc7ccadbb121, 0x9673c40dc7492ddd
    .quad 0x574c3431342b8f1c, 0x51e5df6c0ecae3fc, 0xb0c89dfcb6dae6bd, 0x892c08cf0dcf289
    .quad 0x60fa223d6f0dbf60, 0x39d783a2e3181825, 0xc70f3086620c4551, 0xfdcf3b71ed55cd9e
    .quad 0x998bc010c0197a5f, 0xde3288616948d2ea, 0x7010d8e7414e4e9d, 0x794fdbbcf1c9282c
    .quad 0x4ba973fd7d0f1fe1, 0x3e440c4d6a045b, 0xbdff366fa0ecf09c, 0x369c338501eb89eb
    .quad 0xeaadce737d1c197e, 0xdc65e033c6d10fa6, 0x608e02c17176181e, 0xe2d8f1f0d095c2f3
    .quad 0xe4a3b72a113722cf, 0xd2d3a01835112a7f, 0xa3dd767eda522dd3, 0xe103b1efd3cca08d
    .quad 0xb2bf6f62d78564ce, 0xd380c11a376d3657, 0x329dda9ac7a6dcae, 0x5ac66d068774ad57
    .quad 0xef789d0530b1cbca, 0xe1184fc6ed5f9f03, 0xff67d6113499383c, 0xeaa1b9a14003c07b
    .quad 0x4d0ee2f60717fc0e, 0x40089003791b06de, 0xca1c85e9bb1049db, 0x2307e4cffb7c73a1
    .quad 0x2d2bb3b93a1e9d2d, 0x9ce54f0347554ed7, 0xf05b7e86bedea8f1, 0x94cd03393023f6e7
    .quad 0xda6b187830d281c5, 0xc4e22fc4743a41ab, 0x1829580e1f72eb94, 0xeb391c7a6ac8d9f9
    .quad 0x73f6683755685c35, 0xa45b91a31ced6ad2, 0x674d53f15011ff68, 0xdd7cd5e55180db6d
    .quad 0xd6b3ac9a55f12c46, 0x80a66f6232682d0d, 0x5aca9adc7cf18a4f, 0xbc2a8695ac4d918a
    .quad 0xe86f8d879ada0117, 0x76f736a067a2249c, 0x9ed01db2ba23b619, 0xaf5e8854b8163803
    .quad 0x6fc2f761ca613294, 0x9b20f14a83876ecc, 0x48b6b67db2ce42b8, 0x92c527dafeaa2346
    .quad 0x59e55068afa22b03, 0x13675a880d2564db, 0x9065bc9d1eaed0a7, 0x42360fa21d2c8557
    .quad 0x5d3801f98bbde1a6, 0x6c10eee841ca5069, 0x536cc3afe389bb4, 0x90dbeb3f929541ed
    .quad 0x8e85ba8fd83476bf, 0x1700f8d178d40d7d, 0x9be4e26229bb186b, 0x38dced3b1922c69a
    .quad 0x2393187ed9cbe443, 0x88618504017a8154, 0x23f1d02d6acc277f, 0x3be90f28625e472d
    .quad 0x6ce02b1880ceff8b, 0x29e9470485efada8, 0x540b5b70e139725, 0x72a0c9ad86d2e80e
    .quad 0xad547c4a1655595, 0xd09fa9625f024cd, 0x1bc39f8d0bb40206, 0x855c4e1c592769c
    .quad 0x3d004ef10efa7078, 0x7443946b4280a096, 0xb90a86d6c669843e, 0x5166327ba24e4758
    .quad 0x68102a881eef6e94, 0xc5aac32c7859dbfe, 0x5ba9eb1d71d9bcbd, 0xb7bfd76dfd4ec25e
    .quad 0xcb7bd87336e61a1b, 0x2f2236ae6131c6ba, 0x42c9d9af0b5f10cc, 0x4882cff976129c16
    .quad 0x30c8ad59fcafc9fa, 0x9da976216ada6e66, 0xceec09fea81c8920, 0xa838064a8586d9d7
    .quad 0xcca2f7c8e58e5c74, 0xf58a621093a638ec, 0x94141c965e888f64, 0x968967cd74adfd5f
    .quad 0xb94a5d49f51cf4d8, 0x8a369718e5f54316, 0x6a4a256787c66513, 0x883eb0d5ba0d095e
    .quad 0xf2de453323ec388f, 0xe7d3111a08ee110e, 0x1bfbbcc7ade18849, 0xefbb73d2228f9510
    .quad 0x6627cf3914bb29d4, 0x1e228c045b5d8a9f, 0x58179848b1fe6367, 0xa839c9b584ca2f7b
    .quad 0x86341ba57c9a9407, 0xcfdc67c7e4c49ccb, 0xec22cb1f0e819f9b, 0xdbf20a79ed9135f
    .quad 0x36f15e4cf29000d6, 0x92a3536388709f00, 0x3f51508a29eca49c, 0x5f8092bdebef0949
    .quad 0x723056129ca87ba4, 0x3a1f2a92d41e3dae, 0xc03eef76d54f2c5, 0x25a116d103966a8d
    .quad 0xf9e78dcc9eb3544, 0xfda33c6d0ae90f70, 0x17c1d06a5d38c94c, 0x4e3cb394c3264b7f
    .quad 0xedc01201a61f6b15, 0x7211841fb5fe82a, 0x22b500fabf72fc3e, 0x2691e8456c25ee9a
    .quad 0x5c45b7a6de34eee1, 0xac0dd14a816ac057, 0xe60e3a56e7823afc, 0x138bf8608ff20082
    .quad 0x290166c1d0880f81, 0xff014347bb20186f, 0xdabc3e47434cef21, 0x20aed7a5274b8f39
    .quad 0x8d7f780cd3d5cbef, 0xb3b77cb324c01f55, 0x5fac771c3dfe69ff, 0xfe19ce06b377bf60
    .quad 0x6c853b5e61231dbd, 0x360db7b8c87f3ef5, 0x868eb3e64831bbd4, 0xbb929fba0d35df32
    .quad 0x8632bac1fa1728b8, 0xcd2f31ad6eda7a86, 0x142c389837930616, 0xdac777f8d880ca2f
    .quad 0x4b8ecfd9af876881, 0xf4afe749c0018e9, 0x6355ab4399e90c61, 0xb9358f02c92f8c54
    .quad 0x1cb00e99878be390, 0x36845c017c9f7255, 0xe74ca81a9a82333d, 0xa5c32cd3d520e396
    .quad 0x66b446cd0447cab4, 0x6a6d9a3a193e0170, 0x9a99344e9dff486d, 0xd8c0aa034e213689
    .quad 0x5beb7b6e09f501d7, 0x58fcca088a05c603, 0xf95b1781fafc3cba, 0xbf04e2797156eb7f
    .quad 0x72413038c6ba0ee0, 0x4b5e647745b1cccf, 0x783a32f7cf6104da, 0x9ebc93dc93b3a54a
    .quad 0xbdaf8f4b5917a1e5, 0x2f7f721290689474, 0x567f9c60a2ddd5d5, 0xee7188ef6fb06dd5
    .quad 0xf3734d022eb917b8, 0x4ab46d7333db3c25, 0xb1795a98ca6a5629, 0x17694411772d8440
    .quad 0xe36a79eb980aec84, 0xa198941f80df0146, 0x4641749591d1d970, 0x8dd16033138b0862
    .quad 0xf4682624f9c25c57, 0xb7a9bc05828fd38, 0x3ec1309e57e7d8e4, 0x253e4292d6705a85
    .quad 0xceb3f7cd8697547c, 0x206e46c3e518c93d, 0xb29fcf950cb2e42a, 0xbf678c5e85a61f90
    .quad 0x1e516bb86e996e9f, 0xf557ac29f3da60da, 0xa586df3db8da6c23, 0x4faf30838a1ef785
    .quad 0xf98f0ce24e956cb7, 0xcf9ad5d49c7ed8c0, 0x5f10dcc6ab57f233, 0xdb5a3a5fa3f1d24
    .quad 0x9eb64a5d9e3cca80, 0xb5907f0db1d1d9db, 0x1e3cc3035f1620e9, 0x43d8a579fc13cd2e
    .quad 0xc6cbed9b9af04979, 0x421f9d4e030ae57f, 0x78ff6317767be357, 0x15072f7afb6a791f
    .quad 0x36fd916134ffc144, 0x4b1218817c221cc1, 0x199a871c90618267, 0xc1a0a82691f1dc04
    .quad 0x254b5ee0700b76fe, 0xacda60579826614f, 0x371a3c07d62c4316, 0xd16f5fdd8932c188
    .quad 0x8cc25a1e43fcb7ae, 0xac414864997ab5da, 0x933c958979ef5981, 0xf6cd329a1f1b90d8
    .quad 0x62efed166a9a394f, 0xa0c845b6da303fae, 0x9ed5e60a18a27afe, 0xf4b57835d1c89646
    .quad 0x7c27a4e92a1148a4, 0xc194c67bca175364, 0xfaaf5a31973a6ebc, 0xf0b5c7bcfc9b4ee8
    .quad 0x2cf29f2684cab8a9, 0xc462940eff4e4a30, 0x683a7bdb9ffaedf1, 0xbf5268058a14a6f6
    .quad 0xa8ffa0b889f3b3f, 0x92fea5513da58650, 0x5ead3c2f84894868, 0x4ca88ea7ffa7500d
    .quad 0x661c2106144f52fd, 0x112d25e2ba1f9126, 0x2aa3eb1df15cc692, 0x7969bf87528cac84
    .quad 0x563387a0894657af, 0x5cc2a96d249bf226, 0x930d4796ee2415ba, 0x384a18f3121f3fa3
    .quad 0x7e4025a61ba028a0, 0x755f7ff1a1826e7d, 0x3188a7454b442153, 0xbf6e2793f36d7a7d
    .quad 0x3f2a8bcd3302348c, 0x1a3e06fd4365b907, 0x6bd375c86e7f8143, 0x9bf0a5b1a85f2484
    .quad 0xac2e905208a77258, 0x9ecefb24cb71fd75, 0x14680a34cdf287c7, 0xfaf1be4c68d1d8cf
    .quad 0x72bc97f60d16509, 0x37f5b248b886b279, 0xb66ffb200807c8a8, 0x7b10fde6c5a48420
    .quad 0x72bd905f947d8ba7, 0xc0c3f08cb4eccab1, 0x82cad74d8f8aaa25, 0x20404025234625aa
    .quad 0xd209cb1004635c3, 0xec16e2cea9f65fc2, 0x887dbbb2fd906bcb, 0x851272e552e5688a
    .quad 0xd37a3f749b61f1fd, 0xac442b8ea17cf29f, 0xc512d230280b241c, 0xd5af2589b724c3e6
    .quad 0xb1f657a52f1669b5, 0x19ceaea25578f07b, 0x86fcb8d163918a6, 0xd4d5fcd5e598009b
    .quad 0x1768ae645807f456, 0x6f9425fb4b15d410, 0xe3f6e654d534cd05, 0x4c843f77d011f08c
    .quad 0x23dbc4f67f8d4881, 0x841ea703db9d5921, 0xaa580e558a4cdfb7, 0x3d2b42619d491d00
    .quad 0x3f5edd08abcb6edd, 0x79e9dc4717e54ba9, 0x11bac4cf15071cca, 0xb327cc5ce21938ea
    .quad 0xc5be07cf88bb5fdd, 0x45f45d8c308eef83, 0x389774b3b0868b40, 0xcd89d9d9a21de00d
    .quad 0x8c714dd9e8d07d7, 0xb476200e1642dd1e, 0xe77807fb11fc05c7, 0x44b9bf83155e1b1f
    .quad 0x11446186deb23169, 0xd90fcd6abed41ecb, 0x1b0fec0d9f3e530a, 0xcdc7d9787662e7d4
    .quad 0x9cf5c5677cf827c6, 0xc17bc8e3d9362b2, 0x904c2c64132b2f47, 0x72992ec85ed1b963
    .quad 0xf99314bc0f02bc84, 0x11aedf0906ccfd13, 0x8673e45bb8ed396a, 0xaeba1c3dd3bbed70
    .quad 0x751ce768598b2b25, 0x889cc6b8b2f08f19, 0xbd4ea306fb03e30b, 0x44a247e833272daf
    .quad 0x4431bd319a77312c, 0xc2309f0b73502df4, 0x36f318010e43715e, 0xbb559c93f350f277
    .quad 0x618bb880f222de3e, 0xe99724322345e700, 0xc72805300e7108ff, 0x4591bc04b44d7a09
    .quad 0x1b785bff644fbf22, 0x7d72b51b32431a10, 0x9d021d58921d7981, 0x8c9b4084cb55e787
    .quad 0xa860e2ab32b2d3e8, 0xe730eb9420300028, 0x6a30c952b374e336, 0xf4e1ee582954a307
    .quad 0xb9daad6e5a5b4506, 0xfb323562ef5c4453, 0x6c22feedfb593d02, 0xf36d0068b45fb3e6
    .quad 0xe82d93145efb544c, 0xd0a7feb4b7d3e4bd, 0x46866596b02f5353, 0xf35128faa0788e9a
    .quad 0x8877783d2b089a3, 0xae19f991d5c8a2f5, 0x2b4bdb3c518e9bf, 0x9114d71ba0f47611
    .quad 0x6cc8dc6166c22de9, 0x57726a1298126755, 0x28c1df30b255f653, 0x945f4264e590d7d4
    .quad 0x653e98a03838a715, 0xdce025a3e727fbce, 0x60d37f9446b4ab82, 0x2a9b264389676c09
    .quad 0x3a994668df697f50, 0xfcab6a79f61a47cc, 0xcbd3d0da70ffb882, 0xbfdb0e0b8f006b38
    .quad 0x1d806e21707d56bb, 0xc1615a0d89757f37, 0xe98d30ea793dbef2, 0xb51df1935686af69
    .quad 0xe9dbfbc7676bd72, 0xc2b39b7dd36d6e64, 0xfaf86ce2e8201732, 0xebe12c69778f71f1
    .quad 0x8a6fa04e8683e84c, 0xc32086319897e568, 0x49cbef207cd27457, 0xc7f2529482f45744
    .quad 0xbf7d07c3952a51c1, 0xb02a0c6fe71a5bc4, 0x22660950bff4324f, 0x1259e555d70c5936
    .quad 0x7f58ac52be9d3e6e, 0x3c97d3d09b47be7b, 0x6a22e925b843a9fa, 0x22fa74be819ce404
    .quad 0xe9527665416db2b9, 0x4ec8e55824ddf488, 0xd95e2b0fff7b5fb, 0x49742c389fa64344
    .quad 0xfade0609b6d42b83, 0x49d82b2159309dcf, 0x7fd72c36906bcfdb, 0xde3d6d7f9b6774c3
    .quad 0xbe86ea0a7c00ebed, 0xeebb1b46162c53ab, 0x45d274cef1ccd01a, 0xeb2aa448d32e3d55
    .quad 0xd980ed29cd8e5e83, 0x63bd7b246252cd7e, 0xfe6c5951508121bd, 0xc8e7344abee0c07d
    .quad 0xc3490c2eae5ee845, 0x4d15e9a543d0d342, 0x518e56dffe34a5ab, 0x56e9cf403382d8a5
    .quad 0x8160cae25a489332, 0xbc86a834283de729, 0xffe12fbdde46040b, 0x163ea20c3edd51f1
    .quad 0x47e3ae9e2c6b8014, 0x5472e0a8d20f972c, 0x6f95cb68d4441d86, 0x9bc0b811999a841
    .quad 0x885a7c7e97a5187d, 0x93ea155bc121129d, 0xfca188935738e7d0, 0x2dabe982343c4dc5
    .quad 0x4fde257c537bf643, 0xe8b769e24265f32f, 0xa14754ee7e965fd5, 0xb339c742b1013fa0
    .quad 0xe478634b24488191, 0xb3b73715fc8ca3c6, 0xf8f78c9456994b90, 0xafaa4c71f2816c38
    .quad 0x4e0e92847c2c4d11, 0x6b9907c0332d8ff0, 0xa074214902413561, 0xdb5f8f870531bd50
    .quad 0x1451581121e9cea3, 0xe58a5b664d51d8a6, 0xe69cac792a27d912, 0xafe62b3f75174c39
    .quad 0xf3bc51ae3925047c, 0x19d223681c8cb959, 0x2851c55a67a7f961, 0xda6b7274bac6176f
    .quad 0xd8b8f68404ed90ee, 0xf63aba387e1bfd13, 0x37142667302d9fbd, 0xd4617b154129f308
    .quad 0x1000b45af45b38, 0x738f802b01c137ba, 0x446384383650d916, 0xe8d96f587727991e
    .quad 0xaeeaf2ed7eda4306, 0xeac20623858114ab, 0x4166643196d68b8a, 0xd9b437ef9567786
    .quad 0x59cb206c3753de58, 0x71c314ef605626da, 0x8dc389b2fededa10, 0xe1e9a33dabe46c1
    .quad 0x796fe7ef0a6d1141, 0x359ca84391e692ff, 0xa3a0463f97cc18cc, 0x59cb3d5c8fdd9e6f
    .quad 0x15ed6ba59d66b61b, 0x3bb7c33b19093e2e, 0x37fdfa1d12d38eec, 0x20c0d5b4baf4343c
    .quad 0x278ad7245eb62882, 0x7f90a8ba18919a18, 0xc274176bd12e0748, 0x4eb091ee729f1c75
    .quad 0x486378872aebb998, 0x28814cbf772b5b6f, 0x6dcb17d31de8c281, 0xe71790796a5bf62b
    .quad 0x7f5e5ce5c44a2bb4, 0x4689358ef998380e, 0xee4fc238d58078, 0x7bcb6c7c8c655bc4
    .quad 0xed633d18dab236a7, 0x64fce2fee251fa79, 0x2881f2f32c8fc08b, 0x5830c31d6f529cf9
    .quad 0xad275d9bb1b02868, 0x1f1a9cd1804b726c, 0x13ebcf8715cc3ca2, 0x8c9b3f958774689e
    .quad 0x34eaa2ac81520dbc, 0xa773abef79f2dbe2, 0x8c0fdfd92a750675, 0xc53002ea9d313e88
    .quad 0x3a8423ae60a69ad1, 0xf63c349ee81f5eb, 0xb1c65c9d13e108ce, 0x99a64899bd5f89d6
    .quad 0x6cbafee0133eafd6, 0xa896e13d0d52fcdf, 0x358b5596c6e48ca4, 0xe4e9e71ff85b7def
    .quad 0x85970f47d8b664b3, 0x7eadbf99d130a368, 0xa913ad6cf8770748, 0xda17359c2ef85d2f
    .quad 0xe67aaa9c40db35c6, 0x18a159a9c25fec0f, 0x665e644de0c9d2d1, 0x790b57d204e8b761
    .quad 0x150d7e3aa483a043, 0xaf461f83d148eba, 0x759e97bf56b66d12, 0x6a57caa66c7573ae
    .quad 0xda3e85043fd20a51, 0x59e37031b48ee8d9, 0x90cbd30587e5ccc7, 0x7d2be46b84f787e1
    .quad 0xd8c556f1f5856ab9, 0x502de006c19d1fb4, 0x15b06cfcb7bff0d3, 0xca4ac5a1a782451a
    .quad 0xa66cccea4798d014, 0xe42c358c8d85d5ea, 0x1694da7fce6e3be2, 0x78c91b3c0c13fa3a
    .quad 0x7fdbb357ae0f510c, 0xd1fcca20618ed55b, 0x91fd9ebf0e68f7be, 0xa799f8c771681d3a
    .quad 0x1180773e2308d986, 0xb45e5bf25b386870, 0xec184b17488d6601, 0xa19e55f1e39f958a
    .quad 0x5ebbcf69ce6cb898, 0xcb1a234fdd9b523, 0xe97fa019d694518b, 0x70df5fcb1b20da08
    .quad 0xe285448dba4a110b, 0x6e7a3a4632df398e, 0xc94c1f45ba7e318c, 0x140e8645f503dbda
    .quad 0xa2353d2c6a95a78c, 0xffbb2d77e4119f40, 0xbffab7a866735c96, 0xff7a3d026c513ded
    .quad 0x4d06e32a11116910, 0x1034ffecdbfa71fe, 0x70cef529056ef057, 0x78c0676e0ee80788
    .quad 0x2269d2b11e763614, 0x1cae8d8bf335e88e, 0x3dbd8a53805cea9, 0x2bd0d778e810850c
    .quad 0xab987a724eaa759a, 0xda8a7d7191a320f3, 0x1ec9a274d3aa2cf8, 0x150206d33b98dc2
    .quad 0xb1419eec9bfeac, 0x411334b4ea751132, 0xf2068be29cb45f74, 0xce1e6e30e710b3af
    .quad 0x6ba3ed09a1b62128, 0xfe0e02d8445d12c1, 0x5999f3e750d5d6a5, 0xcce6d20447229989
    .quad 0x968cd10b0a861f68, 0x3d08cd8729d00ac4, 0x6ee1511bbcd380e2, 0xa6e6528f6e6cd189
    .quad 0x3e57a833aa30fab8, 0xa4d3d3d15b7a062f, 0xc93458b2a95f75, 0x2800c5cf1cf41e98
    .quad 0x256fe87ae533d569, 0x3607bc77af82611a, 0x7d1a24ae6defc070, 0xf8ad77e5eb7b0b52
    .quad 0x694e24a124d9d852, 0x7ac1d98ed54332c4, 0x22ad2515c4eec1f9, 0x522e5f557eb6e446
    .quad 0x64ffd8c5e78964f1, 0xe2dfa5e47afdb774, 0xed3f7165ea18eaf0, 0x2b9cd8d12db6cf06
    .quad 0xeb79bc4246b6cf10, 0x539adfc148c0d272, 0x7f4ea29a19d3f3e2, 0x21c8879f5c9b461b
    .quad 0x3a343ed27c063f05, 0x25e15b6288b1add1, 0x93ce13fbaac5edba, 0xcf4c8a523579ae5c
    .quad 0xf67fbb1950ca414, 0x78589e602ce16be5, 0x4e3ea627544a6d30, 0xf4417f5d2f30ca35
    .quad 0x139476e25bfda20d, 0xe2b26d9be4e0bb8d, 0x5cbbc91f62e19ac6, 0xa59807b9003e695a
    .quad 0x4877aa0fe7fe58e8, 0xcbd69369083f336a, 0x17bafb6f0b5e3a49, 0xd7a978629b44ef5b
    .quad 0xc38d0c0911403c3a, 0x3c91af69c508a6bc, 0x19fc24890813b918, 0x799cb09892fb10bf
    .quad 0x31bea2f792cc2974, 0xf60a2afdd73dc4c2, 0x967de0c55cf9b249, 0xe762691139892e28
    .quad 0xc5a03ea381fc55f, 0x35c93ac65d6fb3aa, 0xac2ac4e1aedcbc1f, 0xa24379fd029f21a6
    .quad 0x8471170d7eaee3dc, 0x25e49ea4c55c9016, 0xcf470397e7cd5dfb, 0x8a3216a7b2302e70
    .quad 0xed80eaacd1fba636, 0xd07ab865f0bb79e8, 0xc947e556323a2ed3, 0xec21c7af29a33731
    .quad 0x8cb907f8202fade8, 0x582ba42a8f9353e7, 0xeebfa92f732e58f, 0xb9fc4f96391b8f8e
    .quad 0x64a511e3a4756aac, 0xebee2a4970c5ce4a, 0x9ad145604bdd9774, 0xe9e385b9ea43beb1
    .quad 0x6866920c0538cfb6, 0x75afd4b05b83bb37, 0x2ab0cb37132b472a, 0xd711c3557152e827
    .quad 0x103196b10e3f5b23, 0x95cb363d66d7d38, 0xa232620c71f8bf70, 0x901861dfa8e52a9
    .quad 0xcd2ab35e5fe474da, 0x636a1eec936cfbbb, 0xf0d57de255ab5f3a, 0xc44122621948f5a6
    .quad 0xee5e22b97b7eb6c7, 0x2b88c1c1569d6b58, 0xbd17ab631ba4203d, 0xa46e8ca6d74c924d
    .quad 0xd76c8f302ec34daa, 0x5e97e6e9c8bc3969, 0x30efe7c1229bf6c8, 0xa2e60b31fee57620
    .quad 0x2b0ba23810bbd4ed, 0xdbee495c6daf0b4d, 0x997e5fa8612c2e29, 0xdb8bcf1f5a7c25e4
    .quad 0x40f9c6bb2a0fae4f, 0xcba61f4e7081f96d, 0x1d29e185b494ae, 0xb23275baeecfc410
    .quad 0x399edaed271f4806, 0x3e99bc32140cbfd8, 0xd4517b771e423c8, 0x68f686910e2d70ec
    .quad 0xf13635f0683313d7, 0xdfa6974492cd9da2, 0x8dbd8e589ee4c996, 0x2dacd5d8925502d6
    .quad 0x87682b8c04a47708, 0x4741fa7b99e31d5b, 0xe1c3e4dc40bef26, 0x9166bc52fa2b96c6
    .quad 0xdc139e97b96ee0b5, 0xf7d815706d600519, 0x75fdbb75734add57, 0x479c250423b85cff
    .quad 0xf44090d9798159c3, 0xc5a7a170a01f37ed, 0x56f38f60e890e4a, 0x7dde6a3f5888c85a
    .quad 0xeb59b7bd497baab, 0xfa38b20e662905fc, 0x41d1e5c3745865c3, 0xb6e60526d605bab3
    .quad 0x70a3d1aba551957b, 0xbe0162546ebf9994, 0xfe39a5115aed87ac, 0x868054dd6f70a7fa
    .quad 0x876d8cc98162ce60, 0x1b4d1bc703fc8f92, 0x32889afba355a9a5, 0xcfc1c0bb4bf2376c
    .quad 0x1a0aa8961389fc58, 0xb5004759cf772251, 0xcc7a103223d67b15, 0x366af99c11e061ed
    .quad 0x28b7af446434ebaa, 0x3db713ffc8f69e45, 0x4f59d1a73eca20ec, 0x176e5c0ac792e8da
    .quad 0x9a3ad046f1803d9f, 0x871418eed35e0190, 0xc12869e4d6447ac, 0xdbdee3c1e13e8093
    .quad 0x2dc58462aa8da767, 0xbc4165b3a673650d, 0x8b86d544e84e02, 0xe4ef8ce383b43df6
    .quad 0x5fbdad1f387e69c2, 0x1dc13535df72621a, 0x8023b1d7c2710fd0, 0x75f105c0e0b73ac3
    .quad 0x4c8dc05223d67623, 0x888578c0a9eb49e0, 0x4a7103c51838b47b, 0x913a1844bd2750
    .quad 0x7994cba25f93325a, 0xae551aa67d7a2b65, 0xd886f81c2f066e53, 0xd541ccd0af956ad3
    .quad 0x931cbdce6f43fbfb, 0x9156eb80b17450f3, 0x5d8e4a20260578b8, 0x804f077b45271267
    .quad 0x213e8879b2b3bb93, 0xad341c7b79eb26af, 0xcbb7d5db7dd1b984, 0xfba33212e9f1d551
    .quad 0x8b4b5f2845a991bd, 0x840c4e35355c5094, 0xa41ff80f7fd84c95, 0x99b79f34ec8c7a5e
    .quad 0x1fb9a89f8ff9249a, 0x6c1311aa1d93d13b, 0x3458ca9df998f783, 0x7106a9258739e3c3
    .quad 0x95816d037c4188bb, 0xcc29e4cb4cde4a9c, 0x7b6f91dcd1e20d73, 0xd6b8774ba0839c17
    .quad 0x93cff9aed8a068d2, 0x21cd31d4e1e912d8, 0x2a72f0644972faae, 0x235781c5b64e569e
    .quad 0xcbebc24f89ec7191, 0xf2a0643cfb82adc4, 0xe5e90b0385578f3f, 0x4cdc8e07bfae9c8f
    .quad 0x5cbdd0120108767c, 0x30b9bfc8a25c75bf, 0xddbc5ac718466dd7, 0xfeb3e0983a7a59cd
    .quad 0xdedaae91854f4f19, 0xfed620c47849cfcc, 0x62b44335c75ee40c, 0x4c7fc75110bdd5cd
    .quad 0xb9e3d5d1d4309383, 0x8bcbcac13f6fbbe1, 0x8c05f5cb941b5a8a, 0xc70f291e38aeb56e
    .quad 0x6304da63c1c2ff9a, 0xc4970e944186239c, 0xc08996dea368e2c1, 0xea5b40f3087678ac
    .quad 0x20aa34a1f4b6798e, 0x6b029452e8bce9ed, 0x23802678214cb1b7, 0xc5cf78cfbc665bd0
    .quad 0x6d4c1e67e4e19b1, 0x854e504d706352c7, 0xb57774842ffdbe8, 0xeab9817707910c02
    .quad 0x4d0ce69af8f95291, 0x66c1b591fbfc1353, 0xe192cc98483856c1, 0x88078d68b3f71b6a
    .quad 0x401e766abd43dfab, 0xf875273faf6f95f9, 0x68cbb8fd245ad2d9, 0x9d43fd702e7d3f8b
    .quad 0x62fdf39ee712657b, 0xc6d8351c2648518, 0x53c2e1ffe6200ebf, 0x68d8e9268c794ab9
    .quad 0x74a075f77e3517dd, 0x60955618841131db, 0x7cdf9931ae9a12df, 0x7f2d587c93cad96b
    .quad 0x1c8e35b35ea1557f, 0xaa8c693fbd74d4d0, 0xc02e224055ac7405, 0x6c2f7f321859aae2
    .quad 0x39fe2ac42d74d03f, 0x155a707845d9b6a3, 0xcc7c40b911623d5, 0x89dbb20295b974a8
    .quad 0x9d18957974519960, 0xe158eb92d1a97280, 0xb546ac570e7dca76, 0x7cad236fca83e722
    .quad 0xb90785bcd3725421, 0xc446f127e99e8ca6, 0xc3d401faa3145915, 0x87ec834a5faf9a90
    .quad 0x3a9d3cebd952f7e, 0x8cefb169887c74ac, 0x5f560ead650a4279, 0x9622cc01c96e7641
    .quad 0x18483ce6ed218691, 0x52b75e01da0ac238, 0xd0fde81cebdf2e21, 0x404e2092ad058f76
    .quad 0xddd60224f7c06e4c, 0x43f211fb91ba15af, 0xbe49bea203e2176e, 0xad658a4e81aa46c9
    .quad 0x3d2cea5513613cb5, 0x101e622b28b5b4c6, 0x9d4edad6db5872b2, 0x974c06a26ca4e362
    .quad 0x2c7cec619e1e4c0f, 0x46a8d8853ce40dd5, 0xd1ee312ea41937c9, 0xd205cbc1e99d546e
    .quad 0x6e4ee66d1327ccce, 0x5075ad010ab312b4, 0xb8726b93b335d571, 0x21bd478c0daf1c91
    .quad 0x3245b8eb5f46ebe5, 0x418ae210169df7e9, 0xb7767fa6da8bc82f, 0x2718b1b3bd225d55
    .quad 0x733579553754c8b6, 0xb48383c11a5fc904, 0x5fbc4d2a8c0b1cf6, 0x6b8c1d36ca96818e
    .quad 0x5b5dff7d93f0f55c, 0xe5ee2eb16c81d07e, 0xc9e709ccc081a828, 0x1c3df718a7753497
    .quad 0xf5da01ad9f33bc28, 0x7a7149462de9b031, 0x8b1e6eaaf68eac44, 0x3d19c57f8a96b7eb
    .quad 0x9d3fe317a034ab9f, 0xe2b5d6d80ae2df3c, 0x19bcc04923f9ba62, 0x7b319918c1e0c9c7
    .quad 0x6c7575d07e57bf19, 0x1a012b7ab7677794, 0x50a324d02ebe9b86, 0x6a96773c2f89766c
    .quad 0xe2009a6d0b4566ee, 0x5cfceb9e207aeabe, 0x7707f848443cabdb, 0x8c0c9c5146f47a52
    .quad 0x3c0ec825481ffef7, 0xf69290eb78e06f31, 0x46d0609cdfe0873d, 0xba816f7651b41132
    .quad 0x83d8e81ca1b57dbb, 0xfc4d605a388e9969, 0x1372d2ba792f64d5, 0x7bb8a345c2ec0f48
    .quad 0xd71c2506397aa2f4, 0x7e08f52742c7e314, 0x36e6779e6b8062a1, 0x74fb71d536377926
    .quad 0x2fdfc4ec0efdbe9e, 0x373ebeb55e938b85, 0x77aa88960bc4c27a, 0xdddd1a6525300758
    .quad 0xaee177c9b854e253, 0xe542b27c0d8910ab, 0x80630b02c416f489, 0x1b130b5b6b86a541
    .quad 0xb80937168d1a9917, 0x66f142dc48894d49, 0x65d0623185d5b82, 0x80d10772b64c9328
    .quad 0x9e0b0c46fe2c9959, 0x4ea4cb2b58136ebd, 0x32308b2164738e9c, 0x4616cf91d4c62411
    .quad 0x180a9fd1948f3b3, 0x9767208f28752e4d, 0xfc366114f30c5d6, 0x66e864a02c918aaa
    .quad 0x6bb7b0e74e7c77d1, 0x51c5059d6574f5c, 0x2a49cc3e7498b7aa, 0xeee047043987dece
    .quad 0x968e64589be8160f, 0x64a616d673231c68, 0x4a2f0f295d9fb31a, 0x712fe7bb090f3e01
    .quad 0x9b0fdf846a425d, 0xf1fff6ebbdb875df, 0xd957d8692eb31c46, 0x603f54d76326f466
    .quad 0x1ede644bf4b06372, 0x1d09d198e522a865, 0x61400b8eb8a2c394, 0x5b74e2b304700894
    .quad 0xa580a4ef55b94f1a, 0x1520af0230008cd9, 0xeab8d58871e7f96d, 0xc20d7e07d867c21
    .quad 0x7553dbb6ae8d0707, 0xcc8f78d02526d0b2, 0x95ea049657454eb1, 0x698a2665e644b980
    .quad 0x857e3a24ac5bc561, 0x96fb95aeaadd3b5b, 0x2e21342ac30fa767, 0xdef56ac235067109
    .quad 0x88c979cad6cf5f66, 0x2011de866b0d357d, 0xebad3ccc244ab7da, 0x8d5c0d13d9b19c44
    .quad 0xffbd995569dd91d9, 0xe1c4339e9cdf0e2f, 0x4da64e09f22003f3, 0x313f13d47563f8b
    .quad 0xfbed338f030fabdf, 0x1f36a13f199dcd64, 0xea91be6847a61b24, 0x9dbeac79aa3b0f2a
    .quad 0x29e7af8b658d00a6, 0x9ff04b0eda1b7b9a, 0x30da009b459370, 0x2e7f3a7129873b19
    .quad 0x7befbbb88c70c691, 0x850c57a7bfcd16db, 0xcb09c678b38e50da, 0xf294c2e85e2ae2c4
    .quad 0x3a30038dec8a735d, 0x85c15743b5ce1387, 0x7228e98b29e5a6f4, 0x82d0f889fc95f509
    .quad 0x1d9b2bebca292b68, 0x119151da0856aa00, 0x359e9a0953cf2e68, 0x5b273ae027ab227d
    .quad 0x80d41962bd9fd943, 0xa381185d8d8517da, 0x333493f6e51633d7, 0xa960a2070abbc077
    .quad 0xdfc85aa9ae5b459, 0x895c6ee26e1d577f, 0x4838858ceabe4e25, 0x69472472a291a3f8
    .quad 0x97e1fccea6f6adf0, 0x54a8c119c58968d2, 0xb3838c5c56bba73f, 0xfc516527235b4083
    .quad 0x7ce0e3295509249e, 0x4279c2da060724c8, 0x8a9da569063bafa6, 0xf72258f3738dd8a7
    .quad 0x320ceaf83d317398, 0x94d95ba9a63dde0, 0x13d43bc01136183f, 0x7c15dceef73a576d
    .quad 0x8e4369f44764e8e8, 0x98f1872041569cfb, 0xebb0040c3fb4a173, 0xd0b76a211daa2be7
    .quad 0x922a20b4b63ba7a5, 0x773f5d1ed6364f05, 0xebabccb02bcfe5c3, 0xa8241618ce0549c9
    .quad 0xd2ff2141fa5ab466, 0x6ae3126510bbf69c, 0x11af05c62f290c81, 0x590ae5ab78f46882
    .quad 0x1bdc0cd6771f1631, 0x46710d29566d2f12, 0xd970f5b3507522fa, 0xc897f685b8fa7abd
    .quad 0x9dda20a21cf3be36, 0x284536dc7d588e3a, 0x2573c56040e97930, 0x1f055c831667a6b5
    .quad 0xee2d05a27ab9ece6, 0xcc29021765bed97e, 0xc54f84f85fa21450, 0x2e57aa243bc32000
    .quad 0x4e8c6dfd1afdfc0, 0x48b02b85c0200c67, 0x6267dd25702b11be, 0xafccc7d10a2639c3
    .quad 0xdbb82438e5216734, 0x3a9d8fc02403ed7f, 0x43d20f60df5afd29, 0x56b8b797f968ea89
    .quad 0x29cde5c904ff891, 0xa6d42a7a68af54ac, 0xb0e7fbaec729a5e4, 0xe2e93f5b8a8d14a0
    .quad 0x74edabf8dee3e916, 0x9de59fa5b80b6209, 0xc967b79496a0fe57, 0x7e24d50c756b2fd5
    .quad 0x205f8c985e9aacd4, 0x2095d1f2adf813e1, 0x12c0e803ffdf264f, 0x1d8de0588e6499a3
    .quad 0x97d95527ee1bad9, 0xf979a69bc065af4e, 0xae9fa6b6966746c0, 0xa3263ab8a3f6a2c7
    .quad 0x42d238c42135e0f2, 0x297071951e9a159d, 0x98e041e3d60c6de8, 0x80b4922da958c4b1
    .quad 0xa8398221c43d7fdc, 0xec804dcd426fcce, 0x9040ef8a06f89d2a, 0x3b01f5824a87f2a8
    .quad 0xb73274e6aae9a2e1, 0xed56a2834639a2e, 0x4b1e795fec7966bf, 0xf1c5102d6b7dafeb
    .quad 0x3d5530f93357bb7f, 0x691b10d5e0577f6f, 0x219288f40da3e031, 0x752d607f30bbea83
    .quad 0x1802e76d3c9e63b7, 0xe118095ee44a1919, 0x75830f8b8d2f0700, 0x6e0c956df66210b
    .quad 0x683bc3c997b0aa7d, 0x1ab94b57faca6002, 0xd8303f8e408cb7d2, 0x845dcae1ed307cc6
    .quad 0x1bbb59225103b7c5, 0xc0f8822752e4d931, 0x4cf51f3a793f2f03, 0x1c1292c9956c34ca
    .quad 0x848f29295dc7f952, 0x67fa2f5d32e932da, 0xc88c9586cbc36e22, 0x8137b9b3679e2339
    .quad 0xf21b36146971214c, 0x710254538f6efaf6, 0x306146424f586a84, 0x26e526297751f5b2
    .quad 0xb3f246d50f8f43ea, 0x3fb4694a1cdc0244, 0x4088e42f27fadf55, 0xf8babba85c3e1619
    .quad 0xca427dafd115db30, 0xcfac81f3f887c6fb, 0xff7a9edd4063ff6d, 0xe97c90fb528e8b0c
    .quad 0xf85c0a46aba9fbd6, 0x27e5f63a3d09c9cb, 0x1f3f721dd7aa9af6, 0xcb0694a092dfb9a2
    .quad 0x67b752b1b2debe4a, 0xba0937cbf67a9593, 0x9e94b3b3db7b1dee, 0xb99674c9b2329f95
    .quad 0x2074178a144154b7, 0xee842c91e1d564c6, 0xf3def18e926f53db, 0xe0da53a39fc3bc48
    .quad 0x372fa817dd72abe0, 0x608b98ab029c87, 0x36846b49ff1e1b5a, 0x85a6e18cc345fc6b
    .quad 0xd8844d12df5e426b, 0x87475e1e6c8ae35d, 0x58fa4df873d16387, 0xf109c559a02dc6fa
    .quad 0xd26ac400c6a06f21, 0x9f358979c726166f, 0x2d153ddd52271d00, 0xcb78ba7a5c2ee124
    .quad 0xa19b10ba4597238c, 0x9c2534a0d84d3adb, 0x24c992ad539b72b7, 0x9f637fb131262ff5
    .quad 0xf9d345a7d28e21dd, 0x9cb6e44a26aca47c, 0x5e86ce9b1cb21d22, 0x97b66a9941989ed8
    .quad 0x64bc65ff2fea39f8, 0x3e116f453810ed67, 0xd4410b4596b141ea, 0x7eccaecb6bceb749
    .quad 0xf3ba75e6ab42c589, 0x82f65329de63bd26, 0xf5dff012e1e208f6, 0x26d4a22abb2f0e67
    .quad 0x3298d5289b02ac90, 0xc19cdea214157c8a, 0x7de1585801d237b1, 0x20018c592087e257
    .quad 0xf8b3113cc2b613a1, 0x9254a383bcff62d6, 0x8dda9ab3d308690, 0xffdab4f62db72b3e
    .quad 0xd19a07c8e71b35cf, 0x9c611043fd0ee64b, 0xf263b154839a038d, 0x21a68018fab6a070
    .quad 0x50fe31dbe2876b7c, 0x7c24cf17607eddf3, 0xd45cc2bdb7ac6271, 0xcb7237940fc865a1
    .quad 0x737e714bc2ee24a6, 0xb6a5eb42109d2ca7, 0x4bd94c2c6e321e4e, 0xd8fee486a0833639
    .quad 0xe081b8633b2af69f, 0x19e8c7bf963eb337, 0x6fd623a81ace08c3, 0xda540d2c6a947f97
    .quad 0x98df78385a78f48, 0x45521505febd8f9f, 0x5438d2552e45621f, 0x5ea59050c91b1c5a
    .quad 0x215203c6ce377933, 0x15cb664d77752a62, 0x432866515d827f34, 0xbabd96f3a09706a9
    .quad 0x9611551abd5c6d9c, 0x78004789c0cf2ecf, 0x31985adce10a89c9, 0x21cc72029d15771
    .quad 0xec38f4243252cc54, 0x5261ad0458eb33d3, 0x640e8a4144ae9c94, 0xa96ac0a03f70f315
    .quad 0xe1f6e42b1a7055ff, 0x710b68a779361f48, 0x2c992af0152a2ff2, 0xd531a72e12cf17aa
    .quad 0x891911923cfb19bb, 0xf5a6a182daa70c90, 0x449045faea88f148, 0xf728cf3bd2125136
    .quad 0x527a477afe86f720, 0x4be387bc3db5ef32, 0x925176249e0c3b6b, 0x3b91fec5e6b3abb
    .quad 0xeada85920aa71d53, 0xa02316cbd9b9a764, 0xeb960e1616d39a9, 0x67dae9818b0b40f0
    .quad 0x61edd55f54f641c8, 0x1aee2f90a5a4ccd4, 0x6e496bb52883e83c, 0xa45140f91d00f963
    .quad 0x9473b9ab7aac5868, 0x8760b722fd66b35e, 0xe6fe4e2942e4e0a5, 0xde3daefae22d961a
    .quad 0xee2f05524782bac1, 0x5c893463b93a4e44, 0x6a6c1dba3ace272a, 0x88241fef5025275b
    .quad 0xa132e4472afb19fc, 0x4a81a4fd48f20a69, 0xcf93c629758a37e3, 0x8a4ece845cc0522e
    .quad 0x7dc80bf29988152c, 0xa203e9d27892f6ec, 0x9c1afb54ffde56e8, 0x8f2b5a819ca5f93d
    .quad 0xfb958badb4167c72, 0x85146508a54d80f, 0xb6794e41def87747, 0x4d03815fa77121f1
    .quad 0xc4c0016cc6d3d3bd, 0x62ec34c2bdf8acd4, 0xdcbdbe93652d47c7, 0x7b6a76f91d54c2ae
    .quad 0xe2ed8f97df2391a8, 0x673bd122889ab230, 0x89096b1d9245569e, 0x7a4b5f607a64bb6c
    .quad 0x8c1c529523431520, 0xc859c5eb20483a61, 0x41ed57bf1db794b4, 0x1c04e6d2d0da3c82
    .quad 0xfce10afae91b6f03, 0xfb7109ab731c00d8, 0x41a06d8f5f5974db, 0x5050847b2111b7fa
    .quad 0xd381c3f1c18e0f45, 0x7e62b6395f1cac2, 0xae82046c15e4d7fb, 0x48e42ec853949ea3
    .quad 0x6d59fb695cda3a32, 0x3fbfc158b32c7161, 0x2e3f1d7c5b88b9ab, 0x355338b617975f03
    .quad 0x44e6edbed52ffcb, 0xee01ce6ce3ccdf99, 0xaa8606fc1ee639f8, 0x64ba85c1c7ce9ddc
    .quad 0x71e2e8e89967f212, 0xeb16ed18fdf80bf, 0x24fb8b68806fa9fb, 0x54d771cf24121e46
    .quad 0x905c2a79e72b9f8b, 0x2af793073b0554dc, 0x58113764d2e7c37c, 0x8633847e4bc4e97f
    .quad 0xf29e246975a62393, 0x898bc0dc6347f547, 0xdaaf6243116664c1, 0xdb4ea8274e1d3e96
    .quad 0x8520b48d2bbf4ef5, 0x268bcdd4e129e2e6, 0xe2dfd82498a40, 0x4dad9c0fb115500
    .quad 0xccbc4935e2915225, 0x36ea4a7008bbf209, 0xfe9c91d11a930056, 0xe52747b86f04beea
    .quad 0xcaa50bacde720615, 0x6df357ec27b3dda5, 0xb66164d3a65f55f7, 0x7f95575b32a1a2ea
    .quad 0xfe723c0979e02ba2, 0x7dae63ffa844b537, 0x5396fa22ecb5ef13, 0x98332605f39c0824
    .quad 0x2471edc60430415a, 0x2df72749b8ec9d61, 0xe9478070e0975b85, 0xd5dd74988af1b574
    .quad 0xc5c24cfdf93d0e25, 0xe38386b43ea0340c, 0x707adb536bb71358, 0x9f9db6dcb6230d86
    .quad 0x13afee94798145df, 0x6a04e884a305a21e, 0x4ab6e8d03a124c5a, 0x47e292b3a43e3c9b
    .quad 0x62921efe911fef80, 0x859d74554974c91e, 0xcbee7a973019c9cf, 0xaae384620bad6e16
    .quad 0x271487479fe64e32, 0xec03b1ba4de608d, 0xea6bb6e7f012c9d5, 0x431a6cb9e0efc26f
    .quad 0xe44ba14d184d7cc4, 0xb2f9d10e2e50ccfc, 0x9a602a848ccc0553, 0x68b3d01cbb45f0cd
    .quad 0xe0ae630199aeb4fd, 0x955a0f8bdf19e2cd, 0x97874b19e5c232e0, 0x954382ce1d6d2ab8
    .quad 0xe9fc4885334af6b2, 0xa9944ca88f74b249, 0x18d4548738edc11b, 0x8d1e3adebb78144
    .quad 0x7a1f08dc557e8618, 0xc49aa61dec1bd490, 0x7658d30fc0003a25, 0x6513d30331013dee
    .quad 0xb284f67ad7b0bf38, 0x32d997fb89f84fb8, 0x4964f9a0b73200cb, 0x9680f56f521ff408
    .quad 0x3f187c8f5a0205be, 0xc846e21958210b82, 0xa9b5563437d52e1d, 0x133613992d78d3d3
    .quad 0xe64e95f4d82e7937, 0x25fdc40a6ce17a98, 0x9ed00453c8295e89, 0x779a515510763f29
    .quad 0xa27bddef7fa37762, 0x87836efc7bc442d1, 0xfd41eda5f62b938, 0x7f006e493c87de9
    .quad 0xdb6cac4f1ce802e, 0x5ab426c29931b817, 0x1aef5d26771f1075, 0x5337fdfeb31d496c
    .quad 0x3e874ef216dd2d8f, 0x7a07b1399108cd80, 0x8941215d1b9a6820, 0x8364397a13025074
    .quad 0xf1ffaaec8cf503f6, 0x680d2a0c5ed04643, 0xc7d1fba1905734a2, 0xe2da2721d778841d
    .quad 0x905be030918c67be, 0x91b75f42870aa0e0, 0x8c5d449d20af147d, 0xd91ea2bf1885908
    .quad 0x3fd579b1ecc49ad0, 0xe3b02f68a95662a, 0xbef52e72b29e204, 0x6b2796add42c632
    .quad 0xdb2534223e99ebe, 0xc30caea6a313dca2, 0x1517f68c00572552, 0x2ddb7b693ed5d9d5
    .quad 0xe9a1c2500ef296f3, 0xa7a972eee2c5536f, 0xf0bddd26103459e2, 0x1d1bb4f12ae661a2
    .quad 0xaff9a53b81dd241, 0x518c83e281396584, 0x75ee3be0f860fdae, 0x3ea0ab57a0d688bc
    .quad 0xb93e2fbd0dc3db3f, 0xe0bd491f2acf8496, 0xdd23cc145b816b1f, 0x4e1c4a372fd5c50a
    .quad 0x912c717dabd36564, 0xe682f6721a975fd4, 0x8a67ec878d0099ef, 0xfd50e3c0ff23feed
    .quad 0xa92f5e2f247fef6c, 0x5b6335e7b2385048, 0xeb7b1d5e99c02e07, 0x1b5238bd7c0eb297
    .quad 0x2871b696974d1933, 0xdc274784098c775f, 0xfb07da44a89be5de, 0x82989137a65e36be
    .quad 0x8e302a56b052d06e, 0x1d81c4ab220cf763, 0xcd2419060d0caf83, 0x3321ab174b22a41b
    .quad 0xe56771976c5c5ff8, 0x98bededd82631146, 0x5c0649ddbbeebac1, 0x75c197458540c7c1
    .quad 0xfc08831823962eee, 0x503e51c1773bfcc0, 0x3ce203960b8990b, 0xd1e151c46b76686c
    .quad 0x3ff78bcc9dd85ab0, 0x40fccbf5637a4a87, 0xe73f41b830ba0d7d, 0x8d56c946759cc3d8
    .quad 0xb3ec3fbbc501a1d, 0x8da96e3848f7a741, 0xabfd027df143a43c, 0xaa00f149a02d1dea
    .quad 0x595346fe482d9cc8, 0x48919394b0c8683f, 0x7660621f61bb34c5, 0xa14818f624fb075b
    .quad 0x4994813a5ad11966, 0xadd6fd2563220e40, 0x2474a9c1ff8f6347, 0x3c98d52c2a2aab35
    .quad 0x1957cf9abab74b6c, 0xa1a859724010263f, 0xfac3adf476c95dff, 0x1cf229a37b867c76
    .quad 0x14982eadd813f47d, 0x34e4a51a205a0643, 0x90b0f94104d068d2, 0xf27b9e4b43e9e023
    .quad 0xe3e94b6cc89cd347, 0x825c416ecdea0152, 0xf6c70ec818cfdaf3, 0x7281d70dbfaaa8df
    .quad 0xa8264ae703678b87, 0x8e8637d4c4ab8a1f, 0x7cf18310741eb114, 0x5689cba60b97dde
    .quad 0xd1f09922903ba4c3, 0x730dea290f5b63e2, 0xfbe0e654aa3810d6, 0xed4eb5ac83d6531a
    .quad 0xe61f33cec276639, 0xe1dc7281ca3c8063, 0xcb42d72705af794f, 0x477f187d82dbbc7c
    .quad 0x6536a4a916b28e14, 0xefbf85a9105bb6e6, 0x57901d63b22bcad0, 0x7b5155e0b5787f70
    .quad 0xdce321b841de2a8, 0x636dc4c9e33c0869, 0x3f61c3acfadbfc6c, 0xc4125b5a1bd937de
    .quad 0x594eb2828fde3d81, 0x42052c7f5ea59bb9, 0xec821fe0746ea5a3, 0xd913eff05ad98340
    .quad 0xcd7945fb9794d0e4, 0x559b0b85026df039, 0x584a3c79073dd967, 0xc601e7e69434a50b
    .quad 0x9e6b6b9ea8338d2a, 0x240fea68ff99952, 0x3660fd68e0b35109, 0x25dfaf6b885860a3
    .quad 0xb2636b3fe3b23a1d, 0x5537a7509bb22698, 0x8a157b655dfa71c0, 0x7ff4f6570778b1b8
    .quad 0xf05807a9c5fd00ea, 0x5d95004a669d705b, 0x70eab0e763637d29, 0x15651f5a14398303
    .quad 0x8a3e8a96702d17f1, 0x91c53ae65e323339, 0x388436ae305ce9b1, 0xbc6c34a56e3e3906
    .quad 0xe5cdd6a9623bac7d, 0x40c44539d7f7d9c4, 0x9cb9df301868f522, 0xeeae6ac453550e1
    .quad 0x72fc66dc68bd92ff, 0x9b17c13ac6185c9a, 0x4ed2c1d7ed04400f, 0x3ed5579aa4944d1e
    .quad 0x443b9d61ba74b619, 0x6d7430cc27191187, 0x76a71cbf843c2e3b, 0x6fd0151e8350daa4
    .quad 0x698f1b167f73f69b, 0xe51edd84bdf67a9b, 0x70055dc7fca7490f, 0xcd24b079c8c92820
    .quad 0x45b75074fcf816cd, 0x63de32dfc8ff203c, 0x8055cad03cc5805a, 0x6b400f31c7e670f9
    .quad 0x87718b07aaae7fc7, 0x11eb70e68b206e34, 0x36f6ddc78500f401, 0x9e1ba628110959d0
    .quad 0xd6412ab665c92f65, 0x503315208e0e0446, 0x379dad87dce52e8d, 0x492d06a101f1b032
    .quad 0xf4187db9dcfc38f5, 0xdc7422f4c942c912, 0xb3e8301da179d122, 0x4e9b575845d22b82
    .quad 0xb69452d42b6b7553, 0xf12d44bc6612a7d0, 0x61654f15ae918b4e, 0x2363de6a6b382bbe
    .quad 0x87996376609ac113, 0x5cab22320ceb39c3, 0x3e371092908b700c, 0x96a664e43d0d9a28
    .quad 0x30b5c40004bffc0, 0x8e807bbd485bed70, 0xa397fe739f83396b, 0xcfe6e8f55a9b34f4
    .quad 0x5ffd9614eef97513, 0x6eb927b985c93573, 0x7414aa35ca96eacf, 0x33a7aa37a2f9959f
    .quad 0xb894da93841510ea, 0x1d7f55ef258fe860, 0xc250e72fe94e36c, 0x9d836ec3a477f60f
    .quad 0xbea8834cf85cec9d, 0xd51cd727d61a36e3, 0x1a6139f81b86ead2, 0xcf367680bc81ccfd
    .quad 0x2f95059cd9cf4114, 0x33f5ea88a696fd71, 0x3180023535d32f32, 0x3d1d4b88aa22eb5f
    .quad 0x54a652ca1672feb7, 0x6ce6f7c8c499a237, 0x36bb91574a04a4ba, 0x5d0406a7d28a5da5
    .quad 0x2422d44a2a1ea4b4, 0x9603b756b2f4d5b1, 0xa7021b8f89dc6d71, 0x8ccd408c49a35b4d
    .quad 0xfb7501de9073b0f0, 0xdc5c343adc5b48c1, 0xb58f1ba65c0384b6, 0xb3e26b1c76ea298
    .quad 0x917762dd4e72249f, 0xbf2770c7719f5e51, 0x596b988ea23fc4fa, 0x60a8b5d917809799
    .quad 0xc2caf41bd0486339, 0xa4378782dc81d37a, 0x21ad67b2e776b31d, 0x85d91a0fbc37a069
    .quad 0x6fe56f15f4fcc0bf, 0x9045857da8a2648c, 0xa4cc5a9f55664bf, 0xfded126f492fbb9
    .quad 0xa20c775906b001e5, 0x767eb32bd64ba990, 0x4cc18d0814b64db5, 0x60e64b9f3041328e
    .quad 0x534eae0d93737b90, 0x37d50e27af663c41, 0xad349fe749896f53, 0x81e5649c2d54664d
    .quad 0xb426b8c792d3730, 0x10bc73fa1bae959b, 0x8b493a13bdf93aa7, 0x63090b5ee6825e3f
    .quad 0xefb793d4745f5e97, 0xafb0804f40611f5e, 0x819fedaa8cd65a3c, 0x6a6583bfebf859dc
    .quad 0x2bd38bbcd8690c79, 0x52a9967d07235ea6, 0x8d08aa1a487b93cb, 0xe6dff951cfcf00fb
    .quad 0x89692e324c93572f, 0xf54d36121b880e9e, 0x4d8b5093016cde33, 0x2d7df6a28420d246
    .quad 0xef7e0f1f72b94caf, 0x3d1f8aa482d22bba, 0xa7c1890c2e6e6726, 0xf088698110b00031
    .quad 0x8c5b301f74cf4d7f, 0x81ae29a1e617600, 0x3c16715d73994ca0, 0x39efde0e0032c3a3
    .quad 0x8ec15a6c7d9dd891, 0xb30068cda2b7afce, 0xee95e6cabafccd33, 0xeb8e21d934acc45f
    .quad 0x7859f378a5c7035, 0x6a95c976f8d409d3, 0x3f38bdcc2c20381a, 0xd1e5cbe8ce93e46c
    .quad 0x2c8b2ee0c7618ae1, 0x124c7f86d3320e1, 0x10ab1e3cae4787a8, 0x53a4035b4190c6da
    .quad 0x8a34357345972152, 0x6378c88598626767, 0x4c57269cf47efd48, 0xa2169ecde1cf3355
    .quad 0x2d7f2cdfe6d0079d, 0x8ecd7b48918fafcc, 0x754cf65ad003294d, 0xb277cd36acf39ff
    .quad 0x5bc0807d03460d3e, 0xe3cbc5cdfda3cf5e, 0x6b0d96870e50be7b, 0x44f56b4fe8832d6e
    .quad 0xe3f693604444c607, 0x75278e7e0be351a8, 0x499c1995df7792b7, 0x43a2c32f8f215c67
    .quad 0x781833d010fa287d, 0x5b61ff0c00e5322a, 0x9423cd0c6dcc3ae, 0x61b4783383a233bb
    .quad 0x87ec89622ea3180b, 0x3d569b1a5397b411, 0xe76069ddfcc7f11d, 0xcedd66a2b336df7c
    .quad 0x5a47a00b5ce132d9, 0x708ca53c5a430339, 0x75f06e839e458fba, 0x9ab3b2ba024608a9
    .quad 0xec0327ea699bbfc8, 0x9c615a5e9e1349cc, 0x3eafb44787106bb6, 0xb6b8ee43265d7692
    .quad 0xb07e942154bfa766, 0x3d4ab3716fb6d5ea, 0x27d233e0fa33f947, 0x7435f939414c877b
    .quad 0x31d74ef5628c2bf3, 0xaf85da3c279a5d48, 0xadd539333ce7d354, 0x40cf140ff78554b7
    .quad 0x8cbbd88f2f01f545, 0x339ad9cbd39f1256, 0x5a59abb8ad5060bc, 0x21577364cb075261
    .quad 0xae1c40b75a8d5cc6, 0x3e60ab93a57e39c8, 0x92b51bc6e6b7916e, 0x75c5ec3c99e39937
    .quad 0x74978a04866d4d92, 0xbd9b3d922b9270b, 0xda5153d5c166ae92, 0x46d134501c7c1e4d
    .quad 0xe61ada44889fdd33, 0x64a9217b4cab313d, 0x993f8b10dcbbf573, 0xf7b9776e59a88e51
    .quad 0xe4bfeb17e44a2e48, 0xf3756edaa3fc2a66, 0xa4eb8a08ea46e9a4, 0x5415fef65d9d50d3
    .quad 0x247b502259603f4d, 0x4843e2448eac78b6, 0xcee964af09f376a7, 0xf66d6c506457bb2c
    .quad 0x2819f57b708e2ed5, 0x4b36f5958d2ba3a4, 0xe0b79c4c925655b6, 0x71d48fa4e89ea478
    .quad 0x5e2629e2892a9e0e, 0xd49c514b727b334c, 0xffead4e0023a7361, 0x86b5c59f7191e31d
    .quad 0x9fd8ae53efd03d25, 0xe745b332de8f80, 0x44170203fde7a2d7, 0xc17c561487180031
    .quad 0xd445a35a35f54a59, 0x1a6825b74842738e, 0x1bd35d2c0066d9ba, 0xc5324a4a49c46269
    .quad 0xde513ab2808143d, 0x657ffaa7533e5df6, 0x51c915810ae6a086, 0x48025e227721bcb
    .quad 0x222ff0bf310f6f17, 0x8306d557af41a6f7, 0xd3a2538d43fd9be8, 0x6027219baec69463
    .quad 0x680ddfcd643b53d9, 0x4570b629975906d8, 0xd9b19aeab9af8b47, 0xb5f7e66c65e48be8
    .quad 0x2583bfac4f0a2266, 0xbc36a9d9b071cb46, 0x709deeb6b75194cf, 0x3814aac14bc5eed7
    .quad 0x428c0272d5d0fabb, 0xdcbda58a98de03e9, 0xb70daed4adb3ed71, 0x3d733da0cfeaade6
    .quad 0x9d865ff30dbca26c, 0x13ecb738053f30b3, 0x8d441054ecb2415d, 0x2f1cbc4983d50e90
    .quad 0xf6577ce7eaa9f0d6, 0x915946d8dee5dd7e, 0x254da51f534ba8dc, 0xee22fb407e116a91
    .quad 0xacb9e8156d748d16, 0xc2ba7566594ed4ea, 0xb1e577aead6ccb1b, 0xdf95c808d9a1ef55
    .quad 0x8975c21bbd9ca0cf, 0x44128ba07bd95160, 0xf64efa8c6f005983, 0x98363c4439a22baf
    .quad 0x5681596c6fe7dc4b, 0x86171a53b9246af1, 0xfba988389c661326, 0x9799f122a052011c
    .quad 0x1815f2b08bc50ce8, 0x198747f94aaab5b2, 0x5ff7c6b4b3faf8ba, 0x797cdb5eed429d02
    .quad 0x5ddbe069a9a916fb, 0xb02b464945f5c1c3, 0x644edf9745fffa5, 0x895705bf83452c2c
    .quad 0xa505faa07569229d, 0xa957c56c8b14e50a, 0x230ba49a84c588f4, 0xb39f15423725c942
    .quad 0xa989fe19fb144e97, 0xfb9dd80b30cff2bd, 0xe00789e554430c8b, 0x4440e0a8c8f74624
    .quad 0xe6a4bd59248a61fe, 0x5508914ded3fa664, 0x682a106a6c67d897, 0xda6eda625a21f643
    .quad 0x2f3e0a76f1a3189e, 0xbb17009c6213b5ab, 0x4cdf83242d2f7beb, 0x6961defa2de0c53f
    .quad 0x1d984a74b61124e9, 0x96e04fa4965540ae, 0x448aea7a02b59469, 0x6587f48b4ad88c3d
    .quad 0xa9f3bc24a2354a56, 0xbf7f616f03857e0a, 0xb2174c9b3c494409, 0x693e13b100b91c05
    .quad 0xf8a3294c27dfb4d6, 0x5efb0d214e0bb9d, 0xffae33b919c8ba2b, 0x6752b65fb9747e68
    .quad 0x9c352202ca48d364, 0xc08ea46591753a70, 0x9d19f8188386499d, 0xefa44641dd896979
data:
    .quad 0x3fc000007f800000, 0x8000000080000000, 0xc0e07e01410044e4, 0x4561c7694100cecd
    .quad 0x7e80ff7f7f058080, 0x660d3580af7fffff, 0xacf895e183c812e, 0x7642e13d082327b2
    .quad 0x3fc0000041fa147b, 0x3fc000003fc00000, 0x3a15c0e040497e01, 0xb642483546377e01
    .quad 0xca800180eaff7f7f, 0x357f7f0580807f80, 0x4041b353f7ced917, 0x1dc52e755
    .quad 0x800000003fc00000, 0x41b5851f3f77ced9, 0x4049410040497e01, 0x47297e0152df382a
    .quad 0xff76ffff4d7f7f80, 0x8083ffffff7f0a00, 0x7a52ca5a, 0xef5316d64b4f74d
    .quad 0x800000003fba5e35, 0x8000000041d91eb8, 0x410040497e01c0e0, 0xc0e03a30bcfac0e0
    .quad 0x80ffff80800e1bff, 0x609800e400d809e, 0x1f50975a7, 0x4041de353f7ced91
    .quad 0xbd3020c53f9f1aa0, 0x3fc000007f800000, 0x7e017e01d311b750, 0xc575c0e040497e01
    .quad 0x7f8001807fffff02, 0xff80807f00097f09, 0xc03ee7ef9db22d0e, 0xc039bb22d0e56042
    .quad 0x7f8000003ff645a2, 0x8000000080000000, 0x47354100ba20bcdd, 0x7e01ba4dc0e04049
    .quad 0xff0e7f807f0e0dfd, 0x28080ffff80ffff, 0x40351ced916872b0, 0xe85a8c92819efc32
    .quad 0xc20247ae3fc00000, 0x7f80000080000000, 0x4049b68c3e0d369c, 0x7e0139b7c0e0c0e0
    .quad 0x800d8d0c7f7fff7f, 0x80ffff807f068080, 0xc04848b439581062, 0x4040247ae147ae14
    .quad 0x3fc000003f928f5c, 0x3fc000007f800000, 0xc2a34100c0e04100, 0xb02f7e017e017e01
    .quad 0xffba807fffffc00b, 0xff147f7fff7f0209, 0x40422374bc6a7efa, 0xc01574bc6a7ef9db
    .quad 0x800000003fc00000, 0xc188b852c1ea0000, 0xc443cc5d40493dc6, 0x7e01d0824100c0e0
    .quad 0x1850c7f807f80ff, 0xd808780807802ff, 0x40338353f7ced917, 0x1dd4a35ad
    .quad 0x7f8000007f800000, 0x3fc0000040ee147b, 0xca1cc2c240494049, 0xc0e04100b654bae5
    .quad 0xffffc90480b0a7ff, 0x61ff00ffffff097f, 0x130f592ec, 0xf0b1884220a5032c
    .quad 0x4197ae143fdc8b44, 0x41687ae1c1ca3d71, 0xc2894049373b7e01, 0x7e01410037174100
    .quad 0x8004700d7f80acff, 0xff0f047f80805dff, 0xc02e028f5c28f5c3, 0xc047e126e978d4fe
    .quad 0x3fc0000080000000, 0x7f80000080000000, 0x4049bb454049c0e0, 0x40494100c0e07e01
    .quad 0xe07f0a2aaa087f80, 0x40a80ffafffff80, 0x21bdc052722737f3, 0xc03dca7ef9db22d1
    .quad 0x7f80000080000000, 0x41bcb852c1d0a3d7, 0x7e01baf54049b727, 0x4049452640494049
    .quad 0x80020a807f7f950a, 0x807f80017fe50880, 0xc045f020c49ba5e3, 0xeb8f570b
    .quad 0x800000003fc00000, 0x421c0000bfb9fbe7, 0xc0e07e0140494049, 0x5359410050627e01
    .quad 0xff0c7f137f4c807f, 0x17f80a104b68058, 0x550ed5ed, 0xc03df53f7ced9168
    .quad 0x41ab1eb84049999a, 0xbe27ef9e7f800000, 0xc0e041004100d3c8, 0x4e454049c0e03cf7
    .quad 0xffff8026047f7fc9, 0x9b00137f0c807f7f, 0x1ee2172d3, 0x1c7e1afad
    .quad 0xc1b228f63f6ccccd, 0x415e8f5cc2173d71, 0xc0e07e01c8274049, 0x4832c0e07e01c0e0
    .quad 0xa40a02ff80067240, 0x37f027fffff7f01, 0xc046a22d0e560419, 0x134c29618
    .quad 0x3fc0000080000000, 0x3fc000003fc00000, 0xba9a404941007e01, 0xb1857e017e01b289
    .quad 0x80057fff8f800f05, 0x7f7fff7fccdc807f, 0x400249ba5e353f7d, 0x1ae8d9367
    .quad 0x3fa851ec80000000, 0x7f800000bfeae148, 0x7e014049c0e0c0e0, 0x404939273b76c6bd
    .quad 0x7f807f06df7f19ff, 0xff7fa8ff0294e780, 0x4048fc28f5c28f5c, 0x40341ced916872b0
    .quad 0x3fc0000080000000, 0x3db645a23fc00000, 0x7e01b50cc56f4049, 0xc0e0c0e040497e01
    .quad 0x80ff9e3fff340aff, 0x7f8080807f0380ff, 0x6ff33361cd18c866, 0x1bd84058a
    .quad 0xc1a3eb85c1d8f5c3, 0x3fc000003fc00000, 0x4100c0e04049c0e0, 0x4049350540494049
    .quad 0x4807f9380037fa4, 0x7fb70068ffff3c80, 0x16e0c6a28, 0x937956b76ae337ef
    .quad 0xbfa26e987f800000, 0x7f800000c216eb85, 0x32e841ff52a43739, 0x7e017e014100b06b
    .quad 0x7f7d80800680ff67, 0xff7f05ffffff080c, 0x1224e22e5, 0x2c49fdcd7eae99f0
    .quad 0x40f0f5c33fc00000, 0x80000000c0651eb8, 0x4100c0e040494100, 0xc54f40493e667e01
    .quad 0x1807f1980ffffb6, 0x7f807f2d0e7f0207, 0xc01b8a3d70a3d70a, 0xfb5e376b53dba706
    .quad 0x41ca66667f800000, 0x7f80000080000000, 0x404940494049c0e0, 0x38ecd5374049b9a0
    .quad 0x7f7f80808080ff7f, 0x4ff01ff807f80ff, 0xc0388395810624dd, 0xadaebae3
    .quad 0x7f80000080000000, 0xc1f43d71bee978d5, 0xc5d141007e01c0e0, 0x40497e01ba034049
    .quad 0xffff040f02ffb953, 0xff7f7f7b0080cc01, 0x378be4a1e804b201, 0xc01d49ba5e353f7d
    .quad 0x7f8000007f800000, 0xbfbe76c980000000, 0x410040494100c0e0, 0x410041007e01bbec
    .quad 0x7f7f8080807f9a01, 0xff087f7f80808064, 0x72c2919e, 0x4047da7ef9db22d1
    .quad 0x800000004202ae14, 0xbf28312780000000, 0x28e3502c7e014100, 0xc2f37e01367fd511
    .quad 0x7fff7f000f07ff0a, 0x87f7f7f7f0b020f, 0x121872c59, 0x62037c15
    .quad 0x7f8000007f800000, 0x7f800000410ae148, 0x7e01404947b15503, 0xc0e0d20355004049
    .quad 0x57f7f077c047f0b, 0xe807f808eff04ff, 0x7458d6b8, 0x987334a34ddefe13
    .quad 0xc0df0a3d3fe1cac1, 0x3f3a1cac3fc5a1cb, 0x7e014100c0e04100, 0xc0e0c0e0c0e0c0e0
    .quad 0xff7f807f04807f03, 0x7f067f52807f8080, 0x4034a3d70a3d70a4, 0xc0423ae147ae147b
    .quad 0x7f8000003e418937, 0x7f8000003fc00000, 0x40494049b9044517, 0x449241004100c0e0
    .quad 0x7f8080800180807f, 0x1807f01a51402ff, 0xe2a280896e54c2f6, 0x70fbeca
    .quad 0x7f800000c20f147b, 0x40551eb87f800000, 0xc0e74100c7b9c0e0, 0x382a40497e01534b
    .quad 0x7f80b480ff0f8080, 0xff80ff26ff71ed7f, 0x4031e189374bc6a8, 0x9bb18f6f
    .quad 0x80000000c1c53333, 0xc212d70a3fc00000, 0x40494100d52a4049, 0x7e014a88c0e0524b
    .quad 0x6280800580008b7f, 0xff227f7fff80678c, 0x19ec99918, 0x159bc4440
    .quad 0xbfd5c28fbe8a3d71, 0x7f8000003fc00000, 0x40497e014631c0e0, 0x7e0140493b56d39b
    .quad 0xff7f0a0165ff53ff, 0x80ffff80807f0f0e, 0xc03528f5c28f5c29, 0x40209a9fbe76c8b4
    .quad 0x7f8000003fe70a3d, 0x3fa2f1aa3fc00000, 0xc0e0b85b40494538, 0x4049d2ba7e013fc8
    .quad 0xd03ff68ff7fffff, 0xa7fff807f7fff0f, 0x31e70ee115382913, 0x1f771742c
    .quad 0x7f80000080000000, 0x7f8000003fc00000, 0xc0e0bc5fc0e02dfd, 0xc0e04e57c0e0c0e0
    .quad 0x8080800f804c7380, 0x80808080978080f2, 0x1db09d91b, 0xbcd5395e
    .quad 0x7f8000003fc00000, 0x7f8000003f676c8b, 0xb73b7e014049514b, 0x7e01cea3baabd44e
    .quad 0x8080800a0d948005, 0x8080ffff7f0b7f6b, 0x94a46d413d32a596, 0xfa0b8209
    .quad 0x3f8f9db2c0c8a3d7, 0x80000000bfa3d70a, 0x7e01532dc0e0c0e0, 0x205db4db7e017e01
    .quad 0x80ff807fff7f80ff, 0x7f04ff4809800980, 0x63ec3a2f, 0x1f24e82e9
    .quad 0x3fc000007f800000, 0x7f8000004205a3d7, 0x41003a0ccf404049, 0xc0e07e01d4774100
    .quad 0xff7f80ff07d70572, 0x8080ff807f0b8007, 0x339e577ffc86e8b5, 0x40443df3b645a1cb
    .quad 0x3fc000003fc00000, 0x3fc000007f800000, 0xd33ac5be7e0135c8, 0x3e614100c42dc41e
    .quad 0xa050c80030d54ff, 0x51ff80ff027f807f, 0xfa2b13472db64570, 0xc0260624dd2f1aa0
    .quad 0x3fc0000080000000, 0x3fc0000041533333, 0xc6eebbb14049c0e0, 0x5204c46b4049543e
    .quad 0xc800f03ff80808f, 0xff80e5ffc5800203, 0x5f012f6a550d5ab1, 0xc046b395810624dd
    .quad 0x3fa810623fc00000, 0xbe449ba63fc00000, 0x4049c0e04100b7e6, 0xbb5d3e78370ac0e0
    .quad 0x8050808073ff7f80, 0x87f807fffdf0e7f, 0xd5ed1755, 0x1978f4ce6
    .quad 0x3fc000007f800000, 0x3ee872b03fc00000, 0xc0e0410034fec0e0, 0x7e01c0e0546a4100
    .quad 0xf07fff7fffff80f9, 0xff7f80ff0fff7f0e, 0x40361645a1cac083, 0x178dbd230
    .quad 0x3fc000003fc00000, 0x3fc00000c14b5c29, 0xb9f5446841004049, 0x4100c0e05415c0e0
    .quad 0x3e17808203e31960, 0x80807f6bff80a90f, 0xc32f90547e1572a6, 0xefb82aba740b50c1
    .quad 0x3fc000003f158106, 0xc00b851f3faae148, 0x7e014049376354cf, 0x7e0138d154e44049
    .quad 0xcd047fbcdaff9280, 0x8000800205ff0809, 0xc7fcebe5, 0x170f489bb
    .quad 0x41dca3d7c11b0a3d, 0x412c28f680000000, 0x4049bc6c42e97e01, 0xc0e041004100c0e0
    .quad 0xffe409ff7fdc0480, 0xc8ff80067f0dffff, 0xaed3cdffe2a0607c, 0x404784fdf3b645a2
    .quad 0x3fc000003fdb645a, 0xbe09374c3fc00000, 0x3bb4cc177e013614, 0xb96944d72a8dc0e0
    .quad 0x807f80ff7fff0b02, 0xff7e06ff7f7ffbff, 0x40437395810624dd, 0x4037cd4fdf3b645a
    .quad 0x41728f5cc20e999a, 0x41aaa3d7c17f5c29, 0x40494100c0e07e01, 0xb3c9440b7e01b952
    .quad 0x80807f027fff0307, 0xc7f0c0bff98080e, 0xbff5a5e353f7ced9, 0xba7abdd5
    .quad 0x7f800000bdef9db2, 0xbf4bc6a87f800000, 0x7e01c4984660d4c8, 0x40494534c7354100
    .quad 0x7f7fffff807f7f7f, 0x7f8009ffff800a04, 0x5893e334, 0xd7c2693b2228adfb
    .quad 0x3fc000003fc00000, 0x800000003fc00000, 0x513f41004100b985, 0x4049340a182dc4a9
    .quad 0xff7fff807f80807f, 0x80807fff800549ff, 0xbf0a93b19fdfd9d7, 0xc038122d0e560419
    .quad 0x7f800000bfe7ef9e, 0x80000000bf933333, 0x404940764100c0e0, 0x4100410045d63dfc
    .quad 0xcbff7f804b0909ff, 0x220a060f807fff7f, 0x7167b64dc0d9ac31, 0x5fb73d25
    .quad 0x80000000bfe978d5, 0x3fc000007f800000, 0x4ce17e014049d4de, 0x42bfbc36c7112c9f
    .quad 0xff25ff8001ff7f02, 0x807f7f7f80800116, 0xc04788f5c28f5c29, 0x2904c178
    .quad 0x7f80000080000000, 0x80000000bfecac08, 0xc0e0410040497e01, 0x389f7e01c0e0c0e0
    .quad 0x7f7f050180a97180, 0x89021f070b80017f, 0x5a538b6959d77a39, 0x322ebb961f77d0d0
    .quad 0x800000003fc00000, 0x3fc000003fc00000, 0x7e01404940494049, 0xc0e0c0e07e014049
    .quad 0x80ff0f547f7f800d, 0x6287f270de97f80, 0x18e74782d, 0xb4ed0236
    .quad 0x3fc0000080000000, 0x41c26666bf4f5c29, 0x4049404940493250, 0xc0e07e01c0907e01
    .quad 0xffff03ff7fff8080, 0x40cff80800b807f, 0xa5d33e82c961ab1c, 0xe4ae454f052dd579
    .quad 0x3f3958107f800000, 0x3fc000003fc00000, 0xc0e041007e015501, 0xc2637e01c0e04100
    .quad 0xfffeff970c7fff34, 0xe2ffffff03ffa7f3, 0x93d1f7a65f7b7a37, 0xc02e5e353f7ced91
    .quad 0x3fc00000bf639581, 0x3fc0000080000000, 0x41007e01c0e04100, 0x46a97e01c59a4049
    .quad 0x80ff80807f80ff07, 0x7fb404ff9dd38035, 0x40461916872b020c, 0x403e77ced916872b
    .quad 0x42100000bfe45a1d, 0x409eb8523fc00000, 0xbbc67e017e017e01, 0x3b87d4d75158c0e0
    .quad 0x8807f0cff027fff, 0x807f7f687f7f0702, 0xc044cb851eb851ec, 0x6451bbb17cac6498
    .quad 0x8000000080000000, 0xc1f31eb8c1b0a3d7, 0x7e01b2814100253d, 0x3f193ae2c0e07e01
    .quad 0xff797f0b7f7fff80, 0xffb18005019e7fff, 0x43f48428d9f76ebe, 0xc02083126e978d50
    .quad 0x800000007f800000, 0xc18b851f421df5c3, 0xb1ea404940497e01, 0x519441007e01cfe5
    .quad 0x7f0cffff7f7f057a, 0x7f1d80ff99ffff80, 0x14a2fe2c6, 0x2bdaa95158c71826
    .quad 0x3c8b439680000000, 0x80000000c089eb85, 0x7e0140497e01b872, 0x4049410024f53b6c
    .quad 0xffffff48c8ff800d, 0x7f0280ff1458067f, 0xe76e53616bd2489d, 0xc0473ba5e353f7cf
    .quad 0x7f80000080000000, 0x800000007f800000, 0x40497e014049c0e0, 0x41007e014049392b
    .quad 0xb7030f9091690180, 0x7f807f7f00ff7fb6, 0x7166a1384f04d072, 0xc147e51f0a93f29e
    .quad 0x7f800000c1a8cccd, 0x7f800000bf3b22d1, 0xc0e042c8d2f24049, 0xc845d1bb4049c84f
    .quad 0xffff0e800b0aff80, 0x7f808004a4ff7f7f, 0x27533235ed55075b, 0x16ea5d0b3
    .quad 0x3fc000007f800000, 0x80000000c21ccccd, 0x43fdb8423abe3896, 0x39f940494100c0e0
    .quad 0x80068080e77fffff, 0xf480e6067fff807f, 0x4aef061824863414, 0x1561ebe17
    .quad 0x7f8000003fc00000, 0x3fc000003fc95810, 0xceee4100c4dbc848, 0xc0e05199c0e04100
    .quad 0xff7fff807fff7f7b, 0xe2ffb07fffe4207f, 0x3019e392a66688f0, 0x4019ef9db22d0e56
    .quad 0x8000000080000000, 0xc1e7d70a3fc00000, 0x41007e0140493253, 0x4049b8667e017e01
    .quad 0x880010b54807fff, 0xff07ff7f80807f80, 0x8423369dae6f79b7, 0x16badf67b
    .quad 0x7f8000003fc00000, 0x800000007f800000, 0xb50e54694100c0e0, 0x7e01a32db11838e0
    .quad 0x80a6ff7fffca047f, 0xb52604807f80807f, 0x3e9130ca, 0x404139fbe76c8b44
    .quad 0x7f8000003fc00000, 0x7f8000007f800000, 0x41007e014049b4c6, 0xc0e02d9c7e017e01
    .quad 0x8080ff2d80ff0380, 0x807f7f7f80020c0e, 0x197c56199, 0x2b8f395c1d03eb5d
    .quad 0xbf3df3b67f800000, 0x7f80000080000000, 0xc0e04100bbe64100, 0x5514393b494ebf67
    .quad 0x87f0e8080f88080, 0x807fff020bff7f7f, 0x1572ceb3a, 0x404750624dd2f1aa
    .quad 0xc1e6a3d77f800000, 0x800000007f800000, 0x7e01c0e0c0e0c0e0, 0x4eeabb8541007e01
    .quad 0xa0ddefff80505381, 0xa7f0b760c660d66, 0x8361c7d12655ea73, 0x1f4ddf710
    .quad 0xc1100000419a8f5c, 0x3fc000004154f5c3, 0x7e01c0e0b5e2b129, 0x41004f5f7e015457
    .quad 0x7f7f807f7f0680ff, 0x1b0d0b7f24ff0280, 0x4030ed4fdf3b645a, 0x7e53aee2fc1851b9
    .quad 0xc1aae1487f800000, 0x40a3851f80000000, 0xd2905062c0e040c9, 0xc0e04049c0e0c03e
    .quad 0x7fff807f01b2027f, 0x7f00ff808005ffff, 0x1e3eb4d4a, 0xf142aac6
    .quad 0xc2188f5c415d1eb8, 0x413cf5c33fc00000, 0x7e0140497e01b48d, 0x4100404940494100
    .quad 0x3a80005800a7f03, 0xf80f5d6809affd5, 0x3ffee147ae147ae1, 0x404041a9fbe76c8b
    .quad 0x8000000080000000, 0x7f8000003fc00000, 0xb11fc0fb41004049, 0x41003a86c0e030ca
    .quad 0xff807f0f7f80a57f, 0x807f037f4006237f, 0x62bd1356f624954b, 0x15aad3f5d
    .quad 0x3fc000003da1cac1, 0x8000000080000000, 0x40495438c0e0c0e0, 0x4213b676c0e0c0e0
    .quad 0x7fff807f80ff0080, 0x80ffff73ff80d280, 0xaf05be20, 0xc02992f1a9fbe76d
    .quad 0xc1c9999a3f01cac1, 0x3fc0000080000000, 0x330a410040494049, 0x4049b1b3c0e03b99
    .quad 0x800a0a7f80ff0b0a, 0xb077f80ff80800c, 0x6691a3e4a26bca9, 0x401fb95810624dd3
    .quad 0xc183eb853fc00000, 0x3fc000003fc00000, 0x404938e641004100, 0x41004100559b5190
    .quad 0x807f8006ffe5ffff, 0x4ff807fff0dd4ff, 0x40418db22d0e5604, 0x34ab7e7b88142439
    .quad 0x7f80000080000000, 0x800000003fc00000, 0x4100be2f38847e01, 0x4000b1f0c0e0ce92
    .quad 0x7f077f8c807fdb9e, 0x7f0efb0662aeff0a, 0x14478ca76, 0x404338f5c28f5c29
    .quad 0x3f91cac17f800000, 0xc18b851fc1fe3d71, 0x4049c0e04049c0e0, 0xc0e0c6417e014049
    .quad 0xfffb0fa9807f7f80, 0xb6807f7f037f80ff, 0x14091f8a0, 0x10d39557f0b973f5
    .quad 0xc1d1c28f3fded917, 0x8000000080000000, 0x4100c0e0d16e542b, 0xc0e0c0e04a704049
    .quad 0x2372ff00077f72c1, 0xdeffff7f2704080e, 0x177c4000f, 0x8c8e85018905f75f
    .quad 0xbfc47ae17f800000, 0x3f29374c3f8e353f, 0x410036ad46d04100, 0x36a47e014224c116
    .quad 0x802d7f52f8ff09f8, 0xffffff0580098003, 0xb21b7482e1f4db2a, 0x2ccffb1a6bdc7373
    .quad 0x800000007f800000, 0x7f8000003fc00000, 0xd4d84049ccc64049, 0x7e017e0141003b97
    .quad 0xff0a040c80578080, 0x80807fb1be7f7fef, 0x59cb0cd560998557, 0x96e0d9c5bdae2e19
    .quad 0xbfe28f5c3fc00000, 0xbf9e147b415e8f5c, 0x4049cfb839697e01, 0x40494100bcfdc0e0
    .quad 0x807f89ff1f7f0701, 0xbffbe5080800eff, 0xe3856ace9b5f562, 0x14cfcf7c2
    .quad 0x3fc00000c1efd70a, 0x8000000041ad0a3d, 0x7e0146c1479f7e01, 0x5240b729d05a4100
    .quad 0x7f7fff290f80ff80, 0xfffffffff47f1680, 0xd04c88f03eb771b5, 0x1b794c9ad
    .quad 0x7f8000007f800000, 0x7f800000c208f5c3, 0xc0e0450d4049b1d9, 0xbc42410040497e01
    .quad 0x80ffffbb3a807f00, 0xb0c7fffff7f6702, 0xb13c2cac468a944f, 0xeca778b25408b344
    .quad 0x7f80000080000000, 0x3fc0000080000000, 0xc0e07e017e014049, 0xbbf54100b330c0e0
    .quad 0xe00880a180040480, 0xfff01ffff7f8a0d, 0xd6fb8ddc463050db, 0xd708bc92ef804f2
    .quad 0xc1d50a3d3fc00000, 0x421666667f800000, 0x4100404941003a91, 0x4100410040494100
    .quad 0x8066808080ffffff, 0x7f05ff7f7f7fe87f, 0x457e481d, 0x4047eba5e353f7cf
    .quad 0x3fb916873f9374bc, 0x3f9666663fc00000, 0x40497e014049c66e, 0x542d40497e017e01
    .quad 0xbf7f8008ff0cff06, 0x7f7fff8069870409, 0x4046ed2f1a9fbe77, 0xf8cc8b68bd0db87c
    .quad 0x41c5d70ac1ef70a4, 0x3fc000003fc00000, 0x4100531241004753, 0xc0e0d2b84049c0e0
    .quad 0xca807f60ffb78035, 0x80ddffff0e3a7f7f, 0x888043ec181bf13e, 0xc03286a7ef9db22d
    .quad 0x3fc00000be23d70a, 0x3fc000007f800000, 0x7e0141004212c0e0, 0x7e01c0e04049c6fe
    .quad 0xff80ffff7f7f2b80, 0x1807f017f7f0a4d, 0xc0399ced916872b0, 0xe2d6ec502da2ad29
    .quad 0x7f80000080000000, 0x3fc00000c1da147b, 0x7e01c0e035d74100, 0x3e35ab064100bb67
    .quad 0xff0d7f7f7f807f04, 0xff7f08807f80ff80, 0x56caca7056e2eea5, 0xc02e30a3d70a3d71
    .quad 0x3f62d0e57f800000, 0x3fc00000bfc83127, 0xba6ebb79c0e03436, 0x4049c43cb83e4049
    .quad 0x7fff0d80806aa900, 0x808b7fcaff6c09ff, 0x4036845a1cac0831, 0xe5e1b8a5
    .quad 0x7f800000c122147b, 0xbf92b0213fc00000, 0x7e01552acb644594, 0x4100410046b54049
    .quad 0x808080aab5fd8006, 0x7f047fffff7f8080, 0xc041aed916872b02, 0xa5d251aa
    .quad 0x7f8000003fc00000, 0x800000007f800000, 0x30727e014049c0e0, 0x54d1c0e04100d1d7
    .quad 0x80807f808080ff7f, 0xda070f804bff807f, 0xc030ce5604189375, 0x98077b77daca7f53
    .quad 0x3fc000003fc00000, 0x3fc0000040e1eb85, 0x3be2be8bd4ae4049, 0x4100d40140497e01
    .quad 0xffffff7fc8ff0c7f, 0xff807f0e7f80ff43, 0xc0487eb851eb851f, 0x3ff1604189374bc7
    .quad 0xbfc9fbe7bfe08312, 0x7f800000c1f8cccd, 0x7e014049404952b2, 0x3ac1306040494049
    .quad 0x680ff037f6cff80, 0x897f807f808006ff, 0x4909032fa68789fc, 0xb8b6775be038f33a
    .quad 0x3fc000007f800000, 0x8000000080000000, 0xc0e04100cb37b21d, 0x41007e014100c0e0
    .quad 0xe7f80ff1a801704, 0x71cf80801980ff7f, 0x9ce96fb8, 0x1310a4bec
    .quad 0xbfd49ba6416ab852, 0x800000007f800000, 0x41003989c35f4100, 0x7e013401c0e04100
    .quad 0xffff910a6b0e230e, 0x80ffcc5b80a18080, 0xd315931d0b72870e, 0xc04140e560418937
    .quad 0xc2020000bfb3126f, 0x3fc0000080000000, 0xb6864100417c4100, 0x40494100c0e04049
    .quad 0x8005ccff0d097f80, 0xd18080080d808080, 0xd4374f1e33425efb, 0xc02b09374bc6a7f0
    .quad 0x8000000080000000, 0xbf4c0831bf89999a, 0x40494100c0e03ced, 0x41004100d1584049
    .quad 0x807fffcf07ffd87f, 0x370fff8080ff8040, 0x113eb17ce, 0x102f7a45f
    .quad 0x7f8000003eb645a2, 0x41a851ec3fc00000, 0x41004049b3bd4049, 0x4100c0e0558454a3
    .quad 0x8001ff7fea0cffff, 0xaff56038080007f, 0x7fdae57b7f508a81, 0x69a8f750
    .quad 0x4035c28f412e3d71, 0x800000007f800000, 0x381bd4b24049c0e0, 0x52597e017e013a5d
    .quad 0x8080ffc80c80c67f, 0x7fff80807fffffff, 0xf3c39650ff329c10, 0xa1ab1c6ff22a8882
    .quad 0x7f800000c1fb70a4, 0x8000000080000000, 0xbb5c7e01c0e04100, 0xc0e01d35c0e04fa4
    .quad 0x80ff7fff058080ff, 0x7ff7f7f807f7fff, 0xa588af98e36c8f18, 0x403890a3d70a3d71
    .quad 0xbfd872b0be4ccccd, 0x7f800000bf89ba5e, 0xd26e404940497e01, 0x40494100cf0f4049
    .quad 0xffff077fff7f7f7f, 0x800380807fd5c387, 0xc02ad604189374bc, 0x19c2ea7dd
    .quad 0x8000000080000000, 0xbfd1eb85c132e148, 0xc0e0c0e0b5604049, 0xc832b8477e01d4fb
    .quad 0x7f80a59a7f04c308, 0xc7f080bfc0009ce, 0x1debae2ec, 0x10fa98329
    .quad 0xbea353f8c2088f5c, 0x80000000c16bae14, 0xc1be4c9acff84049, 0xc0e05486c6ed7e01
    .quad 0x7f8c80ff807f800c, 0x7f80ef7fe27f9080, 0x2e1817d7, 0xa8c15987590a0c49
    .quad 0x3fc00000c175c28f, 0x7f800000c1c7ae14, 0xc0e0380cae577e01, 0x40497e01471fc12c
    .quad 0x80c3ffde397f0d7f, 0x7f7fb39b02ff0cff, 0xc020f4395810624e, 0xad37435f02858c31
    .quad 0x7f8000003f30a3d7, 0xc13d1eb8401147ae, 0x7e017e014049d13a, 0x4049d277c0e0b94b
    .quad 0x7f008098ffffd30e, 0xe7f0b7fff6906f9, 0xe976b499841d81f7, 0x123e70f46
    .quad 0x7f8000007f800000, 0xbe178d5080000000, 0x40494049c0e04049, 0x42507e0135842bd1
    .quad 0x7f80ff968003027f, 0x7fffffff800e3405, 0x403573f7ced91687, 0x4012bd70a3d70a3d
    .quad 0xc188666641fd5c29, 0x800000003f7b645a, 0x342b42ce7e017e01, 0x54924852c433d26d
    .quad 0x80d2ff7fb1a2057f, 0x808080807f7ffbef, 0xedd2c83efd306664, 0xa4144b539f677093
    .quad 0x3fc000003fc00000, 0x8000000080000000, 0xc30639f4c409d592, 0x410041004100c77b
    .quad 0xe801ff0cffbe7f7f, 0xd7ff0b8080252a80, 0xc044d7ae147ae148, 0xd5bde011
    .quad 0xbfba9fbe80000000, 0xbfbeb85280000000, 0x51385506c0e0c0e0, 0x404940494489c0e0
    .quad 0x9ff807fd4ff51e3, 0xff0c051e9b8007ff, 0x8d8b288937bfdcd2, 0xc0370c49ba5e353f
    .quad 0x3fc000003e872b02, 0xc10a147b3fc00000, 0xb91ac75c7e01c0e0, 0xc0e0b698c0e07e01
    .quad 0x7f80800a007f6f7f, 0xff800006d5800809, 0x3fd0d4fdf3b645a2, 0x5ef007042c325b16
    .quad 0x3fc00000bff18937, 0x8000000040dc7ae1, 0xc0e0d5257e0147ce, 0xc0e07e014100c0e0
    .quad 0x637f80650a807f80, 0x8107f7f800a8080, 0x69944a098055dcfc, 0xc03b6e978d4fdf3b
    .quad 0x3fc000007f800000, 0x3fc0000080000000, 0x7e014608c0e0c1c3, 0x41004100b5c64049
    .quad 0x7fff7f7f80ff807f, 0x6e17f82ff8080bb, 0x9341a320, 0x9b98c2ad
    .quad 0x40947ae180000000, 0xc023333342153333, 0x40497e0134267e01, 0xd019d4347e014049
    .quad 0xff007f80ffeb6dff, 0xb480ff0d8b806607, 0x11f3534d9, 0xf3fd59a5
    .quad 0x40f1999abeb8d4fe, 0x800000007f800000, 0x48c1404936ea4100, 0x4049c0e0b8fe5222
    .quad 0xffff7b317f50ff06, 0x808001ff4e03ffa3, 0x93dd122d2f75c366, 0xaa981095
    .quad 0x3fc000003f5fbe77, 0x3fc0000080000000, 0x3b8c45aec0e03ea9, 0xc0e07e014e233af8
    .quad 0x2ff80ff807fff7f, 0x1007f802affff0b, 0xc040070a3d70a3d7, 0x198db5b54
    .quad 0xbf6083127f800000, 0x8000000080000000, 0xc0e0483540f3ca5d, 0x4049527dc0e050b1
    .quad 0xffa90e7f0e0d06b2, 0x80076a37ff7f7fff, 0x404038b439581062, 0xf87507d7ccb3f53
    .quad 0x7f8000003c9374bc, 0x8000000040a28f5c, 0xc0e07e0152da4049, 0xb611404940149e1a
    .quad 0x80807f7fc53d7f02, 0x5002caff0e0c03ff, 0xf48f336d84d5d69d, 0xc040ee147ae147ae
    .quad 0xc1e9d70a418d5c29, 0x80000000417a3d71, 0x7e017e01c6c8c0e0, 0x533d4049c0e0c4cb
    .quad 0x6a7f7f80807fd07f, 0x7f0d868080cd04ff, 0x335069824770339a, 0x2f02733f
    .quad 0x7f8000003fc00000, 0x800000007f800000, 0x41004100c0e0b7b3, 0x7e014049d4acc0e0
    .quad 0x800180017f197fd3, 0x202807f8003ff0f, 0xc03076872b020c4a, 0x40330f1a9fbe76c9
    .quad 0x800000007f800000, 0x3fc0000080000000, 0x41004100cf074049, 0x7e0146f6c0e0c0e0
    .quad 0x7fff0580803f8038, 0x80ff80ffb880ff, 0xa0710dc97e532929, 0x4020e2d0e5604189
    .quad 0xc176b85280000000, 0x7f8000007f800000, 0x410054b545ee4049, 0x53c541007e01bcac
    .quad 0xff5207b75e0080ae, 0xe3ffff807f800880, 0xaa7b1024cdbb17ae, 0x10cc9bd63
    .quad 0x41b800007f800000, 0x3fc000007f800000, 0x7e01c42fc0e07e01, 0x43ea7e01c0e0d057
    .quad 0x7f7f0bff0980037f, 0x7f7fffff7f7f54cc, 0xa038d94b7ec59328, 0x3459044f3479a7e5
    .quad 0x3fc000003fc00000, 0x7f8000003fc00000, 0x41007e01544f7e01, 0xc0e040494d37bb04
    .quad 0x80ffff00ff08ff00, 0x80807f16a10eff08, 0x645f847ea89437dc, 0xc0361f7ced916873
    .quad 0x3fc000003fc00000, 0x7f800000bf9e978d, 0x390f7e017e014100, 0xc7d1390fc0e07e01
    .quad 0xff800f807f0fff08, 0xfb0c7f7f807f7f7f, 0xe11253184ae6b591, 0xc0425e5604189375
    .quad 0x41c7999a80000000, 0xbfa020c53fc00000, 0x52b340497e01438c, 0x4e2055877e01c0e0
    .quad 0xffac0bff7fc3807f, 0x7faff03ff0b800e, 0xc03b978d4fdf3b64, 0xe6dc698e
    .quad 0x7f8000003fc00000, 0xc1091eb83fc00000, 0xb4cd53cf40497e01, 0x3ad5c0e040497e01
    .quad 0x7f7f0b00ffff030d, 0xf47f04167f0a7f07, 0x1de1ce07d, 0x403595810624dd2f
    .quad 0x3efe76c9c0a33333, 0x3fbeb8523fc00000, 0x7e014100c0e04049, 0x410041007e017e01
    .quad 0x7fff7f0180800e80, 0xa807f80ff0c8061, 0x4044572b020c49ba, 0x14c3d2e0
    .quad 0x7f8000003ee45a1d, 0x3fc0000080000000, 0xa8527e01d1e14100, 0xc6cc4049c0e03641
    .quad 0xda7f7fe008421f98, 0x7f5747ff0a8a80aa, 0x1289fcd36, 0x694dfceda6753eef
    .quad 0x420f147b7f800000, 0xbfe893753fc00000, 0xb2487e0140495492, 0xc83532c23eb77e01
    .quad 0x7fe8807f7f638c80, 0x9e0d7fffb2a17fff, 0xc0286e978d4fdf3b, 0x934e7e24
    .quad 0xbfee76c980000000, 0x3fc00000c1ee28f6, 0x4100d4633adf4049, 0xc0e054beb8824049
    .quad 0x800d807fff0d7f80, 0x806d7f808032ffff, 0xe524ed3af1188046, 0xdc0557b5
    .quad 0xc0847ae13fc00000, 0xc1f170a43fc00000, 0x4061c0e03c9bc42b, 0x4100c756471e33e8
    .quad 0x7fbe0b7fff7fff0f, 0x8080ff35807f0646, 0xd140c32cff57b772, 0x40448ac083126e98
    .quad 0x7f8000007f800000, 0xc1c9ae14417f851f, 0x43c9c2a2c0e04100, 0x2fd9c0e0378d4100
    .quad 0x80ff807fff80807f, 0xff80070affff7f9a, 0xc030445a1cac0831, 0x1b70bd59b
    .quad 0x3f3ced913e051eb8, 0x7f800000c2130a3d, 0x4049404941004049, 0xc0e0c0e040497e01
    .quad 0x7f38ff80037fff7c, 0x2ff0007ff80ff7f, 0x4048e9db22d0e560, 0xe6ba14599538a046
    .quad 0xc1d63d7180000000, 0xbf204189bf3df3b6, 0x410041004100c0e0, 0x4100c0e04100b122
    .quad 0xffff80ff800d7f02, 0x7faa80ff5c0480ff, 0x1d46d8362273741e, 0x1161b2d36
    .quad 0x8000000080000000, 0xc16f0a3dc01147ae, 0x4049c0e0c0e04049, 0x7e01c0e0391e4049
    .quad 0xde70c027f800c80, 0x80ff8005807f7f00, 0xc03845a1cac08312, 0x1418d3239
    .quad 0x800000003fc00000, 0x3f8bc6a83fc00000, 0xc0e04049c0e04049, 0x45f8c0e07e014049
    .quad 0x807f7fa4ffd2ff80, 0xff087f80cb80ffff, 0x45016a797c40d29e, 0xfcdc8f3969ff01ea
    .quad 0x3f9147ae3fc00000, 0x3fa020c53a83126f, 0x4100c0e03bde5559, 0xb181c0e0c5de7e01
    .quad 0x7fffff0a013f7ff7, 0xff46ff807ffaff7f, 0x1722a0785, 0x7559400bdb77bb8f
    .quad 0x3fc000003fc00000, 0x3fc000003fc00000, 0x4049c0e0410099c2, 0xc0e0c1574049c0e0
    .quad 0xff02077fffdc7f7f, 0xff23807f800bff7f, 0x83b2717f, 0x78005937
    .quad 0x80000000c10c28f6, 0x800000003fc00000, 0xbdf3c0e0c40f515f, 0x4100c0e0399f4049
    .quad 0x577f0bff01ff7fff, 0x630c80d5ff80805a, 0x1bb751325068ce26, 0x14ab9c30
    .quad 0xc092e1483fc00000, 0xc18eb8523e5c28f6, 0x404941002c917e01, 0xc66cc0e040494049
    .quad 0x807f807fff517fff, 0xe409807f8002ff80, 0xffe878d9fe154937, 0x1cda15aac
    .quad 0x3fc0000040e3851f, 0x800000004170cccd, 0x4100d29241004049, 0x7e01c0e07e01c7df
    .quad 0x67f7fff0f80807f, 0x63807f7f88800e7f, 0xc043b0e560418937, 0x55c8f531cbee9f7d
    .quad 0x80000000c17c51ec, 0x7f80000080000000, 0xb3fcc0c5c81c4049, 0x4049cfc038454100
    .quad 0xff800180087f8080, 0xffff00ff807f03c0, 0xe54bb84f0a06bece, 0xc040a8f5c28f5c29
    .quad 0xbfe418933fc00000, 0x3fc000003f4dd2f2, 0xc0e04100c3e34100, 0xc3e14100b2324049
    .quad 0x7f937f80667fecfa, 0x8a7fff7f7f0e0dd1, 0x403c116872b020c5, 0x162a282ac
    .quad 0x3fc000003fc00000, 0x3fc000003e6f9db2, 0x41007e0141007e01, 0x410036497e0142e7
    .quad 0xb57f4f2dffff079c, 0x87ff7ff0580ff80, 0x12b184011, 0x404379999999999a
    .quad 0x3f1e76c980000000, 0xbf54bc6a80000000, 0xc0e03b47c6834049, 0x2fa14100c4484100
    .quad 0x7f7f57ff060e047f, 0xff8008d3ff7f017f, 0xe418d7bb47635b3f, 0xc032cccccccccccd
    .quad 0x3faccccd3fc00000, 0x7f8000007f800000, 0x4100524b4049c0e0, 0x535dc0e0455f7e01
    .quad 0xffb20e80043dff09, 0x2ffff7f80ff7fff, 0xc87a80a9959d254a, 0x4d86729e
    .quad 0x41828f5cc1d7eb85, 0x3fc000007f800000, 0x41004049556e4100, 0x4100c0e0c9a04049
    .quad 0x7fffff087f80007f, 0xff8016000b7f080c, 0x404776c8b4395810, 0x402125e353f7ced9
    .quad 0xbfd3333340cccccd, 0x3fc000003f445a1d, 0x40497e01d085bbf2, 0xd3ac7e01af317e01
    .quad 0x7fff8036ff808080, 0x7f7f8080800c7f7f, 0x402611eb851eb852, 0x16c334037222381f
    .quad 0x3fc000003fc00000, 0x41b0a3d73fc00000, 0x4049d1bbc0e0c6d8, 0x41007e017e01c0e0
    .quad 0xf57fff07ffff7f7f, 0xecff29807f80ff7f, 0x40022b020c49ba5e, 0xe39efb25
    .quad 0x7f80000080000000, 0x80000000bfe51eb8, 0x5378b89c7e01d245, 0xb0c047bac0e04100
    .quad 0x380037f0f80ff7f, 0xc7fff0e7fff1800, 0x40415d916872b021, 0x13c1ddf73
    .quad 0x7f800000bfa374bc, 0x3fc00000c1e07ae1, 0x4049410036124049, 0x36c2c0e04100b73e
    .quad 0xffff7f09ff807f0c, 0xc06ffff0e80fb80, 0xde182567bc055b0b, 0x314b93bb2a385a8a
    .quad 0xbd9168733ecdd2f2, 0x3fc000007f800000, 0x32b14049abb94049, 0x376b404941004100
    .quad 0x2beffff328206ff, 0x80056f0f7fffffff, 0x403159999999999a, 0xdc107fddded688da
    .quad 0x7f8000003fc00000, 0x3f41cac1bfded917, 0x4049c6597e01d211, 0x4049b9f8d40cc0e0
    .quad 0x2d0b7f7f03800589, 0x5007fffff808080, 0x4030228f5c28f5c3, 0xfce049e9cd3304f9
    .quad 0x7f80000080000000, 0x3fc000003fc00000, 0xc7d5c0e07e017e01, 0xb72c7e017e01c0e0
    .quad 0xb7f8005806805e1, 0x1409ff01ff0c050d, 0x40427c6a7ef9db23, 0x13b1bb976
    .quad 0xc21d999a3fc00000, 0x3e49ba5e420470a4, 0x41004049c0e0c0e0, 0x7e017e013815c0e0
    .quad 0xc90b07f6080ff7f, 0x7fffff7f7f05057f, 0x19665e37b33da4d4, 0x446331df05cc9c00
    .quad 0xc1f200003fd0e560, 0x7f8000007f800000, 0x32ee404940494049, 0x4100c0e0ccca4100
    .quad 0x967fffff800b807f, 0xff057f0fff09081c, 0x4c6b51da970393c4, 0x28443ba3d1cce4ec
    .quad 0x800000003fc00000, 0xbc34395880000000, 0x4049410040497e01, 0xc73d7e014049c0e0
    .quad 0xd0ffff7fff250874, 0xff7fff1f7f7f80ff, 0xb5bb3fb6827ad163, 0x1c61ef6c8
    .quad 0x3fc000007f800000, 0x3fc0000080000000, 0xc0e052b07e014049, 0xb745410051254049
    .quad 0xfff57fff7f7fffff, 0x80ff3800ffff8002, 0xf0876257, 0x400d2d0e56041893
    .quad 0x3ff45a1d3fb81062, 0xbf16c8b480000000, 0xc0e07e01c56d4100, 0xcabbc08dc0e04049
    .quad 0x80ff7f7f7f800eff, 0x7f7fff0bff0f800d, 0xa82985dcc7acb98f, 0x4045a4bc6a7ef9db
    .quad 0xc1687ae17f800000, 0x8000000080000000, 0x3926c0e0390dc0e0, 0x51274100c3ff398e
    .quad 0x49ff7f80047f8080, 0xcff08ff98800b8a, 0x4035b78d4fdf3b64, 0x1b081cd53
    .quad 0xc210333380000000, 0x41a3333380000000, 0x40494049c0e04049, 0x4100404955454049
    .quad 0x7800bebc08080ff, 0xfaff007f807f7f80, 0xc035d53f7ced9168, 0x3fa2b588dba5a7cf
    .quad 0xbfad0e5680000000, 0x41cccccd80000000, 0xc4f6410042d5546f, 0xd30ace6d41004049
    .quad 0x80e4ff807f7ff201, 0x7f80807fff807fff, 0xc03511eb851eb852, 0x308ba848
    .quad 0x3fc0000080000000, 0xbff2f1aa3cdd2f1b, 0x4100b1437e013b71, 0x535a414eb2d24cfd
    .quad 0x80ff80ff7f80ce00, 0xff807f0080ffffff, 0x4033c395810624dd, 0x40222c083126e979
    .quad 0x7f8000007f800000, 0x7f80000080000000, 0xb1fe5198c0e0b964, 0xc533b9674049c508
    .quad 0x7f0eff7f577fff7f, 0xff7f7f097b0f7f80, 0x131fd7a5d, 0x6c251928254a4e21
    .quad 0xbfd53f7d3fc00000, 0x3fd810623e5f3b64, 0x4049547f7e014049, 0x404946e5d3624630
    .quad 0xff8000808083ff29, 0xd070907ff7f0384, 0xc03bf8d4fdf3b646, 0x554ec63c0b267168
    .quad 0x3fc000007f800000, 0xbfdf1aa080000000, 0x4049b434c0e03779, 0x41007e0145973c9b
    .quad 0x7f00fffe0a80807f, 0x7fff018080807f80, 0xa71033cb, 0x2bd4ffea2dead971
    .quad 0x41b4a3d77f800000, 0x80000000417c51ec, 0x4100bbbdd40f4049, 0x7e0140494049c0e0
    .quad 0xaf06599f067f03ff, 0x2eff0d8080ffff80, 0x3959fa06bb187e1c, 0x4041fdd2f1a9fbe7
    .quad 0x41135c29c185851f, 0x800000007f800000, 0x7e01b8edc0e04875, 0x3ae6c0e0ab357e01
    .quad 0xb5ff809005ffffff, 0x80ff09ff7f047f80, 0x4027072b020c49ba, 0x1d05f57cc
    .quad 0x3f88b43940451eb8, 0x7f8000003f30a3d7, 0xc0e07e017e01c0e0, 0x7e017e017e014049
    .quad 0xa80807fffff7f7f, 0x7f096380ffff4aff, 0x14c3f2e1b, 0x6cc921aa023452c0
    .quad 0x80000000c1f13333, 0x7f80000080000000, 0x4b5b4100c0e0c269, 0x410040497e017e01
    .quad 0x7e5ff7f80ff7f03, 0x808080800103ff01, 0xc420a11f, 0xffa37fbb
    .quad 0x419dae143fc00000, 0x3fc0000080000000, 0x4bf844e141004049, 0xbb67bbb8404943f9
    .quad 0x80ff8002040c0bff, 0x6e80000c8080807f, 0xc28834af9a45d128, 0x4030b020c49ba5e3
    .quad 0x7f80000080000000, 0x80000000418370a4, 0xb6f5410041004a8b, 0x7e014049c0e0392f
    .quad 0x1b2008007046e50, 0x808019aa090d097f, 0xad01d0c1, 0xf2099a44e7a6067c
    .quad 0x41d11eb8419eb852, 0xc0b28f5c7f800000, 0x7e01c0e0b9664049, 0xc525404940497e01
    .quad 0x7fffffff02ffe502, 0x808eff0a80e22cdb, 0xfd96de5b, 0xee6223744bfd80ea
    .quad 0x8000000041d370a4, 0x7f800000bfd78d50, 0x504a487547567e01, 0x53e8c0e0c31c7e01
    .quad 0x7fff7fff7f8080ff, 0xffff80be7f807fff, 0xc302fa29, 0xced20580
    .quad 0xc21cf5c3c1991eb8, 0x8000000080000000, 0x4049c0e0c0e03863, 0xc53941007e01b8a9
    .quad 0x807f030280020f80, 0x7f6b8f7f80800d05, 0xbfff99999999999a, 0x7c847a61
    .quad 0x800000003fe6a7f0, 0x8000000080000000, 0x7e01402c4100b18a, 0xd467c0e0c29ed134
    .quad 0x7f059800fff7ff80, 0x7f697f0c7f0e8080, 0xc69dd9c541b11cfa, 0x79170d08523454c0
    .quad 0x3fc000003fc00000, 0x7f8000003fa2f1aa, 0x7e0150b4b806c0e0, 0x40494049d53a4100
    .quad 0x8090100a807f7f01, 0xff66808080410bff, 0x13e29d240, 0x404828d4fdf3b646
    .quad 0xbdb020c5c1815c29, 0x8000000040e1eb85, 0x4100b57cd4557e01, 0x410037cc4100554a
    .quad 0xff000480fd7fff80, 0x7fb88080b17f0bff, 0x8c0709ee2cf9d78, 0x6917cc6
    .quad 0x420f851fc1c3851f, 0x7f8000003fc00000, 0x7e01d561bbe6c0e0, 0x47c37e014049bb6a
    .quad 0x7f807fd205070a7f, 0x7fff7f00040961ff, 0x189c12df, 0xc03b9ef9db22d0e5
    .quad 0x7f80000080000000, 0x3fc00000c1b95c29, 0xc0e046a8ba804100, 0x7e01d47d3129d57d
    .quad 0x7ffffff566ff807f, 0x7f7f5b80ffff7f, 0x4042ff1a9fbe76c9, 0x95654d3317bd7b69
    .quad 0x3fc91687c21cd70a, 0x41c50a3d7f800000, 0x4100462d4100c5df, 0x44ca41004049be7d
    .quad 0x3807f093bff0f7f, 0xff7f7fffd97fff07, 0x41e9694d, 0x154b86dd5
    .quad 0xbf49fbe741c66666, 0x8000000080000000, 0xb9bb7e01d4814049, 0x391ac0e04100b70a
    .quad 0x7f7f0e7f807f0f01, 0x457fff0d8980ff7f, 0x1b4a2b455095a55c, 0x87ec6c76cb129ea2
    .quad 0x7f80000080000000, 0x419f5c29406147ae, 0x4100404950584100, 0x3990c0e054ad450f
    .quad 0xb7f07007f0d8080, 0x80807f067f7fff06, 0x40361a5e353f7cee, 0x8bb5a49c042807b3
    .quad 0x7f8000007f800000, 0x3e8dd2f2c209c28f, 0x404942adc0e0d116, 0x4100d2c7421cb616
    .quad 0x7fea7f1a7f8004, 0x7f808a7fff800d7f, 0x6426fbea036a0352, 0x40111374bc6a7efa
    .quad 0xc1fe00003f666666, 0x41a63d7141bf999a, 0x50eed42a5597476d, 0x43d3c0e07e017e01
    .quad 0xff0f7f7fff7f640d, 0x80800409ad06ff7f, 0xf02a7cd5, 0x1625879ef
    .quad 0x800000007f800000, 0x3fc00000bf904189, 0x41004049c0e0d457, 0x479e41004100d4d1
    .quad 0x7f7f7fff0001ff0b, 0x5c480807f38084c, 0x7f6fa049ecfe220a, 0xc0193126e978d4fe
    .quad 0x7f8000007f800000, 0x41a947aebfc872b0, 0x41007e0140494049, 0xb9114100b60c4100
    .quad 0x9802080807fd5ed, 0x7e71ffff7f7fb778, 0x3fd449ba5e353f7d, 0xc039d7ced916872b
    .quad 0xc1fc7ae180000000, 0x40c28f5c3fc00000, 0xc0e07e01c173d05f, 0xb48c404941004100
    .quad 0x480ff0c0e7f00ff, 0x7f7f09037fff80f2, 0xd8d16f9b2bf15311, 0x811ad4123e82fb8b
    .quad 0x3fc000007f800000, 0x800000003fc00000, 0xb2bbd1514049af6b, 0x7e0139d67e014100
    .quad 0x80ff7f7fffffffff, 0x7f8009ff7f807ffd, 0x48ed258c, 0x4023db22d0e56042
    .quad 0x8000000080000000, 0x800000004202f5c3, 0xc0e03fdb7e017e01, 0x7e01b60cb6634100
    .quad 0x800a7f7f7f0a7f05, 0x7f027fff80f9cb80, 0x1316d022, 0xc047f22d0e560419
    .quad 0x3fc000003fc00000, 0x3fc0000080000000, 0xc0e0c0e04049c40b, 0x4100cfc04ee87e01
    .quad 0x8a7f0380eefff87f, 0xffff7fac0180ff07, 0x32dada7b6d2843, 0x403ec28f5c28f5c3
flags:
    .word 0x3c8009, 0x3c003c, 0x8009c3a5, 0x5a5ac3a5, 0xf0f7777, 0x80048004, 0x5a5a002f, 0x8012001a
    .word 0xff7777, 0x11118009, 0xf0f00ff, 0x80088009, 0x168012, 0xf0f1111, 0x101ffff, 0x80018008
    .word 0x80345a5a, 0x388026, 0x1018009, 0x777700ff, 0x8012ffff, 0xf0f8026, 0x3b6d5a5a, 0xffff7777
    .word 0x8008001a, 0x80128009, 0x80010101, 0x168009, 0x80267777, 0xf0f0016, 0xf0f5a5a, 0x3c8012
    .word 0x5a5a003c, 0x80180028, 0x7777a3c5, 0x288009, 0x380f0f, 0x388004, 0x3b6d003c, 0x80080016
    .word 0x8008002f, 0x160101, 0x80125a5a, 0x80098001, 0x3b6d0038, 0x288026, 0x8018001a, 0x1010f0f
    .word 0x3c0f0f, 0x7777ffff, 0x3c5a5a, 0x5a5a1111, 0x381010, 0x5a5a8026, 0x8008002f, 0x80128009
    .word 0x3b6d8026, 0x3b6d1010, 0xff8001, 0xf0fa3c5, 0x1600ff, 0x381010, 0xa3c58004, 0xffffffff
    .word 0x80098004, 0x1a8012, 0x288034, 0x80048001, 0x80348001, 0x80010101, 0x16003c, 0x80040016
    .word 0x285a5a, 0x2f5a5a, 0x5a5a7777, 0xf0f8008, 0x1010028, 0x2f0038, 0xa3c51111, 0x38c3a5
    .word 0x80048009, 0x10108004, 0xffff00ff, 0xffff003c, 0x10101010, 0xff8001, 0x380f0f, 0xc3a5002f
    .word 0x1a8009, 0x11110101, 0x3b6d7777, 0x16003c, 0x8012001a, 0x388034, 0x11110101, 0xff002f
    .word 0x1011010, 0x80128001, 0x8001ffff, 0xa3c58008, 0x165a5a, 0x3b6d8026, 0x1600ff, 0x380016
    .word 0xff3b6d, 0x288018, 0x80018009, 0x5a5ac3a5, 0x2f5a5a, 0x10108012, 0x10108004, 0x281111
    .word 0x801800ff, 0x11118008, 0x160028, 0x80128004, 0x80268012, 0x77770028, 0x1011111, 0x80013b6d
    .word 0x38002f, 0x8001a3c5, 0xff00ff, 0x77770016, 0x10100028, 0x1aa3c5, 0xff7777, 0x11118012
    .word 0x8008002f, 0x8001003c, 0x38002f, 0x1018034, 0x111100ff, 0x168004, 0xa3c51111, 0x77778008
    .word 0x8009c3a5, 0x80097777, 0x80188012, 0xa3c5002f, 0x1011010, 0x1a001a, 0x77778012, 0x288001
    .word 0x80088009, 0xffc3a5, 0x11118001, 0x3c0016, 0xffffa3c5, 0xff1111, 0x80080f0f, 0x3c0f0f
    .word 0x80261010, 0x101002f, 0x385a5a, 0xa3c5001a, 0x283b6d, 0x1018012, 0x111100ff, 0x80268001
    .word 0x8026ffff, 0x10108004, 0x5a5a0f0f, 0x80088034, 0xffc3a5, 0x8018ffff, 0x80080016, 0x1a7777
    .word 0x80188008, 0xc3a58001, 0x16003c, 0x80040101, 0x7777001a, 0x10108009, 0x1a002f, 0x80128001
    .word 0xc3a500ff, 0x1a001a, 0x5a5a00ff, 0x2f0038, 0xffff0038, 0x1010a3c5, 0x80180101, 0x803400ff
    .word 0x1111c3a5, 0x2f5a5a, 0x77773b6d, 0x801800ff, 0xa3c50016, 0x1a8012, 0x8008c3a5, 0xa3c50101
    .word 0x80180101, 0x5a5ac3a5, 0x8034c3a5, 0x80128034, 0x800100ff, 0x80088026, 0x77770028, 0x38ffff
    .word 0x80180016, 0x80343b6d, 0x1a0028, 0x1a7777, 0x802600ff, 0x3c003c, 0xa3c58008, 0x1011111
    .word 0x80260038, 0x10100016, 0x280016, 0xffff8018, 0x80098018, 0x77778018, 0x101c3a5, 0x1aa3c5
    .word 0x380016, 0x8004001a, 0xf0f8008, 0x5a5a8004, 0xf0f001a, 0x2f00ff, 0xa3c50038, 0x10100016
    .word 0x80268001, 0x380016, 0xff3b6d, 0x80090101, 0x80010016, 0x168018, 0x80340038, 0x168009
    .word 0x80268012, 0x80040038, 0x80080101, 0x1a0f0f, 0x77775a5a, 0x80268018, 0x168012, 0x10101010
    .word 0x80180f0f, 0x16c3a5, 0xa3c58026, 0x3b6d8004, 0x288004, 0x80018004, 0x1010002f, 0x77778004
    .word 0x80268008, 0x3c8004, 0xa3c50f0f, 0x80180f0f, 0x3c003c, 0x8026ffff, 0x80260028, 0x8012a3c5

    .bss
    .balign 16
saved: .skip 73360

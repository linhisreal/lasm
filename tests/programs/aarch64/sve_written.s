# exit: 0
.arch armv9-a+sve2-aes+sve2-sm4+sve2-sha3+sve2-bitperm+f32mm+bf16+i8mm+fp16+sme+sme-f64f64+sme-i16i64
.text
.global _start
_start:
    mov x0, #0
    ldr x1, =8192
    mov x2, #7
    mov x3, #0x22
    mov x4, #-1
    mov x5, #0
    mov x8, #222
    svc #0
    mov x28, x0
    adr x1, made
    ldr x2, =4296
1:  ldr w3, [x1], #4
    str w3, [x0], #4
    subs x2, x2, #4
    b.ne 1b
    ic ivau, x28
    dsb ish
    isb
    mov x27, #0
next:
    ldr x20, =ints
    ldr x21, =floats
    tst x27, #1
    csel x20, x20, x21, eq
    ldr x19, =buffer
    mov x18, #0
2:  ldr x17, [x20, x18]
    str x17, [x19, x18]
    add x18, x18, #8
    cmp x18, #512
    b.ne 2b
    ldr z0, [x20, #0, mul vl]
    ldr z1, [x20, #1, mul vl]
    ldr z2, [x20, #2, mul vl]
    ldr z3, [x20, #3, mul vl]
    ldr z4, [x20, #4, mul vl]
    ldr z5, [x20, #5, mul vl]
    ldr z6, [x20, #6, mul vl]
    ldr z7, [x20, #7, mul vl]
    ldr z8, [x20, #8, mul vl]
    ldr z9, [x20, #9, mul vl]
    ldr z10, [x20, #10, mul vl]
    ldr z11, [x20, #11, mul vl]
    ldr z12, [x20, #12, mul vl]
    ldr z13, [x20, #13, mul vl]
    ldr z14, [x20, #14, mul vl]
    ldr z15, [x20, #15, mul vl]
    ldr z16, [x20, #16, mul vl]
    ldr z17, [x20, #17, mul vl]
    ldr z18, [x20, #18, mul vl]
    ldr z19, [x20, #19, mul vl]
    ldr z20, [x20, #20, mul vl]
    ldr z21, [x20, #21, mul vl]
    ldr z22, [x20, #22, mul vl]
    ldr z23, [x20, #23, mul vl]
    ldr z24, [x20, #24, mul vl]
    ldr z25, [x20, #25, mul vl]
    ldr z26, [x20, #26, mul vl]
    ldr z27, [x20, #27, mul vl]
    ldr z28, [x20, #28, mul vl]
    ldr z29, [x20, #29, mul vl]
    ldr z30, [x20, #30, mul vl]
    ldr z31, [x20, #31, mul vl]
    ldr x21, =smalls
    ldr z5, [x21]
    ldr x21, =smalls
    ldr z6, [x21, #1, mul vl]
    ldr x21, =buffer
    mov z7.d, x21
    add z6.d, z6.d, z7.d
    ldr z7, [x20, #7, mul vl]
    ldr x21, =flags
    ldr p0, [x21, #0, mul vl]
    ldr p1, [x21, #1, mul vl]
    ldr p2, [x21, #2, mul vl]
    ldr p3, [x21, #3, mul vl]
    ldr p4, [x21, #4, mul vl]
    ldr p5, [x21, #5, mul vl]
    ldr p6, [x21, #6, mul vl]
    ldr p7, [x21, #7, mul vl]
    ldr p8, [x21, #8, mul vl]
    ldr p9, [x21, #9, mul vl]
    ldr p10, [x21, #10, mul vl]
    ldr p11, [x21, #11, mul vl]
    ldr p12, [x21, #12, mul vl]
    ldr p13, [x21, #13, mul vl]
    ldr p14, [x21, #14, mul vl]
    ldr p15, [x21, #15, mul vl]
    setffr
    ldp x0, x1, [x20]
    mov x2, #3
    mov x3, #-5
    mov x4, #1000
    ldr x5, =buffer+256
    mov x6, #2
    mov x12, #1
    mov x13, #7
    mov x14, #12
    mov x15, #30
    msr nzcv, xzr
    add x17, x28, x27, lsl #3
    blr x17
    mrs x16, nzcv
    ldr x5, =state
    stp x0, x1, [x5]
    stp x2, x3, [x5, #16]
    stp x4, x16, [x5, #32]
    mov z6.d, #0
    add x5, x5, #48
    str p0, [x5, #0, mul vl]
    str p1, [x5, #1, mul vl]
    str p2, [x5, #2, mul vl]
    str p3, [x5, #3, mul vl]
    str p4, [x5, #4, mul vl]
    str p5, [x5, #5, mul vl]
    str p6, [x5, #6, mul vl]
    str p7, [x5, #7, mul vl]
    str p8, [x5, #8, mul vl]
    str p9, [x5, #9, mul vl]
    str p10, [x5, #10, mul vl]
    str p11, [x5, #11, mul vl]
    str p12, [x5, #12, mul vl]
    str p13, [x5, #13, mul vl]
    str p14, [x5, #14, mul vl]
    str p15, [x5, #15, mul vl]
    add x5, x5, #32
    rdffr p0.b
    str p0, [x5]
    str xzr, [x5, #8]
    add x5, x5, #16
    str z0, [x5, #0, mul vl]
    str z1, [x5, #1, mul vl]
    str z2, [x5, #2, mul vl]
    str z3, [x5, #3, mul vl]
    str z4, [x5, #4, mul vl]
    str z5, [x5, #5, mul vl]
    str z6, [x5, #6, mul vl]
    str z7, [x5, #7, mul vl]
    str z8, [x5, #8, mul vl]
    str z9, [x5, #9, mul vl]
    str z10, [x5, #10, mul vl]
    str z11, [x5, #11, mul vl]
    str z12, [x5, #12, mul vl]
    str z13, [x5, #13, mul vl]
    str z14, [x5, #14, mul vl]
    str z15, [x5, #15, mul vl]
    str z16, [x5, #16, mul vl]
    str z17, [x5, #17, mul vl]
    str z18, [x5, #18, mul vl]
    str z19, [x5, #19, mul vl]
    str z20, [x5, #20, mul vl]
    str z21, [x5, #21, mul vl]
    str z22, [x5, #22, mul vl]
    str z23, [x5, #23, mul vl]
    str z24, [x5, #24, mul vl]
    str z25, [x5, #25, mul vl]
    str z26, [x5, #26, mul vl]
    str z27, [x5, #27, mul vl]
    str z28, [x5, #28, mul vl]
    str z29, [x5, #29, mul vl]
    str z30, [x5, #30, mul vl]
    str z31, [x5, #31, mul vl]
    ldr x0, =sum
    ldr x1, [x0]
    ldr x2, =state
    ldr x3, =state+1120
    ldr x4, =0x9e3779b97f4a7c15
5:  ldr x5, [x2], #8
    eor x1, x5, x1, ror #7
    mul x1, x1, x4
    cmp x2, x3
    b.ne 5b
    str x1, [x0]
    add x27, x27, #1
    tst x27, #7
    b.eq print
    cmp x27, #537
    b.ne next
print:
    ldr x1, =line
    ldr x4, [x0]
    str xzr, [x0]
    mov x2, #15
6:  and w3, w4, #15
    add w5, w3, #48
    add w6, w3, #87
    cmp w3, #10
    csel w3, w5, w6, lo
    strb w3, [x1, x2]
    lsr x4, x4, #4
    subs x2, x2, #1
    b.pl 6b
    mov x0, #1
    mov x2, #17
    mov x8, #64
    svc #0
    cmp x27, #537
    b.ne next
    mov x0, #0
    mov x8, #93
    svc #0
    .ltorg
made:
    abs z0.b, p7/m, z29.b
    ret
    adclb z24.d, z24.d, z15.d
    ret
    adclt z0.d, z21.d, z4.d
    ret
    add z13.b, p6/m, z13.b, z11.b
    ret
    addhnb z16.b, z2.h, z3.h
    ret
    addhnt z24.b, z17.h, z29.h
    ret
    addp z12.b, p4/m, z12.b, z26.b
    ret
    addpl x0, x2, #28
    ret
    addspl x4, x0, #0
    ret
    addsvl x4, x2, #2
    ret
    addvl x1, x2, #-4
    ret
    aesd z11.b, z11.b, z31.b
    ret
    aese z4.b, z4.b, z3.b
    ret
    aesimc z19.b, z19.b
    ret
    and p7.b, p1/z, p13.b, p12.b
    ret
    ands p13.b, p3/z, p6.b, p13.b
    ret
    andv b28, p1, z8.b
    ret
    asr z1.b, p0/m, z1.b, #7
    ret
    asrd z26.b, p7/m, z26.b, #4
    ret
    asrr z10.b, p4/m, z10.b, z8.b
    ret
    bcax z14.d, z14.d, z9.d, z18.d
    ret
    bdep z20.b, z28.b, z27.b
    ret
    bext z13.b, z10.b, z25.b
    ret
    bfcvt z12.h, p5/m, z22.s
    ret
    bfcvtnt z11.h, p7/m, z24.s
    ret
    bfdot z23.s, z29.h, z20.h
    ret
    bfmlalb z22.s, z23.h, z3.h
    ret
    bfmlalt z17.s, z4.h, z0.h
    ret
    bfmmla z2.s, z10.h, z31.h
    ret
    bgrp z25.b, z26.b, z22.b
    ret
    bic p2.b, p10/z, p13.b, p13.b
    ret
    bics p13.b, p8/z, p1.b, p13.b
    ret
    brka p4.b, p13/m, p1.b
    ret
    brkas p9.b, p2/z, p15.b
    ret
    brkb p9.b, p2/m, p7.b
    ret
    brkbs p8.b, p7/z, p9.b
    ret
    brkn p5.b, p2/z, p8.b, p5.b
    ret
    brkns p7.b, p13/z, p4.b, p7.b
    ret
    brkpa p12.b, p2/z, p8.b, p7.b
    ret
    brkpas p6.b, p15/z, p3.b, p6.b
    ret
    brkpb p7.b, p3/z, p2.b, p11.b
    ret
    brkpbs p9.b, p13/z, p14.b, p3.b
    ret
    bsl z16.d, z16.d, z28.d, z12.d
    ret
    bsl1n z25.d, z25.d, z26.d, z24.d
    ret
    bsl2n z14.d, z14.d, z26.d, z23.d
    ret
    cadd z15.b, z15.b, z9.b, #270
    ret
    cdot z8.d, z30.h, z16.h, #90
    ret
    clasta b17, p1, b17, z31.b
    ret
    clastb b5, p7, b5, z30.b
    ret
    cls z27.b, p0/m, z0.b
    ret
    clz z19.b, p4/m, z21.b
    ret
    cmla z15.b, z26.b, z14.b, #180
    ret
    cmpeq p1.b, p4/z, z19.b, #1
    ret
    cmpge p4.b, p3/z, z4.b, #0
    ret
    cmpgt p14.b, p4/z, z7.b, #11
    ret
    cmphi p11.b, p4/z, z23.b, #2
    ret
    cmphs p2.b, p2/z, z13.b, #111
    ret
    cmple p1.b, p5/z, z29.b, #-6
    ret
    cmplo p3.b, p5/z, z1.b, #44
    ret
    cmpls p4.b, p1/z, z2.b, #5
    ret
    cmplt p12.b, p2/z, z12.b, #12
    ret
    cmpne p13.b, p1/z, z22.b, #-6
    ret
    cnot z24.b, p5/m, z16.b
    ret
    cnt z2.b, p0/m, z23.b
    ret
    cntb x1
    ret
    cntd x3, #28
    ret
    cnth x1
    ret
    cntp x1, p0, p3.b
    ret
    cntw x0, #21
    ret
    compact z8.d, p6, z13.d
    ret
    ctermeq w4, w2
    ret
    ctermne w4, w3
    ret
    decb x0, #27
    ret
    decd x2, #19
    ret
    dech x0, #15
    ret
    decp x4, p0.b
    ret
    decw x3
    ret
    dupm z3.b, #0x20
    ret
    eor p3.b, p3/z, p0.b, p14.b
    ret
    eor3 z16.d, z16.d, z2.d, z4.d
    ret
    eorbt z17.b, z11.b, z16.b
    ret
    eors p4.b, p15/z, p10.b, p3.b
    ret
    eortb z30.b, z14.b, z14.b
    ret
    eorv b17, p1, z15.b
    ret
    ext z24.b, z24.b, z27.b, #217
    ret
    fabd z18.d, p4/m, z18.d, z21.d
    ret
    fabs z24.d, p5/m, z17.d
    ret
    facge p13.d, p2/z, z23.d, z21.d
    ret
    facgt p11.d, p1/z, z10.d, z11.d
    ret
    fadd z11.d, p6/m, z11.d, #1.0
    ret
    fadda d4, p2, d4, z13.d
    ret
    faddp z29.d, p1/m, z29.d, z28.d
    ret
    faddv d18, p6, z17.d
    ret
    fcadd z8.d, p7/m, z8.d, z14.d, #270
    ret
    fcmeq p7.d, p2/z, z12.d, #0.0
    ret
    fcmge p10.d, p4/z, z13.d, #0.0
    ret
    fcmgt p8.d, p5/z, z0.d, #0.0
    ret
    fcmla z31.d, p4/m, z18.d, z16.d, #90
    ret
    fcmle p5.d, p6/z, z2.d, #0.0
    ret
    fcmlt p11.d, p5/z, z1.d, #0.0
    ret
    fcmne p10.d, p0/z, z12.d, #0.0
    ret
    fcmuo p4.d, p7/z, z23.d, z4.d
    ret
    fcvt z28.d, p4/m, z19.h
    ret
    fcvtlt z25.d, p0/m, z28.s
    ret
    fcvtnt z16.h, p4/m, z17.s
    ret
    fcvtx z13.s, p3/m, z27.d
    ret
    fcvtxnt z27.s, p1/m, z25.d
    ret
    fcvtzs z28.d, p3/m, z2.d
    ret
    fcvtzu z16.d, p2/m, z18.d
    ret
    fdiv z3.d, p1/m, z3.d, z29.d
    ret
    fdivr z26.d, p4/m, z26.d, z11.d
    ret
    fexpa z22.d, z11.d
    ret
    flogb z15.d, p1/m, z3.d
    ret
    fmad z31.d, p6/m, z18.d, z23.d
    ret
    fmax z25.d, p5/m, z25.d, #1.0
    ret
    fmaxnm z28.d, p2/m, z28.d, #0.0
    ret
    fmaxnmp z7.d, p2/m, z7.d, z31.d
    ret
    fmaxnmv d28, p6, z19.d
    ret
    fmaxp z15.d, p0/m, z15.d, z21.d
    ret
    fmaxv d17, p5, z19.d
    ret
    fmin z27.d, p5/m, z27.d, #0.0
    ret
    fminnm z1.d, p7/m, z1.d, #0.0
    ret
    fminnmp z3.d, p2/m, z3.d, z7.d
    ret
    fminnmv d17, p4, z3.d
    ret
    fminp z22.d, p2/m, z22.d, z10.d
    ret
    fminv d5, p6, z26.d
    ret
    fmla z31.d, p4/m, z24.d, z14.d
    ret
    fmlalb z28.s, z19.h, z20.h
    ret
    fmlalt z0.s, z0.h, z18.h
    ret
    fmls z9.d, p7/m, z27.d, z17.d
    ret
    fmlslb z25.s, z28.h, z20.h
    ret
    fmlslt z25.s, z31.h, z2.h
    ret
    fmmla z10.s, z29.s, z16.s
    ret
    fmov z14.d, #-7.500000000000000000e-01
    ret
    fmsb z27.d, p4/m, z25.d, z2.d
    ret
    fmul z16.d, p1/m, z16.d, #2.0
    ret
    fmulx z2.d, p0/m, z2.d, z12.d
    ret
    fneg z23.d, p5/m, z22.d
    ret
    fnmad z27.d, p7/m, z14.d, z11.d
    ret
    fnmla z31.d, p2/m, z9.d, z8.d
    ret
    fnmls z26.d, p7/m, z10.d, z2.d
    ret
    fnmsb z10.d, p2/m, z30.d, z2.d
    ret
    frecpe z26.d, z30.d
    ret
    frecps z14.d, z24.d, z25.d
    ret
    frecpx z23.d, p5/m, z21.d
    ret
    frinta z24.d, p3/m, z11.d
    ret
    frinti z7.d, p2/m, z12.d
    ret
    frintm z26.d, p6/m, z0.d
    ret
    frintn z2.d, p3/m, z30.d
    ret
    frintp z27.d, p4/m, z19.d
    ret
    frintx z17.d, p0/m, z3.d
    ret
    frintz z8.d, p5/m, z1.d
    ret
    frsqrte z22.d, z28.d
    ret
    frsqrts z0.d, z0.d, z18.d
    ret
    fscale z15.d, p6/m, z15.d, z24.d
    ret
    fsqrt z25.d, p7/m, z28.d
    ret
    fsub z10.d, p5/m, z10.d, #1.0
    ret
    fsubr z19.d, p0/m, z19.d, #0.5
    ret
    ftmad z0.d, z0.d, z10.d, #3
    ret
    ftsmul z25.d, z30.d, z31.d
    ret
    ftssel z15.d, z7.d, z13.d
    ret
    histcnt z10.d, p4/z, z2.d, z23.d
    ret
    histseg z22.b, z16.b, z2.b
    ret
    incb x4, #14
    ret
    incd x4, #19
    ret
    inch x2, #20
    ret
    incp x1, p0.b
    ret
    incw x0
    ret
    index z30.b, #-1, #15
    ret
    insr z22.b, b27
    ret
    lasta b21, p1, z15.b
    ret
    lastb b1, p3, z3.b
    ret
    ld1b {z18.b}, p2/z, [x5, #-7, mul vl]
    ret
    ld1b {z2.d}, p6/z, [z6.d, #9]
    ret
    ld1d {z26.d}, p3/z, [x5, #-2, mul vl]
    ret
    ld1d {z14.d}, p4/z, [z6.d, #88]
    ret
    ld1h {z16.d}, p5/z, [x5, #-6, mul vl]
    ret
    ld1h {z30.d}, p4/z, [z6.d, #46]
    ret
    ld1rb {z17.b}, p3/z, [x5, #14]
    ret
    ld1rd {z3.d}, p7/z, [x5, #232]
    ret
    ld1rh {z12.d}, p5/z, [x5, #82]
    ret
    ld1rqb {z28.b}, p0/z, [x5, #64]
    ret
    ld1rqd {z17.d}, p6/z, [x5, #112]
    ret
    ld1rqh {z25.h}, p4/z, [x5, #32]
    ret
    ld1rqw {z7.s}, p2/z, [x5, #-16]
    ret
    ld1rsb {z26.d}, p1/z, [x5, #63]
    ret
    ld1rsh {z17.d}, p5/z, [x5, #24]
    ret
    ld1rsw {z20.d}, p3/z, [x5, #232]
    ret
    ld1rw {z1.d}, p3/z, [x5, #128]
    ret
    ld1sb {z2.d}, p6/z, [x5, #-1, mul vl]
    ret
    ld1sb {z21.d}, p0/z, [z6.d, #8]
    ret
    ld1sh {z15.d}, p5/z, [x5, #-7, mul vl]
    ret
    ld1sh {z11.d}, p1/z, [z6.d, #14]
    ret
    ld1sw {z14.d}, p5/z, [x5, #3, mul vl]
    ret
    ld1sw {z18.d}, p6/z, [z6.d, #104]
    ret
    ld1w {z4.d}, p5/z, [x5, #2, mul vl]
    ret
    ld1w {z22.d}, p6/z, [z6.d, #84]
    ret
    ld2b {z14.b-z15.b}, p6/z, [x5, #-2, mul vl]
    ret
    ld2d {z11.d-z12.d}, p2/z, [x5, #-8, mul vl]
    ret
    ld2h {z7.h-z8.h}, p1/z, [x5, #-16, mul vl]
    ret
    ld2w {z11.s-z12.s}, p6/z, [x5, #8, mul vl]
    ret
    ld3b {z7.b-z9.b}, p4/z, [x5, #-12, mul vl]
    ret
    ld3d {z26.d-z28.d}, p7/z, [x5, #-18, mul vl]
    ret
    ld3h {z30.h-z0.h}, p0/z, [x5, #-15, mul vl]
    ret
    ld3w {z26.s-z28.s}, p6/z, [x5, #18, mul vl]
    ret
    ld4b {z31.b-z2.b}, p4/z, [x5, #-20, mul vl]
    ret
    ld4d {z9.d-z12.d}, p7/z, [x5, #8, mul vl]
    ret
    ld4h {z26.h-z29.h}, p0/z, [x5, #-16, mul vl]
    ret
    ld4w {z19.s-z22.s}, p2/z, [x5, #28, mul vl]
    ret
    ldff1b {z17.b}, p4/z, [x5, x6]
    ret
    ldff1b {z28.d}, p2/z, [z6.d, #4]
    ret
    ldff1d {z13.d}, p5/z, [x5, x6, lsl #3]
    ret
    ldff1d {z14.d}, p2/z, [z6.d, #56]
    ret
    ldff1h {z11.d}, p5/z, [x5, x6, lsl #1]
    ret
    ldff1h {z0.d}, p4/z, [z6.d, #20]
    ret
    ldff1sb {z28.d}, p3/z, [x5, x6]
    ret
    ldff1sb {z1.d}, p6/z, [z6.d, #16]
    ret
    ldff1sh {z17.d}, p0/z, [x5, x6, lsl #1]
    ret
    ldff1sh {z29.d}, p6/z, [z6.d, #14]
    ret
    ldff1sw {z19.d}, p5/z, [x5, x6, lsl #2]
    ret
    ldff1sw {z17.d}, p6/z, [z6.d, #100]
    ret
    ldff1w {z7.d}, p0/z, [x5, x6, lsl #2]
    ret
    ldff1w {z13.d}, p2/z, [z6.d, #104]
    ret
    ldnf1b {z14.b}, p6/z, [x5, #-7, mul vl]
    ret
    ldnf1d {z0.d}, p3/z, [x5, #4, mul vl]
    ret
    ldnf1h {z29.d}, p4/z, [x5, #3, mul vl]
    ret
    ldnf1sb {z29.d}, p6/z, [x5, #-1, mul vl]
    ret
    ldnf1sh {z11.d}, p6/z, [x5, #-5, mul vl]
    ret
    ldnf1sw {z0.d}, p2/z, [x5, #1, mul vl]
    ret
    ldnf1w {z0.d}, p3/z, [x5, #-8, mul vl]
    ret
    ldnt1b {z19.b}, p3/z, [x5, #2, mul vl]
    ret
    ldnt1b {z11.d}, p5/z, [z6.d, x6]
    ret
    ldnt1d {z21.d}, p0/z, [x5, #6, mul vl]
    ret
    ldnt1d {z26.d}, p4/z, [z6.d, x6]
    ret
    ldnt1h {z30.d}, p1/z, [z6.d, x6]
    ret
    ldnt1h {z8.h}, p0/z, [x5, #-7, mul vl]
    ret
    ldnt1sb {z13.d}, p7/z, [z6.d, x6]
    ret
    ldnt1sh {z26.d}, p2/z, [z6.d, x6]
    ret
    ldnt1sw {z20.d}, p4/z, [z6.d, x6]
    ret
    ldnt1w {z7.d}, p5/z, [z6.d, x6]
    ret
    ldnt1w {z29.s}, p0/z, [x5, #-1, mul vl]
    ret
    ldr p0, [x5, #5, mul vl]
    ret
    lsl z26.b, p2/m, z26.b, #3
    ret
    lslr z25.b, p2/m, z25.b, z1.b
    ret
    lsr z31.b, p4/m, z31.b, #3
    ret
    lsrr z18.b, p1/m, z18.b, z30.b
    ret
    mad z26.b, p7/m, z30.b, z20.b
    ret
    match p15.b, p3/z, z17.b, z7.b
    ret
    mla z21.b, p7/m, z2.b, z4.b
    ret
    mls z11.b, p2/m, z21.b, z30.b
    ret
    mov p10.b, p14.b
    ret
    movs p1.b, p4.b
    ret
    msb z26.b, p4/m, z4.b, z23.b
    ret
    mul z26.b, p0/m, z26.b, z17.b
    ret
    nand p12.b, p5/z, p15.b, p10.b
    ret
    nands p13.b, p10/z, p12.b, p1.b
    ret
    nbsl z7.d, z7.d, z18.d, z26.d
    ret
    neg z22.b, p4/m, z24.b
    ret
    nmatch p2.b, p3/z, z18.b, z31.b
    ret
    nor p6.b, p4/z, p8.b, p9.b
    ret
    nors p5.b, p3/z, p8.b, p12.b
    ret
    not p15.b, p9/z, p6.b
    ret
    nots p10.b, p15/z, p12.b
    ret
    orn p5.b, p11/z, p14.b, p15.b
    ret
    orns p12.b, p15/z, p0.b, p2.b
    ret
    orr p1.b, p14/z, p3.b, p1.b
    ret
    orrs p14.b, p5/z, p9.b, p6.b
    ret
    orv b16, p7, z9.b
    ret
    pfirst p6.b, p15, p6.b
    ret
    pmul z17.b, z4.b, z11.b
    ret
    pmullb z18.d, z2.s, z14.s
    ret
    pmullt z17.d, z11.s, z2.s
    ret
    pnext p5.b, p1, p5.b
    ret
    psel p12, p7, p8.b[w12, 10]
    ret
    ptest p5, p6.b
    ret
    ptrue p8.b, #23
    ret
    ptrues p5.b, #25
    ret
    punpkhi p3.h, p2.b
    ret
    punpklo p12.h, p13.b
    ret
    raddhnb z3.b, z4.h, z14.h
    ret
    raddhnt z20.b, z19.h, z27.h
    ret
    rax1 z18.d, z29.d, z16.d
    ret
    rbit z26.b, p2/m, z22.b
    ret
    rdsvl x1, #-19
    ret
    rdvl xzr, #-26
    ret
    rev p4.b, p4.b
    ret
    revb z13.d, p5/m, z21.d
    ret
    revd z9.q, p5/m, z15.q
    ret
    revh z9.d, p6/m, z21.d
    ret
    revw z8.d, p2/m, z29.d
    ret
    rshrnb z3.b, z20.h, #5
    ret
    rshrnt z26.b, z23.h, #2
    ret
    rsubhnb z2.b, z25.h, z12.h
    ret
    rsubhnt z21.b, z12.h, z20.h
    ret
    saba z10.b, z14.b, z28.b
    ret
    sabalb z0.d, z3.s, z18.s
    ret
    sabalt z12.d, z0.s, z2.s
    ret
    sabd z31.b, p1/m, z31.b, z18.b
    ret
    sabdlb z12.d, z8.s, z19.s
    ret
    sabdlt z31.d, z30.s, z24.s
    ret
    sadalp z0.d, p6/m, z22.s
    ret
    saddlb z1.d, z1.s, z26.s
    ret
    saddlbt z1.d, z1.s, z31.s
    ret
    saddlt z26.d, z29.s, z10.s
    ret
    saddv d21, p5, z14.b
    ret
    saddwb z17.d, z28.d, z27.s
    ret
    saddwt z29.d, z0.d, z10.s
    ret
    sbclb z22.d, z8.d, z8.d
    ret
    sbclt z11.d, z16.d, z10.d
    ret
    sclamp z25.b, z12.b, z10.b
    ret
    scvtf z30.d, p1/m, z26.d
    ret
    sdiv z23.d, p2/m, z23.d, z24.d
    ret
    sdivr z2.d, p5/m, z2.d, z19.d
    ret
    sdot z1.d, z10.h, z1.h
    ret
    sel p9.b, p4, p1.b, p4.b
    ret
    shadd z23.b, p6/m, z23.b, z24.b
    ret
    shrnb z29.b, z26.h, #3
    ret
    shrnt z31.b, z24.h, #1
    ret
    shsub z8.b, p6/m, z8.b, z13.b
    ret
    shsubr z15.b, p2/m, z15.b, z16.b
    ret
    sli z2.b, z27.b, #1
    ret
    sm4e z23.s, z23.s, z30.s
    ret
    sm4ekey z14.s, z7.s, z15.s
    ret
    smax z15.b, p1/m, z15.b, z26.b
    ret
    smaxp z7.b, p5/m, z7.b, z21.b
    ret
    smaxv b7, p4, z17.b
    ret
    smin z0.b, p7/m, z0.b, z2.b
    ret
    sminp z7.b, p7/m, z7.b, z28.b
    ret
    sminv b25, p4, z31.b
    ret
    smlalb z1.d, z30.s, z11.s
    ret
    smlalt z8.d, z28.s, z13.s
    ret
    smlslb z10.d, z22.s, z31.s
    ret
    smlslt z10.d, z18.s, z23.s
    ret
    smmla z1.s, z21.b, z15.b
    ret
    smulh z21.b, p4/m, z21.b, z28.b
    ret
    smullb z22.d, z8.s, z8.s
    ret
    smullt z12.d, z23.s, z26.s
    ret
    splice z8.b, p7, z8.b, z1.b
    ret
    sqabs z11.b, p2/m, z4.b
    ret
    sqadd z10.b, p3/m, z10.b, z20.b
    ret
    sqcadd z18.b, z18.b, z22.b, #90
    ret
    sqdecb x1, #20
    ret
    sqdecd x3, #20
    ret
    sqdech x1, #17
    ret
    sqdecp x4, p5.b
    ret
    sqdecw x0, #28
    ret
    sqdmlalb z23.d, z18.s, z18.s
    ret
    sqdmlalbt z19.d, z23.s, z25.s
    ret
    sqdmlalt z26.d, z17.s, z21.s
    ret
    sqdmlslb z24.d, z27.s, z2.s
    ret
    sqdmlslbt z21.d, z13.s, z7.s
    ret
    sqdmlslt z2.d, z24.s, z23.s
    ret
    sqdmulh z3.b, z22.b, z23.b
    ret
    sqdmullb z20.d, z19.s, z20.s
    ret
    sqdmullt z2.d, z10.s, z1.s
    ret
    sqincb x3
    ret
    sqincd x2, #24
    ret
    sqinch x4
    ret
    sqincp x3, p11.b
    ret
    sqincw x1, #24
    ret
    sqneg z7.b, p7/m, z31.b
    ret
    sqrdcmlah z12.b, z26.b, z11.b, #0
    ret
    sqrdmlah z9.b, z8.b, z18.b
    ret
    sqrdmlsh z13.b, z15.b, z27.b
    ret
    sqrdmulh z18.b, z2.b, z7.b
    ret
    sqrshl z11.b, p5/m, z11.b, z11.b
    ret
    sqrshlr z4.b, p1/m, z4.b, z31.b
    ret
    sqrshrnb z1.b, z3.h, #1
    ret
    sqrshrnt z29.b, z8.h, #7
    ret
    sqrshrunb z1.b, z9.h, #7
    ret
    sqrshrunt z18.b, z30.h, #8
    ret
    sqshl z2.b, p1/m, z2.b, #7
    ret
    sqshlr z8.b, p4/m, z8.b, z3.b
    ret
    sqshlu z27.b, p0/m, z27.b, #0
    ret
    sqshrnb z23.b, z23.h, #1
    ret
    sqshrnt z31.b, z16.h, #6
    ret
    sqshrunb z9.b, z25.h, #7
    ret
    sqshrunt z17.b, z23.h, #2
    ret
    sqsub z17.b, p6/m, z17.b, z24.b
    ret
    sqsubr z2.b, p5/m, z2.b, z4.b
    ret
    sqxtnb z0.b, z1.h
    ret
    sqxtnt z16.b, z9.h
    ret
    sqxtunb z18.b, z23.h
    ret
    sqxtunt z0.b, z14.h
    ret
    srhadd z7.b, p5/m, z7.b, z0.b
    ret
    sri z29.b, z25.b, #4
    ret
    srshl z0.b, p6/m, z0.b, z7.b
    ret
    srshlr z27.b, p2/m, z27.b, z3.b
    ret
    srshr z23.b, p2/m, z23.b, #1
    ret
    srsra z9.b, z14.b, #7
    ret
    sshllb z30.d, z4.s, #12
    ret
    sshllt z31.d, z23.s, #0
    ret
    ssra z11.b, z10.b, #4
    ret
    ssublb z9.d, z24.s, z4.s
    ret
    ssublbt z29.d, z2.s, z10.s
    ret
    ssublt z7.d, z20.s, z18.s
    ret
    ssubltb z31.d, z15.s, z15.s
    ret
    ssubwb z0.d, z22.d, z24.s
    ret
    ssubwt z20.d, z28.d, z13.s
    ret
    st1b {z18.b}, p0, [x5, #-6, mul vl]
    ret
    st1b {z22.d}, p7, [z6.d, #26]
    ret
    st1d {z19.d}, p6, [x5, #2, mul vl]
    ret
    st1d {z20.d}, p0, [z6.d, #64]
    ret
    st1h {z14.d}, p1, [x5, #-5, mul vl]
    ret
    st1h {z24.d}, p1, [z6.d, #36]
    ret
    st1w {z21.d}, p0, [x5, #-2, mul vl]
    ret
    st1w {z9.d}, p2, [z6.d, #68]
    ret
    st2b {z28.b-z29.b}, p5, [x5, #-14, mul vl]
    ret
    st2d {z29.d-z30.d}, p6, [x5, #-2, mul vl]
    ret
    st2h {z12.h-z13.h}, p6, [x5, #-12, mul vl]
    ret
    st2w {z12.s-z13.s}, p1, [x5, #-4, mul vl]
    ret
    st3b {z17.b-z19.b}, p0, [x5, #-3, mul vl]
    ret
    st3d {z18.d-z20.d}, p1, [x5, #18, mul vl]
    ret
    st3h {z23.h-z25.h}, p0, [x5, #21, mul vl]
    ret
    st3w {z21.s-z23.s}, p7, [x5, #6, mul vl]
    ret
    st4b {z22.b-z25.b}, p2, [x5, #12, mul vl]
    ret
    st4d {z28.d-z31.d}, p2, [x5, #8, mul vl]
    ret
    st4h {z1.h-z4.h}, p2, [x5, #-4, mul vl]
    ret
    st4w {z31.s-z2.s}, p0, [x5, #4, mul vl]
    ret
    stnt1b {z15.b}, p7, [x5, #-1, mul vl]
    ret
    stnt1b {z3.d}, p4, [z6.d, x6]
    ret
    stnt1d {z23.d}, p6, [x5, #-4, mul vl]
    ret
    stnt1d {z27.d}, p1, [z6.d, x6]
    ret
    stnt1h {z22.d}, p2, [z6.d, x6]
    ret
    stnt1h {z14.h}, p5, [x5, #-7, mul vl]
    ret
    stnt1w {z23.d}, p3, [z6.d, x6]
    ret
    stnt1w {z28.s}, p0, [x5, #7, mul vl]
    ret
    str p8, [x5, #0, mul vl]
    ret
    sub z10.b, p2/m, z10.b, z8.b
    ret
    subhnb z23.b, z13.h, z29.h
    ret
    subhnt z17.b, z24.h, z29.h
    ret
    subr z16.b, p3/m, z16.b, z16.b
    ret
    sudot z26.s, z18.b, z4.b[2]
    ret
    sunpkhi z9.d, z18.s
    ret
    sunpklo z18.d, z19.s
    ret
    suqadd z29.b, p0/m, z29.b, z21.b
    ret
    sxtb z28.d, p3/m, z9.d
    ret
    sxth z3.d, p2/m, z31.d
    ret
    sxtw z19.d, p6/m, z26.d
    ret
    tbl z18.b, {z2.b-z3.b}, z27.b
    ret
    tbx z2.b, z9.b, z28.b
    ret
    trn1 p0.b, p13.b, p11.b
    ret
    trn2 p3.b, p13.b, p10.b
    ret
    uaba z20.b, z2.b, z17.b
    ret
    uabalb z9.d, z28.s, z29.s
    ret
    uabalt z18.d, z2.s, z26.s
    ret
    uabd z28.b, p1/m, z28.b, z23.b
    ret
    uabdlb z17.d, z12.s, z31.s
    ret
    uabdlt z21.d, z9.s, z31.s
    ret
    uadalp z26.d, p5/m, z10.s
    ret
    uaddlb z28.d, z20.s, z31.s
    ret
    uaddlt z12.d, z10.s, z31.s
    ret
    uaddv d31, p7, z0.b
    ret
    uaddwb z23.d, z29.d, z26.s
    ret
    uaddwt z23.d, z3.d, z16.s
    ret
    uclamp z3.b, z9.b, z10.b
    ret
    ucvtf z31.d, p3/m, z14.d
    ret
    udiv z8.d, p2/m, z8.d, z22.d
    ret
    udivr z28.d, p7/m, z28.d, z21.d
    ret
    udot z11.d, z29.h, z25.h
    ret
    uhadd z11.b, p4/m, z11.b, z9.b
    ret
    uhsub z28.b, p2/m, z28.b, z1.b
    ret
    uhsubr z24.b, p0/m, z24.b, z4.b
    ret
    umax z29.b, p7/m, z29.b, z1.b
    ret
    umaxp z3.b, p3/m, z3.b, z19.b
    ret
    umaxv b5, p1, z20.b
    ret
    umin z4.b, p3/m, z4.b, z31.b
    ret
    uminp z1.b, p4/m, z1.b, z23.b
    ret
    uminv b3, p4, z3.b
    ret
    umlalb z7.d, z1.s, z31.s
    ret
    umlalt z31.d, z27.s, z24.s
    ret
    umlslb z0.d, z17.s, z18.s
    ret
    umlslt z23.d, z27.s, z25.s
    ret
    ummla z28.s, z17.b, z24.b
    ret
    umulh z20.b, p2/m, z20.b, z11.b
    ret
    umullb z25.d, z13.s, z15.s
    ret
    umullt z27.d, z28.s, z18.s
    ret
    uqadd z18.b, p2/m, z18.b, z3.b
    ret
    uqdecb w2, #24
    ret
    uqdecd w1, #19
    ret
    uqdech w1, #22
    ret
    uqdecp w0, p15.b
    ret
    uqdecw w4, #24
    ret
    uqincb w0, #18
    ret
    uqincd w1, #15
    ret
    uqinch w3, #16
    ret
    uqincp w4, p14.b
    ret
    uqincw w4
    ret
    uqrshl z26.b, p1/m, z26.b, z20.b
    ret
    uqrshlr z0.b, p2/m, z0.b, z8.b
    ret
    uqrshrnb z1.b, z24.h, #7
    ret
    uqrshrnt z7.b, z19.h, #5
    ret
    uqshl z31.b, p1/m, z31.b, #2
    ret
    uqshlr z30.b, p7/m, z30.b, z7.b
    ret
    uqshrnb z10.b, z0.h, #8
    ret
    uqshrnt z21.b, z4.h, #3
    ret
    uqsub z29.b, p0/m, z29.b, z24.b
    ret
    uqsubr z23.b, p0/m, z23.b, z2.b
    ret
    uqxtnb z11.b, z26.h
    ret
    uqxtnt z16.b, z29.h
    ret
    urecpe z1.s, p0/m, z13.s
    ret
    urhadd z26.b, p7/m, z26.b, z22.b
    ret
    urshl z11.b, p5/m, z11.b, z19.b
    ret
    urshlr z19.b, p4/m, z19.b, z28.b
    ret
    urshr z16.b, p5/m, z16.b, #3
    ret
    ursqrte z8.s, p3/m, z15.s
    ret
    ursra z15.b, z2.b, #2
    ret
    usdot z2.s, z20.b, z8.b
    ret
    ushllb z15.d, z24.s, #29
    ret
    ushllt z13.d, z1.s, #24
    ret
    usmmla z29.s, z20.b, z14.b
    ret
    usqadd z24.b, p4/m, z24.b, z22.b
    ret
    usra z12.b, z30.b, #1
    ret
    usublb z17.d, z3.s, z14.s
    ret
    usublt z30.d, z16.s, z8.s
    ret
    usubwb z25.d, z27.d, z25.s
    ret
    usubwt z15.d, z13.d, z14.s
    ret
    uunpkhi z24.d, z26.s
    ret
    uunpklo z10.d, z26.s
    ret
    uxtb z20.d, p0/m, z27.d
    ret
    uxth z27.d, p2/m, z10.d
    ret
    uxtw z15.d, p3/m, z20.d
    ret
    uzp1 p15.b, p0.b, p4.b
    ret
    uzp2 p12.b, p4.b, p3.b
    ret
    whilege p11.b, w1, w2
    ret
    whilegt p3.b, w0, w3
    ret
    whilehi p11.b, w3, w2
    ret
    whilehs p0.b, w3, w4
    ret
    whilele p3.b, w0, w1
    ret
    whilelo p12.b, w0, w0
    ret
    whilels p10.b, w0, w0
    ret
    whilelt p5.b, w0, w4
    ret
    whilerw p15.b, x1, x4
    ret
    whilewr p9.b, x2, x1
    ret
    xar z29.b, z29.b, z1.b, #7
    ret
    zip1 p2.b, p10.b, p13.b
    ret
    zip2 p10.b, p1.b, p13.b
    ret
.data
.balign 16
ints:
    .quad 0x0, 0x7fff8000ff807f01, 0x8000000000000000, 0x0
    .quad 0x102030405060708, 0x102030405060708, 0x102030405060708, 0x31e9f7ec824ab18
    .quad 0xb9d718576292d3b2, 0xffffffffffffffff, 0xffffffffffffffff, 0x7fff8000ff807f01
    .quad 0x891f67733bfc555a, 0x7fff8000ff807f01, 0x102030405060708, 0x0
    .quad 0x7fff8000ff807f01, 0x8000000000000000, 0xac732b09fd528ac, 0x75c1bccdba8ba817
    .quad 0x7fff8000ff807f01, 0x7fff8000ff807f01, 0x102030405060708, 0x7fff8000ff807f01
    .quad 0x8000000000000000, 0x8000000000000000, 0xf0b0b23ec91bd668, 0x102030405060708
    .quad 0xffffffffffffffff, 0xd77ea6b58360d487, 0xffffffffffffffff, 0xffffffffffffffff
    .quad 0xffffffffffffffff, 0x8000000000000000, 0x3a9399f4a354b0d9, 0x102030405060708
    .quad 0x8000000000000000, 0x30a0e8369f84f52f, 0xffffffffffffffff, 0x102030405060708
    .quad 0x0, 0xffffffffffffffff, 0x9651098a0b3fb737, 0xffffffffffffffff
    .quad 0x0, 0x102030405060708, 0xffffffffffffffff, 0x99ac3436c909a08f
    .quad 0x0, 0x0, 0x79d636071a71d8c, 0x102030405060708
    .quad 0x5ac62f4611fe0153, 0x7fff8000ff807f01, 0xe08aba6bac0e2ef2, 0x7fff8000ff807f01
    .quad 0x102030405060708, 0x7fff8000ff807f01, 0x8000000000000000, 0x102030405060708
    .quad 0x7fff8000ff807f01, 0x3ce86ca96c6e3b0b, 0x7fff8000ff807f01, 0xffffffffffffffff
floats:
    .quad 0xc18d2b54c1920527, 0x403bda0202598478, 0x424390cf41c8f93d, 0xb88cc8104e794c06
    .quad 0x456fcbf1c95351aa, 0xc016fa557e3b5c90, 0x422eec1f40f1dcd0, 0x41f54d9dc1b62ac4
    .quad 0xc9853fca4d81489d, 0x4025286823e04808, 0xccc55221cffbd04e, 0xc212d0c6d002c82d
    .quad 0xcd9a4eb7d113cd34, 0xc0395582ed5e7e25, 0xc184b513c210fa91, 0x401e162a6b30d5e0
    .quad 0xc215d00b41e2f247, 0x46114d37ce0ad11f, 0x421bfb70c1a3b8d3, 0xc00bfef950216cf0
    .quad 0xc02e4cc3ec17f2b0, 0xc8333fe146fc5080, 0x4002bff13a169920, 0x421c9451c22e3ef2
    .quad 0xc15a82dec1b1962e, 0x423f8137423d6d85, 0xc02acdfece99f698, 0xc161ce2b4138e453
    .quad 0x41f97c85c238b73a, 0xc1ba4a23c225c569, 0x413c847c42314869, 0xd1a25064c865d136
    .quad 0xc22bb801c1c1a9d5, 0x42034398bf403e6d, 0x4030892433435158, 0x40474d4d39b8883e
    .quad 0xc02728fe26f70aa0, 0xc0372dd01f807a6b, 0xc52bcca5cdfad0c1, 0x4da943abce6dc0f2
    .quad 0xd001c85dca4f4928, 0xc02e3616537dfcd0, 0x402ec8078dc41080, 0x4041cd05d3153f5a
    .quad 0x505dcdd148ce5055, 0x42126d5341c5f607, 0x4f895207cbe9d150, 0x40426903ace05ea0
    .quad 0x4d3ad061d21150fd, 0xc11fa9224227672d, 0xd0d34ddf4c10a104, 0x50334d23cecf50f1
    .quad 0x4046ee8cca70d340, 0x4221fd6bc1bbda4c, 0x41aa1968c1a19691, 0xcd31c85648df4170
    .quad 0x40474d3f3e39d23e, 0x42017716421a29f0, 0xc65551aad22a50cb, 0x4bb84f344bc1d1d8
    .quad 0xca1d514ecff9cd6b, 0xc233e5eac08643ee, 0xc201fa4e41e04687, 0x40452ed6b9d08a6c
smalls:
    .quad 8, 16, 264, 288
flags:
    .hword 0xffff, 0x5a3c, 0x00ff, 0x1111, 0xf731, 0x8001, 0x0f0f, 0x0101
    .hword 0x6db6, 0, 0xaaaa, 0x7fff, 0x0110, 0xfffe, 0x3333, 0x1000
line: .ascii "0000000000000000\n"
.bss
.balign 16
state: .skip 608
buffer: .skip 512
sum: .skip 8

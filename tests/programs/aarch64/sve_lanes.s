# exit: 0
    .arch armv9-a+sme+sme-f64f64+sme-i16i64+sve2-aes+sve2-sm4+sve2-sha3+sve2-bitperm+f64mm+f32mm+bf16+i8mm+fp16
    .text
    .global _start
_start:
    mov x0, #0
    bl seed
    abs z29.b, p4/m, z5.b
    abs z27.d, p1/m, z1.d
    abs z13.h, p1/m, z17.h
    abs z27.s, p6/m, z15.s
    adclb z31.d, z29.d, z26.d
    adclb z26.s, z29.s, z23.s
    adclt z21.d, z25.d, z22.d
    adclt z10.s, z27.s, z2.s
    bl sum
    mov x0, #5
    bl seed
    add z15.b, p3/m, z15.b, z19.b
    add z8.b, z8.b, #176
    add z20.b, z30.b, z1.b
    add z7.d, p6/m, z7.d, z25.d
    add z12.d, z12.d, #56832
    add z9.d, z29.d, z9.d
    add z27.h, p5/m, z27.h, z2.h
    add z24.h, z24.h, #42240
    bl sum
    mov x0, #10
    bl seed
    add z30.h, z30.h, #0, lsl #8
    add z17.h, z15.h, z6.h
    add z8.s, p5/m, z8.s, z8.s
    add z26.s, z26.s, #512
    add z7.s, z27.s, z18.s
    addhnb z12.b, z13.h, z28.h
    addhnb z25.h, z0.s, z8.s
    addhnb z6.s, z16.d, z13.d
    bl sum
    mov x0, #15
    bl seed
    addhnt z30.b, z25.h, z30.h
    addhnt z15.h, z23.s, z7.s
    addhnt z25.s, z26.d, z22.d
    addp z9.b, p6/m, z9.b, z29.b
    addp z0.d, p6/m, z0.d, z9.d
    addp z8.h, p3/m, z8.h, z7.h
    addp z16.s, p0/m, z16.s, z3.s
    addpl x8, x6, #17
    bl sum
    mov x0, #4
    bl seed
    addspl x3, x2, #-1
    addsvl x3, x9, #17
    addvl x9, x6, #-20
    aesd z22.b, z22.b, z23.b
    aese z19.b, z19.b, z12.b
    aesimc z19.b, z19.b
    and p13.b, p9/z, p12.b, p1.b
    and z26.b, p6/m, z26.b, z28.b
    bl sum
    bl print
    mov x0, #9
    bl seed
    and z30.b, z30.b, #0x99
    and z24.d, p5/m, z24.d, z19.d
    and z21.d, z21.d, #0xfffff80000
    and z29.d, z23.d, z29.d
    and z12.h, p2/m, z12.h, z8.h
    and z1.h, z1.h, #0x7f80
    and z28.s, p4/m, z28.s, z21.s
    and z31.s, z31.s, #0xff000001
    bl sum
    mov x0, #14
    bl seed
    ands p6.b, p13/z, p4.b, p7.b
    andv b28, p3, z26.b
    andv d30, p0, z18.d
    andv h27, p6, z22.h
    andv s26, p0, z15.s
    asr z7.b, p2/m, z7.b, #5
    asr z3.b, p3/m, z3.b, z29.b
    asr z24.b, p0/m, z24.b, z22.d
    bl sum
    mov x0, #3
    bl seed
    asr z18.b, z15.b, #8
    asr z20.b, z7.b, z18.d
    asr z20.d, p2/m, z20.d, #58
    asr z28.d, p2/m, z28.d, z22.d
    asr z11.d, z27.d, #5
    asr z9.h, p5/m, z9.h, #9
    asr z14.h, p7/m, z14.h, z19.d
    asr z3.h, p6/m, z3.h, z16.h
    bl sum
    mov x0, #8
    bl seed
    asr z0.h, z23.h, #3
    asr z14.h, z13.h, z31.d
    asr z15.s, p7/m, z15.s, #21
    asr z23.s, p3/m, z23.s, z4.d
    asr z12.s, p0/m, z12.s, z9.s
    asr z1.s, z13.s, #2
    asr z26.s, z4.s, z2.d
    asrd z26.b, p5/m, z26.b, #4
    bl sum
    mov x0, #13
    bl seed
    asrd z31.d, p6/m, z31.d, #62
    asrd z10.h, p1/m, z10.h, #10
    asrd z26.s, p4/m, z26.s, #16
    asrr z4.b, p1/m, z4.b, z28.b
    asrr z28.d, p2/m, z28.d, z17.d
    asrr z6.h, p1/m, z6.h, z16.h
    asrr z17.s, p2/m, z17.s, z8.s
    bcax z24.d, z24.d, z24.d, z16.d
    bl sum
    bl print
    mov x0, #2
    bl seed
    bdep z20.b, z28.b, z27.b
    bdep z9.d, z28.d, z14.d
    bdep z11.h, z10.h, z28.h
    bdep z30.s, z11.s, z5.s
    bext z20.b, z11.b, z10.b
    bext z5.d, z16.d, z6.d
    bext z27.h, z16.h, z13.h
    bext z22.s, z28.s, z4.s
    bl sum
    mov x0, #7
    bl seed
    bgrp z2.b, z11.b, z28.b
    bgrp z28.d, z22.d, z11.d
    bgrp z15.h, z15.h, z19.h
    bgrp z25.s, z1.s, z25.s
    bic p0.b, p2/z, p11.b, p12.b
    bic z16.b, p0/m, z16.b, z19.b
    bic z19.d, p2/m, z19.d, z27.d
    bic z8.d, z26.d, z24.d
    bl sum
    mov x0, #12
    bl seed
    bic z11.h, p0/m, z11.h, z2.h
    bic z3.s, p7/m, z3.s, z25.s
    bics p13.b, p8/z, p1.b, p13.b
    brka p4.b, p13/m, p1.b
    brka p10.b, p0/z, p15.b
    brkas p12.b, p14/z, p13.b
    brkb p9.b, p2/m, p7.b
    brkb p3.b, p1/z, p9.b
    bl sum
    mov x0, #1
    bl seed
    brkbs p5.b, p12/z, p1.b
    brkn p9.b, p9/z, p0.b, p9.b
    brkns p6.b, p0/z, p7.b, p6.b
    brkpa p5.b, p15/z, p12.b, p0.b
    brkpas p7.b, p14/z, p12.b, p3.b
    brkpb p9.b, p11/z, p10.b, p3.b
    brkpbs p4.b, p1/z, p15.b, p15.b
    bsl z18.d, z18.d, z19.d, z2.d
    bl sum
    mov x0, #6
    bl seed
    bsl1n z23.d, z23.d, z2.d, z16.d
    bsl2n z17.d, z17.d, z15.d, z21.d
    cadd z22.b, z22.b, z1.b, #270
    cadd z8.d, z8.d, z6.d, #90
    cadd z12.h, z12.h, z9.h, #90
    cadd z27.s, z27.s, z4.s, #270
    cdot z17.d, z23.h, z17.h, #270
    cdot z18.d, z5.h, z13.h[1], #270
    bl sum
    bl print
    mov x0, #11
    bl seed
    cdot z18.s, z24.b, z12.b, #0
    cdot z28.s, z20.b, z2.b[0], #90
    clasta b3, p0, b3, z28.b
    clasta d31, p3, d31, z31.d
    clasta h24, p6, h24, z16.h
    clasta s23, p7, s23, z4.s
    clasta w5, p1, w5, z10.b
    clasta w8, p7, w8, z8.h
    bl sum
    mov x0, #0
    bl seed
    clasta w7, p6, w7, z6.s
    clasta x0, p6, x0, z10.d
    clasta z24.b, p5, z24.b, z26.b
    clasta z17.d, p2, z17.d, z15.d
    clasta z27.h, p4, z27.h, z12.h
    clasta z0.s, p3, z0.s, z25.s
    clastb b6, p0, b6, z30.b
    clastb d22, p5, d22, z9.d
    bl sum
    mov x0, #5
    bl seed
    clastb h21, p1, h21, z19.h
    clastb s4, p7, s4, z30.s
    clastb w6, p7, w6, z16.b
    clastb w5, p6, w5, z28.h
    clastb w3, p0, w3, z9.s
    clastb x2, p5, x2, z22.d
    clastb z19.b, p5, z19.b, z0.b
    clastb z19.d, p5, z19.d, z3.d
    bl sum
    mov x0, #10
    bl seed
    clastb z13.h, p6, z13.h, z2.h
    clastb z31.s, p3, z31.s, z17.s
    cls z0.b, p2/m, z20.b
    cls z8.d, p6/m, z3.d
    cls z0.h, p4/m, z31.h
    cls z31.s, p5/m, z5.s
    clz z5.b, p6/m, z13.b
    clz z6.d, p1/m, z2.d
    bl sum
    mov x0, #15
    bl seed
    clz z15.h, p1/m, z17.h
    clz z28.s, p3/m, z11.s
    cmla z23.b, z7.b, z20.b, #180
    cmla z8.d, z6.d, z6.d, #90
    cmla z19.h, z31.h, z29.h, #270
    cmla z9.h, z9.h, z5.h[3], #180
    cmla z21.s, z26.s, z23.s, #180
    cmla z4.s, z16.s, z0.s[0], #270
    bl sum
    bl print
    mov x0, #4
    bl seed
    cmpeq p12.b, p2/z, z31.b, #0
    cmpeq p10.b, p2/z, z23.b, z12.b
    cmpeq p1.b, p7/z, z5.b, z0.d
    cmpeq p1.d, p3/z, z16.d, #14
    cmpeq p1.d, p2/z, z12.d, z30.d
    cmpeq p8.h, p1/z, z13.h, #-3
    cmpeq p10.h, p0/z, z8.h, z18.d
    cmpeq p6.h, p4/z, z15.h, z19.h
    bl sum
    mov x0, #9
    bl seed
    cmpeq p11.s, p1/z, z0.s, #9
    cmpeq p13.s, p1/z, z16.s, z30.d
    cmpeq p15.s, p1/z, z25.s, z26.s
    cmpge p14.b, p7/z, z13.b, #9
    cmpge p10.b, p4/z, z19.b, z9.b
    cmpge p3.b, p3/z, z1.b, z27.d
    cmpge p2.d, p1/z, z12.d, #-4
    cmpge p15.d, p4/z, z24.d, z11.d
    bl sum
    mov x0, #14
    bl seed
    cmpge p6.h, p7/z, z31.h, #5
    cmpge p7.h, p3/z, z1.h, z21.d
    cmpge p10.h, p2/z, z7.h, z24.h
    cmpge p12.s, p2/z, z13.s, #5
    cmpge p3.s, p1/z, z9.s, z1.d
    cmpge p9.s, p1/z, z7.s, z9.s
    cmpgt p9.b, p5/z, z0.b, #15
    cmpgt p3.b, p7/z, z28.b, z26.b
    bl sum
    mov x0, #3
    bl seed
    cmpgt p9.b, p6/z, z25.b, z26.d
    cmpgt p1.d, p4/z, z10.d, #-1
    cmpgt p6.d, p3/z, z3.d, z7.d
    cmpgt p1.h, p6/z, z24.h, #7
    cmpgt p14.h, p4/z, z20.h, z10.d
    cmpgt p3.h, p2/z, z7.h, z27.h
    cmpgt p1.s, p6/z, z18.s, #10
    cmpgt p9.s, p5/z, z13.s, z15.d
    bl sum
    mov x0, #8
    bl seed
    cmpgt p5.s, p3/z, z28.s, z0.s
    cmphi p13.b, p0/z, z18.b, #111
    cmphi p12.b, p3/z, z8.b, z30.b
    cmphi p4.b, p3/z, z0.b, z3.d
    cmphi p5.d, p7/z, z19.d, #16
    cmphi p13.d, p5/z, z5.d, z2.d
    cmphi p8.h, p3/z, z30.h, #40
    cmphi p6.h, p0/z, z28.h, z7.d
    bl sum
    bl print
    mov x0, #13
    bl seed
    cmphi p8.h, p6/z, z22.h, z19.h
    cmphi p8.s, p2/z, z26.s, #51
    cmphi p11.s, p7/z, z17.s, z19.d
    cmphi p5.s, p1/z, z12.s, z14.s
    cmphs p6.b, p4/z, z25.b, #39
    cmphs p10.b, p1/z, z2.b, z25.b
    cmphs p9.b, p5/z, z28.b, z19.d
    cmphs p2.d, p3/z, z12.d, #34
    bl sum
    mov x0, #2
    bl seed
    cmphs p11.d, p3/z, z28.d, z29.d
    cmphs p8.h, p4/z, z25.h, #80
    cmphs p15.h, p0/z, z5.h, z16.d
    cmphs p13.h, p3/z, z1.h, z8.h
    cmphs p9.s, p3/z, z28.s, #123
    cmphs p2.s, p1/z, z15.s, z12.d
    cmphs p7.s, p5/z, z23.s, z24.s
    cmple p4.b, p2/z, z4.b, #10
    bl sum
    mov x0, #7
    bl seed
    cmple p7.b, p1/z, z4.b, z0.d
    cmple p12.d, p6/z, z5.d, #-1
    cmple p8.h, p5/z, z24.h, #-15
    cmple p9.h, p5/z, z10.h, z26.d
    cmple p14.s, p5/z, z8.s, #2
    cmple p15.s, p2/z, z20.s, z28.d
    cmplo p6.b, p1/z, z27.b, #99
    cmplo p12.b, p6/z, z22.b, z31.d
    bl sum
    mov x0, #12
    bl seed
    cmplo p13.d, p4/z, z23.d, #51
    cmplo p14.h, p5/z, z6.h, #45
    cmplo p0.h, p3/z, z28.h, z20.d
    cmplo p11.s, p6/z, z10.s, #44
    cmplo p7.s, p0/z, z26.s, z13.d
    cmpls p9.b, p5/z, z4.b, #66
    cmpls p5.b, p6/z, z25.b, z30.d
    cmpls p13.d, p7/z, z31.d, #44
    bl sum
    mov x0, #1
    bl seed
    cmpls p1.h, p3/z, z9.h, #111
    cmpls p4.h, p5/z, z1.h, z15.d
    cmpls p14.s, p6/z, z25.s, #21
    cmpls p1.s, p2/z, z13.s, z16.d
    cmplt p5.b, p0/z, z4.b, #-5
    cmplt p2.b, p2/z, z2.b, z26.d
    cmplt p8.d, p4/z, z30.d, #1
    cmplt p14.h, p5/z, z7.h, #6
    bl sum
    bl print
    mov x0, #6
    bl seed
    cmplt p1.h, p1/z, z28.h, z10.d
    cmplt p13.s, p3/z, z20.s, #8
    cmplt p10.s, p1/z, z28.s, z27.d
    cmpne p14.b, p7/z, z22.b, #-15
    cmpne p11.b, p2/z, z20.b, z26.b
    cmpne p0.b, p0/z, z11.b, z1.d
    cmpne p13.d, p3/z, z2.d, #13
    cmpne p3.d, p2/z, z5.d, z2.d
    bl sum
    mov x0, #11
    bl seed
    cmpne p6.h, p6/z, z0.h, #10
    cmpne p6.h, p7/z, z12.h, z0.d
    cmpne p2.h, p3/z, z22.h, z12.h
    cmpne p3.s, p4/z, z23.s, #-6
    cmpne p2.s, p1/z, z13.s, z0.d
    cmpne p6.s, p1/z, z25.s, z18.s
    cnot z24.b, p5/m, z16.b
    cnot z26.d, p1/m, z13.d
    bl sum
    mov x0, #0
    bl seed
    cnot z17.h, p6/m, z19.h
    cnot z20.s, p3/m, z14.s
    cnt z5.b, p0/m, z18.b
    cnt z1.d, p7/m, z4.d
    cnt z27.h, p2/m, z28.h
    cnt z1.s, p7/m, z24.s
    cntb x6
    cntb x0, #19
    bl sum
    mov x0, #5
    bl seed
    cntb x2, #15, mul #15
    cntb x6, vl7
    cntb x9, all, mul #15
    cntd x0, #22
    cntd x1, #24, mul #12
    cntd x1, pow2
    cntd x2, vl6, mul #15
    cnth x6
    bl sum
    mov x0, #10
    bl seed
    cnth x0, #25
    cnth x8, #22, mul #14
    cnth x7, vl128
    cnth x3, vl3, mul #7
    cntp x4, p3, p0.b
    cntp x5, p0, p5.d
    cntp x5, p5, p9.h
    cntp x6, p1, p1.s
    bl sum
    bl print
    mov x0, #15
    bl seed
    cntw x1, #24
    cntw x8, #25, mul #16
    cntw x3, vl1
    cntw x7, vl2, mul #6
    compact z6.d, p3, z20.d
    compact z13.s, p5, z10.s
    ctermeq w9, w0
    ctermeq xzr, x4
    bl sum
    mov x0, #4
    bl seed
    ctermne w5, w1
    ctermne x9, x7
    decb x5, #14
    decb x0, #28, mul #7
    decb x0, vl8
    decb x9, vl256, mul #10
    decd x6, #17
    decd x9, #22, mul #6
    bl sum
    mov x0, #9
    bl seed
    decd x9, vl4
    decd x3, vl6, mul #2
    decd z14.d
    decd z5.d, #17
    decd z4.d, #27, mul #10
    decd z7.d, vl64
    decd z20.d, vl4, mul #2
    dech x0, #15
    bl sum
    mov x0, #14
    bl seed
    dech x3, #19, mul #4
    dech x6, vl2
    dech x9, all, mul #16
    dech z25.h
    dech z31.h, #25
    dech z25.h, #23, mul #10
    dech z10.h, vl1
    dech z14.h, vl6, mul #7
    bl sum
    mov x0, #3
    bl seed
    decp x6, p11.b
    decp x7, p4.d
    decp x6, p10.h
    decp x1, p2.s
    decp z22.d, p12.d
    decp z0.h, p8.h
    decp z16.s, p9.s
    decw x3
    bl sum
    bl print
    mov x0, #8
    bl seed
    decw x9, #18
    decw x9, #19, mul #10
    decw x7, vl5
    decw x5, vl2, mul #10
    decw z8.s
    decw z26.s, #14
    decw z23.s, #16, mul #7
    decw z23.s, vl5
    bl sum
    mov x0, #13
    bl seed
    decw z2.s, vl8, mul #5
    dupm z24.b, #0x77
    dupm z10.d, #0xfffffffffffffe00
    dupm z20.h, #0x300
    dupm z13.s, #0xe
    eor p8.b, p7/z, p0.b, p14.b
    eor z2.b, p5/m, z2.b, z27.b
    eor z30.b, z30.b, #0x20
    bl sum
    mov x0, #2
    bl seed
    eor z11.d, p4/m, z11.d, z8.d
    eor z2.d, z2.d, #0xffffff8000001fff
    eor z3.d, z8.d, z30.d
    eor z13.h, p3/m, z13.h, z5.h
    eor z11.h, z11.h, #0xf00
    eor z6.s, p5/m, z6.s, z7.s
    eor z19.s, z19.s, #0xe000000
    eor3 z6.d, z6.d, z26.d, z1.d
    bl sum
    mov x0, #7
    bl seed
    eorbt z13.b, z17.b, z15.b
    eorbt z30.d, z14.d, z4.d
    eorbt z20.h, z27.h, z24.h
    eorbt z19.s, z26.s, z9.s
    eors p10.b, p13/z, p14.b, p9.b
    eortb z23.b, z17.b, z12.b
    eortb z29.d, z4.d, z17.d
    eortb z12.h, z17.h, z31.h
    bl sum
    mov x0, #12
    bl seed
    eortb z6.s, z14.s, z21.s
    eorv b6, p1, z8.b
    eorv d17, p6, z18.d
    eorv h22, p6, z21.h
    eorv s21, p4, z9.s
    ext z28.b, z28.b, z22.b, #192
    ext z21.b, {z6.b-z7.b}, #149
    histcnt z10.d, p5/z, z20.d, z26.d
    bl sum
    bl print
    mov x0, #1
    bl seed
    histcnt z11.s, p6/z, z3.s, z7.s
    histseg z0.b, z3.b, z29.b
    incb x0, #23
    incb x0, #15, mul #5
    incb x5, vl7
    incb x0, vl4, mul #15
    incd x4, #19
    incd xzr, #19, mul #11
    bl sum
    mov x0, #6
    bl seed
    incd x5, mul3
    incd x3, vl16, mul #12
    incd z8.d, #26
    incd z28.d, #14, mul #5
    incd z4.d, vl1
    incd z8.d, mul3, mul #14
    inch x4, #16
    inch x4, #17, mul #6
    bl sum
    mov x0, #11
    bl seed
    inch x8, vl256
    inch x7, vl64, mul #7
    inch z1.h
    inch z10.h, #16
    inch z22.h, #22, mul #2
    inch z25.h, mul3
    inch z16.h, vl4, mul #8
    incp x8, p2.b
    bl sum
    mov x0, #0
    bl seed
    incp x5, p8.d
    incp x6, p5.h
    incp x9, p3.s
    incp z24.d, p6.d
    incp z16.h, p0.h
    incp z20.s, p8.s
    incw x0
    incw x6, #18
    bl sum
    mov x0, #5
    bl seed
    incw x9, #24, mul #11
    incw x3, vl64
    incw x6, vl6, mul #11
    incw z23.s
    incw z30.s, #22
    incw z8.s, #23, mul #5
    incw z0.s, vl6
    incw z0.s, vl5, mul #3
    bl sum
    bl print
    mov x0, #10
    bl seed
    index z2.b, #-10, #-8
    index z26.b, #-7, w1
    index z23.b, w6, #-7
    index z13.b, w8, w1
    index z6.d, #-5, #5
    index z26.d, #3, xzr
    index z31.d, x6, #12
    index z12.d, x7, x1
    bl sum
    mov x0, #15
    bl seed
    index z18.h, #-8, #8
    index z29.h, #-4, w6
    index z24.h, wzr, #9
    index z31.h, w6, w9
    index z14.s, #6, #-9
    index z2.s, #12, w8
    index z6.s, w8, #-9
    index z20.s, w8, w2
    bl sum
    mov x0, #4
    bl seed
    insr z18.b, b29
    insr z26.b, w6
    insr z24.d, d10
    insr z20.d, x3
    insr z2.h, h26
    insr z27.h, w4
    insr z31.s, s14
    insr z27.s, w7
    bl sum
    mov x0, #9
    bl seed
    lasta b27, p7, z15.b
    lasta d18, p2, z2.d
    lasta h3, p1, z23.h
    lasta s11, p6, z3.s
    lasta w5, p3, z29.b
    lasta w7, p0, z17.h
    lasta w5, p3, z5.s
    lasta x7, p0, z28.d
    bl sum
    mov x0, #14
    bl seed
    lastb b24, p0, z6.b
    lastb d29, p1, z17.d
    lastb h7, p7, z15.h
    lastb s15, p5, z21.s
    lastb w3, p7, z7.b
    lastb w8, p5, z10.h
    lastb w0, p4, z11.s
    lastb x3, p7, z31.d
    bl sum
    bl print
    mov x0, #3
    bl seed
    lsl z26.b, p2/m, z26.b, #3
    lsl z16.b, p1/m, z16.b, z24.b
    lsl z24.b, p3/m, z24.b, z4.d
    lsl z19.b, z12.b, #5
    lsl z0.b, z31.b, z23.d
    lsl z5.d, p6/m, z5.d, #9
    lsl z13.d, p1/m, z13.d, z5.d
    lsl z8.d, z14.d, #47
    bl sum
    mov x0, #8
    bl seed
    lsl z22.h, p7/m, z22.h, #7
    lsl z17.h, p2/m, z17.h, z11.d
    lsl z16.h, p0/m, z16.h, z7.h
    lsl z26.h, z5.h, #2
    lsl z30.h, z26.h, z7.d
    lsl z27.s, p5/m, z27.s, #0
    lsl z27.s, p4/m, z27.s, z9.d
    lsl z30.s, p0/m, z30.s, z12.s
    bl sum
    mov x0, #13
    bl seed
    lsl z2.s, z2.s, #17
    lsl z8.s, z28.s, z25.d
    lslr z11.b, p5/m, z11.b, z25.b
    lslr z8.d, p3/m, z8.d, z21.d
    lslr z31.h, p1/m, z31.h, z15.h
    lslr z10.s, p5/m, z10.s, z27.s
    lsr z31.b, p4/m, z31.b, #3
    lsr z19.b, p0/m, z19.b, z12.b
    bl sum
    mov x0, #2
    bl seed
    lsr z11.b, p0/m, z11.b, z0.d
    lsr z25.b, z30.b, #8
    lsr z6.b, z11.b, z11.d
    lsr z9.d, p5/m, z9.d, #9
    lsr z6.d, p5/m, z6.d, z5.d
    lsr z19.d, z14.d, #38
    lsr z6.h, p7/m, z6.h, #16
    lsr z12.h, p2/m, z12.h, z23.d
    bl sum
    mov x0, #7
    bl seed
    lsr z14.h, p5/m, z14.h, z19.h
    lsr z20.h, z5.h, #7
    lsr z13.h, z20.h, z11.d
    lsr z25.s, p7/m, z25.s, #27
    lsr z31.s, p0/m, z31.s, z2.d
    lsr z20.s, p4/m, z20.s, z16.s
    lsr z31.s, z4.s, #17
    lsr z6.s, z25.s, z23.d
    bl sum
    bl print
    mov x0, #12
    bl seed
    lsrr z25.b, p1/m, z25.b, z30.b
    lsrr z2.d, p7/m, z2.d, z0.d
    lsrr z18.h, p0/m, z18.h, z9.h
    lsrr z1.s, p4/m, z1.s, z14.s
    mad z31.b, p6/m, z22.b, z23.b
    mad z16.d, p2/m, z28.d, z3.d
    mad z25.h, p2/m, z18.h, z15.h
    mad z16.s, p6/m, z26.s, z19.s
    bl sum
    mov x0, #1
    bl seed
    match p11.b, p4/z, z15.b, z30.b
    match p11.h, p6/z, z8.h, z11.h
    mla z27.b, p5/m, z9.b, z16.b
    mla z21.d, p1/m, z27.d, z14.d
    mla z3.d, z20.d, z9.d[1]
    mla z29.h, p0/m, z7.h, z19.h
    mla z31.h, z15.h, z6.h[3]
    mla z13.s, p7/m, z24.s, z30.s
    bl sum
    mov x0, #6
    bl seed
    mla z10.s, z10.s, z6.s[0]
    mls z26.b, p0/m, z3.b, z21.b
    mls z14.d, p3/m, z2.d, z31.d
    mls z29.d, z15.d, z6.d[0]
    mls z29.h, p0/m, z8.h, z20.h
    mls z7.h, z21.h, z7.h[3]
    mls z6.s, p0/m, z2.s, z18.s
    mls z10.s, z29.s, z4.s[3]
    bl sum
    mov x0, #11
    bl seed
    mov p9.b, p3.b
    mov p15.b, p9/m, p9.b
    mov p14.b, p10/z, p5.b
    mov z0.b, #-119
    mov z21.b, b22
    mov z28.b, p3/m, #124
    mov z22.b, p7/m, b9
    mov z21.b, p3/m, w3
    bl sum
    mov x0, #0
    bl seed
    mov z27.b, p13/m, z15.b
    mov z10.b, p8/z, #57
    mov z6.b, w5
    mov z27.b, z11.b[46]
    mov z10.d, #101
    mov z3.d, #0, lsl #8
    mov z0.d, d30
    mov z3.d, p6/m, #8192
    bl sum
    bl print
    mov x0, #5
    bl seed
    mov z16.d, p12/m, #0, lsl #8
    mov z12.d, p2/m, d2
    mov z6.d, p1/m, x0
    mov z17.d, p2/m, z28.d
    mov z27.d, p6/z, #-18944
    mov z5.d, p1/z, #0, lsl #8
    mov z8.d, x5
    mov z12.d, z21.d
    bl sum
    mov x0, #10
    bl seed
    mov z19.d, z29.d[6]
    mov z13.h, #28
    mov z27.h, #0, lsl #8
    mov z25.h, h13
    mov z4.h, p3/m, #-18176
    mov z3.h, p12/m, #0, lsl #8
    mov z22.h, p0/m, h11
    mov z15.h, p3/m, w8
    bl sum
    mov x0, #15
    bl seed
    mov z8.h, p2/m, z0.h
    mov z16.h, p13/z, #-73
    mov z5.h, p12/z, #0, lsl #8
    mov z17.h, w3
    mov z7.h, z5.h[4]
    mov z16.q, q11
    mov z30.q, z19.q[1]
    mov z4.s, #0x3f000000
    bl sum
    mov x0, #4
    bl seed
    mov z2.s, #0, lsl #8
    mov z17.s, p7/m, #4864
    mov z16.s, p1/m, #0, lsl #8
    mov z0.s, p0/m, s31
    mov z19.s, p6/m, w2
    mov z31.s, p9/m, z4.s
    mov z20.s, p7/z, #-59
    mov z3.s, p5/z, #0, lsl #8
    bl sum
    mov x0, #9
    bl seed
    mov z29.s, s9
    mov z11.s, w6
    mov z8.s, z18.s[11]
    movs p8.b, p10.b
    movs p1.b, p10/z, p0.b
    msb z27.b, p0/m, z6.b, z5.b
    msb z24.d, p6/m, z30.d, z20.d
    msb z4.h, p0/m, z10.h, z4.h
    bl sum
    bl print
    mov x0, #14
    bl seed
    msb z20.s, p2/m, z18.s, z7.s
    mul z17.b, p3/m, z17.b, z18.b
    mul z13.b, z13.b, #-109
    mul z15.b, z26.b, z6.b
    mul z2.d, p5/m, z2.d, z18.d
    mul z1.d, z1.d, #-122
    mul z10.d, z29.d, z6.d
    mul z2.d, z19.d, z6.d[0]
    bl sum
    mov x0, #3
    bl seed
    mul z17.h, p2/m, z17.h, z1.h
    mul z21.h, z21.h, #-126
    mul z23.h, z2.h, z2.h
    mul z9.h, z18.h, z2.h[5]
    mul z2.s, p2/m, z2.s, z22.s
    mul z26.s, z26.s, #-14
    mul z8.s, z24.s, z14.s
    mul z15.s, z3.s, z6.s[3]
    bl sum
    mov x0, #8
    bl seed
    nand p9.b, p11/z, p11.b, p14.b
    nands p14.b, p6/z, p14.b, p3.b
    nbsl z7.d, z7.d, z18.d, z26.d
    neg z7.b, p4/m, z30.b
    neg z30.d, p6/m, z26.d
    neg z10.h, p5/m, z19.h
    neg z26.s, p6/m, z30.s
    nmatch p8.b, p1/z, z0.b, z16.b
    bl sum
    mov x0, #13
    bl seed
    nmatch p2.h, p5/z, z28.h, z0.h
    nor p1.b, p5/z, p0.b, p4.b
    nors p0.b, p5/z, p9.b, p5.b
    not p9.b, p7/z, p2.b
    not z22.b, p2/m, z28.b
    not z7.d, p5/m, z9.d
    not z27.h, p2/m, z28.h
    not z4.s, p5/m, z23.s
    bl sum
    mov x0, #2
    bl seed
    nots p14.b, p4/z, p0.b
    orn p5.b, p15/z, p0.b, p3.b
    orns p8.b, p15/z, p15.b, p3.b
    orr p14.b, p10/z, p6.b, p9.b
    orr z29.b, p7/m, z29.b, z24.b
    orr z15.b, z15.b, #0x7e
    orr z19.d, p1/m, z19.d, z7.d
    orr z7.d, z7.d, #0x3ff00000
    bl sum
    bl print
    mov x0, #7
    bl seed
    orr z1.d, z28.d, z15.d
    orr z13.h, p2/m, z13.h, z10.h
    orr z3.h, z3.h, #0xfc01
    orr z15.s, p4/m, z15.s, z13.s
    orr z8.s, z8.s, #0xfffffe7f
    orrs p14.b, p1/z, p1.b, p4.b
    orv b3, p4, z18.b
    orv d6, p6, z7.d
    bl sum
    mov x0, #12
    bl seed
    orv h31, p0, z28.h
    orv s21, p2, z9.s
    pfirst p1.b, p15, p1.b
    pmul z17.b, z19.b, z14.b
    pmullb z2.d, z25.s, z11.s
    pmullb z5.h, z10.b, z12.b
    pmullb z6.q, z25.d, z10.d
    pmullt z19.d, z13.s, z12.s
    bl sum
    mov x0, #1
    bl seed
    pmullt z30.h, z13.b, z0.b
    pmullt z21.q, z29.d, z24.d
    pnext p11.b, p5, p11.b
    pnext p3.d, p8, p3.d
    pnext p15.h, p13, p15.h
    pnext p0.s, p14, p0.s
    psel p6, p15, p9.b[w12, 11]
    psel p2, p4, p1.d[w13, 0]
    bl sum
    mov x0, #6
    bl seed
    psel p13, p4, p0.h[w13, 6]
    psel p15, p5, p6.s[w12, 1]
    ptest p5, p6.b
    punpkhi p3.h, p2.b
    punpklo p10.h, p14.b
    raddhnb z15.b, z17.h, z26.h
    raddhnb z10.h, z30.s, z5.s
    raddhnb z3.s, z11.d, z7.d
    bl sum
    mov x0, #11
    bl seed
    raddhnt z6.b, z6.h, z8.h
    raddhnt z19.h, z6.s, z4.s
    raddhnt z24.s, z28.d, z2.d
    rax1 z0.d, z26.d, z30.d
    rbit z26.b, p3/m, z0.b
    rbit z16.d, p5/m, z2.d
    rbit z19.h, p2/m, z26.h
    rbit z31.s, p6/m, z20.s
    bl sum
    bl print
    mov x0, #0
    bl seed
    rdsvl x3, #-32
    rdvl x7, #21
    rev p15.b, p2.b
    rev p5.d, p4.d
    rev p5.h, p4.h
    rev p15.s, p8.s
    rev z14.b, z3.b
    rev z19.d, z15.d
    bl sum
    mov x0, #5
    bl seed
    rev z8.h, z8.h
    rev z24.s, z1.s
    revb z5.d, p4/m, z13.d
    revb z30.h, p1/m, z5.h
    revb z9.s, p0/m, z10.s
    revd z29.q, p4/m, z10.q
    revh z26.d, p5/m, z30.d
    revh z14.s, p4/m, z7.s
    bl sum
    mov x0, #10
    bl seed
    revw z11.d, p3/m, z6.d
    rshrnb z16.b, z28.h, #8
    rshrnb z15.h, z1.s, #3
    rshrnb z1.s, z22.d, #15
    rshrnt z22.b, z30.h, #6
    rshrnt z28.h, z14.s, #1
    rshrnt z26.s, z2.d, #4
    rsubhnb z1.b, z29.h, z30.h
    bl sum
    mov x0, #15
    bl seed
    rsubhnb z25.h, z20.s, z25.s
    rsubhnb z21.s, z6.d, z12.d
    rsubhnt z19.b, z21.h, z7.h
    rsubhnt z8.h, z3.s, z16.s
    rsubhnt z31.s, z23.d, z28.d
    saba z22.b, z24.b, z18.b
    saba z27.d, z0.d, z20.d
    saba z21.h, z30.h, z17.h
    bl sum
    mov x0, #4
    bl seed
    saba z13.s, z30.s, z26.s
    sabalb z0.d, z3.s, z18.s
    sabalb z31.h, z14.b, z4.b
    sabalb z21.s, z23.h, z28.h
    sabalt z27.d, z29.s, z2.s
    sabalt z11.h, z10.b, z21.b
    sabalt z12.s, z11.h, z24.h
    sabd z28.b, p6/m, z28.b, z27.b
    bl sum
    bl print
    mov x0, #9
    bl seed
    sabd z16.d, p4/m, z16.d, z16.d
    sabd z29.h, p3/m, z29.h, z11.h
    sabd z22.s, p7/m, z22.s, z15.s
    sabdlb z18.d, z17.s, z3.s
    sabdlb z5.h, z14.b, z29.b
    sabdlb z20.s, z7.h, z1.h
    sabdlt z14.d, z7.s, z21.s
    sabdlt z11.h, z9.b, z15.b
    bl sum
    mov x0, #14
    bl seed
    sabdlt z17.s, z27.h, z28.h
    sadalp z20.d, p5/m, z4.s
    sadalp z2.h, p0/m, z6.b
    sadalp z22.s, p4/m, z29.h
    saddlb z28.d, z13.s, z24.s
    saddlb z31.h, z7.b, z29.b
    saddlb z0.s, z16.h, z28.h
    saddlbt z20.d, z23.s, z24.s
    bl sum
    mov x0, #3
    bl seed
    saddlbt z27.h, z23.b, z28.b
    saddlbt z1.s, z14.h, z11.h
    saddlt z26.d, z29.s, z10.s
    saddlt z10.h, z17.b, z22.b
    saddlt z14.s, z4.h, z25.h
    saddv d1, p7, z1.b
    saddv d26, p3, z28.h
    saddv d13, p5, z21.s
    bl sum
    mov x0, #8
    bl seed
    saddwb z21.d, z15.d, z15.s
    saddwb z18.h, z17.h, z15.b
    saddwb z27.s, z8.s, z30.h
    saddwt z29.d, z0.d, z10.s
    saddwt z4.h, z11.h, z30.b
    saddwt z13.s, z9.s, z24.h
    sbclb z22.d, z8.d, z8.d
    sbclb z26.s, z14.s, z8.s
    bl sum
    mov x0, #13
    bl seed
    sbclt z27.d, z11.d, z12.d
    sbclt z2.s, z29.s, z0.s
    sclamp z26.b, z3.b, z6.b
    sclamp z25.d, z20.d, z10.d
    sclamp z27.h, z6.h, z27.h
    sclamp z23.s, z8.s, z2.s
    sdiv z1.d, p7/m, z1.d, z23.d
    sdiv z1.s, p6/m, z1.s, z21.s
    bl sum
    bl print
    mov x0, #2
    bl seed
    sdivr z28.d, p6/m, z28.d, z2.d
    sdivr z17.s, p0/m, z17.s, z13.s
    sdot z29.d, z20.h, z24.h
    sdot z20.d, z22.h, z3.h[1]
    sdot z6.s, z9.b, z15.b
    sdot z3.s, z4.b, z7.b[2]
    sel p8.b, p4, p0.b, p15.b
    sel z31.b, p7, z14.b, z15.b
    bl sum
    mov x0, #7
    bl seed
    sel z29.d, p5, z22.d, z25.d
    sel z4.h, p2, z29.h, z2.h
    sel z18.s, p14, z28.s, z27.s
    shadd z10.b, p0/m, z10.b, z7.b
    shadd z22.d, p1/m, z22.d, z21.d
    shadd z13.h, p6/m, z13.h, z18.h
    shadd z6.s, p4/m, z6.s, z26.s
    shrnb z2.b, z8.h, #4
    bl sum
    mov x0, #12
    bl seed
    shrnb z10.h, z21.s, #6
    shrnb z13.s, z23.d, #16
    shrnt z19.b, z28.h, #7
    shrnt z18.h, z20.s, #4
    shrnt z11.s, z0.d, #6
    shsub z8.b, p6/m, z8.b, z13.b
    shsub z8.d, p0/m, z8.d, z23.d
    shsub z12.h, p0/m, z12.h, z20.h
    bl sum
    mov x0, #1
    bl seed
    shsub z13.s, p0/m, z13.s, z26.s
    shsubr z15.b, p1/m, z15.b, z5.b
    shsubr z19.d, p3/m, z19.d, z5.d
    shsubr z24.h, p1/m, z24.h, z2.h
    shsubr z10.s, p2/m, z10.s, z1.s
    sli z23.b, z31.b, #7
    sli z27.d, z2.d, #30
    sli z19.h, z17.h, #13
    bl sum
    mov x0, #6
    bl seed
    sli z25.s, z28.s, #13
    sm4e z30.s, z30.s, z15.s
    sm4ekey z31.s, z6.s, z13.s
    smax z0.b, p3/m, z0.b, z21.b
    smax z2.b, z2.b, #-100
    smax z9.d, p3/m, z9.d, z29.d
    smax z14.d, z14.d, #50
    smax z1.h, p4/m, z1.h, z15.h
    bl sum
    bl print
    mov x0, #11
    bl seed
    smax z23.h, z23.h, #55
    smax z22.s, p2/m, z22.s, z17.s
    smax z30.s, z30.s, #0
    smaxp z15.b, p3/m, z15.b, z12.b
    smaxp z7.d, p5/m, z7.d, z7.d
    smaxp z13.h, p0/m, z13.h, z10.h
    smaxp z22.s, p1/m, z22.s, z3.s
    smaxv b4, p4, z3.b
    bl sum
    mov x0, #0
    bl seed
    smaxv d31, p5, z5.d
    smaxv h9, p4, z20.h
    smaxv s14, p6, z30.s
    smin z0.b, p7/m, z0.b, z2.b
    smin z14.b, z14.b, #-47
    smin z29.d, p3/m, z29.d, z24.d
    smin z0.d, z0.d, #70
    smin z2.h, p3/m, z2.h, z11.h
    bl sum
    mov x0, #5
    bl seed
    smin z26.h, z26.h, #62
    smin z16.s, p1/m, z16.s, z23.s
    smin z31.s, z31.s, #-62
    sminp z11.b, p7/m, z11.b, z7.b
    sminp z14.d, p2/m, z14.d, z9.d
    sminp z17.h, p1/m, z17.h, z4.h
    sminp z28.s, p3/m, z28.s, z27.s
    sminv b25, p4, z31.b
    bl sum
    mov x0, #10
    bl seed
    sminv d29, p2, z22.d
    sminv h14, p2, z18.h
    sminv s29, p6, z8.s
    smlalb z13.d, z29.s, z6.s
    smlalb z30.d, z8.s, z2.s[0]
    smlalb z16.h, z4.b, z16.b
    smlalb z18.s, z18.h, z22.h
    smlalb z24.s, z8.h, z2.h[6]
    bl sum
    mov x0, #15
    bl seed
    smlalt z20.d, z27.s, z15.s
    smlalt z11.d, z2.s, z13.s[2]
    smlalt z3.h, z0.b, z21.b
    smlalt z11.s, z26.h, z5.h
    smlalt z7.s, z1.h, z5.h[4]
    smlslb z4.d, z12.s, z17.s
    smlslb z0.d, z27.s, z9.s[1]
    smlslb z24.h, z5.b, z28.b
    bl sum
    bl print
    mov x0, #4
    bl seed
    smlslb z24.s, z17.h, z7.h
    smlslb z12.s, z4.h, z4.h[3]
    smlslt z7.d, z8.s, z4.s
    smlslt z7.d, z14.s, z10.s[1]
    smlslt z24.h, z13.b, z28.b
    smlslt z12.s, z22.h, z31.h
    smlslt z27.s, z5.h, z4.h[4]
    smmla z17.s, z2.b, z3.b
    bl sum
    mov x0, #9
    bl seed
    smulh z30.b, p7/m, z30.b, z24.b
    smulh z21.b, z29.b, z11.b
    smulh z3.d, p4/m, z3.d, z10.d
    smulh z6.d, z22.d, z28.d
    smulh z28.h, p5/m, z28.h, z19.h
    smulh z23.h, z17.h, z11.h
    smulh z27.s, p7/m, z27.s, z27.s
    smulh z30.s, z3.s, z0.s
    bl sum
    mov x0, #14
    bl seed
    smullb z27.d, z3.s, z0.s
    smullb z3.d, z20.s, z15.s[3]
    smullb z20.h, z22.b, z15.b
    smullb z9.s, z18.h, z23.h
    smullb z21.s, z3.h, z3.h[7]
    smullt z18.d, z10.s, z28.s
    smullt z23.d, z11.s, z2.s[1]
    smullt z3.h, z14.b, z30.b
    bl sum
    mov x0, #3
    bl seed
    smullt z13.s, z7.h, z19.h
    smullt z20.s, z25.h, z0.h[5]
    splice z15.b, p4, z15.b, z9.b
    splice z1.b, p6, {z30.b-z31.b}
    splice z15.d, p3, z15.d, z14.d
    splice z22.d, p4, {z23.d-z24.d}
    splice z24.h, p3, z24.h, z10.h
    splice z14.h, p3, {z18.h-z19.h}
    bl sum
    mov x0, #8
    bl seed
    splice z30.s, p1, z30.s, z15.s
    splice z1.s, p3, {z30.s-z31.s}
    sqabs z19.b, p3/m, z10.b
    sqabs z20.d, p6/m, z8.d
    sqabs z10.h, p6/m, z18.h
    sqabs z0.s, p4/m, z15.s
    sqadd z15.b, p3/m, z15.b, z14.b
    sqadd z7.b, z7.b, #154
    bl sum
    bl print
    mov x0, #13
    bl seed
    sqadd z3.b, z5.b, z15.b
    sqadd z0.d, p4/m, z0.d, z24.d
    sqadd z25.d, z25.d, #207
    sqadd z12.d, z12.d, #0, lsl #8
    sqadd z28.d, z23.d, z28.d
    sqadd z14.h, p3/m, z14.h, z14.h
    sqadd z28.h, z28.h, #12
    sqadd z5.h, z5.h, #0, lsl #8
    bl sum
    mov x0, #2
    bl seed
    sqadd z21.h, z15.h, z3.h
    sqadd z17.s, p0/m, z17.s, z12.s
    sqadd z15.s, z15.s, #145
    sqadd z29.s, z2.s, z10.s
    sqcadd z24.b, z24.b, z21.b, #90
    sqcadd z10.d, z10.d, z22.d, #270
    sqcadd z12.h, z12.h, z0.h, #90
    sqcadd z5.s, z5.s, z24.s, #90
    bl sum
    mov x0, #7
    bl seed
    sqdecb x2, #26
    sqdecb x1, #27, mul #15
    sqdecb x0, vl16
    sqdecb x7, vl256, mul #5
    sqdecb x4, w4
    sqdecb x0, w0, #25
    sqdecb x2, w2, #23, mul #11
    sqdecb x7, w7, vl3
    bl sum
    mov x0, #12
    bl seed
    sqdecb x8, w8, all, mul #8
    sqdecd x7, #19
    sqdecd x2, #27, mul #5
    sqdecd x0, vl5
    sqdecd x4, vl16, mul #14
    sqdecd x1, w1, #23
    sqdecd x7, w7, #19, mul #10
    sqdecd x2, w2, vl256
    bl sum
    mov x0, #1
    bl seed
    sqdecd x2, w2, vl128, mul #11
    sqdecd z13.d, #22
    sqdecd z2.d, #22, mul #12
    sqdecd z13.d, vl7
    sqdecd z24.d, vl5, mul #11
    sqdech x9, #23
    sqdech x2, #23, mul #15
    sqdech x6, vl6
    bl sum
    bl print
    mov x0, #6
    bl seed
    sqdech x4, vl32, mul #11
    sqdech x7, w7
    sqdech x8, w8, #21
    sqdech x5, w5, #23, mul #7
    sqdech x7, w7, vl4
    sqdech x1, w1, vl128, mul #10
    sqdech z28.h, #28
    sqdech z5.h, #28, mul #15
    bl sum
    mov x0, #11
    bl seed
    sqdech z27.h, vl16
    sqdech z30.h, vl128, mul #9
    sqdecp x3, p10.b
    sqdecp x7, p11.b, w7
    sqdecp x1, p5.d
    sqdecp x6, p13.d, w6
    sqdecp x6, p10.h
    sqdecp x1, p8.h, w1
    bl sum
    mov x0, #0
    bl seed
    sqdecp x3, p5.s
    sqdecp x6, p8.s, w6
    sqdecp z23.d, p9.d
    sqdecp z10.h, p12.h
    sqdecp z9.s, p2.s
    sqdecw x7, #26
    sqdecw x0, #21, mul #9
    sqdecw x5, vl3
    bl sum
    mov x0, #5
    bl seed
    sqdecw x0, vl8, mul #12
    sqdecw x1, w1, #24
    sqdecw x0, w0, #19, mul #14
    sqdecw x7, w7, mul4
    sqdecw x5, w5, vl32, mul #11
    sqdecw z20.s
    sqdecw z31.s, #21
    sqdecw z16.s, #15, mul #10
    bl sum
    mov x0, #10
    bl seed
    sqdecw z10.s, vl5
    sqdecw z9.s, all, mul #14
    sqdmlalb z23.d, z7.s, z9.s
    sqdmlalb z17.d, z17.s, z12.s[0]
    sqdmlalb z11.h, z20.b, z28.b
    sqdmlalb z24.s, z22.h, z2.h
    sqdmlalb z3.s, z7.h, z7.h[0]
    sqdmlalbt z23.d, z30.s, z4.s
    bl sum
    bl print
    mov x0, #15
    bl seed
    sqdmlalbt z21.h, z18.b, z1.b
    sqdmlalbt z9.s, z30.h, z2.h
    sqdmlalt z4.d, z2.s, z5.s
    sqdmlalt z20.d, z6.s, z6.s[1]
    sqdmlalt z30.h, z2.b, z14.b
    sqdmlalt z11.s, z27.h, z22.h
    sqdmlalt z19.s, z14.h, z7.h[7]
    sqdmlslb z21.d, z18.s, z19.s
    bl sum
    mov x0, #4
    bl seed
    sqdmlslb z2.d, z11.s, z14.s[3]
    sqdmlslb z10.h, z20.b, z9.b
    sqdmlslb z14.s, z29.h, z16.h
    sqdmlslb z7.s, z23.h, z3.h[3]
    sqdmlslbt z2.d, z14.s, z6.s
    sqdmlslbt z27.h, z5.b, z2.b
    sqdmlslbt z21.s, z4.h, z22.h
    sqdmlslt z19.d, z14.s, z28.s
    bl sum
    mov x0, #9
    bl seed
    sqdmlslt z11.d, z28.s, z15.s[2]
    sqdmlslt z31.h, z3.b, z17.b
    sqdmlslt z5.s, z16.h, z15.h
    sqdmlslt z12.s, z24.h, z0.h[6]
    sqdmulh z0.b, z3.b, z18.b
    sqdmulh z3.d, z4.d, z22.d
    sqdmulh z29.d, z28.d, z5.d[1]
    sqdmulh z10.h, z27.h, z18.h
    bl sum
    mov x0, #14
    bl seed
    sqdmulh z13.h, z13.h, z4.h[5]
    sqdmulh z22.s, z31.s, z0.s
    sqdmulh z20.s, z29.s, z6.s[2]
    sqdmullb z17.d, z9.s, z13.s
    sqdmullb z19.d, z20.s, z8.s[1]
    sqdmullb z18.h, z0.b, z14.b
    sqdmullb z22.s, z10.h, z14.h
    sqdmullb z16.s, z19.h, z5.h[1]
    bl sum
    mov x0, #3
    bl seed
    sqdmullt z11.d, z10.s, z23.s
    sqdmullt z23.d, z27.s, z13.s[3]
    sqdmullt z0.h, z17.b, z25.b
    sqdmullt z23.s, z23.h, z3.h
    sqdmullt z0.s, z13.h, z2.h[7]
    sqincb x2
    sqincb x2, #28
    sqincb x0, #25, mul #13
    bl sum
    bl print
    mov x0, #8
    bl seed
    sqincb x0, pow2
    sqincb x8, pow2, mul #5
    sqincb x4, w4, #23
    sqincb x3, w3, #18, mul #12
    sqincb x0, w0, vl256
    sqincb x2, w2, all, mul #15
    sqincd x0, #23
    sqincd x8, #24, mul #14
    bl sum
    mov x0, #13
    bl seed
    sqincd x2, vl32
    sqincd x0, vl64, mul #5
    sqincd x2, w2, #19
    sqincd x6, w6, #22, mul #4
    sqincd x9, w9, vl32
    sqincd x0, w0, vl16, mul #4
    sqincd z26.d
    sqincd z20.d, #15
    bl sum
    mov x0, #2
    bl seed
    sqincd z6.d, #26, mul #4
    sqincd z22.d, mul4
    sqincd z9.d, vl8, mul #2
    sqinch x4
    sqinch x9, #21
    sqinch x5, #22, mul #13
    sqinch x4, vl16
    sqinch x8, mul3, mul #10
    bl sum
    mov x0, #7
    bl seed
    sqinch x6, w6, #18
    sqinch x5, w5, #22, mul #11
    sqinch x8, w8, vl128
    sqinch x8, w8, vl8, mul #15
    sqinch z30.h
    sqinch z11.h, #27
    sqinch z19.h, #21, mul #11
    sqinch z29.h, vl6
    bl sum
    mov x0, #12
    bl seed
    sqinch z9.h, vl2, mul #4
    sqincp x9, p2.b
    sqincp x5, p3.b, w5
    sqincp x3, p6.d
    sqincp x3, p13.d, w3
    sqincp x8, p5.h
    sqincp x8, p3.h, w8
    sqincp x6, p14.s
    bl sum
    bl print
    mov x0, #1
    bl seed
    sqincp x6, p7.s, w6
    sqincp z21.d, p14.d
    sqincp z31.h, p9.h
    sqincp z13.s, p12.s
    sqincw x8, #23
    sqincw x8, #27, mul #10
    sqincw x1, vl256
    sqincw x6, vl16, mul #15
    bl sum
    mov x0, #6
    bl seed
    sqincw x9, w9, #22
    sqincw x3, w3, #14, mul #11
    sqincw x7, w7, vl256
    sqincw x4, w4, vl128, mul #12
    sqincw z3.s
    sqincw z11.s, #14
    sqincw z7.s, #17, mul #6
    sqincw z5.s, vl8
    bl sum
    mov x0, #11
    bl seed
    sqincw z28.s, vl256, mul #2
    sqneg z1.b, p4/m, z27.b
    sqneg z10.d, p7/m, z22.d
    sqneg z6.h, p2/m, z16.h
    sqneg z22.s, p2/m, z14.s
    sqrdcmlah z11.b, z12.b, z18.b, #180
    sqrdcmlah z12.d, z5.d, z31.d, #270
    sqrdcmlah z30.h, z10.h, z28.h, #270
    bl sum
    mov x0, #0
    bl seed
    sqrdcmlah z9.h, z10.h, z5.h[1], #90
    sqrdcmlah z28.s, z13.s, z4.s, #0
    sqrdcmlah z4.s, z23.s, z11.s[0], #90
    sqrdmlah z9.b, z8.b, z18.b
    sqrdmlah z22.d, z18.d, z18.d
    sqrdmlah z26.d, z2.d, z12.d[1]
    sqrdmlah z14.h, z4.h, z31.h
    sqrdmlah z5.h, z6.h, z3.h[1]
    bl sum
    mov x0, #5
    bl seed
    sqrdmlah z27.s, z14.s, z23.s
    sqrdmlah z20.s, z8.s, z4.s[3]
    sqrdmlsh z6.b, z9.b, z22.b
    sqrdmlsh z27.d, z23.d, z0.d
    sqrdmlsh z16.d, z14.d, z8.d[0]
    sqrdmlsh z13.h, z24.h, z0.h
    sqrdmlsh z2.h, z26.h, z4.h[4]
    sqrdmlsh z7.s, z24.s, z13.s
    bl sum
    bl print
    mov x0, #10
    bl seed
    sqrdmlsh z21.s, z28.s, z3.s[3]
    sqrdmulh z7.b, z17.b, z4.b
    sqrdmulh z29.d, z11.d, z10.d
    sqrdmulh z8.d, z24.d, z4.d[1]
    sqrdmulh z22.h, z4.h, z23.h
    sqrdmulh z4.h, z17.h, z7.h[6]
    sqrdmulh z20.s, z28.s, z12.s
    sqrdmulh z2.s, z0.s, z6.s[0]
    bl sum
    mov x0, #15
    bl seed
    sqrshl z13.b, p7/m, z13.b, z24.b
    sqrshl z8.d, p5/m, z8.d, z5.d
    sqrshl z14.h, p1/m, z14.h, z14.h
    sqrshl z1.s, p3/m, z1.s, z24.s
    sqrshlr z16.b, p3/m, z16.b, z16.b
    sqrshlr z10.d, p2/m, z10.d, z30.d
    sqrshlr z12.h, p5/m, z12.h, z26.h
    sqrshlr z28.s, p3/m, z28.s, z10.s
    bl sum
    mov x0, #4
    bl seed
    sqrshrnb z25.b, z27.h, #8
    sqrshrnb z8.h, z10.s, #11
    sqrshrnb z15.s, z22.d, #11
    sqrshrnt z16.b, z21.h, #4
    sqrshrnt z27.h, z0.s, #9
    sqrshrnt z17.s, z16.d, #32
    sqrshrunb z13.b, z12.h, #1
    sqrshrunb z10.h, z27.s, #15
    bl sum
    mov x0, #9
    bl seed
    sqrshrunb z0.s, z17.d, #4
    sqrshrunt z27.b, z16.h, #2
    sqrshrunt z30.h, z1.s, #3
    sqrshrunt z1.s, z3.d, #7
    sqshl z2.b, p1/m, z2.b, #7
    sqshl z5.b, p7/m, z5.b, z26.b
    sqshl z3.d, p2/m, z3.d, #44
    sqshl z24.d, p1/m, z24.d, z16.d
    bl sum
    mov x0, #14
    bl seed
    sqshl z30.h, p3/m, z30.h, #15
    sqshl z28.h, p7/m, z28.h, z19.h
    sqshl z19.s, p0/m, z19.s, #16
    sqshl z27.s, p4/m, z27.s, z28.s
    sqshlr z15.b, p0/m, z15.b, z19.b
    sqshlr z21.d, p6/m, z21.d, z11.d
    sqshlr z26.h, p5/m, z26.h, z27.h
    sqshlr z19.s, p7/m, z19.s, z1.s
    bl sum
    bl print
    mov x0, #3
    bl seed
    sqshlu z3.b, p0/m, z3.b, #3
    sqshlu z18.d, p7/m, z18.d, #7
    sqshlu z30.h, p6/m, z30.h, #1
    sqshlu z0.s, p4/m, z0.s, #16
    sqshrnb z16.b, z29.h, #4
    sqshrnb z12.h, z3.s, #6
    sqshrnb z17.s, z26.d, #27
    sqshrnt z26.b, z10.h, #7
    bl sum
    mov x0, #8
    bl seed
    sqshrnt z12.h, z17.s, #6
    sqshrnt z4.s, z1.d, #18
    sqshrunb z28.b, z18.h, #2
    sqshrunb z31.h, z27.s, #16
    sqshrunb z23.s, z9.d, #25
    sqshrunt z23.b, z5.h, #8
    sqshrunt z20.h, z23.s, #2
    sqshrunt z1.s, z15.d, #28
    bl sum
    mov x0, #13
    bl seed
    sqsub z5.b, p5/m, z5.b, z29.b
    sqsub z8.b, z8.b, #114
    sqsub z28.b, z31.b, z18.b
    sqsub z12.d, p5/m, z12.d, z31.d
    sqsub z2.d, z2.d, #90
    sqsub z17.d, z17.d, #0, lsl #8
    sqsub z16.d, z12.d, z14.d
    sqsub z19.h, p2/m, z19.h, z1.h
    bl sum
    mov x0, #2
    bl seed
    sqsub z31.h, z31.h, #3
    sqsub z4.h, z3.h, z27.h
    sqsub z16.s, p5/m, z16.s, z26.s
    sqsub z30.s, z30.s, #1536
    sqsub z29.s, z29.s, #0, lsl #8
    sqsub z18.s, z11.s, z17.s
    sqsubr z14.b, p4/m, z14.b, z13.b
    sqsubr z19.d, p5/m, z19.d, z3.d
    bl sum
    mov x0, #7
    bl seed
    sqsubr z21.h, p4/m, z21.h, z29.h
    sqsubr z6.s, p0/m, z6.s, z14.s
    sqxtnb z5.b, z10.h
    sqxtnb z26.h, z5.s
    sqxtnb z0.s, z1.d
    sqxtnt z17.b, z0.h
    sqxtnt z13.h, z30.s
    sqxtnt z3.s, z30.d
    bl sum
    bl print
    mov x0, #12
    bl seed
    sqxtunb z29.b, z28.h
    sqxtunb z31.h, z18.s
    sqxtunb z26.s, z22.d
    sqxtunt z15.b, z31.h
    sqxtunt z15.h, z25.s
    sqxtunt z15.s, z23.d
    srhadd z12.b, p7/m, z12.b, z8.b
    srhadd z22.d, p7/m, z22.d, z31.d
    bl sum
    mov x0, #1
    bl seed
    srhadd z7.h, p2/m, z7.h, z23.h
    srhadd z28.s, p2/m, z28.s, z26.s
    sri z26.b, z22.b, #5
    sri z19.d, z28.d, #16
    sri z4.h, z13.h, #10
    sri z21.s, z16.s, #29
    srshl z14.b, p1/m, z14.b, z0.b
    srshl z20.d, p7/m, z20.d, z17.d
    bl sum
    mov x0, #6
    bl seed
    srshl z31.h, p3/m, z31.h, z23.h
    srshl z17.s, p3/m, z17.s, z7.s
    srshlr z19.b, p1/m, z19.b, z30.b
    srshlr z5.d, p2/m, z5.d, z30.d
    srshlr z8.h, p4/m, z8.h, z7.h
    srshlr z9.s, p0/m, z9.s, z27.s
    srshr z5.b, p2/m, z5.b, #5
    srshr z23.d, p7/m, z23.d, #11
    bl sum
    mov x0, #11
    bl seed
    srshr z26.h, p1/m, z26.h, #2
    srshr z24.s, p7/m, z24.s, #13
    srsra z0.b, z25.b, #1
    srsra z10.d, z18.d, #30
    srsra z13.h, z14.h, #4
    srsra z15.s, z1.s, #10
    sshllb z30.d, z4.s, #12
    sshllb z30.h, z17.b, #1
    bl sum
    mov x0, #0
    bl seed
    sshllb z26.s, z31.h, #5
    sshllt z30.d, z24.s, #27
    sshllt z23.h, z18.b, #0
    sshllt z18.s, z22.h, #7
    ssra z16.b, z21.b, #8
    ssra z15.d, z10.d, #51
    ssra z11.h, z21.h, #6
    ssra z17.s, z28.s, #17
    bl sum
    bl print
    mov x0, #5
    bl seed
    ssublb z29.d, z8.s, z4.s
    ssublb z20.h, z10.b, z3.b
    ssublb z0.s, z18.h, z7.h
    ssublbt z23.d, z19.s, z9.s
    ssublbt z8.h, z25.b, z8.b
    ssublbt z2.s, z22.h, z6.h
    ssublt z4.d, z4.s, z16.s
    ssublt z22.h, z5.b, z12.b
    bl sum
    mov x0, #10
    bl seed
    ssublt z26.s, z12.h, z15.h
    ssubltb z30.d, z7.s, z19.s
    ssubltb z10.h, z3.b, z24.b
    ssubltb z10.s, z4.h, z11.h
    ssubwb z17.d, z18.d, z9.s
    ssubwb z9.h, z6.h, z20.b
    ssubwb z6.s, z17.s, z22.h
    ssubwt z3.d, z0.d, z3.s
    bl sum
    mov x0, #15
    bl seed
    ssubwt z26.h, z12.h, z26.b
    ssubwt z29.s, z18.s, z16.h
    sub z16.b, p7/m, z16.b, z0.b
    sub z29.b, z29.b, #207
    sub z3.b, z19.b, z6.b
    sub z16.d, p6/m, z16.d, z29.d
    sub z30.d, z30.d, #192
    sub z5.d, z29.d, z12.d
    bl sum
    mov x0, #4
    bl seed
    sub z23.h, p5/m, z23.h, z21.h
    sub z21.h, z21.h, #49920
    sub z24.h, z24.h, #0, lsl #8
    sub z3.h, z8.h, z1.h
    sub z27.s, p0/m, z27.s, z10.s
    sub z17.s, z17.s, #512
    sub z7.s, z7.s, #0, lsl #8
    sub z25.s, z5.s, z16.s
    bl sum
    mov x0, #9
    bl seed
    subhnb z17.b, z6.h, z19.h
    subhnb z21.h, z9.s, z26.s
    subhnb z15.s, z4.d, z24.d
    subhnt z16.b, z4.h, z22.h
    subhnt z19.h, z8.s, z22.s
    subhnt z4.s, z16.d, z0.d
    subr z31.b, p6/m, z31.b, z30.b
    subr z22.b, z22.b, #83
    bl sum
    bl print
    mov x0, #14
    bl seed
    subr z25.d, p0/m, z25.d, z29.d
    subr z16.d, z16.d, #165
    subr z25.h, p5/m, z25.h, z10.h
    subr z29.h, z29.h, #51200
    subr z15.s, p6/m, z15.s, z21.s
    subr z22.s, z22.s, #46
    sudot z31.s, z1.b, z6.b[2]
    sunpkhi z14.d, z10.s
    bl sum
    mov x0, #3
    bl seed
    sunpkhi z0.h, z3.b
    sunpkhi z19.s, z2.h
    sunpklo z2.d, z2.s
    sunpklo z6.h, z27.b
    sunpklo z13.s, z3.h
    suqadd z28.b, p6/m, z28.b, z11.b
    suqadd z30.d, p4/m, z30.d, z21.d
    suqadd z15.h, p4/m, z15.h, z24.h
    bl sum
    mov x0, #8
    bl seed
    suqadd z20.s, p1/m, z20.s, z30.s
    sxtb z13.d, p5/m, z11.d
    sxtb z10.h, p6/m, z9.h
    sxtb z5.s, p1/m, z27.s
    sxth z15.d, p6/m, z14.d
    sxth z0.s, p6/m, z31.s
    sxtw z31.d, p1/m, z25.d
    tbl z16.b, {z15.b-z16.b}, z23.b
    bl sum
    mov x0, #13
    bl seed
    tbl z13.b, {z8.b}, z25.b
    tbl z8.d, {z28.d-z29.d}, z14.d
    tbl z0.d, {z21.d}, z5.d
    tbl z16.h, {z26.h-z27.h}, z4.h
    tbl z31.h, {z5.h}, z3.h
    tbl z3.s, {z18.s-z19.s}, z25.s
    tbl z8.s, {z30.s}, z30.s
    tbx z24.b, z6.b, z28.b
    bl sum
    mov x0, #2
    bl seed
    tbx z4.d, z4.d, z30.d
    tbx z2.h, z1.h, z11.h
    tbx z22.s, z0.s, z17.s
    trn1 p8.b, p2.b, p3.b
    trn1 p12.d, p12.d, p0.d
    trn1 p2.h, p10.h, p4.h
    trn1 p4.s, p3.s, p11.s
    trn1 z28.b, z11.b, z0.b
    bl sum
    bl print
    mov x0, #7
    bl seed
    trn1 z6.d, z0.d, z8.d
    trn1 z31.h, z25.h, z0.h
    trn1 z23.s, z7.s, z23.s
    trn2 p6.b, p3.b, p15.b
    trn2 p7.d, p8.d, p3.d
    trn2 p10.h, p11.h, p8.h
    trn2 p6.s, p6.s, p10.s
    trn2 z14.b, z28.b, z15.b
    bl sum
    mov x0, #12
    bl seed
    trn2 z23.d, z14.d, z18.d
    trn2 z31.h, z11.h, z0.h
    trn2 z7.s, z5.s, z24.s
    uaba z31.b, z1.b, z5.b
    uaba z6.d, z8.d, z7.d
    uaba z30.h, z31.h, z2.h
    uaba z23.s, z17.s, z24.s
    uabalb z14.d, z14.s, z8.s
    bl sum
    mov x0, #1
    bl seed
    uabalb z12.h, z23.b, z5.b
    uabalb z30.s, z18.h, z12.h
    uabalt z13.d, z16.s, z9.s
    uabalt z3.h, z16.b, z28.b
    uabalt z29.s, z16.h, z19.h
    uabd z19.b, p0/m, z19.b, z13.b
    uabd z3.d, p3/m, z3.d, z7.d
    uabd z4.h, p5/m, z4.h, z18.h
    bl sum
    mov x0, #6
    bl seed
    uabd z30.s, p0/m, z30.s, z21.s
    uabdlb z27.d, z6.s, z7.s
    uabdlb z0.h, z14.b, z4.b
    uabdlb z26.s, z0.h, z28.h
    uabdlt z13.d, z6.s, z6.s
    uabdlt z6.h, z29.b, z16.b
    uabdlt z23.s, z18.h, z15.h
    uadalp z23.d, p5/m, z4.s
    bl sum
    mov x0, #11
    bl seed
    uadalp z30.h, p7/m, z31.b
    uadalp z17.s, p5/m, z30.h
    uaddlb z28.d, z29.s, z0.s
    uaddlb z23.h, z9.b, z4.b
    uaddlb z2.s, z28.h, z8.h
    uaddlt z15.d, z5.s, z13.s
    uaddlt z3.h, z3.b, z18.b
    uaddlt z16.s, z15.h, z24.h
    bl sum
    bl print
    mov x0, #0
    bl seed
    uaddv d31, p7, z0.b
    uaddv d27, p2, z9.d
    uaddv d7, p1, z29.h
    uaddv d18, p7, z7.s
    uaddwb z7.d, z7.d, z30.s
    uaddwb z22.h, z5.h, z17.b
    uaddwb z31.s, z15.s, z1.h
    uaddwt z12.d, z10.d, z25.s
    bl sum
    mov x0, #5
    bl seed
    uaddwt z31.h, z10.h, z7.b
    uaddwt z29.s, z24.s, z30.h
    uclamp z9.b, z29.b, z27.b
    uclamp z20.d, z21.d, z14.d
    uclamp z15.h, z13.h, z13.h
    uclamp z27.s, z21.s, z5.s
    udiv z8.d, p2/m, z8.d, z22.d
    udiv z25.s, p7/m, z25.s, z11.s
    bl sum
    mov x0, #10
    bl seed
    udivr z18.d, p1/m, z18.d, z17.d
    udivr z2.s, p7/m, z2.s, z23.s
    udot z3.d, z10.h, z20.h
    udot z20.d, z18.h, z3.h[1]
    udot z31.s, z3.b, z20.b
    udot z12.s, z19.b, z1.b[3]
    uhadd z31.b, p2/m, z31.b, z4.b
    uhadd z12.d, p3/m, z12.d, z9.d
    bl sum
    mov x0, #15
    bl seed
    uhadd z11.h, p0/m, z11.h, z29.h
    uhadd z7.s, p0/m, z7.s, z27.s
    uhsub z19.b, p3/m, z19.b, z22.b
    uhsub z7.d, p1/m, z7.d, z24.d
    uhsub z9.h, p0/m, z9.h, z28.h
    uhsub z19.s, p3/m, z19.s, z6.s
    uhsubr z13.b, p0/m, z13.b, z7.b
    uhsubr z9.d, p7/m, z9.d, z7.d
    bl sum
    mov x0, #4
    bl seed
    uhsubr z21.h, p1/m, z21.h, z6.h
    uhsubr z18.s, p3/m, z18.s, z6.s
    umax z4.b, p2/m, z4.b, z12.b
    umax z7.b, z7.b, #40
    umax z1.d, p3/m, z1.d, z7.d
    umax z17.d, z17.d, #195
    umax z9.h, p7/m, z9.h, z11.h
    umax z24.h, z24.h, #240
    bl sum
    bl print
    mov x0, #9
    bl seed
    umax z31.s, p7/m, z31.s, z15.s
    umax z11.s, z11.s, #254
    umaxp z29.b, p0/m, z29.b, z9.b
    umaxp z28.d, p5/m, z28.d, z10.d
    umaxp z17.h, p5/m, z17.h, z9.h
    umaxp z5.s, p6/m, z5.s, z17.s
    umaxv b22, p7, z22.b
    umaxv d16, p4, z6.d
    bl sum
    mov x0, #14
    bl seed
    umaxv h9, p2, z7.h
    umaxv s19, p6, z13.s
    umin z16.b, p3/m, z16.b, z22.b
    umin z15.b, z15.b, #134
    umin z21.d, p1/m, z21.d, z5.d
    umin z18.d, z18.d, #151
    umin z3.h, p1/m, z3.h, z22.h
    umin z25.h, z25.h, #72
    bl sum
    mov x0, #3
    bl seed
    umin z17.s, p4/m, z17.s, z9.s
    umin z25.s, z25.s, #4
    uminp z1.b, p4/m, z1.b, z23.b
    uminp z13.d, p5/m, z13.d, z16.d
    uminp z11.h, p3/m, z11.h, z5.h
    uminp z7.s, p0/m, z7.s, z16.s
    uminv b1, p6, z31.b
    uminv d9, p2, z31.d
    bl sum
    mov x0, #8
    bl seed
    uminv h16, p4, z26.h
    uminv s25, p3, z0.s
    umlalb z23.d, z2.s, z2.s
    umlalb z23.d, z17.s, z1.s[0]
    umlalb z12.h, z16.b, z0.b
    umlalb z6.s, z10.h, z8.h
    umlalb z18.s, z17.h, z2.h[7]
    umlalt z14.d, z22.s, z1.s
    bl sum
    mov x0, #13
    bl seed
    umlalt z11.d, z28.s, z9.s[2]
    umlalt z29.h, z5.b, z16.b
    umlalt z8.s, z16.h, z21.h
    umlalt z3.s, z19.h, z5.h[5]
    umlslb z7.d, z7.s, z12.s
    umlslb z14.d, z18.s, z12.s[2]
    umlslb z18.h, z6.b, z16.b
    umlslb z9.s, z18.h, z15.h
    bl sum
    bl print
    mov x0, #2
    bl seed
    umlslb z19.s, z18.h, z2.h[4]
    umlslt z16.d, z15.s, z17.s
    umlslt z0.d, z7.s, z4.s[2]
    umlslt z25.h, z21.b, z6.b
    umlslt z26.s, z22.h, z7.h
    umlslt z6.s, z14.h, z2.h[3]
    ummla z26.s, z22.b, z3.b
    umulh z5.b, p5/m, z5.b, z3.b
    bl sum
    mov x0, #7
    bl seed
    umulh z27.b, z18.b, z12.b
    umulh z19.d, p6/m, z19.d, z12.d
    umulh z21.d, z24.d, z28.d
    umulh z30.h, p5/m, z30.h, z17.h
    umulh z19.h, z7.h, z28.h
    umulh z0.s, p7/m, z0.s, z23.s
    umulh z20.s, z2.s, z0.s
    umullb z16.d, z23.s, z20.s
    bl sum
    mov x0, #12
    bl seed
    umullb z10.d, z11.s, z7.s[3]
    umullb z10.h, z11.b, z24.b
    umullb z21.s, z16.h, z16.h
    umullb z15.s, z3.h, z0.h[2]
    umullt z27.d, z28.s, z18.s
    umullt z0.d, z28.s, z11.s[3]
    umullt z18.h, z15.b, z6.b
    umullt z4.s, z11.h, z19.h
    bl sum
    mov x0, #1
    bl seed
    umullt z11.s, z3.h, z2.h[4]
    uqadd z29.b, p0/m, z29.b, z4.b
    uqadd z25.b, z25.b, #38
    uqadd z22.b, z0.b, z25.b
    uqadd z30.d, p1/m, z30.d, z9.d
    uqadd z7.d, z7.d, #56576
    uqadd z10.d, z10.d, #0, lsl #8
    uqadd z23.d, z3.d, z25.d
    bl sum
    mov x0, #6
    bl seed
    uqadd z8.h, p7/m, z8.h, z6.h
    uqadd z3.h, z3.h, #22784
    uqadd z25.h, z25.h, #0, lsl #8
    uqadd z6.h, z10.h, z1.h
    uqadd z12.s, p7/m, z12.s, z27.s
    uqadd z8.s, z8.s, #219
    uqadd z28.s, z28.s, #0, lsl #8
    uqadd z5.s, z27.s, z9.s
    bl sum
    bl print
    mov x0, #11
    bl seed
    uqdecb w3, #20
    uqdecb w7, #14, mul #7
    uqdecb wzr, vl256
    uqdecb w0, vl256, mul #8
    uqdecb x3, #15
    uqdecb x3, #15, mul #14
    uqdecb x2, vl16
    uqdecb x7, vl1, mul #12
    bl sum
    mov x0, #0
    bl seed
    uqdecd w7, #16
    uqdecd w1, #24, mul #7
    uqdecd w3, pow2
    uqdecd w5, vl5, mul #16
    uqdecd x2
    uqdecd x9, #24
    uqdecd x9, #19, mul #13
    uqdecd x0, vl4
    bl sum
    mov x0, #5
    bl seed
    uqdecd x3, all, mul #3
    uqdecd z11.d, #22
    uqdecd z12.d, #18, mul #15
    uqdecd z20.d, vl3
    uqdecd z15.d, vl1, mul #7
    uqdech w9, #21
    uqdech w4, #17, mul #10
    uqdech w3, mul3
    bl sum
    mov x0, #10
    bl seed
    uqdech w4, vl8, mul #12
    uqdech x4, #27
    uqdech x7, #28, mul #2
    uqdech x0, vl128
    uqdech x1, vl7, mul #2
    uqdech z10.h, #24
    uqdech z0.h, #24, mul #7
    uqdech z5.h, vl7
    bl sum
    mov x0, #15
    bl seed
    uqdech z3.h, pow2, mul #16
    uqdecp w0, p15.b
    uqdecp w5, p3.d
    uqdecp w0, p1.h
    uqdecp w8, p3.s
    uqdecp x0, p15.b
    uqdecp x0, p11.d
    uqdecp x0, p12.h
    bl sum
    bl print
    mov x0, #4
    bl seed
    uqdecp x8, p5.s
    uqdecp z12.d, p3.d
    uqdecp z13.h, p10.h
    uqdecp z4.s, p11.s
    uqdecw w8, #22
    uqdecw w4, #19, mul #6
    uqdecw w1, vl8
    uqdecw w0, pow2, mul #10
    bl sum
    mov x0, #9
    bl seed
    uqdecw x1, #20
    uqdecw x9, #15, mul #7
    uqdecw x3, vl64
    uqdecw x0, vl4, mul #3
    uqdecw z7.s
    uqdecw z21.s, #25
    uqdecw z28.s, #21, mul #4
    uqdecw z23.s, vl6
    bl sum
    mov x0, #14
    bl seed
    uqdecw z17.s, vl256, mul #15
    uqincb w6, #19
    uqincb w3, #21, mul #12
    uqincb w5, vl256
    uqincb w4, vl256, mul #5
    uqincb x1, #25
    uqincb x8, #27, mul #11
    uqincb x5, vl6
    bl sum
    mov x0, #3
    bl seed
    uqincb x5, vl128, mul #15
    uqincd w6, #26
    uqincd w8, #17, mul #16
    uqincd w6, vl8
    uqincd w5, vl2, mul #11
    uqincd x0
    uqincd x7, #20
    uqincd x7, #14, mul #4
    bl sum
    mov x0, #8
    bl seed
    uqincd x1, vl3
    uqincd x7, mul4, mul #3
    uqincd z16.d, #14
    uqincd z18.d, #26, mul #11
    uqincd z22.d, vl3
    uqincd z7.d, vl1, mul #9
    uqinch w5, #15
    uqinch wzr, #26, mul #15
    bl sum
    bl print
    mov x0, #13
    bl seed
    uqinch w8, pow2
    uqinch w7, vl5, mul #12
    uqinch x1, #26
    uqinch x6, #18, mul #16
    uqinch x8, vl6
    uqinch x5, vl64, mul #7
    uqinch z8.h, #24
    uqinch z17.h, #14, mul #3
    bl sum
    mov x0, #2
    bl seed
    uqinch z24.h, vl8
    uqinch z2.h, vl7, mul #4
    uqincp w3, p4.b
    uqincp w6, p3.d
    uqincp w8, p13.h
    uqincp w4, p2.s
    uqincp x9, p15.b
    uqincp x4, p2.d
    bl sum
    mov x0, #7
    bl seed
    uqincp x9, p15.h
    uqincp x2, p4.s
    uqincp z7.d, p7.d
    uqincp z8.h, p13.h
    uqincp z18.s, p15.s
    uqincw w9
    uqincw w4, #15
    uqincw w8, #27, mul #15
    bl sum
    mov x0, #12
    bl seed
    uqincw w5, vl32
    uqincw wzr, vl8, mul #8
    uqincw x0
    uqincw x0, #14
    uqincw xzr, #23, mul #6
    uqincw x0, vl128
    uqincw x4, vl128, mul #14
    uqincw z27.s
    bl sum
    mov x0, #1
    bl seed
    uqincw z28.s, #28
    uqincw z31.s, #19, mul #11
    uqincw z30.s, mul3
    uqincw z15.s, vl1, mul #11
    uqrshl z14.b, p7/m, z14.b, z16.b
    uqrshl z24.d, p0/m, z24.d, z16.d
    uqrshl z21.h, p4/m, z21.h, z15.h
    uqrshl z20.s, p3/m, z20.s, z31.s
    bl sum
    bl print
    mov x0, #6
    bl seed
    uqrshlr z25.b, p5/m, z25.b, z26.b
    uqrshlr z17.d, p4/m, z17.d, z1.d
    uqrshlr z0.h, p7/m, z0.h, z25.h
    uqrshlr z0.s, p1/m, z0.s, z27.s
    uqrshrnb z31.b, z10.h, #8
    uqrshrnb z1.h, z6.s, #16
    uqrshrnb z12.s, z2.d, #24
    uqrshrnt z5.b, z17.h, #8
    bl sum
    mov x0, #11
    bl seed
    uqrshrnt z22.h, z28.s, #13
    uqrshrnt z17.s, z20.d, #27
    uqshl z29.b, p0/m, z29.b, #4
    uqshl z18.b, p1/m, z18.b, z27.b
    uqshl z0.d, p4/m, z0.d, #20
    uqshl z5.d, p4/m, z5.d, z7.d
    uqshl z6.h, p1/m, z6.h, #0
    uqshl z3.h, p7/m, z3.h, z14.h
    bl sum
    mov x0, #0
    bl seed
    uqshl z0.s, p2/m, z0.s, #9
    uqshl z15.s, p4/m, z15.s, z30.s
    uqshlr z8.b, p0/m, z8.b, z24.b
    uqshlr z27.d, p7/m, z27.d, z10.d
    uqshlr z3.h, p0/m, z3.h, z3.h
    uqshlr z22.s, p1/m, z22.s, z24.s
    uqshrnb z16.b, z31.h, #7
    uqshrnb z16.h, z3.s, #16
    bl sum
    mov x0, #5
    bl seed
    uqshrnb z1.s, z20.d, #2
    uqshrnt z13.b, z28.h, #2
    uqshrnt z16.h, z5.s, #12
    uqshrnt z26.s, z20.d, #26
    uqsub z24.b, p6/m, z24.b, z28.b
    uqsub z24.b, z24.b, #242
    uqsub z15.b, z6.b, z22.b
    uqsub z12.d, p7/m, z12.d, z17.d
    bl sum
    mov x0, #10
    bl seed
    uqsub z29.d, z29.d, #9984
    uqsub z5.d, z28.d, z6.d
    uqsub z6.h, p6/m, z6.h, z4.h
    uqsub z11.h, z11.h, #5632
    uqsub z4.h, z4.h, #0, lsl #8
    uqsub z1.h, z28.h, z18.h
    uqsub z25.s, p1/m, z25.s, z13.s
    uqsub z13.s, z13.s, #50688
    bl sum
    bl print
    mov x0, #15
    bl seed
    uqsub z24.s, z30.s, z25.s
    uqsubr z13.b, p0/m, z13.b, z30.b
    uqsubr z12.d, p4/m, z12.d, z23.d
    uqsubr z24.h, p7/m, z24.h, z31.h
    uqsubr z30.s, p6/m, z30.s, z5.s
    uqxtnb z12.b, z7.h
    uqxtnb z12.h, z28.s
    uqxtnb z2.s, z3.d
    bl sum
    mov x0, #4
    bl seed
    uqxtnt z11.b, z23.h
    uqxtnt z13.h, z20.s
    uqxtnt z25.s, z28.d
    urecpe z20.s, p3/m, z18.s
    urhadd z17.b, p0/m, z17.b, z24.b
    urhadd z9.d, p0/m, z9.d, z21.d
    urhadd z15.h, p3/m, z15.h, z21.h
    urhadd z27.s, p4/m, z27.s, z0.s
    bl sum
    mov x0, #9
    bl seed
    urshl z2.b, p5/m, z2.b, z20.b
    urshl z17.d, p3/m, z17.d, z15.d
    urshl z29.h, p2/m, z29.h, z6.h
    urshl z0.s, p6/m, z0.s, z13.s
    urshlr z6.b, p7/m, z6.b, z0.b
    urshlr z26.d, p0/m, z26.d, z12.d
    urshlr z0.h, p1/m, z0.h, z18.h
    urshlr z17.s, p6/m, z17.s, z10.s
    bl sum
    mov x0, #14
    bl seed
    urshr z17.b, p5/m, z17.b, #5
    urshr z27.d, p2/m, z27.d, #51
    urshr z24.h, p7/m, z24.h, #6
    urshr z31.s, p6/m, z31.s, #9
    ursqrte z13.s, p3/m, z4.s
    ursra z19.b, z8.b, #7
    ursra z28.d, z28.d, #55
    ursra z24.h, z6.h, #10
    bl sum
    mov x0, #3
    bl seed
    ursra z1.s, z4.s, #16
    usdot z12.s, z29.b, z8.b
    usdot z29.s, z31.b, z4.b[2]
    ushllb z0.d, z12.s, #19
    ushllb z21.h, z22.b, #7
    ushllb z31.s, z21.h, #1
    ushllt z15.d, z8.s, #16
    ushllt z11.h, z28.b, #1
    bl sum
    bl print
    mov x0, #8
    bl seed
    ushllt z5.s, z0.h, #11
    usmmla z8.s, z0.b, z3.b
    usqadd z6.b, p4/m, z6.b, z1.b
    usqadd z6.d, p5/m, z6.d, z8.d
    usqadd z22.h, p4/m, z22.h, z25.h
    usqadd z16.s, p0/m, z16.s, z11.s
    usra z11.b, z16.b, #5
    usra z25.d, z4.d, #57
    bl sum
    mov x0, #13
    bl seed
    usra z14.h, z13.h, #7
    usra z25.s, z16.s, #10
    usublb z4.d, z22.s, z6.s
    usublb z7.h, z4.b, z3.b
    usublb z0.s, z25.h, z24.h
    usublt z30.d, z16.s, z8.s
    usublt z5.h, z15.b, z1.b
    usublt z18.s, z9.h, z24.h
    bl sum
    mov x0, #2
    bl seed
    usubwb z22.d, z18.d, z4.s
    usubwb z13.h, z31.h, z10.b
    usubwb z16.s, z15.s, z12.h
    usubwt z15.d, z2.d, z24.s
    usubwt z28.h, z26.h, z4.b
    usubwt z8.s, z26.s, z13.h
    uunpkhi z21.d, z12.s
    uunpkhi z22.h, z18.b
    bl sum
    mov x0, #7
    bl seed
    uunpkhi z20.s, z7.h
    uunpklo z14.d, z23.s
    uunpklo z20.h, z20.b
    uunpklo z9.s, z29.h
    uxtb z14.d, p6/m, z21.d
    uxtb z14.h, p0/m, z14.h
    uxtb z14.s, p5/m, z29.s
    uxth z27.d, p2/m, z10.d
    bl sum
    mov x0, #12
    bl seed
    uxth z15.s, p7/m, z29.s
    uxtw z0.d, p6/m, z28.d
    uzp1 p8.b, p1.b, p9.b
    uzp1 p3.d, p13.d, p6.d
    uzp1 p4.h, p12.h, p11.h
    uzp1 p3.s, p10.s, p2.s
    uzp1 z10.b, z5.b, z4.b
    uzp1 z8.d, z29.d, z29.d
    bl sum
    bl print
    mov x0, #1
    bl seed
    uzp1 z4.h, z5.h, z26.h
    uzp1 z23.s, z8.s, z19.s
    uzp2 p12.b, p4.b, p5.b
    uzp2 p1.d, p7.d, p0.d
    uzp2 p2.h, p9.h, p4.h
    uzp2 p11.s, p1.s, p1.s
    uzp2 z0.b, z15.b, z3.b
    uzp2 z5.d, z7.d, z5.d
    bl sum
    mov x0, #6
    bl seed
    uzp2 z5.h, z1.h, z4.h
    uzp2 z15.s, z15.s, z17.s
    whilege p1.b, w4, w6
    whilege p6.b, x0, x6
    whilege p13.d, w8, w1
    whilege p11.d, x7, x4
    whilege p0.h, w4, w6
    whilege p2.h, x5, x9
    bl sum
    mov x0, #11
    bl seed
    whilege p6.s, w4, w4
    whilege p3.s, x9, x4
    whilegt p3.b, w0, w3
    whilegt p3.b, x3, x6
    whilegt p12.d, w4, w1
    whilegt p11.d, x3, x3
    whilegt p12.h, w1, w7
    whilegt p2.h, x1, x8
    bl sum
    mov x0, #0
    bl seed
    whilegt p7.s, w4, w6
    whilegt p15.s, x5, x0
    whilehi p6.b, w0, w0
    whilehi p13.b, x8, x1
    whilehi p6.d, w2, w5
    whilehi p9.d, x8, x7
    whilehi p1.h, wzr, w1
    whilehi p3.h, x1, x1
    bl sum
    mov x0, #5
    bl seed
    whilehi p13.s, w5, w5
    whilehi p1.s, xzr, x1
    whilehs p11.b, w1, w5
    whilehs p13.b, x7, x1
    whilehs p15.d, w4, w5
    whilehs p11.d, x5, x3
    whilehs p5.h, w1, w6
    whilehs p4.h, x2, x8
    bl sum
    bl print
    mov x0, #10
    bl seed
    whilehs p15.s, w8, w0
    whilehs p11.s, x0, x1
    whilele p9.b, w8, w1
    whilele p3.b, x0, x5
    whilele p7.d, w9, w1
    whilele p3.d, x5, x1
    whilele p9.h, w6, w0
    whilele p12.h, x6, x3
    bl sum
    mov x0, #15
    bl seed
    whilele p4.s, wzr, w6
    whilele p10.s, x9, x7
    whilelo p9.b, w6, w7
    whilelo p1.b, x3, x4
    whilelo p10.d, w5, w4
    whilelo p9.d, x3, x6
    whilelo p2.h, w8, w9
    whilelo p4.h, x5, x7
    bl sum
    mov x0, #4
    bl seed
    whilelo p7.s, w0, w5
    whilelo p1.s, x4, x2
    whilels p12.b, w8, w3
    whilels p4.b, x0, x0
    whilels p10.d, w9, w1
    whilels p4.d, x1, x1
    whilels p11.h, w3, w0
    whilels p1.h, x8, x8
    bl sum
    mov x0, #9
    bl seed
    whilels p14.s, w2, w0
    whilels p6.s, x6, x9
    whilelt p5.b, w0, w9
    whilelt p7.b, x7, x7
    whilelt p3.d, w1, w4
    whilelt p7.d, x8, x6
    whilelt p14.h, w6, w7
    whilelt p11.h, x1, x0
    bl sum
    mov x0, #14
    bl seed
    whilelt p8.s, w3, wzr
    whilelt p15.s, x3, x5
    whilerw p15.b, x6, x9
    whilerw p8.d, x0, x1
    whilerw p1.h, x9, x5
    whilerw p3.s, x4, x7
    whilewr p9.b, x5, x1
    whilewr p15.d, x0, x9
    bl sum
    bl print
    mov x0, #3
    bl seed
    whilewr p8.h, x0, x3
    whilewr p9.s, x0, x9
    xar z23.b, z23.b, z18.b, #6
    xar z19.d, z19.d, z6.d, #58
    xar z12.h, z12.h, z13.h, #10
    xar z20.s, z20.s, z2.s, #25
    zip1 p1.b, p10.b, p0.b
    zip1 p14.d, p3.d, p12.d
    bl sum
    mov x0, #8
    bl seed
    zip1 p2.h, p8.h, p1.h
    zip1 p9.s, p7.s, p8.s
    zip1 z10.b, z5.b, z18.b
    zip1 z25.d, z4.d, z16.d
    zip1 z17.h, z30.h, z4.h
    zip1 z31.s, z25.s, z14.s
    zip2 p15.b, p9.b, p6.b
    zip2 p12.d, p13.d, p4.d
    bl sum
    mov x0, #13
    bl seed
    zip2 p8.h, p9.h, p4.h
    zip2 p5.s, p12.s, p1.s
    zip2 z3.b, z19.b, z15.b
    zip2 z31.d, z12.d, z13.d
    zip2 z26.h, z6.h, z14.h
    zip2 z11.s, z31.s, z8.s
    bl sum
    bl print
    mov x0, #0
    mov x8, #93
    svc #0

// Fills the registers from `data`, from its x0-th vector on.
seed:
    ldr x16, =data
    add x16, x16, x0, lsl #4
    ldr x17, =flags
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
    ldr z28, [x16, #28, mul vl]
    ldr z29, [x16, #29, mul vl]
    ldr z30, [x16, #30, mul vl]
    ldr z31, [x16, #31, mul vl]
    setffr
    ldp x0, x1, [x16]
    ldp x2, x3, [x16, #40]
    ldp x4, x5, [x16, #96]
    ldp x6, x7, [x16, #240]
    ldp x8, x9, [x16, #368]
    msr nzcv, x9
    ret

// Adds every register, and the memory a store may change, to the checksum in x27.
sum:
    mrs x20, nzcv
    ldr x16, =saved
    stp x0, x1, [x16], #16
    stp x2, x3, [x16], #16
    stp x4, x5, [x16], #16
    stp x6, x7, [x16], #16
    stp x8, x9, [x16], #16
    stp x20, xzr, [x16], #16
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
    str z28, [x16, #28, mul vl]
    str z29, [x16, #29, mul vl]
    str z30, [x16, #30, mul vl]
    str z31, [x16, #31, mul vl]
    add x16, x16, #512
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
    rdffr p0.b
    str p0, [x16, #16, mul vl]
    ldr x16, =saved
    ldr x17, =saved + 656
2:  ldr x18, [x16], #8
    crc32x w27, w27, x18
    cmp x16, x17
    b.ne 2b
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
    .balign 16
data:
    .quad 0x8b06c17bc8ac1ba7, 0x8000000000000000, 0xb3097038a7110b0e, 0x7f80ff0100027fff
    .quad 0x8000000000000000, 0x1a2846ff2b2023b5, 0xa5b5c8562f3e3319, 0xeb7249b28d17219c
    .quad 0xd4d62887d67b6abc, 0x7f80ff0100027fff, 0x7f80ff0100027fff, 0x2850c557bb131b3d
    .quad 0x7f80ff0100027fff, 0xd9c578dd0a39b5c8, 0x8000000000000000, 0x24a646156ce9eb66
    .quad 0x6bd44acdb5f5842d, 0xaa85cd6102409484, 0x7f80ff0100027fff, 0x7f80ff0100027fff
    .quad 0x8000000000000000, 0x8000000000000000, 0xb90759c50f5cb6a8, 0x6bcffbab9235466a
    .quad 0xdd81d9874c9fb3c7, 0x720a1d1a23d3955, 0x8000000000000000, 0x8000000000000000
    .quad 0x6576be3970fd7c45, 0xf7f19a782e355b29, 0x40e4b12ed65aa975, 0x8000000000000000
    .quad 0x8000000000000000, 0x96a50b7fe8c4d036, 0x8000000000000000, 0x8000000000000000
    .quad 0xaf9b278bd488b0a4, 0xf5c4be06f7cc4516, 0x9e68b09dc6b2ada6, 0x3e240e90aaf5a00
    .quad 0x4cc8365075af45a8, 0x1d5db2bf901e1930, 0x5df28ee12b026166, 0x8000000000000000
    .quad 0x8000000000000000, 0x8000000000000000, 0x3e112fe6acdb1397, 0x8000000000000000
    .quad 0x1d1353f7709bdda6, 0xee5c89918de31460, 0x8000000000000000, 0xc2edf8a6b0845f2f
    .quad 0x6568c8203887155, 0x8074514c7cb73161, 0x8000000000000000, 0x7f80ff0100027fff
    .quad 0x3aad711f64b6eaaa, 0x376060af873c0308, 0xd1b5c55f2b734818, 0x634c305d77e96a0d
    .quad 0x9443efe955e3aa7e, 0x3fad6bbb054049b7, 0x7f80ff0100027fff, 0x8000000000000000
    .quad 0x8734bd6d92d2a63c, 0xc55a8a05e7136353, 0x195793c8a276ac02, 0xcb99c882cb04ce6d
    .quad 0x576c90f9c369bc5f, 0x8000000000000000, 0x5653cf0db44817f2, 0x7b415e88c85633ae
    .quad 0x596787a8ff2359a8, 0x7f80ff0100027fff, 0x8000000000000000, 0x8000000000000000
    .quad 0xf73fd3aaeffb62c3, 0x8000000000000000, 0x7f80ff0100027fff, 0x7c093a7dd6ada4f9
flags:
    .hword 0xffff, 0x5a5a, 0x1111, 0x0101, 0x00ff, 0xa3c5, 0x7777, 0xffff
    .hword 0x1010, 0x0f0f, 0x8000, 0x0001, 0x3b6d, 0xffff, 0x0000, 0xc3a5
    .bss
    .balign 16
saved: .skip 1024

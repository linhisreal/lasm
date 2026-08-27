# exit: 0
    .arch armv9-a+sme+sme-f64f64+sme-i16i64+sve2-aes+sve2-sm4+sve2-sha3+sve2-bitperm+f64mm+f32mm+bf16+i8mm+fp16
    .text
    .global _start
_start:
    mov x0, #0
    bl seed
    bfcvt z10.h, p6/m, z30.s
    bfcvtnt z6.h, p1/m, z19.s
    bfdot z27.s, z27.h, z25.h
    bfdot z18.s, z20.h, z3.h[1]
    bfmlalb z12.s, z14.h, z6.h
    bfmlalb z11.s, z5.h, z2.h[0]
    bfmlalt z1.s, z11.h, z18.h
    bfmlalt z20.s, z25.h, z7.h[5]
    bl sum
    mov x0, #5
    bl seed
    bfmmla z18.s, z21.h, z11.h
    fabd z12.d, p1/m, z12.d, z4.d
    fabd z12.h, p4/m, z12.h, z21.h
    fabd z20.s, p0/m, z20.s, z5.s
    fabs z24.d, p5/m, z17.d
    fabs z3.h, p0/m, z3.h
    fabs z15.s, p0/m, z21.s
    facge p1.d, p0/z, z31.d, z4.d
    bl sum
    mov x0, #10
    bl seed
    facge p2.h, p6/z, z24.h, z30.h
    facge p0.s, p3/z, z15.s, z0.s
    facgt p11.d, p0/z, z4.d, z0.d
    facgt p6.h, p7/z, z5.h, z14.h
    facgt p14.s, p4/z, z17.s, z25.s
    fadd z24.d, p5/m, z24.d, #0.5
    fadd z20.d, p1/m, z20.d, z27.d
    fadd z18.d, z21.d, z11.d
    bl sum
    mov x0, #15
    bl seed
    fadd z7.h, p4/m, z7.h, #0.5
    fadd z11.h, p5/m, z11.h, z12.h
    fadd z26.h, z17.h, z19.h
    fadd z6.s, p7/m, z6.s, #0.5
    fadd z9.s, p1/m, z9.s, z7.s
    fadd z27.s, z24.s, z19.s
    fadda d14, p1, d14, z1.d
    fadda h15, p5, h15, z6.h
    bl sum
    mov x0, #4
    bl seed
    fadda s0, p0, s0, z26.s
    faddp z11.d, p4/m, z11.d, z23.d
    faddp z28.h, p0/m, z28.h, z23.h
    faddp z11.s, p1/m, z11.s, z20.s
    faddv d15, p5, z15.d
    faddv h9, p3, z4.h
    faddv s21, p0, z7.s
    fcadd z0.d, p2/m, z0.d, z2.d, #270
    bl sum
    bl print
    mov x0, #9
    bl seed
    fcadd z22.h, p4/m, z22.h, z16.h, #270
    fcadd z5.s, p4/m, z5.s, z8.s, #90
    fcmeq p15.d, p0/z, z15.d, #0.0
    fcmeq p7.d, p4/z, z11.d, z0.d
    fcmeq p8.h, p3/z, z30.h, #0.0
    fcmeq p1.h, p4/z, z23.h, z30.h
    fcmeq p12.s, p0/z, z1.s, #0.0
    fcmeq p11.s, p7/z, z1.s, z16.s
    bl sum
    mov x0, #14
    bl seed
    fcmge p13.d, p2/z, z13.d, #0.0
    fcmge p8.d, p7/z, z30.d, z31.d
    fcmge p0.h, p3/z, z21.h, #0.0
    fcmge p13.h, p0/z, z1.h, z12.h
    fcmge p4.s, p6/z, z31.s, #0.0
    fcmge p1.s, p0/z, z16.s, z3.s
    fcmgt p2.d, p5/z, z10.d, #0.0
    fcmgt p5.d, p7/z, z27.d, z13.d
    bl sum
    mov x0, #3
    bl seed
    fcmgt p9.h, p7/z, z6.h, #0.0
    fcmgt p1.h, p2/z, z1.h, z0.h
    fcmgt p5.s, p6/z, z26.s, #0.0
    fcmgt p7.s, p0/z, z19.s, z16.s
    fcmla z12.d, p4/m, z24.d, z11.d, #270
    fcmla z1.h, p7/m, z18.h, z5.h, #270
    fcmla z29.h, z9.h, z7.h[3], #180
    fcmla z13.s, p5/m, z13.s, z16.s, #0
    bl sum
    mov x0, #8
    bl seed
    fcmla z19.s, z8.s, z0.s[1], #90
    fcmle p2.d, p5/z, z15.d, #0.0
    fcmle p4.h, p0/z, z8.h, #0.0
    fcmle p11.s, p7/z, z8.s, #0.0
    fcmlt p6.d, p6/z, z10.d, #0.0
    fcmlt p8.h, p4/z, z8.h, #0.0
    fcmlt p6.s, p6/z, z3.s, #0.0
    fcmne p12.d, p7/z, z8.d, #0.0
    bl sum
    mov x0, #13
    bl seed
    fcmne p3.d, p1/z, z4.d, z29.d
    fcmne p15.h, p5/z, z6.h, #0.0
    fcmne p13.h, p6/z, z22.h, z6.h
    fcmne p9.s, p1/z, z15.s, #0.0
    fcmne p10.s, p7/z, z2.s, z3.s
    fcmuo p1.d, p1/z, z26.d, z8.d
    fcmuo p10.h, p0/z, z0.h, z27.h
    fcmuo p0.s, p5/z, z12.s, z16.s
    bl sum
    bl print
    mov x0, #2
    bl seed
    fcvt z3.d, p4/m, z20.h
    fcvt z12.d, p0/m, z17.s
    fcvt z22.h, p6/m, z20.d
    fcvt z24.h, p6/m, z3.s
    fcvt z23.s, p1/m, z24.d
    fcvt z2.s, p5/m, z0.h
    fcvtlt z20.d, p1/m, z13.s
    fcvtlt z14.s, p5/m, z15.h
    bl sum
    mov x0, #7
    bl seed
    fcvtnt z3.h, p5/m, z6.s
    fcvtnt z17.s, p7/m, z30.d
    fcvtx z8.s, p3/m, z25.d
    fcvtxnt z18.s, p0/m, z17.d
    fcvtzs z1.d, p3/m, z4.d
    fcvtzs z31.d, p7/m, z12.h
    fcvtzs z8.d, p3/m, z19.s
    fcvtzs z23.h, p6/m, z17.h
    bl sum
    mov x0, #12
    bl seed
    fcvtzs z27.s, p6/m, z19.d
    fcvtzs z28.s, p5/m, z7.h
    fcvtzs z24.s, p3/m, z6.s
    fcvtzu z30.d, p4/m, z6.d
    fcvtzu z21.d, p0/m, z30.h
    fcvtzu z9.d, p2/m, z22.s
    fcvtzu z24.h, p5/m, z24.h
    fcvtzu z25.s, p2/m, z3.d
    bl sum
    mov x0, #1
    bl seed
    fcvtzu z4.s, p3/m, z25.h
    fcvtzu z8.s, p7/m, z20.s
    fdiv z3.d, p1/m, z3.d, z17.d
    fdiv z2.h, p4/m, z2.h, z12.h
    fdiv z10.s, p7/m, z10.s, z10.s
    fdivr z16.d, p5/m, z16.d, z9.d
    fdivr z24.h, p2/m, z24.h, z8.h
    fdivr z26.s, p4/m, z26.s, z24.s
    bl sum
    mov x0, #6
    bl seed
    fexpa z31.d, z5.d
    fexpa z16.h, z16.h
    fexpa z31.s, z14.s
    flogb z21.d, p0/m, z16.d
    flogb z30.h, p5/m, z28.h
    flogb z0.s, p5/m, z24.s
    fmad z3.d, p6/m, z30.d, z2.d
    fmad z25.h, p1/m, z6.h, z23.h
    bl sum
    bl print
    mov x0, #11
    bl seed
    fmad z11.s, p1/m, z7.s, z1.s
    fmax z10.d, p3/m, z10.d, #0.0
    fmax z5.d, p6/m, z5.d, z7.d
    fmax z11.h, p1/m, z11.h, #0.0
    fmax z5.h, p4/m, z5.h, z30.h
    fmax z31.s, p5/m, z31.s, #1.0
    fmax z28.s, p6/m, z28.s, z0.s
    fmaxnm z1.d, p4/m, z1.d, #1.0
    bl sum
    mov x0, #0
    bl seed
    fmaxnm z13.d, p1/m, z13.d, z15.d
    fmaxnm z0.h, p1/m, z0.h, #0.0
    fmaxnm z10.h, p0/m, z10.h, z3.h
    fmaxnm z6.s, p1/m, z6.s, #1.0
    fmaxnm z13.s, p4/m, z13.s, z18.s
    fmaxnmp z29.d, p7/m, z29.d, z29.d
    fmaxnmp z7.h, p2/m, z7.h, z10.h
    fmaxnmp z15.s, p5/m, z15.s, z30.s
    bl sum
    mov x0, #5
    bl seed
    fmaxnmv d10, p4, z8.d
    fmaxnmv h22, p4, z12.h
    fmaxnmv s5, p2, z26.s
    fmaxp z9.d, p0/m, z9.d, z2.d
    fmaxp z13.h, p0/m, z13.h, z11.h
    fmaxp z5.s, p0/m, z5.s, z2.s
    fmaxv d3, p2, z11.d
    fmaxv h30, p2, z0.h
    bl sum
    mov x0, #10
    bl seed
    fmaxv s3, p4, z10.s
    fmin z6.d, p7/m, z6.d, #1.0
    fmin z10.d, p3/m, z10.d, z0.d
    fmin z24.h, p7/m, z24.h, #0.0
    fmin z5.h, p7/m, z5.h, z24.h
    fmin z24.s, p6/m, z24.s, #0.0
    fmin z12.s, p4/m, z12.s, z13.s
    fminnm z9.d, p4/m, z9.d, #1.0
    bl sum
    mov x0, #15
    bl seed
    fminnm z29.d, p2/m, z29.d, z24.d
    fminnm z13.h, p7/m, z13.h, #1.0
    fminnm z10.h, p4/m, z10.h, z3.h
    fminnm z7.s, p7/m, z7.s, #1.0
    fminnm z1.s, p4/m, z1.s, z23.s
    fminnmp z3.d, p4/m, z3.d, z17.d
    fminnmp z12.h, p4/m, z12.h, z7.h
    fminnmp z19.s, p7/m, z19.s, z16.s
    bl sum
    bl print
    mov x0, #4
    bl seed
    fminnmv d6, p4, z6.d
    fminnmv h27, p6, z20.h
    fminnmv s9, p6, z24.s
    fminp z7.d, p5/m, z7.d, z26.d
    fminp z26.h, p6/m, z26.h, z8.h
    fminp z16.s, p7/m, z16.s, z11.s
    fminv d22, p7, z12.d
    fminv h15, p1, z3.h
    bl sum
    mov x0, #9
    bl seed
    fminv s17, p3, z27.s
    fmla z0.d, p0/m, z26.d, z25.d
    fmla z1.d, z21.d, z6.d[0]
    fmla z18.h, p7/m, z19.h, z19.h
    fmla z11.h, z23.h, z6.h[6]
    fmla z1.s, p3/m, z0.s, z9.s
    fmla z30.s, z1.s, z1.s[3]
    fmlalb z0.s, z20.h, z27.h
    bl sum
    mov x0, #14
    bl seed
    fmlalb z22.s, z5.h, z5.h[6]
    fmlalt z4.s, z17.h, z24.h
    fmlalt z13.s, z0.h, z2.h[3]
    fmls z16.d, p3/m, z24.d, z9.d
    fmls z18.d, z12.d, z0.d[1]
    fmls z7.h, p6/m, z9.h, z6.h
    fmls z2.h, z30.h, z0.h[6]
    fmls z24.s, p3/m, z15.s, z21.s
    bl sum
    mov x0, #3
    bl seed
    fmls z19.s, z29.s, z4.s[3]
    fmlslb z14.s, z12.h, z29.h
    fmlslb z20.s, z3.h, z6.h[6]
    fmlslt z23.s, z17.h, z20.h
    fmlslt z21.s, z18.h, z7.h[4]
    fmmla z5.s, z25.s, z1.s
    fmov z20.d, #-6.875000000000000000e-01
    fmov z14.d, p11/m, #-6.875000000000000000e-01
    bl sum
    mov x0, #8
    bl seed
    fmov z7.h, #1.125000000000000000e+00
    fmov z1.h, p7/m, #7.812500000000000000e-01
    fmov z26.s, #-1.875000000000000000e-01
    fmov z28.s, p1/m, #5.937500000000000000e-01
    fmsb z15.d, p2/m, z24.d, z5.d
    fmsb z10.h, p1/m, z16.h, z12.h
    fmsb z16.s, p2/m, z8.s, z27.s
    fmul z22.d, p7/m, z22.d, #2.0
    bl sum
    bl print
    mov x0, #13
    bl seed
    fmul z24.d, p4/m, z24.d, z31.d
    fmul z13.d, z30.d, z22.d
    fmul z30.d, z25.d, z7.d[0]
    fmul z12.h, p0/m, z12.h, #2.0
    fmul z4.h, p7/m, z4.h, z8.h
    fmul z18.h, z24.h, z3.h
    fmul z12.h, z2.h, z3.h[4]
    fmul z8.s, p7/m, z8.s, #0.5
    bl sum
    mov x0, #2
    bl seed
    fmul z4.s, p7/m, z4.s, z22.s
    fmul z4.s, z17.s, z29.s
    fmul z13.s, z23.s, z5.s[0]
    fmulx z24.d, p6/m, z24.d, z20.d
    fmulx z21.h, p3/m, z21.h, z2.h
    fmulx z25.s, p0/m, z25.s, z12.s
    fneg z7.d, p0/m, z25.d
    fneg z6.h, p5/m, z31.h
    bl sum
    mov x0, #7
    bl seed
    fneg z5.s, p1/m, z7.s
    fnmad z27.d, p7/m, z14.d, z11.d
    fnmad z19.h, p4/m, z22.h, z5.h
    fnmad z26.s, p6/m, z1.s, z11.s
    fnmla z18.d, p0/m, z8.d, z13.d
    fnmla z5.h, p4/m, z31.h, z19.h
    fnmla z28.s, p1/m, z13.s, z1.s
    fnmls z25.d, p1/m, z27.d, z17.d
    bl sum
    mov x0, #12
    bl seed
    fnmls z17.h, p7/m, z24.h, z31.h
    fnmls z13.s, p0/m, z29.s, z16.s
    fnmsb z31.d, p3/m, z21.d, z1.d
    fnmsb z1.h, p4/m, z31.h, z2.h
    fnmsb z16.s, p6/m, z3.s, z24.s
    frecpe z29.d, z27.d
    frecpe z3.h, z10.h
    frecpe z7.s, z15.s
    bl sum
    mov x0, #1
    bl seed
    frecps z1.d, z27.d, z15.d
    frecps z8.h, z25.h, z9.h
    frecps z9.s, z31.s, z11.s
    frecpx z26.d, p3/m, z24.d
    frecpx z6.h, p4/m, z18.h
    frecpx z18.s, p5/m, z24.s
    frinta z26.d, p1/m, z23.d
    frinta z4.h, p0/m, z25.h
    bl sum
    bl print
    mov x0, #6
    bl seed
    frinta z14.s, p2/m, z29.s
    frinti z7.d, p3/m, z16.d
    frinti z7.h, p2/m, z27.h
    frinti z3.s, p1/m, z29.s
    frintm z26.d, p6/m, z0.d
    frintm z24.h, p7/m, z9.h
    frintm z4.s, p6/m, z19.s
    frintn z5.d, p2/m, z14.d
    bl sum
    mov x0, #11
    bl seed
    frintn z2.h, p4/m, z22.h
    frintn z18.s, p4/m, z22.s
    frintp z14.d, p2/m, z4.d
    frintp z27.h, p0/m, z9.h
    frintp z22.s, p7/m, z1.s
    frintx z8.d, p0/m, z18.d
    frintx z3.h, p2/m, z17.h
    frintx z3.s, p6/m, z16.s
    bl sum
    mov x0, #0
    bl seed
    frintz z27.d, p3/m, z9.d
    frintz z17.h, p3/m, z4.h
    frintz z30.s, p1/m, z30.s
    frsqrte z14.d, z11.d
    frsqrte z20.h, z15.h
    frsqrte z8.s, z11.s
    frsqrts z0.d, z0.d, z18.d
    frsqrts z23.h, z9.h, z13.h
    bl sum
    mov x0, #5
    bl seed
    frsqrts z2.s, z18.s, z2.s
    fscale z12.d, p1/m, z12.d, z3.d
    fscale z20.h, p7/m, z20.h, z0.h
    fscale z22.s, p1/m, z22.s, z22.s
    fsqrt z7.d, p6/m, z16.d
    fsqrt z26.h, p1/m, z30.h
    fsqrt z0.s, p7/m, z29.s
    fsub z28.d, p7/m, z28.d, #1.0
    bl sum
    mov x0, #10
    bl seed
    fsub z9.d, p0/m, z9.d, z1.d
    fsub z13.d, z4.d, z13.d
    fsub z29.h, p6/m, z29.h, #1.0
    fsub z22.h, p1/m, z22.h, z18.h
    fsub z16.h, z8.h, z14.h
    fsub z22.s, p0/m, z22.s, #1.0
    fsub z27.s, p4/m, z27.s, z4.s
    fsub z7.s, z26.s, z12.s
    bl sum
    bl print
    mov x0, #15
    bl seed
    fsubr z29.d, p7/m, z29.d, #0.5
    fsubr z18.d, p5/m, z18.d, z9.d
    fsubr z3.h, p2/m, z3.h, #1.0
    fsubr z31.h, p3/m, z31.h, z10.h
    fsubr z14.s, p3/m, z14.s, #1.0
    fsubr z27.s, p2/m, z27.s, z18.s
    ftmad z0.d, z0.d, z13.d, #5
    ftmad z26.h, z26.h, z9.h, #3
    bl sum
    mov x0, #4
    bl seed
    ftmad z18.s, z18.s, z10.s, #1
    ftsmul z21.d, z27.d, z6.d
    ftsmul z8.h, z13.h, z0.h
    ftsmul z21.s, z12.s, z16.s
    ftssel z3.d, z29.d, z14.d
    ftssel z26.h, z18.h, z12.h
    ftssel z15.s, z28.s, z27.s
    scvtf z30.d, p2/m, z14.d
    bl sum
    mov x0, #9
    bl seed
    scvtf z22.d, p5/m, z4.s
    scvtf z7.h, p5/m, z26.d
    scvtf z13.h, p4/m, z6.h
    scvtf z28.h, p7/m, z12.s
    scvtf z26.s, p3/m, z26.d
    scvtf z28.s, p4/m, z28.s
    ucvtf z3.d, p5/m, z1.d
    ucvtf z5.d, p2/m, z18.s
    bl sum
    mov x0, #14
    bl seed
    ucvtf z9.h, p5/m, z15.d
    ucvtf z10.h, p3/m, z17.h
    ucvtf z16.h, p4/m, z18.s
    ucvtf z2.s, p2/m, z0.d
    ucvtf z6.s, p7/m, z22.s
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
    msr fpsr, xzr
    ret

// Adds every register, and the memory a store may change, to the checksum in x27.
sum:
    mrs x20, nzcv
    mrs x21, fpsr
    ldr x16, =saved
    stp x0, x1, [x16], #16
    stp x2, x3, [x16], #16
    stp x4, x5, [x16], #16
    stp x6, x7, [x16], #16
    stp x8, x9, [x16], #16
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
    .quad 0x42e6be0044a7472f, 0xbfc00000bfc00000, 0x0, 0xbf3bbe00456897c2
    .quad 0x407215f7bfc00000, 0x0, 0x3c001d64be001481, 0x0
    .quad 0x40028ffe661b6580, 0x3c00be0059f754de, 0x8000000000000000, 0x3ff0000000000000
    .quad 0xbe001d4fe2bd6242, 0x3f80000044433fd4, 0x3ff0000000000000, 0xc84820775fdf1f32
    .quad 0xbae0ea5c40977772, 0x400f27c55523e100, 0xe156441d2d825b2a, 0x3a5403c5
    .quad 0xc087c67bcb630153, 0x13ff4811be00c416, 0x3f8000003f800000, 0x100000001
    .quad 0x9b32a0c7c06e1bef, 0xbfc000003f800000, 0x3ff0000000000000, 0xbe000000be009cc9
    .quad 0xbfc00000, 0xbf4a04c2d2b8c1c3, 0x3c000000c0460000, 0xbfc00000c0819797
    .quad 0xc06df1186320cf9c, 0xa02f000057f0be00, 0x3f80000000000000, 0x3ff0000000000000
    .quad 0x3c003dc720e4be00, 0x3f800000bfc00000, 0x3ff0000000000000, 0xc507c21dbe00e2e6
    .quad 0xbfc00000ba6fb792, 0xbff7a34c9da13ad4, 0xbe00c5a6c661, 0xbbbfb05000000000
    .quad 0x0, 0xbe00608c3c001c3d, 0xc0fec16043cd06ce, 0x401b5af9f6a5b8e2
    .quad 0x34ade0fbbe008256, 0xbc1145a93f800000, 0xbff8000000000000, 0x8000000000000000
    .quad 0x4413d29c3f800000, 0x8000000000000000, 0x3dacd2a6468d0000, 0xc0335e3a
    .quad 0xc0171f4d2d035eda, 0x99223c00be005ef2, 0x44280b95c021edac, 0x0
    .quad 0x7e237c00fd000001, 0x3ab8946c, 0xbff8000000000000, 0x8000000000000000
    .quad 0xc4527e0b3f800000, 0xc0839e39330436ac, 0xbe003c0047a6, 0x3f80000043c3b32b
    .quad 0x3f809478b8971874, 0x1a5b00003c00, 0x3c05bb7fbfc00000, 0xbf613bcbc6c93ee6
    .quad 0x3c003ed51dfa47f3, 0xc0f02282c2990eb9, 0x3ff0000000000000, 0x3c00000000009dcf
    .quad 0x7f8000007fc00123, 0x3f55626421271e48, 0x9bf93c000000be00, 0xbd0adbf63b6768ac
flags:
    .hword 0xffff, 0x5a5a, 0x1111, 0x0101, 0x00ff, 0xa3c5, 0x7777, 0xffff
    .hword 0x1010, 0x0f0f, 0x8000, 0x0001, 0x3b6d, 0xffff, 0x0000, 0xc3a5
    .bss
    .balign 16
saved: .skip 1024

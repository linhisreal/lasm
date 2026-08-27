# exit: 0
    .arch armv9-a+sme+sme-f64f64+sme-i16i64+sve2-aes+sve2-sm4+sve2-sha3+sve2-bitperm+f64mm+f32mm+bf16+i8mm+fp16
    .text
    .global _start
_start:
    mov x0, #0
    bl seed
    ld1b {z25.b}, p5/z, [x10, #3, mul vl]
    ld1b {z20.b}, p1/z, [x10, x11]
    ld1b {z16.b}, p2/z, [x10]
    ld1b {z1.d}, p5/z, [x10, #3, mul vl]
    ld1b {z5.d}, p1/z, [x10, x11]
    ld1b {z13.d}, p2/z, [x10, z29.d, sxtw]
    ld1b {z15.d}, p1/z, [x10, z29.d, uxtw]
    ld1b {z27.d}, p1/z, [x10, z29.d]
    bl sum
    mov x0, #5
    bl seed
    ld1b {z3.d}, p1/z, [x10]
    ld1b {z0.d}, p2/z, [z31.d, #19]
    ld1b {z24.d}, p3/z, [z31.d]
    ld1b {z3.h}, p0/z, [x10, #-7, mul vl]
    ld1b {z1.h}, p1/z, [x10, x11]
    ld1b {z8.h}, p5/z, [x10]
    ld1b {z12.s}, p1/z, [x10, #7, mul vl]
    ld1b {z17.s}, p3/z, [x10, x11]
    bl sum
    mov x0, #10
    bl seed
    ld1b {z1.s}, p4/z, [x10, z28.s, sxtw]
    ld1b {z13.s}, p2/z, [x10, z28.s, uxtw]
    ld1b {z4.s}, p5/z, [x10]
    ld1b {z19.s}, p1/z, [z30.s, #4]
    ld1b {z0.s}, p3/z, [z30.s]
    ld1d {z7.d}, p7/z, [x10, #6, mul vl]
    ld1d {z6.d}, p1/z, [x10, x11, lsl #3]
    ld1d {z2.d}, p5/z, [x10, z29.d, lsl #3]
    bl sum
    mov x0, #15
    bl seed
    ld1d {z12.d}, p2/z, [x10, z29.d, sxtw #3]
    ld1d {z13.d}, p5/z, [x10, z29.d, sxtw]
    ld1d {z27.d}, p0/z, [x10, z29.d, uxtw #3]
    ld1d {z18.d}, p4/z, [x10, z29.d, uxtw]
    ld1d {z21.d}, p7/z, [x10, z29.d]
    ld1d {z0.d}, p5/z, [x10]
    ld1d {z13.d}, p0/z, [z31.d, #136]
    ld1d {z2.d}, p5/z, [z31.d]
    bl sum
    mov x0, #4
    bl seed
    ld1h {z6.d}, p2/z, [x10, #-7, mul vl]
    ld1h {z12.d}, p7/z, [x10, x11, lsl #1]
    ld1h {z2.d}, p5/z, [x10, z29.d, lsl #1]
    ld1h {z24.d}, p6/z, [x10, z29.d, sxtw #1]
    ld1h {z0.d}, p4/z, [x10, z29.d, sxtw]
    ld1h {z16.d}, p6/z, [x10, z29.d, uxtw #1]
    ld1h {z0.d}, p1/z, [x10, z29.d, uxtw]
    ld1h {z1.d}, p2/z, [x10, z29.d]
    bl sum
    bl print
    mov x0, #9
    bl seed
    ld1h {z3.d}, p0/z, [x10]
    ld1h {z15.d}, p7/z, [z31.d, #14]
    ld1h {z16.d}, p4/z, [z31.d]
    ld1h {z2.h}, p5/z, [x10, #3, mul vl]
    ld1h {z27.h}, p7/z, [x10, x11, lsl #1]
    ld1h {z8.h}, p5/z, [x10]
    ld1h {z27.s}, p5/z, [x10, #-5, mul vl]
    ld1h {z3.s}, p6/z, [x10, x11, lsl #1]
    bl sum
    mov x0, #14
    bl seed
    ld1h {z8.s}, p4/z, [x10, z28.s, sxtw #1]
    ld1h {z20.s}, p0/z, [x10, z28.s, sxtw]
    ld1h {z2.s}, p2/z, [x10, z28.s, uxtw #1]
    ld1h {z0.s}, p1/z, [x10, z28.s, uxtw]
    ld1h {z2.s}, p5/z, [x10]
    ld1h {z17.s}, p1/z, [z30.s, #60]
    ld1h {z5.s}, p7/z, [z30.s]
    ld1rb {z25.b}, p5/z, [x10, #34]
    bl sum
    mov x0, #3
    bl seed
    ld1rb {z1.b}, p6/z, [x10]
    ld1rb {z26.d}, p2/z, [x10, #9]
    ld1rb {z22.d}, p3/z, [x10]
    ld1rb {z0.h}, p5/z, [x10, #4]
    ld1rb {z25.h}, p0/z, [x10]
    ld1rb {z7.s}, p0/z, [x10, #59]
    ld1rb {z12.s}, p3/z, [x10]
    ld1rd {z3.d}, p7/z, [x10, #232]
    bl sum
    mov x0, #8
    bl seed
    ld1rd {z24.d}, p6/z, [x10]
    ld1rh {z22.d}, p7/z, [x10, #100]
    ld1rh {z22.d}, p2/z, [x10]
    ld1rh {z4.h}, p6/z, [x10, #30]
    ld1rh {z0.h}, p5/z, [x10]
    ld1rh {z2.s}, p6/z, [x10, #20]
    ld1rh {z21.s}, p4/z, [x10]
    ld1rqb {z22.b}, p7/z, [x10, #-32]
    bl sum
    mov x0, #13
    bl seed
    ld1rqb {z0.b}, p1/z, [x10, x11]
    ld1rqb {z3.b}, p2/z, [x10]
    ld1rqd {z25.d}, p5/z, [x10, #32]
    ld1rqd {z7.d}, p5/z, [x10, x11, lsl #3]
    ld1rqd {z2.d}, p5/z, [x10]
    ld1rqh {z1.h}, p0/z, [x10, #-16]
    ld1rqh {z13.h}, p5/z, [x10, x11, lsl #1]
    ld1rqh {z27.h}, p0/z, [x10]
    bl sum
    bl print
    mov x0, #2
    bl seed
    ld1rqw {z24.s}, p7/z, [x10, #-96]
    ld1rqw {z16.s}, p3/z, [x10, x11, lsl #2]
    ld1rqw {z3.s}, p7/z, [x10]
    ld1rsb {z26.d}, p1/z, [x10, #63]
    ld1rsb {z15.d}, p5/z, [x10]
    ld1rsb {z0.h}, p0/z, [x10, #28]
    ld1rsb {z3.h}, p0/z, [x10]
    ld1rsb {z2.s}, p4/z, [x10, #15]
    bl sum
    mov x0, #7
    bl seed
    ld1rsb {z25.s}, p1/z, [x10]
    ld1rsh {z22.d}, p6/z, [x10, #86]
    ld1rsh {z19.d}, p1/z, [x10]
    ld1rsh {z17.s}, p3/z, [x10, #98]
    ld1rsh {z3.s}, p2/z, [x10]
    ld1rsw {z15.d}, p1/z, [x10, #184]
    ld1rsw {z19.d}, p7/z, [x10]
    ld1rw {z2.d}, p5/z, [x10, #12]
    bl sum
    mov x0, #12
    bl seed
    ld1rw {z15.d}, p7/z, [x10]
    ld1rw {z27.s}, p7/z, [x10, #136]
    ld1rw {z12.s}, p0/z, [x10]
    ld1sb {z22.d}, p3/z, [x10, #-6, mul vl]
    ld1sb {z8.d}, p6/z, [x10, x11]
    ld1sb {z22.d}, p2/z, [x10, z29.d, sxtw]
    ld1sb {z26.d}, p5/z, [x10, z29.d, uxtw]
    ld1sb {z1.d}, p1/z, [x10, z29.d]
    bl sum
    mov x0, #1
    bl seed
    ld1sb {z25.d}, p2/z, [x10]
    ld1sb {z16.d}, p1/z, [z31.d, #21]
    ld1sb {z13.d}, p7/z, [z31.d]
    ld1sb {z24.h}, p7/z, [x10, #2, mul vl]
    ld1sb {z3.h}, p2/z, [x10, x11]
    ld1sb {z6.h}, p0/z, [x10]
    ld1sb {z13.s}, p2/z, [x10, #7, mul vl]
    ld1sb {z16.s}, p7/z, [x10, x11]
    bl sum
    mov x0, #6
    bl seed
    ld1sb {z27.s}, p2/z, [x10, z28.s, sxtw]
    ld1sb {z12.s}, p4/z, [x10, z28.s, uxtw]
    ld1sb {z18.s}, p3/z, [x10]
    ld1sb {z19.s}, p5/z, [z30.s, #8]
    ld1sb {z0.s}, p0/z, [z30.s]
    ld1sh {z23.d}, p0/z, [x10, #-4, mul vl]
    ld1sh {z26.d}, p3/z, [x10, x11, lsl #1]
    ld1sh {z3.d}, p0/z, [x10, z29.d, lsl #1]
    bl sum
    bl print
    mov x0, #11
    bl seed
    ld1sh {z13.d}, p4/z, [x10, z29.d, sxtw #1]
    ld1sh {z1.d}, p6/z, [x10, z29.d, sxtw]
    ld1sh {z18.d}, p6/z, [x10, z29.d, uxtw #1]
    ld1sh {z4.d}, p5/z, [x10, z29.d, uxtw]
    ld1sh {z14.d}, p2/z, [x10, z29.d]
    ld1sh {z23.d}, p0/z, [x10]
    ld1sh {z27.d}, p2/z, [z31.d, #62]
    ld1sh {z20.d}, p6/z, [z31.d]
    bl sum
    mov x0, #0
    bl seed
    ld1sh {z14.s}, p1/z, [x10, #4, mul vl]
    ld1sh {z21.s}, p0/z, [x10, x11, lsl #1]
    ld1sh {z0.s}, p5/z, [x10, z28.s, sxtw #1]
    ld1sh {z1.s}, p5/z, [x10, z28.s, sxtw]
    ld1sh {z19.s}, p6/z, [x10, z28.s, uxtw #1]
    ld1sh {z18.s}, p4/z, [x10, z28.s, uxtw]
    ld1sh {z19.s}, p3/z, [x10]
    ld1sh {z3.s}, p7/z, [z30.s, #34]
    bl sum
    mov x0, #5
    bl seed
    ld1sh {z27.s}, p1/z, [z30.s]
    ld1sw {z21.d}, p0/z, [x10, #4, mul vl]
    ld1sw {z3.d}, p4/z, [x10, x11, lsl #2]
    ld1sw {z0.d}, p0/z, [x10, z29.d, lsl #2]
    ld1sw {z18.d}, p0/z, [x10, z29.d, sxtw #2]
    ld1sw {z16.d}, p1/z, [x10, z29.d, sxtw]
    ld1sw {z2.d}, p2/z, [x10, z29.d, uxtw #2]
    ld1sw {z19.d}, p1/z, [x10, z29.d, uxtw]
    bl sum
    mov x0, #10
    bl seed
    ld1sw {z1.d}, p3/z, [x10, z29.d]
    ld1sw {z15.d}, p0/z, [x10]
    ld1sw {z24.d}, p4/z, [z31.d, #56]
    ld1sw {z18.d}, p5/z, [z31.d]
    ld1w {z5.d}, p6/z, [x10, #-7, mul vl]
    ld1w {z10.d}, p4/z, [x10, x11, lsl #2]
    ld1w {z4.d}, p5/z, [x10, z29.d, lsl #2]
    ld1w {z1.d}, p1/z, [x10, z29.d, sxtw #2]
    bl sum
    mov x0, #15
    bl seed
    ld1w {z0.d}, p2/z, [x10, z29.d, sxtw]
    ld1w {z19.d}, p4/z, [x10, z29.d, uxtw #2]
    ld1w {z17.d}, p6/z, [x10, z29.d, uxtw]
    ld1w {z27.d}, p4/z, [x10, z29.d]
    ld1w {z17.d}, p3/z, [x10]
    ld1w {z22.d}, p6/z, [z31.d, #84]
    ld1w {z0.d}, p1/z, [z31.d]
    ld1w {z3.s}, p6/z, [x10, #-1, mul vl]
    bl sum
    bl print
    mov x0, #4
    bl seed
    ld1w {z25.s}, p5/z, [x10, x11, lsl #2]
    ld1w {z15.s}, p7/z, [x10, z28.s, sxtw #2]
    ld1w {z11.s}, p7/z, [x10, z28.s, sxtw]
    ld1w {z11.s}, p7/z, [x10, z28.s, uxtw #2]
    ld1w {z24.s}, p4/z, [x10, z28.s, uxtw]
    ld1w {z9.s}, p4/z, [x10]
    ld1w {z23.s}, p0/z, [z30.s, #84]
    ld1w {z2.s}, p5/z, [z30.s]
    bl sum
    mov x0, #9
    bl seed
    ld2b {z4.b-z5.b}, p3/z, [x10, #6, mul vl]
    ld2b {z4.b-z5.b}, p0/z, [x10, x11]
    ld2b {z4.b-z5.b}, p6/z, [x10]
    ld2d {z4.d-z5.d}, p7/z, [x10, #14, mul vl]
    ld2d {z4.d-z5.d}, p1/z, [x10, x11, lsl #3]
    ld2d {z4.d-z5.d}, p6/z, [x10]
    ld2h {z4.h-z5.h}, p5/z, [x10, #2, mul vl]
    ld2h {z4.h-z5.h}, p2/z, [x10, x11, lsl #1]
    bl sum
    mov x0, #14
    bl seed
    ld2h {z4.h-z5.h}, p2/z, [x10]
    ld2w {z4.s-z5.s}, p4/z, [x10, #-14, mul vl]
    ld2w {z4.s-z5.s}, p5/z, [x10, x11, lsl #2]
    ld2w {z4.s-z5.s}, p1/z, [x10]
    ld3b {z4.b-z6.b}, p5/z, [x10, #18, mul vl]
    ld3b {z4.b-z6.b}, p3/z, [x10, x11]
    ld3b {z4.b-z6.b}, p4/z, [x10]
    ld3d {z4.d-z6.d}, p5/z, [x10, #-21, mul vl]
    bl sum
    mov x0, #3
    bl seed
    ld3d {z4.d-z6.d}, p7/z, [x10, x11, lsl #3]
    ld3d {z4.d-z6.d}, p0/z, [x10]
    ld3h {z4.h-z6.h}, p2/z, [x10, #-6, mul vl]
    ld3h {z4.h-z6.h}, p0/z, [x10, x11, lsl #1]
    ld3h {z4.h-z6.h}, p2/z, [x10]
    ld3w {z4.s-z6.s}, p1/z, [x10, #-18, mul vl]
    ld3w {z4.s-z6.s}, p7/z, [x10, x11, lsl #2]
    ld3w {z4.s-z6.s}, p6/z, [x10]
    bl sum
    mov x0, #8
    bl seed
    ld4b {z4.b-z7.b}, p7/z, [x10, #16, mul vl]
    ld4b {z4.b-z7.b}, p0/z, [x10, x11]
    ld4b {z4.b-z7.b}, p7/z, [x10]
    ld4d {z4.d-z7.d}, p3/z, [x10, #16, mul vl]
    ld4d {z4.d-z7.d}, p2/z, [x10, x11, lsl #3]
    ld4d {z4.d-z7.d}, p4/z, [x10]
    ld4h {z4.h-z7.h}, p4/z, [x10, #-16, mul vl]
    ld4h {z4.h-z7.h}, p7/z, [x10, x11, lsl #1]
    bl sum
    bl print
    mov x0, #13
    bl seed
    ld4h {z4.h-z7.h}, p6/z, [x10]
    ld4w {z4.s-z7.s}, p6/z, [x10, #-16, mul vl]
    ld4w {z4.s-z7.s}, p0/z, [x10, x11, lsl #2]
    ld4w {z4.s-z7.s}, p4/z, [x10]
    ldff1b {z3.b}, p7/z, [x10, x11]
    ldff1b {z3.d}, p7/z, [x10, x11]
    ldff1b {z8.d}, p7/z, [x10, z29.d, sxtw]
    ldff1b {z9.d}, p7/z, [x10, z29.d, uxtw]
    bl sum
    mov x0, #2
    bl seed
    ldff1b {z0.d}, p7/z, [x10, z29.d]
    ldff1b {z15.d}, p7/z, [z31.d, #22]
    ldff1b {z12.d}, p7/z, [z31.d]
    ldff1b {z12.h}, p7/z, [x10, x11]
    ldff1b {z10.s}, p7/z, [x10, x11]
    ldff1b {z2.s}, p7/z, [x10, z28.s, sxtw]
    ldff1b {z16.s}, p7/z, [x10, z28.s, uxtw]
    ldff1b {z26.s}, p7/z, [z30.s, #14]
    bl sum
    mov x0, #7
    bl seed
    ldff1b {z17.s}, p7/z, [z30.s]
    ldff1d {z1.d}, p7/z, [x10, x11, lsl #3]
    ldff1d {z7.d}, p7/z, [x10, z29.d, lsl #3]
    ldff1d {z26.d}, p7/z, [x10, z29.d, sxtw #3]
    ldff1d {z24.d}, p7/z, [x10, z29.d, sxtw]
    ldff1d {z16.d}, p7/z, [x10, z29.d, uxtw #3]
    ldff1d {z22.d}, p7/z, [x10, z29.d, uxtw]
    ldff1d {z18.d}, p7/z, [x10, z29.d]
    bl sum
    mov x0, #12
    bl seed
    ldff1d {z17.d}, p7/z, [z31.d, #192]
    ldff1d {z0.d}, p7/z, [z31.d]
    ldff1h {z14.d}, p7/z, [x10, x11, lsl #1]
    ldff1h {z24.d}, p7/z, [x10, z29.d, lsl #1]
    ldff1h {z11.d}, p7/z, [x10, z29.d, sxtw #1]
    ldff1h {z12.d}, p7/z, [x10, z29.d, sxtw]
    ldff1h {z22.d}, p7/z, [x10, z29.d, uxtw #1]
    ldff1h {z1.d}, p7/z, [x10, z29.d, uxtw]
    bl sum
    mov x0, #1
    bl seed
    ldff1h {z3.d}, p7/z, [x10, z29.d]
    ldff1h {z2.d}, p7/z, [z31.d, #10]
    ldff1h {z15.d}, p7/z, [z31.d]
    ldff1h {z22.h}, p7/z, [x10, x11, lsl #1]
    ldff1h {z18.s}, p7/z, [x10, x11, lsl #1]
    ldff1h {z19.s}, p7/z, [x10, z28.s, sxtw #1]
    ldff1h {z18.s}, p7/z, [x10, z28.s, sxtw]
    ldff1h {z10.s}, p7/z, [x10, z28.s, uxtw #1]
    bl sum
    bl print
    mov x0, #6
    bl seed
    ldff1h {z22.s}, p7/z, [x10, z28.s, uxtw]
    ldff1h {z20.s}, p7/z, [z30.s, #50]
    ldff1h {z10.s}, p7/z, [z30.s]
    ldff1sb {z27.d}, p7/z, [x10, x11]
    ldff1sb {z0.d}, p7/z, [x10, z29.d, sxtw]
    ldff1sb {z17.d}, p7/z, [x10, z29.d, uxtw]
    ldff1sb {z5.d}, p7/z, [x10, z29.d]
    ldff1sb {z6.d}, p7/z, [z31.d, #8]
    bl sum
    mov x0, #11
    bl seed
    ldff1sb {z14.d}, p7/z, [z31.d]
    ldff1sb {z0.h}, p7/z, [x10, x11]
    ldff1sb {z1.s}, p7/z, [x10, x11]
    ldff1sb {z1.s}, p7/z, [x10, z28.s, sxtw]
    ldff1sb {z18.s}, p7/z, [x10, z28.s, uxtw]
    ldff1sb {z11.s}, p7/z, [z30.s, #4]
    ldff1sb {z27.s}, p7/z, [z30.s]
    ldff1sh {z9.d}, p7/z, [x10, xzr, lsl #1]
    bl sum
    mov x0, #0
    bl seed
    ldff1sh {z7.d}, p7/z, [x10, z29.d, lsl #1]
    ldff1sh {z12.d}, p7/z, [x10, z29.d, sxtw #1]
    ldff1sh {z18.d}, p7/z, [x10, z29.d, sxtw]
    ldff1sh {z19.d}, p7/z, [x10, z29.d, uxtw #1]
    ldff1sh {z21.d}, p7/z, [x10, z29.d, uxtw]
    ldff1sh {z1.d}, p7/z, [x10, z29.d]
    ldff1sh {z16.d}, p7/z, [z31.d, #34]
    ldff1sh {z0.d}, p7/z, [z31.d]
    bl sum
    mov x0, #5
    bl seed
    ldff1sh {z19.s}, p7/z, [x10, x11, lsl #1]
    ldff1sh {z24.s}, p7/z, [x10, z28.s, sxtw #1]
    ldff1sh {z9.s}, p7/z, [x10, z28.s, sxtw]
    ldff1sh {z0.s}, p7/z, [x10, z28.s, uxtw #1]
    ldff1sh {z12.s}, p7/z, [x10, z28.s, uxtw]
    ldff1sh {z10.s}, p7/z, [z30.s, #46]
    ldff1sh {z15.s}, p7/z, [z30.s]
    ldff1sw {z8.d}, p7/z, [x10, x11, lsl #2]
    bl sum
    mov x0, #10
    bl seed
    ldff1sw {z4.d}, p7/z, [x10, z29.d, lsl #2]
    ldff1sw {z23.d}, p7/z, [x10, z29.d, sxtw #2]
    ldff1sw {z8.d}, p7/z, [x10, z29.d, sxtw]
    ldff1sw {z19.d}, p7/z, [x10, z29.d, uxtw #2]
    ldff1sw {z26.d}, p7/z, [x10, z29.d, uxtw]
    ldff1sw {z15.d}, p7/z, [x10, z29.d]
    ldff1sw {z18.d}, p7/z, [z31.d, #12]
    ldff1sw {z27.d}, p7/z, [z31.d]
    bl sum
    bl print
    mov x0, #15
    bl seed
    ldff1w {z16.d}, p7/z, [x10, x11, lsl #2]
    ldff1w {z0.d}, p7/z, [x10, z29.d, lsl #2]
    ldff1w {z2.d}, p7/z, [x10, z29.d, sxtw #2]
    ldff1w {z15.d}, p7/z, [x10, z29.d, sxtw]
    ldff1w {z7.d}, p7/z, [x10, z29.d, uxtw #2]
    ldff1w {z10.d}, p7/z, [x10, z29.d, uxtw]
    ldff1w {z3.d}, p7/z, [x10, z29.d]
    ldff1w {z6.d}, p7/z, [z31.d, #56]
    bl sum
    mov x0, #4
    bl seed
    ldff1w {z16.d}, p7/z, [z31.d]
    ldff1w {z15.s}, p7/z, [x10, x11, lsl #2]
    ldff1w {z9.s}, p7/z, [x10, z28.s, sxtw #2]
    ldff1w {z1.s}, p7/z, [x10, z28.s, sxtw]
    ldff1w {z20.s}, p7/z, [x10, z28.s, uxtw #2]
    ldff1w {z25.s}, p7/z, [x10, z28.s, uxtw]
    ldff1w {z5.s}, p7/z, [z30.s, #124]
    ldff1w {z22.s}, p7/z, [z30.s]
    bl sum
    mov x0, #9
    bl seed
    ldnf1b {z26.b}, p7/z, [x10, #-5, mul vl]
    ldnf1b {z8.b}, p7/z, [x10]
    ldnf1b {z3.d}, p7/z, [x10, #-4, mul vl]
    ldnf1b {z3.d}, p7/z, [x10]
    ldnf1b {z24.h}, p7/z, [x10, #6, mul vl]
    ldnf1b {z16.h}, p7/z, [x10]
    ldnf1b {z17.s}, p7/z, [x10, #-8, mul vl]
    ldnf1b {z26.s}, p7/z, [x10]
    bl sum
    mov x0, #14
    bl seed
    ldnf1d {z2.d}, p7/z, [x10, #-1, mul vl]
    ldnf1d {z12.d}, p7/z, [x10]
    ldnf1h {z14.d}, p7/z, [x10, #-5, mul vl]
    ldnf1h {z12.d}, p7/z, [x10]
    ldnf1h {z7.h}, p7/z, [x10, #5, mul vl]
    ldnf1h {z9.h}, p7/z, [x10]
    ldnf1h {z3.s}, p7/z, [x10, #4, mul vl]
    ldnf1h {z27.s}, p7/z, [x10]
    bl sum
    mov x0, #3
    bl seed
    ldnf1sb {z23.d}, p7/z, [x10, #6, mul vl]
    ldnf1sb {z1.d}, p7/z, [x10]
    ldnf1sb {z25.h}, p7/z, [x10, #-8, mul vl]
    ldnf1sb {z0.h}, p7/z, [x10]
    ldnf1sb {z0.s}, p7/z, [x10, #2, mul vl]
    ldnf1sb {z2.s}, p7/z, [x10]
    ldnf1sh {z13.d}, p7/z, [x10, #-7, mul vl]
    ldnf1sh {z4.d}, p7/z, [x10]
    bl sum
    bl print
    mov x0, #8
    bl seed
    ldnf1sh {z3.s}, p7/z, [x10, #-1, mul vl]
    ldnf1sh {z11.s}, p7/z, [x10]
    ldnf1sw {z11.d}, p7/z, [x10, #4, mul vl]
    ldnf1sw {z10.d}, p7/z, [x10]
    ldnf1w {z6.d}, p7/z, [x10, #-7, mul vl]
    ldnf1w {z1.d}, p7/z, [x10]
    ldnf1w {z21.s}, p7/z, [x10, #1, mul vl]
    ldnf1w {z1.s}, p7/z, [x10]
    bl sum
    mov x0, #13
    bl seed
    ldnt1b {z19.b}, p3/z, [x10, #2, mul vl]
    ldnt1b {z2.b}, p2/z, [x10, x11]
    ldnt1b {z16.b}, p6/z, [x10]
    ldnt1b {z11.d}, p5/z, [z31.d, x11]
    ldnt1b {z26.s}, p6/z, [z30.s, x11]
    ldnt1d {z22.d}, p7/z, [x10, #1, mul vl]
    ldnt1d {z1.d}, p3/z, [x10, x11, lsl #3]
    ldnt1d {z27.d}, p4/z, [x10]
    bl sum
    mov x0, #2
    bl seed
    ldnt1d {z26.d}, p6/z, [z31.d, x11]
    ldnt1h {z12.d}, p3/z, [z31.d, x11]
    ldnt1h {z7.h}, p6/z, [x10, #2, mul vl]
    ldnt1h {z0.h}, p3/z, [x10, x11, lsl #1]
    ldnt1h {z1.h}, p1/z, [x10]
    ldnt1h {z0.s}, p6/z, [z30.s, x11]
    ldnt1sb {z5.d}, p0/z, [z31.d, xzr]
    ldnt1sb {z24.s}, p5/z, [z30.s, x11]
    bl sum
    mov x0, #7
    bl seed
    ldnt1sh {z24.d}, p0/z, [z31.d, x11]
    ldnt1sh {z19.s}, p6/z, [z30.s, x11]
    ldnt1sw {z0.d}, p6/z, [z31.d, x11]
    ldnt1w {z17.d}, p5/z, [z31.d, x11]
    ldnt1w {z3.s}, p0/z, [x10, #-1, mul vl]
    ldnt1w {z1.s}, p5/z, [x10, x11, lsl #2]
    ldnt1w {z1.s}, p7/z, [x10]
    ldnt1w {z18.s}, p3/z, [z30.s, x11]
    bl sum
    mov x0, #12
    bl seed
    ldr p8, [x10, #5, mul vl]
    ldr p0, [x10]
    ldr z15, [x10, #-7, mul vl]
    ldr z11, [x10]
    st1b {z18.b}, p3, [x10, #5, mul vl]
    st1b {z11.b}, p7, [x10, x11]
    st1b {z24.b}, p4, [x10]
    st1b {z0.d}, p2, [x10, #-3, mul vl]
    bl sum
    bl print
    mov x0, #1
    bl seed
    st1b {z2.d}, p1, [x10, x11]
    st1b {z9.d}, p7, [x10, z29.d, sxtw]
    st1b {z22.d}, p0, [x10, z29.d, uxtw]
    st1b {z0.d}, p6, [x10, z29.d]
    st1b {z25.d}, p2, [x10]
    st1b {z8.d}, p7, [z31.d, #16]
    st1b {z9.d}, p6, [z31.d]
    st1b {z24.h}, p3, [x10, #-1, mul vl]
    bl sum
    mov x0, #6
    bl seed
    st1b {z4.h}, p3, [x10, x11]
    st1b {z7.h}, p5, [x10]
    st1b {z17.s}, p7, [x10, #-1, mul vl]
    st1b {z16.s}, p2, [x10, x11]
    st1b {z3.s}, p7, [x10, z28.s, sxtw]
    st1b {z23.s}, p0, [x10, z28.s, uxtw]
    st1b {z25.s}, p3, [x10]
    st1b {z11.s}, p0, [z30.s, #15]
    bl sum
    mov x0, #11
    bl seed
    st1b {z8.s}, p6, [z30.s]
    st1d {z0.d}, p1, [x10, #7, mul vl]
    st1d {z20.d}, p4, [x10, x11, lsl #3]
    st1d {z3.d}, p4, [x10, z29.d, lsl #3]
    st1d {z6.d}, p1, [x10, z29.d, sxtw #3]
    st1d {z20.d}, p6, [x10, z29.d, sxtw]
    st1d {z23.d}, p6, [x10, z29.d, uxtw #3]
    st1d {z19.d}, p6, [x10, z29.d, uxtw]
    bl sum
    mov x0, #0
    bl seed
    st1d {z25.d}, p6, [x10, z29.d]
    st1d {z3.d}, p1, [x10]
    st1d {z10.d}, p6, [z31.d, #56]
    st1d {z15.d}, p7, [z31.d]
    st1h {z1.d}, p0, [x10, #6, mul vl]
    st1h {z10.d}, p4, [x10, x11, lsl #1]
    st1h {z22.d}, p5, [x10, z29.d, lsl #1]
    st1h {z2.d}, p0, [x10, z29.d, sxtw #1]
    bl sum
    mov x0, #5
    bl seed
    st1h {z18.d}, p5, [x10, z29.d, sxtw]
    st1h {z7.d}, p3, [x10, z29.d, uxtw #1]
    st1h {z9.d}, p6, [x10, z29.d, uxtw]
    st1h {z0.d}, p0, [x10, z29.d]
    st1h {z20.d}, p6, [x10]
    st1h {z22.d}, p7, [z31.d, #10]
    st1h {z3.d}, p5, [z31.d]
    st1h {z2.h}, p3, [x10, #3, mul vl]
    bl sum
    bl print
    mov x0, #10
    bl seed
    st1h {z20.h}, p1, [x10, x11, lsl #1]
    st1h {z17.h}, p0, [x10]
    st1h {z9.s}, p3, [x10, #-3, mul vl]
    st1h {z0.s}, p5, [x10, x11, lsl #1]
    st1h {z19.s}, p2, [x10, z28.s, sxtw #1]
    st1h {z3.s}, p6, [x10, z28.s, sxtw]
    st1h {z11.s}, p2, [x10, z28.s, uxtw #1]
    st1h {z16.s}, p3, [x10, z28.s, uxtw]
    bl sum
    mov x0, #15
    bl seed
    st1h {z0.s}, p4, [x10]
    st1h {z23.s}, p0, [z30.s, #4]
    st1h {z0.s}, p1, [z30.s]
    st1w {z0.d}, p2, [x10, #2, mul vl]
    st1w {z10.d}, p3, [x10, x11, lsl #2]
    st1w {z2.d}, p4, [x10, z29.d, lsl #2]
    st1w {z3.d}, p6, [x10, z29.d, sxtw #2]
    st1w {z14.d}, p0, [x10, z29.d, sxtw]
    bl sum
    mov x0, #4
    bl seed
    st1w {z16.d}, p5, [x10, z29.d, uxtw #2]
    st1w {z14.d}, p0, [x10, z29.d, uxtw]
    st1w {z20.d}, p6, [x10, z29.d]
    st1w {z2.d}, p0, [x10]
    st1w {z12.d}, p2, [z31.d, #24]
    st1w {z24.d}, p6, [z31.d]
    st1w {z19.s}, p7, [x10, #-3, mul vl]
    st1w {z13.s}, p5, [x10, x11, lsl #2]
    bl sum
    mov x0, #9
    bl seed
    st1w {z17.s}, p3, [x10, z28.s, sxtw #2]
    st1w {z18.s}, p2, [x10, z28.s, sxtw]
    st1w {z14.s}, p6, [x10, z28.s, uxtw #2]
    st1w {z4.s}, p3, [x10, z28.s, uxtw]
    st1w {z10.s}, p4, [x10]
    st1w {z3.s}, p6, [z30.s, #100]
    st1w {z14.s}, p0, [z30.s]
    st2b {z4.b-z5.b}, p2, [x10, #14, mul vl]
    bl sum
    mov x0, #14
    bl seed
    st2b {z4.b-z5.b}, p4, [x10, x11]
    st2b {z4.b-z5.b}, p2, [x10]
    st2d {z4.d-z5.d}, p6, [x10, #-2, mul vl]
    st2d {z4.d-z5.d}, p1, [x10, x11, lsl #3]
    st2d {z4.d-z5.d}, p1, [x10]
    st2h {z4.h-z5.h}, p3, [x10, #-16, mul vl]
    st2h {z4.h-z5.h}, p5, [x10, x11, lsl #1]
    st2h {z4.h-z5.h}, p5, [x10]
    bl sum
    bl print
    mov x0, #3
    bl seed
    st2w {z4.s-z5.s}, p6, [x10, #-14, mul vl]
    st2w {z4.s-z5.s}, p3, [x10, x11, lsl #2]
    st2w {z4.s-z5.s}, p2, [x10]
    st3b {z4.b-z6.b}, p2, [x10, #-21, mul vl]
    st3b {z4.b-z6.b}, p5, [x10, x11]
    st3b {z4.b-z6.b}, p2, [x10]
    st3d {z4.d-z6.d}, p2, [x10, #-21, mul vl]
    st3d {z4.d-z6.d}, p0, [x10, x11, lsl #3]
    bl sum
    mov x0, #8
    bl seed
    st3d {z4.d-z6.d}, p1, [x10]
    st3h {z4.h-z6.h}, p6, [x10, #-6, mul vl]
    st3h {z4.h-z6.h}, p1, [x10, x11, lsl #1]
    st3h {z4.h-z6.h}, p3, [x10]
    st3w {z4.s-z6.s}, p3, [x10, #18, mul vl]
    st3w {z4.s-z6.s}, p0, [x10, x11, lsl #2]
    st3w {z4.s-z6.s}, p2, [x10]
    st4b {z4.b-z7.b}, p6, [x10, #24, mul vl]
    bl sum
    mov x0, #13
    bl seed
    st4b {z4.b-z7.b}, p1, [x10, x11]
    st4b {z4.b-z7.b}, p0, [x10]
    st4d {z4.d-z7.d}, p0, [x10, #20, mul vl]
    st4d {z4.d-z7.d}, p5, [x10, x11, lsl #3]
    st4d {z4.d-z7.d}, p0, [x10]
    st4h {z4.h-z7.h}, p1, [x10, #-12, mul vl]
    st4h {z4.h-z7.h}, p0, [x10, x11, lsl #1]
    st4h {z4.h-z7.h}, p0, [x10]
    bl sum
    mov x0, #2
    bl seed
    st4w {z4.s-z7.s}, p3, [x10, #-4, mul vl]
    st4w {z4.s-z7.s}, p3, [x10, x11, lsl #2]
    st4w {z4.s-z7.s}, p1, [x10]
    stnt1b {z3.b}, p3, [x10, #7, mul vl]
    stnt1b {z20.b}, p5, [x10, x11]
    stnt1b {z1.b}, p1, [x10]
    stnt1b {z11.d}, p6, [z31.d, x11]
    stnt1b {z27.s}, p4, [z30.s, x11]
    bl sum
    mov x0, #7
    bl seed
    stnt1d {z24.d}, p7, [x10, #-1, mul vl]
    stnt1d {z15.d}, p3, [x10, x11, lsl #3]
    stnt1d {z25.d}, p1, [x10]
    stnt1d {z12.d}, p4, [z31.d, x11]
    stnt1h {z13.d}, p5, [z31.d, x11]
    stnt1h {z2.h}, p2, [x10, #2, mul vl]
    stnt1h {z9.h}, p3, [x10, x11, lsl #1]
    stnt1h {z2.h}, p3, [x10]
    bl sum
    bl print
    mov x0, #12
    bl seed
    stnt1h {z19.s}, p6, [z30.s, x11]
    stnt1w {z23.d}, p3, [z31.d, x11]
    stnt1w {z24.s}, p3, [x10, #3, mul vl]
    stnt1w {z8.s}, p0, [x10, x11, lsl #2]
    stnt1w {z2.s}, p1, [x10]
    stnt1w {z23.s}, p5, [z30.s, x11]
    str p15, [x10, #-7, mul vl]
    str p6, [x10]
    bl sum
    mov x0, #1
    bl seed
    str z14, [x10, #-1, mul vl]
    str z0, [x10]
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
    ldr x10, =buffer + 1024
    mov x11, #5
    ldr x17, =offsets
    ldr z28, [x17]
    ldr z29, [x17, #1, mul vl]
    mov z30.s, w10
    add z30.s, z30.s, z28.s
    mov z31.d, x10
    add z31.d, z31.d, z29.d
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
    .balign 16
data:
    .quad 0x729eabee608e73c1, 0x7f80ff0100027fff, 0x1cf5b102311f2cc, 0x300a759f24ffac73
    .quad 0xa43915a796ee28f2, 0xc3301131a0967041, 0x7f80ff0100027fff, 0xb0db9de35c38bed8
    .quad 0x2970a1d752fee8c3, 0x8000000000000000, 0x8000000000000000, 0x96578bb70db1ed98
    .quad 0xf7887483c6ee9d4b, 0x8000000000000000, 0xae7a70021bc1ef63, 0x7f80ff0100027fff
    .quad 0x7f80ff0100027fff, 0xc7555e6d28ebc172, 0x8000000000000000, 0x7f80ff0100027fff
    .quad 0xcf9c6d5c87830b58, 0xa154711cd9f63133, 0x4e3ae9df910476e8, 0xf09ec3739a263c03
    .quad 0x7f80ff0100027fff, 0x1c7c766bb637c7e9, 0x2d29c39aa50fccb1, 0xca2cbde9f0bb0874
    .quad 0xce447c6b7ff3a24d, 0x7f80ff0100027fff, 0x368aa4b222314ebf, 0x10e217c1ae915e34
    .quad 0x7f80ff0100027fff, 0x461896fbba8fa8d1, 0x8000000000000000, 0x7f80ff0100027fff
    .quad 0x7f80ff0100027fff, 0x8000000000000000, 0x45e52d0c8252584c, 0x1805e69a4f2b2413
    .quad 0x1f30cc81127a6ab2, 0x7f80ff0100027fff, 0x8000000000000000, 0x7f80ff0100027fff
    .quad 0xefaf8512a1239578, 0x8000000000000000, 0x8000000000000000, 0xb68d8aff897d620b
    .quad 0x102474995fd9333f, 0x8000000000000000, 0x96b89f5af45be5b1, 0xa8674764545535d0
    .quad 0x7f80ff0100027fff, 0xb55a78cae16120d5, 0x2a62ae7e6722f8b1, 0x31b79c68c27245fd
    .quad 0xca4d0546329cb97c, 0xb383a254c16b6d34, 0x8000000000000000, 0x409e695b831f873
    .quad 0x8000000000000000, 0x90bc856629e4c99d, 0x1af255914e4578b5, 0x7f80ff0100027fff
    .quad 0x27646356dbae282a, 0x152e80f7fd960f65, 0xe5b59f8579eb04d1, 0x7f80ff0100027fff
    .quad 0xa8054213407f2c24, 0x7f80ff0100027fff, 0x7f80ff0100027fff, 0x8000000000000000
    .quad 0x61000e6e88010762, 0x8000000000000000, 0x8000000000000000, 0xc4d8bfa37c0a066d
    .quad 0x3e504a0b01e0d100, 0x7f80ff0100027fff, 0x7f80ff0100027fff, 0x7f80ff0100027fff
flags:
    .hword 0xffff, 0x5a5a, 0x1111, 0x0101, 0x00ff, 0xa3c5, 0x7777, 0xffff
    .hword 0x1010, 0x0f0f, 0x8000, 0x0001, 0x3b6d, 0xffff, 0x0000, 0xc3a5
offsets:
    .word 12, 200, 64, 4
    .quad 40, 8
buffer:
    .quad 0x66748f472b41de76, 0xac42e5f1a6e31b48, 0xb6b78139dca4c955, 0x3d62d2a8fd6bb14e
    .quad 0xa6481938b7820dc1, 0xb12904f7783570c3, 0x78c23e3ce1709a47, 0x244b6ea89b1bec79
    .quad 0xe8b5f8bf1e4ee42c, 0x995cc4a97f7b0158, 0x100fd6fd61b6b402, 0x3d14f4cdb321d958
    .quad 0xfca1c55fcccb6972, 0x3a8d565ce3a31413, 0x646e0e8d01411ddd, 0xc9bddbb890ea9fe9
    .quad 0xd2e60fcfbec726c8, 0xa24720b03963b9ce, 0xbdd9e2a4bd0d9a9f, 0x9cd6a74a5d4ca40
    .quad 0x180318883e1c7ab8, 0xf9e4fd3ce872422a, 0xcd7f1172333be773, 0x9beaac5003df689
    .quad 0xc7658c1776ec748, 0x3d8e2f1866e85767, 0xee4155c3f0f05ff2, 0x38370736f59f6ff6
    .quad 0xac0052dac67c93a0, 0xee2bb94e0b5277f4, 0xa37ddf408e623291, 0xeb55e7da93fbbca1
    .quad 0x4351057869eaccc5, 0x274608800a9429df, 0x4aa34a677c94af2, 0xc1d2a5ee7a95b359
    .quad 0x1a93ae45f4db8edd, 0xf9208bddc26f655b, 0xb5c14d53e1e0762a, 0x2fdb22f318b92793
    .quad 0xce9bc28f24ac3c19, 0x29ae65cf87732943, 0x831ab8949dabaf39, 0x1b156c6b52c20503
    .quad 0xc975bc3e8282df14, 0xe3c124ccf4f0cce1, 0xea95eeba61b1e221, 0x944602e100954d
    .quad 0xd9f64aad1277a33a, 0x8e4f1d83079b3626, 0xd2442b19a5f40d9c, 0x80a2362915eb1a2e
    .quad 0x9eae1e348fc693c5, 0x98351b089ce0e58d, 0xccac7411cab4aa51, 0x13df01648999521f
    .quad 0xde2836eb4b7df97, 0x8ba3f7ffa95482ce, 0x4a7cb0929d76244e, 0x659f181475034ba2
    .quad 0x1f42f19abb33ad1, 0xbeb814c18f558977, 0x629923735627716, 0xd464cd7b2ff76051
    .quad 0xcfc1cf7f81cb5028, 0x753e9102d658cc6f, 0x1f4575b335712d45, 0xa66a37d2b5480018
    .quad 0x3506ce5fbc4cc2bf, 0x6dd61460abf67497, 0x1c43398dfbb9f057, 0xf9f8febb9cd89d82
    .quad 0x8bce4153161b3682, 0x5a3f44ca85091230, 0x181269c3ad7a915c, 0xbaeca3bb167ccabc
    .quad 0xd987e5423d2a933c, 0xd92bbd3ae1a0b6f7, 0x19f66f4dfbd12e24, 0x5e1a358116fc0872
    .quad 0x4d7f42254624c573, 0xc32dfff44f28609a, 0x25d7ba5b4bb446a2, 0x9b3ed0837e7fb0ed
    .quad 0xfa8387fc93845a88, 0xc4cf6da055b8fb74, 0x1c7132d3128bd56, 0x1332e641142fcb2e
    .quad 0x1d1972680b261c1a, 0xb1453977aed1044a, 0x9948a0c7c47207eb, 0x8526e96436c0fa3d
    .quad 0x74a3baf362a7ec8b, 0x684ae995fbd5bef2, 0x9c6bd7e2ec7da744, 0xa60929e6931335ee
    .quad 0xea99726035f8abc8, 0xbb917046c233c03f, 0xcbeada73c083c439, 0xe9b1e659146e6828
    .quad 0xd651f741058575ea, 0xb777bc2c0f145b79, 0x7d6cf67baadd497, 0xae4d0899ab8d2e5b
    .quad 0xd99824d42291ed70, 0x6e472d85e942c7eb, 0xe0cdad60cd16b1cc, 0x2e0820db0e0861ee
    .quad 0xf157d2fc9e6472a3, 0x7115cd554b1a0d0e, 0xb4dcb2234165fe57, 0x40ad6e562256fb55
    .quad 0x4cefe72bc9a5da91, 0x59363addd8a6b051, 0x530cd6a807422ab1, 0x183f62b661dde521
    .quad 0x71608e3e2981af3a, 0xfb1a961029b61a26, 0xa76dbc56f259e3d1, 0xeea4c5dfa7e8ad2d
    .quad 0xc3282948792b175b, 0xd63a13f09f801aca, 0xfe882aa5c0d9342d, 0xc0b09a27c01e520c
    .quad 0x4631b747537264ae, 0x3fef723bcdba46b1, 0x69941590035e7890, 0x55b61a789afd2d1
    .quad 0x3b1468605738f44b, 0xe2e3725c8b41c4ff, 0xebc052df5b568c38, 0x542635b5d0e9d7ac
    .quad 0xc53a125200716f2d, 0xc663ef44c560803c, 0xe3cb1e3b3d20ed07, 0xcb6ad8b557b6278d
    .quad 0x88323c42144c7583, 0x1ad7b6e8294b4c3b, 0xd3502210090edd5a, 0x504cb97ad9f53bef
    .quad 0xa08193786cccdb21, 0x5dfbf1d1564294c4, 0x898b34c210731be8, 0xf734741b1f320f47
    .quad 0x293ec3027541ada6, 0x87ea451e36256798, 0xa6627de80dabd684, 0x89d504eca9da6025
    .quad 0xf01d222b3eb575db, 0x685227cbead3bf81, 0xe9ed9eafee6fecbe, 0xb09679de84d1f475
    .quad 0xf7a9c172c6c02d76, 0x16f2a681a1a9775c, 0x365e02e5a5d5d2c8, 0x4992559b37d2c7c3
    .quad 0xe812a8c9c14c5c8c, 0x37d6219e2bae757, 0x429bcac2b6dc0dce, 0xb73f2cec6e6f74ba
    .quad 0xfd5d25df1e4ae720, 0x2d209719f29a2b33, 0x70203f2e9c5065d2, 0xafd74c379d40c482
    .quad 0xb0cda2a52a9b5fad, 0xbefb88fef2b52893, 0xc0cd4e3e48c849d7, 0x3f9d05fc64131dff
    .quad 0x41d33661577c06be, 0x715cf41f5e955e6, 0xb0ef082b177dc4cc, 0x358f2aacddc2075d
    .quad 0x426fe6d1a421952b, 0xf6dd30159e47bfc1, 0xa4aee33aa7ecfe30, 0x97544eb5bd914615
    .quad 0xa7f7362a245b82fc, 0x990d406c11c4bbc2, 0xb1e60b4f1163fd17, 0x4dcc67f864212293
    .quad 0x105e742013f3fec6, 0x11211ec7bac6f344, 0x3b8b7a08922398d, 0x5c8b537612cd8d4e
    .quad 0x246952ec13115908, 0x1ce4910f8eab2767, 0x7e62aa44b8f22dff, 0xf833f72ea5fd8b03
    .quad 0xb002894682a159ad, 0x4601196be0b700ac, 0xc4f9b13aebb3ac65, 0x2d8a4cdf73352920
    .quad 0x199f6c54e65f99a6, 0x4d9c350f4143a87f, 0x68b07f176510672b, 0xb0845f7bb25f9ad7
    .quad 0x71e6cba52c5808cc, 0xba72b566fd430dcc, 0x1847b6a3e0c8e114, 0xeeabd1dedc7ea817
    .quad 0x57a3fe8875ebfc87, 0xd510b63a529befff, 0x7dbc69b34bfcd25, 0xd429c1df6352d7f5
    .quad 0x39ebe740c8d4e0cb, 0xdae21ba41b48853f, 0xcd88fde335789b70, 0xabb44eb859caf2e7
    .quad 0x4714029855e63f24, 0x2829a8f9ff8a94f, 0x30a0719dd87cb335, 0xe7a6b16a129915ca
    .quad 0x2875057916e887d3, 0xa8c472a3c84dfdc7, 0x96447379a9622243, 0xa945bb9e4fdd5bb3
    .quad 0x2e3c4dc7435718e7, 0x24c6dcbd0bb01ded, 0x18dbb2427b3c77bf, 0xfb9254efd63cff69
    .quad 0x620d0f660ea71c77, 0xa6f8676741023534, 0x91d27ae616c51c27, 0x39277dbc956b0d3b
    .quad 0x1096ac410fe2cc0b, 0x3cb1f3d4bbf1e19, 0xda40af7244b10f66, 0x214c413cee44adb2
    .quad 0xf68c4d75efa13ed8, 0x5d17126a5af98018, 0xb8ff07248acc654c, 0x236b8d4c2d23dac8
    .quad 0xc9b900b25e8f8198, 0x406bdf33bcb7cb80, 0x5dc141e45ed7eefa, 0x85e693be2a8e1571
    .quad 0x1c89743da9c6671d, 0x3f901472df563c41, 0xcbc467bde8c3e6ae, 0x490814352a7378e0
    .quad 0x617a5581c2c39db6, 0xc3c924daeea843a9, 0x3956d9c507b3f86e, 0x31a55a11a60b7bb6
    .quad 0x3811ad44e2f9ac03, 0x6259a335c33cbd45, 0x5d878b11da672fe3, 0xa43472493da9fda0
    .quad 0x78c73d54e4933929, 0xdea20f42434eccd7, 0xcf22f8201ee1932, 0xa9e408ad197fc860
    .quad 0xd61ff27c609e1eee, 0x3c1cb6915e8d8e4d, 0x7864f964826bf03, 0x703757fd78fb8d44
    .bss
    .balign 16
saved: .skip 1024

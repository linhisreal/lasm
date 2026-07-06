# exit: 0
.arch armv9.4-a+sve2p1+sve2-aes+sme2p1+b16b16+sme-f16f16+sme-f64f64+sme-i16i64
.text
.global _start
_start:
    mov w27, #0
    smstart
    mov x25, #0
    bl seed
    add za.d[w8, 2, vgx2], {z22.d, z23.d}
    add za.d[w9, 7, vgx2], {z0.d, z1.d}, z7.d
    add za.d[w11, 0, vgx2], {z14.d, z15.d}, {z14.d, z15.d}
    add za.d[w11, 0, vgx4], {z24.d - z27.d}
    bl sum
    add x25, x25, #1
    bl seed
    add za.d[w8, 6, vgx4], {z3.d - z6.d}, z9.d
    add za.d[w11, 7, vgx4], {z8.d - z11.d}, {z12.d - z15.d}
    add za.s[w10, 4, vgx2], {z18.s, z19.s}
    add za.s[w11, 0, vgx2], {z21.s, z22.s}, z10.s
    bl sum
    add x25, x25, #1
    bl seed
    add za.s[w11, 5, vgx2], {z2.s, z3.s}, {z14.s, z15.s}
    add za.s[w11, 7, vgx4], {z24.s - z27.s}
    add za.s[w8, 1, vgx4], {z24.s - z27.s}, z8.s
    add za.s[w8, 5, vgx4], {z12.s - z15.s}, {z20.s - z23.s}
    bl sum
    add x25, x25, #1
    bl seed
    add {z8.b - z11.b}, {z8.b - z11.b}, z9.b
    add {z8.d - z11.d}, {z8.d - z11.d}, z2.d
    add {z20.h - z23.h}, {z20.h - z23.h}, z1.h
    add {z4.s - z7.s}, {z4.s - z7.s}, z13.s
    bl sum
    add x25, x25, #1
    bl seed
    add {z0.b, z1.b}, {z0.b, z1.b}, z9.b
    add {z26.d, z27.d}, {z26.d, z27.d}, z9.d
    add {z18.h, z19.h}, {z18.h, z19.h}, z2.h
    add {z12.s, z13.s}, {z12.s, z13.s}, z8.s
    bl sum
    add x25, x25, #1
    bl seed
    bfadd za.h[w8, 6, vgx2], {z4.h, z5.h}
    bfadd za.h[w8, 7, vgx4], {z12.h - z15.h}
    bfclamp {z20.h - z23.h}, z21.h, z2.h
    bfclamp {z20.h, z21.h}, z5.h, z6.h
    bl sum
    add x25, x25, #1
    bl seed
    bfcvt z23.h, {z6.s, z7.s}
    bfcvtn z27.h, {z10.s, z11.s}
    bfdot za.s[w10, 2, vgx2], {z20.h, z21.h}, z1.h
    bfdot za.s[w9, 3, vgx2], {z14.h, z15.h}, z5.h[3]
    bl sum
    add x25, x25, #1
    bl seed
    bfdot za.s[w9, 3, vgx2], {z6.h, z7.h}, {z24.h, z25.h}
    bfdot za.s[w11, 6, vgx4], {z12.h - z15.h}, z6.h
    bfdot za.s[w10, 5, vgx4], {z24.h - z27.h}, z9.h[3]
    bfdot za.s[w8, 3, vgx4], {z8.h - z11.h}, {z20.h - z23.h}
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    bfmax {z0.h - z3.h}, {z0.h - z3.h}, z3.h
    bfmax {z4.h - z7.h}, {z4.h - z7.h}, {z4.h - z7.h}
    bfmax {z16.h, z17.h}, {z16.h, z17.h}, z1.h
    bfmax {z18.h, z19.h}, {z18.h, z19.h}, {z0.h, z1.h}
    bl sum
    add x25, x25, #1
    bl seed
    bfmaxnm {z24.h - z27.h}, {z24.h - z27.h}, z4.h
    bfmaxnm {z20.h - z23.h}, {z20.h - z23.h}, {z4.h - z7.h}
    bfmaxnm {z0.h, z1.h}, {z0.h, z1.h}, z15.h
    bfmaxnm {z22.h, z23.h}, {z22.h, z23.h}, {z12.h, z13.h}
    bl sum
    add x25, x25, #1
    bl seed
    bfmin {z4.h - z7.h}, {z4.h - z7.h}, z13.h
    bfmin {z8.h - z11.h}, {z8.h - z11.h}, {z24.h - z27.h}
    bfmin {z0.h, z1.h}, {z0.h, z1.h}, z8.h
    bfmin {z26.h, z27.h}, {z26.h, z27.h}, {z26.h, z27.h}
    bl sum
    add x25, x25, #1
    bl seed
    bfminnm {z12.h - z15.h}, {z12.h - z15.h}, z1.h
    bfminnm {z24.h - z27.h}, {z24.h - z27.h}, {z0.h - z3.h}
    bfminnm {z16.h, z17.h}, {z16.h, z17.h}, z8.h
    bfminnm {z26.h, z27.h}, {z26.h, z27.h}, {z12.h, z13.h}
    bl sum
    add x25, x25, #1
    bl seed
    bfmla za.h[w8, 5, vgx2], {z17.h, z18.h}, z6.h
    bfmla za.h[w11, 6, vgx2], {z22.h, z23.h}, z0.h[4]
    bfmla za.h[w11, 5, vgx2], {z2.h, z3.h}, {z6.h, z7.h}
    bfmla za.h[w11, 3, vgx4], {z2.h - z5.h}, z10.h
    bl sum
    add x25, x25, #1
    bl seed
    bfmla za.h[w9, 7, vgx4], {z8.h - z11.h}, z13.h[0]
    bfmla za.h[w8, 3, vgx4], {z20.h - z23.h}, {z12.h - z15.h}
    bfmlal za.s[w8, 0:1, vgx2], {z22.h, z23.h}, z6.h
    bfmlal za.s[w9, 2:3, vgx2], {z12.h, z13.h}, z4.h[2]
    bl sum
    add x25, x25, #1
    bl seed
    bfmlal za.s[w10, 4:5, vgx2], {z14.h, z15.h}, {z6.h, z7.h}
    bfmlal za.s[w8, 6:7, vgx4], {z17.h - z20.h}, z5.h
    bfmlal za.s[w11, 2:3, vgx4], {z8.h - z11.h}, z8.h[7]
    bfmlal za.s[w8, 0:1, vgx4], {z4.h - z7.h}, {z20.h - z23.h}
    bl sum
    add x25, x25, #1
    bl seed
    bfmlal za.s[w8, 4:5], z0.h, z2.h
    bfmlal za.s[w8, 6:7], z16.h, z13.h[5]
    bfmls za.h[w9, 0, vgx2], {z2.h, z3.h}, z15.h
    bfmls za.h[w9, 2, vgx2], {z12.h, z13.h}, z6.h[3]
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    bfmls za.h[w10, 1, vgx2], {z2.h, z3.h}, {z24.h, z25.h}
    bfmls za.h[w11, 4, vgx4], {z2.h - z5.h}, z15.h
    bfmls za.h[w10, 7, vgx4], {z8.h - z11.h}, z2.h[6]
    bfmls za.h[w9, 3, vgx4], {z20.h - z23.h}, {z0.h - z3.h}
    bl sum
    add x25, x25, #1
    bl seed
    bfmlsl za.s[w8, 0:1, vgx2], {z0.h, z1.h}, z2.h
    bfmlsl za.s[w10, 2:3, vgx2], {z12.h, z13.h}, z4.h[7]
    bfmlsl za.s[w10, 6:7, vgx2], {z26.h, z27.h}, {z20.h, z21.h}
    bfmlsl za.s[w10, 4:5, vgx4], {z10.h - z13.h}, z15.h
    bl sum
    add x25, x25, #1
    bl seed
    bfmlsl za.s[w10, 2:3, vgx4], {z0.h - z3.h}, z3.h[1]
    bfmlsl za.s[w10, 0:1, vgx4], {z24.h - z27.h}, {z24.h - z27.h}
    bfmlsl za.s[w8, 14:15], z20.h, z13.h
    bfmlsl za.s[w9, 8:9], z9.h, z9.h[3]
    bl sum
    add x25, x25, #1
    bl seed
    bfmopa za0.h, p3/m, p1/m, z23.h, z4.h
    bfmops za0.h, p4/m, p7/m, z18.h, z25.h
    bfsub za.h[w11, 6, vgx2], {z18.h, z19.h}
    bfsub za.h[w9, 6, vgx4], {z4.h - z7.h}
    bl sum
    add x25, x25, #1
    bl seed
    bfvdot za.s[w8, 0, vgx2], {z2.h, z3.h}, z2.h[0]
    fadd za.d[w8, 0, vgx2], {z22.d, z23.d}
    fadd za.d[w8, 2, vgx4], {z8.d - z11.d}
    fadd za.h[w10, 7, vgx2], {z20.h, z21.h}
    bl sum
    add x25, x25, #1
    bl seed
    fadd za.h[w9, 2, vgx4], {z24.h - z27.h}
    fadd za.s[w9, 2, vgx2], {z16.s, z17.s}
    fadd za.s[w10, 0, vgx4], {z8.s - z11.s}
    fclamp {z12.d - z15.d}, z1.d, z7.d
    bl sum
    add x25, x25, #1
    bl seed
    fclamp {z4.h - z7.h}, z23.h, z2.h
    fclamp {z16.s - z19.s}, z8.s, z13.s
    fclamp {z22.d, z23.d}, z27.d, z22.d
    fclamp {z10.h, z11.h}, z21.h, z6.h
    bl sum
    add x25, x25, #1
    bl seed
    fclamp {z16.s, z17.s}, z1.s, z0.s
    fcvt z26.h, {z16.s, z17.s}
    fcvt {z16.s, z17.s}, z12.h
    fcvtl {z10.s, z11.s}, z11.h
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    fcvtn z23.h, {z16.s, z17.s}
    fcvtzs {z16.s - z19.s}, {z16.s - z19.s}
    fcvtzs {z22.s, z23.s}, {z26.s, z27.s}
    fcvtzu {z16.s - z19.s}, {z0.s - z3.s}
    bl sum
    add x25, x25, #1
    bl seed
    fcvtzu {z10.s, z11.s}, {z8.s, z9.s}
    fdot za.s[w10, 2, vgx2], {z5.h, z6.h}, z3.h
    fdot za.s[w9, 6, vgx2], {z4.h, z5.h}, z6.h[3]
    fdot za.s[w9, 4, vgx2], {z14.h, z15.h}, {z22.h, z23.h}
    bl sum
    add x25, x25, #1
    bl seed
    fdot za.s[w11, 7, vgx4], {z3.h - z6.h}, z13.h
    fdot za.s[w11, 1, vgx4], {z24.h - z27.h}, z2.h[3]
    fdot za.s[w8, 4, vgx4], {z4.h - z7.h}, {z8.h - z11.h}
    fmax {z12.d - z15.d}, {z12.d - z15.d}, z6.d
    bl sum
    add x25, x25, #1
    bl seed
    fmax {z24.d - z27.d}, {z24.d - z27.d}, {z12.d - z15.d}
    fmax {z0.h - z3.h}, {z0.h - z3.h}, z7.h
    fmax {z4.h - z7.h}, {z4.h - z7.h}, {z4.h - z7.h}
    fmax {z16.s - z19.s}, {z16.s - z19.s}, z5.s
    bl sum
    add x25, x25, #1
    bl seed
    fmax {z0.s - z3.s}, {z0.s - z3.s}, {z12.s - z15.s}
    fmax {z14.d, z15.d}, {z14.d, z15.d}, z8.d
    fmax {z8.d, z9.d}, {z8.d, z9.d}, {z18.d, z19.d}
    fmax {z10.h, z11.h}, {z10.h, z11.h}, z5.h
    bl sum
    add x25, x25, #1
    bl seed
    fmax {z16.h, z17.h}, {z16.h, z17.h}, {z16.h, z17.h}
    fmax {z18.s, z19.s}, {z18.s, z19.s}, z1.s
    fmax {z22.s, z23.s}, {z22.s, z23.s}, {z14.s, z15.s}
    fmaxnm {z8.d - z11.d}, {z8.d - z11.d}, z6.d
    bl sum
    add x25, x25, #1
    bl seed
    fmaxnm {z12.d - z15.d}, {z12.d - z15.d}, {z0.d - z3.d}
    fmaxnm {z16.h - z19.h}, {z16.h - z19.h}, z2.h
    fmaxnm {z4.h - z7.h}, {z4.h - z7.h}, {z4.h - z7.h}
    fmaxnm {z0.s - z3.s}, {z0.s - z3.s}, z1.s
    bl sum
    add x25, x25, #1
    bl seed
    fmaxnm {z4.s - z7.s}, {z4.s - z7.s}, {z16.s - z19.s}
    fmaxnm {z18.d, z19.d}, {z18.d, z19.d}, z1.d
    fmaxnm {z26.d, z27.d}, {z26.d, z27.d}, {z20.d, z21.d}
    fmaxnm {z24.h, z25.h}, {z24.h, z25.h}, z10.h
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    fmaxnm {z6.h, z7.h}, {z6.h, z7.h}, {z2.h, z3.h}
    fmaxnm {z4.s, z5.s}, {z4.s, z5.s}, z12.s
    fmaxnm {z12.s, z13.s}, {z12.s, z13.s}, {z26.s, z27.s}
    fmin {z24.d - z27.d}, {z24.d - z27.d}, z11.d
    bl sum
    add x25, x25, #1
    bl seed
    fmin {z12.d - z15.d}, {z12.d - z15.d}, {z0.d - z3.d}
    fmin {z0.h - z3.h}, {z0.h - z3.h}, z3.h
    fmin {z12.h - z15.h}, {z12.h - z15.h}, {z12.h - z15.h}
    fmin {z8.s - z11.s}, {z8.s - z11.s}, z6.s
    bl sum
    add x25, x25, #1
    bl seed
    fmin {z20.s - z23.s}, {z20.s - z23.s}, {z16.s - z19.s}
    fmin {z16.d, z17.d}, {z16.d, z17.d}, z2.d
    fmin {z22.d, z23.d}, {z22.d, z23.d}, {z26.d, z27.d}
    fmin {z20.h, z21.h}, {z20.h, z21.h}, z3.h
    bl sum
    add x25, x25, #1
    bl seed
    fmin {z24.h, z25.h}, {z24.h, z25.h}, {z8.h, z9.h}
    fmin {z14.s, z15.s}, {z14.s, z15.s}, z4.s
    fmin {z20.s, z21.s}, {z20.s, z21.s}, {z4.s, z5.s}
    fminnm {z12.d - z15.d}, {z12.d - z15.d}, z10.d
    bl sum
    add x25, x25, #1
    bl seed
    fminnm {z0.d - z3.d}, {z0.d - z3.d}, {z4.d - z7.d}
    fminnm {z20.h - z23.h}, {z20.h - z23.h}, z13.h
    fminnm {z12.h - z15.h}, {z12.h - z15.h}, {z8.h - z11.h}
    fminnm {z16.s - z19.s}, {z16.s - z19.s}, z2.s
    bl sum
    add x25, x25, #1
    bl seed
    fminnm {z20.s - z23.s}, {z20.s - z23.s}, {z8.s - z11.s}
    fminnm {z2.d, z3.d}, {z2.d, z3.d}, z4.d
    fminnm {z4.d, z5.d}, {z4.d, z5.d}, {z10.d, z11.d}
    fminnm {z20.h, z21.h}, {z20.h, z21.h}, z3.h
    bl sum
    add x25, x25, #1
    bl seed
    fminnm {z0.h, z1.h}, {z0.h, z1.h}, {z6.h, z7.h}
    fminnm {z0.s, z1.s}, {z0.s, z1.s}, z5.s
    fminnm {z2.s, z3.s}, {z2.s, z3.s}, {z22.s, z23.s}
    fmla za.d[w10, 3, vgx2], {z15.d, z16.d}, z12.d
    bl sum
    add x25, x25, #1
    bl seed
    fmla za.d[w9, 2, vgx2], {z16.d, z17.d}, z8.d[1]
    fmla za.d[w10, 7, vgx2], {z8.d, z9.d}, {z0.d, z1.d}
    fmla za.d[w9, 0, vgx4], {z18.d - z21.d}, z11.d
    fmla za.d[w9, 5, vgx4], {z16.d - z19.d}, z5.d[0]
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    fmla za.d[w11, 5, vgx4], {z20.d - z23.d}, {z16.d - z19.d}
    fmla za.h[w11, 6, vgx2], {z24.h, z25.h}, z4.h
    fmla za.h[w8, 0, vgx2], {z18.h, z19.h}, z1.h[0]
    fmla za.h[w8, 5, vgx2], {z2.h, z3.h}, {z26.h, z27.h}
    bl sum
    add x25, x25, #1
    bl seed
    fmla za.h[w10, 2, vgx4], {z12.h - z15.h}, z2.h
    fmla za.h[w9, 3, vgx4], {z24.h - z27.h}, z5.h[5]
    fmla za.h[w9, 0, vgx4], {z12.h - z15.h}, {z16.h - z19.h}
    fmla za.s[w9, 7, vgx2], {z15.s, z16.s}, z15.s
    bl sum
    add x25, x25, #1
    bl seed
    fmla za.s[w9, 0, vgx2], {z14.s, z15.s}, z8.s[2]
    fmla za.s[w9, 3, vgx2], {z12.s, z13.s}, {z8.s, z9.s}
    fmla za.s[w8, 1, vgx4], {z16.s - z19.s}, z0.s
    fmla za.s[w8, 7, vgx4], {z0.s - z3.s}, z0.s[0]
    bl sum
    add x25, x25, #1
    bl seed
    fmla za.s[w8, 7, vgx4], {z4.s - z7.s}, {z16.s - z19.s}
    fmlal za.s[w8, 4:5, vgx2], {z22.h, z23.h}, z0.h
    fmlal za.s[w8, 4:5, vgx2], {z10.h, z11.h}, z13.h[4]
    fmlal za.s[w11, 0:1, vgx2], {z20.h, z21.h}, {z10.h, z11.h}
    bl sum
    add x25, x25, #1
    bl seed
    fmlal za.s[w9, 0:1, vgx4], {z11.h - z14.h}, z15.h
    fmlal za.s[w8, 6:7, vgx4], {z0.h - z3.h}, z9.h[2]
    fmlal za.s[w11, 2:3, vgx4], {z12.h - z15.h}, {z16.h - z19.h}
    fmlal za.s[w8, 0:1], z19.h, z10.h
    bl sum
    add x25, x25, #1
    bl seed
    fmlal za.s[w11, 14:15], z8.h, z4.h[4]
    fmls za.d[w8, 4, vgx2], {z0.d, z1.d}, z13.d
    fmls za.d[w11, 5, vgx2], {z24.d, z25.d}, z11.d[0]
    fmls za.d[w10, 3, vgx2], {z22.d, z23.d}, {z18.d, z19.d}
    bl sum
    add x25, x25, #1
    bl seed
    fmls za.d[w8, 7, vgx4], {z3.d - z6.d}, z13.d
    fmls za.d[w8, 4, vgx4], {z4.d - z7.d}, z3.d[0]
    fmls za.d[w10, 6, vgx4], {z4.d - z7.d}, {z8.d - z11.d}
    fmls za.h[w9, 2, vgx2], {z26.h, z27.h}, z7.h
    bl sum
    add x25, x25, #1
    bl seed
    fmls za.h[w9, 0, vgx2], {z2.h, z3.h}, z4.h[5]
    fmls za.h[w10, 2, vgx2], {z18.h, z19.h}, {z26.h, z27.h}
    fmls za.h[w10, 0, vgx4], {z6.h - z9.h}, z11.h
    fmls za.h[w10, 1, vgx4], {z12.h - z15.h}, z1.h[1]
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    fmls za.h[w11, 2, vgx4], {z4.h - z7.h}, {z12.h - z15.h}
    fmls za.s[w9, 4, vgx2], {z15.s, z16.s}, z7.s
    fmls za.s[w9, 0, vgx2], {z18.s, z19.s}, z3.s[3]
    fmls za.s[w9, 6, vgx2], {z12.s, z13.s}, {z4.s, z5.s}
    bl sum
    add x25, x25, #1
    bl seed
    fmls za.s[w11, 3, vgx4], {z17.s - z20.s}, z9.s
    fmls za.s[w10, 2, vgx4], {z4.s - z7.s}, z1.s[2]
    fmls za.s[w11, 4, vgx4], {z16.s - z19.s}, {z16.s - z19.s}
    fmlsl za.s[w10, 4:5, vgx2], {z9.h, z10.h}, z14.h
    bl sum
    add x25, x25, #1
    bl seed
    fmlsl za.s[w8, 4:5, vgx2], {z14.h, z15.h}, z13.h[3]
    fmlsl za.s[w11, 6:7, vgx2], {z10.h, z11.h}, {z16.h, z17.h}
    fmlsl za.s[w8, 6:7, vgx4], {z14.h - z17.h}, z13.h
    fmlsl za.s[w8, 2:3, vgx4], {z12.h - z15.h}, z8.h[2]
    bl sum
    add x25, x25, #1
    bl seed
    fmlsl za.s[w8, 2:3, vgx4], {z8.h - z11.h}, {z0.h - z3.h}
    fmlsl za.s[w8, 0:1], z24.h, z1.h
    fmlsl za.s[w9, 2:3], z17.h, z10.h[6]
    fmopa za0.h, p6/m, p0/m, z9.h, z0.h
    bl sum
    add x25, x25, #1
    bl seed
    fmops za1.h, p3/m, p2/m, z27.h, z18.h
    frinta {z16.s - z19.s}, {z16.s - z19.s}
    frinta {z18.s, z19.s}, {z0.s, z1.s}
    frintm {z16.s - z19.s}, {z0.s - z3.s}
    bl sum
    add x25, x25, #1
    bl seed
    frintm {z16.s, z17.s}, {z0.s, z1.s}
    frintn {z8.s - z11.s}, {z4.s - z7.s}
    frintn {z22.s, z23.s}, {z4.s, z5.s}
    frintp {z24.s - z27.s}, {z0.s - z3.s}
    bl sum
    add x25, x25, #1
    bl seed
    frintp {z10.s, z11.s}, {z10.s, z11.s}
    fsub za.d[w10, 7, vgx2], {z12.d, z13.d}
    fsub za.d[w8, 5, vgx4], {z0.d - z3.d}
    fsub za.h[w9, 4, vgx2], {z26.h, z27.h}
    bl sum
    add x25, x25, #1
    bl seed
    fsub za.h[w9, 2, vgx4], {z16.h - z19.h}
    fsub za.s[w8, 1, vgx2], {z6.s, z7.s}
    fsub za.s[w8, 6, vgx4], {z0.s - z3.s}
    fvdot za.s[w10, 6, vgx2], {z0.h, z1.h}, z11.h[3]
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    ld1b {z1.b, z5.b, z9.b, z13.b}, pn8/z, [x10, #0x14, mul vl]
    ld1b {z1.b, z5.b, z9.b, z13.b}, pn12/z, [x10, x11]
    ld1b {z19.b, z27.b}, pn12/z, [x10, #-12, mul vl]
    ld1b {z6.b, z14.b}, pn11/z, [x10, x11]
    bl sum
    add x25, x25, #1
    bl seed
    ld1b {z17.b, z25.b}, pn10/z, [x10]
    ld1d {z3.d, z7.d, z11.d, z15.d}, pn9/z, [x10, #0x8, mul vl]
    ld1d {z2.d, z6.d, z10.d, z14.d}, pn11/z, [x10, x11, lsl #3]
    ld1d {z18.d, z26.d}, pn13/z, [x10, #-6, mul vl]
    bl sum
    add x25, x25, #1
    bl seed
    ld1d {z3.d, z11.d}, pn14/z, [x10, x11, lsl #3]
    ld1d {za2h.d[w13, 1]}, p3/z, [x10]
    ld1h {z0.h, z4.h, z8.h, z12.h}, pn14/z, [x10, #-24, mul vl]
    ld1h {z1.h, z5.h, z9.h, z13.h}, pn12/z, [x10, x11, lsl #1]
    bl sum
    add x25, x25, #1
    bl seed
    ld1h {z5.h, z13.h}, pn11/z, [x10, #-12, mul vl]
    ld1h {z3.h, z11.h}, pn14/z, [x10, x11, lsl #1]
    ld1w {z1.s, z5.s, z9.s, z13.s}, pn12/z, [x10, #-24, mul vl]
    ld1w {z3.s, z7.s, z11.s, z15.s}, pn15/z, [x10, x11, lsl #2]
    bl sum
    add x25, x25, #1
    bl seed
    ld1w {z5.s, z13.s}, pn10/z, [x10, #0x2, mul vl]
    ld1w {z17.s, z25.s}, pn8/z, [x10]
    ldnt1b {z0.b, z4.b, z8.b, z12.b}, pn15/z, [x10, #0xc, mul vl]
    ldnt1b {z0.b, z4.b, z8.b, z12.b}, pn11/z, [x10, x11]
    bl sum
    add x25, x25, #1
    bl seed
    ldnt1b {z0.b, z8.b}, pn14/z, [x10, #0xc, mul vl]
    ldnt1b {z3.b, z11.b}, pn13/z, [x10, x11]
    ldnt1d {z2.d, z6.d, z10.d, z14.d}, pn11/z, [x10, #-20, mul vl]
    ldnt1d {z0.d, z4.d, z8.d, z12.d}, pn10/z, [x10, x11, lsl #3]
    bl sum
    add x25, x25, #1
    bl seed
    ldnt1d {z4.d, z12.d}, pn15/z, [x10, #0xc, mul vl]
    ldnt1d {z17.d, z25.d}, pn15/z, [x10, x11, lsl #3]
    ldnt1h {z0.h, z4.h, z8.h, z12.h}, pn11/z, [x10, #0x4, mul vl]
    ldnt1h {z1.h, z5.h, z9.h, z13.h}, pn11/z, [x10, x11, lsl #1]
    bl sum
    add x25, x25, #1
    bl seed
    ldnt1h {z4.h, z12.h}, pn10/z, [x10, #-10, mul vl]
    ldnt1h {z16.h, z24.h}, pn12/z, [x10, x11, lsl #1]
    ldnt1w {z1.s, z5.s, z9.s, z13.s}, pn13/z, [x10, #-24, mul vl]
    ldnt1w {z2.s, z6.s, z10.s, z14.s}, pn14/z, [x10, x11, lsl #2]
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    ldnt1w {z1.s, z5.s, z9.s, z13.s}, pn14/z, [x10]
    ldnt1w {z3.s, z11.s}, pn8/z, [x10, #-2, mul vl]
    ldnt1w {z16.s, z24.s}, pn12/z, [x10, x11, lsl #2]
    luti2 {z20.b - z23.b}, zt0, z12[0]
    bl sum
    add x25, x25, #1
    bl seed
    luti2 {z2.b, z6.b, z10.b, z14.b}, zt0, z15[3]
    luti2 {z20.h - z23.h}, zt0, z18[2]
    luti2 {z3.h, z7.h, z11.h, z15.h}, zt0, z19[1]
    luti2 {z12.s - z15.s}, zt0, z17[3]
    bl sum
    add x25, x25, #1
    bl seed
    luti2 {z6.b, z7.b}, zt0, z2[5]
    luti2 {z18.b, z26.b}, zt0, z27[2]
    luti2 {z6.h, z7.h}, zt0, z3[0]
    luti2 {z16.h, z24.h}, zt0, z7[1]
    bl sum
    add x25, x25, #1
    bl seed
    luti2 {z2.s, z3.s}, zt0, z11[4]
    luti4 {z0.h - z3.h}, zt0, z12[1]
    luti4 {z1.h, z5.h, z9.h, z13.h}, zt0, z2[0]
    luti4 {z8.s - z11.s}, zt0, z10[1]
    bl sum
    add x25, x25, #1
    bl seed
    luti4 {z2.b, z3.b}, zt0, z24[3]
    luti4 {z7.b, z15.b}, zt0, z10[1]
    luti4 {z12.h, z13.h}, zt0, z13[2]
    luti4 {z7.h, z15.h}, zt0, z24[1]
    bl sum
    add x25, x25, #1
    bl seed
    luti4 {z14.s, z15.s}, zt0, z23[0]
    mov za.d[w10, 1, vgx2], {z22.d, z23.d}
    mov za.d[w10, 0, vgx4], {z4.d - z7.d}
    mov za0h.b[w13, 12:15], {z4.b - z7.b}
    bl sum
    add x25, x25, #1
    bl seed
    mov za0h.b[w14, 2:3], {z8.b, z9.b}
    mov za1h.d[w14, 0:1], {z12.d, z13.d}
    mov za0h.h[w14, 4:7], {z0.h - z3.h}
    mov za0h.h[w13, 0:1], {z24.h, z25.h}
    bl sum
    add x25, x25, #1
    bl seed
    mov za2h.s[w13, 0:3], {z0.s - z3.s}
    mov za0h.s[w12, 2:3], {z24.s, z25.s}
    mov za0v.b[w14, 8:11], {z8.b - z11.b}
    mov za0v.b[w13, 12:13], {z10.b, z11.b}
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    mov za4v.d[w13, 0:1], {z2.d, z3.d}
    mov za0v.h[w12, 0:3], {z20.h - z23.h}
    mov za0v.h[w12, 0:1], {z2.h, z3.h}
    mov za2v.s[w14, 0:3], {z24.s - z27.s}
    bl sum
    add x25, x25, #1
    bl seed
    mov za0v.s[w13, 0:1], {z18.s, z19.s}
    mov {z20.b - z23.b}, za0h.b[w15, 0:3]
    mov {z4.b - z7.b}, za0v.b[w12, 4:7]
    mov {z8.d - z11.d}, za.d[w8, 0, vgx4]
    bl sum
    add x25, x25, #1
    bl seed
    mov {z24.h - z27.h}, za0h.h[w15, 0:3]
    mov {z16.h - z19.h}, za1v.h[w13, 0:3]
    mov {z12.s - z15.s}, za1h.s[w12, 0:3]
    mov {z4.s - z7.s}, za3v.s[w14, 0:3]
    bl sum
    add x25, x25, #1
    bl seed
    mov {z0.b, z1.b}, za0h.b[w13, 12:13]
    mov {z8.b, z9.b}, za0v.b[w12, 6:7]
    mov {z22.d, z23.d}, za.d[w11, 6, vgx2]
    mov {z26.d, z27.d}, za6h.d[w12, 0:1]
    bl sum
    add x25, x25, #1
    bl seed
    mov {z12.d, z13.d}, za4v.d[w13, 0:1]
    mov {z6.h, z7.h}, za1h.h[w14, 4:5]
    mov {z16.h, z17.h}, za0v.h[w12, 2:3]
    mov {z12.s, z13.s}, za0h.s[w15, 0:1]
    bl sum
    add x25, x25, #1
    bl seed
    mov {z20.s, z21.s}, za0v.s[w12, 2:3]
    movaz z16.b, za0h.b[w12, 4]
    movaz z22.b, za0v.b[w12, 11]
    movaz z13.d, za6h.d[w15, 0]
    bl sum
    add x25, x25, #1
    bl seed
    movaz z25.d, za5v.d[w14, 1]
    movaz z22.h, za0h.h[w13, 7]
    movaz z1.h, za0v.h[w12, 2]
    movaz z0.q, za8h.q[w13, 0]
    bl sum
    add x25, x25, #1
    bl seed
    movaz z27.q, za5v.q[w15, 0]
    movaz z10.s, za0h.s[w15, 0]
    movaz z16.s, za3v.s[w14, 0]
    movaz {z8.b - z11.b}, za0h.b[w13, 8:11]
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    movaz {z0.b - z3.b}, za0v.b[w13, 4:7]
    movaz {z12.d - z15.d}, za.d[w9, 1, vgx4]
    movaz {z12.h - z15.h}, za0h.h[w12, 0:3]
    movaz {z12.h - z15.h}, za0v.h[w15, 4:7]
    bl sum
    add x25, x25, #1
    bl seed
    movaz {z16.s - z19.s}, za0h.s[w12, 0:3]
    movaz {z16.s - z19.s}, za2v.s[w14, 0:3]
    movaz {z2.b, z3.b}, za0h.b[w15, 10:11]
    movaz {z6.b, z7.b}, za0v.b[w14, 10:11]
    bl sum
    add x25, x25, #1
    bl seed
    movaz {z14.d, z15.d}, za.d[w8, 5, vgx2]
    movaz {z6.d, z7.d}, za0h.d[w15, 0:1]
    movaz {z20.d, z21.d}, za7v.d[w12, 0:1]
    movaz {z10.h, z11.h}, za0h.h[w14, 6:7]
    bl sum
    add x25, x25, #1
    bl seed
    movaz {z16.h, z17.h}, za0v.h[w12, 6:7]
    movaz {z4.s, z5.s}, za2h.s[w13, 0:1]
    movaz {z16.s, z17.s}, za3v.s[w15, 2:3]
    movt x0, zt0[8]
    bl sum
    add x25, x25, #1
    bl seed
    movt zt0[48], x6
    sclamp {z20.b - z23.b}, z7.b, z20.b
    sclamp {z20.d - z23.d}, z16.d, z23.d
    sclamp {z12.h - z15.h}, z5.h, z5.h
    bl sum
    add x25, x25, #1
    bl seed
    sclamp {z24.s - z27.s}, z27.s, z24.s
    sclamp {z18.b, z19.b}, z3.b, z15.b
    sclamp {z8.d, z9.d}, z19.d, z1.d
    sclamp {z4.h, z5.h}, z18.h, z17.h
    bl sum
    add x25, x25, #1
    bl seed
    sclamp {z24.s, z25.s}, z4.s, z18.s
    scvtf {z24.s - z27.s}, {z8.s - z11.s}
    scvtf {z8.s, z9.s}, {z14.s, z15.s}
    sdot za.d[w11, 0, vgx2], {z3.h, z4.h}, z6.h
    bl sum
    add x25, x25, #1
    bl seed
    sdot za.d[w8, 5, vgx2], {z20.h, z21.h}, z5.h[0]
    sdot za.d[w8, 2, vgx2], {z12.h, z13.h}, {z12.h, z13.h}
    sdot za.d[w9, 1, vgx4], {z5.h - z8.h}, z10.h
    sdot za.d[w8, 7, vgx4], {z4.h - z7.h}, z9.h[1]
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    sdot za.d[w8, 7, vgx4], {z24.h - z27.h}, {z8.h - z11.h}
    sdot za.s[w9, 2, vgx2], {z10.b, z11.b}, z0.b
    sdot za.s[w11, 2, vgx2], {z2.b, z3.b}, z8.b[2]
    sdot za.s[w8, 2, vgx2], {z20.b, z21.b}, {z8.b, z9.b}
    bl sum
    add x25, x25, #1
    bl seed
    sdot za.s[w11, 5, vgx2], {z16.h, z17.h}, z6.h
    sdot za.s[w9, 0, vgx2], {z14.h, z15.h}, z3.h[0]
    sdot za.s[w10, 0, vgx2], {z14.h, z15.h}, {z2.h, z3.h}
    sdot za.s[w8, 5, vgx4], {z18.b - z21.b}, z1.b
    bl sum
    add x25, x25, #1
    bl seed
    sdot za.s[w9, 1, vgx4], {z12.b - z15.b}, z4.b[3]
    sdot za.s[w9, 4, vgx4], {z8.b - z11.b}, {z24.b - z27.b}
    sdot za.s[w8, 6, vgx4], {z17.h - z20.h}, z11.h
    sdot za.s[w10, 0, vgx4], {z8.h - z11.h}, z15.h[3]
    bl sum
    add x25, x25, #1
    bl seed
    sdot za.s[w9, 0, vgx4], {z4.h - z7.h}, {z0.h - z3.h}
    sel {z0.b - z3.b}, pn11, {z0.b - z3.b}, {z16.b - z19.b}
    sel {z16.d - z19.d}, pn8, {z0.d - z3.d}, {z16.d - z19.d}
    sel {z20.h - z23.h}, pn8, {z4.h - z7.h}, {z8.h - z11.h}
    bl sum
    add x25, x25, #1
    bl seed
    sel {z8.s - z11.s}, pn14, {z12.s - z15.s}, {z0.s - z3.s}
    sel {z10.b, z11.b}, pn10, {z4.b, z5.b}, {z4.b, z5.b}
    sel {z6.d, z7.d}, pn14, {z12.d, z13.d}, {z4.d, z5.d}
    sel {z10.h, z11.h}, pn11, {z22.h, z23.h}, {z10.h, z11.h}
    bl sum
    add x25, x25, #1
    bl seed
    sel {z4.s, z5.s}, pn11, {z18.s, z19.s}, {z0.s, z1.s}
    smax {z24.b - z27.b}, {z24.b - z27.b}, z2.b
    smax {z4.b - z7.b}, {z4.b - z7.b}, {z12.b - z15.b}
    smax {z4.d - z7.d}, {z4.d - z7.d}, z0.d
    bl sum
    add x25, x25, #1
    bl seed
    smax {z20.d - z23.d}, {z20.d - z23.d}, {z20.d - z23.d}
    smax {z0.h - z3.h}, {z0.h - z3.h}, z5.h
    smax {z8.h - z11.h}, {z8.h - z11.h}, {z16.h - z19.h}
    smax {z20.s - z23.s}, {z20.s - z23.s}, z11.s
    bl sum
    add x25, x25, #1
    bl seed
    smax {z8.s - z11.s}, {z8.s - z11.s}, {z12.s - z15.s}
    smax {z4.b, z5.b}, {z4.b, z5.b}, z8.b
    smax {z10.b, z11.b}, {z10.b, z11.b}, {z12.b, z13.b}
    smax {z10.d, z11.d}, {z10.d, z11.d}, z0.d
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    smax {z14.d, z15.d}, {z14.d, z15.d}, {z0.d, z1.d}
    smax {z14.h, z15.h}, {z14.h, z15.h}, z11.h
    smax {z20.h, z21.h}, {z20.h, z21.h}, {z16.h, z17.h}
    smax {z8.s, z9.s}, {z8.s, z9.s}, z9.s
    bl sum
    add x25, x25, #1
    bl seed
    smax {z14.s, z15.s}, {z14.s, z15.s}, {z14.s, z15.s}
    smin {z16.b - z19.b}, {z16.b - z19.b}, z7.b
    smin {z8.b - z11.b}, {z8.b - z11.b}, {z24.b - z27.b}
    smin {z0.d - z3.d}, {z0.d - z3.d}, z5.d
    bl sum
    add x25, x25, #1
    bl seed
    smin {z16.d - z19.d}, {z16.d - z19.d}, {z24.d - z27.d}
    smin {z20.h - z23.h}, {z20.h - z23.h}, z11.h
    smin {z16.h - z19.h}, {z16.h - z19.h}, {z20.h - z23.h}
    smin {z4.s - z7.s}, {z4.s - z7.s}, z1.s
    bl sum
    add x25, x25, #1
    bl seed
    smin {z20.s - z23.s}, {z20.s - z23.s}, {z20.s - z23.s}
    smin {z22.b, z23.b}, {z22.b, z23.b}, z3.b
    smin {z6.b, z7.b}, {z6.b, z7.b}, {z20.b, z21.b}
    smin {z16.d, z17.d}, {z16.d, z17.d}, z2.d
    bl sum
    add x25, x25, #1
    bl seed
    smin {z12.d, z13.d}, {z12.d, z13.d}, {z16.d, z17.d}
    smin {z8.h, z9.h}, {z8.h, z9.h}, z12.h
    smin {z26.h, z27.h}, {z26.h, z27.h}, {z14.h, z15.h}
    smin {z0.s, z1.s}, {z0.s, z1.s}, z11.s
    bl sum
    add x25, x25, #1
    bl seed
    smin {z10.s, z11.s}, {z10.s, z11.s}, {z24.s, z25.s}
    smlal za.s[w11, 4:5, vgx2], {z19.h, z20.h}, z13.h
    smlal za.s[w9, 2:3, vgx2], {z12.h, z13.h}, z8.h[5]
    smlal za.s[w10, 4:5, vgx2], {z2.h, z3.h}, {z20.h, z21.h}
    bl sum
    add x25, x25, #1
    bl seed
    smlal za.s[w11, 4:5, vgx4], {z16.h - z19.h}, z10.h
    smlal za.s[w10, 2:3, vgx4], {z4.h - z7.h}, z4.h[4]
    smlal za.s[w8, 6:7, vgx4], {z4.h - z7.h}, {z12.h - z15.h}
    smlal za.s[w9, 12:13], z2.h, z12.h
    bl sum
    add x25, x25, #1
    bl seed
    smlal za.s[w10, 4:5], z16.h, z5.h[2]
    smlall za.d[w11, 4:7, vgx2], {z7.h, z8.h}, z5.h
    smlall za.d[w9, 0:3, vgx2], {z24.h, z25.h}, z13.h[7]
    smlall za.d[w8, 0:3, vgx2], {z8.h, z9.h}, {z16.h, z17.h}
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    smlall za.d[w9, 4:7, vgx4], {z21.h - z24.h}, z8.h
    smlall za.d[w8, 0:3, vgx4], {z0.h - z3.h}, z3.h[5]
    smlall za.d[w11, 0:3, vgx4], {z16.h - z19.h}, {z8.h - z11.h}
    smlall za.d[w11, 8:11], z2.h, z12.h
    bl sum
    add x25, x25, #1
    bl seed
    smlall za.d[w11, 0:3], z21.h, z15.h[5]
    smlall za.s[w10, 4:7, vgx2], {z9.b, z10.b}, z14.b
    smlall za.s[w9, 0:3, vgx2], {z26.b, z27.b}, z8.b[4]
    smlall za.s[w11, 0:3, vgx2], {z18.b, z19.b}, {z14.b, z15.b}
    bl sum
    add x25, x25, #1
    bl seed
    smlall za.s[w8, 0:3, vgx4], {z7.b - z10.b}, z4.b
    smlall za.s[w10, 4:7, vgx4], {z16.b - z19.b}, z2.b[7]
    smlall za.s[w10, 4:7, vgx4], {z16.b - z19.b}, {z20.b - z23.b}
    smlall za.s[w8, 12:15], z9.b, z0.b
    bl sum
    add x25, x25, #1
    bl seed
    smlall za.s[w8, 4:7], z17.b, z11.b[14]
    smlsl za.s[w9, 2:3, vgx2], {z20.h, z21.h}, z7.h
    smlsl za.s[w10, 4:5, vgx2], {z2.h, z3.h}, z6.h[2]
    smlsl za.s[w11, 6:7, vgx2], {z16.h, z17.h}, {z12.h, z13.h}
    bl sum
    add x25, x25, #1
    bl seed
    smlsl za.s[w11, 2:3, vgx4], {z6.h - z9.h}, z1.h
    smlsl za.s[w10, 0:1, vgx4], {z16.h - z19.h}, z0.h[5]
    smlsl za.s[w11, 6:7, vgx4], {z4.h - z7.h}, {z4.h - z7.h}
    smlsl za.s[w11, 14:15], z9.h, z13.h
    bl sum
    add x25, x25, #1
    bl seed
    smlsl za.s[w11, 2:3], z1.h, z15.h[1]
    smlsll za.d[w9, 0:3, vgx2], {z3.h, z4.h}, z11.h
    smlsll za.d[w10, 4:7, vgx2], {z0.h, z1.h}, z10.h[0]
    smlsll za.d[w8, 0:3, vgx2], {z14.h, z15.h}, {z2.h, z3.h}
    bl sum
    add x25, x25, #1
    bl seed
    smlsll za.d[w10, 0:3, vgx4], {z15.h - z18.h}, z0.h
    smlsll za.d[w9, 0:3, vgx4], {z24.h - z27.h}, z3.h[7]
    smlsll za.d[w9, 0:3, vgx4], {z20.h - z23.h}, {z12.h - z15.h}
    smlsll za.d[w11, 8:11], z13.h, z9.h
    bl sum
    add x25, x25, #1
    bl seed
    smlsll za.d[w10, 0:3], z4.h, z3.h[6]
    smlsll za.s[w9, 0:3, vgx2], {z2.b, z3.b}, z5.b
    smlsll za.s[w11, 0:3, vgx2], {z18.b, z19.b}, z9.b[11]
    smlsll za.s[w9, 4:7, vgx2], {z0.b, z1.b}, {z4.b, z5.b}
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    smlsll za.s[w8, 4:7, vgx4], {z8.b - z11.b}, z5.b
    smlsll za.s[w10, 4:7, vgx4], {z24.b - z27.b}, z13.b[6]
    smlsll za.s[w11, 4:7, vgx4], {z8.b - z11.b}, {z8.b - z11.b}
    smlsll za.s[w9, 4:7], z26.b, z10.b
    bl sum
    add x25, x25, #1
    bl seed
    smlsll za.s[w9, 4:7], z23.b, z1.b[9]
    sqcvt z16.b, {z0.s - z3.s}
    sqcvt z14.h, {z16.d - z19.d}
    sqcvt z27.h, {z24.s, z25.s}
    bl sum
    add x25, x25, #1
    bl seed
    sqcvtn z8.b, {z12.s - z15.s}
    sqcvtn z0.h, {z24.d - z27.d}
    sqcvtu z22.b, {z8.s - z11.s}
    sqcvtu z10.h, {z4.d - z7.d}
    bl sum
    add x25, x25, #1
    bl seed
    sqcvtu z15.h, {z12.s, z13.s}
    sqcvtun z7.b, {z16.s - z19.s}
    sqcvtun z2.h, {z12.d - z15.d}
    sqdmulh {z8.b - z11.b}, {z8.b - z11.b}, z12.b
    bl sum
    add x25, x25, #1
    bl seed
    sqdmulh {z20.b - z23.b}, {z20.b - z23.b}, {z0.b - z3.b}
    sqdmulh {z16.d - z19.d}, {z16.d - z19.d}, z15.d
    sqdmulh {z24.d - z27.d}, {z24.d - z27.d}, {z20.d - z23.d}
    sqdmulh {z24.h - z27.h}, {z24.h - z27.h}, z2.h
    bl sum
    add x25, x25, #1
    bl seed
    sqdmulh {z20.h - z23.h}, {z20.h - z23.h}, {z16.h - z19.h}
    sqdmulh {z8.s - z11.s}, {z8.s - z11.s}, z9.s
    sqdmulh {z0.s - z3.s}, {z0.s - z3.s}, {z12.s - z15.s}
    sqdmulh {z2.b, z3.b}, {z2.b, z3.b}, z8.b
    bl sum
    add x25, x25, #1
    bl seed
    sqdmulh {z26.b, z27.b}, {z26.b, z27.b}, {z24.b, z25.b}
    sqdmulh {z18.d, z19.d}, {z18.d, z19.d}, z1.d
    sqdmulh {z26.d, z27.d}, {z26.d, z27.d}, {z24.d, z25.d}
    sqdmulh {z8.h, z9.h}, {z8.h, z9.h}, z3.h
    bl sum
    add x25, x25, #1
    bl seed
    sqdmulh {z26.h, z27.h}, {z26.h, z27.h}, {z6.h, z7.h}
    sqdmulh {z24.s, z25.s}, {z24.s, z25.s}, z11.s
    sqdmulh {z10.s, z11.s}, {z10.s, z11.s}, {z10.s, z11.s}
    sqrshr z17.b, {z20.s - z23.s}, #0x19
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    sqrshr z9.h, {z4.d - z7.d}, #0x2
    sqrshr z16.h, {z4.s, z5.s}, #0x3
    sqrshrn z21.b, {z24.s - z27.s}, #0x9
    sqrshrn z2.h, {z24.d - z27.d}, #0x36
    bl sum
    add x25, x25, #1
    bl seed
    sqrshrn z27.h, {z4.s, z5.s}, #0x4
    sqrshru z13.b, {z4.s - z7.s}, #0x20
    sqrshru z16.h, {z24.d - z27.d}, #0x3a
    sqrshru z22.h, {z16.s, z17.s}, #0xb
    bl sum
    add x25, x25, #1
    bl seed
    sqrshrun z18.b, {z20.s - z23.s}, #0x1a
    sqrshrun z25.h, {z24.d - z27.d}, #0x2d
    sqrshrun z23.h, {z8.s, z9.s}, #0x8
    srshl {z16.b - z19.b}, {z16.b - z19.b}, z3.b
    bl sum
    add x25, x25, #1
    bl seed
    srshl {z8.b - z11.b}, {z8.b - z11.b}, {z20.b - z23.b}
    srshl {z20.d - z23.d}, {z20.d - z23.d}, z9.d
    srshl {z0.d - z3.d}, {z0.d - z3.d}, {z24.d - z27.d}
    srshl {z0.h - z3.h}, {z0.h - z3.h}, z7.h
    bl sum
    add x25, x25, #1
    bl seed
    srshl {z4.h - z7.h}, {z4.h - z7.h}, {z4.h - z7.h}
    srshl {z12.s - z15.s}, {z12.s - z15.s}, z14.s
    srshl {z4.s - z7.s}, {z4.s - z7.s}, {z20.s - z23.s}
    srshl {z2.b, z3.b}, {z2.b, z3.b}, z0.b
    bl sum
    add x25, x25, #1
    bl seed
    srshl {z16.b, z17.b}, {z16.b, z17.b}, {z6.b, z7.b}
    srshl {z14.d, z15.d}, {z14.d, z15.d}, z5.d
    srshl {z14.d, z15.d}, {z14.d, z15.d}, {z6.d, z7.d}
    srshl {z4.h, z5.h}, {z4.h, z5.h}, z15.h
    bl sum
    add x25, x25, #1
    bl seed
    srshl {z20.h, z21.h}, {z20.h, z21.h}, {z26.h, z27.h}
    srshl {z26.s, z27.s}, {z26.s, z27.s}, z8.s
    srshl {z22.s, z23.s}, {z22.s, z23.s}, {z22.s, z23.s}
    st1b {z2.b, z6.b, z10.b, z14.b}, pn11, [x10, #0xc, mul vl]
    bl sum
    add x25, x25, #1
    bl seed
    st1b {z1.b, z5.b, z9.b, z13.b}, pn8, [x10]
    st1b {z5.b, z13.b}, pn9, [x10, #0xe, mul vl]
    st1b {z6.b, z14.b}, pn8, [x10, x11]
    st1b {z16.b, z24.b}, pn14, [x10]
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    st1d {z2.d, z6.d, z10.d, z14.d}, pn10, [x10, #-32, mul vl]
    st1d {z2.d, z6.d, z10.d, z14.d}, pn10, [x10, x11, lsl #3]
    st1d {z7.d, z15.d}, pn9, [x10, #0x4, mul vl]
    st1d {z4.d, z12.d}, pn12, [x10, x11, lsl #3]
    bl sum
    add x25, x25, #1
    bl seed
    st1d {za5h.d[w12, 1]}, p1, [x10]
    st1h {z1.h, z5.h, z9.h, z13.h}, pn8, [x10, #0x8, mul vl]
    st1h {z0.h, z4.h, z8.h, z12.h}, pn8, [x10, x11, lsl #1]
    st1h {z7.h, z15.h}, pn12, [x10, #0xa, mul vl]
    bl sum
    add x25, x25, #1
    bl seed
    st1h {z6.h, z14.h}, pn15, [x10, x11, lsl #1]
    st1w {z0.s, z4.s, z8.s, z12.s}, pn12, [x10, #0x4, mul vl]
    st1w {z0.s, z4.s, z8.s, z12.s}, pn9, [x10, x11, lsl #2]
    st1w {z3.s, z11.s}, pn9, [x10, #0x2, mul vl]
    bl sum
    add x25, x25, #1
    bl seed
    st1w {z19.s, z27.s}, pn13, [x10, x11, lsl #2]
    stnt1b {z3.b, z7.b, z11.b, z15.b}, pn12, [x10, #0x1c, mul vl]
    stnt1b {z1.b, z5.b, z9.b, z13.b}, pn15, [x10, x11]
    stnt1b {z19.b, z27.b}, pn11, [x10, #0x4, mul vl]
    bl sum
    add x25, x25, #1
    bl seed
    stnt1b {z0.b, z8.b}, pn14, [x10, x11]
    stnt1b {z6.b, z14.b}, pn11, [x10]
    stnt1d {z2.d, z6.d, z10.d, z14.d}, pn14, [x10, #-8, mul vl]
    stnt1d {z1.d, z5.d, z9.d, z13.d}, pn14, [x10, x11, lsl #3]
    bl sum
    add x25, x25, #1
    bl seed
    stnt1d {z5.d, z13.d}, pn15, [x10, #0x8, mul vl]
    stnt1d {z6.d, z14.d}, pn10, [x10, x11, lsl #3]
    stnt1h {z3.h, z7.h, z11.h, z15.h}, pn12, [x10, #-28, mul vl]
    stnt1h {z1.h, z5.h, z9.h, z13.h}, pn13, [x10, x11, lsl #1]
    bl sum
    add x25, x25, #1
    bl seed
    stnt1h {z2.h, z6.h, z10.h, z14.h}, pn10, [x10]
    stnt1h {z18.h, z26.h}, pn11, [x10, #-6, mul vl]
    stnt1h {z5.h, z13.h}, pn8, [x10, x11, lsl #1]
    stnt1w {z0.s, z4.s, z8.s, z12.s}, pn13, [x10, #-16, mul vl]
    bl sum
    add x25, x25, #1
    bl seed
    stnt1w {z2.s, z6.s, z10.s, z14.s}, pn10, [x10, x11, lsl #2]
    stnt1w {z4.s, z12.s}, pn14, [x10, #-16, mul vl]
    stnt1w {z7.s, z15.s}, pn10, [x10, x11, lsl #2]
    str zt0, [x10]
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    sub za.d[w9, 6, vgx2], {z4.d, z5.d}
    sub za.d[w8, 4, vgx2], {z22.d, z23.d}, z2.d
    sub za.d[w9, 5, vgx2], {z20.d, z21.d}, {z6.d, z7.d}
    sub za.d[w9, 1, vgx4], {z0.d - z3.d}
    bl sum
    add x25, x25, #1
    bl seed
    sub za.d[w8, 4, vgx4], {z2.d - z5.d}, z9.d
    sub za.d[w8, 2, vgx4], {z24.d - z27.d}, {z12.d - z15.d}
    sub za.s[w9, 1, vgx2], {z2.s, z3.s}
    sub za.s[w10, 4, vgx2], {z6.s, z7.s}, z10.s
    bl sum
    add x25, x25, #1
    bl seed
    sub za.s[w8, 3, vgx2], {z26.s, z27.s}, {z18.s, z19.s}
    sub za.s[w10, 7, vgx4], {z12.s - z15.s}
    sub za.s[w8, 4, vgx4], {z11.s - z14.s}, z0.s
    sub za.s[w10, 6, vgx4], {z20.s - z23.s}, {z12.s - z15.s}
    bl sum
    add x25, x25, #1
    bl seed
    sudot za.s[w10, 1, vgx2], {z6.b, z7.b}, z5.b
    sudot za.s[w10, 2, vgx2], {z0.b, z1.b}, z6.b[1]
    sudot za.s[w8, 7, vgx4], {z13.b - z16.b}, z2.b
    sudot za.s[w11, 1, vgx4], {z8.b - z11.b}, z14.b[2]
    bl sum
    add x25, x25, #1
    bl seed
    sumlall za.s[w9, 0:3, vgx2], {z22.b, z23.b}, z12.b
    sumlall za.s[w10, 4:7, vgx2], {z12.b, z13.b}, z15.b[15]
    sumlall za.s[w8, 0:3, vgx4], {z24.b - z27.b}, z3.b
    sumlall za.s[w11, 4:7, vgx4], {z16.b - z19.b}, z7.b[7]
    bl sum
    add x25, x25, #1
    bl seed
    sumlall za.s[w8, 8:11], z26.b, z11.b[9]
    sunpk {z0.d - z3.d}, {z8.s, z9.s}
    sunpk {z4.h - z7.h}, {z20.b, z21.b}
    sunpk {z16.s - z19.s}, {z18.h, z19.h}
    bl sum
    add x25, x25, #1
    bl seed
    sunpk {z20.d, z21.d}, z3.s
    sunpk {z22.h, z23.h}, z26.b
    sunpk {z22.s, z23.s}, z20.h
    suvdot za.s[w11, 4, vgx4], {z8.b - z11.b}, z3.b[3]
    bl sum
    add x25, x25, #1
    bl seed
    svdot za.d[w11, 1, vgx4], {z12.h - z15.h}, z15.h[0]
    svdot za.s[w8, 5, vgx2], {z8.h, z9.h}, z12.h[0]
    svdot za.s[w11, 5, vgx4], {z24.b - z27.b}, z13.b[2]
    uclamp {z16.b - z19.b}, z12.b, z21.b
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    uclamp {z12.d - z15.d}, z2.d, z20.d
    uclamp {z24.h - z27.h}, z1.h, z3.h
    uclamp {z20.s - z23.s}, z0.s, z22.s
    uclamp {z0.b, z1.b}, z10.b, z6.b
    bl sum
    add x25, x25, #1
    bl seed
    uclamp {z18.d, z19.d}, z19.d, z7.d
    uclamp {z26.h, z27.h}, z5.h, z6.h
    uclamp {z26.s, z27.s}, z24.s, z24.s
    ucvtf {z8.s - z11.s}, {z4.s - z7.s}
    bl sum
    add x25, x25, #1
    bl seed
    ucvtf {z26.s, z27.s}, {z22.s, z23.s}
    udot za.d[w11, 7, vgx2], {z1.h, z2.h}, z9.h
    udot za.d[w11, 7, vgx2], {z26.h, z27.h}, z3.h[0]
    udot za.d[w11, 6, vgx2], {z16.h, z17.h}, {z24.h, z25.h}
    bl sum
    add x25, x25, #1
    bl seed
    udot za.d[w9, 3, vgx4], {z19.h - z22.h}, z5.h
    udot za.d[w8, 2, vgx4], {z8.h - z11.h}, z12.h[0]
    udot za.d[w10, 5, vgx4], {z4.h - z7.h}, {z0.h - z3.h}
    udot za.s[w10, 2, vgx2], {z22.b, z23.b}, z4.b
    bl sum
    add x25, x25, #1
    bl seed
    udot za.s[w10, 7, vgx2], {z8.b, z9.b}, z10.b[1]
    udot za.s[w10, 4, vgx2], {z8.b, z9.b}, {z8.b, z9.b}
    udot za.s[w8, 6, vgx2], {z26.h, z27.h}, z5.h
    udot za.s[w9, 2, vgx2], {z2.h, z3.h}, z0.h[3]
    bl sum
    add x25, x25, #1
    bl seed
    udot za.s[w10, 3, vgx2], {z26.h, z27.h}, {z0.h, z1.h}
    udot za.s[w10, 1, vgx4], {z8.b - z11.b}, z3.b
    udot za.s[w10, 3, vgx4], {z24.b - z27.b}, z8.b[1]
    udot za.s[w11, 2, vgx4], {z16.b - z19.b}, {z8.b - z11.b}
    bl sum
    add x25, x25, #1
    bl seed
    udot za.s[w8, 5, vgx4], {z22.h - z25.h}, z10.h
    udot za.s[w10, 0, vgx4], {z8.h - z11.h}, z6.h[1]
    udot za.s[w9, 3, vgx4], {z4.h - z7.h}, {z16.h - z19.h}
    umax {z12.b - z15.b}, {z12.b - z15.b}, z4.b
    bl sum
    add x25, x25, #1
    bl seed
    umax {z20.b - z23.b}, {z20.b - z23.b}, {z8.b - z11.b}
    umax {z24.d - z27.d}, {z24.d - z27.d}, z3.d
    umax {z12.d - z15.d}, {z12.d - z15.d}, {z24.d - z27.d}
    umax {z24.h - z27.h}, {z24.h - z27.h}, z1.h
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    umax {z20.h - z23.h}, {z20.h - z23.h}, {z12.h - z15.h}
    umax {z4.s - z7.s}, {z4.s - z7.s}, z9.s
    umax {z20.s - z23.s}, {z20.s - z23.s}, {z20.s - z23.s}
    umax {z0.b, z1.b}, {z0.b, z1.b}, z5.b
    bl sum
    add x25, x25, #1
    bl seed
    umax {z16.b, z17.b}, {z16.b, z17.b}, {z18.b, z19.b}
    umax {z10.d, z11.d}, {z10.d, z11.d}, z2.d
    umax {z24.d, z25.d}, {z24.d, z25.d}, {z26.d, z27.d}
    umax {z8.h, z9.h}, {z8.h, z9.h}, z7.h
    bl sum
    add x25, x25, #1
    bl seed
    umax {z22.h, z23.h}, {z22.h, z23.h}, {z2.h, z3.h}
    umax {z4.s, z5.s}, {z4.s, z5.s}, z12.s
    umax {z6.s, z7.s}, {z6.s, z7.s}, {z10.s, z11.s}
    umin {z0.b - z3.b}, {z0.b - z3.b}, z12.b
    bl sum
    add x25, x25, #1
    bl seed
    umin {z12.b - z15.b}, {z12.b - z15.b}, {z0.b - z3.b}
    umin {z4.d - z7.d}, {z4.d - z7.d}, z7.d
    umin {z0.d - z3.d}, {z0.d - z3.d}, {z20.d - z23.d}
    umin {z0.h - z3.h}, {z0.h - z3.h}, z13.h
    bl sum
    add x25, x25, #1
    bl seed
    umin {z4.h - z7.h}, {z4.h - z7.h}, {z0.h - z3.h}
    umin {z24.s - z27.s}, {z24.s - z27.s}, z8.s
    umin {z20.s - z23.s}, {z20.s - z23.s}, {z20.s - z23.s}
    umin {z26.b, z27.b}, {z26.b, z27.b}, z10.b
    bl sum
    add x25, x25, #1
    bl seed
    umin {z20.b, z21.b}, {z20.b, z21.b}, {z4.b, z5.b}
    umin {z22.d, z23.d}, {z22.d, z23.d}, z15.d
    umin {z6.d, z7.d}, {z6.d, z7.d}, {z26.d, z27.d}
    umin {z6.h, z7.h}, {z6.h, z7.h}, z12.h
    bl sum
    add x25, x25, #1
    bl seed
    umin {z14.h, z15.h}, {z14.h, z15.h}, {z20.h, z21.h}
    umin {z14.s, z15.s}, {z14.s, z15.s}, z1.s
    umin {z8.s, z9.s}, {z8.s, z9.s}, {z2.s, z3.s}
    umlal za.s[w11, 4:5, vgx2], {z1.h, z2.h}, z1.h
    bl sum
    add x25, x25, #1
    bl seed
    umlal za.s[w9, 4:5, vgx2], {z24.h, z25.h}, z1.h[6]
    umlal za.s[w8, 2:3, vgx2], {z12.h, z13.h}, {z18.h, z19.h}
    umlal za.s[w10, 4:5, vgx4], {z17.h - z20.h}, z1.h
    umlal za.s[w10, 0:1, vgx4], {z0.h - z3.h}, z12.h[1]
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    umlal za.s[w10, 6:7, vgx4], {z0.h - z3.h}, {z4.h - z7.h}
    umlal za.s[w8, 12:13], z26.h, z8.h
    umlal za.s[w11, 2:3], z12.h, z9.h[6]
    umlall za.d[w10, 0:3, vgx2], {z6.h, z7.h}, z4.h
    bl sum
    add x25, x25, #1
    bl seed
    umlall za.d[w10, 0:3, vgx2], {z18.h, z19.h}, z7.h[5]
    umlall za.d[w8, 0:3, vgx2], {z0.h, z1.h}, {z26.h, z27.h}
    umlall za.d[w9, 0:3, vgx4], {z7.h - z10.h}, z12.h
    umlall za.d[w10, 4:7, vgx4], {z4.h - z7.h}, z6.h[5]
    bl sum
    add x25, x25, #1
    bl seed
    umlall za.d[w10, 0:3, vgx4], {z24.h - z27.h}, {z4.h - z7.h}
    umlall za.d[w8, 12:15], z16.h, z12.h
    umlall za.d[w9, 4:7], z1.h, z4.h[7]
    umlall za.s[w10, 4:7, vgx2], {z5.b, z6.b}, z13.b
    bl sum
    add x25, x25, #1
    bl seed
    umlall za.s[w9, 4:7, vgx2], {z6.b, z7.b}, z1.b[14]
    umlall za.s[w11, 0:3, vgx2], {z8.b, z9.b}, {z0.b, z1.b}
    umlall za.s[w10, 0:3, vgx4], {z7.b - z10.b}, z11.b
    umlall za.s[w10, 0:3, vgx4], {z24.b - z27.b}, z1.b[0]
    bl sum
    add x25, x25, #1
    bl seed
    umlall za.s[w9, 0:3, vgx4], {z12.b - z15.b}, {z12.b - z15.b}
    umlall za.s[w11, 0:3], z27.b, z4.b
    umlall za.s[w9, 0:3], z26.b, z5.b[6]
    umlsl za.s[w8, 2:3, vgx2], {z12.h, z13.h}, z5.h
    bl sum
    add x25, x25, #1
    bl seed
    umlsl za.s[w10, 4:5, vgx2], {z12.h, z13.h}, z5.h[4]
    umlsl za.s[w10, 6:7, vgx2], {z6.h, z7.h}, {z4.h, z5.h}
    umlsl za.s[w9, 6:7, vgx4], {z22.h - z25.h}, z3.h
    umlsl za.s[w11, 0:1, vgx4], {z16.h - z19.h}, z8.h[6]
    bl sum
    add x25, x25, #1
    bl seed
    umlsl za.s[w8, 4:5, vgx4], {z20.h - z23.h}, {z4.h - z7.h}
    umlsl za.s[w8, 4:5], z9.h, z11.h
    umlsl za.s[w8, 14:15], z4.h, z12.h[0]
    umlsll za.d[w9, 4:7, vgx2], {z13.h, z14.h}, z5.h
    bl sum
    add x25, x25, #1
    bl seed
    umlsll za.d[w11, 0:3, vgx2], {z16.h, z17.h}, z8.h[1]
    umlsll za.d[w10, 0:3, vgx2], {z10.h, z11.h}, {z18.h, z19.h}
    umlsll za.d[w10, 0:3, vgx4], {z20.h - z23.h}, z3.h
    umlsll za.d[w11, 4:7, vgx4], {z16.h - z19.h}, z11.h[6]
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    umlsll za.d[w11, 0:3, vgx4], {z8.h - z11.h}, {z24.h - z27.h}
    umlsll za.d[w9, 4:7], z6.h, z8.h
    umlsll za.d[w11, 4:7], z8.h, z4.h[0]
    umlsll za.s[w10, 0:3, vgx2], {z17.b, z18.b}, z0.b
    bl sum
    add x25, x25, #1
    bl seed
    umlsll za.s[w10, 4:7, vgx2], {z26.b, z27.b}, z4.b[2]
    umlsll za.s[w11, 4:7, vgx2], {z16.b, z17.b}, {z6.b, z7.b}
    umlsll za.s[w8, 4:7, vgx4], {z11.b - z14.b}, z4.b
    umlsll za.s[w11, 4:7, vgx4], {z24.b - z27.b}, z13.b[8]
    bl sum
    add x25, x25, #1
    bl seed
    umlsll za.s[w10, 4:7, vgx4], {z16.b - z19.b}, {z20.b - z23.b}
    umlsll za.s[w11, 0:3], z19.b, z12.b
    umlsll za.s[w8, 0:3], z4.b, z5.b[1]
    uqcvt z18.b, {z8.s - z11.s}
    bl sum
    add x25, x25, #1
    bl seed
    uqcvt z11.h, {z24.d - z27.d}
    uqcvt z13.h, {z14.s, z15.s}
    uqcvtn z8.b, {z0.s - z3.s}
    uqcvtn z6.h, {z24.d - z27.d}
    bl sum
    add x25, x25, #1
    bl seed
    uqrshr z13.b, {z24.s - z27.s}, #0x15
    uqrshr z14.h, {z12.d - z15.d}, #0x25
    uqrshr z16.h, {z4.s, z5.s}, #0x8
    uqrshrn z4.b, {z4.s - z7.s}, #0xc
    bl sum
    add x25, x25, #1
    bl seed
    uqrshrn z3.h, {z4.d - z7.d}, #0x2d
    uqrshrn z22.h, {z10.s, z11.s}, #0xd
    urshl {z8.b - z11.b}, {z8.b - z11.b}, z3.b
    urshl {z24.b - z27.b}, {z24.b - z27.b}, {z4.b - z7.b}
    bl sum
    add x25, x25, #1
    bl seed
    urshl {z12.d - z15.d}, {z12.d - z15.d}, z0.d
    urshl {z0.d - z3.d}, {z0.d - z3.d}, {z4.d - z7.d}
    urshl {z20.h - z23.h}, {z20.h - z23.h}, z9.h
    urshl {z24.h - z27.h}, {z24.h - z27.h}, {z4.h - z7.h}
    bl sum
    add x25, x25, #1
    bl seed
    urshl {z4.s - z7.s}, {z4.s - z7.s}, z6.s
    urshl {z8.s - z11.s}, {z8.s - z11.s}, {z20.s - z23.s}
    urshl {z8.b, z9.b}, {z8.b, z9.b}, z14.b
    urshl {z12.b, z13.b}, {z12.b, z13.b}, {z16.b, z17.b}
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    urshl {z20.d, z21.d}, {z20.d, z21.d}, z7.d
    urshl {z12.d, z13.d}, {z12.d, z13.d}, {z14.d, z15.d}
    urshl {z10.h, z11.h}, {z10.h, z11.h}, z4.h
    urshl {z24.h, z25.h}, {z24.h, z25.h}, {z4.h, z5.h}
    bl sum
    add x25, x25, #1
    bl seed
    urshl {z24.s, z25.s}, {z24.s, z25.s}, z10.s
    urshl {z20.s, z21.s}, {z20.s, z21.s}, {z8.s, z9.s}
    usdot za.s[w9, 5, vgx2], {z23.b, z24.b}, z9.b
    usdot za.s[w10, 1, vgx2], {z2.b, z3.b}, z12.b[2]
    bl sum
    add x25, x25, #1
    bl seed
    usdot za.s[w9, 7, vgx2], {z0.b, z1.b}, {z22.b, z23.b}
    usdot za.s[w11, 4, vgx4], {z6.b - z9.b}, z2.b
    usdot za.s[w11, 5, vgx4], {z0.b - z3.b}, z8.b[2]
    usdot za.s[w10, 1, vgx4], {z16.b - z19.b}, {z4.b - z7.b}
    bl sum
    add x25, x25, #1
    bl seed
    usmlall za.s[w8, 4:7, vgx2], {z20.b, z21.b}, z7.b
    usmlall za.s[w11, 4:7, vgx2], {z10.b, z11.b}, z10.b[12]
    usmlall za.s[w8, 4:7, vgx2], {z6.b, z7.b}, {z4.b, z5.b}
    usmlall za.s[w9, 0:3, vgx4], {z20.b - z23.b}, z14.b
    bl sum
    add x25, x25, #1
    bl seed
    usmlall za.s[w9, 4:7, vgx4], {z8.b - z11.b}, z14.b[9]
    usmlall za.s[w10, 4:7, vgx4], {z8.b - z11.b}, {z20.b - z23.b}
    usmlall za.s[w8, 0:3], z3.b, z11.b
    usmlall za.s[w8, 8:11], z23.b, z5.b[7]
    bl sum
    add x25, x25, #1
    bl seed
    usvdot za.s[w9, 5, vgx4], {z20.b - z23.b}, z4.b[0]
    uunpk {z4.d - z7.d}, {z20.s, z21.s}
    uunpk {z12.h - z15.h}, {z18.b, z19.b}
    uunpk {z24.s - z27.s}, {z2.h, z3.h}
    bl sum
    add x25, x25, #1
    bl seed
    uunpk {z14.d, z15.d}, z3.s
    uunpk {z0.h, z1.h}, z3.b
    uunpk {z20.s, z21.s}, z18.h
    uvdot za.d[w11, 6, vgx4], {z8.h - z11.h}, z6.h[0]
    bl sum
    add x25, x25, #1
    bl seed
    uvdot za.s[w8, 5, vgx2], {z10.h, z11.h}, z6.h[0]
    uvdot za.s[w8, 4, vgx4], {z16.b - z19.b}, z6.b[3]
    uzp {z20.b - z23.b}, {z12.b - z15.b}
    uzp {z0.h - z3.h}, {z0.h - z3.h}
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
    add x16, x16, x0, lsl #4
    ldr x17, =flags
    and x0, x25, #1
    add x17, x17, x0, lsl #5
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
    mov w12, #0
1:  ldr za[w12, 0], [x16]
    add x16, x16, #16
    add w12, w12, #1
    cmp w12, #16
    b.ne 1b
    sub x16, x16, #256
    ldr zt0, [x16]
    mov w13, #6
    mov w14, #11
    mov w15, #1
    ldr x10, =buffer + 1024
    mov x11, #5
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
    add x16, x16, #448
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
    add x16, x16, #32
    mov w12, #0
1:  str za[w12, 0], [x16]
    add x16, x16, #16
    add w12, w12, #1
    cmp w12, #16
    b.ne 1b
    str zt0, [x16]
    ldr x16, =saved
    ldr x17, =saved + 880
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
    .quad 0xee84c859bd235b87, 0x534c447a4e3ff672, 0xaa851d7943dcb150, 0x1d0500a5e8b6f7e7
    .quad 0x8c1efe92c7fba38f, 0x52ffc4c8dda71def, 0xf10b71ddf470765f, 0x2b3b5820e96fb4b3
    .quad 0x328b8c103c229656, 0xd0e758d5d2c749da, 0xad70244796a66f66, 0xd6a7562fd43fd235
    .quad 0xb5cf77e749027e7e, 0xac5cfd74d1531fc1, 0xe1cbda5aa163e792, 0x6d97431b1a98118f
    .quad 0x73cf4d9951922441, 0xeaa8bb208da56f5c, 0x16b19683686adc41, 0xdc1a7d13fcb2670
    .quad 0x93f801793564a4d4, 0xba0d204211256a9e, 0x634a31974ca457ed, 0xe0819c25b09ddb3d
    .quad 0x4ae5975c8411ecc4, 0xb9d864ad02188b5b, 0xc88957e5c35b36f4, 0x27f9179defed406
    .quad 0x63cc1c95e746894a, 0xe433b6cb0c38de5f, 0x9b2c9c60a908bde6, 0xc803fd923ee2fa73
    .quad 0xe171198da5c245ed, 0xfe3d4d0ac1e392cb, 0x4eb54c5ea022d24a, 0x43940577e09bf99f
    .quad 0xa1ba2de2f2a9c3d4, 0xd6a1eb18c678a158, 0x802801fc53513eb4, 0x96503f9b9597b6d9
    .quad 0xd213b3e13a1ad77f, 0xc653d2bb01b25cdd, 0x8a2529288997f44c, 0x697b3b8620c5e7ca
    .quad 0xd64946bacb8bd5b5, 0xbc6d7df3e3053964, 0x35e783397df6156f, 0xbb5a87ae82c98983
    .quad 0xa591a31a7b329918, 0x83ee513d17f3c007, 0x75400b9effba0e3c, 0x1d0fd818146e0328
    .quad 0xd6ef21457b5917bb, 0xa253c41200a7a20a, 0x2265786beca6e0e, 0xe94d052cdbbd1c7f
    .quad 0x9ec5551d53bcb5c4, 0x767273caa0a8c822, 0x87b0dffe9a255aa0, 0x39adca7a8de10001
    .quad 0x7521859e9998af8c, 0x9592049e4d565182, 0x62ec632e1e857a15, 0x67beb050dd517930
    .quad 0xc66fcc49d4ab193c, 0x5d33e1aa03dd84a0, 0x6a42e1c13e9ef61d, 0x3a593de5c15e7e51
    .quad 0xcb18e87abf82a9dd, 0xd9ddf33454f92703, 0xe556a671a1d4057e, 0x1b48ee22bfb4251
    .quad 0x2e41136b33d723d3, 0x3514f811c84576a5, 0x781abe0d6c53088a, 0x192ccd5948ad4315
    .quad 0x96a5c2c7dd3496bd, 0x7c4a94b214ba943c, 0x990f88b478ed5c42, 0xa9b7b531d2034462
    .quad 0x415a986031ac1738, 0x3d476efe42fe2cfc, 0x19c2392922d9bbd1, 0x225f427e9e36d43b
    .quad 0xd90f10a87172b834, 0x87db7ed366839e70, 0x4447108561998525, 0x477f8c879b0a7dee
    .quad 0xe19cc9969ef61f48, 0x82e83b9290e14e38, 0x20b29be130f9b62a, 0xacd37989231f1c0b
    .quad 0xd9cc9125884a6252, 0x6893a5119107613, 0x2827abcb09fcbe20, 0xea1a056e156b4bdc
    .quad 0xb20c6f8149ad11f5, 0x2df8a4de7b06b04c, 0x8574efe6ee91af9e, 0x4d18485644031a0f
    .quad 0x2516b362e3e3f128, 0x83549c434c1b4b2e, 0x1d16d8042a1dcd90, 0x4e1a715e0ec26253
    .quad 0x6b682688fd2d35a0, 0x9de18338a20f3ad2, 0xdcf9343c7e53fd07, 0x663d54e1a5980989
    .quad 0xc10ad9569d65bee5, 0x8dcc6df5870abbda, 0x644e35d34d5bb40c, 0xa28258020f7b2996
    .quad 0x3915721dc1d974e5, 0x8d9014515af464fb, 0xaec1316b1eaa0dfa, 0x20f60118ec2f3745
    .quad 0x18fd890f654b2d3a, 0xdaa0d66ac300d234, 0x56fc1b30db7f11b0, 0x3e2c45fc3913950e
    .quad 0xd7f950f10c15fc04, 0xa178170ff8f501df, 0xd8301603197bd9ca, 0x4260b673461e18a6
    .quad 0xa9969edaeb85715, 0xc8b723820b9652cf, 0xc5519d811162c96e, 0x67ceb1cb5742c651
    .quad 0xaaae1def6c104102, 0x16f6ef475942e04e, 0xab9773aa00733951, 0x3df350d511d71e9b
    .quad 0xc72a1559b38a4302, 0x7747f76c2a4a2a88, 0x2354cd87322783e, 0x2353e80946bc866e
    .quad 0x40c55dcd23b1d85c, 0x48755bd93dc10e20, 0x803c7c77d686bb4e, 0x322c1cd6e379c3ac
    .quad 0x9957309d8e2cbb08, 0xf761124a7369b6a2, 0xbd60980aa23e55c2, 0x49a771457c41edcf
    .quad 0x5161fe74ef2223e2, 0x95654199fb56cd26, 0xda9044a89d73eee9, 0xaedce3707f75045e
    .quad 0x60da5e269d06b8fb, 0x87796b392a952455, 0x95dc345bedbd7a07, 0x76109a2989ab423d
    .quad 0x77b9ef1134001abd, 0x487f62ed2b1d18, 0xefbbff20f7765a6, 0x8c8269973c7c990e
    .quad 0xfc4bca473d378878, 0x6dad9db518f4deed, 0x5abe2c1187e7e1ee, 0xf60afe5b2b461100
    .quad 0xfe4d0ddf7ee58659, 0x981d8db62d4ab72c, 0xc8ed99fc5fa83512, 0x5ff9bfecf4d11afe
    .quad 0xe763c6445b6e0945, 0x48a89081b3771a1, 0x999338d006e1e544, 0xb2e0d80344eb27cd
    .quad 0x7110dbde5b70537a, 0x1a2b8368496c11dc, 0xcb4274d5eb3b597e, 0x14c470a9e1a5d089
    .quad 0x88dbfcb866dcbc70, 0x98027d0faee97983, 0xfa71297949f289ac, 0xdc8c0a82c9fa595c
    .quad 0x9b76e3a3de7e5904, 0x147294ab0fc30474, 0x150b42ad1ab36f75, 0x39346a3037e00af0
    .quad 0x247b7e96b0eb5d9, 0x392e14642618689f, 0x73b83d4f90319ed2, 0x992a4f3a29de3fe1
    .quad 0x15fb3562a67f61b, 0x29980e369a19ab99, 0xacb25566f7aa66b6, 0x5db3ff0232fe258d
    .quad 0x2d26ff76ec35c012, 0xd8c559a755d3496d, 0xb3b70f82d6dc6f36, 0x87a078050bd4e1b1
    .quad 0xa7a40a37f5901ea2, 0xccea9b8df6b89bde, 0xde505c9aa4861afa, 0x4eecdd34969c979b
    .quad 0xb0fda750eeb35d71, 0x7f688dd8e727680e, 0x5da0d137a40b0bfb, 0x403633890067cda5
    .quad 0x3145e5d920bea1b5, 0x2075d77b61bbf35d, 0x80ec73b5d299a123, 0x5cf872033405f819
    .quad 0xe10468ffccf0f259, 0xd25e61f209255c93, 0xb7be2783d7f54639, 0x984c17b7e7762c40
    .quad 0x97b3d4ef738127c8, 0xb46fb81b41c7b629, 0x2a7e6d0e770b8ca7, 0x261b0fc9deb2a3a4
    .quad 0xf30e9f3e163bf0b4, 0x7da96c87c57097ba, 0x71d02bcc325c2b1f, 0x63a077963fecc21a
    .quad 0xabb670df181d0c62, 0x20b644b28763fbd6, 0x1bee02590e5ba31c, 0xbfc5e36d230cc721
    .quad 0x6cbd7811ba723a24, 0xc00c5afd30716795, 0x51e9b157090615b0, 0x8138ac551df85693
    .quad 0x4ce65de527df6bed, 0x842b1ea04b21f967, 0x8f44d919657986ca, 0xf6aa0a55beb3e9f6
    .quad 0xf6bd392a1b67e954, 0x7858e363166891ee, 0xa1fa9422204ec52b, 0xc2ce1fcc2ce09d8
    .quad 0x82575c141d098e53, 0x59e4c4f3e424b580, 0xa6ceaae8e128fc04, 0x7754c27ac057620c
    .quad 0x36ea0005a5c5a5cc, 0x69ad90be615b9b96, 0x5893713b21e5e5c9, 0xcb8170ab5b7f620f
    .quad 0x7c28f6a4a684cebd, 0x78e1830e6e44e385, 0x910bc7986a7c2a92, 0xc30057742209814d
    .quad 0x256c321fd638a770, 0x3d8d2e62f3e039f, 0xdbae696bc84d0052, 0x8eb10bcf378adbc7
    .quad 0xa7ae09cf9b0b028f, 0xf9166d5a4c42e0fc, 0x26ad9f5446c838e4, 0x3bde0dbfef381e33
    .quad 0xe88576c8b0545006, 0x138359bd4811a8fa, 0xa7ab6b902d06b9eb, 0xc6434e04bda8d14b
data:
    .quad 0xc1b2e148beea7efa, 0x4186a3d73fc00000, 0x7e014049c70fc36a, 0xd4194100c0e036af
    .quad 0xffffff082dff937f, 0x20ff927f04ff7f07, 0x4047fb645a1cac08, 0xe05a7e0eff09e34f
    .quad 0xc1c9eb853fc00000, 0x7f80000080000000, 0x4612c1c841009975, 0x7e0135b4c79f7e01
    .quad 0x4b907f7f03ff7f01, 0x7f7f800fffff7fff, 0xbf5bb2a6, 0x2a54b0bdca1a147
    .quad 0x3ff2b0217f800000, 0x3fc00000be9cac08, 0xd122c43b41004100, 0x4049c46ebaa07e01
    .quad 0x1ff50247f807fff, 0xff1b7f9780ff0708, 0x402407ae147ae148, 0x4039f78d4fdf3b64
    .quad 0xc1943d713fc00000, 0x800000003fc00000, 0xc0e0404941007e01, 0x4100410040494352
    .quad 0x7f0880ffff6d2a7f, 0x80008f7f8080ffff, 0x329b9383, 0x3846abd2b8117477
    .quad 0x7f80000080000000, 0x800000007f800000, 0xc0e07e0140494049, 0xd470d01c37cec0e0
    .quad 0xeff8004027f7f80, 0x8080d5077fdfffff, 0x99dbdcf6d6761fa2, 0x9619a54b
    .quad 0xc2137ae17f800000, 0x3fc000003fc00000, 0x7e01b83a4ca0c4a9, 0xd017c0e044097e01
    .quad 0x3080807f7fcd0680, 0xff02027f800280ff, 0x2fbe8aa1, 0xe43002cad1e50688
    .quad 0x411c7ae180000000, 0x410ae1487f800000, 0x4049c3a7c0e0c7aa, 0x410fbf487e01c0e0
    .quad 0xff80ffff00807fff, 0xff80ff0f7f0c7f02, 0xc03996c8b4395810, 0x401a65604189374c
    .quad 0x3fc0000080000000, 0xc02d70a4c19ee148, 0xc0e035624100cd92, 0x4100ba8dc0e0b949
    .quad 0x806780ff057fff0d, 0x16038080ffff7f04, 0x2abafefe11a060bd, 0x6e60b49f
    .quad 0xc1e947ae80000000, 0x416170a43ef8d4fe, 0x7e017e014100c0e0, 0x7e01c0e0524dc0e0
    .quad 0x107fffffff997f8d, 0xff00807f80808005, 0x8d5024cb, 0x7ac78c7
    .quad 0x3fca1cac7f800000, 0x8000000080000000, 0x7e014100d3ec4049, 0x55927e01c0aa4049
    .quad 0x9808034ffff7f80, 0xffe8297f0de4ff7a, 0xc03b29374bc6a7f0, 0x15bc73db8
    .quad 0x3fc000003fc00000, 0xc13c7ae180000000, 0xb9297e0138194049, 0xbb9341004c884100
    .quad 0x7fff7f7f7f05ffff, 0x7fffff7ff57fff7f, 0xbac08a4446a63fc9, 0x163f8a43b
    .quad 0x800000003fc00000, 0x3fc000007f800000, 0x3a7145b47e014100, 0x28bdc853d46a4049
    .quad 0x80ff80bfff057f80, 0x5ffff097f7f027f, 0xbf976e0fd1e950cd, 0xa45c60db
flags:
    .hword 0xffff, 0x5a5a, 0x1111, 0x0101, 0x00ff, 0xa3c5, 0x7777, 0xffff
    .hword 0x8001, 0x0016, 0x0014, 0x8018, 0x0011, 0x8012, 0x003c, 0x0028
    .hword 0x1010, 0x0f0f, 0xffff, 0x0001, 0x3b6d, 0xffff, 0x0000, 0xc3a5
    .hword 0x002f, 0x8026, 0x8004, 0x0038, 0x8009, 0x001a, 0x8034, 0x8008

    .bss
    .balign 16
saved: .skip 1024

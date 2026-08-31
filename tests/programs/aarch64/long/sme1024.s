# exit: 0
# vector-bits: 1024
.arch armv9.4-a+sve2-sm4+sve2-sha3+sve2-bitperm+f64mm+f32mm+bf16+i8mm+fp16+sve2p1+sve2-aes+sme2p1+b16b16+sme-f16f16+sme-f64f64+sme-i16i64
.text
.global _start
_start:
    mov w27, #0
    smstart
    mov x25, #0
    bl seed
    suvdot za.s[w11, 4, vgx4], {z8.b - z11.b}, z3.b[3]
    uzp {z0.h - z3.h}, {z0.h - z3.h}
    srshl {z20.d - z23.d}, {z20.d - z23.d}, z9.d
    sqcvtun z2.h, {z12.d - z15.d}
    bl sum
    add x25, x25, #1
    bl seed
    zero {za6.d, za7.d}
    movaz {z6.b, z7.b}, za0v.b[w14, 10:11]
    ld1h {z3.h, z11.h}, pn14/z, [x10, x11, lsl #1]
    fmlal za.s[w8, 4:5, vgx2], {z10.h, z11.h}, z13.h[4]
    bl sum
    add x25, x25, #1
    bl seed
    fvdot za.s[w10, 6, vgx2], {z0.h, z1.h}, z11.h[3]
    uclamp {z16.b - z19.b}, z12.b, z21.b
    smlal za.s[w11, 4:5, vgx2], {z19.h, z20.h}, z13.h
    smopa za3.d, p2/m, p1/m, z25.h, z13.h
    bl sum
    add x25, x25, #1
    bl seed
    fmopa za2.s, p7/m, p4/m, z26.s, z0.s
    smlsl za.s[w11, 2:3, vgx4], {z6.h - z9.h}, z1.h
    fcvt {z16.s, z17.s}, z12.h
    uqcvtn z6.h, {z24.d - z27.d}
    bl sum
    add x25, x25, #1
    bl seed
    fcvtzs {z16.s - z19.s}, {z16.s - z19.s}
    sqcvt z16.b, {z0.s - z3.s}
    ld1q {za7h.q[w15, 0]}, p3/z, [x10, x11, lsl #4]
    umopa za0.s, p2/m, p6/m, z13.h, z8.h
    bl sum
    add x25, x25, #1
    bl seed
    frintm {z16.s - z19.s}, {z0.s - z3.s}
    bfclamp {z20.h - z23.h}, z21.h, z2.h
    fsub za.s[w8, 1, vgx2], {z6.s, z7.s}
    usvdot za.s[w9, 5, vgx4], {z20.b - z23.b}, z4.b[0]
    bl sum
    add x25, x25, #1
    bl seed
    umlal za.s[w10, 0:1, vgx4], {z0.h - z3.h}, z12.h[1]
    bfsub za.h[w11, 6, vgx2], {z18.h, z19.h}
    bfvdot za.s[w8, 0, vgx2], {z2.h, z3.h}, z2.h[0]
    st1h {z7.h, z15.h}, pn12, [x10, #0xa, mul vl]
    bl sum
    add x25, x25, #1
    bl seed
    stnt1d {z5.d, z13.d}, pn15, [x10, #0x8, mul vl]
    st1b {z16.b, z24.b}, pn14, [x10]
    sunpk {z16.s - z19.s}, {z18.h, z19.h}
    ld1b {z19.b, z27.b}, pn12/z, [x10, #-12, mul vl]
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    sdot za.s[w9, 0, vgx2], {z14.h, z15.h}, z3.h[0]
    smax {z4.b - z7.b}, {z4.b - z7.b}, {z12.b - z15.b}
    udot za.s[w10, 1, vgx4], {z8.b - z11.b}, z3.b
    sudot za.s[w10, 2, vgx2], {z0.b, z1.b}, z6.b[1]
    bl sum
    add x25, x25, #1
    bl seed
    stnt1h {z1.h, z5.h, z9.h, z13.h}, pn13, [x10, x11, lsl #1]
    bfcvt z23.h, {z6.s, z7.s}
    fadd za.s[w10, 0, vgx4], {z8.s - z11.s}
    fmla za.d[w9, 2, vgx2], {z16.d, z17.d}, z8.d[1]
    bl sum
    add x25, x25, #1
    bl seed
    fcvtzu {z10.s, z11.s}, {z8.s, z9.s}
    umops za7.d, p0/m, p4/m, z5.h, z18.h
    stnt1w {z7.s, z15.s}, pn10, [x10, x11, lsl #2]
    sqcvtn z8.b, {z12.s - z15.s}
    bl sum
    add x25, x25, #1
    bl seed
    sumlall za.s[w10, 4:7, vgx2], {z12.b, z13.b}, z15.b[15]
    st1q {za15v.q[w13, 0]}, p7, [x10, x11, lsl #4]
    sumopa za3.s, p5/m, p0/m, z8.b, z17.b
    fmin {z12.d - z15.d}, {z12.d - z15.d}, {z0.d - z3.d}
    bl sum
    add x25, x25, #1
    bl seed
    bfdot za.s[w9, 3, vgx2], {z14.h, z15.h}, z5.h[3]
    stnt1b {z1.b, z5.b, z9.b, z13.b}, pn15, [x10, x11]
    svdot za.s[w11, 5, vgx4], {z24.b - z27.b}, z13.b[2]
    ldnt1h {z1.h, z5.h, z9.h, z13.h}, pn11/z, [x10, x11, lsl #1]
    bl sum
    add x25, x25, #1
    bl seed
    bfcvtn z27.h, {z10.s, z11.s}
    umlall za.s[w10, 4:7, vgx2], {z5.b, z6.b}, z13.b
    st1w {z3.s, z11.s}, pn9, [x10, #0x2, mul vl]
    umax {z0.b, z1.b}, {z0.b, z1.b}, z5.b
    bl sum
    add x25, x25, #1
    bl seed
    luti4 {z0.h - z3.h}, zt0, z12[1]
    ldnt1d {z0.d, z4.d, z8.d, z12.d}, pn10/z, [x10, x11, lsl #3]
    add {z18.h, z19.h}, {z18.h, z19.h}, z2.h
    bmops za0.s, p1/m, p0/m, z27.s, z17.s
    bl sum
    add x25, x25, #1
    bl seed
    bfminnm {z16.h, z17.h}, {z16.h, z17.h}, z8.h
    sclamp {z20.d - z23.d}, z16.d, z23.d
    bfmops za0.h, p4/m, p7/m, z18.h, z25.h
    fmax {z24.d - z27.d}, {z24.d - z27.d}, {z12.d - z15.d}
    bl sum
    add x25, x25, #1
    bl print
    smstart sm
    bl seed
    addva za1.s, p4/m, p0/m, z24.s
    addha za0.d, p3/m, p3/m, z15.d
    movt zt0[48], x6
    usmlall za.s[w8, 4:7, vgx2], {z6.b, z7.b}, {z4.b, z5.b}
    bl sum
    add x25, x25, #1
    bl seed
    fmls za.s[w10, 2, vgx4], {z4.s - z7.s}, z1.s[2]
    sub za.d[w9, 6, vgx2], {z4.d, z5.d}
    bfmla za.h[w11, 6, vgx2], {z22.h, z23.h}, z0.h[4]
    umlsl za.s[w11, 0:1, vgx4], {z16.h - z19.h}, z8.h[6]
    bl sum
    add x25, x25, #1
    bl seed
    umin {z12.b - z15.b}, {z12.b - z15.b}, {z0.b - z3.b}
    fcvtn z23.h, {z16.s, z17.s}
    usmopa za1.s, p5/m, p4/m, z4.b, z9.b
    usmops za2.s, p6/m, p5/m, z24.b, z3.b
    bl sum
    add x25, x25, #1
    bl seed
    bfmls za.h[w10, 7, vgx4], {z8.h - z11.h}, z2.h[6]
    fmops za1.s, p4/m, p1/m, z25.h, z4.h
    frintp {z24.s - z27.s}, {z0.s - z3.s}
    smin {z10.s, z11.s}, {z10.s, z11.s}, {z24.s, z25.s}
    bl sum
    add x25, x25, #1
    bl seed
    bmopa za0.s, p5/m, p3/m, z10.s, z13.s
    uvdot za.s[w8, 5, vgx2], {z10.h, z11.h}, z6.h[0]
    uunpk {z14.d, z15.d}, z3.s
    scvtf {z24.s - z27.s}, {z8.s - z11.s}
    bl sum
    add x25, x25, #1
    bl seed
    usdot za.s[w11, 5, vgx4], {z0.b - z3.b}, z8.b[2]
    luti2 z26.s, zt0, z5[6]
    smlsll za.d[w9, 0:3, vgx4], {z20.h - z23.h}, {z12.h - z15.h}
    bfmopa za0.h, p3/m, p1/m, z23.h, z4.h
    bl sum
    add x25, x25, #1
    bl seed
    bfmin {z0.h, z1.h}, {z0.h, z1.h}, z8.h
    fmaxnm {z16.h - z19.h}, {z16.h - z19.h}, z2.h
    fclamp {z16.s, z17.s}, z1.s, z0.s
    frinta {z18.s, z19.s}, {z0.s, z1.s}
    bl sum
    add x25, x25, #1
    bl seed
    ld1d {z2.d, z6.d, z10.d, z14.d}, pn11/z, [x10, x11, lsl #3]
    smops za0.d, p5/m, p1/m, z27.h, z24.h
    bfmlsl za.s[w10, 2:3, vgx2], {z12.h, z13.h}, z4.h[7]
    zip {z0.h - z3.h}, {z8.h - z11.h}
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
    add x16, x16, x0, lsl #7
    ldr x17, =flags
    and x0, x25, #1
    add x17, x17, x0, lsl #8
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
1:  and x17, x12, #31
    add x17, x16, x17, lsl #7
    ldr za[w12, 0], [x17]
    add w12, w12, #1
    cmp w12, #128
    b.ne 1b
    ldr zt0, [x16]
    mov w13, #6
    mov w14, #11
    mov w15, #1
    ldr x10, =buffer + 4096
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
    add x16, x16, #1792
    add x16, x16, #1792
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
    add x16, x16, #256
    mov w12, #0
1:  str za[w12, 0], [x16]
    add x16, x16, #128
    add w12, w12, #1
    cmp w12, #128
    b.ne 1b
    str zt0, [x16]
    ldr x16, =saved
    ldr x17, =saved + 20368
2:  ldr x18, [x16], #8
    crc32x w27, w27, x18
    cmp x16, x17
    b.ne 2b
    ldr x16, =buffer
    ldr x17, =buffer + 8192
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
    .quad 0xf82dd5ad32a10625, 0xd17ba8edc66f0c7a, 0x71db92a11c335f62, 0x65eaa4964e78d130
    .quad 0xe9751c6e78324724, 0xc2c554313981c03e, 0x90e201af6dbb6604, 0x9c59b64a53a3b38e
    .quad 0xc449092428163a65, 0xeeb068007c8e17da, 0x96ff5c14a2dac736, 0xbdea0f84947f05a8
    .quad 0xe96d74a08ff4405, 0x5b3e678da82b4132, 0xa931d6561aa19a43, 0x25ebe020e67f29e1
    .quad 0xe88e7b35000d7865, 0xe689ecc58c7bbbc5, 0x7ee0673c2e9fdc51, 0x50221c055f61b3cb
    .quad 0x6efc9b4167b0af1, 0xfba1d81f53b86713, 0x98e18ed6139eb250, 0x261fb057023fd143
    .quad 0x97e338b8d2c33152, 0x9296e458db1f35ad, 0x1499937ec362107e, 0xc7efd6717822a9b
    .quad 0xa0d3c47bf7e870cd, 0x7917749fb7ca150c, 0xa4679022434f6209, 0xcf4542abd452f5ee
    .quad 0x88047f294fcd87da, 0x3e1def2e77554da, 0xda68824744732938, 0x99d5b5c5e7b153df
    .quad 0x34011856696c491e, 0xdb06726ed88c8b41, 0xa71820a39ddcad31, 0x822bfe73b701b29c
    .quad 0x11afc3a4df4531e3, 0xa5fc0df09e34c0a0, 0xa734dc2add1a136d, 0x3736666b3bf67391
    .quad 0xaf256656f9450ce4, 0x8c22ea7d92580d5f, 0xdcea68d08603d3c0, 0xc783eff0bbf8a39f
    .quad 0xa183e3b138c9cadd, 0x1d27bf5b5eeba2af, 0x431efcd94418b96, 0xf5a5545f4cf5c0e2
    .quad 0xe4ff65a542c37f3a, 0x21fe30323db6da85, 0x33a79b6d86b1ad4e, 0x2917b56fb53ad4da
    .quad 0x3c0e1f8208513c8e, 0xa636dacd62e7707, 0x4a836efb9c6a6346, 0x3682c847c4d05afe
    .quad 0xc5e00e3bf72358a1, 0xb273798a38faf1df, 0x75e379aa8c03f1b4, 0xd5959d9f6bb7844e
    .quad 0x55ded5fb2ad3a73a, 0x459ce4a5e615603, 0x167f418e56798a3e, 0x6dfb1e6beb1846fd
    .quad 0x9c1ca194f9f10da5, 0x11ec2ae563261913, 0x5e4ca873c6f16aa8, 0xca0250566244d318
    .quad 0x4b0568d585984cd3, 0x9fe545f83e5d780d, 0x3cf351649a4ad535, 0x4accbd352fa4b103
    .quad 0xe6481acf55f99687, 0x6ae5b5b651d8351f, 0xeb0727a34127152e, 0xeca4f45d114ff506
    .quad 0x34486b506d8148b2, 0xbb96ce4e44455969, 0x87c709b143c4835d, 0x900dab92d2aa7ca8
    .quad 0x1fdae4e9f18bd50e, 0xb8bfcd9ba94234bc, 0x97e6bf1c35582ef4, 0xd84c045325468cfc
    .quad 0x657c49def24b2f31, 0x79d3b9d77331600f, 0x551c6ae9fcacc2b1, 0xf73093a640fb1f4e
    .quad 0x1dbc78d1ff65d40b, 0x178e3d868a28aa8f, 0x50ff54ea546f1efe, 0xaad5a85016a61f27
    .quad 0x52430f86e78ded6c, 0x3d5c158ad743b646, 0x61af8cb03685687, 0xf174244e8e002ea6
    .quad 0x40ea7bf4334dedbc, 0xd6aeb3770c4a4864, 0x4ae4b6a4c5a06138, 0xd1d68cda896d4ad9
    .quad 0x4126d83201a1d02e, 0xf0b595a36dad3488, 0x4d8c2731fe845c5, 0xa6f5c67ccedce397
    .quad 0xa9045881cb1213ed, 0x92619d9996d1973b, 0x44dab317f4de182a, 0xe634ec5ad35dc6b8
    .quad 0x603836c04c004b66, 0x561df464ffe20f80, 0x26e7b603aa34dde8, 0xc3a88b605b477eff
    .quad 0xe63e134337e99b47, 0x58addb1a45b52bf0, 0x294955059026fb01, 0xb24c7adecdc48e86
    .quad 0x5fb158b40544db27, 0xfba45aa41c0f997f, 0x90faba08ac5cc443, 0x3a06534486bc7f47
    .quad 0x7d36ff4ceca50eb0, 0x569261fb14f861c3, 0xae3307d0c45d6922, 0xfb9bb3f1100602eb
    .quad 0x505e410eb03d9b00, 0x34e6d715fe092aa9, 0x4479fe0426f965a9, 0xf862aa00de3044a
    .quad 0x3500979bf495a19a, 0xdd2a15fa1148c4b3, 0xb4ea967cce887452, 0xe072a732925bf7d7
    .quad 0xe44a248e7adf9419, 0x7324f58f6ae5c4c7, 0x4f65f6084274d12d, 0xc096e141c5e5e97d
    .quad 0x6bb6e7aad24c5e29, 0xa4c076d8e4aa6ba5, 0x14309b5e25d52fde, 0xce84b5dbaaf57ecc
    .quad 0xa56071292ba1f250, 0xe95effb1cfb29d59, 0x69f5793a925e2fc3, 0xb3570c5b1294929c
    .quad 0xfa5eef546d304b4d, 0x4911c08e6584193b, 0x436905fa89cb1ab9, 0x976788d652807544
    .quad 0x1330b4070b49b19, 0x575df611baf463e6, 0xb1a06f1fb83cdf5c, 0xbfd659e156665841
    .quad 0xc19e914dd348f82d, 0xdfe195445c3cc89e, 0xfaaa3260a00ab8c6, 0x608b4937b1f8c8d0
    .quad 0xae294aec4405d50a, 0x68a329b81d83df60, 0x791ce6e53fe3e017, 0x869df8ca1265b377
    .quad 0x72311519fa6c0c95, 0x6a35ba61355195b3, 0x2fd07db748b90ee8, 0xd82da59b1bc4f86b
    .quad 0x6b68ab27a668e9a3, 0xf036b25eb5320bc3, 0xb8806097abb22666, 0x5ee30ef74ee7db34
    .quad 0x615fc3b68d899836, 0xeab8db02c42b2225, 0xea356bd0f07cde53, 0x6e7a0dd3cc506620
    .quad 0x9bdfc54dd84287d9, 0xf4e1f8d779d975d6, 0x60c4747135071f5, 0x5d4a6f38ae53af87
    .quad 0x1d154b30e857a8e7, 0x775de43596e4afae, 0x158781d17a9d1499, 0x8f28c87571baebfe
    .quad 0xc4d9f59b756434c0, 0x1f721b0b7c96e0c5, 0xaa975f434f201325, 0x2757743a8c9e8a40
    .quad 0x4085abbf2485cbd6, 0x91d00ee835f22d6b, 0x2edfc40fc35e9daa, 0x94f2c1888c2ca423
    .quad 0xa0b059f897a5bdfa, 0xc00b5166ad3aaaad, 0xbfac20f9f9fdbe22, 0xce72250f8dbce21e
    .quad 0xfaba3f04569b4cc7, 0xff659c90f8c10762, 0x27959bf5faf9d7de, 0xc4d2d86b74c49cd1
    .quad 0x518e728e33d524f9, 0xc8796766dd06e60, 0xbf2047be4dc35715, 0xd860603d30bbc1
    .quad 0xe4639b7af2082345, 0xdb95a87691409ef0, 0x86f49d757c306cf3, 0x22a3f115bb92c437
    .quad 0x5f670436dbfe3322, 0xb1ff1454e6842dd, 0x17bfbf54c9a9986c, 0xd9d4d4723b34fdf8
    .quad 0x7b4c5467f64dbbde, 0xa0d719aba35cc873, 0x2674dc7fa26316bd, 0x8e5d4be7f0c46583
    .quad 0xfc51159a328d24f8, 0x24479ecc0116f922, 0xafb1f175c0d9e24d, 0x8ae01984ebe89edb
    .quad 0x3cd61183189fb9d3, 0xe2d37f02d7e36771, 0xe953fce4cea8176d, 0xd4e1ba48a323bdf0
    .quad 0xb4879121ec7d3d, 0xebce2f99cc1ffd92, 0x73b81f09a86587f3, 0x50b4889dd1b275eb
    .quad 0x8007e7c88b4a76a3, 0xe9baa4faf669babc, 0xc8dae63de46ae70b, 0xa8ba03be91ea9d4b
    .quad 0x9cd3d717330a54a0, 0x5529885b2c9bd988, 0xfc9378e4473be6a, 0xf4ce46841c70984
    .quad 0xd36d97c4d6ea02da, 0xfe4db5a71740d866, 0xbd3f541b24619b10, 0x694e0fbe5bd5e285
    .quad 0x11a43972fd4dcb82, 0x66b7181f20028856, 0xfd4f403a1dd82ecb, 0xc537adf9c771d6c4
    .quad 0x7cfa17a979c62fd5, 0x59037000fc5b53c8, 0x80b5e4f6ea33226a, 0x8ee6a3c24f28785
    .quad 0x8dfc03429ec9a5a, 0x9966be3ed6622b30, 0xcb1bb6d8655729a7, 0x541554095d210a6c
    .quad 0xeb7c7338850c92a1, 0xfdf137ea38d2cb4e, 0x690991d0216cbcd2, 0xf94eb23cbbcf5c22
    .quad 0xd79eac82b9b88bf0, 0x185aef44e6992817, 0x15f63264eea8e05d, 0x2d48b460e8c0f3cf
    .quad 0xe75923a0f403949c, 0x26aab23cc010c8a1, 0xbd2e6f1a741d9ac3, 0xc9f71e53bcdfda
    .quad 0x3fb7db15522cefcb, 0x39822a72dc892054, 0xe224796d086308c4, 0x7ed2f324a1207993
    .quad 0x1f7717d583bf59a4, 0xdfa48521140a0442, 0x4e4b12332ee91bdc, 0xcce99aece4d0ad5f
    .quad 0x6b8db5c9c76da78b, 0xd97cc0baeb1ee53e, 0xb185c78269cf8578, 0x2f43769c75a60a65
    .quad 0xb0905bb71be460ca, 0xd3d0b6823f3aa11e, 0xcbf848b19d114ffd, 0xdb5e08c0195ad481
    .quad 0x57b156a425d46d55, 0x93920b4ea96a7641, 0xae2da41fe7b1637, 0xf96d25e438e24395
    .quad 0x784765462ba158cc, 0x2032edb9fd2d5edc, 0x4dafd2014499cac7, 0x4605f1cf0519524b
    .quad 0xd417ee7ce4838fe4, 0xa2ffe108b5cc4571, 0x27f9a0cc2ed3e46a, 0xfa6d585a1432a6aa
    .quad 0x4ba54a928e69c023, 0x87c444094650f678, 0xbf55109ff6d67ce1, 0x76c940b0853b5c61
    .quad 0xcbd80fb86582e561, 0x5faef59fd1c88885, 0xb898b9bb55de940e, 0x9f9567324fb76236
    .quad 0x73cd50602ebbda54, 0xeb188993f912d02a, 0x1a4a07d1489f660f, 0xd95e532379e0e15c
    .quad 0xbfa78089d1852f4d, 0xc6e85620d792c0d0, 0xc24f2360dc8fecf4, 0xc174827e0721ca0
    .quad 0xa885a5f9d1d9afad, 0xa307280ebad87a6, 0x2c76e33d610489ab, 0xfb72ebc29f3cfc9
    .quad 0xdcb4d06eb0dfa92, 0xb330c0fc7d3c6955, 0x179662b6d56e132a, 0xc7b7aa3784301162
    .quad 0x78d5292e24cb4b0e, 0x93a4c0a53e4ae127, 0x398911d852560c77, 0x9cbfbc2663c3d4f4
    .quad 0xda23266627422026, 0x7b6a4a42f27256a5, 0x96bcf3b70003ca4, 0x9c67176e21f65db6
    .quad 0xdc67af9ceb282b51, 0x2057ee0e2fa22930, 0xa4f3db3a1ca4f9b7, 0xaeace799c716efd3
    .quad 0x5a89613615191a68, 0xd02434973d9f4302, 0xc268acea42cd4baf, 0x4ca25f24c2051bbb
    .quad 0x1dbca8dfff376d41, 0x990b3e20e80c8601, 0xe50de0b7d7d5d863, 0x2ded0f45a0c6d9e
    .quad 0x30c79caa0a9a1332, 0x1415c2dadbbbf204, 0xe76da46af25b91ee, 0x893c756649362f17
    .quad 0xf62e1bf7e7e335be, 0xc8906b847e247432, 0x37ee99a4acf943a, 0x1927f46c70f97d1c
    .quad 0x8aa58ed6457ae06b, 0x7c5b25282521f670, 0x9aaaf5bb6e142f1d, 0x633f4d88dc4bbe25
    .quad 0xf4ee097a14644e34, 0x461107c4f2d01e30, 0x9d0916f423516627, 0x6b43d0b86d1b4389
    .quad 0xa4d1fdc986e3535e, 0x4d5fa54bcab25354, 0x80ad26cc8bf2e015, 0xd98289c2cf981dc
    .quad 0xc266822908d135cc, 0x1c21adefe23202dc, 0x60cb91cc477d65ca, 0xa5ab04cb24b17952
    .quad 0xc59fa2f2ef4ff814, 0x93207127f86a7d2e, 0x4835b28fb2ec8d22, 0x3bccf519be8431a7
    .quad 0x31b4a59f1991994c, 0x6b0196b9ba666889, 0xb38df0dd6a8df6c, 0xf4063267cda7db08
    .quad 0x5ccb42fb4505cf3b, 0xd9a84cdc7d0c5e3e, 0x271c95d7d2f91698, 0xef986d307d90fe5b
    .quad 0x618c6b6bf2cfc5ae, 0x7ae185ff31bcb5f7, 0x82c05eccdce9f454, 0x3b2ea3db78dc4167
    .quad 0x979eea5575f9ccff, 0x8edabd2dee1e7d37, 0x75ee4173f5fc48e1, 0xf3be27c81258f9c
    .quad 0x93df4c60e94f2b74, 0x5caac8423a0f0aa8, 0x82b4234851c3bef8, 0x8c4d3b33af2fd398
    .quad 0x23a637f834d1d613, 0x79bf70eb9014708e, 0xc2071fc8028e4615, 0x901a4d8144f0eb81
    .quad 0x830fd48342aa75d3, 0x9f8988890da8380f, 0x8f5fa4961a5ff8c4, 0x50d6e600ac6bfe90
    .quad 0xc7060cb1791f5a09, 0x131150ea546c2a15, 0x3f5879f989e300a4, 0xf49be8e1f1ed81ef
    .quad 0x3b4712c4f76d3409, 0x2db8f8d15a75e4c2, 0xafcc9c6728dc5101, 0x90534aff9706747f
    .quad 0x58a575b5b3f3fcab, 0xdd8d63c5666ed22e, 0xacf8fb197e46eaca, 0xc5fab99a59f3ab4a
    .quad 0x62bc901695b06f3b, 0xb61380c6a2603980, 0x85ba0479b798ea68, 0x1931dd4dde9d278a
    .quad 0x25a68b39f4ce73d5, 0x15e6c799b41d5846, 0x563c22b1e0c0d7e8, 0xf24c8027b7f0dfd0
    .quad 0x266fecb02873f0c3, 0x1336600e65f8dcbc, 0xb1a758f61f94d466, 0x6dd4ff4db80e4f7c
    .quad 0xd3d6b109a789f190, 0x194e89a3cb59cbb7, 0x1e2de7b8c172853e, 0x1d0a0a3761b15cb3
    .quad 0x33c4b4d3d21d92d, 0x6ee94c613f81804f, 0x902b676bf636ff4, 0xef50e2d1aaff5582
    .quad 0x354a11f409e46539, 0x4a1727f9a658ff5c, 0x2e88921d1341cb60, 0x5f172ec38ef7848a
    .quad 0x9c23bc97f500f248, 0xcdf82dd3be4d3777, 0x813d94781d37aef9, 0x4aae9866e5cc288d
    .quad 0x78502fb2d291428e, 0xc7a3a3d25df6c661, 0xc3f165565f069a99, 0xa56cb3c050a264b7
    .quad 0x62ac04cb8c87c4f5, 0x61721fc39d2e5228, 0x8299db9606a9e72b, 0x4b3f6627b4f5693e
    .quad 0x3d851c952ce39dda, 0xae8e57c3c7aac625, 0xe5402deb9a237a79, 0xbc47946997a76d1e
    .quad 0x68cd3f988ff94090, 0xc6ccc558c815406b, 0x1ecc35fcf2eebd55, 0x1631ce1369c10daa
    .quad 0x4bfa21ecead88260, 0xd44348cbfaa6d23d, 0xcb5ad4e8c23af206, 0x2e025a399298e512
    .quad 0xc7d44ec7ace017e8, 0x6d43f9ae3bd6360, 0x11e944cbc27b39b7, 0x12d4302af2b6e4d1
    .quad 0x30cf6808ba73f206, 0xe88c8f76b22a019, 0xaaf2c75307534d0a, 0xcaba620ac9c7be41
    .quad 0x329f4df4a50a5c62, 0xa77f4b2b34f4578, 0x1f42e686d1009e2a, 0xae60349b5101a947
    .quad 0xa215220f7b1bdd22, 0x222df17c48c43f5f, 0x22a86b0cba159e5a, 0xa400559b63aff15b
    .quad 0x8ac33abc89458f3b, 0x956456a4413eafd3, 0xbdcdcc768272e1da, 0x748ee2031066c7bb
    .quad 0xae65d4657efb9bf2, 0x677f54275d178fa5, 0xa43f9a6ea9bd340a, 0xea4ad4734f4c9efb
    .quad 0x3b82042b4dc58a31, 0x134e6ee65e1dabe2, 0x911f9ea9d46964e2, 0xd1d82d5ad4ba994e
    .quad 0xb9378912000064ef, 0x2915973213f7d733, 0x49602d7e262063d8, 0x2ea568a5887638b2
    .quad 0x96819f38d890807b, 0x9a2ec240eb302ad4, 0x444de0028fba33c6, 0x7286a52403d056cd
    .quad 0x4d91cfde9f74a2ae, 0x20d17d5a5d94f786, 0xc60d60e80d28e37b, 0x9c5424a6186c3ba
    .quad 0x329229c0cac2b7b6, 0xa45946eb38b5e25a, 0x118db6d0e2795227, 0xcb4ded3407bdd4ce
    .quad 0x48f6e5de30498624, 0xb08b2ff4150487a, 0x5533cc02662dd7f1, 0x25e508c7c7da1665
    .quad 0xba3f3cb4afaa2075, 0xd1e456fda3386385, 0xc724475806bccc10, 0x958baca6c1c2a531
    .quad 0x4ee89764470d471a, 0x9f49ea7c39b97c75, 0x3435a3c009b91ffd, 0xe8d492b13d49b920
    .quad 0x8343bf129eb3033f, 0xfb121189495f1e82, 0xe088637537d7c8ee, 0xc77a8b4b7a045218
    .quad 0x2ce6075eb6b90fb4, 0x2dcfc715a0871b63, 0xe97413d91db061b0, 0xad1b0fdb01f80ae2
    .quad 0x131b4c13a220a442, 0x5415897fb1f06f9c, 0x406a466c24d691ac, 0x760f24aadd93ce4e
    .quad 0xb055b5ce04eec40, 0xefa2a36f36095e63, 0x14882122f4064781, 0x85e190f8cd4bb058
    .quad 0x52a97ffb69cfd9c0, 0x70a77b8b676a9aeb, 0xa9c098feffcef81, 0xd657f646ed690732
    .quad 0x83a4a5b855808219, 0x188f95110322e754, 0x25e17ea7fa5ef732, 0xda081cc782de1a2e
    .quad 0x9e96eb8936a13d18, 0xc347c5b274a2177f, 0x4e9896b85d708c36, 0x783432241a11a721
    .quad 0x1f7c127cccd2b318, 0xa229a9b21f46c74a, 0x935a9c65cef53f14, 0x7f957fd92ceb6c6a
    .quad 0xb17fef42697cc0b2, 0x4408d70318842020, 0xf9684678cad58da3, 0x33de072737658e49
    .quad 0x159b72216ee53639, 0x392f3b94421552e3, 0xf75c7f431e72375e, 0x5d79fa9b5fef5086
    .quad 0x4906a39480d6b9eb, 0x69309126b8661c0, 0x742639df8ec95e93, 0x748fd09cc3739dd0
    .quad 0xc965e4feead5ba49, 0x406edd10166da550, 0x3b925702dc5b119a, 0x3415be88219dbf60
    .quad 0x220119b6d1a0bcbd, 0x75672a511c2ddd54, 0xa3e8621ea436e876, 0x320fcd377af70172
    .quad 0x1a46b9929518848d, 0x95dc1e987a3e19b7, 0x4cf5ce8a36cc354b, 0xd4312df0b5e4cd11
    .quad 0x1400122e58906256, 0xd02e078da797e031, 0x5d62d493ea2ca328, 0x9668122a9dc32268
    .quad 0x2134914c232e1a59, 0x3239b65c32df7176, 0x63f88af2b8197627, 0x83d5f4b7afdf0c04
    .quad 0xdd143762a388e31d, 0x774ace87901e562f, 0x6ccb651ce21c95dc, 0xd36d545175ac0b33
    .quad 0x268146b4d7bfa3f, 0xb48c65dd51f4ac2b, 0xc74224e3b1ce6107, 0x53df399c4e3dcff4
    .quad 0xa8372bc0d1147a32, 0xa4098932ac201ea2, 0xa463a5ad4b592c1a, 0xa8e4688c84642233
    .quad 0xd6eb89440c2ad4dd, 0x451281356dd91cf1, 0x6a813d81fd41fe8b, 0x342b0f0c4265f5d4
    .quad 0xc87cf3d1c4a68871, 0x30b9b542b8ae33dc, 0xf47caf7fce60ea0a, 0x36603da6721bbffe
    .quad 0xdd379639cb77e5cf, 0x16152c2def39b8ce, 0xb0f1b47fc1cc307c, 0x1072f0129e6be6b7
    .quad 0xa4977f1cc507d49f, 0xa66c76bbfebefe71, 0xa50697c23e80f827, 0x95e8bed3efa6d807
    .quad 0x84899a7ad0c39f8c, 0x1d35abd9e4dae6cb, 0x6b81b6d0b2ff2426, 0x1b1fe00bfeac24c2
    .quad 0xf7df50a4836c9c7e, 0x787fc0fd09a8cdbb, 0xf2f8798ab7a2d530, 0xbfa05cfa880c34f4
    .quad 0x52d804485da8d6ff, 0x43fa7f25a30deb1, 0x1fd86bdadfc38380, 0x105d81b6b98be8de
    .quad 0x934b76139cc2ce23, 0x6c53321bd769507, 0xed76b3936410bdcf, 0xb37e8b9f3f353624
    .quad 0x9453ed0cb5331013, 0x7d6fb4941a562b65, 0xec6c372ccde0ad47, 0xf266e993f4bdff87
    .quad 0xd4575eef717c1b2a, 0xaca84e715961c27, 0xbd36234a9954625f, 0xde1312c0d4458992
    .quad 0x6aa56ecc0924bccb, 0xaedea0e66da03ac7, 0x6c8d29ab1a7c2543, 0x6e640150c9d88d57
    .quad 0x26cdf95e178f2e43, 0xf701a704cc7bc8b6, 0x6a41acf4e133e949, 0x1c47d9970b146714
    .quad 0x4fc339f76d43bd10, 0x80d0ed531ff48ecd, 0xbebd27248f4e5067, 0x5792c2d158860e9e
    .quad 0xc9935f690cd58125, 0x71f07c5703f4e885, 0x58fa108e51a17c64, 0x4c89e0a0fb59e190
    .quad 0x485b219465c13511, 0xa7097655a894488e, 0x24794d98f737dd46, 0x49325b96216660c0
    .quad 0x1c73067612a45d2b, 0x96cec2e03e7ca390, 0xbc96510abf8b3a2a, 0x6e216f454e2d0606
    .quad 0x7595c557f4a4da6e, 0x9e2321251cc120a, 0xa1abd22028239e4, 0xe3414c6474712f81
    .quad 0x6076787f7a78ba11, 0x8f004e2ff49e2b02, 0x59c6c673f32e3a47, 0x9b2091f2009e6fd8
    .quad 0x28e540ca9b5d06b6, 0x922532fa4090e42b, 0x513fc901936097f, 0xed6f7f25febdca76
    .quad 0x8d6717da67ed33df, 0xc71cf78ef1662d23, 0x6c832b0b148acdce, 0xeb1369b981a6e47d
    .quad 0xb28f9899a2c9b9c1, 0x2883b97a29f9278b, 0xa59721422faa7473, 0x1fa3efb3e76d3e75
    .quad 0x261dfa1c5bc2f572, 0x95c6a116439963dd, 0xc8a7860738fb851a, 0xcbd5b96ae0591d05
    .quad 0x9da8278b61a1eaa8, 0xbcb50e0d1b1e259a, 0x5b29850f8c06fef0, 0x3b56c349a8b0b39c
    .quad 0x96291d731f12b4d8, 0x46dfb26ae89f49b, 0x7a3abad6570c6436, 0x87b0559c7b47ec6f
    .quad 0x646c56ddd1dc8b1e, 0xc3d1a0cc5796737b, 0x578caaa57433d13a, 0x9ac98d576102b98a
    .quad 0xc5929df45aea3a36, 0xa307dac49775a9ee, 0xda5316023c886fa7, 0x40fae018c515ecba
    .quad 0x8d5c21c7b31bd5e6, 0xae1dadc0aca3fe7b, 0x874515b6d30d9cd9, 0x9ec3605e43998d26
    .quad 0xef6a5f28efeacd75, 0xc0b1b3345604ca19, 0x6263f163f571a00a, 0x8b96985f07b964db
    .quad 0x7dd56ad687b98763, 0x7f9169105b5839f6, 0x5a602bd3717c6490, 0x4e4cf4d9754da26f
    .quad 0xd7379d5900bbeca3, 0x65ae10dd0e82db12, 0x5351c45e525ee14a, 0xa9059fc9daed4fbb
    .quad 0x96026de5cc76bc48, 0x6af50d4c07bf9a9d, 0xdee2e0ae9f801cf3, 0x90cdc460475c3ba3
    .quad 0xa188b54a1a51b0aa, 0x19b3aedbca77374c, 0xbd8ffd61d38e76c8, 0x2108f6169c92244e
    .quad 0x8f3e71a1b291d2ef, 0xf0250b77d981720, 0xae4ac9ac78684e19, 0x8b3b205791c7ab06
    .quad 0x1a66b001b1df2d76, 0xf653fd73172f2db1, 0xaf666c5333ce446c, 0xf2780079c3927ea7
    .quad 0x88062fdd8d1f42e0, 0xc23f0a43fcc68bf6, 0x9f59dcfeb849a18d, 0xfa5129d2ff29c0c0
    .quad 0x558b59c8eae8e9a4, 0xff3279735c08351d, 0x6b8e40f7f9f71648, 0x1868733785421e90
    .quad 0x4e1d1f84d3fd3537, 0x6a469dd86bf210e7, 0xa0e67ea30ef9656c, 0x95db6607f56932b3
    .quad 0x2beb0e628a7208d, 0x2ed56f3f3774e451, 0x63f514ff60af43e3, 0xbd221cdfb1b122d2
    .quad 0xafe626fbdc2741e7, 0x279b2f6830a04714, 0x3af8187da0f2aa49, 0x536e27ec060375bc
    .quad 0xa768fde9811cfc3c, 0x2cfcb5e8b1fd9eef, 0xc0be70f278de935f, 0x7c539b5267dd7e5b
    .quad 0x93f177bd661fbbf6, 0x6bbe74ee0c2502c2, 0xf654fa7c2dffbbc3, 0xbf28687386831a1f
    .quad 0xa4bc54abf6f947ba, 0x9058f098dd9f45a2, 0x182ecfcb7652ece0, 0x1acea65df559d345
    .quad 0x8b148309523e6209, 0xbbe4b48eab0caffa, 0xdf12fd6e505fc284, 0xd385dc985d381563
    .quad 0x6675b6db023c6089, 0x875fdd2902214aee, 0xc45c283fd2fd7735, 0xcb3998dd197cc938
    .quad 0x95aac9accf62f788, 0xb4fb989987977dc2, 0x3ed7575c03d0777d, 0x3d8d10cd22299f8b
    .quad 0xe761e4a2de75b2f5, 0x8241a07de17fb897, 0x4deecaf78dfdbcd9, 0x6b7f9340389d78c8
    .quad 0x8dcaf6b069f67931, 0xfc7b284d061735fe, 0x8cd2283186e4748e, 0xb7e11b13c8cb013a
    .quad 0xffa1630180e845b3, 0x1ee8307399cb79e5, 0x403f5020b71d2aa6, 0x421383a2cfdc205d
    .quad 0x7d1fbbf2c825f3a5, 0x2db2bdc1432ad7ab, 0xe0457dc0c31895fb, 0xb40945ed962f9a57
    .quad 0xc1e750318aeada8a, 0xb88c1848954f3db6, 0xa3da1813116a3709, 0xe683d96bdfd4ddaa
    .quad 0xc2de6310d3d78262, 0x2210a189a3cc421a, 0x15ddb70f4c9653c1, 0xfae83e9ae0a6af54
    .quad 0x168434b7d37c54b7, 0x8792cd0db3ba0bb7, 0xb380039b6f274d0c, 0x593f4ae9bcbdce19
    .quad 0xf0725b0f3cc2786b, 0x22b4ce9db869242b, 0x26a79f3119e0f2f3, 0x75c6ab340193c447
    .quad 0x40fc16d59db06e00, 0xdb3c67eb59d6705f, 0x2a796c408ae0a016, 0x214cf8e15f15dddd
    .quad 0x69a402d1dd09af4e, 0xc97c6be9ebe6c42, 0x158bd5463c0496ac, 0x21feb70619dcb56
    .quad 0x13a986fe79ac3ae4, 0x921c345d4d4e410, 0xeb27eae00b398cc6, 0xcf0ac95784562fba
    .quad 0xf8905047878a98d3, 0x41d01a99bf4bff2f, 0xe6c44ab188c15cba, 0xbf553b00560ee97
    .quad 0x5cd541d8e36591be, 0xe18ec9a0b38337d8, 0xb1fc6e4a5a23a04, 0x72e145347e773485
    .quad 0xd14ab03e2ff8fbe5, 0x3e7b30eec63de280, 0xbca3da72037e1e02, 0x15cbe46dd5407d0a
    .quad 0x46d9a6b8d268bc6, 0x99ba91803895d4c2, 0xf709ce2cc802fdf7, 0xcea95ace417b43a6
    .quad 0xdfec35ca7d7de190, 0x62e1e64f3ceb88fb, 0xad8f841a79fbafb5, 0xe32e41847c405e8a
    .quad 0x3a2aba176e7ca80f, 0x86945ae83c795944, 0x85dc0456292c31f2, 0xe3585a3d8533c086
    .quad 0x6aeb240153f20970, 0xb9678825d80095a1, 0xfb37e4e07cf91008, 0x111832d897ab6624
    .quad 0xc33a7a556bbd69eb, 0xaeeceb3c4734511b, 0x1f4256e0b575785f, 0x6be501665d2b3d0
    .quad 0x62aa887c039d01f6, 0xff7bba8652b33a2d, 0xba58c719cb135857, 0xe157927172e0b75b
    .quad 0xbea374899c2eca89, 0x1b91ceaa24f3d5bc, 0x7af2621c712d4593, 0x36e2000453db7dbe
    .quad 0x953610061a19ada7, 0x42cb349dd2c00d52, 0x1e8b009bc53e6885, 0x79313fab7a11e770
    .quad 0x8ded786a82ad7c08, 0x2c6a5dadf65a8d3a, 0x27b565a4e23b1081, 0x39a0a3ffbcb07a43
    .quad 0x58649afd7b1563f5, 0x1bc65bd8dfc0acc1, 0x31af45e98a26c1a6, 0xcb674ff2a405d21e
    .quad 0x7fa75c9e0616ba34, 0xa2ff55f3abb57dba, 0x9671c10132172fdb, 0x4c645ca31e3fded8
    .quad 0xc1aaf66a16abd856, 0x3ede7f177e431d7, 0x3877bc17284fe274, 0x67cde7c92e0082ad
    .quad 0x892031d99a24207e, 0xee3495b923971816, 0x449d4864869607eb, 0xe14e7fa69e784f1f
    .quad 0x5c5659c02d627256, 0xe412b9813ae7f7a9, 0x1a4635b926142d1d, 0xe5e96f602c7f5cff
    .quad 0xfd84953fdba4058b, 0x85d018a90c7ad47, 0x63e3d5cd006c39c7, 0xf8abbdce4ee8ac14
    .quad 0x2f03d07b155d7970, 0x653c14cef755cd81, 0xaf01fd9647540b6c, 0x2c15c48b04e22ca8
    .quad 0xe4898317c8ac4618, 0x4334b843871bb678, 0x70a04ac3d4c350c8, 0xa62ef9bca74600eb
    .quad 0x5046df0473afd8ec, 0xd527b4e073ab32ff, 0x3728828ed2ac482, 0xd8da11be4a76d226
    .quad 0x12302110e6eb8d8a, 0xae20d54c182e473c, 0x40e73cbd0214d62, 0xe21cae9bb7ce27aa
    .quad 0x2428a7f8c42f4a6b, 0xbf1e19b8a8f5b11b, 0xf7234ce604bc2ee0, 0x27f0fe149297396a
    .quad 0xe02909cc6aaf9496, 0xdbbd7e0d5fb98d7b, 0xfa083fbddc88b46c, 0xf84ba4032136137f
    .quad 0x4f11d674db28b71b, 0x7c1d896e514d3c31, 0x799b2598d3bde14b, 0x874fa6a073880940
    .quad 0x5a9d89b837b4908, 0x948046ad50170893, 0x7697b58d2112c59d, 0xd76244f9f1683fc1
    .quad 0xbc1ccce4f2d65796, 0xf12eb839108f5300, 0xecc2d7c7d7ee6083, 0x3c388b7f2f3e430d
    .quad 0x5e9bac954a3eb9bd, 0x9c9d6fef9f4e0fe1, 0xfb7c6ff418acf9fd, 0x6a692a7854a2c6d0
    .quad 0x71920bd955a46e0, 0x736253834712f621, 0xd211bd1b64c4f2df, 0x2f7042e3ccb0990c
    .quad 0x8d85864c5862d81e, 0xe11cd791ac768540, 0x7807faefcdab647f, 0x4e09bf566fd311b9
    .quad 0x7cbe0979971ce36, 0xdc433436e1d04976, 0xef3ccc8a2fb38f36, 0x1c6a1d41272227ad
    .quad 0xa540cea27859c94c, 0xc5c6fad0211f156a, 0xe6568405cb9a3d16, 0xca09c14cef3f474b
    .quad 0xaf4d7f5afafb2d84, 0x268b63ab62c9a005, 0x7b2e8dc53a8d7825, 0x8ce3dee968a04794
    .quad 0x416e2162364301e5, 0x91080c56c36aa526, 0x146a2c52c05cf029, 0x980279360ee9b0ac
    .quad 0xa23cc7164777065b, 0x78607cb6fe6a0abf, 0x362adf5c78dbea01, 0xcc13153fa155be41
    .quad 0x2bd48a3f82a2595c, 0xc07c721bee612d7c, 0x2adf4cae2763127c, 0x1859f963d6a9685b
    .quad 0x6b70ef397ebc1a74, 0x53cb5ee28761f5ce, 0x89ce9f8c6df17628, 0x526349b36c4574dc
    .quad 0x5f79412cbd46cd64, 0x7b9aeb06d4b3eb24, 0x790c2fb94d066b59, 0xc34c80af59aaf4d2
    .quad 0xf83b7631a8e723c7, 0x40b27b181140430, 0x3dfb2069dbc99e60, 0xdeebc2c42bee73e7
    .quad 0xcc898d80edd05cb4, 0x6ab58a093f488a6c, 0x908291dd2462ca70, 0xd98bdb571e24cd9b
    .quad 0xa6e79ee9967e1ded, 0xa4719c1eea9ba7f0, 0xb959bd19c171a1d1, 0x7cbbe2334dc6687d
    .quad 0xa4520c41a8ab8ba5, 0x5f3221eb8e56e363, 0xa50df0659bc73e5e, 0xa9fd21bc2a4beaa2
    .quad 0x4333abb1ef3f8510, 0xa58f1baed8fde898, 0xdde51a843c84c0cd, 0x54a46005dc44b657
    .quad 0xc984e54b7c90a480, 0xed3a612b1acd69cb, 0xae26fddd290967ff, 0xd2e757cd6554a7a1
    .quad 0xd12ee9fb3d7da39, 0xeab18eda22f5bbe2, 0xae7bf7f2045d3017, 0xc8d9c625846dee0e
    .quad 0x58843135bab3b935, 0x494575c74c794d39, 0x33897291050dd3c3, 0x1f122394d344d3f9
    .quad 0x699731eeb79f13, 0x9e550d671d6e0b84, 0xef81abf177b4400f, 0x1f4fb27ddf8b75a8
    .quad 0x3fc2c4e991b5c7f0, 0x550eb1d630bda164, 0x550a5b3e956c38b2, 0xaa7d5c465f301b46
    .quad 0xb04445eb24afb06a, 0x3af3157fa8fc0dfd, 0xe04cf3aaaa349d22, 0x1ab32b56197a02a7
    .quad 0x7257a397e4aaca65, 0xdc2a4453cf28d9e9, 0x96805e5f954b39f3, 0xf63d0ba85adb17e6
    .quad 0x1e5b0039b62c17a0, 0x23a255d5c866af99, 0xe8d6d39c6e3aa909, 0xb3519d5dd3fb27bf
    .quad 0x414aaab2d2792d3, 0x8086523c25bdc2bf, 0xeeeb02fd03545e0c, 0xc0bedd5b43eaa68
    .quad 0x5d32723c4153f5df, 0xe785b08e438a7cc3, 0xfd338a84fddf2dd8, 0x1cca87d811e428ce
    .quad 0x1011f29b23136a59, 0xed7f7e39383e867d, 0xf814f4f32c3bf52a, 0x2e6540650ecc79c8
data:
    .quad 0xbf649ba680000000, 0x3fc0000080000000, 0x40497e01bc11c404, 0x3f847e01d102c577
    .quad 0xbff0309ff807f80, 0x8064ffff016fff13, 0xf31582ca6337268b, 0xc030c3d70a3d70a4
    .quad 0x8000000080000000, 0xc19ecccd406147ae, 0xc0e03fcc4100b739, 0xd48f4049c0e050e9
    .quad 0xffff97ffffce4c80, 0xf7f04cf807fff80, 0xbfe7d70a3d70a3d7, 0x196d195a0
    .quad 0x80000000be883127, 0x3fc000003fc00000, 0xd4d57e0151d545fc, 0xbc88486926494049
    .quad 0x7f010c7f057fff0d, 0xffff80ff807f80ff, 0x72f37f94f3bafdf4, 0x9d4c52c8b6e3324d
    .quad 0x8000000080000000, 0x80000000bfa39581, 0xc0e0d08a7e01d075, 0x4049ba0241004100
    .quad 0x7f7fff00ff7f8005, 0x780030d7f80800a, 0xc9f30dd16b2b02c4, 0x60fe3b1564df376b
    .quad 0x3f10624e41807ae1, 0xc1007ae17f800000, 0xc0e0d58152e8c0e0, 0xc7c851f24efa4049
    .quad 0x7fff7f7f09ff7fff, 0x7f617f7fffff8042, 0x3f39129746331178, 0x3ff8353f7ced9168
    .quad 0xc1fcb852bfbcac08, 0x3f98f5c380000000, 0xc5c8d4f74100c52b, 0x44ff4823cd8b3932
    .quad 0xa580697f807fffff, 0x807f9284ff808003, 0xc0172f1a9fbe76c9, 0xee9fb0b1
    .quad 0x3e09374cc1dd0a3d, 0xbfd51eb83f30a3d7, 0x45497e017e014100, 0x3ed9d3ed40497e01
    .quad 0x80020cff7f0e7f, 0x800080027f7f8001, 0x15aeeee96, 0xc043b9ba5e353f7d
    .quad 0x7f800000be1db22d, 0x80000000bf74fdf4, 0xc0e0b45e7e017e01, 0xc6b040494100ba1e
    .quad 0xe234090380ceff04, 0x47fff80ffffff7f, 0xc0410f9db22d0e56, 0x35e831d4f14601e6
    .quad 0x8000000080000000, 0xc21bd70a7f800000, 0x7e0135067e0135b4, 0xc5817e017e017e01
    .quad 0xffc62d800561ffff, 0xff7f7f2a807f807f, 0xacb0af9, 0xec73e185c9e1e3f7
    .quad 0x7f8000003fc00000, 0x3fc000003f4147ae, 0x410041004049b6eb, 0xd340c0e0ca02c0e0
    .quad 0xba9c6ff7f80ff80, 0x3f0c0c80ff0e7f03, 0x4045374bc6a7ef9e, 0x632559c2f1df94e6
    .quad 0x3fc000003e8bc6a8, 0x3fc000003fc00000, 0x404938883a5e4100, 0x544cd4cb7e01d0f6
    .quad 0xe7fff80ffff2880, 0x7f4901808807ff7f, 0x8e66eac7f671810a, 0xc03bcc083126e979
    .quad 0x3f7374bc80000000, 0x80000000c0547ae1, 0x7e01410044cfbc7b, 0xc0e07e0145004100
    .quad 0x7f8006ff8080ba3d, 0xffffff067f807f00, 0xe6e67f6b4181e677, 0x4044b3f7ced91687
    .quad 0xbfb3f7cf80000000, 0x7f8000007f800000, 0x40497e01425ac0e0, 0xc0e032467e017e01
    .quad 0x7f0a7f80067f7fff, 0x407fffffffff80ff, 0xdd1553aef6ce2eb2, 0xb2f094e15a0a0bf2
    .quad 0x7f8000007f800000, 0x41facccd41c9eb85, 0x466ace1945564eb2, 0x40497e0141004049
    .quad 0x4c80ca7fff410380, 0xe7ff7f7f807f05ff, 0x5c33657246df26b4, 0x4021c3126e978d50
    .quad 0x42138f5c3fc00000, 0x3fc00000c007ae14, 0x4d03b6544a72c306, 0x4100c0e040494049
    .quad 0xffff9829800ee580, 0x8880ff7f7f8080eb, 0xc025df3b645a1cac, 0x6c12297c3af9b5f1
    .quad 0x7f80000080000000, 0x3f158106c149eb85, 0xd58a4674d1c54049, 0xc0e07e0141007e01
    .quad 0xff0d80ff2a5f06ff, 0x2ff077fc480ffff, 0x8c41da7b0cea862b, 0x17a07bf29
    .quad 0x7f8000003ec6a7f0, 0x80000000bfac8b44, 0xc0e0b5ed404940ea, 0x7e0141007e017e01
    .quad 0x6787f808080800c, 0x7ffe7fff0b7f80ff, 0xbfd0624dd2f1a9fc, 0xee1393f4a7c5e139
    .quad 0x3fc000007f800000, 0xc1d170a480000000, 0x404953c141004100, 0x7e0145aec0e04049
    .quad 0x7fffff7fa2ff7fef, 0x30e57f040a028001, 0x69717ebef03a1221, 0x4041253f7ced9168
    .quad 0xc1c07ae13fc00000, 0x7f80000080000000, 0x4049d590c262b843, 0x4049c0e0c7424049
    .quad 0x7f080e7f0350ff80, 0x14ff0480ff0b0d7f, 0x190a43b61, 0xbc42eaaa454c859e
    .quad 0x7f80000041c55c29, 0x80000000c1fd851f, 0x5317cf4d40494049, 0xbbffc02a41004049
    .quad 0x7f7f9e8009217fca, 0x1a808080ffff0d5e, 0x1cac74e96, 0xc0381020c49ba5e3
    .quad 0x7f8000003fe66666, 0x800000003f360419, 0xc0e0c0e0c0e04049, 0x410041007e017e01
    .quad 0xbff80ff0a0c7f7f, 0xff807fffff807f7f, 0x43b9764c, 0x40437c49ba5e353f
    .quad 0x3f5604197f800000, 0x3fdced913fc00000, 0xc0e0c0e0c0e0c0e0, 0xd1557e0140494049
    .quad 0x7fff7f7f7f0a6380, 0x807f80ffa0494b81, 0x13114ab53, 0x98e26cd5c29a1cee
    .quad 0x3fc000003fb1eb85, 0xbfad70a47f800000, 0x7e0139224100c0e0, 0xaf117e017e01ad4a
    .quad 0x80ff7b0f80ff80ff, 0xc080ffbb0c810cff, 0xb3aad73a, 0x3e6dff52
    .quad 0x3f5d70a43fc00000, 0x7f8000003ebc6a7f, 0x3eee47a34c48c3c2, 0x7e01bf9140494049
    .quad 0x8efcff5e3603074f, 0x17f09805f7fcaff, 0xfaf1fc7704fb82d9, 0xc100841c35d99626
    .quad 0xbff851ec4083d70a, 0x8000000080000000, 0x40493a6bc0e0c0e0, 0x40494049c0e0d41c
    .quad 0x7f4880805f03ff09, 0x7f4f3e8080800101, 0xc02f49374bc6a7f0, 0x1bfa74a5c
    .quad 0x400b851f4161c28f, 0xbfdd4fdf41273333, 0x4049553c40493c66, 0x7e01bced7e01c5eb
    .quad 0xb20a2cff0880000b, 0x7f807f7fff80ff02, 0xa3daad96f2a4110c, 0xbbb920db4b49fdaa
    .quad 0xc1d4b8523fb2f1aa, 0x800000007f800000, 0xc0e0410044b94100, 0xd414c676410040b7
    .quad 0x1010eff05800302, 0x80ff7f07fff9ffff, 0xac6b2d1a, 0x1d99af4c5
    .quad 0x3f86e97980000000, 0x3fbfdf3bc1a2e148, 0x348a7e017e012b4a, 0xd40841007e01d350
    .quad 0x44020e5c807f7f, 0x7f7f047f7f080bf9, 0xc034bef9db22d0e5, 0xad187ccb337ddce8
    .quad 0x7f8000007f800000, 0xbfdccccd418ef5c3, 0x40494686c0e07e01, 0x7e014100d0b7bfce
    .quad 0x8080800fffffff0f, 0x817fccffff7fff80, 0x4013810624dd2f1b, 0xc028d70a3d70a3d7
    .quad 0x3f84dd2fbe1cac08, 0xbed70a3d7f800000, 0xc212d5937e01cb45, 0xc0e02cd140494100
    .quad 0x87fffffff800780, 0x33c6ffe30ff6807f, 0x1702d90022400d9d, 0xc030f604189374bc
    .quad 0x3fc000004194f5c3, 0x7f80000080000000, 0xc0e07e013a7dbb32, 0x4100d2404100b1bd
    .quad 0x303ff807f7f8080, 0x800150ffff003680, 0xc028b9db22d0e560, 0xa87782c1
    .quad 0x3fc000003eb22d0e, 0x40ef0a3dbf0a3d71, 0xd1cfd5704100baac, 0xc0e041003be64049
    .quad 0xff7f64ff80030172, 0x57fff7f7f80ffff, 0xae6c809a29e17077, 0x1b3800a52
    .quad 0x41fa147b80000000, 0x3fc00000c1fea3d7, 0x308046e440494049, 0x4100c7fdb1734100
    .quad 0xf07fff080cffff50, 0x3ff807f7f08037f, 0xc9209d21b7e517db, 0x9d9f1c41c11a2ff
    .quad 0x7f8000003fc00000, 0x7f8000007f800000, 0xc0e0c0e0484dc0e0, 0x4049d49440494049
    .quad 0xffbb7f7fffa50bff, 0x8007b83e7f0a8080, 0x46aa530fb6ea00e8, 0x147907ad8
    .quad 0x800000007f800000, 0x3fc000003fc00000, 0x4100c0e0aa2fbb5e, 0xc514341d41007e01
    .quad 0x91fff8004808080, 0x803480807f7fa00f, 0x55cb74ad, 0x1c1c64e8f
    .quad 0xc2023d71bec18937, 0xbede353f410fae14, 0xb442b6dd3753afa9, 0x3bb5b90ab9397e01
    .quad 0x13b27fff7f80ff7f, 0xc580ffff867f56ff, 0xc04242d0e5604189, 0x1eb70d454
    .quad 0x80000000c21be148, 0xbe26e9793fc00000, 0x279b40494049c0e0, 0xc0e07e01bee8c0e0
    .quad 0x7f7f7f0d8f7f7f7f, 0x80ff8080807f7502, 0xc03c85a1cac08312, 0xc0029db22d0e5604
    .quad 0xbf2106257f800000, 0x800000007f800000, 0x381ebb93d58d3961, 0x40497e01c0e07e01
    .quad 0x3ff077fff0580, 0x7f80ff7aff7fff80, 0x62c87d5aad2e07a0, 0x47025822b942d994
    .quad 0x421b66663ed16873, 0x8000000041a33333, 0xb88fbed54858b491, 0xc2a44049410043a7
    .quad 0xff7f03267f80ff80, 0xefa8ffb07fffff80, 0x9a0993a18e17e95, 0xc03bdbe76c8b4396
    .quad 0x8000000080000000, 0x7f8000003e8f5c29, 0xba10553fbb915538, 0xb704b85fc0e0bc43
    .quad 0x708ff7f077f7f7f, 0xc9ff03ff7f8d8080, 0x403adf3b645a1cac, 0x14b1bdf97
    .quad 0x7f800000bf8db22d, 0x7f8000003fc00000, 0x4e6dd1d8482a2f3f, 0x36ad7e01c0e0c0e0
    .quad 0x7103800080097f, 0xff7f06ff80feffff, 0x1e7e179163ced06d, 0xc027c7ae147ae148
    .quad 0x3e9eb85280000000, 0x7f80000080000000, 0xc0e0b5dbc0e0cde3, 0xc10f4100c7994049
    .quad 0x80ffff01807f4b0a, 0x7f7fff7f8b800705, 0x1de048209, 0x39ba8288760f81e1
    .quad 0x3e9a9fbebfe1a9fc, 0x3fc000003fc00000, 0x4100541eb81b4100, 0x44617e017e017e01
    .quad 0xf887f800d1dff7f, 0xfd7fff7f7fef6d34, 0x3ffd26e978d4fdf4, 0x1299b5e0d
    .quad 0x800000003fc00000, 0x7f8000003fc00000, 0xc0e034233bfac0e0, 0x41007e0148f97e01
    .quad 0x67f7f8080ff107f, 0x4fff7f01377f8097, 0x404590624dd2f1aa, 0x1a844d12f
    .quad 0x3fc0000080000000, 0x3fc00000bfd74bc7, 0xd4234824c0e04100, 0x7e014100c0e04857
    .quad 0xff0480ff80e2057f, 0xffa8807fff7f0c80, 0x1859f55e7, 0x42d2ff5dd7889430
    .quad 0x8000000080000000, 0x7f8000003fc00000, 0xb1a038c4c76d4100, 0xc0e0c0e04049c0e0
    .quad 0xbffffff7fff0fff, 0xffffe37f7f7f070b, 0x2fe636bae7fa135d, 0x19f1cdd8d
    .quad 0x7f800000bf039581, 0x3fc00000c1b028f6, 0x541dc4395509c0e0, 0x48323bf6c0e0321d
    .quad 0x7f84c499ff0f00ff, 0xff0b7f7fff02037f, 0x732d46bdf1f3c838, 0x4004a1cac083126f
    .quad 0xbed374bc3ef3b646, 0x4110000080000000, 0xc0e0d5537e01b42f, 0x41007e0141004049
    .quad 0xf80ffff80800a03, 0x8080ffff0eff0704, 0x40251eb851eb851f, 0xc49615e9
    .quad 0xbfa0624e7f800000, 0x800000007f800000, 0x7e01410044d24100, 0xd2417e0155014049
    .quad 0x6057057f01ff7f28, 0x80ff7f80047f7f80, 0xbdcfb611, 0xbdbca1d028a030e8
    .quad 0x7f800000bf4c8b44, 0x80000000bd03126f, 0xb9e6d25f7e01b8ca, 0x40495435404953f9
    .quad 0x47fff7f027fdd80, 0x7f02568096e3fc36, 0x68d80565, 0x140c12e06
    .quad 0x3fc000003fc00000, 0xc19fc28fc0d33333, 0x4049bc882bbf4100, 0xd54f3946a94e7e01
    .quad 0x9ff0c807f80ffff, 0x7fff8086d9ff0dff, 0x4018d916872b020c, 0x172ce7c2e
    .quad 0x3fc0000080000000, 0x7f80000080000000, 0x41004100c0e0d460, 0xc0e052bfb984523a
    .quad 0xc080257f8028ff7f, 0xffff7f050c03fffb, 0x40473872b020c49c, 0x22b9e67182e73654
    .quad 0x7f800000c191eb85, 0x3fc000003fc00000, 0x4b5e7e01c0e04772, 0x7e013bbec0e0ccb6
    .quad 0xdd7f7f7f80ff8080, 0x34250a077f03ff7f, 0xc04532d0e5604189, 0x127c0b1c5
    .quad 0x3f9d91683fc00000, 0x4205f5c380000000, 0x41004100b55ab6ca, 0x36424100b936c0e0
    .quad 0x7f7f074f7fff0cff, 0x34ff7f7f807f7f7f, 0xc048051eb851eb85, 0x4043e3126e978d50
    .quad 0x7f800000bcfdf3b6, 0x41f7999a7f800000, 0xc0e0c0e07e01c78c, 0xc6267e01c0e04100
    .quad 0x80ffff440f0cea7f, 0x150cff04ff80807f, 0xd67c5fae, 0xf95cb998f2f9a339
    .quad 0xc1b8b8523fc00000, 0xbf19581080000000, 0x7e01c3c245194049, 0x4100cc0a4049c0e0
    .quad 0x8080067f7f7d00ff, 0x80bf0780ff80c2ff, 0x7c16cb9123f51e90, 0x336926e7a5f5662d
    .quad 0x3fc00000c115eb85, 0xc1d50a3d4092e148, 0x7e01314ac0e04049, 0xbbf5c0e047edc0e0
    .quad 0x80ff7f03807f017f, 0x603530180037f7f, 0xeeff6383, 0x1482d0b04d5a34b8
    .quad 0x800000003fc00000, 0xbee1cac17f800000, 0xc0e0b5d97e013b88, 0x3d644100404944ef
    .quad 0x80ff807f80807f38, 0xff7fff03ff7f7f56, 0xcbfaedeb, 0x12dc4aa7c
    .quad 0x7f8000007f800000, 0x800000003fa04189, 0xc0e0c0e04049c0e0, 0xb8a8468d40494100
    .quad 0xdffff7f02ffb701, 0xff80098080e580ff, 0x17136b1cf, 0xc042a78d4fdf3b64
    .quad 0x41f23d713ce56042, 0xc20b1eb87f800000, 0x7e0140494049cf4b, 0x404940493a377e01
    .quad 0x8004ff80ff8009c2, 0x8080097f80807f80, 0xee05d1d182845233, 0xc03f0f1a9fbe76c9
    .quad 0x7f80000080000000, 0x800000007f800000, 0x41004ea7c0e0cbda, 0xc0e07e014100a897
    .quad 0xff707f7f80127f09, 0x7f7f80ffff7fff09, 0x15111663e, 0xc00d45a1cac08312
    .quad 0x4136b8527f800000, 0x404c28f6bfa4dd2f, 0x2d1f41007e017e01, 0xc0e0c0e07e0151f4
    .quad 0x40f807fff8009a0, 0x7f908059ffff7f80, 0xbe8ec959388de37d, 0x4045ef3b645a1cac
    .quad 0x7f8000007f800000, 0x41d91eb83fc00000, 0x50b67e01b219ba67, 0x5227448bc0e04676
    .quad 0xff7f800c808005ff, 0xf03037ff855ffc7, 0x3fdda1cac083126f, 0x403dc083126e978d
    .quad 0x3fc000003f0dd2f2, 0x3fc00000bf4a7efa, 0xc0e0c0e041007e01, 0x4100c76c41004049
    .quad 0xcff4b570e0c8501, 0xff7f0f047f8080ff, 0x40113645a1cac083, 0x121d50849
    .quad 0x3f853f7dbf86a7f0, 0x3fc000003fc00000, 0xbd75398f7e01c87e, 0xd5587e0136ac4100
    .quad 0x80ffff808080ff80, 0x7f007f0409ff800d, 0xa3cc5d22544dad7c, 0x25df9d39
    .quad 0x3fc0000080000000, 0x7f8000003fea9fbe, 0x410040494049b7cb, 0x41004100d412d0b7
    .quad 0x680ffd70d5a800e, 0x7f7f7f6dd8807f00, 0x135f64b070b7e632, 0xc04575a1cac08312
    .quad 0x80000000402eb852, 0x800000007f800000, 0x4049b654c0e0c0e0, 0xc6fd4100c0e0c0e0
    .quad 0x1f7f7f7f607f7f1d, 0xff808007ffff807f, 0x4035ef1a9fbe76c9, 0xcfb9b354
    .quad 0x80000000c1a80000, 0x800000003fc00000, 0x7e017e0140497e01, 0x40497e013f00c842
    .quad 0x647f80cbff0f0fff, 0x7f808d80ff01ff7f, 0xfa36447a, 0x4044066666666666
    .quad 0x3fc00000bf84dd2f, 0x800000003f189375, 0x7e01348140493a6f, 0xbad451cc7e01c0e0
    .quad 0x9f80547f7f80ffff, 0xff7f800983048080, 0x9b952185fab6a148, 0xeca1c740
    .quad 0x7f8000007f800000, 0x41c48f5c418370a4, 0x55757e0138da4049, 0x4100404939b74049
    .quad 0x7f7fff8062c6ff80, 0x800b7fff7f80657f, 0x7c2df80f583a22c2, 0x515d31bd
    .quad 0xbfe978d53fc00000, 0x3f81062580000000, 0x404947f67e0138ec, 0x41004049ce017e01
    .quad 0xc0ffffff800d7f08, 0x6ff7fffff7f3df7, 0x15c8bef1c, 0x404542f1a9fbe76d
    .quad 0xc1e9851f7f800000, 0x3fc000007f800000, 0x7e0140494100baed, 0x4100410041004049
    .quad 0xffbc7f0c807f6b1f, 0x1c06257f8007010c, 0x4bd1607f45322c78, 0xc04535810624dd2f
    .quad 0x800000007f800000, 0x7f800000bfe8d4fe, 0xc0e04100bbebd4a7, 0x2d46c0e07e01c0e0
    .quad 0xff7f8080ff897f09, 0xe7f80807fff187f, 0x7a9c1a3c, 0x6f0dc9f0b8d1c41d
    .quad 0x3fc00000bf5f7cee, 0xc18b3333c12d999a, 0x40494049404937c6, 0xc0e0410047c74100
    .quad 0x180ff7f037fff80, 0xff068005ffffff80, 0xc8a47c6b076a8178, 0x4042a978d4fdf3b6
    .quad 0x7f8000007f800000, 0x7f8000007f800000, 0x40494c873c1a4049, 0x523ec0e0ba3b7e01
    .quad 0xf670d7f818d09ff, 0x7f807f81060effa6, 0xf0a92d0428fadd21, 0x401322d0e5604189
    .quad 0x3fc000003fc00000, 0x3f46e9797f800000, 0x7e014049c0e0c0e0, 0xace8c55cb7484100
    .quad 0x7f7f7f0a800e297b, 0xef067fe60c7f803a, 0x139ece87c, 0x665d18a5
    .quad 0x800000003fc00000, 0xc1d48f5c80000000, 0xca80c5594100c0e0, 0xb16d7e0140497e01
    .quad 0x7f80807f7f807f80, 0x800eff04ff80ff0b, 0xa0d5e5144cc1d7f9, 0xc02416872b020c4a
    .quad 0x3f64189380000000, 0x800000003fc00000, 0x41007e015389b9c7, 0xd3497e0141004100
    .quad 0x80ed0d80847fffff, 0x8007ffd38003ff80, 0x2b45a760, 0x40360872b020c49c
    .quad 0xbfe26e98c1bdc28f, 0x409b851f3fc00000, 0x40493be1c0e07e01, 0xc0e04e103b5b7e01
    .quad 0x80080980ff7f80ff, 0xff047f7fff7f1eff, 0xff0b512638dd43c5, 0x404625e353f7ced9
    .quad 0x3ebae1483fc00000, 0x8000000080000000, 0xb32e342b4100c724, 0x41ad7e014cea512c
    .quad 0x80e100127f807f80, 0x108ffe80bff0480, 0x40354c083126e979, 0x17c1d41c0
    .quad 0x7f8000003fc2b021, 0xc19666664219f5c3, 0xd24f7e0141004049, 0x4100c0e0bc84b618
    .quad 0x807fff7fff809380, 0x807f5108ffff0904, 0x124901581, 0x3229475d16acce35
    .quad 0x7f80000080000000, 0x3fc0000080000000, 0x4100c0e0c0e07e01, 0x3a5853a5c5aa4cba
    .quad 0x38004ff7fe10003, 0x7f807f097f807f80, 0x192e58a58, 0x4048dae147ae147b
    .quad 0x420fb8523e147ae1, 0x7f80000080000000, 0x410041004100baa0, 0xd2a87e0140497e01
    .quad 0x7f807f7f5d07ff80, 0xff01097f0bffcc0f, 0xe63e94011dbeb30b, 0x856c2276
    .quad 0x800000003fcc6a7f, 0x80000000c1600000, 0xc0e04049446e4100, 0x41003042c0e0c0e0
    .quad 0xa7808080ff007f0f, 0xffff7f6a7f7f8068, 0x1db7e123e, 0x19561bfdb
    .quad 0x7f8000004117d70a, 0x7f8000007f800000, 0x7e01477a4bb8bbe5, 0x40497e01c0e04100
    .quad 0x85ffff7f808080ff, 0xeff3706b4a3ff85, 0x403a9e353f7ced91, 0x404431eb851eb852
    .quad 0x80000000bf4ed917, 0x7f8000003fc00000, 0xc7ea3dd03fb57e01, 0x4049c0e07e014100
    .quad 0x8080ff0bff7f2380, 0x80067fff7080ff80, 0x153bf1627, 0xc0343ae147ae147b
    .quad 0x3fc0000080000000, 0x3fc000003fc00000, 0x7e0131b520f34100, 0x4100c0e031c84100
    .quad 0xc0a7f808339ff80, 0x51ff80ff08ff7f80, 0x1792a8f93, 0xc0383fbe76c8b439
    .quad 0x3fc00000413a8f5c, 0xbe6c8b443fa6e979, 0xc0e03a92c0e0383a, 0xd40f4049c0e07e01
    .quad 0xffff0729807fffae, 0x7fff0f80ffd9807f, 0x4041622d0e560419, 0xdb1732dce1ef211a
    .quad 0x3fc000007f800000, 0x7f800000c19d5c29, 0x4049406a7e014100, 0xc0e0c0e0c0e07e01
    .quad 0xaaffa5ffff627b80, 0x7f807f680d7f090d, 0xc019be76c8b43958, 0xa7a51bc536ffb364
    .quad 0xc1c0e1483fc00000, 0x3fec28f6befced91, 0x39ec7e01c0e0b8d7, 0xd09f41007e014756
    .quad 0xb807fc5808080ff, 0xff7f05ff7f05ff08, 0x402b1b22d0e56042, 0x21886ac2c163766f
    .quad 0x3fc000007f800000, 0x80000000c2046666, 0xc86f7e014100c193, 0x5043b7bb2a254049
    .quad 0x9367fa5007f8080, 0xf80070a7f7ffff7, 0xd6e64ba5, 0x2c87f9d2
    .quad 0x3fc000003fc00000, 0x3fc000003fc00000, 0xc803536a41007e01, 0xc7a541007e014100
    .quad 0x2ff017f7fff807f, 0x7f087f7f0fffff7f, 0x205056d18ddf10c7, 0xc02551eb851eb852
    .quad 0xc1e828f680000000, 0x800000007f800000, 0xc0e0404940497e01, 0x305c40494100b98c
    .quad 0x807fbb7f80ff7f7f, 0xff808008801280ff, 0x19e700ec4, 0x117cb04be
    .quad 0x3e0d4fdf3fc00000, 0x800000003fc00000, 0x41004991c400c0e0, 0x37af7e0148313543
    .quad 0x7f801680ffff0d7f, 0x7f7f0a7f7f7fffff, 0xf7ed71b6, 0xc0102f1a9fbe76c9
    .quad 0x8000000080000000, 0xbfeac0833fc00000, 0x41004100b403d3cc, 0xc58f35273ba6c5b4
    .quad 0xff07808005ffffff, 0x7fb000778074a27f, 0x302f2fc4, 0x40d9a72b82043a3c
    .quad 0x7f80000080000000, 0x41a628f63fc00000, 0xb834387cb77dba08, 0x41004465c483cff6
    .quad 0x27f40c4ffff807f, 0x89ff800cda807f80, 0x13115ce27, 0x111afb1a2
flags:
    .word 0x80261010, 0x10105a5a, 0x80120038, 0x77778018, 0x10108012, 0x10108004, 0x80263b6d, 0x10105a5a
    .word 0x3c8012, 0xf0f001a, 0x8026003c, 0x11110038, 0x80345a5a, 0xffff8001, 0x281111, 0x10108008
    .word 0xc3a55a5a, 0x3c8001, 0x80260038, 0x283b6d, 0x3b6d8012, 0x80041010, 0x160f0f, 0xf0f8034
    .word 0x80093b6d, 0xff8012, 0x80121111, 0x380101, 0xa3c50028, 0x101c3a5, 0x380028, 0xa3c58009
    .word 0x80340038, 0xff8026, 0x80348004, 0x80123b6d, 0x3c1010, 0x1010003c, 0xc3a500ff, 0x8018c3a5
    .word 0xff0028, 0x168026, 0x80268009, 0x80188026, 0x1a8018, 0x1a8004, 0x5a5a003c, 0x1a8034
    .word 0xf0f001a, 0x383b6d, 0x11118018, 0xc3a51010, 0x80180101, 0x11118009, 0x2fa3c5, 0x80080101
    .word 0x11118008, 0x168009, 0x8026ffff, 0x80081010, 0xffff0028, 0x3b6d0038, 0x5a5a3b6d, 0x80018001
    .word 0xf0f8018, 0xc3a50f0f, 0x3c0016, 0x1011010, 0x8009001a, 0x802600ff, 0xa3c58001, 0xff8004
    .word 0xc3a50016, 0x10100038, 0xf0f8004, 0x2f003c, 0x1a0016, 0x80088004, 0x38003c, 0xf0f5a5a
    .word 0x38ffff, 0x283b6d, 0x280016, 0x28001a, 0xc3a58034, 0x8008a3c5, 0xff1010, 0x168009
    .word 0x80341111, 0x80010038, 0x80348034, 0x7777c3a5, 0x3c5a5a, 0x11118008, 0x10108001, 0x5a5a0101
    .word 0x7777c3a5, 0xc3a58018, 0x80120028, 0x80018034, 0x80041010, 0x77778018, 0x8001001a, 0x80088009
    .word 0x3cffff, 0x288008, 0x80188018, 0x8001ffff, 0x80080028, 0x80128012, 0x2f0101, 0x8018a3c5
    .word 0x80180038, 0x80098009, 0x80085a5a, 0x80048009, 0xc3a58009, 0x3b6d8008, 0x80090101, 0xff1111
    .word 0xf0f003c, 0x8004c3a5, 0x80183b6d, 0x80088012, 0x3c003c, 0xf0fffff, 0x80080101, 0x16ffff

    .bss
    .balign 16
saved: .skip 20368

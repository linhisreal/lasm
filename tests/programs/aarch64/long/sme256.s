# exit: 0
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
    mov w12, #0
1:  ldr za[w12, 0], [x16]
    add x16, x16, #32
    add w12, w12, #1
    cmp w12, #32
    b.ne 1b
    sub x16, x16, #1024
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
    add x16, x16, #64
    mov w12, #0
1:  str za[w12, 0], [x16]
    add x16, x16, #32
    add w12, w12, #1
    cmp w12, #32
    b.ne 1b
    str zt0, [x16]
    ldr x16, =saved
    ldr x17, =saved + 2128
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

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
    ldr x2, =480
1:  ldr w3, [x1], #4
    str w3, [x0], #4
    subs x2, x2, #4
    b.ne 1b
    ic ivau, x28
    dsb ish
    isb
    mov w27, #0
    smstart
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
    smstart sm
    cmp x25, #24
    b.ne next

    mov x0, #0
    mov x8, #93
    svc #0

made:
    suvdot za.s[w11, 4, vgx4], {z8.b - z11.b}, z3.b[3]
    uzp {z0.h - z3.h}, {z0.h - z3.h}
    srshl {z20.d - z23.d}, {z20.d - z23.d}, z9.d
    sqcvtun z2.h, {z12.d - z15.d}
    ret
    zero {za6.d, za7.d}
    movaz {z6.b, z7.b}, za0v.b[w14, 10:11]
    ld1h {z3.h, z11.h}, pn14/z, [x10, x11, lsl #1]
    fmlal za.s[w8, 4:5, vgx2], {z10.h, z11.h}, z13.h[4]
    ret
    fvdot za.s[w10, 6, vgx2], {z0.h, z1.h}, z11.h[3]
    uclamp {z16.b - z19.b}, z12.b, z21.b
    smlal za.s[w11, 4:5, vgx2], {z19.h, z20.h}, z13.h
    smopa za3.d, p2/m, p1/m, z25.h, z13.h
    ret
    fmopa za2.s, p7/m, p4/m, z26.s, z0.s
    smlsl za.s[w11, 2:3, vgx4], {z6.h - z9.h}, z1.h
    fcvt {z16.s, z17.s}, z12.h
    uqcvtn z6.h, {z24.d - z27.d}
    ret
    fcvtzs {z16.s - z19.s}, {z16.s - z19.s}
    sqcvt z16.b, {z0.s - z3.s}
    ld1q {za7h.q[w15, 0]}, p3/z, [x10, x11, lsl #4]
    umopa za0.s, p2/m, p6/m, z13.h, z8.h
    ret
    frintm {z16.s - z19.s}, {z0.s - z3.s}
    bfclamp {z20.h - z23.h}, z21.h, z2.h
    fsub za.s[w8, 1, vgx2], {z6.s, z7.s}
    usvdot za.s[w9, 5, vgx4], {z20.b - z23.b}, z4.b[0]
    ret
    umlal za.s[w10, 0:1, vgx4], {z0.h - z3.h}, z12.h[1]
    bfsub za.h[w11, 6, vgx2], {z18.h, z19.h}
    bfvdot za.s[w8, 0, vgx2], {z2.h, z3.h}, z2.h[0]
    st1h {z7.h, z15.h}, pn12, [x10, #0xa, mul vl]
    ret
    stnt1d {z5.d, z13.d}, pn15, [x10, #0x8, mul vl]
    st1b {z16.b, z24.b}, pn14, [x10]
    sunpk {z16.s - z19.s}, {z18.h, z19.h}
    ld1b {z19.b, z27.b}, pn12/z, [x10, #-12, mul vl]
    ret
    sdot za.s[w9, 0, vgx2], {z14.h, z15.h}, z3.h[0]
    smax {z4.b - z7.b}, {z4.b - z7.b}, {z12.b - z15.b}
    udot za.s[w10, 1, vgx4], {z8.b - z11.b}, z3.b
    sudot za.s[w10, 2, vgx2], {z0.b, z1.b}, z6.b[1]
    ret
    stnt1h {z1.h, z5.h, z9.h, z13.h}, pn13, [x10, x11, lsl #1]
    bfcvt z23.h, {z6.s, z7.s}
    fadd za.s[w10, 0, vgx4], {z8.s - z11.s}
    fmla za.d[w9, 2, vgx2], {z16.d, z17.d}, z8.d[1]
    ret
    fcvtzu {z10.s, z11.s}, {z8.s, z9.s}
    umops za7.d, p0/m, p4/m, z5.h, z18.h
    stnt1w {z7.s, z15.s}, pn10, [x10, x11, lsl #2]
    sqcvtn z8.b, {z12.s - z15.s}
    ret
    sumlall za.s[w10, 4:7, vgx2], {z12.b, z13.b}, z15.b[15]
    st1q {za15v.q[w13, 0]}, p7, [x10, x11, lsl #4]
    sumopa za3.s, p5/m, p0/m, z8.b, z17.b
    fmin {z12.d - z15.d}, {z12.d - z15.d}, {z0.d - z3.d}
    ret
    bfdot za.s[w9, 3, vgx2], {z14.h, z15.h}, z5.h[3]
    stnt1b {z1.b, z5.b, z9.b, z13.b}, pn15, [x10, x11]
    svdot za.s[w11, 5, vgx4], {z24.b - z27.b}, z13.b[2]
    ldnt1h {z1.h, z5.h, z9.h, z13.h}, pn11/z, [x10, x11, lsl #1]
    ret
    bfcvtn z27.h, {z10.s, z11.s}
    umlall za.s[w10, 4:7, vgx2], {z5.b, z6.b}, z13.b
    st1w {z3.s, z11.s}, pn9, [x10, #0x2, mul vl]
    umax {z0.b, z1.b}, {z0.b, z1.b}, z5.b
    ret
    luti4 {z0.h - z3.h}, zt0, z12[1]
    ldnt1d {z0.d, z4.d, z8.d, z12.d}, pn10/z, [x10, x11, lsl #3]
    add {z18.h, z19.h}, {z18.h, z19.h}, z2.h
    bmops za0.s, p1/m, p0/m, z27.s, z17.s
    ret
    bfminnm {z16.h, z17.h}, {z16.h, z17.h}, z8.h
    sclamp {z20.d - z23.d}, z16.d, z23.d
    bfmops za0.h, p4/m, p7/m, z18.h, z25.h
    fmax {z24.d - z27.d}, {z24.d - z27.d}, {z12.d - z15.d}
    ret
    addva za1.s, p4/m, p0/m, z24.s
    addha za0.d, p3/m, p3/m, z15.d
    movt zt0[48], x6
    usmlall za.s[w8, 4:7, vgx2], {z6.b, z7.b}, {z4.b, z5.b}
    ret
    fmls za.s[w10, 2, vgx4], {z4.s - z7.s}, z1.s[2]
    sub za.d[w9, 6, vgx2], {z4.d, z5.d}
    bfmla za.h[w11, 6, vgx2], {z22.h, z23.h}, z0.h[4]
    umlsl za.s[w11, 0:1, vgx4], {z16.h - z19.h}, z8.h[6]
    ret
    umin {z12.b - z15.b}, {z12.b - z15.b}, {z0.b - z3.b}
    fcvtn z23.h, {z16.s, z17.s}
    usmopa za1.s, p5/m, p4/m, z4.b, z9.b
    usmops za2.s, p6/m, p5/m, z24.b, z3.b
    ret
    bfmls za.h[w10, 7, vgx4], {z8.h - z11.h}, z2.h[6]
    fmops za1.s, p4/m, p1/m, z25.h, z4.h
    frintp {z24.s - z27.s}, {z0.s - z3.s}
    smin {z10.s, z11.s}, {z10.s, z11.s}, {z24.s, z25.s}
    ret
    bmopa za0.s, p5/m, p3/m, z10.s, z13.s
    uvdot za.s[w8, 5, vgx2], {z10.h, z11.h}, z6.h[0]
    uunpk {z14.d, z15.d}, z3.s
    scvtf {z24.s - z27.s}, {z8.s - z11.s}
    ret
    usdot za.s[w11, 5, vgx4], {z0.b - z3.b}, z8.b[2]
    luti2 z26.s, zt0, z5[6]
    smlsll za.d[w9, 0:3, vgx4], {z20.h - z23.h}, {z12.h - z15.h}
    bfmopa za0.h, p3/m, p1/m, z23.h, z4.h
    ret
    bfmin {z0.h, z1.h}, {z0.h, z1.h}, z8.h
    fmaxnm {z16.h - z19.h}, {z16.h - z19.h}, z2.h
    fclamp {z16.s, z17.s}, z1.s, z0.s
    frinta {z18.s, z19.s}, {z0.s, z1.s}
    ret
    ld1d {z2.d, z6.d, z10.d, z14.d}, pn11/z, [x10, x11, lsl #3]
    smops za0.d, p5/m, p1/m, z27.h, z24.h
    bfmlsl za.s[w10, 2:3, vgx2], {z12.h, z13.h}, z4.h[7]
    zip {z0.h - z3.h}, {z8.h - z11.h}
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
    mov w12, #0
1:  and x17, x12, #31
    add x17, x16, x17, lsl #6
    ldr za[w12, 0], [x17]
    add w12, w12, #1
    cmp w12, #64
    b.ne 1b
    ldr zt0, [x16]
    mov w13, #6
    mov w14, #11
    mov w15, #1
    ldr x10, =buffer + 2048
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
    add x16, x16, #128
    mov w12, #0
1:  str za[w12, 0], [x16]
    add x16, x16, #64
    add w12, w12, #1
    cmp w12, #64
    b.ne 1b
    str zt0, [x16]
    ldr x16, =saved
    ldr x17, =saved + 6160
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
    .quad 0x97d8e594953d6a9f, 0xebe784fe97e7ad93, 0x66b325a6f13f5a63, 0x5758ad00317e7142
    .quad 0x73ed6de78dc754d0, 0xb5c89785dbe51357, 0xe4d16fdc93f4000b, 0xc2eba194f260c39f
    .quad 0x7be6d5e32779b4cd, 0x244ccbbad9db7e0, 0xcf283f27e9c75aa0, 0xc24e1cbced4cf13
    .quad 0xfd4a2adf7da13a90, 0xceaed8de60529b79, 0xc2338a5670680250, 0x5a0737b1d1e4a8ef
    .quad 0xb4a1ead68f15dff3, 0xce32e54b3c8e5030, 0x4acb64a1d683f667, 0xea37017498aec99e
    .quad 0x24ca2f83010fa2ed, 0x2f53756c8f74b5cb, 0x4ff5c80ce00cd63a, 0xb3d023fbbd76a6a0
    .quad 0x214490bcfb2f9743, 0xbf82a8638e7f5741, 0xc4c666ab28b411cc, 0x96c83ba92b71706b
    .quad 0x3e1efe80713898a1, 0xf93bb8b65503b332, 0x5e5d36d92c2e2898, 0xaea8fbe20ad7a4ba
    .quad 0xce3bff21c9b72a8d, 0xb1da826c70dbfde1, 0xcbcd4f84a8fcdba0, 0x502e0cc466d89fd3
    .quad 0x8ea2be19b1c7a091, 0xb91a8df90b326d7d, 0x6b98a3b1eec7f263, 0xaee58a70aef05ca3
    .quad 0x5d68723e9bb522be, 0x91f5239c6733daca, 0xa1f0cf90c279ec2c, 0x57bd8d331248692b
    .quad 0xbec295c92687cb0e, 0x787d97b5fd7f87b4, 0xaa4284aa6a90bafa, 0x67219f03d2418889
    .quad 0xee22ae6440e37eb4, 0xddec474337a86f0e, 0xf3227474d8a390f2, 0xc6f68a664522e84b
    .quad 0x29bab767a31acb52, 0xcdffc9db4cceb58, 0xe10c664a9324f53e, 0xa7ba6e86061f48a8
    .quad 0x9c28880e3fae61c5, 0xafe7f3db8c5f2abf, 0xde3512bb3fd8fb5f, 0xc6e359cb9edfa815
    .quad 0xf9abe8f771fcbead, 0x271f60ed2dfa7b1a, 0x2ebce1d1a6577229, 0x7205dc42dd8fa284
    .quad 0x8987a2378489ac48, 0x5d808a1c65d88e0a, 0x8e4866e35918845c, 0xadc3874961038c4b
    .quad 0x84ee5a6e6504f738, 0x2518ccb89c5769a7, 0xee2b9615d34003ac, 0xd93b2b5132252952
    .quad 0x864257d4d99dd308, 0x903a7d0614edc313, 0xcc1b68112f34a230, 0x2467ebdee4177787
    .quad 0xe41f019b2849787f, 0x8d4a7154b2afd188, 0xdd9279a664e63e5d, 0x8e6da5681215a586
    .quad 0x6084dba4df289e33, 0x6eb1240ac871a322, 0x334412f58d235abb, 0x7b3a9215d69f9dc9
    .quad 0x4ffbe722673cc85b, 0x5623bf3e87065b70, 0x8a6b156e6c996d63, 0x15498d935dcf2664
    .quad 0xa795de555f47681f, 0xf9f185c9bf94ac3b, 0xc4424e158040277a, 0xac43f7697f051fae
    .quad 0x3045bc0f079f7a94, 0x47089c6cdb20523a, 0xac0e366594e98556, 0x5e9391a2bca1e204
    .quad 0x670629ee4146c772, 0x698bbb9795f205b8, 0xa4d3cc004743924e, 0x9153ea3e1e80ad39
    .quad 0x31a6db939a3e062f, 0x69842c43f4921507, 0x7e56e14be3aae32e, 0xdbde0ba6a1ae2fd6
    .quad 0xc35e1d5744f5ebf1, 0xb07e993d92cba1a5, 0x1c78f0d5801d7cad, 0xefc6a257ff12bd80
    .quad 0xb8cc743be5cbe424, 0xfebc241e61f9b775, 0xa94b0a17b5e8ce46, 0xb5aa1498824c7cd2
    .quad 0x5aa71bc6bb7e2463, 0x33b0d8d5b6c0536a, 0xc2281da1c219f529, 0xd7e672fefec5d411
    .quad 0xb9b98286ef60f22d, 0x5ec6b0a5b4002e10, 0x11ff9db5eda54378, 0xa19aacde91a2157e
    .quad 0x5cec66d02bee4790, 0x44de0bc27f25c7c1, 0x604413a37805e492, 0xd9f44f32b4afc183
    .quad 0xb0aa3af83c668eb3, 0x56271ccb4fae352b, 0x279df72f26359dfb, 0x56792c9a8581f35
    .quad 0xa024248d182bbdf2, 0x3ae0b887159a3753, 0x1e3071767e29d86c, 0x83fa5af9c790216
    .quad 0x6d607be970e068db, 0x3bac054cee1e85cf, 0xd79847fb778b3aab, 0xdc8d91733acce693
    .quad 0x82ffaed2b36bc568, 0x2a46294870ec3fc6, 0x4cb1a59d15d8c3fb, 0xbec6a4cefc1afe22
    .quad 0x5f5eadf97a1ca66, 0xcaf4197f6eb33afb, 0x3798dd80760f6a1, 0xfdbbe44c1224c83c
    .quad 0xd3da6483e40e2179, 0xb47fca97f312e701, 0x7f55dd79b723ed51, 0x785dc6a51267e4b2
    .quad 0xec53f6fd3ff851a5, 0xdccaafba3188c096, 0x405abc2b26eb0253, 0xb578eeb47f1f123
    .quad 0x2068faf85c243559, 0xaedbe42bf9cbc140, 0xc0c07947777375ad, 0x608088ee47af2b98
    .quad 0x76393b698a486f5a, 0xb507f0a2ad6da62, 0x7e2f8ca0af2859b7, 0x13c3cba6c1d52b44
    .quad 0x89b12c78cf2f75d, 0x84afb01e3f1de7b2, 0xb646eeb627e34a1c, 0x3227a977961fe4af
    .quad 0x7e99f01ce9cfd63b, 0xd62b706a01496da, 0xe1a06dfee7ade8a6, 0x15f147a48b26e774
    .quad 0xf1555cf2a676a2a2, 0x3122e17fd291e76d, 0x818a4b275774e25d, 0x29aa32a74e9bcab
    .quad 0x1650a51a28ee6be9, 0xb6338d50f5132a3c, 0x94ec8b06566b0312, 0x9d3eb95bad3269af
    .quad 0xfb4c9a5daa557390, 0x21f309752d0f420a, 0x8eab180a0a5d839d, 0xb485d179aefba2fe
    .quad 0x12fd227f517d283e, 0x61fb33ff9e53abc5, 0x9125f0b7ba929d53, 0xe9ca23f9038b8c30
    .quad 0x62da6b379c2b1118, 0xc9d2aa7493926da1, 0x29d1a0e458c16f27, 0x7d8cebe0296a10f3
    .quad 0xa504c4db6a788702, 0x987f24080abbdbea, 0xd66eaccbca494b3e, 0xf39bc6a77b672590
    .quad 0x3da0bf8c3e1f953b, 0x48f555c0c8b7ab53, 0x843975b0584ec70d, 0x3532edebe7405099
    .quad 0xb647750a7e400a2b, 0xef3aea928bd8c1a6, 0xfeca29c5f664b126, 0x4961bce483134f48
    .quad 0x9c8569c26cb58d40, 0xdbe377d950744fc2, 0x2085e01bcd713c89, 0x28883968f893a5c9
    .quad 0x89869bc562319a4f, 0x72b94a69d5d58288, 0x1ec083edf02cd66d, 0x623729f26e5c25b0
    .quad 0x98fe2bbbf4678b7b, 0xeb496fc5e0333e7c, 0x7ac78768ec4e0dc7, 0x9c2e9685f189302
    .quad 0x333e83c50496cf62, 0xcb6ffef6d6cc6e6a, 0xbf579d4ddcca98aa, 0xeb5e00f8c1cc2986
    .quad 0x5c9f516310412652, 0xa8cab15706a53a8a, 0x2bc3671acf8df05c, 0x1e079efb7ff3f7c5
    .quad 0x7eda584eb4b01c48, 0xa47faed721ed37d7, 0x9d0fc43cc60e210c, 0x36bc212619521936
    .quad 0xc0aeabdee31d1ca0, 0x5ba9f1041a07b150, 0xce5305eb6e2cd56c, 0x6d02cb0e43c0e74
    .quad 0x2805e3a945e3664, 0x70b51fc284fcaac5, 0x85ae8c61ad1f0194, 0x635a361deb7e6372
    .quad 0x449c9b0c63c47199, 0x991a7a195200c658, 0x67d88c3fc09e9df, 0x98cbf1dc0d9c3277
    .quad 0x51ff3122db092f50, 0xbb9eceb8e501c4ce, 0x96a5e42e6f2255f3, 0x7194ecf00040b337
    .quad 0xd65d5c811d92893d, 0xd0d63e6f1aab1c1a, 0xe70b0fa23a44832b, 0x1aedbdbc95f435ab
    .quad 0x329ec0acb8820217, 0x36bc3333a36b6c52, 0xa2965498ec4d2346, 0x3dd96618b1daa9b5
    .quad 0x11dcc8fcdd7fe015, 0xb6283c7af355329c, 0x46eb91cf574b70a, 0x106355fa566017ed
    .quad 0xc2aed14393e7fff5, 0xd02674eb2c7ac6c3, 0xd7312a09da319fcc, 0xaf4244a84b94d770
    .quad 0xa9bfd909cf07c5ab, 0x1636eea96779bb8c, 0x74cfb3ac20d5c2b6, 0x9222b5216f2c4644
    .quad 0xd295c2f2a1850048, 0xec094af6924c21c2, 0xeb559d571606bb88, 0x11f5af752313d904
    .quad 0x5a1c12f50b8e1272, 0xb8bcb4eed6b52cc4, 0xcee5a190f27548a2, 0x994e462b23652829
    .quad 0x7e251839ba604653, 0xddb6c655ef75d886, 0x7c3b478823152e16, 0xeb26bf86fe05150b
    .quad 0x565164ef9a5a519e, 0xd9243e743fc580cd, 0x83eff7e0508c8339, 0x6764fca81cd837e1
    .quad 0x6423fe7e74d35272, 0x33a7baff6d26d60f, 0x82c34322cf8508af, 0xdf73ba8e5cfe2c8b
    .quad 0x13c7a94d030cd729, 0x51a845f00264f9d8, 0x17fe943f2a365924, 0x2ebc5e3a1faadbc3
    .quad 0x6036fbdbab34a89, 0x5a05fe0dad33de47, 0x549d8ec90ec606b1, 0xfd556b91b6e01407
    .quad 0xb9a4b39a239f5b7b, 0x3156be50e0b4eafa, 0x2e8ce3c2dbe7f5fb, 0x7920d9e8d17598b3
    .quad 0x278a08864a86b21e, 0xb16d09740e0dff78, 0x56bd9eedc1d6c460, 0x634b3292639de1b4
    .quad 0x641039c296fe6eef, 0xaef5346b9bc887dc, 0xc4cfc972fd42c363, 0x8eac30c4a2d20ec8
    .quad 0xdb28983428ff22b5, 0xb5db92f86cd2c5e7, 0xd00701c6c6c3b41f, 0xbebf4b6fe5209184
    .quad 0x73b82f7a7f3abca4, 0x2bd4bb7405cf9617, 0xb5314dfe0e1fbc6f, 0xd94bdbd83cf0ccf9
    .quad 0xeac0c993496a0d39, 0xb9c868409e05155c, 0xfe6b406181422b42, 0x17ae5b21c89352e7
    .quad 0xce5796c11eb47c3b, 0xbae841f0e939b7e3, 0x263e7ab5dfc10221, 0x1fff71bb95822d5b
    .quad 0xee594240c1611f95, 0xc18bd561dc94b5e2, 0x98f3733073ef9d27, 0x327d11c17b5306ec
    .quad 0x47bacc7bf81c9133, 0x44931165d6018ef0, 0x3b6675362cfec2e1, 0xc91f05413e364163
    .quad 0xedb6b309acdf2397, 0xb30ebe10f848a1fd, 0x3d642484cfbb41ad, 0x617a2b1c09d74b3f
    .quad 0x3f62e3ab1f846902, 0xb22c083d8d1f01b7, 0x5fe31a9dd4cd1cc6, 0x1b677fd1358d5f6c
    .quad 0x2cfe0fd69566768c, 0xa9fd5ff36c92861b, 0x54fa466ffd3b9042, 0xfdbddfc70cc56cb8
    .quad 0xd44bc8b0a2ea1e46, 0x2274e374a2cd74e1, 0x322b664423217ad4, 0x5b215342468c94fb
    .quad 0xeb80384f73d310f5, 0xbec18d77b5a28cc3, 0x594180e34f01c3f2, 0xa5b9f27f15238611
    .quad 0xad984cd287253eb4, 0xb1481e9bc08ebbd3, 0x7a6516acb3077a03, 0x13c76f125e17d26
    .quad 0xe41c2761aa2e7d26, 0xfd0e33a7e4446ab4, 0x2798d2455f5d08a0, 0x7bf8715f1f69f6e6
    .quad 0xeb63e05c07170201, 0x2023d2c58ae47cee, 0x5cda8ed03d222014, 0x47e6e4d931fbbbd1
    .quad 0x28f9a28bb9b74d8a, 0x3b68b27ec45a7232, 0x3cc07a8205c98f21, 0xe006da907d04b378
    .quad 0xd1bc194060523dc4, 0xc2354773f5e62dac, 0xf4a32e56484a023d, 0x873eaa5f8921714d
    .quad 0x611e137434f25ab2, 0x887c489baa592dc, 0xf1e2e2e79db8e9c5, 0x8885bb544bb667ea
    .quad 0xa74ff166db9f17d2, 0x2bd41ce94ed63a6b, 0x5d263485e41f61b0, 0x781805ecb3fc1ff0
    .quad 0x6b6643ae7ed93132, 0xf0876244d97b7db0, 0x41b8be5b0b118d13, 0x3f76d891ae63e936
    .quad 0x63313c9d9b89c7af, 0xce40723c5892c56d, 0x876c84675c516f9, 0x2002baeddb178423
    .quad 0xea78b57421e48444, 0xebe94eee281fa707, 0xc681c7e7da48355e, 0x89509d8e3ba09c0c
    .quad 0xc9866a5e3cc69525, 0x2617aee84835641, 0xc1ad43214fc8518b, 0xd20ae79617bc446d
    .quad 0x5c304dad78445f34, 0xa3d03beffc3752d1, 0x401797d5efaf7123, 0x526d8c08944b449d
    .quad 0x1e45181021e5e626, 0xd06280f7c8fa4832, 0xd29664374b460c1d, 0x638b86d33ac34f65
    .quad 0xbf0e78353c1dbc81, 0x43f843e877e6e85e, 0x271643cc68d65d46, 0x5b5f1122c9efad56
    .quad 0x3c32635d63d1656c, 0x2e12e9819a63bf62, 0xf958885160317f56, 0x4a673b982de0fe12
    .quad 0xa80d5b04e1516b26, 0xf95f47eee0a76cdd, 0xbe14a73fb02415a0, 0x2de84f85e4737e37
    .quad 0xd86ca13578c4534a, 0xc651aacc70cac54e, 0x64ffe63f1209e770, 0x78bf839feb0911d2
    .quad 0xb0803835cf8ed57f, 0xb6881d8346d7efa4, 0x6807bec919264e56, 0x4975f07c99fb8426
    .quad 0x3e68e2eb55d7457b, 0x36fbdeb9929953c8, 0xe18a845acdc90faa, 0x29c918700a800053
    .quad 0x7aa8269f1c913605, 0x2c3e69ad15e1c5e6, 0xd6d8751fd0e3d4ec, 0xca60bb4bd1807613
    .quad 0x4b622a76bd01da, 0x1a6d4dea3e8f6929, 0xf72c9ae06a1becaa, 0x1a99659134a81e5
    .quad 0x61a8e545f5803505, 0x5157477e72701c34, 0xb25b3b1ea2278c8a, 0xf22ded640b20cb14
    .quad 0xfce30fae3a8c20af, 0x6f0d2c0c3075b359, 0xbbe78023b7c49119, 0xa7d340f4885325e1
    .quad 0xcf09e331e8b0a250, 0x19d6c4d8687c3fc, 0x49d0e2c057d9f61e, 0x51898b7f5b0efb01
    .quad 0x9f10bf86ab740c97, 0x5c6f3d36935be243, 0xd99917e35ecc2c3b, 0x3ca5cb2765dcab20
    .quad 0x8ae3aa871b455a59, 0x505361e71b67501e, 0x14ad7fb84dce45f5, 0xe42ca5a9d70d3849
    .quad 0x6d0090a27b7afdb8, 0x1af3dab2f9df9b13, 0x7b35da5cfcc7bdf, 0xb1480e41e6dbc3de
    .quad 0x79eae9f3e8b21a10, 0x1e36f2111e96a28e, 0x2173829292b75e4a, 0x7e32b580f3ba6203
    .quad 0xf9f4b30baead55c0, 0xe09fe0581d6a903a, 0x8274a00088e6a528, 0x92d1918820411787
    .quad 0xb486e530cba2beb3, 0xed1e4aa5602f6718, 0x18f544e0a9a5d321, 0x51e2a73d5e0ff169
    .quad 0x3b62ced86298b5c7, 0x1b13903c53f31d62, 0xd0ce56f7757bfdf4, 0x7ebdca8ae602befb
    .quad 0x7adf9d91370c1a34, 0x3304276e75d0967f, 0xccf2b6d6ad23796c, 0x2912a5757afb1973
    .quad 0x6afa19b6e8000921, 0x89152ce8f78b6d6f, 0x9dcf462994f92e37, 0x1cc1fdea2336ef46
    .quad 0xa7725d523c49cf9a, 0xc7ef0df01535debe, 0xcd6acd1edf48632f, 0x93bdd091e359b210
    .quad 0xcb82345b43fe46ac, 0xb70abf96d4dc5107, 0x57ba42667afd79f5, 0x1d16ec7ee4351ebc
    .quad 0x5a5bb342178b5412, 0x31fdb1cd85ffbe32, 0xcce4e1154c2f1dd8, 0x5db687808890d003
    .quad 0x6e28e6d8685f13ca, 0xbe7729f09a2b8151, 0xc91d80d905b22909, 0xe19130ede2124249
    .quad 0x293d6748d447e0c1, 0x21a14db520d93399, 0x70912c738aee3a2c, 0x8903f1b3846db5fe
    .quad 0xa08bc81229bd9f05, 0x820594ed188a3838, 0xccddeca41e14c90c, 0xeafb0d9a19963e3c
    .quad 0x7420fafe87f20db2, 0x522d095b1d8ec4b0, 0xe0ca0e1f5956afa4, 0x39811ba6c3fa7885
    .quad 0x472fc00cb90e3224, 0xe199e0fe1c8cfa2c, 0x474bddb14d7046b1, 0x739d901358e05ace
    .quad 0xfae6116d2ab27d8, 0xd5d0fe0deeb73052, 0x432bf2d7290512cb, 0xab6cfea26b69ed01
data:
    .quad 0x800000003f8ae148, 0xbeb4bc6a3fb0624e, 0x4100d2e94049b881, 0x4049404941004049
    .quad 0x507f0803e27f7f01, 0xb5ff0ffff2809c01, 0xb3a2031f8ef4c866, 0xdf9cf2934de6772b
    .quad 0x419deb8580000000, 0xbd99999ac1f170a4, 0x4049410040497e01, 0xcdf54100c4e84049
    .quad 0x87f007f80ffb701, 0x80ff9eff8b8080ff, 0x402005a1cac08312, 0x1afaaeda4
    .quad 0xba83126f80000000, 0x7f8000003ff7ef9e, 0x41007e014100c0e0, 0x3e72c548c0e0d04c
    .quad 0x80ff005780ff8080, 0xa80727f80ffd3e4, 0x4046233333333333, 0x56ec5c3221aafe04
    .quad 0x7f8000003fc00000, 0x3f2ccccd3f9851ec, 0x7e01404950b17e01, 0xd50d40494100b278
    .quad 0x807fc17fff0e80ff, 0x6f7fff7f0780be7f, 0xa489a0ff11a8edd, 0xd91ba94298528cfc
    .quad 0xc1b5c28f3fc00000, 0x420c1eb83f47ae14, 0x4049b5cbc0e0488a, 0xbd69c57fc0e0b4c5
    .quad 0xffff1580ffffff0b, 0xff80eb54803a807f, 0xf684c115, 0x161a94e26
    .quad 0x7f8000003fc00000, 0x3f40000042200000, 0x35857e01bbb6c0e0, 0x5426410041004049
    .quad 0x800c7f7f03012234, 0xadffff7f027f8180, 0x4fceb655, 0x31a6745e
    .quad 0xbd75c28f3fc00000, 0x411428f6bffeb852, 0x41007e013ee7b8cc, 0x7e01313141005514
    .quad 0xff9c8000077fff80, 0x8080808082a80fff, 0x10c0689bf, 0x138a2f852
    .quad 0x3fc0000080000000, 0x3f16872b3e322d0e, 0xc0e0398ed41c4100, 0x41003ae33decc0e0
    .quad 0xd380ff80078005f5, 0xff7f227f55ffb67f, 0x39ce1365, 0xbf83e69e
    .quad 0x7f8000004210cccd, 0x3fa000007f800000, 0x4c8247c335f24100, 0xc6ab404940494100
    .quad 0x7a647f0d047f7f0e, 0x80ff01e5ff08adff, 0x5cd9d35b, 0x172dbb6cc
    .quad 0xbeb74bc780000000, 0x3fc47ae1c21d0000, 0x40f736c74049b9aa, 0xc84d5590444d7e01
    .quad 0xff7fae7f80047fff, 0x2087f800d80077f, 0x4044ad70a3d70a3d, 0x116137d8c
    .quad 0xc20747ae80000000, 0xbfee560480000000, 0x3e3341005521487d, 0x41007e0139ff520e
    .quad 0x7fe47f7f54807f7f, 0x8080ff0a80803c3c, 0xc040cae147ae147b, 0x92d4843195242293
    .quad 0x8000000080000000, 0xc18c8f5c7f800000, 0xb26bc0e04100c0e0, 0xc0e04100330c4648
    .quad 0xffffe803807f7f7e, 0x7fffff8007ff047f, 0xc003604189374bc7, 0xbcfce32e24add2cf
    .quad 0xbefae1487f800000, 0x7f8000003fc00000, 0xc0e0353e46c5c0e0, 0xb2a053d7c0e04049
    .quad 0x8080b3ff8005ff7f, 0x7f3033ffff7f8080, 0xae2a54c8, 0xc0485ced916872b0
    .quad 0x8000000040d7ae14, 0xbe926e987f800000, 0x302cc6b6c3f6c0e0, 0xc0e0c0e0c57cc0e0
    .quad 0x47f7ffa7f05ff0d, 0x7f807f0c7f8080ff, 0x12270174, 0xc043cb4395810625
    .quad 0x3f0041897f800000, 0x3fc0000080000000, 0x347b41004100c0e0, 0xd5757e014049b693
    .quad 0x80000a7f9e037f7f, 0xff038003ff5d7f08, 0x4033049ba5e353f8, 0x402345a1cac08312
    .quad 0x41eeb8523fc00000, 0x3fc0000080000000, 0xc0e04100c0e0bfb1, 0xb9ef7e0141004049
    .quad 0xffd680c4072aff0d, 0x80807f14ff7f7f8c, 0xf17019d222ed5e24, 0xc03e21cac083126f
    .quad 0x7f8000007f800000, 0x7f8000003fc00000, 0x54e7ca817e01c5fd, 0x350ad2a4c0e0c4d7
    .quad 0xc4067fb643ff8080, 0x8002800aff1c06b8, 0x40247be76c8b4396, 0x40467c28f5c28f5c
    .quad 0x3fc0000080000000, 0x7f8000003fc00000, 0x3d76a03a41004100, 0x405c7e01c0e04852
    .quad 0xc3f0a006f80800e, 0x42cd0fce8080807f, 0x2c8cfd234fb0f092, 0x3b3df78f
    .quad 0x7f800000c1aa147b, 0x800000003fc00000, 0x7e01410044f54049, 0xd4f2bb73c0e0b802
    .quad 0x97fb9ffff1dffff, 0xffffff0c8080ff7f, 0x16ed77752, 0x8bb3536c895cf94
    .quad 0x8000000080000000, 0x7f8000007f800000, 0xbdde41007e014100, 0x404924e14100b17f
    .quad 0x7f641fffff0eff80, 0xf87f807f8080477f, 0xc044a5604189374c, 0x404446872b020c4a
    .quad 0x7f80000080000000, 0x415e147b3fc00000, 0x4100c143d3374100, 0x4848c0e0bfdb4049
    .quad 0xaff56cf0b0eff7f, 0xf403807f06ff067f, 0xb7a94926f4719211, 0x1ab994b80
    .quad 0x7f8000007f800000, 0xc1dbd70abf781062, 0xc0e03ad37e014100, 0x46f9410051117e01
    .quad 0x64800d5b80247f7f, 0x87809b80e07fba80, 0x2f9977dc, 0xd4e1e9f6
    .quad 0x3fc00000421e999a, 0x3f03d70a41fc6666, 0xc85cbaac54ab5421, 0x4049c0e0d3e54341
    .quad 0x4ff80ff80800b03, 0x40dff0bff050880, 0x3ffe45a1cac08312, 0xc01e7ced916872b0
    .quad 0x3ff8f5c33fc00000, 0x800000003fc00000, 0x4654d2ed7e01c0e0, 0x4672b92cc0e04049
    .quad 0x610ff5006380ff7f, 0x802bc909f1ff7ff2, 0xc0424978d4fdf3b6, 0x7a54e4ef5b02e934
    .quad 0x7f80000080000000, 0x7f800000c0a8a3d7, 0x4698d49b40497e01, 0xc0aa7e017e01cc42
    .quad 0xffff8001800d7f02, 0x807f7fcf7fd5ff7f, 0xfe9e54a43b79671, 0x9ec440aeee465142
    .quad 0x3f47ef9ec19547ae, 0xbf48312780000000, 0xd3d54049d4374100, 0x7e0134d3d54e4049
    .quad 0x640e0f052c7ffd80, 0xffff7fffff010b80, 0x915c8a6b0b7ee69f, 0xc041f76c8b439581
    .quad 0x7f8000007f800000, 0x3fc0000041fb0a3d, 0x3988cba07e013281, 0x474c3444c0e04100
    .quad 0xff0207807f80ff7f, 0xff0a0804ff80d880, 0xb571a8dc8e0508d1, 0x1eebb546dd913334
    .quad 0xbfc49ba641827ae1, 0x3fc000003fc00000, 0x4049c0e0c0bf4049, 0xc0e07e0141001085
    .quad 0x808080ff0380ff7f, 0x7f7f0b80807f800a, 0x402c410624dd2f1b, 0x4031f8d4fdf3b646
    .quad 0x7f8000003fc00000, 0xbf3916873ff0c49c, 0xc0e0bf8dc141c0e0, 0x455941007e017e01
    .quad 0xffcf5152ff0e037f, 0x7f7f0d8002800c80, 0xf23967b3, 0xc02ed4e88e233f8e
    .quad 0x80000000bf424dd3, 0xbfe5604241ad851f, 0x4049550ab2b136d9, 0x41004100c7494100
    .quad 0x80807fff7fff800f, 0x7ff20580ae07997f, 0x1813110d, 0xc0430e76c8b43958
    .quad 0x3fc0000041a770a4, 0x4110a3d77f800000, 0x41007e013fb54049, 0x5384c0e040494049
    .quad 0xa280800301010a1c, 0xffff8080051cffff, 0xc0467e353f7ced91, 0x35900dd7188caa67
    .quad 0x3fc000003fc00000, 0x7f8000007f800000, 0x4049b9477e014d20, 0xc0e0410040494049
    .quad 0xba7cf5fffb0480ff, 0xebff0e18ffff0fff, 0xc037f020c49ba5e3, 0x40376083126e978d
    .quad 0xc13b851f3fc00000, 0x414c28f63f778d50, 0x7e01b83eba204100, 0x4100410041004100
    .quad 0xf7f64010affd6ac, 0xff7f0ed0ffffff08, 0x149aa3ae8, 0x153d52b44a0ed742
    .quad 0x80000000c0b851ec, 0x3fc00000c19eb852, 0x4100468841007e01, 0x373a4049b97ad3ad
    .quad 0x808a0e7f8092ffff, 0xac807f80ff060eff, 0x1bdf56393, 0x4c9bb036
    .quad 0x411051ec4124f5c3, 0x420c70a480000000, 0x41004779c0e07e01, 0x45fbc0e0b3524049
    .quad 0x800a80ff0cff04ff, 0x807f9480ff7f7f5f, 0xb450e230, 0xc038f810624dd2f2
    .quad 0x3fc000004201999a, 0x800000003f83f7cf, 0xb709b474c0e0ba36, 0xb453c0e0c0e0d522
    .quad 0x4129ffff807fff80, 0xffff80ff80ff807f, 0x2d5e4814135d0366, 0xc02a94fdf3b645a2
    .quad 0x3fc000003fc00000, 0x7f80000080000000, 0xc755c0e041004100, 0xc16040497e014049
    .quad 0x80f1b20f7b077f80, 0x80800e80ff3f0aff, 0xc5057ae0, 0x12cd9af1b
    .quad 0x404d70a43fc00000, 0x8000000080000000, 0x4100503c4100d4d7, 0x7e0140497e014788
    .quad 0xbe8fffc0aff3403, 0xcf0a00ffa37f09ff, 0x1cae384b4, 0xc044e3126e978d50
    .quad 0x80000000bee56042, 0xc1d147ae3e872b02, 0x4049cf7d7e01b6b1, 0xaa00c0e035744049
    .quad 0x10c160401808080, 0x80077f26d4807fff, 0x2e23869eb52a417d, 0xbff90a3d70a3d70a
    .quad 0x3fc00000c16d47ae, 0x3fc000003fc00000, 0x40497e012e5fbc93, 0x410054d941004100
    .quad 0x5800680ffffff7f, 0x497f047f80800aff, 0xb438697c59d62bc1, 0xbc2d6ca19be63946
    .quad 0x7f8000007f800000, 0x7f80000041fe28f6, 0x529841003f7dc85b, 0x32ea4100c0e0c0e0
    .quad 0x6809f7f28ff6e07, 0xff017fffff808080, 0xdc0f4c86, 0x4042fe147ae147ae
    .quad 0x3fc2b02180000000, 0x3fc0000080000000, 0xc0e0404941004100, 0x41004100a7f0bb95
    .quad 0x7f80ffff7fff80ed, 0xffe6ae0de4ff7f80, 0xc043ce5604189375, 0x1614e947c
    .quad 0xc1ea28f67f800000, 0xbf8fbe774126147b, 0x4100bbc94049b872, 0x40494977cfc37e01
    .quad 0xff80ff040d7f8ae1, 0x1bd3e7fffff8080, 0xb02d390d, 0xeecd783afbc9bac6
    .quad 0x3fc0000080000000, 0x3fc00000c070a3d7, 0xb2207e017e014100, 0xbeb4404934dfc0e0
    .quad 0xa7ff6980807f0a80, 0x800d047f090a5a80, 0x5182d3fc9cac5eeb, 0xc003d2f1a9fbe76d
    .quad 0x80000000bf9624dd, 0x3fc0000080000000, 0x7e01d5604100c0e0, 0xcf7641007e014100
    .quad 0x9027fff7fff807f, 0x80d5ffffff800b08, 0xe2770a60297758ad, 0xc04005604189374c
    .quad 0x7f80000080000000, 0x7f800000c1b2b852, 0xbb04404941007e01, 0x396cbbc24049ad95
    .quad 0x7f7f0c80ffff0080, 0xff7f7f2aff7f807f, 0x404844dd2f1a9fbe, 0x19efd774
    .quad 0x800000003fc00000, 0x800000003fc00000, 0x41004100d4c4d0e1, 0x4100c48e7e01c0e0
    .quad 0xd80ff80ffff7c7a, 0x807f0d7fff7f7fff, 0xc046a7ced916872b, 0x9a99a57c497584ab
    .quad 0x3fc2d0e57f800000, 0xc1d6f5c380000000, 0x4049d11b7e0139a5, 0x404941007e01b604
    .quad 0x817f09ff108080ff, 0xff3bffff7f410c80, 0xaec053e0da46d897, 0xc03912b020c49ba6
flags:
    .word 0x80268018, 0x1018012, 0x2f7777, 0x5a5a8008, 0x80088012, 0x287777, 0x80048004, 0x5a5a0028
    .word 0xffff003c, 0x2f8009, 0x5a5a00ff, 0x11118012, 0x8034ffff, 0x10100016, 0x8012001a, 0x3c1010
    .word 0x80267777, 0xffff0f0f, 0x288018, 0xa3c58018, 0x8012002f, 0x1010028, 0x8009002f, 0x3b6d8026
    .word 0x380016, 0x388008, 0x3c00ff, 0x80123b6d, 0x80080028, 0x80267777, 0xa3c53b6d, 0x11110028
    .word 0xc3a58026, 0x8026001a, 0x10100038, 0x77771010, 0x1010001a, 0x77770038, 0x777700ff, 0x168009
    .word 0x5a5a1111, 0x2f8001, 0x80268008, 0x7777002f, 0x8034c3a5, 0x38002f, 0x8026002f, 0xc3a5a3c5
    .word 0x80268004, 0x1a001a, 0x8008a3c5, 0x80343b6d, 0x8001ffff, 0xf0f0101, 0x8034003c, 0x1600ff
    .word 0x28003c, 0xc3a58008, 0xf0f0f0f, 0xff0038, 0x80085a5a, 0x80087777, 0x80341111, 0x80268026

    .bss
    .balign 16
saved: .skip 6160

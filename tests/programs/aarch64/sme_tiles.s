# exit: 0
    .arch armv9-a+sme+sme-f64f64+sme-i16i64+sve2-aes+sve2-sm4+sve2-sha3+sve2-bitperm+f64mm+f32mm+bf16+i8mm+fp16
    .text
    .global _start
_start:
    smstart
    mov x0, #0
    bl seed
    mov za0v.h[w13, 6], p2/m, z17.h
    ld1d {za6h.d[w13, 0]}, p6/z, [x10, x11, lsl #3]
    sumopa za6.d, p0/m, p2/m, z2.h, z14.h
    st1d {za3v.d[w15, 0]}, p6, [x10, x11, lsl #3]
    mov z2.q, p7/m, za1h.q[w15, 0]
    st1q {za2h.q[w14, 0]}, p3, [x10, x11, lsl #4]
    mov z10.h, p3/m, za0v.h[w15, 7]
    st1q {za9v.q[w14, 0]}, p0, [x10, x11, lsl #4]
    bl sum
    mov x0, #5
    bl seed
    mov za1h.d[w15, 0], p0/m, z10.d
    mov z12.s, p6/m, za0h.s[w12, 1]
    ldr za[w15, 1], [x10, #1, mul vl]
    mov z7.q, p2/m, za10v.q[w12, 0]
    addha za3.d, p2/m, p1/m, z7.d
    ld1b {za0h.b[w12, 15]}, p0/z, [x10, x11]
    mov z2.h, p2/m, za0h.h[w13, 1]
    mov z0.s, p5/m, za2v.s[w15, 0]
    bl sum
    mov x0, #10
    bl seed
    str za[w13, 13], [x10, #13, mul vl]
    mov za10v.q[w13, 0], p3/m, z28.q
    mov z5.d, p7/m, za5v.d[w15, 0]
    fmopa za6.d, p3/m, p0/m, z9.d, z7.d
    smops za2.d, p7/m, p6/m, z25.h, z16.h
    st1b {za0h.b[w12, 13]}, p1, [x10, x11]
    mov z11.b, p5/m, za0v.b[w12, 4]
    addva za2.d, p4/m, p4/m, z29.d
    bl sum
    mov x0, #15
    bl seed
    addha za3.s, p6/m, p7/m, z31.s
    st1h {za1h.h[w14, 2]}, p4, [x10, x11, lsl #1]
    ld1h {za1h.h[w15, 6]}, p4/z, [x10, x11, lsl #1]
    mov za3v.s[w14, 3], p7/m, z12.s
    mov z1.b, p6/m, za0h.b[w13, 4]
    st1b {za0v.b[w14, 3]}, p7, [x10, x11]
    st1d {za7h.d[w14, 0]}, p5, [x10, x11, lsl #3]
    mov z11.d, p5/m, za6h.d[w13, 0]
    bl sum
    mov x0, #4
    bl seed
    bfmopa za2.s, p7/m, p2/m, z6.h, z26.h
    ld1w {za3h.s[w15, 3]}, p3/z, [x10, x11, lsl #2]
    st1h {za1v.h[w12, 6]}, p5, [x10, x11, lsl #1]
    addva za2.s, p1/m, p3/m, z17.s
    mov za5h.q[w14, 0], p0/m, z29.q
    mov za1h.h[w12, 6], p6/m, z5.h
    ldr za[w12, 0], [x10]
    ld1q {za10h.q[w12, 0]}, p4/z, [x10, x11, lsl #4]
    bl sum
    bl print
    smstart sm
    mov x0, #9
    bl seed
    mov za0v.b[w12, 7], p4/m, z16.b
    st1w {za0v.s[w14, 2]}, p5, [x10, x11, lsl #2]
    sumops za1.d, p7/m, p3/m, z29.h, z11.h
    mov za0h.b[w13, 4], p1/m, z30.b
    bfmops za1.s, p2/m, p0/m, z8.h, z8.h
    usmops za3.d, p5/m, p2/m, z22.h, z18.h
    st1w {za3h.s[w15, 2]}, p5, [x10, x11, lsl #2]
    smopa za1.d, p6/m, p3/m, z26.h, z19.h
    bl sum
    mov x0, #14
    bl seed
    mov za2h.s[w12, 1], p1/m, z19.s
    usmopa za0.d, p0/m, p7/m, z0.h, z26.h
    fmops za3.d, p6/m, p7/m, z19.d, z31.d
    mov za2v.d[w12, 0], p1/m, z12.d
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
    mov w12, #0
1:  ldr za[w12, 0], [x16]
    add x16, x16, #16
    add w12, w12, #1
    cmp w12, #16
    b.ne 1b
    sub x16, x16, #256
    mov w13, #6
    mov w14, #11
    mov w15, #1
    ldr x10, =buffer + 1024
    mov x11, #5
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
    add x16, x16, #48
    mov w12, #0
1:  str za[w12, 0], [x16]
    add x16, x16, #16
    add w12, w12, #1
    cmp w12, #16
    b.ne 1b
    ldr x16, =saved
    ldr x17, =saved + 912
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
    .quad 0xf23970e7ec916c85, 0x3490b514191207b8, 0x7f80ff0100027fff, 0x8000000000000000
    .quad 0x643d66ae7152766, 0x8000000000000000, 0xcdbb091e6329d795, 0xdb87c159db791bcd
    .quad 0x3a1571fdb323de89, 0x9314cd4d99f8b29, 0xbfb9d9e14df005af, 0x10f4913bf07f3fc4
    .quad 0x7a2004c710d9d703, 0xbe0ed811f2c49d4f, 0x314153713764b7d9, 0x39eda348455ef033
    .quad 0x682fcc010821e9c6, 0x5fbafebd918ee45c, 0x7f80ff0100027fff, 0x62f4de5eb6342b23
    .quad 0xf5d2f5af461db961, 0x85af4a82ff9c2e15, 0x7f80ff0100027fff, 0xe36c842a40d03deb
    .quad 0x7f80ff0100027fff, 0xd350be31847a1f9, 0x49f9ea4c120e8f44, 0x6079105c8785a254
    .quad 0xa9c32136ce9aa5fd, 0x9617402a87c9617e, 0x859b11e1e615cfae, 0x2e7873d061ca4ddf
    .quad 0x861bfb4cf4d03405, 0x8000000000000000, 0x78c02307aeb0da7b, 0xad8d5c85570c3d7e
    .quad 0x7f80ff0100027fff, 0x7f80ff0100027fff, 0x5eed23253b84e300, 0xc4524d897e8d2132
    .quad 0x8000000000000000, 0xe272a5ed22d0a1cc, 0x8000000000000000, 0xc227cfd2b455e37c
    .quad 0x4824f9eb1703050, 0xc44b915da11d9e1e, 0x8000000000000000, 0xd9ac1a23c4251bba
    .quad 0x7f80ff0100027fff, 0xc44be768e0087ba9, 0x8000000000000000, 0xcc63bbb911eeded9
    .quad 0x101eb4d3fb941d2, 0xe68e908943dfccb5, 0xef4277fb151cf2b4, 0x5953d3cf85b71280
    .quad 0x422e27fddff05617, 0xed5e6e9c0e1331c9, 0xb25628570d6561db, 0x7f80ff0100027fff
    .quad 0x303a8db9241cd4b5, 0x629eb4f06c3dd3b0, 0x7f80ff0100027fff, 0x7f80ff0100027fff
    .quad 0x77eb6bc9cdd3b898, 0xa9d82d46d329acef, 0x7f80ff0100027fff, 0x8000000000000000
    .quad 0xb97424f354f3ea6b, 0x7f80ff0100027fff, 0xfc7ac223346321de, 0xa99aad0efecea55b
    .quad 0xb43fd19cd3b5b60a, 0x8000000000000000, 0xc9034a84b205065, 0x7f80ff0100027fff
    .quad 0x8000000000000000, 0x877db15379f90918, 0x7f80ff0100027fff, 0x8000000000000000
flags:
    .hword 0xffff, 0x5a5a, 0x1111, 0x0101, 0x00ff, 0xa3c5, 0x7777, 0xffff
    .hword 0x1010, 0x0f0f, 0x8000, 0x0001, 0x3b6d, 0xffff, 0x0000, 0xc3a5
buffer:
    .quad 0x731ab8ab38cd2846, 0xda2fcb3551783656, 0xf024b29b7a15e8d6, 0x6b1c0b58b65ba574
    .quad 0xb485bbb6c533bf4a, 0x88f4810e5f25c395, 0xc79e08d5726469f3, 0xb9860453ed752d88
    .quad 0x508ea0e9ef15456a, 0xd11d3b29e660e32, 0xc4e6e5921addee36, 0x167e07fd74aa8efa
    .quad 0xec26621aa305d714, 0x220f92174751ba45, 0xdbb350e609918f4a, 0xf1831efbfb2cffcd
    .quad 0x8ebb7095e8df1bff, 0x102dab402103002e, 0xaf1e859e7743236d, 0x8fdeee79e8d748e
    .quad 0xa85a37724ccb42d3, 0xda3855cc118bd57b, 0xa9185c36c02ca748, 0x573e9ee6c550b07d
    .quad 0x8511fd5b6ff666b5, 0x25137cda15f07a3a, 0xb28bdfc264d41a3e, 0xb743765c181312c3
    .quad 0xbc6a0904f6a96fef, 0x829c80e0d1d286c, 0xe8e9a8f149bc55a8, 0xab9a7a55c496c1c8
    .quad 0x87afd780229210c1, 0xb33d82671b46d06c, 0x50e5d99712156cb8, 0xd18b7a6329fac3ac
    .quad 0x9a89d8c18827ae79, 0x6806686bd5458319, 0x3d5a00942b4afd93, 0x630a20492c76803f
    .quad 0xce91c63fc3d48ef7, 0xb5393c856d0037f2, 0x5cc82e125689497f, 0xe42016131f8e9532
    .quad 0x7544cebf3e29db35, 0x8d4b5072f8c494d3, 0x1778baf41df279f3, 0xf1657ebb42731b87
    .quad 0xf0954f63bd9b8f9b, 0xb85e4882e4497a38, 0x62fff3b3e77d3699, 0x39fa1b8379076114
    .quad 0x2f594c37f4d67730, 0xcf9554979aa31ecb, 0xc23e35dc49e8a804, 0x64a8dba777197aab
    .quad 0x33ad7c58b74e4096, 0xc9929743bbe6f1cc, 0xbfbe5b90212fc8f0, 0xea5f1586319395bb
    .quad 0x7db52cc3f54f65a9, 0xde0f60c61b645c95, 0x8356e55ed03b868e, 0xcd5a79dd56beedee
    .quad 0x71499e83f77e472, 0x83484d254151fcb3, 0xd06bd15e781e75dc, 0xb2008837fd95ebcd
    .quad 0xf9ea4efb26059e08, 0x9d88490bdac257f7, 0x503dc89f523cb258, 0xbab8d9432c3d510c
    .quad 0xd942170fbea784ed, 0xaec0038657731384, 0xa8deeb3530018706, 0xe6f0abd6b1d80f5
    .quad 0x7c123d2592735, 0x3b51ab7cdcf16762, 0x5803b278932c207f, 0xc996c13002aa93ce
    .quad 0x411bfbe3c36fe688, 0xa1379af9b455447, 0x99b179fe63f0079, 0xff625f89f3b7977f
    .quad 0x3a591ecd53ba4376, 0x515aa5a5d936d9c2, 0xe193357cd1a422cd, 0xf3198dc244170bdc
    .quad 0x4d33964b5da7999d, 0x9e2a14495fe903d1, 0x64f82b135a56652f, 0x48b1887260d488cc
    .quad 0xf1588d401c38d14f, 0x3392b763a2609d1, 0xad0072bee8d738c5, 0xc19c3e6c691b3fb2
    .quad 0xc50d583da2c487bd, 0x912526e3e3258918, 0xe96c83dbc16e22e4, 0xd124548a3e8f302b
    .quad 0xa4eafed3eb69d4dd, 0xd5e16cecdde6f8e, 0xe3b6c559fd9ab603, 0x2be26f9fba624d33
    .quad 0x26896c8ac13d2f4e, 0x4e899f6dd021bf8b, 0x812a1df240d2d66b, 0x536ed7b9a7eb2d45
    .quad 0x6fdec9b36173a49f, 0x4e9ecde1d6f6bd9d, 0x3d6392ae22331c2d, 0xb697bc828a03fb0f
    .quad 0xabbe585b561ee46b, 0xe0aa96dd2138000, 0xe558cc34586426d5, 0x2c3357fbd8076f63
    .quad 0x51d87b87d90e6cf2, 0xc63e3ea1e0fbc5a9, 0xdb6fdd5c239b45ee, 0xf464d9a2f03132ea
    .quad 0xdf862a39be873fe7, 0x8ae7a701ad4b8026, 0xe93c7617a7077e66, 0xcb28dcd70c49c999
    .quad 0xd7b73ceadec27a98, 0xfaabac828c3a9c58, 0xf237eb4374a89438, 0x78603d0056dd34fb
    .quad 0x7637facdc86cb2a1, 0xbfb82381c840a654, 0xd65d4b2fdeae566a, 0xbabcaddc36d0fca7
    .quad 0x5c64146c5727037e, 0x1063786d3fd50f63, 0x1e4c0b6f19b3a699, 0xe2f9416b53bf2e03
    .quad 0xe72dadd106a735c5, 0x68bfba3cbea949b, 0x5eba2fa63a22e5a8, 0x9d74824412165c30
    .quad 0x7f7465dc1152405d, 0xd73466bbdb91fef, 0xdc22d36d32ccfbbc, 0xa3dbea88764a1937
    .quad 0x4fa6f43e66df472b, 0x7a05a013cd6a098f, 0x60cbf505f43d9aaf, 0xa37d6c934f546b69
    .quad 0xe314de97a1de7fa5, 0x93a3f8e1e50d49cf, 0x518adcfd7870f85f, 0x584f69d5e6506b0a
    .quad 0xd6c133f4bbd61d5d, 0xbd33bb944fc00bf8, 0x5a2e7a3ddfbae382, 0xea1f233892c1b371
    .quad 0x9991ff471b1b33be, 0xff6e109d966592f7, 0xe560b2acd4475930, 0x11857d7484beb5b8
    .quad 0x7235faed7be912da, 0x3059b326a9a1605, 0xf4acf0f4e165f397, 0x3a22a939aa6092e7
    .quad 0x355b10cc353b2422, 0x8af2d45c5cc3c50c, 0xed7786035cffe8c5, 0xa8a698ebf56aeea0
    .quad 0xdcfb206fb226ce6b, 0xa7a06a4d1ff6a96f, 0x91809dd7ea115863, 0x7626ef8308ee3d51
    .quad 0x91b94baf97435283, 0x60ce7bd6eaf4f8b, 0x218895dbb7ac85ca, 0xffac87566de7b706
    .quad 0x2f0e293b17a34b0e, 0x4a7e965f860fe843, 0x83e3f08fd206817e, 0xbeb84eaac9f3508d
    .quad 0x19ff59885b4b0598, 0xcb3d77d038ea7ae8, 0x9a919e51beac321f, 0xecac7cbcd3dca85
    .quad 0x5de1ac9c3810e8b1, 0xf1301853e2137ec5, 0xbcd0bca4fe107b33, 0x2861b69b6ef7c338
    .quad 0xa30eda12616e750d, 0x13b62571b5b9099c, 0x6ab45dbcee054dcb, 0x53c75c9533a42d68
    .quad 0xfddb3c024d406445, 0x83fa7d7f543bb063, 0xf8f536d9bb71bb7a, 0x7dc40e702fd32149
    .quad 0xc08ee1148bff8c3f, 0x2c63e3c801433ec, 0xdf0ba40fab1f1868, 0x9ad8533a24ac5699
    .quad 0x60c447dff4e7f0cf, 0xd4e8829cfffd6320, 0xe667c27e8fa40389, 0x2a00392ccb930931
    .quad 0x47e017e2eef856b, 0xa6360962e9026c0e, 0xe10343f38d27d319, 0x1ce09a42c27042c5
    .quad 0x91b0955ede54113c, 0xdacc11a5c992d63, 0xe304cfcec8a216d, 0x8141c3583517c6b3
    .quad 0xe6bf892e05ff0991, 0xd9e5d1f0809d7b41, 0xb6e038d3e60ee510, 0xb6667f60e6840b01
    .quad 0x37112fe1f4787e84, 0x76600d5f82c3a711, 0x278955aceec09be3, 0x36a00b418f59da0b
    .quad 0x27389cb724c847ce, 0x70322505a18de084, 0x7c977ddcdabfbce, 0x22e15a226c81781a
    .quad 0xb00488a19a240703, 0x9aa9d60042572ede, 0x3bd90c0746a8bb74, 0x376833596b96df2e
    .quad 0xa0e3f6868362a883, 0xddd6b2777e1d0ce, 0xc61881a217a4ba3b, 0xcd7ccd770173ae66
    .quad 0xe73a6bff5717b70f, 0x2a598fe1b786fd39, 0xc864af94bf94536c, 0x89df78cb3caf88ca
    .quad 0x3b69e043417071b0, 0xd26901d0844520f4, 0x3b6e9fea2cead93b, 0x2cc533ae9a591119
    .quad 0xdf5417efe775b5e7, 0xf9dcdd2633b61323, 0xb8b66d0c95e409d2, 0x1c1c3f2db885cc30
    .quad 0x765ca91ebfcca95d, 0x981bcf07b64b4795, 0x37412104b5e841e0, 0xd606ba4c45c51002
    .quad 0x6ca62f9ad69e4594, 0x82c8e47becd3198e, 0x7d07d09f0d7459d6, 0x71975ef1b251b4
    .quad 0xde8789f7714fe6ca, 0xde59942a161a49cd, 0xe5ce932311d39b27, 0x8f2fd1a1cbff450e
    .bss
    .balign 16
saved: .skip 1024

# exit: 0
.arch armv9.4-a+sve2p1+sve2-aes+sme2p1+b16b16+sme-f16f16+sme-f64f64+sme-i16i64
.text
.global _start
_start:
    mov w27, #0
    mov x25, #0
    bl seed
    aesmc z14.b, z14.b
    ext z9.b, {z24.b, z25.b}, #0xd2
    extq z15.b, z15.b, z19.b, #0xb
    ld1b {z12.b - z15.b}, pn10/z, [x10, #0x4, mul vl]
    bl sum
    add x25, x25, #1
    bl seed
    ld1b {z0.b - z3.b}, pn15/z, [x10, x11]
    ld1d {z12.d - z15.d}, pn14/z, [x10, #0x10, mul vl]
    ld1d {z16.d - z19.d}, pn11/z, [x10, x11, lsl #3]
    ld1d {z8.d - z11.d}, pn8/z, [x10]
    bl sum
    add x25, x25, #1
    bl seed
    ld1d {z18.q}, p6/z, [x10, #-4, mul vl]
    ld1d {z15.q}, p0/z, [x10, x11, lsl #3]
    ld1h {z0.h - z3.h}, pn12/z, [x10, #0x14, mul vl]
    ld1h {z24.h - z27.h}, pn14/z, [x10, x11, lsl #1]
    bl sum
    add x25, x25, #1
    bl seed
    ld1q {z5.q}, p2/z, [z31.d, x11]
    ld1w {z12.s - z15.s}, pn14/z, [x10, #-32, mul vl]
    ld1w {z16.s - z19.s}, pn14/z, [x10, x11, lsl #2]
    ld1w {z16.s - z19.s}, pn10/z, [x10]
    bl sum
    add x25, x25, #1
    bl seed
    ld1w {z24.q}, p6/z, [x10, #0x4, mul vl]
    ld1w {z11.q}, p5/z, [x10, x11, lsl #2]
    ld3q {z18.q - z20.q}, p1/z, [x10, #0xf, mul vl]
    ld3q {z12.q - z14.q}, p1/z, [x10, x11, lsl #4]
    bl sum
    add x25, x25, #1
    bl seed
    ld4q {z9.q - z12.q}, p3/z, [x10, #-28, mul vl]
    ld4q {z13.q - z16.q}, p5/z, [x10, x11, lsl #4]
    ldff1h {z3.s}, p6/z, [x10]
    ldff1sb {z6.d}, p0/z, [x10]
    bl sum
    add x25, x25, #1
    bl seed
    ldff1sb {z23.h}, p6/z, [x10]
    ldff1sw {z9.d}, p0/z, [x10]
    ldnt1b {z8.b - z11.b}, pn13/z, [x10, #0x14, mul vl]
    ldnt1b {z0.b - z3.b}, pn12/z, [x10, x11]
    bl sum
    add x25, x25, #1
    bl seed
    ldnt1d {z4.d - z7.d}, pn11/z, [x10, #-20, mul vl]
    ldnt1d {z8.d - z11.d}, pn8/z, [x10, x11, lsl #3]
    ldnt1d {z12.d - z15.d}, pn15/z, [x10]
    ldnt1h {z0.h - z3.h}, pn11/z, [x10, #0x4, mul vl]
    bl sum
    add x25, x25, #1
    bl print
    bl seed
    ldnt1h {z24.h - z27.h}, pn10/z, [x10, x11, lsl #1]
    ldnt1sw {z26.d}, p1/z, [z31.d]
    ldnt1w {z0.s - z3.s}, pn9/z, [x10, #-24, mul vl]
    ldnt1w {z24.s - z27.s}, pn8/z, [x10, x11, lsl #2]
    bl sum
    add x25, x25, #1
    bl seed
    orqv v24.16b, p0, z12.b
    orqv v1.2d, p6, z22.d
    orqv v24.4s, p5, z11.s
    orqv v21.8h, p1, z12.h
    bl sum
    add x25, x25, #1
    bl seed
    pext {p8.b, p9.b}, pn15[0]
    pext {p12.d, p13.d}, pn10[0]
    pext {p6.h, p7.h}, pn13[1]
    pext {p12.s, p13.s}, pn15[0]
    bl sum
    add x25, x25, #1
    bl seed
    pfalse p11.b
    pmov p13.b, z16
    pmov p12.d, z8[3]
    pmov p6.h, z11[1]
    bl sum
    add x25, x25, #1
    bl seed
    pmov p11.s, z14[2]
    pmov z1, p11.b
    pmov z21[1], p1.d
    pmov z5[0], p1.h
    bl sum
    add x25, x25, #1
    bl seed
    pmov z9[2], p0.s
    ptrue pn12.b
    ptrue pn10.d
    ptrue pn13.s
    bl sum
    add x25, x25, #1
    bl seed
    rdffr p2.b
    rdffr p12.b, p5/z
    rdffrs p13.b, p7/z
    setffr
    bl sum
    add x25, x25, #1
    bl seed
    splice z4.b, p0, {z24.b, z25.b}
    splice z6.d, p6, {z1.d, z2.d}
    splice z25.h, p5, {z0.h, z1.h}
    splice z11.s, p3, {z22.s, z23.s}
    bl sum
    add x25, x25, #1
    bl print
    bl seed
    sqcvtn z24.h, {z24.s, z25.s}
    sqcvtun z15.h, {z16.s, z17.s}
    st1b {z16.b - z19.b}, pn9, [x10, #-16, mul vl]
    st1b {z20.b - z23.b}, pn11, [x10, x11]
    bl sum
    add x25, x25, #1
    bl seed
    st1d {z12.d - z15.d}, pn9, [x10, #0x4, mul vl]
    st1d {z16.d - z19.d}, pn12, [x10, x11, lsl #3]
    st1d {z19.q}, p6, [x10, #0x6, mul vl]
    st1d {z19.q}, p3, [x10, x11, lsl #3]
    bl sum
    add x25, x25, #1
    bl seed
    st1d {z24.q}, p4, [x10]
    st1h {z16.h - z19.h}, pn9, [x10, #-16, mul vl]
    st1h {z4.h - z7.h}, pn12, [x10, x11, lsl #1]
    st1h {z20.h - z23.h}, pn10, [x10]
    bl sum
    add x25, x25, #1
    bl seed
    st1q {z17.q}, p0, [z31.d, x11]
    st1w {z24.s - z27.s}, pn15, [x10, #-12, mul vl]
    st1w {z8.s - z11.s}, pn14, [x10, x11, lsl #2]
    st1w {z24.s - z27.s}, pn8, [x10]
    bl sum
    add x25, x25, #1
    bl seed
    st1w {z17.q}, p6, [x10, #0x1, mul vl]
    st1w {z27.q}, p4, [x10, x11, lsl #2]
    st3q {z0.q - z2.q}, p1, [x10, #0x6, mul vl]
    st3q {z23.q - z25.q}, p0, [x10, x11, lsl #4]
    bl sum
    add x25, x25, #1
    bl seed
    st4q {z23.q - z26.q}, p0, [x10, #-4, mul vl]
    st4q {z1.q - z4.q}, p7, [x10, x11, lsl #4]
    stnt1b {z16.b - z19.b}, pn15, [x10, #-32, mul vl]
    stnt1b {z0.b - z3.b}, pn15, [x10, x11]
    bl sum
    add x25, x25, #1
    bl seed
    stnt1b {z12.b - z15.b}, pn9, [x10]
    stnt1d {z20.d - z23.d}, pn11, [x10, #0x4, mul vl]
    stnt1d {z12.d - z15.d}, pn8, [x10, x11, lsl #3]
    stnt1h {z0.h - z3.h}, pn8, [x10, #0x8, mul vl]
    bl sum
    add x25, x25, #1
    bl seed
    stnt1h {z24.h - z27.h}, pn11, [x10, x11, lsl #1]
    stnt1h {z8.h - z11.h}, pn12, [x10]
    stnt1w {z24.s - z27.s}, pn11, [x10, #-20, mul vl]
    stnt1w {z8.s - z11.s}, pn11, [x10, x11, lsl #2]
    bl sum
    add x25, x25, #1
    bl print
    bl seed
    tbl z22.b, {z22.b, z23.b}, z24.b
    tbl z5.d, {z17.d, z18.d}, z10.d
    tbl z1.h, {z23.h, z24.h}, z26.h
    tbl z4.s, {z12.s, z13.s}, z12.s
    bl sum
    add x25, x25, #1
    bl seed
    tblq z14.b, {z18.b}, z22.b
    tblq z11.d, {z4.d}, z0.d
    tblq z13.h, {z11.h}, z1.h
    tblq z24.s, {z15.s}, z3.s
    bl sum
    add x25, x25, #1
    bl seed
    tbxq z3.b, z19.b, z14.b
    tbxq z12.d, z1.d, z24.d
    tbxq z17.h, z13.h, z2.h
    tbxq z13.s, z25.s, z15.s
    bl sum
    add x25, x25, #1
    bl seed
    uqcvtn z17.h, {z4.s, z5.s}
    uzpq1 z26.b, z4.b, z21.b
    uzpq1 z4.d, z22.d, z4.d
    uzpq1 z24.h, z21.h, z27.h
    bl sum
    add x25, x25, #1
    bl seed
    uzpq1 z6.s, z27.s, z22.s
    uzpq2 z27.b, z14.b, z14.b
    uzpq2 z14.d, z21.d, z20.d
    uzpq2 z5.h, z7.h, z11.h
    bl sum
    add x25, x25, #1
    bl seed
    uzpq2 z19.s, z0.s, z4.s
    whilege {p8.b, p9.b}, x5, x1
    whilege {p12.d, p13.d}, x3, x3
    whilege {p8.h, p9.h}, x7, x1
    bl sum
    add x25, x25, #1
    bl seed
    whilege {p10.s, p11.s}, x0, x5
    whilegt {p2.b, p3.b}, x0, x0
    whilegt {p6.d, p7.d}, x4, x4
    whilegt {p6.h, p7.h}, x1, x3
    bl sum
    add x25, x25, #1
    bl seed
    whilegt {p0.s, p1.s}, x6, x0
    whilehi {p0.b, p1.b}, x0, x4
    whilehi {p10.d, p11.d}, x3, x1
    whilehi {p12.h, p13.h}, x5, x7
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
    ldr x10, =buffer + 1024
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
    ldr x16, =saved
    ldr x17, =saved + 560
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

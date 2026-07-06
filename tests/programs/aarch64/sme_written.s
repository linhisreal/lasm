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
    ldr x2, =432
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
    smstart
    mov w12, #0
3:  ldr za[w12, 0], [x20]
    add x20, x20, #16
    add w12, w12, #1
    cmp w12, #16
    b.ne 3b
    sub x20, x20, #256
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
    add x5, x5, #512
    mov w12, #0
4:  str za[w12, 0], [x5]
    add x5, x5, #16
    add w12, w12, #1
    cmp w12, #16
    b.ne 4b
    smstop
    ldr x0, =sum
    ldr x1, [x0]
    ldr x2, =state
    ldr x3, =state+1376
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
    cmp x27, #54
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
    cmp x27, #54
    b.ne next
    mov x0, #0
    mov x8, #93
    svc #0
    .ltorg
made:
    addha za4.d, p4/m, p2/m, z3.d
    ret
    addha za2.s, p2/m, p6/m, z8.s
    ret
    addva za2.d, p4/m, p4/m, z29.d
    ret
    addva za0.s, p2/m, p3/m, z10.s
    ret
    bfmopa za2.s, p4/m, p2/m, z12.h, z17.h
    ret
    bfmops za2.s, p0/m, p2/m, z7.h, z2.h
    ret
    fmopa za3.d, p0/m, p1/m, z0.d, z22.d
    ret
    fmopa za0.s, p6/m, p0/m, z10.h, z24.h
    ret
    fmops za4.d, p0/m, p0/m, z8.d, z31.d
    ret
    fmops za0.s, p7/m, p2/m, z7.h, z17.h
    ret
    ld1b {za0h.b[w12, 13]}, p0/z, [x5, x6]
    ret
    ld1d {za0h.d[w14, 0]}, p4/z, [x5, x6, lsl #3]
    ret
    ld1d {za7v.d[w14, 1]}, p3/z, [x5, x6, lsl #3]
    ret
    ld1h {za1h.h[w14, 6]}, p1/z, [x5, x6, lsl #1]
    ret
    ld1q {za4h.q[w14, 0]}, p0/z, [x5, x6, lsl #4]
    ret
    ld1q {za0v.q[w15, 0]}, p3/z, [x5, x6, lsl #4]
    ret
    ld1w {za3h.s[w12, 3]}, p7/z, [x5, x6, lsl #2]
    ret
    ld1w {za3v.s[w15, 1]}, p0/z, [x5, x6, lsl #2]
    ret
    ldr za[w14, 3], [x5, #3, mul vl]
    ret
    ldr za[w14, 0], [x5]
    ret
    mov z1.b, p6/m, za0h.b[w15, 4]
    ret
    mov z26.b, p2/m, za0v.b[w15, 3]
    ret
    mov z3.d, p7/m, za6h.d[w12, 1]
    ret
    mov z12.d, p4/m, za1v.d[w12, 0]
    ret
    mov z26.h, p7/m, za1h.h[w12, 7]
    ret
    mov z2.h, p1/m, za0v.h[w15, 3]
    ret
    mov z8.q, p3/m, za15h.q[w12, 0]
    ret
    mov z29.q, p5/m, za2v.q[w15, 0]
    ret
    mov z12.s, p6/m, za0h.s[w14, 1]
    ret
    mov z27.s, p6/m, za2v.s[w12, 2]
    ret
    mov za0h.b[w15, 4], p1/m, z30.b
    ret
    mov za2h.d[w12, 1], p4/m, z17.d
    ret
    mov za0h.h[w14, 3], p3/m, z19.h
    ret
    mov za12h.q[w14, 0], p6/m, z20.q
    ret
    mov za1h.s[w12, 2], p2/m, z1.s
    ret
    mov za0v.b[w14, 6], p0/m, z11.b
    ret
    mov za4v.d[w14, 1], p0/m, z0.d
    ret
    mov za0v.h[w12, 0], p7/m, z2.h
    ret
    mov za11v.q[w12, 0], p2/m, z17.q
    ret
    mov za1v.s[w12, 0], p5/m, z12.s
    ret
    st1b {za0h.b[w12, 3]}, p5, [x5, x6]
    ret
    st1b {za0v.b[w12, 14]}, p5, [x5, x6]
    ret
    st1d {za3h.d[w12, 1]}, p6, [x5, x6, lsl #3]
    ret
    st1d {za4v.d[w15, 1]}, p5, [x5, x6, lsl #3]
    ret
    st1h {za1h.h[w12, 0]}, p5, [x5, x6, lsl #1]
    ret
    st1h {za0v.h[w12, 3]}, p2, [x5, x6, lsl #1]
    ret
    st1q {za10h.q[w15, 0]}, p2, [x5, x6, lsl #4]
    ret
    st1q {za10v.q[w12, 0]}, p0, [x5, x6, lsl #4]
    ret
    st1w {za1h.s[w12, 2]}, p4, [x5, x6, lsl #2]
    ret
    st1w {za3v.s[w15, 0]}, p2, [x5, x6, lsl #2]
    ret
    str za[w12, 7], [x5, #7, mul vl]
    ret
    zero {za2.d, za3.d}
    ret
    zero {za0.h, za1.s, za3.d}
    ret
    zero {za1.s, za2.s, za3.d, za4.d}
    ret
.data
.balign 16
ints:
    .quad 0x0, 0xffffffffffffffff, 0x0, 0xffffffffffffffff
    .quad 0xffffffffffffffff, 0xffffffffffffffff, 0x0, 0xffffffffffffffff
    .quad 0x8ac55b78ffa2ba68, 0x0, 0x0, 0xbf5ce2b94c2250f1
    .quad 0xce81efb8ee1d032f, 0x8000000000000000, 0x2a6d3de40556e480, 0xffffffffffffffff
    .quad 0x0, 0x7d7c7a0d08fddce5, 0x0, 0x7fff8000ff807f01
    .quad 0x430031d84fc60364, 0x102030405060708, 0xffffffffffffffff, 0xacdba3dbfef7e329
    .quad 0x905120c5cefe2141, 0x7fff8000ff807f01, 0x7fff8000ff807f01, 0x8d468c305662c870
    .quad 0x102030405060708, 0xffffffffffffffff, 0x7fff8000ff807f01, 0xffffffffffffffff
    .quad 0x0, 0x7fff8000ff807f01, 0x0, 0x0
    .quad 0x87a0f0b8f592389e, 0x509dba0993c4d084, 0x7fff8000ff807f01, 0x0
    .quad 0x8000000000000000, 0x7fff8000ff807f01, 0xc0f5c7f5b59af6ed, 0xab2f6b656f6861f3
    .quad 0x7fff8000ff807f01, 0x0, 0x7fff8000ff807f01, 0x4558e3630c9edead
    .quad 0x0, 0x647d2d099c4e02ca, 0x6ad83ab121aaf0cb, 0x102030405060708
    .quad 0x102030405060708, 0x7fff8000ff807f01, 0x0, 0xffffffffffffffff
    .quad 0x0, 0xc112d7f8f3e19dc, 0x2b04e1a7f52314ec, 0x102030405060708
    .quad 0x102030405060708, 0xdf8b873644c55f0, 0x4f9d1f172d184ce5, 0xdff41f602179573d
floats:
    .quad 0x40033bd208139920, 0x400bc5fac56d4ec0, 0xc0d582af41df0669, 0x40486038c0ea1230
    .quad 0xc219f64fc21e3551, 0xc16c2153c2153cb1, 0x5236517ecfb3d14a, 0xc169016bc1cb3e07
    .quad 0x420abfb9c21e7a3c, 0xc1776821c23f768b, 0x4398c8a1c5c1506d, 0x405c63d1c0b8ae4a
    .quad 0x4116e5b8c1efa26e, 0x504051cbd002505b, 0xc0324f52acad25aa, 0xc0427afd39eb18f7
    .quad 0xd0d150a9c88951fb, 0xc0411a2007105a9e, 0x403d669b270adf44, 0xd1184ea7410c4ca3
    .quad 0xcf094886cc5b480b, 0xc14a62733f238743, 0x41a201574111b009, 0xcd55503150875174
    .quad 0xc216ba74c1b83257, 0xce494db95231cef8, 0xc096b5d9423ac5df, 0x41e6ea99c184616e
    .quad 0x40485398b6608438, 0xc821d19b522f403a, 0x506ed1824eef5058, 0xc22a12c3c1e704e8
    .quad 0xc6e450cc44dfcf22, 0xc15d917441a91759, 0xc14e4c19c14cb04b, 0x4172c068c14beea9
    .quad 0x4020e2163f60abfc, 0xc031a9ceff4047a8, 0xc029d0d2fa647710, 0xc67ccf4650d1d23f
    .quad 0xc047868599928f2e, 0xcacdc58ecca84dd5, 0x4c90c5dc512a5039, 0x3fee59ed5ffdcfc0
    .quad 0xc2106ee1c1dc1d57, 0xc1f81236c1aa9836, 0x4023c51389104b88, 0xc01bb4270298f6a0
    .quad 0xbf7a7bcac13b8143, 0xc005de5eb49532c0, 0xc0263ebfa4e8a87c, 0xcd0d519f484e4aca
    .quad 0x423fa50fc2212f44, 0x4e2750b7d17250b9, 0xc24433ffc22d98dc, 0x41522cd84225115c
    .quad 0x40405307cda011c2, 0x4218a0694166ae42, 0x4043354ee44450fa, 0x402daf62e8cbfa18
    .quad 0xc04667c44ebdf3fa, 0x476440bf5170d1eb, 0xc040002a350c6c7f, 0x422748a24201b998
smalls:
    .quad 8, 16, 264, 288
flags:
    .hword 0xffff, 0x5a3c, 0x00ff, 0x1111, 0xf731, 0x8001, 0x0f0f, 0x0101
    .hword 0x6db6, 0, 0xaaaa, 0x7fff, 0x0110, 0xfffe, 0x3333, 0x1000
line: .ascii "0000000000000000\n"
.bss
.balign 16
state: .skip 864
buffer: .skip 512
sum: .skip 8

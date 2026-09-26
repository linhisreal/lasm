.text
.globl _start
_start:
    addi sp, sp, -16
    la a0, pi32+312
    call fill
    li a1, 4294967295
    li t1, 0
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 2
    vsha2cl.vv v28, v0, v23
    call check
    la a0, pi32+112
    call fill
    li a1, 32
    li t1, 0
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 0
    vaesdf.vv v29, v2
    call check
    la a0, pi32+304
    call fill
    li a1, 2147483648
    li t1, 8
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 1
    vsm3c.vi v24, v10, 18
    call check
    la a0, pi32+808
    call fill
    li a1, 2147483648
    li t1, 8
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 2
    vsm4k.vi v20, v4, 31
    call check
    la a0, pi32+736
    call fill
    li a1, 2426056744
    li t1, 28
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 0
    vsm4r.vv v0, v8
    call check
    la a0, pi32+704
    call fill
    li a1, 4294967295
    li t1, 4
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 2
    vsha2ms.vv v18, v14, v6
    call check
    la a0, pi32+288
    call fill
    li a1, 19
    li t1, 0
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 1
    vaesef.vv v12, v18
    call check
    la a0, pi32+680
    call fill
    li a1, 1328820463
    li t1, 0
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 3
    vaesdm.vs v21, v24
    call check
    la a0, pi32+568
    call fill
    li a1, 17
    li t1, 0
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 3
    vaesef.vv v1, v4
    call check
    la a0, pi32+464
    call fill
    li a1, 6
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 0
    vaeskf1.vi v21, v15, 4
    call check
    la a0, pi32+448
    call fill
    li a1, 60
    li t1, 24
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 0
    vaeskf2.vi v0, v8, 8
    call check
    la a0, pi32+792
    call fill
    li a1, 7
    li t1, 20
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 2
    vaesem.vs v24, v8
    call check
    la a0, pi32+960
    call fill
    li a1, 2147483648
    li t1, 12
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 0
    vaesem.vv v24, v8
    call check
    la a0, pi32+112
    call fill
    li a1, 1250828109
    li t1, 8
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 2
    vsha2ms.vv v12, v20, v4
    call check
    la a0, pi32+904
    call fill
    li a1, 6
    li t1, 8
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 2
    vgmul.vv v20, v4
    call check
    la a0, pi32+384
    call fill
    li a1, 3
    li t1, 8
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 1
    vsha2ms.vv v24, v28, v4
    call check
    la a0, pi32+472
    call fill
    li a1, 4294967295
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 3
    vsha2cl.vv v7, v26, v6
    call check
    la a0, pi32+64
    call fill
    li a1, 154518182
    li t1, 0
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 3
    vaesef.vs v31, v15
    call check
    la a0, pi32+408
    call fill
    li a1, 40
    li t1, 12
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 1
    vaeskf1.vi v0, v8, 4
    call check
    la a0, pi32+40
    call fill
    li a1, 3856950040
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 0
    vsha2ms.vv v14, v23, v30
    call check
    la a0, pi32+160
    call fill
    li a1, 4294967295
    li t1, 4
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 1
    vaeskf1.vi v10, v12, 22
    call check
    la a0, pi32+912
    call fill
    li a1, 2387919847
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 2
    vaesdf.vv v25, v29
    call check
    la a0, pi32+816
    call fill
    li a1, 3738005727
    li t1, 0
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 0
    vaesdm.vs v8, v24
    call check
    la a0, pi32+56
    call fill
    li a1, 15
    li t1, 4
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 0
    vsm4r.vs v16, v30
    call check
    la a0, pi32+16
    call fill
    li a1, 2147483647
    li t1, 32
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 0
    vsm3c.vi v0, v24, 9
    call check
    la a0, pi32+216
    call fill
    li a1, 300507627
    li t1, 24
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 0
    vsm4k.vi v8, v0, 16
    call check
    la a0, pi32+760
    call fill
    li a1, 7
    li t1, 28
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 2
    vaeskf1.vi v16, v0, 7
    call check
    la a0, pi32+424
    call fill
    li a1, 2147483648
    li t1, 8
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 1
    vaeskf2.vi v22, v0, 27
    call check
    la a0, pi32+192
    call fill
    li a1, 19
    li t1, 0
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 1
    vsm3me.vv v20, v24, v28
    call check
    la a0, pi32+640
    call fill
    li a1, 1054499893
    li t1, 4
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 2
    vaeskf1.vi v14, v10, 21
    call check
    la a0, pi32+968
    call fill
    li a1, 15
    li t1, 4
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 2
    vaesef.vs v0, v8
    call check
    la a0, pi32+240
    call fill
    li a1, 390030431
    li t1, 8
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 1
    vsm3me.vv v24, v18, v8
    call check
    la a0, pi32+968
    call fill
    li a1, 2147483647
    li t1, 8
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 2
    vaesdm.vs v8, v20
    call check
    la a0, pi32+912
    call fill
    li a1, 736533320
    li t1, 0
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 2
    vsm3me.vv v12, v20, v28
    call check
    la a0, pi32+352
    call fill
    li a1, 0
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 2
    vaeskf2.vi v25, v4, 4
    call check
    la a0, pi32+632
    call fill
    li a1, 0
    li t1, 0
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 1
    vaesdf.vs v1, v3
    call check
    la a0, pi32+80
    call fill
    li a1, 3464455577
    li t1, 0
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 1
    vaesdf.vs v5, v3
    call check
    la a0, pi32+32
    call fill
    li a1, 3331856763
    li t1, 0
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 3
    vsm3me.vv v4, v16, v24
    call check
    la a0, pi32+328
    call fill
    li a1, 2147483648
    li t1, 12
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 2
    vaesem.vs v0, v16
    call check
    la a0, pi32+128
    call fill
    li a1, 2147483647
    li t1, 0
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 1
    vsha2ms.vv v1, v13, v24
    call check
    la a0, pi32+512
    call fill
    li a1, 1
    li t1, 4
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 0
    vaesem.vs v16, v8
    call check
    la a0, pi32+392
    call fill
    li a1, 122883256
    li t1, 0
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 1
    vsm4r.vs v16, v8
    call check
    la a0, pi32+904
    call fill
    li a1, 1
    li t1, 4
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 2
    vaesdf.vs v16, v8
    call check
    la a0, pi32+944
    call fill
    li a1, 289232354
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 1
    vaesdf.vv v4, v24
    call check
    la a0, pi32+856
    call fill
    li a1, 6
    li t1, 0
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 1
    vaeskf2.vi v0, v28, 13
    call check
    la a0, pi32+504
    call fill
    li a1, 2147483648
    li t1, 0
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 3
    vghsh.vv v4, v8, v5
    call check
    la a0, pi32+360
    call fill
    li a1, 19
    li t1, 0
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 0
    vsm4r.vs v0, v4
    call check
    la a0, pi32+104
    call fill
    li a1, 2537066131
    li t1, 0
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 1
    vaesem.vv v21, v2
    call check
    la a0, pi32+328
    call fill
    li a1, 0
    li t1, 0
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 0
    vsha2ms.vv v18, v7, v31
    call check
    la a0, pi32+808
    call fill
    li a1, 0
    li t1, 4
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 1
    vaeskf1.vi v8, v28, 24
    call check
    la a0, pi32+200
    call fill
    li a1, 4
    li t1, 28
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 2
    vaesef.vs v24, v16
    call check
    la a0, pi32+104
    call fill
    li a1, 0
    li t1, 8
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 2
    vaesdm.vv v16, v20
    call check
    la a0, pi32+112
    call fill
    li a1, 2147483648
    li t1, 0
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 3
    vghsh.vv v1, v28, v23
    call check
    la a0, pi32+104
    call fill
    li a1, 7
    li t1, 0
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 0
    vaeskf2.vi v16, v24, 27
    call check
    la a0, pi32+312
    call fill
    li a1, 3
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 1
    vaesem.vs v28, v10
    call check
    la a0, pi32+808
    call fill
    li a1, 3501764130
    li t1, 0
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 0
    vsm3me.vv v6, v2, v24
    call check
    la a0, pi32+80
    call fill
    li a1, 11
    li t1, 0
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 2
    vsm3me.vv v0, v8, v8
    call check
    la a0, pi32+872
    call fill
    li a1, 0
    li t1, 8
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 0
    vsm4k.vi v16, v10, 22
    call check
    la a0, pi32+200
    call fill
    li a1, 16
    li t1, 4
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 1
    vghsh.vv v24, v28, v8
    call check
    la a0, pi32+328
    call fill
    li a1, 3970523755
    li t1, 16
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 1
    vaesdm.vs v8, v24
    call check
    la a0, pi32+176
    call fill
    li a1, 0
    li t1, 12
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 1
    vsha2ch.vv v0, v16, v8
    call check
    la a0, pi32+256
    call fill
    li a1, 49
    li t1, 4
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 0
    vsm4k.vi v12, v4, 27
    call check
    la a0, pi32+776
    call fill
    li a1, 2701579094
    li t1, 0
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 1
    vaesem.vs v24, v8
    call check
    la a0, pi32+136
    call fill
    li a1, 2147483648
    li t1, 0
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 1
    vsm3me.vv v2, v6, v24
    call check
    la a0, pi32+776
    call fill
    li a1, 1312137353
    li t1, 24
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 1
    vaesdf.vs v24, v0
    call check
    la a0, pi32+0
    call fill
    li a1, 4294967295
    li t1, 8
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 1
    vsm4r.vs v8, v0
    call check
    la a0, pi32+264
    call fill
    li a1, 13
    li t1, 4
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 0
    vaesem.vs v0, v28
    call check
    la a0, pi32+536
    call fill
    li a1, 4294967295
    li t1, 0
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 2
    vaesem.vv v28, v0
    call check
    la a0, pi32+1016
    call fill
    li a1, 3440722622
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 3
    vsha2ms.vv v0, v20, v20
    call check
    la a0, pi32+928
    call fill
    li a1, 2147483647
    li t1, 12
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 2
    vaesdf.vs v8, v16
    call check
    la a0, pi32+248
    call fill
    li a1, 19
    li t1, 8
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 3
    vaesef.vv v8, v24
    call check
    la a0, pi32+32
    call fill
    li a1, 4
    li t1, 8
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 1
    vaesdm.vs v12, v22
    call check
    la a0, pi32+376
    call fill
    li a1, 1
    li t1, 0
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 2
    vaeskf1.vi v3, v29, 4
    call check
    la a0, pi32+256
    call fill
    li a1, 12
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 2
    vaesdm.vv v24, v0
    call check
    la a0, pi32+376
    call fill
    li a1, 47
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 3
    vghsh.vv v16, v4, v28
    call check
    la a0, pi32+392
    call fill
    li a1, 36
    li t1, 28
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 3
    vaesef.vs v24, v0
    call check
    la a0, pi32+424
    call fill
    li a1, 2147483648
    li t1, 8
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 3
    vaesdm.vs v2, v22
    call check
    la a0, pi32+224
    call fill
    li a1, 17
    li t1, 8
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 1
    vsm3c.vi v26, v14, 7
    call check
    la a0, pi32+928
    call fill
    li a1, 2147483648
    li t1, 0
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 3
    vaesdm.vv v16, v0
    call check
    la a0, pi32+536
    call fill
    li a1, 1
    li t1, 28
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 0
    vghsh.vv v0, v24, v24
    call check
    li a0, 0
    li a7, 93
    ecall

fill:
    vl8re8.v v0,(a0)
    addi a0, a0, 128
    vl8re8.v v8,(a0)
    addi a0, a0, 128
    vl8re8.v v16,(a0)
    addi a0, a0, 128
    vl8re8.v v24,(a0)
    ret
check:
    csrr s4, vl
    csrr s5, vtype
    csrr s6, vcsr
    li s7, 0
    la a5, dump
    vs8r.v v0,(a5)
    addi a5, a5, 128
    vs8r.v v8,(a5)
    addi a5, a5, 128
    vs8r.v v16,(a5)
    addi a5, a5, 128
    vs8r.v v24,(a5)
    li s2, 17
    li s3, 0x9E3779B1
    slli t0, s5, 8
    xor s2, s2, t0
    xor s2, s2, s4
    mul s2, s2, s3
    slli t0, s6, 8
    xor s2, s2, t0
    xor s2, s2, s7
    mul s2, s2, s3
    xor s2, s2, a1
    la a5, dump
    li a6, 128
1: lw t0, 0(a5)
    xor s2, s2, t0
    mul s2, s2, s3
    srli t0, s2, 15
    xor s2, s2, t0
    addi a5, a5, 4
    addi a6, a6, -1
    bnez a6, 1b

    la a5, text
    li a6, 8
3: srli t0, s2, 28
    slli s2, s2, 4
    li t2, 10
    blt t0, t2, 4f
    addi t0, t0, 39
4: addi t0, t0, 48
    sb t0, 0(a5)
    addi a5, a5, 1
    addi a6, a6, -1
    bnez a6, 3b
    li a0, 1
    la a1, text
    li a2, 9
    li a7, 64
    ecall
    csrwi vxsat, 0
    ret
.data
text: .ascii "00000000\n"
.balign 8

pi32:
    .word 623879096, 4294967295, 3309601261, 5, 2147483647, 0, 662687622, 1
    .word 16, 2147483647, 637085296, 1, 3908552137, 0, 2147483648, 2784140129
    .word 2147483648, 3449809375, 39, 4294967295, 2147483647, 56, 3779883491, 850835456
    .word 31, 21, 1584905031, 937807464, 2093645944, 1460133865, 4294967295, 2673654861
    .word 4128704783, 2147483647, 2145009114, 1313601099, 1, 54, 15, 2304498550
    .word 2147483648, 4160783861, 2147483647, 53, 58, 4153444508, 1681690219, 26
    .word 1930729685, 1731427409, 1, 1413032134, 2906575621, 2147483647, 31, 1
    .word 52, 0, 34, 268511869, 35, 2542134627, 4294967295, 33
    .word 1, 2221711763, 1324564547, 1, 60, 4294967295, 0, 1733336795
    .word 26, 1791903977, 0, 3441679110, 0, 4116659224, 1032810370, 202312455
    .word 47, 1, 21, 2123191076, 0, 966835130, 2132406544, 2147483648
    .word 38, 2284469778, 48, 0, 2147483647, 2147483648, 0, 1
    .word 2374635827, 23, 30, 2147483647, 800869183, 4063355978, 2147483647, 0
    .word 4030314660, 3276734079, 4129042415, 1396307350, 13, 41, 3250783933, 925107858
    .word 684462414, 2147483647, 469159767, 3660514069, 1, 0, 404852806, 1
    .word 634052811, 48, 2147483647, 7, 2492487332, 2147483648, 2147483647, 2147483648
    .word 3369452314, 3742492802, 5, 46, 2147483647, 1946578935, 2147483648, 3655150080
    .word 4207886203, 2147483648, 26, 9, 2656216955, 607827430, 4294967295, 2147483647
    .word 4294967295, 2623729640, 1, 0, 53, 1, 0, 0
    .word 32, 2147483647, 2144146944, 4079247677, 4294967295, 2969267617, 4294967295, 4294967295
    .word 2036227752, 68695509, 59, 4111794586, 1, 2147483648, 2147483647, 13
    .word 2698905663, 4294967295, 1, 0, 32, 823237585, 1, 4294967295
    .word 0, 1809130153, 42, 41, 3593492141, 2147483647, 4294967295, 2017327817
    .word 2830002745, 2147483648, 15, 2147483647, 3027524104, 2147483647, 26, 2147483647
    .word 0, 2147483648, 2147483647, 3716908278, 30, 1238283302, 1935281601, 17
    .word 37, 1, 2785166625, 1909914503, 2351826976, 1909115786, 4250044584, 1725058458
    .word 41, 2147483647, 2147483647, 4294967295, 2167733370, 2147483648, 1, 1102301616
    .word 37, 2147483647, 3141711901, 4294967295, 33, 1799981547, 3426512949, 26
    .word 2770152340, 3429321089, 2444347622, 4049274528, 38, 4294967295, 2147483647, 2147483648
    .word 4294967295, 2147483648, 25, 0, 1528355494, 1, 50, 241793938
    .word 2147483647, 1393425556, 2147483648, 0, 3174516941, 1419260615, 4016052373, 2147483647
    .word 1, 1, 52, 1571389539, 606073508, 32, 1466796866, 1927339448
    .word 961505002, 2147483648, 3164689214, 946935276, 3327650801, 2429918980, 1, 2147483647
    .word 2, 1, 0, 2980663424, 4294967295, 34, 2622218253, 0
    .word 29, 0, 2782711333, 2147483648, 2147483647, 19, 1, 227631733
    .word 2147483648, 1448777859, 3565663496, 1, 201150830, 250936837, 1, 10
    .word 42, 2147483648, 1, 473172686, 668636518, 0, 18, 864115430
    .word 683652502, 2147483648, 1, 59, 12, 11, 1709311586, 3703581963
    .word 3862247507, 2147483647, 2147483647, 0, 247231318, 32, 1720148216, 1
    .word 2014371035, 2147483647, 372409350, 248332517, 96164643, 1175482044, 4294967295, 4294967295
    .word 43, 4170595284, 2, 24, 3477772346, 47, 24, 4294967295
    .word 4294967295, 1, 1, 4294967295, 0, 2163508017, 2560869733, 3494384543
    .word 0, 553065243, 1, 2147483647, 3424952449, 1, 1, 4294967295
    .word 2147483648, 23, 1, 2147483648, 1658965893, 0, 49, 2147483647
    .word 32, 3470679393, 2147483647, 1, 4294967295, 2147483647, 1947176675, 2661710789
    .word 47934053, 22, 0, 2147483648, 1, 4294967295, 2147483647, 2147483648
    .word 24, 1555415085, 4294967295, 2147483648, 4294967295, 61, 2750431750, 49
    .word 61919916, 0, 9, 2137618231, 199498494, 1, 1, 39
    .word 1, 31, 2147483647, 1175593905, 1306773142, 11, 1655885098, 2147483647
    .word 2147483647, 4155651519, 892830647, 1416200910, 1, 4254129077, 8, 2774518767
    .word 1388270120, 42, 2147483647, 2113578711, 2147483648, 2147483647, 3053162670, 0
    .word 4294967295, 3223924051, 2399646063, 0, 1, 26, 2147483647, 4294967295
    .word 3690237059, 24, 0, 1130112779, 1, 25, 26, 927126633
    .word 196288801, 1924811449, 464577760, 1, 2627647339, 4294967295, 548503654, 2147483647
    .word 16, 55, 2147483648, 0, 2891945596, 49, 3488179037, 0
    .word 2509824108, 2147483648, 36, 1408252393, 0, 50, 4020066200, 879177446
    .word 20, 0, 3947449982, 3604760855, 1408196112, 2147483648, 980399676, 48
    .word 4294967295, 816807639, 13, 2147483647, 194483027, 61, 1, 1693208882
    .word 2147483648, 2147483648, 0, 4294967295, 2147483648, 45, 1, 3414416430
    .word 1, 48, 7, 4294967295, 3585079600, 1, 1, 28
    .word 2147483648, 24, 4294967295, 19, 1747075201, 1, 4294967295, 2147483648
    .word 1910837252, 4294967295, 2110704411, 25, 0, 3923176876, 2774585423, 4002960810
    .word 2289631698, 2147483648, 2949855057, 4243040670, 0, 956256497, 0, 4051402508
    .word 1, 3936607644, 3468273198, 4294967295, 2871392581, 882469996, 20, 1
mem:
    .word 236539185, 2651670176, 1429126532, 1267223189, 1075561709, 3203018348, 2141563535, 2226443962
    .word 2501206046, 945938776, 3198867399, 3579929857, 175742959, 3137733026, 1776645127, 3565603741
    .word 344480265, 588805887, 2146555065, 262842746, 2854563876, 1044168915, 4220141535, 3402837598
    .word 3775415848, 3983117395, 1265199405, 4292028490, 196539770, 3872390628, 3716084657, 3359224833
    .word 3754957426, 2949689890, 4250569972, 562661599, 2519226433, 856504167, 614172077, 1003360374
    .word 2314648058, 2099064006, 1574401206, 4275105810, 1070285806, 752143076, 1917480510, 3322826526
    .word 3064612789, 3881497332, 1607294458, 2937474603, 2112282240, 1869064356, 3178994530, 3971553131
    .word 781203819, 486854006, 2965628594, 4072980866, 1883983388, 2256113792, 5823537, 784428386
    .word 3215407034, 609002767, 2350640052, 1767831097, 1676816158, 1553390715, 1280215889, 98376571
    .word 1597003304, 1386365706, 1630485574, 4177185390, 2132161530, 850778506, 858861364, 4130429833
    .word 3082763650, 1187704919, 2803552159, 1407047671, 1088353859, 3076047672, 908057315, 151504454
    .word 2709080138, 4177156309, 2519324322, 4235358096, 2673742155, 3601903858, 382596272, 1384544351
    .word 3461582857, 219171863, 1732795810, 3519831043, 3767283251, 3069789071, 1802196418, 3326143856
    .word 1232635946, 3930774374, 704542706, 283048509, 49868800, 1661296082, 3493547217, 733583430
    .word 2963754553, 1844971723, 2029286255, 1063937717, 728531750, 781027839, 2373906663, 538170660
    .word 1738321499, 785057411, 527676033, 1705659172, 3853691907, 1182292371, 1990858280, 488484709
    .word 107440847, 565944577, 3109365412, 954659886, 3781980782, 4008160821, 3624023282, 1689191722
    .word 2070669439, 3978644824, 2335642235, 123383596, 1862047305, 1851911392, 4054370154, 2464331206
    .word 1557235972, 458879789, 805706221, 858028221, 808538299, 3134177069, 2615021266, 3910715820
    .word 2776605453, 1276898610, 1602655059, 3645766053, 118764293, 599681112, 667286838, 2698478240
    .word 1910825876, 419348775, 2437610157, 2650948643, 3670010407, 1215553967, 1043425563, 2451485379
    .word 2844222523, 549680738, 3818426142, 595406698, 4033982236, 473491959, 3056452482, 646356052
    .word 3148392994, 245078047, 1084148027, 1125551536, 1055655315, 1236993588, 381766286, 243813912
    .word 3147522500, 516708463, 4042430166, 2620808768, 1289603053, 2826925721, 231198947, 583725016
    .word 3151550549, 2210773270, 1763573550, 2073157131, 1915310725, 3968437391, 2626478013, 1711389402
    .word 3281408730, 3370495731, 3367602598, 3835492003, 2049452339, 3525604288, 1937819425, 1759623185
    .word 2402376357, 2893723513, 3393865770, 2574652569, 2975394073, 3631126798, 3026339633, 615492263
    .word 1099503203, 823585665, 1356937534, 4086999822, 2991066789, 1575926370, 1916697288, 3338973697
    .word 2004277764, 3900271998, 3045654186, 1343134685, 1924045846, 2073257776, 1257637458, 4210633667
    .word 480730354, 3608609910, 367649502, 2864769997, 3086082091, 1312127979, 1845361721, 2084923848
    .word 1822187491, 1693606854, 1318492541, 3354876501, 1285731036, 1195983861, 2518752417, 124848950
    .word 604902725, 3123305435, 2182827657, 572102925, 1654149099, 624611899, 2884268493, 2521914334
    .word 3803217667, 1087857706, 480999373, 2237153282, 3578425384, 3492935680, 446187530, 3825266502
    .word 3623047908, 2863282994, 520868270, 1672945258, 2308252914, 2376995234, 3645913577, 3921917184
    .word 3179845452, 4140633955, 3993582677, 3498978397, 226372491, 2287636077, 3962433870, 1059063271
    .word 4182920356, 1204280674, 3468983923, 1742504380, 2428724086, 1037720531, 3068190473, 2903617999
    .word 3660218324, 255938031, 3069014027, 2734174513, 799295604, 3353141991, 4082662966, 4063067251
    .word 3774406986, 2722974571, 2661959091, 2892759744, 226485680, 178639991, 3019934061, 949356799
    .word 1920431584, 1928294627, 1535820553, 1647276051, 3090841709, 2722950171, 2909393502, 3300916062
    .word 3859426276, 2354794465, 752198134, 3489249090, 504739572, 1178898905, 684613429, 4256278920
    .word 2404807032, 2674872117, 3492617151, 1983677853, 885005675, 4126444356, 2527164230, 2243494725
    .word 3832772054, 1879845116, 2606999282, 2004018474, 1320454899, 3701290891, 2216974242, 335465212
    .word 2772906139, 2268329579, 629753141, 768147169, 3129196859, 1013097389, 1505103891, 2253060284
    .word 826190309, 355631645, 263614497, 392602308, 140009342, 3260244983, 2290757559, 2367570502
    .word 821989433, 1247723021, 1150793381, 1763097883, 1976225856, 366599164, 3548684596, 986723988
    .word 3967182039, 858525778, 1908162516, 2117400873, 2884547109, 3387848857, 3064748767, 3489755520
    .word 2786458979, 3335694269, 3082101448, 3705754003, 1593450922, 1724359767, 2517980870, 1058505239
    .word 2147080005, 1326234179, 2774340469, 4184027350, 2553526721, 3501221200, 486720670, 2562066198
    .word 4258583429, 2405067527, 3256800516, 3257413202, 599005504, 1930779282, 3868161484, 3042270867
    .word 3055924389, 2293438470, 1569175579, 1391738057, 3521334613, 3509924999, 2133645460, 1140870541
    .word 2411795257, 3664327663, 715554022, 314205453, 732131847, 3555648308, 3116118721, 1541407957
    .word 2845188658, 1158663125, 3483125229, 1908575621, 1786378210, 2721302678, 1536893582, 4231733953
    .word 2377032741, 1630956576, 2744183967, 3667139102, 2914653738, 2801858696, 489394388, 4043331518
    .word 2357521686, 258170343, 1784844616, 2185665705, 301551057, 896638424, 2256645850, 3046489918
    .word 3495651558, 978770968, 3299332121, 322075872, 2198280419, 3558356477, 3851528799, 2413266632
    .word 1472466603, 3756256203, 3635424786, 2030644887, 3920936442, 481451669, 822951266, 3583681813
    .word 4027213711, 804589376, 4083391038, 1321667196, 325622685, 1070089089, 1744633089, 540500382
    .word 892367486, 926024554, 558495256, 1800281713, 1262752334, 3925631375, 2508770428, 1955585406
    .word 661597247, 3326048886, 4241908803, 147336740, 2801526861, 2689770407, 3123948793, 1279079588
    .word 1237173437, 3857980951, 3193941658, 3033060216, 453791309, 3412483298, 1476875244, 1095171335
    .word 1316730106, 3219930407, 4175908577, 3420887684, 2810682494, 1658484518, 3562277701, 1746587661
    .word 1049831355, 527790250, 2475253243, 582140083, 1164091325, 2869268562, 3919026302, 2566966453
    .word 450085850, 1318911784, 1090229691, 3100539558, 3091745817, 960541794, 1174109282, 4232543894
    .word 2083220582, 2673495083, 3901543881, 3627735629, 4109380121, 1798548954, 1949982918, 2209662987
.bss
.balign 64
dump: .space 512

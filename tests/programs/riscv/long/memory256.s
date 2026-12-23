.text
.globl _start
_start:
    addi sp, sp, -16
    la a0, pi16+896
    call fill
    li a1, 7
    li t1, 4
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e8, mf8, ta, ma
    vand.vi v13, v13, 15
    vsll.vi v13, v13, 3
    vsetvli a2, t1, e16, mf4, ta, ma
    vluxei8.v v21,(a5),v13, v0.t
    call check
    la a0, pi8+336
    call fill
    li a1, 13
    li t1, 69
    vsetvli a2, t1, e8, m4, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    vl2re64.v v28,(a5)
    call check
    la a0, pi8+1000
    call fill
    li a1, 5
    li t1, 76
    vsetvli a2, t1, e8, m4, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    la a0, pi64+872
    call fill
    li a1, 2652033760
    li t1, 19
    vsetvli a2, t1, e64, m4, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    la a0, pi8+464
    call fill
    li a1, 1
    li t1, 8
    vsetvli a2, t1, e8, mf4, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    li a6, 16
    vlse64.v v4,(a5),a6
    call check
    la a0, pi8+384
    call fill
    li a1, 1124339363
    li t1, 8
    vsetvli a2, t1, e8, mf4, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    vl4re32.v v12,(a5)
    call check
    la a0, pi32+768
    call fill
    li a1, 1
    li t1, 61
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vlm.v v19,(a5)
    call check
    la a0, pi8+696
    call fill
    li a1, 0
    li t1, 15
    vsetvli a2, t1, e8, mf2, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e16, m1, ta, ma
    vand.vi v23, v23, 15
    vsll.vi v23, v23, 3
    vsetvli a2, t1, e8, mf2, ta, ma
    vsuxseg7ei16.v v15,(a5),v23, v0.t
    call check
    la a0, pi64+376
    call fill
    li a1, 1438962573
    li t1, 8
    vsetvli a2, t1, e64, m2, ta, ma
    csrwi vxrm, 0
    la a0, pi64+144
    call fill
    li a1, 17
    li t1, 35
    vsetvli a2, t1, e64, m8, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    vle8ff.v v31,(a5), v0.t
    call check
    la a0, pi8+704
    call fill
    li a1, 3784065199
    li t1, 35
    vsetvli a2, t1, e8, m1, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e8, m1, ta, ma
    vand.vi v30, v30, 15
    vsll.vi v30, v30, 3
    vsetvli a2, t1, e8, m1, ta, ma
    vloxseg5ei8.v v23,(a5),v30, v0.t
    call check
    la a0, pi32+8
    call fill
    li a1, 2147483647
    li t1, 16
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e16, m1, ta, ma
    vand.vi v2, v2, 15
    vsll.vi v2, v2, 3
    vsetvli a2, t1, e32, m2, ta, ma
    vloxei16.v v10,(a5),v2
    call check
    la a0, pi32+984
    call fill
    li a1, 10
    li t1, 4
    vsetvli a2, t1, e32, mf2, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    vlseg2e8.v v29,(a5)
    call check
    la a0, pi16+768
    call fill
    li a1, 18
    li t1, 16
    vsetvli a2, t1, e16, m1, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    vsseg6e8.v v23,(a5)
    call check
    la a0, pi8+848
    call fill
    li a1, 1
    li t1, 16
    vsetvli a2, t1, e8, mf2, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    vlseg4e8ff.v v22,(a5), v0.t
    call check
    la a0, pi64+536
    call fill
    li a1, 1544324089
    li t1, 4
    vsetvli a2, t1, e64, m1, ta, ma
    csrwi vxrm, 2
    la a0, pi16+1016
    call fill
    li a1, 2147483648
    li t1, 62
    vsetvli a2, t1, e16, m4, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    la a0, pi8+528
    call fill
    li a1, 5
    li t1, 128
    vsetvli a2, t1, e8, m4, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vlm.v v6,(a5)
    call check
    la a0, pi16+128
    call fill
    li a1, 37
    li t1, 67
    vsetvli a2, t1, e16, m4, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vs4r.v v28,(a5)
    call check
    la a0, pi32+24
    call fill
    li a1, 1
    li t1, 19
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    vle64ff.v v20,(a5), v0.t
    call check
    la a0, pi16+584
    call fill
    li a1, 4
    li t1, 15
    vsetvli a2, t1, e16, m1, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    li a6, 8
    vlse64.v v4,(a5),a6, v0.t
    call check
    la a0, pi16+936
    call fill
    li a1, 8
    li t1, 10
    vsetvli a2, t1, e16, m1, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vlm.v v0,(a5)
    call check
    la a0, pi16+472
    call fill
    li a1, 802463830
    li t1, 67
    vsetvli a2, t1, e16, m4, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vlm.v v20,(a5)
    call check
    la a0, pi64+16
    call fill
    li a1, 1
    li t1, 2
    vsetvli a2, t1, e64, m1, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vl2re16.v v30,(a5)
    call check
    la a0, pi16+64
    call fill
    li a1, 963359939
    li t1, 32
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vse64.v v8,(a5), v0.t
    call check
    la a0, pi8+296
    call fill
    li a1, 3745248566
    li t1, 52
    vsetvli a2, t1, e8, m4, ta, ma
    csrwi vxrm, 3
    la a0, pi16+592
    call fill
    li a1, 0
    li t1, 16
    vsetvli a2, t1, e16, m1, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    vlseg5e16.v v27,(a5)
    call check
    la a0, pi16+576
    call fill
    li a1, 1229879059
    li t1, 61
    vsetvli a2, t1, e16, m8, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    vl2re16.v v14,(a5)
    call check
    la a0, pi32+520
    call fill
    li a1, 2147483647
    li t1, 11
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e32, m1, ta, ma
    vand.vi v15, v15, 15
    vsll.vi v15, v15, 3
    vsetvli a2, t1, e32, m1, ta, ma
    vsoxei32.v v9,(a5),v15, v0.t
    call check
    la a0, pi32+808
    call fill
    li a1, 1932179092
    li t1, 4
    vsetvli a2, t1, e32, mf2, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vl1re64.v v20,(a5)
    call check
    la a0, pi64+456
    call fill
    li a1, 1
    li t1, 17
    vsetvli a2, t1, e64, m8, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    vs1r.v v28,(a5)
    call check
    la a0, pi64+408
    call fill
    li a1, 1
    li t1, 7
    vsetvli a2, t1, e64, m1, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vlseg8e16.v v19,(a5)
    call check
    la a0, pi8+536
    call fill
    li a1, 20
    li t1, 0
    vsetvli a2, t1, e8, mf4, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    li a6, 8
    vlsseg4e32.v v8,(a5),a6
    call check
    la a0, pi64+448
    call fill
    li a1, 6
    li t1, 32
    vsetvli a2, t1, e64, m8, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    li a6, -6
    vlse16.v v28,(a5),a6, v0.t
    call check
    la a0, pi8+632
    call fill
    li a1, 17
    li t1, 8
    vsetvli a2, t1, e8, mf4, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e16, mf2, ta, ma
    vand.vi v19, v19, 15
    vsll.vi v19, v19, 3
    vsetvli a2, t1, e8, mf4, ta, ma
    vsuxseg2ei16.v v14,(a5),v19
    call check
    la a0, pi64+320
    call fill
    li a1, 3059637499
    li t1, 2
    vsetvli a2, t1, e64, m2, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vlm.v v14,(a5)
    call check
    la a0, pi16+912
    call fill
    li a1, 4294967295
    li t1, 23
    vsetvli a2, t1, e16, m8, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    la a0, pi8+376
    call fill
    li a1, 11
    li t1, 4
    vsetvli a2, t1, e8, mf4, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vsm.v v24,(a5)
    call check
    la a0, pi8+888
    call fill
    li a1, 2147483648
    li t1, 16
    vsetvli a2, t1, e8, mf2, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vlm.v v25,(a5)
    call check
    la a0, pi8+24
    call fill
    li a1, 4133108581
    li t1, 4
    vsetvli a2, t1, e8, mf4, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e16, mf2, ta, ma
    vand.vi v14, v14, 15
    vsll.vi v14, v14, 3
    vsetvli a2, t1, e8, mf4, ta, ma
    vloxei16.v v26,(a5),v14, v0.t
    call check
    la a0, pi8+584
    call fill
    li a1, 2147483647
    li t1, 4
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vsseg5e32.v v1,(a5)
    call check
    la a0, pi8+264
    call fill
    li a1, 19
    li t1, 15
    vsetvli a2, t1, e8, mf2, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vle32ff.v v8,(a5)
    call check
    la a0, pi16+920
    call fill
    li a1, 550542451
    li t1, 131
    vsetvli a2, t1, e16, m8, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vsm.v v27,(a5)
    call check
    la a0, pi64+608
    call fill
    li a1, 4294967295
    li t1, 11
    vsetvli a2, t1, e64, m2, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    vlm.v v11,(a5)
    call check
    la a0, pi8+408
    call fill
    li a1, 1546138565
    li t1, 17
    vsetvli a2, t1, e8, m8, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    la a0, pi8+616
    call fill
    li a1, 4
    li t1, 39
    vsetvli a2, t1, e8, m2, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    vs1r.v v18,(a5)
    call check
    la a0, pi8+48
    call fill
    li a1, 1568437118
    li t1, 109
    vsetvli a2, t1, e8, m4, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    la a0, pi16+40
    call fill
    li a1, 0
    li t1, 131
    vsetvli a2, t1, e16, m8, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    la a0, pi8+784
    call fill
    li a1, 2178472926
    li t1, 64
    vsetvli a2, t1, e8, m2, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vse32.v v8,(a5), v0.t
    call check
    la a0, pi16+624
    call fill
    li a1, 31
    li t1, 20
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e32, m4, ta, ma
    vand.vi v28, v28, 15
    vsll.vi v28, v28, 3
    vsetvli a2, t1, e16, m2, ta, ma
    vsuxei32.v v16,(a5),v28, v0.t
    call check
    la a0, pi32+592
    call fill
    li a1, 11
    li t1, 7
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    li a6, 4
    vlsseg3e32.v v22,(a5),a6
    call check
    la a0, pi32+880
    call fill
    li a1, 156332531
    li t1, 23
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    vsseg3e16.v v2,(a5)
    call check
    la a0, pi8+208
    call fill
    li a1, 1
    li t1, 4
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    li a6, 1
    vlsseg6e8.v v3,(a5),a6
    call check
    la a0, pi8+24
    call fill
    li a1, 1962026305
    li t1, 6
    vsetvli a2, t1, e8, mf4, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    li a6, 8
    vlsseg4e64.v v24,(a5),a6, v0.t
    call check
    la a0, pi64+256
    call fill
    li a1, 57
    li t1, 32
    vsetvli a2, t1, e64, m8, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vle32ff.v v8,(a5), v0.t
    call check
    la a0, pi64+320
    call fill
    li a1, 2147483647
    li t1, 32
    vsetvli a2, t1, e64, m8, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vle8ff.v v18,(a5)
    call check
    la a0, pi32+240
    call fill
    li a1, 4294967295
    li t1, 8
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vle32.v v27,(a5), v0.t
    call check
    la a0, pi16+928
    call fill
    li a1, 0
    li t1, 24
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vle64ff.v v24,(a5), v0.t
    call check
    la a0, pi16+112
    call fill
    li a1, 3330614949
    li t1, 7
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    vsm.v v12,(a5)
    call check
    la a0, pi16+416
    call fill
    li a1, 2991565894
    li t1, 16
    vsetvli a2, t1, e16, m1, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e8, mf2, ta, ma
    vand.vi v3, v3, 15
    vsll.vi v3, v3, 3
    vsetvli a2, t1, e16, m1, ta, ma
    vluxei8.v v7,(a5),v3
    call check
    la a0, pi64+336
    call fill
    li a1, 11
    li t1, 3
    vsetvli a2, t1, e64, m1, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vs8r.v v16,(a5)
    call check
    la a0, pi32+704
    call fill
    li a1, 3102334691
    li t1, 26
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    la a0, pi8+696
    call fill
    li a1, 1
    li t1, 7
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e16, mf4, ta, ma
    vand.vi v0, v0, 15
    vsll.vi v0, v0, 3
    vsetvli a2, t1, e8, mf8, ta, ma
    vloxei16.v v25,(a5),v0
    call check
    la a0, pi64+376
    call fill
    li a1, 3762777693
    li t1, 16
    vsetvli a2, t1, e64, m4, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    li a6, 8
    vlsseg2e64.v v12,(a5),a6
    call check
    la a0, pi8+480
    call fill
    li a1, 15
    li t1, 3
    vsetvli a2, t1, e8, mf2, ta, ma
    csrwi vxrm, 3
    la a0, pi8+672
    call fill
    li a1, 3
    li t1, 16
    vsetvli a2, t1, e8, mf2, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e16, m1, ta, ma
    vand.vi v26, v26, 15
    vsll.vi v26, v26, 3
    vsetvli a2, t1, e8, mf2, ta, ma
    vsuxseg3ei16.v v12,(a5),v26, v0.t
    call check
    la a0, pi8+664
    call fill
    li a1, 1
    li t1, 16
    vsetvli a2, t1, e8, mf2, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vl1re64.v v24,(a5)
    call check
    la a0, pi32+352
    call fill
    li a1, 4252119991
    li t1, 9
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vlm.v v25,(a5)
    call check
    la a0, pi32+184
    call fill
    li a1, 0
    li t1, 32
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vse64.v v8,(a5), v0.t
    call check
    la a0, pi64+520
    call fill
    li a1, 1475771137
    li t1, 11
    vsetvli a2, t1, e64, m2, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e16, mf2, ta, ma
    vand.vi v31, v31, 15
    vsll.vi v31, v31, 3
    vsetvli a2, t1, e64, m2, ta, ma
    vloxei16.v v24,(a5),v31
    call check
    la a0, pi8+96
    call fill
    li a1, 1
    li t1, 179
    vsetvli a2, t1, e8, m8, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    la a0, pi8+992
    call fill
    li a1, 134958423
    li t1, 1
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    li a6, 3
    vssseg2e8.v v8,(a5),a6
    call check
    la a0, pi8+840
    call fill
    li a1, 4294967295
    li t1, 256
    vsetvli a2, t1, e8, m8, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    la a0, pi16+0
    call fill
    li a1, 0
    li t1, 67
    vsetvli a2, t1, e16, m4, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e8, m2, ta, ma
    vand.vi v24, v24, 15
    vsll.vi v24, v24, 3
    vsetvli a2, t1, e16, m4, ta, ma
    vluxseg2ei8.v v0,(a5),v24
    call check
    la a0, pi16+792
    call fill
    li a1, 531029379
    li t1, 1
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    li a6, 4
    vlsseg6e16.v v19,(a5),a6
    call check
    la a0, pi16+32
    call fill
    li a1, 2147483647
    li t1, 32
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 1
    la a0, pi8+648
    call fill
    li a1, 7538369
    li t1, 4
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vlm.v v22,(a5)
    call check
    la a0, pi8+120
    call fill
    li a1, 12
    li t1, 0
    vsetvli a2, t1, e8, mf2, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    vlm.v v16,(a5)
    call check
    la a0, pi32+856
    call fill
    li a1, 2147483648
    li t1, 67
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vs8r.v v24,(a5)
    call check
    la a0, pi64+48
    call fill
    li a1, 9
    li t1, 4
    vsetvli a2, t1, e64, m1, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    li a6, -6
    vsse16.v v13,(a5),a6, v0.t
    call check
    la a0, pi8+728
    call fill
    li a1, 9
    li t1, 8
    vsetvli a2, t1, e8, mf4, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    vs4r.v v16,(a5)
    call check
    la a0, pi8+112
    call fill
    li a1, 1629011208
    li t1, 2
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e32, mf2, ta, ma
    vand.vi v9, v9, 15
    vsll.vi v9, v9, 3
    vsetvli a2, t1, e8, mf8, ta, ma
    vluxseg5ei32.v v3,(a5),v9
    call check
    la a0, pi32+360
    call fill
    li a1, 5
    li t1, 16
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vse8.v v19,(a5)
    call check
    la a0, pi16+112
    call fill
    li a1, 1947066296
    li t1, 16
    vsetvli a2, t1, e16, m1, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    li a6, 8
    vlsseg2e32.v v24,(a5),a6, v0.t
    call check
    la a0, pi16+656
    call fill
    li a1, 3335176741
    li t1, 2
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vse64.v v8,(a5), v0.t
    call check
    la a0, pi16+392
    call fill
    li a1, 1
    li t1, 7
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e16, mf4, ta, ma
    vand.vi v17, v17, 15
    vsll.vi v17, v17, 3
    vsetvli a2, t1, e16, mf4, ta, ma
    vluxseg3ei16.v v14,(a5),v17
    call check
    la a0, pi16+928
    call fill
    li a1, 4294967295
    li t1, 16
    vsetvli a2, t1, e16, m1, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vle32.v v20,(a5), v0.t
    call check
    la a0, pi16+912
    call fill
    li a1, 16
    li t1, 67
    vsetvli a2, t1, e16, m4, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    la a0, pi32+200
    call fill
    li a1, 10
    li t1, 3
    vsetvli a2, t1, e32, mf2, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vlseg5e32.v v22,(a5)
    call check
    la a0, pi8+688
    call fill
    li a1, 39
    li t1, 7
    vsetvli a2, t1, e8, m1, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    vse16.v v20,(a5)
    call check
    la a0, pi16+272
    call fill
    li a1, 14
    li t1, 35
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vsseg6e8.v v8,(a5)
    call check
    la a0, pi64+616
    call fill
    li a1, 2147483647
    li t1, 11
    vsetvli a2, t1, e64, m2, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    li a6, 2
    vlsseg2e16.v v5,(a5),a6
    call check
    la a0, pi16+800
    call fill
    li a1, 13
    li t1, 29
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e8, m1, ta, ma
    vand.vi v21, v21, 15
    vsll.vi v21, v21, 3
    vsetvli a2, t1, e16, m2, ta, ma
    vsuxei8.v v28,(a5),v21
    call check
    la a0, pi8+176
    call fill
    li a1, 2147483647
    li t1, 63
    vsetvli a2, t1, e8, m4, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    vlseg2e8ff.v v16,(a5)
    call check
    la a0, pi32+896
    call fill
    li a1, 4
    li t1, 1
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e32, m8, ta, ma
    vand.vi v16, v16, 15
    vsll.vi v16, v16, 3
    vsetvli a2, t1, e32, m8, ta, ma
    vsoxei32.v v8,(a5),v16, v0.t
    call check
    la a0, pi8+952
    call fill
    li a1, 1766572390
    li t1, 19
    vsetvli a2, t1, e8, mf2, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    vle64ff.v v16,(a5), v0.t
    call check
    la a0, pi32+808
    call fill
    li a1, 1500808351
    li t1, 6
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vsm.v v24,(a5)
    call check
    la a0, pi16+888
    call fill
    li a1, 977618958
    li t1, 62
    vsetvli a2, t1, e16, m4, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e8, m2, ta, ma
    vand.vi v12, v12, 15
    vsll.vi v12, v12, 3
    vsetvli a2, t1, e16, m4, ta, ma
    vloxei8.v v16,(a5),v12
    call check
    la a0, pi16+736
    call fill
    li a1, 2640687402
    li t1, 64
    vsetvli a2, t1, e16, m4, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    la a0, pi8+328
    call fill
    li a1, 15
    li t1, 128
    vsetvli a2, t1, e8, m4, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    li a6, 1
    vlse8.v v12,(a5),a6
    call check
    la a0, pi8+992
    call fill
    li a1, 10
    li t1, 256
    vsetvli a2, t1, e8, m8, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vl8re16.v v0,(a5)
    call check
    la a0, pi32+656
    call fill
    li a1, 2
    li t1, 16
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    li a6, 6
    vlsseg4e16.v v17,(a5),a6, v0.t
    call check
    la a0, pi8+704
    call fill
    li a1, 3582276639
    li t1, 30
    vsetvli a2, t1, e8, m1, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vsm.v v3,(a5)
    call check
    la a0, pi32+168
    call fill
    li a1, 4294967295
    li t1, 3
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vlseg3e32ff.v v24,(a5)
    call check
    la a0, pi16+848
    call fill
    li a1, 2147483648
    li t1, 21
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e32, m4, ta, ma
    vand.vi v20, v20, 15
    vsll.vi v20, v20, 3
    vsetvli a2, t1, e16, m2, ta, ma
    vsuxseg2ei32.v v26,(a5),v20
    call check
    la a0, pi64+616
    call fill
    li a1, 3
    li t1, 11
    vsetvli a2, t1, e64, m2, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e32, m1, ta, ma
    vand.vi v30, v30, 15
    vsll.vi v30, v30, 3
    vsetvli a2, t1, e64, m2, ta, ma
    vsuxei32.v v0,(a5),v30
    call check
    la a0, pi32+176
    call fill
    li a1, 1
    li t1, 11
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vlm.v v9,(a5)
    call check
    la a0, pi32+392
    call fill
    li a1, 39
    li t1, 8
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 3
    la a0, pi8+264
    call fill
    li a1, 18
    li t1, 2
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 3
    la a0, pi32+512
    call fill
    li a1, 1115745873
    li t1, 64
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vle16.v v12,(a5)
    call check
    la a0, pi32+408
    call fill
    li a1, 1
    li t1, 67
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e8, m2, ta, ma
    vand.vi v8, v8, 15
    vsll.vi v8, v8, 3
    vsetvli a2, t1, e32, m8, ta, ma
    vsuxei8.v v16,(a5),v8
    call check
    la a0, pi16+456
    call fill
    li a1, 47
    li t1, 14
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vsm.v v26,(a5)
    call check
    la a0, pi32+368
    call fill
    li a1, 16
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vs4r.v v8,(a5)
    call check
    la a0, pi64+672
    call fill
    li a1, 63
    li t1, 11
    vsetvli a2, t1, e64, m2, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    vle32.v v16,(a5)
    call check
    la a0, pi32+840
    call fill
    li a1, 2147483648
    li t1, 32
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e16, m2, ta, ma
    vand.vi v26, v26, 15
    vsll.vi v26, v26, 3
    vsetvli a2, t1, e32, m4, ta, ma
    vluxei16.v v16,(a5),v26
    call check
    la a0, pi64+776
    call fill
    li a1, 2044996357
    li t1, 16
    vsetvli a2, t1, e64, m4, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    la a0, pi8+872
    call fill
    li a1, 7
    li t1, 3
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vs4r.v v28,(a5)
    call check
    la a0, pi32+600
    call fill
    li a1, 1
    li t1, 67
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    la a0, pi64+408
    call fill
    li a1, 1274369253
    li t1, 4
    vsetvli a2, t1, e64, m1, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vle8ff.v v10,(a5)
    call check
    la a0, pi32+312
    call fill
    li a1, 15
    li t1, 12
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vs4r.v v28,(a5)
    call check
    la a0, pi16+632
    call fill
    li a1, 61
    li t1, 0
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    li a6, 2
    vsse16.v v8,(a5),a6, v0.t
    call check
    la a0, pi16+472
    call fill
    li a1, 2524851285
    li t1, 131
    vsetvli a2, t1, e16, m8, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    la a0, pi16+520
    call fill
    li a1, 3
    li t1, 27
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    la a0, pi64+1016
    call fill
    li a1, 17
    li t1, 32
    vsetvli a2, t1, e64, m8, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vsseg2e16.v v14,(a5), v0.t
    call check
    la a0, pi16+248
    call fill
    li a1, 2147483647
    li t1, 26
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    vlseg4e8.v v20,(a5)
    call check
    la a0, pi32+216
    call fill
    li a1, 2147483647
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    vs4r.v v4,(a5)
    call check
    la a0, pi8+64
    call fill
    li a1, 15
    li t1, 16
    vsetvli a2, t1, e8, mf2, ta, ma
    csrwi vxrm, 2
    la a0, pi8+792
    call fill
    li a1, 9
    li t1, 32
    vsetvli a2, t1, e8, m4, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    la a0, pi32+144
    call fill
    li a1, 27
    li t1, 64
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vse16.v v8,(a5), v0.t
    call check
    la a0, pi32+384
    call fill
    li a1, 16
    li t1, 4
    vsetvli a2, t1, e32, mf2, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e16, mf4, ta, ma
    vand.vi v6, v6, 15
    vsll.vi v6, v6, 3
    vsetvli a2, t1, e32, mf2, ta, ma
    vsuxei16.v v18,(a5),v6
    call check
    la a0, pi8+632
    call fill
    li a1, 36
    li t1, 4
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 2
    la a0, pi8+464
    call fill
    li a1, 3696121871
    li t1, 238
    vsetvli a2, t1, e8, m8, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    la a0, pi8+904
    call fill
    li a1, 15
    li t1, 4
    vsetvli a2, t1, e8, mf4, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    li a6, -1
    vlse8.v v3,(a5),a6
    call check
    la a0, pi8+440
    call fill
    li a1, 16
    li t1, 6
    vsetvli a2, t1, e8, m2, ta, ma
    csrwi vxrm, 3
    la a0, pi32+880
    call fill
    li a1, 12
    li t1, 1
    vsetvli a2, t1, e32, mf2, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    li a6, 0
    vssseg4e16.v v12,(a5),a6
    call check
    la a0, pi16+840
    call fill
    li a1, 16
    li t1, 4
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vlseg5e8ff.v v25,(a5), v0.t
    call check
    la a0, pi32+976
    call fill
    li a1, 0
    li t1, 32
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    vl4re8.v v4,(a5)
    call check
    la a0, pi8+872
    call fill
    li a1, 1527716778
    li t1, 9
    vsetvli a2, t1, e8, mf2, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e16, m1, ta, ma
    vand.vi v28, v28, 15
    vsll.vi v28, v28, 3
    vsetvli a2, t1, e8, mf2, ta, ma
    vloxei16.v v27,(a5),v28
    call check
    la a0, pi32+912
    call fill
    li a1, 4172461688
    li t1, 19
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    li a6, 0
    vsse8.v v28,(a5),a6
    call check
    la a0, pi8+368
    call fill
    li a1, 2846027490
    li t1, 32
    vsetvli a2, t1, e8, m1, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    vlseg3e16ff.v v20,(a5), v0.t
    call check
    la a0, pi16+888
    call fill
    li a1, 2507460373
    li t1, 4
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 1
    la a0, pi64+32
    call fill
    li a1, 7
    li t1, 15
    vsetvli a2, t1, e64, m4, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    vlseg3e32.v v4,(a5)
    call check
    la a0, pi8+952
    call fill
    li a1, 0
    li t1, 7
    vsetvli a2, t1, e8, mf4, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vs4r.v v16,(a5)
    call check
    la a0, pi16+88
    call fill
    li a1, 3772684601
    li t1, 61
    vsetvli a2, t1, e16, m4, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    la a0, pi16+512
    call fill
    li a1, 24
    li t1, 44
    vsetvli a2, t1, e16, m4, ta, ma
    csrwi vxrm, 2
    la a5, mem
    addi a5, a5, 1024
    vsm.v v28,(a5)
    call check
    la a0, pi16+840
    call fill
    li a1, 39
    li t1, 8
    vsetvli a2, t1, e16, mf2, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vsseg8e32.v v19,(a5), v0.t
    call check
    la a0, pi64+0
    call fill
    li a1, 2147483648
    li t1, 9
    vsetvli a2, t1, e64, m8, ta, ma
    csrwi vxrm, 0
    la a5, mem
    addi a5, a5, 1024
    vlm.v v8,(a5)
    call check
    la a0, pi16+496
    call fill
    li a1, 2147483647
    li t1, 128
    vsetvli a2, t1, e16, m8, ta, ma
    csrwi vxrm, 3
    la a5, mem
    addi a5, a5, 1024
    vsetvli t2, t1, e8, m4, ta, ma
    vand.vi v12, v12, 15
    vsll.vi v12, v12, 3
    vsetvli a2, t1, e16, m8, ta, ma
    vsuxei8.v v16,(a5),v12
    call check
    la a0, pi64+800
    call fill
    li a1, 0
    li t1, 7
    vsetvli a2, t1, e64, m2, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    vsseg5e32.v v0,(a5), v0.t
    call check
    la a0, pi32+32
    call fill
    li a1, 8
    li t1, 22
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 1
    la a5, mem
    addi a5, a5, 1024
    li a6, -2
    vsse16.v v22,(a5),a6
    call check
    li a0, 0
    li a7, 93
    ecall

fill:
    vl8re8.v v0,(a0)
    addi a0, a0, 256
    vl8re8.v v8,(a0)
    addi a0, a0, 256
    vl8re8.v v16,(a0)
    addi a0, a0, 256
    vl8re8.v v24,(a0)
    ret
check:
    csrr s4, vl
    csrr s5, vtype
    csrr s6, vcsr
    li s7, 0
    la a5, dump
    vs8r.v v0,(a5)
    addi a5, a5, 256
    vs8r.v v8,(a5)
    addi a5, a5, 256
    vs8r.v v16,(a5)
    addi a5, a5, 256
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
    li a6, 256
1: lw t0, 0(a5)
    xor s2, s2, t0
    mul s2, s2, s3
    srli t0, s2, 15
    xor s2, s2, t0
    addi a5, a5, 4
    addi a6, a6, -1
    bnez a6, 1b

    la a5, mem
    li a6, 512
2: lw t0, 0(a5)
    xor s2, s2, t0
    mul s2, s2, s3
    srli t0, s2, 15
    xor s2, s2, t0
    addi a5, a5, 4
    addi a6, a6, -1
    bnez a6, 2b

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

pi8:
    .word 2148564754, 30344722, 944013096, 4281286562, 2130775552, 511707663, 662664319, 13107072
    .word 2147614592, 711065344, 3875504051, 1971486928, 4281149886, 3097239040, 25106638, 33489023
    .word 17337345, 275606635, 3204389377, 1895759934, 2139062276, 2140438618, 1929450481, 537689891
    .word 604254510, 3370221823, 369099069, 4280956276, 1744794915, 2130726783, 1275101185, 908975744
    .word 696385920, 880803841, 16763007, 3691085730, 15349643, 4206035200, 2284847125, 662667249
    .word 3562967836, 2260402431, 728661761, 2131039205, 2148275667, 3963346508, 3439303168, 1057023231
    .word 120619263, 3492610089, 2162980169, 755016998, 738295936, 2130739455, 1006698800, 2420510848
    .word 2155905232, 33166578, 2139095417, 2139160527, 2139094911, 2159008768, 1040289024, 2164240189
    .word 3067916773, 4280877347, 4289265514, 587145344, 2201813288, 3486023424, 184647736, 4294901829
    .word 2438075, 636551409, 2810131713, 746619263, 1947939134, 1194921217, 2144277934, 884864
    .word 20742271, 2164241727, 33509302, 1876623235, 4001886719, 788659968, 4208853594, 2130706816
    .word 2156006783, 1818125824, 2133849471, 3564601550, 276771711, 303693890, 1551826953, 8389039
    .word 858263039, 4278222614, 532545441, 1149174027, 2139989148, 8716377, 336797952, 756702357
    .word 5502068, 2901415808, 2149999111, 3607232371, 20447359, 1012255855, 2057181823, 2139029888
    .word 3330226935, 2134619165, 4294911240, 3911408384, 2284909184, 2969632767, 2282400128, 5150975
    .word 2159084031, 4071299968, 1143051009, 71520256, 2013825537, 16842776, 41895296, 553713873
    .word 956399414, 622375, 621183122, 4293853056, 2156797055, 704315903, 794222378, 1057345055
    .word 792182363, 4278271720, 130956, 3902751744, 511658803, 1460011467, 3758121701, 3471361
    .word 3917675264, 511713878, 438632193, 942506497, 65535, 2144942080, 5586303, 3390013440
    .word 4281999711, 2139029689, 4286891384, 4278222877, 4280098817, 2145224716, 428638079, 3105982464
    .word 2149636609, 134287165, 3078686170, 4282089472, 2131246337, 854990, 67207295, 1963000063
    .word 2466851327, 4289724161, 101522973, 3489720320, 592508595, 87429613, 2214625407, 2130711194
    .word 13205391, 2768182805, 26036802, 2149581079, 4278292096, 394985471, 2150924083, 113641856
    .word 141721601, 2148632440, 458174141, 654377401, 33503960, 2214709376, 2103125375, 4294049882
    .word 977046575, 2374008758, 668860168, 3444448226, 16507413, 2148401279, 8421169, 2533360104
    .word 865736449, 1543569348, 3355490580, 1915579722, 1499909376, 72734, 2470329957, 25175935
    .word 8334654, 4278190374, 50364174, 4286586576, 4278288512, 2164250008, 3866368, 16878092
    .word 1702887807, 4294606848, 16875380, 712998143, 3330323140, 650548, 2148466689, 4279477512
    .word 23579007, 905914625, 2131238926, 2379754241, 2134180223, 259981695, 780119312, 18878209
    .word 377454617, 22446207, 3204513152, 16843013, 30637952, 2134245576, 4286520845, 1510080511
    .word 16870783, 2148978191, 2494668289, 2942271714, 956248832, 159383318, 2298417476, 1043431196
    .word 1442802212, 2147423488, 16875391, 1006669135, 92249353, 2148794751, 1450648623, 4068409728
    .word 413, 2160198080, 2130718336, 3271104020, 975622911, 22884156, 573472919, 590207
    .word 1960247369, 4286643456, 4204462390, 3129344148, 9109497, 109018893, 369131392, 1298038650
    .word 3867181062, 4286543743, 1644199900, 674554880, 1954578433, 1518370049, 436338476, 4289003578
    .word 3917512796, 2139085823, 766145663, 4076865837, 2142994330, 3046408064, 4292345727, 733848341
    .word 4261351687, 1484995712, 2147581953, 2149613439, 268665073, 4286109813, 4283729312, 2163820159
    .word 2133314607, 160137217, 540704832, 385843328, 285245184, 4282266869, 1040121907, 991771166
    .word 1913345963, 3204421631, 142442751, 22053530, 18777894, 2063663487, 2055232135, 241425409
    .word 1576998781, 4287640319, 4286611210, 2139042806, 7464393, 2547417088, 1107257124, 2818572287
    .word 3605212552, 3457416961, 4289917246, 1885830912, 2139127855, 3977183548, 1685076223, 2151514075
    .word 1476471553, 4182736767, 992675456, 2819920447, 798588787, 241111296, 33565824, 2944434048
    .word 13313025, 259994276, 2105551999, 3407282083, 21438335, 33505110, 3858770687, 1355704289
    .word 476853887, 452919296, 2508158502, 855320063, 2132656397, 2155825536, 556466441, 1258787353
    .word 16861275, 905937023, 4279402495, 3565195265, 4036078666, 4278190464, 948436, 906701087
    .word 969800968, 8342764, 12143616, 4291571840, 4279876735, 14098535, 604771593, 2139029760
    .word 369164033, 671049983, 17767295, 23934975, 1954545549, 2525035519, 4043378358, 1528299607
    .word 2161311537, 1008004353, 2173021970, 838928767, 1333751348, 4043268347, 2161672064, 1765660161
    .word 1072267282, 622806835, 1010401081, 490110720, 384959543, 540479539, 487461399, 29205228
    .word 506988801, 1936293635, 2139029887, 3279966442, 2424687661, 1761152259, 523272169, 2164259576
    .word 1526835161, 2919316991, 321782144, 4286591953, 2164228105, 2308533119, 1343239, 2989424385
    .word 4281598374, 350387, 16838279, 2137542143, 16779903, 629095425, 3724672895, 621157696
    .word 1472790528, 16875559, 2451514186, 186196736, 3048570649, 1002113335, 4278293865, 2634002507
    .word 167903128, 2248245375, 2619244307, 2457797082, 268566288, 4010999843, 1182859136, 2570404931
    .word 16784946, 792395649, 4278197760, 9699456, 2155904818, 194871221, 16857344, 25942075
    .word 4281665738, 4294934501, 4284776477, 4286535040, 2130738990, 947978239, 3875536896, 2130714389
    .word 1024229209, 8415487, 871288064, 12418871, 2043713844, 436305684, 3242695667, 4280287615
    .word 1862369283, 4284874497, 754652417, 3925966600, 25133207, 2146107775, 55345153, 25165568
    .word 959249920, 1686077545, 339247152, 1107695448, 18583809, 1764622463, 14298546, 2149819532
    .word 640843819, 4286579968, 2139029734, 17826048, 467702992, 4288778302, 33521697, 3850344575
    .word 1272316267, 2131231103, 3991693060, 492896127, 3741378907, 1661436159, 25166257, 2146258640
    .word 1418713216, 4280516536, 940277725, 2466206258, 4244715317, 4062773692, 2140110760, 3123174400
    .word 1384064304, 3154157357, 2131001471, 2143492607, 4224887598, 1140855102, 352911132, 2156572161
    .word 16777004, 2155806977, 452985215, 1669333285, 888489073, 3221356520, 2150975872, 1539573226
pi16:
    .word 2147483649, 2147516415, 1807810615, 1021050879, 1348304895, 76105, 71136747, 4294934528
    .word 2147418113, 2147549183, 4294934528, 1769473, 1991298797, 2303111693, 1605042175, 2147534732
    .word 3468558335, 2147483705, 2147525601, 3016082784, 945160222, 4294901761, 1352400896, 4294934527
    .word 1507328, 1245183, 2147430283, 939524097, 82569, 3432218623, 2147483648, 98303
    .word 4112285695, 1819928589, 2959071194, 2147530016, 3997719, 2238913, 2557918024, 2147470833
    .word 4294918010, 4294924492, 31, 1, 52, 3622461327, 2147462889, 923882511
    .word 4245317325, 2147535237, 487882751, 2097154, 2916351, 0, 2147483647, 1488060415
    .word 65537, 65536, 2622127210, 3702784, 3589537855, 2147473696, 1089273873, 4294901761
    .word 2147483650, 4294901807, 2147450879, 4065263617, 2147516415, 2147483672, 922419199, 17793024
    .word 4294967295, 2147418169, 2147549183, 262144, 1901396026, 4294918814, 68299, 2794979327
    .word 831383, 1900543, 2147483679, 4230492680, 1168441352, 2147528331, 4043281843, 1148242923
    .word 1616445441, 2147501331, 2147516415, 327680, 2624861, 65535, 3502985671, 1510000
    .word 2997635161, 4294967295, 65559, 3088624, 2555903, 2147418112, 2097178, 4294914178
    .word 196609, 32767, 65536, 2147483649, 664141824, 2147483647, 4113319, 3607881376
    .word 2147481931, 131072, 1, 98304, 2957246467, 2147464090, 2147503167, 3480944639
    .word 37, 404389888, 2147483647, 2147483649, 1879670783, 4202299392, 1, 4128767
    .word 2014773256, 2147483649, 458751, 1, 1086193663, 2778398767, 450265087, 2147483648
    .word 3326155, 1688030334, 2195456, 546796, 262145, 1959283, 18120, 99097
    .word 2457599, 1474559, 4294934528, 1027145727, 2093940735, 3426549761, 1055413699, 3300950015
    .word 2091334701, 1149208463, 524287, 305791018, 65580, 2871598, 2228224, 4294901764
    .word 68884, 2147418113, 2359327, 4294934527, 65535, 2147508967, 2729779, 456989605
    .word 2147448082, 4294947616, 4294901761, 1327000624, 65568, 1603150, 2687008, 1900579
    .word 3833855, 65588, 2147450879, 857, 655359, 32247, 2640847483, 2147418156
    .word 15, 4082477166, 4294951495, 101869, 2425631, 3063808000, 2147454490, 4294903934
    .word 123722, 7097, 2147418113, 4294934528, 2147437731, 3958505472, 2147418113, 2071986180
    .word 18, 98303, 4294901768, 2147455671, 131071, 40323, 2147483706, 194593248
    .word 32768, 1757303560, 2147489779, 1, 729645055, 2132672512, 309858709, 474560
    .word 4294919113, 2147492590, 1206026239, 4294918834, 2555905, 2147483670, 259397674, 2147542613
    .word 451641344, 2147483709, 2677145599, 4294901767, 2147418113, 89925, 3211264, 2147455463
    .word 2374074367, 2768070536, 2147418133, 2147420785, 395904964, 65584, 2588671, 2228280
    .word 2896756737, 3779483, 2072936447, 3338698751, 2147535175, 60, 2147516416, 26
    .word 98304, 1328497, 56054, 1277952, 1479278593, 3938368049, 4294967295, 4007243321
    .word 3702594468, 3341165, 997109, 2147483648, 2490410, 3691118645, 753664, 149356545
    .word 2147483658, 98304, 128526, 2147476850, 2071249485, 425983, 94936, 7
    .word 2184577025, 738828347, 858982138, 3367305271, 2365687, 1897044279, 2147449898, 4294934527
    .word 3135307822, 824508417, 746957434, 65537, 2412927, 2930016256, 4294967295, 52912
    .word 109000, 3831607475, 3964928, 2147483647, 1986396161, 2147483694, 65535, 2147459742
    .word 2147499730, 720895, 3716677633, 4294934528, 4250107904, 303202303, 3828939, 2147516415
    .word 3908763649, 32767, 2147483649, 2570729233, 729939969, 65535, 63, 519221869
    .word 1679017746, 3309568, 2687025, 2478915755, 2098497, 964547, 1966080, 4294934527
    .word 4294937580, 2147470614, 98041, 4294901768, 118383, 3295379455, 2147418173, 0
    .word 2393702405, 836507758, 65564, 4294932334, 3735552, 2240549151, 3766419455, 1105274484
    .word 3309568, 1, 2140111, 1906769920, 4294901810, 98303, 2147450879, 4294957373
    .word 2479161343, 3964927, 2097153, 23, 3056074752, 32767, 2261583, 458318584
    .word 1769471, 4294901775, 2507702272, 592944536, 2383589658, 1299103441, 19857442, 4207738910
    .word 2587985121, 231333838, 3618242602, 2147418172, 1179647, 4118151167, 2147418160, 4294942361
    .word 2147418175, 2147549183, 1945829376, 3068166144, 2671783, 4294923324, 662798335, 2147483649
    .word 2147418113, 4294908404, 1788214, 98304, 2147499133, 3754713957, 2878404, 2904
    .word 2334818303, 390463488, 1245183, 2147548698, 4032518724, 3569942527, 2147549183, 2147516415
    .word 688639115, 2702792664, 2097151, 3916743336, 1782539, 35504, 2147418168, 1900545
    .word 562558532, 3313303552, 1965019282, 2121386, 2247426047, 2609643519, 4294917296, 2147486661
    .word 3926902949, 98304, 2147483648, 65537, 3204546560, 659238003, 2094315432, 3342397
    .word 400195584, 67912, 2147450879, 4294906712, 878189, 45031, 3168632832, 1390084095
    .word 3654320127, 2147485285, 1858109440, 3682658336, 2621452, 2147418127, 1008173055, 107427
    .word 2147418112, 4294901761, 13200, 3823108096, 2407645185, 2147483648, 3937246083, 98304
    .word 162819402, 3989022, 2147518201, 468058112, 1672871950, 2147483647, 1703937, 1307398007
    .word 320667177, 114993, 1897299968, 102342, 393216, 1277951, 2147483658, 2147418156
    .word 1815937024, 3473469, 2147418113, 2147483649, 4155342847, 3384344582, 4176098, 2341634048
    .word 2147502513, 2147418113, 1375262648, 3116761089, 4294901811, 98303, 72586, 456720426
    .word 1277951, 1939784995, 954840, 2719744, 2147418151, 2901049344, 123890, 47124
    .word 65586, 78081, 524322, 74729, 2261066096, 65536, 3762683905, 29961
    .word 3562452201, 101358, 4294939160, 2147483647, 3185967128, 3419563, 4294967295, 2742291415
    .word 1760624640, 2405565809, 2147450880, 1373905947, 2147450879, 2147545623, 65535, 98304
    .word 11, 131071, 4294921242, 2977169456, 2147507931, 1966079, 1768095743, 2147461590
pi32:
    .word 0, 3028284341, 512007590, 772145900, 2147483647, 4053640287, 1346023363, 0
    .word 688411038, 21, 93257068, 2147483648, 8, 115987037, 2147483647, 0
    .word 2550158014, 0, 3908892701, 2147483647, 6, 50, 52, 1
    .word 1337688471, 1606465001, 2870079693, 2147483648, 2196845776, 304807123, 1, 213880747
    .word 2297452384, 2668152355, 0, 0, 2406823076, 4294967295, 3168096444, 452303149
    .word 2446931992, 1734242775, 1590835010, 1, 46, 1, 2748575270, 2409901462
    .word 1539434646, 3663724474, 125950174, 2362543497, 4294967295, 0, 4294967295, 1508660115
    .word 2441697752, 4147500399, 34, 4, 2147483647, 31, 529576833, 1
    .word 1705803751, 3174625408, 1, 1472460094, 983089600, 0, 3603851914, 32
    .word 4294967295, 0, 2147483648, 330596127, 45, 1749127501, 4294967295, 1301309490
    .word 748687458, 63000393, 17637284, 2147483647, 61, 0, 39, 3016017070
    .word 11746137, 1, 0, 2147483648, 2744051126, 326194975, 4064643661, 0
    .word 1, 1, 2053722975, 2147483648, 1758457389, 3949293294, 0, 2147483647
    .word 2395664938, 1535423755, 0, 4, 1976032038, 1, 1753847491, 0
    .word 3006297043, 15, 25, 3543372349, 2147483648, 4107061404, 1, 0
    .word 3839381142, 0, 468823735, 0, 2956530371, 2147483648, 4294967295, 2424182425
    .word 2846933465, 2990860862, 3462544541, 2169202014, 2147483647, 1, 4115804305, 1
    .word 2147483647, 2147483647, 2147483647, 3464019499, 1993025101, 2871004283, 548987284, 2147483648
    .word 3404392332, 2590446041, 0, 37020562, 4294967295, 33, 1, 2552602624
    .word 4179603190, 593728106, 2147483647, 913041585, 26, 287082302, 2539533826, 3623507324
    .word 13, 2147483647, 2147483647, 16, 1, 34, 11, 19
    .word 828505903, 2147483648, 2147483648, 4008339690, 4294967295, 0, 513427872, 486967643
    .word 29, 2147483648, 935625162, 2147483648, 699904584, 0, 2453489111, 2980771399
    .word 1, 4294967295, 4294967295, 1438329900, 3625421737, 4294967295, 2147483648, 0
    .word 2799930256, 60, 1, 2147483647, 4208367133, 2147483647, 2147483647, 1524613215
    .word 4276448422, 2081219349, 9, 2147483648, 3261296536, 2147483647, 20, 2358885835
    .word 1419657550, 1, 53, 1, 2147483647, 2178614425, 12, 2637886605
    .word 2147483647, 0, 4294967295, 20, 4294967295, 1915072753, 4130944134, 2147483648
    .word 2147483648, 1, 25, 2147483647, 2147483648, 0, 37, 1
    .word 2147483648, 4196954565, 2147483647, 17, 2147483647, 2147483647, 2147483648, 2147483647
    .word 1307348751, 1760138001, 4277943239, 4058081734, 530394067, 28, 43, 55
    .word 3758891033, 4294967295, 3641874858, 4178602667, 1, 2147483648, 2147483648, 0
    .word 0, 0, 29, 2, 106245204, 1404945992, 8, 1418339346
    .word 4294967295, 4004423337, 0, 2147483648, 3056272589, 296014953, 38, 1271835393
    .word 1, 4294967295, 2860501085, 1, 2347084019, 2147483647, 1809756137, 27
    .word 3559254249, 27, 857498584, 2147483647, 2147483648, 4294967295, 1, 4294967295
    .word 780616227, 2147483647, 41, 1, 2757685173, 426507704, 3122963827, 1829115760
    .word 692660611, 347066370, 2147483647, 2147483647, 1, 3740680563, 2147483647, 4294967295
    .word 34, 40, 1, 1, 1303819571, 1, 4275084918, 1544853626
    .word 0, 15, 1367746576, 2147483647, 2448340529, 4294967295, 1, 2147483647
    .word 1286045153, 38, 115838095, 53, 1, 4294967295, 2147483648, 37
    .word 0, 1, 45, 2625488197, 225200754, 4294967295, 4294967295, 140357596
    .word 1136841758, 13, 197365622, 2653197099, 25, 40, 2147483648, 1
    .word 2147483647, 2147483648, 3661701182, 1926689581, 0, 2147483648, 2147483648, 4294967295
    .word 1, 1, 4003187964, 1, 1665584397, 2147483647, 3102343681, 2570336750
    .word 1592708015, 2803289753, 459098255, 42, 2319234258, 4294967295, 0, 22
    .word 3120095645, 1, 4294967295, 4294967295, 0, 1485067558, 1161848457, 22
    .word 1205680776, 2147483647, 3660646824, 1406064118, 2902982014, 1149863521, 1753935864, 4294967295
    .word 721549476, 4294967295, 0, 1369767810, 589964242, 4294967295, 1, 3469637714
    .word 2147483647, 1234455532, 2314343142, 1, 3819199877, 41, 2147483648, 0
    .word 2694289721, 2359193574, 2147483647, 3792208326, 2147483647, 4294967295, 4294967295, 736900877
    .word 2147483648, 258092291, 4294967295, 45, 13, 1087601565, 2147483647, 2629928493
    .word 2310753341, 4199049738, 1442403778, 2147483647, 1865293933, 2803631792, 4294967295, 2147483648
    .word 63, 4222358798, 62, 1, 1848708974, 1, 46, 3784132785
    .word 11, 1, 1999628411, 60, 1, 3903479254, 1096874123, 14
    .word 1587826541, 0, 675212035, 2147483648, 2081832236, 3592641443, 0, 2147483647
    .word 2147483648, 1230950857, 1762325315, 3470431744, 1301087818, 3696954453, 58, 2147483647
    .word 1, 748316032, 43, 1, 1772334920, 2532289827, 1, 164859720
    .word 3562062412, 4294967295, 1, 4294967295, 2147483648, 2211583974, 1405922759, 2171784348
    .word 4294967295, 36, 857053775, 2147483648, 34, 47, 34, 6
    .word 1, 4048570399, 1500793714, 1, 49, 1353436081, 3456158799, 0
    .word 0, 2909403119, 2147483648, 3253462056, 0, 3508348332, 2147483647, 2425070063
    .word 4294967295, 15, 0, 2147483648, 4294967295, 3345509471, 1694356657, 54
    .word 2291830205, 1022788758, 0, 1824636462, 1496241098, 4, 3124150001, 3409117719
pi64:
    .word 0, 2147483648, 42, 0, 3293003995, 1422804466, 4294967295, 2147483647
    .word 4294967295, 4294967295, 1014212486, 3749666340, 4294967295, 4294967295, 1, 0
    .word 1, 0, 3462763810, 142116859, 582622848, 556136663, 3333610280, 3844011818
    .word 5, 0, 2, 0, 1, 0, 22, 0
    .word 758606664, 3471595561, 1, 0, 1275211911, 2396810286, 4294967295, 2147483647
    .word 820324314, 293435643, 4294967295, 2147483647, 4294967295, 4294967295, 34, 0
    .word 0, 2147483648, 1, 0, 1, 0, 918217109, 4260296040
    .word 850470653, 503467147, 4294967295, 2147483647, 1, 0, 3476356013, 3603803966
    .word 1636467776, 3586059050, 3985179735, 83958804, 3474509880, 3726758786, 1188926888, 4109700513
    .word 0, 0, 0, 0, 4294967295, 2147483647, 4294967295, 4294967295
    .word 3843165351, 440832961, 1, 0, 1, 0, 0, 2147483648
    .word 51, 0, 2816115135, 2976354507, 4294967295, 2147483647, 27, 0
    .word 0, 2147483648, 632439931, 1173941444, 1, 0, 491801754, 1342151682
    .word 0, 0, 4294967295, 2147483647, 4, 0, 4294967295, 4294967295
    .word 0, 2147483648, 605824472, 3236221220, 0, 2147483648, 4294967295, 4294967295
    .word 993635553, 3489324598, 1, 0, 96899168, 192308287, 0, 2147483648
    .word 3690835034, 1385166570, 0, 0, 4294967295, 4294967295, 4, 0
    .word 3042251145, 737219590, 4294967295, 2147483647, 1878237620, 1394431476, 11, 0
    .word 0, 0, 1, 0, 3559678434, 1219709047, 2780243964, 1234278988
    .word 14, 0, 0, 2147483648, 4294967295, 2147483647, 0, 0
    .word 1189670893, 436482608, 1, 0, 0, 0, 4294967295, 2147483647
    .word 2133554796, 4056843668, 62, 0, 0, 2147483648, 3914456026, 2038313245
    .word 267560047, 558380759, 4084943110, 2226532979, 0, 0, 2216234359, 1950203429
    .word 0, 0, 16, 0, 1, 0, 0, 2147483648
    .word 2079528522, 1486697333, 0, 0, 4294967295, 4294967295, 1, 0
    .word 1, 0, 1, 0, 22, 0, 3310787188, 40171998
    .word 1164165675, 263578063, 1658843250, 354568596, 1380932784, 3028814874, 32, 0
    .word 0, 2147483648, 0, 0, 0, 0, 924152649, 1063018537
    .word 1, 0, 0, 0, 4294967295, 2147483647, 0, 0
    .word 371287343, 1714905994, 4294967295, 4294967295, 0, 2147483648, 2710780038, 2350184357
    .word 1122893988, 3139712166, 333730873, 1863158013, 3100693131, 1804728936, 1547804666, 3679361917
    .word 2595599943, 1269150458, 2946569823, 2083837503, 1, 0, 3912284942, 22338460
    .word 4294967295, 4294967295, 1138834066, 4184669447, 1, 0, 1, 0
    .word 4294967295, 2147483647, 816189893, 1064466332, 4294967295, 2147483647, 4294967295, 2147483647
    .word 4236070109, 3719342278, 4294967295, 2147483647, 1, 0, 0, 2147483648
    .word 264307566, 2957841914, 4294967295, 2147483647, 0, 2147483648, 2677447848, 3141558390
    .word 2341333276, 1875727404, 914718077, 428104330, 4294967295, 4294967295, 53, 0
    .word 1794070006, 3588393677, 546486087, 3781694234, 3870624251, 3840668917, 0, 2147483648
    .word 4294967295, 4294967295, 51, 0, 0, 2147483648, 1929915786, 349229627
    .word 0, 2147483648, 1880150933, 3833654124, 0, 0, 1283950907, 3628544854
    .word 4294967295, 2147483647, 4294967295, 2147483647, 2633431537, 2837630268, 0, 0
    .word 2547144436, 3102262757, 4294967295, 4294967295, 4294967295, 2147483647, 57, 0
    .word 0, 2147483648, 3781965879, 153895740, 1, 0, 2369207162, 1823105670
    .word 4096647599, 695017482, 0, 0, 1, 0, 4294967295, 4294967295
    .word 4294967295, 2147483647, 16, 0, 0, 0, 4052029618, 869001425
    .word 3195569232, 3012583499, 0, 0, 0, 0, 2404391346, 2082010042
    .word 4294967295, 2147483647, 0, 0, 3884730650, 2066892373, 0, 0
    .word 1789704821, 3247594034, 4294967295, 2147483647, 2185703887, 1133625083, 1360216112, 1679341725
    .word 1, 0, 1713840944, 3183131164, 51, 0, 569932084, 1789754594
    .word 3581241990, 3725580403, 1482626213, 2537870436, 0, 0, 3762227842, 455042021
    .word 0, 0, 1458763952, 855038541, 4294967295, 4294967295, 931331678, 1531183869
    .word 2169243375, 894208460, 1133713153, 764741073, 790394469, 1025490803, 0, 2147483648
    .word 1, 0, 701005185, 4294294893, 4, 0, 0, 0
    .word 4294967295, 4294967295, 0, 2147483648, 0, 2147483648, 4294967295, 2147483647
    .word 0, 2147483648, 1428111014, 2377328262, 423055603, 910775903, 1977926612, 3780530073
    .word 1442407207, 3647671366, 1820299841, 919817039, 11, 0, 39421107, 1028717041
    .word 597545000, 728994205, 4294967295, 2147483647, 35, 0, 1596205429, 4110900415
    .word 4294967295, 2147483647, 0, 2147483648, 3226600827, 2728288341, 4294967295, 4294967295
    .word 526170504, 2592039405, 869964108, 154427000, 59, 0, 2042941612, 560509831
    .word 2916716475, 1274273826, 41, 0, 656706005, 2294626204, 4294967295, 4294967295
    .word 0, 2147483648, 31, 0, 4294967295, 2147483647, 1, 0
    .word 0, 2147483648, 1, 0, 0, 2147483648, 4294967295, 4294967295
    .word 77701527, 1744773174, 60, 0, 2332332992, 147937210, 4294967295, 4294967295
    .word 3338799453, 3671165938, 0, 0, 311074461, 2606654777, 579337949, 2684285104
mem:
    .word 645057262, 1134703115, 2841449629, 811498166, 2935373472, 3165991538, 1922207296, 2282437734
    .word 3063728748, 373020280, 3223386869, 3558506542, 4136113720, 2877510908, 3858773517, 3086709511
    .word 2890643804, 2766611726, 1973092269, 525632178, 440804872, 1586688640, 4053995778, 3873468472
    .word 1784608945, 3046013679, 2780961570, 3079820660, 1548680122, 2589632276, 1749856277, 2412662646
    .word 806061351, 306534172, 1115486327, 1242658204, 1831585405, 3933238159, 3888130332, 2559236165
    .word 1472594718, 2341596327, 1911249596, 3667311652, 3812640370, 2214439009, 4077254623, 3848248977
    .word 4119344188, 3811739217, 139939424, 2106357427, 2079070953, 628967307, 1706518511, 2264671553
    .word 2502749765, 1793349243, 3786954548, 2775168982, 325580119, 3312285392, 2920245763, 4282041428
    .word 4145157045, 1738508856, 72985911, 718474913, 2053933032, 2947649086, 544656938, 235490636
    .word 2101064148, 3591832196, 110773245, 1697472626, 49913532, 3409333678, 3179082946, 3574131773
    .word 810912965, 2176772630, 4014089537, 1159407228, 1586668134, 3191081513, 3979950065, 968240975
    .word 966087754, 2462110952, 2193177859, 3858634258, 712048142, 2126117254, 2408884481, 1913859175
    .word 300203406, 328092664, 350486569, 3854966301, 2047646546, 1598545590, 2733258502, 1530936404
    .word 1903904987, 3877067116, 268015417, 2289606293, 3095621905, 1036429151, 2504526960, 3151333230
    .word 798954239, 3120038936, 3399236440, 703398069, 1899337678, 3257402088, 531499855, 4188647890
    .word 2263443150, 1967393283, 2671553932, 271260419, 2097346580, 1012137556, 1281178455, 1201511393
    .word 2130070398, 912512973, 3692963668, 3944963771, 1317364703, 2363145660, 2848141289, 1339176578
    .word 2207324208, 2878805067, 828766279, 610727387, 1075920859, 2996255762, 3169307532, 4073665257
    .word 1559463905, 7216982, 1755924227, 2239575523, 276049564, 1212474836, 648849886, 642899033
    .word 3304421349, 4255323767, 911649042, 2808562356, 4063157319, 143674951, 2342536168, 3598542620
    .word 725652729, 47341283, 3681949522, 2504149221, 310275536, 979045595, 406400229, 1740575430
    .word 620425369, 3396205537, 2184115572, 3511844234, 3328378624, 1160379682, 3905544853, 3716864375
    .word 999767552, 2734946628, 1176208027, 1726838136, 3823754247, 1770452937, 161735492, 3834272044
    .word 765600392, 1708903952, 303514947, 4060732225, 2657734665, 1691601534, 3218228867, 1398605543
    .word 3816768725, 2733107240, 3136471680, 763072191, 1047542095, 1990653040, 241013972, 2343284043
    .word 3819699335, 3579718792, 2961250165, 2936671736, 165222090, 3180040458, 3408169802, 2395011647
    .word 1196949710, 4144957149, 760783250, 1628975596, 1736910117, 3794554180, 2056810235, 2889824598
    .word 526576741, 3858316378, 1437273778, 1258590813, 743702652, 406394263, 460881976, 1048505067
    .word 2787610307, 1383792487, 3565319907, 266748938, 3074511622, 811673859, 1145022739, 2748941986
    .word 2873186560, 4195473806, 879211786, 547399692, 4152353123, 3588210639, 3118061194, 1577984275
    .word 3210233212, 4106727693, 2823491378, 2887476285, 2806667863, 133875454, 391853860, 919845412
    .word 3120466303, 141916191, 4173780787, 2889851091, 3312718138, 861166064, 2223306166, 869608963
    .word 1429167800, 3043038071, 576059601, 4221807828, 1134086855, 371894438, 1741412712, 1762533125
    .word 2362478475, 1526348319, 2675374408, 2305324316, 2603615222, 2805359826, 3377293178, 710015376
    .word 817094997, 517578170, 3350891431, 4185330714, 3405736535, 3251262710, 279778066, 964760835
    .word 2488781544, 2774829088, 3463447984, 4152670342, 3298271475, 307875002, 388748133, 2773707605
    .word 1469933337, 2560087600, 78453064, 3984529039, 2090870928, 4269268755, 2952005560, 2381830335
    .word 489097663, 881091914, 2612277260, 3794102058, 20343421, 3168329333, 1539259174, 3414202300
    .word 921576737, 815989827, 407720679, 626136902, 3547933510, 326338357, 3946615347, 251889466
    .word 2751481753, 1457868092, 1361094126, 1250697129, 2210558412, 4113066705, 2896181512, 4083424671
    .word 3842405913, 2759321472, 3864704025, 1320523102, 1234530596, 4120293035, 934308525, 736798566
    .word 3528342535, 2928406654, 36072591, 91726695, 1907072044, 842831376, 2537288749, 2857634846
    .word 1001761534, 1386352721, 1021028902, 1761486837, 2259553922, 1512625409, 404543370, 2265372977
    .word 4103844059, 3295411136, 4073451127, 2509031084, 3464264774, 1050925058, 731540784, 737704488
    .word 3302556246, 2608403508, 40031565, 2241152983, 3220752714, 3603962577, 106980549, 3539575236
    .word 2157137318, 1351685729, 605553176, 4003460805, 4003628951, 3392095787, 1329813647, 3052373558
    .word 2410107075, 955131840, 2344630612, 782273125, 636323173, 3675295736, 786686275, 707485690
    .word 730669782, 659460739, 3161684859, 878171382, 1894839320, 2617287687, 1863031817, 2890231161
    .word 1680548626, 3965561273, 3758128944, 4255502054, 2843063662, 1517839232, 1839549109, 3132122163
    .word 2796903106, 3159979174, 4257098147, 2712981513, 838206366, 3649412110, 555547801, 2643356422
    .word 511828266, 702121596, 537974134, 639631016, 1060179804, 3655566205, 2175839386, 2557292935
    .word 225475574, 901229381, 2359295250, 1578055441, 2685449115, 2526760088, 741469618, 2873844261
    .word 925885138, 1302908662, 1092424480, 4205380773, 1369784301, 72114608, 1929819718, 2735795410
    .word 560845096, 1279435369, 4001468266, 1975994284, 3753481029, 256744508, 3112048898, 2464165370
    .word 1194229922, 1788776155, 2699420775, 2330035417, 2034122022, 4218593344, 1292581995, 2540097145
    .word 4225561677, 2190185404, 2476847797, 3234478585, 1930834204, 88719061, 684406851, 2693460969
    .word 2804065346, 2983162870, 1942228754, 1489023516, 1601491551, 1643550538, 150054845, 200497030
    .word 3826756551, 596645989, 276634581, 2374309717, 3892918072, 2745546292, 4042330980, 1505986604
    .word 3649314068, 3081184303, 2649866221, 2777532066, 2920313450, 4018411533, 831127406, 561043760
    .word 2211486937, 304672243, 1891200756, 3603928530, 152430181, 9689719, 3062307430, 3894939031
    .word 2097539650, 323572888, 3516782543, 3081104953, 3207289107, 2565564298, 4183836711, 706558686
    .word 1809153239, 4037786653, 2644369215, 1221707322, 3892451287, 1816459912, 253529910, 1045586598
    .word 2030360787, 1364038417, 1058291865, 3411214040, 2084989347, 3163006455, 1354787039, 3022808299
    .word 2389830801, 1843146407, 2731587738, 3738686377, 3149429434, 1260465188, 1224494767, 74917598
.bss
.balign 64
dump: .space 1024

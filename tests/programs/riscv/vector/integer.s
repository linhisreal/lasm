.text
.globl _start
_start:
    addi sp, sp, -16
    la a0, pi8+312
    call fill
    li a1, 4294967295
    li t1, 16
    vsetvli a2, t1, e8, m1, ta, ma
    csrwi vxrm, 2
    vsmul.vv v28, v0, v23
    call check
    la a0, pi32+112
    call fill
    li a1, 10
    li t1, 3
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 2
    vmsge.vx v2, v6, a1
    call check
    la a0, pi64+280
    call fill
    li a1, 889002365
    li t1, 2
    vsetvli a2, t1, e64, m1, ta, ma
    csrwi vxrm, 2
    vmulhu.vv v4, v15, v30, v0.t
    call check
    la a0, pi16+264
    call fill
    li a1, 2587087161
    li t1, 7
    vsetvli a2, t1, e16, mf2, ta, ma
    csrwi vxrm, 3
    vredsum.vs v25, v18, v19, v0.t
    call check
    la a0, pi32+24
    call fill
    li a1, 2147483648
    li t1, 2
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 0
    vsaddu.vv v18, v17, v15, v0.t
    call check
    la a0, pi8+312
    call fill
    li a1, 4294967295
    li t1, 24
    vsetvli a2, t1, e8, m2, ta, ma
    csrwi vxrm, 2
    vssrl.vv v14, v14, v6, v0.t
    call check
    la a0, pi32+920
    call fill
    li a1, 1387252976
    li t1, 8
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 1
    vrgatherei16.vv v24, v0, v8, v0.t
    call check
    la a0, pi16+360
    call fill
    li a1, 9
    li t1, 32
    vsetvli a2, t1, e16, m4, ta, ma
    csrwi vxrm, 3
    vsra.vv v24, v4, v16, v0.t
    call check
    la a0, pi8+632
    call fill
    li a1, 3524678510
    li t1, 5
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 1
    vsaddu.vx v28, v21, a1
    call check
    la a0, pi64+32
    call fill
    li a1, 17
    li t1, 4
    vsetvli a2, t1, e64, m4, ta, ma
    csrwi vxrm, 3
    vsll.vv v0, v4, v8
    call check
    la a0, pi32+464
    call fill
    li a1, 0
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 1
    vsadd.vi v21, v19, -12
    call check
    la a0, pi8+800
    call fill
    li a1, 2889233821
    li t1, 2
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 2
    vsll.vx v19, v8, a1, v0.t
    call check
    la a0, pi64+360
    call fill
    li a1, 3
    li t1, 8
    vsetvli a2, t1, e64, m4, ta, ma
    csrwi vxrm, 1
    vsaddu.vv v0, v20, v12
    call check
    la a0, pi8+792
    call fill
    li a1, 15
    li t1, 128
    vsetvli a2, t1, e8, m8, ta, ma
    csrwi vxrm, 1
    vaaddu.vx v8, v16, a1, v0.t
    call check
    la a0, pi64+152
    call fill
    li a1, 1
    li t1, 2
    vsetvli a2, t1, e64, m1, ta, ma
    csrwi vxrm, 1
    vslidedown.vx v10, v1, a1
    call check
    la a0, pi16+160
    call fill
    li a1, 0
    li t1, 9
    vsetvli a2, t1, e16, m8, ta, ma
    csrwi vxrm, 2
    vmadd.vx v24, a1, v8
    call check
    la a0, pi32+640
    call fill
    li a1, 37
    li t1, 32
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 0
    vredand.vs v7, v24, v17, v0.t
    call check
    la a0, pi8+464
    call fill
    li a1, 3867556224
    li t1, 0
    vsetvli a2, t1, e8, mf4, ta, ma
    csrwi vxrm, 2
    vnclipu.wi v8, v7, 30
    call check
    la a0, pi16+312
    call fill
    li a1, 1
    li t1, 0
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 1
    vsub.vx v6, v30, a1, v0.t
    call check
    la a0, pi16+456
    call fill
    li a1, 1
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    csrwi vxrm, 2
    vslide1up.vx v10, v21, a1
    call check
    la a0, pi8+184
    call fill
    li a1, 10
    li t1, 2
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 3
    vmulhsu.vx v20, v15, a1, v0.t
    call check
    la a0, pi32+408
    call fill
    li a1, 40
    li t1, 5
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 1
    vnmsub.vv v8, v16, v8
    call check
    la a0, pi8+176
    call fill
    li a1, 2607983780
    li t1, 2
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 3
    vssubu.vx v7, v29, a1, v0.t
    call check
    la a0, pi32+176
    call fill
    li a1, 0
    li t1, 3
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 1
    vnmsac.vv v8, v22, v14, v0.t
    call check
    la a0, pi16+328
    call fill
    li a1, 1
    li t1, 32
    vsetvli a2, t1, e16, m4, ta, ma
    csrwi vxrm, 0
    vmerge.vvm v8, v16, v28, v0
    call check
    la a0, pi64+112
    call fill
    li a1, 1324816744
    li t1, 2
    vsetvli a2, t1, e64, m1, ta, ma
    csrwi vxrm, 3
    vsrl.vi v5, v4, 25
    call check
    la a0, pi16+32
    call fill
    li a1, 2147483647
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    csrwi vxrm, 0
    vwmulu.vv v28, v8, v1
    call check
    la a0, pi32+440
    call fill
    li a1, 855567952
    li t1, 35
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 2
    vsrl.vi v24, v0, 25
    call check
    la a0, pi8+552
    call fill
    li a1, 63
    li t1, 16
    vsetvli a2, t1, e8, m2, ta, ma
    csrwi vxrm, 2
    vssrl.vv v18, v2, v8
    call check
    la a0, pi8+384
    call fill
    li a1, 0
    li t1, 8
    vsetvli a2, t1, e8, m2, ta, ma
    csrwi vxrm, 2
    vredsum.vs v27, v30, v27
    call check
    la a0, pi32+416
    call fill
    li a1, 28
    li t1, 32
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 2
    vmaxu.vv v16, v24, v0, v0.t
    call check
    la a0, pi32+768
    call fill
    li a1, 8
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    csrwi vxrm, 3
    vmsle.vv v22, v4, v14, v0.t
    call check
    la a0, pi32+744
    call fill
    li a1, 10
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    csrwi vxrm, 2
    vand.vv v25, v23, v30
    call check
    la a0, pi16+680
    call fill
    li a1, 2147483648
    li t1, 0
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 2
    vmadc.vx v23, v13, a1
    call check
    la a0, pi16+48
    call fill
    li a1, 13
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 0
    vmnor.mm v5, v4, v29
    call check
    la a0, pi8+376
    call fill
    li a1, 2650791384
    li t1, 3
    vsetvli a2, t1, e8, m4, ta, ma
    csrwi vxrm, 2
    vmsleu.vi v12, v4, -1, v0.t
    call check
    la a0, pi8+640
    call fill
    li a1, 3161644362
    li t1, 32
    vsetvli a2, t1, e8, m2, ta, ma
    csrwi vxrm, 2
    vor.vx v10, v16, a1, v0.t
    call check
    la a0, pi64+0
    call fill
    li a1, 2147483648
    li t1, 7
    vsetvli a2, t1, e64, m2, ta, ma
    csrwi vxrm, 1
    vadc.vxm v6, v10, a1, v0
    call check
    la a0, pi8+416
    call fill
    li a1, 19
    li t1, 1
    vsetvli a2, t1, e8, mf4, ta, ma
    csrwi vxrm, 3
    vdiv.vv v25, v19, v24, v0.t
    call check
    la a0, pi32+416
    call fill
    li a1, 1641255521
    li t1, 11
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 0
    vmsle.vv v11, v28, v4
    call check
    la a0, pi16+240
    call fill
    li a1, 1
    li t1, 16
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 1
    vredxor.vs v9, v18, v9, v0.t
    call check
    la a0, pi16+272
    call fill
    li a1, 2147483647
    li t1, 67
    vsetvli a2, t1, e16, m8, ta, ma
    csrwi vxrm, 1
    vadc.vvm v8, v24, v16, v0
    call check
    la a0, pi64+240
    call fill
    li a1, 5
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    csrwi vxrm, 0
    vwredsumu.vs v28, v16, v12
    call check
    la a0, pi8+344
    call fill
    li a1, 15
    li t1, 128
    vsetvli a2, t1, e8, m8, ta, ma
    csrwi vxrm, 2
    vmv1r.v v29, v23
    call check
    la a0, pi32+864
    call fill
    li a1, 753368237
    li t1, 31
    vsetvli a2, t1, e16, m4, ta, ma
    csrwi vxrm, 1
    vwsubu.vx v16, v24, a1, v0.t
    call check
    la a0, pi8+152
    call fill
    li a1, 2681766228
    li t1, 4
    vsetvli a2, t1, e8, mf4, ta, ma
    csrwi vxrm, 1
    vmsgtu.vi v6, v19, 8, v0.t
    call check
    la a0, pi8+464
    call fill
    li a1, 17
    li t1, 32
    vsetvli a2, t1, e8, m2, ta, ma
    csrwi vxrm, 0
    vmax.vv v28, v6, v8, v0.t
    call check
    la a0, pi16+168
    call fill
    li a1, 2147483647
    li t1, 16
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 3
    vmandn.mm v29, v14, v1
    call check
    la a0, pi32+408
    call fill
    li a1, 0
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 1
    vssub.vv v13, v14, v3, v0.t
    call check
    la a0, pi32+464
    call fill
    li a1, 19
    li t1, 22
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 1
    vmadd.vv v24, v8, v0, v0.t
    call check
    la a0, pi16+752
    call fill
    li a1, 19
    li t1, 5
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 2
    vnmsac.vv v2, v1, v5
    call check
    la a0, pi16+336
    call fill
    li a1, 1
    li t1, 16
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 0
    vor.vi v2, v4, -8, v0.t
    call check
    la a0, pi8+144
    call fill
    li a1, 3175862232
    li t1, 1
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 3
    vxor.vx v19, v6, a1
    call check
    la a0, pi32+456
    call fill
    li a1, 45
    li t1, 8
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 3
    vwmulsu.vv v12, v4, v10
    call check
    la a0, pi64+448
    call fill
    li a1, 0
    li t1, 16
    vsetvli a2, t1, e64, m8, ta, ma
    csrwi vxrm, 1
    vrgather.vv v8, v24, v16, v0.t
    call check
    la a0, pi8+184
    call fill
    li a1, 5
    li t1, 8
    vsetvli a2, t1, e8, mf2, ta, ma
    csrwi vxrm, 0
    vssub.vx v29, v28, a1
    call check
    la a0, pi16+464
    call fill
    li a1, 1
    li t1, 1
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 0
    vcpop.m a1, v7, v0.t
    call check
    la a0, pi16+176
    call fill
    li a1, 1733083380
    li t1, 7
    vsetvli a2, t1, e16, mf2, ta, ma
    csrwi vxrm, 3
    vand.vv v2, v27, v3
    call check
    la a0, pi8+856
    call fill
    li a1, 2147483647
    li t1, 3
    vsetvli a2, t1, e8, mf4, ta, ma
    csrwi vxrm, 2
    vmsne.vv v1, v4, v5
    call check
    la a0, pi64+528
    call fill
    li a1, 0
    li t1, 4
    vsetvli a2, t1, e64, m2, ta, ma
    csrwi vxrm, 0
    vaaddu.vv v18, v6, v30, v0.t
    call check
    la a0, pi8+808
    call fill
    li a1, 4294967295
    li t1, 32
    vsetvli a2, t1, e8, m2, ta, ma
    csrwi vxrm, 3
    vsaddu.vx v8, v2, a1
    call check
    la a0, pi64+912
    call fill
    li a1, 2147483647
    li t1, 15
    vsetvli a2, t1, e64, m8, ta, ma
    csrwi vxrm, 2
    vmsgt.vi v17, v0, -10
    call check
    la a0, pi16+120
    call fill
    li a1, 0
    li t1, 32
    vsetvli a2, t1, e16, m4, ta, ma
    csrwi vxrm, 2
    vredminu.vs v17, v20, v23
    call check
    la a0, pi16+112
    call fill
    li a1, 2147483647
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    csrwi vxrm, 1
    vxor.vi v28, v27, 7, v0.t
    call check
    la a0, pi16+728
    call fill
    li a1, 2952228808
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    csrwi vxrm, 0
    vmsgtu.vi v9, v13, -10
    call check
    la a0, pi16+200
    call fill
    li a1, 2377304265
    li t1, 16
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 2
    vrgather.vi v10, v26, 22, v0.t
    call check
    la a0, pi32+216
    call fill
    li a1, 1141096718
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    csrwi vxrm, 1
    vadc.vim v14, v14, -6, v0
    call check
    la a0, pi16+168
    call fill
    li a1, 2147483647
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    csrwi vxrm, 3
    vmsbc.vx v15, v28, a1
    call check
    la a0, pi32+808
    call fill
    li a1, 1069350618
    li t1, 8
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 0
    vsll.vx v24, v2, a1, v0.t
    call check
    la a0, pi8+296
    call fill
    li a1, 0
    li t1, 2
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 3
    vmaxu.vv v4, v0, v15, v0.t
    call check
    la a0, pi8+80
    call fill
    li a1, 2147483647
    li t1, 0
    vsetvli a2, t1, e8, mf4, ta, ma
    csrwi vxrm, 1
    vrgatherei16.vv v15, v12, v7, v0.t
    call check
    la a0, pi8+72
    call fill
    li a1, 4294967295
    li t1, 2
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 2
    vrsub.vx v1, v22, a1, v0.t
    call check
    la a0, pi64+200
    call fill
    li a1, 0
    li t1, 8
    vsetvli a2, t1, e64, m4, ta, ma
    csrwi vxrm, 2
    vmacc.vv v8, v28, v8
    call check
    la a0, pi16+64
    call fill
    li a1, 1
    li t1, 7
    vsetvli a2, t1, e16, m1, ta, ma
    csrwi vxrm, 2
    vmin.vx v29, v25, a1
    call check
    la a0, pi16+80
    call fill
    li a1, 2
    li t1, 35
    vsetvli a2, t1, e16, m8, ta, ma
    csrwi vxrm, 3
    vmadd.vv v0, v0, v8
    call check
    la a0, pi64+960
    call fill
    li a1, 0
    li t1, 2
    vsetvli a2, t1, e64, m1, ta, ma
    csrwi vxrm, 1
    vmadc.vvm v3, v17, v10, v0
    call check
    la a0, pi16+384
    call fill
    li a1, 2147483648
    li t1, 0
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 3
    vaaddu.vx v4, v6, a1
    call check
    la a0, pi8+392
    call fill
    li a1, 13
    li t1, 131
    vsetvli a2, t1, e8, m8, ta, ma
    csrwi vxrm, 0
    vmerge.vxm v24, v24, a1, v0
    call check
    la a0, pi16+264
    call fill
    li a1, 975872085
    li t1, 8
    vsetvli a2, t1, e8, mf2, ta, ma
    csrwi vxrm, 0
    vnclipu.wx v10, v3, a1
    call check
    la a0, pi32+136
    call fill
    li a1, 2147483648
    li t1, 8
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 1
    vzext.vf4 v24, v6
    call check
    la a0, pi16+864
    call fill
    li a1, 762202371
    li t1, 67
    vsetvli a2, t1, e16, m8, ta, ma
    csrwi vxrm, 3
    vsadd.vi v0, v8, 3
    call check
    la a0, pi64+512
    call fill
    li a1, 4294967295
    li t1, 14
    vsetvli a2, t1, e64, m8, ta, ma
    csrwi vxrm, 2
    vrgatherei16.vv v24, v0, v10
    call check
    la a0, pi16+552
    call fill
    li a1, 13
    li t1, 15
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 0
    vnmsub.vx v16, a1, v28, v0.t
    call check
    la a0, pi32+192
    call fill
    li a1, 33
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 0
    vmacc.vx v28, a1, v12, v0.t
    call check
    la a0, pi32+264
    call fill
    li a1, 38
    li t1, 1
    vsetvli a2, t1, e32, mf2, ta, ma
    csrwi vxrm, 0
    vsaddu.vi v12, v17, -11, v0.t
    call check
    la a0, pi64+664
    call fill
    li a1, 19
    li t1, 8
    vsetvli a2, t1, e64, m4, ta, ma
    csrwi vxrm, 3
    vmseq.vv v17, v12, v8
    call check
    la a0, pi16+360
    call fill
    li a1, 18
    li t1, 35
    vsetvli a2, t1, e16, m4, ta, ma
    csrwi vxrm, 1
    vmadc.vim v29, v0, 15, v0
    call check
    la a0, pi16+248
    call fill
    li a1, 3
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    csrwi vxrm, 0
    vssubu.vv v29, v1, v20, v0.t
    call check
    la a0, pi16+672
    call fill
    li a1, 61
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    csrwi vxrm, 2
    vmsltu.vx v30, v31, a1, v0.t
    call check
    la a0, pi16+1016
    call fill
    li a1, 1
    li t1, 19
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 2
    vsbc.vvm v2, v28, v24, v0
    call check
    la a0, pi8+256
    call fill
    li a1, 9
    li t1, 28
    vsetvli a2, t1, e8, m2, ta, ma
    csrwi vxrm, 3
    vwmaccu.vx v8, a1, v18, v0.t
    call check
    la a0, pi64+400
    call fill
    li a1, 10
    li t1, 1
    vsetvli a2, t1, e64, m1, ta, ma
    csrwi vxrm, 0
    vmacc.vv v14, v11, v3, v0.t
    call check
    la a0, pi8+376
    call fill
    li a1, 1
    li t1, 11
    vsetvli a2, t1, e8, m1, ta, ma
    csrwi vxrm, 2
    vmsle.vi v24, v31, 12
    call check
    la a0, pi64+216
    call fill
    li a1, 17
    li t1, 16
    vsetvli a2, t1, e64, m8, ta, ma
    csrwi vxrm, 3
    vmadc.vvm v28, v16, v8, v0
    call check
    la a0, pi64+392
    call fill
    li a1, 975939236
    li t1, 1
    vsetvli a2, t1, e64, m4, ta, ma
    csrwi vxrm, 3
    vssrl.vx v12, v20, a1, v0.t
    call check
    la a0, pi8+856
    call fill
    li a1, 2914404547
    li t1, 4
    vsetvli a2, t1, e8, mf4, ta, ma
    csrwi vxrm, 0
    vmul.vx v27, v20, a1
    call check
    la a0, pi16+136
    call fill
    li a1, 11
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 1
    vnmsac.vv v4, v31, v16, v0.t
    call check
    la a0, pi16+216
    call fill
    li a1, 63
    li t1, 2
    vsetvli a2, t1, e16, mf2, ta, ma
    csrwi vxrm, 0
    vnmsac.vv v22, v5, v24
    call check
    la a0, pi16+808
    call fill
    li a1, 15
    li t1, 67
    vsetvli a2, t1, e16, m8, ta, ma
    csrwi vxrm, 0
    vsub.vx v0, v0, a1
    call check
    la a0, pi8+720
    call fill
    li a1, 3
    li t1, 16
    vsetvli a2, t1, e8, m1, ta, ma
    csrwi vxrm, 1
    vmerge.vxm v3, v31, a1, v0
    call check
    la a0, pi16+480
    call fill
    li a1, 4294967295
    li t1, 5
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 1
    vrem.vx v2, v17, a1
    call check
    la a0, pi16+392
    call fill
    li a1, 7
    li t1, 5
    vsetvli a2, t1, e16, m8, ta, ma
    csrwi vxrm, 3
    vredand.vs v22, v0, v8
    call check
    la a0, pi32+440
    call fill
    li a1, 2609592724
    li t1, 1
    vsetvli a2, t1, e16, mf2, ta, ma
    csrwi vxrm, 0
    vwadd.wx v11, v14, a1
    call check
    la a0, pi64+536
    call fill
    li a1, 5
    li t1, 5
    vsetvli a2, t1, e64, m4, ta, ma
    csrwi vxrm, 1
    vmul.vx v16, v24, a1, v0.t
    call check
    la a0, pi8+568
    call fill
    li a1, 11
    li t1, 8
    vsetvli a2, t1, e8, mf2, ta, ma
    csrwi vxrm, 2
    vrem.vv v19, v23, v10
    call check
    la a0, pi64+784
    call fill
    li a1, 2
    li t1, 11
    vsetvli a2, t1, e64, m4, ta, ma
    csrwi vxrm, 3
    vmin.vv v28, v12, v8
    call check
    la a0, pi8+384
    call fill
    li a1, 3
    li t1, 5
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 2
    vmand.mm v18, v28, v30
    call check
    la a0, pi8+312
    call fill
    li a1, 617784557
    li t1, 5
    vsetvli a2, t1, e8, m1, ta, ma
    csrwi vxrm, 1
    vmseq.vx v26, v23, a1
    call check
    la a0, pi16+624
    call fill
    li a1, 95327807
    li t1, 5
    vsetvli a2, t1, e16, m1, ta, ma
    csrwi vxrm, 1
    vmulh.vx v2, v23, a1, v0.t
    call check
    la a0, pi32+880
    call fill
    li a1, 6
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    csrwi vxrm, 0
    vnclip.wv v13, v31, v12, v0.t
    call check
    la a0, pi16+16
    call fill
    li a1, 8
    li t1, 1
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 0
    vsll.vv v16, v20, v16, v0.t
    call check
    la a0, pi64+56
    call fill
    li a1, 44
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 1
    la a0, pi8+48
    call fill
    li a1, 2147483647
    li t1, 1
    vsetvli a2, t1, e8, mf2, ta, ma
    csrwi vxrm, 0
    vredxor.vs v18, v3, v23, v0.t
    call check
    la a0, pi8+120
    call fill
    li a1, 10
    li t1, 8
    vsetvli a2, t1, e8, mf2, ta, ma
    csrwi vxrm, 3
    vmax.vx v28, v26, a1, v0.t
    call check
    la a0, pi16+592
    call fill
    li a1, 1
    li t1, 9
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 0
    vnclipu.wi v22, v0, 19
    call check
    la a0, pi32+624
    call fill
    li a1, 13
    li t1, 11
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 3
    vmorn.mm v28, v30, v25
    call check
    la a0, pi16+72
    call fill
    li a1, 15
    li t1, 1
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 1
    vasubu.vx v8, v4, a1, v0.t
    call check
    la a0, pi64+8
    call fill
    li a1, 0
    li t1, 4
    vsetvli a2, t1, e64, m2, ta, ma
    csrwi vxrm, 2
    vmsleu.vx v17, v30, a1
    call check
    la a0, pi8+232
    call fill
    li a1, 16
    li t1, 50
    vsetvli a2, t1, e8, m4, ta, ma
    csrwi vxrm, 1
    vwaddu.vx v8, v20, a1
    call check
    la a0, pi16+336
    call fill
    li a1, 3893510226
    li t1, 32
    vsetvli a2, t1, e16, m4, ta, ma
    csrwi vxrm, 2
    vmulh.vv v28, v16, v8, v0.t
    call check
    la a0, pi16+56
    call fill
    li a1, 12
    li t1, 16
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 3
    vsub.vv v22, v26, v0
    call check
    la a0, pi8+408
    call fill
    li a1, 763475509
    li t1, 7
    vsetvli a2, t1, e8, mf4, ta, ma
    csrwi vxrm, 0
    vaaddu.vx v31, v3, a1
    call check
    la a0, pi32+616
    call fill
    li a1, 130831603
    li t1, 5
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 1
    vredmin.vs v28, v12, v9
    call check
    la a0, pi8+240
    call fill
    li a1, 14
    li t1, 17
    vsetvli a2, t1, e8, m4, ta, ma
    csrwi vxrm, 2
    vmslt.vv v12, v4, v24, v0.t
    call check
    la a0, pi16+328
    call fill
    li a1, 3
    li t1, 32
    vsetvli a2, t1, e8, m2, ta, ma
    csrwi vxrm, 3
    vnsra.wi v30, v8, 28, v0.t
    call check
    la a0, pi16+320
    call fill
    li a1, 244540878
    li t1, 9
    vsetvli a2, t1, e16, m4, ta, ma
    csrwi vxrm, 2
    vasub.vv v12, v4, v16, v0.t
    call check
    la a0, pi8+192
    call fill
    li a1, 1641960449
    li t1, 37
    vsetvli a2, t1, e8, m4, ta, ma
    csrwi vxrm, 0
    vssrl.vx v20, v16, a1
    call check
    la a0, pi32+104
    call fill
    li a1, 10
    li t1, 7
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 0
    vrgather.vv v26, v10, v6
    call check
    la a0, pi64+96
    call fill
    li a1, 17
    li t1, 1
    vsetvli a2, t1, e64, m2, ta, ma
    csrwi vxrm, 0
    vmsne.vx v20, v24, a1
    call check
    la a0, pi16+920
    call fill
    li a1, 1
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 3
    vslide1up.vx v12, v22, a1
    call check
    la a0, pi32+200
    call fill
    li a1, 2147483648
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    csrwi vxrm, 2
    vwsub.vx v9, v24, a1, v0.t
    call check
    la a0, pi8+392
    call fill
    li a1, 1
    li t1, 32
    vsetvli a2, t1, e8, m2, ta, ma
    csrwi vxrm, 0
    vminu.vv v22, v18, v24
    call check
    la a0, pi8+944
    call fill
    li a1, 3904213465
    li t1, 64
    vsetvli a2, t1, e8, m4, ta, ma
    csrwi vxrm, 0
    vrem.vv v24, v28, v12
    call check
    la a0, pi32+736
    call fill
    li a1, 10
    li t1, 32
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 1
    vsaddu.vv v16, v24, v8
    call check
    la a0, pi32+792
    call fill
    li a1, 2519102121
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 2
    vasubu.vv v18, v19, v16
    call check
    la a0, pi8+56
    call fill
    li a1, 20
    li t1, 1
    vsetvli a2, t1, e8, mf4, ta, ma
    csrwi vxrm, 2
    vslidedown.vi v3, v6, 8, v0.t
    call check
    la a0, pi16+648
    call fill
    li a1, 3795533428
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 2
    vwsub.wv v0, v29, v7
    call check
    la a0, pi32+0
    call fill
    li a1, 9
    li t1, 8
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 0
    vnclip.wv v20, v16, v0
    call check
    la a0, pi16+88
    call fill
    li a1, 1667623756
    li t1, 5
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 0
    vmv8r.v v0, v16
    call check
    la a0, pi16+720
    call fill
    li a1, 0
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    csrwi vxrm, 1
    vnclipu.wx v19, v14, a1
    call check
    la a0, pi64+480
    call fill
    li a1, 2147483648
    li t1, 14
    vsetvli a2, t1, e64, m8, ta, ma
    csrwi vxrm, 0
    vor.vx v24, v0, a1
    call check
    la a0, pi64+432
    call fill
    li a1, 14
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    csrwi vxrm, 2
    vwsubu.vx v13, v11, a1, v0.t
    call check
    la a0, pi32+856
    call fill
    li a1, 1164481157
    li t1, 1
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 3
    vsll.vi v29, v3, 27
    call check
    la a0, pi16+912
    call fill
    li a1, 4294967295
    li t1, 7
    vsetvli a2, t1, e16, m1, ta, ma
    csrwi vxrm, 3
    vslide1up.vx v14, v27, a1
    call check
    la a0, pi8+840
    call fill
    li a1, 5
    li t1, 11
    vsetvli a2, t1, e8, mf2, ta, ma
    csrwi vxrm, 0
    vneg.v v22, v19, v0.t
    call check
    la a0, pi32+432
    call fill
    li a1, 8
    li t1, 7
    vsetvli a2, t1, e16, mf2, ta, ma
    csrwi vxrm, 2
    vnsra.wx v23, v13, a1
    call check
    la a0, pi16+960
    call fill
    li a1, 1326251406
    li t1, 19
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 0
    vmxor.mm v11, v15, v29
    call check
    la a0, pi8+560
    call fill
    li a1, 57998910
    li t1, 128
    vsetvli a2, t1, e8, m8, ta, ma
    csrwi vxrm, 1
    vmul.vv v24, v0, v24, v0.t
    call check
    la a0, pi16+88
    call fill
    li a1, 10
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    csrwi vxrm, 1
    vredmax.vs v17, v4, v12
    call check
    la a0, pi32+360
    call fill
    li a1, 2147483648
    li t1, 1
    vsetvli a2, t1, e16, mf2, ta, ma
    csrwi vxrm, 0
    vwadd.wv v18, v4, v22
    call check
    la a0, pi16+168
    call fill
    li a1, 12
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 0
    vrgather.vi v23, v31, 2
    call check
    la a0, pi16+104
    call fill
    li a1, 1
    li t1, 8
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 2
    vmadc.vi v6, v18, -11
    call check
    la a0, pi32+32
    call fill
    li a1, 982477665
    li t1, 5
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 2
    vaadd.vx v8, v0, a1, v0.t
    call check
    la a0, pi16+1008
    call fill
    li a1, 19
    li t1, 10
    vsetvli a2, t1, e16, m4, ta, ma
    csrwi vxrm, 3
    vssrl.vv v0, v20, v28
    call check
    la a0, pi16+336
    call fill
    li a1, 2767452167
    li t1, 35
    vsetvli a2, t1, e16, m4, ta, ma
    csrwi vxrm, 0
    vnmsac.vx v4, a1, v4
    call check
    la a0, pi32+152
    call fill
    li a1, 12
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 1
    vsrl.vx v24, v20, a1, v0.t
    call check
    la a0, pi8+192
    call fill
    li a1, 0
    li t1, 2
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 3
    vmsof.m v1, v22, v0.t
    call check
    la a0, pi8+512
    call fill
    li a1, 1518265714
    li t1, 46
    vsetvli a2, t1, e8, m8, ta, ma
    csrwi vxrm, 3
    vmv1r.v v9, v1
    call check
    la a0, pi8+656
    call fill
    li a1, 16
    li t1, 46
    vsetvli a2, t1, e8, m4, ta, ma
    csrwi vxrm, 1
    vmax.vv v28, v12, v8
    call check
    la a0, pi16+464
    call fill
    li a1, 2147483648
    li t1, 2
    vsetvli a2, t1, e16, m1, ta, ma
    csrwi vxrm, 0
    vmsbc.vxm v8, v22, a1, v0
    call check
    la a0, pi8+904
    call fill
    li a1, 25
    li t1, 8
    vsetvli a2, t1, e8, mf2, ta, ma
    csrwi vxrm, 1
    vslide1up.vx v8, v22, a1
    call check
    la a0, pi32+864
    call fill
    li a1, 1
    li t1, 35
    vsetvli a2, t1, e16, m4, ta, ma
    csrwi vxrm, 1
    vwsub.wx v0, v0, a1
    call check
    la a0, pi32+784
    call fill
    li a1, 1
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 3
    vmin.vv v26, v13, v15, v0.t
    call check
    la a0, pi8+312
    call fill
    li a1, 0
    li t1, 58
    vsetvli a2, t1, e8, m8, ta, ma
    csrwi vxrm, 1
    vmsleu.vi v23, v0, -13, v0.t
    call check
    la a0, pi64+104
    call fill
    li a1, 0
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 2
    vwsubu.vx v8, v0, a1, v0.t
    call check
    la a0, pi32+536
    call fill
    li a1, 4237397093
    li t1, 6
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 3
    vmsne.vv v31, v12, v8, v0.t
    call check
    la a0, pi16+192
    call fill
    li a1, 506376783
    li t1, 0
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 2
    vrem.vv v18, v4, v17, v0.t
    call check
    la a0, pi64+888
    call fill
    li a1, 3330396730
    li t1, 14
    vsetvli a2, t1, e64, m8, ta, ma
    csrwi vxrm, 1
    vmsbc.vx v19, v8, a1
    call check
    la a0, pi32+288
    call fill
    li a1, 1
    li t1, 19
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 0
    vmadd.vv v16, v28, v20, v0.t
    call check
    la a0, pi8+664
    call fill
    li a1, 32
    li t1, 1
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 3
    vadd.vv v15, v19, v9
    call check
    la a0, pi32+312
    call fill
    li a1, 8
    li t1, 7
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 0
    vmadc.vxm v6, v20, a1, v0
    call check
    la a0, pi16+936
    call fill
    li a1, 17
    li t1, 16
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 3
    vaadd.vv v0, v16, v20
    call check
    la a0, pi8+224
    call fill
    li a1, 61
    li t1, 32
    vsetvli a2, t1, e8, m2, ta, ma
    csrwi vxrm, 0
    vmsge.vx v24, v18, a1, v0.t
    call check
    la a0, pi16+96
    call fill
    li a1, 3
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    csrwi vxrm, 1
    vwmul.vx v26, v12, a1
    call check
    la a0, pi8+688
    call fill
    li a1, 16
    li t1, 131
    vsetvli a2, t1, e8, m8, ta, ma
    csrwi vxrm, 2
    vmsltu.vv v14, v16, v24
    call check
    la a0, pi32+824
    call fill
    li a1, 2147483648
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    csrwi vxrm, 2
    vmsne.vv v17, v6, v9
    call check
    la a0, pi32+1008
    call fill
    li a1, 17
    li t1, 32
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 0
    vmax.vx v24, v24, a1
    call check
    la a0, pi8+648
    call fill
    li a1, 36
    li t1, 16
    vsetvli a2, t1, e8, m1, ta, ma
    csrwi vxrm, 0
    vnclipu.wx v4, v2, a1
    call check
    la a0, pi16+312
    call fill
    li a1, 7
    li t1, 5
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 3
    vsrl.vv v20, v26, v24
    call check
    la a0, pi16+512
    call fill
    li a1, 4
    li t1, 8
    vsetvli a2, t1, e8, mf2, ta, ma
    csrwi vxrm, 3
    vwsub.wx v9, v24, a1, v0.t
    call check
    la a0, pi8+936
    call fill
    li a1, 2147483647
    li t1, 35
    vsetvli a2, t1, e8, m2, ta, ma
    csrwi vxrm, 0
    vmxnor.mm v2, v21, v28
    call check
    la a0, pi16+328
    call fill
    li a1, 2147483647
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    csrwi vxrm, 0
    vmseq.vv v15, v29, v17, v0.t
    call check
    la a0, pi32+536
    call fill
    li a1, 2147483647
    li t1, 8
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 2
    vmand.mm v19, v21, v2
    call check
    la a0, pi8+264
    call fill
    li a1, 1
    li t1, 23
    vsetvli a2, t1, e8, m2, ta, ma
    csrwi vxrm, 1
    vredmax.vs v19, v10, v31, v0.t
    call check
    la a0, pi32+248
    call fill
    li a1, 4294967295
    li t1, 16
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 2
    vmv8r.v v8, v8
    call check
    la a0, pi32+264
    call fill
    li a1, 575964620
    li t1, 1
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 0
    vmorn.mm v30, v21, v21
    call check
    la a0, pi32+96
    call fill
    li a1, 9
    li t1, 2
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 2
    vmsltu.vv v21, v24, v12
    call check
    la a0, pi64+304
    call fill
    li a1, 2147483647
    li t1, 6
    vsetvli a2, t1, e64, m8, ta, ma
    csrwi vxrm, 0
    vor.vx v16, v16, a1, v0.t
    call check
    la a0, pi8+816
    call fill
    li a1, 0
    li t1, 9
    vsetvli a2, t1, e8, m2, ta, ma
    csrwi vxrm, 3
    vnclip.wv v18, v8, v16, v0.t
    call check
    la a0, pi32+48
    call fill
    li a1, 11
    li t1, 8
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 1
    vwadd.vv v4, v28, v2
    call check
    la a0, pi64+440
    call fill
    li a1, 2147483647
    li t1, 8
    vsetvli a2, t1, e64, m4, ta, ma
    csrwi vxrm, 2
    vadd.vv v12, v24, v0
    call check
    la a0, pi8+616
    call fill
    li a1, 11
    li t1, 2
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 3
    vslideup.vx v31, v4, a1
    call check
    la a0, pi8+120
    call fill
    li a1, 1
    li t1, 131
    vsetvli a2, t1, e8, m8, ta, ma
    csrwi vxrm, 3
    vminu.vv v16, v24, v8
    call check
    la a0, pi16+40
    call fill
    li a1, 1
    li t1, 1
    vsetvli a2, t1, e16, mf4, ta, ma
    csrwi vxrm, 0
    vmsleu.vv v20, v27, v7
    call check
    la a0, pi32+24
    call fill
    li a1, 21
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 1
    vssubu.vv v28, v24, v16
    call check
    la a0, pi32+840
    call fill
    li a1, 4294967295
    li t1, 13
    vsetvli a2, t1, e32, m8, ta, ma
    csrwi vxrm, 1
    vmulh.vx v16, v8, a1, v0.t
    call check
    la a0, pi8+872
    call fill
    li a1, 3517842451
    li t1, 2
    vsetvli a2, t1, e8, mf2, ta, ma
    csrwi vxrm, 3
    vmv.v.i v7, 4
    call check
    la a0, pi64+264
    call fill
    li a1, 0
    li t1, 7
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 0
    vncvt.x.x.w v2, v18, v0.t
    call check
    la a0, pi32+80
    call fill
    li a1, 1
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    csrwi vxrm, 2
    vwmul.vx v18, v25, a1, v0.t
    call check
    la a0, pi16+608
    call fill
    li a1, 4239708524
    li t1, 17
    vsetvli a2, t1, e16, m8, ta, ma
    csrwi vxrm, 2
    vmaxu.vx v24, v16, a1, v0.t
    call check
    la a0, pi8+824
    call fill
    li a1, 1605459665
    li t1, 5
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 2
    vredmaxu.vs v23, v26, v19
    call check
    la a0, pi16+504
    call fill
    li a1, 6
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    csrwi vxrm, 3
    vwmacc.vv v31, v19, v28
    call check
    la a0, pi8+864
    call fill
    li a1, 3
    li t1, 2
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 0
    vmaxu.vx v21, v9, a1
    call check
    la a0, pi8+312
    call fill
    li a1, 4274514165
    li t1, 2
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 0
    vand.vv v4, v23, v14
    call check
    la a0, pi32+96
    call fill
    li a1, 19
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    csrwi vxrm, 2
    vmand.mm v7, v0, v31
    call check
    la a0, pi32+624
    call fill
    li a1, 13
    li t1, 1
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 1
    vssrl.vx v20, v8, a1
    call check
    la a0, pi16+32
    call fill
    li a1, 2147483647
    li t1, 67
    vsetvli a2, t1, e16, m8, ta, ma
    csrwi vxrm, 3
    vor.vx v16, v16, a1, v0.t
    call check
    la a0, pi64+480
    call fill
    li a1, 1
    li t1, 5
    vsetvli a2, t1, e64, m1, ta, ma
    csrwi vxrm, 2
    vmsbc.vv v24, v29, v28
    call check
    la a0, pi64+456
    call fill
    li a1, 4294967295
    li t1, 2
    vsetvli a2, t1, e64, m1, ta, ma
    csrwi vxrm, 2
    vrgather.vx v15, v28, a1, v0.t
    call check
    la a0, pi32+776
    call fill
    li a1, 1289747339
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    csrwi vxrm, 0
    vnsra.wi v4, v2, 24
    call check
    la a0, pi8+520
    call fill
    li a1, 3529129723
    li t1, 64
    vsetvli a2, t1, e8, m4, ta, ma
    csrwi vxrm, 2
    vmsne.vx v31, v8, a1
    call check
    la a0, pi32+328
    call fill
    li a1, 4
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    csrwi vxrm, 0
    vsext.vf2 v30, v16
    call check
    la a0, pi32+456
    call fill
    li a1, 0
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    csrwi vxrm, 1
    vnsrl.wi v20, v22, 22
    call check
    la a0, pi64+888
    call fill
    li a1, 31
    li t1, 3
    vsetvli a2, t1, e64, m2, ta, ma
    csrwi vxrm, 2
    vssubu.vv v24, v14, v28, v0.t
    call check
    la a0, pi32+144
    call fill
    li a1, 12
    li t1, 15
    vsetvli a2, t1, e32, m4, ta, ma
    csrwi vxrm, 0
    la a0, pi16+800
    call fill
    li a1, 2147483648
    li t1, 10
    vsetvli a2, t1, e16, m2, ta, ma
    csrwi vxrm, 1
    vfirst.m a1, v4
    call check
    la a0, pi8+136
    call fill
    li a1, 0
    li t1, 3
    vsetvli a2, t1, e8, mf4, ta, ma
    csrwi vxrm, 1
    vrgatherei16.vv v18, v20, v17, v0.t
    call check
    la a0, pi8+440
    call fill
    li a1, 6
    li t1, 2
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 3
    vmsltu.vv v31, v20, v20
    call check
    la a0, pi8+360
    call fill
    li a1, 2
    li t1, 0
    vsetvli a2, t1, e8, mf8, ta, ma
    csrwi vxrm, 1
    vmul.vv v7, v7, v6, v0.t
    call check
    la a0, pi32+112
    call fill
    li a1, 2147483647
    li t1, 8
    vsetvli a2, t1, e32, m2, ta, ma
    csrwi vxrm, 2
    vsaddu.vv v30, v16, v10
    call check
    la a0, pi64+224
    call fill
    li a1, 8
    li t1, 19
    vsetvli a2, t1, e64, m8, ta, ma
    csrwi vxrm, 3
    vsra.vi v0, v24, 23
    call check
    la a0, pi8+648
    call fill
    li a1, 4294967295
    li t1, 0
    vsetvli a2, t1, e8, mf4, ta, ma
    csrwi vxrm, 0
    vminu.vx v3, v20, a1, v0.t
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

pi8:
    .word 2206236799, 12748291, 206765913, 2139062277, 595525977, 2482995327, 2147492223, 2147516457
    .word 2144501632, 645922912, 1064043301, 1635757526, 1618945919, 3187801004, 4281985085, 2155909376
    .word 335478784, 571343040, 2159345885, 3319464063, 712998689, 3196092478, 915556946, 2152202019
    .word 4279317888, 2065371552, 3917530880, 525697212, 30533631, 648751871, 1174405247, 3624108273
    .word 2559696108, 3643736364, 4286578945, 4282318829, 444530998, 1247480321, 10495, 3498089472
    .word 3106122190, 8332823, 2131844408, 67656063, 2498634752, 864001535, 2160798626, 25198847
    .word 2218754022, 19789439, 847253021, 4286611498, 39551, 3187788588, 2390785920, 16907775
    .word 4593716, 31147136, 1577681090, 2131263532, 1694531454, 2164238357, 8421266, 3914465279
    .word 2919300991, 2315347321, 2162917273, 939589504, 780107903, 4282096006, 3674481427, 4001311696
    .word 2131624214, 2491405074, 65791, 3967844096, 26177819, 689704545, 2399218994, 2877357951
    .word 3160673, 3174564062, 1761679316, 3716298368, 3711837474, 2218339456, 2155872001, 2130659839
    .word 3967795752, 2148269421, 49170, 2317999734, 2158297343, 362622469, 1400962944, 16962559
    .word 2785280, 4278255441, 2131161216, 753142784, 4281860037, 268490496, 2743075126, 83890815
    .word 3642190848, 25100288, 2139067831, 412692601, 4192001, 2132289614, 931165794, 2134900697
    .word 411554049, 672042551, 1863122910, 10112, 654310451, 8333951, 3976203777, 4068484359
    .word 4294967145, 33597185, 4278288342, 2719121152, 4284562473, 2254012414, 2130721622, 1442853503
    .word 382940247, 16628864, 2149825152, 2148958390, 8323327, 847265111, 76316739, 556343412
    .word 2147546169, 1487254912, 3843045354, 478104240, 4010868765, 31096840, 4278193535, 2155483008
    .word 671156736, 2402550978, 2013272703, 922835794, 1278402011, 4281884937, 3178733, 1481443585
    .word 460980735, 370406911, 2787508197, 2088779775, 3934200064, 1980268309, 2869002251, 20246872
    .word 114177, 2533355904, 4286588287, 1264457403, 1295843711, 50401280, 2448467636, 3254910741
    .word 2149516416, 3563954559, 2969589038, 2131311103, 443493455, 847314708, 884526, 754916407
    .word 16905984, 355077759, 1363017473, 117074432, 3728583996, 4278812439, 2499845648, 528491883
    .word 4278288459, 2158231513, 2041600, 1060863745, 32646, 4287856511, 528449663, 1027244160
    .word 2133950226, 2499749012, 2810183812, 226492476, 2902458392, 2155888256, 2134474624, 4294908494
    .word 9470003, 4294934718, 780112734, 4404863, 624754579, 3489505290, 8447872, 159423087
    .word 17713786, 2214596394, 2155809136, 4278276479, 19169203, 2130835840, 2080443465, 447512696
    .word 2245253368, 2261156, 3187605760, 2162432, 131104670, 1006689614, 3038736799, 2139107644
    .word 553674720, 2164260748, 213629441, 28234496, 2131436801, 2137122687, 3498029696, 3732963199
    .word 16858044, 733161505, 8333825, 225410962, 14869759, 1610612863, 908525326, 3139245695
    .word 410981424, 4030595072, 961052923, 60496641, 2972591916, 1621131139, 2134791551, 3221164013
    .word 1241090, 1861552755, 694553728, 17227263, 2150673655, 2155958845, 2147505138, 578748439
    .word 914325354, 3598734964, 2618372418, 830505160, 3975643391, 1023388044, 10354947, 2490240
    .word 3723004730, 2137108792, 694301525, 1610704754, 2885752960, 2134843333, 3623813388, 139929907
    .word 3841926784, 2147549403, 4281204490, 2276425472, 8355621, 575143680, 4278255644, 478179702
    .word 16777471, 28042857, 436171263, 20676411, 863961588, 84607251, 198695, 1342209920
    .word 2155741228, 2133262593, 2151624956, 30605712, 2155875369, 3632275969, 2155894843, 259981366
    .word 4282191615, 32374672, 712982271, 838926303, 808062346, 1946353433, 924287069, 1258318812
    .word 1040220031, 3381330233, 3259728000, 4283172138, 3174727820, 28054785, 3154673919, 25211452
    .word 462685200, 4286525803, 2139100927, 40934306, 301989887, 2155897984, 251700992, 242024920
    .word 2135981929, 2734948124, 2130771713, 387188735, 1786740921, 2142666727, 3498082370, 4286639370
    .word 1928462329, 2667544576, 2158049664, 518391553, 1895869444, 2155820466, 964626248, 2820777217
    .word 4286612264, 478151418, 2883503, 2147451135, 2148905855, 14182855, 2860543488, 1834257195
    .word 4278288385, 2164210202, 3355509209, 29162367, 25119538, 86867915, 20328960, 2130787936
    .word 8388736, 2133983488, 3018613888, 3078605270, 3489675777, 2146354433, 17661744, 2149775360
    .word 3632529161, 667385766, 12095104, 2136279167, 2132213800, 2076358784, 112263423, 964752310
    .word 3279881983, 2139127914, 4281106431, 320733247, 838988334, 896341562, 632192803, 16744270
    .word 130865, 4282441851, 3726, 17899847, 2149199564, 2583658573, 50360604, 218073344
    .word 2147549441, 989888289, 723229695, 4391040, 2157248510, 3288410040, 950537994, 808760063
    .word 377552641, 2147496311, 2146345100, 3873863807, 2151211818, 8454015, 3658821888, 1343553557
    .word 1031143340, 2113961932, 2332707120, 1973092351, 1709904127, 763399561, 2500279587, 83956863
    .word 2147533838, 2134721663, 57087, 152043264, 2139031305, 25132950, 3825237984, 25215872
    .word 4290983169, 2133074176, 4294410298, 1040122113, 33489017, 167835261, 369065757, 16830591
    .word 931135871, 1015021338, 2141913252, 25117634, 1752717567, 2717967360, 4160819677, 2436605187
    .word 2158247935, 2139095249, 2139095297, 687911542, 25132833, 33518081, 201326940, 1937718755
    .word 2161245753, 2164195712, 321457791, 2418806144, 19217408, 2138144895, 16752639, 2885811508
    .word 2046918528, 1266614783, 2674531872, 2448192768, 2231310847, 1065287722, 16711936, 2139029515
    .word 2286223615, 2145479296, 2146835327, 575683622, 4028269569, 2994560, 4078199627, 468694058
    .word 1518362647, 16777301, 2151167219, 2139128063, 3749674804, 2130720798, 2660335456, 3976214325
    .word 1912723505, 861734168, 2131219238, 4289428607, 2139095080, 1595350287, 1006665764, 3363833344
    .word 2155810047, 21659299, 3322707782, 4281302995, 559357336, 4280159542, 2147450752, 2302836480
    .word 369197228, 3642229247, 2155882039, 991172353, 1627324671, 1191262129, 4129227, 4286607670
    .word 327093297, 4284787690, 6881589, 1308568636, 16761848, 2139099837, 25163904, 2141195045
    .word 143360255, 3304095613, 771857469, 385122083, 2634114687, 2138560384, 112599652, 2399174464
pi16:
    .word 2147443002, 42642, 561542, 530172952, 118414, 663355393, 2147483647, 1641115
    .word 450780454, 3709272065, 4271341568, 2147549183, 65568, 2147450880, 3926359883, 3604381695
    .word 3271792, 3932824298, 4229693441, 127641, 2162688, 40779, 2147483648, 1185153025
    .word 3275751425, 2147442669, 1737031690, 983039, 1882689710, 2108686368, 113915, 273793
    .word 1867775, 2147418133, 841425711, 1755436, 2147466957, 1973002502, 2147483647, 2981888
    .word 1966959147, 572, 137735327, 2147483648, 1139497017, 3961683968, 2355757056, 2858254336
    .word 1579657606, 2147516415, 1920527, 472350720, 312868864, 4294934527, 4294910014, 4294934527
    .word 2502098996, 65556, 4294944738, 2902673, 2147483649, 753664, 2147483647, 4294965556
    .word 2147506730, 65535, 3801645, 2147546668, 4294901760, 4158586881, 2147483652, 1272250368
    .word 3145729, 1270546434, 4294940775, 3320381464, 131071, 65549, 2147418113, 1694826530
    .word 3823233015, 4294928550, 98303, 2147418113, 2633924607, 96782, 23100, 670334975
    .word 65535, 3347185663, 3946905600, 4294901820, 2614917737, 2157805568, 2147418159, 2577989632
    .word 2894561280, 0, 289472531, 3957797, 2147464349, 1595983598, 73159, 4222737092
    .word 1757577215, 1405550593, 2233437825, 1512215684, 1238760, 1904738303, 1613155652, 4294901810
    .word 0, 3195666431, 3011474, 65536, 797612, 1930171, 105974793, 531628048
    .word 4294912783, 3584622593, 4294951447, 2132353497, 2147493183, 200195872, 2147483647, 3634888705
    .word 498569889, 2147434988, 131071, 4294919427, 1179779078, 1234927616, 521895935, 4294901772
    .word 74555, 131071, 1206418069, 2147516416, 2147421349, 20829, 2147483647, 3217369053
    .word 3691584, 131071, 2147517495, 2147469782, 2147483648, 15861, 3899785215, 371523583
    .word 32767, 3489156758, 117702690, 2147483693, 3816714, 365133824, 113365193, 2409070592
    .word 4294901760, 4294967295, 131071, 4294901761, 2147444284, 1999831070, 32767, 2147483662
    .word 1507327, 4128767, 874704, 4294901767, 2147519977, 2220650858, 2036957183, 47275
    .word 674201599, 1844024, 2147469455, 4294901797, 1108803635, 2029476, 2147450879, 1688802
    .word 2883639, 458787, 3333006076, 2815392682, 98304, 3506175, 1123680296, 269287472
    .word 2147483661, 1204158464, 2147526199, 84926, 2147549183, 854111034, 524289, 4294967295
    .word 3995752, 1257365716, 65558, 2147549183, 7, 3080993340, 3579936767, 98304
    .word 2031617, 3911992230, 2147418113, 98303, 50855990, 3289919, 274989055, 974414487
    .word 3972726783, 8127, 1453921601, 107156, 2147450880, 3792142, 3236535, 4294967295
    .word 4294916644, 1, 3145758, 971735478, 2156744, 98303, 2147419411, 4294931827
    .word 3482302, 4069292083, 3982327807, 1066270721, 3670015, 181623557, 2407923712, 3850600448
    .word 4214816786, 2147501475, 745355164, 1572864, 2134278143, 2147450879, 2635726847, 2147516416
    .word 1210052719, 37, 2147418149, 1634824747, 2147418157, 32767, 4294901760, 2147483648
    .word 2147483649, 1887764506, 32767, 41958, 3309772069, 4294901776, 47049, 32132
    .word 4145709, 4284121088, 4177330176, 2147423090, 2236904194, 2897071056, 1846678, 2994604839
    .word 2147516415, 703869357, 2147524866, 2147440845, 3572386666, 3057, 441397442, 2147483647
    .word 4155736064, 4077715456, 2464743429, 1844600, 2147509853, 1766461, 58, 2913468
    .word 2147549183, 3342389, 1172509453, 1044796036, 2147473260, 1902879, 3733311, 1075511295
    .word 3081338879, 121576, 4294901772, 2236612609, 4294967295, 42835060, 1899091829, 2147418112
    .word 4294915405, 2432953, 605749249, 1689190399, 2228225, 2147432289, 2275352, 2901645281
    .word 16741538, 4294917183, 2147516416, 32767, 2147450879, 2195652629, 4294934528, 91504
    .word 2147450879, 1859092480, 2147445205, 2935160831, 83888, 2195456, 4164616192, 78544895
    .word 1703989, 131071, 93465, 3014657, 1597997056, 2147483650, 98304, 1747861024
    .word 2147483648, 3456106496, 1096318976, 99502, 65537, 4294967295, 1835007, 4294901762
    .word 1478099311, 61363, 2147450014, 401635781, 4294938552, 2147418121, 3683680256, 2147450879
    .word 4294901761, 2801692490, 3440640, 4294901760, 31762, 2147419003, 1563709, 2424831
    .word 1942974615, 54296575, 3571711, 1896677375, 2147444371, 4165636968, 93585407, 4294943071
    .word 594051071, 2451727729, 3506622485, 3571703097, 897318911, 2098102271, 1355856526, 2147483648
    .word 4294901812, 10484, 32768, 2541821, 3673812378, 2147483703, 1998847, 51
    .word 1561088003, 2195876822, 2457796607, 2147433177, 961510, 1218674687, 1814572959, 3838148608
    .word 1846607913, 396099583, 65537, 1293790, 32768, 2147483678, 2147483652, 3637247
    .word 167378943, 2640217055, 44744, 1098, 3838541823, 3824353279, 25, 491519
    .word 2147450879, 2343386444, 684883968, 825688077, 1, 4128767, 132349952, 2278907
    .word 819199, 2147460873, 1075149518, 2147450879, 17662, 1702395904, 557055, 1333460992
    .word 98303, 2147464580, 40991067, 2251489280, 2232125365, 3768320, 65537, 2147545686
    .word 2147549183, 1214971903, 4294967295, 2883585, 2611085313, 497680395, 2147512012, 557056
    .word 3721839332, 325555367, 39226, 1512079360, 3399226, 2147450880, 2898624511, 14952
    .word 2147522062, 103731, 3539007, 4294934528, 4014092, 2436868385, 131071, 1
    .word 2225111040, 3768319, 2949121, 2336853603, 3175841791, 64776, 629342239, 2752566
    .word 4074504193, 4161535, 592773121, 2147516416, 98304, 4232469002, 1319908067, 11
    .word 4294901820, 2222227455, 4294948909, 1, 2147418113, 2147418167, 2479685631, 1
    .word 32767, 671062632, 368900234, 59715, 2147455618, 4063281, 65535, 3552098769
    .word 68535, 309843, 2147495438, 45855, 4264099900, 2147483648, 22446080, 4042063902
    .word 2310590, 1, 65536, 65586, 2147418113, 1077903360, 2147418131, 2147418113
    .word 90093, 3934453760, 98303, 623149056, 586088480, 2147498071, 3171134, 2147483647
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
pi64:
    .word 3401263566, 3320217453, 0, 2147483648, 4294967295, 2147483647, 4294967295, 2147483647
    .word 4294967295, 2147483647, 4294967295, 4294967295, 0, 2147483648, 9, 0
    .word 37, 0, 1, 0, 4294967295, 2147483647, 3213932010, 1640218736
    .word 59, 0, 0, 0, 0, 2147483648, 0, 0
    .word 1749862405, 1075310499, 2881230479, 3957110595, 875292801, 1500556701, 4174085180, 470846054
    .word 4294967295, 4294967295, 4294967295, 2147483647, 4294967295, 4294967295, 13, 0
    .word 0, 2147483648, 3317836424, 2115448572, 4294967295, 4294967295, 4294967295, 2147483647
    .word 27, 0, 4294967295, 2147483647, 825811026, 1228627125, 1776057869, 1164950036
    .word 4294967295, 2147483647, 3624084638, 596441645, 3033427050, 2780572048, 1, 0
    .word 0, 2147483648, 1, 0, 1069725579, 2327095229, 3388662534, 950702138
    .word 4222165695, 1438746380, 1592057093, 467286653, 5, 0, 424855977, 1675685457
    .word 120865652, 3159103802, 1687074880, 2780317591, 3112159177, 3936304871, 3113379045, 3775267543
    .word 21, 0, 1255782469, 2316393829, 0, 0, 0, 2147483648
    .word 31, 0, 4294967295, 4294967295, 0, 0, 2137177983, 663375087
    .word 22, 0, 4294967295, 2147483647, 56, 0, 2284558869, 3120712136
    .word 1, 0, 1, 0, 4294967295, 4294967295, 1, 0
    .word 1839648145, 2587012089, 4294967295, 4294967295, 4294967295, 4294967295, 792389091, 193342693
    .word 1, 0, 4294967295, 2147483647, 0, 0, 3537320142, 1911014864
    .word 4294967295, 4294967295, 3847821853, 1390959411, 3885142527, 897890683, 1892501748, 3227677891
    .word 0, 0, 1, 0, 2701732257, 3392870146, 16, 0
    .word 47, 0, 0, 2147483648, 54, 0, 56, 0
    .word 54, 0, 4294967295, 2147483647, 2592928856, 190176700, 0, 0
    .word 1, 0, 4294967295, 2147483647, 4, 0, 0, 0
    .word 1140215701, 2713624248, 2613333287, 1717216497, 8, 0, 8, 0
    .word 2053337264, 3560577033, 4294967295, 4294967295, 52, 0, 0, 2147483648
    .word 2047404441, 1731385499, 0, 0, 2100785886, 1839853467, 1842101900, 3887495064
    .word 0, 0, 20, 0, 810892468, 3196045905, 1617332731, 1398003265
    .word 4294967295, 2147483647, 466835200, 2160236211, 438688309, 1825385944, 3594979646, 1833744326
    .word 3060267328, 752188509, 4294967295, 2147483647, 1671050477, 551764154, 2554874012, 3481633758
    .word 35, 0, 4, 0, 793417152, 304594870, 1297821983, 3740101977
    .word 0, 0, 1, 0, 948218897, 3927541378, 3108383728, 3062243442
    .word 10, 0, 1, 0, 306477267, 1852527252, 1, 0
    .word 17, 0, 4294967295, 4294967295, 7, 0, 0, 0
    .word 4294967295, 2147483647, 1892880634, 194401141, 23, 0, 3835495827, 3059067269
    .word 47, 0, 3992443695, 1463451710, 3645877124, 3714279621, 17, 0
    .word 2458411821, 1445060283, 19141007, 1579924699, 4294967295, 4294967295, 4294967295, 4294967295
    .word 4294967295, 4294967295, 4294967295, 2147483647, 0, 2147483648, 2791285492, 373982564
    .word 34, 0, 39, 0, 264763813, 1120499593, 2095082033, 434003058
    .word 1, 0, 4294967295, 2147483647, 1560513834, 1007759670, 2054166652, 3627946235
    .word 688488497, 3254724381, 622120562, 2548104720, 29, 0, 1, 0
    .word 4294967295, 4294967295, 4294967295, 2147483647, 11, 0, 2136155747, 4182892316
    .word 1264177462, 3481412668, 3037982574, 2981795815, 0, 0, 4294967295, 2147483647
    .word 37, 0, 0, 0, 1189537399, 3779108961, 4294967295, 4294967295
    .word 0, 0, 6, 0, 512827556, 3655159992, 576540804, 429285242
    .word 3455256645, 4255108546, 28, 0, 39, 0, 270307228, 4049811369
    .word 0, 0, 754919521, 1094390538, 4294967295, 2147483647, 502337433, 1547975903
    .word 1, 0, 3406489854, 1385150833, 1460425999, 893634077, 39, 0
    .word 73713331, 3277504383, 165816653, 350167677, 4294967295, 2147483647, 1365528047, 3169224752
    .word 3478140623, 1384370880, 0, 2147483648, 651395567, 2862052018, 4294967295, 2147483647
    .word 2689463682, 870845762, 4294967295, 2147483647, 2720082853, 3596073298, 4294967295, 4294967295
    .word 3999861257, 36427962, 1, 0, 62, 0, 63, 0
    .word 2398088339, 115416512, 6, 0, 3733703653, 549537570, 1, 0
    .word 0, 2147483648, 4294967295, 2147483647, 21, 0, 11, 0
    .word 3053613401, 1704489478, 0, 0, 11, 0, 1424966701, 3977957718
    .word 4230956231, 2248373894, 12, 0, 0, 0, 1757607756, 1808610691
    .word 1892396460, 1512249759, 1919116767, 907380546, 62022290, 1776005379, 3425593850, 1309312131
    .word 62, 0, 3826050948, 862150846, 1, 0, 4294967295, 4294967295
    .word 1089011877, 3836403677, 0, 2147483648, 2344065977, 3865763877, 1, 0
    .word 0, 0, 2681879120, 1099136628, 4294967295, 4294967295, 28, 0
    .word 1, 0, 1387851052, 390093568, 1073958257, 3468538989, 1, 0
    .word 4294967295, 2147483647, 1, 0, 2068355602, 1257810727, 1, 0
    .word 2997317457, 963443267, 63, 0, 0, 2147483648, 10, 0
    .word 4294967295, 4294967295, 4294967295, 4294967295, 872531886, 3717159212, 56, 0
    .word 2834103203, 2650890707, 0, 2147483648, 1293709018, 2364403344, 2638782947, 1041224758
mem:
    .word 1636525735, 447471899, 1015875501, 537790979, 1646800190, 2350228237, 4157016017, 1097062713
    .word 240059731, 43611082, 1615225835, 1978613070, 2363515574, 2464642640, 2989856866, 3553602422
    .word 570867649, 766337584, 632203631, 2176101767, 3125267614, 1246239521, 2539295459, 3874006677
    .word 2249927900, 1423346386, 2702326548, 4246655394, 2139062420, 4195003718, 259752594, 1965114334
    .word 1471863814, 3669353445, 1038548186, 3425945407, 3364322757, 364006997, 1708529333, 158421346
    .word 769308173, 2045067886, 1947058030, 1413858811, 67938967, 2268102985, 1315294620, 939333803
    .word 870256944, 1066827330, 3101929912, 3583490146, 913235704, 3624574842, 13035557, 1588589768
    .word 552625954, 414093327, 4120899538, 989167785, 518714936, 3732692791, 3605755313, 3539111441
    .word 1933922159, 1088681800, 1981785744, 2461651464, 1370860176, 1464594608, 4153191473, 654900377
    .word 2608442518, 4080071084, 3731625256, 4136066238, 2356623815, 1650320652, 367912713, 3896157085
    .word 2212369242, 3499599686, 1403712543, 3195022770, 1438731912, 1730068621, 3567866947, 361575503
    .word 2904195180, 3748512020, 4132198399, 2388955343, 823278993, 293834670, 1069014311, 153920659
    .word 3859780006, 2034025096, 579763728, 3819238104, 3529846077, 1839291876, 2382015283, 3031247767
    .word 4054878875, 1742029409, 3551507662, 3578979130, 701880556, 2976987638, 2150760767, 3258246666
    .word 2511323445, 1080398866, 3323952140, 2744095911, 2748069355, 1511855335, 1893015814, 404599981
    .word 4140863665, 3976500179, 3728337258, 556460726, 2461041443, 3320406247, 87135717, 82300174
    .word 1451337999, 3216955540, 435672122, 839243673, 522102232, 3897957141, 2686126965, 3579401033
    .word 2918285805, 1488526002, 512133807, 4031936386, 1694042891, 3046777397, 3808062793, 912856486
    .word 4169842583, 1838989388, 294543855, 1984207196, 2898260082, 1535675807, 2723460007, 382753691
    .word 2526117243, 656432471, 1836166781, 1656299302, 3636765739, 689457121, 1774889465, 2261802741
    .word 2479527693, 963537315, 4036732202, 3386527308, 903996910, 2695920089, 3808390843, 595523938
    .word 4120779398, 2130060116, 3340119346, 2420831290, 1501348778, 930999526, 394046527, 2820017951
    .word 3114358215, 2937361998, 1280287374, 3922029402, 49316933, 3101679634, 2551334355, 2079429431
    .word 2707302437, 900476594, 4086695417, 1001341707, 408028765, 1000415804, 3330249750, 2304143469
    .word 4235369111, 2369795696, 3191968429, 73849609, 933358518, 496209876, 3970241163, 1806830445
    .word 1132793189, 3647671507, 13948642, 1967472037, 1806652275, 4186332277, 3480707180, 278500862
    .word 4158677275, 3126601872, 1939474377, 404991369, 3312628930, 774140251, 1313914402, 4289821986
    .word 2854244647, 147116702, 3078124466, 3997355154, 317230000, 1319529906, 2682580014, 3400101866
    .word 2513566187, 233327102, 1199826788, 3332296399, 1338143072, 3855094302, 507473521, 3711307055
    .word 2674681424, 2112961379, 3968076165, 1446747887, 717306487, 3579331181, 794544345, 1697329299
    .word 983204802, 2248342948, 3733574022, 3206496088, 1174138474, 2064229085, 1444040212, 2923299033
    .word 1987550854, 3945917436, 3649692920, 2464102077, 851382074, 3671524045, 207163555, 996930204
    .word 3428296908, 2586097163, 693315120, 3531897157, 2446358880, 3037794237, 1406073805, 2617259106
    .word 2842248043, 2155046462, 3878990219, 3137702215, 1324517757, 3840118182, 770057724, 2903551247
    .word 2969644825, 2041438019, 1701602682, 2279476250, 2707203504, 2681405257, 526405897, 4127334448
    .word 68181316, 868386692, 3394569071, 2112122088, 820595094, 378296053, 704713156, 2457637685
    .word 394746375, 2867690888, 1392657679, 2343636864, 276939522, 2630673293, 628221867, 1217138770
    .word 3776701349, 1760889238, 3468855796, 1045498999, 1196798913, 1982310719, 2964239728, 1364745750
    .word 2191600429, 84344700, 3060710746, 809567540, 899950976, 3962102707, 3811575999, 1293967961
    .word 1638482136, 803777979, 763944485, 3424974698, 3067825565, 3660014066, 728822967, 3943372623
    .word 2586762151, 3691860120, 3958694150, 2744338312, 1333067235, 2097019358, 3462035034, 1079266110
    .word 1973186312, 2710287447, 2633709365, 2796357766, 3219145382, 877575932, 767389633, 317056047
    .word 3585033169, 1655873464, 2438806719, 3477721380, 3164867190, 254436791, 134807715, 3675635673
    .word 4243965722, 2565562121, 1974031056, 2700106658, 309709021, 2358369094, 3230487132, 86357884
    .word 3781009091, 3312307136, 3332478652, 4160483993, 1881178561, 2771794807, 3621387398, 1522649063
    .word 623360302, 1942685118, 1710709441, 2121144230, 694383119, 202435342, 3975097300, 2453163669
    .word 1181266887, 3279827484, 80563660, 221644628, 1729832242, 3557280729, 1372312959, 3253048133
    .word 1983665377, 1425046552, 2842107750, 761523468, 4233588535, 3824988692, 3426503301, 2745837739
    .word 853544192, 1732392867, 1790782917, 3281690647, 994398642, 3775629943, 629859210, 3998026861
    .word 2515814258, 3929660244, 1578390584, 884418433, 3287676660, 4228245122, 3890878603, 1662263820
    .word 1121349736, 1313403125, 3594671701, 1307345035, 1122605542, 1575698509, 3153270735, 2808429641
    .word 4092646227, 96987832, 696564977, 1165925027, 927213534, 1647615805, 2638225836, 795093622
    .word 4185859868, 3828565882, 4018223269, 1631142920, 3406989437, 2928189298, 1025285454, 1414654335
    .word 1873547748, 320579546, 1854101480, 1484268541, 1907653805, 3698520217, 3651925704, 1128477854
    .word 202476875, 4098943399, 834619297, 1839535690, 999056979, 2031000169, 3293648119, 1507080765
    .word 2616091472, 2916748021, 3682959185, 2724513284, 3454650611, 3295014965, 1477750374, 814498422
    .word 4074853854, 1243226855, 4162912922, 1794284447, 1547332015, 745304503, 1507743676, 1130041826
    .word 3610652684, 2405469466, 3332970224, 673887542, 1342460325, 1751864581, 2810814367, 1946697515
    .word 1456376610, 2461072539, 3285777522, 3709798822, 269782338, 4000518780, 866289900, 22706324
    .word 525836152, 90116002, 2774528264, 878615512, 980331572, 1836163546, 3968867873, 1585745905
    .word 2210321839, 3567586452, 946697420, 1868272663, 1820342873, 1920586772, 3035206999, 123016509
    .word 2873984437, 2753634982, 2480966840, 2574963610, 2264204983, 1805200650, 1138083958, 1403511630
    .word 2304173619, 2192328099, 1175318033, 3600812362, 2228983762, 3083949317, 4092505349, 1759202807
    .word 1569874809, 4147656091, 1101300369, 1613497289, 3959778222, 856298180, 43879724, 3214414741
.bss
.balign 64
dump: .space 512

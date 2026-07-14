.text
.globl _start
_start:
    addi sp, sp, -16
    la a0, pf32+312
    call fill
    li a1, 4294967295
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 672(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfrdiv.vf v27, v21, fa0
    call check
    la a0, pf64+448
    call fill
    li a1, 2147483648
    li t1, 4
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 248(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfabs.v v16, v24
    call check
    la a0, pf32+440
    call fill
    li a1, 2577189847
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 600(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfabs.v v16, v4
    call check
    la a0, pf32+264
    call fill
    li a1, 2587087161
    li t1, 5
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 952(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vmfeq.vf v15, v17, fa0, v0.t
    call check
    la a0, pf64+24
    call fill
    li a1, 2147483648
    li t1, 1
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 136(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfdiv.vv v2, v7, v23, v0.t
    call check
    la a0, pf32+312
    call fill
    li a1, 4294967295
    li t1, 6
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 648(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfnmadd.vv v8, v26, v18, v0.t
    call check
    la a0, pf32+64
    call fill
    li a1, 3361485755
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 64(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vmfeq.vv v19, v29, v12
    call check
    la a0, pf32+360
    call fill
    li a1, 42
    li t1, 8
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 40(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmadd.vf v28, fa0, v30, v0.t
    call check
    la a0, pf64+64
    call fill
    li a1, 53
    li t1, 7
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 720(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfneg.v v16, v8
    call check
    la a0, pf32+328
    call fill
    li a1, 13
    li t1, 15
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 872(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfredmax.vs v19, v0, v15
    call check
    la a0, pf32+824
    call fill
    li a1, 1
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 800(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vmfgt.vf v16, v24, fa0, v0.t
    call check
    la a0, pf32+16
    call fill
    li a1, 1
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 280(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfcvt.rtz.xu.f.v v4, v3
    call check
    la a0, pf32+1008
    call fill
    li a1, 2147483648
    li t1, 5
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 960(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwsub.wv v4, v11, v25
    call check
    la a0, pf32+112
    call fill
    li a1, 0
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 752(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfcvt.f.xu.v v16, v0
    call check
    la a0, pf32+952
    call fill
    li a1, 1
    li t1, 17
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 1000(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfrec7.v v16, v16, v0.t
    call check
    la a0, pf32+984
    call fill
    li a1, 1681069598
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 200(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfredmax.vs v12, v8, v4
    call check
    la a0, pf64+472
    call fill
    li a1, 1
    li t1, 0
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 256(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vmfge.vf v6, v26, fa0
    call check
    la a0, pf64+856
    call fill
    li a1, 2147483647
    li t1, 5
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 872(a3)
    flw fa0, 0(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vmfle.vv v15, v16, v24
    call check
    la a0, pf32+80
    call fill
    li a1, 2147483647
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 304(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfcvt.f.x.v v30, v21
    call check
    la a0, pf64+1000
    call fill
    li a1, 2651510050
    li t1, 5
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 960(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfmsub.vf v28, fa0, v0
    call check
    la a0, pf32+328
    call fill
    li a1, 1
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 56(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfneg.v v28, v12
    call check
    la a0, pf32+808
    call fill
    li a1, 1746563885
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 128(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwmacc.vv v12, v3, v25
    call check
    la a0, pf32+32
    call fill
    li a1, 2147483647
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 72(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfnmacc.vv v23, v28, v1
    call check
    la a0, pf64+440
    call fill
    li a1, 855567952
    li t1, 1
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 616(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfnmsub.vf v16, fa0, v12
    call check
    la a0, pf32+552
    call fill
    li a1, 63
    li t1, 4
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 688(a3)
    fld fa0, 8(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfnmadd.vv v6, v16, v18
    call check
    la a0, pf32+384
    call fill
    li a1, 0
    li t1, 2
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 648(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfcvt.f.xu.v v4, v18
    call check
    la a0, pf64+72
    call fill
    li a1, 1853960906
    li t1, 8
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 736(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vmflt.vf v22, v12, fa0
    call check
    la a0, pf64+40
    call fill
    li a1, 2147483647
    li t1, 16
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 624(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfnmacc.vf v16, fa0, v8, v0.t
    call check
    la a0, pf64+96
    call fill
    li a1, 5
    li t1, 11
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 616(a3)
    flw fa0, 0(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfsub.vf v20, v28, fa0
    call check
    la a0, pf32+656
    call fill
    li a1, 1088726370
    li t1, 15
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 120(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfadd.vv v24, v16, v8
    call check
    la a0, pf32+504
    call fill
    li a1, 2034967184
    li t1, 5
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 968(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwnmacc.vv v9, v8, v3
    call check
    la a0, pf32+304
    call fill
    li a1, 1669314330
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 680(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vmfle.vf v3, v22, fa0, v0.t
    call check
    la a0, pf32+160
    call fill
    li a1, 2576613247
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 184(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmacc.vf v5, fa0, v5
    call check
    la a0, pf32+272
    call fill
    li a1, 43
    li t1, 4
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 192(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwmsac.vf v8, fa0, v0, v0.t
    call check
    la a0, pf64+376
    call fill
    li a1, 2876946252
    li t1, 3
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 912(a3)
    csrwi frm, 3
    csrwi fflags, 0
    la a0, pf32+944
    call fill
    li a1, 3184179436
    li t1, 2
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 744(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfnmadd.vf v14, fa0, v11
    call check
    la a0, pf32+352
    call fill
    li a1, 1
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 272(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfredmax.vs v4, v25, v4, v0.t
    call check
    la a0, pf64+224
    call fill
    li a1, 0
    li t1, 3
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 192(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwnmsac.vf v16, fa0, v12, v0.t
    call check
    la a0, pf64+120
    call fill
    li a1, 1458125371
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 368(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfncvt.f.x.w v14, v28
    call check
    la a0, pf32+224
    call fill
    li a1, 53
    li t1, 0
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 128(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfmul.vv v2, v12, v14, v0.t
    call check
    la a0, pf64+464
    call fill
    li a1, 19
    li t1, 11
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 424(a3)
    flw fa0, 0(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmul.vv v8, v16, v8, v0.t
    call check
    la a0, pf32+824
    call fill
    li a1, 1
    li t1, 0
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 152(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwsub.wf v8, v8, fa0
    call check
    la a0, pf32+96
    call fill
    li a1, 1
    li t1, 0
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 648(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwnmsac.vv v16, v6, v24
    call check
    la a0, pf64+456
    call fill
    li a1, 45
    li t1, 4
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 1008(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwredosum.vs v20, v12, v24
    call check
    la a0, pf64+448
    call fill
    li a1, 0
    li t1, 16
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 440(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmsub.vf v8, fa0, v16, v0.t
    call check
    la a0, pf64+184
    call fill
    li a1, 798090466
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 952(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwsub.vv v14, v10, v27
    call check
    la a0, pf64+600
    call fill
    li a1, 4294967295
    li t1, 1
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 360(a3)
    flw fa0, 0(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfdiv.vf v4, v4, fa0, v0.t
    call check
    la a0, pf32+968
    call fill
    li a1, 0
    li t1, 6
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 200(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmsac.vf v0, fa0, v8
    call check
    la a0, pf32+496
    call fill
    li a1, 0
    li t1, 8
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 760(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwmacc.vv v4, v2, v20
    call check
    la a0, pf32+272
    call fill
    li a1, 114176291
    li t1, 13
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 88(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfadd.vv v28, v28, v24
    call check
    la a0, pf64+208
    call fill
    li a1, 2051809681
    li t1, 0
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 256(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwcvt.rtz.x.f.v v17, v29
    call check
    la a0, pf64+504
    call fill
    li a1, 2147483648
    li t1, 16
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 968(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfmul.vf v24, v24, fa0
    call check
    la a0, pf32+352
    call fill
    li a1, 4294967295
    li t1, 28
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 760(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vmfne.vf v22, v0, fa0
    call check
    la a0, pf64+304
    call fill
    li a1, 1506633397
    li t1, 4
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 496(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfredmin.vs v14, v30, v6, v0.t
    call check
    la a0, pf64+320
    call fill
    li a1, 2147483647
    li t1, 1
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 432(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vmfle.vv v24, v26, v28, v0.t
    call check
    la a0, pf64+992
    call fill
    li a1, 2147483648
    li t1, 8
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 344(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfcvt.rtz.xu.f.v v4, v16
    call check
    la a0, pf32+480
    call fill
    li a1, 38
    li t1, 1
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 808(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfmul.vv v1, v15, v22
    call check
    la a0, pf64+424
    call fill
    li a1, 3105362305
    li t1, 4
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 120(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfnmsac.vf v4, fa0, v14, v0.t
    call check
    la a0, pf32+80
    call fill
    li a1, 2147483647
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 320(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfsgnjx.vv v6, v15, v3
    call check
    la a0, pf64+112
    call fill
    li a1, 0
    li t1, 0
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 592(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfmv.v.f v30, fa0
    call check
    la a0, pf32+64
    call fill
    li a1, 1
    li t1, 3
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 584(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmsac.vf v27, fa0, v14
    call check
    la a0, pf64+960
    call fill
    li a1, 9
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 832(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwmul.vf v16, v28, fa0
    call check
    la a0, pf32+432
    call fill
    li a1, 433106489
    li t1, 5
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 16(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfcvt.f.x.v v28, v8
    call check
    la a0, pf32+832
    call fill
    li a1, 2114976565
    li t1, 7
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 80(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwcvt.x.f.v v12, v26
    call check
    la a0, pf64+344
    call fill
    li a1, 4294967295
    li t1, 2
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 40(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfmax.vv v11, v15, v15, v0.t
    call check
    la a0, pf64+776
    call fill
    li a1, 1
    li t1, 16
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 392(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfcvt.f.x.v v16, v24
    call check
    la a0, pf32+176
    call fill
    li a1, 4142049473
    li t1, 32
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 456(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vmfle.vv v26, v8, v16, v0.t
    call check
    la a0, pf32+296
    call fill
    li a1, 1357073007
    li t1, 3
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 552(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfrec7.v v12, v0
    call check
    la a0, pf64+152
    call fill
    li a1, 0
    li t1, 4
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 608(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfwmacc.vv v4, v12, v16
    call check
    la a0, pf64+88
    call fill
    li a1, 1700683028
    li t1, 1
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 664(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vmfgt.vf v15, v29, fa0
    call check
    la a0, pf32+120
    call fill
    li a1, 58
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 344(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfcvt.rtz.x.f.v v28, v20, v0.t
    call check
    la a0, pf64+496
    call fill
    li a1, 657008177
    li t1, 5
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 32(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfmerge.vfm v20, v29, fa0, v0
    call check
    la a0, pf32+688
    call fill
    li a1, 61
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 696(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vmfgt.vf v31, v2, fa0
    call check
    la a0, pf32+256
    call fill
    li a1, 1208157287
    li t1, 7
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 616(a3)
    fld fa0, 8(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfncvt.xu.f.w v30, v24, v0.t
    call check
    la a0, pf64+0
    call fill
    li a1, 23
    li t1, 0
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 472(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfnmsac.vv v30, v6, v24
    call check
    la a0, pf32+944
    call fill
    li a1, 1
    li t1, 15
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 488(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfdiv.vf v16, v24, fa0
    call check
    la a0, pf64+8
    call fill
    li a1, 945328870
    li t1, 7
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 848(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwredosum.vs v19, v0, v14
    call check
    la a0, pf64+456
    call fill
    li a1, 0
    li t1, 4
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 336(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmv.s.f v26, fa0
    call check
    la a0, pf64+664
    call fill
    li a1, 0
    li t1, 8
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 280(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfmadd.vv v12, v20, v24
    call check
    la a0, pf64+152
    call fill
    li a1, 1
    li t1, 0
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 392(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmadd.vf v11, fa0, v3, v0.t
    call check
    la a0, pf64+368
    call fill
    li a1, 63
    li t1, 0
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 240(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfrdiv.vf v24, v14, fa0, v0.t
    call check
    la a0, pf64+72
    call fill
    li a1, 4294967295
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 1016(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwcvt.f.f.v v8, v12
    call check
    la a0, pf32+392
    call fill
    li a1, 3027266796
    li t1, 2
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 208(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vmfne.vv v25, v16, v8
    call check
    la a0, pf32+456
    call fill
    li a1, 62
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 928(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfrec7.v v11, v15
    call check
    la a0, pf32+568
    call fill
    li a1, 1519083753
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 344(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwnmacc.vv v24, v27, v25
    call check
    la a0, pf32+944
    call fill
    li a1, 2147483647
    li t1, 7
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 600(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfnmadd.vf v20, fa0, v12
    call check
    la a0, pf64+312
    call fill
    li a1, 617784557
    li t1, 2
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 456(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfadd.vv v23, v24, v30
    call check
    la a0, pf32+384
    call fill
    li a1, 2147483648
    li t1, 32
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 376(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfnmacc.vf v24, fa0, v0, v0.t
    call check
    la a0, pf32+560
    call fill
    li a1, 2147483647
    li t1, 19
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 512(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfnmadd.vv v16, v16, v12, v0.t
    call check
    la a0, pf64+888
    call fill
    li a1, 1582024176
    li t1, 2
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 960(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vmfeq.vv v3, v4, v16
    call check
    la a0, pf32+120
    call fill
    li a1, 1432963870
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 896(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfnmsac.vf v18, fa0, v30, v0.t
    call check
    la a0, pf64+128
    call fill
    li a1, 0
    li t1, 2
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 792(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfnmsac.vv v19, v14, v10, v0.t
    call check
    la a0, pf64+424
    call fill
    li a1, 4294967295
    li t1, 3
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 368(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfncvt.f.f.w v8, v4
    call check
    la a0, pf64+8
    call fill
    li a1, 0
    li t1, 4
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 712(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfredusum.vs v7, v24, v7
    call check
    la a0, pf32+368
    call fill
    li a1, 2147483648
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 416(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfadd.vf v24, v28, fa0, v0.t
    call check
    la a0, pf32+880
    call fill
    li a1, 1787718913
    li t1, 0
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 736(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfdiv.vf v12, v0, fa0, v0.t
    call check
    la a0, pf32+216
    call fill
    li a1, 63
    li t1, 19
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 400(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfadd.vv v0, v20, v16
    call check
    la a0, pf64+312
    call fill
    li a1, 4294967295
    li t1, 8
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 192(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfslide1up.vf v8, v16, fa0, v0.t
    call check
    la a0, pf32+328
    call fill
    li a1, 4294967295
    li t1, 8
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 1000(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfsgnjn.vv v20, v6, v10, v0.t
    call check
    la a0, pf32+240
    call fill
    li a1, 2147483648
    li t1, 0
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 416(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfabs.v v6, v4, v0.t
    call check
    la a0, pf32+240
    call fill
    li a1, 2147483648
    li t1, 27
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 608(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vmfle.vv v5, v8, v16, v0.t
    call check
    la a0, pf32+328
    call fill
    li a1, 3962163824
    li t1, 30
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 656(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfmadd.vf v8, fa0, v8
    call check
    la a0, pf64+0
    call fill
    li a1, 2147483648
    li t1, 4
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 968(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfslide1up.vf v0, v16, fa0
    call check
    la a0, pf32+880
    call fill
    li a1, 3021756626
    li t1, 5
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 176(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfwnmsac.vv v14, v15, v12, v0.t
    call check
    la a0, pf32+784
    call fill
    li a1, 2047648488
    li t1, 1
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 8(a3)
    csrwi frm, 3
    csrwi fflags, 0
    la a0, pf64+224
    call fill
    li a1, 2481038625
    li t1, 0
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 48(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmsub.vf v28, fa0, v4, v0.t
    call check
    la a0, pf32+336
    call fill
    li a1, 2147483648
    li t1, 32
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 624(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmul.vv v16, v16, v24
    call check
    la a0, pf64+720
    call fill
    li a1, 2147483647
    li t1, 2
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 584(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfnmacc.vf v2, fa0, v13, v0.t
    call check
    la a0, pf32+328
    call fill
    li a1, 2184959044
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 200(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwmacc.vf v9, fa0, v14, v0.t
    call check
    la a0, pf32+800
    call fill
    li a1, 0
    li t1, 7
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 512(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfcvt.rtz.xu.f.v v12, v0
    call check
    la a0, pf64+0
    call fill
    li a1, 2147483648
    li t1, 4
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 88(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmax.vv v14, v8, v4, v0.t
    call check
    la a0, pf64+680
    call fill
    li a1, 746210611
    li t1, 12
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 104(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwadd.wv v16, v8, v0, v0.t
    call check
    la a0, pf64+824
    call fill
    li a1, 2147483648
    li t1, 2
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 72(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfmv.s.f v31, fa0
    call check
    la a0, pf64+272
    call fill
    li a1, 3887784848
    li t1, 8
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 704(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmax.vf v16, v24, fa0, v0.t
    call check
    la a0, pf64+384
    call fill
    li a1, 3573078061
    li t1, 0
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 0(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vmflt.vf v2, v28, fa0
    call check
    la a0, pf32+216
    call fill
    li a1, 52
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 752(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwmacc.vv v22, v19, v2, v0.t
    call check
    la a0, pf64+432
    call fill
    li a1, 2147483648
    li t1, 5
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 760(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwmsac.vv v13, v21, v28
    call check
    la a0, pf64+232
    call fill
    li a1, 2147483647
    li t1, 7
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 560(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vmfle.vf v10, v28, fa0, v0.t
    call check
    la a0, pf64+952
    call fill
    li a1, 2333301975
    li t1, 2
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 696(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfsgnj.vv v24, v12, v16
    call check
    la a0, pf32+360
    call fill
    li a1, 2147483648
    li t1, 0
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 152(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfsub.vf v12, v15, fa0
    call check
    la a0, pf64+104
    call fill
    li a1, 2147483647
    li t1, 4
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 544(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfncvt.f.f.w v4, v28, v0.t
    call check
    la a0, pf32+944
    call fill
    li a1, 31
    li t1, 32
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 904(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfmul.vv v24, v24, v16
    call check
    la a0, pf64+336
    call fill
    li a1, 2767452167
    li t1, 19
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 168(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfncvt.f.x.w v28, v16
    call check
    la a0, pf64+384
    call fill
    li a1, 859651581
    li t1, 0
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 16(a3)
    fld fa0, 8(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwadd.vf v26, v1, fa0, v0.t
    call check
    la a0, pf32+368
    call fill
    li a1, 3024476817
    li t1, 32
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 720(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfredosum.vs v9, v16, v21
    call check
    la a0, pf32+656
    call fill
    li a1, 2147483648
    li t1, 11
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 352(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfcvt.f.xu.v v4, v12
    call check
    la a0, pf64+464
    call fill
    li a1, 2147483648
    li t1, 1
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 32(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfncvt.f.x.w v17, v2, v0.t
    call check
    la a0, pf32+272
    call fill
    li a1, 2935232451
    li t1, 4
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 432(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfnmadd.vv v4, v8, v4
    call check
    la a0, pf64+696
    call fill
    li a1, 2216117347
    li t1, 5
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 120(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwcvt.f.x.v v24, v16, v0.t
    call check
    la a0, pf32+192
    call fill
    li a1, 2147483648
    li t1, 13
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 152(a3)
    fld fa0, 8(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfmul.vf v20, v4, fa0, v0.t
    call check
    la a0, pf32+184
    call fill
    li a1, 47
    li t1, 4
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 224(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfabs.v v16, v24, v0.t
    call check
    la a0, pf64+536
    call fill
    li a1, 4237397093
    li t1, 3
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 776(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfmax.vv v12, v12, v26, v0.t
    call check
    la a0, pf32+624
    call fill
    li a1, 1266109423
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 1008(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfdiv.vf v9, v27, fa0
    call check
    la a0, pf64+64
    call fill
    li a1, 41
    li t1, 2
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 408(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmv.f.s fa0, v5
    addi a4, sp, 0
    fsd fa0, 0(a4)
    lw a1, 0(a4)
    lw a4, 4(a4)
    xor a1, a1, a4
    call check
    la a0, pf64+216
    call fill
    li a1, 0
    li t1, 4
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 704(a3)
    flw fa0, 0(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vmfle.vv v9, v16, v28, v0.t
    call check
    la a0, pf64+312
    call fill
    li a1, 1173088212
    li t1, 3
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 104(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfsgnj.vf v28, v14, fa0
    call check
    la a0, pf64+400
    call fill
    li a1, 1172564497
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 40(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfwmsac.vf v10, fa0, v6
    call check
    la a0, pf64+448
    call fill
    li a1, 2147483647
    li t1, 1
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 1008(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfcvt.x.f.v v8, v28, v0.t
    call check
    la a0, pf64+200
    call fill
    li a1, 2905697283
    li t1, 2
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 768(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vmflt.vv v28, v4, v20
    call check
    la a0, pf64+808
    call fill
    li a1, 0
    li t1, 8
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 80(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfwsub.wf v24, v8, fa0, v0.t
    call check
    la a0, pf32+280
    call fill
    li a1, 35
    li t1, 19
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 912(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vmflt.vv v31, v4, v4
    call check
    la a0, pf64+840
    call fill
    li a1, 3516258700
    li t1, 0
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 304(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfcvt.xu.f.v v18, v20
    call check
    la a0, pf64+128
    call fill
    li a1, 59
    li t1, 8
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 336(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfcvt.rtz.x.f.v v24, v12, v0.t
    call check
    la a0, pf64+648
    call fill
    li a1, 1618784205
    li t1, 3
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 776(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfmadd.vf v28, fa0, v20, v0.t
    call check
    la a0, pf64+632
    call fill
    li a1, 3865557074
    li t1, 1
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 920(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwmsac.vf v10, fa0, v9
    call check
    la a0, pf64+104
    call fill
    li a1, 3442076609
    li t1, 4
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 496(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfredmin.vs v17, v14, v4
    call check
    la a0, pf64+776
    call fill
    li a1, 2147483648
    li t1, 4
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 704(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vmfle.vv v11, v4, v6
    call check
    la a0, pf64+520
    call fill
    li a1, 3316273828
    li t1, 11
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 728(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfredusum.vs v8, v8, v14
    call check
    la a0, pf64+264
    call fill
    li a1, 575964620
    li t1, 0
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 104(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfneg.v v16, v8
    call check
    la a0, pf32+216
    call fill
    li a1, 0
    li t1, 9
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 968(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwmul.vv v8, v20, v4
    call check
    la a0, pf32+816
    call fill
    li a1, 0
    li t1, 2
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 944(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfrec7.v v18, v16, v0.t
    call check
    la a0, pf64+48
    call fill
    li a1, 2147483648
    li t1, 4
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 944(a3)
    flw fa0, 0(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfslide1down.vf v4, v10, fa0
    call check
    la a0, pf64+440
    call fill
    li a1, 2147483647
    li t1, 8
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 720(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vmfle.vv v16, v4, v4
    call check
    la a0, pf64+168
    call fill
    li a1, 2147483647
    li t1, 8
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 224(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmsac.vv v8, v8, v0
    call check
    la a0, pf64+672
    call fill
    li a1, 1
    li t1, 8
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 864(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfnmacc.vf v4, fa0, v28
    call check
    la a0, pf32+528
    call fill
    li a1, 3466048240
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 432(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfcvt.x.f.v v0, v4
    call check
    la a0, pf32+872
    call fill
    li a1, 3517842451
    li t1, 0
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 960(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfslide1down.vf v11, v28, fa0, v0.t
    call check
    la a0, pf64+264
    call fill
    li a1, 0
    li t1, 5
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 88(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfcvt.f.xu.v v10, v27, v0.t
    call check
    la a0, pf32+696
    call fill
    li a1, 1462076829
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 104(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmacc.vv v23, v4, v2
    call check
    la a0, pf64+216
    call fill
    li a1, 4294967295
    li t1, 4
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 272(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfdiv.vf v24, v12, fa0
    call check
    la a0, pf64+280
    call fill
    li a1, 0
    li t1, 0
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 296(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfnmsac.vv v8, v0, v0, v0.t
    call check
    la a0, pf32+264
    call fill
    li a1, 2885621152
    li t1, 1
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 552(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfrsqrt7.v v7, v25, v0.t
    call check
    la a0, pf32+1000
    call fill
    li a1, 41
    li t1, 35
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 72(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfsqrt.v v24, v16
    call check
    la a0, pf32+936
    call fill
    li a1, 0
    li t1, 0
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 32(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vmfge.vf v19, v14, fa0, v0.t
    call check
    la a0, pf64+864
    call fill
    li a1, 2147483648
    li t1, 0
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 664(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vmfne.vf v4, v20, fa0
    call check
    la a0, pf64+424
    call fill
    li a1, 3580384606
    li t1, 1
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 856(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfrsub.vf v21, v8, fa0, v0.t
    call check
    la a0, pf32+472
    call fill
    li a1, 1
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 64(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmsub.vv v28, v24, v8, v0.t
    call check
    la a0, pf32+520
    call fill
    li a1, 3529129723
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 544(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmax.vf v0, v24, fa0
    call check
    la a0, pf64+224
    call fill
    li a1, 2340999713
    li t1, 11
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 304(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfneg.v v16, v12
    call check
    la a0, pf64+392
    call fill
    li a1, 318915228
    li t1, 5
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 776(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwcvt.x.f.v v16, v10
    call check
    la a0, pf32+240
    call fill
    li a1, 1422961611
    li t1, 7
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 624(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwmsac.vf v0, fa0, v12
    call check
    la a0, pf64+432
    call fill
    li a1, 2147483647
    li t1, 2
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 368(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfredmin.vs v4, v11, v4
    call check
    la a0, pf32+488
    call fill
    li a1, 2147483648
    li t1, 0
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 664(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfmul.vv v30, v0, v6
    call check
    la a0, pf64+648
    call fill
    li a1, 1
    li t1, 16
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 120(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfneg.v v8, v8
    call check
    la a0, pf32+248
    call fill
    li a1, 1
    li t1, 32
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 672(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfcvt.xu.f.v v24, v0
    call check
    la a0, pf64+440
    call fill
    li a1, 3871744866
    li t1, 7
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 544(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfredmax.vs v7, v4, v30
    call check
    la a0, pf32+416
    call fill
    li a1, 1
    li t1, 0
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 720(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfnmacc.vv v10, v31, v8
    call check
    la a0, pf32+88
    call fill
    li a1, 444945392
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 480(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfabs.v v10, v11
    call check
    la a0, pf32+56
    call fill
    li a1, 1666513401
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 40(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfnmacc.vv v16, v24, v0
    call check
    la a0, pf32+784
    call fill
    li a1, 2927601608
    li t1, 0
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 568(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfnmacc.vv v4, v8, v20, v0.t
    call check
    la a0, pf32+160
    call fill
    li a1, 2915582304
    li t1, 19
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 984(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmax.vf v20, v0, fa0
    call check
    la a0, pf32+168
    call fill
    li a1, 1648466114
    li t1, 21
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 72(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmv.s.f v16, fa0
    call check
    la a0, pf32+96
    call fill
    li a1, 2147483647
    li t1, 2
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 192(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfnmsub.vv v15, v31, v16
    call check
    la a0, pf32+0
    call fill
    li a1, 4294967295
    li t1, 32
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 120(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfnmacc.vv v0, v8, v8
    call check
    la a0, pf64+136
    call fill
    li a1, 1326516416
    li t1, 5
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 576(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfdiv.vf v2, v29, fa0
    call check
    la a0, pf64+320
    call fill
    li a1, 1544601091
    li t1, 7
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 96(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfcvt.rtz.xu.f.v v22, v14
    call check
    la a0, pf32+64
    call fill
    li a1, 3235574631
    li t1, 5
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 536(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfcvt.rtz.x.f.v v24, v4
    call check
    la a0, pf32+696
    call fill
    li a1, 1
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 392(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfmadd.vv v0, v8, v12
    call check
    la a0, pf32+1008
    call fill
    li a1, 4294967295
    li t1, 8
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 808(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfncvt.f.x.w v10, v12
    call check
    la a0, pf32+904
    call fill
    li a1, 2147483648
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 424(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfnmsac.vf v16, fa0, v25
    call check
    la a0, pf32+232
    call fill
    li a1, 1
    li t1, 35
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 32(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfmv.f.s fa0, v8
    addi a4, sp, 0
    fmv.x.w a1, fa0
    call check
    la a0, pf64+32
    call fill
    li a1, 1
    li t1, 6
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 40(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfnmadd.vf v16, fa0, v0, v0.t
    call check
    la a0, pf32+952
    call fill
    li a1, 2147483648
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 272(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfslide1down.vf v12, v24, fa0, v0.t
    call check
    la a0, pf64+112
    call fill
    li a1, 57
    li t1, 13
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 728(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfcvt.rtz.x.f.v v0, v16
    call check
    la a0, pf64+312
    call fill
    li a1, 15
    li t1, 2
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 784(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfnmacc.vf v10, fa0, v6, v0.t
    call check
    la a0, pf32+336
    call fill
    li a1, 1315031807
    li t1, 6
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 880(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfnmsub.vv v20, v6, v8
    call check
    la a0, pf32+128
    call fill
    li a1, 2147483648
    li t1, 32
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 504(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfredmax.vs v19, v0, v21
    call check
    la a0, pf32+856
    call fill
    li a1, 1
    li t1, 9
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 552(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfcvt.rtz.xu.f.v v8, v8, v0.t
    call check
    la a0, pf32+176
    call fill
    li a1, 0
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 656(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwredosum.vs v27, v4, v31
    call check
    la a0, pf64+360
    call fill
    li a1, 0
    li t1, 2
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 440(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfcvt.rtz.x.f.v v27, v4, v0.t
    call check
    la a0, pf64+96
    call fill
    li a1, 0
    li t1, 2
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 488(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmax.vf v23, v29, fa0
    call check
    la a0, pf64+216
    call fill
    li a1, 46
    li t1, 2
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 56(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfnmsub.vv v22, v28, v6
    call check
    la a0, pf32+528
    call fill
    li a1, 54
    li t1, 15
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 624(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfabs.v v0, v16
    call check
    la a0, pf64+632
    call fill
    li a1, 2147483648
    li t1, 12
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 240(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmsac.vv v24, v24, v24
    call check
    la a0, pf64+240
    call fill
    li a1, 3244904404
    li t1, 4
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 528(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmax.vf v12, v10, fa0
    call check
    la a0, pf64+16
    call fill
    li a1, 2147483648
    li t1, 7
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 248(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfredusum.vs v5, v0, v30
    call check
    la a0, pf32+48
    call fill
    li a1, 3942901261
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 432(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vmfle.vv v22, v0, v4, v0.t
    call check
    la a0, pf32+328
    call fill
    li a1, 1619097387
    li t1, 8
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 120(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmax.vf v12, v24, fa0, v0.t
    call check
    la a0, pf32+416
    call fill
    li a1, 3137633134
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 624(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfmadd.vf v3, fa0, v11
    call check
    la a0, pf32+392
    call fill
    li a1, 2057368641
    li t1, 16
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 808(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfrec7.v v20, v16, v0.t
    call check
    la a0, pf32+56
    call fill
    li a1, 1435518419
    li t1, 0
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 584(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwadd.wv v10, v5, v4, v0.t
    call check
    la a0, pf64+184
    call fill
    li a1, 0
    li t1, 4
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 664(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfmul.vf v28, v4, fa0, v0.t
    call check
    la a0, pf32+496
    call fill
    li a1, 1069211225
    li t1, 3
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 896(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vmfne.vf v20, v22, fa0, v0.t
    call check
    la a0, pf32+40
    call fill
    li a1, 2147483647
    li t1, 15
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 384(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfredmax.vs v22, v0, v12
    call check
    la a0, pf32+360
    call fill
    li a1, 2292209927
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 288(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfnmacc.vv v10, v28, v9, v0.t
    call check
    la a0, pf32+48
    call fill
    li a1, 2147483647
    li t1, 5
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 992(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfncvt.f.f.w v20, v16, v0.t
    call check
    la a0, pf32+88
    call fill
    li a1, 4
    li t1, 3
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 528(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfsgnjx.vv v11, v13, v27, v0.t
    call check
    la a0, pf64+944
    call fill
    li a1, 0
    li t1, 4
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 0(a3)
    flw fa0, 0(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfsgnj.vv v22, v6, v2
    call check
    la a0, pf64+936
    call fill
    li a1, 2356763380
    li t1, 5
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 992(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfcvt.f.xu.v v24, v20
    call check
    la a0, pf32+48
    call fill
    li a1, 4294967295
    li t1, 1
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 312(a3)
    fld fa0, 8(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfabs.v v25, v22, v0.t
    call check
    la a0, pf64+328
    call fill
    li a1, 3557789009
    li t1, 0
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 624(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfncvt.f.x.w v7, v16
    call check
    la a0, pf64+432
    call fill
    li a1, 1728730175
    li t1, 0
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 648(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfsub.vv v24, v8, v24, v0.t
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
    csrr s7, fflags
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

pf32:
    .word 2139095040, 2163250446, 4290772994, 2147483648, 1089475394, 3228033837, 1112539136, 9515683
    .word 2143289354, 3271996976, 1098870888, 2149918905, 2152324992, 2982291461, 2143289351, 1104977805
    .word 613597314, 3198415943, 3228565504, 962125712, 613081294, 2142500913, 1097859072, 3531617344
    .word 0, 3256763177, 3279502557, 5006713, 0, 1047001273, 0, 2140617287
    .word 16175844, 1041355129, 9920368, 2148831996, 2139095040, 2143289347, 4286578688, 2476789255
    .word 2138943113, 3278776328, 2143289344, 4290772996, 4290773005, 2142646497, 3238714783, 1113587712
    .word 3713071965, 4280841156, 2135336051, 2148680141, 3694649935, 7411770, 0, 1047259280
    .word 2196958455, 3207539989, 1124795002, 2138232826, 2139095040, 2136848213, 3220917397, 1105383506
    .word 2163206869, 6484885, 2156305301, 2139095040, 3264448293, 2152810351, 6369973, 1119261112
    .word 2151374930, 4286578688, 2112483846, 1099639016, 1963591605, 3265784402, 1073648556, 3538642729
    .word 535287936, 1957075083, 0, 2147483648, 22954, 1033147755, 4287358565, 2139095040
    .word 4285713916, 2143289351, 412161715, 0, 2147483648, 3235758171, 2956990294, 1182798584
    .word 1079073554, 933668950, 1055254209, 2133049490, 2139095040, 4281009843, 10321200, 2139095040
    .word 2143289356, 2143289348, 0, 2139437553, 1089464533, 1059047748, 3259493398, 532366
    .word 4022414747, 4280363058, 2143289357, 4290773003, 3254779904, 3269097953, 1114213845, 1102584044
    .word 1112539136, 1139776, 2142071877, 2133283310, 2152886602, 2139503987, 2142156985, 2151919150
    .word 2342350306, 3262045231, 3229191459, 4286578688, 3238002688, 3897345, 4286578688, 4287040459
    .word 4280691090, 2139095040, 202050, 0, 3242034621, 3745909, 0, 3197165565
    .word 4290772999, 2143289345, 2143289345, 1972096616, 10286948, 3215982592, 2153828700, 1108344832
    .word 4290772994, 1089743981, 814055707, 3643390974, 0, 1121101141, 4289308767, 1061913365
    .word 3039471970, 1065453596, 3262792964, 1083179008, 4287881295, 3216655081, 4290772998, 4290772997
    .word 2160937180, 4287188961, 4286578688, 1127661465, 3216662938, 2133215487, 3198317554, 2162083421
    .word 1077956897, 2134942316, 2147483648, 2326121, 3261099901, 3244754263, 2134119180, 3235905536
    .word 2158846387, 3243996675, 1124063380, 3182773838, 848551666, 2155880840, 2143289355, 1070847630
    .word 1100969, 3238002688, 1124720216, 16636675, 4290718233, 3250585600, 4279482539, 4290659355
    .word 4286578688, 3194989464, 4280309508, 14240735, 1080320136, 1033855960, 1105441542, 2143289358
    .word 3197702856, 0, 2139941955, 1058005087, 4282761982, 3278236487, 4286578688, 2159902871
    .word 2138918715, 16544241, 2150921469, 3205091881, 2139095040, 2147483648, 3012693, 2151676213
    .word 2139095040, 2143289357, 3184930716, 2142738377, 3215155062, 4280367742, 2140550279, 3267497966
    .word 4286578688, 4288781667, 4290773007, 4290772995, 2142949375, 2147483648, 1034326355, 2152575758
    .word 3203335500, 2156620388, 3214352940, 11779406, 3201769160, 3263492594, 4289307401, 3201184278
    .word 1112539136, 3200464047, 16356908, 2143289358, 2148264124, 2148299787, 4290772994, 3204858397
    .word 2134965147, 2157727009, 2143289350, 3245083300, 1079273042, 3198284888, 2147483648, 12403111
    .word 1066759670, 11590296, 2154647013, 3232508710, 1046725949, 1099426696, 3261413147, 4286578688
    .word 2130797355, 2139335597, 2131848024, 4290773006, 1082130432, 3215997897, 1096810496, 1038463877
    .word 5439163, 3251747294, 4288520989, 1120744297, 1279406066, 2162426929, 4225134768, 2139095040
    .word 3257925632, 4286578688, 2147483648, 2530431179, 1031453650, 3279172030, 4286578688, 2147483648
    .word 2139095040, 2141894761, 13017934, 0, 4491479, 4286578688, 3212574068, 12352641
    .word 2139095040, 3241564435, 4289141327, 2143289358, 1067322686, 2147483648, 2147483648, 3203032329
    .word 2160940585, 2163985805, 2162433593, 1081081856, 1066401792, 4290772993, 2163637478, 1043396376
    .word 1078984704, 4290773003, 1103101952, 15757639, 2150667950, 2147483648, 1049905304, 2157678146
    .word 4290772996, 4286578688, 1121892129, 2162522150, 3268820924, 2163927930, 2159801570, 2148153463
    .word 3192149464, 1106993265, 1084279388, 2157104124, 1093665972, 33196748, 1053144920, 2147483648
    .word 832506854, 3229934692, 2132366971, 3231711232, 2161312448, 2142688021, 1032846300, 0
    .word 1077529832, 1093350851, 3186298695, 8965586, 3239329351, 3180975861, 4290772995, 5809700
    .word 2143289353, 4290773005, 2139095040, 1098739446, 1072515388, 2147483648, 1124376353, 1032062422
    .word 1962484740, 2133468706, 1119615784, 3245342720, 4290772995, 1053873849, 3223265251, 3240099840
    .word 6460711, 2147483648, 2151113927, 1072693248, 4286578688, 1104150528, 2147483648, 4286578688
    .word 3222274048, 2139095040, 2139095040, 0, 2163375948, 2147483648, 3267464095, 1091418821
    .word 2139221401, 1127686167, 0, 3236901932, 2158690816, 2133198834, 550584241, 2143289358
    .word 3060753456, 4287978129, 1082130432, 4289211977, 3246391296, 3221225472, 4289701339, 1113179785
    .word 3197535605, 3233480168, 2141752405, 3120390902, 4287738397, 3209625248, 3233616857, 2708324222
    .word 2175449534, 1092616192, 1125938472, 3242888197, 4289214795, 2141628279, 2148536195, 1078984704
    .word 2133424770, 4290772996, 4290772996, 2139095040, 2139095040, 1108037477, 3279696217, 1041228281
    .word 1091567616, 2147483648, 374718872, 2990754073, 3248910361, 4290773004, 0, 2148748062
    .word 4278502549, 2143187937, 1082130432, 11857522, 4290772996, 3250585600, 1083820498, 4286578688
    .word 2139095040, 1103101952, 1048072290, 2150242727, 3252682752, 1068058717, 1064017383, 2136764803
    .word 2152805473, 8623694, 2143289344, 0, 2149473626, 3751452118, 3231229221, 2139593431
    .word 2143289347, 1872429623, 2154907056, 3218839485, 4290773006, 0, 2163521721, 5969148
    .word 3253448133, 4286578688, 3244257486, 2147483648, 2156604340, 4290772994, 16547509, 14272200
    .word 1073260177, 3259081682, 3208993609, 3236244441, 1098093233, 4290773007, 4290476869, 2147483648
    .word 1124094281, 1106247680, 2147483648, 2139095040, 2134274758, 2283488, 5949638, 2151517166
    .word 564829024, 2139095040, 1091162045, 2155607461, 4290772993, 2596199452, 2139605307, 2150373738
    .word 2163590531, 3221652309, 3247129722, 2139095040, 2131489197, 623468983, 1039368136, 1104752472
pf64:
    .word 0, 2146435072, 0, 2146435072, 1638813785, 1971675, 0, 2147483648
    .word 3301865385, 2145753725, 2696931594, 3261807808, 2267783006, 3350761878, 2192685973, 2146317368
    .word 347372736, 1076160982, 2968086913, 1078986358, 3317061555, 1078445055, 582781270, 2147807029
    .word 1796230101, 3223923943, 0, 2147483648, 0, 1076363264, 2826016396, 3216548398
    .word 14, 4294443008, 3823138115, 4294136023, 1348588559, 1426765, 2252808836, 2391123560
    .word 2189290888, 2148902609, 6, 4294443008, 4288927363, 2148193002, 963327234, 4293638078
    .word 3478868280, 2147804778, 4034712246, 151651, 2673673570, 2146151546, 0, 2146435072
    .word 1584365666, 4293029786, 0, 2146435072, 1486318120, 3227104900, 0, 0
    .word 1916449689, 3225104485, 0, 1072824320, 0, 4294443008, 2809205871, 3218461603
    .word 3517371185, 2145920425, 1708838098, 1069163765, 1464262877, 3198494452, 0, 2147483648
    .word 0, 2146435072, 0, 3225944064, 2366223808, 2145836783, 0, 3223191552
    .word 2504956070, 4293462824, 0, 3224109056, 819327102, 3388679388, 11, 2146959360
    .word 1990798091, 4124465543, 10, 2146959360, 2079413016, 925685, 2785059075, 2145871131
    .word 98542871, 2146483235, 0, 1074397184, 2113949133, 2148484584, 0, 2147483648
    .word 2901500264, 2148198542, 1392846255, 1071975396, 11, 2146959360, 845292590, 3220336670
    .word 0, 1076363264, 2066611572, 2148576312, 0, 2147483648, 2098259320, 1494511
    .word 0, 1078067200, 4288408358, 754930, 2849191783, 2146493156, 0, 4293918720
    .word 3229668121, 1966808, 1493891234, 4293043129, 343308433, 595410, 2505810748, 1074588231
    .word 2373066116, 2147856440, 0, 2146435072, 0, 0, 2754602849, 4294149779
    .word 0, 1076232192, 3303106030, 3222504661, 0, 0, 745767664, 1069107964
    .word 3087696435, 4294412823, 0, 3224895488, 343507908, 1069690139, 1242953085, 4294338066
    .word 8, 4294443008, 0, 2147483648, 2364293735, 2148985197, 940943712, 4293889888
    .word 3404971935, 2148285316, 105327261, 2146657014, 11, 4294443008, 0, 2147483648
    .word 3060237493, 4293334185, 0, 4293918720, 373677167, 2145032873, 2, 2146959360
    .word 323220486, 3221308631, 0, 2146435072, 1433392870, 454199, 0, 4293918720
    .word 1275254146, 2145784841, 3733920997, 2147660622, 0, 4293918720, 0, 3221487616
    .word 3694900820, 1582402, 3835629429, 1068902186, 126545274, 1071254410, 3091198792, 1079369783
    .word 2136757453, 3291662579, 0, 3223191552, 0, 2146435072, 359913473, 2647903488
    .word 0, 1074266112, 1463233611, 1703215699, 714505314, 2145767737, 1441238570, 1070983274
    .word 0, 4293918720, 1523369066, 1315752630, 2174421479, 4293990101, 2577632261, 2146734090
    .word 1196983102, 3217307586, 3381268127, 2146654154, 0, 4293918720, 149295159, 28303904
    .word 0, 2147483648, 0, 4293918720, 2746049010, 1173007, 10, 4294443008
    .word 15, 4294443008, 0, 2147483648, 2163027276, 2148460063, 276352257, 1076078048
    .word 1175148499, 4293840972, 61327928, 4293834517, 0, 3223322624, 0, 2146435072
    .word 926048713, 4294098760, 146882193, 2146879360, 3036207392, 1069293464, 2415698710, 1080693401
    .word 0, 2146435072, 2702054204, 1046636765, 4175996752, 1076408226, 0, 2147483648
    .word 0, 3224895488, 0, 4293918720, 510618847, 4294242556, 1113298613, 1077623114
    .word 4152464405, 1078409458, 1964378961, 4293579639, 2258152473, 4293981690, 266145521, 1072904131
    .word 1713569161, 286464592, 0, 2146959360, 3085549951, 1077883734, 0, 2146435072
    .word 3034593266, 2259845174, 1663699651, 4293086045, 0, 2146435072, 2309265511, 456529094
    .word 746842678, 4198423419, 386277772, 2145970092, 3, 4294443008, 0, 0
    .word 3498377933, 1608698, 37748229, 1077450898, 0, 2146435072, 0, 0
    .word 3253224314, 3217347964, 4184523287, 2145807521, 2506375602, 1070577887, 656842957, 1079534816
    .word 1867343151, 1073930546, 65489661, 1071283641, 0, 2146435072, 3412009393, 4293227334
    .word 0, 4293918720, 3, 2146959360, 1115646696, 1072428269, 632883002, 2145924067
    .word 0, 2147483648, 8, 4294443008, 3465258795, 2148573885, 92258938, 1073366104
    .word 2273401548, 1073008884, 2045584296, 1075787373, 1610312282, 851628, 2580356424, 1080776262
    .word 1368309026, 294883, 3874024232, 1527461119, 3089184021, 2146567367, 3791595842, 1760358
    .word 3727509429, 586732908, 3451012938, 1070664469, 0, 1078067200, 1453845374, 3600612149
    .word 4043761770, 1210175, 225417304, 2148314059, 372380002, 3224808348, 1161767130, 2148049672
    .word 1024674279, 734521996, 4267230023, 1150300251, 3853703272, 4293839827, 2576051102, 3007599426
    .word 1771419473, 2148522464, 2929802115, 4293502393, 0, 1075314688, 2391434778, 1080603333
    .word 0, 4293918720, 3664720010, 112487, 1324971861, 2146461172, 2909548674, 1077960908
    .word 112716874, 1072359484, 0, 2147483648, 4, 2146959360, 2925133906, 3225091718
    .word 766425935, 3224657816, 15, 2146959360, 436665753, 3222578408, 2115695450, 581886075
    .word 0, 4293918720, 4177227417, 2146864070, 3136945256, 3224521334, 3247726027, 1074748193
    .word 2811562917, 3223705864, 2671340693, 2147485120, 1651861994, 1080788398, 4265035782, 101833
    .word 3132871335, 4293095972, 2608309328, 3217284857, 1441634158, 2148146321, 1534506755, 1074409826
    .word 2493261618, 814615195, 0, 2147483648, 1732752113, 2146064872, 810206508, 1409866
    .word 2685187552, 1145967, 732898488, 1816410, 0, 2146435072, 4238153523, 958618
    .word 2489358640, 1075929567, 336467698, 1443904201, 0, 3221356544, 0, 0
    .word 1049000009, 2149122265, 3747932911, 4293234722, 3307927544, 3222536954, 0, 4293918720
    .word 957294231, 1069700407, 2649157608, 1881962, 2906600432, 420337, 0, 4293918720
    .word 2487000487, 4293633596, 0, 1078329344, 1811131029, 3225809851, 0, 3220439040
mem:
    .word 526800112, 3977029991, 1865887075, 2987719767, 1250288636, 682347580, 218145706, 933442272
    .word 767911746, 2685889213, 1370669978, 2323069765, 3817529611, 208479626, 1198714445, 3679753716
    .word 1413016121, 662789652, 4143199415, 3867329525, 411827205, 571271146, 1885889300, 4042605270
    .word 1448431176, 2156648002, 2582007276, 1078805225, 399465963, 1011465203, 3545474917, 3937989616
    .word 3169912263, 2594384260, 668878206, 2671589188, 564945460, 712416576, 656158564, 1199241599
    .word 950395955, 1141436289, 2289918265, 2675100434, 2639179400, 3917430044, 300176465, 2816110508
    .word 1474827035, 603811459, 2091735160, 4036587956, 4140358770, 882825643, 2370519875, 3920038929
    .word 1201796176, 373961151, 1716743589, 2590587788, 351762702, 977126481, 1666210260, 183868398
    .word 2136059354, 3322207109, 3371410020, 4030057961, 2925970533, 1115052052, 1440624780, 585626337
    .word 43665946, 2610952225, 1773103858, 1907842106, 1471949932, 300046814, 806110043, 2367346486
    .word 384864096, 3040265897, 1369778218, 1426411524, 2678024299, 1059825545, 2334290952, 4238038734
    .word 4235367088, 161924056, 2369969439, 310120468, 2297228915, 2022978466, 2675442010, 262283095
    .word 4043834719, 2614666591, 2889102430, 2715433582, 505507185, 2414996624, 3585040004, 211059646
    .word 1959580837, 2484549741, 978939739, 3558108288, 2505536121, 356365545, 2243233621, 581348173
    .word 2360910881, 3550122976, 112695674, 755664629, 3363203993, 3813557205, 3862123431, 1168345430
    .word 3994124972, 155862541, 2547177120, 1426425051, 2902833105, 1308095470, 1668901083, 899374482
    .word 2190604088, 63521188, 1806589996, 314895365, 2368484106, 328532637, 193839000, 3800206091
    .word 2328990493, 1587486353, 1195245780, 1684270547, 1197007559, 1665298124, 3229538480, 4034572505
    .word 1540327886, 3513986924, 2989339847, 4120986060, 2545151184, 257587386, 1273148197, 4114813414
    .word 709146368, 843198477, 2446497505, 3864727051, 3812739512, 3664337255, 2378432434, 3343819490
    .word 1952316343, 2367903681, 3066932672, 2651818654, 1109393127, 3334196846, 4085094450, 1469770607
    .word 1217153240, 3629814281, 2027864326, 2780006141, 1650226423, 3131952804, 3107158460, 896733027
    .word 3953116830, 1173004837, 1105735139, 382115248, 2650668886, 2448572712, 2806187428, 2656552233
    .word 3904573229, 2571934779, 3029479584, 1863441688, 1518135355, 117643223, 3667389032, 2773713412
    .word 3726251260, 3259688867, 4102035926, 2770797346, 3831600967, 3323829787, 63029763, 2512150514
    .word 2668854263, 2693802674, 3693396620, 209637897, 3833201931, 1501505491, 2857533069, 292902819
    .word 3668055313, 2469746962, 4041655260, 3041806613, 1488544646, 1566855574, 138513163, 1987303264
    .word 523508601, 3384259483, 64129870, 2293170423, 2759853796, 2993258081, 4042869740, 2344362638
    .word 3893267969, 1686966303, 2914721, 2246683222, 1889248297, 2170423096, 2181707562, 2692011927
    .word 2883248782, 525893795, 1159853132, 4093234560, 728831947, 1836437106, 509810314, 2729479059
    .word 946458032, 3272284967, 1607084395, 4281826057, 1840192525, 3968385276, 2249518693, 1576642844
    .word 1563681914, 2101417042, 2551073848, 980719388, 3830766917, 4101994260, 112379852, 2468742410
    .word 336041686, 142221725, 3985307684, 23677365, 3851329424, 3919601675, 205665021, 101271973
    .word 729627010, 3258202376, 2249579011, 2558577493, 3089304983, 3898796476, 68420464, 723721443
    .word 304513159, 2126434401, 1555976050, 4288911732, 2236801385, 34336530, 2086097640, 518813148
    .word 2349147611, 4180647129, 126836470, 797623106, 566107703, 4163594414, 343381958, 403352625
    .word 2372158455, 1131914454, 3838872352, 123060780, 2715377011, 580763983, 79668975, 2829164675
    .word 1622099504, 883502565, 2449394504, 2245182504, 3569749641, 4067633208, 1502210461, 3714551633
    .word 2324445465, 1121588067, 4173966759, 1698820104, 167357115, 4287297839, 4200242489, 3483011628
    .word 136931922, 200162110, 4232177312, 278332329, 1626419932, 2035297710, 2726819815, 553047983
    .word 3975835759, 4112669699, 1116094077, 1411529399, 752102159, 4063291973, 2214540924, 1391376518
    .word 4002138740, 116701416, 888126309, 1823238607, 2415351201, 1527080945, 3888764450, 4126034865
    .word 3384289799, 2122278071, 1658195000, 3363699188, 272388542, 3750763805, 4056605598, 2131681709
    .word 4221859288, 1528615701, 1398495415, 531508170, 3605953889, 2480915607, 2823508493, 480395016
    .word 814691828, 3603828888, 866184161, 2090470212, 1132443525, 3371888538, 1281730456, 3821631299
    .word 722274396, 3898008175, 1743715806, 3856111269, 73254111, 2459834434, 2333734708, 1190036742
    .word 2737674582, 2854649674, 1387587239, 866749753, 1447239019, 2415040546, 995979828, 1760474047
    .word 2585456080, 612613336, 3590426628, 1956511516, 4149398103, 2021136033, 1377625927, 952621340
    .word 2601310485, 2334646639, 3047426555, 710392867, 2648543435, 723957785, 744355924, 2507030753
    .word 1480386745, 3846225831, 32155199, 4185364566, 4243613838, 849433212, 1946355339, 2993571288
    .word 1931974365, 3352586334, 3233375485, 4071459354, 1225552186, 3154968524, 2430119445, 3218453595
    .word 2598359157, 1411926534, 2998648043, 374620379, 3627798936, 1480931179, 2656160491, 1107162204
    .word 2794669659, 1579772711, 264984711, 3568623114, 1562725799, 100734849, 606593761, 2975306046
    .word 115910505, 4035333878, 268331665, 1001817791, 2058720367, 2117318137, 3818470473, 1682838895
    .word 3277693548, 2124076300, 3875849413, 3891342911, 3214911068, 185055120, 2796499861, 3418817601
    .word 2230041677, 1454732916, 1504295140, 616606231, 4218262782, 1142403692, 1207635827, 946066818
    .word 2470485758, 835534709, 496890089, 777093242, 3962611376, 2454372056, 3484955835, 1670036247
    .word 2862862927, 1641491939, 139610378, 3826072664, 4182109853, 1434035782, 2814617049, 54040873
    .word 229476024, 31716031, 1474546387, 3142468929, 1943024617, 3439777646, 2289725201, 2691630446
    .word 867390991, 2208876903, 3634298732, 1084315256, 3221406046, 3690549899, 1003705056, 1596798890
    .word 1206181103, 244551744, 2440188544, 333109043, 2391280213, 2857179428, 3446768478, 728080090
    .word 3837512553, 2930918289, 1381896569, 283326839, 1488849265, 940898739, 927902577, 3133669171
    .word 810166744, 2776642941, 1848669076, 2632608670, 3420272394, 3422130643, 192117661, 567241417
    .word 699921686, 701868578, 999051417, 2761630667, 37781958, 2734073463, 2543007106, 938554190
.bss
.balign 64
dump: .space 512

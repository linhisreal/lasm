.text
.globl _start
_start:
    addi sp, sp, -16
    la a0, pf16+312
    call fill
    li a1, 4294967295
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 672(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfrdiv.vf v27, v21, fa0
    call check
    la a0, pf16+216
    call fill
    li a1, 32
    li t1, 32
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 192(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfncvt.f.f.w v12, v24
    call check
    la a0, pf16+432
    call fill
    li a1, 2839784923
    li t1, 2
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 600(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vmfle.vf v17, v4, fa0
    call check
    la a0, pf32+584
    call fill
    li a1, 702191007
    li t1, 7
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 640(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfncvt.rod.f.f.w v18, v29
    call check
    la a0, pf32+192
    call fill
    li a1, 4294967295
    li t1, 3
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 24(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfncvt.rtz.xu.f.w v15, v10
    call check
    la a0, pf16+760
    call fill
    li a1, 2498378183
    li t1, 64
    vsetvli a2, t1, e16, m8, ta, ma
    la a3, pf16
    flh fa0, 792(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfsgnjx.vf v8, v8, fa0, v0.t
    call check
    la a0, pf16+576
    call fill
    li a1, 0
    li t1, 16
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 920(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwadd.wf v28, v4, fa0, v0.t
    call check
    la a0, pf16+288
    call fill
    li a1, 25
    li t1, 16
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 632(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfcvt.f.x.v v28, v18
    call check
    la a0, pf16+984
    call fill
    li a1, 2840715886
    li t1, 0
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 456(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vmfne.vv v26, v28, v31, v0.t
    call check
    la a0, pf32+504
    call fill
    li a1, 60
    li t1, 0
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 128(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfncvt.xu.f.w v6, v4
    call check
    la a0, pf16+688
    call fill
    li a1, 895141754
    li t1, 19
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 824(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfsub.vf v6, v22, fa0, v0.t
    call check
    la a0, pf16+792
    call fill
    li a1, 60
    li t1, 19
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 16(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfmsac.vv v8, v6, v14
    call check
    la a0, pf16+792
    call fill
    li a1, 2066993784
    li t1, 64
    vsetvli a2, t1, e16, m8, ta, ma
    la a3, pf16
    flh fa0, 368(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmadd.vv v8, v24, v24, v0.t
    call check
    la a0, pf16+160
    call fill
    li a1, 0
    li t1, 9
    vsetvli a2, t1, e16, m8, ta, ma
    la a3, pf16
    flh fa0, 680(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfslide1up.vf v16, v0, fa0
    call check
    la a0, pf16+112
    call fill
    li a1, 2147483647
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 232(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwcvt.f.f.v v8, v4, v0.t
    call check
    la a0, pf16+384
    call fill
    li a1, 14
    li t1, 6
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 256(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfrsub.vf v24, v30, fa0, v0.t
    call check
    la a0, pf32+128
    call fill
    li a1, 4176088308
    li t1, 0
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 656(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwadd.vv v8, v30, v6, v0.t
    call check
    la a0, pf16+832
    call fill
    li a1, 4077080786
    li t1, 11
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 336(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwsub.wf v2, v2, fa0
    call check
    la a0, pf32+304
    call fill
    li a1, 1371620435
    li t1, 3
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 568(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwmsac.vf v15, fa0, v5, v0.t
    call check
    la a0, pf16+440
    call fill
    li a1, 1
    li t1, 10
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 128(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmsac.vv v16, v4, v30
    call check
    la a0, pf16+1000
    call fill
    li a1, 2651510050
    li t1, 11
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 960(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfmsub.vf v28, fa0, v0
    call check
    la a0, pf16+376
    call fill
    li a1, 700584734
    li t1, 1
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 1016(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfmax.vf v28, v18, fa0, v0.t
    call check
    la a0, pf16+960
    call fill
    li a1, 1702856029
    li t1, 1
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 832(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfncvt.x.f.w v29, v5
    call check
    la a0, pf16+32
    call fill
    li a1, 2147483647
    li t1, 0
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 72(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfdiv.vv v23, v1, v28
    call check
    la a0, pf16+440
    call fill
    li a1, 855567952
    li t1, 4
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 616(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfnmsub.vf v16, fa0, v12
    call check
    la a0, pf16+224
    call fill
    li a1, 1
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 1008(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfwnmacc.vv v16, v19, v9
    call check
    la a0, pf16+192
    call fill
    li a1, 52
    li t1, 3
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 136(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vmfle.vf v20, v2, fa0, v0.t
    call check
    la a0, pf16+136
    call fill
    li a1, 458386415
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 64(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfnmacc.vf v23, fa0, v23, v0.t
    call check
    la a0, pf16+496
    call fill
    li a1, 2147483648
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 704(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwsub.vf v12, v18, fa0
    call check
    la a0, pf16+312
    call fill
    li a1, 2147483648
    li t1, 7
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 688(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfncvt.rtz.x.f.w v22, v7
    call check
    la a0, pf16+424
    call fill
    li a1, 3225844602
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 400(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwmul.vv v2, v23, v27, v0.t
    call check
    la a0, pf32+56
    call fill
    li a1, 62
    li t1, 0
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 744(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwmul.vf v24, v15, fa0
    call check
    la a0, pf16+512
    call fill
    li a1, 37
    li t1, 16
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 496(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vmfge.vf v25, v10, fa0
    call check
    la a0, pf16+504
    call fill
    li a1, 2034967184
    li t1, 7
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 968(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwnmacc.vv v9, v8, v3
    call check
    la a0, pf16+304
    call fill
    li a1, 1669314330
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 680(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vmfle.vf v3, v22, fa0, v0.t
    call check
    la a0, pf16+160
    call fill
    li a1, 2576613247
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 184(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmacc.vf v5, fa0, v5
    call check
    la a0, pf16+272
    call fill
    li a1, 43
    li t1, 9
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 192(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwmsac.vf v8, fa0, v0, v0.t
    call check
    la a0, pf16+240
    call fill
    li a1, 2
    li t1, 0
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 520(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfsub.vv v14, v28, v1
    call check
    la a0, pf16+648
    call fill
    li a1, 27
    li t1, 0
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 552(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfmadd.vv v11, v28, v21
    call check
    la a0, pf16+144
    call fill
    li a1, 2340191520
    li t1, 11
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 760(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmin.vv v24, v4, v8, v0.t
    call check
    la a0, pf16+632
    call fill
    li a1, 1
    li t1, 11
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 216(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwadd.vf v6, v3, fa0, v0.t
    call check
    la a0, pf16+80
    call fill
    li a1, 4294967295
    li t1, 3
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 944(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfmul.vv v4, v18, v5, v0.t
    call check
    la a0, pf16+608
    call fill
    li a1, 0
    li t1, 32
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 56(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfmin.vf v24, v16, fa0, v0.t
    call check
    la a0, pf16+408
    call fill
    li a1, 2147483648
    li t1, 11
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 96(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfmadd.vf v22, fa0, v21, v0.t
    call check
    la a0, pf32+816
    call fill
    li a1, 19
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 424(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwredusum.vs v24, v8, v13, v0.t
    call check
    la a0, pf16+752
    call fill
    li a1, 1
    li t1, 5
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 32(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfdiv.vv v20, v8, v15
    call check
    la a0, pf16+392
    call fill
    li a1, 0
    li t1, 51
    vsetvli a2, t1, e16, m8, ta, ma
    la a3, pf16
    flh fa0, 104(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vmfne.vf v16, v0, fa0
    call check
    la a0, pf16+760
    call fill
    li a1, 1
    li t1, 2
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 608(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwsub.vv v24, v16, v14, v0.t
    call check
    la a0, pf16+1008
    call fill
    li a1, 2469481363
    li t1, 5
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 776(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfwredosum.vs v26, v27, v17
    call check
    la a0, pf16+328
    call fill
    li a1, 928517512
    li t1, 0
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 328(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwadd.vv v7, v19, v5
    call check
    la a0, pf32+464
    call fill
    li a1, 1
    li t1, 1
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 136(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfwcvt.rtz.xu.f.v v11, v7
    call check
    la a0, pf16+176
    call fill
    li a1, 1733083380
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 968(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfredmax.vs v6, v2, v2
    call check
    la a0, pf16+688
    call fill
    li a1, 2290449084
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 160(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfadd.vv v10, v25, v29, v0.t
    call check
    la a0, pf16+184
    call fill
    li a1, 176933805
    li t1, 3
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 232(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfsgnjn.vf v0, v21, fa0
    call check
    la a0, pf16+272
    call fill
    li a1, 114176291
    li t1, 27
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 88(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfnmsub.vf v24, fa0, v28
    call check
    la a0, pf32+528
    call fill
    li a1, 1541171095
    li t1, 2
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 472(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfwnmacc.vv v16, v29, v3, v0.t
    call check
    la a0, pf16+672
    call fill
    li a1, 0
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 440(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfredusum.vs v26, v5, v24, v0.t
    call check
    la a0, pf16+352
    call fill
    li a1, 4294967295
    li t1, 57
    vsetvli a2, t1, e16, m8, ta, ma
    la a3, pf16
    flh fa0, 760(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vmfne.vf v22, v0, fa0
    call check
    la a0, pf16+208
    call fill
    li a1, 19
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 192(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfredusum.vs v31, v3, v11
    call check
    la a0, pf32+320
    call fill
    li a1, 2147483647
    li t1, 6
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 432(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwmsac.vf v28, fa0, v26, v0.t
    call check
    la a0, pf16+992
    call fill
    li a1, 2147483648
    li t1, 32
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 344(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfnmacc.vf v4, fa0, v16
    call check
    la a0, pf16+568
    call fill
    li a1, 4294967295
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 712(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfcvt.x.f.v v30, v12
    call check
    la a0, pf16+424
    call fill
    li a1, 3105362305
    li t1, 16
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 120(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfnmsac.vf v4, fa0, v14, v0.t
    call check
    la a0, pf32+80
    call fill
    li a1, 2147483647
    li t1, 0
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 320(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfwsub.vf v3, v15, fa0, v0.t
    call check
    la a0, pf16+184
    call fill
    li a1, 3365718929
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 712(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfmsub.vf v4, fa0, v24
    call check
    la a0, pf16+808
    call fill
    li a1, 1617108787
    li t1, 19
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 64(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vmfne.vv v25, v4, v18
    call check
    la a0, pf16+568
    call fill
    li a1, 17
    li t1, 16
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 128(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfncvt.f.x.w v26, v4
    call check
    la a0, pf16+928
    call fill
    li a1, 1023075394
    li t1, 64
    vsetvli a2, t1, e16, m8, ta, ma
    la a3, pf16
    flh fa0, 448(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfnmacc.vf v24, fa0, v0
    call check
    la a0, pf16+8
    call fill
    li a1, 0
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 24(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfsgnjx.vv v12, v4, v5, v0.t
    call check
    la a0, pf16+1008
    call fill
    li a1, 1
    li t1, 32
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 768(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfnmsub.vv v0, v4, v28
    call check
    la a0, pf16+136
    call fill
    li a1, 2147483648
    li t1, 16
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 360(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfredusum.vs v25, v26, v10
    call check
    la a0, pf16+152
    call fill
    li a1, 1
    li t1, 51
    vsetvli a2, t1, e16, m8, ta, ma
    la a3, pf16
    flh fa0, 552(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfredmax.vs v2, v24, v16
    call check
    la a0, pf16+344
    call fill
    li a1, 3313574398
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 456(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfdiv.vv v26, v8, v17, v0.t
    call check
    la a0, pf32+360
    call fill
    li a1, 9
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 536(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwredosum.vs v28, v17, v2
    call check
    la a0, pf16+56
    call fill
    li a1, 1
    li t1, 0
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 160(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfrdiv.vf v16, v0, fa0, v0.t
    call check
    la a0, pf16+304
    call fill
    li a1, 4185166389
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 696(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwcvt.rtz.x.f.v v22, v29
    call check
    la a0, pf16+312
    call fill
    li a1, 4294967295
    li t1, 32
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 440(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfabs.v v4, v20
    call check
    la a0, pf16+360
    call fill
    li a1, 21
    li t1, 35
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 32(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfncvt.f.xu.w v28, v0
    call check
    la a0, pf16+496
    call fill
    li a1, 657008177
    li t1, 11
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 32(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfmerge.vfm v20, v29, fa0, v0
    call check
    la a0, pf16+672
    call fill
    li a1, 61
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 696(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vmfgt.vf v31, v2, fa0, v0.t
    call check
    la a0, pf16+256
    call fill
    li a1, 1208157287
    li t1, 14
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 616(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfncvt.xu.f.w v30, v24, v0.t
    call check
    la a0, pf16+160
    call fill
    li a1, 6
    li t1, 2
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 376(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfredosum.vs v23, v29, v17
    call check
    la a0, pf16+160
    call fill
    li a1, 2147483647
    li t1, 32
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 56(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfcvt.xu.f.v v16, v28
    call check
    la a0, pf16+624
    call fill
    li a1, 0
    li t1, 14
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 688(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwadd.vv v4, v26, v22
    call check
    la a0, pf16+656
    call fill
    li a1, 30
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 456(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfnmsub.vf v10, fa0, v2
    call check
    la a0, pf16+928
    call fill
    li a1, 2147483648
    li t1, 55
    vsetvli a2, t1, e16, m8, ta, ma
    la a3, pf16
    flh fa0, 864(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfmsub.vf v0, fa0, v8
    call check
    la a0, pf16+704
    call fill
    li a1, 2080436644
    li t1, 19
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 480(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vmflt.vf v7, v26, fa0
    call check
    la a0, pf32+216
    call fill
    li a1, 63
    li t1, 2
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 240(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwcvt.f.xu.v v0, v14
    call check
    la a0, pf16+8
    call fill
    li a1, 3852749242
    li t1, 60
    vsetvli a2, t1, e16, m8, ta, ma
    la a3, pf16
    flh fa0, 72(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmsac.vf v8, fa0, v0, v0.t
    call check
    la a0, pf32+288
    call fill
    li a1, 2147483648
    li t1, 11
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 504(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwcvt.f.xu.v v2, v17
    call check
    la a0, pf16+320
    call fill
    li a1, 5
    li t1, 1
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 1008(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwsub.wf v8, v6, fa0, v0.t
    call check
    la a0, pf16+320
    call fill
    li a1, 862038790
    li t1, 16
    vsetvli a2, t1, e16, m8, ta, ma
    la a3, pf16
    flh fa0, 128(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfcvt.rtz.x.f.v v24, v8, v0.t
    call check
    la a0, pf16+352
    call fill
    li a1, 0
    li t1, 31
    vsetvli a2, t1, e16, m8, ta, ma
    la a3, pf16
    flh fa0, 568(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfredmax.vs v10, v16, v23
    call check
    la a0, pf16+824
    call fill
    li a1, 1
    li t1, 31
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 856(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vmfle.vv v19, v4, v4
    call check
    la a0, pf16+704
    call fill
    li a1, 27
    li t1, 15
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 120(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vmfne.vf v23, v14, fa0
    call check
    la a0, pf16+736
    call fill
    li a1, 0
    li t1, 1
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 320(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmadd.vf v17, fa0, v20
    call check
    la a0, pf16+80
    call fill
    li a1, 2147483648
    li t1, 3
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 728(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfsgnj.vv v20, v17, v6, v0.t
    call check
    la a0, pf32+248
    call fill
    li a1, 2147483647
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 968(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwadd.vf v28, v27, fa0
    call check
    la a0, pf16+48
    call fill
    li a1, 2147483647
    li t1, 0
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 128(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vmfne.vf v23, v0, fa0, v0.t
    call check
    la a0, pf16+680
    call fill
    li a1, 1081815607
    li t1, 8
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 960(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfsub.vf v14, v10, fa0
    call check
    la a0, pf16+192
    call fill
    li a1, 2807143224
    li t1, 3
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 888(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfredmax.vs v9, v26, v15
    call check
    la a0, pf16+1008
    call fill
    li a1, 45
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 824(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfnmadd.vf v7, fa0, v28, v0.t
    call check
    la a0, pf16+152
    call fill
    li a1, 381599409
    li t1, 0
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 232(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfrsub.vf v8, v0, fa0
    call check
    la a0, pf32+448
    call fill
    li a1, 0
    li t1, 7
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 336(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfncvt.rtz.x.f.w v22, v30, v0.t
    call check
    la a0, pf16+352
    call fill
    li a1, 2522087883
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 880(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vmflt.vf v23, v1, fa0, v0.t
    call check
    la a0, pf16+408
    call fill
    li a1, 763475509
    li t1, 5
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 192(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vmfeq.vf v19, v6, fa0
    call check
    la a0, pf32+56
    call fill
    li a1, 19
    li t1, 1
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 904(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwsub.wf v16, v8, fa0, v0.t
    call check
    la a0, pf16+576
    call fill
    li a1, 3276683597
    li t1, 35
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 472(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfsub.vv v24, v8, v4
    call check
    la a0, pf32+448
    call fill
    li a1, 3070013786
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 304(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfwredusum.vs v16, v3, v14
    call check
    la a0, pf16+416
    call fill
    li a1, 1
    li t1, 0
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 624(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfcvt.x.f.v v22, v27
    call check
    la a0, pf16+608
    call fill
    li a1, 4294967295
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 680(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vmfle.vv v26, v11, v7
    call check
    la a0, pf16+96
    call fill
    li a1, 2349064604
    li t1, 5
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 656(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfmax.vf v10, v12, fa0
    call check
    la a0, pf16+0
    call fill
    li a1, 2147483648
    li t1, 18
    vsetvli a2, t1, e16, m8, ta, ma
    la a3, pf16
    flh fa0, 968(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfslide1up.vf v0, v16, fa0
    call check
    la a0, pf16+880
    call fill
    li a1, 3021756626
    li t1, 7
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 176(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfwnmsac.vv v14, v15, v12, v0.t
    call check
    la a0, pf16+784
    call fill
    li a1, 2047648488
    li t1, 3
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 8(a3)
    csrwi frm, 3
    csrwi fflags, 0
    la a0, pf16+224
    call fill
    li a1, 2481038625
    li t1, 3
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 48(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmsub.vf v28, fa0, v4, v0.t
    call check
    la a0, pf16+336
    call fill
    li a1, 2147483648
    li t1, 64
    vsetvli a2, t1, e16, m8, ta, ma
    la a3, pf16
    flh fa0, 624(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmul.vv v16, v16, v24
    call check
    la a0, pf16+400
    call fill
    li a1, 35
    li t1, 4
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 224(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfnmacc.vf v17, fa0, v1, v0.t
    call check
    la a0, pf32+624
    call fill
    li a1, 2147483647
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 784(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwsub.vf v20, v22, fa0
    call check
    la a0, pf16+800
    call fill
    li a1, 0
    li t1, 11
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 512(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfcvt.rtz.xu.f.v v12, v0
    call check
    la a0, pf16+0
    call fill
    li a1, 2147483648
    li t1, 16
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 88(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmax.vv v14, v8, v4, v0.t
    call check
    la a0, pf32+680
    call fill
    li a1, 746210611
    li t1, 24
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 104(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwadd.wv v16, v8, v0, v0.t
    call check
    la a0, pf16+944
    call fill
    li a1, 0
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 136(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmv.s.f v16, fa0
    call check
    la a0, pf16+272
    call fill
    li a1, 3887784848
    li t1, 32
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 704(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmax.vf v16, v24, fa0, v0.t
    call check
    la a0, pf16+384
    call fill
    li a1, 3573078061
    li t1, 0
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 0(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vmflt.vf v2, v28, fa0
    call check
    la a0, pf16+216
    call fill
    li a1, 52
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 752(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwmacc.vv v22, v19, v2, v0.t
    call check
    la a0, pf32+432
    call fill
    li a1, 2147483648
    li t1, 7
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 760(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwmsac.vv v13, v21, v28
    call check
    la a0, pf16+232
    call fill
    li a1, 2147483647
    li t1, 19
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 560(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vmfle.vf v10, v28, fa0, v0.t
    call check
    la a0, pf16+952
    call fill
    li a1, 2333301975
    li t1, 10
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 696(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfsgnj.vv v24, v12, v16
    call check
    la a0, pf16+360
    call fill
    li a1, 2147483648
    li t1, 1
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 152(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfsub.vf v12, v15, fa0
    call check
    la a0, pf32+816
    call fill
    li a1, 149386323
    li t1, 32
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 376(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfwadd.wf v8, v8, fa0
    call check
    la a0, pf16+544
    call fill
    li a1, 1
    li t1, 7
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 416(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfsgnj.vf v25, v14, fa0
    call check
    la a0, pf16+328
    call fill
    li a1, 3001942597
    li t1, 64
    vsetvli a2, t1, e16, m8, ta, ma
    la a3, pf16
    flh fa0, 904(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfredmin.vs v8, v8, v20
    call check
    la a0, pf16+184
    call fill
    li a1, 2147483647
    li t1, 21
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 96(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwredosum.vs v20, v24, v12, v0.t
    call check
    la a0, pf32+120
    call fill
    li a1, 4294967295
    li t1, 1
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 512(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwmul.vv v16, v4, v28
    call check
    la a0, pf16+64
    call fill
    li a1, 3377985186
    li t1, 32
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 680(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfrdiv.vf v8, v12, fa0, v0.t
    call check
    la a0, pf32+464
    call fill
    li a1, 2147483648
    li t1, 2
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 32(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfncvt.f.x.w v17, v2, v0.t
    call check
    la a0, pf16+272
    call fill
    li a1, 18
    li t1, 3
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 256(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwsub.vf v10, v7, fa0
    call check
    la a0, pf32+696
    call fill
    li a1, 2216117347
    li t1, 10
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 120(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwmul.vv v24, v16, v16, v0.t
    call check
    la a0, pf16+192
    call fill
    li a1, 2147483648
    li t1, 26
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 152(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfmul.vf v20, v4, fa0, v0.t
    call check
    la a0, pf16+184
    call fill
    li a1, 47
    li t1, 9
    vsetvli a2, t1, e16, m8, ta, ma
    la a3, pf16
    flh fa0, 224(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfabs.v v16, v24, v0.t
    call check
    la a0, pf16+80
    call fill
    li a1, 1758643066
    li t1, 1
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 536(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfsgnjn.vf v13, v24, fa0
    call check
    la a0, pf32+24
    call fill
    li a1, 1235755884
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 240(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwadd.wv v30, v18, v24, v0.t
    call check
    la a0, pf32+944
    call fill
    li a1, 4294967295
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 64(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwnmsac.vf v13, fa0, v12
    call check
    la a0, pf16+240
    call fill
    li a1, 60
    li t1, 35
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 616(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfsgnj.vf v20, v24, fa0, v0.t
    call check
    la a0, pf16+504
    call fill
    li a1, 2215638212
    li t1, 19
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 304(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfwmul.vv v24, v20, v0, v0.t
    call check
    la a0, pf32+936
    call fill
    li a1, 17
    li t1, 16
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 784(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwcvt.f.f.v v4, v0
    call check
    la a0, pf16+448
    call fill
    li a1, 2147483648
    li t1, 16
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 784(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfslide1up.vf v24, v16, fa0
    call check
    la a0, pf16+248
    call fill
    li a1, 1
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 336(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfmsub.vv v14, v24, v26, v0.t
    call check
    la a0, pf16+384
    call fill
    li a1, 2147483648
    li t1, 1
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 792(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfcvt.f.x.v v9, v0
    call check
    la a0, pf16+456
    call fill
    li a1, 19
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 560(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfnmsac.vf v4, fa0, v6
    call check
    la a0, pf16+840
    call fill
    li a1, 3516258700
    li t1, 3
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 304(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfnmsac.vv v18, v18, v20
    call check
    la a0, pf16+944
    call fill
    li a1, 3821440872
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 840(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfcvt.x.f.v v0, v14
    call check
    la a0, pf16+176
    call fill
    li a1, 4294967295
    li t1, 7
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 96(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwadd.wf v24, v8, fa0, v0.t
    call check
    la a0, pf16+88
    call fill
    li a1, 156399771
    li t1, 32
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 336(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfnmsac.vv v16, v20, v4, v0.t
    call check
    la a0, pf16+680
    call fill
    li a1, 1
    li t1, 3
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 552(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwnmsac.vv v24, v2, v21
    call check
    la a0, pf16+264
    call fill
    li a1, 1
    li t1, 11
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 368(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwcvt.x.f.v v16, v22, v0.t
    call check
    la a0, pf16+112
    call fill
    li a1, 2147483648
    li t1, 5
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 256(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfsub.vf v2, v20, fa0, v0.t
    call check
    la a0, pf32+680
    call fill
    li a1, 2052609707
    li t1, 13
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 304(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfwadd.vf v20, v2, fa0
    call check
    la a0, pf16+384
    call fill
    li a1, 2147483648
    li t1, 11
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 696(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfclass.v v10, v20
    call check
    la a0, pf16+728
    call fill
    li a1, 3667477334
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 592(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfncvt.x.f.w v1, v9, v0.t
    call check
    la a0, pf16+944
    call fill
    li a1, 2147483647
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 576(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfnmsac.vv v16, v1, v8, v0.t
    call check
    la a0, pf16+168
    call fill
    li a1, 60
    li t1, 5
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 272(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfcvt.rtz.xu.f.v v28, v15
    call check
    la a0, pf16+720
    call fill
    li a1, 1
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 248(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmacc.vf v23, fa0, v28
    call check
    la a0, pf16+192
    call fill
    li a1, 4294967295
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 808(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwadd.vv v3, v8, v22, v0.t
    call check
    la a0, pf16+40
    call fill
    li a1, 1
    li t1, 1
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 160(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfnmsub.vv v5, v31, v17
    call check
    la a0, pf16+528
    call fill
    li a1, 3466048240
    li t1, 32
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 432(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfcvt.x.f.v v0, v4
    call check
    la a0, pf16+712
    call fill
    li a1, 4294967295
    li t1, 5
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 808(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfrsub.vf v30, v23, fa0
    call check
    la a0, pf16+200
    call fill
    li a1, 62
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 432(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfslide1up.vf v19, v31, fa0, v0.t
    call check
    la a0, pf32+496
    call fill
    li a1, 1
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 432(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfncvt.f.xu.w v18, v25, v0.t
    call check
    la a0, pf16+696
    call fill
    li a1, 1462076829
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 104(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmacc.vv v23, v4, v2
    call check
    la a0, pf16+216
    call fill
    li a1, 4294967295
    li t1, 19
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 272(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfdiv.vf v24, v12, fa0
    call check
    la a0, pf32+40
    call fill
    li a1, 1
    li t1, 12
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 248(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwnmacc.vf v0, fa0, v20
    call check
    la a0, pf16+200
    call fill
    li a1, 2147483648
    li t1, 35
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 152(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwmul.vv v24, v4, v0, v0.t
    call check
    la a0, pf32+496
    call fill
    li a1, 2147483647
    li t1, 3
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 824(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfncvt.x.f.w v18, v0
    call check
    la a0, pf32+352
    call fill
    li a1, 1
    li t1, 9
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 24(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfncvt.rod.f.f.w v8, v0
    call check
    la a0, pf16+120
    call fill
    li a1, 0
    li t1, 64
    vsetvli a2, t1, e16, m8, ta, ma
    la a3, pf16
    flh fa0, 1008(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfclass.v v8, v24, v0.t
    call check
    la a0, pf16+320
    call fill
    li a1, 1354216763
    li t1, 4
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 952(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfncvt.rod.f.f.w v13, v24, v0.t
    call check
    la a0, pf16+456
    call fill
    li a1, 4294967295
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 672(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfmsub.vf v13, fa0, v15, v0.t
    call check
    la a0, pf16+472
    call fill
    li a1, 1
    li t1, 32
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 64(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmsub.vv v28, v24, v8, v0.t
    call check
    la a0, pf16+520
    call fill
    li a1, 3529129723
    li t1, 32
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 544(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmax.vf v0, v24, fa0
    call check
    la a0, pf16+224
    call fill
    li a1, 2340999713
    li t1, 35
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 304(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfneg.v v16, v12
    call check
    la a0, pf32+392
    call fill
    li a1, 318915228
    li t1, 10
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 776(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwcvt.x.f.v v16, v10
    call check
    la a0, pf16+240
    call fill
    li a1, 1422961611
    li t1, 15
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 624(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwmsac.vf v0, fa0, v12
    call check
    la a0, pf16+432
    call fill
    li a1, 2147483647
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 368(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfredmin.vs v4, v11, v4
    call check
    la a0, pf32+1016
    call fill
    li a1, 50
    li t1, 16
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 672(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfncvt.rtz.xu.f.w v8, v16, v0.t
    call check
    la a0, pf16+424
    call fill
    li a1, 41
    li t1, 61
    vsetvli a2, t1, e16, m8, ta, ma
    la a3, pf16
    flh fa0, 1000(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfsub.vf v8, v8, fa0
    call check
    la a0, pf16+472
    call fill
    li a1, 1
    li t1, 32
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 592(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfsgnj.vv v28, v4, v0
    call check
    la a0, pf16+440
    call fill
    li a1, 3871744866
    li t1, 19
    vsetvli a2, t1, e16, m2, ta, ma
    la a3, pf16
    flh fa0, 544(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfredmax.vs v7, v4, v30
    call check
    la a0, pf16+296
    call fill
    li a1, 2147483648
    li t1, 1
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 800(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwredosum.vs v10, v20, v23, v0.t
    call check
    la a0, pf16+136
    call fill
    li a1, 1
    li t1, 8
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 208(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfmadd.vf v3, fa0, v2
    call check
    la a0, pf32+280
    call fill
    li a1, 3342191538
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 520(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwadd.wv v17, v0, v24, v0.t
    call check
    la a0, pf16+96
    call fill
    li a1, 26
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 944(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfmacc.vv v24, v12, v8, v0.t
    call check
    la a0, pf16+56
    call fill
    li a1, 35
    li t1, 11
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 264(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfrec7.v v11, v22
    call check
    la a0, pf16+160
    call fill
    li a1, 2915582304
    li t1, 35
    vsetvli a2, t1, e16, m4, ta, ma
    la a3, pf16
    flh fa0, 984(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmax.vf v20, v0, fa0
    call check
    la a0, pf16+1000
    call fill
    li a1, 10
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 176(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwcvt.xu.f.v v3, v2
    call check
    la a0, pf32+104
    call fill
    li a1, 0
    li t1, 7
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 584(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwcvt.x.f.v v6, v19
    call check
    la a0, pf16+448
    call fill
    li a1, 2147483648
    li t1, 3
    vsetvli a2, t1, e16, m1, ta, ma
    la a3, pf16
    flh fa0, 976(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfsub.vf v8, v23, fa0
    call check
    la a0, pf16+448
    call fill
    li a1, 62
    li t1, 64
    vsetvli a2, t1, e16, m8, ta, ma
    la a3, pf16
    flh fa0, 936(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfsqrt.v v16, v16
    call check
    la a0, pf16+456
    call fill
    li a1, 1369245534
    li t1, 0
    vsetvli a2, t1, e16, mf2, ta, ma
    la a3, pf16
    flh fa0, 392(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfwnmacc.vf v30, fa0, v9
    call check
    la a0, pf32+496
    call fill
    li a1, 968808215
    li t1, 2
    vsetvli a2, t1, e16, mf4, ta, ma
    la a3, pf16
    flh fa0, 96(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfwcvt.x.f.v v22, v14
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

pf16:
    .word 803045376, 20036, 3605104220, 825227284, 4262168076, 4227891200, 4205673545, 2192833536
    .word 81459892, 3489660928, 2066481601, 967882832, 4227922944, 4261936525, 1000953411, 3489676800
    .word 3147955727, 3386998101, 4227915577, 3011181403, 4227890690, 4227911168, 18944, 1025423477
    .word 1514884638, 3057715609, 3938471548, 2080393293, 2268136295, 4240177576, 2167832576, 2147548672
    .word 1048607744, 2114749658, 2892825324, 2114418940, 3173220352, 4176851154, 4227890665, 2230060186
    .word 3321938688, 2147485671, 2281504821, 4243052985, 2080426594, 1157677512, 2114093056, 2094727873
    .word 2260355754, 3238069490, 4227870853, 69223828, 4231202489, 63863808, 3117742701, 4261795799
    .word 2080407987, 2080047104, 4227859172, 3653008203, 3415963696, 2102382592, 1530938496, 3042279424
    .word 2147485057, 4168047196, 112884736, 3512855707, 2113502667, 29095973, 2291039247, 961084942
    .word 2074409831, 1291847429, 2220260352, 2147514755, 855954681, 1462664455, 778009488, 3389029525
    .word 2232253097, 3431005475, 4212292608, 2256343249, 2080439769, 51248128, 1297776988, 2192869240
    .word 2216197503, 1040247449, 1425394368, 2147548682, 2192768000, 2147515777, 1376026118, 2094381771
    .word 4262212497, 1079836600, 2210365440, 2114684395, 30407052, 4174643986, 4211196460, 4185783820
    .word 1096335632, 1467483462, 23512222, 81277185, 2232777728, 1184782808, 3078575620, 79770298
    .word 2114976312, 1335065600, 2897609853, 134084840, 2052357646, 117212571, 1417545479, 2084392064
    .word 26607616, 1226294656, 3630365159, 1208024584, 3539992819, 1149257984, 32768, 3362805872
    .word 54724288, 2231172096, 2080439194, 2114386944, 2091875683, 3807115541, 830666976, 4238474766
    .word 3463872011, 910229504, 2234337716, 1124123064, 1166430753, 2104739200, 4260839116, 2109800723
    .word 1114687731, 2267595723, 4242881860, 55181312, 2114091908, 3183427983, 1359009637, 2113011210
    .word 3531636163, 1341160448, 2113962762, 4227906816, 3397418173, 1139408931, 4074949253, 2083519995
    .word 1048608269, 1443921412, 4262316851, 2170815118, 79395840, 2088205835, 1521745920, 2091383741
    .word 4260084034, 2147528185, 3137240064, 4227858432, 3009839889, 2094465024, 2886160226, 3204940747
    .word 2080439818, 2855157248, 2172617208, 97352704, 3557542272, 4171530268, 2232024079, 3190261440
    .word 2109721600, 3399452670, 4250218763, 2147514755, 3481318791, 2114320616, 4171085016, 32266
    .word 2147515913, 2088631737, 2080439296, 4199044635, 2268446875, 2052880563, 106444926, 4261921814
    .word 2080439296, 111443968, 981324685, 2936885881, 2245839948, 2170542613, 2277308803, 4262067717
    .word 3360946428, 107830177, 32996352, 4237262348, 2114764768, 2147483648, 2062089697, 2080389291
    .word 1094080183, 573634678, 2114357199, 2082814603, 4262058769, 4262035535, 2055986354, 4214914566
    .word 1539819751, 4227910016, 1085209979, 2080456320, 4261706979, 2114237931, 905477120, 3478977991
    .word 2825094140, 3501917169, 32768, 2073951232, 1406500362, 1296678400, 2147515392, 4217806947
    .word 1155221357, 3170926080, 2243088465, 133626425, 2048800083, 65036, 2114618492, 2105376271
    .word 4261772359, 2273330094, 4261550682, 3520855391, 2114733533, 1098962295, 2079310470, 154327076
    .word 4227907584, 899760000, 2147532909, 3007666962, 4234935811, 2209204030, 3305176002, 2147535526
    .word 82771469, 4261957395, 95498457, 4261969063, 3321920512, 2218624895, 2233760768, 1367361320
    .word 68454618, 3612128340, 54688768, 2113141941, 119667712, 3271589384, 2894658569, 3337518499
    .word 1009136656, 2095169664, 2271752668, 2114934656, 2217785900, 2098187392, 3027076993, 2147503313
    .word 2087178190, 2205583069, 112295970, 3607282948, 99795090, 1495816885, 3179332775, 4227875503
    .word 2216328401, 1475183782, 2245771374, 2147533391, 50373, 2080407552, 1283521953, 4237625029
    .word 64727, 4217896403, 900955649, 2032534493, 2065532517, 2114321408, 52691, 2901985959
    .word 1265728955, 2147509415, 3305123790, 84803853, 41253888, 1111030773, 46005760, 2223438848
    .word 3013507464, 3387686354, 3145267922, 4262100481, 2147548229, 4261464586, 4227923087, 4165680623
    .word 2114970401, 3865239, 2147529017, 2080397475, 79854092, 1246067020, 1040200223, 1316272171
    .word 4172806238, 1249935823, 2179923968, 2250407434, 1333830601, 3604474189, 2102639755, 2113961487
    .word 2034222592, 2147503360, 2091515061, 2094136320, 64637, 4262150103, 2147503507, 3184147001
    .word 2172925341, 2734587904, 3113712640, 2080428879, 104286752, 3053826434, 39386455, 2303887355
    .word 2147539894, 4204395520, 1268, 2047739889, 1489863440, 2613426346, 3412284407, 3060628480
    .word 1182809139, 4257709583, 3345925350, 2228075204, 2147548683, 3889920627, 2108521193, 50432
    .word 1402329110, 4227890691, 1291865043, 4227906864, 24313856, 4194818059, 950960128, 2953315316
    .word 1416378434, 3254826535, 2155433600, 4227876516, 3305175133, 1224737071, 2227437568, 2080374784
    .word 2242733677, 2036169995, 3506459264, 3486776649, 2021358799, 64512, 4262218281, 1402109449
    .word 3229109393, 1291878400, 4197170304, 3514891264, 2114945959, 888601600, 1313015782, 4247224320
    .word 90128384, 2114268792, 3430994176, 2193769216, 922037833, 2070117896, 874294527, 3608805376
    .word 75627521, 3308715528, 2217890791, 4257415630, 3215938159, 4221612741, 2147501312, 5097506
    .word 4222582784, 4261445045, 1354662195, 4261838347, 1064764733, 950437428, 17857541, 2147517339
    .word 3179338045, 77606185, 32288768, 1593425298, 2191392211, 944242182, 2164229360, 2114867840
    .word 4175592593, 54690234, 1873149952, 2171043840, 1237212194, 2272655860, 2110913133, 2264169472
    .word 3881649668, 2221048702, 1107330520, 1468234841, 1937127067, 3486580736, 67833490, 4251679935
    .word 1413463939, 4227923109, 1375795854, 4227869900, 2080405685, 54722560, 2114813454, 1768770045
    .word 4261627967, 2206521540, 15647817, 1333252165, 2960444928, 3097230336, 2113093036, 2114547454
    .word 4251254784, 3636185439, 1174436864, 3229630848, 3170944446, 1136676428, 831, 2110062592
    .word 66043106, 3414228063, 1187691003, 4227891973, 4262232064, 3229658689, 1388215311, 4176098720
    .word 4227879808, 55297472, 4171431431, 33320, 2147515392, 1432308391, 3499934592, 1429963286
    .word 1006644976, 3277226334, 989658112, 129137664, 996441088, 3146142891, 2157140494, 1376844
    .word 4245795929, 3196067891, 2239694954, 3052993737, 1400929796, 1015055501, 1359216129, 4262120276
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
mem:
    .word 1183047187, 533764007, 2991827700, 2294181933, 2371207502, 1130831552, 1339337044, 1813351732
    .word 346888832, 4292832705, 3489025111, 2442028176, 2922451517, 655459215, 2470426589, 2785619108
    .word 2296778641, 276380866, 3626143358, 1038329074, 3838993709, 862822749, 2542664363, 2612309291
    .word 1643229322, 3462911298, 986951604, 3973403363, 4129936856, 1068593465, 176173569, 901919974
    .word 311799745, 205546900, 2814779260, 3953364884, 3886271541, 106568980, 2909852961, 2971147700
    .word 3556167824, 1793918099, 3068017129, 589376234, 3885150339, 3854952800, 235221397, 251979725
    .word 2488697257, 985644760, 2568615892, 3627156951, 354360997, 1978160667, 1235229451, 3990182227
    .word 2997744001, 2941827354, 2183038602, 200299127, 895809803, 1236638242, 2799893101, 2536925461
    .word 1291356863, 4016938176, 1544654433, 1920353433, 2678898672, 2807793805, 2611106995, 2065092699
    .word 1469485437, 2099716189, 644706734, 727890207, 3789079716, 4180219975, 4117351081, 226938974
    .word 2744371863, 708406889, 1290836901, 4006206030, 3644187109, 3147870329, 1659043694, 2250473209
    .word 1425382938, 847181347, 986125869, 2861583092, 3864624323, 1060601324, 521632940, 3349681679
    .word 1320788309, 2393838742, 1514950562, 1172948331, 302182532, 3552108512, 932713029, 628879763
    .word 2996919848, 4181044270, 200513029, 1564192579, 1008226822, 373006626, 1841725332, 2542360176
    .word 1895592602, 2911715382, 163463570, 3053741787, 3560415723, 2333971343, 1844225298, 1701556747
    .word 3544417549, 3805899532, 2768295126, 1937065277, 1969991507, 1828292188, 4275009376, 454072725
    .word 2432163937, 3384433704, 2306054663, 3256361901, 1539666612, 573449329, 575557822, 671068541
    .word 2661949521, 2986919122, 2461497459, 2968404684, 2987583627, 776906349, 3936347372, 3955927407
    .word 4271231481, 1678633033, 3477570535, 1623629518, 508543601, 1910884370, 790511470, 1356674573
    .word 1671392358, 2239623483, 4025254921, 2002140062, 1831518522, 3654637634, 2469354440, 3261410096
    .word 2755304067, 2256929533, 1490979281, 1790910271, 3712351214, 343607714, 3646296654, 2259566080
    .word 4235622302, 4176163307, 3185150436, 982703926, 3442654991, 2749028098, 2618054928, 3426446322
    .word 197941160, 815408310, 1160336166, 1624409209, 3180449913, 3451195663, 1649659643, 1805385780
    .word 1051289923, 2340451174, 1206334641, 2109408649, 2790191753, 4242858893, 254666277, 430772397
    .word 1135673647, 2054794719, 442854501, 2961694220, 1235311781, 161469183, 807362641, 1156973088
    .word 2214858845, 1865663111, 3905574147, 2524832876, 4113623369, 3289812054, 891945233, 127040659
    .word 2283243354, 262860157, 2152923717, 42709263, 2366669251, 2879180003, 1378185703, 2772995088
    .word 2531335139, 4100519177, 2010038921, 3242086668, 1061639603, 1886791593, 380677813, 760305758
    .word 2088935723, 1510278911, 884371133, 2150646021, 3006637097, 3219925219, 1508061192, 3628933218
    .word 3143739712, 623896749, 1781369054, 2647401719, 4072069965, 3084527457, 1328247028, 2817198871
    .word 2560241371, 115084624, 2297165025, 3819148103, 3729749245, 1518140921, 1053710966, 138433611
    .word 1467325551, 899779508, 2258434871, 2795941128, 4240433218, 3241430718, 791526767, 3507676644
    .word 3101011779, 3210916511, 613506364, 1993296337, 3082593290, 2735680101, 3641182464, 450565567
    .word 167572935, 3499682655, 2725620050, 3718312027, 1175614920, 1552716251, 2092993874, 3271894455
    .word 3235995038, 3167055307, 2579931542, 3254254578, 2003837057, 2258974267, 3889682940, 777699783
    .word 3190106041, 3245591301, 2791700314, 259943959, 237593458, 3557560555, 2515332907, 3348248654
    .word 474376371, 3435363890, 1409600845, 839726599, 3647413029, 2144602059, 1162988501, 3787580819
    .word 410401876, 1716842620, 212428575, 925721581, 352081775, 2246311090, 2882288714, 10725928
    .word 2738020365, 3311878711, 392871213, 2999163552, 2000373073, 2330004362, 1831176931, 1928219916
    .word 1419113543, 954874331, 2170426452, 4097095463, 2193880566, 2348549606, 216525336, 1751323682
    .word 4114798192, 1431193840, 2346074710, 3863866496, 1296230809, 3479038784, 1237054231, 1403479356
    .word 3102994643, 4043687914, 2737407164, 3729096346, 1027032103, 2892117151, 1990017057, 472867882
    .word 2063171367, 2783195975, 149913912, 2103523652, 1925911176, 1320061087, 2134711453, 3830731241
    .word 3664751633, 3893566375, 4251878231, 2908256291, 2574365820, 3369890544, 2665065462, 1262699316
    .word 2802585997, 2717143273, 1244774215, 1399694614, 1765510246, 4151905946, 1036275988, 1348064314
    .word 4120637027, 1370348042, 81495423, 4087506118, 902687176, 1724147184, 1985483950, 3727723586
    .word 3891454293, 2588547618, 2683838722, 2943021723, 3076274793, 3157027953, 3797540439, 205740817
    .word 450311728, 4035928205, 918989078, 2770873013, 89130065, 2674420565, 732400031, 578029631
    .word 2606157451, 1922216188, 2797852924, 1121787657, 2081428621, 3975050002, 2486411912, 2013354616
    .word 2719963039, 134569743, 3634716657, 875847323, 3661262508, 560820641, 4058812446, 2942207119
    .word 2491662037, 3436487948, 389574004, 1500470164, 342655034, 1467120084, 1035266453, 3037156629
    .word 2796244357, 3097764130, 2593382540, 3080288979, 176616710, 1986763053, 1313068488, 861120483
    .word 2743686886, 293776453, 1246105070, 3537281033, 92593047, 95932757, 4159958701, 2036915021
    .word 2606600803, 2448898101, 3376522370, 2925538307, 3303802219, 741542418, 2499976589, 2378143763
    .word 2190150411, 3516079586, 2669580682, 1040241758, 1676530503, 1491257188, 1114557511, 2128130147
    .word 2058410432, 3481915120, 1932487771, 766822353, 2705444018, 3018641653, 1517861527, 3803391247
    .word 1125246539, 1152844021, 1110445354, 3533103410, 1527647121, 1103739110, 1767466979, 3288314586
    .word 1319297677, 1576777671, 592953716, 3450716301, 260742838, 536799134, 3150868034, 2107126470
    .word 2599120883, 2353584215, 1519520072, 3737192152, 3011968376, 1551169445, 2916000866, 863616186
    .word 1930388409, 2680593973, 3936495083, 3895321413, 3332223041, 4261369366, 4064356509, 1124443281
    .word 1472539047, 3138334110, 1285307368, 2452660377, 299702452, 2095594351, 51894106, 2548721671
    .word 1401029850, 437583013, 1256694750, 2149177026, 654516980, 1637304229, 496901092, 3250717638
    .word 3160404483, 326891413, 2418717343, 616729760, 2127694300, 2047150860, 2133316580, 1384025433
    .word 1968677802, 2719289617, 895029978, 3871595667, 1313412592, 3110307509, 1683068504, 1099631453
.bss
.balign 64
dump: .space 512

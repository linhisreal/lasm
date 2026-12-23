.text
.globl _start
_start:
    addi sp, sp, -16
    la a0, pf32+288
    call fill
    li a1, 28
    li t1, 11
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 208(a3)
    vfsgnj.vf v21, v1, fa0
    call check
    la a0, pf32+8
    call fill
    li a1, 4294967295
    li t1, 64
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 312(a3)
    vfmul.vv v24, v24, v24
    call check
    la a0, pf64+608
    call fill
    li a1, 2618661841
    li t1, 2
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 624(a3)
    vfmax.vv v0, v16, v16
    call check
    la a0, pf64+872
    call fill
    li a1, 2652033760
    li t1, 19
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 360(a3)
    vfrsub.vf v24, v20, fa0, v0.t
    call check
    la a0, pf32+464
    call fill
    li a1, 1
    li t1, 8
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 112(a3)
    vfadd.vv v5, v13, v3
    call check
    la a0, pf32+504
    call fill
    li a1, 821450227
    li t1, 32
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 832(a3)
    vfwcvt.f.f.v v8, v20
    call check
    la a0, pf64+672
    call fill
    li a1, 48
    li t1, 11
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 72(a3)
    vfcvt.xu.f.v v28, v18, v0.t
    call check
    la a0, pf32+320
    call fill
    li a1, 2147483648
    li t1, 4
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 1008(a3)
    vfmacc.vf v26, fa0, v8
    call check
    la a0, pf32+848
    call fill
    li a1, 2815143666
    li t1, 0
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 320(a3)
    vfncvt.f.x.w v5, v22, v0.t
    call check
    la a0, pf32+424
    call fill
    li a1, 1116360159
    li t1, 8
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 592(a3)
    vfcvt.f.xu.v v20, v4, v0.t
    call check
    la a0, pf32+8
    call fill
    li a1, 2147483647
    li t1, 0
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 744(a3)
    vfmadd.vv v10, v20, v30
    call check
    la a0, pf64+960
    call fill
    li a1, 4294967295
    li t1, 5
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 800(a3)
    flw fa0, 0(a3)
    vmfle.vv v10, v24, v24
    call check
    la a0, pf64+936
    call fill
    li a1, 1321867227
    li t1, 8
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 984(a3)
    vfcvt.f.x.v v16, v18, v0.t
    call check
    la a0, pf64+928
    call fill
    li a1, 3766396564
    li t1, 16
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 912(a3)
    vfdiv.vf v24, v24, fa0
    call check
    la a0, pf32+920
    call fill
    li a1, 609600809
    li t1, 8
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 504(a3)
    vfredusum.vs v29, v13, v28, v0.t
    call check
    la a0, pf64+120
    call fill
    li a1, 4294967295
    li t1, 35
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 344(a3)
    vfnmacc.vf v8, fa0, v0
    call check
    la a0, pf32+128
    call fill
    li a1, 37
    li t1, 35
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 472(a3)
    vfcvt.rtz.xu.f.v v28, v16
    call check
    la a0, pf64+24
    call fill
    li a1, 1
    li t1, 11
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 560(a3)
    vfadd.vf v20, v4, fa0, v0.t
    call check
    la a0, pf32+584
    call fill
    li a1, 3737496326
    li t1, 7
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 104(a3)
    vfnmacc.vf v4, fa0, v18, v0.t
    call check
    la a0, pf32+24
    call fill
    li a1, 2147483647
    li t1, 22
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 944(a3)
    vfsgnjx.vv v20, v16, v12
    call check
    la a0, pf32+664
    call fill
    li a1, 2695375624
    li t1, 35
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 1000(a3)
    vfneg.v v0, v0
    call check
    la a0, pf32+256
    call fill
    li a1, 2147483647
    li t1, 2
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 168(a3)
    vfredosum.vs v31, v25, v6
    call check
    la a0, pf64+592
    call fill
    li a1, 30
    li t1, 27
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 592(a3)
    vfmsac.vf v16, fa0, v0, v0.t
    call check
    la a0, pf64+672
    call fill
    li a1, 2147483647
    li t1, 35
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 576(a3)
    vfncvt.rtz.x.f.w v24, v16, v0.t
    call check
    la a0, pf32+448
    call fill
    li a1, 1
    li t1, 19
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 520(a3)
    vfsgnjn.vf v18, v14, fa0
    call check
    la a0, pf32+352
    call fill
    li a1, 1006703017
    li t1, 35
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 752(a3)
    vfcvt.x.f.v v0, v24
    call check
    la a0, pf32+840
    call fill
    li a1, 0
    li t1, 19
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 984(a3)
    vfwnmacc.vf v28, fa0, v2, v0.t
    call check
    la a0, pf32+216
    call fill
    li a1, 4294967295
    li t1, 32
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 360(a3)
    fld fa0, 8(a3)
    vfrec7.v v24, v28, v0.t
    call check
    la a0, pf64+408
    call fill
    li a1, 1
    li t1, 7
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 80(a3)
    vfsqrt.v v3, v6
    call check
    la a0, pf64+120
    call fill
    li a1, 2147483647
    li t1, 11
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 888(a3)
    vfwnmsac.vf v10, fa0, v16, v0.t
    call check
    la a0, pf32+928
    call fill
    li a1, 1015051685
    li t1, 9
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 152(a3)
    vfncvt.rtz.xu.f.w v6, v8, v0.t
    call check
    la a0, pf32+896
    call fill
    li a1, 1940868834
    li t1, 27
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 624(a3)
    fld fa0, 8(a3)
    vfmsub.vf v16, fa0, v8
    call check
    la a0, pf64+24
    call fill
    li a1, 4294967295
    li t1, 16
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 184(a3)
    vfmsub.vf v16, fa0, v28
    call check
    la a0, pf32+224
    call fill
    li a1, 4294967295
    li t1, 3
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 752(a3)
    vfcvt.f.xu.v v24, v13, v0.t
    call check
    la a0, pf32+888
    call fill
    li a1, 2147483648
    li t1, 4
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 40(a3)
    vfmin.vv v29, v25, v6
    call check
    la a0, pf64+304
    call fill
    li a1, 1
    li t1, 1
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 840(a3)
    vfwadd.vf v5, v7, fa0
    call check
    la a0, pf64+304
    call fill
    li a1, 4294967295
    li t1, 7
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 928(a3)
    vfslide1down.vf v14, v2, fa0, v0.t
    call check
    la a0, pf64+272
    call fill
    li a1, 530708482
    li t1, 2
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 344(a3)
    vmfne.vv v23, v28, v20
    call check
    la a0, pf32+864
    call fill
    li a1, 2379645541
    li t1, 4
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 672(a3)
    fld fa0, 8(a3)
    vfnmacc.vf v8, fa0, v17, v0.t
    call check
    la a0, pf64+624
    call fill
    li a1, 1
    li t1, 8
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 392(a3)
    vfmadd.vf v26, fa0, v2
    call check
    la a0, pf32+888
    call fill
    li a1, 4294967295
    li t1, 8
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 616(a3)
    vfmsub.vv v11, v25, v8
    call check
    la a0, pf64+704
    call fill
    li a1, 12
    li t1, 8
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 872(a3)
    vmfle.vv v7, v4, v0
    call check
    la a0, pf32+776
    call fill
    li a1, 122787513
    li t1, 49
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 304(a3)
    vfredmax.vs v1, v8, v6, v0.t
    call check
    la a0, pf32+736
    call fill
    li a1, 1
    li t1, 8
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 784(a3)
    vfsgnjn.vf v21, v24, fa0
    call check
    la a0, pf32+424
    call fill
    li a1, 663739037
    li t1, 13
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 24(a3)
    vfsgnj.vv v16, v8, v16
    call check
    la a0, pf64+640
    call fill
    li a1, 667950610
    li t1, 8
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 216(a3)
    vfmax.vf v12, v12, fa0, v0.t
    call check
    la a0, pf64+464
    call fill
    li a1, 4294967295
    li t1, 19
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 200(a3)
    vfwcvt.xu.f.v v8, v6, v0.t
    call check
    la a0, pf64+760
    call fill
    li a1, 2879806822
    li t1, 8
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 208(a3)
    vmfne.vv v10, v0, v6, v0.t
    call check
    la a0, pf64+520
    call fill
    li a1, 17
    li t1, 7
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 376(a3)
    vfsub.vf v24, v8, fa0
    call check
    la a0, pf64+416
    call fill
    li a1, 27
    li t1, 35
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 440(a3)
    vfwnmacc.vv v16, v24, v12
    call check
    la a0, pf32+600
    call fill
    li a1, 1
    li t1, 67
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 424(a3)
    vfmv.s.f v16, fa0
    call check
    la a0, pf64+248
    call fill
    li a1, 3713153745
    li t1, 8
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 792(a3)
    vfwsub.vf v18, v2, fa0
    call check
    la a0, pf64+480
    call fill
    li a1, 1
    li t1, 3
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 544(a3)
    vfsgnjx.vv v11, v24, v23, v0.t
    call check
    la a0, pf64+744
    call fill
    li a1, 1
    li t1, 4
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 760(a3)
    vfclass.v v4, v6
    call check
    la a0, pf32+512
    call fill
    li a1, 3953073250
    li t1, 16
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 848(a3)
    vmflt.vf v25, v28, fa0
    call check
    la a0, pf32+984
    call fill
    li a1, 1
    li t1, 35
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 272(a3)
    vfmv.v.f v8, fa0
    call check
    la a0, pf32+760
    call fill
    li a1, 1765800827
    li t1, 8
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 376(a3)
    vfmv.v.f v18, fa0
    call check
    la a0, pf64+656
    call fill
    li a1, 2147483647
    li t1, 6
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 968(a3)
    vfmadd.vf v20, fa0, v12
    call check
    la a0, pf64+120
    call fill
    li a1, 589395728
    li t1, 18
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 704(a3)
    vfmacc.vf v8, fa0, v8
    call check
    la a0, pf64+136
    call fill
    li a1, 2767250977
    li t1, 1
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 512(a3)
    vfrdiv.vf v2, v14, fa0
    call check
    la a0, pf64+304
    call fill
    li a1, 3305488575
    li t1, 21
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 136(a3)
    vfmacc.vv v16, v0, v24
    call check
    la a0, pf32+8
    call fill
    li a1, 4294967295
    li t1, 0
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 160(a3)
    vfnmadd.vf v31, fa0, v16, v0.t
    call check
    la a0, pf64+48
    call fill
    li a1, 2147483647
    li t1, 4
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 608(a3)
    vfmacc.vv v31, v11, v23
    call check
    la a0, pf64+304
    call fill
    li a1, 1
    li t1, 32
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 272(a3)
    vfnmadd.vv v8, v0, v16, v0.t
    call check
    la a0, pf32+216
    call fill
    li a1, 2728924422
    li t1, 4
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 504(a3)
    vfslide1up.vf v30, v0, fa0
    call check
    la a0, pf32+608
    call fill
    li a1, 4294967295
    li t1, 1
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 408(a3)
    vfwadd.wf v12, v24, fa0
    call check
    la a0, pf64+400
    call fill
    li a1, 4294967295
    li t1, 16
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 32(a3)
    vfwnmsac.vv v16, v24, v28
    call check
    la a0, pf64+648
    call fill
    li a1, 7538369
    li t1, 5
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 440(a3)
    vfnmacc.vf v16, fa0, v16, v0.t
    call check
    la a0, pf64+16
    call fill
    li a1, 4051203063
    li t1, 4
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 904(a3)
    vfwmsac.vf v28, fa0, v16
    call check
    la a0, pf64+944
    call fill
    li a1, 2147483648
    li t1, 13
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 968(a3)
    vfrdiv.vf v24, v24, fa0
    call check
    la a0, pf64+48
    call fill
    li a1, 4142035023
    li t1, 3
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 360(a3)
    vfmv.f.s fa0, v6
    addi a4, sp, 0
    fsd fa0, 0(a4)
    lw a1, 0(a4)
    lw a4, 4(a4)
    xor a1, a1, a4
    call check
    la a0, pf32+632
    call fill
    li a1, 2147483647
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 600(a3)
    vfmul.vv v18, v7, v3, v0.t
    call check
    la a0, pf32+280
    call fill
    li a1, 1
    li t1, 4
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 176(a3)
    vfmax.vv v17, v8, v28, v0.t
    call check
    la a0, pf32+112
    call fill
    li a1, 4294967295
    li t1, 16
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 984(a3)
    vfmv.s.f v28, fa0
    call check
    la a0, pf32+960
    call fill
    li a1, 26
    li t1, 7
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 152(a3)
    vfwnmacc.vv v3, v2, v25
    call check
    la a0, pf64+392
    call fill
    li a1, 19
    li t1, 22
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 480(a3)
    vfnmacc.vf v8, fa0, v8
    call check
    la a0, pf32+144
    call fill
    li a1, 3185065772
    li t1, 6
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 512(a3)
    vfncvt.x.f.w v3, v14
    call check
    la a0, pf32+560
    call fill
    li a1, 1464109685
    li t1, 19
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 424(a3)
    vfsqrt.v v24, v12, v0.t
    call check
    la a0, pf64+912
    call fill
    li a1, 2244421860
    li t1, 35
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 680(a3)
    vfncvt.f.x.w v28, v16
    call check
    la a0, pf64+672
    call fill
    li a1, 3193480628
    li t1, 32
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 664(a3)
    vfnmacc.vv v24, v24, v0, v0.t
    call check
    la a0, pf64+192
    call fill
    li a1, 4294967295
    li t1, 16
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 904(a3)
    vfsqrt.v v12, v28
    call check
    la a0, pf32+248
    call fill
    li a1, 30
    li t1, 17
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 904(a3)
    vfmv.f.s fa0, v28
    addi a4, sp, 0
    fmv.x.w a1, fa0
    call check
    la a0, pf64+512
    call fill
    li a1, 2147483648
    li t1, 4
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 608(a3)
    vfsub.vf v12, v24, fa0, v0.t
    call check
    la a0, pf64+976
    call fill
    li a1, 2736960199
    li t1, 4
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 688(a3)
    vfsgnj.vv v15, v0, v20, v0.t
    call check
    la a0, pf64+872
    call fill
    li a1, 1979991050
    li t1, 16
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 880(a3)
    vfncvt.rtz.x.f.w v2, v28, v0.t
    call check
    la a0, pf64+408
    call fill
    li a1, 381730823
    li t1, 19
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 496(a3)
    vfnmadd.vv v16, v24, v0
    call check
    la a0, pf64+192
    call fill
    li a1, 47429085
    li t1, 8
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 992(a3)
    vmfeq.vv v24, v4, v28
    call check
    la a0, pf32+608
    call fill
    li a1, 1
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 256(a3)
    vfmsac.vf v10, fa0, v15
    call check
    la a0, pf64+760
    call fill
    li a1, 0
    li t1, 15
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 912(a3)
    vfnmadd.vv v24, v8, v4
    call check
    la a0, pf64+272
    call fill
    li a1, 2147483648
    li t1, 5
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 808(a3)
    vmfne.vf v11, v28, fa0, v0.t
    call check
    la a0, pf32+888
    call fill
    li a1, 2147483648
    li t1, 16
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 304(a3)
    vfwsub.vv v0, v16, v22
    call check
    la a0, pf64+1016
    call fill
    li a1, 362171668
    li t1, 2
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 968(a3)
    vfmax.vf v16, v16, fa0
    call check
    la a0, pf32+248
    call fill
    li a1, 2147483648
    li t1, 8
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 560(a3)
    vfnmadd.vv v5, v0, v14
    call check
    la a0, pf32+448
    call fill
    li a1, 2147483648
    li t1, 15
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 352(a3)
    vfwcvt.rtz.xu.f.v v24, v16
    call check
    la a0, pf64+464
    call fill
    li a1, 4116932360
    li t1, 5
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 688(a3)
    vfwadd.vf v18, v30, fa0
    call check
    la a0, pf32+8
    call fill
    li a1, 7
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 552(a3)
    vfcvt.rtz.xu.f.v v5, v16, v0.t
    call check
    la a0, pf32+136
    call fill
    li a1, 2147483648
    li t1, 32
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 984(a3)
    vfmadd.vv v20, v12, v24
    call check
    la a0, pf64+88
    call fill
    li a1, 3847162612
    li t1, 30
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 696(a3)
    vfcvt.f.xu.v v24, v8, v0.t
    call check
    la a0, pf64+656
    call fill
    li a1, 2147483648
    li t1, 1
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 512(a3)
    vfredosum.vs v20, v16, v2
    call check
    la a0, pf32+64
    call fill
    li a1, 4294967295
    li t1, 16
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 80(a3)
    vfcvt.x.f.v v14, v30, v0.t
    call check
    la a0, pf64+448
    call fill
    li a1, 2147483648
    li t1, 20
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 24(a3)
    vfmacc.vf v16, fa0, v8, v0.t
    call check
    la a0, pf64+616
    call fill
    li a1, 1305949589
    li t1, 15
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 368(a3)
    vfmacc.vf v8, fa0, v0
    call check
    la a0, pf32+600
    call fill
    li a1, 49
    li t1, 23
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 984(a3)
    vfwcvt.x.f.v v0, v20
    call check
    la a0, pf32+680
    call fill
    li a1, 3923514803
    li t1, 11
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 760(a3)
    vfsqrt.v v8, v26
    call check
    la a0, pf64+664
    call fill
    li a1, 2147483647
    li t1, 19
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 880(a3)
    vfmax.vv v28, v0, v12, v0.t
    call check
    la a0, pf64+360
    call fill
    li a1, 4290851456
    li t1, 0
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 968(a3)
    vfmin.vf v30, v1, fa0, v0.t
    call check
    la a0, pf32+952
    call fill
    li a1, 2147483648
    li t1, 8
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 304(a3)
    vmfge.vf v29, v20, fa0, v0.t
    call check
    la a0, pf32+552
    call fill
    li a1, 419550165
    li t1, 5
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 208(a3)
    vfcvt.rtz.x.f.v v31, v10
    call check
    la a0, pf32+600
    call fill
    li a1, 0
    li t1, 64
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 216(a3)
    vfmsub.vv v8, v16, v8
    call check
    la a0, pf64+432
    call fill
    li a1, 2317941044
    li t1, 15
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 768(a3)
    flw fa0, 0(a3)
    vfsgnj.vv v16, v8, v28, v0.t
    call check
    la a0, pf64+976
    call fill
    li a1, 4294967295
    li t1, 8
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 704(a3)
    vfmacc.vf v12, fa0, v16, v0.t
    call check
    la a0, pf32+424
    call fill
    li a1, 2147483648
    li t1, 16
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 576(a3)
    vfsgnj.vv v16, v16, v4, v0.t
    call check
    la a0, pf32+832
    call fill
    li a1, 4248110032
    li t1, 35
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 216(a3)
    vfwcvt.rtz.x.f.v v0, v28
    call check
    la a0, pf32+616
    call fill
    li a1, 53
    li t1, 32
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 248(a3)
    vfadd.vf v16, v24, fa0, v0.t
    call check
    la a0, pf64+120
    call fill
    li a1, 1816394957
    li t1, 32
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 584(a3)
    vfnmadd.vf v24, fa0, v0
    call check
    la a0, pf32+888
    call fill
    li a1, 1
    li t1, 64
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 944(a3)
    vfmacc.vf v0, fa0, v8
    call check
    la a0, pf32+720
    call fill
    li a1, 0
    li t1, 56
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 256(a3)
    vfclass.v v24, v16
    call check
    la a0, pf32+576
    call fill
    li a1, 4294967295
    li t1, 3
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 328(a3)
    vmfeq.vf v10, v6, fa0
    call check
    la a0, pf64+392
    call fill
    li a1, 0
    li t1, 4
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 680(a3)
    vfwsub.wf v24, v12, fa0
    call check
    la a0, pf64+992
    call fill
    li a1, 2147483647
    li t1, 8
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 624(a3)
    vfsgnj.vf v16, v4, fa0, v0.t
    call check
    la a0, pf32+840
    call fill
    li a1, 2147483648
    li t1, 4
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 104(a3)
    vfwnmsac.vf v10, fa0, v16
    call check
    la a0, pf64+552
    call fill
    li a1, 2147483647
    li t1, 4
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 880(a3)
    vfwmacc.vf v13, fa0, v3
    call check
    la a0, pf64+840
    call fill
    li a1, 2753591088
    li t1, 6
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 880(a3)
    vfslide1up.vf v2, v24, fa0
    call check
    la a0, pf32+792
    call fill
    li a1, 440191918
    li t1, 4
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 840(a3)
    vfcvt.x.f.v v7, v10
    call check
    la a0, pf32+976
    call fill
    li a1, 0
    li t1, 7
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 856(a3)
    vfnmsub.vf v6, fa0, v22, v0.t
    call check
    la a0, pf32+872
    call fill
    li a1, 1527716778
    li t1, 4
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 224(a3)
    vfadd.vv v27, v17, v7
    call check
    la a0, pf64+912
    call fill
    li a1, 4172461688
    li t1, 11
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 344(a3)
    flw fa0, 0(a3)
    vfmacc.vv v28, v2, v12
    call check
    la a0, pf32+352
    call fill
    li a1, 4294967295
    li t1, 8
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 288(a3)
    vfmul.vf v20, v27, fa0, v0.t
    call check
    la a0, pf64+784
    call fill
    li a1, 38
    li t1, 3
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 968(a3)
    vfcvt.x.f.v v12, v8
    call check
    la a0, pf32+816
    call fill
    li a1, 2637583534
    li t1, 9
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 88(a3)
    vfsgnj.vv v0, v0, v0
    call check
    la a0, pf64+88
    call fill
    li a1, 3772684601
    li t1, 30
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 1016(a3)
    vfncvt.xu.f.w v8, v0
    call check
    la a0, pf64+512
    call fill
    li a1, 24
    li t1, 3
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 608(a3)
    vfsgnjn.vv v12, v28, v16
    call check
    la a0, pf64+912
    call fill
    li a1, 2147483647
    li t1, 7
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 40(a3)
    vfwsub.wv v29, v9, v24
    call check
    la a0, pf64+472
    call fill
    li a1, 3495495601
    li t1, 16
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 776(a3)
    vfrdiv.vf v28, v16, fa0, v0.t
    call check
    la a0, pf64+40
    call fill
    li a1, 1
    li t1, 16
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 552(a3)
    vfredmax.vs v0, v28, v6
    call check
    la a0, pf64+320
    call fill
    li a1, 2412164222
    li t1, 3
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 688(a3)
    vfmacc.vv v18, v14, v24, v0.t
    call check
    la a0, pf32+752
    call fill
    li a1, 1
    li t1, 64
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 536(a3)
    vfmsac.vv v16, v0, v24
    call check
    la a0, pf32+912
    call fill
    li a1, 1133981420
    li t1, 2
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 976(a3)
    vfrsub.vf v12, v28, fa0
    call check
    la a0, pf64+864
    call fill
    li a1, 1
    li t1, 4
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 256(a3)
    vfrec7.v v5, v14, v0.t
    call check
    la a0, pf32+600
    call fill
    li a1, 58
    li t1, 11
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 672(a3)
    vfadd.vv v4, v6, v23, v0.t
    call check
    la a0, pf32+848
    call fill
    li a1, 13
    li t1, 11
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 928(a3)
    vfncvt.rtz.xu.f.w v23, v18
    call check
    la a0, pf64+696
    call fill
    li a1, 2092346967
    li t1, 16
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 936(a3)
    vfwnmsac.vf v24, fa0, v10, v0.t
    call check
    la a0, pf32+696
    call fill
    li a1, 3159731324
    li t1, 15
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 288(a3)
    vmflt.vv v24, v16, v16, v0.t
    call check
    la a0, pf32+416
    call fill
    li a1, 2147483647
    li t1, 11
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 696(a3)
    vfncvt.rod.f.f.w v6, v28
    call check
    la a0, pf64+808
    call fill
    li a1, 1161459202
    li t1, 4
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 984(a3)
    vfnmacc.vf v26, fa0, v21
    call check
    la a0, pf32+464
    call fill
    li a1, 4147187099
    li t1, 8
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 824(a3)
    vfabs.v v10, v3
    call check
    la a0, pf64+336
    call fill
    li a1, 0
    li t1, 4
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 472(a3)
    vfnmsub.vf v1, fa0, v16
    call check
    la a0, pf32+992
    call fill
    li a1, 2147483648
    li t1, 13
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 176(a3)
    vfmsac.vf v16, fa0, v8
    call check
    la a0, pf32+632
    call fill
    li a1, 1415749868
    li t1, 32
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 24(a3)
    vfmax.vv v28, v4, v0, v0.t
    call check
    la a0, pf64+160
    call fill
    li a1, 1387160331
    li t1, 0
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 568(a3)
    vfncvt.x.f.w v15, v21, v0.t
    call check
    la a0, pf64+712
    call fill
    li a1, 4179639084
    li t1, 30
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 960(a3)
    vfsgnjx.vv v24, v16, v8
    call check
    la a0, pf64+144
    call fill
    li a1, 2147483648
    li t1, 8
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 0(a3)
    vfsgnj.vv v0, v12, v28
    call check
    la a0, pf32+816
    call fill
    li a1, 1149029433
    li t1, 67
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 480(a3)
    vfclass.v v0, v0
    call check
    la a0, pf64+568
    call fill
    li a1, 2147483648
    li t1, 4
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 672(a3)
    vfwsub.wf v8, v23, fa0, v0.t
    call check
    la a0, pf64+376
    call fill
    li a1, 2147483648
    li t1, 19
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 192(a3)
    vfnmacc.vf v24, fa0, v16
    call check
    la a0, pf32+400
    call fill
    li a1, 4086402288
    li t1, 4
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 248(a3)
    fld fa0, 8(a3)
    vfsgnjn.vf v13, v26, fa0, v0.t
    call check
    la a0, pf32+544
    call fill
    li a1, 646731648
    li t1, 8
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 304(a3)
    vfmsac.vf v5, fa0, v29
    call check
    la a0, pf32+824
    call fill
    li a1, 2147483647
    li t1, 13
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 64(a3)
    vfncvt.rtz.xu.f.w v24, v0
    call check
    la a0, pf64+576
    call fill
    li a1, 0
    li t1, 4
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 728(a3)
    vfwredosum.vs v25, v6, v4
    call check
    la a0, pf32+1000
    call fill
    li a1, 4294967295
    li t1, 2
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 552(a3)
    vfcvt.f.x.v v0, v29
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
    .word 4290772994, 4184620, 2139095040, 3906071311, 2139095040, 844507012, 1066401792, 2147483648
    .word 3243114717, 14650640, 1069154216, 2155755307, 1064299915, 0, 3197082774, 4286578688
    .word 4289276849, 2136198405, 2139095040, 4286578688, 3207907370, 4286578688, 2149068736, 438387349
    .word 2139095040, 3211062383, 2154313140, 2134557562, 4284100309, 1112539136, 1082456090, 3219701281
    .word 2139095040, 1128502948, 2150861148, 2133083140, 2158175698, 0, 3248024663, 3213653107
    .word 727685032, 3260488369, 4288278305, 2399081275, 1045397839, 3196679506, 1121119243, 4290773003
    .word 2143201143, 3257296146, 11370385, 3279455033, 3199237902, 1113921791, 1032737459, 3254240114
    .word 4288434751, 4290773005, 2161480814, 2134538885, 3210723540, 1356438801, 3211535470, 0
    .word 3277985696, 2913250, 2139095040, 11429073, 4286578688, 1079348471, 3238619272, 3801853541
    .word 2139288503, 298487133, 3231711232, 3256885134, 1079954566, 1456066, 1113844926, 2147483648
    .word 3278254255, 2139095040, 6694723, 1107860169, 4290773003, 2147483648, 4282922779, 9892606
    .word 3675317, 2753756692, 9886708, 3240099840, 3266252415, 180744, 3262293852, 2134763814
    .word 4286578688, 1123454982, 2147483648, 2155582762, 0, 4289069283, 2150251087, 1044029466
    .word 2139095040, 3250585600, 16400429, 3238002688, 3242196992, 3188924615, 14756261, 1103553153
    .word 4290749615, 3251501142, 1105013639, 2143289358, 4286578688, 2135578471, 1046702960, 2135155556
    .word 0, 1055067762, 1057860071, 3240861270, 2463975711, 1097892417, 3213885440, 3249537024
    .word 2143289359, 2139095040, 4286578688, 4290772998, 2150032645, 2139095040, 2142183823, 3257183314
    .word 2132023142, 801645576, 1131471615, 369482160, 1075286443, 2147483648, 2140340867, 2143289348
    .word 5483159, 0, 4290772992, 1098923903, 1086324736, 2163652697, 0, 857243986
    .word 2134271334, 0, 3271883074, 4286578688, 13289945, 3218079744, 1068498944, 1053760028
    .word 1110441984, 2138391145, 4290398907, 2139098197, 2131512046, 2147483648, 3264826063, 3231644536
    .word 2139095040, 1113597525, 4290773007, 1097320363, 1072693248, 4285910718, 4286799829, 8426295
    .word 3183614851, 4290772995, 1293254567, 2139774821, 1107296256, 2134690795, 3247872559, 5993294
    .word 4286578688, 2141794787, 1126753619, 3219128320, 2158480539, 3212077620, 3255247527, 2147483648
    .word 13970403, 4290773001, 3245342720, 13589786, 3242209517, 4035175470, 4281737965, 4286578688
    .word 2139095040, 3262545063, 4286231539, 3248488448, 2143289354, 2162287883, 1053513950, 2147483648
    .word 3220539526, 1107548333, 3948482, 4290342737, 2139095040, 1116010044, 4289978807, 1131701208
    .word 2804847464, 3239766759, 1130393329, 4289263531, 1093664768, 2313852786, 16201295, 1088421888
    .word 4128522693, 4290029715, 0, 2132144254, 2133343208, 3191808270, 13925976, 1771974101
    .word 2158840869, 2137026636, 3275049475, 4290772995, 2378081473, 3261702359, 3226516574, 3262119936
    .word 4290178005, 2139095040, 4288550855, 4280235098, 2137783061, 2297694973, 3191122353, 2148270676
    .word 1130964795, 5019524, 1079083619, 2143289346, 4290772992, 3235781550, 2162082353, 4270608992
    .word 1857455847, 2161603839, 13901833, 4290773003, 8895936, 2140773145, 3237014702, 4289284029
    .word 0, 1044042329, 4290773001, 2147483648, 1100162002, 2139650479, 2140254091, 2139095040
    .word 2143289358, 2153774133, 2139095040, 3088667712, 4286326970, 4284987096, 3191111815, 2163185660
    .word 3228329602, 2154277671, 3228800271, 2163709391, 2614232, 2147483648, 1101004800, 4290772996
    .word 1071644672, 4288358091, 2153845676, 3212954655, 4285120952, 1053020005, 3227516928, 2147483648
    .word 2133889139, 6963659, 3239154687, 4279407748, 0, 2139095040, 3231711232, 1121683364
    .word 485717298, 3222505692, 1111490560, 4286578688, 2132457499, 4290772998, 6684965, 3249537024
    .word 3181023165, 4290772998, 4290773003, 3287357726, 3256909779, 0, 4290772994, 1094713344
    .word 4286319457, 2160122875, 1111490560, 1081693535, 2132240051, 1392998, 0, 2149674095
    .word 3264348312, 4290773004, 2143289353, 4287818849, 2141215213, 4289341817, 1053329077, 1121602063
    .word 9696968, 2156080118, 2137475039, 15468311, 4287478159, 273794825, 1110784523, 4286578688
    .word 2143289348, 2156968992, 2104964130, 3229024560, 2142118265, 4278989750, 2408072, 2156991494
    .word 1103429045, 1986025889, 3197179020, 3232820318, 2147483648, 3253731328, 3230662656, 1080075990
    .word 2153100736, 2143289346, 2793439585, 5635039, 1079340905, 4290773007, 3204183375, 4286578688
    .word 2149836866, 2147483648, 1040372850, 2132553029, 2139095040, 2143289347, 167154821, 2148964567
    .word 4286578688, 4286578688, 2139095040, 2854881472, 3254180642, 2153254371, 2430590588, 1048785737
    .word 4278483468, 3268431385, 4288067757, 1075628732, 2153345151, 2147483648, 3264001319, 2134831846
    .word 2147483648, 3251381930, 14775904, 4286578688, 3261372542, 13616932, 2550650732, 3263397128
    .word 2143289350, 3217899284, 1114647505, 4286578688, 3254779904, 3188047086, 2139293941, 4290773006
    .word 4283365359, 865086391, 4286578688, 3214467771, 2149162900, 3278265283, 2232665190, 3222274048
    .word 3207009764, 4290772999, 15077579, 3247439872, 338324985, 4290772999, 4279148755, 1111490560
    .word 11809888, 4285590971, 15751470, 2157713628, 3232759808, 2160127825, 2163534907, 3228509726
    .word 4286578688, 2922575051, 3272725398, 3236975322, 1035585839, 1093664768, 2147483648, 3033038793
    .word 3236560827, 4287167319, 2143289357, 3253731328, 4286578688, 4288672969, 3233808384, 4290772994
    .word 2221415725, 3252682752, 3222274048, 647014525, 3222905831, 4281977992, 10036426, 4359648
    .word 11250035, 2163398105, 3257041038, 919109630, 1117233487, 4288529933, 2134856878, 4021246606
    .word 2149002116, 3376518699, 3246647000, 2231830972, 1107296256, 2151192565, 0, 2132681605
    .word 4290773006, 2138621074, 4286578688, 2160985070, 4290773002, 2155535626, 2139784773, 3213787908
    .word 3733772350, 15681544, 1098601046, 4278324341, 3262775365, 4290772998, 2147483648, 2156665209
    .word 5360162, 434689205, 2163887865, 4285897654, 3260737782, 1085060826, 2159193200, 2153295808
    .word 2841499896, 1075548793, 2143289351, 1107910580, 3272518656, 1043691319, 2139095040, 1061551508
    .word 2539393, 1091109918, 2774498537, 1049876869, 3218079744, 3225995421, 3227615026, 2151412431
pf64:
    .word 778563087, 2146496870, 0, 0, 1642411409, 1195733, 2319596899, 2145809256
    .word 15, 4294443008, 3801543181, 2146957006, 2734199016, 3216068144, 2959290914, 1073634266
    .word 4198086627, 1877279, 0, 4293918720, 1243420942, 1070424768, 0, 2147483648
    .word 4250627894, 2148091008, 3981623599, 2146595023, 2133214676, 1302853443, 2772265934, 4293079000
    .word 2983866897, 2148055795, 0, 2147483648, 0, 2147483648, 0, 4294443008
    .word 3601031677, 2149566159, 3517010441, 2146223019, 0, 3223846912, 453952416, 3542910118
    .word 519006282, 3224917250, 0, 2146435072, 873774295, 4294232502, 1206375956, 1076501484
    .word 0, 3223060480, 3644388949, 2149075009, 1594999071, 182594925, 719414971, 4294160267
    .word 0, 4293918720, 0, 0, 0, 3222011904, 2702630815, 2146475445
    .word 4179036956, 1070293747, 2422969465, 2146710335, 1771846611, 4294147378, 9, 2146959360
    .word 694237279, 2146825414, 0, 2146435072, 4008303122, 3216520186, 3304292545, 3222375780
    .word 915324909, 4294180000, 4070070652, 1826723, 3213210576, 2145803522, 1028010098, 1080475880
    .word 1135446880, 3218289470, 4222656946, 2145941518, 3775379298, 2147717625, 0, 2147483648
    .word 869318743, 723781, 1991412927, 3155266037, 1094988819, 1078289663, 1628899733, 797240238
    .word 1532722392, 1068638106, 2272364237, 1733429, 0, 2147483648, 0, 3221618688
    .word 8, 4294443008, 3733534181, 1749826, 1122545936, 1068988978, 0, 0
    .word 2797531962, 3217165561, 3628671607, 2146862829, 3857411540, 1906375, 0, 3223977984
    .word 3695258938, 2146319225, 1269069158, 1079670548, 449551993, 1078241167, 2907317901, 1370579561
    .word 0, 0, 1817684195, 3222811183, 2366922762, 3224320411, 595880331, 252143367
    .word 641703817, 4293934998, 2218203011, 4294245216, 0, 4293918720, 3865561358, 2148191668
    .word 0, 2146435072, 4136249863, 2146592230, 0, 4293918720, 3706933055, 431377141
    .word 152394789, 1071563699, 9, 2146959360, 27214825, 4294220764, 1927605326, 3223902799
    .word 1332564584, 2048388, 1952586408, 1079586437, 1459675249, 431846, 0, 1073479680
    .word 4010034139, 4293769593, 0, 1073217536, 2870261286, 1080433068, 2868960614, 3222794172
    .word 0, 4293918720, 1182429763, 97946, 5, 4294443008, 0, 4293918720
    .word 3296409094, 1068676094, 0, 0, 3405089441, 2146955477, 4031477985, 2261420486
    .word 0, 3220439040, 1608480220, 3219453673, 5, 4294443008, 418336902, 3448680298
    .word 10, 4294443008, 2211619843, 1079316383, 1877490999, 3054524540, 2704220556, 2145801950
    .word 0, 0, 0, 2146435072, 0, 4293918720, 0, 2146435072
    .word 145283326, 443462, 2669154547, 2146919610, 0, 4293918720, 0, 0
    .word 3066168631, 2146869234, 2041186265, 2146197105, 0, 2146435072, 3283491490, 2149352994
    .word 3443413643, 2146918067, 0, 2146435072, 2687814131, 2146833868, 1692723910, 1079042074
    .word 2074379266, 2145509961, 911652999, 3226569879, 3545500781, 3217126452, 0, 3220963328
    .word 1451523227, 4293290574, 340475309, 363302421, 263139549, 468147, 2705299411, 3113135547
    .word 0, 3225944064, 0, 2146435072, 2442442006, 1070169493, 0, 1074528256
    .word 2693670291, 560638, 2276943351, 3224254689, 7, 4294443008, 847024702, 1073308174
    .word 0, 2147483648, 0, 2147483648, 4251555675, 2145826773, 0, 2147483648
    .word 3584666752, 746940, 0, 2146435072, 2694643313, 2147791022, 0, 2146435072
    .word 0, 2147483648, 786639563, 2148817483, 2771315339, 3216642039, 3622786415, 2146788840
    .word 0, 2147483648, 3, 2146959360, 1831121636, 1073785009, 1800072500, 540705
    .word 2775371870, 1070812100, 2400436803, 1068858261, 3456917491, 1070627717, 0, 0
    .word 1002208745, 2148202382, 2371130283, 3096570597, 0, 2147483648, 2775164987, 1077151821
    .word 603011559, 2147967903, 2366540728, 891794, 300961930, 2145737365, 3765625341, 2148798111
    .word 0, 0, 0, 4293918720, 0, 0, 0, 0
    .word 3305811793, 1069722348, 3381180019, 3219012387, 3861164554, 2146234415, 854803539, 4232004568
    .word 3226888066, 3226570045, 4, 2146959360, 2357524622, 218347, 0, 4293918720
    .word 3327350302, 3220123276, 2040237234, 3512493032, 0, 2147483648, 2773854954, 2148014068
    .word 3224290917, 3225945468, 2832873977, 1592774, 579250173, 2147660840, 3611362653, 1152027
    .word 1425452809, 4292875279, 0, 0, 0, 2146435072, 839192944, 1079110550
    .word 0, 2146435072, 4065052433, 4294132107, 0, 2146435072, 0, 0
    .word 0, 2146435072, 3986934125, 2149332418, 2337233034, 4293837780, 0, 2146435072
    .word 1104521817, 2146478321, 3325578284, 1073736259, 1892329293, 3218084156, 14, 2146959360
    .word 1881929997, 3223442480, 1779651952, 3800375744, 1768662581, 1069254376, 238700530, 3226752886
    .word 0, 2146435072, 3507079818, 1074422035, 0, 0, 1728457720, 1070218611
    .word 362005211, 1079960264, 11, 4294443008, 2882317311, 2427320498, 2683601558, 2181248550
    .word 0, 3222142976, 0, 3226337280, 0, 0, 0, 2147483648
    .word 127780466, 1071709158, 3735293904, 3216700791, 11887147, 2146602921, 4063045581, 1076171716
    .word 1122158275, 1069347227, 2046890860, 1941114358, 8, 2146959360, 2989531581, 3218824497
    .word 11, 4294443008, 3208718099, 2334357267, 1647424192, 3222134426, 4117245262, 3225324975
    .word 2400878954, 3225850142, 1610221343, 4294415452, 1168981283, 3220337665, 2793068093, 1073367002
    .word 1857926289, 3219699115, 12, 4294443008, 0, 3222011904, 2762040239, 1077554355
    .word 0, 1078853632, 4, 4294443008, 0, 1074135040, 3908457499, 1078335369
    .word 13, 2146959360, 62004507, 3227057892, 4276374959, 3522568054, 0, 1078198272
    .word 1650794677, 2146796189, 4270394059, 28199, 1667450966, 1078158267, 5, 2146959360
mem:
    .word 1144756030, 2611151865, 2017860482, 124185973, 3387156956, 1147766519, 738829283, 2296679001
    .word 271426082, 1130748878, 1091704645, 166857179, 2124310992, 2204423114, 3888108102, 3579010310
    .word 685997892, 2158159848, 3216700098, 1328380814, 1883140153, 3564545780, 1259232660, 2274077613
    .word 2296622076, 1976917548, 4172316951, 3400469005, 168417558, 1253936017, 1070277771, 3465462010
    .word 3712440320, 2465664774, 3962394785, 627120177, 1147635493, 4225903693, 1450874990, 1705787193
    .word 1512006380, 3001415996, 1565895438, 2085291154, 2536264704, 941111573, 3944446080, 3275652842
    .word 1738942350, 3813833471, 181699190, 101705284, 62341459, 321937705, 2722381737, 10738054
    .word 2393588057, 184160729, 204761013, 1663082664, 3489103841, 2329272255, 330947030, 2086538785
    .word 230643781, 854902705, 1034439439, 1470896996, 4272376410, 604502726, 605510455, 2134299578
    .word 532283017, 856192376, 3556296407, 984367008, 4039472145, 3056817241, 59016437, 3090404654
    .word 2002071390, 3518325011, 3559020024, 3355157420, 2789447882, 1746283176, 90688473, 2338917919
    .word 529322127, 1213921850, 480212729, 4136200309, 3533385731, 2057778788, 2429111655, 1428836857
    .word 3123753953, 2803816861, 449297035, 1475966740, 4140498794, 314690132, 51424531, 3896082709
    .word 546592714, 2963629192, 2261676037, 4093084856, 3133446048, 1695701452, 1427581907, 430265195
    .word 811048295, 1217959894, 2399448345, 2431483670, 326934568, 3103684575, 3215979527, 3213752280
    .word 1243424521, 204768357, 714847280, 2111972711, 1963013738, 649910494, 3160129339, 566984855
    .word 1127673381, 3878724356, 1175997778, 1176850967, 903051563, 856912775, 988494994, 2567897991
    .word 1017380935, 3998672205, 2840666277, 3427437599, 3515073137, 150284394, 2678890553, 435381277
    .word 2162493046, 430208999, 1592154804, 609138069, 2873726321, 2918553262, 1714925674, 120318631
    .word 2127711804, 2410580976, 1728194156, 738555811, 275884956, 758267030, 513227764, 4272575500
    .word 1362867626, 642949648, 4114406314, 2187918887, 25603598, 2321164501, 823663831, 3683059417
    .word 3237256112, 2009361403, 2901593070, 1184206022, 47086716, 809411544, 673946221, 1445722234
    .word 885315842, 1302034708, 3607257813, 1250268487, 3519019209, 3319189530, 3288752228, 2798844321
    .word 1635816269, 407933206, 3307476994, 2548998134, 737059463, 2412392262, 911164248, 3283480454
    .word 3230639952, 1413017127, 1703657529, 1697554570, 4163235205, 1138430095, 4197376993, 3593087839
    .word 2200669474, 2066173586, 4139545467, 406083540, 124842228, 161218724, 2037320604, 313279853
    .word 3110349603, 820796841, 3873439871, 1862116814, 2158589365, 3042605155, 862823754, 3267014756
    .word 2795943258, 2747029876, 167624233, 2661397712, 238155267, 2581169564, 102833404, 714968683
    .word 2082374113, 1982454150, 2820673749, 1546002430, 2101293327, 2597970819, 2273423532, 4137184561
    .word 1158508667, 305510315, 294428669, 2606632759, 2560626867, 2996214604, 623653357, 3534441314
    .word 4130811874, 541960398, 2772507923, 3992627460, 2958140735, 1174686817, 3530753718, 681775340
    .word 1763798481, 1783382690, 2901311887, 1165346631, 1021294995, 34557340, 4206460441, 2727534637
    .word 3678875264, 1735040654, 3651200484, 646635908, 1081687613, 1811640992, 2035092284, 1301767886
    .word 3170622708, 3045231507, 4187201970, 482396729, 3581089329, 1124420030, 3911764792, 1117817587
    .word 4138148516, 313642867, 477348879, 1599652018, 1247769810, 3177313943, 2248733095, 3339449175
    .word 1709447083, 3575877656, 1427143963, 948798743, 887621943, 1688446390, 753987859, 341427080
    .word 802784285, 3988236068, 2728260031, 1789234630, 229511282, 1861190680, 808552959, 3642847449
    .word 4085502108, 4094830829, 3530602862, 1708576661, 1997084134, 1711313882, 2545321754, 1122510861
    .word 2558330346, 3474147668, 970038743, 330802670, 2327784281, 664333159, 3740885064, 3609861434
    .word 493606268, 1072737212, 983408095, 3611873734, 2296906263, 913065210, 2786008207, 3544076898
    .word 293143768, 2572242323, 3628012608, 2748011262, 4152116841, 3753674661, 3947937896, 2444504164
    .word 2811130348, 2590891054, 2846019768, 3135166419, 616282234, 2940936492, 3729325134, 1627682598
    .word 1852998381, 843961994, 2975486747, 3580366657, 2803672675, 3269509800, 1686398681, 823078836
    .word 3113588318, 3563874784, 2350141276, 1461802962, 1458181114, 1658414049, 893853868, 2002180356
    .word 316183084, 1382336062, 950136131, 2347088909, 3685481420, 345929604, 883337786, 946319390
    .word 2288187983, 3938375169, 2501902614, 3977170267, 2742335102, 3895786975, 2825476409, 374038241
    .word 121693795, 1376337549, 517060901, 2078735448, 2975536740, 1289922472, 4020321101, 1055049065
    .word 2829728537, 1299979320, 3170708865, 2763895331, 976782839, 2163823423, 3565506484, 3101074074
    .word 274377255, 3871403366, 1409886696, 1706322889, 2987218415, 137338685, 3482904142, 917347235
    .word 3459015377, 1959840176, 3361857875, 3762991072, 2616266234, 2133505392, 668639157, 985497714
    .word 2612968066, 2394129577, 4110243423, 845405690, 2705868947, 358806568, 4038967070, 962117407
    .word 3066478465, 2033450362, 810765773, 2709106145, 3921557135, 797275439, 802088050, 3449961815
    .word 2046428068, 3856764575, 1977254635, 2084054623, 2435611787, 472336689, 2856779438, 4041351031
    .word 4144454465, 2162109173, 3493177402, 3589841349, 4206511054, 2229431581, 2710554686, 800757091
    .word 4257137907, 946700796, 3810061399, 1557338366, 2305601907, 1621936053, 4283819480, 4007366758
    .word 62474244, 95474279, 1480072524, 353071303, 1335315479, 2110690158, 3974264923, 1371793355
    .word 145761480, 3165415079, 629536234, 3583301852, 977902291, 2077783515, 1971601346, 1550443286
    .word 3528479721, 137969745, 1911411246, 2272436560, 61388982, 1068092576, 2986274419, 3957890017
    .word 2591325605, 1553953413, 2852663389, 2087949330, 79903290, 1154549956, 4189238667, 3227828954
    .word 3542360922, 1836201143, 1195688078, 927784813, 1732892873, 1029264562, 3988601650, 1798065521
    .word 2790832481, 3509461943, 3275672505, 2688206638, 3706926255, 82402896, 3125739425, 441003220
    .word 2117110164, 1174011439, 3185131222, 3691846086, 3751031468, 1164620913, 2085537974, 2335770969
    .word 3878907295, 3296547837, 2569762258, 290550221, 3599073280, 2935657250, 1436580271, 1221147068
    .word 3953718932, 593465886, 3869228454, 31669732, 3557456262, 1145581802, 3745667777, 4061039161
.bss
.balign 64
dump: .space 1024

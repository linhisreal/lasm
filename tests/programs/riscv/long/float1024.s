.text
# vector-bits: 1024
.globl _start
_start:
    addi sp, sp, -16
    la a0, pf64+248
    call fill
    li a1, 1
    li t1, 128
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 408(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vmfle.vf v14, v24, fa0
    call check
    la a0, pf32+224
    call fill
    li a1, 906325194
    li t1, 32
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 592(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmsac.vf v17, fa0, v18, v0.t
    call check
    la a0, pf64+208
    call fill
    li a1, 34
    li t1, 64
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 632(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwadd.vf v28, v16, fa0
    call check
    la a0, pf64+72
    call fill
    li a1, 3717344733
    li t1, 16
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 16(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfncvt.rtz.xu.f.w v11, v2
    call check
    la a0, pf64+136
    call fill
    li a1, 13
    li t1, 36
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 448(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfcvt.xu.f.v v8, v8
    call check
    la a0, pf64+120
    call fill
    li a1, 501846952
    li t1, 44
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 784(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfrdiv.vf v24, v12, fa0, v0.t
    call check
    la a0, pf64+32
    call fill
    li a1, 3856210777
    li t1, 42
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 536(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfmsub.vv v4, v0, v0
    call check
    la a0, pf32+80
    call fill
    li a1, 4294967295
    li t1, 256
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 288(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfdiv.vv v0, v8, v16
    call check
    la a0, pf32+120
    call fill
    li a1, 0
    li t1, 32
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 880(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwmacc.vv v2, v25, v19
    call check
    la a0, pf32+184
    call fill
    li a1, 2147483647
    li t1, 1
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 680(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfsgnjx.vv v6, v22, v18
    call check
    la a0, pf64+48
    call fill
    li a1, 4118820889
    li t1, 4
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 464(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwcvt.rtz.xu.f.v v6, v16
    call check
    la a0, pf32+224
    call fill
    li a1, 2147483647
    li t1, 131
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 240(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwsub.wf v16, v16, fa0, v0.t
    call check
    la a0, pf32+232
    call fill
    li a1, 2368653647
    li t1, 16
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 0(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vmfeq.vf v28, v15, fa0, v0.t
    call check
    la a0, pf64+192
    call fill
    li a1, 2147483647
    li t1, 128
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 904(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vmfeq.vv v9, v16, v24, v0.t
    call check
    la a0, pf64+208
    call fill
    li a1, 3235567465
    li t1, 16
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 264(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfmadd.vf v2, fa0, v15
    call check
    la a0, pf32+168
    call fill
    li a1, 2741065953
    li t1, 131
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 104(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfnmsub.vv v4, v4, v4
    call check
    la a0, pf32+72
    call fill
    li a1, 2147483648
    li t1, 128
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 360(a3)
    fld fa0, 8(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwadd.vf v0, v16, fa0
    call check
    la a0, pf64+120
    call fill
    li a1, 1
    li t1, 35
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 984(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vmfge.vf v31, v20, fa0, v0.t
    call check
    la a0, pf32+0
    call fill
    li a1, 4294967295
    li t1, 173
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 120(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfmadd.vv v8, v0, v16, v0.t
    call check
    la a0, pf32+248
    call fill
    li a1, 50
    li t1, 128
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 432(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmsac.vf v8, fa0, v16, v0.t
    call check
    la a0, pf64+64
    call fill
    li a1, 2147483648
    li t1, 51
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 264(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfnmsac.vf v16, fa0, v8, v0.t
    call check
    la a0, pf32+8
    call fill
    li a1, 2147483647
    li t1, 67
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 808(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfwnmacc.vf v16, fa0, v28, v0.t
    call check
    la a0, pf64+8
    call fill
    li a1, 1370255267
    li t1, 0
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 552(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfsub.vf v29, v26, fa0, v0.t
    call check
    la a0, pf32+152
    call fill
    li a1, 0
    li t1, 69
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 592(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfsgnjn.vv v4, v8, v24, v0.t
    call check
    la a0, pf32+0
    call fill
    li a1, 597138207
    li t1, 14
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 968(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfmul.vv v16, v21, v24
    call check
    la a0, pf64+24
    call fill
    li a1, 2147483647
    li t1, 64
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 360(a3)
    flw fa0, 0(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfrsub.vf v28, v4, fa0
    call check
    la a0, pf32+24
    call fill
    li a1, 41
    li t1, 86
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 200(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwsub.wf v24, v16, fa0
    call check
    la a0, pf32+120
    call fill
    li a1, 4294967295
    li t1, 256
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 504(a3)
    fld fa0, 8(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfmacc.vf v8, fa0, v24, v0.t
    call check
    la a0, pf32+176
    call fill
    li a1, 9
    li t1, 32
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 920(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfwmacc.vf v20, fa0, v28
    call check
    la a0, pf32+136
    call fill
    li a1, 2147483647
    li t1, 31
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 192(a3)
    fld fa0, 8(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfncvt.x.f.w v16, v0, v0.t
    call check
    la a0, pf32+40
    call fill
    li a1, 3645733497
    li t1, 31
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 992(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfncvt.f.x.w v25, v10, v0.t
    call check
    la a0, pf64+208
    call fill
    li a1, 2147483648
    li t1, 28
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 40(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfsgnjn.vf v18, v12, fa0
    call check
    la a0, pf32+232
    call fill
    li a1, 2147483648
    li t1, 195
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 904(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfnmsub.vf v24, fa0, v24
    call check
    la a0, pf64+144
    call fill
    li a1, 1
    li t1, 1
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 632(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwadd.vv v28, v3, v9, v0.t
    call check
    la a0, pf64+8
    call fill
    li a1, 6
    li t1, 32
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 504(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfsgnjn.vv v26, v20, v28
    call check
    la a0, pf32+168
    call fill
    li a1, 3714781663
    li t1, 15
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 472(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwmacc.vf v18, fa0, v11, v0.t
    call check
    la a0, pf64+112
    call fill
    li a1, 2147483648
    li t1, 45
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 504(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfnmacc.vf v28, fa0, v28, v0.t
    call check
    la a0, pf64+80
    call fill
    li a1, 2740406047
    li t1, 16
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 184(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfmul.vf v4, v28, fa0
    call check
    la a0, pf32+96
    call fill
    li a1, 2147483648
    li t1, 32
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 672(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfmax.vf v11, v11, fa0
    call check
    la a0, pf32+16
    call fill
    li a1, 52
    li t1, 64
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 368(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfsgnj.vv v18, v22, v8
    call check
    la a0, pf32+232
    call fill
    li a1, 49
    li t1, 16
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 760(a3)
    fld fa0, 8(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfmin.vv v3, v22, v6
    call check
    la a0, pf32+8
    call fill
    li a1, 1
    li t1, 131
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 736(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfmin.vv v16, v0, v28
    call check
    la a0, pf64+192
    call fill
    li a1, 2147483647
    li t1, 19
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 400(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfsgnjx.vv v19, v31, v23, v0.t
    call check
    la a0, pf32+144
    call fill
    li a1, 0
    li t1, 27
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 880(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwcvt.f.f.v v12, v16
    call check
    la a0, pf32+24
    call fill
    li a1, 8
    li t1, 64
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 800(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmin.vf v20, v18, fa0, v0.t
    call check
    la a0, pf64+184
    call fill
    li a1, 2147483648
    li t1, 67
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 752(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfslide1up.vf v24, v28, fa0, v0.t
    call check
    la a0, pf64+224
    call fill
    li a1, 1
    li t1, 36
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 800(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfsgnj.vf v8, v0, fa0
    call check
    la a0, pf64+96
    call fill
    li a1, 1450649012
    li t1, 63
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 184(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwmsac.vf v16, fa0, v24, v0.t
    call check
    la a0, pf32+72
    call fill
    li a1, 2147483647
    li t1, 121
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 864(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfmacc.vf v4, fa0, v12
    call check
    la a0, pf64+0
    call fill
    li a1, 15
    li t1, 64
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 944(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfsqrt.v v8, v4
    call check
    la a0, pf32+136
    call fill
    li a1, 1635373841
    li t1, 1
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 592(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfsgnjn.vf v18, v21, fa0
    call check
    la a0, pf32+248
    call fill
    li a1, 0
    li t1, 252
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 216(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfsub.vf v8, v24, fa0, v0.t
    call check
    la a0, pf32+248
    call fill
    li a1, 2147483647
    li t1, 259
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 832(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfmsac.vf v16, fa0, v24
    call check
    la a0, pf64+112
    call fill
    li a1, 1233832705
    li t1, 25
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 192(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfrdiv.vf v0, v16, fa0
    call check
    la a0, pf32+64
    call fill
    li a1, 780739470
    li t1, 8
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 48(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfmadd.vf v10, fa0, v16
    call check
    la a0, pf32+40
    call fill
    li a1, 1
    li t1, 64
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 656(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfrsqrt7.v v6, v4, v0.t
    call check
    la a0, pf32+72
    call fill
    li a1, 4294967295
    li t1, 128
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 584(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfredmin.vs v11, v20, v7
    call check
    la a0, pf32+144
    call fill
    li a1, 4294967295
    li t1, 256
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 168(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vmfle.vf v1, v8, fa0, v0.t
    call check
    la a0, pf32+64
    call fill
    li a1, 3768734634
    li t1, 151
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 136(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfadd.vv v24, v8, v16
    call check
    la a0, pf64+104
    call fill
    li a1, 2912893847
    li t1, 128
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 888(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfmsac.vf v24, fa0, v24
    call check
    la a0, pf64+24
    call fill
    li a1, 3938992415
    li t1, 14
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 336(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfncvt.xu.f.w v8, v14
    call check
    la a0, pf32+24
    call fill
    li a1, 2420650326
    li t1, 12
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 904(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfsgnjn.vv v19, v20, v11, v0.t
    call check
    la a0, pf64+176
    call fill
    li a1, 2147483647
    li t1, 16
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 200(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfwadd.wv v9, v7, v1
    call check
    la a0, pf32+64
    call fill
    li a1, 0
    li t1, 16
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 776(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfrdiv.vf v12, v15, fa0
    call check
    la a0, pf32+224
    call fill
    li a1, 41
    li t1, 256
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 152(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfadd.vv v24, v8, v24, v0.t
    call check
    la a0, pf64+120
    call fill
    li a1, 4118038420
    li t1, 16
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 24(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfwcvt.rtz.xu.f.v v5, v0
    call check
    la a0, pf64+16
    call fill
    li a1, 0
    li t1, 16
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 544(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfmax.vv v1, v10, v27, v0.t
    call check
    la a0, pf64+128
    call fill
    li a1, 4024945955
    li t1, 16
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 760(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmadd.vf v9, fa0, v11
    call check
    la a0, pf64+80
    call fill
    li a1, 2147483647
    li t1, 12
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 992(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfcvt.rtz.xu.f.v v16, v8, v0.t
    call check
    la a0, pf64+184
    call fill
    li a1, 2147483647
    li t1, 32
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 616(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfwcvt.f.f.v v14, v9
    call check
    la a0, pf32+80
    call fill
    li a1, 2147483647
    li t1, 128
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 64(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmacc.vv v24, v12, v24, v0.t
    call check
    la a0, pf64+144
    call fill
    li a1, 1604685669
    li t1, 28
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 632(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfnmsac.vv v2, v22, v12
    call check
    la a0, pf64+144
    call fill
    li a1, 2551890088
    li t1, 35
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 280(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmsub.vv v6, v6, v16
    call check
    la a0, pf32+232
    call fill
    li a1, 1125168456
    li t1, 128
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 568(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfncvt.f.f.w v24, v0, v0.t
    call check
    la a0, pf64+88
    call fill
    li a1, 51
    li t1, 17
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 720(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfadd.vf v26, v22, fa0
    call check
    la a0, pf32+144
    call fill
    li a1, 4241501992
    li t1, 256
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 128(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfredmin.vs v27, v24, v25
    call check
    la a0, pf32+88
    call fill
    li a1, 1
    li t1, 71
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 736(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfmacc.vv v4, v20, v8, v0.t
    call check
    la a0, pf32+240
    call fill
    li a1, 0
    li t1, 128
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 312(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmsub.vv v4, v20, v28
    call check
    la a0, pf32+176
    call fill
    li a1, 2147483648
    li t1, 67
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 384(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfrec7.v v28, v28, v0.t
    call check
    la a0, pf64+48
    call fill
    li a1, 736584952
    li t1, 128
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 848(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfmsub.vv v16, v8, v24
    call check
    la a0, pf64+152
    call fill
    li a1, 2399789447
    li t1, 56
    vsetvli a2, t1, e64, m4, ta, ma
    la a3, pf64
    fld fa0, 208(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfrdiv.vf v0, v28, fa0
    call check
    la a0, pf32+248
    call fill
    li a1, 2147483647
    li t1, 20
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 856(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfcvt.f.xu.v v26, v19
    call check
    la a0, pf32+0
    call fill
    li a1, 3981452727
    li t1, 15
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 200(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfnmadd.vv v31, v6, v5
    call check
    la a0, pf32+216
    call fill
    li a1, 0
    li t1, 16
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 904(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfncvt.rod.f.f.w v26, v3, v0.t
    call check
    la a0, pf32+0
    call fill
    li a1, 12
    li t1, 16
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 952(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfcvt.f.x.v v28, v18, v0.t
    call check
    la a0, pf64+168
    call fill
    li a1, 1
    li t1, 5
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 256(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfcvt.f.x.v v17, v16
    call check
    la a0, pf32+96
    call fill
    li a1, 2147483648
    li t1, 16
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 488(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfnmacc.vv v2, v11, v26
    call check
    la a0, pf64+136
    call fill
    li a1, 3225587618
    li t1, 9
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 704(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfrec7.v v24, v18
    call check
    la a0, pf64+32
    call fill
    li a1, 2962158219
    li t1, 35
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 296(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfadd.vf v16, v18, fa0, v0.t
    call check
    la a0, pf32+184
    call fill
    li a1, 620858960
    li t1, 76
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 944(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfsub.vv v12, v20, v28, v0.t
    call check
    la a0, pf64+176
    call fill
    li a1, 2147483648
    li t1, 95
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 8(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vmfne.vf v13, v0, fa0, v0.t
    call check
    la a0, pf64+208
    call fill
    li a1, 37
    li t1, 19
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 240(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vmflt.vf v25, v0, fa0, v0.t
    call check
    la a0, pf32+120
    call fill
    li a1, 49
    li t1, 1
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 760(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfdiv.vv v6, v22, v28, v0.t
    call check
    la a0, pf32+56
    call fill
    li a1, 1
    li t1, 16
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 88(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfrdiv.vf v17, v13, fa0, v0.t
    call check
    la a0, pf64+144
    call fill
    li a1, 2186921003
    li t1, 32
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 360(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfsgnjx.vv v18, v26, v24
    call check
    la a0, pf64+192
    call fill
    li a1, 4294967295
    li t1, 34
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 224(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vmfge.vf v10, v0, fa0, v0.t
    call check
    la a0, pf32+184
    call fill
    li a1, 2147483648
    li t1, 200
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 416(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfsgnjn.vf v0, v16, fa0
    call check
    la a0, pf32+216
    call fill
    li a1, 527983625
    li t1, 128
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 536(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfmax.vv v4, v12, v4
    call check
    la a0, pf64+112
    call fill
    li a1, 2237584418
    li t1, 16
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 1008(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfnmsub.vv v15, v15, v31, v0.t
    call check
    la a0, pf32+216
    call fill
    li a1, 1
    li t1, 22
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 64(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfrsub.vf v6, v14, fa0
    call check
    la a0, pf32+176
    call fill
    li a1, 35
    li t1, 256
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 944(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vmfne.vf v12, v0, fa0, v0.t
    call check
    la a0, pf32+208
    call fill
    li a1, 1341800262
    li t1, 53
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 664(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfcvt.f.xu.v v16, v14, v0.t
    call check
    la a0, pf32+88
    call fill
    li a1, 43
    li t1, 32
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 712(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfmsac.vf v14, fa0, v24
    call check
    la a0, pf64+136
    call fill
    li a1, 0
    li t1, 131
    vsetvli a2, t1, e32, m4, ta, ma
    la a3, pf32
    flw fa0, 464(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfwnmsac.vv v8, v4, v16
    call check
    la a0, pf32+184
    call fill
    li a1, 1
    li t1, 8
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 216(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfwadd.wf v22, v10, fa0
    call check
    la a0, pf64+8
    call fill
    li a1, 2147483647
    li t1, 4
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 712(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfsgnj.vv v15, v30, v22, v0.t
    call check
    la a0, pf64+112
    call fill
    li a1, 3118033651
    li t1, 128
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 528(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfabs.v v8, v8
    call check
    la a0, pf32+240
    call fill
    li a1, 47
    li t1, 32
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 416(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfslide1down.vf v18, v15, fa0
    call check
    la a0, pf64+48
    call fill
    li a1, 1
    li t1, 5
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 480(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfdiv.vf v10, v7, fa0
    call check
    la a0, pf32+64
    call fill
    li a1, 4123537118
    li t1, 19
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 928(a3)
    csrwi frm, 0
    csrwi fflags, 0
    vfrsub.vf v22, v23, fa0
    call check
    la a0, pf32+112
    call fill
    li a1, 2147483648
    li t1, 129
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 232(a3)
    fld fa0, 8(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vfdiv.vv v8, v0, v16, v0.t
    call check
    la a0, pf32+0
    call fill
    li a1, 2785154278
    li t1, 16
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 848(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfslide1up.vf v28, v29, fa0, v0.t
    call check
    la a0, pf64+104
    call fill
    li a1, 4294967295
    li t1, 16
    vsetvli a2, t1, e64, m1, ta, ma
    la a3, pf64
    fld fa0, 720(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfmadd.vv v12, v0, v26, v0.t
    call check
    la a0, pf64+8
    call fill
    li a1, 3554900082
    li t1, 16
    vsetvli a2, t1, e32, mf2, ta, ma
    la a3, pf32
    flw fa0, 264(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vfwnmsac.vf v30, fa0, v24, v0.t
    call check
    la a0, pf64+40
    call fill
    li a1, 6
    li t1, 6
    vsetvli a2, t1, e64, m2, ta, ma
    la a3, pf64
    fld fa0, 152(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfnmsac.vf v10, fa0, v12
    call check
    la a0, pf32+32
    call fill
    li a1, 573039182
    li t1, 20
    vsetvli a2, t1, e32, m8, ta, ma
    la a3, pf32
    flw fa0, 440(a3)
    csrwi frm, 4
    csrwi fflags, 0
    vfrsub.vf v8, v0, fa0
    call check
    la a0, pf32+32
    call fill
    li a1, 2147483647
    li t1, 35
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 936(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfslide1down.vf v5, v0, fa0, v0.t
    call check
    la a0, pf64+64
    call fill
    li a1, 14
    li t1, 113
    vsetvli a2, t1, e64, m8, ta, ma
    la a3, pf64
    fld fa0, 608(a3)
    csrwi frm, 2
    csrwi fflags, 0
    vfcvt.xu.f.v v16, v8
    call check
    la a0, pf32+88
    call fill
    li a1, 3366780549
    li t1, 32
    vsetvli a2, t1, e32, m1, ta, ma
    la a3, pf32
    flw fa0, 496(a3)
    csrwi frm, 1
    csrwi fflags, 0
    vmfeq.vf v0, v2, fa0
    call check
    la a0, pf32+216
    call fill
    li a1, 2147483647
    li t1, 47
    vsetvli a2, t1, e32, m2, ta, ma
    la a3, pf32
    flw fa0, 672(a3)
    csrwi frm, 3
    csrwi fflags, 0
    vmfne.vf v26, v28, fa0, v0.t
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
    csrr s7, fflags
    la a5, dump
    vs8r.v v0,(a5)
    addi a5, a5, 1024
    vs8r.v v8,(a5)
    addi a5, a5, 1024
    vs8r.v v16,(a5)
    addi a5, a5, 1024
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
    li a6, 1024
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
    .word 2147483648, 2159504403, 8020779, 2143289354, 3246355447, 3622127423, 2139095040, 15636500
    .word 1356427455, 4288813515, 2147483648, 2159699849, 2153302944, 3224371200, 1046215016, 2133408045
    .word 1973709547, 1064764446, 2135738800, 4290773004, 4290772998, 2143289344, 2147483648, 1069714511
    .word 3189360638, 1068498944, 2156636040, 2161314614, 4286578688, 2136020032, 1033099172, 2147483648
    .word 4290773007, 3265701472, 3557975730, 2139095040, 6198861, 2139095040, 4290773004, 1100019069
    .word 2162427486, 2386884039, 3206194637, 2150751927, 4286578688, 1121511457, 15099125, 2143289358
    .word 2131923461, 1872810549, 4287446105, 1034377896, 2132387151, 2147483648, 3233952934, 1125146500
    .word 1097677843, 1098164849, 3233320193, 2147483648, 3224371200, 4290055131, 95386174, 2135282717
    .word 2139095040, 2147483648, 2139095040, 2141855591, 1040808991, 15737339, 2134223167, 2139095040
    .word 3189805825, 2147808816, 2139095040, 3202366051, 3189891107, 2143289359, 1105672097, 2748236
    .word 2133116887, 2143289347, 4281999221, 2137469936, 3213889928, 0, 312602563, 3228026974
    .word 1103674687, 1368931088, 3218714057, 2139095040, 4288330311, 3249537024, 2143289354, 3259437534
    .word 1109837304, 1112475881, 4284891535, 1127634589, 2163098254, 4282807332, 3204735044, 1035751668
    .word 2162895409, 2136598702, 4288020483, 3129096561, 3428282, 3279350985, 0, 4290773001
    .word 4286578688, 1043640354, 1073855763, 1053452811, 4290772998, 597198104, 4278444222, 3180176698
    .word 3216551900, 2131723621, 2139592995, 2139095040, 1614243402, 3239590342, 4286578688, 3223322624
    .word 4286578688, 4286578688, 4286578688, 4290773002, 3215982592, 2143289358, 4290772998, 2147483648
    .word 2147483648, 1112539136, 2147483648, 1105199104, 1077936128, 3228565504, 925075098, 1080091019
    .word 3249537024, 7159162, 1069547520, 1099023333, 14247730, 1088421888, 4286578688, 3217031168
    .word 1067532522, 1048006101, 4286578688, 0, 2143289358, 2140012803, 3224379211, 3221100182
    .word 2147630085, 1112926898, 3182210996, 4290773005, 4286578688, 4290772993, 1095627998, 15186755
    .word 1101004800, 3241195, 3037053, 4285463296, 16578291, 4290772998, 1067520008, 127026797
    .word 2139095040, 1106475868, 3003552066, 136802267, 1073721261, 2147483648, 10172455, 3254779904
    .word 3207107824, 3232759808, 2147483648, 4290773002, 4290772995, 3259771461, 2140218509, 2137744456
    .word 3188614227, 2141072163, 2143289354, 2139095040, 4290773003, 14126579, 4283069649, 9362628
    .word 3250364878, 4286578688, 4286578688, 4278225154, 1076903436, 3248507125, 3239230855, 1063943468
    .word 1056266517, 3126409, 1101087365, 1036877219, 0, 1033280484, 1032442950, 3183759042
    .word 3261320565, 0, 3228915169, 1113749427, 3279814327, 3240659010, 3236954112, 3241605936
    .word 3216285896, 3273612178, 2150953845, 0, 3229367391, 2143289356, 4281336046, 4278414037
    .word 2139095040, 3752247263, 3245282935, 3271525544, 3201926512, 4286578688, 1046074725, 4286578688
    .word 1064490415, 3439432681, 4288274331, 2136211212, 3218261592, 1065220880, 2151508063, 0
    .word 3209072769, 1053911531, 3187549942, 1122304397, 2156963957, 2152977066, 2148084087, 455107846
    .word 0, 4568963, 1055251439, 1048463660, 3227516928, 2143016675, 2132648523, 287497223
    .word 2131875929, 4289596055, 3255447104, 1060492724, 2143289347, 3229230646, 2143289353, 3728245561
    .word 3215218341, 2147483648, 4286578688, 3229318712, 3261071360, 2139095040, 3255033133, 2154379373
    .word 7290413, 2143289344, 2147483648, 4286578688, 2143289357, 3248488448, 1087373312, 3271014320
    .word 3200971477, 6381945, 716520122, 1103481818, 2149118191, 2135342330, 1083216334, 1097859072
    .word 2138082224, 3227180653, 4290494889, 3261071360, 4286578688, 14541450, 4281420704, 981022
    .word 0, 4053192892, 4280665478, 1067450368, 1072486557, 8305524, 2159623440, 3218633697
    .word 1114636288, 4288854127, 3270838391, 2139662769, 1099097342, 3211896377, 4286578688, 1031917769
    .word 0, 3214934016, 3270272513, 2143289349, 4289306189, 4290772999, 1068561197, 2139095040
    .word 1035962134, 177140271, 2161986637, 8091085, 15846654, 1114542249, 2132082050, 1069547520
    .word 3247290673, 1870547026, 4286578688, 2599388866, 4290772996, 3266926699, 2162214926, 2139095040
    .word 3201909266, 14762013, 3539824981, 1131312443, 0, 1122429972, 2147483648, 3248488448
    .word 1091902865, 2132015806, 4286578688, 4287828981, 3193491504, 1071880512, 1098153163, 1105357242
    .word 2139095040, 2135090451, 3235054576, 0, 2139095040, 3203666299, 2143289358, 3238805871
    .word 1930048913, 1057036140, 2134507288, 1088286438, 4278693543, 3230662656, 2137001863, 2153835109
    .word 2141458471, 1869926881, 2163299119, 2152348189, 14208721, 2163103601, 4286578688, 4290772996
    .word 4289635529, 3253731328, 3548222, 0, 2147483648, 1076887552, 2148254711, 1085831814
    .word 1058267611, 1214020626, 3233728443, 3235905536, 4280355504, 2139284737, 63340644, 2771139333
    .word 740916940, 1070884960, 1119114257, 1034413032, 2139095040, 1084227584, 2140870775, 3606322731
    .word 3227458969, 2147483648, 1125136799, 5675436, 1099956224, 5175475, 3236954112, 1070037432
    .word 3210985341, 2147483648, 14891246, 1086470155, 1045761784, 4281537723, 1100674532, 3265930915
    .word 2143289350, 3218411969, 2158471840, 9291942, 3220176896, 3198232244, 2143289345, 3193795988
    .word 1539720589, 4283420341, 6054600, 1090967532, 4290423789, 3240334630, 2138895609, 3232759808
    .word 2163396603, 4051791121, 1124165517, 2147669897, 3062386804, 3193662693, 1118986356, 3243000077
    .word 546276944, 4286578688, 3187962755, 4283546448, 4287666303, 2158779755, 2133113411, 1073741824
    .word 2139095040, 4290773003, 915283, 2147483648, 3246391296, 2136622539, 3198149663, 1043171207
    .word 1062996081, 1109386791, 2140852407, 0, 2140661271, 4250598, 4286578688, 2143289355
    .word 2325366968, 1092094587, 1076609696, 204901740, 3883081642, 2152358465, 1072693248, 1070596096
    .word 1373576601, 4285910525, 2141918399, 1065717449, 260388, 2143289346, 2139095040, 1122291315
    .word 3227127198, 1053601, 3919867818, 2139095040, 1125965813, 1130112010, 2157089572, 2156621665
    .word 5051951, 3238002688, 4288396755, 4289050737, 1086367442, 2149006306, 1065353216, 2131944590
    .word 4290772996, 4290773000, 1091023475, 4286578688, 4290773003, 4286578688, 4286578688, 2147483648
pf64:
    .word 3387280937, 1126529, 2762775181, 3218590050, 2347945563, 3221775789, 2824399173, 4293951922
    .word 0, 3221356544, 0, 0, 15, 2146959360, 794641497, 4292958915
    .word 2849671835, 2148064486, 2585647172, 3221027935, 2639808789, 1076353063, 1187901612, 3222184380
    .word 0, 0, 0, 1078198272, 229585363, 3219564758, 2476370265, 2146581351
    .word 3469908286, 488863, 0, 2147483648, 2339807720, 3219692628, 0, 3224895488
    .word 0, 2146435072, 4115580922, 1340932, 1297075651, 2146762754, 2503705998, 1076615427
    .word 2433298428, 1079263430, 3347280863, 3222781337, 0, 0, 0, 4293918720
    .word 2174802439, 1073170148, 1800204973, 599884, 3681907135, 2109128756, 0, 3221880832
    .word 0, 1074790400, 833444253, 2146814292, 3682957317, 2146723470, 0, 3221225472
    .word 448076975, 976530, 2604704352, 1219424, 2227519950, 1415000145, 321493133, 2146163773
    .word 4047178862, 4293105337, 713031382, 3219472412, 1650447090, 2598712423, 1966321138, 1078306137
    .word 692112972, 3219778106, 0, 3222011904, 13, 4294443008, 4253911404, 1076681743
    .word 581691770, 1074696443, 4, 2146959360, 1086788900, 4292914795, 1870050777, 4293161417
    .word 3944664607, 1071464061, 923446563, 1078108875, 1030859934, 2145459335, 2522552545, 1070700667
    .word 2666790281, 2146519797, 1035498956, 4289102535, 998245095, 2147999861, 0, 0
    .word 0, 2147483648, 3209132075, 1079553459, 2845701374, 1071362867, 3936096179, 904272
    .word 1249164588, 2148204152, 3, 4294443008, 3, 2146959360, 286253161, 2001440165
    .word 3240120531, 3218346664, 0, 1075445760, 879274697, 651857, 1026884147, 2148284081
    .word 1962956082, 3218511185, 0, 2147483648, 2224469494, 2149514864, 2415988857, 4293057397
    .word 0, 4293918720, 2, 2146959360, 3798708136, 1799125, 1, 2146959360
    .word 0, 1074397184, 3120453528, 2146096554, 944990709, 456431767, 0, 4293918720
    .word 0, 3223977984, 0, 2146435072, 14, 4294443008, 3924148129, 289500
    .word 3974286425, 3227590053, 1300546362, 1078110072, 0, 0, 2870755081, 3909042696
    .word 2379415981, 2145448412, 1556752826, 438305, 1714314806, 1079666901, 0, 1073610752
    .word 0, 2147483648, 704296891, 1075827159, 4, 4294443008, 3512736460, 3226125247
    .word 0, 2147483648, 905290886, 1074475063, 2683785095, 3221017639, 3378921347, 4294405393
    .word 537036612, 104581, 387738392, 3216036377, 2252578109, 2149408959, 2481308439, 2148452285
    .word 0, 4293918720, 1869276653, 3228012141, 2755090593, 1070675092, 0, 3225681920
    .word 0, 2146435072, 3426248794, 1666279, 4282532499, 3225113112, 2203193799, 2146465677
    .word 0, 2147483648, 2301493284, 4293647697, 1238175511, 2146707367, 3503095434, 2147576952
    .word 123816787, 2146923587, 3837167088, 2468067579, 147261490, 3218277937, 2101101772, 1078391896
    .word 0, 0, 1769900228, 1803478, 0, 3220832256, 0, 0
    .word 856552326, 838683876, 2455490173, 1069883428, 0, 4293918720, 3849050882, 1609116787
    .word 2088760921, 4294085355, 13, 2146959360, 0, 0, 3022656964, 3223794426
    .word 1547770882, 2147842805, 2419594632, 3217117249, 0, 2146435072, 0, 2146435072
    .word 702926195, 4293999426, 4209814689, 2148132002, 243410102, 1072519082, 1311887679, 2149095252
    .word 2484922766, 396872, 0, 1075970048, 3022591182, 3227956528, 2676119287, 1073954456
    .word 11, 2146959360, 920261210, 3228310912, 0, 1077018624, 0, 3224502272
    .word 2498717250, 2149140036, 3306714514, 1076261721, 3652158232, 1316992, 0, 3222405120
    .word 0, 2146435072, 4127912331, 2149290137, 2987441404, 1077121338, 4281763663, 4293844825
    .word 3135739229, 2731754284, 3318080977, 1078313152, 0, 2147483648, 0, 4294443008
    .word 2275531954, 4157675809, 2992762891, 1457981, 1391838773, 1079425428, 3224945306, 1728115
    .word 2344286032, 3216681896, 2366709019, 4293981312, 4279094889, 4294050282, 3417078153, 3553104559
    .word 0, 0, 2597708612, 3218957907, 0, 3224109056, 2604118903, 772550657
    .word 3468540696, 1156245, 487345950, 4293300001, 2631384937, 3216651182, 851003624, 3224595535
    .word 979719719, 3216116654, 1878115073, 2148592278, 1902340653, 416260, 3954497825, 3226521499
    .word 1576690210, 3226798354, 1502485261, 1076977372, 0, 2146435072, 2153531321, 1865787
    .word 2861119870, 4293106376, 870278917, 3367641801, 894110158, 3225109900, 121469549, 1543849877
    .word 0, 0, 3162747262, 3029818647, 0, 1072824320, 1473203665, 2146917268
    .word 1994995631, 4294393705, 4276034415, 2148682110, 2132594798, 4293130222, 0, 2146435072
    .word 0, 2146435072, 0, 4293918720, 0, 3220701184, 541813702, 2149140313
    .word 0, 1077542912, 4043910062, 3227343791, 0, 3225157632, 2575058399, 1072893232
    .word 0, 0, 0, 2146435072, 0, 2146435072, 0, 0
    .word 0, 0, 3743772862, 1079182528, 3490373000, 1076196509, 0, 4293918720
    .word 3463744001, 1077242082, 6, 2146959360, 1974321757, 2002603, 0, 1074003968
    .word 2808699651, 4293070695, 3810354090, 2148715958, 4267637458, 3219021033, 2949009019, 3197983380
    .word 1915539790, 694652605, 265729679, 1073967298, 0, 2147483648, 0, 1078591488
    .word 0, 2147483648, 0, 4293918720, 1479521847, 4294113222, 828701514, 1079988168
    .word 348516002, 2147670451, 1757496652, 3792804677, 1568314745, 4294418974, 925166554, 1079129024
    .word 875902019, 3218635393, 394237464, 1075838794, 3369374552, 1870763, 3692916653, 4294015090
    .word 0, 4293918720, 573087726, 1525689, 2655712093, 4294261154, 128361571, 3259180334
    .word 795240848, 3806125852, 2, 4294443008, 1278481317, 4293264437, 2290155497, 3225426902
    .word 0, 2147483648, 801056050, 3228324266, 2788134457, 1072095742, 0, 4293918720
    .word 0, 2146435072, 1935147786, 1949325233, 2347539523, 4294308306, 3850981469, 3216304653
mem:
    .word 946454252, 4195391695, 217755677, 4065675941, 3652859753, 1130598880, 3955202473, 1743115748
    .word 2842063298, 2691166640, 3432989000, 2151921826, 4176173239, 3663683144, 2327560364, 3308067851
    .word 2935496562, 613406139, 1871669473, 3641464999, 926965227, 3529039346, 2380583071, 398211908
    .word 2966980867, 1246317075, 522585579, 2331158879, 1928919649, 4188586293, 2671119996, 2409168017
    .word 2457926771, 1778736550, 3389861047, 1764951958, 560833984, 2160514536, 3214955479, 1697100597
    .word 1841420019, 781741611, 2667707301, 3060554626, 485630850, 2952556920, 84446887, 3359243724
    .word 1051461995, 3170183329, 2822052095, 1767260524, 289173909, 3656867845, 1806758012, 2235360417
    .word 2222400974, 3372161114, 3735923744, 436559592, 3808576499, 943193206, 1939759518, 2322261699
    .word 2516349417, 932046473, 4133912415, 1045592490, 2435198342, 1712275474, 1512772992, 2832205475
    .word 712810265, 70013822, 947122895, 1775307055, 2635680481, 2229002381, 4290027957, 3234885994
    .word 2530301685, 1168056508, 2244096290, 3790526220, 1288364544, 2947785647, 529335831, 3753634626
    .word 3664734580, 853345789, 3324285595, 4096268616, 137817399, 2766559589, 3413324847, 2197877546
    .word 336440636, 490343027, 4039946152, 2949244058, 2770626337, 2877675842, 3476803083, 126771337
    .word 2348500676, 1559292658, 3952730515, 2904893605, 635771188, 503569818, 1767091838, 3076235647
    .word 3191627516, 495446878, 961130761, 956057447, 4208998749, 3529355844, 2884883886, 2833890006
    .word 3390777190, 343216590, 997742985, 399376057, 117865991, 95037848, 2631451637, 790879822
    .word 809473229, 1807872414, 3670443516, 1760741887, 1265112781, 2691345404, 3575234442, 26064368
    .word 1269572078, 1136144879, 2359921330, 3888790207, 2428262036, 886005741, 557676725, 3767330916
    .word 2556280758, 1436749149, 3576091536, 1469857486, 2518676852, 3338927974, 3921763088, 150577715
    .word 1652989134, 4071731815, 2526758363, 1264185977, 2780863534, 3585024827, 977974269, 2305916075
    .word 2506212827, 3076798208, 3548351021, 2041398772, 3267344624, 2278693759, 412498661, 1857463956
    .word 1326261011, 1562266054, 1472023768, 1855209946, 440333799, 94121084, 2496068423, 1461560165
    .word 2055748808, 2945168239, 2260066719, 2889213189, 3059151694, 2128283354, 3383417691, 1899103037
    .word 2724244603, 2226114024, 1360068745, 1034839462, 9323587, 1565682790, 2796336207, 3961544348
    .word 1492920237, 845185472, 2812208522, 2984099414, 3614473466, 145707340, 2427509201, 2282293010
    .word 3504999734, 2299223309, 3458043778, 4183179731, 308459051, 223219135, 1924926132, 2018885086
    .word 1419734902, 1857024252, 1664841221, 3515431395, 2713205828, 3717375512, 3449760413, 3219651894
    .word 60988358, 2429062156, 4070405057, 2061040671, 1756455122, 3215077331, 3436579025, 426107230
    .word 2520285957, 2192330668, 3915517071, 479024259, 3842873334, 2093421933, 1224582894, 130441299
    .word 2819525711, 1676020720, 1410059152, 4252416681, 3880582313, 3957817007, 4263369241, 1898531143
    .word 3386242184, 1069286905, 1376577753, 1676305044, 2325412820, 2660256413, 1126589637, 858155557
    .word 867611931, 76150936, 766714628, 3383243129, 2891394659, 1616869445, 3742218726, 289464131
    .word 2149855037, 2846127095, 2459668173, 840733254, 2559931740, 859682293, 503638062, 565237641
    .word 1482558166, 572572830, 479176125, 3205691401, 1965074184, 1470362396, 1881354524, 3192017717
    .word 4275145477, 2342390636, 2856643751, 456970288, 2317998581, 3823914885, 3931439329, 162651838
    .word 3608042352, 654926021, 833820683, 11727217, 1580258092, 2618011648, 510547204, 1362720792
    .word 2975287454, 731683656, 2117749925, 3243014149, 116407416, 1883142340, 1541819895, 72199822
    .word 39795277, 1731072068, 886288011, 2414275083, 409746489, 23636516, 1842812671, 2067725710
    .word 2531589303, 408524476, 165400788, 1270272784, 434110120, 3947587240, 2573119504, 4006998766
    .word 3693723636, 424517910, 3806485855, 4166383345, 763671985, 90308388, 4176888993, 4209543199
    .word 2629199365, 3311220103, 997233078, 1113131996, 3672550854, 662843371, 3779253064, 3826752285
    .word 4115250721, 821636405, 514866469, 2059959841, 3063444394, 1579326518, 2174471613, 739915804
    .word 2659270887, 2819750320, 2004084581, 427041676, 4210860269, 854843290, 3668531112, 164528132
    .word 1038708809, 3098292365, 2633045901, 2290336527, 1278237974, 682634331, 2059504699, 2306774652
    .word 3644497402, 3020085292, 1950852510, 633877651, 132425600, 3822988743, 73685066, 787682509
    .word 3907888218, 601087602, 2314400986, 2459151230, 2373288398, 1559133945, 2159230131, 2204368905
    .word 4051943673, 2078590904, 2603620681, 237143105, 3887479518, 2248323456, 2808919014, 982670615
    .word 2494212782, 919252100, 1058173895, 3090865112, 2803526598, 722928923, 4234787563, 3442731476
    .word 3206204255, 1085716398, 1886494905, 974356124, 3952936684, 3685850360, 3355800724, 869070599
    .word 293131149, 1174286822, 344811727, 733899129, 1962685387, 3528884067, 3341606442, 2683787753
    .word 3274900839, 3918538366, 2118530818, 3834792651, 2648459468, 3642532143, 1490894185, 3674256474
    .word 4221017078, 2905620723, 2306007058, 3880041044, 460427556, 3123778499, 3214187934, 2729146634
    .word 3699657836, 1200624602, 3009311521, 1368680985, 3077712986, 1826670373, 3166210315, 1464525224
    .word 1654087831, 3308404140, 526112630, 2765496445, 3785939130, 2741638062, 3131072033, 4118073552
    .word 3917799093, 2824539823, 3857159861, 2485187191, 93300123, 1331348263, 1756823140, 4079691710
    .word 2999037788, 1841665487, 2099347993, 4152899586, 3745478492, 2688308067, 4103193739, 3627371778
    .word 787883155, 226026112, 2221660905, 2588685713, 3341967058, 19911172, 1554449493, 415192132
    .word 1896378131, 837275794, 3884512985, 1913038394, 26822280, 3448280764, 1844743418, 3065354057
    .word 1023782470, 121024984, 4293670875, 299820131, 401864818, 3045016359, 3894129113, 114728560
    .word 3192383506, 2217194386, 3964575777, 2487142613, 965284821, 3853338615, 1858930909, 3237139183
    .word 2804165755, 1255049648, 149015182, 1947321536, 1427047704, 4220310848, 721046364, 602460007
    .word 3841484333, 4219840036, 2121784332, 768417, 188423404, 2754753675, 2695068921, 758125707
    .word 1281870440, 1647427406, 2910121486, 244571405, 2371648797, 1392830011, 4192006325, 44565741
    .word 822843503, 333643796, 957944790, 689475217, 1724743011, 65668241, 2258649731, 3073542588
.bss
.balign 64
dump: .space 4096

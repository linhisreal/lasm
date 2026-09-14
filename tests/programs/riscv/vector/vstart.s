# exit: 0
        .macro  from element, instruction:vararg
        csrwi   vstart, \element
        \instruction
        .endm

        .macro  see register
        csrr    s2, vstart
        la      a0, buffer
        vs1r.v  \register, (a0)
        call    show
        .endm

        .text
        .globl  _start
_start:
        la      s0, numbers
        vsetivli t0, 8, e16, m1, ta, ma
        vle16.v v1, (s0)
        vid.v   v2
        vmv.v.i v0, 13
        li      s1, 0x1234
        from    3, vadd.vv v8, v1, v2
        see     v8
        from    2, vadd.vx v8, v1, s1, v0.t
        see     v8
        from    5, vmul.vv v8, v1, v2
        see     v8
        from    9, vsub.vv v8, v1, v2
        see     v8
        from    1, vmerge.vxm v8, v1, s1, v0
        see     v8
        from    7, vmv.v.x v8, s1
        see     v8
        from    4, vmseq.vv v8, v1, v1
        see     v8
        from    3, vmand.mm v8, v1, v2
        see     v8
        from    3, vmxnor.mm v8, v2, v2
        see     v8
        from    3, vslideup.vi v8, v1, 1
        see     v8
        from    1, vslideup.vi v8, v1, 5
        see     v8
        from    4, vslidedown.vi v8, v1, 2
        see     v8
        from    0, vslide1up.vx v8, v1, s1
        see     v8
        from    1, vslide1up.vx v8, v1, s1
        see     v8
        from    7, vslide1down.vx v8, v1, s1
        see     v8
        from    2, vrgather.vv v8, v1, v2
        see     v8
        from    1, vmv.s.x v8, s1
        see     v8
        from    3, vid.v v8
        see     v8
        from    2, vmacc.vv v8, v1, v2
        see     v8
        from    6, vwadd.vv v8, v1, v2
        see     v8
        from    3, vle16.v v8, (s0)
        see     v8
        from    5, vle8.v v8, (s0)
        see     v8
        from    3, vle16ff.v v8, (s0)
        see     v8
        from    2, vlse16.v v8, (s0), t0
        see     v8
        from    6, vluxei16.v v8, (s0), v2
        see     v8
        from    4, vlseg2e16.v v8, (s0)
        see     v8
        from    3, vlm.v v8, (s0)
        see     v8
        from    1, vl1re32.v v8, (s0)
        see     v8
        from    3, vl1re8.v v8, (s0)
        see     v8
        from    3, vmv1r.v v8, v1
        see     v8
        la      s3, space
        from    3, vse16.v v1, (s3)
        from    5, vs1r.v v1, (s3)
        vle16.v v8, (s3)
        see     v8
        vsetivli t0, 4, e32, m1, ta, ma
        vle32.v v3, (s0)
        from    1, vfadd.vv v8, v3, v3
        see     v8
        from    2, vfcvt.f.x.v v8, v3
        see     v8
        from    3, vfmv.v.f v8, fa0
        see     v8
        fsflags zero
        vfmv.v.f v4, fa0
        from    3, vfdiv.vv v8, v4, v4
        see     v8
        frflags a0
        call    word
        csrwi   vstart, 3
        csrwi   vstart, 0
        vadd.vv v8, v2, v2
        see     v8
        csrwi   vstart, 3
        vsetivli t0, 4, e32, m1, ta, ma
        csrr    a0, vstart
        call    word
        csrwi   vstart, 2
        vmv.x.s a0, v1
        call    word
        csrr    a0, vstart
        call    word
        vmv.v.i v5, 9
        from    3, vmsge.vx v8, v1, s1
        see     v8
        from    2, vmsgeu.vx v8, v1, s1, v0.t
        see     v8
        from    3, vmsge.vx v8, v1, s1, v0.t, v5
        see     v8
        see     v5
        vmv.v.i v0, 13
        from    2, vmsgeu.vx v0, v1, s1, v0.t, v5
        see     v0
        see     v5
        vmv.v.i v0, 13
        vmsge.vx v8, v1, s1, v0.t, v5
        see     v8
        see     v5
        li      a0, 0
        li      a7, 93
        ecall

# Prints the buffer's words and vstart before them.
show:   mv      s4, ra
        mv      a0, s2
        call    digits
        la      s5, buffer
        li      s6, 4
1:      lw      a0, 0(s5)
        call    digits
        addi    s5, s5, 4
        addi    s6, s6, -1
        bnez    s6, 1b
        li      a0, 10
        call    put
        mv      ra, s4
        ret

word:   mv      s4, ra
        call    digits
        li      a0, 10
        call    put
        mv      ra, s4
        ret

digits: mv      s7, ra
        mv      s8, a0
        li      s9, 28
1:      srl     a0, s8, s9
        andi    a0, a0, 15
        addi    a0, a0, 48
        li      a1, 58
        blt     a0, a1, 2f
        addi    a0, a0, 39
2:      call    put
        addi    s9, s9, -4
        bgez    s9, 1b
        li      a0, 32
        call    put
        mv      ra, s7
        ret

put:    la      a1, character
        sb      a0, 0(a1)
        li      a0, 1
        li      a2, 1
        li      a7, 64
        ecall
        ret

        .data
        .balign 8
numbers: .half  5, 0x8001, 0x7fff, 40, 0xffff, 6, 0x1111, 300, 9, 8, 7, 6, 5, 4, 3, 2
        .half   100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115
        .half   116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131
buffer: .zero   128
space:  .zero   128
character: .byte 0

    .data
    .p2align 3
halves:
    .half 0x0, 0x8000, 0x3c00, 0xbc00, 0x7c00, 0xfc00, 0x7e00, 0x7d01, 0x1, 0x83ff, 0x400, 0x7bff, 0x3555, 0xb800, 0x4248, 0x6bff, 0x4100, 0xc3ff
    .p2align 2
singles:
    .word 0x0, 0x80000000, 0x3f800000, 0xbf800000, 0x7f800000, 0xff800000, 0x7fc00000, 0x7f800001, 0x33000000, 0x33000001, 0x387fc000, 0x477fefff, 0x477ff000, 0x3eaaaaab, 0xc0490fdb, 0x1, 0x7f7fffff, 0x42280000
    .p2align 3
doubles:
    .word 0x0, 0x0, 0x0, 0x80000000, 0x0, 0x3ff80000, 0x0, 0xc0040000, 0x8800759c, 0x7e37e43c, 0x1c0000, 0xc1f00000
    .word 0x2, 0x43e00000, 0xcf396d64, 0xc4502ce9, 0x0, 0x41e00000, 0x100000, 0xc1e00000, 0x1eb851ec, 0x400feb85, 0x8b70e62b, 0x1268
    .word 0x0, 0x45300000, 0x0, 0x7ff00000, 0x0, 0xfff00000, 0x0, 0x7ff80000, 0x1, 0x7ff00000, 0x1, 0x3f100000
text:
    .ascii "00000000 00000000\n"
    .text
    .globl _start
_start:
    addi sp, sp, -16
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case0:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fadd.h fa0, fa1, fa2
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done0
    j case0
done0:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case1:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fsub.h fa0, fa1, fa2
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done1
    j case1
done1:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case2:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fmul.h fa0, fa1, fa2
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done2
    j case2
done2:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case3:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fdiv.h fa0, fa1, fa2
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done3
    j case3
done3:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case4:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fadd.h fa0, fa1, fa2, rdn
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done4
    j case4
done4:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case5:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fmul.h fa0, fa1, fa2, rmm
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done5
    j case5
done5:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case6:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fsqrt.h fa0, fa1
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done6
    j case6
done6:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case7:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fmv.h.x fa3, s6
    fmadd.h fa0, fa1, fa2, fa3
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done7
    j case7
done7:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case8:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fmv.h.x fa3, s6
    fmsub.h fa0, fa1, fa2, fa3
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done8
    j case8
done8:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case9:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fmv.h.x fa3, s6
    fnmadd.h fa0, fa1, fa2, fa3
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done9
    j case9
done9:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case10:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fmv.h.x fa3, s6
    fnmsub.h fa0, fa1, fa2, fa3
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done10
    j case10
done10:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case11:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fmin.h fa0, fa1, fa2
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done11
    j case11
done11:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case12:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fmax.h fa0, fa1, fa2
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done12
    j case12
done12:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case13:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fsgnj.h fa0, fa1, fa2
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done13
    j case13
done13:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case14:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fsgnjn.h fa0, fa1, fa2
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done14
    j case14
done14:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case15:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fsgnjx.h fa0, fa1, fa2
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done15
    j case15
done15:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case16:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fminm.h fa0, fa1, fa2
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done16
    j case16
done16:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case17:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fmaxm.h fa0, fa1, fa2
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done17
    j case17
done17:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case18:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    feq.h a0, fa1, fa2
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done18
    j case18
done18:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case19:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    flt.h a0, fa1, fa2
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done19
    j case19
done19:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case20:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fle.h a0, fa1, fa2
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done20
    j case20
done20:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case21:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fgt.h a0, fa1, fa2
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done21
    j case21
done21:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case22:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fge.h a0, fa1, fa2
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done22
    j case22
done22:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case23:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fltq.h a0, fa1, fa2
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done23
    j case23
done23:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case24:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fleq.h a0, fa1, fa2
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done24
    j case24
done24:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case25:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fmv.h fa0, fa1
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done25
    j case25
done25:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case26:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fneg.h fa0, fa1
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done26
    j case26
done26:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case27:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fabs.h fa0, fa1
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done27
    j case27
done27:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case28:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fclass.h a0, fa1
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done28
    j case28
done28:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case29:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fround.h fa0, fa1, rne
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done29
    j case29
done29:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case30:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fround.h fa0, fa1, rtz
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done30
    j case30
done30:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case31:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fround.h fa0, fa1, rdn
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done31
    j case31
done31:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case32:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fround.h fa0, fa1, rup
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done32
    j case32
done32:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case33:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fround.h fa0, fa1, rmm
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done33
    j case33
done33:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case34:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    froundnx.h fa0, fa1, rne
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done34
    j case34
done34:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case35:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    froundnx.h fa0, fa1, rtz
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done35
    j case35
done35:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case36:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    froundnx.h fa0, fa1, rdn
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done36
    j case36
done36:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case37:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    froundnx.h fa0, fa1, rup
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done37
    j case37
done37:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case38:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    froundnx.h fa0, fa1, rmm
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done38
    j case38
done38:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case39:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fcvt.w.h a0, fa1, rne
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done39
    j case39
done39:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case40:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fcvt.w.h a0, fa1, rtz
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done40
    j case40
done40:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case41:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fcvt.w.h a0, fa1, rdn
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done41
    j case41
done41:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case42:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fcvt.w.h a0, fa1, rup
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done42
    j case42
done42:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case43:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fcvt.w.h a0, fa1, rmm
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done43
    j case43
done43:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case44:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fcvt.wu.h a0, fa1, rne
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done44
    j case44
done44:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case45:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fcvt.wu.h a0, fa1, rtz
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done45
    j case45
done45:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case46:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fcvt.wu.h a0, fa1, rdn
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done46
    j case46
done46:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case47:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fcvt.wu.h a0, fa1, rup
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done47
    j case47
done47:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case48:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fcvt.wu.h a0, fa1, rmm
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done48
    j case48
done48:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case49:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fcvt.s.h fa0, fa1
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done49
    j case49
done49:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case50:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fcvt.d.h fa0, fa1
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done50
    j case50
done50:
    call show
    la s0, halves
    li a6, 4660
    mv s6, a6
    call begin
case51:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fmv.x.h a0, fa1
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done51
    j case51
done51:
    call show
    la s0, halves
    li a6, 15361
    mv s6, a6
    call begin
case52:
    slli a1, s2, 1
    add a1, a1, s0
    flh fa1, 0(a1)
    slli a2, s3, 1
    add a2, a2, s0
    flh fa2, 0(a2)
    csrw fflags, zero
    fcvt.s.bf16 fa0, fa1
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done52
    j case52
done52:
    call show
    la s0, singles
    li a6, 4660
    mv s6, a6
    call begin
case53:
    slli a1, s2, 2
    add a1, a1, s0
    flw fa1, 0(a1)
    slli a2, s3, 2
    add a2, a2, s0
    flw fa2, 0(a2)
    csrw fflags, zero
    fcvt.h.s fa0, fa1, rne
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done53
    j case53
done53:
    call show
    la s0, singles
    li a6, 15361
    mv s6, a6
    call begin
case54:
    slli a1, s2, 2
    add a1, a1, s0
    flw fa1, 0(a1)
    slli a2, s3, 2
    add a2, a2, s0
    flw fa2, 0(a2)
    csrw fflags, zero
    fcvt.h.s fa0, fa1, rtz
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done54
    j case54
done54:
    call show
    la s0, singles
    li a6, 4660
    mv s6, a6
    call begin
case55:
    slli a1, s2, 2
    add a1, a1, s0
    flw fa1, 0(a1)
    slli a2, s3, 2
    add a2, a2, s0
    flw fa2, 0(a2)
    csrw fflags, zero
    fcvt.h.s fa0, fa1, rdn
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done55
    j case55
done55:
    call show
    la s0, singles
    li a6, 15361
    mv s6, a6
    call begin
case56:
    slli a1, s2, 2
    add a1, a1, s0
    flw fa1, 0(a1)
    slli a2, s3, 2
    add a2, a2, s0
    flw fa2, 0(a2)
    csrw fflags, zero
    fcvt.h.s fa0, fa1, rup
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done56
    j case56
done56:
    call show
    la s0, singles
    li a6, 4660
    mv s6, a6
    call begin
case57:
    slli a1, s2, 2
    add a1, a1, s0
    flw fa1, 0(a1)
    slli a2, s3, 2
    add a2, a2, s0
    flw fa2, 0(a2)
    csrw fflags, zero
    fcvt.h.s fa0, fa1, rmm
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done57
    j case57
done57:
    call show
    la s0, singles
    li a6, 15361
    mv s6, a6
    call begin
case58:
    slli a1, s2, 2
    add a1, a1, s0
    flw fa1, 0(a1)
    slli a2, s3, 2
    add a2, a2, s0
    flw fa2, 0(a2)
    csrw fflags, zero
    fcvt.bf16.s fa0, fa1, rne
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done58
    j case58
done58:
    call show
    la s0, singles
    li a6, 4660
    mv s6, a6
    call begin
case59:
    slli a1, s2, 2
    add a1, a1, s0
    flw fa1, 0(a1)
    slli a2, s3, 2
    add a2, a2, s0
    flw fa2, 0(a2)
    csrw fflags, zero
    fcvt.bf16.s fa0, fa1, rtz
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done59
    j case59
done59:
    call show
    la s0, singles
    li a6, 15361
    mv s6, a6
    call begin
case60:
    slli a1, s2, 2
    add a1, a1, s0
    flw fa1, 0(a1)
    slli a2, s3, 2
    add a2, a2, s0
    flw fa2, 0(a2)
    csrw fflags, zero
    fcvt.bf16.s fa0, fa1, rdn
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done60
    j case60
done60:
    call show
    la s0, singles
    li a6, 4660
    mv s6, a6
    call begin
case61:
    slli a1, s2, 2
    add a1, a1, s0
    flw fa1, 0(a1)
    slli a2, s3, 2
    add a2, a2, s0
    flw fa2, 0(a2)
    csrw fflags, zero
    fcvt.bf16.s fa0, fa1, rup
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done61
    j case61
done61:
    call show
    la s0, singles
    li a6, 15361
    mv s6, a6
    call begin
case62:
    slli a1, s2, 2
    add a1, a1, s0
    flw fa1, 0(a1)
    slli a2, s3, 2
    add a2, a2, s0
    flw fa2, 0(a2)
    csrw fflags, zero
    fcvt.bf16.s fa0, fa1, rmm
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done62
    j case62
done62:
    call show
    la s0, singles
    li a6, 4660
    mv s6, a6
    call begin
case63:
    slli a1, s2, 2
    add a1, a1, s0
    flw fa1, 0(a1)
    slli a2, s3, 2
    add a2, a2, s0
    flw fa2, 0(a2)
    csrw fflags, zero
    fminm.s fa0, fa1, fa2
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done63
    j case63
done63:
    call show
    la s0, singles
    li a6, 15361
    mv s6, a6
    call begin
case64:
    slli a1, s2, 2
    add a1, a1, s0
    flw fa1, 0(a1)
    slli a2, s3, 2
    add a2, a2, s0
    flw fa2, 0(a2)
    csrw fflags, zero
    fmaxm.s fa0, fa1, fa2
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done64
    j case64
done64:
    call show
    la s0, singles
    li a6, 4660
    mv s6, a6
    call begin
case65:
    slli a1, s2, 2
    add a1, a1, s0
    flw fa1, 0(a1)
    slli a2, s3, 2
    add a2, a2, s0
    flw fa2, 0(a2)
    csrw fflags, zero
    fltq.s a0, fa1, fa2
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done65
    j case65
done65:
    call show
    la s0, singles
    li a6, 15361
    mv s6, a6
    call begin
case66:
    slli a1, s2, 2
    add a1, a1, s0
    flw fa1, 0(a1)
    slli a2, s3, 2
    add a2, a2, s0
    flw fa2, 0(a2)
    csrw fflags, zero
    fleq.s a0, fa1, fa2
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done66
    j case66
done66:
    call show
    la s0, singles
    li a6, 4660
    mv s6, a6
    call begin
case67:
    slli a1, s2, 2
    add a1, a1, s0
    flw fa1, 0(a1)
    slli a2, s3, 2
    add a2, a2, s0
    flw fa2, 0(a2)
    csrw fflags, zero
    fmv.x.w a0, fa1
    srai a0, a0, 11
    fcvt.h.w fa0, a0, rne
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done67
    j case67
done67:
    call show
    la s0, singles
    li a6, 15361
    mv s6, a6
    call begin
case68:
    slli a1, s2, 2
    add a1, a1, s0
    flw fa1, 0(a1)
    slli a2, s3, 2
    add a2, a2, s0
    flw fa2, 0(a2)
    csrw fflags, zero
    fmv.x.w a0, fa1
    srai a0, a0, 11
    fcvt.h.w fa0, a0, rup
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done68
    j case68
done68:
    call show
    la s0, singles
    li a6, 4660
    mv s6, a6
    call begin
case69:
    slli a1, s2, 2
    add a1, a1, s0
    flw fa1, 0(a1)
    slli a2, s3, 2
    add a2, a2, s0
    flw fa2, 0(a2)
    csrw fflags, zero
    fmv.x.w a0, fa1
    srli a0, a0, 14
    fcvt.h.wu fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done69
    j case69
done69:
    call show
    la s0, singles
    li a6, 15361
    mv s6, a6
    call begin
case70:
    slli a1, s2, 2
    add a1, a1, s0
    flw fa1, 0(a1)
    slli a2, s3, 2
    add a2, a2, s0
    flw fa2, 0(a2)
    csrw fflags, zero
    fadd.h fa0, fa1, fa1
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done70
    j case70
done70:
    call show
    la s0, doubles
    li a6, 4660
    mv s6, a6
    call begin
case71:
    slli a1, s2, 3
    add a1, a1, s0
    fld fa1, 0(a1)
    slli a2, s3, 3
    add a2, a2, s0
    fld fa2, 0(a2)
    csrw fflags, zero
    fcvt.h.d fa0, fa1, rne
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done71
    j case71
done71:
    call show
    la s0, doubles
    li a6, 15361
    mv s6, a6
    call begin
case72:
    slli a1, s2, 3
    add a1, a1, s0
    fld fa1, 0(a1)
    slli a2, s3, 3
    add a2, a2, s0
    fld fa2, 0(a2)
    csrw fflags, zero
    fcvt.h.d fa0, fa1, rtz
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done72
    j case72
done72:
    call show
    la s0, doubles
    li a6, 4660
    mv s6, a6
    call begin
case73:
    slli a1, s2, 3
    add a1, a1, s0
    fld fa1, 0(a1)
    slli a2, s3, 3
    add a2, a2, s0
    fld fa2, 0(a2)
    csrw fflags, zero
    fcvt.h.d fa0, fa1, rdn
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done73
    j case73
done73:
    call show
    la s0, doubles
    li a6, 15361
    mv s6, a6
    call begin
case74:
    slli a1, s2, 3
    add a1, a1, s0
    fld fa1, 0(a1)
    slli a2, s3, 3
    add a2, a2, s0
    fld fa2, 0(a2)
    csrw fflags, zero
    fcvt.h.d fa0, fa1, rup
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done74
    j case74
done74:
    call show
    la s0, doubles
    li a6, 4660
    mv s6, a6
    call begin
case75:
    slli a1, s2, 3
    add a1, a1, s0
    fld fa1, 0(a1)
    slli a2, s3, 3
    add a2, a2, s0
    fld fa2, 0(a2)
    csrw fflags, zero
    fcvt.h.d fa0, fa1, rmm
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done75
    j case75
done75:
    call show
    la s0, doubles
    li a6, 15361
    mv s6, a6
    call begin
case76:
    slli a1, s2, 3
    add a1, a1, s0
    fld fa1, 0(a1)
    slli a2, s3, 3
    add a2, a2, s0
    fld fa2, 0(a2)
    csrw fflags, zero
    fminm.d fa0, fa1, fa2
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done76
    j case76
done76:
    call show
    la s0, doubles
    li a6, 4660
    mv s6, a6
    call begin
case77:
    slli a1, s2, 3
    add a1, a1, s0
    fld fa1, 0(a1)
    slli a2, s3, 3
    add a2, a2, s0
    fld fa2, 0(a2)
    csrw fflags, zero
    fmaxm.d fa0, fa1, fa2
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done77
    j case77
done77:
    call show
    la s0, doubles
    li a6, 15361
    mv s6, a6
    call begin
case78:
    slli a1, s2, 3
    add a1, a1, s0
    fld fa1, 0(a1)
    slli a2, s3, 3
    add a2, a2, s0
    fld fa2, 0(a2)
    csrw fflags, zero
    fltq.d a0, fa1, fa2
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done78
    j case78
done78:
    call show
    la s0, doubles
    li a6, 4660
    mv s6, a6
    call begin
case79:
    slli a1, s2, 3
    add a1, a1, s0
    fld fa1, 0(a1)
    slli a2, s3, 3
    add a2, a2, s0
    fld fa2, 0(a2)
    csrw fflags, zero
    fleq.d a0, fa1, fa2
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done79
    j case79
done79:
    call show
    la s0, doubles
    li a6, 15361
    mv s6, a6
    call begin
case80:
    slli a1, s2, 3
    add a1, a1, s0
    fld fa1, 0(a1)
    slli a2, s3, 3
    add a2, a2, s0
    fld fa2, 0(a2)
    csrw fflags, zero
    fcvtmod.w.d a0, fa1, rtz
    fmv.w.x fa0, a0
    csrr a5, fflags
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    call step
    bltz s3, done80
    j case80
done80:
    call show
    li s4, 0
    li s5, 0
    fli.h fa0, -1.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, min
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 0.0000152587890625
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 0.000030517578125
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 0.00390625
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 0.0078125
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 0.0625
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 0.125
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 0.25
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 0.3125
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 0.375
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 0.4375
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 0.5
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 0.625
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 0.75
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 0.875
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 1.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 1.25
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 1.5
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 1.75
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 2.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 2.5
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 3.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 4.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 8.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 16.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 128.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 256.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 32768.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, 65536.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, inf
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.h fa0, nan
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    call show
    fli.s fa0, -1.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, min
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 0.0000152587890625
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 0.000030517578125
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 0.00390625
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 0.0078125
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 0.0625
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 0.125
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 0.25
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 0.3125
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 0.375
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 0.4375
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 0.5
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 0.625
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 0.75
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 0.875
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 1.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 1.25
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 1.5
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 1.75
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 2.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 2.5
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 3.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 4.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 8.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 16.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 128.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 256.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 32768.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, 65536.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, inf
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.s fa0, nan
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    call show
    fli.d fa0, -1.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, min
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 0.0000152587890625
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 0.000030517578125
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 0.00390625
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 0.0078125
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 0.0625
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 0.125
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 0.25
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 0.3125
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 0.375
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 0.4375
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 0.5
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 0.625
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 0.75
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 0.875
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 1.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 1.25
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 1.5
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 1.75
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 2.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 2.5
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 3.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 4.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 8.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 16.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 128.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 256.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 32768.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, 65536.0
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, inf
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    fli.d fa0, nan
    fsd fa0, 0(sp)
    lw a0, 0(sp)
    lw a4, 4(sp)
    li a5, 0
    li s2, 0
    li s3, 0
    call step
    call show
    li a0, 0
    li a7, 93
    ecall

begin:
    li s4, 0
    li s5, 0
    li s2, 0
    li s3, 17
    ret

# Mixes a0, a4 and the flags in a5 into s4 and s5, and moves s2 and s3 to the next pair.
step:
    li a3, 0x01000193
    mul s4, s4, a3
    xor s4, s4, a0
    mul s4, s4, a3
    xor s4, s4, a4
    mul s5, s5, a3
    xor s5, s5, a5
    addi s2, s2, 1
    li a3, 18
    bltu s2, a3, 1f
    li s2, 0
    addi s3, s3, -1
1:
    ret

show:
    la a1, text
    addi a2, a1, 8
    mv a0, s4
    li a6, 2
3:
    li a7, 8
1:
    andi a3, a0, 15
    srli a0, a0, 4
    addi a3, a3, 48
    li a4, 58
    bltu a3, a4, 2f
    addi a3, a3, 39
2:
    addi a2, a2, -1
    sb a3, 0(a2)
    addi a7, a7, -1
    bnez a7, 1b
    mv a0, s5
    addi a2, a1, 17
    addi a6, a6, -1
    bnez a6, 3b
    li a0, 1
    li a2, 18
    li a7, 64
    ecall
    ret

    .data
    .p2align 3
cells:
    .word 0x80ff7f01, 0x12345678
text:
    .ascii "00000000\n"

    .text
    .globl _start
_start:
    li s1, 0
    la s2, cells
    addi a4, s2, 0
    li a1, 0x80
    li a0, 0x0
    amoswap.b a0, a1, (a4)
    call step
    lw a0, 0(s2)
    call step
    addi a4, s2, 3
    li a1, 0x7f
    li a0, 0x0
    amoswap.b.aqrl a0, a1, (a4)
    call step
    lw a0, 0(s2)
    call step
    addi a4, s2, 6
    li a1, 0xff01
    li a0, 0x0
    amoadd.b a0, a1, (a4)
    call step
    lw a0, 4(s2)
    call step
    addi a4, s2, 1
    li a1, 0x8000
    li a0, 0x0
    amoadd.b.aqrl a0, a1, (a4)
    call step
    lw a0, 0(s2)
    call step
    addi a4, s2, 4
    li a1, 0x12345678
    li a0, 0x0
    amoxor.b a0, a1, (a4)
    call step
    lw a0, 4(s2)
    call step
    addi a4, s2, 7
    li a1, 0xffffffff
    li a0, 0x0
    amoxor.b.aqrl a0, a1, (a4)
    call step
    lw a0, 4(s2)
    call step
    addi a4, s2, 2
    li a1, 0x80
    li a0, 0x0
    amoand.b a0, a1, (a4)
    call step
    lw a0, 0(s2)
    call step
    addi a4, s2, 5
    li a1, 0x7f
    li a0, 0x0
    amoand.b.aqrl a0, a1, (a4)
    call step
    lw a0, 4(s2)
    call step
    addi a4, s2, 0
    li a1, 0xff01
    li a0, 0x0
    amoor.b a0, a1, (a4)
    call step
    lw a0, 0(s2)
    call step
    addi a4, s2, 3
    li a1, 0x8000
    li a0, 0x0
    amoor.b.aqrl a0, a1, (a4)
    call step
    lw a0, 0(s2)
    call step
    addi a4, s2, 6
    li a1, 0x12345678
    li a0, 0x0
    amomin.b a0, a1, (a4)
    call step
    lw a0, 4(s2)
    call step
    addi a4, s2, 1
    li a1, 0xffffffff
    li a0, 0x0
    amomin.b.aqrl a0, a1, (a4)
    call step
    lw a0, 0(s2)
    call step
    addi a4, s2, 4
    li a1, 0x80
    li a0, 0x0
    amomax.b a0, a1, (a4)
    call step
    lw a0, 4(s2)
    call step
    addi a4, s2, 7
    li a1, 0x7f
    li a0, 0x0
    amomax.b.aqrl a0, a1, (a4)
    call step
    lw a0, 4(s2)
    call step
    addi a4, s2, 2
    li a1, 0xff01
    li a0, 0x0
    amominu.b a0, a1, (a4)
    call step
    lw a0, 0(s2)
    call step
    addi a4, s2, 5
    li a1, 0x8000
    li a0, 0x0
    amominu.b.aqrl a0, a1, (a4)
    call step
    lw a0, 4(s2)
    call step
    addi a4, s2, 0
    li a1, 0x12345678
    li a0, 0x0
    amomaxu.b a0, a1, (a4)
    call step
    lw a0, 0(s2)
    call step
    addi a4, s2, 3
    li a1, 0xffffffff
    li a0, 0x0
    amomaxu.b.aqrl a0, a1, (a4)
    call step
    lw a0, 0(s2)
    call step
    addi a4, s2, 6
    li a1, 0x80
    li a0, 0x34
    amocas.b a0, a1, (a4)
    call step
    lw a0, 4(s2)
    call step
    addi a4, s2, 1
    li a1, 0x7f
    li a0, 0xabcd00ff
    amocas.b.aqrl a0, a1, (a4)
    call step
    lw a0, 0(s2)
    call step
    call show
    addi a4, s2, 4
    li a1, 0xff01
    li a0, 0x0
    amoswap.h a0, a1, (a4)
    call step
    lw a0, 4(s2)
    call step
    addi a4, s2, 6
    li a1, 0x8000
    li a0, 0x0
    amoswap.h.aqrl a0, a1, (a4)
    call step
    lw a0, 4(s2)
    call step
    addi a4, s2, 2
    li a1, 0x12345678
    li a0, 0x0
    amoadd.h a0, a1, (a4)
    call step
    lw a0, 0(s2)
    call step
    addi a4, s2, 4
    li a1, 0xffffffff
    li a0, 0x0
    amoadd.h.aqrl a0, a1, (a4)
    call step
    lw a0, 4(s2)
    call step
    addi a4, s2, 0
    li a1, 0x80
    li a0, 0x0
    amoxor.h a0, a1, (a4)
    call step
    lw a0, 0(s2)
    call step
    addi a4, s2, 2
    li a1, 0x7f
    li a0, 0x0
    amoxor.h.aqrl a0, a1, (a4)
    call step
    lw a0, 0(s2)
    call step
    addi a4, s2, 6
    li a1, 0xff01
    li a0, 0x0
    amoand.h a0, a1, (a4)
    call step
    lw a0, 4(s2)
    call step
    addi a4, s2, 0
    li a1, 0x8000
    li a0, 0x0
    amoand.h.aqrl a0, a1, (a4)
    call step
    lw a0, 0(s2)
    call step
    addi a4, s2, 4
    li a1, 0x12345678
    li a0, 0x0
    amoor.h a0, a1, (a4)
    call step
    lw a0, 4(s2)
    call step
    addi a4, s2, 6
    li a1, 0xffffffff
    li a0, 0x0
    amoor.h.aqrl a0, a1, (a4)
    call step
    lw a0, 4(s2)
    call step
    addi a4, s2, 2
    li a1, 0x80
    li a0, 0x0
    amomin.h a0, a1, (a4)
    call step
    lw a0, 0(s2)
    call step
    addi a4, s2, 4
    li a1, 0x7f
    li a0, 0x0
    amomin.h.aqrl a0, a1, (a4)
    call step
    lw a0, 4(s2)
    call step
    addi a4, s2, 0
    li a1, 0xff01
    li a0, 0x0
    amomax.h a0, a1, (a4)
    call step
    lw a0, 0(s2)
    call step
    addi a4, s2, 2
    li a1, 0x8000
    li a0, 0x0
    amomax.h.aqrl a0, a1, (a4)
    call step
    lw a0, 0(s2)
    call step
    addi a4, s2, 6
    li a1, 0x12345678
    li a0, 0x0
    amominu.h a0, a1, (a4)
    call step
    lw a0, 4(s2)
    call step
    addi a4, s2, 0
    li a1, 0xffffffff
    li a0, 0x0
    amominu.h.aqrl a0, a1, (a4)
    call step
    lw a0, 0(s2)
    call step
    addi a4, s2, 4
    li a1, 0x80
    li a0, 0x0
    amomaxu.h a0, a1, (a4)
    call step
    lw a0, 4(s2)
    call step
    addi a4, s2, 6
    li a1, 0x7f
    li a0, 0x0
    amomaxu.h.aqrl a0, a1, (a4)
    call step
    lw a0, 4(s2)
    call step
    addi a4, s2, 2
    li a1, 0xff01
    li a0, 0x81
    amocas.h a0, a1, (a4)
    call step
    lw a0, 0(s2)
    call step
    addi a4, s2, 4
    li a1, 0x8000
    li a0, 0xabcdff78
    amocas.h.aqrl a0, a1, (a4)
    call step
    lw a0, 4(s2)
    call step
    call show
    li a0, 0x800000
    li a1, 0x11112222
    amocas.w a0, a1, (s2)
    call step
    lw a0, 0(s2)
    call step
    li a0, 0x5
    li a1, 0x7
    amocas.w.aq a0, a1, (s2)
    call step
    lw a0, 0(s2)
    call step
    li a0, 0x11112222
    li a1, 0x56788000
    li a2, 0x55556666
    li a3, 0x77778888
    amocas.d a0, a2, (s2)
    mv s4, a1
    call step
    mv a0, s4
    call step
    lw a0, 0(s2)
    call step
    lw a0, 4(s2)
    call step
    li a0, 0x55556666
    li a1, 0x77778889
    li a2, 0x55556666
    li a3, 0x77778888
    amocas.d a0, a2, (s2)
    mv s4, a1
    call step
    mv a0, s4
    call step
    lw a0, 0(s2)
    call step
    lw a0, 4(s2)
    call step
    lb.aq a0, (s2)
    call step
    li a1, 0x99
    sh.rl a1, (s2)
    lw.aqrl a0, (s2)
    call step
    call show
    wrs.nto
    wrs.sto
    li a0, 0
    li a7, 93
    ecall

step:
    li a5, 31
    mul s1, s1, a5
    xor s1, s1, a0
    ret

show:
    mv a0, s1
    la a1, text
    addi a2, a1, 8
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
    bne a2, a1, 1b
    li a0, 1
    li a2, 9
    li a7, 64
    ecall
    ret

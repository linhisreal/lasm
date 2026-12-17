# exit: 0
    .data
value: .word 0x12345678
counter: .word 10
    .bss
buf: .zero 16

    .text
main:
    addi sp, sp, -16
    sw ra, 12(sp)
    fence
    fence rw, w
    fence.i
    fence.tso
    pause
    nop

    li s0, -5
    li s1, 0x80
    sltz a0, s0
    call print_hex
    sgtz a0, s1
    call print_hex
    sext.b a0, s1
    call print_hex
    li s7, 0xfedc8765
    sext.h a0, s7
    call print_hex
    zext.h a0, s7
    call print_hex
    zext.b a0, s7
    call print_hex

    li s2, 0x100
    li s3, 3
    sh1add a0, s3, s2
    call print_hex
    sh2add a0, s3, s2
    call print_hex
    sh3add a0, s3, s2
    call print_hex

    li s4, 0x0ff00f0f
    li s5, 0x33cc33cc
    andn a0, s4, s5
    call print_hex
    orn a0, s4, s5
    call print_hex
    xnor a0, s4, s5
    call print_hex
    clz a0, s4
    call print_hex
    ctz a0, s5
    call print_hex
    cpop a0, s4
    call print_hex
    clz a0, zero
    call print_hex
    ctz a0, zero
    call print_hex
    min a0, s0, s1
    call print_hex
    max a0, s0, s1
    call print_hex
    minu a0, s0, s1
    call print_hex
    maxu a0, s0, s1
    call print_hex
    rol a0, s4, s3
    call print_hex
    ror a0, s4, s3
    call print_hex
    rori a0, s4, 12
    call print_hex
    ror a0, s4, zero
    call print_hex
    li t1, 0x00ff0100
    orc.b a0, t1
    call print_hex
    rev8 a0, s7
    call print_hex

    bset a0, zero, s3
    call print_hex
    bclr a0, s4, s3
    call print_hex
    binv a0, s4, s3
    call print_hex
    bext a0, s4, s3
    call print_hex
    bseti a0, zero, 31
    call print_hex
    bclri a0, s4, 0
    call print_hex
    binvi a0, s4, 4
    call print_hex
    bexti a0, s4, 27
    call print_hex

    la s6, counter
    lr.w a0, (s6)
    call print_hex
    li t2, 20
    sc.w a0, t2, (s6)
    call print_hex
    li t2, 5
    amoadd.w a0, t2, (s6)
    call print_hex
    amoswap.w.aq a0, s0, (s6)
    call print_hex
    li t2, 3
    amomax.w a0, t2, (s6)
    call print_hex
    li t2, 7
    amominu.w.aqrl a0, t2, (s6)
    call print_hex
    amoxor.w a0, s4, (s6)
    call print_hex
    amoor.w.rl a0, s5, (s6)
    call print_hex
    amoand.w a0, s1, (s6)
    call print_hex
    amomin.w a0, s0, (s6)
    call print_hex
    amomaxu.w a0, s0, (s6)
    call print_hex
    lw a0, 0(s6)
    call print_hex
    amoadd.w a0, s6, (s6)
    call print_hex
    li s8, 21
    sc.w a0, s8, (s6)
    call print_hex
    la s7, value
    lr.w a1, (s7)
    sc.w a0, s8, (s6)
    call print_hex
    lr.w a1, (s6)
    sc.w a0, s8, (s6)
    call print_hex
    sc.w a0, s0, (s6)
    call print_hex
    lw a0, 0(s6)
    call print_hex

    lw a0, value
    call print_hex
    li t3, 99
    sw t3, value, t4
    lw a0, value
    call print_hex

    c.li a0, 5
    c.addi a0, 3
    c.slli a0, 2
    c.mv a1, a0
    c.add a0, a1
    c.addi16sp sp, -16
    c.addi16sp sp, 16
    c.addi4spn a2, sp, 8
    sub a2, a2, sp
    c.add a0, a2
    call print_hex

    rdtime a0
    rdtime a1
    sltu a0, a1, a0
    call print_hex
    rdcycle a0
    rdinstret a1
    rdcycleh a2
    csrr a3, cycle
    csrrs a4, time, zero
    csrr a5, 0xc82

    jump over, t5
    li a0, 1
    call print_hex
over:
    lw ra, 12(sp)
    addi sp, sp, 16
    li a0, 0
    ret

print_hex:
    la t0, buf
    li t1, 8
    addi t2, t0, 8
    li t3, 10
    sb t3, 0(t2)
hex_loop:
    addi t2, t2, -1
    andi t3, a0, 15
    li t4, 10
    blt t3, t4, hex_digit
    addi t3, t3, 39
hex_digit:
    addi t3, t3, 48
    sb t3, 0(t2)
    srli a0, a0, 4
    addi t1, t1, -1
    bnez t1, hex_loop
    li a0, 1
    mv a1, t0
    li a2, 9
    li a7, 64
    ecall
    ret

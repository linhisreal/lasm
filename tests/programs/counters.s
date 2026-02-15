# exit: 0
    .bss
buf: .zero 16
    .text
main:
    addi sp, sp, -16
    sw ra, 12(sp)
    rdinstret s0
    li t0, 10
loop:
    addi t0, t0, -1
    bnez t0, loop
    rdinstret s1
    sub a0, s1, s0
    call print_hex
    rdcycle s2
    sub a0, s2, s1
    call print_hex
    csrr s3, instret
    rdinstreth a0
    call print_hex
    sub a0, s3, s2
    call print_hex
    rdinstret s0
    li t0, 5
    li t1, 0x12345
    li t2, 0x12000
    li t3, -2048
    la t3, buf
    lw t4, buf
    sw t4, buf, t5
    call nothing
    tail after
after:
    rdinstret s1
    sub a0, s1, s0
    call print_hex
    lw ra, 12(sp)
    addi sp, sp, 16
    li a0, 0
    ret
nothing:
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

.bss
buf: .zero 16

.text
main:
    addi sp, sp, -16
    sw ra, 12(sp)

    li s0, -1
    mul a0, s0, s0
    call print_hex
    mulhu a0, s0, s0
    call print_hex
    li s1, 0x80000000
    mulh a0, s1, s1
    call print_hex

    li s2, -7
    li s3, 2
    div a0, s2, s3
    call print_hex
    rem a0, s2, s3
    call print_hex

    li s2, 5
    div a0, s2, zero
    call print_hex
    rem a0, s2, zero
    call print_hex

    div a0, s1, s0
    call print_hex
    rem a0, s1, s0
    call print_hex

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

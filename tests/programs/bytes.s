.data
val: .byte 0xff
.align 2
half: .zero 4

.bss
buf: .zero 16

.text
main:
    addi sp, sp, -16
    sw ra, 12(sp)
    la s0, val
    la s1, half

    lb a0, 0(s0)
    call print_hex
    lbu a0, 0(s0)
    call print_hex

    li t0, 0x1234abcd
    sh t0, 0(s1)
    lhu a0, 0(s1)
    call print_hex
    lh a0, 0(s1)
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

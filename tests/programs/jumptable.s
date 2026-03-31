.data
table: .word case0, case1, case2
msg0: .ascii "a\n"
msg1: .ascii "b\n"
msg2: .ascii "c\n"

.text
main:
    addi sp, sp, -16
    sw ra, 12(sp)
    li s0, 0
loop:
    la t0, table
    slli t1, s0, 2
    add t0, t0, t1
    lw t0, 0(t0)
    jalr t0
    addi s0, s0, 1
    li t1, 3
    blt s0, t1, loop
    lw ra, 12(sp)
    addi sp, sp, 16
    li a0, 0
    ret

case0:
    la a1, msg0
    j print
case1:
    la a1, msg1
    j print
case2:
    la a1, msg2
print:
    li a0, 1
    li a2, 2
    li a7, 64
    ecall
    ret

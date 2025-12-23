# exit: 0
# slt, slti, blt and bge over sign-boundary pairs; exits with the number of wrong results.
.data
table:
    .word 0x00000000, 0x00000000, 0
    .word 0x00000000, 0x00000001, 1
    .word 0x00000000, 0x7FFFFFFF, 1
    .word 0x00000000, 0x80000000, 0
    .word 0x00000000, 0x80000001, 0
    .word 0x00000000, 0xFFFFFFFF, 0
    .word 0x00000000, 0xFFFFFFFE, 0
    .word 0x00000000, 0x00000005, 1
    .word 0x00000001, 0x00000000, 0
    .word 0x00000001, 0x00000001, 0
    .word 0x00000001, 0x7FFFFFFF, 1
    .word 0x00000001, 0x80000000, 0
    .word 0x00000001, 0x80000001, 0
    .word 0x00000001, 0xFFFFFFFF, 0
    .word 0x00000001, 0xFFFFFFFE, 0
    .word 0x00000001, 0x00000005, 1
    .word 0x7FFFFFFF, 0x00000000, 0
    .word 0x7FFFFFFF, 0x00000001, 0
    .word 0x7FFFFFFF, 0x7FFFFFFF, 0
    .word 0x7FFFFFFF, 0x80000000, 0
    .word 0x7FFFFFFF, 0x80000001, 0
    .word 0x7FFFFFFF, 0xFFFFFFFF, 0
    .word 0x7FFFFFFF, 0xFFFFFFFE, 0
    .word 0x7FFFFFFF, 0x00000005, 0
    .word 0x80000000, 0x00000000, 1
    .word 0x80000000, 0x00000001, 1
    .word 0x80000000, 0x7FFFFFFF, 1
    .word 0x80000000, 0x80000000, 0
    .word 0x80000000, 0x80000001, 1
    .word 0x80000000, 0xFFFFFFFF, 1
    .word 0x80000000, 0xFFFFFFFE, 1
    .word 0x80000000, 0x00000005, 1
    .word 0x80000001, 0x00000000, 1
    .word 0x80000001, 0x00000001, 1
    .word 0x80000001, 0x7FFFFFFF, 1
    .word 0x80000001, 0x80000000, 0
    .word 0x80000001, 0x80000001, 0
    .word 0x80000001, 0xFFFFFFFF, 1
    .word 0x80000001, 0xFFFFFFFE, 1
    .word 0x80000001, 0x00000005, 1
    .word 0xFFFFFFFF, 0x00000000, 1
    .word 0xFFFFFFFF, 0x00000001, 1
    .word 0xFFFFFFFF, 0x7FFFFFFF, 1
    .word 0xFFFFFFFF, 0x80000000, 0
    .word 0xFFFFFFFF, 0x80000001, 0
    .word 0xFFFFFFFF, 0xFFFFFFFF, 0
    .word 0xFFFFFFFF, 0xFFFFFFFE, 0
    .word 0xFFFFFFFF, 0x00000005, 1
    .word 0xFFFFFFFE, 0x00000000, 1
    .word 0xFFFFFFFE, 0x00000001, 1
    .word 0xFFFFFFFE, 0x7FFFFFFF, 1
    .word 0xFFFFFFFE, 0x80000000, 0
    .word 0xFFFFFFFE, 0x80000001, 0
    .word 0xFFFFFFFE, 0xFFFFFFFF, 1
    .word 0xFFFFFFFE, 0xFFFFFFFE, 0
    .word 0xFFFFFFFE, 0x00000005, 1
    .word 0x00000005, 0x00000000, 0
    .word 0x00000005, 0x00000001, 0
    .word 0x00000005, 0x7FFFFFFF, 1
    .word 0x00000005, 0x80000000, 0
    .word 0x00000005, 0x80000001, 0
    .word 0x00000005, 0xFFFFFFFF, 0
    .word 0x00000005, 0xFFFFFFFE, 0
    .word 0x00000005, 0x00000005, 0
end:

.text
main:
    la t0, table
    la t1, end
    li a0, 0
loop:
    lw t2, 0(t0)
    lw t3, 4(t0)
    lw t4, 8(t0)
    slt t5, t2, t3
    beq t5, t4, 1f
    addi a0, a0, 1
1:
    li t5, 0
    bge t2, t3, 2f
    li t5, 1
2:
    beq t5, t4, 3f
    addi a0, a0, 1
3:
    li t5, 1
    blt t2, t3, 4f
    li t5, 0
4:
    beq t5, t4, 5f
    addi a0, a0, 1
5:
    slti t5, t2, -1
    slt t6, t2, zero
    li t4, -1
    slt t4, t2, t4
    beq t5, t4, 6f
    addi a0, a0, 1
6:
    addi t0, t0, 12
    bne t0, t1, loop
    ret

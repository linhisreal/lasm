# exit: 20
# An if/else inside a loop: four blocks that branch back to each other.
main:
    li a0, 0
    li t0, 10
loop:
    andi t1, t0, 1
    beqz t1, even
    addi a0, a0, 3
    j next
even:
    addi a0, a0, 1
next:
    addi t0, t0, -1
    bnez t0, loop
    ret

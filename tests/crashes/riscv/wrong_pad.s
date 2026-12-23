.text
main:
    li a0, 81
    li a1, 0
    li a2, 1
    li a7, 167
    ecall
    lui t2, 2
    la a0, other
    jalr a0
    ret
other:
    lpad 3
    ret

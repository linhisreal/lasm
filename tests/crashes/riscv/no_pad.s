.text
main:
    li a0, 81
    li a1, 0
    li a2, 1
    li a7, 167
    ecall
    la a0, bare
    jalr a0
    ret
bare:
    li a0, 1
    ret

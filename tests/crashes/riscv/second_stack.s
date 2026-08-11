.text
main:
    li a0, 75
    li a1, 1
    li a2, 0
    li a7, 167
    ecall
    li a0, 0
    li a1, 4096
    li a7, 453
    ecall
    sw a0, 0(a0)
    ret

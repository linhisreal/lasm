.text
main:
    li a0, 75
    li a1, 1
    li a2, 0
    li a7, 167
    ecall
    ssrdp t0
    sw a0, -4(t0)
    ret

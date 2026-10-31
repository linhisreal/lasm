.text
main:
    sspush ra
    li a0, 75
    li a1, 1
    li a2, 0
    li a7, 167
    ecall
    call smash
    li a0, 0
    ret
smash:
    sspush ra
    la ra, elsewhere
    sspopchk ra
    ret
elsewhere:
    li a0, 1
    ret

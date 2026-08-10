# exit: 0
# Landing pads switched on with prctl: calls through a register land on `lpad` with the right label.
.globl _start
.text
_start:
    la a0, plain
    jalr a0                     # not checked yet
    li a0, 81                   # PR_SET_CFI
    li a1, 0
    li a2, 5                    # enable and lock
    li a7, 167
    ecall
    mv s1, a0
    li a0, 81
    li a2, 2
    ecall                       # EINVAL, as it is locked
    addi s1, s1, 22
    add s1, s1, a0
    la a0, any
    jalr a0
    lui t2, 0x123
    la a0, labelled
    jalr a0
    la t2, plain
    jalr t2                     # t2 marks a jump the compiler vouches for
    jal plain
    addi a0, s1, -38
    li a7, 93
    ecall
plain:
    addi s1, s1, 1
    ret
any:
    lpad 0
    addi s1, s1, 4
    ret
labelled:
    lpad 0x123
    addi s1, s1, 32
    ret

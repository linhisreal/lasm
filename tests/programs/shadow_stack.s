# exit: 0
# Turns the shadow stack on with prctl, uses it, and moves between two tokens on it.
.globl _start
.text
_start:
    ssrdp a0                    # 0 while it is off
    jal print
    li a0, 75                   # PR_SET_SHADOW_STACK_STATUS
    li a1, 1
    jal prctl
    li a0, 74                   # PR_GET_SHADOW_STACK_STATUS
    la a1, status
    jal prctl
    lw a0, status
    jal print
    ssrdp s0
    snez a0, s0
    jal print
    li a0, 5
    jal factorial
    jal print
    ssrdp a0
    sub a0, s0, a0              # as deep as before
    jal print
    csrr s1, ssp
    addi t0, s1, -64
    csrw ssp, t0
    li t1, 7
    sspush ra
    ssrdp t2
    ssamoswap.w a0, t1, (t2)    # what sspush stored
    sub a0, a0, ra
    jal print
    lw a0, 0(t2)                # ordinary loads may read it
    jal print
    csrw ssp, s1
    li a0, 0
    li a1, 4096
    li a2, 1                    # SHADOW_STACK_SET_TOKEN
    li a7, 453                  # map_shadow_stack
    ecall
    mv s2, a0
    li t0, 4092
    add t0, s2, t0
    csrr s1, ssp
    ssamoswap.w s3, x0, (t0)    # takes the token of the second stack
    addi t2, t0, 4
    sub a0, s3, t2
    jal print
    csrw ssp, s3
    li a0, 6
    jal factorial
    jal print
    csrw ssp, s1
    li a0, 5
    jal factorial
    jal print
    mv a0, s2
    li a1, 4096
    li a7, 215                  # munmap, after which it is ordinary memory
    ecall
    mv a0, s2
    li a1, 4096
    li a2, 3
    li a3, 0x32
    li a7, 222
    ecall
    sw s2, 0(s2)
    li a0, 0
    li a1, 4096
    li a2, 2
    li a7, 453                  # EINVAL
    ecall
    jal print
    li a0, 76                   # PR_LOCK_SHADOW_STACK_STATUS
    li a1, 0
    jal prctl
    li a0, 75
    jal prctl                   # EINVAL, as it is locked
    li a0, 0
    li a7, 93
    ecall

factorial:
    sspush ra
    addi sp, sp, -16
    sw ra, 12(sp)
    sw a0, 8(sp)
    li t0, 2
    blt a0, t0, 1f
    addi a0, a0, -1
    jal factorial
    lw t0, 8(sp)
    mul a0, a0, t0
    j 2f
1:  li a0, 1
2:  lw ra, 12(sp)
    addi sp, sp, 16
    sspopchk ra
    ret

prctl:
    mv t3, ra
    li a2, 0
    li a3, 0
    li a4, 0
    li a7, 167
    ecall
    jal print
    jr t3

# Prints a0 in decimal and a newline.
print:
    addi sp, sp, -16
    addi t4, sp, 15
    li t0, 10
    sb t0, 0(t4)
    mv t5, a0
    bgez a0, 1f
    neg a0, a0
1:  remu t1, a0, t0
    addi t1, t1, 48
    addi t4, t4, -1
    sb t1, 0(t4)
    divu a0, a0, t0
    bnez a0, 1b
    bgez t5, 2f
    li t1, 45
    addi t4, t4, -1
    sb t1, 0(t4)
2:  li a0, 1
    mv a1, t4
    addi a2, sp, 16
    sub a2, a2, t4
    li a7, 64
    ecall
    addi sp, sp, 16
    ret
.bss
status: .word 0

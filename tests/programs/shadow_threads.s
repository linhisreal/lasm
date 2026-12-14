# exit: 0
# Each thread has a shadow stack of its own.
.globl main
.text
main:
    li a0, 75                   # PR_SET_SHADOW_STACK_STATUS
    li a1, 1
    li a2, 0
    li a3, 0
    li a4, 0
    call prctl
    li ra, 0x1111
    sspush ra
    la s2, threads
    li s3, 1
.Lstart:
    mv a0, s2
    li a1, 0
    la a2, work
    mv a3, s3
    call pthread_create
    bnez a0, .Lbad
    addi s2, s2, 4
    addi s3, s3, 1
    li t0, 4
    blt s3, t0, .Lstart
    call sched_yield
    ssrdp s4
    la s2, threads
    li s3, 1
.Ljoin:
    lw a0, 0(s2)
    la a1, result
    call pthread_join
    lw a1, result
    sub a1, a1, s4              # the threads' own are elsewhere
    snez a1, a1
    la a0, .Lplace
    call printf
    addi s2, s2, 4
    addi s3, s3, 1
    li t0, 4
    blt s3, t0, .Ljoin
    li ra, 0x1111
    sspopchk ra                 # what the threads pushed isn't here
    la a0, .Ldone
    call puts
    li a0, 0
    call exit
.Lbad:
    la a0, .Lnone
    call puts
    li a0, 1
    call exit
work:
    sspush ra
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    mv s0, a0
    li s1, 50
.Lturn:
    slli ra, s0, 8
    add ra, ra, s1
    sspush ra
    call sched_yield
    slli ra, s0, 8
    add ra, ra, s1
    sspopchk ra
    addi s1, s1, -1
    bnez s1, .Lturn
    ssrdp a0
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    sspopchk ra
    ret
.data
.Lplace:   .string "apart %d\n"
.Ldone:    .string "done"
.Lnone:    .string "not here"
.bss
.balign 4
threads: .zero 12
result: .zero 4

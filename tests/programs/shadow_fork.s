# exit: 0
# A child of `fork` goes on with its own copy of the shadow stack.
.globl main
.text
main:
    li a0, 75                   # PR_SET_SHADOW_STACK_STATUS
    li a1, 1
    li a2, 0
    li a3, 0
    li a4, 0
    call prctl
    li ra, 0x1234
    sspush ra
    ssrdp s0
    call fork
    mv s1, a0
    ssrdp a1
    sub a1, a1, s0              # as deep as before
    snez a2, s1
    la a0, .Ldeep
    call printf
    beqz s1, .Lchild
    mv a0, s1
    la a1, status
    li a2, 0
    call waitpid
    li ra, 0x1234
    sspopchk ra                 # what the parent stored, whatever the child did
    lw a1, status
    la a0, .Lparent
    call printf
    j .Lend
.Lchild:
    li ra, 0x1234
    sspopchk ra
    li ra, 0x5678
    sspush ra
    la a0, .Lchecked
    call puts
    li a0, 0
    call fflush
    li ra, 0x1234
    sspopchk ra                 # not what it stored last
    la a0, .Lchecked
    call puts
.Lend:
    li a0, 0
    call fflush
    li a0, 0
    call _exit
.data
.Ldeep:    .string "deeper by %d, parent %d\n"
.Lparent:  .string "status %d\n"
.Lchecked: .string "checked"
.bss
.balign 4
status: .zero 4

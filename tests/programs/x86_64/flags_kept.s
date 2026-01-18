# exit: 255
# Each check that passes sets one bit of the exit code.
main:
    xorl %ebx, %ebx
    movl $0x10000, %eax
    movl %eax, %ecx
    mull %ecx
    jmp 1f
1:
    jnc 2f
    orl $1, %ebx
2:
    movq $-3, %rax
    imulq $5, %rax, %rdx
    jmp 3f
3:
    jo 4f
    orl $2, %ebx
4:
    xorl %eax, %eax
    movl $0x80000000, %ecx
    roll $1, %ecx
    jmp 5f
5:
    jnc 6f
    jne 6f
    orl $4, %ebx
6:
    movl $1, %eax
    cmpl $2, %eax
    incl %eax
    jmp 7f
7:
    jae 8f
    orl $8, %ebx
8:
    movl $5, %eax
    cmpl $9, %eax
    movl $0, %ecx
    rorl %cl, %eax
    jmp 9f
9:
    jae 10f
    orl $16, %ebx
10:
    movl $0x80000001, %eax
    shll $1, %eax
    jnc 11f
    orl $32, %ebx
11:
    movl $0x10000, %eax
    movl %eax, %ecx
    mull %ecx
    jno 12f
    orl $64, %ebx
12:
    movl $4, %eax
    movb $3, %cl
    shrl %cl, %eax
    jnc 13f
    btsl $7, %ebx
13:
    movl %ebx, %eax
    ret

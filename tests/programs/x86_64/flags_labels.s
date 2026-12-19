# exit: 15
# Each check that passes sets one bit of the exit code.
main:
    xorl %ebx, %ebx
    movl $5, %eax
    cmpl $3, %eax
    jmp 1f
1:
    jle 2f
    orl $1, %ebx
2:
    movl $2, %edi
    call below3
    jae 3f
    orl $2, %ebx
3:
    xorl %ecx, %ecx
    testl %ecx, %ecx
4:
    jne 5f
    addl $1, %ecx
    cmpl $4, %ecx
    jmp 4b
5:
    cmpl $1, %ecx
    jne 6f
    orl $4, %ebx
6:
    movl $0x7f, %eax
    addb $1, %al
    jmp 7f
7:
    jno 8f
    js 9f
8:
    jmp 10f
9:
    orl $8, %ebx
10:
    movl %ebx, %eax
    ret

below3:
    cmpl $3, %edi
    ret

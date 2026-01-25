# exit: 7
# std makes string instructions walk backward; each check sets one bit.
    .data
src: .ascii "abcd"
dst: .space 4
    .text
main:
    xorl %ebx, %ebx
    leaq src+3(%rip), %rsi
    leaq dst+3(%rip), %rdi
    movl $4, %ecx
    std
    rep movsb
    cld
    cmpl $0x64636261, dst(%rip)
    jne 1f
    orl $1, %ebx
1:
    leaq src+3(%rip), %rdi
    movb $'a', %al
    movl $4, %ecx
    std
    repne scasb
    cld
    testl %ecx, %ecx
    jne 2f
    orl $2, %ebx
2:
    leaq src(%rip), %rsi
    lodsb
    cmpb $'a', %al
    jne 3f
    orl $4, %ebx
3:
    movl %ebx, %eax
    ret

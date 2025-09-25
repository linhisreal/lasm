# exit: 63
# Each check that passes sets one bit of the exit code.
main:
    xorl %eax, %eax

    movl $-1, %ecx
    cmpl $1, %ecx
    jge 1f
    orl $1, %eax
1:
    cmpl $1, %ecx
    jbe 1f
    orl $2, %eax
1:
    movb $0x80, %dl
    cmpb $0x7f, %dl
    jg 1f
    orl $4, %eax
1:
    movq $-5, %rsi
    testq %rsi, %rsi
    jns 1f
    orl $8, %eax
1:
    movabsq $0x100000000, %rdi
    cmpq $1, %rdi
    jbe 1f
    orl $16, %eax
1:
    movw $0xffff, %r8w
    addw $1, %r8w
    jne 1f
    orl $32, %eax
1:
    ret

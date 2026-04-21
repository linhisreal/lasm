main:
    subq $8, %rsp
    movq $0x200000, %rdi
    leaq src(%rip), %rsi
    movq $8, %rdx
    call memcpy
    addq $8, %rsp
    xorl %eax, %eax
    ret
.data
src: .quad 1

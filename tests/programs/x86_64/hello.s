.data
msg: .ascii "hello\n"

.text
.globl _start
_start:
    movl $1, %eax
    movl $1, %edi
    leaq msg(%rip), %rsi
    movl $6, %edx
    syscall
    movl $60, %eax
    xorl %edi, %edi
    syscall

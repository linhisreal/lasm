.data
table: .quad case0, case1, case2
msg0: .ascii "a\n"
msg1: .ascii "b\n"
msg2: .ascii "c\n"

.text
main:
    pushq %rbx
    xorl %ebx, %ebx
loop:
    leaq table(%rip), %rax
    call *(%rax,%rbx,8)
    incq %rbx
    cmpq $3, %rbx
    jl loop
    popq %rbx
    xorl %eax, %eax
    ret

case0:
    leaq msg0(%rip), %rsi
    jmp print
case1:
    leaq msg1(%rip), %rsi
    jmp print
case2:
    leaq msg2(%rip), %rsi
print:
    movl $1, %eax
    movl $1, %edi
    movl $2, %edx
    syscall
    ret

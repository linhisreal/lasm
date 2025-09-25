.bss
digits: .zero 24

.text
main:
    movl $20, %edi
    call fib
    movq %rax, %rdi
    call print_u64
    xorl %eax, %eax
    ret

fib:
    cmpq $2, %rdi
    jl 1f
    pushq %rbx
    pushq %rdi
    decq %rdi
    call fib
    movq %rax, %rbx
    popq %rdi
    subq $2, %rdi
    call fib
    addq %rbx, %rax
    popq %rbx
    ret
1:
    movq %rdi, %rax
    ret

print_u64:
    leaq digits+23(%rip), %rsi
    movb $10, (%rsi)
    movq %rdi, %rax
    movl $10, %ecx
1:
    xorl %edx, %edx
    divq %rcx
    addb $'0', %dl
    decq %rsi
    movb %dl, (%rsi)
    testq %rax, %rax
    jne 1b
    leaq digits+24(%rip), %rdx
    subq %rsi, %rdx
    movl $1, %eax
    movl $1, %edi
    syscall
    ret

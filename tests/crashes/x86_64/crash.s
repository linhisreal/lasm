.data
digits: .space 24
.text
main:
    movq $10, %rdi
    call fib
    movq %rax, %rdi
    call print_u64
    ret
fib:
    cmpq $2, %rdi
    jl .Lsmall
    pushq %rdi
    decq %rdi
    call fib
    popq %rdi
    pushq %rax
    subq $2, %rdi
    call fib
    popq %rcx
    addq %rcx, %rax
    ret
.Lsmall:
    movq %rdi, %rax
    ret
print_u64:
    leaq digits+23(%rip), %rsi
    movb $10, 0x200000(%rsi)
    movq %rdi, %rax
    ret

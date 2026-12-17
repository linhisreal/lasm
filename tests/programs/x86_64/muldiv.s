.bss
digits: .zero 24

.text
main:
    pushq %rbx

    movl $7, %eax
    movl $-3, %ecx
    imull %ecx, %eax
    movslq %eax, %rdi
    call print_i64

    movl $-7, %eax
    cltd
    movl $2, %ecx
    idivl %ecx
    movl %edx, %ebx
    movslq %eax, %rdi
    call print_i64
    movslq %ebx, %rdi
    call print_i64

    movq $-7, %rax
    cqto
    movq $2, %rcx
    idivq %rcx
    movq %rdx, %rbx
    movq %rax, %rdi
    call print_i64
    movq %rbx, %rdi
    call print_i64

    movq $-1, %rax
    movq $2, %rcx
    mulq %rcx
    movq %rdx, %rdi
    call print_i64

    movabsq $0x123456789, %rax
    movq $1, %rdx
    movabsq $0x100000000, %rcx
    divq %rcx
    movq %rax, %rdi
    call print_i64

    movl $1, %eax
    shlq $40, %rax
    sarq $38, %rax
    movq %rax, %rdi
    call print_i64

    popq %rbx
    xorl %eax, %eax
    ret

print_i64:
    leaq digits+23(%rip), %rsi
    movb $10, (%rsi)
    movq %rdi, %rax
    movq %rdi, %r8
    testq %rax, %rax
    jns 1f
    negq %rax
1:
    movl $10, %ecx
2:
    xorl %edx, %edx
    divq %rcx
    addb $48, %dl
    decq %rsi
    movb %dl, (%rsi)
    testq %rax, %rax
    jne 2b
    testq %r8, %r8
    jns 3f
    decq %rsi
    movb $45, (%rsi)
3:
    leaq digits+24(%rip), %rdx
    subq %rsi, %rdx
    movl $1, %eax
    movl $1, %edi
    syscall
    ret

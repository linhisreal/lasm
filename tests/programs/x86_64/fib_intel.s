.intel_syntax noprefix
.bss
digits: .zero 24

.text
main:
    mov edi, 20
    call fib
    mov rdi, rax
    call print_u64
    xor eax, eax
    ret

fib:
    cmp rdi, 2
    jl 1f
    push rbx
    push rdi
    dec rdi
    call fib
    mov rbx, rax
    pop rdi
    sub rdi, 2
    call fib
    add rax, rbx
    pop rbx
    ret
1:
    mov rax, rdi
    ret

print_u64:
    lea rsi, digits[rip+23]
    mov BYTE PTR [rsi], 10
    mov rax, rdi
    mov ecx, 10
1:
    xor edx, edx
    div rcx
    add dl, '0'
    dec rsi
    mov BYTE PTR [rsi], dl
    test rax, rax
    jne 1b
    lea rdx, digits[rip+24]
    sub rdx, rsi
    mov eax, 1
    mov edi, 1
    syscall
    ret

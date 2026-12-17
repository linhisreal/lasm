.intel_syntax noprefix
.data
msg: .ascii "hello\n"

.text
.globl _start
_start:
    mov eax, 1
    mov edi, 1
    lea rsi, msg[rip]
    mov edx, 6
    syscall
    mov eax, 60
    xor edi, edi
    syscall

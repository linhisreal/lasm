    .intel_syntax noprefix
    .bss
    .p2align 4
tls: .zero 64
out: .zero 32
    .text
    .globl _start
_start:
    lea rax, tls[rip]
    lea rbx, tls[rip+32]
    wrfsbase rax
    wrgsbase rbx
    mov qword ptr fs:8, 0x41424344
    mov ecx, 8
    add dword ptr fs:[rcx], 1
    mov dword ptr gs:[rcx+8], 0x0a464748
    add dword ptr gs:[rcx*2], 1
    mov eax, fs:[ecx]
    mov out[rip], eax
    mov eax, tls[rip+48]
    mov out[rip+4], eax
    rdfsbase rdx
    sub rdx, rbx
    add rdx, 32+65
    mov out[rip+8], dl
    rdgsbase rdx
    sub rdx, rbx
    add rdx, 66
    mov out[rip+9], dl
    mov byte ptr out[rip+10], 10
    mov edi, 1
    lea rsi, out[rip]
    mov edx, 11
    mov eax, 1
    syscall
    xor edi, edi
    mov eax, 60
    syscall

# exit: 9
    .intel_syntax noprefix
    .text
    .globl main
greeting:
    .asciz "constants beside code\n"
    .balign 8
scale:
    .double 2.5
cases:
    .long .Lzero - cases, .Lone - cases, .Ltwo - cases

pick:
    lea rdx, [rip + cases]
    movsxd rax, dword ptr [rdx + 4*rdi]
    add rax, rdx
    jmp rax
.Lzero:
    mov eax, 1
    ret
.Lone:
    mov eax, 2
    ret
.Ltwo:
    movsd xmm0, qword ptr [rip + scale]
    addsd xmm0, xmm0
    cvttsd2si eax, xmm0
    ret

main:
    push rbx
    lea rdi, [rip + greeting]
    xor eax, eax
    call printf
    xor ebx, ebx
    mov edi, 0
    call pick
    add ebx, eax
    mov edi, 1
    call [rip + pointer]
    add ebx, eax
    mov edi, 2
    call pick
    add ebx, eax
    movzx eax, byte ptr [rip + tail + 1]
    add eax, ebx
    pop rbx
    ret
    .fill 3, 1, 0x90
pointer:
    .quad pick
tail:
    .byte 7, 1

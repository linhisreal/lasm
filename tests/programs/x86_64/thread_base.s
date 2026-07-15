# exit: 9
# arch_prctl moves %fs and %gs and reads them back; `int 0x80` has the memory calls too.
.intel_syntax noprefix
.data
.balign 16
area: .quad 11, 22, 33, 44
got:  .quad 0
hex:  .ascii "0000000000000000\n"
.text
.globl main
main:
    mov eax, 158
    mov edi, 0x1002
    lea rsi, area[rip]
    syscall
    call show
    mov rax, fs:8
    call show
    mov eax, 158
    mov edi, 0x1003
    lea rsi, got[rip]
    syscall
    mov rax, got[rip]
    lea rcx, area[rip]
    sub rax, rcx
    call show
    mov eax, 158
    mov edi, 0x1001
    lea rsi, area[rip+16]
    syscall
    mov rax, gs:8
    call show
    mov eax, 158
    mov edi, 0x1004
    lea rsi, got[rip]
    syscall
    mov rax, got[rip]
    lea rcx, area[rip]
    sub rax, rcx
    call show
    mov eax, 158
    mov edi, 0x1005
    syscall
    call show
    mov eax, 45
    xor ebx, ebx
    int 0x80
    mov r12d, eax
    lea ebx, [rax+5000]
    mov eax, 45
    int 0x80
    sub eax, r12d
    call show
    movzx eax, byte ptr [r12+4999]
    call show
    mov dword ptr fs:0, 9
    mov ebx, area[rip]
    mov eax, 1
    int 0x80
show:
    push rbx
    lea rbx, hex[rip+15]
    mov ecx, 16
1:  mov edx, eax
    and edx, 15
    cmp edx, 10
    lea esi, [rdx+48]
    lea edx, [rdx+87]
    cmovb edx, esi
    mov [rbx], dl
    dec rbx
    shr rax, 4
    dec ecx
    jnz 1b
    mov eax, 1
    mov edi, 1
    lea rsi, hex[rip]
    mov edx, 17
    syscall
    pop rbx
    ret

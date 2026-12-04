.intel_syntax noprefix
.data
table: .quad case0, case1, case2
msg0: .ascii "a\n"
msg1: .ascii "b\n"
msg2: .ascii "c\n"

.text
main:
    push rbx
    xor ebx, ebx
loop:
    lea rax, [rip+table]
    call QWORD PTR [rax+rbx*8]
    inc rbx
    cmp rbx, 3
    jl loop
    pop rbx
    xor eax, eax
    ret

case0:
    lea rsi, msg0[rip]
    jmp print
case1:
    lea rsi, msg1[rip]
    jmp print
case2:
    lea rsi, msg2[rip]
print:
    mov eax, 1
    mov edi, 1
    mov edx, 2
    syscall
    ret

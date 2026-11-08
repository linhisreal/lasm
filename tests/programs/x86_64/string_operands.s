# exit: 0
    .text
    .globl main
main:
    pushq %rbx
    leaq from(%rip), %rsi
    leaq to(%rip), %rdi
    movl $3, %ecx
    rep;movsq (%rsi), %es:(%rdi)
    movsl %ds:(%rsi), %es:(%rdi)
    movsb (%rsi), (%rdi)
    lodsb %es:(%rsi), %al
    stosb %al, %es:(%rdi)
    lodsw (%rsi), %ax
    stosw %ax, %es:(%rdi)
    leaq to(%rip), %rdi
    call show
    leaq from(%rip), %rsi
    leaq to(%rip), %rdi
    movl $32, %ecx
    repe cmpsb %es:(%rdi), (%rsi)
    movl $32, %edi
    subl %ecx, %edi
    call number
    leaq from(%rip), %rdi
    movb $'g', %al
    movl $32, %ecx
    repne scasb %es:(%rdi), %al
    movl $32, %edi
    subl %ecx, %edi
    call number
    leaq pair(%rip), %rbx
    movq %cs:8(%rbx), %rdi
    addq %ss:(%rbx), %rdi
    movq %rsp, %rax
    addq %ds:(%rsp), %rdi
    subq %ss:(%rax), %rdi
    call number
    .intel_syntax noprefix
    lea rsi, from[rip+8]
    lea rdi, to[rip]
    mov ecx, 2
    rep movs QWORD PTR es:[rdi], QWORD PTR ds:[rsi]
    movs DWORD PTR es:[rdi], DWORD PTR [rsi]
    mov eax, 0x7a7a7a7a
    stos DWORD PTR es:[rdi], eax
    lea rsi, from[rip]
    lods eax, DWORD PTR ds:[rsi]
    stosd es:[rdi], eax
    lea rdi, to[rip]
    call show
    .att_syntax
    leaq 2f(%rip), %rax
    addq $2f - 1f - 11, %rax
    jmp *%rax
    ud2
1:  movq %es:(%rax), %rax
    movsb %cs:(%rsi), %es:(%rdi)
    movq %ds:(%rsp), %rax
2:  xorl %eax, %eax
    popq %rbx
    ret
number:
    leaq digits(%rip), %rsi
    addb $'0', %dil
    movb %dil, (%rsi)
    movl $2, %edx
    jmp put
show:
    movq %rdi, %rsi
    movl $32, %edx
    movb $10, 32(%rsi)
    movl $33, %edx
put:
    movl $1, %edi
    movl $1, %eax
    syscall
    ret
    .data
from: .ascii "abcdefghijklmnopqrstuvwxyz012345"
to: .fill 40, 1, '.'
digits: .ascii "0\n"
    .balign 8
pair: .quad 3, 4

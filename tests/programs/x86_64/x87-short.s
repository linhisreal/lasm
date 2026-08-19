# `fnstenvs` and its kind use the 14-byte environment of 16-bit code. The addresses in it are not
# printed, since only a processor has them.
    .globl main
    .text
show:
    push %rbx
    push %r12
    mov %rdi, %rbx
    mov %rsi, %r12
1:  movzbl (%rbx), %esi
    lea byte(%rip), %rdi
    xor %eax, %eax
    call printf
    inc %rbx
    dec %r12
    jnz 1b
    mov $10, %edi
    call putchar
    pop %r12
    pop %rbx
    ret

main:
    sub $8, %rsp
    lea area(%rip), %rdi
    mov $-1, %al
    mov $128, %ecx
    rep stosb
    fninit
    fldpi
    fld1
    fldz
    fldl big(%rip)
    fdivl zero(%rip)
    fnstenvs area(%rip)
    lea area(%rip), %rdi
    mov $6, %esi
    call show
    lea area+14(%rip), %rdi
    mov $4, %esi
    call show

    fldcw down(%rip)
    data16 fnsave area(%rip)
    lea area(%rip), %rdi
    mov $6, %esi
    call show
    lea area+14(%rip), %rdi
    mov $84, %esi
    call show

    fnstcw word(%rip)
    lea word(%rip), %rdi
    mov $2, %esi
    call show
    movw $0x0c7f, area(%rip)
    frstors area(%rip)
    faddp
    fnstenvs area(%rip)
    lea area(%rip), %rdi
    mov $6, %esi
    call show
    fninit
    fldenvs area(%rip)
    fnstsw word(%rip)
    lea word(%rip), %rdi
    mov $2, %esi
    call show
    fsaves area(%rip)
    lea area(%rip), %rdi
    mov $6, %esi
    call show
    fstenvs area(%rip)
    lea area(%rip), %rdi
    mov $6, %esi
    call show
    data16 fldenv area(%rip)
    data16 frstor area(%rip)
    xor %eax, %eax
    add $8, %rsp
    ret

    .data
byte: .asciz "%02x "
    .p2align 3
big: .double 3.5
zero: .double 0
down: .word 0x067f
word: .word 0
area: .zero 128
    .section .note.GNU-stack,"",@progbits

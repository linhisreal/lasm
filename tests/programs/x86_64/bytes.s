.data
val: .byte 0xff
.align 4
half: .zero 4

.bss
buf: .zero 16

.text
main:
    pushq %rbx
    leaq val(%rip), %rbx

    movsbl (%rbx), %edi
    call print_hex
    movzbl (%rbx), %edi
    call print_hex

    movl $0x1234abcd, %eax
    movw %ax, half(%rip)
    movzwl half(%rip), %edi
    call print_hex
    movswl half(%rip), %edi
    call print_hex

    movb $0x7f, %al
    movb %al, half+3(%rip)
    movl half(%rip), %edi
    call print_hex

    popq %rbx
    xorl %eax, %eax
    ret

print_hex:
    leaq buf+8(%rip), %rsi
    movb $10, (%rsi)
    movl $8, %ecx
1:
    decq %rsi
    movl %edi, %eax
    andl $15, %eax
    cmpl $10, %eax
    jl 2f
    addl $39, %eax
2:
    addl $48, %eax
    movb %al, (%rsi)
    shrl $4, %edi
    decl %ecx
    jne 1b
    movl $1, %eax
    movl $1, %edi
    movl $9, %edx
    syscall
    ret

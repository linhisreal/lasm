# Finds Workspace.LasmPart and toggles its Transparency every half second.
.data
path: .ascii "Workspace.LasmPart"
prop: .ascii "Transparency"
.align 8
solid: .quad 0
faded: .quad 0x3FE8000000000000

.text
_start:
    leaq path(%rip), %rdi
    movl $18, %esi
    movl $0x1001, %eax
    syscall
    testq %rax, %rax
    je missing
    movq %rax, %rbx
blink:
    leaq faded(%rip), %r10
    call set_transparency
    leaq solid(%rip), %r10
    call set_transparency
    jmp blink

set_transparency:
    movq %rbx, %rdi
    leaq prop(%rip), %rsi
    movl $12, %edx
    movl $0x1003, %eax
    syscall
    movl $500, %edi
    movl $0x1000, %eax
    syscall
    ret

missing:
    movl $60, %eax
    movl $1, %edi
    syscall

memcpy:
    movq %rdi, %rax
    testq %rdx, %rdx
    je 2f
1:
    movb (%rsi), %cl
    movb %cl, (%rdi)
    incq %rsi
    incq %rdi
    decq %rdx
    jne 1b
2:
    ret

memmove:
    movq %rdi, %rax
    testq %rdx, %rdx
    je 3f
    cmpq %rsi, %rdi
    jbe 2f
1:
    decq %rdx
    movb (%rsi,%rdx), %cl
    movb %cl, (%rdi,%rdx)
    testq %rdx, %rdx
    jne 1b
    ret
2:
    movb (%rsi), %cl
    movb %cl, (%rdi)
    incq %rsi
    incq %rdi
    decq %rdx
    jne 2b
3:
    ret

memset:
    movq %rdi, %rax
    testq %rdx, %rdx
    je 2f
1:
    movb %sil, (%rdi)
    incq %rdi
    decq %rdx
    jne 1b
2:
    ret

memcmp:
    xorl %eax, %eax
    testq %rdx, %rdx
    je 2f
1:
    movzbl (%rdi), %eax
    movzbl (%rsi), %ecx
    subl %ecx, %eax
    jne 2f
    incq %rdi
    incq %rsi
    decq %rdx
    jne 1b
2:
    ret

strlen:
    movq %rdi, %rax
1:
    cmpb $0, (%rax)
    je 2f
    incq %rax
    jmp 1b
2:
    subq %rdi, %rax
    ret

__stack_chk_fail:
    movl $1, %eax
    movl $2, %edi
    leaq .Llasm_smashed(%rip), %rsi
    movl $24, %edx
    syscall
    movl $60, %eax
    movl $134, %edi
    syscall
    .section .rodata
.Llasm_smashed:
    .ascii "stack smashing detected\n"
    .text

__memcpy_chk:
    cmpq %rcx, %rdx
    ja __chk_fail
    jmp memcpy

__memmove_chk:
    cmpq %rcx, %rdx
    ja __chk_fail
    jmp memmove

__memset_chk:
    cmpq %rcx, %rdx
    ja __chk_fail
    jmp memset

__chk_fail:
    movl $1, %eax
    movl $2, %edi
    leaq .Llasm_overflow(%rip), %rsi
    movl $25, %edx
    syscall
    movl $60, %eax
    movl $134, %edi
    syscall
    .section .rodata
.Llasm_overflow:
    .ascii "buffer overflow detected\n"
    .text

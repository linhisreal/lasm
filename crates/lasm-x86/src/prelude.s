memcpy:
    movq %rdi, %rax
    cmpq $8, %rdx
    jb 2f
1:
    movq (%rsi), %rcx
    movq %rcx, (%rdi)
    addq $8, %rsi
    addq $8, %rdi
    subq $8, %rdx
    cmpq $8, %rdx
    jae 1b
2:
    testq %rdx, %rdx
    je 4f
3:
    movb (%rsi), %cl
    movb %cl, (%rdi)
    incq %rsi
    incq %rdi
    decq %rdx
    jne 3b
4:
    ret

memmove:
    cmpq %rsi, %rdi
    jbe memcpy
    movq %rdi, %rax
    cmpq $8, %rdx
    jb 2f
1:
    subq $8, %rdx
    movq (%rsi,%rdx), %rcx
    movq %rcx, (%rdi,%rdx)
    cmpq $8, %rdx
    jae 1b
2:
    testq %rdx, %rdx
    je 4f
3:
    decq %rdx
    movb (%rsi,%rdx), %cl
    movb %cl, (%rdi,%rdx)
    testq %rdx, %rdx
    jne 3b
4:
    ret

memset:
    movq %rdi, %rax
    movzbl %sil, %ecx
    imull $0x01010101, %ecx, %ecx
    cmpq $8, %rdx
    jb 2f
1:
    movl %ecx, (%rdi)
    movl %ecx, 4(%rdi)
    addq $8, %rdi
    subq $8, %rdx
    cmpq $8, %rdx
    jae 1b
2:
    testq %rdx, %rdx
    je 4f
3:
    movb %cl, (%rdi)
    incq %rdi
    decq %rdx
    jne 3b
4:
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

sqrt:
    sqrtsd %xmm0, %xmm0
    ret

sqrtf:
    sqrtss %xmm0, %xmm0
    ret

fabs:
    movq %xmm0, %rax
    shlq $1, %rax
    shrq $1, %rax
    movq %rax, %xmm0
    ret

fabsf:
    movd %xmm0, %eax
    andl $0x7fffffff, %eax
    movd %eax, %xmm0
    ret

# A NaN argument loses to the other one, as C requires.
fmin:
    ucomisd %xmm0, %xmm0
    jp .Llasm_fmin_y
    ucomisd %xmm1, %xmm1
    jp .Llasm_fmin_x
    minsd %xmm1, %xmm0
.Llasm_fmin_x:
    ret
.Llasm_fmin_y:
    movapd %xmm1, %xmm0
    ret

fmax:
    ucomisd %xmm0, %xmm0
    jp .Llasm_fmax_y
    ucomisd %xmm1, %xmm1
    jp .Llasm_fmax_x
    maxsd %xmm1, %xmm0
.Llasm_fmax_x:
    ret
.Llasm_fmax_y:
    movapd %xmm1, %xmm0
    ret

fminf:
    ucomiss %xmm0, %xmm0
    jp .Llasm_fminf_y
    ucomiss %xmm1, %xmm1
    jp .Llasm_fminf_x
    minss %xmm1, %xmm0
.Llasm_fminf_x:
    ret
.Llasm_fminf_y:
    movaps %xmm1, %xmm0
    ret

fmaxf:
    ucomiss %xmm0, %xmm0
    jp .Llasm_fmaxf_y
    ucomiss %xmm1, %xmm1
    jp .Llasm_fmaxf_x
    maxss %xmm1, %xmm0
.Llasm_fmaxf_x:
    ret
.Llasm_fmaxf_y:
    movaps %xmm1, %xmm0
    ret

fesetround:
    testl $-3073, %edi
    jne .Llasm_fesetround_bad
    stmxcsr -4(%rsp)
    movl -4(%rsp), %eax
    andl $-24577, %eax
    shll $3, %edi
    orl %edi, %eax
    movl %eax, -4(%rsp)
    ldmxcsr -4(%rsp)
    xorl %eax, %eax
    ret
.Llasm_fesetround_bad:
    movl $1, %eax
    ret

fegetround:
    stmxcsr -4(%rsp)
    movl -4(%rsp), %eax
    andl $0x6000, %eax
    shrl $3, %eax
    ret

fetestexcept:
    stmxcsr -4(%rsp)
    movl -4(%rsp), %eax
    andl %edi, %eax
    andl $0x3d, %eax
    ret

feclearexcept:
    andl $0x3d, %edi
    notl %edi
    stmxcsr -4(%rsp)
    andl %edi, -4(%rsp)
    ldmxcsr -4(%rsp)
    xorl %eax, %eax
    ret

rint:
    roundsd $4, %xmm0, %xmm0
    ret

floor:
    roundsd $9, %xmm0, %xmm0
    ret

ceil:
    roundsd $10, %xmm0, %xmm0
    ret

trunc:
    roundsd $11, %xmm0, %xmm0
    ret

fma:
    vfmadd213sd %xmm2, %xmm1, %xmm0
    ret

fmaf:
    vfmadd213ss %xmm2, %xmm1, %xmm0
    ret

lrint:
    cvtsd2si %xmm0, %rax
    ret

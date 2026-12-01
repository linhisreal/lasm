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

__tls_get_addr:
    # How far this thread's variables are from the first one's.
    rdfsbase %rax
    leaq __lasm_errno@tpoff(%rax), %rax
    leaq __lasm_errno(%rip), %rdx
    subq %rdx, %rax
    addq %rdi, %rax
    ret

__morestack:
    # The stack has no limit to run into, so no function gets here.
    ud2

__morestack_allocate_stack_space:
    ud2

setjmp:
    movq %rbx, (%rdi)
    movq %rbp, 8(%rdi)
    movq %r12, 16(%rdi)
    movq %r13, 24(%rdi)
    movq %r14, 32(%rdi)
    movq %r15, 40(%rdi)
    leaq 8(%rsp), %rdx
    movq %rdx, 48(%rdi)
    movq (%rsp), %rdx
    movq %rdx, 56(%rdi)
    xorl %eax, %eax
    ret

# glibc's macro calls this, and its buffer says whether it holds a signal mask.
_setjmp:
    movl $0, 64(%rdi)
    jmp setjmp

__sigsetjmp:
    movq %rbx, (%rdi)
    movq %rbp, 8(%rdi)
    movq %r12, 16(%rdi)
    movq %r13, 24(%rdi)
    movq %r14, 32(%rdi)
    movq %r15, 40(%rdi)
    leaq 8(%rsp), %rdx
    movq %rdx, 48(%rdi)
    movq (%rsp), %rdx
    movq %rdx, 56(%rdi)
    addq $64, %rdi
    jmp __lasm_keep_mask

sigsetjmp:
    jmp __sigsetjmp

longjmp:
    movl %esi, %eax
    testl %eax, %eax
    jne 1f
    incl %eax
1:
    movq (%rdi), %rbx
    movq 8(%rdi), %rbp
    movq 16(%rdi), %r12
    movq 24(%rdi), %r13
    movq 32(%rdi), %r14
    movq 40(%rdi), %r15
    movq 48(%rdi), %rsp
    jmp *56(%rdi)

_longjmp:
    jmp longjmp

__longjmp_chk:
    jmp siglongjmp

# These keep the registers of the function that throws, for `throw.c` to look through the stack from there.
_Unwind_RaiseException_throws:
    leaq __lasm_unwind_from(%rip), %rax
    jmp __lasm_enter

_Unwind_Resume_or_Rethrow_throws:
    leaq __lasm_unwind_from(%rip), %rax
    jmp __lasm_enter

_Unwind_Resume_throws:
    leaq __lasm_resume(%rip), %rax
    jmp __lasm_enter

__lasm_unwind_all_throws:
    leaq __lasm_unwind_all_from(%rip), %rax
    jmp __lasm_enter

_Unwind_Backtrace_throws:
    leaq __lasm_trace(%rip), %rax
    jmp __lasm_enter

__cxa_throw_throws:
    leaq __lasm_throw(%rip), %rax
    jmp __lasm_enter

__cxa_rethrow_throws:
    leaq __lasm_rethrow(%rip), %rax
    jmp __lasm_enter

_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE_throws:
    leaq __lasm_rethrow_exception(%rip), %rax
    jmp __lasm_enter

__lasm_enter:
    subq $136, %rsp
    movq %rbx, 24(%rsp)
    movq %rbp, 48(%rsp)
    leaq 144(%rsp), %rcx
    movq %rcx, 56(%rsp)
    movq %r12, 96(%rsp)
    movq %r13, 104(%rsp)
    movq %r14, 112(%rsp)
    movq %r15, 120(%rsp)
    movq 136(%rsp), %rcx
    movq %rcx, 128(%rsp)
    movq %rsp, %rcx
    call *%rax
    addq $136, %rsp
    ret

__lasm_land:
    movq (%rdi), %rax
    movq 8(%rdi), %rdx
    movq 24(%rdi), %rbx
    movq 48(%rdi), %rbp
    movq 96(%rdi), %r12
    movq 104(%rdi), %r13
    movq 112(%rdi), %r14
    movq 120(%rdi), %r15
    movq 128(%rdi), %rcx
    movq 56(%rdi), %rsp
    jmp *%rcx

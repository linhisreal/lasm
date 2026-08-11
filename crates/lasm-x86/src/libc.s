# Written by tools/prelude/build.py from the C files beside it.

strcmp:
    movb (%rdi), %al
    testb %al, %al
    je .l0_0
    incq %rdi
.l0_1:
    cmpb (%rsi), %al
    jne .l0_2
    incq %rsi
    movb (%rdi), %al
    incq %rdi
    testb %al, %al
    jne .l0_1
    xorl %eax, %eax
.l0_2:
    movzbl %al, %eax
    jmp .l0_3
.l0_0:
    xorl %eax, %eax
.l0_3:
    movzbl (%rsi), %ecx
    subl %ecx, %eax
    retq

strncmp:
    testq %rdx, %rdx
    je .l1_0
    xorl %ecx, %ecx
.l1_1:
    movzbl (%rdi,%rcx), %eax
    movb (%rsi,%rcx), %r8b
    testl %eax, %eax
    je .l1_2
    cmpb %r8b, %al
    jne .l1_2
    incq %rcx
    cmpq %rcx, %rdx
    jne .l1_1
.l1_0:
    xorl %eax, %eax
    retq
.l1_2:
    movzbl %r8b, %ecx
    subl %ecx, %eax
    retq

strcoll:
    movb (%rdi), %al
    testb %al, %al
    je .l2_0
    incq %rdi
.l2_1:
    cmpb (%rsi), %al
    jne .l2_2
    incq %rsi
    movb (%rdi), %al
    incq %rdi
    testb %al, %al
    jne .l2_1
    xorl %eax, %eax
.l2_2:
    movzbl %al, %eax
    jmp .l2_3
.l2_0:
    xorl %eax, %eax
.l2_3:
    movzbl (%rsi), %ecx
    subl %ecx, %eax
    retq

strncasecmp:
    testq %rdx, %rdx
    je .l3_0
    xorl %ecx, %ecx
.l3_1:
    movzbl (%rdi,%rcx), %r8d
    leal -65(%r8), %r9d
    leal 32(%r8), %eax
    cmpl $26, %r9d
    cmovael %r8d, %eax
    movzbl (%rsi,%rcx), %r9d
    leal -65(%r9), %r10d
    leal 32(%r9), %r8d
    cmpl $26, %r10d
    cmovael %r9d, %r8d
    testl %eax, %eax
    je .l3_2
    cmpl %r8d, %eax
    jne .l3_2
    incq %rcx
    cmpq %rcx, %rdx
    jne .l3_1
.l3_0:
    xorl %eax, %eax
    retq
.l3_2:
    subl %r8d, %eax
    retq

strcasecmp:
    xorl %ecx, %ecx
.l4_0:
    movzbl (%rdi,%rcx), %edx
    leal -65(%rdx), %r8d
    leal 32(%rdx), %eax
    cmpl $26, %r8d
    cmovael %edx, %eax
    movzbl (%rsi,%rcx), %r8d
    leal -65(%r8), %r9d
    leal 32(%r8), %edx
    cmpl $26, %r9d
    cmovael %r8d, %edx
    testl %eax, %eax
    je .l4_1
    cmpl %edx, %eax
    jne .l4_1
    incq %rcx
    cmpq $-1, %rcx
    jne .l4_0
    xorl %eax, %eax
    retq
.l4_1:
    subl %edx, %eax
    retq

stpcpy:
    movq %rdi, %rax
    movb (%rsi), %cl
    movb %cl, (%rdi)
    testb %cl, %cl
    je .l5_0
    incq %rsi
.l5_1:
    movb (%rsi), %cl
    movb %cl, 1(%rax)
    incq %rax
    incq %rsi
    testb %cl, %cl
    jne .l5_1
.l5_0:
    retq

strcpy:
    movq %rdi, %rax
    movb (%rsi), %cl
    movb %cl, (%rdi)
    testb %cl, %cl
    je .l6_0
    movl $1, %ecx
.l6_1:
    movb (%rsi,%rcx), %dl
    movb %dl, (%rax,%rcx)
    incq %rcx
    testb %dl, %dl
    jne .l6_1
.l6_0:
    retq

stpncpy:
    pushq %r15
    pushq %r14
    pushq %rbx
    movq %rdx, %r14
    movq %rdi, %rbx
    xorl %r15d, %r15d
    testq %rdx, %rdx
    je .l7_0
.l7_1:
    cmpb $0, (%rsi,%r15)
    je .l7_0
    incq %r15
    cmpq %r15, %r14
    jne .l7_1
    movq %r14, %r15
.l7_0:
    movq %rbx, %rdi
    movq %r15, %rdx
    callq memcpy
    addq %r15, %rbx
    subq %r15, %r14
    movq %rbx, %rdi
    xorl %esi, %esi
    movq %r14, %rdx
    callq memset
    movq %rbx, %rax
    popq %rbx
    popq %r14
    popq %r15
    retq

strnlen:
    xorl %eax, %eax
    testq %rsi, %rsi
    je .l8_0
.l8_1:
    cmpb $0, (%rdi,%rax)
    je .l8_0
    incq %rax
    cmpq %rax, %rsi
    jne .l8_1
    movq %rsi, %rax
.l8_0:
    retq

strncpy:
    pushq %rbx
    movq %rdi, %rbx
    callq stpncpy
    movq %rbx, %rax
    popq %rbx
    retq

strcat:
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rsi, %r14
    movq %rdi, %rbx
    callq strlen
    movb (%r14), %cl
    movb %cl, (%rbx,%rax)
    testb %cl, %cl
    je .l10_0
    addq %rbx, %rax
    movl $1, %ecx
.l10_1:
    movb (%r14,%rcx), %dl
    movb %dl, (%rax,%rcx)
    incq %rcx
    testb %dl, %dl
    jne .l10_1
.l10_0:
    movq %rbx, %rax
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq

strncat:
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    movq %rdx, %r13
    movq %rsi, %r14
    movq %rdi, %rbx
    callq strlen
    movq %rax, %r15
    xorl %r12d, %r12d
    testq %r13, %r13
    je .l11_0
.l11_1:
    cmpb $0, (%r14,%r12)
    je .l11_0
    incq %r12
    cmpq %r12, %r13
    jne .l11_1
    movq %r13, %r12
.l11_0:
    addq %rbx, %r15
    movq %r15, %rdi
    movq %r14, %rsi
    movq %r12, %rdx
    callq memcpy
    movb $0, (%r12,%r15)
    movq %rbx, %rax
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    retq

memchr:
    testq %rdx, %rdx
    je .l12_0
    movq %rdi, %rax
.l12_1:
    cmpb %sil, (%rax)
    je .l12_2
    incq %rax
    decq %rdx
    jne .l12_1
.l12_0:
    xorl %eax, %eax
.l12_2:
    retq

memrchr:
    xorl %eax, %eax
    movq %rdx, %rcx
.l13_0:
    subq $1, %rcx
    jb .l13_1
    cmpb %sil, -1(%rdi,%rdx)
    movq %rcx, %rdx
    jne .l13_0
    addq %rcx, %rdi
    movq %rdi, %rax
.l13_1:
    retq

rawmemchr:
    movq %rdi, %rax
    decq %rax
.l14_0:
    movq %rax, %rcx
    incq %rax
    cmpb %sil, 1(%rcx)
    jne .l14_0
    retq

mempcpy:
    pushq %rbx
    movq %rdx, %rbx
    callq memcpy
    addq %rbx, %rax
    popq %rbx
    retq

bcmp:
    testq %rdx, %rdx
    je .l16_0
    xorl %eax, %eax
.l16_1:
    movb (%rdi,%rax), %cl
    cmpb (%rsi,%rax), %cl
    jne .l16_2
    incq %rax
    cmpq %rax, %rdx
    jne .l16_1
.l16_0:
    xorl %eax, %eax
    retq
.l16_2:
    movl $1, %eax
    retq

bzero:
    movq %rsi, %rdx
    xorl %esi, %esi
    jmp memset

bcopy:
    movq %rdi, %rax
    movq %rsi, %rdi
    movq %rax, %rsi
    jmp memmove

strchrnul:
    movq %rdi, %rax
    movb (%rdi), %cl
    testb %cl, %cl
    je .l19_0
    movsbl %sil, %edx
.l19_1:
    movsbl %cl, %ecx
    cmpl %ecx, %edx
    je .l19_0
    movb 1(%rax), %cl
    incq %rax
    testb %cl, %cl
    jne .l19_1
.l19_0:
    retq

strchr:
    movb (%rdi), %al
    movsbl %sil, %ecx
    testb %al, %al
    je .l20_0
.l20_1:
    movsbl %al, %edx
    cmpl %edx, %ecx
    je .l20_2
    movb 1(%rdi), %al
    incq %rdi
    testb %al, %al
    jne .l20_1
    xorl %eax, %eax
.l20_2:
    movsbl %al, %edx
    jmp .l20_3
.l20_0:
    xorl %edx, %edx
.l20_3:
    xorl %eax, %eax
    cmpl %edx, %ecx
    cmoveq %rdi, %rax
    retq

strrchr:
    pushq %r14
    pushq %rbx
    pushq %rax
    movl %esi, %ebx
    movq %rdi, %r14
    callq strlen
    leaq (%r14,%rax), %rdx
    incq %rdx
    incq %rax
.l21_0:
    subq $1, %rax
    jb .l21_1
    leaq -1(%rdx), %rcx
    cmpb %bl, -1(%rdx)
    movq %rcx, %rdx
    jne .l21_0
    jmp .l21_2
.l21_1:
    xorl %ecx, %ecx
.l21_2:
    movq %rcx, %rax
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq

memmem:
    testq %rcx, %rcx
    je .l22_0
    xorl %eax, %eax
.l22_1:
    cmpq %rcx, %rsi
    jb .l22_2
    xorl %r8d, %r8d
.l22_3:
    movb (%rdi,%r8), %r9b
    cmpb (%rdx,%r8), %r9b
    jne .l22_4
    incq %r8
    cmpq %r8, %rcx
    jne .l22_3
    jmp .l22_0
.l22_4:
    decq %rsi
    incq %rdi
    jmp .l22_1
.l22_0:
    movq %rdi, %rax
.l22_2:
    retq

strstr:
    pushq %r15
    pushq %r14
    pushq %rbx
    movq %rsi, %r14
    movq %rdi, %rbx
    callq strlen
    movq %rax, %r15
    movq %r14, %rdi
    callq strlen
    testq %rax, %rax
    je .l23_0
    movq %rax, %rcx
    xorl %eax, %eax
.l23_1:
    cmpq %rcx, %r15
    jb .l23_2
    xorl %edx, %edx
.l23_3:
    movb (%rbx,%rdx), %sil
    cmpb (%r14,%rdx), %sil
    jne .l23_4
    incq %rdx
    cmpq %rdx, %rcx
    jne .l23_3
    jmp .l23_0
.l23_4:
    decq %r15
    incq %rbx
    jmp .l23_1
.l23_0:
    movq %rbx, %rax
.l23_2:
    popq %rbx
    popq %r14
    popq %r15
    retq

strspn:
    movb (%rdi), %dl
    testb %dl, %dl
    je .l24_0
    movb (%rsi), %cl
    incq %rsi
    xorl %eax, %eax
.l24_1:
    movl $0, %r8d
    testb %cl, %cl
    je .l24_2
    movq %rsi, %r8
    movl %ecx, %r9d
.l24_3:
    cmpb %r9b, %dl
    je .l24_4
    movb (%r8), %r9b
    incq %r8
    testb %r9b, %r9b
    jne .l24_3
    xorl %r8d, %r8d
    jmp .l24_5
.l24_4:
    movl %edx, %r8d
.l24_5:
    movsbl %r8b, %r8d
.l24_2:
    movsbl %dl, %edx
    cmpl %edx, %r8d
    jne .l24_6
    movb 1(%rdi,%rax), %dl
    incq %rax
    testb %dl, %dl
    jne .l24_1
.l24_6:
    retq
.l24_0:
    xorl %eax, %eax
    retq

strcspn:
    movb (%rdi), %dl
    testb %dl, %dl
    je .l25_0
    movb (%rsi), %cl
    incq %rsi
    xorl %eax, %eax
.l25_1:
    movl $0, %r8d
    testb %cl, %cl
    je .l25_2
    movq %rsi, %r8
    movl %ecx, %r9d
.l25_3:
    cmpb %r9b, %dl
    je .l25_4
    movb (%r8), %r9b
    incq %r8
    testb %r9b, %r9b
    jne .l25_3
    xorl %r8d, %r8d
    jmp .l25_5
.l25_4:
    movl %edx, %r8d
.l25_5:
    movsbl %r8b, %r8d
.l25_2:
    movsbl %dl, %edx
    cmpl %edx, %r8d
    je .l25_6
    movb 1(%rdi,%rax), %dl
    incq %rax
    testb %dl, %dl
    jne .l25_1
.l25_6:
    retq
.l25_0:
    xorl %eax, %eax
    retq

strpbrk:
    pushq %rbx
    movq %rdi, %rbx
    callq strcspn
    xorl %ecx, %ecx
    cmpb $0, (%rbx,%rax)
    leaq (%rbx,%rax), %rax
    cmovneq %rax, %rcx
    movq %rcx, %rax
    popq %rbx
    retq

strtok_r:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    pushq %rax
    movq %rdx, %rbx
    movq %rsi, %r14
    movq %rdi, %r15
    testq %rdi, %rdi
    jne .l27_0
    movq (%rbx), %r15
.l27_0:
    movq %r15, %rdi
    movq %r14, %rsi
    callq strspn
    movq %rax, %r12
    addq %r15, %r12
    movq %r12, %rdi
    movq %r14, %rsi
    callq strcspn
    leaq (%r12,%rax), %rcx
    cmpb $1, (%rax,%r12)
    sbbq $-1, %rcx
    movq %rcx, (%rbx)
    movb $0, (%rax,%r12)
    testq %rax, %rax
    cmovneq %r12, %rax
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq

strtok:
    movl $__lasm_token, %edx
    jmp strtok_r

strsep:
    pushq %r14
    pushq %rbx
    pushq %rax
    movq (%rdi), %rbx
    testq %rbx, %rbx
    je .l29_0
    movq %rdi, %r14
    movq %rbx, %rdi
    callq strcspn
    xorl %ecx, %ecx
    addq %rbx, %rax
    incq %rax
    cmpb $0, -1(%rax)
    cmovneq %rax, %rcx
    movq %rcx, (%r14)
    movb $0, -1(%rax)
.l29_0:
    movq %rbx, %rax
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq

strndup:
    pushq %r15
    pushq %r14
    pushq %rbx
    movq %rdi, %rbx
    xorl %r14d, %r14d
    testq %rsi, %rsi
    je .l30_0
.l30_1:
    cmpb $0, (%rbx,%r14)
    je .l30_0
    incq %r14
    cmpq %r14, %rsi
    jne .l30_1
    movq %rsi, %r14
.l30_0:
    leaq 1(%r14), %rdi
    callq malloc
    movq %rax, %r15
    testq %rax, %rax
    je .l30_2
    movq %r15, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    callq memcpy
    movb $0, (%r15,%r14)
.l30_2:
    movq %r15, %rax
    popq %rbx
    popq %r14
    popq %r15
    retq

strdup:
    movq $-1, %rsi
    jmp strndup

__stpcpy_chk:
    pushq %r15
    pushq %r14
    pushq %rbx
    movq %rdx, %r15
    movq %rsi, %r14
    movq %rdi, %rbx
    movq %rsi, %rdi
    callq strlen
    incq %rax
    cmpq %r15, %rax
    ja .l32_0
    movb (%r14), %al
    movb %al, (%rbx)
    testb %al, %al
    je .l32_1
    incq %r14
.l32_2:
    movb (%r14), %al
    movb %al, 1(%rbx)
    incq %rbx
    incq %r14
    testb %al, %al
    jne .l32_2
.l32_1:
    movq %rbx, %rax
    popq %rbx
    popq %r14
    popq %r15
    retq
.l32_0:
    callq __chk_fail

__strcpy_chk:
    pushq %r15
    pushq %r14
    pushq %rbx
    movq %rdx, %r15
    movq %rsi, %r14
    movq %rdi, %rbx
    movq %rsi, %rdi
    callq strlen
    incq %rax
    cmpq %r15, %rax
    ja .l33_0
    movb (%r14), %al
    movb %al, (%rbx)
    testb %al, %al
    je .l33_1
    movl $1, %eax
.l33_2:
    movb (%r14,%rax), %cl
    movb %cl, (%rbx,%rax)
    incq %rax
    testb %cl, %cl
    jne .l33_2
.l33_1:
    movq %rbx, %rax
    popq %rbx
    popq %r14
    popq %r15
    retq
.l33_0:
    callq __chk_fail

__strncpy_chk:
    pushq %rbx
    cmpq %rcx, %rdx
    ja .l34_0
    movq %rdi, %rbx
    callq stpncpy
    movq %rbx, %rax
    popq %rbx
    retq
.l34_0:
    callq __chk_fail

__strcat_chk:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    pushq %rax
    movq %rdx, %r15
    movq %rsi, %r14
    movq %rdi, %rbx
    callq strlen
    movq %rax, %r12
    movq %r14, %rdi
    callq strlen
    addq %r12, %rax
    incq %rax
    cmpq %r15, %rax
    ja .l35_0
    movq %rbx, %rdi
    callq strlen
    movb (%r14), %cl
    movb %cl, (%rbx,%rax)
    testb %cl, %cl
    je .l35_1
    addq %rbx, %rax
    movl $1, %ecx
.l35_2:
    movb (%r14,%rcx), %dl
    movb %dl, (%rax,%rcx)
    incq %rcx
    testb %dl, %dl
    jne .l35_2
.l35_1:
    movq %rbx, %rax
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq
.l35_0:
    callq __chk_fail

__strncat_chk:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    pushq %rax
    movq %rcx, %r12
    movq %rdx, %rbx
    movq %rsi, %r14
    movq %rdi, %r15
    callq strlen
    xorl %ecx, %ecx
    testq %rbx, %rbx
    je .l36_0
.l36_1:
    cmpb $0, (%r14,%rcx)
    je .l36_0
    incq %rcx
    cmpq %rcx, %rbx
    jne .l36_1
    movq %rbx, %rcx
.l36_0:
    addq %rcx, %rax
    incq %rax
    cmpq %r12, %rax
    ja .l36_2
    movq %r15, %rdi
    movq %r14, %rsi
    movq %rbx, %rdx
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    jmp strncat
.l36_2:
    callq __chk_fail

isdigit:
    addl $-48, %edi
    xorl %eax, %eax
    cmpl $10, %edi
    setb %al
    retq

islower:
    addl $-97, %edi
    xorl %eax, %eax
    cmpl $26, %edi
    setb %al
    retq

isupper:
    addl $-65, %edi
    xorl %eax, %eax
    cmpl $26, %edi
    setb %al
    retq

isalpha:
    orl $32, %edi
    addl $-97, %edi
    xorl %eax, %eax
    cmpl $26, %edi
    setb %al
    retq

isalnum:
    movl %edi, %eax
    orl $32, %eax
    addl $-97, %eax
    cmpl $26, %eax
    setb %al
    addl $-48, %edi
    cmpl $10, %edi
    setb %cl
    orb %al, %cl
    movzbl %cl, %eax
    retq

isxdigit:
    leal -48(%rdi), %eax
    cmpl $10, %eax
    setb %al
    orl $32, %edi
    addl $-97, %edi
    cmpl $6, %edi
    setb %cl
    orb %al, %cl
    movzbl %cl, %eax
    retq

isspace:
    cmpl $32, %edi
    sete %al
    addl $-9, %edi
    cmpl $5, %edi
    setb %cl
    orb %al, %cl
    movzbl %cl, %eax
    retq

isblank:
    cmpl $32, %edi
    sete %al
    cmpl $9, %edi
    sete %cl
    orb %al, %cl
    movzbl %cl, %eax
    retq

iscntrl:
    cmpl $32, %edi
    setb %al
    cmpl $127, %edi
    sete %cl
    orb %al, %cl
    movzbl %cl, %eax
    retq

isprint:
    addl $-32, %edi
    xorl %eax, %eax
    cmpl $95, %edi
    setb %al
    retq

isgraph:
    addl $-33, %edi
    xorl %eax, %eax
    cmpl $94, %edi
    setb %al
    retq

ispunct:
    leal -127(%rdi), %ecx
    xorl %eax, %eax
    cmpl $-94, %ecx
    jb .l48_0
    movl %edi, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-26, %eax
    setb %al
    addl $-58, %edi
    cmpl $-10, %edi
    setb %cl
    andb %al, %cl
    movzbl %cl, %eax
.l48_0:
    retq

tolower:
    leal -91(%rdi), %ecx
    leal 32(%rdi), %eax
    cmpl $-26, %ecx
    cmovbl %edi, %eax
    retq

toupper:
    leal -123(%rdi), %ecx
    leal -32(%rdi), %eax
    cmpl $-26, %ecx
    cmovbl %edi, %eax
    retq

__lasm_token:
    .quad 0
    .balign 4

_exit:
    movslq %edi, %rdi
.l56_0:
    movl $60, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    jmp .l56_0

_Exit:
    movslq %edi, %rdi
.l57_0:
    movl $60, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    jmp .l57_0

atexit:
    movslq __lasm_hook_count(%rip), %rcx
    movl $-1, %eax
    cmpq $32, %rcx
    je .l58_0
    leal 1(%rcx), %eax
    movl %eax, __lasm_hook_count(%rip)
    movq %rdi, __lasm_hooks(,%rcx,8)
    xorl %eax, %eax
.l58_0:
    retq

exit:
    pushq %rbx
    movl %edi, %ebx
.l59_0:
    movl __lasm_hook_count(%rip), %eax
    testl %eax, %eax
    je .l59_1
    leal -1(%rax), %ecx
    movl %ecx, __lasm_hook_count(%rip)
    cltq
    callq *__lasm_hooks-8(,%rax,8)
    jmp .l59_0
.l59_1:
    movslq %ebx, %rdi
.l59_2:
    movl $60, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    jmp .l59_2

abort:
    movl $134, %edi
.l60_0:
    movl $60, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    jmp .l60_0

__assert_fail:
    pushq %rax
    movq %rdi, %r8
    movl $.l61_0, %edi
    xorl %eax, %eax
    callq printf
    movl $134, %edi
.l61_1:
    movl $60, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    jmp .l61_1
    .section .rodata
.l61_0:
    .asciz "%s:%u: %s: Assertion `%s' failed.\n"
    .balign 4

__errno_location:
    movl $__lasm_errno, %eax
    retq

__errno:
    movl $__lasm_errno, %eax
    retq

__lasm_release:
    movl $__lasm_free, %edx
    xorl %eax, %eax
.l64_0:
    movq %rax, %rcx
    movq (%rdx), %rax
    testq %rax, %rax
    je .l64_1
    leaq 8(%rax), %rdx
    cmpq %rdi, %rax
    jb .l64_0
.l64_1:
    movq %rax, 8(%rdi)
    testq %rax, %rax
    je .l64_2
    movq (%rdi), %rdx
    leaq (%rdi,%rdx), %rsi
    addq $16, %rsi
    cmpq %rax, %rsi
    jne .l64_3
    movq (%rax), %rsi
    addq %rsi, %rdx
    addq $16, %rdx
    movq %rdx, (%rdi)
    movq 8(%rax), %rax
    movq %rax, 8(%rdi)
    jmp .l64_3
.l64_2:
    xorl %eax, %eax
.l64_3:
    testq %rcx, %rcx
    je .l64_4
    movq (%rcx), %rdx
    leaq (%rcx,%rdx), %rsi
    addq $16, %rsi
    cmpq %rdi, %rsi
    je .l64_5
    movq %rdi, 8(%rcx)
    retq
.l64_4:
    movq %rdi, __lasm_free(%rip)
    retq
.l64_5:
    movq (%rdi), %rsi
    addq %rsi, %rdx
    addq $16, %rdx
    movq %rdx, (%rcx)
    movq %rax, 8(%rcx)
    retq

__lasm_grow:
    movq %rdi, %r8
    movq __lasm_break(%rip), %rdi
    testq %rdi, %rdi
    jne .l65_0
    movl $12, %eax
    xorl %edi, %edi
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    movq %rax, %rdi
    addq $15, %rdi
    andq $-16, %rdi
    movq %rdi, __lasm_break(%rip)
.l65_0:
    leaq 65551(%r8), %r10
    andq $-65536, %r10
    addq %r10, %rdi
    xorl %r9d, %r9d
    movl $12, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    cmpq %rax, %rdi
    je .l65_1
    addq $16, %r8
    movq __lasm_break(%rip), %rdi
    addq %r8, %rdi
    movl $12, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    movq %r8, %r10
    cmpq %rax, %rdi
    jne .l65_2
.l65_1:
    pushq %rax
    movq __lasm_break(%rip), %rax
    movq %rdi, __lasm_break(%rip)
    addq $-16, %r10
    movq %r10, (%rax)
    movq %rax, %rdi
    callq __lasm_release
    movl $1, %r9d
    addq $8, %rsp
.l65_2:
    movl %r9d, %eax
    retq

malloc:
    pushq %r14
    pushq %rbx
    pushq %rax
    cmpq $2147483633, %rdi
    jb .l66_0
.l66_1:
    movl $12, __lasm_errno(%rip)
    xorl %ebx, %ebx
    jmp .l66_2
.l66_0:
    leal 15(%rdi), %eax
    andl $-16, %eax
    testq %rdi, %rdi
    movl $16, %r14d
    cmovneq %rax, %r14
.l66_3:
    movq __lasm_free(%rip), %rbx
    testq %rbx, %rbx
    je .l66_4
    movq (%rbx), %rax
    cmpq %r14, %rax
    jae .l66_5
.l66_6:
    movq %rbx, %rcx
    movq 8(%rbx), %rbx
    testq %rbx, %rbx
    je .l66_4
    movq (%rbx), %rax
    cmpq %r14, %rax
    jb .l66_6
    jmp .l66_7
.l66_4:
    movq %r14, %rdi
    callq __lasm_grow
    testl %eax, %eax
    jne .l66_3
    jmp .l66_1
.l66_7:
    addq $8, %rcx
.l66_8:
    movq 8(%rbx), %rdx
    movq %rdx, (%rcx)
    subq %r14, %rax
    cmpq $32, %rax
    jb .l66_9
    leaq (%rbx,%r14), %rdi
    addq $16, %rdi
    addq $-16, %rax
    movq %rax, (%rdi)
    movq %r14, (%rbx)
    callq __lasm_release
.l66_9:
    addq $16, %rbx
.l66_2:
    movq %rbx, %rax
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq
.l66_5:
    movl $__lasm_free, %ecx
    jmp .l66_8

free:
    testq %rdi, %rdi
    je .l67_0
    addq $-16, %rdi
    jmp __lasm_release
.l67_0:
    retq

calloc:
    pushq %rbx
    movq %rdi, %rax
    mulq %rsi
    movq $-1, %rbx
    cmovnoq %rax, %rbx
    movq %rbx, %rdi
    callq malloc
    testq %rax, %rax
    je .l68_0
    movq %rax, %rdi
    xorl %esi, %esi
    movq %rbx, %rdx
    popq %rbx
    jmp memset
.l68_0:
    xorl %eax, %eax
    popq %rbx
    retq

realloc:
    testq %rdi, %rdi
    je .l69_0
    pushq %r15
    pushq %r14
    pushq %rbx
    movq %rdi, %rbx
    leaq -16(%rdi), %r14
    testq %rsi, %rsi
    je .l69_1
    movq (%r14), %rax
    cmpq %rsi, %rax
    jae .l69_2
    movq %rsi, %rdi
    callq malloc
    testq %rax, %rax
    je .l69_3
    movq %rax, %r15
    movq -16(%rbx), %rdx
    movq %rax, %rdi
    movq %rbx, %rsi
    callq memcpy
    movq %r14, %rdi
    callq __lasm_release
    movq %r15, %rbx
    jmp .l69_4
.l69_0:
    movq %rsi, %rdi
    jmp malloc
.l69_1:
    movq %r14, %rdi
    callq __lasm_release
.l69_3:
    xorl %ebx, %ebx
    jmp .l69_4
.l69_2:
    addq $15, %rsi
    andq $-16, %rsi
    subq %rsi, %rax
    cmpq $32, %rax
    jb .l69_4
    leaq (%rbx,%rsi), %rdi
    addq $-16, %rax
    movq %rax, (%rbx,%rsi)
    movq %rsi, -16(%rbx)
    callq __lasm_release
.l69_4:
    movq %rbx, %rax
    popq %rbx
    popq %r14
    popq %r15
    retq

aligned_alloc:
    pushq %r15
    pushq %r14
    pushq %rbx
    movq %rsi, %rbx
    cmpq $16, %rdi
    ja .l70_0
    movq %rbx, %rdi
    popq %rbx
    popq %r14
    popq %r15
    jmp malloc
.l70_0:
    movq %rdi, %r15
    addq %rbx, %rdi
    addq $32, %rdi
    callq malloc
    testq %rax, %rax
    je .l70_1
    movq %rax, %r14
    xorl %edx, %edx
    divq %r15
    testq %rdx, %rdx
    je .l70_2
    leaq (%r15,%r14), %rax
    addq $31, %rax
    negq %r15
    andq %rax, %r15
    movq -16(%r14), %rax
    addq %r14, %rax
    subq %r15, %rax
    movq %rax, -16(%r15)
    movq %r15, %rax
    subq %r14, %rax
    movq %r14, %rdi
    addq $-16, %rdi
    addq $-16, %rax
    movq %rax, -16(%r14)
    callq __lasm_release
    movq %r15, %r14
.l70_2:
    addq $15, %rbx
    andq $-16, %rbx
    movq -16(%r14), %rax
    subq %rbx, %rax
    cmpq $32, %rax
    jb .l70_3
    leaq (%r14,%rbx), %rdi
    addq $-16, %rax
    movq %rax, (%r14,%rbx)
    movq %rbx, -16(%r14)
    callq __lasm_release
    jmp .l70_3
.l70_1:
    xorl %r14d, %r14d
.l70_3:
    movq %r14, %rax
    popq %rbx
    popq %r14
    popq %r15
    retq

memalign:
    jmp aligned_alloc

posix_memalign:
    pushq %rbx
    movq %rdi, %rbx
    movq %rsi, %rdi
    movq %rdx, %rsi
    callq aligned_alloc
    testq %rax, %rax
    je .l72_0
    movq %rax, (%rbx)
    xorl %eax, %eax
    jmp .l72_1
.l72_0:
    movl $12, %eax
.l72_1:
    popq %rbx
    retq

abs:
    movl %edi, %eax
    negl %eax
    cmovsl %edi, %eax
    retq

labs:
    movq %rdi, %rax
    negq %rax
    cmovsq %rdi, %rax
    retq

llabs:
    movq %rdi, %rax
    negq %rax
    cmovsq %rdi, %rax
    retq

__lasm_number:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    pushq %rax
    movl %r8d, %ebp
    movq %rcx, %rbx
    movl %edx, %r12d
    movq %rsi, %r14
    movq %rdi, %r15
    leaq 1(%rdi), %r13
.l76_0:
    movzbl -1(%r13), %edi
    callq isspace
    incq %r13
    testl %eax, %eax
    jne .l76_0
    movb -2(%r13), %sil
    leal -43(%rsi), %ecx
    xorl %eax, %eax
    testb $-3, %cl
    sete %al
    testl $-17, %r12d
    jne .l76_1
    cmpb $48, -2(%r13,%rax)
    jne .l76_1
    movb -1(%r13,%rax), %cl
    andb $-33, %cl
    cmpb $88, %cl
    jne .l76_1
    leaq (%rax,%r13), %rdi
    movzbl (%r13,%rax), %ecx
    leal -48(%rcx), %edx
    movl $16, %r8d
    cmpl $10, %edx
    jb .l76_2
    orl $32, %ecx
    addl $-97, %ecx
    cmpl $6, %ecx
    jb .l76_2
.l76_1:
    testl $-3, %r12d
    jne .l76_3
    movl %ebp, %ecx
    andl $2, %ecx
    je .l76_3
    cmpb $48, -2(%r13,%rax)
    jne .l76_3
    movb -1(%r13,%rax), %cl
    andb $-33, %cl
    cmpb $66, %cl
    jne .l76_3
    movb (%r13,%rax), %cl
    andb $-2, %cl
    cmpb $48, %cl
    jne .l76_3
    addq %rax, %r13
    movl $2, %r8d
    movq %r13, %rdi
    jmp .l76_2
.l76_3:
    leaq (%rax,%r13), %rdi
    addq $-2, %rdi
    movl %r12d, %r8d
    testl %r12d, %r12d
    jne .l76_2
    xorl %ecx, %ecx
    cmpb $48, -2(%r13,%rax)
    setne %cl
    leal 8(,%rcx,2), %r8d
.l76_2:
    movslq %r8d, %r10
    xorl %r9d, %r9d
    movl $99, %r11d
    xorl %ecx, %ecx
.l76_4:
    movzbl (%rdi), %eax
    leal -48(%rax), %r12d
    cmpl $10, %r12d
    jb .l76_5
    orl $32, %eax
    leal -97(%rax), %edx
    addl $-87, %eax
    cmpl $26, %edx
    cmovael %r11d, %eax
    movl %eax, %r12d
.l76_5:
    cmpl %r8d, %r12d
    jae .l76_6
    movq %rcx, %rax
    mulq %r10
    movl %r12d, %edx
    seto %r15b
    addq %rax, %rdx
    setb %al
    testb %r15b, %r15b
    cmoveq %rdx, %rcx
    orb %r15b, %al
    movzbl %al, %eax
    orl %eax, %r9d
    incq %rdi
    movq %rdi, %r15
    jmp .l76_4
.l76_6:
    testq %r14, %r14
    je .l76_7
    movq %r15, (%r14)
.l76_7:
    cmpb $45, %sil
    sete %al
    andb %al, %bpl
    movzbl %bpl, %eax
    addq %rbx, %rax
    testl %r9d, %r9d
    jne .l76_8
    cmpq %rax, %rcx
    ja .l76_8
    movq %rcx, %rbx
    negq %rbx
    cmpb $45, %sil
    cmovneq %rcx, %rbx
    jmp .l76_9
.l76_8:
    movl $34, __lasm_errno(%rip)
    negq %rax
    testb %bpl, %bpl
    cmovneq %rax, %rbx
.l76_9:
    movq %rbx, %rax
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

strtoll:
    movabsq $9223372036854775807, %rcx
    movl $1, %r8d
    jmp __lasm_number

__isoc23_strtoll:
    movabsq $9223372036854775807, %rcx
    movl $3, %r8d
    jmp __lasm_number

strtoull:
    movq $-1, %rcx
    xorl %r8d, %r8d
    jmp __lasm_number

__isoc23_strtoull:
    movq $-1, %rcx
    movl $2, %r8d
    jmp __lasm_number

strtol:
    movabsq $9223372036854775807, %rcx
    movl $1, %r8d
    jmp __lasm_number

__isoc23_strtol:
    movabsq $9223372036854775807, %rcx
    movl $3, %r8d
    jmp __lasm_number

strtoul:
    movq $-1, %rcx
    xorl %r8d, %r8d
    jmp __lasm_number

__isoc23_strtoul:
    movq $-1, %rcx
    movl $2, %r8d
    jmp __lasm_number

atoi:
    movabsq $9223372036854775807, %rcx
    xorl %esi, %esi
    movl $10, %edx
    movl $1, %r8d
    jmp __lasm_number

atol:
    movabsq $9223372036854775807, %rcx
    xorl %esi, %esi
    movl $10, %edx
    movl $1, %r8d
    jmp __lasm_number

atoll:
    movabsq $9223372036854775807, %rcx
    xorl %esi, %esi
    movl $10, %edx
    movl $1, %r8d
    jmp __lasm_number

qsort:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $120, %rsp
    movq %rcx, 112(%rsp)
    movq %rdx, %rbx
    movq %rsi, %r12
    movq %rdi, %r15
    movq %rdx, %r14
    imulq %rsi, %r14
    movq %r14, %rdi
    callq malloc
    movq %rbx, %rcx
    movq %rax, %rbx
    cmpq $2, %r12
    jb .l88_0
    testq %rcx, %rcx
    je .l88_0
    testq %rbx, %rbx
    je .l88_0
    movq %r14, 48(%rsp)
    leaq (%rcx,%rcx), %rax
    movq %rax, 72(%rsp)
    movl $1, %edi
    movq %r15, 56(%rsp)
    movq %rbx, 64(%rsp)
    movq %rbx, (%rsp)
    movq %rcx, 8(%rsp)
    movq %r12, 80(%rsp)
.l88_1:
    movq (%rsp), %rdx
    movq %r15, (%rsp)
    leaq (%rdi,%rdi), %rax
    movq %rax, 32(%rsp)
    movq 72(%rsp), %rax
    imulq %rdi, %rax
    movq %rax, 88(%rsp)
    movq %rdx, 24(%rsp)
    movq %rdx, 16(%rsp)
    xorl %ebp, %ebp
    movq %rdi, 96(%rsp)
.l88_2:
    leaq (%rdi,%rbp), %rax
    cmpq %r12, %rax
    cmovaeq %r12, %rax
    movq %rax, 40(%rsp)
    movq 32(%rsp), %rax
    addq %rbp, %rax
    cmpq %r12, %rax
    movq %r12, %rbx
    movq %rax, 104(%rsp)
    cmovbq %rax, %rbx
    cmpq %rbx, %rbp
    jae .l88_3
    movq 16(%rsp), %r12
    movq 40(%rsp), %r15
    movq %rbp, %r14
.l88_4:
    cmpq %rbx, %r15
    jne .l88_5
    movq %rbp, %rdi
    imulq %rcx, %rdi
    addq 24(%rsp), %rdi
    leaq 1(%r14), %r13
    movq %rbx, %r15
    jmp .l88_6
.l88_5:
    cmpq 40(%rsp), %r14
    jae .l88_7
    movq %r14, %rdi
    imulq %rcx, %rdi
    movq (%rsp), %rax
    addq %rax, %rdi
    movq %r15, %rsi
    imulq %rcx, %rsi
    addq %rax, %rsi
    callq *112(%rsp)
    testl %eax, %eax
    jle .l88_8
    leaq 1(%r15), %rax
    movq %r12, %rdi
    movq %r14, %r13
    movq %r15, %r14
    movq %rax, %r15
    jmp .l88_9
.l88_7:
    movq %rbp, %rdi
    imulq %rcx, %rdi
    addq 24(%rsp), %rdi
    leaq 1(%r15), %rax
    movq %r14, %r13
    movq %r15, %r14
    movq %rax, %r15
    jmp .l88_6
.l88_8:
    leaq 1(%r14), %r13
    movq %r12, %rdi
.l88_9:
    movq 8(%rsp), %rcx
.l88_6:
    imulq %rcx, %r14
    addq (%rsp), %r14
    movq %r14, %rsi
    movq 8(%rsp), %rdx
    callq memcpy
    movq 8(%rsp), %rcx
    incq %rbp
    addq %rcx, %r12
    movq %r13, %r14
    cmpq %rbx, %rbp
    jb .l88_4
.l88_3:
    movq 16(%rsp), %rax
    addq 88(%rsp), %rax
    movq %rax, 16(%rsp)
    movq 80(%rsp), %r12
    movq 104(%rsp), %rbp
    cmpq %r12, %rbp
    movq 96(%rsp), %rdi
    jb .l88_2
    movq 24(%rsp), %rsi
    movq %rsi, %r15
    movq 32(%rsp), %rdx
    movq %rdx, %rdi
    cmpq %r12, %rdx
    jb .l88_1
    movq 56(%rsp), %rdi
    cmpq %rdi, %rsi
    movq 64(%rsp), %rbx
    je .l88_10
    movq 48(%rsp), %rdx
    callq memcpy
    jmp .l88_10
.l88_0:
    testq %rbx, %rbx
    je .l88_11
.l88_10:
    addq $-16, %rbx
    movq %rbx, %rdi
    addq $120, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    jmp __lasm_release
.l88_11:
    addq $120, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

bsearch:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    pushq %rax
    testq %rdx, %rdx
    je .l89_0
    movq %r8, %rbx
    movq %rcx, %r14
    movq %rdx, %r15
    movq %rsi, %r12
    movq %rdi, %r13
.l89_1:
    movq %r15, %rbp
    shrq %rbp
    imulq %r14, %rbp
    addq %r12, %rbp
    movq %r13, %rdi
    movq %rbp, %rsi
    callq *%rbx
    testl %eax, %eax
    je .l89_2
    addq %r14, %rbp
    xorl %ecx, %ecx
    testl %eax, %eax
    setg %cl
    cmovgq %rbp, %r12
    subq %rcx, %r15
    movq %r15, %rax
    shrq %rax
    cmpq $1, %r15
    movq %rax, %r15
    ja .l89_1
.l89_0:
    xorl %ebp, %ebp
.l89_2:
    movq %rbp, %rax
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

srand:
    cmpl $1, %edi
    adcl $0, %edi
    movq $-124, %rsi
    movabsq $-9223372032559808509, %r8
.l90_0:
    movslq %edi, %rax
    imulq $16807, %rax, %rcx
    movq %rcx, %rax
    imulq %r8
    movl %edi, __lasm_random+124(%rsi)
    addq %rcx, %rdx
    movq %rdx, %rax
    shrq $63, %rax
    shrq $30, %rdx
    addl %eax, %edx
    movl %edx, %eax
    shll $31, %eax
    addl %edx, %eax
    leal (%rcx,%rax), %edi
    addl $2147483647, %edi
    addl %eax, %ecx
    cmovnsl %ecx, %edi
    addq $4, %rsi
    jne .l90_0
    pushq %rbx
    movl $3, __lasm_random_at(%rip)
    movl $310, %ebx
.l90_1:
    callq rand
    decl %ebx
    jne .l90_1
    popq %rbx
    retq

rand:
    movl __lasm_random(%rip), %eax
    orl __lasm_random+4(%rip), %eax
    jne .l91_0
    pushq %rax
    movl $1, %edi
    callq srand
    addq $8, %rsp
.l91_0:
    movl __lasm_random_at(%rip), %ecx
    leal -3(%rcx), %eax
    leal 28(%rcx), %edx
    cmpq $3, %rcx
    cmovael %eax, %edx
    movl __lasm_random(,%rcx,4), %eax
    addl __lasm_random(,%rdx,4), %eax
    leal 1(%rcx), %edx
    xorl %esi, %esi
    cmpq $30, %rcx
    cmovnel %edx, %esi
    movl %eax, __lasm_random(,%rcx,4)
    movl %esi, __lasm_random_at(%rip)
    shrl %eax
    retq

random:
    pushq %rax
    callq rand
    movl %eax, %eax
    popq %rcx
    retq

srandom:
    jmp srand

__lasm_hook_count:
    .long 0
    .balign 4

__lasm_hooks:
    .zero 256
    .balign 4

__lasm_errno:
    .long 0
    .balign 4

__lasm_free:
    .quad 0
    .balign 4

__lasm_break:
    .quad 0
    .balign 4

__lasm_random:
    .zero 124
    .balign 4

__lasm_random_at:
    .long 0
    .balign 4

fwrite:
    pushq %r14
    pushq %rbx
    movq %rdx, %rbx
    movq %rsi, %r8
    imulq %rsi, %rbx
    testq %rbx, %rbx
    je .l101_0
    movq %rcx, %r10
    movq %rdi, %r14
    xorl %r9d, %r9d
.l101_1:
    leaq (%r14,%r9), %rsi
    movq %rbx, %rdx
    subq %r9, %rdx
    movl $1, %eax
    movq %r10, %rdi
    syscall
    testq %rax, %rax
    jle .l101_2
    addq %rax, %r9
    cmpq %rbx, %r9
    jb .l101_1
    jmp .l101_3
.l101_0:
    xorl %r9d, %r9d
    jmp .l101_3
.l101_2:
    cmpq $63, %r10
    ja .l101_3
    movl $1, %eax
    movl %r10d, %ecx
    shlq %cl, %rax
    orq %rax, __lasm_unwritten(%rip)
.l101_3:
    testq %r8, %r8
    je .l101_4
    movq %r9, %rax
    xorl %edx, %edx
    divq %r8
    jmp .l101_5
.l101_4:
    xorl %eax, %eax
.l101_5:
    popq %rbx
    popq %r14
    retq

fputc:
    movq %rsi, %r8
    leaq -1(%rsp), %rsi
    movb %dil, (%rsi)
    movl $1, %eax
    movl $1, %edx
    movq %r8, %rdi
    syscall
    cmpq $63, %r8
    ja .l102_0
    testq %rax, %rax
    jg .l102_0
    movl %r8d, %ecx
    shlq %cl, %rdx
    orq %rdx, __lasm_unwritten(%rip)
.l102_0:
    testq %rax, %rax
    movzbl -1(%rsp), %ecx
    movl $-1, %eax
    cmovgl %ecx, %eax
    retq

putc:
    movq %rsi, %r8
    leaq -1(%rsp), %rsi
    movb %dil, (%rsi)
    movl $1, %eax
    movl $1, %edx
    movq %r8, %rdi
    syscall
    cmpq $63, %r8
    ja .l103_0
    testq %rax, %rax
    jg .l103_0
    movl %r8d, %ecx
    shlq %cl, %rdx
    orq %rdx, __lasm_unwritten(%rip)
.l103_0:
    testq %rax, %rax
    movzbl -1(%rsp), %ecx
    movl $-1, %eax
    cmovgl %ecx, %eax
    retq

putchar:
    leaq -1(%rsp), %rsi
    movb %dil, (%rsi)
    movl $1, %eax
    movl $1, %edi
    movl $1, %edx
    syscall
    testq %rax, %rax
    jg .l104_0
    orb $2, __lasm_unwritten(%rip)
.l104_0:
    testq %rax, %rax
    movzbl -1(%rsp), %ecx
    movl $-1, %eax
    cmovgl %ecx, %eax
    retq

fputs:
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %r14
    callq strlen
    movq %rax, %r8
    xorl %r9d, %r9d
    testq %rax, %rax
    je .l105_0
.l105_1:
    leaq (%r14,%r9), %rsi
    movq %r8, %rdx
    subq %r9, %rdx
    movl $1, %eax
    movq %rbx, %rdi
    syscall
    testq %rax, %rax
    jle .l105_2
    addq %rax, %r9
    cmpq %r8, %r9
    jb .l105_1
    jmp .l105_0
.l105_2:
    cmpq $63, %rbx
    ja .l105_0
    movl $1, %eax
    movl %ebx, %ecx
    shlq %cl, %rax
    orq %rax, __lasm_unwritten(%rip)
.l105_0:
    xorl %eax, %eax
    cmpq %r8, %r9
    sete %al
    leal -1(,%rax,2), %eax
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq

fflush:
    xorl %eax, %eax
    retq

__lasm_put:
    pushq %r15
    pushq %r14
    pushq %rbx
    movq %rdx, %rbx
    movq %rsi, %r8
    movq %rdi, %r14
    movq 40(%rdi), %rax
    testq %rax, %rax
    je .l107_0
    movq %r14, %rdi
    movq %r8, %rsi
    movq %rbx, %rdx
    popq %rbx
    popq %r14
    popq %r15
    jmpq *%rax
.l107_0:
    addq %rbx, 24(%r14)
    movq 8(%r14), %rdi
    testq %rdi, %rdi
    je .l107_1
    movq 16(%r14), %rax
    cmpq %rbx, %rax
    cmovbq %rax, %rbx
    movq %r8, %rsi
    movq %rbx, %rdx
    callq memcpy
    addq %rbx, 8(%r14)
    subq %rbx, 16(%r14)
    jmp .l107_2
.l107_1:
    movq 32(%r14), %r9
    leaq (%r9,%rbx), %rax
    cmpq $257, %rax
    jb .l107_3
    testq %r9, %r9
    je .l107_4
    leaq 52(%r14), %r10
    movq (%r14), %rdi
    xorl %r15d, %r15d
.l107_5:
    leaq (%r10,%r15), %rsi
    movq %r9, %rdx
    subq %r15, %rdx
    movl $1, %eax
    syscall
    testq %rax, %rax
    jle .l107_6
    addq %rax, %r15
    cmpq %r9, %r15
    jb .l107_5
    jmp .l107_4
.l107_6:
    cmpq $63, %rdi
    ja .l107_4
    movl $1, %eax
    movl %edi, %ecx
    shlq %cl, %rax
    orq %rax, __lasm_unwritten(%rip)
.l107_4:
    movq $0, 32(%r14)
    xorl %r9d, %r9d
.l107_3:
    cmpq $257, %rbx
    jb .l107_7
    movq (%r14), %rdi
    xorl %r9d, %r9d
.l107_8:
    leaq (%r8,%r9), %rsi
    movq %rbx, %rdx
    subq %r9, %rdx
    movl $1, %eax
    syscall
    testq %rax, %rax
    jle .l107_9
    addq %rax, %r9
    cmpq %rbx, %r9
    jb .l107_8
    jmp .l107_2
.l107_7:
    leaq (%r14,%r9), %rdi
    addq $52, %rdi
    movq %r8, %rsi
    movq %rbx, %rdx
    callq memcpy
    addq %rbx, 32(%r14)
    jmp .l107_2
.l107_9:
    cmpq $63, %rdi
    ja .l107_2
    movl $1, %eax
    movl %edi, %ecx
    shlq %cl, %rax
    orq %rax, __lasm_unwritten(%rip)
.l107_2:
    popq %rbx
    popq %r14
    popq %r15
    retq

__lasm_repeat:
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $16, %rsp
    movb %sil, 15(%rsp)
    testq %rdx, %rdx
    jle .l108_0
    movq %rdx, %rbx
    movq %rdi, %r14
    incq %rbx
    leaq 15(%rsp), %r15
.l108_1:
    movl $1, %edx
    movq %r14, %rdi
    movq %r15, %rsi
    callq __lasm_put
    decq %rbx
    cmpq $1, %rbx
    ja .l108_1
.l108_0:
    addq $16, %rsp
    popq %rbx
    popq %r14
    popq %r15
    retq

puts:
    pushq %r14
    pushq %rbx
    subq $312, %rsp
    movq %rdi, %rbx
    movq %rsp, %r14
    movq $1, (%r14)
    xorl %eax, %eax
    movq %rax, 8(%r14)
    xorps %xmm0, %xmm0
    movups %xmm0, 24(%r14)
    movq %rax, 40(%r14)
    callq strlen
    movq %r14, %rdi
    movq %rbx, %rsi
    movq %rax, %rdx
    callq __lasm_put
    movl $.l109_0, %esi
    movl $1, %edx
    movq %r14, %rdi
    callq __lasm_put
    movq 32(%r14), %r8
    testq %r8, %r8
    je .l109_1
    leaq 52(%rsp), %r9
    movq -52(%r9), %rdi
    xorl %r10d, %r10d
.l109_2:
    leaq (%r9,%r10), %rsi
    movq %r8, %rdx
    subq %r10, %rdx
    movl $1, %eax
    syscall
    testq %rax, %rax
    jle .l109_3
    addq %rax, %r10
    cmpq %r8, %r10
    jb .l109_2
    jmp .l109_1
.l109_3:
    cmpq $63, %rdi
    ja .l109_1
    movl $1, %eax
    movl %edi, %ecx
    shlq %cl, %rax
    orq %rax, __lasm_unwritten(%rip)
.l109_1:
    movl 24(%rsp), %eax
    addq $312, %rsp
    popq %rbx
    popq %r14
    retq
    .section .rodata
.l109_0:
    .asciz "\n"
    .balign 4

__lasm_field:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movq %r9, %rbx
    movq %r8, %rbp
    movq %rdx, %r13
    movl %esi, 4(%rsp)
    movq %rdi, %r14
    movq 80(%rsp), %r15
    movq %rcx, 8(%rsp)
    movq %rcx, %rdi
    callq strlen
    movq %rax, %r12
    movq %rbp, 16(%rsp)
    addq %rbp, %rax
    addq %r15, %rax
    subq %rax, %r13
    cmpq $0, 40(%r14)
    je .l110_0
    testq %r15, %r15
    jle .l110_0
    xorl %eax, %eax
.l110_1:
    movb (%rbx,%rax), %cl
    andb $-64, %cl
    xorl %edx, %edx
    cmpb $-128, %cl
    sete %dl
    addq %rdx, %r13
    incq %rax
    cmpq %rax, %r15
    jne .l110_1
.l110_0:
    testb $1, 4(%rsp)
    jne .l110_2
    movq %r14, %rdi
    movl $32, %esi
    movq %r13, %rdx
    callq __lasm_repeat
    movq %r14, %rdi
    movq 8(%rsp), %rsi
    movq %r12, %rdx
    callq __lasm_put
    movq %r14, %rdi
    movl $48, %esi
    movq 16(%rsp), %rdx
    callq __lasm_repeat
    movq %r14, %rdi
    movq %rbx, %rsi
    movq %r15, %rdx
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    jmp __lasm_put
.l110_2:
    movq %r14, %rdi
    movq 8(%rsp), %rsi
    movq %r12, %rdx
    callq __lasm_put
    movq %r14, %rdi
    movl $48, %esi
    movq 16(%rsp), %rdx
    callq __lasm_repeat
    movq %r14, %rdi
    movq %rbx, %rsi
    movq %r15, %rdx
    callq __lasm_put
    movq %r14, %rdi
    movl $32, %esi
    movq %r13, %rdx
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    jmp __lasm_repeat

__lasm_digits:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $5112, %rsp
    movq %rdx, %r8
    movl (%rdi), %eax
    movl %eax, -128(%rsp)
    movl 4(%rdi), %ecx
    movl %ecx, -124(%rsp)
    movl 8(%rdi), %edx
    movl %edx, -120(%rsp)
    movl 12(%rdi), %r9d
    movl %r9d, -116(%rsp)
    orl %eax, %ecx
    orl %edx, %ecx
    orl %r9d, %ecx
    je .l111_0
    movl 16(%rdi), %ecx
    movl %ecx, %edi
    shrl $31, %edi
    testl %ecx, %ecx
    jns .l111_1
    movl %eax, %edx
    andl $1, %edx
    jne .l111_1
.l111_2:
    movl $1, %edx
.l111_3:
    movl -128(%rsp,%rdx,4), %edi
    shrdl $1, %edi, %eax
    movl %eax, -132(%rsp,%rdx,4)
    incq %rdx
    movl %edi, %eax
    cmpq $4, %rdx
    jne .l111_3
    shrl -116(%rsp)
    leal 1(%rcx), %r9d
    cmpl $-1, %ecx
    setl %dil
    jge .l111_4
    movl -128(%rsp), %eax
    movl %eax, %edx
    movl %r9d, %ecx
    andl $1, %edx
    je .l111_2
    jmp .l111_4
.l111_0:
    movb $48, (%rsi)
    movl $1, %r9d
    movl $1, %eax
    jmp .l111_5
.l111_1:
    movl %ecx, %r9d
.l111_4:
    xorl %r10d, %r10d
    movl $3, %r14d
    movabsq $19342813113834067, %rbx
    movabsq $18446744074, %r11
.l111_6:
    movl -128(%rsp,%r14,4), %r15d
    movl %r15d, %ecx
    shrl $16, %ecx
    testl %r10d, %r10d
    jle .l111_7
    movl %r10d, %r12d
    xorl %r13d, %r13d
.l111_8:
    movl -96(%rsp,%r13,4), %ebp
    shlq $16, %rbp
    addq %rcx, %rbp
    movq %rbp, %rax
    shrq $9, %rax
    mulq %rbx
    movq %rdx, %rcx
    shrq $11, %rcx
    imull $1000000000, %ecx, %eax
    subl %eax, %ebp
    movl %ebp, -96(%rsp,%r13,4)
    incq %r13
    cmpq %r13, %r12
    jne .l111_8
.l111_7:
    testq %rcx, %rcx
    je .l111_9
    movq %rcx, %rax
    mulq %r11
    imull $1000000000, %edx, %eax
    subl %eax, %ecx
    movslq %r10d, %rax
    incl %r10d
    movl %ecx, -96(%rsp,%rax,4)
.l111_9:
    movzwl %r15w, %ecx
    testl %r10d, %r10d
    jle .l111_10
    movl %r10d, %r15d
    xorl %r12d, %r12d
.l111_11:
    movl -96(%rsp,%r12,4), %r13d
    shlq $16, %r13
    addq %rcx, %r13
    movq %r13, %rax
    shrq $9, %rax
    mulq %rbx
    movq %rdx, %rcx
    shrq $11, %rcx
    imull $1000000000, %ecx, %eax
    subl %eax, %r13d
    movl %r13d, -96(%rsp,%r12,4)
    incq %r12
    cmpq %r12, %r15
    jne .l111_11
.l111_10:
    testq %rcx, %rcx
    je .l111_12
    movq %rcx, %rax
    mulq %r11
    imull $1000000000, %edx, %eax
    subl %eax, %ecx
    movslq %r10d, %rax
    incl %r10d
    movl %ecx, -96(%rsp,%rax,4)
.l111_12:
    subq $1, %r14
    jae .l111_6
    testb %dil, %dil
    je .l111_13
    movl %r9d, %r14d
    negl %r14d
    cmpl $-12, %r9d
    jg .l111_14
    movabsq $999999999999999999, %r15
    movabsq $81129638414607, %r12
.l111_15:
    testl %r10d, %r10d
    jle .l111_16
    movl %r10d, %r13d
    xorl %ebp, %ebp
    xorl %edi, %edi
.l111_17:
    movl -96(%rsp,%rbp,4), %eax
    imulq $244140625, %rax, %rcx
    addq %rdi, %rcx
    movq %rcx, %rax
    shrq $9, %rax
    mulq %rbx
    movq %rdx, %rdi
    shrq $11, %rdi
    imull $1000000000, %edi, %eax
    movl %ecx, %edx
    subl %eax, %edx
    movl %edx, -96(%rsp,%rbp,4)
    incq %rbp
    cmpq %rbp, %r13
    jne .l111_17
    cmpq $1000000000, %rcx
    jb .l111_16
    movq %rdi, %rax
    mulq %r11
    imull $1000000000, %edx, %eax
    subl %eax, %edi
    leal 1(%r10), %ebp
    movl %edi, -96(%rsp,%r13,4)
    cmpq %r15, %rcx
    jbe .l111_18
    shrq $18, %rcx
    movq %rcx, %rax
    mulq %r12
    shrl $24, %edx
    addl $2, %r10d
    movl %ebp, %eax
    movl %edx, -96(%rsp,%rax,4)
    jmp .l111_16
.l111_18:
    movl %ebp, %r10d
.l111_16:
    leal -12(%r14), %eax
    cmpl $23, %r14d
    movl %eax, %r14d
    jg .l111_15
    jmp .l111_19
.l111_13:
    cmpl $29, %r9d
    jl .l111_20
    movabsq $999999999999999999, %r14
    movabsq $81129638414607, %r15
.l111_21:
    testl %r10d, %r10d
    jle .l111_22
    movl %r10d, %r12d
    xorl %r13d, %r13d
    xorl %edi, %edi
.l111_23:
    movl -96(%rsp,%r13,4), %ecx
    shlq $29, %rcx
    addq %rdi, %rcx
    movq %rcx, %rax
    shrq $9, %rax
    mulq %rbx
    movq %rdx, %rdi
    shrq $11, %rdi
    imull $1000000000, %edi, %eax
    movl %ecx, %edx
    subl %eax, %edx
    movl %edx, -96(%rsp,%r13,4)
    incq %r13
    cmpq %r13, %r12
    jne .l111_23
    cmpq $1000000000, %rcx
    jb .l111_22
    movq %rdi, %rax
    mulq %r11
    imull $1000000000, %edx, %eax
    subl %eax, %edi
    leal 1(%r10), %ebp
    movl %edi, -96(%rsp,%r12,4)
    cmpq %r14, %rcx
    jbe .l111_24
    shrq $18, %rcx
    movq %rcx, %rax
    mulq %r15
    shrl $24, %edx
    addl $2, %r10d
    movl %ebp, %eax
    movl %edx, -96(%rsp,%rax,4)
    jmp .l111_22
.l111_24:
    movl %ebp, %r10d
.l111_22:
    leal -29(%r9), %eax
    cmpl $57, %r9d
    movl %eax, %r9d
    jg .l111_21
    jmp .l111_25
.l111_14:
    movl %r14d, %eax
.l111_19:
    testl %eax, %eax
    je .l111_26
    movl $1, %ecx
.l111_27:
    leal (%rcx,%rcx,4), %ecx
    decl %eax
    jne .l111_27
    movl %ecx, %r14d
    jmp .l111_28
.l111_20:
    movl %r9d, %eax
.l111_25:
    testl %r10d, %r10d
    jle .l111_29
    movl %eax, %ecx
    movl %r10d, %r14d
    xorl %r9d, %r9d
    xorl %edi, %edi
.l111_30:
    movl -96(%rsp,%r9,4), %r15d
    shlq %cl, %r15
    addq %rdi, %r15
    movq %r15, %rax
    shrq $9, %rax
    mulq %rbx
    movq %rdx, %rdi
    shrq $11, %rdi
    imull $1000000000, %edi, %eax
    movl %r15d, %edx
    subl %eax, %edx
    movl %edx, -96(%rsp,%r9,4)
    incq %r9
    cmpq %r9, %r14
    jne .l111_30
    xorl %r9d, %r9d
    cmpq $1000000000, %r15
    jb .l111_31
    movq %rdi, %rax
    mulq %r11
    imull $1000000000, %edx, %eax
    movl %edi, %ecx
    subl %eax, %ecx
    leal 1(%r10), %ebx
    movl %ecx, -96(%rsp,%r14,4)
    xorl %r9d, %r9d
    jmp .l111_32
.l111_26:
    movl $1, %r14d
.l111_28:
    testl %r10d, %r10d
    jle .l111_33
    movl %r10d, %ecx
    xorl %r12d, %r12d
    xorl %edi, %edi
.l111_34:
    movl -96(%rsp,%r12,4), %r15d
    imulq %r14, %r15
    addq %rdi, %r15
    movq %r15, %rax
    shrq $9, %rax
    mulq %rbx
    movq %rdx, %rdi
    shrq $11, %rdi
    imull $1000000000, %edi, %eax
    movl %r15d, %edx
    subl %eax, %edx
    movl %edx, -96(%rsp,%r12,4)
    incq %r12
    cmpq %r12, %rcx
    jne .l111_34
    cmpq $1000000000, %r15
    jb .l111_31
    movq %rdi, %rax
    mulq %r11
    imull $1000000000, %edx, %eax
    movl %edi, %edx
    subl %eax, %edx
    leal 1(%r10), %ebx
    movl %edx, -96(%rsp,%rcx,4)
.l111_32:
    movabsq $999999999999999999, %rax
    cmpq %rax, %r15
    jbe .l111_35
    movq %rdi, %rax
    mulq %r11
    addl $2, %r10d
    movslq %ebx, %rax
    movl %edx, -96(%rsp,%rax,4)
.l111_31:
    movl %r10d, %ebx
.l111_35:
    movl %ebx, %ecx
    xorl %eax, %eax
    movl $3435973837, %edx
.l111_36:
    movq %rcx, %rdi
    decq %rcx
    movl -100(%rsp,%rdi,4), %r11d
    movl $9, %r10d
.l111_37:
    movl %r11d, %ebx
    imulq %rdx, %rbx
    shrq $35, %rbx
    leal (%rbx,%rbx), %r14d
    leal (%r14,%r14,4), %ebp
    subl %ebp, %r11d
    orb $48, %r11b
    movb %r11b, -106(%rsp,%r10)
    movl %ebx, %r11d
    decq %r10
    jne .l111_37
    testl %eax, %eax
    je .l111_38
    xorl %r10d, %r10d
    jmp .l111_39
.l111_38:
    xorl %r11d, %r11d
.l111_40:
    cmpb $48, -105(%rsp,%r11)
    jne .l111_41
    leaq 1(%r11), %r10
    cmpq $8, %r11
    movq %r10, %r11
    jb .l111_40
    jmp .l111_42
.l111_41:
    movq %r11, %r10
.l111_42:
    cmpl $8, %r10d
    ja .l111_43
.l111_39:
    movslq %eax, %r11
    addq %rsi, %r11
    leaq (%rsp,%r10), %rbx
    addq $-105, %rbx
    movl $9, %r14d
    subq %r10, %r14
    xorl %r10d, %r10d
.l111_44:
    movb (%rbx,%r10), %bpl
    movb %bpl, (%r11,%r10)
    incq %r10
    cmpq %r10, %r14
    jne .l111_44
    addl %r10d, %eax
.l111_43:
    cmpq $1, %rdi
    jg .l111_36
    jmp .l111_45
.l111_29:
    xorl %r9d, %r9d
.l111_33:
    xorl %eax, %eax
.l111_45:
    addl %eax, %r9d
.l111_5:
    movl %r9d, (%r8)
    addq $5112, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

__lasm_float:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $11800, %rsp
    movq %r8, %r14
    movl %ecx, 12(%rsp)
    movl %edx, %ebx
    movl $.l112_0, %ecx
    cmpl $0, 20(%rsi)
    jne .l112_1
    movl $.l112_2, %ecx
    testb $2, 12(%rsp)
    jne .l112_1
    testb $4, 12(%rsp)
    movl $.l112_3, %eax
    movl $.l112_4, %ecx
    cmoveq %rax, %rcx
.l112_1:
    movl 24(%rsi), %eax
    testl %eax, %eax
    je .l112_5
    cmpl $1, %eax
    movl $.l112_6, %eax
    movl $.l112_7, %edx
    cmoveq %rax, %rdx
    movl $.l112_8, %eax
    movl $.l112_9, %r9d
    cmoveq %rax, %r9
    movl 12(%rsp), %esi
    testb $32, %sil
    cmovneq %rdx, %r9
    movq $3, (%rsp)
    movq %r14, %rdx
    xorl %r8d, %r8d
    callq __lasm_field
    jmp .l112_10
.l112_5:
    movq %rcx, 80(%rsp)
    movq %rdi, 16(%rsp)
    testq %r9, %r9
    movl $6, %r15d
    cmovnsq %r9, %r15
    leaq 96(%rsp), %r12
    leaq 28(%rsp), %rdx
    movq %rsi, %rdi
    movq %r12, %rsi
    callq __lasm_digits
    movl %eax, %r13d
    movb (%r12), %al
    cmpl $103, %ebx
    movq %r14, 48(%rsp)
    jne .l112_11
    cmpq $1, %r15
    adcq $0, %r15
    cmpl %r15d, %r13d
    jle .l112_12
    testl %r15d, %r15d
    js .l112_13
    movl %r15d, %edx
    movb 96(%rsp,%rdx), %dil
    xorl %ecx, %ecx
    cmpb $54, %dil
    setge %sil
    cmpb $53, %dil
    jne .l112_14
    testl %r15d, %r15d
    je .l112_15
    movzbl 95(%rsp,%rdx), %ecx
    andl $1, %ecx
    jmp .l112_16
.l112_11:
    movl 28(%rsp), %r10d
    cmpl $101, %ebx
    je .l112_17
    cmpb $48, %al
    jne .l112_17
    xorl %eax, %eax
    movq %rax, 32(%rsp)
    jmp .l112_18
.l112_17:
    leaq 1(%r15), %rcx
    movslq %r10d, %rdx
    addq %r15, %rdx
    cmpl $101, %ebx
    cmoveq %rcx, %rdx
    movslq %r13d, %rsi
    cmpq %rsi, %rdx
    cmovgeq %rsi, %rdx
    cmpl %edx, %r13d
    jle .l112_19
    testl %edx, %edx
    js .l112_20
    movl %edx, %edi
    movb 96(%rsp,%rdi), %r9b
    xorl %esi, %esi
    cmpb $54, %r9b
    setge %r8b
    cmpb $53, %r9b
    jne .l112_21
    testl %edx, %edx
    je .l112_22
    movzbl 95(%rsp,%rdi), %esi
    andl $1, %esi
    jmp .l112_23
.l112_19:
    movl %r13d, %edx
    jmp .l112_24
.l112_13:
    movb $48, 96(%rsp)
    xorl %r13d, %r13d
    jmp .l112_12
.l112_14:
    movb %sil, %cl
    jmp .l112_25
.l112_20:
    movb $48, 96(%rsp)
    xorl %edx, %edx
    jmp .l112_24
.l112_21:
    movb %r8b, %sil
    jmp .l112_26
.l112_15:
    xorl %ecx, %ecx
.l112_16:
    leal 1(%r15), %edx
    cmpl %r13d, %edx
    jge .l112_25
    testl %ecx, %ecx
    jne .l112_25
    movl %edx, %ecx
    addq %rsp, %rcx
    addq $96, %rcx
    leal 2(%r15), %edx
.l112_27:
    movb (%rcx), %sil
    cmpl %edx, %r13d
    jle .l112_28
    incq %rcx
    incl %edx
    cmpb $48, %sil
    je .l112_27
.l112_28:
    xorl %ecx, %ecx
    cmpb $48, %sil
    setne %cl
.l112_25:
    movl %r15d, %r13d
    testl %ecx, %ecx
    je .l112_12
    testl %r15d, %r15d
    je .l112_29
    movl %r15d, %ecx
    decq %rcx
.l112_30:
    movb 96(%rsp,%rcx), %dl
    cmpb $57, %dl
    jne .l112_31
    movb $48, 96(%rsp,%rcx)
    movq %rcx, %rdx
    decq %rdx
    testl %ecx, %ecx
    movq %rdx, %rcx
    jne .l112_30
    movb $49, 96(%rsp)
    testl %r15d, %r15d
    je .l112_32
    cmpl $2, %r15d
    movl $1, %ecx
    cmovgel %r15d, %ecx
    xorl %edx, %edx
.l112_33:
    movb $48, 97(%rsp,%rdx)
    incq %rdx
    cmpq %rdx, %rcx
    jne .l112_33
    jmp .l112_32
.l112_29:
    movb $49, 96(%rsp)
.l112_32:
    incl 28(%rsp)
    leal 1(%r15), %r13d
    jmp .l112_12
.l112_31:
    incb %dl
    movb %dl, 96(%rsp,%rcx)
    movl %r15d, %r13d
.l112_12:
    movslq %r13d, %r13
    cmpq %r13, %r15
    cmovll %r15d, %r13d
    testb $8, 12(%rsp)
    jne .l112_34
    cmpl $2, %r13d
    jl .l112_34
    movl %r13d, %r13d
.l112_35:
    cmpb $48, 95(%rsp,%r13)
    jne .l112_34
    decq %r13
    leaq 1(%r13), %rcx
    cmpq $2, %rcx
    ja .l112_35
    movl $1, %r13d
.l112_34:
    testb $8, 12(%rsp)
    movslq %r13d, %rcx
    cmovneq %r15, %rcx
    movslq 28(%rsp), %r10
    cmpq $-3, %r10
    jl .l112_36
    cmpq %r10, %r15
    jge .l112_37
.l112_36:
    decq %rcx
    movq %rcx, %r15
    jmp .l112_38
.l112_37:
    xorl %edx, %edx
    subq %r10, %rcx
    movl $0, %eax
    movq %rax, 32(%rsp)
    cmovleq %rdx, %rcx
    movq %rcx, %r15
    jmp .l112_18
.l112_22:
    xorl %esi, %esi
.l112_23:
    leal 1(%rdx), %edi
    cmpl %r13d, %edi
    jge .l112_26
    testl %esi, %esi
    jne .l112_26
    movl %edi, %esi
    addq %rsp, %rsi
    addq $96, %rsi
    leal 2(%rdx), %edi
.l112_39:
    movb (%rsi), %r8b
    cmpl %edi, %r13d
    jle .l112_40
    incq %rsi
    incl %edi
    cmpb $48, %r8b
    je .l112_39
.l112_40:
    xorl %esi, %esi
    cmpb $48, %r8b
    setne %sil
.l112_26:
    testl %esi, %esi
    je .l112_24
    testl %edx, %edx
    je .l112_41
    movl %edx, %esi
    decq %rsi
.l112_42:
    movb 96(%rsp,%rsi), %dil
    cmpb $57, %dil
    jne .l112_43
    movb $48, 96(%rsp,%rsi)
    movq %rsi, %rdi
    decq %rdi
    testl %esi, %esi
    movq %rdi, %rsi
    jne .l112_42
    movb $49, 96(%rsp)
    testl %edx, %edx
    je .l112_44
    cmpl $2, %edx
    movl $1, %esi
    cmovgel %edx, %esi
    xorl %edi, %edi
.l112_45:
    movb $48, 97(%rsp,%rdi)
    incq %rdi
    cmpq %rdi, %rsi
    jne .l112_45
    jmp .l112_44
.l112_41:
    movb $49, 96(%rsp)
.l112_44:
    incl %r10d
    incl %edx
    jmp .l112_24
.l112_43:
    incb %dil
    movb %dil, 96(%rsp,%rsi)
.l112_24:
    cmpl $101, %ebx
    jne .l112_46
    movslq %edx, %r13
    cmpq %r13, %rcx
    cmovll %ecx, %r13d
.l112_38:
    decl %r10d
    xorl %ecx, %ecx
    cmpb $48, %al
    cmovel %ecx, %r10d
    movl %r10d, %eax
    negl %eax
    cmovsl %r10d, %eax
    movl 12(%rsp), %edx
    andb $32, %dl
    xorb $101, %dl
    movb %dl, 58(%rsp)
    shrl $31, %r10d
    addb %r10b, %r10b
    addb $43, %r10b
    movb %r10b, 59(%rsp)
    movl $3435973837, %edx
.l112_47:
    movl %eax, %esi
    movq %rcx, %rdi
    movl %eax, %eax
    imulq %rdx, %rax
    shrq $35, %rax
    leal (%rax,%rax), %ecx
    leal (%rcx,%rcx,4), %ecx
    movl %esi, %r8d
    subl %ecx, %r8d
    orb $48, %r8b
    movb %r8b, 66(%rsp,%rdi)
    leaq 1(%rdi), %rcx
    testq %rdi, %rdi
    je .l112_47
    addl $-10, %esi
    cmpl $-19, %esi
    jb .l112_47
    movl $2, %eax
.l112_48:
    movb 65(%rsp,%rcx), %dl
    movb %dl, 58(%rsp,%rax)
    incq %rax
    decq %rcx
    jne .l112_48
    movl %eax, %eax
    movq %rax, 32(%rsp)
    movl $1, %r10d
.l112_18:
    testq %r15, %r15
    setne %al
    movl 12(%rsp), %ebx
    movl %ebx, %ebp
    andl $8, %ebp
    shrl $3, %ebp
    orb %al, %bpl
    cmpl $2, %r10d
    movl $1, %r12d
    movq %r10, 72(%rsp)
    cmovgel %r10d, %r12d
    movq 80(%rsp), %r14
    movq %r14, %rdi
    callq strlen
    movzbl %bpl, %edx
    movq %r15, 88(%rsp)
    movq 32(%rsp), %rcx
    addq %r15, %rcx
    addq %rcx, %rax
    addq %rdx, %rax
    addq %r12, %rax
    movq %rax, 40(%rsp)
    andl $17, %ebx
    jne .l112_49
    movq 48(%rsp), %rdx
    subq 40(%rsp), %rdx
    movq 16(%rsp), %rdi
    movl $32, %esi
    callq __lasm_repeat
.l112_49:
    movq %r14, %rdi
    callq strlen
    movq 16(%rsp), %rdi
    movq %r14, %rsi
    movq %rax, %rdx
    callq __lasm_put
    cmpl $16, %ebx
    jne .l112_50
    movq 48(%rsp), %rdx
    subq 40(%rsp), %rdx
    movq 16(%rsp), %rdi
    movl $48, %esi
    callq __lasm_repeat
.l112_50:
    movq 72(%rsp), %rbx
    testl %ebx, %ebx
    movq 32(%rsp), %r14
    jle .l112_51
    cmpl %ebx, %r13d
    movl %ebx, %eax
    cmovll %r13d, %eax
    movslq %eax, %r15
    leaq 96(%rsp), %rsi
    movq 16(%rsp), %r12
    movq %r12, %rdi
    movq %r15, %rdx
    callq __lasm_put
    movl %ebx, %edx
    subq %r15, %rdx
    movq %r12, %rdi
    movl $48, %esi
    callq __lasm_repeat
    jmp .l112_52
.l112_51:
    movl $.l112_53, %esi
    movl $1, %edx
    movq 16(%rsp), %r12
    movq %r12, %rdi
    callq __lasm_put
.l112_52:
    testb %bpl, %bpl
    je .l112_54
    movl $.l112_55, %esi
    movl $1, %edx
    movq %r12, %rdi
    callq __lasm_put
.l112_54:
    movl %ebx, %eax
    negl %eax
    movl %ebx, %ecx
    sarl $31, %ecx
    andl %eax, %ecx
    movslq %ecx, %r12
    movq 88(%rsp), %r15
    cmpq %r12, %r15
    cmovlq %r15, %r12
    movq 16(%rsp), %rdi
    movl $48, %esi
    movq %r12, %rdx
    callq __lasm_repeat
    xorl %ebp, %ebp
    testl %ebx, %ebx
    cmovlel %ebp, %ebx
    movslq %r13d, %rax
    subq %rbx, %rax
    cmpl %ebx, %r13d
    cmovgq %rax, %rbp
    subq %r12, %r15
    movq 16(%rsp), %r12
    cmpq %r15, %rbp
    cmovgeq %r15, %rbp
    leaq (%rsp,%rbx), %rsi
    addq $96, %rsi
    movq %r12, %rdi
    movq %rbp, %rdx
    callq __lasm_put
    subq %rbp, %r15
    movq %r12, %rdi
    movl $48, %esi
    movq %r15, %rdx
    callq __lasm_repeat
    leaq 58(%rsp), %rsi
    movq %r12, %rdi
    movq %r14, %rdx
    callq __lasm_put
    testb $1, 12(%rsp)
    je .l112_10
    movq 48(%rsp), %rdx
    subq 40(%rsp), %rdx
    movq %r12, %rdi
    movl $32, %esi
    callq __lasm_repeat
.l112_10:
    addq $11800, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l112_46:
    xorl %eax, %eax
    movq %rax, 32(%rsp)
    movl %edx, %r13d
    jmp .l112_18
    .section .rodata
.l112_0:
    .asciz "-"
.l112_2:
    .asciz "+"
.l112_3:
    .zero 1
.l112_4:
    .asciz " "
.l112_6:
    .asciz "INF"
.l112_7:
    .asciz "NAN"
.l112_8:
    .asciz "inf"
.l112_9:
    .asciz "nan"
.l112_53:
    .asciz "0"
.l112_55:
    .asciz "."
    .balign 4

__lasm_hexfloat:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $120, %rsp
    movl %edx, %r13d
    movq %rdi, %r14
    movl %edx, %eax
    andl $32, %eax
    movl $.l113_0, %edi
    movl $.l113_1, %edx
    cmoveq %rdi, %rdx
    movl $0, 12(%rsp)
    movl 20(%rsi), %r10d
    movl %r13d, %edi
    andl $6, %edi
    orl %r10d, %edi
    je .l113_2
    testb $2, %r13b
    movl $32, %edi
    movl $43, %r9d
    cmovel %edi, %r9d
    testl %r10d, %r10d
    movl $45, %edi
    cmovel %r9d, %edi
    movb %dil, 12(%rsp)
    movl $1, %edi
    jmp .l113_3
.l113_2:
    xorl %edi, %edi
.l113_3:
    movl %edi, %r10d
    leaq 12(%rsp), %rdi
    movb $48, (%r10,%rdi)
    movl %eax, %r9d
    xorb $120, %r9b
    movb %r9b, 1(%r10,%rdi)
    movl 8(%rsi), %edi
    testl %edi, %edi
    movq %rcx, 24(%rsp)
    jne .l113_4
    cmpl $-16445, 16(%rsi)
    jl .l113_4
    cmpl $0, 4(%rsi)
    js .l113_5
.l113_4:
    orl 12(%rsi), %edi
    movl $52, %ecx
    movl $112, %r9d
    cmovel %ecx, %r9d
.l113_6:
    movl %r9d, %ecx
    shrl $5, %ecx
    movl (%rsi,%rcx,4), %ebx
    movl %r9d, %ecx
    andb $28, %cl
    shrl %cl, %ebx
    movl %ebx, %r10d
    andl $15, %r10d
    xorl %ecx, %ecx
    xorl %r11d, %r11d
.l113_7:
    xorl %edi, %edi
    cmpl $0, (%rsi,%rcx,4)
    setne %dil
    orl %edi, %r11d
    incq %rcx
    cmpq $4, %rcx
    jne .l113_7
    movl %r9d, %edi
    shrl $2, %edi
    leal -4(%r9), %r15d
    xorl %r12d, %r12d
.l113_8:
    leal 31(%r15), %ecx
    testl %r15d, %r15d
    cmovnsl %r15d, %ecx
    sarl $5, %ecx
    movslq %ecx, %rcx
    movl (%rsi,%rcx,4), %ebp
    movl %r15d, %ecx
    andb $28, %cl
    shrl %cl, %ebp
    andb $15, %bpl
    movb %bpl, 48(%rsp,%r12)
    leaq 1(%r12), %rcx
    addl $-4, %r15d
    movq %rcx, %r12
    cmpq %rcx, %rdi
    jne .l113_8
    testq %r8, %r8
    js .l113_9
    cmpq %r8, %rdi
    jbe .l113_10
    testl %r8d, %r8d
    je .l113_11
    leal -1(%r8), %ecx
    movzbl 48(%rsp,%rcx), %ebx
.l113_11:
    andl $1, %ebx
    movb 48(%rsp,%r8), %r15b
    leal 1(%r8), %r12d
    xorl %ecx, %ecx
    cmpl %edi, %r12d
    jge .l113_12
    movq %r14, 16(%rsp)
    movl %r13d, %r14d
    movl %r12d, %r13d
    addq %rsp, %r13
    addq $48, %r13
.l113_13:
    movzbl (%r13), %ebp
    orl %ebp, %ecx
    incq %r13
    incl %r12d
    cmpl %r12d, %edi
    jg .l113_13
    testl %ecx, %ecx
    setne %cl
    movl %r14d, %r13d
    movq 16(%rsp), %r14
.l113_12:
    cmpb $8, %r15b
    ja .l113_14
    testl %ebx, %ebx
    setne %dil
    cmpb $8, %r15b
    jne .l113_15
    orb %dil, %cl
    je .l113_15
.l113_14:
    testl %r8d, %r8d
    je .l113_16
    movl %r8d, %ecx
.l113_17:
    movb 47(%rsp,%rcx), %dil
    cmpb $15, %dil
    jne .l113_18
    movb $0, 47(%rsp,%rcx)
    decq %rcx
    jne .l113_17
.l113_16:
    incl %r10d
    jmp .l113_15
.l113_9:
    movq %rdi, %rcx
.l113_19:
    subq $1, %rcx
    jb .l113_20
    cmpb $0, 47(%rsp,%rdi)
    movq %rcx, %rdi
    je .l113_19
    incl %ecx
    movl %ecx, %edi
    jmp .l113_10
.l113_20:
    xorl %edi, %edi
    jmp .l113_10
.l113_18:
    incb %dil
    movb %dil, 47(%rsp,%rcx)
.l113_15:
    movl %r8d, %edi
.l113_10:
    testl %r11d, %r11d
    je .l113_21
    addl 16(%rsi), %r9d
    jmp .l113_22
.l113_21:
    xorl %r9d, %r9d
.l113_22:
    leal 4(%r9), %ecx
    movl %r10d, %esi
    andl $15, %esi
    cmpl $16, %r10d
    cmovnel %r9d, %ecx
    movl $1, %ebx
    cmovel %ebx, %esi
    movb (%rdx,%rsi), %sil
    movb %sil, 80(%rsp)
    testq %r8, %r8
    jg .l113_23
    movl %r13d, %esi
    andl $8, %esi
    orl %edi, %esi
    je .l113_24
.l113_23:
    movb $46, 81(%rsp)
    movl $2, %ebx
.l113_24:
    testl %edi, %edi
    jle .l113_25
    movl %ebx, %ebx
    movl %edi, %r9d
    leaq (%rsp,%rbx), %r10
    addq $80, %r10
    xorl %esi, %esi
.l113_26:
    movzbl 48(%rsp,%rsi), %r11d
    movb (%rdx,%r11), %r11b
    movb %r11b, (%r10,%rsi)
    incq %rsi
    cmpq %rsi, %r9
    jne .l113_26
    addl %esi, %ebx
.l113_25:
    movl %ecx, %edx
    negl %edx
    cmovsl %ecx, %edx
    xorb $112, %al
    movb %al, 34(%rsp)
    shrl $31, %ecx
    addb %cl, %cl
    addb $43, %cl
    movb %cl, 35(%rsp)
    xorl %eax, %eax
    movl $3435973837, %ecx
.l113_27:
    movl %edx, %esi
    imulq %rcx, %rsi
    shrq $35, %rsi
    leal (%rsi,%rsi), %r9d
    leal (%r9,%r9,4), %r9d
    movl %edx, %r10d
    subl %r9d, %r10d
    orb $48, %r10b
    movb %r10b, 42(%rsp,%rax)
    incq %rax
    cmpl $9, %edx
    movl %esi, %edx
    ja .l113_27
    leal 2(%rax), %r15d
    cltq
    addq %rsp, %rax
    addq $41, %rax
    movl $2, %ecx
.l113_28:
    movb (%rax), %dl
    movb %dl, 34(%rsp,%rcx)
    incq %rcx
    decq %rax
    cmpq %rcx, %r15
    jne .l113_28
    movslq %edi, %rax
    xorl %r12d, %r12d
    subq %rax, %r8
    cmovgq %r8, %r12
    leaq 12(%rsp), %rdi
    callq strlen
    movl %ebx, %edx
    movq %r15, %rcx
    movq %rdx, 16(%rsp)
    addq %rdx, %rcx
    addq %rax, %rcx
    addq %r12, %rcx
    movq 24(%rsp), %rbx
    subq %rcx, %rbx
    movl %r13d, 24(%rsp)
    movl %r13d, %ebp
    andl $17, %ebp
    jne .l113_29
    movq %r14, %rdi
    movl $32, %esi
    movq %rbx, %rdx
    callq __lasm_repeat
.l113_29:
    leaq 12(%rsp), %r13
    movq %r13, %rdi
    callq strlen
    movq %r14, %rdi
    movq %r13, %rsi
    movq %rax, %rdx
    callq __lasm_put
    cmpl $16, %ebp
    jne .l113_30
    movq %r14, %rdi
    movl $48, %esi
    movq %rbx, %rdx
    callq __lasm_repeat
.l113_30:
    leaq 80(%rsp), %rsi
    movq %r14, %rdi
    movq 16(%rsp), %rdx
    callq __lasm_put
    movq %r14, %rdi
    movl $48, %esi
    movq %r12, %rdx
    callq __lasm_repeat
    leaq 34(%rsp), %rsi
    movq %r14, %rdi
    movq %r15, %rdx
    callq __lasm_put
    testb $1, 24(%rsp)
    je .l113_31
    movq %r14, %rdi
    movl $32, %esi
    movq %rbx, %rdx
    callq __lasm_repeat
.l113_31:
    addq $120, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l113_5:
    movl $60, %r9d
    jmp .l113_6
    .section .rodata
.l113_0:
    .asciz "0123456789abcdef"
.l113_1:
    .asciz "0123456789ABCDEF"
    .balign 4

__lasm_wide_text:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movq %r8, %r15
    movq %rdx, 16(%rsp)
    movl %esi, 8(%rsp)
    movq %rdi, %r14
    testq %rcx, %rcx
    je .l114_0
    movq %rcx, %r13
    xorl %ebp, %ebp
    xorl %ebx, %ebx
.l114_1:
    movl (%r15,%rbp,4), %esi
    testl %esi, %esi
    je .l114_2
    leaq 12(%rsp), %rdi
    xorl %edx, %edx
    callq wcrtomb
    testq %rax, %rax
    js .l114_3
    movq %rax, %r12
    cmpq $0, 40(%r14)
    movl $1, %eax
    cmovneq %rax, %r12
    addq %rbx, %r12
    testq %r13, %r13
    js .l114_4
    cmpq %r13, %r12
    jg .l114_2
.l114_4:
    incq %rbp
    movq %r12, %rbx
    testq %r13, %r13
    js .l114_1
    movq %r12, %rbx
    cmpq %r13, %r12
    jl .l114_1
    jmp .l114_5
.l114_0:
    xorl %r12d, %r12d
    xorl %ebp, %ebp
    jmp .l114_5
.l114_2:
    movq %rbx, %r12
.l114_5:
    testb $1, 8(%rsp)
    jne .l114_6
    movq 16(%rsp), %rdx
    subq %r12, %rdx
    movq %r14, %rdi
    movl $32, %esi
    callq __lasm_repeat
.l114_6:
    testq %rbp, %rbp
    je .l114_7
    xorl %r13d, %r13d
    leaq 12(%rsp), %rbx
.l114_8:
    movl (%r15,%r13,4), %esi
    movq %rbx, %rdi
    xorl %edx, %edx
    callq wcrtomb
    movq %r14, %rdi
    movq %rbx, %rsi
    movq %rax, %rdx
    callq __lasm_put
    incq %r13
    cmpq %r13, %rbp
    jne .l114_8
.l114_7:
    testb $1, 8(%rsp)
    je .l114_9
    movq 16(%rsp), %rdx
    subq %r12, %rdx
    movq %r14, %rdi
    movl $32, %esi
    callq __lasm_repeat
    jmp .l114_9
.l114_3:
    movl $1, 48(%r14)
.l114_9:
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

__lasm_print:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $184, %rsp
    movq %rdx, %r10
    movq %rsi, %r12
    movq %rdi, 24(%rsp)
    movabsq $71611063468032, %rbx
    movq %rdx, 136(%rsp)
.l115_0:
    leaq 2(%r12), %r15
    movl $1, %r13d
    subq %r12, %r13
    movq %r12, %r14
.l115_1:
    movzbl (%r14), %eax
    testl %eax, %eax
    je .l115_2
    cmpl $37, %eax
    je .l115_2
    incq %r14
    incq %r15
    decq %r13
    jmp .l115_1
.l115_2:
    movq %r14, %rdx
    subq %r12, %rdx
    movq 24(%rsp), %rdi
    movq %r12, %rsi
    callq __lasm_put
    cmpb $0, (%r14)
    je .l115_3
    xorl %ebp, %ebp
    movq 136(%rsp), %r10
.l115_4:
    movb -1(%r15), %al
    movzbl %al, %ecx
    cmpl $42, %ecx
    jle .l115_5
    cmpl $48, %ecx
    je .l115_6
    movl $1, %edx
    cmpl $45, %ecx
    je .l115_7
    cmpl $43, %ecx
    jne .l115_8
    movl $2, %edx
    jmp .l115_7
.l115_5:
    cmpl $32, %ecx
    je .l115_9
    cmpl $35, %ecx
    jne .l115_10
    movl $8, %edx
    jmp .l115_7
.l115_9:
    movl $4, %edx
    jmp .l115_7
.l115_6:
    movl $16, %edx
.l115_7:
    orl %edx, %ebp
    incq %r15
    jmp .l115_4
.l115_10:
    cmpl $42, %ecx
    jne .l115_8
    movl (%r10), %ecx
    cmpq $40, %rcx
    ja .l115_11
    movq %rcx, %rax
    addq 16(%r10), %rax
    addl $8, %ecx
    movl %ecx, (%r10)
    jmp .l115_12
.l115_8:
    decq %r15
    xorl %edx, %edx
    jmp .l115_13
.l115_11:
    movq 8(%r10), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%r10)
.l115_12:
    movl (%rax), %eax
    movl %eax, %edx
    negl %edx
    cmovsl %eax, %edx
    shrl $31, %eax
    orl %eax, %ebp
    movb (%r15), %al
.l115_13:
    movsbl %al, %ecx
    addl $-48, %ecx
    cmpl $9, %ecx
    ja .l115_14
.l115_15:
    leaq (%rdx,%rdx,4), %rcx
    movsbq %al, %rax
    leaq (%rax,%rcx,2), %rdx
    addq $-48, %rdx
    movsbl 1(%r15), %eax
    incq %r15
    movl %eax, %ecx
    addl $-48, %ecx
    cmpl $10, %ecx
    jb .l115_15
.l115_14:
    movq $-1, %r9
    cmpb $46, %al
    movq %rdx, 32(%rsp)
    jne .l115_16
    movb 1(%r15), %al
    cmpb $42, %al
    jne .l115_17
    movl (%r10), %ecx
    cmpq $40, %rcx
    ja .l115_18
    movq %rcx, %rax
    addq 16(%r10), %rax
    addl $8, %ecx
    movl %ecx, (%r10)
    jmp .l115_19
.l115_17:
    incq %r15
    xorl %r9d, %r9d
    jmp .l115_20
.l115_18:
    movq 8(%r10), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%r10)
.l115_19:
    movslq (%rax), %r9
    movb 2(%r15), %al
    addq $2, %r15
.l115_20:
    movsbl %al, %ecx
    addl $-48, %ecx
    cmpl $9, %ecx
    ja .l115_16
.l115_21:
    leaq (%r9,%r9,4), %rcx
    movsbq %al, %rax
    leaq (%rax,%rcx,2), %r9
    addq $-48, %r9
    movsbl 1(%r15), %eax
    incq %r15
    movl %eax, %ecx
    addl $-48, %ecx
    cmpl $10, %ecx
    jb .l115_21
.l115_16:
    leaq 1(%r15), %r12
    addq %r15, %r13
    xorl %edi, %edi
    movl $4, %ecx
.l115_22:
    movzbl %al, %esi
    leal -76(%rsi), %r8d
    cmpl $46, %r8d
    ja .l115_23
    movl $8, %edx
    btq %r8, %rbx
    jae .l115_24
.l115_25:
    xorl %ecx, %ecx
    cmpb $108, %al
    sete %cl
    orl %ecx, %edi
    movb (%r12), %al
    incq %r12
    incq %r13
    movl %edx, %ecx
    jmp .l115_22
.l115_24:
    testq %r8, %r8
    je .l115_26
    cmpq $28, %r8
    jne .l115_23
    movl %ecx, %edx
    shrl $31, %edx
    addl %ecx, %edx
    sarl %edx
    jmp .l115_25
.l115_26:
    movl $16, %edx
    jmp .l115_25
.l115_23:
    movb $0, 22(%rsp)
    movw $0, 20(%rsp)
    addl $-65, %esi
    cmpl $6, %esi
    ja .l115_27
    movl $113, %edx
    btl %esi, %edx
    jae .l115_27
    orl $32, %ebp
    addb $32, %al
.l115_27:
    movl %eax, %edx
    andb $-17, %dl
    movzbl %al, %r8d
    orb $32, %al
    cmpb $67, %dl
    movl $1, %edx
    cmovel %edx, %edi
    movzbl %al, %esi
    cmovnel %r8d, %esi
    movsbl %sil, %edx
    movzbl %dl, %r8d
    cmpl $104, %r8d
    jg .l115_28
    cmpl $98, %r8d
    jle .l115_29
    leal -101(%r8), %eax
    cmpl $3, %eax
    jb .l115_30
    cmpl $99, %r8d
    je .l115_31
    cmpl $100, %r8d
    je .l115_32
    jmp .l115_33
.l115_28:
    leal -105(%r8), %eax
    cmpl $15, %eax
    ja .l115_33
    movl $37057, %r11d
    btl %eax, %r11d
    jae .l115_34
.l115_32:
    cmpb $112, %sil
    jne .l115_35
    movl (%r10), %edi
    cmpq $40, %rdi
    ja .l115_36
    movq %rdi, %rax
    addq 16(%r10), %rax
    addl $8, %edi
    movl %edi, (%r10)
    jmp .l115_37
.l115_29:
    cmpl $96, %r8d
    jg .l115_38
    cmpl $37, %r8d
    je .l115_39
    cmpl $88, %r8d
    je .l115_32
    testl %r8d, %r8d
    jne .l115_33
    jmp .l115_3
.l115_35:
    movl (%r10), %eax
    cmpl $8, %ecx
    movl $3435973837, %r11d
    movabsq $-3689348814741910323, %r14
    jl .l115_40
    cmpl $40, %eax
    ja .l115_41
    movq %rax, %rdi
    addq 16(%r10), %rdi
    addl $8, %eax
    movl %eax, (%r10)
    jmp .l115_42
.l115_34:
    cmpl $5, %eax
    je .l115_43
    cmpl $10, %eax
    jne .l115_33
    movl (%r10), %ecx
    cmpq $40, %rcx
    ja .l115_44
    movq %rcx, %rax
    addq 16(%r10), %rax
    addl $8, %ecx
    movl %ecx, (%r10)
    jmp .l115_45
.l115_38:
    cmpl $97, %r8d
    je .l115_30
    cmpl $98, %r8d
    je .l115_32
.l115_33:
    movq 24(%rsp), %rdi
    movq %r14, %rsi
    movq %r13, %rdx
    callq __lasm_put
    jmp .l115_0
.l115_30:
    cmpl $16, %ecx
    jne .l115_46
    movq 8(%r10), %rax
    addq $15, %rax
    andq $-16, %rax
    leaq 16(%rax), %rcx
    movq %rcx, 8(%r10)
    fldt (%rax)
    fld %st(0)
    fstpt 112(%rsp)
    movl 120(%rsp), %eax
    movl %eax, %ecx
    movl $32767, %r8d
    andl %r8d, %ecx
    xorl %edi, %edi
    cmpl %r8d, %ecx
    jne .l115_47
    fstpt 144(%rsp)
    movq 144(%rsp), %r8
    movq %r8, %r10
    shrq $31, %r10
    andl $-2, %r10d
    xorl %edi, %edi
    orl %r8d, %r10d
    setne %dil
    incl %edi
    fldz
.l115_47:
    fstp %st(0)
    movl %edi, 72(%rsp)
    movq $0, 120(%rsp)
    cmpl $1, %ecx
    adcl $-16446, %ecx
    movl %ecx, 64(%rsp)
    shrl $15, %eax
    andl $1, %eax
    movl %eax, 68(%rsp)
    xorl %eax, %eax
.l115_48:
    movl 112(%rsp,%rax,4), %ecx
    movl %ecx, 48(%rsp,%rax,4)
    incq %rax
    cmpq $4, %rax
    jne .l115_48
    movl 72(%rsp), %ecx
    jmp .l115_49
.l115_36:
    movq 8(%r10), %rax
    leaq 8(%rax), %rdi
    movq %rdi, 8(%r10)
.l115_37:
    movq (%rax), %rax
    testq %rax, %rax
    je .l115_50
    orl $8, %ebp
    cmpl $2, %ecx
    movl $255, %edi
    movl $65535, %r8d
    cmoveq %r8, %rdi
    cmpl $4, %ecx
    movq $-1, %rcx
    cmovgeq %rcx, %rdi
    andq %rax, %rdi
    movl $3435973837, %r11d
    movabsq $-3689348814741910323, %r14
    jmp .l115_51
.l115_40:
    cmpl $40, %eax
    ja .l115_52
    movq %rax, %rdi
    addq 16(%r10), %rdi
    addl $8, %eax
    movl %eax, (%r10)
    jmp .l115_53
.l115_46:
    movl 4(%r10), %ecx
    cmpq $160, %rcx
    ja .l115_54
    movq %rcx, %rax
    addq 16(%r10), %rax
    addl $16, %ecx
    movl %ecx, 4(%r10)
    jmp .l115_55
.l115_50:
    movq $5, (%rsp)
    movl $.l115_56, %ecx
    movl $.l115_57, %r9d
    movq 24(%rsp), %rdi
    movl %ebp, %esi
    movq 32(%rsp), %rdx
    xorl %r8d, %r8d
    callq __lasm_field
    jmp .l115_0
.l115_41:
    movq 8(%r10), %rdi
    leaq 8(%rdi), %rax
    movq %rax, 8(%r10)
.l115_42:
    movq (%rdi), %rax
    jmp .l115_58
.l115_52:
    movq 8(%r10), %rdi
    leaq 8(%rdi), %rax
    movq %rax, 8(%r10)
.l115_53:
    movl (%rdi), %eax
.l115_58:
    cmpb $105, %sil
    je .l115_59
    cmpl $100, %r8d
    jne .l115_60
.l115_59:
    cmpl $7, %ecx
    jg .l115_61
    cmpl $4, %ecx
    je .l115_62
    cmpl $2, %ecx
    movswl %ax, %ecx
    movsbl %al, %eax
    cmovel %ecx, %eax
.l115_62:
    cltq
.l115_61:
    movq %rax, %rdi
    negq %rdi
    cmovsq %rax, %rdi
    testq %rax, %rax
    js .l115_63
    movl %ebp, %ecx
    andl $6, %ecx
    je .l115_51
.l115_63:
    testb $2, %bpl
    movl $43, %ecx
    movl $32, %r8d
    cmovel %r8d, %ecx
    testq %rax, %rax
    movl $45, %eax
    cmovsl %eax, %ecx
    movb %cl, 20(%rsp)
    jmp .l115_51
.l115_60:
    cmpl $2, %ecx
    movl $255, %edi
    movl $65535, %r10d
    cmoveq %r10, %rdi
    cmpl $4, %ecx
    movq $-1, %rcx
    cmovgeq %rcx, %rdi
    andq %rdi, %rax
    cmpb $98, %sil
    je .l115_64
    cmpl $111, %r8d
    jne .l115_65
    movl $3, %ecx
    movb $1, %r10b
    jmp .l115_66
.l115_31:
    testl %edi, %edi
    je .l115_67
    movl (%r10), %ecx
    cmpq $40, %rcx
    movq 32(%rsp), %rdx
    ja .l115_68
    movq %rcx, %rax
    addq 16(%r10), %rax
    addl $8, %ecx
    movl %ecx, (%r10)
    jmp .l115_69
.l115_39:
    movl $.l115_70, %esi
    movl $1, %edx
    movq 24(%rsp), %rdi
    callq __lasm_put
    jmp .l115_0
.l115_43:
    movl (%r10), %edx
    cmpq $40, %rdx
    ja .l115_71
    movq %rdx, %rax
    addq 16(%r10), %rax
    addl $8, %edx
    movl %edx, (%r10)
    jmp .l115_72
.l115_54:
    movq 8(%r10), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%r10)
.l115_55:
    movq (%rax), %rdi
    movq %rdi, %rax
    shrq $52, %rax
    movl $2047, %r11d
    andl %r11d, %eax
    movq %rdi, %r8
    movabsq $4503599627370495, %r10
    andq %r10, %r8
    movq %rdi, %rcx
    shrq $63, %rcx
    movl %ecx, 68(%rsp)
    cmpq $1, %r8
    movl $2, %ecx
    sbbl $0, %ecx
    cmpl %r11d, %eax
    movl $0, %r11d
    cmovnel %r11d, %ecx
    movl %ecx, 72(%rsp)
    incq %r10
    testl %eax, %eax
    cmoveq %r11, %r10
    orq %r8, %r10
    movl %edi, 48(%rsp)
    shrq $32, %r10
    movl %r10d, 52(%rsp)
    movq %r11, 56(%rsp)
    cmpl $1, %eax
    adcl $-1075, %eax
    movl %eax, 64(%rsp)
.l115_49:
    cmpb $97, %sil
    jne .l115_73
    testl %ecx, %ecx
    jne .l115_73
    movq 24(%rsp), %rdi
    leaq 48(%rsp), %rsi
    movl %ebp, %edx
    movq 32(%rsp), %rcx
    movq %r9, %r8
    callq __lasm_hexfloat
    jmp .l115_0
.l115_73:
    movq 24(%rsp), %rdi
    leaq 48(%rsp), %rsi
    movl %ebp, %ecx
    movq 32(%rsp), %r8
    callq __lasm_float
    jmp .l115_0
.l115_71:
    movq 8(%r10), %rax
    leaq 8(%rax), %rdx
    movq %rdx, 8(%r10)
.l115_72:
    movq (%rax), %rax
    movq 24(%rsp), %rdx
    movq 24(%rdx), %rdx
    cmpl $2, %ecx
    je .l115_74
    cmpl $4, %ecx
    je .l115_75
    cmpl $8, %ecx
    jne .l115_76
    movq %rdx, (%rax)
    jmp .l115_0
.l115_44:
    movq 8(%r10), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%r10)
.l115_45:
    movq 32(%rsp), %rdx
    movq (%rax), %r8
    testl %edi, %edi
    je .l115_77
    testq %r8, %r8
    je .l115_77
    movq 24(%rsp), %rdi
    movl %ebp, %esi
    movq %r9, %rcx
    callq __lasm_wide_text
    jmp .l115_0
.l115_77:
    movq %rdx, %r15
    cmpq $6, %r9
    movl $.l115_56, %r14d
    movl $.l115_78, %eax
    cmovaeq %rax, %r14
    testq %r8, %r8
    cmovneq %r8, %r14
    testq %r9, %r9
    js .l115_79
    movq 24(%rsp), %rax
    cmpq $0, 40(%rax)
    je .l115_80
    movb (%r14), %cl
    xorl %eax, %eax
    testb %cl, %cl
    je .l115_81
    movq %r15, %rdx
.l115_82:
    andb $-64, %cl
    cmpb $-128, %cl
    je .l115_83
    subq $1, %r9
    jb .l115_84
.l115_83:
    movb 1(%r14,%rax), %cl
    incq %rax
    testb %cl, %cl
    jne .l115_82
    jmp .l115_84
.l115_64:
    movl $1, %ecx
    xorl %r10d, %r10d
    jmp .l115_66
.l115_65:
    movq %rax, %rdi
.l115_51:
    cmpb $112, %sil
    sete %al
    movl %esi, %ecx
    andb $-33, %cl
    cmpb $88, %cl
    sete %cl
    orb %al, %cl
    movzbl %cl, %ecx
    shll $2, %ecx
    xorl %r10d, %r10d
    movq %rdi, %rax
.l115_66:
    testq %rax, %rax
    je .l115_85
    movl %ebp, %edi
    andl $8, %edi
    je .l115_85
    testl %ecx, %ecx
    je .l115_86
    cmpl $4, %ecx
    je .l115_87
    cmpl $1, %ecx
    jne .l115_88
.l115_87:
    cmpb $112, %sil
    movb $48, 20(%rsp)
    movl $120, %edi
    cmovel %edi, %edx
    movb %dl, 21(%rsp)
    cmpb $88, %sil
    movl $.l115_89, %edx
    movl $.l115_90, %esi
    cmoveq %rsi, %rdx
    jmp .l115_91
.l115_85:
    testl %ecx, %ecx
    je .l115_86
.l115_88:
    cmpb $88, %sil
    movl $.l115_89, %edx
    movl $.l115_90, %esi
    cmoveq %rsi, %rdx
    testq %rax, %rax
    je .l115_92
.l115_91:
    movl $-1, %esi
    shll %cl, %esi
    notl %esi
    movl %ecx, %ecx
    movl $63, %r15d
.l115_93:
    movl %eax, %edi
    andl %esi, %edi
    shrq %cl, %rax
    movb (%rdx,%rdi), %dil
    movb %dil, 48(%rsp,%r15)
    decq %r15
    testq %rax, %rax
    jne .l115_93
    incl %r15d
    jmp .l115_94
.l115_86:
    movq %rax, %rcx
    shrq $32, %rcx
    movl $64, %r15d
    je .l115_95
    movl $63, %r15d
.l115_96:
    movq %rax, %rcx
    mulq %r14
    movq %rdx, %rax
    shrq $3, %rax
    leal (%rax,%rax), %edx
    leal (%rdx,%rdx,4), %edx
    movl %ecx, %esi
    subl %edx, %esi
    orb $48, %sil
    movb %sil, 48(%rsp,%r15)
    shrq $33, %rcx
    decq %r15
    cmpl $4, %ecx
    ja .l115_96
    incl %r15d
.l115_95:
    testl %eax, %eax
    je .l115_94
    movslq %r15d, %rcx
    leaq 47(%rsp), %rdx
    addq %rdx, %rcx
.l115_97:
    movl %eax, %edx
    imulq %r11, %rdx
    shrq $35, %rdx
    leal (%rdx,%rdx), %esi
    leal (%rsi,%rsi,4), %esi
    movl %eax, %edi
    subl %esi, %edi
    orb $48, %dil
    movb %dil, (%rcx)
    decl %r15d
    decq %rcx
    cmpl $10, %eax
    movl %edx, %eax
    jae .l115_97
    jmp .l115_94
.l115_92:
    movl $64, %r15d
.l115_94:
    testq %r9, %r9
    movq %r9, %r14
    movl $1, %eax
    cmovsq %rax, %r14
    movl $64, %eax
    subl %r15d, %eax
    movslq %eax, %r13
    subq %r13, %r14
    testq %r9, %r9
    jns .l115_98
    movl %ebp, %eax
    andl $17, %eax
    cmpl $16, %eax
    leaq 20(%rsp), %rcx
    jne .l115_99
    movq %rcx, %rdi
    movl %r10d, 44(%rsp)
    callq strlen
    movl 44(%rsp), %r10d
    addq %r13, %rax
    movq 32(%rsp), %rdx
    movq %rdx, %rcx
    subq %rax, %rcx
    cmpq %r14, %rcx
    cmovgq %rcx, %r14
    leaq 20(%rsp), %rcx
    jmp .l115_100
.l115_98:
    leaq 20(%rsp), %rcx
.l115_99:
    movq 32(%rsp), %rdx
.l115_100:
    cmpq $2, %r14
    movl $1, %r8d
    cmovgeq %r14, %r8
    testb $8, %bpl
    cmoveq %r14, %r8
    testb %r10b, %r10b
    cmoveq %r14, %r8
    testq %r8, %r8
    movl $0, %eax
    cmovleq %rax, %r8
    movslq %r15d, %rax
    leaq 48(%rsp,%rax), %r9
    movq %r13, (%rsp)
    movq 24(%rsp), %rdi
    movl %ebp, %esi
    callq __lasm_field
    jmp .l115_0
.l115_67:
    movl (%r10), %ecx
    cmpq $40, %rcx
    movq 32(%rsp), %rdx
    ja .l115_101
    movq %rcx, %rax
    addq 16(%r10), %rax
    addl $8, %ecx
    movl %ecx, (%r10)
    jmp .l115_102
.l115_68:
    movq 8(%r10), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%r10)
.l115_69:
    movl (%rax), %eax
    movl %eax, 48(%rsp)
    movl $0, 52(%rsp)
    testl %eax, %eax
    je .l115_103
    movq 24(%rsp), %rdi
    movl %ebp, %esi
    movq $-1, %rcx
    leaq 48(%rsp), %r8
    callq __lasm_wide_text
    jmp .l115_0
.l115_75:
    movl %edx, (%rax)
    jmp .l115_0
.l115_74:
    movw %dx, (%rax)
    jmp .l115_0
.l115_76:
    movb %dl, (%rax)
    jmp .l115_0
.l115_103:
    movb $0, 160(%rsp)
    jmp .l115_104
.l115_101:
    movq 8(%r10), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%r10)
.l115_102:
    movb (%rax), %al
    movb %al, 160(%rsp)
.l115_104:
    movq $1, (%rsp)
    movl $.l115_56, %ecx
    movq 24(%rsp), %rdi
    movl %ebp, %esi
    xorl %r8d, %r8d
    leaq 160(%rsp), %r9
    callq __lasm_field
    jmp .l115_0
.l115_79:
    movq %r14, %rdi
    callq strlen
    jmp .l115_81
.l115_80:
    movq %r14, %rdi
    movq %r9, %rsi
    callq strnlen
.l115_81:
    movq %r15, %rdx
.l115_84:
    movq %rax, (%rsp)
    movl $.l115_56, %ecx
    movq 24(%rsp), %rdi
    movl %ebp, %esi
    xorl %r8d, %r8d
    movq %r14, %r9
    callq __lasm_field
    jmp .l115_0
.l115_3:
    addq $184, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
.l115_56:
    .zero 1
.l115_57:
    .asciz "(nil)"
.l115_70:
    .asciz "%"
.l115_78:
    .asciz "(null)"
.l115_89:
    .asciz "0123456789abcdef"
.l115_90:
    .asciz "0123456789ABCDEF"
    .balign 4

vfprintf:
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $336, %rsp
    movq %rdi, %r14
    leaq 24(%rsp), %r15
    movq %rdi, (%r15)
    xorl %ebx, %ebx
    movq %rbx, 8(%r15)
    xorps %xmm0, %xmm0
    movups %xmm0, 24(%r15)
    movq %rbx, 40(%r15)
    movl $0, 48(%r15)
    movq 16(%rdx), %rcx
    movq %rsp, %rax
    movq %rcx, 16(%rax)
    movups (%rdx), %xmm0
    movaps %xmm0, (%rax)
    movq %r15, %rdi
    movq %rax, %rdx
    callq __lasm_print
    movq 32(%r15), %r8
    testq %r8, %r8
    je .l116_0
    leaq 76(%rsp), %r9
    xorl %r10d, %r10d
.l116_1:
    leaq (%r9,%r10), %rsi
    movq %r8, %rdx
    subq %r10, %rdx
    movl $1, %eax
    movq %r14, %rdi
    syscall
    testq %rax, %rax
    jle .l116_2
    addq %rax, %r10
    cmpq %r8, %r10
    jb .l116_1
    jmp .l116_0
.l116_2:
    cmpq $63, %r14
    ja .l116_0
    movl $1, %eax
    movl %r14d, %ecx
    shlq %cl, %rax
    orq %rax, __lasm_unwritten(%rip)
.l116_0:
    cmpl 72(%rsp), %ebx
    sbbl %ebx, %ebx
    orl 48(%rsp), %ebx
    movl %ebx, %eax
    addq $336, %rsp
    popq %rbx
    popq %r14
    popq %r15
    retq

vsnprintf:
    pushq %r14
    pushq %rbx
    subq $360, %rsp
    testq %rsi, %rsi
    leaq 15(%rsp), %rax
    cmovneq %rdi, %rax
    leaq 48(%rsp), %rbx
    movq %rax, 8(%rbx)
    xorl %r14d, %r14d
    subq $1, %rsi
    cmovbq %r14, %rsi
    movq %rsi, 16(%rbx)
    xorps %xmm0, %xmm0
    movups %xmm0, 24(%rbx)
    movq %r14, 40(%rbx)
    movl %r14d, 48(%rbx)
    movq 16(%rcx), %rsi
    leaq 16(%rsp), %rax
    movq %rsi, 16(%rax)
    movups (%rcx), %xmm0
    movaps %xmm0, (%rax)
    movq %rbx, %rdi
    movq %rdx, %rsi
    movq %rax, %rdx
    callq __lasm_print
    movq 8(%rbx), %rax
    movb $0, (%rax)
    cmpl 48(%rbx), %r14d
    sbbl %r14d, %r14d
    orl 24(%rbx), %r14d
    movl %r14d, %eax
    addq $360, %rsp
    popq %rbx
    popq %r14
    retq

vsprintf:
    movq %rdx, %rcx
    movq %rsi, %rdx
    movl $2147483647, %esi
    jmp vsnprintf

vprintf:
    movq %rsi, %rdx
    movq %rdi, %rsi
    movl $1, %edi
    jmp vfprintf

printf:
    subq $216, %rsp
    movq %rdi, %r10
    leaq 32(%rsp), %rdi
    movq %rsi, 8(%rdi)
    movq %rdx, 16(%rdi)
    movq %rcx, 24(%rdi)
    movq %r8, 32(%rdi)
    movq %r9, 40(%rdi)
    testb %al, %al
    je .l120_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l120_0:
    movq %rsp, %rdx
    movq %rdi, 16(%rdx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rdx)
    movabsq $206158430216, %rax
    movq %rax, (%rdx)
    movl $1, %edi
    movq %r10, %rsi
    callq vfprintf
    addq $216, %rsp
    retq

fprintf:
    subq $216, %rsp
    leaq 32(%rsp), %r10
    movq %rdx, 16(%r10)
    movq %rcx, 24(%r10)
    movq %r8, 32(%r10)
    movq %r9, 40(%r10)
    testb %al, %al
    je .l121_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l121_0:
    movq %rsp, %rdx
    movq %r10, 16(%rdx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rdx)
    movabsq $206158430224, %rax
    movq %rax, (%rdx)
    callq vfprintf
    addq $216, %rsp
    retq

sprintf:
    subq $216, %rsp
    movq %rsi, %r10
    leaq 32(%rsp), %rsi
    movq %rdx, 16(%rsi)
    movq %rcx, 24(%rsi)
    movq %r8, 32(%rsi)
    movq %r9, 40(%rsi)
    testb %al, %al
    je .l122_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l122_0:
    movq %rsp, %rcx
    movq %rsi, 16(%rcx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rcx)
    movabsq $206158430224, %rax
    movq %rax, (%rcx)
    movl $2147483647, %esi
    movq %r10, %rdx
    callq vsnprintf
    addq $216, %rsp
    retq

snprintf:
    subq $216, %rsp
    leaq 32(%rsp), %r10
    movq %rcx, 24(%r10)
    movq %r8, 32(%r10)
    movq %r9, 40(%r10)
    testb %al, %al
    je .l123_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l123_0:
    movq %rsp, %rcx
    movq %r10, 16(%rcx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rcx)
    movabsq $206158430232, %rax
    movq %rax, (%rcx)
    callq vsnprintf
    addq $216, %rsp
    retq

__printf_chk:
    subq $216, %rsp
    leaq 32(%rsp), %rdi
    movq %rdx, 16(%rdi)
    movq %rcx, 24(%rdi)
    movq %r8, 32(%rdi)
    movq %r9, 40(%rdi)
    testb %al, %al
    je .l124_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l124_0:
    movq %rsp, %rdx
    movq %rdi, 16(%rdx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rdx)
    movabsq $206158430224, %rax
    movq %rax, (%rdx)
    movl $1, %edi
    callq vfprintf
    addq $216, %rsp
    retq

__fprintf_chk:
    subq $216, %rsp
    leaq 32(%rsp), %rsi
    movq %rcx, 24(%rsi)
    movq %r8, 32(%rsi)
    movq %r9, 40(%rsi)
    testb %al, %al
    je .l125_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l125_0:
    movq %rsp, %rax
    movq %rsi, 16(%rax)
    leaq 224(%rsp), %rcx
    movq %rcx, 8(%rax)
    movabsq $206158430232, %rcx
    movq %rcx, (%rax)
    movq %rdx, %rsi
    movq %rax, %rdx
    callq vfprintf
    addq $216, %rsp
    retq

__vsnprintf_chk:
    cmpq %rsi, %rcx
    jb .l126_0
    movq %r8, %rdx
    movq %r9, %rcx
    jmp vsnprintf
.l126_0:
    pushq %rax
    callq __chk_fail

__vsprintf_chk:
    pushq %rbx
    movq %rdx, %rbx
    movl $2147483647, %esi
    cmpq %rsi, %rdx
    cmovbq %rdx, %rsi
    movq %rcx, %rdx
    movq %r8, %rcx
    callq vsnprintf
    movslq %eax, %rcx
    cmpq %rbx, %rcx
    jae .l127_0
    popq %rbx
    retq
.l127_0:
    callq __chk_fail

__vprintf_chk:
    movl $1, %edi
    jmp vfprintf

__vfprintf_chk:
    movq %rdx, %rsi
    movq %rcx, %rdx
    jmp vfprintf

__snprintf_chk:
    subq $216, %rsp
    leaq 32(%rsp), %rdx
    movq %r9, 40(%rdx)
    testb %al, %al
    je .l130_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l130_0:
    movq %rdx, 16(%rsp)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rsp)
    movabsq $206158430248, %rax
    movq %rax, (%rsp)
    cmpq %rsi, %rcx
    jb .l130_1
    movq %rsp, %rcx
    movq %r8, %rdx
    callq vsnprintf
    addq $216, %rsp
    retq
.l130_1:
    callq __chk_fail

__sprintf_chk:
    pushq %rbx
    subq $208, %rsp
    movq %rdx, %rbx
    leaq 32(%rsp), %rdx
    movq %r8, 32(%rdx)
    movq %r9, 40(%rdx)
    testb %al, %al
    je .l131_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l131_0:
    movq %rsp, %rax
    movq %rdx, 16(%rax)
    leaq 224(%rsp), %rdx
    movq %rdx, 8(%rax)
    movabsq $206158430240, %rdx
    movq %rdx, (%rax)
    movl $2147483647, %esi
    cmpq %rsi, %rbx
    cmovbq %rbx, %rsi
    movq %rcx, %rdx
    movq %rax, %rcx
    callq vsnprintf
    movslq %eax, %rcx
    cmpq %rbx, %rcx
    jae .l131_1
    addq $208, %rsp
    popq %rbx
    retq
.l131_1:
    callq __chk_fail

__lasm_wide_file:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    pushq %rax
    movq %rdx, %r14
    movq %rsi, %r15
    movq %rdi, %rbx
    movq 24(%rdi), %r12
    movq $0, 40(%rdi)
    callq __lasm_put
    movq $__lasm_wide_file, 40(%rbx)
    testq %r14, %r14
    je .l132_0
    xorl %eax, %eax
.l132_1:
    movb (%r15,%rax), %cl
    andb $-64, %cl
    xorl %edx, %edx
    cmpb $-128, %cl
    setne %dl
    addq %rdx, %r12
    incq %rax
    cmpq %rax, %r14
    jne .l132_1
.l132_0:
    movq %r12, 24(%rbx)
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq

__lasm_wide_memory:
    testq %rdx, %rdx
    je .l133_0
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    pushq %rax
    movq %rdx, %rbx
    movq %rsi, %r14
    movq %rdi, %r15
    xorl %r13d, %r13d
    leaq 4(%rsp), %r12
    movl $1, %ebp
.l133_1:
    movl $0, 4(%rsp)
    leaq (%r14,%r13), %rsi
    movq %rbx, %rdx
    subq %r13, %rdx
    movq %r12, %rdi
    xorl %ecx, %ecx
    callq mbrtowc
    cmpq $2, %rax
    cmovlq %rbp, %rax
    movq 16(%r15), %rcx
    testq %rcx, %rcx
    je .l133_2
    movl 4(%rsp), %edx
    movq 8(%r15), %rsi
    movl %edx, (%rsi)
    addq $4, %rsi
    movq %rsi, 8(%r15)
    decq %rcx
    movq %rcx, 16(%r15)
.l133_2:
    addq %rax, %r13
    incq 24(%r15)
    cmpq %rbx, %r13
    jb .l133_1
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
.l133_0:
    retq

__lasm_print_wide:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movq %rdx, %r15
    movq %rdi, %r14
    movq %rsi, -48(%rbp)
    leaq -56(%rbp), %rax
    movq %rsi, (%rax)
    xorl %ebx, %ebx
    xorl %edi, %edi
    movq %rax, %rsi
    movq $-1, %rdx
    xorl %ecx, %ecx
    xorl %r8d, %r8d
    callq wcsnrtombs
    testq %rax, %rax
    js .l134_0
    movq %rsp, %r13
    leaq 1(%rax), %rcx
    movq %rsp, %r12
    addq $16, %rax
    andq $-16, %rax
    subq %rax, %r12
    movq %r12, %rsp
    leaq -48(%rbp), %rsi
    movq %r12, %rdi
    movq $-1, %rdx
    xorl %r8d, %r8d
    callq wcsnrtombs
    movl %ebx, 48(%r14)
    xorps %xmm0, %xmm0
    movups %xmm0, 24(%r14)
    movq %r14, %rdi
    movq %r12, %rsi
    movq %r15, %rdx
    callq __lasm_print
    cmpl 48(%r14), %ebx
    sbbl %ebx, %ebx
    movq %r13, %rsp
    jmp .l134_1
.l134_0:
    movl $-1, %ebx
.l134_1:
    movl %ebx, %eax
    leaq -40(%rbp), %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

vfwprintf:
    pushq %rbx
    subq $336, %rsp
    movq %rdi, %rbx
    leaq 24(%rsp), %rdi
    movq %rbx, (%rdi)
    movq $0, 8(%rdi)
    movq $__lasm_wide_file, 40(%rdi)
    movq 16(%rdx), %rcx
    movq %rsp, %rax
    movq %rcx, 16(%rax)
    movups (%rdx), %xmm0
    movaps %xmm0, (%rax)
    movq %rax, %rdx
    callq __lasm_print_wide
    movl %eax, %ecx
    movl $-1, %eax
    testl %ecx, %ecx
    jne .l135_0
    movq 56(%rsp), %r8
    testq %r8, %r8
    je .l135_1
    leaq 76(%rsp), %r9
    xorl %r10d, %r10d
.l135_2:
    leaq (%r9,%r10), %rsi
    movq %r8, %rdx
    subq %r10, %rdx
    movl $1, %eax
    movq %rbx, %rdi
    syscall
    testq %rax, %rax
    jle .l135_3
    addq %rax, %r10
    cmpq %r8, %r10
    jb .l135_2
    jmp .l135_1
.l135_3:
    cmpq $63, %rbx
    ja .l135_1
    movl $1, %eax
    movl %ebx, %ecx
    shlq %cl, %rax
    orq %rax, __lasm_unwritten(%rip)
.l135_1:
    movl 48(%rsp), %eax
.l135_0:
    addq $336, %rsp
    popq %rbx
    retq

vswprintf:
    testq %rsi, %rsi
    je .l136_0
    pushq %r14
    pushq %rbx
    subq $344, %rsp
    movq %rsi, %rbx
    leaq 32(%rsp), %r14
    movq %rdi, 8(%r14)
    leaq -1(%rsi), %rax
    movq %rax, 16(%r14)
    movq $__lasm_wide_memory, 40(%r14)
    movq 16(%rcx), %rsi
    movq %rsp, %rax
    movq %rsi, 16(%rax)
    movups (%rcx), %xmm0
    movaps %xmm0, (%rax)
    movq %r14, %rdi
    movq %rdx, %rsi
    movq %rax, %rdx
    callq __lasm_print_wide
    movq 8(%r14), %rcx
    movl $0, (%rcx)
    movq 24(%r14), %rcx
    xorl %edx, %edx
    negl %eax
    sbbl %edx, %edx
    cmpq %rbx, %rcx
    movl $-1, %eax
    cmovbl %ecx, %eax
    orl %edx, %eax
    addq $344, %rsp
    popq %rbx
    popq %r14
    retq
.l136_0:
    movl $-1, %eax
    retq

vwprintf:
    movq %rsi, %rdx
    movq %rdi, %rsi
    movl $1, %edi
    jmp vfwprintf

wprintf:
    subq $216, %rsp
    movq %rdi, %r10
    leaq 32(%rsp), %rdi
    movq %rsi, 8(%rdi)
    movq %rdx, 16(%rdi)
    movq %rcx, 24(%rdi)
    movq %r8, 32(%rdi)
    movq %r9, 40(%rdi)
    testb %al, %al
    je .l138_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l138_0:
    movq %rsp, %rdx
    movq %rdi, 16(%rdx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rdx)
    movabsq $206158430216, %rax
    movq %rax, (%rdx)
    movl $1, %edi
    movq %r10, %rsi
    callq vfwprintf
    addq $216, %rsp
    retq

fwprintf:
    subq $216, %rsp
    leaq 32(%rsp), %r10
    movq %rdx, 16(%r10)
    movq %rcx, 24(%r10)
    movq %r8, 32(%r10)
    movq %r9, 40(%r10)
    testb %al, %al
    je .l139_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l139_0:
    movq %rsp, %rdx
    movq %r10, 16(%rdx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rdx)
    movabsq $206158430224, %rax
    movq %rax, (%rdx)
    callq vfwprintf
    addq $216, %rsp
    retq

swprintf:
    subq $216, %rsp
    leaq 32(%rsp), %r10
    movq %rcx, 24(%r10)
    movq %r8, 32(%r10)
    movq %r9, 40(%r10)
    testb %al, %al
    je .l140_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l140_0:
    movq %rsp, %rcx
    movq %r10, 16(%rcx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rcx)
    movabsq $206158430232, %rax
    movq %rax, (%rcx)
    callq vswprintf
    addq $216, %rsp
    retq

__wprintf_chk:
    subq $216, %rsp
    leaq 32(%rsp), %rdi
    movq %rdx, 16(%rdi)
    movq %rcx, 24(%rdi)
    movq %r8, 32(%rdi)
    movq %r9, 40(%rdi)
    testb %al, %al
    je .l141_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l141_0:
    movq %rsp, %rdx
    movq %rdi, 16(%rdx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rdx)
    movabsq $206158430224, %rax
    movq %rax, (%rdx)
    movl $1, %edi
    callq vfwprintf
    addq $216, %rsp
    retq

__fwprintf_chk:
    subq $216, %rsp
    leaq 32(%rsp), %rsi
    movq %rcx, 24(%rsi)
    movq %r8, 32(%rsi)
    movq %r9, 40(%rsi)
    testb %al, %al
    je .l142_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l142_0:
    movq %rsp, %rax
    movq %rsi, 16(%rax)
    leaq 224(%rsp), %rcx
    movq %rcx, 8(%rax)
    movabsq $206158430232, %rcx
    movq %rcx, (%rax)
    movq %rdx, %rsi
    movq %rax, %rdx
    callq vfwprintf
    addq $216, %rsp
    retq

__swprintf_chk:
    subq $216, %rsp
    movq %r9, 72(%rsp)
    testb %al, %al
    je .l143_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l143_0:
    cmpq %rsi, %rcx
    jb .l143_1
    leaq 32(%rsp), %rax
    movq %rsp, %rcx
    movq %rax, 16(%rcx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rcx)
    movabsq $206158430248, %rax
    movq %rax, (%rcx)
    movq %r8, %rdx
    callq vswprintf
    addq $216, %rsp
    retq
.l143_1:
    callq __chk_fail

stdin:
    .quad 0
    .balign 4

stdout:
    .quad 1
    .balign 4

stderr:
    .quad 2
    .balign 4

__lasm_unwritten:
    .quad 0
    .balign 4

syscall:
    subq $136, %rsp
    movl %eax, %r10d
    movq %rdi, %rax
    leaq -48(%rsp), %rdi
    movq %rsi, 8(%rdi)
    movq %rdx, 16(%rdi)
    movq %rcx, 24(%rdi)
    movq %r8, 32(%rdi)
    movq %r9, 40(%rdi)
    testb %r10b, %r10b
    je .l148_0
    movaps %xmm0, (%rsp)
    movaps %xmm1, 16(%rsp)
    movaps %xmm2, 32(%rsp)
    movaps %xmm3, 48(%rsp)
    movaps %xmm4, 64(%rsp)
    movaps %xmm5, 80(%rsp)
    movaps %xmm6, 96(%rsp)
    movaps %xmm7, 112(%rsp)
.l148_0:
    movabsq $206158430216, %rcx
    movq %rcx, -128(%rsp)
    leaq 144(%rsp), %rsi
    movq %rsi, -120(%rsp)
    movq %rdi, -112(%rsp)
    movl $8, %ecx
    xorl %edx, %edx
.l148_1:
    cmpl $40, %ecx
    ja .l148_2
    movq %rsi, %r8
    movl %ecx, %esi
    addq %rdi, %rsi
    addl $8, %ecx
    movl %ecx, -128(%rsp)
    jmp .l148_3
.l148_2:
    leaq 8(%rsi), %r8
    movq %r8, -120(%rsp)
.l148_3:
    movq (%rsi), %rsi
    movq %rsi, -96(%rsp,%rdx,8)
    incq %rdx
    movq %r8, %rsi
    cmpq $6, %rdx
    jne .l148_1
    movq -96(%rsp), %rdi
    movq -88(%rsp), %rsi
    movq -80(%rsp), %rdx
    movq -72(%rsp), %r10
    movq -64(%rsp), %r8
    movq -56(%rsp), %r9
    syscall
    cmpq $-4095, %rax
    jb .l148_4
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l148_4:
    addq $136, %rsp
    retq

read:
    movslq %edi, %rdi
    xorl %eax, %eax
    syscall
    cmpq $-4095, %rax
    jb .l149_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l149_0:
    retq

write:
    movslq %edi, %rdi
    movl $1, %eax
    syscall
    cmpq $-4095, %rax
    jb .l150_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l150_0:
    retq

close:
    movslq %edi, %rdi
    movl $3, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l151_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l151_0:
    retq

__lasm_openat:
    movslq %edi, %rdi
    movslq %edx, %rdx
    movslq %ecx, %r10
    movl $257, %eax
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l152_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l152_0:
    retq

open:
    subq $88, %rsp
    movq %rdi, %r11
    leaq -96(%rsp), %rdi
    movq %rdx, 16(%rdi)
    movq %rcx, 24(%rdi)
    movq %r8, 32(%rdi)
    movq %r9, 40(%rdi)
    testb %al, %al
    je .l153_0
    movaps %xmm0, -48(%rsp)
    movaps %xmm1, -32(%rsp)
    movaps %xmm2, -16(%rsp)
    movaps %xmm3, (%rsp)
    movaps %xmm4, 16(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm6, 48(%rsp)
    movaps %xmm7, 64(%rsp)
.l153_0:
    movq %rdi, -112(%rsp)
    leaq 96(%rsp), %rax
    movq %rax, -120(%rsp)
    movabsq $206158430224, %rax
    movq %rax, -128(%rsp)
    testb $64, %sil
    jne .l153_1
    xorl %r10d, %r10d
    jmp .l153_2
.l153_1:
    movl -128(%rsp), %ecx
    cmpq $40, %rcx
    ja .l153_3
    movq %rcx, %rax
    addq -112(%rsp), %rax
    addl $8, %ecx
    movl %ecx, -128(%rsp)
    jmp .l153_4
.l153_3:
    movq -120(%rsp), %rax
    leaq 8(%rax), %rcx
    movq %rcx, -120(%rsp)
.l153_4:
    movslq (%rax), %r10
.l153_2:
    movslq %esi, %rdx
    movl $257, %eax
    movq $-100, %rdi
    movq %r11, %rsi
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l153_5
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l153_5:
    addq $88, %rsp
    retq

openat:
    subq $88, %rsp
    leaq -96(%rsp), %r10
    movq %rcx, 24(%r10)
    movq %r8, 32(%r10)
    movq %r9, 40(%r10)
    testb %al, %al
    je .l154_0
    movaps %xmm0, -48(%rsp)
    movaps %xmm1, -32(%rsp)
    movaps %xmm2, -16(%rsp)
    movaps %xmm3, (%rsp)
    movaps %xmm4, 16(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm6, 48(%rsp)
    movaps %xmm7, 64(%rsp)
.l154_0:
    movq %r10, -112(%rsp)
    leaq 96(%rsp), %rax
    movq %rax, -120(%rsp)
    movabsq $206158430232, %rax
    movq %rax, -128(%rsp)
    testb $64, %dl
    jne .l154_1
    xorl %r10d, %r10d
    jmp .l154_2
.l154_1:
    movl -128(%rsp), %ecx
    cmpq $40, %rcx
    ja .l154_3
    movq %rcx, %rax
    addq -112(%rsp), %rax
    addl $8, %ecx
    movl %ecx, -128(%rsp)
    jmp .l154_4
.l154_3:
    movq -120(%rsp), %rax
    leaq 8(%rax), %rcx
    movq %rcx, -120(%rsp)
.l154_4:
    movslq (%rax), %r10
.l154_2:
    movslq %edi, %rdi
    movslq %edx, %rdx
    movl $257, %eax
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l154_5
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l154_5:
    addq $88, %rsp
    retq

open64:
    subq $88, %rsp
    movq %rdi, %r11
    leaq -96(%rsp), %rdi
    movq %rdx, 16(%rdi)
    movq %rcx, 24(%rdi)
    movq %r8, 32(%rdi)
    movq %r9, 40(%rdi)
    testb %al, %al
    je .l155_0
    movaps %xmm0, -48(%rsp)
    movaps %xmm1, -32(%rsp)
    movaps %xmm2, -16(%rsp)
    movaps %xmm3, (%rsp)
    movaps %xmm4, 16(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm6, 48(%rsp)
    movaps %xmm7, 64(%rsp)
.l155_0:
    movq %rdi, -112(%rsp)
    leaq 96(%rsp), %rax
    movq %rax, -120(%rsp)
    movabsq $206158430224, %rax
    movq %rax, -128(%rsp)
    testb $64, %sil
    jne .l155_1
    xorl %r10d, %r10d
    jmp .l155_2
.l155_1:
    movl -128(%rsp), %ecx
    cmpq $40, %rcx
    ja .l155_3
    movq %rcx, %rax
    addq -112(%rsp), %rax
    addl $8, %ecx
    movl %ecx, -128(%rsp)
    jmp .l155_4
.l155_3:
    movq -120(%rsp), %rax
    leaq 8(%rax), %rcx
    movq %rcx, -120(%rsp)
.l155_4:
    movslq (%rax), %r10
.l155_2:
    movslq %esi, %rdx
    movl $257, %eax
    movq $-100, %rdi
    movq %r11, %rsi
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l155_5
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l155_5:
    addq $88, %rsp
    retq

openat64:
    subq $88, %rsp
    leaq -96(%rsp), %r10
    movq %rcx, 24(%r10)
    movq %r8, 32(%r10)
    movq %r9, 40(%r10)
    testb %al, %al
    je .l156_0
    movaps %xmm0, -48(%rsp)
    movaps %xmm1, -32(%rsp)
    movaps %xmm2, -16(%rsp)
    movaps %xmm3, (%rsp)
    movaps %xmm4, 16(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm6, 48(%rsp)
    movaps %xmm7, 64(%rsp)
.l156_0:
    movq %r10, -112(%rsp)
    leaq 96(%rsp), %rax
    movq %rax, -120(%rsp)
    movabsq $206158430232, %rax
    movq %rax, -128(%rsp)
    testb $64, %dl
    jne .l156_1
    xorl %r10d, %r10d
    jmp .l156_2
.l156_1:
    movl -128(%rsp), %ecx
    cmpq $40, %rcx
    ja .l156_3
    movq %rcx, %rax
    addq -112(%rsp), %rax
    addl $8, %ecx
    movl %ecx, -128(%rsp)
    jmp .l156_4
.l156_3:
    movq -120(%rsp), %rax
    leaq 8(%rax), %rcx
    movq %rcx, -120(%rsp)
.l156_4:
    movslq (%rax), %r10
.l156_2:
    movslq %edi, %rdi
    movslq %edx, %rdx
    movl $257, %eax
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l156_5
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l156_5:
    addq $88, %rsp
    retq

creat:
    movq %rdi, %rcx
    movslq %esi, %r10
    movl $257, %eax
    movl $577, %edx
    movq $-100, %rdi
    movq %rcx, %rsi
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l157_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l157_0:
    retq

creat64:
    movq %rdi, %rcx
    movslq %esi, %r10
    movl $257, %eax
    movl $577, %edx
    movq $-100, %rdi
    movq %rcx, %rsi
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l158_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l158_0:
    retq

lseek:
    movslq %edi, %rdi
    movslq %edx, %rdx
    movl $8, %eax
    syscall
    cmpq $-4095, %rax
    jb .l159_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l159_0:
    retq

unlink:
    movq %rdi, %rsi
    movl $263, %eax
    movq $-100, %rdi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l160_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l160_0:
    retq

remove:
    movq %rdi, %rsi
    movl $263, %eax
    movq $-100, %rdi
    xorl %edx, %edx
    syscall
    cmpq $-4096, %rax
    jbe .l161_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movl %eax, %ecx
    movl $-1, %eax
    jmp .l161_1
.l161_0:
    movl __lasm_errno(%rip), %ecx
.l161_1:
    testl %eax, %eax
    jns .l161_2
    cmpl $21, %ecx
    jne .l161_2
    movq %rsi, %rdi
    jmp rmdir
.l161_2:
    retq

rename:
    movq %rsi, %r10
    movq %rdi, %rsi
    movl $316, %eax
    movq $-100, %rdi
    movq $-100, %rdx
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l162_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l162_0:
    retq

fdopen:
    cmpl $63, %edi
    jbe .l163_0
.l163_1:
    movl $22, __lasm_errno(%rip)
    xorl %eax, %eax
    retq
.l163_0:
    movzbl (%rsi), %eax
    addl $-97, %eax
    cmpl $22, %eax
    ja .l163_1
    movl $4325377, %ecx
    btl %eax, %ecx
    jae .l163_1
    movl %edi, %eax
    leaq (%rax,%rax,2), %rdx
    movq $-2, %rsi
    movl %edi, %ecx
    rolq %cl, %rsi
    movl $0, __lasm_streams+8(,%rdx,4)
    andq %rsi, __lasm_unwritten(%rip)
    retq

fopen:
    movzbl (%rsi), %eax
    leal -97(%rax), %edx
    cmpl $22, %edx
    ja .l164_0
    movq %rdi, %rcx
    movl $4325377, %edi
    btl %edx, %edi
    jae .l164_0
    incq %rsi
    xorl %edx, %edx
    xorl %edi, %edi
.l164_1:
    movzbl (%rsi), %r8d
    testl %r8d, %r8d
    je .l164_2
    cmpl $44, %r8d
    je .l164_2
    xorl %r9d, %r9d
    cmpb $43, %r8b
    sete %r9b
    orl %r9d, %edx
    xorl %r9d, %r9d
    cmpb $120, %r8b
    sete %r9b
    shll $7, %r9d
    orl %r9d, %edi
    incq %rsi
    jmp .l164_1
.l164_2:
    xorl %esi, %esi
    cmpb $114, %al
    setne %sil
    testl %edx, %edx
    movl $2, %r8d
    cmovel %esi, %r8d
    xorl %edx, %edx
    cmpb $97, %al
    movl $1088, %esi
    cmovnel %edx, %esi
    cmpb $119, %al
    movl $576, %edx
    cmovnel %esi, %edx
    orl %r8d, %edx
    orl %edi, %edx
    movl $257, %eax
    movl $438, %r10d
    movq $-100, %rdi
    movq %rcx, %rsi
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l164_3
    negl %eax
    movl %eax, __lasm_errno(%rip)
    jmp .l164_4
.l164_3:
    testl %eax, %eax
    js .l164_4
    cmpl $64, %eax
    jb .l164_5
    movl %eax, %edi
    xorl %r8d, %r8d
    movl $3, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    movl $24, __lasm_errno(%rip)
    jmp .l164_6
.l164_0:
    movl $22, __lasm_errno(%rip)
.l164_4:
    xorl %r8d, %r8d
.l164_6:
    movq %r8, %rax
    retq
.l164_5:
    btl $10, %edx
    movl %eax, %r8d
    jae .l164_7
    movl $8, %eax
    movl $2, %edx
    movq %r8, %rdi
    xorl %esi, %esi
    syscall
    cmpq $-4095, %rax
    jb .l164_7
    negl %eax
    movl %eax, __lasm_errno(%rip)
.l164_7:
    leaq (%r8,%r8,2), %rax
    movq $-2, %rdx
    movl %r8d, %ecx
    rolq %cl, %rdx
    movl $0, __lasm_streams+8(,%rax,4)
    andq %rdx, __lasm_unwritten(%rip)
    jmp .l164_6

fopen64:
    jmp fopen

fclose:
    movslq %edi, %rdi
    movl $3, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l166_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l166_0:
    retq

fileno:
    movq %rdi, %rax
    retq

__lasm_take:
    movq %rsi, %r9
    movq %rdi, %r10
    movslq %edx, %rdi
    testq %rsi, %rsi
    je .l168_0
    leaq (,%rdi,4), %rax
    leaq (%rax,%rax,2), %rax
    addq $__lasm_streams, %rax
    xorl %r8d, %r8d
.l168_1:
    movzwl 8(%rax), %ecx
    testw %cx, %cx
    je .l168_2
    decl %ecx
    movw %cx, 8(%rax)
    movswq %cx, %rcx
    movb (%rax,%rcx), %cl
    movb %cl, (%r10,%r8)
    incq %r8
    cmpq %r8, %r9
    jne .l168_1
    movq %r9, %r8
    jmp .l168_3
.l168_0:
    xorl %r8d, %r8d
    jmp .l168_2
.l168_4:
    leaq (%r10,%r8), %rsi
    movq %r9, %rdx
    subq %r8, %rdx
    xorl %eax, %eax
    syscall
    cmpq $-4095, %rax
    jae .l168_5
    testq %rax, %rax
    jle .l168_6
    addq %rax, %r8
.l168_2:
    cmpq %r9, %r8
    jb .l168_4
    jmp .l168_3
.l168_5:
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movw $2, %ax
    jmp .l168_7
.l168_6:
    cmpq $1, %rax
    movw $2, %ax
    sbbw $0, %ax
.l168_7:
    leaq (%rdi,%rdi,2), %rcx
    orw %ax, __lasm_streams+10(,%rcx,4)
.l168_3:
    movq %r8, %rax
    retq

fread:
    testq %rsi, %rsi
    je .l169_0
    pushq %rbx
    movq %rsi, %rbx
    movq %rsi, %rax
    mulq %rdx
    jno .l169_1
    xorl %eax, %eax
    jmp .l169_2
.l169_0:
    xorl %eax, %eax
    retq
.l169_1:
    movq %rax, %rsi
    movq %rcx, %rdx
    callq __lasm_take
    xorl %edx, %edx
    divq %rbx
.l169_2:
    popq %rbx
    retq

__fread_chk:
    pushq %rbx
    movq %rdx, %rbx
    movq %rdx, %rax
    mulq %rcx
    jo .l170_0
    cmpq %rsi, %rax
    ja .l170_0
    testq %rbx, %rbx
    je .l170_1
    movq %rax, %rsi
    movq %r8, %rdx
    callq __lasm_take
    xorl %edx, %edx
    divq %rbx
    jmp .l170_2
.l170_1:
    xorl %eax, %eax
.l170_2:
    popq %rbx
    retq
.l170_0:
    callq __chk_fail

fgetc:
    pushq %rbx
    subq $16, %rsp
    movq %rdi, %rdx
    leaq 15(%rsp), %rbx
    movl $1, %esi
    movq %rbx, %rdi
    callq __lasm_take
    movzbl (%rbx), %edx
    xorl %ecx, %ecx
    cmpq $1, %rax
    sbbl %ecx, %ecx
    orl %edx, %ecx
    movl %ecx, %eax
    addq $16, %rsp
    popq %rbx
    retq

getc:
    pushq %rbx
    subq $16, %rsp
    movq %rdi, %rdx
    leaq 15(%rsp), %rbx
    movl $1, %esi
    movq %rbx, %rdi
    callq __lasm_take
    movzbl (%rbx), %edx
    xorl %ecx, %ecx
    cmpq $1, %rax
    sbbl %ecx, %ecx
    orl %edx, %ecx
    movl %ecx, %eax
    addq $16, %rsp
    popq %rbx
    retq

_IO_getc:
    pushq %rbx
    subq $16, %rsp
    movq %rdi, %rdx
    leaq 15(%rsp), %rbx
    movl $1, %esi
    movq %rbx, %rdi
    callq __lasm_take
    movzbl (%rbx), %edx
    xorl %ecx, %ecx
    cmpq $1, %rax
    sbbl %ecx, %ecx
    orl %edx, %ecx
    movl %ecx, %eax
    addq $16, %rsp
    popq %rbx
    retq

getchar:
    pushq %r14
    pushq %rbx
    pushq %rax
    xorl %ebx, %ebx
    leaq 7(%rsp), %r14
    movl $1, %esi
    movq %r14, %rdi
    xorl %edx, %edx
    callq __lasm_take
    movzbl (%r14), %ecx
    cmpq $1, %rax
    sbbl %ebx, %ebx
    orl %ecx, %ebx
    movl %ebx, %eax
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq

ungetc:
    movl $-1, %eax
    cmpl $-1, %edi
    je .l175_0
    movslq %esi, %rcx
    leaq (%rcx,%rcx,2), %rdx
    movswq __lasm_streams+8(,%rdx,4), %rcx
    cmpq $8, %rcx
    je .l175_0
    leaq __lasm_streams(,%rdx,4), %rax
    leal 1(%rcx), %edx
    movw %dx, 8(%rax)
    movb %dil, (%rax,%rcx)
    andb $-2, 10(%rax)
    movzbl %dil, %eax
.l175_0:
    retq

fgets:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    pushq %rax
    testl %esi, %esi
    jle .l176_0
    movq %rdx, %r15
    movl %esi, %r14d
    movq %rdi, %rbx
    leal -1(%r14), %r13d
    xorl %ebp, %ebp
    leaq 7(%rsp), %r12
.l176_1:
    cmpq %rbp, %r13
    je .l176_2
    movl $1, %esi
    movq %r12, %rdi
    movq %r15, %rdx
    callq __lasm_take
    testq %rax, %rax
    je .l176_3
    movb 7(%rsp), %al
    movb %al, (%rbx,%rbp)
    incq %rbp
    cmpb $10, %al
    jne .l176_1
.l176_3:
    movl %ebp, %r13d
.l176_2:
    cmpl $1, %r14d
    je .l176_4
    testl %r13d, %r13d
    jne .l176_4
.l176_0:
    xorl %ebx, %ebx
    jmp .l176_5
.l176_4:
    movslq %r13d, %rax
    movb $0, (%rbx,%rax)
.l176_5:
    movq %rbx, %rax
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

__fgets_chk:
    testl %edx, %edx
    jle .l177_0
    movl %edx, %eax
    cmpq %rsi, %rax
    ja .l177_1
.l177_0:
    movl %edx, %esi
    movq %rcx, %rdx
    jmp fgets
.l177_1:
    pushq %rax
    callq __chk_fail

getdelim:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movq %rcx, 16(%rsp)
    movl %edx, 4(%rsp)
    movq %rsi, %rbp
    movq %rdi, %rbx
    xorl %r14d, %r14d
    movq %rsi, 8(%rsp)
.l178_0:
    movl $1, %esi
    leaq 3(%rsp), %rdi
    movq 16(%rsp), %rdx
    callq __lasm_take
    movq %rax, %r12
    movq $-1, %r13
    orq %r14, %rax
    je .l178_1
    movb 3(%rsp), %r15b
    movq (%rbx), %rax
    testq %rax, %rax
    je .l178_2
    leaq 2(%r14), %rdx
    movq (%rbp), %rcx
    cmpq %rcx, %rdx
    jbe .l178_3
    leaq (%rcx,%rcx), %rbp
    cmpq $60, %rcx
    movl $120, %ecx
    cmovbq %rcx, %rbp
    jmp .l178_4
.l178_2:
    movl $120, %ebp
.l178_4:
    movq %rax, %rdi
    movq %rbp, %rsi
    callq realloc
    testq %rax, %rax
    je .l178_1
    movq %rax, (%rbx)
    movq 8(%rsp), %rcx
    movq %rbp, (%rcx)
    movq %rcx, %rbp
.l178_3:
    testq %r12, %r12
    je .l178_5
    leaq 1(%r14), %r13
    movb %r15b, (%rax,%r14)
    testq %r12, %r12
    je .l178_6
    movzbl %r15b, %eax
    movq %r13, %r14
    cmpl 4(%rsp), %eax
    jne .l178_0
    jmp .l178_6
.l178_5:
    movq %r14, %r13
.l178_6:
    movq (%rbx), %rax
    movb $0, (%rax,%r13)
.l178_1:
    movq %r13, %rax
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

getline:
    movq %rdx, %rcx
    movl $10, %edx
    jmp getdelim

fseek:
    movslq %edi, %rdi
    cmpl $1, %edx
    jne .l180_0
    leaq (%rdi,%rdi,2), %rax
    movswq __lasm_streams+8(,%rax,4), %rax
    subq %rax, %rsi
.l180_0:
    movslq %edx, %rdx
    movl $8, %eax
    syscall
    cmpq $-4095, %rax
    jb .l180_1
    negl %eax
    movl %eax, __lasm_errno(%rip)
    jmp .l180_2
.l180_1:
    testq %rax, %rax
    js .l180_2
    shlq $2, %rdi
    movw $0, __lasm_streams+8(%rdi,%rdi,2)
    andb $-2, __lasm_streams+10(%rdi,%rdi,2)
    xorl %eax, %eax
    retq
.l180_2:
    movl $-1, %eax
    retq

ftell:
    movslq %edi, %rdi
    movl $8, %eax
    movl $1, %edx
    xorl %esi, %esi
    syscall
    cmpq $-4095, %rax
    jb .l181_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
    retq
.l181_0:
    testq %rax, %rax
    js .l181_1
    leaq (%rdi,%rdi,2), %rcx
    movswq __lasm_streams+8(,%rcx,4), %rcx
    subq %rcx, %rax
.l181_1:
    retq

fseeko:
    jmp fseek

ftello:
    movslq %edi, %rdi
    movl $8, %eax
    movl $1, %edx
    xorl %esi, %esi
    syscall
    cmpq $-4095, %rax
    jb .l183_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
    retq
.l183_0:
    testq %rax, %rax
    js .l183_1
    leaq (%rdi,%rdi,2), %rcx
    movswq __lasm_streams+8(,%rcx,4), %rcx
    subq %rcx, %rax
.l183_1:
    retq

fgetpos:
    movq %rsi, %r8
    movslq %edi, %rdi
    movl $8, %eax
    movl $1, %edx
    xorl %esi, %esi
    syscall
    cmpq $-4095, %rax
    jb .l184_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
    jmp .l184_1
.l184_0:
    testq %rax, %rax
    js .l184_1
    leaq (%rdi,%rdi,2), %rcx
    movswq __lasm_streams+8(,%rcx,4), %rcx
    subq %rcx, %rax
.l184_1:
    movq %rax, (%r8)
    sarq $63, %rax
    retq

fsetpos:
    movq (%rsi), %rsi
    xorl %edx, %edx
    jmp fseek

lseek64:
    movslq %edi, %rdi
    movslq %edx, %rdx
    movl $8, %eax
    syscall
    cmpq $-4095, %rax
    jb .l186_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l186_0:
    retq

fseeko64:
    jmp fseek

ftello64:
    movslq %edi, %rdi
    movl $8, %eax
    movl $1, %edx
    xorl %esi, %esi
    syscall
    cmpq $-4095, %rax
    jb .l188_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
    retq
.l188_0:
    testq %rax, %rax
    js .l188_1
    leaq (%rdi,%rdi,2), %rcx
    movswq __lasm_streams+8(,%rcx,4), %rcx
    subq %rcx, %rax
.l188_1:
    retq

feof:
    movslq %edi, %rax
    leaq (%rax,%rax,2), %rax
    movzwl __lasm_streams+10(,%rax,4), %eax
    andl $1, %eax
    retq

ferror:
    movslq %edi, %rax
    leaq (%rax,%rax,2), %rcx
    movl $1, %eax
    testb $2, __lasm_streams+10(,%rcx,4)
    jne .l190_0
    movq __lasm_unwritten(%rip), %rcx
    xorl %eax, %eax
    btq %rdi, %rcx
    setb %al
.l190_0:
    retq

clearerr:
    movq %rdi, %rcx
    movslq %ecx, %rax
    leaq (%rax,%rax,2), %rax
    movq $-2, %rdx
    rolq %cl, %rdx
    movw $0, __lasm_streams+10(,%rax,4)
    andq %rdx, __lasm_unwritten(%rip)
    retq

rewind:
    pushq %rbx
    movq %rdi, %rbx
    xorl %esi, %esi
    xorl %edx, %edx
    callq fseek
    movslq %ebx, %rax
    leaq (%rax,%rax,2), %rax
    movq $-2, %rdx
    movl %ebx, %ecx
    rolq %cl, %rdx
    movw $0, __lasm_streams+10(,%rax,4)
    andq %rdx, __lasm_unwritten(%rip)
    popq %rbx
    retq

setvbuf:
    xorl %eax, %eax
    retq

setbuf:
    retq

setlinebuf:
    retq

strerror:
    pushq %rbx
    movl %edi, %edx
    xorl %eax, %eax
.l196_0:
    movzbl __lasm_errors(%rax), %ecx
    cmpl %edx, %ecx
    je .l196_1
    addq $53, %rax
    cmpq $1325, %rax
    jne .l196_0
    movl $__lasm_error_text, %ebx
    movl $__lasm_error_text, %edi
    movl $.l196_2, %esi
    xorl %eax, %eax
    callq sprintf
    jmp .l196_3
.l196_1:
    leaq __lasm_errors+1(%rax), %rbx
.l196_3:
    movq %rbx, %rax
    popq %rbx
    retq
    .section .rodata
.l196_2:
    .asciz "Unknown error %d"
    .balign 4

perror:
    pushq %rbx
    movq %rdi, %rbx
    movl __lasm_errno(%rip), %edi
    callq strerror
    testq %rbx, %rbx
    je .l197_0
    cmpb $0, (%rbx)
    je .l197_0
    movl $2, %edi
    movl $.l197_1, %esi
    movq %rbx, %rdx
    movq %rax, %rcx
    xorl %eax, %eax
    popq %rbx
    jmp fprintf
.l197_0:
    movl $2, %edi
    movl $.l197_2, %esi
    movq %rax, %rdx
    xorl %eax, %eax
    popq %rbx
    jmp fprintf
    .section .rodata
.l197_1:
    .asciz "%s: %s\n"
.l197_2:
    .asciz "%s\n"
    .balign 4

__lasm_streams:
    .zero 768
    .balign 4

__lasm_errors:
    .byte 0
    .asciz "Success\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 1
    .asciz "Operation not permitted\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 2
    .asciz "No such file or directory\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 5
    .asciz "Input/output error\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 9
    .asciz "Bad file descriptor\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 11
    .asciz "Resource temporarily unavailable\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 12
    .asciz "Cannot allocate memory\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 13
    .asciz "Permission denied\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 14
    .asciz "Bad address\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 16
    .asciz "Device or resource busy\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 17
    .asciz "File exists\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 20
    .asciz "Not a directory\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 21
    .asciz "Is a directory\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 22
    .asciz "Invalid argument\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 24
    .asciz "Too many open files\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 27
    .asciz "File too large\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 28
    .asciz "No space left on device\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 29
    .asciz "Illegal seek\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 30
    .asciz "Read-only file system\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 32
    .asciz "Broken pipe\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 33
    .asciz "Numerical argument out of domain\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 34
    .asciz "Numerical result out of range\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 39
    .asciz "Directory not empty\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 75
    .asciz "Value too large for defined data type\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 84
    .asciz "Invalid or incomplete multibyte or wide character\000\000"
    .balign 4

__lasm_error_text:
    .zero 32
    .balign 4

__lasm_checked:
    movq %rdi, %rax
    cmpq $-4095, %rdi
    jb .l201_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l201_0:
    retq

mkdirat:
    movslq %edi, %rdi
    movl %edx, %edx
    movl $258, %eax
    syscall
    cmpq $-4095, %rax
    jb .l202_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l202_0:
    retq

mkdir:
    movq %rdi, %rcx
    movl %esi, %edx
    movl $258, %eax
    movq $-100, %rdi
    movq %rcx, %rsi
    syscall
    cmpq $-4095, %rax
    jb .l203_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l203_0:
    retq

unlinkat:
    movslq %edi, %rdi
    movslq %edx, %rdx
    movl $263, %eax
    syscall
    cmpq $-4095, %rax
    jb .l204_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l204_0:
    retq

rmdir:
    movq %rdi, %rsi
    movl $263, %eax
    movl $512, %edx
    movq $-100, %rdi
    syscall
    cmpq $-4095, %rax
    jb .l205_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l205_0:
    retq

renameat:
    movslq %edi, %rdi
    movslq %edx, %rdx
    movl $316, %eax
    movq %rcx, %r10
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l206_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l206_0:
    retq

chdir:
    movl $80, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l207_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l207_0:
    retq

fchdir:
    movslq %edi, %rdi
    movl $81, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l208_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l208_0:
    retq

getcwd:
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rsi, %r14
    testq %rdi, %rdi
    je .l209_0
    testq %r14, %r14
    je .l209_1
    xorl %ebx, %ebx
    jmp .l209_2
.l209_0:
    testq %r14, %r14
    movl $4096, %eax
    cmoveq %rax, %r14
    movq %r14, %rdi
    callq malloc
    movq %rax, %rdi
    movq %rax, %rbx
    testq %rax, %rax
    je .l209_3
.l209_2:
    movl $79, %eax
    movq %r14, %rsi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l209_4
    negl %eax
    movl %eax, __lasm_errno(%rip)
    jmp .l209_5
.l209_4:
    testq %rax, %rax
    js .l209_5
    testq %rbx, %rbx
    je .l209_6
    movq %rbx, %rdi
    callq strlen
    leaq 1(%rax), %rsi
    movq %rbx, %rdi
    addq $8, %rsp
    popq %rbx
    popq %r14
    jmp realloc
.l209_5:
    movq %rbx, %rdi
    callq free
    jmp .l209_3
.l209_1:
    movl $22, __lasm_errno(%rip)
.l209_3:
    xorl %edi, %edi
.l209_6:
    movq %rdi, %rax
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq

faccessat:
    movslq %edi, %rdi
    movslq %edx, %rdx
    movl $269, %eax
    syscall
    cmpq $-4095, %rax
    jb .l210_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l210_0:
    retq

access:
    movq %rdi, %rcx
    movslq %esi, %rdx
    movl $269, %eax
    movq $-100, %rdi
    movq %rcx, %rsi
    syscall
    cmpq $-4095, %rax
    jb .l211_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l211_0:
    retq

fchmodat:
    movslq %edi, %rdi
    movl %edx, %edx
    movl $268, %eax
    syscall
    cmpq $-4095, %rax
    jb .l212_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l212_0:
    retq

chmod:
    movq %rdi, %rcx
    movl %esi, %edx
    movl $268, %eax
    movq $-100, %rdi
    movq %rcx, %rsi
    syscall
    cmpq $-4095, %rax
    jb .l213_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l213_0:
    retq

fchmod:
    movslq %edi, %rdi
    movl %esi, %esi
    movl $91, %eax
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l214_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l214_0:
    retq

umask:
    movl %edi, %edi
    movl $95, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    retq

truncate:
    movq %rsi, %rdx
    sarq $31, %rdx
    movl $76, %eax
    syscall
    cmpq $-4095, %rax
    jb .l216_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l216_0:
    retq

ftruncate:
    movslq %edi, %rdi
    movq %rsi, %rdx
    sarq $31, %rdx
    movl $77, %eax
    syscall
    cmpq $-4095, %rax
    jb .l217_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l217_0:
    retq

truncate64:
    movq %rsi, %rdx
    sarq $31, %rdx
    movl $76, %eax
    syscall
    cmpq $-4095, %rax
    jb .l218_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l218_0:
    retq

ftruncate64:
    movslq %edi, %rdi
    movq %rsi, %rdx
    sarq $31, %rdx
    movl $77, %eax
    syscall
    cmpq $-4095, %rax
    jb .l219_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l219_0:
    retq

dup:
    movslq %edi, %rdi
    movl $32, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l220_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l220_0:
    retq

dup3:
    movslq %edi, %rdi
    movslq %esi, %rsi
    movslq %edx, %rdx
    movl $292, %eax
    syscall
    cmpq $-4095, %rax
    jb .l221_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l221_0:
    retq

dup2:
    pushq %rbx
    movl %edi, %ebx
    movslq %edi, %rdi
    cmpl %esi, %ebx
    jne .l222_0
    movl $32, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l222_1
    negl %eax
    movl %eax, __lasm_errno(%rip)
    jmp .l222_2
.l222_0:
    movslq %esi, %rsi
    movl $292, %eax
    xorl %edx, %edx
    syscall
    movq %rax, %rbx
    cmpq $-4095, %rax
    jb .l222_3
    negl %ebx
    movl %ebx, __lasm_errno(%rip)
    movq $-1, %rbx
    jmp .l222_3
.l222_1:
    testl %eax, %eax
    js .l222_2
    movl %eax, %edi
    callq close
    jmp .l222_3
.l222_2:
    movl $-1, %ebx
.l222_3:
    movl %ebx, %eax
    popq %rbx
    retq

__lasm_statx:
    movslq %edi, %rdi
    movslq %edx, %rdx
    movl $332, %eax
    movl $2047, %r10d
    movq %rcx, %r8
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l223_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l223_0:
    retq

fstatat:
    pushq %rbx
    subq $256, %rsp
    movq %rdx, %rbx
    movq %rsp, %rax
    movl %ecx, %edx
    movq %rax, %rcx
    callq __lasm_statx
    testl %eax, %eax
    js .l224_0
    movq 32(%rsp), %rax
    movl 4(%rsp), %ecx
    movl 16(%rsp), %edx
    movzwl 28(%rsp), %esi
    movq 20(%rsp), %rdi
    movq 40(%rsp), %r8
    movq 48(%rsp), %r9
    movq $1, (%rbx)
    movq %rax, 8(%rbx)
    movq %rdx, 16(%rbx)
    movl %esi, 24(%rbx)
    movq %rdi, 28(%rbx)
    movl $0, 36(%rbx)
    xorl %eax, %eax
    movq %rax, 40(%rbx)
    movq %r8, 48(%rbx)
    movq %rcx, 56(%rbx)
    movq %r9, 64(%rbx)
    xorps %xmm0, %xmm0
    movups %xmm0, 120(%rbx)
    movq %rax, 136(%rbx)
    movq 64(%rsp), %rcx
    movq %rcx, 72(%rbx)
    movl 72(%rsp), %ecx
    movq %rcx, 80(%rbx)
    movq 112(%rsp), %rcx
    movq %rcx, 88(%rbx)
    movl 120(%rsp), %ecx
    movq %rcx, 96(%rbx)
    movq 96(%rsp), %rcx
    movq %rcx, 104(%rbx)
    movl 104(%rsp), %ecx
    movq %rcx, 112(%rbx)
    jmp .l224_1
.l224_0:
    movl $-1, %eax
.l224_1:
    addq $256, %rsp
    popq %rbx
    retq

fstatat64:
    jmp fstatat

stat:
    movq %rsi, %rdx
    movq %rdi, %rsi
    movl $-100, %edi
    xorl %ecx, %ecx
    jmp fstatat

lstat:
    movq %rsi, %rdx
    movq %rdi, %rsi
    movl $-100, %edi
    xorl %ecx, %ecx
    jmp fstatat

fstat:
    movq %rsi, %rdx
    movl $.l228_0, %esi
    movl $4096, %ecx
    jmp fstatat
    .section .rodata
.l228_0:
    .zero 1
    .balign 4

__xstat:
    movl $-100, %edi
    xorl %ecx, %ecx
    jmp fstatat

__lxstat:
    movl $-100, %edi
    xorl %ecx, %ecx
    jmp fstatat

__fxstat:
    movl %esi, %edi
    movl $.l231_0, %esi
    movl $4096, %ecx
    jmp fstatat
    .section .rodata
.l231_0:
    .zero 1
    .balign 4

stat64:
    movq %rsi, %rdx
    movq %rdi, %rsi
    movl $-100, %edi
    xorl %ecx, %ecx
    jmp fstatat

lstat64:
    movq %rsi, %rdx
    movq %rdi, %rsi
    movl $-100, %edi
    xorl %ecx, %ecx
    jmp fstatat

fstat64:
    movq %rsi, %rdx
    movl $.l234_0, %esi
    movl $4096, %ecx
    jmp fstatat
    .section .rodata
.l234_0:
    .zero 1
    .balign 4

isatty:
    subq $264, %rsp
    leaq 8(%rsp), %rcx
    movl $.l235_0, %esi
    movl $4096, %edx
    callq __lasm_statx
    movl %eax, %ecx
    xorl %eax, %eax
    testl %ecx, %ecx
    js .l235_1
    movzwl 36(%rsp), %ecx
    andl $61440, %ecx
    movl $1, %eax
    cmpl $8192, %ecx
    je .l235_1
    movl $25, __lasm_errno(%rip)
    xorl %eax, %eax
.l235_1:
    addq $264, %rsp
    retq
    .section .rodata
.l235_0:
    .zero 1
    .balign 4

fdopendir:
    pushq %rbx
    movl %edi, %ebx
    movl $2072, %edi
    callq malloc
    testq %rax, %rax
    je .l236_0
    movl %ebx, (%rax)
    xorl %ecx, %ecx
    movq %rcx, 16(%rax)
    movq %rcx, 4(%rax)
.l236_0:
    popq %rbx
    retq

opendir:
    pushq %rbp
    pushq %rbx
    pushq %rax
    movq %rdi, %rsi
    xorl %ebx, %ebx
    movl $-100, %edi
    movl $65536, %edx
    xorl %ecx, %ecx
    callq __lasm_openat
    testl %eax, %eax
    js .l237_0
    movl %eax, %ebp
    movl $2072, %edi
    callq malloc
    testq %rax, %rax
    je .l237_1
    movq %rax, %rbx
    movl %ebp, (%rax)
    xorl %eax, %eax
    movq %rax, 16(%rbx)
    movq %rax, 4(%rbx)
    jmp .l237_0
.l237_1:
    movl %ebp, %edi
    callq close
    xorl %ebx, %ebx
.l237_0:
    movq %rbx, %rax
    addq $8, %rsp
    popq %rbx
    popq %rbp
    retq

closedir:
    pushq %rbx
    movl (%rdi), %ebx
    callq free
    movl %ebx, %edi
    popq %rbx
    jmp close

dirfd:
    movl (%rdi), %eax
    retq

readdir64:
    movq %rdi, %r8
    movl 4(%rdi), %eax
    cmpl 8(%rdi), %eax
    jl .l240_0
    movl $0, 4(%r8)
    movslq (%r8), %rdi
    leaq 24(%r8), %rsi
    movl $217, %eax
    movl $2048, %edx
    syscall
    cmpq $-4095, %rax
    jb .l240_1
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movl $-1, 8(%r8)
    jmp .l240_2
.l240_1:
    movl %eax, 8(%r8)
    testl %eax, %eax
    jle .l240_2
    movl 4(%r8), %eax
.l240_0:
    movslq %eax, %rcx
    leaq (%r8,%rcx), %rax
    addq $24, %rax
    movzwl 16(%rax), %edx
    addl %edx, %ecx
    movl %ecx, 4(%r8)
    movq 8(%rax), %rcx
    movq %rcx, 16(%r8)
    retq
.l240_2:
    xorl %eax, %eax
    retq

readdir:
    jmp readdir64

telldir:
    movq 16(%rdi), %rax
    retq

seekdir:
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %r14
    movl (%rdi), %edi
    xorl %edx, %edx
    callq lseek
    movq %rbx, 16(%r14)
    movq $0, 4(%r14)
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq

rewinddir:
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rdi, %rbx
    movl (%rdi), %edi
    xorl %r14d, %r14d
    xorl %esi, %esi
    xorl %edx, %edx
    callq lseek
    movq %r14, 16(%rbx)
    movq %r14, 4(%rbx)
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq

alphasort64:
    movq (%rdi), %rdi
    addq $19, %rdi
    movq (%rsi), %rsi
    addq $19, %rsi
    jmp strcmp

scandir64:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movq %rcx, %rbx
    movq %rdx, %r13
    movq %rsi, 16(%rsp)
    callq opendir
    testq %rax, %rax
    je .l246_0
    movq %rax, %rbp
    movq %rbx, 8(%rsp)
    xorl %r15d, %r15d
    xorl %eax, %eax
    movq %rax, (%rsp)
    xorl %r14d, %r14d
.l246_1:
    movq %rbp, %rdi
    callq readdir64
    testq %rax, %rax
    je .l246_2
    movq %rax, %rbx
    testq %r13, %r13
    je .l246_3
    movq %rbx, %rdi
    callq *%r13
    testl %eax, %eax
    je .l246_1
.l246_3:
    movl %r14d, %eax
    cmpq %rax, %r15
    jne .l246_4
    leal (%r14,%r14), %r12d
    testl %r14d, %r14d
    movl $16, %eax
    cmovel %eax, %r12d
    movslq %r12d, %rsi
    shlq $3, %rsi
    movq (%rsp), %rdi
    callq realloc
    movq %rax, %r14
    jmp .l246_5
.l246_4:
    movq %r14, %r12
    movq (%rsp), %r14
.l246_5:
    movzwl 16(%rbx), %edi
    callq malloc
    movq %r14, (%rsp)
    movq %rax, (%r14,%r15,8)
    incq %r15
    movzwl 16(%rbx), %edx
    movq %rax, %rdi
    movq %rbx, %rsi
    callq memcpy
    movq %r12, %r14
    jmp .l246_1
.l246_2:
    movl (%rbp), %ebx
    movq %rbp, %rdi
    callq free
    movl %ebx, %edi
    callq close
    movq 8(%rsp), %rcx
    testq %rcx, %rcx
    movq (%rsp), %rbx
    je .l246_6
    movl %r15d, %esi
    movl $8, %edx
    movq %rbx, %rdi
    callq qsort
.l246_6:
    movq 16(%rsp), %rax
    movq %rbx, (%rax)
    jmp .l246_7
.l246_0:
    movl $-1, %r15d
.l246_7:
    movl %r15d, %eax
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

alphasort:
    movq (%rdi), %rdi
    addq $19, %rdi
    movq (%rsi), %rsi
    addq $19, %rsi
    jmp strcmp

scandir:
    jmp scandir64

__lasm_unique:
    pushq %rbp
    pushq %rbx
    pushq %rax
    movl %esi, %ebp
    movq %rdi, %rbx
    callq strlen
    movq %rax, %rcx
    xorl %eax, %eax
    testl %ebp, %ebp
    js .l249_0
    movslq %ebp, %rdx
    subq %rdx, %rcx
    cmpq $6, %rcx
    jl .l249_0
    leaq (%rbx,%rcx), %rdx
    leaq (%rbx,%rcx), %rax
    addq $-6, %rax
    movq $-6, %rcx
.l249_1:
    cmpb $88, (%rdx,%rcx)
    jne .l249_2
    incq %rcx
    jne .l249_1
    jmp .l249_0
.l249_2:
    xorl %eax, %eax
.l249_0:
    addq $8, %rsp
    popq %rbx
    popq %rbp
    retq

__lasm_letters:
    imull $1664525, __lasm_name_seed(%rip), %ecx
    addl $1013904223, %ecx
    movl %ecx, __lasm_name_seed(%rip)
    xorl %eax, %eax
.l250_0:
    movl %ecx, %edx
    imulq $1321528399, %rdx, %rdx
    shrq $35, %rdx
    leal (%rdx,%rdx,4), %esi
    leal (%rsi,%rsi,4), %esi
    addl %edx, %esi
    subl %esi, %ecx
    addb $97, %cl
    movb %cl, (%rdi,%rax)
    incq %rax
    movl %edx, %ecx
    cmpq $6, %rax
    jne .l250_0
    retq

mkostemps:
    pushq %r15
    pushq %r14
    pushq %rbx
    movl %edx, %ebx
    movq %rdi, %r14
    callq __lasm_unique
    testq %rax, %rax
    je .l251_0
    movq %rax, %r15
    orl $194, %ebx
.l251_1:
    movq %r15, %rdi
    callq __lasm_letters
    movl $-100, %edi
    movq %r14, %rsi
    movl %ebx, %edx
    movl $384, %ecx
    callq __lasm_openat
    testl %eax, %eax
    jns .l251_2
    cmpl $17, __lasm_errno(%rip)
    je .l251_1
    jmp .l251_2
.l251_0:
    movl $22, __lasm_errno(%rip)
    movl $-1, %eax
.l251_2:
    popq %rbx
    popq %r14
    popq %r15
    retq

mkstemps:
    xorl %edx, %edx
    jmp mkostemps

mkostemp:
    movl %esi, %edx
    xorl %esi, %esi
    jmp mkostemps

mkstemp:
    xorl %esi, %esi
    xorl %edx, %edx
    jmp mkostemps

mkstemp64:
    xorl %esi, %esi
    xorl %edx, %edx
    jmp mkostemps

mkdtemp:
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rdi, %rbx
    xorl %esi, %esi
    callq __lasm_unique
    testq %rax, %rax
    je .l256_0
    movq %rax, %r14
.l256_1:
    movq %r14, %rdi
    callq __lasm_letters
    movl $258, %eax
    movl $448, %edx
    movq $-100, %rdi
    movq %rbx, %rsi
    syscall
    cmpq $-4095, %rax
    jb .l256_2
    negl %eax
    movl %eax, __lasm_errno(%rip)
    jmp .l256_3
.l256_2:
    testl %eax, %eax
    je .l256_4
    movl __lasm_errno(%rip), %eax
.l256_3:
    cmpl $17, %eax
    je .l256_1
    jmp .l256_5
.l256_0:
    movl $22, __lasm_errno(%rip)
.l256_5:
    xorl %ebx, %ebx
.l256_4:
    movq %rbx, %rax
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq

tmpnam:
    pushq %r14
    pushq %rbx
    pushq %rax
    testq %rdi, %rdi
    movl $__lasm_temporary, %ebx
    cmovneq %rdi, %rbx
    leaq 9(%rbx), %r14
.l257_0:
    movl $.l257_1, %esi
    movl $16, %edx
    movq %rbx, %rdi
    callq memcpy
    movq %r14, %rdi
    callq __lasm_letters
    movl $269, %eax
    movq $-100, %rdi
    movq %rbx, %rsi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jae .l257_2
    testl %eax, %eax
    je .l257_0
    jmp .l257_3
.l257_2:
    negl %eax
    movl %eax, __lasm_errno(%rip)
.l257_3:
    movq %rbx, %rax
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq
    .section .rodata
    .balign 16
.l257_1:
    .asciz "/tmp/fileXXXXXX"
    .balign 4

tmpfile:
    pushq %rbp
    pushq %rbx
    subq $24, %rsp
    movaps .l258_0(%rip), %xmm0
    movq %rsp, %rdi
    movaps %xmm0, (%rdi)
    xorl %ebx, %ebx
    xorl %esi, %esi
    xorl %edx, %edx
    callq mkostemps
    testl %eax, %eax
    js .l258_1
    movl %eax, %ebp
    movq %rsp, %rdi
    callq unlink
    movl $.l258_2, %esi
    movl %ebp, %edi
    callq fdopen
    movq %rax, %rbx
.l258_1:
    movq %rbx, %rax
    addq $24, %rsp
    popq %rbx
    popq %rbp
    retq
    .section .rodata
    .balign 16
.l258_0:
    .asciz "/tmp/fileXXXXXX"
.l258_2:
    .asciz "w+"
    .balign 4

tmpfile64:
    jmp tmpfile

__lasm_name_seed:
    .long 0
    .balign 4

__lasm_temporary:
    .zero 20
    .balign 4

__lasm_fives:
    cmpl $13, %esi
    jl .l262_0
    movl (%rdi), %eax
.l262_1:
    testl %eax, %eax
    jle .l262_2
    movl %eax, %ecx
    xorl %r8d, %r8d
    xorl %edx, %edx
.l262_3:
    movl 4(%rdi,%r8,4), %r9d
    imulq $1220703125, %r9, %r9
    addq %rdx, %r9
    movl %r9d, 4(%rdi,%r8,4)
    movq %r9, %rdx
    shrq $32, %rdx
    incq %r8
    cmpq %r8, %rcx
    jne .l262_3
    shrq $32, %r9
    je .l262_2
    incl %eax
    movl %eax, (%rdi)
    movl %edx, 4(%rdi,%rcx,4)
.l262_2:
    leal -13(%rsi), %ecx
    cmpl $25, %esi
    movl %ecx, %esi
    jg .l262_1
    jmp .l262_4
.l262_0:
    movl %esi, %ecx
.l262_4:
    testl %ecx, %ecx
    je .l262_5
    movl $1, %eax
.l262_6:
    leal (%rax,%rax,4), %eax
    decl %ecx
    jne .l262_6
    movl %eax, %ecx
    jmp .l262_7
.l262_5:
    movl $1, %ecx
.l262_7:
    movl (%rdi), %eax
    testl %eax, %eax
    jle .l262_8
    xorl %esi, %esi
    xorl %edx, %edx
.l262_9:
    movl 4(%rdi,%rsi,4), %r8d
    imulq %rcx, %r8
    addq %rdx, %r8
    movl %r8d, 4(%rdi,%rsi,4)
    movq %r8, %rdx
    shrq $32, %rdx
    incq %rsi
    cmpq %rsi, %rax
    jne .l262_9
    shrq $32, %r8
    je .l262_8
    leal 1(%rax), %ecx
    movl %ecx, (%rdi)
    movl %edx, 4(%rdi,%rax,4)
.l262_8:
    retq

__lasm_raise:
    pushq %rbp
    pushq %rbx
    leal 31(%rsi), %ecx
    testl %esi, %esi
    cmovnsl %esi, %ecx
    movl %ecx, %r8d
    sarl $5, %r8d
    movslq (%rdi), %rax
    movl $0, 4(%rdi,%rax,4)
    movl (%rdi), %r9d
    testl %r9d, %r9d
    js .l263_0
    andl $-32, %ecx
    movl %esi, %eax
    subl %ecx, %eax
    movl $32, %edx
    subl %eax, %edx
    movslq %r8d, %r10
.l263_1:
    movq %r9, %r11
    movl 4(%rdi,%r9,4), %ebx
    movl %eax, %ecx
    shll %cl, %ebx
    addq $-1, %r9
    setb %cl
    xorl %ebp, %ebp
    testl %eax, %eax
    je .l263_2
    testb %cl, %cl
    je .l263_2
    movl 4(%rdi,%r9,4), %ebp
    movl %edx, %ecx
    shrl %cl, %ebp
.l263_2:
    orl %ebx, %ebp
    leaq (%r11,%r10), %rcx
    movl %ebp, 4(%rdi,%rcx,4)
    testq %r11, %r11
    jg .l263_1
.l263_0:
    cmpl $32, %esi
    jl .l263_3
    movl %r8d, %eax
    xorl %ecx, %ecx
.l263_4:
    movl $0, 4(%rdi,%rcx,4)
    incq %rcx
    cmpq %rcx, %rax
    jne .l263_4
.l263_3:
    addl (%rdi), %r8d
    movslq %r8d, %rax
    cmpl $1, 4(%rdi,%rax,4)
    sbbl $-1, %eax
    movl %eax, (%rdi)
    popq %rbx
    popq %rbp
    retq

__lasm_round:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movq %r8, %r14
    movq %rcx, 8(%rsp)
    movl %edx, %r13d
    movq %rsi, %r12
    movq %rdi, %r15
    movslq (%rdi), %rax
    bsrl (%rdi,%rax,4), %ecx
    shll $5, %eax
    xorl $31, %ecx
    subl %ecx, %eax
    movslq (%rsi), %rcx
    bsrl (%rsi,%rcx,4), %edx
    shll $5, %ecx
    xorl $31, %edx
    subl %ecx, %edx
    addl %eax, %edx
    js .l264_0
    movq %r12, %rdi
    movl %edx, %esi
    jmp .l264_1
.l264_0:
    movl %edx, %esi
    negl %esi
    movq %r15, %rdi
.l264_1:
    movl %edx, %ebx
    callq __lasm_raise
    addl %r13d, %ebx
    movl (%r15), %ecx
    movl (%r12), %eax
    cmpl %eax, %ecx
    cmovgl %ecx, %eax
    movl %ebx, %ebp
.l264_2:
    leal 1(%rcx), %edx
    movl %edx, (%r15)
    movslq %ecx, %rcx
    movl $0, 4(%r15,%rcx,4)
    movl (%r15), %ecx
    cmpl %eax, %ecx
    jle .l264_2
    jmp .l264_3
.l264_4:
    leal 1(%rcx), %edx
    movl %edx, (%r12)
    movslq %ecx, %rcx
    movl $0, 4(%r12,%rcx,4)
.l264_3:
    movl (%r12), %ecx
    cmpl %eax, %ecx
    jle .l264_4
    leal 1(%rax), %ecx
    testl %ecx, %ecx
    movl $1, %edx
    cmovlel %ecx, %edx
    decl %edx
    movl %edx, 4(%rsp)
    leaq -1(%rcx), %rdi
    movl %ecx, %esi
.l264_5:
    cmpl $2, %esi
    jl .l264_6
    movl %edi, %r8d
    shlq $2, %r8
    movl 4(%r15,%r8), %r9d
    decl %esi
    decq %rdi
    cmpl 4(%r12,%r8), %r9d
    je .l264_5
    jmp .l264_7
.l264_6:
    movl 4(%rsp), %esi
.l264_7:
    movslq %esi, %rdi
    movl 4(%r15,%rdi,4), %esi
    movl 4(%r12,%rdi,4), %edi
    testl %eax, %eax
    js .l264_8
    xorl %r8d, %r8d
    xorl %r10d, %r10d
    xorl %r9d, %r9d
.l264_9:
    movl 4(%r15,%r8,4), %r11d
    cmpl %edi, %esi
    jb .l264_10
    movl 4(%r12,%r8,4), %ebx
    movl %r9d, %r9d
    addq %rbx, %r9
    subq %r9, %r11
    movq %r11, %r9
    shrq $63, %r9
.l264_10:
    leal (%r10,%r11,2), %r10d
    movl %r10d, 4(%r15,%r8,4)
    shrl $31, %r11d
    incq %r8
    movl %r11d, %r10d
    cmpq %r8, %rcx
    jne .l264_9
.l264_8:
    cmpl %edi, %esi
    jae .l264_11
    leaq -1(%rcx), %rdi
    movl %ecx, %esi
.l264_12:
    cmpl $2, %esi
    jl .l264_13
    movl %edi, %r8d
    shlq $2, %r8
    movl 4(%r15,%r8), %r9d
    decl %esi
    decq %rdi
    cmpl 4(%r12,%r8), %r9d
    je .l264_12
    jmp .l264_14
.l264_11:
    movl %ebp, %r8d
    jmp .l264_15
.l264_13:
    movl 4(%rsp), %esi
.l264_14:
    testl %eax, %eax
    js .l264_16
    movslq %esi, %rdi
    movl 4(%r15,%rdi,4), %esi
    movl 4(%r12,%rdi,4), %edi
    xorl %r8d, %r8d
    xorl %r10d, %r10d
    xorl %r9d, %r9d
.l264_17:
    movl 4(%r15,%r8,4), %r11d
    cmpl %edi, %esi
    jb .l264_18
    movl 4(%r12,%r8,4), %ebx
    movl %r9d, %r9d
    addq %rbx, %r9
    subq %r9, %r11
    movq %r11, %r9
    shrq $63, %r9
.l264_18:
    leal (%r10,%r11,2), %r10d
    movl %r10d, 4(%r15,%r8,4)
    shrl $31, %r11d
    incq %r8
    movl %r11d, %r10d
    cmpq %r8, %rcx
    jne .l264_17
.l264_16:
    movl %ebp, %r8d
    decl %r8d
.l264_15:
    xorps %xmm0, %xmm0
    movups %xmm0, (%r14)
    movq 8(%rsp), %rdx
    movl 4(%rdx), %r9d
    xorl %esi, %esi
    movl %r8d, %edi
    subl %r9d, %edi
    cmovgel %esi, %edi
    addl (%rdx), %edi
    js .l264_19
    movl %r9d, 16(%rsp)
    movl %r8d, 20(%rsp)
    je .l264_20
    leaq -1(%rcx), %r8
    movl $1, %r10d
    xorl %r9d, %r9d
.l264_21:
    movl 8(%r14), %esi
    shldl $1, %esi, 12(%r14)
    movl (%r14), %r11d
    movl 4(%r14), %ebx
    shldl $1, %ebx, %esi
    movl %esi, 8(%r14)
    shldl $1, %r11d, %ebx
    movl %ebx, 4(%r14)
    leal (%r10,%r11,2), %esi
    movl %esi, (%r14)
    movq %r8, %r10
    movl %ecx, %esi
.l264_22:
    cmpl $2, %esi
    jl .l264_23
    movl %r10d, %r11d
    shlq $2, %r11
    movl 4(%r15,%r11), %ebx
    decl %esi
    decq %r10
    cmpl 4(%r12,%r11), %ebx
    je .l264_22
    jmp .l264_24
.l264_23:
    movl 4(%rsp), %esi
.l264_24:
    movslq %esi, %rsi
    movl 4(%r15,%rsi,4), %r11d
    movl 4(%r12,%rsi,4), %r13d
    testl %eax, %eax
    js .l264_25
    xorl %r10d, %r10d
    xorl %ebp, %ebp
    xorl %ebx, %ebx
.l264_26:
    movl 4(%r15,%r10,4), %esi
    cmpl %r13d, %r11d
    jb .l264_27
    movl 4(%r12,%r10,4), %edx
    movl %ebx, %ebx
    addq %rdx, %rbx
    subq %rbx, %rsi
    movq %rsi, %rbx
    shrq $63, %rbx
.l264_27:
    leal (%rbp,%rsi,2), %edx
    movl %edx, 4(%r15,%r10,4)
    shrl $31, %esi
    incq %r10
    movl %esi, %ebp
    cmpq %r10, %rcx
    jne .l264_26
.l264_25:
    xorl %r10d, %r10d
    cmpl %r13d, %r11d
    setae %r10b
    incl %r9d
    cmpl %edi, %r9d
    jl .l264_21
    jmp .l264_28
.l264_19:
    movl $34, __lasm_errno(%rip)
    movl %r9d, %eax
    jmp .l264_29
.l264_20:
    movl $1, %r10d
.l264_28:
    testl %eax, %eax
    movl 20(%rsp), %eax
    movl 16(%rsp), %edi
    js .l264_30
    xorl %edx, %edx
    xorl %esi, %esi
.l264_31:
    orl 4(%r15,%rdx,4), %esi
    incq %rdx
    cmpq %rdx, %rcx
    jne .l264_31
    jmp .l264_32
.l264_30:
    xorl %esi, %esi
.l264_32:
    cmpl %edi, %eax
    jge .l264_33
    movl %r10d, %ecx
    orl %esi, %ecx
    je .l264_34
    movl $34, __lasm_errno(%rip)
.l264_33:
    testl %r10d, %r10d
    je .l264_34
    testl %esi, %esi
    jne .l264_35
    testb $1, (%r14)
    je .l264_34
.l264_35:
    xorl %edx, %edx
.l264_36:
    incl (%r14,%rdx,4)
    jne .l264_34
    leaq 1(%rdx), %rcx
    cmpq $3, %rdx
    movq %rcx, %rdx
    jne .l264_36
.l264_34:
    movq 8(%rsp), %rdx
    movl (%rdx), %esi
    leal 31(%rsi), %ecx
    testl %esi, %esi
    cmovnsl %esi, %ecx
    sarl $5, %ecx
    movslq %ecx, %rcx
    movl (%r14,%rcx,4), %ecx
    btl %esi, %ecx
    movl %eax, %ecx
    adcl $0, %ecx
    cmpl 8(%rdx), %ecx
    jle .l264_37
    movl $34, __lasm_errno(%rip)
    movl $2147483647, %eax
    jmp .l264_29
.l264_37:
    cmpl %edi, %eax
    jge .l264_29
    movq 8(%rsp), %rax
    movl 4(%rax), %eax
.l264_29:
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

__lasm_read:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $10440, %rsp
    movl $0, (%rcx)
    movq %rdi, 32(%rcx)
    cmpq %rsi, %rdi
    jae .l265_0
    xorl %eax, %eax
    cmpb $45, (%rdi)
    sete %al
    movl %eax, 4(%rcx)
    movzbl (%rdi), %eax
    cmpl $43, %eax
    je .l265_1
    cmpl $45, %eax
    jne .l265_2
.l265_1:
    incq %rdi
    jmp .l265_2
.l265_0:
    movl $0, 4(%rcx)
.l265_2:
    cmpq %rsi, %rdi
    movq %rsi, %rbx
    cmovaq %rdi, %rbx
    movl %ebx, %eax
    subl %edi, %eax
    movb $105, %r8b
    xorl %r14d, %r14d
.l265_3:
    leaq (%rdi,%r14), %r9
    cmpq %rsi, %r9
    jae .l265_4
    movzbl (%r9), %r9d
    leal -65(%r9), %r10d
    leal 32(%r9), %r11d
    cmpl $26, %r10d
    cmovael %r9d, %r11d
    movsbl %r8b, %r8d
    cmpl %r8d, %r11d
    jne .l265_5
    movb .l265_6+1(%r14), %r8b
    incq %r14
    cmpq $8, %r14
    jne .l265_3
    movl $2, (%rcx)
    jmp .l265_7
.l265_4:
    movl %eax, %r14d
.l265_5:
    cmpl $2, %r14d
    jbe .l265_8
    movl $2, (%rcx)
    movl $3, %eax
    cmpl $8, %r14d
    jne .l265_9
.l265_7:
    movl $8, %eax
.l265_9:
    addq %rax, %rdi
.l265_10:
    movq %rdi, 32(%rcx)
.l265_11:
    addq $10440, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l265_8:
    subq %rdi, %rbx
    movb $110, %r8b
    xorl %r14d, %r14d
.l265_12:
    cmpq %r14, %rbx
    je .l265_13
    movzbl (%rdi,%r14), %r9d
    leal -65(%r9), %r10d
    leal 32(%r9), %r11d
    cmpl $26, %r10d
    cmovael %r9d, %r11d
    movsbl %r8b, %r8d
    cmpl %r8d, %r11d
    jne .l265_14
    movb .l265_15+1(%r14), %r8b
    incq %r14
    cmpq $3, %r14
    jne .l265_12
    jmp .l265_16
.l265_14:
    movl %r14d, %eax
.l265_13:
    cmpl $3, %eax
    jne .l265_17
.l265_16:
    movl $3, (%rcx)
    leaq 3(%rdi), %rax
    movq %rax, 32(%rcx)
    cmpq %rsi, %rax
    jae .l265_11
    cmpb $40, 3(%rdi)
    jne .l265_11
    leaq 4(%rdi), %rax
    cmpq %rsi, %rax
    jae .l265_11
    subq %rdi, %rsi
    addq $5, %rdi
    addq $-4, %rsi
.l265_18:
    movzbl -1(%rdi), %eax
    cmpl $95, %eax
    je .l265_19
    leal -48(%rax), %edx
    cmpl $10, %edx
    jb .l265_19
    leal -65(%rax), %r8d
    leal 32(%rax), %edx
    cmpl $26, %r8d
    cmovael %eax, %edx
    addl $-97, %edx
    cmpl $25, %edx
    ja .l265_20
.l265_19:
    incq %rdi
    decq %rsi
    jne .l265_18
    jmp .l265_11
.l265_17:
    cmpq %rsi, %rdi
    movq %rcx, 24(%rsp)
    movq %rdx, 16(%rsp)
    jae .l265_21
    cmpb $48, (%rdi)
    jne .l265_21
    leaq 1(%rdi), %r8
    xorl %ebx, %ebx
    movl $0, %eax
    cmpq %rsi, %r8
    jae .l265_22
    movzbl (%r8), %eax
.l265_22:
    leal -65(%rax), %ecx
    leal 32(%rax), %r8d
    cmpl $26, %ecx
    cmovael %eax, %r8d
    cmpl $120, %r8d
    jne .l265_23
    leaq 2(%rdi), %rcx
    xorl %eax, %eax
    cmpq %rsi, %rcx
    jae .l265_24
    xorl %ecx, %ecx
    cmpb $46, 2(%rdi)
    sete %cl
    addq %rdi, %rcx
    addq $2, %rcx
    cmpq %rsi, %rcx
    jae .l265_24
    movzbl (%rcx), %eax
    leal -48(%rax), %ebx
    cmpl $10, %ebx
    jb .l265_25
.l265_24:
    leal -65(%rax), %ecx
    leal 32(%rax), %r8d
    cmpl $26, %ecx
    cmovael %eax, %r8d
    leal -97(%r8), %eax
    addl $-87, %r8d
    cmpl $6, %eax
    movl $-1, %ebx
    cmovbl %r8d, %ebx
.l265_25:
    notl %ebx
    shrl $31, %ebx
    leaq (%rdi,%rbx,2), %rdi
    jmp .l265_23
.l265_21:
    xorl %ebx, %ebx
.l265_23:
    testl %ebx, %ebx
    movl $10, %eax
    movl $16, %r10d
    cmovel %eax, %r10d
    movl $1000000000, %eax
    movl $268435456, %r11d
    cmovel %eax, %r11d
    movl $0, 32(%rsp)
    movl $1, %r9d
    xorl %r14d, %r14d
    xorl %ecx, %ecx
    movl $0, 12(%rsp)
    xorl %r12d, %r12d
    xorl %ebp, %ebp
    xorl %r13d, %r13d
.l265_26:
    cmpq %rsi, %rdi
    jae .l265_27
    movzbl (%rdi), %edx
    testl %ebp, %ebp
    setne %r8b
    cmpl $46, %edx
    jne .l265_28
    testl %ebp, %ebp
    jne .l265_28
    movl %r14d, %edx
    movl $1, %ebp
    jmp .l265_29
.l265_27:
    testl %ebp, %ebp
    setne %r8b
    xorl %edx, %edx
.l265_30:
    movq %rbx, %r15
    testl %ebx, %ebx
    je .l265_31
    leal -65(%rdx), %ebx
    leal 32(%rdx), %eax
    cmpl $26, %ebx
    cmovael %edx, %eax
    leal -97(%rax), %edx
    cmpl $5, %edx
    ja .l265_31
    addl $-87, %eax
    movq %r15, %rbx
.l265_32:
    leal 1(%r14), %edx
    orl %eax, %r14d
    movl %edx, %r14d
    movl $0, %r15d
    cmovel %r15d, %r14d
    cmpl $11571, %r14d
    jl .l265_33
    orl 12(%rsp), %eax
    xorb $1, %r8b
    movzbl %r8b, %r8d
    addl %r8d, %ecx
    movl $1, %r13d
    movl %eax, 12(%rsp)
    jmp .l265_29
.l265_33:
    subl %ebp, %ecx
    imull %r10d, %r12d
    addl %r12d, %eax
    imull %r10d, %r9d
    movl $1, %r13d
    cmpl %r11d, %r9d
    jne .l265_34
    movl %eax, %r8d
    movl 32(%rsp), %eax
    testl %eax, %eax
    jle .l265_35
    xorl %r15d, %r15d
.l265_36:
    movl 36(%rsp,%r15,4), %edx
    imulq %r11, %rdx
    addq %r8, %rdx
    movl %edx, 36(%rsp,%r15,4)
    shrq $32, %rdx
    incq %r15
    movq %rdx, %r8
    cmpq %r15, %rax
    jne .l265_36
    jmp .l265_37
.l265_28:
    leal -48(%rdx), %eax
    cmpl $10, %eax
    jae .l265_30
    jmp .l265_32
.l265_34:
    movl %r14d, %edx
    movl %eax, %r12d
    jmp .l265_29
.l265_35:
    movq %r8, %rdx
.l265_37:
    movl $1, %r9d
    xorl %r12d, %r12d
    testq %rdx, %rdx
    je .l265_38
    leal 1(%rax), %r8d
    movl %r8d, 32(%rsp)
    cltq
    movl %edx, 36(%rsp,%rax,4)
.l265_38:
    movl %r14d, %edx
    movl $1, %r13d
.l265_29:
    incq %rdi
    movl %edx, %r14d
    jmp .l265_26
.l265_31:
    testl %r13d, %r13d
    movq 24(%rsp), %rbx
    movq 16(%rsp), %r13
    je .l265_11
    cmpl $1, %r9d
    je .l265_39
    movl %r12d, %r10d
    movl 32(%rsp), %eax
    testl %eax, %eax
    jle .l265_40
    movl %r9d, %r8d
    xorl %r11d, %r11d
.l265_41:
    movl 36(%rsp,%r11,4), %edx
    imulq %r8, %rdx
    addq %r10, %rdx
    movl %edx, 36(%rsp,%r11,4)
    shrq $32, %rdx
    incq %r11
    movq %rdx, %r10
    cmpq %r11, %rax
    jne .l265_41
    jmp .l265_42
.l265_40:
    movq %r10, %rdx
.l265_42:
    testq %rdx, %rdx
    je .l265_39
    leal 1(%rax), %r8d
    movl %r8d, 32(%rsp)
    cltq
    movl %edx, 36(%rsp,%rax,4)
.l265_39:
    cmpl $0, 12(%rsp)
    je .l265_43
    testl %r15d, %r15d
    movl $10, %eax
    movl $16, %r8d
    cmoveq %rax, %r8
    movl 32(%rsp), %eax
    movl $1, %edx
    testl %eax, %eax
    jle .l265_44
    xorl %r9d, %r9d
.l265_45:
    movl 36(%rsp,%r9,4), %r10d
    imulq %r8, %r10
    addq %rdx, %r10
    movl %r10d, 36(%rsp,%r9,4)
    movq %r10, %rdx
    shrq $32, %rdx
    incq %r9
    cmpq %r9, %rax
    jne .l265_45
    shrq $32, %r10
    je .l265_46
.l265_44:
    leal 1(%rax), %r8d
    movl %r8d, 32(%rsp)
    cltq
    movl %edx, 36(%rsp,%rax,4)
.l265_46:
    decl %ecx
.l265_43:
    xorl %ebp, %ebp
    movq %rdi, 32(%rbx)
    movl $0, %eax
    cmpq %rsi, %rdi
    jae .l265_47
    movzbl (%rdi), %eax
.l265_47:
    leal -65(%rax), %edx
    leal 32(%rax), %r8d
    cmpl $26, %edx
    cmovael %eax, %r8d
    testl %r15d, %r15d
    movl $101, %eax
    movl $112, %edx
    cmovel %eax, %edx
    cmpl %edx, %r8d
    jne .l265_48
    leaq 1(%rdi), %r10
    xorl %r9d, %r9d
    cmpq %rsi, %r10
    jae .l265_49
    movzbl (%r10), %eax
    cmpl $45, %eax
    je .l265_50
    cmpl $43, %eax
    jne .l265_49
.l265_50:
    cmpb $45, %al
    sete %r8b
    addq $2, %rdi
    movq %rdi, %r10
    jmp .l265_51
.l265_49:
    xorl %r8d, %r8d
.l265_51:
    cmpq %rsi, %r10
    jae .l265_52
    movzbl (%r10), %edi
    leal -58(%rdi), %eax
    xorl %r9d, %r9d
    cmpl $-10, %eax
    jb .l265_53
    movq %r10, %rdx
    notq %rdx
    addq %rsi, %rdx
    xorl %r9d, %r9d
.l265_54:
    movl %r9d, %r11d
    cmpl $100000000, %r9d
    leal (%r11,%r11,4), %r9d
    movsbl %dil, %edi
    leal -48(%rdi,%r9,2), %r9d
    cmovgel %r11d, %r9d
    testq %rdx, %rdx
    je .l265_55
    incq %r10
    movzbl (%r10), %edi
    movl %edi, %r11d
    addl $-48, %r11d
    decq %rdx
    cmpl $9, %r11d
    jbe .l265_54
.l265_53:
    movq %r10, %rsi
    cmpl $-10, %eax
    jb .l265_52
.l265_55:
    movq %rsi, 32(%rbx)
.l265_52:
    movl %r9d, %ebp
    negl %ebp
    testb %r8b, %r8b
    cmovel %r9d, %ebp
.l265_48:
    movl $1, (%rbx)
    movl 4(%r13), %eax
    movl %eax, 8(%rbx)
    xorps %xmm0, %xmm0
    movups %xmm0, 12(%rbx)
    cmpl $0, 32(%rsp)
    je .l265_11
    leal (,%rcx,4), %eax
    movq %r15, %rdx
    testl %edx, %edx
    cmovel %ecx, %eax
    movl %ebp, %ecx
    addl %eax, %ebp
    leal 3(%rcx,%rax), %eax
    cmovnsl %ebp, %eax
    sarl $2, %eax
    testl %edx, %edx
    movabsq $4294967297, %rcx
    movq %rcx, 5236(%rsp)
    cmovel %ebp, %eax
    addl %r14d, %eax
    movslq 8(%r13), %rcx
    imulq $1431655766, %rcx, %rcx
    movq %rcx, %rdx
    shrq $63, %rdx
    shrq $32, %rcx
    addl %edx, %ecx
    cmpl %ecx, %eax
    jle .l265_56
    movl $34, __lasm_errno(%rip)
    movl $2147483647, 8(%rbx)
    jmp .l265_11
.l265_56:
    movslq 4(%r13), %rcx
    imulq $1431655766, %rcx, %rcx
    movq %rcx, %rdx
    shrq $32, %rdx
    shrq $63, %rcx
    addl %edx, %ecx
    addl $-20, %ecx
    cmpl %ecx, %eax
    jge .l265_57
    movl $34, __lasm_errno(%rip)
    jmp .l265_11
.l265_20:
    cmpl $41, %eax
    je .l265_10
    jmp .l265_11
.l265_57:
    leaq 12(%rbx), %r14
    testl %r15d, %r15d
    jne .l265_58
    testl %ebp, %ebp
    je .l265_58
    leaq 32(%rsp), %rax
    leaq 5236(%rsp), %rdi
    cmovgq %rax, %rdi
    movl %ebp, %esi
    negl %esi
    cmovsl %ebp, %esi
    callq __lasm_fives
.l265_58:
    leaq 32(%rsp), %rdi
    leaq 5236(%rsp), %rsi
    movl %ebp, %edx
    movq %r13, %rcx
    movq %r14, %r8
    callq __lasm_round
    movl %eax, 8(%rbx)
    jmp .l265_11
    .section .rodata
.l265_6:
    .asciz "infinity"
.l265_15:
    .asciz "nan"
    .balign 4

strtof:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    subq $40, %rsp
    movq %rsi, %rbx
    movq %rdi, %r14
    leaq -1(%rdi), %r15
.l266_0:
    movzbl 1(%r15), %edi
    incq %r15
    callq isspace
    testl %eax, %eax
    jne .l266_0
    movq %rsp, %r12
    movl $__lasm_formats, %edx
    movq %r15, %rdi
    movq $-1, %rsi
    movq %r12, %rcx
    callq __lasm_read
    movl (%r12), %ecx
    testq %rbx, %rbx
    je .l266_1
    testl %ecx, %ecx
    je .l266_2
    movq 32(%rsp), %r14
.l266_2:
    movq %r14, (%rbx)
.l266_1:
    movl $2139095040, %eax
    cmpl $1, %ecx
    jg .l266_3
    testl %ecx, %ecx
    je .l266_4
    cmpl $1, %ecx
    jne .l266_5
    movl 8(%rsp), %ecx
    cmpl $2147483647, %ecx
    je .l266_6
    shll $23, %ecx
    movl 12(%rsp), %eax
    addl %ecx, %eax
    addl $1056964608, %eax
    jmp .l266_6
.l266_3:
    cmpl $2, %ecx
    je .l266_6
    cmpl $3, %ecx
    jne .l266_5
    movl $2143289344, %eax
    jmp .l266_6
.l266_5:
    xorl %eax, %eax
.l266_6:
    movl 4(%rsp), %ecx
    shll $31, %ecx
    orl %eax, %ecx
    movd %ecx, %xmm0
.l266_7:
    addq $40, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq
.l266_4:
    pxor %xmm0, %xmm0
    jmp .l266_7

strtod:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    subq $40, %rsp
    movq %rsi, %rbx
    movq %rdi, %r14
    leaq -1(%rdi), %r15
.l267_0:
    movzbl 1(%r15), %edi
    incq %r15
    callq isspace
    testl %eax, %eax
    jne .l267_0
    movq %rsp, %r12
    movl $__lasm_formats+12, %edx
    movq %r15, %rdi
    movq $-1, %rsi
    movq %r12, %rcx
    callq __lasm_read
    movl (%r12), %ecx
    testq %rbx, %rbx
    je .l267_1
    testl %ecx, %ecx
    je .l267_2
    movq 32(%rsp), %r14
.l267_2:
    movq %r14, (%rbx)
.l267_1:
    movabsq $9218868437227405312, %rax
    cmpl $1, %ecx
    jg .l267_3
    testl %ecx, %ecx
    je .l267_4
    cmpl $1, %ecx
    jne .l267_5
    movl 8(%rsp), %ecx
    cmpl $2147483647, %ecx
    je .l267_6
    addl $1022, %ecx
    shlq $52, %rcx
    addq 12(%rsp), %rcx
    movq %rcx, %rax
    jmp .l267_6
.l267_3:
    cmpl $2, %ecx
    je .l267_6
    cmpl $3, %ecx
    jne .l267_5
    movabsq $9221120237041090560, %rax
    jmp .l267_6
.l267_5:
    xorl %eax, %eax
.l267_6:
    movl 4(%rsp), %ecx
    shlq $63, %rcx
    orq %rax, %rcx
    movq %rcx, %xmm0
.l267_7:
    addq $40, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq
.l267_4:
    pxor %xmm0, %xmm0
    jmp .l267_7

strtold:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    subq $56, %rsp
    movq %rsi, %rbx
    movq %rdi, %r14
    leaq -1(%rdi), %r15
.l268_0:
    movzbl 1(%r15), %edi
    incq %r15
    callq isspace
    testl %eax, %eax
    jne .l268_0
    leaq 16(%rsp), %r12
    movl $__lasm_formats+24, %edx
    movq %r15, %rdi
    movq $-1, %rsi
    movq %r12, %rcx
    callq __lasm_read
    movl (%r12), %eax
    testq %rbx, %rbx
    je .l268_1
    testl %eax, %eax
    je .l268_2
    movq 48(%rsp), %r14
.l268_2:
    movq %r14, (%rbx)
.l268_1:
    fldz
    testl %eax, %eax
    je .l268_3
    fstp %st(0)
    movl $0, 8(%rsp)
    movq $0, (%rsp)
    cmpl $1, %eax
    jne .l268_4
    movl 24(%rsp), %ecx
    cmpl $2147483647, %ecx
    jne .l268_5
.l268_4:
    xorl %ecx, %ecx
    cmpl $3, %eax
    sete %cl
    orl $-2, %ecx
    shll $30, %ecx
    movl %ecx, 4(%rsp)
    movl $32767, %eax
    jmp .l268_6
.l268_5:
    movl 28(%rsp), %eax
    movl 32(%rsp), %edx
    movl %eax, (%rsp)
    movl 36(%rsp), %eax
    movl %eax, %esi
    shll $31, %esi
    orl %edx, %esi
    movl %esi, 4(%rsp)
    shldl $1, %edx, %eax
    addl %ecx, %eax
    addl $16382, %eax
.l268_6:
    movl 20(%rsp), %ecx
    shll $15, %ecx
    orl %eax, %ecx
    movl %ecx, 8(%rsp)
    fldt (%rsp)
.l268_3:
    addq $56, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq

atof:
    xorl %esi, %esi
    jmp strtod

__lasm_float_text:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movq %rdi, %rbx
    xorl %ebp, %ebp
    movb $1, %r12b
    movl $101, %r15d
    testq %rsi, %rsi
    je .l270_0
    movq %rsi, %r14
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l270_1
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l270_2
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l270_3
.l270_0:
    xorl %r13d, %r13d
    jmp .l270_4
.l270_1:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    jne .l270_3
    jmp .l270_5
.l270_2:
    movq %rbx, %rdi
    callq *%rax
    testl %eax, %eax
    js .l270_5
.l270_3:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
    cmpl $45, %ecx
    je .l270_6
    cmpl $43, %ecx
    jne .l270_7
.l270_6:
    movq 8(%rbx), %rax
    incq %rax
    movq %rax, 8(%rbx)
    xorl %esi, %esi
    decq %r14
    je .l270_8
    movq 40(%rbx), %rcx
    testq %rcx, %rcx
    je .l270_9
    cmpq 16(%rbx), %rax
    jae .l270_10
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    jmp .l270_11
.l270_8:
    xorl %r13d, %r13d
    jmp .l270_12
.l270_9:
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    testl %eax, %eax
    je .l270_13
.l270_11:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
.l270_7:
    cmpl $48, %ecx
    je .l270_14
    cmpl $110, %ecx
    je .l270_15
    cmpl $105, %ecx
    jne .l270_5
    leaq -3(%r14), %r12
    movb $105, %bpl
    xorl %r15d, %r15d
.l270_16:
    movl $0, %eax
    cmpq %r15, %r14
    je .l270_17
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l270_18
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l270_19
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l270_17
.l270_18:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l270_20
.l270_17:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
.l270_21:
    movsbl %bpl, %eax
    cmpl %eax, %ecx
    jne .l270_22
    movq 8(%rbx), %rax
    incq %rax
    movq %rax, 8(%rbx)
    movb .l270_23+1(%r15), %bpl
    incq %r15
    cmpq $3, %r15
    jne .l270_16
    jmp .l270_24
.l270_19:
    movq %rbx, %rdi
    callq *%rax
    testl %eax, %eax
    jns .l270_17
.l270_20:
    xorl %ecx, %ecx
    jmp .l270_21
.l270_15:
    leaq -3(%r14), %rax
    movq %rax, 8(%rsp)
    movq %r14, %r12
    negq %r12
    movb $110, %r15b
    movq $-3, %r13
    xorl %ebp, %ebp
.l270_25:
    leaq (%r12,%r13), %rcx
    movl $0, %eax
    cmpq $-3, %rcx
    je .l270_26
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l270_27
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l270_28
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l270_26
.l270_27:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l270_29
.l270_26:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
.l270_30:
    movsbl %r15b, %eax
    cmpl %eax, %ecx
    jne .l270_31
    incq 8(%rbx)
    decq %r14
    movb .l270_32+4(%r13), %r15b
    testb %r15b, %r15b
    sete %bpl
    incq %r13
    jne .l270_25
    jmp .l270_33
.l270_28:
    movq %rbx, %rdi
    callq *%rax
    testl %eax, %eax
    jns .l270_26
.l270_29:
    xorl %ecx, %ecx
    jmp .l270_30
.l270_14:
    movq 8(%rbx), %rax
    incq %rax
    movq %rax, 8(%rbx)
    movq %r14, %r13
    decq %r13
    je .l270_34
    movq 40(%rbx), %rcx
    testq %rcx, %rcx
    je .l270_35
    cmpq 16(%rbx), %rax
    jae .l270_36
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    jmp .l270_37
.l270_10:
    movq %rbx, %rdi
    callq *%rcx
    xorl %esi, %esi
    testl %eax, %eax
    jns .l270_11
.l270_13:
    movq %r14, %r13
    jmp .l270_12
.l270_22:
    xorl %esi, %esi
    jmp .l270_38
.l270_33:
    movq 8(%rsp), %r14
.l270_31:
    cmpq $-1, %r14
.l270_39:
    setne %al
    andb %bpl, %al
    movzbl %al, %esi
    jmp .l270_38
.l270_24:
    xorl %esi, %esi
    cmpq $2, %r14
    je .l270_38
    cmpq $3, %r14
    je .l270_40
    movq 40(%rbx), %rcx
    testq %rcx, %rcx
    je .l270_41
    cmpq 16(%rbx), %rax
    jae .l270_42
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %esi
    jmp .l270_40
.l270_34:
    xorl %eax, %eax
    jmp .l270_37
.l270_35:
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    testl %eax, %eax
    je .l270_43
.l270_37:
    leal -65(%rax), %ecx
    leal 32(%rax), %edx
    cmpl $26, %ecx
    cmovael %eax, %edx
    movl $1, %esi
    cmpl $120, %edx
    jne .l270_12
    incq 8(%rbx)
    addq $-2, %r14
    xorl %r12d, %r12d
    movl $112, %r15d
.l270_5:
    movq %r14, %r13
.l270_4:
    xorl %esi, %esi
.l270_12:
    movl %r15d, 20(%rsp)
    xorl %r15d, %r15d
.l270_44:
    xorl %eax, %eax
    movq %r13, %r14
    subq %r15, %r14
    je .l270_45
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l270_46
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l270_47
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l270_45
.l270_46:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l270_48
.l270_45:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
    leal -48(%rcx), %eax
    cmpl $10, %eax
    jae .l270_49
    jmp .l270_50
.l270_47:
    movq %rbx, %rdi
    movq %rbp, 8(%rsp)
    movq %rbx, %rbp
    movq %r13, %rbx
    movl %r12d, %r13d
    movq %rsi, %r12
    callq *%rax
    movq %r12, %rsi
    movl %r13d, %r12d
    movq %rbx, %r13
    movq %rbp, %rbx
    movq 8(%rsp), %rbp
    testl %eax, %eax
    jns .l270_45
.l270_48:
    xorl %ecx, %ecx
.l270_49:
    testb %r12b, %r12b
    jne .l270_51
    leal -65(%rcx), %eax
    leal 32(%rcx), %edx
    cmpl $26, %eax
    cmovael %ecx, %edx
    addl $-97, %edx
    cmpl $6, %edx
    jae .l270_51
.l270_50:
    movl $1, %esi
    movl %ebp, %eax
    jmp .l270_52
.l270_51:
    cmpl $46, %ecx
    jne .l270_53
    movl $1, %eax
    testl %ebp, %ebp
    jne .l270_53
.l270_52:
    incq 8(%rbx)
    incq %r15
    movl %eax, %ebp
    jmp .l270_44
.l270_53:
    testl %esi, %esi
    je .l270_38
    cmpl 20(%rsp), %ecx
    jne .l270_38
    movq 8(%rbx), %rax
    incq %rax
    movq %rax, 8(%rbx)
    decq %r13
    subq %r15, %r13
    jne .l270_54
    xorl %r13d, %r13d
    jmp .l270_55
.l270_54:
    movq 40(%rbx), %rcx
    testq %rcx, %rcx
    je .l270_56
    cmpq 16(%rbx), %rax
    jae .l270_57
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    jmp .l270_58
.l270_56:
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    testl %eax, %eax
    jne .l270_58
    jmp .l270_55
.l270_57:
    movq %rbx, %rdi
    movq %rsi, %r15
    callq *%rcx
    movq %r15, %rsi
    testl %eax, %eax
    js .l270_55
.l270_58:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
    cmpl $43, %ecx
    je .l270_59
    cmpl $45, %ecx
    jne .l270_55
.l270_59:
    incq 8(%rbx)
    addq $-2, %r14
    movq %r14, %r13
    jmp .l270_55
.l270_60:
    incq 8(%rbx)
.l270_55:
    xorl %eax, %eax
    subq $1, %r13
    jb .l270_61
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l270_62
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l270_63
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l270_61
.l270_62:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    jne .l270_61
    jmp .l270_38
.l270_63:
    movq %rbx, %rdi
    movq %rsi, %r14
    callq *%rax
    movq %r14, %rsi
    testl %eax, %eax
    js .l270_38
.l270_61:
    leal -65(%rax), %ecx
    leal 32(%rax), %edx
    cmpl $26, %ecx
    cmovael %eax, %edx
    addl $-48, %edx
    cmpl $9, %edx
    jbe .l270_60
.l270_38:
    movl %esi, %eax
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l270_36:
    movq %rbx, %rdi
    callq *%rcx
    testl %eax, %eax
    jns .l270_37
.l270_43:
    movl $1, %esi
    jmp .l270_12
.l270_41:
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %esi
    testl %esi, %esi
    je .l270_64
.l270_40:
    leal -65(%rsi), %eax
    leal 32(%rsi), %ecx
    cmpl $26, %eax
    cmovael %esi, %ecx
    movl $1, %esi
    cmpl $105, %ecx
    jne .l270_38
    leaq -8(%r14), %rax
    movq %rax, 8(%rsp)
    negq %r14
    movb $105, %r15b
    movl $3, %r13d
    xorl %ebp, %ebp
.l270_65:
    movq %r14, %rcx
    movl $0, %eax
    addq %r13, %rcx
    je .l270_66
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l270_67
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l270_68
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l270_66
.l270_67:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l270_69
.l270_66:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
.l270_70:
    movsbl %r15b, %eax
    cmpl %eax, %ecx
    jne .l270_71
    incq 8(%rbx)
    decq %r12
    movb .l270_72-2(%r13), %r15b
    testb %r15b, %r15b
    sete %bpl
    incq %r13
    cmpq $8, %r13
    jne .l270_65
    jmp .l270_73
.l270_68:
    movq %rbx, %rdi
    callq *%rax
    testl %eax, %eax
    jns .l270_66
.l270_69:
    xorl %ecx, %ecx
    jmp .l270_70
.l270_73:
    movq 8(%rsp), %r12
.l270_71:
    cmpq $-1, %r12
    jmp .l270_39
.l270_42:
    movq %rbx, %rdi
    callq *%rcx
    movl %eax, %esi
    testl %eax, %eax
    jns .l270_40
.l270_64:
    movl $1, %esi
    jmp .l270_38
    .section .rodata
.l270_23:
    .asciz "inf"
.l270_32:
    .asciz "nan"
.l270_72:
    .asciz "inity"
    .balign 4

__lasm_scan:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $152, %rsp
    movq %rsi, %rbp
    movb (%rsi), %sil
    testb %sil, %sil
    je .l271_0
    movq %rdi, %r15
    movq %rdx, 88(%rsp)
    movl %ecx, 100(%rsp)
    xorl %r14d, %r14d
.l271_1:
    movzbl %sil, %edi
    callq isspace
    testl %eax, %eax
    je .l271_2
.l271_3:
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l271_4
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l271_5
    movq (%r15), %rax
    movzbl (%rax,%rcx), %edi
    jmp .l271_6
.l271_4:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    cmpl $1, %eax
    movl $0, %edi
    sbbl %edi, %edi
    orl %eax, %edi
    jmp .l271_6
.l271_5:
    movq %r15, %rdi
    callq *%rax
    movl %eax, %edi
.l271_6:
    callq isspace
    testl %eax, %eax
    je .l271_7
    incq 8(%r15)
    jmp .l271_3
.l271_2:
    movb (%rbp), %al
    cmpb $37, %al
    jne .l271_8
    movb 1(%rbp), %cl
    xorl %eax, %eax
    movb %cl, 14(%rsp)
    cmpb $42, %cl
    sete %al
    leaq (%rax,%rbp), %rbx
    incq %rbx
    movsbl (%rbx), %eax
    movl %eax, %ecx
    addl $-48, %ecx
    cmpl $9, %ecx
    movl $66689, %edi
    movq %r14, 16(%rsp)
    ja .l271_9
    xorl %r12d, %r12d
.l271_10:
    leaq (%r12,%r12,4), %rcx
    movsbq %al, %rax
    leaq (%rax,%rcx,2), %r12
    addq $-48, %r12
    movsbl 1(%rbx), %eax
    incq %rbx
    movl %eax, %ecx
    addl $-48, %ecx
    cmpl $10, %ecx
    jb .l271_10
    jmp .l271_11
.l271_8:
    movq 40(%r15), %rcx
    testq %rcx, %rcx
    je .l271_12
    movq 8(%r15), %rdx
    cmpq 16(%r15), %rdx
    jae .l271_13
    movq (%r15), %rcx
    movzbl (%rcx,%rdx), %ecx
    jmp .l271_14
.l271_9:
    xorl %r12d, %r12d
.l271_11:
    leaq 1(%rbx), %rbp
    addq $2, %rbx
    movl $4, %r13d
    movl $0, 40(%rsp)
.l271_15:
    movzbl %al, %edx
    leal -106(%rdx), %esi
    cmpl $16, %esi
    ja .l271_16
    movl $8, %ecx
    btl %esi, %edi
    jae .l271_17
.l271_18:
    movb (%rbp), %al
    incq %rbp
    incq %rbx
    movl %ecx, %r13d
    jmp .l271_15
.l271_17:
    cmpl $2, %esi
    jne .l271_19
    incl 40(%rsp)
    jmp .l271_18
.l271_19:
    cmpl $4, %esi
    je .l271_20
.l271_16:
    cmpl $76, %edx
    je .l271_21
    cmpl $104, %edx
    jne .l271_22
    movl %r13d, %ecx
    shrl $31, %ecx
    addl %r13d, %ecx
    sarl %ecx
    jmp .l271_18
.l271_21:
    movl $16, %ecx
    jmp .l271_18
.l271_20:
    decq %rbp
    cmpb $42, 14(%rsp)
    jne .l271_23
    movq 16(%rsp), %r14
    jmp .l271_7
.l271_22:
    movsbl %al, %edx
    andb $-17, %al
    movl %edx, %ecx
    orl $32, %ecx
    cmpb $67, %al
    movq %rcx, 48(%rsp)
    cmovel %ecx, %edx
    movl $1, %eax
    movl 40(%rsp), %ecx
    cmovel %eax, %ecx
    movl %ecx, 40(%rsp)
    movq %rdx, 24(%rsp)
    cmpl $91, %edx
    je .l271_24
    cmpl $99, 24(%rsp)
    je .l271_24
    jmp .l271_25
.l271_26:
    incq 8(%r15)
.l271_25:
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l271_27
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l271_28
    movq (%r15), %rax
    movzbl (%rax,%rcx), %edi
    jmp .l271_29
.l271_27:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    cmpl $1, %eax
    movl $0, %edi
    sbbl %edi, %edi
    orl %eax, %edi
    jmp .l271_29
.l271_28:
    movq %r15, %rdi
    callq *%rax
    movl %eax, %edi
.l271_29:
    callq isspace
    testl %eax, %eax
    jne .l271_26
.l271_24:
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l271_30
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l271_31
    movq (%r15), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l271_32
.l271_12:
    movq (%r15), %rcx
    movq 8(%r15), %rdx
    movzbl (%rcx,%rdx), %edx
    cmpl $1, %edx
    movl $0, %ecx
    sbbl %ecx, %ecx
    orl %edx, %ecx
    jmp .l271_14
.l271_13:
    movq %r15, %rdi
    callq *%rcx
    movl %eax, %ecx
    movb (%rbp), %al
.l271_14:
    movzbl %al, %eax
    cmpl %eax, %ecx
    jne .l271_33
    incq 8(%r15)
    jmp .l271_7
.l271_23:
    movq 88(%rsp), %rdx
    movl (%rdx), %ecx
    cmpq $40, %rcx
    movq 16(%rsp), %r14
    ja .l271_34
    movq %rcx, %rax
    addq 16(%rdx), %rax
    addl $8, %ecx
    movl %ecx, (%rdx)
    jmp .l271_35
.l271_30:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    jne .l271_32
    jmp .l271_36
.l271_31:
    movq %r15, %rdi
    callq *%rax
    testl %eax, %eax
    js .l271_36
.l271_32:
    leaq -1(%rbp), %rcx
    movq %rcx, 32(%rsp)
    movq 24(%rsp), %rcx
    cmpl $37, %ecx
    jne .l271_37
    cmpl $37, %eax
    jne .l271_38
    incq 8(%r15)
.l271_39:
    movq 16(%rsp), %r14
    movq 32(%rsp), %rbp
    jmp .l271_7
.l271_37:
    cmpl $99, %ecx
    movl $2147483647, %esi
    movl $1, %eax
    cmoveq %rax, %rsi
    testq %r12, %r12
    cmovneq %r12, %rsi
    leal -91(%rcx), %eax
    cmpl $24, %eax
    ja .l271_40
    movl $16777473, %ecx
    btl %eax, %ecx
    jae .l271_40
    cmpb $42, 14(%rsp)
    jne .l271_41
    xorl %r11d, %r11d
    movq 24(%rsp), %r13
    jmp .l271_42
.l271_34:
    movq 8(%rdx), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%rdx)
.l271_35:
    movq (%rax), %rax
    movq 8(%r15), %rdx
    cmpl $0, 48(%r15)
    je .l271_43
    testq %rdx, %rdx
    je .l271_43
    movq (%r15), %rsi
    xorl %edi, %edi
    movq %rdx, %rcx
.l271_44:
    movb (%rsi,%rdi), %r8b
    andb $-64, %r8b
    xorl %r9d, %r9d
    cmpb $-128, %r8b
    sete %r9b
    subq %r9, %rcx
    incq %rdi
    cmpq %rdi, %rdx
    jne .l271_44
    jmp .l271_45
.l271_43:
    movq %rdx, %rcx
.l271_45:
    cmpl $8, %r13d
    movl $8, %edx
    cmovgel %edx, %r13d
    cmpl $2, %r13d
    je .l271_46
    cmpl $4, %r13d
    je .l271_47
    cmpl $8, %r13d
    jne .l271_48
    movq %rcx, (%rax)
    jmp .l271_7
.l271_41:
    movq 88(%rsp), %rdx
    movl (%rdx), %ecx
    cmpq $40, %rcx
    ja .l271_49
    movq %rcx, %rax
    addq 16(%rdx), %rax
    addl $8, %ecx
    movl %ecx, (%rdx)
    jmp .l271_50
.l271_47:
    movl %ecx, (%rax)
    jmp .l271_7
.l271_46:
    movw %cx, (%rax)
    jmp .l271_7
.l271_48:
    movb %cl, (%rax)
    jmp .l271_7
.l271_40:
    movq 24(%rsp), %rcx
    leal -65(%rcx), %eax
    cmpl $26, %eax
    movq 48(%rsp), %rbx
    cmovael %ecx, %ebx
    leal -97(%rbx), %eax
    cmpl $23, %eax
    ja .l271_38
    movl $9486602, %ecx
    btl %eax, %ecx
    jae .l271_51
    cmpl $8, %r13d
    movl $8, %eax
    cmovgel %eax, %r13d
    cmpl $100, %ebx
    sete %r8b
    cmpl $105, %ebx
    sete 40(%rsp)
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l271_52
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l271_53
    movq (%r15), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l271_54
.l271_49:
    movq 8(%rdx), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%rdx)
.l271_50:
    movq 24(%rsp), %r13
    movq (%rax), %r11
.l271_42:
    cmpl $91, %r13d
    jne .l271_55
    xorl %eax, %eax
    cmpb $94, (%rbp)
    sete %al
    movb (%rbp,%rax), %cl
    movq %rbp, 32(%rsp)
.l271_56:
    testb %cl, %cl
    je .l271_38
    movq 32(%rsp), %rdx
    movb 1(%rdx,%rax), %cl
    incq %rdx
    movq %rdx, 32(%rsp)
    cmpb $93, %cl
    jne .l271_56
    addq %rax, 32(%rsp)
.l271_55:
    movq $0, 104(%rsp)
    movb $1, %al
    movl %eax, 48(%rsp)
.l271_57:
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l271_58
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l271_59
    movq (%r15), %rax
    movzbl (%rax,%rcx), %r12d
    jmp .l271_60
.l271_58:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    cmpl $1, %eax
    movl $0, %r12d
    sbbl %r12d, %r12d
    orl %eax, %r12d
    jmp .l271_60
.l271_59:
    movq %r15, %rdi
    movq %rsi, %r12
    movq %r11, %r13
    callq *%rax
    movq %r13, %r11
    movq 24(%rsp), %r13
    movq %r12, %rsi
    movl %eax, %r12d
.l271_60:
    cmpl $0, 48(%r15)
    je .l271_61
    testl %r12d, %r12d
    js .l271_61
    movl %r12d, %eax
    andl $192, %eax
    cmpl $128, %eax
    jne .l271_62
    xorl %r14d, %r14d
    jmp .l271_63
.l271_61:
    testl %r12d, %r12d
    js .l271_64
.l271_62:
    testq %rsi, %rsi
    je .l271_64
    cmpl $115, %r13d
    jne .l271_65
    movl %r12d, %edi
    movq %rsi, %r13
    movq %r11, %r14
    callq isspace
    movq %r14, %r11
    movq %r13, %rsi
    movq 24(%rsp), %r13
    movq $-1, %r14
    testl %eax, %eax
    je .l271_63
    jmp .l271_64
.l271_65:
    movq $-1, %r14
    cmpl $91, %r13d
    jne .l271_63
    movb (%rbp), %al
    xorl %ecx, %ecx
    cmpb $94, %al
    sete %cl
    leaq (%rcx,%rbp), %rdx
    cmpq 32(%rsp), %rdx
    jae .l271_66
    movq %rbx, %r10
    movq %rdx, %rdi
.l271_67:
    movzbl -1(%r10,%rcx), %r8d
    cmpl $45, %r8d
    jne .l271_68
    cmpq %rdx, %rdi
    jbe .l271_68
    leaq (%r10,%rcx), %r9
    cmpq 32(%rsp), %r9
    jae .l271_68
    movzbl -2(%r10,%rcx), %r8d
    cmpl %r8d, %r12d
    jl .l271_69
    movzbl (%r9), %r8d
    cmpl %r8d, %r12d
    ja .l271_69
    jmp .l271_70
.l271_68:
    cmpl %r8d, %r12d
    je .l271_70
.l271_69:
    incq %rdi
    incq %r10
    cmpq 32(%rsp), %rdi
    jb .l271_67
.l271_66:
    cmpb $94, %al
    movq $-1, %r14
    je .l271_63
    jmp .l271_64
.l271_70:
    cmpb $94, %al
    movq $-1, %r14
    je .l271_64
.l271_63:
    testq %r11, %r11
    je .l271_71
    cmpl $0, 40(%rsp)
    je .l271_72
    movq %rsi, %r13
    movb %r12b, 64(%rsp)
    movl $1, %edx
    movq %r11, %rdi
    leaq 64(%rsp), %rsi
    leaq 104(%rsp), %rcx
    movq %r11, %r12
    callq mbrtowc
    cmpq $-1, %rax
    je .l271_73
    shrq $61, %rax
    notl %eax
    andl $4, %eax
    addq %rax, %r12
    movq %r13, %rsi
    movq 24(%rsp), %r13
    movq %r12, %r11
    jmp .l271_74
.l271_71:
    xorl %r11d, %r11d
    jmp .l271_74
.l271_72:
    movb %r12b, (%r11)
    incq %r11
.l271_74:
    addq %r14, %rsi
    incq 8(%r15)
    movl $0, 48(%rsp)
    jmp .l271_57
.l271_64:
    movl $1, %edx
    testb $1, 48(%rsp)
    je .l271_75
    movq 16(%rsp), %r14
    movl %r14d, %eax
    jmp .l271_76
.l271_75:
    cmpl $99, %r13d
    movq 32(%rsp), %rbp
    je .l271_77
    testq %r11, %r11
    je .l271_77
    cmpl $0, 40(%rsp)
    je .l271_78
    movl $0, (%r11)
    jmp .l271_77
.l271_73:
    movq 16(%rsp), %r14
    cmpl $1, %r14d
    movl $0, %eax
    sbbl %eax, %eax
    orl %r14d, %eax
    movl $1, %edx
    jmp .l271_76
.l271_51:
    movl $113, %ecx
    btl %eax, %ecx
    jae .l271_38
    movq 8(%r15), %r12
    movq %r15, %rdi
    callq __lasm_float_text
    testl %eax, %eax
    je .l271_38
    cmpb $42, 14(%rsp)
    je .l271_39
    xorl %eax, %eax
    cmpl $0, 40(%rsp)
    setne %al
    cmpl $16, %r13d
    movl $2, %ecx
    cmoveq %rcx, %rax
    movq (%r15), %rsi
    addq %rsi, %r12
    addq 8(%r15), %rsi
    leaq (%rax,%rax,2), %rax
    leaq __lasm_formats(,%rax,4), %rdx
    movq %r12, %rdi
    leaq 104(%rsp), %rcx
    callq __lasm_read
    movq 88(%rsp), %rdx
    movl (%rdx), %ecx
    cmpq $40, %rcx
    movq 32(%rsp), %rbp
    ja .l271_79
    movq %rcx, %rax
    addq 16(%rdx), %rax
    addl $8, %ecx
    movl %ecx, (%rdx)
    jmp .l271_80
.l271_52:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l271_81
.l271_54:
    leal -65(%rax), %ecx
    leal 32(%rax), %ebp
    cmpl $26, %ecx
    cmovael %eax, %ebp
    jmp .l271_82
.l271_53:
    movq %r15, %rdi
    movq %rsi, %r14
    movl %r8d, %ebp
    callq *%rax
    movl %ebp, %r8d
    movq %r14, %rsi
    testl %eax, %eax
    jns .l271_54
.l271_81:
    xorl %ebp, %ebp
.l271_82:
    xorl %edi, %edi
    cmpl $105, %ebx
    je .l271_83
    movl $8, %edi
    cmpl $111, %ebx
    je .l271_83
    movl %ebx, %eax
    andl $-9, %eax
    movl $16, %edi
    cmpl $112, %eax
    je .l271_83
    xorl %eax, %eax
    cmpl $98, %ebx
    setne %al
    leal 2(,%rax,8), %edi
.l271_83:
    cmpl $45, %ebp
    movl %ebp, 60(%rsp)
    je .l271_84
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l271_85
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l271_86
    movq (%r15), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l271_87
.l271_78:
    movb $0, (%r11)
.l271_77:
    xorl %eax, %eax
    cmpb $42, 14(%rsp)
    setne %al
    movq 16(%rsp), %r14
    addl %eax, %r14d
    movl $4, %edx
    movl 84(%rsp), %eax
    jmp .l271_88
.l271_85:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    jne .l271_87
    jmp .l271_89
.l271_86:
    movl %edi, 24(%rsp)
    movq %r15, %rdi
    movq %rsi, %r14
    movl %r8d, %r12d
    callq *%rax
    movl %r12d, %r8d
    movl 24(%rsp), %edi
    movq %r14, %rsi
    testl %eax, %eax
    js .l271_89
.l271_87:
    leal -65(%rax), %ecx
    leal 32(%rax), %edx
    cmpl $26, %ecx
    cmovael %eax, %edx
    cmpl $43, %edx
    jne .l271_89
.l271_84:
    incq 8(%r15)
    decq %rsi
    je .l271_90
.l271_89:
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l271_91
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l271_92
    movq (%r15), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l271_93
.l271_91:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    jne .l271_93
    jmp .l271_94
.l271_90:
    xorl %eax, %eax
    xorl %esi, %esi
    jmp .l271_93
.l271_92:
    movl %edi, %r12d
    movq %r15, %rdi
    movq %rsi, %r14
    movl %r8d, %ebp
    callq *%rax
    movl %ebp, %r8d
    movl 60(%rsp), %ebp
    movl %r12d, %edi
    movq %r14, %rsi
    testl %eax, %eax
    js .l271_94
.l271_93:
    leal -65(%rax), %ecx
    leal 32(%rax), %edx
    cmpl $26, %ecx
    cmovael %eax, %edx
    cmpl $48, %edx
    jne .l271_94
    movq 8(%r15), %rax
    incq %rax
    movq %rax, 8(%r15)
    movq %rsi, %r14
    decq %r14
    je .l271_95
    movq 40(%r15), %rcx
    testq %rcx, %rcx
    je .l271_96
    cmpq 16(%r15), %rax
    jae .l271_97
    movq (%r15), %rcx
    movzbl (%rcx,%rax), %eax
    jmp .l271_98
.l271_94:
    testl %edi, %edi
    movl $10, %eax
    cmovel %eax, %edi
    xorl %r9d, %r9d
    jmp .l271_99
.l271_95:
    xorl %eax, %eax
    jmp .l271_98
.l271_79:
    movq 8(%rdx), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%rdx)
.l271_80:
    movq (%rax), %rax
    cmpl $16, %r13d
    jne .l271_100
    movl $0, 72(%rsp)
    movq $0, 64(%rsp)
    movl 104(%rsp), %ecx
    testl %ecx, %ecx
    je .l271_101
    cmpl $1, %ecx
    movq 16(%rsp), %r14
    jne .l271_102
    movl 112(%rsp), %edx
    cmpl $2147483647, %edx
    jne .l271_103
.l271_102:
    xorl %edx, %edx
    cmpl $3, %ecx
    sete %dl
    orl $-2, %edx
    shll $30, %edx
    movl %edx, 68(%rsp)
    movl $32767, %ecx
    jmp .l271_104
.l271_100:
    movl 104(%rsp), %edx
    cmpl $0, 40(%rsp)
    je .l271_105
    cmpl $3, %edx
    movq 16(%rsp), %r14
    je .l271_106
    movabsq $9218868437227405312, %rcx
    cmpl $2, %edx
    je .l271_107
    cmpl $1, %edx
    jne .l271_108
    movl 112(%rsp), %edx
    cmpl $2147483647, %edx
    je .l271_107
    addl $1022, %edx
    shlq $52, %rdx
    addq 116(%rsp), %rdx
    movq %rdx, %rcx
    jmp .l271_107
.l271_96:
    movq (%r15), %rcx
    movzbl (%rcx,%rax), %eax
    testl %eax, %eax
    jne .l271_98
    jmp .l271_109
.l271_97:
    movl %edi, 24(%rsp)
    movq %r15, %rdi
    movb %r8b, 15(%rsp)
    movq %rsi, %r12
    callq *%rcx
    movl 24(%rsp), %edi
    movq %r12, %rsi
    movb 15(%rsp), %r8b
    movl 60(%rsp), %ebp
    testl %eax, %eax
    js .l271_109
.l271_98:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
    testb $10, %dil
    jne .l271_110
    cmpl $120, %ecx
    jne .l271_110
    incq 8(%r15)
    addq $-2, %rsi
    movl $16, %edi
    jmp .l271_111
.l271_110:
    cmpl $7, %edi
    ja .l271_109
    cmpl $0, 100(%rsp)
    je .l271_109
    cmpl $98, %ecx
    jne .l271_109
    incq 8(%r15)
    addq $-2, %rsi
    movl $2, %edi
.l271_111:
    movl $1, %r9d
.l271_99:
    movq %rsi, %r14
.l271_112:
    cmpl $105, %ebx
    je .l271_113
    movq $-1, %r12
    cmpl $100, %ebx
    jne .l271_114
.l271_113:
    movabsq $9223372036854775807, %rax
    leaq 1(%rax), %r12
    cmpl $45, %ebp
    cmovneq %rax, %r12
.l271_114:
    movq %rbx, 48(%rsp)
    orb 40(%rsp), %r8b
    movb %r8b, 15(%rsp)
    movl %edi, %r8d
    xorl %ebp, %ebp
    xorl %ebx, %ebx
    movl %edi, 24(%rsp)
    movq %r8, 144(%rsp)
.l271_115:
    movl $0, %eax
    subq $1, %r14
    jb .l271_116
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l271_117
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l271_118
    movq (%r15), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l271_116
.l271_117:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l271_119
.l271_116:
    leal -65(%rax), %ecx
    leal 32(%rax), %edx
    cmpl $26, %ecx
    cmovael %eax, %edx
    leal -48(%rdx), %ecx
    cmpl $10, %ecx
    jae .l271_120
    jmp .l271_121
.l271_118:
    movq %r15, %rdi
    movq %r14, 40(%rsp)
    movl %r9d, %r14d
    callq *%rax
    movq 144(%rsp), %r8
    movl %r14d, %r9d
    movq 40(%rsp), %r14
    movl 24(%rsp), %edi
    testl %eax, %eax
    jns .l271_116
.l271_119:
    xorl %edx, %edx
.l271_120:
    leal -65(%rdx), %eax
    leal 32(%rdx), %ecx
    cmpl $26, %eax
    cmovael %edx, %ecx
    leal -97(%rcx), %eax
    cmpl $5, %eax
    ja .l271_122
    addl $-87, %ecx
.l271_121:
    cmpl %edi, %ecx
    jae .l271_122
    movq %rbp, %rax
    mulq %r8
    movl $1, %r9d
    movl $1, %edx
    movq %rax, %rbp
    jo .l271_123
    movl %ecx, %eax
    leaq (%rax,%rbp), %rsi
    movl $1, %ecx
    cmpq %r12, %rsi
    ja .l271_124
    movl %ebx, %ecx
.l271_124:
    addq %rax, %rbp
    jb .l271_123
    movl %ecx, %edx
.l271_123:
    incq 8(%r15)
    movl %edx, %ebx
    jmp .l271_115
.l271_122:
    testl %ebx, %ebx
    je .l271_125
    movl $34, __lasm_errno(%rip)
    movq %r12, %rbp
.l271_125:
    movq %rbp, %rax
    negq %rax
    testl %ebx, %ebx
    movq %rbp, %rcx
    cmoveq %rax, %rcx
    cmpb $0, 15(%rsp)
    cmovneq %rax, %rcx
    cmpl $45, 60(%rsp)
    cmovneq %rbp, %rcx
    xorl %eax, %eax
    testl %r9d, %r9d
    setne %al
    leal 1(%rax,%rax,2), %edx
    movl 84(%rsp), %eax
    movq 16(%rsp), %r14
    cmovel %r14d, %eax
    je .l271_76
    cmpb $42, 14(%rsp)
    movq 32(%rsp), %rbp
    je .l271_88
    movq 88(%rsp), %rsi
    movl (%rsi), %edx
    cmpq $40, %rdx
    ja .l271_126
    movq %rdx, %rax
    addq 16(%rsi), %rax
    addl $8, %edx
    movl %edx, (%rsi)
    jmp .l271_127
.l271_76:
    movq 32(%rsp), %rbp
.l271_88:
    movl %eax, 84(%rsp)
    cmpl $4, %edx
    jne .l271_128
.l271_7:
    movb 1(%rbp), %sil
    incq %rbp
    movl %r14d, %eax
    testb %sil, %sil
    jne .l271_1
    jmp .l271_128
.l271_126:
    movq 8(%rsi), %rax
    leaq 8(%rax), %rdx
    movq %rdx, 8(%rsi)
.l271_127:
    movq 48(%rsp), %rdx
    cmpl $112, %edx
    movq (%rax), %rax
    movl $8, %edx
    cmovel %edx, %r13d
    cmpl $2, %r13d
    je .l271_129
    cmpl $4, %r13d
    je .l271_130
    cmpl $8, %r13d
    jne .l271_131
    movq %rcx, (%rax)
    jmp .l271_132
.l271_109:
    testl %edi, %edi
    movl $8, %eax
    cmovel %eax, %edi
    movl $1, %r9d
    jmp .l271_112
.l271_130:
    movl %ecx, (%rax)
    jmp .l271_132
.l271_129:
    movw %cx, (%rax)
    jmp .l271_132
.l271_131:
    movb %cl, (%rax)
    jmp .l271_132
.l271_105:
    cmpl $3, %edx
    movq 16(%rsp), %r14
    je .l271_133
    movl $2139095040, %ecx
    cmpl $2, %edx
    je .l271_134
    cmpl $1, %edx
    jne .l271_135
    movl 112(%rsp), %edx
    cmpl $2147483647, %edx
    je .l271_134
    shll $23, %edx
    movl 116(%rsp), %ecx
    addl %edx, %ecx
    addl $1056964608, %ecx
    jmp .l271_134
.l271_101:
    movq 16(%rsp), %r14
    jmp .l271_104
.l271_103:
    movl 116(%rsp), %ecx
    movl 120(%rsp), %esi
    movl %ecx, 64(%rsp)
    movl 124(%rsp), %ecx
    movl %ecx, %edi
    shll $31, %edi
    orl %esi, %edi
    movl %edi, 68(%rsp)
    shldl $1, %esi, %ecx
    addl %edx, %ecx
    addl $16382, %ecx
.l271_104:
    movl 108(%rsp), %edx
    shll $15, %edx
    orl %ecx, %edx
    movl %edx, 72(%rsp)
    fldt 64(%rsp)
    fstpt (%rax)
    jmp .l271_132
.l271_106:
    movabsq $9221120237041090560, %rcx
    jmp .l271_107
.l271_108:
    xorl %ecx, %ecx
.l271_107:
    movl 108(%rsp), %edx
    shlq $63, %rdx
    orq %rcx, %rdx
    movq %rdx, (%rax)
    jmp .l271_132
.l271_133:
    movl $2143289344, %ecx
    jmp .l271_134
.l271_135:
    xorl %ecx, %ecx
.l271_134:
    movl 108(%rsp), %edx
    shll $31, %edx
    orl %ecx, %edx
    movl %edx, (%rax)
.l271_132:
    incl %r14d
    jmp .l271_7
.l271_0:
    xorl %eax, %eax
    jmp .l271_128
.l271_38:
    movq 16(%rsp), %rax
    jmp .l271_128
.l271_33:
    xorl %eax, %eax
    cmpl $1, %r14d
    sbbl %eax, %eax
    orl %r14d, %eax
    testl %ecx, %ecx
    cmovnsl %r14d, %eax
    jmp .l271_128
.l271_36:
    xorl %eax, %eax
    movq 16(%rsp), %rcx
    cmpl $1, %ecx
    sbbl %eax, %eax
    orl %ecx, %eax
.l271_128:
    addq $152, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

__lasm_more:
    pushq %r15
    pushq %r14
    pushq %rbx
    movq %rdi, %r14
    movq 32(%rdi), %rdi
    callq fgetc
    movl %eax, %ebx
    testl %eax, %eax
    js .l272_0
    movq (%r14), %rax
    movq 16(%r14), %rcx
    cmpq 24(%r14), %rcx
    jne .l272_1
    leaq (%rcx,%rcx), %rdx
    testq %rcx, %rcx
    movl $256, %r15d
    cmovneq %rdx, %r15
    movq %rax, %rdi
    movq %r15, %rsi
    callq realloc
    testq %rax, %rax
    je .l272_2
    movq %rax, (%r14)
    movq %r15, 24(%r14)
    movq 16(%r14), %rcx
.l272_1:
    leaq 1(%rcx), %rdx
    movq %rdx, 16(%r14)
    movb %bl, (%rax,%rcx)
.l272_0:
    movl %ebx, %eax
    popq %rbx
    popq %r14
    popq %r15
    retq
.l272_2:
    movq 32(%r14), %rsi
    movl %ebx, %edi
    callq ungetc
    movl $-1, %ebx
    jmp .l272_0

__lasm_scan_file:
    pushq %rbp
    pushq %r14
    pushq %rbx
    subq $64, %rsp
    movq %rdi, %rbx
    xorps %xmm0, %xmm0
    leaq 8(%rsp), %r14
    movups %xmm0, (%r14)
    movups %xmm0, 16(%r14)
    movq %rdi, 32(%r14)
    movq $__lasm_more, 40(%r14)
    movl %r8d, 48(%r14)
    movq %r14, %rdi
    callq __lasm_scan
    movl %eax, %ebp
    movq 8(%r14), %rax
    cmpq 16(%r14), %rax
    jae .l273_0
    movq 8(%rsp), %rcx
    movzbl (%rcx,%rax), %edi
    movq %rbx, %rsi
    callq ungetc
.l273_0:
    movq 8(%rsp), %rdi
    callq free
    movl %ebp, %eax
    addq $64, %rsp
    popq %rbx
    popq %r14
    popq %rbp
    retq

vsscanf:
    subq $88, %rsp
    movq 16(%rdx), %rcx
    movq %rsp, %rax
    movq %rcx, 16(%rax)
    movups (%rdx), %xmm0
    movaps %xmm0, (%rax)
    leaq 32(%rsp), %rcx
    movq %rdi, (%rcx)
    xorl %edx, %edx
    movq %rdx, 8(%rcx)
    movq %rdx, 40(%rcx)
    movl $0, 48(%rcx)
    movq %rcx, %rdi
    movq %rax, %rdx
    xorl %ecx, %ecx
    callq __lasm_scan
    addq $88, %rsp
    retq

sscanf:
    subq $264, %rsp
    leaq 80(%rsp), %r10
    movq %rdx, 16(%r10)
    movq %rcx, 24(%r10)
    movq %r8, 32(%r10)
    movq %r9, 40(%r10)
    testb %al, %al
    je .l275_0
    movaps %xmm0, 128(%rsp)
    movaps %xmm1, 144(%rsp)
    movaps %xmm2, 160(%rsp)
    movaps %xmm3, 176(%rsp)
    movaps %xmm4, 192(%rsp)
    movaps %xmm5, 208(%rsp)
    movaps %xmm6, 224(%rsp)
    movaps %xmm7, 240(%rsp)
.l275_0:
    movq %rsp, %rdx
    movq %r10, 16(%rdx)
    leaq 272(%rsp), %rax
    movq %rax, 8(%rdx)
    movabsq $206158430224, %rax
    movq %rax, (%rdx)
    leaq 24(%rsp), %rax
    movq %rdi, (%rax)
    xorl %ecx, %ecx
    movq %rcx, 8(%rax)
    movq %rcx, 40(%rax)
    movl $0, 48(%rax)
    movq %rax, %rdi
    xorl %ecx, %ecx
    callq __lasm_scan
    addq $264, %rsp
    retq

vfscanf:
    subq $24, %rsp
    movq 16(%rdx), %rcx
    movq %rsp, %rax
    movq %rcx, 16(%rax)
    movups (%rdx), %xmm0
    movaps %xmm0, (%rax)
    movq %rax, %rdx
    xorl %ecx, %ecx
    xorl %r8d, %r8d
    callq __lasm_scan_file
    addq $24, %rsp
    retq

fscanf:
    subq $216, %rsp
    leaq 32(%rsp), %r10
    movq %rdx, 16(%r10)
    movq %rcx, 24(%r10)
    movq %r8, 32(%r10)
    movq %r9, 40(%r10)
    testb %al, %al
    je .l277_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l277_0:
    leaq 8(%rsp), %rdx
    movq %r10, 16(%rdx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rdx)
    movabsq $206158430224, %rax
    movq %rax, (%rdx)
    xorl %ecx, %ecx
    xorl %r8d, %r8d
    callq __lasm_scan_file
    addq $216, %rsp
    retq

vscanf:
    subq $24, %rsp
    movq %rdi, %rax
    movq 16(%rsi), %rcx
    movq %rsp, %rdx
    movq %rcx, 16(%rdx)
    movups (%rsi), %xmm0
    movaps %xmm0, (%rdx)
    xorl %edi, %edi
    movq %rax, %rsi
    xorl %ecx, %ecx
    xorl %r8d, %r8d
    callq __lasm_scan_file
    addq $24, %rsp
    retq

scanf:
    subq $216, %rsp
    movq %rdi, %r10
    leaq 32(%rsp), %rdi
    movq %rsi, 8(%rdi)
    movq %rdx, 16(%rdi)
    movq %rcx, 24(%rdi)
    movq %r8, 32(%rdi)
    movq %r9, 40(%rdi)
    testb %al, %al
    je .l279_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l279_0:
    leaq 8(%rsp), %rdx
    movq %rdi, 16(%rdx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rdx)
    movabsq $206158430216, %rax
    movq %rax, (%rdx)
    xorl %edi, %edi
    movq %r10, %rsi
    xorl %ecx, %ecx
    xorl %r8d, %r8d
    callq __lasm_scan_file
    addq $216, %rsp
    retq

__isoc99_vsscanf:
    subq $88, %rsp
    movq 16(%rdx), %rcx
    movq %rsp, %rax
    movq %rcx, 16(%rax)
    movups (%rdx), %xmm0
    movaps %xmm0, (%rax)
    leaq 32(%rsp), %rcx
    movq %rdi, (%rcx)
    xorl %edx, %edx
    movq %rdx, 8(%rcx)
    movq %rdx, 40(%rcx)
    movl $0, 48(%rcx)
    movq %rcx, %rdi
    movq %rax, %rdx
    xorl %ecx, %ecx
    callq __lasm_scan
    addq $88, %rsp
    retq

__isoc99_sscanf:
    subq $264, %rsp
    leaq 80(%rsp), %r10
    movq %rdx, 16(%r10)
    movq %rcx, 24(%r10)
    movq %r8, 32(%r10)
    movq %r9, 40(%r10)
    testb %al, %al
    je .l281_0
    movaps %xmm0, 128(%rsp)
    movaps %xmm1, 144(%rsp)
    movaps %xmm2, 160(%rsp)
    movaps %xmm3, 176(%rsp)
    movaps %xmm4, 192(%rsp)
    movaps %xmm5, 208(%rsp)
    movaps %xmm6, 224(%rsp)
    movaps %xmm7, 240(%rsp)
.l281_0:
    movq %rsp, %rdx
    movq %r10, 16(%rdx)
    leaq 272(%rsp), %rax
    movq %rax, 8(%rdx)
    movabsq $206158430224, %rax
    movq %rax, (%rdx)
    leaq 24(%rsp), %rax
    movq %rdi, (%rax)
    xorl %ecx, %ecx
    movq %rcx, 8(%rax)
    movq %rcx, 40(%rax)
    movl $0, 48(%rax)
    movq %rax, %rdi
    xorl %ecx, %ecx
    callq __lasm_scan
    addq $264, %rsp
    retq

__isoc99_vfscanf:
    subq $24, %rsp
    movq 16(%rdx), %rcx
    movq %rsp, %rax
    movq %rcx, 16(%rax)
    movups (%rdx), %xmm0
    movaps %xmm0, (%rax)
    movq %rax, %rdx
    xorl %ecx, %ecx
    xorl %r8d, %r8d
    callq __lasm_scan_file
    addq $24, %rsp
    retq

__isoc99_fscanf:
    subq $216, %rsp
    leaq 32(%rsp), %r10
    movq %rdx, 16(%r10)
    movq %rcx, 24(%r10)
    movq %r8, 32(%r10)
    movq %r9, 40(%r10)
    testb %al, %al
    je .l283_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l283_0:
    leaq 8(%rsp), %rdx
    movq %r10, 16(%rdx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rdx)
    movabsq $206158430224, %rax
    movq %rax, (%rdx)
    xorl %ecx, %ecx
    xorl %r8d, %r8d
    callq __lasm_scan_file
    addq $216, %rsp
    retq

__isoc99_vscanf:
    subq $24, %rsp
    movq %rdi, %rax
    movq 16(%rsi), %rcx
    movq %rsp, %rdx
    movq %rcx, 16(%rdx)
    movups (%rsi), %xmm0
    movaps %xmm0, (%rdx)
    xorl %edi, %edi
    movq %rax, %rsi
    xorl %ecx, %ecx
    xorl %r8d, %r8d
    callq __lasm_scan_file
    addq $24, %rsp
    retq

__isoc99_scanf:
    subq $216, %rsp
    movq %rdi, %r10
    leaq 32(%rsp), %rdi
    movq %rsi, 8(%rdi)
    movq %rdx, 16(%rdi)
    movq %rcx, 24(%rdi)
    movq %r8, 32(%rdi)
    movq %r9, 40(%rdi)
    testb %al, %al
    je .l285_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l285_0:
    leaq 8(%rsp), %rdx
    movq %rdi, 16(%rdx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rdx)
    movabsq $206158430216, %rax
    movq %rax, (%rdx)
    xorl %edi, %edi
    movq %r10, %rsi
    xorl %ecx, %ecx
    xorl %r8d, %r8d
    callq __lasm_scan_file
    addq $216, %rsp
    retq

__isoc23_vsscanf:
    subq $88, %rsp
    movq 16(%rdx), %rcx
    movq %rsp, %rax
    movq %rcx, 16(%rax)
    movups (%rdx), %xmm0
    movaps %xmm0, (%rax)
    leaq 32(%rsp), %rcx
    movq %rdi, (%rcx)
    xorl %edx, %edx
    movq %rdx, 8(%rcx)
    movq %rdx, 40(%rcx)
    movl $0, 48(%rcx)
    movq %rcx, %rdi
    movq %rax, %rdx
    movl $1, %ecx
    callq __lasm_scan
    addq $88, %rsp
    retq

__isoc23_sscanf:
    subq $264, %rsp
    leaq 80(%rsp), %r10
    movq %rdx, 16(%r10)
    movq %rcx, 24(%r10)
    movq %r8, 32(%r10)
    movq %r9, 40(%r10)
    testb %al, %al
    je .l287_0
    movaps %xmm0, 128(%rsp)
    movaps %xmm1, 144(%rsp)
    movaps %xmm2, 160(%rsp)
    movaps %xmm3, 176(%rsp)
    movaps %xmm4, 192(%rsp)
    movaps %xmm5, 208(%rsp)
    movaps %xmm6, 224(%rsp)
    movaps %xmm7, 240(%rsp)
.l287_0:
    movq %rsp, %rdx
    movq %r10, 16(%rdx)
    leaq 272(%rsp), %rax
    movq %rax, 8(%rdx)
    movabsq $206158430224, %rax
    movq %rax, (%rdx)
    leaq 24(%rsp), %rax
    movq %rdi, (%rax)
    xorl %ecx, %ecx
    movq %rcx, 8(%rax)
    movq %rcx, 40(%rax)
    movl $0, 48(%rax)
    movq %rax, %rdi
    movl $1, %ecx
    callq __lasm_scan
    addq $264, %rsp
    retq

__isoc23_vfscanf:
    subq $24, %rsp
    movq 16(%rdx), %rcx
    movq %rsp, %rax
    movq %rcx, 16(%rax)
    movups (%rdx), %xmm0
    movaps %xmm0, (%rax)
    movq %rax, %rdx
    movl $1, %ecx
    xorl %r8d, %r8d
    callq __lasm_scan_file
    addq $24, %rsp
    retq

__isoc23_fscanf:
    subq $216, %rsp
    leaq 32(%rsp), %r10
    movq %rdx, 16(%r10)
    movq %rcx, 24(%r10)
    movq %r8, 32(%r10)
    movq %r9, 40(%r10)
    testb %al, %al
    je .l289_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l289_0:
    leaq 8(%rsp), %rdx
    movq %r10, 16(%rdx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rdx)
    movabsq $206158430224, %rax
    movq %rax, (%rdx)
    movl $1, %ecx
    xorl %r8d, %r8d
    callq __lasm_scan_file
    addq $216, %rsp
    retq

__isoc23_vscanf:
    subq $24, %rsp
    movq %rdi, %rax
    movq 16(%rsi), %rcx
    movq %rsp, %rdx
    movq %rcx, 16(%rdx)
    movups (%rsi), %xmm0
    movaps %xmm0, (%rdx)
    xorl %edi, %edi
    movq %rax, %rsi
    movl $1, %ecx
    xorl %r8d, %r8d
    callq __lasm_scan_file
    addq $24, %rsp
    retq

__isoc23_scanf:
    subq $216, %rsp
    movq %rdi, %r10
    leaq 32(%rsp), %rdi
    movq %rsi, 8(%rdi)
    movq %rdx, 16(%rdi)
    movq %rcx, 24(%rdi)
    movq %r8, 32(%rdi)
    movq %r9, 40(%rdi)
    testb %al, %al
    je .l291_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l291_0:
    leaq 8(%rsp), %rdx
    movq %rdi, 16(%rdx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rdx)
    movabsq $206158430216, %rax
    movq %rax, (%rdx)
    xorl %edi, %edi
    movq %r10, %rsi
    movl $1, %ecx
    xorl %r8d, %r8d
    callq __lasm_scan_file
    addq $216, %rsp
    retq

__lasm_scan_wide:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $104, %rsp
    movl %r8d, -44(%rbp)
    movq %rcx, -56(%rbp)
    movq %rsi, %r13
    movq %rdi, %r12
    movq %rsi, -80(%rbp)
    movq %rdx, -72(%rbp)
    leaq -136(%rbp), %rsi
    movq %rdx, (%rsi)
    xorl %r15d, %r15d
    xorl %edi, %edi
    movq $-1, %rdx
    xorl %ecx, %ecx
    xorl %r8d, %r8d
    callq wcsnrtombs
    movq %rax, %r14
    testq %r13, %r13
    je .l292_0
    leaq -136(%rbp), %rsi
    movq %r13, (%rsi)
    xorl %edi, %edi
    movq $-1, %rdx
    xorl %ecx, %ecx
    xorl %r8d, %r8d
    callq wcsnrtombs
    movq %rax, %r15
.l292_0:
    movl $-1, %ebx
    testq %r14, %r14
    js .l292_1
    testq %r15, %r15
    js .l292_1
    movq %rsp, -64(%rbp)
    leaq 1(%r14), %rcx
    movq %rsp, %rbx
    addq $16, %r14
    andq $-16, %r14
    subq %r14, %rbx
    movq %rbx, %rsp
    leaq -72(%rbp), %rsi
    movq %rbx, %rdi
    movq $-1, %rdx
    xorl %r8d, %r8d
    callq wcsnrtombs
    testq %r13, %r13
    je .l292_2
    incq %r15
    xorl %edi, %edi
    movq %r15, %rsi
    callq realloc
    testq %rax, %rax
    je .l292_3
    movq %rax, %r14
    leaq -80(%rbp), %rsi
    movq %rax, %rdi
    movq $-1, %rdx
    movq %r15, %rcx
    xorl %r8d, %r8d
    callq wcsnrtombs
    xorps %xmm0, %xmm0
    leaq -136(%rbp), %rdi
    movups %xmm0, 40(%rdi)
    movups %xmm0, 24(%rdi)
    movups %xmm0, 8(%rdi)
    movq %r14, (%rdi)
    movl $1, 48(%rdi)
    movq %rbx, %rsi
    movq -56(%rbp), %rdx
    movl -44(%rbp), %ecx
    callq __lasm_scan
    movl %eax, %ebx
    movq %r14, %rdi
    callq free
    jmp .l292_4
.l292_2:
    movq %r12, %rdi
    movq %rbx, %rsi
    movq -56(%rbp), %rdx
    movl -44(%rbp), %ecx
    movl $1, %r8d
    callq __lasm_scan_file
    movl %eax, %ebx
    jmp .l292_4
.l292_3:
    movl $-1, %ebx
.l292_4:
    movq -64(%rbp), %rsp
.l292_1:
    movl %ebx, %eax
    leaq -40(%rbp), %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

vswscanf:
    subq $24, %rsp
    movq %rsi, %rax
    movq %rdi, %rsi
    movq 16(%rdx), %rdi
    movq %rsp, %rcx
    movq %rdi, 16(%rcx)
    movups (%rdx), %xmm0
    movaps %xmm0, (%rcx)
    xorl %edi, %edi
    movq %rax, %rdx
    xorl %r8d, %r8d
    callq __lasm_scan_wide
    addq $24, %rsp
    retq

swscanf:
    subq $216, %rsp
    movq %rsi, %r10
    movq %rdi, %rsi
    leaq 32(%rsp), %rdi
    movq %rdx, 16(%rdi)
    movq %rcx, 24(%rdi)
    movq %r8, 32(%rdi)
    movq %r9, 40(%rdi)
    testb %al, %al
    je .l294_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l294_0:
    leaq 8(%rsp), %rcx
    movq %rdi, 16(%rcx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rcx)
    movabsq $206158430224, %rax
    movq %rax, (%rcx)
    xorl %edi, %edi
    movq %r10, %rdx
    xorl %r8d, %r8d
    callq __lasm_scan_wide
    addq $216, %rsp
    retq

vfwscanf:
    subq $24, %rsp
    movq %rsi, %rax
    movq 16(%rdx), %rsi
    movq %rsp, %rcx
    movq %rsi, 16(%rcx)
    movups (%rdx), %xmm0
    movaps %xmm0, (%rcx)
    xorl %esi, %esi
    movq %rax, %rdx
    xorl %r8d, %r8d
    callq __lasm_scan_wide
    addq $24, %rsp
    retq

fwscanf:
    subq $216, %rsp
    movq %rsi, %r10
    leaq 32(%rsp), %rsi
    movq %rdx, 16(%rsi)
    movq %rcx, 24(%rsi)
    movq %r8, 32(%rsi)
    movq %r9, 40(%rsi)
    testb %al, %al
    je .l296_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l296_0:
    leaq 8(%rsp), %rcx
    movq %rsi, 16(%rcx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rcx)
    movabsq $206158430224, %rax
    movq %rax, (%rcx)
    xorl %esi, %esi
    movq %r10, %rdx
    xorl %r8d, %r8d
    callq __lasm_scan_wide
    addq $216, %rsp
    retq

vwscanf:
    subq $24, %rsp
    movq %rdi, %rdx
    movq 16(%rsi), %rax
    movq %rsp, %rcx
    movq %rax, 16(%rcx)
    movups (%rsi), %xmm0
    movaps %xmm0, (%rcx)
    xorl %edi, %edi
    xorl %esi, %esi
    xorl %r8d, %r8d
    callq __lasm_scan_wide
    addq $24, %rsp
    retq

wscanf:
    subq $216, %rsp
    movq %rdi, %r10
    leaq 32(%rsp), %rdi
    movq %rsi, 8(%rdi)
    movq %rdx, 16(%rdi)
    movq %rcx, 24(%rdi)
    movq %r8, 32(%rdi)
    movq %r9, 40(%rdi)
    testb %al, %al
    je .l298_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l298_0:
    leaq 8(%rsp), %rcx
    movq %rdi, 16(%rcx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rcx)
    movabsq $206158430216, %rax
    movq %rax, (%rcx)
    xorl %edi, %edi
    xorl %esi, %esi
    movq %r10, %rdx
    xorl %r8d, %r8d
    callq __lasm_scan_wide
    addq $216, %rsp
    retq

__isoc99_vswscanf:
    subq $24, %rsp
    movq %rsi, %rax
    movq %rdi, %rsi
    movq 16(%rdx), %rdi
    movq %rsp, %rcx
    movq %rdi, 16(%rcx)
    movups (%rdx), %xmm0
    movaps %xmm0, (%rcx)
    xorl %edi, %edi
    movq %rax, %rdx
    xorl %r8d, %r8d
    callq __lasm_scan_wide
    addq $24, %rsp
    retq

__isoc99_swscanf:
    subq $216, %rsp
    movq %rsi, %r10
    movq %rdi, %rsi
    leaq 32(%rsp), %rdi
    movq %rdx, 16(%rdi)
    movq %rcx, 24(%rdi)
    movq %r8, 32(%rdi)
    movq %r9, 40(%rdi)
    testb %al, %al
    je .l300_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l300_0:
    leaq 8(%rsp), %rcx
    movq %rdi, 16(%rcx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rcx)
    movabsq $206158430224, %rax
    movq %rax, (%rcx)
    xorl %edi, %edi
    movq %r10, %rdx
    xorl %r8d, %r8d
    callq __lasm_scan_wide
    addq $216, %rsp
    retq

__isoc99_vfwscanf:
    subq $24, %rsp
    movq %rsi, %rax
    movq 16(%rdx), %rsi
    movq %rsp, %rcx
    movq %rsi, 16(%rcx)
    movups (%rdx), %xmm0
    movaps %xmm0, (%rcx)
    xorl %esi, %esi
    movq %rax, %rdx
    xorl %r8d, %r8d
    callq __lasm_scan_wide
    addq $24, %rsp
    retq

__isoc99_fwscanf:
    subq $216, %rsp
    movq %rsi, %r10
    leaq 32(%rsp), %rsi
    movq %rdx, 16(%rsi)
    movq %rcx, 24(%rsi)
    movq %r8, 32(%rsi)
    movq %r9, 40(%rsi)
    testb %al, %al
    je .l302_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l302_0:
    leaq 8(%rsp), %rcx
    movq %rsi, 16(%rcx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rcx)
    movabsq $206158430224, %rax
    movq %rax, (%rcx)
    xorl %esi, %esi
    movq %r10, %rdx
    xorl %r8d, %r8d
    callq __lasm_scan_wide
    addq $216, %rsp
    retq

__isoc99_vwscanf:
    subq $24, %rsp
    movq %rdi, %rdx
    movq 16(%rsi), %rax
    movq %rsp, %rcx
    movq %rax, 16(%rcx)
    movups (%rsi), %xmm0
    movaps %xmm0, (%rcx)
    xorl %edi, %edi
    xorl %esi, %esi
    xorl %r8d, %r8d
    callq __lasm_scan_wide
    addq $24, %rsp
    retq

__isoc99_wscanf:
    subq $216, %rsp
    movq %rdi, %r10
    leaq 32(%rsp), %rdi
    movq %rsi, 8(%rdi)
    movq %rdx, 16(%rdi)
    movq %rcx, 24(%rdi)
    movq %r8, 32(%rdi)
    movq %r9, 40(%rdi)
    testb %al, %al
    je .l304_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l304_0:
    leaq 8(%rsp), %rcx
    movq %rdi, 16(%rcx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rcx)
    movabsq $206158430216, %rax
    movq %rax, (%rcx)
    xorl %edi, %edi
    xorl %esi, %esi
    movq %r10, %rdx
    xorl %r8d, %r8d
    callq __lasm_scan_wide
    addq $216, %rsp
    retq

__isoc23_vswscanf:
    subq $24, %rsp
    movq %rsi, %rax
    movq %rdi, %rsi
    movq 16(%rdx), %rdi
    movq %rsp, %rcx
    movq %rdi, 16(%rcx)
    movups (%rdx), %xmm0
    movaps %xmm0, (%rcx)
    xorl %edi, %edi
    movq %rax, %rdx
    movl $1, %r8d
    callq __lasm_scan_wide
    addq $24, %rsp
    retq

__isoc23_swscanf:
    subq $216, %rsp
    movq %rsi, %r10
    movq %rdi, %rsi
    leaq 32(%rsp), %rdi
    movq %rdx, 16(%rdi)
    movq %rcx, 24(%rdi)
    movq %r8, 32(%rdi)
    movq %r9, 40(%rdi)
    testb %al, %al
    je .l306_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l306_0:
    leaq 8(%rsp), %rcx
    movq %rdi, 16(%rcx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rcx)
    movabsq $206158430224, %rax
    movq %rax, (%rcx)
    xorl %edi, %edi
    movq %r10, %rdx
    movl $1, %r8d
    callq __lasm_scan_wide
    addq $216, %rsp
    retq

__isoc23_vfwscanf:
    subq $24, %rsp
    movq %rsi, %rax
    movq 16(%rdx), %rsi
    movq %rsp, %rcx
    movq %rsi, 16(%rcx)
    movups (%rdx), %xmm0
    movaps %xmm0, (%rcx)
    xorl %esi, %esi
    movq %rax, %rdx
    movl $1, %r8d
    callq __lasm_scan_wide
    addq $24, %rsp
    retq

__isoc23_fwscanf:
    subq $216, %rsp
    movq %rsi, %r10
    leaq 32(%rsp), %rsi
    movq %rdx, 16(%rsi)
    movq %rcx, 24(%rsi)
    movq %r8, 32(%rsi)
    movq %r9, 40(%rsi)
    testb %al, %al
    je .l308_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l308_0:
    leaq 8(%rsp), %rcx
    movq %rsi, 16(%rcx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rcx)
    movabsq $206158430224, %rax
    movq %rax, (%rcx)
    xorl %esi, %esi
    movq %r10, %rdx
    movl $1, %r8d
    callq __lasm_scan_wide
    addq $216, %rsp
    retq

__isoc23_vwscanf:
    subq $24, %rsp
    movq %rdi, %rdx
    movq 16(%rsi), %rax
    movq %rsp, %rcx
    movq %rax, 16(%rcx)
    movups (%rsi), %xmm0
    movaps %xmm0, (%rcx)
    xorl %edi, %edi
    xorl %esi, %esi
    movl $1, %r8d
    callq __lasm_scan_wide
    addq $24, %rsp
    retq

__isoc23_wscanf:
    subq $216, %rsp
    movq %rdi, %r10
    leaq 32(%rsp), %rdi
    movq %rsi, 8(%rdi)
    movq %rdx, 16(%rdi)
    movq %rcx, 24(%rdi)
    movq %r8, 32(%rdi)
    movq %r9, 40(%rdi)
    testb %al, %al
    je .l310_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l310_0:
    leaq 8(%rsp), %rcx
    movq %rdi, 16(%rcx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rcx)
    movabsq $206158430216, %rax
    movq %rax, (%rcx)
    xorl %edi, %edi
    xorl %esi, %esi
    movq %r10, %rdx
    movl $1, %r8d
    callq __lasm_scan_wide
    addq $216, %rsp
    retq

__lasm_formats:
    .long 24, 4294967170, 127, 53, 4294966274, 1023, 64, 4294950914
    .long 16383
    .balign 4

mbrtowc:
    testq %rcx, %rcx
    movl $__lasm_wide_state, %r8d
    cmovneq %rcx, %r8
    testq %rsi, %rsi
    movl $1, %r9d
    cmovneq %rdx, %r9
    movl $.l312_0, %r10d
    cmovneq %rsi, %r10
    cmoveq %rsi, %rdi
    movq $-2, %rax
    testq %r9, %r9
    je .l312_1
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    movl 4(%r8), %edx
    testl %edx, %edx
    je .l312_2
    movl (%r8), %esi
    xorl %r11d, %r11d
.l312_3:
    leal (%r11,%rdx), %ebx
    subl %r9d, %ebx
    leal -1(%rdx), %ecx
    leaq (%r11,%rcx), %r14
    incq %r14
    leal (%rdx,%rdx,2), %ecx
    leal -6(,%rcx,2), %ecx
.l312_4:
    cmpq %r11, %r9
    je .l312_5
    movzbl (%r10,%r11), %ebp
    movl %ebp, %r15d
    andl $-64, %r15d
    cmpl $128, %r15d
    jne .l312_6
    movl %esi, %r12d
    shrl $24, %r12d
    movl %esi, %r15d
    andl $-16777216, %r15d
    shll $6, %esi
    andl $1073741760, %esi
    movl %esi, %r13d
    orl %r15d, %r13d
    andl $63, %ebp
    movl %ebp, %esi
    orl %r13d, %esi
    movl %esi, %ebp
    andl $16777215, %ebp
    movl %ebp, %r15d
    shll %cl, %r15d
    cmpl %r12d, %edx
    jne .l312_7
    cmpb $3, %dl
    je .l312_8
    movzbl %dl, %r12d
    cmpl $2, %r12d
    jne .l312_7
    cmpl $2048, %r15d
    jb .l312_6
    andl $-2048, %r15d
    cmpl $55296, %r15d
    jne .l312_7
    jmp .l312_6
.l312_8:
    addl $-1114112, %r15d
    cmpl $-1048576, %r15d
    jb .l312_6
.l312_7:
    decl %edx
    addl $-6, %ecx
    incq %r11
    testl %edx, %edx
    jne .l312_4
    movq $0, (%r8)
    testq %rdi, %rdi
    je .l312_9
    movl %ebp, (%rdi)
.l312_9:
    movq %r14, %rax
    jmp .l312_10
.l312_2:
    movzbl (%r10), %esi
    testb %sil, %sil
    js .l312_11
    testq %rdi, %rdi
    je .l312_12
    movl %esi, (%rdi)
.l312_12:
    xorl %eax, %eax
    testl %esi, %esi
    setne %al
    jmp .l312_10
.l312_5:
    movl %esi, (%r8)
    movl %ebx, 4(%r8)
    jmp .l312_10
.l312_11:
    cmpb $-62, %sil
    jae .l312_13
.l312_6:
    movq $0, (%r8)
    movl $84, __lasm_errno(%rip)
    movq $-1, %rax
.l312_10:
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
.l312_1:
    retq
.l312_13:
    movl $1, %edx
    cmpb $-32, %sil
    jb .l312_14
    movl $2, %edx
    cmpb $-16, %sil
    jb .l312_14
    movl $3, %edx
    cmpb $-12, %sil
    ja .l312_6
.l312_14:
    movl $63, %r11d
    movl %edx, %ecx
    shrl %cl, %r11d
    andl %esi, %r11d
    movl %edx, %esi
    shll $24, %esi
    orl %r11d, %esi
    movl $1, %r11d
    jmp .l312_3
    .section .rodata
.l312_0:
    .zero 1
    .balign 4

wcrtomb:
    movl $1, %eax
    testq %rdi, %rdi
    je .l313_0
    cmpl $127, %esi
    ja .l313_1
    movb %sil, (%rdi)
    retq
.l313_1:
    cmpl $1114111, %esi
    ja .l313_2
    movl %esi, %eax
    andl $2095104, %eax
    cmpl $55296, %eax
    je .l313_2
    cmpl $65536, %esi
    movl $3, %eax
    sbbl $0, %eax
    cmpl $2048, %esi
    movl $1, %edx
    cmovael %eax, %edx
    movl $32640, %eax
    movl %edx, %ecx
    shrl %cl, %eax
    leal (%rdx,%rdx), %r8d
    leal (%r8,%r8,2), %ecx
    movl %esi, %r9d
    shrl %cl, %r9d
    orl %eax, %r9d
    movb %r9b, (%rdi)
    leal 1(%rdx), %eax
    leal (%r8,%r8,2), %ecx
    addl $-6, %ecx
    xorl %r8d, %r8d
.l313_3:
    movl %esi, %r9d
    shrl %cl, %r9d
    andb $63, %r9b
    orb $-128, %r9b
    movb %r9b, 1(%rdi,%r8)
    addl $-6, %ecx
    incq %r8
    cmpq %r8, %rdx
    jne .l313_3
.l313_0:
    retq
.l313_2:
    movl $84, __lasm_errno(%rip)
    movq $-1, %rax
    retq

mbrlen:
    movq %rdx, %rcx
    movq %rsi, %rdx
    movq %rdi, %rsi
    xorl %edi, %edi
    jmp mbrtowc

mbsinit:
    testq %rdi, %rdi
    je .l315_0
    xorl %eax, %eax
    cmpl $0, 4(%rdi)
    sete %al
    retq
.l315_0:
    movl $1, %eax
    retq

__ctype_get_mb_cur_max:
    movl $4, %eax
    retq

mbtowc:
    pushq %rax
    movq $0, (%rsp)
    testq %rsi, %rsi
    je .l317_0
    movq %rsp, %rcx
    callq mbrtowc
    movq %rax, %rcx
    testq %rax, %rax
    movq $-1, %rax
    cmovnsq %rcx, %rax
    jmp .l317_1
.l317_0:
    xorl %eax, %eax
.l317_1:
    popq %rcx
    retq

mblen:
    pushq %rax
    movq $0, (%rsp)
    testq %rdi, %rdi
    je .l318_0
    movq %rsi, %rdx
    movq %rdi, %rsi
    movq %rsp, %rcx
    xorl %edi, %edi
    callq mbrtowc
    movq %rax, %rcx
    testq %rax, %rax
    movq $-1, %rax
    cmovnsq %rcx, %rax
    jmp .l318_1
.l318_0:
    xorl %eax, %eax
.l318_1:
    popq %rcx
    retq

wctomb:
    testq %rdi, %rdi
    je .l319_0
    pushq %rax
    callq wcrtomb
    addq $8, %rsp
    retq
.l319_0:
    xorl %eax, %eax
    retq

mbsnrtowcs:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movq %rcx, %rbp
    movq %rdi, %r12
    movq %rsi, 16(%rsp)
    movq (%rsi), %r15
    leaq (%r15,%rdx), %rax
    testq %rdx, %rdx
    movq $-1, %rbx
    cmovnsq %rax, %rbx
    testq %rdi, %rdi
    setne %al
    testq %rcx, %rcx
    sete %cl
    xorl %r14d, %r14d
    testb %cl, %al
    jne .l320_0
    cmpq %rbx, %r15
    jae .l320_0
    movq %r8, %r13
    xorl %r14d, %r14d
.l320_1:
    movq %rbx, %rdx
    subq %r15, %rdx
    leaq 12(%rsp), %rdi
    movq %r15, %rsi
    movq %r13, %rcx
    callq mbrtowc
    cmpq $-2, %rax
    je .l320_2
    testq %rax, %rax
    js .l320_3
    testq %r12, %r12
    je .l320_4
    movl 12(%rsp), %ecx
    movl %ecx, (%r12,%r14,4)
    testq %rax, %rax
    jne .l320_5
    jmp .l320_6
.l320_4:
    testq %rax, %rax
    je .l320_7
.l320_5:
    testq %r12, %r12
    sete %cl
    addq %rax, %r15
    incq %r14
    cmpq %rbp, %r14
    setb %al
    orb %cl, %al
    cmpb $1, %al
    jne .l320_0
    cmpq %rbx, %r15
    jb .l320_1
    jmp .l320_0
.l320_2:
    movq %rbx, %r15
    jmp .l320_0
.l320_3:
    movq $-1, %r14
.l320_0:
    testq %r12, %r12
    je .l320_7
.l320_8:
    movq 16(%rsp), %rax
    movq %r15, (%rax)
.l320_7:
    movq %r14, %rax
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l320_6:
    xorl %r15d, %r15d
    jmp .l320_8

mbsrtowcs:
    movq %rdx, %rax
    testq %rcx, %rcx
    movl $__lasm_text_state, %r8d
    cmovneq %rcx, %r8
    movq $-1, %rdx
    movq %rax, %rcx
    jmp mbsnrtowcs

mbstowcs:
    subq $24, %rsp
    movq %rdx, %rcx
    leaq 16(%rsp), %rax
    movq %rsi, (%rax)
    leaq 8(%rsp), %r8
    movq $0, (%r8)
    movq %rax, %rsi
    movq $-1, %rdx
    callq mbsnrtowcs
    addq $24, %rsp
    retq

wcsnrtombs:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movq %rdi, %r15
    movq %rsi, 16(%rsp)
    movq (%rsi), %rbx
    testq %rdx, %rdx
    je .l323_0
    movq %rcx, %r12
    movq %rdx, %r13
    xorl %r14d, %r14d
    leaq 12(%rsp), %rbp
.l323_1:
    movl (%rbx), %esi
    movq %rbp, %rdi
    callq wcrtomb
    testq %rax, %rax
    js .l323_2
    leaq (%rax,%r14), %rcx
    testq %r15, %r15
    je .l323_3
    cmpq %r12, %rcx
    ja .l323_4
.l323_3:
    testq %r15, %r15
    je .l323_5
    testq %rax, %rax
    je .l323_5
    leaq (%r15,%r14), %rdx
    xorl %esi, %esi
.l323_6:
    movb 12(%rsp,%rsi), %dil
    movb %dil, (%rdx,%rsi)
    incq %rsi
    cmpq %rax, %rsi
    jl .l323_6
.l323_5:
    cmpl $0, (%rbx)
    je .l323_7
    decq %r13
    addq $4, %rbx
    movq %rcx, %r14
    testq %r13, %r13
    jne .l323_1
    jmp .l323_8
.l323_0:
    xorl %ecx, %ecx
.l323_8:
    movq %rcx, %r14
    jmp .l323_9
.l323_2:
    movq $-1, %r14
.l323_9:
    testq %r15, %r15
    je .l323_10
.l323_4:
    movq 16(%rsp), %rax
    movq %rbx, (%rax)
.l323_10:
    movq %r14, %rax
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l323_7:
    testq %r15, %r15
    je .l323_10
    xorl %ebx, %ebx
    jmp .l323_4

wcsrtombs:
    movq %rdx, %rcx
    movq $-1, %rdx
    jmp wcsnrtombs

wcstombs:
    pushq %rax
    movq %rdx, %rcx
    movq %rsp, %rax
    movq %rsi, (%rax)
    movq %rax, %rsi
    movq $-1, %rdx
    callq wcsnrtombs
    popq %rcx
    retq

btowc:
    cmpl $128, %edi
    movl $-1, %eax
    cmovbl %edi, %eax
    retq

wctob:
    cmpl $128, %edi
    movl $-1, %eax
    cmovbl %edi, %eax
    retq

__mbstowcs_chk:
    subq $24, %rsp
    movq %rdx, %rcx
    leaq 16(%rsp), %rax
    movq %rsi, (%rax)
    leaq 8(%rsp), %r8
    movq $0, (%r8)
    movq %rax, %rsi
    movq $-1, %rdx
    callq mbsnrtowcs
    addq $24, %rsp
    retq

__wcstombs_chk:
    pushq %rax
    movq %rdx, %rcx
    movq %rsp, %rax
    movq %rsi, (%rax)
    movq %rax, %rsi
    movq $-1, %rdx
    callq wcsnrtombs
    popq %rcx
    retq

wcslen:
    movq $-1, %rax
.l330_0:
    cmpl $0, 4(%rdi,%rax,4)
    leaq 1(%rax), %rax
    jne .l330_0
    retq

wcsnlen:
    xorl %eax, %eax
    testq %rsi, %rsi
    je .l331_0
.l331_1:
    cmpl $0, (%rdi,%rax,4)
    je .l331_0
    incq %rax
    cmpq %rax, %rsi
    jne .l331_1
    movq %rsi, %rax
.l331_0:
    retq

wmemcpy:
    shlq $2, %rdx
    jmp memcpy

wmemmove:
    shlq $2, %rdx
    jmp memmove

wmemset:
    movq %rdi, %rax
    testq %rdx, %rdx
    je .l334_0
    xorl %ecx, %ecx
.l334_1:
    movl %esi, (%rax,%rcx,4)
    incq %rcx
    cmpq %rcx, %rdx
    jne .l334_1
.l334_0:
    retq

wmemchr:
    testq %rdx, %rdx
    je .l335_0
    movq %rdi, %rax
.l335_1:
    cmpl %esi, (%rax)
    je .l335_2
    addq $4, %rax
    decq %rdx
    jne .l335_1
.l335_0:
    xorl %eax, %eax
.l335_2:
    retq

wmemcmp:
    testq %rdx, %rdx
    je .l336_0
    xorl %eax, %eax
.l336_1:
    movl (%rsi,%rax,4), %ecx
    cmpl %ecx, (%rdi,%rax,4)
    jne .l336_2
    incq %rax
    cmpq %rax, %rdx
    jne .l336_1
.l336_0:
    xorl %eax, %eax
    retq
.l336_2:
    setge %al
    movzbl %al, %eax
    leal -1(,%rax,2), %eax
    retq

wcpcpy:
    movq %rdi, %rax
    movl (%rsi), %ecx
    movl %ecx, (%rdi)
    testl %ecx, %ecx
    je .l337_0
    addq $4, %rsi
.l337_1:
    movl (%rsi), %ecx
    movl %ecx, 4(%rax)
    addq $4, %rax
    addq $4, %rsi
    testl %ecx, %ecx
    jne .l337_1
.l337_0:
    retq

wcscpy:
    movq %rdi, %rax
    movl (%rsi), %ecx
    movl %ecx, (%rdi)
    testl %ecx, %ecx
    je .l338_0
    movl $4, %ecx
.l338_1:
    movl (%rsi,%rcx), %edx
    movl %edx, (%rax,%rcx)
    addq $4, %rcx
    testl %edx, %edx
    jne .l338_1
.l338_0:
    retq

wcsncpy:
    movq %rdi, %rax
    xorl %ecx, %ecx
    testq %rdx, %rdx
    je .l339_0
.l339_1:
    movl (%rsi,%rcx,4), %edi
    testl %edi, %edi
    je .l339_0
    movl %edi, (%rax,%rcx,4)
    incq %rcx
    cmpq %rcx, %rdx
    jne .l339_1
    jmp .l339_2
.l339_0:
    cmpq %rdx, %rcx
    jae .l339_2
.l339_3:
    movl $0, (%rax,%rcx,4)
    incq %rcx
    cmpq %rcx, %rdx
    jne .l339_3
.l339_2:
    retq

wcscat:
    movq %rdi, %rax
    movq %rdi, %rcx
.l340_0:
    cmpl $0, (%rcx)
    leaq 4(%rcx), %rcx
    jne .l340_0
    movl (%rsi), %edx
    movl %edx, -4(%rcx)
    testl %edx, %edx
    je .l340_1
    addq $4, %rsi
.l340_2:
    movl (%rsi), %edx
    movl %edx, (%rcx)
    addq $4, %rsi
    addq $4, %rcx
    testl %edx, %edx
    jne .l340_2
.l340_1:
    retq

wcsncat:
    pushq %r15
    pushq %r14
    pushq %rbx
    movq %rdi, %rbx
    leaq -4(%rdi), %r14
.l341_0:
    cmpl $0, 4(%r14)
    leaq 4(%r14), %r14
    jne .l341_0
    xorl %r15d, %r15d
    testq %rdx, %rdx
    je .l341_1
.l341_2:
    cmpl $0, (%rsi,%r15,4)
    je .l341_1
    incq %r15
    cmpq %r15, %rdx
    jne .l341_2
    movq %rdx, %r15
.l341_1:
    leaq (,%r15,4), %rdx
    movq %r14, %rdi
    callq memcpy
    movl $0, (%r14,%r15,4)
    movq %rbx, %rax
    popq %rbx
    popq %r14
    popq %r15
    retq

wcsncmp:
    testq %rdx, %rdx
    je .l342_0
    decq %rdx
    xorl %ecx, %ecx
    xorl %eax, %eax
.l342_1:
    movl (%rdi,%rcx,4), %r8d
    cmpl (%rsi,%rcx,4), %r8d
    jne .l342_2
    testl %r8d, %r8d
    je .l342_3
    leaq 1(%rcx), %r8
    cmpq %rcx, %rdx
    movq %r8, %rcx
    jne .l342_1
.l342_3:
    retq
.l342_0:
    xorl %eax, %eax
    retq
.l342_2:
    setge %al
    movzbl %al, %eax
    leal -1(,%rax,2), %eax
    retq

wcscmp:
    xorl %ecx, %ecx
    xorl %eax, %eax
.l343_0:
    movl (%rdi,%rcx,4), %edx
    cmpl (%rsi,%rcx,4), %edx
    jne .l343_1
    testl %edx, %edx
    je .l343_2
    leaq 1(%rcx), %rdx
    cmpq $-2, %rcx
    movq %rdx, %rcx
    jne .l343_0
.l343_2:
    retq
.l343_1:
    setge %al
    movzbl %al, %eax
    leal -1(,%rax,2), %eax
    retq

wcscoll:
    xorl %ecx, %ecx
    xorl %eax, %eax
.l344_0:
    movl (%rdi,%rcx,4), %edx
    cmpl (%rsi,%rcx,4), %edx
    jne .l344_1
    testl %edx, %edx
    je .l344_2
    leaq 1(%rcx), %rdx
    cmpq $-2, %rcx
    movq %rdx, %rcx
    jne .l344_0
.l344_2:
    retq
.l344_1:
    setge %al
    movzbl %al, %eax
    leal -1(,%rax,2), %eax
    retq

wcschr:
    movq %rdi, %rax
    movl (%rdi), %ecx
.l345_0:
    cmpl %esi, %ecx
    je .l345_1
    testl %ecx, %ecx
    je .l345_2
    movl 4(%rax), %ecx
    addq $4, %rax
    jmp .l345_0
.l345_2:
    xorl %eax, %eax
.l345_1:
    retq

wcsrchr:
    xorl %eax, %eax
.l346_0:
    movl (%rdi), %ecx
    cmpl %esi, %ecx
    cmoveq %rdi, %rax
    addq $4, %rdi
    testl %ecx, %ecx
    jne .l346_0
    retq

wcsspn:
    movl (%rdi), %ecx
    testl %ecx, %ecx
    je .l347_0
    movl (%rsi), %edx
    addq $4, %rsi
    xorl %eax, %eax
.l347_1:
    cmpl %ecx, %edx
    je .l347_2
    movq %rsi, %r8
    movl %edx, %r9d
.l347_3:
    testl %r9d, %r9d
    je .l347_4
    movl (%r8), %r9d
    addq $4, %r8
    cmpl %ecx, %r9d
    jne .l347_3
.l347_2:
    movl 4(%rdi,%rax,4), %ecx
    incq %rax
    testl %ecx, %ecx
    jne .l347_1
.l347_4:
    retq
.l347_0:
    xorl %eax, %eax
    retq

wcscspn:
    movl (%rdi), %ecx
    testl %ecx, %ecx
    je .l348_0
    movl (%rsi), %edx
    addq $4, %rsi
    xorl %eax, %eax
.l348_1:
    cmpl %ecx, %edx
    je .l348_2
    movq %rsi, %r8
    movl %edx, %r9d
.l348_3:
    testl %r9d, %r9d
    je .l348_4
    movl (%r8), %r9d
    addq $4, %r8
    cmpl %ecx, %r9d
    jne .l348_3
    jmp .l348_2
.l348_4:
    movl 4(%rdi,%rax,4), %ecx
    incq %rax
    testl %ecx, %ecx
    jne .l348_1
    jmp .l348_2
.l348_0:
    xorl %eax, %eax
.l348_2:
    retq

wcspbrk:
    movl (%rdi), %ecx
    testl %ecx, %ecx
    je .l349_0
    movl (%rsi), %edx
    addq $4, %rsi
    xorl %eax, %eax
.l349_1:
    cmpl %ecx, %edx
    je .l349_2
    movq %rsi, %r8
    movl %edx, %r9d
.l349_3:
    testl %r9d, %r9d
    je .l349_4
    movl (%r8), %r9d
    addq $4, %r8
    cmpl %ecx, %r9d
    jne .l349_3
    jmp .l349_2
.l349_4:
    movl 4(%rdi,%rax,4), %ecx
    incq %rax
    testl %ecx, %ecx
    jne .l349_1
    jmp .l349_2
.l349_0:
    xorl %eax, %eax
.l349_2:
    leaq (%rdi,%rax,4), %rcx
    xorl %eax, %eax
    cmpl $0, (%rcx)
    cmovneq %rcx, %rax
    retq

wcsstr:
    movq %rdi, %rax
    xorl %ecx, %ecx
.l350_0:
    cmpl $0, (%rsi,%rcx,4)
    leaq 1(%rcx), %rcx
    jne .l350_0
    cmpq $1, %rcx
    jne .l350_1
.l350_2:
    retq
.l350_1:
    movl $2, %edx
.l350_3:
    movl -8(%rax,%rdx,4), %edi
    cmpl -8(%rsi,%rdx,4), %edi
    jne .l350_4
    testl %edi, %edi
    je .l350_2
    leaq 1(%rdx), %rdi
    cmpq %rdx, %rcx
    movq %rdi, %rdx
    jne .l350_3
    jmp .l350_2
.l350_4:
    cmpl $0, (%rax)
    je .l350_5
    addq $4, %rax
    jmp .l350_1
.l350_5:
    xorl %eax, %eax
    retq

wcstok:
    testq %rdi, %rdi
    jne .l351_0
    movq (%rdx), %rdi
    testq %rdi, %rdi
    je .l351_1
.l351_0:
    movl (%rdi), %ecx
    testl %ecx, %ecx
    je .l351_2
    movl (%rsi), %eax
    leaq 4(%rsi), %r9
    xorl %r8d, %r8d
.l351_3:
    cmpl %ecx, %eax
    je .l351_4
    movq %r9, %r10
    movl %eax, %r11d
.l351_5:
    testl %r11d, %r11d
    je .l351_6
    movl (%r10), %r11d
    addq $4, %r10
    cmpl %ecx, %r11d
    jne .l351_5
.l351_4:
    movl 4(%rdi,%r8,4), %ecx
    incq %r8
    testl %ecx, %ecx
    jne .l351_3
.l351_2:
    movq $0, (%rdx)
.l351_1:
    xorl %eax, %eax
    retq
.l351_6:
    leaq (%rdi,%r8,4), %rax
    movl (%rsi), %r8d
    addq $4, %rsi
    xorl %edi, %edi
.l351_7:
    cmpl %ecx, %r8d
    je .l351_8
    movq %rsi, %r9
    movl %r8d, %r10d
.l351_9:
    testl %r10d, %r10d
    je .l351_10
    movl (%r9), %r10d
    addq $4, %r9
    cmpl %ecx, %r10d
    jne .l351_9
    jmp .l351_8
.l351_10:
    movl 4(%rax,%rdi,4), %ecx
    incq %rdi
    testl %ecx, %ecx
    jne .l351_7
.l351_8:
    xorl %ecx, %ecx
    leaq (%rax,%rdi,4), %rsi
    addq $4, %rsi
    cmpl $0, -4(%rsi)
    cmovneq %rsi, %rcx
    movq %rcx, (%rdx)
    movl $0, -4(%rsi)
    retq

wcsdup:
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rdi, %rbx
    xorl %r14d, %r14d
.l352_0:
    cmpl $0, (%rbx,%r14)
    leaq 4(%r14), %r14
    jne .l352_0
    movq %r14, %rdi
    callq malloc
    testq %rax, %rax
    je .l352_1
    movq %rax, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    addq $8, %rsp
    popq %rbx
    popq %r14
    jmp memcpy
.l352_1:
    xorl %eax, %eax
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq

towlower:
    leal -91(%rdi), %ecx
    leal 32(%rdi), %eax
    cmpl $-26, %ecx
    cmovbl %edi, %eax
    retq

towupper:
    leal -123(%rdi), %ecx
    leal -32(%rdi), %eax
    cmpl $-26, %ecx
    cmovbl %edi, %eax
    retq

iswupper:
    addl $-65, %edi
    xorl %eax, %eax
    cmpl $26, %edi
    setb %al
    retq

iswlower:
    addl $-97, %edi
    xorl %eax, %eax
    cmpl $26, %edi
    setb %al
    retq

iswdigit:
    addl $-48, %edi
    xorl %eax, %eax
    cmpl $10, %edi
    setb %al
    retq

iswalpha:
    andl $-33, %edi
    addl $-65, %edi
    xorl %eax, %eax
    cmpl $26, %edi
    setb %al
    retq

iswalnum:
    movl %edi, %eax
    andl $-33, %eax
    addl $-65, %eax
    cmpl $26, %eax
    setb %al
    addl $-48, %edi
    cmpl $10, %edi
    setb %cl
    orb %al, %cl
    movzbl %cl, %eax
    retq

iswxdigit:
    leal -48(%rdi), %eax
    cmpl $10, %eax
    setb %al
    orl $32, %edi
    addl $-97, %edi
    cmpl $6, %edi
    setb %cl
    orb %al, %cl
    movzbl %cl, %eax
    retq

iswspace:
    cmpl $32, %edi
    sete %al
    addl $-9, %edi
    cmpl $5, %edi
    setb %cl
    orb %al, %cl
    movzbl %cl, %eax
    retq

iswblank:
    cmpl $32, %edi
    sete %al
    cmpl $9, %edi
    sete %cl
    orb %al, %cl
    movzbl %cl, %eax
    retq

iswcntrl:
    cmpl $32, %edi
    setb %al
    cmpl $127, %edi
    sete %cl
    orb %al, %cl
    movzbl %cl, %eax
    retq

iswgraph:
    addl $-33, %edi
    xorl %eax, %eax
    cmpl $94, %edi
    setb %al
    retq

iswprint:
    addl $-32, %edi
    xorl %eax, %eax
    cmpl $95, %edi
    setb %al
    retq

iswpunct:
    leal -127(%rdi), %ecx
    xorl %eax, %eax
    cmpl $-94, %ecx
    jb .l366_0
    movl %edi, %eax
    andl $95, %eax
    addl $-91, %eax
    cmpl $-26, %eax
    setb %al
    addl $-58, %edi
    cmpl $-10, %edi
    setb %cl
    andb %al, %cl
    movzbl %cl, %eax
.l366_0:
    retq

wcscasecmp:
    movl (%rdi), %eax
    leal -91(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $-26, %edx
    cmovbl %eax, %ecx
    movl (%rsi), %eax
    leal -91(%rax), %r8d
    leal 32(%rax), %edx
    cmpl $-26, %r8d
    cmovbl %eax, %edx
    cmpl %edx, %ecx
    jne .l367_0
    movl $4, %eax
.l367_1:
    testl %ecx, %ecx
    je .l367_2
    movl (%rdi,%rax), %edx
    leal -91(%rdx), %r8d
    leal 32(%rdx), %ecx
    cmpl $-26, %r8d
    cmovbl %edx, %ecx
    movl (%rsi,%rax), %r8d
    leal -91(%r8), %r9d
    leal 32(%r8), %edx
    cmpl $-26, %r9d
    cmovbl %r8d, %edx
    addq $4, %rax
    cmpl %edx, %ecx
    je .l367_1
.l367_0:
    xorl %eax, %eax
    cmpl %edx, %ecx
    sbbl %eax, %eax
    orl $1, %eax
    retq
.l367_2:
    xorl %eax, %eax
    retq

wcstol:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %eax, %eax
    movabsq $36028797018964075, %rcx
.l368_0:
    movl (%r14,%rax,4), %esi
    leal -58(%rsi), %edi
    cmpl $-11, %edi
    ja .l368_1
    movl %esi, %edi
    andl $-33, %edi
    addl $-91, %edi
    cmpl $-27, %edi
    ja .l368_1
    cmpl $32, %esi
    sete %dil
    leal -9(%rsi), %r8d
    cmpl $5, %r8d
    setb %r8b
    orb %dil, %r8b
    jne .l368_1
    addl $-40, %esi
    cmpl $55, %esi
    ja .l368_2
    btq %rsi, %rcx
    jae .l368_2
.l368_1:
    incq %rax
    jmp .l368_0
.l368_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l368_3
    xorl %ecx, %ecx
.l368_4:
    movb (%r14,%rcx,4), %sil
    movb %sil, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l368_4
.l368_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq strtol
    testq %rbx, %rbx
    je .l368_5
    movq -32(%rbp), %rcx
    subq %r15, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l368_5:
    leaq -24(%rbp), %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq

__isoc23_wcstol:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %eax, %eax
    movabsq $36028797018964075, %rcx
.l369_0:
    movl (%r14,%rax,4), %esi
    leal -58(%rsi), %edi
    cmpl $-11, %edi
    ja .l369_1
    movl %esi, %edi
    andl $-33, %edi
    addl $-91, %edi
    cmpl $-27, %edi
    ja .l369_1
    cmpl $32, %esi
    sete %dil
    leal -9(%rsi), %r8d
    cmpl $5, %r8d
    setb %r8b
    orb %dil, %r8b
    jne .l369_1
    addl $-40, %esi
    cmpl $55, %esi
    ja .l369_2
    btq %rsi, %rcx
    jae .l369_2
.l369_1:
    incq %rax
    jmp .l369_0
.l369_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l369_3
    xorl %ecx, %ecx
.l369_4:
    movb (%r14,%rcx,4), %sil
    movb %sil, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l369_4
.l369_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq __isoc23_strtol
    testq %rbx, %rbx
    je .l369_5
    movq -32(%rbp), %rcx
    subq %r15, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l369_5:
    leaq -24(%rbp), %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq

wcstoul:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %eax, %eax
    movabsq $36028797018964075, %rcx
.l370_0:
    movl (%r14,%rax,4), %esi
    leal -58(%rsi), %edi
    cmpl $-11, %edi
    ja .l370_1
    movl %esi, %edi
    andl $-33, %edi
    addl $-91, %edi
    cmpl $-27, %edi
    ja .l370_1
    cmpl $32, %esi
    sete %dil
    leal -9(%rsi), %r8d
    cmpl $5, %r8d
    setb %r8b
    orb %dil, %r8b
    jne .l370_1
    addl $-40, %esi
    cmpl $55, %esi
    ja .l370_2
    btq %rsi, %rcx
    jae .l370_2
.l370_1:
    incq %rax
    jmp .l370_0
.l370_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l370_3
    xorl %ecx, %ecx
.l370_4:
    movb (%r14,%rcx,4), %sil
    movb %sil, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l370_4
.l370_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq strtoul
    testq %rbx, %rbx
    je .l370_5
    movq -32(%rbp), %rcx
    subq %r15, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l370_5:
    leaq -24(%rbp), %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq

__isoc23_wcstoul:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %eax, %eax
    movabsq $36028797018964075, %rcx
.l371_0:
    movl (%r14,%rax,4), %esi
    leal -58(%rsi), %edi
    cmpl $-11, %edi
    ja .l371_1
    movl %esi, %edi
    andl $-33, %edi
    addl $-91, %edi
    cmpl $-27, %edi
    ja .l371_1
    cmpl $32, %esi
    sete %dil
    leal -9(%rsi), %r8d
    cmpl $5, %r8d
    setb %r8b
    orb %dil, %r8b
    jne .l371_1
    addl $-40, %esi
    cmpl $55, %esi
    ja .l371_2
    btq %rsi, %rcx
    jae .l371_2
.l371_1:
    incq %rax
    jmp .l371_0
.l371_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l371_3
    xorl %ecx, %ecx
.l371_4:
    movb (%r14,%rcx,4), %sil
    movb %sil, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l371_4
.l371_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq __isoc23_strtoul
    testq %rbx, %rbx
    je .l371_5
    movq -32(%rbp), %rcx
    subq %r15, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l371_5:
    leaq -24(%rbp), %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq

wcstoll:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %eax, %eax
    movabsq $36028797018964075, %rcx
.l372_0:
    movl (%r14,%rax,4), %esi
    leal -58(%rsi), %edi
    cmpl $-11, %edi
    ja .l372_1
    movl %esi, %edi
    andl $-33, %edi
    addl $-91, %edi
    cmpl $-27, %edi
    ja .l372_1
    cmpl $32, %esi
    sete %dil
    leal -9(%rsi), %r8d
    cmpl $5, %r8d
    setb %r8b
    orb %dil, %r8b
    jne .l372_1
    addl $-40, %esi
    cmpl $55, %esi
    ja .l372_2
    btq %rsi, %rcx
    jae .l372_2
.l372_1:
    incq %rax
    jmp .l372_0
.l372_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l372_3
    xorl %ecx, %ecx
.l372_4:
    movb (%r14,%rcx,4), %sil
    movb %sil, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l372_4
.l372_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq strtoll
    testq %rbx, %rbx
    je .l372_5
    movq -32(%rbp), %rcx
    subq %r15, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l372_5:
    leaq -24(%rbp), %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq

__isoc23_wcstoll:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %eax, %eax
    movabsq $36028797018964075, %rcx
.l373_0:
    movl (%r14,%rax,4), %esi
    leal -58(%rsi), %edi
    cmpl $-11, %edi
    ja .l373_1
    movl %esi, %edi
    andl $-33, %edi
    addl $-91, %edi
    cmpl $-27, %edi
    ja .l373_1
    cmpl $32, %esi
    sete %dil
    leal -9(%rsi), %r8d
    cmpl $5, %r8d
    setb %r8b
    orb %dil, %r8b
    jne .l373_1
    addl $-40, %esi
    cmpl $55, %esi
    ja .l373_2
    btq %rsi, %rcx
    jae .l373_2
.l373_1:
    incq %rax
    jmp .l373_0
.l373_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l373_3
    xorl %ecx, %ecx
.l373_4:
    movb (%r14,%rcx,4), %sil
    movb %sil, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l373_4
.l373_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq __isoc23_strtoll
    testq %rbx, %rbx
    je .l373_5
    movq -32(%rbp), %rcx
    subq %r15, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l373_5:
    leaq -24(%rbp), %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq

wcstoull:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %eax, %eax
    movabsq $36028797018964075, %rcx
.l374_0:
    movl (%r14,%rax,4), %esi
    leal -58(%rsi), %edi
    cmpl $-11, %edi
    ja .l374_1
    movl %esi, %edi
    andl $-33, %edi
    addl $-91, %edi
    cmpl $-27, %edi
    ja .l374_1
    cmpl $32, %esi
    sete %dil
    leal -9(%rsi), %r8d
    cmpl $5, %r8d
    setb %r8b
    orb %dil, %r8b
    jne .l374_1
    addl $-40, %esi
    cmpl $55, %esi
    ja .l374_2
    btq %rsi, %rcx
    jae .l374_2
.l374_1:
    incq %rax
    jmp .l374_0
.l374_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l374_3
    xorl %ecx, %ecx
.l374_4:
    movb (%r14,%rcx,4), %sil
    movb %sil, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l374_4
.l374_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq strtoull
    testq %rbx, %rbx
    je .l374_5
    movq -32(%rbp), %rcx
    subq %r15, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l374_5:
    leaq -24(%rbp), %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq

__isoc23_wcstoull:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %eax, %eax
    movabsq $36028797018964075, %rcx
.l375_0:
    movl (%r14,%rax,4), %esi
    leal -58(%rsi), %edi
    cmpl $-11, %edi
    ja .l375_1
    movl %esi, %edi
    andl $-33, %edi
    addl $-91, %edi
    cmpl $-27, %edi
    ja .l375_1
    cmpl $32, %esi
    sete %dil
    leal -9(%rsi), %r8d
    cmpl $5, %r8d
    setb %r8b
    orb %dil, %r8b
    jne .l375_1
    addl $-40, %esi
    cmpl $55, %esi
    ja .l375_2
    btq %rsi, %rcx
    jae .l375_2
.l375_1:
    incq %rax
    jmp .l375_0
.l375_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l375_3
    xorl %ecx, %ecx
.l375_4:
    movb (%r14,%rcx,4), %sil
    movb %sil, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l375_4
.l375_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq __isoc23_strtoull
    testq %rbx, %rbx
    je .l375_5
    movq -32(%rbp), %rcx
    subq %r15, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l375_5:
    leaq -24(%rbp), %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq

wcstof:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %eax, %eax
    movabsq $36028797018964075, %rcx
.l376_0:
    movl (%r14,%rax,4), %edx
    leal -58(%rdx), %esi
    cmpl $-11, %esi
    ja .l376_1
    movl %edx, %esi
    andl $-33, %esi
    addl $-91, %esi
    cmpl $-27, %esi
    ja .l376_1
    cmpl $32, %edx
    sete %sil
    leal -9(%rdx), %edi
    cmpl $5, %edi
    setb %dil
    orb %sil, %dil
    jne .l376_1
    addl $-40, %edx
    cmpl $55, %edx
    ja .l376_2
    btq %rdx, %rcx
    jae .l376_2
.l376_1:
    incq %rax
    jmp .l376_0
.l376_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l376_3
    xorl %ecx, %ecx
.l376_4:
    movb (%r14,%rcx,4), %dl
    movb %dl, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l376_4
.l376_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq strtof
    testq %rbx, %rbx
    je .l376_5
    movq -32(%rbp), %rax
    subq %r15, %rax
    leaq (%r14,%rax,4), %rax
    movq %rax, (%rbx)
.l376_5:
    leaq -24(%rbp), %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq

wcstod:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %eax, %eax
    movabsq $36028797018964075, %rcx
.l377_0:
    movl (%r14,%rax,4), %edx
    leal -58(%rdx), %esi
    cmpl $-11, %esi
    ja .l377_1
    movl %edx, %esi
    andl $-33, %esi
    addl $-91, %esi
    cmpl $-27, %esi
    ja .l377_1
    cmpl $32, %edx
    sete %sil
    leal -9(%rdx), %edi
    cmpl $5, %edi
    setb %dil
    orb %sil, %dil
    jne .l377_1
    addl $-40, %edx
    cmpl $55, %edx
    ja .l377_2
    btq %rdx, %rcx
    jae .l377_2
.l377_1:
    incq %rax
    jmp .l377_0
.l377_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l377_3
    xorl %ecx, %ecx
.l377_4:
    movb (%r14,%rcx,4), %dl
    movb %dl, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l377_4
.l377_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq strtod
    testq %rbx, %rbx
    je .l377_5
    movq -32(%rbp), %rax
    subq %r15, %rax
    leaq (%r14,%rax,4), %rax
    movq %rax, (%rbx)
.l377_5:
    leaq -24(%rbp), %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq

wcstold:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %eax, %eax
    movabsq $36028797018964075, %rcx
.l378_0:
    movl (%r14,%rax,4), %edx
    leal -58(%rdx), %esi
    cmpl $-11, %esi
    ja .l378_1
    movl %edx, %esi
    andl $-33, %esi
    addl $-91, %esi
    cmpl $-27, %esi
    ja .l378_1
    cmpl $32, %edx
    sete %sil
    leal -9(%rdx), %edi
    cmpl $5, %edi
    setb %dil
    orb %sil, %dil
    jne .l378_1
    addl $-40, %edx
    cmpl $55, %edx
    ja .l378_2
    btq %rdx, %rcx
    jae .l378_2
.l378_1:
    incq %rax
    jmp .l378_0
.l378_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l378_3
    xorl %ecx, %ecx
.l378_4:
    movb (%r14,%rcx,4), %dl
    movb %dl, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l378_4
.l378_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq strtold
    testq %rbx, %rbx
    je .l378_5
    movq -32(%rbp), %rax
    subq %r15, %rax
    leaq (%r14,%rax,4), %rax
    movq %rax, (%rbx)
.l378_5:
    leaq -24(%rbp), %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq

fgetwc:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movq %rdi, %rbx
    leaq 16(%rsp), %r14
    movq $0, (%r14)
    leaq 12(%rsp), %r15
    leaq 11(%rsp), %r12
.l379_0:
    movq %rbx, %rdi
    callq fgetc
    testl %eax, %eax
    js .l379_1
    movb %al, 11(%rsp)
    movl $1, %edx
    movq %r15, %rdi
    movq %r12, %rsi
    movq %r14, %rcx
    callq mbrtowc
    testq %rax, %rax
    jns .l379_2
    cmpq $-1, %rax
    jne .l379_0
    movl $-1, %eax
    jmp .l379_3
.l379_1:
    movl $-1, %eax
    cmpl $0, 20(%rsp)
    je .l379_3
    movl $84, __lasm_errno(%rip)
    jmp .l379_3
.l379_2:
    movl 12(%rsp), %eax
.l379_3:
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq

getwc:
    jmp fgetwc

getwchar:
    xorl %edi, %edi
    jmp fgetwc

fgetws:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    pushq %rax
    movq %rdx, %r14
    movq %rdi, %rbx
    cmpl $2, %esi
    movl $1, %r15d
    cmovgel %esi, %r15d
    decl %r15d
    xorl %r12d, %r12d
.l382_0:
    cmpq %r12, %r15
    je .l382_1
    movq %r14, %rdi
    callq fgetwc
    cmpl $-1, %eax
    je .l382_2
    movl %eax, (%rbx,%r12,4)
    incq %r12
    cmpl $10, %eax
    jne .l382_0
.l382_2:
    movl %r12d, %r15d
.l382_1:
    testl %r15d, %r15d
    je .l382_3
    movslq %r15d, %rax
    movl $0, (%rbx,%rax,4)
    jmp .l382_4
.l382_3:
    xorl %ebx, %ebx
.l382_4:
    movq %rbx, %rax
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq

ungetwc:
    movl $-1, %eax
    cmpl $127, %edi
    ja .l383_0
    pushq %rbx
    movl %edi, %ebx
    callq ungetc
    testl %eax, %eax
    movl $-1, %eax
    cmovnsl %ebx, %eax
    popq %rbx
.l383_0:
    retq

fputwc:
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $16, %rsp
    movq %rsi, %r14
    movl %edi, %ebx
    leaq 12(%rsp), %rdi
    movl %ebx, %esi
    callq wcrtomb
    testq %rax, %rax
    jle .l384_0
    movq %rax, %r15
    leaq 12(%rsp), %rdi
    movl $1, %esi
    movq %rax, %rdx
    movq %r14, %rcx
    callq fwrite
    cmpq %r15, %rax
    movl $-1, %eax
    cmovel %ebx, %eax
    jmp .l384_1
.l384_0:
    movl $-1, %eax
.l384_1:
    addq $16, %rsp
    popq %rbx
    popq %r14
    popq %r15
    retq

putwc:
    jmp fputwc

putwchar:
    movl $1, %esi
    jmp fputwc

fputws:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    subq $272, %rsp
    movq %rdi, 8(%rsp)
    testq %rdi, %rdi
    je .l387_0
    movq %rsi, %rbx
    leaq 16(%rsp), %r14
    leaq 8(%rsp), %r15
    movl $-1, %ebp
.l387_1:
    movl $256, %ecx
    movq %r14, %rdi
    movq %r15, %rsi
    movq $-1, %rdx
    callq wcsnrtombs
    testq %rax, %rax
    js .l387_2
    movq %rax, %r12
    movl $1, %esi
    movq %r14, %rdi
    movq %rax, %rdx
    movq %rbx, %rcx
    callq fwrite
    cmpq %r12, %rax
    jne .l387_2
    cmpq $0, 8(%rsp)
    jne .l387_1
.l387_0:
    movl $1, %ebp
.l387_2:
    movl %ebp, %eax
    addq $272, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    popq %rbp
    retq

fwide:
    movl %esi, %eax
    retq

__lasm_wide_state:
    .zero 8
    .balign 4

__lasm_text_state:
    .zero 8
    .balign 4

localeconv:
    movl $__lasm_conventions, %eax
    retq

setlocale:
    pushq %r14
    pushq %rbx
    pushq %rax
    cmpl $12, %edi
    jbe .l392_0
    xorl %ebx, %ebx
    jmp .l392_1
.l392_0:
    movq %rsi, %r14
    movl $.l392_2, %ebx
    testq %rsi, %rsi
    je .l392_1
    cmpb $0, (%r14)
    je .l392_1
    movl $.l392_2, %esi
    movq %r14, %rdi
    callq strcmp
    testl %eax, %eax
    je .l392_1
    movl $.l392_3, %esi
    movq %r14, %rdi
    callq strcmp
    testl %eax, %eax
    je .l392_1
    movl $.l392_4, %ebx
    movl $.l392_4, %esi
    movq %r14, %rdi
    callq strcmp
    testl %eax, %eax
    je .l392_1
    movl $.l392_5, %esi
    movq %r14, %rdi
    callq strcmp
    xorl %ebx, %ebx
    testl %eax, %eax
    movl $.l392_4, %eax
    cmoveq %rax, %rbx
.l392_1:
    movq %rbx, %rax
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq
    .section .rodata
.l392_2:
    .asciz "C"
.l392_3:
    .asciz "POSIX"
.l392_4:
    .asciz "C.UTF-8"
.l392_5:
    .asciz "C.utf8"
    .balign 4

strcoll:
    jmp strcmp

__lasm_conventions:
    .quad .l394_0, .l394_1, .l394_1, .l394_1, .l394_1, .l394_1, .l394_1, .l394_1
    .quad .l394_1, .l394_1
    .zero 14,127
    .zero 2
    .section .rodata
.l394_0:
    .asciz "."
.l394_1:
    .zero 1
    .balign 4

clock_gettime:
    movslq %edi, %rdi
    movl $228, %eax
    xorl %edx, %edx
    syscall
    testq %rax, %rax
    jns .l395_0
    movl %eax, %ecx
    negl %ecx
    movl %ecx, __lasm_errno(%rip)
.l395_0:
    sarq $63, %rax
    retq

gettimeofday:
    movq %rdi, %r8
    leaq -16(%rsp), %rsi
    movl $228, %eax
    xorl %edi, %edi
    xorl %edx, %edx
    syscall
    testq %rax, %rax
    jns .l396_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
.l396_0:
    movq -16(%rsp), %rax
    movq %rax, (%r8)
    movl -8(%rsp), %eax
    imulq $274877907, %rax, %rax
    shrq $38, %rax
    movq %rax, 8(%r8)
    xorl %eax, %eax
    retq

time:
    movq %rdi, %r8
    leaq -16(%rsp), %rsi
    movl $228, %eax
    xorl %edi, %edi
    xorl %edx, %edx
    syscall
    testq %rax, %rax
    jns .l397_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
.l397_0:
    movq -16(%rsp), %rax
    testq %r8, %r8
    je .l397_1
    movq %rax, (%r8)
.l397_1:
    retq

clock:
    leaq -16(%rsp), %rsi
    movl $228, %eax
    movl $2, %edi
    xorl %edx, %edx
    syscall
    testq %rax, %rax
    jns .l398_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
.l398_0:
    imulq $1000000, -16(%rsp), %rcx
    movl -8(%rsp), %eax
    imulq $274877907, %rax, %rax
    shrq $38, %rax
    addq %rcx, %rax
    retq

timespec_get:
    xorl %eax, %eax
    cmpl $1, %esi
    jne .l399_0
    movq %rdi, %rcx
    movl $228, %eax
    xorl %edi, %edi
    movq %rcx, %rsi
    xorl %edx, %edx
    syscall
    movq %rax, %rcx
    movl $1, %eax
    testq %rcx, %rcx
    js .l399_1
.l399_0:
    retq
.l399_1:
    negl %ecx
    movl %ecx, __lasm_errno(%rip)
    retq

difftime:
    subq %rsi, %rdi
    cvtsi2sd %rdi, %xmm0
    retq

__lasm_split:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    movabsq $1749024623285053783, %rcx
    movq %rdi, %rax
    imulq %rcx
    movq %rdx, %rax
    shrq $63, %rax
    sarq $13, %rdx
    addq %rax, %rdx
    movl $4294821199, %r8d
    leaq 59697(%r8), %r10
    imulq %rdx, %r10
    addq %rdi, %r10
    movslq %r10d, %rax
    sarq $31, %rax
    leaq (%rax,%rdx), %rcx
    leaq (%rax,%rdx), %rdi
    addq $719468, %rdi
    cmpq $-719468, %rcx
    leaq 573372(%rax,%rdx), %rax
    cmovgeq %rdi, %rax
    movabsq $4137408090565272301, %rdx
    imulq %rdx
    movq %rdx, %rax
    shrq $63, %rax
    sarq $15, %rdx
    addq %rax, %rdx
    imull %edx, %r8d
    addl %r8d, %edi
    movslq %edi, %rax
    imulq $1282606671, %rax, %rdi
    shrq $32, %rdi
    subl %eax, %edi
    movl %edi, %r8d
    shrl $31, %r8d
    sarl $10, %edi
    addl %r8d, %edi
    addl %eax, %edi
    imulq $-441679365, %rax, %r8
    shrq $32, %r8
    addl %eax, %r8d
    movl %r8d, %r9d
    shrl $31, %r9d
    sarl $15, %r8d
    addl %r9d, %r8d
    imulq $441679365, %rax, %r9
    shrq $32, %r9
    subl %eax, %r9d
    movl %r9d, %r11d
    shrl $31, %r11d
    sarl $17, %r9d
    addl %r11d, %r9d
    addl %r8d, %r9d
    addl %edi, %r9d
    movslq %r9d, %r8
    imulq $-1282606671, %r8, %rdi
    shrq $32, %rdi
    addl %r8d, %edi
    movl %edi, %r9d
    shrl $31, %r9d
    sarl $8, %edi
    addl %r9d, %edi
    imull $-365, %edi, %r9d
    imulq $1282606671, %r8, %r11
    shrq $32, %r11
    subl %r8d, %r11d
    movl %r11d, %ebx
    shrl $31, %ebx
    sarl $10, %r11d
    addl %ebx, %r11d
    imulq $120494425, %r8, %r8
    movq %r8, %rbx
    shrq $63, %rbx
    shrq $32, %r8
    sarl $10, %r8d
    addl %ebx, %r8d
    addl %eax, %r8d
    addl %r11d, %r8d
    addl %r9d, %r8d
    imulq $400, %rdx, %rax
    movslq %edi, %r9
    addq %rax, %r9
    xorl %eax, %eax
    cmpl $306, %r8d
    setge %al
    leaq (%rax,%r9), %rdx
    addq $2147481748, %rdx
    shrq $32, %rdx
    jne .l401_0
    addq %rax, %r9
    leal 86400(%r10), %ebp
    testl %r10d, %r10d
    cmovnsl %r10d, %ebp
    addl $-1900, %r9d
    leal (%r8,%r8,4), %eax
    leal (%r8,%r8,4), %edx
    addl $2, %edx
    movslq %edx, %rdx
    imulq $-701792041, %rdx, %rdx
    shrq $32, %rdx
    leal (%rdx,%rax), %r10d
    addl $2, %r10d
    movl %r10d, %r11d
    shrl $31, %r11d
    sarl $7, %r10d
    leal (%r10,%r11), %ebx
    addq $4, %rcx
    movabsq $5270498306774157605, %rdx
    movq %rcx, %rax
    imulq %rdx
    movq %rdx, %rax
    shrq $63, %rax
    shrq %rdx
    addl %eax, %edx
    leal (,%rdx,8), %eax
    subl %eax, %edx
    leal (%rcx,%rdx), %eax
    movslq %ebp, %r15
    imulq $-2004318071, %r15, %r14
    shrq $32, %r14
    addl %r15d, %r14d
    movl %r14d, %ebp
    shrl $31, %ebp
    sarl $5, %r14d
    addl %ebp, %r14d
    imull $60, %r14d, %ebp
    imulq $-1851608123, %r15, %r12
    shrq $32, %r12
    addl %r15d, %r12d
    subl %ebp, %r15d
    movl %r15d, (%rsi)
    movslq %r14d, %r14
    imulq $-2004318071, %r14, %r15
    shrq $32, %r15
    addl %r14d, %r15d
    movl %r15d, %ebp
    shrl $31, %ebp
    sarl $5, %r15d
    addl %ebp, %r15d
    imull $60, %r15d, %ebp
    subl %ebp, %r14d
    movl %r14d, 4(%rsi)
    movl %r12d, %ebp
    shrl $31, %ebp
    sarl $11, %r12d
    addl %ebp, %r12d
    movl %r12d, 8(%rsi)
    imull $153, %ebx, %ebx
    addl $2, %ebx
    movslq %ebx, %rbx
    imulq $-1717986919, %rbx, %rbx
    movq %rbx, %r14
    shrq $63, %r14
    sarq $33, %rbx
    addl %r14d, %ebx
    addl %r8d, %ebx
    incl %ebx
    movl %ebx, 12(%rsi)
    cmpl $306, %r8d
    leal 2(%r10,%r11), %ebx
    leal -10(%r10,%r11), %r10d
    cmovll %ebx, %r10d
    testl %eax, %eax
    leal 7(%rcx,%rdx), %ecx
    cmovnsl %eax, %ecx
    movl %r10d, 16(%rsi)
    movl %r9d, 20(%rsi)
    movl %ecx, 24(%rsi)
    cmpl $305, %r8d
    jg .l401_1
    addl $59, %r8d
    xorl %eax, %eax
    testb $3, %dil
    jne .l401_2
    imull $-1030792151, %edi, %eax
    addl $85899344, %eax
    rorl $2, %eax
    cmpl $42949673, %eax
    setae %al
    testb $12, %dil
    sete %cl
    orb %al, %cl
    movzbl %cl, %eax
.l401_2:
    addl %eax, %r8d
    jmp .l401_3
.l401_0:
    movl $75, __lasm_errno(%rip)
    xorl %esi, %esi
    jmp .l401_4
.l401_1:
    addl $-306, %r8d
.l401_3:
    movl %r8d, 28(%rsi)
    movl $0, 32(%rsi)
.l401_4:
    movq %rsi, %rax
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    popq %rbp
    retq

gmtime_r:
    movq $0, 40(%rsi)
    movq $.l402_0, 48(%rsi)
    movq (%rdi), %rdi
    jmp __lasm_split
    .section .rodata
.l402_0:
    .asciz "GMT"
    .balign 4

localtime_r:
    movq $0, 40(%rsi)
    movq $.l403_0, 48(%rsi)
    movq (%rdi), %rdi
    jmp __lasm_split
    .section .rodata
.l403_0:
    .asciz "UTC"
    .balign 4

gmtime:
    movq $0, __lasm_date+40(%rip)
    movq $.l404_0, __lasm_date+48(%rip)
    movq (%rdi), %rdi
    movl $__lasm_date, %esi
    jmp __lasm_split
    .section .rodata
.l404_0:
    .asciz "GMT"
    .balign 4

localtime:
    movq $0, __lasm_date+40(%rip)
    movq $.l405_0, __lasm_date+48(%rip)
    movq (%rdi), %rdi
    movl $__lasm_date, %esi
    jmp __lasm_split
    .section .rodata
.l405_0:
    .asciz "UTC"
    .balign 4

__lasm_join:
    pushq %rbx
    movq %rdi, %rsi
    movslq 16(%rdi), %rax
    imulq $715827883, %rax, %rcx
    movq %rcx, %rdx
    shrq $63, %rdx
    sarq $33, %rcx
    addl %edx, %ecx
    leal (,%rcx,4), %edx
    leal (%rdx,%rdx,2), %edx
    subl %edx, %eax
    leal 12(%rax), %edx
    movl %eax, %edi
    sarl $31, %edi
    addl %ecx, %edi
    testl %eax, %eax
    cmovnsl %eax, %edx
    movslq 20(%rsi), %rax
    movslq %edi, %r8
    addq %rax, %r8
    leal 65534(%rdx), %eax
    leal 10(%rdx), %edi
    xorl %ecx, %ecx
    cmpl $2, %edx
    cmovgel %eax, %edi
    setl %cl
    subq %rcx, %r8
    leaq 1900(%r8), %rax
    leaq 1501(%r8), %rcx
    testq %rax, %rax
    cmovnsq %rax, %rcx
    movabsq $-6640827866535438581, %rdx
    movq %rcx, %rax
    imulq %rdx
    addq %rcx, %rdx
    movq %rdx, %rax
    shrq $63, %rax
    sarq $8, %rdx
    addq %rax, %rdx
    movl $4294966896, %eax
    imulq %rdx, %rax
    addq %rax, %r8
    addq $1900, %r8
    imulq $146097, %rdx, %rcx
    movabsq $1567663063040, %rax
    imulq %r8, %rax
    sarq $32, %rax
    leal 3(%r8), %edx
    testl %r8d, %r8d
    cmovnsl %r8d, %edx
    sarl $2, %edx
    movslq %edx, %rdx
    movslq %r8d, %r8
    imulq $-1374389535, %r8, %r8
    movq %r8, %r9
    shrq $63, %r9
    sarq $37, %r8
    addl %r9d, %r8d
    movslq %r8d, %r8
    imull $153, %edi, %edi
    addl $2, %edi
    movswl %di, %edi
    imull $26215, %edi, %edi
    movl %edi, %r9d
    shrl $31, %r9d
    sarl $17, %edi
    addl %r9d, %edi
    movswq %di, %rdi
    movslq 12(%rsi), %r9
    addq %rdi, %r9
    addq %rcx, %r9
    addq %rax, %r9
    addq %rdx, %r9
    addq %r8, %r9
    imulq $86400, %r9, %rax
    movslq 8(%rsi), %rcx
    imulq $3600, %rcx, %rcx
    movslq 4(%rsi), %rdx
    imulq $60, %rdx, %rdx
    addq %rcx, %rdx
    movslq (%rsi), %rcx
    addq %rdx, %rcx
    movabsq $-62162121600, %rbx
    addq %rcx, %rbx
    addq %rax, %rbx
    movq %rbx, %rdi
    callq __lasm_split
    xorl %ecx, %ecx
    cmpq $1, %rax
    sbbq %rcx, %rcx
    orq %rbx, %rcx
    movq %rcx, %rax
    popq %rbx
    retq

mktime:
    movq $0, 40(%rdi)
    movq $.l407_0, 48(%rdi)
    jmp __lasm_join
    .section .rodata
.l407_0:
    .asciz "UTC"
    .balign 4

timegm:
    movq $0, 40(%rdi)
    movq $.l408_0, 48(%rdi)
    jmp __lasm_join
    .section .rodata
.l408_0:
    .asciz "GMT"
    .balign 4

__lasm_date_text:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $88, %rsp
    movl %ecx, 12(%rsp)
    movq %rdx, %rbp
    movq %rdi, %r15
    movabsq $1152921504606856448, %rbx
    movq %rdx, (%rsp)
.l409_0:
    movzbl (%rsi), %ecx
    cmpl $37, %ecx
    je .l409_1
    testl %ecx, %ecx
    je .l409_2
    movq 16(%r15), %rax
    cmpq 8(%r15), %rax
    jae .l409_3
    movsbl %cl, %ecx
    leal -97(%rcx), %edx
    leal -32(%rcx), %edi
    cmpl $26, %edx
    movzbl %dil, %edx
    cmovael %ecx, %edx
    cmpl $0, 12(%rsp)
    cmovel %ecx, %edx
    movq (%r15), %rcx
    movb %dl, (%rcx,%rax)
    movq 16(%r15), %rax
.l409_3:
    incq %rax
    movq %rax, 16(%r15)
    movq %rsi, %r14
    jmp .l409_4
.l409_1:
    xorl %edx, %edx
    movb $1, %r10b
    movl 12(%rsp), %ecx
    xorl %r12d, %r12d
    movq %rsi, %r14
.l409_5:
    incq %r14
.l409_6:
    movzbl (%r14), %r9d
    movl %r9d, %eax
    addl $-35, %eax
    cmpl $60, %eax
    ja .l409_7
    btq %rax, %rbx
    jae .l409_8
    incq %r14
    movl %r9d, %r12d
    jmp .l409_6
.l409_8:
    testq %rax, %rax
    je .l409_9
    cmpq $59, %rax
    jne .l409_7
    movl $1, %ecx
    jmp .l409_5
.l409_9:
    movl $1, %edx
    xorl %r10d, %r10d
    jmp .l409_5
.l409_7:
    movl %ecx, 8(%rsp)
    movsbl %r9b, %eax
    leal -48(%rax), %ecx
    xorl %r13d, %r13d
    cmpl $9, %ecx
    ja .l409_10
    xorl %ecx, %ecx
.l409_11:
    cmpl $100000000, %ecx
    leal (%rcx,%rcx,4), %edi
    leal -48(%rax,%rdi,2), %r13d
    cmovgel %ecx, %r13d
    movb 1(%r14), %r9b
    incq %r14
    movsbl %r9b, %eax
    leal -48(%rax), %edi
    movl %r13d, %ecx
    cmpl $10, %edi
    jb .l409_11
.l409_10:
    cmpb $79, %r9b
    je .l409_12
    movzbl %r9b, %eax
    cmpl $69, %eax
    jne .l409_13
.l409_12:
    movb 1(%r14), %r9b
    incq %r14
.l409_13:
    movslq 20(%rbp), %r11
    leaq 1900(%r11), %rcx
    movzbl %r9b, %r8d
    movl $1, %ebp
    movb $48, %dil
    movl $100, %eax
    cmpl $96, %r8d
    jg .l409_14
    cmpl $76, %r8d
    jle .l409_15
    cmpl $84, %r8d
    jle .l409_16
    cmpl $87, %r8d
    jg .l409_17
    cmpl $85, %r8d
    je .l409_18
    cmpl $86, %r8d
    movq (%rsp), %rbp
    je .l409_19
    cmpl $87, %r8d
    jne .l409_20
    movl 24(%rbp), %eax
    movl 28(%rbp), %ecx
    movl %eax, %edx
    addl $6, %edx
    movslq %edx, %rdx
    imulq $-1840700269, %rdx, %rsi
    shrq $32, %rsi
    addl %esi, %eax
    addl $6, %eax
    movl %eax, %esi
    shrl $31, %esi
    sarl $2, %eax
    addl %esi, %eax
    leal (,%rax,8), %esi
    subl %eax, %esi
    subl %edx, %esi
    leal (%rcx,%rsi), %eax
    addl $7, %eax
    addl %ecx, %esi
    cltq
    imulq $-1840700269, %rax, %rax
    shrq $32, %rax
    addl %esi, %eax
    addl $7, %eax
    jmp .l409_21
.l409_14:
    cmpl $108, %r8d
    jle .l409_22
    cmpl $115, %r8d
    jle .l409_23
    cmpl $119, %r8d
    jg .l409_24
    cmpl $116, %r8d
    je .l409_25
    cmpl $117, %r8d
    je .l409_26
    cmpl $119, %r8d
    jne .l409_27
    movq (%rsp), %rax
    movslq 24(%rax), %rcx
    jmp .l409_28
.l409_15:
    cmpl $67, %r8d
    jg .l409_29
    cmpl $64, %r8d
    jle .l409_30
    cmpl $65, %r8d
    je .l409_31
    cmpl $66, %r8d
    je .l409_32
    cmpl $67, %r8d
    jne .l409_27
    movq %rcx, %rax
    movabsq $-6640827866535438581, %rdx
    imulq %rdx
    addq %rcx, %rdx
    movq %rdx, %rax
    shrq $63, %rax
    sarq $6, %rdx
    addq %rax, %rdx
    imulq $100, %rdx, %rax
    subq %rax, %rcx
    sarq $63, %rcx
    addq %rdx, %rcx
    jmp .l409_28
.l409_22:
    cmpl $102, %r8d
    jg .l409_33
    cmpl $98, %r8d
    movq (%rsp), %rbp
    jle .l409_34
    cmpl $99, %r8d
    je .l409_35
    cmpl $100, %r8d
    je .l409_36
    cmpl $101, %r8d
    jne .l409_20
    movslq 12(%rbp), %rcx
    movb $32, %dil
    jmp .l409_37
.l409_29:
    cmpl $70, %r8d
    jle .l409_38
    cmpl $71, %r8d
    movq (%rsp), %rbp
    je .l409_19
    cmpl $72, %r8d
    je .l409_39
    cmpl $73, %r8d
    je .l409_40
    jmp .l409_20
.l409_33:
    cmpl $105, %r8d
    movq (%rsp), %rbp
    jle .l409_41
    cmpl $106, %r8d
    je .l409_42
    cmpl $107, %r8d
    je .l409_43
    cmpl $108, %r8d
    jne .l409_20
    movb $32, %dil
.l409_40:
    movslq 8(%rbp), %rax
    imulq $715827883, %rax, %rcx
    movq %rcx, %rdx
    shrq $63, %rdx
    shrq $33, %rcx
    addl %edx, %ecx
    shll $2, %ecx
    leal (%rcx,%rcx,2), %ecx
    subl %ecx, %eax
    movl $12, %ecx
    cmovel %ecx, %eax
    movslq %eax, %rcx
    jmp .l409_37
.l409_16:
    cmpl $81, %r8d
    jle .l409_44
    cmpl $82, %r8d
    movq (%rsp), %rbp
    je .l409_45
    cmpl $83, %r8d
    je .l409_46
    cmpl $84, %r8d
    je .l409_47
    jmp .l409_27
.l409_23:
    cmpl $111, %r8d
    jle .l409_48
    cmpl $112, %r8d
    je .l409_49
    cmpl $114, %r8d
    je .l409_50
    cmpl $115, %r8d
    jne .l409_27
    movq (%rsp), %rcx
    movq 48(%rcx), %rax
    movq %rax, 64(%rsp)
    movups (%rcx), %xmm0
    movups 16(%rcx), %xmm1
    movups 32(%rcx), %xmm2
    movaps %xmm2, 48(%rsp)
    movaps %xmm1, 32(%rsp)
    movaps %xmm0, 16(%rsp)
    leaq 16(%rsp), %rdi
    callq __lasm_join
    movq %rax, %rcx
    movb $32, %dil
    jmp .l409_28
.l409_17:
    cmpl $88, %r8d
    je .l409_47
    cmpl $89, %r8d
    je .l409_28
    cmpl $90, %r8d
    jne .l409_27
    movq (%rsp), %rbp
    movq 48(%rbp), %rcx
    testq %rcx, %rcx
    movl $.l409_51, %edx
    cmoveq %rdx, %rcx
    testb $1, %r10b
    jne .l409_52
    cmpb $71, (%rcx)
    movl $.l409_53, %ecx
    movl $.l409_54, %edx
    cmoveq %rdx, %rcx
    jmp .l409_55
.l409_24:
    cmpl $120, %r8d
    movq (%rsp), %rbp
    je .l409_56
    cmpl $121, %r8d
    je .l409_57
    cmpl $122, %r8d
    jne .l409_20
    cmpl $0, 32(%rbp)
    js .l409_4
    movq 40(%rbp), %rcx
    movq %rcx, %rax
    negq %rax
    cmovsq %rcx, %rax
    movabsq $-8608480567731124087, %rdx
    mulq %rdx
    shrq $5, %rdx
    movslq %edx, %rax
    imulq $-2004318071, %rax, %rdx
    shrq $32, %rdx
    addl %eax, %edx
    movl %edx, %esi
    shrl $31, %esi
    sarl $5, %edx
    addl %esi, %edx
    imull $100, %edx, %esi
    imull $60, %edx, %edx
    subl %edx, %eax
    addl %esi, %eax
    shrq $63, %rcx
    addb %cl, %cl
    addb $43, %cl
    movb %cl, 16(%rsp)
    movl $4, %edx
.l409_58:
    movslq %eax, %rsi
    imulq $1717986919, %rsi, %rax
    movq %rax, %rdi
    shrq $63, %rdi
    sarq $34, %rax
    addl %edi, %eax
    leal (%rax,%rax), %edi
    leal (%rdi,%rdi,4), %edi
    subl %edi, %esi
    addb $48, %sil
    movb %sil, 16(%rsp,%rdx)
    decq %rdx
    jne .l409_58
    movb $0, 21(%rsp)
    movq 16(%r15), %rax
    cmpq 8(%r15), %rax
    jae .l409_59
    movq (%r15), %rdx
    movb %cl, (%rdx,%rax)
    movq 16(%r15), %rax
.l409_59:
    incq %rax
    movq %rax, 16(%r15)
    cmpb $95, %r12b
    je .l409_60
    movzbl %r12b, %edx
    movl $1, %ecx
    cmpl $45, %edx
    jne .l409_61
.l409_60:
    movl $1, %ecx
.l409_62:
    cmpb $48, 16(%rsp,%rcx)
    jne .l409_63
    cmpb $95, %r12b
    jne .l409_64
    cmpq 8(%r15), %rax
    jae .l409_65
    movq (%r15), %rdx
    movb $32, (%rdx,%rax)
    movq 16(%r15), %rax
.l409_65:
    incq %rax
    movq %rax, 16(%r15)
.l409_64:
    incq %rcx
    cmpq $4, %rcx
    jne .l409_62
    movl $4, %ecx
    jmp .l409_61
.l409_30:
    testl %r8d, %r8d
    je .l409_66
    cmpl $37, %r8d
    movq (%rsp), %rbp
    jne .l409_20
    movl $.l409_67, %ecx
    jmp .l409_52
.l409_34:
    cmpl $97, %r8d
    je .l409_31
    cmpl $98, %r8d
    je .l409_32
    jmp .l409_27
.l409_38:
    cmpl $68, %r8d
    movq (%rsp), %rbp
    je .l409_56
    cmpl $70, %r8d
    jne .l409_20
    movl $.l409_68, %esi
    jmp .l409_69
.l409_41:
    cmpl $103, %r8d
    je .l409_19
    cmpl $104, %r8d
    jne .l409_27
.l409_32:
    movq (%rsp), %rbp
    movl 16(%rbp), %ecx
    cmpq $12, %rcx
    leaq (%rcx,%rcx,4), %rcx
    leaq __lasm_months(%rcx,%rcx), %rcx
    jmp .l409_70
.l409_19:
    movl 24(%rbp), %eax
    movl 28(%rbp), %r10d
    movl %eax, %edx
    addl $6, %edx
    movslq %edx, %rdx
    imulq $-1840700269, %rdx, %rsi
    shrq $32, %rsi
    addl %esi, %eax
    addl $6, %eax
    movl %eax, %esi
    shrl $31, %esi
    sarl $2, %eax
    addl %esi, %eax
    leal (,%rax,8), %ebp
    subl %eax, %ebp
    subl %edx, %ebp
    leal (%r10,%rbp), %esi
    cmpl $-4, %esi
    jg .l409_71
    leaq 1899(%r11), %rcx
    movq %rcx, %rax
    movabsq $-6640827866535438581, %rdx
    imulq %rdx
    leaq (%rdx,%r11), %rax
    addq $1899, %rax
    movq %rax, %rdx
    shrq $63, %rdx
    sarq $8, %rax
    addq %rdx, %rax
    imulq $400, %rax, %rdx
    movq %rcx, %rax
    subq %rdx, %rax
    xorl %edx, %edx
    testb $3, %al
    jne .l409_72
    imull $23593, %eax, %edx
    addl $1308, %edx
    rorw $2, %dx
    movzwl %dx, %edx
    cmpl $655, %edx
    setae %dl
    testb $12, %al
    sete %al
    orb %dl, %al
    movzbl %al, %edx
.l409_72:
    leal (%rsi,%rdx), %eax
    addl $368, %eax
    jmp .l409_73
.l409_44:
    cmpl $77, %r8d
    movq (%rsp), %rbp
    je .l409_74
    cmpl $80, %r8d
    jne .l409_20
    cmpl $12, 8(%rbp)
    movl $.l409_75, %ecx
    movl $.l409_76, %edx
    cmovgeq %rdx, %rcx
.l409_55:
    movl $0, 8(%rsp)
    jmp .l409_52
.l409_48:
    cmpl $109, %r8d
    je .l409_77
    movl $.l409_78, %ecx
    cmpl $110, %r8d
    movq (%rsp), %rbp
    je .l409_52
    jmp .l409_20
.l409_31:
    movq (%rsp), %rbp
    movl 24(%rbp), %ecx
    cmpq $7, %rcx
    leaq (%rcx,%rcx,4), %rcx
    leaq __lasm_days(%rcx,%rcx), %rcx
.l409_70:
    movl $.l409_79, %esi
    cmovaeq %rsi, %rcx
    orl %edx, 8(%rsp)
    addl $-97, %r8d
    cmpl $7, %r8d
    ja .l409_52
    movl $131, %edx
    btl %r8d, %edx
    jae .l409_52
    movl $3, %eax
    jmp .l409_52
.l409_47:
    movl $.l409_80, %esi
    jmp .l409_81
.l409_56:
    movl $.l409_82, %esi
    jmp .l409_69
.l409_71:
    movq %rcx, %rax
    movabsq $-6640827866535438581, %rdx
    imulq %rdx
    addq %rcx, %rdx
    movq %rdx, %rax
    shrq $63, %rax
    sarq $8, %rdx
    addq %rax, %rdx
    imulq $400, %rdx, %rdx
    movq %rcx, %rax
    subq %rdx, %rax
    xorl %edx, %edx
    testb $3, %al
    jne .l409_83
    imull $23593, %eax, %edx
    addl $1308, %edx
    rorw $2, %dx
    movzwl %dx, %edx
    cmpl $655, %edx
    setae %dl
    testb $12, %al
    sete %al
    orb %dl, %al
    movzbl %al, %edx
.l409_83:
    leal (%r10,%rbp), %eax
    addl $3, %eax
    orl $362, %edx
    addq $1901, %r11
    cmpl %edx, %esi
    cmovgeq %r11, %rcx
    movl $0, %edx
    cmovgel %edx, %eax
.l409_73:
    cmpb $71, %r9b
    je .l409_84
    cmpl $86, %r8d
    jne .l409_85
    cltq
    imulq $-1840700269, %rax, %rcx
    shrq $32, %rcx
    addl %ecx, %eax
    movl %eax, %ecx
    sarl $2, %ecx
    shrl $31, %eax
    addl %ecx, %eax
    incl %eax
    movslq %eax, %rcx
    jmp .l409_84
.l409_35:
    movl $.l409_86, %esi
    jmp .l409_69
.l409_42:
    movslq 28(%rbp), %rcx
    incq %rcx
    movl $3, %ebp
    jmp .l409_28
.l409_45:
    movl $.l409_87, %esi
    jmp .l409_69
.l409_49:
    testb $1, %r10b
    movl $.l409_76, %edx
    movl $.l409_88, %ecx
    cmovneq %rcx, %rdx
    movl $.l409_75, %ecx
    movl $.l409_89, %esi
    cmovneq %rsi, %rcx
    movq (%rsp), %rbp
    cmpl $12, 8(%rbp)
    cmovgeq %rdx, %rcx
    jmp .l409_52
.l409_36:
    movslq 12(%rbp), %rcx
    jmp .l409_37
.l409_43:
    movb $32, %dil
.l409_39:
    movslq 8(%rbp), %rcx
    jmp .l409_37
.l409_18:
    movq (%rsp), %rcx
    movl 28(%rcx), %eax
    subl 24(%rcx), %eax
    movl %eax, %ecx
    addl $7, %ecx
    movslq %ecx, %rcx
    imulq $-1840700269, %rcx, %rcx
    shrq $32, %rcx
    addl %ecx, %eax
    addl $7, %eax
.l409_21:
    movl %eax, %ecx
    shrl $31, %ecx
    sarl $2, %eax
    addl %ecx, %eax
    movslq %eax, %rcx
    jmp .l409_37
.l409_25:
    movl $.l409_90, %ecx
    movq (%rsp), %rbp
.l409_52:
    movl %eax, %edx
    xorl %eax, %eax
.l409_91:
    cmpb $0, (%rcx,%rax)
    je .l409_92
    incq %rax
    cmpq %rax, %rdx
    jne .l409_91
    movl %edx, %eax
.l409_92:
    subl %eax, %r13d
    jle .l409_93
    cmpb $43, %r12b
    sete %dl
    shlb $4, %dl
    orb $32, %dl
    cmpb $48, %r12b
    movzbl %dl, %edx
    movl $48, %esi
    cmovel %esi, %edx
    movq 16(%r15), %rsi
.l409_94:
    cmpq 8(%r15), %rsi
    jae .l409_95
    movq (%r15), %rdi
    movb %dl, (%rdi,%rsi)
    movq 16(%r15), %rsi
.l409_95:
    incq %rsi
    movq %rsi, 16(%r15)
    decl %r13d
    jne .l409_94
.l409_93:
    testl %eax, %eax
    je .l409_4
    movl %eax, %eax
    xorl %edx, %edx
    movl 8(%rsp), %r10d
.l409_96:
    movq 16(%r15), %rsi
    cmpq 8(%r15), %rsi
    jae .l409_97
    movsbl (%rcx,%rdx), %edi
    leal -97(%rdi), %r8d
    leal -32(%rdi), %r9d
    cmpl $26, %r8d
    movzbl %r9b, %r8d
    cmovael %edi, %r8d
    testl %r10d, %r10d
    cmovel %edi, %r8d
    movq (%r15), %rdi
    movb %r8b, (%rdi,%rsi)
    movq 16(%r15), %rsi
.l409_97:
    incq %rsi
    movq %rsi, 16(%r15)
    incq %rdx
    cmpq %rdx, %rax
    jne .l409_96
    jmp .l409_4
.l409_66:
    decq %r14
.l409_27:
    movq (%rsp), %rbp
.l409_20:
    cmpq %r14, %rsi
    ja .l409_4
    movq 16(%r15), %rax
.l409_98:
    cmpq 8(%r15), %rax
    jae .l409_99
    movb (%rsi), %cl
    movq (%r15), %rdx
    movb %cl, (%rdx,%rax)
    movq 16(%r15), %rax
.l409_99:
    incq %rax
    movq %rax, 16(%r15)
    incq %rsi
    cmpq %r14, %rsi
    jbe .l409_98
    jmp .l409_4
.l409_46:
    movslq (%rbp), %rcx
    jmp .l409_37
.l409_50:
    movl $.l409_100, %esi
.l409_81:
    movq (%rsp), %rbp
.l409_69:
    xorps %xmm0, %xmm0
    movaps %xmm0, 16(%rsp)
    movq $0, 32(%rsp)
    testl %r13d, %r13d
    je .l409_101
    leaq 16(%rsp), %rdi
    movq %rbp, %rdx
    movl 8(%rsp), %ecx
    movq %rsi, %rbp
    callq __lasm_date_text
    movq %rbp, %rsi
    movq (%rsp), %rbp
    movslq %r13d, %rax
    subq 32(%rsp), %rax
    jle .l409_101
    cmpb $43, %r12b
    sete %cl
    shlb $4, %cl
    orb $32, %cl
    cmpb $48, %r12b
    movzbl %cl, %ecx
    movl $48, %edx
    cmovel %edx, %ecx
    movq 16(%r15), %rdx
    incq %rax
.l409_102:
    cmpq 8(%r15), %rdx
    jae .l409_103
    movq (%r15), %rdi
    movb %cl, (%rdi,%rdx)
    movq 16(%r15), %rdx
.l409_103:
    incq %rdx
    movq %rdx, 16(%r15)
    decq %rax
    cmpq $1, %rax
    jg .l409_102
.l409_101:
    movq %r15, %rdi
    movq %rbp, %rdx
    movl 8(%rsp), %ecx
    callq __lasm_date_text
    jmp .l409_4
.l409_26:
    movq (%rsp), %rax
    movl 24(%rax), %eax
    movl %eax, %ecx
    addl $6, %ecx
    movslq %ecx, %rcx
    imulq $-1840700269, %rcx, %rcx
    shrq $32, %rcx
    addl %eax, %ecx
    addl $6, %ecx
    movl %ecx, %edx
    shrl $31, %edx
    sarl $2, %ecx
    addl %edx, %ecx
    leal (,%rcx,8), %edx
    subl %edx, %ecx
    addl %ecx, %eax
    addl $7, %eax
    movslq %eax, %rcx
    jmp .l409_28
.l409_57:
    movq %rcx, %rax
    movabsq $-6640827866535438581, %rdx
    imulq %rdx
    addq %rcx, %rdx
    movq %rdx, %rax
    shrq $63, %rax
    sarq $6, %rdx
    addq %rax, %rdx
    imulq $100, %rdx, %rax
    movq %rcx, %rdx
    subq %rax, %rdx
    negq %rax
    addq %rax, %rcx
    addq $100, %rcx
    cmpq $-100, %rdx
    cmovbq %rdx, %rcx
    jmp .l409_37
.l409_74:
    movslq 4(%rbp), %rcx
    jmp .l409_37
.l409_77:
    movq (%rsp), %rax
    movslq 16(%rax), %rcx
    incq %rcx
.l409_37:
    movl $2, %ebp
.l409_28:
    movb %dil, 8(%rsp)
    movq %rcx, %r9
    sarq $63, %r9
    movq %rcx, %rsi
    negq %rsi
    movq %rcx, 80(%rsp)
    cmovsq %rcx, %rsi
    movl $1, %eax
    xorl %r11d, %r11d
    movabsq $-3689348814741910323, %rcx
.l409_104:
    movq %r11, %r10
    movl %eax, %r8d
    movq %rsi, %rax
    mulq %rcx
    shrq $3, %rdx
    leal (%rdx,%rdx), %eax
    leal (%rax,%rax,4), %eax
    movl %esi, %edi
    subl %eax, %edi
    orb $48, %dil
    incq %r11
    movb %dil, 16(%rsp,%r10)
    leal 1(%r8), %eax
    cmpq $9, %rsi
    movq %rdx, %rsi
    ja .l409_104
    cmpb $45, %r12b
    movl $0, %eax
    cmovel %eax, %ebp
    setne %al
    shlb $4, %al
    orb $32, %al
    cmpb $95, %r12b
    movzbl %al, %eax
    movl $32, %ecx
    cmovel %ecx, %eax
    testb %r12b, %r12b
    movzbl 8(%rsp), %edx
    cmovnel %eax, %edx
    cmpl %ebp, %r13d
    cmovgl %r13d, %ebp
    movq 16(%r15), %rax
    movq 80(%rsp), %rcx
    testq %rcx, %rcx
    jns .l409_105
    cmpb $48, %dl
    jne .l409_105
    cmpq 8(%r15), %rax
    jae .l409_106
    movq (%r15), %rsi
    movb $45, (%rsi,%rax)
    movq 16(%r15), %rax
.l409_106:
    incq %rax
    movq %rax, 16(%r15)
.l409_105:
    leaq (%r9,%rbp), %rsi
    subq %r11, %rsi
    testl %esi, %esi
    jle .l409_107
    subl %r10d, %r9d
    addl %r9d, %ebp
.l409_108:
    cmpq 8(%r15), %rax
    jae .l409_109
    movq (%r15), %rsi
    movb %dl, (%rsi,%rax)
    movq 16(%r15), %rax
.l409_109:
    incq %rax
    movq %rax, 16(%r15)
    decl %ebp
    cmpl $1, %ebp
    ja .l409_108
.l409_107:
    testq %rcx, %rcx
    jns .l409_110
    cmpb $48, %dl
    movq (%rsp), %rbp
    je .l409_111
    cmpq 8(%r15), %rax
    jae .l409_112
    movq (%r15), %rcx
    movb $45, (%rcx,%rax)
    movq 16(%r15), %rax
.l409_112:
    incq %rax
    movq %rax, 16(%r15)
    jmp .l409_111
.l409_110:
    movq (%rsp), %rbp
.l409_111:
    movslq %r8d, %rcx
    decq %rcx
.l409_113:
    cmpq 8(%r15), %rax
    jae .l409_114
    movb 16(%rsp,%rcx), %dl
    movq (%r15), %rsi
    movb %dl, (%rsi,%rax)
    movq 16(%r15), %rax
.l409_114:
    incq %rax
    movq %rax, 16(%r15)
    movq %rcx, %rdx
    decq %rdx
    testl %ecx, %ecx
    movq %rdx, %rcx
    jne .l409_113
.l409_4:
    incq %r14
    movq %r14, %rsi
    jmp .l409_0
.l409_85:
    movq %rcx, %rax
    movabsq $-6640827866535438581, %rdx
    imulq %rdx
    addq %rcx, %rdx
    movq %rdx, %rax
    shrq $63, %rax
    sarq $6, %rdx
    addq %rax, %rdx
    imulq $100, %rdx, %rax
    movq %rcx, %rdx
    subq %rax, %rdx
    negq %rax
    addq %rax, %rcx
    addq $100, %rcx
    cmpq $-100, %rdx
    cmovbq %rdx, %rcx
.l409_84:
    xorl %ebp, %ebp
    cmpb $71, %r9b
    setne %bpl
    incl %ebp
    jmp .l409_28
.l409_63:
    cmpl $4, %ecx
    ja .l409_4
.l409_61:
    movl %ecx, %ecx
.l409_115:
    cmpq 8(%r15), %rax
    jae .l409_116
    movb 16(%rsp,%rcx), %dl
    movq (%r15), %rsi
    movb %dl, (%rsi,%rax)
    movq 16(%r15), %rax
.l409_116:
    incq %rax
    movq %rax, 16(%r15)
    incq %rcx
    cmpq $5, %rcx
    jne .l409_115
    jmp .l409_4
.l409_2:
    addq $88, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
.l409_51:
    .zero 1
.l409_53:
    .asciz "utc"
.l409_54:
    .asciz "gmt"
.l409_67:
    .asciz "%"
.l409_68:
    .asciz "%Y-%m-%d"
.l409_75:
    .asciz "am"
.l409_76:
    .asciz "pm"
.l409_78:
    .asciz "\n"
.l409_79:
    .asciz "?"
.l409_80:
    .asciz "%H:%M:%S"
.l409_82:
    .asciz "%m/%d/%y"
.l409_86:
    .asciz "%a %b %e %H:%M:%S %Y"
.l409_87:
    .asciz "%H:%M"
.l409_88:
    .asciz "PM"
.l409_89:
    .asciz "AM"
.l409_90:
    .asciz "\t"
.l409_100:
    .asciz "%I:%M:%S %p"
    .balign 4

strftime:
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $32, %rsp
    movq %rsi, %r14
    movq %rdi, %rbx
    leaq 8(%rsp), %r15
    movq %rdi, (%r15)
    movq %rsi, 8(%r15)
    movq $0, 16(%r15)
    movq %r15, %rdi
    movq %rdx, %rsi
    movq %rcx, %rdx
    xorl %ecx, %ecx
    callq __lasm_date_text
    movq 16(%r15), %rax
    cmpq %r14, %rax
    jae .l410_0
    movb $0, (%rbx,%rax)
    jmp .l410_1
.l410_0:
    xorl %eax, %eax
.l410_1:
    addq $32, %rsp
    popq %rbx
    popq %r14
    popq %r15
    retq

asctime_r:
    pushq %r14
    pushq %rbx
    subq $24, %rsp
    movq %rsi, %rbx
    movq %rdi, %rdx
    movq %rsp, %r14
    movq %rsi, (%r14)
    movq $26, 8(%r14)
    movq $0, 16(%r14)
    movl $.l411_0, %esi
    movq %r14, %rdi
    xorl %ecx, %ecx
    callq __lasm_date_text
    movq 16(%r14), %rax
    cmpq $25, %rax
    ja .l411_1
    movb $0, (%rbx,%rax)
.l411_1:
    movq %rbx, %rax
    addq $24, %rsp
    popq %rbx
    popq %r14
    retq
    .section .rodata
.l411_0:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

asctime:
    movl $__lasm_date_line, %esi
    jmp asctime_r

ctime_r:
    pushq %rbx
    subq $64, %rsp
    movq %rsi, %rbx
    leaq 8(%rsp), %rsi
    movq $0, 40(%rsi)
    movq $.l413_0, 48(%rsi)
    movq (%rdi), %rdi
    callq __lasm_split
    testq %rax, %rax
    je .l413_1
    leaq 8(%rsp), %rdi
    movq %rbx, %rsi
    callq asctime_r
    jmp .l413_2
.l413_1:
    xorl %ebx, %ebx
.l413_2:
    movq %rbx, %rax
    addq $64, %rsp
    popq %rbx
    retq
    .section .rodata
.l413_0:
    .asciz "UTC"
    .balign 4

ctime:
    movl $__lasm_date_line, %esi
    jmp ctime_r

__lasm_date:
    .zero 56
    .balign 4

__lasm_days:
    .asciz "Sunday\000\000\000"
    .asciz "Monday\000\000\000"
    .asciz "Tuesday\000\000"
    .asciz "Wednesday"
    .asciz "Thursday\000"
    .asciz "Friday\000\000\000"
    .asciz "Saturday\000"
    .balign 4

__lasm_months:
    .asciz "January\000\000"
    .asciz "February\000"
    .asciz "March\000\000\000\000"
    .asciz "April\000\000\000\000"
    .asciz "May\000\000\000\000\000\000"
    .asciz "June\000\000\000\000\000"
    .asciz "July\000\000\000\000\000"
    .asciz "August\000\000\000"
    .asciz "September"
    .asciz "October\000\000"
    .asciz "November\000"
    .asciz "December\000"
    .balign 4

__lasm_date_line:
    .zero 32
    .balign 4

scalbn:
    cmpl $1024, %edi
    jl .l419_0
    mulsd .l419_1(%rip), %xmm0
    movl $2046, %eax
    cmpl %eax, %edi
    cmovll %edi, %eax
    addl $-1023, %eax
    cmpl $2047, %edi
    movl $1023, %edi
    cmovbl %eax, %edi
    jmp .l419_2
.l419_0:
    cmpl $-1023, %edi
    jg .l419_2
    mulsd .l419_3(%rip), %xmm0
    cmpl $-1992, %edi
    ja .l419_4
    mulsd .l419_3(%rip), %xmm0
    leal 1938(%rdi), %eax
    cmpl $-2960, %edi
    movl $-1022, %edi
    cmovael %eax, %edi
    jmp .l419_2
.l419_4:
    addl $969, %edi
.l419_2:
    addl $1023, %edi
    shlq $52, %rdi
    movq %rdi, %xmm1
    mulsd %xmm0, %xmm1
    movapd %xmm1, %xmm0
    retq
    .section .rodata
.l419_1:
    .quad 0x7fe0000000000000
    .balign 8
.l419_3:
    .quad 0x0360000000000000
    .balign 4

ldexp:
    jmp scalbn

scalbln:
    cmpq $-9998, %rdi
    movq $-9999, %rax
    cmovlq %rax, %rdi
    movl $9999, %eax
    cmpq %rax, %rdi
    cmovgeq %rax, %rdi
    jmp scalbn

scalbnf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq scalbn
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

ldexpf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq scalbn
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

__lasm_exp:
    ucomisd %xmm0, %xmm0
    jp .l424_0
    ucomisd .l424_1(%rip), %xmm0
    jbe .l424_2
    movsd .l424_3(%rip), %xmm2
    jmp .l424_4
.l424_2:
    xorpd %xmm2, %xmm2
    movsd .l424_5(%rip), %xmm3
    ucomisd %xmm0, %xmm3
    jbe .l424_6
.l424_4:
    movapd %xmm2, %xmm0
    retq
.l424_6:
    movsd .l424_7(%rip), %xmm3
    mulsd %xmm0, %xmm3
    movsd .l424_8(%rip), %xmm2
    addsd %xmm2, %xmm3
    roundsd $9, %xmm3, %xmm4
    cvttsd2si %xmm4, %edi
    movsd .l424_9(%rip), %xmm5
    mulsd %xmm4, %xmm5
    addsd %xmm0, %xmm5
    movsd .l424_10(%rip), %xmm0
    mulsd %xmm4, %xmm0
    movapd %xmm0, %xmm3
    addsd %xmm5, %xmm3
    movapd %xmm3, %xmm6
    subsd %xmm5, %xmm6
    movapd %xmm3, %xmm7
    subsd %xmm6, %xmm7
    subsd %xmm7, %xmm5
    subsd %xmm6, %xmm0
    addsd %xmm5, %xmm0
    mulsd .l424_11(%rip), %xmm4
    addsd %xmm4, %xmm1
    addsd %xmm0, %xmm1
    movapd %xmm3, %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm3
    movsd .l424_12(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l424_13(%rip), %xmm4
    addsd %xmm1, %xmm3
    mulsd %xmm0, %xmm4
    addsd .l424_14(%rip), %xmm4
    movapd %xmm0, %xmm1
    mulsd %xmm0, %xmm4
    addsd .l424_15(%rip), %xmm4
    mulsd %xmm0, %xmm1
    mulsd %xmm0, %xmm4
    addsd .l424_16(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd %xmm2, %xmm4
    mulsd %xmm1, %xmm4
    addsd %xmm3, %xmm4
    movl %edi, %eax
    andl $31, %eax
    shll $4, %eax
    movsd __lasm_exp_table(%rax), %xmm2
    movsd __lasm_exp_table+8(%rax), %xmm3
    movapd %xmm0, %xmm1
    addsd %xmm4, %xmm1
    subsd %xmm1, %xmm0
    addsd %xmm4, %xmm0
    sarl $5, %edi
    movapd %xmm1, %xmm4
    mulsd %xmm2, %xmm4
    movsd .l424_17(%rip), %xmm6
    movapd %xmm2, %xmm7
    mulsd %xmm6, %xmm7
    mulsd %xmm1, %xmm6
    movapd %xmm7, %xmm5
    subsd %xmm2, %xmm5
    subsd %xmm5, %xmm7
    movapd %xmm6, %xmm5
    subsd %xmm1, %xmm5
    subsd %xmm5, %xmm6
    movapd %xmm2, %xmm8
    subsd %xmm7, %xmm8
    movapd %xmm1, %xmm5
    subsd %xmm6, %xmm5
    movapd %xmm6, %xmm9
    mulsd %xmm7, %xmm9
    subsd %xmm4, %xmm9
    mulsd %xmm5, %xmm7
    addsd %xmm9, %xmm7
    mulsd %xmm8, %xmm6
    addsd %xmm7, %xmm6
    mulsd %xmm8, %xmm5
    addsd %xmm6, %xmm5
    movapd %xmm2, %xmm6
    addsd %xmm4, %xmm6
    mulsd %xmm2, %xmm0
    subsd %xmm6, %xmm2
    addsd %xmm4, %xmm2
    addsd %xmm3, %xmm5
    mulsd %xmm3, %xmm1
    addsd %xmm0, %xmm1
    addsd %xmm5, %xmm1
    addsd %xmm2, %xmm1
    movapd %xmm6, %xmm0
    addsd %xmm1, %xmm0
    cmpl $-1022, %edi
    jg scalbn
    subsd %xmm0, %xmm6
    addsd %xmm6, %xmm1
    movl $1, %eax
    subl %edi, %eax
    shlq $52, %rax
    movq %rax, %xmm3
    movapd %xmm0, %xmm2
    addsd %xmm3, %xmm2
    subsd %xmm3, %xmm2
    subsd %xmm2, %xmm0
    addsd %xmm1, %xmm0
    mulsd .l424_18(%rip), %xmm3
    movsd .l424_8(%rip), %xmm1
    mulsd %xmm3, %xmm1
    ucomisd %xmm1, %xmm0
    jbe .l424_19
    addsd %xmm2, %xmm3
    movapd %xmm3, %xmm0
    jmp scalbn
.l424_19:
    movsd .l424_20(%rip), %xmm1
    mulsd %xmm3, %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l424_21
    subsd %xmm3, %xmm2
.l424_21:
    movapd %xmm2, %xmm0
    jmp scalbn
.l424_0:
    movapd %xmm0, %xmm2
    jmp .l424_4
    .section .rodata
.l424_1:
    .quad 0x4086300000000000
    .balign 8
.l424_3:
    .quad 0x7ff0000000000000
.l424_5:
    .quad 0xc087500000000000
.l424_7:
    .quad 0x40471547652b82fe
.l424_8:
    .quad 0x3fe0000000000000
.l424_9:
    .quad 0xbf962e42fee00000
.l424_10:
    .quad 0xbd9a39ef35600000
.l424_11:
    .quad 0xbb993c7673007e5f
.l424_12:
    .quad 0x3f2a01a01a01a01a
.l424_13:
    .quad 0x3f56c16c16c16c17
.l424_14:
    .quad 0x3f81111111111111
.l424_15:
    .quad 0x3fa5555555555555
.l424_16:
    .quad 0x3fc5555555555555
.l424_17:
    .quad 0x41a0000002000000
.l424_18:
    .quad 0x3cb0000000000000
.l424_20:
    .quad 0xbfe0000000000000
    .balign 4

exp:
    xorps %xmm1, %xmm1
    jmp __lasm_exp

exp2:
    movapd .l426_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    ucomisd .l426_1(%rip), %xmm1
    jbe .l426_2
    xorpd %xmm1, %xmm1
    jmp __lasm_exp
.l426_2:
    xorps %xmm1, %xmm1
    roundsd $9, %xmm0, %xmm1
    ucomisd %xmm0, %xmm1
    jne .l426_3
    jp .l426_3
    cvttsd2si %xmm0, %eax
    cmpl $1024, %eax
    jl .l426_4
    movl $2046, %ecx
    cmpl %ecx, %eax
    cmovll %eax, %ecx
    addl $-1023, %ecx
    cmpl $2047, %eax
    movl $1023, %eax
    cmovbl %ecx, %eax
    movsd .l426_5(%rip), %xmm1
    jmp .l426_6
.l426_3:
    movsd .l426_7(%rip), %xmm1
    addsd %xmm0, %xmm1
    roundsd $9, %xmm1, %xmm1
    ucomisd .l426_8(%rip), %xmm1
    jbe .l426_9
    pushq %rax
    subsd %xmm1, %xmm0
    movsd %xmm1, (%rsp)
    movsd .l426_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l426_11(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movsd .l426_12(%rip), %xmm3
    movapd %xmm2, %xmm4
    mulsd %xmm3, %xmm4
    subsd %xmm1, %xmm4
    movsd .l426_13(%rip), %xmm5
    movapd %xmm0, %xmm6
    subsd %xmm2, %xmm6
    mulsd %xmm5, %xmm2
    subsd %xmm2, %xmm4
    mulsd %xmm6, %xmm3
    addsd %xmm4, %xmm3
    mulsd %xmm5, %xmm6
    mulsd .l426_14(%rip), %xmm0
    subsd %xmm6, %xmm3
    xorpd %xmm2, %xmm2
    addsd %xmm0, %xmm2
    addsd %xmm3, %xmm2
    movapd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    callq __lasm_exp
    cvttsd2si (%rsp), %edi
    popq %rax
    jmp scalbn
.l426_4:
    cmpl $-1023, %eax
    jg .l426_15
    cmpl $-1992, %eax
    ja .l426_16
    leal 1938(%rax), %ecx
    cmpl $-2960, %eax
    movl $-1022, %eax
    cmovael %ecx, %eax
    xorpd %xmm1, %xmm1
    jmp .l426_6
.l426_9:
    movsd .l426_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l426_11(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l426_12(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    movsd .l426_13(%rip), %xmm6
    mulsd %xmm6, %xmm2
    subsd %xmm2, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    mulsd %xmm6, %xmm3
    subsd %xmm3, %xmm4
    mulsd .l426_14(%rip), %xmm0
    xorpd %xmm2, %xmm2
    addsd %xmm0, %xmm2
    addsd %xmm4, %xmm2
    movapd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    jmp __lasm_exp
.l426_15:
    movsd .l426_17(%rip), %xmm1
    jmp .l426_6
.l426_16:
    addl $969, %eax
    movsd .l426_18(%rip), %xmm1
.l426_6:
    addl $1023, %eax
    shlq $52, %rax
    movq %rax, %xmm0
    mulsd %xmm1, %xmm0
    retq
    .section .rodata
    .balign 16
.l426_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l426_1:
    .quad 0x4091300000000000
.l426_5:
    .quad 0x7fe0000000000000
.l426_7:
    .quad 0x3fe0000000000000
.l426_8:
    .quad 0xc08fe00000000000
.l426_10:
    .quad 0x3fe62e42fefa39ef
.l426_11:
    .quad 0x41a0000002000000
.l426_12:
    .quad 0x3fe62e4300000000
.l426_13:
    .quad 0x3e205c6110000000
.l426_14:
    .quad 0x3c7abc9e3b39803f
.l426_17:
    .quad 0x3ff0000000000000
.l426_18:
    .quad 0x0360000000000000
    .balign 4

exp10:
    movapd .l427_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    ucomisd .l427_1(%rip), %xmm1
    jbe .l427_2
    mulsd .l427_3(%rip), %xmm0
    xorpd %xmm1, %xmm1
    jmp __lasm_exp
.l427_2:
    movsd .l427_4(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l427_5(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l427_6(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    movsd .l427_7(%rip), %xmm6
    mulsd %xmm6, %xmm2
    addsd %xmm5, %xmm2
    mulsd %xmm3, %xmm4
    addsd %xmm2, %xmm4
    mulsd %xmm6, %xmm3
    addsd %xmm4, %xmm3
    mulsd .l427_8(%rip), %xmm0
    xorpd %xmm2, %xmm2
    addsd %xmm0, %xmm2
    addsd %xmm3, %xmm2
    movapd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    jmp __lasm_exp
    .section .rodata
    .balign 16
.l427_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l427_1:
    .quad 0x4079000000000000
.l427_3:
    .quad 0x4008000000000000
.l427_4:
    .quad 0x40026bb1bbb55516
.l427_5:
    .quad 0x41a0000002000000
.l427_6:
    .quad 0x40026bb1b8000000
.l427_7:
    .quad 0x3e5daaa8b0000000
.l427_8:
    .quad 0xbcaf48ad494ea3e9
    .balign 4

__lasm_expm1:
    movsd .l428_0(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movsd .l428_1(%rip), %xmm1
    addsd %xmm1, %xmm2
    roundsd $9, %xmm2, %xmm3
    cvttsd2si %xmm3, %eax
    movsd .l428_2(%rip), %xmm4
    mulsd %xmm3, %xmm4
    addsd %xmm0, %xmm4
    movsd .l428_3(%rip), %xmm0
    mulsd %xmm3, %xmm0
    movapd %xmm0, %xmm2
    addsd %xmm4, %xmm2
    movapd %xmm2, %xmm5
    subsd %xmm4, %xmm5
    movapd %xmm2, %xmm6
    subsd %xmm5, %xmm6
    subsd %xmm6, %xmm4
    subsd %xmm5, %xmm0
    addsd %xmm4, %xmm0
    mulsd .l428_4(%rip), %xmm3
    xorpd %xmm5, %xmm5
    addsd %xmm3, %xmm5
    addsd %xmm0, %xmm5
    movapd %xmm2, %xmm0
    addsd %xmm5, %xmm0
    movsd .l428_5(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l428_6(%rip), %xmm4
    subsd %xmm0, %xmm2
    mulsd %xmm0, %xmm4
    addsd .l428_7(%rip), %xmm4
    addsd %xmm5, %xmm2
    mulsd %xmm0, %xmm4
    addsd .l428_8(%rip), %xmm4
    movapd %xmm0, %xmm3
    mulsd %xmm0, %xmm4
    addsd .l428_9(%rip), %xmm4
    mulsd %xmm0, %xmm3
    mulsd %xmm0, %xmm4
    addsd %xmm1, %xmm4
    mulsd %xmm3, %xmm4
    addsd %xmm2, %xmm4
    movl %eax, %ecx
    andl $31, %ecx
    shll $4, %ecx
    movsd __lasm_exp_table(%rcx), %xmm1
    movsd __lasm_exp_table+8(%rcx), %xmm3
    movapd %xmm0, %xmm2
    addsd %xmm4, %xmm2
    subsd %xmm2, %xmm0
    addsd %xmm4, %xmm0
    shrl $5, %eax
    movapd %xmm2, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l428_10(%rip), %xmm5
    movapd %xmm1, %xmm7
    mulsd %xmm5, %xmm7
    mulsd %xmm2, %xmm5
    movapd %xmm7, %xmm6
    subsd %xmm1, %xmm6
    subsd %xmm6, %xmm7
    movapd %xmm5, %xmm6
    subsd %xmm2, %xmm6
    subsd %xmm6, %xmm5
    movapd %xmm1, %xmm8
    subsd %xmm7, %xmm8
    movapd %xmm2, %xmm6
    subsd %xmm5, %xmm6
    movapd %xmm5, %xmm9
    mulsd %xmm7, %xmm9
    subsd %xmm4, %xmm9
    mulsd %xmm6, %xmm7
    addsd %xmm9, %xmm7
    mulsd %xmm8, %xmm5
    addsd %xmm7, %xmm5
    mulsd %xmm8, %xmm6
    addsd %xmm5, %xmm6
    movapd %xmm1, %xmm5
    addsd %xmm4, %xmm5
    mulsd %xmm1, %xmm0
    subsd %xmm5, %xmm1
    addsd %xmm4, %xmm1
    addsd %xmm3, %xmm6
    mulsd %xmm3, %xmm2
    addsd %xmm0, %xmm2
    addsd %xmm6, %xmm2
    addsd %xmm1, %xmm2
    addl $1023, %eax
    shlq $52, %rax
    movq %rax, %xmm0
    mulsd %xmm0, %xmm5
    movsd .l428_11(%rip), %xmm3
    movapd %xmm5, %xmm1
    addsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    subsd %xmm5, %xmm4
    movapd %xmm1, %xmm6
    subsd %xmm4, %xmm6
    subsd %xmm6, %xmm5
    subsd %xmm4, %xmm3
    addsd %xmm5, %xmm3
    mulsd %xmm0, %xmm2
    addsd %xmm3, %xmm2
    movapd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    retq
    .section .rodata
    .balign 8
.l428_0:
    .quad 0x40471547652b82fe
.l428_1:
    .quad 0x3fe0000000000000
.l428_2:
    .quad 0xbf962e42fee00000
.l428_3:
    .quad 0xbd9a39ef35600000
.l428_4:
    .quad 0xbb993c7673007e5f
.l428_5:
    .quad 0x3f2a01a01a01a01a
.l428_6:
    .quad 0x3f56c16c16c16c17
.l428_7:
    .quad 0x3f81111111111111
.l428_8:
    .quad 0x3fa5555555555555
.l428_9:
    .quad 0x3fc5555555555555
.l428_10:
    .quad 0x41a0000002000000
.l428_11:
    .quad 0xbff0000000000000
    .balign 4

expm1:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    je .l429_0
    movapd .l429_1(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l429_2(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l429_3
.l429_0:
    retq
.l429_3:
    ucomisd .l429_4(%rip), %xmm0
    jbe .l429_5
    xorpd %xmm1, %xmm1
    jmp __lasm_exp
.l429_5:
    movsd .l429_6(%rip), %xmm2
    ucomisd %xmm0, %xmm2
    jbe .l429_7
    movsd .l429_8(%rip), %xmm0
    retq
.l429_7:
    movsd .l429_9(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l429_10
    movapd %xmm0, %xmm1
    mulsd %xmm0, %xmm1
    movsd .l429_11(%rip), %xmm3
    mulsd %xmm1, %xmm3
    movapd %xmm3, %xmm2
    addsd %xmm0, %xmm2
    mulsd %xmm0, %xmm1
    movsd .l429_12(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l429_13(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l429_14(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l429_15(%rip), %xmm4
    mulsd %xmm0, %xmm4
    subsd %xmm2, %xmm0
    addsd %xmm3, %xmm0
    addsd .l429_16(%rip), %xmm4
    mulsd %xmm1, %xmm4
    addsd %xmm0, %xmm4
    addsd %xmm2, %xmm4
    movapd %xmm4, %xmm0
    retq
.l429_10:
    pushq %rax
    callq __lasm_expm1
    addq $8, %rsp
    retq
    .section .rodata
    .balign 16
.l429_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l429_2:
    .quad 0x3c90000000000000
.l429_4:
    .quad 0x4086280000000000
.l429_6:
    .quad 0xc044000000000000
.l429_8:
    .quad 0xbff0000000000000
.l429_9:
    .quad 0x3f761e4f765fd8ae
.l429_11:
    .quad 0x3fe0000000000000
.l429_12:
    .quad 0x3f2a01a01a01a01a
.l429_13:
    .quad 0x3f56c16c16c16c17
.l429_14:
    .quad 0x3f81111111111111
.l429_15:
    .quad 0x3fa5555555555555
.l429_16:
    .quad 0x3fc5555555555555
    .balign 4

__lasm_log:
    movsd .l430_0(%rip), %xmm3
    ucomisd %xmm0, %xmm3
    movsd .l430_1(%rip), %xmm2
    movapd %xmm0, %xmm4
    jbe .l430_2
    mulsd %xmm2, %xmm4
.l430_2:
    movq %xmm4, %rdx
    movabsq $-4604508406521266176, %rax
    addq %rdx, %rax
    movq %rax, %rsi
    sarq $52, %rsi
    leal -54(%rsi), %ecx
    ucomisd %xmm0, %xmm3
    jbe .l430_3
    mulsd %xmm2, %xmm1
.l430_3:
    cmovbel %esi, %ecx
    movabsq $-4503599627370496, %rdi
    andq %rdi, %rax
    subq %rax, %rdx
    movq %rdx, %xmm2
    xorpd %xmm4, %xmm4
    cmpl $1001, %esi
    jge .l430_4
    movabsq $4607182418800017408, %rsi
    subq %rax, %rsi
    movq %rsi, %xmm0
    mulsd %xmm0, %xmm1
    movapd %xmm1, %xmm4
.l430_4:
    movsd .l430_5(%rip), %xmm0
    mulsd %xmm2, %xmm0
    cvttsd2si %xmm0, %eax
    cltq
    shlq $3, %rax
    andq $-134217728, %rdx
    movq %rdx, %xmm0
    movsd __lasm_log_table-4320(%rax,%rax,2), %xmm1
    subsd %xmm0, %xmm2
    mulsd %xmm1, %xmm2
    mulsd %xmm1, %xmm4
    mulsd %xmm0, %xmm1
    addsd .l430_6(%rip), %xmm1
    movapd %xmm2, %xmm0
    addsd %xmm1, %xmm0
    movapd %xmm0, %xmm3
    subsd %xmm1, %xmm3
    subsd %xmm3, %xmm2
    subsd %xmm0, %xmm3
    addsd %xmm1, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm3, %xmm4
    movapd %xmm0, %xmm3
    addsd %xmm4, %xmm3
    subsd %xmm3, %xmm0
    addsd %xmm4, %xmm0
    movsd .l430_7(%rip), %xmm1
    mulsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    subsd %xmm3, %xmm4
    movapd %xmm3, %xmm2
    movapd %xmm3, %xmm5
    movsd .l430_8(%rip), %xmm6
    mulsd %xmm3, %xmm6
    addsd .l430_9(%rip), %xmm6
    mulsd %xmm3, %xmm6
    movsd .l430_10(%rip), %xmm7
    subsd %xmm6, %xmm7
    mulsd %xmm3, %xmm7
    movsd .l430_11(%rip), %xmm6
    subsd %xmm7, %xmm6
    mulsd %xmm3, %xmm6
    movsd .l430_12(%rip), %xmm7
    subsd %xmm6, %xmm7
    mulsd %xmm3, %xmm7
    movsd .l430_13(%rip), %xmm9
    subsd %xmm7, %xmm9
    xorps %xmm6, %xmm6
    cvtsi2sd %ecx, %xmm6
    mulsd %xmm3, %xmm9
    movsd .l430_14(%rip), %xmm10
    mulsd %xmm6, %xmm10
    movsd __lasm_log_table-4312(%rax,%rax,2), %xmm7
    movapd %xmm10, %xmm8
    addsd %xmm7, %xmm8
    movapd %xmm8, %xmm11
    addsd %xmm3, %xmm11
    mulsd .l430_15(%rip), %xmm6
    addsd __lasm_log_table-4304(%rax,%rax,2), %xmm6
    movapd %xmm3, %xmm12
    addsd %xmm0, %xmm6
    mulsd %xmm3, %xmm0
    movapd %xmm3, %xmm13
    mulsd %xmm3, %xmm13
    subsd %xmm4, %xmm1
    subsd %xmm1, %xmm2
    movapd %xmm1, %xmm3
    mulsd %xmm1, %xmm3
    subsd %xmm13, %xmm3
    mulsd %xmm2, %xmm1
    addsd %xmm1, %xmm3
    addsd %xmm1, %xmm3
    mulsd %xmm2, %xmm2
    addsd %xmm3, %xmm2
    mulsd %xmm13, %xmm5
    movsd .l430_16(%rip), %xmm3
    subsd %xmm9, %xmm3
    mulsd %xmm5, %xmm3
    movapd %xmm8, %xmm1
    subsd %xmm10, %xmm1
    movapd %xmm8, %xmm4
    subsd %xmm1, %xmm4
    subsd %xmm4, %xmm10
    subsd %xmm1, %xmm7
    addsd %xmm10, %xmm7
    movapd %xmm11, %xmm1
    movsd .l430_17(%rip), %xmm5
    mulsd %xmm5, %xmm13
    movapd %xmm11, %xmm4
    addsd %xmm13, %xmm4
    movapd %xmm4, %xmm9
    subsd %xmm11, %xmm9
    subsd %xmm9, %xmm13
    subsd %xmm4, %xmm9
    addsd %xmm11, %xmm9
    subsd %xmm8, %xmm11
    subsd %xmm11, %xmm1
    subsd %xmm1, %xmm8
    subsd %xmm11, %xmm12
    addsd %xmm8, %xmm12
    addsd %xmm7, %xmm12
    addsd %xmm13, %xmm9
    addsd %xmm12, %xmm9
    subsd %xmm0, %xmm6
    mulsd %xmm5, %xmm2
    addsd %xmm6, %xmm2
    addsd %xmm9, %xmm2
    movapd %xmm4, %xmm1
    addsd %xmm3, %xmm1
    movapd %xmm1, %xmm5
    subsd %xmm4, %xmm5
    subsd %xmm5, %xmm3
    subsd %xmm1, %xmm5
    addsd %xmm4, %xmm5
    addsd %xmm3, %xmm5
    addsd %xmm2, %xmm5
    movapd %xmm1, %xmm0
    addsd %xmm5, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm5, %xmm1
    retq
    .section .rodata
    .balign 8
.l430_0:
    .quad 0x0010000000000000
.l430_1:
    .quad 0x4350000000000000
.l430_5:
    .quad 0x4070000000000000
.l430_6:
    .quad 0xbff0000000000000
.l430_7:
    .quad 0x41a0000002000000
.l430_8:
    .quad 0xbfbc71c71c71c71c
.l430_9:
    .quad 0x3fc0000000000000
.l430_10:
    .quad 0x3fc2492492492492
.l430_11:
    .quad 0x3fc5555555555555
.l430_12:
    .quad 0x3fc999999999999a
.l430_13:
    .quad 0x3fd0000000000000
.l430_14:
    .quad 0x3fe62e42fefa2000
.l430_15:
    .quad 0x3d69ef35793c7673
.l430_16:
    .quad 0x3fd5555555555555
.l430_17:
    .quad 0xbfe0000000000000
    .balign 4

log:
    movq %xmm0, %rax
    movq %rax, %rcx
    btrq $63, %rcx
    movabsq $-4503599627370496, %rdx
    addq %rcx, %rdx
    shrq $53, %rdx
    cmpl $1023, %edx
    setb %cl
    testq %rax, %rax
    setns %dl
    andb %cl, %dl
    decq %rax
    movabsq $4503599627370495, %rcx
    cmpq %rcx, %rax
    setb %al
    orb %dl, %al
    je .l431_0
    pushq %rax
    xorps %xmm1, %xmm1
    callq __lasm_log
    movapd %xmm0, %xmm1
    addq $8, %rsp
    jmp .l431_1
.l431_0:
    xorpd %xmm1, %xmm1
    movdqa %xmm0, %xmm2
    cmpltsd %xmm1, %xmm2
    movsd .l431_2(%rip), %xmm3
    andpd %xmm2, %xmm3
    andnpd %xmm0, %xmm2
    orpd %xmm3, %xmm2
    cmpeqsd %xmm1, %xmm0
    movapd %xmm0, %xmm3
    andnpd %xmm2, %xmm3
    movsd .l431_3(%rip), %xmm1
    andpd %xmm0, %xmm1
    orpd %xmm3, %xmm1
.l431_1:
    movapd %xmm1, %xmm0
    retq
    .section .rodata
    .balign 8
.l431_2:
    .quad 0x7ff8000000000000
.l431_3:
    .quad 0xfff0000000000000
    .balign 4

log2:
    movdqa %xmm0, %xmm2
    movq %xmm0, %rax
    movq %rax, %rcx
    btrq $63, %rcx
    movabsq $-4503599627370496, %rdx
    addq %rcx, %rdx
    shrq $53, %rdx
    cmpl $1023, %edx
    setb %cl
    testq %rax, %rax
    setns %dl
    andb %cl, %dl
    decq %rax
    movabsq $4503599627370495, %rcx
    cmpq %rcx, %rax
    setb %al
    orb %dl, %al
    je .l432_0
    pushq %rax
    xorpd %xmm1, %xmm1
    movapd %xmm2, %xmm0
    callq __lasm_log
    movapd %xmm0, %xmm2
    movapd %xmm1, %xmm0
    movsd .l432_1(%rip), %xmm3
    movapd %xmm2, %xmm1
    mulsd %xmm3, %xmm1
    movsd .l432_2(%rip), %xmm4
    mulsd %xmm2, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm2, %xmm5
    subsd %xmm5, %xmm4
    movapd %xmm2, %xmm5
    subsd %xmm4, %xmm5
    movsd .l432_3(%rip), %xmm6
    movapd %xmm4, %xmm7
    mulsd %xmm6, %xmm7
    subsd %xmm1, %xmm7
    movsd .l432_4(%rip), %xmm8
    mulsd %xmm8, %xmm4
    subsd %xmm4, %xmm7
    mulsd %xmm5, %xmm6
    addsd %xmm7, %xmm6
    mulsd %xmm8, %xmm5
    subsd %xmm5, %xmm6
    mulsd .l432_5(%rip), %xmm2
    mulsd %xmm3, %xmm0
    addsd %xmm2, %xmm0
    addsd %xmm6, %xmm0
    addsd %xmm1, %xmm0
    addq $8, %rsp
    retq
.l432_0:
    pxor %xmm0, %xmm0
    movdqa %xmm2, %xmm1
    cmpltsd %xmm0, %xmm1
    movsd .l432_6(%rip), %xmm3
    andpd %xmm1, %xmm3
    andnpd %xmm2, %xmm1
    orpd %xmm3, %xmm1
    cmpeqsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    andnpd %xmm1, %xmm3
    movsd .l432_7(%rip), %xmm0
    andpd %xmm2, %xmm0
    orpd %xmm3, %xmm0
    retq
    .section .rodata
.l432_1:
    .quad 0x3ff71547652b82fe
.l432_2:
    .quad 0x41a0000002000000
.l432_3:
    .quad 0x3ff7154768000000
.l432_4:
    .quad 0x3e46a3e810000000
.l432_5:
    .quad 0x3c7777d0ffda0d24
    .balign 8
.l432_6:
    .quad 0x7ff8000000000000
.l432_7:
    .quad 0xfff0000000000000
    .balign 4

log10:
    movdqa %xmm0, %xmm2
    movq %xmm0, %rax
    movq %rax, %rcx
    btrq $63, %rcx
    movabsq $-4503599627370496, %rdx
    addq %rcx, %rdx
    shrq $53, %rdx
    cmpl $1023, %edx
    setb %cl
    testq %rax, %rax
    setns %dl
    andb %cl, %dl
    decq %rax
    movabsq $4503599627370495, %rcx
    cmpq %rcx, %rax
    setb %al
    orb %dl, %al
    je .l433_0
    pushq %rax
    xorpd %xmm1, %xmm1
    movapd %xmm2, %xmm0
    callq __lasm_log
    movapd %xmm0, %xmm2
    movapd %xmm1, %xmm0
    movsd .l433_1(%rip), %xmm3
    movapd %xmm2, %xmm1
    mulsd %xmm3, %xmm1
    movsd .l433_2(%rip), %xmm4
    mulsd %xmm2, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm2, %xmm5
    subsd %xmm5, %xmm4
    movapd %xmm2, %xmm5
    subsd %xmm4, %xmm5
    movsd .l433_3(%rip), %xmm6
    movapd %xmm4, %xmm7
    mulsd %xmm6, %xmm7
    subsd %xmm1, %xmm7
    movsd .l433_4(%rip), %xmm8
    mulsd %xmm8, %xmm4
    subsd %xmm4, %xmm7
    mulsd %xmm5, %xmm6
    addsd %xmm7, %xmm6
    mulsd %xmm8, %xmm5
    subsd %xmm5, %xmm6
    mulsd .l433_5(%rip), %xmm2
    mulsd %xmm3, %xmm0
    addsd %xmm2, %xmm0
    addsd %xmm6, %xmm0
    addsd %xmm1, %xmm0
    addq $8, %rsp
    retq
.l433_0:
    pxor %xmm0, %xmm0
    movdqa %xmm2, %xmm1
    cmpltsd %xmm0, %xmm1
    movsd .l433_6(%rip), %xmm3
    andpd %xmm1, %xmm3
    andnpd %xmm2, %xmm1
    orpd %xmm3, %xmm1
    cmpeqsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    andnpd %xmm1, %xmm3
    movsd .l433_7(%rip), %xmm0
    andpd %xmm2, %xmm0
    orpd %xmm3, %xmm0
    retq
    .section .rodata
.l433_1:
    .quad 0x3fdbcb7b1526e50e
.l433_2:
    .quad 0x41a0000002000000
.l433_3:
    .quad 0x3fdbcb7b18000000
.l433_4:
    .quad 0x3e26c8d790000000
.l433_5:
    .quad 0x3c695355baaafad3
    .balign 8
.l433_6:
    .quad 0x7ff8000000000000
.l433_7:
    .quad 0xfff0000000000000
    .balign 4

log1p:
    ucomisd .l434_0(%rip), %xmm0
    je .l434_1
    movapd .l434_2(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l434_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    ja .l434_1
    movsd .l434_4(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jae .l434_5
    pushq %rax
    movsd .l434_6(%rip), %xmm3
    movapd %xmm0, %xmm2
    addsd %xmm3, %xmm2
    movsd .l434_4(%rip), %xmm1
    addsd %xmm2, %xmm1
    subsd %xmm1, %xmm0
    subsd %xmm2, %xmm1
    addsd %xmm3, %xmm1
    addsd %xmm0, %xmm1
    movapd %xmm2, %xmm0
    callq __lasm_log
    addq $8, %rsp
.l434_1:
    retq
.l434_5:
    cmpeqsd .l434_4(%rip), %xmm0
    movq %xmm0, %rax
    andl $1, %eax
    movsd .l434_7(,%rax,8), %xmm0
    retq
    .section .rodata
    .balign 8
.l434_0:
    .quad 0x7ff0000000000000
    .balign 16
.l434_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l434_3:
    .quad 0x3c90000000000000
.l434_4:
    .quad 0xbff0000000000000
.l434_6:
    .quad 0x3ff0000000000000
.l434_7:
    .quad 0x7ff8000000000000, 0xfff0000000000000
    .balign 4

pow:
    pushq %rbx
    subq $32, %rsp
    movapd %xmm1, %xmm5
    movsd .l435_0(%rip), %xmm1
    ucomisd %xmm1, %xmm0
    jne .l435_1
    jnp .l435_2
.l435_1:
    movapd %xmm0, %xmm4
    xorpd %xmm0, %xmm0
    ucomisd %xmm0, %xmm5
    jne .l435_3
    jnp .l435_2
.l435_3:
    ucomisd %xmm5, %xmm4
    jp .l435_4
    movapd .l435_5(%rip), %xmm2
    movapd %xmm4, %xmm0
    andpd %xmm2, %xmm0
    andpd %xmm5, %xmm2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm5, %xmm1
    cmpeqpd %xmm5, %xmm1
    movsd .l435_6(%rip), %xmm3
    xorl %ebx, %ebx
    ucomisd %xmm2, %xmm3
    cmplepd %xmm2, %xmm3
    orpd %xmm1, %xmm3
    movd %xmm3, %eax
    jbe .l435_7
    testb $1, %al
    je .l435_7
    cvttsd2si %xmm5, %rbx
    andb $1, %bl
.l435_7:
    ucomisd .l435_8(%rip), %xmm2
    jb .l435_9
    movsd .l435_0(%rip), %xmm1
    ucomisd %xmm1, %xmm0
    jne .l435_10
    jnp .l435_2
.l435_10:
    xorpd %xmm1, %xmm1
    xorpd %xmm2, %xmm2
    cmpnltpd %xmm5, %xmm2
    movsd .l435_0(%rip), %xmm3
    cmpltpd %xmm0, %xmm3
    xorpd %xmm2, %xmm3
    movd %xmm3, %eax
    testb $1, %al
    je .l435_2
    movsd .l435_8(%rip), %xmm1
    jmp .l435_2
.l435_9:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm4
    jne .l435_11
    jnp .l435_12
.l435_11:
    ucomisd .l435_8(%rip), %xmm0
    jae .l435_12
    ucomisd %xmm4, %xmm1
    seta %cl
    xorb $1, %al
    testb %al, %cl
    jne .l435_13
    movsd .l435_0(%rip), %xmm1
    ucomisd %xmm1, %xmm0
    jne .l435_14
    jnp .l435_15
.l435_14:
    xorpd %xmm1, %xmm1
    ucomisd .l435_16(%rip), %xmm2
    jbe .l435_17
    xorpd %xmm2, %xmm2
    cmpnltpd %xmm5, %xmm2
    movsd .l435_0(%rip), %xmm3
    cmpltpd %xmm0, %xmm3
    xorpd %xmm2, %xmm3
    movd %xmm3, %eax
    testb $1, %al
    je .l435_15
    movsd .l435_8(%rip), %xmm1
    jmp .l435_15
.l435_12:
    cmpnltpd %xmm1, %xmm5
    movapd %xmm4, %xmm0
    cmpeqpd %xmm1, %xmm0
    xorpd %xmm5, %xmm0
    movd %xmm0, %eax
    testb $1, %al
    je .l435_18
    movsd .l435_8(%rip), %xmm1
.l435_18:
    testb %bl, %bl
    je .l435_2
    andpd .l435_5(%rip), %xmm1
    andpd .l435_19(%rip), %xmm4
    orpd %xmm4, %xmm1
    jmp .l435_2
.l435_13:
    movsd .l435_20(%rip), %xmm1
    jmp .l435_2
.l435_17:
    movapd %xmm4, 16(%rsp)
    movapd %xmm5, (%rsp)
    callq __lasm_log
    movsd .l435_21(%rip), %xmm2
    movapd %xmm0, %xmm3
    mulsd %xmm2, %xmm3
    movapd %xmm3, %xmm5
    subsd %xmm0, %xmm5
    movapd %xmm0, %xmm4
    xorpd %xmm7, %xmm7
    mulsd %xmm0, %xmm7
    movapd %xmm0, %xmm6
    movapd (%rsp), %xmm8
    mulsd %xmm8, %xmm6
    mulsd %xmm8, %xmm2
    subsd %xmm5, %xmm3
    movapd %xmm2, %xmm0
    subsd %xmm8, %xmm0
    subsd %xmm0, %xmm2
    subsd %xmm3, %xmm4
    mulsd %xmm8, %xmm1
    subsd %xmm2, %xmm8
    movapd %xmm2, %xmm0
    mulsd %xmm3, %xmm0
    subsd %xmm6, %xmm0
    mulsd %xmm8, %xmm3
    addsd %xmm0, %xmm3
    mulsd %xmm4, %xmm2
    addsd %xmm3, %xmm2
    mulsd %xmm4, %xmm8
    addsd %xmm2, %xmm8
    addsd %xmm7, %xmm1
    addsd %xmm8, %xmm1
    movapd %xmm6, %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm6
    addsd %xmm6, %xmm1
    callq __lasm_exp
    movapd 16(%rsp), %xmm4
    movapd %xmm0, %xmm1
.l435_15:
    testb %bl, %bl
    jne .l435_22
    movapd %xmm1, %xmm0
    jmp .l435_23
.l435_22:
    movapd .l435_19(%rip), %xmm0
    xorpd %xmm1, %xmm0
.l435_23:
    xorpd %xmm2, %xmm2
    cmpltsd %xmm2, %xmm4
    andpd %xmm4, %xmm0
    andnpd %xmm1, %xmm4
    orpd %xmm0, %xmm4
.l435_24:
    movapd %xmm4, %xmm1
.l435_2:
    movapd %xmm1, %xmm0
    addq $32, %rsp
    popq %rbx
    retq
.l435_4:
    addsd %xmm5, %xmm4
    jmp .l435_24
    .section .rodata
    .balign 8
.l435_0:
    .quad 0x3ff0000000000000
    .balign 16
.l435_5:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l435_6:
    .quad 0x4340000000000000
.l435_8:
    .quad 0x7ff0000000000000
.l435_16:
    .quad 0x4400000000000000
.l435_19:
    .quad 0x8000000000000000, 0x8000000000000000
.l435_20:
    .quad 0x7ff8000000000000
.l435_21:
    .quad 0x41a0000002000000
    .balign 4

cbrt:
    movapd %xmm0, %xmm2
    xorpd %xmm0, %xmm0
    ucomisd %xmm0, %xmm2
    jne .l436_0
    jnp .l436_1
.l436_0:
    movapd .l436_2(%rip), %xmm0
    andpd %xmm2, %xmm0
    movsd .l436_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l436_1
    subq $24, %rsp
    xorpd %xmm1, %xmm1
    movapd %xmm2, (%rsp)
    callq __lasm_log
    movsd .l436_4(%rip), %xmm3
    movapd %xmm0, %xmm2
    mulsd %xmm3, %xmm2
    movsd .l436_5(%rip), %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm0, %xmm5
    subsd %xmm5, %xmm4
    movapd %xmm0, %xmm5
    subsd %xmm4, %xmm5
    movsd .l436_6(%rip), %xmm6
    movapd %xmm4, %xmm7
    mulsd %xmm6, %xmm7
    subsd %xmm2, %xmm7
    movsd .l436_7(%rip), %xmm8
    mulsd %xmm8, %xmm4
    subsd %xmm4, %xmm7
    mulsd %xmm5, %xmm6
    addsd %xmm7, %xmm6
    mulsd %xmm8, %xmm5
    mulsd .l436_8(%rip), %xmm0
    subsd %xmm5, %xmm6
    mulsd %xmm3, %xmm1
    addsd %xmm0, %xmm1
    addsd %xmm6, %xmm1
    movapd %xmm2, %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm2
    addsd %xmm2, %xmm1
    callq __lasm_exp
    andpd .l436_2(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l436_9(%rip), %xmm1
    orpd %xmm1, %xmm0
    addq $24, %rsp
    retq
.l436_1:
    movapd %xmm2, %xmm0
    retq
    .section .rodata
    .balign 16
.l436_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l436_3:
    .quad 0x7ff0000000000000
.l436_4:
    .quad 0x3fd5555555555555
.l436_5:
    .quad 0x41a0000002000000
.l436_6:
    .quad 0x3fd5555558000000
.l436_7:
    .quad 0x3e25555558000000
.l436_8:
    .quad 0x3c75555555555555
.l436_9:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

__lasm_half_exp:
    movsd .l437_0(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movsd .l437_1(%rip), %xmm1
    addsd %xmm1, %xmm2
    roundsd $9, %xmm2, %xmm2
    cvttsd2si %xmm2, %edi
    movsd .l437_2(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd %xmm3, %xmm0
    movsd .l437_3(%rip), %xmm3
    mulsd %xmm2, %xmm3
    movapd %xmm3, %xmm5
    addsd %xmm0, %xmm5
    movapd %xmm5, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm5, %xmm6
    subsd %xmm4, %xmm6
    subsd %xmm6, %xmm0
    subsd %xmm4, %xmm3
    mulsd .l437_4(%rip), %xmm2
    addsd %xmm3, %xmm0
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm3, %xmm0
    movapd %xmm5, %xmm4
    addsd %xmm0, %xmm4
    subsd %xmm4, %xmm5
    addsd %xmm5, %xmm0
    movsd .l437_5(%rip), %xmm2
    mulsd %xmm4, %xmm2
    addsd .l437_6(%rip), %xmm2
    movapd %xmm4, %xmm3
    mulsd %xmm4, %xmm2
    addsd .l437_7(%rip), %xmm2
    mulsd %xmm4, %xmm3
    mulsd %xmm4, %xmm2
    addsd .l437_8(%rip), %xmm2
    mulsd %xmm4, %xmm2
    addsd .l437_9(%rip), %xmm2
    mulsd %xmm4, %xmm2
    addsd %xmm1, %xmm2
    mulsd %xmm3, %xmm2
    addsd %xmm2, %xmm0
    movl %edi, %eax
    andl $31, %eax
    shll $4, %eax
    movsd __lasm_exp_table(%rax), %xmm1
    movsd __lasm_exp_table+8(%rax), %xmm3
    movapd %xmm4, %xmm2
    addsd %xmm0, %xmm2
    subsd %xmm2, %xmm4
    addsd %xmm4, %xmm0
    sarl $5, %edi
    movapd %xmm2, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l437_10(%rip), %xmm6
    movapd %xmm1, %xmm7
    mulsd %xmm6, %xmm7
    mulsd %xmm2, %xmm6
    movapd %xmm7, %xmm5
    subsd %xmm1, %xmm5
    subsd %xmm5, %xmm7
    movapd %xmm6, %xmm5
    subsd %xmm2, %xmm5
    subsd %xmm5, %xmm6
    movapd %xmm1, %xmm8
    subsd %xmm7, %xmm8
    movapd %xmm2, %xmm5
    subsd %xmm6, %xmm5
    movapd %xmm6, %xmm9
    mulsd %xmm7, %xmm9
    subsd %xmm4, %xmm9
    mulsd %xmm5, %xmm7
    addsd %xmm9, %xmm7
    mulsd %xmm8, %xmm6
    addsd %xmm7, %xmm6
    mulsd %xmm8, %xmm5
    addsd %xmm6, %xmm5
    movapd %xmm1, %xmm6
    addsd %xmm4, %xmm6
    mulsd %xmm1, %xmm0
    subsd %xmm6, %xmm1
    addsd %xmm4, %xmm1
    addsd %xmm3, %xmm5
    mulsd %xmm3, %xmm2
    addsd %xmm2, %xmm0
    addsd %xmm5, %xmm0
    addsd %xmm1, %xmm0
    addsd %xmm6, %xmm0
    decl %edi
    jmp scalbn
    .section .rodata
    .balign 8
.l437_0:
    .quad 0x40471547652b82fe
.l437_1:
    .quad 0x3fe0000000000000
.l437_2:
    .quad 0xbf962e42fee00000
.l437_3:
    .quad 0xbd9a39ef35600000
.l437_4:
    .quad 0xbb993c7673007e5f
.l437_5:
    .quad 0x3f2a01a01a01a01a
.l437_6:
    .quad 0x3f56c16c16c16c17
.l437_7:
    .quad 0x3f81111111111111
.l437_8:
    .quad 0x3fa5555555555555
.l437_9:
    .quad 0x3fc5555555555555
.l437_10:
    .quad 0x41a0000002000000
    .balign 4

sinh:
    subq $24, %rsp
    movapd %xmm0, %xmm3
    movapd .l438_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l438_1(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l438_2
    movsd .l438_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    ja .l438_2
    movsd .l438_4(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l438_5
    movapd %xmm3, %xmm0
    mulsd %xmm3, %xmm0
    movsd .l438_6(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l438_7(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l438_8(%rip), %xmm1
    mulsd %xmm0, %xmm1
    mulsd %xmm3, %xmm0
    addsd .l438_9(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd %xmm1, %xmm3
.l438_2:
    movapd %xmm3, %xmm0
.l438_10:
    addq $24, %rsp
    retq
.l438_5:
    ucomisd .l438_11(%rip), %xmm1
    jbe .l438_12
    ucomisd .l438_13(%rip), %xmm1
    ja .l438_14
    movapd %xmm1, %xmm0
    movapd %xmm3, (%rsp)
    callq __lasm_half_exp
    movapd (%rsp), %xmm3
.l438_14:
    andpd .l438_15(%rip), %xmm3
    andpd .l438_0(%rip), %xmm0
    orpd %xmm3, %xmm0
    jmp .l438_10
.l438_12:
    movapd %xmm1, %xmm0
    movapd %xmm3, (%rsp)
    callq __lasm_expm1
    movsd .l438_16(%rip), %xmm2
    movapd %xmm0, %xmm3
    addsd %xmm2, %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm3, %xmm5
    subsd %xmm4, %xmm5
    movapd %xmm0, %xmm6
    subsd %xmm5, %xmm6
    subsd %xmm4, %xmm2
    addsd %xmm6, %xmm2
    xorpd %xmm5, %xmm5
    addsd %xmm1, %xmm5
    addsd %xmm2, %xmm5
    movapd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    subsd %xmm4, %xmm3
    addsd %xmm5, %xmm3
    movapd %xmm0, %xmm2
    divsd %xmm4, %xmm2
    movapd %xmm4, %xmm5
    mulsd %xmm2, %xmm5
    movsd .l438_17(%rip), %xmm6
    movapd %xmm2, %xmm7
    mulsd %xmm6, %xmm7
    mulsd %xmm4, %xmm6
    movapd %xmm7, %xmm8
    subsd %xmm2, %xmm8
    subsd %xmm8, %xmm7
    movapd %xmm6, %xmm8
    subsd %xmm4, %xmm8
    subsd %xmm8, %xmm6
    movapd %xmm2, %xmm8
    subsd %xmm7, %xmm8
    movapd %xmm4, %xmm9
    subsd %xmm6, %xmm9
    movapd %xmm6, %xmm10
    mulsd %xmm7, %xmm10
    subsd %xmm5, %xmm10
    mulsd %xmm9, %xmm7
    addsd %xmm10, %xmm7
    mulsd %xmm8, %xmm6
    addsd %xmm7, %xmm6
    mulsd %xmm8, %xmm9
    addsd %xmm6, %xmm9
    movapd %xmm0, %xmm6
    subsd %xmm5, %xmm6
    subsd %xmm9, %xmm6
    addsd %xmm1, %xmm6
    mulsd %xmm2, %xmm3
    subsd %xmm3, %xmm6
    divsd %xmm4, %xmm6
    movapd %xmm2, %xmm3
    addsd %xmm6, %xmm3
    subsd %xmm3, %xmm2
    addsd %xmm6, %xmm2
    movapd %xmm0, %xmm4
    addsd %xmm3, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm0, %xmm5
    movapd %xmm4, %xmm6
    subsd %xmm5, %xmm6
    subsd %xmm6, %xmm0
    subsd %xmm5, %xmm3
    addsd %xmm3, %xmm0
    addsd %xmm1, %xmm2
    addsd %xmm2, %xmm0
    addsd %xmm4, %xmm0
    mulsd .l438_18(%rip), %xmm0
    andpd .l438_0(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l438_15(%rip), %xmm1
    orpd %xmm1, %xmm0
    jmp .l438_10
    .section .rodata
    .balign 16
.l438_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l438_1:
    .quad 0x7ff0000000000000
.l438_3:
    .quad 0x3e30000000000000
.l438_4:
    .quad 0x3f947ae147ae147b
.l438_6:
    .quad 0x3ec71de3a556c734
.l438_7:
    .quad 0x3f2a01a01a01a01a
.l438_8:
    .quad 0x3f81111111111111
.l438_9:
    .quad 0x3fc5555555555555
.l438_11:
    .quad 0x4044000000000000
.l438_13:
    .quad 0x4086380000000000
.l438_15:
    .quad 0x8000000000000000, 0x8000000000000000
.l438_16:
    .quad 0x3ff0000000000000
.l438_17:
    .quad 0x41a0000002000000
.l438_18:
    .quad 0x3fe0000000000000
    .balign 4

cosh:
    movapd %xmm0, %xmm1
    andpd .l439_0(%rip), %xmm1
    movsd .l439_1(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l439_2
    ucomisd .l439_3(%rip), %xmm1
    jbe .l439_4
    ucomisd .l439_5(%rip), %xmm1
    ja .l439_6
    movapd %xmm1, %xmm0
    jmp __lasm_half_exp
.l439_2:
    movapd %xmm1, %xmm0
    retq
.l439_4:
    movsd .l439_7(%rip), %xmm0
    mulsd %xmm1, %xmm0
    movsd .l439_8(%rip), %xmm2
    addsd %xmm2, %xmm0
    roundsd $9, %xmm0, %xmm0
    cvttsd2si %xmm0, %eax
    movsd .l439_9(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd %xmm1, %xmm3
    movsd .l439_10(%rip), %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm4, %xmm1
    addsd %xmm3, %xmm1
    movapd %xmm1, %xmm5
    subsd %xmm3, %xmm5
    subsd %xmm5, %xmm4
    subsd %xmm1, %xmm5
    addsd %xmm3, %xmm5
    mulsd .l439_11(%rip), %xmm0
    addsd %xmm4, %xmm5
    xorpd %xmm3, %xmm3
    addsd %xmm0, %xmm3
    addsd %xmm5, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    movsd .l439_12(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l439_13(%rip), %xmm3
    movapd %xmm0, %xmm4
    mulsd %xmm0, %xmm3
    addsd .l439_14(%rip), %xmm3
    mulsd %xmm0, %xmm4
    mulsd %xmm0, %xmm3
    addsd .l439_15(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l439_16(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd %xmm2, %xmm3
    mulsd %xmm4, %xmm3
    addsd %xmm1, %xmm3
    movl %eax, %ecx
    andl $31, %ecx
    shll $4, %ecx
    movsd __lasm_exp_table(%rcx), %xmm5
    movsd __lasm_exp_table+8(%rcx), %xmm6
    movapd %xmm0, %xmm4
    addsd %xmm3, %xmm4
    subsd %xmm4, %xmm0
    addsd %xmm3, %xmm0
    shrl $5, %eax
    movapd %xmm4, %xmm7
    mulsd %xmm5, %xmm7
    movsd .l439_17(%rip), %xmm1
    movapd %xmm5, %xmm3
    mulsd %xmm1, %xmm3
    movapd %xmm4, %xmm9
    mulsd %xmm1, %xmm9
    movapd %xmm3, %xmm8
    subsd %xmm5, %xmm8
    subsd %xmm8, %xmm3
    movapd %xmm9, %xmm8
    subsd %xmm4, %xmm8
    subsd %xmm8, %xmm9
    movapd %xmm5, %xmm10
    subsd %xmm3, %xmm10
    movapd %xmm4, %xmm8
    subsd %xmm9, %xmm8
    movapd %xmm9, %xmm11
    mulsd %xmm3, %xmm11
    subsd %xmm7, %xmm11
    mulsd %xmm8, %xmm3
    addsd %xmm11, %xmm3
    mulsd %xmm10, %xmm9
    addsd %xmm3, %xmm9
    mulsd %xmm10, %xmm8
    addsd %xmm9, %xmm8
    movapd %xmm5, %xmm3
    addsd %xmm7, %xmm3
    mulsd %xmm5, %xmm0
    subsd %xmm3, %xmm5
    addsd %xmm7, %xmm5
    addsd %xmm6, %xmm8
    mulsd %xmm6, %xmm4
    addsd %xmm0, %xmm4
    addsd %xmm8, %xmm4
    addsd %xmm5, %xmm4
    addl $1023, %eax
    shlq $52, %rax
    movq %rax, %xmm0
    mulsd %xmm0, %xmm3
    mulsd %xmm0, %xmm4
    movapd %xmm3, %xmm5
    addsd %xmm4, %xmm5
    subsd %xmm5, %xmm3
    addsd %xmm4, %xmm3
    movsd .l439_18(%rip), %xmm4
    movapd %xmm4, %xmm0
    divsd %xmm5, %xmm0
    movapd %xmm5, %xmm6
    mulsd %xmm0, %xmm6
    movapd %xmm0, %xmm7
    mulsd %xmm1, %xmm7
    mulsd %xmm5, %xmm1
    movapd %xmm7, %xmm8
    subsd %xmm0, %xmm8
    subsd %xmm8, %xmm7
    movapd %xmm1, %xmm8
    subsd %xmm5, %xmm8
    subsd %xmm8, %xmm1
    movapd %xmm0, %xmm8
    subsd %xmm7, %xmm8
    movapd %xmm5, %xmm9
    subsd %xmm1, %xmm9
    movapd %xmm1, %xmm10
    mulsd %xmm7, %xmm10
    subsd %xmm6, %xmm10
    mulsd %xmm9, %xmm7
    addsd %xmm10, %xmm7
    mulsd %xmm8, %xmm1
    addsd %xmm7, %xmm1
    mulsd %xmm8, %xmm9
    addsd %xmm1, %xmm9
    subsd %xmm6, %xmm4
    subsd %xmm9, %xmm4
    movapd %xmm0, %xmm1
    mulsd %xmm3, %xmm1
    subsd %xmm1, %xmm4
    divsd %xmm5, %xmm4
    movapd %xmm0, %xmm1
    addsd %xmm4, %xmm1
    subsd %xmm1, %xmm0
    addsd %xmm4, %xmm0
    movapd %xmm5, %xmm4
    addsd %xmm1, %xmm4
    movapd %xmm4, %xmm6
    subsd %xmm5, %xmm6
    movapd %xmm4, %xmm7
    subsd %xmm6, %xmm7
    subsd %xmm7, %xmm5
    subsd %xmm6, %xmm1
    addsd %xmm5, %xmm1
    addsd %xmm3, %xmm0
    addsd %xmm1, %xmm0
    addsd %xmm4, %xmm0
    mulsd %xmm2, %xmm0
.l439_6:
    retq
    .section .rodata
    .balign 16
.l439_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l439_1:
    .quad 0x7ff0000000000000
.l439_3:
    .quad 0x4044000000000000
.l439_5:
    .quad 0x4086380000000000
.l439_7:
    .quad 0x40471547652b82fe
.l439_8:
    .quad 0x3fe0000000000000
.l439_9:
    .quad 0xbf962e42fee00000
.l439_10:
    .quad 0xbd9a39ef35600000
.l439_11:
    .quad 0xbb993c7673007e5f
.l439_12:
    .quad 0x3f2a01a01a01a01a
.l439_13:
    .quad 0x3f56c16c16c16c17
.l439_14:
    .quad 0x3f81111111111111
.l439_15:
    .quad 0x3fa5555555555555
.l439_16:
    .quad 0x3fc5555555555555
.l439_17:
    .quad 0x41a0000002000000
.l439_18:
    .quad 0x3ff0000000000000
    .balign 4

tanh:
    movapd %xmm0, %xmm3
    movapd .l440_0(%rip), %xmm0
    andpd %xmm3, %xmm0
    movsd .l440_1(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l440_2
    movsd .l440_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    ja .l440_4
    ucomisd .l440_5(%rip), %xmm0
    ja .l440_6
    movsd .l440_7(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l440_8
    movapd %xmm3, %xmm0
    mulsd %xmm3, %xmm0
    movsd .l440_9(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l440_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l440_11(%rip), %xmm2
    subsd %xmm1, %xmm2
    mulsd %xmm0, %xmm2
    mulsd %xmm3, %xmm0
    movsd .l440_12(%rip), %xmm1
    subsd %xmm2, %xmm1
    mulsd %xmm0, %xmm1
    subsd %xmm1, %xmm3
    jmp .l440_4
.l440_2:
    ucomisd %xmm3, %xmm3
    jp .l440_4
.l440_6:
    andpd .l440_13(%rip), %xmm3
    orpd .l440_14(%rip), %xmm3
.l440_4:
    movapd %xmm3, %xmm0
    retq
.l440_8:
    subq $24, %rsp
    addsd %xmm0, %xmm0
    movapd %xmm3, (%rsp)
    callq __lasm_expm1
    movsd .l440_15(%rip), %xmm3
    movapd %xmm0, %xmm2
    addsd %xmm3, %xmm2
    movapd %xmm2, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm2, %xmm5
    subsd %xmm4, %xmm5
    movapd %xmm0, %xmm6
    subsd %xmm5, %xmm6
    subsd %xmm4, %xmm3
    addsd %xmm6, %xmm3
    xorpd %xmm4, %xmm4
    addsd %xmm1, %xmm4
    addsd %xmm3, %xmm4
    movapd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    subsd %xmm3, %xmm2
    addsd %xmm4, %xmm2
    movapd %xmm0, %xmm4
    divsd %xmm3, %xmm4
    movapd %xmm3, %xmm5
    mulsd %xmm4, %xmm5
    movsd .l440_16(%rip), %xmm6
    movapd %xmm4, %xmm7
    mulsd %xmm6, %xmm7
    mulsd %xmm3, %xmm6
    movapd %xmm7, %xmm8
    subsd %xmm4, %xmm8
    subsd %xmm8, %xmm7
    movapd %xmm6, %xmm8
    subsd %xmm3, %xmm8
    subsd %xmm8, %xmm6
    movapd %xmm4, %xmm8
    subsd %xmm7, %xmm8
    movapd %xmm3, %xmm9
    subsd %xmm6, %xmm9
    movapd %xmm6, %xmm10
    mulsd %xmm7, %xmm10
    subsd %xmm5, %xmm10
    mulsd %xmm9, %xmm7
    addsd %xmm10, %xmm7
    mulsd %xmm8, %xmm6
    addsd %xmm7, %xmm6
    mulsd %xmm8, %xmm9
    addsd %xmm6, %xmm9
    subsd %xmm5, %xmm0
    subsd %xmm9, %xmm0
    addsd %xmm1, %xmm0
    mulsd %xmm4, %xmm2
    subsd %xmm2, %xmm0
    divsd %xmm3, %xmm0
    addsd %xmm4, %xmm0
    andpd .l440_0(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l440_13(%rip), %xmm1
    orpd %xmm1, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l440_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l440_1:
    .quad 0x7ff0000000000000
.l440_3:
    .quad 0x3e30000000000000
.l440_5:
    .quad 0x4036000000000000
.l440_7:
    .quad 0x3f847ae147ae147b
.l440_9:
    .quad 0xbf9664f4882c10fa
.l440_10:
    .quad 0x3faba1ba1ba1ba1c
.l440_11:
    .quad 0x3fc1111111111111
.l440_12:
    .quad 0x3fd5555555555555
.l440_13:
    .quad 0x8000000000000000, 0x8000000000000000
.l440_14:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l440_15:
    .quad 0x4000000000000000
.l440_16:
    .quad 0x41a0000002000000
    .balign 4

asinh:
    subq $24, %rsp
    movapd %xmm0, %xmm4
    movapd .l441_0(%rip), %xmm0
    andpd %xmm4, %xmm0
    movsd .l441_1(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l441_2
    movsd .l441_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    ja .l441_2
    ucomisd .l441_4(%rip), %xmm0
    jbe .l441_5
    xorpd %xmm1, %xmm1
    movapd %xmm4, (%rsp)
    callq __lasm_log
    movsd .l441_6(%rip), %xmm2
    movapd %xmm0, %xmm3
    addsd %xmm2, %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm3, %xmm5
    subsd %xmm4, %xmm5
    subsd %xmm5, %xmm0
    subsd %xmm4, %xmm2
    addsd %xmm2, %xmm0
    addsd .l441_7(%rip), %xmm1
    addsd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    jmp .l441_8
.l441_5:
    movsd .l441_9(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    movapd %xmm4, %xmm1
    mulsd %xmm4, %xmm1
    jbe .l441_10
    movapd %xmm1, %xmm0
    mulsd %xmm4, %xmm0
    movsd .l441_11(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd .l441_12(%rip), %xmm2
    mulsd %xmm1, %xmm2
    movsd .l441_13(%rip), %xmm3
    subsd %xmm2, %xmm3
    mulsd %xmm1, %xmm3
    movsd .l441_14(%rip), %xmm1
    subsd %xmm3, %xmm1
    mulsd %xmm0, %xmm1
    subsd %xmm1, %xmm4
.l441_2:
    movapd %xmm4, %xmm0
    jmp .l441_15
.l441_10:
    movapd %xmm4, (%rsp)
    movsd .l441_16(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movapd %xmm2, %xmm4
    mulsd %xmm2, %xmm4
    subsd %xmm1, %xmm4
    mulsd %xmm3, %xmm2
    addsd %xmm2, %xmm4
    addsd %xmm2, %xmm4
    mulsd %xmm3, %xmm3
    addsd %xmm4, %xmm3
    movsd .l441_17(%rip), %xmm4
    movapd %xmm1, %xmm2
    addsd %xmm4, %xmm2
    movapd %xmm2, %xmm5
    subsd %xmm1, %xmm5
    subsd %xmm5, %xmm4
    subsd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    addsd %xmm4, %xmm5
    addsd %xmm3, %xmm5
    movapd %xmm2, %xmm3
    addsd %xmm5, %xmm3
    subsd %xmm3, %xmm2
    addsd %xmm5, %xmm2
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm3
    jne .l441_18
    jnp .l441_19
.l441_18:
    xorps %xmm1, %xmm1
    sqrtsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l441_16(%rip), %xmm5
    mulsd %xmm1, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm1, %xmm6
    subsd %xmm6, %xmm5
    movapd %xmm1, %xmm6
    subsd %xmm5, %xmm6
    movapd %xmm5, %xmm7
    mulsd %xmm5, %xmm7
    subsd %xmm4, %xmm7
    mulsd %xmm6, %xmm5
    addsd %xmm5, %xmm7
    addsd %xmm5, %xmm7
    mulsd %xmm6, %xmm6
    addsd %xmm7, %xmm6
    subsd %xmm4, %xmm3
    subsd %xmm6, %xmm3
    addsd %xmm3, %xmm2
    movapd %xmm1, %xmm3
    addsd %xmm1, %xmm3
    divsd %xmm3, %xmm2
    movapd %xmm1, %xmm3
    addsd %xmm2, %xmm3
    subsd %xmm3, %xmm1
    addsd %xmm1, %xmm2
.l441_19:
    movapd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    subsd %xmm3, %xmm4
    movapd %xmm1, %xmm5
    subsd %xmm4, %xmm5
    subsd %xmm5, %xmm3
    subsd %xmm4, %xmm0
    addsd %xmm3, %xmm0
    addsd %xmm2, %xmm0
    movapd %xmm1, %xmm2
    addsd %xmm0, %xmm2
    subsd %xmm2, %xmm1
    addsd %xmm0, %xmm1
    movapd %xmm2, %xmm0
    callq __lasm_log
.l441_8:
    andpd .l441_0(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l441_20(%rip), %xmm1
    orpd %xmm1, %xmm0
.l441_15:
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l441_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l441_1:
    .quad 0x7ff0000000000000
.l441_3:
    .quad 0x3e30000000000000
.l441_4:
    .quad 0x41b0000000000000
.l441_6:
    .quad 0x3fe62e42fefa39ef
.l441_7:
    .quad 0x3c7abc9e3b39803f
.l441_9:
    .quad 0x3f847ae147ae147b
.l441_11:
    .quad 0xbf9f1c71c71c71c7
.l441_12:
    .quad 0x3fa6db6db6db6db7
.l441_13:
    .quad 0x3fb3333333333333
.l441_14:
    .quad 0x3fc5555555555555
.l441_16:
    .quad 0x41a0000002000000
.l441_17:
    .quad 0x3ff0000000000000
.l441_20:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

acosh:
    pushq %rax
    ucomisd .l442_0(%rip), %xmm0
    jae .l442_1
    movapd %xmm0, %xmm1
    cmpunordsd %xmm0, %xmm1
    andpd %xmm1, %xmm0
    movsd .l442_2(%rip), %xmm2
    andnpd %xmm2, %xmm1
    orpd %xmm0, %xmm1
    jmp .l442_3
.l442_1:
    movsd .l442_4(%rip), %xmm1
    ucomisd %xmm1, %xmm0
    jae .l442_3
    ucomisd .l442_5(%rip), %xmm0
    jbe .l442_6
    xorpd %xmm1, %xmm1
    callq __lasm_log
    movsd .l442_7(%rip), %xmm2
    movapd %xmm0, %xmm3
    addsd %xmm2, %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm3, %xmm5
    subsd %xmm4, %xmm5
    subsd %xmm5, %xmm0
    subsd %xmm4, %xmm2
    addsd %xmm0, %xmm2
    addsd .l442_8(%rip), %xmm1
    addsd %xmm2, %xmm1
    addsd %xmm3, %xmm1
    jmp .l442_3
.l442_6:
    addsd .l442_9(%rip), %xmm0
    movapd %xmm0, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l442_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movapd %xmm1, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm1
    movapd %xmm0, %xmm3
    subsd %xmm1, %xmm3
    movapd %xmm1, %xmm4
    mulsd %xmm1, %xmm4
    subsd %xmm2, %xmm4
    mulsd %xmm3, %xmm1
    addsd %xmm1, %xmm4
    addsd %xmm1, %xmm4
    mulsd %xmm3, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm0, %xmm4
    addsd %xmm0, %xmm4
    movapd %xmm2, %xmm1
    addsd %xmm4, %xmm1
    movapd %xmm1, %xmm5
    subsd %xmm2, %xmm5
    subsd %xmm5, %xmm4
    subsd %xmm1, %xmm5
    addsd %xmm2, %xmm5
    addsd %xmm4, %xmm5
    addsd %xmm3, %xmm5
    movapd %xmm1, %xmm2
    addsd %xmm5, %xmm2
    subsd %xmm2, %xmm1
    addsd %xmm5, %xmm1
    xorpd %xmm3, %xmm3
    ucomisd %xmm3, %xmm2
    jne .l442_11
    jnp .l442_12
.l442_11:
    xorps %xmm3, %xmm3
    sqrtsd %xmm2, %xmm3
    movapd %xmm3, %xmm4
    mulsd %xmm3, %xmm4
    movsd .l442_10(%rip), %xmm5
    mulsd %xmm3, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm3, %xmm6
    subsd %xmm6, %xmm5
    movapd %xmm3, %xmm6
    subsd %xmm5, %xmm6
    movapd %xmm5, %xmm7
    mulsd %xmm5, %xmm7
    subsd %xmm4, %xmm7
    mulsd %xmm6, %xmm5
    addsd %xmm5, %xmm7
    addsd %xmm5, %xmm7
    mulsd %xmm6, %xmm6
    addsd %xmm7, %xmm6
    subsd %xmm4, %xmm2
    subsd %xmm6, %xmm2
    addsd %xmm2, %xmm1
    movapd %xmm3, %xmm2
    addsd %xmm3, %xmm2
    divsd %xmm2, %xmm1
    movapd %xmm3, %xmm2
    addsd %xmm1, %xmm2
    subsd %xmm2, %xmm3
    addsd %xmm3, %xmm1
.l442_12:
    movapd %xmm0, %xmm3
    addsd %xmm2, %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm2, %xmm4
    movapd %xmm3, %xmm5
    subsd %xmm4, %xmm5
    subsd %xmm5, %xmm2
    subsd %xmm4, %xmm0
    addsd %xmm2, %xmm0
    addsd %xmm1, %xmm0
    movapd %xmm3, %xmm2
    addsd %xmm0, %xmm2
    subsd %xmm2, %xmm3
    addsd %xmm0, %xmm3
    movsd .l442_0(%rip), %xmm4
    movapd %xmm2, %xmm0
    addsd %xmm4, %xmm0
    movsd .l442_9(%rip), %xmm1
    addsd %xmm0, %xmm1
    subsd %xmm1, %xmm2
    subsd %xmm0, %xmm1
    addsd %xmm4, %xmm1
    addsd %xmm2, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_log
    movapd %xmm0, %xmm1
.l442_3:
    movapd %xmm1, %xmm0
    popq %rax
    retq
    .section .rodata
    .balign 8
.l442_0:
    .quad 0x3ff0000000000000
.l442_2:
    .quad 0x7ff8000000000000
.l442_4:
    .quad 0x7ff0000000000000
.l442_5:
    .quad 0x41b0000000000000
.l442_7:
    .quad 0x3fe62e42fefa39ef
.l442_8:
    .quad 0x3c7abc9e3b39803f
.l442_9:
    .quad 0xbff0000000000000
.l442_10:
    .quad 0x41a0000002000000
    .balign 4

atanh:
    movapd %xmm0, %xmm2
    movapd .l443_0(%rip), %xmm5
    andpd %xmm0, %xmm5
    movsd .l443_1(%rip), %xmm1
    ucomisd %xmm5, %xmm1
    jbe .l443_2
    movsd .l443_3(%rip), %xmm0
    ucomisd %xmm5, %xmm0
    ja .l443_4
    movsd .l443_5(%rip), %xmm0
    ucomisd %xmm5, %xmm0
    jbe .l443_6
    movapd %xmm2, %xmm0
    mulsd %xmm2, %xmm0
    movsd .l443_7(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l443_8(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l443_9(%rip), %xmm1
    mulsd %xmm0, %xmm1
    mulsd %xmm2, %xmm0
    addsd .l443_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd %xmm1, %xmm2
    jmp .l443_4
.l443_2:
    ucomisd .l443_1(%rip), %xmm5
    jne .l443_11
    jp .l443_11
    andpd .l443_12(%rip), %xmm2
    orpd .l443_13(%rip), %xmm2
    jmp .l443_4
.l443_11:
    movapd %xmm2, %xmm0
    cmpunordsd %xmm2, %xmm0
    andpd %xmm0, %xmm2
    movsd .l443_14(%rip), %xmm1
    andnpd %xmm1, %xmm0
    orpd %xmm0, %xmm2
.l443_4:
    movapd %xmm2, %xmm0
    retq
.l443_6:
    subq $24, %rsp
    movapd %xmm2, (%rsp)
    movapd %xmm5, %xmm2
    addsd %xmm1, %xmm2
    movsd .l443_15(%rip), %xmm0
    movapd %xmm2, %xmm4
    addsd %xmm0, %xmm4
    movapd %xmm1, %xmm3
    subsd %xmm5, %xmm3
    movapd %xmm5, %xmm6
    subsd %xmm4, %xmm6
    subsd %xmm2, %xmm4
    addsd %xmm1, %xmm4
    addsd %xmm6, %xmm4
    movapd .l443_12(%rip), %xmm6
    xorpd %xmm5, %xmm6
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm6
    subsd %xmm3, %xmm0
    addsd %xmm1, %xmm0
    addsd %xmm6, %xmm0
    movapd %xmm2, %xmm1
    divsd %xmm3, %xmm1
    movapd %xmm3, %xmm5
    mulsd %xmm1, %xmm5
    movsd .l443_16(%rip), %xmm6
    movapd %xmm1, %xmm7
    mulsd %xmm6, %xmm7
    mulsd %xmm3, %xmm6
    movapd %xmm7, %xmm8
    subsd %xmm1, %xmm8
    subsd %xmm8, %xmm7
    movapd %xmm6, %xmm8
    subsd %xmm3, %xmm8
    subsd %xmm8, %xmm6
    movapd %xmm1, %xmm8
    subsd %xmm7, %xmm8
    movapd %xmm3, %xmm9
    subsd %xmm6, %xmm9
    movapd %xmm6, %xmm10
    mulsd %xmm7, %xmm10
    subsd %xmm5, %xmm10
    mulsd %xmm9, %xmm7
    addsd %xmm10, %xmm7
    mulsd %xmm8, %xmm6
    addsd %xmm7, %xmm6
    mulsd %xmm8, %xmm9
    addsd %xmm6, %xmm9
    subsd %xmm5, %xmm2
    subsd %xmm9, %xmm2
    addsd %xmm4, %xmm2
    mulsd %xmm1, %xmm0
    subsd %xmm0, %xmm2
    divsd %xmm3, %xmm2
    movapd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    callq __lasm_log
    mulsd .l443_17(%rip), %xmm0
    movapd .l443_0(%rip), %xmm1
    andpd %xmm1, %xmm0
    andnpd (%rsp), %xmm1
    orpd %xmm1, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l443_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l443_1:
    .quad 0x3ff0000000000000
.l443_3:
    .quad 0x3e30000000000000
.l443_5:
    .quad 0x3f847ae147ae147b
.l443_7:
    .quad 0x3fbc71c71c71c71c
.l443_8:
    .quad 0x3fc2492492492492
.l443_9:
    .quad 0x3fc999999999999a
.l443_10:
    .quad 0x3fd5555555555555
.l443_12:
    .quad 0x8000000000000000, 0x8000000000000000
.l443_13:
    .quad 0x7ff0000000000000, 0x7ff0000000000000
.l443_14:
    .quad 0x7ff8000000000000
.l443_15:
    .quad 0xbff0000000000000
.l443_16:
    .quad 0x41a0000002000000
.l443_17:
    .quad 0x3fe0000000000000
    .balign 4

__lasm_quarters:
    movapd .l444_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l444_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jae .l444_2
    movsd .l444_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l444_4
    movsd .l444_5(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l444_6(%rip), %xmm1
    roundsd $9, %xmm1, %xmm3
    movsd .l444_7(%rip), %xmm2
    mulsd %xmm3, %xmm2
    addsd %xmm0, %xmm2
    movsd .l444_8(%rip), %xmm0
    mulsd %xmm3, %xmm0
    movapd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    movapd %xmm1, %xmm4
    subsd %xmm2, %xmm4
    movapd %xmm1, %xmm5
    subsd %xmm4, %xmm5
    subsd %xmm5, %xmm2
    subsd %xmm4, %xmm0
    addsd %xmm2, %xmm0
    movsd .l444_9(%rip), %xmm2
    mulsd %xmm3, %xmm2
    movsd .l444_10(%rip), %xmm4
    mulsd %xmm3, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm3, %xmm5
    subsd %xmm5, %xmm4
    cvttsd2si %xmm3, %eax
    subsd %xmm4, %xmm3
    movsd .l444_11(%rip), %xmm5
    movapd %xmm4, %xmm6
    mulsd %xmm5, %xmm6
    subsd %xmm2, %xmm6
    movsd .l444_12(%rip), %xmm7
    mulsd %xmm7, %xmm4
    subsd %xmm4, %xmm6
    mulsd %xmm3, %xmm5
    addsd %xmm6, %xmm5
    mulsd %xmm7, %xmm3
    subsd %xmm3, %xmm5
    movapd %xmm1, %xmm3
    subsd %xmm2, %xmm3
    xorpd .l444_13(%rip), %xmm2
    movapd %xmm3, %xmm4
    subsd %xmm1, %xmm4
    movapd %xmm3, %xmm6
    subsd %xmm4, %xmm6
    subsd %xmm6, %xmm1
    subsd %xmm4, %xmm2
    addsd %xmm1, %xmm2
    addsd %xmm0, %xmm2
    subsd %xmm5, %xmm2
    movapd %xmm3, %xmm0
    addsd %xmm2, %xmm0
    subsd %xmm0, %xmm3
    addsd %xmm2, %xmm3
    movsd %xmm0, (%rdi)
    movsd %xmm3, 8(%rdi)
    jmp .l444_14
.l444_2:
    movsd %xmm0, (%rdi)
    movq $0, 8(%rdi)
    xorl %eax, %eax
    retq
.l444_4:
    movq %xmm1, %rsi
    movq %rsi, %rax
    shrq $52, %rax
    leal -1077(%rax), %ecx
    shrl $5, %ecx
    xorl %r8d, %r8d
    cmpl $1078, %eax
    cmovbl %r8d, %ecx
    movq %rsi, %rdx
    shrq $32, %rdx
    andl $1048575, %edx
    movq %rcx, %r9
.l444_15:
    movl $0, %r10d
    cmpq $37, %r9
    ja .l444_16
    movl __lasm_two_over_pi(,%r9,4), %r10d
.l444_16:
    movl %r10d, -40(%rsp,%r8,4)
    incq %r8
    incq %r9
    cmpq $7, %r8
    jne .l444_15
    movl %esi, %r8d
    movl $8, %r9d
    xorl %esi, %esi
.l444_17:
    movl -48(%rsp,%r9,4), %r10d
    imulq %r8, %r10
    addq %r10, %rsi
    movl %esi, -88(%rsp,%r9,4)
    shrq $32, %rsi
    decq %r9
    cmpq $1, %r9
    jne .l444_17
    orq $1048576, %rdx
    movl %esi, -84(%rsp)
    movl $28, %esi
    xorl %r8d, %r8d
.l444_18:
    movl -44(%rsp,%rsi), %r9d
    imulq %rdx, %r9
    movl -88(%rsp,%rsi), %r10d
    addq %r8, %r10
    addq %r9, %r10
    movl %r10d, -88(%rsp,%rsi)
    movq %r10, %r8
    shrq $32, %r8
    addq $-4, %rsi
    jne .l444_18
    movl %r8d, -88(%rsp)
    shll $5, %ecx
    subl %ecx, %eax
    leal -1043(%rax), %ecx
    leal -1012(%rax), %edx
    testl %ecx, %ecx
    cmovnsl %ecx, %edx
    movl %edx, %esi
    sarl $5, %esi
    andl $-32, %edx
    negl %edx
    leal (%rax,%rdx), %ecx
    addl $-1043, %ecx
    movslq %esi, %rax
    leaq (%rsp,%rax,4), %rdx
    addq $-84, %rdx
    xorl %esi, %esi
.l444_19:
    leaq (%rax,%rsi), %r8
    cmpq $8, %r8
    jg .l444_20
    leaq (%rax,%rsi), %r9
    addq $-8, %r9
    movl -4(%rdx,%rsi,4), %r8d
    shlq $32, %r8
    testq %r9, %r9
    je .l444_21
    movl (%rdx,%rsi,4), %r9d
    jmp .l444_22
.l444_20:
    xorl %r8d, %r8d
.l444_21:
    xorl %r9d, %r9d
.l444_22:
    movl %r9d, %r9d
    orq %r8, %r9
    shlq %cl, %r9
    shrq $32, %r9
    movl %r9d, -120(%rsp,%rsi,4)
    incq %rsi
    cmpq $5, %rsi
    jne .l444_19
    movl -120(%rsp), %ecx
    movl -116(%rsp), %eax
    testl %eax, %eax
    js .l444_23
    movl %eax, %edx
    jmp .l444_24
.l444_23:
    xorl %edx, %edx
.l444_25:
    notl -116(%rsp,%rdx,4)
    incq %rdx
    cmpq $4, %rdx
    jne .l444_25
    incl %ecx
    movl -116(%rsp), %edx
.l444_24:
    testl %eax, %eax
    movl %edx, %eax
    cvtsi2sd %rax, %xmm3
    setns %dl
    mulsd .l444_26(%rip), %xmm3
    movl -112(%rsp), %eax
    cvtsi2sd %rax, %xmm2
    mulsd .l444_27(%rip), %xmm2
    movl -108(%rsp), %eax
    movapd %xmm3, %xmm1
    addsd %xmm2, %xmm1
    movapd %xmm1, %xmm4
    subsd %xmm3, %xmm4
    movapd %xmm1, %xmm5
    subsd %xmm4, %xmm5
    subsd %xmm5, %xmm3
    xorps %xmm5, %xmm5
    cvtsi2sd %rax, %xmm5
    mulsd .l444_28(%rip), %xmm5
    subsd %xmm4, %xmm2
    movl -104(%rsp), %eax
    cvtsi2sd %rax, %xmm6
    addsd %xmm3, %xmm2
    mulsd .l444_29(%rip), %xmm6
    movapd %xmm5, %xmm4
    addsd %xmm6, %xmm4
    movapd %xmm4, %xmm3
    subsd %xmm5, %xmm3
    movapd %xmm4, %xmm7
    subsd %xmm3, %xmm7
    subsd %xmm7, %xmm5
    subsd %xmm3, %xmm6
    addsd %xmm5, %xmm6
    addsd %xmm2, %xmm6
    movapd %xmm1, %xmm2
    addsd %xmm4, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm1, %xmm3
    movapd %xmm2, %xmm5
    subsd %xmm3, %xmm5
    subsd %xmm5, %xmm1
    subsd %xmm3, %xmm4
    addsd %xmm1, %xmm4
    addsd %xmm6, %xmm4
    movapd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    subsd %xmm3, %xmm2
    addsd %xmm4, %xmm2
    movsd .l444_30(%rip), %xmm4
    movapd %xmm3, %xmm1
    mulsd %xmm4, %xmm1
    movsd .l444_10(%rip), %xmm5
    mulsd %xmm3, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm3, %xmm6
    subsd %xmm6, %xmm5
    movapd %xmm3, %xmm6
    subsd %xmm5, %xmm6
    movsd .l444_31(%rip), %xmm7
    movapd %xmm5, %xmm8
    mulsd %xmm7, %xmm8
    subsd %xmm1, %xmm8
    movsd .l444_32(%rip), %xmm9
    mulsd %xmm9, %xmm5
    subsd %xmm5, %xmm8
    mulsd %xmm6, %xmm7
    addsd %xmm8, %xmm7
    mulsd %xmm9, %xmm6
    subsd %xmm6, %xmm7
    mulsd .l444_33(%rip), %xmm3
    mulsd %xmm4, %xmm2
    addsd %xmm3, %xmm2
    addsd %xmm7, %xmm2
    movapd %xmm1, %xmm3
    addsd %xmm2, %xmm3
    subsd %xmm3, %xmm1
    addsd %xmm2, %xmm1
    movl %ecx, %eax
    negl %eax
    xorpd %xmm2, %xmm2
    ucomisd %xmm0, %xmm2
    seta %sil
    cmovbel %ecx, %eax
    xorb %dl, %sil
    jne .l444_34
    movapd .l444_13(%rip), %xmm0
    xorpd %xmm0, %xmm3
    xorpd %xmm0, %xmm1
.l444_34:
    movsd %xmm3, (%rdi)
    movsd %xmm1, 8(%rdi)
.l444_14:
    andl $3, %eax
    retq
    .section .rodata
    .balign 16
.l444_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l444_1:
    .quad 0x3fe921fb54442d18
.l444_3:
    .quad 0x4130000000000000
.l444_5:
    .quad 0x3fe45f306dc9c883
.l444_6:
    .quad 0x3fe0000000000000
.l444_7:
    .quad 0xbff921fb54400000
.l444_8:
    .quad 0xbdd0b4611a600000
.l444_9:
    .quad 0x3ba3198a2e037073
.l444_10:
    .quad 0x41a0000002000000
.l444_11:
    .quad 0x3ba3198a30000000
.l444_12:
    .quad 0x39efc8f8d0000000
.l444_13:
    .quad 0x8000000000000000, 0x8000000000000000
.l444_26:
    .quad 0x3df0000000000000
.l444_27:
    .quad 0x3bf0000000000000
.l444_28:
    .quad 0x39f0000000000000
.l444_29:
    .quad 0x37f0000000000000
.l444_30:
    .quad 0x3ff921fb54442d18
.l444_31:
    .quad 0x3ff921fb58000000
.l444_32:
    .quad 0x3e4dde9740000000
.l444_33:
    .quad 0x3c91a62633145c07
    .balign 4

__lasm_sin:
    movapd %xmm0, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l445_0(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l445_1(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l445_2(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l445_3(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l445_4(%rip), %xmm3
    movapd %xmm2, %xmm4
    mulsd %xmm2, %xmm3
    addsd .l445_5(%rip), %xmm3
    mulsd %xmm0, %xmm4
    mulsd %xmm2, %xmm3
    addsd .l445_6(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l445_7(%rip), %xmm3
    mulsd %xmm4, %xmm3
    mulsd .l445_8(%rip), %xmm2
    addsd .l445_9(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd %xmm3, %xmm2
    addsd %xmm2, %xmm0
    retq
    .section .rodata
    .balign 8
.l445_0:
    .quad 0x3ce952c77030ad4a
.l445_1:
    .quad 0xbd6ae7f3e733b81f
.l445_2:
    .quad 0x3de6124613a86d09
.l445_3:
    .quad 0xbe5ae64567f544e4
.l445_4:
    .quad 0x3ec71de3a556c734
.l445_5:
    .quad 0xbf2a01a01a01a01a
.l445_6:
    .quad 0x3f81111111111111
.l445_7:
    .quad 0xbfc5555555555555
.l445_8:
    .quad 0xbfe0000000000000
.l445_9:
    .quad 0x3ff0000000000000
    .balign 4

__lasm_cos:
    movapd %xmm0, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l446_0(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l446_1(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l446_2(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l446_3(%rip), %xmm3
    mulsd %xmm0, %xmm1
    mulsd %xmm2, %xmm3
    addsd .l446_4(%rip), %xmm3
    movapd %xmm2, %xmm0
    mulsd %xmm2, %xmm3
    addsd .l446_5(%rip), %xmm3
    mulsd %xmm2, %xmm0
    mulsd %xmm2, %xmm3
    addsd .l446_6(%rip), %xmm3
    mulsd %xmm0, %xmm3
    mulsd .l446_7(%rip), %xmm2
    movsd .l446_8(%rip), %xmm0
    movapd %xmm2, %xmm4
    addsd %xmm0, %xmm4
    subsd %xmm4, %xmm0
    addsd %xmm2, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm1, %xmm0
    addsd %xmm4, %xmm0
    retq
    .section .rodata
    .balign 8
.l446_0:
    .quad 0x3d2ae7f3e733b81f
.l446_1:
    .quad 0xbda93974a8c07c9d
.l446_2:
    .quad 0x3e21eed8eff8d898
.l446_3:
    .quad 0xbe927e4fb7789f5c
.l446_4:
    .quad 0x3efa01a01a01a01a
.l446_5:
    .quad 0xbf56c16c16c16c17
.l446_6:
    .quad 0x3fa5555555555555
.l446_7:
    .quad 0xbfe0000000000000
.l446_8:
    .quad 0x3ff0000000000000
    .balign 4

sin:
    movapd .l447_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l447_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l447_2
    movsd .l447_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    ja .l447_4
    pushq %r14
    pushq %rbx
    subq $24, %rsp
    leaq 8(%rsp), %r14
    movq %r14, %rdi
    callq __lasm_quarters
    movl %eax, %ebx
    movsd (%r14), %xmm0
    movsd 8(%r14), %xmm1
    testb $1, %bl
    jne .l447_5
    callq __lasm_sin
    jmp .l447_6
.l447_2:
    movapd %xmm0, %xmm1
    cmpunordsd %xmm0, %xmm1
    andpd %xmm1, %xmm0
    movsd .l447_7(%rip), %xmm2
    andnpd %xmm2, %xmm1
    orpd %xmm1, %xmm0
    retq
.l447_5:
    callq __lasm_cos
.l447_6:
    cmpl $2, %ebx
    jb .l447_8
    xorpd .l447_9(%rip), %xmm0
.l447_8:
    addq $24, %rsp
    popq %rbx
    popq %r14
.l447_4:
    retq
    .section .rodata
    .balign 16
.l447_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l447_1:
    .quad 0x7ff0000000000000
.l447_3:
    .quad 0x3e40000000000000
.l447_7:
    .quad 0x7ff8000000000000
.l447_9:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

cos:
    movapd %xmm0, %xmm1
    movapd .l448_0(%rip), %xmm0
    andpd %xmm1, %xmm0
    movsd .l448_1(%rip), %xmm2
    ucomisd %xmm0, %xmm2
    jbe .l448_2
    pushq %rbp
    pushq %rbx
    subq $24, %rsp
    leaq 8(%rsp), %rbx
    movapd %xmm1, %xmm0
    movq %rbx, %rdi
    callq __lasm_quarters
    leal 1(%rax), %ebp
    movsd (%rbx), %xmm0
    movsd 8(%rbx), %xmm1
    testb $1, %al
    jne .l448_3
    callq __lasm_cos
    jmp .l448_4
.l448_2:
    movapd %xmm1, %xmm0
    cmpunordsd %xmm1, %xmm0
    andpd %xmm0, %xmm1
    movsd .l448_5(%rip), %xmm2
    andnpd %xmm2, %xmm0
    orpd %xmm1, %xmm0
    retq
.l448_3:
    callq __lasm_sin
.l448_4:
    testb $2, %bpl
    je .l448_6
    xorps .l448_7(%rip), %xmm0
.l448_6:
    addq $24, %rsp
    popq %rbx
    popq %rbp
    retq
    .section .rodata
    .balign 16
.l448_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l448_1:
    .quad 0x7ff0000000000000
.l448_5:
    .quad 0x7ff8000000000000
.l448_7:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

sincos:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $72, %rsp
    movq %rsi, %rbx
    movq %rdi, %r14
    movapd .l449_0(%rip), %xmm2
    andpd %xmm0, %xmm2
    movsd .l449_1(%rip), %xmm1
    ucomisd %xmm2, %xmm1
    jbe .l449_2
    leaq 56(%rsp), %r15
    movapd %xmm0, 32(%rsp)
    movq %r15, %rdi
    movapd %xmm2, 16(%rsp)
    callq __lasm_quarters
    movl %eax, %ebp
    movsd .l449_3(%rip), %xmm0
    ucomisd 16(%rsp), %xmm0
    movsd (%r15), %xmm0
    movsd 8(%r15), %xmm1
    ja .l449_4
    movsd %xmm0, 16(%rsp)
    movsd 16(%rsp), %xmm0
    movsd %xmm1, 8(%rsp)
    movsd 8(%rsp), %xmm1
    callq __lasm_sin
    movsd 8(%rsp), %xmm1
    movaps %xmm0, 32(%rsp)
    movsd 16(%rsp), %xmm0
.l449_4:
    callq __lasm_cos
    testb $1, %bpl
    je .l449_5
    movapd %xmm0, %xmm1
    movapd 32(%rsp), %xmm2
    jmp .l449_6
.l449_2:
    movapd %xmm0, %xmm2
    cmpunordsd %xmm0, %xmm2
    andpd %xmm2, %xmm0
    movsd .l449_7(%rip), %xmm1
    andnpd %xmm1, %xmm2
    orpd %xmm0, %xmm2
    movlpd %xmm2, (%rbx)
    movlpd %xmm2, (%r14)
    jmp .l449_8
.l449_5:
    movapd 32(%rsp), %xmm1
    movapd %xmm0, %xmm2
.l449_6:
    movapd .l449_9(%rip), %xmm0
    cmpl $2, %ebp
    jb .l449_10
    xorpd %xmm0, %xmm1
.l449_10:
    movsd %xmm1, (%r14)
    incl %ebp
    testb $2, %bpl
    je .l449_11
    xorpd %xmm0, %xmm2
.l449_11:
    movsd %xmm2, (%rbx)
.l449_8:
    addq $72, %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
    .balign 16
.l449_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l449_1:
    .quad 0x7ff0000000000000
.l449_3:
    .quad 0x3e40000000000000
.l449_7:
    .quad 0x7ff8000000000000
.l449_9:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

tan:
    movapd .l450_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l450_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l450_2
    movsd .l450_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    ja .l450_4
    pushq %rbx
    subq $16, %rsp
    movq %rsp, %rbx
    movq %rbx, %rdi
    callq __lasm_quarters
    movsd (%rbx), %xmm0
    movapd %xmm0, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l450_5(%rip), %xmm1
    movapd %xmm0, %xmm5
    mulsd %xmm1, %xmm5
    movapd %xmm5, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm5
    movapd %xmm0, %xmm3
    subsd %xmm5, %xmm3
    movapd %xmm5, %xmm7
    mulsd %xmm5, %xmm7
    subsd %xmm2, %xmm7
    movapd %xmm5, %xmm4
    mulsd %xmm3, %xmm4
    addsd %xmm4, %xmm7
    addsd %xmm4, %xmm7
    movsd .l450_6(%rip), %xmm4
    mulsd %xmm2, %xmm4
    addsd .l450_7(%rip), %xmm4
    movapd %xmm0, %xmm6
    mulsd %xmm2, %xmm4
    addsd .l450_8(%rip), %xmm4
    mulsd %xmm2, %xmm6
    mulsd %xmm2, %xmm4
    addsd .l450_9(%rip), %xmm4
    mulsd %xmm2, %xmm4
    addsd .l450_10(%rip), %xmm4
    mulsd %xmm2, %xmm4
    addsd .l450_11(%rip), %xmm4
    mulsd %xmm2, %xmm4
    movapd %xmm2, %xmm8
    mulsd %xmm1, %xmm8
    movapd %xmm8, %xmm9
    subsd %xmm2, %xmm9
    subsd %xmm9, %xmm8
    movapd %xmm2, %xmm9
    movapd %xmm2, %xmm10
    subsd %xmm8, %xmm10
    movapd %xmm5, %xmm11
    mulsd %xmm8, %xmm11
    mulsd %xmm3, %xmm8
    mulsd %xmm10, %xmm5
    mulsd %xmm3, %xmm10
    mulsd %xmm3, %xmm3
    addsd .l450_12(%rip), %xmm4
    addsd %xmm7, %xmm3
    mulsd %xmm6, %xmm4
    subsd %xmm6, %xmm11
    addsd %xmm11, %xmm8
    addsd %xmm8, %xmm5
    addsd %xmm5, %xmm10
    xorpd %xmm11, %xmm11
    mulsd %xmm11, %xmm9
    movapd %xmm0, %xmm5
    mulsd %xmm3, %xmm5
    addsd %xmm9, %xmm5
    addsd %xmm10, %xmm5
    movapd %xmm6, %xmm7
    addsd %xmm5, %xmm7
    subsd %xmm7, %xmm6
    addsd %xmm5, %xmm6
    movsd .l450_13(%rip), %xmm8
    movapd %xmm7, %xmm12
    divsd %xmm8, %xmm12
    movapd %xmm12, %xmm9
    mulsd %xmm8, %xmm9
    movapd %xmm12, %xmm5
    mulsd %xmm1, %xmm5
    movapd %xmm5, %xmm10
    subsd %xmm12, %xmm10
    subsd %xmm10, %xmm5
    movapd %xmm12, %xmm13
    subsd %xmm5, %xmm13
    movapd %xmm5, %xmm10
    mulsd %xmm8, %xmm10
    subsd %xmm9, %xmm10
    mulsd %xmm11, %xmm5
    addsd %xmm10, %xmm5
    movapd %xmm13, %xmm10
    mulsd %xmm8, %xmm10
    addsd %xmm5, %xmm10
    movapd %xmm2, %xmm5
    mulsd %xmm2, %xmm4
    mulsd %xmm11, %xmm13
    addsd %xmm10, %xmm13
    movsd 8(%rbx), %xmm10
    subsd %xmm9, %xmm7
    subsd %xmm13, %xmm7
    addsd %xmm6, %xmm7
    movapd %xmm12, %xmm6
    mulsd %xmm11, %xmm6
    subsd %xmm6, %xmm7
    divsd %xmm8, %xmm7
    movapd %xmm12, %xmm13
    addsd %xmm7, %xmm13
    subsd %xmm13, %xmm12
    addsd %xmm7, %xmm12
    movsd .l450_14(%rip), %xmm8
    mulsd %xmm8, %xmm5
    movapd %xmm4, %xmm6
    addsd %xmm13, %xmm6
    movapd %xmm6, %xmm7
    subsd %xmm13, %xmm7
    movapd %xmm6, %xmm9
    subsd %xmm7, %xmm9
    subsd %xmm9, %xmm13
    movsd .l450_15(%rip), %xmm9
    subsd %xmm7, %xmm4
    movapd %xmm5, %xmm7
    addsd %xmm9, %xmm7
    addsd %xmm13, %xmm4
    addsd %xmm11, %xmm12
    addsd %xmm4, %xmm12
    movapd %xmm6, %xmm11
    addsd %xmm12, %xmm11
    subsd %xmm11, %xmm6
    addsd %xmm12, %xmm6
    movapd %xmm0, %xmm4
    addsd %xmm11, %xmm4
    movapd %xmm4, %xmm12
    subsd %xmm0, %xmm12
    movapd %xmm0, %xmm13
    mulsd %xmm10, %xmm0
    mulsd %xmm7, %xmm10
    addsd %xmm10, %xmm6
    movapd %xmm4, %xmm10
    subsd %xmm12, %xmm10
    subsd %xmm10, %xmm13
    movsd .l450_16(%rip), %xmm10
    mulsd %xmm2, %xmm10
    addsd .l450_17(%rip), %xmm10
    subsd %xmm12, %xmm11
    mulsd %xmm2, %xmm10
    addsd .l450_18(%rip), %xmm10
    addsd %xmm13, %xmm11
    mulsd %xmm2, %xmm10
    addsd %xmm6, %xmm11
    movapd %xmm4, %xmm6
    addsd %xmm11, %xmm6
    subsd %xmm6, %xmm4
    addsd .l450_19(%rip), %xmm10
    addsd %xmm11, %xmm4
    mulsd %xmm2, %xmm10
    addsd .l450_20(%rip), %xmm10
    mulsd %xmm2, %xmm10
    addsd .l450_21(%rip), %xmm10
    mulsd %xmm2, %xmm10
    mulsd %xmm2, %xmm2
    addsd .l450_22(%rip), %xmm10
    mulsd %xmm2, %xmm10
    movsd .l450_23(%rip), %xmm2
    addsd %xmm7, %xmm2
    subsd %xmm2, %xmm5
    subsd %xmm7, %xmm2
    addsd %xmm9, %xmm2
    addsd %xmm5, %xmm2
    mulsd %xmm8, %xmm3
    subsd %xmm0, %xmm3
    addsd %xmm2, %xmm3
    movapd %xmm7, %xmm0
    addsd %xmm10, %xmm0
    movapd %xmm0, %xmm5
    subsd %xmm7, %xmm5
    subsd %xmm5, %xmm10
    subsd %xmm0, %xmm5
    addsd %xmm7, %xmm5
    addsd %xmm10, %xmm5
    addsd %xmm3, %xmm5
    movapd %xmm0, %xmm2
    addsd %xmm5, %xmm2
    subsd %xmm2, %xmm0
    addsd %xmm5, %xmm0
    testb $1, %al
    jne .l450_24
    movapd %xmm6, %xmm3
    divsd %xmm2, %xmm3
    movapd %xmm2, %xmm5
    mulsd %xmm3, %xmm5
    movapd %xmm3, %xmm7
    mulsd %xmm1, %xmm7
    mulsd %xmm2, %xmm1
    movapd %xmm7, %xmm8
    subsd %xmm3, %xmm8
    subsd %xmm8, %xmm7
    movapd %xmm1, %xmm8
    subsd %xmm2, %xmm8
    subsd %xmm8, %xmm1
    movapd %xmm3, %xmm8
    subsd %xmm7, %xmm8
    movapd %xmm2, %xmm9
    subsd %xmm1, %xmm9
    movapd %xmm1, %xmm10
    mulsd %xmm7, %xmm10
    subsd %xmm5, %xmm10
    mulsd %xmm9, %xmm7
    addsd %xmm10, %xmm7
    mulsd %xmm8, %xmm1
    addsd %xmm7, %xmm1
    mulsd %xmm8, %xmm9
    addsd %xmm1, %xmm9
    subsd %xmm5, %xmm6
    subsd %xmm9, %xmm6
    addsd %xmm6, %xmm4
    mulsd %xmm3, %xmm0
    subsd %xmm0, %xmm4
    divsd %xmm2, %xmm4
    addsd %xmm3, %xmm4
    movapd %xmm4, %xmm0
    jmp .l450_25
.l450_2:
    movapd %xmm0, %xmm1
    cmpunordsd %xmm0, %xmm1
    andpd %xmm1, %xmm0
    movsd .l450_26(%rip), %xmm2
    andnpd %xmm2, %xmm1
    orpd %xmm1, %xmm0
    retq
.l450_24:
    movapd %xmm2, %xmm3
    divsd %xmm6, %xmm3
    movapd %xmm6, %xmm5
    mulsd %xmm3, %xmm5
    movapd %xmm3, %xmm7
    mulsd %xmm1, %xmm7
    mulsd %xmm6, %xmm1
    movapd %xmm7, %xmm8
    subsd %xmm3, %xmm8
    subsd %xmm8, %xmm7
    movapd %xmm1, %xmm8
    subsd %xmm6, %xmm8
    subsd %xmm8, %xmm1
    movapd %xmm3, %xmm8
    subsd %xmm7, %xmm8
    movapd %xmm6, %xmm9
    subsd %xmm1, %xmm9
    movapd %xmm1, %xmm10
    mulsd %xmm7, %xmm10
    subsd %xmm5, %xmm10
    mulsd %xmm9, %xmm7
    addsd %xmm10, %xmm7
    mulsd %xmm8, %xmm1
    addsd %xmm7, %xmm1
    mulsd %xmm8, %xmm9
    addsd %xmm1, %xmm9
    subsd %xmm5, %xmm2
    subsd %xmm9, %xmm2
    addsd %xmm2, %xmm0
    mulsd %xmm3, %xmm4
    subsd %xmm4, %xmm0
    divsd %xmm6, %xmm0
    addsd %xmm3, %xmm0
    xorpd .l450_27(%rip), %xmm0
.l450_25:
    addq $16, %rsp
    popq %rbx
.l450_4:
    retq
    .section .rodata
    .balign 16
.l450_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l450_1:
    .quad 0x7ff0000000000000
.l450_3:
    .quad 0x3e40000000000000
.l450_5:
    .quad 0x41a0000002000000
.l450_6:
    .quad 0x3ce952c77030ad4a
.l450_7:
    .quad 0xbd6ae7f3e733b81f
.l450_8:
    .quad 0x3de6124613a86d09
.l450_9:
    .quad 0xbe5ae64567f544e4
.l450_10:
    .quad 0x3ec71de3a556c734
.l450_11:
    .quad 0xbf2a01a01a01a01a
.l450_12:
    .quad 0x3f81111111111111
.l450_13:
    .quad 0xc018000000000000
.l450_14:
    .quad 0xbfe0000000000000
.l450_15:
    .quad 0x3ff0000000000000
.l450_16:
    .quad 0x3d2ae7f3e733b81f
.l450_17:
    .quad 0xbda93974a8c07c9d
.l450_18:
    .quad 0x3e21eed8eff8d898
.l450_19:
    .quad 0xbe927e4fb7789f5c
.l450_20:
    .quad 0x3efa01a01a01a01a
.l450_21:
    .quad 0xbf56c16c16c16c17
.l450_22:
    .quad 0x3fa5555555555555
.l450_23:
    .quad 0xbff0000000000000
.l450_26:
    .quad 0x7ff8000000000000
.l450_27:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

__lasm_atan:
    ucomisd .l451_0(%rip), %xmm0
    jbe .l451_1
    movsd .l451_0(%rip), %xmm4
    movapd %xmm4, %xmm3
    divsd %xmm0, %xmm3
    movapd %xmm3, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l451_2(%rip), %xmm5
    movapd %xmm3, %xmm6
    mulsd %xmm5, %xmm6
    mulsd %xmm0, %xmm5
    movapd %xmm6, %xmm7
    subsd %xmm3, %xmm7
    subsd %xmm7, %xmm6
    movapd %xmm5, %xmm7
    subsd %xmm0, %xmm7
    subsd %xmm7, %xmm5
    movapd %xmm3, %xmm7
    subsd %xmm6, %xmm7
    movapd %xmm0, %xmm8
    subsd %xmm5, %xmm8
    movapd %xmm5, %xmm9
    mulsd %xmm6, %xmm9
    subsd %xmm2, %xmm9
    mulsd %xmm8, %xmm6
    addsd %xmm9, %xmm6
    mulsd %xmm7, %xmm5
    addsd %xmm6, %xmm5
    mulsd %xmm7, %xmm8
    addsd %xmm5, %xmm8
    subsd %xmm2, %xmm4
    subsd %xmm8, %xmm4
    mulsd %xmm3, %xmm1
    subsd %xmm1, %xmm4
    divsd %xmm0, %xmm4
    movapd %xmm3, %xmm2
    addsd %xmm4, %xmm2
    subsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm3, %xmm1
    jmp .l451_3
.l451_1:
    movapd %xmm0, %xmm2
.l451_3:
    movsd .l451_4(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l451_5(%rip), %xmm3
    cvttsd2si %xmm3, %eax
    testl %eax, %eax
    je .l451_6
    xorps %xmm6, %xmm6
    cvtsi2sd %eax, %xmm6
    mulsd .l451_7(%rip), %xmm6
    movapd .l451_8(%rip), %xmm4
    xorpd %xmm6, %xmm4
    movapd %xmm2, %xmm3
    subsd %xmm6, %xmm3
    movapd %xmm3, %xmm5
    subsd %xmm2, %xmm5
    movapd %xmm3, %xmm7
    subsd %xmm5, %xmm7
    movapd %xmm2, %xmm8
    subsd %xmm7, %xmm8
    subsd %xmm5, %xmm4
    addsd %xmm8, %xmm4
    xorpd %xmm7, %xmm7
    mulsd %xmm6, %xmm2
    mulsd %xmm1, %xmm6
    addsd %xmm7, %xmm1
    addsd %xmm4, %xmm1
    movapd %xmm3, %xmm4
    addsd %xmm1, %xmm4
    subsd %xmm4, %xmm3
    addsd %xmm1, %xmm3
    movsd .l451_0(%rip), %xmm1
    movapd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    movsd .l451_9(%rip), %xmm8
    addsd %xmm5, %xmm8
    subsd %xmm8, %xmm2
    subsd %xmm5, %xmm8
    addsd %xmm1, %xmm8
    addsd %xmm2, %xmm8
    addsd %xmm7, %xmm6
    addsd %xmm8, %xmm6
    movapd %xmm5, %xmm2
    addsd %xmm6, %xmm2
    subsd %xmm2, %xmm5
    addsd %xmm6, %xmm5
    movapd %xmm4, %xmm1
    divsd %xmm2, %xmm1
    movapd %xmm2, %xmm6
    mulsd %xmm1, %xmm6
    movsd .l451_2(%rip), %xmm7
    movapd %xmm1, %xmm8
    mulsd %xmm7, %xmm8
    mulsd %xmm2, %xmm7
    movapd %xmm8, %xmm9
    subsd %xmm1, %xmm9
    subsd %xmm9, %xmm8
    movapd %xmm7, %xmm9
    subsd %xmm2, %xmm9
    subsd %xmm9, %xmm7
    movapd %xmm1, %xmm9
    subsd %xmm8, %xmm9
    movapd %xmm2, %xmm10
    subsd %xmm7, %xmm10
    movapd %xmm7, %xmm11
    mulsd %xmm8, %xmm11
    subsd %xmm6, %xmm11
    mulsd %xmm10, %xmm8
    addsd %xmm11, %xmm8
    mulsd %xmm9, %xmm7
    addsd %xmm8, %xmm7
    mulsd %xmm9, %xmm10
    addsd %xmm7, %xmm10
    subsd %xmm6, %xmm4
    subsd %xmm10, %xmm4
    addsd %xmm3, %xmm4
    mulsd %xmm1, %xmm5
    subsd %xmm5, %xmm4
    divsd %xmm2, %xmm4
    movapd %xmm1, %xmm2
    addsd %xmm4, %xmm2
    subsd %xmm2, %xmm1
    addsd %xmm4, %xmm1
.l451_6:
    cltq
    shlq $4, %rax
    ucomisd .l451_0(%rip), %xmm0
    movapd %xmm2, %xmm0
    mulsd %xmm2, %xmm0
    movsd .l451_10(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l451_11(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l451_12(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l451_13(%rip), %xmm3
    movapd %xmm2, %xmm4
    mulsd %xmm0, %xmm3
    addsd .l451_14(%rip), %xmm3
    mulsd %xmm0, %xmm4
    mulsd %xmm4, %xmm3
    addsd %xmm1, %xmm3
    movsd __lasm_atan_table(%rax), %xmm0
    movapd %xmm2, %xmm4
    addsd %xmm3, %xmm4
    subsd %xmm4, %xmm2
    addsd %xmm3, %xmm2
    movapd %xmm0, %xmm1
    addsd %xmm4, %xmm1
    movapd %xmm1, %xmm3
    subsd %xmm0, %xmm3
    movapd %xmm1, %xmm5
    subsd %xmm3, %xmm5
    subsd %xmm5, %xmm0
    subsd %xmm3, %xmm4
    addsd %xmm0, %xmm4
    addsd __lasm_atan_table+8(%rax), %xmm2
    addsd %xmm4, %xmm2
    movapd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    jbe .l451_15
    movapd .l451_8(%rip), %xmm2
    xorpd %xmm0, %xmm2
    movsd .l451_16(%rip), %xmm3
    movsd .l451_17(%rip), %xmm4
    subsd %xmm1, %xmm4
    movapd %xmm3, %xmm1
    subsd %xmm0, %xmm1
    movsd .l451_18(%rip), %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm2
    subsd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    addsd %xmm2, %xmm0
    addsd %xmm0, %xmm4
    movapd %xmm1, %xmm0
    addsd %xmm4, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm4, %xmm1
.l451_15:
    retq
    .section .rodata
    .balign 8
.l451_0:
    .quad 0x3ff0000000000000
.l451_2:
    .quad 0x41a0000002000000
.l451_4:
    .quad 0x4030000000000000
.l451_5:
    .quad 0x3fe0000000000000
.l451_7:
    .quad 0x3fb0000000000000
    .balign 16
.l451_8:
    .quad 0x8000000000000000, 0x8000000000000000
.l451_9:
    .quad 0xbff0000000000000
.l451_10:
    .quad 0xbfb745d1745d1746
.l451_11:
    .quad 0x3fbc71c71c71c71c
.l451_12:
    .quad 0xbfc2492492492492
.l451_13:
    .quad 0x3fc999999999999a
.l451_14:
    .quad 0xbfd5555555555555
.l451_16:
    .quad 0x3ff921fb54442d18
.l451_17:
    .quad 0x3c91a62633145c07
.l451_18:
    .quad 0xbff921fb54442d18
    .balign 4

atan:
    movapd %xmm0, %xmm2
    ucomisd %xmm0, %xmm0
    jp .l452_0
    movapd .l452_1(%rip), %xmm0
    andpd %xmm2, %xmm0
    movsd .l452_2(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    ja .l452_0
    ucomisd .l452_3(%rip), %xmm0
    jbe .l452_4
    andpd .l452_5(%rip), %xmm2
    orpd .l452_6(%rip), %xmm2
.l452_0:
    movapd %xmm2, %xmm0
    retq
.l452_4:
    subq $24, %rsp
    xorpd %xmm1, %xmm1
    movapd %xmm2, (%rsp)
    callq __lasm_atan
    andpd .l452_1(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l452_5(%rip), %xmm1
    orpd %xmm1, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l452_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l452_2:
    .quad 0x3e40000000000000
.l452_3:
    .quad 0x43b0000000000000
.l452_5:
    .quad 0x8000000000000000, 0x8000000000000000
.l452_6:
    .quad 0x3ff921fb54442d18, 0x3ff921fb54442d18
    .balign 4

atan2:
    pushq %rbx
    subq $16, %rsp
    movapd %xmm0, %xmm6
    ucomisd %xmm0, %xmm1
    jp .l453_0
    movq %xmm1, %rbx
    xorpd %xmm0, %xmm0
    ucomisd %xmm0, %xmm6
    jne .l453_1
    jp .l453_1
    testq %rbx, %rbx
    jns .l453_2
.l453_3:
    andpd .l453_4(%rip), %xmm6
    orpd .l453_5(%rip), %xmm6
    jmp .l453_2
.l453_1:
    ucomisd %xmm0, %xmm1
    jne .l453_6
    jp .l453_6
    andpd .l453_4(%rip), %xmm6
    orpd .l453_7(%rip), %xmm6
    jmp .l453_2
.l453_6:
    movapd .l453_8(%rip), %xmm0
    movapd %xmm6, %xmm2
    andpd %xmm0, %xmm2
    andpd %xmm1, %xmm0
    ucomisd .l453_9(%rip), %xmm2
    jae .l453_10
    ucomisd .l453_9(%rip), %xmm0
    jae .l453_10
    ucomisd .l453_11(%rip), %xmm2
    ja .l453_12
    ucomisd .l453_11(%rip), %xmm0
    ja .l453_12
    movsd .l453_13(%rip), %xmm3
    ucomisd %xmm2, %xmm3
    ja .l453_14
    ucomisd %xmm0, %xmm3
    jbe .l453_15
.l453_14:
    movsd .l453_11(%rip), %xmm3
    jmp .l453_16
.l453_10:
    movsd .l453_9(%rip), %xmm3
    xorl %eax, %eax
    ucomisd %xmm3, %xmm0
    setb %al
    movapd %xmm3, %xmm0
    cmpnlesd %xmm2, %xmm0
    movsd .l453_17(,%rax,8), %xmm1
    andnpd %xmm1, %xmm0
    movapd %xmm0, %xmm1
    jb .l453_18
    movsd .l453_19(%rip), %xmm1
.l453_18:
    ucomisd %xmm3, %xmm2
    jae .l453_20
    movsd .l453_21(%rip), %xmm1
.l453_20:
    testq %rbx, %rbx
    js .l453_22
    movapd %xmm0, %xmm1
.l453_22:
    andpd .l453_8(%rip), %xmm1
    andpd .l453_4(%rip), %xmm6
    orpd %xmm1, %xmm6
    jmp .l453_2
.l453_12:
    movsd .l453_23(%rip), %xmm3
.l453_16:
    mulsd %xmm3, %xmm2
    mulsd %xmm3, %xmm0
.l453_15:
    movsd .l453_24(%rip), %xmm3
    mulsd %xmm0, %xmm3
    ucomisd %xmm2, %xmm3
    jbe .l453_25
    testq %rbx, %rbx
    js .l453_3
    divsd %xmm1, %xmm6
.l453_2:
    movapd %xmm6, %xmm0
.l453_26:
    addq $16, %rsp
    popq %rbx
    retq
.l453_25:
    movsd .l453_27(%rip), %xmm1
    mulsd %xmm0, %xmm1
    ucomisd %xmm1, %xmm2
    jbe .l453_28
    movsd .l453_29(%rip), %xmm1
    movsd .l453_30(%rip), %xmm0
    jmp .l453_31
.l453_28:
    movapd %xmm2, %xmm1
    divsd %xmm0, %xmm1
    movapd %xmm0, %xmm3
    mulsd %xmm1, %xmm3
    movsd .l453_32(%rip), %xmm4
    movapd %xmm1, %xmm5
    mulsd %xmm4, %xmm5
    mulsd %xmm0, %xmm4
    movapd %xmm6, (%rsp)
    movapd %xmm5, %xmm6
    subsd %xmm1, %xmm6
    subsd %xmm6, %xmm5
    movapd %xmm4, %xmm6
    subsd %xmm0, %xmm6
    subsd %xmm6, %xmm4
    movapd %xmm1, %xmm6
    subsd %xmm5, %xmm6
    movapd %xmm0, %xmm7
    subsd %xmm4, %xmm7
    movapd %xmm4, %xmm8
    mulsd %xmm5, %xmm8
    subsd %xmm3, %xmm8
    mulsd %xmm7, %xmm5
    addsd %xmm8, %xmm5
    mulsd %xmm6, %xmm4
    addsd %xmm5, %xmm4
    mulsd %xmm6, %xmm7
    addsd %xmm4, %xmm7
    subsd %xmm3, %xmm2
    subsd %xmm7, %xmm2
    xorpd %xmm3, %xmm3
    addsd %xmm3, %xmm2
    mulsd %xmm1, %xmm3
    subsd %xmm3, %xmm2
    divsd %xmm0, %xmm2
    movapd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    callq __lasm_atan
    movapd (%rsp), %xmm6
.l453_31:
    testq %rbx, %rbx
    jns .l453_33
    movapd .l453_4(%rip), %xmm2
    xorpd %xmm0, %xmm2
    movsd .l453_21(%rip), %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movsd .l453_34(%rip), %xmm5
    addsd %xmm4, %xmm5
    subsd %xmm5, %xmm2
    subsd %xmm4, %xmm5
    addsd %xmm3, %xmm5
    addsd %xmm2, %xmm5
    movsd .l453_35(%rip), %xmm0
    subsd %xmm1, %xmm0
    addsd %xmm5, %xmm0
    addsd %xmm4, %xmm0
.l453_33:
    andpd .l453_4(%rip), %xmm6
    andpd .l453_8(%rip), %xmm0
    orpd %xmm6, %xmm0
    jmp .l453_26
.l453_0:
    addsd %xmm1, %xmm6
    jmp .l453_2
    .section .rodata
.l453_4:
    .quad 0x8000000000000000, 0x8000000000000000
.l453_5:
    .quad 0x400921fb54442d18, 0x400921fb54442d18
.l453_7:
    .quad 0x3ff921fb54442d18, 0x3ff921fb54442d18
    .balign 16
.l453_8:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l453_9:
    .quad 0x7ff0000000000000
.l453_11:
    .quad 0x5f30000000000000
.l453_13:
    .quad 0x26f0000000000000
.l453_17:
    .quad 0x3fe921fb54442d18, 0x3ff921fb54442d18
.l453_19:
    .quad 0x4002d97c7f3321d2
.l453_21:
    .quad 0x400921fb54442d18
.l453_23:
    .quad 0x1a70000000000000
.l453_24:
    .quad 0x3c30000000000000
.l453_27:
    .quad 0x43b0000000000000
.l453_29:
    .quad 0x3c91a62633145c07
.l453_30:
    .quad 0x3ff921fb54442d18
.l453_32:
    .quad 0x41a0000002000000
.l453_34:
    .quad 0xc00921fb54442d18
.l453_35:
    .quad 0x3ca1a62633145c07
    .balign 4

asin:
    movapd %xmm0, %xmm8
    movapd .l454_0(%rip), %xmm2
    andpd %xmm0, %xmm2
    movsd .l454_1(%rip), %xmm1
    ucomisd %xmm2, %xmm1
    jae .l454_2
    movapd %xmm8, %xmm0
    cmpunordsd %xmm8, %xmm0
    andpd %xmm0, %xmm8
    movsd .l454_3(%rip), %xmm1
    andnpd %xmm1, %xmm0
    orpd %xmm0, %xmm8
    jmp .l454_4
.l454_2:
    movsd .l454_5(%rip), %xmm0
    ucomisd %xmm2, %xmm0
    jbe .l454_6
.l454_4:
    movapd %xmm8, %xmm0
    retq
.l454_6:
    movapd %xmm8, %xmm3
    mulsd %xmm8, %xmm3
    movsd .l454_7(%rip), %xmm0
    mulsd %xmm2, %xmm0
    movapd %xmm0, %xmm4
    subsd %xmm2, %xmm4
    subsd %xmm4, %xmm0
    movapd %xmm2, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm0, %xmm5
    mulsd %xmm0, %xmm5
    subsd %xmm3, %xmm5
    mulsd %xmm4, %xmm0
    addsd %xmm0, %xmm5
    addsd %xmm0, %xmm5
    mulsd %xmm4, %xmm4
    addsd %xmm5, %xmm4
    movapd %xmm1, %xmm0
    subsd %xmm3, %xmm0
    xorpd .l454_8(%rip), %xmm3
    movsd .l454_9(%rip), %xmm5
    addsd %xmm0, %xmm5
    subsd %xmm5, %xmm3
    subsd %xmm0, %xmm5
    addsd %xmm1, %xmm5
    addsd %xmm3, %xmm5
    xorpd %xmm1, %xmm1
    xorpd %xmm6, %xmm6
    subsd %xmm4, %xmm6
    addsd %xmm5, %xmm6
    movapd %xmm0, %xmm3
    addsd %xmm6, %xmm3
    subsd %xmm3, %xmm0
    addsd %xmm6, %xmm0
    ucomisd %xmm1, %xmm3
    jne .l454_10
    jnp .l454_11
.l454_10:
    xorps %xmm1, %xmm1
    sqrtsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l454_7(%rip), %xmm5
    mulsd %xmm1, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm1, %xmm6
    subsd %xmm6, %xmm5
    movapd %xmm1, %xmm6
    subsd %xmm5, %xmm6
    movapd %xmm5, %xmm7
    mulsd %xmm5, %xmm7
    subsd %xmm4, %xmm7
    mulsd %xmm6, %xmm5
    addsd %xmm5, %xmm7
    addsd %xmm5, %xmm7
    mulsd %xmm6, %xmm6
    addsd %xmm7, %xmm6
    subsd %xmm4, %xmm3
    subsd %xmm6, %xmm3
    addsd %xmm3, %xmm0
    movapd %xmm1, %xmm3
    addsd %xmm1, %xmm3
    divsd %xmm3, %xmm0
    movapd %xmm1, %xmm3
    addsd %xmm0, %xmm3
    subsd %xmm3, %xmm1
    addsd %xmm1, %xmm0
.l454_11:
    subq $24, %rsp
    movsd .l454_12(%rip), %xmm1
    mulsd %xmm3, %xmm1
    ucomisd %xmm1, %xmm2
    jbe .l454_13
    movsd .l454_14(%rip), %xmm0
    jmp .l454_15
.l454_13:
    movapd %xmm2, %xmm1
    divsd %xmm3, %xmm1
    movapd %xmm3, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l454_7(%rip), %xmm5
    movapd %xmm1, %xmm6
    mulsd %xmm5, %xmm6
    mulsd %xmm3, %xmm5
    movapd %xmm6, %xmm7
    subsd %xmm1, %xmm7
    subsd %xmm7, %xmm6
    movapd %xmm5, %xmm7
    subsd %xmm3, %xmm7
    subsd %xmm7, %xmm5
    movapd %xmm1, %xmm7
    subsd %xmm6, %xmm7
    movapd %xmm8, (%rsp)
    movapd %xmm3, %xmm8
    subsd %xmm5, %xmm8
    movapd %xmm5, %xmm9
    mulsd %xmm6, %xmm9
    subsd %xmm4, %xmm9
    mulsd %xmm8, %xmm6
    addsd %xmm9, %xmm6
    mulsd %xmm7, %xmm5
    addsd %xmm6, %xmm5
    mulsd %xmm7, %xmm8
    addsd %xmm5, %xmm8
    subsd %xmm4, %xmm2
    subsd %xmm8, %xmm2
    mulsd %xmm1, %xmm0
    subsd %xmm0, %xmm2
    divsd %xmm3, %xmm2
    movapd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    callq __lasm_atan
    movapd (%rsp), %xmm8
.l454_15:
    andpd .l454_8(%rip), %xmm8
    andpd .l454_0(%rip), %xmm0
    orpd %xmm8, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l454_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l454_1:
    .quad 0x3ff0000000000000
.l454_3:
    .quad 0x7ff8000000000000
.l454_5:
    .quad 0x3e40000000000000
.l454_7:
    .quad 0x41a0000002000000
.l454_8:
    .quad 0x8000000000000000, 0x8000000000000000
.l454_9:
    .quad 0xbff0000000000000
.l454_12:
    .quad 0x43b0000000000000
.l454_14:
    .quad 0x3ff921fb54442d18
    .balign 4

acos:
    subq $24, %rsp
    movapd %xmm0, %xmm10
    movapd .l455_0(%rip), %xmm0
    andpd %xmm10, %xmm0
    movsd .l455_1(%rip), %xmm5
    ucomisd %xmm0, %xmm5
    jae .l455_2
    movapd %xmm10, %xmm0
    cmpunordsd %xmm10, %xmm0
    andpd %xmm0, %xmm10
    movsd .l455_3(%rip), %xmm1
    andnpd %xmm1, %xmm0
    orpd %xmm10, %xmm0
    jmp .l455_4
.l455_2:
    movsd .l455_5(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l455_6
    movsd .l455_7(%rip), %xmm0
    jmp .l455_4
.l455_6:
    ucomisd .l455_8(%rip), %xmm0
    jbe .l455_9
    movapd .l455_10(%rip), %xmm4
    xorpd %xmm0, %xmm4
    movapd %xmm5, %xmm2
    subsd %xmm0, %xmm2
    movsd .l455_11(%rip), %xmm1
    movapd %xmm2, %xmm3
    addsd %xmm1, %xmm3
    subsd %xmm3, %xmm4
    subsd %xmm2, %xmm3
    addsd %xmm5, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm0, %xmm4
    addsd %xmm5, %xmm4
    addsd %xmm4, %xmm1
    movapd %xmm0, %xmm6
    subsd %xmm1, %xmm6
    subsd %xmm4, %xmm1
    addsd %xmm5, %xmm1
    addsd %xmm6, %xmm1
    movsd .l455_12(%rip), %xmm5
    movapd %xmm2, %xmm6
    mulsd %xmm5, %xmm6
    movapd %xmm6, %xmm8
    subsd %xmm2, %xmm8
    movapd %xmm2, %xmm7
    mulsd %xmm2, %xmm1
    mulsd %xmm4, %xmm2
    mulsd %xmm4, %xmm5
    subsd %xmm8, %xmm6
    movapd %xmm5, %xmm8
    subsd %xmm4, %xmm8
    subsd %xmm8, %xmm5
    subsd %xmm6, %xmm7
    movapd %xmm4, %xmm8
    subsd %xmm5, %xmm8
    movapd %xmm6, %xmm9
    mulsd %xmm5, %xmm9
    subsd %xmm2, %xmm9
    mulsd %xmm8, %xmm6
    addsd %xmm9, %xmm6
    mulsd %xmm7, %xmm5
    addsd %xmm6, %xmm5
    mulsd %xmm7, %xmm8
    addsd %xmm5, %xmm8
    mulsd %xmm3, %xmm4
    addsd %xmm1, %xmm4
    addsd %xmm8, %xmm4
    movapd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    subsd %xmm3, %xmm2
    addsd %xmm4, %xmm2
    jmp .l455_13
.l455_9:
    movapd %xmm10, %xmm1
    mulsd %xmm10, %xmm1
    movsd .l455_12(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movapd %xmm2, %xmm4
    mulsd %xmm2, %xmm4
    subsd %xmm1, %xmm4
    mulsd %xmm3, %xmm2
    addsd %xmm2, %xmm4
    addsd %xmm2, %xmm4
    mulsd %xmm3, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm5, %xmm2
    subsd %xmm1, %xmm2
    xorpd .l455_10(%rip), %xmm1
    movsd .l455_11(%rip), %xmm4
    addsd %xmm2, %xmm4
    subsd %xmm4, %xmm1
    subsd %xmm2, %xmm4
    addsd %xmm5, %xmm4
    addsd %xmm1, %xmm4
    xorpd %xmm1, %xmm1
    subsd %xmm3, %xmm1
    addsd %xmm4, %xmm1
    movapd %xmm2, %xmm3
    addsd %xmm1, %xmm3
    subsd %xmm3, %xmm2
    addsd %xmm1, %xmm2
.l455_13:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm3
    jne .l455_14
    jnp .l455_15
.l455_14:
    xorps %xmm1, %xmm1
    sqrtsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l455_12(%rip), %xmm5
    mulsd %xmm1, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm1, %xmm6
    subsd %xmm6, %xmm5
    movapd %xmm1, %xmm6
    subsd %xmm5, %xmm6
    movapd %xmm5, %xmm7
    mulsd %xmm5, %xmm7
    subsd %xmm4, %xmm7
    mulsd %xmm6, %xmm5
    addsd %xmm5, %xmm7
    addsd %xmm5, %xmm7
    mulsd %xmm6, %xmm6
    addsd %xmm7, %xmm6
    subsd %xmm4, %xmm3
    subsd %xmm6, %xmm3
    addsd %xmm3, %xmm2
    movapd %xmm1, %xmm3
    addsd %xmm1, %xmm3
    divsd %xmm3, %xmm2
    movapd %xmm1, %xmm3
    addsd %xmm2, %xmm3
    subsd %xmm3, %xmm1
    addsd %xmm1, %xmm2
.l455_15:
    movsd .l455_16(%rip), %xmm1
    mulsd %xmm0, %xmm1
    ucomisd %xmm1, %xmm3
    jbe .l455_17
    movsd .l455_18(%rip), %xmm1
    movsd .l455_7(%rip), %xmm0
    jmp .l455_19
.l455_17:
    movapd %xmm3, %xmm1
    divsd %xmm0, %xmm1
    movapd %xmm0, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l455_12(%rip), %xmm5
    movapd %xmm1, %xmm6
    mulsd %xmm5, %xmm6
    mulsd %xmm0, %xmm5
    movapd %xmm6, %xmm7
    subsd %xmm1, %xmm7
    subsd %xmm7, %xmm6
    movapd %xmm5, %xmm7
    subsd %xmm0, %xmm7
    subsd %xmm7, %xmm5
    movapd %xmm1, %xmm7
    subsd %xmm6, %xmm7
    movapd %xmm0, %xmm8
    subsd %xmm5, %xmm8
    movapd %xmm5, %xmm9
    mulsd %xmm6, %xmm9
    subsd %xmm4, %xmm9
    mulsd %xmm8, %xmm6
    addsd %xmm9, %xmm6
    mulsd %xmm7, %xmm5
    addsd %xmm6, %xmm5
    mulsd %xmm7, %xmm8
    addsd %xmm5, %xmm8
    subsd %xmm4, %xmm3
    subsd %xmm8, %xmm3
    addsd %xmm3, %xmm2
    movsd .l455_20(%rip), %xmm3
    mulsd %xmm1, %xmm3
    addsd %xmm2, %xmm3
    divsd %xmm0, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    movapd %xmm10, (%rsp)
    callq __lasm_atan
    movapd (%rsp), %xmm10
.l455_19:
    xorpd %xmm2, %xmm2
    ucomisd %xmm10, %xmm2
    jbe .l455_4
    movapd .l455_10(%rip), %xmm2
    xorpd %xmm0, %xmm2
    movsd .l455_21(%rip), %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movsd .l455_22(%rip), %xmm5
    addsd %xmm4, %xmm5
    subsd %xmm5, %xmm2
    subsd %xmm4, %xmm5
    addsd %xmm3, %xmm5
    addsd %xmm2, %xmm5
    movsd .l455_23(%rip), %xmm0
    subsd %xmm1, %xmm0
    addsd %xmm5, %xmm0
    addsd %xmm4, %xmm0
.l455_4:
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l455_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l455_1:
    .quad 0x3ff0000000000000
.l455_3:
    .quad 0x7ff8000000000000
.l455_5:
    .quad 0x3c30000000000000
.l455_7:
    .quad 0x3ff921fb54442d18
.l455_8:
    .quad 0x3fe0000000000000
.l455_10:
    .quad 0x8000000000000000, 0x8000000000000000
.l455_11:
    .quad 0xbff0000000000000
.l455_12:
    .quad 0x41a0000002000000
.l455_16:
    .quad 0x43b0000000000000
.l455_18:
    .quad 0x3c91a62633145c07
.l455_20:
    .quad 0x8000000000000000
.l455_21:
    .quad 0x400921fb54442d18
.l455_22:
    .quad 0xc00921fb54442d18
.l455_23:
    .quad 0x3ca1a62633145c07
    .balign 4

hypot:
    movapd %xmm0, %xmm2
    movapd .l456_0(%rip), %xmm4
    movapd %xmm0, %xmm3
    andpd %xmm4, %xmm3
    movsd .l456_1(%rip), %xmm0
    ucomisd %xmm0, %xmm3
    jae .l456_2
    andpd %xmm1, %xmm4
    ucomisd .l456_1(%rip), %xmm4
    jae .l456_2
    ucomisd %xmm1, %xmm2
    jp .l456_3
    movapd %xmm3, %xmm1
    minsd %xmm4, %xmm1
    movapd %xmm4, %xmm2
    maxsd %xmm3, %xmm2
    movsd .l456_4(%rip), %xmm0
    mulsd %xmm2, %xmm0
    ucomisd %xmm1, %xmm0
    jae .l456_3
    ucomisd .l456_5(%rip), %xmm2
    jbe .l456_6
    movsd .l456_7(%rip), %xmm0
    mulsd %xmm0, %xmm2
    mulsd %xmm0, %xmm1
    movsd .l456_8(%rip), %xmm0
    jmp .l456_9
.l456_3:
    addsd %xmm4, %xmm3
    movapd %xmm3, %xmm0
    retq
.l456_6:
    movsd .l456_10(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l456_11
    movsd .l456_8(%rip), %xmm0
    mulsd %xmm0, %xmm2
    mulsd %xmm0, %xmm1
    movsd .l456_7(%rip), %xmm0
    jmp .l456_9
.l456_11:
    movsd .l456_12(%rip), %xmm0
.l456_9:
    movapd %xmm2, %xmm3
    mulsd %xmm2, %xmm3
    movsd .l456_13(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm2, %xmm6
    subsd %xmm6, %xmm5
    subsd %xmm5, %xmm2
    movapd %xmm5, %xmm6
    mulsd %xmm5, %xmm6
    subsd %xmm3, %xmm6
    mulsd %xmm2, %xmm5
    addsd %xmm5, %xmm6
    addsd %xmm5, %xmm6
    mulsd %xmm2, %xmm2
    addsd %xmm6, %xmm2
    movapd %xmm1, %xmm5
    mulsd %xmm1, %xmm5
    mulsd %xmm1, %xmm4
    movapd %xmm4, %xmm6
    subsd %xmm1, %xmm6
    subsd %xmm6, %xmm4
    subsd %xmm4, %xmm1
    movapd %xmm4, %xmm6
    mulsd %xmm4, %xmm6
    subsd %xmm5, %xmm6
    mulsd %xmm1, %xmm4
    addsd %xmm4, %xmm6
    addsd %xmm4, %xmm6
    mulsd %xmm1, %xmm1
    addsd %xmm6, %xmm1
    addsd %xmm2, %xmm1
    movapd %xmm5, %xmm4
    addsd %xmm3, %xmm4
    movapd %xmm4, %xmm2
    subsd %xmm3, %xmm2
    subsd %xmm2, %xmm5
    subsd %xmm4, %xmm2
    addsd %xmm3, %xmm2
    addsd %xmm5, %xmm2
    addsd %xmm1, %xmm2
    movapd %xmm4, %xmm1
    addsd %xmm2, %xmm1
    xorpd %xmm3, %xmm3
    ucomisd %xmm3, %xmm1
    jne .l456_14
    jnp .l456_15
.l456_14:
    subsd %xmm1, %xmm4
    addsd %xmm4, %xmm2
    xorps %xmm3, %xmm3
    sqrtsd %xmm1, %xmm3
    movapd %xmm3, %xmm4
    mulsd %xmm3, %xmm4
    movsd .l456_13(%rip), %xmm5
    mulsd %xmm3, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm3, %xmm6
    subsd %xmm6, %xmm5
    movapd %xmm3, %xmm6
    subsd %xmm5, %xmm6
    movapd %xmm5, %xmm7
    mulsd %xmm5, %xmm7
    subsd %xmm4, %xmm7
    mulsd %xmm6, %xmm5
    addsd %xmm5, %xmm7
    addsd %xmm5, %xmm7
    mulsd %xmm6, %xmm6
    addsd %xmm7, %xmm6
    subsd %xmm4, %xmm1
    subsd %xmm6, %xmm1
    addsd %xmm2, %xmm1
    movapd %xmm3, %xmm2
    addsd %xmm3, %xmm2
    divsd %xmm2, %xmm1
    addsd %xmm3, %xmm1
.l456_15:
    mulsd %xmm1, %xmm0
.l456_2:
    retq
    .section .rodata
    .balign 16
.l456_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l456_1:
    .quad 0x7ff0000000000000
.l456_4:
    .quad 0x3c30000000000000
.l456_5:
    .quad 0x5f30000000000000
.l456_7:
    .quad 0x1a70000000000000
.l456_8:
    .quad 0x6570000000000000
.l456_10:
    .quad 0x26f0000000000000
.l456_12:
    .quad 0x3ff0000000000000
.l456_13:
    .quad 0x41a0000002000000
    .balign 4

hypotf:
    cvtss2sd %xmm0, %xmm2
    movaps .l457_0(%rip), %xmm3
    andps %xmm2, %xmm3
    movss .l457_1(%rip), %xmm0
    ucomisd .l457_2(%rip), %xmm3
    jb .l457_3
.l457_4:
    retq
.l457_3:
    cvtss2sd %xmm1, %xmm1
    movaps .l457_0(%rip), %xmm3
    andps %xmm1, %xmm3
    ucomisd .l457_2(%rip), %xmm3
    jae .l457_4
    mulsd %xmm2, %xmm2
    mulsd %xmm1, %xmm1
    addsd %xmm2, %xmm1
    xorps %xmm0, %xmm0
    sqrtsd %xmm1, %xmm0
    cvtsd2ss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 16
.l457_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 4
.l457_1:
    .long 0x7f800000
    .balign 8
.l457_2:
    .quad 0x7ff0000000000000
    .balign 4

fmod:
    movapd %xmm0, %xmm4
    ucomisd %xmm1, %xmm0
    jp .l458_0
    movapd .l458_1(%rip), %xmm2
    andpd %xmm4, %xmm2
    ucomisd .l458_2(%rip), %xmm2
    movsd .l458_3(%rip), %xmm0
    jae .l458_4
    xorpd %xmm3, %xmm3
    ucomisd %xmm3, %xmm1
    jne .l458_5
    jnp .l458_4
.l458_5:
    andpd .l458_1(%rip), %xmm1
    movsd .l458_2(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l458_6
    movq %xmm2, %rax
    movq %xmm1, %rdx
    cmpq %rax, %rdx
    ja .l458_6
    movabsq $4503599627370495, %rsi
    movq %xmm4, %r9
    shrq $52, %rax
    movq %rdx, %r8
    shrq $52, %r8
    andq %rsi, %r9
    cmpl $2, %eax
    movl $1, %edi
    movl $1, %ecx
    cmovael %eax, %ecx
    testq %rax, %rax
    leaq 1(%r9,%rsi), %rax
    cmoveq %r9, %rax
    cmpl $2, %r8d
    cmovael %r8d, %edi
    leaq -1(%rax), %r9
.l458_7:
    cmpq %rsi, %r9
    jae .l458_8
    decl %ecx
    leaq -1(,%rax,2), %r9
    addq %rax, %rax
    jmp .l458_7
.l458_8:
    andq %rsi, %rdx
    testl %r8d, %r8d
    je .l458_9
    addq %rdx, %rsi
    incq %rsi
    jmp .l458_10
.l458_9:
    leaq (%rdx,%rdx), %rsi
    decl %edi
    shrq $51, %rdx
    movq %rsi, %rdx
    je .l458_9
.l458_10:
    cmpl %ecx, %edi
    jle .l458_11
.l458_6:
    movapd %xmm4, %xmm0
    retq
.l458_11:
    subq $24, %rsp
    xorl %edx, %edx
    cmpq %rsi, %rax
    cmovaeq %rsi, %rdx
    subq %rdx, %rax
    movl %edi, %edx
    subl %ecx, %edx
    movaps %xmm4, (%rsp)
    je .l458_12
.l458_13:
    addq %rax, %rax
    cmpq %rsi, %rax
    jb .l458_14
    movq %rsi, %rcx
    jmp .l458_15
.l458_14:
    xorl %ecx, %ecx
.l458_15:
    subq %rcx, %rax
    incl %edx
    jne .l458_13
.l458_12:
    movq %rax, %xmm0
    punpckldq .l458_16(%rip), %xmm0
    subpd .l458_17(%rip), %xmm0
    haddpd %xmm0, %xmm0
    addl $-1075, %edi
    callq scalbn
    movapd (%rsp), %xmm1
    andpd .l458_18(%rip), %xmm1
    orpd .l458_19(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movapd %xmm1, %xmm0
    addq $24, %rsp
.l458_4:
    retq
.l458_0:
    addsd %xmm1, %xmm4
    jmp .l458_6
    .section .rodata
    .balign 16
.l458_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l458_2:
    .quad 0x7ff0000000000000
.l458_3:
    .quad 0x7ff8000000000000
.l458_16:
    .long 1127219200, 1160773632, 0, 0
.l458_17:
    .quad 0x4330000000000000, 0x4530000000000000
.l458_18:
    .quad 0x8000000000000000, 0x8000000000000000
.l458_19:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
    .balign 4

remquo:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $40, %rsp
    movq %rdi, %rbx
    movapd %xmm0, %xmm5
    ucomisd %xmm1, %xmm0
    movq %xmm0, %r14
    jp .l459_0
    movapd .l459_1(%rip), %xmm2
    movapd %xmm5, %xmm4
    andpd %xmm2, %xmm4
    xorl %r15d, %r15d
    ucomisd .l459_2(%rip), %xmm4
    movsd .l459_3(%rip), %xmm0
    jae .l459_4
    xorpd %xmm3, %xmm3
    ucomisd %xmm3, %xmm1
    jne .l459_5
    jnp .l459_4
.l459_5:
    andpd %xmm1, %xmm2
    movsd .l459_2(%rip), %xmm0
    ucomisd %xmm2, %xmm0
    jbe .l459_6
    movabsq $4503599627370495, %rcx
    movq %xmm2, %rsi
    movq %xmm4, %rax
    shrq $52, %rax
    movq %rsi, %r8
    shrq $52, %r8
    movq %r14, %r9
    andq %rcx, %r9
    cmpl $2, %eax
    movl $1, %edi
    movl $1, %edx
    cmovael %eax, %edx
    testq %rax, %rax
    leaq 1(%r9,%rcx), %rax
    cmoveq %r9, %rax
    cmpl $2, %r8d
    cmovael %r8d, %edi
    leaq -1(%rax), %r9
.l459_7:
    cmpq %rcx, %r9
    jae .l459_8
    decl %edx
    leaq -1(,%rax,2), %r9
    addq %rax, %rax
    jmp .l459_7
.l459_8:
    andq %rcx, %rsi
    testl %r8d, %r8d
    je .l459_9
    addq %rsi, %rcx
    incq %rcx
    jmp .l459_10
.l459_9:
    leaq (%rsi,%rsi), %rcx
    decl %edi
    shrq $51, %rsi
    movq %rcx, %rsi
    je .l459_9
.l459_10:
    cmpl %edx, %edi
    jle .l459_11
    movapd %xmm4, %xmm0
    addsd %xmm4, %xmm0
    ucomisd %xmm2, %xmm0
    jbe .l459_6
    incl %edx
    cmpl %edi, %edx
    jl .l459_6
    andpd .l459_12(%rip), %xmm5
    orpd .l459_13(%rip), %xmm5
    subsd %xmm2, %xmm4
    mulsd %xmm5, %xmm4
    movl $1, %r15d
    movapd %xmm4, %xmm0
    jmp .l459_4
.l459_11:
    xorl %r8d, %r8d
    xorl %r15d, %r15d
    cmpq %rcx, %rax
    setae %sil
    cmovaeq %rcx, %r8
    movb %sil, %r15b
    subq %r8, %rax
    movl %edi, %r8d
    subl %edx, %r8d
    movapd %xmm1, (%rsp)
    movapd %xmm5, 16(%rsp)
    je .l459_14
.l459_15:
    addq %rax, %rax
    xorl %esi, %esi
    cmpq %rcx, %rax
    setae %sil
    leal (%rsi,%r15,2), %r15d
    movl $0, %edx
    cmovaeq %rcx, %rdx
    subq %rdx, %rax
    incl %r8d
    jne .l459_15
.l459_14:
    leaq (%rax,%rax), %rdx
    cmpq %rcx, %rdx
    seta %dl
    sete %bpl
    andb %sil, %bpl
    orb %dl, %bpl
    subq %rax, %rcx
    testb %bpl, %bpl
    cmoveq %rax, %rcx
    movq %rcx, %xmm0
    punpckldq .l459_16(%rip), %xmm0
    subpd .l459_17(%rip), %xmm0
    haddpd %xmm0, %xmm0
    addl $-1075, %edi
    callq scalbn
    movzbl %bpl, %eax
    movapd .l459_12(%rip), %xmm1
    movapd 16(%rsp), %xmm2
    andpd %xmm1, %xmm2
    orpd .l459_13(%rip), %xmm2
    testb %bpl, %bpl
    je .l459_18
    xorpd %xmm1, %xmm0
.l459_18:
    movaps (%rsp), %xmm1
    addl %eax, %r15d
    mulsd %xmm0, %xmm2
    andl $7, %r15d
    movapd %xmm2, %xmm0
    jmp .l459_4
.l459_0:
    addsd %xmm1, %xmm5
    xorl %r15d, %r15d
.l459_6:
    movapd %xmm5, %xmm0
.l459_4:
    movq %xmm1, %rax
    movl %r15d, %ecx
    negl %ecx
    xorq %r14, %rax
    cmovnsl %r15d, %ecx
    movl %ecx, (%rbx)
    addq $40, %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
    .balign 16
.l459_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l459_2:
    .quad 0x7ff0000000000000
.l459_3:
    .quad 0x7ff8000000000000
.l459_12:
    .quad 0x8000000000000000, 0x8000000000000000
.l459_13:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l459_16:
    .long 1127219200, 1160773632, 0, 0
.l459_17:
    .quad 0x4330000000000000, 0x4530000000000000
    .balign 4

remainder:
    pushq %rax
    leaq 4(%rsp), %rdi
    callq remquo
    popq %rax
    retq

drem:
    pushq %rax
    leaq 4(%rsp), %rdi
    callq remquo
    popq %rax
    retq

frexp:
    movl $0, (%rdi)
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jne .l462_0
    jp .l462_0
.l462_1:
    retq
.l462_0:
    movapd .l462_2(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l462_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l462_1
    movsd .l462_4(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l462_5
    mulsd .l462_6(%rip), %xmm0
.l462_5:
    movq %xmm0, %rax
    movq %rax, %rcx
    shrq $52, %rcx
    andl $2047, %ecx
    leal -1076(%rcx), %edx
    addl $-1022, %ecx
    ucomisd %xmm1, %xmm2
    cmoval %edx, %ecx
    movl %ecx, (%rdi)
    movabsq $-9218868437227405313, %rcx
    andq %rax, %rcx
    movabsq $4602678819172646912, %rax
    orq %rcx, %rax
    movq %rax, %xmm0
    retq
    .section .rodata
    .balign 16
.l462_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l462_3:
    .quad 0x7ff0000000000000
.l462_4:
    .quad 0x0010000000000000
.l462_6:
    .quad 0x4350000000000000
    .balign 4

frexpf:
    movl $0, (%rdi)
    xorps %xmm1, %xmm1
    ucomiss %xmm1, %xmm0
    jne .l463_0
    jp .l463_0
.l463_1:
    retq
.l463_0:
    cvtss2sd %xmm0, %xmm2
    movaps .l463_2(%rip), %xmm1
    andps %xmm2, %xmm1
    movsd .l463_3(%rip), %xmm3
    ucomisd %xmm1, %xmm3
    jbe .l463_1
    movsd .l463_4(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l463_5
    mulsd .l463_6(%rip), %xmm2
.l463_5:
    movq %xmm2, %rax
    movq %rax, %rcx
    shrq $52, %rcx
    andl $2047, %ecx
    leal -1076(%rcx), %edx
    addl $-1022, %ecx
    ucomisd %xmm1, %xmm0
    cmoval %edx, %ecx
    movl %ecx, (%rdi)
    movabsq $-9218868437227405313, %rcx
    andq %rax, %rcx
    movabsq $4602678819172646912, %rax
    orq %rcx, %rax
    movq %rax, %xmm0
    cvtsd2ss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 16
.l463_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l463_3:
    .quad 0x7ff0000000000000
.l463_4:
    .quad 0x0010000000000000
.l463_6:
    .quad 0x4350000000000000
    .balign 4

ilogb:
    movl $-2147483648, %eax
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jne .l464_0
    jp .l464_0
    retq
.l464_0:
    movapd .l464_1(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l464_2(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l464_3
    movsd .l464_4(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l464_5
    mulsd .l464_6(%rip), %xmm0
.l464_5:
    movq %xmm0, %rax
    shrq $52, %rax
    andl $2047, %eax
    leal -1077(%rax), %ecx
    addl $-1023, %eax
    ucomisd %xmm1, %xmm2
    cmoval %ecx, %eax
    retq
.l464_3:
    xorl %eax, %eax
    ucomisd %xmm0, %xmm0
    setp %al
    addl $2147483647, %eax
    retq
    .section .rodata
    .balign 16
.l464_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l464_2:
    .quad 0x7ff0000000000000
.l464_4:
    .quad 0x0010000000000000
.l464_6:
    .quad 0x4350000000000000
    .balign 4

ilogbf:
    movl $-2147483648, %eax
    xorps %xmm1, %xmm1
    ucomiss %xmm1, %xmm0
    jne .l465_0
    jp .l465_0
    retq
.l465_0:
    cvtss2sd %xmm0, %xmm2
    movaps .l465_1(%rip), %xmm1
    andps %xmm2, %xmm1
    movsd .l465_2(%rip), %xmm3
    ucomisd %xmm1, %xmm3
    jbe .l465_3
    movsd .l465_4(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l465_5
    mulsd .l465_6(%rip), %xmm2
.l465_5:
    movq %xmm2, %rax
    shrq $52, %rax
    andl $2047, %eax
    leal -1077(%rax), %ecx
    addl $-1023, %eax
    ucomisd %xmm1, %xmm0
    cmoval %ecx, %eax
    retq
.l465_3:
    xorl %eax, %eax
    ucomiss %xmm0, %xmm0
    setp %al
    addl $2147483647, %eax
    retq
    .section .rodata
    .balign 16
.l465_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l465_2:
    .quad 0x7ff0000000000000
.l465_4:
    .quad 0x0010000000000000
.l465_6:
    .quad 0x4350000000000000
    .balign 4

logb:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jne .l466_0
    jp .l466_0
    movsd .l466_1(%rip), %xmm0
    retq
.l466_0:
    movapd .l466_2(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l466_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l466_4
    movsd .l466_5(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l466_6
    mulsd .l466_7(%rip), %xmm0
.l466_6:
    movq %xmm0, %rax
    shrq $52, %rax
    andl $2047, %eax
    leal -1077(%rax), %ecx
    addl $-1023, %eax
    ucomisd %xmm1, %xmm2
    cmoval %ecx, %eax
    xorps %xmm0, %xmm0
    cvtsi2sd %eax, %xmm0
    retq
.l466_4:
    mulsd %xmm0, %xmm0
    retq
    .section .rodata
    .balign 8
.l466_1:
    .quad 0xfff0000000000000
    .balign 16
.l466_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l466_3:
    .quad 0x7ff0000000000000
.l466_5:
    .quad 0x0010000000000000
.l466_7:
    .quad 0x4350000000000000
    .balign 4

logbf:
    xorps %xmm1, %xmm1
    ucomiss %xmm1, %xmm0
    jne .l467_0
    jp .l467_0
    movsd .l467_1(%rip), %xmm0
    jmp .l467_2
.l467_0:
    cvtss2sd %xmm0, %xmm0
    movaps .l467_3(%rip), %xmm1
    andps %xmm0, %xmm1
    movsd .l467_4(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l467_5
    movsd .l467_6(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l467_7
    mulsd .l467_8(%rip), %xmm0
.l467_7:
    movq %xmm0, %rax
    shrq $52, %rax
    andl $2047, %eax
    leal -1077(%rax), %ecx
    addl $-1023, %eax
    ucomisd %xmm1, %xmm2
    cmoval %ecx, %eax
    xorps %xmm0, %xmm0
    cvtsi2sd %eax, %xmm0
    jmp .l467_2
.l467_5:
    mulsd %xmm0, %xmm0
.l467_2:
    cvtsd2ss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 8
.l467_1:
    .quad 0xfff0000000000000
    .balign 16
.l467_3:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l467_4:
    .quad 0x7ff0000000000000
.l467_6:
    .quad 0x0010000000000000
.l467_8:
    .quad 0x4350000000000000
    .balign 4

modf:
    movapd .l468_0(%rip), %xmm2
    andpd %xmm0, %xmm2
    roundsd $11, %xmm0, %xmm3
    movapd %xmm2, %xmm1
    cmpltsd .l468_1(%rip), %xmm1
    andpd %xmm1, %xmm3
    andnpd %xmm0, %xmm1
    orpd %xmm3, %xmm1
    movlpd %xmm1, (%rdi)
    ucomisd %xmm0, %xmm0
    jp .l468_2
    ucomisd .l468_3(%rip), %xmm2
    jb .l468_4
    andpd .l468_5(%rip), %xmm0
    retq
.l468_4:
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    andpd .l468_0(%rip), %xmm2
    andpd .l468_5(%rip), %xmm0
    orpd %xmm2, %xmm0
.l468_2:
    retq
    .section .rodata
    .balign 16
.l468_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l468_1:
    .quad 0x4330000000000000
.l468_3:
    .quad 0x7ff0000000000000
.l468_5:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

modff:
    cvtss2sd %xmm0, %xmm1
    movaps .l469_0(%rip), %xmm3
    andps %xmm1, %xmm3
    roundsd $11, %xmm1, %xmm4
    movaps %xmm3, %xmm2
    cmpltsd .l469_1(%rip), %xmm2
    andpd %xmm2, %xmm4
    andnpd %xmm1, %xmm2
    orpd %xmm4, %xmm2
    ucomiss %xmm0, %xmm0
    jp .l469_2
    ucomisd .l469_3(%rip), %xmm3
    jb .l469_4
    andpd .l469_5(%rip), %xmm1
    jmp .l469_2
.l469_4:
    movapd %xmm1, %xmm0
    subsd %xmm2, %xmm0
    andpd .l469_0(%rip), %xmm0
    andpd .l469_5(%rip), %xmm1
    orpd %xmm0, %xmm1
.l469_2:
    xorps %xmm0, %xmm0
    cvtsd2ss %xmm1, %xmm0
    xorps %xmm1, %xmm1
    cvtsd2ss %xmm2, %xmm1
    movss %xmm1, (%rdi)
    retq
    .section .rodata
    .balign 16
.l469_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l469_1:
    .quad 0x4330000000000000
.l469_3:
    .quad 0x7ff0000000000000
.l469_5:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

copysign:
    andps .l470_0(%rip), %xmm1
    andps .l470_1(%rip), %xmm0
    orps %xmm1, %xmm0
    retq
    .section .rodata
    .balign 16
.l470_0:
    .quad 0x8000000000000000, 0x8000000000000000
.l470_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 4

copysignf:
    andps .l471_0(%rip), %xmm1
    andps .l471_1(%rip), %xmm0
    orps %xmm1, %xmm0
    retq
    .section .rodata
    .balign 16
.l471_0:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
.l471_1:
    .long 0x7fffffff, 0x7fffffff, 0x7fffffff, 0x7fffffff
    .balign 4

fdim:
    ucomisd %xmm1, %xmm0
    jp .l472_0
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    cmpltsd %xmm0, %xmm1
    andpd %xmm2, %xmm1
    movapd %xmm1, %xmm0
    retq
.l472_0:
    addsd %xmm1, %xmm0
    retq

fdimf:
    ucomiss %xmm1, %xmm0
    jp .l473_0
    movaps %xmm0, %xmm2
    subss %xmm1, %xmm2
    cmpltss %xmm0, %xmm1
    andps %xmm2, %xmm1
    movaps %xmm1, %xmm0
    retq
.l473_0:
    addss %xmm1, %xmm0
    retq

nextafter:
    ucomisd %xmm1, %xmm0
    jp .l474_0
    jne .l474_1
    jnp .l474_2
.l474_1:
    xorpd %xmm2, %xmm2
    ucomisd %xmm2, %xmm0
    jne .l474_3
    jp .l474_3
    andpd .l474_4(%rip), %xmm1
    orpd .l474_5(%rip), %xmm1
    jmp .l474_2
.l474_3:
    movq %xmm0, %rax
    cmpnltpd %xmm0, %xmm2
    cmpltpd %xmm1, %xmm0
    xorpd %xmm2, %xmm0
    movq %xmm0, %rcx
    notq %rcx
    orq $1, %rcx
    addq %rax, %rcx
    movq %rcx, %xmm1
.l474_2:
    movdqa %xmm1, %xmm0
    retq
.l474_0:
    addsd %xmm0, %xmm1
    jmp .l474_2
    .section .rodata
    .balign 16
.l474_4:
    .quad 0x8000000000000000, 0x8000000000000000
.l474_5:
    .quad 0x0000000000000001, 0x0000000000000001
    .balign 4

nextafterf:
    ucomiss %xmm1, %xmm0
    jp .l475_0
    jne .l475_1
    jnp .l475_2
.l475_1:
    xorps %xmm2, %xmm2
    ucomiss %xmm2, %xmm0
    jne .l475_3
    jp .l475_3
    andps .l475_4(%rip), %xmm1
    orps .l475_5(%rip), %xmm1
    jmp .l475_2
.l475_3:
    movd %xmm0, %eax
    cmpnltps %xmm0, %xmm2
    cmpltps %xmm1, %xmm0
    xorps %xmm2, %xmm0
    movd %xmm0, %ecx
    notl %ecx
    orl $1, %ecx
    addl %eax, %ecx
    movd %ecx, %xmm1
.l475_2:
    movdqa %xmm1, %xmm0
    retq
.l475_0:
    addss %xmm0, %xmm1
    jmp .l475_2
    .section .rodata
    .balign 16
.l475_4:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
.l475_5:
    .long 0x00000001, 0x00000001, 0x00000001, 0x00000001
    .balign 4

round:
    movapd .l476_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l476_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l476_2
    xorps %xmm2, %xmm2
    roundsd $11, %xmm0, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movapd .l476_0(%rip), %xmm1
    movapd .l476_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l476_4(%rip), %xmm4
    andpd %xmm1, %xmm3
    movsd .l476_5(%rip), %xmm5
    cmpnlesd %xmm3, %xmm5
    movsd .l476_6(%rip), %xmm3
    andpd %xmm5, %xmm3
    andnpd %xmm4, %xmm5
    orpd %xmm3, %xmm5
    addsd %xmm2, %xmm5
    andpd %xmm1, %xmm5
    andnpd %xmm0, %xmm1
    orpd %xmm5, %xmm1
    movapd %xmm1, %xmm0
.l476_2:
    retq
    .section .rodata
    .balign 16
.l476_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l476_1:
    .quad 0x4330000000000000
.l476_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l476_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l476_5:
    .quad 0x3fe0000000000000
.l476_6:
    .quad 0x8000000000000000
    .balign 4

roundf:
    cvtss2sd %xmm0, %xmm1
    movaps .l477_0(%rip), %xmm2
    andps %xmm1, %xmm2
    movsd .l477_1(%rip), %xmm3
    ucomisd %xmm2, %xmm3
    jbe .l477_2
    xorps %xmm2, %xmm2
    roundsd $11, %xmm1, %xmm2
    movapd %xmm1, %xmm3
    subsd %xmm2, %xmm3
    andpd .l477_0(%rip), %xmm3
    xorps %xmm0, %xmm0
    cvtsd2ss %xmm1, %xmm0
    andpd .l477_3(%rip), %xmm1
    orpd .l477_4(%rip), %xmm1
    movsd .l477_5(%rip), %xmm4
    cmpnlesd %xmm3, %xmm4
    movsd .l477_6(%rip), %xmm3
    andpd %xmm4, %xmm3
    andnpd %xmm1, %xmm4
    orpd %xmm3, %xmm4
    addsd %xmm2, %xmm4
    xorps %xmm1, %xmm1
    cvtsd2ss %xmm4, %xmm1
    andps .l477_7(%rip), %xmm1
    andps .l477_8(%rip), %xmm0
    orps %xmm1, %xmm0
.l477_2:
    retq
    .section .rodata
    .balign 16
.l477_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l477_1:
    .quad 0x4330000000000000
.l477_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l477_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l477_5:
    .quad 0x3fe0000000000000
.l477_6:
    .quad 0x8000000000000000
.l477_7:
    .long 0x7fffffff, 0x7fffffff, 0x7fffffff, 0x7fffffff
.l477_8:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
    .balign 4

roundeven:
    movapd .l478_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l478_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l478_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    andpd .l478_0(%rip), %xmm2
    ucomisd .l478_3(%rip), %xmm2
    ja .l478_4
    movsd .l478_3(%rip), %xmm3
    ucomisd %xmm3, %xmm2
    jne .l478_5
    jp .l478_5
    mulsd %xmm1, %xmm3
    xorps %xmm2, %xmm2
    roundsd $11, %xmm3, %xmm2
    ucomisd %xmm3, %xmm2
    jne .l478_4
    jnp .l478_5
.l478_4:
    movapd .l478_6(%rip), %xmm2
    andpd %xmm0, %xmm2
    orpd .l478_7(%rip), %xmm2
    addsd %xmm2, %xmm1
.l478_5:
    andpd .l478_6(%rip), %xmm0
    andpd .l478_0(%rip), %xmm1
    orpd %xmm0, %xmm1
    movapd %xmm1, %xmm0
.l478_2:
    retq
    .section .rodata
    .balign 16
.l478_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l478_1:
    .quad 0x4330000000000000
.l478_3:
    .quad 0x3fe0000000000000
.l478_6:
    .quad 0x8000000000000000, 0x8000000000000000
.l478_7:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
    .balign 4

roundevenf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq roundeven
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

nearbyint:
    jmp rint

floorf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq floor
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

ceilf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq ceil
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

truncf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq trunc
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

rintf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq rint
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

nearbyintf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq rint
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

lround:
    movapd .l486_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l486_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l486_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd .l486_0(%rip), %xmm3
    movapd .l486_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l486_4(%rip), %xmm4
    andpd %xmm3, %xmm2
    movsd .l486_5(%rip), %xmm5
    cmpnlesd %xmm2, %xmm5
    movsd .l486_6(%rip), %xmm2
    andpd %xmm5, %xmm2
    andnpd %xmm4, %xmm5
    orpd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    andpd %xmm3, %xmm5
    andnpd %xmm0, %xmm3
    orpd %xmm5, %xmm3
    movapd %xmm3, %xmm0
.l486_2:
    cvttsd2si %xmm0, %rax
    retq
    .section .rodata
    .balign 16
.l486_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l486_1:
    .quad 0x4330000000000000
.l486_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l486_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l486_5:
    .quad 0x3fe0000000000000
.l486_6:
    .quad 0x8000000000000000
    .balign 4

lroundf:
    cvtss2sd %xmm0, %xmm0
    movaps .l487_0(%rip), %xmm1
    andps %xmm0, %xmm1
    movsd .l487_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l487_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd .l487_0(%rip), %xmm3
    movapd .l487_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l487_4(%rip), %xmm4
    andpd %xmm3, %xmm2
    movsd .l487_5(%rip), %xmm5
    cmpnlesd %xmm2, %xmm5
    movsd .l487_6(%rip), %xmm2
    andpd %xmm5, %xmm2
    andnpd %xmm4, %xmm5
    orpd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    andpd %xmm3, %xmm5
    andnpd %xmm0, %xmm3
    orpd %xmm5, %xmm3
    movapd %xmm3, %xmm0
.l487_2:
    cvttsd2si %xmm0, %rax
    retq
    .section .rodata
    .balign 16
.l487_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l487_1:
    .quad 0x4330000000000000
.l487_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l487_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l487_5:
    .quad 0x3fe0000000000000
.l487_6:
    .quad 0x8000000000000000
    .balign 4

llround:
    movapd .l488_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l488_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l488_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd .l488_0(%rip), %xmm3
    movapd .l488_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l488_4(%rip), %xmm4
    andpd %xmm3, %xmm2
    movsd .l488_5(%rip), %xmm5
    cmpnlesd %xmm2, %xmm5
    movsd .l488_6(%rip), %xmm2
    andpd %xmm5, %xmm2
    andnpd %xmm4, %xmm5
    orpd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    andpd %xmm3, %xmm5
    andnpd %xmm0, %xmm3
    orpd %xmm5, %xmm3
    movapd %xmm3, %xmm0
.l488_2:
    cvttsd2si %xmm0, %rax
    retq
    .section .rodata
    .balign 16
.l488_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l488_1:
    .quad 0x4330000000000000
.l488_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l488_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l488_5:
    .quad 0x3fe0000000000000
.l488_6:
    .quad 0x8000000000000000
    .balign 4

llroundf:
    cvtss2sd %xmm0, %xmm0
    movaps .l489_0(%rip), %xmm1
    andps %xmm0, %xmm1
    movsd .l489_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l489_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd .l489_0(%rip), %xmm3
    movapd .l489_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l489_4(%rip), %xmm4
    andpd %xmm3, %xmm2
    movsd .l489_5(%rip), %xmm5
    cmpnlesd %xmm2, %xmm5
    movsd .l489_6(%rip), %xmm2
    andpd %xmm5, %xmm2
    andnpd %xmm4, %xmm5
    orpd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    andpd %xmm3, %xmm5
    andnpd %xmm0, %xmm3
    orpd %xmm5, %xmm3
    movapd %xmm3, %xmm0
.l489_2:
    cvttsd2si %xmm0, %rax
    retq
    .section .rodata
    .balign 16
.l489_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l489_1:
    .quad 0x4330000000000000
.l489_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l489_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l489_5:
    .quad 0x3fe0000000000000
.l489_6:
    .quad 0x8000000000000000
    .balign 4

lrintf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq rint
    cvttsd2si %xmm0, %rax
    popq %rcx
    retq

llrint:
    pushq %rax
    callq rint
    cvttsd2si %xmm0, %rax
    popq %rcx
    retq

llrintf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq rint
    cvttsd2si %xmm0, %rax
    popq %rcx
    retq

__powidf2:
    movapd %xmm0, %xmm1
    movl %edi, %eax
    negl %eax
    cmovsl %edi, %eax
    testb $1, %al
    je .l494_0
    movapd %xmm1, %xmm0
    jmp .l494_1
.l494_0:
    movsd .l494_2(%rip), %xmm0
.l494_1:
    cmpl $2, %eax
    jb .l494_3
    movsd .l494_2(%rip), %xmm2
.l494_4:
    mulsd %xmm1, %xmm1
    movapd %xmm2, %xmm3
    testb $2, %al
    je .l494_5
    movapd %xmm1, %xmm3
.l494_5:
    mulsd %xmm3, %xmm0
    movl %eax, %ecx
    shrl %ecx
    cmpl $3, %eax
    movl %ecx, %eax
    ja .l494_4
.l494_3:
    testl %edi, %edi
    jns .l494_6
    movsd .l494_2(%rip), %xmm1
    divsd %xmm0, %xmm1
    movapd %xmm1, %xmm0
.l494_6:
    retq
    .section .rodata
    .balign 8
.l494_2:
    .quad 0x3ff0000000000000
    .balign 4

__powisf2:
    movaps %xmm0, %xmm1
    movl %edi, %eax
    negl %eax
    cmovsl %edi, %eax
    testb $1, %al
    je .l495_0
    movaps %xmm1, %xmm0
    jmp .l495_1
.l495_0:
    movss .l495_2(%rip), %xmm0
.l495_1:
    cmpl $2, %eax
    jb .l495_3
    movss .l495_2(%rip), %xmm2
.l495_4:
    mulss %xmm1, %xmm1
    movaps %xmm2, %xmm3
    testb $2, %al
    je .l495_5
    movaps %xmm1, %xmm3
.l495_5:
    mulss %xmm3, %xmm0
    movl %eax, %ecx
    shrl %ecx
    cmpl $3, %eax
    movl %ecx, %eax
    ja .l495_4
.l495_3:
    testl %edi, %edi
    jns .l495_6
    movss .l495_2(%rip), %xmm1
    divss %xmm0, %xmm1
    movaps %xmm1, %xmm0
.l495_6:
    retq
    .section .rodata
    .balign 4
.l495_2:
    .long 0x3f800000
    .balign 4

__lasm_erfc:
    subq $24, %rsp
    movapd %xmm0, %xmm3
    mulsd %xmm0, %xmm3
    movsd .l496_0(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movapd %xmm1, %xmm2
    subsd %xmm0, %xmm2
    subsd %xmm2, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd %xmm1, %xmm5
    mulsd %xmm1, %xmm5
    subsd %xmm3, %xmm5
    mulsd %xmm2, %xmm1
    addsd %xmm1, %xmm5
    mulsd %xmm2, %xmm2
    xorpd %xmm4, %xmm4
    movl $12, %eax
    movsd .l496_1(%rip), %xmm6
.l496_2:
    movsd __lasm_erfc_steps-8(,%rax,8), %xmm7
    movl %eax, %ecx
    imull %eax, %ecx
    xorps %xmm8, %xmm8
    cvtsi2sd %ecx, %xmm8
    mulsd %xmm6, %xmm8
    addsd %xmm3, %xmm8
    divsd %xmm8, %xmm7
    addsd %xmm7, %xmm4
    decq %rax
    jne .l496_2
    addsd %xmm5, %xmm1
    addsd %xmm1, %xmm2
    movsd .l496_3(%rip), %xmm5
    movapd %xmm5, %xmm6
    divsd %xmm3, %xmm6
    movapd %xmm3, %xmm7
    mulsd %xmm6, %xmm7
    movsd .l496_0(%rip), %xmm1
    movapd %xmm6, %xmm8
    mulsd %xmm1, %xmm8
    movapd %xmm3, %xmm9
    mulsd %xmm1, %xmm9
    movapd %xmm8, %xmm10
    subsd %xmm6, %xmm10
    subsd %xmm10, %xmm8
    movapd %xmm9, %xmm10
    subsd %xmm3, %xmm10
    subsd %xmm10, %xmm9
    movapd %xmm6, %xmm10
    subsd %xmm8, %xmm10
    movapd %xmm3, %xmm11
    subsd %xmm9, %xmm11
    movapd %xmm9, %xmm12
    mulsd %xmm8, %xmm12
    subsd %xmm7, %xmm12
    mulsd %xmm11, %xmm8
    addsd %xmm12, %xmm8
    mulsd %xmm10, %xmm9
    addsd %xmm8, %xmm9
    mulsd %xmm10, %xmm11
    addsd %xmm9, %xmm11
    subsd %xmm7, %xmm5
    subsd %xmm11, %xmm5
    movapd %xmm6, %xmm7
    mulsd %xmm2, %xmm7
    subsd %xmm7, %xmm5
    divsd %xmm3, %xmm5
    movapd %xmm6, %xmm7
    addsd %xmm5, %xmm7
    subsd %xmm7, %xmm6
    addsd %xmm5, %xmm6
    addsd %xmm4, %xmm4
    movapd %xmm7, %xmm5
    addsd %xmm4, %xmm5
    movapd %xmm5, %xmm8
    subsd %xmm7, %xmm8
    subsd %xmm8, %xmm4
    subsd %xmm5, %xmm8
    addsd %xmm7, %xmm8
    addsd %xmm4, %xmm8
    addsd %xmm6, %xmm8
    movapd %xmm5, %xmm7
    addsd %xmm8, %xmm7
    subsd %xmm7, %xmm5
    addsd %xmm8, %xmm5
    movsd .l496_4(%rip), %xmm6
    movapd %xmm0, %xmm9
    mulsd %xmm6, %xmm9
    movsd .l496_5(%rip), %xmm4
    movapd %xmm9, %xmm8
    divsd %xmm4, %xmm8
    movapd %xmm8, %xmm10
    mulsd %xmm4, %xmm10
    movapd %xmm8, %xmm11
    mulsd %xmm1, %xmm11
    movapd %xmm11, %xmm12
    subsd %xmm8, %xmm12
    subsd %xmm12, %xmm11
    movapd %xmm8, %xmm12
    subsd %xmm11, %xmm12
    movsd .l496_6(%rip), %xmm13
    movapd %xmm11, %xmm14
    mulsd %xmm13, %xmm14
    subsd %xmm10, %xmm14
    movsd .l496_7(%rip), %xmm15
    mulsd %xmm15, %xmm11
    subsd %xmm11, %xmm14
    mulsd %xmm12, %xmm13
    addsd %xmm14, %xmm13
    mulsd %xmm15, %xmm12
    subsd %xmm12, %xmm13
    subsd %xmm10, %xmm9
    subsd %xmm13, %xmm9
    xorpd %xmm10, %xmm10
    addsd %xmm9, %xmm10
    movsd .l496_8(%rip), %xmm11
    mulsd %xmm8, %xmm11
    addsd %xmm10, %xmm11
    divsd %xmm4, %xmm11
    movapd %xmm8, %xmm9
    addsd %xmm11, %xmm9
    subsd %xmm9, %xmm8
    addsd %xmm11, %xmm8
    movapd %xmm9, %xmm4
    mulsd %xmm7, %xmm4
    movapd %xmm7, %xmm10
    mulsd %xmm1, %xmm10
    movapd %xmm9, %xmm11
    mulsd %xmm1, %xmm11
    movapd %xmm10, %xmm12
    subsd %xmm7, %xmm12
    subsd %xmm12, %xmm10
    movapd %xmm11, %xmm12
    subsd %xmm9, %xmm12
    subsd %xmm12, %xmm11
    mulsd %xmm7, %xmm8
    subsd %xmm10, %xmm7
    movapd %xmm9, %xmm12
    subsd %xmm11, %xmm12
    movapd %xmm11, %xmm13
    mulsd %xmm10, %xmm13
    subsd %xmm4, %xmm13
    mulsd %xmm12, %xmm10
    addsd %xmm13, %xmm10
    mulsd %xmm7, %xmm11
    addsd %xmm10, %xmm11
    mulsd %xmm7, %xmm12
    addsd %xmm11, %xmm12
    mulsd %xmm5, %xmm9
    addsd %xmm8, %xmm9
    addsd %xmm12, %xmm9
    movapd %xmm4, %xmm5
    addsd %xmm9, %xmm5
    subsd %xmm5, %xmm4
    addsd %xmm9, %xmm4
    movsd .l496_9(%rip), %xmm7
    mulsd %xmm3, %xmm7
    addsd %xmm6, %xmm7
    roundsd $9, %xmm7, %xmm7
    cvttsd2si %xmm7, %edi
    movsd .l496_10(%rip), %xmm8
    mulsd %xmm7, %xmm8
    subsd %xmm3, %xmm8
    movsd .l496_11(%rip), %xmm9
    mulsd %xmm7, %xmm9
    movapd %xmm9, %xmm3
    addsd %xmm8, %xmm3
    movapd %xmm3, %xmm10
    subsd %xmm8, %xmm10
    movapd %xmm3, %xmm11
    subsd %xmm10, %xmm11
    subsd %xmm11, %xmm8
    subsd %xmm10, %xmm9
    addsd %xmm8, %xmm9
    mulsd .l496_12(%rip), %xmm7
    subsd %xmm2, %xmm7
    addsd %xmm9, %xmm7
    movapd %xmm3, %xmm2
    addsd %xmm7, %xmm2
    subsd %xmm2, %xmm3
    addsd %xmm7, %xmm3
    movsd .l496_13(%rip), %xmm8
    mulsd %xmm2, %xmm8
    addsd .l496_14(%rip), %xmm8
    movapd %xmm2, %xmm7
    mulsd %xmm2, %xmm8
    addsd .l496_15(%rip), %xmm8
    mulsd %xmm2, %xmm7
    mulsd %xmm2, %xmm8
    addsd .l496_16(%rip), %xmm8
    mulsd %xmm2, %xmm8
    addsd .l496_17(%rip), %xmm8
    mulsd %xmm2, %xmm8
    addsd %xmm6, %xmm8
    mulsd %xmm7, %xmm8
    addsd %xmm3, %xmm8
    movl %edi, %eax
    andl $31, %eax
    shll $4, %eax
    movsd __lasm_exp_table(%rax), %xmm6
    movsd __lasm_exp_table+8(%rax), %xmm7
    movapd %xmm2, %xmm13
    addsd %xmm8, %xmm13
    subsd %xmm13, %xmm2
    addsd %xmm8, %xmm2
    sarl $5, %edi
    movapd %xmm13, %xmm8
    mulsd %xmm6, %xmm8
    movapd %xmm6, %xmm3
    mulsd %xmm1, %xmm3
    movapd %xmm13, %xmm10
    mulsd %xmm1, %xmm10
    movapd %xmm3, %xmm9
    subsd %xmm6, %xmm9
    subsd %xmm9, %xmm3
    movapd %xmm10, %xmm9
    subsd %xmm13, %xmm9
    subsd %xmm9, %xmm10
    movapd %xmm6, %xmm11
    subsd %xmm3, %xmm11
    movapd %xmm13, %xmm9
    subsd %xmm10, %xmm9
    movapd %xmm10, %xmm12
    mulsd %xmm3, %xmm12
    subsd %xmm8, %xmm12
    mulsd %xmm9, %xmm3
    addsd %xmm12, %xmm3
    mulsd %xmm11, %xmm10
    addsd %xmm3, %xmm10
    mulsd %xmm11, %xmm9
    addsd %xmm10, %xmm9
    movapd %xmm6, %xmm3
    addsd %xmm8, %xmm3
    mulsd %xmm6, %xmm2
    subsd %xmm3, %xmm6
    addsd %xmm8, %xmm6
    addsd %xmm7, %xmm9
    mulsd %xmm7, %xmm13
    addsd %xmm2, %xmm13
    addsd %xmm9, %xmm13
    addsd %xmm6, %xmm13
    movapd %xmm5, %xmm2
    mulsd %xmm1, %xmm2
    movapd %xmm2, %xmm7
    subsd %xmm5, %xmm7
    movapd %xmm5, %xmm6
    mulsd %xmm5, %xmm13
    mulsd %xmm3, %xmm5
    mulsd %xmm3, %xmm1
    subsd %xmm7, %xmm2
    movapd %xmm1, %xmm7
    subsd %xmm3, %xmm7
    subsd %xmm7, %xmm1
    subsd %xmm2, %xmm6
    mulsd %xmm3, %xmm4
    subsd %xmm1, %xmm3
    movapd %xmm2, %xmm7
    mulsd %xmm1, %xmm7
    subsd %xmm5, %xmm7
    mulsd %xmm3, %xmm2
    addsd %xmm7, %xmm2
    mulsd %xmm6, %xmm1
    addsd %xmm2, %xmm1
    mulsd %xmm6, %xmm3
    addsd %xmm1, %xmm3
    addsd %xmm4, %xmm13
    addsd %xmm3, %xmm13
    movapd %xmm5, %xmm1
    addsd %xmm13, %xmm1
    ucomisd .l496_18(%rip), %xmm0
    jbe .l496_19
    movapd %xmm1, %xmm0
    addq $24, %rsp
    jmp scalbn
.l496_19:
    subsd %xmm1, %xmm5
    addsd %xmm5, %xmm13
    movsd %xmm13, 16(%rsp)
    addl $1023, %edi
    shlq $52, %rdi
    movq %rdi, 8(%rsp)
    mulsd .l496_20(%rip), %xmm0
    movsd %xmm1, (%rsp)
    xorpd %xmm1, %xmm1
    callq __lasm_exp
    movsd 8(%rsp), %xmm2
    movsd (%rsp), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l496_21(%rip), %xmm0
    movsd .l496_22(%rip), %xmm1
    divsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    movsd 16(%rsp), %xmm0
    mulsd %xmm2, %xmm0
    addsd %xmm1, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 8
.l496_0:
    .quad 0x41a0000002000000
.l496_1:
    .quad 0x3fd0000000000000
.l496_3:
    .quad 0x3ff0000000000000
.l496_4:
    .quad 0x3fe0000000000000
.l496_5:
    .quad 0x400921fb54442d18
.l496_6:
    .quad 0x400921fb58000000
.l496_7:
    .quad 0x3e5dde9740000000
.l496_8:
    .quad 0xbca1a62633145c07
.l496_9:
    .quad 0xc0471547652b82fe
.l496_10:
    .quad 0xbf962e42fee00000
.l496_11:
    .quad 0xbd9a39ef35600000
.l496_12:
    .quad 0xbb993c7673007e5f
.l496_13:
    .quad 0x3f2a01a01a01a01a
.l496_14:
    .quad 0x3f56c16c16c16c17
.l496_15:
    .quad 0x3f81111111111111
.l496_16:
    .quad 0x3fa5555555555555
.l496_17:
    .quad 0x3fc5555555555555
.l496_18:
    .quad 0x4018000000000000
.l496_20:
    .quad 0x402921fb54442d18
.l496_21:
    .quad 0xbff0000000000000
.l496_22:
    .quad 0xc000000000000000
    .balign 4

__lasm_erf:
    subq $24, %rsp
    movapd .l497_0(%rip), %xmm1
    xorpd %xmm0, %xmm1
    mulsd %xmm0, %xmm1
    movsd .l497_1(%rip), %xmm2
    movl $1, %eax
    movl $3, %ecx
.l497_2:
    xorps %xmm3, %xmm3
    cvtsi2sd %eax, %xmm3
    movapd %xmm1, %xmm4
    divsd %xmm3, %xmm4
    mulsd %xmm4, %xmm2
    xorps %xmm3, %xmm3
    cvtsi2sd %ecx, %xmm3
    movapd %xmm2, %xmm4
    divsd %xmm3, %xmm4
    movsd %xmm4, -128(%rsp,%rax,8)
    incq %rax
    addl $2, %ecx
    cmpq $19, %rax
    jne .l497_2
    xorpd %xmm2, %xmm2
    movl $144, %eax
.l497_3:
    addsd -128(%rsp,%rax), %xmm2
    addq $-8, %rax
    jne .l497_3
    addsd %xmm0, %xmm0
    movsd .l497_4(%rip), %xmm4
    movapd %xmm0, %xmm1
    divsd %xmm4, %xmm1
    movapd %xmm1, %xmm5
    mulsd %xmm4, %xmm5
    movsd .l497_5(%rip), %xmm3
    movapd %xmm1, %xmm6
    mulsd %xmm3, %xmm6
    movapd %xmm6, %xmm7
    subsd %xmm1, %xmm7
    subsd %xmm7, %xmm6
    movapd %xmm1, %xmm7
    subsd %xmm6, %xmm7
    movsd .l497_6(%rip), %xmm8
    movapd %xmm6, %xmm9
    mulsd %xmm8, %xmm9
    subsd %xmm5, %xmm9
    movsd .l497_7(%rip), %xmm10
    mulsd %xmm10, %xmm6
    addsd %xmm9, %xmm6
    mulsd %xmm7, %xmm8
    addsd %xmm6, %xmm8
    mulsd %xmm10, %xmm7
    addsd %xmm8, %xmm7
    subsd %xmm5, %xmm0
    subsd %xmm7, %xmm0
    xorpd %xmm5, %xmm5
    addsd %xmm0, %xmm5
    movsd .l497_8(%rip), %xmm6
    mulsd %xmm1, %xmm6
    addsd %xmm5, %xmm6
    divsd %xmm4, %xmm6
    movapd %xmm1, %xmm0
    addsd %xmm6, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm6, %xmm1
    movapd %xmm0, %xmm4
    mulsd %xmm2, %xmm4
    movapd %xmm0, %xmm5
    mulsd %xmm3, %xmm5
    mulsd %xmm2, %xmm3
    movapd %xmm5, %xmm6
    subsd %xmm0, %xmm6
    subsd %xmm6, %xmm5
    movapd %xmm3, %xmm6
    subsd %xmm2, %xmm6
    subsd %xmm6, %xmm3
    movapd %xmm0, %xmm6
    subsd %xmm5, %xmm6
    subsd %xmm3, %xmm2
    movapd %xmm5, %xmm7
    mulsd %xmm3, %xmm7
    subsd %xmm4, %xmm7
    mulsd %xmm2, %xmm5
    addsd %xmm7, %xmm5
    mulsd %xmm6, %xmm3
    addsd %xmm5, %xmm3
    mulsd %xmm6, %xmm2
    addsd %xmm3, %xmm2
    addsd %xmm1, %xmm2
    movapd %xmm0, %xmm1
    addsd %xmm4, %xmm1
    movapd %xmm1, %xmm3
    subsd %xmm0, %xmm3
    movapd %xmm1, %xmm5
    subsd %xmm3, %xmm5
    subsd %xmm5, %xmm0
    subsd %xmm3, %xmm4
    addsd %xmm0, %xmm4
    addsd %xmm2, %xmm4
    movapd %xmm1, %xmm0
    addsd %xmm4, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm4, %xmm1
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l497_0:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 8
.l497_1:
    .quad 0x3ff0000000000000
.l497_4:
    .quad 0x3ffc5bf891b4ef6b
.l497_5:
    .quad 0x41a0000002000000
.l497_6:
    .quad 0x3ffc5bf890000000
.l497_7:
    .quad 0x3e3b4ef6b0000000
.l497_8:
    .quad 0x3c9618f13eb7ca89
    .balign 4

erf:
    subq $24, %rsp
    movapd %xmm0, %xmm2
    ucomisd %xmm0, %xmm0
    jp .l498_0
    movapd .l498_1(%rip), %xmm0
    andpd %xmm2, %xmm0
    movsd .l498_2(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l498_3
    movsd .l498_4(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l498_5
    mulsd .l498_6(%rip), %xmm2
    jmp .l498_0
.l498_3:
    ucomisd .l498_7(%rip), %xmm0
    jbe .l498_8
    movsd .l498_9(%rip), %xmm0
    jmp .l498_10
.l498_5:
    movapd %xmm2, %xmm0
    callq __lasm_erf
    movapd %xmm0, %xmm2
.l498_0:
    movapd %xmm2, %xmm0
    jmp .l498_11
.l498_8:
    movapd %xmm2, (%rsp)
    callq __lasm_erfc
    movapd (%rsp), %xmm2
    movapd %xmm0, %xmm1
    movsd .l498_9(%rip), %xmm0
    subsd %xmm1, %xmm0
.l498_10:
    andpd .l498_12(%rip), %xmm2
    andpd .l498_1(%rip), %xmm0
    orpd %xmm2, %xmm0
.l498_11:
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l498_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l498_2:
    .quad 0x3fe0000000000000
.l498_4:
    .quad 0x0170000000000000
.l498_6:
    .quad 0x3ff20dd750429b6d
.l498_7:
    .quad 0x4018000000000000
.l498_9:
    .quad 0x3ff0000000000000
.l498_12:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

erfc:
    pushq %rax
    ucomisd %xmm0, %xmm0
    jp .l499_0
    movapd .l499_1(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l499_2(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l499_3
    xorpd .l499_4(%rip), %xmm0
    callq __lasm_erf
    movsd .l499_5(%rip), %xmm2
    movapd %xmm0, %xmm3
    addsd %xmm2, %xmm3
    movsd .l499_6(%rip), %xmm4
    addsd %xmm3, %xmm4
    subsd %xmm4, %xmm0
    subsd %xmm3, %xmm4
    addsd %xmm2, %xmm4
    addsd %xmm0, %xmm4
    xorpd %xmm2, %xmm2
    addsd %xmm1, %xmm2
    addsd %xmm4, %xmm2
    addsd %xmm3, %xmm2
    jmp .l499_7
.l499_3:
    xorpd %xmm2, %xmm2
    ucomisd .l499_8(%rip), %xmm0
    jbe .l499_9
.l499_7:
    movapd %xmm2, %xmm0
    popq %rax
    retq
.l499_9:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jbe .l499_10
    popq %rax
    jmp __lasm_erfc
.l499_10:
    movsd .l499_11(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l499_12
    movsd .l499_13(%rip), %xmm2
    jmp .l499_7
.l499_12:
    xorpd .l499_4(%rip), %xmm0
    callq __lasm_erfc
    movsd .l499_13(%rip), %xmm2
    subsd %xmm0, %xmm2
    jmp .l499_7
.l499_0:
    movapd %xmm0, %xmm2
    jmp .l499_7
    .section .rodata
    .balign 16
.l499_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l499_2:
    .quad 0x3fe0000000000000
.l499_4:
    .quad 0x8000000000000000, 0x8000000000000000
.l499_5:
    .quad 0x3ff0000000000000
.l499_6:
    .quad 0xbff0000000000000
.l499_8:
    .quad 0x403b4ccccccccccd
.l499_11:
    .quad 0xc018000000000000
.l499_13:
    .quad 0x4000000000000000
    .balign 4

__lasm_stirling:
    subq $40, %rsp
    movsd .l500_0(%rip), %xmm4
    divsd %xmm0, %xmm4
    movapd %xmm0, 16(%rsp)
    movapd %xmm4, %xmm2
    mulsd %xmm4, %xmm2
    movsd .l500_1(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l500_2(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l500_3(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l500_4(%rip), %xmm3
    movsd %xmm1, (%rsp)
    mulsd %xmm2, %xmm3
    addsd .l500_5(%rip), %xmm3
    mulsd %xmm2, %xmm4
    mulsd %xmm2, %xmm3
    addsd .l500_6(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l500_7(%rip), %xmm3
    mulsd %xmm4, %xmm3
    movsd %xmm3, 8(%rsp)
    callq __lasm_log
    movsd .l500_8(%rip), %xmm3
    movapd 16(%rsp), %xmm11
    movapd %xmm11, %xmm4
    addsd %xmm3, %xmm4
    movapd %xmm4, %xmm2
    subsd %xmm11, %xmm2
    movapd %xmm4, %xmm5
    subsd %xmm2, %xmm5
    movapd %xmm11, %xmm6
    subsd %xmm5, %xmm6
    subsd %xmm2, %xmm3
    addsd %xmm6, %xmm3
    xorpd %xmm2, %xmm2
    movsd (%rsp), %xmm12
    movapd %xmm12, %xmm5
    addsd %xmm2, %xmm5
    addsd %xmm3, %xmm5
    movapd %xmm4, %xmm6
    addsd %xmm5, %xmm6
    subsd %xmm6, %xmm4
    addsd %xmm5, %xmm4
    movsd .l500_9(%rip), %xmm3
    movapd %xmm6, %xmm5
    mulsd %xmm3, %xmm5
    movapd %xmm5, %xmm8
    subsd %xmm6, %xmm8
    movapd %xmm6, %xmm7
    mulsd %xmm6, %xmm1
    mulsd %xmm0, %xmm6
    movapd %xmm0, %xmm9
    mulsd %xmm3, %xmm9
    movapd %xmm9, %xmm10
    subsd %xmm0, %xmm10
    subsd %xmm10, %xmm9
    subsd %xmm8, %xmm5
    mulsd %xmm0, %xmm4
    subsd %xmm9, %xmm0
    subsd %xmm5, %xmm7
    movapd %xmm5, %xmm8
    mulsd %xmm9, %xmm8
    subsd %xmm6, %xmm8
    mulsd %xmm7, %xmm9
    addsd %xmm8, %xmm9
    mulsd %xmm0, %xmm5
    addsd %xmm9, %xmm5
    mulsd %xmm0, %xmm7
    addsd %xmm5, %xmm7
    addsd %xmm4, %xmm1
    addsd %xmm7, %xmm1
    movapd %xmm6, %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm6
    addsd %xmm6, %xmm1
    movapd .l500_10(%rip), %xmm4
    xorpd %xmm11, %xmm4
    movapd %xmm0, %xmm5
    subsd %xmm11, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm0, %xmm6
    movapd %xmm5, %xmm7
    subsd %xmm6, %xmm7
    subsd %xmm7, %xmm0
    subsd %xmm6, %xmm4
    addsd %xmm0, %xmm4
    subsd %xmm12, %xmm1
    addsd %xmm4, %xmm1
    movapd %xmm5, %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm5
    addsd %xmm5, %xmm1
    movsd .l500_11(%rip), %xmm4
    movapd %xmm0, %xmm5
    addsd %xmm4, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm0, %xmm6
    movapd %xmm5, %xmm7
    subsd %xmm6, %xmm7
    subsd %xmm7, %xmm0
    subsd %xmm6, %xmm4
    addsd .l500_12(%rip), %xmm1
    addsd %xmm0, %xmm4
    addsd %xmm4, %xmm1
    movapd %xmm5, %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm5
    addsd %xmm5, %xmm1
    movsd .l500_13(%rip), %xmm5
    movapd %xmm11, %xmm4
    mulsd %xmm5, %xmm4
    movapd %xmm11, %xmm6
    mulsd %xmm3, %xmm6
    movapd %xmm6, %xmm7
    subsd %xmm11, %xmm7
    subsd %xmm7, %xmm6
    movapd %xmm11, %xmm7
    subsd %xmm6, %xmm7
    movapd %xmm6, %xmm8
    mulsd %xmm5, %xmm8
    subsd %xmm4, %xmm8
    mulsd %xmm2, %xmm6
    addsd %xmm8, %xmm6
    movapd %xmm7, %xmm8
    mulsd %xmm5, %xmm8
    addsd %xmm6, %xmm8
    mulsd %xmm2, %xmm7
    addsd %xmm8, %xmm7
    mulsd %xmm2, %xmm11
    movapd %xmm12, %xmm8
    mulsd %xmm5, %xmm8
    addsd %xmm11, %xmm8
    addsd %xmm7, %xmm8
    movapd %xmm4, %xmm6
    addsd %xmm8, %xmm6
    subsd %xmm6, %xmm4
    addsd %xmm8, %xmm4
    movsd .l500_0(%rip), %xmm12
    movapd %xmm12, %xmm5
    divsd %xmm6, %xmm5
    movapd %xmm6, %xmm7
    mulsd %xmm5, %xmm7
    movapd %xmm5, %xmm8
    mulsd %xmm3, %xmm8
    mulsd %xmm6, %xmm3
    movapd %xmm8, %xmm9
    subsd %xmm5, %xmm9
    subsd %xmm9, %xmm8
    movapd %xmm3, %xmm9
    subsd %xmm6, %xmm9
    subsd %xmm9, %xmm3
    movapd %xmm5, %xmm9
    subsd %xmm8, %xmm9
    movapd %xmm6, %xmm10
    subsd %xmm3, %xmm10
    movapd %xmm3, %xmm11
    mulsd %xmm8, %xmm11
    subsd %xmm7, %xmm11
    mulsd %xmm10, %xmm8
    addsd %xmm11, %xmm8
    mulsd %xmm9, %xmm3
    addsd %xmm8, %xmm3
    mulsd %xmm9, %xmm10
    addsd %xmm3, %xmm10
    movapd %xmm12, %xmm8
    subsd %xmm7, %xmm8
    subsd %xmm10, %xmm8
    mulsd %xmm5, %xmm4
    subsd %xmm4, %xmm8
    divsd %xmm6, %xmm8
    movapd %xmm5, %xmm3
    addsd %xmm8, %xmm3
    subsd %xmm3, %xmm5
    addsd %xmm8, %xmm5
    movsd 8(%rsp), %xmm8
    movapd %xmm8, %xmm4
    addsd %xmm3, %xmm4
    movapd %xmm4, %xmm6
    subsd %xmm3, %xmm6
    movapd %xmm4, %xmm7
    subsd %xmm6, %xmm7
    subsd %xmm7, %xmm3
    movapd %xmm8, %xmm7
    subsd %xmm6, %xmm7
    addsd %xmm3, %xmm7
    addsd %xmm2, %xmm5
    addsd %xmm7, %xmm5
    movapd %xmm4, %xmm2
    addsd %xmm5, %xmm2
    subsd %xmm2, %xmm4
    addsd %xmm5, %xmm4
    addsd %xmm4, %xmm1
    movapd %xmm2, %xmm3
    addsd %xmm0, %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    subsd %xmm4, %xmm2
    subsd %xmm3, %xmm4
    addsd %xmm0, %xmm4
    addsd %xmm2, %xmm4
    addsd %xmm4, %xmm1
    movapd %xmm3, %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm3
    addsd %xmm3, %xmm1
    addq $40, %rsp
    retq
    .section .rodata
    .balign 8
.l500_0:
    .quad 0x3ff0000000000000
.l500_1:
    .quad 0xbf9e4286cb0f5398
.l500_2:
    .quad 0x3f7a41a41a41a41a
.l500_3:
    .quad 0xbf5f6ab0d9993c7d
.l500_4:
    .quad 0x3f4b951e2b18ff23
.l500_5:
    .quad 0xbf43813813813814
.l500_6:
    .quad 0x3f4a01a01a01a01a
.l500_7:
    .quad 0xbf66c16c16c16c17
.l500_8:
    .quad 0xbfe0000000000000
.l500_9:
    .quad 0x41a0000002000000
    .balign 16
.l500_10:
    .quad 0x8000000000000000, 0x8000000000000000
.l500_11:
    .quad 0x3fed67f1c864beb5
.l500_12:
    .quad 0xbc865b5a1b7ff5df
.l500_13:
    .quad 0x4028000000000000
    .balign 4

tgamma:
    pushq %rbx
    subq $80, %rsp
    movapd %xmm0, %xmm10
    ucomisd .l501_0(%rip), %xmm0
    je .l501_1
    movapd .l501_2(%rip), %xmm0
    andpd %xmm10, %xmm0
    movsd .l501_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l501_4
    movsd .l501_5(%rip), %xmm0
    divsd %xmm10, %xmm0
    jmp .l501_6
.l501_1:
    movapd %xmm10, %xmm0
.l501_6:
    addq $80, %rsp
    popq %rbx
    retq
.l501_4:
    movsd .l501_7(%rip), %xmm0
    ucomisd %xmm10, %xmm0
    jbe .l501_8
    xorps %xmm0, %xmm0
    roundsd $9, %xmm10, %xmm0
    ucomisd %xmm10, %xmm0
    jne .l501_8
    jp .l501_8
    xorpd %xmm0, %xmm0
    ucomisd %xmm10, %xmm0
    jbe .l501_9
    movsd .l501_10(%rip), %xmm0
    jmp .l501_6
.l501_8:
    ucomisd .l501_11(%rip), %xmm10
    jbe .l501_12
    movsd .l501_0(%rip), %xmm0
    jmp .l501_6
.l501_12:
    movsd .l501_13(%rip), %xmm0
    ucomisd %xmm10, %xmm0
    movapd %xmm10, (%rsp)
    jbe .l501_14
    movapd %xmm10, %xmm0
    callq rint
    movapd %xmm0, 32(%rsp)
    movapd (%rsp), %xmm1
    subsd %xmm0, %xmm1
    movapd .l501_2(%rip), %xmm0
    movapd %xmm1, (%rsp)
    andpd %xmm1, %xmm0
    ucomisd .l501_15(%rip), %xmm0
    jbe .l501_16
    movsd .l501_17(%rip), %xmm2
    subsd %xmm0, %xmm2
    movsd .l501_18(%rip), %xmm1
    mulsd %xmm2, %xmm1
    movsd .l501_19(%rip), %xmm0
    mulsd %xmm2, %xmm0
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    subsd %xmm3, %xmm0
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    movsd .l501_20(%rip), %xmm4
    movapd %xmm0, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    movsd .l501_21(%rip), %xmm5
    mulsd %xmm5, %xmm0
    subsd %xmm0, %xmm4
    mulsd %xmm5, %xmm3
    mulsd .l501_22(%rip), %xmm2
    subsd %xmm3, %xmm4
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_cos
    jmp .l501_23
.l501_9:
    movsd .l501_5(%rip), %xmm0
    ucomisd .l501_24(%rip), %xmm10
    jbe .l501_6
    xorpd %xmm1, %xmm1
    movsd .l501_24(%rip), %xmm4
    movl $3, %eax
    movsd .l501_19(%rip), %xmm2
    xorpd %xmm3, %xmm3
.l501_25:
    movapd %xmm0, %xmm5
    mulsd %xmm4, %xmm5
    movapd %xmm0, %xmm6
    mulsd %xmm2, %xmm6
    movapd %xmm4, %xmm7
    mulsd %xmm2, %xmm7
    movapd %xmm6, %xmm8
    subsd %xmm0, %xmm8
    subsd %xmm8, %xmm6
    movapd %xmm7, %xmm8
    subsd %xmm4, %xmm8
    subsd %xmm8, %xmm7
    movapd %xmm0, %xmm8
    subsd %xmm6, %xmm8
    mulsd %xmm4, %xmm3
    subsd %xmm7, %xmm4
    movapd %xmm6, %xmm9
    mulsd %xmm7, %xmm9
    subsd %xmm5, %xmm9
    mulsd %xmm4, %xmm6
    addsd %xmm9, %xmm6
    mulsd %xmm8, %xmm7
    addsd %xmm6, %xmm7
    mulsd %xmm8, %xmm4
    addsd %xmm7, %xmm4
    mulsd %xmm1, %xmm0
    addsd %xmm0, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm5, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm5
    xorps %xmm4, %xmm4
    cvtsi2sd %eax, %xmm4
    addsd %xmm5, %xmm3
    incl %eax
    ucomisd %xmm4, %xmm10
    ja .l501_25
    jmp .l501_6
.l501_14:
    xorpd %xmm12, %xmm12
    ucomisd %xmm10, %xmm12
    movapd %xmm10, %xmm0
    xorpd %xmm1, %xmm1
    jbe .l501_26
    movapd .l501_27(%rip), %xmm2
    xorpd %xmm10, %xmm2
    movsd .l501_5(%rip), %xmm3
    movapd %xmm3, %xmm0
    subsd %xmm10, %xmm0
    movsd .l501_28(%rip), %xmm1
    addsd %xmm0, %xmm1
    subsd %xmm1, %xmm2
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    addsd %xmm2, %xmm1
.l501_26:
    movsd .l501_29(%rip), %xmm2
    ucomisd %xmm0, %xmm2
    jbe .l501_30
    movsd .l501_5(%rip), %xmm3
    xorpd %xmm4, %xmm4
    movsd .l501_19(%rip), %xmm5
    movapd %xmm3, %xmm13
.l501_31:
    movapd %xmm0, %xmm6
    mulsd %xmm13, %xmm6
    movapd %xmm13, %xmm7
    mulsd %xmm5, %xmm7
    movapd %xmm0, %xmm8
    mulsd %xmm5, %xmm8
    movapd %xmm7, %xmm9
    subsd %xmm13, %xmm9
    subsd %xmm9, %xmm7
    movapd %xmm8, %xmm9
    subsd %xmm0, %xmm9
    subsd %xmm9, %xmm8
    movapd %xmm1, %xmm9
    mulsd %xmm13, %xmm9
    subsd %xmm7, %xmm13
    movapd %xmm0, %xmm10
    subsd %xmm8, %xmm10
    movapd %xmm8, %xmm11
    mulsd %xmm7, %xmm11
    subsd %xmm6, %xmm11
    mulsd %xmm10, %xmm7
    addsd %xmm11, %xmm7
    mulsd %xmm13, %xmm8
    addsd %xmm7, %xmm8
    mulsd %xmm13, %xmm10
    addsd %xmm8, %xmm10
    mulsd %xmm0, %xmm12
    addsd %xmm9, %xmm12
    addsd %xmm10, %xmm12
    movapd %xmm6, %xmm13
    addsd %xmm12, %xmm13
    subsd %xmm13, %xmm6
    addsd %xmm6, %xmm12
    movapd %xmm0, %xmm6
    addsd %xmm3, %xmm6
    movapd %xmm6, %xmm7
    subsd %xmm0, %xmm7
    movapd %xmm6, %xmm8
    subsd %xmm7, %xmm8
    subsd %xmm8, %xmm0
    movapd %xmm3, %xmm8
    subsd %xmm7, %xmm8
    addsd %xmm0, %xmm8
    addsd %xmm4, %xmm1
    addsd %xmm8, %xmm1
    movapd %xmm6, %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm6
    addsd %xmm6, %xmm1
    ucomisd %xmm0, %xmm2
    ja .l501_31
    jmp .l501_32
.l501_16:
    movsd .l501_18(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l501_19(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l501_20(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    movsd .l501_21(%rip), %xmm5
    mulsd %xmm5, %xmm2
    subsd %xmm2, %xmm4
    mulsd %xmm5, %xmm3
    subsd %xmm3, %xmm4
    movsd .l501_22(%rip), %xmm2
    mulsd %xmm0, %xmm2
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_sin
.l501_23:
    movapd %xmm0, %xmm1
    movapd 32(%rsp), %xmm4
    mulsd .l501_17(%rip), %xmm4
    xorps %xmm2, %xmm2
    roundsd $9, %xmm4, %xmm2
    xorpd %xmm0, %xmm0
    movapd (%rsp), %xmm3
    cmpltpd %xmm0, %xmm3
    cmpeqpd %xmm4, %xmm2
    xorpd %xmm3, %xmm2
    movd %xmm2, %eax
    testb $1, %al
    jne .l501_33
    xorpd .l501_27(%rip), %xmm1
.l501_33:
    cmpltsd %xmm0, %xmm1
    movsd .l501_34(%rip), %xmm0
    andpd %xmm1, %xmm0
    jmp .l501_6
.l501_30:
    movsd .l501_5(%rip), %xmm13
.l501_32:
    movsd %xmm13, 24(%rsp)
    movsd %xmm12, 32(%rsp)
    callq __lasm_stirling
    movsd .l501_35(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movsd .l501_17(%rip), %xmm7
    addsd %xmm7, %xmm2
    roundsd $9, %xmm2, %xmm2
    cvttsd2si %xmm2, %ebx
    movsd .l501_36(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd %xmm0, %xmm3
    movsd .l501_37(%rip), %xmm4
    mulsd %xmm2, %xmm4
    movapd %xmm4, %xmm0
    addsd %xmm3, %xmm0
    movapd %xmm0, %xmm5
    subsd %xmm3, %xmm5
    movapd %xmm0, %xmm6
    subsd %xmm5, %xmm6
    subsd %xmm6, %xmm3
    subsd %xmm5, %xmm4
    addsd %xmm3, %xmm4
    mulsd .l501_38(%rip), %xmm2
    addsd %xmm1, %xmm2
    addsd %xmm4, %xmm2
    movapd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    subsd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    movsd .l501_39(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd .l501_40(%rip), %xmm2
    movapd %xmm1, %xmm3
    mulsd %xmm1, %xmm2
    addsd .l501_41(%rip), %xmm2
    mulsd %xmm1, %xmm3
    mulsd %xmm1, %xmm2
    addsd .l501_42(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd .l501_43(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd %xmm7, %xmm2
    mulsd %xmm3, %xmm2
    addsd %xmm0, %xmm2
    movl %ebx, %eax
    andl $31, %eax
    shll $4, %eax
    movsd __lasm_exp_table(%rax), %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    movsd .l501_19(%rip), %xmm9
    movapd %xmm3, %xmm2
    mulsd %xmm9, %xmm2
    movapd %xmm2, %xmm5
    subsd %xmm3, %xmm5
    movapd %xmm3, %xmm4
    movapd %xmm3, %xmm10
    movapd %xmm3, %xmm6
    mulsd %xmm3, %xmm1
    mulsd %xmm0, %xmm3
    movapd %xmm0, %xmm7
    mulsd %xmm9, %xmm7
    subsd %xmm5, %xmm2
    movapd %xmm7, %xmm5
    subsd %xmm0, %xmm5
    subsd %xmm5, %xmm7
    subsd %xmm2, %xmm4
    movapd %xmm0, %xmm5
    subsd %xmm7, %xmm5
    movapd %xmm2, %xmm8
    mulsd %xmm7, %xmm8
    subsd %xmm3, %xmm8
    mulsd %xmm5, %xmm2
    addsd %xmm8, %xmm2
    movsd __lasm_exp_table+8(%rax), %xmm8
    sarl $5, %ebx
    mulsd %xmm4, %xmm7
    addsd %xmm2, %xmm7
    mulsd %xmm4, %xmm5
    addsd %xmm7, %xmm5
    addsd %xmm3, %xmm10
    subsd %xmm10, %xmm6
    addsd %xmm3, %xmm6
    addsd %xmm8, %xmm5
    mulsd %xmm8, %xmm0
    addsd %xmm1, %xmm0
    addsd %xmm5, %xmm0
    addsd %xmm6, %xmm0
    movapd %xmm10, %xmm8
    movsd 24(%rsp), %xmm6
    divsd %xmm6, %xmm8
    movapd %xmm6, %xmm1
    mulsd %xmm8, %xmm1
    movapd %xmm8, %xmm2
    mulsd %xmm9, %xmm2
    movapd %xmm6, %xmm3
    mulsd %xmm9, %xmm3
    movapd %xmm2, %xmm4
    subsd %xmm8, %xmm4
    subsd %xmm4, %xmm2
    movapd %xmm3, %xmm4
    subsd %xmm6, %xmm4
    subsd %xmm4, %xmm3
    movapd %xmm8, %xmm4
    subsd %xmm2, %xmm4
    movapd %xmm6, %xmm5
    movapd %xmm6, %xmm7
    subsd %xmm3, %xmm5
    movapd %xmm3, %xmm6
    mulsd %xmm2, %xmm6
    subsd %xmm1, %xmm6
    mulsd %xmm5, %xmm2
    addsd %xmm6, %xmm2
    mulsd %xmm4, %xmm3
    addsd %xmm2, %xmm3
    mulsd %xmm4, %xmm5
    addsd %xmm3, %xmm5
    subsd %xmm1, %xmm10
    subsd %xmm5, %xmm10
    addsd %xmm0, %xmm10
    movsd 32(%rsp), %xmm0
    mulsd %xmm8, %xmm0
    subsd %xmm0, %xmm10
    divsd %xmm7, %xmm10
    movapd %xmm8, %xmm2
    addsd %xmm10, %xmm2
    xorpd %xmm1, %xmm1
    movapd (%rsp), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l501_44
    movapd %xmm2, %xmm0
    jmp .l501_45
.l501_44:
    movsd %xmm10, 32(%rsp)
    movsd %xmm2, 24(%rsp)
    subsd %xmm2, %xmm8
    movsd %xmm8, 56(%rsp)
    callq rint
    movapd %xmm0, 64(%rsp)
    movapd (%rsp), %xmm1
    subsd %xmm0, %xmm1
    movapd .l501_2(%rip), %xmm0
    movapd %xmm1, (%rsp)
    andpd %xmm1, %xmm0
    ucomisd .l501_15(%rip), %xmm0
    jbe .l501_46
    movsd .l501_17(%rip), %xmm5
    subsd %xmm0, %xmm5
    movsd .l501_18(%rip), %xmm1
    mulsd %xmm5, %xmm1
    movsd .l501_19(%rip), %xmm0
    mulsd %xmm5, %xmm0
    movapd %xmm0, %xmm2
    subsd %xmm5, %xmm2
    subsd %xmm2, %xmm0
    movapd %xmm5, %xmm2
    subsd %xmm0, %xmm2
    movsd .l501_20(%rip), %xmm3
    movapd %xmm0, %xmm4
    mulsd %xmm3, %xmm4
    subsd %xmm1, %xmm4
    mulsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movsd .l501_21(%rip), %xmm4
    mulsd %xmm4, %xmm0
    subsd %xmm0, %xmm3
    mulsd %xmm4, %xmm2
    mulsd .l501_22(%rip), %xmm5
    subsd %xmm2, %xmm3
    xorpd %xmm2, %xmm2
    addsd %xmm5, %xmm2
    addsd %xmm3, %xmm2
    movapd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    callq __lasm_cos
    jmp .l501_47
.l501_46:
    movsd .l501_18(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l501_19(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l501_20(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    movsd .l501_21(%rip), %xmm5
    mulsd %xmm5, %xmm2
    subsd %xmm2, %xmm4
    mulsd %xmm5, %xmm3
    subsd %xmm3, %xmm4
    movsd .l501_22(%rip), %xmm2
    mulsd %xmm0, %xmm2
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_sin
.l501_47:
    movapd 64(%rsp), %xmm4
    mulsd .l501_17(%rip), %xmm4
    movsd 32(%rsp), %xmm7
    addsd 56(%rsp), %xmm7
    xorps %xmm2, %xmm2
    roundsd $9, %xmm4, %xmm2
    xorpd %xmm1, %xmm1
    movapd (%rsp), %xmm3
    cmpltpd %xmm1, %xmm3
    cmpeqpd %xmm4, %xmm2
    xorpd %xmm3, %xmm2
    movd %xmm2, %eax
    testb $1, %al
    movsd .l501_19(%rip), %xmm10
    jne .l501_48
    xorpd .l501_27(%rip), %xmm0
.l501_48:
    movsd 24(%rsp), %xmm8
    movapd %xmm8, %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm8, %xmm3
    mulsd %xmm10, %xmm3
    movapd %xmm0, %xmm4
    mulsd %xmm10, %xmm4
    movapd %xmm3, %xmm5
    subsd %xmm8, %xmm5
    subsd %xmm5, %xmm3
    movapd %xmm4, %xmm5
    subsd %xmm0, %xmm5
    subsd %xmm5, %xmm4
    movapd %xmm8, %xmm5
    subsd %xmm3, %xmm5
    mulsd %xmm0, %xmm7
    subsd %xmm4, %xmm0
    movapd %xmm3, %xmm6
    mulsd %xmm4, %xmm6
    subsd %xmm2, %xmm6
    mulsd %xmm0, %xmm3
    addsd %xmm6, %xmm3
    mulsd %xmm5, %xmm4
    addsd %xmm3, %xmm4
    mulsd %xmm5, %xmm0
    addsd %xmm4, %xmm0
    mulsd %xmm8, %xmm1
    addsd %xmm7, %xmm1
    addsd %xmm0, %xmm1
    movapd %xmm2, %xmm3
    addsd %xmm1, %xmm3
    movsd .l501_18(%rip), %xmm0
    movapd %xmm0, %xmm4
    divsd %xmm3, %xmm4
    movapd %xmm3, %xmm5
    mulsd %xmm4, %xmm5
    movapd %xmm4, %xmm6
    mulsd %xmm10, %xmm6
    mulsd %xmm3, %xmm10
    movapd %xmm6, %xmm7
    subsd %xmm4, %xmm7
    subsd %xmm7, %xmm6
    movapd %xmm10, %xmm7
    subsd %xmm3, %xmm7
    subsd %xmm7, %xmm10
    movapd %xmm4, %xmm7
    subsd %xmm6, %xmm7
    movapd %xmm3, %xmm8
    subsd %xmm10, %xmm8
    movapd %xmm10, %xmm9
    mulsd %xmm6, %xmm9
    subsd %xmm5, %xmm9
    mulsd %xmm8, %xmm6
    addsd %xmm9, %xmm6
    subsd %xmm3, %xmm2
    mulsd %xmm7, %xmm10
    addsd %xmm6, %xmm10
    mulsd %xmm7, %xmm8
    addsd %xmm10, %xmm8
    subsd %xmm5, %xmm0
    subsd %xmm8, %xmm0
    addsd .l501_22(%rip), %xmm0
    addsd %xmm1, %xmm2
    mulsd %xmm4, %xmm2
    subsd %xmm2, %xmm0
    divsd %xmm3, %xmm0
    addsd %xmm4, %xmm0
    negl %ebx
.l501_45:
    movl %ebx, %edi
    addq $80, %rsp
    popq %rbx
    jmp scalbn
    .section .rodata
    .balign 8
.l501_0:
    .quad 0x7ff0000000000000
    .balign 16
.l501_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l501_3:
    .quad 0x3c90000000000000
.l501_5:
    .quad 0x3ff0000000000000
.l501_7:
    .quad 0x4039000000000000
.l501_10:
    .quad 0x7ff8000000000000
.l501_11:
    .quad 0x4065800000000000
.l501_13:
    .quad 0xc067000000000000
.l501_15:
    .quad 0x3fd0000000000000
.l501_17:
    .quad 0x3fe0000000000000
.l501_18:
    .quad 0x400921fb54442d18
.l501_19:
    .quad 0x41a0000002000000
.l501_20:
    .quad 0x400921fb58000000
.l501_21:
    .quad 0x3e5dde9740000000
.l501_22:
    .quad 0x3ca1a62633145c07
.l501_24:
    .quad 0x4000000000000000
.l501_27:
    .quad 0x8000000000000000, 0x8000000000000000
.l501_28:
    .quad 0xbff0000000000000
.l501_29:
    .quad 0x402e000000000000
.l501_34:
    .quad 0x8000000000000000
.l501_35:
    .quad 0x40471547652b82fe
.l501_36:
    .quad 0xbf962e42fee00000
.l501_37:
    .quad 0xbd9a39ef35600000
.l501_38:
    .quad 0xbb993c7673007e5f
.l501_39:
    .quad 0x3f2a01a01a01a01a
.l501_40:
    .quad 0x3f56c16c16c16c17
.l501_41:
    .quad 0x3f81111111111111
.l501_42:
    .quad 0x3fa5555555555555
.l501_43:
    .quad 0x3fc5555555555555
    .balign 4

lgamma_r:
    pushq %rbx
    subq $64, %rsp
    movq %rdi, %rbx
    movapd %xmm0, %xmm6
    movapd .l502_0(%rip), %xmm4
    andpd %xmm0, %xmm4
    movl $-1, %eax
    xorpd %xmm0, %xmm0
    ucomisd %xmm6, %xmm0
    ja .l502_1
    ucomisd %xmm0, %xmm6
    jne .l502_2
    jp .l502_2
    movmskpd %xmm6, %eax
    andl $1, %eax
    negl %eax
    orl $1, %eax
    jmp .l502_1
.l502_2:
    movl $1, %eax
.l502_1:
    movl %eax, (%rbx)
    ucomisd .l502_3(%rip), %xmm4
    je .l502_4
    movsd .l502_5(%rip), %xmm0
    ucomisd %xmm4, %xmm0
    jbe .l502_6
    xorpd %xmm0, %xmm0
    ucomisd %xmm0, %xmm6
    jne .l502_7
    jp .l502_7
.l502_8:
    movsd .l502_3(%rip), %xmm4
    jmp .l502_9
.l502_4:
    mulsd %xmm6, %xmm6
    movapd %xmm6, %xmm4
    jmp .l502_9
.l502_6:
    ucomisd .l502_10(%rip), %xmm6
    jbe .l502_11
    movq %xmm6, %rax
    movq %rax, %rcx
    btrq $63, %rcx
    movabsq $-4503599627370496, %rdx
    addq %rcx, %rdx
    shrq $53, %rdx
    cmpl $1023, %edx
    setb %cl
    testq %rax, %rax
    setns %dl
    andb %cl, %dl
    decq %rax
    movabsq $4503599627370495, %rcx
    cmpq %rcx, %rax
    setb %al
    orb %dl, %al
    je .l502_12
    xorpd %xmm1, %xmm1
    movapd %xmm6, %xmm0
    movaps %xmm6, (%rsp)
    callq __lasm_log
    movapd (%rsp), %xmm6
    movapd %xmm0, %xmm4
    jmp .l502_13
.l502_11:
    xorpd %xmm0, %xmm0
    ucomisd %xmm6, %xmm0
    jbe .l502_14
    xorps %xmm0, %xmm0
    roundsd $9, %xmm6, %xmm0
    ucomisd %xmm6, %xmm0
    jne .l502_15
    jp .l502_15
    movl $1, (%rbx)
    jmp .l502_8
.l502_7:
    movq %xmm6, %rax
    btrq $63, %rax
    leaq -1(%rax), %rcx
    movabsq $4503599627370494, %rdx
    cmpq %rdx, %rcx
    seta %cl
    movabsq $-4503599627370496, %rdx
    addq %rax, %rdx
    shrq $53, %rdx
    cmpl $1023, %edx
    setae %al
    testb %al, %cl
    jne .l502_16
    xorpd %xmm1, %xmm1
    movapd %xmm4, %xmm0
    callq __lasm_log
    movapd %xmm0, %xmm4
.l502_16:
    xorpd .l502_17(%rip), %xmm4
    jmp .l502_9
.l502_12:
    xorpd %xmm0, %xmm0
    movapd %xmm6, %xmm1
    cmpltsd %xmm0, %xmm1
    movsd .l502_18(%rip), %xmm2
    andpd %xmm1, %xmm2
    andnpd %xmm6, %xmm1
    orpd %xmm2, %xmm1
    cmpeqsd %xmm6, %xmm0
    movsd .l502_19(%rip), %xmm4
    andpd %xmm0, %xmm4
    andnpd %xmm1, %xmm0
    orpd %xmm0, %xmm4
.l502_13:
    addsd .l502_20(%rip), %xmm4
    mulsd %xmm6, %xmm4
.l502_9:
    movapd %xmm4, %xmm0
    addq $64, %rsp
    popq %rbx
    retq
.l502_14:
    movsd .l502_21(%rip), %xmm0
    xorl %eax, %eax
    ucomisd %xmm6, %xmm0
    seta %al
    movsd .l502_22(,%rax,8), %xmm2
    addsd %xmm6, %xmm2
    movapd .l502_0(%rip), %xmm1
    andpd %xmm2, %xmm1
    movsd .l502_23(%rip), %xmm3
    ucomisd %xmm1, %xmm3
    jbe .l502_24
    ucomisd %xmm6, %xmm0
    movsd .l502_25(%rip), %xmm0
    mulsd %xmm2, %xmm0
    movsd .l502_26(%rip), %xmm1
    mulsd %xmm2, %xmm1
    movapd %xmm1, %xmm3
    subsd %xmm2, %xmm3
    subsd %xmm3, %xmm1
    movapd %xmm2, %xmm3
    subsd %xmm1, %xmm3
    movsd .l502_27(%rip), %xmm4
    movapd %xmm1, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm0, %xmm5
    movsd .l502_28(%rip), %xmm6
    mulsd %xmm6, %xmm1
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    mulsd %xmm6, %xmm3
    subsd %xmm3, %xmm4
    movsd .l502_29(%rip), %xmm1
    mulsd %xmm2, %xmm1
    movsd .l502_30(%rip), %xmm5
    mulsd %xmm2, %xmm5
    addsd .l502_31(%rip), %xmm5
    addsd %xmm4, %xmm1
    mulsd %xmm2, %xmm5
    addsd .l502_32(%rip), %xmm5
    movapd %xmm2, %xmm3
    mulsd %xmm2, %xmm5
    addsd .l502_33(%rip), %xmm5
    mulsd %xmm2, %xmm3
    mulsd %xmm2, %xmm5
    addsd .l502_34(%rip), %xmm5
    mulsd %xmm3, %xmm5
    subsd %xmm1, %xmm5
    movapd %xmm5, %xmm1
    subsd %xmm0, %xmm1
    jbe .l502_35
    movapd %xmm1, %xmm4
    jmp .l502_9
.l502_24:
    movsd .l502_36(%rip), %xmm2
    ucomisd %xmm6, %xmm2
    movapd %xmm6, (%rsp)
    jbe .l502_37
    movsd .l502_38(%rip), %xmm3
    xorpd %xmm4, %xmm4
    movsd .l502_26(%rip), %xmm5
    xorpd %xmm12, %xmm12
    movapd %xmm3, %xmm13
    movapd %xmm6, %xmm0
    xorpd %xmm1, %xmm1
.l502_39:
    movapd %xmm0, %xmm6
    mulsd %xmm13, %xmm6
    movapd %xmm13, %xmm7
    mulsd %xmm5, %xmm7
    movapd %xmm0, %xmm8
    mulsd %xmm5, %xmm8
    movapd %xmm7, %xmm9
    subsd %xmm13, %xmm9
    subsd %xmm9, %xmm7
    movapd %xmm8, %xmm9
    subsd %xmm0, %xmm9
    subsd %xmm9, %xmm8
    movapd %xmm1, %xmm9
    mulsd %xmm13, %xmm9
    subsd %xmm7, %xmm13
    movapd %xmm0, %xmm10
    subsd %xmm8, %xmm10
    movapd %xmm8, %xmm11
    mulsd %xmm7, %xmm11
    subsd %xmm6, %xmm11
    mulsd %xmm10, %xmm7
    addsd %xmm11, %xmm7
    mulsd %xmm13, %xmm8
    addsd %xmm7, %xmm8
    mulsd %xmm13, %xmm10
    addsd %xmm8, %xmm10
    mulsd %xmm0, %xmm12
    addsd %xmm9, %xmm12
    addsd %xmm10, %xmm12
    movapd %xmm6, %xmm13
    addsd %xmm12, %xmm13
    subsd %xmm13, %xmm6
    addsd %xmm6, %xmm12
    movapd %xmm0, %xmm6
    addsd %xmm3, %xmm6
    movapd %xmm6, %xmm7
    subsd %xmm0, %xmm7
    movapd %xmm6, %xmm8
    subsd %xmm7, %xmm8
    subsd %xmm8, %xmm0
    movapd %xmm3, %xmm8
    subsd %xmm7, %xmm8
    addsd %xmm0, %xmm8
    addsd %xmm4, %xmm1
    addsd %xmm8, %xmm1
    movapd %xmm6, %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm6
    addsd %xmm6, %xmm1
    ucomisd %xmm0, %xmm2
    ja .l502_39
    jmp .l502_40
.l502_15:
    movapd %xmm6, %xmm0
    movapd %xmm6, (%rsp)
    callq rint
    movapd (%rsp), %xmm1
    movapd %xmm0, 32(%rsp)
    subsd %xmm0, %xmm1
    movapd .l502_0(%rip), %xmm0
    movapd %xmm1, 16(%rsp)
    andpd %xmm1, %xmm0
    ucomisd .l502_41(%rip), %xmm0
    jbe .l502_42
    movsd .l502_43(%rip), %xmm2
    subsd %xmm0, %xmm2
    movsd .l502_44(%rip), %xmm1
    mulsd %xmm2, %xmm1
    movsd .l502_26(%rip), %xmm0
    mulsd %xmm2, %xmm0
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    subsd %xmm3, %xmm0
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    movsd .l502_45(%rip), %xmm4
    movapd %xmm0, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    movsd .l502_46(%rip), %xmm5
    mulsd %xmm5, %xmm0
    subsd %xmm0, %xmm4
    mulsd %xmm5, %xmm3
    mulsd .l502_47(%rip), %xmm2
    subsd %xmm3, %xmm4
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_cos
    jmp .l502_48
.l502_35:
    xorpd %xmm4, %xmm4
    ucomisd %xmm4, %xmm2
    jne .l502_49
    jnp .l502_9
.l502_49:
    xorpd .l502_17(%rip), %xmm0
    subsd %xmm1, %xmm0
    addsd %xmm0, %xmm5
    movsd %xmm5, 16(%rsp)
    movsd .l502_38(%rip), %xmm3
    movapd %xmm2, %xmm0
    addsd %xmm3, %xmm0
    movsd %xmm1, (%rsp)
    movsd .l502_20(%rip), %xmm1
    addsd %xmm0, %xmm1
    subsd %xmm1, %xmm2
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    addsd %xmm2, %xmm1
    callq __lasm_log
    movapd %xmm1, %xmm4
    movsd (%rsp), %xmm5
    movapd %xmm5, %xmm1
    addsd %xmm0, %xmm1
    movapd %xmm1, %xmm2
    subsd %xmm5, %xmm2
    movapd %xmm1, %xmm3
    subsd %xmm2, %xmm3
    subsd %xmm3, %xmm5
    subsd %xmm2, %xmm0
    addsd %xmm5, %xmm0
    addsd 16(%rsp), %xmm4
    addsd %xmm0, %xmm4
    jmp .l502_50
.l502_37:
    movsd .l502_38(%rip), %xmm13
    xorpd %xmm1, %xmm1
    movapd %xmm6, %xmm0
    xorpd %xmm12, %xmm12
.l502_40:
    movsd %xmm13, 32(%rsp)
    movsd %xmm12, 16(%rsp)
    callq __lasm_stirling
    movapd %xmm0, %xmm4
    movapd (%rsp), %xmm0
    ucomisd .l502_36(%rip), %xmm0
    jae .l502_9
    movsd 32(%rsp), %xmm0
    movsd %xmm1, (%rsp)
    movsd 16(%rsp), %xmm1
    movapd %xmm4, 16(%rsp)
    callq __lasm_log
    movapd 16(%rsp), %xmm5
    movapd %xmm5, %xmm2
    subsd %xmm0, %xmm2
    xorpd .l502_17(%rip), %xmm0
    movapd %xmm2, %xmm3
    subsd %xmm5, %xmm3
    movapd %xmm2, %xmm4
    subsd %xmm3, %xmm4
    subsd %xmm4, %xmm5
    subsd %xmm3, %xmm0
    addsd %xmm5, %xmm0
    movsd (%rsp), %xmm4
    subsd %xmm1, %xmm4
    addsd %xmm0, %xmm4
    addsd %xmm2, %xmm4
    jmp .l502_9
.l502_42:
    movsd .l502_44(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l502_26(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l502_45(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    movsd .l502_46(%rip), %xmm5
    mulsd %xmm5, %xmm2
    subsd %xmm2, %xmm4
    mulsd %xmm5, %xmm3
    subsd %xmm3, %xmm4
    movsd .l502_47(%rip), %xmm2
    mulsd %xmm0, %xmm2
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_sin
.l502_48:
    movapd 32(%rsp), %xmm4
    mulsd .l502_43(%rip), %xmm4
    xorps %xmm1, %xmm1
    roundsd $9, %xmm4, %xmm1
    xorpd %xmm3, %xmm3
    movapd 16(%rsp), %xmm2
    cmpltpd %xmm3, %xmm2
    cmpeqpd %xmm4, %xmm1
    xorpd %xmm2, %xmm1
    movd %xmm1, %eax
    movapd .l502_17(%rip), %xmm5
    movapd %xmm0, %xmm1
    testb $1, %al
    movapd (%rsp), %xmm4
    jne .l502_51
    movapd %xmm0, %xmm1
    xorpd %xmm5, %xmm1
.l502_51:
    xorl %eax, %eax
    ucomisd %xmm1, %xmm3
    setbe %al
    leal -1(%rax,%rax), %eax
    movl %eax, (%rbx)
    xorpd %xmm4, %xmm5
    movsd .l502_38(%rip), %xmm6
    movapd %xmm6, %xmm2
    subsd %xmm4, %xmm2
    movsd .l502_20(%rip), %xmm1
    addsd %xmm2, %xmm1
    subsd %xmm1, %xmm5
    subsd %xmm2, %xmm1
    addsd %xmm6, %xmm1
    addsd %xmm5, %xmm1
    movsd .l502_36(%rip), %xmm5
    ucomisd %xmm2, %xmm5
    jbe .l502_52
    movapd %xmm0, (%rsp)
    movsd .l502_38(%rip), %xmm7
    xorpd %xmm0, %xmm0
    movsd .l502_26(%rip), %xmm8
    movapd %xmm7, %xmm6
.l502_53:
    movapd %xmm2, %xmm9
    mulsd %xmm8, %xmm9
    movapd %xmm9, %xmm11
    subsd %xmm2, %xmm11
    movapd %xmm2, %xmm10
    mulsd %xmm2, %xmm3
    movapd %xmm2, %xmm12
    addsd %xmm7, %xmm12
    movapd %xmm12, %xmm13
    subsd %xmm2, %xmm13
    movapd %xmm7, %xmm14
    subsd %xmm13, %xmm14
    subsd %xmm12, %xmm13
    addsd %xmm2, %xmm13
    mulsd %xmm6, %xmm2
    movapd %xmm6, %xmm4
    mulsd %xmm8, %xmm4
    movapd %xmm4, %xmm15
    subsd %xmm6, %xmm15
    subsd %xmm15, %xmm4
    subsd %xmm11, %xmm9
    movapd %xmm1, %xmm11
    mulsd %xmm6, %xmm11
    subsd %xmm4, %xmm6
    subsd %xmm9, %xmm10
    movapd %xmm9, %xmm15
    mulsd %xmm4, %xmm15
    subsd %xmm2, %xmm15
    mulsd %xmm10, %xmm4
    addsd %xmm15, %xmm4
    mulsd %xmm6, %xmm9
    addsd %xmm4, %xmm9
    mulsd %xmm6, %xmm10
    addsd %xmm9, %xmm10
    addsd %xmm11, %xmm3
    movapd %xmm3, %xmm4
    addsd %xmm10, %xmm4
    movapd %xmm2, %xmm6
    addsd %xmm4, %xmm6
    subsd %xmm6, %xmm2
    movapd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    addsd %xmm14, %xmm13
    addsd %xmm0, %xmm1
    movapd %xmm1, %xmm4
    addsd %xmm13, %xmm4
    movapd %xmm12, %xmm2
    addsd %xmm4, %xmm2
    subsd %xmm2, %xmm12
    movapd %xmm12, %xmm1
    addsd %xmm4, %xmm1
    ucomisd %xmm2, %xmm5
    ja .l502_53
    mulsd .l502_44(%rip), %xmm3
    movapd (%rsp), %xmm0
.l502_52:
    movsd .l502_44(%rip), %xmm5
    mulsd %xmm6, %xmm5
    movsd .l502_26(%rip), %xmm10
    movapd %xmm6, %xmm4
    mulsd %xmm10, %xmm4
    movapd %xmm4, %xmm7
    subsd %xmm6, %xmm7
    subsd %xmm7, %xmm4
    movapd %xmm6, %xmm7
    subsd %xmm4, %xmm7
    movsd .l502_45(%rip), %xmm8
    movapd %xmm4, %xmm9
    mulsd %xmm8, %xmm9
    subsd %xmm5, %xmm9
    mulsd %xmm7, %xmm8
    addsd %xmm9, %xmm8
    movsd .l502_46(%rip), %xmm9
    mulsd %xmm9, %xmm4
    subsd %xmm4, %xmm8
    mulsd %xmm9, %xmm7
    subsd %xmm7, %xmm8
    mulsd .l502_47(%rip), %xmm6
    addsd %xmm3, %xmm6
    addsd %xmm8, %xmm6
    movapd %xmm5, %xmm3
    addsd %xmm6, %xmm3
    subsd %xmm3, %xmm5
    addsd %xmm6, %xmm5
    andpd .l502_0(%rip), %xmm0
    movapd %xmm3, %xmm8
    divsd %xmm0, %xmm8
    movapd %xmm0, %xmm4
    mulsd %xmm8, %xmm4
    movapd %xmm8, %xmm6
    mulsd %xmm10, %xmm6
    mulsd %xmm0, %xmm10
    movapd %xmm6, %xmm7
    subsd %xmm8, %xmm7
    movapd %xmm8, %xmm11
    subsd %xmm7, %xmm6
    movapd %xmm10, %xmm7
    subsd %xmm0, %xmm7
    subsd %xmm7, %xmm10
    movapd %xmm8, %xmm7
    subsd %xmm6, %xmm7
    movapd %xmm0, %xmm8
    subsd %xmm10, %xmm8
    movapd %xmm10, %xmm9
    mulsd %xmm6, %xmm9
    subsd %xmm4, %xmm9
    mulsd %xmm8, %xmm6
    addsd %xmm9, %xmm6
    mulsd %xmm7, %xmm10
    addsd %xmm6, %xmm10
    mulsd %xmm7, %xmm8
    addsd %xmm10, %xmm8
    subsd %xmm4, %xmm3
    subsd %xmm8, %xmm3
    addsd %xmm5, %xmm3
    movsd .l502_54(%rip), %xmm4
    mulsd %xmm11, %xmm4
    addsd %xmm3, %xmm4
    divsd %xmm0, %xmm4
    movapd %xmm11, %xmm0
    addsd %xmm4, %xmm0
    movsd %xmm0, 16(%rsp)
    subsd %xmm0, %xmm11
    addsd %xmm4, %xmm11
    movsd %xmm11, 32(%rsp)
    movapd %xmm2, %xmm0
    callq __lasm_stirling
    movapd %xmm0, 48(%rsp)
    movsd %xmm1, (%rsp)
    movsd 16(%rsp), %xmm0
    movsd 32(%rsp), %xmm1
    callq __lasm_log
    movapd %xmm1, %xmm4
    movapd %xmm0, %xmm1
    movapd 48(%rsp), %xmm5
    subsd %xmm5, %xmm1
    xorpd .l502_17(%rip), %xmm5
    movapd %xmm1, %xmm2
    subsd %xmm0, %xmm2
    movapd %xmm1, %xmm3
    subsd %xmm2, %xmm3
    subsd %xmm3, %xmm0
    subsd %xmm2, %xmm5
    addsd %xmm0, %xmm5
    subsd (%rsp), %xmm4
    addsd %xmm5, %xmm4
.l502_50:
    addsd %xmm1, %xmm4
    jmp .l502_9
    .section .rodata
    .balign 16
.l502_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l502_3:
    .quad 0x7ff0000000000000
.l502_5:
    .quad 0x3c90000000000000
.l502_10:
    .quad 0x43b0000000000000
.l502_17:
    .quad 0x8000000000000000, 0x8000000000000000
.l502_18:
    .quad 0x7ff8000000000000
.l502_19:
    .quad 0xfff0000000000000
.l502_20:
    .quad 0xbff0000000000000
.l502_21:
    .quad 0x3ff8000000000000
.l502_22:
    .quad 0xc000000000000000, 0xbff0000000000000
.l502_23:
    .quad 0x3f60000000000000
.l502_25:
    .quad 0x3fe2788cfc6fb619
.l502_26:
    .quad 0x41a0000002000000
.l502_27:
    .quad 0x3fe2788d00000000
.l502_28:
    .quad 0x3e3c824f38000000
.l502_29:
    .quad 0xbc56cb90701fbfab
.l502_30:
    .quad 0x3fc5b40cb100c306
.l502_31:
    .quad 0xbfca8b9c17aa6149
.l502_32:
    .quad 0x3fd151322ac7d848
.l502_33:
    .quad 0xbfd9a4d55beab2d7
.l502_34:
    .quad 0x3fea51a6625307d3
.l502_36:
    .quad 0x402e000000000000
.l502_38:
    .quad 0x3ff0000000000000
.l502_41:
    .quad 0x3fd0000000000000
.l502_43:
    .quad 0x3fe0000000000000
.l502_44:
    .quad 0x400921fb54442d18
.l502_45:
    .quad 0x400921fb58000000
.l502_46:
    .quad 0x3e5dde9740000000
.l502_47:
    .quad 0x3ca1a62633145c07
.l502_54:
    .quad 0x8000000000000000
    .balign 4

lgamma:
    movl $signgam, %edi
    jmp lgamma_r

__lasm_bessel:
    pushq %rbp
    pushq %rbx
    subq $104, %rsp
    movl %esi, %ebp
    movl %edi, %ebx
    movsd .l504_0(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    movsd %xmm0, 32(%rsp)
    jbe .l504_1
    movsd .l504_2(%rip), %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm4, %xmm6
    mulsd %xmm4, %xmm6
    movsd .l504_3(%rip), %xmm5
    movapd %xmm4, %xmm1
    mulsd %xmm5, %xmm1
    movapd %xmm1, %xmm2
    subsd %xmm4, %xmm2
    subsd %xmm2, %xmm1
    movapd %xmm4, %xmm2
    subsd %xmm1, %xmm2
    movapd %xmm1, %xmm3
    mulsd %xmm1, %xmm3
    movsd %xmm6, 40(%rsp)
    subsd %xmm6, %xmm3
    movsd %xmm2, 8(%rsp)
    mulsd %xmm2, %xmm1
    addsd %xmm1, %xmm3
    testl %ebx, %ebx
    je .l504_4
    movapd %xmm4, %xmm13
    jmp .l504_5
.l504_1:
    movsd .l504_6(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l504_7
    leal (,%rbx,4), %eax
    cvtsi2sd %eax, %xmm9
    xorpd %xmm10, %xmm10
    movsd .l504_8(%rip), %xmm5
    movl $1, %eax
    movl $8, %ecx
    movapd .l504_9(%rip), %xmm1
    movsd .l504_10(%rip), %xmm2
    movapd .l504_11(%rip), %xmm3
    movsd .l504_12(%rip), %xmm4
    movl $1, %edx
    movapd %xmm5, %xmm11
.l504_13:
    movapd %xmm5, %xmm7
    xorps %xmm6, %xmm6
    cvtsi2sd %eax, %xmm6
    mulsd %xmm6, %xmm6
    movapd %xmm9, %xmm5
    subsd %xmm6, %xmm5
    xorps %xmm6, %xmm6
    cvtsi2sd %ecx, %xmm6
    mulsd %xmm7, %xmm5
    mulsd %xmm0, %xmm6
    divsd %xmm6, %xmm5
    movapd %xmm5, %xmm6
    andpd %xmm1, %xmm6
    andpd %xmm1, %xmm7
    ucomisd %xmm7, %xmm6
    ja .l504_14
    ucomisd %xmm6, %xmm2
    ja .l504_14
    movapd %xmm5, %xmm6
    testb $2, %dl
    je .l504_15
    movapd %xmm5, %xmm6
    xorpd %xmm3, %xmm6
.l504_15:
    movapd %xmm6, %xmm7
    testb $1, %dl
    je .l504_16
    movapd %xmm4, %xmm7
.l504_16:
    movapd %xmm4, %xmm8
    je .l504_17
    movapd %xmm6, %xmm8
.l504_17:
    addsd %xmm7, %xmm11
    addsd %xmm8, %xmm10
    incl %edx
    addl $2, %eax
    addl $8, %ecx
    cmpl $60, %edx
    jne .l504_13
    jmp .l504_14
.l504_4:
    movsd .l504_8(%rip), %xmm13
.l504_5:
    addsd %xmm3, %xmm1
    movsd 8(%rsp), %xmm0
    mulsd %xmm0, %xmm0
    movsd %xmm0, 8(%rsp)
    xorpd %xmm0, %xmm0
    je .l504_18
    movapd %xmm4, %xmm0
.l504_18:
    movsd %xmm4, 80(%rsp)
    movapd %xmm0, 64(%rsp)
    movsd 8(%rsp), %xmm0
    addsd %xmm1, %xmm0
    movsd %xmm0, 8(%rsp)
    movsd 40(%rsp), %xmm0
    movapd %xmm0, %xmm2
    mulsd %xmm5, %xmm2
    movapd %xmm2, %xmm1
    subsd %xmm0, %xmm1
    subsd %xmm1, %xmm2
    movsd %xmm2, 96(%rsp)
    subsd %xmm2, %xmm0
    movsd %xmm0, 88(%rsp)
    movl $2, %eax
    movsd .l504_8(%rip), %xmm4
    xorpd %xmm10, %xmm10
    xorpd %xmm3, %xmm3
    movapd %xmm13, %xmm2
    xorpd %xmm1, %xmm1
    movsd %xmm1, 24(%rsp)
    xorpd %xmm9, %xmm9
    xorpd %xmm11, %xmm11
.l504_19:
    movsd %xmm3, 16(%rsp)
    movsd %xmm2, (%rsp)
    leal -1(%rax), %ecx
    xorps %xmm8, %xmm8
    cvtsi2sd %ecx, %xmm8
    movapd %xmm4, %xmm1
    divsd %xmm8, %xmm1
    movapd %xmm1, %xmm6
    mulsd %xmm8, %xmm6
    movapd %xmm1, %xmm7
    mulsd %xmm5, %xmm7
    movapd %xmm8, %xmm12
    mulsd %xmm5, %xmm12
    movapd %xmm7, %xmm15
    subsd %xmm1, %xmm15
    subsd %xmm15, %xmm7
    movapd %xmm12, %xmm15
    subsd %xmm8, %xmm15
    subsd %xmm15, %xmm12
    movapd %xmm1, %xmm15
    subsd %xmm7, %xmm15
    movapd %xmm8, %xmm14
    subsd %xmm12, %xmm14
    movapd %xmm12, %xmm3
    mulsd %xmm7, %xmm3
    subsd %xmm6, %xmm3
    mulsd %xmm14, %xmm7
    addsd %xmm3, %xmm7
    mulsd %xmm15, %xmm12
    addsd %xmm7, %xmm12
    mulsd %xmm15, %xmm14
    addsd %xmm12, %xmm14
    movapd %xmm4, %xmm3
    subsd %xmm6, %xmm3
    subsd %xmm14, %xmm3
    movapd %xmm1, %xmm6
    mulsd .l504_20(%rip), %xmm6
    subsd %xmm6, %xmm3
    divsd %xmm8, %xmm3
    movapd %xmm1, %xmm6
    addsd %xmm3, %xmm6
    subsd %xmm6, %xmm1
    addsd %xmm3, %xmm1
    addsd %xmm11, %xmm1
    movapd %xmm9, %xmm11
    addsd %xmm6, %xmm11
    movapd %xmm11, %xmm3
    subsd %xmm9, %xmm3
    movapd %xmm11, %xmm7
    subsd %xmm3, %xmm7
    subsd %xmm7, %xmm9
    subsd %xmm3, %xmm6
    addsd %xmm9, %xmm6
    addsd %xmm1, %xmm6
    movapd %xmm11, %xmm9
    addsd %xmm6, %xmm9
    subsd %xmm9, %xmm11
    addsd %xmm6, %xmm11
    movapd %xmm9, %xmm12
    movapd %xmm11, %xmm15
    testl %ebx, %ebx
    je .l504_21
    movapd %xmm9, %xmm1
    addsd %xmm9, %xmm1
    movapd %xmm1, %xmm3
    subsd %xmm9, %xmm3
    movapd %xmm1, %xmm6
    subsd %xmm3, %xmm6
    movapd %xmm9, %xmm7
    subsd %xmm6, %xmm7
    movapd %xmm9, %xmm6
    subsd %xmm3, %xmm6
    addsd %xmm7, %xmm6
    movapd %xmm11, %xmm3
    addsd %xmm11, %xmm3
    addsd %xmm6, %xmm3
    movapd %xmm1, %xmm12
    addsd %xmm3, %xmm12
    subsd %xmm12, %xmm1
    addsd %xmm3, %xmm1
    cvtsi2sd %eax, %xmm0
    movapd %xmm4, %xmm7
    divsd %xmm0, %xmm7
    movapd %xmm7, %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm7, %xmm6
    mulsd %xmm5, %xmm6
    movapd %xmm0, %xmm14
    mulsd %xmm5, %xmm14
    movapd %xmm6, %xmm3
    subsd %xmm7, %xmm3
    subsd %xmm3, %xmm6
    movapd %xmm14, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm14
    movapd %xmm7, %xmm3
    subsd %xmm6, %xmm3
    movapd %xmm0, %xmm15
    subsd %xmm14, %xmm15
    movapd %xmm14, %xmm5
    mulsd %xmm6, %xmm5
    subsd %xmm2, %xmm5
    mulsd %xmm15, %xmm6
    addsd %xmm5, %xmm6
    movsd .l504_3(%rip), %xmm5
    mulsd %xmm3, %xmm14
    addsd %xmm6, %xmm14
    mulsd %xmm3, %xmm15
    addsd %xmm14, %xmm15
    subsd %xmm2, %xmm4
    subsd %xmm15, %xmm4
    movapd %xmm7, %xmm2
    mulsd .l504_12(%rip), %xmm2
    addsd %xmm4, %xmm2
    divsd %xmm0, %xmm2
    movapd %xmm7, %xmm0
    addsd %xmm2, %xmm0
    subsd %xmm0, %xmm7
    addsd %xmm2, %xmm7
    addsd %xmm1, %xmm7
    movapd %xmm0, %xmm15
    addsd %xmm12, %xmm15
    movapd %xmm15, %xmm1
    subsd %xmm12, %xmm1
    movapd %xmm15, %xmm2
    subsd %xmm1, %xmm2
    subsd %xmm2, %xmm12
    subsd %xmm1, %xmm0
    addsd %xmm12, %xmm0
    addsd %xmm7, %xmm0
    movapd %xmm15, %xmm12
    addsd %xmm0, %xmm12
    subsd %xmm12, %xmm15
    addsd %xmm0, %xmm15
.l504_21:
    movsd 40(%rsp), %xmm4
    movapd %xmm4, %xmm1
    mulsd %xmm13, %xmm1
    movapd %xmm13, %xmm0
    mulsd %xmm5, %xmm0
    movapd %xmm0, %xmm2
    subsd %xmm13, %xmm2
    subsd %xmm2, %xmm0
    movsd 8(%rsp), %xmm2
    mulsd %xmm13, %xmm2
    subsd %xmm0, %xmm13
    movsd 96(%rsp), %xmm6
    movapd %xmm6, %xmm3
    mulsd %xmm0, %xmm3
    subsd %xmm1, %xmm3
    movsd 88(%rsp), %xmm7
    mulsd %xmm7, %xmm0
    addsd %xmm3, %xmm0
    movapd %xmm6, %xmm3
    mulsd %xmm13, %xmm3
    addsd %xmm0, %xmm3
    mulsd %xmm7, %xmm13
    addsd %xmm3, %xmm13
    mulsd %xmm4, %xmm10
    addsd %xmm2, %xmm10
    addsd %xmm13, %xmm10
    movapd %xmm1, %xmm6
    addsd %xmm10, %xmm6
    subsd %xmm6, %xmm1
    addsd %xmm10, %xmm1
    xorpd .l504_11(%rip), %xmm8
    leal -1(%rax,%rbx), %ecx
    xorps %xmm13, %xmm13
    cvtsi2sd %ecx, %xmm13
    mulsd %xmm8, %xmm13
    movapd %xmm6, %xmm10
    divsd %xmm13, %xmm10
    movapd %xmm13, %xmm14
    mulsd %xmm10, %xmm14
    movapd %xmm10, %xmm0
    mulsd %xmm5, %xmm0
    movapd %xmm13, %xmm2
    mulsd %xmm5, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm10, %xmm3
    subsd %xmm3, %xmm0
    movapd %xmm2, %xmm3
    subsd %xmm13, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm10, %xmm3
    subsd %xmm0, %xmm3
    movapd %xmm5, %xmm8
    movapd %xmm13, %xmm5
    subsd %xmm2, %xmm5
    movapd %xmm2, %xmm7
    mulsd %xmm0, %xmm7
    subsd %xmm14, %xmm7
    mulsd %xmm5, %xmm0
    addsd %xmm7, %xmm0
    mulsd %xmm3, %xmm2
    addsd %xmm0, %xmm2
    mulsd %xmm3, %xmm5
    addsd %xmm2, %xmm5
    subsd %xmm14, %xmm6
    subsd %xmm5, %xmm6
    addsd %xmm1, %xmm6
    movapd %xmm10, %xmm0
    mulsd .l504_20(%rip), %xmm0
    subsd %xmm0, %xmm6
    divsd %xmm13, %xmm6
    movapd %xmm10, %xmm13
    addsd %xmm6, %xmm13
    subsd %xmm13, %xmm10
    addsd %xmm6, %xmm10
    testl %ebp, %ebp
    je .l504_22
    movapd %xmm13, %xmm1
    mulsd %xmm12, %xmm1
    movapd %xmm13, %xmm0
    mulsd %xmm8, %xmm0
    movapd %xmm12, %xmm2
    mulsd %xmm8, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm13, %xmm3
    subsd %xmm3, %xmm0
    movapd %xmm2, %xmm3
    subsd %xmm12, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm13, %xmm3
    subsd %xmm0, %xmm3
    movapd %xmm10, %xmm5
    mulsd %xmm12, %xmm5
    subsd %xmm2, %xmm12
    movapd %xmm0, %xmm6
    mulsd %xmm2, %xmm6
    subsd %xmm1, %xmm6
    mulsd %xmm12, %xmm0
    addsd %xmm6, %xmm0
    mulsd %xmm3, %xmm2
    addsd %xmm0, %xmm2
    mulsd %xmm3, %xmm12
    addsd %xmm2, %xmm12
    mulsd %xmm13, %xmm15
    addsd %xmm5, %xmm15
    addsd %xmm12, %xmm15
    movapd %xmm1, %xmm0
    addsd %xmm15, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm15, %xmm1
    movapd 64(%rsp), %xmm4
    movapd %xmm4, %xmm2
    addsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm4, %xmm3
    movapd %xmm2, %xmm5
    subsd %xmm3, %xmm5
    subsd %xmm5, %xmm4
    subsd %xmm3, %xmm0
    addsd %xmm4, %xmm0
    movsd 24(%rsp), %xmm3
    addsd %xmm1, %xmm3
    addsd %xmm0, %xmm3
    movapd %xmm2, %xmm0
    addsd %xmm3, %xmm0
    movapd %xmm0, 64(%rsp)
    subsd %xmm0, %xmm2
    addsd %xmm2, %xmm3
    movsd %xmm3, 24(%rsp)
.l504_22:
    movsd (%rsp), %xmm3
    movapd %xmm3, %xmm0
    addsd %xmm13, %xmm0
    movapd %xmm0, %xmm1
    subsd %xmm3, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    subsd %xmm2, %xmm3
    movapd %xmm13, %xmm2
    subsd %xmm1, %xmm2
    addsd %xmm3, %xmm2
    movsd 16(%rsp), %xmm1
    addsd %xmm10, %xmm1
    addsd %xmm2, %xmm1
    movapd %xmm0, %xmm2
    addsd %xmm1, %xmm2
    subsd %xmm2, %xmm0
    movapd %xmm0, %xmm3
    addsd %xmm1, %xmm3
    movapd %xmm13, %xmm0
    andpd .l504_9(%rip), %xmm0
    movsd .l504_23(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    movsd .l504_3(%rip), %xmm5
    movsd .l504_8(%rip), %xmm4
    ja .l504_24
    leal 1(%rax), %ecx
    cmpl $90, %eax
    movl %ecx, %eax
    jne .l504_19
.l504_24:
    testl %ebp, %ebp
    je .l504_25
    xorpd %xmm1, %xmm1
    movsd 80(%rsp), %xmm0
    movsd %xmm2, (%rsp)
    movsd %xmm3, 16(%rsp)
    callq __lasm_log
    movsd .l504_3(%rip), %xmm13
    movsd .l504_26(%rip), %xmm3
    movapd %xmm0, %xmm2
    addsd %xmm3, %xmm2
    movapd %xmm2, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm2, %xmm5
    subsd %xmm4, %xmm5
    subsd %xmm5, %xmm0
    subsd %xmm4, %xmm3
    addsd %xmm0, %xmm3
    addsd .l504_27(%rip), %xmm1
    addsd %xmm3, %xmm1
    movapd %xmm2, %xmm3
    addsd %xmm1, %xmm3
    subsd %xmm3, %xmm2
    addsd %xmm1, %xmm2
    movsd (%rsp), %xmm6
    movapd %xmm6, %xmm0
    mulsd %xmm3, %xmm0
    movapd %xmm6, %xmm1
    mulsd %xmm13, %xmm1
    movapd %xmm3, %xmm4
    mulsd %xmm13, %xmm4
    movapd %xmm1, %xmm5
    subsd %xmm6, %xmm5
    subsd %xmm5, %xmm1
    movapd %xmm4, %xmm5
    subsd %xmm3, %xmm5
    subsd %xmm5, %xmm4
    movapd %xmm6, %xmm5
    movapd %xmm6, %xmm8
    subsd %xmm1, %xmm5
    movsd 16(%rsp), %xmm7
    mulsd %xmm3, %xmm7
    subsd %xmm4, %xmm3
    movapd %xmm1, %xmm6
    mulsd %xmm4, %xmm6
    subsd %xmm0, %xmm6
    mulsd %xmm3, %xmm1
    addsd %xmm6, %xmm1
    mulsd %xmm5, %xmm4
    addsd %xmm1, %xmm4
    mulsd %xmm5, %xmm3
    addsd %xmm4, %xmm3
    mulsd %xmm8, %xmm2
    addsd %xmm7, %xmm2
    addsd %xmm3, %xmm2
    movapd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    subsd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    testl %ebx, %ebx
    je .l504_28
    movsd .l504_2(%rip), %xmm3
    movapd 64(%rsp), %xmm8
    movapd %xmm8, %xmm2
    mulsd %xmm3, %xmm2
    movapd %xmm2, %xmm4
    addsd %xmm2, %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm13, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm2, %xmm6
    subsd %xmm6, %xmm5
    movapd %xmm2, %xmm6
    subsd %xmm5, %xmm6
    movapd %xmm5, %xmm7
    addsd %xmm5, %xmm7
    subsd %xmm4, %xmm7
    xorpd %xmm12, %xmm12
    mulsd %xmm12, %xmm5
    addsd %xmm7, %xmm5
    movapd %xmm6, %xmm7
    addsd %xmm6, %xmm7
    addsd %xmm5, %xmm7
    mulsd %xmm12, %xmm6
    addsd %xmm7, %xmm6
    subsd %xmm4, %xmm8
    subsd %xmm6, %xmm8
    movsd 24(%rsp), %xmm5
    addsd %xmm8, %xmm5
    movapd %xmm2, %xmm4
    mulsd %xmm12, %xmm4
    subsd %xmm4, %xmm5
    mulsd %xmm3, %xmm5
    movapd %xmm2, %xmm3
    addsd %xmm5, %xmm3
    subsd %xmm3, %xmm2
    addsd %xmm5, %xmm2
    movsd .l504_8(%rip), %xmm11
    movapd %xmm11, %xmm4
    movsd 32(%rsp), %xmm10
    divsd %xmm10, %xmm4
    movapd %xmm4, %xmm5
    mulsd %xmm10, %xmm5
    movapd %xmm4, %xmm6
    mulsd %xmm13, %xmm6
    mulsd %xmm10, %xmm13
    movapd %xmm6, %xmm7
    subsd %xmm4, %xmm7
    subsd %xmm7, %xmm6
    movapd %xmm13, %xmm7
    subsd %xmm10, %xmm7
    subsd %xmm7, %xmm13
    movapd %xmm4, %xmm7
    subsd %xmm6, %xmm7
    movapd %xmm10, %xmm8
    subsd %xmm13, %xmm8
    movapd %xmm13, %xmm9
    mulsd %xmm6, %xmm9
    subsd %xmm5, %xmm9
    mulsd %xmm8, %xmm6
    addsd %xmm9, %xmm6
    mulsd %xmm7, %xmm13
    addsd %xmm6, %xmm13
    mulsd %xmm7, %xmm8
    addsd %xmm13, %xmm8
    subsd %xmm5, %xmm11
    subsd %xmm8, %xmm11
    mulsd %xmm4, %xmm12
    subsd %xmm12, %xmm11
    divsd %xmm10, %xmm11
    movapd %xmm4, %xmm5
    addsd %xmm11, %xmm5
    subsd %xmm5, %xmm4
    addsd %xmm11, %xmm4
    addsd %xmm2, %xmm4
    movapd %xmm5, %xmm7
    addsd %xmm3, %xmm7
    movapd %xmm7, %xmm2
    subsd %xmm3, %xmm2
    movapd %xmm7, %xmm6
    subsd %xmm2, %xmm6
    subsd %xmm6, %xmm3
    subsd %xmm2, %xmm5
    addsd %xmm3, %xmm5
    addsd %xmm4, %xmm5
    movapd %xmm7, %xmm6
    addsd %xmm5, %xmm6
    subsd %xmm6, %xmm7
    addsd %xmm5, %xmm7
    jmp .l504_29
.l504_7:
    xorpd %xmm10, %xmm10
    movsd .l504_8(%rip), %xmm11
.l504_14:
    movsd %xmm11, 16(%rsp)
    movsd %xmm10, (%rsp)
    leaq 56(%rsp), %rdi
    leaq 48(%rsp), %rsi
    callq sincos
    testl %ebx, %ebx
    je .l504_30
    movsd 56(%rsp), %xmm3
    movsd 48(%rsp), %xmm2
    movapd %xmm3, %xmm1
    subsd %xmm2, %xmm1
    addsd %xmm2, %xmm3
    xorpd .l504_11(%rip), %xmm3
    jmp .l504_31
.l504_30:
    movsd 48(%rsp), %xmm2
    movsd 56(%rsp), %xmm3
    movapd %xmm2, %xmm1
    addsd %xmm3, %xmm1
    subsd %xmm2, %xmm3
.l504_31:
    testl %ebp, %ebp
    movsd 32(%rsp), %xmm0
    movsd (%rsp), %xmm2
    movsd 16(%rsp), %xmm4
    je .l504_32
    mulsd %xmm3, %xmm4
    mulsd %xmm1, %xmm2
    addsd %xmm4, %xmm2
    jmp .l504_33
.l504_32:
    mulsd %xmm1, %xmm4
    mulsd %xmm3, %xmm2
    subsd %xmm2, %xmm4
    movapd %xmm4, %xmm2
.l504_33:
    mulsd .l504_34(%rip), %xmm2
    movsd %xmm2, (%rsp)
    callq sqrt
    movsd (%rsp), %xmm2
    divsd %xmm0, %xmm2
    jmp .l504_25
.l504_28:
    movapd 64(%rsp), %xmm6
    movsd 24(%rsp), %xmm7
.l504_29:
    movapd %xmm1, %xmm2
    subsd %xmm6, %xmm2
    xorpd .l504_11(%rip), %xmm6
    subsd %xmm7, %xmm0
    movapd %xmm2, %xmm3
    subsd %xmm1, %xmm3
    movapd %xmm2, %xmm4
    subsd %xmm3, %xmm4
    subsd %xmm4, %xmm1
    subsd %xmm3, %xmm6
    addsd %xmm1, %xmm6
    addsd %xmm0, %xmm6
    movapd %xmm2, %xmm0
    addsd %xmm6, %xmm0
    subsd %xmm0, %xmm2
    addsd %xmm6, %xmm2
    movsd .l504_35(%rip), %xmm3
    movapd %xmm0, %xmm1
    divsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    mulsd %xmm3, %xmm4
    movsd .l504_3(%rip), %xmm5
    mulsd %xmm1, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm1, %xmm6
    subsd %xmm6, %xmm5
    movapd %xmm1, %xmm6
    subsd %xmm5, %xmm6
    movsd .l504_36(%rip), %xmm7
    movapd %xmm5, %xmm8
    mulsd %xmm7, %xmm8
    subsd %xmm4, %xmm8
    movsd .l504_37(%rip), %xmm9
    mulsd %xmm9, %xmm5
    subsd %xmm5, %xmm8
    mulsd %xmm6, %xmm7
    addsd %xmm8, %xmm7
    mulsd %xmm9, %xmm6
    subsd %xmm6, %xmm7
    subsd %xmm4, %xmm0
    subsd %xmm7, %xmm0
    addsd %xmm2, %xmm0
    movsd .l504_38(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd %xmm0, %xmm2
    divsd %xmm3, %xmm2
    addsd %xmm1, %xmm2
.l504_25:
    movapd %xmm2, %xmm0
    addq $104, %rsp
    popq %rbx
    popq %rbp
    retq
    .section .rodata
    .balign 8
.l504_0:
    .quad 0x4039000000000000
.l504_2:
    .quad 0x3fe0000000000000
.l504_3:
    .quad 0x41a0000002000000
.l504_6:
    .quad 0x43b0000000000000
.l504_8:
    .quad 0x3ff0000000000000
    .balign 16
.l504_9:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l504_10:
    .quad 0x3c30000000000000
.l504_11:
    .quad 0x8000000000000000, 0x8000000000000000
.l504_12:
    .quad 0x8000000000000000
.l504_20:
    .quad 0x0000000000000000
.l504_23:
    .quad 0x3910000000000000
.l504_26:
    .quad 0x3fe2788cfc6fb619
.l504_27:
    .quad 0xbc56cb90701fbfab
.l504_34:
    .quad 0x3fe20dd750429b6d
.l504_35:
    .quad 0x3ff921fb54442d18
.l504_36:
    .quad 0x3ff921fb58000000
.l504_37:
    .quad 0x3e4dde9740000000
.l504_38:
    .quad 0xbc91a62633145c07
    .balign 4

j0:
    movapd .l505_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l505_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l505_2
    movapd %xmm1, %xmm0
    xorl %edi, %edi
    xorl %esi, %esi
    jmp __lasm_bessel
.l505_2:
    movapd %xmm0, %xmm1
    cmpordsd %xmm0, %xmm1
    andnpd %xmm0, %xmm1
    movapd %xmm1, %xmm0
    retq
    .section .rodata
    .balign 16
.l505_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l505_1:
    .quad 0x7ff0000000000000
    .balign 4

j1:
    movapd %xmm0, %xmm3
    movapd .l506_0(%rip), %xmm0
    andpd %xmm3, %xmm0
    movsd .l506_1(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l506_2
    movsd .l506_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l506_4
    mulsd .l506_5(%rip), %xmm3
    jmp .l506_6
.l506_2:
    ucomisd %xmm3, %xmm3
    jp .l506_6
    andpd .l506_7(%rip), %xmm3
    jmp .l506_6
.l506_4:
    subq $24, %rsp
    movl $1, %edi
    xorl %esi, %esi
    movapd %xmm3, (%rsp)
    callq __lasm_bessel
    movapd (%rsp), %xmm3
    movapd .l506_7(%rip), %xmm1
    xorpd %xmm0, %xmm1
    xorpd %xmm2, %xmm2
    cmpltsd %xmm2, %xmm3
    movapd %xmm3, %xmm2
    andnpd %xmm0, %xmm2
    andpd %xmm1, %xmm3
    orpd %xmm2, %xmm3
    addq $24, %rsp
.l506_6:
    movapd %xmm3, %xmm0
    retq
    .section .rodata
    .balign 16
.l506_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l506_1:
    .quad 0x7ff0000000000000
.l506_3:
    .quad 0x3e40000000000000
.l506_5:
    .quad 0x3fe0000000000000
.l506_7:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

y0:
    movq %xmm0, %rax
    movq %rax, %rcx
    btrq $63, %rcx
    movabsq $-4503599627370496, %rdx
    addq %rcx, %rdx
    shrq $53, %rdx
    cmpl $1023, %edx
    setb %cl
    testq %rax, %rax
    setns %dl
    andb %cl, %dl
    decq %rax
    movabsq $4503599627370495, %rcx
    cmpq %rcx, %rax
    setb %al
    orb %dl, %al
    je .l507_0
    xorl %edi, %edi
    movl $1, %esi
    jmp __lasm_bessel
.l507_0:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jne .l507_1
    jp .l507_1
    movsd .l507_2(%rip), %xmm1
    jmp .l507_3
.l507_1:
    ucomisd .l507_4(%rip), %xmm0
    jae .l507_3
    xorpd %xmm2, %xmm2
    movapd %xmm0, %xmm1
    cmpltsd %xmm2, %xmm1
    movsd .l507_5(%rip), %xmm2
    andpd %xmm1, %xmm2
    andnpd %xmm0, %xmm1
    orpd %xmm2, %xmm1
.l507_3:
    movapd %xmm1, %xmm0
    retq
    .section .rodata
    .balign 8
.l507_2:
    .quad 0xfff0000000000000
.l507_4:
    .quad 0x7ff0000000000000
.l507_5:
    .quad 0x7ff8000000000000
    .balign 4

y1:
    movq %xmm0, %rax
    movq %rax, %rcx
    btrq $63, %rcx
    movabsq $-4503599627370496, %rdx
    addq %rcx, %rdx
    shrq $53, %rdx
    cmpl $1023, %edx
    setb %cl
    testq %rax, %rax
    setns %dl
    andb %cl, %dl
    decq %rax
    movabsq $4503599627370495, %rcx
    cmpq %rcx, %rax
    setb %al
    orb %dl, %al
    je .l508_0
    movsd .l508_1(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l508_2
    mulsd .l508_3(%rip), %xmm0
    movsd .l508_4(%rip), %xmm1
    divsd %xmm0, %xmm1
    jmp .l508_5
.l508_0:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jne .l508_6
    jp .l508_6
    movsd .l508_7(%rip), %xmm1
    jmp .l508_5
.l508_2:
    movl $1, %edi
    movl $1, %esi
    jmp __lasm_bessel
.l508_6:
    ucomisd .l508_8(%rip), %xmm0
    jae .l508_5
    xorpd %xmm2, %xmm2
    movapd %xmm0, %xmm1
    cmpltsd %xmm2, %xmm1
    movsd .l508_9(%rip), %xmm2
    andpd %xmm1, %xmm2
    andnpd %xmm0, %xmm1
    orpd %xmm2, %xmm1
.l508_5:
    movapd %xmm1, %xmm0
    retq
    .section .rodata
.l508_1:
    .quad 0x3c90000000000000
.l508_3:
    .quad 0x3ff921fb54442d18
.l508_4:
    .quad 0xbff0000000000000
    .balign 8
.l508_7:
    .quad 0xfff0000000000000
.l508_8:
    .quad 0x7ff0000000000000
.l508_9:
    .quad 0x7ff8000000000000
    .balign 4

jn:
    pushq %rbx
    subq $80, %rsp
    movapd %xmm0, %xmm2
    ucomisd %xmm0, %xmm0
    jp .l509_0
    testl %edi, %edi
    js .l509_1
    movapd %xmm2, %xmm0
    jmp .l509_2
.l509_1:
    movapd .l509_3(%rip), %xmm0
    xorpd %xmm2, %xmm0
.l509_2:
    movl %edi, %ebx
    negl %ebx
    cmovsl %edi, %ebx
    cmpl $1, %ebx
    ja .l509_4
    testl %edi, %edi
    je .l509_5
    addq $80, %rsp
    popq %rbx
    jmp j1
.l509_4:
    movq %xmm2, %rax
    btrq $63, %rax
    movabsq $9218868437227405312, %rcx
    cmpq %rcx, %rax
    setne %cl
    testq %rax, %rax
    setne %al
    testb %cl, %al
    jne .l509_6
    xorpd %xmm2, %xmm2
    testb $1, %bl
    je .l509_0
    andpd .l509_3(%rip), %xmm0
    jmp .l509_7
.l509_6:
    movapd %xmm0, 64(%rsp)
    andpd .l509_8(%rip), %xmm2
    xorps %xmm0, %xmm0
    cvtsi2sd %ebx, %xmm0
    ucomisd %xmm0, %xmm2
    movapd %xmm2, 16(%rsp)
    jae .l509_9
    movsd .l509_10(%rip), %xmm1
    divsd %xmm2, %xmm1
    movsd %xmm1, 8(%rsp)
    mulsd .l509_11(%rip), %xmm0
    callq sqrt
    movsd 8(%rsp), %xmm8
    addsd %xmm0, %xmm0
    cvttsd2si %xmm0, %eax
    leal (%rbx,%rax), %ecx
    addl $60, %ecx
    xorpd %xmm6, %xmm6
    xorpd %xmm3, %xmm3
    cmpl %ebx, %ecx
    jl .l509_12
    addl %ebx, %eax
    addl $61, %eax
    movsd .l509_13(%rip), %xmm0
.l509_14:
    decl %eax
    xorps %xmm1, %xmm1
    cvtsi2sd %eax, %xmm1
    mulsd %xmm8, %xmm1
    subsd %xmm3, %xmm1
    movapd %xmm0, %xmm3
    divsd %xmm1, %xmm3
    cmpl %ebx, %eax
    jg .l509_14
.l509_12:
    leal 1(%rbx), %eax
    movsd .l509_13(%rip), %xmm0
    movsd .l509_15(%rip), %xmm1
    movsd .l509_16(%rip), %xmm2
    movsd .l509_17(%rip), %xmm7
    movapd %xmm0, %xmm9
    movapd %xmm3, 32(%rsp)
    movapd %xmm3, %xmm5
.l509_18:
    leal -2(%rax), %ecx
    xorps %xmm3, %xmm3
    cvtsi2sd %ecx, %xmm3
    mulsd %xmm8, %xmm3
    mulsd %xmm9, %xmm3
    subsd %xmm5, %xmm3
    movapd %xmm3, %xmm4
    cmpltpd %xmm1, %xmm4
    movapd %xmm2, %xmm5
    cmpltpd %xmm3, %xmm5
    orpd %xmm4, %xmm5
    movd %xmm5, %ecx
    movapd %xmm6, %xmm4
    addsd %xmm0, %xmm4
    testb $1, %cl
    jne .l509_19
    movapd %xmm9, %xmm5
    movapd %xmm3, %xmm9
    jmp .l509_20
.l509_19:
    mulsd %xmm7, %xmm3
    mulsd %xmm7, %xmm9
    movapd %xmm9, %xmm5
    movapd %xmm3, %xmm9
    movapd %xmm4, %xmm6
.l509_20:
    decl %eax
    cmpl $2, %eax
    jg .l509_18
    movsd %xmm5, 48(%rsp)
    movsd %xmm9, 56(%rsp)
    movsd %xmm6, 8(%rsp)
    movapd 16(%rsp), %xmm0
    xorl %edi, %edi
    xorl %esi, %esi
    callq __lasm_bessel
    movapd 16(%rsp), %xmm2
    movapd %xmm0, %xmm4
    movsd .l509_21(%rip), %xmm0
    ucomisd %xmm2, %xmm0
    jbe .l509_22
    mulsd .l509_23(%rip), %xmm2
    jmp .l509_24
.l509_5:
    movapd .l509_8(%rip), %xmm0
    andpd %xmm2, %xmm0
    movsd .l509_25(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l509_26
    xorl %edi, %edi
    xorl %esi, %esi
    addq $80, %rsp
    popq %rbx
    jmp __lasm_bessel
.l509_9:
    movapd %xmm2, %xmm0
    xorl %edi, %edi
    xorl %esi, %esi
    callq __lasm_bessel
    movsd %xmm0, 32(%rsp)
    movapd 16(%rsp), %xmm0
    movl $1, %edi
    xorl %esi, %esi
    callq __lasm_bessel
    movsd 32(%rsp), %xmm3
    movapd 16(%rsp), %xmm1
    leal -1(%rbx), %eax
    movl $2, %ecx
.l509_27:
    movapd %xmm0, %xmm2
    xorps %xmm0, %xmm0
    cvtsi2sd %ecx, %xmm0
    divsd %xmm1, %xmm0
    mulsd %xmm2, %xmm0
    subsd %xmm3, %xmm0
    addl $2, %ecx
    movapd %xmm2, %xmm3
    decl %eax
    jne .l509_27
.l509_28:
    movapd %xmm0, %xmm3
    testb $1, %bl
    je .l509_29
    movapd .l509_3(%rip), %xmm3
    xorpd %xmm0, %xmm3
.l509_29:
    xorpd %xmm1, %xmm1
    movapd 64(%rsp), %xmm2
    cmpnltsd %xmm1, %xmm2
    movapd %xmm2, %xmm1
    andnpd %xmm3, %xmm1
    andpd %xmm0, %xmm2
    orpd %xmm1, %xmm2
    jmp .l509_0
.l509_26:
    movapd %xmm2, %xmm0
    cmpordsd %xmm2, %xmm0
    andnpd %xmm2, %xmm0
.l509_7:
    movapd %xmm0, %xmm2
.l509_0:
    movapd %xmm2, %xmm0
    addq $80, %rsp
    popq %rbx
    retq
.l509_22:
    movapd %xmm2, %xmm0
    movl $1, %edi
    xorl %esi, %esi
    movapd %xmm4, 16(%rsp)
    callq __lasm_bessel
    movapd 16(%rsp), %xmm4
    movapd %xmm0, %xmm2
.l509_24:
    movapd .l509_8(%rip), %xmm3
    movapd %xmm4, %xmm1
    andpd %xmm3, %xmm1
    andpd %xmm2, %xmm3
    cmpnlesd %xmm1, %xmm3
    divsd 56(%rsp), %xmm4
    divsd 48(%rsp), %xmm2
    andpd %xmm3, %xmm2
    andnpd %xmm4, %xmm3
    orpd %xmm2, %xmm3
    movapd 32(%rsp), %xmm0
    mulsd %xmm3, %xmm0
    xorpd %xmm1, %xmm1
    movsd 8(%rsp), %xmm3
    ucomisd %xmm1, %xmm3
    movsd .l509_17(%rip), %xmm4
    jbe .l509_28
    ucomisd %xmm1, %xmm0
    jne .l509_30
    jnp .l509_28
.l509_30:
    movsd .l509_31(%rip), %xmm2
.l509_32:
    mulsd %xmm4, %xmm0
    addsd %xmm2, %xmm3
    ucomisd %xmm1, %xmm3
    jbe .l509_28
    ucomisd %xmm1, %xmm0
    jne .l509_32
    jp .l509_32
    jmp .l509_28
    .section .rodata
    .balign 16
.l509_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l509_8:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l509_10:
    .quad 0x4000000000000000
.l509_11:
    .quad 0x4044000000000000
.l509_13:
    .quad 0x3ff0000000000000
.l509_15:
    .quad 0xd2b0000000000000
.l509_16:
    .quad 0x52b0000000000000
.l509_17:
    .quad 0x2d30000000000000
.l509_21:
    .quad 0x3e40000000000000
.l509_23:
    .quad 0x3fe0000000000000
.l509_25:
    .quad 0x7ff0000000000000
.l509_31:
    .quad 0xbff0000000000000
    .balign 4

yn:
    pushq %rbp
    pushq %r14
    pushq %rbx
    subq $32, %rsp
    movl %edi, %ebp
    andl $-2147483647, %ebp
    movl %edi, %r14d
    negl %r14d
    cmovsl %edi, %r14d
    movq %xmm0, %rax
    movq %rax, %rcx
    btrq $63, %rcx
    movabsq $-4503599627370496, %rdx
    addq %rcx, %rdx
    shrq $53, %rdx
    cmpl $1023, %edx
    setb %cl
    testq %rax, %rax
    setns %dl
    andb %cl, %dl
    decq %rax
    movabsq $4503599627370495, %rcx
    cmpq %rcx, %rax
    setb %al
    orb %dl, %al
    je .l510_0
    movl %edi, %ebx
    movaps %xmm0, 16(%rsp)
    callq y0
    movsd %xmm0, 8(%rsp)
    movapd 16(%rsp), %xmm0
    callq y1
    testl %ebx, %ebx
    je .l510_1
    cmpl $2, %r14d
    jb .l510_2
    ucomisd .l510_3(%rip), %xmm0
    jbe .l510_2
    movl $2, %eax
    movsd .l510_3(%rip), %xmm1
    movl $2, %ecx
    movapd 16(%rsp), %xmm3
    movsd 8(%rsp), %xmm4
.l510_4:
    movapd %xmm4, %xmm2
    movapd %xmm0, %xmm4
    xorps %xmm0, %xmm0
    cvtsi2sd %eax, %xmm0
    divsd %xmm3, %xmm0
    mulsd %xmm4, %xmm0
    subsd %xmm2, %xmm0
    cmpl %r14d, %ecx
    jae .l510_2
    incl %ecx
    addl $2, %eax
    ucomisd %xmm1, %xmm0
    ja .l510_4
.l510_2:
    cmpl $-2147483647, %ebp
    jne .l510_5
    xorpd .l510_6(%rip), %xmm0
    jmp .l510_5
.l510_0:
    xorpd %xmm3, %xmm3
    ucomisd %xmm3, %xmm0
    jne .l510_7
    jp .l510_7
    movsd .l510_3(%rip), %xmm3
    jmp .l510_8
.l510_1:
    movsd 8(%rsp), %xmm0
    jmp .l510_5
.l510_7:
    ucomisd .l510_9(%rip), %xmm0
    jae .l510_8
    xorpd %xmm1, %xmm1
    movapd %xmm0, %xmm3
    cmpltsd %xmm1, %xmm3
    movsd .l510_10(%rip), %xmm1
    andpd %xmm3, %xmm1
    andnpd %xmm0, %xmm3
    orpd %xmm1, %xmm3
.l510_8:
    cmpl $-2147483647, %ebp
    je .l510_11
    movapd %xmm3, %xmm1
    jmp .l510_12
.l510_11:
    movapd .l510_6(%rip), %xmm1
    xorpd %xmm3, %xmm1
.l510_12:
    xorpd %xmm2, %xmm2
    cmpeqsd %xmm2, %xmm0
    andpd %xmm0, %xmm1
    andnpd %xmm3, %xmm0
    orpd %xmm1, %xmm0
.l510_5:
    addq $32, %rsp
    popq %rbx
    popq %r14
    popq %rbp
    retq
    .section .rodata
    .balign 8
.l510_3:
    .quad 0xfff0000000000000
    .balign 16
.l510_6:
    .quad 0x8000000000000000, 0x8000000000000000
.l510_9:
    .quad 0x7ff0000000000000
.l510_10:
    .quad 0x7ff8000000000000
    .balign 4

jnf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq jn
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

ynf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq yn
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

expf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    xorps %xmm1, %xmm1
    callq __lasm_exp
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

exp2f:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq exp2
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

exp10f:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq exp10
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

expm1f:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq expm1
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

logf:
    movaps %xmm0, %xmm1
    cvtss2sd %xmm0, %xmm0
    movq %xmm0, %rax
    movq %rax, %rcx
    btrq $63, %rcx
    movabsq $-4503599627370496, %rdx
    addq %rcx, %rdx
    shrq $53, %rdx
    cmpl $1023, %edx
    setb %cl
    testq %rax, %rax
    setns %al
    testb %al, %cl
    je .l517_0
    pushq %rax
    xorps %xmm1, %xmm1
    callq __lasm_log
    addq $8, %rsp
    jmp .l517_1
.l517_0:
    xorps %xmm2, %xmm2
    ucomiss %xmm1, %xmm2
    jbe .l517_2
    movsd .l517_3(%rip), %xmm0
.l517_2:
    ucomiss %xmm2, %xmm1
    jne .l517_1
    jp .l517_1
    movsd .l517_4(%rip), %xmm0
.l517_1:
    cvtsd2ss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 8
.l517_3:
    .quad 0x7ff8000000000000
.l517_4:
    .quad 0xfff0000000000000
    .balign 4

log2f:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq log2
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

log10f:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq log10
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

log1pf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq log1p
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

cbrtf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq cbrt
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

sinhf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq sinh
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

coshf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq cosh
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

tanhf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq tanh
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

asinhf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq asinh
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

acoshf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq acosh
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

atanhf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq atanh
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

sinf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq sin
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

cosf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq cos
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

tanf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq tan
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

asinf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq asin
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

acosf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq acos
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

atanf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq atan
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

erff:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq erf
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

erfcf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq erfc
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

tgammaf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq tgamma
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

lgammaf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    movl $signgam, %edi
    callq lgamma_r
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

j0f:
    movaps %xmm0, %xmm1
    cvtss2sd %xmm0, %xmm2
    movaps .l538_0(%rip), %xmm0
    andps %xmm2, %xmm0
    movsd .l538_1(%rip), %xmm3
    ucomisd %xmm0, %xmm3
    jbe .l538_2
    pushq %rax
    xorl %edi, %edi
    xorl %esi, %esi
    callq __lasm_bessel
    addq $8, %rsp
    jmp .l538_3
.l538_2:
    ucomiss %xmm1, %xmm1
    xorps %xmm0, %xmm0
    jnp .l538_3
    movaps %xmm2, %xmm0
.l538_3:
    cvtsd2ss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 16
.l538_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l538_1:
    .quad 0x7ff0000000000000
    .balign 4

j1f:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq j1
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

y0f:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq y0
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

y1f:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    callq y1
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

atan2f:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    cvtss2sd %xmm1, %xmm1
    callq atan2
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

powf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    cvtss2sd %xmm1, %xmm1
    callq pow
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

fmodf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    cvtss2sd %xmm1, %xmm1
    callq fmod
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

remainderf:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    cvtss2sd %xmm1, %xmm1
    leaq 4(%rsp), %rdi
    callq remquo
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

remquof:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    cvtss2sd %xmm1, %xmm1
    callq remquo
    cvtsd2ss %xmm0, %xmm0
    popq %rax
    retq

sincosf:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movq %rsi, %rbx
    movq %rdi, %r14
    cvtss2sd %xmm0, %xmm0
    leaq 16(%rsp), %r15
    leaq 8(%rsp), %r12
    movq %r15, %rdi
    movq %r12, %rsi
    callq sincos
    xorps %xmm0, %xmm0
    cvtsd2ss (%r15), %xmm0
    movss %xmm0, (%r14)
    xorps %xmm0, %xmm0
    cvtsd2ss (%r12), %xmm0
    movss %xmm0, (%rbx)
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq

__lasm_exp_table:
    .quad 0x3ff0000000000000, 0x0000000000000000, 0x3ff059b0d3158574, 0x3c8d73e2a475b465, 0x3ff0b5586cf9890f, 0x3c98a62e4adc610b, 0x3ff11301d0125b51, 0xbc96c51039449b3a
    .quad 0x3ff172b83c7d517b, 0xbc819041b9d78a76, 0x3ff1d4873168b9aa, 0x3c9e016e00a2643c, 0x3ff2387a6e756238, 0x3c99b07eb6c70573, 0x3ff29e9df51fdee1, 0x3c8612e8afad1255
    .quad 0x3ff306fe0a31b715, 0x3c86f46ad23182e4, 0x3ff371a7373aa9cb, 0xbc963aeabf42eae2, 0x3ff3dea64c123422, 0x3c8ada0911f09ebc, 0x3ff44e086061892d, 0x3c489b7a04ef80d0
    .quad 0x3ff4bfdad5362a27, 0x3c7d4397afec42e2, 0x3ff5342b569d4f82, 0xbc807abe1db13cad, 0x3ff5ab07dd485429, 0x3c96324c054647ad, 0x3ff6247eb03a5585, 0xbc9383c17e40b497
    .quad 0x3ff6a09e667f3bcd, 0xbc9bdd3413b26456, 0x3ff71f75e8ec5f74, 0xbc816e4786887a99, 0x3ff7a11473eb0187, 0xbc841577ee04992f, 0x3ff82589994cce13, 0xbc9d4c1dd41532d8
    .quad 0x3ff8ace5422aa0db, 0x3c96e9f156864b27, 0x3ff93737b0cdc5e5, 0xbc675fc781b57ebc, 0x3ff9c49182a3f090, 0x3c7c7c46b071f2be, 0x3ffa5503b23e255d, 0xbc9d2f6edb8d41e1
    .quad 0x3ffae89f995ad3ad, 0x3c97a1cd345dcc81, 0x3ffb7f76f2fb5e47, 0xbc75584f7e54ac3b, 0x3ffc199bdd85529c, 0x3c811065895048dd, 0x3ffcb720dcef9069, 0x3c7503cbd1e949db
    .quad 0x3ffd5818dcfba487, 0x3c82ed02d75b3707, 0x3ffdfc97337b9b5f, 0xbc91a5cd4f184b5c, 0x3ffea4afa2a490da, 0xbc9e9c23179c2893, 0x3fff50765b6e4540, 0x3c99d3e12dd8a18b
    .balign 4

__lasm_log_table:
    .quad 0x3ff6b00000000000, 0xbfd659b57303e1f3, 0x3c7f893d41c411f1, 0x3ff6900000000000, 0xbfd5ff3070a793d4, 0x3c6bc60efafc6f6e, 0x3ff6700000000000, 0xbfd5a42ab0f4cfe2
    .quad 0x3c78ebcb7dee9a3d, 0x3ff6500000000000, 0xbfd548a2c3add263, 0x3c6819cf7e308ddb, 0x3ff6300000000000, 0xbfd4ec973260026a, 0x3c742a87d977dc5e, 0x3ff6180000000000
    .quad 0xbfd4a7373cecf997, 0xbc7cb140cabb6bdb, 0x3ff5f80000000000, 0xbfd44a41b463c47c, 0x3c7d70c8309edcfc, 0x3ff5d80000000000, 0xbfd3ecc460ef5f50, 0x3c54313e09807aff
    .quad 0x3ff5b80000000000, 0xbfd38ebdb38ed321, 0x3c73e8cc159afd10, 0x3ff5a00000000000, 0xbfd347dd9a987d55, 0x3c64dd4c580919f8, 0x3ff5800000000000, 0xbfd2e8e2bae11d31
    .quad 0x3c78f4cdb95ebdf9, 0x3ff5600000000000, 0xbfd2895a13de86a3, 0xbc77ad24c13f040e, 0x3ff5480000000000, 0xbfd241558bfd1404, 0x3be9bae06a5c872d, 0x3ff5280000000000
    .quad 0xbfd1e0d0c33716be, 0xbc6e55361a93fe61, 0x3ff5100000000000, 0xbfd1980d2dd4236f, 0xbc79d3d1b0e4d147, 0x3ff4f00000000000, 0xbfd136870293a8b0, 0xbc77b66298edd24a
    .quad 0x3ff4d80000000000, 0xbfd0ed005f657da4, 0xbc7c56bd2abfe82a, 0x3ff4c00000000000, 0xbfd0a324e27390e3, 0xbc77dcfde8061c03, 0x3ff4a00000000000, 0xbfd0402594b4d041
    .quad 0x3c628ec217a5022d, 0x3ff4880000000000, 0xbfcfeb0233e607cc, 0xbc66e32d5e8c707f, 0x3ff4700000000000, 0xbfcf550a564b7b37, 0xbc2c5f6dfd018c37, 0x3ff4500000000000
    .quad 0xbfce8c0252aa5a60, 0x3c46e03a39bfc89b, 0x3ff4380000000000, 0xbfcdf46c0c722d2f, 0xbc605616f20722e7, 0x3ff4200000000000, 0xbfcd5c216b4fbb91, 0xbc66e443597e4d40
    .quad 0x3ff4080000000000, 0xbfccc320c0176502, 0xbc6039a653793a85, 0x3ff3f00000000000, 0xbfcc2968558c18c1, 0x3c673dee38a3fb6b, 0x3ff3d80000000000, 0xbfcb8ef670420c3b
    .quad 0x3c6999bd0ee3fe88, 0x3ff3c00000000000, 0xbfcaf3c94e80bff3, 0x3c5398cff3641985, 0x3ff3a80000000000, 0xbfca57df28244dcd, 0x3c4b9af132a24e39, 0x3ff3900000000000
    .quad 0xbfc9bb362e7dfb83, 0xbc6575e31f003e0c, 0x3ff3780000000000, 0xbfc91dcc8c340bde, 0xbc5aaf77bfd17182, 0x3ff3600000000000, 0xbfc87fa06520c911, 0x3c6bf7fdbfa08d9a
    .quad 0x3ff3480000000000, 0xbfc7e0afd630c274, 0x3c583e270efcc373, 0x3ff3300000000000, 0xbfc740f8f54037a5, 0x3c5b264062a84cdb, 0x3ff3180000000000, 0xbfc6a079d0f7aad2
    .quad 0x3c1eedcbac2a7f18, 0x3ff3000000000000, 0xbfc5ff3070a793d4, 0x3c5bc60efafc6f6e, 0x3ff2e80000000000, 0xbfc55d1ad4232d6f, 0x3c5ac8966e060839, 0x3ff2d80000000000
    .quad 0xbfc4f099f4a230b2, 0xbc2a0a02a1b24794, 0x3ff2c00000000000, 0xbfc44d2b6ccb7d1e, 0xbc69f4f6543e1f88, 0x3ff2a80000000000, 0xbfc3a8eb2d31a376, 0x3c3220a8abf098f4
    .quad 0x3ff2900000000000, 0xbfc303d718e47fd3, 0x3c06b9c7d96091fa, 0x3ff2800000000000, 0xbfc29552f81ff523, 0xbc6301771c407dbf, 0x3ff2680000000000, 0xbfc1eed90e2dc2c3
    .quad 0x3c64e47b44db8540, 0x3ff2500000000000, 0xbfc14785846742ac, 0xbc6a28813e3a7f07, 0x3ff2400000000000, 0xbfc0d77e7cd08e59, 0xbc69a5dc5e9030ac, 0x3ff2280000000000
    .quad 0xbfc02ebb42bf3d4b, 0x3c4f4b9c01cb92c6, 0x3ff2180000000000, 0xbfbf7b79fec37ddf, 0x3c487e897ed01783, 0x3ff2000000000000, 0xbfbe27076e2af2e6, 0x3c361578001e0162
    .quad 0x3ff1f00000000000, 0xbfbd4313d66cb35d, 0xbc5790dd951d90fa, 0x3ff1d80000000000, 0xbfbbeba818146765, 0x3c5e2db7c7d5a130, 0x3ff1c80000000000, 0xbfbb05b49bee43fe
    .quad 0xbc5160c7c252f298, 0x3ff1b00000000000, 0xbfb9ab42462033ad, 0x3c42099e1c184e8e, 0x3ff1a00000000000, 0xbfb8c345d6319b21, 0x3c24a697ab3424a9, 0x3ff1880000000000
    .quad 0xbfb765bf23a6be13, 0xbc50ff28ef6a592f, 0x3ff1780000000000, 0xbfb67bb0726ec0fc, 0x3c5b692c214ddbec, 0x3ff1680000000000, 0xbfb590cafdf01c28, 0xbc53d5c8aaea76d2
    .quad 0x3ff1500000000000, 0xbfb42edcbea646f0, 0xbc4ddd4f935996c9, 0x3ff1400000000000, 0xbfb341d7961bd1d1, 0x3c5b599f227becbb, 0x3ff1300000000000, 0xbfb253f62f0a1417
    .quad 0x3c1c125963fc4cfd, 0x3ff1180000000000, 0xbfb0ed839b5526fe, 0xbc27256ea8988a68, 0x3ff1080000000000, 0xbfaffae9119b9303, 0xbc3ba13162a9c446, 0x3ff0f80000000000
    .quad 0xbfae19070c276016, 0x3c419918a7a17dc1, 0x3ff0e80000000000, 0xbfac355dd0921f2d, 0x3c39b2a03e3be3a7, 0x3ff0d00000000000, 0xbfa95c830ec8e3eb, 0xbc4f5a0e80520bf2
    .quad 0x3ff0c00000000000, 0xbfa77458f632dcfc, 0xbc418d3ca87b9296, 0x3ff0b00000000000, 0xbfa58a5bafc8e4d5, 0x3c4ce55c2b4e2b72, 0x3ff0a00000000000, 0xbfa39e87b9febd60
    .quad 0x3c45bfa937f551bb, 0x3ff0900000000000, 0xbfa1b0d98923d980, 0x3c3e9ae889bac481, 0x3ff0780000000000, 0xbf9d91a66c543cc4, 0x3c1d34e608cbdaab, 0x3ff0680000000000
    .quad 0xbf99ace7551cc514, 0xbc33409c1df8167f, 0x3ff0580000000000, 0xbf95c45a51b8d389, 0x3c3b10b6c3ec21b4, 0x3ff0480000000000, 0xbf91d7f7eb9eebe7, 0x3c2d41fe63d2dbf9
    .quad 0x3ff0380000000000, 0xbf8bcf712c74384c, 0x3c1f6842688f499a, 0x3ff0280000000000, 0xbf83e7295d25a7d9, 0x3beff29a11443a06, 0x3ff0180000000000, 0xbf77ee11ebd82e94
    .quad 0x3c161e96e2fc5d90, 0x3ff0000000000000, 0x0000000000000000, 0x0000000000000000, 0x3ff0000000000000, 0x0000000000000000, 0x0000000000000000, 0x3fefd00000000000
    .quad 0x3f78121214586b54, 0x3bec14b9f9377a1d, 0x3fefb00000000000, 0x3f841929f96832f0, 0xbc2c5517f64bc223, 0x3fef900000000000, 0x3f8c317384c75f06, 0x3c2806208c04c220
    .quad 0x3fef700000000000, 0x3f9228fb1fea2e28, 0xbc2cd7b66e01c26d, 0x3fef500000000000, 0x3f963d6178690bd6, 0xbbf8ed4d357c9c97, 0x3fef300000000000, 0x3f9a55f548c5c43f
    .quad 0x3c1ec1a5f86d41f9, 0x3fef100000000000, 0x3f9e72bf2813ce51, 0x3c375b44595cab18, 0x3fef000000000000, 0x3fa0415d89e74444, 0x3c4c05cf1d753622, 0x3feee00000000000
    .quad 0x3fa252f32f8d183f, 0xbc4947f792615916, 0x3feec00000000000, 0x3fa466aed42de3ea, 0xbc4cdd6f7f4a137e, 0x3feea00000000000, 0x3fa67c94f2d4bb58, 0x3c40413e6505e603
    .quad 0x3fee800000000000, 0x3fa894aa149fb343, 0x3c3a8be97660a23d, 0x3fee600000000000, 0x3faaaef2d0fb10fc, 0x3c2a353bb42e0add, 0x3fee500000000000, 0x3fabbcebfc68f420
    .quad 0x3c3e5cf3a0f56f72, 0x3fee300000000000, 0x3fadda8adc67ee4e, 0x3c44e6c986f44c55, 0x3fee100000000000, 0x3faffa6911ab9301, 0xbc4cd9f1f95c2eed, 0x3fedf00000000000
    .quad 0x3fb10e45b3cae831, 0xbc5a4a128d192686, 0x3fedd00000000000, 0x3fb2207b5c78549e, 0xbc5cc0fbce104eaa, 0x3fedc00000000000, 0x3fb2aa04a44717a5, 0xbc5d15d38d2fa3f7
    .quad 0x3feda00000000000, 0x3fb3bdf5a7d1ee64, 0x3c47a976d3b5b45f, 0x3fed800000000000, 0x3fb4d3115d207eac, 0x3c5769f42c7842cc, 0x3fed700000000000, 0x3fb55e10050e0384
    .quad 0xbc545f9d61c68c1b, 0x3fed500000000000, 0x3fb674f089365a7a, 0xbc59acd8b33f8fdc, 0x3fed300000000000, 0x3fb78d02263d82d3, 0x3c5abca5b4fdb880, 0x3fed200000000000
    .quad 0x3fb8197e2f40e3f0, 0x3c3b9f2dffbeed43, 0x3fed000000000000, 0x3fb9335e5d594989, 0xbc5478a85704ccb7, 0x3fece00000000000, 0x3fba4e7640b1bc38, 0xbc55b5ca203e4259
    .quad 0x3fecd00000000000, 0x3fbadc77ee5aea8c, 0x3c537d8f39bee659, 0x3fecb00000000000, 0x3fbbf968769fca11, 0xbc4cdc9f6f5f38c7, 0x3fec900000000000, 0x3fbd179788219364
    .quad 0x3c49daf7df76ad2a, 0x3fec800000000000, 0x3fbda727638446a2, 0x3c5401fa71733019, 0x3fec600000000000, 0x3fbec739830a1120, 0xbc4a2bf991780d3f, 0x3fec500000000000
    .quad 0x3fbf57bc7d9005db, 0xbc59361574fb24e2, 0x3fec300000000000, 0x3fc03cdc0a51ec0d, 0x3c639e2d3f8b7d10, 0x3fec200000000000, 0x3fc08598b59e3a07, 0xbc6dd7009902bf32
    .quad 0x3fec000000000000, 0x3fc1178e8227e47c, 0xbc50e63a5f01c691, 0x3febf00000000000, 0x3fc160c8024b27b1, 0xbc62d56ff61c2bfb, 0x3febd00000000000, 0x3fc1f3b925f25d41
    .quad 0x3c462c9ef939ac5d, 0x3febc00000000000, 0x3fc23d712a49c202, 0xbc66e38161051d69, 0x3feba00000000000, 0x3fc2d1610c86813a, 0xbc5499a3f25af95f, 0x3feb900000000000
    .quad 0x3fc31b994d3a4f85, 0xbc5c4716bdfc0cc9, 0x3feb700000000000, 0x3fc3b08b6757f2a9, 0x3c370d6cdf05266c, 0x3feb600000000000, 0x3fc3fb45a59928cc, 0xbc6d87e6a354d056
    .quad 0x3feb400000000000, 0x3fc4913d8333b561, 0xbc50d5604930f135, 0x3feb300000000000, 0x3fc4dc7b897bc1c8, 0xbc6927d47803c5f4, 0x3feb100000000000, 0x3fc5737cc9018cdd
    .quad 0x3c64f4d710fec38e, 0x3feb000000000000, 0x3fc5bf406b543db2, 0xbc21f5b44c0df7e7, 0x3feae00000000000, 0x3fc6574ebe8c133a, 0xbc3d34f0f4621bed, 0x3fead00000000000
    .quad 0x3fc6a399dabbd383, 0x3c696332bd4b341f, 0x3feac00000000000, 0x3fc6f0128b756abc, 0xbc68de59c21e166c, 0x3feaa00000000000, 0x3fc7898d85444c73, 0x3c5ef8f6ebcfb201
    .quad 0x3fea900000000000, 0x3fc7d6903caf5ad0, 0xbc4ac5f0c075b847, 0x3fea700000000000, 0x3fc871213750e994, 0x3c6d685f35eea2a0, 0x3fea600000000000, 0x3fc8beafeb38fe8c
    .quad 0x3c555aa8b6997a40, 0x3fea500000000000, 0x3fc90c6db9fcbcd9, 0x3c6054473941ad99, 0x3fea300000000000, 0x3fc9a8778debaa38, 0x3c6f47dfd871f87f, 0x3fea200000000000
    .quad 0x3fc9f6c407089664, 0x3c435a19605e67ef, 0x3fea100000000000, 0x3fca454082e6ab05, 0x3c5df207dc5c34c6, 0x3fe9f00000000000, 0x3fcae2ca6f672bd4, 0x3c6ab5ca9eaa088a
    .quad 0x3fe9e00000000000, 0x3fcb31d8575bce3d, 0xbc66353ab386a94d, 0x3fe9d00000000000, 0x3fcb811730b823d2, 0x3c3a0ee735d9f0ec, 0x3fe9c00000000000, 0x3fcbd087383bd8ad
    .quad 0x3c3dd355f6a516d7, 0x3fe9a00000000000, 0x3fcc6ffbc6f00f71, 0xbc68e58b2c57a4a5, 0x3fe9900000000000, 0x3fccc000c9db3c52, 0x3c653d154280394f, 0x3fe9800000000000
    .quad 0x3fcd1037f2655e7b, 0x3c660629242471a2, 0x3fe9600000000000, 0x3fcdb13db0d48940, 0x3c5aa11d49f96cb9, 0x3fe9500000000000, 0x3fce020cc6235ab5, 0x3c5fea48dd7b81d1
    .quad 0x3fe9400000000000, 0x3fce530effe71012, 0x3c42276041f43042, 0x3fe9300000000000, 0x3fcea4449f04aaf5, 0xbc6d33919ab94074, 0x3fe9100000000000, 0x3fcf474b134df229
    .quad 0xbc527c77ded76aad, 0x3fe9000000000000, 0x3fcf991c6cb3b379, 0x3c6f665066f980a2, 0x3fe8f00000000000, 0x3fcfeb2233ea07cd, 0x3c28de00938b4c40, 0x3fe8e00000000000
    .quad 0x3fd01eae5626c691, 0xbc418290bd2932e2, 0x3fe8d00000000000, 0x3fd047e60cde83b8, 0xbc70779634061cbc, 0x3fe8b00000000000, 0x3fd09aa572e6c6d4, 0x3c643c2e68684d53
    .quad 0x3fe8a00000000000, 0x3fd0c42d676162e3, 0x3c5162c79d5d11ee, 0x3fe8900000000000, 0x3fd0edd060b78081, 0xbc692b49ef282b09, 0x3fe8800000000000, 0x3fd1178e8227e47c
    .quad 0xbc60e63a5f01c691, 0x3fe8700000000000, 0x3fd14167ef367783, 0x3c1e0936abd4fa6e, 0x3fe8600000000000, 0x3fd16b5ccbacfb73, 0x3c766fbd28b40935, 0x3fe8400000000000
    .quad 0x3fd1bf99635a6b95, 0xbc612aeb84249223, 0x3fe8300000000000, 0x3fd1e9e1678899f4, 0x3c7512c3749a1e4e, 0x3fe8200000000000, 0x3fd214456d0eb8d4, 0x3c6f7ae91aeba60a
    .quad 0x3fe8100000000000, 0x3fd23ec5991eba49, 0x3c3bb75d1addf870, 0x3fe8000000000000, 0x3fd269621134db92, 0x3c7e0efadd9db02b, 0x3fe7f00000000000, 0x3fd2941afb186b7c
    .quad 0xbc6856e61c515740, 0x3fe7e00000000000, 0x3fd2bef07cdc9354, 0xbc782dad7fd86088, 0x3fe7c00000000000, 0x3fd314f1e1d35ce4, 0xbc73d69909e5c3dc, 0x3fe7b00000000000
    .quad 0x3fd3401e12aecba1, 0xbc5cd55b8a4746c0, 0x3fe7a00000000000, 0x3fd36b6776be1117, 0xbc5324f0e883858e, 0x3fe7900000000000, 0x3fd396ce359bbf54, 0xbc5ce2b31b31e8b0
    .quad 0x3fe7800000000000, 0x3fd3c25277333184, 0xbc72ad27e50a8ec6, 0x3fe7700000000000, 0x3fd3edf463c1683e, 0x3c783d680d3c1084, 0x3fe7600000000000, 0x3fd419b423d5e8c7
    .quad 0x3c60dbb243827392, 0x3fe7500000000000, 0x3fd44591e0539f49, 0xbc72b125247b0fa5, 0x3fe7400000000000, 0x3fd4718dc271c41b, 0x3c38fb4c14c56eef, 0x3fe7300000000000
    .quad 0x3fd49da7f3bcc41f, 0xbc69964a168ccaca, 0x3fe7200000000000, 0x3fd4c9e09e172c3c, 0xbc5123615b147a5d, 0x3fe7100000000000, 0x3fd4f637ebba9810, 0xbc758cb3124b9245
    .quad 0x3fe7000000000000, 0x3fd522ae0738a3d8, 0xbc68f7e9b38a6979, 0x3fe6f00000000000, 0x3fd54f431b7be1a9, 0xbc7aacfdbbdab914, 0x3fe6e00000000000, 0x3fd57bf753c8d1fb
    .quad 0xbc60908d15f88b63, 0x3fe6d00000000000, 0x3fd5a8cadbbedfa1, 0xbc5e6c2bdfb3e037
    .balign 4

__lasm_atan_table:
    .zero 16
    .quad 0x3faff55bb72cfdea, 0xbc3c934d86d23f1d, 0x3fbfd5ba9aac2f6e, 0xbc4cd37686760c17, 0x3fc7b97b4bce5b02, 0x3c5347b0b4f881ca, 0x3fcf5b75f92c80dd, 0x3c68ab6e3cf7afbd
    .quad 0x3fd362773707ebcc, 0xbc6963a544b672d8, 0x3fd6f61941e4def1, 0xbc7c63aae6f6e918, 0x3fda64eec3cc23fd, 0xbc724dec1b50b7ff, 0x3fddac670561bb4f, 0x3c7a2b7f222f65e2
    .quad 0x3fe0657e94db30d0, 0xbc7d5b495f6349e6, 0x3fe1e00babdefeb4, 0xbc5928df287a668f, 0x3fe345f01cce37bb, 0x3c81021137c71102, 0x3fe4978fa3269ee1, 0x3c72419a87f2a458
    .quad 0x3fe5d58987169b18, 0x3c60028e4bc5e7ca, 0x3fe700a7c5784634, 0xbc78c34d25aadef6, 0x3fe819d0b7158a4d, 0xbc7bf76229d3b917, 0x3fe921fb54442d18, 0x3c81a62633145c07
    .balign 4

__lasm_erfc_steps:
    .quad 0x3fe8ebef9eac820b, 0x3fd78b56362cef38, 0x3fbafb718e8457f7, 0x3f92c155b8213cf4, 0x3f5fa0e9586aebc7, 0x3f202cf22526545a, 0x3ed411fb0da07713, 0x3e7e355bbaee85cb
    .quad 0x3e1b93de1e27ca3b, 0x3dae8a37a45fc32e, 0x3d34835bd010a41b, 0x3cb0b6c3afdde064
    .balign 4

__lasm_two_over_pi:
    .long 2734261102, 1313084713, 4230436817, 4113882560, 3680671129, 1011060801, 4266746795, 3736847713
    .long 3072618042, 1112396512, 105459434, 164729372, 4263373596, 2972297022, 3900847605, 784024708
    .long 3919343654, 3026157121, 965858873, 2203269620, 2625920907, 3187222587, 536385535, 3724908559
    .long 4012839307, 1510632735, 1832287951, 667617719, 1330003814, 2657085997, 1965537991, 3957715323
    .long 1023883767, 2320667370, 1811636145, 529358088, 1443049542, 4235946923
    .balign 4

signgam:
    .long 0
    .balign 4

__muldc3:
    movapd %xmm0, %xmm9
    mulsd %xmm2, %xmm9
    movapd %xmm1, %xmm8
    mulsd %xmm3, %xmm8
    movapd %xmm0, %xmm7
    mulsd %xmm3, %xmm7
    movapd %xmm1, %xmm6
    mulsd %xmm2, %xmm6
    movapd %xmm9, %xmm4
    subsd %xmm8, %xmm4
    movapd %xmm6, %xmm5
    addsd %xmm7, %xmm5
    ucomisd %xmm4, %xmm4
    jnp .l556_0
    ucomisd %xmm5, %xmm5
    jnp .l556_0
    movapd %xmm0, %xmm10
    subsd %xmm0, %xmm10
    xorpd %xmm11, %xmm11
    movapd %xmm0, %xmm12
    cmpordpd %xmm11, %xmm12
    cmpunordpd %xmm11, %xmm10
    andpd %xmm12, %xmm10
    movd %xmm10, %ecx
    testb $1, %cl
    je .l556_1
    movapd %xmm1, %xmm11
    subsd %xmm1, %xmm11
    jmp .l556_2
.l556_1:
    ucomisd %xmm1, %xmm1
    movb $1, %al
    jp .l556_3
    movapd %xmm1, %xmm11
    subsd %xmm1, %xmm11
    ucomisd %xmm11, %xmm11
    jnp .l556_3
.l556_2:
    andb $1, %cl
    movzbl %cl, %eax
    movapd .l556_4(%rip), %xmm10
    movapd %xmm10, %xmm12
    andnpd %xmm0, %xmm12
    xorps %xmm0, %xmm0
    cvtsi2sd %eax, %xmm0
    andpd %xmm10, %xmm0
    xorpd %xmm13, %xmm13
    cmpunordpd %xmm13, %xmm11
    cmpordpd %xmm1, %xmm13
    andpd %xmm11, %xmm13
    movd %xmm13, %eax
    andl $1, %eax
    xorps %xmm11, %xmm11
    cvtsi2sd %eax, %xmm11
    orpd %xmm12, %xmm0
    andpd %xmm10, %xmm11
    andnpd %xmm1, %xmm10
    orpd %xmm11, %xmm10
    movapd .l556_5(%rip), %xmm1
    movapd %xmm2, %xmm11
    cmpunordsd %xmm2, %xmm11
    movapd %xmm11, %xmm12
    andpd %xmm2, %xmm12
    andpd %xmm1, %xmm12
    andnpd %xmm2, %xmm11
    orpd %xmm12, %xmm11
    movapd %xmm3, %xmm2
    cmpunordsd %xmm3, %xmm2
    movapd %xmm2, %xmm12
    andpd %xmm3, %xmm12
    andpd %xmm1, %xmm12
    andnpd %xmm3, %xmm2
    orpd %xmm12, %xmm2
    xorl %eax, %eax
    movapd %xmm2, %xmm3
    movapd %xmm11, %xmm2
    movapd %xmm10, %xmm1
.l556_3:
    ucomisd %xmm2, %xmm2
    movapd %xmm2, %xmm11
    subsd %xmm2, %xmm11
    jp .l556_6
    ucomisd %xmm11, %xmm11
    jnp .l556_6
    movapd %xmm3, %xmm10
    subsd %xmm3, %xmm10
    jmp .l556_7
.l556_6:
    ucomisd %xmm3, %xmm3
    jp .l556_8
    movapd %xmm3, %xmm10
    subsd %xmm3, %xmm10
    ucomisd %xmm10, %xmm10
    jnp .l556_8
.l556_7:
    cmpunordsd %xmm11, %xmm11
    movsd .l556_9(%rip), %xmm4
    andpd %xmm4, %xmm11
    movapd .l556_4(%rip), %xmm5
    movapd %xmm5, %xmm6
    andnpd %xmm2, %xmm6
    cmpordsd %xmm2, %xmm2
    andpd %xmm11, %xmm2
    andpd %xmm5, %xmm2
    orpd %xmm6, %xmm2
    cmpunordsd %xmm10, %xmm10
    andpd %xmm4, %xmm10
    movapd %xmm5, %xmm4
    andnpd %xmm3, %xmm4
    cmpunordsd %xmm3, %xmm3
    andnpd %xmm10, %xmm3
    andpd %xmm5, %xmm3
    orpd %xmm4, %xmm3
    movapd .l556_5(%rip), %xmm4
    movapd %xmm0, %xmm5
    cmpunordsd %xmm0, %xmm5
    movapd %xmm5, %xmm6
    andpd %xmm0, %xmm6
    andpd %xmm4, %xmm6
    andnpd %xmm0, %xmm5
    orpd %xmm6, %xmm5
    movapd %xmm1, %xmm0
    cmpunordsd %xmm1, %xmm0
    movapd %xmm0, %xmm6
    andpd %xmm1, %xmm6
    andpd %xmm4, %xmm6
    andnpd %xmm1, %xmm0
    orpd %xmm6, %xmm0
    movapd %xmm0, %xmm1
    movapd %xmm5, %xmm0
.l556_10:
    movapd %xmm2, %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm3, %xmm5
    mulsd %xmm1, %xmm5
    subsd %xmm5, %xmm4
    movsd .l556_11(%rip), %xmm5
    mulsd %xmm5, %xmm4
    mulsd %xmm0, %xmm3
    mulsd %xmm1, %xmm2
    addsd %xmm3, %xmm2
    mulsd %xmm5, %xmm2
    movapd %xmm2, %xmm5
.l556_0:
    movapd %xmm4, %xmm0
    movapd %xmm5, %xmm1
    retq
.l556_8:
    testb %al, %al
    je .l556_10
    ucomisd %xmm9, %xmm9
    jp .l556_12
    subsd %xmm9, %xmm9
    ucomisd %xmm9, %xmm9
    jp .l556_13
.l556_12:
    ucomisd %xmm8, %xmm8
    jp .l556_14
    subsd %xmm8, %xmm8
    ucomisd %xmm8, %xmm8
    jp .l556_13
.l556_14:
    ucomisd %xmm7, %xmm7
    jp .l556_15
    subsd %xmm7, %xmm7
    ucomisd %xmm7, %xmm7
    jp .l556_13
.l556_15:
    ucomisd %xmm6, %xmm6
    jp .l556_0
    subsd %xmm6, %xmm6
    ucomisd %xmm6, %xmm6
    jnp .l556_0
.l556_13:
    movapd .l556_5(%rip), %xmm5
    movapd %xmm0, %xmm4
    cmpunordsd %xmm0, %xmm4
    movapd %xmm4, %xmm6
    andpd %xmm0, %xmm6
    andpd %xmm5, %xmm6
    andnpd %xmm0, %xmm4
    orpd %xmm6, %xmm4
    movapd %xmm1, %xmm0
    cmpunordsd %xmm1, %xmm0
    movapd %xmm0, %xmm6
    andpd %xmm1, %xmm6
    andpd %xmm5, %xmm6
    andnpd %xmm1, %xmm0
    orpd %xmm6, %xmm0
    movapd %xmm2, %xmm1
    cmpunordsd %xmm2, %xmm1
    movapd %xmm1, %xmm6
    andpd %xmm2, %xmm6
    andpd %xmm5, %xmm6
    andnpd %xmm2, %xmm1
    orpd %xmm6, %xmm1
    movapd %xmm3, %xmm2
    cmpunordsd %xmm3, %xmm2
    movapd %xmm2, %xmm6
    andpd %xmm3, %xmm6
    andpd %xmm5, %xmm6
    andnpd %xmm3, %xmm2
    orpd %xmm6, %xmm2
    movapd %xmm2, %xmm3
    movapd %xmm1, %xmm2
    movapd %xmm0, %xmm1
    movapd %xmm4, %xmm0
    jmp .l556_10
    .section .rodata
    .balign 16
.l556_4:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l556_5:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 8
.l556_9:
    .quad 0x3ff0000000000000
.l556_11:
    .quad 0x7ff0000000000000
    .balign 4

__divdc3:
    pushq %rbp
    pushq %rbx
    subq $152, %rsp
    movapd %xmm0, %xmm4
    movapd .l557_0(%rip), %xmm7
    movapd %xmm2, %xmm0
    xorpd %xmm7, %xmm0
    maxsd %xmm2, %xmm0
    movapd %xmm3, %xmm5
    xorpd %xmm7, %xmm5
    maxsd %xmm3, %xmm5
    maxsd %xmm5, %xmm0
    movapd %xmm4, %xmm8
    xorpd %xmm7, %xmm8
    movapd %xmm4, 16(%rsp)
    maxsd %xmm4, %xmm8
    xorpd %xmm1, %xmm7
    maxsd %xmm1, %xmm7
    xorl %eax, %eax
    movl %eax, 12(%rsp)
    movl %eax, 8(%rsp)
    xorpd %xmm9, %xmm9
    ucomisd %xmm9, %xmm0
    movapd %xmm3, %xmm6
    movapd %xmm2, %xmm5
    movapd %xmm3, 112(%rsp)
    movapd %xmm2, 64(%rsp)
    movapd %xmm1, 96(%rsp)
    je .l557_1
    movapd %xmm0, %xmm4
    subsd %xmm0, %xmm4
    ucomisd %xmm4, %xmm4
    movapd %xmm3, %xmm6
    movapd %xmm2, %xmm5
    jp .l557_1
    leaq 12(%rsp), %rbx
    movq %rbx, %rdi
    movapd %xmm7, 80(%rsp)
    movapd %xmm8, 32(%rsp)
    callq frexp
    xorl %ebp, %ebp
    xorl %edi, %edi
    subl (%rbx), %edi
    movaps 64(%rsp), %xmm0
    callq scalbn
    movaps %xmm0, 48(%rsp)
    subl (%rbx), %ebp
    movapd 112(%rsp), %xmm0
    movl %ebp, %edi
    callq scalbn
    xorpd %xmm9, %xmm9
    movapd 32(%rsp), %xmm8
    movapd 80(%rsp), %xmm7
    movapd 48(%rsp), %xmm5
    movapd 64(%rsp), %xmm2
    movapd 112(%rsp), %xmm3
    movapd 96(%rsp), %xmm1
    movapd %xmm0, %xmm6
.l557_1:
    maxsd %xmm7, %xmm8
    ucomisd %xmm9, %xmm8
    je .l557_2
    movapd %xmm8, %xmm0
    subsd %xmm8, %xmm0
    ucomisd %xmm0, %xmm0
    jp .l557_2
    leaq 8(%rsp), %rbx
    movapd %xmm8, %xmm0
    movq %rbx, %rdi
    movapd %xmm5, 48(%rsp)
    movapd %xmm6, 32(%rsp)
    callq frexp
    xorl %ebp, %ebp
    xorl %edi, %edi
    subl (%rbx), %edi
    movaps 16(%rsp), %xmm0
    callq scalbn
    movaps %xmm0, 16(%rsp)
    subl (%rbx), %ebp
    movapd 96(%rsp), %xmm0
    movl %ebp, %edi
    callq scalbn
    movapd 32(%rsp), %xmm6
    movapd 48(%rsp), %xmm5
    movapd 64(%rsp), %xmm2
    movapd 112(%rsp), %xmm3
    movapd %xmm0, %xmm1
.l557_2:
    movapd %xmm5, %xmm0
    mulsd %xmm5, %xmm0
    movapd %xmm6, %xmm4
    mulsd %xmm6, %xmm4
    addsd %xmm0, %xmm4
    xorpd %xmm0, %xmm0
    movsd %xmm4, 80(%rsp)
    ucomisd %xmm0, %xmm4
    jne .l557_3
    jnp .l557_4
.l557_3:
    movapd 16(%rsp), %xmm0
    subsd %xmm0, %xmm0
    ucomisd %xmm0, %xmm0
    movapd %xmm1, %xmm4
    subsd %xmm1, %xmm4
    jp .l557_5
    ucomisd %xmm4, %xmm4
    jnp .l557_4
.l557_5:
    ucomisd %xmm4, %xmm4
    movapd .l557_0(%rip), %xmm5
    movapd 16(%rsp), %xmm4
    andpd %xmm4, %xmm5
    cmpunordsd %xmm0, %xmm0
    andpd %xmm0, %xmm4
    andnpd %xmm5, %xmm0
    orpd %xmm0, %xmm4
    movapd %xmm4, 16(%rsp)
    jp .l557_6
    andpd .l557_0(%rip), %xmm1
.l557_6:
    movapd %xmm3, %xmm6
    movapd %xmm2, %xmm5
.l557_4:
    movapd %xmm5, 48(%rsp)
    movapd %xmm1, 96(%rsp)
    movapd %xmm6, 32(%rsp)
    movapd %xmm5, %xmm2
    mulsd 16(%rsp), %xmm2
    mulsd %xmm1, %xmm6
    addsd %xmm2, %xmm6
    divsd 80(%rsp), %xmm6
    movl 8(%rsp), %edi
    subl 12(%rsp), %edi
    movapd %xmm6, %xmm0
    callq scalbn
    movapd %xmm0, 128(%rsp)
    movapd 48(%rsp), %xmm0
    mulsd 96(%rsp), %xmm0
    movapd 32(%rsp), %xmm1
    mulsd 16(%rsp), %xmm1
    subsd %xmm1, %xmm0
    divsd 80(%rsp), %xmm0
    movl 8(%rsp), %edi
    subl 12(%rsp), %edi
    callq scalbn
    movapd 128(%rsp), %xmm8
    movapd %xmm0, %xmm1
    ucomisd %xmm8, %xmm8
    jnp .l557_7
    ucomisd %xmm1, %xmm1
    jnp .l557_7
    xorpd %xmm0, %xmm0
    movsd 80(%rsp), %xmm2
    ucomisd %xmm0, %xmm2
    movapd 96(%rsp), %xmm4
    jne .l557_8
    jp .l557_8
    ucomisd %xmm4, %xmm4
    jnp .l557_9
    movapd 16(%rsp), %xmm0
    ucomisd %xmm0, %xmm0
    jnp .l557_9
.l557_8:
    movapd 16(%rsp), %xmm0
    ucomisd %xmm0, %xmm0
    subsd %xmm0, %xmm0
    movapd 48(%rsp), %xmm6
    jp .l557_10
    ucomisd %xmm0, %xmm0
    jnp .l557_10
    movapd %xmm6, %xmm2
    subsd %xmm6, %xmm2
    ucomisd %xmm2, %xmm2
    movapd 64(%rsp), %xmm5
    movapd 32(%rsp), %xmm7
    jnp .l557_11
    jmp .l557_12
.l557_10:
    movapd %xmm6, %xmm2
    subsd %xmm6, %xmm2
    ucomisd %xmm4, %xmm2
    movapd 64(%rsp), %xmm5
    movapd 32(%rsp), %xmm7
    jp .l557_12
    movapd %xmm4, %xmm3
    subsd %xmm4, %xmm3
    ucomisd %xmm3, %xmm3
    jnp .l557_12
.l557_11:
    movapd %xmm7, %xmm2
    subsd %xmm7, %xmm2
    ucomisd %xmm2, %xmm2
    jp .l557_13
    cmpunordsd %xmm0, %xmm0
    movsd .l557_14(%rip), %xmm1
    andpd %xmm1, %xmm0
    movapd 16(%rsp), %xmm3
    movapd %xmm3, %xmm2
    cmpordsd %xmm3, %xmm2
    andpd %xmm0, %xmm2
    movapd .l557_15(%rip), %xmm0
    andpd .l557_0(%rip), %xmm3
    andpd %xmm0, %xmm2
    orpd %xmm2, %xmm3
    movapd %xmm4, %xmm2
    subsd %xmm4, %xmm2
    cmpunordsd %xmm2, %xmm2
    andpd %xmm1, %xmm2
    movapd %xmm0, %xmm1
    andnpd %xmm4, %xmm1
    cmpunordsd %xmm4, %xmm4
    andnpd %xmm2, %xmm4
    andpd %xmm0, %xmm4
    orpd %xmm1, %xmm4
    movapd %xmm3, %xmm0
    mulsd %xmm5, %xmm0
    movapd %xmm4, %xmm8
    movapd 112(%rsp), %xmm1
    mulsd %xmm1, %xmm8
    addsd %xmm0, %xmm8
    movsd .l557_16(%rip), %xmm0
    mulsd %xmm0, %xmm8
    mulsd %xmm5, %xmm4
    mulsd %xmm1, %xmm3
    subsd %xmm3, %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm4, %xmm1
    jmp .l557_7
.l557_9:
    movapd 48(%rsp), %xmm1
    andpd .l557_0(%rip), %xmm1
    orpd .l557_17(%rip), %xmm1
    movapd 16(%rsp), %xmm8
    mulsd %xmm1, %xmm8
    mulsd %xmm4, %xmm1
    jmp .l557_7
.l557_13:
    movapd %xmm6, %xmm2
    subsd %xmm6, %xmm2
.l557_12:
    ucomisd %xmm6, %xmm6
    jp .l557_18
    ucomisd %xmm2, %xmm2
    jnp .l557_18
    ucomisd %xmm0, %xmm0
    jnp .l557_19
    jmp .l557_7
.l557_18:
    movapd %xmm7, %xmm3
    subsd %xmm7, %xmm3
    ucomisd %xmm3, %xmm3
    jnp .l557_7
    ucomisd %xmm7, %xmm0
    jp .l557_7
.l557_19:
    movapd %xmm4, %xmm0
    subsd %xmm4, %xmm0
    ucomisd %xmm0, %xmm0
    jp .l557_7
    cmpunordsd %xmm2, %xmm2
    movsd .l557_14(%rip), %xmm0
    andpd %xmm0, %xmm2
    movapd %xmm6, %xmm1
    cmpordsd %xmm6, %xmm1
    andpd %xmm2, %xmm1
    movapd .l557_15(%rip), %xmm2
    andpd .l557_0(%rip), %xmm6
    andpd %xmm2, %xmm1
    orpd %xmm1, %xmm6
    movapd %xmm7, %xmm1
    subsd %xmm7, %xmm1
    cmpunordsd %xmm1, %xmm1
    andpd %xmm0, %xmm1
    movapd %xmm2, %xmm0
    andnpd %xmm7, %xmm0
    cmpunordsd %xmm7, %xmm7
    andnpd %xmm1, %xmm7
    andpd %xmm2, %xmm7
    orpd %xmm0, %xmm7
    movapd 16(%rsp), %xmm1
    movapd %xmm1, %xmm0
    mulsd %xmm6, %xmm0
    movapd %xmm4, %xmm8
    mulsd %xmm7, %xmm8
    addsd %xmm0, %xmm8
    xorpd %xmm0, %xmm0
    mulsd %xmm0, %xmm8
    mulsd %xmm4, %xmm6
    mulsd %xmm1, %xmm7
    subsd %xmm7, %xmm6
    mulsd %xmm0, %xmm6
    movapd %xmm6, %xmm1
.l557_7:
    movapd %xmm8, %xmm0
    addq $152, %rsp
    popq %rbx
    popq %rbp
    retq
    .section .rodata
    .balign 16
.l557_0:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 8
.l557_14:
    .quad 0x3ff0000000000000
.l557_15:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l557_16:
    .quad 0x7ff0000000000000
.l557_17:
    .quad 0x7ff0000000000000, 0x7ff0000000000000
    .balign 4

__mulsc3:
    movaps %xmm0, %xmm9
    mulss %xmm2, %xmm9
    movaps %xmm1, %xmm8
    mulss %xmm3, %xmm8
    movaps %xmm0, %xmm7
    mulss %xmm3, %xmm7
    movaps %xmm1, %xmm6
    mulss %xmm2, %xmm6
    movaps %xmm9, %xmm4
    subss %xmm8, %xmm4
    movaps %xmm6, %xmm5
    addss %xmm7, %xmm5
    ucomiss %xmm4, %xmm4
    jnp .l558_0
    ucomiss %xmm5, %xmm5
    jnp .l558_0
    movaps %xmm0, %xmm10
    subss %xmm0, %xmm10
    xorps %xmm11, %xmm11
    movaps %xmm0, %xmm12
    cmpordps %xmm11, %xmm12
    cmpunordps %xmm11, %xmm10
    andps %xmm12, %xmm10
    movd %xmm10, %ecx
    testb $1, %cl
    je .l558_1
    movaps %xmm1, %xmm12
    subss %xmm1, %xmm12
    jmp .l558_2
.l558_1:
    ucomiss %xmm1, %xmm1
    movb $1, %al
    jp .l558_3
    movaps %xmm1, %xmm12
    subss %xmm1, %xmm12
    ucomiss %xmm12, %xmm12
    jnp .l558_3
.l558_2:
    andb $1, %cl
    movzbl %cl, %eax
    xorps %xmm10, %xmm10
    cvtsi2ss %eax, %xmm10
    movaps .l558_4(%rip), %xmm11
    movaps %xmm11, %xmm13
    andnps %xmm0, %xmm13
    andps %xmm11, %xmm10
    xorps %xmm0, %xmm0
    cmpunordps %xmm0, %xmm12
    cmpordps %xmm1, %xmm0
    andps %xmm12, %xmm0
    movd %xmm0, %eax
    andl $1, %eax
    xorps %xmm0, %xmm0
    cvtsi2ss %eax, %xmm0
    orps %xmm13, %xmm10
    andps %xmm11, %xmm0
    andnps %xmm1, %xmm11
    orps %xmm0, %xmm11
    movaps .l558_5(%rip), %xmm0
    movaps %xmm2, %xmm1
    cmpunordss %xmm2, %xmm1
    movaps %xmm1, %xmm12
    andps %xmm2, %xmm12
    andps %xmm0, %xmm12
    andnps %xmm2, %xmm1
    orps %xmm12, %xmm1
    movaps %xmm3, %xmm2
    cmpunordss %xmm3, %xmm2
    movaps %xmm2, %xmm12
    andps %xmm3, %xmm12
    andps %xmm0, %xmm12
    andnps %xmm3, %xmm2
    orps %xmm12, %xmm2
    xorl %eax, %eax
    movaps %xmm2, %xmm3
    movaps %xmm1, %xmm2
    movaps %xmm11, %xmm1
    movaps %xmm10, %xmm0
.l558_3:
    ucomiss %xmm2, %xmm2
    movaps %xmm2, %xmm11
    subss %xmm2, %xmm11
    jp .l558_6
    ucomiss %xmm11, %xmm11
    jnp .l558_6
    movaps %xmm3, %xmm10
    subss %xmm3, %xmm10
    jmp .l558_7
.l558_6:
    ucomiss %xmm3, %xmm3
    jp .l558_8
    movaps %xmm3, %xmm10
    subss %xmm3, %xmm10
    ucomiss %xmm10, %xmm10
    jnp .l558_8
.l558_7:
    cmpunordss %xmm11, %xmm11
    movss .l558_9(%rip), %xmm4
    andps %xmm4, %xmm11
    movaps .l558_4(%rip), %xmm5
    movaps %xmm5, %xmm6
    andnps %xmm2, %xmm6
    cmpordss %xmm2, %xmm2
    andps %xmm11, %xmm2
    andps %xmm5, %xmm2
    orps %xmm6, %xmm2
    cmpunordss %xmm10, %xmm10
    andps %xmm4, %xmm10
    movaps %xmm5, %xmm4
    andnps %xmm3, %xmm4
    cmpunordss %xmm3, %xmm3
    andnps %xmm10, %xmm3
    andps %xmm5, %xmm3
    orps %xmm4, %xmm3
    movaps .l558_5(%rip), %xmm4
    movaps %xmm0, %xmm5
    cmpunordss %xmm0, %xmm5
    movaps %xmm5, %xmm6
    andps %xmm0, %xmm6
    andps %xmm4, %xmm6
    andnps %xmm0, %xmm5
    orps %xmm6, %xmm5
    movaps %xmm1, %xmm0
    cmpunordss %xmm1, %xmm0
    movaps %xmm0, %xmm6
    andps %xmm1, %xmm6
    andps %xmm4, %xmm6
    andnps %xmm1, %xmm0
    orps %xmm6, %xmm0
    movaps %xmm0, %xmm1
    movaps %xmm5, %xmm0
.l558_10:
    movaps %xmm2, %xmm4
    mulss %xmm0, %xmm4
    movaps %xmm3, %xmm5
    mulss %xmm1, %xmm5
    subss %xmm5, %xmm4
    movss .l558_11(%rip), %xmm5
    mulss %xmm5, %xmm4
    mulss %xmm0, %xmm3
    mulss %xmm1, %xmm2
    addss %xmm3, %xmm2
    mulss %xmm5, %xmm2
    movaps %xmm2, %xmm5
.l558_0:
    insertps $16, %xmm5, %xmm4
    movaps %xmm4, %xmm0
    retq
.l558_8:
    testb %al, %al
    je .l558_10
    ucomiss %xmm9, %xmm9
    jp .l558_12
    subss %xmm9, %xmm9
    ucomiss %xmm9, %xmm9
    jp .l558_13
.l558_12:
    ucomiss %xmm8, %xmm8
    jp .l558_14
    subss %xmm8, %xmm8
    ucomiss %xmm8, %xmm8
    jp .l558_13
.l558_14:
    ucomiss %xmm7, %xmm7
    jp .l558_15
    subss %xmm7, %xmm7
    ucomiss %xmm7, %xmm7
    jp .l558_13
.l558_15:
    ucomiss %xmm6, %xmm6
    jp .l558_0
    subss %xmm6, %xmm6
    ucomiss %xmm6, %xmm6
    jnp .l558_0
.l558_13:
    movaps .l558_5(%rip), %xmm5
    movaps %xmm0, %xmm4
    cmpunordss %xmm0, %xmm4
    movaps %xmm4, %xmm6
    andps %xmm0, %xmm6
    andps %xmm5, %xmm6
    andnps %xmm0, %xmm4
    orps %xmm6, %xmm4
    movaps %xmm1, %xmm0
    cmpunordss %xmm1, %xmm0
    movaps %xmm0, %xmm6
    andps %xmm1, %xmm6
    andps %xmm5, %xmm6
    andnps %xmm1, %xmm0
    orps %xmm6, %xmm0
    movaps %xmm2, %xmm1
    cmpunordss %xmm2, %xmm1
    movaps %xmm1, %xmm6
    andps %xmm2, %xmm6
    andps %xmm5, %xmm6
    andnps %xmm2, %xmm1
    orps %xmm6, %xmm1
    movaps %xmm3, %xmm2
    cmpunordss %xmm3, %xmm2
    movaps %xmm2, %xmm6
    andps %xmm3, %xmm6
    andps %xmm5, %xmm6
    andnps %xmm3, %xmm2
    orps %xmm6, %xmm2
    movaps %xmm2, %xmm3
    movaps %xmm1, %xmm2
    movaps %xmm0, %xmm1
    movaps %xmm4, %xmm0
    jmp .l558_10
    .section .rodata
    .balign 16
.l558_4:
    .long 0x7fffffff, 0x7fffffff, 0x7fffffff, 0x7fffffff
.l558_5:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
    .balign 4
.l558_9:
    .long 0x3f800000
.l558_11:
    .long 0x7f800000
    .balign 4

__lasm_divsc3:
    movaps %xmm2, %xmm4
    mulss %xmm2, %xmm4
    movaps %xmm3, %xmm6
    mulss %xmm3, %xmm6
    addss %xmm4, %xmm6
    xorps %xmm4, %xmm4
    ucomiss %xmm4, %xmm6
    jne .l559_0
    jnp .l559_1
.l559_0:
    movaps %xmm0, %xmm4
    subss %xmm0, %xmm4
    movaps %xmm1, %xmm5
    subss %xmm1, %xmm5
    ucomiss %xmm5, %xmm4
    jp .l559_2
.l559_1:
    movaps %xmm0, %xmm5
    mulss %xmm2, %xmm5
    movaps %xmm1, %xmm4
    mulss %xmm3, %xmm4
    addss %xmm5, %xmm4
    divss %xmm6, %xmm4
    movaps %xmm1, %xmm5
    mulss %xmm2, %xmm5
    movaps %xmm0, %xmm7
    mulss %xmm3, %xmm7
    subss %xmm7, %xmm5
    divss %xmm6, %xmm5
    ucomiss %xmm4, %xmm4
    jnp .l559_3
    ucomiss %xmm5, %xmm5
    jnp .l559_3
    xorps %xmm7, %xmm7
    ucomiss %xmm7, %xmm6
    jne .l559_4
    jp .l559_4
    ucomiss %xmm1, %xmm1
    jnp .l559_5
    ucomiss %xmm0, %xmm0
    jnp .l559_5
.l559_4:
    ucomiss %xmm0, %xmm0
    movaps %xmm0, %xmm6
    subss %xmm0, %xmm6
    jp .l559_6
    ucomiss %xmm6, %xmm6
    jnp .l559_6
    movaps %xmm2, %xmm7
    subss %xmm2, %xmm7
    ucomiss %xmm7, %xmm7
    jnp .l559_7
    jmp .l559_8
.l559_6:
    movaps %xmm2, %xmm7
    subss %xmm2, %xmm7
    ucomiss %xmm1, %xmm7
    jp .l559_8
    movaps %xmm1, %xmm8
    subss %xmm1, %xmm8
    ucomiss %xmm8, %xmm8
    jnp .l559_8
.l559_7:
    movaps %xmm3, %xmm7
    subss %xmm3, %xmm7
    ucomiss %xmm7, %xmm7
    jp .l559_9
    cmpunordss %xmm6, %xmm6
    movss .l559_10(%rip), %xmm4
    andps %xmm4, %xmm6
    movaps %xmm0, %xmm5
    cmpordss %xmm0, %xmm5
    andps %xmm6, %xmm5
    movaps .l559_11(%rip), %xmm6
    andps .l559_12(%rip), %xmm0
    andps %xmm6, %xmm5
    orps %xmm5, %xmm0
    movaps %xmm1, %xmm5
    subss %xmm1, %xmm5
    cmpunordss %xmm5, %xmm5
    andps %xmm4, %xmm5
    movaps %xmm6, %xmm4
    andnps %xmm1, %xmm4
    cmpunordss %xmm1, %xmm1
    andnps %xmm5, %xmm1
    andps %xmm6, %xmm1
    orps %xmm4, %xmm1
    movaps %xmm0, %xmm5
    mulss %xmm2, %xmm5
    movaps %xmm1, %xmm4
    mulss %xmm3, %xmm4
    addss %xmm5, %xmm4
    movss .l559_13(%rip), %xmm5
    mulss %xmm5, %xmm4
    mulss %xmm2, %xmm1
    mulss %xmm3, %xmm0
    subss %xmm0, %xmm1
    mulss %xmm5, %xmm1
    movaps %xmm1, %xmm5
    jmp .l559_3
.l559_5:
    andps .l559_12(%rip), %xmm2
    orps .l559_14(%rip), %xmm2
    mulss %xmm2, %xmm0
    mulss %xmm1, %xmm2
    movaps %xmm0, %xmm4
    jmp .l559_15
.l559_2:
    ucomiss %xmm5, %xmm5
    movaps .l559_12(%rip), %xmm5
    andps %xmm0, %xmm5
    cmpunordss %xmm4, %xmm4
    andps %xmm4, %xmm0
    andnps %xmm5, %xmm4
    orps %xmm4, %xmm0
    jp .l559_1
    andps .l559_12(%rip), %xmm1
    jmp .l559_1
.l559_9:
    movaps %xmm2, %xmm7
    subss %xmm2, %xmm7
.l559_8:
    ucomiss %xmm2, %xmm2
    jp .l559_16
    ucomiss %xmm7, %xmm7
    jnp .l559_16
    ucomiss %xmm6, %xmm6
    jnp .l559_17
    jmp .l559_3
.l559_16:
    movaps %xmm3, %xmm8
    subss %xmm3, %xmm8
    ucomiss %xmm8, %xmm8
    jnp .l559_3
    ucomiss %xmm3, %xmm6
    jp .l559_3
.l559_17:
    movaps %xmm1, %xmm6
    subss %xmm1, %xmm6
    ucomiss %xmm6, %xmm6
    jp .l559_3
    cmpunordss %xmm7, %xmm7
    movss .l559_10(%rip), %xmm4
    andps %xmm4, %xmm7
    movaps %xmm2, %xmm5
    cmpordss %xmm2, %xmm5
    andps %xmm7, %xmm5
    movaps .l559_11(%rip), %xmm6
    andps .l559_12(%rip), %xmm2
    andps %xmm6, %xmm5
    orps %xmm5, %xmm2
    movaps %xmm3, %xmm5
    subss %xmm3, %xmm5
    cmpunordss %xmm5, %xmm5
    andps %xmm4, %xmm5
    movaps %xmm6, %xmm4
    andnps %xmm3, %xmm4
    cmpunordss %xmm3, %xmm3
    andnps %xmm5, %xmm3
    andps %xmm6, %xmm3
    orps %xmm4, %xmm3
    movaps %xmm2, %xmm5
    mulss %xmm0, %xmm5
    movaps %xmm3, %xmm4
    mulss %xmm1, %xmm4
    addss %xmm5, %xmm4
    xorps %xmm5, %xmm5
    mulss %xmm5, %xmm4
    mulss %xmm1, %xmm2
    mulss %xmm0, %xmm3
    subss %xmm3, %xmm2
    mulss %xmm5, %xmm2
.l559_15:
    movaps %xmm2, %xmm5
.l559_3:
    insertps $16, %xmm5, %xmm4
    movaps %xmm4, %xmm0
    retq
    .section .rodata
    .balign 4
.l559_10:
    .long 0x3f800000
.l559_11:
    .long 0x7fffffff, 0x7fffffff, 0x7fffffff, 0x7fffffff
    .balign 16
.l559_12:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
.l559_13:
    .long 0x7f800000
.l559_14:
    .long 0x7f800000, 0x7f800000, 0x7f800000, 0x7f800000
    .balign 4

__divsc3:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    cvtss2sd %xmm1, %xmm1
    cvtss2sd %xmm2, %xmm2
    cvtss2sd %xmm3, %xmm3
    callq __divdc3
    cvtsd2ss %xmm0, %xmm0
    cvtsd2ss %xmm1, %xmm1
    insertps $16, %xmm1, %xmm0
    popq %rax
    retq

cabs:
    jmp hypot

carg:
    movaps %xmm0, %xmm2
    movaps %xmm1, %xmm0
    movaps %xmm2, %xmm1
    jmp atan2

creal:
    retq

cimag:
    movaps %xmm1, %xmm0
    retq

conj:
    xorps .l565_0(%rip), %xmm1
    retq
    .section .rodata
    .balign 16
.l565_0:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

sqrtl:
    fldt 8(%rsp)
    fsqrt
    retq

fabsl:
    fldt 8(%rsp)
    fabs
    retq

copysignl:
    fldt 8(%rsp)
    fldt 24(%rsp)
    fstpt -24(%rsp)
    fabs
    testb $-128, -15(%rsp)
    fld %st(0)
    fchs
    fxch %st(1)
    fcmovne %st(1), %st
    fstp %st(1)
    retq

floorl:
    fldt 8(%rsp)
    fnstcw -4(%rsp)
    movzwl -4(%rsp), %eax
    andl $-3073, %eax
    orl $1024, %eax
    movw %ax, -2(%rsp)
    fldcw -2(%rsp)
    frndint
    fldcw -4(%rsp)
    retq

ceill:
    fldt 8(%rsp)
    fnstcw -4(%rsp)
    movzwl -4(%rsp), %eax
    andl $-3073, %eax
    orl $2048, %eax
    movw %ax, -2(%rsp)
    fldcw -2(%rsp)
    frndint
    fldcw -4(%rsp)
    retq

truncl:
    fldt 8(%rsp)
    fnstcw -4(%rsp)
    movzwl -4(%rsp), %eax
    orl $3072, %eax
    movw %ax, -2(%rsp)
    fldcw -2(%rsp)
    frndint
    fldcw -4(%rsp)
    retq

rintl:
    fldt 8(%rsp)
    frndint
    retq

nearbyintl:
    fldt 8(%rsp)
    frndint
    retq

roundl:
    fldt 8(%rsp)
    fnstcw -44(%rsp)
    movzwl -44(%rsp), %eax
    orl $3072, %eax
    movw %ax, -42(%rsp)
    fldcw -42(%rsp)
    fld %st(0)
    frndint
    fldcw -44(%rsp)
    fld %st(1)
    fsub %st(1), %st
    flds .l574_0(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    jae .l574_1
    flds .l574_2(%rip)
    fucompi %st(1), %st
    fstp %st(0)
    fldz
    jb .l574_3
.l574_1:
    fstp %st(0)
    fld %st(1)
    fstpt -24(%rsp)
    testb $-128, -15(%rsp)
    fld1
    fld %st(0)
    fchs
    fxch %st(1)
    fcmovne %st(1), %st
    fstp %st(1)
    faddp %st, %st(1)
    fldz
.l574_3:
    fstp %st(0)
    fxch %st(1)
    fstpt -40(%rsp)
    fabs
    testb $-128, -31(%rsp)
    fld %st(0)
    fchs
    fxch %st(1)
    fcmovne %st(1), %st
    fstp %st(1)
    retq
    .section .rodata
    .balign 4
.l574_0:
    .long 0x3f000000
.l574_2:
    .long 0xbf000000
    .balign 4

lroundl:
    subq $24, %rsp
    fldt 32(%rsp)
    fstpt (%rsp)
    callq roundl
    fisttpll 16(%rsp)
    movq 16(%rsp), %rax
    addq $24, %rsp
    retq

llroundl:
    subq $24, %rsp
    fldt 32(%rsp)
    fstpt (%rsp)
    callq roundl
    fisttpll 16(%rsp)
    movq 16(%rsp), %rax
    addq $24, %rsp
    retq

lrintl:
    fldt 8(%rsp)
    frndint
    fisttpll -8(%rsp)
    movq -8(%rsp), %rax
    retq

llrintl:
    fldt 8(%rsp)
    frndint
    fisttpll -8(%rsp)
    movq -8(%rsp), %rax
    retq

fminl:
    fldt 24(%rsp)
    fldt 8(%rsp)
    fucomi %st(1), %st
    fld %st(0)
    fcmovnbe %st(2), %st
    fxch %st(1)
    fucompi %st(0), %st
    fcmovu %st(1), %st
    fstp %st(1)
    retq

fmaxl:
    fldt 8(%rsp)
    fldt 24(%rsp)
    fucomi %st(1), %st
    fld %st(1)
    fcmovnbe %st(1), %st
    fxch %st(2)
    fucompi %st(0), %st
    fxch %st(1)
    fcmovu %st(1), %st
    fstp %st(1)
    retq

fmodl:
    fldt 24(%rsp)
    fldt 8(%rsp)
.l581_0:
    fprem
    fnstsw %ax
    btl $10, %eax
    jb .l581_0
    fstp %st(1)
    retq

scalbnl:
    fldt 8(%rsp)
    movl %edi, -4(%rsp)
    fildl -4(%rsp)
    fxch %st(1)
    fscale
    fstp %st(1)
    retq

ldexpl:
    fldt 8(%rsp)
    movl %edi, -4(%rsp)
    fildl -4(%rsp)
    fxch %st(1)
    fscale
    fstp %st(1)
    retq

logl:
    fldt 8(%rsp)
    fldln2
    fxch %st(1)
    fyl2x
    retq

log10l:
    fldt 8(%rsp)
    fldlg2
    fxch %st(1)
    fyl2x
    retq

log2l:
    fldt 8(%rsp)
    fld1
    fxch %st(1)
    fyl2x
    retq

atanl:
    fldt 8(%rsp)
    fld1
    fpatan
    retq

atan2l:
    fldt 24(%rsp)
    fldt 8(%rsp)
    fxch %st(1)
    fpatan
    retq

__mulxc3:
    subq $152, %rsp
    fldt 208(%rsp)
    fldt 192(%rsp)
    fldt 176(%rsp)
    fldt 160(%rsp)
    fld %st(0)
    fmul %st(3), %st
    fld %st(2)
    fmul %st(5), %st
    fld %st(0)
    fstpt 128(%rsp)
    fld %st(1)
    fstpt 140(%rsp)
    fsubrp %st, %st(1)
    fucomi %st(0), %st
    fld %st(1)
    fmul %st(5), %st
    fld %st(3)
    fmul %st(5), %st
    fld %st(1)
    fstpt 116(%rsp)
    fadd %st, %st(1)
    fld %st(1)
    fstpt -108(%rsp)
    jnp .l589_0
    fxch %st(1)
    fucompi %st(0), %st
    jnp .l589_1
    fstpt 104(%rsp)
    fxch %st(1)
    fucomi %st(0), %st
    setnp %al
    fld %st(0)
    fstpt -120(%rsp)
    fsub %st, %st(0)
    fucompi %st(0), %st
    setp %cl
    andb %al, %cl
    cmpb $1, %cl
    jne .l589_2
    fld %st(1)
    fsub %st(2), %st
    jmp .l589_3
.l589_1:
    fstp %st(5)
    fstp %st(3)
    fstp %st(1)
    fstp %st(0)
    jmp .l589_4
.l589_0:
    fstp %st(6)
    fstp %st(4)
    fstp %st(2)
    fstp %st(0)
    fstp %st(1)
.l589_4:
    fstp %st(1)
    jmp .l589_5
.l589_2:
    fxch %st(1)
    fucomi %st(0), %st
    fld %st(0)
    fsub %st(1), %st
    movb $1, %al
    jp .l589_6
    fucomi %st(0), %st
    fxch %st(1)
    fxch %st(2)
    fxch %st(1)
    jnp .l589_7
.l589_3:
    movzbl %cl, %eax
    movw %ax, -122(%rsp)
    filds -122(%rsp)
    fldt -120(%rsp)
    fstpt 64(%rsp)
    fabs
    fld %st(0)
    fchs
    testb $-128, 73(%rsp)
    fxch %st(1)
    fcmovne %st(1), %st
    fstp %st(1)
    fstpt -120(%rsp)
    fxch %st(2)
    fucomi %st(0), %st
    setnp %al
    fxch %st(2)
    fucompi %st(0), %st
    setp %cl
    andb %al, %cl
    movzbl %cl, %eax
    movw %ax, -124(%rsp)
    filds -124(%rsp)
    fxch %st(2)
    fstpt 80(%rsp)
    fxch %st(1)
    fabs
    fld %st(0)
    fchs
    testb $-128, 89(%rsp)
    fxch %st(1)
    fcmovne %st(1), %st
    fstp %st(1)
    fld %st(2)
    fstpt 32(%rsp)
    testb $-128, 41(%rsp)
    fldz
    fld %st(0)
    fchs
    fld %st(1)
    fcmovne %st(1), %st
    fxch %st(5)
    fucomi %st(0), %st
    fcmovu %st(5), %st
    fstp %st(5)
    fld %st(5)
    fstpt 48(%rsp)
    testb $-128, 57(%rsp)
    fxch %st(1)
    fcmovne %st(1), %st
    fstp %st(1)
    fxch %st(4)
    fucomi %st(0), %st
    fcmovu %st(4), %st
    fstp %st(4)
    xorl %eax, %eax
.l589_8:
    fxch %st(2)
    fucomi %st(0), %st
    fld %st(0)
    fsub %st(1), %st
    jp .l589_9
    fucomi %st(0), %st
    jnp .l589_9
    fstp %st(2)
    fld %st(3)
    fsub %st(4), %st
    fldz
    jmp .l589_10
.l589_9:
    fxch %st(4)
    fucomi %st(0), %st
    fld %st(0)
    fsub %st(1), %st
    fxch %st(1)
    fxch %st(5)
    fxch %st(3)
    jp .l589_11
    fxch %st(1)
    fucomi %st(0), %st
    fxch %st(1)
    jnp .l589_11
.l589_10:
    fstp %st(0)
    fxch %st(2)
    fucompi %st(0), %st
    fld1
    fldz
    fld %st(0)
    fcmovu %st(2), %st
    fstp %st(2)
    fxch %st(2)
    fucomi %st(0), %st
    fld %st(2)
    fcmovnu %st(2), %st
    fstp %st(2)
    fstpt -64(%rsp)
    fabs
    fld %st(0)
    fchs
    testb $-128, -55(%rsp)
    fxch %st(1)
    fcmovne %st(1), %st
    fstp %st(1)
    fxch %st(2)
    fucompi %st(0), %st
    fld %st(0)
    fld1
    fxch %st(1)
    fcmovu %st(1), %st
    fstp %st(1)
    fxch %st(4)
    fucomi %st(0), %st
    fxch %st(4)
    fcmovu %st(1), %st
    fxch %st(4)
    fstpt -48(%rsp)
    fxch %st(3)
    fabs
    testb $-128, -39(%rsp)
    fld %st(0)
    fchs
    fxch %st(1)
    fcmovne %st(1), %st
    fstp %st(1)
    fldt -120(%rsp)
    fld %st(0)
    fstpt -96(%rsp)
    testb $-128, -87(%rsp)
    fld %st(4)
    fchs
    fld %st(5)
    fcmovne %st(1), %st
    fxch %st(2)
    fucomi %st(0), %st
    fcmovu %st(2), %st
    fstp %st(2)
    fld %st(4)
    fstpt -80(%rsp)
    testb $-128, -71(%rsp)
    fxch %st(5)
    fcmovne %st(5), %st
    fstp %st(5)
    fxch %st(3)
    fucomi %st(0), %st
    fcmovu %st(4), %st
    fstp %st(4)
.l589_12:
    fld %st(1)
    fmul %st(3), %st
    fld %st(1)
    fmul %st(5), %st
    fsubrp %st, %st(1)
    flds .l589_13(%rip)
    fmul %st, %st(1)
    fxch %st(2)
    fmulp %st, %st(4)
    fxch %st(2)
    fmulp %st, %st(4)
    fxch %st(3)
    faddp %st, %st(2)
    fxch %st(1)
    fmulp %st, %st(2)
    fxch %st(1)
    fstpt -108(%rsp)
.l589_5:
    fldz
    fldz
    fldz
    fldz
    fldz
.l589_14:
    fstp %st(4)
    fstp %st(2)
    fstp %st(0)
    fstp %st(0)
    fstp %st(0)
    fldt -108(%rsp)
    fxch %st(1)
    addq $152, %rsp
    retq
.l589_11:
    fstp %st(1)
    fstp %st(2)
    testb %al, %al
    je .l589_15
    fldt 140(%rsp)
    fucomi %st(0), %st
    fsub %st, %st(0)
    fldt -120(%rsp)
    fxch %st(3)
    fxch %st(5)
    fxch %st(4)
    fxch %st(2)
    fxch %st(3)
    jp .l589_16
    fxch %st(1)
    fucompi %st(0), %st
    fldz
    fxch %st(1)
    jp .l589_17
.l589_16:
    fstp %st(1)
    fldt 128(%rsp)
    fucomi %st(0), %st
    fsub %st, %st(0)
    fxch %st(1)
    jp .l589_18
    fxch %st(1)
    fucompi %st(0), %st
    fldz
    fxch %st(1)
    jp .l589_17
.l589_18:
    fstp %st(1)
    fldt 116(%rsp)
    fucomi %st(0), %st
    fsub %st, %st(0)
    fxch %st(1)
    jp .l589_19
    fxch %st(1)
    fucompi %st(0), %st
    fldz
    fxch %st(1)
    jp .l589_17
.l589_19:
    fstp %st(1)
    fldt 104(%rsp)
    fucomi %st(0), %st
    fsub %st, %st(0)
    jp .l589_20
    fucompi %st(0), %st
    fldz
    fxch %st(1)
    jnp .l589_14
.l589_17:
    fstp %st(5)
    fstp %st(0)
    fld %st(3)
    fstpt -32(%rsp)
    testb $-128, -23(%rsp)
    fldz
    fld %st(0)
    fchs
    fld %st(1)
    fcmovne %st(1), %st
    fxch %st(6)
    fucomi %st(0), %st
    fcmovu %st(6), %st
    fstp %st(6)
    fld %st(2)
    fstpt -16(%rsp)
    testb $-128, -7(%rsp)
    fld %st(1)
    fcmovne %st(1), %st
    fxch %st(3)
    fucomi %st(0), %st
    fcmovu %st(3), %st
    fstp %st(3)
    fld %st(3)
    fstpt (%rsp)
    testb $-128, 9(%rsp)
    fld %st(1)
    fcmovne %st(1), %st
    fxch %st(4)
    fucomi %st(0), %st
    fcmovu %st(4), %st
    fstp %st(4)
    fld %st(4)
    fstpt 16(%rsp)
    testb $-128, 25(%rsp)
    fxch %st(1)
    fcmovne %st(1), %st
    fstp %st(1)
    fxch %st(3)
    fucomi %st(0), %st
    fcmovu %st(3), %st
    fstp %st(3)
    fxch %st(3)
    fxch %st(2)
    jmp .l589_12
.l589_7:
    fstp %st(0)
    fxch %st(1)
    jmp .l589_8
.l589_15:
    fstp %st(1)
    fldt -120(%rsp)
    fxch %st(2)
    fxch %st(3)
    jmp .l589_12
.l589_6:
    fstp %st(0)
    jmp .l589_8
.l589_20:
    fstp %st(4)
    fstp %st(2)
    fstp %st(0)
    fstp %st(1)
    fstp %st(0)
    jmp .l589_5
    .section .rodata
    .balign 4
.l589_13:
    .long 0x7f800000
    .balign 4

__divxc3:
    subq $136, %rsp
    fldt 176(%rsp)
    fld %st(0)
    fchs
    fucomi %st(1), %st
    fld %st(1)
    fcmovnbe %st(1), %st
    fstp %st(1)
    fldt 192(%rsp)
    fld %st(0)
    fchs
    fucomi %st(1), %st
    fld %st(1)
    fcmovnbe %st(1), %st
    fstp %st(1)
    fldt 144(%rsp)
    fld %st(0)
    fchs
    fucomi %st(1), %st
    fld %st(1)
    fstpt -116(%rsp)
    fxch %st(1)
    fcmovnbe %st(1), %st
    fstp %st(1)
    fstpt -68(%rsp)
    fldt 160(%rsp)
    fld %st(0)
    fchs
    fucomi %st(1), %st
    fld %st(1)
    fstpt -128(%rsp)
    fxch %st(1)
    fcmovnbe %st(1), %st
    fstp %st(1)
    fxch %st(3)
    fucomi %st(1), %st
    fxch %st(1)
    fcmovnbe %st(1), %st
    fstp %st(1)
    xorl %eax, %eax
    fldz
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    movl $0, %ecx
    fld %st(0)
    fsub %st(1), %st
    fld %st(2)
    fld %st(5)
    je .l590_0
    fstp %st(0)
    fstp %st(0)
    fucompi %st(0), %st
    fld %st(1)
    fld %st(4)
    fldz
    fxch %st(2)
    fxch %st(1)
    jp .l590_0
    fstp %st(2)
    fstp %st(1)
    fstp %st(0)
    fstpt 96(%rsp)
    movzwl 104(%rsp), %ecx
    movl $16382, %edx
    subl %ecx, %edx
    addl $-16382, %ecx
    movl %edx, -96(%rsp)
    fildl -96(%rsp)
    fld %st(3)
    fscale
    fld %st(2)
    fxch %st(2)
    fxch %st(1)
    fxch %st(2)
    fscale
    fstp %st(1)
    fldz
    fldz
    fxch %st(1)
    fxch %st(3)
    fxch %st(1)
    fxch %st(2)
    fxch %st(1)
.l590_0:
    fstp %st(3)
    fstp %st(1)
    fxch %st(2)
    fstpt -56(%rsp)
    fxch %st(3)
    fstpt -80(%rsp)
    fldt -68(%rsp)
    fucomi %st(2), %st
    fxch %st(2)
    fcmovnbe %st(2), %st
    fstp %st(2)
    fldz
    fxch %st(2)
    fucomi %st(2), %st
    fstp %st(2)
    fld %st(1)
    fsub %st(2), %st
    je .l590_1
    fucompi %st(0), %st
    fldt -56(%rsp)
    jp .l590_2
    fxch %st(2)
    fstpt 80(%rsp)
    movzwl 88(%rsp), %eax
    movl $16382, %edx
    subl %eax, %edx
    addl $-16382, %eax
    movl %edx, -100(%rsp)
    fildl -100(%rsp)
    fldt -116(%rsp)
    fscale
    fstpt -116(%rsp)
    fldt -128(%rsp)
    fscale
    fstp %st(1)
    fstpt -128(%rsp)
    jmp .l590_3
.l590_2:
    fstp %st(2)
.l590_3:
    fxch %st(1)
    jmp .l590_4
.l590_1:
    fstp %st(0)
    fstp %st(1)
    fldt -56(%rsp)
.l590_4:
    fld %st(2)
    fmul %st(3), %st
    fld %st(2)
    fmul %st(3), %st
    faddp %st, %st(1)
    fldz
    fxch %st(1)
    fucomi %st(1), %st
    jne .l590_5
    jnp .l590_6
.l590_5:
    fldt -116(%rsp)
    fsub %st, %st(0)
    fucomi %st(0), %st
    fldt -128(%rsp)
    fsub %st, %st(0)
    jp .l590_7
    fucomi %st(0), %st
    jp .l590_7
    fstp %st(0)
    fstp %st(0)
.l590_6:
    fstp %st(2)
    fstp %st(0)
    fldt -116(%rsp)
    fldt -128(%rsp)
    fxch %st(2)
    fxch %st(4)
    fxch %st(1)
    fxch %st(3)
    fxch %st(2)
    jmp .l590_8
.l590_7:
    fstp %st(6)
    fstp %st(4)
    fldt -116(%rsp)
    fld %st(0)
    fstpt 64(%rsp)
    testb $-128, 73(%rsp)
    fld %st(2)
    fchs
    fxch %st(3)
    fcmovne %st(3), %st
    fxch %st(5)
    fucompi %st(0), %st
    fxch %st(4)
    fcmovu %st(4), %st
    fstp %st(4)
    fxch %st(4)
    fucompi %st(0), %st
    jp .l590_9
    fldt -128(%rsp)
    fstpt 48(%rsp)
    testb $-128, 57(%rsp)
    fldz
    fcmovne %st(1), %st
    fstp %st(1)
    fldt -80(%rsp)
    fxch %st(1)
.l590_8:
    fld %st(1)
    fmul %st(4), %st
    fld %st(3)
    fmul %st(2), %st
    faddp %st, %st(1)
    fdiv %st(5), %st
    subl %ecx, %eax
    movl %eax, -104(%rsp)
    fildl -104(%rsp)
    fxch %st(1)
    fscale
    fxch %st(6)
    fstpt -116(%rsp)
    fld %st(1)
    fstpt -128(%rsp)
    fld %st(2)
    fstpt -44(%rsp)
    fxch %st(2)
    fmulp %st, %st(1)
    fld %st(2)
    fstpt -92(%rsp)
    fld %st(3)
    fstpt -68(%rsp)
    fxch %st(2)
    fmulp %st, %st(3)
    fxch %st(1)
    fsubp %st, %st(2)
    fld %st(2)
    fldt -116(%rsp)
    fdivr %st, %st(3)
    fxch %st(2)
    fxch %st(1)
    fxch %st(3)
    fscale
    fstp %st(1)
    fxch %st(3)
    fucompi %st(0), %st
    jnp .l590_10
    fxch %st(2)
    fucomi %st(0), %st
    jnp .l590_11
    fldz
    fxch %st(3)
    fucompi %st(3), %st
    fstp %st(2)
    fldt -68(%rsp)
    jne .l590_12
    jp .l590_12
    fldt -128(%rsp)
    fucompi %st(0), %st
    jnp .l590_13
    fucomi %st(0), %st
    jnp .l590_13
.l590_12:
    fxch %st(1)
    fstpt -116(%rsp)
    fucomi %st(0), %st
    fld %st(0)
    fsub %st(1), %st
    fldt -44(%rsp)
    jp .l590_14
    fxch %st(1)
    fucomi %st(0), %st
    fxch %st(1)
    jnp .l590_14
    fld %st(0)
    fsub %st(1), %st
    fucomi %st(0), %st
    fldt -92(%rsp)
    fldt -128(%rsp)
    jnp .l590_15
    jmp .l590_16
.l590_11:
    fstp %st(2)
    jmp .l590_17
.l590_14:
    fldt -128(%rsp)
    fld %st(0)
    fsub %st(1), %st
    fstpt 124(%rsp)
    fld %st(1)
    fsub %st(2), %st
    fucomi %st(1), %st
    fldt -92(%rsp)
    jp .l590_18
    fxch %st(1)
    fstpt 112(%rsp)
    fldt 124(%rsp)
    fucompi %st(0), %st
    fldt 112(%rsp)
    fxch %st(2)
    jnp .l590_16
.l590_15:
    fstp %st(2)
    fstp %st(1)
    fld %st(0)
    fxch %st(1)
    fsub %st, %st(0)
    fucompi %st(0), %st
    jp .l590_19
    fstp %st(4)
    fstp %st(0)
    fstp %st(2)
    fxch %st(1)
    fucompi %st(0), %st
    fld1
    fldz
    fld %st(0)
    fcmovu %st(2), %st
    fxch %st(3)
    fucomi %st(0), %st
    fld %st(1)
    fcmovnu %st(4), %st
    fstp %st(4)
    fstpt (%rsp)
    fxch %st(2)
    fabs
    testb $-128, 9(%rsp)
    fld %st(0)
    fchs
    fxch %st(1)
    fcmovne %st(1), %st
    fstp %st(1)
    fldt -128(%rsp)
    fld %st(0)
    fsub %st(1), %st
    fucompi %st(0), %st
    fld %st(3)
    fcmovu %st(3), %st
    fstp %st(3)
    fucomi %st(0), %st
    fxch %st(2)
    fcmovu %st(3), %st
    fstp %st(3)
    fxch %st(1)
    fstpt 16(%rsp)
    fxch %st(1)
    fabs
    fld %st(0)
    fchs
    testb $-128, 25(%rsp)
    fxch %st(1)
    fcmovne %st(1), %st
    fstp %st(1)
    fldt -80(%rsp)
    fld %st(2)
    fmul %st(1), %st
    fldt -56(%rsp)
    fld %st(3)
    fmul %st(1), %st
    faddp %st, %st(2)
    fxch %st(3)
    fmulp %st, %st(2)
    fxch %st(3)
    fmulp %st, %st(2)
    fsubp %st, %st(1)
    flds .l590_20(%rip)
    fmul %st, %st(2)
    jmp .l590_21
.l590_13:
    fstp %st(2)
    fstp %st(0)
    fldt -44(%rsp)
    fstpt 32(%rsp)
    testb $-128, 41(%rsp)
    flds .l590_22(%rip)
    flds .l590_20(%rip)
    fcmovne %st(1), %st
    fstp %st(1)
    fmul %st, %st(1)
    fldt -128(%rsp)
    jmp .l590_21
.l590_18:
    fxch %st(1)
    fxch %st(2)
.l590_16:
    fxch %st(3)
    fucomi %st(0), %st
    jp .l590_23
    fxch %st(2)
    fucomi %st(0), %st
    fxch %st(2)
    jnp .l590_23
    fstp %st(1)
    fxch %st(3)
    fucompi %st(0), %st
    fldt -116(%rsp)
    jp .l590_24
.l590_25:
    fxch %st(2)
    fsub %st, %st(0)
    fucompi %st(0), %st
    fxch %st(1)
    fxch %st(3)
    fxch %st(1)
    jp .l590_26
    fstp %st(4)
    fstp %st(2)
    fxch %st(2)
    fucompi %st(0), %st
    fld1
    fldz
    fld %st(0)
    fcmovu %st(2), %st
    fxch %st(4)
    fucomi %st(0), %st
    fld %st(1)
    fcmovnu %st(5), %st
    fstp %st(5)
    fstpt -32(%rsp)
    fxch %st(3)
    fabs
    testb $-128, -23(%rsp)
    fld %st(0)
    fchs
    fxch %st(1)
    fcmovne %st(1), %st
    fstp %st(1)
    fldt -92(%rsp)
    fld %st(0)
    fsub %st(1), %st
    fucompi %st(0), %st
    fld %st(4)
    fcmovu %st(3), %st
    fstp %st(3)
    fucomi %st(0), %st
    fxch %st(2)
    fcmovu %st(4), %st
    fxch %st(2)
    fstpt -16(%rsp)
    fxch %st(1)
    fabs
    testb $-128, -7(%rsp)
    fld %st(0)
    fchs
    fxch %st(1)
    fcmovne %st(1), %st
    fstp %st(1)
    fld %st(2)
    fmul %st(2), %st
    fldt -128(%rsp)
    fld %st(0)
    fmul %st(3), %st
    faddp %st, %st(2)
    fmulp %st, %st(3)
    fxch %st(3)
    fmulp %st, %st(1)
    fsubrp %st, %st(1)
    fld %st(2)
    fxch %st(2)
    fmulp %st, %st(3)
.l590_21:
    fmulp %st, %st(1)
    fldz
    fldz
    fldz
    fxch %st(3)
    fxch %st(4)
    fxch %st(3)
    jmp .l590_26
.l590_23:
    fstp %st(3)
    fld %st(0)
    fxch %st(1)
    fsub %st, %st(0)
    fucompi %st(0), %st
    jnp .l590_27
    fxch %st(3)
    fucompi %st(3), %st
    fstp %st(2)
    fldt -128(%rsp)
    fldt -116(%rsp)
    fxch %st(2)
    fxch %st(3)
    fxch %st(1)
    fxch %st(2)
    jnp .l590_25
.l590_24:
    fstp %st(2)
    fstp %st(2)
    fstp %st(2)
.l590_10:
    fstp %st(0)
.l590_17:
    fldz
    fldz
    fldz
.l590_26:
    fstp %st(2)
    fstp %st(0)
    fstp %st(0)
    addq $136, %rsp
    retq
.l590_27:
    fstp %st(3)
    fstp %st(1)
    fstp %st(2)
    fstp %st(1)
    fstp %st(0)
    fldt -116(%rsp)
    jmp .l590_17
.l590_9:
    fstp %st(0)
    fldt -80(%rsp)
    fldt -128(%rsp)
    jmp .l590_8
.l590_19:
    fld %st(1)
    fsub %st(2), %st
    fldt -128(%rsp)
    fxch %st(1)
    fxch %st(2)
    fxch %st(1)
    jmp .l590_16
    .section .rodata
.l590_20:
    .long 0x7f800000
    .balign 4
.l590_22:
    .long 0xff800000
    .balign 4

__powixf2:
    movl %edi, %eax
    negl %eax
    cmovsl %edi, %eax
    fldt 8(%rsp)
    testb $1, %al
    fld1
    fld %st(1)
    fcmove %st(1), %st
    cmpl $2, %eax
    jae .l591_0
    fstp %st(2)
    fldz
    jmp .l591_1
.l591_0:
    movl %eax, %ecx
    fxch %st(2)
.l591_2:
    shrl %ecx
    fmul %st, %st(0)
    testb $2, %al
    fld %st(0)
    fcmove %st(2), %st
    fmulp %st, %st(3)
    cmpl $3, %eax
    movl %ecx, %eax
    ja .l591_2
.l591_1:
    fstp %st(0)
    testl %edi, %edi
    sets %al
    fdiv %st(1), %st
    testb %al, %al
    fxch %st(1)
    fcmovne %st(1), %st
    fstp %st(1)
    retq

__udivmodti4:
    pushq %r14
    pushq %rbx
    movq %rcx, %r11
    movq %rsi, %rax
    cmpq %rdx, %rdi
    movq %rsi, %rcx
    sbbq %r11, %rcx
    jae .l592_0
    testq %r8, %r8
    je .l592_1
    movq %rdi, (%r8)
    movq %rax, 8(%r8)
.l592_1:
    xorl %r10d, %r10d
.l592_2:
    xorl %esi, %esi
.l592_3:
    movq %r10, %rax
    movq %rsi, %rdx
    popq %rbx
    popq %r14
    retq
.l592_0:
    movq %rdx, %r9
    testq %r11, %r11
    je .l592_4
    bsrq %r11, %rbx
    xorq $63, %rbx
    je .l592_5
    movl %ebx, %ecx
    shldq %cl, %r9, %r11
    shlq %cl, %r9
    negb %cl
    movq %rax, %rdx
    shrq %cl, %rdx
    movl %ebx, %ecx
    shldq %cl, %rdi, %rax
    shlq %cl, %rdi
    xorl %esi, %esi
    testb $64, %bl
    cmovneq %r9, %r11
    cmovneq %rsi, %r9
    cmovneq %rdi, %rax
    cmovneq %rsi, %rdi
    divq %r11
    movq %rax, %r10
    movq %rdx, %rcx
    movq %r9, %rax
    andq $-2, %rax
    mulq %r10
    andq $-2, %rdi
    cmpq %rax, %rdi
    movq %rcx, %r14
    sbbq %rdx, %r14
    sbbq $0, %r10
    testq %r8, %r8
    je .l592_3
    xorl %esi, %esi
    subq %rax, %rdi
    sbbq %rdx, %rcx
    cmovaeq %rsi, %r11
    cmovaeq %rsi, %r9
    addq %rdi, %r9
    adcq %rcx, %r11
    movl %ebx, %ecx
    shrdq %cl, %r11, %r9
    shrq %cl, %r11
    testb $64, %bl
    cmovneq %r11, %r9
    cmovneq %rsi, %r11
    movq %r11, 8(%r8)
    movq %r9, (%r8)
    jmp .l592_3
.l592_4:
    testq %r9, %r9
    je .l592_6
    testq %rax, %rax
    je .l592_7
    bsrq %r9, %r11
    xorq $63, %r11
    movl %r11d, %ecx
    shlq %cl, %r9
    negb %cl
    movq %rax, %rdx
    shrq %cl, %rdx
    testq %r11, %r11
    cmoveq %r11, %rdx
    movl %r11d, %ecx
    shldq %cl, %rdi, %rax
    shlq %cl, %rdi
    xorl %ecx, %ecx
    testb $64, %r11b
    cmovneq %rdi, %rax
    cmoveq %rdi, %rcx
    divq %r9
    movq %rax, %rsi
    movq %rcx, %rax
    divq %r9
    movq %rax, %r10
    testq %r8, %r8
    je .l592_3
    movl %r11d, %ecx
    shrq %cl, %rdx
    movq %rdx, (%r8)
    movq $0, 8(%r8)
    jmp .l592_3
.l592_5:
    movl $1, %r10d
    testq %r8, %r8
    je .l592_2
    subq %r9, %rdi
    sbbq %r11, %rax
    movq %rdi, (%r8)
    movq %rax, 8(%r8)
    jmp .l592_2
.l592_7:
    xorl %esi, %esi
    movq %rdi, %rax
    xorl %edx, %edx
    divq %r9
    movq %rax, %r10
    testq %r8, %r8
    je .l592_3
    movq %rdx, (%r8)
    movq $0, 8(%r8)
    jmp .l592_2
.l592_6:
    ud2

__udivti3:
    xorl %r8d, %r8d
    jmp __udivmodti4

__umodti3:
    pushq %rbx
    subq $16, %rsp
    movq %rsp, %rbx
    movq %rbx, %r8
    callq __udivmodti4
    movq (%rbx), %rax
    movq 8(%rbx), %rdx
    addq $16, %rsp
    popq %rbx
    retq

__divti3:
    pushq %r15
    pushq %r14
    pushq %rbx
    movq %rcx, %rbx
    movq %rsi, %r14
    movq %rsi, %rax
    sarq $63, %rax
    xorq %rax, %rsi
    xorq %rax, %rdi
    subq %rax, %rdi
    sbbq %rax, %rsi
    movq %rcx, %rax
    sarq $63, %rax
    xorq %rax, %rcx
    xorq %rax, %rdx
    subq %rax, %rdx
    sbbq %rax, %rcx
    xorl %r15d, %r15d
    xorl %r8d, %r8d
    callq __udivmodti4
    movq %rax, %rcx
    negq %rcx
    sbbq %rdx, %r15
    xorq %r14, %rbx
    cmovsq %rcx, %rax
    cmovsq %r15, %rdx
    popq %rbx
    popq %r14
    popq %r15
    retq

__modti3:
    pushq %r14
    pushq %rbx
    subq $24, %rsp
    movq %rsi, %rbx
    movq %rsi, %rax
    sarq $63, %rax
    xorq %rax, %rsi
    xorq %rax, %rdi
    subq %rax, %rdi
    sbbq %rax, %rsi
    movq %rcx, %rax
    sarq $63, %rax
    xorq %rax, %rcx
    xorq %rax, %rdx
    subq %rax, %rdx
    sbbq %rax, %rcx
    movq %rsp, %r14
    movq %r14, %r8
    callq __udivmodti4
    movq (%r14), %rcx
    movq 8(%r14), %rsi
    xorl %edx, %edx
    movq %rcx, %rax
    negq %rax
    sbbq %rsi, %rdx
    testq %rbx, %rbx
    cmovnsq %rcx, %rax
    cmovnsq %rsi, %rdx
    addq $24, %rsp
    popq %rbx
    popq %r14
    retq

__divmodti4:
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    movq %r8, %rbx
    movq %rsi, %r14
    movq %rdi, %r15
    xorl %r13d, %r13d
    movq %rdx, %r12
    negq %r12
    sbbq %rcx, %r13
    callq __divti3
    movq %rax, %rcx
    movq %rdx, %rsi
    movq %r12, %rdi
    imulq %rdx, %rdi
    movq %r12, %rax
    mulq %rcx
    addq %rdi, %rdx
    imulq %rcx, %r13
    addq %rdx, %r13
    addq %r15, %rax
    adcq %r14, %r13
    movq %rax, (%rbx)
    movq %r13, 8(%rbx)
    movq %rcx, %rax
    movq %rsi, %rdx
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    retq

__multi3:
    movq %rdx, %r8
    movq %rdx, %rax
    mulq %rdi
    imulq %r8, %rsi
    addq %rsi, %rdx
    imulq %rdi, %rcx
    addq %rcx, %rdx
    retq

__floatuntidf:
    testq %rsi, %rsi
    je .l599_0
    bsrq %rsi, %rcx
    xorq $63, %rcx
    shldq %cl, %rdi, %rsi
    shlq %cl, %rdi
    xorl %eax, %eax
    testb $64, %cl
    cmovneq %rdi, %rsi
    cmoveq %rdi, %rax
    xorl %edx, %edx
    testq %rax, %rax
    setne %dl
    orq %rsi, %rdx
    movq %rdx, %xmm0
    punpckldq .l599_1(%rip), %xmm0
    subpd .l599_2(%rip), %xmm0
    haddpd %xmm0, %xmm0
    movl $64, %edi
    subl %ecx, %edi
    jmp scalbn
.l599_0:
    movq %rdi, %xmm0
    punpckldq .l599_1(%rip), %xmm0
    subpd .l599_2(%rip), %xmm0
    haddpd %xmm0, %xmm0
    retq
    .section .rodata
    .balign 16
.l599_1:
    .long 1127219200, 1160773632, 0, 0
.l599_2:
    .quad 0x4330000000000000, 0x4530000000000000
    .balign 4

__floattidf:
    testq %rsi, %rsi
    jns __floatuntidf
    pushq %rax
    xorl %eax, %eax
    negq %rdi
    sbbq %rsi, %rax
    movq %rax, %rsi
    callq __floatuntidf
    xorps .l600_0(%rip), %xmm0
    popq %rax
    retq
    .section .rodata
    .balign 16
.l600_0:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

__floatuntisf:
    testq %rsi, %rsi
    je .l601_0
    pushq %rax
    bsrq %rsi, %rcx
    xorq $63, %rcx
    shldq %cl, %rdi, %rsi
    shlq %cl, %rdi
    xorl %edx, %edx
    testb $64, %cl
    cmovneq %rdi, %rsi
    cmoveq %rdi, %rdx
    xorl %eax, %eax
    testq %rdx, %rdx
    setne %al
    orq %rsi, %rax
    js .l601_1
    cvtsi2ss %rax, %xmm0
    jmp .l601_2
.l601_0:
    testq %rdi, %rdi
    js .l601_3
    cvtsi2ss %rdi, %xmm0
    retq
.l601_1:
    shrq %rsi
    andl $1, %eax
    orq %rsi, %rax
    cvtsi2ss %rax, %xmm0
    addss %xmm0, %xmm0
.l601_2:
    movss %xmm0, 4(%rsp)
    movl $64, %edi
    subl %ecx, %edi
    movsd .l601_4(%rip), %xmm0
    callq scalbn
    cvtsd2ss %xmm0, %xmm0
    mulss 4(%rsp), %xmm0
    addq $8, %rsp
    retq
.l601_3:
    movq %rdi, %rax
    shrq %rax
    andl $1, %edi
    orq %rax, %rdi
    cvtsi2ss %rdi, %xmm0
    addss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 8
.l601_4:
    .quad 0x3ff0000000000000
    .balign 4

__floattisf:
    testq %rsi, %rsi
    jns __floatuntisf
    pushq %rax
    xorl %eax, %eax
    negq %rdi
    sbbq %rsi, %rax
    movq %rax, %rsi
    callq __floatuntisf
    xorps .l602_0(%rip), %xmm0
    popq %rax
    retq
    .section .rodata
    .balign 16
.l602_0:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
    .balign 4

__fixunsdfti:
    ucomisd .l603_0(%rip), %xmm0
    jae .l603_1
    xorl %eax, %eax
    xorl %edx, %edx
    retq
.l603_1:
    movq $-1, %rax
    ucomisd .l603_2(%rip), %xmm0
    movq $-1, %rdx
    jae .l603_3
    movsd .l603_4(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l603_5(%rip), %xmm2
    cvttsd2si %xmm1, %rax
    subsd %xmm2, %xmm1
    cvttsd2si %xmm1, %rcx
    movq %rax, %rdx
    sarq $63, %rdx
    andq %rcx, %rdx
    orq %rax, %rdx
    movq %rdx, %xmm1
    punpckldq .l603_6(%rip), %xmm1
    subpd .l603_7(%rip), %xmm1
    haddpd %xmm1, %xmm1
    mulsd .l603_8(%rip), %xmm1
    addsd %xmm0, %xmm1
    cvttsd2si %xmm1, %rcx
    movq %rcx, %rsi
    sarq $63, %rsi
    subsd %xmm2, %xmm1
    cvttsd2si %xmm1, %rax
    andq %rsi, %rax
    orq %rcx, %rax
.l603_3:
    retq
    .section .rodata
    .balign 8
.l603_0:
    .quad 0x3ff0000000000000
.l603_2:
    .quad 0x47f0000000000000
.l603_4:
    .quad 0x3bf0000000000000
.l603_5:
    .quad 0x43e0000000000000
    .balign 16
.l603_6:
    .long 1127219200, 1160773632, 0, 0
.l603_7:
    .quad 0x4330000000000000, 0x4530000000000000
.l603_8:
    .quad 0xc3f0000000000000
    .balign 4

__fixdfti:
    movapd .l604_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    ucomisd .l604_1(%rip), %xmm1
    jae .l604_2
    ucomisd .l604_3(%rip), %xmm1
    jae .l604_4
    xorl %esi, %esi
    xorl %ecx, %ecx
    jmp .l604_5
.l604_2:
    xorpd %xmm1, %xmm1
    xorl %eax, %eax
    ucomisd %xmm1, %xmm0
    seta %al
    negq %rax
    movabsq $-9223372036854775808, %rdx
    sbbq $0, %rdx
    retq
.l604_4:
    movq $-1, %rsi
    ucomisd .l604_6(%rip), %xmm1
    movq $-1, %rcx
    jae .l604_5
    movsd .l604_7(%rip), %xmm2
    mulsd %xmm1, %xmm2
    movsd .l604_8(%rip), %xmm3
    cvttsd2si %xmm2, %rax
    subsd %xmm3, %xmm2
    cvttsd2si %xmm2, %rdx
    movq %rax, %rcx
    sarq $63, %rcx
    andq %rdx, %rcx
    orq %rax, %rcx
    movq %rcx, %xmm2
    punpckldq .l604_9(%rip), %xmm2
    subpd .l604_10(%rip), %xmm2
    haddpd %xmm2, %xmm2
    mulsd .l604_11(%rip), %xmm2
    addsd %xmm1, %xmm2
    cvttsd2si %xmm2, %rax
    movq %rax, %rdx
    sarq $63, %rdx
    subsd %xmm3, %xmm2
    cvttsd2si %xmm2, %rsi
    andq %rdx, %rsi
    orq %rax, %rsi
.l604_5:
    xorl %edx, %edx
    movq %rsi, %rax
    negq %rax
    sbbq %rcx, %rdx
    xorpd %xmm1, %xmm1
    ucomisd %xmm0, %xmm1
    cmovbeq %rcx, %rdx
    cmovbeq %rsi, %rax
    retq
    .section .rodata
    .balign 16
.l604_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l604_1:
    .quad 0x47e0000000000000
.l604_3:
    .quad 0x3ff0000000000000
.l604_6:
    .quad 0x47f0000000000000
.l604_7:
    .quad 0x3bf0000000000000
.l604_8:
    .quad 0x43e0000000000000
.l604_9:
    .long 1127219200, 1160773632, 0, 0
.l604_10:
    .quad 0x4330000000000000, 0x4530000000000000
.l604_11:
    .quad 0xc3f0000000000000
    .balign 4

__fixunssfti:
    ucomiss .l605_0(%rip), %xmm0
    jae .l605_1
    xorl %eax, %eax
    xorl %edx, %edx
    retq
.l605_1:
    cvtss2sd %xmm0, %xmm0
    movq $-1, %rax
    ucomisd .l605_2(%rip), %xmm0
    movq $-1, %rdx
    jae .l605_3
    movsd .l605_4(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l605_5(%rip), %xmm2
    cvttsd2si %xmm1, %rax
    subsd %xmm2, %xmm1
    cvttsd2si %xmm1, %rcx
    movq %rax, %rdx
    sarq $63, %rdx
    andq %rcx, %rdx
    orq %rax, %rdx
    movq %rdx, %xmm1
    punpckldq .l605_6(%rip), %xmm1
    subpd .l605_7(%rip), %xmm1
    haddpd %xmm1, %xmm1
    mulsd .l605_8(%rip), %xmm1
    addsd %xmm0, %xmm1
    cvttsd2si %xmm1, %rcx
    movq %rcx, %rsi
    sarq $63, %rsi
    subsd %xmm2, %xmm1
    cvttsd2si %xmm1, %rax
    andq %rsi, %rax
    orq %rcx, %rax
.l605_3:
    retq
    .section .rodata
    .balign 4
.l605_0:
    .long 0x3f800000
    .balign 8
.l605_2:
    .quad 0x47f0000000000000
.l605_4:
    .quad 0x3bf0000000000000
.l605_5:
    .quad 0x43e0000000000000
    .balign 16
.l605_6:
    .long 1127219200, 1160773632, 0, 0
.l605_7:
    .quad 0x4330000000000000, 0x4530000000000000
.l605_8:
    .quad 0xc3f0000000000000
    .balign 4

__fixsfti:
    cvtss2sd %xmm0, %xmm0
    jmp __fixdfti

__fixunsxfti:
    fldt 8(%rsp)
    fld1
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    jae .l607_0
    fstp %st(0)
    xorl %eax, %eax
    xorl %edx, %edx
    jmp .l607_1
.l607_0:
    movq $-1, %rax
    fldl .l607_2(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    movq $-1, %rdx
    jae .l607_3
    fld %st(0)
    fmuls .l607_4(%rip)
    flds .l607_5(%rip)
    xorl %edx, %edx
    fxch %st(1)
    fucomi %st(1), %st
    fldz
    fld %st(0)
    fcmovnb %st(3), %st
    fsubrp %st, %st(2)
    fxch %st(1)
    fisttpll -24(%rsp)
    setae %dl
    shlq $63, %rdx
    xorl %eax, %eax
    xorq -24(%rsp), %rdx
    movq %rdx, -16(%rsp)
    sets %al
    fildll -16(%rsp)
    fadds .l607_6(,%rax,4)
    fmuls .l607_7(%rip)
    faddp %st, %st(3)
    xorl %eax, %eax
    fxch %st(2)
    fucomi %st(1), %st
    fxch %st(2)
    fcmovnb %st(1), %st
    fstp %st(1)
    fsubrp %st, %st(1)
    fisttpll -8(%rsp)
    setae %al
    shlq $63, %rax
    xorq -8(%rsp), %rax
.l607_1:
    fldz
.l607_3:
    fstp %st(0)
    retq
    .section .rodata
    .balign 8
.l607_2:
    .quad 0x47f0000000000000
    .balign 4
.l607_4:
    .long 0x1f800000
.l607_5:
    .long 0x5f000000
.l607_6:
    .quad 6881500230622117888
.l607_7:
    .long 0xdf800000
    .balign 4

__fixxfti:
    fldt 8(%rsp)
    fld %st(0)
    fchs
    fucomi %st(1), %st
    fld %st(1)
    fcmovnbe %st(1), %st
    fstp %st(1)
    flds .l608_0(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    jae .l608_1
    fld1
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    jae .l608_2
    fstp %st(0)
    xorl %esi, %esi
    xorl %ecx, %ecx
    jmp .l608_3
.l608_1:
    fstp %st(0)
    fldz
    xorl %eax, %eax
    fxch %st(1)
    fucompi %st(1), %st
    fstp %st(0)
    seta %al
    negq %rax
    movabsq $-9223372036854775808, %rdx
    sbbq $0, %rdx
    retq
.l608_2:
    movq $-1, %rsi
    fldl .l608_4(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    movq $-1, %rcx
    jae .l608_5
    fld %st(0)
    fmuls .l608_6(%rip)
    flds .l608_7(%rip)
    xorl %ecx, %ecx
    fxch %st(1)
    fucomi %st(1), %st
    fldz
    fld %st(0)
    fcmovnb %st(3), %st
    fsubrp %st, %st(2)
    fxch %st(1)
    fisttpll -24(%rsp)
    setae %cl
    shlq $63, %rcx
    xorl %eax, %eax
    xorq -24(%rsp), %rcx
    movq %rcx, -16(%rsp)
    sets %al
    fildll -16(%rsp)
    fadds .l608_8(,%rax,4)
    fmuls .l608_9(%rip)
    faddp %st, %st(3)
    xorl %esi, %esi
    fxch %st(2)
    fucomi %st(1), %st
    fxch %st(2)
    fcmovnb %st(1), %st
    fstp %st(1)
    fsubrp %st, %st(1)
    fisttpll -8(%rsp)
    setae %sil
    shlq $63, %rsi
    xorq -8(%rsp), %rsi
.l608_3:
    fldz
.l608_5:
    fstp %st(0)
    xorl %edx, %edx
    movq %rsi, %rax
    negq %rax
    sbbq %rcx, %rdx
    fldz
    fucompi %st(1), %st
    fstp %st(0)
    cmovbeq %rcx, %rdx
    cmovbeq %rsi, %rax
    retq
    .section .rodata
    .balign 4
.l608_0:
    .long 0x7f000000
    .balign 8
.l608_4:
    .quad 0x47f0000000000000
.l608_6:
    .long 0x1f800000
.l608_7:
    .long 0x5f000000
.l608_8:
    .quad 6881500230622117888
.l608_9:
    .long 0xdf800000
    .balign 4

__floatuntixf:
    testq %rsi, %rsi
    je .l609_0
    bsrq %rsi, %rcx
    xorq $63, %rcx
    shldq %cl, %rdi, %rsi
    shlq %cl, %rdi
    xorl %eax, %eax
    testb $64, %cl
    cmovneq %rdi, %rsi
    movabsq $-9223372036854775808, %rdx
    cmoveq %rdi, %rax
    cmpq %rdx, %rax
    ja .l609_1
    jne .l609_2
    movl %esi, %eax
    andl $1, %eax
    je .l609_2
.l609_1:
    movq %rsi, -16(%rsp)
    xorl %eax, %eax
    testq %rsi, %rsi
    sets %al
    fildll -16(%rsp)
    fadds .l609_3(,%rax,4)
    fld1
    faddp %st, %st(1)
    movl $64, %eax
    subl %ecx, %eax
    movl %eax, -32(%rsp)
    fildl -32(%rsp)
    fxch %st(1)
    fscale
    jmp .l609_4
.l609_0:
    movq %rdi, -24(%rsp)
    xorl %eax, %eax
    testq %rdi, %rdi
    sets %al
    fildll -24(%rsp)
    fadds .l609_3(,%rax,4)
    retq
.l609_2:
    movq %rsi, -8(%rsp)
    xorl %eax, %eax
    testq %rsi, %rsi
    sets %al
    fildll -8(%rsp)
    fadds .l609_3(,%rax,4)
    movl $64, %eax
    subl %ecx, %eax
    movl %eax, -28(%rsp)
    fildl -28(%rsp)
    fxch %st(1)
    fscale
.l609_4:
    fstp %st(1)
    retq
    .section .rodata
    .balign 8
.l609_3:
    .quad 6881500230622117888
    .balign 4

__floattixf:
    testq %rsi, %rsi
    jns __floatuntixf
    pushq %rax
    xorl %eax, %eax
    negq %rdi
    sbbq %rsi, %rax
    movq %rax, %rsi
    callq __floatuntixf
    fchs
    popq %rax
    retq

__clzsi2:
    xorl %eax, %eax
    movl $16, %edx
.l611_0:
    movl %edx, %ecx
    negb %cl
    movl %edi, %esi
    shrl %cl, %esi
    movl %edx, %ecx
    testl %esi, %esi
    je .l611_1
    xorl %ecx, %ecx
.l611_1:
    shll %cl, %edi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $2, %edx
    movl %ecx, %edx
    jae .l611_0
    retq

__clzdi2:
    movq %rdi, %rdx
    xorl %eax, %eax
    shrq $32, %rdx
    je .l612_0
    movl $16, %esi
.l612_1:
    movl %esi, %ecx
    negb %cl
    movl %edx, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l612_2
    xorl %ecx, %ecx
.l612_2:
    shll %cl, %edx
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $2, %esi
    movl %ecx, %esi
    jae .l612_1
    retq
.l612_0:
    movl $16, %edx
.l612_3:
    movl %edx, %ecx
    negb %cl
    movl %edi, %esi
    shrl %cl, %esi
    movl %edx, %ecx
    testl %esi, %esi
    je .l612_4
    xorl %ecx, %ecx
.l612_4:
    shll %cl, %edi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l612_3
    addl $32, %eax
    retq

__ctzsi2:
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l613_0:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l613_1
    xorl %ecx, %ecx
.l613_1:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l613_0
    movl $31, %eax
    subl %edx, %eax
    retq

__ctzdi2:
    testl %edi, %edi
    je .l614_0
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l614_1:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l614_2
    xorl %ecx, %ecx
.l614_2:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l614_1
    movl $31, %eax
    jmp .l614_3
.l614_0:
    shrq $32, %rdi
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l614_4:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l614_5
    xorl %ecx, %ecx
.l614_5:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l614_4
    movl $63, %eax
.l614_3:
    subl %edx, %eax
    retq

__ffsdi2:
    testq %rdi, %rdi
    je .l615_0
    pushq %rax
    callq __ctzdi2
    incl %eax
    addq $8, %rsp
    retq
.l615_0:
    xorl %eax, %eax
    retq

__ffssi2:
    testl %edi, %edi
    je .l616_0
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l616_1:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l616_2
    xorl %ecx, %ecx
.l616_2:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l616_1
    movl $32, %eax
    subl %edx, %eax
    retq
.l616_0:
    xorl %eax, %eax
    retq

ffs:
    testl %edi, %edi
    je .l617_0
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l617_1:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l617_2
    xorl %ecx, %ecx
.l617_2:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l617_1
    movl $32, %eax
    subl %edx, %eax
    retq
.l617_0:
    xorl %eax, %eax
    retq

ffsll:
    testq %rdi, %rdi
    je .l618_0
    pushq %rax
    callq __ctzdi2
    incl %eax
    addq $8, %rsp
    retq
.l618_0:
    xorl %eax, %eax
    retq

ffsl:
    testq %rdi, %rdi
    je .l619_0
    pushq %rax
    callq __ctzdi2
    incl %eax
    addq $8, %rsp
    retq
.l619_0:
    xorl %eax, %eax
    retq

__popcountsi2:
    movl %edi, %eax
    shrl %eax
    andl $1431655765, %eax
    subl %eax, %edi
    movl $858993459, %eax
    movl %edi, %ecx
    andl %eax, %ecx
    shrl $2, %edi
    andl %eax, %edi
    addl %ecx, %edi
    movl %edi, %eax
    shrl $4, %eax
    addl %edi, %eax
    andl $252645135, %eax
    movl %eax, %ecx
    shrl $8, %ecx
    addl %eax, %ecx
    movl %ecx, %eax
    shrl $16, %eax
    addl %ecx, %eax
    movzbl %al, %eax
    retq

__popcountdi2:
    movl %edi, %eax
    shrl %eax
    movl $1431655765, %edx
    andl %edx, %eax
    movl %edi, %ecx
    subl %eax, %ecx
    movl $858993459, %eax
    movl %ecx, %esi
    andl %eax, %esi
    shrl $2, %ecx
    andl %eax, %ecx
    addl %esi, %ecx
    movl %ecx, %r8d
    shrl $4, %r8d
    addl %ecx, %r8d
    movl $252645135, %esi
    andl %esi, %r8d
    movl %r8d, %r9d
    shrl $8, %r9d
    addl %r8d, %r9d
    movl %r9d, %ecx
    shrl $16, %ecx
    addl %r9d, %ecx
    movl $255, %r8d
    andl %r8d, %ecx
    movq %rdi, %r9
    shrq $32, %r9
    shrq $33, %rdi
    andl %edx, %edi
    subl %edi, %r9d
    movl %r9d, %edx
    andl %eax, %edx
    shrl $2, %r9d
    andl %eax, %r9d
    addl %edx, %r9d
    movl %r9d, %eax
    shrl $4, %eax
    addl %r9d, %eax
    andl %esi, %eax
    movl %eax, %edx
    shrl $8, %edx
    addl %eax, %edx
    movl %edx, %eax
    shrl $16, %eax
    addl %edx, %eax
    andl %r8d, %eax
    addl %ecx, %eax
    retq

__paritysi2:
    movl %edi, %eax
    shrl $16, %eax
    xorl %edi, %eax
    movl %eax, %ecx
    shrl $8, %ecx
    xorl %eax, %ecx
    movl %ecx, %edx
    shrl $4, %edx
    xorl %ecx, %edx
    andl $15, %edx
    movl $27030, %ecx
    xorl %eax, %eax
    btl %edx, %ecx
    setb %al
    retq

__paritydi2:
    movq %rdi, %rax
    shrq $32, %rax
    xorl %edi, %eax
    movl %eax, %ecx
    shrl $16, %ecx
    xorl %eax, %ecx
    movl %ecx, %eax
    shrl $8, %eax
    xorl %ecx, %eax
    movl %eax, %ecx
    shrl $4, %ecx
    xorl %eax, %ecx
    andl $15, %ecx
    movl $27030, %edx
    xorl %eax, %eax
    btl %ecx, %edx
    setb %al
    retq

__bswapsi2:
    movl %edi, %eax
    bswapl %eax
    retq

__bswapdi2:
    movq %rdi, %rax
    bswapq %rax
    retq

__lasm_from_half:
    movl %edi, %eax
    shll $16, %eax
    andl $-2147483648, %eax
    movl %edi, %ecx
    shrl $10, %ecx
    andl $1023, %edi
    andl $31, %ecx
    je .l626_0
    cmpl $31, %ecx
    jne .l626_1
    movl %edi, %ecx
    shll $13, %ecx
    xorl %edx, %edx
    testl %edi, %edi
    setne %dl
    shll $22, %edx
    orl %ecx, %edx
    addl %edx, %eax
    addl $2139095040, %eax
    jmp .l626_2
.l626_0:
    cvtsi2ss %edi, %xmm0
    mulss .l626_3(%rip), %xmm0
    testl %eax, %eax
    je .l626_4
    xorps .l626_5(%rip), %xmm0
    retq
.l626_1:
    shll $23, %ecx
    shll $13, %edi
    orl %ecx, %edi
    addl %edi, %eax
    addl $939524096, %eax
.l626_2:
    movd %eax, %xmm0
.l626_4:
    retq
    .section .rodata
    .balign 4
.l626_3:
    .long 0x33800000
    .balign 16
.l626_5:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
    .balign 4

__lasm_narrow:
    movl %edx, %eax
    movabsq $4503599627370495, %rcx
    movq %rdi, %rdx
    shrq $48, %rdx
    andl $32768, %edx
    movq %rdi, %r8
    shrq $52, %r8
    movl $2047, %r9d
    andl %r9d, %r8d
    andq %rcx, %rdi
    cmpl %r9d, %r8d
    jne .l627_0
    movl %esi, %ecx
    shll %cl, %eax
    testq %rdi, %rdi
    je .l627_1
    movb $52, %cl
    subb %sil, %cl
    decb %sil
    shrq %cl, %rdi
    btsl %esi, %edi
    jmp .l627_2
.l627_0:
    movl %eax, %r9d
    sarl %r9d
    addl %r9d, %r8d
    addl $-1023, %r8d
    cmpl %eax, %r8d
    jge .l627_3
    addq %rcx, %rdi
    incq %rdi
    testl %r8d, %r8d
    jle .l627_4
    movl $52, %eax
    subl %esi, %eax
    jmp .l627_5
.l627_3:
    movl %esi, %ecx
    shll %cl, %eax
    orl %eax, %edx
    movl %edx, %eax
    retq
.l627_1:
    xorl %edi, %edi
.l627_2:
    orl %edx, %edi
    orl %edi, %eax
    retq
.l627_4:
    addl %esi, %r8d
    movl $53, %ecx
    subl %r8d, %ecx
    cmpl $54, %ecx
    movl $54, %eax
    cmovll %ecx, %eax
    xorl %r8d, %r8d
.l627_5:
    leal -1(%r8), %r9d
    movl %esi, %ecx
    shll %cl, %r9d
    xorl %esi, %esi
    cmpl $1, %r8d
    cmovael %r9d, %esi
    movq $-1, %r8
    movl %eax, %ecx
    shlq %cl, %r8
    notq %r8
    andq %rdi, %r8
    leal -1(%rax), %ecx
    movl $1, %r9d
    shlq %cl, %r9
    movl %eax, %ecx
    shrq %cl, %rdi
    addl %esi, %edi
    movl $1, %eax
    cmpq %r9, %r8
    ja .l627_6
    sete %al
    movl %edi, %ecx
    andb %al, %cl
    movzbl %cl, %eax
.l627_6:
    addl %edi, %eax
    orl %edx, %eax
    retq

__extendhfsf2:
    pextrw $0, %xmm0, %eax
    movzwl %ax, %edi
    jmp __lasm_from_half

__extendhfdf2:
    pushq %rax
    pextrw $0, %xmm0, %eax
    movzwl %ax, %edi
    callq __lasm_from_half
    cvtss2sd %xmm0, %xmm0
    popq %rax
    retq

__truncsfhf2:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    movq %xmm0, %rdi
    movl $10, %esi
    movl $31, %edx
    callq __lasm_narrow
    pinsrw $0, %eax, %xmm0
    popq %rax
    retq

__truncdfhf2:
    pushq %rax
    movq %xmm0, %rdi
    movl $10, %esi
    movl $31, %edx
    callq __lasm_narrow
    pinsrw $0, %eax, %xmm0
    popq %rax
    retq

__eqhf2:
    subq $40, %rsp
    movaps %xmm1, 16(%rsp)
    pextrw $0, %xmm0, %eax
    movzwl %ax, %edi
    callq __lasm_from_half
    movd %xmm0, 12(%rsp)
    movdqa 16(%rsp), %xmm0
    pextrw $0, %xmm0, %eax
    movzwl %ax, %edi
    callq __lasm_from_half
    cmpneqss 12(%rsp), %xmm0
    movd %xmm0, %eax
    andl $1, %eax
    addq $40, %rsp
    retq

__nehf2:
    subq $40, %rsp
    movaps %xmm1, 16(%rsp)
    pextrw $0, %xmm0, %eax
    movzwl %ax, %edi
    callq __lasm_from_half
    movd %xmm0, 12(%rsp)
    movdqa 16(%rsp), %xmm0
    pextrw $0, %xmm0, %eax
    movzwl %ax, %edi
    callq __lasm_from_half
    cmpneqss 12(%rsp), %xmm0
    movd %xmm0, %eax
    andl $1, %eax
    addq $40, %rsp
    retq

__extendhfxf2:
    pushq %rax
    pextrw $0, %xmm0, %eax
    movzwl %ax, %edi
    callq __lasm_from_half
    movd %xmm0, 4(%rsp)
    flds 4(%rsp)
    popq %rax
    retq

__truncxfhf2:
    subq $24, %rsp
    fldt 32(%rsp)
    fstl 16(%rsp)
    movq 16(%rsp), %xmm0
    movq %xmm0, %rdi
    ucomisd %xmm0, %xmm0
    jp .l635_0
    movsd %xmm0, 8(%rsp)
    fldl 8(%rsp)
    fucomi %st(1), %st
    jne .l635_1
    jnp .l635_2
.l635_1:
    movl %edi, %eax
    andl $1, %eax
    jne .l635_2
    xorl %eax, %eax
    fucomi %st(1), %st
    seta %al
    xorl %ecx, %ecx
    fxch %st(1)
    fucompi %st(1), %st
    fstp %st(0)
    seta %cl
    xorpd %xmm1, %xmm1
    ucomisd %xmm0, %xmm1
    cmoval %eax, %ecx
    movzbl %cl, %eax
    decq %rax
    orq $1, %rax
    addq %rax, %rdi
    jmp .l635_3
.l635_2:
    fstp %st(1)
.l635_0:
    fstp %st(0)
.l635_3:
    movl $10, %esi
    movl $31, %edx
    callq __lasm_narrow
    pinsrw $0, %eax, %xmm0
    addq $24, %rsp
    retq

__truncsfbf2:
    pushq %rax
    cvtss2sd %xmm0, %xmm0
    movq %xmm0, %rdi
    movl $7, %esi
    movl $255, %edx
    callq __lasm_narrow
    pinsrw $0, %eax, %xmm0
    popq %rax
    retq

__truncdfbf2:
    pushq %rax
    movq %xmm0, %rdi
    movl $7, %esi
    movl $255, %edx
    callq __lasm_narrow
    pinsrw $0, %eax, %xmm0
    popq %rax
    retq

__ctype_b_loc:
    movq $__lasm_class+256, __lasm_class_at(%rip)
    movl $__lasm_class_at, %eax
    retq

__ctype_tolower_loc:
    movq $__lasm_lower+512, __lasm_lower_at(%rip)
    movl $__lasm_lower_at, %eax
    retq

__ctype_toupper_loc:
    movq $__lasm_upper+512, __lasm_upper_at(%rip)
    movl $__lasm_upper_at, %eax
    retq

__lasm_class:
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 0, 0, 0, 0, 0, 0, 0, 0
    .short 2, 2, 2, 2, 2, 2, 2, 2
    .short 2, 8195, 8194, 8194, 8194, 8194, 2, 2
    .short 2, 2, 2, 2, 2, 2, 2, 2
    .short 2, 2, 2, 2, 2, 2, 2, 2
    .short 24577, 49156, 49156, 49156, 49156, 49156, 49156, 49156
    .short 49156, 49156, 49156, 49156, 49156, 49156, 49156, 49156
    .short 55304, 55304, 55304, 55304, 55304, 55304, 55304, 55304
    .short 55304, 55304, 49156, 49156, 49156, 49156, 49156, 49156
    .short 49156, 54536, 54536, 54536, 54536, 54536, 54536, 50440
    .short 50440, 50440, 50440, 50440, 50440, 50440, 50440, 50440
    .short 50440, 50440, 50440, 50440, 50440, 50440, 50440, 50440
    .short 50440, 50440, 50440, 49156, 49156, 49156, 49156, 49156
    .short 49156, 54792, 54792, 54792, 54792, 54792, 54792, 50696
    .short 50696, 50696, 50696, 50696, 50696, 50696, 50696, 50696
    .short 50696, 50696, 50696, 50696, 50696, 50696, 50696, 50696
    .short 50696, 50696, 50696, 49156, 49156, 49156, 49156, 2
    .zero 256
    .balign 4

__lasm_lower:
    .long 4294967168, 4294967169, 4294967170, 4294967171, 4294967172, 4294967173, 4294967174, 4294967175
    .long 4294967176, 4294967177, 4294967178, 4294967179, 4294967180, 4294967181, 4294967182, 4294967183
    .long 4294967184, 4294967185, 4294967186, 4294967187, 4294967188, 4294967189, 4294967190, 4294967191
    .long 4294967192, 4294967193, 4294967194, 4294967195, 4294967196, 4294967197, 4294967198, 4294967199
    .long 4294967200, 4294967201, 4294967202, 4294967203, 4294967204, 4294967205, 4294967206, 4294967207
    .long 4294967208, 4294967209, 4294967210, 4294967211, 4294967212, 4294967213, 4294967214, 4294967215
    .long 4294967216, 4294967217, 4294967218, 4294967219, 4294967220, 4294967221, 4294967222, 4294967223
    .long 4294967224, 4294967225, 4294967226, 4294967227, 4294967228, 4294967229, 4294967230, 4294967231
    .long 4294967232, 4294967233, 4294967234, 4294967235, 4294967236, 4294967237, 4294967238, 4294967239
    .long 4294967240, 4294967241, 4294967242, 4294967243, 4294967244, 4294967245, 4294967246, 4294967247
    .long 4294967248, 4294967249, 4294967250, 4294967251, 4294967252, 4294967253, 4294967254, 4294967255
    .long 4294967256, 4294967257, 4294967258, 4294967259, 4294967260, 4294967261, 4294967262, 4294967263
    .long 4294967264, 4294967265, 4294967266, 4294967267, 4294967268, 4294967269, 4294967270, 4294967271
    .long 4294967272, 4294967273, 4294967274, 4294967275, 4294967276, 4294967277, 4294967278, 4294967279
    .long 4294967280, 4294967281, 4294967282, 4294967283, 4294967284, 4294967285, 4294967286, 4294967287
    .long 4294967288, 4294967289, 4294967290, 4294967291, 4294967292, 4294967293, 4294967294, 4294967295
    .long 0, 1, 2, 3, 4, 5, 6, 7
    .long 8, 9, 10, 11, 12, 13, 14, 15
    .long 16, 17, 18, 19, 20, 21, 22, 23
    .long 24, 25, 26, 27, 28, 29, 30, 31
    .long 32, 33, 34, 35, 36, 37, 38, 39
    .long 40, 41, 42, 43, 44, 45, 46, 47
    .long 48, 49, 50, 51, 52, 53, 54, 55
    .long 56, 57, 58, 59, 60, 61, 62, 63
    .long 64, 97, 98, 99, 100, 101, 102, 103
    .long 104, 105, 106, 107, 108, 109, 110, 111
    .long 112, 113, 114, 115, 116, 117, 118, 119
    .long 120, 121, 122, 91, 92, 93, 94, 95
    .long 96, 97, 98, 99, 100, 101, 102, 103
    .long 104, 105, 106, 107, 108, 109, 110, 111
    .long 112, 113, 114, 115, 116, 117, 118, 119
    .long 120, 121, 122, 123, 124, 125, 126, 127
    .long 128, 129, 130, 131, 132, 133, 134, 135
    .long 136, 137, 138, 139, 140, 141, 142, 143
    .long 144, 145, 146, 147, 148, 149, 150, 151
    .long 152, 153, 154, 155, 156, 157, 158, 159
    .long 160, 161, 162, 163, 164, 165, 166, 167
    .long 168, 169, 170, 171, 172, 173, 174, 175
    .long 176, 177, 178, 179, 180, 181, 182, 183
    .long 184, 185, 186, 187, 188, 189, 190, 191
    .long 192, 193, 194, 195, 196, 197, 198, 199
    .long 200, 201, 202, 203, 204, 205, 206, 207
    .long 208, 209, 210, 211, 212, 213, 214, 215
    .long 216, 217, 218, 219, 220, 221, 222, 223
    .long 224, 225, 226, 227, 228, 229, 230, 231
    .long 232, 233, 234, 235, 236, 237, 238, 239
    .long 240, 241, 242, 243, 244, 245, 246, 247
    .long 248, 249, 250, 251, 252, 253, 254, 255
    .balign 4

__lasm_upper:
    .long 4294967168, 4294967169, 4294967170, 4294967171, 4294967172, 4294967173, 4294967174, 4294967175
    .long 4294967176, 4294967177, 4294967178, 4294967179, 4294967180, 4294967181, 4294967182, 4294967183
    .long 4294967184, 4294967185, 4294967186, 4294967187, 4294967188, 4294967189, 4294967190, 4294967191
    .long 4294967192, 4294967193, 4294967194, 4294967195, 4294967196, 4294967197, 4294967198, 4294967199
    .long 4294967200, 4294967201, 4294967202, 4294967203, 4294967204, 4294967205, 4294967206, 4294967207
    .long 4294967208, 4294967209, 4294967210, 4294967211, 4294967212, 4294967213, 4294967214, 4294967215
    .long 4294967216, 4294967217, 4294967218, 4294967219, 4294967220, 4294967221, 4294967222, 4294967223
    .long 4294967224, 4294967225, 4294967226, 4294967227, 4294967228, 4294967229, 4294967230, 4294967231
    .long 4294967232, 4294967233, 4294967234, 4294967235, 4294967236, 4294967237, 4294967238, 4294967239
    .long 4294967240, 4294967241, 4294967242, 4294967243, 4294967244, 4294967245, 4294967246, 4294967247
    .long 4294967248, 4294967249, 4294967250, 4294967251, 4294967252, 4294967253, 4294967254, 4294967255
    .long 4294967256, 4294967257, 4294967258, 4294967259, 4294967260, 4294967261, 4294967262, 4294967263
    .long 4294967264, 4294967265, 4294967266, 4294967267, 4294967268, 4294967269, 4294967270, 4294967271
    .long 4294967272, 4294967273, 4294967274, 4294967275, 4294967276, 4294967277, 4294967278, 4294967279
    .long 4294967280, 4294967281, 4294967282, 4294967283, 4294967284, 4294967285, 4294967286, 4294967287
    .long 4294967288, 4294967289, 4294967290, 4294967291, 4294967292, 4294967293, 4294967294, 4294967295
    .long 0, 1, 2, 3, 4, 5, 6, 7
    .long 8, 9, 10, 11, 12, 13, 14, 15
    .long 16, 17, 18, 19, 20, 21, 22, 23
    .long 24, 25, 26, 27, 28, 29, 30, 31
    .long 32, 33, 34, 35, 36, 37, 38, 39
    .long 40, 41, 42, 43, 44, 45, 46, 47
    .long 48, 49, 50, 51, 52, 53, 54, 55
    .long 56, 57, 58, 59, 60, 61, 62, 63
    .long 64, 65, 66, 67, 68, 69, 70, 71
    .long 72, 73, 74, 75, 76, 77, 78, 79
    .long 80, 81, 82, 83, 84, 85, 86, 87
    .long 88, 89, 90, 91, 92, 93, 94, 95
    .long 96, 65, 66, 67, 68, 69, 70, 71
    .long 72, 73, 74, 75, 76, 77, 78, 79
    .long 80, 81, 82, 83, 84, 85, 86, 87
    .long 88, 89, 90, 123, 124, 125, 126, 127
    .long 128, 129, 130, 131, 132, 133, 134, 135
    .long 136, 137, 138, 139, 140, 141, 142, 143
    .long 144, 145, 146, 147, 148, 149, 150, 151
    .long 152, 153, 154, 155, 156, 157, 158, 159
    .long 160, 161, 162, 163, 164, 165, 166, 167
    .long 168, 169, 170, 171, 172, 173, 174, 175
    .long 176, 177, 178, 179, 180, 181, 182, 183
    .long 184, 185, 186, 187, 188, 189, 190, 191
    .long 192, 193, 194, 195, 196, 197, 198, 199
    .long 200, 201, 202, 203, 204, 205, 206, 207
    .long 208, 209, 210, 211, 212, 213, 214, 215
    .long 216, 217, 218, 219, 220, 221, 222, 223
    .long 224, 225, 226, 227, 228, 229, 230, 231
    .long 232, 233, 234, 235, 236, 237, 238, 239
    .long 240, 241, 242, 243, 244, 245, 246, 247
    .long 248, 249, 250, 251, 252, 253, 254, 255
    .balign 4

__lasm_class_at:
    .quad 0
    .balign 4

__lasm_lower_at:
    .quad 0
    .balign 4

__lasm_upper_at:
    .quad 0
    .balign 4

__lasm_quad_pack:
    movq %rcx, %rax
    orq %rdx, %rcx
    je .l647_0
    cmpl $32767, %esi
    jl .l647_1
    movabsq $9223090561878065152, %rax
    orq %rax, %rdi
.l647_0:
    xorl %edx, %edx
    movq %rdi, %rcx
    jmp .l647_2
.l647_1:
    testl %esi, %esi
    jle .l647_3
    movl %esi, %r9d
    jmp .l647_4
.l647_3:
    movl $1, %r8d
    subl %esi, %r8d
    movl $128, %ecx
    cmpl %ecx, %r8d
    cmovgel %ecx, %r8d
    xorl %r9d, %r9d
    cmpl $127, %r8d
    jbe .l647_5
    movl $1, %eax
    xorl %edx, %edx
    jmp .l647_4
.l647_5:
    cmpl $-63, %esi
    jg .l647_6
    movl %r8d, %ecx
    negb %cl
    movq %rdx, %r10
    shlq %cl, %r10
    xorl %r9d, %r9d
    cmpl $-63, %esi
    cmoveq %r9, %r10
    movl %r8d, %ecx
    shrq %cl, %rdx
    xorl %ecx, %ecx
    orq %rax, %r10
    setne %cl
    orq %rdx, %rcx
    xorl %edx, %edx
    jmp .l647_7
.l647_6:
    movq %rdx, %rsi
    movl %r8d, %ecx
    shrq %cl, %rsi
    movq %rax, %r10
    shrdq %cl, %rdx, %r10
    negb %r8b
    movl %r8d, %ecx
    shlq %cl, %rax
    xorl %ecx, %ecx
    testq %rax, %rax
    setne %cl
    orq %r10, %rcx
    movq %rsi, %rdx
.l647_7:
    movq %rcx, %rax
.l647_4:
    movq %rdx, %rsi
    shldq $49, %rax, %rdx
    shrq $15, %rsi
    andl $32767, %eax
    movq %r9, %rcx
    shlq $48, %rcx
    movabsq $-281474976710656, %r8
    addq %rcx, %r8
    xorl %ecx, %ecx
    testl %r9d, %r9d
    cmovneq %r8, %rcx
    addq %rsi, %rcx
    cmpq $16384, %rax
    ja .l647_8
    cmpl $16384, %eax
    jne .l647_9
    movl %edx, %eax
    andl $1, %eax
    je .l647_9
.l647_8:
    addq $1, %rdx
    adcq $0, %rcx
.l647_9:
    orq %rdi, %rcx
.l647_2:
    movq %rdx, -24(%rsp)
    movq %rcx, -16(%rsp)
    movaps -24(%rsp), %xmm0
    retq

__lasm_quad_sum:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    pushq %rax
    movq %rcx, %rax
    movabsq $9223090561878065152, %rcx
    movq %rdi, %r9
    andq %rcx, %r9
    movq %rdx, %r8
    andq %rcx, %r8
    cmpq %rcx, %r9
    je .l648_0
    cmpq %rcx, %r8
    je .l648_0
    leaq (%rdi,%rdi), %rbx
    orq %rsi, %rbx
    jne .l648_1
    leaq (%rdx,%rdx), %rcx
    orq %rax, %rcx
    je .l648_2
.l648_1:
    movabsq $-9223372036854775808, %r11
    movabsq $281474976710655, %r10
    movq %rdi, %r14
    shrq $48, %r14
    movq %rdi, %r9
    andl $32767, %r14d
    je .l648_3
    shldq $15, %rsi, %r9
    orq %r11, %r9
    movq %rsi, %r15
    shlq $15, %r15
    jmp .l648_4
.l648_0:
    movabsq $-9223372036854775808, %r10
    decq %r10
    movq %rdi, %r14
    andq %r10, %r14
    cmpq %rcx, %r14
    sete %r11b
    testq %rsi, %rsi
    setne %bl
    andq %rdx, %r10
    cmpq %rcx, %r10
    seta %r15b
    sete %r12b
    testq %rax, %rax
    setne %bpl
    andb %r12b, %bpl
    orb %r15b, %bpl
    cmpq %rcx, %r14
    ja .l648_5
    andb %bl, %r11b
    jne .l648_5
    testb %bpl, %bpl
    je .l648_6
    cmpq %rcx, %r10
    sete %r8b
    testq %rax, %rax
    setne %r9b
    cmpq %rcx, %r10
    ja .l648_7
    andb %r9b, %r8b
    je .l648_8
.l648_7:
    btsq $47, %rdx
    movq %rax, -96(%rsp)
    movq %rdx, -88(%rsp)
    movaps -96(%rsp), %xmm0
    jmp .l648_9
.l648_5:
    testb %bpl, %bpl
    je .l648_8
    movabsq $281474976710655, %rcx
    movq %rdi, %r8
    andq %rcx, %r8
    andq %rdx, %rcx
    xorl %r9d, %r9d
    cmpq %rax, %rsi
    setae %r9b
    xorl %r10d, %r10d
    cmpq %rcx, %r8
    setae %r10b
    cmovnel %r10d, %r9d
    testb %r9b, %r9b
    cmovneq %rsi, %rax
    cmovneq %rdi, %rdx
    btsq $47, %rdx
    movq %rax, -128(%rsp)
    movq %rdx, -120(%rsp)
    movaps -128(%rsp), %xmm0
    jmp .l648_9
.l648_8:
    btsq $47, %rdi
    movq %rsi, -112(%rsp)
    movq %rdi, -104(%rsp)
    movaps -112(%rsp), %xmm0
    jmp .l648_9
.l648_3:
    andq %r10, %r9
    movq %r9, %rcx
    orq %rsi, %rcx
    je .l648_10
    xorl %r8d, %r8d
    movl $32, %ebp
    testq %r9, %r9
    je .l648_11
    movq %r9, %r14
.l648_12:
    movl %ebp, %ecx
    negb %cl
    movq %r14, %r15
    shrq %cl, %r15
    movl %ebp, %ecx
    testq %r15, %r15
    je .l648_13
    xorl %ecx, %ecx
.l648_13:
    shlq %cl, %r14
    addl %ecx, %r8d
    movl %ebp, %ecx
    shrl %ecx
    cmpl $2, %ebp
    movl %ecx, %ebp
    jae .l648_12
    xorl %ecx, %ecx
    testq %r14, %r14
    sete %cl
    addl %ecx, %r8d
    jne .l648_14
    xorl %r8d, %r8d
    movq %rsi, %r15
    jmp .l648_15
.l648_6:
    cmpq %rcx, %r9
    jne .l648_16
    cmpq %rdx, %rdi
    je .l648_17
    cmpq %rcx, %r8
    jne .l648_17
    movaps .l648_18(%rip), %xmm0
    jmp .l648_9
.l648_2:
    andq %rdi, %rdx
    movq %rdx, -40(%rsp)
    movq $0, -48(%rsp)
    movaps -48(%rsp), %xmm0
    jmp .l648_9
.l648_16:
    movq %rdx, -56(%rsp)
    movq %rax, -64(%rsp)
    movaps -64(%rsp), %xmm0
    jmp .l648_9
.l648_10:
    xorl %r14d, %r14d
    movq %rsi, %r15
    jmp .l648_4
.l648_11:
    movq %rsi, %r14
.l648_19:
    movl %ebp, %ecx
    negb %cl
    movq %r14, %r15
    shrq %cl, %r15
    movl %ebp, %ecx
    testq %r15, %r15
    je .l648_20
    xorl %ecx, %ecx
.l648_20:
    shlq %cl, %r14
    addl %ecx, %r8d
    movl %ebp, %ecx
    shrl %ecx
    cmpl $1, %ebp
    movl %ecx, %ebp
    ja .l648_19
    cmpq $1, %r14
    adcl $64, %r8d
.l648_14:
    cmpl $64, %r8d
    jl .l648_21
    movq %rsi, %r9
    movl %r8d, %ecx
    shlq %cl, %r9
    xorl %r15d, %r15d
    jmp .l648_15
.l648_21:
    movl %r8d, %ecx
    shldq %cl, %rsi, %r9
    movq %rsi, %r15
    shlq %cl, %r15
.l648_15:
    movl $16, %r14d
    subl %r8d, %r14d
.l648_4:
    movq %rdx, %rcx
    shrq $48, %rcx
    andl $32767, %ecx
    je .l648_22
    movq %rdx, %r10
    shldq $15, %rax, %r10
    orq %r11, %r10
    movq %rax, %r12
    shlq $15, %r12
    jmp .l648_23
.l648_22:
    andq %rdx, %r10
    movq %r10, %rcx
    orq %rax, %rcx
    je .l648_24
    xorl %r8d, %r8d
    movl $32, %ebp
    testq %r10, %r10
    je .l648_25
    movq %r10, %r12
.l648_26:
    movl %ebp, %ecx
    negb %cl
    movq %r12, %r13
    shrq %cl, %r13
    movl %ebp, %ecx
    testq %r13, %r13
    je .l648_27
    xorl %ecx, %ecx
.l648_27:
    shlq %cl, %r12
    addl %ecx, %r8d
    movl %ebp, %ecx
    shrl %ecx
    cmpl $2, %ebp
    movl %ecx, %ebp
    jae .l648_26
    xorl %ecx, %ecx
    testq %r12, %r12
    sete %cl
    addl %ecx, %r8d
    jne .l648_28
    xorl %r8d, %r8d
    movq %rax, %r12
    jmp .l648_29
.l648_24:
    xorl %ecx, %ecx
    movq %rax, %r12
    jmp .l648_23
.l648_25:
    movq %rax, %r12
.l648_30:
    movl %ebp, %ecx
    negb %cl
    movq %r12, %r13
    shrq %cl, %r13
    movl %ebp, %ecx
    testq %r13, %r13
    je .l648_31
    xorl %ecx, %ecx
.l648_31:
    shlq %cl, %r12
    addl %ecx, %r8d
    movl %ebp, %ecx
    shrl %ecx
    cmpl $1, %ebp
    movl %ecx, %ebp
    ja .l648_30
    cmpq $1, %r12
    adcl $64, %r8d
.l648_28:
    cmpl $64, %r8d
    jl .l648_32
    movq %rax, %r10
    movl %r8d, %ecx
    shlq %cl, %r10
    xorl %r12d, %r12d
    jmp .l648_29
.l648_32:
    movl %r8d, %ecx
    shldq %cl, %rax, %r10
    movq %rax, %r12
    shlq %cl, %r12
.l648_29:
    movl $16, %ecx
    subl %r8d, %ecx
.l648_23:
    testq %rbx, %rbx
    je .l648_33
    leaq (%rdx,%rdx), %r8
    orq %rax, %r8
    je .l648_34
    andq %r11, %rdi
    andq %r11, %rdx
    cmpl %ecx, %r14d
    jge .l648_35
.l648_36:
    movq %rdx, %rax
    movl %ecx, %esi
    movq %r10, %r11
    movq %r12, %r8
    jmp .l648_37
.l648_33:
    movq %rdx, -24(%rsp)
    movq %rax, -32(%rsp)
    movaps -32(%rsp), %xmm0
    jmp .l648_9
.l648_34:
    movq %rdi, -8(%rsp)
    movq %rsi, -16(%rsp)
    movaps -16(%rsp), %xmm0
    jmp .l648_9
.l648_35:
    jne .l648_38
    xorl %eax, %eax
    cmpq %r12, %r15
    setae %al
    xorl %esi, %esi
    cmpq %r10, %r9
    setae %sil
    cmovel %eax, %esi
    testb %sil, %sil
    je .l648_36
    movq %rdi, %rax
    movl %r14d, %esi
    movq %r9, %r11
    movq %r15, %r8
    movq %r12, %r15
    movq %r10, %r9
    jmp .l648_39
.l648_38:
    movq %rdi, %rax
    movl %r14d, %esi
    movq %r9, %r11
    movq %r15, %r8
    movq %r12, %r15
    movq %r10, %r9
    movl %ecx, %r14d
.l648_39:
    movq %rdx, %rdi
.l648_37:
    movq %r11, %r10
    shldq $62, %r8, %r10
    xorl %ebx, %ebx
    testb $3, %r8b
    setne %bl
    movq %r9, %rdx
    shrq $2, %rdx
    shldq $62, %r15, %r9
    xorl %r8d, %r8d
    testb $3, %r15b
    setne %r8b
    orq %r9, %r8
    movl %esi, %r9d
    subl %r14d, %r9d
    movl $128, %ecx
    cmpl %ecx, %r9d
    cmovgel %ecx, %r9d
    movl %esi, %ebp
    subl %r14d, %ebp
    je .l648_40
    cmpl $128, %ebp
    jl .l648_41
    xorl %ecx, %ecx
    orq %rdx, %r8
    setne %cl
    jmp .l648_42
.l648_41:
    cmpl $64, %ebp
    jl .l648_43
    movl %r9d, %ecx
    negb %cl
    movq %rdx, %r14
    shlq %cl, %r14
    xorl %ecx, %ecx
    cmpl $64, %ebp
    cmoveq %rcx, %r14
    movl %r9d, %ecx
    shrq %cl, %rdx
    xorl %ecx, %ecx
    orq %r8, %r14
    setne %cl
    orq %rdx, %rcx
.l648_42:
    xorl %edx, %edx
    jmp .l648_44
.l648_17:
    movq %rdi, -72(%rsp)
    movq %rsi, -80(%rsp)
    movaps -80(%rsp), %xmm0
    jmp .l648_9
.l648_43:
    movq %rdx, %r14
    movl %r9d, %ecx
    shrq %cl, %r14
    movq %r8, %r15
    shrdq %cl, %rdx, %r15
    negb %r9b
    movl %r9d, %ecx
    shlq %cl, %r8
    xorl %ecx, %ecx
    testq %r8, %r8
    setne %cl
    orq %r15, %rcx
    movq %r14, %rdx
.l648_44:
    movq %rcx, %r8
.l648_40:
    shrq $2, %r11
    orq %rbx, %r10
    cmpq %rdi, %rax
    jne .l648_45
    addq %r10, %r8
    adcq %r11, %rdx
    jmp .l648_46
.l648_45:
    subq %r8, %r10
    sbbq %rdx, %r11
    movq %r11, %rdx
    movq %r10, %r8
.l648_46:
    movq %r8, %rcx
    orq %rdx, %rcx
    je .l648_47
    addl $2, %esi
    xorl %edi, %edi
    movl $32, %r9d
    testq %rdx, %rdx
    je .l648_48
    movq %rdx, %r10
.l648_49:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l648_50
    xorl %ecx, %ecx
.l648_50:
    shlq %cl, %r10
    addl %ecx, %edi
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l648_49
    cmpq $1, %r10
    adcl $0, %edi
    subl %edi, %esi
    testl %edi, %edi
    jne .l648_51
    jmp .l648_52
.l648_47:
    xorps %xmm0, %xmm0
.l648_9:
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l648_48:
    movq %r8, %r10
.l648_53:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l648_54
    xorl %ecx, %ecx
.l648_54:
    shlq %cl, %r10
    addl %ecx, %edi
    movl %r9d, %ecx
    shrl %ecx
    cmpl $1, %r9d
    movl %ecx, %r9d
    ja .l648_53
    cmpq $1, %r10
    adcl $64, %edi
    subl %edi, %esi
.l648_51:
    cmpl $64, %edi
    jl .l648_55
    movl %edi, %ecx
    shlq %cl, %r8
    movq %r8, %rdx
    xorl %r8d, %r8d
    jmp .l648_52
.l648_55:
    movl %edi, %ecx
    shldq %cl, %r8, %rdx
    shlq %cl, %r8
.l648_52:
    movq %rax, %rdi
    movq %r8, %rcx
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    jmp __lasm_quad_pack
    .section .rodata
    .balign 16
.l648_18:
    .quad 0x0000000000000000, 0xffff800000000000
    .balign 4

__addtf3:
    movaps %xmm0, -24(%rsp)
    movq -24(%rsp), %rsi
    movq -16(%rsp), %rdi
    movaps %xmm1, -40(%rsp)
    movq -40(%rsp), %rcx
    movq -32(%rsp), %rdx
    jmp __lasm_quad_sum

__subtf3:
    movaps %xmm1, -40(%rsp)
    movq -32(%rsp), %rax
    movq %rax, %rsi
    btrq $63, %rsi
    movabsq $9223372036854775807, %rdi
    incq %rdi
    xorq %rax, %rdi
    movabsq $9223090561878065152, %r8
    cmpq %r8, %rsi
    movq %rdi, %rdx
    cmoveq %rax, %rdx
    movq -40(%rsp), %rcx
    testq %rcx, %rcx
    cmoveq %rdi, %rdx
    cmpq %r8, %rsi
    cmovaq %rax, %rdx
    movaps %xmm0, -24(%rsp)
    movq -24(%rsp), %rsi
    movq -16(%rsp), %rdi
    jmp __lasm_quad_sum

__multf3:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $56, %rsp
    movabsq $-9223372036854775808, %rdx
    movabsq $9223090561878065152, %rax
    movaps %xmm0, 32(%rsp)
    movq 32(%rsp), %rdi
    movq 40(%rsp), %r11
    movaps %xmm1, 16(%rsp)
    movq 16(%rsp), %r10
    movq 24(%rsp), %r9
    movq %r9, %r15
    xorq %r11, %r15
    andq %rdx, %r15
    movq %r11, %rcx
    notq %rcx
    testq %rax, %rcx
    je .l651_0
    movq %r9, %rcx
    andq %rax, %rcx
    cmpq %rax, %rcx
    je .l651_0
    leaq (%r11,%r11), %rax
    orq %rdi, %rax
    je .l651_1
    leaq (%r9,%r9), %rax
    orq %r10, %rax
    je .l651_1
    movabsq $281474976710655, %r14
    movq %r11, %rcx
    shrq $48, %rcx
    andl $32767, %ecx
    je .l651_2
    shldq $15, %rdi, %r11
    orq %rdx, %r11
    shlq $15, %rdi
    jmp .l651_3
.l651_0:
    decq %rdx
    movq %r11, %rbx
    andq %rdx, %rbx
    cmpq %rax, %rbx
    sete %cl
    testq %rdi, %rdi
    setne %sil
    andq %r9, %rdx
    cmpq %rax, %rdx
    seta %bpl
    sete %r14b
    testq %r10, %r10
    setne %r8b
    andb %r14b, %r8b
    orb %bpl, %r8b
    cmpq %rax, %rbx
    ja .l651_4
    andb %cl, %sil
    jne .l651_4
    testb %r8b, %r8b
    je .l651_5
    cmpq %rax, %rdx
    sete %cl
    testq %r10, %r10
    setne %sil
    cmpq %rax, %rdx
    ja .l651_6
    andb %cl, %sil
    je .l651_7
.l651_6:
    btsq $47, %r9
    movq %r10, -48(%rsp)
    movq %r9, -40(%rsp)
    movaps -48(%rsp), %xmm0
    jmp .l651_8
.l651_1:
    movq %r15, -8(%rsp)
    movq $0, -16(%rsp)
    movaps -16(%rsp), %xmm0
    jmp .l651_8
.l651_4:
    testb %r8b, %r8b
    je .l651_7
    movabsq $281474976710655, %rax
    movq %r11, %rcx
    andq %rax, %rcx
    andq %r9, %rax
    xorl %edx, %edx
    cmpq %r10, %rdi
    setae %dl
    xorl %esi, %esi
    cmpq %rax, %rcx
    setae %sil
    cmovnel %esi, %edx
    testb %dl, %dl
    cmovneq %rdi, %r10
    cmovneq %r11, %r9
    btsq $47, %r9
    movq %r10, -80(%rsp)
    movq %r9, -72(%rsp)
    movaps -80(%rsp), %xmm0
    jmp .l651_8
.l651_7:
    btsq $47, %r11
    movq %rdi, -64(%rsp)
    movq %r11, -56(%rsp)
    movaps -64(%rsp), %xmm0
    jmp .l651_8
.l651_5:
    addq %r11, %r11
    movaps .l651_9(%rip), %xmm0
    orq %rdi, %r11
    je .l651_8
    addq %r9, %r9
    orq %r10, %r9
    je .l651_8
    orq %rax, %r15
    movq %r15, -24(%rsp)
    movq $0, -32(%rsp)
    movaps -32(%rsp), %xmm0
    jmp .l651_8
.l651_2:
    andq %r14, %r11
    movq %r11, %rax
    orq %rdi, %rax
    je .l651_10
    xorl %eax, %eax
    testq %r11, %r11
    je .l651_11
    movl $32, %ebx
    movq %r11, %rsi
.l651_12:
    movl %ebx, %ecx
    negb %cl
    movq %rsi, %r8
    shrq %cl, %r8
    movl %ebx, %ecx
    testq %r8, %r8
    je .l651_13
    xorl %ecx, %ecx
.l651_13:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %ebx, %ecx
    shrl %ecx
    cmpl $2, %ebx
    movl %ecx, %ebx
    jae .l651_12
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %eax
    jne .l651_14
    xorl %eax, %eax
    jmp .l651_15
.l651_10:
    xorl %ecx, %ecx
    jmp .l651_3
.l651_11:
    movl $32, %esi
    movq %rdi, %rbx
.l651_16:
    movl %esi, %ecx
    negb %cl
    movq %rbx, %r8
    shrq %cl, %r8
    movl %esi, %ecx
    testq %r8, %r8
    je .l651_17
    xorl %ecx, %ecx
.l651_17:
    shlq %cl, %rbx
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l651_16
    cmpq $1, %rbx
    adcl $64, %eax
.l651_14:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l651_18
    shlq %cl, %rdi
    movq %rdi, %r11
    xorl %edi, %edi
    jmp .l651_15
.l651_18:
    shldq %cl, %rdi, %r11
    shlq %cl, %rdi
.l651_15:
    movl $16, %ecx
    subl %eax, %ecx
.l651_3:
    movq %r9, %rax
    shrq $48, %rax
    andl $32767, %eax
    movq %r15, -112(%rsp)
    movq %rcx, -120(%rsp)
    je .l651_19
    movq %rax, -128(%rsp)
    shldq $15, %r10, %r9
    orq %rdx, %r9
    shlq $15, %r10
    jmp .l651_20
.l651_19:
    andq %r14, %r9
    movq %r9, %rax
    orq %r10, %rax
    je .l651_21
    xorl %eax, %eax
    testq %r9, %r9
    je .l651_22
    movl $32, %esi
    movq %r9, %rdx
.l651_23:
    movl %esi, %ecx
    negb %cl
    movq %rdx, %r8
    shrq %cl, %r8
    movl %esi, %ecx
    testq %r8, %r8
    je .l651_24
    xorl %ecx, %ecx
.l651_24:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $2, %esi
    movl %ecx, %esi
    jae .l651_23
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l651_25
    xorl %eax, %eax
    jmp .l651_26
.l651_21:
    xorl %eax, %eax
    movq %rax, -128(%rsp)
    jmp .l651_20
.l651_22:
    movl $32, %edx
    movq %r10, %rsi
.l651_27:
    movl %edx, %ecx
    negb %cl
    movq %rsi, %r8
    shrq %cl, %r8
    movl %edx, %ecx
    testq %r8, %r8
    je .l651_28
    xorl %ecx, %ecx
.l651_28:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l651_27
    cmpq $1, %rsi
    adcl $64, %eax
.l651_25:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l651_29
    shlq %cl, %r10
    movq %r10, %r9
    xorl %r10d, %r10d
    jmp .l651_26
.l651_29:
    shldq %cl, %r10, %r9
    shlq %cl, %r10
.l651_26:
    movl $16, %ecx
    subl %eax, %ecx
    movq %rcx, -128(%rsp)
.l651_20:
    movl %r11d, %r13d
    shrq $32, %r11
    movl %r9d, %r15d
    shrq $32, %r9
    movq %r15, %rax
    imulq %r13, %rax
    movq %r15, %rdx
    imulq %r11, %rdx
    movq %r9, %r14
    imulq %r13, %r14
    movl %eax, %esi
    shrq $32, %rax
    movl %edx, %ecx
    addq %rax, %rcx
    movl %r14d, %eax
    addq %rcx, %rax
    movq %rax, -104(%rsp)
    shlq $32, %rax
    orq %rax, %rsi
    movq %rsi, -88(%rsp)
    movl %edi, %ebp
    shrq $32, %rdi
    movl %r10d, %ecx
    movq %rcx, %rax
    imulq %rbp, %rax
    movq %rcx, %rsi
    imulq %rdi, %rsi
    movq %rax, %r8
    shrq $32, %r8
    movl %esi, %r12d
    addq %r8, %r12
    shrq $32, %r10
    movq %r10, %r8
    imulq %rbp, %r8
    movl %r8d, %ebx
    addq %r12, %rbx
    movq %r10, %r12
    imulq %rdi, %r12
    shrq $32, %rsi
    addq %r12, %rsi
    shrq $32, %r8
    addq %rsi, %r8
    movq %rbx, %rsi
    shrq $32, %rsi
    addq %r8, %rsi
    movl %eax, %eax
    shlq $32, %rbx
    orq %rbx, %rax
    movq %rax, -96(%rsp)
    movq %rcx, %r8
    imulq %r13, %r8
    imulq %r11, %rcx
    movq %r8, %rax
    shrq $32, %rax
    movl %ecx, %ebx
    addq %rax, %rbx
    imulq %r10, %r13
    movl %r13d, %eax
    addq %rbx, %rax
    movq %r9, %rbx
    imulq %r11, %rbx
    imulq %r11, %r10
    shrq $32, %rcx
    addq %r10, %rcx
    movl %r8d, %r10d
    shrq $32, %r13
    addq %rcx, %r13
    movq %rax, %rcx
    shrq $32, %rcx
    addq %r13, %rcx
    shlq $32, %rax
    orq %rax, %r10
    movq %r15, %rax
    imulq %rbp, %rax
    imulq %rdi, %r15
    movq %rax, %r8
    shrq $32, %r8
    movl %r15d, %r12d
    addq %r8, %r12
    imulq %r9, %rbp
    movl %ebp, %r11d
    addq %r12, %r11
    imulq %r9, %rdi
    shrq $32, %r15
    addq %rdi, %r15
    movl %eax, %r8d
    shrq $32, %rdx
    shrq $32, %r14
    movq -104(%rsp), %r12
    shrq $32, %r12
    shrq $32, %rbp
    addq %r15, %rbp
    movq %r11, %rax
    shrq $32, %rax
    addq %rbp, %rax
    shlq $32, %r11
    orq %r11, %r8
    leaq (%rax,%rcx), %rdi
    xorl %r9d, %r9d
    addq %r10, %r8
    setb %r9b
    adcq %rcx, %rax
    xorl %r10d, %r10d
    cmpq %rcx, %rax
    setb %r10b
    cmovel %r9d, %r10d
    addq %rsi, %r8
    adcq %rdi, %r9
    sete %al
    cmpq %rsi, %r8
    setb %cl
    addq %rbx, %rdx
    addq %r14, %rdx
    addq %r12, %rdx
    movzbl %r10b, %esi
    addq %rsi, %rdx
    andb %al, %cl
    addq -88(%rsp), %r9
    movzbl %cl, %eax
    adcq %rax, %rdx
    xorl %eax, %eax
    orq -96(%rsp), %r8
    setne %al
    orq %r9, %rax
    movq %rdx, %rcx
    orq %rax, %rcx
    je .l651_30
    testq %rdx, %rdx
    movq -112(%rsp), %rdi
    je .l651_31
    xorl %r8d, %r8d
    movl $32, %esi
    movq %rdx, %r9
.l651_32:
    movl %esi, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %esi, %ecx
    testq %r10, %r10
    je .l651_33
    xorl %ecx, %ecx
.l651_33:
    shlq %cl, %r9
    addl %ecx, %r8d
    movl %esi, %ecx
    shrl %ecx
    cmpl $2, %esi
    movl %ecx, %esi
    jae .l651_32
    cmpq $1, %r9
    adcl $0, %r8d
    movq -120(%rsp), %rsi
    addl -128(%rsp), %esi
    subl %r8d, %esi
    addl $-16382, %esi
    testl %r8d, %r8d
    jne .l651_34
    jmp .l651_35
.l651_30:
    movq -112(%rsp), %rax
    movq %rax, 8(%rsp)
    movq $0, (%rsp)
    movaps (%rsp), %xmm0
.l651_8:
    addq $56, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l651_31:
    xorl %r8d, %r8d
    movl $32, %esi
    movq %rax, %r9
.l651_36:
    movl %esi, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %esi, %ecx
    testq %r10, %r10
    je .l651_37
    xorl %ecx, %ecx
.l651_37:
    shlq %cl, %r9
    addl %ecx, %r8d
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l651_36
    cmpq $1, %r9
    adcl $64, %r8d
    movq -120(%rsp), %rsi
    addl -128(%rsp), %esi
    subl %r8d, %esi
    addl $-16382, %esi
.l651_34:
    cmpl $64, %r8d
    jl .l651_38
    movl %r8d, %ecx
    shlq %cl, %rax
    movq %rax, %rdx
    xorl %eax, %eax
    jmp .l651_35
.l651_38:
    movl %r8d, %ecx
    shldq %cl, %rax, %rdx
    shlq %cl, %rax
.l651_35:
    movq %rax, %rcx
    addq $56, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    jmp __lasm_quad_pack
    .section .rodata
    .balign 16
.l651_9:
    .quad 0x0000000000000000, 0xffff800000000000
    .balign 4

__divtf3:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    movabsq $-9223372036854775808, %r11
    movabsq $9223090561878065152, %rax
    movaps %xmm0, -16(%rsp)
    movq -16(%rsp), %r8
    movq -8(%rsp), %rdx
    movaps %xmm1, -32(%rsp)
    movq -32(%rsp), %r9
    movq -24(%rsp), %r10
    movq %r10, %rdi
    xorq %rdx, %rdi
    andq %r11, %rdi
    movq %rdx, %rcx
    andq %rax, %rcx
    cmpq %rax, %rcx
    je .l652_0
    movq %r10, %rsi
    andq %rax, %rsi
    cmpq %rax, %rsi
    je .l652_0
    leaq (%r10,%r10), %rsi
    leaq (%rdx,%rdx), %rcx
    orq %r8, %rcx
    orq %r9, %rsi
    je .l652_1
    testq %rcx, %rcx
    je .l652_2
    movabsq $281474976710655, %rbx
    movq %rdx, %rsi
    shrq $48, %rsi
    andl $32767, %esi
    je .l652_3
    shldq $15, %r8, %rdx
    orq %r11, %rdx
    shlq $15, %r8
    jmp .l652_4
.l652_0:
    decq %r11
    movq %rdx, %r14
    andq %r11, %r14
    cmpq %rax, %r14
    sete %sil
    testq %r8, %r8
    setne %bl
    andq %r10, %r11
    cmpq %rax, %r11
    seta %r15b
    sete %r12b
    testq %r9, %r9
    setne %bpl
    andb %r12b, %bpl
    orb %r15b, %bpl
    cmpq %rax, %r14
    ja .l652_5
    andb %sil, %bl
    jne .l652_5
    testb %bpl, %bpl
    je .l652_6
    cmpq %rax, %r11
    sete %cl
    testq %r9, %r9
    setne %sil
    cmpq %rax, %r11
    ja .l652_7
    andb %cl, %sil
    je .l652_8
.l652_7:
    btsq $47, %r10
    movq %r9, -96(%rsp)
    movq %r10, -88(%rsp)
    movaps -96(%rsp), %xmm0
    jmp .l652_9
.l652_5:
    testb %bpl, %bpl
    je .l652_8
    movabsq $281474976710655, %rax
    movq %rdx, %rcx
    andq %rax, %rcx
    andq %r10, %rax
    xorl %esi, %esi
    cmpq %r9, %r8
    setae %sil
    xorl %edi, %edi
    cmpq %rax, %rcx
    setae %dil
    cmovnel %edi, %esi
    testb %sil, %sil
    cmovneq %r8, %r9
    cmovneq %rdx, %r10
    btsq $47, %r10
    movq %r9, -128(%rsp)
    movq %r10, -120(%rsp)
    movaps -128(%rsp), %xmm0
    jmp .l652_9
.l652_8:
    btsq $47, %rdx
    movq %r8, -112(%rsp)
    movq %rdx, -104(%rsp)
    movaps -112(%rsp), %xmm0
    jmp .l652_9
.l652_1:
    testq %rcx, %rcx
    je .l652_10
    orq %rax, %rdi
    movq %rdi, -56(%rsp)
    movq $0, -64(%rsp)
    movaps -64(%rsp), %xmm0
    jmp .l652_9
.l652_6:
    andq %r10, %rdx
    notq %rdx
    testq %rdx, %rax
    jne .l652_11
.l652_10:
    movaps .l652_12(%rip), %xmm0
    jmp .l652_9
.l652_2:
    movq %rdi, -40(%rsp)
    movq $0, -48(%rsp)
    movaps -48(%rsp), %xmm0
    jmp .l652_9
.l652_3:
    andq %rbx, %rdx
    movq %rdx, %rax
    orq %r8, %rax
    je .l652_13
    xorl %eax, %eax
    testq %rdx, %rdx
    je .l652_14
    movl $32, %ebp
    movq %rdx, %rsi
.l652_15:
    movl %ebp, %ecx
    negb %cl
    movq %rsi, %r14
    shrq %cl, %r14
    movl %ebp, %ecx
    testq %r14, %r14
    je .l652_16
    xorl %ecx, %ecx
.l652_16:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %ebp, %ecx
    shrl %ecx
    cmpl $2, %ebp
    movl %ecx, %ebp
    jae .l652_15
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %eax
    jne .l652_17
    xorl %eax, %eax
    jmp .l652_18
.l652_11:
    movq %rdi, %rdx
    orq %rax, %rdx
    cmpq %rax, %rcx
    cmovneq %rdi, %rdx
    movq %rdx, -72(%rsp)
    movq $0, -80(%rsp)
    movaps -80(%rsp), %xmm0
.l652_9:
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    popq %rbp
    retq
.l652_13:
    xorl %esi, %esi
    jmp .l652_4
.l652_14:
    movl $32, %esi
    movq %r8, %r14
.l652_19:
    movl %esi, %ecx
    negb %cl
    movq %r14, %r15
    shrq %cl, %r15
    movl %esi, %ecx
    testq %r15, %r15
    je .l652_20
    xorl %ecx, %ecx
.l652_20:
    shlq %cl, %r14
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l652_19
    cmpq $1, %r14
    adcl $64, %eax
.l652_17:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l652_21
    shlq %cl, %r8
    movq %r8, %rdx
    xorl %r8d, %r8d
    jmp .l652_18
.l652_21:
    shldq %cl, %r8, %rdx
    shlq %cl, %r8
.l652_18:
    movl $16, %esi
    subl %eax, %esi
.l652_4:
    movq %r10, %rcx
    shrq $48, %rcx
    andl $32767, %ecx
    je .l652_22
    shldq $15, %r9, %r10
    orq %r11, %r10
    shlq $15, %r9
    jmp .l652_23
.l652_22:
    andq %rbx, %r10
    movq %r10, %rax
    orq %r9, %rax
    je .l652_24
    xorl %eax, %eax
    testq %r10, %r10
    je .l652_25
    movl $32, %ebx
    movq %r10, %r11
.l652_26:
    movl %ebx, %ecx
    negb %cl
    movq %r11, %r14
    shrq %cl, %r14
    movl %ebx, %ecx
    testq %r14, %r14
    je .l652_27
    xorl %ecx, %ecx
.l652_27:
    shlq %cl, %r11
    addl %ecx, %eax
    movl %ebx, %ecx
    shrl %ecx
    cmpl $2, %ebx
    movl %ecx, %ebx
    jae .l652_26
    xorl %ecx, %ecx
    testq %r11, %r11
    sete %cl
    addl %ecx, %eax
    jne .l652_28
    xorl %eax, %eax
    jmp .l652_29
.l652_24:
    xorl %ecx, %ecx
    jmp .l652_23
.l652_25:
    movl $32, %r11d
    movq %r9, %rbx
.l652_30:
    movl %r11d, %ecx
    negb %cl
    movq %rbx, %r14
    shrq %cl, %r14
    movl %r11d, %ecx
    testq %r14, %r14
    je .l652_31
    xorl %ecx, %ecx
.l652_31:
    shlq %cl, %rbx
    addl %ecx, %eax
    movl %r11d, %ecx
    shrl %ecx
    cmpl $1, %r11d
    movl %ecx, %r11d
    ja .l652_30
    cmpq $1, %rbx
    adcl $64, %eax
.l652_28:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l652_32
    shlq %cl, %r9
    movq %r9, %r10
    xorl %r9d, %r9d
    jmp .l652_29
.l652_32:
    shldq %cl, %r9, %r10
    shlq %cl, %r9
.l652_29:
    movl $16, %ecx
    subl %eax, %ecx
.l652_23:
    subl %ecx, %esi
    movq %rdx, %rax
    shrq %rax
    movq %rdx, %rcx
    shldq $63, %r8, %rcx
    andl $1, %r8d
    orq %rcx, %r8
    movq %r10, %r11
    shldq $63, %r9, %r10
    shrq %r11
    andl $1, %r9d
    orq %r10, %r9
    xorl %r10d, %r10d
    cmpq %r9, %r8
    setae %r10b
    xorl %ebx, %ebx
    cmpq %r11, %rax
    setae %bl
    cmovel %r10d, %ebx
    testb %bl, %bl
    je .l652_33
    addl $16383, %esi
    jmp .l652_34
.l652_33:
    andq $-2, %rdx
    shrq $63, %rcx
    orq %rdx, %rcx
    addq %r8, %r8
    addl $16382, %esi
    movq %rcx, %rax
.l652_34:
    movl $128, %r10d
    xorl %edx, %edx
    xorl %ecx, %ecx
.l652_35:
    movq %r10, %rbx
    decq %r10
    xorl %ebp, %ebp
    cmpq %r9, %r8
    setb %bpl
    xorl %r14d, %r14d
    cmpq %r11, %rax
    setb %r14b
    cmovel %ebp, %r14d
    testb %r14b, %r14b
    jne .l652_36
    subq %r9, %r8
    sbbq %r11, %rax
    cmpq $64, %r10
    jb .l652_37
    addb $-65, %bl
    btsq %rbx, %rdx
    jmp .l652_36
.l652_37:
    btsq %r10, %rcx
.l652_36:
    shldq $1, %r8, %rax
    addq %r8, %r8
    cmpq $12, %r10
    ja .l652_35
    xorl %r9d, %r9d
    orq %rax, %r8
    setne %r9b
    orq %r9, %rcx
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    popq %rbp
    jmp __lasm_quad_pack
    .section .rodata
    .balign 16
.l652_12:
    .quad 0x0000000000000000, 0xffff800000000000
    .balign 4

__negtf2:
    movaps %xmm0, -24(%rsp)
    movq -24(%rsp), %rax
    movabsq $-9223372036854775808, %rcx
    xorq -16(%rsp), %rcx
    movq %rcx, -32(%rsp)
    movq %rax, -40(%rsp)
    movaps -40(%rsp), %xmm0
    retq

__eqtf2:
    movaps %xmm0, -24(%rsp)
    movq -24(%rsp), %rcx
    movq -16(%rsp), %rdx
    movq %rdx, %r9
    btrq $63, %r9
    movabsq $9223090561878065152, %r8
    cmpq %r8, %r9
    sete %sil
    testq %rcx, %rcx
    setne %dil
    movaps %xmm1, -40(%rsp)
    movl $1, %eax
    cmpq %r8, %r9
    ja .l654_0
    andb %sil, %dil
    jne .l654_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l654_0
    andb %r9b, %r10b
    jne .l654_0
    leaq (%rdx,%rdx), %r8
    orq %rcx, %r8
    jne .l654_1
    leaq (%rsi,%rsi), %r8
    orq %rdi, %r8
    je .l654_2
.l654_1:
    xorq %rdx, %rsi
    js .l654_0
    xorq %rdi, %rcx
    xorl %eax, %eax
    orq %rsi, %rcx
    setne %al
.l654_0:
    retq
.l654_2:
    xorl %eax, %eax
    retq

__netf2:
    movaps %xmm0, -24(%rsp)
    movq -24(%rsp), %rcx
    movq -16(%rsp), %rdx
    movq %rdx, %r9
    btrq $63, %r9
    movabsq $9223090561878065152, %r8
    cmpq %r8, %r9
    sete %sil
    testq %rcx, %rcx
    setne %dil
    movaps %xmm1, -40(%rsp)
    movl $1, %eax
    cmpq %r8, %r9
    ja .l655_0
    andb %sil, %dil
    jne .l655_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l655_0
    andb %r9b, %r10b
    jne .l655_0
    leaq (%rdx,%rdx), %r8
    orq %rcx, %r8
    jne .l655_1
    leaq (%rsi,%rsi), %r8
    orq %rdi, %r8
    je .l655_2
.l655_1:
    xorq %rdx, %rsi
    js .l655_0
    xorq %rdi, %rcx
    xorl %eax, %eax
    orq %rsi, %rcx
    setne %al
.l655_0:
    retq
.l655_2:
    xorl %eax, %eax
    retq

__lttf2:
    movaps %xmm0, -24(%rsp)
    movq -24(%rsp), %rdx
    movq -16(%rsp), %rcx
    movq %rcx, %r9
    btrq $63, %r9
    movabsq $9223090561878065152, %r8
    cmpq %r8, %r9
    sete %sil
    testq %rdx, %rdx
    setne %dil
    movabsq $8589934592, %rax
    movaps %xmm1, -40(%rsp)
    cmpq %r8, %r9
    ja .l656_0
    andb %sil, %dil
    jne .l656_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l656_0
    andb %r9b, %r10b
    jne .l656_0
    leaq (%rcx,%rcx), %rax
    orq %rdx, %rax
    jne .l656_1
    leaq (%rsi,%rsi), %rax
    orq %rdi, %rax
    je .l656_2
.l656_1:
    movq %rsi, %rax
    xorq %rcx, %rax
    js .l656_3
    cmpq %rdi, %rdx
    jne .l656_4
    cmpq %rsi, %rcx
    jne .l656_4
.l656_2:
    xorl %eax, %eax
    jmp .l656_0
.l656_3:
    xorl %edx, %edx
    testq %rcx, %rcx
    setns %dl
    shlq $33, %rdx
    movabsq $-4294967296, %rax
    addq %rdx, %rax
    jmp .l656_0
.l656_4:
    testq %rcx, %rcx
    sets %al
    xorl %r8d, %r8d
    cmpq %rdi, %rdx
    setae %r8b
    xorl %edx, %edx
    cmpq %rsi, %rcx
    setae %dl
    cmovel %r8d, %edx
    xorb %al, %dl
    movzbl %dl, %ecx
    shlq $33, %rcx
    movabsq $-4294967296, %rax
    addq %rcx, %rax
.l656_0:
    sarq $32, %rax
    retq

__letf2:
    movaps %xmm0, -24(%rsp)
    movq -24(%rsp), %rdx
    movq -16(%rsp), %rcx
    movq %rcx, %r9
    btrq $63, %r9
    movabsq $9223090561878065152, %r8
    cmpq %r8, %r9
    sete %sil
    testq %rdx, %rdx
    setne %dil
    movabsq $8589934592, %rax
    movaps %xmm1, -40(%rsp)
    cmpq %r8, %r9
    ja .l657_0
    andb %sil, %dil
    jne .l657_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l657_0
    andb %r9b, %r10b
    jne .l657_0
    leaq (%rcx,%rcx), %rax
    orq %rdx, %rax
    jne .l657_1
    leaq (%rsi,%rsi), %rax
    orq %rdi, %rax
    je .l657_2
.l657_1:
    movq %rsi, %rax
    xorq %rcx, %rax
    js .l657_3
    cmpq %rdi, %rdx
    jne .l657_4
    cmpq %rsi, %rcx
    jne .l657_4
.l657_2:
    xorl %eax, %eax
    jmp .l657_0
.l657_3:
    xorl %edx, %edx
    testq %rcx, %rcx
    setns %dl
    shlq $33, %rdx
    movabsq $-4294967296, %rax
    addq %rdx, %rax
    jmp .l657_0
.l657_4:
    testq %rcx, %rcx
    sets %al
    xorl %r8d, %r8d
    cmpq %rdi, %rdx
    setae %r8b
    xorl %edx, %edx
    cmpq %rsi, %rcx
    setae %dl
    cmovel %r8d, %edx
    xorb %al, %dl
    movzbl %dl, %ecx
    shlq $33, %rcx
    movabsq $-4294967296, %rax
    addq %rcx, %rax
.l657_0:
    sarq $32, %rax
    retq

__gttf2:
    movaps %xmm0, -24(%rsp)
    movq -24(%rsp), %rdx
    movq -16(%rsp), %rcx
    movq %rcx, %r9
    btrq $63, %r9
    movabsq $9223090561878065152, %r8
    cmpq %r8, %r9
    sete %sil
    testq %rdx, %rdx
    setne %dil
    movabsq $-4294967296, %rax
    movaps %xmm1, -40(%rsp)
    cmpq %r8, %r9
    ja .l658_0
    andb %sil, %dil
    jne .l658_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l658_0
    andb %r9b, %r10b
    jne .l658_0
    leaq (%rcx,%rcx), %r8
    orq %rdx, %r8
    jne .l658_1
    leaq (%rsi,%rsi), %r8
    orq %rdi, %r8
    je .l658_2
.l658_1:
    movq %rsi, %r8
    xorq %rcx, %r8
    js .l658_3
    cmpq %rdi, %rdx
    jne .l658_4
    cmpq %rsi, %rcx
    jne .l658_4
.l658_2:
    xorl %eax, %eax
    jmp .l658_0
.l658_3:
    testq %rcx, %rcx
    movabsq $4294967296, %rcx
    cmovnsq %rcx, %rax
    jmp .l658_0
.l658_4:
    testq %rcx, %rcx
    sets %r8b
    xorl %r9d, %r9d
    cmpq %rdi, %rdx
    setae %r9b
    xorl %edx, %edx
    cmpq %rsi, %rcx
    setae %dl
    cmovel %r9d, %edx
    xorb %r8b, %dl
    movabsq $4294967296, %rcx
    cmovneq %rcx, %rax
.l658_0:
    sarq $32, %rax
    retq

__getf2:
    movaps %xmm0, -24(%rsp)
    movq -24(%rsp), %rdx
    movq -16(%rsp), %rcx
    movq %rcx, %r9
    btrq $63, %r9
    movabsq $9223090561878065152, %r8
    cmpq %r8, %r9
    sete %sil
    testq %rdx, %rdx
    setne %dil
    movabsq $-4294967296, %rax
    movaps %xmm1, -40(%rsp)
    cmpq %r8, %r9
    ja .l659_0
    andb %sil, %dil
    jne .l659_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l659_0
    andb %r9b, %r10b
    jne .l659_0
    leaq (%rcx,%rcx), %r8
    orq %rdx, %r8
    jne .l659_1
    leaq (%rsi,%rsi), %r8
    orq %rdi, %r8
    je .l659_2
.l659_1:
    movq %rsi, %r8
    xorq %rcx, %r8
    js .l659_3
    cmpq %rdi, %rdx
    jne .l659_4
    cmpq %rsi, %rcx
    jne .l659_4
.l659_2:
    xorl %eax, %eax
    jmp .l659_0
.l659_3:
    testq %rcx, %rcx
    movabsq $4294967296, %rcx
    cmovnsq %rcx, %rax
    jmp .l659_0
.l659_4:
    testq %rcx, %rcx
    sets %r8b
    xorl %r9d, %r9d
    cmpq %rdi, %rdx
    setae %r9b
    xorl %edx, %edx
    cmpq %rsi, %rcx
    setae %dl
    cmovel %r9d, %edx
    xorb %r8b, %dl
    movabsq $4294967296, %rcx
    cmovneq %rcx, %rax
.l659_0:
    sarq $32, %rax
    retq

__unordtf2:
    movaps %xmm0, -24(%rsp)
    movabsq $9223372036854775807, %rax
    movq -16(%rsp), %rcx
    andq %rax, %rcx
    movabsq $9223090561878065152, %rdx
    cmpq %rdx, %rcx
    seta %cl
    sete %sil
    cmpq $0, -24(%rsp)
    setne %dil
    andb %sil, %dil
    orb %cl, %dil
    movaps %xmm1, -40(%rsp)
    andq -32(%rsp), %rax
    cmpq %rdx, %rax
    seta %al
    sete %cl
    cmpq $0, -40(%rsp)
    setne %dl
    andb %cl, %dl
    orb %al, %dl
    orb %dil, %dl
    movzbl %dl, %eax
    retq

__extenddftf2:
    movq %xmm0, %rax
    movabsq $-9223372036854775808, %rdi
    andq %rax, %rdi
    movabsq $4503599627370495, %rdx
    andq %rax, %rdx
    movq %rax, %rcx
    shrq $52, %rcx
    andl $2047, %ecx
    je .l661_0
    cmpl $2047, %ecx
    jne .l661_1
    movq %rax, %rcx
    shrq $4, %rcx
    xorl %esi, %esi
    testq %rdx, %rdx
    setne %sil
    shlq $47, %rsi
    orq %rdi, %rcx
    movabsq $9223090561878065152, %rdx
    orq %rcx, %rdx
    orq %rsi, %rdx
    shlq $60, %rax
    movq %rax, -40(%rsp)
    movq %rdx, -32(%rsp)
    movaps -40(%rsp), %xmm0
    retq
.l661_0:
    testq %rdx, %rdx
    je .l661_2
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %r8
.l661_3:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l661_4
    xorl %ecx, %ecx
.l661_4:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l661_3
    cmpq $1, %r8
    adcl $0, %eax
    movl $15372, %esi
    subl %eax, %esi
    testl %eax, %eax
    je .l661_5
    cmpl $63, %eax
    jbe .l661_6
    xorl %edx, %edx
    jmp .l661_5
.l661_1:
    addl $15360, %ecx
    shlq $48, %rcx
    shrq $4, %rdx
    orq %rcx, %rdx
    orq %rdi, %rdx
    shlq $60, %rax
    movq %rax, -56(%rsp)
    movq %rdx, -48(%rsp)
    movaps -56(%rsp), %xmm0
    retq
.l661_2:
    movq %rdi, -16(%rsp)
    movq $0, -24(%rsp)
    movaps -24(%rsp), %xmm0
    retq
.l661_6:
    movl %eax, %ecx
    shlq %cl, %rdx
.l661_5:
    xorl %ecx, %ecx
    jmp __lasm_quad_pack

__extendsftf2:
    movd %xmm0, %eax
    movl %eax, %edi
    shrl $31, %edi
    shlq $63, %rdi
    movl %eax, %edx
    andl $8388607, %edx
    shrl $23, %eax
    testb %al, %al
    je .l662_0
    movzbl %al, %ecx
    cmpl $255, %ecx
    jne .l662_1
    movq %rdx, %rax
    shlq $25, %rax
    xorl %ecx, %ecx
    testq %rdx, %rdx
    setne %cl
    shlq $47, %rcx
    orq %rdi, %rax
    movabsq $9223090561878065152, %rdx
    orq %rax, %rdx
    orq %rcx, %rdx
    movq %rdx, -32(%rsp)
    movq $0, -40(%rsp)
    movaps -40(%rsp), %xmm0
    retq
.l662_0:
    testq %rdx, %rdx
    je .l662_2
    shlq $32, %rdx
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %r8
.l662_3:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l662_4
    xorl %ecx, %ecx
.l662_4:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l662_3
    cmpq $1, %r8
    adcl $0, %eax
    movl $16265, %esi
    subl %eax, %esi
    testl %eax, %eax
    je .l662_5
    cmpl $63, %eax
    jbe .l662_6
    xorl %edx, %edx
    jmp .l662_5
.l662_1:
    movzbl %al, %eax
    addl $16256, %eax
    shlq $48, %rax
    shlq $25, %rdx
    orq %rax, %rdx
    orq %rdi, %rdx
    movq %rdx, -48(%rsp)
    movq $0, -56(%rsp)
    movaps -56(%rsp), %xmm0
    retq
.l662_2:
    movq %rdi, -16(%rsp)
    movq $0, -24(%rsp)
    movaps -24(%rsp), %xmm0
    retq
.l662_6:
    movl %eax, %ecx
    shlq %cl, %rdx
.l662_5:
    xorl %ecx, %ecx
    jmp __lasm_quad_pack

__trunctfdf2:
    pushq %rbx
    movaps %xmm0, -16(%rsp)
    movq -16(%rsp), %r9
    movq -8(%rsp), %rsi
    movabsq $-9223372036854775808, %rdi
    leaq -1(%rdi), %r8
    andq %rsi, %r8
    movabsq $9223090561878065152, %rax
    cmpq %rax, %r8
    sete %cl
    testq %r9, %r9
    setne %dl
    cmpq %rax, %r8
    ja .l663_0
    andb %cl, %dl
    jne .l663_0
    movabsq $9218868437227405312, %r8
    movq %rsi, %rcx
    notq %rcx
    testq %rcx, %rax
    je .l663_1
    movq %rsi, %rdx
    shrq $48, %rdx
    andl $32767, %edx
    je .l663_2
    movq %rsi, %r10
    shldq $15, %r9, %r10
    orq %rdi, %r10
    shlq $15, %r9
    jmp .l663_3
.l663_0:
    shrdq $48, %rsi, %r9
    shrq $12, %r9
    movabsq $9221120237041090560, %r8
    orq %r9, %r8
.l663_1:
    andq %rdi, %rsi
    orq %r8, %rsi
    movq %rsi, %xmm0
    popq %rbx
    retq
.l663_2:
    movabsq $281474976710655, %r10
    andq %rsi, %r10
    movq %r10, %rax
    orq %r9, %rax
    je .l663_4
    xorl %eax, %eax
    testq %r10, %r10
    je .l663_5
    movl $32, %r11d
    movq %r10, %rdx
.l663_6:
    movl %r11d, %ecx
    negb %cl
    movq %rdx, %rbx
    shrq %cl, %rbx
    movl %r11d, %ecx
    testq %rbx, %rbx
    je .l663_7
    xorl %ecx, %ecx
.l663_7:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %r11d, %ecx
    shrl %ecx
    cmpl $2, %r11d
    movl %ecx, %r11d
    jae .l663_6
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l663_8
    xorl %eax, %eax
    jmp .l663_9
.l663_4:
    xorl %eax, %eax
    testq %r9, %r9
    setne %al
    movl $1, %r8d
    orq %rax, %r10
    jne .l663_10
    jmp .l663_11
.l663_5:
    movl $32, %edx
    movq %r9, %r11
.l663_12:
    movl %edx, %ecx
    negb %cl
    movq %r11, %rbx
    shrq %cl, %rbx
    movl %edx, %ecx
    testq %rbx, %rbx
    je .l663_13
    xorl %ecx, %ecx
.l663_13:
    shlq %cl, %r11
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l663_12
    cmpq $1, %r11
    adcl $64, %eax
.l663_8:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l663_14
    shlq %cl, %r9
    movq %r9, %r10
    xorl %r9d, %r9d
    jmp .l663_9
.l663_14:
    shldq %cl, %r9, %r10
    shlq %cl, %r9
.l663_9:
    movl $16, %edx
    subl %eax, %edx
.l663_3:
    xorl %eax, %eax
    testq %r9, %r9
    setne %al
    orq %r10, %rax
    je .l663_11
    cmpl $17406, %edx
    jg .l663_1
    cmpl $15360, %edx
    jg .l663_15
    movl $1, %r8d
    cmpl $15298, %edx
    jl .l663_10
    movb $1, %cl
    subb %dl, %cl
    movq %rax, %r9
    shrq %cl, %r9
    addb $63, %dl
    movl %edx, %ecx
    shlq %cl, %rax
    xorl %r8d, %r8d
    testq %rax, %rax
    setne %r8b
    orq %r9, %r8
.l663_10:
    movq %r8, %rcx
    shrq $11, %rcx
    movq %r8, %rax
    jmp .l663_16
.l663_11:
    xorl %r8d, %r8d
    jmp .l663_1
.l663_15:
    addl $1024, %edx
    shrq $11, %r10
    shlq $52, %rdx
    movabsq $-4503599627370496, %rcx
    addq %r10, %rcx
    addq %rdx, %rcx
.l663_16:
    andl $2047, %eax
    movl $1, %r8d
    cmpq $1024, %rax
    ja .l663_17
    cmpl $1024, %eax
    sete %al
    movl %ecx, %edx
    andb %al, %dl
    movzbl %dl, %r8d
.l663_17:
    addq %rcx, %r8
    jmp .l663_1

__trunctfsf2:
    movaps %xmm0, -24(%rsp)
    movq -24(%rsp), %r8
    movq -16(%rsp), %rsi
    movq %rsi, %rdi
    btrq $63, %rdi
    movabsq $9223090561878065152, %rax
    cmpq %rax, %rdi
    sete %cl
    testq %r8, %r8
    setne %dl
    cmpq %rax, %rdi
    ja .l664_0
    andb %cl, %dl
    jne .l664_0
    movq %rsi, %rcx
    notq %rcx
    movl $2139095040, %edi
    testq %rcx, %rax
    je .l664_1
    movq %rsi, %rdx
    shrq $48, %rdx
    andl $32767, %edx
    je .l664_2
    movq %rsi, %rax
    shldq $15, %r8, %rax
    movabsq $9223372036854775807, %r9
    incq %r9
    orq %rax, %r9
    shlq $15, %r8
    jmp .l664_3
.l664_0:
    movq %rsi, %rdi
    shrq $25, %rdi
    andl $4194303, %edi
    orq $2143289344, %rdi
.l664_1:
    shrq $32, %rsi
    andl $-2147483648, %esi
    orl %edi, %esi
    movd %esi, %xmm0
    retq
.l664_2:
    movabsq $281474976710655, %r9
    andq %rsi, %r9
    movq %r9, %rax
    orq %r8, %rax
    je .l664_4
    xorl %eax, %eax
    testq %r9, %r9
    je .l664_5
    movl $32, %r10d
    movq %r9, %rdx
.l664_6:
    movl %r10d, %ecx
    negb %cl
    movq %rdx, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l664_7
    xorl %ecx, %ecx
.l664_7:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l664_6
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l664_8
    xorl %eax, %eax
    jmp .l664_9
.l664_4:
    xorl %eax, %eax
    testq %r8, %r8
    setne %al
    movl $1, %edi
    orq %rax, %r9
    jne .l664_10
    jmp .l664_11
.l664_5:
    movl $32, %edx
    movq %r8, %r10
.l664_12:
    movl %edx, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %edx, %ecx
    testq %r11, %r11
    je .l664_13
    xorl %ecx, %ecx
.l664_13:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l664_12
    cmpq $1, %r10
    adcl $64, %eax
.l664_8:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l664_14
    shlq %cl, %r8
    movq %r8, %r9
    xorl %r8d, %r8d
    jmp .l664_9
.l664_14:
    shldq %cl, %r8, %r9
    shlq %cl, %r8
.l664_9:
    movl $16, %edx
    subl %eax, %edx
.l664_3:
    xorl %eax, %eax
    testq %r8, %r8
    setne %al
    orq %r9, %rax
    je .l664_11
    cmpl $16510, %edx
    jg .l664_1
    cmpl $16256, %edx
    jg .l664_15
    movl $1, %edi
    cmpl $16194, %edx
    jl .l664_10
    movb $-127, %cl
    subb %dl, %cl
    movq %rax, %r8
    shrq %cl, %r8
    addb $-65, %dl
    movl %edx, %ecx
    shlq %cl, %rax
    xorl %edi, %edi
    testq %rax, %rax
    setne %dil
    orq %r8, %rdi
.l664_10:
    movq %rdi, %rcx
    shrq $40, %rcx
    movq %rdi, %rax
    jmp .l664_16
.l664_11:
    xorl %edi, %edi
    jmp .l664_1
.l664_15:
    addl $-16256, %edx
    shrq $40, %r9
    movl %edx, %ecx
    shlq $23, %rcx
    addq %r9, %rcx
    addq $-8388608, %rcx
.l664_16:
    movabsq $549755813888, %rdx
    movabsq $1099511627775, %r8
    andq %rax, %r8
    movl $1, %edi
    cmpq %rdx, %r8
    ja .l664_17
    sete %al
    movl %ecx, %edx
    andb %al, %dl
    movzbl %dl, %edi
.l664_17:
    addq %rcx, %rdi
    jmp .l664_1

__floatunditf:
    testq %rdi, %rdi
    je .l665_0
    movq %rdi, %rdx
    xorl %eax, %eax
    movl $32, %esi
.l665_1:
    movl %esi, %ecx
    negb %cl
    movq %rdi, %r8
    shrq %cl, %r8
    movl %esi, %ecx
    testq %r8, %r8
    je .l665_2
    xorl %ecx, %ecx
.l665_2:
    shlq %cl, %rdi
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l665_1
    cmpq $1, %rdi
    adcl $0, %eax
    movl $16446, %esi
    subl %eax, %esi
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %edi, %edi
    xorl %ecx, %ecx
    jmp __lasm_quad_pack
.l665_0:
    xorps %xmm0, %xmm0
    retq

__floatditf:
    movq %rdi, %rdx
    negq %rdx
    cmovsq %rdi, %rdx
    jae .l666_0
    movabsq $-9223372036854775808, %rax
    andq %rax, %rdi
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %r8
.l666_1:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l666_2
    xorl %ecx, %ecx
.l666_2:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l666_1
    cmpq $1, %r8
    adcl $0, %eax
    movl $16446, %esi
    subl %eax, %esi
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %ecx, %ecx
    jmp __lasm_quad_pack
.l666_0:
    xorps %xmm0, %xmm0
    retq

__floatunsitf:
    testl %edi, %edi
    je .l667_0
    movl %edi, %edx
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %rdi
.l667_1:
    movl %esi, %ecx
    negb %cl
    movq %rdi, %r8
    shrq %cl, %r8
    movl %esi, %ecx
    testq %r8, %r8
    je .l667_2
    xorl %ecx, %ecx
.l667_2:
    shlq %cl, %rdi
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l667_1
    cmpq $1, %rdi
    adcl $0, %eax
    movl $16446, %esi
    subl %eax, %esi
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %edi, %edi
    xorl %ecx, %ecx
    jmp __lasm_quad_pack
.l667_0:
    xorps %xmm0, %xmm0
    retq

__floatsitf:
    movl %edi, %edx
    negl %edx
    cmovsl %edi, %edx
    jae .l668_0
    andl $-2147483648, %edi
    shlq $32, %rdi
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %r8
.l668_1:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l668_2
    xorl %ecx, %ecx
.l668_2:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l668_1
    cmpq $1, %r8
    adcl $0, %eax
    movl $16446, %esi
    subl %eax, %esi
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %ecx, %ecx
    jmp __lasm_quad_pack
.l668_0:
    xorps %xmm0, %xmm0
    retq

__fixtfsi:
    movabsq $-9223372036854775808, %rdx
    movaps %xmm0, -24(%rsp)
    movq -24(%rsp), %r8
    movq -16(%rsp), %rsi
    movq %rsi, %r9
    shrq $48, %r9
    andl $32767, %r9d
    je .l669_0
    shrdq $49, %rsi, %r8
    orq %rdx, %r8
    movq %r8, %rdi
    jmp .l669_1
.l669_0:
    movabsq $281474976710655, %rdi
    andq %rsi, %rdi
    movq %rdi, %rax
    orq %r8, %rax
    je .l669_2
    xorl %eax, %eax
    testq %rdi, %rdi
    je .l669_3
    movl $32, %r10d
    movq %rdi, %r9
.l669_4:
    movl %r10d, %ecx
    negb %cl
    movq %r9, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l669_5
    xorl %ecx, %ecx
.l669_5:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l669_4
    xorl %ecx, %ecx
    testq %r9, %r9
    sete %cl
    addl %ecx, %eax
    jne .l669_6
    xorl %eax, %eax
    jmp .l669_7
.l669_3:
    movl $32, %r9d
    movq %r8, %r10
.l669_8:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l669_9
    xorl %ecx, %ecx
.l669_9:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $1, %r9d
    movl %ecx, %r9d
    ja .l669_8
    cmpq $1, %r10
    adcl $64, %eax
.l669_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l669_10
    shlq %cl, %r8
    movq %r8, %rdi
    jmp .l669_7
.l669_10:
    shldq %cl, %r8, %rdi
.l669_7:
    movl $16, %r9d
    subl %eax, %r9d
.l669_1:
    cmpl $16383, %r9d
    jge .l669_11
.l669_2:
    xorl %eax, %eax
    retq
.l669_11:
    leal -16383(%r9), %eax
    cmpl $31, %eax
    jae .l669_12
    movb $62, %cl
    subb %r9b, %cl
    shrq %cl, %rdi
    movq %rdi, %rax
    negq %rax
    testq %rdx, %rsi
    cmoveq %rdi, %rax
    retq
.l669_12:
    andq %rdx, %rsi
    cmpq $1, %rsi
    movl $2147483648, %eax
    sbbq $0, %rax
    retq

__fixtfdi:
    movabsq $-9223372036854775808, %rdx
    movaps %xmm0, -24(%rsp)
    movq -24(%rsp), %r8
    movq -16(%rsp), %rsi
    movq %rsi, %r9
    shrq $48, %r9
    andl $32767, %r9d
    je .l670_0
    shrdq $49, %rsi, %r8
    orq %rdx, %r8
    movq %r8, %rdi
    jmp .l670_1
.l670_0:
    movabsq $281474976710655, %rdi
    andq %rsi, %rdi
    movq %rdi, %rax
    orq %r8, %rax
    je .l670_2
    xorl %eax, %eax
    testq %rdi, %rdi
    je .l670_3
    movl $32, %r10d
    movq %rdi, %r9
.l670_4:
    movl %r10d, %ecx
    negb %cl
    movq %r9, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l670_5
    xorl %ecx, %ecx
.l670_5:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l670_4
    xorl %ecx, %ecx
    testq %r9, %r9
    sete %cl
    addl %ecx, %eax
    jne .l670_6
    xorl %eax, %eax
    jmp .l670_7
.l670_3:
    movl $32, %r9d
    movq %r8, %r10
.l670_8:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l670_9
    xorl %ecx, %ecx
.l670_9:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $1, %r9d
    movl %ecx, %r9d
    ja .l670_8
    cmpq $1, %r10
    adcl $64, %eax
.l670_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l670_10
    shlq %cl, %r8
    movq %r8, %rdi
    jmp .l670_7
.l670_10:
    shldq %cl, %r8, %rdi
.l670_7:
    movl $16, %r9d
    subl %eax, %r9d
.l670_1:
    cmpl $16383, %r9d
    jge .l670_11
.l670_2:
    xorl %eax, %eax
    retq
.l670_11:
    leal -16383(%r9), %eax
    cmpl $63, %eax
    jae .l670_12
    movb $62, %cl
    subb %r9b, %cl
    shrq %cl, %rdi
    movq %rdi, %rax
    negq %rax
    testq %rdx, %rsi
    cmoveq %rdi, %rax
    retq
.l670_12:
    leaq -1(%rdx), %rax
    testq %rdx, %rsi
    cmovneq %rdx, %rax
    retq

__fixunstfsi:
    movaps %xmm0, -24(%rsp)
    movq -24(%rsp), %rdi
    movq -16(%rsp), %rsi
    movq %rsi, %r8
    shrq $48, %r8
    andl $32767, %r8d
    je .l671_0
    shrdq $49, %rsi, %rdi
    btsq $63, %rdi
    movq %rdi, %rdx
    jmp .l671_1
.l671_0:
    movabsq $281474976710655, %rdx
    andq %rsi, %rdx
    movq %rdx, %rax
    orq %rdi, %rax
    je .l671_2
    xorl %eax, %eax
    testq %rdx, %rdx
    je .l671_3
    movl $32, %r9d
    movq %rdx, %r8
.l671_4:
    movl %r9d, %ecx
    negb %cl
    movq %r8, %r10
    shrq %cl, %r10
    movl %r9d, %ecx
    testq %r10, %r10
    je .l671_5
    xorl %ecx, %ecx
.l671_5:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l671_4
    xorl %ecx, %ecx
    testq %r8, %r8
    sete %cl
    addl %ecx, %eax
    jne .l671_6
    xorl %eax, %eax
    jmp .l671_7
.l671_2:
    xorl %eax, %eax
    retq
.l671_3:
    movl $32, %r8d
    movq %rdi, %r9
.l671_8:
    movl %r8d, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %r8d, %ecx
    testq %r10, %r10
    je .l671_9
    xorl %ecx, %ecx
.l671_9:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r8d, %ecx
    shrl %ecx
    cmpl $1, %r8d
    movl %ecx, %r8d
    ja .l671_8
    cmpq $1, %r9
    adcl $64, %eax
.l671_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l671_10
    shlq %cl, %rdi
    movq %rdi, %rdx
    jmp .l671_7
.l671_10:
    shldq %cl, %rdi, %rdx
.l671_7:
    movl $16, %r8d
    subl %eax, %r8d
.l671_1:
    xorl %eax, %eax
    testq %rsi, %rsi
    js .l671_11
    cmpl $16383, %r8d
    jl .l671_11
    leal -16383(%r8), %ecx
    movl $-1, %eax
    cmpl $31, %ecx
    ja .l671_11
    movb $62, %cl
    subb %r8b, %cl
    shrq %cl, %rdx
    movl %edx, %eax
.l671_11:
    retq

__fixunstfdi:
    movaps %xmm0, -24(%rsp)
    movq -24(%rsp), %rdi
    movq -16(%rsp), %rsi
    movq %rsi, %r8
    shrq $48, %r8
    andl $32767, %r8d
    je .l672_0
    shrdq $49, %rsi, %rdi
    btsq $63, %rdi
    movq %rdi, %rdx
    jmp .l672_1
.l672_0:
    movabsq $281474976710655, %rdx
    andq %rsi, %rdx
    movq %rdx, %rax
    orq %rdi, %rax
    je .l672_2
    xorl %eax, %eax
    testq %rdx, %rdx
    je .l672_3
    movl $32, %r9d
    movq %rdx, %r8
.l672_4:
    movl %r9d, %ecx
    negb %cl
    movq %r8, %r10
    shrq %cl, %r10
    movl %r9d, %ecx
    testq %r10, %r10
    je .l672_5
    xorl %ecx, %ecx
.l672_5:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l672_4
    xorl %ecx, %ecx
    testq %r8, %r8
    sete %cl
    addl %ecx, %eax
    jne .l672_6
    xorl %eax, %eax
    jmp .l672_7
.l672_2:
    xorl %eax, %eax
    retq
.l672_3:
    movl $32, %r8d
    movq %rdi, %r9
.l672_8:
    movl %r8d, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %r8d, %ecx
    testq %r10, %r10
    je .l672_9
    xorl %ecx, %ecx
.l672_9:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r8d, %ecx
    shrl %ecx
    cmpl $1, %r8d
    movl %ecx, %r8d
    ja .l672_8
    cmpq $1, %r9
    adcl $64, %eax
.l672_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l672_10
    shlq %cl, %rdi
    movq %rdi, %rdx
    jmp .l672_7
.l672_10:
    shldq %cl, %rdi, %rdx
.l672_7:
    movl $16, %r8d
    subl %eax, %r8d
.l672_1:
    xorl %eax, %eax
    testq %rsi, %rsi
    js .l672_11
    cmpl $16383, %r8d
    jl .l672_11
    leal -16383(%r8), %ecx
    movq $-1, %rax
    cmpl $63, %ecx
    ja .l672_11
    movb $62, %cl
    subb %r8b, %cl
    shrq %cl, %rdx
    movq %rdx, %rax
.l672_11:
    retq

__floatuntitf:
    movq %rsi, %rcx
    orq %rdi, %rcx
    je .l673_0
    movq %rsi, %rdx
    movq %rdi, %rax
    xorl %edi, %edi
    testq %rsi, %rsi
    je .l673_1
    movl $32, %r8d
    movq %rdx, %rsi
.l673_2:
    movl %r8d, %ecx
    negb %cl
    movq %rsi, %r9
    shrq %cl, %r9
    movl %r8d, %ecx
    testq %r9, %r9
    je .l673_3
    xorl %ecx, %ecx
.l673_3:
    shlq %cl, %rsi
    addl %ecx, %edi
    movl %r8d, %ecx
    shrl %ecx
    cmpl $2, %r8d
    movl %ecx, %r8d
    jae .l673_2
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %edi
    jne .l673_4
    movl $16510, %esi
    jmp .l673_5
.l673_0:
    xorps %xmm0, %xmm0
    retq
.l673_1:
    movl $32, %esi
    movq %rax, %r8
.l673_6:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l673_7
    xorl %ecx, %ecx
.l673_7:
    shlq %cl, %r8
    addl %ecx, %edi
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l673_6
    cmpq $1, %r8
    adcl $64, %edi
.l673_4:
    movl $16510, %esi
    subl %edi, %esi
    cmpl $64, %edi
    jl .l673_8
    movl %edi, %ecx
    shlq %cl, %rax
    movq %rax, %rdx
    xorl %eax, %eax
    jmp .l673_5
.l673_8:
    movl %edi, %ecx
    shldq %cl, %rax, %rdx
    shlq %cl, %rax
.l673_5:
    xorl %edi, %edi
    movq %rax, %rcx
    jmp __lasm_quad_pack

__floattitf:
    movq %rdi, %rax
    movq %rsi, %rcx
    sarq $63, %rcx
    movq %rsi, %rdx
    xorq %rcx, %rdx
    xorq %rcx, %rax
    subq %rcx, %rax
    sbbq %rcx, %rdx
    movabsq $-9223372036854775808, %rdi
    andq %rsi, %rdi
    movq %rdx, %rcx
    orq %rax, %rcx
    je .l674_0
    xorl %r8d, %r8d
    testq %rdx, %rdx
    je .l674_1
    movl $32, %r9d
    movq %rdx, %rsi
.l674_2:
    movl %r9d, %ecx
    negb %cl
    movq %rsi, %r10
    shrq %cl, %r10
    movl %r9d, %ecx
    testq %r10, %r10
    je .l674_3
    xorl %ecx, %ecx
.l674_3:
    shlq %cl, %rsi
    addl %ecx, %r8d
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l674_2
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %r8d
    jne .l674_4
    movl $16510, %esi
    jmp .l674_5
.l674_0:
    movq %rdi, -16(%rsp)
    movq $0, -24(%rsp)
    movaps -24(%rsp), %xmm0
    retq
.l674_1:
    movl $32, %esi
    movq %rax, %r9
.l674_6:
    movl %esi, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %esi, %ecx
    testq %r10, %r10
    je .l674_7
    xorl %ecx, %ecx
.l674_7:
    shlq %cl, %r9
    addl %ecx, %r8d
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l674_6
    cmpq $1, %r9
    adcl $64, %r8d
.l674_4:
    movl $16510, %esi
    subl %r8d, %esi
    cmpl $64, %r8d
    jl .l674_8
    movl %r8d, %ecx
    shlq %cl, %rax
    movq %rax, %rdx
    xorl %eax, %eax
    jmp .l674_5
.l674_8:
    movl %r8d, %ecx
    shldq %cl, %rax, %rdx
    shlq %cl, %rax
.l674_5:
    movq %rax, %rcx
    jmp __lasm_quad_pack

__fixtfti:
    movabsq $-9223372036854775808, %rsi
    movaps %xmm0, -24(%rsp)
    movq -24(%rsp), %r8
    movq -16(%rsp), %rdi
    movq %rdi, %rdx
    shrq $48, %rdx
    andl $32767, %edx
    je .l675_0
    movq %rdi, %r9
    shldq $15, %r8, %r9
    orq %rsi, %r9
    shlq $15, %r8
    jmp .l675_1
.l675_0:
    movabsq $281474976710655, %r9
    andq %rdi, %r9
    movq %r9, %rax
    orq %r8, %rax
    je .l675_2
    xorl %eax, %eax
    testq %r9, %r9
    je .l675_3
    movl $32, %r10d
    movq %r9, %rdx
.l675_4:
    movl %r10d, %ecx
    negb %cl
    movq %rdx, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l675_5
    xorl %ecx, %ecx
.l675_5:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l675_4
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l675_6
    xorl %eax, %eax
    jmp .l675_7
.l675_3:
    movl $32, %edx
    movq %r8, %r10
.l675_8:
    movl %edx, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %edx, %ecx
    testq %r11, %r11
    je .l675_9
    xorl %ecx, %ecx
.l675_9:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l675_8
    cmpq $1, %r10
    adcl $64, %eax
.l675_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l675_10
    shlq %cl, %r8
    movq %r8, %r9
    xorl %r8d, %r8d
    jmp .l675_7
.l675_10:
    shldq %cl, %r8, %r9
    shlq %cl, %r8
.l675_7:
    movl $16, %edx
    subl %eax, %edx
.l675_1:
    cmpl $16383, %edx
    jge .l675_11
.l675_2:
    xorl %eax, %eax
    xorl %edx, %edx
    retq
.l675_11:
    leal -16383(%rdx), %eax
    cmpl $127, %eax
    jae .l675_12
    movb $126, %cl
    subb %dl, %cl
    shrdq %cl, %r9, %r8
    shrq %cl, %r9
    xorl %edx, %edx
    testb $64, %cl
    cmovneq %r9, %r8
    cmovneq %rdx, %r9
    movq %r8, %rax
    negq %rax
    sbbq %r9, %rdx
    testq %rsi, %rdi
    cmoveq %r8, %rax
    cmoveq %r9, %rdx
    retq
.l675_12:
    leaq -1(%rsi), %rdx
    xorl %eax, %eax
    testq %rsi, %rdi
    sete %al
    cmovneq %rsi, %rdx
    negq %rax
    retq

__fixunstfti:
    movaps %xmm0, -24(%rsp)
    movq -24(%rsp), %rsi
    movq -16(%rsp), %rdx
    movq %rdx, %r8
    shrq $48, %r8
    andl $32767, %r8d
    je .l676_0
    movq %rdx, %rdi
    shldq $15, %rsi, %rdi
    btsq $63, %rdi
    shlq $15, %rsi
    jmp .l676_1
.l676_0:
    movabsq $281474976710655, %rdi
    andq %rdx, %rdi
    movq %rdi, %rax
    orq %rsi, %rax
    je .l676_2
    xorl %eax, %eax
    testq %rdi, %rdi
    je .l676_3
    movl $32, %r9d
    movq %rdi, %r8
.l676_4:
    movl %r9d, %ecx
    negb %cl
    movq %r8, %r10
    shrq %cl, %r10
    movl %r9d, %ecx
    testq %r10, %r10
    je .l676_5
    xorl %ecx, %ecx
.l676_5:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l676_4
    xorl %ecx, %ecx
    testq %r8, %r8
    sete %cl
    addl %ecx, %eax
    jne .l676_6
    xorl %eax, %eax
    jmp .l676_7
.l676_2:
    xorl %eax, %eax
    jmp .l676_8
.l676_3:
    movl $32, %r8d
    movq %rsi, %r9
.l676_9:
    movl %r8d, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %r8d, %ecx
    testq %r10, %r10
    je .l676_10
    xorl %ecx, %ecx
.l676_10:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r8d, %ecx
    shrl %ecx
    cmpl $1, %r8d
    movl %ecx, %r8d
    ja .l676_9
    cmpq $1, %r9
    adcl $64, %eax
.l676_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l676_11
    shlq %cl, %rsi
    movq %rsi, %rdi
    xorl %esi, %esi
    jmp .l676_7
.l676_11:
    shldq %cl, %rsi, %rdi
    shlq %cl, %rsi
.l676_7:
    movl $16, %r8d
    subl %eax, %r8d
.l676_1:
    xorl %eax, %eax
    testq %rdx, %rdx
    js .l676_8
    movl $0, %edx
    cmpl $16383, %r8d
    jl .l676_12
    leal -16383(%r8), %ecx
    movq $-1, %rax
    movq $-1, %rdx
    cmpl $127, %ecx
    ja .l676_12
    movb $126, %cl
    subb %r8b, %cl
    shrdq %cl, %rdi, %rsi
    shrq %cl, %rdi
    xorl %edx, %edx
    testb $64, %cl
    cmovneq %rdi, %rsi
    cmoveq %rdi, %rdx
    movq %rsi, %rax
.l676_12:
    retq
.l676_8:
    xorl %edx, %edx
    retq

__extendxftf2:
    movl 16(%rsp), %esi
    movq 8(%rsp), %rdx
    movl %esi, %edi
    shrl $15, %edi
    shlq $63, %rdi
    movl $32767, %eax
    andl %eax, %esi
    cmpl %eax, %esi
    jne .l677_0
    xorl %eax, %eax
    movq %rdx, %rcx
    addq %rdx, %rcx
    setne %al
    shrq $16, %rcx
    shlq $47, %rax
    orq %rdi, %rcx
    movabsq $9223090561878065152, %rsi
    orq %rcx, %rsi
    orq %rax, %rsi
    shlq $49, %rdx
    movq %rdx, -40(%rsp)
    movq %rsi, -32(%rsp)
    movaps -40(%rsp), %xmm0
    retq
.l677_0:
    cmpl $1, %esi
    adcl $0, %esi
    testq %rdx, %rdx
    je .l677_1
    xorl %eax, %eax
    movl $32, %r8d
    movq %rdx, %r9
.l677_2:
    movl %r8d, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %r8d, %ecx
    testq %r10, %r10
    je .l677_3
    xorl %ecx, %ecx
.l677_3:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r8d, %ecx
    shrl %ecx
    cmpl $1, %r8d
    movl %ecx, %r8d
    ja .l677_2
    cmpq $1, %r9
    adcl $0, %eax
    subl %eax, %esi
    testl %eax, %eax
    je .l677_4
    cmpl $63, %eax
    jbe .l677_5
    xorl %edx, %edx
    jmp .l677_4
.l677_1:
    movq %rdi, -16(%rsp)
    movq $0, -24(%rsp)
    movaps -24(%rsp), %xmm0
    retq
.l677_5:
    movl %eax, %ecx
    shlq %cl, %rdx
.l677_4:
    xorl %ecx, %ecx
    jmp __lasm_quad_pack

__trunctfxf2:
    movabsq $-9223372036854775808, %rdx
    movabsq $9223090561878065152, %rax
    movaps %xmm0, -24(%rsp)
    movq -24(%rsp), %r8
    movq -16(%rsp), %rsi
    movq %rsi, %r9
    shrq $48, %r9
    movq %rsi, %rcx
    notq %rcx
    testq %rax, %rcx
    jne .l678_0
    leaq -1(%rdx), %r10
    andq %rsi, %r10
    cmpq %rax, %r10
    sete %cl
    testq %r8, %r8
    setne %dil
    cmpq %rax, %r10
    ja .l678_1
    andb %cl, %dil
    je .l678_2
.l678_1:
    shldq $15, %r8, %rsi
    movabsq $-4611686018427387904, %rdx
    orq %rsi, %rdx
    jmp .l678_2
.l678_0:
    movl %r9d, %edi
    andl $32768, %edi
    andl $32767, %r9d
    je .l678_3
    shldq $15, %r8, %rsi
    orq %rdx, %rsi
    shlq $15, %r8
    jmp .l678_4
.l678_3:
    movabsq $281474976710655, %rax
    andq %rax, %rsi
    movq %rsi, %rax
    orq %r8, %rax
    je .l678_5
    xorl %eax, %eax
    testq %rsi, %rsi
    je .l678_6
    movl $32, %r10d
    movq %rsi, %r9
.l678_7:
    movl %r10d, %ecx
    negb %cl
    movq %r9, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l678_8
    xorl %ecx, %ecx
.l678_8:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l678_7
    xorl %ecx, %ecx
    testq %r9, %r9
    sete %cl
    addl %ecx, %eax
    jne .l678_9
    movl $16, %r9d
    jmp .l678_4
.l678_5:
    movl $1, %eax
.l678_10:
    movq %rsi, %r10
    movl %eax, %ecx
    shrq %cl, %r10
    movq %r8, %r9
    shrdq %cl, %rsi, %r9
    negb %al
    movl %eax, %ecx
    shlq %cl, %r8
    xorl %eax, %eax
    testq %r8, %r8
    setne %al
    orq %r9, %rax
    xorl %r9d, %r9d
    movq %r10, %rsi
.l678_11:
    movq %rax, %r8
.l678_4:
    cmpq %rdx, %r8
    ja .l678_12
    jne .l678_13
    movl %esi, %eax
    andl $1, %eax
    je .l678_13
.l678_12:
    incq %rsi
    jne .l678_13
    incl %r9d
    movq %rdx, %rsi
    jmp .l678_14
.l678_13:
    testl %r9d, %r9d
    jne .l678_14
    movw $1, %ax
    testq %rsi, %rsi
    js .l678_15
    jmp .l678_14
.l678_6:
    movl $32, %r9d
    movq %r8, %r10
.l678_16:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l678_17
    xorl %ecx, %ecx
.l678_17:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $1, %r9d
    movl %ecx, %r9d
    ja .l678_16
    cmpq $1, %r10
    adcl $64, %eax
.l678_9:
    cmpl $64, %eax
    jl .l678_18
    movq %r8, %rsi
    movl %eax, %ecx
    shlq %cl, %rsi
    movl $16, %r9d
    subl %eax, %r9d
    xorl %r8d, %r8d
    jmp .l678_19
.l678_18:
    movl %eax, %ecx
    shldq %cl, %r8, %rsi
    shlq %cl, %r8
    leal -16(%rax), %r9d
    negl %r9d
    cmpl $16, %eax
    jl .l678_4
.l678_19:
    movl $1, %eax
    subl %r9d, %eax
    movl $128, %ecx
    cmpl %ecx, %eax
    cmovgel %ecx, %eax
    cmpl $127, %eax
    jbe .l678_20
    xorl %esi, %esi
    xorl %r9d, %r9d
.l678_14:
    movl $32767, %eax
    cmpl %eax, %r9d
    cmovaeq %rdx, %rsi
    cmovael %eax, %r9d
    movl %r9d, %eax
.l678_15:
    orl %edi, %eax
    movzwl %ax, %r9d
    movq %rsi, %rdx
.l678_2:
    movq %rdx, -40(%rsp)
    movw %r9w, -32(%rsp)
    fldt -40(%rsp)
    retq
.l678_20:
    cmpl $-63, %r9d
    jg .l678_10
    movl %eax, %ecx
    negb %cl
    movq %rsi, %r10
    shlq %cl, %r10
    xorl %ecx, %ecx
    cmpl $-63, %r9d
    cmoveq %rcx, %r10
    movl %eax, %ecx
    shrq %cl, %rsi
    xorl %eax, %eax
    orq %r8, %r10
    setne %al
    orq %rsi, %rax
    xorl %esi, %esi
    xorl %r9d, %r9d
    jmp .l678_11

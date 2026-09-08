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

__lasm_variable:
    movq environ(%rip), %rax
    testq %rax, %rax
    jne .l101_0
    movq $__lasm_no_variables, environ(%rip)
    movl $__lasm_no_variables, %eax
.l101_0:
    movq (%rax), %rcx
.l101_1:
    testq %rcx, %rcx
    je .l101_2
    xorl %edx, %edx
    testq %rsi, %rsi
    je .l101_3
.l101_4:
    movb (%rcx,%rdx), %r8b
    cmpb (%rdi,%rdx), %r8b
    jne .l101_3
    incq %rdx
    cmpq %rdx, %rsi
    jne .l101_4
    jmp .l101_5
.l101_3:
    cmpq %rsi, %rdx
    jne .l101_6
.l101_5:
    cmpb $61, (%rcx,%rsi)
    je .l101_2
.l101_6:
    movq 8(%rax), %rcx
    addq $8, %rax
    jmp .l101_1
.l101_2:
    retq

getenv:
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rdi, %rbx
    callq strlen
    movq %rax, %r14
    movq %rbx, %rdi
    movq %rax, %rsi
    callq __lasm_variable
    movq (%rax), %rcx
    testq %rcx, %rcx
    leaq 1(%rcx,%r14), %rax
    cmoveq %rcx, %rax
    testq %r14, %r14
    cmoveq %r14, %rax
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq

secure_getenv:
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rdi, %rbx
    callq strlen
    movq %rax, %r14
    movq %rbx, %rdi
    movq %rax, %rsi
    callq __lasm_variable
    movq (%rax), %rcx
    testq %rcx, %rcx
    leaq 1(%rcx,%r14), %rax
    cmoveq %rcx, %rax
    testq %r14, %r14
    cmoveq %r14, %rax
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq

putenv:
    pushq %r15
    pushq %r14
    pushq %rbx
    movq %rdi, %rbx
    xorl %esi, %esi
    testq %rdi, %rdi
    je .l104_0
.l104_1:
    movzbl (%rbx,%rsi), %eax
    testl %eax, %eax
    je .l104_0
    cmpl $61, %eax
    je .l104_0
    incq %rsi
    jmp .l104_1
.l104_0:
    movq %rbx, %rdi
    callq __lasm_variable
    movq %rax, %r14
    cmpq $0, (%rax)
    je .l104_2
    movq %rbx, (%r14)
    jmp .l104_3
.l104_2:
    movq environ(%rip), %rax
    subq %rax, %r14
    leaq 16(%r14), %rdi
    callq malloc
    testq %rax, %rax
    je .l104_4
    movq %rax, %r15
    movq environ(%rip), %rsi
    movq %rax, %rdi
    movq %r14, %rdx
    callq memcpy
    movq %rbx, (%r15,%r14)
    movq $0, 8(%r15,%r14)
    movq %r15, environ(%rip)
.l104_3:
    xorl %eax, %eax
.l104_5:
    popq %rbx
    popq %r14
    popq %r15
    retq
.l104_4:
    movl $12, __lasm_errno(%rip)
    movl $-1, %eax
    jmp .l104_5

setenv:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    testq %rdi, %rdi
    je .l105_0
    movl %edx, %ebp
    movq %rdi, %r14
    movl $1, %r13d
    xorl %r12d, %r12d
.l105_1:
    movzbl -1(%r14,%r13), %eax
    testl %eax, %eax
    je .l105_2
    cmpl $61, %eax
    je .l105_2
    decq %r12
    incq %r13
    jmp .l105_1
.l105_2:
    movq %rbx, %rdi
    callq strlen
    testq %r12, %r12
    je .l105_3
    cmpb $0, -1(%r14,%r13)
    jne .l105_3
    movq %rax, %r15
    movq %r12, %rsi
    negq %rsi
    testl %ebp, %ebp
    je .l105_4
.l105_5:
    movq %rsi, (%rsp)
    movq %r15, %rdi
    subq %r12, %rdi
    addq $2, %rdi
    callq malloc
    testq %rax, %rax
    je .l105_6
    movq %rax, %rbp
    incq %r15
    movq %rax, %rdi
    movq %r14, %rsi
    movq (%rsp), %rdx
    callq memcpy
    movb $61, -1(%rbp,%r13)
    movq %rbp, %rdi
    subq %r12, %rdi
    incq %rdi
    movq %rbx, %rsi
    movq %r15, %rdx
    callq memcpy
    movq %rbp, %rdi
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    jmp putenv
.l105_0:
    movq %rbx, %rdi
    callq strlen
.l105_3:
    movl $22, __lasm_errno(%rip)
.l105_7:
    movl $-1, %eax
.l105_8:
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l105_4:
    movq %r14, %rdi
    movq %rsi, %rbp
    callq __lasm_variable
    movq %rbp, %rsi
    movq %rax, %rcx
    xorl %eax, %eax
    cmpq $0, (%rcx)
    jne .l105_8
    jmp .l105_5
.l105_6:
    movl $12, __lasm_errno(%rip)
    jmp .l105_7

unsetenv:
    testq %rdi, %rdi
    je .l106_0
    xorl %esi, %esi
.l106_1:
    movzbl (%rdi,%rsi), %eax
    testl %eax, %eax
    je .l106_2
    cmpl $61, %eax
    je .l106_2
    incq %rsi
    jmp .l106_1
.l106_2:
    testq %rsi, %rsi
    je .l106_0
    cmpb $0, (%rdi,%rsi)
    je .l106_3
.l106_0:
    movl $22, __lasm_errno(%rip)
    movl $-1, %eax
    retq
.l106_3:
    pushq %rax
    callq __lasm_variable
    movq %rax, %rcx
    xorl %eax, %eax
    cmpq $0, (%rcx)
    je .l106_4
    addq $8, %rcx
.l106_5:
    movq (%rcx), %rdx
    movq %rdx, -8(%rcx)
    addq $8, %rcx
    testq %rdx, %rdx
    jne .l106_5
.l106_4:
    addq $8, %rsp
    retq

clearenv:
    movq $__lasm_no_variables, environ(%rip)
    xorl %eax, %eax
    retq

__lasm_no_variables:
    .zero 8
    .balign 4

environ:
    .quad __lasm_no_variables
    .balign 4

fwrite:
    pushq %r14
    pushq %rbx
    movq %rdx, %rbx
    movq %rsi, %r8
    imulq %rsi, %rbx
    testq %rbx, %rbx
    je .l110_0
    movq %rcx, %r10
    movq %rdi, %r14
    xorl %r9d, %r9d
.l110_1:
    leaq (%r14,%r9), %rsi
    movq %rbx, %rdx
    subq %r9, %rdx
    movl $1, %eax
    movq %r10, %rdi
    syscall
    testq %rax, %rax
    jle .l110_2
    addq %rax, %r9
    cmpq %rbx, %r9
    jb .l110_1
    jmp .l110_3
.l110_0:
    xorl %r9d, %r9d
    jmp .l110_3
.l110_2:
    cmpq $63, %r10
    ja .l110_3
    movl $1, %eax
    movl %r10d, %ecx
    shlq %cl, %rax
    orq %rax, __lasm_unwritten(%rip)
.l110_3:
    testq %r8, %r8
    je .l110_4
    movq %r9, %rax
    xorl %edx, %edx
    divq %r8
    jmp .l110_5
.l110_4:
    xorl %eax, %eax
.l110_5:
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
    ja .l111_0
    testq %rax, %rax
    jg .l111_0
    movl %r8d, %ecx
    shlq %cl, %rdx
    orq %rdx, __lasm_unwritten(%rip)
.l111_0:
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
    ja .l112_0
    testq %rax, %rax
    jg .l112_0
    movl %r8d, %ecx
    shlq %cl, %rdx
    orq %rdx, __lasm_unwritten(%rip)
.l112_0:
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
    jg .l113_0
    orb $2, __lasm_unwritten(%rip)
.l113_0:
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
    je .l114_0
.l114_1:
    leaq (%r14,%r9), %rsi
    movq %r8, %rdx
    subq %r9, %rdx
    movl $1, %eax
    movq %rbx, %rdi
    syscall
    testq %rax, %rax
    jle .l114_2
    addq %rax, %r9
    cmpq %r8, %r9
    jb .l114_1
    jmp .l114_0
.l114_2:
    cmpq $63, %rbx
    ja .l114_0
    movl $1, %eax
    movl %ebx, %ecx
    shlq %cl, %rax
    orq %rax, __lasm_unwritten(%rip)
.l114_0:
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
    je .l116_0
    movq %r14, %rdi
    movq %r8, %rsi
    movq %rbx, %rdx
    popq %rbx
    popq %r14
    popq %r15
    jmpq *%rax
.l116_0:
    addq %rbx, 24(%r14)
    movq 8(%r14), %rdi
    testq %rdi, %rdi
    je .l116_1
    movq 16(%r14), %rax
    cmpq %rbx, %rax
    cmovbq %rax, %rbx
    movq %r8, %rsi
    movq %rbx, %rdx
    callq memcpy
    addq %rbx, 8(%r14)
    subq %rbx, 16(%r14)
    jmp .l116_2
.l116_1:
    movq 32(%r14), %r9
    leaq (%r9,%rbx), %rax
    cmpq $257, %rax
    jb .l116_3
    testq %r9, %r9
    je .l116_4
    leaq 52(%r14), %r10
    movq (%r14), %rdi
    xorl %r15d, %r15d
.l116_5:
    leaq (%r10,%r15), %rsi
    movq %r9, %rdx
    subq %r15, %rdx
    movl $1, %eax
    syscall
    testq %rax, %rax
    jle .l116_6
    addq %rax, %r15
    cmpq %r9, %r15
    jb .l116_5
    jmp .l116_4
.l116_6:
    cmpq $63, %rdi
    ja .l116_4
    movl $1, %eax
    movl %edi, %ecx
    shlq %cl, %rax
    orq %rax, __lasm_unwritten(%rip)
.l116_4:
    movq $0, 32(%r14)
    xorl %r9d, %r9d
.l116_3:
    cmpq $257, %rbx
    jb .l116_7
    movq (%r14), %rdi
    xorl %r9d, %r9d
.l116_8:
    leaq (%r8,%r9), %rsi
    movq %rbx, %rdx
    subq %r9, %rdx
    movl $1, %eax
    syscall
    testq %rax, %rax
    jle .l116_9
    addq %rax, %r9
    cmpq %rbx, %r9
    jb .l116_8
    jmp .l116_2
.l116_7:
    leaq (%r14,%r9), %rdi
    addq $52, %rdi
    movq %r8, %rsi
    movq %rbx, %rdx
    callq memcpy
    addq %rbx, 32(%r14)
    jmp .l116_2
.l116_9:
    cmpq $63, %rdi
    ja .l116_2
    movl $1, %eax
    movl %edi, %ecx
    shlq %cl, %rax
    orq %rax, __lasm_unwritten(%rip)
.l116_2:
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
    jle .l117_0
    movq %rdx, %rbx
    movq %rdi, %r14
    incq %rbx
    leaq 15(%rsp), %r15
.l117_1:
    movl $1, %edx
    movq %r14, %rdi
    movq %r15, %rsi
    callq __lasm_put
    decq %rbx
    cmpq $1, %rbx
    ja .l117_1
.l117_0:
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
    movl $.l118_0, %esi
    movl $1, %edx
    movq %r14, %rdi
    callq __lasm_put
    movq 32(%r14), %r8
    testq %r8, %r8
    je .l118_1
    leaq 52(%rsp), %r9
    movq -52(%r9), %rdi
    xorl %r10d, %r10d
.l118_2:
    leaq (%r9,%r10), %rsi
    movq %r8, %rdx
    subq %r10, %rdx
    movl $1, %eax
    syscall
    testq %rax, %rax
    jle .l118_3
    addq %rax, %r10
    cmpq %r8, %r10
    jb .l118_2
    jmp .l118_1
.l118_3:
    cmpq $63, %rdi
    ja .l118_1
    movl $1, %eax
    movl %edi, %ecx
    shlq %cl, %rax
    orq %rax, __lasm_unwritten(%rip)
.l118_1:
    movl 24(%rsp), %eax
    addq $312, %rsp
    popq %rbx
    popq %r14
    retq
    .section .rodata
.l118_0:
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
    je .l119_0
    testq %r15, %r15
    jle .l119_0
    xorl %eax, %eax
.l119_1:
    movb (%rbx,%rax), %cl
    andb $-64, %cl
    xorl %edx, %edx
    cmpb $-128, %cl
    sete %dl
    addq %rdx, %r13
    incq %rax
    cmpq %rax, %r15
    jne .l119_1
.l119_0:
    testb $1, 4(%rsp)
    jne .l119_2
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
.l119_2:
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
    je .l120_0
    movl 16(%rdi), %ecx
    movl %ecx, %edi
    shrl $31, %edi
    testl %ecx, %ecx
    jns .l120_1
    movl %eax, %edx
    andl $1, %edx
    jne .l120_1
.l120_2:
    movl $1, %edx
.l120_3:
    movl -128(%rsp,%rdx,4), %edi
    shrdl $1, %edi, %eax
    movl %eax, -132(%rsp,%rdx,4)
    incq %rdx
    movl %edi, %eax
    cmpq $4, %rdx
    jne .l120_3
    shrl -116(%rsp)
    leal 1(%rcx), %r9d
    cmpl $-1, %ecx
    setl %dil
    jge .l120_4
    movl -128(%rsp), %eax
    movl %eax, %edx
    movl %r9d, %ecx
    andl $1, %edx
    je .l120_2
    jmp .l120_4
.l120_0:
    movb $48, (%rsi)
    movl $1, %r9d
    movl $1, %eax
    jmp .l120_5
.l120_1:
    movl %ecx, %r9d
.l120_4:
    xorl %r10d, %r10d
    movl $3, %r14d
    movabsq $19342813113834067, %rbx
    movabsq $18446744074, %r11
.l120_6:
    movl -128(%rsp,%r14,4), %r15d
    movl %r15d, %ecx
    shrl $16, %ecx
    testl %r10d, %r10d
    jle .l120_7
    movl %r10d, %r12d
    xorl %r13d, %r13d
.l120_8:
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
    jne .l120_8
.l120_7:
    testq %rcx, %rcx
    je .l120_9
    movq %rcx, %rax
    mulq %r11
    imull $1000000000, %edx, %eax
    subl %eax, %ecx
    movslq %r10d, %rax
    incl %r10d
    movl %ecx, -96(%rsp,%rax,4)
.l120_9:
    movzwl %r15w, %ecx
    testl %r10d, %r10d
    jle .l120_10
    movl %r10d, %r15d
    xorl %r12d, %r12d
.l120_11:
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
    jne .l120_11
.l120_10:
    testq %rcx, %rcx
    je .l120_12
    movq %rcx, %rax
    mulq %r11
    imull $1000000000, %edx, %eax
    subl %eax, %ecx
    movslq %r10d, %rax
    incl %r10d
    movl %ecx, -96(%rsp,%rax,4)
.l120_12:
    subq $1, %r14
    jae .l120_6
    testb %dil, %dil
    je .l120_13
    movl %r9d, %r14d
    negl %r14d
    cmpl $-12, %r9d
    jg .l120_14
    movabsq $999999999999999999, %r15
    movabsq $81129638414607, %r12
.l120_15:
    testl %r10d, %r10d
    jle .l120_16
    movl %r10d, %r13d
    xorl %ebp, %ebp
    xorl %edi, %edi
.l120_17:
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
    jne .l120_17
    cmpq $1000000000, %rcx
    jb .l120_16
    movq %rdi, %rax
    mulq %r11
    imull $1000000000, %edx, %eax
    subl %eax, %edi
    leal 1(%r10), %ebp
    movl %edi, -96(%rsp,%r13,4)
    cmpq %r15, %rcx
    jbe .l120_18
    shrq $18, %rcx
    movq %rcx, %rax
    mulq %r12
    shrl $24, %edx
    addl $2, %r10d
    movl %ebp, %eax
    movl %edx, -96(%rsp,%rax,4)
    jmp .l120_16
.l120_18:
    movl %ebp, %r10d
.l120_16:
    leal -12(%r14), %eax
    cmpl $23, %r14d
    movl %eax, %r14d
    jg .l120_15
    jmp .l120_19
.l120_13:
    cmpl $29, %r9d
    jl .l120_20
    movabsq $999999999999999999, %r14
    movabsq $81129638414607, %r15
.l120_21:
    testl %r10d, %r10d
    jle .l120_22
    movl %r10d, %r12d
    xorl %r13d, %r13d
    xorl %edi, %edi
.l120_23:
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
    jne .l120_23
    cmpq $1000000000, %rcx
    jb .l120_22
    movq %rdi, %rax
    mulq %r11
    imull $1000000000, %edx, %eax
    subl %eax, %edi
    leal 1(%r10), %ebp
    movl %edi, -96(%rsp,%r12,4)
    cmpq %r14, %rcx
    jbe .l120_24
    shrq $18, %rcx
    movq %rcx, %rax
    mulq %r15
    shrl $24, %edx
    addl $2, %r10d
    movl %ebp, %eax
    movl %edx, -96(%rsp,%rax,4)
    jmp .l120_22
.l120_24:
    movl %ebp, %r10d
.l120_22:
    leal -29(%r9), %eax
    cmpl $57, %r9d
    movl %eax, %r9d
    jg .l120_21
    jmp .l120_25
.l120_14:
    movl %r14d, %eax
.l120_19:
    testl %eax, %eax
    je .l120_26
    movl $1, %ecx
.l120_27:
    leal (%rcx,%rcx,4), %ecx
    decl %eax
    jne .l120_27
    movl %ecx, %r14d
    jmp .l120_28
.l120_20:
    movl %r9d, %eax
.l120_25:
    testl %r10d, %r10d
    jle .l120_29
    movl %eax, %ecx
    movl %r10d, %r14d
    xorl %r9d, %r9d
    xorl %edi, %edi
.l120_30:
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
    jne .l120_30
    xorl %r9d, %r9d
    cmpq $1000000000, %r15
    jb .l120_31
    movq %rdi, %rax
    mulq %r11
    imull $1000000000, %edx, %eax
    movl %edi, %ecx
    subl %eax, %ecx
    leal 1(%r10), %ebx
    movl %ecx, -96(%rsp,%r14,4)
    xorl %r9d, %r9d
    jmp .l120_32
.l120_26:
    movl $1, %r14d
.l120_28:
    testl %r10d, %r10d
    jle .l120_33
    movl %r10d, %ecx
    xorl %r12d, %r12d
    xorl %edi, %edi
.l120_34:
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
    jne .l120_34
    cmpq $1000000000, %r15
    jb .l120_31
    movq %rdi, %rax
    mulq %r11
    imull $1000000000, %edx, %eax
    movl %edi, %edx
    subl %eax, %edx
    leal 1(%r10), %ebx
    movl %edx, -96(%rsp,%rcx,4)
.l120_32:
    movabsq $999999999999999999, %rax
    cmpq %rax, %r15
    jbe .l120_35
    movq %rdi, %rax
    mulq %r11
    addl $2, %r10d
    movslq %ebx, %rax
    movl %edx, -96(%rsp,%rax,4)
.l120_31:
    movl %r10d, %ebx
.l120_35:
    movl %ebx, %ecx
    xorl %eax, %eax
    movl $3435973837, %edx
.l120_36:
    movq %rcx, %rdi
    decq %rcx
    movl -100(%rsp,%rdi,4), %r11d
    movl $9, %r10d
.l120_37:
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
    jne .l120_37
    testl %eax, %eax
    je .l120_38
    xorl %r10d, %r10d
    jmp .l120_39
.l120_38:
    xorl %r11d, %r11d
.l120_40:
    cmpb $48, -105(%rsp,%r11)
    jne .l120_41
    leaq 1(%r11), %r10
    cmpq $8, %r11
    movq %r10, %r11
    jb .l120_40
    jmp .l120_42
.l120_41:
    movq %r11, %r10
.l120_42:
    cmpl $8, %r10d
    ja .l120_43
.l120_39:
    movslq %eax, %r11
    addq %rsi, %r11
    leaq (%rsp,%r10), %rbx
    addq $-105, %rbx
    movl $9, %r14d
    subq %r10, %r14
    xorl %r10d, %r10d
.l120_44:
    movb (%rbx,%r10), %bpl
    movb %bpl, (%r11,%r10)
    incq %r10
    cmpq %r10, %r14
    jne .l120_44
    addl %r10d, %eax
.l120_43:
    cmpq $1, %rdi
    jg .l120_36
    jmp .l120_45
.l120_29:
    xorl %r9d, %r9d
.l120_33:
    xorl %eax, %eax
.l120_45:
    addl %eax, %r9d
.l120_5:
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
    subq $11784, %rsp
    movl %ecx, 8(%rsp)
    movl %edx, %r14d
    movl 20(%rsi), %ebx
    movl $.l121_0, %ecx
    testl %ebx, %ebx
    jne .l121_1
    movl $.l121_2, %ecx
    testb $2, 8(%rsp)
    jne .l121_1
    testb $4, 8(%rsp)
    movl $.l121_3, %eax
    movl $.l121_4, %ecx
    cmoveq %rax, %rcx
.l121_1:
    movl 24(%rsi), %eax
    testl %eax, %eax
    je .l121_5
    cmpl $1, %eax
    movl $.l121_6, %eax
    movl $.l121_7, %edx
    cmoveq %rax, %rdx
    movl $.l121_8, %eax
    movl $.l121_9, %r9d
    cmoveq %rax, %r9
    movl 8(%rsp), %esi
    testb $32, %sil
    cmovneq %rdx, %r9
    movq $3, (%rsp)
    movq %r8, %rdx
    xorl %r8d, %r8d
    callq __lasm_field
    jmp .l121_10
.l121_5:
    movq %rcx, 64(%rsp)
    movq %rdi, 16(%rsp)
    movq %r8, 32(%rsp)
    testq %r9, %r9
    movl $6, %r15d
    cmovnsq %r9, %r15
    leaq 80(%rsp), %r12
    leaq 12(%rsp), %rdx
    movq %rsi, %rdi
    movq %r12, %rsi
    callq __lasm_digits
    movl %eax, %r13d
    movb (%r12), %bpl
    callq __lasm_rounding
    testl %eax, %eax
    je .l121_11
    cmpl $3, %eax
    jne .l121_12
    movl $-1, %eax
    jmp .l121_11
.l121_12:
    cmpl $1, %eax
    sete %al
    testl %ebx, %ebx
    setne %cl
    xorb %al, %cl
    movzbl %cl, %eax
    negl %eax
    orl $1, %eax
.l121_11:
    movq %r15, %r12
    cmpl $103, %r14d
    jne .l121_13
    cmpq $1, %r12
    adcq $0, %r12
    movl %r13d, %edx
    cmpl %r12d, %r13d
    jle .l121_14
    testl %r12d, %r12d
    js .l121_15
    testl %eax, %eax
    je .l121_16
    movl %r12d, %edx
    jle .l121_14
    movl %r12d, %ecx
    addq %rsp, %rcx
    addq $80, %rcx
    leal 1(%r12), %edx
.l121_17:
    movb (%rcx), %sil
    cmpl %edx, %r13d
    jle .l121_18
    incq %rcx
    incl %edx
    cmpb $48, %sil
    je .l121_17
.l121_18:
    xorl %ecx, %ecx
    cmpb $48, %sil
    setne %cl
    testl %eax, %eax
    jne .l121_19
    jmp .l121_20
.l121_13:
    movl 12(%rsp), %r9d
    cmpl $101, %r14d
    je .l121_21
    cmpb $48, %bpl
    jne .l121_21
    xorl %eax, %eax
    movq %rax, 24(%rsp)
    jmp .l121_22
.l121_21:
    leaq 1(%r12), %rcx
    movslq %r9d, %rdx
    addq %r12, %rdx
    cmpl $101, %r14d
    cmoveq %rcx, %rdx
    movslq %r13d, %rsi
    cmpq %rsi, %rdx
    cmovgeq %rsi, %rdx
    cmpl %edx, %r13d
    jle .l121_23
    testl %edx, %edx
    js .l121_24
    testl %eax, %eax
    je .l121_25
    jle .l121_26
    movl %edx, %esi
    addq %rsp, %rsi
    addq $80, %rsi
    leal 1(%rdx), %edi
.l121_27:
    movb (%rsi), %r8b
    cmpl %edi, %r13d
    jle .l121_28
    incq %rsi
    incl %edi
    cmpb $48, %r8b
    je .l121_27
.l121_28:
    xorl %esi, %esi
    cmpb $48, %r8b
    setne %sil
    testl %eax, %eax
    jne .l121_29
    jmp .l121_30
.l121_23:
    movl %r13d, %edx
    jmp .l121_26
.l121_15:
    leal -1(%r12), %ecx
    xorl %esi, %esi
    xorl %edx, %edx
    testl %eax, %eax
    setg %dl
    cmovgl %ecx, %esi
    leal 48(%rdx), %eax
    movb %al, 80(%rsp)
    subl %esi, 12(%rsp)
    jmp .l121_14
.l121_16:
    movl %r12d, %eax
    xorl %ecx, %ecx
    cmpb $54, 80(%rsp,%rax)
    setge %cl
.l121_20:
    movl %r12d, %eax
    cmpb $53, 80(%rsp,%rax)
    jne .l121_19
    testl %r12d, %r12d
    je .l121_31
    movzbl 79(%rsp,%rax), %ecx
    andl $1, %ecx
    jmp .l121_32
.l121_24:
    leal -1(%rdx), %esi
    xorl %edi, %edi
    xorl %edx, %edx
    testl %eax, %eax
    cmovgl %esi, %edi
    setg %dl
    leal 48(%rdx), %eax
    movb %al, 80(%rsp)
    subl %edi, %r9d
    jmp .l121_26
.l121_25:
    movl %edx, %eax
    xorl %esi, %esi
    cmpb $54, 80(%rsp,%rax)
    setge %sil
.l121_30:
    movl %edx, %eax
    cmpb $53, 80(%rsp,%rax)
    jne .l121_29
    testl %edx, %edx
    je .l121_33
    movzbl 79(%rsp,%rax), %esi
    andl $1, %esi
    jmp .l121_34
.l121_31:
    xorl %ecx, %ecx
.l121_32:
    leal 1(%r12), %eax
    cmpl %r13d, %eax
    jge .l121_19
    testl %ecx, %ecx
    jne .l121_19
    movl %eax, %eax
    addq %rsp, %rax
    addq $80, %rax
    leal 2(%r12), %ecx
.l121_35:
    movb (%rax), %dl
    cmpl %ecx, %r13d
    jle .l121_36
    incq %rax
    incl %ecx
    cmpb $48, %dl
    je .l121_35
.l121_36:
    xorl %ecx, %ecx
    cmpb $48, %dl
    setne %cl
.l121_19:
    movl %r12d, %edx
    testl %ecx, %ecx
    je .l121_14
    testl %r12d, %r12d
    je .l121_37
    movl %r12d, %eax
    decq %rax
.l121_38:
    movb 80(%rsp,%rax), %cl
    cmpb $57, %cl
    jne .l121_39
    movb $48, 80(%rsp,%rax)
    movq %rax, %rcx
    decq %rcx
    testl %eax, %eax
    movq %rcx, %rax
    jne .l121_38
    movb $49, 80(%rsp)
    testl %r12d, %r12d
    je .l121_40
    cmpl $2, %r12d
    movl $1, %eax
    cmovgel %r12d, %eax
    xorl %ecx, %ecx
.l121_41:
    movb $48, 81(%rsp,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l121_41
    jmp .l121_40
.l121_37:
    movb $49, 80(%rsp)
.l121_40:
    incl 12(%rsp)
    leal 1(%r12), %edx
    jmp .l121_14
.l121_39:
    incb %cl
    movb %cl, 80(%rsp,%rax)
    movl %r12d, %edx
.l121_14:
    movslq %edx, %r13
    cmpq %r13, %r12
    cmovll %r12d, %r13d
    testb $8, 8(%rsp)
    jne .l121_42
    cmpl $2, %r13d
    jl .l121_42
    movl %r13d, %r13d
.l121_43:
    cmpb $48, 79(%rsp,%r13)
    jne .l121_42
    decq %r13
    leaq 1(%r13), %rax
    cmpq $2, %rax
    ja .l121_43
    movl $1, %r13d
.l121_42:
    testb $8, 8(%rsp)
    movslq %r13d, %rax
    cmovneq %r12, %rax
    movslq 12(%rsp), %r9
    cmpq $-3, %r9
    jl .l121_44
    cmpq %r9, %r12
    jge .l121_45
.l121_44:
    decq %rax
    movq %rax, %r12
    jmp .l121_46
.l121_45:
    xorl %edx, %edx
    subq %r9, %rax
    movl $0, %ecx
    movq %rcx, 24(%rsp)
    cmovleq %rdx, %rax
    movq %rax, %r12
    jmp .l121_22
.l121_33:
    xorl %esi, %esi
.l121_34:
    leal 1(%rdx), %eax
    cmpl %r13d, %eax
    jge .l121_29
    testl %esi, %esi
    jne .l121_29
    movl %eax, %eax
    addq %rsp, %rax
    addq $80, %rax
    leal 2(%rdx), %esi
.l121_47:
    movb (%rax), %dil
    cmpl %esi, %r13d
    jle .l121_48
    incq %rax
    incl %esi
    cmpb $48, %dil
    je .l121_47
.l121_48:
    xorl %esi, %esi
    cmpb $48, %dil
    setne %sil
.l121_29:
    testl %esi, %esi
    je .l121_26
    testl %edx, %edx
    je .l121_49
    movl %edx, %eax
    decq %rax
.l121_50:
    movb 80(%rsp,%rax), %sil
    cmpb $57, %sil
    jne .l121_51
    movb $48, 80(%rsp,%rax)
    movq %rax, %rsi
    decq %rsi
    testl %eax, %eax
    movq %rsi, %rax
    jne .l121_50
    movb $49, 80(%rsp)
    testl %edx, %edx
    je .l121_52
    cmpl $2, %edx
    movl $1, %eax
    cmovgel %edx, %eax
    xorl %esi, %esi
.l121_53:
    movb $48, 81(%rsp,%rsi)
    incq %rsi
    cmpq %rsi, %rax
    jne .l121_53
    jmp .l121_52
.l121_49:
    movb $49, 80(%rsp)
.l121_52:
    incl %r9d
    incl %edx
    jmp .l121_26
.l121_51:
    incb %sil
    movb %sil, 80(%rsp,%rax)
.l121_26:
    cmpl $101, %r14d
    jne .l121_54
    movslq %edx, %r13
    cmpq %r13, %rcx
    cmovll %ecx, %r13d
.l121_46:
    decl %r9d
    xorl %eax, %eax
    cmpb $48, %bpl
    cmovel %eax, %r9d
    movl %r9d, %ecx
    negl %ecx
    cmovsl %r9d, %ecx
    movl 8(%rsp), %edx
    andb $32, %dl
    xorb $101, %dl
    movb %dl, 42(%rsp)
    shrl $31, %r9d
    addb %r9b, %r9b
    addb $43, %r9b
    movb %r9b, 43(%rsp)
    movl $3435973837, %edx
.l121_55:
    movl %ecx, %esi
    movq %rax, %rdi
    movl %ecx, %ecx
    imulq %rdx, %rcx
    shrq $35, %rcx
    leal (%rcx,%rcx), %eax
    leal (%rax,%rax,4), %eax
    movl %esi, %r8d
    subl %eax, %r8d
    orb $48, %r8b
    movb %r8b, 50(%rsp,%rdi)
    leaq 1(%rdi), %rax
    testq %rdi, %rdi
    je .l121_55
    addl $-10, %esi
    cmpl $-19, %esi
    jb .l121_55
    movl $2, %ecx
.l121_56:
    movb 49(%rsp,%rax), %dl
    movb %dl, 42(%rsp,%rcx)
    incq %rcx
    decq %rax
    jne .l121_56
    movl %ecx, %eax
    movq %rax, 24(%rsp)
    movl $1, %r9d
.l121_22:
    testq %r12, %r12
    setne %al
    movl 8(%rsp), %r15d
    movl %r15d, %r14d
    andl $8, %r14d
    shrl $3, %r14d
    orb %al, %r14b
    cmpl $2, %r9d
    movl $1, %ebp
    movq %r9, 56(%rsp)
    cmovgel %r9d, %ebp
    movq 64(%rsp), %rbx
    movq %rbx, %rdi
    callq strlen
    movq %r12, %rcx
    movq %rax, %r12
    movzbl %r14b, %eax
    movq %rcx, 72(%rsp)
    movq 24(%rsp), %rdx
    addq %rdx, %rcx
    addq %rcx, %r12
    addq %rax, %r12
    addq %rbp, %r12
    movl %r15d, %ebp
    andl $17, %ebp
    jne .l121_57
    movq 32(%rsp), %rdx
    subq %r12, %rdx
    movq 16(%rsp), %rdi
    movl $32, %esi
    callq __lasm_repeat
.l121_57:
    movq %rbx, %rdi
    callq strlen
    movq 16(%rsp), %rdi
    movq %rbx, %rsi
    movq %rax, %rdx
    callq __lasm_put
    cmpl $16, %ebp
    jne .l121_58
    movq 32(%rsp), %rdx
    subq %r12, %rdx
    movq 16(%rsp), %rdi
    movl $48, %esi
    callq __lasm_repeat
.l121_58:
    movq 56(%rsp), %rbx
    testl %ebx, %ebx
    jle .l121_59
    cmpl %ebx, %r13d
    movl %ebx, %eax
    cmovll %r13d, %eax
    movslq %eax, %r15
    leaq 80(%rsp), %rsi
    movq 16(%rsp), %rbp
    movq %rbp, %rdi
    movq %r15, %rdx
    callq __lasm_put
    movl %ebx, %edx
    subq %r15, %rdx
    movq %rbp, %rdi
    movl $48, %esi
    callq __lasm_repeat
    jmp .l121_60
.l121_59:
    movl $.l121_61, %esi
    movl $1, %edx
    movq 16(%rsp), %rbp
    movq %rbp, %rdi
    callq __lasm_put
.l121_60:
    testb %r14b, %r14b
    je .l121_62
    movl $.l121_63, %esi
    movl $1, %edx
    movq %rbp, %rdi
    callq __lasm_put
.l121_62:
    movl %ebx, %eax
    negl %eax
    movl %ebx, %ecx
    sarl $31, %ecx
    andl %eax, %ecx
    movslq %ecx, %rbp
    movq 72(%rsp), %r15
    cmpq %rbp, %r15
    cmovlq %r15, %rbp
    movq 16(%rsp), %rdi
    movl $48, %esi
    movq %rbp, %rdx
    callq __lasm_repeat
    xorl %r14d, %r14d
    testl %ebx, %ebx
    cmovlel %r14d, %ebx
    movslq %r13d, %rax
    subq %rbx, %rax
    cmpl %ebx, %r13d
    cmovgq %rax, %r14
    subq %rbp, %r15
    movq 16(%rsp), %r13
    cmpq %r15, %r14
    cmovgeq %r15, %r14
    leaq (%rsp,%rbx), %rsi
    addq $80, %rsi
    movq %r13, %rdi
    movq %r14, %rdx
    callq __lasm_put
    subq %r14, %r15
    movq %r13, %rdi
    movl $48, %esi
    movq %r15, %rdx
    callq __lasm_repeat
    leaq 42(%rsp), %rsi
    movq %r13, %rdi
    movq 24(%rsp), %rdx
    callq __lasm_put
    testb $1, 8(%rsp)
    je .l121_10
    movq 32(%rsp), %rdx
    subq %r12, %rdx
    movq %r13, %rdi
    movl $32, %esi
    callq __lasm_repeat
.l121_10:
    addq $11784, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l121_54:
    xorl %eax, %eax
    movq %rax, 24(%rsp)
    movl %edx, %r13d
    jmp .l121_22
    .section .rodata
.l121_0:
    .asciz "-"
.l121_2:
    .asciz "+"
.l121_3:
    .zero 1
.l121_4:
    .asciz " "
.l121_6:
    .asciz "INF"
.l121_7:
    .asciz "NAN"
.l121_8:
    .asciz "inf"
.l121_9:
    .asciz "nan"
.l121_61:
    .asciz "0"
.l121_63:
    .asciz "."
    .balign 4

__lasm_hexfloat:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $152, %rsp
    movq %rsi, %r12
    movl %edx, %r9d
    andl $32, %r9d
    movl $.l122_0, %eax
    movl $.l122_1, %r13d
    cmoveq %rax, %r13
    movl $0, 16(%rsp)
    movl 20(%rsi), %r11d
    movl %edx, %eax
    andl $6, %eax
    orl %r11d, %eax
    je .l122_2
    testb $2, %dl
    movl $32, %eax
    movl $43, %esi
    cmovel %eax, %esi
    testl %r11d, %r11d
    movl $45, %eax
    cmovel %esi, %eax
    movb %al, 16(%rsp)
    movl $1, %eax
    jmp .l122_3
.l122_2:
    xorl %eax, %eax
.l122_3:
    movl %edx, 28(%rsp)
    movl %eax, %eax
    leaq 16(%rsp), %rsi
    movb $48, (%rax,%rsi)
    movl %r9d, %edx
    xorb $120, %dl
    movb %dl, 1(%rax,%rsi)
    movl 8(%r12), %eax
    testl %eax, %eax
    movq %rcx, 56(%rsp)
    movq %rdi, 64(%rsp)
    jne .l122_4
    cmpl $-16445, 16(%r12)
    jl .l122_4
    cmpl $0, 4(%r12)
    js .l122_5
.l122_4:
    orl 12(%r12), %eax
    movl $52, %eax
    movl $112, %ebp
    cmovel %eax, %ebp
.l122_6:
    movl %ebp, %eax
    shrl $5, %eax
    movl (%r12,%rax,4), %ebx
    movl %ebp, %ecx
    andb $28, %cl
    shrl %cl, %ebx
    movl %ebx, %r10d
    andl $15, %r10d
    xorl %eax, %eax
    xorl %r14d, %r14d
.l122_7:
    xorl %ecx, %ecx
    cmpl $0, (%r12,%rax,4)
    setne %cl
    orl %ecx, %r14d
    incq %rax
    cmpq $4, %rax
    jne .l122_7
    movl %ebp, %r15d
    shrl $2, %r15d
    leal -4(%rbp), %eax
    xorl %edx, %edx
.l122_8:
    leal 31(%rax), %ecx
    testl %eax, %eax
    cmovnsl %eax, %ecx
    sarl $5, %ecx
    movslq %ecx, %rcx
    movl (%r12,%rcx,4), %esi
    movl %eax, %ecx
    andb $28, %cl
    shrl %cl, %esi
    andb $15, %sil
    movb %sil, 80(%rsp,%rdx)
    leaq 1(%rdx), %rcx
    addl $-4, %eax
    movq %rcx, %rdx
    cmpq %rcx, %r15
    jne .l122_8
    testq %r8, %r8
    js .l122_9
    cmpq %r8, %r15
    jbe .l122_10
    movl %r11d, 44(%rsp)
    movl %r10d, 20(%rsp)
    movl %r9d, 24(%rsp)
    movq %r8, 32(%rsp)
    movb 80(%rsp,%r8), %al
    movb %al, 15(%rsp)
    callq __lasm_rounding
    testl %eax, %eax
    je .l122_11
    cmpl $3, %eax
    jne .l122_12
    movl $-1, %eax
    jmp .l122_11
.l122_9:
    movq %r15, %rax
.l122_13:
    subq $1, %rax
    jb .l122_14
    cmpb $0, 79(%rsp,%r15)
    movq %rax, %r15
    je .l122_13
    incl %eax
    movl %eax, %r15d
    jmp .l122_10
.l122_14:
    xorl %r15d, %r15d
    jmp .l122_10
.l122_12:
    cmpl $1, %eax
    sete %al
    cmpl $0, 44(%rsp)
    setne %cl
    xorb %al, %cl
    movzbl %cl, %eax
    negl %eax
    orl $1, %eax
.l122_11:
    movq 32(%rsp), %r8
    movl 24(%rsp), %r9d
    movl 20(%rsp), %r10d
    movb 15(%rsp), %r11b
    testl %r8d, %r8d
    je .l122_15
    leal -1(%r8), %ecx
    movzbl 80(%rsp,%rcx), %ebx
.l122_15:
    andl $1, %ebx
    leal 1(%r8), %edx
    xorl %ecx, %ecx
    cmpl %r15d, %edx
    jge .l122_16
    movl %edx, %esi
    addq %rsp, %rsi
    addq $80, %rsi
.l122_17:
    movzbl (%rsi), %edi
    orl %edi, %ecx
    incq %rsi
    incl %edx
    cmpl %edx, %r15d
    jg .l122_17
    testl %ecx, %ecx
    setne %cl
.l122_16:
    testl %eax, %eax
    je .l122_18
    testb %r11b, %r11b
    setne %dl
    testl %eax, %eax
    jle .l122_19
    orb %cl, %dl
    jne .l122_20
    jmp .l122_19
.l122_18:
    cmpb $8, %r11b
    ja .l122_20
    testl %ebx, %ebx
    setne %al
    cmpb $8, %r11b
    jne .l122_19
    orb %al, %cl
    je .l122_19
.l122_20:
    testl %r8d, %r8d
    je .l122_21
    movl %r8d, %eax
.l122_22:
    movb 79(%rsp,%rax), %cl
    cmpb $15, %cl
    jne .l122_23
    movb $0, 79(%rsp,%rax)
    decq %rax
    jne .l122_22
.l122_21:
    incl %r10d
    jmp .l122_19
.l122_5:
    movl $60, %ebp
    jmp .l122_6
.l122_23:
    incb %cl
    movb %cl, 79(%rsp,%rax)
.l122_19:
    movl %r8d, %r15d
.l122_10:
    testl %r14d, %r14d
    je .l122_24
    addl 16(%r12), %ebp
    jmp .l122_25
.l122_24:
    xorl %ebp, %ebp
.l122_25:
    movq 56(%rsp), %r14
    leal 4(%rbp), %eax
    movl %r10d, %ecx
    andl $15, %ecx
    cmpl $16, %r10d
    cmovnel %ebp, %eax
    movl $1, %ebx
    cmovel %ebx, %ecx
    movb (%r13,%rcx), %cl
    movb %cl, 112(%rsp)
    testq %r8, %r8
    movl 28(%rsp), %ebp
    jg .l122_26
    movl %ebp, %ecx
    andl $8, %ecx
    orl %r15d, %ecx
    je .l122_27
.l122_26:
    movb $46, 113(%rsp)
    movl $2, %ebx
.l122_27:
    testl %r15d, %r15d
    jle .l122_28
    movl %ebx, %ebx
    movl %r15d, %edx
    leaq (%rsp,%rbx), %rsi
    addq $112, %rsi
    xorl %ecx, %ecx
.l122_29:
    movzbl 80(%rsp,%rcx), %edi
    movb (%r13,%rdi), %dil
    movb %dil, (%rsi,%rcx)
    incq %rcx
    cmpq %rcx, %rdx
    jne .l122_29
    addl %ecx, %ebx
.l122_28:
    movl %eax, %ecx
    negl %ecx
    cmovsl %eax, %ecx
    xorb $112, %r9b
    movb %r9b, 48(%rsp)
    shrl $31, %eax
    addb %al, %al
    addb $43, %al
    movb %al, 49(%rsp)
    xorl %eax, %eax
    movl $3435973837, %edx
.l122_30:
    movl %ecx, %esi
    imulq %rdx, %rsi
    shrq $35, %rsi
    leal (%rsi,%rsi), %edi
    leal (%rdi,%rdi,4), %edi
    movl %ecx, %r9d
    subl %edi, %r9d
    orb $48, %r9b
    movb %r9b, 74(%rsp,%rax)
    incq %rax
    cmpl $9, %ecx
    movl %esi, %ecx
    ja .l122_30
    leal 2(%rax), %r12d
    cltq
    addq %rsp, %rax
    addq $73, %rax
    movl $2, %ecx
.l122_31:
    movb (%rax), %dl
    movb %dl, 48(%rsp,%rcx)
    incq %rcx
    decq %rax
    cmpq %rcx, %r12
    jne .l122_31
    movslq %r15d, %rax
    xorl %r13d, %r13d
    subq %rax, %r8
    cmovgq %r8, %r13
    leaq 16(%rsp), %rdi
    callq strlen
    movl %ebx, %r15d
    movq %r12, %rcx
    addq %r15, %rcx
    addq %rax, %rcx
    addq %r13, %rcx
    subq %rcx, %r14
    andl $17, %ebp
    jne .l122_32
    movq 64(%rsp), %rdi
    movl $32, %esi
    movq %r14, %rdx
    callq __lasm_repeat
.l122_32:
    leaq 16(%rsp), %rbx
    movq %rbx, %rdi
    callq strlen
    movq 64(%rsp), %rdi
    movq %rbx, %rsi
    movq %rdi, %rbx
    movq %rax, %rdx
    callq __lasm_put
    cmpl $16, %ebp
    jne .l122_33
    movq %rbx, %rdi
    movl $48, %esi
    movq %r14, %rdx
    callq __lasm_repeat
.l122_33:
    leaq 112(%rsp), %rsi
    movq %rbx, %rdi
    movq %r15, %rdx
    callq __lasm_put
    movq %rbx, %rdi
    movl $48, %esi
    movq %r13, %rdx
    callq __lasm_repeat
    leaq 48(%rsp), %rsi
    movq %rbx, %rdi
    movq %r12, %rdx
    callq __lasm_put
    testb $1, 28(%rsp)
    je .l122_34
    movq %rbx, %rdi
    movl $32, %esi
    movq %r14, %rdx
    callq __lasm_repeat
.l122_34:
    addq $152, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
.l122_0:
    .asciz "0123456789abcdef"
.l122_1:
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
    je .l123_0
    movq %rcx, %r13
    xorl %ebp, %ebp
    xorl %ebx, %ebx
.l123_1:
    movl (%r15,%rbp,4), %esi
    testl %esi, %esi
    je .l123_2
    leaq 12(%rsp), %rdi
    xorl %edx, %edx
    callq wcrtomb
    testq %rax, %rax
    js .l123_3
    movq %rax, %r12
    cmpq $0, 40(%r14)
    movl $1, %eax
    cmovneq %rax, %r12
    addq %rbx, %r12
    testq %r13, %r13
    js .l123_4
    cmpq %r13, %r12
    jg .l123_2
.l123_4:
    incq %rbp
    movq %r12, %rbx
    testq %r13, %r13
    js .l123_1
    movq %r12, %rbx
    cmpq %r13, %r12
    jl .l123_1
    jmp .l123_5
.l123_0:
    xorl %r12d, %r12d
    xorl %ebp, %ebp
    jmp .l123_5
.l123_2:
    movq %rbx, %r12
.l123_5:
    testb $1, 8(%rsp)
    jne .l123_6
    movq 16(%rsp), %rdx
    subq %r12, %rdx
    movq %r14, %rdi
    movl $32, %esi
    callq __lasm_repeat
.l123_6:
    testq %rbp, %rbp
    je .l123_7
    xorl %r13d, %r13d
    leaq 12(%rsp), %rbx
.l123_8:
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
    jne .l123_8
.l123_7:
    testb $1, 8(%rsp)
    je .l123_9
    movq 16(%rsp), %rdx
    subq %r12, %rdx
    movq %r14, %rdi
    movl $32, %esi
    callq __lasm_repeat
    jmp .l123_9
.l123_3:
    movl $1, 48(%r14)
.l123_9:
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
.l124_0:
    leaq 2(%r12), %r15
    movl $1, %r13d
    subq %r12, %r13
    movq %r12, %r14
.l124_1:
    movzbl (%r14), %eax
    testl %eax, %eax
    je .l124_2
    cmpl $37, %eax
    je .l124_2
    incq %r14
    incq %r15
    decq %r13
    jmp .l124_1
.l124_2:
    movq %r14, %rdx
    subq %r12, %rdx
    movq 24(%rsp), %rdi
    movq %r12, %rsi
    callq __lasm_put
    cmpb $0, (%r14)
    je .l124_3
    xorl %ebp, %ebp
    movq 136(%rsp), %r10
.l124_4:
    movb -1(%r15), %al
    movzbl %al, %ecx
    cmpl $42, %ecx
    jle .l124_5
    cmpl $48, %ecx
    je .l124_6
    movl $1, %edx
    cmpl $45, %ecx
    je .l124_7
    cmpl $43, %ecx
    jne .l124_8
    movl $2, %edx
    jmp .l124_7
.l124_5:
    cmpl $32, %ecx
    je .l124_9
    cmpl $35, %ecx
    jne .l124_10
    movl $8, %edx
    jmp .l124_7
.l124_9:
    movl $4, %edx
    jmp .l124_7
.l124_6:
    movl $16, %edx
.l124_7:
    orl %edx, %ebp
    incq %r15
    jmp .l124_4
.l124_10:
    cmpl $42, %ecx
    jne .l124_8
    movl (%r10), %ecx
    cmpq $40, %rcx
    ja .l124_11
    movq %rcx, %rax
    addq 16(%r10), %rax
    addl $8, %ecx
    movl %ecx, (%r10)
    jmp .l124_12
.l124_8:
    decq %r15
    xorl %edx, %edx
    jmp .l124_13
.l124_11:
    movq 8(%r10), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%r10)
.l124_12:
    movl (%rax), %eax
    movl %eax, %edx
    negl %edx
    cmovsl %eax, %edx
    shrl $31, %eax
    orl %eax, %ebp
    movb (%r15), %al
.l124_13:
    movsbl %al, %ecx
    addl $-48, %ecx
    cmpl $9, %ecx
    ja .l124_14
.l124_15:
    leaq (%rdx,%rdx,4), %rcx
    movsbq %al, %rax
    leaq (%rax,%rcx,2), %rdx
    addq $-48, %rdx
    movsbl 1(%r15), %eax
    incq %r15
    movl %eax, %ecx
    addl $-48, %ecx
    cmpl $10, %ecx
    jb .l124_15
.l124_14:
    movq $-1, %r9
    cmpb $46, %al
    movq %rdx, 32(%rsp)
    jne .l124_16
    movb 1(%r15), %al
    cmpb $42, %al
    jne .l124_17
    movl (%r10), %ecx
    cmpq $40, %rcx
    ja .l124_18
    movq %rcx, %rax
    addq 16(%r10), %rax
    addl $8, %ecx
    movl %ecx, (%r10)
    jmp .l124_19
.l124_17:
    incq %r15
    xorl %r9d, %r9d
    jmp .l124_20
.l124_18:
    movq 8(%r10), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%r10)
.l124_19:
    movslq (%rax), %r9
    movb 2(%r15), %al
    addq $2, %r15
.l124_20:
    movsbl %al, %ecx
    addl $-48, %ecx
    cmpl $9, %ecx
    ja .l124_16
.l124_21:
    leaq (%r9,%r9,4), %rcx
    movsbq %al, %rax
    leaq (%rax,%rcx,2), %r9
    addq $-48, %r9
    movsbl 1(%r15), %eax
    incq %r15
    movl %eax, %ecx
    addl $-48, %ecx
    cmpl $10, %ecx
    jb .l124_21
.l124_16:
    leaq 1(%r15), %r12
    addq %r15, %r13
    xorl %edi, %edi
    movl $4, %ecx
.l124_22:
    movzbl %al, %esi
    leal -76(%rsi), %r8d
    cmpl $46, %r8d
    ja .l124_23
    movl $8, %edx
    btq %r8, %rbx
    jae .l124_24
.l124_25:
    xorl %ecx, %ecx
    cmpb $108, %al
    sete %cl
    orl %ecx, %edi
    movb (%r12), %al
    incq %r12
    incq %r13
    movl %edx, %ecx
    jmp .l124_22
.l124_24:
    testq %r8, %r8
    je .l124_26
    cmpq $28, %r8
    jne .l124_23
    movl %ecx, %edx
    shrl $31, %edx
    addl %ecx, %edx
    sarl %edx
    jmp .l124_25
.l124_26:
    movl $16, %edx
    jmp .l124_25
.l124_23:
    movb $0, 22(%rsp)
    movw $0, 20(%rsp)
    addl $-65, %esi
    cmpl $6, %esi
    ja .l124_27
    movl $113, %edx
    btl %esi, %edx
    jae .l124_27
    orl $32, %ebp
    addb $32, %al
.l124_27:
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
    jg .l124_28
    cmpl $98, %r8d
    jle .l124_29
    leal -101(%r8), %eax
    cmpl $3, %eax
    jb .l124_30
    cmpl $99, %r8d
    je .l124_31
    cmpl $100, %r8d
    je .l124_32
    jmp .l124_33
.l124_28:
    leal -105(%r8), %eax
    cmpl $15, %eax
    ja .l124_33
    movl $37057, %r11d
    btl %eax, %r11d
    jae .l124_34
.l124_32:
    cmpb $112, %sil
    jne .l124_35
    movl (%r10), %edi
    cmpq $40, %rdi
    ja .l124_36
    movq %rdi, %rax
    addq 16(%r10), %rax
    addl $8, %edi
    movl %edi, (%r10)
    jmp .l124_37
.l124_29:
    cmpl $96, %r8d
    jg .l124_38
    cmpl $37, %r8d
    je .l124_39
    cmpl $88, %r8d
    je .l124_32
    testl %r8d, %r8d
    jne .l124_33
    jmp .l124_3
.l124_35:
    movl (%r10), %eax
    cmpl $8, %ecx
    movl $3435973837, %r11d
    movabsq $-3689348814741910323, %r14
    jl .l124_40
    cmpl $40, %eax
    ja .l124_41
    movq %rax, %rdi
    addq 16(%r10), %rdi
    addl $8, %eax
    movl %eax, (%r10)
    jmp .l124_42
.l124_34:
    cmpl $5, %eax
    je .l124_43
    cmpl $10, %eax
    jne .l124_33
    movl (%r10), %ecx
    cmpq $40, %rcx
    ja .l124_44
    movq %rcx, %rax
    addq 16(%r10), %rax
    addl $8, %ecx
    movl %ecx, (%r10)
    jmp .l124_45
.l124_38:
    cmpl $97, %r8d
    je .l124_30
    cmpl $98, %r8d
    je .l124_32
.l124_33:
    movq 24(%rsp), %rdi
    movq %r14, %rsi
    movq %r13, %rdx
    callq __lasm_put
    jmp .l124_0
.l124_30:
    cmpl $16, %ecx
    jne .l124_46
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
    jne .l124_47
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
.l124_47:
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
.l124_48:
    movl 112(%rsp,%rax,4), %ecx
    movl %ecx, 48(%rsp,%rax,4)
    incq %rax
    cmpq $4, %rax
    jne .l124_48
    movl 72(%rsp), %ecx
    jmp .l124_49
.l124_36:
    movq 8(%r10), %rax
    leaq 8(%rax), %rdi
    movq %rdi, 8(%r10)
.l124_37:
    movq (%rax), %rax
    testq %rax, %rax
    je .l124_50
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
    jmp .l124_51
.l124_40:
    cmpl $40, %eax
    ja .l124_52
    movq %rax, %rdi
    addq 16(%r10), %rdi
    addl $8, %eax
    movl %eax, (%r10)
    jmp .l124_53
.l124_46:
    movl 4(%r10), %ecx
    cmpq $160, %rcx
    ja .l124_54
    movq %rcx, %rax
    addq 16(%r10), %rax
    addl $16, %ecx
    movl %ecx, 4(%r10)
    jmp .l124_55
.l124_50:
    movq $5, (%rsp)
    movl $.l124_56, %ecx
    movl $.l124_57, %r9d
    movq 24(%rsp), %rdi
    movl %ebp, %esi
    movq 32(%rsp), %rdx
    xorl %r8d, %r8d
    callq __lasm_field
    jmp .l124_0
.l124_41:
    movq 8(%r10), %rdi
    leaq 8(%rdi), %rax
    movq %rax, 8(%r10)
.l124_42:
    movq (%rdi), %rax
    jmp .l124_58
.l124_52:
    movq 8(%r10), %rdi
    leaq 8(%rdi), %rax
    movq %rax, 8(%r10)
.l124_53:
    movl (%rdi), %eax
.l124_58:
    cmpb $105, %sil
    je .l124_59
    cmpl $100, %r8d
    jne .l124_60
.l124_59:
    cmpl $7, %ecx
    jg .l124_61
    cmpl $4, %ecx
    je .l124_62
    cmpl $2, %ecx
    movswl %ax, %ecx
    movsbl %al, %eax
    cmovel %ecx, %eax
.l124_62:
    cltq
.l124_61:
    movq %rax, %rdi
    negq %rdi
    cmovsq %rax, %rdi
    testq %rax, %rax
    js .l124_63
    movl %ebp, %ecx
    andl $6, %ecx
    je .l124_51
.l124_63:
    testb $2, %bpl
    movl $43, %ecx
    movl $32, %r8d
    cmovel %r8d, %ecx
    testq %rax, %rax
    movl $45, %eax
    cmovsl %eax, %ecx
    movb %cl, 20(%rsp)
    jmp .l124_51
.l124_60:
    cmpl $2, %ecx
    movl $255, %edi
    movl $65535, %r10d
    cmoveq %r10, %rdi
    cmpl $4, %ecx
    movq $-1, %rcx
    cmovgeq %rcx, %rdi
    andq %rdi, %rax
    cmpb $98, %sil
    je .l124_64
    cmpl $111, %r8d
    jne .l124_65
    movl $3, %ecx
    movb $1, %r10b
    jmp .l124_66
.l124_31:
    testl %edi, %edi
    je .l124_67
    movl (%r10), %ecx
    cmpq $40, %rcx
    movq 32(%rsp), %rdx
    ja .l124_68
    movq %rcx, %rax
    addq 16(%r10), %rax
    addl $8, %ecx
    movl %ecx, (%r10)
    jmp .l124_69
.l124_39:
    movl $.l124_70, %esi
    movl $1, %edx
    movq 24(%rsp), %rdi
    callq __lasm_put
    jmp .l124_0
.l124_43:
    movl (%r10), %edx
    cmpq $40, %rdx
    ja .l124_71
    movq %rdx, %rax
    addq 16(%r10), %rax
    addl $8, %edx
    movl %edx, (%r10)
    jmp .l124_72
.l124_54:
    movq 8(%r10), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%r10)
.l124_55:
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
.l124_49:
    cmpb $97, %sil
    jne .l124_73
    testl %ecx, %ecx
    jne .l124_73
    movq 24(%rsp), %rdi
    leaq 48(%rsp), %rsi
    movl %ebp, %edx
    movq 32(%rsp), %rcx
    movq %r9, %r8
    callq __lasm_hexfloat
    jmp .l124_0
.l124_73:
    movq 24(%rsp), %rdi
    leaq 48(%rsp), %rsi
    movl %ebp, %ecx
    movq 32(%rsp), %r8
    callq __lasm_float
    jmp .l124_0
.l124_71:
    movq 8(%r10), %rax
    leaq 8(%rax), %rdx
    movq %rdx, 8(%r10)
.l124_72:
    movq (%rax), %rax
    movq 24(%rsp), %rdx
    movq 24(%rdx), %rdx
    cmpl $2, %ecx
    je .l124_74
    cmpl $4, %ecx
    je .l124_75
    cmpl $8, %ecx
    jne .l124_76
    movq %rdx, (%rax)
    jmp .l124_0
.l124_44:
    movq 8(%r10), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%r10)
.l124_45:
    movq 32(%rsp), %rdx
    movq (%rax), %r8
    testl %edi, %edi
    je .l124_77
    testq %r8, %r8
    je .l124_77
    movq 24(%rsp), %rdi
    movl %ebp, %esi
    movq %r9, %rcx
    callq __lasm_wide_text
    jmp .l124_0
.l124_77:
    movq %rdx, %r15
    cmpq $6, %r9
    movl $.l124_56, %r14d
    movl $.l124_78, %eax
    cmovaeq %rax, %r14
    testq %r8, %r8
    cmovneq %r8, %r14
    testq %r9, %r9
    js .l124_79
    movq 24(%rsp), %rax
    cmpq $0, 40(%rax)
    je .l124_80
    movb (%r14), %cl
    xorl %eax, %eax
    testb %cl, %cl
    je .l124_81
    movq %r15, %rdx
.l124_82:
    andb $-64, %cl
    cmpb $-128, %cl
    je .l124_83
    subq $1, %r9
    jb .l124_84
.l124_83:
    movb 1(%r14,%rax), %cl
    incq %rax
    testb %cl, %cl
    jne .l124_82
    jmp .l124_84
.l124_64:
    movl $1, %ecx
    xorl %r10d, %r10d
    jmp .l124_66
.l124_65:
    movq %rax, %rdi
.l124_51:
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
.l124_66:
    testq %rax, %rax
    je .l124_85
    movl %ebp, %edi
    andl $8, %edi
    je .l124_85
    testl %ecx, %ecx
    je .l124_86
    cmpl $4, %ecx
    je .l124_87
    cmpl $1, %ecx
    jne .l124_88
.l124_87:
    cmpb $112, %sil
    movb $48, 20(%rsp)
    movl $120, %edi
    cmovel %edi, %edx
    movb %dl, 21(%rsp)
    cmpb $88, %sil
    movl $.l124_89, %edx
    movl $.l124_90, %esi
    cmoveq %rsi, %rdx
    jmp .l124_91
.l124_85:
    testl %ecx, %ecx
    je .l124_86
.l124_88:
    cmpb $88, %sil
    movl $.l124_89, %edx
    movl $.l124_90, %esi
    cmoveq %rsi, %rdx
    testq %rax, %rax
    je .l124_92
.l124_91:
    movl $-1, %esi
    shll %cl, %esi
    notl %esi
    movl %ecx, %ecx
    movl $63, %r15d
.l124_93:
    movl %eax, %edi
    andl %esi, %edi
    shrq %cl, %rax
    movb (%rdx,%rdi), %dil
    movb %dil, 48(%rsp,%r15)
    decq %r15
    testq %rax, %rax
    jne .l124_93
    incl %r15d
    jmp .l124_94
.l124_86:
    movq %rax, %rcx
    shrq $32, %rcx
    movl $64, %r15d
    je .l124_95
    movl $63, %r15d
.l124_96:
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
    ja .l124_96
    incl %r15d
.l124_95:
    testl %eax, %eax
    je .l124_94
    movslq %r15d, %rcx
    leaq 47(%rsp), %rdx
    addq %rdx, %rcx
.l124_97:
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
    jae .l124_97
    jmp .l124_94
.l124_92:
    movl $64, %r15d
.l124_94:
    testq %r9, %r9
    movq %r9, %r14
    movl $1, %eax
    cmovsq %rax, %r14
    movl $64, %eax
    subl %r15d, %eax
    movslq %eax, %r13
    subq %r13, %r14
    testq %r9, %r9
    jns .l124_98
    movl %ebp, %eax
    andl $17, %eax
    cmpl $16, %eax
    leaq 20(%rsp), %rcx
    jne .l124_99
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
    jmp .l124_100
.l124_98:
    leaq 20(%rsp), %rcx
.l124_99:
    movq 32(%rsp), %rdx
.l124_100:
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
    jmp .l124_0
.l124_67:
    movl (%r10), %ecx
    cmpq $40, %rcx
    movq 32(%rsp), %rdx
    ja .l124_101
    movq %rcx, %rax
    addq 16(%r10), %rax
    addl $8, %ecx
    movl %ecx, (%r10)
    jmp .l124_102
.l124_68:
    movq 8(%r10), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%r10)
.l124_69:
    movl (%rax), %eax
    movl %eax, 48(%rsp)
    movl $0, 52(%rsp)
    testl %eax, %eax
    je .l124_103
    movq 24(%rsp), %rdi
    movl %ebp, %esi
    movq $-1, %rcx
    leaq 48(%rsp), %r8
    callq __lasm_wide_text
    jmp .l124_0
.l124_75:
    movl %edx, (%rax)
    jmp .l124_0
.l124_74:
    movw %dx, (%rax)
    jmp .l124_0
.l124_76:
    movb %dl, (%rax)
    jmp .l124_0
.l124_103:
    movb $0, 160(%rsp)
    jmp .l124_104
.l124_101:
    movq 8(%r10), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%r10)
.l124_102:
    movb (%rax), %al
    movb %al, 160(%rsp)
.l124_104:
    movq $1, (%rsp)
    movl $.l124_56, %ecx
    movq 24(%rsp), %rdi
    movl %ebp, %esi
    xorl %r8d, %r8d
    leaq 160(%rsp), %r9
    callq __lasm_field
    jmp .l124_0
.l124_79:
    movq %r14, %rdi
    callq strlen
    jmp .l124_81
.l124_80:
    movq %r14, %rdi
    movq %r9, %rsi
    callq strnlen
.l124_81:
    movq %r15, %rdx
.l124_84:
    movq %rax, (%rsp)
    movl $.l124_56, %ecx
    movq 24(%rsp), %rdi
    movl %ebp, %esi
    xorl %r8d, %r8d
    movq %r14, %r9
    callq __lasm_field
    jmp .l124_0
.l124_3:
    addq $184, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
.l124_56:
    .zero 1
.l124_57:
    .asciz "(nil)"
.l124_70:
    .asciz "%"
.l124_78:
    .asciz "(null)"
.l124_89:
    .asciz "0123456789abcdef"
.l124_90:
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
    je .l125_0
    leaq 76(%rsp), %r9
    xorl %r10d, %r10d
.l125_1:
    leaq (%r9,%r10), %rsi
    movq %r8, %rdx
    subq %r10, %rdx
    movl $1, %eax
    movq %r14, %rdi
    syscall
    testq %rax, %rax
    jle .l125_2
    addq %rax, %r10
    cmpq %r8, %r10
    jb .l125_1
    jmp .l125_0
.l125_2:
    cmpq $63, %r14
    ja .l125_0
    movl $1, %eax
    movl %r14d, %ecx
    shlq %cl, %rax
    orq %rax, __lasm_unwritten(%rip)
.l125_0:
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
    je .l129_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l129_0:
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
    je .l132_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l132_0:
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
    je .l133_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l133_0:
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
    je .l134_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l134_0:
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
    jb .l135_0
    movq %r8, %rdx
    movq %r9, %rcx
    jmp vsnprintf
.l135_0:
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
    jae .l136_0
    popq %rbx
    retq
.l136_0:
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
    movq %rdx, 16(%rsp)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rsp)
    movabsq $206158430248, %rax
    movq %rax, (%rsp)
    cmpq %rsi, %rcx
    jb .l139_1
    movq %rsp, %rcx
    movq %r8, %rdx
    callq vsnprintf
    addq $216, %rsp
    retq
.l139_1:
    callq __chk_fail

__sprintf_chk:
    pushq %rbx
    subq $208, %rsp
    movq %rdx, %rbx
    leaq 32(%rsp), %rdx
    movq %r8, 32(%rdx)
    movq %r9, 40(%rdx)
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
    jae .l140_1
    addq $208, %rsp
    popq %rbx
    retq
.l140_1:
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
    je .l141_0
    xorl %eax, %eax
.l141_1:
    movb (%r15,%rax), %cl
    andb $-64, %cl
    xorl %edx, %edx
    cmpb $-128, %cl
    setne %dl
    addq %rdx, %r12
    incq %rax
    cmpq %rax, %r14
    jne .l141_1
.l141_0:
    movq %r12, 24(%rbx)
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq

__lasm_wide_memory:
    testq %rdx, %rdx
    je .l142_0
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
.l142_1:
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
    je .l142_2
    movl 4(%rsp), %edx
    movq 8(%r15), %rsi
    movl %edx, (%rsi)
    addq $4, %rsi
    movq %rsi, 8(%r15)
    decq %rcx
    movq %rcx, 16(%r15)
.l142_2:
    addq %rax, %r13
    incq 24(%r15)
    cmpq %rbx, %r13
    jb .l142_1
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
.l142_0:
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
    js .l143_0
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
    jmp .l143_1
.l143_0:
    movl $-1, %ebx
.l143_1:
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
    jne .l144_0
    movq 56(%rsp), %r8
    testq %r8, %r8
    je .l144_1
    leaq 76(%rsp), %r9
    xorl %r10d, %r10d
.l144_2:
    leaq (%r9,%r10), %rsi
    movq %r8, %rdx
    subq %r10, %rdx
    movl $1, %eax
    movq %rbx, %rdi
    syscall
    testq %rax, %rax
    jle .l144_3
    addq %rax, %r10
    cmpq %r8, %r10
    jb .l144_2
    jmp .l144_1
.l144_3:
    cmpq $63, %rbx
    ja .l144_1
    movl $1, %eax
    movl %ebx, %ecx
    shlq %cl, %rax
    orq %rax, __lasm_unwritten(%rip)
.l144_1:
    movl 48(%rsp), %eax
.l144_0:
    addq $336, %rsp
    popq %rbx
    retq

vswprintf:
    testq %rsi, %rsi
    je .l145_0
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
.l145_0:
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
    je .l147_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l147_0:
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
    je .l148_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l148_0:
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
    je .l149_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l149_0:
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
    je .l150_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l150_0:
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
    je .l151_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l151_0:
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
    je .l152_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l152_0:
    cmpq %rsi, %rcx
    jb .l152_1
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
.l152_1:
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
    je .l157_0
    movaps %xmm0, (%rsp)
    movaps %xmm1, 16(%rsp)
    movaps %xmm2, 32(%rsp)
    movaps %xmm3, 48(%rsp)
    movaps %xmm4, 64(%rsp)
    movaps %xmm5, 80(%rsp)
    movaps %xmm6, 96(%rsp)
    movaps %xmm7, 112(%rsp)
.l157_0:
    movabsq $206158430216, %rcx
    movq %rcx, -128(%rsp)
    leaq 144(%rsp), %rsi
    movq %rsi, -120(%rsp)
    movq %rdi, -112(%rsp)
    movl $8, %ecx
    xorl %edx, %edx
.l157_1:
    cmpl $40, %ecx
    ja .l157_2
    movq %rsi, %r8
    movl %ecx, %esi
    addq %rdi, %rsi
    addl $8, %ecx
    movl %ecx, -128(%rsp)
    jmp .l157_3
.l157_2:
    leaq 8(%rsi), %r8
    movq %r8, -120(%rsp)
.l157_3:
    movq (%rsi), %rsi
    movq %rsi, -96(%rsp,%rdx,8)
    incq %rdx
    movq %r8, %rsi
    cmpq $6, %rdx
    jne .l157_1
    movq -96(%rsp), %rdi
    movq -88(%rsp), %rsi
    movq -80(%rsp), %rdx
    movq -72(%rsp), %r10
    movq -64(%rsp), %r8
    movq -56(%rsp), %r9
    syscall
    cmpq $-4095, %rax
    jb .l157_4
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l157_4:
    addq $136, %rsp
    retq

read:
    movslq %edi, %rdi
    xorl %eax, %eax
    syscall
    cmpq $-4095, %rax
    jb .l158_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l158_0:
    retq

write:
    movslq %edi, %rdi
    movl $1, %eax
    syscall
    cmpq $-4095, %rax
    jb .l159_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l159_0:
    retq

close:
    movslq %edi, %rdi
    movl $3, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l160_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l160_0:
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
    jb .l161_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l161_0:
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
    je .l162_0
    movaps %xmm0, -48(%rsp)
    movaps %xmm1, -32(%rsp)
    movaps %xmm2, -16(%rsp)
    movaps %xmm3, (%rsp)
    movaps %xmm4, 16(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm6, 48(%rsp)
    movaps %xmm7, 64(%rsp)
.l162_0:
    movq %rdi, -112(%rsp)
    leaq 96(%rsp), %rax
    movq %rax, -120(%rsp)
    movabsq $206158430224, %rax
    movq %rax, -128(%rsp)
    testb $64, %sil
    jne .l162_1
    xorl %r10d, %r10d
    jmp .l162_2
.l162_1:
    movl -128(%rsp), %ecx
    cmpq $40, %rcx
    ja .l162_3
    movq %rcx, %rax
    addq -112(%rsp), %rax
    addl $8, %ecx
    movl %ecx, -128(%rsp)
    jmp .l162_4
.l162_3:
    movq -120(%rsp), %rax
    leaq 8(%rax), %rcx
    movq %rcx, -120(%rsp)
.l162_4:
    movslq (%rax), %r10
.l162_2:
    movslq %esi, %rdx
    movl $257, %eax
    movq $-100, %rdi
    movq %r11, %rsi
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l162_5
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l162_5:
    addq $88, %rsp
    retq

openat:
    subq $88, %rsp
    leaq -96(%rsp), %r10
    movq %rcx, 24(%r10)
    movq %r8, 32(%r10)
    movq %r9, 40(%r10)
    testb %al, %al
    je .l163_0
    movaps %xmm0, -48(%rsp)
    movaps %xmm1, -32(%rsp)
    movaps %xmm2, -16(%rsp)
    movaps %xmm3, (%rsp)
    movaps %xmm4, 16(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm6, 48(%rsp)
    movaps %xmm7, 64(%rsp)
.l163_0:
    movq %r10, -112(%rsp)
    leaq 96(%rsp), %rax
    movq %rax, -120(%rsp)
    movabsq $206158430232, %rax
    movq %rax, -128(%rsp)
    testb $64, %dl
    jne .l163_1
    xorl %r10d, %r10d
    jmp .l163_2
.l163_1:
    movl -128(%rsp), %ecx
    cmpq $40, %rcx
    ja .l163_3
    movq %rcx, %rax
    addq -112(%rsp), %rax
    addl $8, %ecx
    movl %ecx, -128(%rsp)
    jmp .l163_4
.l163_3:
    movq -120(%rsp), %rax
    leaq 8(%rax), %rcx
    movq %rcx, -120(%rsp)
.l163_4:
    movslq (%rax), %r10
.l163_2:
    movslq %edi, %rdi
    movslq %edx, %rdx
    movl $257, %eax
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l163_5
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l163_5:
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
    je .l164_0
    movaps %xmm0, -48(%rsp)
    movaps %xmm1, -32(%rsp)
    movaps %xmm2, -16(%rsp)
    movaps %xmm3, (%rsp)
    movaps %xmm4, 16(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm6, 48(%rsp)
    movaps %xmm7, 64(%rsp)
.l164_0:
    movq %rdi, -112(%rsp)
    leaq 96(%rsp), %rax
    movq %rax, -120(%rsp)
    movabsq $206158430224, %rax
    movq %rax, -128(%rsp)
    testb $64, %sil
    jne .l164_1
    xorl %r10d, %r10d
    jmp .l164_2
.l164_1:
    movl -128(%rsp), %ecx
    cmpq $40, %rcx
    ja .l164_3
    movq %rcx, %rax
    addq -112(%rsp), %rax
    addl $8, %ecx
    movl %ecx, -128(%rsp)
    jmp .l164_4
.l164_3:
    movq -120(%rsp), %rax
    leaq 8(%rax), %rcx
    movq %rcx, -120(%rsp)
.l164_4:
    movslq (%rax), %r10
.l164_2:
    movslq %esi, %rdx
    movl $257, %eax
    movq $-100, %rdi
    movq %r11, %rsi
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l164_5
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l164_5:
    addq $88, %rsp
    retq

openat64:
    subq $88, %rsp
    leaq -96(%rsp), %r10
    movq %rcx, 24(%r10)
    movq %r8, 32(%r10)
    movq %r9, 40(%r10)
    testb %al, %al
    je .l165_0
    movaps %xmm0, -48(%rsp)
    movaps %xmm1, -32(%rsp)
    movaps %xmm2, -16(%rsp)
    movaps %xmm3, (%rsp)
    movaps %xmm4, 16(%rsp)
    movaps %xmm5, 32(%rsp)
    movaps %xmm6, 48(%rsp)
    movaps %xmm7, 64(%rsp)
.l165_0:
    movq %r10, -112(%rsp)
    leaq 96(%rsp), %rax
    movq %rax, -120(%rsp)
    movabsq $206158430232, %rax
    movq %rax, -128(%rsp)
    testb $64, %dl
    jne .l165_1
    xorl %r10d, %r10d
    jmp .l165_2
.l165_1:
    movl -128(%rsp), %ecx
    cmpq $40, %rcx
    ja .l165_3
    movq %rcx, %rax
    addq -112(%rsp), %rax
    addl $8, %ecx
    movl %ecx, -128(%rsp)
    jmp .l165_4
.l165_3:
    movq -120(%rsp), %rax
    leaq 8(%rax), %rcx
    movq %rcx, -120(%rsp)
.l165_4:
    movslq (%rax), %r10
.l165_2:
    movslq %edi, %rdi
    movslq %edx, %rdx
    movl $257, %eax
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l165_5
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l165_5:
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
    jb .l166_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l166_0:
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
    jb .l167_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l167_0:
    retq

lseek:
    movslq %edi, %rdi
    movslq %edx, %rdx
    movl $8, %eax
    syscall
    cmpq $-4095, %rax
    jb .l168_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l168_0:
    retq

unlink:
    movq %rdi, %rsi
    movl $263, %eax
    movq $-100, %rdi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l169_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l169_0:
    retq

remove:
    movq %rdi, %rsi
    movl $263, %eax
    movq $-100, %rdi
    xorl %edx, %edx
    syscall
    cmpq $-4096, %rax
    jbe .l170_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movl %eax, %ecx
    movl $-1, %eax
    jmp .l170_1
.l170_0:
    movl __lasm_errno(%rip), %ecx
.l170_1:
    testl %eax, %eax
    jns .l170_2
    cmpl $21, %ecx
    jne .l170_2
    movq %rsi, %rdi
    jmp rmdir
.l170_2:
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
    jb .l171_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l171_0:
    retq

fdopen:
    cmpl $63, %edi
    jbe .l172_0
.l172_1:
    movl $22, __lasm_errno(%rip)
    xorl %eax, %eax
    retq
.l172_0:
    movzbl (%rsi), %eax
    addl $-97, %eax
    cmpl $22, %eax
    ja .l172_1
    movl $4325377, %ecx
    btl %eax, %ecx
    jae .l172_1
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
    ja .l173_0
    movq %rdi, %rcx
    movl $4325377, %edi
    btl %edx, %edi
    jae .l173_0
    incq %rsi
    xorl %edx, %edx
    xorl %edi, %edi
.l173_1:
    movzbl (%rsi), %r8d
    testl %r8d, %r8d
    je .l173_2
    cmpl $44, %r8d
    je .l173_2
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
    jmp .l173_1
.l173_2:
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
    jb .l173_3
    negl %eax
    movl %eax, __lasm_errno(%rip)
    jmp .l173_4
.l173_3:
    testl %eax, %eax
    js .l173_4
    cmpl $64, %eax
    jb .l173_5
    movl %eax, %edi
    xorl %r8d, %r8d
    movl $3, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    movl $24, __lasm_errno(%rip)
    jmp .l173_6
.l173_0:
    movl $22, __lasm_errno(%rip)
.l173_4:
    xorl %r8d, %r8d
.l173_6:
    movq %r8, %rax
    retq
.l173_5:
    btl $10, %edx
    movl %eax, %r8d
    jae .l173_7
    movl $8, %eax
    movl $2, %edx
    movq %r8, %rdi
    xorl %esi, %esi
    syscall
    cmpq $-4095, %rax
    jb .l173_7
    negl %eax
    movl %eax, __lasm_errno(%rip)
.l173_7:
    leaq (%r8,%r8,2), %rax
    movq $-2, %rdx
    movl %r8d, %ecx
    rolq %cl, %rdx
    movl $0, __lasm_streams+8(,%rax,4)
    andq %rdx, __lasm_unwritten(%rip)
    jmp .l173_6

fopen64:
    jmp fopen

fclose:
    movslq %edi, %rdi
    movl $3, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l175_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l175_0:
    retq

fileno:
    movq %rdi, %rax
    retq

__lasm_take:
    movq %rsi, %r9
    movq %rdi, %r10
    movslq %edx, %rdi
    testq %rsi, %rsi
    je .l177_0
    leaq (,%rdi,4), %rax
    leaq (%rax,%rax,2), %rax
    addq $__lasm_streams, %rax
    xorl %r8d, %r8d
.l177_1:
    movzwl 8(%rax), %ecx
    testw %cx, %cx
    je .l177_2
    decl %ecx
    movw %cx, 8(%rax)
    movswq %cx, %rcx
    movb (%rax,%rcx), %cl
    movb %cl, (%r10,%r8)
    incq %r8
    cmpq %r8, %r9
    jne .l177_1
    movq %r9, %r8
    jmp .l177_3
.l177_0:
    xorl %r8d, %r8d
    jmp .l177_2
.l177_4:
    leaq (%r10,%r8), %rsi
    movq %r9, %rdx
    subq %r8, %rdx
    xorl %eax, %eax
    syscall
    cmpq $-4095, %rax
    jae .l177_5
    testq %rax, %rax
    jle .l177_6
    addq %rax, %r8
.l177_2:
    cmpq %r9, %r8
    jb .l177_4
    jmp .l177_3
.l177_5:
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movw $2, %ax
    jmp .l177_7
.l177_6:
    cmpq $1, %rax
    movw $2, %ax
    sbbw $0, %ax
.l177_7:
    leaq (%rdi,%rdi,2), %rcx
    orw %ax, __lasm_streams+10(,%rcx,4)
.l177_3:
    movq %r8, %rax
    retq

fread:
    testq %rsi, %rsi
    je .l178_0
    pushq %rbx
    movq %rsi, %rbx
    movq %rsi, %rax
    mulq %rdx
    jno .l178_1
    xorl %eax, %eax
    jmp .l178_2
.l178_0:
    xorl %eax, %eax
    retq
.l178_1:
    movq %rax, %rsi
    movq %rcx, %rdx
    callq __lasm_take
    xorl %edx, %edx
    divq %rbx
.l178_2:
    popq %rbx
    retq

__fread_chk:
    pushq %rbx
    movq %rdx, %rbx
    movq %rdx, %rax
    mulq %rcx
    jo .l179_0
    cmpq %rsi, %rax
    ja .l179_0
    testq %rbx, %rbx
    je .l179_1
    movq %rax, %rsi
    movq %r8, %rdx
    callq __lasm_take
    xorl %edx, %edx
    divq %rbx
    jmp .l179_2
.l179_1:
    xorl %eax, %eax
.l179_2:
    popq %rbx
    retq
.l179_0:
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
    je .l184_0
    movslq %esi, %rcx
    leaq (%rcx,%rcx,2), %rdx
    movswq __lasm_streams+8(,%rdx,4), %rcx
    cmpq $8, %rcx
    je .l184_0
    leaq __lasm_streams(,%rdx,4), %rax
    leal 1(%rcx), %edx
    movw %dx, 8(%rax)
    movb %dil, (%rax,%rcx)
    andb $-2, 10(%rax)
    movzbl %dil, %eax
.l184_0:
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
    jle .l185_0
    movq %rdx, %r15
    movl %esi, %r14d
    movq %rdi, %rbx
    leal -1(%r14), %r13d
    xorl %ebp, %ebp
    leaq 7(%rsp), %r12
.l185_1:
    cmpq %rbp, %r13
    je .l185_2
    movl $1, %esi
    movq %r12, %rdi
    movq %r15, %rdx
    callq __lasm_take
    testq %rax, %rax
    je .l185_3
    movb 7(%rsp), %al
    movb %al, (%rbx,%rbp)
    incq %rbp
    cmpb $10, %al
    jne .l185_1
.l185_3:
    movl %ebp, %r13d
.l185_2:
    cmpl $1, %r14d
    je .l185_4
    testl %r13d, %r13d
    jne .l185_4
.l185_0:
    xorl %ebx, %ebx
    jmp .l185_5
.l185_4:
    movslq %r13d, %rax
    movb $0, (%rbx,%rax)
.l185_5:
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
    jle .l186_0
    movl %edx, %eax
    cmpq %rsi, %rax
    ja .l186_1
.l186_0:
    movl %edx, %esi
    movq %rcx, %rdx
    jmp fgets
.l186_1:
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
.l187_0:
    movl $1, %esi
    leaq 3(%rsp), %rdi
    movq 16(%rsp), %rdx
    callq __lasm_take
    movq %rax, %r12
    movq $-1, %r13
    orq %r14, %rax
    je .l187_1
    movb 3(%rsp), %r15b
    movq (%rbx), %rax
    testq %rax, %rax
    je .l187_2
    leaq 2(%r14), %rdx
    movq (%rbp), %rcx
    cmpq %rcx, %rdx
    jbe .l187_3
    leaq (%rcx,%rcx), %rbp
    cmpq $60, %rcx
    movl $120, %ecx
    cmovbq %rcx, %rbp
    jmp .l187_4
.l187_2:
    movl $120, %ebp
.l187_4:
    movq %rax, %rdi
    movq %rbp, %rsi
    callq realloc
    testq %rax, %rax
    je .l187_1
    movq %rax, (%rbx)
    movq 8(%rsp), %rcx
    movq %rbp, (%rcx)
    movq %rcx, %rbp
.l187_3:
    testq %r12, %r12
    je .l187_5
    leaq 1(%r14), %r13
    movb %r15b, (%rax,%r14)
    testq %r12, %r12
    je .l187_6
    movzbl %r15b, %eax
    movq %r13, %r14
    cmpl 4(%rsp), %eax
    jne .l187_0
    jmp .l187_6
.l187_5:
    movq %r14, %r13
.l187_6:
    movq (%rbx), %rax
    movb $0, (%rax,%r13)
.l187_1:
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
    jne .l189_0
    leaq (%rdi,%rdi,2), %rax
    movswq __lasm_streams+8(,%rax,4), %rax
    subq %rax, %rsi
.l189_0:
    movslq %edx, %rdx
    movl $8, %eax
    syscall
    cmpq $-4095, %rax
    jb .l189_1
    negl %eax
    movl %eax, __lasm_errno(%rip)
    jmp .l189_2
.l189_1:
    testq %rax, %rax
    js .l189_2
    shlq $2, %rdi
    movw $0, __lasm_streams+8(%rdi,%rdi,2)
    andb $-2, __lasm_streams+10(%rdi,%rdi,2)
    xorl %eax, %eax
    retq
.l189_2:
    movl $-1, %eax
    retq

ftell:
    movslq %edi, %rdi
    movl $8, %eax
    movl $1, %edx
    xorl %esi, %esi
    syscall
    cmpq $-4095, %rax
    jb .l190_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
    retq
.l190_0:
    testq %rax, %rax
    js .l190_1
    leaq (%rdi,%rdi,2), %rcx
    movswq __lasm_streams+8(,%rcx,4), %rcx
    subq %rcx, %rax
.l190_1:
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
    jb .l192_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
    retq
.l192_0:
    testq %rax, %rax
    js .l192_1
    leaq (%rdi,%rdi,2), %rcx
    movswq __lasm_streams+8(,%rcx,4), %rcx
    subq %rcx, %rax
.l192_1:
    retq

fgetpos:
    movq %rsi, %r8
    movslq %edi, %rdi
    movl $8, %eax
    movl $1, %edx
    xorl %esi, %esi
    syscall
    cmpq $-4095, %rax
    jb .l193_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
    jmp .l193_1
.l193_0:
    testq %rax, %rax
    js .l193_1
    leaq (%rdi,%rdi,2), %rcx
    movswq __lasm_streams+8(,%rcx,4), %rcx
    subq %rcx, %rax
.l193_1:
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
    jb .l195_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l195_0:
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
    jb .l197_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
    retq
.l197_0:
    testq %rax, %rax
    js .l197_1
    leaq (%rdi,%rdi,2), %rcx
    movswq __lasm_streams+8(,%rcx,4), %rcx
    subq %rcx, %rax
.l197_1:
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
    jne .l199_0
    movq __lasm_unwritten(%rip), %rcx
    xorl %eax, %eax
    btq %rdi, %rcx
    setb %al
.l199_0:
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
    pushq %rbp
    pushq %r14
    pushq %rbx
    movl %edi, %ebx
    cmpl $133, %edi
    ja .l205_0
    movl $__lasm_errors, %r14d
    testl %ebx, %ebx
    je .l205_1
    movl %ebx, %ebp
.l205_2:
    movq %r14, %rdi
    callq strlen
    addq %rax, %r14
    incq %r14
    decl %ebp
    jne .l205_2
.l205_1:
    cmpb $0, (%r14)
    jne .l205_3
.l205_0:
    movl $__lasm_error_text, %r14d
    movl $__lasm_error_text, %edi
    movl $.l205_4, %esi
    movl %ebx, %edx
    xorl %eax, %eax
    callq sprintf
.l205_3:
    movq %r14, %rax
    popq %rbx
    popq %r14
    popq %rbp
    retq
    .section .rodata
.l205_4:
    .asciz "Unknown error %d"
    .balign 4

perror:
    pushq %rbx
    movq %rdi, %rbx
    movl __lasm_errno(%rip), %edi
    callq strerror
    testq %rbx, %rbx
    je .l206_0
    cmpb $0, (%rbx)
    je .l206_0
    movl $2, %edi
    movl $.l206_1, %esi
    movq %rbx, %rdx
    movq %rax, %rcx
    xorl %eax, %eax
    popq %rbx
    jmp fprintf
.l206_0:
    movl $2, %edi
    movl $.l206_2, %esi
    movq %rax, %rdx
    xorl %eax, %eax
    popq %rbx
    jmp fprintf
    .section .rodata
.l206_1:
    .asciz "%s: %s\n"
.l206_2:
    .asciz "%s\n"
    .balign 4

__lasm_streams:
    .zero 768
    .balign 4

__lasm_errors:
    .asciz "Success\000Operation not permitted\000No such file or directory\000No such process\000Interrupted system call\000Input/output error\000No such device or address\000Argument list too long\000Exec format error\000Bad file descriptor\000No child processes\000Resource temporarily unavailable\000Cannot allocate memory\000Permission denied\000Bad address\000Block device required\000Device or resource busy\000File exists\000Invalid cross-device link\000No such device\000Not a directory\000Is a directory\000Invalid argument\000Too many open files in system\000Too many open files\000Inappropriate ioctl for device\000Text file busy\000File too large\000No space left on device\000Illegal seek\000Read-only file system\000Too many links\000Broken pipe\000Numerical argument out of domain\000Numerical result out of range\000Resource deadlock avoided\000File name too long\000No locks available\000Function not implemented\000Directory not empty\000Too many levels of symbolic links\000\000No message of desired type\000Identifier removed\000Channel number out of range\000Level 2 not synchronized\000Level 3 halted\000Level 3 reset\000Link number out of range\000Protocol driver not attached\000No CSI structure available\000Level 2 halted\000Invalid exchange\000Invalid request descriptor\000Exchange full\000No anode\000Invalid request code\000Invalid slot\000\000Bad font file format\000Device not a stream\000No data available\000Timer expired\000Out of streams resources\000Machine is not on the network\000Package not installed\000Object is remote\000Link has been severed\000Advertise error\000Srmount error\000Communication error on send\000Protocol error\000Multihop attempted\000RFS specific error\000Bad message\000Value too large for defined data type\000Name not unique on network\000File descriptor in bad state\000Remote address changed\000Can not access a needed shared library\000Accessing a corrupted shared library\000.lib section in a.out corrupted\000Attempting to link in too many shared libraries\000Cannot exec a shared library directly\000Invalid or incomplete multibyte or wide character\000Interrupted system call should be restarted\000Streams pipe error\000Too many users\000Socket operation on non-socket\000Destination address required\000Message too long\000Protocol wrong type for socket\000Protocol not available\000Protocol not supported\000Socket type not supported\000Operation not supported\000Protocol family not supported\000Address family not supported by protocol\000Address already in use\000Cannot assign requested address\000Network is down\000Network is unreachable\000Network dropped connection on reset\000Software caused connection abort\000Connection reset by peer\000No buffer space available\000Transport endpoint is already connected\000Transport endpoint is not connected\000Cannot send after transport endpoint shutdown\000Too many references: cannot splice\000Connection timed out\000Connection refused\000Host is down\000No route to host\000Operation already in progress\000Operation now in progress\000Stale file handle\000Structure needs cleaning\000Not a XENIX named type file\000No XENIX semaphores available\000Is a named type file\000Remote I/O error\000Disk quota exceeded\000No medium found\000Wrong medium type\000Operation canceled\000Required key not available\000Key has expired\000Key has been revoked\000Key was rejected by service\000Owner died\000State not recoverable\000Operation not possible due to RF-kill\000Memory page has hardware error\000"
    .balign 4

__lasm_error_text:
    .zero 32
    .balign 4

__lasm_checked:
    movq %rdi, %rax
    cmpq $-4095, %rdi
    jb .l210_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l210_0:
    retq

mkdirat:
    movslq %edi, %rdi
    movl %edx, %edx
    movl $258, %eax
    syscall
    cmpq $-4095, %rax
    jb .l211_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l211_0:
    retq

mkdir:
    movq %rdi, %rcx
    movl %esi, %edx
    movl $258, %eax
    movq $-100, %rdi
    movq %rcx, %rsi
    syscall
    cmpq $-4095, %rax
    jb .l212_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l212_0:
    retq

unlinkat:
    movslq %edi, %rdi
    movslq %edx, %rdx
    movl $263, %eax
    syscall
    cmpq $-4095, %rax
    jb .l213_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l213_0:
    retq

rmdir:
    movq %rdi, %rsi
    movl $263, %eax
    movl $512, %edx
    movq $-100, %rdi
    syscall
    cmpq $-4095, %rax
    jb .l214_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l214_0:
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
    jb .l215_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l215_0:
    retq

chdir:
    movl $80, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l216_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l216_0:
    retq

fchdir:
    movslq %edi, %rdi
    movl $81, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l217_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l217_0:
    retq

getcwd:
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rsi, %r14
    testq %rdi, %rdi
    je .l218_0
    testq %r14, %r14
    je .l218_1
    xorl %ebx, %ebx
    jmp .l218_2
.l218_0:
    testq %r14, %r14
    movl $4096, %eax
    cmoveq %rax, %r14
    movq %r14, %rdi
    callq malloc
    movq %rax, %rdi
    movq %rax, %rbx
    testq %rax, %rax
    je .l218_3
.l218_2:
    movl $79, %eax
    movq %r14, %rsi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l218_4
    negl %eax
    movl %eax, __lasm_errno(%rip)
    jmp .l218_5
.l218_4:
    testq %rax, %rax
    js .l218_5
    testq %rbx, %rbx
    je .l218_6
    movq %rbx, %rdi
    callq strlen
    leaq 1(%rax), %rsi
    movq %rbx, %rdi
    addq $8, %rsp
    popq %rbx
    popq %r14
    jmp realloc
.l218_5:
    movq %rbx, %rdi
    callq free
    jmp .l218_3
.l218_1:
    movl $22, __lasm_errno(%rip)
.l218_3:
    xorl %edi, %edi
.l218_6:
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
    jb .l219_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l219_0:
    retq

access:
    movq %rdi, %rcx
    movslq %esi, %rdx
    movl $269, %eax
    movq $-100, %rdi
    movq %rcx, %rsi
    syscall
    cmpq $-4095, %rax
    jb .l220_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l220_0:
    retq

linkat:
    movslq %edi, %rdi
    movslq %edx, %rdx
    movslq %r8d, %r8
    movl $265, %eax
    movq %rcx, %r10
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l221_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l221_0:
    retq

link:
    movq %rsi, %r10
    movq %rdi, %rsi
    movl $265, %eax
    movq $-100, %rdi
    movq $-100, %rdx
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l222_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l222_0:
    retq

symlinkat:
    movslq %esi, %rsi
    movl $266, %eax
    syscall
    cmpq $-4095, %rax
    jb .l223_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l223_0:
    retq

symlink:
    movq %rsi, %rdx
    movl $266, %eax
    movq $-100, %rsi
    syscall
    cmpq $-4095, %rax
    jb .l224_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l224_0:
    retq

readlinkat:
    movslq %edi, %rdi
    movl $267, %eax
    movq %rcx, %r10
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l225_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l225_0:
    retq

readlink:
    movq %rdx, %r10
    movq %rsi, %rdx
    movq %rdi, %rsi
    movl $267, %eax
    movq $-100, %rdi
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l226_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l226_0:
    retq

__readlink_chk:
    movq %rdx, %r10
    cmpq %rcx, %rdx
    ja .l227_0
    movq %rsi, %rdx
    movq %rdi, %rsi
    movl $267, %eax
    movq $-100, %rdi
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l227_1
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l227_1:
    retq
.l227_0:
    pushq %rax
    callq __chk_fail

__readlinkat_chk:
    cmpq %r8, %rcx
    ja .l228_0
    movslq %edi, %rdi
    movl $267, %eax
    movq %rcx, %r10
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l228_1
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l228_1:
    retq
.l228_0:
    pushq %rax
    callq __chk_fail

realpath:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $12312, %rsp
    testq %rdi, %rdi
    je .l229_0
    movq %rdi, %r14
    cmpb $0, (%rdi)
    je .l229_1
    movq %rsi, 8(%rsp)
    movq %r14, %rdi
    callq strlen
    cmpq $4095, %rax
    jbe .l229_2
.l229_3:
    movl $36, __lasm_errno(%rip)
    jmp .l229_4
.l229_0:
    movl $22, %eax
    jmp .l229_5
.l229_1:
    movl $2, %eax
.l229_5:
    movl %eax, __lasm_errno(%rip)
.l229_4:
    xorl %eax, %eax
.l229_6:
    addq $12312, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l229_2:
    movq %rax, %r15
    xorq $4095, %r15
    leaq (%rsp,%r15), %rbx
    addq $4112, %rbx
    incq %rax
    movq %rbx, %rdi
    movq %r14, %rsi
    movq %rax, %rdx
    callq memcpy
    cmpb $47, (%r14)
    jne .l229_7
    xorl %r14d, %r14d
    jmp .l229_8
.l229_7:
    leaq 16(%rsp), %rdi
    movl $4096, %esi
    callq getcwd
    testq %rax, %rax
    je .l229_4
    leaq 16(%rsp), %rdi
    callq strlen
    xorl %r14d, %r14d
    cmpq $1, %rax
    cmovneq %rax, %r14
.l229_8:
    cmpb $0, (%rbx)
    je .l229_9
    leaq 4111(%rsp), %r12
    movl $0, 4(%rsp)
.l229_10:
    leaq (%r12,%r15), %rbp
    decq %r15
    movq %r15, %rbx
.l229_11:
    movb 1(%rbp), %cl
    incq %rbp
    incq %rbx
    cmpb $47, %cl
    je .l229_11
    xorl %r13d, %r13d
.l229_12:
    movzbl (%rbp,%r13), %eax
    testl %eax, %eax
    je .l229_13
    cmpl $47, %eax
    je .l229_13
    incq %r13
    jmp .l229_12
.l229_13:
    leaq (%rbx,%r13), %r15
    testq %r13, %r13
    je .l229_14
    cmpq $1, %r13
    je .l229_15
    cmpq $2, %r13
    jne .l229_16
    cmpb $46, %cl
    jne .l229_16
    cmpb $46, 1(%rbp)
    jne .l229_16
    testq %r14, %r14
    je .l229_17
.l229_18:
    leaq -1(%r14), %rcx
    cmpb $47, 15(%rsp,%r14)
    je .l229_19
    cmpq $1, %r14
    movq %rcx, %r14
    jne .l229_18
.l229_19:
    movq %rcx, %r14
    jmp .l229_14
.l229_15:
    cmpb $46, %cl
    je .l229_14
.l229_16:
    leaq (%r14,%r13), %rax
    addq $-4095, %rax
    cmpq $-4097, %rax
    jb .l229_3
    movb $47, 16(%rsp,%r14)
    leaq (%rsp,%r14), %r12
    addq $17, %r12
    movq %r12, %rdi
    movq %rbp, %rsi
    movq %r13, %rdx
    callq memcpy
    movb $0, (%r13,%r12)
    movl $267, %eax
    movl $4096, %r10d
    movq $-100, %rdi
    leaq 16(%rsp), %rsi
    leaq 8208(%rsp), %rdx
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    syscall
    cmpq $-4095, %rax
    jb .l229_20
    negl %eax
    movl %eax, __lasm_errno(%rip)
    jmp .l229_21
.l229_20:
    testq %rax, %rax
    js .l229_22
    cmpl $40, 4(%rsp)
    jge .l229_23
    cmpq %r15, %rax
    leaq 4111(%rsp), %r12
    ja .l229_3
    incl 4(%rsp)
    subq %rax, %rbx
    addq %r13, %rbx
    subq %rax, %rbp
    addq %r13, %rbp
    movq %rbp, %rdi
    leaq 8208(%rsp), %rsi
    movq %rax, %rdx
    callq memcpy
    cmpb $47, 8208(%rsp)
    movl $0, %eax
    cmoveq %rax, %r14
    movq %rbx, %r15
    jmp .l229_24
.l229_22:
    movl __lasm_errno(%rip), %eax
.l229_21:
    cmpl $22, %eax
    leaq 4111(%rsp), %r12
    jne .l229_4
    addq %r13, %r14
    incq %r14
    movb (%rbp,%r13), %al
.l229_14:
    cmpb $47, %al
    jne .l229_24
    testq %r14, %r14
    je .l229_24
    leaq -4094(%r14), %rax
    cmpq $-4097, %rax
    jb .l229_3
    movw $11823, 16(%rsp,%r14)
    movb $0, 18(%rsp,%r14)
    movl $269, %eax
    movq $-100, %rdi
    leaq 16(%rsp), %rsi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jae .l229_25
    testl %eax, %eax
    js .l229_4
.l229_24:
    cmpb $0, 4112(%rsp,%r15)
    jne .l229_10
    jmp .l229_9
.l229_17:
    xorl %r14d, %r14d
    jmp .l229_24
.l229_9:
    testq %r14, %r14
    jne .l229_26
    movb $47, 16(%rsp)
    movl $1, %r14d
.l229_26:
    movb $0, 16(%rsp,%r14)
    incq %r14
    movq 8(%rsp), %rdi
    testq %rdi, %rdi
    jne .l229_27
    movq %r14, %rdi
    callq malloc
    movq %rax, %rdi
    testq %rax, %rax
    je .l229_4
.l229_27:
    leaq 16(%rsp), %rsi
    movq %r14, %rdx
    callq memcpy
    jmp .l229_6
.l229_25:
    negl %eax
    movl %eax, __lasm_errno(%rip)
    jmp .l229_4
.l229_23:
    movl $40, __lasm_errno(%rip)
    jmp .l229_4

canonicalize_file_name:
    xorl %esi, %esi
    jmp realpath

__realpath_chk:
    cmpq $4095, %rdx
    ja realpath
    pushq %rax
    callq __chk_fail

fchmodat:
    movslq %edi, %rdi
    movl %edx, %edx
    movl $268, %eax
    syscall
    cmpq $-4095, %rax
    jb .l232_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l232_0:
    retq

chmod:
    movq %rdi, %rcx
    movl %esi, %edx
    movl $268, %eax
    movq $-100, %rdi
    movq %rcx, %rsi
    syscall
    cmpq $-4095, %rax
    jb .l233_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l233_0:
    retq

fchmod:
    movslq %edi, %rdi
    movl %esi, %esi
    movl $91, %eax
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l234_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l234_0:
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
    jb .l236_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l236_0:
    retq

ftruncate:
    movslq %edi, %rdi
    movq %rsi, %rdx
    sarq $31, %rdx
    movl $77, %eax
    syscall
    cmpq $-4095, %rax
    jb .l237_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l237_0:
    retq

truncate64:
    movq %rsi, %rdx
    sarq $31, %rdx
    movl $76, %eax
    syscall
    cmpq $-4095, %rax
    jb .l238_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l238_0:
    retq

ftruncate64:
    movslq %edi, %rdi
    movq %rsi, %rdx
    sarq $31, %rdx
    movl $77, %eax
    syscall
    cmpq $-4095, %rax
    jb .l239_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l239_0:
    retq

dup:
    movslq %edi, %rdi
    movl $32, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l240_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l240_0:
    retq

dup3:
    movslq %edi, %rdi
    movslq %esi, %rsi
    movslq %edx, %rdx
    movl $292, %eax
    syscall
    cmpq $-4095, %rax
    jb .l241_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l241_0:
    retq

dup2:
    pushq %rbx
    movl %edi, %ebx
    movslq %edi, %rdi
    cmpl %esi, %ebx
    jne .l242_0
    movl $32, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l242_1
    negl %eax
    movl %eax, __lasm_errno(%rip)
    jmp .l242_2
.l242_0:
    movslq %esi, %rsi
    movl $292, %eax
    xorl %edx, %edx
    syscall
    movq %rax, %rbx
    cmpq $-4095, %rax
    jb .l242_3
    negl %ebx
    movl %ebx, __lasm_errno(%rip)
    movq $-1, %rbx
    jmp .l242_3
.l242_1:
    testl %eax, %eax
    js .l242_2
    movl %eax, %edi
    callq close
    jmp .l242_3
.l242_2:
    movl $-1, %ebx
.l242_3:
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
    jb .l243_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l243_0:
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
    js .l244_0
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
    jmp .l244_1
.l244_0:
    movl $-1, %eax
.l244_1:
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
    movl $256, %ecx
    jmp fstatat

fstat:
    movq %rsi, %rdx
    movl $.l248_0, %esi
    movl $4096, %ecx
    jmp fstatat
    .section .rodata
.l248_0:
    .zero 1
    .balign 4

__xstat:
    movl $-100, %edi
    xorl %ecx, %ecx
    jmp fstatat

__lxstat:
    movl $-100, %edi
    movl $256, %ecx
    jmp fstatat

__fxstat:
    movl %esi, %edi
    movl $.l251_0, %esi
    movl $4096, %ecx
    jmp fstatat
    .section .rodata
.l251_0:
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
    movl $256, %ecx
    jmp fstatat

fstat64:
    movq %rsi, %rdx
    movl $.l254_0, %esi
    movl $4096, %ecx
    jmp fstatat
    .section .rodata
.l254_0:
    .zero 1
    .balign 4

isatty:
    subq $264, %rsp
    leaq 8(%rsp), %rcx
    movl $.l255_0, %esi
    movl $4096, %edx
    callq __lasm_statx
    movl %eax, %ecx
    xorl %eax, %eax
    testl %ecx, %ecx
    js .l255_1
    movzwl 36(%rsp), %ecx
    andl $61440, %ecx
    movl $1, %eax
    cmpl $8192, %ecx
    je .l255_1
    movl $25, __lasm_errno(%rip)
    xorl %eax, %eax
.l255_1:
    addq $264, %rsp
    retq
    .section .rodata
.l255_0:
    .zero 1
    .balign 4

fdopendir:
    pushq %rbx
    movl %edi, %ebx
    movl $2072, %edi
    callq malloc
    testq %rax, %rax
    je .l256_0
    movl %ebx, (%rax)
    xorl %ecx, %ecx
    movq %rcx, 16(%rax)
    movq %rcx, 4(%rax)
.l256_0:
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
    js .l257_0
    movl %eax, %ebp
    movl $2072, %edi
    callq malloc
    testq %rax, %rax
    je .l257_1
    movq %rax, %rbx
    movl %ebp, (%rax)
    xorl %eax, %eax
    movq %rax, 16(%rbx)
    movq %rax, 4(%rbx)
    jmp .l257_0
.l257_1:
    movl %ebp, %edi
    callq close
    xorl %ebx, %ebx
.l257_0:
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
    jl .l260_0
    movl $0, 4(%r8)
    movslq (%r8), %rdi
    leaq 24(%r8), %rsi
    movl $217, %eax
    movl $2048, %edx
    syscall
    cmpq $-4095, %rax
    jb .l260_1
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movl $-1, 8(%r8)
    jmp .l260_2
.l260_1:
    movl %eax, 8(%r8)
    testl %eax, %eax
    jle .l260_2
    movl 4(%r8), %eax
.l260_0:
    movslq %eax, %rcx
    leaq (%r8,%rcx), %rax
    addq $24, %rax
    movzwl 16(%rax), %edx
    addl %edx, %ecx
    movl %ecx, 4(%r8)
    movq 8(%rax), %rcx
    movq %rcx, 16(%r8)
    retq
.l260_2:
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
    je .l266_0
    movq %rax, %rbp
    movq %rbx, 8(%rsp)
    xorl %r15d, %r15d
    xorl %eax, %eax
    movq %rax, (%rsp)
    xorl %r14d, %r14d
.l266_1:
    movq %rbp, %rdi
    callq readdir64
    testq %rax, %rax
    je .l266_2
    movq %rax, %rbx
    testq %r13, %r13
    je .l266_3
    movq %rbx, %rdi
    callq *%r13
    testl %eax, %eax
    je .l266_1
.l266_3:
    movl %r14d, %eax
    cmpq %rax, %r15
    jne .l266_4
    leal (%r14,%r14), %r12d
    testl %r14d, %r14d
    movl $16, %eax
    cmovel %eax, %r12d
    movslq %r12d, %rsi
    shlq $3, %rsi
    movq (%rsp), %rdi
    callq realloc
    movq %rax, %r14
    jmp .l266_5
.l266_4:
    movq %r14, %r12
    movq (%rsp), %r14
.l266_5:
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
    jmp .l266_1
.l266_2:
    movl (%rbp), %ebx
    movq %rbp, %rdi
    callq free
    movl %ebx, %edi
    callq close
    movq 8(%rsp), %rcx
    testq %rcx, %rcx
    movq (%rsp), %rbx
    je .l266_6
    movl %r15d, %esi
    movl $8, %edx
    movq %rbx, %rdi
    callq qsort
.l266_6:
    movq 16(%rsp), %rax
    movq %rbx, (%rax)
    jmp .l266_7
.l266_0:
    movl $-1, %r15d
.l266_7:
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
    js .l269_0
    movslq %ebp, %rdx
    subq %rdx, %rcx
    cmpq $6, %rcx
    jl .l269_0
    leaq (%rbx,%rcx), %rdx
    leaq (%rbx,%rcx), %rax
    addq $-6, %rax
    movq $-6, %rcx
.l269_1:
    cmpb $88, (%rdx,%rcx)
    jne .l269_2
    incq %rcx
    jne .l269_1
    jmp .l269_0
.l269_2:
    xorl %eax, %eax
.l269_0:
    addq $8, %rsp
    popq %rbx
    popq %rbp
    retq

__lasm_letters:
    imull $1664525, __lasm_name_seed(%rip), %ecx
    addl $1013904223, %ecx
    movl %ecx, __lasm_name_seed(%rip)
    xorl %eax, %eax
.l270_0:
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
    jne .l270_0
    retq

mkostemps:
    pushq %r15
    pushq %r14
    pushq %rbx
    movl %edx, %ebx
    movq %rdi, %r14
    callq __lasm_unique
    testq %rax, %rax
    je .l271_0
    movq %rax, %r15
    orl $194, %ebx
.l271_1:
    movq %r15, %rdi
    callq __lasm_letters
    movl $-100, %edi
    movq %r14, %rsi
    movl %ebx, %edx
    movl $384, %ecx
    callq __lasm_openat
    testl %eax, %eax
    jns .l271_2
    cmpl $17, __lasm_errno(%rip)
    je .l271_1
    jmp .l271_2
.l271_0:
    movl $22, __lasm_errno(%rip)
    movl $-1, %eax
.l271_2:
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
    je .l276_0
    movq %rax, %r14
.l276_1:
    movq %r14, %rdi
    callq __lasm_letters
    movl $258, %eax
    movl $448, %edx
    movq $-100, %rdi
    movq %rbx, %rsi
    syscall
    cmpq $-4095, %rax
    jb .l276_2
    negl %eax
    movl %eax, __lasm_errno(%rip)
    jmp .l276_3
.l276_2:
    testl %eax, %eax
    je .l276_4
    movl __lasm_errno(%rip), %eax
.l276_3:
    cmpl $17, %eax
    je .l276_1
    jmp .l276_5
.l276_0:
    movl $22, __lasm_errno(%rip)
.l276_5:
    xorl %ebx, %ebx
.l276_4:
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
.l277_0:
    movl $.l277_1, %esi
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
    jae .l277_2
    testl %eax, %eax
    je .l277_0
    jmp .l277_3
.l277_2:
    negl %eax
    movl %eax, __lasm_errno(%rip)
.l277_3:
    movq %rbx, %rax
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq
    .section .rodata
    .balign 16
.l277_1:
    .asciz "/tmp/fileXXXXXX"
    .balign 4

tmpfile:
    pushq %rbp
    pushq %rbx
    subq $24, %rsp
    movaps .l278_0(%rip), %xmm0
    movq %rsp, %rdi
    movaps %xmm0, (%rdi)
    xorl %ebx, %ebx
    xorl %esi, %esi
    xorl %edx, %edx
    callq mkostemps
    testl %eax, %eax
    js .l278_1
    movl %eax, %ebp
    movq %rsp, %rdi
    callq unlink
    movl $.l278_2, %esi
    movl %ebp, %edi
    callq fdopen
    movq %rax, %rbx
.l278_1:
    movq %rbx, %rax
    addq $24, %rsp
    popq %rbx
    popq %rbp
    retq
    .section .rodata
    .balign 16
.l278_0:
    .asciz "/tmp/fileXXXXXX"
.l278_2:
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
    jl .l282_0
    movl (%rdi), %eax
.l282_1:
    testl %eax, %eax
    jle .l282_2
    movl %eax, %ecx
    xorl %r8d, %r8d
    xorl %edx, %edx
.l282_3:
    movl 4(%rdi,%r8,4), %r9d
    imulq $1220703125, %r9, %r9
    addq %rdx, %r9
    movl %r9d, 4(%rdi,%r8,4)
    movq %r9, %rdx
    shrq $32, %rdx
    incq %r8
    cmpq %r8, %rcx
    jne .l282_3
    shrq $32, %r9
    je .l282_2
    incl %eax
    movl %eax, (%rdi)
    movl %edx, 4(%rdi,%rcx,4)
.l282_2:
    leal -13(%rsi), %ecx
    cmpl $25, %esi
    movl %ecx, %esi
    jg .l282_1
    jmp .l282_4
.l282_0:
    movl %esi, %ecx
.l282_4:
    testl %ecx, %ecx
    je .l282_5
    movl $1, %eax
.l282_6:
    leal (%rax,%rax,4), %eax
    decl %ecx
    jne .l282_6
    movl %eax, %ecx
    jmp .l282_7
.l282_5:
    movl $1, %ecx
.l282_7:
    movl (%rdi), %eax
    testl %eax, %eax
    jle .l282_8
    xorl %esi, %esi
    xorl %edx, %edx
.l282_9:
    movl 4(%rdi,%rsi,4), %r8d
    imulq %rcx, %r8
    addq %rdx, %r8
    movl %r8d, 4(%rdi,%rsi,4)
    movq %r8, %rdx
    shrq $32, %rdx
    incq %rsi
    cmpq %rsi, %rax
    jne .l282_9
    shrq $32, %r8
    je .l282_8
    leal 1(%rax), %ecx
    movl %ecx, (%rdi)
    movl %edx, 4(%rdi,%rax,4)
.l282_8:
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
    js .l283_0
    andl $-32, %ecx
    movl %esi, %eax
    subl %ecx, %eax
    movl $32, %edx
    subl %eax, %edx
    movslq %r8d, %r10
.l283_1:
    movq %r9, %r11
    movl 4(%rdi,%r9,4), %ebx
    movl %eax, %ecx
    shll %cl, %ebx
    addq $-1, %r9
    setb %cl
    xorl %ebp, %ebp
    testl %eax, %eax
    je .l283_2
    testb %cl, %cl
    je .l283_2
    movl 4(%rdi,%r9,4), %ebp
    movl %edx, %ecx
    shrl %cl, %ebp
.l283_2:
    orl %ebx, %ebp
    leaq (%r11,%r10), %rcx
    movl %ebp, 4(%rdi,%rcx,4)
    testq %r11, %r11
    jg .l283_1
.l283_0:
    cmpl $32, %esi
    jl .l283_3
    movl %r8d, %eax
    xorl %ecx, %ecx
.l283_4:
    movl $0, 4(%rdi,%rcx,4)
    incq %rcx
    cmpq %rcx, %rax
    jne .l283_4
.l283_3:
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
    subq $56, %rsp
    movl %r9d, 36(%rsp)
    movq %r8, %rbx
    movq %rcx, 40(%rsp)
    movl %edx, %ebp
    movq %rsi, %r13
    movq %rdi, %r12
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
    js .l284_0
    movq %r13, %rdi
    movl %edx, %esi
    jmp .l284_1
.l284_0:
    movl %edx, %esi
    negl %esi
    movq %r12, %rdi
.l284_1:
    movl %edx, %r14d
    callq __lasm_raise
    addl %ebp, %r14d
    movl (%r12), %ecx
    movl (%r13), %eax
    cmpl %eax, %ecx
    cmovgl %ecx, %eax
    movl %r14d, %ebp
.l284_2:
    leal 1(%rcx), %edx
    movl %edx, (%r12)
    movslq %ecx, %rcx
    movl $0, 4(%r12,%rcx,4)
    movl (%r12), %ecx
    cmpl %eax, %ecx
    jle .l284_2
    jmp .l284_3
.l284_4:
    leal 1(%rcx), %edx
    movl %edx, (%r13)
    movslq %ecx, %rcx
    movl $0, 4(%r13,%rcx,4)
.l284_3:
    movl (%r13), %ecx
    cmpl %eax, %ecx
    jle .l284_4
    leal 1(%rax), %ecx
    testl %ecx, %ecx
    movl $1, %edx
    cmovlel %ecx, %edx
    decl %edx
    movl %edx, 24(%rsp)
    leaq -1(%rcx), %rsi
    movl %ecx, %edx
.l284_5:
    cmpl $2, %edx
    jl .l284_6
    movl %esi, %edi
    shlq $2, %rdi
    movl 4(%r12,%rdi), %r8d
    decl %edx
    decq %rsi
    cmpl 4(%r13,%rdi), %r8d
    je .l284_5
    jmp .l284_7
.l284_6:
    movl 24(%rsp), %edx
.l284_7:
    movslq %edx, %rsi
    movl 4(%r12,%rsi,4), %edx
    movl 4(%r13,%rsi,4), %esi
    testl %eax, %eax
    js .l284_8
    xorl %r8d, %r8d
    xorl %r10d, %r10d
    xorl %r9d, %r9d
.l284_9:
    movl 4(%r12,%r8,4), %r11d
    cmpl %esi, %edx
    jb .l284_10
    movl 4(%r13,%r8,4), %edi
    movl %r9d, %r9d
    addq %rdi, %r9
    subq %r9, %r11
    movq %r11, %r9
    shrq $63, %r9
.l284_10:
    leal (%r10,%r11,2), %edi
    movl %edi, 4(%r12,%r8,4)
    shrl $31, %r11d
    incq %r8
    movl %r11d, %r10d
    cmpq %r8, %rcx
    jne .l284_9
.l284_8:
    cmpl %esi, %edx
    jae .l284_11
    leaq -1(%rcx), %rsi
    movl %ecx, %edx
.l284_12:
    cmpl $2, %edx
    jl .l284_13
    movl %esi, %edi
    shlq $2, %rdi
    movl 4(%r12,%rdi), %r8d
    decl %edx
    decq %rsi
    cmpl 4(%r13,%rdi), %r8d
    je .l284_12
    jmp .l284_14
.l284_13:
    movl 24(%rsp), %edx
.l284_14:
    testl %eax, %eax
    js .l284_15
    movslq %edx, %rsi
    movl 4(%r12,%rsi,4), %edx
    movl 4(%r13,%rsi,4), %esi
    xorl %r8d, %r8d
    xorl %r10d, %r10d
    xorl %r9d, %r9d
.l284_16:
    movl 4(%r12,%r8,4), %r11d
    cmpl %esi, %edx
    jb .l284_17
    movl 4(%r13,%r8,4), %edi
    movl %r9d, %r9d
    addq %rdi, %r9
    subq %r9, %r11
    movq %r11, %r9
    shrq $63, %r9
.l284_17:
    leal (%r10,%r11,2), %edi
    movl %edi, 4(%r12,%r8,4)
    shrl $31, %r11d
    incq %r8
    movl %r11d, %r10d
    cmpq %r8, %rcx
    jne .l284_16
.l284_15:
    decl %ebp
.l284_11:
    xorps %xmm0, %xmm0
    movups %xmm0, (%rbx)
    movq 40(%rsp), %rsi
    leaq 4(%rsi), %r10
    movl 4(%rsi), %edi
    xorl %edx, %edx
    movl %ebp, 32(%rsp)
    movl %ebp, %r9d
    subl %edi, %r9d
    cmovgel %edx, %r9d
    addl (%rsi), %r9d
    js .l284_18
    movq %r10, 48(%rsp)
    movl %edi, 28(%rsp)
    je .l284_19
    leaq -1(%rcx), %r10
    movl $1, %esi
    xorl %r11d, %r11d
.l284_20:
    movl 8(%rbx), %edx
    shldl $1, %edx, 12(%rbx)
    movl (%rbx), %edi
    movl 4(%rbx), %r8d
    shldl $1, %r8d, %edx
    movl %edx, 8(%rbx)
    shldl $1, %edi, %r8d
    movl %r8d, 4(%rbx)
    leal (%rsi,%rdi,2), %edx
    movl %edx, (%rbx)
    movq %r10, %rsi
    movl %ecx, %edx
.l284_21:
    cmpl $2, %edx
    jl .l284_22
    movl %esi, %edi
    shlq $2, %rdi
    movl 4(%r12,%rdi), %r8d
    decl %edx
    decq %rsi
    cmpl 4(%r13,%rdi), %r8d
    je .l284_21
    jmp .l284_23
.l284_22:
    movl 24(%rsp), %edx
.l284_23:
    movslq %edx, %rdx
    movl 4(%r12,%rdx,4), %ebp
    movl 4(%r13,%rdx,4), %edx
    cmpl %edx, %ebp
    setae 19(%rsp)
    testl %eax, %eax
    js .l284_24
    xorl %esi, %esi
    xorl %edi, %edi
    xorl %r14d, %r14d
.l284_25:
    movl 4(%r12,%rsi,4), %r15d
    cmpl %edx, %ebp
    jb .l284_26
    movl 4(%r13,%rsi,4), %r8d
    movl %r14d, %r14d
    addq %r8, %r14
    subq %r14, %r15
    movq %r15, %r14
    shrq $63, %r14
.l284_26:
    leal (%rdi,%r15,2), %edi
    movl %edi, 4(%r12,%rsi,4)
    shrl $31, %r15d
    incq %rsi
    movl %r15d, %edi
    cmpq %rsi, %rcx
    jne .l284_25
.l284_24:
    xorl %esi, %esi
    cmpl %edx, %ebp
    setae %sil
    incl %r11d
    cmpl %r9d, %r11d
    jl .l284_20
    jmp .l284_27
.l284_18:
    movl $34, __lasm_errno(%rip)
    movl $8388608, %eax
    movl %eax, 12(%rsp)
    movl %eax, 20(%rsp)
    movss 12(%rsp), %xmm0
    mulss 20(%rsp), %xmm0
    movss %xmm0, 12(%rsp)
    xorl %eax, %eax
    cmpl $0, 36(%rsp)
    setg %al
    movl %eax, (%rbx)
    jmp .l284_28
.l284_19:
    movb $1, 19(%rsp)
.l284_27:
    leaq -1(%rcx), %rsi
    movl %ecx, %edx
.l284_29:
    cmpl $2, %edx
    jl .l284_30
    movl %esi, %edi
    shlq $2, %rdi
    movl 4(%r12,%rdi), %r9d
    decl %edx
    decq %rsi
    cmpl 4(%r13,%rdi), %r9d
    je .l284_29
    jmp .l284_31
.l284_30:
    movl 24(%rsp), %edx
.l284_31:
    movslq %edx, %rdx
    movl 4(%r12,%rdx,4), %edi
    movl 4(%r13,%rdx,4), %r9d
    cmpl %r9d, %edi
    setae %r10b
    testl %eax, %eax
    js .l284_32
    xorl %edx, %edx
    xorl %r11d, %r11d
    xorl %esi, %esi
.l284_33:
    movl 4(%r12,%rdx,4), %r14d
    cmpl %r9d, %edi
    jb .l284_34
    movl 4(%r13,%rdx,4), %r15d
    movl %esi, %esi
    addq %r15, %rsi
    subq %rsi, %r14
    movq %r14, %rsi
    shrq $63, %rsi
.l284_34:
    leal (%r11,%r14,2), %r11d
    movl %r11d, 4(%r12,%rdx,4)
    shrl $31, %r14d
    incq %rdx
    movl %r14d, %r11d
    cmpq %rdx, %rcx
    jne .l284_33
    testl %eax, %eax
    js .l284_32
    xorl %eax, %eax
    cmpl %r9d, %edi
    setae %al
    xorl %edx, %edx
.l284_35:
    orl 4(%r12,%rdx,4), %eax
    incq %rdx
    cmpq %rdx, %rcx
    jne .l284_35
    testl %eax, %eax
    setne %r10b
.l284_32:
    movb 19(%rsp), %al
    movl %eax, %ebp
    orb %r10b, %bpl
    je .l284_36
    movl $1065353224, %ecx
    movl %ecx, 12(%rsp)
    movl %ecx, 20(%rsp)
    movss 12(%rsp), %xmm0
    mulss 20(%rsp), %xmm0
    movss %xmm0, 12(%rsp)
.l284_36:
    movl 36(%rsp), %r11d
    testl %r11d, %r11d
    movq 40(%rsp), %r8
    je .l284_37
    setg %cl
    testb %bpl, %cl
    jne .l284_38
    jmp .l284_39
.l284_37:
    testb %al, %al
    je .l284_39
    testb %r10b, %r10b
    jne .l284_38
    testb $1, (%rbx)
    je .l284_39
.l284_38:
    xorl %ecx, %ecx
.l284_40:
    incl (%rbx,%rcx,4)
    jne .l284_39
    leaq 1(%rcx), %rdx
    cmpq $3, %rcx
    movq %rdx, %rcx
    jne .l284_40
.l284_39:
    movl (%r8), %ecx
    leal -1(%rcx), %edx
    leal 30(%rcx), %esi
    testl %edx, %edx
    cmovnsl %edx, %esi
    sarl $5, %esi
    movslq %esi, %rsi
    movl (%rbx,%rsi,4), %esi
    btl %edx, %esi
    setae %dl
    xorb $1, %al
    orb %dl, %al
    jne .l284_41
    testl %r11d, %r11d
    jle .l284_42
    movl 32(%rsp), %eax
    movl 28(%rsp), %esi
    cmpl %esi, %eax
    jge .l284_43
    xorb %bpl, %r10b
    jne .l284_44
    jmp .l284_43
.l284_41:
    movl 32(%rsp), %eax
    movl 28(%rsp), %esi
    cmpl %esi, %eax
    setge %dl
    xorb $1, %bpl
    orb %dl, %bpl
    je .l284_44
    jmp .l284_43
.l284_42:
    cmpl %r9d, %edi
    setb %dl
    movl 32(%rsp), %eax
    movl 28(%rsp), %esi
    cmpl %esi, %eax
    jge .l284_43
    andb %dl, %bpl
    je .l284_43
.l284_44:
    movl $34, __lasm_errno(%rip)
    movl $8388608, %ecx
    movl %ecx, 12(%rsp)
    movl %ecx, 20(%rsp)
    movss 12(%rsp), %xmm0
    mulss 20(%rsp), %xmm0
    movss %xmm0, 12(%rsp)
    movl (%r8), %ecx
.l284_43:
    leal 31(%rcx), %edx
    testl %ecx, %ecx
    cmovnsl %ecx, %edx
    sarl $5, %edx
    movslq %edx, %rdx
    movl (%rbx,%rdx,4), %edx
    btl %ecx, %edx
    movl %eax, %ecx
    adcl $0, %ecx
    cmpl 8(%r8), %ecx
    jle .l284_45
    movl $34, __lasm_errno(%rip)
    movl $2130706432, %eax
    movl %eax, 12(%rsp)
    movl %eax, 20(%rsp)
    movss 12(%rsp), %xmm0
    mulss 20(%rsp), %xmm0
    movss %xmm0, 12(%rsp)
    movl $2147483647, %eax
    testl %r11d, %r11d
    jns .l284_46
    leaq 8(%r8), %r10
    xorl %eax, %eax
    movl $-1, %edx
    xorl %esi, %esi
.l284_47:
    movl (%r8), %ecx
    addq %rsi, %rcx
    movl $-1, %edi
    shll %cl, %edi
    cmpl $32, %ecx
    notl %edi
    cmovgel %edx, %edi
    testl %ecx, %ecx
    cmovlel %eax, %edi
    movl %edi, (%rbx)
    addq $-32, %rsi
    addq $4, %rbx
    cmpq $-128, %rsi
    jne .l284_47
    jmp .l284_28
.l284_45:
    cmpl %esi, %eax
    movq 48(%rsp), %r10
    jge .l284_46
.l284_28:
    movl (%r10), %eax
.l284_46:
    addq $56, %rsp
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
    subq $10456, %rsp
    movl $0, (%rcx)
    movq %rdi, 32(%rcx)
    cmpq %rsi, %rdi
    jae .l285_0
    xorl %r15d, %r15d
    cmpb $45, (%rdi)
    sete %r15b
    movl %r15d, 4(%rcx)
    movzbl (%rdi), %eax
    cmpl $43, %eax
    je .l285_1
    cmpl $45, %eax
    jne .l285_2
.l285_1:
    incq %rdi
    jmp .l285_2
.l285_0:
    movl $0, 4(%rcx)
    xorl %r15d, %r15d
.l285_2:
    movq %rdi, %rax
    subq %rsi, %rax
    movq %rsi, %r14
    cmovaq %rdi, %r14
    movl %r14d, %ebx
    subl %edi, %ebx
    movb $105, %r9b
    xorl %r8d, %r8d
.l285_3:
    leaq (%rdi,%r8), %r10
    cmpq %rsi, %r10
    jae .l285_4
    movzbl (%r10), %r10d
    leal -65(%r10), %r11d
    leal 32(%r10), %ebp
    cmpl $26, %r11d
    cmovael %r10d, %ebp
    movsbl %r9b, %r9d
    cmpl %r9d, %ebp
    jne .l285_5
    movb .l285_6+1(%r8), %r9b
    incq %r8
    cmpq $8, %r8
    jne .l285_3
    movl $2, (%rcx)
    jmp .l285_7
.l285_4:
    movl %ebx, %r8d
.l285_5:
    cmpl $2, %r8d
    jbe .l285_8
    movl $2, (%rcx)
    movl $3, %eax
    cmpl $8, %r8d
    jne .l285_9
.l285_7:
    movl $8, %eax
.l285_9:
    addq %rax, %rdi
    movq %rdi, 32(%rcx)
.l285_10:
    addq $10456, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l285_8:
    subq %rdi, %r14
    movb $110, %r9b
    xorl %r8d, %r8d
.l285_11:
    cmpq %r8, %r14
    je .l285_12
    movzbl (%rdi,%r8), %r10d
    leal -65(%r10), %r11d
    leal 32(%r10), %ebp
    cmpl $26, %r11d
    cmovael %r10d, %ebp
    movsbl %r9b, %r9d
    cmpl %r9d, %ebp
    jne .l285_13
    movb .l285_14+1(%r8), %r9b
    incq %r8
    cmpq $3, %r8
    jne .l285_11
    jmp .l285_15
.l285_13:
    movl %r8d, %ebx
.l285_12:
    cmpl $3, %ebx
    jne .l285_16
.l285_15:
    movl $3, (%rcx)
    movq $0, 12(%rcx)
    leaq 3(%rdi), %rdx
    movq %rdx, 32(%rcx)
    cmpq %rsi, %rdx
    jae .l285_10
    cmpb $40, (%rdx)
    jne .l285_10
    leaq 4(%rdi), %r8
    cmpq %rsi, %r8
    jae .l285_10
    addq $4, %rax
    movb $1, %dl
    movl $3, %ebx
.l285_17:
    movzbl 1(%rdi,%rbx), %r9d
    cmpl $95, %r9d
    je .l285_18
    leal -48(%r9), %r10d
    cmpl $10, %r10d
    jb .l285_18
    leal -65(%r9), %r10d
    leal 32(%r9), %r11d
    cmpl $26, %r10d
    cmovael %r9d, %r11d
    addl $-97, %r11d
    cmpl $25, %r11d
    ja .l285_19
.l285_18:
    leaq (%rdi,%rbx), %rdx
    addq $2, %rdx
    cmpq %rsi, %rdx
    setb %dl
    leaq (%rax,%rbx), %r9
    incq %r9
    incq %rbx
    cmpq $3, %r9
    jne .l285_17
    jmp .l285_10
.l285_16:
    cmpq %rsi, %rdi
    movq %rcx, 16(%rsp)
    movq %rdx, 24(%rsp)
    movl %r15d, 44(%rsp)
    jae .l285_20
    cmpb $48, (%rdi)
    jne .l285_20
    leaq 1(%rdi), %r8
    xorl %r9d, %r9d
    movl $0, %eax
    cmpq %rsi, %r8
    jae .l285_21
    movzbl (%r8), %eax
.l285_21:
    leal -65(%rax), %ecx
    leal 32(%rax), %r8d
    cmpl $26, %ecx
    cmovael %eax, %r8d
    cmpl $120, %r8d
    jne .l285_22
    leaq 2(%rdi), %rcx
    xorl %eax, %eax
    cmpq %rsi, %rcx
    jae .l285_23
    xorl %ecx, %ecx
    cmpb $46, 2(%rdi)
    sete %cl
    addq %rdi, %rcx
    addq $2, %rcx
    cmpq %rsi, %rcx
    jae .l285_23
    movzbl (%rcx), %eax
    leal -48(%rax), %r9d
    cmpl $10, %r9d
    jb .l285_24
.l285_23:
    leal -65(%rax), %ecx
    leal 32(%rax), %r8d
    cmpl $26, %ecx
    cmovael %eax, %r8d
    leal -97(%r8), %eax
    addl $-87, %r8d
    cmpl $6, %eax
    movl $-1, %r9d
    cmovbl %r8d, %r9d
.l285_24:
    notl %r9d
    shrl $31, %r9d
    leaq (%rdi,%r9,2), %rdi
    jmp .l285_22
.l285_20:
    xorl %r9d, %r9d
.l285_22:
    movq %r9, 32(%rsp)
    testl %r9d, %r9d
    movl $10, %eax
    movl $16, %r9d
    cmovel %eax, %r9d
    movl $1000000000, %eax
    movl $268435456, %r10d
    cmovel %eax, %r10d
    movl $0, 48(%rsp)
    movl $1, %ebp
    xorl %eax, %eax
    xorl %r8d, %r8d
    xorl %r12d, %r12d
    xorl %r13d, %r13d
    xorl %r11d, %r11d
    xorl %r14d, %r14d
.l285_25:
    cmpq %rsi, %rdi
    jae .l285_26
    movzbl (%rdi), %ecx
    testl %r11d, %r11d
    setne %r15b
    cmpl $46, %ecx
    jne .l285_27
    testl %r11d, %r11d
    jne .l285_27
    movl %r13d, %ecx
    movl $1, %r11d
    jmp .l285_28
.l285_26:
    testl %r11d, %r11d
    setne %r15b
    xorl %ecx, %ecx
.l285_29:
    cmpl $0, 32(%rsp)
    je .l285_30
    leal -65(%rcx), %ebx
    leal 32(%rcx), %edx
    cmpl $26, %ebx
    cmovael %ecx, %edx
    leal -97(%rdx), %ecx
    cmpl $5, %ecx
    ja .l285_30
    addl $-87, %edx
.l285_31:
    leal 1(%r13), %ecx
    orl %edx, %r13d
    movl %ecx, %r13d
    movl $0, %ebx
    cmovel %ebx, %r13d
    cmpl $11571, %r13d
    jl .l285_32
    orl %r8d, %edx
    xorb $1, %r15b
    movzbl %r15b, %r8d
    addl %r8d, %eax
    movl $1, %r14d
    movl %edx, %r8d
    jmp .l285_28
.l285_32:
    subl %r11d, %eax
    imull %r9d, %r12d
    addl %r12d, %edx
    imull %r9d, %ebp
    movl $1, %r14d
    cmpl %r10d, %ebp
    jne .l285_33
    movl %edx, %r14d
    movl 48(%rsp), %ecx
    testl %ecx, %ecx
    jle .l285_34
    xorl %r15d, %r15d
.l285_35:
    movl 52(%rsp,%r15,4), %edx
    imulq %r10, %rdx
    addq %r14, %rdx
    movl %edx, 52(%rsp,%r15,4)
    shrq $32, %rdx
    incq %r15
    movq %rdx, %r14
    cmpq %r15, %rcx
    jne .l285_35
    jmp .l285_36
.l285_27:
    leal -48(%rcx), %edx
    cmpl $10, %edx
    jae .l285_29
    jmp .l285_31
.l285_33:
    movl %edx, %r12d
    movl %r13d, %ecx
    jmp .l285_28
.l285_34:
    movq %r14, %rdx
.l285_36:
    movl $1, %ebp
    xorl %r12d, %r12d
    testq %rdx, %rdx
    je .l285_37
    leal 1(%rcx), %ebx
    movl %ebx, 48(%rsp)
    movslq %ecx, %rcx
    movl %edx, 52(%rsp,%rcx,4)
.l285_37:
    movl %r13d, %ecx
    movl $1, %r14d
.l285_28:
    incq %rdi
    movl %ecx, %r13d
    jmp .l285_25
.l285_30:
    testl %r14d, %r14d
    movq 32(%rsp), %r14
    je .l285_10
    cmpl $1, %ebp
    je .l285_38
    movl %r12d, %r10d
    movl 48(%rsp), %ecx
    testl %ecx, %ecx
    jle .l285_39
    movl %ebp, %r9d
    xorl %r11d, %r11d
.l285_40:
    movl 52(%rsp,%r11,4), %edx
    imulq %r9, %rdx
    addq %r10, %rdx
    movl %edx, 52(%rsp,%r11,4)
    shrq $32, %rdx
    incq %r11
    movq %rdx, %r10
    cmpq %r11, %rcx
    jne .l285_40
    jmp .l285_41
.l285_39:
    movq %r10, %rdx
.l285_41:
    testq %rdx, %rdx
    je .l285_38
    leal 1(%rcx), %r9d
    movl %r9d, 48(%rsp)
    movslq %ecx, %rcx
    movl %edx, 52(%rsp,%rcx,4)
.l285_38:
    testl %r8d, %r8d
    je .l285_42
    testl %r14d, %r14d
    movl $10, %ecx
    movl $16, %r8d
    cmoveq %rcx, %r8
    movl 48(%rsp), %ecx
    testl %ecx, %ecx
    movq 16(%rsp), %rbx
    movl $1, %edx
    jle .l285_43
    xorl %r9d, %r9d
.l285_44:
    movl 52(%rsp,%r9,4), %r10d
    imulq %r8, %r10
    addq %rdx, %r10
    movl %r10d, 52(%rsp,%r9,4)
    movq %r10, %rdx
    shrq $32, %rdx
    incq %r9
    cmpq %r9, %rcx
    jne .l285_44
    shrq $32, %r10
    je .l285_45
.l285_43:
    leal 1(%rcx), %r8d
    movl %r8d, 48(%rsp)
    movslq %ecx, %rcx
    movl %edx, 52(%rsp,%rcx,4)
.l285_45:
    decl %eax
    jmp .l285_46
.l285_42:
    movq 16(%rsp), %rbx
.l285_46:
    xorl %ebp, %ebp
    movq %rdi, 32(%rbx)
    movl $0, %ecx
    cmpq %rsi, %rdi
    jae .l285_47
    movzbl (%rdi), %ecx
.l285_47:
    leal -65(%rcx), %edx
    leal 32(%rcx), %r8d
    cmpl $26, %edx
    cmovael %ecx, %r8d
    testl %r14d, %r14d
    movl $101, %ecx
    movl $112, %edx
    cmovel %ecx, %edx
    cmpl %edx, %r8d
    jne .l285_48
    leaq 1(%rdi), %r9
    xorl %r8d, %r8d
    cmpq %rsi, %r9
    jae .l285_49
    movzbl (%r9), %ecx
    cmpl $45, %ecx
    je .l285_50
    cmpl $43, %ecx
    jne .l285_49
.l285_50:
    cmpb $45, %cl
    sete %dl
    addq $2, %rdi
    movq %rdi, %r9
    jmp .l285_51
.l285_49:
    xorl %edx, %edx
.l285_51:
    cmpq %rsi, %r9
    jae .l285_52
    movzbl (%r9), %r10d
    leal -58(%r10), %edi
    xorl %r8d, %r8d
    cmpl $-10, %edi
    jb .l285_53
    movq %r9, %rcx
    notq %rcx
    addq %rsi, %rcx
    xorl %r8d, %r8d
.l285_54:
    movl %r8d, %r11d
    cmpl $100000000, %r8d
    leal (%r11,%r11,4), %r8d
    movsbl %r10b, %r10d
    leal -48(%r10,%r8,2), %r8d
    cmovgel %r11d, %r8d
    testq %rcx, %rcx
    je .l285_55
    incq %r9
    movzbl (%r9), %r10d
    movl %r10d, %r11d
    addl $-48, %r11d
    decq %rcx
    cmpl $9, %r11d
    jbe .l285_54
.l285_53:
    movq %r9, %rsi
    cmpl $-10, %edi
    jb .l285_52
.l285_55:
    movq %rsi, 32(%rbx)
.l285_52:
    movl %r8d, %ebp
    negl %ebp
    testb %dl, %dl
    cmovel %r8d, %ebp
.l285_48:
    movl $1, (%rbx)
    movq 24(%rsp), %rcx
    movl 4(%rcx), %ecx
    movl %ecx, 8(%rbx)
    xorps %xmm0, %xmm0
    movups %xmm0, 12(%rbx)
    cmpl $0, 48(%rsp)
    je .l285_10
    leal (,%rax,4), %ecx
    testl %r14d, %r14d
    cmovel %eax, %ecx
    movl %ebp, %eax
    addl %ecx, %ebp
    movq %r14, %rdx
    leal 3(%rax,%rcx), %r14d
    cmovnsl %ebp, %r14d
    sarl $2, %r14d
    testl %edx, %edx
    movabsq $4294967297, %rax
    movq %rax, 5252(%rsp)
    cmovel %ebp, %r14d
    addl %r13d, %r14d
    callq __lasm_rounding
    movl %eax, %r12d
    testl %eax, %eax
    je .l285_56
    cmpl $3, %r12d
    movq 24(%rsp), %rbx
    jne .l285_57
    movl $-1, %r12d
    jmp .l285_58
.l285_56:
    movq 24(%rsp), %rbx
    jmp .l285_58
.l285_57:
    cmpl $1, %r12d
    sete %al
    movl 44(%rsp), %ecx
    xorb %al, %cl
    movzbl %cl, %r12d
    negl %r12d
    orl $1, %r12d
.l285_58:
    movq 16(%rsp), %rax
    leaq 12(%rax), %r15
    movslq 8(%rbx), %rax
    imulq $1431655766, %rax, %rax
    movq %rax, %rcx
    shrq $63, %rcx
    shrq $32, %rax
    addl %ecx, %eax
    cmpl %eax, %r14d
    jle .l285_59
    movl $34, __lasm_errno(%rip)
    movl $2130706432, %eax
    movl %eax, 8(%rsp)
    movl %eax, 12(%rsp)
    movss 8(%rsp), %xmm0
    mulss 12(%rsp), %xmm0
    movss %xmm0, 8(%rsp)
    movl $2147483647, %eax
    testl %r12d, %r12d
    movq 16(%rsp), %r8
    jns .l285_60
    xorl %eax, %eax
    movl $-1, %edx
    xorl %esi, %esi
.l285_61:
    movl (%rbx), %ecx
    addq %rsi, %rcx
    movl $-1, %edi
    shll %cl, %edi
    cmpl $32, %ecx
    notl %edi
    cmovgel %edx, %edi
    testl %ecx, %ecx
    cmovlel %eax, %edi
    movl %edi, (%r15)
    addq $-32, %rsi
    addq $4, %r15
    cmpq $-128, %rsi
    jne .l285_61
    movl 8(%rbx), %eax
    jmp .l285_60
.l285_59:
    movslq 4(%rbx), %rax
    imulq $1431655766, %rax, %rax
    movq %rax, %rcx
    shrq $32, %rcx
    shrq $63, %rax
    addl %ecx, %eax
    addl $-20, %eax
    cmpl %eax, %r14d
    jge .l285_62
    movl $34, __lasm_errno(%rip)
    movl $8388608, %eax
    movl %eax, 8(%rsp)
    movl %eax, 12(%rsp)
    movss 8(%rsp), %xmm0
    mulss 12(%rsp), %xmm0
    movss %xmm0, 8(%rsp)
    xorl %eax, %eax
    testl %r12d, %r12d
    setg %al
    movl %eax, (%r15)
    movl 4(%rbx), %eax
    jmp .l285_63
.l285_62:
    cmpl $0, 32(%rsp)
    jne .l285_64
    testl %ebp, %ebp
    je .l285_64
    leaq 48(%rsp), %rax
    leaq 5252(%rsp), %rdi
    cmovgq %rax, %rdi
    movl %ebp, %esi
    negl %esi
    cmovsl %ebp, %esi
    callq __lasm_fives
.l285_64:
    leaq 48(%rsp), %rdi
    leaq 5252(%rsp), %rsi
    movl %ebp, %edx
    movq %rbx, %rcx
    movq %r15, %r8
    movl %r12d, %r9d
    callq __lasm_round
.l285_63:
    movq 16(%rsp), %r8
.l285_60:
    movl %eax, 8(%r8)
    jmp .l285_10
.l285_19:
    cmpl $41, %r9d
    setne %al
    notb %dl
    orb %al, %dl
    testb $1, %dl
    jne .l285_10
    movl $10, %esi
    cmpq $4, %rbx
    jb .l285_65
    cmpb $48, (%r8)
    jne .l285_65
    xorl %eax, %eax
    cmpq $4, %rbx
    je .l285_66
    movzbl 5(%rdi), %eax
.l285_66:
    leal -65(%rax), %edx
    leal 32(%rax), %esi
    cmpl $26, %edx
    cmovael %eax, %esi
    xorl %eax, %eax
    cmpl $120, %esi
    sete %al
    leal 8(,%rax,8), %esi
    leaq 1(%r8,%rax), %r8
    jne .l285_65
    incq %rax
    movq %rbx, %rdx
    subq %rax, %rdx
    cmpq $3, %rdx
    je .l285_67
.l285_65:
    leaq (%rdi,%rbx), %r11
    incq %r11
    xorl %r10d, %r10d
    cmpq %r11, %r8
    jae .l285_68
    movl %esi, %r14d
    xorl %r9d, %r9d
.l285_69:
    movzbl (%r8), %edx
    leal -48(%rdx), %eax
    cmpl $10, %eax
    jb .l285_70
    leal -65(%rdx), %ebp
    leal 32(%rdx), %eax
    cmpl $26, %ebp
    cmovael %edx, %eax
    leal -97(%rax), %edx
    cmpl $5, %edx
    ja .l285_67
    addl $-87, %eax
.l285_70:
    cmpl %esi, %eax
    jae .l285_67
    movl %eax, %r15d
    movq %r15, %rax
    notq %rax
    xorl %edx, %edx
    divq %r14
    xorl %edx, %edx
    cmpq %rax, %r9
    seta %dl
    orl %edx, %r10d
    imulq %r14, %r9
    addq %r15, %r9
    incq %r8
    cmpq %r11, %r8
    jb .l285_69
    testl %r10d, %r10d
    je .l285_71
    movl $34, __lasm_errno(%rip)
    movq $-1, %r9
    jmp .l285_71
.l285_68:
    xorl %r9d, %r9d
.l285_71:
    movq %r9, 12(%rcx)
.l285_67:
    leaq (%rdi,%rbx), %rax
    addq $2, %rax
    movq %rax, 32(%rcx)
    jmp .l285_10
    .section .rodata
.l285_6:
    .asciz "infinity"
.l285_14:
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
.l286_0:
    movzbl 1(%r15), %edi
    incq %r15
    callq isspace
    testl %eax, %eax
    jne .l286_0
    movq %rsp, %r12
    movl $__lasm_formats, %edx
    movq %r15, %rdi
    movq $-1, %rsi
    movq %r12, %rcx
    callq __lasm_read
    movl (%r12), %ecx
    testq %rbx, %rbx
    je .l286_1
    testl %ecx, %ecx
    je .l286_2
    movq 32(%rsp), %r14
.l286_2:
    movq %r14, (%rbx)
.l286_1:
    movl $2139095040, %eax
    cmpl $1, %ecx
    jg .l286_3
    testl %ecx, %ecx
    je .l286_4
    cmpl $1, %ecx
    jne .l286_5
    movl 8(%rsp), %ecx
    cmpl $2147483647, %ecx
    je .l286_6
    shll $23, %ecx
    movl 12(%rsp), %eax
    addl %ecx, %eax
    addl $1056964608, %eax
    jmp .l286_6
.l286_3:
    cmpl $2, %ecx
    je .l286_6
    cmpl $3, %ecx
    jne .l286_5
    movl $4194303, %eax
    andl 12(%rsp), %eax
    orl $2143289344, %eax
    jmp .l286_6
.l286_5:
    xorl %eax, %eax
.l286_6:
    movl 4(%rsp), %ecx
    shll $31, %ecx
    orl %eax, %ecx
    movd %ecx, %xmm0
.l286_7:
    addq $40, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq
.l286_4:
    pxor %xmm0, %xmm0
    jmp .l286_7

strtod:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    subq $40, %rsp
    movq %rsi, %rbx
    movq %rdi, %r14
    leaq -1(%rdi), %r15
.l287_0:
    movzbl 1(%r15), %edi
    incq %r15
    callq isspace
    testl %eax, %eax
    jne .l287_0
    movq %rsp, %r12
    movl $__lasm_formats+12, %edx
    movq %r15, %rdi
    movq $-1, %rsi
    movq %r12, %rcx
    callq __lasm_read
    movl (%r12), %ecx
    testq %rbx, %rbx
    je .l287_1
    testl %ecx, %ecx
    je .l287_2
    movq 32(%rsp), %r14
.l287_2:
    movq %r14, (%rbx)
.l287_1:
    movabsq $9218868437227405312, %rax
    cmpl $1, %ecx
    jg .l287_3
    testl %ecx, %ecx
    je .l287_4
    cmpl $1, %ecx
    jne .l287_5
    movl 8(%rsp), %ecx
    cmpl $2147483647, %ecx
    je .l287_6
    addl $1022, %ecx
    shlq $52, %rcx
    addq 12(%rsp), %rcx
    movq %rcx, %rax
    jmp .l287_6
.l287_3:
    cmpl $2, %ecx
    je .l287_6
    cmpl $3, %ecx
    jne .l287_5
    movl 12(%rsp), %eax
    movl 16(%rsp), %ecx
    andl $524287, %ecx
    shlq $32, %rcx
    orq %rax, %rcx
    movabsq $9221120237041090560, %rax
    orq %rcx, %rax
    jmp .l287_6
.l287_5:
    xorl %eax, %eax
.l287_6:
    movl 4(%rsp), %ecx
    shlq $63, %rcx
    orq %rax, %rcx
    movq %rcx, %xmm0
.l287_7:
    addq $40, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq
.l287_4:
    pxor %xmm0, %xmm0
    jmp .l287_7

strtold:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    subq $56, %rsp
    movq %rsi, %rbx
    movq %rdi, %r14
    leaq -1(%rdi), %r15
.l288_0:
    movzbl 1(%r15), %edi
    incq %r15
    callq isspace
    testl %eax, %eax
    jne .l288_0
    leaq 16(%rsp), %r12
    movl $__lasm_formats+24, %edx
    movq %r15, %rdi
    movq $-1, %rsi
    movq %r12, %rcx
    callq __lasm_read
    movl (%r12), %eax
    testq %rbx, %rbx
    je .l288_1
    testl %eax, %eax
    je .l288_2
    movq 48(%rsp), %r14
.l288_2:
    movq %r14, (%rbx)
.l288_1:
    fldz
    testl %eax, %eax
    je .l288_3
    fstp %st(0)
    movl $0, 8(%rsp)
    movq $0, (%rsp)
    cmpl $3, %eax
    je .l288_4
    movl $-2147483648, %ecx
    cmpl $1, %eax
    jne .l288_5
    movl 24(%rsp), %eax
    cmpl $2147483647, %eax
    je .l288_5
    movl 28(%rsp), %ecx
    movl 32(%rsp), %edx
    movl %ecx, (%rsp)
    movl 36(%rsp), %ecx
    movl %ecx, %esi
    shll $31, %esi
    orl %edx, %esi
    movl %esi, 4(%rsp)
    shldl $1, %edx, %ecx
    addl %ecx, %eax
    addl $16382, %eax
    jmp .l288_6
.l288_4:
    movl 28(%rsp), %eax
    movl %eax, (%rsp)
    movl $-1073741824, %ecx
    orl 32(%rsp), %ecx
.l288_5:
    movl %ecx, 4(%rsp)
    movl $32767, %eax
.l288_6:
    movl 20(%rsp), %ecx
    shll $15, %ecx
    orl %eax, %ecx
    movl %ecx, 8(%rsp)
    fldt (%rsp)
.l288_3:
    addq $56, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq

nanf:
    xorl %eax, %eax
.l289_0:
    cmpb $0, (%rdi,%rax)
    leaq 1(%rax), %rax
    jne .l289_0
    movl $10, %ecx
    cmpq $1, %rax
    jne .l289_1
    movq %rdi, %rsi
    jmp .l289_2
.l289_1:
    cmpb $48, (%rdi)
    movq %rdi, %rsi
    jne .l289_2
    xorl %ecx, %ecx
    cmpq $2, %rax
    je .l289_3
    movzbl 1(%rdi), %ecx
.l289_3:
    leal -65(%rcx), %edx
    leal 32(%rcx), %esi
    cmpl $26, %edx
    cmovael %ecx, %esi
    xorl %edx, %edx
    cmpl $120, %esi
    sete %dl
    leal 8(,%rdx,8), %ecx
    leaq 1(%rdx,%rdi), %rsi
    jne .l289_2
    addq $2, %rdx
    cmpq %rax, %rdx
    jne .l289_2
    movss .l289_4(%rip), %xmm0
    retq
.l289_2:
    leaq (%rdi,%rax), %r9
    decq %r9
    xorl %r8d, %r8d
    cmpq %r9, %rsi
    jae .l289_5
    movl %ecx, %r10d
    movd .l289_4(%rip), %xmm0
    xorl %edi, %edi
.l289_6:
    movzbl (%rsi), %edx
    leal -48(%rdx), %eax
    cmpl $10, %eax
    jb .l289_7
    leal -65(%rdx), %r11d
    leal 32(%rdx), %eax
    cmpl $26, %r11d
    cmovael %edx, %eax
    leal -97(%rax), %edx
    cmpl $5, %edx
    ja .l289_8
    addl $-87, %eax
.l289_7:
    cmpl %ecx, %eax
    jae .l289_8
    movl %eax, %r11d
    movq %r11, %rax
    notq %rax
    xorl %edx, %edx
    divq %r10
    xorl %edx, %edx
    cmpq %rax, %rdi
    seta %dl
    orl %edx, %r8d
    imulq %r10, %rdi
    addq %r11, %rdi
    incq %rsi
    cmpq %r9, %rsi
    jb .l289_6
    testl %r8d, %r8d
    je .l289_9
    movl $34, __lasm_errno(%rip)
    movq $-1, %rdi
    jmp .l289_9
.l289_5:
    xorl %edi, %edi
.l289_9:
    andl $4194303, %edi
    orl $2143289344, %edi
    movd %edi, %xmm0
.l289_8:
    retq
    .section .rodata
    .balign 4
.l289_4:
    .long 0x7fc00000
    .balign 4

nan:
    xorl %eax, %eax
.l290_0:
    cmpb $0, (%rdi,%rax)
    leaq 1(%rax), %rax
    jne .l290_0
    movabsq $9221120237041090560, %rcx
    movl $10, %esi
    cmpq $1, %rax
    jne .l290_1
    movq %rdi, %r8
    jmp .l290_2
.l290_1:
    cmpb $48, (%rdi)
    movq %rdi, %r8
    jne .l290_2
    xorl %edx, %edx
    cmpq $2, %rax
    je .l290_3
    movzbl 1(%rdi), %edx
.l290_3:
    leal -65(%rdx), %esi
    leal 32(%rdx), %r8d
    cmpl $26, %esi
    cmovael %edx, %r8d
    xorl %edx, %edx
    cmpl $120, %r8d
    sete %dl
    leal 8(,%rdx,8), %esi
    leaq 1(%rdx,%rdi), %r8
    jne .l290_2
    addq $2, %rdx
    cmpq %rax, %rdx
    jne .l290_2
    xorl %edi, %edi
    jmp .l290_4
.l290_2:
    pushq %rbp
    pushq %r14
    pushq %rbx
    leaq (%rdi,%rax), %r10
    decq %r10
    xorl %edi, %edi
    cmpq %r10, %r8
    jae .l290_5
    movl %esi, %r11d
    xorl %ebx, %ebx
    xorl %r9d, %r9d
.l290_6:
    movzbl (%r8), %edx
    leal -48(%rdx), %eax
    cmpl $10, %eax
    jb .l290_7
    leal -65(%rdx), %ebp
    leal 32(%rdx), %eax
    cmpl $26, %ebp
    cmovael %edx, %eax
    leal -97(%rax), %edx
    cmpl $5, %edx
    ja .l290_8
    addl $-87, %eax
.l290_7:
    cmpl %esi, %eax
    jae .l290_8
    movl %eax, %r14d
    movq %r14, %rax
    notq %rax
    xorl %edx, %edx
    divq %r11
    xorl %edx, %edx
    cmpq %rax, %r9
    seta %dl
    orl %edx, %ebx
    imulq %r11, %r9
    addq %r14, %r9
    incq %r8
    cmpq %r10, %r8
    jb .l290_6
    testl %ebx, %ebx
    je .l290_9
    movl $34, __lasm_errno(%rip)
    movq $-1, %r9
    jmp .l290_9
.l290_5:
    xorl %r9d, %r9d
.l290_9:
    movl %r9d, %eax
    movabsq $2251795518717952, %rdi
    andq %r9, %rdi
    orq %rax, %rcx
.l290_8:
    popq %rbx
    popq %r14
    popq %rbp
.l290_4:
    orq %rdi, %rcx
    movq %rcx, %xmm0
    retq

nanl:
    xorl %eax, %eax
.l291_0:
    cmpb $0, (%rdi,%rax)
    leaq 1(%rax), %rax
    jne .l291_0
    movl $10, %esi
    cmpq $1, %rax
    jne .l291_1
    movq %rdi, %r8
    jmp .l291_2
.l291_1:
    cmpb $48, (%rdi)
    movq %rdi, %r8
    jne .l291_2
    xorl %ecx, %ecx
    movl $0, %edx
    cmpq $2, %rax
    je .l291_3
    movzbl 1(%rdi), %edx
.l291_3:
    leal -65(%rdx), %esi
    leal 32(%rdx), %r8d
    cmpl $26, %esi
    cmovael %edx, %r8d
    xorl %edx, %edx
    cmpl $120, %r8d
    sete %dl
    leal 8(,%rdx,8), %esi
    leaq 1(%rdx,%rdi), %r8
    jne .l291_2
    leaq 2(%rdx), %r9
    movl $-1073741824, %edx
    cmpq %rax, %r9
    je .l291_4
.l291_2:
    leaq (%rdi,%rax), %r9
    decq %r9
    xorl %edi, %edi
    cmpq %r9, %r8
    jae .l291_5
    movl %esi, %r10d
    xorl %ecx, %ecx
.l291_6:
    movzbl (%r8), %edx
    leal -48(%rdx), %eax
    cmpl $10, %eax
    jb .l291_7
    leal -65(%rdx), %r11d
    leal 32(%rdx), %eax
    cmpl $26, %r11d
    cmovael %edx, %eax
    leal -97(%rax), %edx
    cmpl $5, %edx
    ja .l291_8
    addl $-87, %eax
.l291_7:
    cmpl %esi, %eax
    jae .l291_8
    movl %eax, %r11d
    movq %r11, %rax
    notq %rax
    xorl %edx, %edx
    divq %r10
    xorl %edx, %edx
    cmpq %rax, %rcx
    seta %dl
    orl %edx, %edi
    imulq %r10, %rcx
    addq %r11, %rcx
    incq %r8
    cmpq %r9, %r8
    jb .l291_6
    testl %edi, %edi
    je .l291_9
    movl $34, __lasm_errno(%rip)
    movq $-1, %rcx
    jmp .l291_9
.l291_5:
    xorl %ecx, %ecx
.l291_9:
    movq %rcx, %rdx
    shrq $32, %rdx
    orl $-1073741824, %edx
    jmp .l291_4
.l291_8:
    movl $-1073741824, %edx
    xorl %ecx, %ecx
.l291_4:
    movl %ecx, -24(%rsp)
    movl %edx, -20(%rsp)
    movl $32767, -16(%rsp)
    fldt -24(%rsp)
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
    je .l293_0
    movq %rsi, %r14
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l293_1
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l293_2
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l293_3
.l293_0:
    xorl %r13d, %r13d
    jmp .l293_4
.l293_1:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    jne .l293_3
    jmp .l293_5
.l293_2:
    movq %rbx, %rdi
    callq *%rax
    testl %eax, %eax
    js .l293_5
.l293_3:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
    cmpl $45, %ecx
    je .l293_6
    cmpl $43, %ecx
    jne .l293_7
.l293_6:
    movq 8(%rbx), %rax
    incq %rax
    movq %rax, 8(%rbx)
    xorl %esi, %esi
    decq %r14
    je .l293_8
    movq 40(%rbx), %rcx
    testq %rcx, %rcx
    je .l293_9
    cmpq 16(%rbx), %rax
    jae .l293_10
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    jmp .l293_11
.l293_8:
    xorl %r13d, %r13d
    jmp .l293_12
.l293_9:
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    testl %eax, %eax
    je .l293_13
.l293_11:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
.l293_7:
    cmpl $48, %ecx
    je .l293_14
    cmpl $110, %ecx
    je .l293_15
    cmpl $105, %ecx
    jne .l293_5
    leaq -3(%r14), %r12
    movb $105, %bpl
    xorl %r15d, %r15d
.l293_16:
    movl $0, %eax
    cmpq %r15, %r14
    je .l293_17
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l293_18
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l293_19
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l293_17
.l293_18:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l293_20
.l293_17:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
.l293_21:
    movsbl %bpl, %eax
    cmpl %eax, %ecx
    jne .l293_22
    movq 8(%rbx), %rax
    incq %rax
    movq %rax, 8(%rbx)
    movb .l293_23+1(%r15), %bpl
    incq %r15
    cmpq $3, %r15
    jne .l293_16
    jmp .l293_24
.l293_19:
    movq %rbx, %rdi
    callq *%rax
    testl %eax, %eax
    jns .l293_17
.l293_20:
    xorl %ecx, %ecx
    jmp .l293_21
.l293_15:
    leaq -3(%r14), %rax
    movq %rax, 8(%rsp)
    movq %r14, %r12
    negq %r12
    movb $110, %r15b
    movq $-3, %r13
    xorl %ebp, %ebp
.l293_25:
    leaq (%r12,%r13), %rcx
    movl $0, %eax
    cmpq $-3, %rcx
    je .l293_26
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l293_27
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l293_28
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l293_26
.l293_27:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l293_29
.l293_26:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
.l293_30:
    movsbl %r15b, %eax
    cmpl %eax, %ecx
    jne .l293_31
    incq 8(%rbx)
    decq %r14
    movb .l293_32+4(%r13), %r15b
    testb %r15b, %r15b
    sete %bpl
    incq %r13
    jne .l293_25
    jmp .l293_33
.l293_28:
    movq %rbx, %rdi
    callq *%rax
    testl %eax, %eax
    jns .l293_26
.l293_29:
    xorl %ecx, %ecx
    jmp .l293_30
.l293_14:
    movq 8(%rbx), %rax
    incq %rax
    movq %rax, 8(%rbx)
    movq %r14, %r13
    decq %r13
    je .l293_34
    movq 40(%rbx), %rcx
    testq %rcx, %rcx
    je .l293_35
    cmpq 16(%rbx), %rax
    jae .l293_36
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    jmp .l293_37
.l293_10:
    movq %rbx, %rdi
    callq *%rcx
    xorl %esi, %esi
    testl %eax, %eax
    jns .l293_11
.l293_13:
    movq %r14, %r13
    jmp .l293_12
.l293_22:
    xorl %esi, %esi
    jmp .l293_38
.l293_33:
    movq 8(%rsp), %r14
.l293_31:
    cmpq $-1, %r14
.l293_39:
    setne %al
    andb %bpl, %al
    movzbl %al, %esi
    jmp .l293_38
.l293_24:
    xorl %esi, %esi
    cmpq $2, %r14
    je .l293_38
    cmpq $3, %r14
    je .l293_40
    movq 40(%rbx), %rcx
    testq %rcx, %rcx
    je .l293_41
    cmpq 16(%rbx), %rax
    jae .l293_42
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %esi
    jmp .l293_40
.l293_34:
    xorl %eax, %eax
    jmp .l293_37
.l293_35:
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    testl %eax, %eax
    je .l293_43
.l293_37:
    leal -65(%rax), %ecx
    leal 32(%rax), %edx
    cmpl $26, %ecx
    cmovael %eax, %edx
    movl $1, %esi
    cmpl $120, %edx
    jne .l293_12
    incq 8(%rbx)
    addq $-2, %r14
    xorl %r12d, %r12d
    movl $112, %r15d
.l293_5:
    movq %r14, %r13
.l293_4:
    xorl %esi, %esi
.l293_12:
    movl %r15d, 20(%rsp)
    xorl %r15d, %r15d
.l293_44:
    xorl %eax, %eax
    movq %r13, %r14
    subq %r15, %r14
    je .l293_45
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l293_46
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l293_47
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l293_45
.l293_46:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l293_48
.l293_45:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
    leal -48(%rcx), %eax
    cmpl $10, %eax
    jae .l293_49
    jmp .l293_50
.l293_47:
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
    jns .l293_45
.l293_48:
    xorl %ecx, %ecx
.l293_49:
    testb %r12b, %r12b
    jne .l293_51
    leal -65(%rcx), %eax
    leal 32(%rcx), %edx
    cmpl $26, %eax
    cmovael %ecx, %edx
    addl $-97, %edx
    cmpl $6, %edx
    jae .l293_51
.l293_50:
    movl $1, %esi
    movl %ebp, %eax
    jmp .l293_52
.l293_51:
    cmpl $46, %ecx
    jne .l293_53
    movl $1, %eax
    testl %ebp, %ebp
    jne .l293_53
.l293_52:
    incq 8(%rbx)
    incq %r15
    movl %eax, %ebp
    jmp .l293_44
.l293_53:
    testl %esi, %esi
    je .l293_38
    cmpl 20(%rsp), %ecx
    jne .l293_38
    movq 8(%rbx), %rax
    incq %rax
    movq %rax, 8(%rbx)
    decq %r13
    subq %r15, %r13
    jne .l293_54
    xorl %r13d, %r13d
    jmp .l293_55
.l293_54:
    movq 40(%rbx), %rcx
    testq %rcx, %rcx
    je .l293_56
    cmpq 16(%rbx), %rax
    jae .l293_57
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    jmp .l293_58
.l293_56:
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    testl %eax, %eax
    jne .l293_58
    jmp .l293_55
.l293_57:
    movq %rbx, %rdi
    movq %rsi, %r15
    callq *%rcx
    movq %r15, %rsi
    testl %eax, %eax
    js .l293_55
.l293_58:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
    cmpl $43, %ecx
    je .l293_59
    cmpl $45, %ecx
    jne .l293_55
.l293_59:
    incq 8(%rbx)
    addq $-2, %r14
    movq %r14, %r13
    jmp .l293_55
.l293_60:
    incq 8(%rbx)
.l293_55:
    xorl %eax, %eax
    subq $1, %r13
    jb .l293_61
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l293_62
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l293_63
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l293_61
.l293_62:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    jne .l293_61
    jmp .l293_38
.l293_63:
    movq %rbx, %rdi
    movq %rsi, %r14
    callq *%rax
    movq %r14, %rsi
    testl %eax, %eax
    js .l293_38
.l293_61:
    leal -65(%rax), %ecx
    leal 32(%rax), %edx
    cmpl $26, %ecx
    cmovael %eax, %edx
    addl $-48, %edx
    cmpl $9, %edx
    jbe .l293_60
.l293_38:
    movl %esi, %eax
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l293_36:
    movq %rbx, %rdi
    callq *%rcx
    testl %eax, %eax
    jns .l293_37
.l293_43:
    movl $1, %esi
    jmp .l293_12
.l293_41:
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %esi
    testl %esi, %esi
    je .l293_64
.l293_40:
    leal -65(%rsi), %eax
    leal 32(%rsi), %ecx
    cmpl $26, %eax
    cmovael %esi, %ecx
    movl $1, %esi
    cmpl $105, %ecx
    jne .l293_38
    leaq -8(%r14), %rax
    movq %rax, 8(%rsp)
    negq %r14
    movb $105, %r15b
    movl $3, %r13d
    xorl %ebp, %ebp
.l293_65:
    movq %r14, %rcx
    movl $0, %eax
    addq %r13, %rcx
    je .l293_66
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l293_67
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l293_68
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l293_66
.l293_67:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l293_69
.l293_66:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
.l293_70:
    movsbl %r15b, %eax
    cmpl %eax, %ecx
    jne .l293_71
    incq 8(%rbx)
    decq %r12
    movb .l293_72-2(%r13), %r15b
    testb %r15b, %r15b
    sete %bpl
    incq %r13
    cmpq $8, %r13
    jne .l293_65
    jmp .l293_73
.l293_68:
    movq %rbx, %rdi
    callq *%rax
    testl %eax, %eax
    jns .l293_66
.l293_69:
    xorl %ecx, %ecx
    jmp .l293_70
.l293_73:
    movq 8(%rsp), %r12
.l293_71:
    cmpq $-1, %r12
    jmp .l293_39
.l293_42:
    movq %rbx, %rdi
    callq *%rcx
    movl %eax, %esi
    testl %eax, %eax
    jns .l293_40
.l293_64:
    movl $1, %esi
    jmp .l293_38
    .section .rodata
.l293_23:
    .asciz "inf"
.l293_32:
    .asciz "nan"
.l293_72:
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
    je .l294_0
    movq %rdi, %r15
    movq %rdx, 88(%rsp)
    movl %ecx, 140(%rsp)
    xorl %r14d, %r14d
.l294_1:
    movzbl %sil, %edi
    callq isspace
    testl %eax, %eax
    je .l294_2
.l294_3:
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l294_4
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l294_5
    movq (%r15), %rax
    movzbl (%rax,%rcx), %edi
    jmp .l294_6
.l294_4:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    cmpl $1, %eax
    movl $0, %edi
    sbbl %edi, %edi
    orl %eax, %edi
    jmp .l294_6
.l294_5:
    movq %r15, %rdi
    callq *%rax
    movl %eax, %edi
.l294_6:
    callq isspace
    testl %eax, %eax
    je .l294_7
    incq 8(%r15)
    jmp .l294_3
.l294_2:
    movb (%rbp), %al
    cmpb $37, %al
    jne .l294_8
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
    ja .l294_9
    xorl %r12d, %r12d
.l294_10:
    leaq (%r12,%r12,4), %rcx
    movsbq %al, %rax
    leaq (%rax,%rcx,2), %r12
    addq $-48, %r12
    movsbl 1(%rbx), %eax
    incq %rbx
    movl %eax, %ecx
    addl $-48, %ecx
    cmpl $10, %ecx
    jb .l294_10
    jmp .l294_11
.l294_8:
    movq 40(%r15), %rcx
    testq %rcx, %rcx
    je .l294_12
    movq 8(%r15), %rdx
    cmpq 16(%r15), %rdx
    jae .l294_13
    movq (%r15), %rcx
    movzbl (%rcx,%rdx), %ecx
    jmp .l294_14
.l294_9:
    xorl %r12d, %r12d
.l294_11:
    leaq 1(%rbx), %rbp
    addq $2, %rbx
    movl $4, %r13d
    movl $0, 40(%rsp)
.l294_15:
    movzbl %al, %edx
    leal -106(%rdx), %esi
    cmpl $16, %esi
    ja .l294_16
    movl $8, %ecx
    btl %esi, %edi
    jae .l294_17
.l294_18:
    movb (%rbp), %al
    incq %rbp
    incq %rbx
    movl %ecx, %r13d
    jmp .l294_15
.l294_17:
    cmpl $2, %esi
    jne .l294_19
    incl 40(%rsp)
    jmp .l294_18
.l294_19:
    cmpl $4, %esi
    je .l294_20
.l294_16:
    cmpl $76, %edx
    je .l294_21
    cmpl $104, %edx
    jne .l294_22
    movl %r13d, %ecx
    shrl $31, %ecx
    addl %r13d, %ecx
    sarl %ecx
    jmp .l294_18
.l294_21:
    movl $16, %ecx
    jmp .l294_18
.l294_20:
    decq %rbp
    cmpb $42, 14(%rsp)
    jne .l294_23
    movq 16(%rsp), %r14
    jmp .l294_7
.l294_22:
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
    je .l294_24
    cmpl $99, 24(%rsp)
    je .l294_24
    jmp .l294_25
.l294_26:
    incq 8(%r15)
.l294_25:
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l294_27
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l294_28
    movq (%r15), %rax
    movzbl (%rax,%rcx), %edi
    jmp .l294_29
.l294_27:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    cmpl $1, %eax
    movl $0, %edi
    sbbl %edi, %edi
    orl %eax, %edi
    jmp .l294_29
.l294_28:
    movq %r15, %rdi
    callq *%rax
    movl %eax, %edi
.l294_29:
    callq isspace
    testl %eax, %eax
    jne .l294_26
.l294_24:
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l294_30
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l294_31
    movq (%r15), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l294_32
.l294_12:
    movq (%r15), %rcx
    movq 8(%r15), %rdx
    movzbl (%rcx,%rdx), %edx
    cmpl $1, %edx
    movl $0, %ecx
    sbbl %ecx, %ecx
    orl %edx, %ecx
    jmp .l294_14
.l294_13:
    movq %r15, %rdi
    callq *%rcx
    movl %eax, %ecx
    movb (%rbp), %al
.l294_14:
    movzbl %al, %eax
    cmpl %eax, %ecx
    jne .l294_33
    incq 8(%r15)
    jmp .l294_7
.l294_23:
    movq 88(%rsp), %rdx
    movl (%rdx), %ecx
    cmpq $40, %rcx
    movq 16(%rsp), %r14
    ja .l294_34
    movq %rcx, %rax
    addq 16(%rdx), %rax
    addl $8, %ecx
    movl %ecx, (%rdx)
    jmp .l294_35
.l294_30:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    jne .l294_32
    jmp .l294_36
.l294_31:
    movq %r15, %rdi
    callq *%rax
    testl %eax, %eax
    js .l294_36
.l294_32:
    leaq -1(%rbp), %rcx
    movq %rcx, 32(%rsp)
    movq 24(%rsp), %rcx
    cmpl $37, %ecx
    jne .l294_37
    cmpl $37, %eax
    jne .l294_38
    incq 8(%r15)
.l294_39:
    movq 16(%rsp), %r14
    movq 32(%rsp), %rbp
    jmp .l294_7
.l294_37:
    cmpl $99, %ecx
    movl $2147483647, %esi
    movl $1, %eax
    cmoveq %rax, %rsi
    testq %r12, %r12
    cmovneq %r12, %rsi
    leal -91(%rcx), %eax
    cmpl $24, %eax
    ja .l294_40
    movl $16777473, %ecx
    btl %eax, %ecx
    jae .l294_40
    cmpb $42, 14(%rsp)
    jne .l294_41
    xorl %r11d, %r11d
    movq 24(%rsp), %r13
    jmp .l294_42
.l294_34:
    movq 8(%rdx), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%rdx)
.l294_35:
    movq (%rax), %rax
    movq 8(%r15), %rdx
    cmpl $0, 48(%r15)
    je .l294_43
    testq %rdx, %rdx
    je .l294_43
    movq (%r15), %rsi
    xorl %edi, %edi
    movq %rdx, %rcx
.l294_44:
    movb (%rsi,%rdi), %r8b
    andb $-64, %r8b
    xorl %r9d, %r9d
    cmpb $-128, %r8b
    sete %r9b
    subq %r9, %rcx
    incq %rdi
    cmpq %rdi, %rdx
    jne .l294_44
    jmp .l294_45
.l294_43:
    movq %rdx, %rcx
.l294_45:
    cmpl $8, %r13d
    movl $8, %edx
    cmovgel %edx, %r13d
    cmpl $2, %r13d
    je .l294_46
    cmpl $4, %r13d
    je .l294_47
    cmpl $8, %r13d
    jne .l294_48
    movq %rcx, (%rax)
    jmp .l294_7
.l294_41:
    movq 88(%rsp), %rdx
    movl (%rdx), %ecx
    cmpq $40, %rcx
    ja .l294_49
    movq %rcx, %rax
    addq 16(%rdx), %rax
    addl $8, %ecx
    movl %ecx, (%rdx)
    jmp .l294_50
.l294_47:
    movl %ecx, (%rax)
    jmp .l294_7
.l294_46:
    movw %cx, (%rax)
    jmp .l294_7
.l294_48:
    movb %cl, (%rax)
    jmp .l294_7
.l294_40:
    movq 24(%rsp), %rcx
    leal -65(%rcx), %eax
    cmpl $26, %eax
    movq 48(%rsp), %rbx
    cmovael %ecx, %ebx
    leal -97(%rbx), %eax
    cmpl $23, %eax
    ja .l294_38
    movl $9486602, %ecx
    btl %eax, %ecx
    jae .l294_51
    cmpl $8, %r13d
    movl $8, %eax
    cmovgel %eax, %r13d
    cmpl $100, %ebx
    sete %r8b
    cmpl $105, %ebx
    sete 40(%rsp)
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l294_52
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l294_53
    movq (%r15), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l294_54
.l294_49:
    movq 8(%rdx), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%rdx)
.l294_50:
    movq 24(%rsp), %r13
    movq (%rax), %r11
.l294_42:
    cmpl $91, %r13d
    jne .l294_55
    xorl %eax, %eax
    cmpb $94, (%rbp)
    sete %al
    movb (%rbp,%rax), %cl
    movq %rbp, 32(%rsp)
.l294_56:
    testb %cl, %cl
    je .l294_38
    movq 32(%rsp), %rdx
    movb 1(%rdx,%rax), %cl
    incq %rdx
    movq %rdx, 32(%rsp)
    cmpb $93, %cl
    jne .l294_56
    addq %rax, 32(%rsp)
.l294_55:
    movq $0, 96(%rsp)
    movb $1, %al
    movl %eax, 48(%rsp)
.l294_57:
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l294_58
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l294_59
    movq (%r15), %rax
    movzbl (%rax,%rcx), %r12d
    jmp .l294_60
.l294_58:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    cmpl $1, %eax
    movl $0, %r12d
    sbbl %r12d, %r12d
    orl %eax, %r12d
    jmp .l294_60
.l294_59:
    movq %r15, %rdi
    movq %rsi, %r12
    movq %r11, %r13
    callq *%rax
    movq %r13, %r11
    movq 24(%rsp), %r13
    movq %r12, %rsi
    movl %eax, %r12d
.l294_60:
    cmpl $0, 48(%r15)
    je .l294_61
    testl %r12d, %r12d
    js .l294_61
    movl %r12d, %eax
    andl $192, %eax
    cmpl $128, %eax
    jne .l294_62
    xorl %r14d, %r14d
    jmp .l294_63
.l294_61:
    testl %r12d, %r12d
    js .l294_64
.l294_62:
    testq %rsi, %rsi
    je .l294_64
    cmpl $115, %r13d
    jne .l294_65
    movl %r12d, %edi
    movq %rsi, %r13
    movq %r11, %r14
    callq isspace
    movq %r14, %r11
    movq %r13, %rsi
    movq 24(%rsp), %r13
    movq $-1, %r14
    testl %eax, %eax
    je .l294_63
    jmp .l294_64
.l294_65:
    movq $-1, %r14
    cmpl $91, %r13d
    jne .l294_63
    movb (%rbp), %al
    xorl %ecx, %ecx
    cmpb $94, %al
    sete %cl
    leaq (%rcx,%rbp), %rdx
    cmpq 32(%rsp), %rdx
    jae .l294_66
    movq %rbx, %r10
    movq %rdx, %rdi
.l294_67:
    movzbl -1(%r10,%rcx), %r8d
    cmpl $45, %r8d
    jne .l294_68
    cmpq %rdx, %rdi
    jbe .l294_68
    leaq (%r10,%rcx), %r9
    cmpq 32(%rsp), %r9
    jae .l294_68
    movzbl -2(%r10,%rcx), %r8d
    cmpl %r8d, %r12d
    jl .l294_69
    movzbl (%r9), %r8d
    cmpl %r8d, %r12d
    ja .l294_69
    jmp .l294_70
.l294_68:
    cmpl %r8d, %r12d
    je .l294_70
.l294_69:
    incq %rdi
    incq %r10
    cmpq 32(%rsp), %rdi
    jb .l294_67
.l294_66:
    cmpb $94, %al
    movq $-1, %r14
    je .l294_63
    jmp .l294_64
.l294_70:
    cmpb $94, %al
    movq $-1, %r14
    je .l294_64
.l294_63:
    testq %r11, %r11
    je .l294_71
    cmpl $0, 40(%rsp)
    je .l294_72
    movq %rsi, %r13
    movb %r12b, 64(%rsp)
    movl $1, %edx
    movq %r11, %rdi
    leaq 64(%rsp), %rsi
    leaq 96(%rsp), %rcx
    movq %r11, %r12
    callq mbrtowc
    cmpq $-1, %rax
    je .l294_73
    shrq $61, %rax
    notl %eax
    andl $4, %eax
    addq %rax, %r12
    movq %r13, %rsi
    movq 24(%rsp), %r13
    movq %r12, %r11
    jmp .l294_74
.l294_71:
    xorl %r11d, %r11d
    jmp .l294_74
.l294_72:
    movb %r12b, (%r11)
    incq %r11
.l294_74:
    addq %r14, %rsi
    incq 8(%r15)
    movl $0, 48(%rsp)
    jmp .l294_57
.l294_64:
    movl $1, %edx
    testb $1, 48(%rsp)
    je .l294_75
    movq 16(%rsp), %r14
    movl %r14d, %eax
    jmp .l294_76
.l294_75:
    cmpl $99, %r13d
    movq 32(%rsp), %rbp
    je .l294_77
    testq %r11, %r11
    je .l294_77
    cmpl $0, 40(%rsp)
    je .l294_78
    movl $0, (%r11)
    jmp .l294_77
.l294_73:
    movq 16(%rsp), %r14
    cmpl $1, %r14d
    movl $0, %eax
    sbbl %eax, %eax
    orl %r14d, %eax
    movl $1, %edx
    jmp .l294_76
.l294_51:
    movl $113, %ecx
    btl %eax, %ecx
    jae .l294_38
    movq 8(%r15), %r12
    movq %r15, %rdi
    callq __lasm_float_text
    testl %eax, %eax
    je .l294_38
    cmpb $42, 14(%rsp)
    je .l294_39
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
    leaq 96(%rsp), %rcx
    callq __lasm_read
    movq 88(%rsp), %rdx
    movl (%rdx), %ecx
    cmpq $40, %rcx
    movq 32(%rsp), %rbp
    ja .l294_79
    movq %rcx, %rax
    addq 16(%rdx), %rax
    addl $8, %ecx
    movl %ecx, (%rdx)
    jmp .l294_80
.l294_52:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l294_81
.l294_54:
    leal -65(%rax), %ecx
    leal 32(%rax), %ebp
    cmpl $26, %ecx
    cmovael %eax, %ebp
    jmp .l294_82
.l294_53:
    movq %r15, %rdi
    movq %rsi, %r14
    movl %r8d, %ebp
    callq *%rax
    movl %ebp, %r8d
    movq %r14, %rsi
    testl %eax, %eax
    jns .l294_54
.l294_81:
    xorl %ebp, %ebp
.l294_82:
    xorl %edi, %edi
    cmpl $105, %ebx
    je .l294_83
    movl $8, %edi
    cmpl $111, %ebx
    je .l294_83
    movl %ebx, %eax
    andl $-9, %eax
    movl $16, %edi
    cmpl $112, %eax
    je .l294_83
    xorl %eax, %eax
    cmpl $98, %ebx
    setne %al
    leal 2(,%rax,8), %edi
.l294_83:
    cmpl $45, %ebp
    movl %ebp, 60(%rsp)
    je .l294_84
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l294_85
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l294_86
    movq (%r15), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l294_87
.l294_78:
    movb $0, (%r11)
.l294_77:
    xorl %eax, %eax
    cmpb $42, 14(%rsp)
    setne %al
    movq 16(%rsp), %r14
    addl %eax, %r14d
    movl $4, %edx
    movl 84(%rsp), %eax
    jmp .l294_88
.l294_85:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    jne .l294_87
    jmp .l294_89
.l294_86:
    movl %edi, 24(%rsp)
    movq %r15, %rdi
    movq %rsi, %r14
    movl %r8d, %r12d
    callq *%rax
    movl %r12d, %r8d
    movl 24(%rsp), %edi
    movq %r14, %rsi
    testl %eax, %eax
    js .l294_89
.l294_87:
    leal -65(%rax), %ecx
    leal 32(%rax), %edx
    cmpl $26, %ecx
    cmovael %eax, %edx
    cmpl $43, %edx
    jne .l294_89
.l294_84:
    incq 8(%r15)
    decq %rsi
    je .l294_90
.l294_89:
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l294_91
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l294_92
    movq (%r15), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l294_93
.l294_91:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    jne .l294_93
    jmp .l294_94
.l294_90:
    xorl %eax, %eax
    xorl %esi, %esi
    jmp .l294_93
.l294_92:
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
    js .l294_94
.l294_93:
    leal -65(%rax), %ecx
    leal 32(%rax), %edx
    cmpl $26, %ecx
    cmovael %eax, %edx
    cmpl $48, %edx
    jne .l294_94
    movq 8(%r15), %rax
    incq %rax
    movq %rax, 8(%r15)
    movq %rsi, %r14
    decq %r14
    je .l294_95
    movq 40(%r15), %rcx
    testq %rcx, %rcx
    je .l294_96
    cmpq 16(%r15), %rax
    jae .l294_97
    movq (%r15), %rcx
    movzbl (%rcx,%rax), %eax
    jmp .l294_98
.l294_94:
    testl %edi, %edi
    movl $10, %eax
    cmovel %eax, %edi
    xorl %r9d, %r9d
    jmp .l294_99
.l294_95:
    xorl %eax, %eax
    jmp .l294_98
.l294_79:
    movq 8(%rdx), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%rdx)
.l294_80:
    movq (%rax), %rax
    cmpl $16, %r13d
    jne .l294_100
    movl $0, 72(%rsp)
    movq $0, 64(%rsp)
    movl 96(%rsp), %ecx
    testl %ecx, %ecx
    je .l294_101
    cmpl $3, %ecx
    movq 16(%rsp), %r14
    je .l294_102
    movl $-2147483648, %edx
    cmpl $1, %ecx
    jne .l294_103
    movl 104(%rsp), %ecx
    cmpl $2147483647, %ecx
    je .l294_103
    movl 108(%rsp), %edx
    movl 112(%rsp), %esi
    movl %edx, 64(%rsp)
    movl 116(%rsp), %edx
    movl %edx, %edi
    shll $31, %edi
    orl %esi, %edi
    movl %edi, 68(%rsp)
    shldl $1, %esi, %edx
    addl %edx, %ecx
    addl $16382, %ecx
    jmp .l294_104
.l294_100:
    movl 96(%rsp), %edx
    cmpl $0, 40(%rsp)
    je .l294_105
    cmpl $3, %edx
    movq 16(%rsp), %r14
    je .l294_106
    movabsq $9218868437227405312, %rcx
    cmpl $2, %edx
    je .l294_107
    cmpl $1, %edx
    jne .l294_108
    movl 104(%rsp), %edx
    cmpl $2147483647, %edx
    je .l294_107
    addl $1022, %edx
    shlq $52, %rdx
    addq 108(%rsp), %rdx
    movq %rdx, %rcx
    jmp .l294_107
.l294_96:
    movq (%r15), %rcx
    movzbl (%rcx,%rax), %eax
    testl %eax, %eax
    jne .l294_98
    jmp .l294_109
.l294_97:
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
    js .l294_109
.l294_98:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
    testb $10, %dil
    jne .l294_110
    cmpl $120, %ecx
    jne .l294_110
    incq 8(%r15)
    addq $-2, %rsi
    movl $16, %edi
    jmp .l294_111
.l294_110:
    cmpl $7, %edi
    ja .l294_109
    cmpl $0, 140(%rsp)
    je .l294_109
    cmpl $98, %ecx
    jne .l294_109
    incq 8(%r15)
    addq $-2, %rsi
    movl $2, %edi
.l294_111:
    movl $1, %r9d
.l294_99:
    movq %rsi, %r14
.l294_112:
    cmpl $105, %ebx
    je .l294_113
    movq $-1, %r12
    cmpl $100, %ebx
    jne .l294_114
.l294_113:
    movabsq $9223372036854775807, %rax
    leaq 1(%rax), %r12
    cmpl $45, %ebp
    cmovneq %rax, %r12
.l294_114:
    movq %rbx, 48(%rsp)
    orb 40(%rsp), %r8b
    movb %r8b, 15(%rsp)
    movl %edi, %r8d
    xorl %ebp, %ebp
    xorl %ebx, %ebx
    movl %edi, 24(%rsp)
    movq %r8, 144(%rsp)
.l294_115:
    movl $0, %eax
    subq $1, %r14
    jb .l294_116
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l294_117
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l294_118
    movq (%r15), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l294_116
.l294_117:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l294_119
.l294_116:
    leal -65(%rax), %ecx
    leal 32(%rax), %edx
    cmpl $26, %ecx
    cmovael %eax, %edx
    leal -48(%rdx), %ecx
    cmpl $10, %ecx
    jae .l294_120
    jmp .l294_121
.l294_118:
    movq %r15, %rdi
    movq %r14, 40(%rsp)
    movl %r9d, %r14d
    callq *%rax
    movq 144(%rsp), %r8
    movl %r14d, %r9d
    movq 40(%rsp), %r14
    movl 24(%rsp), %edi
    testl %eax, %eax
    jns .l294_116
.l294_119:
    xorl %edx, %edx
.l294_120:
    leal -65(%rdx), %eax
    leal 32(%rdx), %ecx
    cmpl $26, %eax
    cmovael %edx, %ecx
    leal -97(%rcx), %eax
    cmpl $5, %eax
    ja .l294_122
    addl $-87, %ecx
.l294_121:
    cmpl %edi, %ecx
    jae .l294_122
    movq %rbp, %rax
    mulq %r8
    movl $1, %r9d
    movl $1, %edx
    movq %rax, %rbp
    jo .l294_123
    movl %ecx, %eax
    leaq (%rax,%rbp), %rsi
    movl $1, %ecx
    cmpq %r12, %rsi
    ja .l294_124
    movl %ebx, %ecx
.l294_124:
    addq %rax, %rbp
    jb .l294_123
    movl %ecx, %edx
.l294_123:
    incq 8(%r15)
    movl %edx, %ebx
    jmp .l294_115
.l294_122:
    testl %ebx, %ebx
    je .l294_125
    movl $34, __lasm_errno(%rip)
    movq %r12, %rbp
.l294_125:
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
    je .l294_76
    cmpb $42, 14(%rsp)
    movq 32(%rsp), %rbp
    je .l294_88
    movq 88(%rsp), %rsi
    movl (%rsi), %edx
    cmpq $40, %rdx
    ja .l294_126
    movq %rdx, %rax
    addq 16(%rsi), %rax
    addl $8, %edx
    movl %edx, (%rsi)
    jmp .l294_127
.l294_76:
    movq 32(%rsp), %rbp
.l294_88:
    movl %eax, 84(%rsp)
    cmpl $4, %edx
    jne .l294_128
.l294_7:
    movb 1(%rbp), %sil
    incq %rbp
    movl %r14d, %eax
    testb %sil, %sil
    jne .l294_1
    jmp .l294_128
.l294_126:
    movq 8(%rsi), %rax
    leaq 8(%rax), %rdx
    movq %rdx, 8(%rsi)
.l294_127:
    movq 48(%rsp), %rdx
    cmpl $112, %edx
    movq (%rax), %rax
    movl $8, %edx
    cmovel %edx, %r13d
    cmpl $2, %r13d
    je .l294_129
    cmpl $4, %r13d
    je .l294_130
    cmpl $8, %r13d
    jne .l294_131
    movq %rcx, (%rax)
    jmp .l294_132
.l294_109:
    testl %edi, %edi
    movl $8, %eax
    cmovel %eax, %edi
    movl $1, %r9d
    jmp .l294_112
.l294_130:
    movl %ecx, (%rax)
    jmp .l294_132
.l294_129:
    movw %cx, (%rax)
    jmp .l294_132
.l294_131:
    movb %cl, (%rax)
    jmp .l294_132
.l294_105:
    cmpl $3, %edx
    movq 16(%rsp), %r14
    je .l294_133
    movl $2139095040, %ecx
    cmpl $2, %edx
    je .l294_134
    cmpl $1, %edx
    jne .l294_135
    movl 104(%rsp), %edx
    cmpl $2147483647, %edx
    je .l294_134
    shll $23, %edx
    movl 108(%rsp), %ecx
    addl %edx, %ecx
    addl $1056964608, %ecx
    jmp .l294_134
.l294_102:
    movl 108(%rsp), %ecx
    movl %ecx, 64(%rsp)
    movl 112(%rsp), %edx
    movl $-1073741824, %ecx
    orl %ecx, %edx
.l294_103:
    movl %edx, 68(%rsp)
    movl $32767, %ecx
    jmp .l294_104
.l294_101:
    movq 16(%rsp), %r14
.l294_104:
    movl 100(%rsp), %edx
    shll $15, %edx
    orl %ecx, %edx
    movl %edx, 72(%rsp)
    fldt 64(%rsp)
    fstpt (%rax)
    jmp .l294_132
.l294_106:
    movl 108(%rsp), %edx
    movl 112(%rsp), %ecx
    andl $524287, %ecx
    shlq $32, %rcx
    orq %rdx, %rcx
    movabsq $9221120237041090560, %rdx
    orq %rdx, %rcx
    jmp .l294_107
.l294_108:
    xorl %ecx, %ecx
.l294_107:
    movl 100(%rsp), %edx
    shlq $63, %rdx
    orq %rcx, %rdx
    movq %rdx, (%rax)
    jmp .l294_132
.l294_133:
    movl 108(%rsp), %ecx
    movl $4194303, %edx
    andl %edx, %ecx
    orl $2143289344, %ecx
    jmp .l294_134
.l294_135:
    xorl %ecx, %ecx
.l294_134:
    movl 100(%rsp), %edx
    shll $31, %edx
    orl %ecx, %edx
    movl %edx, (%rax)
.l294_132:
    incl %r14d
    jmp .l294_7
.l294_0:
    xorl %eax, %eax
    jmp .l294_128
.l294_38:
    movq 16(%rsp), %rax
    jmp .l294_128
.l294_33:
    xorl %eax, %eax
    cmpl $1, %r14d
    sbbl %eax, %eax
    orl %r14d, %eax
    testl %ecx, %ecx
    cmovnsl %r14d, %eax
    jmp .l294_128
.l294_36:
    xorl %eax, %eax
    movq 16(%rsp), %rcx
    cmpl $1, %ecx
    sbbl %eax, %eax
    orl %ecx, %eax
.l294_128:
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
    js .l295_0
    movq (%r14), %rax
    movq 16(%r14), %rcx
    cmpq 24(%r14), %rcx
    jne .l295_1
    leaq (%rcx,%rcx), %rdx
    testq %rcx, %rcx
    movl $256, %r15d
    cmovneq %rdx, %r15
    movq %rax, %rdi
    movq %r15, %rsi
    callq realloc
    testq %rax, %rax
    je .l295_2
    movq %rax, (%r14)
    movq %r15, 24(%r14)
    movq 16(%r14), %rcx
.l295_1:
    leaq 1(%rcx), %rdx
    movq %rdx, 16(%r14)
    movb %bl, (%rax,%rcx)
.l295_0:
    movl %ebx, %eax
    popq %rbx
    popq %r14
    popq %r15
    retq
.l295_2:
    movq 32(%r14), %rsi
    movl %ebx, %edi
    callq ungetc
    movl $-1, %ebx
    jmp .l295_0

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
    jae .l296_0
    movq 8(%rsp), %rcx
    movzbl (%rcx,%rax), %edi
    movq %rbx, %rsi
    callq ungetc
.l296_0:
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
    je .l298_0
    movaps %xmm0, 128(%rsp)
    movaps %xmm1, 144(%rsp)
    movaps %xmm2, 160(%rsp)
    movaps %xmm3, 176(%rsp)
    movaps %xmm4, 192(%rsp)
    movaps %xmm5, 208(%rsp)
    movaps %xmm6, 224(%rsp)
    movaps %xmm7, 240(%rsp)
.l298_0:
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
    je .l304_0
    movaps %xmm0, 128(%rsp)
    movaps %xmm1, 144(%rsp)
    movaps %xmm2, 160(%rsp)
    movaps %xmm3, 176(%rsp)
    movaps %xmm4, 192(%rsp)
    movaps %xmm5, 208(%rsp)
    movaps %xmm6, 224(%rsp)
    movaps %xmm7, 240(%rsp)
.l304_0:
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
    je .l310_0
    movaps %xmm0, 128(%rsp)
    movaps %xmm1, 144(%rsp)
    movaps %xmm2, 160(%rsp)
    movaps %xmm3, 176(%rsp)
    movaps %xmm4, 192(%rsp)
    movaps %xmm5, 208(%rsp)
    movaps %xmm6, 224(%rsp)
    movaps %xmm7, 240(%rsp)
.l310_0:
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
    je .l312_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l312_0:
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
    je .l314_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l314_0:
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
    je .l315_0
    leaq -136(%rbp), %rsi
    movq %r13, (%rsi)
    xorl %edi, %edi
    movq $-1, %rdx
    xorl %ecx, %ecx
    xorl %r8d, %r8d
    callq wcsnrtombs
    movq %rax, %r15
.l315_0:
    movl $-1, %ebx
    testq %r14, %r14
    js .l315_1
    testq %r15, %r15
    js .l315_1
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
    je .l315_2
    incq %r15
    xorl %edi, %edi
    movq %r15, %rsi
    callq realloc
    testq %rax, %rax
    je .l315_3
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
    jmp .l315_4
.l315_2:
    movq %r12, %rdi
    movq %rbx, %rsi
    movq -56(%rbp), %rdx
    movl -44(%rbp), %ecx
    movl $1, %r8d
    callq __lasm_scan_file
    movl %eax, %ebx
    jmp .l315_4
.l315_3:
    movl $-1, %ebx
.l315_4:
    movq -64(%rbp), %rsp
.l315_1:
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
    je .l317_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l317_0:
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
    je .l319_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l319_0:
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
    je .l321_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l321_0:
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
    je .l323_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l323_0:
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
    je .l325_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l325_0:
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
    je .l327_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l327_0:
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
    je .l329_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l329_0:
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
    je .l331_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l331_0:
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
    je .l333_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l333_0:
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
    movl $.l335_0, %r10d
    cmovneq %rsi, %r10
    cmoveq %rsi, %rdi
    movq $-2, %rax
    testq %r9, %r9
    je .l335_1
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    movl 4(%r8), %edx
    testl %edx, %edx
    je .l335_2
    movl (%r8), %esi
    xorl %r11d, %r11d
.l335_3:
    leal (%r11,%rdx), %ebx
    subl %r9d, %ebx
    leal -1(%rdx), %ecx
    leaq (%r11,%rcx), %r14
    incq %r14
    leal (%rdx,%rdx,2), %ecx
    leal -6(,%rcx,2), %ecx
.l335_4:
    cmpq %r11, %r9
    je .l335_5
    movzbl (%r10,%r11), %ebp
    movl %ebp, %r15d
    andl $-64, %r15d
    cmpl $128, %r15d
    jne .l335_6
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
    jne .l335_7
    cmpb $3, %dl
    je .l335_8
    movzbl %dl, %r12d
    cmpl $2, %r12d
    jne .l335_7
    cmpl $2048, %r15d
    jb .l335_6
    andl $-2048, %r15d
    cmpl $55296, %r15d
    jne .l335_7
    jmp .l335_6
.l335_8:
    addl $-1114112, %r15d
    cmpl $-1048576, %r15d
    jb .l335_6
.l335_7:
    decl %edx
    addl $-6, %ecx
    incq %r11
    testl %edx, %edx
    jne .l335_4
    movq $0, (%r8)
    testq %rdi, %rdi
    je .l335_9
    movl %ebp, (%rdi)
.l335_9:
    movq %r14, %rax
    jmp .l335_10
.l335_2:
    movzbl (%r10), %esi
    testb %sil, %sil
    js .l335_11
    testq %rdi, %rdi
    je .l335_12
    movl %esi, (%rdi)
.l335_12:
    xorl %eax, %eax
    testl %esi, %esi
    setne %al
    jmp .l335_10
.l335_5:
    movl %esi, (%r8)
    movl %ebx, 4(%r8)
    jmp .l335_10
.l335_11:
    cmpb $-62, %sil
    jae .l335_13
.l335_6:
    movq $0, (%r8)
    movl $84, __lasm_errno(%rip)
    movq $-1, %rax
.l335_10:
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
.l335_1:
    retq
.l335_13:
    movl $1, %edx
    cmpb $-32, %sil
    jb .l335_14
    movl $2, %edx
    cmpb $-16, %sil
    jb .l335_14
    movl $3, %edx
    cmpb $-12, %sil
    ja .l335_6
.l335_14:
    movl $63, %r11d
    movl %edx, %ecx
    shrl %cl, %r11d
    andl %esi, %r11d
    movl %edx, %esi
    shll $24, %esi
    orl %r11d, %esi
    movl $1, %r11d
    jmp .l335_3
    .section .rodata
.l335_0:
    .zero 1
    .balign 4

wcrtomb:
    movl $1, %eax
    testq %rdi, %rdi
    je .l336_0
    cmpl $127, %esi
    ja .l336_1
    movb %sil, (%rdi)
    retq
.l336_1:
    cmpl $1114111, %esi
    ja .l336_2
    movl %esi, %eax
    andl $2095104, %eax
    cmpl $55296, %eax
    je .l336_2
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
.l336_3:
    movl %esi, %r9d
    shrl %cl, %r9d
    andb $63, %r9b
    orb $-128, %r9b
    movb %r9b, 1(%rdi,%r8)
    addl $-6, %ecx
    incq %r8
    cmpq %r8, %rdx
    jne .l336_3
.l336_0:
    retq
.l336_2:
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
    je .l338_0
    xorl %eax, %eax
    cmpl $0, 4(%rdi)
    sete %al
    retq
.l338_0:
    movl $1, %eax
    retq

__ctype_get_mb_cur_max:
    movl $4, %eax
    retq

mbtowc:
    pushq %rax
    movq $0, (%rsp)
    testq %rsi, %rsi
    je .l340_0
    movq %rsp, %rcx
    callq mbrtowc
    movq %rax, %rcx
    testq %rax, %rax
    movq $-1, %rax
    cmovnsq %rcx, %rax
    jmp .l340_1
.l340_0:
    xorl %eax, %eax
.l340_1:
    popq %rcx
    retq

mblen:
    pushq %rax
    movq $0, (%rsp)
    testq %rdi, %rdi
    je .l341_0
    movq %rsi, %rdx
    movq %rdi, %rsi
    movq %rsp, %rcx
    xorl %edi, %edi
    callq mbrtowc
    movq %rax, %rcx
    testq %rax, %rax
    movq $-1, %rax
    cmovnsq %rcx, %rax
    jmp .l341_1
.l341_0:
    xorl %eax, %eax
.l341_1:
    popq %rcx
    retq

wctomb:
    testq %rdi, %rdi
    je .l342_0
    pushq %rax
    callq wcrtomb
    addq $8, %rsp
    retq
.l342_0:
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
    jne .l343_0
    cmpq %rbx, %r15
    jae .l343_0
    movq %r8, %r13
    xorl %r14d, %r14d
.l343_1:
    movq %rbx, %rdx
    subq %r15, %rdx
    leaq 12(%rsp), %rdi
    movq %r15, %rsi
    movq %r13, %rcx
    callq mbrtowc
    cmpq $-2, %rax
    je .l343_2
    testq %rax, %rax
    js .l343_3
    testq %r12, %r12
    je .l343_4
    movl 12(%rsp), %ecx
    movl %ecx, (%r12,%r14,4)
    testq %rax, %rax
    jne .l343_5
    jmp .l343_6
.l343_4:
    testq %rax, %rax
    je .l343_7
.l343_5:
    testq %r12, %r12
    sete %cl
    addq %rax, %r15
    incq %r14
    cmpq %rbp, %r14
    setb %al
    orb %cl, %al
    cmpb $1, %al
    jne .l343_0
    cmpq %rbx, %r15
    jb .l343_1
    jmp .l343_0
.l343_2:
    movq %rbx, %r15
    jmp .l343_0
.l343_3:
    movq $-1, %r14
.l343_0:
    testq %r12, %r12
    je .l343_7
.l343_8:
    movq 16(%rsp), %rax
    movq %r15, (%rax)
.l343_7:
    movq %r14, %rax
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l343_6:
    xorl %r15d, %r15d
    jmp .l343_8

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
    je .l346_0
    movq %rcx, %r12
    movq %rdx, %r13
    xorl %r14d, %r14d
    leaq 12(%rsp), %rbp
.l346_1:
    movl (%rbx), %esi
    movq %rbp, %rdi
    callq wcrtomb
    testq %rax, %rax
    js .l346_2
    leaq (%rax,%r14), %rcx
    testq %r15, %r15
    je .l346_3
    cmpq %r12, %rcx
    ja .l346_4
.l346_3:
    testq %r15, %r15
    je .l346_5
    testq %rax, %rax
    je .l346_5
    leaq (%r15,%r14), %rdx
    xorl %esi, %esi
.l346_6:
    movb 12(%rsp,%rsi), %dil
    movb %dil, (%rdx,%rsi)
    incq %rsi
    cmpq %rax, %rsi
    jl .l346_6
.l346_5:
    cmpl $0, (%rbx)
    je .l346_7
    decq %r13
    addq $4, %rbx
    movq %rcx, %r14
    testq %r13, %r13
    jne .l346_1
    jmp .l346_8
.l346_0:
    xorl %ecx, %ecx
.l346_8:
    movq %rcx, %r14
    jmp .l346_9
.l346_2:
    movq $-1, %r14
.l346_9:
    testq %r15, %r15
    je .l346_10
.l346_4:
    movq 16(%rsp), %rax
    movq %rbx, (%rax)
.l346_10:
    movq %r14, %rax
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l346_7:
    testq %r15, %r15
    je .l346_10
    xorl %ebx, %ebx
    jmp .l346_4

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
.l353_0:
    cmpl $0, 4(%rdi,%rax,4)
    leaq 1(%rax), %rax
    jne .l353_0
    retq

wcsnlen:
    xorl %eax, %eax
    testq %rsi, %rsi
    je .l354_0
.l354_1:
    cmpl $0, (%rdi,%rax,4)
    je .l354_0
    incq %rax
    cmpq %rax, %rsi
    jne .l354_1
    movq %rsi, %rax
.l354_0:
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
    je .l357_0
    xorl %ecx, %ecx
.l357_1:
    movl %esi, (%rax,%rcx,4)
    incq %rcx
    cmpq %rcx, %rdx
    jne .l357_1
.l357_0:
    retq

wmemchr:
    testq %rdx, %rdx
    je .l358_0
    movq %rdi, %rax
.l358_1:
    cmpl %esi, (%rax)
    je .l358_2
    addq $4, %rax
    decq %rdx
    jne .l358_1
.l358_0:
    xorl %eax, %eax
.l358_2:
    retq

wmemcmp:
    testq %rdx, %rdx
    je .l359_0
    xorl %eax, %eax
.l359_1:
    movl (%rsi,%rax,4), %ecx
    cmpl %ecx, (%rdi,%rax,4)
    jne .l359_2
    incq %rax
    cmpq %rax, %rdx
    jne .l359_1
.l359_0:
    xorl %eax, %eax
    retq
.l359_2:
    setge %al
    movzbl %al, %eax
    leal -1(,%rax,2), %eax
    retq

wcpcpy:
    movq %rdi, %rax
    movl (%rsi), %ecx
    movl %ecx, (%rdi)
    testl %ecx, %ecx
    je .l360_0
    addq $4, %rsi
.l360_1:
    movl (%rsi), %ecx
    movl %ecx, 4(%rax)
    addq $4, %rax
    addq $4, %rsi
    testl %ecx, %ecx
    jne .l360_1
.l360_0:
    retq

wcscpy:
    movq %rdi, %rax
    movl (%rsi), %ecx
    movl %ecx, (%rdi)
    testl %ecx, %ecx
    je .l361_0
    movl $4, %ecx
.l361_1:
    movl (%rsi,%rcx), %edx
    movl %edx, (%rax,%rcx)
    addq $4, %rcx
    testl %edx, %edx
    jne .l361_1
.l361_0:
    retq

wcsncpy:
    movq %rdi, %rax
    xorl %ecx, %ecx
    testq %rdx, %rdx
    je .l362_0
.l362_1:
    movl (%rsi,%rcx,4), %edi
    testl %edi, %edi
    je .l362_0
    movl %edi, (%rax,%rcx,4)
    incq %rcx
    cmpq %rcx, %rdx
    jne .l362_1
    jmp .l362_2
.l362_0:
    cmpq %rdx, %rcx
    jae .l362_2
.l362_3:
    movl $0, (%rax,%rcx,4)
    incq %rcx
    cmpq %rcx, %rdx
    jne .l362_3
.l362_2:
    retq

wcscat:
    movq %rdi, %rax
    movq %rdi, %rcx
.l363_0:
    cmpl $0, (%rcx)
    leaq 4(%rcx), %rcx
    jne .l363_0
    movl (%rsi), %edx
    movl %edx, -4(%rcx)
    testl %edx, %edx
    je .l363_1
    addq $4, %rsi
.l363_2:
    movl (%rsi), %edx
    movl %edx, (%rcx)
    addq $4, %rsi
    addq $4, %rcx
    testl %edx, %edx
    jne .l363_2
.l363_1:
    retq

wcsncat:
    pushq %r15
    pushq %r14
    pushq %rbx
    movq %rdi, %rbx
    leaq -4(%rdi), %r14
.l364_0:
    cmpl $0, 4(%r14)
    leaq 4(%r14), %r14
    jne .l364_0
    xorl %r15d, %r15d
    testq %rdx, %rdx
    je .l364_1
.l364_2:
    cmpl $0, (%rsi,%r15,4)
    je .l364_1
    incq %r15
    cmpq %r15, %rdx
    jne .l364_2
    movq %rdx, %r15
.l364_1:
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
    je .l365_0
    decq %rdx
    xorl %ecx, %ecx
    xorl %eax, %eax
.l365_1:
    movl (%rdi,%rcx,4), %r8d
    cmpl (%rsi,%rcx,4), %r8d
    jne .l365_2
    testl %r8d, %r8d
    je .l365_3
    leaq 1(%rcx), %r8
    cmpq %rcx, %rdx
    movq %r8, %rcx
    jne .l365_1
.l365_3:
    retq
.l365_0:
    xorl %eax, %eax
    retq
.l365_2:
    setge %al
    movzbl %al, %eax
    leal -1(,%rax,2), %eax
    retq

wcscmp:
    xorl %ecx, %ecx
    xorl %eax, %eax
.l366_0:
    movl (%rdi,%rcx,4), %edx
    cmpl (%rsi,%rcx,4), %edx
    jne .l366_1
    testl %edx, %edx
    je .l366_2
    leaq 1(%rcx), %rdx
    cmpq $-2, %rcx
    movq %rdx, %rcx
    jne .l366_0
.l366_2:
    retq
.l366_1:
    setge %al
    movzbl %al, %eax
    leal -1(,%rax,2), %eax
    retq

wcscoll:
    xorl %ecx, %ecx
    xorl %eax, %eax
.l367_0:
    movl (%rdi,%rcx,4), %edx
    cmpl (%rsi,%rcx,4), %edx
    jne .l367_1
    testl %edx, %edx
    je .l367_2
    leaq 1(%rcx), %rdx
    cmpq $-2, %rcx
    movq %rdx, %rcx
    jne .l367_0
.l367_2:
    retq
.l367_1:
    setge %al
    movzbl %al, %eax
    leal -1(,%rax,2), %eax
    retq

wcschr:
    movq %rdi, %rax
    movl (%rdi), %ecx
.l368_0:
    cmpl %esi, %ecx
    je .l368_1
    testl %ecx, %ecx
    je .l368_2
    movl 4(%rax), %ecx
    addq $4, %rax
    jmp .l368_0
.l368_2:
    xorl %eax, %eax
.l368_1:
    retq

wcsrchr:
    xorl %eax, %eax
.l369_0:
    movl (%rdi), %ecx
    cmpl %esi, %ecx
    cmoveq %rdi, %rax
    addq $4, %rdi
    testl %ecx, %ecx
    jne .l369_0
    retq

wcsspn:
    movl (%rdi), %ecx
    testl %ecx, %ecx
    je .l370_0
    movl (%rsi), %edx
    addq $4, %rsi
    xorl %eax, %eax
.l370_1:
    cmpl %ecx, %edx
    je .l370_2
    movq %rsi, %r8
    movl %edx, %r9d
.l370_3:
    testl %r9d, %r9d
    je .l370_4
    movl (%r8), %r9d
    addq $4, %r8
    cmpl %ecx, %r9d
    jne .l370_3
.l370_2:
    movl 4(%rdi,%rax,4), %ecx
    incq %rax
    testl %ecx, %ecx
    jne .l370_1
.l370_4:
    retq
.l370_0:
    xorl %eax, %eax
    retq

wcscspn:
    movl (%rdi), %ecx
    testl %ecx, %ecx
    je .l371_0
    movl (%rsi), %edx
    addq $4, %rsi
    xorl %eax, %eax
.l371_1:
    cmpl %ecx, %edx
    je .l371_2
    movq %rsi, %r8
    movl %edx, %r9d
.l371_3:
    testl %r9d, %r9d
    je .l371_4
    movl (%r8), %r9d
    addq $4, %r8
    cmpl %ecx, %r9d
    jne .l371_3
    jmp .l371_2
.l371_4:
    movl 4(%rdi,%rax,4), %ecx
    incq %rax
    testl %ecx, %ecx
    jne .l371_1
    jmp .l371_2
.l371_0:
    xorl %eax, %eax
.l371_2:
    retq

wcspbrk:
    movl (%rdi), %ecx
    testl %ecx, %ecx
    je .l372_0
    movl (%rsi), %edx
    addq $4, %rsi
    xorl %eax, %eax
.l372_1:
    cmpl %ecx, %edx
    je .l372_2
    movq %rsi, %r8
    movl %edx, %r9d
.l372_3:
    testl %r9d, %r9d
    je .l372_4
    movl (%r8), %r9d
    addq $4, %r8
    cmpl %ecx, %r9d
    jne .l372_3
    jmp .l372_2
.l372_4:
    movl 4(%rdi,%rax,4), %ecx
    incq %rax
    testl %ecx, %ecx
    jne .l372_1
    jmp .l372_2
.l372_0:
    xorl %eax, %eax
.l372_2:
    leaq (%rdi,%rax,4), %rcx
    xorl %eax, %eax
    cmpl $0, (%rcx)
    cmovneq %rcx, %rax
    retq

wcsstr:
    movq %rdi, %rax
    xorl %ecx, %ecx
.l373_0:
    cmpl $0, (%rsi,%rcx,4)
    leaq 1(%rcx), %rcx
    jne .l373_0
    cmpq $1, %rcx
    jne .l373_1
.l373_2:
    retq
.l373_1:
    movl $2, %edx
.l373_3:
    movl -8(%rax,%rdx,4), %edi
    cmpl -8(%rsi,%rdx,4), %edi
    jne .l373_4
    testl %edi, %edi
    je .l373_2
    leaq 1(%rdx), %rdi
    cmpq %rdx, %rcx
    movq %rdi, %rdx
    jne .l373_3
    jmp .l373_2
.l373_4:
    cmpl $0, (%rax)
    je .l373_5
    addq $4, %rax
    jmp .l373_1
.l373_5:
    xorl %eax, %eax
    retq

wcstok:
    testq %rdi, %rdi
    jne .l374_0
    movq (%rdx), %rdi
    testq %rdi, %rdi
    je .l374_1
.l374_0:
    movl (%rdi), %ecx
    testl %ecx, %ecx
    je .l374_2
    movl (%rsi), %eax
    leaq 4(%rsi), %r9
    xorl %r8d, %r8d
.l374_3:
    cmpl %ecx, %eax
    je .l374_4
    movq %r9, %r10
    movl %eax, %r11d
.l374_5:
    testl %r11d, %r11d
    je .l374_6
    movl (%r10), %r11d
    addq $4, %r10
    cmpl %ecx, %r11d
    jne .l374_5
.l374_4:
    movl 4(%rdi,%r8,4), %ecx
    incq %r8
    testl %ecx, %ecx
    jne .l374_3
.l374_2:
    movq $0, (%rdx)
.l374_1:
    xorl %eax, %eax
    retq
.l374_6:
    leaq (%rdi,%r8,4), %rax
    movl (%rsi), %r8d
    addq $4, %rsi
    xorl %edi, %edi
.l374_7:
    cmpl %ecx, %r8d
    je .l374_8
    movq %rsi, %r9
    movl %r8d, %r10d
.l374_9:
    testl %r10d, %r10d
    je .l374_10
    movl (%r9), %r10d
    addq $4, %r9
    cmpl %ecx, %r10d
    jne .l374_9
    jmp .l374_8
.l374_10:
    movl 4(%rax,%rdi,4), %ecx
    incq %rdi
    testl %ecx, %ecx
    jne .l374_7
.l374_8:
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
.l375_0:
    cmpl $0, (%rbx,%r14)
    leaq 4(%r14), %r14
    jne .l375_0
    movq %r14, %rdi
    callq malloc
    testq %rax, %rax
    je .l375_1
    movq %rax, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    addq $8, %rsp
    popq %rbx
    popq %r14
    jmp memcpy
.l375_1:
    xorl %eax, %eax
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq

__lasm_in_class:
    xorl %eax, %eax
    cmpl $0, __lasm_utf8(%rip)
    je .l376_0
    testl %edx, %edx
    jle .l376_0
    xorl %eax, %eax
.l376_1:
    leal (%rax,%rdx), %r8d
    movl %r8d, %ecx
    shrl $31, %ecx
    addl %r8d, %ecx
    sarl %ecx
    movslq %ecx, %r8
    cmpl %edi, (%rsi,%r8,4)
    ja .l376_2
    incl %ecx
    movl %ecx, %eax
    jmp .l376_3
.l376_2:
    movl %ecx, %edx
.l376_3:
    cmpl %edx, %eax
    jl .l376_1
    andl $1, %eax
.l376_0:
    retq

__lasm_other_case:
    cmpl $0, __lasm_utf8(%rip)
    je .l377_0
    xorl %eax, %eax
    testl %edx, %edx
    jle .l377_1
    movl %edx, %ecx
.l377_2:
    leal (%rcx,%rax), %r9d
    movl %r9d, %r8d
    shrl $31, %r8d
    addl %r9d, %r8d
    sarl %r8d
    leal 1(,%r8,4), %r9d
    movslq %r9d, %r9
    cmpl %edi, (%rsi,%r9,4)
    jb .l377_3
    movl %r8d, %ecx
    jmp .l377_4
.l377_3:
    incl %r8d
    movl %r8d, %eax
.l377_4:
    cmpl %ecx, %eax
    jl .l377_2
.l377_1:
    cmpl %edx, %eax
    jge .l377_0
    shll $2, %eax
    movslq %eax, %rcx
    movl %edi, %eax
    subl (%rsi,%rcx,4), %eax
    jb .l377_0
    xorl %edx, %edx
    divl 8(%rsi,%rcx,4)
    testl %edx, %edx
    jne .l377_0
    addl 12(%rsi,%rcx,4), %edi
.l377_0:
    movl %edi, %eax
    retq

towlower:
    cmpl $127, %edi
    ja .l378_0
    leal -65(%rdi), %ecx
    leal 32(%rdi), %eax
    cmpl $26, %ecx
    cmovael %edi, %eax
    retq
.l378_0:
    movl $__lasm_to_lower, %esi
    movl $182, %edx
    jmp __lasm_other_case

towupper:
    cmpl $127, %edi
    ja .l379_0
    leal -97(%rdi), %ecx
    leal -32(%rdi), %eax
    cmpl $26, %ecx
    cmovael %edi, %eax
    retq
.l379_0:
    movl $__lasm_to_upper, %esi
    movl $200, %edx
    jmp __lasm_other_case

iswupper:
    cmpl $127, %edi
    ja .l380_0
    addl $-65, %edi
    xorl %eax, %eax
    cmpl $26, %edi
    setb %al
    retq
.l380_0:
    movl $__lasm_wide_upper, %esi
    movl $1308, %edx
    jmp __lasm_in_class

iswlower:
    cmpl $127, %edi
    ja .l381_0
    addl $-97, %edi
    xorl %eax, %eax
    cmpl $26, %edi
    setb %al
    retq
.l381_0:
    movl $__lasm_wide_lower, %esi
    movl $1342, %edx
    jmp __lasm_in_class

iswdigit:
    addl $-48, %edi
    xorl %eax, %eax
    cmpl $10, %edi
    setb %al
    retq

iswalpha:
    cmpl $127, %edi
    ja .l383_0
    orl $32, %edi
    addl $-97, %edi
    xorl %eax, %eax
    cmpl $26, %edi
    setb %al
    retq
.l383_0:
    movl $__lasm_wide_alpha, %esi
    movl $1544, %edx
    jmp __lasm_in_class

iswalnum:
    leal -58(%rdi), %ecx
    movl $1, %eax
    cmpl $-11, %ecx
    ja .l384_0
    cmpl $127, %edi
    ja .l384_1
    orl $32, %edi
    addl $-97, %edi
    xorl %eax, %eax
    cmpl $26, %edi
    setb %al
.l384_0:
    retq
.l384_1:
    movl $__lasm_wide_alpha, %esi
    movl $1544, %edx
    jmp __lasm_in_class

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
    cmpl $128, %edi
    jb .l386_0
    cmpl $0, __lasm_utf8(%rip)
    je .l386_0
    movl $1, %eax
    cmpl $5760, %edi
    je .l386_1
    cmpl $8199, %edi
    je .l386_2
    leal -8192(%rdi), %ecx
    cmpl $11, %ecx
    jb .l386_1
.l386_2:
    leal -8232(%rdi), %ecx
    cmpl $55, %ecx
    ja .l386_3
    movabsq $36028797018963971, %rdx
    btq %rcx, %rdx
    jb .l386_1
.l386_3:
    cmpl $12288, %edi
    jne .l386_4
.l386_1:
    retq
.l386_0:
    cmpl $32, %edi
    sete %al
    addl $-9, %edi
    cmpl $5, %edi
    setb %cl
    orb %al, %cl
    movzbl %cl, %eax
    retq
.l386_4:
    xorl %eax, %eax
    retq

iswblank:
    pushq %rbx
    movl %edi, %ebx
    cmpl $127, %edi
    ja .l387_0
    cmpl $32, %ebx
    sete %cl
    cmpl $9, %ebx
    sete %al
    orb %cl, %al
    jmp .l387_1
.l387_0:
    movl %ebx, %edi
    callq iswspace
    testl %eax, %eax
    setne %cl
    andl $-2, %ebx
    cmpl $8232, %ebx
    setne %al
    andb %cl, %al
.l387_1:
    movzbl %al, %eax
    popq %rbx
    retq

iswcntrl:
    movl $1, %eax
    cmpl $32, %edi
    jb .l388_0
    cmpl $127, %edi
    je .l388_0
    cmpl $0, __lasm_utf8(%rip)
    je .l388_1
    movl %edi, %eax
    andl $-32, %eax
    cmpl $128, %eax
    sete %al
    andl $-2, %edi
    cmpl $8232, %edi
    sete %cl
    orb %al, %cl
    movzbl %cl, %eax
.l388_0:
    retq
.l388_1:
    xorl %eax, %eax
    retq

iswgraph:
    cmpl $127, %edi
    ja .l389_0
    addl $-33, %edi
    xorl %eax, %eax
    cmpl $94, %edi
    setb %al
    retq
.l389_0:
    movl $__lasm_wide_graph, %esi
    movl $1426, %edx
    jmp __lasm_in_class

iswprint:
    pushq %rbx
    movl %edi, %ebx
    cmpl $127, %edi
    ja .l390_0
    addl $-32, %ebx
    xorl %eax, %eax
    cmpl $95, %ebx
    setb %al
    jmp .l390_1
.l390_0:
    movl $__lasm_wide_graph, %esi
    movl %ebx, %edi
    movl $1426, %edx
    callq __lasm_in_class
    movl %eax, %ecx
    movl $1, %eax
    testl %ecx, %ecx
    je .l390_2
.l390_1:
    popq %rbx
    retq
.l390_2:
    movl %ebx, %edi
    popq %rbx
    jmp iswblank

iswpunct:
    pushq %rbx
    movl %edi, %ebx
    cmpl $127, %edi
    ja .l391_0
    leal -33(%rbx), %ecx
    xorl %eax, %eax
    cmpl $94, %ecx
    setb %al
    jmp .l391_1
.l391_0:
    movl $__lasm_wide_graph, %esi
    movl %ebx, %edi
    movl $1426, %edx
    callq __lasm_in_class
.l391_1:
    testl %eax, %eax
    je .l391_2
    movl %ebx, %edi
    callq iswalnum
    xorl $1, %eax
    jmp .l391_3
.l391_2:
    xorl %eax, %eax
.l391_3:
    popq %rbx
    retq

wcwidth:
    pushq %rbx
    movl %edi, %ebx
    cmpl $127, %edi
    ja .l392_0
    leal -32(%rbx), %eax
    xorl %ecx, %ecx
    negl %ebx
    sbbl %ecx, %ecx
    cmpl $95, %eax
    movl $1, %eax
    cmovael %ecx, %eax
    jmp .l392_1
.l392_0:
    movl $__lasm_wide_none, %esi
    movl %ebx, %edi
    movl $712, %edx
    callq __lasm_in_class
    movl %eax, %ecx
    xorl %eax, %eax
    testl %ecx, %ecx
    jne .l392_1
    movl $__lasm_wide_double, %esi
    movl %ebx, %edi
    movl $254, %edx
    callq __lasm_in_class
    movl %eax, %ecx
    movl $2, %eax
    testl %ecx, %ecx
    jne .l392_1
    movl %ebx, %edi
    callq iswprint
    movl %eax, %ecx
    xorl %eax, %eax
    cmpl $1, %ecx
    sbbl %eax, %eax
    orl $1, %eax
.l392_1:
    popq %rbx
    retq

wcswidth:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    pushq %rax
    testq %rsi, %rsi
    je .l393_0
    movq %rsi, %r14
    movq %rdi, %r15
    xorl %r12d, %r12d
    xorl %ebx, %ebx
.l393_1:
    movl (%r15,%r12,4), %edi
    testl %edi, %edi
    je .l393_2
    callq wcwidth
    testl %eax, %eax
    js .l393_3
    addl %eax, %ebx
    incq %r12
    cmpq %r12, %r14
    jne .l393_1
    jmp .l393_2
.l393_0:
    xorl %ebx, %ebx
    jmp .l393_2
.l393_3:
    movl $-1, %ebx
.l393_2:
    movl %ebx, %eax
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq

wctype:
    pushq %r15
    pushq %r14
    pushq %rbx
    movq %rdi, %r14
    movl $1, %ebx
    movl $__lasm_class_names, %r15d
.l394_0:
    movq %r14, %rdi
    movq %r15, %rsi
    callq strcmp
    testl %eax, %eax
    je .l394_1
    incq %rbx
    addq $8, %r15
    cmpq $13, %rbx
    jne .l394_0
    xorl %ebx, %ebx
.l394_1:
    movq %rbx, %rax
    popq %rbx
    popq %r14
    popq %r15
    retq

iswctype:
    cmpq $6, %rsi
    jg .l395_0
    cmpq $3, %rsi
    jg .l395_1
    cmpq $1, %rsi
    je .l395_2
    cmpq $2, %rsi
    je .l395_3
    movl $0, %eax
    cmpq $3, %rsi
    jne .l395_4
    jmp iswblank
.l395_0:
    cmpq $9, %rsi
    jg .l395_5
    cmpq $7, %rsi
    je .l395_6
    cmpq $8, %rsi
    je .l395_7
    movl $0, %eax
    cmpq $9, %rsi
    jne .l395_4
    jmp iswpunct
.l395_1:
    cmpq $4, %rsi
    je .l395_8
    cmpq $5, %rsi
    je .l395_9
    movl $0, %eax
    cmpq $6, %rsi
    jne .l395_4
    cmpl $127, %edi
    ja .l395_10
    addl $-33, %edi
    xorl %eax, %eax
    cmpl $94, %edi
    jmp .l395_11
.l395_5:
    cmpq $10, %rsi
    je .l395_12
    cmpq $11, %rsi
    je .l395_13
    movl $0, %eax
    cmpq $12, %rsi
    jne .l395_4
    leal -48(%rdi), %eax
    cmpl $10, %eax
    setb %al
    orl $32, %edi
    addl $-97, %edi
    cmpl $6, %edi
    setb %cl
    jmp .l395_14
.l395_2:
    jmp iswalnum
.l395_6:
    cmpl $127, %edi
    jbe .l395_15
    movl $__lasm_wide_lower, %esi
    movl $1342, %edx
    jmp __lasm_in_class
.l395_8:
    movl $1, %eax
    cmpl $32, %edi
    jb .l395_4
    cmpl $127, %edi
    je .l395_4
    cmpl $0, __lasm_utf8(%rip)
    movl $0, %eax
    je .l395_4
    movl %edi, %eax
    andl $-32, %eax
    cmpl $128, %eax
    sete %al
    andl $-2, %edi
    cmpl $8232, %edi
    sete %cl
.l395_14:
    orb %al, %cl
    movzbl %cl, %eax
    retq
.l395_12:
    jmp iswspace
.l395_3:
    cmpl $127, %edi
    ja .l395_16
    orl $32, %edi
.l395_15:
    addl $-97, %edi
    jmp .l395_17
.l395_7:
    jmp iswprint
.l395_9:
    addl $-48, %edi
    xorl %eax, %eax
    cmpl $10, %edi
    jmp .l395_11
.l395_13:
    cmpl $127, %edi
    ja .l395_18
    addl $-65, %edi
.l395_17:
    xorl %eax, %eax
    cmpl $26, %edi
.l395_11:
    setb %al
.l395_4:
    retq
.l395_10:
    movl $__lasm_wide_graph, %esi
    movl $1426, %edx
    jmp __lasm_in_class
.l395_16:
    movl $__lasm_wide_alpha, %esi
    movl $1544, %edx
    jmp __lasm_in_class
.l395_18:
    movl $__lasm_wide_upper, %esi
    movl $1308, %edx
    jmp __lasm_in_class

wctrans:
    pushq %rbx
    movq %rdi, %rbx
    movl $.l396_0, %esi
    callq strcmp
    testl %eax, %eax
    je .l396_1
    movl $.l396_2, %esi
    movq %rbx, %rdi
    callq strcmp
    movl %eax, %ecx
    xorl %eax, %eax
    testl %ecx, %ecx
    sete %al
    addl %eax, %eax
    jmp .l396_3
.l396_1:
    movl $1, %eax
.l396_3:
    popq %rbx
    retq
    .section .rodata
.l396_0:
    .asciz "tolower"
.l396_2:
    .asciz "toupper"
    .balign 4

towctrans:
    cmpq $2, %rsi
    je .l397_0
    cmpq $1, %rsi
    jne .l397_1
    cmpl $127, %edi
    ja .l397_2
    leal -65(%rdi), %eax
    leal 32(%rdi), %ecx
    jmp .l397_3
.l397_0:
    cmpl $127, %edi
    ja .l397_4
    leal -97(%rdi), %eax
    leal -32(%rdi), %ecx
.l397_3:
    cmpl $26, %eax
    cmovael %edi, %ecx
    movl %ecx, %edi
.l397_1:
    movl %edi, %eax
    retq
.l397_2:
    movl $__lasm_to_lower, %esi
    movl $182, %edx
    jmp __lasm_other_case
.l397_4:
    movl $__lasm_to_upper, %esi
    movl $200, %edx
    jmp __lasm_other_case

wcscasecmp:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %r15d, %r15d
.l398_0:
    movl (%r14,%r15), %edi
    cmpl $127, %edi
    ja .l398_1
    leal -65(%rdi), %eax
    leal 32(%rdi), %ebp
    cmpl $26, %eax
    cmovael %edi, %ebp
    jmp .l398_2
.l398_1:
    movl $__lasm_to_lower, %esi
    movl $182, %edx
    callq __lasm_other_case
    movl %eax, %ebp
.l398_2:
    movl (%rbx,%r15), %edi
    cmpl $127, %edi
    ja .l398_3
    leal -65(%rdi), %ecx
    leal 32(%rdi), %eax
    cmpl $26, %ecx
    cmovael %edi, %eax
    jmp .l398_4
.l398_3:
    movl $__lasm_to_lower, %esi
    movl $182, %edx
    callq __lasm_other_case
.l398_4:
    cmpl %eax, %ebp
    jne .l398_5
    testl %ebp, %ebp
    je .l398_6
    addq $4, %r15
    jmp .l398_0
.l398_5:
    xorl %ecx, %ecx
    cmpl %eax, %ebp
    sbbl %ecx, %ecx
    orl $1, %ecx
    jmp .l398_7
.l398_6:
    xorl %ecx, %ecx
.l398_7:
    movl %ecx, %eax
    addq $8, %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq

wcstol:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movl %edx, -44(%rbp)
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %r13d, %r13d
    movabsq $36028797018964075, %r15
.l399_0:
    movl (%r14,%r13,4), %r12d
    cmpl $127, %r12d
    jg .l399_1
    leal -58(%r12), %eax
    cmpl $-11, %eax
    ja .l399_2
    movl %r12d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l399_2
.l399_1:
    movl %r12d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l399_2
    addl $-40, %r12d
    cmpl $55, %r12d
    ja .l399_3
    btq %r12, %r15
    jae .l399_3
.l399_2:
    incq %r13
    jmp .l399_0
.l399_3:
    movq %rsp, %r12
    leaq 16(%r13), %rax
    andq $-16, %rax
    subq %rax, %r12
    movq %r12, %rsp
    testq %r13, %r13
    je .l399_4
    xorl %eax, %eax
.l399_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r12,%rax)
    incq %rax
    cmpq %rax, %r13
    jne .l399_5
.l399_4:
    movb $0, (%r12,%r13)
    leaq -56(%rbp), %rsi
    movq %r12, %rdi
    movl -44(%rbp), %edx
    callq strtol
    testq %rbx, %rbx
    je .l399_6
    movq -56(%rbp), %rcx
    subq %r12, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l399_6:
    leaq -40(%rbp), %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

__isoc23_wcstol:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movl %edx, -44(%rbp)
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %r13d, %r13d
    movabsq $36028797018964075, %r15
.l400_0:
    movl (%r14,%r13,4), %r12d
    cmpl $127, %r12d
    jg .l400_1
    leal -58(%r12), %eax
    cmpl $-11, %eax
    ja .l400_2
    movl %r12d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l400_2
.l400_1:
    movl %r12d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l400_2
    addl $-40, %r12d
    cmpl $55, %r12d
    ja .l400_3
    btq %r12, %r15
    jae .l400_3
.l400_2:
    incq %r13
    jmp .l400_0
.l400_3:
    movq %rsp, %r12
    leaq 16(%r13), %rax
    andq $-16, %rax
    subq %rax, %r12
    movq %r12, %rsp
    testq %r13, %r13
    je .l400_4
    xorl %eax, %eax
.l400_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r12,%rax)
    incq %rax
    cmpq %rax, %r13
    jne .l400_5
.l400_4:
    movb $0, (%r12,%r13)
    leaq -56(%rbp), %rsi
    movq %r12, %rdi
    movl -44(%rbp), %edx
    callq __isoc23_strtol
    testq %rbx, %rbx
    je .l400_6
    movq -56(%rbp), %rcx
    subq %r12, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l400_6:
    leaq -40(%rbp), %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

wcstoul:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movl %edx, -44(%rbp)
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %r13d, %r13d
    movabsq $36028797018964075, %r15
.l401_0:
    movl (%r14,%r13,4), %r12d
    cmpl $127, %r12d
    jg .l401_1
    leal -58(%r12), %eax
    cmpl $-11, %eax
    ja .l401_2
    movl %r12d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l401_2
.l401_1:
    movl %r12d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l401_2
    addl $-40, %r12d
    cmpl $55, %r12d
    ja .l401_3
    btq %r12, %r15
    jae .l401_3
.l401_2:
    incq %r13
    jmp .l401_0
.l401_3:
    movq %rsp, %r12
    leaq 16(%r13), %rax
    andq $-16, %rax
    subq %rax, %r12
    movq %r12, %rsp
    testq %r13, %r13
    je .l401_4
    xorl %eax, %eax
.l401_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r12,%rax)
    incq %rax
    cmpq %rax, %r13
    jne .l401_5
.l401_4:
    movb $0, (%r12,%r13)
    leaq -56(%rbp), %rsi
    movq %r12, %rdi
    movl -44(%rbp), %edx
    callq strtoul
    testq %rbx, %rbx
    je .l401_6
    movq -56(%rbp), %rcx
    subq %r12, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l401_6:
    leaq -40(%rbp), %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

__isoc23_wcstoul:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movl %edx, -44(%rbp)
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %r13d, %r13d
    movabsq $36028797018964075, %r15
.l402_0:
    movl (%r14,%r13,4), %r12d
    cmpl $127, %r12d
    jg .l402_1
    leal -58(%r12), %eax
    cmpl $-11, %eax
    ja .l402_2
    movl %r12d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l402_2
.l402_1:
    movl %r12d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l402_2
    addl $-40, %r12d
    cmpl $55, %r12d
    ja .l402_3
    btq %r12, %r15
    jae .l402_3
.l402_2:
    incq %r13
    jmp .l402_0
.l402_3:
    movq %rsp, %r12
    leaq 16(%r13), %rax
    andq $-16, %rax
    subq %rax, %r12
    movq %r12, %rsp
    testq %r13, %r13
    je .l402_4
    xorl %eax, %eax
.l402_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r12,%rax)
    incq %rax
    cmpq %rax, %r13
    jne .l402_5
.l402_4:
    movb $0, (%r12,%r13)
    leaq -56(%rbp), %rsi
    movq %r12, %rdi
    movl -44(%rbp), %edx
    callq __isoc23_strtoul
    testq %rbx, %rbx
    je .l402_6
    movq -56(%rbp), %rcx
    subq %r12, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l402_6:
    leaq -40(%rbp), %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

wcstoll:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movl %edx, -44(%rbp)
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %r13d, %r13d
    movabsq $36028797018964075, %r15
.l403_0:
    movl (%r14,%r13,4), %r12d
    cmpl $127, %r12d
    jg .l403_1
    leal -58(%r12), %eax
    cmpl $-11, %eax
    ja .l403_2
    movl %r12d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l403_2
.l403_1:
    movl %r12d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l403_2
    addl $-40, %r12d
    cmpl $55, %r12d
    ja .l403_3
    btq %r12, %r15
    jae .l403_3
.l403_2:
    incq %r13
    jmp .l403_0
.l403_3:
    movq %rsp, %r12
    leaq 16(%r13), %rax
    andq $-16, %rax
    subq %rax, %r12
    movq %r12, %rsp
    testq %r13, %r13
    je .l403_4
    xorl %eax, %eax
.l403_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r12,%rax)
    incq %rax
    cmpq %rax, %r13
    jne .l403_5
.l403_4:
    movb $0, (%r12,%r13)
    leaq -56(%rbp), %rsi
    movq %r12, %rdi
    movl -44(%rbp), %edx
    callq strtoll
    testq %rbx, %rbx
    je .l403_6
    movq -56(%rbp), %rcx
    subq %r12, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l403_6:
    leaq -40(%rbp), %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

__isoc23_wcstoll:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movl %edx, -44(%rbp)
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %r13d, %r13d
    movabsq $36028797018964075, %r15
.l404_0:
    movl (%r14,%r13,4), %r12d
    cmpl $127, %r12d
    jg .l404_1
    leal -58(%r12), %eax
    cmpl $-11, %eax
    ja .l404_2
    movl %r12d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l404_2
.l404_1:
    movl %r12d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l404_2
    addl $-40, %r12d
    cmpl $55, %r12d
    ja .l404_3
    btq %r12, %r15
    jae .l404_3
.l404_2:
    incq %r13
    jmp .l404_0
.l404_3:
    movq %rsp, %r12
    leaq 16(%r13), %rax
    andq $-16, %rax
    subq %rax, %r12
    movq %r12, %rsp
    testq %r13, %r13
    je .l404_4
    xorl %eax, %eax
.l404_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r12,%rax)
    incq %rax
    cmpq %rax, %r13
    jne .l404_5
.l404_4:
    movb $0, (%r12,%r13)
    leaq -56(%rbp), %rsi
    movq %r12, %rdi
    movl -44(%rbp), %edx
    callq __isoc23_strtoll
    testq %rbx, %rbx
    je .l404_6
    movq -56(%rbp), %rcx
    subq %r12, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l404_6:
    leaq -40(%rbp), %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

wcstoull:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movl %edx, -44(%rbp)
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %r13d, %r13d
    movabsq $36028797018964075, %r15
.l405_0:
    movl (%r14,%r13,4), %r12d
    cmpl $127, %r12d
    jg .l405_1
    leal -58(%r12), %eax
    cmpl $-11, %eax
    ja .l405_2
    movl %r12d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l405_2
.l405_1:
    movl %r12d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l405_2
    addl $-40, %r12d
    cmpl $55, %r12d
    ja .l405_3
    btq %r12, %r15
    jae .l405_3
.l405_2:
    incq %r13
    jmp .l405_0
.l405_3:
    movq %rsp, %r12
    leaq 16(%r13), %rax
    andq $-16, %rax
    subq %rax, %r12
    movq %r12, %rsp
    testq %r13, %r13
    je .l405_4
    xorl %eax, %eax
.l405_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r12,%rax)
    incq %rax
    cmpq %rax, %r13
    jne .l405_5
.l405_4:
    movb $0, (%r12,%r13)
    leaq -56(%rbp), %rsi
    movq %r12, %rdi
    movl -44(%rbp), %edx
    callq strtoull
    testq %rbx, %rbx
    je .l405_6
    movq -56(%rbp), %rcx
    subq %r12, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l405_6:
    leaq -40(%rbp), %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

__isoc23_wcstoull:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movl %edx, -44(%rbp)
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %r13d, %r13d
    movabsq $36028797018964075, %r15
.l406_0:
    movl (%r14,%r13,4), %r12d
    cmpl $127, %r12d
    jg .l406_1
    leal -58(%r12), %eax
    cmpl $-11, %eax
    ja .l406_2
    movl %r12d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l406_2
.l406_1:
    movl %r12d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l406_2
    addl $-40, %r12d
    cmpl $55, %r12d
    ja .l406_3
    btq %r12, %r15
    jae .l406_3
.l406_2:
    incq %r13
    jmp .l406_0
.l406_3:
    movq %rsp, %r12
    leaq 16(%r13), %rax
    andq $-16, %rax
    subq %rax, %r12
    movq %r12, %rsp
    testq %r13, %r13
    je .l406_4
    xorl %eax, %eax
.l406_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r12,%rax)
    incq %rax
    cmpq %rax, %r13
    jne .l406_5
.l406_4:
    movb $0, (%r12,%r13)
    leaq -56(%rbp), %rsi
    movq %r12, %rdi
    movl -44(%rbp), %edx
    callq __isoc23_strtoull
    testq %rbx, %rbx
    je .l406_6
    movq -56(%rbp), %rcx
    subq %r12, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l406_6:
    leaq -40(%rbp), %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

wcstof:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %r12d, %r12d
    movabsq $36028797018964075, %r13
.l407_0:
    movl (%r14,%r12,4), %r15d
    cmpl $127, %r15d
    jg .l407_1
    leal -58(%r15), %eax
    cmpl $-11, %eax
    ja .l407_2
    movl %r15d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l407_2
.l407_1:
    movl %r15d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l407_2
    addl $-40, %r15d
    cmpl $55, %r15d
    ja .l407_3
    btq %r15, %r13
    jae .l407_3
.l407_2:
    incq %r12
    jmp .l407_0
.l407_3:
    movq %rsp, %r15
    leaq 16(%r12), %rax
    andq $-16, %rax
    subq %rax, %r15
    movq %r15, %rsp
    testq %r12, %r12
    je .l407_4
    xorl %eax, %eax
.l407_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r15,%rax)
    incq %rax
    cmpq %rax, %r12
    jne .l407_5
.l407_4:
    movb $0, (%r15,%r12)
    leaq -48(%rbp), %rsi
    movq %r15, %rdi
    callq strtof
    testq %rbx, %rbx
    je .l407_6
    movq -48(%rbp), %rax
    subq %r15, %rax
    leaq (%r14,%rax,4), %rax
    movq %rax, (%rbx)
.l407_6:
    leaq -40(%rbp), %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

wcstod:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %r12d, %r12d
    movabsq $36028797018964075, %r13
.l408_0:
    movl (%r14,%r12,4), %r15d
    cmpl $127, %r15d
    jg .l408_1
    leal -58(%r15), %eax
    cmpl $-11, %eax
    ja .l408_2
    movl %r15d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l408_2
.l408_1:
    movl %r15d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l408_2
    addl $-40, %r15d
    cmpl $55, %r15d
    ja .l408_3
    btq %r15, %r13
    jae .l408_3
.l408_2:
    incq %r12
    jmp .l408_0
.l408_3:
    movq %rsp, %r15
    leaq 16(%r12), %rax
    andq $-16, %rax
    subq %rax, %r15
    movq %r15, %rsp
    testq %r12, %r12
    je .l408_4
    xorl %eax, %eax
.l408_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r15,%rax)
    incq %rax
    cmpq %rax, %r12
    jne .l408_5
.l408_4:
    movb $0, (%r15,%r12)
    leaq -48(%rbp), %rsi
    movq %r15, %rdi
    callq strtod
    testq %rbx, %rbx
    je .l408_6
    movq -48(%rbp), %rax
    subq %r15, %rax
    leaq (%r14,%rax,4), %rax
    movq %rax, (%rbx)
.l408_6:
    leaq -40(%rbp), %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

wcstold:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %r14
    xorl %r12d, %r12d
    movabsq $36028797018964075, %r13
.l409_0:
    movl (%r14,%r12,4), %r15d
    cmpl $127, %r15d
    jg .l409_1
    leal -58(%r15), %eax
    cmpl $-11, %eax
    ja .l409_2
    movl %r15d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l409_2
.l409_1:
    movl %r15d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l409_2
    addl $-40, %r15d
    cmpl $55, %r15d
    ja .l409_3
    btq %r15, %r13
    jae .l409_3
.l409_2:
    incq %r12
    jmp .l409_0
.l409_3:
    movq %rsp, %r15
    leaq 16(%r12), %rax
    andq $-16, %rax
    subq %rax, %r15
    movq %r15, %rsp
    testq %r12, %r12
    je .l409_4
    xorl %eax, %eax
.l409_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r15,%rax)
    incq %rax
    cmpq %rax, %r12
    jne .l409_5
.l409_4:
    movb $0, (%r15,%r12)
    leaq -48(%rbp), %rsi
    movq %r15, %rdi
    callq strtold
    testq %rbx, %rbx
    je .l409_6
    movq -48(%rbp), %rax
    subq %r15, %rax
    leaq (%r14,%rax,4), %rax
    movq %rax, (%rbx)
.l409_6:
    leaq -40(%rbp), %rsp
    popq %rbx
    popq %r12
    popq %r13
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
.l410_0:
    movq %rbx, %rdi
    callq fgetc
    testl %eax, %eax
    js .l410_1
    movb %al, 11(%rsp)
    movl $1, %edx
    movq %r15, %rdi
    movq %r12, %rsi
    movq %r14, %rcx
    callq mbrtowc
    testq %rax, %rax
    jns .l410_2
    cmpq $-1, %rax
    jne .l410_0
    movl $-1, %eax
    jmp .l410_3
.l410_1:
    movl $-1, %eax
    cmpl $0, 20(%rsp)
    je .l410_3
    movl $84, __lasm_errno(%rip)
    jmp .l410_3
.l410_2:
    movl 12(%rsp), %eax
.l410_3:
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
.l413_0:
    cmpq %r12, %r15
    je .l413_1
    movq %r14, %rdi
    callq fgetwc
    cmpl $-1, %eax
    je .l413_2
    movl %eax, (%rbx,%r12,4)
    incq %r12
    cmpl $10, %eax
    jne .l413_0
.l413_2:
    movl %r12d, %r15d
.l413_1:
    testl %r15d, %r15d
    je .l413_3
    movslq %r15d, %rax
    movl $0, (%rbx,%rax,4)
    jmp .l413_4
.l413_3:
    xorl %ebx, %ebx
.l413_4:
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
    ja .l414_0
    pushq %rbx
    movl %edi, %ebx
    callq ungetc
    testl %eax, %eax
    movl $-1, %eax
    cmovnsl %ebx, %eax
    popq %rbx
.l414_0:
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
    jle .l415_0
    movq %rax, %r15
    leaq 12(%rsp), %rdi
    movl $1, %esi
    movq %rax, %rdx
    movq %r14, %rcx
    callq fwrite
    cmpq %r15, %rax
    movl $-1, %eax
    cmovel %ebx, %eax
    jmp .l415_1
.l415_0:
    movl $-1, %eax
.l415_1:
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
    je .l418_0
    movq %rsi, %rbx
    leaq 16(%rsp), %r14
    leaq 8(%rsp), %r15
    movl $-1, %ebp
.l418_1:
    movl $256, %ecx
    movq %r14, %rdi
    movq %r15, %rsi
    movq $-1, %rdx
    callq wcsnrtombs
    testq %rax, %rax
    js .l418_2
    movq %rax, %r12
    movl $1, %esi
    movq %r14, %rdi
    movq %rax, %rdx
    movq %rbx, %rcx
    callq fwrite
    cmpq %r12, %rax
    jne .l418_2
    cmpq $0, 8(%rsp)
    jne .l418_1
.l418_0:
    movl $1, %ebp
.l418_2:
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

__lasm_wide_alpha:
    .long 65, 91, 97, 123, 170, 171, 181, 182
    .long 186, 187, 192, 215, 216, 247, 248, 706
    .long 710, 722, 736, 741, 748, 749, 750, 751
    .long 837, 838, 880, 885, 886, 888, 890, 894
    .long 895, 896, 902, 903, 904, 907, 908, 909
    .long 910, 930, 931, 1014, 1015, 1154, 1162, 1328
    .long 1329, 1367, 1369, 1370, 1376, 1417, 1456, 1470
    .long 1471, 1472, 1473, 1475, 1476, 1478, 1479, 1480
    .long 1488, 1515, 1519, 1523, 1552, 1563, 1568, 1624
    .long 1625, 1642, 1646, 1748, 1749, 1757, 1761, 1769
    .long 1773, 1789, 1791, 1792, 1808, 1856, 1869, 1970
    .long 1984, 2027, 2036, 2038, 2042, 2043, 2048, 2072
    .long 2074, 2093, 2112, 2137, 2144, 2155, 2160, 2184
    .long 2185, 2191, 2208, 2250, 2260, 2272, 2275, 2282
    .long 2288, 2364, 2365, 2381, 2382, 2385, 2389, 2404
    .long 2406, 2416, 2417, 2436, 2437, 2445, 2447, 2449
    .long 2451, 2473, 2474, 2481, 2482, 2483, 2486, 2490
    .long 2493, 2501, 2503, 2505, 2507, 2509, 2510, 2511
    .long 2519, 2520, 2524, 2526, 2527, 2532, 2534, 2546
    .long 2556, 2557, 2561, 2564, 2565, 2571, 2575, 2577
    .long 2579, 2601, 2602, 2609, 2610, 2612, 2613, 2615
    .long 2616, 2618, 2622, 2627, 2631, 2633, 2635, 2637
    .long 2641, 2642, 2649, 2653, 2654, 2655, 2662, 2678
    .long 2689, 2692, 2693, 2702, 2703, 2706, 2707, 2729
    .long 2730, 2737, 2738, 2740, 2741, 2746, 2749, 2758
    .long 2759, 2762, 2763, 2765, 2768, 2769, 2784, 2788
    .long 2790, 2800, 2809, 2813, 2817, 2820, 2821, 2829
    .long 2831, 2833, 2835, 2857, 2858, 2865, 2866, 2868
    .long 2869, 2874, 2877, 2885, 2887, 2889, 2891, 2893
    .long 2902, 2904, 2908, 2910, 2911, 2916, 2918, 2928
    .long 2929, 2930, 2946, 2948, 2949, 2955, 2958, 2961
    .long 2962, 2966, 2969, 2971, 2972, 2973, 2974, 2976
    .long 2979, 2981, 2984, 2987, 2990, 3002, 3006, 3011
    .long 3014, 3017, 3018, 3021, 3024, 3025, 3031, 3032
    .long 3046, 3056, 3072, 3085, 3086, 3089, 3090, 3113
    .long 3114, 3130, 3133, 3141, 3142, 3145, 3146, 3149
    .long 3157, 3159, 3160, 3163, 3165, 3166, 3168, 3172
    .long 3174, 3184, 3200, 3204, 3205, 3213, 3214, 3217
    .long 3218, 3241, 3242, 3252, 3253, 3258, 3261, 3269
    .long 3270, 3273, 3274, 3277, 3285, 3287, 3293, 3295
    .long 3296, 3300, 3302, 3312, 3313, 3316, 3328, 3341
    .long 3342, 3345, 3346, 3387, 3389, 3397, 3398, 3401
    .long 3402, 3405, 3406, 3407, 3412, 3416, 3423, 3428
    .long 3430, 3440, 3450, 3456, 3457, 3460, 3461, 3479
    .long 3482, 3506, 3507, 3516, 3517, 3518, 3520, 3527
    .long 3535, 3541, 3542, 3543, 3544, 3552, 3558, 3568
    .long 3570, 3572, 3585, 3643, 3648, 3655, 3661, 3662
    .long 3664, 3674, 3713, 3715, 3716, 3717, 3718, 3723
    .long 3724, 3748, 3749, 3750, 3751, 3770, 3771, 3774
    .long 3776, 3781, 3782, 3783, 3789, 3790, 3792, 3802
    .long 3804, 3808, 3840, 3841, 3872, 3882, 3904, 3912
    .long 3913, 3949, 3953, 3972, 3976, 3992, 3993, 4029
    .long 4096, 4151, 4152, 4153, 4155, 4170, 4176, 4254
    .long 4256, 4294, 4295, 4296, 4301, 4302, 4304, 4347
    .long 4348, 4681, 4682, 4686, 4688, 4695, 4696, 4697
    .long 4698, 4702, 4704, 4745, 4746, 4750, 4752, 4785
    .long 4786, 4790, 4792, 4799, 4800, 4801, 4802, 4806
    .long 4808, 4823, 4824, 4881, 4882, 4886, 4888, 4955
    .long 4992, 5008, 5024, 5110, 5112, 5118, 5121, 5741
    .long 5743, 5760, 5761, 5787, 5792, 5867, 5870, 5881
    .long 5888, 5908, 5919, 5940, 5952, 5972, 5984, 5997
    .long 5998, 6001, 6002, 6004, 6016, 6068, 6070, 6089
    .long 6103, 6104, 6108, 6109, 6112, 6122, 6160, 6170
    .long 6176, 6265, 6272, 6315, 6320, 6390, 6400, 6431
    .long 6432, 6444, 6448, 6457, 6470, 6510, 6512, 6517
    .long 6528, 6572, 6576, 6602, 6608, 6618, 6656, 6684
    .long 6688, 6751, 6753, 6773, 6784, 6794, 6800, 6810
    .long 6823, 6824, 6847, 6849, 6860, 6863, 6912, 6964
    .long 6965, 6980, 6981, 6989, 6992, 7002, 7040, 7082
    .long 7084, 7142, 7143, 7154, 7168, 7223, 7232, 7242
    .long 7245, 7294, 7296, 7305, 7312, 7355, 7357, 7360
    .long 7401, 7405, 7406, 7412, 7413, 7415, 7418, 7419
    .long 7424, 7616, 7655, 7669, 7680, 7958, 7960, 7966
    .long 7968, 8006, 8008, 8014, 8016, 8024, 8025, 8026
    .long 8027, 8028, 8029, 8030, 8031, 8062, 8064, 8117
    .long 8118, 8125, 8126, 8127, 8130, 8133, 8134, 8141
    .long 8144, 8148, 8150, 8156, 8160, 8173, 8178, 8181
    .long 8182, 8189, 8305, 8306, 8319, 8320, 8336, 8349
    .long 8450, 8451, 8455, 8456, 8458, 8468, 8469, 8470
    .long 8473, 8478, 8484, 8485, 8486, 8487, 8488, 8489
    .long 8490, 8494, 8495, 8506, 8508, 8512, 8517, 8522
    .long 8526, 8527, 8544, 8585, 9398, 9450, 11264, 11493
    .long 11499, 11503, 11506, 11508, 11520, 11558, 11559, 11560
    .long 11565, 11566, 11568, 11624, 11631, 11632, 11648, 11671
    .long 11680, 11687, 11688, 11695, 11696, 11703, 11704, 11711
    .long 11712, 11719, 11720, 11727, 11728, 11735, 11736, 11743
    .long 11744, 11776, 11823, 11824, 12293, 12296, 12321, 12330
    .long 12337, 12342, 12344, 12349, 12353, 12439, 12445, 12448
    .long 12449, 12539, 12540, 12544, 12549, 12592, 12593, 12687
    .long 12704, 12736, 12784, 12800, 13312, 19904, 19968, 42125
    .long 42192, 42238, 42240, 42509, 42512, 42540, 42560, 42607
    .long 42612, 42620, 42623, 42736, 42775, 42784, 42786, 42889
    .long 42891, 42955, 42960, 42962, 42963, 42964, 42965, 42970
    .long 42994, 43014, 43015, 43048, 43072, 43124, 43136, 43204
    .long 43205, 43206, 43216, 43226, 43250, 43256, 43259, 43260
    .long 43261, 43307, 43312, 43347, 43360, 43389, 43392, 43443
    .long 43444, 43456, 43471, 43482, 43488, 43519, 43520, 43575
    .long 43584, 43598, 43600, 43610, 43616, 43639, 43642, 43711
    .long 43712, 43713, 43714, 43715, 43739, 43742, 43744, 43760
    .long 43762, 43766, 43777, 43783, 43785, 43791, 43793, 43799
    .long 43808, 43815, 43816, 43823, 43824, 43867, 43868, 43882
    .long 43888, 44011, 44016, 44026, 44032, 55204, 55216, 55239
    .long 55243, 55292, 63744, 64110, 64112, 64218, 64256, 64263
    .long 64275, 64280, 64285, 64297, 64298, 64311, 64312, 64317
    .long 64318, 64319, 64320, 64322, 64323, 64325, 64326, 64434
    .long 64467, 64830, 64848, 64912, 64914, 64968, 65008, 65020
    .long 65136, 65141, 65142, 65277, 65296, 65306, 65313, 65339
    .long 65345, 65371, 65382, 65471, 65474, 65480, 65482, 65488
    .long 65490, 65496, 65498, 65501, 65536, 65548, 65549, 65575
    .long 65576, 65595, 65596, 65598, 65599, 65614, 65616, 65630
    .long 65664, 65787, 65856, 65909, 66176, 66205, 66208, 66257
    .long 66304, 66336, 66349, 66379, 66384, 66427, 66432, 66462
    .long 66464, 66500, 66504, 66512, 66513, 66518, 66560, 66718
    .long 66720, 66730, 66736, 66772, 66776, 66812, 66816, 66856
    .long 66864, 66916, 66928, 66939, 66940, 66955, 66956, 66963
    .long 66964, 66966, 66967, 66978, 66979, 66994, 66995, 67002
    .long 67003, 67005, 67072, 67383, 67392, 67414, 67424, 67432
    .long 67456, 67462, 67463, 67505, 67506, 67515, 67584, 67590
    .long 67592, 67593, 67594, 67638, 67639, 67641, 67644, 67645
    .long 67647, 67670, 67680, 67703, 67712, 67743, 67808, 67827
    .long 67828, 67830, 67840, 67862, 67872, 67898, 67968, 68024
    .long 68030, 68032, 68096, 68100, 68101, 68103, 68108, 68116
    .long 68117, 68120, 68121, 68150, 68192, 68221, 68224, 68253
    .long 68288, 68296, 68297, 68325, 68352, 68406, 68416, 68438
    .long 68448, 68467, 68480, 68498, 68608, 68681, 68736, 68787
    .long 68800, 68851, 68864, 68904, 68912, 68922, 69248, 69290
    .long 69291, 69293, 69296, 69298, 69376, 69405, 69415, 69416
    .long 69424, 69446, 69488, 69506, 69552, 69573, 69600, 69623
    .long 69632, 69702, 69734, 69744, 69745, 69750, 69760, 69817
    .long 69826, 69827, 69840, 69865, 69872, 69882, 69888, 69939
    .long 69942, 69952, 69956, 69960, 69968, 70003, 70006, 70007
    .long 70016, 70080, 70081, 70085, 70094, 70107, 70108, 70109
    .long 70144, 70162, 70163, 70197, 70199, 70200, 70206, 70210
    .long 70272, 70279, 70280, 70281, 70282, 70286, 70287, 70302
    .long 70303, 70313, 70320, 70377, 70384, 70394, 70400, 70404
    .long 70405, 70413, 70415, 70417, 70419, 70441, 70442, 70449
    .long 70450, 70452, 70453, 70458, 70461, 70469, 70471, 70473
    .long 70475, 70477, 70480, 70481, 70487, 70488, 70493, 70500
    .long 70656, 70722, 70723, 70726, 70727, 70731, 70736, 70746
    .long 70751, 70754, 70784, 70850, 70852, 70854, 70855, 70856
    .long 70864, 70874, 71040, 71094, 71096, 71103, 71128, 71134
    .long 71168, 71231, 71232, 71233, 71236, 71237, 71248, 71258
    .long 71296, 71350, 71352, 71353, 71360, 71370, 71424, 71451
    .long 71453, 71467, 71472, 71482, 71488, 71495, 71680, 71737
    .long 71840, 71914, 71935, 71943, 71945, 71946, 71948, 71956
    .long 71957, 71959, 71960, 71990, 71991, 71993, 71995, 71997
    .long 71999, 72003, 72016, 72026, 72096, 72104, 72106, 72152
    .long 72154, 72160, 72161, 72162, 72163, 72165, 72192, 72243
    .long 72245, 72255, 72272, 72344, 72349, 72350, 72368, 72441
    .long 72704, 72713, 72714, 72759, 72760, 72767, 72768, 72769
    .long 72784, 72794, 72818, 72848, 72850, 72872, 72873, 72887
    .long 72960, 72967, 72968, 72970, 72971, 73015, 73018, 73019
    .long 73020, 73022, 73023, 73026, 73027, 73028, 73030, 73032
    .long 73040, 73050, 73056, 73062, 73063, 73065, 73066, 73103
    .long 73104, 73106, 73107, 73111, 73112, 73113, 73120, 73130
    .long 73440, 73463, 73472, 73489, 73490, 73531, 73534, 73537
    .long 73552, 73562, 73648, 73649, 73728, 74650, 74752, 74863
    .long 74880, 75076, 77712, 77809, 77824, 78896, 78913, 78919
    .long 82944, 83527, 92160, 92729, 92736, 92767, 92768, 92778
    .long 92784, 92863, 92864, 92874, 92880, 92910, 92928, 92976
    .long 92992, 92996, 93008, 93018, 93027, 93048, 93053, 93072
    .long 93760, 93824, 93952, 94027, 94031, 94088, 94095, 94112
    .long 94176, 94178, 94179, 94180, 94192, 94194, 94208, 100344
    .long 100352, 101590, 101632, 101641, 110576, 110580, 110581, 110588
    .long 110589, 110591, 110592, 110883, 110898, 110899, 110928, 110931
    .long 110933, 110934, 110948, 110952, 110960, 111356, 113664, 113771
    .long 113776, 113789, 113792, 113801, 113808, 113818, 113822, 113823
    .long 119808, 119893, 119894, 119965, 119966, 119968, 119970, 119971
    .long 119973, 119975, 119977, 119981, 119982, 119994, 119995, 119996
    .long 119997, 120004, 120005, 120070, 120071, 120075, 120077, 120085
    .long 120086, 120093, 120094, 120122, 120123, 120127, 120128, 120133
    .long 120134, 120135, 120138, 120145, 120146, 120486, 120488, 120513
    .long 120514, 120539, 120540, 120571, 120572, 120597, 120598, 120629
    .long 120630, 120655, 120656, 120687, 120688, 120713, 120714, 120745
    .long 120746, 120771, 120772, 120780, 120782, 120832, 122624, 122655
    .long 122661, 122667, 122880, 122887, 122888, 122905, 122907, 122914
    .long 122915, 122917, 122918, 122923, 122928, 122990, 123023, 123024
    .long 123136, 123181, 123191, 123198, 123200, 123210, 123214, 123215
    .long 123536, 123566, 123584, 123628, 123632, 123642, 124112, 124140
    .long 124144, 124154, 124896, 124903, 124904, 124908, 124909, 124911
    .long 124912, 124927, 124928, 125125, 125184, 125252, 125255, 125256
    .long 125259, 125260, 125264, 125274, 126464, 126468, 126469, 126496
    .long 126497, 126499, 126500, 126501, 126503, 126504, 126505, 126515
    .long 126516, 126520, 126521, 126522, 126523, 126524, 126530, 126531
    .long 126535, 126536, 126537, 126538, 126539, 126540, 126541, 126544
    .long 126545, 126547, 126548, 126549, 126551, 126552, 126553, 126554
    .long 126555, 126556, 126557, 126558, 126559, 126560, 126561, 126563
    .long 126564, 126565, 126567, 126571, 126572, 126579, 126580, 126584
    .long 126585, 126589, 126590, 126591, 126592, 126602, 126603, 126620
    .long 126625, 126628, 126629, 126634, 126635, 126652, 127280, 127306
    .long 127312, 127338, 127344, 127370, 130032, 130042, 131072, 173792
    .long 173824, 177978, 177984, 178206, 178208, 183970, 183984, 191457
    .long 191472, 192094, 194560, 195102, 196608, 201547, 201552, 205744
    .balign 4

__lasm_wide_upper:
    .long 65, 91, 192, 215, 216, 223, 256, 257
    .long 258, 259, 260, 261, 262, 263, 264, 265
    .long 266, 267, 268, 269, 270, 271, 272, 273
    .long 274, 275, 276, 277, 278, 279, 280, 281
    .long 282, 283, 284, 285, 286, 287, 288, 289
    .long 290, 291, 292, 293, 294, 295, 296, 297
    .long 298, 299, 300, 301, 302, 303, 304, 305
    .long 306, 307, 308, 309, 310, 311, 313, 314
    .long 315, 316, 317, 318, 319, 320, 321, 322
    .long 323, 324, 325, 326, 327, 328, 330, 331
    .long 332, 333, 334, 335, 336, 337, 338, 339
    .long 340, 341, 342, 343, 344, 345, 346, 347
    .long 348, 349, 350, 351, 352, 353, 354, 355
    .long 356, 357, 358, 359, 360, 361, 362, 363
    .long 364, 365, 366, 367, 368, 369, 370, 371
    .long 372, 373, 374, 375, 376, 378, 379, 380
    .long 381, 382, 385, 387, 388, 389, 390, 392
    .long 393, 396, 398, 402, 403, 405, 406, 409
    .long 412, 414, 415, 417, 418, 419, 420, 421
    .long 422, 424, 425, 426, 428, 429, 430, 432
    .long 433, 436, 437, 438, 439, 441, 444, 445
    .long 452, 454, 455, 457, 458, 460, 461, 462
    .long 463, 464, 465, 466, 467, 468, 469, 470
    .long 471, 472, 473, 474, 475, 476, 478, 479
    .long 480, 481, 482, 483, 484, 485, 486, 487
    .long 488, 489, 490, 491, 492, 493, 494, 495
    .long 497, 499, 500, 501, 502, 505, 506, 507
    .long 508, 509, 510, 511, 512, 513, 514, 515
    .long 516, 517, 518, 519, 520, 521, 522, 523
    .long 524, 525, 526, 527, 528, 529, 530, 531
    .long 532, 533, 534, 535, 536, 537, 538, 539
    .long 540, 541, 542, 543, 544, 545, 546, 547
    .long 548, 549, 550, 551, 552, 553, 554, 555
    .long 556, 557, 558, 559, 560, 561, 562, 563
    .long 570, 572, 573, 575, 577, 578, 579, 583
    .long 584, 585, 586, 587, 588, 589, 590, 591
    .long 880, 881, 882, 883, 886, 887, 895, 896
    .long 902, 903, 904, 907, 908, 909, 910, 912
    .long 913, 930, 931, 940, 975, 976, 978, 981
    .long 984, 985, 986, 987, 988, 989, 990, 991
    .long 992, 993, 994, 995, 996, 997, 998, 999
    .long 1000, 1001, 1002, 1003, 1004, 1005, 1006, 1007
    .long 1012, 1013, 1015, 1016, 1017, 1019, 1021, 1072
    .long 1120, 1121, 1122, 1123, 1124, 1125, 1126, 1127
    .long 1128, 1129, 1130, 1131, 1132, 1133, 1134, 1135
    .long 1136, 1137, 1138, 1139, 1140, 1141, 1142, 1143
    .long 1144, 1145, 1146, 1147, 1148, 1149, 1150, 1151
    .long 1152, 1153, 1162, 1163, 1164, 1165, 1166, 1167
    .long 1168, 1169, 1170, 1171, 1172, 1173, 1174, 1175
    .long 1176, 1177, 1178, 1179, 1180, 1181, 1182, 1183
    .long 1184, 1185, 1186, 1187, 1188, 1189, 1190, 1191
    .long 1192, 1193, 1194, 1195, 1196, 1197, 1198, 1199
    .long 1200, 1201, 1202, 1203, 1204, 1205, 1206, 1207
    .long 1208, 1209, 1210, 1211, 1212, 1213, 1214, 1215
    .long 1216, 1218, 1219, 1220, 1221, 1222, 1223, 1224
    .long 1225, 1226, 1227, 1228, 1229, 1230, 1232, 1233
    .long 1234, 1235, 1236, 1237, 1238, 1239, 1240, 1241
    .long 1242, 1243, 1244, 1245, 1246, 1247, 1248, 1249
    .long 1250, 1251, 1252, 1253, 1254, 1255, 1256, 1257
    .long 1258, 1259, 1260, 1261, 1262, 1263, 1264, 1265
    .long 1266, 1267, 1268, 1269, 1270, 1271, 1272, 1273
    .long 1274, 1275, 1276, 1277, 1278, 1279, 1280, 1281
    .long 1282, 1283, 1284, 1285, 1286, 1287, 1288, 1289
    .long 1290, 1291, 1292, 1293, 1294, 1295, 1296, 1297
    .long 1298, 1299, 1300, 1301, 1302, 1303, 1304, 1305
    .long 1306, 1307, 1308, 1309, 1310, 1311, 1312, 1313
    .long 1314, 1315, 1316, 1317, 1318, 1319, 1320, 1321
    .long 1322, 1323, 1324, 1325, 1326, 1327, 1329, 1367
    .long 4256, 4294, 4295, 4296, 4301, 4302, 5024, 5110
    .long 7312, 7355, 7357, 7360, 7680, 7681, 7682, 7683
    .long 7684, 7685, 7686, 7687, 7688, 7689, 7690, 7691
    .long 7692, 7693, 7694, 7695, 7696, 7697, 7698, 7699
    .long 7700, 7701, 7702, 7703, 7704, 7705, 7706, 7707
    .long 7708, 7709, 7710, 7711, 7712, 7713, 7714, 7715
    .long 7716, 7717, 7718, 7719, 7720, 7721, 7722, 7723
    .long 7724, 7725, 7726, 7727, 7728, 7729, 7730, 7731
    .long 7732, 7733, 7734, 7735, 7736, 7737, 7738, 7739
    .long 7740, 7741, 7742, 7743, 7744, 7745, 7746, 7747
    .long 7748, 7749, 7750, 7751, 7752, 7753, 7754, 7755
    .long 7756, 7757, 7758, 7759, 7760, 7761, 7762, 7763
    .long 7764, 7765, 7766, 7767, 7768, 7769, 7770, 7771
    .long 7772, 7773, 7774, 7775, 7776, 7777, 7778, 7779
    .long 7780, 7781, 7782, 7783, 7784, 7785, 7786, 7787
    .long 7788, 7789, 7790, 7791, 7792, 7793, 7794, 7795
    .long 7796, 7797, 7798, 7799, 7800, 7801, 7802, 7803
    .long 7804, 7805, 7806, 7807, 7808, 7809, 7810, 7811
    .long 7812, 7813, 7814, 7815, 7816, 7817, 7818, 7819
    .long 7820, 7821, 7822, 7823, 7824, 7825, 7826, 7827
    .long 7828, 7829, 7838, 7839, 7840, 7841, 7842, 7843
    .long 7844, 7845, 7846, 7847, 7848, 7849, 7850, 7851
    .long 7852, 7853, 7854, 7855, 7856, 7857, 7858, 7859
    .long 7860, 7861, 7862, 7863, 7864, 7865, 7866, 7867
    .long 7868, 7869, 7870, 7871, 7872, 7873, 7874, 7875
    .long 7876, 7877, 7878, 7879, 7880, 7881, 7882, 7883
    .long 7884, 7885, 7886, 7887, 7888, 7889, 7890, 7891
    .long 7892, 7893, 7894, 7895, 7896, 7897, 7898, 7899
    .long 7900, 7901, 7902, 7903, 7904, 7905, 7906, 7907
    .long 7908, 7909, 7910, 7911, 7912, 7913, 7914, 7915
    .long 7916, 7917, 7918, 7919, 7920, 7921, 7922, 7923
    .long 7924, 7925, 7926, 7927, 7928, 7929, 7930, 7931
    .long 7932, 7933, 7934, 7935, 7944, 7952, 7960, 7966
    .long 7976, 7984, 7992, 8000, 8008, 8014, 8025, 8026
    .long 8027, 8028, 8029, 8030, 8031, 8032, 8040, 8048
    .long 8072, 8080, 8088, 8096, 8104, 8112, 8120, 8125
    .long 8136, 8141, 8152, 8156, 8168, 8173, 8184, 8189
    .long 8450, 8451, 8455, 8456, 8459, 8462, 8464, 8467
    .long 8469, 8470, 8473, 8478, 8484, 8485, 8486, 8487
    .long 8488, 8489, 8490, 8494, 8496, 8500, 8510, 8512
    .long 8517, 8518, 8544, 8560, 8579, 8580, 9398, 9424
    .long 11264, 11312, 11360, 11361, 11362, 11365, 11367, 11368
    .long 11369, 11370, 11371, 11372, 11373, 11377, 11378, 11379
    .long 11381, 11382, 11390, 11393, 11394, 11395, 11396, 11397
    .long 11398, 11399, 11400, 11401, 11402, 11403, 11404, 11405
    .long 11406, 11407, 11408, 11409, 11410, 11411, 11412, 11413
    .long 11414, 11415, 11416, 11417, 11418, 11419, 11420, 11421
    .long 11422, 11423, 11424, 11425, 11426, 11427, 11428, 11429
    .long 11430, 11431, 11432, 11433, 11434, 11435, 11436, 11437
    .long 11438, 11439, 11440, 11441, 11442, 11443, 11444, 11445
    .long 11446, 11447, 11448, 11449, 11450, 11451, 11452, 11453
    .long 11454, 11455, 11456, 11457, 11458, 11459, 11460, 11461
    .long 11462, 11463, 11464, 11465, 11466, 11467, 11468, 11469
    .long 11470, 11471, 11472, 11473, 11474, 11475, 11476, 11477
    .long 11478, 11479, 11480, 11481, 11482, 11483, 11484, 11485
    .long 11486, 11487, 11488, 11489, 11490, 11491, 11499, 11500
    .long 11501, 11502, 11506, 11507, 42560, 42561, 42562, 42563
    .long 42564, 42565, 42566, 42567, 42568, 42569, 42570, 42571
    .long 42572, 42573, 42574, 42575, 42576, 42577, 42578, 42579
    .long 42580, 42581, 42582, 42583, 42584, 42585, 42586, 42587
    .long 42588, 42589, 42590, 42591, 42592, 42593, 42594, 42595
    .long 42596, 42597, 42598, 42599, 42600, 42601, 42602, 42603
    .long 42604, 42605, 42624, 42625, 42626, 42627, 42628, 42629
    .long 42630, 42631, 42632, 42633, 42634, 42635, 42636, 42637
    .long 42638, 42639, 42640, 42641, 42642, 42643, 42644, 42645
    .long 42646, 42647, 42648, 42649, 42650, 42651, 42786, 42787
    .long 42788, 42789, 42790, 42791, 42792, 42793, 42794, 42795
    .long 42796, 42797, 42798, 42799, 42802, 42803, 42804, 42805
    .long 42806, 42807, 42808, 42809, 42810, 42811, 42812, 42813
    .long 42814, 42815, 42816, 42817, 42818, 42819, 42820, 42821
    .long 42822, 42823, 42824, 42825, 42826, 42827, 42828, 42829
    .long 42830, 42831, 42832, 42833, 42834, 42835, 42836, 42837
    .long 42838, 42839, 42840, 42841, 42842, 42843, 42844, 42845
    .long 42846, 42847, 42848, 42849, 42850, 42851, 42852, 42853
    .long 42854, 42855, 42856, 42857, 42858, 42859, 42860, 42861
    .long 42862, 42863, 42873, 42874, 42875, 42876, 42877, 42879
    .long 42880, 42881, 42882, 42883, 42884, 42885, 42886, 42887
    .long 42891, 42892, 42893, 42894, 42896, 42897, 42898, 42899
    .long 42902, 42903, 42904, 42905, 42906, 42907, 42908, 42909
    .long 42910, 42911, 42912, 42913, 42914, 42915, 42916, 42917
    .long 42918, 42919, 42920, 42921, 42922, 42927, 42928, 42933
    .long 42934, 42935, 42936, 42937, 42938, 42939, 42940, 42941
    .long 42942, 42943, 42944, 42945, 42946, 42947, 42948, 42952
    .long 42953, 42954, 42960, 42961, 42966, 42967, 42968, 42969
    .long 42997, 42998, 65313, 65339, 66560, 66600, 66736, 66772
    .long 66928, 66939, 66940, 66955, 66956, 66963, 66964, 66966
    .long 68736, 68787, 71840, 71872, 93760, 93792, 119808, 119834
    .long 119860, 119886, 119912, 119938, 119964, 119965, 119966, 119968
    .long 119970, 119971, 119973, 119975, 119977, 119981, 119982, 119990
    .long 120016, 120042, 120068, 120070, 120071, 120075, 120077, 120085
    .long 120086, 120093, 120120, 120122, 120123, 120127, 120128, 120133
    .long 120134, 120135, 120138, 120145, 120172, 120198, 120224, 120250
    .long 120276, 120302, 120328, 120354, 120380, 120406, 120432, 120458
    .long 120488, 120513, 120546, 120571, 120604, 120629, 120662, 120687
    .long 120720, 120745, 120778, 120779, 125184, 125218, 127280, 127306
    .long 127312, 127338, 127344, 127370
    .balign 4

__lasm_wide_lower:
    .long 97, 123, 170, 171, 181, 182, 186, 187
    .long 223, 247, 248, 256, 257, 258, 259, 260
    .long 261, 262, 263, 264, 265, 266, 267, 268
    .long 269, 270, 271, 272, 273, 274, 275, 276
    .long 277, 278, 279, 280, 281, 282, 283, 284
    .long 285, 286, 287, 288, 289, 290, 291, 292
    .long 293, 294, 295, 296, 297, 298, 299, 300
    .long 301, 302, 303, 304, 305, 306, 307, 308
    .long 309, 310, 311, 313, 314, 315, 316, 317
    .long 318, 319, 320, 321, 322, 323, 324, 325
    .long 326, 327, 328, 330, 331, 332, 333, 334
    .long 335, 336, 337, 338, 339, 340, 341, 342
    .long 343, 344, 345, 346, 347, 348, 349, 350
    .long 351, 352, 353, 354, 355, 356, 357, 358
    .long 359, 360, 361, 362, 363, 364, 365, 366
    .long 367, 368, 369, 370, 371, 372, 373, 374
    .long 375, 376, 378, 379, 380, 381, 382, 385
    .long 387, 388, 389, 390, 392, 393, 396, 398
    .long 402, 403, 405, 406, 409, 412, 414, 415
    .long 417, 418, 419, 420, 421, 422, 424, 425
    .long 426, 428, 429, 430, 432, 433, 436, 437
    .long 438, 439, 441, 443, 445, 448, 453, 455
    .long 456, 458, 459, 461, 462, 463, 464, 465
    .long 466, 467, 468, 469, 470, 471, 472, 473
    .long 474, 475, 476, 478, 479, 480, 481, 482
    .long 483, 484, 485, 486, 487, 488, 489, 490
    .long 491, 492, 493, 494, 495, 497, 498, 500
    .long 501, 502, 505, 506, 507, 508, 509, 510
    .long 511, 512, 513, 514, 515, 516, 517, 518
    .long 519, 520, 521, 522, 523, 524, 525, 526
    .long 527, 528, 529, 530, 531, 532, 533, 534
    .long 535, 536, 537, 538, 539, 540, 541, 542
    .long 543, 544, 545, 546, 547, 548, 549, 550
    .long 551, 552, 553, 554, 555, 556, 557, 558
    .long 559, 560, 561, 562, 563, 570, 572, 573
    .long 575, 577, 578, 579, 583, 584, 585, 586
    .long 587, 588, 589, 590, 591, 660, 661, 697
    .long 704, 706, 736, 741, 837, 838, 881, 882
    .long 883, 884, 887, 888, 890, 894, 912, 913
    .long 940, 975, 976, 978, 981, 984, 985, 986
    .long 987, 988, 989, 990, 991, 992, 993, 994
    .long 995, 996, 997, 998, 999, 1000, 1001, 1002
    .long 1003, 1004, 1005, 1006, 1007, 1012, 1013, 1014
    .long 1016, 1017, 1019, 1021, 1072, 1120, 1121, 1122
    .long 1123, 1124, 1125, 1126, 1127, 1128, 1129, 1130
    .long 1131, 1132, 1133, 1134, 1135, 1136, 1137, 1138
    .long 1139, 1140, 1141, 1142, 1143, 1144, 1145, 1146
    .long 1147, 1148, 1149, 1150, 1151, 1152, 1153, 1154
    .long 1163, 1164, 1165, 1166, 1167, 1168, 1169, 1170
    .long 1171, 1172, 1173, 1174, 1175, 1176, 1177, 1178
    .long 1179, 1180, 1181, 1182, 1183, 1184, 1185, 1186
    .long 1187, 1188, 1189, 1190, 1191, 1192, 1193, 1194
    .long 1195, 1196, 1197, 1198, 1199, 1200, 1201, 1202
    .long 1203, 1204, 1205, 1206, 1207, 1208, 1209, 1210
    .long 1211, 1212, 1213, 1214, 1215, 1216, 1218, 1219
    .long 1220, 1221, 1222, 1223, 1224, 1225, 1226, 1227
    .long 1228, 1229, 1230, 1232, 1233, 1234, 1235, 1236
    .long 1237, 1238, 1239, 1240, 1241, 1242, 1243, 1244
    .long 1245, 1246, 1247, 1248, 1249, 1250, 1251, 1252
    .long 1253, 1254, 1255, 1256, 1257, 1258, 1259, 1260
    .long 1261, 1262, 1263, 1264, 1265, 1266, 1267, 1268
    .long 1269, 1270, 1271, 1272, 1273, 1274, 1275, 1276
    .long 1277, 1278, 1279, 1280, 1281, 1282, 1283, 1284
    .long 1285, 1286, 1287, 1288, 1289, 1290, 1291, 1292
    .long 1293, 1294, 1295, 1296, 1297, 1298, 1299, 1300
    .long 1301, 1302, 1303, 1304, 1305, 1306, 1307, 1308
    .long 1309, 1310, 1311, 1312, 1313, 1314, 1315, 1316
    .long 1317, 1318, 1319, 1320, 1321, 1322, 1323, 1324
    .long 1325, 1326, 1327, 1328, 1376, 1417, 4304, 4347
    .long 4348, 4352, 5112, 5118, 7296, 7305, 7424, 7616
    .long 7681, 7682, 7683, 7684, 7685, 7686, 7687, 7688
    .long 7689, 7690, 7691, 7692, 7693, 7694, 7695, 7696
    .long 7697, 7698, 7699, 7700, 7701, 7702, 7703, 7704
    .long 7705, 7706, 7707, 7708, 7709, 7710, 7711, 7712
    .long 7713, 7714, 7715, 7716, 7717, 7718, 7719, 7720
    .long 7721, 7722, 7723, 7724, 7725, 7726, 7727, 7728
    .long 7729, 7730, 7731, 7732, 7733, 7734, 7735, 7736
    .long 7737, 7738, 7739, 7740, 7741, 7742, 7743, 7744
    .long 7745, 7746, 7747, 7748, 7749, 7750, 7751, 7752
    .long 7753, 7754, 7755, 7756, 7757, 7758, 7759, 7760
    .long 7761, 7762, 7763, 7764, 7765, 7766, 7767, 7768
    .long 7769, 7770, 7771, 7772, 7773, 7774, 7775, 7776
    .long 7777, 7778, 7779, 7780, 7781, 7782, 7783, 7784
    .long 7785, 7786, 7787, 7788, 7789, 7790, 7791, 7792
    .long 7793, 7794, 7795, 7796, 7797, 7798, 7799, 7800
    .long 7801, 7802, 7803, 7804, 7805, 7806, 7807, 7808
    .long 7809, 7810, 7811, 7812, 7813, 7814, 7815, 7816
    .long 7817, 7818, 7819, 7820, 7821, 7822, 7823, 7824
    .long 7825, 7826, 7827, 7828, 7829, 7838, 7839, 7840
    .long 7841, 7842, 7843, 7844, 7845, 7846, 7847, 7848
    .long 7849, 7850, 7851, 7852, 7853, 7854, 7855, 7856
    .long 7857, 7858, 7859, 7860, 7861, 7862, 7863, 7864
    .long 7865, 7866, 7867, 7868, 7869, 7870, 7871, 7872
    .long 7873, 7874, 7875, 7876, 7877, 7878, 7879, 7880
    .long 7881, 7882, 7883, 7884, 7885, 7886, 7887, 7888
    .long 7889, 7890, 7891, 7892, 7893, 7894, 7895, 7896
    .long 7897, 7898, 7899, 7900, 7901, 7902, 7903, 7904
    .long 7905, 7906, 7907, 7908, 7909, 7910, 7911, 7912
    .long 7913, 7914, 7915, 7916, 7917, 7918, 7919, 7920
    .long 7921, 7922, 7923, 7924, 7925, 7926, 7927, 7928
    .long 7929, 7930, 7931, 7932, 7933, 7934, 7935, 7944
    .long 7952, 7958, 7968, 7976, 7984, 7992, 8000, 8006
    .long 8016, 8024, 8032, 8040, 8048, 8062, 8064, 8072
    .long 8080, 8088, 8096, 8104, 8112, 8117, 8118, 8120
    .long 8126, 8127, 8130, 8133, 8134, 8136, 8144, 8148
    .long 8150, 8152, 8160, 8168, 8178, 8181, 8182, 8184
    .long 8305, 8306, 8319, 8320, 8336, 8349, 8458, 8459
    .long 8462, 8464, 8467, 8468, 8495, 8496, 8500, 8501
    .long 8505, 8506, 8508, 8510, 8518, 8522, 8526, 8527
    .long 8560, 8576, 8580, 8581, 9424, 9450, 11312, 11360
    .long 11361, 11362, 11365, 11367, 11368, 11369, 11370, 11371
    .long 11372, 11373, 11377, 11378, 11379, 11381, 11382, 11390
    .long 11393, 11394, 11395, 11396, 11397, 11398, 11399, 11400
    .long 11401, 11402, 11403, 11404, 11405, 11406, 11407, 11408
    .long 11409, 11410, 11411, 11412, 11413, 11414, 11415, 11416
    .long 11417, 11418, 11419, 11420, 11421, 11422, 11423, 11424
    .long 11425, 11426, 11427, 11428, 11429, 11430, 11431, 11432
    .long 11433, 11434, 11435, 11436, 11437, 11438, 11439, 11440
    .long 11441, 11442, 11443, 11444, 11445, 11446, 11447, 11448
    .long 11449, 11450, 11451, 11452, 11453, 11454, 11455, 11456
    .long 11457, 11458, 11459, 11460, 11461, 11462, 11463, 11464
    .long 11465, 11466, 11467, 11468, 11469, 11470, 11471, 11472
    .long 11473, 11474, 11475, 11476, 11477, 11478, 11479, 11480
    .long 11481, 11482, 11483, 11484, 11485, 11486, 11487, 11488
    .long 11489, 11490, 11491, 11493, 11500, 11501, 11502, 11503
    .long 11507, 11508, 11520, 11558, 11559, 11560, 11565, 11566
    .long 42561, 42562, 42563, 42564, 42565, 42566, 42567, 42568
    .long 42569, 42570, 42571, 42572, 42573, 42574, 42575, 42576
    .long 42577, 42578, 42579, 42580, 42581, 42582, 42583, 42584
    .long 42585, 42586, 42587, 42588, 42589, 42590, 42591, 42592
    .long 42593, 42594, 42595, 42596, 42597, 42598, 42599, 42600
    .long 42601, 42602, 42603, 42604, 42605, 42606, 42625, 42626
    .long 42627, 42628, 42629, 42630, 42631, 42632, 42633, 42634
    .long 42635, 42636, 42637, 42638, 42639, 42640, 42641, 42642
    .long 42643, 42644, 42645, 42646, 42647, 42648, 42649, 42650
    .long 42651, 42654, 42787, 42788, 42789, 42790, 42791, 42792
    .long 42793, 42794, 42795, 42796, 42797, 42798, 42799, 42802
    .long 42803, 42804, 42805, 42806, 42807, 42808, 42809, 42810
    .long 42811, 42812, 42813, 42814, 42815, 42816, 42817, 42818
    .long 42819, 42820, 42821, 42822, 42823, 42824, 42825, 42826
    .long 42827, 42828, 42829, 42830, 42831, 42832, 42833, 42834
    .long 42835, 42836, 42837, 42838, 42839, 42840, 42841, 42842
    .long 42843, 42844, 42845, 42846, 42847, 42848, 42849, 42850
    .long 42851, 42852, 42853, 42854, 42855, 42856, 42857, 42858
    .long 42859, 42860, 42861, 42862, 42863, 42873, 42874, 42875
    .long 42876, 42877, 42879, 42880, 42881, 42882, 42883, 42884
    .long 42885, 42886, 42887, 42888, 42892, 42893, 42894, 42895
    .long 42897, 42898, 42899, 42902, 42903, 42904, 42905, 42906
    .long 42907, 42908, 42909, 42910, 42911, 42912, 42913, 42914
    .long 42915, 42916, 42917, 42918, 42919, 42920, 42921, 42922
    .long 42927, 42928, 42933, 42934, 42935, 42936, 42937, 42938
    .long 42939, 42940, 42941, 42942, 42943, 42944, 42945, 42946
    .long 42947, 42948, 42952, 42953, 42954, 42955, 42961, 42962
    .long 42963, 42964, 42965, 42966, 42967, 42968, 42969, 42970
    .long 42994, 42997, 42998, 42999, 43000, 43003, 43824, 43867
    .long 43868, 43882, 43888, 43968, 64256, 64263, 64275, 64280
    .long 65345, 65371, 66600, 66640, 66776, 66812, 66967, 66978
    .long 66979, 66994, 66995, 67002, 67003, 67005, 67456, 67457
    .long 67459, 67462, 67463, 67505, 67506, 67515, 68800, 68851
    .long 71872, 71904, 93792, 93824, 119834, 119860, 119886, 119893
    .long 119894, 119912, 119938, 119964, 119990, 119994, 119995, 119996
    .long 119997, 120004, 120005, 120016, 120042, 120068, 120094, 120120
    .long 120146, 120172, 120198, 120224, 120250, 120276, 120302, 120328
    .long 120354, 120380, 120406, 120432, 120458, 120486, 120514, 120539
    .long 120540, 120546, 120572, 120597, 120598, 120604, 120630, 120655
    .long 120656, 120662, 120688, 120713, 120714, 120720, 120746, 120771
    .long 120772, 120778, 120779, 120780, 122624, 122634, 122635, 122655
    .long 122661, 122667, 122928, 122990, 125218, 125252
    .balign 4

__lasm_wide_graph:
    .long 33, 127, 160, 888, 890, 896, 900, 907
    .long 908, 909, 910, 930, 931, 1328, 1329, 1367
    .long 1369, 1419, 1421, 1424, 1425, 1480, 1488, 1515
    .long 1519, 1525, 1536, 1806, 1807, 1867, 1869, 1970
    .long 1984, 2043, 2045, 2094, 2096, 2111, 2112, 2140
    .long 2142, 2143, 2144, 2155, 2160, 2191, 2192, 2194
    .long 2200, 2436, 2437, 2445, 2447, 2449, 2451, 2473
    .long 2474, 2481, 2482, 2483, 2486, 2490, 2492, 2501
    .long 2503, 2505, 2507, 2511, 2519, 2520, 2524, 2526
    .long 2527, 2532, 2534, 2559, 2561, 2564, 2565, 2571
    .long 2575, 2577, 2579, 2601, 2602, 2609, 2610, 2612
    .long 2613, 2615, 2616, 2618, 2620, 2621, 2622, 2627
    .long 2631, 2633, 2635, 2638, 2641, 2642, 2649, 2653
    .long 2654, 2655, 2662, 2679, 2689, 2692, 2693, 2702
    .long 2703, 2706, 2707, 2729, 2730, 2737, 2738, 2740
    .long 2741, 2746, 2748, 2758, 2759, 2762, 2763, 2766
    .long 2768, 2769, 2784, 2788, 2790, 2802, 2809, 2816
    .long 2817, 2820, 2821, 2829, 2831, 2833, 2835, 2857
    .long 2858, 2865, 2866, 2868, 2869, 2874, 2876, 2885
    .long 2887, 2889, 2891, 2894, 2901, 2904, 2908, 2910
    .long 2911, 2916, 2918, 2936, 2946, 2948, 2949, 2955
    .long 2958, 2961, 2962, 2966, 2969, 2971, 2972, 2973
    .long 2974, 2976, 2979, 2981, 2984, 2987, 2990, 3002
    .long 3006, 3011, 3014, 3017, 3018, 3022, 3024, 3025
    .long 3031, 3032, 3046, 3067, 3072, 3085, 3086, 3089
    .long 3090, 3113, 3114, 3130, 3132, 3141, 3142, 3145
    .long 3146, 3150, 3157, 3159, 3160, 3163, 3165, 3166
    .long 3168, 3172, 3174, 3184, 3191, 3213, 3214, 3217
    .long 3218, 3241, 3242, 3252, 3253, 3258, 3260, 3269
    .long 3270, 3273, 3274, 3278, 3285, 3287, 3293, 3295
    .long 3296, 3300, 3302, 3312, 3313, 3316, 3328, 3341
    .long 3342, 3345, 3346, 3397, 3398, 3401, 3402, 3408
    .long 3412, 3428, 3430, 3456, 3457, 3460, 3461, 3479
    .long 3482, 3506, 3507, 3516, 3517, 3518, 3520, 3527
    .long 3530, 3531, 3535, 3541, 3542, 3543, 3544, 3552
    .long 3558, 3568, 3570, 3573, 3585, 3643, 3647, 3676
    .long 3713, 3715, 3716, 3717, 3718, 3723, 3724, 3748
    .long 3749, 3750, 3751, 3774, 3776, 3781, 3782, 3783
    .long 3784, 3791, 3792, 3802, 3804, 3808, 3840, 3912
    .long 3913, 3949, 3953, 3992, 3993, 4029, 4030, 4045
    .long 4046, 4059, 4096, 4294, 4295, 4296, 4301, 4302
    .long 4304, 4681, 4682, 4686, 4688, 4695, 4696, 4697
    .long 4698, 4702, 4704, 4745, 4746, 4750, 4752, 4785
    .long 4786, 4790, 4792, 4799, 4800, 4801, 4802, 4806
    .long 4808, 4823, 4824, 4881, 4882, 4886, 4888, 4955
    .long 4957, 4989, 4992, 5018, 5024, 5110, 5112, 5118
    .long 5120, 5760, 5761, 5789, 5792, 5881, 5888, 5910
    .long 5919, 5943, 5952, 5972, 5984, 5997, 5998, 6001
    .long 6002, 6004, 6016, 6110, 6112, 6122, 6128, 6138
    .long 6144, 6170, 6176, 6265, 6272, 6315, 6320, 6390
    .long 6400, 6431, 6432, 6444, 6448, 6460, 6464, 6465
    .long 6468, 6510, 6512, 6517, 6528, 6572, 6576, 6602
    .long 6608, 6619, 6622, 6684, 6686, 6751, 6752, 6781
    .long 6783, 6794, 6800, 6810, 6816, 6830, 6832, 6863
    .long 6912, 6989, 6992, 7039, 7040, 7156, 7164, 7224
    .long 7227, 7242, 7245, 7305, 7312, 7355, 7357, 7368
    .long 7376, 7419, 7424, 7958, 7960, 7966, 7968, 8006
    .long 8008, 8014, 8016, 8024, 8025, 8026, 8027, 8028
    .long 8029, 8030, 8031, 8062, 8064, 8117, 8118, 8133
    .long 8134, 8148, 8150, 8156, 8157, 8176, 8178, 8181
    .long 8182, 8191, 8199, 8200, 8203, 8232, 8234, 8287
    .long 8288, 8293, 8294, 8306, 8308, 8335, 8336, 8349
    .long 8352, 8385, 8400, 8433, 8448, 8588, 8592, 9255
    .long 9280, 9291, 9312, 11124, 11126, 11158, 11159, 11508
    .long 11513, 11558, 11559, 11560, 11565, 11566, 11568, 11624
    .long 11631, 11633, 11647, 11671, 11680, 11687, 11688, 11695
    .long 11696, 11703, 11704, 11711, 11712, 11719, 11720, 11727
    .long 11728, 11735, 11736, 11743, 11744, 11870, 11904, 11930
    .long 11931, 12020, 12032, 12246, 12272, 12288, 12289, 12352
    .long 12353, 12439, 12441, 12544, 12549, 12592, 12593, 12687
    .long 12688, 12772, 12783, 12831, 12832, 42125, 42128, 42183
    .long 42192, 42540, 42560, 42744, 42752, 42955, 42960, 42962
    .long 42963, 42964, 42965, 42970, 42994, 43053, 43056, 43066
    .long 43072, 43128, 43136, 43206, 43214, 43226, 43232, 43348
    .long 43359, 43389, 43392, 43470, 43471, 43482, 43486, 43519
    .long 43520, 43575, 43584, 43598, 43600, 43610, 43612, 43715
    .long 43739, 43767, 43777, 43783, 43785, 43791, 43793, 43799
    .long 43808, 43815, 43816, 43823, 43824, 43884, 43888, 44014
    .long 44016, 44026, 44032, 55204, 55216, 55239, 55243, 55292
    .long 57344, 64110, 64112, 64218, 64256, 64263, 64275, 64280
    .long 64285, 64311, 64312, 64317, 64318, 64319, 64320, 64322
    .long 64323, 64325, 64326, 64451, 64467, 64912, 64914, 64968
    .long 64975, 64976, 65008, 65050, 65056, 65107, 65108, 65127
    .long 65128, 65132, 65136, 65141, 65142, 65277, 65279, 65280
    .long 65281, 65471, 65474, 65480, 65482, 65488, 65490, 65496
    .long 65498, 65501, 65504, 65511, 65512, 65519, 65529, 65534
    .long 65536, 65548, 65549, 65575, 65576, 65595, 65596, 65598
    .long 65599, 65614, 65616, 65630, 65664, 65787, 65792, 65795
    .long 65799, 65844, 65847, 65935, 65936, 65949, 65952, 65953
    .long 66000, 66046, 66176, 66205, 66208, 66257, 66272, 66300
    .long 66304, 66340, 66349, 66379, 66384, 66427, 66432, 66462
    .long 66463, 66500, 66504, 66518, 66560, 66718, 66720, 66730
    .long 66736, 66772, 66776, 66812, 66816, 66856, 66864, 66916
    .long 66927, 66939, 66940, 66955, 66956, 66963, 66964, 66966
    .long 66967, 66978, 66979, 66994, 66995, 67002, 67003, 67005
    .long 67072, 67383, 67392, 67414, 67424, 67432, 67456, 67462
    .long 67463, 67505, 67506, 67515, 67584, 67590, 67592, 67593
    .long 67594, 67638, 67639, 67641, 67644, 67645, 67647, 67670
    .long 67671, 67743, 67751, 67760, 67808, 67827, 67828, 67830
    .long 67835, 67868, 67871, 67898, 67903, 67904, 67968, 68024
    .long 68028, 68048, 68050, 68100, 68101, 68103, 68108, 68116
    .long 68117, 68120, 68121, 68150, 68152, 68155, 68159, 68169
    .long 68176, 68185, 68192, 68256, 68288, 68327, 68331, 68343
    .long 68352, 68406, 68409, 68438, 68440, 68467, 68472, 68498
    .long 68505, 68509, 68521, 68528, 68608, 68681, 68736, 68787
    .long 68800, 68851, 68858, 68904, 68912, 68922, 69216, 69247
    .long 69248, 69290, 69291, 69294, 69296, 69298, 69373, 69416
    .long 69424, 69466, 69488, 69514, 69552, 69580, 69600, 69623
    .long 69632, 69710, 69714, 69750, 69759, 69827, 69837, 69838
    .long 69840, 69865, 69872, 69882, 69888, 69941, 69942, 69960
    .long 69968, 70007, 70016, 70112, 70113, 70133, 70144, 70162
    .long 70163, 70210, 70272, 70279, 70280, 70281, 70282, 70286
    .long 70287, 70302, 70303, 70314, 70320, 70379, 70384, 70394
    .long 70400, 70404, 70405, 70413, 70415, 70417, 70419, 70441
    .long 70442, 70449, 70450, 70452, 70453, 70458, 70459, 70469
    .long 70471, 70473, 70475, 70478, 70480, 70481, 70487, 70488
    .long 70493, 70500, 70502, 70509, 70512, 70517, 70656, 70748
    .long 70749, 70754, 70784, 70856, 70864, 70874, 71040, 71094
    .long 71096, 71134, 71168, 71237, 71248, 71258, 71264, 71277
    .long 71296, 71354, 71360, 71370, 71424, 71451, 71453, 71468
    .long 71472, 71495, 71680, 71740, 71840, 71923, 71935, 71943
    .long 71945, 71946, 71948, 71956, 71957, 71959, 71960, 71990
    .long 71991, 71993, 71995, 72007, 72016, 72026, 72096, 72104
    .long 72106, 72152, 72154, 72165, 72192, 72264, 72272, 72355
    .long 72368, 72441, 72448, 72458, 72704, 72713, 72714, 72759
    .long 72760, 72774, 72784, 72813, 72816, 72848, 72850, 72872
    .long 72873, 72887, 72960, 72967, 72968, 72970, 72971, 73015
    .long 73018, 73019, 73020, 73022, 73023, 73032, 73040, 73050
    .long 73056, 73062, 73063, 73065, 73066, 73103, 73104, 73106
    .long 73107, 73113, 73120, 73130, 73440, 73465, 73472, 73489
    .long 73490, 73531, 73534, 73562, 73648, 73649, 73664, 73714
    .long 73727, 74650, 74752, 74863, 74864, 74869, 74880, 75076
    .long 77712, 77811, 77824, 78934, 82944, 83527, 92160, 92729
    .long 92736, 92767, 92768, 92778, 92782, 92863, 92864, 92874
    .long 92880, 92910, 92912, 92918, 92928, 92998, 93008, 93018
    .long 93019, 93026, 93027, 93048, 93053, 93072, 93760, 93851
    .long 93952, 94027, 94031, 94088, 94095, 94112, 94176, 94181
    .long 94192, 94194, 94208, 100344, 100352, 101590, 101632, 101641
    .long 110576, 110580, 110581, 110588, 110589, 110591, 110592, 110883
    .long 110898, 110899, 110928, 110931, 110933, 110934, 110948, 110952
    .long 110960, 111356, 113664, 113771, 113776, 113789, 113792, 113801
    .long 113808, 113818, 113820, 113828, 118528, 118574, 118576, 118599
    .long 118608, 118724, 118784, 119030, 119040, 119079, 119081, 119275
    .long 119296, 119366, 119488, 119508, 119520, 119540, 119552, 119639
    .long 119648, 119673, 119808, 119893, 119894, 119965, 119966, 119968
    .long 119970, 119971, 119973, 119975, 119977, 119981, 119982, 119994
    .long 119995, 119996, 119997, 120004, 120005, 120070, 120071, 120075
    .long 120077, 120085, 120086, 120093, 120094, 120122, 120123, 120127
    .long 120128, 120133, 120134, 120135, 120138, 120145, 120146, 120486
    .long 120488, 120780, 120782, 121484, 121499, 121504, 121505, 121520
    .long 122624, 122655, 122661, 122667, 122880, 122887, 122888, 122905
    .long 122907, 122914, 122915, 122917, 122918, 122923, 122928, 122990
    .long 123023, 123024, 123136, 123181, 123184, 123198, 123200, 123210
    .long 123214, 123216, 123536, 123567, 123584, 123642, 123647, 123648
    .long 124112, 124154, 124896, 124903, 124904, 124908, 124909, 124911
    .long 124912, 124927, 124928, 125125, 125127, 125143, 125184, 125260
    .long 125264, 125274, 125278, 125280, 126065, 126133, 126209, 126270
    .long 126464, 126468, 126469, 126496, 126497, 126499, 126500, 126501
    .long 126503, 126504, 126505, 126515, 126516, 126520, 126521, 126522
    .long 126523, 126524, 126530, 126531, 126535, 126536, 126537, 126538
    .long 126539, 126540, 126541, 126544, 126545, 126547, 126548, 126549
    .long 126551, 126552, 126553, 126554, 126555, 126556, 126557, 126558
    .long 126559, 126560, 126561, 126563, 126564, 126565, 126567, 126571
    .long 126572, 126579, 126580, 126584, 126585, 126589, 126590, 126591
    .long 126592, 126602, 126603, 126620, 126625, 126628, 126629, 126634
    .long 126635, 126652, 126704, 126706, 126976, 127020, 127024, 127124
    .long 127136, 127151, 127153, 127168, 127169, 127184, 127185, 127222
    .long 127232, 127406, 127462, 127491, 127504, 127548, 127552, 127561
    .long 127568, 127570, 127584, 127590, 127744, 128728, 128732, 128749
    .long 128752, 128765, 128768, 128887, 128891, 128986, 128992, 129004
    .long 129008, 129009, 129024, 129036, 129040, 129096, 129104, 129114
    .long 129120, 129160, 129168, 129198, 129200, 129202, 129280, 129620
    .long 129632, 129646, 129648, 129661, 129664, 129673, 129680, 129726
    .long 129727, 129734, 129742, 129756, 129760, 129769, 129776, 129785
    .long 129792, 129939, 129940, 129995, 130032, 130042, 131072, 173792
    .long 173824, 177978, 177984, 178206, 178208, 183970, 183984, 191457
    .long 191472, 192094, 194560, 195102, 196608, 201547, 201552, 205744
    .long 917505, 917506, 917536, 917632, 917760, 918000, 983040, 1048574
    .long 1048576, 1114110
    .balign 4

__lasm_wide_none:
    .long 0, 1, 768, 880, 1155, 1162, 1425, 1470
    .long 1471, 1472, 1473, 1475, 1476, 1478, 1479, 1480
    .long 1552, 1563, 1564, 1565, 1611, 1632, 1648, 1649
    .long 1750, 1757, 1759, 1765, 1767, 1769, 1770, 1774
    .long 1809, 1810, 1840, 1867, 1958, 1969, 2027, 2036
    .long 2045, 2046, 2070, 2074, 2075, 2084, 2085, 2088
    .long 2089, 2094, 2137, 2140, 2200, 2208, 2250, 2274
    .long 2275, 2307, 2362, 2363, 2364, 2365, 2369, 2377
    .long 2381, 2382, 2385, 2392, 2402, 2404, 2433, 2434
    .long 2492, 2493, 2497, 2501, 2509, 2510, 2530, 2532
    .long 2558, 2559, 2561, 2563, 2620, 2621, 2625, 2627
    .long 2631, 2633, 2635, 2638, 2641, 2642, 2672, 2674
    .long 2677, 2678, 2689, 2691, 2748, 2749, 2753, 2758
    .long 2759, 2761, 2765, 2766, 2786, 2788, 2810, 2816
    .long 2817, 2818, 2876, 2877, 2879, 2880, 2881, 2885
    .long 2893, 2894, 2901, 2903, 2914, 2916, 2946, 2947
    .long 3008, 3009, 3021, 3022, 3072, 3073, 3076, 3077
    .long 3132, 3133, 3134, 3137, 3142, 3145, 3146, 3150
    .long 3157, 3159, 3170, 3172, 3201, 3202, 3260, 3261
    .long 3263, 3264, 3270, 3271, 3276, 3278, 3298, 3300
    .long 3328, 3330, 3387, 3389, 3393, 3397, 3405, 3406
    .long 3426, 3428, 3457, 3458, 3530, 3531, 3538, 3541
    .long 3542, 3543, 3633, 3634, 3636, 3643, 3655, 3663
    .long 3761, 3762, 3764, 3773, 3784, 3791, 3864, 3866
    .long 3893, 3894, 3895, 3896, 3897, 3898, 3953, 3967
    .long 3968, 3973, 3974, 3976, 3981, 3992, 3993, 4029
    .long 4038, 4039, 4141, 4145, 4146, 4152, 4153, 4155
    .long 4157, 4159, 4184, 4186, 4190, 4193, 4209, 4213
    .long 4226, 4227, 4229, 4231, 4237, 4238, 4253, 4254
    .long 4448, 4608, 4957, 4960, 5906, 5909, 5938, 5940
    .long 5970, 5972, 6002, 6004, 6068, 6070, 6071, 6078
    .long 6086, 6087, 6089, 6100, 6109, 6110, 6155, 6160
    .long 6277, 6279, 6313, 6314, 6432, 6435, 6439, 6441
    .long 6450, 6451, 6457, 6460, 6679, 6681, 6683, 6684
    .long 6742, 6743, 6744, 6751, 6752, 6753, 6754, 6755
    .long 6757, 6765, 6771, 6781, 6783, 6784, 6832, 6863
    .long 6912, 6916, 6964, 6965, 6966, 6971, 6972, 6973
    .long 6978, 6979, 7019, 7028, 7040, 7042, 7074, 7078
    .long 7080, 7082, 7083, 7086, 7142, 7143, 7144, 7146
    .long 7149, 7150, 7151, 7154, 7212, 7220, 7222, 7224
    .long 7376, 7379, 7380, 7393, 7394, 7401, 7405, 7406
    .long 7412, 7413, 7416, 7418, 7616, 7680, 8203, 8208
    .long 8234, 8239, 8288, 8293, 8294, 8304, 8400, 8433
    .long 11503, 11506, 11647, 11648, 11744, 11776, 12330, 12334
    .long 12441, 12443, 42607, 42611, 42612, 42622, 42654, 42656
    .long 42736, 42738, 43010, 43011, 43014, 43015, 43019, 43020
    .long 43045, 43047, 43052, 43053, 43204, 43206, 43232, 43250
    .long 43263, 43264, 43302, 43310, 43335, 43346, 43392, 43395
    .long 43443, 43444, 43446, 43450, 43452, 43454, 43493, 43494
    .long 43561, 43567, 43569, 43571, 43573, 43575, 43587, 43588
    .long 43596, 43597, 43644, 43645, 43696, 43697, 43698, 43701
    .long 43703, 43705, 43710, 43712, 43713, 43714, 43756, 43758
    .long 43766, 43767, 44005, 44006, 44008, 44009, 44013, 44014
    .long 55216, 55239, 55243, 55292, 64286, 64287, 65024, 65040
    .long 65056, 65072, 65279, 65280, 65529, 65532, 66045, 66046
    .long 66272, 66273, 66422, 66427, 68097, 68100, 68101, 68103
    .long 68108, 68112, 68152, 68155, 68159, 68160, 68325, 68327
    .long 68900, 68904, 69291, 69293, 69373, 69376, 69446, 69457
    .long 69506, 69510, 69633, 69634, 69688, 69703, 69744, 69745
    .long 69747, 69749, 69759, 69762, 69811, 69815, 69817, 69819
    .long 69826, 69827, 69888, 69891, 69927, 69932, 69933, 69941
    .long 70003, 70004, 70016, 70018, 70070, 70079, 70089, 70093
    .long 70095, 70096, 70191, 70194, 70196, 70197, 70198, 70200
    .long 70206, 70207, 70209, 70210, 70367, 70368, 70371, 70379
    .long 70400, 70402, 70459, 70461, 70464, 70465, 70502, 70509
    .long 70512, 70517, 70712, 70720, 70722, 70725, 70726, 70727
    .long 70750, 70751, 70835, 70841, 70842, 70843, 70847, 70849
    .long 70850, 70852, 71090, 71094, 71100, 71102, 71103, 71105
    .long 71132, 71134, 71219, 71227, 71229, 71230, 71231, 71233
    .long 71339, 71340, 71341, 71342, 71344, 71350, 71351, 71352
    .long 71453, 71456, 71458, 71462, 71463, 71468, 71727, 71736
    .long 71737, 71739, 71995, 71997, 71998, 71999, 72003, 72004
    .long 72148, 72152, 72154, 72156, 72160, 72161, 72193, 72203
    .long 72243, 72249, 72251, 72255, 72263, 72264, 72273, 72279
    .long 72281, 72284, 72330, 72343, 72344, 72346, 72752, 72759
    .long 72760, 72766, 72767, 72768, 72850, 72872, 72874, 72881
    .long 72882, 72884, 72885, 72887, 73009, 73015, 73018, 73019
    .long 73020, 73022, 73023, 73030, 73031, 73032, 73104, 73106
    .long 73109, 73110, 73111, 73112, 73459, 73461, 73472, 73474
    .long 73526, 73531, 73536, 73537, 73538, 73539, 78896, 78913
    .long 78919, 78934, 92912, 92917, 92976, 92983, 94031, 94032
    .long 94095, 94099, 94180, 94181, 113821, 113823, 113824, 113828
    .long 118528, 118574, 118576, 118599, 119143, 119146, 119155, 119171
    .long 119173, 119180, 119210, 119214, 119362, 119365, 121344, 121399
    .long 121403, 121453, 121461, 121462, 121476, 121477, 121499, 121504
    .long 121505, 121520, 122880, 122887, 122888, 122905, 122907, 122914
    .long 122915, 122917, 122918, 122923, 123023, 123024, 123184, 123191
    .long 123566, 123567, 123628, 123632, 124140, 124144, 125136, 125143
    .long 125252, 125259, 917505, 917506, 917536, 917632, 917760, 918000
    .balign 4

__lasm_wide_double:
    .long 4352, 4448, 8986, 8988, 9001, 9003, 9193, 9197
    .long 9200, 9201, 9203, 9204, 9725, 9727, 9748, 9750
    .long 9800, 9812, 9855, 9856, 9875, 9876, 9889, 9890
    .long 9898, 9900, 9917, 9919, 9924, 9926, 9934, 9935
    .long 9940, 9941, 9962, 9963, 9970, 9972, 9973, 9974
    .long 9978, 9979, 9981, 9982, 9989, 9990, 9994, 9996
    .long 10024, 10025, 10060, 10061, 10062, 10063, 10067, 10070
    .long 10071, 10072, 10133, 10136, 10160, 10161, 10175, 10176
    .long 11035, 11037, 11088, 11089, 11093, 11094, 11904, 11930
    .long 11931, 12020, 12032, 12246, 12272, 12330, 12334, 12351
    .long 12353, 12439, 12443, 12544, 12549, 12592, 12593, 12687
    .long 12688, 12772, 12783, 12831, 12832, 42125, 42128, 42183
    .long 43360, 43389, 44032, 55204, 63744, 64110, 64112, 64218
    .long 65040, 65050, 65072, 65107, 65108, 65127, 65128, 65132
    .long 65281, 65377, 65504, 65511, 94176, 94180, 94192, 94194
    .long 94208, 100344, 100352, 101590, 101632, 101641, 110576, 110580
    .long 110581, 110588, 110589, 110591, 110592, 110883, 110898, 110899
    .long 110928, 110931, 110933, 110934, 110948, 110952, 110960, 111356
    .long 126980, 126981, 127183, 127184, 127374, 127375, 127377, 127387
    .long 127488, 127491, 127504, 127548, 127552, 127561, 127568, 127570
    .long 127584, 127590, 127744, 127777, 127789, 127798, 127799, 127869
    .long 127870, 127892, 127904, 127947, 127951, 127956, 127968, 127985
    .long 127988, 127989, 127992, 128063, 128064, 128065, 128066, 128253
    .long 128255, 128318, 128331, 128335, 128336, 128360, 128378, 128379
    .long 128405, 128407, 128420, 128421, 128507, 128592, 128640, 128710
    .long 128716, 128717, 128720, 128723, 128725, 128728, 128732, 128736
    .long 128747, 128749, 128756, 128765, 128992, 129004, 129008, 129009
    .long 129292, 129339, 129340, 129350, 129351, 129536, 129648, 129661
    .long 129664, 129673, 129680, 129726, 129727, 129734, 129742, 129756
    .long 129760, 129769, 129776, 129785, 131072, 173792, 173824, 177978
    .long 177984, 178206, 178208, 183970, 183984, 191457, 191472, 192094
    .long 194560, 195102, 196608, 201547, 201552, 205744
    .balign 4

__lasm_to_upper:
    .long 97, 122, 1, 4294967264, 181, 181, 1, 743
    .long 224, 246, 1, 4294967264, 248, 254, 1, 4294967264
    .long 255, 255, 1, 121, 257, 303, 2, 4294967295
    .long 305, 305, 1, 4294967064, 307, 311, 2, 4294967295
    .long 314, 328, 2, 4294967295, 331, 375, 2, 4294967295
    .long 378, 382, 2, 4294967295, 383, 383, 1, 4294966996
    .long 384, 384, 1, 195, 387, 389, 2, 4294967295
    .long 392, 392, 1, 4294967295, 396, 396, 1, 4294967295
    .long 402, 402, 1, 4294967295, 405, 405, 1, 97
    .long 409, 409, 1, 4294967295, 410, 410, 1, 163
    .long 414, 414, 1, 130, 417, 421, 2, 4294967295
    .long 424, 424, 1, 4294967295, 429, 429, 1, 4294967295
    .long 432, 432, 1, 4294967295, 436, 438, 2, 4294967295
    .long 441, 441, 1, 4294967295, 445, 445, 1, 4294967295
    .long 447, 447, 1, 56, 453, 453, 1, 4294967295
    .long 454, 454, 1, 4294967294, 456, 456, 1, 4294967295
    .long 457, 457, 1, 4294967294, 459, 459, 1, 4294967295
    .long 460, 460, 1, 4294967294, 462, 476, 2, 4294967295
    .long 477, 477, 1, 4294967217, 479, 495, 2, 4294967295
    .long 498, 498, 1, 4294967295, 499, 499, 1, 4294967294
    .long 501, 501, 1, 4294967295, 505, 543, 2, 4294967295
    .long 547, 563, 2, 4294967295, 572, 572, 1, 4294967295
    .long 575, 576, 1, 10815, 578, 578, 1, 4294967295
    .long 583, 591, 2, 4294967295, 592, 592, 1, 10783
    .long 593, 593, 1, 10780, 594, 594, 1, 10782
    .long 595, 595, 1, 4294967086, 596, 596, 1, 4294967090
    .long 598, 599, 1, 4294967091, 601, 601, 1, 4294967094
    .long 603, 603, 1, 4294967093, 604, 604, 1, 42319
    .long 608, 608, 1, 4294967091, 609, 609, 1, 42315
    .long 611, 611, 1, 4294967089, 613, 613, 1, 42280
    .long 614, 614, 1, 42308, 616, 616, 1, 4294967087
    .long 617, 617, 1, 4294967085, 618, 618, 1, 42308
    .long 619, 619, 1, 10743, 620, 620, 1, 42305
    .long 623, 623, 1, 4294967085, 625, 625, 1, 10749
    .long 626, 626, 1, 4294967083, 629, 629, 1, 4294967082
    .long 637, 637, 1, 10727, 640, 640, 1, 4294967078
    .long 642, 642, 1, 42307, 643, 643, 1, 4294967078
    .long 647, 647, 1, 42282, 648, 648, 1, 4294967078
    .long 649, 649, 1, 4294967227, 650, 651, 1, 4294967079
    .long 652, 652, 1, 4294967225, 658, 658, 1, 4294967077
    .long 669, 669, 1, 42261, 670, 670, 1, 42258
    .long 837, 837, 1, 84, 881, 883, 2, 4294967295
    .long 887, 887, 1, 4294967295, 891, 893, 1, 130
    .long 940, 940, 1, 4294967258, 941, 943, 1, 4294967259
    .long 945, 961, 1, 4294967264, 962, 962, 1, 4294967265
    .long 963, 971, 1, 4294967264, 972, 972, 1, 4294967232
    .long 973, 974, 1, 4294967233, 976, 976, 1, 4294967234
    .long 977, 977, 1, 4294967239, 981, 981, 1, 4294967249
    .long 982, 982, 1, 4294967242, 983, 983, 1, 4294967288
    .long 985, 1007, 2, 4294967295, 1008, 1008, 1, 4294967210
    .long 1009, 1009, 1, 4294967216, 1010, 1010, 1, 7
    .long 1011, 1011, 1, 4294967180, 1013, 1013, 1, 4294967200
    .long 1016, 1016, 1, 4294967295, 1019, 1019, 1, 4294967295
    .long 1072, 1103, 1, 4294967264, 1104, 1119, 1, 4294967216
    .long 1121, 1153, 2, 4294967295, 1163, 1215, 2, 4294967295
    .long 1218, 1230, 2, 4294967295, 1231, 1231, 1, 4294967281
    .long 1233, 1327, 2, 4294967295, 1377, 1414, 1, 4294967248
    .long 4304, 4346, 1, 3008, 4349, 4351, 1, 3008
    .long 5112, 5117, 1, 4294967288, 7296, 7296, 1, 4294961042
    .long 7297, 7297, 1, 4294961043, 7298, 7298, 1, 4294961052
    .long 7299, 7300, 1, 4294961054, 7301, 7301, 1, 4294961053
    .long 7302, 7302, 1, 4294961060, 7303, 7303, 1, 4294961115
    .long 7304, 7304, 1, 35266, 7545, 7545, 1, 35332
    .long 7549, 7549, 1, 3814, 7566, 7566, 1, 35384
    .long 7681, 7829, 2, 4294967295, 7835, 7835, 1, 4294967237
    .long 7841, 7935, 2, 4294967295, 7936, 7943, 1, 8
    .long 7952, 7957, 1, 8, 7968, 7975, 1, 8
    .long 7984, 7991, 1, 8, 8000, 8005, 1, 8
    .long 8017, 8023, 2, 8, 8032, 8039, 1, 8
    .long 8048, 8049, 1, 74, 8050, 8053, 1, 86
    .long 8054, 8055, 1, 100, 8056, 8057, 1, 128
    .long 8058, 8059, 1, 112, 8060, 8061, 1, 126
    .long 8064, 8071, 1, 8, 8080, 8087, 1, 8
    .long 8096, 8103, 1, 8, 8112, 8113, 1, 8
    .long 8115, 8115, 1, 9, 8126, 8126, 1, 4294960091
    .long 8131, 8131, 1, 9, 8144, 8145, 1, 8
    .long 8160, 8161, 1, 8, 8165, 8165, 1, 7
    .long 8179, 8179, 1, 9, 8526, 8526, 1, 4294967268
    .long 8560, 8575, 1, 4294967280, 8580, 8580, 1, 4294967295
    .long 9424, 9449, 1, 4294967270, 11312, 11359, 1, 4294967248
    .long 11361, 11361, 1, 4294967295, 11365, 11365, 1, 4294956501
    .long 11366, 11366, 1, 4294956504, 11368, 11372, 2, 4294967295
    .long 11379, 11379, 1, 4294967295, 11382, 11382, 1, 4294967295
    .long 11393, 11491, 2, 4294967295, 11500, 11502, 2, 4294967295
    .long 11507, 11507, 1, 4294967295, 11520, 11557, 1, 4294960032
    .long 11559, 11559, 1, 4294960032, 11565, 11565, 1, 4294960032
    .long 42561, 42605, 2, 4294967295, 42625, 42651, 2, 4294967295
    .long 42787, 42799, 2, 4294967295, 42803, 42863, 2, 4294967295
    .long 42874, 42876, 2, 4294967295, 42879, 42887, 2, 4294967295
    .long 42892, 42892, 1, 4294967295, 42897, 42899, 2, 4294967295
    .long 42900, 42900, 1, 48, 42903, 42921, 2, 4294967295
    .long 42933, 42947, 2, 4294967295, 42952, 42954, 2, 4294967295
    .long 42961, 42961, 1, 4294967295, 42967, 42969, 2, 4294967295
    .long 42998, 42998, 1, 4294967295, 43859, 43859, 1, 4294966368
    .long 43888, 43967, 1, 4294928432, 65345, 65370, 1, 4294967264
    .long 66600, 66639, 1, 4294967256, 66776, 66811, 1, 4294967256
    .long 66967, 66977, 1, 4294967257, 66979, 66993, 1, 4294967257
    .long 66995, 67001, 1, 4294967257, 67003, 67004, 1, 4294967257
    .long 68800, 68850, 1, 4294967232, 71872, 71903, 1, 4294967264
    .long 93792, 93823, 1, 4294967264, 125218, 125251, 1, 4294967262
    .balign 4

__lasm_to_lower:
    .long 65, 90, 1, 32, 192, 214, 1, 32
    .long 216, 222, 1, 32, 256, 302, 2, 1
    .long 304, 304, 1, 4294967097, 306, 310, 2, 1
    .long 313, 327, 2, 1, 330, 374, 2, 1
    .long 376, 376, 1, 4294967175, 377, 381, 2, 1
    .long 385, 385, 1, 210, 386, 388, 2, 1
    .long 390, 390, 1, 206, 391, 391, 1, 1
    .long 393, 394, 1, 205, 395, 395, 1, 1
    .long 398, 398, 1, 79, 399, 399, 1, 202
    .long 400, 400, 1, 203, 401, 401, 1, 1
    .long 403, 403, 1, 205, 404, 404, 1, 207
    .long 406, 406, 1, 211, 407, 407, 1, 209
    .long 408, 408, 1, 1, 412, 412, 1, 211
    .long 413, 413, 1, 213, 415, 415, 1, 214
    .long 416, 420, 2, 1, 422, 422, 1, 218
    .long 423, 423, 1, 1, 425, 425, 1, 218
    .long 428, 428, 1, 1, 430, 430, 1, 218
    .long 431, 431, 1, 1, 433, 434, 1, 217
    .long 435, 437, 2, 1, 439, 439, 1, 219
    .long 440, 440, 1, 1, 444, 444, 1, 1
    .long 452, 452, 1, 2, 453, 453, 1, 1
    .long 455, 455, 1, 2, 456, 456, 1, 1
    .long 458, 458, 1, 2, 459, 475, 2, 1
    .long 478, 494, 2, 1, 497, 497, 1, 2
    .long 498, 500, 2, 1, 502, 502, 1, 4294967199
    .long 503, 503, 1, 4294967240, 504, 542, 2, 1
    .long 544, 544, 1, 4294967166, 546, 562, 2, 1
    .long 570, 570, 1, 10795, 571, 571, 1, 1
    .long 573, 573, 1, 4294967133, 574, 574, 1, 10792
    .long 577, 577, 1, 1, 579, 579, 1, 4294967101
    .long 580, 580, 1, 69, 581, 581, 1, 71
    .long 582, 590, 2, 1, 880, 882, 2, 1
    .long 886, 886, 1, 1, 895, 895, 1, 116
    .long 902, 902, 1, 38, 904, 906, 1, 37
    .long 908, 908, 1, 64, 910, 911, 1, 63
    .long 913, 929, 1, 32, 931, 939, 1, 32
    .long 975, 975, 1, 8, 984, 1006, 2, 1
    .long 1012, 1012, 1, 4294967236, 1015, 1015, 1, 1
    .long 1017, 1017, 1, 4294967289, 1018, 1018, 1, 1
    .long 1021, 1023, 1, 4294967166, 1024, 1039, 1, 80
    .long 1040, 1071, 1, 32, 1120, 1152, 2, 1
    .long 1162, 1214, 2, 1, 1216, 1216, 1, 15
    .long 1217, 1229, 2, 1, 1232, 1326, 2, 1
    .long 1329, 1366, 1, 48, 4256, 4293, 1, 7264
    .long 4295, 4295, 1, 7264, 4301, 4301, 1, 7264
    .long 5024, 5103, 1, 38864, 5104, 5109, 1, 8
    .long 7312, 7354, 1, 4294964288, 7357, 7359, 1, 4294964288
    .long 7680, 7828, 2, 1, 7838, 7838, 1, 4294959681
    .long 7840, 7934, 2, 1, 7944, 7951, 1, 4294967288
    .long 7960, 7965, 1, 4294967288, 7976, 7983, 1, 4294967288
    .long 7992, 7999, 1, 4294967288, 8008, 8013, 1, 4294967288
    .long 8025, 8031, 2, 4294967288, 8040, 8047, 1, 4294967288
    .long 8072, 8079, 1, 4294967288, 8088, 8095, 1, 4294967288
    .long 8104, 8111, 1, 4294967288, 8120, 8121, 1, 4294967288
    .long 8122, 8123, 1, 4294967222, 8124, 8124, 1, 4294967287
    .long 8136, 8139, 1, 4294967210, 8140, 8140, 1, 4294967287
    .long 8152, 8153, 1, 4294967288, 8154, 8155, 1, 4294967196
    .long 8168, 8169, 1, 4294967288, 8170, 8171, 1, 4294967184
    .long 8172, 8172, 1, 4294967289, 8184, 8185, 1, 4294967168
    .long 8186, 8187, 1, 4294967170, 8188, 8188, 1, 4294967287
    .long 8486, 8486, 1, 4294959779, 8490, 8490, 1, 4294958913
    .long 8491, 8491, 1, 4294959034, 8498, 8498, 1, 28
    .long 8544, 8559, 1, 16, 8579, 8579, 1, 1
    .long 9398, 9423, 1, 26, 11264, 11311, 1, 48
    .long 11360, 11360, 1, 1, 11362, 11362, 1, 4294956553
    .long 11363, 11363, 1, 4294963482, 11364, 11364, 1, 4294956569
    .long 11367, 11371, 2, 1, 11373, 11373, 1, 4294956516
    .long 11374, 11374, 1, 4294956547, 11375, 11375, 1, 4294956513
    .long 11376, 11376, 1, 4294956514, 11378, 11378, 1, 1
    .long 11381, 11381, 1, 1, 11390, 11391, 1, 4294956481
    .long 11392, 11490, 2, 1, 11499, 11501, 2, 1
    .long 11506, 11506, 1, 1, 42560, 42604, 2, 1
    .long 42624, 42650, 2, 1, 42786, 42798, 2, 1
    .long 42802, 42862, 2, 1, 42873, 42875, 2, 1
    .long 42877, 42877, 1, 4294931964, 42878, 42886, 2, 1
    .long 42891, 42891, 1, 1, 42893, 42893, 1, 4294925016
    .long 42896, 42898, 2, 1, 42902, 42920, 2, 1
    .long 42922, 42922, 1, 4294924988, 42923, 42923, 1, 4294924977
    .long 42924, 42924, 1, 4294924981, 42925, 42925, 1, 4294924991
    .long 42926, 42926, 1, 4294924988, 42928, 42928, 1, 4294925038
    .long 42929, 42929, 1, 4294925014, 42930, 42930, 1, 4294925035
    .long 42931, 42931, 1, 928, 42932, 42946, 2, 1
    .long 42948, 42948, 1, 4294967248, 42949, 42949, 1, 4294924989
    .long 42950, 42950, 1, 4294931912, 42951, 42953, 2, 1
    .long 42960, 42960, 1, 1, 42966, 42968, 2, 1
    .long 42997, 42997, 1, 1, 65313, 65338, 1, 32
    .long 66560, 66599, 1, 40, 66736, 66771, 1, 40
    .long 66928, 66938, 1, 39, 66940, 66954, 1, 39
    .long 66956, 66962, 1, 39, 66964, 66965, 1, 39
    .long 68736, 68786, 1, 64, 71840, 71871, 1, 32
    .long 93760, 93791, 1, 32, 125184, 125217, 1, 34
    .balign 4

__lasm_class_names:
    .asciz "alnum\000\000"
    .asciz "alpha\000\000"
    .asciz "blank\000\000"
    .asciz "cntrl\000\000"
    .asciz "digit\000\000"
    .asciz "graph\000\000"
    .asciz "lower\000\000"
    .asciz "print\000\000"
    .asciz "punct\000\000"
    .asciz "space\000\000"
    .asciz "upper\000\000"
    .asciz "xdigit\000"
    .balign 4

localeconv:
    movl $__lasm_conventions, %eax
    retq

setlocale:
    cmpl $12, %edi
    jbe .l432_0
    xorl %eax, %eax
    retq
.l432_0:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    pushq %rax
    movq %rsi, %r14
    movl %edi, %ebx
    testq %rsi, %rsi
    je .l432_1
    movl $1, %eax
    movl %ebx, %ecx
    shll %cl, %eax
    cmpl $6, %ebx
    movl $8127, %ebp
    cmovnel %eax, %ebp
    cmpb $0, (%r14)
    je .l432_2
.l432_3:
    movl $.l432_4, %esi
    movq %r14, %rdi
    callq strcmp
    testl %eax, %eax
    je .l432_5
    movl $.l432_6, %esi
    movq %r14, %rdi
    callq strcmp
    testl %eax, %eax
    je .l432_5
    movl $.l432_7, %esi
    movq %r14, %rdi
    callq strcmp
    testl %eax, %eax
    je .l432_8
    movl $.l432_9, %esi
    movq %r14, %rdi
    callq strcmp
    testl %eax, %eax
    je .l432_8
    xorl %eax, %eax
    jmp .l432_10
.l432_5:
    notl %ebp
    andl __lasm_locale(%rip), %ebp
    jmp .l432_11
.l432_1:
    movl __lasm_locale(%rip), %ebp
    jmp .l432_12
.l432_2:
    movl $.l432_13, %edi
    callq getenv
    testq %rax, %rax
    je .l432_14
    movq %rax, %r14
    cmpb $0, (%rax)
    jne .l432_3
.l432_14:
    movl %ebx, %eax
    leaq (%rax,%rax,8), %rax
    leaq __lasm_kinds(,%rax,2), %rdi
    callq getenv
    testq %rax, %rax
    je .l432_15
    movq %rax, %r14
    cmpb $0, (%rax)
    jne .l432_3
.l432_15:
    movl $.l432_16, %edi
    callq getenv
    testq %rax, %rax
    je .l432_17
    cmpb $0, (%rax)
    movl $.l432_7, %r14d
    cmovneq %rax, %r14
    jmp .l432_3
.l432_8:
    orl __lasm_locale(%rip), %ebp
.l432_11:
    movl %ebp, __lasm_locale(%rip)
    movl %ebp, %eax
    andl $1, %eax
    movl %eax, __lasm_utf8(%rip)
.l432_12:
    cmpl $6, %ebx
    jne .l432_18
    testl %ebp, %ebp
    je .l432_19
    cmpl $8127, %ebp
    jne .l432_20
.l432_19:
    testl %ebp, %ebp
    movl $.l432_4, %ecx
    movl $.l432_7, %eax
    cmoveq %rcx, %rax
    jmp .l432_10
.l432_18:
    btl %ebx, %ebp
    movl $.l432_4, %ecx
    movl $.l432_7, %eax
    cmovaeq %rcx, %rax
    jmp .l432_10
.l432_20:
    movl $__lasm_locale_name, %r14d
    movl $__lasm_kinds, %ebx
    xorl %r15d, %r15d
    movl $.l432_4, %r12d
.l432_21:
    testl %r15d, %r15d
    je .l432_22
    cmpl $6, %r15d
    je .l432_23
    movb $59, (%r14)
    incq %r14
.l432_22:
    movq %r14, %rdi
    movq %rbx, %rsi
    callq strcpy
    movq %rax, %rdi
    callq strlen
    leaq (%r14,%rax), %r13
    leaq (%r14,%rax), %rdi
    incq %rdi
    movb $61, -1(%rdi)
    btl %r15d, %ebp
    movl $.l432_7, %esi
    cmovaeq %r12, %rsi
    callq strcpy
    movq %rax, %rdi
    callq strlen
    leaq (%rax,%r13), %r14
    incq %r14
.l432_23:
    incq %r15
    addq $18, %rbx
    cmpq $13, %r15
    jne .l432_21
    movl $__lasm_locale_name, %eax
.l432_10:
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l432_17:
    movl $.l432_7, %r14d
    jmp .l432_3
    .section .rodata
.l432_4:
    .asciz "C"
.l432_6:
    .asciz "POSIX"
.l432_7:
    .asciz "C.UTF-8"
.l432_9:
    .asciz "C.utf8"
.l432_13:
    .asciz "LC_ALL"
.l432_16:
    .asciz "LANG"
    .balign 4

strcoll:
    jmp strcmp

__lasm_conventions:
    .quad .l434_0, .l434_1, .l434_1, .l434_1, .l434_1, .l434_1, .l434_1, .l434_1
    .quad .l434_1, .l434_1
    .zero 14,127
    .zero 2
    .section .rodata
.l434_0:
    .asciz "."
.l434_1:
    .zero 1
    .balign 4

__lasm_kinds:
    .asciz "LC_CTYPE\000\000\000\000\000\000\000\000\000"
    .asciz "LC_NUMERIC\000\000\000\000\000\000\000"
    .asciz "LC_TIME\000\000\000\000\000\000\000\000\000\000"
    .asciz "LC_COLLATE\000\000\000\000\000\000\000"
    .asciz "LC_MONETARY\000\000\000\000\000\000"
    .asciz "LC_MESSAGES\000\000\000\000\000\000"
    .asciz "LC_ALL\000\000\000\000\000\000\000\000\000\000\000"
    .asciz "LC_PAPER\000\000\000\000\000\000\000\000\000"
    .asciz "LC_NAME\000\000\000\000\000\000\000\000\000\000"
    .asciz "LC_ADDRESS\000\000\000\000\000\000\000"
    .asciz "LC_TELEPHONE\000\000\000\000\000"
    .asciz "LC_MEASUREMENT\000\000\000"
    .asciz "LC_IDENTIFICATION"
    .balign 4

__lasm_locale:
    .long 0
    .balign 4

__lasm_utf8:
    .long 0
    .balign 4

__lasm_locale_name:
    .zero 256
    .balign 4

clock_gettime:
    movslq %edi, %rdi
    movl $228, %eax
    xorl %edx, %edx
    syscall
    testq %rax, %rax
    jns .l439_0
    movl %eax, %ecx
    negl %ecx
    movl %ecx, __lasm_errno(%rip)
.l439_0:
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
    jns .l440_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
.l440_0:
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
    jns .l441_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
.l441_0:
    movq -16(%rsp), %rax
    testq %r8, %r8
    je .l441_1
    movq %rax, (%r8)
.l441_1:
    retq

clock:
    leaq -16(%rsp), %rsi
    movl $228, %eax
    movl $2, %edi
    xorl %edx, %edx
    syscall
    testq %rax, %rax
    jns .l442_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
.l442_0:
    imulq $1000000, -16(%rsp), %rcx
    movl -8(%rsp), %eax
    imulq $274877907, %rax, %rax
    shrq $38, %rax
    addq %rcx, %rax
    retq

timespec_get:
    xorl %eax, %eax
    cmpl $1, %esi
    jne .l443_0
    movq %rdi, %rcx
    movl $228, %eax
    xorl %edi, %edi
    movq %rcx, %rsi
    xorl %edx, %edx
    syscall
    movq %rax, %rcx
    movl $1, %eax
    testq %rcx, %rcx
    js .l443_1
.l443_0:
    retq
.l443_1:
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
    jne .l445_0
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
    jg .l445_1
    addl $59, %r8d
    xorl %eax, %eax
    testb $3, %dil
    jne .l445_2
    imull $-1030792151, %edi, %eax
    addl $85899344, %eax
    rorl $2, %eax
    cmpl $42949673, %eax
    setae %al
    testb $12, %dil
    sete %cl
    orb %al, %cl
    movzbl %cl, %eax
.l445_2:
    addl %eax, %r8d
    jmp .l445_3
.l445_0:
    movl $75, __lasm_errno(%rip)
    xorl %esi, %esi
    jmp .l445_4
.l445_1:
    addl $-306, %r8d
.l445_3:
    movl %r8d, 28(%rsi)
    movl $0, 32(%rsi)
.l445_4:
    movq %rsi, %rax
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    popq %rbp
    retq

__lasm_zone_time:
    pushq %rbp
    pushq %rbx
    movq (%rdi), %rdx
    movzbl (%rdx), %ecx
    cmpl $45, %ecx
    je .l446_0
    cmpl $43, %ecx
    jne .l446_1
.l446_0:
    incq %rdx
    movq %rdx, (%rdi)
.l446_1:
    xorl %esi, %esi
    movl $3600, %r9d
    movl $167, %r8d
.l446_2:
    cmpl $3600, %r9d
    movl $59, %r10d
    cmovel %r8d, %r10d
    movsbl (%rdx), %r11d
    addl $-58, %r11d
    movl $1073741824, %eax
    cmpl $-10, %r11d
    jb .l446_3
    incq %rdx
    xorl %r11d, %r11d
.l446_4:
    leal (%r11,%r11,4), %r11d
    movq %rdx, (%rdi)
    movsbl -1(%rdx), %ebx
    leal (%rbx,%r11,2), %r11d
    addl $-48, %r11d
    movsbl (%rdx), %ebx
    leal -48(%rbx), %ebp
    incq %rdx
    cmpl $9, %ebp
    ja .l446_5
    cmpl %r10d, %r11d
    jle .l446_4
.l446_5:
    cmpl %r10d, %r11d
    ja .l446_3
    imull %r9d, %r11d
    addl %r11d, %esi
    cmpl $1, %r9d
    je .l446_6
    cmpb $58, %bl
    jne .l446_6
    movq %rdx, (%rdi)
    movslq %r9d, %rax
    imulq $-2004318071, %rax, %rax
    shrq $32, %rax
    addl %r9d, %eax
    movl %eax, %r10d
    shrl $31, %r10d
    sarl $5, %eax
    addl %r10d, %eax
    addl $59, %r9d
    cmpl $118, %r9d
    movl %eax, %r9d
    ja .l446_2
.l446_6:
    movl %esi, %eax
    negl %eax
    cmpb $45, %cl
    cmovnel %esi, %eax
.l446_3:
    popq %rbx
    popq %rbp
    retq

__lasm_zone_read:
    pushq %rbx
    subq $16, %rsp
    movq %rsi, %rbx
    movl $0, 40(%rsi)
    movq $0, 32(%rsi)
    movb (%rdi), %al
    cmpb $58, %al
    jne .l447_0
    movb 1(%rdi), %al
    incq %rdi
.l447_0:
    testb %al, %al
    movl $.l447_1, %esi
    cmovneq %rdi, %rsi
    movq %rsi, 8(%rsp)
    xorl %eax, %eax
    movb %al, 16(%rbx)
    movb %al, (%rbx)
    movb (%rsi), %dl
    xorl %ecx, %ecx
    cmpb $60, %dl
    sete %cl
    addq %rsi, %rcx
.l447_2:
    movb (%rcx), %sil
    movsbl %sil, %edi
    movl %edi, %r8d
    orl $32, %r8d
    addl $-97, %r8d
    cmpl $26, %r8d
    jb .l447_3
    cmpb $60, %dl
    jne .l447_4
    addl $-48, %edi
    cmpl $10, %edi
    jb .l447_3
    cmpb $45, %sil
    je .l447_3
    movzbl %sil, %edi
    cmpl $43, %edi
    jne .l447_5
.l447_3:
    cmpl $14, %eax
    jg .l447_6
    movslq %eax, %rdi
    incl %eax
    movb %sil, (%rbx,%rdi)
.l447_6:
    incq %rcx
    jmp .l447_2
.l447_4:
    cmpl $2, %eax
    jg .l447_7
.l447_8:
    movb $0, (%rbx)
    jmp .l447_9
.l447_5:
    cmpl $3, %eax
    jl .l447_8
    cmpb $62, %sil
    jne .l447_8
    incq %rcx
.l447_7:
    movl %eax, %eax
    movb $0, (%rbx,%rax)
    leaq 8(%rsp), %rdi
    movq %rcx, (%rdi)
    callq __lasm_zone_time
    cmpl $1073741824, %eax
    je .l447_9
    negl %eax
    movl %eax, 36(%rbx)
    movl %eax, 32(%rbx)
    movq 8(%rsp), %rcx
    movb (%rcx), %dl
    xorl %eax, %eax
    cmpb $60, %dl
    sete %al
    addq %rcx, %rax
    xorl %ecx, %ecx
.l447_10:
    movb (%rax), %sil
    movsbl %sil, %edi
    movl %edi, %r8d
    orl $32, %r8d
    addl $-97, %r8d
    cmpl $26, %r8d
    jb .l447_11
    cmpb $60, %dl
    jne .l447_12
    addl $-48, %edi
    cmpl $10, %edi
    jb .l447_11
    cmpb $45, %sil
    je .l447_11
    movzbl %sil, %edi
    cmpl $43, %edi
    jne .l447_13
.l447_11:
    cmpl $14, %ecx
    jg .l447_14
    movslq %ecx, %rdi
    incl %ecx
    movb %sil, 16(%rbx,%rdi)
.l447_14:
    incq %rax
    jmp .l447_10
.l447_12:
    cmpl $2, %ecx
    jg .l447_15
.l447_16:
    movb $0, 16(%rbx)
    movq $-16, %rax
.l447_17:
    movb 16(%rbx,%rax), %cl
    movb %cl, 32(%rbx,%rax)
    incq %rax
    jne .l447_17
    jmp .l447_9
.l447_13:
    cmpl $3, %ecx
    jl .l447_16
    cmpb $62, %sil
    jne .l447_16
    incq %rax
.l447_15:
    movl %ecx, %ecx
    movb $0, 16(%rbx,%rcx)
    movq %rax, 8(%rsp)
    movl $3600, %ecx
    addl 32(%rbx), %ecx
    movl %ecx, 36(%rbx)
    movzbl (%rax), %eax
    testl %eax, %eax
    je .l447_18
    cmpl $44, %eax
    je .l447_18
    leaq 8(%rsp), %rdi
    callq __lasm_zone_time
    cmpl $1073741824, %eax
    je .l447_18
    negl %eax
    movl %eax, 36(%rbx)
.l447_18:
    movl $1, 40(%rbx)
    movq 8(%rsp), %rax
    movb (%rax), %cl
    testb %cl, %cl
    je .l447_19
    cmpb $44, %cl
    jne .l447_19
    movb $0, 44(%rbx)
    movl $7200, 52(%rbx)
    movzbl 1(%rax), %edx
    cmpl $74, %edx
    je .l447_20
    cmpl $77, %edx
    jne .l447_21
    movb $77, 44(%rbx)
    movsbl 2(%rax), %edx
    addq $2, %rax
    leal -58(%rdx), %esi
    movl $-1, %ecx
    cmpl $-10, %esi
    jb .l447_22
    xorl %esi, %esi
.l447_23:
    leal (%rsi,%rsi,4), %ecx
    leal (%rdx,%rcx,2), %esi
    addl $-48, %esi
    movsbl 1(%rax), %edx
    incq %rax
    leal -48(%rdx), %ecx
    cmpl $9, %ecx
    ja .l447_24
    cmpl $13, %esi
    jl .l447_23
.l447_24:
    cmpl $13, %esi
    movl $-1, %ecx
    cmovll %esi, %ecx
.l447_22:
    movw %cx, 46(%rbx)
    leaq 1(%rax), %rsi
    movq %rsi, (%rsp)
    cmpb $46, (%rax)
    jne .l447_19
    movsbl (%rsi), %eax
    leal -58(%rax), %edi
    movl $-1, %edx
    cmpl $-10, %edi
    jb .l447_25
    xorl %edi, %edi
.l447_26:
    leal (%rdi,%rdi,4), %edx
    leal (%rax,%rdx,2), %edi
    addl $-48, %edi
    movsbl 1(%rsi), %eax
    incq %rsi
    leal -48(%rax), %edx
    cmpl $9, %edx
    ja .l447_27
    cmpl $6, %edi
    jl .l447_26
.l447_27:
    cmpl $6, %edi
    movl $-1, %edx
    cmovll %edi, %edx
.l447_25:
    movw %dx, 48(%rbx)
    leaq 1(%rsi), %rax
    movq %rax, (%rsp)
    cmpb $46, (%rsi)
    jne .l447_19
    movsbl (%rax), %edi
    leal -58(%rdi), %r8d
    movl $-1, %esi
    cmpl $-10, %r8d
    jb .l447_28
    xorl %r8d, %r8d
.l447_29:
    leal (%r8,%r8,4), %esi
    leal (%rdi,%rsi,2), %r8d
    addl $-48, %r8d
    movsbl 1(%rax), %edi
    incq %rax
    leal -48(%rdi), %esi
    cmpl $9, %esi
    ja .l447_30
    cmpl $7, %r8d
    jl .l447_29
.l447_30:
    movq %rax, (%rsp)
    cmpl $7, %r8d
    movl $-1, %esi
    cmovll %r8d, %esi
.l447_28:
    movw %si, 50(%rbx)
    testw %cx, %cx
    jle .l447_19
    testw %dx, %dx
    jg .l447_31
    jmp .l447_19
.l447_20:
    movb $74, 44(%rbx)
    movb 2(%rax), %dl
    addq $2, %rax
    movb $1, %cl
    jmp .l447_32
.l447_21:
    incq %rax
    xorl %ecx, %ecx
.l447_32:
    movsbl %dl, %edx
    leal -58(%rdx), %esi
    cmpl $-10, %esi
    jae .l447_33
    movw $-1, 50(%rbx)
    jmp .l447_19
.l447_33:
    xorl %edi, %edi
.l447_34:
    leal (%rdi,%rdi,4), %esi
    leal (%rdx,%rsi,2), %edi
    addl $-48, %edi
    movsbl 1(%rax), %edx
    incq %rax
    leal -48(%rdx), %esi
    cmpl $9, %esi
    ja .l447_35
    cmpl $366, %edi
    jl .l447_34
.l447_35:
    movq %rax, (%rsp)
    cmpl $366, %edi
    movl $65535, %esi
    cmovll %edi, %esi
    movw %si, 50(%rbx)
    testw %si, %si
    sete %dl
    testb %dl, %cl
    jne .l447_19
.l447_31:
    testw %si, %si
    js .l447_19
    cmpb $47, (%rax)
    jne .l447_36
    incq %rax
    movq %rsp, %rdi
    movq %rax, (%rdi)
    callq __lasm_zone_time
    movl %eax, 52(%rbx)
    cmpl $1073741824, %eax
    je .l447_19
    movq (%rsp), %rax
.l447_36:
    movq %rax, 8(%rsp)
    leaq 1(%rax), %rcx
    movq %rcx, (%rsp)
    cmpb $44, (%rax)
    jne .l447_19
    movb $0, 56(%rbx)
    movl $7200, 64(%rbx)
    movzbl (%rcx), %edx
    cmpl $74, %edx
    je .l447_37
    cmpl $77, %edx
    jne .l447_38
    leaq 2(%rax), %rcx
    movq %rcx, (%rsp)
    movb $77, 56(%rbx)
    movsbl 2(%rax), %edx
    leal -58(%rdx), %esi
    movw $-1, %ax
    cmpl $-10, %esi
    jb .l447_39
    xorl %esi, %esi
.l447_40:
    leal (%rsi,%rsi,4), %eax
    leal (%rdx,%rax,2), %esi
    addl $-48, %esi
    movsbl 1(%rcx), %edx
    incq %rcx
    leal -48(%rdx), %eax
    cmpl $9, %eax
    ja .l447_41
    cmpl $13, %esi
    jl .l447_40
.l447_41:
    cmpl $13, %esi
    movl $65535, %eax
    cmovll %esi, %eax
.l447_39:
    movw %ax, 58(%rbx)
    leaq 1(%rcx), %rsi
    movq %rsi, (%rsp)
    cmpb $46, (%rcx)
    jne .l447_19
    movsbl (%rsi), %ecx
    leal -58(%rcx), %edi
    movw $-1, %dx
    cmpl $-10, %edi
    jb .l447_42
    xorl %edi, %edi
.l447_43:
    leal (%rdi,%rdi,4), %edx
    leal (%rcx,%rdx,2), %edi
    addl $-48, %edi
    movsbl 1(%rsi), %ecx
    incq %rsi
    leal -48(%rcx), %edx
    cmpl $9, %edx
    ja .l447_44
    cmpl $6, %edi
    jl .l447_43
.l447_44:
    cmpl $6, %edi
    movl $65535, %edx
    cmovll %edi, %edx
.l447_42:
    movw %dx, 60(%rbx)
    leaq 1(%rsi), %rcx
    movq %rcx, (%rsp)
    cmpb $46, (%rsi)
    jne .l447_19
    movsbl (%rcx), %edi
    leal -58(%rdi), %r8d
    movw $-1, %si
    cmpl $-10, %r8d
    jb .l447_45
    xorl %r8d, %r8d
.l447_46:
    leal (%r8,%r8,4), %esi
    leal (%rdi,%rsi,2), %r8d
    addl $-48, %r8d
    movsbl 1(%rcx), %edi
    incq %rcx
    leal -48(%rdi), %esi
    cmpl $9, %esi
    ja .l447_47
    cmpl $7, %r8d
    jl .l447_46
.l447_47:
    movq %rcx, (%rsp)
    cmpl $7, %r8d
    movl $65535, %esi
    cmovll %r8d, %esi
.l447_45:
    movw %si, 62(%rbx)
    testw %ax, %ax
    jle .l447_19
    testw %dx, %dx
    jg .l447_48
    jmp .l447_19
.l447_37:
    leaq 2(%rax), %rcx
    movq %rcx, (%rsp)
    movb $74, 56(%rbx)
    movb 2(%rax), %dl
    movb $1, %al
    jmp .l447_49
.l447_38:
    xorl %eax, %eax
.l447_49:
    movsbl %dl, %edx
    leal -58(%rdx), %esi
    cmpl $-10, %esi
    jae .l447_50
    movw $-1, 62(%rbx)
    jmp .l447_19
.l447_50:
    xorl %edi, %edi
.l447_51:
    leal (%rdi,%rdi,4), %esi
    leal (%rdx,%rsi,2), %edi
    addl $-48, %edi
    movsbl 1(%rcx), %edx
    incq %rcx
    leal -48(%rdx), %esi
    cmpl $9, %esi
    ja .l447_52
    cmpl $366, %edi
    jl .l447_51
.l447_52:
    movq %rcx, (%rsp)
    cmpl $366, %edi
    movl $65535, %esi
    cmovll %edi, %esi
    movw %si, 62(%rbx)
    testw %si, %si
    sete %dl
    testb %dl, %al
    jne .l447_19
.l447_48:
    testw %si, %si
    js .l447_19
    cmpb $47, (%rcx)
    jne .l447_9
    incq %rcx
    movq %rsp, %rdi
    movq %rcx, (%rdi)
    callq __lasm_zone_time
    movl %eax, 64(%rbx)
    cmpl $1073741824, %eax
    jne .l447_9
.l447_19:
    movl $7200, %eax
    movl %eax, 52(%rbx)
    movabsq $8590131277, %rcx
    movq %rcx, 44(%rbx)
    movabsq $4295688269, %rcx
    movq %rcx, 56(%rbx)
    movl %eax, 64(%rbx)
.l447_9:
    addq $16, %rsp
    popq %rbx
    retq
    .section .rodata
.l447_1:
    .asciz "UTC0"
    .balign 4

__lasm_whole_file:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %rsi
    movl __lasm_errno(%rip), %r14d
    xorl %r12d, %r12d
    movl $-100, %edi
    xorl %edx, %edx
    xorl %ecx, %ecx
    callq __lasm_openat
    movl %r14d, __lasm_errno(%rip)
    testl %eax, %eax
    js .l448_0
    movl %eax, %ebp
    movl $4096, %edi
    callq malloc
    movl %ebp, %r14d
    testq %rax, %rax
    je .l448_1
    movq %rax, %r13
    xorl %ebp, %ebp
    movl $4096, %r15d
    movl $4096, %edx
    xorl %eax, %eax
    movq %r14, %rdi
    movq %r13, %rsi
    syscall
    testq %rax, %rax
    jle .l448_2
    xorl %ebp, %ebp
.l448_3:
    movq %rbp, %rcx
    movq %rax, %rbp
    addq %rcx, %rbp
    cmpq %r15, %rbp
    jne .l448_4
    addq %r15, %r15
    movq %r13, %rdi
    movq %r15, %rsi
    callq realloc
    movq %rax, %r12
    testq %rax, %rax
    jne .l448_5
    jmp .l448_6
.l448_4:
    movq %r13, %r12
.l448_5:
    leaq (%r12,%rbp), %rsi
    movq %r15, %rdx
    subq %rbp, %rdx
    xorl %eax, %eax
    movq %r14, %rdi
    syscall
    movq %r12, %r13
    testq %rax, %rax
    jg .l448_3
    jmp .l448_7
.l448_1:
    xorl %ebp, %ebp
    jmp .l448_8
.l448_2:
    movq %r13, %r12
    jmp .l448_7
.l448_6:
    movq %r13, %rdi
    callq free
.l448_8:
    xorl %r12d, %r12d
.l448_7:
    movl $3, %eax
    movq %r14, %rdi
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    movq %rbp, (%rbx)
.l448_0:
    movq %r12, %rax
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

__lasm_zone_parse:
    movl $4, 48(%rdx)
    xorl %eax, %eax
    cmpq $44, %rsi
    jl .l449_0
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movq %rdx, %rbx
    movq %rdi, %r14
    leaq (%rdi,%rsi), %r13
    movb $1, %al
    movl $4, %r8d
    movq %rdi, %r15
.l449_1:
    movl (%r15), %ecx
    bswapl %ecx
    cmpl $1415211366, %ecx
    jne .l449_2
    xorl %ecx, %ecx
.l449_3:
    movl 20(%r15,%rcx,4), %edx
    bswapl %edx
    movl %edx, (%rsp,%rcx,4)
    cmpq %rsi, %rdx
    jg .l449_2
    incq %rcx
    cmpq $6, %rcx
    jne .l449_3
    movb 4(%r15), %cl
    movl 12(%rsp), %r9d
    movl %r9d, 40(%rbx)
    movl 16(%rsp), %edi
    movl %edi, 44(%rbx)
    leaq 44(%r15), %rdx
    movq %rdx, 8(%rbx)
    movl %r9d, %edx
    imull %r8d, %edx
    leaq (%r15,%rdx), %r10
    addq $44, %r10
    movq %r10, 16(%rbx)
    leaq (%r10,%r9), %rdx
    movq %rdx, 24(%rbx)
    leal (%rdi,%rdi), %r11d
    leal (%r11,%r11,2), %r11d
    addq %rdx, %r11
    movq %r11, 32(%rbx)
    movl 20(%rsp), %r12d
    testq %r12, %r12
    je .l449_2
    addl $4, %r8d
    imull 8(%rsp), %r8d
    addq %r12, %r8
    movl (%rsp), %r15d
    movl 4(%rsp), %ebp
    addq %r8, %rbp
    addq %rbp, %r15
    addq %r11, %r15
    cmpq %r13, %r15
    ja .l449_2
    testl %edi, %edi
    je .l449_2
    leal -1(%r12), %r8d
    cmpb $0, (%r11,%r8)
    jne .l449_2
    testl %r9d, %r9d
    jle .l449_4
    xorl %r8d, %r8d
.l449_5:
    movzbl (%r10,%r8), %r11d
    cmpl %r11d, %edi
    jbe .l449_2
    incq %r8
    cmpq %r8, %r9
    jne .l449_5
.l449_4:
    testl %edi, %edi
    jle .l449_6
    addq %rdi, %rdi
    leaq (%rdi,%rdi,2), %rdi
    xorl %r8d, %r8d
.l449_7:
    movzbl 5(%rdx,%r8), %r9d
    cmpl %r9d, %r12d
    jbe .l449_2
    addq $6, %r8
    cmpq %r8, %rdi
    jne .l449_7
.l449_6:
    testb %cl, %cl
    setne %cl
    testb %cl, %al
    je .l449_8
    movl $8, 48(%rbx)
    movq %r13, %rcx
    subq %r15, %rcx
    movl $8, %r8d
    xorl %eax, %eax
    cmpq $44, %rcx
    jge .l449_1
    jmp .l449_9
.l449_8:
    movq %r12, %rdi
    callq malloc
    testq %rax, %rax
    je .l449_2
    movq 32(%rbx), %rsi
    movq %rax, %rdi
    movq %r12, %rdx
    callq memcpy
    movq %rax, 32(%rbx)
    movl $0, 60(%rbx)
    movq %r13, %rax
    subq %r15, %rax
    cmpq $3, %rax
    jl .l449_10
    cmpl $8, 48(%rbx)
    jne .l449_10
    cmpb $10, (%r15)
    jne .l449_10
    cmpb $10, 1(%r15)
    je .l449_10
    cmpb $10, -1(%r13)
    jne .l449_10
    incq %r15
    movq %r15, %rax
.l449_11:
    cmpb $10, (%rax)
    leaq 1(%rax), %rax
    jne .l449_11
    movb $0, -1(%rax)
    movl $1, 60(%rbx)
    movl $__lasm_zone, %esi
    movq %r15, %rdi
    callq __lasm_zone_read
.l449_10:
    movq %r14, (%rbx)
    movl $1, %eax
    jmp .l449_9
.l449_2:
    xorl %eax, %eax
.l449_9:
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
.l449_0:
    retq

tzset:
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $528, %rsp
    movl $.l450_0, %edi
    callq getenv
    testq %rax, %rax
    movl $110, %ecx
    movl $121, %edx
    cmovel %ecx, %edx
    movl $.l450_1, %ecx
    cmovneq %rax, %rcx
    movl $1, %esi
.l450_2:
    movb -1(%rcx,%rsi), %dil
    cmpb %dil, __lasm_zone_text(%rsi)
    jne .l450_3
    testb %dil, %dil
    je .l450_3
    incq %rsi
    cmpq $255, %rsi
    jne .l450_2
    movl $255, %esi
.l450_3:
    cmpb %dl, __lasm_zone_text(%rip)
    jne .l450_4
    movl %esi, %esi
    movb __lasm_zone_text(%rsi), %dil
    cmpb -1(%rcx,%rsi), %dil
    je .l450_5
.l450_4:
    movb %dl, __lasm_zone_text(%rip)
    movl $1, %edx
.l450_6:
    movb -1(%rcx,%rdx), %sil
    testb %sil, %sil
    je .l450_7
    movb %sil, __lasm_zone_text(%rdx)
    incq %rdx
    cmpq $255, %rdx
    jne .l450_6
    movl $255, %edx
.l450_7:
    movl %edx, %edx
    movb $0, __lasm_zone_text(%rdx)
    xorl %ebx, %ebx
    cmpb $58, (%rcx)
    sete %bl
    addq %rcx, %rbx
    xorl %r15d, %r15d
    testq %rax, %rax
    je .l450_8
    cmpb $0, (%rbx)
    movq %rbx, %r14
    jne .l450_9
    jmp .l450_10
.l450_8:
    xorl %r14d, %r14d
.l450_9:
    movq __lasm_zone_file(%rip), %rdi
    callq free
    movq $0, __lasm_zone_file(%rip)
    testq %r14, %r14
    je .l450_11
    cmpb $47, (%r14)
    je .l450_12
    movl $.l450_13, %edi
    callq getenv
    testq %rax, %rax
    je .l450_14
    movb (%rax), %cl
    testb %cl, %cl
    jne .l450_15
.l450_14:
    movl $.l450_16, %eax
    movb $47, %cl
.l450_15:
    xorl %edx, %edx
.l450_17:
    movb %cl, 16(%rsp,%rdx)
    leaq 1(%rdx), %rsi
    cmpq $253, %rdx
    ja .l450_18
    movb 1(%rax,%rdx), %cl
    movq %rsi, %rdx
    testb %cl, %cl
    jne .l450_17
.l450_18:
    leal 1(%rsi), %r15d
    movb $47, 16(%rsp,%rsi)
    jmp .l450_12
.l450_11:
    movl $.l450_19, %r14d
.l450_12:
    movb (%r14), %al
    testb %al, %al
    je .l450_20
    movl %r15d, %ecx
    incq %r14
.l450_21:
    movb %al, 16(%rsp,%rcx)
    leaq 1(%rcx), %r15
    movb (%r14), %al
    testb %al, %al
    je .l450_20
    incq %r14
    cmpq $510, %rcx
    movq %r15, %rcx
    jb .l450_21
.l450_20:
    movl %r15d, %eax
    movb $0, 16(%rsp,%rax)
    leaq 16(%rsp), %rdi
    leaq 8(%rsp), %rsi
    callq __lasm_whole_file
    testq %rax, %rax
    je .l450_10
    movq %rax, %r14
    movq 8(%rsp), %rsi
    movl $__lasm_zone_file, %edx
    movq %rax, %rdi
    callq __lasm_zone_parse
    testl %eax, %eax
    je .l450_22
    movslq __lasm_zone_file+40(%rip), %rsi
    xorl %eax, %eax
    movq __lasm_zone_file+24(%rip), %rcx
    testq %rsi, %rsi
    je .l450_23
    movq __lasm_zone_file+16(%rip), %r8
    decq %rsi
    xorl %edx, %edx
    xorl %edi, %edi
.l450_24:
    testq %rdi, %rdi
    je .l450_25
    testq %rdx, %rdx
    jne .l450_26
.l450_25:
    testq %rdx, %rdx
    movzbl (%r8,%rsi), %r9d
    leaq (%r9,%r9,2), %r9
    leaq (%rcx,%r9,2), %r9
    movq %rdx, %r10
    cmoveq %r9, %r10
    cmpb $0, 4(%r9)
    cmovneq %rdi, %r9
    cmovneq %r10, %rdx
    testq %rdi, %rdi
    cmoveq %r9, %rdi
    movq %rsi, %r9
    decq %r9
    testl %esi, %esi
    movq %r9, %rsi
    jne .l450_24
    jmp .l450_26
.l450_22:
    movq %r14, %rdi
    callq free
.l450_10:
    movl $__lasm_zone, %esi
    movq %rbx, %rdi
    callq __lasm_zone_read
    movq $__lasm_zone, tzname(%rip)
    movq $__lasm_zone+16, tzname+8(%rip)
    movslq __lasm_zone+32(%rip), %rax
    movq %rax, %rcx
    negq %rcx
    movq %rcx, timezone(%rip)
    xorl %ecx, %ecx
    cmpl __lasm_zone+36(%rip), %eax
    setne %cl
    movl %ecx, daylight(%rip)
    jmp .l450_5
.l450_23:
    xorl %edi, %edi
    xorl %edx, %edx
.l450_26:
    movq %rdi, %rsi
    orq %rdx, %rsi
    cmovneq %rdi, %rcx
    testq %rcx, %rcx
    je .l450_27
    movl (%rcx), %eax
    bswapl %eax
.l450_27:
    movl %eax, __lasm_zone_file+52(%rip)
    testq %rdx, %rdx
    je .l450_28
    movl (%rdx), %edi
    bswapl %edi
    xorl %esi, %esi
    cmpl %eax, %edi
    setne %sil
    jmp .l450_29
.l450_28:
    xorl %esi, %esi
.l450_29:
    testq %rcx, %rcx
    movl %esi, __lasm_zone_file+56(%rip)
    movq %rcx, %rdi
    cmoveq %rdx, %rdi
    movq __lasm_zone_file+32(%rip), %r8
    movzbl 5(%rdi), %edi
    addq %r8, %rdi
    testq %rdx, %rdx
    cmoveq %rcx, %rdx
    movq %rdi, tzname(%rip)
    movzbl 5(%rdx), %ecx
    addq %r8, %rcx
    movq %rcx, tzname+8(%rip)
    negl %eax
    cltq
    movq %rax, timezone(%rip)
    movl %esi, daylight(%rip)
.l450_5:
    addq $528, %rsp
    popq %rbx
    popq %r14
    popq %r15
    retq
    .section .rodata
.l450_0:
    .asciz "TZ"
.l450_1:
    .zero 1
.l450_13:
    .asciz "TZDIR"
.l450_16:
    .asciz "/usr/share/zoneinfo"
.l450_19:
    .asciz "/etc/localtime"
    .balign 4

__lasm_zone_kind:
    pushq %rbx
    movl __lasm_zone_file+40(%rip), %ecx
    testl %ecx, %ecx
    jle .l451_0
    movq __lasm_zone_file+8(%rip), %rax
    movslq __lasm_zone_file+48(%rip), %rsi
    xorl %edx, %edx
    movl %ecx, %r8d
.l451_1:
    leal (%r8,%rdx), %r10d
    movl %r10d, %r9d
    shrl $31, %r9d
    addl %r10d, %r9d
    sarl %r9d
    movslq %r9d, %r10
    imulq %rsi, %r10
    movzbl (%rax,%r10), %r11d
    shll $24, %r11d
    movzbl 1(%rax,%r10), %ebx
    shll $16, %ebx
    movslq %r11d, %r11
    orq %rbx, %r11
    movzbl 2(%rax,%r10), %ebx
    shll $8, %ebx
    orq %r11, %rbx
    movzbl 3(%rax,%r10), %r11d
    orq %rbx, %r11
    cmpl $4, %esi
    je .l451_2
    shlq $32, %r11
    movl 4(%rax,%r10), %r10d
    bswapl %r10d
    orq %r10, %r11
.l451_2:
    cmpq %rdi, %r11
    jg .l451_3
    incl %r9d
    movl %r9d, %edx
    jmp .l451_4
.l451_3:
    movl %r9d, %r8d
.l451_4:
    cmpl %r8d, %edx
    jl .l451_1
    testl %edx, %edx
    je .l451_0
    cmpl %ecx, %edx
    jne .l451_5
    cmpl $0, __lasm_zone_file+60(%rip)
    je .l451_5
    xorl %eax, %eax
    jmp .l451_6
.l451_0:
    movl __lasm_zone_file+44(%rip), %esi
    movq __lasm_zone_file+24(%rip), %rax
    testl %esi, %esi
    jle .l451_7
    movq %rsi, %rdx
    movq %rax, %rcx
.l451_8:
    cmpb $0, 4(%rcx)
    je .l451_9
    addq $6, %rcx
    decq %rdx
    jne .l451_8
    xorl %ecx, %ecx
.l451_9:
    testl %esi, %esi
    jle .l451_10
    movq %rax, %rdx
.l451_11:
    cmpb $1, 4(%rdx)
    je .l451_12
    addq $6, %rdx
    decq %rsi
    jne .l451_11
    jmp .l451_10
.l451_7:
    xorl %ecx, %ecx
.l451_10:
    xorl %edx, %edx
.l451_12:
    testq %rcx, %rcx
    cmovneq %rcx, %rax
    testq %rax, %rax
    movq %rax, %rsi
    cmoveq %rdx, %rsi
    movq __lasm_zone_file+32(%rip), %rcx
    movzbl 5(%rsi), %esi
    addq %rcx, %rsi
    movq %rsi, tzname(%rip)
    testq %rdx, %rdx
    cmoveq %rax, %rdx
    jmp .l451_13
.l451_5:
    movq __lasm_zone_file+24(%rip), %rdi
    movq __lasm_zone_file+16(%rip), %r8
    movslq %edx, %r9
    movzbl -1(%r8,%r9), %eax
    leaq (%rax,%rax,2), %rax
    leaq (%rdi,%rax,2), %rax
    movb 4(%rax), %sil
    cmpl %ecx, %edx
    jge .l451_14
    incq %r9
.l451_15:
    movzbl -1(%r8,%r9), %edx
    leaq (%rdx,%rdx,2), %rdx
    cmpb %sil, 4(%rdi,%rdx,2)
    je .l451_16
    leaq (%rdi,%rdx,2), %rdx
    jmp .l451_17
.l451_16:
    xorl %edx, %edx
.l451_17:
    cmpq %rcx, %r9
    jge .l451_18
    incq %r9
    testq %rdx, %rdx
    je .l451_15
    jmp .l451_18
.l451_14:
    xorl %edx, %edx
.l451_18:
    testb %sil, %sil
    movq %rdx, %rsi
    cmoveq %rax, %rsi
    cmovneq %rax, %rdx
    testq %rsi, %rsi
    movq %rsi, %rdi
    cmoveq %rdx, %rdi
    movq __lasm_zone_file+32(%rip), %rcx
    movzbl 5(%rdi), %edi
    addq %rcx, %rdi
    movq %rdi, tzname(%rip)
    testq %rdx, %rdx
    cmoveq %rsi, %rdx
.l451_13:
    movzbl 5(%rdx), %edx
    addq %rcx, %rdx
    movq %rdx, tzname+8(%rip)
    movslq __lasm_zone_file+52(%rip), %rcx
    negq %rcx
    movq %rcx, timezone(%rip)
    movl __lasm_zone_file+56(%rip), %ecx
    movl %ecx, daylight(%rip)
.l451_6:
    popq %rbx
    retq

__lasm_local:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %r14
    cmpq $0, __lasm_zone_file(%rip)
    je .l452_0
    movq %r14, %rdi
    callq __lasm_zone_kind
    testq %rax, %rax
    je .l452_0
    movq %rax, %r15
    movzbl (%rax), %eax
    shll $24, %eax
    movzbl 1(%r15), %ecx
    shll $16, %ecx
    cltq
    orq %rcx, %rax
    movzbl 2(%r15), %ecx
    shll $8, %ecx
    orq %rax, %rcx
    movzbl 3(%r15), %r13d
    orq %rcx, %r13
    addq %r13, %r14
    movq %r14, %rdi
    movq %rbx, %rsi
    callq __lasm_split
    testq %rax, %rax
    je .l452_1
    movzbl 4(%r15), %eax
    movl %eax, 32(%rbx)
    movq %r13, __lasm_offset(%rip)
    movzbl 5(%r15), %eax
    addq __lasm_zone_file+32(%rip), %rax
    jmp .l452_2
.l452_0:
    movq %r14, %rdi
    movq %rbx, %rsi
    callq __lasm_split
    xorl %r15d, %r15d
    testq %rax, %rax
    je .l452_1
    cmpl $0, __lasm_zone+40(%rip)
    je .l452_3
    movabsq $1567663063040, %rdi
    movl $4294966896, %esi
    movl 20(%rbx), %ecx
    cmpl $71, %ecx
    movl $70, %eax
    cmovgel %ecx, %eax
    imulq $1374389535, %rax, %rdx
    movabsq $2609965726965, %rcx
    addq %rdx, %rcx
    shrq $39, %rcx
    imulq $146097, %rcx, %r9
    imulq %rsi, %rcx
    leaq (%rax,%rcx), %r8
    addq $1899, %r8
    movq %r8, %rcx
    imulq %rdi, %rcx
    sarq $32, %rcx
    leal 3(%r8), %r10d
    testl %r8d, %r8d
    cmovnsl %r8d, %r10d
    sarl $2, %r10d
    movslq %r10d, %r10
    movslq %r8d, %r8
    imulq $-1374389535, %r8, %r8
    movq %r8, %r11
    shrq $63, %r11
    sarq $37, %r8
    addl %r11d, %r8d
    movslq %r8d, %r8
    addq %r9, %rcx
    addq %r10, %rcx
    movabsq $2611340116500, %r9
    addq %rdx, %r9
    shrq $39, %r9
    imull $400, %r9d, %edx
    negl %edx
    leal (%rax,%rdx), %r10d
    addl $1900, %r10d
    xorl %r11d, %r11d
    testb $3, %r10b
    jne .l452_4
    imull $23593, %r10d, %edx
    rorw $2, %dx
    movzwl %dx, %edx
    cmpl $656, %edx
    setae %dl
    testb $12, %r10b
    sete %r9b
    orb %dl, %r9b
    movzbl %r9b, %r11d
.l452_4:
    leaq 1900(%rax), %r9
    addq %rcx, %r8
    addq $-719162, %r8
    movzbl __lasm_zone+44(%rip), %eax
    cmpl $77, %eax
    je .l452_5
    cmpl $74, %eax
    jne .l452_6
    movswq __lasm_zone+50(%rip), %rax
    cmpq $60, %rax
    setge %cl
    testl %r11d, %r11d
    setne %dl
    andb %cl, %dl
    movzbl %dl, %ecx
    addq %r8, %rax
    addq %rcx, %rax
    decq %rax
    jmp .l452_7
.l452_5:
    movswl __lasm_zone+46(%rip), %eax
    leal -3(%rax), %edx
    leal 9(%rax), %ecx
    xorl %r15d, %r15d
    cmpl $3, %eax
    cmovgel %edx, %ecx
    setl %r15b
    movq %r9, %r12
    subq %r15, %r12
    movl %r12d, %edx
    imulq $1374389535, %rdx, %r13
    shrq $39, %r13
    imulq $146097, %r13, %rdx
    imulq %rsi, %r13
    addq %r12, %r13
    movq %r13, %r15
    imulq %rdi, %r15
    sarq $32, %r15
    leal 3(%r13), %ebp
    testl %r13d, %r13d
    cmovnsl %r13d, %ebp
    sarl $2, %ebp
    movslq %ebp, %r12
    movslq %r13d, %r13
    imulq $-1374389535, %r13, %r13
    movq %r13, %rbp
    shrq $63, %rbp
    sarq $37, %r13
    addl %ebp, %r13d
    imull $153, %ecx, %ecx
    addl $2, %ecx
    movslq %ecx, %rcx
    imulq $1717986919, %rcx, %rcx
    movq %rcx, %rbp
    shrq $63, %rbp
    sarq $33, %rcx
    addl %ebp, %ecx
    movslq %ecx, %rcx
    addq %rdx, %rcx
    addq %r15, %rcx
    addq %r12, %rcx
    movslq %r13d, %rdx
    leaq (%rdx,%rcx), %r15
    addq $-719468, %r15
    cmpl $2, %eax
    jne .l452_8
    orl $28, %r11d
    jmp .l452_9
.l452_6:
    movswq __lasm_zone+50(%rip), %rax
    addq %r8, %rax
    jmp .l452_7
.l452_8:
    cmpw $8, %ax
    setge %cl
    xorb %cl, %al
    movzbl %al, %r11d
    andl $1, %r11d
    orl $30, %r11d
.l452_9:
    leaq 4(%r15), %rcx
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
    addl $7, %eax
    addl %edx, %ecx
    movswl __lasm_zone+50(%rip), %edx
    cmovnsl %ecx, %eax
    subl %eax, %edx
    movl %edx, %eax
    addl $7, %eax
    cltq
    imulq $-1840700269, %rax, %rax
    shrq $32, %rax
    addl %edx, %eax
    addl $7, %eax
    movl %eax, %ecx
    shrl $31, %ecx
    sarl $2, %eax
    addl %ecx, %eax
    leal (,%rax,8), %ecx
    subl %ecx, %eax
    addl %edx, %eax
    addl $7, %eax
    movswl __lasm_zone+48(%rip), %ecx
    leal (,%rcx,8), %edx
    subl %ecx, %edx
    leal (%rdx,%rax), %ecx
    addl $-7, %ecx
    cmpl %r11d, %ecx
    leal -14(%rdx,%rax), %eax
    cmovll %ecx, %eax
    cltq
    addq %r15, %rax
.l452_7:
    imulq $86400, %rax, %rax
    movslq __lasm_zone+52(%rip), %r11
    addq %rax, %r11
    movslq __lasm_zone+32(%rip), %rax
    xorl %ebp, %ebp
    testb $3, %r10b
    jne .l452_10
    imull $23593, %r10d, %ecx
    rorw $2, %cx
    movzwl %cx, %ecx
    cmpl $656, %ecx
    setae %cl
    testb $12, %r10b
    sete %dl
    orb %cl, %dl
    movzbl %dl, %ebp
.l452_10:
    subq %rax, %r11
    movzbl __lasm_zone+56(%rip), %eax
    cmpl $77, %eax
    je .l452_11
    cmpl $74, %eax
    jne .l452_12
    movswq __lasm_zone+62(%rip), %rax
    cmpq $60, %rax
    setge %cl
    testl %ebp, %ebp
    setne %dl
    andb %cl, %dl
    movzbl %dl, %ecx
    addq %rax, %r8
    addq %rcx, %r8
    decq %r8
    jmp .l452_13
.l452_11:
    movswl __lasm_zone+58(%rip), %eax
    leal -3(%rax), %edx
    leal 9(%rax), %ecx
    xorl %r8d, %r8d
    cmpl $3, %eax
    setl %r8b
    cmovgel %edx, %ecx
    subq %r8, %r9
    movl %r9d, %edx
    imulq $1374389535, %rdx, %rdx
    shrq $39, %rdx
    imulq %rdx, %rsi
    addq %r9, %rsi
    imulq $146097, %rdx, %r8
    movq %rsi, %rdx
    imulq %rdi, %rdx
    sarq $32, %rdx
    leal 3(%rsi), %edi
    testl %esi, %esi
    cmovnsl %esi, %edi
    sarl $2, %edi
    movslq %edi, %rdi
    movslq %esi, %rsi
    imulq $-1374389535, %rsi, %rsi
    movq %rsi, %r9
    shrq $63, %r9
    sarq $37, %rsi
    addl %r9d, %esi
    imull $153, %ecx, %ecx
    addl $2, %ecx
    movslq %ecx, %rcx
    imulq $1717986919, %rcx, %rcx
    movq %rcx, %r9
    shrq $63, %r9
    sarq $33, %rcx
    addl %r9d, %ecx
    movslq %ecx, %rcx
    addq %r8, %rcx
    addq %rdx, %rcx
    addq %rdi, %rcx
    movslq %esi, %rdx
    leaq (%rdx,%rcx), %rsi
    addq $-719468, %rsi
    cmpl $2, %eax
    jne .l452_14
    orl $28, %ebp
    jmp .l452_15
.l452_12:
    movswq __lasm_zone+62(%rip), %rax
    addq %rax, %r8
    jmp .l452_13
.l452_14:
    cmpw $8, %ax
    setge %cl
    xorb %cl, %al
    movzbl %al, %ebp
    andl $1, %ebp
    orl $30, %ebp
.l452_15:
    leaq 4(%rsi), %rcx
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
    addl $7, %eax
    addl %edx, %ecx
    movswl __lasm_zone+62(%rip), %edx
    cmovnsl %ecx, %eax
    subl %eax, %edx
    movl %edx, %eax
    addl $7, %eax
    cltq
    imulq $-1840700269, %rax, %rax
    shrq $32, %rax
    addl %edx, %eax
    addl $7, %eax
    movl %eax, %ecx
    shrl $31, %ecx
    sarl $2, %eax
    addl %ecx, %eax
    leal (,%rax,8), %ecx
    subl %ecx, %eax
    addl %edx, %eax
    addl $7, %eax
    movswl __lasm_zone+60(%rip), %ecx
    leal (,%rcx,8), %edx
    subl %ecx, %edx
    leal (%rdx,%rax), %ecx
    addl $-7, %ecx
    cmpl %ebp, %ecx
    leal -14(%rdx,%rax), %eax
    cmovll %ecx, %eax
    movslq %eax, %r8
    addq %rsi, %r8
.l452_13:
    imulq $86400, %r8, %rcx
    movslq __lasm_zone+64(%rip), %rax
    addq %rcx, %rax
    movslq __lasm_zone+36(%rip), %rcx
    subq %rcx, %rax
    cmpq %rax, %r11
    jle .l452_16
    cmpq %r14, %rax
    setg %cl
    cmpq %r14, %r11
    setle %al
    orb %cl, %al
    jmp .l452_17
.l452_16:
    cmpq %r14, %r11
    setle %cl
    cmpq %r14, %rax
    setg %al
    andb %cl, %al
.l452_17:
    movzbl %al, %r15d
.l452_3:
    movl %r15d, %r12d
    movslq __lasm_zone+32(,%r12,4), %rdi
    addq %r14, %rdi
    movq %rbx, %rsi
    callq __lasm_split
    testq %rax, %rax
    je .l452_1
    cmpq $0, __lasm_zone_file(%rip)
    je .l452_18
    movq $__lasm_zone, tzname(%rip)
    movq $__lasm_zone+16, tzname+8(%rip)
    movslq __lasm_zone+32(%rip), %rax
    movq %rax, %rcx
    negq %rcx
    movq %rcx, timezone(%rip)
    xorl %ecx, %ecx
    cmpl __lasm_zone+36(%rip), %eax
    setne %cl
    movl %ecx, daylight(%rip)
.l452_18:
    movl %r15d, 32(%rbx)
    movslq __lasm_zone+32(,%r12,4), %r13
    movq %r13, __lasm_offset(%rip)
    shll $4, %r12d
    leaq __lasm_zone(%r12), %rax
.l452_2:
    movq %r13, 40(%rbx)
    movq %rax, 48(%rbx)
    jmp .l452_19
.l452_1:
    xorl %ebx, %ebx
.l452_19:
    movq %rbx, %rax
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

gmtime_r:
    movq $0, 40(%rsi)
    movq $.l453_0, 48(%rsi)
    movq (%rdi), %rdi
    jmp __lasm_split
    .section .rodata
.l453_0:
    .asciz "GMT"
    .balign 4

localtime_r:
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %r14
    callq tzset
    movq (%r14), %rdi
    movq %rbx, %rsi
    addq $8, %rsp
    popq %rbx
    popq %r14
    jmp __lasm_local

gmtime:
    movq $0, __lasm_date+40(%rip)
    movq $.l455_0, __lasm_date+48(%rip)
    movq (%rdi), %rdi
    movl $__lasm_date, %esi
    jmp __lasm_split
    .section .rodata
.l455_0:
    .asciz "GMT"
    .balign 4

localtime:
    pushq %rbx
    movq %rdi, %rbx
    callq tzset
    movq (%rbx), %rdi
    movl $__lasm_date, %esi
    popq %rbx
    jmp __lasm_local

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

__lasm_join_local:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $152, %rsp
    movq %rdi, %r14
    callq tzset
    movq 48(%r14), %rax
    leaq 96(%rsp), %rdi
    movq %rax, 48(%rdi)
    movups (%r14), %xmm0
    movups 16(%r14), %xmm1
    movups 32(%r14), %xmm2
    movaps %xmm2, 32(%rdi)
    movaps %xmm1, 16(%rdi)
    movaps %xmm0, (%rdi)
    movl (%r14), %ebp
    movl 32(%r14), %eax
    movl %eax, 4(%rsp)
    cmpl $59, %ebp
    movl $59, %eax
    cmovll %ebp, %eax
    xorl %ebx, %ebx
    testl %eax, %eax
    cmovgl %eax, %ebx
    movl %ebx, (%rdi)
    callq __lasm_join
    movq $-1, %r12
    cmpq $-1, %rax
    jne .l458_0
    cmpl $59, 96(%rsp)
    jne .l458_1
.l458_0:
    movq __lasm_guess(%rip), %r13
    movq %rax, 16(%rsp)
    addq %rax, %r13
    leaq 40(%rsp), %rsi
    movq %r13, %rdi
    callq __lasm_local
    testq %rax, %rax
    je .l458_1
    movq %r14, 32(%rsp)
    subl %ebx, %ebp
    movl %ebp, 28(%rsp)
    movl $0, 8(%rsp)
    movl $-6, %r12d
    movq %r13, %rcx
    movq %r13, %r14
    movq 16(%rsp), %r15
.l458_2:
    movq __lasm_offset(%rip), %rax
    addq %r14, %rax
    cmpq %rax, %r15
    je .l458_3
    movq %r13, %rbx
    cmpq %rcx, %r14
    jne .l458_4
    cmpq %rbx, %r14
    je .l458_4
    movl 72(%rsp), %edx
    cmpl $0, 4(%rsp)
    js .l458_5
    sete %sil
    testl %edx, %edx
    setne %dl
    cmpb %dl, %sil
    jne .l458_4
    jmp .l458_6
.l458_5:
    cmpl %edx, 8(%rsp)
    jle .l458_6
.l458_4:
    incl %r12d
    je .l458_7
    leaq (%r14,%r15), %rbp
    subq %rax, %rbp
    movl 72(%rsp), %eax
    movl %eax, 8(%rsp)
    movq %rbp, %rdi
    leaq 40(%rsp), %rsi
    callq __lasm_local
    movq %r14, %r13
    movq %rbx, %rcx
    movq %rbp, %r14
    testq %rax, %rax
    jne .l458_2
    jmp .l458_8
.l458_3:
    cmpl $0, 4(%rsp)
    js .l458_9
    sete %al
    cmpl $0, 72(%rsp)
    setne %cl
    xorb %al, %cl
    je .l458_10
.l458_9:
    movq %r14, %rcx
.l458_6:
    movq %rcx, %rax
    subq %r15, %rax
    movq %rax, __lasm_guess(%rip)
    movslq 28(%rsp), %r15
    addq %rcx, %r15
    movq %r15, %rdi
    movq 32(%rsp), %rsi
    callq __lasm_local
    xorl %r12d, %r12d
    cmpq $1, %rax
    sbbq %r12, %r12
    orq %r15, %r12
    jmp .l458_1
.l458_7:
    movl $75, __lasm_errno(%rip)
.l458_8:
    movq $-1, %r12
.l458_1:
    movq %r12, %rax
    addq $152, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l458_10:
    leaq -601200(%r14), %rbp
    movl $601200, %eax
    movl $1202400, %ebx
    leaq 40(%rsp), %r12
.l458_11:
    movq %rax, 8(%rsp)
    movq $-3, %r15
    movq %rbp, %r13
.l458_12:
    movq %r13, %rdi
    movq %r12, %rsi
    callq __lasm_local
    testq %rax, %rax
    je .l458_8
    cmpl $0, 4(%rsp)
    sete %al
    cmpl $0, 72(%rsp)
    setne %cl
    xorb %al, %cl
    jne .l458_13
    addq %rbx, %r13
    addq $2, %r15
    js .l458_12
    movq 8(%rsp), %rcx
    leaq 601200(%rcx), %rax
    addq $-601200, %rbp
    addq $1202400, %rbx
    cmpq $268227000, %rcx
    jb .l458_11
    leaq -3600(%r14), %rax
    addq $3600, %r14
    cmpl $0, 4(%rsp)
    cmovneq %rax, %r14
    movq %r14, %rcx
    movq 16(%rsp), %r15
    jmp .l458_6
.l458_13:
    movq __lasm_offset(%rip), %rax
    movq 16(%rsp), %r15
    movq %r15, %rcx
    subq %rax, %rcx
    jmp .l458_6

mktime:
    jmp __lasm_join_local

timegm:
    movq $0, 40(%rdi)
    movq $.l460_0, 48(%rdi)
    jmp __lasm_join
    .section .rodata
.l460_0:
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
    movl %ecx, 28(%rsp)
    movq %rdx, %rbp
    movq %rdi, %r15
    movabsq $1152921504606856448, %rbx
    movq %rdx, 8(%rsp)
.l461_0:
    movzbl (%rsi), %ecx
    cmpl $37, %ecx
    je .l461_1
    testl %ecx, %ecx
    je .l461_2
    movq 16(%r15), %rax
    cmpq 8(%r15), %rax
    jae .l461_3
    movsbl %cl, %ecx
    leal -97(%rcx), %edx
    leal -32(%rcx), %edi
    cmpl $26, %edx
    movzbl %dil, %edx
    cmovael %ecx, %edx
    cmpl $0, 28(%rsp)
    cmovel %ecx, %edx
    movq (%r15), %rcx
    movb %dl, (%rcx,%rax)
    movq 16(%r15), %rax
.l461_3:
    incq %rax
    movq %rax, 16(%r15)
    movq %rsi, %r14
    jmp .l461_4
.l461_1:
    xorl %r10d, %r10d
    movb $1, %dl
    movl 28(%rsp), %ecx
    xorl %r12d, %r12d
    movq %rsi, %r14
.l461_5:
    incq %r14
.l461_6:
    movzbl (%r14), %r9d
    movl %r9d, %eax
    addl $-35, %eax
    cmpl $60, %eax
    ja .l461_7
    btq %rax, %rbx
    jae .l461_8
    incq %r14
    movl %r9d, %r12d
    jmp .l461_6
.l461_8:
    testq %rax, %rax
    je .l461_9
    cmpq $59, %rax
    jne .l461_7
    movl $1, %ecx
    jmp .l461_5
.l461_9:
    movl $1, %r10d
    xorl %edx, %edx
    jmp .l461_5
.l461_7:
    movl %edx, 24(%rsp)
    movl %ecx, 16(%rsp)
    movsbl %r9b, %eax
    leal -48(%rax), %ecx
    xorl %r13d, %r13d
    cmpl $9, %ecx
    ja .l461_10
    xorl %ecx, %ecx
.l461_11:
    cmpl $100000000, %ecx
    leal (%rcx,%rcx,4), %edx
    leal -48(%rax,%rdx,2), %r13d
    cmovgel %ecx, %r13d
    movb 1(%r14), %r9b
    incq %r14
    movsbl %r9b, %eax
    leal -48(%rax), %edx
    movl %r13d, %ecx
    cmpl $10, %edx
    jb .l461_11
.l461_10:
    cmpb $79, %r9b
    je .l461_12
    movzbl %r9b, %eax
    cmpl $69, %eax
    jne .l461_13
.l461_12:
    movb 1(%r14), %r9b
    incq %r14
.l461_13:
    movslq 20(%rbp), %rdi
    leaq 1900(%rdi), %r11
    movzbl %r9b, %r8d
    movl $1, %ebp
    movb $48, %cl
    movl $100, %edx
    movb $1, %al
    cmpl $96, %r8d
    jg .l461_14
    cmpl $76, %r8d
    jle .l461_15
    cmpl $84, %r8d
    jle .l461_16
    cmpl $87, %r8d
    jg .l461_17
    cmpl $85, %r8d
    je .l461_18
    cmpl $86, %r8d
    movq 8(%rsp), %rbp
    je .l461_19
    cmpl $87, %r8d
    jne .l461_20
    movb $48, 7(%rsp)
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
    jmp .l461_21
.l461_14:
    cmpl $108, %r8d
    jle .l461_22
    cmpl $115, %r8d
    jle .l461_23
    cmpl $119, %r8d
    jg .l461_24
    cmpl $116, %r8d
    je .l461_25
    movb $48, 7(%rsp)
    cmpl $117, %r8d
    je .l461_26
    cmpl $119, %r8d
    jne .l461_27
    movq 8(%rsp), %rax
    movslq 24(%rax), %r11
    jmp .l461_28
.l461_15:
    cmpl $67, %r8d
    jg .l461_29
    cmpl $64, %r8d
    jle .l461_30
    cmpl $65, %r8d
    je .l461_31
    cmpl $66, %r8d
    je .l461_32
    cmpl $67, %r8d
    jne .l461_27
    movb $48, 7(%rsp)
    movq %r11, %rax
    movabsq $-6640827866535438581, %rdx
    imulq %rdx
    addq %r11, %rdx
    movq %rdx, %rax
    shrq $63, %rax
    sarq $6, %rdx
    addq %rax, %rdx
    imulq $100, %rdx, %rax
    subq %rax, %r11
    sarq $63, %r11
    addq %rdx, %r11
    jmp .l461_28
.l461_22:
    cmpl $102, %r8d
    jg .l461_33
    cmpl $98, %r8d
    movq 8(%rsp), %rbp
    jle .l461_34
    cmpl $99, %r8d
    je .l461_35
    cmpl $100, %r8d
    je .l461_36
    cmpl $101, %r8d
    jne .l461_20
    movslq 12(%rbp), %r11
    movl $2, %ebp
    jmp .l461_37
.l461_29:
    cmpl $70, %r8d
    jle .l461_38
    cmpl $71, %r8d
    movq 8(%rsp), %rbp
    je .l461_19
    cmpl $72, %r8d
    je .l461_39
    cmpl $73, %r8d
    je .l461_40
    jmp .l461_20
.l461_33:
    cmpl $105, %r8d
    movq 8(%rsp), %rbp
    jle .l461_41
    cmpl $106, %r8d
    je .l461_42
    cmpl $107, %r8d
    je .l461_43
    cmpl $108, %r8d
    jne .l461_20
    movb $32, %cl
.l461_40:
    movb %cl, 7(%rsp)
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
    movslq %eax, %r11
    jmp .l461_44
.l461_16:
    cmpl $81, %r8d
    jle .l461_45
    cmpl $82, %r8d
    movq 8(%rsp), %rbp
    je .l461_46
    cmpl $83, %r8d
    je .l461_47
    cmpl $84, %r8d
    je .l461_48
    jmp .l461_27
.l461_23:
    cmpl $111, %r8d
    jle .l461_49
    cmpl $112, %r8d
    je .l461_50
    cmpl $114, %r8d
    je .l461_51
    cmpl $115, %r8d
    jne .l461_27
    movq 8(%rsp), %rcx
    movq 48(%rcx), %rax
    movq %rax, 80(%rsp)
    movups (%rcx), %xmm0
    movups 16(%rcx), %xmm1
    movups 32(%rcx), %xmm2
    movaps %xmm2, 64(%rsp)
    movaps %xmm1, 48(%rsp)
    movaps %xmm0, 32(%rsp)
    leaq 32(%rsp), %rdi
    callq __lasm_join_local
    movq %rax, %r11
.l461_37:
    movb $32, 7(%rsp)
    jmp .l461_28
.l461_17:
    cmpl $88, %r8d
    je .l461_48
    movb $48, 7(%rsp)
    cmpl $89, %r8d
    je .l461_28
    cmpl $90, %r8d
    jne .l461_27
    movq 8(%rsp), %rbp
    movq 48(%rbp), %rcx
    testq %rcx, %rcx
    je .l461_52
    cmpb $0, (%rcx)
    jne .l461_53
.l461_52:
    cmpl $0, 32(%rbp)
    js .l461_54
    setne %al
    movzbl %al, %eax
    movq tzname(,%rax,8), %rcx
    movl 24(%rsp), %edi
    testb $1, %dil
    movl $0, %eax
    movl 16(%rsp), %esi
    cmovel %eax, %esi
    movl %esi, 16(%rsp)
    movl %edi, %eax
    testq %rcx, %rcx
    jne .l461_55
    movl $2, %ebp
    xorl %r11d, %r11d
    jmp .l461_28
.l461_24:
    cmpl $120, %r8d
    movq 8(%rsp), %rbp
    je .l461_56
    cmpl $121, %r8d
    je .l461_57
    cmpl $122, %r8d
    jne .l461_20
    cmpl $0, 32(%rbp)
    js .l461_4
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
    movb %cl, 32(%rsp)
    movl $4, %edx
.l461_58:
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
    movb %sil, 32(%rsp,%rdx)
    decq %rdx
    jne .l461_58
    movb $0, 37(%rsp)
    movq 16(%r15), %rax
    cmpq 8(%r15), %rax
    jae .l461_59
    movq (%r15), %rdx
    movb %cl, (%rdx,%rax)
    movq 16(%r15), %rax
.l461_59:
    incq %rax
    movq %rax, 16(%r15)
    cmpb $95, %r12b
    je .l461_60
    movzbl %r12b, %edx
    movl $1, %ecx
    cmpl $45, %edx
    jne .l461_61
.l461_60:
    movl $1, %ecx
.l461_62:
    cmpb $48, 32(%rsp,%rcx)
    jne .l461_63
    cmpb $95, %r12b
    jne .l461_64
    cmpq 8(%r15), %rax
    jae .l461_65
    movq (%r15), %rdx
    movb $32, (%rdx,%rax)
    movq 16(%r15), %rax
.l461_65:
    incq %rax
    movq %rax, 16(%r15)
.l461_64:
    incq %rcx
    cmpq $4, %rcx
    jne .l461_62
    movl $4, %ecx
    jmp .l461_61
.l461_30:
    testl %r8d, %r8d
    je .l461_66
    cmpl $37, %r8d
    movq 8(%rsp), %rbp
    jne .l461_20
    movl $.l461_67, %ecx
    jmp .l461_55
.l461_34:
    cmpl $97, %r8d
    je .l461_31
    cmpl $98, %r8d
    je .l461_32
    jmp .l461_27
.l461_38:
    cmpl $68, %r8d
    movq 8(%rsp), %rbp
    je .l461_56
    cmpl $70, %r8d
    jne .l461_20
    movl $.l461_68, %esi
    jmp .l461_69
.l461_41:
    cmpl $103, %r8d
    je .l461_19
    cmpl $104, %r8d
    jne .l461_27
.l461_32:
    movq 8(%rsp), %rbp
    movl 16(%rbp), %ecx
    cmpq $12, %rcx
    leaq (%rcx,%rcx,4), %rcx
    leaq __lasm_months(%rcx,%rcx), %rcx
    jmp .l461_70
.l461_19:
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
    jg .l461_71
    leaq 1899(%rdi), %r11
    movq %r11, %rax
    movabsq $-6640827866535438581, %rdx
    imulq %rdx
    leaq (%rdx,%rdi), %rax
    addq $1899, %rax
    movq %rax, %rdx
    shrq $63, %rdx
    sarq $8, %rax
    addq %rdx, %rax
    imulq $400, %rax, %rdx
    movq %r11, %rax
    subq %rdx, %rax
    xorl %edx, %edx
    testb $3, %al
    jne .l461_72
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
.l461_72:
    leal (%rsi,%rdx), %eax
    addl $368, %eax
    jmp .l461_73
.l461_45:
    cmpl $77, %r8d
    movq 8(%rsp), %rbp
    je .l461_74
    cmpl $80, %r8d
    jne .l461_20
    cmpl $12, 8(%rbp)
    movl $.l461_75, %ecx
    movl $.l461_76, %esi
    cmovgeq %rsi, %rcx
    movl $0, 16(%rsp)
    jmp .l461_55
.l461_49:
    cmpl $109, %r8d
    je .l461_77
    movl $.l461_78, %ecx
    cmpl $110, %r8d
    movq 8(%rsp), %rbp
    je .l461_55
    jmp .l461_20
.l461_31:
    movq 8(%rsp), %rbp
    movl 24(%rbp), %ecx
    cmpq $7, %rcx
    leaq (%rcx,%rcx,4), %rcx
    leaq __lasm_days(%rcx,%rcx), %rcx
.l461_70:
    movl $.l461_79, %esi
    cmovaeq %rsi, %rcx
    orl %r10d, 16(%rsp)
    addl $-97, %r8d
    cmpl $7, %r8d
    ja .l461_55
    movl $131, %esi
    btl %r8d, %esi
    jae .l461_55
    movl $3, %edx
    jmp .l461_55
.l461_48:
    movl $.l461_80, %esi
    jmp .l461_81
.l461_56:
    movl $.l461_82, %esi
    jmp .l461_69
.l461_71:
    movq %r11, %rax
    movabsq $-6640827866535438581, %rdx
    imulq %rdx
    addq %r11, %rdx
    movq %rdx, %rax
    shrq $63, %rax
    sarq $8, %rdx
    addq %rax, %rdx
    imulq $400, %rdx, %rdx
    movq %r11, %rax
    subq %rdx, %rax
    xorl %edx, %edx
    testb $3, %al
    jne .l461_83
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
.l461_83:
    leal (%r10,%rbp), %eax
    addl $3, %eax
    orl $362, %edx
    addq $1901, %rdi
    cmpl %edx, %esi
    cmovgeq %rdi, %r11
    movl $0, %edx
    cmovgel %edx, %eax
.l461_73:
    cmpb $71, %r9b
    je .l461_84
    movb $48, 7(%rsp)
    cmpl $86, %r8d
    jne .l461_85
    cltq
    imulq $-1840700269, %rax, %rcx
    shrq $32, %rcx
    addl %ecx, %eax
    movl %eax, %ecx
    sarl $2, %ecx
    shrl $31, %eax
    addl %ecx, %eax
    incl %eax
    movslq %eax, %r11
    jmp .l461_86
.l461_35:
    movl $.l461_87, %esi
    jmp .l461_69
.l461_42:
    movb $48, 7(%rsp)
    movslq 28(%rbp), %r11
    incq %r11
    movl $3, %ebp
    jmp .l461_28
.l461_84:
    movb $48, 7(%rsp)
    jmp .l461_86
.l461_46:
    movl $.l461_88, %esi
    jmp .l461_69
.l461_50:
    testb $1, 24(%rsp)
    movl $.l461_76, %esi
    movl $.l461_89, %ecx
    cmovneq %rcx, %rsi
    movl $.l461_75, %ecx
    movl $.l461_90, %edi
    cmovneq %rdi, %rcx
    movq 8(%rsp), %rbp
    cmpl $12, 8(%rbp)
    cmovgeq %rsi, %rcx
    jmp .l461_55
.l461_36:
    movb $48, 7(%rsp)
    movslq 12(%rbp), %r11
    jmp .l461_44
.l461_39:
    movb $48, 7(%rsp)
    jmp .l461_91
.l461_43:
    movb $32, 7(%rsp)
.l461_91:
    movslq 8(%rbp), %r11
    jmp .l461_44
.l461_18:
    movb $48, 7(%rsp)
    movq 8(%rsp), %rcx
    movl 28(%rcx), %eax
    subl 24(%rcx), %eax
    movl %eax, %ecx
    addl $7, %ecx
    movslq %ecx, %rcx
    imulq $-1840700269, %rcx, %rcx
    shrq $32, %rcx
    addl %ecx, %eax
    addl $7, %eax
.l461_21:
    movl %eax, %ecx
    shrl $31, %ecx
    sarl $2, %eax
    addl %ecx, %eax
    movslq %eax, %r11
    jmp .l461_44
.l461_25:
    movl $.l461_92, %ecx
    movq 8(%rsp), %rbp
    jmp .l461_55
.l461_66:
    decq %r14
.l461_27:
    movq 8(%rsp), %rbp
.l461_20:
    cmpq %r14, %rsi
    ja .l461_4
    movq 16(%r15), %rax
.l461_93:
    cmpq 8(%r15), %rax
    jae .l461_94
    movb (%rsi), %cl
    movq (%r15), %rdx
    movb %cl, (%rdx,%rax)
    movq 16(%r15), %rax
.l461_94:
    incq %rax
    movq %rax, 16(%r15)
    incq %rsi
    cmpq %r14, %rsi
    jbe .l461_93
    jmp .l461_4
.l461_47:
    movb $48, 7(%rsp)
    movslq (%rbp), %r11
    jmp .l461_44
.l461_51:
    movl $.l461_95, %esi
.l461_81:
    movq 8(%rsp), %rbp
.l461_69:
    xorps %xmm0, %xmm0
    movaps %xmm0, 32(%rsp)
    movq $0, 48(%rsp)
    testl %r13d, %r13d
    je .l461_96
    leaq 32(%rsp), %rdi
    movq %rbp, %rdx
    movl 16(%rsp), %ecx
    movq %rsi, %rbp
    callq __lasm_date_text
    movq %rbp, %rsi
    movq 8(%rsp), %rbp
    movslq %r13d, %rax
    subq 48(%rsp), %rax
    jle .l461_96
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
.l461_97:
    cmpq 8(%r15), %rdx
    jae .l461_98
    movq (%r15), %rdi
    movb %cl, (%rdi,%rdx)
    movq 16(%r15), %rdx
.l461_98:
    incq %rdx
    movq %rdx, 16(%r15)
    decq %rax
    cmpq $1, %rax
    jg .l461_97
.l461_96:
    movq %r15, %rdi
    movq %rbp, %rdx
    movl 16(%rsp), %ecx
    callq __lasm_date_text
    jmp .l461_4
.l461_26:
    movq 8(%rsp), %rax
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
    movslq %eax, %r11
    jmp .l461_28
.l461_57:
    movb $48, 7(%rsp)
    movq %r11, %rax
    movabsq $-6640827866535438581, %rdx
    imulq %rdx
    addq %r11, %rdx
    movq %rdx, %rax
    shrq $63, %rax
    sarq $6, %rdx
    addq %rax, %rdx
    imulq $100, %rdx, %rax
    movq %r11, %rdx
    subq %rax, %rdx
    negq %rax
    addq %rax, %r11
    addq $100, %r11
    cmpq $-100, %rdx
    cmovbq %rdx, %r11
    jmp .l461_44
.l461_74:
    movb $48, 7(%rsp)
    movslq 4(%rbp), %r11
    jmp .l461_44
.l461_77:
    movb $48, 7(%rsp)
    movq 8(%rsp), %rax
    movslq 16(%rax), %r11
    incq %r11
.l461_44:
    movl $2, %ebp
    jmp .l461_28
.l461_85:
    movq %r11, %rax
    movabsq $-6640827866535438581, %rdx
    imulq %rdx
    addq %r11, %rdx
    movq %rdx, %rax
    shrq $63, %rax
    sarq $6, %rdx
    addq %rax, %rdx
    imulq $100, %rdx, %rax
    movq %r11, %rdx
    subq %rax, %rdx
    negq %rax
    addq %rax, %r11
    addq $100, %r11
    cmpq $-100, %rdx
    cmovbq %rdx, %r11
.l461_86:
    xorl %ebp, %ebp
    cmpb $71, %r9b
    setne %bpl
    incl %ebp
.l461_28:
    movq %r11, %rdi
    sarq $63, %rdi
    movq %r11, %rsi
    negq %rsi
    movq %r11, 16(%rsp)
    cmovsq %r11, %rsi
    movl $1, %eax
    xorl %r10d, %r10d
    movabsq $-3689348814741910323, %rcx
.l461_99:
    movq %r10, %r9
    movl %eax, %r8d
    movq %rsi, %rax
    mulq %rcx
    shrq $3, %rdx
    leal (%rdx,%rdx), %eax
    leal (%rax,%rax,4), %eax
    movl %esi, %r11d
    subl %eax, %r11d
    orb $48, %r11b
    incq %r10
    movb %r11b, 32(%rsp,%r9)
    leal 1(%r8), %eax
    cmpq $9, %rsi
    movq %rdx, %rsi
    ja .l461_99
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
    movzbl 7(%rsp), %edx
    cmovnel %eax, %edx
    cmpl %ebp, %r13d
    cmovgl %r13d, %ebp
    movq 16(%r15), %rax
    movq 16(%rsp), %rcx
    testq %rcx, %rcx
    jns .l461_100
    cmpb $48, %dl
    jne .l461_100
    cmpq 8(%r15), %rax
    jae .l461_101
    movq (%r15), %rsi
    movb $45, (%rsi,%rax)
    movq 16(%r15), %rax
.l461_101:
    incq %rax
    movq %rax, 16(%r15)
.l461_100:
    leaq (%rdi,%rbp), %rsi
    subq %r10, %rsi
    testl %esi, %esi
    jle .l461_102
    subl %r9d, %edi
    addl %edi, %ebp
.l461_103:
    cmpq 8(%r15), %rax
    jae .l461_104
    movq (%r15), %rsi
    movb %dl, (%rsi,%rax)
    movq 16(%r15), %rax
.l461_104:
    incq %rax
    movq %rax, 16(%r15)
    decl %ebp
    cmpl $1, %ebp
    ja .l461_103
.l461_102:
    testq %rcx, %rcx
    jns .l461_105
    cmpb $48, %dl
    movq 8(%rsp), %rbp
    je .l461_106
    cmpq 8(%r15), %rax
    jae .l461_107
    movq (%r15), %rcx
    movb $45, (%rcx,%rax)
    movq 16(%r15), %rax
.l461_107:
    incq %rax
    movq %rax, 16(%r15)
    jmp .l461_106
.l461_105:
    movq 8(%rsp), %rbp
.l461_106:
    movslq %r8d, %rcx
    decq %rcx
.l461_108:
    cmpq 8(%r15), %rax
    jae .l461_109
    movb 32(%rsp,%rcx), %dl
    movq (%r15), %rsi
    movb %dl, (%rsi,%rax)
    movq 16(%r15), %rax
.l461_109:
    incq %rax
    movq %rax, 16(%r15)
    movq %rcx, %rdx
    decq %rdx
    testl %ecx, %ecx
    movq %rdx, %rcx
    jne .l461_108
    jmp .l461_4
.l461_54:
    movl $.l461_110, %ecx
.l461_53:
    movl 24(%rsp), %edi
    testb $1, %dil
    movl $0, %eax
    movl 16(%rsp), %esi
    cmovel %eax, %esi
    movl %esi, 16(%rsp)
    movl %edi, %eax
.l461_55:
    movl %edx, %esi
    xorl %edx, %edx
.l461_111:
    cmpb $0, (%rcx,%rdx)
    je .l461_112
    incq %rdx
    cmpq %rdx, %rsi
    jne .l461_111
    movl %esi, %edx
.l461_112:
    subl %edx, %r13d
    jle .l461_113
    cmpb $43, %r12b
    sete %sil
    shlb $4, %sil
    orb $32, %sil
    cmpb $48, %r12b
    movzbl %sil, %esi
    movl $48, %edi
    cmovel %edi, %esi
    movq 16(%r15), %rdi
.l461_114:
    cmpq 8(%r15), %rdi
    jae .l461_115
    movq (%r15), %r8
    movb %sil, (%r8,%rdi)
    movq 16(%r15), %rdi
.l461_115:
    incq %rdi
    movq %rdi, 16(%r15)
    decl %r13d
    jne .l461_114
.l461_113:
    testl %edx, %edx
    je .l461_4
    movl %edx, %edx
    xorl %esi, %esi
    movl 16(%rsp), %r10d
.l461_116:
    testl %r10d, %r10d
    je .l461_117
    movsbl (%rcx,%rsi), %edi
    leal -97(%rdi), %r8d
    cmpl $25, %r8d
    ja .l461_117
    addb $-32, %dil
    jmp .l461_118
.l461_117:
    movsbl (%rcx,%rsi), %r8d
    leal -91(%r8), %edi
    movl %r8d, %r9d
    orb $32, %r9b
    cmpl $-26, %edi
    movzbl %r9b, %edi
    cmovbl %r8d, %edi
    testb $1, %al
    cmovnel %r8d, %edi
.l461_118:
    movq 16(%r15), %r8
    cmpq 8(%r15), %r8
    jae .l461_119
    movq (%r15), %r9
    movb %dil, (%r9,%r8)
    movq 16(%r15), %r8
.l461_119:
    incq %r8
    movq %r8, 16(%r15)
    incq %rsi
    cmpq %rsi, %rdx
    jne .l461_116
.l461_4:
    incq %r14
    movq %r14, %rsi
    jmp .l461_0
.l461_63:
    cmpl $4, %ecx
    ja .l461_4
.l461_61:
    movl %ecx, %ecx
.l461_120:
    cmpq 8(%r15), %rax
    jae .l461_121
    movb 32(%rsp,%rcx), %dl
    movq (%r15), %rsi
    movb %dl, (%rsi,%rax)
    movq 16(%r15), %rax
.l461_121:
    incq %rax
    movq %rax, 16(%r15)
    incq %rcx
    cmpq $5, %rcx
    jne .l461_120
    jmp .l461_4
.l461_2:
    addq $88, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
.l461_67:
    .asciz "%"
.l461_68:
    .asciz "%Y-%m-%d"
.l461_75:
    .asciz "am"
.l461_76:
    .asciz "pm"
.l461_78:
    .asciz "\n"
.l461_79:
    .asciz "?"
.l461_80:
    .asciz "%H:%M:%S"
.l461_82:
    .asciz "%m/%d/%y"
.l461_87:
    .asciz "%a %b %e %H:%M:%S %Y"
.l461_88:
    .asciz "%H:%M"
.l461_89:
    .asciz "PM"
.l461_90:
    .asciz "AM"
.l461_92:
    .asciz "\t"
.l461_95:
    .asciz "%I:%M:%S %p"
.l461_110:
    .zero 1
    .balign 4

strftime:
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $32, %rsp
    movq %rcx, %r14
    movq %rdx, %r15
    movq %rsi, %r12
    movq %rdi, %rbx
    leaq 8(%rsp), %r13
    movq %rdi, (%r13)
    movq %rsi, 8(%r13)
    movq $0, 16(%r13)
    callq tzset
    movq %r13, %rdi
    movq %r15, %rsi
    movq %r14, %rdx
    xorl %ecx, %ecx
    callq __lasm_date_text
    movq 16(%r13), %rax
    cmpq %r12, %rax
    jae .l462_0
    movb $0, (%rbx,%rax)
    jmp .l462_1
.l462_0:
    xorl %eax, %eax
.l462_1:
    addq $32, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    retq

asctime_r:
    pushq %rbx
    movq %rsi, %rbx
    movq %rdi, %rcx
    movl $26, %esi
    movl $.l463_0, %edx
    movq %rbx, %rdi
    callq strftime
    movq %rbx, %rax
    popq %rbx
    retq
    .section .rodata
.l463_0:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

asctime:
    pushq %rax
    movq %rdi, %rcx
    movl $__lasm_date_line, %edi
    movl $26, %esi
    movl $.l464_0, %edx
    callq strftime
    movl $__lasm_date_line, %eax
    popq %rcx
    retq
    .section .rodata
.l464_0:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

ctime_r:
    pushq %r14
    pushq %rbx
    subq $56, %rsp
    movq %rsi, %rbx
    movq %rdi, %r14
    callq tzset
    movq (%r14), %rdi
    movq %rsp, %rsi
    callq __lasm_local
    testq %rax, %rax
    je .l465_0
    movq %rsp, %rcx
    movl $26, %esi
    movl $.l465_1, %edx
    movq %rbx, %rdi
    callq strftime
    jmp .l465_2
.l465_0:
    xorl %ebx, %ebx
.l465_2:
    movq %rbx, %rax
    addq $56, %rsp
    popq %rbx
    popq %r14
    retq
    .section .rodata
.l465_1:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

ctime:
    movl $__lasm_date_line, %esi
    jmp ctime_r

__lasm_zone:
    .asciz "UTC\000\000\000\000\000\000\000\000\000\000\000\000"
    .asciz "UTC\000\000\000\000\000\000\000\000\000\000\000\000"
    .zero 8
    .long 0
    .zero 24
    .balign 4

tzname:
    .quad __lasm_zone, __lasm_zone+16
    .balign 4

__lasm_zone_read.usual:
    .byte 77
    .zero 1
    .short 3, 2, 0
    .long 7200
    .byte 77
    .zero 1
    .short 11, 1, 0
    .long 7200
    .balign 4

__lasm_zone_text:
    .zero 256
    .balign 4

__lasm_zone_file:
    .zero 64
    .balign 4

timezone:
    .quad 0
    .balign 4

daylight:
    .long 0
    .balign 4

__lasm_offset:
    .quad 0
    .balign 4

__lasm_date:
    .zero 56
    .balign 4

__lasm_guess:
    .quad 0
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

feclearexcept:
    notl %edi
    fnstenv -32(%rsp)
    orl $-62, %edi
    andl %edi, -28(%rsp)
    fldenv -32(%rsp)
    stmxcsr -32(%rsp)
    andl -32(%rsp), %edi
    movl %edi, -32(%rsp)
    ldmxcsr -32(%rsp)
    xorl %eax, %eax
    retq

feraiseexcept:
    testb $1, %dil
    je .l481_0
    xorps %xmm0, %xmm0
    divss %xmm0, %xmm0
.l481_0:
    testb $4, %dil
    je .l481_1
    xorps %xmm0, %xmm0
    movss .l481_2(%rip), %xmm1
    divss %xmm0, %xmm1
.l481_1:
    andl $56, %edi
    je .l481_3
    fnstenv -32(%rsp)
    orl %edi, -28(%rsp)
    fldenv -32(%rsp)
    wait
.l481_3:
    xorl %eax, %eax
    retq
    .section .rodata
    .balign 4
.l481_2:
    .long 0x3f800000
    .balign 4

fesetexcept:
    stmxcsr -4(%rsp)
    andl $61, %edi
    orl -4(%rsp), %edi
    movl %edi, -8(%rsp)
    ldmxcsr -8(%rsp)
    xorl %eax, %eax
    retq

fesetexceptflag:
    andl $61, %esi
    movzwl (%rdi), %eax
    andl %esi, %eax
    fnstenv -32(%rsp)
    movl %esi, %ecx
    notl %ecx
    movl -28(%rsp), %edx
    andl %ecx, %edx
    orl %eax, %edx
    movl %edx, -28(%rsp)
    fldenv -32(%rsp)
    stmxcsr -32(%rsp)
    andl -32(%rsp), %ecx
    movzwl (%rdi), %eax
    andl %esi, %eax
    orl %ecx, %eax
    movl %eax, -32(%rsp)
    ldmxcsr -32(%rsp)
    xorl %eax, %eax
    retq

fegetround:
    fnstcw -2(%rsp)
    movzwl -2(%rsp), %eax
    andl $3072, %eax
    retq

fesetround:
    movl $1, %eax
    testl $-3073, %edi
    je .l485_0
    retq
.l485_0:
    fnstcw -12(%rsp)
    movzwl -12(%rsp), %eax
    andl $-3073, %eax
    orl %edi, %eax
    movw %ax, -10(%rsp)
    fldcw -10(%rsp)
    stmxcsr -4(%rsp)
    movl $-24577, %eax
    andl -4(%rsp), %eax
    leal (%rax,%rdi,8), %eax
    movl %eax, -8(%rsp)
    ldmxcsr -8(%rsp)
    xorl %eax, %eax
    retq

fegetenv:
    fnstenv (%rdi)
    fldenv (%rdi)
    stmxcsr -4(%rsp)
    movl -4(%rsp), %eax
    movl %eax, 28(%rdi)
    xorl %eax, %eax
    retq

feholdexcept:
    fnstenv (%rdi)
    fldenv (%rdi)
    stmxcsr -40(%rsp)
    movl -40(%rsp), %eax
    movl %eax, 28(%rdi)
    movups (%rdi), %xmm0
    movq 16(%rdi), %rax
    movl 24(%rdi), %ecx
    movl 28(%rdi), %edx
    movaps %xmm0, -40(%rsp)
    movq %rax, -24(%rsp)
    movl %ecx, -16(%rsp)
    orb $61, -40(%rsp)
    movl %edx, -12(%rsp)
    andb $-62, -36(%rsp)
    fldenv -40(%rsp)
    movl $-7870, %eax
    andl 28(%rdi), %eax
    orl $7808, %eax
    movl %eax, -44(%rsp)
    ldmxcsr -44(%rsp)
    xorl %eax, %eax
    retq

fesetenv:
    fnstenv -32(%rsp)
    xorl %eax, %eax
    movl $834, %edx
    movl $895, %ecx
    cmpq $-2, %rdi
    cmovel %edx, %ecx
    movl $256, %esi
    movl $8064, %edx
    cmovel %esi, %edx
    jae .l488_0
    movl (%rdi), %ecx
    movl 4(%rdi), %eax
    andl $61, %eax
    movl 28(%rdi), %edx
.l488_0:
    movl $-3904, %esi
    andl -32(%rsp), %esi
    andl $3903, %ecx
    orl %esi, %ecx
    movl %ecx, -32(%rsp)
    movl -28(%rsp), %ecx
    andl $-62, %ecx
    orl %eax, %ecx
    movl %ecx, -28(%rsp)
    fldenv -32(%rsp)
    movl %edx, -36(%rsp)
    ldmxcsr -36(%rsp)
    xorl %eax, %eax
    retq

fegetmode:
    fnstcw -6(%rsp)
    movzwl -6(%rsp), %eax
    movw %ax, (%rdi)
    stmxcsr -4(%rsp)
    movl -4(%rsp), %eax
    movl %eax, 4(%rdi)
    xorl %eax, %eax
    retq

fesetmode:
    cmpq $-1, %rdi
    je .l490_0
    movzwl (%rdi), %eax
    jmp .l490_1
.l490_0:
    movw $895, %ax
.l490_1:
    movw %ax, -10(%rsp)
    fldcw -10(%rsp)
    stmxcsr -4(%rsp)
    movl -4(%rsp), %eax
    cmpq $-1, %rdi
    je .l490_2
    movl 4(%rdi), %ecx
    andl $-64, %ecx
    jmp .l490_3
.l490_2:
    movl $8064, %ecx
.l490_3:
    andl $63, %eax
    orl %ecx, %eax
    movl %eax, -8(%rsp)
    ldmxcsr -8(%rsp)
    xorl %eax, %eax
    retq

fegetexcept:
    fnstcw -2(%rsp)
    movzwl -2(%rsp), %eax
    notl %eax
    andl $61, %eax
    retq

feenableexcept:
    fnstcw -10(%rsp)
    movzwl -10(%rsp), %eax
    fnstcw -14(%rsp)
    andl $61, %edi
    movl %edi, %ecx
    notl %ecx
    andw -14(%rsp), %cx
    notl %eax
    movw %cx, -12(%rsp)
    fldcw -12(%rsp)
    stmxcsr -4(%rsp)
    shll $7, %edi
    notl %edi
    andl -4(%rsp), %edi
    andl $61, %eax
    movl %edi, -8(%rsp)
    ldmxcsr -8(%rsp)
    retq

fedisableexcept:
    fnstcw -10(%rsp)
    movzwl -10(%rsp), %eax
    notl %eax
    fnstcw -14(%rsp)
    andl $61, %edi
    movzwl -14(%rsp), %ecx
    orw %di, %cx
    movw %cx, -12(%rsp)
    fldcw -12(%rsp)
    stmxcsr -4(%rsp)
    shll $7, %edi
    orl -4(%rsp), %edi
    andl $61, %eax
    movl %edi, -8(%rsp)
    ldmxcsr -8(%rsp)
    retq

fetestexcept:
    fnstsw -6(%rsp)
    movzwl -6(%rsp), %eax
    stmxcsr -4(%rsp)
    orl -4(%rsp), %eax
    andl %edi, %eax
    andl $61, %eax
    retq

fegetexceptflag:
    fnstsw -6(%rsp)
    movzwl -6(%rsp), %eax
    stmxcsr -4(%rsp)
    orl -4(%rsp), %eax
    andl %esi, %eax
    andl $61, %eax
    movw %ax, (%rdi)
    xorl %eax, %eax
    retq

fetestexceptflag:
    movzwl (%rdi), %eax
    andl %esi, %eax
    andl $61, %eax
    retq

feupdateenv:
    pushq %rbx
    subq $16, %rsp
    fnstsw 10(%rsp)
    movzwl 10(%rsp), %ebx
    stmxcsr 12(%rsp)
    orl 12(%rsp), %ebx
    andl $61, %ebx
    callq fesetenv
    movl %ebx, %edi
    callq feraiseexcept
    xorl %eax, %eax
    addq $16, %rsp
    popq %rbx
    retq

__lasm_rounding:
    xorl %eax, %eax
    retq

__lasm_rounding.rounds:
    fnstcw -2(%rsp)
    movzwl -2(%rsp), %eax
    shrl $10, %eax
    andl $3, %eax
    retq

__lasm_flag:
    retq

__lasm_flag.rounds:
    stmxcsr -4(%rsp)
    movl %edi, %eax
    andl $1, %eax
    andl $30, %edi
    leal (%rax,%rdi,2), %eax
    orl -4(%rsp), %eax
    movl %eax, -8(%rsp)
    ldmxcsr -8(%rsp)
    retq

scalbn:
    cmpl $1024, %edi
    jl .l502_0
    mulsd .l502_1(%rip), %xmm0
    movl $2046, %eax
    cmpl %eax, %edi
    cmovll %edi, %eax
    addl $-1023, %eax
    cmpl $2047, %edi
    movl $1023, %edi
    cmovbl %eax, %edi
    jmp .l502_2
.l502_0:
    cmpl $-1023, %edi
    jg .l502_2
    mulsd .l502_3(%rip), %xmm0
    cmpl $-1992, %edi
    ja .l502_4
    mulsd .l502_3(%rip), %xmm0
    leal 1938(%rdi), %eax
    cmpl $-2960, %edi
    movl $-1022, %edi
    cmovael %eax, %edi
    jmp .l502_2
.l502_4:
    addl $969, %edi
.l502_2:
    addl $1023, %edi
    shlq $52, %rdi
    movq %rdi, %xmm1
    mulsd %xmm0, %xmm1
    movapd %xmm1, %xmm0
    retq
    .section .rodata
.l502_1:
    .quad 0x7fe0000000000000
    .balign 8
.l502_3:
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
    jp .l507_0
    ucomisd .l507_1(%rip), %xmm0
    jbe .l507_2
    movsd .l507_3(%rip), %xmm2
    jmp .l507_4
.l507_2:
    xorpd %xmm2, %xmm2
    movsd .l507_5(%rip), %xmm3
    ucomisd %xmm0, %xmm3
    jbe .l507_6
.l507_4:
    movapd %xmm2, %xmm0
    retq
.l507_6:
    movsd .l507_7(%rip), %xmm3
    mulsd %xmm0, %xmm3
    movsd .l507_8(%rip), %xmm2
    addsd %xmm2, %xmm3
    roundsd $9, %xmm3, %xmm4
    cvttsd2si %xmm4, %edi
    movsd .l507_9(%rip), %xmm5
    mulsd %xmm4, %xmm5
    addsd %xmm0, %xmm5
    movsd .l507_10(%rip), %xmm0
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
    mulsd .l507_11(%rip), %xmm4
    addsd %xmm4, %xmm1
    addsd %xmm0, %xmm1
    movapd %xmm3, %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm3
    movsd .l507_12(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l507_13(%rip), %xmm4
    addsd %xmm1, %xmm3
    mulsd %xmm0, %xmm4
    addsd .l507_14(%rip), %xmm4
    movapd %xmm0, %xmm1
    mulsd %xmm0, %xmm4
    addsd .l507_15(%rip), %xmm4
    mulsd %xmm0, %xmm1
    mulsd %xmm0, %xmm4
    addsd .l507_16(%rip), %xmm4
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
    movsd .l507_17(%rip), %xmm6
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
    mulsd .l507_18(%rip), %xmm3
    movsd .l507_8(%rip), %xmm1
    mulsd %xmm3, %xmm1
    ucomisd %xmm1, %xmm0
    jbe .l507_19
    addsd %xmm2, %xmm3
    movapd %xmm3, %xmm0
    jmp scalbn
.l507_19:
    movsd .l507_20(%rip), %xmm1
    mulsd %xmm3, %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l507_21
    subsd %xmm3, %xmm2
.l507_21:
    movapd %xmm2, %xmm0
    jmp scalbn
.l507_0:
    movapd %xmm0, %xmm2
    jmp .l507_4
    .section .rodata
.l507_1:
    .quad 0x4086300000000000
    .balign 8
.l507_3:
    .quad 0x7ff0000000000000
.l507_5:
    .quad 0xc087500000000000
.l507_7:
    .quad 0x40471547652b82fe
.l507_8:
    .quad 0x3fe0000000000000
.l507_9:
    .quad 0xbf962e42fee00000
.l507_10:
    .quad 0xbd9a39ef35600000
.l507_11:
    .quad 0xbb993c7673007e5f
.l507_12:
    .quad 0x3f2a01a01a01a01a
.l507_13:
    .quad 0x3f56c16c16c16c17
.l507_14:
    .quad 0x3f81111111111111
.l507_15:
    .quad 0x3fa5555555555555
.l507_16:
    .quad 0x3fc5555555555555
.l507_17:
    .quad 0x41a0000002000000
.l507_18:
    .quad 0x3cb0000000000000
.l507_20:
    .quad 0xbfe0000000000000
    .balign 4

exp:
    xorps %xmm1, %xmm1
    jmp __lasm_exp

exp2:
    movapd .l509_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    ucomisd .l509_1(%rip), %xmm1
    jbe .l509_2
    xorpd %xmm1, %xmm1
    jmp __lasm_exp
.l509_2:
    xorps %xmm1, %xmm1
    roundsd $9, %xmm0, %xmm1
    ucomisd %xmm0, %xmm1
    jne .l509_3
    jp .l509_3
    cvttsd2si %xmm0, %eax
    cmpl $1024, %eax
    jl .l509_4
    movl $2046, %ecx
    cmpl %ecx, %eax
    cmovll %eax, %ecx
    addl $-1023, %ecx
    cmpl $2047, %eax
    movl $1023, %eax
    cmovbl %ecx, %eax
    movsd .l509_5(%rip), %xmm1
    jmp .l509_6
.l509_3:
    movsd .l509_7(%rip), %xmm1
    addsd %xmm0, %xmm1
    roundsd $9, %xmm1, %xmm1
    ucomisd .l509_8(%rip), %xmm1
    jbe .l509_9
    pushq %rax
    subsd %xmm1, %xmm0
    movsd %xmm1, (%rsp)
    movsd .l509_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l509_11(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movsd .l509_12(%rip), %xmm3
    movapd %xmm2, %xmm4
    mulsd %xmm3, %xmm4
    subsd %xmm1, %xmm4
    movsd .l509_13(%rip), %xmm5
    movapd %xmm0, %xmm6
    subsd %xmm2, %xmm6
    mulsd %xmm5, %xmm2
    subsd %xmm2, %xmm4
    mulsd %xmm6, %xmm3
    addsd %xmm4, %xmm3
    mulsd %xmm5, %xmm6
    mulsd .l509_14(%rip), %xmm0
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
.l509_4:
    cmpl $-1023, %eax
    jg .l509_15
    cmpl $-1992, %eax
    ja .l509_16
    leal 1938(%rax), %ecx
    cmpl $-2960, %eax
    movl $-1022, %eax
    cmovael %ecx, %eax
    xorpd %xmm1, %xmm1
    jmp .l509_6
.l509_9:
    movsd .l509_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l509_11(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l509_12(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    movsd .l509_13(%rip), %xmm6
    mulsd %xmm6, %xmm2
    subsd %xmm2, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    mulsd %xmm6, %xmm3
    subsd %xmm3, %xmm4
    mulsd .l509_14(%rip), %xmm0
    xorpd %xmm2, %xmm2
    addsd %xmm0, %xmm2
    addsd %xmm4, %xmm2
    movapd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    jmp __lasm_exp
.l509_15:
    movsd .l509_17(%rip), %xmm1
    jmp .l509_6
.l509_16:
    addl $969, %eax
    movsd .l509_18(%rip), %xmm1
.l509_6:
    addl $1023, %eax
    shlq $52, %rax
    movq %rax, %xmm0
    mulsd %xmm1, %xmm0
    retq
    .section .rodata
    .balign 16
.l509_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l509_1:
    .quad 0x4091300000000000
.l509_5:
    .quad 0x7fe0000000000000
.l509_7:
    .quad 0x3fe0000000000000
.l509_8:
    .quad 0xc08fe00000000000
.l509_10:
    .quad 0x3fe62e42fefa39ef
.l509_11:
    .quad 0x41a0000002000000
.l509_12:
    .quad 0x3fe62e4300000000
.l509_13:
    .quad 0x3e205c6110000000
.l509_14:
    .quad 0x3c7abc9e3b39803f
.l509_17:
    .quad 0x3ff0000000000000
.l509_18:
    .quad 0x0360000000000000
    .balign 4

exp10:
    movapd .l510_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    ucomisd .l510_1(%rip), %xmm1
    jbe .l510_2
    mulsd .l510_3(%rip), %xmm0
    xorpd %xmm1, %xmm1
    jmp __lasm_exp
.l510_2:
    movsd .l510_4(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l510_5(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l510_6(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    movsd .l510_7(%rip), %xmm6
    mulsd %xmm6, %xmm2
    addsd %xmm5, %xmm2
    mulsd %xmm3, %xmm4
    addsd %xmm2, %xmm4
    mulsd %xmm6, %xmm3
    addsd %xmm4, %xmm3
    mulsd .l510_8(%rip), %xmm0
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
.l510_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l510_1:
    .quad 0x4079000000000000
.l510_3:
    .quad 0x4008000000000000
.l510_4:
    .quad 0x40026bb1bbb55516
.l510_5:
    .quad 0x41a0000002000000
.l510_6:
    .quad 0x40026bb1b8000000
.l510_7:
    .quad 0x3e5daaa8b0000000
.l510_8:
    .quad 0xbcaf48ad494ea3e9
    .balign 4

__lasm_expm1:
    movsd .l511_0(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movsd .l511_1(%rip), %xmm1
    addsd %xmm1, %xmm2
    roundsd $9, %xmm2, %xmm3
    cvttsd2si %xmm3, %eax
    movsd .l511_2(%rip), %xmm4
    mulsd %xmm3, %xmm4
    addsd %xmm0, %xmm4
    movsd .l511_3(%rip), %xmm0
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
    mulsd .l511_4(%rip), %xmm3
    xorpd %xmm5, %xmm5
    addsd %xmm3, %xmm5
    addsd %xmm0, %xmm5
    movapd %xmm2, %xmm0
    addsd %xmm5, %xmm0
    movsd .l511_5(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l511_6(%rip), %xmm4
    subsd %xmm0, %xmm2
    mulsd %xmm0, %xmm4
    addsd .l511_7(%rip), %xmm4
    addsd %xmm5, %xmm2
    mulsd %xmm0, %xmm4
    addsd .l511_8(%rip), %xmm4
    movapd %xmm0, %xmm3
    mulsd %xmm0, %xmm4
    addsd .l511_9(%rip), %xmm4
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
    movsd .l511_10(%rip), %xmm5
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
    movsd .l511_11(%rip), %xmm3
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
.l511_0:
    .quad 0x40471547652b82fe
.l511_1:
    .quad 0x3fe0000000000000
.l511_2:
    .quad 0xbf962e42fee00000
.l511_3:
    .quad 0xbd9a39ef35600000
.l511_4:
    .quad 0xbb993c7673007e5f
.l511_5:
    .quad 0x3f2a01a01a01a01a
.l511_6:
    .quad 0x3f56c16c16c16c17
.l511_7:
    .quad 0x3f81111111111111
.l511_8:
    .quad 0x3fa5555555555555
.l511_9:
    .quad 0x3fc5555555555555
.l511_10:
    .quad 0x41a0000002000000
.l511_11:
    .quad 0xbff0000000000000
    .balign 4

expm1:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    je .l512_0
    movapd .l512_1(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l512_2(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l512_3
.l512_0:
    retq
.l512_3:
    ucomisd .l512_4(%rip), %xmm0
    jbe .l512_5
    xorpd %xmm1, %xmm1
    jmp __lasm_exp
.l512_5:
    movsd .l512_6(%rip), %xmm2
    ucomisd %xmm0, %xmm2
    jbe .l512_7
    movsd .l512_8(%rip), %xmm0
    retq
.l512_7:
    movsd .l512_9(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l512_10
    movapd %xmm0, %xmm1
    mulsd %xmm0, %xmm1
    movsd .l512_11(%rip), %xmm3
    mulsd %xmm1, %xmm3
    movapd %xmm3, %xmm2
    addsd %xmm0, %xmm2
    mulsd %xmm0, %xmm1
    movsd .l512_12(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l512_13(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l512_14(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l512_15(%rip), %xmm4
    mulsd %xmm0, %xmm4
    subsd %xmm2, %xmm0
    addsd %xmm3, %xmm0
    addsd .l512_16(%rip), %xmm4
    mulsd %xmm1, %xmm4
    addsd %xmm0, %xmm4
    addsd %xmm2, %xmm4
    movapd %xmm4, %xmm0
    retq
.l512_10:
    pushq %rax
    callq __lasm_expm1
    addq $8, %rsp
    retq
    .section .rodata
    .balign 16
.l512_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l512_2:
    .quad 0x3c90000000000000
.l512_4:
    .quad 0x4086280000000000
.l512_6:
    .quad 0xc044000000000000
.l512_8:
    .quad 0xbff0000000000000
.l512_9:
    .quad 0x3f761e4f765fd8ae
.l512_11:
    .quad 0x3fe0000000000000
.l512_12:
    .quad 0x3f2a01a01a01a01a
.l512_13:
    .quad 0x3f56c16c16c16c17
.l512_14:
    .quad 0x3f81111111111111
.l512_15:
    .quad 0x3fa5555555555555
.l512_16:
    .quad 0x3fc5555555555555
    .balign 4

__lasm_log:
    movsd .l513_0(%rip), %xmm3
    ucomisd %xmm0, %xmm3
    movsd .l513_1(%rip), %xmm2
    movapd %xmm0, %xmm4
    jbe .l513_2
    mulsd %xmm2, %xmm4
.l513_2:
    movq %xmm4, %rdx
    movabsq $-4604508406521266176, %rax
    addq %rdx, %rax
    movq %rax, %rsi
    sarq $52, %rsi
    leal -54(%rsi), %ecx
    ucomisd %xmm0, %xmm3
    jbe .l513_3
    mulsd %xmm2, %xmm1
.l513_3:
    cmovbel %esi, %ecx
    movabsq $-4503599627370496, %rdi
    andq %rdi, %rax
    subq %rax, %rdx
    movq %rdx, %xmm2
    xorpd %xmm4, %xmm4
    cmpl $1001, %esi
    jge .l513_4
    movabsq $4607182418800017408, %rsi
    subq %rax, %rsi
    movq %rsi, %xmm0
    mulsd %xmm0, %xmm1
    movapd %xmm1, %xmm4
.l513_4:
    movsd .l513_5(%rip), %xmm0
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
    addsd .l513_6(%rip), %xmm1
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
    movsd .l513_7(%rip), %xmm1
    mulsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    subsd %xmm3, %xmm4
    movapd %xmm3, %xmm2
    movapd %xmm3, %xmm5
    movsd .l513_8(%rip), %xmm6
    mulsd %xmm3, %xmm6
    addsd .l513_9(%rip), %xmm6
    mulsd %xmm3, %xmm6
    movsd .l513_10(%rip), %xmm7
    subsd %xmm6, %xmm7
    mulsd %xmm3, %xmm7
    movsd .l513_11(%rip), %xmm6
    subsd %xmm7, %xmm6
    mulsd %xmm3, %xmm6
    movsd .l513_12(%rip), %xmm7
    subsd %xmm6, %xmm7
    mulsd %xmm3, %xmm7
    movsd .l513_13(%rip), %xmm9
    subsd %xmm7, %xmm9
    xorps %xmm6, %xmm6
    cvtsi2sd %ecx, %xmm6
    mulsd %xmm3, %xmm9
    movsd .l513_14(%rip), %xmm10
    mulsd %xmm6, %xmm10
    movsd __lasm_log_table-4312(%rax,%rax,2), %xmm7
    movapd %xmm10, %xmm8
    addsd %xmm7, %xmm8
    movapd %xmm8, %xmm11
    addsd %xmm3, %xmm11
    mulsd .l513_15(%rip), %xmm6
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
    movsd .l513_16(%rip), %xmm3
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
    movsd .l513_17(%rip), %xmm5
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
.l513_0:
    .quad 0x0010000000000000
.l513_1:
    .quad 0x4350000000000000
.l513_5:
    .quad 0x4070000000000000
.l513_6:
    .quad 0xbff0000000000000
.l513_7:
    .quad 0x41a0000002000000
.l513_8:
    .quad 0xbfbc71c71c71c71c
.l513_9:
    .quad 0x3fc0000000000000
.l513_10:
    .quad 0x3fc2492492492492
.l513_11:
    .quad 0x3fc5555555555555
.l513_12:
    .quad 0x3fc999999999999a
.l513_13:
    .quad 0x3fd0000000000000
.l513_14:
    .quad 0x3fe62e42fefa2000
.l513_15:
    .quad 0x3d69ef35793c7673
.l513_16:
    .quad 0x3fd5555555555555
.l513_17:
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
    je .l514_0
    pushq %rax
    xorps %xmm1, %xmm1
    callq __lasm_log
    movapd %xmm0, %xmm1
    addq $8, %rsp
    jmp .l514_1
.l514_0:
    xorpd %xmm1, %xmm1
    movdqa %xmm0, %xmm2
    cmpltsd %xmm1, %xmm2
    movsd .l514_2(%rip), %xmm3
    andpd %xmm2, %xmm3
    andnpd %xmm0, %xmm2
    orpd %xmm3, %xmm2
    cmpeqsd %xmm1, %xmm0
    movapd %xmm0, %xmm3
    andnpd %xmm2, %xmm3
    movsd .l514_3(%rip), %xmm1
    andpd %xmm0, %xmm1
    orpd %xmm3, %xmm1
.l514_1:
    movapd %xmm1, %xmm0
    retq
    .section .rodata
    .balign 8
.l514_2:
    .quad 0x7ff8000000000000
.l514_3:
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
    je .l515_0
    pushq %rax
    xorpd %xmm1, %xmm1
    movapd %xmm2, %xmm0
    callq __lasm_log
    movapd %xmm0, %xmm2
    movapd %xmm1, %xmm0
    movsd .l515_1(%rip), %xmm3
    movapd %xmm2, %xmm1
    mulsd %xmm3, %xmm1
    movsd .l515_2(%rip), %xmm4
    mulsd %xmm2, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm2, %xmm5
    subsd %xmm5, %xmm4
    movapd %xmm2, %xmm5
    subsd %xmm4, %xmm5
    movsd .l515_3(%rip), %xmm6
    movapd %xmm4, %xmm7
    mulsd %xmm6, %xmm7
    subsd %xmm1, %xmm7
    movsd .l515_4(%rip), %xmm8
    mulsd %xmm8, %xmm4
    subsd %xmm4, %xmm7
    mulsd %xmm5, %xmm6
    addsd %xmm7, %xmm6
    mulsd %xmm8, %xmm5
    subsd %xmm5, %xmm6
    mulsd .l515_5(%rip), %xmm2
    mulsd %xmm3, %xmm0
    addsd %xmm2, %xmm0
    addsd %xmm6, %xmm0
    addsd %xmm1, %xmm0
    addq $8, %rsp
    retq
.l515_0:
    pxor %xmm0, %xmm0
    movdqa %xmm2, %xmm1
    cmpltsd %xmm0, %xmm1
    movsd .l515_6(%rip), %xmm3
    andpd %xmm1, %xmm3
    andnpd %xmm2, %xmm1
    orpd %xmm3, %xmm1
    cmpeqsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    andnpd %xmm1, %xmm3
    movsd .l515_7(%rip), %xmm0
    andpd %xmm2, %xmm0
    orpd %xmm3, %xmm0
    retq
    .section .rodata
.l515_1:
    .quad 0x3ff71547652b82fe
.l515_2:
    .quad 0x41a0000002000000
.l515_3:
    .quad 0x3ff7154768000000
.l515_4:
    .quad 0x3e46a3e810000000
.l515_5:
    .quad 0x3c7777d0ffda0d24
    .balign 8
.l515_6:
    .quad 0x7ff8000000000000
.l515_7:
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
    je .l516_0
    pushq %rax
    xorpd %xmm1, %xmm1
    movapd %xmm2, %xmm0
    callq __lasm_log
    movapd %xmm0, %xmm2
    movapd %xmm1, %xmm0
    movsd .l516_1(%rip), %xmm3
    movapd %xmm2, %xmm1
    mulsd %xmm3, %xmm1
    movsd .l516_2(%rip), %xmm4
    mulsd %xmm2, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm2, %xmm5
    subsd %xmm5, %xmm4
    movapd %xmm2, %xmm5
    subsd %xmm4, %xmm5
    movsd .l516_3(%rip), %xmm6
    movapd %xmm4, %xmm7
    mulsd %xmm6, %xmm7
    subsd %xmm1, %xmm7
    movsd .l516_4(%rip), %xmm8
    mulsd %xmm8, %xmm4
    subsd %xmm4, %xmm7
    mulsd %xmm5, %xmm6
    addsd %xmm7, %xmm6
    mulsd %xmm8, %xmm5
    subsd %xmm5, %xmm6
    mulsd .l516_5(%rip), %xmm2
    mulsd %xmm3, %xmm0
    addsd %xmm2, %xmm0
    addsd %xmm6, %xmm0
    addsd %xmm1, %xmm0
    addq $8, %rsp
    retq
.l516_0:
    pxor %xmm0, %xmm0
    movdqa %xmm2, %xmm1
    cmpltsd %xmm0, %xmm1
    movsd .l516_6(%rip), %xmm3
    andpd %xmm1, %xmm3
    andnpd %xmm2, %xmm1
    orpd %xmm3, %xmm1
    cmpeqsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    andnpd %xmm1, %xmm3
    movsd .l516_7(%rip), %xmm0
    andpd %xmm2, %xmm0
    orpd %xmm3, %xmm0
    retq
    .section .rodata
.l516_1:
    .quad 0x3fdbcb7b1526e50e
.l516_2:
    .quad 0x41a0000002000000
.l516_3:
    .quad 0x3fdbcb7b18000000
.l516_4:
    .quad 0x3e26c8d790000000
.l516_5:
    .quad 0x3c695355baaafad3
    .balign 8
.l516_6:
    .quad 0x7ff8000000000000
.l516_7:
    .quad 0xfff0000000000000
    .balign 4

log1p:
    ucomisd .l517_0(%rip), %xmm0
    je .l517_1
    movapd .l517_2(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l517_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    ja .l517_1
    movsd .l517_4(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jae .l517_5
    pushq %rax
    movsd .l517_6(%rip), %xmm3
    movapd %xmm0, %xmm2
    addsd %xmm3, %xmm2
    movsd .l517_4(%rip), %xmm1
    addsd %xmm2, %xmm1
    subsd %xmm1, %xmm0
    subsd %xmm2, %xmm1
    addsd %xmm3, %xmm1
    addsd %xmm0, %xmm1
    movapd %xmm2, %xmm0
    callq __lasm_log
    addq $8, %rsp
.l517_1:
    retq
.l517_5:
    cmpeqsd .l517_4(%rip), %xmm0
    movq %xmm0, %rax
    andl $1, %eax
    movsd .l517_7(,%rax,8), %xmm0
    retq
    .section .rodata
    .balign 8
.l517_0:
    .quad 0x7ff0000000000000
    .balign 16
.l517_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l517_3:
    .quad 0x3c90000000000000
.l517_4:
    .quad 0xbff0000000000000
.l517_6:
    .quad 0x3ff0000000000000
.l517_7:
    .quad 0x7ff8000000000000, 0xfff0000000000000
    .balign 4

pow:
    pushq %rbx
    subq $32, %rsp
    movapd %xmm1, %xmm5
    movsd .l518_0(%rip), %xmm1
    ucomisd %xmm1, %xmm0
    jne .l518_1
    jnp .l518_2
.l518_1:
    movapd %xmm0, %xmm4
    xorpd %xmm0, %xmm0
    ucomisd %xmm0, %xmm5
    jne .l518_3
    jnp .l518_2
.l518_3:
    ucomisd %xmm5, %xmm4
    jp .l518_4
    movapd .l518_5(%rip), %xmm2
    movapd %xmm4, %xmm0
    andpd %xmm2, %xmm0
    andpd %xmm5, %xmm2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm5, %xmm1
    cmpeqpd %xmm5, %xmm1
    movsd .l518_6(%rip), %xmm3
    xorl %ebx, %ebx
    ucomisd %xmm2, %xmm3
    cmplepd %xmm2, %xmm3
    orpd %xmm1, %xmm3
    movd %xmm3, %eax
    jbe .l518_7
    testb $1, %al
    je .l518_7
    cvttsd2si %xmm5, %rbx
    andb $1, %bl
.l518_7:
    ucomisd .l518_8(%rip), %xmm2
    jb .l518_9
    movsd .l518_0(%rip), %xmm1
    ucomisd %xmm1, %xmm0
    jne .l518_10
    jnp .l518_2
.l518_10:
    xorpd %xmm1, %xmm1
    xorpd %xmm2, %xmm2
    cmpnltpd %xmm5, %xmm2
    movsd .l518_0(%rip), %xmm3
    cmpltpd %xmm0, %xmm3
    xorpd %xmm2, %xmm3
    movd %xmm3, %eax
    testb $1, %al
    je .l518_2
    movsd .l518_8(%rip), %xmm1
    jmp .l518_2
.l518_9:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm4
    jne .l518_11
    jnp .l518_12
.l518_11:
    ucomisd .l518_8(%rip), %xmm0
    jae .l518_12
    ucomisd %xmm4, %xmm1
    seta %cl
    xorb $1, %al
    testb %al, %cl
    jne .l518_13
    movsd .l518_0(%rip), %xmm1
    ucomisd %xmm1, %xmm0
    jne .l518_14
    jnp .l518_15
.l518_14:
    xorpd %xmm1, %xmm1
    ucomisd .l518_16(%rip), %xmm2
    jbe .l518_17
    xorpd %xmm2, %xmm2
    cmpnltpd %xmm5, %xmm2
    movsd .l518_0(%rip), %xmm3
    cmpltpd %xmm0, %xmm3
    xorpd %xmm2, %xmm3
    movd %xmm3, %eax
    testb $1, %al
    je .l518_15
    movsd .l518_8(%rip), %xmm1
    jmp .l518_15
.l518_12:
    cmpnltpd %xmm1, %xmm5
    movapd %xmm4, %xmm0
    cmpeqpd %xmm1, %xmm0
    xorpd %xmm5, %xmm0
    movd %xmm0, %eax
    testb $1, %al
    je .l518_18
    movsd .l518_8(%rip), %xmm1
.l518_18:
    testb %bl, %bl
    je .l518_2
    andpd .l518_5(%rip), %xmm1
    andpd .l518_19(%rip), %xmm4
    orpd %xmm4, %xmm1
    jmp .l518_2
.l518_13:
    movsd .l518_20(%rip), %xmm1
    jmp .l518_2
.l518_17:
    movapd %xmm4, 16(%rsp)
    movapd %xmm5, (%rsp)
    callq __lasm_log
    movsd .l518_21(%rip), %xmm2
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
.l518_15:
    testb %bl, %bl
    jne .l518_22
    movapd %xmm1, %xmm0
    jmp .l518_23
.l518_22:
    movapd .l518_19(%rip), %xmm0
    xorpd %xmm1, %xmm0
.l518_23:
    xorpd %xmm2, %xmm2
    cmpltsd %xmm2, %xmm4
    andpd %xmm4, %xmm0
    andnpd %xmm1, %xmm4
    orpd %xmm0, %xmm4
.l518_24:
    movapd %xmm4, %xmm1
.l518_2:
    movapd %xmm1, %xmm0
    addq $32, %rsp
    popq %rbx
    retq
.l518_4:
    addsd %xmm5, %xmm4
    jmp .l518_24
    .section .rodata
    .balign 8
.l518_0:
    .quad 0x3ff0000000000000
    .balign 16
.l518_5:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l518_6:
    .quad 0x4340000000000000
.l518_8:
    .quad 0x7ff0000000000000
.l518_16:
    .quad 0x4400000000000000
.l518_19:
    .quad 0x8000000000000000, 0x8000000000000000
.l518_20:
    .quad 0x7ff8000000000000
.l518_21:
    .quad 0x41a0000002000000
    .balign 4

cbrt:
    movapd %xmm0, %xmm2
    xorpd %xmm0, %xmm0
    ucomisd %xmm0, %xmm2
    jne .l519_0
    jnp .l519_1
.l519_0:
    movapd .l519_2(%rip), %xmm0
    andpd %xmm2, %xmm0
    movsd .l519_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l519_1
    subq $24, %rsp
    xorpd %xmm1, %xmm1
    movapd %xmm2, (%rsp)
    callq __lasm_log
    movsd .l519_4(%rip), %xmm3
    movapd %xmm0, %xmm2
    mulsd %xmm3, %xmm2
    movsd .l519_5(%rip), %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm0, %xmm5
    subsd %xmm5, %xmm4
    movapd %xmm0, %xmm5
    subsd %xmm4, %xmm5
    movsd .l519_6(%rip), %xmm6
    movapd %xmm4, %xmm7
    mulsd %xmm6, %xmm7
    subsd %xmm2, %xmm7
    movsd .l519_7(%rip), %xmm8
    mulsd %xmm8, %xmm4
    subsd %xmm4, %xmm7
    mulsd %xmm5, %xmm6
    addsd %xmm7, %xmm6
    mulsd %xmm8, %xmm5
    mulsd .l519_8(%rip), %xmm0
    subsd %xmm5, %xmm6
    mulsd %xmm3, %xmm1
    addsd %xmm0, %xmm1
    addsd %xmm6, %xmm1
    movapd %xmm2, %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm2
    addsd %xmm2, %xmm1
    callq __lasm_exp
    andpd .l519_2(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l519_9(%rip), %xmm1
    orpd %xmm1, %xmm0
    addq $24, %rsp
    retq
.l519_1:
    movapd %xmm2, %xmm0
    retq
    .section .rodata
    .balign 16
.l519_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l519_3:
    .quad 0x7ff0000000000000
.l519_4:
    .quad 0x3fd5555555555555
.l519_5:
    .quad 0x41a0000002000000
.l519_6:
    .quad 0x3fd5555558000000
.l519_7:
    .quad 0x3e25555558000000
.l519_8:
    .quad 0x3c75555555555555
.l519_9:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

__lasm_half_exp:
    movsd .l520_0(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movsd .l520_1(%rip), %xmm1
    addsd %xmm1, %xmm2
    roundsd $9, %xmm2, %xmm2
    cvttsd2si %xmm2, %edi
    movsd .l520_2(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd %xmm3, %xmm0
    movsd .l520_3(%rip), %xmm3
    mulsd %xmm2, %xmm3
    movapd %xmm3, %xmm5
    addsd %xmm0, %xmm5
    movapd %xmm5, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm5, %xmm6
    subsd %xmm4, %xmm6
    subsd %xmm6, %xmm0
    subsd %xmm4, %xmm3
    mulsd .l520_4(%rip), %xmm2
    addsd %xmm3, %xmm0
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm3, %xmm0
    movapd %xmm5, %xmm4
    addsd %xmm0, %xmm4
    subsd %xmm4, %xmm5
    addsd %xmm5, %xmm0
    movsd .l520_5(%rip), %xmm2
    mulsd %xmm4, %xmm2
    addsd .l520_6(%rip), %xmm2
    movapd %xmm4, %xmm3
    mulsd %xmm4, %xmm2
    addsd .l520_7(%rip), %xmm2
    mulsd %xmm4, %xmm3
    mulsd %xmm4, %xmm2
    addsd .l520_8(%rip), %xmm2
    mulsd %xmm4, %xmm2
    addsd .l520_9(%rip), %xmm2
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
    movsd .l520_10(%rip), %xmm6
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
.l520_0:
    .quad 0x40471547652b82fe
.l520_1:
    .quad 0x3fe0000000000000
.l520_2:
    .quad 0xbf962e42fee00000
.l520_3:
    .quad 0xbd9a39ef35600000
.l520_4:
    .quad 0xbb993c7673007e5f
.l520_5:
    .quad 0x3f2a01a01a01a01a
.l520_6:
    .quad 0x3f56c16c16c16c17
.l520_7:
    .quad 0x3f81111111111111
.l520_8:
    .quad 0x3fa5555555555555
.l520_9:
    .quad 0x3fc5555555555555
.l520_10:
    .quad 0x41a0000002000000
    .balign 4

sinh:
    subq $24, %rsp
    movapd %xmm0, %xmm3
    movapd .l521_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l521_1(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l521_2
    movsd .l521_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    ja .l521_2
    movsd .l521_4(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l521_5
    movapd %xmm3, %xmm0
    mulsd %xmm3, %xmm0
    movsd .l521_6(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l521_7(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l521_8(%rip), %xmm1
    mulsd %xmm0, %xmm1
    mulsd %xmm3, %xmm0
    addsd .l521_9(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd %xmm1, %xmm3
.l521_2:
    movapd %xmm3, %xmm0
.l521_10:
    addq $24, %rsp
    retq
.l521_5:
    ucomisd .l521_11(%rip), %xmm1
    jbe .l521_12
    ucomisd .l521_13(%rip), %xmm1
    ja .l521_14
    movapd %xmm1, %xmm0
    movapd %xmm3, (%rsp)
    callq __lasm_half_exp
    movapd (%rsp), %xmm3
.l521_14:
    andpd .l521_15(%rip), %xmm3
    andpd .l521_0(%rip), %xmm0
    orpd %xmm3, %xmm0
    jmp .l521_10
.l521_12:
    movapd %xmm1, %xmm0
    movapd %xmm3, (%rsp)
    callq __lasm_expm1
    movsd .l521_16(%rip), %xmm2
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
    movsd .l521_17(%rip), %xmm6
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
    mulsd .l521_18(%rip), %xmm0
    andpd .l521_0(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l521_15(%rip), %xmm1
    orpd %xmm1, %xmm0
    jmp .l521_10
    .section .rodata
    .balign 16
.l521_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l521_1:
    .quad 0x7ff0000000000000
.l521_3:
    .quad 0x3e30000000000000
.l521_4:
    .quad 0x3f947ae147ae147b
.l521_6:
    .quad 0x3ec71de3a556c734
.l521_7:
    .quad 0x3f2a01a01a01a01a
.l521_8:
    .quad 0x3f81111111111111
.l521_9:
    .quad 0x3fc5555555555555
.l521_11:
    .quad 0x4044000000000000
.l521_13:
    .quad 0x4086380000000000
.l521_15:
    .quad 0x8000000000000000, 0x8000000000000000
.l521_16:
    .quad 0x3ff0000000000000
.l521_17:
    .quad 0x41a0000002000000
.l521_18:
    .quad 0x3fe0000000000000
    .balign 4

cosh:
    movapd %xmm0, %xmm1
    andpd .l522_0(%rip), %xmm1
    movsd .l522_1(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l522_2
    ucomisd .l522_3(%rip), %xmm1
    jbe .l522_4
    ucomisd .l522_5(%rip), %xmm1
    ja .l522_6
    movapd %xmm1, %xmm0
    jmp __lasm_half_exp
.l522_2:
    movapd %xmm1, %xmm0
    retq
.l522_4:
    movsd .l522_7(%rip), %xmm0
    mulsd %xmm1, %xmm0
    movsd .l522_8(%rip), %xmm2
    addsd %xmm2, %xmm0
    roundsd $9, %xmm0, %xmm0
    cvttsd2si %xmm0, %eax
    movsd .l522_9(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd %xmm1, %xmm3
    movsd .l522_10(%rip), %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm4, %xmm1
    addsd %xmm3, %xmm1
    movapd %xmm1, %xmm5
    subsd %xmm3, %xmm5
    subsd %xmm5, %xmm4
    subsd %xmm1, %xmm5
    addsd %xmm3, %xmm5
    mulsd .l522_11(%rip), %xmm0
    addsd %xmm4, %xmm5
    xorpd %xmm3, %xmm3
    addsd %xmm0, %xmm3
    addsd %xmm5, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    movsd .l522_12(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l522_13(%rip), %xmm3
    movapd %xmm0, %xmm4
    mulsd %xmm0, %xmm3
    addsd .l522_14(%rip), %xmm3
    mulsd %xmm0, %xmm4
    mulsd %xmm0, %xmm3
    addsd .l522_15(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l522_16(%rip), %xmm3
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
    movsd .l522_17(%rip), %xmm1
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
    movsd .l522_18(%rip), %xmm4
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
.l522_6:
    retq
    .section .rodata
    .balign 16
.l522_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l522_1:
    .quad 0x7ff0000000000000
.l522_3:
    .quad 0x4044000000000000
.l522_5:
    .quad 0x4086380000000000
.l522_7:
    .quad 0x40471547652b82fe
.l522_8:
    .quad 0x3fe0000000000000
.l522_9:
    .quad 0xbf962e42fee00000
.l522_10:
    .quad 0xbd9a39ef35600000
.l522_11:
    .quad 0xbb993c7673007e5f
.l522_12:
    .quad 0x3f2a01a01a01a01a
.l522_13:
    .quad 0x3f56c16c16c16c17
.l522_14:
    .quad 0x3f81111111111111
.l522_15:
    .quad 0x3fa5555555555555
.l522_16:
    .quad 0x3fc5555555555555
.l522_17:
    .quad 0x41a0000002000000
.l522_18:
    .quad 0x3ff0000000000000
    .balign 4

tanh:
    movapd %xmm0, %xmm3
    movapd .l523_0(%rip), %xmm0
    andpd %xmm3, %xmm0
    movsd .l523_1(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l523_2
    movsd .l523_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    ja .l523_4
    ucomisd .l523_5(%rip), %xmm0
    ja .l523_6
    movsd .l523_7(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l523_8
    movapd %xmm3, %xmm0
    mulsd %xmm3, %xmm0
    movsd .l523_9(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l523_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l523_11(%rip), %xmm2
    subsd %xmm1, %xmm2
    mulsd %xmm0, %xmm2
    mulsd %xmm3, %xmm0
    movsd .l523_12(%rip), %xmm1
    subsd %xmm2, %xmm1
    mulsd %xmm0, %xmm1
    subsd %xmm1, %xmm3
    jmp .l523_4
.l523_2:
    ucomisd %xmm3, %xmm3
    jp .l523_4
.l523_6:
    andpd .l523_13(%rip), %xmm3
    orpd .l523_14(%rip), %xmm3
.l523_4:
    movapd %xmm3, %xmm0
    retq
.l523_8:
    subq $24, %rsp
    addsd %xmm0, %xmm0
    movapd %xmm3, (%rsp)
    callq __lasm_expm1
    movsd .l523_15(%rip), %xmm3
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
    movsd .l523_16(%rip), %xmm6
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
    andpd .l523_0(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l523_13(%rip), %xmm1
    orpd %xmm1, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l523_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l523_1:
    .quad 0x7ff0000000000000
.l523_3:
    .quad 0x3e30000000000000
.l523_5:
    .quad 0x4036000000000000
.l523_7:
    .quad 0x3f847ae147ae147b
.l523_9:
    .quad 0xbf9664f4882c10fa
.l523_10:
    .quad 0x3faba1ba1ba1ba1c
.l523_11:
    .quad 0x3fc1111111111111
.l523_12:
    .quad 0x3fd5555555555555
.l523_13:
    .quad 0x8000000000000000, 0x8000000000000000
.l523_14:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l523_15:
    .quad 0x4000000000000000
.l523_16:
    .quad 0x41a0000002000000
    .balign 4

asinh:
    subq $24, %rsp
    movapd %xmm0, %xmm4
    movapd .l524_0(%rip), %xmm0
    andpd %xmm4, %xmm0
    movsd .l524_1(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l524_2
    movsd .l524_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    ja .l524_2
    ucomisd .l524_4(%rip), %xmm0
    jbe .l524_5
    xorpd %xmm1, %xmm1
    movapd %xmm4, (%rsp)
    callq __lasm_log
    movsd .l524_6(%rip), %xmm2
    movapd %xmm0, %xmm3
    addsd %xmm2, %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm3, %xmm5
    subsd %xmm4, %xmm5
    subsd %xmm5, %xmm0
    subsd %xmm4, %xmm2
    addsd %xmm2, %xmm0
    addsd .l524_7(%rip), %xmm1
    addsd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    jmp .l524_8
.l524_5:
    movsd .l524_9(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    movapd %xmm4, %xmm1
    mulsd %xmm4, %xmm1
    jbe .l524_10
    movapd %xmm1, %xmm0
    mulsd %xmm4, %xmm0
    movsd .l524_11(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd .l524_12(%rip), %xmm2
    mulsd %xmm1, %xmm2
    movsd .l524_13(%rip), %xmm3
    subsd %xmm2, %xmm3
    mulsd %xmm1, %xmm3
    movsd .l524_14(%rip), %xmm1
    subsd %xmm3, %xmm1
    mulsd %xmm0, %xmm1
    subsd %xmm1, %xmm4
.l524_2:
    movapd %xmm4, %xmm0
    jmp .l524_15
.l524_10:
    movapd %xmm4, (%rsp)
    movsd .l524_16(%rip), %xmm2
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
    movsd .l524_17(%rip), %xmm4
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
    jne .l524_18
    jnp .l524_19
.l524_18:
    xorps %xmm1, %xmm1
    sqrtsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l524_16(%rip), %xmm5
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
.l524_19:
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
.l524_8:
    andpd .l524_0(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l524_20(%rip), %xmm1
    orpd %xmm1, %xmm0
.l524_15:
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l524_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l524_1:
    .quad 0x7ff0000000000000
.l524_3:
    .quad 0x3e30000000000000
.l524_4:
    .quad 0x41b0000000000000
.l524_6:
    .quad 0x3fe62e42fefa39ef
.l524_7:
    .quad 0x3c7abc9e3b39803f
.l524_9:
    .quad 0x3f847ae147ae147b
.l524_11:
    .quad 0xbf9f1c71c71c71c7
.l524_12:
    .quad 0x3fa6db6db6db6db7
.l524_13:
    .quad 0x3fb3333333333333
.l524_14:
    .quad 0x3fc5555555555555
.l524_16:
    .quad 0x41a0000002000000
.l524_17:
    .quad 0x3ff0000000000000
.l524_20:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

acosh:
    pushq %rax
    ucomisd .l525_0(%rip), %xmm0
    jae .l525_1
    movapd %xmm0, %xmm1
    cmpunordsd %xmm0, %xmm1
    andpd %xmm1, %xmm0
    movsd .l525_2(%rip), %xmm2
    andnpd %xmm2, %xmm1
    orpd %xmm0, %xmm1
    jmp .l525_3
.l525_1:
    movsd .l525_4(%rip), %xmm1
    ucomisd %xmm1, %xmm0
    jae .l525_3
    ucomisd .l525_5(%rip), %xmm0
    jbe .l525_6
    xorpd %xmm1, %xmm1
    callq __lasm_log
    movsd .l525_7(%rip), %xmm2
    movapd %xmm0, %xmm3
    addsd %xmm2, %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm3, %xmm5
    subsd %xmm4, %xmm5
    subsd %xmm5, %xmm0
    subsd %xmm4, %xmm2
    addsd %xmm0, %xmm2
    addsd .l525_8(%rip), %xmm1
    addsd %xmm2, %xmm1
    addsd %xmm3, %xmm1
    jmp .l525_3
.l525_6:
    addsd .l525_9(%rip), %xmm0
    movapd %xmm0, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l525_10(%rip), %xmm1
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
    jne .l525_11
    jnp .l525_12
.l525_11:
    xorps %xmm3, %xmm3
    sqrtsd %xmm2, %xmm3
    movapd %xmm3, %xmm4
    mulsd %xmm3, %xmm4
    movsd .l525_10(%rip), %xmm5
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
.l525_12:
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
    movsd .l525_0(%rip), %xmm4
    movapd %xmm2, %xmm0
    addsd %xmm4, %xmm0
    movsd .l525_9(%rip), %xmm1
    addsd %xmm0, %xmm1
    subsd %xmm1, %xmm2
    subsd %xmm0, %xmm1
    addsd %xmm4, %xmm1
    addsd %xmm2, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_log
    movapd %xmm0, %xmm1
.l525_3:
    movapd %xmm1, %xmm0
    popq %rax
    retq
    .section .rodata
    .balign 8
.l525_0:
    .quad 0x3ff0000000000000
.l525_2:
    .quad 0x7ff8000000000000
.l525_4:
    .quad 0x7ff0000000000000
.l525_5:
    .quad 0x41b0000000000000
.l525_7:
    .quad 0x3fe62e42fefa39ef
.l525_8:
    .quad 0x3c7abc9e3b39803f
.l525_9:
    .quad 0xbff0000000000000
.l525_10:
    .quad 0x41a0000002000000
    .balign 4

atanh:
    movapd %xmm0, %xmm2
    movapd .l526_0(%rip), %xmm5
    andpd %xmm0, %xmm5
    movsd .l526_1(%rip), %xmm1
    ucomisd %xmm5, %xmm1
    jbe .l526_2
    movsd .l526_3(%rip), %xmm0
    ucomisd %xmm5, %xmm0
    ja .l526_4
    movsd .l526_5(%rip), %xmm0
    ucomisd %xmm5, %xmm0
    jbe .l526_6
    movapd %xmm2, %xmm0
    mulsd %xmm2, %xmm0
    movsd .l526_7(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l526_8(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l526_9(%rip), %xmm1
    mulsd %xmm0, %xmm1
    mulsd %xmm2, %xmm0
    addsd .l526_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd %xmm1, %xmm2
    jmp .l526_4
.l526_2:
    ucomisd .l526_1(%rip), %xmm5
    jne .l526_11
    jp .l526_11
    andpd .l526_12(%rip), %xmm2
    orpd .l526_13(%rip), %xmm2
    jmp .l526_4
.l526_11:
    movapd %xmm2, %xmm0
    cmpunordsd %xmm2, %xmm0
    andpd %xmm0, %xmm2
    movsd .l526_14(%rip), %xmm1
    andnpd %xmm1, %xmm0
    orpd %xmm0, %xmm2
.l526_4:
    movapd %xmm2, %xmm0
    retq
.l526_6:
    subq $24, %rsp
    movapd %xmm2, (%rsp)
    movapd %xmm5, %xmm2
    addsd %xmm1, %xmm2
    movsd .l526_15(%rip), %xmm0
    movapd %xmm2, %xmm4
    addsd %xmm0, %xmm4
    movapd %xmm1, %xmm3
    subsd %xmm5, %xmm3
    movapd %xmm5, %xmm6
    subsd %xmm4, %xmm6
    subsd %xmm2, %xmm4
    addsd %xmm1, %xmm4
    addsd %xmm6, %xmm4
    movapd .l526_12(%rip), %xmm6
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
    movsd .l526_16(%rip), %xmm6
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
    mulsd .l526_17(%rip), %xmm0
    movapd .l526_0(%rip), %xmm1
    andpd %xmm1, %xmm0
    andnpd (%rsp), %xmm1
    orpd %xmm1, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l526_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l526_1:
    .quad 0x3ff0000000000000
.l526_3:
    .quad 0x3e30000000000000
.l526_5:
    .quad 0x3f847ae147ae147b
.l526_7:
    .quad 0x3fbc71c71c71c71c
.l526_8:
    .quad 0x3fc2492492492492
.l526_9:
    .quad 0x3fc999999999999a
.l526_10:
    .quad 0x3fd5555555555555
.l526_12:
    .quad 0x8000000000000000, 0x8000000000000000
.l526_13:
    .quad 0x7ff0000000000000, 0x7ff0000000000000
.l526_14:
    .quad 0x7ff8000000000000
.l526_15:
    .quad 0xbff0000000000000
.l526_16:
    .quad 0x41a0000002000000
.l526_17:
    .quad 0x3fe0000000000000
    .balign 4

__lasm_quarters:
    movapd .l527_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l527_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jae .l527_2
    movsd .l527_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l527_4
    movsd .l527_5(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l527_6(%rip), %xmm1
    roundsd $9, %xmm1, %xmm3
    movsd .l527_7(%rip), %xmm2
    mulsd %xmm3, %xmm2
    addsd %xmm0, %xmm2
    movsd .l527_8(%rip), %xmm0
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
    movsd .l527_9(%rip), %xmm2
    mulsd %xmm3, %xmm2
    movsd .l527_10(%rip), %xmm4
    mulsd %xmm3, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm3, %xmm5
    subsd %xmm5, %xmm4
    cvttsd2si %xmm3, %eax
    subsd %xmm4, %xmm3
    movsd .l527_11(%rip), %xmm5
    movapd %xmm4, %xmm6
    mulsd %xmm5, %xmm6
    subsd %xmm2, %xmm6
    movsd .l527_12(%rip), %xmm7
    mulsd %xmm7, %xmm4
    subsd %xmm4, %xmm6
    mulsd %xmm3, %xmm5
    addsd %xmm6, %xmm5
    mulsd %xmm7, %xmm3
    subsd %xmm3, %xmm5
    movapd %xmm1, %xmm3
    subsd %xmm2, %xmm3
    xorpd .l527_13(%rip), %xmm2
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
    jmp .l527_14
.l527_2:
    movsd %xmm0, (%rdi)
    movq $0, 8(%rdi)
    xorl %eax, %eax
    retq
.l527_4:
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
.l527_15:
    movl $0, %r10d
    cmpq $37, %r9
    ja .l527_16
    movl __lasm_two_over_pi(,%r9,4), %r10d
.l527_16:
    movl %r10d, -40(%rsp,%r8,4)
    incq %r8
    incq %r9
    cmpq $7, %r8
    jne .l527_15
    movl %esi, %r8d
    movl $8, %r9d
    xorl %esi, %esi
.l527_17:
    movl -48(%rsp,%r9,4), %r10d
    imulq %r8, %r10
    addq %r10, %rsi
    movl %esi, -88(%rsp,%r9,4)
    shrq $32, %rsi
    decq %r9
    cmpq $1, %r9
    jne .l527_17
    orq $1048576, %rdx
    movl %esi, -84(%rsp)
    movl $28, %esi
    xorl %r8d, %r8d
.l527_18:
    movl -44(%rsp,%rsi), %r9d
    imulq %rdx, %r9
    movl -88(%rsp,%rsi), %r10d
    addq %r8, %r10
    addq %r9, %r10
    movl %r10d, -88(%rsp,%rsi)
    movq %r10, %r8
    shrq $32, %r8
    addq $-4, %rsi
    jne .l527_18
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
.l527_19:
    leaq (%rax,%rsi), %r8
    cmpq $8, %r8
    jg .l527_20
    leaq (%rax,%rsi), %r9
    addq $-8, %r9
    movl -4(%rdx,%rsi,4), %r8d
    shlq $32, %r8
    testq %r9, %r9
    je .l527_21
    movl (%rdx,%rsi,4), %r9d
    jmp .l527_22
.l527_20:
    xorl %r8d, %r8d
.l527_21:
    xorl %r9d, %r9d
.l527_22:
    movl %r9d, %r9d
    orq %r8, %r9
    shlq %cl, %r9
    shrq $32, %r9
    movl %r9d, -120(%rsp,%rsi,4)
    incq %rsi
    cmpq $5, %rsi
    jne .l527_19
    movl -120(%rsp), %ecx
    movl -116(%rsp), %eax
    testl %eax, %eax
    js .l527_23
    movl %eax, %edx
    jmp .l527_24
.l527_23:
    xorl %edx, %edx
.l527_25:
    notl -116(%rsp,%rdx,4)
    incq %rdx
    cmpq $4, %rdx
    jne .l527_25
    incl %ecx
    movl -116(%rsp), %edx
.l527_24:
    testl %eax, %eax
    movl %edx, %eax
    cvtsi2sd %rax, %xmm3
    setns %dl
    mulsd .l527_26(%rip), %xmm3
    movl -112(%rsp), %eax
    cvtsi2sd %rax, %xmm2
    mulsd .l527_27(%rip), %xmm2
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
    mulsd .l527_28(%rip), %xmm5
    subsd %xmm4, %xmm2
    movl -104(%rsp), %eax
    cvtsi2sd %rax, %xmm6
    addsd %xmm3, %xmm2
    mulsd .l527_29(%rip), %xmm6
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
    movsd .l527_30(%rip), %xmm4
    movapd %xmm3, %xmm1
    mulsd %xmm4, %xmm1
    movsd .l527_10(%rip), %xmm5
    mulsd %xmm3, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm3, %xmm6
    subsd %xmm6, %xmm5
    movapd %xmm3, %xmm6
    subsd %xmm5, %xmm6
    movsd .l527_31(%rip), %xmm7
    movapd %xmm5, %xmm8
    mulsd %xmm7, %xmm8
    subsd %xmm1, %xmm8
    movsd .l527_32(%rip), %xmm9
    mulsd %xmm9, %xmm5
    subsd %xmm5, %xmm8
    mulsd %xmm6, %xmm7
    addsd %xmm8, %xmm7
    mulsd %xmm9, %xmm6
    subsd %xmm6, %xmm7
    mulsd .l527_33(%rip), %xmm3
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
    jne .l527_34
    movapd .l527_13(%rip), %xmm0
    xorpd %xmm0, %xmm3
    xorpd %xmm0, %xmm1
.l527_34:
    movsd %xmm3, (%rdi)
    movsd %xmm1, 8(%rdi)
.l527_14:
    andl $3, %eax
    retq
    .section .rodata
    .balign 16
.l527_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l527_1:
    .quad 0x3fe921fb54442d18
.l527_3:
    .quad 0x4130000000000000
.l527_5:
    .quad 0x3fe45f306dc9c883
.l527_6:
    .quad 0x3fe0000000000000
.l527_7:
    .quad 0xbff921fb54400000
.l527_8:
    .quad 0xbdd0b4611a600000
.l527_9:
    .quad 0x3ba3198a2e037073
.l527_10:
    .quad 0x41a0000002000000
.l527_11:
    .quad 0x3ba3198a30000000
.l527_12:
    .quad 0x39efc8f8d0000000
.l527_13:
    .quad 0x8000000000000000, 0x8000000000000000
.l527_26:
    .quad 0x3df0000000000000
.l527_27:
    .quad 0x3bf0000000000000
.l527_28:
    .quad 0x39f0000000000000
.l527_29:
    .quad 0x37f0000000000000
.l527_30:
    .quad 0x3ff921fb54442d18
.l527_31:
    .quad 0x3ff921fb58000000
.l527_32:
    .quad 0x3e4dde9740000000
.l527_33:
    .quad 0x3c91a62633145c07
    .balign 4

__lasm_sin:
    movapd %xmm0, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l528_0(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l528_1(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l528_2(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l528_3(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l528_4(%rip), %xmm3
    movapd %xmm2, %xmm4
    mulsd %xmm2, %xmm3
    addsd .l528_5(%rip), %xmm3
    mulsd %xmm0, %xmm4
    mulsd %xmm2, %xmm3
    addsd .l528_6(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l528_7(%rip), %xmm3
    mulsd %xmm4, %xmm3
    mulsd .l528_8(%rip), %xmm2
    addsd .l528_9(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd %xmm3, %xmm2
    addsd %xmm2, %xmm0
    retq
    .section .rodata
    .balign 8
.l528_0:
    .quad 0x3ce952c77030ad4a
.l528_1:
    .quad 0xbd6ae7f3e733b81f
.l528_2:
    .quad 0x3de6124613a86d09
.l528_3:
    .quad 0xbe5ae64567f544e4
.l528_4:
    .quad 0x3ec71de3a556c734
.l528_5:
    .quad 0xbf2a01a01a01a01a
.l528_6:
    .quad 0x3f81111111111111
.l528_7:
    .quad 0xbfc5555555555555
.l528_8:
    .quad 0xbfe0000000000000
.l528_9:
    .quad 0x3ff0000000000000
    .balign 4

__lasm_cos:
    movapd %xmm0, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l529_0(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l529_1(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l529_2(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l529_3(%rip), %xmm3
    mulsd %xmm0, %xmm1
    mulsd %xmm2, %xmm3
    addsd .l529_4(%rip), %xmm3
    movapd %xmm2, %xmm0
    mulsd %xmm2, %xmm3
    addsd .l529_5(%rip), %xmm3
    mulsd %xmm2, %xmm0
    mulsd %xmm2, %xmm3
    addsd .l529_6(%rip), %xmm3
    mulsd %xmm0, %xmm3
    mulsd .l529_7(%rip), %xmm2
    movsd .l529_8(%rip), %xmm0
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
.l529_0:
    .quad 0x3d2ae7f3e733b81f
.l529_1:
    .quad 0xbda93974a8c07c9d
.l529_2:
    .quad 0x3e21eed8eff8d898
.l529_3:
    .quad 0xbe927e4fb7789f5c
.l529_4:
    .quad 0x3efa01a01a01a01a
.l529_5:
    .quad 0xbf56c16c16c16c17
.l529_6:
    .quad 0x3fa5555555555555
.l529_7:
    .quad 0xbfe0000000000000
.l529_8:
    .quad 0x3ff0000000000000
    .balign 4

sin:
    movapd .l530_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l530_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l530_2
    movsd .l530_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    ja .l530_4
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
    jne .l530_5
    callq __lasm_sin
    jmp .l530_6
.l530_2:
    movapd %xmm0, %xmm1
    cmpunordsd %xmm0, %xmm1
    andpd %xmm1, %xmm0
    movsd .l530_7(%rip), %xmm2
    andnpd %xmm2, %xmm1
    orpd %xmm1, %xmm0
    retq
.l530_5:
    callq __lasm_cos
.l530_6:
    cmpl $2, %ebx
    jb .l530_8
    xorpd .l530_9(%rip), %xmm0
.l530_8:
    addq $24, %rsp
    popq %rbx
    popq %r14
.l530_4:
    retq
    .section .rodata
    .balign 16
.l530_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l530_1:
    .quad 0x7ff0000000000000
.l530_3:
    .quad 0x3e40000000000000
.l530_7:
    .quad 0x7ff8000000000000
.l530_9:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

cos:
    movapd %xmm0, %xmm1
    movapd .l531_0(%rip), %xmm0
    andpd %xmm1, %xmm0
    movsd .l531_1(%rip), %xmm2
    ucomisd %xmm0, %xmm2
    jbe .l531_2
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
    jne .l531_3
    callq __lasm_cos
    jmp .l531_4
.l531_2:
    movapd %xmm1, %xmm0
    cmpunordsd %xmm1, %xmm0
    andpd %xmm0, %xmm1
    movsd .l531_5(%rip), %xmm2
    andnpd %xmm2, %xmm0
    orpd %xmm1, %xmm0
    retq
.l531_3:
    callq __lasm_sin
.l531_4:
    testb $2, %bpl
    je .l531_6
    xorps .l531_7(%rip), %xmm0
.l531_6:
    addq $24, %rsp
    popq %rbx
    popq %rbp
    retq
    .section .rodata
    .balign 16
.l531_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l531_1:
    .quad 0x7ff0000000000000
.l531_5:
    .quad 0x7ff8000000000000
.l531_7:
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
    movapd .l532_0(%rip), %xmm2
    andpd %xmm0, %xmm2
    movsd .l532_1(%rip), %xmm1
    ucomisd %xmm2, %xmm1
    jbe .l532_2
    leaq 56(%rsp), %r15
    movapd %xmm0, 32(%rsp)
    movq %r15, %rdi
    movapd %xmm2, 16(%rsp)
    callq __lasm_quarters
    movl %eax, %ebp
    movsd .l532_3(%rip), %xmm0
    ucomisd 16(%rsp), %xmm0
    movsd (%r15), %xmm0
    movsd 8(%r15), %xmm1
    ja .l532_4
    movsd %xmm0, 16(%rsp)
    movsd 16(%rsp), %xmm0
    movsd %xmm1, 8(%rsp)
    movsd 8(%rsp), %xmm1
    callq __lasm_sin
    movsd 8(%rsp), %xmm1
    movaps %xmm0, 32(%rsp)
    movsd 16(%rsp), %xmm0
.l532_4:
    callq __lasm_cos
    testb $1, %bpl
    je .l532_5
    movapd %xmm0, %xmm1
    movapd 32(%rsp), %xmm2
    jmp .l532_6
.l532_2:
    movapd %xmm0, %xmm2
    cmpunordsd %xmm0, %xmm2
    andpd %xmm2, %xmm0
    movsd .l532_7(%rip), %xmm1
    andnpd %xmm1, %xmm2
    orpd %xmm0, %xmm2
    movlpd %xmm2, (%rbx)
    movlpd %xmm2, (%r14)
    jmp .l532_8
.l532_5:
    movapd 32(%rsp), %xmm1
    movapd %xmm0, %xmm2
.l532_6:
    movapd .l532_9(%rip), %xmm0
    cmpl $2, %ebp
    jb .l532_10
    xorpd %xmm0, %xmm1
.l532_10:
    movsd %xmm1, (%r14)
    incl %ebp
    testb $2, %bpl
    je .l532_11
    xorpd %xmm0, %xmm2
.l532_11:
    movsd %xmm2, (%rbx)
.l532_8:
    addq $72, %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
    .balign 16
.l532_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l532_1:
    .quad 0x7ff0000000000000
.l532_3:
    .quad 0x3e40000000000000
.l532_7:
    .quad 0x7ff8000000000000
.l532_9:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

tan:
    movapd .l533_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l533_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l533_2
    movsd .l533_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    ja .l533_4
    pushq %rbx
    subq $16, %rsp
    movq %rsp, %rbx
    movq %rbx, %rdi
    callq __lasm_quarters
    movsd (%rbx), %xmm0
    movapd %xmm0, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l533_5(%rip), %xmm1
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
    movsd .l533_6(%rip), %xmm4
    mulsd %xmm2, %xmm4
    addsd .l533_7(%rip), %xmm4
    movapd %xmm0, %xmm6
    mulsd %xmm2, %xmm4
    addsd .l533_8(%rip), %xmm4
    mulsd %xmm2, %xmm6
    mulsd %xmm2, %xmm4
    addsd .l533_9(%rip), %xmm4
    mulsd %xmm2, %xmm4
    addsd .l533_10(%rip), %xmm4
    mulsd %xmm2, %xmm4
    addsd .l533_11(%rip), %xmm4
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
    addsd .l533_12(%rip), %xmm4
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
    movsd .l533_13(%rip), %xmm8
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
    movsd .l533_14(%rip), %xmm8
    mulsd %xmm8, %xmm5
    movapd %xmm4, %xmm6
    addsd %xmm13, %xmm6
    movapd %xmm6, %xmm7
    subsd %xmm13, %xmm7
    movapd %xmm6, %xmm9
    subsd %xmm7, %xmm9
    subsd %xmm9, %xmm13
    movsd .l533_15(%rip), %xmm9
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
    movsd .l533_16(%rip), %xmm10
    mulsd %xmm2, %xmm10
    addsd .l533_17(%rip), %xmm10
    subsd %xmm12, %xmm11
    mulsd %xmm2, %xmm10
    addsd .l533_18(%rip), %xmm10
    addsd %xmm13, %xmm11
    mulsd %xmm2, %xmm10
    addsd %xmm6, %xmm11
    movapd %xmm4, %xmm6
    addsd %xmm11, %xmm6
    subsd %xmm6, %xmm4
    addsd .l533_19(%rip), %xmm10
    addsd %xmm11, %xmm4
    mulsd %xmm2, %xmm10
    addsd .l533_20(%rip), %xmm10
    mulsd %xmm2, %xmm10
    addsd .l533_21(%rip), %xmm10
    mulsd %xmm2, %xmm10
    mulsd %xmm2, %xmm2
    addsd .l533_22(%rip), %xmm10
    mulsd %xmm2, %xmm10
    movsd .l533_23(%rip), %xmm2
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
    jne .l533_24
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
    jmp .l533_25
.l533_2:
    movapd %xmm0, %xmm1
    cmpunordsd %xmm0, %xmm1
    andpd %xmm1, %xmm0
    movsd .l533_26(%rip), %xmm2
    andnpd %xmm2, %xmm1
    orpd %xmm1, %xmm0
    retq
.l533_24:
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
    xorpd .l533_27(%rip), %xmm0
.l533_25:
    addq $16, %rsp
    popq %rbx
.l533_4:
    retq
    .section .rodata
    .balign 16
.l533_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l533_1:
    .quad 0x7ff0000000000000
.l533_3:
    .quad 0x3e40000000000000
.l533_5:
    .quad 0x41a0000002000000
.l533_6:
    .quad 0x3ce952c77030ad4a
.l533_7:
    .quad 0xbd6ae7f3e733b81f
.l533_8:
    .quad 0x3de6124613a86d09
.l533_9:
    .quad 0xbe5ae64567f544e4
.l533_10:
    .quad 0x3ec71de3a556c734
.l533_11:
    .quad 0xbf2a01a01a01a01a
.l533_12:
    .quad 0x3f81111111111111
.l533_13:
    .quad 0xc018000000000000
.l533_14:
    .quad 0xbfe0000000000000
.l533_15:
    .quad 0x3ff0000000000000
.l533_16:
    .quad 0x3d2ae7f3e733b81f
.l533_17:
    .quad 0xbda93974a8c07c9d
.l533_18:
    .quad 0x3e21eed8eff8d898
.l533_19:
    .quad 0xbe927e4fb7789f5c
.l533_20:
    .quad 0x3efa01a01a01a01a
.l533_21:
    .quad 0xbf56c16c16c16c17
.l533_22:
    .quad 0x3fa5555555555555
.l533_23:
    .quad 0xbff0000000000000
.l533_26:
    .quad 0x7ff8000000000000
.l533_27:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

__lasm_atan:
    ucomisd .l534_0(%rip), %xmm0
    jbe .l534_1
    movsd .l534_0(%rip), %xmm4
    movapd %xmm4, %xmm3
    divsd %xmm0, %xmm3
    movapd %xmm3, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l534_2(%rip), %xmm5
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
    jmp .l534_3
.l534_1:
    movapd %xmm0, %xmm2
.l534_3:
    movsd .l534_4(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l534_5(%rip), %xmm3
    cvttsd2si %xmm3, %eax
    testl %eax, %eax
    je .l534_6
    xorps %xmm6, %xmm6
    cvtsi2sd %eax, %xmm6
    mulsd .l534_7(%rip), %xmm6
    movapd .l534_8(%rip), %xmm4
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
    movsd .l534_0(%rip), %xmm1
    movapd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    movsd .l534_9(%rip), %xmm8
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
    movsd .l534_2(%rip), %xmm7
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
.l534_6:
    cltq
    shlq $4, %rax
    ucomisd .l534_0(%rip), %xmm0
    movapd %xmm2, %xmm0
    mulsd %xmm2, %xmm0
    movsd .l534_10(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l534_11(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l534_12(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l534_13(%rip), %xmm3
    movapd %xmm2, %xmm4
    mulsd %xmm0, %xmm3
    addsd .l534_14(%rip), %xmm3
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
    jbe .l534_15
    movapd .l534_8(%rip), %xmm2
    xorpd %xmm0, %xmm2
    movsd .l534_16(%rip), %xmm3
    movsd .l534_17(%rip), %xmm4
    subsd %xmm1, %xmm4
    movapd %xmm3, %xmm1
    subsd %xmm0, %xmm1
    movsd .l534_18(%rip), %xmm0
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
.l534_15:
    retq
    .section .rodata
    .balign 8
.l534_0:
    .quad 0x3ff0000000000000
.l534_2:
    .quad 0x41a0000002000000
.l534_4:
    .quad 0x4030000000000000
.l534_5:
    .quad 0x3fe0000000000000
.l534_7:
    .quad 0x3fb0000000000000
    .balign 16
.l534_8:
    .quad 0x8000000000000000, 0x8000000000000000
.l534_9:
    .quad 0xbff0000000000000
.l534_10:
    .quad 0xbfb745d1745d1746
.l534_11:
    .quad 0x3fbc71c71c71c71c
.l534_12:
    .quad 0xbfc2492492492492
.l534_13:
    .quad 0x3fc999999999999a
.l534_14:
    .quad 0xbfd5555555555555
.l534_16:
    .quad 0x3ff921fb54442d18
.l534_17:
    .quad 0x3c91a62633145c07
.l534_18:
    .quad 0xbff921fb54442d18
    .balign 4

atan:
    movapd %xmm0, %xmm2
    ucomisd %xmm0, %xmm0
    jp .l535_0
    movapd .l535_1(%rip), %xmm0
    andpd %xmm2, %xmm0
    movsd .l535_2(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    ja .l535_0
    ucomisd .l535_3(%rip), %xmm0
    jbe .l535_4
    andpd .l535_5(%rip), %xmm2
    orpd .l535_6(%rip), %xmm2
.l535_0:
    movapd %xmm2, %xmm0
    retq
.l535_4:
    subq $24, %rsp
    xorpd %xmm1, %xmm1
    movapd %xmm2, (%rsp)
    callq __lasm_atan
    andpd .l535_1(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l535_5(%rip), %xmm1
    orpd %xmm1, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l535_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l535_2:
    .quad 0x3e40000000000000
.l535_3:
    .quad 0x43b0000000000000
.l535_5:
    .quad 0x8000000000000000, 0x8000000000000000
.l535_6:
    .quad 0x3ff921fb54442d18, 0x3ff921fb54442d18
    .balign 4

atan2:
    pushq %rbx
    subq $16, %rsp
    movapd %xmm0, %xmm6
    ucomisd %xmm0, %xmm1
    jp .l536_0
    movq %xmm1, %rbx
    xorpd %xmm0, %xmm0
    ucomisd %xmm0, %xmm6
    jne .l536_1
    jp .l536_1
    testq %rbx, %rbx
    jns .l536_2
.l536_3:
    andpd .l536_4(%rip), %xmm6
    orpd .l536_5(%rip), %xmm6
    jmp .l536_2
.l536_1:
    ucomisd %xmm0, %xmm1
    jne .l536_6
    jp .l536_6
    andpd .l536_4(%rip), %xmm6
    orpd .l536_7(%rip), %xmm6
    jmp .l536_2
.l536_6:
    movapd .l536_8(%rip), %xmm0
    movapd %xmm6, %xmm2
    andpd %xmm0, %xmm2
    andpd %xmm1, %xmm0
    ucomisd .l536_9(%rip), %xmm2
    jae .l536_10
    ucomisd .l536_9(%rip), %xmm0
    jae .l536_10
    ucomisd .l536_11(%rip), %xmm2
    ja .l536_12
    ucomisd .l536_11(%rip), %xmm0
    ja .l536_12
    movsd .l536_13(%rip), %xmm3
    ucomisd %xmm2, %xmm3
    ja .l536_14
    ucomisd %xmm0, %xmm3
    jbe .l536_15
.l536_14:
    movsd .l536_11(%rip), %xmm3
    jmp .l536_16
.l536_10:
    movsd .l536_9(%rip), %xmm3
    xorl %eax, %eax
    ucomisd %xmm3, %xmm0
    setb %al
    movapd %xmm3, %xmm0
    cmpnlesd %xmm2, %xmm0
    movsd .l536_17(,%rax,8), %xmm1
    andnpd %xmm1, %xmm0
    movapd %xmm0, %xmm1
    jb .l536_18
    movsd .l536_19(%rip), %xmm1
.l536_18:
    ucomisd %xmm3, %xmm2
    jae .l536_20
    movsd .l536_21(%rip), %xmm1
.l536_20:
    testq %rbx, %rbx
    js .l536_22
    movapd %xmm0, %xmm1
.l536_22:
    andpd .l536_8(%rip), %xmm1
    andpd .l536_4(%rip), %xmm6
    orpd %xmm1, %xmm6
    jmp .l536_2
.l536_12:
    movsd .l536_23(%rip), %xmm3
.l536_16:
    mulsd %xmm3, %xmm2
    mulsd %xmm3, %xmm0
.l536_15:
    movsd .l536_24(%rip), %xmm3
    mulsd %xmm0, %xmm3
    ucomisd %xmm2, %xmm3
    jbe .l536_25
    testq %rbx, %rbx
    js .l536_3
    divsd %xmm1, %xmm6
.l536_2:
    movapd %xmm6, %xmm0
.l536_26:
    addq $16, %rsp
    popq %rbx
    retq
.l536_25:
    movsd .l536_27(%rip), %xmm1
    mulsd %xmm0, %xmm1
    ucomisd %xmm1, %xmm2
    jbe .l536_28
    movsd .l536_29(%rip), %xmm1
    movsd .l536_30(%rip), %xmm0
    jmp .l536_31
.l536_28:
    movapd %xmm2, %xmm1
    divsd %xmm0, %xmm1
    movapd %xmm0, %xmm3
    mulsd %xmm1, %xmm3
    movsd .l536_32(%rip), %xmm4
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
.l536_31:
    testq %rbx, %rbx
    jns .l536_33
    movapd .l536_4(%rip), %xmm2
    xorpd %xmm0, %xmm2
    movsd .l536_21(%rip), %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movsd .l536_34(%rip), %xmm5
    addsd %xmm4, %xmm5
    subsd %xmm5, %xmm2
    subsd %xmm4, %xmm5
    addsd %xmm3, %xmm5
    addsd %xmm2, %xmm5
    movsd .l536_35(%rip), %xmm0
    subsd %xmm1, %xmm0
    addsd %xmm5, %xmm0
    addsd %xmm4, %xmm0
.l536_33:
    andpd .l536_4(%rip), %xmm6
    andpd .l536_8(%rip), %xmm0
    orpd %xmm6, %xmm0
    jmp .l536_26
.l536_0:
    addsd %xmm1, %xmm6
    jmp .l536_2
    .section .rodata
.l536_4:
    .quad 0x8000000000000000, 0x8000000000000000
.l536_5:
    .quad 0x400921fb54442d18, 0x400921fb54442d18
.l536_7:
    .quad 0x3ff921fb54442d18, 0x3ff921fb54442d18
    .balign 16
.l536_8:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l536_9:
    .quad 0x7ff0000000000000
.l536_11:
    .quad 0x5f30000000000000
.l536_13:
    .quad 0x26f0000000000000
.l536_17:
    .quad 0x3fe921fb54442d18, 0x3ff921fb54442d18
.l536_19:
    .quad 0x4002d97c7f3321d2
.l536_21:
    .quad 0x400921fb54442d18
.l536_23:
    .quad 0x1a70000000000000
.l536_24:
    .quad 0x3c30000000000000
.l536_27:
    .quad 0x43b0000000000000
.l536_29:
    .quad 0x3c91a62633145c07
.l536_30:
    .quad 0x3ff921fb54442d18
.l536_32:
    .quad 0x41a0000002000000
.l536_34:
    .quad 0xc00921fb54442d18
.l536_35:
    .quad 0x3ca1a62633145c07
    .balign 4

asin:
    movapd %xmm0, %xmm8
    movapd .l537_0(%rip), %xmm2
    andpd %xmm0, %xmm2
    movsd .l537_1(%rip), %xmm1
    ucomisd %xmm2, %xmm1
    jae .l537_2
    movapd %xmm8, %xmm0
    cmpunordsd %xmm8, %xmm0
    andpd %xmm0, %xmm8
    movsd .l537_3(%rip), %xmm1
    andnpd %xmm1, %xmm0
    orpd %xmm0, %xmm8
    jmp .l537_4
.l537_2:
    movsd .l537_5(%rip), %xmm0
    ucomisd %xmm2, %xmm0
    jbe .l537_6
.l537_4:
    movapd %xmm8, %xmm0
    retq
.l537_6:
    movapd %xmm8, %xmm3
    mulsd %xmm8, %xmm3
    movsd .l537_7(%rip), %xmm0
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
    xorpd .l537_8(%rip), %xmm3
    movsd .l537_9(%rip), %xmm5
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
    jne .l537_10
    jnp .l537_11
.l537_10:
    xorps %xmm1, %xmm1
    sqrtsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l537_7(%rip), %xmm5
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
.l537_11:
    subq $24, %rsp
    movsd .l537_12(%rip), %xmm1
    mulsd %xmm3, %xmm1
    ucomisd %xmm1, %xmm2
    jbe .l537_13
    movsd .l537_14(%rip), %xmm0
    jmp .l537_15
.l537_13:
    movapd %xmm2, %xmm1
    divsd %xmm3, %xmm1
    movapd %xmm3, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l537_7(%rip), %xmm5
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
.l537_15:
    andpd .l537_8(%rip), %xmm8
    andpd .l537_0(%rip), %xmm0
    orpd %xmm8, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l537_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l537_1:
    .quad 0x3ff0000000000000
.l537_3:
    .quad 0x7ff8000000000000
.l537_5:
    .quad 0x3e40000000000000
.l537_7:
    .quad 0x41a0000002000000
.l537_8:
    .quad 0x8000000000000000, 0x8000000000000000
.l537_9:
    .quad 0xbff0000000000000
.l537_12:
    .quad 0x43b0000000000000
.l537_14:
    .quad 0x3ff921fb54442d18
    .balign 4

acos:
    subq $24, %rsp
    movapd %xmm0, %xmm10
    movapd .l538_0(%rip), %xmm0
    andpd %xmm10, %xmm0
    movsd .l538_1(%rip), %xmm5
    ucomisd %xmm0, %xmm5
    jae .l538_2
    movapd %xmm10, %xmm0
    cmpunordsd %xmm10, %xmm0
    andpd %xmm0, %xmm10
    movsd .l538_3(%rip), %xmm1
    andnpd %xmm1, %xmm0
    orpd %xmm10, %xmm0
    jmp .l538_4
.l538_2:
    movsd .l538_5(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l538_6
    movsd .l538_7(%rip), %xmm0
    jmp .l538_4
.l538_6:
    ucomisd .l538_8(%rip), %xmm0
    jbe .l538_9
    movapd .l538_10(%rip), %xmm4
    xorpd %xmm0, %xmm4
    movapd %xmm5, %xmm2
    subsd %xmm0, %xmm2
    movsd .l538_11(%rip), %xmm1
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
    movsd .l538_12(%rip), %xmm5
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
    jmp .l538_13
.l538_9:
    movapd %xmm10, %xmm1
    mulsd %xmm10, %xmm1
    movsd .l538_12(%rip), %xmm2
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
    xorpd .l538_10(%rip), %xmm1
    movsd .l538_11(%rip), %xmm4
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
.l538_13:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm3
    jne .l538_14
    jnp .l538_15
.l538_14:
    xorps %xmm1, %xmm1
    sqrtsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l538_12(%rip), %xmm5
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
.l538_15:
    movsd .l538_16(%rip), %xmm1
    mulsd %xmm0, %xmm1
    ucomisd %xmm1, %xmm3
    jbe .l538_17
    movsd .l538_18(%rip), %xmm1
    movsd .l538_7(%rip), %xmm0
    jmp .l538_19
.l538_17:
    movapd %xmm3, %xmm1
    divsd %xmm0, %xmm1
    movapd %xmm0, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l538_12(%rip), %xmm5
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
    movsd .l538_20(%rip), %xmm3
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
.l538_19:
    xorpd %xmm2, %xmm2
    ucomisd %xmm10, %xmm2
    jbe .l538_4
    movapd .l538_10(%rip), %xmm2
    xorpd %xmm0, %xmm2
    movsd .l538_21(%rip), %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movsd .l538_22(%rip), %xmm5
    addsd %xmm4, %xmm5
    subsd %xmm5, %xmm2
    subsd %xmm4, %xmm5
    addsd %xmm3, %xmm5
    addsd %xmm2, %xmm5
    movsd .l538_23(%rip), %xmm0
    subsd %xmm1, %xmm0
    addsd %xmm5, %xmm0
    addsd %xmm4, %xmm0
.l538_4:
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l538_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l538_1:
    .quad 0x3ff0000000000000
.l538_3:
    .quad 0x7ff8000000000000
.l538_5:
    .quad 0x3c30000000000000
.l538_7:
    .quad 0x3ff921fb54442d18
.l538_8:
    .quad 0x3fe0000000000000
.l538_10:
    .quad 0x8000000000000000, 0x8000000000000000
.l538_11:
    .quad 0xbff0000000000000
.l538_12:
    .quad 0x41a0000002000000
.l538_16:
    .quad 0x43b0000000000000
.l538_18:
    .quad 0x3c91a62633145c07
.l538_20:
    .quad 0x8000000000000000
.l538_21:
    .quad 0x400921fb54442d18
.l538_22:
    .quad 0xc00921fb54442d18
.l538_23:
    .quad 0x3ca1a62633145c07
    .balign 4

hypot:
    movapd %xmm0, %xmm2
    movapd .l539_0(%rip), %xmm4
    movapd %xmm0, %xmm3
    andpd %xmm4, %xmm3
    movsd .l539_1(%rip), %xmm0
    ucomisd %xmm0, %xmm3
    jae .l539_2
    andpd %xmm1, %xmm4
    ucomisd .l539_1(%rip), %xmm4
    jae .l539_2
    ucomisd %xmm1, %xmm2
    jp .l539_3
    movapd %xmm3, %xmm1
    minsd %xmm4, %xmm1
    movapd %xmm4, %xmm2
    maxsd %xmm3, %xmm2
    movsd .l539_4(%rip), %xmm0
    mulsd %xmm2, %xmm0
    ucomisd %xmm1, %xmm0
    jae .l539_3
    ucomisd .l539_5(%rip), %xmm2
    jbe .l539_6
    movsd .l539_7(%rip), %xmm0
    mulsd %xmm0, %xmm2
    mulsd %xmm0, %xmm1
    movsd .l539_8(%rip), %xmm0
    jmp .l539_9
.l539_3:
    addsd %xmm4, %xmm3
    movapd %xmm3, %xmm0
    retq
.l539_6:
    movsd .l539_10(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l539_11
    movsd .l539_8(%rip), %xmm0
    mulsd %xmm0, %xmm2
    mulsd %xmm0, %xmm1
    movsd .l539_7(%rip), %xmm0
    jmp .l539_9
.l539_11:
    movsd .l539_12(%rip), %xmm0
.l539_9:
    movapd %xmm2, %xmm3
    mulsd %xmm2, %xmm3
    movsd .l539_13(%rip), %xmm4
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
    jne .l539_14
    jnp .l539_15
.l539_14:
    subsd %xmm1, %xmm4
    addsd %xmm4, %xmm2
    xorps %xmm3, %xmm3
    sqrtsd %xmm1, %xmm3
    movapd %xmm3, %xmm4
    mulsd %xmm3, %xmm4
    movsd .l539_13(%rip), %xmm5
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
.l539_15:
    mulsd %xmm1, %xmm0
.l539_2:
    retq
    .section .rodata
    .balign 16
.l539_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l539_1:
    .quad 0x7ff0000000000000
.l539_4:
    .quad 0x3c30000000000000
.l539_5:
    .quad 0x5f30000000000000
.l539_7:
    .quad 0x1a70000000000000
.l539_8:
    .quad 0x6570000000000000
.l539_10:
    .quad 0x26f0000000000000
.l539_12:
    .quad 0x3ff0000000000000
.l539_13:
    .quad 0x41a0000002000000
    .balign 4

hypotf:
    cvtss2sd %xmm0, %xmm2
    movaps .l540_0(%rip), %xmm3
    andps %xmm2, %xmm3
    movss .l540_1(%rip), %xmm0
    ucomisd .l540_2(%rip), %xmm3
    jb .l540_3
.l540_4:
    retq
.l540_3:
    cvtss2sd %xmm1, %xmm1
    movaps .l540_0(%rip), %xmm3
    andps %xmm1, %xmm3
    ucomisd .l540_2(%rip), %xmm3
    jae .l540_4
    mulsd %xmm2, %xmm2
    mulsd %xmm1, %xmm1
    addsd %xmm2, %xmm1
    xorps %xmm0, %xmm0
    sqrtsd %xmm1, %xmm0
    cvtsd2ss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 16
.l540_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 4
.l540_1:
    .long 0x7f800000
    .balign 8
.l540_2:
    .quad 0x7ff0000000000000
    .balign 4

fmod:
    movapd %xmm0, %xmm4
    ucomisd %xmm1, %xmm0
    jp .l541_0
    movapd .l541_1(%rip), %xmm2
    andpd %xmm4, %xmm2
    ucomisd .l541_2(%rip), %xmm2
    movsd .l541_3(%rip), %xmm0
    jae .l541_4
    xorpd %xmm3, %xmm3
    ucomisd %xmm3, %xmm1
    jne .l541_5
    jnp .l541_4
.l541_5:
    andpd .l541_1(%rip), %xmm1
    movsd .l541_2(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l541_6
    movq %xmm2, %rax
    movq %xmm1, %rdx
    cmpq %rax, %rdx
    ja .l541_6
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
.l541_7:
    cmpq %rsi, %r9
    jae .l541_8
    decl %ecx
    leaq -1(,%rax,2), %r9
    addq %rax, %rax
    jmp .l541_7
.l541_8:
    andq %rsi, %rdx
    testl %r8d, %r8d
    je .l541_9
    addq %rdx, %rsi
    incq %rsi
    jmp .l541_10
.l541_9:
    leaq (%rdx,%rdx), %rsi
    decl %edi
    shrq $51, %rdx
    movq %rsi, %rdx
    je .l541_9
.l541_10:
    cmpl %ecx, %edi
    jle .l541_11
.l541_6:
    movapd %xmm4, %xmm0
    retq
.l541_11:
    subq $24, %rsp
    xorl %edx, %edx
    cmpq %rsi, %rax
    cmovaeq %rsi, %rdx
    subq %rdx, %rax
    movl %edi, %edx
    subl %ecx, %edx
    movaps %xmm4, (%rsp)
    je .l541_12
.l541_13:
    addq %rax, %rax
    cmpq %rsi, %rax
    jb .l541_14
    movq %rsi, %rcx
    jmp .l541_15
.l541_14:
    xorl %ecx, %ecx
.l541_15:
    subq %rcx, %rax
    incl %edx
    jne .l541_13
.l541_12:
    movq %rax, %xmm0
    punpckldq .l541_16(%rip), %xmm0
    subpd .l541_17(%rip), %xmm0
    haddpd %xmm0, %xmm0
    addl $-1075, %edi
    callq scalbn
    movapd (%rsp), %xmm1
    andpd .l541_18(%rip), %xmm1
    orpd .l541_19(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movapd %xmm1, %xmm0
    addq $24, %rsp
.l541_4:
    retq
.l541_0:
    addsd %xmm1, %xmm4
    jmp .l541_6
    .section .rodata
    .balign 16
.l541_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l541_2:
    .quad 0x7ff0000000000000
.l541_3:
    .quad 0x7ff8000000000000
.l541_16:
    .long 1127219200, 1160773632, 0, 0
.l541_17:
    .quad 0x4330000000000000, 0x4530000000000000
.l541_18:
    .quad 0x8000000000000000, 0x8000000000000000
.l541_19:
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
    jp .l542_0
    movapd .l542_1(%rip), %xmm2
    movapd %xmm5, %xmm4
    andpd %xmm2, %xmm4
    xorl %r15d, %r15d
    ucomisd .l542_2(%rip), %xmm4
    movsd .l542_3(%rip), %xmm0
    jae .l542_4
    xorpd %xmm3, %xmm3
    ucomisd %xmm3, %xmm1
    jne .l542_5
    jnp .l542_4
.l542_5:
    andpd %xmm1, %xmm2
    movsd .l542_2(%rip), %xmm0
    ucomisd %xmm2, %xmm0
    jbe .l542_6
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
.l542_7:
    cmpq %rcx, %r9
    jae .l542_8
    decl %edx
    leaq -1(,%rax,2), %r9
    addq %rax, %rax
    jmp .l542_7
.l542_8:
    andq %rcx, %rsi
    testl %r8d, %r8d
    je .l542_9
    addq %rsi, %rcx
    incq %rcx
    jmp .l542_10
.l542_9:
    leaq (%rsi,%rsi), %rcx
    decl %edi
    shrq $51, %rsi
    movq %rcx, %rsi
    je .l542_9
.l542_10:
    cmpl %edx, %edi
    jle .l542_11
    movapd %xmm4, %xmm0
    addsd %xmm4, %xmm0
    ucomisd %xmm2, %xmm0
    jbe .l542_6
    incl %edx
    cmpl %edi, %edx
    jl .l542_6
    andpd .l542_12(%rip), %xmm5
    orpd .l542_13(%rip), %xmm5
    subsd %xmm2, %xmm4
    mulsd %xmm5, %xmm4
    movl $1, %r15d
    movapd %xmm4, %xmm0
    jmp .l542_4
.l542_11:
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
    je .l542_14
.l542_15:
    addq %rax, %rax
    xorl %esi, %esi
    cmpq %rcx, %rax
    setae %sil
    leal (%rsi,%r15,2), %r15d
    movl $0, %edx
    cmovaeq %rcx, %rdx
    subq %rdx, %rax
    incl %r8d
    jne .l542_15
.l542_14:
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
    punpckldq .l542_16(%rip), %xmm0
    subpd .l542_17(%rip), %xmm0
    haddpd %xmm0, %xmm0
    addl $-1075, %edi
    callq scalbn
    movzbl %bpl, %eax
    movapd .l542_12(%rip), %xmm1
    movapd 16(%rsp), %xmm2
    andpd %xmm1, %xmm2
    orpd .l542_13(%rip), %xmm2
    testb %bpl, %bpl
    je .l542_18
    xorpd %xmm1, %xmm0
.l542_18:
    movaps (%rsp), %xmm1
    addl %eax, %r15d
    mulsd %xmm0, %xmm2
    andl $7, %r15d
    movapd %xmm2, %xmm0
    jmp .l542_4
.l542_0:
    addsd %xmm1, %xmm5
    xorl %r15d, %r15d
.l542_6:
    movapd %xmm5, %xmm0
.l542_4:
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
.l542_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l542_2:
    .quad 0x7ff0000000000000
.l542_3:
    .quad 0x7ff8000000000000
.l542_12:
    .quad 0x8000000000000000, 0x8000000000000000
.l542_13:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l542_16:
    .long 1127219200, 1160773632, 0, 0
.l542_17:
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
    jne .l545_0
    jp .l545_0
.l545_1:
    retq
.l545_0:
    movapd .l545_2(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l545_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l545_1
    movsd .l545_4(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l545_5
    mulsd .l545_6(%rip), %xmm0
.l545_5:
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
.l545_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l545_3:
    .quad 0x7ff0000000000000
.l545_4:
    .quad 0x0010000000000000
.l545_6:
    .quad 0x4350000000000000
    .balign 4

frexpf:
    movl $0, (%rdi)
    xorps %xmm1, %xmm1
    ucomiss %xmm1, %xmm0
    jne .l546_0
    jp .l546_0
.l546_1:
    retq
.l546_0:
    cvtss2sd %xmm0, %xmm2
    movaps .l546_2(%rip), %xmm1
    andps %xmm2, %xmm1
    movsd .l546_3(%rip), %xmm3
    ucomisd %xmm1, %xmm3
    jbe .l546_1
    movsd .l546_4(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l546_5
    mulsd .l546_6(%rip), %xmm2
.l546_5:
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
.l546_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l546_3:
    .quad 0x7ff0000000000000
.l546_4:
    .quad 0x0010000000000000
.l546_6:
    .quad 0x4350000000000000
    .balign 4

ilogb:
    movl $-2147483648, %eax
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jne .l547_0
    jp .l547_0
    retq
.l547_0:
    movapd .l547_1(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l547_2(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l547_3
    movsd .l547_4(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l547_5
    mulsd .l547_6(%rip), %xmm0
.l547_5:
    movq %xmm0, %rax
    shrq $52, %rax
    andl $2047, %eax
    leal -1077(%rax), %ecx
    addl $-1023, %eax
    ucomisd %xmm1, %xmm2
    cmoval %ecx, %eax
    retq
.l547_3:
    xorl %eax, %eax
    ucomisd %xmm0, %xmm0
    setp %al
    addl $2147483647, %eax
    retq
    .section .rodata
    .balign 16
.l547_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l547_2:
    .quad 0x7ff0000000000000
.l547_4:
    .quad 0x0010000000000000
.l547_6:
    .quad 0x4350000000000000
    .balign 4

ilogbf:
    movl $-2147483648, %eax
    xorps %xmm1, %xmm1
    ucomiss %xmm1, %xmm0
    jne .l548_0
    jp .l548_0
    retq
.l548_0:
    cvtss2sd %xmm0, %xmm2
    movaps .l548_1(%rip), %xmm1
    andps %xmm2, %xmm1
    movsd .l548_2(%rip), %xmm3
    ucomisd %xmm1, %xmm3
    jbe .l548_3
    movsd .l548_4(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l548_5
    mulsd .l548_6(%rip), %xmm2
.l548_5:
    movq %xmm2, %rax
    shrq $52, %rax
    andl $2047, %eax
    leal -1077(%rax), %ecx
    addl $-1023, %eax
    ucomisd %xmm1, %xmm0
    cmoval %ecx, %eax
    retq
.l548_3:
    xorl %eax, %eax
    ucomiss %xmm0, %xmm0
    setp %al
    addl $2147483647, %eax
    retq
    .section .rodata
    .balign 16
.l548_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l548_2:
    .quad 0x7ff0000000000000
.l548_4:
    .quad 0x0010000000000000
.l548_6:
    .quad 0x4350000000000000
    .balign 4

logb:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jne .l549_0
    jp .l549_0
    movsd .l549_1(%rip), %xmm0
    retq
.l549_0:
    movapd .l549_2(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l549_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l549_4
    movsd .l549_5(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l549_6
    mulsd .l549_7(%rip), %xmm0
.l549_6:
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
.l549_4:
    mulsd %xmm0, %xmm0
    retq
    .section .rodata
    .balign 8
.l549_1:
    .quad 0xfff0000000000000
    .balign 16
.l549_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l549_3:
    .quad 0x7ff0000000000000
.l549_5:
    .quad 0x0010000000000000
.l549_7:
    .quad 0x4350000000000000
    .balign 4

logbf:
    xorps %xmm1, %xmm1
    ucomiss %xmm1, %xmm0
    jne .l550_0
    jp .l550_0
    movsd .l550_1(%rip), %xmm0
    jmp .l550_2
.l550_0:
    cvtss2sd %xmm0, %xmm0
    movaps .l550_3(%rip), %xmm1
    andps %xmm0, %xmm1
    movsd .l550_4(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l550_5
    movsd .l550_6(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l550_7
    mulsd .l550_8(%rip), %xmm0
.l550_7:
    movq %xmm0, %rax
    shrq $52, %rax
    andl $2047, %eax
    leal -1077(%rax), %ecx
    addl $-1023, %eax
    ucomisd %xmm1, %xmm2
    cmoval %ecx, %eax
    xorps %xmm0, %xmm0
    cvtsi2sd %eax, %xmm0
    jmp .l550_2
.l550_5:
    mulsd %xmm0, %xmm0
.l550_2:
    cvtsd2ss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 8
.l550_1:
    .quad 0xfff0000000000000
    .balign 16
.l550_3:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l550_4:
    .quad 0x7ff0000000000000
.l550_6:
    .quad 0x0010000000000000
.l550_8:
    .quad 0x4350000000000000
    .balign 4

modf:
    movapd .l551_0(%rip), %xmm2
    andpd %xmm0, %xmm2
    roundsd $11, %xmm0, %xmm3
    movapd %xmm2, %xmm1
    cmpltsd .l551_1(%rip), %xmm1
    andpd %xmm1, %xmm3
    andnpd %xmm0, %xmm1
    orpd %xmm3, %xmm1
    movlpd %xmm1, (%rdi)
    ucomisd %xmm0, %xmm0
    jp .l551_2
    ucomisd .l551_3(%rip), %xmm2
    jb .l551_4
    andpd .l551_5(%rip), %xmm0
    retq
.l551_4:
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    andpd .l551_0(%rip), %xmm2
    andpd .l551_5(%rip), %xmm0
    orpd %xmm2, %xmm0
.l551_2:
    retq
    .section .rodata
    .balign 16
.l551_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l551_1:
    .quad 0x4330000000000000
.l551_3:
    .quad 0x7ff0000000000000
.l551_5:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

modff:
    cvtss2sd %xmm0, %xmm1
    movaps .l552_0(%rip), %xmm3
    andps %xmm1, %xmm3
    roundsd $11, %xmm1, %xmm4
    movaps %xmm3, %xmm2
    cmpltsd .l552_1(%rip), %xmm2
    andpd %xmm2, %xmm4
    andnpd %xmm1, %xmm2
    orpd %xmm4, %xmm2
    ucomiss %xmm0, %xmm0
    jp .l552_2
    ucomisd .l552_3(%rip), %xmm3
    jb .l552_4
    andpd .l552_5(%rip), %xmm1
    jmp .l552_2
.l552_4:
    movapd %xmm1, %xmm0
    subsd %xmm2, %xmm0
    andpd .l552_0(%rip), %xmm0
    andpd .l552_5(%rip), %xmm1
    orpd %xmm0, %xmm1
.l552_2:
    xorps %xmm0, %xmm0
    cvtsd2ss %xmm1, %xmm0
    xorps %xmm1, %xmm1
    cvtsd2ss %xmm2, %xmm1
    movss %xmm1, (%rdi)
    retq
    .section .rodata
    .balign 16
.l552_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l552_1:
    .quad 0x4330000000000000
.l552_3:
    .quad 0x7ff0000000000000
.l552_5:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

copysign:
    andps .l553_0(%rip), %xmm1
    andps .l553_1(%rip), %xmm0
    orps %xmm1, %xmm0
    retq
    .section .rodata
    .balign 16
.l553_0:
    .quad 0x8000000000000000, 0x8000000000000000
.l553_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 4

copysignf:
    andps .l554_0(%rip), %xmm1
    andps .l554_1(%rip), %xmm0
    orps %xmm1, %xmm0
    retq
    .section .rodata
    .balign 16
.l554_0:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
.l554_1:
    .long 0x7fffffff, 0x7fffffff, 0x7fffffff, 0x7fffffff
    .balign 4

fdim:
    ucomisd %xmm1, %xmm0
    jp .l555_0
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    cmpltsd %xmm0, %xmm1
    andpd %xmm2, %xmm1
    movapd %xmm1, %xmm0
    retq
.l555_0:
    addsd %xmm1, %xmm0
    retq

fdimf:
    ucomiss %xmm1, %xmm0
    jp .l556_0
    movaps %xmm0, %xmm2
    subss %xmm1, %xmm2
    cmpltss %xmm0, %xmm1
    andps %xmm2, %xmm1
    movaps %xmm1, %xmm0
    retq
.l556_0:
    addss %xmm1, %xmm0
    retq

nextafter:
    ucomisd %xmm1, %xmm0
    jp .l557_0
    jne .l557_1
    jnp .l557_2
.l557_1:
    xorpd %xmm2, %xmm2
    ucomisd %xmm2, %xmm0
    jne .l557_3
    jp .l557_3
    andpd .l557_4(%rip), %xmm1
    orpd .l557_5(%rip), %xmm1
    jmp .l557_2
.l557_3:
    movq %xmm0, %rax
    cmpnltpd %xmm0, %xmm2
    cmpltpd %xmm1, %xmm0
    xorpd %xmm2, %xmm0
    movq %xmm0, %rcx
    notq %rcx
    orq $1, %rcx
    addq %rax, %rcx
    movq %rcx, %xmm1
.l557_2:
    movdqa %xmm1, %xmm0
    retq
.l557_0:
    addsd %xmm0, %xmm1
    jmp .l557_2
    .section .rodata
    .balign 16
.l557_4:
    .quad 0x8000000000000000, 0x8000000000000000
.l557_5:
    .quad 0x0000000000000001, 0x0000000000000001
    .balign 4

nextafterf:
    ucomiss %xmm1, %xmm0
    jp .l558_0
    jne .l558_1
    jnp .l558_2
.l558_1:
    xorps %xmm2, %xmm2
    ucomiss %xmm2, %xmm0
    jne .l558_3
    jp .l558_3
    andps .l558_4(%rip), %xmm1
    orps .l558_5(%rip), %xmm1
    jmp .l558_2
.l558_3:
    movd %xmm0, %eax
    cmpnltps %xmm0, %xmm2
    cmpltps %xmm1, %xmm0
    xorps %xmm2, %xmm0
    movd %xmm0, %ecx
    notl %ecx
    orl $1, %ecx
    addl %eax, %ecx
    movd %ecx, %xmm1
.l558_2:
    movdqa %xmm1, %xmm0
    retq
.l558_0:
    addss %xmm0, %xmm1
    jmp .l558_2
    .section .rodata
    .balign 16
.l558_4:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
.l558_5:
    .long 0x00000001, 0x00000001, 0x00000001, 0x00000001
    .balign 4

round:
    movapd .l559_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l559_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l559_2
    xorps %xmm2, %xmm2
    roundsd $11, %xmm0, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movapd .l559_0(%rip), %xmm1
    movapd .l559_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l559_4(%rip), %xmm4
    andpd %xmm1, %xmm3
    movsd .l559_5(%rip), %xmm5
    cmpnlesd %xmm3, %xmm5
    movsd .l559_6(%rip), %xmm3
    andpd %xmm5, %xmm3
    andnpd %xmm4, %xmm5
    orpd %xmm3, %xmm5
    addsd %xmm2, %xmm5
    andpd %xmm1, %xmm5
    andnpd %xmm0, %xmm1
    orpd %xmm5, %xmm1
    movapd %xmm1, %xmm0
.l559_2:
    retq
    .section .rodata
    .balign 16
.l559_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l559_1:
    .quad 0x4330000000000000
.l559_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l559_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l559_5:
    .quad 0x3fe0000000000000
.l559_6:
    .quad 0x8000000000000000
    .balign 4

roundf:
    cvtss2sd %xmm0, %xmm1
    movaps .l560_0(%rip), %xmm2
    andps %xmm1, %xmm2
    movsd .l560_1(%rip), %xmm3
    ucomisd %xmm2, %xmm3
    jbe .l560_2
    xorps %xmm2, %xmm2
    roundsd $11, %xmm1, %xmm2
    movapd %xmm1, %xmm3
    subsd %xmm2, %xmm3
    andpd .l560_0(%rip), %xmm3
    xorps %xmm0, %xmm0
    cvtsd2ss %xmm1, %xmm0
    andpd .l560_3(%rip), %xmm1
    orpd .l560_4(%rip), %xmm1
    movsd .l560_5(%rip), %xmm4
    cmpnlesd %xmm3, %xmm4
    movsd .l560_6(%rip), %xmm3
    andpd %xmm4, %xmm3
    andnpd %xmm1, %xmm4
    orpd %xmm3, %xmm4
    addsd %xmm2, %xmm4
    xorps %xmm1, %xmm1
    cvtsd2ss %xmm4, %xmm1
    andps .l560_7(%rip), %xmm1
    andps .l560_8(%rip), %xmm0
    orps %xmm1, %xmm0
.l560_2:
    retq
    .section .rodata
    .balign 16
.l560_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l560_1:
    .quad 0x4330000000000000
.l560_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l560_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l560_5:
    .quad 0x3fe0000000000000
.l560_6:
    .quad 0x8000000000000000
.l560_7:
    .long 0x7fffffff, 0x7fffffff, 0x7fffffff, 0x7fffffff
.l560_8:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
    .balign 4

roundeven:
    movapd .l561_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l561_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l561_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    andpd .l561_0(%rip), %xmm2
    ucomisd .l561_3(%rip), %xmm2
    ja .l561_4
    movsd .l561_3(%rip), %xmm3
    ucomisd %xmm3, %xmm2
    jne .l561_5
    jp .l561_5
    mulsd %xmm1, %xmm3
    xorps %xmm2, %xmm2
    roundsd $11, %xmm3, %xmm2
    ucomisd %xmm3, %xmm2
    jne .l561_4
    jnp .l561_5
.l561_4:
    movapd .l561_6(%rip), %xmm2
    andpd %xmm0, %xmm2
    orpd .l561_7(%rip), %xmm2
    addsd %xmm2, %xmm1
.l561_5:
    andpd .l561_6(%rip), %xmm0
    andpd .l561_0(%rip), %xmm1
    orpd %xmm0, %xmm1
    movapd %xmm1, %xmm0
.l561_2:
    retq
    .section .rodata
    .balign 16
.l561_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l561_1:
    .quad 0x4330000000000000
.l561_3:
    .quad 0x3fe0000000000000
.l561_6:
    .quad 0x8000000000000000, 0x8000000000000000
.l561_7:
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
    movapd .l569_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l569_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l569_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd .l569_0(%rip), %xmm3
    movapd .l569_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l569_4(%rip), %xmm4
    andpd %xmm3, %xmm2
    movsd .l569_5(%rip), %xmm5
    cmpnlesd %xmm2, %xmm5
    movsd .l569_6(%rip), %xmm2
    andpd %xmm5, %xmm2
    andnpd %xmm4, %xmm5
    orpd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    andpd %xmm3, %xmm5
    andnpd %xmm0, %xmm3
    orpd %xmm5, %xmm3
    movapd %xmm3, %xmm0
.l569_2:
    cvttsd2si %xmm0, %rax
    retq
    .section .rodata
    .balign 16
.l569_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l569_1:
    .quad 0x4330000000000000
.l569_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l569_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l569_5:
    .quad 0x3fe0000000000000
.l569_6:
    .quad 0x8000000000000000
    .balign 4

lroundf:
    cvtss2sd %xmm0, %xmm0
    movaps .l570_0(%rip), %xmm1
    andps %xmm0, %xmm1
    movsd .l570_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l570_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd .l570_0(%rip), %xmm3
    movapd .l570_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l570_4(%rip), %xmm4
    andpd %xmm3, %xmm2
    movsd .l570_5(%rip), %xmm5
    cmpnlesd %xmm2, %xmm5
    movsd .l570_6(%rip), %xmm2
    andpd %xmm5, %xmm2
    andnpd %xmm4, %xmm5
    orpd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    andpd %xmm3, %xmm5
    andnpd %xmm0, %xmm3
    orpd %xmm5, %xmm3
    movapd %xmm3, %xmm0
.l570_2:
    cvttsd2si %xmm0, %rax
    retq
    .section .rodata
    .balign 16
.l570_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l570_1:
    .quad 0x4330000000000000
.l570_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l570_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l570_5:
    .quad 0x3fe0000000000000
.l570_6:
    .quad 0x8000000000000000
    .balign 4

llround:
    movapd .l571_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l571_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l571_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd .l571_0(%rip), %xmm3
    movapd .l571_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l571_4(%rip), %xmm4
    andpd %xmm3, %xmm2
    movsd .l571_5(%rip), %xmm5
    cmpnlesd %xmm2, %xmm5
    movsd .l571_6(%rip), %xmm2
    andpd %xmm5, %xmm2
    andnpd %xmm4, %xmm5
    orpd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    andpd %xmm3, %xmm5
    andnpd %xmm0, %xmm3
    orpd %xmm5, %xmm3
    movapd %xmm3, %xmm0
.l571_2:
    cvttsd2si %xmm0, %rax
    retq
    .section .rodata
    .balign 16
.l571_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l571_1:
    .quad 0x4330000000000000
.l571_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l571_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l571_5:
    .quad 0x3fe0000000000000
.l571_6:
    .quad 0x8000000000000000
    .balign 4

llroundf:
    cvtss2sd %xmm0, %xmm0
    movaps .l572_0(%rip), %xmm1
    andps %xmm0, %xmm1
    movsd .l572_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l572_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd .l572_0(%rip), %xmm3
    movapd .l572_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l572_4(%rip), %xmm4
    andpd %xmm3, %xmm2
    movsd .l572_5(%rip), %xmm5
    cmpnlesd %xmm2, %xmm5
    movsd .l572_6(%rip), %xmm2
    andpd %xmm5, %xmm2
    andnpd %xmm4, %xmm5
    orpd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    andpd %xmm3, %xmm5
    andnpd %xmm0, %xmm3
    orpd %xmm5, %xmm3
    movapd %xmm3, %xmm0
.l572_2:
    cvttsd2si %xmm0, %rax
    retq
    .section .rodata
    .balign 16
.l572_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l572_1:
    .quad 0x4330000000000000
.l572_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l572_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l572_5:
    .quad 0x3fe0000000000000
.l572_6:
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
    je .l577_0
    movapd %xmm1, %xmm0
    jmp .l577_1
.l577_0:
    movsd .l577_2(%rip), %xmm0
.l577_1:
    cmpl $2, %eax
    jb .l577_3
    movsd .l577_2(%rip), %xmm2
.l577_4:
    mulsd %xmm1, %xmm1
    movapd %xmm2, %xmm3
    testb $2, %al
    je .l577_5
    movapd %xmm1, %xmm3
.l577_5:
    mulsd %xmm3, %xmm0
    movl %eax, %ecx
    shrl %ecx
    cmpl $3, %eax
    movl %ecx, %eax
    ja .l577_4
.l577_3:
    testl %edi, %edi
    jns .l577_6
    movsd .l577_2(%rip), %xmm1
    divsd %xmm0, %xmm1
    movapd %xmm1, %xmm0
.l577_6:
    retq
    .section .rodata
    .balign 8
.l577_2:
    .quad 0x3ff0000000000000
    .balign 4

__powisf2:
    movaps %xmm0, %xmm1
    movl %edi, %eax
    negl %eax
    cmovsl %edi, %eax
    testb $1, %al
    je .l578_0
    movaps %xmm1, %xmm0
    jmp .l578_1
.l578_0:
    movss .l578_2(%rip), %xmm0
.l578_1:
    cmpl $2, %eax
    jb .l578_3
    movss .l578_2(%rip), %xmm2
.l578_4:
    mulss %xmm1, %xmm1
    movaps %xmm2, %xmm3
    testb $2, %al
    je .l578_5
    movaps %xmm1, %xmm3
.l578_5:
    mulss %xmm3, %xmm0
    movl %eax, %ecx
    shrl %ecx
    cmpl $3, %eax
    movl %ecx, %eax
    ja .l578_4
.l578_3:
    testl %edi, %edi
    jns .l578_6
    movss .l578_2(%rip), %xmm1
    divss %xmm0, %xmm1
    movaps %xmm1, %xmm0
.l578_6:
    retq
    .section .rodata
    .balign 4
.l578_2:
    .long 0x3f800000
    .balign 4

__lasm_erfc:
    subq $24, %rsp
    movapd %xmm0, %xmm3
    mulsd %xmm0, %xmm3
    movsd .l579_0(%rip), %xmm1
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
    movsd .l579_1(%rip), %xmm6
.l579_2:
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
    jne .l579_2
    addsd %xmm5, %xmm1
    addsd %xmm1, %xmm2
    movsd .l579_3(%rip), %xmm5
    movapd %xmm5, %xmm6
    divsd %xmm3, %xmm6
    movapd %xmm3, %xmm7
    mulsd %xmm6, %xmm7
    movsd .l579_0(%rip), %xmm1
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
    movsd .l579_4(%rip), %xmm6
    movapd %xmm0, %xmm9
    mulsd %xmm6, %xmm9
    movsd .l579_5(%rip), %xmm4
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
    movsd .l579_6(%rip), %xmm13
    movapd %xmm11, %xmm14
    mulsd %xmm13, %xmm14
    subsd %xmm10, %xmm14
    movsd .l579_7(%rip), %xmm15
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
    movsd .l579_8(%rip), %xmm11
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
    movsd .l579_9(%rip), %xmm7
    mulsd %xmm3, %xmm7
    addsd %xmm6, %xmm7
    roundsd $9, %xmm7, %xmm7
    cvttsd2si %xmm7, %edi
    movsd .l579_10(%rip), %xmm8
    mulsd %xmm7, %xmm8
    subsd %xmm3, %xmm8
    movsd .l579_11(%rip), %xmm9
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
    mulsd .l579_12(%rip), %xmm7
    subsd %xmm2, %xmm7
    addsd %xmm9, %xmm7
    movapd %xmm3, %xmm2
    addsd %xmm7, %xmm2
    subsd %xmm2, %xmm3
    addsd %xmm7, %xmm3
    movsd .l579_13(%rip), %xmm8
    mulsd %xmm2, %xmm8
    addsd .l579_14(%rip), %xmm8
    movapd %xmm2, %xmm7
    mulsd %xmm2, %xmm8
    addsd .l579_15(%rip), %xmm8
    mulsd %xmm2, %xmm7
    mulsd %xmm2, %xmm8
    addsd .l579_16(%rip), %xmm8
    mulsd %xmm2, %xmm8
    addsd .l579_17(%rip), %xmm8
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
    ucomisd .l579_18(%rip), %xmm0
    jbe .l579_19
    movapd %xmm1, %xmm0
    addq $24, %rsp
    jmp scalbn
.l579_19:
    subsd %xmm1, %xmm5
    addsd %xmm5, %xmm13
    movsd %xmm13, 16(%rsp)
    addl $1023, %edi
    shlq $52, %rdi
    movq %rdi, 8(%rsp)
    mulsd .l579_20(%rip), %xmm0
    movsd %xmm1, (%rsp)
    xorpd %xmm1, %xmm1
    callq __lasm_exp
    movsd 8(%rsp), %xmm2
    movsd (%rsp), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l579_21(%rip), %xmm0
    movsd .l579_22(%rip), %xmm1
    divsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    movsd 16(%rsp), %xmm0
    mulsd %xmm2, %xmm0
    addsd %xmm1, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 8
.l579_0:
    .quad 0x41a0000002000000
.l579_1:
    .quad 0x3fd0000000000000
.l579_3:
    .quad 0x3ff0000000000000
.l579_4:
    .quad 0x3fe0000000000000
.l579_5:
    .quad 0x400921fb54442d18
.l579_6:
    .quad 0x400921fb58000000
.l579_7:
    .quad 0x3e5dde9740000000
.l579_8:
    .quad 0xbca1a62633145c07
.l579_9:
    .quad 0xc0471547652b82fe
.l579_10:
    .quad 0xbf962e42fee00000
.l579_11:
    .quad 0xbd9a39ef35600000
.l579_12:
    .quad 0xbb993c7673007e5f
.l579_13:
    .quad 0x3f2a01a01a01a01a
.l579_14:
    .quad 0x3f56c16c16c16c17
.l579_15:
    .quad 0x3f81111111111111
.l579_16:
    .quad 0x3fa5555555555555
.l579_17:
    .quad 0x3fc5555555555555
.l579_18:
    .quad 0x4018000000000000
.l579_20:
    .quad 0x402921fb54442d18
.l579_21:
    .quad 0xbff0000000000000
.l579_22:
    .quad 0xc000000000000000
    .balign 4

__lasm_erf:
    subq $24, %rsp
    movapd .l580_0(%rip), %xmm1
    xorpd %xmm0, %xmm1
    mulsd %xmm0, %xmm1
    movsd .l580_1(%rip), %xmm2
    movl $1, %eax
    movl $3, %ecx
.l580_2:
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
    jne .l580_2
    xorpd %xmm2, %xmm2
    movl $144, %eax
.l580_3:
    addsd -128(%rsp,%rax), %xmm2
    addq $-8, %rax
    jne .l580_3
    addsd %xmm0, %xmm0
    movsd .l580_4(%rip), %xmm4
    movapd %xmm0, %xmm1
    divsd %xmm4, %xmm1
    movapd %xmm1, %xmm5
    mulsd %xmm4, %xmm5
    movsd .l580_5(%rip), %xmm3
    movapd %xmm1, %xmm6
    mulsd %xmm3, %xmm6
    movapd %xmm6, %xmm7
    subsd %xmm1, %xmm7
    subsd %xmm7, %xmm6
    movapd %xmm1, %xmm7
    subsd %xmm6, %xmm7
    movsd .l580_6(%rip), %xmm8
    movapd %xmm6, %xmm9
    mulsd %xmm8, %xmm9
    subsd %xmm5, %xmm9
    movsd .l580_7(%rip), %xmm10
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
    movsd .l580_8(%rip), %xmm6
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
.l580_0:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 8
.l580_1:
    .quad 0x3ff0000000000000
.l580_4:
    .quad 0x3ffc5bf891b4ef6b
.l580_5:
    .quad 0x41a0000002000000
.l580_6:
    .quad 0x3ffc5bf890000000
.l580_7:
    .quad 0x3e3b4ef6b0000000
.l580_8:
    .quad 0x3c9618f13eb7ca89
    .balign 4

erf:
    subq $24, %rsp
    movapd %xmm0, %xmm2
    ucomisd %xmm0, %xmm0
    jp .l581_0
    movapd .l581_1(%rip), %xmm0
    andpd %xmm2, %xmm0
    movsd .l581_2(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l581_3
    movsd .l581_4(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l581_5
    mulsd .l581_6(%rip), %xmm2
    jmp .l581_0
.l581_3:
    ucomisd .l581_7(%rip), %xmm0
    jbe .l581_8
    movsd .l581_9(%rip), %xmm0
    jmp .l581_10
.l581_5:
    movapd %xmm2, %xmm0
    callq __lasm_erf
    movapd %xmm0, %xmm2
.l581_0:
    movapd %xmm2, %xmm0
    jmp .l581_11
.l581_8:
    movapd %xmm2, (%rsp)
    callq __lasm_erfc
    movapd (%rsp), %xmm2
    movapd %xmm0, %xmm1
    movsd .l581_9(%rip), %xmm0
    subsd %xmm1, %xmm0
.l581_10:
    andpd .l581_12(%rip), %xmm2
    andpd .l581_1(%rip), %xmm0
    orpd %xmm2, %xmm0
.l581_11:
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l581_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l581_2:
    .quad 0x3fe0000000000000
.l581_4:
    .quad 0x0170000000000000
.l581_6:
    .quad 0x3ff20dd750429b6d
.l581_7:
    .quad 0x4018000000000000
.l581_9:
    .quad 0x3ff0000000000000
.l581_12:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

erfc:
    pushq %rax
    ucomisd %xmm0, %xmm0
    jp .l582_0
    movapd .l582_1(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l582_2(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l582_3
    xorpd .l582_4(%rip), %xmm0
    callq __lasm_erf
    movsd .l582_5(%rip), %xmm2
    movapd %xmm0, %xmm3
    addsd %xmm2, %xmm3
    movsd .l582_6(%rip), %xmm4
    addsd %xmm3, %xmm4
    subsd %xmm4, %xmm0
    subsd %xmm3, %xmm4
    addsd %xmm2, %xmm4
    addsd %xmm0, %xmm4
    xorpd %xmm2, %xmm2
    addsd %xmm1, %xmm2
    addsd %xmm4, %xmm2
    addsd %xmm3, %xmm2
    jmp .l582_7
.l582_3:
    xorpd %xmm2, %xmm2
    ucomisd .l582_8(%rip), %xmm0
    jbe .l582_9
.l582_7:
    movapd %xmm2, %xmm0
    popq %rax
    retq
.l582_9:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jbe .l582_10
    popq %rax
    jmp __lasm_erfc
.l582_10:
    movsd .l582_11(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l582_12
    movsd .l582_13(%rip), %xmm2
    jmp .l582_7
.l582_12:
    xorpd .l582_4(%rip), %xmm0
    callq __lasm_erfc
    movsd .l582_13(%rip), %xmm2
    subsd %xmm0, %xmm2
    jmp .l582_7
.l582_0:
    movapd %xmm0, %xmm2
    jmp .l582_7
    .section .rodata
    .balign 16
.l582_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l582_2:
    .quad 0x3fe0000000000000
.l582_4:
    .quad 0x8000000000000000, 0x8000000000000000
.l582_5:
    .quad 0x3ff0000000000000
.l582_6:
    .quad 0xbff0000000000000
.l582_8:
    .quad 0x403b4ccccccccccd
.l582_11:
    .quad 0xc018000000000000
.l582_13:
    .quad 0x4000000000000000
    .balign 4

__lasm_stirling:
    subq $40, %rsp
    movsd .l583_0(%rip), %xmm4
    divsd %xmm0, %xmm4
    movapd %xmm0, 16(%rsp)
    movapd %xmm4, %xmm2
    mulsd %xmm4, %xmm2
    movsd .l583_1(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l583_2(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l583_3(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l583_4(%rip), %xmm3
    movsd %xmm1, (%rsp)
    mulsd %xmm2, %xmm3
    addsd .l583_5(%rip), %xmm3
    mulsd %xmm2, %xmm4
    mulsd %xmm2, %xmm3
    addsd .l583_6(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l583_7(%rip), %xmm3
    mulsd %xmm4, %xmm3
    movsd %xmm3, 8(%rsp)
    callq __lasm_log
    movsd .l583_8(%rip), %xmm3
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
    movsd .l583_9(%rip), %xmm3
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
    movapd .l583_10(%rip), %xmm4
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
    movsd .l583_11(%rip), %xmm4
    movapd %xmm0, %xmm5
    addsd %xmm4, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm0, %xmm6
    movapd %xmm5, %xmm7
    subsd %xmm6, %xmm7
    subsd %xmm7, %xmm0
    subsd %xmm6, %xmm4
    addsd .l583_12(%rip), %xmm1
    addsd %xmm0, %xmm4
    addsd %xmm4, %xmm1
    movapd %xmm5, %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm5
    addsd %xmm5, %xmm1
    movsd .l583_13(%rip), %xmm5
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
    movsd .l583_0(%rip), %xmm12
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
.l583_0:
    .quad 0x3ff0000000000000
.l583_1:
    .quad 0xbf9e4286cb0f5398
.l583_2:
    .quad 0x3f7a41a41a41a41a
.l583_3:
    .quad 0xbf5f6ab0d9993c7d
.l583_4:
    .quad 0x3f4b951e2b18ff23
.l583_5:
    .quad 0xbf43813813813814
.l583_6:
    .quad 0x3f4a01a01a01a01a
.l583_7:
    .quad 0xbf66c16c16c16c17
.l583_8:
    .quad 0xbfe0000000000000
.l583_9:
    .quad 0x41a0000002000000
    .balign 16
.l583_10:
    .quad 0x8000000000000000, 0x8000000000000000
.l583_11:
    .quad 0x3fed67f1c864beb5
.l583_12:
    .quad 0xbc865b5a1b7ff5df
.l583_13:
    .quad 0x4028000000000000
    .balign 4

tgamma:
    pushq %rbx
    subq $80, %rsp
    movapd %xmm0, %xmm10
    ucomisd .l584_0(%rip), %xmm0
    je .l584_1
    movapd .l584_2(%rip), %xmm0
    andpd %xmm10, %xmm0
    movsd .l584_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l584_4
    movsd .l584_5(%rip), %xmm0
    divsd %xmm10, %xmm0
    jmp .l584_6
.l584_1:
    movapd %xmm10, %xmm0
.l584_6:
    addq $80, %rsp
    popq %rbx
    retq
.l584_4:
    movsd .l584_7(%rip), %xmm0
    ucomisd %xmm10, %xmm0
    jbe .l584_8
    xorps %xmm0, %xmm0
    roundsd $9, %xmm10, %xmm0
    ucomisd %xmm10, %xmm0
    jne .l584_8
    jp .l584_8
    xorpd %xmm0, %xmm0
    ucomisd %xmm10, %xmm0
    jbe .l584_9
    movsd .l584_10(%rip), %xmm0
    jmp .l584_6
.l584_8:
    ucomisd .l584_11(%rip), %xmm10
    jbe .l584_12
    movsd .l584_0(%rip), %xmm0
    jmp .l584_6
.l584_12:
    movsd .l584_13(%rip), %xmm0
    ucomisd %xmm10, %xmm0
    movapd %xmm10, (%rsp)
    jbe .l584_14
    movapd %xmm10, %xmm0
    callq rint
    movapd %xmm0, 32(%rsp)
    movapd (%rsp), %xmm1
    subsd %xmm0, %xmm1
    movapd .l584_2(%rip), %xmm0
    movapd %xmm1, (%rsp)
    andpd %xmm1, %xmm0
    ucomisd .l584_15(%rip), %xmm0
    jbe .l584_16
    movsd .l584_17(%rip), %xmm2
    subsd %xmm0, %xmm2
    movsd .l584_18(%rip), %xmm1
    mulsd %xmm2, %xmm1
    movsd .l584_19(%rip), %xmm0
    mulsd %xmm2, %xmm0
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    subsd %xmm3, %xmm0
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    movsd .l584_20(%rip), %xmm4
    movapd %xmm0, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    movsd .l584_21(%rip), %xmm5
    mulsd %xmm5, %xmm0
    subsd %xmm0, %xmm4
    mulsd %xmm5, %xmm3
    mulsd .l584_22(%rip), %xmm2
    subsd %xmm3, %xmm4
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_cos
    jmp .l584_23
.l584_9:
    movsd .l584_5(%rip), %xmm0
    ucomisd .l584_24(%rip), %xmm10
    jbe .l584_6
    xorpd %xmm1, %xmm1
    movsd .l584_24(%rip), %xmm4
    movl $3, %eax
    movsd .l584_19(%rip), %xmm2
    xorpd %xmm3, %xmm3
.l584_25:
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
    ja .l584_25
    jmp .l584_6
.l584_14:
    xorpd %xmm12, %xmm12
    ucomisd %xmm10, %xmm12
    movapd %xmm10, %xmm0
    xorpd %xmm1, %xmm1
    jbe .l584_26
    movapd .l584_27(%rip), %xmm2
    xorpd %xmm10, %xmm2
    movsd .l584_5(%rip), %xmm3
    movapd %xmm3, %xmm0
    subsd %xmm10, %xmm0
    movsd .l584_28(%rip), %xmm1
    addsd %xmm0, %xmm1
    subsd %xmm1, %xmm2
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    addsd %xmm2, %xmm1
.l584_26:
    movsd .l584_29(%rip), %xmm2
    ucomisd %xmm0, %xmm2
    jbe .l584_30
    movsd .l584_5(%rip), %xmm3
    xorpd %xmm4, %xmm4
    movsd .l584_19(%rip), %xmm5
    movapd %xmm3, %xmm13
.l584_31:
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
    ja .l584_31
    jmp .l584_32
.l584_16:
    movsd .l584_18(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l584_19(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l584_20(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    movsd .l584_21(%rip), %xmm5
    mulsd %xmm5, %xmm2
    subsd %xmm2, %xmm4
    mulsd %xmm5, %xmm3
    subsd %xmm3, %xmm4
    movsd .l584_22(%rip), %xmm2
    mulsd %xmm0, %xmm2
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_sin
.l584_23:
    movapd %xmm0, %xmm1
    movapd 32(%rsp), %xmm4
    mulsd .l584_17(%rip), %xmm4
    xorps %xmm2, %xmm2
    roundsd $9, %xmm4, %xmm2
    xorpd %xmm0, %xmm0
    movapd (%rsp), %xmm3
    cmpltpd %xmm0, %xmm3
    cmpeqpd %xmm4, %xmm2
    xorpd %xmm3, %xmm2
    movd %xmm2, %eax
    testb $1, %al
    jne .l584_33
    xorpd .l584_27(%rip), %xmm1
.l584_33:
    cmpltsd %xmm0, %xmm1
    movsd .l584_34(%rip), %xmm0
    andpd %xmm1, %xmm0
    jmp .l584_6
.l584_30:
    movsd .l584_5(%rip), %xmm13
.l584_32:
    movsd %xmm13, 24(%rsp)
    movsd %xmm12, 32(%rsp)
    callq __lasm_stirling
    movsd .l584_35(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movsd .l584_17(%rip), %xmm7
    addsd %xmm7, %xmm2
    roundsd $9, %xmm2, %xmm2
    cvttsd2si %xmm2, %ebx
    movsd .l584_36(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd %xmm0, %xmm3
    movsd .l584_37(%rip), %xmm4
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
    mulsd .l584_38(%rip), %xmm2
    addsd %xmm1, %xmm2
    addsd %xmm4, %xmm2
    movapd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    subsd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    movsd .l584_39(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd .l584_40(%rip), %xmm2
    movapd %xmm1, %xmm3
    mulsd %xmm1, %xmm2
    addsd .l584_41(%rip), %xmm2
    mulsd %xmm1, %xmm3
    mulsd %xmm1, %xmm2
    addsd .l584_42(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd .l584_43(%rip), %xmm2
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
    movsd .l584_19(%rip), %xmm9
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
    jbe .l584_44
    movapd %xmm2, %xmm0
    jmp .l584_45
.l584_44:
    movsd %xmm10, 32(%rsp)
    movsd %xmm2, 24(%rsp)
    subsd %xmm2, %xmm8
    movsd %xmm8, 56(%rsp)
    callq rint
    movapd %xmm0, 64(%rsp)
    movapd (%rsp), %xmm1
    subsd %xmm0, %xmm1
    movapd .l584_2(%rip), %xmm0
    movapd %xmm1, (%rsp)
    andpd %xmm1, %xmm0
    ucomisd .l584_15(%rip), %xmm0
    jbe .l584_46
    movsd .l584_17(%rip), %xmm5
    subsd %xmm0, %xmm5
    movsd .l584_18(%rip), %xmm1
    mulsd %xmm5, %xmm1
    movsd .l584_19(%rip), %xmm0
    mulsd %xmm5, %xmm0
    movapd %xmm0, %xmm2
    subsd %xmm5, %xmm2
    subsd %xmm2, %xmm0
    movapd %xmm5, %xmm2
    subsd %xmm0, %xmm2
    movsd .l584_20(%rip), %xmm3
    movapd %xmm0, %xmm4
    mulsd %xmm3, %xmm4
    subsd %xmm1, %xmm4
    mulsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movsd .l584_21(%rip), %xmm4
    mulsd %xmm4, %xmm0
    subsd %xmm0, %xmm3
    mulsd %xmm4, %xmm2
    mulsd .l584_22(%rip), %xmm5
    subsd %xmm2, %xmm3
    xorpd %xmm2, %xmm2
    addsd %xmm5, %xmm2
    addsd %xmm3, %xmm2
    movapd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    callq __lasm_cos
    jmp .l584_47
.l584_46:
    movsd .l584_18(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l584_19(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l584_20(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    movsd .l584_21(%rip), %xmm5
    mulsd %xmm5, %xmm2
    subsd %xmm2, %xmm4
    mulsd %xmm5, %xmm3
    subsd %xmm3, %xmm4
    movsd .l584_22(%rip), %xmm2
    mulsd %xmm0, %xmm2
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_sin
.l584_47:
    movapd 64(%rsp), %xmm4
    mulsd .l584_17(%rip), %xmm4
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
    movsd .l584_19(%rip), %xmm10
    jne .l584_48
    xorpd .l584_27(%rip), %xmm0
.l584_48:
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
    movsd .l584_18(%rip), %xmm0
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
    addsd .l584_22(%rip), %xmm0
    addsd %xmm1, %xmm2
    mulsd %xmm4, %xmm2
    subsd %xmm2, %xmm0
    divsd %xmm3, %xmm0
    addsd %xmm4, %xmm0
    negl %ebx
.l584_45:
    movl %ebx, %edi
    addq $80, %rsp
    popq %rbx
    jmp scalbn
    .section .rodata
    .balign 8
.l584_0:
    .quad 0x7ff0000000000000
    .balign 16
.l584_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l584_3:
    .quad 0x3c90000000000000
.l584_5:
    .quad 0x3ff0000000000000
.l584_7:
    .quad 0x4039000000000000
.l584_10:
    .quad 0x7ff8000000000000
.l584_11:
    .quad 0x4065800000000000
.l584_13:
    .quad 0xc067000000000000
.l584_15:
    .quad 0x3fd0000000000000
.l584_17:
    .quad 0x3fe0000000000000
.l584_18:
    .quad 0x400921fb54442d18
.l584_19:
    .quad 0x41a0000002000000
.l584_20:
    .quad 0x400921fb58000000
.l584_21:
    .quad 0x3e5dde9740000000
.l584_22:
    .quad 0x3ca1a62633145c07
.l584_24:
    .quad 0x4000000000000000
.l584_27:
    .quad 0x8000000000000000, 0x8000000000000000
.l584_28:
    .quad 0xbff0000000000000
.l584_29:
    .quad 0x402e000000000000
.l584_34:
    .quad 0x8000000000000000
.l584_35:
    .quad 0x40471547652b82fe
.l584_36:
    .quad 0xbf962e42fee00000
.l584_37:
    .quad 0xbd9a39ef35600000
.l584_38:
    .quad 0xbb993c7673007e5f
.l584_39:
    .quad 0x3f2a01a01a01a01a
.l584_40:
    .quad 0x3f56c16c16c16c17
.l584_41:
    .quad 0x3f81111111111111
.l584_42:
    .quad 0x3fa5555555555555
.l584_43:
    .quad 0x3fc5555555555555
    .balign 4

lgamma_r:
    pushq %rbx
    subq $64, %rsp
    movq %rdi, %rbx
    movapd %xmm0, %xmm6
    movapd .l585_0(%rip), %xmm4
    andpd %xmm0, %xmm4
    movl $-1, %eax
    xorpd %xmm0, %xmm0
    ucomisd %xmm6, %xmm0
    ja .l585_1
    ucomisd %xmm0, %xmm6
    jne .l585_2
    jp .l585_2
    movmskpd %xmm6, %eax
    andl $1, %eax
    negl %eax
    orl $1, %eax
    jmp .l585_1
.l585_2:
    movl $1, %eax
.l585_1:
    movl %eax, (%rbx)
    ucomisd .l585_3(%rip), %xmm4
    je .l585_4
    movsd .l585_5(%rip), %xmm0
    ucomisd %xmm4, %xmm0
    jbe .l585_6
    xorpd %xmm0, %xmm0
    ucomisd %xmm0, %xmm6
    jne .l585_7
    jp .l585_7
.l585_8:
    movsd .l585_3(%rip), %xmm4
    jmp .l585_9
.l585_4:
    mulsd %xmm6, %xmm6
    movapd %xmm6, %xmm4
    jmp .l585_9
.l585_6:
    ucomisd .l585_10(%rip), %xmm6
    jbe .l585_11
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
    je .l585_12
    xorpd %xmm1, %xmm1
    movapd %xmm6, %xmm0
    movaps %xmm6, (%rsp)
    callq __lasm_log
    movapd (%rsp), %xmm6
    movapd %xmm0, %xmm4
    jmp .l585_13
.l585_11:
    xorpd %xmm0, %xmm0
    ucomisd %xmm6, %xmm0
    jbe .l585_14
    xorps %xmm0, %xmm0
    roundsd $9, %xmm6, %xmm0
    ucomisd %xmm6, %xmm0
    jne .l585_15
    jp .l585_15
    movl $1, (%rbx)
    jmp .l585_8
.l585_7:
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
    jne .l585_16
    xorpd %xmm1, %xmm1
    movapd %xmm4, %xmm0
    callq __lasm_log
    movapd %xmm0, %xmm4
.l585_16:
    xorpd .l585_17(%rip), %xmm4
    jmp .l585_9
.l585_12:
    xorpd %xmm0, %xmm0
    movapd %xmm6, %xmm1
    cmpltsd %xmm0, %xmm1
    movsd .l585_18(%rip), %xmm2
    andpd %xmm1, %xmm2
    andnpd %xmm6, %xmm1
    orpd %xmm2, %xmm1
    cmpeqsd %xmm6, %xmm0
    movsd .l585_19(%rip), %xmm4
    andpd %xmm0, %xmm4
    andnpd %xmm1, %xmm0
    orpd %xmm0, %xmm4
.l585_13:
    addsd .l585_20(%rip), %xmm4
    mulsd %xmm6, %xmm4
.l585_9:
    movapd %xmm4, %xmm0
    addq $64, %rsp
    popq %rbx
    retq
.l585_14:
    movsd .l585_21(%rip), %xmm0
    xorl %eax, %eax
    ucomisd %xmm6, %xmm0
    seta %al
    movsd .l585_22(,%rax,8), %xmm2
    addsd %xmm6, %xmm2
    movapd .l585_0(%rip), %xmm1
    andpd %xmm2, %xmm1
    movsd .l585_23(%rip), %xmm3
    ucomisd %xmm1, %xmm3
    jbe .l585_24
    ucomisd %xmm6, %xmm0
    movsd .l585_25(%rip), %xmm0
    mulsd %xmm2, %xmm0
    movsd .l585_26(%rip), %xmm1
    mulsd %xmm2, %xmm1
    movapd %xmm1, %xmm3
    subsd %xmm2, %xmm3
    subsd %xmm3, %xmm1
    movapd %xmm2, %xmm3
    subsd %xmm1, %xmm3
    movsd .l585_27(%rip), %xmm4
    movapd %xmm1, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm0, %xmm5
    movsd .l585_28(%rip), %xmm6
    mulsd %xmm6, %xmm1
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    mulsd %xmm6, %xmm3
    subsd %xmm3, %xmm4
    movsd .l585_29(%rip), %xmm1
    mulsd %xmm2, %xmm1
    movsd .l585_30(%rip), %xmm5
    mulsd %xmm2, %xmm5
    addsd .l585_31(%rip), %xmm5
    addsd %xmm4, %xmm1
    mulsd %xmm2, %xmm5
    addsd .l585_32(%rip), %xmm5
    movapd %xmm2, %xmm3
    mulsd %xmm2, %xmm5
    addsd .l585_33(%rip), %xmm5
    mulsd %xmm2, %xmm3
    mulsd %xmm2, %xmm5
    addsd .l585_34(%rip), %xmm5
    mulsd %xmm3, %xmm5
    subsd %xmm1, %xmm5
    movapd %xmm5, %xmm1
    subsd %xmm0, %xmm1
    jbe .l585_35
    movapd %xmm1, %xmm4
    jmp .l585_9
.l585_24:
    movsd .l585_36(%rip), %xmm2
    ucomisd %xmm6, %xmm2
    movapd %xmm6, (%rsp)
    jbe .l585_37
    movsd .l585_38(%rip), %xmm3
    xorpd %xmm4, %xmm4
    movsd .l585_26(%rip), %xmm5
    xorpd %xmm12, %xmm12
    movapd %xmm3, %xmm13
    movapd %xmm6, %xmm0
    xorpd %xmm1, %xmm1
.l585_39:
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
    ja .l585_39
    jmp .l585_40
.l585_15:
    movapd %xmm6, %xmm0
    movapd %xmm6, (%rsp)
    callq rint
    movapd (%rsp), %xmm1
    movapd %xmm0, 32(%rsp)
    subsd %xmm0, %xmm1
    movapd .l585_0(%rip), %xmm0
    movapd %xmm1, 16(%rsp)
    andpd %xmm1, %xmm0
    ucomisd .l585_41(%rip), %xmm0
    jbe .l585_42
    movsd .l585_43(%rip), %xmm2
    subsd %xmm0, %xmm2
    movsd .l585_44(%rip), %xmm1
    mulsd %xmm2, %xmm1
    movsd .l585_26(%rip), %xmm0
    mulsd %xmm2, %xmm0
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    subsd %xmm3, %xmm0
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    movsd .l585_45(%rip), %xmm4
    movapd %xmm0, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    movsd .l585_46(%rip), %xmm5
    mulsd %xmm5, %xmm0
    subsd %xmm0, %xmm4
    mulsd %xmm5, %xmm3
    mulsd .l585_47(%rip), %xmm2
    subsd %xmm3, %xmm4
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_cos
    jmp .l585_48
.l585_35:
    xorpd %xmm4, %xmm4
    ucomisd %xmm4, %xmm2
    jne .l585_49
    jnp .l585_9
.l585_49:
    xorpd .l585_17(%rip), %xmm0
    subsd %xmm1, %xmm0
    addsd %xmm0, %xmm5
    movsd %xmm5, 16(%rsp)
    movsd .l585_38(%rip), %xmm3
    movapd %xmm2, %xmm0
    addsd %xmm3, %xmm0
    movsd %xmm1, (%rsp)
    movsd .l585_20(%rip), %xmm1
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
    jmp .l585_50
.l585_37:
    movsd .l585_38(%rip), %xmm13
    xorpd %xmm1, %xmm1
    movapd %xmm6, %xmm0
    xorpd %xmm12, %xmm12
.l585_40:
    movsd %xmm13, 32(%rsp)
    movsd %xmm12, 16(%rsp)
    callq __lasm_stirling
    movapd %xmm0, %xmm4
    movapd (%rsp), %xmm0
    ucomisd .l585_36(%rip), %xmm0
    jae .l585_9
    movsd 32(%rsp), %xmm0
    movsd %xmm1, (%rsp)
    movsd 16(%rsp), %xmm1
    movapd %xmm4, 16(%rsp)
    callq __lasm_log
    movapd 16(%rsp), %xmm5
    movapd %xmm5, %xmm2
    subsd %xmm0, %xmm2
    xorpd .l585_17(%rip), %xmm0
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
    jmp .l585_9
.l585_42:
    movsd .l585_44(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l585_26(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l585_45(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    movsd .l585_46(%rip), %xmm5
    mulsd %xmm5, %xmm2
    subsd %xmm2, %xmm4
    mulsd %xmm5, %xmm3
    subsd %xmm3, %xmm4
    movsd .l585_47(%rip), %xmm2
    mulsd %xmm0, %xmm2
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_sin
.l585_48:
    movapd 32(%rsp), %xmm4
    mulsd .l585_43(%rip), %xmm4
    xorps %xmm1, %xmm1
    roundsd $9, %xmm4, %xmm1
    xorpd %xmm3, %xmm3
    movapd 16(%rsp), %xmm2
    cmpltpd %xmm3, %xmm2
    cmpeqpd %xmm4, %xmm1
    xorpd %xmm2, %xmm1
    movd %xmm1, %eax
    movapd .l585_17(%rip), %xmm5
    movapd %xmm0, %xmm1
    testb $1, %al
    movapd (%rsp), %xmm4
    jne .l585_51
    movapd %xmm0, %xmm1
    xorpd %xmm5, %xmm1
.l585_51:
    xorl %eax, %eax
    ucomisd %xmm1, %xmm3
    setbe %al
    leal -1(%rax,%rax), %eax
    movl %eax, (%rbx)
    xorpd %xmm4, %xmm5
    movsd .l585_38(%rip), %xmm6
    movapd %xmm6, %xmm2
    subsd %xmm4, %xmm2
    movsd .l585_20(%rip), %xmm1
    addsd %xmm2, %xmm1
    subsd %xmm1, %xmm5
    subsd %xmm2, %xmm1
    addsd %xmm6, %xmm1
    addsd %xmm5, %xmm1
    movsd .l585_36(%rip), %xmm5
    ucomisd %xmm2, %xmm5
    jbe .l585_52
    movapd %xmm0, (%rsp)
    movsd .l585_38(%rip), %xmm7
    xorpd %xmm0, %xmm0
    movsd .l585_26(%rip), %xmm8
    movapd %xmm7, %xmm6
.l585_53:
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
    ja .l585_53
    mulsd .l585_44(%rip), %xmm3
    movapd (%rsp), %xmm0
.l585_52:
    movsd .l585_44(%rip), %xmm5
    mulsd %xmm6, %xmm5
    movsd .l585_26(%rip), %xmm10
    movapd %xmm6, %xmm4
    mulsd %xmm10, %xmm4
    movapd %xmm4, %xmm7
    subsd %xmm6, %xmm7
    subsd %xmm7, %xmm4
    movapd %xmm6, %xmm7
    subsd %xmm4, %xmm7
    movsd .l585_45(%rip), %xmm8
    movapd %xmm4, %xmm9
    mulsd %xmm8, %xmm9
    subsd %xmm5, %xmm9
    mulsd %xmm7, %xmm8
    addsd %xmm9, %xmm8
    movsd .l585_46(%rip), %xmm9
    mulsd %xmm9, %xmm4
    subsd %xmm4, %xmm8
    mulsd %xmm9, %xmm7
    subsd %xmm7, %xmm8
    mulsd .l585_47(%rip), %xmm6
    addsd %xmm3, %xmm6
    addsd %xmm8, %xmm6
    movapd %xmm5, %xmm3
    addsd %xmm6, %xmm3
    subsd %xmm3, %xmm5
    addsd %xmm6, %xmm5
    andpd .l585_0(%rip), %xmm0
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
    movsd .l585_54(%rip), %xmm4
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
    xorpd .l585_17(%rip), %xmm5
    movapd %xmm1, %xmm2
    subsd %xmm0, %xmm2
    movapd %xmm1, %xmm3
    subsd %xmm2, %xmm3
    subsd %xmm3, %xmm0
    subsd %xmm2, %xmm5
    addsd %xmm0, %xmm5
    subsd (%rsp), %xmm4
    addsd %xmm5, %xmm4
.l585_50:
    addsd %xmm1, %xmm4
    jmp .l585_9
    .section .rodata
    .balign 16
.l585_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l585_3:
    .quad 0x7ff0000000000000
.l585_5:
    .quad 0x3c90000000000000
.l585_10:
    .quad 0x43b0000000000000
.l585_17:
    .quad 0x8000000000000000, 0x8000000000000000
.l585_18:
    .quad 0x7ff8000000000000
.l585_19:
    .quad 0xfff0000000000000
.l585_20:
    .quad 0xbff0000000000000
.l585_21:
    .quad 0x3ff8000000000000
.l585_22:
    .quad 0xc000000000000000, 0xbff0000000000000
.l585_23:
    .quad 0x3f60000000000000
.l585_25:
    .quad 0x3fe2788cfc6fb619
.l585_26:
    .quad 0x41a0000002000000
.l585_27:
    .quad 0x3fe2788d00000000
.l585_28:
    .quad 0x3e3c824f38000000
.l585_29:
    .quad 0xbc56cb90701fbfab
.l585_30:
    .quad 0x3fc5b40cb100c306
.l585_31:
    .quad 0xbfca8b9c17aa6149
.l585_32:
    .quad 0x3fd151322ac7d848
.l585_33:
    .quad 0xbfd9a4d55beab2d7
.l585_34:
    .quad 0x3fea51a6625307d3
.l585_36:
    .quad 0x402e000000000000
.l585_38:
    .quad 0x3ff0000000000000
.l585_41:
    .quad 0x3fd0000000000000
.l585_43:
    .quad 0x3fe0000000000000
.l585_44:
    .quad 0x400921fb54442d18
.l585_45:
    .quad 0x400921fb58000000
.l585_46:
    .quad 0x3e5dde9740000000
.l585_47:
    .quad 0x3ca1a62633145c07
.l585_54:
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
    movsd .l587_0(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    movsd %xmm0, 32(%rsp)
    jbe .l587_1
    movsd .l587_2(%rip), %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm4, %xmm6
    mulsd %xmm4, %xmm6
    movsd .l587_3(%rip), %xmm5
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
    je .l587_4
    movapd %xmm4, %xmm13
    jmp .l587_5
.l587_1:
    movsd .l587_6(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l587_7
    leal (,%rbx,4), %eax
    cvtsi2sd %eax, %xmm9
    xorpd %xmm10, %xmm10
    movsd .l587_8(%rip), %xmm5
    movl $1, %eax
    movl $8, %ecx
    movapd .l587_9(%rip), %xmm1
    movsd .l587_10(%rip), %xmm2
    movapd .l587_11(%rip), %xmm3
    movsd .l587_12(%rip), %xmm4
    movl $1, %edx
    movapd %xmm5, %xmm11
.l587_13:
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
    ja .l587_14
    ucomisd %xmm6, %xmm2
    ja .l587_14
    movapd %xmm5, %xmm6
    testb $2, %dl
    je .l587_15
    movapd %xmm5, %xmm6
    xorpd %xmm3, %xmm6
.l587_15:
    movapd %xmm6, %xmm7
    testb $1, %dl
    je .l587_16
    movapd %xmm4, %xmm7
.l587_16:
    movapd %xmm4, %xmm8
    je .l587_17
    movapd %xmm6, %xmm8
.l587_17:
    addsd %xmm7, %xmm11
    addsd %xmm8, %xmm10
    incl %edx
    addl $2, %eax
    addl $8, %ecx
    cmpl $60, %edx
    jne .l587_13
    jmp .l587_14
.l587_4:
    movsd .l587_8(%rip), %xmm13
.l587_5:
    addsd %xmm3, %xmm1
    movsd 8(%rsp), %xmm0
    mulsd %xmm0, %xmm0
    movsd %xmm0, 8(%rsp)
    xorpd %xmm0, %xmm0
    je .l587_18
    movapd %xmm4, %xmm0
.l587_18:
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
    movsd .l587_8(%rip), %xmm4
    xorpd %xmm10, %xmm10
    xorpd %xmm3, %xmm3
    movapd %xmm13, %xmm2
    xorpd %xmm1, %xmm1
    movsd %xmm1, 24(%rsp)
    xorpd %xmm9, %xmm9
    xorpd %xmm11, %xmm11
.l587_19:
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
    mulsd .l587_20(%rip), %xmm6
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
    je .l587_21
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
    movsd .l587_3(%rip), %xmm5
    mulsd %xmm3, %xmm14
    addsd %xmm6, %xmm14
    mulsd %xmm3, %xmm15
    addsd %xmm14, %xmm15
    subsd %xmm2, %xmm4
    subsd %xmm15, %xmm4
    movapd %xmm7, %xmm2
    mulsd .l587_12(%rip), %xmm2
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
.l587_21:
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
    xorpd .l587_11(%rip), %xmm8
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
    mulsd .l587_20(%rip), %xmm0
    subsd %xmm0, %xmm6
    divsd %xmm13, %xmm6
    movapd %xmm10, %xmm13
    addsd %xmm6, %xmm13
    subsd %xmm13, %xmm10
    addsd %xmm6, %xmm10
    testl %ebp, %ebp
    je .l587_22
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
.l587_22:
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
    andpd .l587_9(%rip), %xmm0
    movsd .l587_23(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    movsd .l587_3(%rip), %xmm5
    movsd .l587_8(%rip), %xmm4
    ja .l587_24
    leal 1(%rax), %ecx
    cmpl $90, %eax
    movl %ecx, %eax
    jne .l587_19
.l587_24:
    testl %ebp, %ebp
    je .l587_25
    xorpd %xmm1, %xmm1
    movsd 80(%rsp), %xmm0
    movsd %xmm2, (%rsp)
    movsd %xmm3, 16(%rsp)
    callq __lasm_log
    movsd .l587_3(%rip), %xmm13
    movsd .l587_26(%rip), %xmm3
    movapd %xmm0, %xmm2
    addsd %xmm3, %xmm2
    movapd %xmm2, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm2, %xmm5
    subsd %xmm4, %xmm5
    subsd %xmm5, %xmm0
    subsd %xmm4, %xmm3
    addsd %xmm0, %xmm3
    addsd .l587_27(%rip), %xmm1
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
    je .l587_28
    movsd .l587_2(%rip), %xmm3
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
    movsd .l587_8(%rip), %xmm11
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
    jmp .l587_29
.l587_7:
    xorpd %xmm10, %xmm10
    movsd .l587_8(%rip), %xmm11
.l587_14:
    movsd %xmm11, 16(%rsp)
    movsd %xmm10, (%rsp)
    leaq 56(%rsp), %rdi
    leaq 48(%rsp), %rsi
    callq sincos
    testl %ebx, %ebx
    je .l587_30
    movsd 56(%rsp), %xmm3
    movsd 48(%rsp), %xmm2
    movapd %xmm3, %xmm1
    subsd %xmm2, %xmm1
    addsd %xmm2, %xmm3
    xorpd .l587_11(%rip), %xmm3
    jmp .l587_31
.l587_30:
    movsd 48(%rsp), %xmm2
    movsd 56(%rsp), %xmm3
    movapd %xmm2, %xmm1
    addsd %xmm3, %xmm1
    subsd %xmm2, %xmm3
.l587_31:
    testl %ebp, %ebp
    movsd 32(%rsp), %xmm0
    movsd (%rsp), %xmm2
    movsd 16(%rsp), %xmm4
    je .l587_32
    mulsd %xmm3, %xmm4
    mulsd %xmm1, %xmm2
    addsd %xmm4, %xmm2
    jmp .l587_33
.l587_32:
    mulsd %xmm1, %xmm4
    mulsd %xmm3, %xmm2
    subsd %xmm2, %xmm4
    movapd %xmm4, %xmm2
.l587_33:
    mulsd .l587_34(%rip), %xmm2
    movsd %xmm2, (%rsp)
    callq sqrt
    movsd (%rsp), %xmm2
    divsd %xmm0, %xmm2
    jmp .l587_25
.l587_28:
    movapd 64(%rsp), %xmm6
    movsd 24(%rsp), %xmm7
.l587_29:
    movapd %xmm1, %xmm2
    subsd %xmm6, %xmm2
    xorpd .l587_11(%rip), %xmm6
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
    movsd .l587_35(%rip), %xmm3
    movapd %xmm0, %xmm1
    divsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    mulsd %xmm3, %xmm4
    movsd .l587_3(%rip), %xmm5
    mulsd %xmm1, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm1, %xmm6
    subsd %xmm6, %xmm5
    movapd %xmm1, %xmm6
    subsd %xmm5, %xmm6
    movsd .l587_36(%rip), %xmm7
    movapd %xmm5, %xmm8
    mulsd %xmm7, %xmm8
    subsd %xmm4, %xmm8
    movsd .l587_37(%rip), %xmm9
    mulsd %xmm9, %xmm5
    subsd %xmm5, %xmm8
    mulsd %xmm6, %xmm7
    addsd %xmm8, %xmm7
    mulsd %xmm9, %xmm6
    subsd %xmm6, %xmm7
    subsd %xmm4, %xmm0
    subsd %xmm7, %xmm0
    addsd %xmm2, %xmm0
    movsd .l587_38(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd %xmm0, %xmm2
    divsd %xmm3, %xmm2
    addsd %xmm1, %xmm2
.l587_25:
    movapd %xmm2, %xmm0
    addq $104, %rsp
    popq %rbx
    popq %rbp
    retq
    .section .rodata
    .balign 8
.l587_0:
    .quad 0x4039000000000000
.l587_2:
    .quad 0x3fe0000000000000
.l587_3:
    .quad 0x41a0000002000000
.l587_6:
    .quad 0x43b0000000000000
.l587_8:
    .quad 0x3ff0000000000000
    .balign 16
.l587_9:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l587_10:
    .quad 0x3c30000000000000
.l587_11:
    .quad 0x8000000000000000, 0x8000000000000000
.l587_12:
    .quad 0x8000000000000000
.l587_20:
    .quad 0x0000000000000000
.l587_23:
    .quad 0x3910000000000000
.l587_26:
    .quad 0x3fe2788cfc6fb619
.l587_27:
    .quad 0xbc56cb90701fbfab
.l587_34:
    .quad 0x3fe20dd750429b6d
.l587_35:
    .quad 0x3ff921fb54442d18
.l587_36:
    .quad 0x3ff921fb58000000
.l587_37:
    .quad 0x3e4dde9740000000
.l587_38:
    .quad 0xbc91a62633145c07
    .balign 4

j0:
    movapd .l588_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l588_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l588_2
    movapd %xmm1, %xmm0
    xorl %edi, %edi
    xorl %esi, %esi
    jmp __lasm_bessel
.l588_2:
    movapd %xmm0, %xmm1
    cmpordsd %xmm0, %xmm1
    andnpd %xmm0, %xmm1
    movapd %xmm1, %xmm0
    retq
    .section .rodata
    .balign 16
.l588_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l588_1:
    .quad 0x7ff0000000000000
    .balign 4

j1:
    movapd %xmm0, %xmm3
    movapd .l589_0(%rip), %xmm0
    andpd %xmm3, %xmm0
    movsd .l589_1(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l589_2
    movsd .l589_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l589_4
    mulsd .l589_5(%rip), %xmm3
    jmp .l589_6
.l589_2:
    ucomisd %xmm3, %xmm3
    jp .l589_6
    andpd .l589_7(%rip), %xmm3
    jmp .l589_6
.l589_4:
    subq $24, %rsp
    movl $1, %edi
    xorl %esi, %esi
    movapd %xmm3, (%rsp)
    callq __lasm_bessel
    movapd (%rsp), %xmm3
    movapd .l589_7(%rip), %xmm1
    xorpd %xmm0, %xmm1
    xorpd %xmm2, %xmm2
    cmpltsd %xmm2, %xmm3
    movapd %xmm3, %xmm2
    andnpd %xmm0, %xmm2
    andpd %xmm1, %xmm3
    orpd %xmm2, %xmm3
    addq $24, %rsp
.l589_6:
    movapd %xmm3, %xmm0
    retq
    .section .rodata
    .balign 16
.l589_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l589_1:
    .quad 0x7ff0000000000000
.l589_3:
    .quad 0x3e40000000000000
.l589_5:
    .quad 0x3fe0000000000000
.l589_7:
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
    je .l590_0
    xorl %edi, %edi
    movl $1, %esi
    jmp __lasm_bessel
.l590_0:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jne .l590_1
    jp .l590_1
    movsd .l590_2(%rip), %xmm1
    jmp .l590_3
.l590_1:
    ucomisd .l590_4(%rip), %xmm0
    jae .l590_3
    xorpd %xmm2, %xmm2
    movapd %xmm0, %xmm1
    cmpltsd %xmm2, %xmm1
    movsd .l590_5(%rip), %xmm2
    andpd %xmm1, %xmm2
    andnpd %xmm0, %xmm1
    orpd %xmm2, %xmm1
.l590_3:
    movapd %xmm1, %xmm0
    retq
    .section .rodata
    .balign 8
.l590_2:
    .quad 0xfff0000000000000
.l590_4:
    .quad 0x7ff0000000000000
.l590_5:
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
    je .l591_0
    movsd .l591_1(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l591_2
    mulsd .l591_3(%rip), %xmm0
    movsd .l591_4(%rip), %xmm1
    divsd %xmm0, %xmm1
    jmp .l591_5
.l591_0:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jne .l591_6
    jp .l591_6
    movsd .l591_7(%rip), %xmm1
    jmp .l591_5
.l591_2:
    movl $1, %edi
    movl $1, %esi
    jmp __lasm_bessel
.l591_6:
    ucomisd .l591_8(%rip), %xmm0
    jae .l591_5
    xorpd %xmm2, %xmm2
    movapd %xmm0, %xmm1
    cmpltsd %xmm2, %xmm1
    movsd .l591_9(%rip), %xmm2
    andpd %xmm1, %xmm2
    andnpd %xmm0, %xmm1
    orpd %xmm2, %xmm1
.l591_5:
    movapd %xmm1, %xmm0
    retq
    .section .rodata
.l591_1:
    .quad 0x3c90000000000000
.l591_3:
    .quad 0x3ff921fb54442d18
.l591_4:
    .quad 0xbff0000000000000
    .balign 8
.l591_7:
    .quad 0xfff0000000000000
.l591_8:
    .quad 0x7ff0000000000000
.l591_9:
    .quad 0x7ff8000000000000
    .balign 4

jn:
    pushq %rbx
    subq $80, %rsp
    movapd %xmm0, %xmm2
    ucomisd %xmm0, %xmm0
    jp .l592_0
    testl %edi, %edi
    js .l592_1
    movapd %xmm2, %xmm0
    jmp .l592_2
.l592_1:
    movapd .l592_3(%rip), %xmm0
    xorpd %xmm2, %xmm0
.l592_2:
    movl %edi, %ebx
    negl %ebx
    cmovsl %edi, %ebx
    cmpl $1, %ebx
    ja .l592_4
    testl %edi, %edi
    je .l592_5
    addq $80, %rsp
    popq %rbx
    jmp j1
.l592_4:
    movq %xmm2, %rax
    btrq $63, %rax
    movabsq $9218868437227405312, %rcx
    cmpq %rcx, %rax
    setne %cl
    testq %rax, %rax
    setne %al
    testb %cl, %al
    jne .l592_6
    xorpd %xmm2, %xmm2
    testb $1, %bl
    je .l592_0
    andpd .l592_3(%rip), %xmm0
    jmp .l592_7
.l592_6:
    movapd %xmm0, 64(%rsp)
    andpd .l592_8(%rip), %xmm2
    xorps %xmm0, %xmm0
    cvtsi2sd %ebx, %xmm0
    ucomisd %xmm0, %xmm2
    movapd %xmm2, 16(%rsp)
    jae .l592_9
    movsd .l592_10(%rip), %xmm1
    divsd %xmm2, %xmm1
    movsd %xmm1, 8(%rsp)
    mulsd .l592_11(%rip), %xmm0
    callq sqrt
    movsd 8(%rsp), %xmm8
    addsd %xmm0, %xmm0
    cvttsd2si %xmm0, %eax
    leal (%rbx,%rax), %ecx
    addl $60, %ecx
    xorpd %xmm6, %xmm6
    xorpd %xmm3, %xmm3
    cmpl %ebx, %ecx
    jl .l592_12
    addl %ebx, %eax
    addl $61, %eax
    movsd .l592_13(%rip), %xmm0
.l592_14:
    decl %eax
    xorps %xmm1, %xmm1
    cvtsi2sd %eax, %xmm1
    mulsd %xmm8, %xmm1
    subsd %xmm3, %xmm1
    movapd %xmm0, %xmm3
    divsd %xmm1, %xmm3
    cmpl %ebx, %eax
    jg .l592_14
.l592_12:
    leal 1(%rbx), %eax
    movsd .l592_13(%rip), %xmm0
    movsd .l592_15(%rip), %xmm1
    movsd .l592_16(%rip), %xmm2
    movsd .l592_17(%rip), %xmm7
    movapd %xmm0, %xmm9
    movapd %xmm3, 32(%rsp)
    movapd %xmm3, %xmm5
.l592_18:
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
    jne .l592_19
    movapd %xmm9, %xmm5
    movapd %xmm3, %xmm9
    jmp .l592_20
.l592_19:
    mulsd %xmm7, %xmm3
    mulsd %xmm7, %xmm9
    movapd %xmm9, %xmm5
    movapd %xmm3, %xmm9
    movapd %xmm4, %xmm6
.l592_20:
    decl %eax
    cmpl $2, %eax
    jg .l592_18
    movsd %xmm5, 48(%rsp)
    movsd %xmm9, 56(%rsp)
    movsd %xmm6, 8(%rsp)
    movapd 16(%rsp), %xmm0
    xorl %edi, %edi
    xorl %esi, %esi
    callq __lasm_bessel
    movapd 16(%rsp), %xmm2
    movapd %xmm0, %xmm4
    movsd .l592_21(%rip), %xmm0
    ucomisd %xmm2, %xmm0
    jbe .l592_22
    mulsd .l592_23(%rip), %xmm2
    jmp .l592_24
.l592_5:
    movapd .l592_8(%rip), %xmm0
    andpd %xmm2, %xmm0
    movsd .l592_25(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l592_26
    xorl %edi, %edi
    xorl %esi, %esi
    addq $80, %rsp
    popq %rbx
    jmp __lasm_bessel
.l592_9:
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
.l592_27:
    movapd %xmm0, %xmm2
    xorps %xmm0, %xmm0
    cvtsi2sd %ecx, %xmm0
    divsd %xmm1, %xmm0
    mulsd %xmm2, %xmm0
    subsd %xmm3, %xmm0
    addl $2, %ecx
    movapd %xmm2, %xmm3
    decl %eax
    jne .l592_27
.l592_28:
    movapd %xmm0, %xmm3
    testb $1, %bl
    je .l592_29
    movapd .l592_3(%rip), %xmm3
    xorpd %xmm0, %xmm3
.l592_29:
    xorpd %xmm1, %xmm1
    movapd 64(%rsp), %xmm2
    cmpnltsd %xmm1, %xmm2
    movapd %xmm2, %xmm1
    andnpd %xmm3, %xmm1
    andpd %xmm0, %xmm2
    orpd %xmm1, %xmm2
    jmp .l592_0
.l592_26:
    movapd %xmm2, %xmm0
    cmpordsd %xmm2, %xmm0
    andnpd %xmm2, %xmm0
.l592_7:
    movapd %xmm0, %xmm2
.l592_0:
    movapd %xmm2, %xmm0
    addq $80, %rsp
    popq %rbx
    retq
.l592_22:
    movapd %xmm2, %xmm0
    movl $1, %edi
    xorl %esi, %esi
    movapd %xmm4, 16(%rsp)
    callq __lasm_bessel
    movapd 16(%rsp), %xmm4
    movapd %xmm0, %xmm2
.l592_24:
    movapd .l592_8(%rip), %xmm3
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
    movsd .l592_17(%rip), %xmm4
    jbe .l592_28
    ucomisd %xmm1, %xmm0
    jne .l592_30
    jnp .l592_28
.l592_30:
    movsd .l592_31(%rip), %xmm2
.l592_32:
    mulsd %xmm4, %xmm0
    addsd %xmm2, %xmm3
    ucomisd %xmm1, %xmm3
    jbe .l592_28
    ucomisd %xmm1, %xmm0
    jne .l592_32
    jp .l592_32
    jmp .l592_28
    .section .rodata
    .balign 16
.l592_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l592_8:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l592_10:
    .quad 0x4000000000000000
.l592_11:
    .quad 0x4044000000000000
.l592_13:
    .quad 0x3ff0000000000000
.l592_15:
    .quad 0xd2b0000000000000
.l592_16:
    .quad 0x52b0000000000000
.l592_17:
    .quad 0x2d30000000000000
.l592_21:
    .quad 0x3e40000000000000
.l592_23:
    .quad 0x3fe0000000000000
.l592_25:
    .quad 0x7ff0000000000000
.l592_31:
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
    je .l593_0
    movl %edi, %ebx
    movaps %xmm0, 16(%rsp)
    callq y0
    movsd %xmm0, 8(%rsp)
    movapd 16(%rsp), %xmm0
    callq y1
    testl %ebx, %ebx
    je .l593_1
    cmpl $2, %r14d
    jb .l593_2
    ucomisd .l593_3(%rip), %xmm0
    jbe .l593_2
    movl $2, %eax
    movsd .l593_3(%rip), %xmm1
    movl $2, %ecx
    movapd 16(%rsp), %xmm3
    movsd 8(%rsp), %xmm4
.l593_4:
    movapd %xmm4, %xmm2
    movapd %xmm0, %xmm4
    xorps %xmm0, %xmm0
    cvtsi2sd %eax, %xmm0
    divsd %xmm3, %xmm0
    mulsd %xmm4, %xmm0
    subsd %xmm2, %xmm0
    cmpl %r14d, %ecx
    jae .l593_2
    incl %ecx
    addl $2, %eax
    ucomisd %xmm1, %xmm0
    ja .l593_4
.l593_2:
    cmpl $-2147483647, %ebp
    jne .l593_5
    xorpd .l593_6(%rip), %xmm0
    jmp .l593_5
.l593_0:
    xorpd %xmm3, %xmm3
    ucomisd %xmm3, %xmm0
    jne .l593_7
    jp .l593_7
    movsd .l593_3(%rip), %xmm3
    jmp .l593_8
.l593_1:
    movsd 8(%rsp), %xmm0
    jmp .l593_5
.l593_7:
    ucomisd .l593_9(%rip), %xmm0
    jae .l593_8
    xorpd %xmm1, %xmm1
    movapd %xmm0, %xmm3
    cmpltsd %xmm1, %xmm3
    movsd .l593_10(%rip), %xmm1
    andpd %xmm3, %xmm1
    andnpd %xmm0, %xmm3
    orpd %xmm1, %xmm3
.l593_8:
    cmpl $-2147483647, %ebp
    je .l593_11
    movapd %xmm3, %xmm1
    jmp .l593_12
.l593_11:
    movapd .l593_6(%rip), %xmm1
    xorpd %xmm3, %xmm1
.l593_12:
    xorpd %xmm2, %xmm2
    cmpeqsd %xmm2, %xmm0
    andpd %xmm0, %xmm1
    andnpd %xmm3, %xmm0
    orpd %xmm1, %xmm0
.l593_5:
    addq $32, %rsp
    popq %rbx
    popq %r14
    popq %rbp
    retq
    .section .rodata
    .balign 8
.l593_3:
    .quad 0xfff0000000000000
    .balign 16
.l593_6:
    .quad 0x8000000000000000, 0x8000000000000000
.l593_9:
    .quad 0x7ff0000000000000
.l593_10:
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
    je .l600_0
    pushq %rax
    xorps %xmm1, %xmm1
    callq __lasm_log
    addq $8, %rsp
    jmp .l600_1
.l600_0:
    xorps %xmm2, %xmm2
    ucomiss %xmm1, %xmm2
    jbe .l600_2
    movsd .l600_3(%rip), %xmm0
.l600_2:
    ucomiss %xmm2, %xmm1
    jne .l600_1
    jp .l600_1
    movsd .l600_4(%rip), %xmm0
.l600_1:
    cvtsd2ss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 8
.l600_3:
    .quad 0x7ff8000000000000
.l600_4:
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
    movaps .l621_0(%rip), %xmm0
    andps %xmm2, %xmm0
    movsd .l621_1(%rip), %xmm3
    ucomisd %xmm0, %xmm3
    jbe .l621_2
    pushq %rax
    xorl %edi, %edi
    xorl %esi, %esi
    callq __lasm_bessel
    addq $8, %rsp
    jmp .l621_3
.l621_2:
    ucomiss %xmm1, %xmm1
    xorps %xmm0, %xmm0
    jnp .l621_3
    movaps %xmm2, %xmm0
.l621_3:
    cvtsd2ss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 16
.l621_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l621_1:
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

__lasm_real_settle:
    movabsq $17179869184, %rcx
    xorl %eax, %eax
    movabsq $-4294967296, %rsi
    xorl %edx, %edx
.l639_0:
    cmpl $0, 24(%rdi,%rdx,4)
    jne .l639_1
    decq %rdx
    addq %rsi, %rcx
    addl $32, %eax
    cmpq $-5, %rdx
    jne .l639_0
    movl $0, 4(%rdi)
    retq
.l639_1:
    sarq $30, %rcx
    bsrl 8(%rdi,%rcx), %ecx
    xorl $31, %ecx
    leaq 6(%rdx), %rsi
    negq %rdx
    movl $4, %r8d
.l639_2:
    xorl %r10d, %r10d
    movl $0, %r9d
    cmpq %rdx, %r8
    jb .l639_3
    movl (%rdi,%rsi,4), %r9d
.l639_3:
    cmpq %rdx, %r8
    jbe .l639_4
    movl -4(%rdi,%rsi,4), %r10d
.l639_4:
    movl %r9d, %r11d
    shldl %cl, %r10d, %r11d
    testl %ecx, %ecx
    cmovel %r9d, %r11d
    movl %r11d, 8(%rdi,%r8,4)
    decq %rsi
    addq $-1, %r8
    jb .l639_2
    movl 4(%rdi), %edx
    subl %ecx, %edx
    subl %eax, %edx
    movl %edx, 4(%rdi)
    retq

__lasm_real_of:
    fldt 8(%rsp)
    fld %st(0)
    fstpt -40(%rsp)
    wait
    movl -32(%rsp), %eax
    fld %st(0)
    fstpt -40(%rsp)
    wait
    movl -32(%rsp), %ecx
    shrl $15, %ecx
    andl $1, %ecx
    movl %ecx, (%rdi)
    movl $2, %ecx
.l640_0:
    movl $0, (%rdi,%rcx,4)
    incq %rcx
    cmpq $7, %rcx
    jne .l640_0
    andl $32767, %eax
    fstpt -24(%rsp)
    wait
    movq -24(%rsp), %rcx
    movq %rcx, 20(%rdi)
    cmpl $1, %eax
    adcl $-16382, %eax
    movl %eax, 4(%rdi)
    jmp __lasm_real_settle

__lasm_real_whole:
    movl %esi, %eax
    shrl $31, %eax
    movl %eax, (%rdi)
    movl $32, 4(%rdi)
    movl $2, %eax
.l641_0:
    movl $0, (%rdi,%rax,4)
    incq %rax
    cmpq $6, %rax
    jne .l641_0
    movl %esi, %eax
    negl %eax
    cmovsl %esi, %eax
    movl %eax, 24(%rdi)
    jmp __lasm_real_settle

__lasm_real_constant:
    movslq %esi, %rax
    shlq $2, %rax
    leaq (%rax,%rax,8), %rax
    addq $__lasm_real_constants, %rax
    movl $0, (%rdi)
    movl 4(%rax), %ecx
    movl %ecx, 4(%rdi)
    xorl %ecx, %ecx
.l642_0:
    movl 16(%rax,%rcx,4), %edx
    movl %edx, 8(%rdi,%rcx,4)
    incq %rcx
    cmpq $5, %rcx
    jne .l642_0
    retq

__lasm_real_add:
    pushq %rbx
    subq $64, %rsp
    movq %rdi, %rbx
    cmpl $0, 24(%rdx)
    je .l643_0
    cmpl $0, 24(%rsi)
    je .l643_1
    movups (%rsi), %xmm0
    movups 12(%rsi), %xmm1
    movups %xmm1, 12(%rsp)
    movaps %xmm0, (%rsp)
    movups (%rdx), %xmm0
    movups 12(%rdx), %xmm1
    movaps %xmm0, 32(%rsp)
    xorl %ecx, 32(%rsp)
    movups %xmm1, 44(%rsp)
    movl 4(%rsp), %eax
    movl 36(%rsp), %edx
    cmpl %edx, %eax
    jge .l643_2
    movups 44(%rsp), %xmm0
    movups %xmm0, 12(%rsp)
    movaps 32(%rsp), %xmm0
    movaps %xmm0, (%rsp)
    movups (%rsi), %xmm0
    movups 12(%rsi), %xmm1
    movaps %xmm0, 32(%rsp)
    movups %xmm1, 44(%rsp)
    movl 4(%rsp), %eax
    movl 36(%rsp), %edx
.l643_2:
    movl %eax, %ecx
    subl %edx, %ecx
    leal 31(%rcx), %edx
    testl %ecx, %ecx
    cmovnsl %ecx, %edx
    sarl $5, %edx
    movslq %edx, %rdx
    leaq (%rsp,%rdx,4), %rsi
    addq $44, %rsi
    xorl %edi, %edi
.l643_3:
    leaq (%rdx,%rdi), %r10
    movl $0, %r8d
    movl $0, %r9d
    cmpq $4, %r10
    jg .l643_4
    leaq (%rdx,%rdi), %r9
    addq $-4, %r9
    movl -4(%rsi,%rdi,4), %r8d
    testq %r9, %r9
    je .l643_5
    movl (%rsi,%rdi,4), %r9d
    jmp .l643_4
.l643_5:
    xorl %r9d, %r9d
.l643_4:
    shrdl %cl, %r9d, %r8d
    movl %r8d, 40(%rsp,%rdi,4)
    incq %rdi
    cmpq $5, %rdi
    jne .l643_3
    movl (%rsp), %ecx
    cmpl 32(%rsp), %ecx
    jne .l643_6
    movl $2, %ecx
    xorl %edx, %edx
.l643_7:
    movl (%rsp,%rcx,4), %edi
    addq %rdx, %rdi
    movl 32(%rsp,%rcx,4), %esi
    addq %rdi, %rsi
    movl %esi, (%rsp,%rcx,4)
    movq %rsi, %rdx
    shrq $32, %rdx
    incq %rcx
    cmpq $7, %rcx
    jne .l643_7
    shrq $32, %rsi
    je .l643_8
    movl 8(%rsp), %ecx
    xorl %edx, %edx
.l643_9:
    movl %ecx, %esi
    movl 12(%rsp,%rdx,4), %ecx
    shrdl $1, %ecx, %esi
    movl %esi, 8(%rsp,%rdx,4)
    incq %rdx
    cmpq $4, %rdx
    jne .l643_9
    movl $1, %esi
    shldl $31, %ecx, %esi
    movl %esi, 8(%rsp,%rdx,4)
    incl %eax
    movl %eax, 4(%rsp)
    jmp .l643_8
.l643_0:
    movups (%rsi), %xmm0
    movups 12(%rsi), %xmm1
    movups %xmm1, 12(%rbx)
    movups %xmm0, (%rbx)
    jmp .l643_10
.l643_1:
    movups (%rdx), %xmm0
    movups 12(%rdx), %xmm1
    movups %xmm0, (%rbx)
    movups %xmm1, 12(%rbx)
    xorl %ecx, (%rbx)
    jmp .l643_10
.l643_6:
    movl $2, %eax
    xorl %esi, %esi
.l643_11:
    movl (%rsp,%rax,4), %edx
    addq %rsi, %rdx
    movl 32(%rsp,%rax,4), %esi
    subq %rsi, %rdx
    movl %edx, (%rsp,%rax,4)
    movq %rdx, %rsi
    sarq $63, %rsi
    incq %rax
    cmpq $7, %rax
    jne .l643_11
    testq %rdx, %rdx
    jns .l643_12
    xorl $1, %ecx
    movl %ecx, (%rsp)
    movl $1, %ecx
    movl $2, %eax
.l643_13:
    movl (%rsp,%rax,4), %edx
    notl %edx
    addq %rcx, %rdx
    movl %edx, (%rsp,%rax,4)
    shrq $32, %rdx
    incq %rax
    movq %rdx, %rcx
    cmpq $7, %rax
    jne .l643_13
.l643_12:
    movq %rsp, %rdi
    callq __lasm_real_settle
.l643_8:
    movups 12(%rsp), %xmm0
    movups %xmm0, 12(%rbx)
    movl (%rsp), %eax
    movl %eax, (%rbx)
    movl 4(%rsp), %eax
    movl %eax, 4(%rbx)
    movq 8(%rsp), %rax
    movq %rax, 8(%rbx)
.l643_10:
    addq $64, %rsp
    popq %rbx
    retq

__lasm_real_mul:
    cmpl $0, 24(%rsi)
    je .l644_0
    cmpl $0, 24(%rdx)
    je .l644_0
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    movl (%rdx), %ecx
    movl 4(%rdx), %eax
    xorl (%rsi), %ecx
    addl 4(%rsi), %eax
    addq $20, %rdx
    movl $3, %r9d
    xorl %r10d, %r10d
    xorl %r8d, %r8d
.l644_1:
    leal -4(%r9), %r11d
    cmpq $5, %r9
    cmovbl %r10d, %r11d
    cmpl $4, %r11d
    jg .l644_2
    movslq %r11d, %rbx
    cmpq $4, %r9
    movl $4, %r11d
    cmovlq %r9, %r11
    leaq -1(%rbx), %r14
    shlq $2, %rbx
    movq %rdx, %r15
    subq %rbx, %r15
    xorl %ebx, %ebx
.l644_3:
    movl 12(%rsi,%r14,4), %r12d
    movl (%r15), %r13d
    imulq %r12, %r13
    movl %r13d, %r12d
    addq %r12, %r8
    shrq $32, %r13
    addq %r13, %rbx
    incq %r14
    addq $-4, %r15
    cmpq %r11, %r14
    jl .l644_3
    jmp .l644_4
.l644_2:
    xorl %ebx, %ebx
.l644_4:
    movl %r8d, -44(%rsp,%r9,4)
    shrq $32, %r8
    addq %rbx, %r8
    incq %r9
    addq $4, %rdx
    cmpq $9, %r9
    jne .l644_1
    movl %r8d, -8(%rsp)
    movl $2, %edx
.l644_5:
    movl -32(%rsp,%rdx,4), %esi
    testl %r8d, %r8d
    js .l644_6
    movl -36(%rsp,%rdx,4), %r9d
    shldl $1, %r9d, %esi
.l644_6:
    movl %esi, (%rdi,%rdx,4)
    incq %rdx
    cmpq $7, %rdx
    jne .l644_5
    movl %ecx, (%rdi)
    notl %r8d
    sarl $31, %r8d
    addl %r8d, %eax
    movl %eax, 4(%rdi)
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    retq
.l644_0:
    xorl %esi, %esi
    jmp __lasm_real_whole

__lasm_real_times:
    testl %edx, %edx
    je .l645_0
    cmpl $0, 24(%rsi)
    je .l645_0
    movl %edx, %eax
    movl $2, %ecx
    xorl %r8d, %r8d
.l645_1:
    movl (%rsi,%rcx,4), %edx
    imulq %rax, %rdx
    addq %rdx, %r8
    movl %r8d, (%rdi,%rcx,4)
    shrq $32, %r8
    incq %rcx
    cmpq $7, %rcx
    jne .l645_1
    movl (%rsi), %eax
    movl %eax, (%rdi)
    movl 4(%rsi), %esi
    movl %esi, 4(%rdi)
    testq %r8, %r8
    je .l645_2
    bsrl %r8d, %eax
    xorl $31, %eax
    movl $32, %edx
    subl %eax, %edx
    xorl %r9d, %r9d
.l645_3:
    movl %r8d, %r10d
    cmpq $4, %r9
    je .l645_4
    movl 12(%rdi,%r9,4), %r10d
.l645_4:
    testl %eax, %eax
    je .l645_5
    movl 8(%rdi,%r9,4), %r11d
    movl %edx, %ecx
    shrl %cl, %r11d
    movl %eax, %ecx
    shll %cl, %r10d
    orl %r11d, %r10d
.l645_5:
    movl %r10d, 8(%rdi,%r9,4)
    incq %r9
    cmpq $5, %r9
    jne .l645_3
    addl %edx, %esi
    movl %esi, 4(%rdi)
.l645_2:
    retq
.l645_0:
    xorl %esi, %esi
    jmp __lasm_real_whole

__lasm_real_part:
    movl %edx, %r8d
    movl $20, %ecx
    xorl %edx, %edx
.l646_0:
    movl 4(%rsi,%rcx), %eax
    orq %rdx, %rax
    xorl %edx, %edx
    divq %r8
    movl %eax, -24(%rsp,%rcx)
    shlq $32, %rdx
    addq $-4, %rcx
    jne .l646_0
    movq %rdx, %rax
    xorl %edx, %edx
    divq %r8
    movl %eax, -24(%rsp,%rcx)
    bsrl -4(%rsp), %ecx
    xorl $31, %ecx
    movl $2, %eax
.l646_1:
    movl -28(%rsp,%rax,4), %edx
    testl %ecx, %ecx
    je .l646_2
    movl -32(%rsp,%rax,4), %r8d
    shldl %cl, %r8d, %edx
.l646_2:
    movl %edx, (%rdi,%rax,4)
    incq %rax
    cmpq $7, %rax
    jne .l646_1
    movl (%rsi), %eax
    movl %eax, (%rdi)
    movl 4(%rsi), %eax
    subl %ecx, %eax
    movl %eax, 4(%rdi)
    retq

__lasm_real_div:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $184, %rsp
    movq %rdi, %rbx
    movups (%rdx), %xmm0
    movups 12(%rdx), %xmm1
    movups %xmm1, 28(%rsp)
    movaps %xmm0, 16(%rsp)
    movups (%rsi), %xmm0
    movups 12(%rsi), %xmm1
    movups %xmm1, 76(%rsp)
    movaps %xmm0, 64(%rsp)
    cmpl $0, 24(%rsi)
    je .l647_0
    movl 4(%rdx), %ebp
    movl $0, 20(%rsp)
    movl $1, %eax
    xorps %xmm0, %xmm0
    cvtsi2sd %eax, %xmm0
    movl 40(%rsp), %eax
    cvtsi2sd %rax, %xmm2
    mulsd .l647_1(%rip), %xmm2
    movl 36(%rsp), %eax
    xorps %xmm1, %xmm1
    cvtsi2sd %rax, %xmm1
    addsd %xmm2, %xmm1
    mulsd .l647_2(%rip), %xmm1
    cmpl $0, 16(%rsp)
    je .l647_3
    xorpd .l647_4(%rip), %xmm1
.l647_3:
    divsd %xmm1, %xmm0
    movsd %xmm0, 56(%rsp)
    fldl 56(%rsp)
    fstpt (%rsp)
    wait
    leaq 156(%rsp), %r14
    movq %r14, %rdi
    callq __lasm_real_of
    leaq 100(%rsp), %r12
    movq %r12, %rdi
    movl $2, %esi
    callq __lasm_real_whole
    leaq 128(%rsp), %r15
    leaq 16(%rsp), %r13
    movq %r15, %rdi
    movq %r13, %rsi
    movq %r14, %rdx
    callq __lasm_real_mul
    movq %r15, %rdi
    movq %r12, %rsi
    movq %r15, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    movq %r14, %rdi
    movq %r14, %rsi
    movq %r15, %rdx
    callq __lasm_real_mul
    movq %r12, %rdi
    movl $2, %esi
    callq __lasm_real_whole
    movq %r15, %rdi
    movq %r13, %rsi
    movq %r14, %rdx
    callq __lasm_real_mul
    movq %r15, %rdi
    movq %r12, %rsi
    movq %r15, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    movq %r14, %rdi
    movq %r14, %rsi
    movq %r15, %rdx
    callq __lasm_real_mul
    subl %ebp, 4(%r14)
    leaq 64(%rsp), %rsi
    movq %rbx, %rdi
    movq %r14, %rdx
    callq __lasm_real_mul
    jmp .l647_5
.l647_0:
    movupd (%rsi), %xmm0
    movupd 12(%rsi), %xmm1
    movupd %xmm1, 12(%rbx)
    movupd %xmm0, (%rbx)
.l647_5:
    addq $184, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
    .balign 8
.l647_1:
    .quad 0x41f0000000000000
.l647_2:
    .quad 0x3bf0000000000000
    .balign 16
.l647_4:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

__lasm_real_root:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $152, %rsp
    movq %rdi, %rbx
    movups (%rsi), %xmm0
    movups 12(%rsi), %xmm1
    movups %xmm1, 28(%rsp)
    movaps %xmm0, 16(%rsp)
    cmpl $0, 24(%rsi)
    je .l648_0
    movl 20(%rsp), %ebp
    movl 36(%rsp), %ecx
    movl %ebp, %eax
    andl $1, %eax
    movl %eax, 20(%rsp)
    movl $1, %edx
    xorps %xmm0, %xmm0
    cvtsi2sd %edx, %xmm0
    movl 40(%rsp), %edx
    cvtsi2sd %rdx, %xmm2
    mulsd .l648_1(%rip), %xmm2
    xorps %xmm1, %xmm1
    cvtsi2sd %rcx, %xmm1
    addsd %xmm2, %xmm1
    mulsd .l648_2(%rip), %xmm1
    cmpl $0, 16(%rsp)
    je .l648_3
    xorpd .l648_4(%rip), %xmm1
.l648_3:
    shlq $52, %rax
    movabsq $4607182418800017408, %rcx
    addq %rax, %rcx
    movq %rcx, %xmm2
    mulsd %xmm1, %xmm2
    xorps %xmm1, %xmm1
    sqrtsd %xmm2, %xmm1
    divsd %xmm1, %xmm0
    movsd %xmm0, 56(%rsp)
    fldl 56(%rsp)
    fstpt (%rsp)
    wait
    leaq 124(%rsp), %r14
    movq %r14, %rdi
    callq __lasm_real_of
    leaq 68(%rsp), %r13
    movq %r13, %rdi
    movl $3, %esi
    callq __lasm_real_whole
    leaq 96(%rsp), %r12
    movq %r12, %rdi
    movq %r14, %rsi
    movq %r14, %rdx
    callq __lasm_real_mul
    leaq 16(%rsp), %r15
    movq %r12, %rdi
    movq %r12, %rsi
    movq %r15, %rdx
    callq __lasm_real_mul
    movq %r12, %rdi
    movq %r13, %rsi
    movq %r12, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    movq %r14, %rdi
    movq %r14, %rsi
    movq %r12, %rdx
    callq __lasm_real_mul
    decl 4(%r14)
    movq %r12, %rdi
    movq %r14, %rsi
    movq %r14, %rdx
    callq __lasm_real_mul
    movq %r12, %rdi
    movq %r12, %rsi
    movq %r15, %rdx
    callq __lasm_real_mul
    movq %r12, %rdi
    movq %r13, %rsi
    movq %r12, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    movq %r14, %rdi
    movq %r14, %rsi
    movq %r12, %rdx
    callq __lasm_real_mul
    decl 4(%r14)
    sarl %ebp
    movq %rbx, %rdi
    movq %r15, %rsi
    movq %r14, %rdx
    callq __lasm_real_mul
    addl %ebp, 4(%rbx)
    jmp .l648_5
.l648_0:
    movupd (%rsi), %xmm0
    movupd 12(%rsi), %xmm1
    movupd %xmm1, 12(%rbx)
    movupd %xmm0, (%rbx)
.l648_5:
    addq $152, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
    .balign 8
.l648_1:
    .quad 0x41f0000000000000
.l648_2:
    .quad 0x3bf0000000000000
    .balign 16
.l648_4:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

__lasm_real_round:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $56, %rsp
    movl %esi, %ebp
    movq %rdi, %rbx
    movl (%rdi), %r15d
    movl 4(%rdi), %r14d
    callq __lasm_rounding
    testl %eax, %eax
    je .l649_0
    cmpl $3, %eax
    jne .l649_1
    movl $-1, %eax
    jmp .l649_0
.l649_1:
    cmpl $1, %eax
    sete %al
    testl %r15d, %r15d
    setne %cl
    xorb %al, %cl
    movzbl %cl, %eax
    negl %eax
    orl $1, %eax
.l649_0:
    cmpl $0, 24(%rbx)
    je .l649_2
    cmpl $16384, %r14d
    jg .l649_3
    leal -1(%r14), %ecx
    leal 16445(%r14), %edx
    cmpl $-16381, %r14d
    movl $64, %esi
    cmovll %edx, %esi
    movl $-16382, %edx
    cmovgel %ecx, %edx
    testl %esi, %esi
    js .l649_4
    movl $160, %ecx
    subl %esi, %ecx
    movl %ecx, %edi
    shrl $5, %edi
    andl $31, %ecx
    leaq (%rbx,%rdi,4), %r8
    addq $12, %r8
    xorl %r9d, %r9d
.l649_5:
    leaq (%rdi,%r9), %r14
    movl $0, %r10d
    movl $0, %r11d
    cmpq $4, %r14
    ja .l649_6
    leaq (%rdi,%r9), %r11
    addq $-4, %r11
    movl -4(%r8,%r9,4), %r10d
    testq %r11, %r11
    je .l649_7
    movl (%r8,%r9,4), %r11d
    jmp .l649_6
.l649_7:
    xorl %r11d, %r11d
.l649_6:
    movl %r10d, %r14d
    shrdl %cl, %r11d, %r14d
    testl %ecx, %ecx
    cmovel %r10d, %r14d
    movl %r14d, 16(%rsp,%r9,4)
    incq %r9
    cmpq $4, %r9
    jne .l649_5
    movl %esi, %r8d
    shrl $5, %r8d
    movl %esi, %ecx
    andl $31, %ecx
    movb $1, %r9b
    xorl %r10d, %r10d
.l649_8:
    leaq (%r10,%r8), %rdi
    movl $4, %r11d
    subq %rdi, %r11
    movl 8(%rbx,%r11,4), %r11d
    movl $3, %r14d
    subq %rdi, %r14
    movl 8(%rbx,%r14,4), %edi
    movl %r11d, %r14d
    shldl %cl, %edi, %r14d
    testl %ecx, %ecx
    cmovel %r11d, %r14d
    movl %r14d, 48(%rsp,%r10,4)
    movl $1, %r10d
    xorl %edi, %edi
    testb $1, %r9b
    movl $0, %r9d
    jne .l649_8
    testl %ebp, %ebp
    jne .l649_9
    movl $3, %ecx
    subl %r8d, %ecx
    movslq %ecx, %rcx
    xorl %r8d, %r8d
    xorl %edi, %edi
.l649_10:
    movl $0, %r9d
    cmpq %rcx, %r8
    jge .l649_11
    movl 8(%rbx,%r8,4), %r9d
.l649_11:
    orl %r9d, %edi
    leaq 1(%r8), %r9
    cmpq $4, %r8
    movq %r9, %r8
    jb .l649_10
.l649_9:
    movl 48(%rsp), %r8d
    movl 52(%rsp), %ecx
    movl %ecx, %r10d
    shrl $24, %r10d
    movl %ecx, %r9d
    orl %edi, %r9d
    testl %ebp, %ebp
    setne %r11b
    cmovnel %r10d, %r9d
    orl $-256, %r10d
    andl %r8d, %r10d
    cmpl $-1, %r10d
    sete %r10b
    andb %r11b, %r10b
    orl %r8d, %r9d
    je .l649_12
    testb %r10b, %r10b
    jne .l649_12
    movl $1, %r11d
    cvtsi2ss %r11d, %xmm0
    addss .l649_13(%rip), %xmm0
    movss %xmm0, (%rsp)
    movss %xmm0, 12(%rsp)
    movss (%rsp), %xmm0
    mulss 12(%rsp), %xmm0
    movss %xmm0, (%rsp)
    cmpl $63, %esi
    jg .l649_12
    movl $8388608, %esi
    movl %esi, (%rsp)
    movl %esi, 12(%rsp)
    movss (%rsp), %xmm0
    mulss 12(%rsp), %xmm0
    movss %xmm0, (%rsp)
.l649_12:
    testl %ebp, %ebp
    je .l649_14
    cmpl $-2147483648, %r8d
    jne .l649_15
    movb $1, %r11b
    cmpl $16777216, %ecx
    jb .l649_16
.l649_15:
    cmpl $2147483647, %r8d
    sete %sil
    cmpl $-16777216, %ecx
    setae %r11b
    andb %sil, %r11b
.l649_16:
    testl %eax, %eax
    sete %sil
    jne .l649_17
    testb %r11b, %r11b
    je .l649_17
    testb $1, 16(%rsp)
    jne .l649_18
    jmp .l649_19
.l649_2:
    cmpl $0, (%rbx)
    movl $0, 44(%rsp)
    fildl 44(%rsp)
    fldz
    fchs
    fcmove %st(1), %st
    fstp %st(1)
    wait
    jmp .l649_20
.l649_4:
    movl $8388608, %ecx
    movl %ecx, 16(%rsp)
    movl %ecx, (%rsp)
    movss 16(%rsp), %xmm0
    mulss (%rsp), %xmm0
    movss %xmm0, 16(%rsp)
    xorl %ecx, %ecx
.l649_21:
    testl %eax, %eax
    setg %dl
    testq %rcx, %rcx
    sete %sil
    andb %dl, %sil
    movzbl %sil, %edx
    movl %edx, 16(%rsp,%rcx,4)
    incq %rcx
    cmpq $4, %rcx
    jne .l649_21
    movl (%rbx), %eax
    movl 16(%rsp), %ecx
    movl 20(%rsp), %edx
    movl %ecx, (%rsp)
    movl %edx, 4(%rsp)
    shrl $31, %edx
    shll $15, %eax
    orl %edx, %eax
    jmp .l649_22
.l649_14:
    testl %eax, %eax
    sete %sil
.l649_17:
    testb %r10b, %r10b
    jne .l649_18
    testl %r9d, %r9d
    je .l649_19
    testb %sil, %sil
    je .l649_23
    movl %r8d, %esi
    shrl $31, %esi
    testl %ebp, %ebp
    jne .l649_24
    testl %r8d, %r8d
    jns .l649_24
    movl 16(%rsp), %esi
    andl $1, %esi
    leal (%rsi,%r8,2), %esi
    orl %esi, %edi
    xorl %esi, %esi
    orl %ecx, %edi
    setne %sil
    jmp .l649_24
.l649_23:
    xorl %esi, %esi
    testl %eax, %eax
    setg %sil
.l649_24:
    testl %esi, %esi
    je .l649_19
.l649_18:
    xorl %ecx, %ecx
.l649_25:
    incl 16(%rsp,%rcx,4)
    jne .l649_26
    leaq 1(%rcx), %rsi
    cmpq $3, %rcx
    movq %rsi, %rcx
    jne .l649_25
.l649_26:
    cmpl $0, 24(%rsp)
    je .l649_19
    movl $-2147483648, 20(%rsp)
    incl %edx
.l649_19:
    cmpl $16383, %edx
    jg .l649_3
    movl (%rbx), %eax
    movl 16(%rsp), %ecx
    movl 20(%rsp), %esi
    leal 16383(%rdx), %edi
    xorl %r8d, %r8d
    testl %esi, %esi
    cmovsl %edi, %r8d
    cmpl $-16382, %edx
    cmovnel %edi, %r8d
    movl %ecx, (%rsp)
    movl %esi, 4(%rsp)
    shll $15, %eax
    orl %r8d, %eax
.l649_22:
    movl %eax, 8(%rsp)
    fldt (%rsp)
    wait
    jmp .l649_20
.l649_3:
    movl $2130706432, %ecx
    movl %ecx, (%rsp)
    movl %ecx, 12(%rsp)
    movss (%rsp), %xmm0
    mulss 12(%rsp), %xmm0
    movss %xmm0, (%rsp)
    movl (%rbx), %ecx
    testl %eax, %eax
    js .l649_27
    xorl %eax, %eax
    testl %ecx, %ecx
    sete %al
    shll $4, %eax
    fldt .l649_28(%rax)
    wait
    jmp .l649_20
.l649_27:
    xorl %eax, %eax
    testl %ecx, %ecx
    sete %al
    shll $4, %eax
    fldt .l649_29(%rax)
    wait
.l649_20:
    addq $56, %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
    .balign 4
.l649_13:
    .long 0x35800000
.l649_28:
    .quad 0x8000000000000000
    .short 0xffff
    .zero 6
    .quad 0x8000000000000000
    .short 0x7fff
    .zero 6
    .balign 16
.l649_29:
    .quad 0xffffffffffffffff
    .short 0xfffe
    .zero 6
    .quad 0xffffffffffffffff
    .short 0x7ffe
    .zero 6
    .balign 4

__lasm_real_take:
    movl $1, %esi
    jmp __lasm_real_round

__lasm_real_exact:
    xorl %esi, %esi
    jmp __lasm_real_round

__lasm_real_log_near:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $136, %rsp
    movq %rsi, %r14
    movq %rdi, %rbx
    leaq 20(%rsp), %r15
    movq %r15, %rdi
    movl $2, %esi
    callq __lasm_real_whole
    xorl %ebp, %ebp
    movq %r15, %rdi
    movq %r15, %rsi
    movq %r14, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movq %r15, %rdi
    movq %r14, %rsi
    movq %r15, %rdx
    callq __lasm_real_div
    leaq 108(%rsp), %rdi
    movq %r15, %rsi
    movq %r15, %rdx
    callq __lasm_real_mul
    movups (%r15), %xmm0
    movups 12(%r15), %xmm1
    movups %xmm1, 60(%rsp)
    movaps %xmm0, 48(%rsp)
    cmpl $0, 24(%r15)
    je .l652_0
    movq %rbx, 8(%rsp)
    movl $3, %ebp
    leaq 48(%rsp), %r14
    leaq 80(%rsp), %r12
    leaq 20(%rsp), %r13
.l652_1:
    movq %r14, %rdi
    movq %r14, %rsi
    leaq 108(%rsp), %rdx
    callq __lasm_real_mul
    movq %r12, %rdi
    movq %r14, %rsi
    movl %ebp, %edx
    callq __lasm_real_part
    movl 84(%rsp), %r15d
    movl 24(%rsp), %ebx
    movl $-160, %eax
    addl %eax, %ebx
    cmpl %ebx, %r15d
    jl .l652_2
    movq %r13, %rdi
    movq %r13, %rsi
    movq %r12, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    addl $2, %ebp
    cmpl $0, 44(%rsp)
    jne .l652_1
.l652_2:
    xorl %ebp, %ebp
    cmpl %ebx, %r15d
    setl %bpl
    movq 8(%rsp), %rbx
.l652_0:
    addl %ebp, 24(%rsp)
    movups 32(%rsp), %xmm0
    movups %xmm0, 12(%rbx)
    movups 20(%rsp), %xmm0
    movups %xmm0, (%rbx)
    addq $136, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

__lasm_real_grow:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $120, %rsp
    movq %rdi, %rbx
    movl 24(%rsi), %eax
    cvtsi2sd %rax, %xmm1
    mulsd .l653_0(%rip), %xmm1
    movl 4(%rsi), %eax
    movl 20(%rsi), %ecx
    cvtsi2sd %rcx, %xmm0
    addsd %xmm1, %xmm0
    mulsd .l653_1(%rip), %xmm0
    cmpl $-901, %eax
    jg .l653_2
    xorl %eax, %eax
    xorps %xmm1, %xmm1
    cvtsi2sd %eax, %xmm1
    jmp .l653_3
.l653_2:
    cmpl $0, (%rsi)
    je .l653_4
    xorpd .l653_5(%rip), %xmm0
.l653_4:
    addl $1023, %eax
    shlq $52, %rax
    movq %rax, %xmm1
    mulsd %xmm0, %xmm1
.l653_3:
    mulsd .l653_6(%rip), %xmm1
    xorl %eax, %eax
    xorps %xmm0, %xmm0
    cvtsi2sd %eax, %xmm0
    comisd %xmm1, %xmm0
    jbe .l653_7
    subsd .l653_8(%rip), %xmm1
    jmp .l653_9
.l653_7:
    addsd .l653_8(%rip), %xmm1
.l653_9:
    cvttsd2si %xmm1, %ebp
    movups (%rsi), %xmm0
    movups 12(%rsi), %xmm1
    movups %xmm1, 44(%rsp)
    movaps %xmm0, 32(%rsp)
    testl %ebp, %ebp
    je .l653_10
    leaq 80(%rsp), %r14
    movq %r14, %rdi
    movl $1, %esi
    callq __lasm_real_constant
    movl %ebp, %edx
    negl %edx
    cmovsl %ebp, %edx
    movq %r14, %rdi
    movq %r14, %rsi
    callq __lasm_real_times
    movl %ebp, %eax
    shrl $31, %eax
    movl %eax, (%r14)
    leaq 32(%rsp), %rdi
    movq %rdi, %rsi
    movq %r14, %rdx
    movl $1, %ecx
    callq __lasm_real_add
.l653_10:
    cmpl $0, 56(%rsp)
    je .l653_11
    movq %rbx, 72(%rsp)
    leaq 32(%rsp), %rdx
    addl $-8, 4(%rdx)
    movups 12(%rdx), %xmm0
    movups %xmm0, 12(%rsp)
    movaps (%rdx), %xmm1
    movaps %xmm1, (%rsp)
    leaq 80(%rsp), %r14
    movups %xmm0, 12(%r14)
    movaps %xmm1, (%r14)
    movq %r14, %rdi
    movq %r14, %rsi
    callq __lasm_real_mul
    movq %r14, %rdi
    movq %r14, %rsi
    movl $2, %edx
    callq __lasm_real_part
    movl $-160, %ebx
    movl 4(%rsp), %eax
    addl %ebx, %eax
    cmpl %eax, 4(%r14)
    jl .l653_12
    movl $3, %r14d
    movq %rsp, %r15
    leaq 80(%rsp), %r12
    leaq 32(%rsp), %r13
.l653_13:
    movq %r15, %rdi
    movq %r15, %rsi
    movq %r12, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movq %r12, %rdi
    movq %r12, %rsi
    movq %r13, %rdx
    callq __lasm_real_mul
    movq %r12, %rdi
    movq %r12, %rsi
    movl %r14d, %edx
    callq __lasm_real_part
    movl 4(%rsp), %eax
    addl %ebx, %eax
    incl %r14d
    cmpl %eax, 84(%rsp)
    jge .l653_13
.l653_12:
    movl $8, %ebx
    leaq 80(%rsp), %r14
    movq %rsp, %r15
.l653_14:
    movq %r14, %rdi
    movq %r15, %rsi
    movq %r15, %rdx
    callq __lasm_real_mul
    incl 4(%rsp)
    movq %r15, %rdi
    movq %r15, %rsi
    movq %r14, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    decl %ebx
    jne .l653_14
    movups 12(%rsp), %xmm0
    movq 72(%rsp), %rax
    movups %xmm0, 12(%rax)
    movaps (%rsp), %xmm0
    movups %xmm0, (%rax)
    jmp .l653_15
.l653_11:
    movups 44(%rsp), %xmm0
    movups %xmm0, 12(%rbx)
    movaps 32(%rsp), %xmm0
    movups %xmm0, (%rbx)
.l653_15:
    movl %ebp, %eax
    addq $120, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
    .balign 8
.l653_0:
    .quad 0x41f0000000000000
.l653_1:
    .quad 0x3bf0000000000000
    .balign 16
.l653_5:
    .quad 0x8000000000000000, 0x8000000000000000
.l653_6:
    .quad 0x3ff71547652b82fe
.l653_8:
    .quad 0x3fe0000000000000
    .balign 4

__lasm_real_exp:
    pushq %rbp
    pushq %r14
    pushq %rbx
    subq $32, %rsp
    movq %rdi, %rbx
    callq __lasm_real_grow
    movl %eax, %ebp
    leaq 4(%rsp), %r14
    movq %r14, %rdi
    movl $1, %esi
    callq __lasm_real_whole
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    addl %ebp, 4(%rbx)
    addq $32, %rsp
    popq %rbx
    popq %r14
    popq %rbp
    retq

__lasm_real_exp_less:
    pushq %rbp
    pushq %r14
    pushq %rbx
    subq $32, %rsp
    movq %rdi, %rbx
    callq __lasm_real_grow
    testl %eax, %eax
    je .l655_0
    movl %eax, %ebp
    leaq 4(%rsp), %r14
    movq %r14, %rdi
    movl $1, %esi
    callq __lasm_real_whole
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    addl %ebp, 4(%rbx)
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    movl $1, %ecx
    callq __lasm_real_add
.l655_0:
    addq $32, %rsp
    popq %rbx
    popq %r14
    popq %rbp
    retq

__lasm_real_log_parts:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    subq $176, %rsp
    movq %rdi, %r14
    movups (%rsi), %xmm0
    movupd 12(%rsi), %xmm1
    movupd %xmm1, 28(%rsp)
    movaps %xmm0, 16(%rsp)
    movl 4(%rsi), %ebx
    movl $0, 20(%rsp)
    movl 40(%rsp), %ebp
    cmpl $-1257966798, %ebp
    ja .l656_0
    decl %ebx
    movl $1, 20(%rsp)
    movsd .l656_1(%rip), %xmm0
    jmp .l656_2
.l656_0:
    movsd .l656_3(%rip), %xmm0
.l656_2:
    movsd %xmm0, 48(%rsp)
    leaq 120(%rsp), %r15
    movq %r15, %rdi
    movl $1, %esi
    callq __lasm_real_whole
    leaq 92(%rsp), %r12
    leaq 16(%rsp), %rsi
    movq %r12, %rdi
    movq %r15, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    cmpl $-9, 4(%r12)
    jg .l656_4
    leaq 92(%rsp), %rsi
    movq %r14, %rdi
    callq __lasm_real_log_near
    jmp .l656_5
.l656_4:
    movl %ebp, %eax
    xorps %xmm1, %xmm1
    cvtsi2sd %rax, %xmm1
    mulsd .l656_6(%rip), %xmm1
    movl 36(%rsp), %eax
    xorps %xmm0, %xmm0
    cvtsi2sd %rax, %xmm0
    addsd %xmm1, %xmm0
    mulsd .l656_7(%rip), %xmm0
    cmpl $0, 16(%rsp)
    je .l656_8
    xorpd .l656_9(%rip), %xmm0
.l656_8:
    mulsd 48(%rsp), %xmm0
    callq log
    movapd %xmm0, 48(%rsp)
    movapd .l656_9(%rip), %xmm1
    xorpd %xmm0, %xmm1
    movlpd %xmm1, 80(%rsp)
    fldl 80(%rsp)
    fstpt (%rsp)
    wait
    leaq 148(%rsp), %r15
    movq %r15, %rdi
    callq __lasm_real_of
    movq %r15, %rdi
    movq %r15, %rsi
    callq __lasm_real_exp
    leaq 16(%rsp), %rdx
    movq %r15, %rdi
    movq %r15, %rsi
    callq __lasm_real_mul
    leaq 120(%rsp), %rdx
    movq %r15, %rdi
    movq %r15, %rsi
    movl $1, %ecx
    callq __lasm_real_add
    leaq 92(%rsp), %r12
    movq %r12, %rdi
    movq %r15, %rsi
    callq __lasm_real_log_near
    movaps 48(%rsp), %xmm0
    movsd %xmm0, 72(%rsp)
    fldl 72(%rsp)
    fstpt (%rsp)
    wait
    movq %r15, %rdi
    callq __lasm_real_of
    movq %r14, %rdi
    movq %r15, %rsi
    movq %r12, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
.l656_5:
    movl %ebx, %eax
    addq $176, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
.l656_1:
    .quad 0x4000000000000000
    .balign 8
.l656_3:
    .quad 0x3ff0000000000000
.l656_6:
    .quad 0x41f0000000000000
.l656_7:
    .quad 0x3bf0000000000000
    .balign 16
.l656_9:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

__lasm_real_log:
    pushq %rbp
    pushq %r14
    pushq %rbx
    subq $32, %rsp
    movq %rdi, %rbx
    callq __lasm_real_log_parts
    movl %eax, %ebp
    leaq 4(%rsp), %r14
    movq %r14, %rdi
    movl $1, %esi
    callq __lasm_real_constant
    movl %ebp, %edx
    negl %edx
    cmovsl %ebp, %edx
    movq %r14, %rdi
    movq %r14, %rsi
    callq __lasm_real_times
    shrl $31, %ebp
    movl %ebp, (%r14)
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    addq $32, %rsp
    popq %rbx
    popq %r14
    popq %rbp
    retq

__lasm_real_log_more:
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $32, %rsp
    movq %rsi, %r14
    movq %rdi, %rbx
    cmpl $-9, 4(%rsi)
    jg .l658_0
    movq %rbx, %rdi
    movq %r14, %rsi
    addq $32, %rsp
    popq %rbx
    popq %r14
    popq %r15
    jmp __lasm_real_log_near
.l658_0:
    leaq 4(%rsp), %r15
    movq %r15, %rdi
    movl $1, %esi
    callq __lasm_real_whole
    movq %r15, %rdi
    movq %r15, %rsi
    movq %r14, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movq %rbx, %rdi
    movq %r15, %rsi
    callq __lasm_real_log
    addq $32, %rsp
    popq %rbx
    popq %r14
    popq %r15
    retq

__lasm_real_wave:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $104, %rsp
    movl %edx, %r14d
    movq %rsi, %r15
    movq %rdi, 64(%rsp)
    testl %edx, %edx
    je .l659_0
    movups (%r15), %xmm0
    movups 12(%r15), %xmm1
    movups %xmm1, 12(%rsp)
    movaps %xmm0, (%rsp)
    jmp .l659_1
.l659_0:
    movq %rsp, %rdi
    movl $1, %esi
    callq __lasm_real_whole
.l659_1:
    movups 12(%rsp), %xmm0
    movups %xmm0, 44(%rsp)
    movaps (%rsp), %xmm0
    movaps %xmm0, 32(%rsp)
    leaq 76(%rsp), %r12
    movq %r12, %rdi
    movq %r15, %rsi
    movq %r15, %rdx
    callq __lasm_real_mul
    movl $1, (%r12)
    cmpl $0, 24(%r12)
    je .l659_2
    leal 2(%r14), %ebx
    movq %rsp, %r15
    leaq 76(%rsp), %rdx
    movq %r15, %rdi
    movq %r15, %rsi
    callq __lasm_real_mul
    leal 1(%r14), %edx
    imull %ebx, %edx
    movq %r15, %rdi
    movq %r15, %rsi
    callq __lasm_real_part
    movl $-160, %ebx
    movl 36(%rsp), %eax
    addl %ebx, %eax
    cmpl %eax, 4(%r15)
    jl .l659_2
    addl $3, %r14d
    leaq 32(%rsp), %r15
    movq %rsp, %r12
    leaq 76(%rsp), %r13
.l659_3:
    movq %r15, %rdi
    movq %r15, %rsi
    movq %r12, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    leal 1(%r14), %ebp
    movq %r12, %rdi
    movq %r12, %rsi
    movq %r13, %rdx
    callq __lasm_real_mul
    imull %r14d, %ebp
    movq %r12, %rdi
    movq %r12, %rsi
    movl %ebp, %edx
    callq __lasm_real_part
    movl 36(%rsp), %eax
    addl %ebx, %eax
    addl $2, %r14d
    cmpl %eax, 4(%rsp)
    jge .l659_3
.l659_2:
    movups 44(%rsp), %xmm0
    movq 64(%rsp), %rax
    movups %xmm0, 12(%rax)
    movaps 32(%rsp), %xmm0
    movups %xmm0, (%rax)
    addq $104, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

__lasm_real_atan:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $184, %rsp
    movupd (%rsi), %xmm0
    movupd 12(%rsi), %xmm1
    movupd %xmm1, 28(%rsp)
    movapd %xmm0, 16(%rsp)
    cmpl $0, 24(%rsi)
    je .l660_0
    movq %rdi, 56(%rsp)
    movl 16(%rsp), %eax
    movl %eax, 52(%rsp)
    movl 20(%rsp), %eax
    movl $0, 16(%rsp)
    movl %eax, %r14d
    movl %eax, 48(%rsp)
    testl %eax, %eax
    jle .l660_1
    leaq 72(%rsp), %r14
    movq %r14, %rdi
    movl $1, %esi
    callq __lasm_real_whole
    leaq 16(%rsp), %r15
    movq %r15, %rdi
    movq %r14, %rsi
    movq %r15, %rdx
    callq __lasm_real_div
    movl 4(%r15), %r14d
.l660_1:
    leaq 72(%rsp), %rdi
    xorl %esi, %esi
    callq __lasm_real_whole
    cmpl $-15, %r14d
    jl .l660_2
    movl 40(%rsp), %eax
    xorps %xmm0, %xmm0
    cvtsi2sd %rax, %xmm0
    mulsd .l660_3(%rip), %xmm0
    movl 36(%rsp), %eax
    xorps %xmm1, %xmm1
    cvtsi2sd %rax, %xmm1
    addsd %xmm0, %xmm1
    mulsd .l660_4(%rip), %xmm1
    cmpl $0, 16(%rsp)
    je .l660_5
    xorpd .l660_6(%rip), %xmm1
.l660_5:
    addl $1023, %r14d
    shlq $52, %r14
    movq %r14, %xmm0
    mulsd %xmm1, %xmm0
    callq atan
    movsd %xmm0, 64(%rsp)
    fldl 64(%rsp)
    fstpt (%rsp)
    wait
    leaq 72(%rsp), %r12
    movq %r12, %rdi
    callq __lasm_real_of
    leaq 156(%rsp), %r14
    movq %r14, %rdi
    movq %r12, %rsi
    movl $1, %edx
    callq __lasm_real_wave
    leaq 128(%rsp), %r15
    movq %r15, %rdi
    movq %r12, %rsi
    xorl %edx, %edx
    callq __lasm_real_wave
    leaq 100(%rsp), %r12
    leaq 16(%rsp), %r13
    movq %r12, %rdi
    movq %r13, %rsi
    movq %r15, %rdx
    callq __lasm_real_mul
    movq %r12, %rdi
    movq %r12, %rsi
    movq %r14, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    movq %r13, %rdi
    movq %r13, %rsi
    movq %r14, %rdx
    callq __lasm_real_mul
    movq %r13, %rdi
    movq %r13, %rsi
    movq %r15, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movq %r13, %rdi
    movq %r12, %rsi
    movq %r13, %rdx
    callq __lasm_real_div
.l660_2:
    cmpl $0, 40(%rsp)
    je .l660_7
    leaq 16(%rsp), %r14
    movups 12(%r14), %xmm0
    leaq 128(%rsp), %r15
    movups %xmm0, 12(%r15)
    movapd (%r14), %xmm0
    movapd %xmm0, (%r15)
    leaq 156(%rsp), %r12
    movq %r12, %rdi
    movq %r14, %rsi
    movq %r14, %rdx
    callq __lasm_real_mul
    movl $1, (%r12)
    movq %r15, %rdi
    movq %r15, %rsi
    movq %r12, %rdx
    callq __lasm_real_mul
    leaq 100(%rsp), %r12
    movq %r12, %rdi
    movq %r15, %rsi
    movl $3, %edx
    callq __lasm_real_part
    movl $-160, %ebx
    movl 4(%r14), %eax
    addl %ebx, %eax
    cmpl %eax, 4(%r12)
    jl .l660_7
    movl $5, %ebp
    leaq 16(%rsp), %r14
    leaq 100(%rsp), %r15
    leaq 128(%rsp), %r12
    leaq 156(%rsp), %r13
.l660_8:
    movq %r14, %rdi
    movq %r14, %rsi
    movq %r15, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movq %r12, %rdi
    movq %r12, %rsi
    movq %r13, %rdx
    callq __lasm_real_mul
    movq %r15, %rdi
    movq %r12, %rsi
    movl %ebp, %edx
    callq __lasm_real_part
    movl 20(%rsp), %eax
    addl %ebx, %eax
    addl $2, %ebp
    cmpl %eax, 104(%rsp)
    jge .l660_8
.l660_7:
    leaq 16(%rsp), %rdi
    leaq 72(%rsp), %rdx
    movq %rdi, %rsi
    xorl %ecx, %ecx
    callq __lasm_real_add
    cmpl $0, 48(%rsp)
    jle .l660_9
    leaq 72(%rsp), %r14
    movq %r14, %rdi
    xorl %esi, %esi
    callq __lasm_real_constant
    leaq 16(%rsp), %rdi
    movq %r14, %rsi
    movq %rdi, %rdx
    movl $1, %ecx
    callq __lasm_real_add
.l660_9:
    movl 52(%rsp), %eax
    movl %eax, 16(%rsp)
    movups 28(%rsp), %xmm0
    movq 56(%rsp), %rcx
    movups %xmm0, 12(%rcx)
    movl 16(%rsp), %eax
    movl %eax, (%rcx)
    movq 20(%rsp), %rax
    movq %rax, 4(%rcx)
    movl 28(%rsp), %eax
    movl %eax, 12(%rcx)
    jmp .l660_10
.l660_0:
    movups (%rsi), %xmm0
    movq 16(%rsi), %rax
    movl 24(%rsi), %ecx
    movl %ecx, 24(%rdi)
    movq %rax, 16(%rdi)
    movups %xmm0, (%rdi)
.l660_10:
    addq $184, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
    .balign 8
.l660_3:
    .quad 0x41f0000000000000
.l660_4:
    .quad 0x3bf0000000000000
    .balign 16
.l660_6:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

__lasm_real_turns:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $184, %rsp
    movq %rdi, %rbx
    fldt 224(%rsp)
    fstpt (%rsp)
    wait
    callq __lasm_real_of
    movl 4(%rbx), %eax
    testl %eax, %eax
    js .l661_0
    xorl %ecx, %ecx
.l661_1:
    movl 12(%rbx,%rcx,4), %edx
    movl %edx, 64(%rsp,%rcx,4)
    leaq 1(%rcx), %rdx
    movq %rdx, %rcx
    cmpq $4, %rdx
    jne .l661_1
    leal -130(%rax), %ecx
    shrl $5, %ecx
    xorl %edx, %edx
.l661_2:
    movl $0, 80(%rsp,%rdx,4)
    incq %rdx
    cmpq $19, %rdx
    jne .l661_2
    xorl %edx, %edx
    cmpl $163, %eax
    cmovll %edx, %ecx
    leal 13(%rcx), %esi
    leaq 80(%rsp), %rdi
.l661_3:
    movq %rsi, %r8
    subq %rdx, %r8
    movl __lasm_real_two_over_pi(,%r8,4), %r8d
    xorl %r9d, %r9d
    xorl %r10d, %r10d
.l661_4:
    movl 64(%rsp,%r9,4), %r11d
    imulq %r8, %r11
    movl (%rdi,%r9,4), %r14d
    addq %r10, %r14
    addq %r11, %r14
    movl %r14d, (%rdi,%r9,4)
    movq %r14, %r10
    shrq $32, %r10
    incq %r9
    cmpq $4, %r9
    jne .l661_4
    movl %r10d, 96(%rsp,%rdx,4)
    incq %rdx
    addq $4, %rdi
    cmpq $14, %rdx
    jne .l661_3
    shll $5, %ecx
    subl %eax, %ecx
    leal 576(%rcx), %eax
    leal 607(%rcx), %edx
    testl %eax, %eax
    cmovnsl %eax, %edx
    movl %edx, %esi
    sarl $5, %esi
    andl $-32, %edx
    negl %edx
    leal (%rcx,%rdx), %eax
    addl $576, %eax
    movslq %esi, %rsi
    movl 80(%rsp,%rsi,4), %edi
    movl %eax, %ecx
    shrl %cl, %edi
    testl %eax, %eax
    je .l661_5
    movl 84(%rsp,%rsi,4), %ebp
    movl $32, %edx
    subl %eax, %edx
    movl %eax, %ecx
    negl %ecx
    shll %cl, %ebp
    jmp .l661_6
.l661_0:
    xorl %ebp, %ebp
    jmp .l661_7
.l661_5:
    xorl %ebp, %ebp
    movl $32, %edx
.l661_6:
    orl %edi, %ebp
    leaq (%rsp,%rsi,4), %rsi
    addq $40, %rsi
    xorl %edi, %edi
.l661_8:
    testl %eax, %eax
    je .l661_9
    movl (%rsi,%rdi,4), %r8d
    movl 4(%rsi,%rdi,4), %r9d
    movl %edx, %ecx
    shll %cl, %r9d
    movl %eax, %ecx
    shrl %cl, %r8d
    orl %r9d, %r8d
    jmp .l661_10
.l661_9:
    movl (%rsi,%rdi,4), %r8d
.l661_10:
    movl %r8d, 16(%rsp,%rdi,4)
    incq %rdi
    cmpq $10, %rdi
    jne .l661_8
    andl $3, %ebp
    movl 52(%rsp), %eax
    testl %eax, %eax
    jns .l661_11
    movl $1, %edx
    xorl %ecx, %ecx
.l661_12:
    movl 16(%rsp,%rcx,4), %esi
    notl %esi
    addq %rdx, %rsi
    movl %esi, 16(%rsp,%rcx,4)
    shrq $32, %rsi
    incq %rcx
    movq %rsi, %rdx
    cmpq $10, %rcx
    jne .l661_12
    incl %ebp
.l661_11:
    shrl $31, %eax
    xorl %edx, %edx
.l661_13:
    cmpl $0, 52(%rsp,%rdx,4)
    jne .l661_14
    decq %rdx
    cmpq $-5, %rdx
    jne .l661_13
    movl $5, %edx
    jmp .l661_15
.l661_14:
    negl %edx
.l661_15:
    movl %edx, %ecx
    negl %ecx
    movslq %ecx, %rdi
    leaq (%rsp,%rdi,4), %rcx
    addq $36, %rcx
    xorl %esi, %esi
.l661_16:
    movl (%rcx,%rsi,4), %r8d
    movl %r8d, 8(%rbx,%rsi,4)
    incq %rsi
    cmpq $5, %rsi
    jne .l661_16
    bsrl 24(%rbx), %ecx
    xorl $31, %ecx
    je .l661_17
    movl %edx, %esi
    leaq (%rsp,%rdi,4), %rdi
    addq $48, %rdi
    addq $-9, %rsi
    xorl %r8d, %r8d
.l661_18:
    movl $0, %r9d
    cmpq %r8, %rsi
    je .l661_19
    movl (%rdi,%r8,4), %r9d
.l661_19:
    movl 24(%rbx,%r8,4), %r10d
    shldl %cl, %r9d, %r10d
    movl %r10d, 24(%rbx,%r8,4)
    decq %r8
    cmpq $-5, %r8
    jne .l661_18
.l661_17:
    shll $5, %edx
    addl %ecx, %edx
    negl %edx
    movl %edx, 4(%rbx)
    movl (%rbx), %r15d
    movl %eax, (%rbx)
    leaq 156(%rsp), %r14
    movq %r14, %rdi
    xorl %esi, %esi
    callq __lasm_real_constant
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    callq __lasm_real_mul
    testl %r15d, %r15d
    je .l661_20
    xorb $1, (%rbx)
    negl %ebp
.l661_20:
    andl $3, %ebp
.l661_7:
    movl %ebp, %eax
    addq $184, %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq

expl:
    pushq %rbx
    subq $64, %rsp
    fldt 80(%rsp)
    fld %st(0)
    fstpt 32(%rsp)
    wait
    movl 40(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l662_0
    fucomi %st(0), %st
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    jne .l662_1
    fadd %st, %st(0)
    wait
    jmp .l662_2
.l662_0:
    fstpt (%rsp)
    wait
    leaq 32(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    movl 4(%rbx), %eax
    cmpl $15, %eax
    movl $15, %ecx
    cmovll %eax, %ecx
    movl %ecx, 4(%rbx)
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_exp
    movq %rbx, %rdi
    movl $1, %esi
    callq __lasm_real_round
.l662_2:
    addq $64, %rsp
    popq %rbx
    retq
.l662_1:
    movl $0, 28(%rsp)
    fildl 28(%rsp)
    fxch %st(1)
    fcomi %st(1), %st
    fstp %st(1)
    wait
    ja .l662_2
    fstp %st(0)
    wait
    movl $0, 24(%rsp)
    fildl 24(%rsp)
    wait
    jmp .l662_2

expm1l:
    pushq %rbx
    subq $64, %rsp
    fldt 80(%rsp)
    fld %st(0)
    fstpt 32(%rsp)
    wait
    movl 40(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l663_0
    fucomi %st(0), %st
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    jne .l663_1
    fadd %st, %st(0)
    wait
    jmp .l663_2
.l663_0:
    fstpt (%rsp)
    wait
    leaq 32(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    movl 4(%rbx), %eax
    cmpl $15, %eax
    movl $15, %ecx
    cmovll %eax, %ecx
    cmpl $10, %eax
    movl $9, %eax
    cmovll %ecx, %eax
    cmpl $0, (%rbx)
    cmovel %ecx, %eax
    movl %eax, 4(%rbx)
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_exp_less
    movq %rbx, %rdi
    movl $1, %esi
    callq __lasm_real_round
.l663_2:
    addq $64, %rsp
    popq %rbx
    retq
.l663_1:
    movl $0, 28(%rsp)
    fildl 28(%rsp)
    fxch %st(1)
    fcomi %st(1), %st
    fstp %st(1)
    wait
    ja .l663_2
    fstp %st(0)
    wait
    movl $-1, 24(%rsp)
    fildl 24(%rsp)
    wait
    jmp .l663_2

exp2l:
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $96, %rsp
    fldt 128(%rsp)
    fld %st(0)
    fstpt 32(%rsp)
    wait
    movl 40(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l664_0
    fucomi %st(0), %st
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    jne .l664_1
    fadd %st, %st(0)
    wait
    jmp .l664_2
.l664_0:
    fstpt (%rsp)
    wait
    leaq 32(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    movl 4(%rbx), %ecx
    movl 20(%rbx), %edx
    cmpl $15, %ecx
    movl $15, %eax
    cmovll %ecx, %eax
    movl %eax, 4(%rbx)
    movl 24(%rbx), %esi
    cvtsi2sd %rsi, %xmm1
    mulsd .l664_3(%rip), %xmm1
    cvtsi2sd %rdx, %xmm0
    addsd %xmm1, %xmm0
    mulsd .l664_4(%rip), %xmm0
    cmpl $-901, %ecx
    jg .l664_5
    xorl %eax, %eax
    xorps %xmm1, %xmm1
    cvtsi2sd %eax, %xmm1
    jmp .l664_6
.l664_1:
    movl $0, 28(%rsp)
    fildl 28(%rsp)
    fxch %st(1)
    fcomi %st(1), %st
    fstp %st(1)
    wait
    ja .l664_2
    fstp %st(0)
    wait
    movl $0, 24(%rsp)
    fildl 24(%rsp)
    wait
    jmp .l664_2
.l664_5:
    cmpl $0, 32(%rsp)
    je .l664_7
    xorpd .l664_8(%rip), %xmm0
.l664_7:
    addl $1023, %eax
    shlq $52, %rax
    movq %rax, %xmm1
    mulsd %xmm0, %xmm1
.l664_6:
    cvttsd2si %xmm1, %ebx
    leaq 68(%rsp), %r14
    movq %r14, %rdi
    movl %ebx, %esi
    callq __lasm_real_whole
    leaq 32(%rsp), %r15
    movq %r15, %rdi
    movq %r15, %rsi
    movq %r14, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    movq %r14, %rdi
    movl $1, %esi
    callq __lasm_real_constant
    movq %r15, %rdi
    movq %r15, %rsi
    movq %r14, %rdx
    callq __lasm_real_mul
    movq %r15, %rdi
    movq %r15, %rsi
    callq __lasm_real_exp
    addl %ebx, 4(%r15)
    movq %r15, %rdi
    movl $1, %esi
    callq __lasm_real_round
.l664_2:
    addq $96, %rsp
    popq %rbx
    popq %r14
    popq %r15
    retq
    .section .rodata
    .balign 8
.l664_3:
    .quad 0x41f0000000000000
.l664_4:
    .quad 0x3bf0000000000000
    .balign 16
.l664_8:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

exp10l:
    pushq %r14
    pushq %rbx
    subq $88, %rsp
    fldt 112(%rsp)
    fld %st(0)
    fstpt 32(%rsp)
    wait
    movl 40(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l665_0
    fucomi %st(0), %st
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    jne .l665_1
    fadd %st, %st(0)
    wait
    jmp .l665_2
.l665_0:
    fstpt (%rsp)
    wait
    leaq 32(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    movl 4(%rbx), %eax
    cmpl $15, %eax
    movl $15, %ecx
    cmovll %eax, %ecx
    movl %ecx, 4(%rbx)
    leaq 60(%rsp), %r14
    movq %r14, %rdi
    xorl %esi, %esi
    callq __lasm_real_whole
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    movq %r14, %rdi
    movl $2, %esi
    callq __lasm_real_constant
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    callq __lasm_real_mul
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_exp
    movq %rbx, %rdi
    movl $1, %esi
    callq __lasm_real_round
.l665_2:
    addq $88, %rsp
    popq %rbx
    popq %r14
    retq
.l665_1:
    movl $0, 28(%rsp)
    fildl 28(%rsp)
    fxch %st(1)
    fcomi %st(1), %st
    fstp %st(1)
    wait
    ja .l665_2
    fstp %st(0)
    wait
    movl $0, 24(%rsp)
    fildl 24(%rsp)
    wait
    jmp .l665_2

pow10l:
    pushq %r14
    pushq %rbx
    subq $88, %rsp
    fldt 112(%rsp)
    fld %st(0)
    fstpt 32(%rsp)
    wait
    movl 40(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l666_0
    fucomi %st(0), %st
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    jne .l666_1
    fadd %st, %st(0)
    wait
    jmp .l666_2
.l666_0:
    fstpt (%rsp)
    wait
    leaq 32(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    movl 4(%rbx), %eax
    cmpl $15, %eax
    movl $15, %ecx
    cmovll %eax, %ecx
    movl %ecx, 4(%rbx)
    leaq 60(%rsp), %r14
    movq %r14, %rdi
    xorl %esi, %esi
    callq __lasm_real_whole
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    movq %r14, %rdi
    movl $2, %esi
    callq __lasm_real_constant
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    callq __lasm_real_mul
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_exp
    movq %rbx, %rdi
    movl $1, %esi
    callq __lasm_real_round
.l666_2:
    addq $88, %rsp
    popq %rbx
    popq %r14
    retq
.l666_1:
    movl $0, 28(%rsp)
    fildl 28(%rsp)
    fxch %st(1)
    fcomi %st(1), %st
    fstp %st(1)
    wait
    ja .l666_2
    fstp %st(0)
    wait
    movl $0, 24(%rsp)
    fildl 24(%rsp)
    wait
    jmp .l666_2

log1pl:
    pushq %rbx
    subq $64, %rsp
    fldt 80(%rsp)
    wait
    movl $0, 32(%rsp)
    fildl 32(%rsp)
    fucompi %st(1), %st
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    je .l667_0
.l667_1:
    fldz
    jmp .l667_2
.l667_0:
    movl $1, 28(%rsp)
    fld %st(0)
    fiaddl 28(%rsp)
    fucomi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l667_3
    flds .l667_4(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l667_5
.l667_3:
    fadd %st, %st(0)
    wait
.l667_6:
    fxch %st(1)
    fucomi %st(0), %st
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    jne .l667_2
    fstp %st(1)
    fadd %st, %st(0)
    wait
    jmp .l667_7
.l667_2:
    fstp %st(0)
    wait
.l667_7:
    addq $64, %rsp
    popq %rbx
    retq
.l667_5:
    movl $0, 24(%rsp)
    fildl 24(%rsp)
    fxch %st(1)
    fcomi %st(1), %st
    fstp %st(1)
    wait
    jbe .l667_8
    fstp %st(0)
    fstpt (%rsp)
    wait
    leaq 36(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_log_more
    movq %rbx, %rdi
    movl $1, %esi
    callq __lasm_real_round
    jmp .l667_1
.l667_8:
    movl $0, 20(%rsp)
    fildl 20(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l667_9
    movl $-1, 16(%rsp)
    fmul %st, %st(0)
    fidivrl 16(%rsp)
    wait
    jmp .l667_6
.l667_9:
    fsub %st, %st(0)
    fldz
    fdivrp %st, %st(1)
    wait
    jmp .l667_6
    .section .rodata
    .balign 4
.l667_4:
    .long 0x7f800000
    .balign 4

__lasm_wave_of:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $72, %rsp
    movq %rsi, %rbx
    movq %rdi, %r14
    fldt 112(%rsp)
    fstpt (%rsp)
    wait
    leaq 16(%rsp), %rdi
    callq __lasm_real_turns
    movl %eax, %ebp
    testq %r14, %r14
    je .l668_0
    movl %ebp, %edx
    notl %edx
    andl $1, %edx
    leaq 44(%rsp), %r15
    leaq 16(%rsp), %rsi
    movq %r15, %rdi
    callq __lasm_real_wave
    movl %ebp, %eax
    shrl %eax
    xorl %eax, (%r15)
    movq %r15, %rdi
    movl $1, %esi
    callq __lasm_real_round
    fstpt (%r14)
    wait
.l668_0:
    testq %rbx, %rbx
    je .l668_1
    movl %ebp, %edx
    andl $1, %edx
    leaq 44(%rsp), %r14
    leaq 16(%rsp), %rsi
    movq %r14, %rdi
    callq __lasm_real_wave
    decl %ebp
    xorl %eax, %eax
    cmpl $2, %ebp
    setb %al
    xorl %eax, (%r14)
    movq %r14, %rdi
    movl $1, %esi
    callq __lasm_real_round
    fstpt (%rbx)
    wait
.l668_1:
    addq $72, %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq

sinl:
    subq $72, %rsp
    fldt 80(%rsp)
    fld %st(0)
    fstpt 32(%rsp)
    fld %st(0)
    fstpt 48(%rsp)
    wait
    movl 56(%rsp), %eax
    notl %eax
    testl $32767, %eax
    je .l669_0
    movl $0, 28(%rsp)
    fildl 28(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l669_1
.l669_0:
    movl $0, 24(%rsp)
    fildl 24(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    jne .l669_2
    fsub %st, %st(0)
    wait
    jmp .l669_2
.l669_1:
    fstpt (%rsp)
    wait
    leaq 32(%rsp), %rdi
    xorl %esi, %esi
    callq __lasm_wave_of
    fldt 32(%rsp)
    wait
.l669_2:
    addq $72, %rsp
    retq

cosl:
    subq $56, %rsp
    fldt 64(%rsp)
    fld %st(0)
    fstpt 16(%rsp)
    fld %st(0)
    fstpt 32(%rsp)
    wait
    movl 40(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l670_0
    fsub %st, %st(0)
    wait
    addq $56, %rsp
    retq
.l670_0:
    fstpt (%rsp)
    wait
    leaq 16(%rsp), %rsi
    xorl %edi, %edi
    callq __lasm_wave_of
    fldt 16(%rsp)
    wait
    addq $56, %rsp
    retq

sincosl:
    subq $56, %rsp
    fldt 64(%rsp)
    fld %st(0)
    fstpt 32(%rsp)
    wait
    movl 40(%rsp), %eax
    notl %eax
    testl $32767, %eax
    je .l671_0
    movl $0, 28(%rsp)
    fildl 28(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l671_1
.l671_0:
    movl $0, 24(%rsp)
    fildl 24(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setnp %al
    sete %cl
    fld %st(0)
    wait
    testb %al, %cl
    jne .l671_2
    fstp %st(0)
    fld %st(0)
    fsub %st(1), %st
    wait
.l671_2:
    fstpt (%rdi)
    wait
    movl $0, 20(%rsp)
    fildl 20(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l671_3
    fstp %st(0)
    wait
    movl $1, 16(%rsp)
    fildl 16(%rsp)
    wait
    jmp .l671_4
.l671_3:
    fsub %st, %st(0)
    wait
.l671_4:
    fstpt (%rsi)
    wait
    jmp .l671_5
.l671_1:
    fstpt (%rsp)
    wait
    callq __lasm_wave_of
.l671_5:
    addq $56, %rsp
    retq

tanl:
    pushq %rbp
    pushq %rbx
    subq $120, %rsp
    fldt 144(%rsp)
    fld %st(0)
    fstpt 32(%rsp)
    wait
    movl 40(%rsp), %eax
    notl %eax
    testl $32767, %eax
    je .l672_0
    movl $0, 28(%rsp)
    fildl 28(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l672_1
.l672_0:
    movl $0, 24(%rsp)
    fildl 24(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    jne .l672_2
    fsub %st, %st(0)
    wait
    jmp .l672_2
.l672_1:
    fstpt (%rsp)
    wait
    leaq 32(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_turns
    movl %eax, %ebp
    leaq 92(%rsp), %rdi
    movq %rbx, %rsi
    movl $1, %edx
    callq __lasm_real_wave
    leaq 64(%rsp), %rdi
    movq %rbx, %rsi
    xorl %edx, %edx
    callq __lasm_real_wave
    testb $1, %bpl
    jne .l672_3
    leaq 32(%rsp), %rdi
    leaq 92(%rsp), %rsi
    leaq 64(%rsp), %rdx
    callq __lasm_real_div
    jmp .l672_4
.l672_3:
    leaq 32(%rsp), %rbx
    leaq 64(%rsp), %rsi
    leaq 92(%rsp), %rdx
    movq %rbx, %rdi
    callq __lasm_real_div
    xorb $1, (%rbx)
.l672_4:
    leaq 32(%rsp), %rdi
    movl $1, %esi
    callq __lasm_real_round
.l672_2:
    addq $120, %rsp
    popq %rbx
    popq %rbp
    retq

asinl:
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $160, %rsp
    fldt 192(%rsp)
    fucomi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l673_0
    movl $0, 44(%rsp)
    fildl 44(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l673_1
.l673_0:
    fadd %st, %st(0)
    wait
.l673_2:
    addq $160, %rsp
    popq %rbx
    popq %r14
    popq %r15
    retq
.l673_1:
    fld %st(0)
    fstpt (%rsp)
    fstpt 24(%rsp)
    wait
    callq fabsl
    movl $1, 40(%rsp)
    fildl 40(%rsp)
    fcompi %st(1), %st
    fstp %st(0)
    wait
    jb .l673_3
    fldt 24(%rsp)
    fstpt (%rsp)
    wait
    leaq 104(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    leaq 132(%rsp), %r14
    movq %r14, %rdi
    movl $1, %esi
    callq __lasm_real_whole
    leaq 76(%rsp), %r15
    movq %r15, %rdi
    movq %r14, %rsi
    movq %rbx, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    leaq 48(%rsp), %rdi
    movq %r14, %rsi
    movq %rbx, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    cmpl $0, 24(%r15)
    je .l673_4
    cmpl $0, 72(%rsp)
    je .l673_4
    leaq 76(%rsp), %rbx
    leaq 48(%rsp), %r14
    movq %r14, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    callq __lasm_real_mul
    movq %r14, %rdi
    movq %r14, %rsi
    callq __lasm_real_root
    fldt 24(%rsp)
    fstpt (%rsp)
    wait
    movq %rbx, %rdi
    callq __lasm_real_of
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    callq __lasm_real_div
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_atan
    jmp .l673_5
.l673_3:
    fldt 24(%rsp)
    fsub %st, %st(0)
    fdiv %st, %st(0)
    wait
    jmp .l673_2
.l673_4:
    leaq 76(%rsp), %rbx
    movq %rbx, %rdi
    xorl %esi, %esi
    callq __lasm_real_constant
    movl $0, 36(%rsp)
    fildl 36(%rsp)
    wait
    xorl %eax, %eax
    fldt 24(%rsp)
    fxch %st(1)
    fcompi %st(1), %st
    fstp %st(0)
    wait
    seta %al
    movl %eax, (%rbx)
.l673_5:
    movq %rbx, %rdi
    movl $1, %esi
    callq __lasm_real_round
    jmp .l673_2

acosl:
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $160, %rsp
    fldt 192(%rsp)
    fucomi %st(0), %st
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    jne .l674_0
    fadd %st, %st(0)
    wait
    jmp .l674_1
.l674_0:
    fld %st(0)
    fstpt 36(%rsp)
    fstpt (%rsp)
    wait
    callq fabsl
    movl $1, 32(%rsp)
    fildl 32(%rsp)
    fcompi %st(1), %st
    fstp %st(0)
    wait
    jb .l674_2
    movl $1, 28(%rsp)
    fildl 28(%rsp)
    fldt 36(%rsp)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l674_3
    fstp %st(0)
    wait
    movl $0, 24(%rsp)
    fildl 24(%rsp)
    wait
    jmp .l674_1
.l674_2:
    fldt 36(%rsp)
    fsub %st, %st(0)
    fdiv %st, %st(0)
    wait
    jmp .l674_1
.l674_3:
    fstpt (%rsp)
    wait
    leaq 104(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    leaq 132(%rsp), %r14
    movq %r14, %rdi
    movl $1, %esi
    callq __lasm_real_whole
    leaq 48(%rsp), %rdi
    movq %r14, %rsi
    movq %rbx, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    leaq 76(%rsp), %r15
    movq %r15, %rdi
    movq %r14, %rsi
    movq %rbx, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    cmpl $0, 24(%r15)
    je .l674_4
    leaq 48(%rsp), %rbx
    leaq 76(%rsp), %rdx
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_div
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_root
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_atan
    jmp .l674_5
.l674_4:
    leaq 48(%rsp), %rdi
    xorl %esi, %esi
    callq __lasm_real_constant
.l674_5:
    leaq 48(%rsp), %rdi
    incl 4(%rdi)
    movl $1, %esi
    callq __lasm_real_round
.l674_1:
    addq $160, %rsp
    popq %rbx
    popq %r14
    popq %r15
    retq

sinhl:
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $144, %rsp
    fldt 176(%rsp)
    fld %st(0)
    fstpt 48(%rsp)
    wait
    movl 56(%rsp), %eax
    notl %eax
    testl $32767, %eax
    je .l675_0
    movl $0, 32(%rsp)
    fildl 32(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l675_1
.l675_0:
    fadd %st, %st(0)
    wait
    jmp .l675_2
.l675_1:
    fld %st(0)
    fstpt (%rsp)
    fstpt 36(%rsp)
    wait
    callq fabsl
    fstpt (%rsp)
    wait
    leaq 116(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    movl 4(%rbx), %eax
    cmpl $15, %eax
    movl $15, %ecx
    cmovll %eax, %ecx
    movl %ecx, 4(%rbx)
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_exp_less
    leaq 48(%rsp), %r14
    movq %r14, %rdi
    movl $1, %esi
    callq __lasm_real_whole
    leaq 88(%rsp), %r15
    movq %r15, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movq %r15, %rdi
    movq %rbx, %rsi
    movq %r15, %rdx
    callq __lasm_real_div
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r15, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    decl 4(%rbx)
    movl $0, 28(%rsp)
    fildl 28(%rsp)
    wait
    xorl %eax, %eax
    fldt 36(%rsp)
    fxch %st(1)
    fcompi %st(1), %st
    fstp %st(0)
    wait
    seta %al
    movl %eax, (%rbx)
    movq %rbx, %rdi
    movl $1, %esi
    callq __lasm_real_round
.l675_2:
    addq $144, %rsp
    popq %rbx
    popq %r14
    popq %r15
    retq

coshl:
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $112, %rsp
    fldt 144(%rsp)
    fld %st(0)
    fstpt 16(%rsp)
    wait
    movl 24(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l676_0
    fucomi %st(0), %st
    wait
    setnp %al
    sete %cl
    flds .l676_1(%rip)
    wait
    testb %al, %cl
    jne .l676_2
    fstp %st(0)
    fadd %st, %st(0)
    wait
    jmp .l676_3
.l676_0:
    fstpt (%rsp)
    wait
    callq fabsl
    fstpt (%rsp)
    wait
    leaq 84(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    movl 4(%rbx), %eax
    cmpl $15, %eax
    movl $15, %ecx
    cmovll %eax, %ecx
    movl %ecx, 4(%rbx)
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_exp_less
    leaq 16(%rsp), %r14
    movq %r14, %rdi
    movl $1, %esi
    callq __lasm_real_whole
    leaq 56(%rsp), %r15
    movq %r15, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movq %r15, %rdi
    movq %rbx, %rsi
    movq %r15, %rdx
    callq __lasm_real_div
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r15, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    decl 4(%rbx)
    movq %r15, %rdi
    movl $1, %esi
    callq __lasm_real_whole
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r15, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movq %rbx, %rdi
    movl $1, %esi
    callq __lasm_real_round
    fldz
    fxch %st(1)
.l676_2:
    fstp %st(1)
    wait
.l676_3:
    addq $112, %rsp
    popq %rbx
    popq %r14
    popq %r15
    retq
    .section .rodata
    .balign 4
.l676_1:
    .long 0x7f800000
    .balign 4

tanhl:
    pushq %r14
    pushq %rbx
    subq $104, %rsp
    fldt 128(%rsp)
    fucomi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l677_0
    movl $0, 32(%rsp)
    fildl 32(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l677_1
.l677_0:
    fadd %st, %st(0)
    wait
.l677_2:
    addq $104, %rsp
    popq %rbx
    popq %r14
    retq
.l677_1:
    fld %st(0)
    fstpt 36(%rsp)
    fstpt (%rsp)
    wait
    callq fabsl
    movl $64, 28(%rsp)
    fildl 28(%rsp)
    fxch %st(1)
    fcompi %st(1), %st
    fstp %st(0)
    wait
    jbe .l677_3
    movl $0, 20(%rsp)
    fildl 20(%rsp)
    wait
    xorl %eax, %eax
    fldt 36(%rsp)
    fxch %st(1)
    fcompi %st(1), %st
    fstp %st(0)
    wait
    setbe %al
    leal -1(,%rax,2), %eax
    movl %eax, 24(%rsp)
    fildl 24(%rsp)
    wait
    jmp .l677_2
.l677_3:
    fldt 36(%rsp)
    fstpt (%rsp)
    wait
    leaq 76(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    incl 4(%rbx)
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_exp_less
    leaq 48(%rsp), %r14
    movq %r14, %rdi
    movl $2, %esi
    callq __lasm_real_whole
    movq %r14, %rdi
    movq %r14, %rsi
    movq %rbx, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    callq __lasm_real_div
    movq %rbx, %rdi
    movl $1, %esi
    callq __lasm_real_round
    jmp .l677_2

asinhl:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    subq $168, %rsp
    fldt 208(%rsp)
    fld %st(0)
    fstpt 48(%rsp)
    wait
    movl 56(%rsp), %eax
    notl %eax
    testl $32767, %eax
    je .l678_0
    movl $0, 32(%rsp)
    fildl 32(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l678_1
.l678_0:
    fadd %st, %st(0)
    wait
    jmp .l678_2
.l678_1:
    fld %st(0)
    fstpt (%rsp)
    fstpt 36(%rsp)
    wait
    callq fabsl
    fstpt (%rsp)
    wait
    leaq 48(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    leaq 84(%rsp), %r14
    movq %r14, %rdi
    movl $1, %esi
    callq __lasm_real_whole
    leaq 112(%rsp), %r15
    movq %r15, %rdi
    movq %rbx, %rsi
    movq %rbx, %rdx
    callq __lasm_real_mul
    leaq 140(%rsp), %r12
    movq %r12, %rdi
    movq %r15, %rsi
    movq %r14, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movq %r12, %rdi
    movq %r12, %rsi
    callq __lasm_real_root
    movq %r12, %rdi
    movq %r12, %rsi
    movq %r14, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movq %r12, %rdi
    movq %r15, %rsi
    movq %r12, %rdx
    callq __lasm_real_div
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r12, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_log_more
    movl $0, 28(%rsp)
    fildl 28(%rsp)
    wait
    xorl %eax, %eax
    fldt 36(%rsp)
    fxch %st(1)
    fcompi %st(1), %st
    fstp %st(0)
    wait
    seta %al
    movl %eax, (%rbx)
    movq %rbx, %rdi
    movl $1, %esi
    callq __lasm_real_round
.l678_2:
    addq $168, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq

acoshl:
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $128, %rsp
    fldt 160(%rsp)
    fucomi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l679_0
    flds .l679_1(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l679_2
.l679_0:
    fadd %st, %st(0)
    wait
.l679_3:
    addq $128, %rsp
    popq %rbx
    popq %r14
    popq %r15
    retq
.l679_2:
    movl $1, 28(%rsp)
    fildl 28(%rsp)
    fcompi %st(1), %st
    wait
    jbe .l679_4
    fsub %st, %st(0)
    fdiv %st, %st(0)
    wait
    jmp .l679_3
.l679_4:
    fstpt (%rsp)
    wait
    leaq 100(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    leaq 32(%rsp), %r15
    movq %r15, %rdi
    movl $1, %esi
    callq __lasm_real_whole
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r15, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    leaq 72(%rsp), %r14
    movq %r14, %rdi
    movq %rbx, %rsi
    movq %rbx, %rdx
    callq __lasm_real_mul
    movups (%rbx), %xmm0
    movups 12(%rbx), %xmm1
    movups %xmm1, 12(%r15)
    movaps %xmm0, (%r15)
    cmpl $1, 24(%r15)
    sbbl $-1, 4(%r15)
    movq %r14, %rdi
    movq %r14, %rsi
    movq %r15, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movq %r14, %rdi
    movq %r14, %rsi
    callq __lasm_real_root
    movq %r14, %rdi
    movq %r14, %rsi
    movq %rbx, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movq %r14, %rdi
    movq %r14, %rsi
    callq __lasm_real_log_more
    movq %r14, %rdi
    movl $1, %esi
    callq __lasm_real_round
    jmp .l679_3
    .section .rodata
    .balign 4
.l679_1:
    .long 0x7f800000
    .balign 4

atanhl:
    pushq %r14
    pushq %rbx
    subq $104, %rsp
    fldt 128(%rsp)
    fucomi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l680_0
    movl $0, 32(%rsp)
    fildl 32(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l680_1
.l680_0:
    fadd %st, %st(0)
    wait
.l680_2:
    addq $104, %rsp
    popq %rbx
    popq %r14
    retq
.l680_1:
    fld %st(0)
    fstpt (%rsp)
    fstpt 36(%rsp)
    wait
    callq fabsl
    movl $1, 28(%rsp)
    fildl 28(%rsp)
    fcompi %st(1), %st
    fstp %st(0)
    wait
    seta %bl
    fldt 36(%rsp)
    fstpt (%rsp)
    wait
    callq fabsl
    testb %bl, %bl
    je .l680_3
    fstpt (%rsp)
    wait
    leaq 76(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    leaq 48(%rsp), %r14
    movq %r14, %rdi
    movl $1, %esi
    callq __lasm_real_whole
    movq %r14, %rdi
    movq %r14, %rsi
    movq %rbx, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    callq __lasm_real_div
    incl 4(%rbx)
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_log_more
    decl 4(%rbx)
    movl $0, 20(%rsp)
    fildl 20(%rsp)
    wait
    xorl %eax, %eax
    fldt 36(%rsp)
    fxch %st(1)
    fcompi %st(1), %st
    fstp %st(0)
    wait
    seta %al
    movl %eax, (%rbx)
    movq %rbx, %rdi
    movl $1, %esi
    callq __lasm_real_round
    jmp .l680_2
.l680_3:
    fldt 36(%rsp)
    wait
    movl $1, 24(%rsp)
    fildl 24(%rsp)
    fxch %st(2)
    fucompi %st(2), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l680_4
    fldz
    fdivrp %st, %st(1)
    wait
    jmp .l680_2
.l680_4:
    fsub %st, %st(0)
    fdiv %st, %st(0)
    wait
    jmp .l680_2

powl:
    pushq %rbp
    pushq %r14
    pushq %rbx
    subq $160, %rsp
    fldt 208(%rsp)
    fldt 192(%rsp)
    wait
    movl $0, 116(%rsp)
    fildl 116(%rsp)
    fucompi %st(2), %st
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    jne .l681_0
    movl $1, 112(%rsp)
    fildl 112(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l681_1
.l681_0:
    fstp %st(1)
    fstp %st(0)
    wait
    movl $1, 76(%rsp)
    fildl 76(%rsp)
    wait
.l681_2:
    addq $160, %rsp
    popq %rbx
    popq %r14
    popq %rbp
    retq
.l681_1:
    fucomi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l681_3
    fxch %st(1)
    fucomi %st(0), %st
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    fxch %st(1)
    jne .l681_4
.l681_3:
    faddp %st, %st(1)
    wait
    jmp .l681_2
.l681_4:
    fld %st(0)
    fstpt 16(%rsp)
    wait
    cmpw $0, 24(%rsp)
    fld %st(1)
    fstpt 64(%rsp)
    fld %st(0)
    fstpt 52(%rsp)
    wait
    jns .l681_5
    fld %st(1)
    fstpt 16(%rsp)
    wait
    movl $32767, %ebx
    movl 24(%rsp), %eax
    andl %ebx, %eax
    cmpl $16446, %eax
    ja .l681_6
    fstp %st(0)
    fstpt (%rsp)
    wait
    callq truncl
    fldt 52(%rsp)
    fldt 64(%rsp)
    fxch %st(2)
    fucompi %st(2), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l681_5
.l681_6:
    fld %st(1)
    fstpt 16(%rsp)
    wait
    andl 24(%rsp), %ebx
    cmpl $16446, %ebx
    ja .l681_5
    movl $2, 108(%rsp)
    fxch %st(1)
    fidivl 108(%rsp)
    fld %st(0)
    fstpt 16(%rsp)
    wait
    movl $32767, %eax
    andl 24(%rsp), %eax
    cmpl $16446, %eax
    jbe .l681_7
    fstp %st(0)
    wait
    jmp .l681_8
.l681_5:
    fstp %st(1)
    wait
.l681_8:
    xorl %ebx, %ebx
.l681_9:
    fstpt (%rsp)
    wait
    callq fabsl
    fldt 64(%rsp)
    fld %st(0)
    fstpt 16(%rsp)
    wait
    movl 24(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l681_10
    fucomi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    je .l681_11
.l681_10:
    movzbl %bl, %ebp
    movl $0, 96(%rsp)
    fildl 96(%rsp)
    fldt 52(%rsp)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    je .l681_12
.l681_13:
    movl $0, 88(%rsp)
    fildl 88(%rsp)
    fxch %st(1)
    fucompi %st(1), %st
    wait
    setnp %al
    sete %cl
    andb %al, %cl
    fcomi %st(1), %st
    wait
    seta %al
    xorb %cl, %al
    testb %al, %al
    flds .l681_14(%rip)
    fcmovne %st(1), %st
    fstp %st(1)
    wait
    cmpb $1, %cl
    jne .l681_15
    movl $0, 84(%rsp)
    fildl 84(%rsp)
    fcompi %st(2), %st
    fstp %st(1)
    wait
    jbe .l681_16
    fstp %st(0)
    wait
    movl $1, 80(%rsp)
    fidivrl 80(%rsp)
    wait
    jmp .l681_17
.l681_12:
    fld %st(0)
    fstpt 16(%rsp)
    wait
    movl 24(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l681_18
    fucomi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    je .l681_13
.l681_18:
    movl $0, 92(%rsp)
    fildl 92(%rsp)
    fcompi %st(1), %st
    fstp %st(0)
    fldz
    jbe .l681_19
    fstp %st(0)
    fld %st(0)
    fstpt 16(%rsp)
    wait
    movl $32767, %eax
    andl 24(%rsp), %eax
    cmpl $16446, %eax
    fldz
    ja .l681_19
    fstp %st(0)
    fstpt (%rsp)
    fstpt 120(%rsp)
    wait
    callq truncl
    fldt 120(%rsp)
    fldt 52(%rsp)
    fldt 64(%rsp)
    fxch %st(3)
    fucompi %st(3), %st
    fstp %st(2)
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    fldz
    fxch %st(1)
    fxch %st(2)
    je .l681_20
.l681_19:
    fstp %st(0)
    fstp %st(0)
    fstpt (%rsp)
    wait
    leaq 16(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    fldt 64(%rsp)
    fstpt (%rsp)
    wait
    leaq 132(%rsp), %r14
    movq %r14, %rdi
    callq __lasm_real_of
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_log
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    callq __lasm_real_mul
    movl 4(%rbx), %eax
    cmpl $15, %eax
    movl $15, %ecx
    cmovll %eax, %ecx
    movl %ecx, 4(%rbx)
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_exp
    movl %ebp, (%rbx)
    movq %rbx, %rdi
    movl $1, %esi
    callq __lasm_real_round
    jmp .l681_2
.l681_11:
    movl $1, 104(%rsp)
    fildl 104(%rsp)
    fxch %st(2)
    fucomi %st(2), %st
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    je .l681_21
    fstp %st(1)
    fstp %st(0)
    wait
    jmp .l681_2
.l681_15:
    fstp %st(1)
    fstp %st(1)
    wait
.l681_17:
    fldz
    fxch %st(1)
.l681_16:
    fstp %st(1)
    fld %st(0)
    fchs
    testl %ebp, %ebp
    fxch %st(1)
    jmp .l681_22
.l681_21:
    fcompi %st(2), %st
    fstp %st(1)
    wait
    seta %al
    movl $0, 100(%rsp)
    fildl 100(%rsp)
    fxch %st(1)
    fcompi %st(1), %st
    wait
    seta %cl
    xorb %al, %cl
    testb %cl, %cl
    flds .l681_14(%rip)
    wait
.l681_22:
    fcmovne %st(1), %st
    fstp %st(1)
    wait
    jmp .l681_2
.l681_7:
    fstp %st(1)
    fld %st(0)
    fstpt (%rsp)
    fstpt 120(%rsp)
    wait
    callq truncl
    fldt 52(%rsp)
    fldt 120(%rsp)
    fxch %st(2)
    fucompi %st(2), %st
    fstp %st(1)
    wait
    setp %al
    setne %bl
    orb %al, %bl
    jmp .l681_9
.l681_20:
    fstp %st(1)
    fstp %st(1)
    fsub %st, %st(0)
    fdiv %st, %st(0)
    wait
    jmp .l681_2
    .section .rodata
    .balign 4
.l681_14:
    .long 0x7f800000
    .balign 4

cbrtl:
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $160, %rsp
    fldt 208(%rsp)
    fld %st(0)
    fstpt 48(%rsp)
    wait
    movl 56(%rsp), %eax
    notl %eax
    testl $32767, %eax
    je .l682_0
    movl $0, 20(%rsp)
    fildl 20(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l682_1
.l682_0:
    fadd %st, %st(0)
    wait
    jmp .l682_2
.l682_1:
    fld %st(0)
    fstpt 36(%rsp)
    fstpt (%rsp)
    wait
    callq fabsl
    fstpt (%rsp)
    wait
    leaq 48(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    movslq 4(%rbx), %rax
    imulq $1431655766, %rax, %rcx
    movq %rcx, %rdx
    shrq $63, %rdx
    shrq $32, %rcx
    addl %edx, %ecx
    leal (%rcx,%rcx,2), %edx
    movl %eax, %r13d
    subl %edx, %r13d
    sarl $31, %r13d
    addl %ecx, %r13d
    leal (%r13,%r13,2), %ecx
    subl %ecx, %eax
    movl %eax, 4(%rbx)
    movl 20(%rbx), %ecx
    movl 24(%rbx), %edx
    cvtsi2sd %rdx, %xmm0
    mulsd .l682_3(%rip), %xmm0
    cvtsi2sd %rcx, %xmm1
    addsd %xmm0, %xmm1
    mulsd .l682_4(%rip), %xmm1
    cmpl $-901, %eax
    jg .l682_5
    xorl %eax, %eax
    xorps %xmm0, %xmm0
    cvtsi2sd %eax, %xmm0
    jmp .l682_6
.l682_5:
    cmpl $0, 48(%rsp)
    je .l682_7
    xorpd .l682_8(%rip), %xmm1
.l682_7:
    addl $1023, %eax
    shlq $52, %rax
    movq %rax, %xmm0
    mulsd %xmm1, %xmm0
.l682_6:
    movl $1, %eax
    cvtsi2sd %eax, %xmm2
    movapd %xmm0, %xmm1
    subsd %xmm2, %xmm1
    movl $6, %eax
    cvtsi2sd %eax, %xmm3
    divsd %xmm3, %xmm1
    addsd %xmm2, %xmm1
    movl $7, %eax
    movl $3, %ecx
    xorps %xmm2, %xmm2
    cvtsi2sd %ecx, %xmm2
.l682_9:
    movapd %xmm1, %xmm3
    mulsd %xmm1, %xmm3
    movapd %xmm0, %xmm4
    divsd %xmm3, %xmm4
    movapd %xmm1, %xmm3
    subsd %xmm4, %xmm3
    divsd %xmm2, %xmm3
    subsd %xmm3, %xmm1
    decl %eax
    jne .l682_9
    movsd %xmm1, 24(%rsp)
    fldl 24(%rsp)
    fstpt (%rsp)
    wait
    leaq 132(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    leaq 76(%rsp), %r15
    movq %r15, %rdi
    movq %rbx, %rsi
    movq %rbx, %rdx
    callq __lasm_real_mul
    leaq 104(%rsp), %r14
    leaq 48(%rsp), %r12
    movq %r14, %rdi
    movq %r12, %rsi
    movq %r15, %rdx
    callq __lasm_real_div
    movq %r14, %rdi
    movq %r14, %rsi
    movq %rbx, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    movq %r14, %rdi
    movq %r14, %rsi
    movl $3, %edx
    callq __lasm_real_part
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movq %r15, %rdi
    movq %rbx, %rsi
    movq %rbx, %rdx
    callq __lasm_real_mul
    movq %r14, %rdi
    movq %r12, %rsi
    movq %r15, %rdx
    callq __lasm_real_div
    movq %r14, %rdi
    movq %r14, %rsi
    movq %rbx, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    movq %r14, %rdi
    movq %r14, %rsi
    movl $3, %edx
    callq __lasm_real_part
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    addl %r13d, 4(%rbx)
    movl $0, 16(%rsp)
    fildl 16(%rsp)
    wait
    xorl %eax, %eax
    fldt 36(%rsp)
    fxch %st(1)
    fcompi %st(1), %st
    fstp %st(0)
    wait
    seta %al
    movl %eax, (%rbx)
    movq %rbx, %rdi
    movl $1, %esi
    callq __lasm_real_round
.l682_2:
    addq $160, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    retq
    .section .rodata
    .balign 8
.l682_3:
    .quad 0x41f0000000000000
.l682_4:
    .quad 0x3bf0000000000000
    .balign 16
.l682_8:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

hypotl:
    pushq %r14
    pushq %rbx
    subq $88, %rsp
    fldt 128(%rsp)
    fldt 112(%rsp)
    fld %st(0)
    fstpt 32(%rsp)
    wait
    movl 40(%rsp), %eax
    notl %eax
    testl $32767, %eax
    fldz
    jne .l683_0
    fstp %st(0)
    fucomi %st(0), %st
    wait
    setnp %al
    sete %cl
    flds .l683_1(%rip)
    wait
    testb %al, %cl
    jne .l683_2
.l683_0:
    fstp %st(0)
    fld %st(1)
    fstpt 32(%rsp)
    wait
    movl 40(%rsp), %eax
    notl %eax
    testl $32767, %eax
    fldz
    jne .l683_3
    fstp %st(0)
    fxch %st(1)
    fucomi %st(0), %st
    wait
    setnp %al
    sete %cl
    flds .l683_1(%rip)
    wait
    testb %al, %cl
    fxch %st(1)
    fxch %st(2)
    fxch %st(1)
    jne .l683_2
.l683_3:
    fstp %st(0)
    fucomi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l683_4
    fxch %st(1)
    fucomi %st(0), %st
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    fxch %st(1)
    jne .l683_5
.l683_4:
    faddp %st, %st(1)
    wait
    jmp .l683_6
.l683_5:
    fstpt (%rsp)
    wait
    leaq 32(%rsp), %rbx
    movq %rbx, %rdi
    fstpt 20(%rsp)
    wait
    callq __lasm_real_of
    fldt 20(%rsp)
    fstpt (%rsp)
    wait
    leaq 60(%rsp), %r14
    movq %r14, %rdi
    callq __lasm_real_of
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %rbx, %rdx
    callq __lasm_real_mul
    movq %r14, %rdi
    movq %r14, %rsi
    movq %r14, %rdx
    callq __lasm_real_mul
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_root
    movl $0, (%rbx)
    movq %rbx, %rdi
    movl $1, %esi
    callq __lasm_real_round
    fldz
    fldz
    fxch %st(2)
.l683_2:
    fstp %st(1)
    fstp %st(1)
    wait
.l683_6:
    addq $88, %rsp
    popq %rbx
    popq %r14
    retq
    .section .rodata
    .balign 4
.l683_1:
    .long 0x7f800000
    .balign 4

__lasm_real_erf:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $280, %rsp
    movq %rsi, %r14
    movq %rdi, %r13
    movl 4(%rsi), %eax
    cmpl $9, %eax
    jl .l684_0
    movl $256, %eax
    jmp .l684_1
.l684_0:
    movl 20(%r14), %ecx
    movl 24(%r14), %esi
    cvtsi2sd %rsi, %xmm1
    mulsd .l684_2(%rip), %xmm1
    cvtsi2sd %rcx, %xmm0
    addsd %xmm1, %xmm0
    mulsd .l684_3(%rip), %xmm0
    cmpl $-901, %eax
    jg .l684_4
    xorl %eax, %eax
.l684_1:
    xorps %xmm1, %xmm1
    cvtsi2sd %eax, %xmm1
    jmp .l684_5
.l684_4:
    cmpl $0, (%r14)
    je .l684_6
    xorpd .l684_7(%rip), %xmm0
.l684_6:
    addl $1023, %eax
    shlq $52, %rax
    movq %rax, %xmm1
    mulsd %xmm0, %xmm1
.l684_5:
    movl $120, %eax
    xorps %xmm0, %xmm0
    cvtsi2sd %eax, %xmm0
    comisd %xmm0, %xmm1
    jbe .l684_8
    xorl %esi, %esi
    testl %edx, %edx
    sete %sil
    movl $1, %eax
    movl $-40000, %ebx
    cmovel %eax, %ebx
    movq %r13, %rdi
    callq __lasm_real_whole
    movl %ebx, 4(%r13)
    movl $-2147483648, 24(%r13)
    jmp .l684_9
.l684_8:
    movl %edx, 4(%rsp)
    leaq 140(%rsp), %rbx
    movq %rbx, %rdi
    movq %r14, %rsi
    movq %r14, %rdx
    movsd %xmm1, 8(%rsp)
    callq __lasm_real_mul
    movl $1, (%rbx)
    leaq 252(%rsp), %r15
    movq %r15, %rdi
    movq %rbx, %rsi
    callq __lasm_real_exp
    leaq 16(%rsp), %rbx
    movq %rbx, %rdi
    movl $5, %esi
    callq __lasm_real_constant
    movq %r15, %rdi
    movq %r15, %rsi
    movq %rbx, %rdx
    callq __lasm_real_mul
    movl $6, %eax
    xorps %xmm0, %xmm0
    cvtsi2sd %eax, %xmm0
    movsd 8(%rsp), %xmm1
    comisd %xmm0, %xmm1
    jbe .l684_10
    movq %r13, 8(%rsp)
    leaq 112(%rsp), %rdi
    xorl %esi, %esi
    callq __lasm_real_whole
    leaq 196(%rsp), %r12
    movl $1, %r13d
    movq %r12, %rdi
    movl $1, %esi
    callq __lasm_real_whole
    movups (%r12), %xmm0
    movups 12(%r12), %xmm1
    leaq 224(%rsp), %rbp
    movups %xmm1, 12(%rbp)
    movaps %xmm0, (%rbp)
    movupd (%r14), %xmm0
    movupd 12(%r14), %xmm1
    leaq 80(%rsp), %rbx
    movapd %xmm0, (%rbx)
    movupd %xmm1, 12(%rbx)
    leaq 168(%rsp), %r15
.l684_11:
    movq %r15, %rdi
    leaq 112(%rsp), %rsi
    movl %r13d, %edx
    callq __lasm_real_times
    cmpl $1, 192(%rsp)
    adcl $-1, 172(%rsp)
    movups 196(%rsp), %xmm0
    movupd 208(%rsp), %xmm1
    movaps %xmm0, 112(%rsp)
    movupd %xmm1, 124(%rsp)
    movq %r12, %rdi
    movq %r12, %rsi
    movq %r14, %rdx
    callq __lasm_real_mul
    movq %r12, %rdi
    movq %r12, %rsi
    movq %r15, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movq %r15, %rdi
    movq %rbp, %rsi
    movl %r13d, %edx
    callq __lasm_real_times
    decl 172(%rsp)
    movaps 80(%rsp), %xmm0
    movaps %xmm0, 224(%rsp)
    movupd 92(%rsp), %xmm0
    movupd %xmm0, 236(%rsp)
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    callq __lasm_real_mul
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r15, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    incl %r13d
    cmpl $61, %r13d
    jne .l684_11
    leaq 48(%rsp), %rbx
    leaq 196(%rsp), %rsi
    leaq 80(%rsp), %rdx
    movq %rbx, %rdi
    callq __lasm_real_div
    leaq 252(%rsp), %rdx
    movq 8(%rsp), %r13
    movq %r13, %rdi
    movq %rbx, %rsi
    callq __lasm_real_mul
    cmpl $0, 4(%rsp)
    jne .l684_9
    jmp .l684_12
.l684_10:
    movups (%r14), %xmm0
    movups 12(%r14), %xmm1
    movups %xmm1, 28(%rsp)
    movaps %xmm0, 16(%rsp)
    movupd (%r14), %xmm0
    movupd 12(%r14), %xmm1
    movl $0, 140(%rsp)
    incl 144(%rsp)
    movapd %xmm0, 48(%rsp)
    movupd %xmm1, 60(%rsp)
    cmpl $0, 40(%rsp)
    je .l684_13
    movl $3, %ebx
    leaq 16(%rsp), %r14
    leaq 140(%rsp), %r15
    movl $-160, %ebp
    leaq 48(%rsp), %r12
.l684_14:
    movq %r14, %rdi
    movq %r14, %rsi
    movq %r15, %rdx
    callq __lasm_real_mul
    movq %r14, %rdi
    movq %r14, %rsi
    movl %ebx, %edx
    callq __lasm_real_part
    movl 52(%rsp), %eax
    addl %ebp, %eax
    cmpl %eax, 20(%rsp)
    jl .l684_13
    movq %r12, %rdi
    movq %r12, %rsi
    movq %r14, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    addl $2, %ebx
    cmpl $0, 40(%rsp)
    jne .l684_14
.l684_13:
    leaq 48(%rsp), %rsi
    leaq 252(%rsp), %rdx
    movq %r13, %rdi
    callq __lasm_real_mul
    incl 4(%r13)
    cmpl $0, 4(%rsp)
    je .l684_9
.l684_12:
    leaq 16(%rsp), %rbx
    movq %rbx, %rdi
    movl $1, %esi
    callq __lasm_real_whole
    movq %r13, %rdi
    movq %rbx, %rsi
    movq %r13, %rdx
    movl $1, %ecx
    callq __lasm_real_add
.l684_9:
    addq $280, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
    .balign 8
.l684_2:
    .quad 0x41f0000000000000
.l684_3:
    .quad 0x3bf0000000000000
    .balign 16
.l684_7:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

erfl:
    pushq %rbx
    subq $80, %rsp
    fldt 96(%rsp)
    fucomi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l685_0
    movl $0, 32(%rsp)
    fildl 32(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l685_1
.l685_0:
    fadd %st, %st(0)
    wait
.l685_2:
    addq $80, %rsp
    popq %rbx
    retq
.l685_1:
    fld %st(0)
    fstpt 48(%rsp)
    wait
    movl 56(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l685_3
    fucomi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    je .l685_4
.l685_3:
    fld %st(0)
    fstpt (%rsp)
    fstpt 36(%rsp)
    wait
    callq fabsl
    fstpt (%rsp)
    wait
    leaq 48(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    movq %rbx, %rdi
    movq %rbx, %rsi
    xorl %edx, %edx
    callq __lasm_real_erf
    movl $0, 20(%rsp)
    fildl 20(%rsp)
    wait
    xorl %eax, %eax
    fldt 36(%rsp)
    fxch %st(1)
    fcompi %st(1), %st
    fstp %st(0)
    wait
    seta %al
    movl %eax, (%rbx)
    movq %rbx, %rdi
    movl $1, %esi
    callq __lasm_real_round
    jmp .l685_2
.l685_4:
    movl $0, 24(%rsp)
    fildl 24(%rsp)
    wait
    xorl %eax, %eax
    fcompi %st(1), %st
    fstp %st(0)
    wait
    setbe %al
    leal -1(,%rax,2), %eax
    movl %eax, 28(%rsp)
    fildl 28(%rsp)
    wait
    jmp .l685_2

erfcl:
    pushq %rbp
    pushq %rbx
    subq $104, %rsp
    fldt 128(%rsp)
    fucomi %st(0), %st
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    jne .l686_0
    fadd %st, %st(0)
    wait
    jmp .l686_1
.l686_0:
    fld %st(0)
    fstpt 48(%rsp)
    wait
    movl 56(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l686_2
    fucomi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    je .l686_3
.l686_2:
    fld %st(0)
    fstpt (%rsp)
    fstpt 36(%rsp)
    wait
    callq fabsl
    fstpt (%rsp)
    wait
    leaq 48(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    xorl %ebp, %ebp
    movl %ebp, 20(%rsp)
    fildl 20(%rsp)
    wait
    xorl %edx, %edx
    fldt 36(%rsp)
    fcompi %st(1), %st
    fstp %st(0)
    wait
    setae %dl
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_erf
    movl %ebp, 24(%rsp)
    fildl 24(%rsp)
    fldt 36(%rsp)
    fxch %st(1)
    fcompi %st(1), %st
    fstp %st(0)
    wait
    jbe .l686_4
    leaq 76(%rsp), %rbx
    movq %rbx, %rdi
    movl $1, %esi
    callq __lasm_real_whole
    leaq 48(%rsp), %rdi
    movq %rdi, %rsi
    movq %rbx, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
.l686_4:
    leaq 48(%rsp), %rdi
    movl $1, %esi
    callq __lasm_real_round
    jmp .l686_1
.l686_3:
    movl $0, 28(%rsp)
    fildl 28(%rsp)
    wait
    xorl %eax, %eax
    fcompi %st(1), %st
    fstp %st(0)
    wait
    seta %al
    addl %eax, %eax
    movl %eax, 32(%rsp)
    fildl 32(%rsp)
    wait
.l686_1:
    addq $104, %rsp
    popq %rbx
    popq %rbp
    retq

__lasm_real_gamma:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $248, %rsp
    movq %rdi, %rbp
    movupd (%rsi), %xmm0
    movupd 12(%rsi), %xmm1
    leaq 48(%rsp), %r15
    movupd %xmm1, 12(%r15)
    movapd %xmm0, (%r15)
    leaq 164(%rsp), %r12
    movl $1, %ebx
    movq %r12, %rdi
    movl $1, %esi
    callq __lasm_real_whole
    leaq 220(%rsp), %r13
    movq %r13, %rdi
    movl $2, %esi
    callq __lasm_real_whole
    leaq 20(%rsp), %r14
.l687_0:
    cmpl $1, %ebx
    movq %r13, %rdx
    cmoveq %r12, %rdx
    movq %r14, %rdi
    movq %r15, %rsi
    movl $1, %ecx
    callq __lasm_real_add
    cmpl $0, 44(%rsp)
    je .l687_1
    cmpl $-41, 24(%rsp)
    jle .l687_2
    addl $-1, %ebx
    jb .l687_0
    movupd 164(%rsp), %xmm0
    movupd 176(%rsp), %xmm1
    movupd %xmm1, 140(%rsp)
    movapd %xmm0, 128(%rsp)
    movl 52(%rsp), %eax
    cmpl $6, %eax
    jg .l687_3
    xorl %ecx, %ecx
    xorps %xmm0, %xmm0
    cvtsi2sd %ecx, %xmm0
    movsd %xmm0, 120(%rsp)
    movl $40, %ecx
    xorps %xmm0, %xmm0
    cvtsi2sd %ecx, %xmm0
    movsd %xmm0, 8(%rsp)
    leaq 128(%rsp), %r14
    leaq 48(%rsp), %r15
    leaq 164(%rsp), %r12
.l687_4:
    movl 68(%rsp), %ecx
    movl 72(%rsp), %edx
    xorps %xmm1, %xmm1
    cvtsi2sd %rdx, %xmm1
    xorps %xmm0, %xmm0
    cvtsi2sd %rcx, %xmm0
    mulsd .l687_5(%rip), %xmm1
    addsd %xmm1, %xmm0
    mulsd .l687_6(%rip), %xmm0
    cmpl $-901, %eax
    jg .l687_7
    movsd 120(%rsp), %xmm1
    jmp .l687_8
.l687_7:
    cmpl $0, 48(%rsp)
    je .l687_9
    xorpd .l687_10(%rip), %xmm0
.l687_9:
    addl $1023, %eax
    shlq $52, %rax
    movq %rax, %xmm1
    mulsd %xmm0, %xmm1
.l687_8:
    movsd 8(%rsp), %xmm0
    comisd %xmm1, %xmm0
    jbe .l687_3
    movq %r14, %rdi
    movq %r14, %rsi
    movq %r15, %rdx
    callq __lasm_real_mul
    movq %r15, %rdi
    movq %r15, %rsi
    movq %r12, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movl 52(%rsp), %eax
    jmp .l687_4
.l687_2:
    movq %rbp, %r13
    leaq 80(%rsp), %r14
    movl $10, %ebp
    movq %r14, %rdi
    movl $10, %esi
    callq __lasm_real_constant
    leaq 20(%rsp), %r15
    leaq 192(%rsp), %r12
.l687_11:
    decl %ebp
    movq %r14, %rdi
    movq %r14, %rsi
    movq %r15, %rdx
    callq __lasm_real_mul
    xorb $1, 80(%rsp)
    movq %r12, %rdi
    movl %ebp, %esi
    callq __lasm_real_constant
    movq %r14, %rdi
    movq %r14, %rsi
    movq %r12, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    cmpl $6, %ebp
    ja .l687_11
    xorb $1, 80(%rsp)
    leaq 20(%rsp), %rdx
    movq %r14, %rdi
    movq %r14, %rsi
    callq __lasm_real_mul
    testl %ebx, %ebx
    movq %r13, %rbp
    jne .l687_1
    leaq 192(%rsp), %r15
    leaq 20(%rsp), %rsi
    movq %r15, %rdi
    callq __lasm_real_log_near
    leaq 80(%rsp), %r14
    movq %r14, %rdi
    movq %r14, %rsi
    movq %r15, %rdx
    xorl %ecx, %ecx
    jmp .l687_12
.l687_3:
    movq %rbp, 8(%rsp)
    leaq 20(%rsp), %r15
    leaq 48(%rsp), %r12
    movq %r15, %rdi
    movq %r12, %rsi
    callq __lasm_real_log
    leaq 164(%rsp), %r13
    movupd (%r13), %xmm0
    movupd 12(%r13), %xmm1
    leaq 80(%rsp), %r14
    movapd %xmm0, (%r14)
    movupd %xmm1, 12(%r14)
    decl 4(%r14)
    movq %r14, %rdi
    movq %r12, %rsi
    movq %r14, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    movq %r14, %rdi
    movq %r14, %rsi
    movq %r15, %rdx
    callq __lasm_real_mul
    movq %r14, %rdi
    movq %r14, %rsi
    movq %r12, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    movq %r15, %rdi
    movl $4, %esi
    callq __lasm_real_constant
    xorl %ebx, %ebx
    movq %r14, %rdi
    movq %r14, %rsi
    movq %r15, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movq %r12, %rdi
    movq %r13, %rsi
    movq %r12, %rdx
    callq __lasm_real_div
    leaq 192(%rsp), %rdi
    movq %r12, %rsi
    movq %r12, %rdx
    callq __lasm_real_mul
    movl $__lasm_real_stirling+16, %ebp
    movl $-160, %r13d
.l687_13:
    leaq (%rbx,%rbx,8), %rax
    movq __lasm_real_stirling(,%rax,4), %rax
    movq %rax, 20(%rsp)
    xorl %eax, %eax
.l687_14:
    movl (%rbp,%rax,4), %ecx
    movl %ecx, 28(%rsp,%rax,4)
    incq %rax
    cmpq $5, %rax
    jne .l687_14
    movq %r15, %rdi
    movq %r15, %rsi
    movq %r12, %rdx
    callq __lasm_real_mul
    movl 84(%rsp), %eax
    addl %r13d, %eax
    cmpl %eax, 24(%rsp)
    jl .l687_15
    movq %r14, %rdi
    movq %r14, %rsi
    movq %r15, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movq %r12, %rdi
    movq %r12, %rsi
    leaq 192(%rsp), %rdx
    callq __lasm_real_mul
    incq %rbx
    addq $36, %rbp
    cmpq $30, %rbx
    jne .l687_13
.l687_15:
    cmpl $1, 132(%rsp)
    movq 8(%rsp), %rbp
    jne .l687_16
    cmpl $-2147483648, 152(%rsp)
    je .l687_1
.l687_16:
    leaq 20(%rsp), %r15
    leaq 128(%rsp), %rsi
    movq %r15, %rdi
    callq __lasm_real_log
    leaq 80(%rsp), %r14
    movq %r14, %rdi
    movq %r14, %rsi
    movq %r15, %rdx
    movl $1, %ecx
.l687_12:
    callq __lasm_real_add
.l687_1:
    movups (%r14), %xmm0
    movups 12(%r14), %xmm1
    movups %xmm1, 12(%rbp)
    movups %xmm0, (%rbp)
    addq $248, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
    .balign 8
.l687_5:
    .quad 0x41f0000000000000
.l687_6:
    .quad 0x3bf0000000000000
    .balign 16
.l687_10:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

lgammal_r:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $232, %rsp
    fldt 288(%rsp)
    wait
    movl $1, (%rdi)
    fld %st(0)
    fstpt 64(%rsp)
    wait
    movl 72(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l688_0
    fmul %st, %st(0)
    wait
    jmp .l688_1
.l688_0:
    movq %rdi, %rbx
    movl $0, 48(%rsp)
    fildl 48(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l688_2
    fld %st(0)
    fstpt 64(%rsp)
    wait
    xorl %eax, %eax
    cmpw $0, 72(%rsp)
    setns %al
    leal -1(,%rax,2), %eax
    movl %eax, (%rbx)
    movl $1, 32(%rsp)
    fildl 32(%rsp)
    fstpt 20(%rsp)
    fstpt (%rsp)
    wait
    callq fabsl
    fldt 20(%rsp)
    fdivp %st, %st(1)
    wait
    jmp .l688_1
.l688_2:
    movl $0, 44(%rsp)
    fildl 44(%rsp)
    fcompi %st(1), %st
    wait
    jbe .l688_3
    fld %st(0)
    fstpt 64(%rsp)
    wait
    movl $32767, %eax
    andl 72(%rsp), %eax
    cmpl $16446, %eax
    ja .l688_4
    fld %st(0)
    fstpt (%rsp)
    fstpt 52(%rsp)
    wait
    callq truncl
    fldt 52(%rsp)
    fxch %st(1)
    fucompi %st(1), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l688_5
.l688_4:
    movl $1, 36(%rsp)
    fsub %st, %st(0)
    fidivrl 36(%rsp)
    wait
    jmp .l688_1
.l688_3:
    fstpt (%rsp)
    wait
    leaq 64(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_gamma
    movq %rbx, %rdi
.l688_6:
    movl $1, %esi
    callq __lasm_real_round
.l688_1:
    addq $232, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l688_5:
    flds .l688_7(%rip)
    fxch %st(1)
    fcomi %st(1), %st
    fstp %st(1)
    wait
    jbe .l688_8
    fstpt (%rsp)
    wait
    leaq 120(%rsp), %r14
    movq %r14, %rdi
    callq __lasm_real_of
    movl $0, (%r14)
    leaq 64(%rsp), %r15
    movq %r15, %rdi
    movq %r14, %rsi
    callq __lasm_real_log
    xorb $1, (%r15)
    jmp .l688_9
.l688_8:
    fadds .l688_10(%rip)
    fstpt (%rsp)
    wait
    callq floorl
    fld %st(0)
    fstpt 20(%rsp)
    fldt 52(%rsp)
    fsubp %st, %st(1)
    fstpt (%rsp)
    wait
    leaq 64(%rsp), %r14
    movq %r14, %rdi
    callq __lasm_real_of
    leaq 204(%rsp), %r15
    xorl %ebp, %ebp
    movq %r15, %rdi
    xorl %esi, %esi
    callq __lasm_real_constant
    incl 4(%r15)
    movq %r14, %rdi
    movq %r14, %rsi
    movq %r15, %rdx
    callq __lasm_real_mul
    leaq 148(%rsp), %rdi
    movq %r14, %rsi
    movl $1, %edx
    callq __lasm_real_wave
    fldt 20(%rsp)
    fld %st(0)
    fstpt 96(%rsp)
    wait
    movl $32767, %eax
    movl 104(%rsp), %ecx
    andl %eax, %ecx
    cmpl $16446, %ecx
    ja .l688_11
    movl $2, 40(%rsp)
    fidivl 40(%rsp)
    fld %st(0)
    fstpt 96(%rsp)
    wait
    andl 104(%rsp), %eax
    cmpl $16446, %eax
    ja .l688_12
    fld %st(0)
    fstpt (%rsp)
    fstpt 20(%rsp)
    wait
    callq truncl
    fldt 20(%rsp)
    fxch %st(1)
    fucompi %st(1), %st
    fstp %st(0)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    movzbl %cl, %ebp
    jmp .l688_13
.l688_11:
    fstp %st(0)
    wait
.l688_13:
    fldz
.l688_12:
    fstp %st(0)
    wait
    leaq 148(%rsp), %r14
    movl (%r14), %r13d
    movl $0, (%r14)
    movq %r14, %rdi
    movq %r14, %rsi
    callq __lasm_real_log
    fldt 52(%rsp)
    fstpt (%rsp)
    wait
    leaq 120(%rsp), %r15
    movq %r15, %rdi
    callq __lasm_real_of
    leaq 176(%rsp), %r12
    movq %r12, %rdi
    movl $1, %esi
    callq __lasm_real_whole
    movq %r15, %rdi
    movq %r12, %rsi
    movq %r15, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    movq %r15, %rdi
    movq %r15, %rsi
    callq __lasm_real_gamma
    leaq 64(%rsp), %r12
    movq %r12, %rdi
    movl $3, %esi
    callq __lasm_real_constant
    movq %r12, %rdi
    movq %r12, %rsi
    movq %r14, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    movq %r12, %rdi
    movq %r12, %rsi
    movq %r15, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    cmpl %ebp, %r13d
    je .l688_14
.l688_9:
    movl $-1, (%rbx)
.l688_14:
    leaq 64(%rsp), %rdi
    jmp .l688_6
    .section .rodata
    .balign 4
.l688_7:
    .long 0x83800000
.l688_10:
    .long 0x3f000000
    .balign 4

lgammal:
    movl $signgam, %edi
    jmp lgammal_r

gammal:
    movl $signgam, %edi
    jmp lgammal_r

tgammal:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $232, %rsp
    fldt 272(%rsp)
    fucomi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l691_0
    flds .l691_1(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l691_2
.l691_0:
    fadd %st, %st(0)
    wait
.l691_3:
    addq $232, %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq
.l691_2:
    movl $0, 48(%rsp)
    fildl 48(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l691_4
    movl $1, 32(%rsp)
    fidivrl 32(%rsp)
    wait
    jmp .l691_3
.l691_4:
    movl $0, 44(%rsp)
    fildl 44(%rsp)
    fcompi %st(1), %st
    wait
    jbe .l691_5
    fld %st(0)
    fstpt 80(%rsp)
    wait
    movl $32767, %eax
    andl 88(%rsp), %eax
    cmpl $16446, %eax
    ja .l691_6
    fld %st(0)
    fstpt (%rsp)
    fstpt 20(%rsp)
    wait
    callq truncl
    fldt 20(%rsp)
    fxch %st(1)
    fucompi %st(1), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l691_5
.l691_6:
    fsub %st, %st(0)
    fdiv %st, %st(0)
    wait
    jmp .l691_3
.l691_5:
    movl $0, 40(%rsp)
    fildl 40(%rsp)
    fcompi %st(1), %st
    wait
    jbe .l691_7
    flds .l691_8(%rip)
    fxch %st(1)
    fcomi %st(1), %st
    fstp %st(1)
    wait
    jbe .l691_9
    fstpt (%rsp)
    wait
    leaq 120(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    movl $0, (%rbx)
    leaq 80(%rsp), %r14
    movq %r14, %rdi
    movq %rbx, %rsi
    callq __lasm_real_log
    xorb $1, (%r14)
    movl $1, %ebp
    jmp .l691_10
.l691_7:
    fstpt (%rsp)
    wait
    leaq 80(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_gamma
    xorl %ebp, %ebp
    jmp .l691_10
.l691_9:
    fld %st(0)
    fadds .l691_11(%rip)
    fstpt (%rsp)
    fstpt 20(%rsp)
    wait
    callq floorl
    fld %st(0)
    fstpt 52(%rsp)
    fldt 20(%rsp)
    fsubp %st, %st(1)
    fstpt (%rsp)
    wait
    leaq 80(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    leaq 204(%rsp), %r14
    xorl %ebp, %ebp
    movq %r14, %rdi
    xorl %esi, %esi
    callq __lasm_real_constant
    incl 4(%r14)
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    callq __lasm_real_mul
    leaq 148(%rsp), %rdi
    movq %rbx, %rsi
    movl $1, %edx
    callq __lasm_real_wave
    fldt 52(%rsp)
    fld %st(0)
    fstpt 64(%rsp)
    wait
    movl $32767, %eax
    movl 72(%rsp), %ecx
    andl %eax, %ecx
    cmpl $16446, %ecx
    ja .l691_12
    movl $2, 36(%rsp)
    fidivl 36(%rsp)
    fld %st(0)
    fstpt 64(%rsp)
    wait
    andl 72(%rsp), %eax
    cmpl $16446, %eax
    ja .l691_13
    fld %st(0)
    fstpt (%rsp)
    fstpt 52(%rsp)
    wait
    callq truncl
    fldt 52(%rsp)
    fxch %st(1)
    fucompi %st(1), %st
    fstp %st(0)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    movzbl %cl, %ebp
    jmp .l691_14
.l691_12:
    fstp %st(0)
    wait
.l691_14:
    fldz
.l691_13:
    fstp %st(0)
    wait
    leaq 148(%rsp), %rbx
    xorl (%rbx), %ebp
    movl $0, (%rbx)
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_log
    fldt 20(%rsp)
    fstpt (%rsp)
    wait
    leaq 120(%rsp), %r14
    movq %r14, %rdi
    callq __lasm_real_of
    leaq 176(%rsp), %r15
    movq %r15, %rdi
    movl $1, %esi
    callq __lasm_real_whole
    movq %r14, %rdi
    movq %r15, %rsi
    movq %r14, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    movq %r14, %rdi
    movq %r14, %rsi
    callq __lasm_real_gamma
    leaq 80(%rsp), %r15
    movq %r15, %rdi
    movl $3, %esi
    callq __lasm_real_constant
    movq %r15, %rdi
    movq %r15, %rsi
    movq %rbx, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    movq %r15, %rdi
    movq %r15, %rsi
    movq %r14, %rdx
    movl $1, %ecx
    callq __lasm_real_add
.l691_10:
    leaq 80(%rsp), %rbx
    movl 4(%rbx), %eax
    cmpl $15, %eax
    movl $15, %ecx
    cmovll %eax, %ecx
    movl %ecx, 4(%rbx)
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_exp
    movl %ebp, (%rbx)
    movq %rbx, %rdi
    movl $1, %esi
    callq __lasm_real_round
    jmp .l691_3
    .section .rodata
    .balign 4
.l691_1:
    .long 0x7f800000
.l691_8:
    .long 0x83800000
.l691_11:
    .long 0x3f000000
    .balign 4

__lasm_real_bessel:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $424, %rsp
    movl %edx, 28(%rsp)
    movq %rsi, %rbx
    movq %rdi, 120(%rsp)
    leaq 212(%rsp), %rdi
    movl $1, %esi
    callq __lasm_real_whole
    movl 4(%rbx), %eax
    cmpl $6, %eax
    jg .l692_0
    movl 20(%rbx), %ecx
    movl 24(%rbx), %edx
    cvtsi2sd %rdx, %xmm1
    mulsd .l692_1(%rip), %xmm1
    cvtsi2sd %rcx, %xmm0
    addsd %xmm1, %xmm0
    mulsd .l692_2(%rip), %xmm0
    cmpl $-901, %eax
    jg .l692_3
    xorl %eax, %eax
    xorps %xmm1, %xmm1
    cvtsi2sd %eax, %xmm1
    jmp .l692_4
.l692_3:
    cmpl $0, (%rbx)
    je .l692_5
    xorpd .l692_6(%rip), %xmm0
.l692_5:
    addl $1023, %eax
    shlq $52, %rax
    movq %rax, %xmm1
    mulsd %xmm0, %xmm1
.l692_4:
    movl $40, %eax
    xorps %xmm0, %xmm0
    cvtsi2sd %eax, %xmm0
    comisd %xmm1, %xmm0
    jbe .l692_0
    movupd (%rbx), %xmm0
    movupd 12(%rbx), %xmm1
    leaq 128(%rsp), %rdx
    movupd %xmm1, 12(%rdx)
    movapd %xmm0, (%rdx)
    decl 4(%rdx)
    leaq 396(%rsp), %rbx
    movq %rbx, %rdi
    movq %rdx, %rsi
    callq __lasm_real_mul
    movl $1, (%rbx)
    cmpl $0, 28(%rsp)
    je .l692_7
    leaq 176(%rsp), %rbx
    leaq 128(%rsp), %rsi
    movq %rbx, %rdi
    callq __lasm_real_log
    leaq 48(%rsp), %r14
    movq %r14, %rdi
    movl $6, %esi
    callq __lasm_real_constant
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
.l692_7:
    movb $1, %r14b
    xorl %r13d, %r13d
    leaq 304(%rsp), %r15
    leaq 80(%rsp), %rbx
    leaq 48(%rsp), %r12
.l692_8:
    movq %r15, %rdi
    xorl %esi, %esi
    callq __lasm_real_whole
    leaq 368(%rsp), %rdi
    xorl %esi, %esi
    callq __lasm_real_whole
    leaq 272(%rsp), %rdi
    movl %r13d, %esi
    callq __lasm_real_whole
    movl %r14d, 32(%rsp)
    testb $1, %r14b
    leaq 128(%rsp), %rax
    leaq 212(%rsp), %rcx
    cmovneq %rcx, %rax
    movupd (%rax), %xmm0
    movupd 12(%rax), %xmm1
    movupd %xmm1, 92(%rsp)
    movapd %xmm0, 80(%rsp)
    xorl %r14d, %r14d
    movq %r13, 40(%rsp)
.l692_9:
    movq %r15, %rdi
    movq %r15, %rsi
    movq %rbx, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    cmpl $0, 28(%rsp)
    je .l692_10
    leaq 240(%rsp), %rbp
    movq %rbp, %rdi
    movq %rbx, %rsi
    leaq 272(%rsp), %rbx
    movq %rbx, %rdx
    callq __lasm_real_mul
    leaq 368(%rsp), %rdi
    movq %rdi, %rsi
    movq %rbp, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    leal 1(%r14), %r12d
    movq %rbp, %rdi
    leaq 212(%rsp), %r15
    movq %r15, %rsi
    movl %r12d, %edx
    callq __lasm_real_part
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %rbp, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    addl %r14d, %r13d
    incl %r13d
    movq %rbp, %rdi
    movq %r15, %rsi
    leaq 304(%rsp), %r15
    movl %r13d, %edx
    callq __lasm_real_part
    movq %rbx, %rdi
    movq %rbx, %rsi
    leaq 80(%rsp), %rbx
    movq %rbp, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    movl %r12d, %r14d
    leaq 48(%rsp), %r12
    jmp .l692_11
.l692_10:
    addl %r14d, %r13d
    incl %r13d
    movl %r14d, %eax
    incl %eax
    movl %eax, %r14d
.l692_11:
    movq %rbx, %rdi
    movq %rbx, %rsi
    leaq 396(%rsp), %rdx
    callq __lasm_real_mul
    imull %r14d, %r13d
    movq %rbx, %rdi
    movq %rbx, %rsi
    movl %r13d, %edx
    callq __lasm_real_part
    cmpl $0, 104(%rsp)
    movq 40(%rsp), %r13
    je .l692_12
    cmpl $-161, 84(%rsp)
    jg .l692_9
.l692_12:
    cmpl $0, 28(%rsp)
    movl 32(%rsp), %r14d
    je .l692_13
    movq %r12, %rdi
    movq %r15, %rsi
    leaq 176(%rsp), %rdx
    callq __lasm_real_mul
    incl 52(%rsp)
    movq %r15, %rdi
    movq %r12, %rsi
    leaq 368(%rsp), %rdx
    movl $1, %ecx
    callq __lasm_real_add
    testb $1, %r14b
    jne .l692_14
    movq %r12, %rdi
    leaq 212(%rsp), %rsi
    leaq 128(%rsp), %rdx
    callq __lasm_real_div
    movq %r15, %rdi
    movq %r15, %rsi
    movq %r12, %rdx
    movl $1, %ecx
    callq __lasm_real_add
.l692_14:
    movq %r12, %rdi
    xorl %esi, %esi
    callq __lasm_real_constant
    incl 52(%rsp)
    movq %r15, %rdi
    movq %r15, %rsi
    movq %r12, %rdx
    callq __lasm_real_div
.l692_13:
    leaq (,%r13,8), %rax
    addq %r13, %rax
    leaq (%rax,%rax,2), %rax
    addq %r13, %rax
    movupd 304(%rsp), %xmm0
    movupd 316(%rsp), %xmm1
    movq 120(%rsp), %rcx
    movupd %xmm1, 12(%rcx,%rax)
    movupd %xmm0, (%rcx,%rax)
    movl $1, %r13d
    testb $1, %r14b
    movl $0, %r14d
    jne .l692_8
    jmp .l692_15
.l692_0:
    movq %rbx, %rdi
    movl $1, %esi
    callq __lasm_real_round
    fstpt (%rsp)
    wait
    leaq 48(%rsp), %r14
    movq %r14, %rdi
    callq __lasm_real_turns
    movl %eax, %ebp
    leaq 128(%rsp), %rdi
    movq %r14, %rsi
    movl $1, %edx
    callq __lasm_real_wave
    leaq 176(%rsp), %rdi
    movq %r14, %rsi
    xorl %edx, %edx
    callq __lasm_real_wave
    testb $1, %bpl
    je .l692_16
    movups 140(%rsp), %xmm0
    movups %xmm0, 60(%rsp)
    movaps 128(%rsp), %xmm0
    movaps %xmm0, 48(%rsp)
    movaps 176(%rsp), %xmm0
    movaps %xmm0, 128(%rsp)
    movups 188(%rsp), %xmm0
    movups %xmm0, 140(%rsp)
    movaps 48(%rsp), %xmm0
    movaps %xmm0, 176(%rsp)
    movupd 60(%rsp), %xmm0
    movupd %xmm0, 188(%rsp)
    xorb $1, 176(%rsp)
.l692_16:
    cmpl $2, %ebp
    jb .l692_17
    xorb $1, 128(%rsp)
    xorb $1, 176(%rsp)
.l692_17:
    leaq 368(%rsp), %r15
    xorl %r14d, %r14d
    movq %r15, %rdi
    xorl %esi, %esi
    callq __lasm_real_constant
    incl 4(%r15)
    movq %r15, %rdi
    movq %r15, %rsi
    movq %rbx, %rdx
    callq __lasm_real_mul
    movq %r15, %rdi
    movq %r15, %rsi
    callq __lasm_real_root
    leaq 212(%rsp), %r12
    movq %r15, %rdi
    movq %r12, %rsi
    movq %r15, %rdx
    callq __lasm_real_div
    leaq 396(%rsp), %r15
    movq %r15, %rdi
    movq %r12, %rsi
    movq %rbx, %rdx
    callq __lasm_real_div
    addl $-3, 4(%r15)
    leaq 332(%rsp), %rbx
    xorl %eax, %eax
    cmpl $0, 28(%rsp)
    sete %al
    movl %eax, 36(%rsp)
    leaq 272(%rsp), %rcx
    leaq 240(%rsp), %rdx
    movq %rdx, %rax
    cmoveq %rcx, %rax
    movq %rax, 160(%rsp)
    movq %rcx, %rax
    cmoveq %rdx, %rax
    movq %rax, 168(%rsp)
    movb $1, %al
    movl %eax, 32(%rsp)
.l692_18:
    movups 212(%rsp), %xmm0
    movups 224(%rsp), %xmm1
    movups %xmm1, 316(%rsp)
    movaps %xmm0, 304(%rsp)
    movq %rbx, %rdi
    xorl %esi, %esi
    callq __lasm_real_whole
    movupd 212(%rsp), %xmm0
    movupd 224(%rsp), %xmm1
    movupd %xmm1, 92(%rsp)
    movapd %xmm0, 80(%rsp)
    movq %r14, 40(%rsp)
    leaq (,%r14,4), %rbp
    movl $1048576, 28(%rsp)
    movl $1, %r14d
    movl $1, %r12d
.l692_19:
    movl %r14d, %r15d
    imull %r15d, %r15d
    leaq 80(%rsp), %rbx
    movq %rbx, %rdi
    movq %rbx, %rsi
    leaq 396(%rsp), %rdx
    callq __lasm_real_mul
    movl %ebp, %eax
    subl %r15d, %eax
    movl %r15d, %edx
    subl %ebp, %edx
    xorl %r13d, %r13d
    cmpq %r15, %rbp
    cmoval %eax, %edx
    setb %r13b
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_times
    xorl %r13d, 80(%rsp)
    movq %rbx, %rdi
    movq %rbx, %rsi
    movl %r12d, %edx
    callq __lasm_real_part
    movl 84(%rsp), %r15d
    cmpl $-160, %r15d
    jl .l692_20
    cmpl 28(%rsp), %r15d
    jg .l692_20
    movaps 80(%rsp), %xmm0
    movaps %xmm0, 48(%rsp)
    movl %r12d, %eax
    shrl %eax
    andl $1, %eax
    xorl %eax, 48(%rsp)
    movupd 92(%rsp), %xmm0
    movupd %xmm0, 60(%rsp)
    movl %r12d, %eax
    andl $1, %eax
    leaq (%rax,%rax,8), %rcx
    leaq (%rcx,%rcx,2), %rcx
    addq %rax, %rcx
    leaq (%rsp,%rcx), %rdi
    addq $304, %rdi
    movq %rdi, %rsi
    leaq 48(%rsp), %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    incl %r12d
    addl $2, %r14d
    movl %r15d, 28(%rsp)
    jmp .l692_19
.l692_20:
    leaq 272(%rsp), %rdi
    leaq 176(%rsp), %rbx
    movq %rbx, %rsi
    leaq 128(%rsp), %r14
    movq %r14, %rdx
    xorl %ecx, %ecx
    callq __lasm_real_add
    leaq 240(%rsp), %rdi
    movq %r14, %rsi
    movq %rbx, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    testb $1, 32(%rsp)
    je .l692_21
    leaq 48(%rsp), %r15
    movq %r15, %rdi
    leaq 304(%rsp), %rsi
    movq 160(%rsp), %rdx
    callq __lasm_real_mul
    leaq 80(%rsp), %r14
    movq %r14, %rdi
    leaq 332(%rsp), %rbx
    movq %rbx, %rsi
    movq 168(%rsp), %rdx
    callq __lasm_real_mul
    movq %r15, %rdi
    movq %r15, %rsi
    movq %r14, %rdx
    movl 36(%rsp), %ecx
    callq __lasm_real_add
    movq 40(%rsp), %rdi
    leaq (%rdi,%rdi,8), %rax
    leaq (%rax,%rax,2), %rax
    addq 120(%rsp), %rdi
    addq %rax, %rdi
    movq %r15, %rsi
    leaq 368(%rsp), %rdx
    callq __lasm_real_mul
    movl $1, %r14d
    movl $0, 32(%rsp)
    jmp .l692_18
.l692_21:
    movups 284(%rsp), %xmm0
    leaq 48(%rsp), %rbx
    movups %xmm0, 12(%rbx)
    movaps 272(%rsp), %xmm0
    movaps %xmm0, (%rbx)
    movaps 240(%rsp), %xmm0
    movaps %xmm0, 272(%rsp)
    movups 252(%rsp), %xmm0
    movups %xmm0, 284(%rsp)
    movaps (%rbx), %xmm0
    movaps %xmm0, 240(%rsp)
    movups 12(%rbx), %xmm0
    movups %xmm0, 252(%rsp)
    xorb $1, 240(%rsp)
    leaq 304(%rsp), %rsi
    movq %rbx, %rdi
    movq 160(%rsp), %rdx
    callq __lasm_real_mul
    leaq 80(%rsp), %r15
    movq %r15, %rdi
    leaq 332(%rsp), %rsi
    movq 168(%rsp), %rdx
    callq __lasm_real_mul
    movq %rbx, %rdi
    movq %rbx, %rsi
    movq %r15, %rdx
    movl 36(%rsp), %ecx
    callq __lasm_real_add
    movq 40(%rsp), %rcx
    leaq (%rcx,%rcx,8), %rax
    leaq (%rax,%rax,2), %rax
    movq 120(%rsp), %rdi
    addq %rcx, %rdi
    addq %rax, %rdi
    leaq 368(%rsp), %rdx
    movq %rbx, %rsi
    callq __lasm_real_mul
.l692_15:
    addq $424, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
    .balign 8
.l692_1:
    .quad 0x41f0000000000000
.l692_2:
    .quad 0x3bf0000000000000
    .balign 16
.l692_6:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

__lasm_bessel_of:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $296, %rsp
    movl %esi, %ebp
    movl %edi, %ebx
    fldt 352(%rsp)
    wait
    movl %edi, %ecx
    notl %ecx
    xorl %eax, %eax
    testl $-2147483647, %ecx
    sete %al
    movl %edi, %r14d
    negl %r14d
    movl %edi, %r15d
    cmovnsl %r14d, %r15d
    testl %esi, %esi
    je .l693_0
    movl %eax, 16(%rsp)
.l693_1:
    fstpt (%rsp)
    wait
    leaq 68(%rsp), %rdi
    callq __lasm_real_of
    cmpl $2, %r15d
    jb .l693_2
    testl %ebp, %ebp
    jne .l693_2
    movl 72(%rsp), %eax
    cmpl $31, %eax
    jg .l693_2
    cvtsi2sd %r15d, %xmm0
    movl 88(%rsp), %ecx
    movl 92(%rsp), %edx
    cvtsi2sd %rdx, %xmm2
    mulsd .l693_3(%rip), %xmm2
    cvtsi2sd %rcx, %xmm1
    addsd %xmm2, %xmm1
    mulsd .l693_4(%rip), %xmm1
    cmpl $-901, %eax
    jg .l693_5
    xorl %eax, %eax
    xorps %xmm2, %xmm2
    cvtsi2sd %eax, %xmm2
    jmp .l693_6
.l693_0:
    fucomi %st(0), %st
    wait
    setnp %cl
    sete %dl
    testb %cl, %dl
    jne .l693_7
    fadd %st, %st(0)
    wait
    jmp .l693_8
.l693_7:
    fld %st(0)
    fstpt 96(%rsp)
    wait
    movl 104(%rsp), %edx
    shrl $15, %edx
    andl %r15d, %edx
    andl $1, %edx
    xorl %eax, %edx
    movl $0, 28(%rsp)
    fildl 28(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    je .l693_9
.l693_10:
    testl %ebx, %ebx
    je .l693_11
.l693_12:
    fstp %st(0)
    wait
    testl %edx, %edx
    movl $0, 24(%rsp)
    fildl 24(%rsp)
    fldz
    fchs
    fcmove %st(1), %st
    fstp %st(1)
    wait
    jmp .l693_8
.l693_5:
    cmpl $0, 68(%rsp)
    je .l693_13
    xorpd .l693_14(%rip), %xmm1
.l693_13:
    addl $1023, %eax
    shlq $52, %rax
    movq %rax, %xmm2
    mulsd %xmm1, %xmm2
.l693_6:
    comisd %xmm0, %xmm2
    jbe .l693_15
.l693_2:
    leaq 96(%rsp), %rdi
    leaq 68(%rsp), %rsi
    movl %ebp, %edx
    callq __lasm_real_bessel
    xorl %eax, %eax
    testl %ebx, %ebx
    setne %al
    leaq (%rax,%rax,8), %rcx
    leaq (%rcx,%rcx,2), %rcx
    addq %rax, %rcx
    movupd 96(%rsp,%rcx), %xmm0
    movupd 108(%rsp,%rcx), %xmm1
    movupd %xmm1, 44(%rsp)
    movapd %xmm0, 32(%rsp)
    cmpl $2, %r15d
    jb .l693_16
    movl %ebx, %ebp
    negl %ebp
    cmovsl %ebx, %ebp
    addl $-2, %ebp
    movl $2, %ebx
    leaq 164(%rsp), %r14
    leaq 32(%rsp), %r15
    leaq 68(%rsp), %r12
    leaq 96(%rsp), %r13
.l693_17:
    movq %r14, %rdi
    movq %r15, %rsi
    movq %r12, %rdx
    callq __lasm_real_div
    movq %r14, %rdi
    movq %r14, %rsi
    movl %ebx, %edx
    callq __lasm_real_times
    movq %r14, %rdi
    movq %r14, %rsi
    movq %r13, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    movups 44(%rsp), %xmm0
    movups %xmm0, 108(%rsp)
    movaps 32(%rsp), %xmm0
    movaps %xmm0, 96(%rsp)
    movupd 164(%rsp), %xmm0
    movupd 176(%rsp), %xmm1
    movapd %xmm0, 32(%rsp)
    movupd %xmm1, 44(%rsp)
    subl $1, %ebp
    setb %al
    cmpl $20000, 36(%rsp)
    jg .l693_16
    addl $2, %ebx
    testb %al, %al
    je .l693_17
.l693_16:
    leaq 32(%rsp), %rdi
    movl 16(%rsp), %eax
    xorl %eax, (%rdi)
    jmp .l693_18
.l693_15:
    mulsd .l693_19(%rip), %xmm0
    sqrtsd %xmm0, %xmm0
    cvttsd2si %xmm0, %r12d
    leal (%r15,%r12), %ebp
    addl $60, %ebp
    leaq 224(%rsp), %rdi
    xorl %esi, %esi
    callq __lasm_real_whole
    leaq 192(%rsp), %rdi
    movl $1, %esi
    callq __lasm_real_whole
    leaq 256(%rsp), %rdi
    xorl %esi, %esi
    callq __lasm_real_whole
    leaq 96(%rsp), %rdi
    leaq 68(%rsp), %rsi
    xorl %edx, %edx
    callq __lasm_real_bessel
    testl %ebp, %ebp
    jle .l693_20
    cmpl %r14d, %ebx
    cmovgl %ebx, %r14d
    leal 61(%r12), %r13d
    addl %r14d, %r12d
    leal 120(,%r12,2), %ebx
    leaq 164(%rsp), %r12
    leaq 68(%rsp), %rbp
    leaq 224(%rsp), %r15
.l693_21:
    movq %r12, %rdi
    leaq 192(%rsp), %rsi
    movq %rbp, %rdx
    callq __lasm_real_div
    movq %r12, %rdi
    movq %r12, %rsi
    movl %ebx, %edx
    callq __lasm_real_times
    movq %r12, %rdi
    movq %r12, %rsi
    movq %r15, %rdx
    movl $1, %ecx
    callq __lasm_real_add
    movups 204(%rsp), %xmm0
    movups %xmm0, 236(%rsp)
    movaps 192(%rsp), %xmm0
    movaps %xmm0, 224(%rsp)
    movupd 164(%rsp), %xmm0
    movupd 176(%rsp), %xmm1
    movapd %xmm0, 192(%rsp)
    movupd %xmm1, 204(%rsp)
    cmpl $2, %r13d
    jne .l693_22
    movupd 164(%rsp), %xmm0
    movupd 176(%rsp), %xmm1
    movupd %xmm1, 268(%rsp)
    movapd %xmm0, 256(%rsp)
.l693_22:
    leal (%r14,%r13), %eax
    decl %eax
    movl %r13d, %ecx
    decl %ecx
    addl $-2, %ebx
    movl %ecx, %r13d
    cmpl $1, %eax
    ja .l693_21
.l693_20:
    movl 128(%rsp), %eax
    xorl %ecx, %ecx
    cmpl 100(%rsp), %eax
    setg %cl
    leaq (%rcx,%rcx,8), %rax
    leaq (%rax,%rax,2), %rax
    leaq 192(%rsp), %rdx
    leaq 224(%rsp), %rsi
    cmovgq %rsi, %rdx
    addq %rcx, %rax
    leaq (%rsp,%rax), %rsi
    addq $96, %rsi
    leaq 32(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_div
    leaq 256(%rsp), %rdx
    movq %rbx, %rdi
    movq %rbx, %rsi
    callq __lasm_real_mul
    movl 16(%rsp), %eax
    xorl %eax, (%rbx)
    movq %rbx, %rdi
.l693_18:
    movl $1, %esi
    callq __lasm_real_round
.l693_8:
    addq $296, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l693_9:
    fld %st(0)
    fstpt 96(%rsp)
    wait
    movl 104(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l693_23
    fucomi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    je .l693_10
.l693_23:
    movl %edx, 16(%rsp)
    fstpt (%rsp)
    wait
    callq fabsl
    jmp .l693_1
.l693_11:
    fld %st(0)
    fstpt 96(%rsp)
    wait
    movl 104(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l693_24
    fucompi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    fldz
    je .l693_12
.l693_24:
    fstp %st(0)
    wait
    movl $1, 20(%rsp)
    fildl 20(%rsp)
    wait
    jmp .l693_8
    .section .rodata
    .balign 8
.l693_3:
    .quad 0x41f0000000000000
.l693_4:
    .quad 0x3bf0000000000000
    .balign 16
.l693_14:
    .quad 0x8000000000000000, 0x8000000000000000
.l693_19:
    .quad 0x4072c00000000000
    .balign 4

j0l:
    xorl %edi, %edi
    xorl %esi, %esi
    jmp __lasm_bessel_of

j1l:
    movl $1, %edi
    xorl %esi, %esi
    jmp __lasm_bessel_of

jnl:
    xorl %esi, %esi
    jmp __lasm_bessel_of

ynl:
    subq $40, %rsp
    fldt 48(%rsp)
    fucomi %st(0), %st
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    jne .l697_0
    fld %st(0)
    fadd %st(1), %st
    wait
    jmp .l697_1
.l697_0:
    flds .l697_2(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setnp %al
    sete %cl
    movl $0, 36(%rsp)
    fildl 36(%rsp)
    wait
    testb %al, %cl
    je .l697_3
.l697_1:
    movl $0, 24(%rsp)
    fildl 24(%rsp)
    fxch %st(2)
    fucompi %st(2), %st
    fstp %st(1)
    fld %st(0)
    fchs
    fcmovne %st(1), %st
    notl %edi
    fcmovu %st(1), %st
    testl $-2147483647, %edi
    fxch %st(1)
    fcmove %st(1), %st
    fstp %st(1)
    wait
.l697_4:
    addq $40, %rsp
    retq
.l697_3:
    fcompi %st(1), %st
    wait
    jb .l697_5
    movl $0, 32(%rsp)
    fildl 32(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l697_6
    movl $-1, 28(%rsp)
    fld %st(0)
    fmul %st(1), %st
    fidivrl 28(%rsp)
    wait
    jmp .l697_1
.l697_5:
    fstpt (%rsp)
    wait
    movl $1, %esi
    callq __lasm_bessel_of
    jmp .l697_4
.l697_6:
    fld %st(0)
    fsub %st(1), %st
    fldz
    fdivrp %st, %st(1)
    wait
    jmp .l697_1
    .section .rodata
    .balign 4
.l697_2:
    .long 0x7f800000
    .balign 4

y0l:
    xorl %edi, %edi
    jmp ynl

y1l:
    movl $1, %edi
    jmp ynl

__lasm_scaled:
    pushq %r14
    pushq %rbx
    subq $72, %rsp
    fldt 96(%rsp)
    fld %st(0)
    fstpt 32(%rsp)
    wait
    movl 40(%rsp), %eax
    notl %eax
    testl $32767, %eax
    je .l700_0
    movl $0, 28(%rsp)
    fildl 28(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l700_1
.l700_0:
    fadd %st, %st(0)
    wait
    jmp .l700_2
.l700_1:
    movq %rdi, %rbx
    fstpt (%rsp)
    wait
    leaq 32(%rsp), %r14
    movq %r14, %rdi
    callq __lasm_real_of
    cmpq $-39999, %rbx
    movq $-40000, %rax
    cmovgeq %rbx, %rax
    movl $40000, %ecx
    cmpq %rcx, %rax
    cmovgeq %rcx, %rax
    addl %eax, 4(%r14)
    movq %r14, %rdi
    xorl %esi, %esi
    callq __lasm_real_round
.l700_2:
    addq $72, %rsp
    popq %rbx
    popq %r14
    retq

scalblnl:
    jmp __lasm_scaled

frexpl:
    pushq %r14
    pushq %rbx
    subq $72, %rsp
    fldt 96(%rsp)
    wait
    movl $0, (%rdi)
    fld %st(0)
    fstpt 32(%rsp)
    wait
    movl 40(%rsp), %eax
    notl %eax
    testl $32767, %eax
    je .l702_0
    movl $0, 28(%rsp)
    fildl 28(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l702_1
.l702_0:
    fadd %st, %st(0)
    wait
    jmp .l702_2
.l702_1:
    movq %rdi, %rbx
    fstpt (%rsp)
    wait
    leaq 32(%rsp), %r14
    movq %r14, %rdi
    callq __lasm_real_of
    movl 4(%r14), %eax
    movl %eax, (%rbx)
    movl $0, 4(%r14)
    movq %r14, %rdi
    movl $1, %esi
    callq __lasm_real_round
.l702_2:
    addq $72, %rsp
    popq %rbx
    popq %r14
    retq

ilogbl:
    pushq %rbx
    subq $64, %rsp
    fldt 80(%rsp)
    wait
    movl $0, 28(%rsp)
    fildl 28(%rsp)
    fucompi %st(1), %st
    wait
    setnp %cl
    sete %dl
    movl $-2147483648, %eax
    testb %cl, %dl
    je .l703_0
    fstp %st(0)
    wait
    jmp .l703_1
.l703_0:
    fucomi %st(0), %st
    wait
    setp %cl
    setne %dl
    orb %cl, %dl
    jne .l703_2
    fld %st(0)
    fstpt 32(%rsp)
    wait
    movl 40(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l703_3
    fucomi %st(0), %st
    wait
    setnp %cl
    sete %dl
    movl $2147483647, %eax
    testb %cl, %dl
    jne .l703_2
.l703_3:
    fstpt (%rsp)
    wait
    leaq 32(%rsp), %rbx
    movq %rbx, %rdi
    callq __lasm_real_of
    movl 4(%rbx), %eax
    decl %eax
.l703_1:
    fldz
.l703_2:
    fstp %st(0)
    wait
    addq $64, %rsp
    popq %rbx
    retq

logbl:
    subq $72, %rsp
    fldt 80(%rsp)
    wait
    movl $0, 32(%rsp)
    fildl 32(%rsp)
    fucompi %st(1), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l704_0
    movl $-1, 24(%rsp)
    fildl 24(%rsp)
    fstpt 36(%rsp)
    fstpt (%rsp)
    wait
    callq fabsl
    fldt 36(%rsp)
    fdivp %st, %st(1)
    wait
    jmp .l704_1
.l704_0:
    fld %st(0)
    fstpt 48(%rsp)
    wait
    movl 56(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l704_2
    fmul %st, %st(0)
    wait
    jmp .l704_1
.l704_2:
    fstpt (%rsp)
    wait
    callq ilogbl
    movl %eax, 28(%rsp)
    fildl 28(%rsp)
    wait
.l704_1:
    addq $72, %rsp
    retq

significandl:
    subq $56, %rsp
    fldt 64(%rsp)
    fld %st(0)
    fstpt 32(%rsp)
    wait
    movl 40(%rsp), %eax
    notl %eax
    testl $32767, %eax
    je .l705_0
    movl $0, 16(%rsp)
    fildl 16(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    jne .l705_0
    fld %st(0)
    fstpt (%rsp)
    fstpt 20(%rsp)
    wait
    callq ilogbl
    negl %eax
    movslq %eax, %rdi
    fldt 20(%rsp)
    fstpt (%rsp)
    wait
    callq __lasm_scaled
.l705_0:
    addq $56, %rsp
    retq

modfl:
    pushq %rbx
    subq $80, %rsp
    movq %rdi, %rbx
    fldt 96(%rsp)
    fld %st(0)
    fstpt 48(%rsp)
    wait
    movl 56(%rsp), %eax
    notl %eax
    testl $32767, %eax
    fldz
    jne .l706_0
    fstp %st(0)
    fucomi %st(0), %st
    wait
    setnp %al
    sete %cl
    fld %st(0)
    wait
    testb %al, %cl
    jne .l706_1
.l706_0:
    fstp %st(0)
    fld %st(0)
    fstpt (%rsp)
    fstpt 68(%rsp)
    wait
    callq truncl
    fldt 68(%rsp)
    fxch %st(1)
.l706_1:
    fld %st(0)
    fstpt (%rbx)
    fld %st(1)
    fstpt 48(%rsp)
    wait
    movl 56(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l706_2
    fxch %st(1)
    fucomi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    fxch %st(1)
    je .l706_3
.l706_2:
    fsubr %st(1), %st
    wait
    jmp .l706_4
.l706_3:
    fstp %st(0)
    wait
    movl $0, 44(%rsp)
    fildl 44(%rsp)
    wait
.l706_4:
    fxch %st(1)
    fstpt 16(%rsp)
    fstpt (%rsp)
    wait
    callq copysignl
    addq $80, %rsp
    popq %rbx
    retq

fdiml:
    fldt 24(%rsp)
    fldt 8(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    wait
    jb .l707_0
    fstp %st(0)
    fstp %st(0)
    wait
    movl $0, -4(%rsp)
    fildl -4(%rsp)
    wait
    retq
.l707_0:
    fsubrp %st, %st(1)
    wait
    retq

__lasm_left:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    subq $104, %rsp
    movq %rsi, %rbx
    movq %rdi, %r14
    fldt 144(%rsp)
    fldt 160(%rsp)
    fstpt 64(%rsp)
    fld %st(0)
    fstpt 24(%rsp)
    fstpt (%rsp)
    wait
    leaq 36(%rsp), %r15
    movq %r15, %rdi
    callq __lasm_real_of
    fldt 64(%rsp)
    fstpt (%rsp)
    wait
    leaq 76(%rsp), %r12
    movq %r12, %rdi
    callq __lasm_real_of
    movl 4(%r15), %edi
    movl 4(%r12), %eax
    movl %edi, %ecx
    subl %eax, %ecx
    movl $0, (%r14)
    movl $-1, (%rbx)
    cmpl $-1, %ecx
    jl .l708_0
    movl 60(%rsp), %edx
    testq %rdx, %rdx
    je .l708_0
    shlq $32, %rdx
    movl 56(%rsp), %r10d
    orq %r10, %rdx
    movq 48(%rsp), %rsi
    movl 100(%rsp), %r8d
    shlq $32, %r8
    movl 96(%rsp), %r11d
    orq %r11, %r8
    movq 88(%rsp), %r9
    shrdq $1, %r10, %rsi
    shrq %rdx
    shrdq $1, %r11, %r9
    shrq %r8
    xorl %r10d, %r10d
    testl %ecx, %ecx
    js .l708_1
.l708_2:
    addl %r10d, %r10d
    cmpq %r8, %rdx
    ja .l708_3
    jne .l708_4
    cmpq %r9, %rsi
    jb .l708_4
.l708_3:
    subq %r9, %rsi
    sbbq %r8, %rdx
    orl $1, %r10d
.l708_4:
    movl %ecx, %r11d
    subl $1, %r11d
    jb .l708_1
    movq %rdx, %r15
    orq %rsi, %r15
    je .l708_5
    shldq $1, %rsi, %rdx
    addq %rsi, %rsi
    movl %r11d, %ecx
    jmp .l708_2
.l708_5:
    shll %cl, %r10d
    xorl %r11d, %r11d
    cmpl $32, %ecx
    cmovgel %r11d, %r10d
.l708_1:
    movq %rdx, %r11
    shldq $1, %rsi, %r11
    cmpl %eax, %edi
    setge %cl
    cmovlq %rdx, %r11
    movq %rsi, %r15
    shlq %cl, %r15
    movl %r10d, (%r14)
    movl $1, %ecx
    cmpq %r8, %r11
    ja .l708_6
    jne .l708_7
    cmpq %r9, %r15
    ja .l708_6
.l708_7:
    xorq %r8, %r11
    xorq %r9, %r15
    xorl %ecx, %ecx
    orq %r11, %r15
    setne %cl
    negl %ecx
.l708_6:
    movl %ecx, (%rbx)
    cmpl %eax, %edi
    jl .l708_0
    movl $2, %ecx
.l708_8:
    movl $0, 36(%rsp,%rcx,4)
    incq %rcx
    cmpq $7, %rcx
    jne .l708_8
    leaq 36(%rsp), %rbx
    movq %rdx, 20(%rbx)
    movq %rsi, %rcx
    shrq $32, %rcx
    movl %ecx, 16(%rbx)
    movl %esi, 12(%rbx)
    movl $0, (%rbx)
    incl %eax
    movl %eax, 4(%rbx)
    movq %rbx, %rdi
    callq __lasm_real_settle
    movq %rbx, %rdi
    movl $1, %esi
    callq __lasm_real_round
    jmp .l708_9
.l708_0:
    fldt 24(%rsp)
    fstpt (%rsp)
    wait
    callq fabsl
.l708_9:
    addq $104, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq

remquol:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $88, %rsp
    fldt 144(%rsp)
    fldt 128(%rsp)
    wait
    movl $0, 56(%rsp)
    fildl 56(%rsp)
    fucompi %st(2), %st
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    jne .l709_0
    fld %st(0)
    fstpt 32(%rsp)
    wait
    movl 40(%rsp), %eax
    notl %eax
    testl $32767, %eax
    je .l709_0
    fxch %st(1)
    fucomi %st(0), %st
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    fxch %st(1)
    jne .l709_1
.l709_0:
    fmulp %st, %st(1)
    fdiv %st, %st(0)
    wait
.l709_2:
    addq $88, %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq
.l709_1:
    movq %rdi, %rbx
    fld %st(0)
    fstpt 32(%rsp)
    wait
    movl 40(%rsp), %ebp
    fld %st(1)
    fstpt 32(%rsp)
    wait
    movl 40(%rsp), %r15d
    fld %st(1)
    fstpt 32(%rsp)
    wait
    movl 40(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l709_3
    fxch %st(1)
    fucomi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    fxch %st(1)
    je .l709_4
.l709_3:
    shrl $15, %ebp
    andl $1, %ebp
    shrl $15, %r15d
    andl $1, %r15d
    fxch %st(1)
    fstpt (%rsp)
    fstpt 76(%rsp)
    wait
    callq fabsl
    fld %st(0)
    fstpt 64(%rsp)
    fstpt 16(%rsp)
    fldt 76(%rsp)
    fstpt (%rsp)
    wait
    leaq 32(%rsp), %rdi
    leaq 60(%rsp), %r14
    movq %r14, %rsi
    callq __lasm_left
    movl (%r14), %eax
    testl %eax, %eax
    jle .l709_5
    movl 32(%rsp), %eax
    jmp .l709_6
.l709_5:
    movl 32(%rsp), %eax
    jne .l709_7
    movl %eax, %ecx
    andl $1, %ecx
    je .l709_7
.l709_6:
    fldt 64(%rsp)
    fsubrp %st, %st(1)
    wait
    incl %eax
.l709_7:
    andl $7, %eax
    movl %eax, %ecx
    negl %ecx
    cmpl %r15d, %ebp
    cmovel %eax, %ecx
    movl %ecx, (%rbx)
    movl $0, 52(%rsp)
    fildl 52(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l709_8
    fstp %st(0)
    wait
    movl $0, 48(%rsp)
    fildl 48(%rsp)
    wait
.l709_8:
    testl %ebp, %ebp
    fld %st(0)
    fchs
    fcmove %st(1), %st
    fstp %st(1)
    wait
    jmp .l709_2
.l709_4:
    fstp %st(1)
    wait
    movl $0, (%rbx)
    jmp .l709_2

remainderl:
    subq $40, %rsp
    fldt 48(%rsp)
    fldt 64(%rsp)
    fstpt 16(%rsp)
    fstpt (%rsp)
    wait
    leaq 36(%rsp), %rdi
    callq remquol
    addq $40, %rsp
    retq

dreml:
    subq $40, %rsp
    fldt 48(%rsp)
    fldt 64(%rsp)
    fstpt 16(%rsp)
    fstpt (%rsp)
    wait
    leaq 36(%rsp), %rdi
    callq remquol
    addq $40, %rsp
    retq

__lasm_step:
    fldt 8(%rsp)
    fld %st(0)
    fstpt -56(%rsp)
    wait
    movl $0, -28(%rsp)
    fildl -28(%rsp)
    fucompi %st(1), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l712_0
    fstp %st(0)
    wait
    movl $0, -32(%rsp)
    fildl -32(%rsp)
    fstpt -56(%rsp)
    wait
    movl $1, -56(%rsp)
    testl %edi, %edi
    fldt -56(%rsp)
    fld %st(0)
    fchs
    fcmove %st(1), %st
    fstp %st(1)
    wait
    retq
.l712_0:
    fstpt -24(%rsp)
    wait
    movl -16(%rsp), %eax
    shrl $15, %eax
    andl $1, %eax
    xorl %ecx, %ecx
    cmpl %edi, %eax
    sete %cl
    leal -1(,%rcx,2), %ecx
    movb $1, %dl
    xorl %esi, %esi
.l712_1:
    movl -56(%rsp,%rsi,4), %r8d
    leal (%r8,%rcx), %r9d
    movl %r9d, -56(%rsp,%rsi,4)
    cmpl %edi, %eax
    je .l712_2
    testl %r8d, %r8d
    jmp .l712_3
.l712_2:
    testl %r9d, %r9d
.l712_3:
    sete %r8b
    movl $1, %esi
    testb %dl, %r8b
    movl $0, %edx
    jne .l712_1
    movl -48(%rsp), %ecx
    movl -52(%rsp), %edx
    cmpl %edi, %eax
    jne .l712_4
    cmpl $0, -56(%rsp)
    jne .l712_4
    testl %edx, %edx
    jne .l712_4
    movl $-2147483648, -52(%rsp)
    jmp .l712_5
.l712_4:
    movl %ecx, %esi
    andl $32767, %esi
    cmpl %edi, %eax
    jne .l712_6
    testl %esi, %esi
    jne .l712_6
    testl %edx, %edx
    jns .l712_6
.l712_5:
    incl %ecx
    movl %ecx, -48(%rsp)
.l712_7:
    fldt -56(%rsp)
    wait
    retq
.l712_6:
    cmpl %edi, %eax
    je .l712_7
    testl %esi, %esi
    je .l712_7
    testl %edx, %edx
    js .l712_7
    decl %ecx
    movl %ecx, -48(%rsp)
    cmpl $2, %esi
    jb .l712_7
    orl $-2147483648, %edx
    movl %edx, -52(%rsp)
    jmp .l712_7

nextafterl:
    subq $56, %rsp
    fldt 80(%rsp)
    fldt 64(%rsp)
    fucomi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l713_0
    fxch %st(1)
    fucomi %st(0), %st
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    fxch %st(1)
    jne .l713_1
.l713_0:
    faddp %st, %st(1)
    wait
.l713_2:
    addq $56, %rsp
    retq
.l713_1:
    fucomi %st(1), %st
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    je .l713_3
    fstp %st(0)
    wait
    jmp .l713_2
.l713_3:
    xorl %edi, %edi
    fcomi %st(1), %st
    fstp %st(1)
    wait
    seta %dil
    fstpt (%rsp)
    wait
    callq __lasm_step
    fld %st(0)
    fstpt 32(%rsp)
    wait
    movl 40(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l713_4
    fucomi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    je .l713_5
.l713_4:
    fld %st(0)
    fstpt 32(%rsp)
    wait
    testl $32767, 40(%rsp)
    jne .l713_2
    movl $8388608, %eax
    jmp .l713_6
.l713_5:
    movl $2130706432, %eax
.l713_6:
    movl %eax, 32(%rsp)
    movl %eax, 28(%rsp)
    movss 32(%rsp), %xmm0
    mulss 28(%rsp), %xmm0
    movss %xmm0, 32(%rsp)
    jmp .l713_2

nexttowardl:
    jmp nextafterl

nextupl:
    subq $24, %rsp
    fldt 32(%rsp)
    fucomi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l715_0
    flds .l715_1(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l715_2
.l715_0:
    fadd %st, %st(0)
    wait
    jmp .l715_3
.l715_2:
    fstpt (%rsp)
    wait
    xorl %edi, %edi
    callq __lasm_step
.l715_3:
    addq $24, %rsp
    retq
    .section .rodata
    .balign 4
.l715_1:
    .long 0x7f800000
    .balign 4

nextdownl:
    subq $24, %rsp
    fldt 32(%rsp)
    fucomi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l716_0
    flds .l716_1(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l716_2
.l716_0:
    fadd %st, %st(0)
    wait
    jmp .l716_3
.l716_2:
    fstpt (%rsp)
    wait
    movl $1, %edi
    callq __lasm_step
.l716_3:
    addq $24, %rsp
    retq
    .section .rodata
    .balign 4
.l716_1:
    .long 0xff800000
    .balign 4

nexttoward:
    fldt 8(%rsp)
    wait
    movsd %xmm0, -8(%rsp)
    fldl -8(%rsp)
    fucompi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l717_0
    fucomi %st(0), %st
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    jne .l717_1
.l717_0:
    movsd %xmm0, -40(%rsp)
    fldl -40(%rsp)
    faddp %st, %st(1)
    fstpl -48(%rsp)
    wait
    movsd -48(%rsp), %xmm0
    retq
.l717_1:
    movsd %xmm0, -16(%rsp)
    fldl -16(%rsp)
    fucompi %st(1), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l717_2
    fstpl -32(%rsp)
    wait
    movsd -32(%rsp), %xmm0
    retq
.l717_2:
    movsd %xmm0, -24(%rsp)
    fldl -24(%rsp)
    fxch %st(1)
    fcompi %st(1), %st
    fstp %st(0)
    wait
    ja .l717_3
    movsd .l717_4(%rip), %xmm1
    jmp nextafter
.l717_3:
    movsd .l717_5(%rip), %xmm1
    jmp nextafter
    .section .rodata
.l717_4:
    .quad 0xfff0000000000000
    .balign 8
.l717_5:
    .quad 0x7ff0000000000000
    .balign 4

nexttowardf:
    fldt 8(%rsp)
    wait
    movss %xmm0, -4(%rsp)
    flds -4(%rsp)
    fucompi %st(0), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l718_0
    fucomi %st(0), %st
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    jne .l718_1
.l718_0:
    movss %xmm0, -20(%rsp)
    flds -20(%rsp)
    faddp %st, %st(1)
    fstps -24(%rsp)
    wait
    movss -24(%rsp), %xmm0
    retq
.l718_1:
    movss %xmm0, -8(%rsp)
    flds -8(%rsp)
    fucompi %st(1), %st
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l718_2
    fstps -16(%rsp)
    wait
    movss -16(%rsp), %xmm0
    retq
.l718_2:
    movss %xmm0, -12(%rsp)
    flds -12(%rsp)
    fxch %st(1)
    fcompi %st(1), %st
    fstp %st(0)
    wait
    ja .l718_3
    movss .l718_4(%rip), %xmm1
    jmp nextafterf
.l718_3:
    movss .l718_5(%rip), %xmm1
    jmp nextafterf
    .section .rodata
.l718_4:
    .long 0xff800000
    .balign 4
.l718_5:
    .long 0x7f800000
    .balign 4

__lasm_whole:
    pushq %rbp
    pushq %rbx
    subq $104, %rsp
    fldt 128(%rsp)
    fld %st(0)
    fstpt 32(%rsp)
    wait
    movl $32767, %eax
    andl 40(%rsp), %eax
    cmpl $16446, %eax
    ja .l719_0
    movl $0, 96(%rsp)
    fildl 96(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l719_1
.l719_0:
    fld %st(0)
    fstpt 32(%rsp)
    wait
    movl 40(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l719_2
    fadd %st, %st(0)
    wait
    jmp .l719_2
.l719_1:
    movl %edi, %ebx
    fld %st(0)
    fstpt (%rsp)
    fstpt 72(%rsp)
    wait
    callq fabsl
    fld %st(0)
    fstpt 48(%rsp)
    fstpt (%rsp)
    wait
    callq floorl
    fldt 72(%rsp)
    fldt 48(%rsp)
    fsub %st(2), %st
    wait
    testl %ebx, %ebx
    je .l719_3
    fstpt 60(%rsp)
    fxch %st(1)
    fstpt 48(%rsp)
    wait
    movl $0, 92(%rsp)
    fildl 92(%rsp)
    fcompi %st(1), %st
    fstp %st(0)
    wait
    seta %bpl
    callq __lasm_rounding
    testl %eax, %eax
    je .l719_4
    cmpl $3, %eax
    jne .l719_5
    movl $-1, %eax
    jmp .l719_4
.l719_5:
    cmpl $1, %eax
    sete %al
    xorb %al, %bpl
    movzbl %bpl, %eax
    negl %eax
    orl $1, %eax
.l719_4:
    fldt 72(%rsp)
    fldt 48(%rsp)
    fldt 60(%rsp)
    wait
    cmpl $2, %ebx
    jne .l719_6
    fldz
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setnp %cl
    sete %dl
    testb %cl, %dl
    jne .l719_6
    movl $1, %ecx
    cvtsi2ss %ecx, %xmm0
    addss .l719_7(%rip), %xmm0
    movss %xmm0, 32(%rsp)
    movss %xmm0, 100(%rsp)
    movss 32(%rsp), %xmm0
    mulss 100(%rsp), %xmm0
    movss %xmm0, 32(%rsp)
.l719_6:
    testl %eax, %eax
    fxch %st(1)
    fxch %st(2)
    fxch %st(1)
    je .l719_3
    jle .l719_8
    fldz
    fxch %st(1)
    fucompi %st(1), %st
    fstp %st(0)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    fldz
    fldz
    jne .l719_9
.l719_10:
    fstp %st(1)
    wait
    jmp .l719_8
.l719_3:
    flds .l719_11(%rip)
    fxch %st(1)
    fcomi %st(1), %st
    wait
    jbe .l719_12
.l719_9:
    fstp %st(1)
    fstp %st(0)
    wait
    movl $1, 84(%rsp)
    fxch %st(1)
    fiaddl 84(%rsp)
    wait
    jmp .l719_13
.l719_12:
    fucompi %st(1), %st
    fstp %st(0)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l719_14
    fld %st(1)
    fstpt 32(%rsp)
    wait
    movl $32767, %eax
    movl 40(%rsp), %ecx
    andl %eax, %ecx
    cmpl $16446, %ecx
    ja .l719_14
    movl $2, 88(%rsp)
    fld %st(1)
    fidivl 88(%rsp)
    fld %st(0)
    fstpt 32(%rsp)
    wait
    andl 40(%rsp), %eax
    cmpl $16446, %eax
    jbe .l719_15
.l719_8:
    fstp %st(0)
    wait
.l719_14:
    fxch %st(1)
.l719_13:
    fxch %st(1)
    fstpt 16(%rsp)
    fstpt (%rsp)
    wait
    callq copysignl
.l719_2:
    addq $104, %rsp
    popq %rbx
    popq %rbp
    retq
.l719_15:
    fstp %st(1)
    fld %st(0)
    fstpt (%rsp)
    fxch %st(1)
    fstpt 48(%rsp)
    fstpt 60(%rsp)
    wait
    callq truncl
    fldt 48(%rsp)
    fldt 72(%rsp)
    fldt 60(%rsp)
    fxch %st(3)
    fucompi %st(3), %st
    fstp %st(2)
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    fldz
    fldz
    fxch %st(2)
    fxch %st(3)
    fxch %st(2)
    jne .l719_10
    jmp .l719_9
    .section .rodata
    .balign 4
.l719_7:
    .long 0x35800000
.l719_11:
    .long 0x3f000000
    .balign 4

roundevenl:
    xorl %edi, %edi
    jmp __lasm_whole

fmal:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $296, %rsp
    fldt 384(%rsp)
    fldt 368(%rsp)
    fldt 352(%rsp)
    fld %st(0)
    fstpt 48(%rsp)
    wait
    movl 56(%rsp), %eax
    notl %eax
    testl $32767, %eax
    je .l721_0
    fld %st(1)
    fstpt 48(%rsp)
    wait
    movl 56(%rsp), %eax
    notl %eax
    testl $32767, %eax
    je .l721_0
    movl $0, 44(%rsp)
    fildl 44(%rsp)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    wait
    setnp %al
    sete %cl
    testb %al, %cl
    jne .l721_0
    movl $0, 40(%rsp)
    fildl 40(%rsp)
    fxch %st(2)
    fucomi %st(2), %st
    fstp %st(2)
    wait
    setp %al
    setne %cl
    orb %al, %cl
    jne .l721_1
.l721_0:
    fmulp %st, %st(1)
    faddp %st, %st(1)
    wait
.l721_2:
    addq $296, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l721_1:
    fld %st(2)
    fstpt 48(%rsp)
    wait
    movl 56(%rsp), %eax
    notl %eax
    testl $32767, %eax
    jne .l721_3
    fstp %st(1)
    fstp %st(0)
    fadd %st, %st(0)
    wait
    jmp .l721_2
.l721_3:
    fld %st(0)
    fstpt 172(%rsp)
    fstpt (%rsp)
    wait
    leaq 144(%rsp), %rdi
    fxch %st(1)
    fstpt 108(%rsp)
    fstpt 96(%rsp)
    wait
    callq __lasm_real_of
    fldt 96(%rsp)
    fstpt (%rsp)
    wait
    leaq 212(%rsp), %rdi
    callq __lasm_real_of
    fldt 108(%rsp)
    fstpt (%rsp)
    wait
    leaq 184(%rsp), %rdi
    callq __lasm_real_of
    xorl %eax, %eax
    xorl %ecx, %ecx
.l721_4:
    movl %eax, 240(%rsp,%rcx,4)
    movl %eax, 48(%rsp,%rcx,4)
    incq %rcx
    cmpq $12, %rcx
    jne .l721_4
    leaq 48(%rsp), %rax
    xorl %ecx, %ecx
    fldt 108(%rsp)
    fldt 96(%rsp)
    fldt 172(%rsp)
    wait
.l721_5:
    leaq 1(%rcx), %rdx
    movl 156(%rsp,%rcx,4), %esi
    movl $4, %edi
    xorl %r8d, %r8d
.l721_6:
    movl 208(%rsp,%rdi,4), %r9d
    imulq %rsi, %r9
    movl (%rax,%rdi,4), %r10d
    addq %r8, %r10
    addq %r9, %r10
    movl %r10d, (%rax,%rdi,4)
    movq %r10, %r8
    shrq $32, %r8
    incq %rdi
    cmpq $8, %rdi
    jne .l721_6
    movl %r8d, 80(%rsp,%rcx,4)
    addq $4, %rax
    movq %rdx, %rcx
    cmpq $4, %rdx
    jne .l721_5
    movl $3, %eax
.l721_7:
    movl 184(%rsp,%rax,4), %ecx
    movl %ecx, 260(%rsp,%rax,4)
    incq %rax
    cmpq $7, %rax
    jne .l721_7
    movl 216(%rsp), %edx
    addl 148(%rsp), %edx
    movl 188(%rsp), %ecx
    movl %edx, %eax
    movl %ecx, 28(%rsp)
    subl %ecx, %eax
    cmpl $0, 208(%rsp)
    movl 144(%rsp), %ecx
    movl %ecx, 20(%rsp)
    movl $1048576, %ecx
    cmovnel %eax, %ecx
    movl %ecx, %r11d
    negl %r11d
    cmovsl %ecx, %r11d
    movl 212(%rsp), %eax
    movl %eax, 36(%rsp)
    incl %r11d
    movl %ecx, 24(%rsp)
    testl %ecx, %ecx
    leaq 48(%rsp), %rsi
    leaq 240(%rsp), %rax
    movq %rax, %rcx
    cmovsq %rsi, %rcx
    movq %rcx, 128(%rsp)
    movl 184(%rsp), %ecx
    movl %ecx, 32(%rsp)
    cmovsq %rax, %rsi
    movq %rsi, 136(%rsp)
    leaq 244(%rsp), %r15
    leaq 52(%rsp), %rax
    movq %rax, %rcx
    cmovsq %r15, %rcx
    movq %rcx, 120(%rsp)
    cmovsq %rax, %r15
    movb $1, %r13b
.l721_8:
    testb $1, %r13b
    movq 128(%rsp), %r14
    cmovneq 136(%rsp), %r14
    movl %r11d, %ecx
    movl $1, %eax
    cmovnel %eax, %ecx
    movl %ecx, %esi
    shrl $5, %esi
    movl $0, %edi
    cmpl $32, %ecx
    jb .l721_9
    cmpl $12, %esi
    movl $12, %eax
    cmovbl %esi, %eax
    xorl %r8d, %r8d
    xorl %edi, %edi
.l721_10:
    orl (%r14,%r8,4), %edi
    incq %r8
    cmpq %r8, %rax
    jne .l721_10
.l721_9:
    movl %ecx, %eax
    andl $31, %eax
    movl %esi, %r8d
    cmpl $383, %ecx
    ja .l721_11
    testl %eax, %eax
    je .l721_11
    movl (%r14,%r8,4), %esi
    movl %eax, %ecx
    negb %cl
    shll %cl, %esi
    orl %esi, %edi
.l721_11:
    testb $1, %r13b
    movq %r15, %rcx
    cmovneq 120(%rsp), %rcx
    leaq (%rcx,%r8,4), %rsi
    leaq (%r14,%r8,4), %r9
    xorl %ebp, %ebp
.l721_12:
    leaq (%r8,%rbp), %rcx
    xorl %r10d, %r10d
    cmpq $11, %rcx
    ja .l721_13
    leaq (%r8,%rbp), %rcx
    addq $-11, %rcx
    movl (%r9,%rbp,4), %r12d
    testq %rcx, %rcx
    je .l721_14
    movl (%rsi,%rbp,4), %r10d
    jmp .l721_14
.l721_13:
    xorl %r12d, %r12d
.l721_14:
    movl %r12d, %ebx
    movl %eax, %ecx
    shrdl %cl, %r10d, %ebx
    testl %eax, %eax
    cmovel %r12d, %ebx
    movl %ebx, (%r14,%rbp,4)
    incq %rbp
    cmpq $12, %rbp
    jne .l721_12
    xorl %eax, %eax
    testl %edi, %edi
    setne %al
    orl %eax, (%r14)
    testb $1, %r13b
    movl $0, %r13d
    jne .l721_8
    movl 36(%rsp), %r9d
    xorl 20(%rsp), %r9d
    xorl %ecx, %ecx
    movl 32(%rsp), %r10d
    cmpl %r10d, %r9d
    setne %cl
    cmpl $0, 24(%rsp)
    cmovsl 28(%rsp), %edx
    movl %ecx, %eax
    negl %eax
    xorl %esi, %esi
.l721_15:
    movl 48(%rsp,%rsi,4), %r8d
    addq %rcx, %r8
    movl 240(%rsp,%rsi,4), %edi
    xorl %eax, %edi
    addq %r8, %rdi
    movl %edi, 48(%rsp,%rsi,4)
    movq %rdi, %rcx
    shrq $32, %rcx
    incq %rsi
    cmpq $12, %rsi
    jne .l721_15
    cmpl %r10d, %r9d
    je .l721_16
    shrq $32, %rdi
    jne .l721_16
    movl $1, %ecx
    xorl %eax, %eax
.l721_17:
    movl 48(%rsp,%rax,4), %esi
    notl %esi
    addq %rcx, %rsi
    movl %esi, 48(%rsp,%rax,4)
    shrq $32, %rsi
    incq %rax
    movq %rsi, %rcx
    cmpq $12, %rax
    jne .l721_17
    xorl $1, %r9d
.l721_16:
    incl %edx
    xorl %eax, %eax
.l721_18:
    cmpl $0, 92(%rsp,%rax,4)
    jne .l721_19
    decq %rax
    addl $-32, %edx
    cmpq $-12, %rax
    jne .l721_18
    jmp .l721_0
.l721_19:
    cmpl $-12, %eax
    je .l721_0
    fstp %st(1)
    fstp %st(1)
    fstp %st(0)
    wait
    movq %rax, %rsi
    negq %rsi
    leaq 7(%rax), %rcx
    movl $2, %edi
.l721_20:
    xorl %r8d, %r8d
    cmpq $-7, %rax
    jl .l721_21
    movl 76(%rsp,%rax,4), %r8d
.l721_21:
    movl %r8d, 144(%rsp,%rdi,4)
    incq %rax
    incq %rdi
    cmpq $7, %rdi
    jne .l721_20
    xorl %ebp, %ebp
    cmpl $6, %esi
    jg .l721_22
    movl %ecx, %eax
    xorl %ecx, %ecx
    xorl %esi, %esi
.l721_23:
    orl 48(%rsp,%rcx,4), %esi
    incq %rcx
    cmpq %rcx, %rax
    jne .l721_23
    xorl %ebp, %ebp
    testl %esi, %esi
    setne %bpl
.l721_22:
    leaq 144(%rsp), %rbx
    movl %edx, 4(%rbx)
    movl %r9d, (%rbx)
    movq %rbx, %rdi
    callq __lasm_real_settle
    orl %ebp, 8(%rbx)
    movq %rbx, %rdi
    xorl %esi, %esi
    callq __lasm_real_round
    jmp .l721_2

__lasm_real_constants:
    .long 0, 1, 34324134, 2322058356, 688016904, 2161908945, 3301335691, 560513588
    .long 3373259426, 0, 0, 2316113756, 1922610733, 1089684262, 66254511, 3387143064
    .long 3520035243, 2977044471, 0, 2, 2210799234, 3663591694, 3801083129, 2194868776
    .long 3931559467, 2863180822, 2472381917, 0, 1, 432019301, 3656986679, 792129017
    .long 1109370060, 2949297717, 1024321630, 2458288711, 0, 0, 3737559827, 323324749
    .long 3484454797, 1142497315, 2495385601, 636855604, 3946810947, 0, 0, 966875185
    .long 2889774359, 336175339, 1811858244, 1909754495, 349923469, 2423175810, 0, 0
    .long 201580340, 4133273625, 2714684474, 22203222, 3518906241, 2108737444, 2479122403, 0
    .long 0, 861416451, 2165714315, 3049819562, 12242526, 1943572770, 2554239256, 3532469010
    .long 0, 4294967295, 909193159, 4167183081, 268937504, 2578819602, 4132147942, 1435940780
    .long 3441863391, 0, 4294967295, 3733973723, 3087173010, 3313938736, 1850881531, 4178710809
    .long 1052918197, 2324271446, 0, 4294967294, 711260790, 598925192, 160984375, 3784901852
    .long 2188005338, 1393183022, 3562856637
    .balign 4

__lasm_real_stirling:
    .long 0, 4294967293, 2863311531, 2863311530, 2863311530, 2863311530, 2863311530, 2863311530
    .long 2863311530, 1, 4294967288, 3054198966, 1622543200, 190887435, 3054198966, 1622543200
    .long 190887435, 3054198966, 0, 4294967286, 3490513104, 13634816, 218157069, 3490513104
    .long 13634816, 218157069, 3490513104, 1, 4294967286, 2617884828, 3231451584, 163617801
    .long 2617884828, 3231451584, 163617801, 2617884828, 0, 4294967286, 2400554112, 1315966410
    .long 4266044957, 708597297, 1966719031, 3354991288, 3702059352, 1, 4294967287, 1483525278
    .long 3823374261, 1434897609, 2654879995, 3042471116, 3387155471, 4216686284, 0, 4294967289
    .long 3524075730, 550636832, 220254733, 3524075730, 550636832, 220254733, 3524075730, 1
    .long 4294967291, 625437068, 2629755139, 339105914, 2343423986, 52774761, 2057092833, 4061410904
    .long 0, 4294967294, 4291871672, 2982211635, 3502487540, 3236967423, 3283612849, 4029939664
    .long 3086266816, 1, 1, 3011546128, 1252459043, 1219578911, 3426657799, 3989730066
    .long 3237597037, 2990225416, 0, 4, 2812921990, 376439507, 2661753369, 1505758030
    .long 2057078884, 1728064826, 3597803921, 1, 8, 3019313900, 3865447765, 3024786066
    .long 3766264733, 1064382137, 1717622107, 2631477550, 0, 12, 3665038759, 1947051840
    .long 229064922, 2806045300, 1088058381, 3665038759, 2299635520, 1, 16, 2371099868
    .long 3528492076, 2497261103, 3029332403, 4285459492, 3797270361, 2366424432, 0, 20
    .long 2517187935, 592271403, 3702523544, 1147784366, 435048412, 923324866, 2832270413, 1
    .long 24, 379239364, 2595996678, 3150186006, 3288733338, 102144699, 379239364, 3900984714
    .long 0, 29, 1995641370, 2646393990, 1735340321, 433835080, 2255942418, 563985604
    .long 3063206011, 1, 34, 4077284223, 1057464824, 3666395257, 1232475700, 2785168732
    .long 4063458990, 2720566508, 0, 39, 657787784, 1934669953, 889948178, 1354268967
    .long 193466995, 3925944117, 2713439716, 1, 44, 897675595, 2942577188, 1129846548
    .long 1257652898, 607486321, 64250922, 3019922398, 0, 49, 2864747821, 2238967070
    .long 4008488094, 3940838808, 3282691802, 2029759203, 3729156988, 1, 55, 3419760950
    .long 353788340, 1912831070, 3632555083, 1079025487, 2003999691, 2541581864, 0, 60
    .long 1186615866, 3542248047, 2212128151, 760165212, 191564341, 1525726937, 3806409599, 1
    .long 66, 525379539, 2907009366, 165206145, 2261642914, 3036229625, 2329448470, 3118502917
    .long 0, 72, 188585453, 2961588457, 1200572181, 3367976828, 52865868, 3877291976
    .long 2784489209, 1, 78, 118960372, 2360987325, 1766715120, 1820739866, 3664024156
    .long 2035550284, 2700050661, 0, 84, 1723496209, 4102187264, 3344464251, 216016238
    .long 2542827019, 3658997145, 2834038344, 1, 90, 604616504, 311104632, 1000453615
    .long 1824441071, 617175733, 894892823, 3210226243, 0, 96, 3992714666, 3899484629
    .long 1170271096, 70348235, 2003887729, 1047297294, 3913331570, 1, 103, 3049733762
    .long 3177228244, 390797513, 1159214561, 4174134095, 2305238627, 2560234758
    .balign 4

__lasm_real_two_over_pi:
    .long 2734261102, 1313084713, 4230436817, 4113882560, 3680671129, 1011060801, 4266746795, 3736847713
    .long 3072618042, 1112396512, 105459434, 164729372, 4263373596, 2972297022, 3900847605, 784024708
    .long 3919343654, 3026157121, 965858873, 2203269620, 2625920907, 3187222587, 536385535, 3724908559
    .long 4012839307, 1510632735, 1832287951, 667617719, 1330003814, 2657085997, 1965537991, 3957715323
    .long 1023883767, 2320667370, 1811636145, 529358088, 1443049542, 4235946923, 4040145952, 2599695901
    .long 2850263393, 1592138504, 1704559967, 346056768, 2382354560, 1299392305, 101061974, 3396577481
    .long 1625455552, 2355840964, 432236493, 3706194218, 2203698294, 2341870758, 3719251153, 1461257534
    .long 2784954117, 1065235432, 851631695, 2553445819, 3275564783, 1797152504, 2671386421, 3404889885
    .long 2280726928, 2088510570, 4201567607, 758137659, 365302965, 2635711426, 3299688781, 744292364
    .long 1182631469, 1910741702, 2600493619, 2094183575, 2813646165, 938884823, 403743740, 1984768669
    .long 1688983408, 4168901463, 2960844565, 391530944, 3654695736, 2225589027, 611814102, 592730809
    .long 520100618, 4057976345, 4281442154, 510026071, 2571631532, 3632234167, 1696762344, 845201382
    .long 3452235529, 913101887, 1574428182, 3728431250, 2615027746, 3538454056, 1297670706, 3401979619
    .long 147553760, 1354766247, 502488032, 406065966, 1645380353, 1216568206, 4118786221, 4075363907
    .long 1246286695, 282647978, 1113566926, 1634378792, 179608019, 4070966911, 2002551746, 2743614561
    .long 2020837978, 2360327639, 1868801581, 3418354927, 2173528001, 642107989, 920242898, 2821229921
    .long 3262630162, 338035867, 1175635033, 3292841416, 2444381683, 385920323, 3571796265, 282459644
    .long 3187723412, 518966896, 4114486144, 4058825703, 3005806791, 2483393342, 1908519689, 787694859
    .long 2618460283, 548118453, 784503367, 791837549, 1426886823, 1914693483, 2529898826, 377086585
    .long 1099554804, 2543118468, 3873609521, 2573987208, 912219918, 4256937114, 1215079527, 1114796338
    .long 1569568789, 2668225980, 624004409, 1962351621, 805374989, 1745374040, 3995898026, 1191372660
    .long 618053030, 2113368648, 1861162655, 2794753782, 2444513619, 3522300623, 865607806, 1274374243
    .long 2992586461, 56443007, 2307205458, 1438671927, 282619186, 1211266380, 1540649294, 1851016641
    .long 151742965, 718628372, 2634491728, 73259835, 3032839914, 402229117, 1799993895, 489253270
    .long 2899101268, 346909410, 2424953224, 1349659838, 2751763463, 2003841267, 670826664, 1911179714
    .long 1715331172, 2212337559, 1067711892, 1133282829, 3728814493, 965905520, 3722950423, 1004472363
    .long 924164224, 1553170522, 2450591960, 3893342080, 1816920027, 261109878, 408491429, 1656474465
    .long 3112814525, 1074791666, 3525801289, 4139183035, 584821268, 170862217, 1988322355, 990452372
    .long 246037073, 3265469870, 3987673638, 1548599917, 2625252759, 1455457087, 66514953, 2353015705
    .long 829228980, 957685772, 1539561668, 2465549229, 3332753998, 3442976566, 2850460818, 2875736797
    .long 3731036655, 2356564619, 1748491260, 2879499825, 366977454, 14351116, 1716348087, 99430501
    .long 700405335, 989808569, 4184535998, 1977586472, 813738998, 2355500491, 67511034, 501537188
    .long 3007155995, 1460260150, 3913436836, 3188962595, 857385712, 2825211813, 3251769151, 198015067
    .long 1996038916, 2340123159, 2303960774, 3798888192, 3958331466, 2612517572, 3127290575, 3480624386
    .long 3509449137, 3248065655, 2915293768, 2258656759, 4102080047, 4037843692, 3720109119, 1843318815
    .long 3348149979, 708453795, 2595160211, 1403847767, 3065261353, 2122337191, 131731114, 1990285691
    .long 705828397, 3084713445, 4211006345, 4257122668, 1994718377, 108036158, 359564799, 2281506622
    .long 674457441, 2249730794, 3175985127, 3010358671, 963089755, 3207678167, 2216091440, 1127073589
    .long 1629867632, 3384331056, 4251762594, 10806380, 94428506, 1198465490, 308446300, 3108594032
    .long 3763759873, 1385772885, 1354224926, 3304141663, 1846797360, 1571368581, 3283230006, 849454263
    .long 148156906, 569841380, 1771010047, 662700812, 759205280, 3444545957, 550740659, 173879106
    .long 4189375450, 298892925, 3252394941, 397115810, 3395054088, 391458389, 2617364, 2139490273
    .long 1678447757, 1100406462, 2267741658, 3055905588, 2306604787, 94289849, 1332373672, 709515972
    .long 1337784365, 2556090261, 3354692941, 228997664, 1599579313, 1058313528, 2147557580, 2262659510
    .long 3737777504, 3205588301, 1795621292, 2962018496, 2991084881, 251338435, 1922382598, 2738176192
    .long 2078017228, 1172372009, 1321781974, 1106503902, 1685903460, 2603728601, 3281495252, 1484244451
    .long 1762908912, 1010481734, 407265141, 1442168274, 3331485277, 783084868, 239222300, 2277794281
    .long 4247385046, 3888806946, 898723781, 3758656983, 4293028462, 3338514625, 143881309, 2092084587
    .long 2641284475, 1916693009, 3333017591, 3748866490, 3384103168, 3071128290, 616199264, 2112195288
    .long 1949046029, 202932628, 1719539241, 24541855, 3204316655, 1163277950, 3641956844, 3116010492
    .long 2546214824, 834891505, 918918230, 2832774568, 3020868815, 763957812, 1466927446, 753127065
    .long 3105937066, 1584110634, 1053581073, 1242299899, 4108414267, 2385282786, 2228545961, 3036467694
    .long 4022940974, 1631137604, 557369561, 453704833, 1783299032, 472876212, 1401723214, 3424802012
    .long 1428870854, 3231062283, 3094354532, 2506711130, 653152831, 252804881, 3052729803, 4230855732
    .long 4005311692, 1575510110, 3717959271, 4013134520, 399088472, 1639733217, 3330494736, 1054361713
    .long 3722255405, 2702749510, 740415475, 1503165145, 3226771194, 2253388806, 1454275045, 908232994
    .long 2906184851, 1739253845, 942047899, 3888817165, 1370567577, 249014600, 90828978, 1705478271
    .long 2538375222, 3522802578, 558531195, 567253212, 2671793479, 3694818529, 1122723807, 2650693588
    .long 1587832699, 2058140322, 4132774792, 727038529, 141449606, 706839367, 971432841, 3567183168
    .long 4215925078, 4291432220, 2321138987, 4204053953, 3553608975, 2925190022, 3309789763, 2235270689
    .long 2490969223, 1628470092, 706358400, 314524560, 646482236, 2028258472, 2078008770, 985983732
    .long 646604791, 3214019883, 2741350803, 1024163005, 3696338019, 3710377441, 1763284122, 2502535208
    .long 3462968557, 153132868, 3398979171, 2188387196, 2117253391, 2398463975, 1444153585, 556441013
    .long 1300131665, 430287865, 3050758018, 1641911810, 907452218, 3298927235, 1844277882, 2369366456
    .long 2187080299, 1529300717, 872445696, 3528848636, 1297678720, 1910563135, 2310182387, 1688793518
    .long 2806724860, 1290449595, 1193741227, 3282515130, 1616043316, 4166400747, 2122985915, 911775159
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
    jnp .l725_0
    ucomisd %xmm5, %xmm5
    jnp .l725_0
    movapd %xmm0, %xmm10
    subsd %xmm0, %xmm10
    xorpd %xmm11, %xmm11
    movapd %xmm0, %xmm12
    cmpordpd %xmm11, %xmm12
    cmpunordpd %xmm11, %xmm10
    andpd %xmm12, %xmm10
    movd %xmm10, %ecx
    testb $1, %cl
    je .l725_1
    movapd %xmm1, %xmm11
    subsd %xmm1, %xmm11
    jmp .l725_2
.l725_1:
    ucomisd %xmm1, %xmm1
    movb $1, %al
    jp .l725_3
    movapd %xmm1, %xmm11
    subsd %xmm1, %xmm11
    ucomisd %xmm11, %xmm11
    jnp .l725_3
.l725_2:
    andb $1, %cl
    movzbl %cl, %eax
    movapd .l725_4(%rip), %xmm10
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
    movapd .l725_5(%rip), %xmm1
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
.l725_3:
    ucomisd %xmm2, %xmm2
    movapd %xmm2, %xmm11
    subsd %xmm2, %xmm11
    jp .l725_6
    ucomisd %xmm11, %xmm11
    jnp .l725_6
    movapd %xmm3, %xmm10
    subsd %xmm3, %xmm10
    jmp .l725_7
.l725_6:
    ucomisd %xmm3, %xmm3
    jp .l725_8
    movapd %xmm3, %xmm10
    subsd %xmm3, %xmm10
    ucomisd %xmm10, %xmm10
    jnp .l725_8
.l725_7:
    cmpunordsd %xmm11, %xmm11
    movsd .l725_9(%rip), %xmm4
    andpd %xmm4, %xmm11
    movapd .l725_4(%rip), %xmm5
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
    movapd .l725_5(%rip), %xmm4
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
.l725_10:
    movapd %xmm2, %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm3, %xmm5
    mulsd %xmm1, %xmm5
    subsd %xmm5, %xmm4
    movsd .l725_11(%rip), %xmm5
    mulsd %xmm5, %xmm4
    mulsd %xmm0, %xmm3
    mulsd %xmm1, %xmm2
    addsd %xmm3, %xmm2
    mulsd %xmm5, %xmm2
    movapd %xmm2, %xmm5
.l725_0:
    movapd %xmm4, %xmm0
    movapd %xmm5, %xmm1
    retq
.l725_8:
    testb %al, %al
    je .l725_10
    ucomisd %xmm9, %xmm9
    jp .l725_12
    subsd %xmm9, %xmm9
    ucomisd %xmm9, %xmm9
    jp .l725_13
.l725_12:
    ucomisd %xmm8, %xmm8
    jp .l725_14
    subsd %xmm8, %xmm8
    ucomisd %xmm8, %xmm8
    jp .l725_13
.l725_14:
    ucomisd %xmm7, %xmm7
    jp .l725_15
    subsd %xmm7, %xmm7
    ucomisd %xmm7, %xmm7
    jp .l725_13
.l725_15:
    ucomisd %xmm6, %xmm6
    jp .l725_0
    subsd %xmm6, %xmm6
    ucomisd %xmm6, %xmm6
    jnp .l725_0
.l725_13:
    movapd .l725_5(%rip), %xmm5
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
    jmp .l725_10
    .section .rodata
    .balign 16
.l725_4:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l725_5:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 8
.l725_9:
    .quad 0x3ff0000000000000
.l725_11:
    .quad 0x7ff0000000000000
    .balign 4

__divdc3:
    pushq %rbp
    pushq %rbx
    subq $152, %rsp
    movapd %xmm0, %xmm4
    movapd .l726_0(%rip), %xmm7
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
    je .l726_1
    movapd %xmm0, %xmm4
    subsd %xmm0, %xmm4
    ucomisd %xmm4, %xmm4
    movapd %xmm3, %xmm6
    movapd %xmm2, %xmm5
    jp .l726_1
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
.l726_1:
    maxsd %xmm7, %xmm8
    ucomisd %xmm9, %xmm8
    je .l726_2
    movapd %xmm8, %xmm0
    subsd %xmm8, %xmm0
    ucomisd %xmm0, %xmm0
    jp .l726_2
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
.l726_2:
    movapd %xmm5, %xmm0
    mulsd %xmm5, %xmm0
    movapd %xmm6, %xmm4
    mulsd %xmm6, %xmm4
    addsd %xmm0, %xmm4
    xorpd %xmm0, %xmm0
    movsd %xmm4, 80(%rsp)
    ucomisd %xmm0, %xmm4
    jne .l726_3
    jnp .l726_4
.l726_3:
    movapd 16(%rsp), %xmm0
    subsd %xmm0, %xmm0
    ucomisd %xmm0, %xmm0
    movapd %xmm1, %xmm4
    subsd %xmm1, %xmm4
    jp .l726_5
    ucomisd %xmm4, %xmm4
    jnp .l726_4
.l726_5:
    ucomisd %xmm4, %xmm4
    movapd .l726_0(%rip), %xmm5
    movapd 16(%rsp), %xmm4
    andpd %xmm4, %xmm5
    cmpunordsd %xmm0, %xmm0
    andpd %xmm0, %xmm4
    andnpd %xmm5, %xmm0
    orpd %xmm0, %xmm4
    movapd %xmm4, 16(%rsp)
    jp .l726_6
    andpd .l726_0(%rip), %xmm1
.l726_6:
    movapd %xmm3, %xmm6
    movapd %xmm2, %xmm5
.l726_4:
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
    jnp .l726_7
    ucomisd %xmm1, %xmm1
    jnp .l726_7
    xorpd %xmm0, %xmm0
    movsd 80(%rsp), %xmm2
    ucomisd %xmm0, %xmm2
    movapd 96(%rsp), %xmm4
    jne .l726_8
    jp .l726_8
    ucomisd %xmm4, %xmm4
    jnp .l726_9
    movapd 16(%rsp), %xmm0
    ucomisd %xmm0, %xmm0
    jnp .l726_9
.l726_8:
    movapd 16(%rsp), %xmm0
    ucomisd %xmm0, %xmm0
    subsd %xmm0, %xmm0
    movapd 48(%rsp), %xmm6
    jp .l726_10
    ucomisd %xmm0, %xmm0
    jnp .l726_10
    movapd %xmm6, %xmm2
    subsd %xmm6, %xmm2
    ucomisd %xmm2, %xmm2
    movapd 64(%rsp), %xmm5
    movapd 32(%rsp), %xmm7
    jnp .l726_11
    jmp .l726_12
.l726_10:
    movapd %xmm6, %xmm2
    subsd %xmm6, %xmm2
    ucomisd %xmm4, %xmm2
    movapd 64(%rsp), %xmm5
    movapd 32(%rsp), %xmm7
    jp .l726_12
    movapd %xmm4, %xmm3
    subsd %xmm4, %xmm3
    ucomisd %xmm3, %xmm3
    jnp .l726_12
.l726_11:
    movapd %xmm7, %xmm2
    subsd %xmm7, %xmm2
    ucomisd %xmm2, %xmm2
    jp .l726_13
    cmpunordsd %xmm0, %xmm0
    movsd .l726_14(%rip), %xmm1
    andpd %xmm1, %xmm0
    movapd 16(%rsp), %xmm3
    movapd %xmm3, %xmm2
    cmpordsd %xmm3, %xmm2
    andpd %xmm0, %xmm2
    movapd .l726_15(%rip), %xmm0
    andpd .l726_0(%rip), %xmm3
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
    movsd .l726_16(%rip), %xmm0
    mulsd %xmm0, %xmm8
    mulsd %xmm5, %xmm4
    mulsd %xmm1, %xmm3
    subsd %xmm3, %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm4, %xmm1
    jmp .l726_7
.l726_9:
    movapd 48(%rsp), %xmm1
    andpd .l726_0(%rip), %xmm1
    orpd .l726_17(%rip), %xmm1
    movapd 16(%rsp), %xmm8
    mulsd %xmm1, %xmm8
    mulsd %xmm4, %xmm1
    jmp .l726_7
.l726_13:
    movapd %xmm6, %xmm2
    subsd %xmm6, %xmm2
.l726_12:
    ucomisd %xmm6, %xmm6
    jp .l726_18
    ucomisd %xmm2, %xmm2
    jnp .l726_18
    ucomisd %xmm0, %xmm0
    jnp .l726_19
    jmp .l726_7
.l726_18:
    movapd %xmm7, %xmm3
    subsd %xmm7, %xmm3
    ucomisd %xmm3, %xmm3
    jnp .l726_7
    ucomisd %xmm7, %xmm0
    jp .l726_7
.l726_19:
    movapd %xmm4, %xmm0
    subsd %xmm4, %xmm0
    ucomisd %xmm0, %xmm0
    jp .l726_7
    cmpunordsd %xmm2, %xmm2
    movsd .l726_14(%rip), %xmm0
    andpd %xmm0, %xmm2
    movapd %xmm6, %xmm1
    cmpordsd %xmm6, %xmm1
    andpd %xmm2, %xmm1
    movapd .l726_15(%rip), %xmm2
    andpd .l726_0(%rip), %xmm6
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
.l726_7:
    movapd %xmm8, %xmm0
    addq $152, %rsp
    popq %rbx
    popq %rbp
    retq
    .section .rodata
    .balign 16
.l726_0:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 8
.l726_14:
    .quad 0x3ff0000000000000
.l726_15:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l726_16:
    .quad 0x7ff0000000000000
.l726_17:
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
    jnp .l727_0
    ucomiss %xmm5, %xmm5
    jnp .l727_0
    movaps %xmm0, %xmm10
    subss %xmm0, %xmm10
    xorps %xmm11, %xmm11
    movaps %xmm0, %xmm12
    cmpordps %xmm11, %xmm12
    cmpunordps %xmm11, %xmm10
    andps %xmm12, %xmm10
    movd %xmm10, %ecx
    testb $1, %cl
    je .l727_1
    movaps %xmm1, %xmm12
    subss %xmm1, %xmm12
    jmp .l727_2
.l727_1:
    ucomiss %xmm1, %xmm1
    movb $1, %al
    jp .l727_3
    movaps %xmm1, %xmm12
    subss %xmm1, %xmm12
    ucomiss %xmm12, %xmm12
    jnp .l727_3
.l727_2:
    andb $1, %cl
    movzbl %cl, %eax
    xorps %xmm10, %xmm10
    cvtsi2ss %eax, %xmm10
    movaps .l727_4(%rip), %xmm11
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
    movaps .l727_5(%rip), %xmm0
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
.l727_3:
    ucomiss %xmm2, %xmm2
    movaps %xmm2, %xmm11
    subss %xmm2, %xmm11
    jp .l727_6
    ucomiss %xmm11, %xmm11
    jnp .l727_6
    movaps %xmm3, %xmm10
    subss %xmm3, %xmm10
    jmp .l727_7
.l727_6:
    ucomiss %xmm3, %xmm3
    jp .l727_8
    movaps %xmm3, %xmm10
    subss %xmm3, %xmm10
    ucomiss %xmm10, %xmm10
    jnp .l727_8
.l727_7:
    cmpunordss %xmm11, %xmm11
    movss .l727_9(%rip), %xmm4
    andps %xmm4, %xmm11
    movaps .l727_4(%rip), %xmm5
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
    movaps .l727_5(%rip), %xmm4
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
.l727_10:
    movaps %xmm2, %xmm4
    mulss %xmm0, %xmm4
    movaps %xmm3, %xmm5
    mulss %xmm1, %xmm5
    subss %xmm5, %xmm4
    movss .l727_11(%rip), %xmm5
    mulss %xmm5, %xmm4
    mulss %xmm0, %xmm3
    mulss %xmm1, %xmm2
    addss %xmm3, %xmm2
    mulss %xmm5, %xmm2
    movaps %xmm2, %xmm5
.l727_0:
    insertps $16, %xmm5, %xmm4
    movaps %xmm4, %xmm0
    retq
.l727_8:
    testb %al, %al
    je .l727_10
    ucomiss %xmm9, %xmm9
    jp .l727_12
    subss %xmm9, %xmm9
    ucomiss %xmm9, %xmm9
    jp .l727_13
.l727_12:
    ucomiss %xmm8, %xmm8
    jp .l727_14
    subss %xmm8, %xmm8
    ucomiss %xmm8, %xmm8
    jp .l727_13
.l727_14:
    ucomiss %xmm7, %xmm7
    jp .l727_15
    subss %xmm7, %xmm7
    ucomiss %xmm7, %xmm7
    jp .l727_13
.l727_15:
    ucomiss %xmm6, %xmm6
    jp .l727_0
    subss %xmm6, %xmm6
    ucomiss %xmm6, %xmm6
    jnp .l727_0
.l727_13:
    movaps .l727_5(%rip), %xmm5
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
    jmp .l727_10
    .section .rodata
    .balign 16
.l727_4:
    .long 0x7fffffff, 0x7fffffff, 0x7fffffff, 0x7fffffff
.l727_5:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
    .balign 4
.l727_9:
    .long 0x3f800000
.l727_11:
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
    jne .l728_0
    jnp .l728_1
.l728_0:
    movaps %xmm0, %xmm4
    subss %xmm0, %xmm4
    movaps %xmm1, %xmm5
    subss %xmm1, %xmm5
    ucomiss %xmm5, %xmm4
    jp .l728_2
.l728_1:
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
    jnp .l728_3
    ucomiss %xmm5, %xmm5
    jnp .l728_3
    xorps %xmm7, %xmm7
    ucomiss %xmm7, %xmm6
    jne .l728_4
    jp .l728_4
    ucomiss %xmm1, %xmm1
    jnp .l728_5
    ucomiss %xmm0, %xmm0
    jnp .l728_5
.l728_4:
    ucomiss %xmm0, %xmm0
    movaps %xmm0, %xmm6
    subss %xmm0, %xmm6
    jp .l728_6
    ucomiss %xmm6, %xmm6
    jnp .l728_6
    movaps %xmm2, %xmm7
    subss %xmm2, %xmm7
    ucomiss %xmm7, %xmm7
    jnp .l728_7
    jmp .l728_8
.l728_6:
    movaps %xmm2, %xmm7
    subss %xmm2, %xmm7
    ucomiss %xmm1, %xmm7
    jp .l728_8
    movaps %xmm1, %xmm8
    subss %xmm1, %xmm8
    ucomiss %xmm8, %xmm8
    jnp .l728_8
.l728_7:
    movaps %xmm3, %xmm7
    subss %xmm3, %xmm7
    ucomiss %xmm7, %xmm7
    jp .l728_9
    cmpunordss %xmm6, %xmm6
    movss .l728_10(%rip), %xmm4
    andps %xmm4, %xmm6
    movaps %xmm0, %xmm5
    cmpordss %xmm0, %xmm5
    andps %xmm6, %xmm5
    movaps .l728_11(%rip), %xmm6
    andps .l728_12(%rip), %xmm0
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
    movss .l728_13(%rip), %xmm5
    mulss %xmm5, %xmm4
    mulss %xmm2, %xmm1
    mulss %xmm3, %xmm0
    subss %xmm0, %xmm1
    mulss %xmm5, %xmm1
    movaps %xmm1, %xmm5
    jmp .l728_3
.l728_5:
    andps .l728_12(%rip), %xmm2
    orps .l728_14(%rip), %xmm2
    mulss %xmm2, %xmm0
    mulss %xmm1, %xmm2
    movaps %xmm0, %xmm4
    jmp .l728_15
.l728_2:
    ucomiss %xmm5, %xmm5
    movaps .l728_12(%rip), %xmm5
    andps %xmm0, %xmm5
    cmpunordss %xmm4, %xmm4
    andps %xmm4, %xmm0
    andnps %xmm5, %xmm4
    orps %xmm4, %xmm0
    jp .l728_1
    andps .l728_12(%rip), %xmm1
    jmp .l728_1
.l728_9:
    movaps %xmm2, %xmm7
    subss %xmm2, %xmm7
.l728_8:
    ucomiss %xmm2, %xmm2
    jp .l728_16
    ucomiss %xmm7, %xmm7
    jnp .l728_16
    ucomiss %xmm6, %xmm6
    jnp .l728_17
    jmp .l728_3
.l728_16:
    movaps %xmm3, %xmm8
    subss %xmm3, %xmm8
    ucomiss %xmm8, %xmm8
    jnp .l728_3
    ucomiss %xmm3, %xmm6
    jp .l728_3
.l728_17:
    movaps %xmm1, %xmm6
    subss %xmm1, %xmm6
    ucomiss %xmm6, %xmm6
    jp .l728_3
    cmpunordss %xmm7, %xmm7
    movss .l728_10(%rip), %xmm4
    andps %xmm4, %xmm7
    movaps %xmm2, %xmm5
    cmpordss %xmm2, %xmm5
    andps %xmm7, %xmm5
    movaps .l728_11(%rip), %xmm6
    andps .l728_12(%rip), %xmm2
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
.l728_15:
    movaps %xmm2, %xmm5
.l728_3:
    insertps $16, %xmm5, %xmm4
    movaps %xmm4, %xmm0
    retq
    .section .rodata
    .balign 4
.l728_10:
    .long 0x3f800000
.l728_11:
    .long 0x7fffffff, 0x7fffffff, 0x7fffffff, 0x7fffffff
    .balign 16
.l728_12:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
.l728_13:
    .long 0x7f800000
.l728_14:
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
    xorps .l734_0(%rip), %xmm1
    retq
    .section .rodata
    .balign 16
.l734_0:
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
    flds .l743_0(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    jae .l743_1
    flds .l743_2(%rip)
    fucompi %st(1), %st
    fstp %st(0)
    fldz
    jb .l743_3
.l743_1:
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
.l743_3:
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
.l743_0:
    .long 0x3f000000
.l743_2:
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
.l750_0:
    fprem
    fnstsw %ax
    btl $10, %eax
    jb .l750_0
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
    jnp .l758_0
    fxch %st(1)
    fucompi %st(0), %st
    jnp .l758_1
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
    jne .l758_2
    fld %st(1)
    fsub %st(2), %st
    jmp .l758_3
.l758_1:
    fstp %st(5)
    fstp %st(3)
    fstp %st(1)
    fstp %st(0)
    jmp .l758_4
.l758_0:
    fstp %st(6)
    fstp %st(4)
    fstp %st(2)
    fstp %st(0)
    fstp %st(1)
.l758_4:
    fstp %st(1)
    jmp .l758_5
.l758_2:
    fxch %st(1)
    fucomi %st(0), %st
    fld %st(0)
    fsub %st(1), %st
    movb $1, %al
    jp .l758_6
    fucomi %st(0), %st
    fxch %st(1)
    fxch %st(2)
    fxch %st(1)
    jnp .l758_7
.l758_3:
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
.l758_8:
    fxch %st(2)
    fucomi %st(0), %st
    fld %st(0)
    fsub %st(1), %st
    jp .l758_9
    fucomi %st(0), %st
    jnp .l758_9
    fstp %st(2)
    fld %st(3)
    fsub %st(4), %st
    fldz
    jmp .l758_10
.l758_9:
    fxch %st(4)
    fucomi %st(0), %st
    fld %st(0)
    fsub %st(1), %st
    fxch %st(1)
    fxch %st(5)
    fxch %st(3)
    jp .l758_11
    fxch %st(1)
    fucomi %st(0), %st
    fxch %st(1)
    jnp .l758_11
.l758_10:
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
.l758_12:
    fld %st(1)
    fmul %st(3), %st
    fld %st(1)
    fmul %st(5), %st
    fsubrp %st, %st(1)
    flds .l758_13(%rip)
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
.l758_5:
    fldz
    fldz
    fldz
    fldz
    fldz
.l758_14:
    fstp %st(4)
    fstp %st(2)
    fstp %st(0)
    fstp %st(0)
    fstp %st(0)
    fldt -108(%rsp)
    fxch %st(1)
    addq $152, %rsp
    retq
.l758_11:
    fstp %st(1)
    fstp %st(2)
    testb %al, %al
    je .l758_15
    fldt 140(%rsp)
    fucomi %st(0), %st
    fsub %st, %st(0)
    fldt -120(%rsp)
    fxch %st(3)
    fxch %st(5)
    fxch %st(4)
    fxch %st(2)
    fxch %st(3)
    jp .l758_16
    fxch %st(1)
    fucompi %st(0), %st
    fldz
    fxch %st(1)
    jp .l758_17
.l758_16:
    fstp %st(1)
    fldt 128(%rsp)
    fucomi %st(0), %st
    fsub %st, %st(0)
    fxch %st(1)
    jp .l758_18
    fxch %st(1)
    fucompi %st(0), %st
    fldz
    fxch %st(1)
    jp .l758_17
.l758_18:
    fstp %st(1)
    fldt 116(%rsp)
    fucomi %st(0), %st
    fsub %st, %st(0)
    fxch %st(1)
    jp .l758_19
    fxch %st(1)
    fucompi %st(0), %st
    fldz
    fxch %st(1)
    jp .l758_17
.l758_19:
    fstp %st(1)
    fldt 104(%rsp)
    fucomi %st(0), %st
    fsub %st, %st(0)
    jp .l758_20
    fucompi %st(0), %st
    fldz
    fxch %st(1)
    jnp .l758_14
.l758_17:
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
    jmp .l758_12
.l758_7:
    fstp %st(0)
    fxch %st(1)
    jmp .l758_8
.l758_15:
    fstp %st(1)
    fldt -120(%rsp)
    fxch %st(2)
    fxch %st(3)
    jmp .l758_12
.l758_6:
    fstp %st(0)
    jmp .l758_8
.l758_20:
    fstp %st(4)
    fstp %st(2)
    fstp %st(0)
    fstp %st(1)
    fstp %st(0)
    jmp .l758_5
    .section .rodata
    .balign 4
.l758_13:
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
    je .l759_0
    fstp %st(0)
    fstp %st(0)
    fucompi %st(0), %st
    fld %st(1)
    fld %st(4)
    fldz
    fxch %st(2)
    fxch %st(1)
    jp .l759_0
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
.l759_0:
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
    je .l759_1
    fucompi %st(0), %st
    fldt -56(%rsp)
    jp .l759_2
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
    jmp .l759_3
.l759_2:
    fstp %st(2)
.l759_3:
    fxch %st(1)
    jmp .l759_4
.l759_1:
    fstp %st(0)
    fstp %st(1)
    fldt -56(%rsp)
.l759_4:
    fld %st(2)
    fmul %st(3), %st
    fld %st(2)
    fmul %st(3), %st
    faddp %st, %st(1)
    fldz
    fxch %st(1)
    fucomi %st(1), %st
    jne .l759_5
    jnp .l759_6
.l759_5:
    fldt -116(%rsp)
    fsub %st, %st(0)
    fucomi %st(0), %st
    fldt -128(%rsp)
    fsub %st, %st(0)
    jp .l759_7
    fucomi %st(0), %st
    jp .l759_7
    fstp %st(0)
    fstp %st(0)
.l759_6:
    fstp %st(2)
    fstp %st(0)
    fldt -116(%rsp)
    fldt -128(%rsp)
    fxch %st(2)
    fxch %st(4)
    fxch %st(1)
    fxch %st(3)
    fxch %st(2)
    jmp .l759_8
.l759_7:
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
    jp .l759_9
    fldt -128(%rsp)
    fstpt 48(%rsp)
    testb $-128, 57(%rsp)
    fldz
    fcmovne %st(1), %st
    fstp %st(1)
    fldt -80(%rsp)
    fxch %st(1)
.l759_8:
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
    jnp .l759_10
    fxch %st(2)
    fucomi %st(0), %st
    jnp .l759_11
    fldz
    fxch %st(3)
    fucompi %st(3), %st
    fstp %st(2)
    fldt -68(%rsp)
    jne .l759_12
    jp .l759_12
    fldt -128(%rsp)
    fucompi %st(0), %st
    jnp .l759_13
    fucomi %st(0), %st
    jnp .l759_13
.l759_12:
    fxch %st(1)
    fstpt -116(%rsp)
    fucomi %st(0), %st
    fld %st(0)
    fsub %st(1), %st
    fldt -44(%rsp)
    jp .l759_14
    fxch %st(1)
    fucomi %st(0), %st
    fxch %st(1)
    jnp .l759_14
    fld %st(0)
    fsub %st(1), %st
    fucomi %st(0), %st
    fldt -92(%rsp)
    fldt -128(%rsp)
    jnp .l759_15
    jmp .l759_16
.l759_11:
    fstp %st(2)
    jmp .l759_17
.l759_14:
    fldt -128(%rsp)
    fld %st(0)
    fsub %st(1), %st
    fstpt 124(%rsp)
    fld %st(1)
    fsub %st(2), %st
    fucomi %st(1), %st
    fldt -92(%rsp)
    jp .l759_18
    fxch %st(1)
    fstpt 112(%rsp)
    fldt 124(%rsp)
    fucompi %st(0), %st
    fldt 112(%rsp)
    fxch %st(2)
    jnp .l759_16
.l759_15:
    fstp %st(2)
    fstp %st(1)
    fld %st(0)
    fxch %st(1)
    fsub %st, %st(0)
    fucompi %st(0), %st
    jp .l759_19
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
    flds .l759_20(%rip)
    fmul %st, %st(2)
    jmp .l759_21
.l759_13:
    fstp %st(2)
    fstp %st(0)
    fldt -44(%rsp)
    fstpt 32(%rsp)
    testb $-128, 41(%rsp)
    flds .l759_22(%rip)
    flds .l759_20(%rip)
    fcmovne %st(1), %st
    fstp %st(1)
    fmul %st, %st(1)
    fldt -128(%rsp)
    jmp .l759_21
.l759_18:
    fxch %st(1)
    fxch %st(2)
.l759_16:
    fxch %st(3)
    fucomi %st(0), %st
    jp .l759_23
    fxch %st(2)
    fucomi %st(0), %st
    fxch %st(2)
    jnp .l759_23
    fstp %st(1)
    fxch %st(3)
    fucompi %st(0), %st
    fldt -116(%rsp)
    jp .l759_24
.l759_25:
    fxch %st(2)
    fsub %st, %st(0)
    fucompi %st(0), %st
    fxch %st(1)
    fxch %st(3)
    fxch %st(1)
    jp .l759_26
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
.l759_21:
    fmulp %st, %st(1)
    fldz
    fldz
    fldz
    fxch %st(3)
    fxch %st(4)
    fxch %st(3)
    jmp .l759_26
.l759_23:
    fstp %st(3)
    fld %st(0)
    fxch %st(1)
    fsub %st, %st(0)
    fucompi %st(0), %st
    jnp .l759_27
    fxch %st(3)
    fucompi %st(3), %st
    fstp %st(2)
    fldt -128(%rsp)
    fldt -116(%rsp)
    fxch %st(2)
    fxch %st(3)
    fxch %st(1)
    fxch %st(2)
    jnp .l759_25
.l759_24:
    fstp %st(2)
    fstp %st(2)
    fstp %st(2)
.l759_10:
    fstp %st(0)
.l759_17:
    fldz
    fldz
    fldz
.l759_26:
    fstp %st(2)
    fstp %st(0)
    fstp %st(0)
    addq $136, %rsp
    retq
.l759_27:
    fstp %st(3)
    fstp %st(1)
    fstp %st(2)
    fstp %st(1)
    fstp %st(0)
    fldt -116(%rsp)
    jmp .l759_17
.l759_9:
    fstp %st(0)
    fldt -80(%rsp)
    fldt -128(%rsp)
    jmp .l759_8
.l759_19:
    fld %st(1)
    fsub %st(2), %st
    fldt -128(%rsp)
    fxch %st(1)
    fxch %st(2)
    fxch %st(1)
    jmp .l759_16
    .section .rodata
.l759_20:
    .long 0x7f800000
    .balign 4
.l759_22:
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
    jae .l760_0
    fstp %st(2)
    fldz
    jmp .l760_1
.l760_0:
    movl %eax, %ecx
    fxch %st(2)
.l760_2:
    shrl %ecx
    fmul %st, %st(0)
    testb $2, %al
    fld %st(0)
    fcmove %st(2), %st
    fmulp %st, %st(3)
    cmpl $3, %eax
    movl %ecx, %eax
    ja .l760_2
.l760_1:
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
    jae .l761_0
    testq %r8, %r8
    je .l761_1
    movq %rdi, (%r8)
    movq %rax, 8(%r8)
.l761_1:
    xorl %r10d, %r10d
.l761_2:
    xorl %esi, %esi
.l761_3:
    movq %r10, %rax
    movq %rsi, %rdx
    popq %rbx
    popq %r14
    retq
.l761_0:
    movq %rdx, %r9
    testq %r11, %r11
    je .l761_4
    bsrq %r11, %rbx
    xorq $63, %rbx
    je .l761_5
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
    je .l761_3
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
    jmp .l761_3
.l761_4:
    testq %r9, %r9
    je .l761_6
    testq %rax, %rax
    je .l761_7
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
    je .l761_3
    movl %r11d, %ecx
    shrq %cl, %rdx
    movq %rdx, (%r8)
    movq $0, 8(%r8)
    jmp .l761_3
.l761_5:
    movl $1, %r10d
    testq %r8, %r8
    je .l761_2
    subq %r9, %rdi
    sbbq %r11, %rax
    movq %rdi, (%r8)
    movq %rax, 8(%r8)
    jmp .l761_2
.l761_7:
    xorl %esi, %esi
    movq %rdi, %rax
    xorl %edx, %edx
    divq %r9
    movq %rax, %r10
    testq %r8, %r8
    je .l761_3
    movq %rdx, (%r8)
    movq $0, 8(%r8)
    jmp .l761_2
.l761_6:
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
    je .l768_0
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
    punpckldq .l768_1(%rip), %xmm0
    subpd .l768_2(%rip), %xmm0
    haddpd %xmm0, %xmm0
    movl $64, %edi
    subl %ecx, %edi
    jmp scalbn
.l768_0:
    movq %rdi, %xmm0
    punpckldq .l768_1(%rip), %xmm0
    subpd .l768_2(%rip), %xmm0
    haddpd %xmm0, %xmm0
    retq
    .section .rodata
    .balign 16
.l768_1:
    .long 1127219200, 1160773632, 0, 0
.l768_2:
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
    xorps .l769_0(%rip), %xmm0
    popq %rax
    retq
    .section .rodata
    .balign 16
.l769_0:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

__floatuntisf:
    testq %rsi, %rsi
    je .l770_0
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
    js .l770_1
    cvtsi2ss %rax, %xmm0
    jmp .l770_2
.l770_0:
    testq %rdi, %rdi
    js .l770_3
    cvtsi2ss %rdi, %xmm0
    retq
.l770_1:
    shrq %rsi
    andl $1, %eax
    orq %rsi, %rax
    cvtsi2ss %rax, %xmm0
    addss %xmm0, %xmm0
.l770_2:
    movss %xmm0, 4(%rsp)
    movl $64, %edi
    subl %ecx, %edi
    movsd .l770_4(%rip), %xmm0
    callq scalbn
    cvtsd2ss %xmm0, %xmm0
    mulss 4(%rsp), %xmm0
    addq $8, %rsp
    retq
.l770_3:
    movq %rdi, %rax
    shrq %rax
    andl $1, %edi
    orq %rax, %rdi
    cvtsi2ss %rdi, %xmm0
    addss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 8
.l770_4:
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
    xorps .l771_0(%rip), %xmm0
    popq %rax
    retq
    .section .rodata
    .balign 16
.l771_0:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
    .balign 4

__fixunsdfti:
    ucomisd .l772_0(%rip), %xmm0
    jae .l772_1
    xorl %eax, %eax
    xorl %edx, %edx
    retq
.l772_1:
    movq $-1, %rax
    ucomisd .l772_2(%rip), %xmm0
    movq $-1, %rdx
    jae .l772_3
    movsd .l772_4(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l772_5(%rip), %xmm2
    cvttsd2si %xmm1, %rax
    subsd %xmm2, %xmm1
    cvttsd2si %xmm1, %rcx
    movq %rax, %rdx
    sarq $63, %rdx
    andq %rcx, %rdx
    orq %rax, %rdx
    movq %rdx, %xmm1
    punpckldq .l772_6(%rip), %xmm1
    subpd .l772_7(%rip), %xmm1
    haddpd %xmm1, %xmm1
    mulsd .l772_8(%rip), %xmm1
    addsd %xmm0, %xmm1
    cvttsd2si %xmm1, %rcx
    movq %rcx, %rsi
    sarq $63, %rsi
    subsd %xmm2, %xmm1
    cvttsd2si %xmm1, %rax
    andq %rsi, %rax
    orq %rcx, %rax
.l772_3:
    retq
    .section .rodata
    .balign 8
.l772_0:
    .quad 0x3ff0000000000000
.l772_2:
    .quad 0x47f0000000000000
.l772_4:
    .quad 0x3bf0000000000000
.l772_5:
    .quad 0x43e0000000000000
    .balign 16
.l772_6:
    .long 1127219200, 1160773632, 0, 0
.l772_7:
    .quad 0x4330000000000000, 0x4530000000000000
.l772_8:
    .quad 0xc3f0000000000000
    .balign 4

__fixdfti:
    movapd .l773_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    ucomisd .l773_1(%rip), %xmm1
    jae .l773_2
    ucomisd .l773_3(%rip), %xmm1
    jae .l773_4
    xorl %esi, %esi
    xorl %ecx, %ecx
    jmp .l773_5
.l773_2:
    xorpd %xmm1, %xmm1
    xorl %eax, %eax
    ucomisd %xmm1, %xmm0
    seta %al
    negq %rax
    movabsq $-9223372036854775808, %rdx
    sbbq $0, %rdx
    retq
.l773_4:
    movq $-1, %rsi
    ucomisd .l773_6(%rip), %xmm1
    movq $-1, %rcx
    jae .l773_5
    movsd .l773_7(%rip), %xmm2
    mulsd %xmm1, %xmm2
    movsd .l773_8(%rip), %xmm3
    cvttsd2si %xmm2, %rax
    subsd %xmm3, %xmm2
    cvttsd2si %xmm2, %rdx
    movq %rax, %rcx
    sarq $63, %rcx
    andq %rdx, %rcx
    orq %rax, %rcx
    movq %rcx, %xmm2
    punpckldq .l773_9(%rip), %xmm2
    subpd .l773_10(%rip), %xmm2
    haddpd %xmm2, %xmm2
    mulsd .l773_11(%rip), %xmm2
    addsd %xmm1, %xmm2
    cvttsd2si %xmm2, %rax
    movq %rax, %rdx
    sarq $63, %rdx
    subsd %xmm3, %xmm2
    cvttsd2si %xmm2, %rsi
    andq %rdx, %rsi
    orq %rax, %rsi
.l773_5:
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
.l773_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l773_1:
    .quad 0x47e0000000000000
.l773_3:
    .quad 0x3ff0000000000000
.l773_6:
    .quad 0x47f0000000000000
.l773_7:
    .quad 0x3bf0000000000000
.l773_8:
    .quad 0x43e0000000000000
.l773_9:
    .long 1127219200, 1160773632, 0, 0
.l773_10:
    .quad 0x4330000000000000, 0x4530000000000000
.l773_11:
    .quad 0xc3f0000000000000
    .balign 4

__fixunssfti:
    ucomiss .l774_0(%rip), %xmm0
    jae .l774_1
    xorl %eax, %eax
    xorl %edx, %edx
    retq
.l774_1:
    cvtss2sd %xmm0, %xmm0
    movq $-1, %rax
    ucomisd .l774_2(%rip), %xmm0
    movq $-1, %rdx
    jae .l774_3
    movsd .l774_4(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l774_5(%rip), %xmm2
    cvttsd2si %xmm1, %rax
    subsd %xmm2, %xmm1
    cvttsd2si %xmm1, %rcx
    movq %rax, %rdx
    sarq $63, %rdx
    andq %rcx, %rdx
    orq %rax, %rdx
    movq %rdx, %xmm1
    punpckldq .l774_6(%rip), %xmm1
    subpd .l774_7(%rip), %xmm1
    haddpd %xmm1, %xmm1
    mulsd .l774_8(%rip), %xmm1
    addsd %xmm0, %xmm1
    cvttsd2si %xmm1, %rcx
    movq %rcx, %rsi
    sarq $63, %rsi
    subsd %xmm2, %xmm1
    cvttsd2si %xmm1, %rax
    andq %rsi, %rax
    orq %rcx, %rax
.l774_3:
    retq
    .section .rodata
    .balign 4
.l774_0:
    .long 0x3f800000
    .balign 8
.l774_2:
    .quad 0x47f0000000000000
.l774_4:
    .quad 0x3bf0000000000000
.l774_5:
    .quad 0x43e0000000000000
    .balign 16
.l774_6:
    .long 1127219200, 1160773632, 0, 0
.l774_7:
    .quad 0x4330000000000000, 0x4530000000000000
.l774_8:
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
    jae .l776_0
    fstp %st(0)
    xorl %eax, %eax
    xorl %edx, %edx
    jmp .l776_1
.l776_0:
    movq $-1, %rax
    fldl .l776_2(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    movq $-1, %rdx
    jae .l776_3
    fld %st(0)
    fmuls .l776_4(%rip)
    flds .l776_5(%rip)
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
    fadds .l776_6(,%rax,4)
    fmuls .l776_7(%rip)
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
.l776_1:
    fldz
.l776_3:
    fstp %st(0)
    retq
    .section .rodata
    .balign 8
.l776_2:
    .quad 0x47f0000000000000
    .balign 4
.l776_4:
    .long 0x1f800000
.l776_5:
    .long 0x5f000000
.l776_6:
    .quad 6881500230622117888
.l776_7:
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
    flds .l777_0(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    jae .l777_1
    fld1
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    jae .l777_2
    fstp %st(0)
    xorl %esi, %esi
    xorl %ecx, %ecx
    jmp .l777_3
.l777_1:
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
.l777_2:
    movq $-1, %rsi
    fldl .l777_4(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    movq $-1, %rcx
    jae .l777_5
    fld %st(0)
    fmuls .l777_6(%rip)
    flds .l777_7(%rip)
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
    fadds .l777_8(,%rax,4)
    fmuls .l777_9(%rip)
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
.l777_3:
    fldz
.l777_5:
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
.l777_0:
    .long 0x7f000000
    .balign 8
.l777_4:
    .quad 0x47f0000000000000
.l777_6:
    .long 0x1f800000
.l777_7:
    .long 0x5f000000
.l777_8:
    .quad 6881500230622117888
.l777_9:
    .long 0xdf800000
    .balign 4

__floatuntixf:
    testq %rsi, %rsi
    je .l778_0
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
    ja .l778_1
    jne .l778_2
    movl %esi, %eax
    andl $1, %eax
    je .l778_2
.l778_1:
    movq %rsi, -16(%rsp)
    xorl %eax, %eax
    testq %rsi, %rsi
    sets %al
    fildll -16(%rsp)
    fadds .l778_3(,%rax,4)
    fld1
    faddp %st, %st(1)
    movl $64, %eax
    subl %ecx, %eax
    movl %eax, -32(%rsp)
    fildl -32(%rsp)
    fxch %st(1)
    fscale
    jmp .l778_4
.l778_0:
    movq %rdi, -24(%rsp)
    xorl %eax, %eax
    testq %rdi, %rdi
    sets %al
    fildll -24(%rsp)
    fadds .l778_3(,%rax,4)
    retq
.l778_2:
    movq %rsi, -8(%rsp)
    xorl %eax, %eax
    testq %rsi, %rsi
    sets %al
    fildll -8(%rsp)
    fadds .l778_3(,%rax,4)
    movl $64, %eax
    subl %ecx, %eax
    movl %eax, -28(%rsp)
    fildl -28(%rsp)
    fxch %st(1)
    fscale
.l778_4:
    fstp %st(1)
    retq
    .section .rodata
    .balign 8
.l778_3:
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
.l780_0:
    movl %edx, %ecx
    negb %cl
    movl %edi, %esi
    shrl %cl, %esi
    movl %edx, %ecx
    testl %esi, %esi
    je .l780_1
    xorl %ecx, %ecx
.l780_1:
    shll %cl, %edi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $2, %edx
    movl %ecx, %edx
    jae .l780_0
    retq

__clzdi2:
    movq %rdi, %rdx
    xorl %eax, %eax
    shrq $32, %rdx
    je .l781_0
    movl $16, %esi
.l781_1:
    movl %esi, %ecx
    negb %cl
    movl %edx, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l781_2
    xorl %ecx, %ecx
.l781_2:
    shll %cl, %edx
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $2, %esi
    movl %ecx, %esi
    jae .l781_1
    retq
.l781_0:
    movl $16, %edx
.l781_3:
    movl %edx, %ecx
    negb %cl
    movl %edi, %esi
    shrl %cl, %esi
    movl %edx, %ecx
    testl %esi, %esi
    je .l781_4
    xorl %ecx, %ecx
.l781_4:
    shll %cl, %edi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l781_3
    addl $32, %eax
    retq

__ctzsi2:
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l782_0:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l782_1
    xorl %ecx, %ecx
.l782_1:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l782_0
    movl $31, %eax
    subl %edx, %eax
    retq

__ctzdi2:
    testl %edi, %edi
    je .l783_0
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l783_1:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l783_2
    xorl %ecx, %ecx
.l783_2:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l783_1
    movl $31, %eax
    jmp .l783_3
.l783_0:
    shrq $32, %rdi
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l783_4:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l783_5
    xorl %ecx, %ecx
.l783_5:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l783_4
    movl $63, %eax
.l783_3:
    subl %edx, %eax
    retq

__ffsdi2:
    testq %rdi, %rdi
    je .l784_0
    pushq %rax
    callq __ctzdi2
    incl %eax
    addq $8, %rsp
    retq
.l784_0:
    xorl %eax, %eax
    retq

__ffssi2:
    testl %edi, %edi
    je .l785_0
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l785_1:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l785_2
    xorl %ecx, %ecx
.l785_2:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l785_1
    movl $32, %eax
    subl %edx, %eax
    retq
.l785_0:
    xorl %eax, %eax
    retq

ffs:
    testl %edi, %edi
    je .l786_0
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l786_1:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l786_2
    xorl %ecx, %ecx
.l786_2:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l786_1
    movl $32, %eax
    subl %edx, %eax
    retq
.l786_0:
    xorl %eax, %eax
    retq

ffsll:
    testq %rdi, %rdi
    je .l787_0
    pushq %rax
    callq __ctzdi2
    incl %eax
    addq $8, %rsp
    retq
.l787_0:
    xorl %eax, %eax
    retq

ffsl:
    testq %rdi, %rdi
    je .l788_0
    pushq %rax
    callq __ctzdi2
    incl %eax
    addq $8, %rsp
    retq
.l788_0:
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
    je .l795_0
    cmpl $31, %ecx
    jne .l795_1
    movl %edi, %ecx
    shll $13, %ecx
    xorl %edx, %edx
    testl %edi, %edi
    setne %dl
    shll $22, %edx
    orl %ecx, %edx
    addl %edx, %eax
    addl $2139095040, %eax
    jmp .l795_2
.l795_0:
    cvtsi2ss %edi, %xmm0
    mulss .l795_3(%rip), %xmm0
    testl %eax, %eax
    je .l795_4
    xorps .l795_5(%rip), %xmm0
    retq
.l795_1:
    shll $23, %ecx
    shll $13, %edi
    orl %ecx, %edi
    addl %edi, %eax
    addl $939524096, %eax
.l795_2:
    movd %eax, %xmm0
.l795_4:
    retq
    .section .rodata
    .balign 4
.l795_3:
    .long 0x33800000
    .balign 16
.l795_5:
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
    jne .l796_0
    movl %esi, %ecx
    shll %cl, %eax
    testq %rdi, %rdi
    je .l796_1
    movb $52, %cl
    subb %sil, %cl
    decb %sil
    shrq %cl, %rdi
    btsl %esi, %edi
    jmp .l796_2
.l796_0:
    movl %eax, %r9d
    sarl %r9d
    addl %r9d, %r8d
    addl $-1023, %r8d
    cmpl %eax, %r8d
    jge .l796_3
    addq %rcx, %rdi
    incq %rdi
    testl %r8d, %r8d
    jle .l796_4
    movl $52, %eax
    subl %esi, %eax
    jmp .l796_5
.l796_3:
    movl %esi, %ecx
    shll %cl, %eax
    orl %eax, %edx
    movl %edx, %eax
    retq
.l796_1:
    xorl %edi, %edi
.l796_2:
    orl %edx, %edi
    orl %edi, %eax
    retq
.l796_4:
    addl %esi, %r8d
    movl $53, %ecx
    subl %r8d, %ecx
    cmpl $54, %ecx
    movl $54, %eax
    cmovll %ecx, %eax
    xorl %r8d, %r8d
.l796_5:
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
    ja .l796_6
    sete %al
    movl %edi, %ecx
    andb %al, %cl
    movzbl %cl, %eax
.l796_6:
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
    jp .l804_0
    movsd %xmm0, 8(%rsp)
    fldl 8(%rsp)
    fucomi %st(1), %st
    jne .l804_1
    jnp .l804_2
.l804_1:
    movl %edi, %eax
    andl $1, %eax
    jne .l804_2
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
    jmp .l804_3
.l804_2:
    fstp %st(1)
.l804_0:
    fstp %st(0)
.l804_3:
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
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movq %rdi, %rbx
    movq %rcx, %rax
    orq %rdx, %rax
    je .l816_0
    movq %rcx, %r15
    movq %rdx, %r14
    movl %esi, %r12d
    callq __lasm_rounding
    movl %eax, %ebp
    testl %eax, %eax
    je .l816_1
    cmpl $3, %ebp
    jne .l816_2
    movl $-1, %ebp
    jmp .l816_1
.l816_2:
    testq %rbx, %rbx
    setne %al
    cmpl $1, %ebp
    sete %cl
    xorb %al, %cl
    movzbl %cl, %ebp
    negl %ebp
    orl $1, %ebp
.l816_1:
    testl %r12d, %r12d
    jne .l816_3
    cmpq $-1, %r14
    jne .l816_3
    cmpq $-32768, %r15
    jb .l816_3
    movl %r15d, %eax
    andl $32767, %eax
    testl %ebp, %ebp
    je .l816_4
    setg %cl
    testq %rax, %rax
    setne %al
    andb %cl, %al
    jmp .l816_5
.l816_3:
    cmpl $32767, %r12d
    jge .l816_6
    movl $16, %edi
    testl %r12d, %r12d
    jg .l816_7
    movl $1, %eax
    subl %r12d, %eax
    movl $128, %ecx
    cmpl %ecx, %eax
    cmovgel %ecx, %eax
    cmpl $127, %eax
    jbe .l816_8
    movl $1, %r15d
    xorl %r12d, %r12d
    movl $24, %edi
    xorl %r14d, %r14d
    jmp .l816_7
.l816_4:
    cmpl $16384, %eax
    setae %al
.l816_5:
    xorb $1, %al
    movzbl %al, %eax
    leal 16(,%rax,8), %edi
    movl $1, %eax
.l816_9:
    movq %r14, %rdx
    movl %eax, %ecx
    shrq %cl, %rdx
    movq %r15, %rsi
    shrdq %cl, %r14, %rsi
    negb %al
    movl %eax, %ecx
    shlq %cl, %r15
    xorl %eax, %eax
    testq %r15, %r15
    setne %al
    orq %rsi, %rax
    xorl %r12d, %r12d
    movq %rdx, %r14
.l816_10:
    movq %rax, %r15
.l816_7:
    movq %r14, %rax
    shldq $49, %r15, %r14
    shrq $15, %rax
    andl $32767, %r15d
    movq %r12, %rcx
    shlq $48, %rcx
    movabsq $-281474976710656, %rdx
    addq %rcx, %rdx
    xorl %r13d, %r13d
    testl %r12d, %r12d
    cmovneq %rdx, %r13
    addq %rax, %r13
    testl %ebp, %ebp
    je .l816_11
    jle .l816_12
    testq %r15, %r15
    jne .l816_13
    jmp .l816_12
.l816_11:
    cmpl $16384, %r15d
    ja .l816_13
    cmpl $16384, %r15d
    jne .l816_12
    movl %r14d, %eax
    andl $1, %eax
    je .l816_12
.l816_13:
    addq $1, %r14
    adcq $0, %r13
    movabsq $9223090561878065152, %rax
    cmpq %rax, %r13
    jne .l816_14
.l816_6:
    movabsq $9223090561878065152, %r14
    movl $20, %edi
    callq __lasm_flag
    testl %ebp, %ebp
    js .l816_15
    orq %r14, %rbx
.l816_0:
    xorl %r14d, %r14d
.l816_16:
    movq %rbx, %r13
    jmp .l816_17
.l816_12:
    testq %r15, %r15
    je .l816_18
.l816_14:
    callq __lasm_flag
.l816_18:
    orq %rbx, %r13
.l816_17:
    movq %r14, (%rsp)
    movq %r13, 8(%rsp)
    movaps (%rsp), %xmm0
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l816_15:
    decq %r14
    orq %r14, %rbx
    movq $-1, %r14
    jmp .l816_16
.l816_8:
    movl $24, %edi
    cmpl $-63, %r12d
    jg .l816_9
    movl %eax, %ecx
    negb %cl
    movq %r14, %rdx
    shlq %cl, %rdx
    xorl %ecx, %ecx
    cmpl $-63, %r12d
    cmoveq %rcx, %rdx
    movl %eax, %ecx
    shrq %cl, %r14
    xorl %eax, %eax
    orq %r15, %rdx
    setne %al
    orq %r14, %rax
    xorl %r12d, %r12d
    xorl %r14d, %r14d
    jmp .l816_10

__lasm_quad_sum:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $168, %rsp
    movq %rcx, %r11
    movq %rdx, %rbx
    movq %rdi, %r15
    movabsq $9223090561878065152, %rbp
    movq %rdi, %rcx
    andq %rbp, %rcx
    movq %rdx, %rax
    andq %rbp, %rax
    cmpq %rbp, %rcx
    je .l817_0
    cmpq %rbp, %rax
    je .l817_0
    leaq (%r15,%r15), %rdi
    orq %rsi, %rdi
    jne .l817_1
    leaq (%rbx,%rbx), %rax
    orq %r11, %rax
    je .l817_2
.l817_1:
    movabsq $-9223372036854775808, %rbp
    movabsq $281474976710655, %rdx
    movq %r15, %r9
    shrq $48, %r9
    movq %r15, %r8
    andl $32767, %r9d
    je .l817_3
    shldq $15, %rsi, %r8
    orq %rbp, %r8
    movq %rsi, %r13
    movq %rsi, %r10
    shlq $15, %r10
    jmp .l817_4
.l817_0:
    movabsq $-9223372036854775808, %r13
    movabsq $140737488355328, %r8
    decq %r13
    movq %r15, %rdx
    andq %r13, %rdx
    cmpq %rbp, %rdx
    seta %dl
    sete %dil
    testq %rsi, %rsi
    setne %r12b
    andb %dil, %r12b
    movq %rbx, %r14
    andq %r13, %r14
    orb %dl, %r12b
    je .l817_5
    testq %r8, %r15
    jne .l817_6
    movq %rsi, 16(%rsp)
    movq %r15, 24(%rsp)
    movq %r11, %r15
    movl $0, 12(%rsp)
    jmp .l817_7
.l817_5:
    cmpq %rbp, %r14
    sete %dl
    testq %r11, %r11
    setne %dil
    cmpq %rbp, %r14
    ja .l817_6
    andb %dil, %dl
    jne .l817_6
    cmpq %rbp, %rcx
    jne .l817_8
    cmpq %rbx, %r15
    je .l817_9
    cmpq %rbp, %rax
    jne .l817_9
    movl $1, %edi
    callq __lasm_flag
    movaps .l817_10(%rip), %xmm0
    jmp .l817_11
.l817_6:
    cmpq %rbp, %r14
    seta %al
    sete %cl
    testq %r11, %r11
    setne %dl
    andb %cl, %dl
    orb %al, %dl
    cmpb $1, %dl
    jne .l817_12
    movq %rbx, %rax
    andq %r8, %rax
    jne .l817_12
    movb $1, %al
    movl %eax, 12(%rsp)
    movq %rsi, 16(%rsp)
    movq %r15, 24(%rsp)
    movq %r11, %r15
.l817_7:
    movl $1, %edi
    callq __lasm_flag
    cmpq %rbp, %r14
    sete %al
    movq %r15, %r11
    testq %r15, %r15
    setne %cl
    cmpq %rbp, %r14
    movq 24(%rsp), %r15
    movq 16(%rsp), %rsi
    movabsq $140737488355328, %r8
    ja .l817_13
    andb %cl, %al
    jne .l817_13
    cmpb $0, 12(%rsp)
    jne .l817_14
    movl $1, %edi
    movq %rsi, %rbx
    movq %r8, %r14
    callq __lasm_flag
    movq %r14, %r8
    movq %rbx, %rsi
    jmp .l817_14
.l817_3:
    andq %rdx, %r8
    movq %r8, %rax
    orq %rsi, %rax
    je .l817_15
    movq %r11, %r14
    testq %r8, %r8
    je .l817_16
    movq %rsi, %r13
    xorl %eax, %eax
    movl $32, %r10d
    movq %r8, %r9
.l817_17:
    movl %r10d, %ecx
    negb %cl
    movq %r9, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l817_18
    xorl %ecx, %ecx
.l817_18:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l817_17
    xorl %ecx, %ecx
    testq %r9, %r9
    sete %cl
    addl %ecx, %eax
    jne .l817_19
    xorl %eax, %eax
    movq %r13, %r10
    movq %r14, %r11
    jmp .l817_20
.l817_12:
    cmpq %rbp, %r14
    sete %al
    testq %r11, %r11
    setne %cl
    cmpq %rbp, %r14
    ja .l817_13
    andb %cl, %al
    jne .l817_13
.l817_14:
    orq %r8, %r15
    movq %rsi, 64(%rsp)
    movq %r15, 72(%rsp)
    movaps 64(%rsp), %xmm0
    jmp .l817_11
.l817_13:
    testb %r12b, %r12b
    je .l817_21
    movabsq $281474976710655, %rax
    movq %r15, %rcx
    andq %rax, %rcx
    andq %rbx, %rax
    xorl %edx, %edx
    cmpq %r11, %rsi
    setae %dl
    xorl %edi, %edi
    cmpq %rax, %rcx
    setae %dil
    cmovnel %edi, %edx
    testb %dl, %dl
    cmovneq %rsi, %r11
    cmovneq %r15, %rbx
    andq %rbx, %r13
    cmpq %rbp, %r13
    seta %al
    sete %cl
    testq %r11, %r11
    setne %dl
    testq %r8, %rbx
    jne .l817_22
    andb %dl, %cl
    orb %cl, %al
    je .l817_22
    movl $1, %edi
    movq %r11, %r14
    movq %r8, %r15
    callq __lasm_flag
    movq %r15, %r8
    movq %r14, %r11
.l817_22:
    orq %r8, %rbx
    movq %r11, 32(%rsp)
    movq %rbx, 40(%rsp)
    movaps 32(%rsp), %xmm0
    jmp .l817_11
.l817_21:
    testq %r8, %rbx
    jne .l817_23
    movl $1, %edi
    movq %r11, %r14
    movq %r8, %r15
    callq __lasm_flag
    movq %r15, %r8
    movq %r14, %r11
.l817_23:
    orq %r8, %rbx
    movq %r11, 48(%rsp)
    movq %rbx, 56(%rsp)
    movaps 48(%rsp), %xmm0
    jmp .l817_11
.l817_2:
    cmpq %rbx, %r15
    je .l817_24
    callq __lasm_rounding
    xorl %r15d, %r15d
    cmpl $1, %eax
    sete %r15b
    shlq $63, %r15
.l817_24:
    movq %r15, 120(%rsp)
    movq $0, 112(%rsp)
    movaps 112(%rsp), %xmm0
    jmp .l817_11
.l817_8:
    movq %rbx, 104(%rsp)
    movq %r11, 96(%rsp)
    movaps 96(%rsp), %xmm0
    jmp .l817_11
.l817_15:
    xorl %r9d, %r9d
    movq %rsi, %r13
    movq %rsi, %r10
    jmp .l817_4
.l817_16:
    xorl %eax, %eax
    movl $32, %r9d
    movq %rsi, %r13
    movq %rsi, %r10
.l817_25:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l817_26
    xorl %ecx, %ecx
.l817_26:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $1, %r9d
    movl %ecx, %r9d
    ja .l817_25
    cmpq $1, %r10
    adcl $64, %eax
.l817_19:
    cmpl $64, %eax
    movq %r14, %r11
    movq %r13, %r10
    jl .l817_27
    movq %r10, %r13
    movq %r10, %r8
    movl %eax, %ecx
    shlq %cl, %r8
    xorl %r10d, %r10d
    jmp .l817_20
.l817_27:
    movl %eax, %ecx
    shldq %cl, %r10, %r8
    movq %r10, %r13
    shlq %cl, %r10
.l817_20:
    movl $16, %r9d
    subl %eax, %r9d
.l817_4:
    movq %rbx, %rcx
    shrq $48, %rcx
    andl $32767, %ecx
    je .l817_28
    movq %rbx, %rdx
    shldq $15, %r11, %rdx
    orq %rbp, %rdx
    movq %r11, %r12
    shlq $15, %r12
    jmp .l817_29
.l817_28:
    andq %rbx, %rdx
    movq %rdx, %rax
    orq %r11, %rax
    je .l817_30
    movq %r11, %rsi
    testq %rdx, %rdx
    je .l817_31
    movq %rbp, %r12
    xorl %eax, %eax
    movl $32, %ebp
    movq %rdx, %r11
.l817_32:
    movl %ebp, %ecx
    negb %cl
    movq %r11, %r14
    shrq %cl, %r14
    movl %ebp, %ecx
    testq %r14, %r14
    je .l817_33
    xorl %ecx, %ecx
.l817_33:
    shlq %cl, %r11
    addl %ecx, %eax
    movl %ebp, %ecx
    shrl %ecx
    cmpl $2, %ebp
    movl %ecx, %ebp
    jae .l817_32
    xorl %ecx, %ecx
    testq %r11, %r11
    sete %cl
    addl %ecx, %eax
    movq %r12, %rbp
    jne .l817_34
    xorl %eax, %eax
    movq %rsi, %r11
    movq %rsi, %r12
    jmp .l817_35
.l817_30:
    xorl %ecx, %ecx
    movq %r11, %r12
    jmp .l817_29
.l817_31:
    xorl %eax, %eax
    movl $32, %r11d
    movq %rsi, %r14
.l817_36:
    movl %r11d, %ecx
    negb %cl
    movq %r14, %r12
    shrq %cl, %r12
    movl %r11d, %ecx
    testq %r12, %r12
    je .l817_37
    xorl %ecx, %ecx
.l817_37:
    shlq %cl, %r14
    addl %ecx, %eax
    movl %r11d, %ecx
    shrl %ecx
    cmpl $1, %r11d
    movl %ecx, %r11d
    ja .l817_36
    cmpq $1, %r14
    adcl $64, %eax
.l817_34:
    cmpl $64, %eax
    movq %rsi, %r11
    jl .l817_38
    movq %r11, %rdx
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %r12d, %r12d
    jmp .l817_35
.l817_38:
    movl %eax, %ecx
    shldq %cl, %r11, %rdx
    movq %r11, %r12
    shlq %cl, %r12
.l817_35:
    movl $16, %ecx
    subl %eax, %ecx
.l817_29:
    testq %rdi, %rdi
    je .l817_39
    leaq (%rbx,%rbx), %rax
    orq %r11, %rax
    je .l817_40
    andq %rbp, %r15
    andq %rbp, %rbx
    cmpl %ecx, %r9d
    jge .l817_41
.l817_42:
    movq %rbx, %rdi
    movl %ecx, %esi
    movq %rdx, %r11
    movq %r12, %rax
    jmp .l817_43
.l817_39:
    movq %rbx, 136(%rsp)
    movq %r11, 128(%rsp)
    movaps 128(%rsp), %xmm0
    jmp .l817_11
.l817_40:
    movq %r15, 152(%rsp)
    movq %r13, 144(%rsp)
    movaps 144(%rsp), %xmm0
    jmp .l817_11
.l817_41:
    jne .l817_44
    xorl %eax, %eax
    cmpq %r12, %r10
    setae %al
    xorl %esi, %esi
    cmpq %rdx, %r8
    setae %sil
    cmovel %eax, %esi
    testb %sil, %sil
    je .l817_42
    movq %r15, %rdi
    movl %r9d, %esi
    movq %r8, %r11
    movq %r10, %rax
    movq %r12, %r10
    movq %rdx, %r8
    jmp .l817_45
.l817_44:
    movq %r15, %rdi
    movl %r9d, %esi
    movq %r8, %r11
    movq %r10, %rax
    movq %r12, %r10
    movq %rdx, %r8
    movl %ecx, %r9d
.l817_45:
    movq %rbx, %r15
.l817_43:
    movq %r11, %r14
    shldq $62, %rax, %r14
    xorl %ebx, %ebx
    testb $3, %al
    setne %bl
    movq %r8, %rdx
    shrq $2, %rdx
    shldq $62, %r10, %r8
    xorl %eax, %eax
    testb $3, %r10b
    setne %al
    orq %r8, %rax
    movl %esi, %r8d
    subl %r9d, %r8d
    movl $128, %ecx
    cmpl %ecx, %r8d
    cmovgel %ecx, %r8d
    movl %esi, %r10d
    subl %r9d, %r10d
    je .l817_46
    cmpl $128, %r10d
    jl .l817_47
    xorl %ecx, %ecx
    orq %rdx, %rax
    setne %cl
    jmp .l817_48
.l817_47:
    cmpl $64, %r10d
    jl .l817_49
    movl %r8d, %ecx
    negb %cl
    movq %rdx, %r9
    shlq %cl, %r9
    xorl %ecx, %ecx
    cmpl $64, %r10d
    cmoveq %rcx, %r9
    movl %r8d, %ecx
    shrq %cl, %rdx
    xorl %ecx, %ecx
    orq %rax, %r9
    setne %cl
    orq %rdx, %rcx
.l817_48:
    xorl %edx, %edx
    jmp .l817_50
.l817_9:
    movq %r15, 88(%rsp)
    movq %rsi, 80(%rsp)
    movaps 80(%rsp), %xmm0
    jmp .l817_11
.l817_49:
    movq %rdx, %r9
    movl %r8d, %ecx
    shrq %cl, %r9
    movq %rax, %r10
    shrdq %cl, %rdx, %r10
    negb %r8b
    movl %r8d, %ecx
    shlq %cl, %rax
    xorl %ecx, %ecx
    testq %rax, %rax
    setne %cl
    orq %r10, %rcx
    movq %r9, %rdx
.l817_50:
    movq %rcx, %rax
.l817_46:
    shrq $2, %r11
    orq %rbx, %r14
    cmpq %r15, %rdi
    jne .l817_51
    addq %r14, %rax
    adcq %r11, %rdx
    jmp .l817_52
.l817_51:
    subq %rax, %r14
    sbbq %rdx, %r11
    movq %r11, %rdx
    movq %r14, %rax
.l817_52:
    movq %rax, %rcx
    orq %rdx, %rcx
    je .l817_53
    addl $2, %esi
    xorl %r8d, %r8d
    movl $32, %r9d
    testq %rdx, %rdx
    je .l817_54
    movq %rdx, %r10
.l817_55:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l817_56
    xorl %ecx, %ecx
.l817_56:
    shlq %cl, %r10
    addl %ecx, %r8d
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l817_55
    cmpq $1, %r10
    adcl $0, %r8d
    subl %r8d, %esi
    testl %r8d, %r8d
    jne .l817_57
    jmp .l817_58
.l817_53:
    callq __lasm_rounding
    cmpl $1, %eax
    je .l817_59
    xorps %xmm0, %xmm0
    jmp .l817_11
.l817_54:
    movq %rax, %r10
.l817_60:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l817_61
    xorl %ecx, %ecx
.l817_61:
    shlq %cl, %r10
    addl %ecx, %r8d
    movl %r9d, %ecx
    shrl %ecx
    cmpl $1, %r9d
    movl %ecx, %r9d
    ja .l817_60
    cmpq $1, %r10
    adcl $64, %r8d
    subl %r8d, %esi
.l817_57:
    cmpl $64, %r8d
    jl .l817_62
    movl %r8d, %ecx
    shlq %cl, %rax
    movq %rax, %rdx
    xorl %eax, %eax
    jmp .l817_58
.l817_62:
    movl %r8d, %ecx
    shldq %cl, %rax, %rdx
    shlq %cl, %rax
.l817_58:
    movq %rax, %rcx
    addq $168, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    jmp __lasm_quad_pack
.l817_59:
    movaps .l817_63(%rip), %xmm0
.l817_11:
    addq $168, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
.l817_10:
    .quad 0x0000000000000000, 0xffff800000000000
    .balign 16
.l817_63:
    .quad 0x0000000000000000, 0x8000000000000000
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
    subq $184, %rsp
    movabsq $9223372036854775807, %r13
    movabsq $9223090561878065152, %rbp
    movaps %xmm0, 160(%rsp)
    movq 160(%rsp), %r11
    movq 168(%rsp), %r12
    movaps %xmm1, 144(%rsp)
    movq 144(%rsp), %r10
    movq 152(%rsp), %rdi
    movq %rdi, %rax
    movq %rdi, (%rsp)
    xorq %r12, %rdi
    leaq 1(%r13), %rdx
    andq %rdx, %rdi
    movq %r12, %rax
    notq %rax
    testq %rbp, %rax
    je .l820_0
    movq (%rsp), %rax
    andq %rbp, %rax
    cmpq %rbp, %rax
    je .l820_0
    leaq (%r12,%r12), %rax
    orq %r11, %rax
    je .l820_1
    movq (%rsp), %rax
    addq %rax, %rax
    orq %r10, %rax
    je .l820_1
    movabsq $281474976710655, %r8
    movq %r12, %rcx
    shrq $48, %rcx
    andl $32767, %ecx
    je .l820_2
    shldq $15, %r11, %r12
    orq %rdx, %r12
    shlq $15, %r11
    jmp .l820_3
.l820_0:
    movabsq $140737488355328, %r15
    movq %r12, %rax
    andq %r13, %rax
    cmpq %rbp, %rax
    seta %al
    sete %cl
    testq %r11, %r11
    setne %r14b
    andb %cl, %r14b
    orb %al, %r14b
    je .l820_4
    movq (%rsp), %rbx
    andq %r13, %rbx
    testq %r15, %r12
    jne .l820_5
    movq %r10, %r15
    movq %r11, 8(%rsp)
    movl $0, 24(%rsp)
    jmp .l820_6
.l820_1:
    movq %rdi, 120(%rsp)
    movq $0, 112(%rsp)
    movaps 112(%rsp), %xmm0
    jmp .l820_7
.l820_4:
    movq (%rsp), %rbx
    andq %r13, %rbx
    cmpq %rbp, %rbx
    sete %al
    testq %r10, %r10
    setne %cl
    cmpq %rbp, %rbx
    ja .l820_5
    andb %al, %cl
    jne .l820_5
    addq %r12, %r12
    orq %r11, %r12
    je .l820_8
    movq (%rsp), %rax
    addq %rax, %rax
    orq %r10, %rax
    je .l820_8
    orq %rbp, %rdi
    movq %rdi, 104(%rsp)
    movq $0, 96(%rsp)
    movaps 96(%rsp), %xmm0
    jmp .l820_7
.l820_5:
    cmpq %rbp, %rbx
    seta %al
    sete %cl
    testq %r10, %r10
    setne %dl
    testq %r15, (%rsp)
    jne .l820_9
    andb %cl, %dl
    orb %dl, %al
    je .l820_9
    movb $1, %al
    movl %eax, 24(%rsp)
    movq %r10, %r15
    movq %r11, 8(%rsp)
.l820_6:
    movl $1, %edi
    callq __lasm_flag
    cmpq %rbp, %rbx
    sete %al
    movq %r15, %r10
    testq %r15, %r15
    setne %cl
    cmpq %rbp, %rbx
    movq 8(%rsp), %r11
    movabsq $140737488355328, %r15
    ja .l820_10
    andb %al, %cl
    jne .l820_10
    cmpb $0, 24(%rsp)
    jne .l820_11
    movl $1, %edi
    movq %r11, %rbx
    callq __lasm_flag
    movq %rbx, %r11
    jmp .l820_11
.l820_9:
    cmpq %rbp, %rbx
    sete %al
    testq %r10, %r10
    setne %cl
    cmpq %rbp, %rbx
    ja .l820_10
    andb %al, %cl
    jne .l820_10
.l820_11:
    orq %r15, %r12
    movq %r11, 80(%rsp)
    movq %r12, 88(%rsp)
    movaps 80(%rsp), %xmm0
    jmp .l820_7
.l820_10:
    testb %r14b, %r14b
    je .l820_12
    movabsq $281474976710655, %rax
    movq %r12, %rcx
    andq %rax, %rcx
    movq (%rsp), %rdi
    andq %rdi, %rax
    xorl %edx, %edx
    cmpq %r10, %r11
    setae %dl
    xorl %esi, %esi
    cmpq %rax, %rcx
    setae %sil
    cmovnel %esi, %edx
    testb %dl, %dl
    cmovneq %r11, %r10
    cmovneq %r12, %rdi
    andq %rdi, %r13
    cmpq %rbp, %r13
    seta %al
    sete %cl
    testq %r10, %r10
    setne %dl
    movq %rdi, %rbx
    testq %r15, %rdi
    jne .l820_13
    andb %cl, %dl
    orb %dl, %al
    je .l820_13
    movl $1, %edi
    movq %r10, %r14
    callq __lasm_flag
    movq %r14, %r10
.l820_13:
    orq %r15, %rbx
    movq %r10, 48(%rsp)
    movq %rbx, 56(%rsp)
    movaps 48(%rsp), %xmm0
    jmp .l820_7
.l820_12:
    testq %r15, (%rsp)
    jne .l820_14
    movl $1, %edi
    movq %r10, %rbx
    callq __lasm_flag
    movq %rbx, %r10
.l820_14:
    movq (%rsp), %rax
    orq %r15, %rax
    movq %r10, 64(%rsp)
    movq %rax, 72(%rsp)
    movaps 64(%rsp), %xmm0
    jmp .l820_7
.l820_8:
    movl $1, %edi
    callq __lasm_flag
    movaps .l820_15(%rip), %xmm0
    jmp .l820_7
.l820_2:
    andq %r8, %r12
    movq %r12, %rax
    orq %r11, %rax
    je .l820_16
    movq %r10, %rbx
    xorl %eax, %eax
    testq %r12, %r12
    je .l820_17
    movl $32, %r9d
    movq %r12, %rsi
.l820_18:
    movl %r9d, %ecx
    negb %cl
    movq %rsi, %r10
    shrq %cl, %r10
    movl %r9d, %ecx
    testq %r10, %r10
    je .l820_19
    xorl %ecx, %ecx
.l820_19:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l820_18
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %eax
    jne .l820_20
    xorl %eax, %eax
    movq %rbx, %r10
    jmp .l820_21
.l820_16:
    xorl %ecx, %ecx
    jmp .l820_3
.l820_17:
    movl $32, %esi
    movq %r11, %r9
.l820_22:
    movl %esi, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %esi, %ecx
    testq %r10, %r10
    je .l820_23
    xorl %ecx, %ecx
.l820_23:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l820_22
    cmpq $1, %r9
    adcl $64, %eax
.l820_20:
    cmpl $64, %eax
    movq %rbx, %r10
    movl %eax, %ecx
    jl .l820_24
    shlq %cl, %r11
    movq %r11, %r12
    xorl %r11d, %r11d
    jmp .l820_21
.l820_24:
    shldq %cl, %r11, %r12
    shlq %cl, %r11
.l820_21:
    movl $16, %ecx
    subl %eax, %ecx
.l820_3:
    movq (%rsp), %rax
    shrq $48, %rax
    andl $32767, %eax
    movq %rdi, 8(%rsp)
    movq %rcx, 32(%rsp)
    je .l820_25
    movq %rax, 16(%rsp)
    movq (%rsp), %r9
    shldq $15, %r10, %r9
    orq %rdx, %r9
    shlq $15, %r10
.l820_26:
    movq %r10, %r8
    jmp .l820_27
.l820_25:
    movq (%rsp), %rax
    andq %r8, %rax
    movq %rax, %r9
    orq %r10, %rax
    je .l820_28
    xorl %eax, %eax
    testq %r9, %r9
    je .l820_29
    movl $32, %esi
    movq %r9, %rdx
.l820_30:
    movl %esi, %ecx
    negb %cl
    movq %rdx, %r8
    shrq %cl, %r8
    movl %esi, %ecx
    testq %r8, %r8
    je .l820_31
    xorl %ecx, %ecx
.l820_31:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $2, %esi
    movl %ecx, %esi
    jae .l820_30
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l820_32
    movq %r10, %r8
    xorl %eax, %eax
    jmp .l820_33
.l820_28:
    xorl %eax, %eax
    movq %rax, 16(%rsp)
    jmp .l820_26
.l820_29:
    movl $32, %edx
    movq %r10, %rsi
.l820_34:
    movl %edx, %ecx
    negb %cl
    movq %rsi, %r8
    shrq %cl, %r8
    movl %edx, %ecx
    testq %r8, %r8
    je .l820_35
    xorl %ecx, %ecx
.l820_35:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l820_34
    cmpq $1, %rsi
    adcl $64, %eax
.l820_32:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l820_36
    shlq %cl, %r10
    movq %r10, %r9
    xorl %r8d, %r8d
    jmp .l820_33
.l820_36:
    shldq %cl, %r10, %r9
    shlq %cl, %r10
    movq %r10, %r8
.l820_33:
    movl $16, %ecx
    subl %eax, %ecx
    movq %rcx, 16(%rsp)
.l820_27:
    movl %r12d, %r13d
    shrq $32, %r12
    movq %r9, %rdi
    movl %edi, %r10d
    shrq $32, %rdi
    movq %r10, %rax
    imulq %r13, %rax
    movq %r10, %rdx
    imulq %r12, %rdx
    movq %rdi, %rcx
    imulq %r13, %rcx
    movq %rcx, %rsi
    movq %rcx, 24(%rsp)
    movl %eax, %r9d
    shrq $32, %rax
    movl %edx, %ecx
    addq %rax, %rcx
    movl %esi, %eax
    addq %rcx, %rax
    movq %rax, 40(%rsp)
    shlq $32, %rax
    orq %rax, %r9
    movq %r9, (%rsp)
    movl %r11d, %ebp
    shrq $32, %r11
    movl %r8d, %eax
    movq %rax, %rcx
    imulq %rbp, %rcx
    movq %rax, %r9
    imulq %r11, %r9
    movq %r11, %rsi
    movq %rcx, %r11
    shrq $32, %r11
    movl %r9d, %ebx
    addq %r11, %rbx
    shrq $32, %r8
    movq %r8, %r11
    imulq %rbp, %r11
    movl %r11d, %r14d
    addq %rbx, %r14
    movq %r8, %rbx
    imulq %rsi, %rbx
    shrq $32, %r9
    addq %rbx, %r9
    shrq $32, %r11
    addq %r9, %r11
    movq %r14, %r9
    shrq $32, %r9
    addq %r11, %r9
    movl %ecx, %r11d
    shlq $32, %r14
    orq %r14, %r11
    movq %rax, %rbx
    imulq %r13, %rbx
    imulq %r12, %rax
    movq %rbx, %rcx
    shrq $32, %rcx
    movl %eax, %r15d
    addq %rcx, %r15
    imulq %r8, %r13
    movl %r13d, %r14d
    addq %r15, %r14
    movq %rdi, %rcx
    imulq %r12, %rcx
    imulq %r12, %r8
    shrq $32, %rax
    addq %r8, %rax
    movl %ebx, %ebx
    shrq $32, %r13
    addq %rax, %r13
    movq %r14, %rax
    shrq $32, %rax
    addq %r13, %rax
    shlq $32, %r14
    orq %r14, %rbx
    movq %r10, %r12
    imulq %rbp, %r12
    imulq %rsi, %r10
    movq %r12, %r14
    shrq $32, %r14
    movl %r10d, %r15d
    addq %r14, %r15
    imulq %rdi, %rbp
    movl %ebp, %r13d
    addq %r15, %r13
    imulq %rdi, %rsi
    shrq $32, %r10
    addq %rsi, %r10
    movl %r12d, %r15d
    shrq $32, %rdx
    movq 24(%rsp), %rdi
    shrq $32, %rdi
    movq 40(%rsp), %rsi
    shrq $32, %rsi
    shrq $32, %rbp
    addq %r10, %rbp
    movq %r13, %r14
    shrq $32, %r14
    addq %rbp, %r14
    shlq $32, %r13
    orq %r13, %r15
    leaq (%r14,%rax), %r12
    xorl %r10d, %r10d
    addq %rbx, %r15
    setb %r10b
    adcq %rax, %r14
    xorl %ebx, %ebx
    cmpq %rax, %r14
    setb %bl
    cmovel %r10d, %ebx
    addq %r9, %r15
    adcq %r12, %r10
    sete %al
    cmpq %r9, %r15
    setb %r9b
    addq %rcx, %rdx
    addq %rdi, %rdx
    addq %rsi, %rdx
    movzbl %bl, %ecx
    addq %rcx, %rdx
    andb %al, %r9b
    addq (%rsp), %r10
    movzbl %r9b, %eax
    adcq %rax, %rdx
    xorl %eax, %eax
    orq %r11, %r15
    setne %al
    orq %r10, %rax
    movq %rdx, %rcx
    orq %rax, %rcx
    je .l820_37
    testq %rdx, %rdx
    movq 8(%rsp), %rdi
    je .l820_38
    xorl %r8d, %r8d
    movl $32, %esi
    movq %rdx, %r9
.l820_39:
    movl %esi, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %esi, %ecx
    testq %r10, %r10
    je .l820_40
    xorl %ecx, %ecx
.l820_40:
    shlq %cl, %r9
    addl %ecx, %r8d
    movl %esi, %ecx
    shrl %ecx
    cmpl $2, %esi
    movl %ecx, %esi
    jae .l820_39
    cmpq $1, %r9
    adcl $0, %r8d
    movq 32(%rsp), %rsi
    addl 16(%rsp), %esi
    subl %r8d, %esi
    addl $-16382, %esi
    testl %r8d, %r8d
    jne .l820_41
    jmp .l820_42
.l820_37:
    movq 8(%rsp), %rax
    movq %rax, 136(%rsp)
    movq $0, 128(%rsp)
    movaps 128(%rsp), %xmm0
.l820_7:
    addq $184, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l820_38:
    xorl %r8d, %r8d
    movl $32, %esi
    movq %rax, %r9
.l820_43:
    movl %esi, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %esi, %ecx
    testq %r10, %r10
    je .l820_44
    xorl %ecx, %ecx
.l820_44:
    shlq %cl, %r9
    addl %ecx, %r8d
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l820_43
    cmpq $1, %r9
    adcl $64, %r8d
    movq 32(%rsp), %rsi
    addl 16(%rsp), %esi
    subl %r8d, %esi
    addl $-16382, %esi
.l820_41:
    cmpl $64, %r8d
    jl .l820_45
    movl %r8d, %ecx
    shlq %cl, %rax
    movq %rax, %rdx
    xorl %eax, %eax
    jmp .l820_42
.l820_45:
    movl %r8d, %ecx
    shldq %cl, %rax, %rdx
    shlq %cl, %rax
.l820_42:
    movq %rax, %rcx
    addq $184, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    jmp __lasm_quad_pack
    .section .rodata
    .balign 16
.l820_15:
    .quad 0x0000000000000000, 0xffff800000000000
    .balign 4

__divtf3:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $168, %rsp
    movabsq $9223372036854775807, %rbx
    movabsq $9223090561878065152, %rbp
    movaps %xmm0, 144(%rsp)
    movq 144(%rsp), %r15
    movq 152(%rsp), %r10
    movaps %xmm1, 128(%rsp)
    movq 128(%rsp), %r14
    movq 136(%rsp), %r11
    movq %r11, %r12
    xorq %r10, %r12
    leaq 1(%rbx), %rdx
    andq %rdx, %r12
    movq %r10, %rax
    andq %rbp, %rax
    cmpq %rbp, %rax
    je .l821_0
    movq %r11, %rcx
    andq %rbp, %rcx
    cmpq %rbp, %rcx
    je .l821_0
    leaq (%r11,%r11), %rcx
    leaq (%r10,%r10), %rax
    orq %r15, %rax
    orq %r14, %rcx
    je .l821_1
    testq %rax, %rax
    je .l821_2
    movabsq $281474976710655, %rdi
    movq %r10, %rsi
    shrq $48, %rsi
    andl $32767, %esi
    je .l821_3
    shldq $15, %r15, %r10
    orq %rdx, %r10
    shlq $15, %r15
    jmp .l821_4
.l821_0:
    movabsq $140737488355328, %rdi
    movq %r10, %rcx
    andq %rbx, %rcx
    cmpq %rbp, %rcx
    seta %cl
    sete %dl
    testq %r15, %r15
    setne %r13b
    andb %dl, %r13b
    orb %cl, %r13b
    je .l821_5
    movq %r11, %r12
    andq %rbx, %r12
    testq %rdi, %r10
    jne .l821_6
    movq %r11, 16(%rsp)
    movq %r10, 24(%rsp)
    movl $0, 12(%rsp)
    jmp .l821_7
.l821_5:
    movq %r12, %rsi
    movq %r11, %r12
    andq %rbx, %r12
    cmpq %rbp, %r12
    sete %cl
    testq %r14, %r14
    setne %dl
    cmpq %rbp, %r12
    ja .l821_6
    andb %cl, %dl
    jne .l821_6
    andq %r11, %r10
    notq %r10
    testq %r10, %rbp
    je .l821_8
    movq %rsi, %rdx
    movq %rsi, %rcx
    orq %rbp, %rcx
    cmpq %rbp, %rax
    cmovneq %rsi, %rcx
    movq %rcx, 88(%rsp)
    movq $0, 80(%rsp)
    movaps 80(%rsp), %xmm0
    jmp .l821_9
.l821_6:
    cmpq %rbp, %r12
    seta %al
    sete %cl
    testq %r14, %r14
    setne %dl
    testq %rdi, %r11
    jne .l821_10
    andb %cl, %dl
    orb %dl, %al
    je .l821_10
    movb $1, %al
    movl %eax, 12(%rsp)
    movq %r11, 16(%rsp)
    movq %r10, 24(%rsp)
.l821_7:
    movl $1, %edi
    callq __lasm_flag
    cmpq %rbp, %r12
    sete %al
    testq %r14, %r14
    setne %cl
    cmpq %rbp, %r12
    movq 24(%rsp), %r10
    movq 16(%rsp), %r11
    movabsq $140737488355328, %rdi
    ja .l821_11
    andb %al, %cl
    jne .l821_11
    cmpb $0, 12(%rsp)
    jne .l821_12
    movq %rdi, %r14
    movl $1, %edi
    movq %r10, %rbx
    callq __lasm_flag
    movq %r14, %rdi
    movq %rbx, %r10
    jmp .l821_12
.l821_1:
    testq %rax, %rax
    je .l821_8
    movl $2, %edi
    callq __lasm_flag
    orq %rbp, %r12
    movq %r12, 104(%rsp)
    movq $0, 96(%rsp)
    movaps 96(%rsp), %xmm0
    jmp .l821_9
.l821_8:
    movl $1, %edi
    callq __lasm_flag
    movaps .l821_13(%rip), %xmm0
    jmp .l821_9
.l821_10:
    cmpq %rbp, %r12
    sete %al
    testq %r14, %r14
    setne %cl
    cmpq %rbp, %r12
    ja .l821_11
    andb %al, %cl
    jne .l821_11
.l821_12:
    orq %rdi, %r10
    movq %r15, 64(%rsp)
    movq %r10, 72(%rsp)
    movaps 64(%rsp), %xmm0
    jmp .l821_9
.l821_11:
    testb %r13b, %r13b
    je .l821_14
    movabsq $281474976710655, %rax
    movq %r10, %rcx
    andq %rax, %rcx
    andq %r11, %rax
    xorl %edx, %edx
    cmpq %r14, %r15
    setae %dl
    xorl %esi, %esi
    cmpq %rax, %rcx
    setae %sil
    cmovnel %esi, %edx
    testb %dl, %dl
    cmovneq %r15, %r14
    cmovneq %r10, %r11
    andq %r11, %rbx
    cmpq %rbp, %rbx
    seta %al
    sete %cl
    testq %r14, %r14
    setne %dl
    testq %rdi, %r11
    jne .l821_15
    andb %cl, %dl
    orb %dl, %al
    je .l821_15
    movq %rdi, %r15
    movl $1, %edi
    movq %r11, %rbx
    callq __lasm_flag
    movq %r15, %rdi
    movq %rbx, %r11
.l821_15:
    orq %rdi, %r11
    movq %r14, 32(%rsp)
    movq %r11, 40(%rsp)
    movaps 32(%rsp), %xmm0
    jmp .l821_9
.l821_2:
    movq %r12, 120(%rsp)
    movq $0, 112(%rsp)
    movaps 112(%rsp), %xmm0
    jmp .l821_9
.l821_14:
    testq %rdi, %r11
    jne .l821_16
    movq %rdi, %r15
    movl $1, %edi
    movq %r11, %rbx
    callq __lasm_flag
    movq %r15, %rdi
    movq %rbx, %r11
.l821_16:
    orq %rdi, %r11
    movq %r14, 48(%rsp)
    movq %r11, 56(%rsp)
    movaps 48(%rsp), %xmm0
.l821_9:
    addq $168, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l821_3:
    andq %rdi, %r10
    movq %r10, %rax
    orq %r15, %rax
    je .l821_17
    xorl %eax, %eax
    testq %r10, %r10
    je .l821_18
    movl $32, %r8d
    movq %r10, %rsi
.l821_19:
    movl %r8d, %ecx
    negb %cl
    movq %rsi, %r9
    shrq %cl, %r9
    movl %r8d, %ecx
    testq %r9, %r9
    je .l821_20
    xorl %ecx, %ecx
.l821_20:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %r8d, %ecx
    shrl %ecx
    cmpl $2, %r8d
    movl %ecx, %r8d
    jae .l821_19
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %eax
    jne .l821_21
    xorl %eax, %eax
    jmp .l821_22
.l821_17:
    xorl %esi, %esi
    jmp .l821_4
.l821_18:
    movl $32, %esi
    movq %r15, %r8
.l821_23:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l821_24
    xorl %ecx, %ecx
.l821_24:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l821_23
    cmpq $1, %r8
    adcl $64, %eax
.l821_21:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l821_25
    shlq %cl, %r15
    movq %r15, %r10
    xorl %r15d, %r15d
    jmp .l821_22
.l821_25:
    shldq %cl, %r15, %r10
    shlq %cl, %r15
.l821_22:
    movl $16, %esi
    subl %eax, %esi
.l821_4:
    movq %r11, %rcx
    shrq $48, %rcx
    andl $32767, %ecx
    je .l821_26
    shldq $15, %r14, %r11
    orq %rdx, %r11
    shlq $15, %r14
    jmp .l821_27
.l821_26:
    andq %rdi, %r11
    movq %r11, %rax
    orq %r14, %rax
    je .l821_28
    xorl %eax, %eax
    testq %r11, %r11
    je .l821_29
    movl $32, %edi
    movq %r11, %rdx
.l821_30:
    movl %edi, %ecx
    negb %cl
    movq %rdx, %r8
    shrq %cl, %r8
    movl %edi, %ecx
    testq %r8, %r8
    je .l821_31
    xorl %ecx, %ecx
.l821_31:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %edi, %ecx
    shrl %ecx
    cmpl $2, %edi
    movl %ecx, %edi
    jae .l821_30
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l821_32
    xorl %eax, %eax
    jmp .l821_33
.l821_28:
    xorl %ecx, %ecx
    jmp .l821_27
.l821_29:
    movl $32, %edx
    movq %r14, %rdi
.l821_34:
    movl %edx, %ecx
    negb %cl
    movq %rdi, %r8
    shrq %cl, %r8
    movl %edx, %ecx
    testq %r8, %r8
    je .l821_35
    xorl %ecx, %ecx
.l821_35:
    shlq %cl, %rdi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l821_34
    cmpq $1, %rdi
    adcl $64, %eax
.l821_32:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l821_36
    shlq %cl, %r14
    movq %r14, %r11
    xorl %r14d, %r14d
    jmp .l821_33
.l821_36:
    shldq %cl, %r14, %r11
    shlq %cl, %r14
.l821_33:
    movl $16, %ecx
    subl %eax, %ecx
.l821_27:
    subl %ecx, %esi
    movq %r10, %rax
    shrq %rax
    movq %r10, %rcx
    shldq $63, %r15, %rcx
    andl $1, %r15d
    orq %rcx, %r15
    movq %r11, %rdi
    shldq $63, %r14, %r11
    shrq %rdi
    andl $1, %r14d
    orq %r11, %r14
    xorl %edx, %edx
    cmpq %r14, %r15
    setae %dl
    xorl %r8d, %r8d
    cmpq %rdi, %rax
    setae %r8b
    cmovel %edx, %r8d
    testb %r8b, %r8b
    je .l821_37
    addl $16383, %esi
    jmp .l821_38
.l821_37:
    andq $-2, %r10
    shrq $63, %rcx
    orq %r10, %rcx
    addq %r15, %r15
    addl $16382, %esi
    movq %rcx, %rax
.l821_38:
    movl $128, %r8d
    xorl %edx, %edx
    xorl %ecx, %ecx
.l821_39:
    movq %r8, %r9
    decq %r8
    xorl %r10d, %r10d
    cmpq %r14, %r15
    setb %r10b
    xorl %r11d, %r11d
    cmpq %rdi, %rax
    setb %r11b
    cmovel %r10d, %r11d
    testb %r11b, %r11b
    jne .l821_40
    subq %r14, %r15
    sbbq %rdi, %rax
    cmpq $64, %r8
    jb .l821_41
    addb $-65, %r9b
    btsq %r9, %rdx
    jmp .l821_40
.l821_41:
    btsq %r8, %rcx
.l821_40:
    shldq $1, %r15, %rax
    addq %r15, %r15
    cmpq $12, %r8
    ja .l821_39
    xorl %edi, %edi
    orq %rax, %r15
    setne %dil
    orq %rdi, %rcx
    movq %r12, %rdi
    addq $168, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    jmp __lasm_quad_pack
    .section .rodata
    .balign 16
.l821_13:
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
    pushq %rbx
    subq $32, %rsp
    movaps %xmm0, 16(%rsp)
    movq 16(%rsp), %rdx
    movq 24(%rsp), %rsi
    movq %rsi, %rbx
    btrq $63, %rbx
    movabsq $9223090561878065152, %rdi
    cmpq %rdi, %rbx
    sete %r10b
    testq %rdx, %rdx
    setne %r11b
    movabsq $9223372036854775807, %r9
    movabsq $140737488355328, %r8
    movaps %xmm1, (%rsp)
    movq (%rsp), %rax
    movq 8(%rsp), %rcx
    cmpq %rdi, %rbx
    ja .l823_0
    andb %r10b, %r11b
    jne .l823_0
    andq %rcx, %r9
    cmpq %rdi, %r9
    sete %r10b
    testq %rax, %rax
    setne %r11b
    cmpq %rdi, %r9
    ja .l823_1
    andb %r10b, %r11b
    jne .l823_1
    leaq (%rsi,%rsi), %rdi
    orq %rdx, %rdi
    jne .l823_2
    leaq (%rcx,%rcx), %rdi
    orq %rax, %rdi
    je .l823_3
.l823_2:
    xorq %rsi, %rcx
    js .l823_4
    xorq %rax, %rdx
    xorl %eax, %eax
    orq %rcx, %rdx
    setne %al
    jmp .l823_5
.l823_0:
    testq %r8, %rsi
    je .l823_6
    andq %rcx, %r9
.l823_1:
    cmpq %rdi, %r9
    seta %dl
    sete %sil
    testq %rax, %rax
    setne %dil
    movl $1, %eax
    testq %r8, %rcx
    jne .l823_5
    andb %sil, %dil
    orb %dil, %dl
    je .l823_5
.l823_6:
    movl $1, %edi
    callq __lasm_flag
.l823_4:
    movl $1, %eax
.l823_5:
    addq $32, %rsp
    popq %rbx
    retq
.l823_3:
    xorl %eax, %eax
    jmp .l823_5

__netf2:
    pushq %rbx
    subq $32, %rsp
    movaps %xmm0, 16(%rsp)
    movq 16(%rsp), %rdx
    movq 24(%rsp), %rsi
    movq %rsi, %rbx
    btrq $63, %rbx
    movabsq $9223090561878065152, %rdi
    cmpq %rdi, %rbx
    sete %r10b
    testq %rdx, %rdx
    setne %r11b
    movabsq $9223372036854775807, %r9
    movabsq $140737488355328, %r8
    movaps %xmm1, (%rsp)
    movq (%rsp), %rax
    movq 8(%rsp), %rcx
    cmpq %rdi, %rbx
    ja .l824_0
    andb %r10b, %r11b
    jne .l824_0
    andq %rcx, %r9
    cmpq %rdi, %r9
    sete %r10b
    testq %rax, %rax
    setne %r11b
    cmpq %rdi, %r9
    ja .l824_1
    andb %r10b, %r11b
    jne .l824_1
    leaq (%rsi,%rsi), %rdi
    orq %rdx, %rdi
    jne .l824_2
    leaq (%rcx,%rcx), %rdi
    orq %rax, %rdi
    je .l824_3
.l824_2:
    xorq %rsi, %rcx
    js .l824_4
    xorq %rax, %rdx
    xorl %eax, %eax
    orq %rcx, %rdx
    setne %al
    jmp .l824_5
.l824_0:
    testq %r8, %rsi
    je .l824_6
    andq %rcx, %r9
.l824_1:
    cmpq %rdi, %r9
    seta %dl
    sete %sil
    testq %rax, %rax
    setne %dil
    movl $1, %eax
    testq %r8, %rcx
    jne .l824_5
    andb %sil, %dil
    orb %dil, %dl
    je .l824_5
.l824_6:
    movl $1, %edi
    callq __lasm_flag
.l824_4:
    movl $1, %eax
.l824_5:
    addq $32, %rsp
    popq %rbx
    retq
.l824_3:
    xorl %eax, %eax
    jmp .l824_5

__lttf2:
    subq $40, %rsp
    movaps %xmm0, 16(%rsp)
    movq 16(%rsp), %rcx
    movq 24(%rsp), %rax
    movq %rax, %r8
    btrq $63, %r8
    movabsq $9223090561878065152, %rdi
    cmpq %rdi, %r8
    sete %dl
    testq %rcx, %rcx
    setne %sil
    movaps %xmm1, (%rsp)
    cmpq %rdi, %r8
    ja .l825_0
    andb %dl, %sil
    jne .l825_0
    movabsq $9223372036854775807, %r10
    movq (%rsp), %rsi
    movq 8(%rsp), %rdx
    andq %rdx, %r10
    cmpq %rdi, %r10
    sete %r8b
    testq %rsi, %rsi
    setne %r9b
    cmpq %rdi, %r10
    ja .l825_0
    andb %r8b, %r9b
    jne .l825_0
    leaq (%rax,%rax), %rdi
    orq %rcx, %rdi
    jne .l825_1
    leaq (%rdx,%rdx), %rdi
    orq %rsi, %rdi
    je .l825_2
.l825_1:
    movq %rdx, %rdi
    xorq %rax, %rdi
    js .l825_3
    cmpq %rsi, %rcx
    jne .l825_4
    cmpq %rdx, %rax
    jne .l825_4
.l825_2:
    xorl %eax, %eax
    jmp .l825_5
.l825_0:
    movl $1, %edi
    callq __lasm_flag
    movabsq $8589934592, %rax
.l825_5:
    sarq $32, %rax
    addq $40, %rsp
    retq
.l825_3:
    xorl %ecx, %ecx
    testq %rax, %rax
    setns %cl
    jmp .l825_6
.l825_4:
    testq %rax, %rax
    sets %dil
    xorl %r8d, %r8d
    cmpq %rsi, %rcx
    setae %r8b
    xorl %ecx, %ecx
    cmpq %rdx, %rax
    setae %cl
    cmovel %r8d, %ecx
    xorb %dil, %cl
    movzbl %cl, %ecx
.l825_6:
    shlq $33, %rcx
    movabsq $-4294967296, %rax
    addq %rcx, %rax
    jmp .l825_5

__letf2:
    subq $40, %rsp
    movaps %xmm0, 16(%rsp)
    movq 16(%rsp), %rcx
    movq 24(%rsp), %rax
    movq %rax, %r8
    btrq $63, %r8
    movabsq $9223090561878065152, %rdi
    cmpq %rdi, %r8
    sete %dl
    testq %rcx, %rcx
    setne %sil
    movaps %xmm1, (%rsp)
    cmpq %rdi, %r8
    ja .l826_0
    andb %dl, %sil
    jne .l826_0
    movabsq $9223372036854775807, %r10
    movq (%rsp), %rsi
    movq 8(%rsp), %rdx
    andq %rdx, %r10
    cmpq %rdi, %r10
    sete %r8b
    testq %rsi, %rsi
    setne %r9b
    cmpq %rdi, %r10
    ja .l826_0
    andb %r8b, %r9b
    jne .l826_0
    leaq (%rax,%rax), %rdi
    orq %rcx, %rdi
    jne .l826_1
    leaq (%rdx,%rdx), %rdi
    orq %rsi, %rdi
    je .l826_2
.l826_1:
    movq %rdx, %rdi
    xorq %rax, %rdi
    js .l826_3
    cmpq %rsi, %rcx
    jne .l826_4
    cmpq %rdx, %rax
    jne .l826_4
.l826_2:
    xorl %eax, %eax
    jmp .l826_5
.l826_0:
    movl $1, %edi
    callq __lasm_flag
    movabsq $8589934592, %rax
.l826_5:
    sarq $32, %rax
    addq $40, %rsp
    retq
.l826_3:
    xorl %ecx, %ecx
    testq %rax, %rax
    setns %cl
    jmp .l826_6
.l826_4:
    testq %rax, %rax
    sets %dil
    xorl %r8d, %r8d
    cmpq %rsi, %rcx
    setae %r8b
    xorl %ecx, %ecx
    cmpq %rdx, %rax
    setae %cl
    cmovel %r8d, %ecx
    xorb %dil, %cl
    movzbl %cl, %ecx
.l826_6:
    shlq $33, %rcx
    movabsq $-4294967296, %rax
    addq %rcx, %rax
    jmp .l826_5

__gttf2:
    pushq %rbx
    subq $32, %rsp
    movaps %xmm0, 16(%rsp)
    movq 16(%rsp), %rcx
    movq 24(%rsp), %rax
    movq %rax, %r8
    btrq $63, %r8
    movabsq $9223090561878065152, %rdi
    cmpq %rdi, %r8
    sete %dl
    testq %rcx, %rcx
    setne %sil
    movaps %xmm1, (%rsp)
    cmpq %rdi, %r8
    ja .l827_0
    andb %dl, %sil
    jne .l827_0
    movabsq $9223372036854775807, %r10
    movq (%rsp), %rsi
    movq 8(%rsp), %rdx
    andq %rdx, %r10
    cmpq %rdi, %r10
    sete %r8b
    testq %rsi, %rsi
    setne %r9b
    cmpq %rdi, %r10
    ja .l827_0
    andb %r8b, %r9b
    jne .l827_0
    leaq (%rax,%rax), %rdi
    orq %rcx, %rdi
    jne .l827_1
    leaq (%rdx,%rdx), %rdi
    orq %rsi, %rdi
    je .l827_2
.l827_1:
    movq %rdx, %rdi
    xorq %rax, %rdi
    js .l827_3
    cmpq %rsi, %rcx
    jne .l827_4
    cmpq %rdx, %rax
    jne .l827_4
.l827_2:
    xorl %ebx, %ebx
    jmp .l827_5
.l827_0:
    movabsq $-4294967296, %rbx
    movl $1, %edi
    callq __lasm_flag
.l827_5:
    sarq $32, %rbx
    movq %rbx, %rax
    addq $32, %rsp
    popq %rbx
    retq
.l827_3:
    xorl %ecx, %ecx
    testq %rax, %rax
    setns %cl
    shlq $33, %rcx
    movabsq $-4294967296, %rbx
    addq %rcx, %rbx
    jmp .l827_5
.l827_4:
    testq %rax, %rax
    sets %dil
    xorl %r8d, %r8d
    cmpq %rsi, %rcx
    setae %r8b
    xorl %ecx, %ecx
    cmpq %rdx, %rax
    setae %cl
    cmovel %r8d, %ecx
    xorb %dil, %cl
    movzbl %cl, %eax
    shlq $33, %rax
    movabsq $-4294967296, %rbx
    addq %rax, %rbx
    jmp .l827_5

__getf2:
    pushq %rbx
    subq $32, %rsp
    movaps %xmm0, 16(%rsp)
    movq 16(%rsp), %rcx
    movq 24(%rsp), %rax
    movq %rax, %r8
    btrq $63, %r8
    movabsq $9223090561878065152, %rdi
    cmpq %rdi, %r8
    sete %dl
    testq %rcx, %rcx
    setne %sil
    movaps %xmm1, (%rsp)
    cmpq %rdi, %r8
    ja .l828_0
    andb %dl, %sil
    jne .l828_0
    movabsq $9223372036854775807, %r10
    movq (%rsp), %rsi
    movq 8(%rsp), %rdx
    andq %rdx, %r10
    cmpq %rdi, %r10
    sete %r8b
    testq %rsi, %rsi
    setne %r9b
    cmpq %rdi, %r10
    ja .l828_0
    andb %r8b, %r9b
    jne .l828_0
    leaq (%rax,%rax), %rdi
    orq %rcx, %rdi
    jne .l828_1
    leaq (%rdx,%rdx), %rdi
    orq %rsi, %rdi
    je .l828_2
.l828_1:
    movq %rdx, %rdi
    xorq %rax, %rdi
    js .l828_3
    cmpq %rsi, %rcx
    jne .l828_4
    cmpq %rdx, %rax
    jne .l828_4
.l828_2:
    xorl %ebx, %ebx
    jmp .l828_5
.l828_0:
    movabsq $-4294967296, %rbx
    movl $1, %edi
    callq __lasm_flag
.l828_5:
    sarq $32, %rbx
    movq %rbx, %rax
    addq $32, %rsp
    popq %rbx
    retq
.l828_3:
    xorl %ecx, %ecx
    testq %rax, %rax
    setns %cl
    shlq $33, %rcx
    movabsq $-4294967296, %rbx
    addq %rcx, %rbx
    jmp .l828_5
.l828_4:
    testq %rax, %rax
    sets %dil
    xorl %r8d, %r8d
    cmpq %rsi, %rcx
    setae %r8b
    xorl %ecx, %ecx
    cmpq %rdx, %rax
    setae %cl
    cmovel %r8d, %ecx
    xorb %dil, %cl
    movzbl %cl, %eax
    shlq $33, %rax
    movabsq $-4294967296, %rbx
    addq %rax, %rbx
    jmp .l828_5

__unordtf2:
    subq $40, %rsp
    movaps %xmm0, 16(%rsp)
    movq 24(%rsp), %r8
    movq %r8, %r11
    btrq $63, %r11
    movabsq $9223090561878065152, %rax
    cmpq %rax, %r11
    sete %r9b
    cmpq $0, 16(%rsp)
    setne %r10b
    movabsq $9223372036854775807, %rdi
    movabsq $140737488355328, %rcx
    movaps %xmm1, (%rsp)
    movq (%rsp), %rsi
    movq 8(%rsp), %rdx
    cmpq %rax, %r11
    ja .l829_0
    andb %r9b, %r10b
    jne .l829_0
    andq %rdx, %rdi
    cmpq %rax, %rdi
    sete %r8b
    testq %rsi, %rsi
    setne %r9b
    cmpq %rax, %rdi
    ja .l829_1
    andb %r8b, %r9b
    jne .l829_1
    xorl %eax, %eax
    jmp .l829_2
.l829_0:
    testq %rcx, %r8
    je .l829_3
    andq %rdx, %rdi
.l829_1:
    cmpq %rax, %rdi
    seta %dil
    sete %r8b
    testq %rsi, %rsi
    setne %sil
    movl $1, %eax
    testq %rcx, %rdx
    jne .l829_2
    andb %r8b, %sil
    orb %sil, %dil
    je .l829_2
.l829_3:
    movl $1, %edi
    callq __lasm_flag
    movl $1, %eax
.l829_2:
    addq $40, %rsp
    retq

__extenddftf2:
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $48, %rsp
    movq %xmm0, %r15
    movabsq $-9223372036854775808, %rbx
    andq %r15, %rbx
    movabsq $4503599627370495, %r14
    andq %r15, %r14
    movq %r15, %rax
    shrq $52, %rax
    andl $2047, %eax
    leaq -1(%r14), %rcx
    movabsq $2251799813685246, %rdx
    cmpq %rdx, %rcx
    ja .l830_0
    cmpl $2047, %eax
    jne .l830_0
    movl $1, %edi
    callq __lasm_flag
    jmp .l830_1
.l830_0:
    cmpl $2047, %eax
    jne .l830_2
.l830_1:
    xorl %eax, %eax
    testq %r14, %r14
    setne %al
    movq %r15, %rcx
    shrq $4, %rcx
    shlq $47, %rax
    orq %rbx, %rcx
    movabsq $9223090561878065152, %rdx
    orq %rcx, %rdx
    orq %rax, %rdx
    shlq $60, %r15
    movq %r15, (%rsp)
    movq %rdx, 8(%rsp)
    movaps (%rsp), %xmm0
.l830_3:
    addq $48, %rsp
    popq %rbx
    popq %r14
    popq %r15
    retq
.l830_2:
    testl %eax, %eax
    je .l830_4
    addl $15360, %eax
    shlq $48, %rax
    shrq $4, %r14
    orq %rax, %r14
    orq %rbx, %r14
    shlq $60, %r15
    movq %r15, 32(%rsp)
    movq %r14, 40(%rsp)
    movaps 32(%rsp), %xmm0
    jmp .l830_3
.l830_4:
    testq %r14, %r14
    je .l830_5
    xorl %eax, %eax
    movl $32, %edx
    movq %r14, %rsi
.l830_6:
    movl %edx, %ecx
    negb %cl
    movq %rsi, %rdi
    shrq %cl, %rdi
    movl %edx, %ecx
    testq %rdi, %rdi
    je .l830_7
    xorl %ecx, %ecx
.l830_7:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l830_6
    cmpq $1, %rsi
    adcl $0, %eax
    movl $15372, %esi
    subl %eax, %esi
    testl %eax, %eax
    je .l830_8
    cmpl $63, %eax
    jbe .l830_9
    xorl %r14d, %r14d
    jmp .l830_8
.l830_5:
    movq %rbx, 24(%rsp)
    movq $0, 16(%rsp)
    movaps 16(%rsp), %xmm0
    jmp .l830_3
.l830_9:
    movl %eax, %ecx
    shlq %cl, %r14
.l830_8:
    movq %rbx, %rdi
    movq %r14, %rdx
    xorl %ecx, %ecx
    addq $48, %rsp
    popq %rbx
    popq %r14
    popq %r15
    jmp __lasm_quad_pack

__extendsftf2:
    pushq %r14
    pushq %rbx
    subq $56, %rsp
    movd %xmm0, %eax
    movl %eax, %ebx
    shrl $31, %ebx
    shlq $63, %rbx
    movl %eax, %r14d
    andl $8388607, %r14d
    shrl $23, %eax
    movl $255, %ecx
    andl %ecx, %eax
    cmpl %ecx, %eax
    jne .l831_0
    movl %r14d, %ecx
    decl %ecx
    cmpl $4194302, %ecx
    ja .l831_0
    movl $1, %edi
    callq __lasm_flag
    jmp .l831_1
.l831_0:
    cmpl $255, %eax
    jne .l831_2
.l831_1:
    xorl %eax, %eax
    testq %r14, %r14
    setne %al
    shlq $25, %r14
    shlq $47, %rax
    orq %rbx, %r14
    movabsq $9223090561878065152, %rcx
    orq %r14, %rcx
    orq %rax, %rcx
    movq %rcx, 8(%rsp)
    movq $0, (%rsp)
    movaps (%rsp), %xmm0
.l831_3:
    addq $56, %rsp
    popq %rbx
    popq %r14
    retq
.l831_2:
    testl %eax, %eax
    je .l831_4
    addl $16256, %eax
    shlq $48, %rax
    shlq $25, %r14
    orq %rax, %r14
    orq %rbx, %r14
    movq %r14, 40(%rsp)
    movq $0, 32(%rsp)
    movaps 32(%rsp), %xmm0
    jmp .l831_3
.l831_4:
    testq %r14, %r14
    je .l831_5
    shlq $32, %r14
    xorl %eax, %eax
    movl $32, %edx
    movq %r14, %rsi
.l831_6:
    movl %edx, %ecx
    negb %cl
    movq %rsi, %rdi
    shrq %cl, %rdi
    movl %edx, %ecx
    testq %rdi, %rdi
    je .l831_7
    xorl %ecx, %ecx
.l831_7:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l831_6
    cmpq $1, %rsi
    adcl $0, %eax
    movl $16265, %esi
    subl %eax, %esi
    testl %eax, %eax
    je .l831_8
    cmpl $63, %eax
    jbe .l831_9
    xorl %r14d, %r14d
    jmp .l831_8
.l831_5:
    movq %rbx, 24(%rsp)
    movq $0, 16(%rsp)
    movaps 16(%rsp), %xmm0
    jmp .l831_3
.l831_9:
    movl %eax, %ecx
    shlq %cl, %r14
.l831_8:
    movq %rbx, %rdi
    movq %r14, %rdx
    xorl %ecx, %ecx
    addq $56, %rsp
    popq %rbx
    popq %r14
    jmp __lasm_quad_pack

__trunctfdf2:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movabsq $-9223372036854775808, %r15
    movabsq $9223090561878065152, %r14
    movaps %xmm0, (%rsp)
    movq (%rsp), %rbx
    movq 8(%rsp), %r12
    leaq -1(%r15), %rax
    andq %r12, %rax
    cmpq %r14, %rax
    seta %al
    sete %cl
    testq %rbx, %rbx
    setne %bpl
    andb %cl, %bpl
    orb %al, %bpl
    btq $47, %r12
    jb .l832_0
    testb %bpl, %bpl
    je .l832_0
    movl $1, %edi
    callq __lasm_flag
.l832_0:
    testb %bpl, %bpl
    je .l832_1
    shrdq $48, %r12, %rbx
    shrq $12, %rbx
    movabsq $9221120237041090560, %r14
    orq %rbx, %r14
    jmp .l832_2
.l832_1:
    movabsq $9218868437227405312, %rcx
    movq %r12, %rax
    notq %rax
    testq %rax, %r14
    jne .l832_3
    movq %rcx, %r14
    jmp .l832_2
.l832_3:
    movq %r12, %r14
    shrq $48, %r14
    andl $32767, %r14d
    je .l832_4
    movq %r12, %rbp
    shldq $15, %rbx, %rbp
    orq %r15, %rbp
    shlq $15, %rbx
    jmp .l832_5
.l832_4:
    movabsq $281474976710655, %rbp
    andq %r12, %rbp
    movq %rbp, %rax
    orq %rbx, %rax
    je .l832_6
    xorl %eax, %eax
    testq %rbp, %rbp
    je .l832_7
    movl $32, %esi
    movq %rbp, %rdx
.l832_8:
    movl %esi, %ecx
    negb %cl
    movq %rdx, %rdi
    shrq %cl, %rdi
    movl %esi, %ecx
    testq %rdi, %rdi
    je .l832_9
    xorl %ecx, %ecx
.l832_9:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $2, %esi
    movl %ecx, %esi
    jae .l832_8
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l832_10
    xorl %eax, %eax
    jmp .l832_11
.l832_6:
    xorl %r14d, %r14d
    jmp .l832_5
.l832_7:
    movl $32, %edx
    movq %rbx, %rsi
.l832_12:
    movl %edx, %ecx
    negb %cl
    movq %rsi, %rdi
    shrq %cl, %rdi
    movl %edx, %ecx
    testq %rdi, %rdi
    je .l832_13
    xorl %ecx, %ecx
.l832_13:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l832_12
    cmpq $1, %rsi
    adcl $64, %eax
.l832_10:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l832_14
    shlq %cl, %rbx
    movq %rbx, %rbp
    xorl %ebx, %ebx
    jmp .l832_11
.l832_14:
    shldq %cl, %rbx, %rbp
    shlq %cl, %rbx
.l832_11:
    movl $16, %r14d
    subl %eax, %r14d
.l832_5:
    xorl %r13d, %r13d
    testq %rbx, %rbx
    setne %r13b
    orq %rbp, %r13
    callq __lasm_rounding
    movl %eax, %ebx
    testl %eax, %eax
    je .l832_15
    cmpl $3, %ebx
    jne .l832_16
    movl $-1, %ebx
    jmp .l832_15
.l832_16:
    testq %r12, %r12
    sets %al
    cmpl $1, %ebx
    sete %cl
    xorb %al, %cl
    movzbl %cl, %ebx
    negl %ebx
    orl $1, %ebx
.l832_15:
    cmpl $15361, %r14d
    setl %al
    testq %r13, %r13
    je .l832_17
    movl %r14d, %ecx
    addl $-15360, %ecx
    je .l832_18
    cmpl $17407, %r14d
    jge .l832_19
    cmpl $15360, %r14d
    jg .l832_20
    movb $1, %al
    cmpl $15298, %r14d
    jge .l832_21
    movl $1, %ecx
    movl $24, %edi
    jmp .l832_22
.l832_17:
    xorl %r14d, %r14d
    jmp .l832_2
.l832_18:
    cmpq $-2048, %rbp
    jb .l832_21
    movl %r13d, %eax
    andl $2047, %eax
    testl %ebx, %ebx
    je .l832_23
    setg %cl
    testq %rax, %rax
    setne %al
    andb %cl, %al
    jmp .l832_24
.l832_20:
    shrq $11, %rbp
    shlq $52, %rcx
    movabsq $-4503599627370496, %r14
    addq %rbp, %r14
    addq %rcx, %r14
    movl $16, %edi
    jmp .l832_25
.l832_23:
    cmpl $1024, %eax
    setae %al
.l832_24:
    xorb $1, %al
.l832_21:
    movb $1, %cl
    subb %r14b, %cl
    movq %r13, %rdx
    shrq %cl, %rdx
    addb $63, %r14b
    movl %r14d, %ecx
    shlq %cl, %r13
    xorl %ecx, %ecx
    testq %r13, %r13
    setne %cl
    orq %rdx, %rcx
    movzbl %al, %eax
    andl $1, %eax
    leal 16(,%rax,8), %edi
.l832_22:
    movq %rcx, %r14
    shrq $11, %r14
    movq %rcx, %r13
.l832_25:
    andl $2047, %r13d
    testl %ebx, %ebx
    je .l832_26
    setg %cl
    testq %r13, %r13
    setne %al
    jmp .l832_27
.l832_26:
    movb $1, %al
    cmpl $1024, %r13d
    ja .l832_28
    cmpl $1024, %r13d
    sete %cl
    movl %r14d, %eax
.l832_27:
    andb %cl, %al
.l832_28:
    movzbl %al, %eax
    addq %rax, %r14
    movabsq $9218868437227405312, %rax
    cmpq %rax, %r14
    jne .l832_29
.l832_19:
    movl $20, %edi
    callq __lasm_flag
    shrl $31, %ebx
    movabsq $9218868437227405312, %r14
    subq %rbx, %r14
    jmp .l832_2
.l832_29:
    testq %r13, %r13
    je .l832_2
    callq __lasm_flag
.l832_2:
    andq %r15, %r12
    orq %r14, %r12
    movq %r12, %xmm0
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

__trunctfsf2:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movabsq $9223090561878065152, %r12
    movaps %xmm0, (%rsp)
    movq (%rsp), %rbx
    movq 8(%rsp), %r15
    movq %r15, %rax
    btrq $63, %rax
    cmpq %r12, %rax
    seta %al
    sete %cl
    testq %rbx, %rbx
    setne %bpl
    andb %cl, %bpl
    orb %al, %bpl
    btq $47, %r15
    jb .l833_0
    testb %bpl, %bpl
    je .l833_0
    movl $1, %edi
    callq __lasm_flag
.l833_0:
    testb %bpl, %bpl
    je .l833_1
    movq %r15, %r14
    shrq $25, %r14
    andl $4194303, %r14d
    orq $2143289344, %r14
    jmp .l833_2
.l833_1:
    movq %r15, %rax
    notq %rax
    movl $2139095040, %r14d
    testq %rax, %r12
    je .l833_2
    movq %r15, %r14
    shrq $48, %r14
    andl $32767, %r14d
    je .l833_3
    movq %r15, %rax
    shldq $15, %rbx, %rax
    movabsq $9223372036854775807, %r12
    incq %r12
    orq %rax, %r12
    shlq $15, %rbx
    jmp .l833_4
.l833_3:
    movabsq $281474976710655, %r12
    andq %r15, %r12
    movq %r12, %rax
    orq %rbx, %rax
    je .l833_5
    xorl %eax, %eax
    testq %r12, %r12
    je .l833_6
    movl $32, %esi
    movq %r12, %rdx
.l833_7:
    movl %esi, %ecx
    negb %cl
    movq %rdx, %rdi
    shrq %cl, %rdi
    movl %esi, %ecx
    testq %rdi, %rdi
    je .l833_8
    xorl %ecx, %ecx
.l833_8:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $2, %esi
    movl %ecx, %esi
    jae .l833_7
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l833_9
    xorl %eax, %eax
    jmp .l833_10
.l833_5:
    xorl %r14d, %r14d
    jmp .l833_4
.l833_6:
    movl $32, %edx
    movq %rbx, %rsi
.l833_11:
    movl %edx, %ecx
    negb %cl
    movq %rsi, %rdi
    shrq %cl, %rdi
    movl %edx, %ecx
    testq %rdi, %rdi
    je .l833_12
    xorl %ecx, %ecx
.l833_12:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l833_11
    cmpq $1, %rsi
    adcl $64, %eax
.l833_9:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l833_13
    shlq %cl, %rbx
    movq %rbx, %r12
    xorl %ebx, %ebx
    jmp .l833_10
.l833_13:
    shldq %cl, %rbx, %r12
    shlq %cl, %rbx
.l833_10:
    movl $16, %r14d
    subl %eax, %r14d
.l833_4:
    xorl %r13d, %r13d
    testq %rbx, %rbx
    setne %r13b
    orq %r12, %r13
    callq __lasm_rounding
    movl %eax, %ebx
    testl %eax, %eax
    je .l833_14
    cmpl $3, %ebx
    jne .l833_15
    movl $-1, %ebx
    jmp .l833_14
.l833_15:
    testq %r15, %r15
    sets %al
    cmpl $1, %ebx
    sete %cl
    xorb %al, %cl
    movzbl %cl, %ebx
    negl %ebx
    orl $1, %ebx
.l833_14:
    cmpl $16257, %r14d
    setl %al
    testq %r13, %r13
    je .l833_16
    movl %r14d, %ecx
    addl $-16256, %ecx
    je .l833_17
    cmpl $16511, %r14d
    jge .l833_18
    cmpl $16256, %r14d
    jg .l833_19
    movb $1, %al
    cmpl $16194, %r14d
    jge .l833_20
    movl $1, %ecx
    movl $24, %edi
    jmp .l833_21
.l833_16:
    xorl %r14d, %r14d
    jmp .l833_2
.l833_17:
    shrq $40, %r12
    cmpl $16777215, %r12d
    jb .l833_20
    movabsq $1099511627775, %rax
    andq %r13, %rax
    testl %ebx, %ebx
    je .l833_22
    setg %cl
    testq %rax, %rax
    setne %al
    andb %cl, %al
    jmp .l833_23
.l833_19:
    shrq $40, %r12
    movl %ecx, %eax
    shlq $23, %rax
    leaq (%r12,%rax), %r14
    addq $-8388608, %r14
    movl $16, %edi
    jmp .l833_24
.l833_22:
    movabsq $549755813888, %rcx
    decq %rcx
    cmpq %rcx, %rax
    seta %al
.l833_23:
    xorb $1, %al
.l833_20:
    movb $-127, %cl
    subb %r14b, %cl
    movq %r13, %rdx
    shrq %cl, %rdx
    addb $-65, %r14b
    movl %r14d, %ecx
    shlq %cl, %r13
    xorl %ecx, %ecx
    testq %r13, %r13
    setne %cl
    orq %rdx, %rcx
    movzbl %al, %eax
    andl $1, %eax
    leal 16(,%rax,8), %edi
.l833_21:
    movq %rcx, %r14
    shrq $40, %r14
    movq %rcx, %r13
.l833_24:
    movabsq $1099511627775, %rax
    andq %r13, %rax
    testl %ebx, %ebx
    je .l833_25
    setg %dl
    testq %rax, %rax
    setne %cl
    jmp .l833_26
.l833_25:
    movabsq $549755813888, %rdx
    movb $1, %cl
    cmpq %rdx, %rax
    ja .l833_27
    sete %dl
    movl %r14d, %ecx
.l833_26:
    andb %dl, %cl
.l833_27:
    movzbl %cl, %ecx
    addq %rcx, %r14
    cmpq $2139095040, %r14
    jne .l833_28
.l833_18:
    movl $20, %edi
    callq __lasm_flag
    sarl $31, %ebx
    addl $2139095040, %ebx
    movq %rbx, %r14
    jmp .l833_2
.l833_28:
    testq %rax, %rax
    je .l833_2
    callq __lasm_flag
.l833_2:
    shrq $32, %r15
    andl $-2147483648, %r15d
    orl %r14d, %r15d
    movd %r15d, %xmm0
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq

__floatunditf:
    testq %rdi, %rdi
    je .l834_0
    movq %rdi, %rdx
    xorl %eax, %eax
    movl $32, %esi
.l834_1:
    movl %esi, %ecx
    negb %cl
    movq %rdi, %r8
    shrq %cl, %r8
    movl %esi, %ecx
    testq %r8, %r8
    je .l834_2
    xorl %ecx, %ecx
.l834_2:
    shlq %cl, %rdi
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l834_1
    cmpq $1, %rdi
    adcl $0, %eax
    movl $16446, %esi
    subl %eax, %esi
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %edi, %edi
    xorl %ecx, %ecx
    jmp __lasm_quad_pack
.l834_0:
    xorps %xmm0, %xmm0
    retq

__floatditf:
    movq %rdi, %rdx
    negq %rdx
    cmovsq %rdi, %rdx
    jae .l835_0
    movabsq $-9223372036854775808, %rax
    andq %rax, %rdi
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %r8
.l835_1:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l835_2
    xorl %ecx, %ecx
.l835_2:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l835_1
    cmpq $1, %r8
    adcl $0, %eax
    movl $16446, %esi
    subl %eax, %esi
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %ecx, %ecx
    jmp __lasm_quad_pack
.l835_0:
    xorps %xmm0, %xmm0
    retq

__floatunsitf:
    testl %edi, %edi
    je .l836_0
    movl %edi, %edx
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %rdi
.l836_1:
    movl %esi, %ecx
    negb %cl
    movq %rdi, %r8
    shrq %cl, %r8
    movl %esi, %ecx
    testq %r8, %r8
    je .l836_2
    xorl %ecx, %ecx
.l836_2:
    shlq %cl, %rdi
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l836_1
    cmpq $1, %rdi
    adcl $0, %eax
    movl $16446, %esi
    subl %eax, %esi
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %edi, %edi
    xorl %ecx, %ecx
    jmp __lasm_quad_pack
.l836_0:
    xorps %xmm0, %xmm0
    retq

__floatsitf:
    movl %edi, %edx
    negl %edx
    cmovsl %edi, %edx
    jae .l837_0
    andl $-2147483648, %edi
    shlq $32, %rdi
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %r8
.l837_1:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l837_2
    xorl %ecx, %ecx
.l837_2:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l837_1
    cmpq $1, %r8
    adcl $0, %eax
    movl $16446, %esi
    subl %eax, %esi
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %ecx, %ecx
    jmp __lasm_quad_pack
.l837_0:
    xorps %xmm0, %xmm0
    retq

__fixtfsi:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    subq $24, %rsp
    movabsq $-9223372036854775808, %r14
    movaps %xmm0, (%rsp)
    movq (%rsp), %rdx
    movq 8(%rsp), %r15
    movq %r15, %r8
    shrq $48, %r8
    andl $32767, %r8d
    je .l838_0
    movq %r15, %rsi
    shldq $15, %rdx, %rsi
    orq %r14, %rsi
    shlq $15, %rdx
    jmp .l838_1
.l838_0:
    movabsq $281474976710655, %rsi
    andq %r15, %rsi
    movq %rsi, %rax
    orq %rdx, %rax
    je .l838_2
    xorl %eax, %eax
    testq %rsi, %rsi
    je .l838_3
    movl $32, %r8d
    movq %rsi, %rdi
.l838_4:
    movl %r8d, %ecx
    negb %cl
    movq %rdi, %r9
    shrq %cl, %r9
    movl %r8d, %ecx
    testq %r9, %r9
    je .l838_5
    xorl %ecx, %ecx
.l838_5:
    shlq %cl, %rdi
    addl %ecx, %eax
    movl %r8d, %ecx
    shrl %ecx
    cmpl $2, %r8d
    movl %ecx, %r8d
    jae .l838_4
    xorl %ecx, %ecx
    testq %rdi, %rdi
    sete %cl
    addl %ecx, %eax
    jne .l838_6
    xorl %eax, %eax
    jmp .l838_7
.l838_3:
    movl $32, %edi
    movq %rdx, %r8
.l838_8:
    movl %edi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %edi, %ecx
    testq %r9, %r9
    je .l838_9
    xorl %ecx, %ecx
.l838_9:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %edi, %ecx
    shrl %ecx
    cmpl $1, %edi
    movl %ecx, %edi
    ja .l838_8
    cmpq $1, %r8
    adcl $64, %eax
.l838_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l838_10
    shlq %cl, %rdx
    movq %rdx, %rsi
    xorl %edx, %edx
    jmp .l838_7
.l838_10:
    shldq %cl, %rdx, %rsi
    shlq %cl, %rdx
.l838_7:
    movl $16, %r8d
    subl %eax, %r8d
.l838_1:
    cmpl $16382, %r8d
    jg .l838_11
.l838_2:
    testq %rsi, %rsi
    je .l838_12
    movl $16, %edi
    callq __lasm_flag
.l838_12:
    xorl %ebx, %ebx
    jmp .l838_13
.l838_11:
    leal -16383(%r8), %eax
    movb $62, %cl
    subb %r8b, %cl
    movq %rsi, %r12
    shrq %cl, %r12
    cmpl $31, %eax
    jae .l838_14
    addq %rsi, %rsi
    movl %eax, %ecx
    shlq %cl, %rsi
    orq %rdx, %rsi
    je .l838_15
    movl $16, %edi
    callq __lasm_flag
.l838_15:
    movq %r12, %rbx
    negq %rbx
    testq %r14, %r15
    cmoveq %r12, %rbx
    jmp .l838_13
.l838_14:
    movl $2147483648, %ebx
    movl $1, %edi
    testq %r14, %r15
    je .l838_16
    cmpl $16414, %r8d
    jne .l838_16
    cmpq %rbx, %r12
    jne .l838_16
    addq %rsi, %rsi
    movl %eax, %ecx
    shlq %cl, %rsi
    movl $16, %edi
    orq %rdx, %rsi
    je .l838_17
.l838_16:
    callq __lasm_flag
.l838_17:
    testq %r14, %r15
    movl $2147483647, %eax
    cmoveq %rax, %rbx
.l838_13:
    movl %ebx, %eax
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq

__fixtfdi:
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $16, %rsp
    movabsq $-9223372036854775808, %rbx
    movaps %xmm0, (%rsp)
    movq (%rsp), %rdx
    movq 8(%rsp), %r14
    movq %r14, %r8
    shrq $48, %r8
    andl $32767, %r8d
    je .l839_0
    movq %r14, %rsi
    shldq $15, %rdx, %rsi
    orq %rbx, %rsi
    shlq $15, %rdx
    jmp .l839_1
.l839_0:
    movabsq $281474976710655, %rsi
    andq %r14, %rsi
    movq %rsi, %rax
    orq %rdx, %rax
    je .l839_2
    xorl %eax, %eax
    testq %rsi, %rsi
    je .l839_3
    movl $32, %r8d
    movq %rsi, %rdi
.l839_4:
    movl %r8d, %ecx
    negb %cl
    movq %rdi, %r9
    shrq %cl, %r9
    movl %r8d, %ecx
    testq %r9, %r9
    je .l839_5
    xorl %ecx, %ecx
.l839_5:
    shlq %cl, %rdi
    addl %ecx, %eax
    movl %r8d, %ecx
    shrl %ecx
    cmpl $2, %r8d
    movl %ecx, %r8d
    jae .l839_4
    xorl %ecx, %ecx
    testq %rdi, %rdi
    sete %cl
    addl %ecx, %eax
    jne .l839_6
    xorl %eax, %eax
    jmp .l839_7
.l839_3:
    movl $32, %edi
    movq %rdx, %r8
.l839_8:
    movl %edi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %edi, %ecx
    testq %r9, %r9
    je .l839_9
    xorl %ecx, %ecx
.l839_9:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %edi, %ecx
    shrl %ecx
    cmpl $1, %edi
    movl %ecx, %edi
    ja .l839_8
    cmpq $1, %r8
    adcl $64, %eax
.l839_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l839_10
    shlq %cl, %rdx
    movq %rdx, %rsi
    xorl %edx, %edx
    jmp .l839_7
.l839_10:
    shldq %cl, %rdx, %rsi
    shlq %cl, %rdx
.l839_7:
    movl $16, %r8d
    subl %eax, %r8d
.l839_1:
    cmpl $16382, %r8d
    jg .l839_11
.l839_2:
    testq %rsi, %rsi
    je .l839_12
    movl $16, %edi
    callq __lasm_flag
.l839_12:
    xorl %eax, %eax
    jmp .l839_13
.l839_11:
    leal -16383(%r8), %eax
    movb $62, %cl
    subb %r8b, %cl
    movq %rsi, %r15
    shrq %cl, %r15
    cmpl $63, %eax
    jae .l839_14
    addq %rsi, %rsi
    movl %eax, %ecx
    shlq %cl, %rsi
    orq %rdx, %rsi
    je .l839_15
    movl $16, %edi
    callq __lasm_flag
.l839_15:
    movq %r15, %rax
    negq %rax
    testq %rbx, %r14
    cmoveq %r15, %rax
    jmp .l839_13
.l839_14:
    movl $1, %edi
    testq %rbx, %r14
    je .l839_16
    cmpl $16446, %r8d
    jne .l839_16
    cmpq %rbx, %r15
    jne .l839_16
    addq %rsi, %rsi
    movl %eax, %ecx
    shlq %cl, %rsi
    movl $16, %edi
    orq %rdx, %rsi
    je .l839_17
.l839_16:
    callq __lasm_flag
.l839_17:
    leaq -1(%rbx), %rax
    testq %rbx, %r14
    cmovneq %rbx, %rax
.l839_13:
    addq $16, %rsp
    popq %rbx
    popq %r14
    popq %r15
    retq

__fixunstfsi:
    pushq %r14
    pushq %rbx
    subq $24, %rsp
    movaps %xmm0, (%rsp)
    movq (%rsp), %rsi
    movq 8(%rsp), %r14
    movq %r14, %rdx
    shrq $48, %rdx
    andl $32767, %edx
    je .l840_0
    movq %r14, %rdi
    shldq $15, %rsi, %rdi
    btsq $63, %rdi
    shlq $15, %rsi
    jmp .l840_1
.l840_0:
    movabsq $281474976710655, %rdi
    andq %r14, %rdi
    movq %rdi, %rax
    orq %rsi, %rax
    je .l840_2
    xorl %eax, %eax
    testq %rdi, %rdi
    je .l840_3
    movl $32, %r8d
    movq %rdi, %rdx
.l840_4:
    movl %r8d, %ecx
    negb %cl
    movq %rdx, %r9
    shrq %cl, %r9
    movl %r8d, %ecx
    testq %r9, %r9
    je .l840_5
    xorl %ecx, %ecx
.l840_5:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %r8d, %ecx
    shrl %ecx
    cmpl $2, %r8d
    movl %ecx, %r8d
    jae .l840_4
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l840_6
    xorl %eax, %eax
    jmp .l840_7
.l840_3:
    movl $32, %edx
    movq %rsi, %r8
.l840_8:
    movl %edx, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %edx, %ecx
    testq %r9, %r9
    je .l840_9
    xorl %ecx, %ecx
.l840_9:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l840_8
    cmpq $1, %r8
    adcl $64, %eax
.l840_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l840_10
    shlq %cl, %rsi
    movq %rsi, %rdi
    xorl %esi, %esi
    jmp .l840_7
.l840_10:
    shldq %cl, %rsi, %rdi
    shlq %cl, %rsi
.l840_7:
    movl $16, %edx
    subl %eax, %edx
.l840_1:
    cmpl $16382, %edx
    jg .l840_11
.l840_2:
    testq %rdi, %rdi
    je .l840_12
    movl $16, %edi
    callq __lasm_flag
.l840_12:
    xorl %ebx, %ebx
    jmp .l840_13
.l840_11:
    movb $62, %cl
    subb %dl, %cl
    movq %rdi, %rax
    shrq %cl, %rax
    xorl %ebx, %ebx
    cmpl $16447, %edx
    cmovbq %rax, %rbx
    testq %r14, %r14
    js .l840_14
    addl $-16383, %edx
    cmpl $32, %edx
    jae .l840_14
    addq %rdi, %rdi
    movl %edx, %ecx
    shlq %cl, %rdi
    orq %rsi, %rdi
    je .l840_13
    movl $16, %edi
    callq __lasm_flag
    jmp .l840_13
.l840_14:
    movl $1, %edi
    callq __lasm_flag
    xorl %eax, %eax
    testq %r14, %r14
    movl $4294967295, %ebx
    cmovsq %rax, %rbx
.l840_13:
    movl %ebx, %eax
    addq $24, %rsp
    popq %rbx
    popq %r14
    retq

__fixunstfdi:
    pushq %rbx
    subq $16, %rsp
    movaps %xmm0, (%rsp)
    movq (%rsp), %rsi
    movq 8(%rsp), %rdi
    movq %rdi, %rdx
    shrq $48, %rdx
    andl $32767, %edx
    je .l841_0
    movq %rdi, %r8
    shldq $15, %rsi, %r8
    btsq $63, %r8
    shlq $15, %rsi
    jmp .l841_1
.l841_0:
    movabsq $281474976710655, %r8
    andq %rdi, %r8
    movq %r8, %rax
    orq %rsi, %rax
    je .l841_2
    xorl %eax, %eax
    testq %r8, %r8
    je .l841_3
    movl $32, %r9d
    movq %r8, %rdx
.l841_4:
    movl %r9d, %ecx
    negb %cl
    movq %rdx, %r10
    shrq %cl, %r10
    movl %r9d, %ecx
    testq %r10, %r10
    je .l841_5
    xorl %ecx, %ecx
.l841_5:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l841_4
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l841_6
    xorl %eax, %eax
    jmp .l841_7
.l841_3:
    movl $32, %edx
    movq %rsi, %r9
.l841_8:
    movl %edx, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %edx, %ecx
    testq %r10, %r10
    je .l841_9
    xorl %ecx, %ecx
.l841_9:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l841_8
    cmpq $1, %r9
    adcl $64, %eax
.l841_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l841_10
    shlq %cl, %rsi
    movq %rsi, %r8
    xorl %esi, %esi
    jmp .l841_7
.l841_10:
    shldq %cl, %rsi, %r8
    shlq %cl, %rsi
.l841_7:
    movl $16, %edx
    subl %eax, %edx
.l841_1:
    cmpl $16382, %edx
    jg .l841_11
.l841_2:
    testq %r8, %r8
    je .l841_12
    movl $16, %edi
    callq __lasm_flag
.l841_12:
    xorl %ebx, %ebx
    jmp .l841_13
.l841_11:
    movb $62, %cl
    subb %dl, %cl
    movq %r8, %rax
    shrq %cl, %rax
    xorl %ebx, %ebx
    cmpl $16447, %edx
    cmovbq %rax, %rbx
    testq %rdi, %rdi
    js .l841_14
    addl $-16383, %edx
    cmpl $64, %edx
    jae .l841_14
    addq %r8, %r8
    movl %edx, %ecx
    shlq %cl, %r8
    orq %rsi, %r8
    je .l841_13
    movl $16, %edi
    callq __lasm_flag
    jmp .l841_13
.l841_14:
    xorl %ebx, %ebx
    testq %rdi, %rdi
    setns %bl
    movl $1, %edi
    callq __lasm_flag
    negq %rbx
.l841_13:
    movq %rbx, %rax
    addq $16, %rsp
    popq %rbx
    retq

__floatuntitf:
    movq %rsi, %rcx
    orq %rdi, %rcx
    je .l842_0
    movq %rsi, %rdx
    movq %rdi, %rax
    xorl %edi, %edi
    testq %rsi, %rsi
    je .l842_1
    movl $32, %r8d
    movq %rdx, %rsi
.l842_2:
    movl %r8d, %ecx
    negb %cl
    movq %rsi, %r9
    shrq %cl, %r9
    movl %r8d, %ecx
    testq %r9, %r9
    je .l842_3
    xorl %ecx, %ecx
.l842_3:
    shlq %cl, %rsi
    addl %ecx, %edi
    movl %r8d, %ecx
    shrl %ecx
    cmpl $2, %r8d
    movl %ecx, %r8d
    jae .l842_2
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %edi
    jne .l842_4
    movl $16510, %esi
    jmp .l842_5
.l842_0:
    xorps %xmm0, %xmm0
    retq
.l842_1:
    movl $32, %esi
    movq %rax, %r8
.l842_6:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l842_7
    xorl %ecx, %ecx
.l842_7:
    shlq %cl, %r8
    addl %ecx, %edi
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l842_6
    cmpq $1, %r8
    adcl $64, %edi
.l842_4:
    movl $16510, %esi
    subl %edi, %esi
    cmpl $64, %edi
    jl .l842_8
    movl %edi, %ecx
    shlq %cl, %rax
    movq %rax, %rdx
    xorl %eax, %eax
    jmp .l842_5
.l842_8:
    movl %edi, %ecx
    shldq %cl, %rax, %rdx
    shlq %cl, %rax
.l842_5:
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
    je .l843_0
    xorl %r8d, %r8d
    testq %rdx, %rdx
    je .l843_1
    movl $32, %r9d
    movq %rdx, %rsi
.l843_2:
    movl %r9d, %ecx
    negb %cl
    movq %rsi, %r10
    shrq %cl, %r10
    movl %r9d, %ecx
    testq %r10, %r10
    je .l843_3
    xorl %ecx, %ecx
.l843_3:
    shlq %cl, %rsi
    addl %ecx, %r8d
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l843_2
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %r8d
    jne .l843_4
    movl $16510, %esi
    jmp .l843_5
.l843_0:
    movq %rdi, -16(%rsp)
    movq $0, -24(%rsp)
    movaps -24(%rsp), %xmm0
    retq
.l843_1:
    movl $32, %esi
    movq %rax, %r9
.l843_6:
    movl %esi, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %esi, %ecx
    testq %r10, %r10
    je .l843_7
    xorl %ecx, %ecx
.l843_7:
    shlq %cl, %r9
    addl %ecx, %r8d
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l843_6
    cmpq $1, %r9
    adcl $64, %r8d
.l843_4:
    movl $16510, %esi
    subl %r8d, %esi
    cmpl $64, %r8d
    jl .l843_8
    movl %r8d, %ecx
    shlq %cl, %rax
    movq %rax, %rdx
    xorl %eax, %eax
    jmp .l843_5
.l843_8:
    movl %r8d, %ecx
    shldq %cl, %rax, %rdx
    shlq %cl, %rax
.l843_5:
    movq %rax, %rcx
    jmp __lasm_quad_pack

__fixtfti:
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $16, %rsp
    movabsq $-9223372036854775808, %rbx
    movaps %xmm0, (%rsp)
    movq (%rsp), %r15
    movq 8(%rsp), %r14
    movq %r14, %r13
    shrq $48, %r13
    andl $32767, %r13d
    je .l844_0
    movq %r14, %r12
    shldq $15, %r15, %r12
    orq %rbx, %r12
    shlq $15, %r15
    jmp .l844_1
.l844_0:
    movabsq $281474976710655, %r12
    andq %r14, %r12
    movq %r12, %rax
    orq %r15, %rax
    je .l844_2
    xorl %eax, %eax
    testq %r12, %r12
    je .l844_3
    movl $32, %esi
    movq %r12, %rdx
.l844_4:
    movl %esi, %ecx
    negb %cl
    movq %rdx, %rdi
    shrq %cl, %rdi
    movl %esi, %ecx
    testq %rdi, %rdi
    je .l844_5
    xorl %ecx, %ecx
.l844_5:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $2, %esi
    movl %ecx, %esi
    jae .l844_4
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l844_6
    xorl %eax, %eax
    jmp .l844_7
.l844_3:
    movl $32, %edx
    movq %r15, %rsi
.l844_8:
    movl %edx, %ecx
    negb %cl
    movq %rsi, %rdi
    shrq %cl, %rdi
    movl %edx, %ecx
    testq %rdi, %rdi
    je .l844_9
    xorl %ecx, %ecx
.l844_9:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l844_8
    cmpq $1, %rsi
    adcl $64, %eax
.l844_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l844_10
    shlq %cl, %r15
    movq %r15, %r12
    xorl %r15d, %r15d
    jmp .l844_7
.l844_10:
    shldq %cl, %r15, %r12
    shlq %cl, %r15
.l844_7:
    movl $16, %r13d
    subl %eax, %r13d
.l844_1:
    cmpl $16382, %r13d
    jg .l844_11
.l844_2:
    testq %r12, %r12
    je .l844_12
    movl $16, %edi
    callq __lasm_flag
.l844_12:
    xorl %eax, %eax
    xorl %edx, %edx
    jmp .l844_13
.l844_11:
    leal -16383(%r13), %ecx
    cmpl $127, %ecx
    jae .l844_14
    movq %r12, %rax
    shldq $1, %r15, %rax
    leaq (%r15,%r15), %rdx
    shldq %cl, %rdx, %rax
    shlq %cl, %rdx
    xorl %esi, %esi
    testb $64, %cl
    cmovneq %rdx, %rax
    cmoveq %rdx, %rsi
    orq %rax, %rsi
    je .l844_15
    movl $16, %edi
    callq __lasm_flag
.l844_15:
    movb $126, %cl
    subb %r13b, %cl
    shrdq %cl, %r12, %r15
    shrq %cl, %r12
    xorl %edx, %edx
    testb $64, %cl
    cmovneq %r12, %r15
    cmovneq %rdx, %r12
    movq %r15, %rax
    negq %rax
    sbbq %r12, %rdx
    testq %rbx, %r14
    cmoveq %r15, %rax
    cmoveq %r12, %rdx
    jmp .l844_13
.l844_14:
    testq %rbx, %r14
    je .l844_16
    cmpl $127, %ecx
    jne .l844_16
    btcq $63, %r12
    orq %r12, %r15
    je .l844_17
.l844_16:
    movl $1, %edi
    callq __lasm_flag
.l844_17:
    leaq -1(%rbx), %rdx
    xorl %eax, %eax
    testq %rbx, %r14
    sete %al
    cmovneq %rbx, %rdx
    negq %rax
.l844_13:
    addq $16, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    retq

__fixunstfti:
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $16, %rsp
    movaps %xmm0, (%rsp)
    movq (%rsp), %rbx
    movq 8(%rsp), %rdx
    movq %rdx, %r15
    shrq $48, %r15
    andl $32767, %r15d
    je .l845_0
    movq %rdx, %r14
    shldq $15, %rbx, %r14
    btsq $63, %r14
    shlq $15, %rbx
    jmp .l845_1
.l845_0:
    movabsq $281474976710655, %r14
    andq %rdx, %r14
    movq %r14, %rax
    orq %rbx, %rax
    je .l845_2
    xorl %eax, %eax
    testq %r14, %r14
    je .l845_3
    movl $32, %edi
    movq %r14, %rsi
.l845_4:
    movl %edi, %ecx
    negb %cl
    movq %rsi, %r8
    shrq %cl, %r8
    movl %edi, %ecx
    testq %r8, %r8
    je .l845_5
    xorl %ecx, %ecx
.l845_5:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %edi, %ecx
    shrl %ecx
    cmpl $2, %edi
    movl %ecx, %edi
    jae .l845_4
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %eax
    jne .l845_6
    xorl %eax, %eax
    jmp .l845_7
.l845_3:
    movl $32, %esi
    movq %rbx, %rdi
.l845_8:
    movl %esi, %ecx
    negb %cl
    movq %rdi, %r8
    shrq %cl, %r8
    movl %esi, %ecx
    testq %r8, %r8
    je .l845_9
    xorl %ecx, %ecx
.l845_9:
    shlq %cl, %rdi
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l845_8
    cmpq $1, %rdi
    adcl $64, %eax
.l845_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l845_10
    shlq %cl, %rbx
    movq %rbx, %r14
    xorl %ebx, %ebx
    jmp .l845_7
.l845_10:
    shldq %cl, %rbx, %r14
    shlq %cl, %rbx
.l845_7:
    movl $16, %r15d
    subl %eax, %r15d
.l845_1:
    cmpl $16382, %r15d
    jg .l845_11
.l845_2:
    testq %r14, %r14
    je .l845_12
    movl $16, %edi
    callq __lasm_flag
.l845_12:
    xorl %ebx, %ebx
    xorl %edx, %edx
    jmp .l845_13
.l845_11:
    testq %rdx, %rdx
    js .l845_14
    leal -16383(%r15), %ecx
    cmpl $128, %ecx
    jae .l845_14
    movq %r14, %rax
    shldq $1, %rbx, %rax
    leaq (%rbx,%rbx), %rdx
    shldq %cl, %rdx, %rax
    shlq %cl, %rdx
    xorl %esi, %esi
    testb $64, %cl
    cmovneq %rdx, %rax
    cmoveq %rdx, %rsi
    orq %rax, %rsi
    je .l845_15
    movl $16, %edi
    callq __lasm_flag
.l845_15:
    movb $126, %cl
    subb %r15b, %cl
    shrdq %cl, %r14, %rbx
    shrq %cl, %r14
    xorl %edx, %edx
    testb $64, %cl
    cmovneq %r14, %rbx
    cmoveq %r14, %rdx
    jmp .l845_13
.l845_14:
    xorl %ebx, %ebx
    testq %rdx, %rdx
    setns %bl
    movl $1, %edi
    callq __lasm_flag
    negq %rbx
    movq %rbx, %rdx
.l845_13:
    movq %rbx, %rax
    addq $16, %rsp
    popq %rbx
    popq %r14
    popq %r15
    retq

__extendxftf2:
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $32, %rsp
    movl 72(%rsp), %esi
    movq 64(%rsp), %rbx
    movl %esi, %r14d
    shrl $15, %r14d
    shlq $63, %r14
    movl $32767, %eax
    andl %eax, %esi
    cmpl %eax, %esi
    jne .l846_0
    leaq (%rbx,%rbx), %r15
    testq %r15, %r15
    jle .l846_1
    movl $1, %edi
    callq __lasm_flag
.l846_1:
    movq %r15, %rax
    shrq $16, %rax
    xorl %ecx, %ecx
    testq %r15, %r15
    setne %cl
    shlq $47, %rcx
    orq %r14, %rax
    movabsq $9223090561878065152, %rdx
    orq %rax, %rdx
    orq %rcx, %rdx
    shlq $49, %rbx
    movq %rbx, (%rsp)
    movq %rdx, 8(%rsp)
    movaps (%rsp), %xmm0
    jmp .l846_2
.l846_0:
    cmpl $1, %esi
    adcl $0, %esi
    testq %rbx, %rbx
    je .l846_3
    xorl %eax, %eax
    movl $32, %edx
    movq %rbx, %rdi
.l846_4:
    movl %edx, %ecx
    negb %cl
    movq %rdi, %r8
    shrq %cl, %r8
    movl %edx, %ecx
    testq %r8, %r8
    je .l846_5
    xorl %ecx, %ecx
.l846_5:
    shlq %cl, %rdi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l846_4
    cmpq $1, %rdi
    adcl $0, %eax
    subl %eax, %esi
    testl %eax, %eax
    je .l846_6
    cmpl $63, %eax
    jbe .l846_7
    xorl %ebx, %ebx
    jmp .l846_6
.l846_3:
    movq %r14, 24(%rsp)
    movq $0, 16(%rsp)
    movaps 16(%rsp), %xmm0
.l846_2:
    addq $32, %rsp
    popq %rbx
    popq %r14
    popq %r15
    retq
.l846_7:
    movl %eax, %ecx
    shlq %cl, %rbx
.l846_6:
    movq %r14, %rdi
    movq %rbx, %rdx
    xorl %ecx, %ecx
    addq $32, %rsp
    popq %rbx
    popq %r14
    popq %r15
    jmp __lasm_quad_pack

__trunctfxf2:
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    subq $40, %rsp
    movabsq $-9223372036854775808, %rbx
    movabsq $9223090561878065152, %r12
    movaps %xmm0, 16(%rsp)
    movq 16(%rsp), %r15
    movq 24(%rsp), %r14
    leaq -1(%rbx), %rax
    andq %r14, %rax
    cmpq %r12, %rax
    seta %al
    sete %cl
    testq %r15, %r15
    setne %bpl
    andb %cl, %bpl
    orb %al, %bpl
    btq $47, %r14
    jb .l847_0
    testb %bpl, %bpl
    je .l847_0
    movl $1, %edi
    callq __lasm_flag
.l847_0:
    movq %r14, %r13
    shrq $48, %r13
    movq %r14, %rax
    notq %rax
    testq %rax, %r12
    jne .l847_1
    testb %bpl, %bpl
    je .l847_2
    shldq $15, %r15, %r14
    movabsq $-4611686018427387904, %rbx
    orq %r14, %rbx
    jmp .l847_2
.l847_1:
    movl %r13d, %ebp
    andl $32768, %ebp
    andl $32767, %r13d
    je .l847_3
    shldq $15, %r15, %r14
    orq %rbx, %r14
    shlq $15, %r15
    jmp .l847_4
.l847_3:
    movabsq $281474976710655, %rax
    andq %rax, %r14
    movq %r14, %rax
    orq %r15, %rax
    je .l847_5
    xorl %eax, %eax
    testq %r14, %r14
    je .l847_6
    movl $32, %esi
    movq %r14, %rdx
.l847_7:
    movl %esi, %ecx
    negb %cl
    movq %rdx, %rdi
    shrq %cl, %rdi
    movl %esi, %ecx
    testq %rdi, %rdi
    je .l847_8
    xorl %ecx, %ecx
.l847_8:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $2, %esi
    movl %ecx, %esi
    jae .l847_7
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l847_9
    xorl %eax, %eax
    jmp .l847_10
.l847_5:
    xorl %r13d, %r13d
    jmp .l847_4
.l847_6:
    movl $32, %edx
    movq %r15, %rsi
.l847_11:
    movl %edx, %ecx
    negb %cl
    movq %rsi, %rdi
    shrq %cl, %rdi
    movl %edx, %ecx
    testq %rdi, %rdi
    je .l847_12
    xorl %ecx, %ecx
.l847_12:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l847_11
    cmpq $1, %rsi
    adcl $64, %eax
.l847_9:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l847_13
    shlq %cl, %r15
    movq %r15, %r14
    xorl %r15d, %r15d
    jmp .l847_10
.l847_13:
    shldq %cl, %r15, %r14
    shlq %cl, %r15
.l847_10:
    movl $16, %r13d
    subl %eax, %r13d
.l847_4:
    callq __lasm_rounding
    testl %eax, %eax
    je .l847_14
    cmpl $3, %eax
    jne .l847_15
    movl $-1, %r12d
    jmp .l847_16
.l847_14:
    xorl %r12d, %r12d
    testl %r13d, %r13d
    setle %cl
    jne .l847_17
    cmpq $-1, %r14
    jne .l847_17
    xorl %r12d, %r12d
    movl $1, %eax
    cmpq %rbx, %r15
    jbe .l847_18
    xorl %edx, %edx
    jmp .l847_19
.l847_15:
    cmpl $1, %eax
    sete %al
    testw %bp, %bp
    setne %cl
    xorb %al, %cl
    movzbl %cl, %r12d
    negl %r12d
    orl $1, %r12d
.l847_16:
    testl %r13d, %r13d
    setle %cl
    jne .l847_17
    cmpq $-1, %r14
    jne .l847_17
    testl %r12d, %r12d
    setle %al
    testq %r15, %r15
    sete %dl
    orb %al, %dl
    movzbl %dl, %edx
    movl $1, %eax
    testb %cl, %cl
    jne .l847_19
    movq $-1, %r14
    xorl %esi, %esi
    jmp .l847_20
.l847_17:
    xorl %edx, %edx
    testb %cl, %cl
    je .l847_21
    leal -1(%r13), %eax
    negl %eax
    movl $128, %ecx
    cmpl %ecx, %eax
    cmovgel %ecx, %eax
    xorl %esi, %esi
    movl %r13d, %ecx
    movl $1, %edx
    decl %ecx
    je .l847_22
    cmpl $-127, %r13d
    jg .l847_23
    xorl %eax, %eax
    orq %r14, %r15
    setne %al
    xorl %r14d, %r14d
    xorl %esi, %esi
    jmp .l847_24
.l847_21:
    movl %r13d, %esi
.l847_22:
    movq %r15, %rax
    jmp .l847_24
.l847_18:
    setne %cl
    movzbl %cl, %edx
    jmp .l847_19
.l847_23:
    movl $1, %edx
    cmpl $-63, %r13d
    jg .l847_19
    movl %eax, %ecx
    negb %cl
    movq %r14, %rdx
    shlq %cl, %rdx
    xorl %esi, %esi
    cmpl $-63, %r13d
    cmoveq %rsi, %rdx
    movl %eax, %ecx
    shrq %cl, %r14
    xorl %eax, %eax
    orq %r15, %rdx
    setne %al
    orq %r14, %rax
    movl $1, %edx
    xorl %r14d, %r14d
    jmp .l847_24
.l847_19:
    movq %r14, %rdi
    movl %eax, %ecx
    shrq %cl, %rdi
    movq %r15, %rsi
    shrdq %cl, %r14, %rsi
    negb %al
    movl %eax, %ecx
    shlq %cl, %r15
    xorl %eax, %eax
    testq %r15, %r15
    setne %al
    orq %rsi, %rax
    xorl %esi, %esi
    movq %rdi, %r14
.l847_24:
    testl %r12d, %r12d
    je .l847_25
    movq %rax, %r15
.l847_20:
    testq %r15, %r15
    je .l847_26
    movl $1, %ecx
    movq %r15, %rax
    testl %r12d, %r12d
    jg .l847_27
    jmp .l847_28
.l847_25:
    xorl %ecx, %ecx
    cmpq %rbx, %rax
    jbe .l847_29
    movq %rax, %r15
    jmp .l847_27
.l847_26:
    movq %r15, %rax
    jmp .l847_28
.l847_29:
    xorl %ecx, %ecx
    testb $1, %r14b
    je .l847_30
    movq %rbx, %r15
    movl $0, %r12d
    cmpq %rbx, %rax
    jne .l847_28
.l847_27:
    movq %r14, %rax
    addq $1, %rax
    adcl $0, %esi
    addq $1, %r14
    cmoveq %rbx, %r14
    movq %r15, %rax
    movl %ecx, %r12d
.l847_28:
    testl %esi, %esi
    jne .l847_31
    movl $1, %r15d
    testq %r14, %r14
    js .l847_32
.l847_31:
    movl %esi, %r15d
    cmpl $32767, %esi
    jl .l847_32
    movl $20, %edi
    callq __lasm_flag
    movl %r12d, %r15d
    sarl $31, %r15d
    addl $32767, %r15d
    testl %r12d, %r12d
    movq $-1, %rax
    cmovsq %rax, %rbx
    movq %rbx, %r14
    jmp .l847_33
.l847_32:
    testq %rax, %rax
    je .l847_33
    leal 16(,%rdx,8), %edi
    callq __lasm_flag
.l847_33:
    orl %r15d, %ebp
    movzwl %bp, %r13d
    movq %r14, %rbx
.l847_2:
    movq %rbx, (%rsp)
    movw %r13w, 8(%rsp)
    fldt (%rsp)
    addq $40, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l847_30:
    xorl %r12d, %r12d
    jmp .l847_28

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
    subq $11800, %rsp
    movq %r8, %r14
    movl %ecx, 12(%rsp)
    movl %edx, %ebx
    movl $.l121_0, %ecx
    cmpl $0, 20(%rsi)
    jne .l121_1
    movl $.l121_2, %ecx
    testb $2, 12(%rsp)
    jne .l121_1
    testb $4, 12(%rsp)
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
    movl 12(%rsp), %esi
    testb $32, %sil
    cmovneq %rdx, %r9
    movq $3, (%rsp)
    movq %r14, %rdx
    xorl %r8d, %r8d
    callq __lasm_field
    jmp .l121_10
.l121_5:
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
    jne .l121_11
    cmpq $1, %r15
    adcq $0, %r15
    cmpl %r15d, %r13d
    jle .l121_12
    testl %r15d, %r15d
    js .l121_13
    movl %r15d, %edx
    movb 96(%rsp,%rdx), %dil
    xorl %ecx, %ecx
    cmpb $54, %dil
    setge %sil
    cmpb $53, %dil
    jne .l121_14
    testl %r15d, %r15d
    je .l121_15
    movzbl 95(%rsp,%rdx), %ecx
    andl $1, %ecx
    jmp .l121_16
.l121_11:
    movl 28(%rsp), %r10d
    cmpl $101, %ebx
    je .l121_17
    cmpb $48, %al
    jne .l121_17
    xorl %eax, %eax
    movq %rax, 32(%rsp)
    jmp .l121_18
.l121_17:
    leaq 1(%r15), %rcx
    movslq %r10d, %rdx
    addq %r15, %rdx
    cmpl $101, %ebx
    cmoveq %rcx, %rdx
    movslq %r13d, %rsi
    cmpq %rsi, %rdx
    cmovgeq %rsi, %rdx
    cmpl %edx, %r13d
    jle .l121_19
    testl %edx, %edx
    js .l121_20
    movl %edx, %edi
    movb 96(%rsp,%rdi), %r9b
    xorl %esi, %esi
    cmpb $54, %r9b
    setge %r8b
    cmpb $53, %r9b
    jne .l121_21
    testl %edx, %edx
    je .l121_22
    movzbl 95(%rsp,%rdi), %esi
    andl $1, %esi
    jmp .l121_23
.l121_19:
    movl %r13d, %edx
    jmp .l121_24
.l121_13:
    movb $48, 96(%rsp)
    xorl %r13d, %r13d
    jmp .l121_12
.l121_14:
    movb %sil, %cl
    jmp .l121_25
.l121_20:
    movb $48, 96(%rsp)
    xorl %edx, %edx
    jmp .l121_24
.l121_21:
    movb %r8b, %sil
    jmp .l121_26
.l121_15:
    xorl %ecx, %ecx
.l121_16:
    leal 1(%r15), %edx
    cmpl %r13d, %edx
    jge .l121_25
    testl %ecx, %ecx
    jne .l121_25
    movl %edx, %ecx
    addq %rsp, %rcx
    addq $96, %rcx
    leal 2(%r15), %edx
.l121_27:
    movb (%rcx), %sil
    cmpl %edx, %r13d
    jle .l121_28
    incq %rcx
    incl %edx
    cmpb $48, %sil
    je .l121_27
.l121_28:
    xorl %ecx, %ecx
    cmpb $48, %sil
    setne %cl
.l121_25:
    movl %r15d, %r13d
    testl %ecx, %ecx
    je .l121_12
    testl %r15d, %r15d
    je .l121_29
    movl %r15d, %ecx
    decq %rcx
.l121_30:
    movb 96(%rsp,%rcx), %dl
    cmpb $57, %dl
    jne .l121_31
    movb $48, 96(%rsp,%rcx)
    movq %rcx, %rdx
    decq %rdx
    testl %ecx, %ecx
    movq %rdx, %rcx
    jne .l121_30
    movb $49, 96(%rsp)
    testl %r15d, %r15d
    je .l121_32
    cmpl $2, %r15d
    movl $1, %ecx
    cmovgel %r15d, %ecx
    xorl %edx, %edx
.l121_33:
    movb $48, 97(%rsp,%rdx)
    incq %rdx
    cmpq %rdx, %rcx
    jne .l121_33
    jmp .l121_32
.l121_29:
    movb $49, 96(%rsp)
.l121_32:
    incl 28(%rsp)
    leal 1(%r15), %r13d
    jmp .l121_12
.l121_31:
    incb %dl
    movb %dl, 96(%rsp,%rcx)
    movl %r15d, %r13d
.l121_12:
    movslq %r13d, %r13
    cmpq %r13, %r15
    cmovll %r15d, %r13d
    testb $8, 12(%rsp)
    jne .l121_34
    cmpl $2, %r13d
    jl .l121_34
    movl %r13d, %r13d
.l121_35:
    cmpb $48, 95(%rsp,%r13)
    jne .l121_34
    decq %r13
    leaq 1(%r13), %rcx
    cmpq $2, %rcx
    ja .l121_35
    movl $1, %r13d
.l121_34:
    testb $8, 12(%rsp)
    movslq %r13d, %rcx
    cmovneq %r15, %rcx
    movslq 28(%rsp), %r10
    cmpq $-3, %r10
    jl .l121_36
    cmpq %r10, %r15
    jge .l121_37
.l121_36:
    decq %rcx
    movq %rcx, %r15
    jmp .l121_38
.l121_37:
    xorl %edx, %edx
    subq %r10, %rcx
    movl $0, %eax
    movq %rax, 32(%rsp)
    cmovleq %rdx, %rcx
    movq %rcx, %r15
    jmp .l121_18
.l121_22:
    xorl %esi, %esi
.l121_23:
    leal 1(%rdx), %edi
    cmpl %r13d, %edi
    jge .l121_26
    testl %esi, %esi
    jne .l121_26
    movl %edi, %esi
    addq %rsp, %rsi
    addq $96, %rsi
    leal 2(%rdx), %edi
.l121_39:
    movb (%rsi), %r8b
    cmpl %edi, %r13d
    jle .l121_40
    incq %rsi
    incl %edi
    cmpb $48, %r8b
    je .l121_39
.l121_40:
    xorl %esi, %esi
    cmpb $48, %r8b
    setne %sil
.l121_26:
    testl %esi, %esi
    je .l121_24
    testl %edx, %edx
    je .l121_41
    movl %edx, %esi
    decq %rsi
.l121_42:
    movb 96(%rsp,%rsi), %dil
    cmpb $57, %dil
    jne .l121_43
    movb $48, 96(%rsp,%rsi)
    movq %rsi, %rdi
    decq %rdi
    testl %esi, %esi
    movq %rdi, %rsi
    jne .l121_42
    movb $49, 96(%rsp)
    testl %edx, %edx
    je .l121_44
    cmpl $2, %edx
    movl $1, %esi
    cmovgel %edx, %esi
    xorl %edi, %edi
.l121_45:
    movb $48, 97(%rsp,%rdi)
    incq %rdi
    cmpq %rdi, %rsi
    jne .l121_45
    jmp .l121_44
.l121_41:
    movb $49, 96(%rsp)
.l121_44:
    incl %r10d
    incl %edx
    jmp .l121_24
.l121_43:
    incb %dil
    movb %dil, 96(%rsp,%rsi)
.l121_24:
    cmpl $101, %ebx
    jne .l121_46
    movslq %edx, %r13
    cmpq %r13, %rcx
    cmovll %ecx, %r13d
.l121_38:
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
.l121_47:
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
    je .l121_47
    addl $-10, %esi
    cmpl $-19, %esi
    jb .l121_47
    movl $2, %eax
.l121_48:
    movb 65(%rsp,%rcx), %dl
    movb %dl, 58(%rsp,%rax)
    incq %rax
    decq %rcx
    jne .l121_48
    movl %eax, %eax
    movq %rax, 32(%rsp)
    movl $1, %r10d
.l121_18:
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
    jne .l121_49
    movq 48(%rsp), %rdx
    subq 40(%rsp), %rdx
    movq 16(%rsp), %rdi
    movl $32, %esi
    callq __lasm_repeat
.l121_49:
    movq %r14, %rdi
    callq strlen
    movq 16(%rsp), %rdi
    movq %r14, %rsi
    movq %rax, %rdx
    callq __lasm_put
    cmpl $16, %ebx
    jne .l121_50
    movq 48(%rsp), %rdx
    subq 40(%rsp), %rdx
    movq 16(%rsp), %rdi
    movl $48, %esi
    callq __lasm_repeat
.l121_50:
    movq 72(%rsp), %rbx
    testl %ebx, %ebx
    movq 32(%rsp), %r14
    jle .l121_51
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
    jmp .l121_52
.l121_51:
    movl $.l121_53, %esi
    movl $1, %edx
    movq 16(%rsp), %r12
    movq %r12, %rdi
    callq __lasm_put
.l121_52:
    testb %bpl, %bpl
    je .l121_54
    movl $.l121_55, %esi
    movl $1, %edx
    movq %r12, %rdi
    callq __lasm_put
.l121_54:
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
    je .l121_10
    movq 48(%rsp), %rdx
    subq 40(%rsp), %rdx
    movq %r12, %rdi
    movl $32, %esi
    callq __lasm_repeat
.l121_10:
    addq $11800, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l121_46:
    xorl %eax, %eax
    movq %rax, 32(%rsp)
    movl %edx, %r13d
    jmp .l121_18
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
.l121_53:
    .asciz "0"
.l121_55:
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
    movl $.l122_0, %edi
    movl $.l122_1, %edx
    cmoveq %rdi, %rdx
    movl $0, 12(%rsp)
    movl 20(%rsi), %r10d
    movl %r13d, %edi
    andl $6, %edi
    orl %r10d, %edi
    je .l122_2
    testb $2, %r13b
    movl $32, %edi
    movl $43, %r9d
    cmovel %edi, %r9d
    testl %r10d, %r10d
    movl $45, %edi
    cmovel %r9d, %edi
    movb %dil, 12(%rsp)
    movl $1, %edi
    jmp .l122_3
.l122_2:
    xorl %edi, %edi
.l122_3:
    movl %edi, %r10d
    leaq 12(%rsp), %rdi
    movb $48, (%r10,%rdi)
    movl %eax, %r9d
    xorb $120, %r9b
    movb %r9b, 1(%r10,%rdi)
    movl 8(%rsi), %edi
    testl %edi, %edi
    movq %rcx, 24(%rsp)
    jne .l122_4
    cmpl $-16445, 16(%rsi)
    jl .l122_4
    cmpl $0, 4(%rsi)
    js .l122_5
.l122_4:
    orl 12(%rsi), %edi
    movl $52, %ecx
    movl $112, %r9d
    cmovel %ecx, %r9d
.l122_6:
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
.l122_7:
    xorl %edi, %edi
    cmpl $0, (%rsi,%rcx,4)
    setne %dil
    orl %edi, %r11d
    incq %rcx
    cmpq $4, %rcx
    jne .l122_7
    movl %r9d, %edi
    shrl $2, %edi
    leal -4(%r9), %r15d
    xorl %r12d, %r12d
.l122_8:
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
    jne .l122_8
    testq %r8, %r8
    js .l122_9
    cmpq %r8, %rdi
    jbe .l122_10
    testl %r8d, %r8d
    je .l122_11
    leal -1(%r8), %ecx
    movzbl 48(%rsp,%rcx), %ebx
.l122_11:
    andl $1, %ebx
    movb 48(%rsp,%r8), %r15b
    leal 1(%r8), %r12d
    xorl %ecx, %ecx
    cmpl %edi, %r12d
    jge .l122_12
    movq %r14, 16(%rsp)
    movl %r13d, %r14d
    movl %r12d, %r13d
    addq %rsp, %r13
    addq $48, %r13
.l122_13:
    movzbl (%r13), %ebp
    orl %ebp, %ecx
    incq %r13
    incl %r12d
    cmpl %r12d, %edi
    jg .l122_13
    testl %ecx, %ecx
    setne %cl
    movl %r14d, %r13d
    movq 16(%rsp), %r14
.l122_12:
    cmpb $8, %r15b
    ja .l122_14
    testl %ebx, %ebx
    setne %dil
    cmpb $8, %r15b
    jne .l122_15
    orb %dil, %cl
    je .l122_15
.l122_14:
    testl %r8d, %r8d
    je .l122_16
    movl %r8d, %ecx
.l122_17:
    movb 47(%rsp,%rcx), %dil
    cmpb $15, %dil
    jne .l122_18
    movb $0, 47(%rsp,%rcx)
    decq %rcx
    jne .l122_17
.l122_16:
    incl %r10d
    jmp .l122_15
.l122_9:
    movq %rdi, %rcx
.l122_19:
    subq $1, %rcx
    jb .l122_20
    cmpb $0, 47(%rsp,%rdi)
    movq %rcx, %rdi
    je .l122_19
    incl %ecx
    movl %ecx, %edi
    jmp .l122_10
.l122_20:
    xorl %edi, %edi
    jmp .l122_10
.l122_18:
    incb %dil
    movb %dil, 47(%rsp,%rcx)
.l122_15:
    movl %r8d, %edi
.l122_10:
    testl %r11d, %r11d
    je .l122_21
    addl 16(%rsi), %r9d
    jmp .l122_22
.l122_21:
    xorl %r9d, %r9d
.l122_22:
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
    jg .l122_23
    movl %r13d, %esi
    andl $8, %esi
    orl %edi, %esi
    je .l122_24
.l122_23:
    movb $46, 81(%rsp)
    movl $2, %ebx
.l122_24:
    testl %edi, %edi
    jle .l122_25
    movl %ebx, %ebx
    movl %edi, %r9d
    leaq (%rsp,%rbx), %r10
    addq $80, %r10
    xorl %esi, %esi
.l122_26:
    movzbl 48(%rsp,%rsi), %r11d
    movb (%rdx,%r11), %r11b
    movb %r11b, (%r10,%rsi)
    incq %rsi
    cmpq %rsi, %r9
    jne .l122_26
    addl %esi, %ebx
.l122_25:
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
.l122_27:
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
    ja .l122_27
    leal 2(%rax), %r15d
    cltq
    addq %rsp, %rax
    addq $41, %rax
    movl $2, %ecx
.l122_28:
    movb (%rax), %dl
    movb %dl, 34(%rsp,%rcx)
    incq %rcx
    decq %rax
    cmpq %rcx, %r15
    jne .l122_28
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
    jne .l122_29
    movq %r14, %rdi
    movl $32, %esi
    movq %rbx, %rdx
    callq __lasm_repeat
.l122_29:
    leaq 12(%rsp), %r13
    movq %r13, %rdi
    callq strlen
    movq %r14, %rdi
    movq %r13, %rsi
    movq %rax, %rdx
    callq __lasm_put
    cmpl $16, %ebp
    jne .l122_30
    movq %r14, %rdi
    movl $48, %esi
    movq %rbx, %rdx
    callq __lasm_repeat
.l122_30:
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
    je .l122_31
    movq %r14, %rdi
    movl $32, %esi
    movq %rbx, %rdx
    callq __lasm_repeat
.l122_31:
    addq $120, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l122_5:
    movl $60, %r9d
    jmp .l122_6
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
    pushq %rbx
    movl %edi, %edx
    xorl %eax, %eax
.l205_0:
    movzbl __lasm_errors(%rax), %ecx
    cmpl %edx, %ecx
    je .l205_1
    addq $53, %rax
    cmpq $1325, %rax
    jne .l205_0
    movl $__lasm_error_text, %ebx
    movl $__lasm_error_text, %edi
    movl $.l205_2, %esi
    xorl %eax, %eax
    callq sprintf
    jmp .l205_3
.l205_1:
    leaq __lasm_errors+1(%rax), %rbx
.l205_3:
    movq %rbx, %rax
    popq %rbx
    retq
    .section .rodata
.l205_2:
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

fchmodat:
    movslq %edi, %rdi
    movl %edx, %edx
    movl $268, %eax
    syscall
    cmpq $-4095, %rax
    jb .l221_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l221_0:
    retq

chmod:
    movq %rdi, %rcx
    movl %esi, %edx
    movl $268, %eax
    movq $-100, %rdi
    movq %rcx, %rsi
    syscall
    cmpq $-4095, %rax
    jb .l222_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l222_0:
    retq

fchmod:
    movslq %edi, %rdi
    movl %esi, %esi
    movl $91, %eax
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l223_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l223_0:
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
    jb .l225_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l225_0:
    retq

ftruncate:
    movslq %edi, %rdi
    movq %rsi, %rdx
    sarq $31, %rdx
    movl $77, %eax
    syscall
    cmpq $-4095, %rax
    jb .l226_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l226_0:
    retq

truncate64:
    movq %rsi, %rdx
    sarq $31, %rdx
    movl $76, %eax
    syscall
    cmpq $-4095, %rax
    jb .l227_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l227_0:
    retq

ftruncate64:
    movslq %edi, %rdi
    movq %rsi, %rdx
    sarq $31, %rdx
    movl $77, %eax
    syscall
    cmpq $-4095, %rax
    jb .l228_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l228_0:
    retq

dup:
    movslq %edi, %rdi
    movl $32, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l229_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l229_0:
    retq

dup3:
    movslq %edi, %rdi
    movslq %esi, %rsi
    movslq %edx, %rdx
    movl $292, %eax
    syscall
    cmpq $-4095, %rax
    jb .l230_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l230_0:
    retq

dup2:
    pushq %rbx
    movl %edi, %ebx
    movslq %edi, %rdi
    cmpl %esi, %ebx
    jne .l231_0
    movl $32, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l231_1
    negl %eax
    movl %eax, __lasm_errno(%rip)
    jmp .l231_2
.l231_0:
    movslq %esi, %rsi
    movl $292, %eax
    xorl %edx, %edx
    syscall
    movq %rax, %rbx
    cmpq $-4095, %rax
    jb .l231_3
    negl %ebx
    movl %ebx, __lasm_errno(%rip)
    movq $-1, %rbx
    jmp .l231_3
.l231_1:
    testl %eax, %eax
    js .l231_2
    movl %eax, %edi
    callq close
    jmp .l231_3
.l231_2:
    movl $-1, %ebx
.l231_3:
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
    jb .l232_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l232_0:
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
    js .l233_0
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
    jmp .l233_1
.l233_0:
    movl $-1, %eax
.l233_1:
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
    movl $.l237_0, %esi
    movl $4096, %ecx
    jmp fstatat
    .section .rodata
.l237_0:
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
    movl $.l240_0, %esi
    movl $4096, %ecx
    jmp fstatat
    .section .rodata
.l240_0:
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
    movl $.l243_0, %esi
    movl $4096, %ecx
    jmp fstatat
    .section .rodata
.l243_0:
    .zero 1
    .balign 4

isatty:
    subq $264, %rsp
    leaq 8(%rsp), %rcx
    movl $.l244_0, %esi
    movl $4096, %edx
    callq __lasm_statx
    movl %eax, %ecx
    xorl %eax, %eax
    testl %ecx, %ecx
    js .l244_1
    movzwl 36(%rsp), %ecx
    andl $61440, %ecx
    movl $1, %eax
    cmpl $8192, %ecx
    je .l244_1
    movl $25, __lasm_errno(%rip)
    xorl %eax, %eax
.l244_1:
    addq $264, %rsp
    retq
    .section .rodata
.l244_0:
    .zero 1
    .balign 4

fdopendir:
    pushq %rbx
    movl %edi, %ebx
    movl $2072, %edi
    callq malloc
    testq %rax, %rax
    je .l245_0
    movl %ebx, (%rax)
    xorl %ecx, %ecx
    movq %rcx, 16(%rax)
    movq %rcx, 4(%rax)
.l245_0:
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
    js .l246_0
    movl %eax, %ebp
    movl $2072, %edi
    callq malloc
    testq %rax, %rax
    je .l246_1
    movq %rax, %rbx
    movl %ebp, (%rax)
    xorl %eax, %eax
    movq %rax, 16(%rbx)
    movq %rax, 4(%rbx)
    jmp .l246_0
.l246_1:
    movl %ebp, %edi
    callq close
    xorl %ebx, %ebx
.l246_0:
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
    jl .l249_0
    movl $0, 4(%r8)
    movslq (%r8), %rdi
    leaq 24(%r8), %rsi
    movl $217, %eax
    movl $2048, %edx
    syscall
    cmpq $-4095, %rax
    jb .l249_1
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movl $-1, 8(%r8)
    jmp .l249_2
.l249_1:
    movl %eax, 8(%r8)
    testl %eax, %eax
    jle .l249_2
    movl 4(%r8), %eax
.l249_0:
    movslq %eax, %rcx
    leaq (%r8,%rcx), %rax
    addq $24, %rax
    movzwl 16(%rax), %edx
    addl %edx, %ecx
    movl %ecx, 4(%r8)
    movq 8(%rax), %rcx
    movq %rcx, 16(%r8)
    retq
.l249_2:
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
    je .l255_0
    movq %rax, %rbp
    movq %rbx, 8(%rsp)
    xorl %r15d, %r15d
    xorl %eax, %eax
    movq %rax, (%rsp)
    xorl %r14d, %r14d
.l255_1:
    movq %rbp, %rdi
    callq readdir64
    testq %rax, %rax
    je .l255_2
    movq %rax, %rbx
    testq %r13, %r13
    je .l255_3
    movq %rbx, %rdi
    callq *%r13
    testl %eax, %eax
    je .l255_1
.l255_3:
    movl %r14d, %eax
    cmpq %rax, %r15
    jne .l255_4
    leal (%r14,%r14), %r12d
    testl %r14d, %r14d
    movl $16, %eax
    cmovel %eax, %r12d
    movslq %r12d, %rsi
    shlq $3, %rsi
    movq (%rsp), %rdi
    callq realloc
    movq %rax, %r14
    jmp .l255_5
.l255_4:
    movq %r14, %r12
    movq (%rsp), %r14
.l255_5:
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
    jmp .l255_1
.l255_2:
    movl (%rbp), %ebx
    movq %rbp, %rdi
    callq free
    movl %ebx, %edi
    callq close
    movq 8(%rsp), %rcx
    testq %rcx, %rcx
    movq (%rsp), %rbx
    je .l255_6
    movl %r15d, %esi
    movl $8, %edx
    movq %rbx, %rdi
    callq qsort
.l255_6:
    movq 16(%rsp), %rax
    movq %rbx, (%rax)
    jmp .l255_7
.l255_0:
    movl $-1, %r15d
.l255_7:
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
    js .l258_0
    movslq %ebp, %rdx
    subq %rdx, %rcx
    cmpq $6, %rcx
    jl .l258_0
    leaq (%rbx,%rcx), %rdx
    leaq (%rbx,%rcx), %rax
    addq $-6, %rax
    movq $-6, %rcx
.l258_1:
    cmpb $88, (%rdx,%rcx)
    jne .l258_2
    incq %rcx
    jne .l258_1
    jmp .l258_0
.l258_2:
    xorl %eax, %eax
.l258_0:
    addq $8, %rsp
    popq %rbx
    popq %rbp
    retq

__lasm_letters:
    imull $1664525, __lasm_name_seed(%rip), %ecx
    addl $1013904223, %ecx
    movl %ecx, __lasm_name_seed(%rip)
    xorl %eax, %eax
.l259_0:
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
    jne .l259_0
    retq

mkostemps:
    pushq %r15
    pushq %r14
    pushq %rbx
    movl %edx, %ebx
    movq %rdi, %r14
    callq __lasm_unique
    testq %rax, %rax
    je .l260_0
    movq %rax, %r15
    orl $194, %ebx
.l260_1:
    movq %r15, %rdi
    callq __lasm_letters
    movl $-100, %edi
    movq %r14, %rsi
    movl %ebx, %edx
    movl $384, %ecx
    callq __lasm_openat
    testl %eax, %eax
    jns .l260_2
    cmpl $17, __lasm_errno(%rip)
    je .l260_1
    jmp .l260_2
.l260_0:
    movl $22, __lasm_errno(%rip)
    movl $-1, %eax
.l260_2:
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
    je .l265_0
    movq %rax, %r14
.l265_1:
    movq %r14, %rdi
    callq __lasm_letters
    movl $258, %eax
    movl $448, %edx
    movq $-100, %rdi
    movq %rbx, %rsi
    syscall
    cmpq $-4095, %rax
    jb .l265_2
    negl %eax
    movl %eax, __lasm_errno(%rip)
    jmp .l265_3
.l265_2:
    testl %eax, %eax
    je .l265_4
    movl __lasm_errno(%rip), %eax
.l265_3:
    cmpl $17, %eax
    je .l265_1
    jmp .l265_5
.l265_0:
    movl $22, __lasm_errno(%rip)
.l265_5:
    xorl %ebx, %ebx
.l265_4:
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
.l266_0:
    movl $.l266_1, %esi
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
    jae .l266_2
    testl %eax, %eax
    je .l266_0
    jmp .l266_3
.l266_2:
    negl %eax
    movl %eax, __lasm_errno(%rip)
.l266_3:
    movq %rbx, %rax
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq
    .section .rodata
    .balign 16
.l266_1:
    .asciz "/tmp/fileXXXXXX"
    .balign 4

tmpfile:
    pushq %rbp
    pushq %rbx
    subq $24, %rsp
    movaps .l267_0(%rip), %xmm0
    movq %rsp, %rdi
    movaps %xmm0, (%rdi)
    xorl %ebx, %ebx
    xorl %esi, %esi
    xorl %edx, %edx
    callq mkostemps
    testl %eax, %eax
    js .l267_1
    movl %eax, %ebp
    movq %rsp, %rdi
    callq unlink
    movl $.l267_2, %esi
    movl %ebp, %edi
    callq fdopen
    movq %rax, %rbx
.l267_1:
    movq %rbx, %rax
    addq $24, %rsp
    popq %rbx
    popq %rbp
    retq
    .section .rodata
    .balign 16
.l267_0:
    .asciz "/tmp/fileXXXXXX"
.l267_2:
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
    jl .l271_0
    movl (%rdi), %eax
.l271_1:
    testl %eax, %eax
    jle .l271_2
    movl %eax, %ecx
    xorl %r8d, %r8d
    xorl %edx, %edx
.l271_3:
    movl 4(%rdi,%r8,4), %r9d
    imulq $1220703125, %r9, %r9
    addq %rdx, %r9
    movl %r9d, 4(%rdi,%r8,4)
    movq %r9, %rdx
    shrq $32, %rdx
    incq %r8
    cmpq %r8, %rcx
    jne .l271_3
    shrq $32, %r9
    je .l271_2
    incl %eax
    movl %eax, (%rdi)
    movl %edx, 4(%rdi,%rcx,4)
.l271_2:
    leal -13(%rsi), %ecx
    cmpl $25, %esi
    movl %ecx, %esi
    jg .l271_1
    jmp .l271_4
.l271_0:
    movl %esi, %ecx
.l271_4:
    testl %ecx, %ecx
    je .l271_5
    movl $1, %eax
.l271_6:
    leal (%rax,%rax,4), %eax
    decl %ecx
    jne .l271_6
    movl %eax, %ecx
    jmp .l271_7
.l271_5:
    movl $1, %ecx
.l271_7:
    movl (%rdi), %eax
    testl %eax, %eax
    jle .l271_8
    xorl %esi, %esi
    xorl %edx, %edx
.l271_9:
    movl 4(%rdi,%rsi,4), %r8d
    imulq %rcx, %r8
    addq %rdx, %r8
    movl %r8d, 4(%rdi,%rsi,4)
    movq %r8, %rdx
    shrq $32, %rdx
    incq %rsi
    cmpq %rsi, %rax
    jne .l271_9
    shrq $32, %r8
    je .l271_8
    leal 1(%rax), %ecx
    movl %ecx, (%rdi)
    movl %edx, 4(%rdi,%rax,4)
.l271_8:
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
    js .l272_0
    andl $-32, %ecx
    movl %esi, %eax
    subl %ecx, %eax
    movl $32, %edx
    subl %eax, %edx
    movslq %r8d, %r10
.l272_1:
    movq %r9, %r11
    movl 4(%rdi,%r9,4), %ebx
    movl %eax, %ecx
    shll %cl, %ebx
    addq $-1, %r9
    setb %cl
    xorl %ebp, %ebp
    testl %eax, %eax
    je .l272_2
    testb %cl, %cl
    je .l272_2
    movl 4(%rdi,%r9,4), %ebp
    movl %edx, %ecx
    shrl %cl, %ebp
.l272_2:
    orl %ebx, %ebp
    leaq (%r11,%r10), %rcx
    movl %ebp, 4(%rdi,%rcx,4)
    testq %r11, %r11
    jg .l272_1
.l272_0:
    cmpl $32, %esi
    jl .l272_3
    movl %r8d, %eax
    xorl %ecx, %ecx
.l272_4:
    movl $0, 4(%rdi,%rcx,4)
    incq %rcx
    cmpq %rcx, %rax
    jne .l272_4
.l272_3:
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
    js .l273_0
    movq %r12, %rdi
    movl %edx, %esi
    jmp .l273_1
.l273_0:
    movl %edx, %esi
    negl %esi
    movq %r15, %rdi
.l273_1:
    movl %edx, %ebx
    callq __lasm_raise
    addl %r13d, %ebx
    movl (%r15), %ecx
    movl (%r12), %eax
    cmpl %eax, %ecx
    cmovgl %ecx, %eax
    movl %ebx, %ebp
.l273_2:
    leal 1(%rcx), %edx
    movl %edx, (%r15)
    movslq %ecx, %rcx
    movl $0, 4(%r15,%rcx,4)
    movl (%r15), %ecx
    cmpl %eax, %ecx
    jle .l273_2
    jmp .l273_3
.l273_4:
    leal 1(%rcx), %edx
    movl %edx, (%r12)
    movslq %ecx, %rcx
    movl $0, 4(%r12,%rcx,4)
.l273_3:
    movl (%r12), %ecx
    cmpl %eax, %ecx
    jle .l273_4
    leal 1(%rax), %ecx
    testl %ecx, %ecx
    movl $1, %edx
    cmovlel %ecx, %edx
    decl %edx
    movl %edx, 4(%rsp)
    leaq -1(%rcx), %rdi
    movl %ecx, %esi
.l273_5:
    cmpl $2, %esi
    jl .l273_6
    movl %edi, %r8d
    shlq $2, %r8
    movl 4(%r15,%r8), %r9d
    decl %esi
    decq %rdi
    cmpl 4(%r12,%r8), %r9d
    je .l273_5
    jmp .l273_7
.l273_6:
    movl 4(%rsp), %esi
.l273_7:
    movslq %esi, %rdi
    movl 4(%r15,%rdi,4), %esi
    movl 4(%r12,%rdi,4), %edi
    testl %eax, %eax
    js .l273_8
    xorl %r8d, %r8d
    xorl %r10d, %r10d
    xorl %r9d, %r9d
.l273_9:
    movl 4(%r15,%r8,4), %r11d
    cmpl %edi, %esi
    jb .l273_10
    movl 4(%r12,%r8,4), %ebx
    movl %r9d, %r9d
    addq %rbx, %r9
    subq %r9, %r11
    movq %r11, %r9
    shrq $63, %r9
.l273_10:
    leal (%r10,%r11,2), %r10d
    movl %r10d, 4(%r15,%r8,4)
    shrl $31, %r11d
    incq %r8
    movl %r11d, %r10d
    cmpq %r8, %rcx
    jne .l273_9
.l273_8:
    cmpl %edi, %esi
    jae .l273_11
    leaq -1(%rcx), %rdi
    movl %ecx, %esi
.l273_12:
    cmpl $2, %esi
    jl .l273_13
    movl %edi, %r8d
    shlq $2, %r8
    movl 4(%r15,%r8), %r9d
    decl %esi
    decq %rdi
    cmpl 4(%r12,%r8), %r9d
    je .l273_12
    jmp .l273_14
.l273_11:
    movl %ebp, %r8d
    jmp .l273_15
.l273_13:
    movl 4(%rsp), %esi
.l273_14:
    testl %eax, %eax
    js .l273_16
    movslq %esi, %rdi
    movl 4(%r15,%rdi,4), %esi
    movl 4(%r12,%rdi,4), %edi
    xorl %r8d, %r8d
    xorl %r10d, %r10d
    xorl %r9d, %r9d
.l273_17:
    movl 4(%r15,%r8,4), %r11d
    cmpl %edi, %esi
    jb .l273_18
    movl 4(%r12,%r8,4), %ebx
    movl %r9d, %r9d
    addq %rbx, %r9
    subq %r9, %r11
    movq %r11, %r9
    shrq $63, %r9
.l273_18:
    leal (%r10,%r11,2), %r10d
    movl %r10d, 4(%r15,%r8,4)
    shrl $31, %r11d
    incq %r8
    movl %r11d, %r10d
    cmpq %r8, %rcx
    jne .l273_17
.l273_16:
    movl %ebp, %r8d
    decl %r8d
.l273_15:
    xorps %xmm0, %xmm0
    movups %xmm0, (%r14)
    movq 8(%rsp), %rdx
    movl 4(%rdx), %r9d
    xorl %esi, %esi
    movl %r8d, %edi
    subl %r9d, %edi
    cmovgel %esi, %edi
    addl (%rdx), %edi
    js .l273_19
    movl %r9d, 16(%rsp)
    movl %r8d, 20(%rsp)
    je .l273_20
    leaq -1(%rcx), %r8
    movl $1, %r10d
    xorl %r9d, %r9d
.l273_21:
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
.l273_22:
    cmpl $2, %esi
    jl .l273_23
    movl %r10d, %r11d
    shlq $2, %r11
    movl 4(%r15,%r11), %ebx
    decl %esi
    decq %r10
    cmpl 4(%r12,%r11), %ebx
    je .l273_22
    jmp .l273_24
.l273_23:
    movl 4(%rsp), %esi
.l273_24:
    movslq %esi, %rsi
    movl 4(%r15,%rsi,4), %r11d
    movl 4(%r12,%rsi,4), %r13d
    testl %eax, %eax
    js .l273_25
    xorl %r10d, %r10d
    xorl %ebp, %ebp
    xorl %ebx, %ebx
.l273_26:
    movl 4(%r15,%r10,4), %esi
    cmpl %r13d, %r11d
    jb .l273_27
    movl 4(%r12,%r10,4), %edx
    movl %ebx, %ebx
    addq %rdx, %rbx
    subq %rbx, %rsi
    movq %rsi, %rbx
    shrq $63, %rbx
.l273_27:
    leal (%rbp,%rsi,2), %edx
    movl %edx, 4(%r15,%r10,4)
    shrl $31, %esi
    incq %r10
    movl %esi, %ebp
    cmpq %r10, %rcx
    jne .l273_26
.l273_25:
    xorl %r10d, %r10d
    cmpl %r13d, %r11d
    setae %r10b
    incl %r9d
    cmpl %edi, %r9d
    jl .l273_21
    jmp .l273_28
.l273_19:
    movl $34, __lasm_errno(%rip)
    movl %r9d, %eax
    jmp .l273_29
.l273_20:
    movl $1, %r10d
.l273_28:
    testl %eax, %eax
    movl 20(%rsp), %eax
    movl 16(%rsp), %edi
    js .l273_30
    xorl %edx, %edx
    xorl %esi, %esi
.l273_31:
    orl 4(%r15,%rdx,4), %esi
    incq %rdx
    cmpq %rdx, %rcx
    jne .l273_31
    jmp .l273_32
.l273_30:
    xorl %esi, %esi
.l273_32:
    cmpl %edi, %eax
    jge .l273_33
    movl %r10d, %ecx
    orl %esi, %ecx
    je .l273_34
    movl $34, __lasm_errno(%rip)
.l273_33:
    testl %r10d, %r10d
    je .l273_34
    testl %esi, %esi
    jne .l273_35
    testb $1, (%r14)
    je .l273_34
.l273_35:
    xorl %edx, %edx
.l273_36:
    incl (%r14,%rdx,4)
    jne .l273_34
    leaq 1(%rdx), %rcx
    cmpq $3, %rdx
    movq %rcx, %rdx
    jne .l273_36
.l273_34:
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
    jle .l273_37
    movl $34, __lasm_errno(%rip)
    movl $2147483647, %eax
    jmp .l273_29
.l273_37:
    cmpl %edi, %eax
    jge .l273_29
    movq 8(%rsp), %rax
    movl 4(%rax), %eax
.l273_29:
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
    jae .l274_0
    xorl %eax, %eax
    cmpb $45, (%rdi)
    sete %al
    movl %eax, 4(%rcx)
    movzbl (%rdi), %eax
    cmpl $43, %eax
    je .l274_1
    cmpl $45, %eax
    jne .l274_2
.l274_1:
    incq %rdi
    jmp .l274_2
.l274_0:
    movl $0, 4(%rcx)
.l274_2:
    cmpq %rsi, %rdi
    movq %rsi, %rbx
    cmovaq %rdi, %rbx
    movl %ebx, %eax
    subl %edi, %eax
    movb $105, %r8b
    xorl %r14d, %r14d
.l274_3:
    leaq (%rdi,%r14), %r9
    cmpq %rsi, %r9
    jae .l274_4
    movzbl (%r9), %r9d
    leal -65(%r9), %r10d
    leal 32(%r9), %r11d
    cmpl $26, %r10d
    cmovael %r9d, %r11d
    movsbl %r8b, %r8d
    cmpl %r8d, %r11d
    jne .l274_5
    movb .l274_6+1(%r14), %r8b
    incq %r14
    cmpq $8, %r14
    jne .l274_3
    movl $2, (%rcx)
    jmp .l274_7
.l274_4:
    movl %eax, %r14d
.l274_5:
    cmpl $2, %r14d
    jbe .l274_8
    movl $2, (%rcx)
    movl $3, %eax
    cmpl $8, %r14d
    jne .l274_9
.l274_7:
    movl $8, %eax
.l274_9:
    addq %rax, %rdi
.l274_10:
    movq %rdi, 32(%rcx)
.l274_11:
    addq $10440, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l274_8:
    subq %rdi, %rbx
    movb $110, %r8b
    xorl %r14d, %r14d
.l274_12:
    cmpq %r14, %rbx
    je .l274_13
    movzbl (%rdi,%r14), %r9d
    leal -65(%r9), %r10d
    leal 32(%r9), %r11d
    cmpl $26, %r10d
    cmovael %r9d, %r11d
    movsbl %r8b, %r8d
    cmpl %r8d, %r11d
    jne .l274_14
    movb .l274_15+1(%r14), %r8b
    incq %r14
    cmpq $3, %r14
    jne .l274_12
    jmp .l274_16
.l274_14:
    movl %r14d, %eax
.l274_13:
    cmpl $3, %eax
    jne .l274_17
.l274_16:
    movl $3, (%rcx)
    leaq 3(%rdi), %rax
    movq %rax, 32(%rcx)
    cmpq %rsi, %rax
    jae .l274_11
    cmpb $40, 3(%rdi)
    jne .l274_11
    leaq 4(%rdi), %rax
    cmpq %rsi, %rax
    jae .l274_11
    subq %rdi, %rsi
    addq $5, %rdi
    addq $-4, %rsi
.l274_18:
    movzbl -1(%rdi), %eax
    cmpl $95, %eax
    je .l274_19
    leal -48(%rax), %edx
    cmpl $10, %edx
    jb .l274_19
    leal -65(%rax), %r8d
    leal 32(%rax), %edx
    cmpl $26, %r8d
    cmovael %eax, %edx
    addl $-97, %edx
    cmpl $25, %edx
    ja .l274_20
.l274_19:
    incq %rdi
    decq %rsi
    jne .l274_18
    jmp .l274_11
.l274_17:
    cmpq %rsi, %rdi
    movq %rcx, 24(%rsp)
    movq %rdx, 16(%rsp)
    jae .l274_21
    cmpb $48, (%rdi)
    jne .l274_21
    leaq 1(%rdi), %r8
    xorl %ebx, %ebx
    movl $0, %eax
    cmpq %rsi, %r8
    jae .l274_22
    movzbl (%r8), %eax
.l274_22:
    leal -65(%rax), %ecx
    leal 32(%rax), %r8d
    cmpl $26, %ecx
    cmovael %eax, %r8d
    cmpl $120, %r8d
    jne .l274_23
    leaq 2(%rdi), %rcx
    xorl %eax, %eax
    cmpq %rsi, %rcx
    jae .l274_24
    xorl %ecx, %ecx
    cmpb $46, 2(%rdi)
    sete %cl
    addq %rdi, %rcx
    addq $2, %rcx
    cmpq %rsi, %rcx
    jae .l274_24
    movzbl (%rcx), %eax
    leal -48(%rax), %ebx
    cmpl $10, %ebx
    jb .l274_25
.l274_24:
    leal -65(%rax), %ecx
    leal 32(%rax), %r8d
    cmpl $26, %ecx
    cmovael %eax, %r8d
    leal -97(%r8), %eax
    addl $-87, %r8d
    cmpl $6, %eax
    movl $-1, %ebx
    cmovbl %r8d, %ebx
.l274_25:
    notl %ebx
    shrl $31, %ebx
    leaq (%rdi,%rbx,2), %rdi
    jmp .l274_23
.l274_21:
    xorl %ebx, %ebx
.l274_23:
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
.l274_26:
    cmpq %rsi, %rdi
    jae .l274_27
    movzbl (%rdi), %edx
    testl %ebp, %ebp
    setne %r8b
    cmpl $46, %edx
    jne .l274_28
    testl %ebp, %ebp
    jne .l274_28
    movl %r14d, %edx
    movl $1, %ebp
    jmp .l274_29
.l274_27:
    testl %ebp, %ebp
    setne %r8b
    xorl %edx, %edx
.l274_30:
    movq %rbx, %r15
    testl %ebx, %ebx
    je .l274_31
    leal -65(%rdx), %ebx
    leal 32(%rdx), %eax
    cmpl $26, %ebx
    cmovael %edx, %eax
    leal -97(%rax), %edx
    cmpl $5, %edx
    ja .l274_31
    addl $-87, %eax
    movq %r15, %rbx
.l274_32:
    leal 1(%r14), %edx
    orl %eax, %r14d
    movl %edx, %r14d
    movl $0, %r15d
    cmovel %r15d, %r14d
    cmpl $11571, %r14d
    jl .l274_33
    orl 12(%rsp), %eax
    xorb $1, %r8b
    movzbl %r8b, %r8d
    addl %r8d, %ecx
    movl $1, %r13d
    movl %eax, 12(%rsp)
    jmp .l274_29
.l274_33:
    subl %ebp, %ecx
    imull %r10d, %r12d
    addl %r12d, %eax
    imull %r10d, %r9d
    movl $1, %r13d
    cmpl %r11d, %r9d
    jne .l274_34
    movl %eax, %r8d
    movl 32(%rsp), %eax
    testl %eax, %eax
    jle .l274_35
    xorl %r15d, %r15d
.l274_36:
    movl 36(%rsp,%r15,4), %edx
    imulq %r11, %rdx
    addq %r8, %rdx
    movl %edx, 36(%rsp,%r15,4)
    shrq $32, %rdx
    incq %r15
    movq %rdx, %r8
    cmpq %r15, %rax
    jne .l274_36
    jmp .l274_37
.l274_28:
    leal -48(%rdx), %eax
    cmpl $10, %eax
    jae .l274_30
    jmp .l274_32
.l274_34:
    movl %r14d, %edx
    movl %eax, %r12d
    jmp .l274_29
.l274_35:
    movq %r8, %rdx
.l274_37:
    movl $1, %r9d
    xorl %r12d, %r12d
    testq %rdx, %rdx
    je .l274_38
    leal 1(%rax), %r8d
    movl %r8d, 32(%rsp)
    cltq
    movl %edx, 36(%rsp,%rax,4)
.l274_38:
    movl %r14d, %edx
    movl $1, %r13d
.l274_29:
    incq %rdi
    movl %edx, %r14d
    jmp .l274_26
.l274_31:
    testl %r13d, %r13d
    movq 24(%rsp), %rbx
    movq 16(%rsp), %r13
    je .l274_11
    cmpl $1, %r9d
    je .l274_39
    movl %r12d, %r10d
    movl 32(%rsp), %eax
    testl %eax, %eax
    jle .l274_40
    movl %r9d, %r8d
    xorl %r11d, %r11d
.l274_41:
    movl 36(%rsp,%r11,4), %edx
    imulq %r8, %rdx
    addq %r10, %rdx
    movl %edx, 36(%rsp,%r11,4)
    shrq $32, %rdx
    incq %r11
    movq %rdx, %r10
    cmpq %r11, %rax
    jne .l274_41
    jmp .l274_42
.l274_40:
    movq %r10, %rdx
.l274_42:
    testq %rdx, %rdx
    je .l274_39
    leal 1(%rax), %r8d
    movl %r8d, 32(%rsp)
    cltq
    movl %edx, 36(%rsp,%rax,4)
.l274_39:
    cmpl $0, 12(%rsp)
    je .l274_43
    testl %r15d, %r15d
    movl $10, %eax
    movl $16, %r8d
    cmoveq %rax, %r8
    movl 32(%rsp), %eax
    movl $1, %edx
    testl %eax, %eax
    jle .l274_44
    xorl %r9d, %r9d
.l274_45:
    movl 36(%rsp,%r9,4), %r10d
    imulq %r8, %r10
    addq %rdx, %r10
    movl %r10d, 36(%rsp,%r9,4)
    movq %r10, %rdx
    shrq $32, %rdx
    incq %r9
    cmpq %r9, %rax
    jne .l274_45
    shrq $32, %r10
    je .l274_46
.l274_44:
    leal 1(%rax), %r8d
    movl %r8d, 32(%rsp)
    cltq
    movl %edx, 36(%rsp,%rax,4)
.l274_46:
    decl %ecx
.l274_43:
    xorl %ebp, %ebp
    movq %rdi, 32(%rbx)
    movl $0, %eax
    cmpq %rsi, %rdi
    jae .l274_47
    movzbl (%rdi), %eax
.l274_47:
    leal -65(%rax), %edx
    leal 32(%rax), %r8d
    cmpl $26, %edx
    cmovael %eax, %r8d
    testl %r15d, %r15d
    movl $101, %eax
    movl $112, %edx
    cmovel %eax, %edx
    cmpl %edx, %r8d
    jne .l274_48
    leaq 1(%rdi), %r10
    xorl %r9d, %r9d
    cmpq %rsi, %r10
    jae .l274_49
    movzbl (%r10), %eax
    cmpl $45, %eax
    je .l274_50
    cmpl $43, %eax
    jne .l274_49
.l274_50:
    cmpb $45, %al
    sete %r8b
    addq $2, %rdi
    movq %rdi, %r10
    jmp .l274_51
.l274_49:
    xorl %r8d, %r8d
.l274_51:
    cmpq %rsi, %r10
    jae .l274_52
    movzbl (%r10), %edi
    leal -58(%rdi), %eax
    xorl %r9d, %r9d
    cmpl $-10, %eax
    jb .l274_53
    movq %r10, %rdx
    notq %rdx
    addq %rsi, %rdx
    xorl %r9d, %r9d
.l274_54:
    movl %r9d, %r11d
    cmpl $100000000, %r9d
    leal (%r11,%r11,4), %r9d
    movsbl %dil, %edi
    leal -48(%rdi,%r9,2), %r9d
    cmovgel %r11d, %r9d
    testq %rdx, %rdx
    je .l274_55
    incq %r10
    movzbl (%r10), %edi
    movl %edi, %r11d
    addl $-48, %r11d
    decq %rdx
    cmpl $9, %r11d
    jbe .l274_54
.l274_53:
    movq %r10, %rsi
    cmpl $-10, %eax
    jb .l274_52
.l274_55:
    movq %rsi, 32(%rbx)
.l274_52:
    movl %r9d, %ebp
    negl %ebp
    testb %r8b, %r8b
    cmovel %r9d, %ebp
.l274_48:
    movl $1, (%rbx)
    movl 4(%r13), %eax
    movl %eax, 8(%rbx)
    xorps %xmm0, %xmm0
    movups %xmm0, 12(%rbx)
    cmpl $0, 32(%rsp)
    je .l274_11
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
    jle .l274_56
    movl $34, __lasm_errno(%rip)
    movl $2147483647, 8(%rbx)
    jmp .l274_11
.l274_56:
    movslq 4(%r13), %rcx
    imulq $1431655766, %rcx, %rcx
    movq %rcx, %rdx
    shrq $32, %rdx
    shrq $63, %rcx
    addl %edx, %ecx
    addl $-20, %ecx
    cmpl %ecx, %eax
    jge .l274_57
    movl $34, __lasm_errno(%rip)
    jmp .l274_11
.l274_20:
    cmpl $41, %eax
    je .l274_10
    jmp .l274_11
.l274_57:
    leaq 12(%rbx), %r14
    testl %r15d, %r15d
    jne .l274_58
    testl %ebp, %ebp
    je .l274_58
    leaq 32(%rsp), %rax
    leaq 5236(%rsp), %rdi
    cmovgq %rax, %rdi
    movl %ebp, %esi
    negl %esi
    cmovsl %ebp, %esi
    callq __lasm_fives
.l274_58:
    leaq 32(%rsp), %rdi
    leaq 5236(%rsp), %rsi
    movl %ebp, %edx
    movq %r13, %rcx
    movq %r14, %r8
    callq __lasm_round
    movl %eax, 8(%rbx)
    jmp .l274_11
    .section .rodata
.l274_6:
    .asciz "infinity"
.l274_15:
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
.l275_0:
    movzbl 1(%r15), %edi
    incq %r15
    callq isspace
    testl %eax, %eax
    jne .l275_0
    movq %rsp, %r12
    movl $__lasm_formats, %edx
    movq %r15, %rdi
    movq $-1, %rsi
    movq %r12, %rcx
    callq __lasm_read
    movl (%r12), %ecx
    testq %rbx, %rbx
    je .l275_1
    testl %ecx, %ecx
    je .l275_2
    movq 32(%rsp), %r14
.l275_2:
    movq %r14, (%rbx)
.l275_1:
    movl $2139095040, %eax
    cmpl $1, %ecx
    jg .l275_3
    testl %ecx, %ecx
    je .l275_4
    cmpl $1, %ecx
    jne .l275_5
    movl 8(%rsp), %ecx
    cmpl $2147483647, %ecx
    je .l275_6
    shll $23, %ecx
    movl 12(%rsp), %eax
    addl %ecx, %eax
    addl $1056964608, %eax
    jmp .l275_6
.l275_3:
    cmpl $2, %ecx
    je .l275_6
    cmpl $3, %ecx
    jne .l275_5
    movl $2143289344, %eax
    jmp .l275_6
.l275_5:
    xorl %eax, %eax
.l275_6:
    movl 4(%rsp), %ecx
    shll $31, %ecx
    orl %eax, %ecx
    movd %ecx, %xmm0
.l275_7:
    addq $40, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq
.l275_4:
    pxor %xmm0, %xmm0
    jmp .l275_7

strtod:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    subq $40, %rsp
    movq %rsi, %rbx
    movq %rdi, %r14
    leaq -1(%rdi), %r15
.l276_0:
    movzbl 1(%r15), %edi
    incq %r15
    callq isspace
    testl %eax, %eax
    jne .l276_0
    movq %rsp, %r12
    movl $__lasm_formats+12, %edx
    movq %r15, %rdi
    movq $-1, %rsi
    movq %r12, %rcx
    callq __lasm_read
    movl (%r12), %ecx
    testq %rbx, %rbx
    je .l276_1
    testl %ecx, %ecx
    je .l276_2
    movq 32(%rsp), %r14
.l276_2:
    movq %r14, (%rbx)
.l276_1:
    movabsq $9218868437227405312, %rax
    cmpl $1, %ecx
    jg .l276_3
    testl %ecx, %ecx
    je .l276_4
    cmpl $1, %ecx
    jne .l276_5
    movl 8(%rsp), %ecx
    cmpl $2147483647, %ecx
    je .l276_6
    addl $1022, %ecx
    shlq $52, %rcx
    addq 12(%rsp), %rcx
    movq %rcx, %rax
    jmp .l276_6
.l276_3:
    cmpl $2, %ecx
    je .l276_6
    cmpl $3, %ecx
    jne .l276_5
    movabsq $9221120237041090560, %rax
    jmp .l276_6
.l276_5:
    xorl %eax, %eax
.l276_6:
    movl 4(%rsp), %ecx
    shlq $63, %rcx
    orq %rax, %rcx
    movq %rcx, %xmm0
.l276_7:
    addq $40, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq
.l276_4:
    pxor %xmm0, %xmm0
    jmp .l276_7

strtold:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    subq $56, %rsp
    movq %rsi, %rbx
    movq %rdi, %r14
    leaq -1(%rdi), %r15
.l277_0:
    movzbl 1(%r15), %edi
    incq %r15
    callq isspace
    testl %eax, %eax
    jne .l277_0
    leaq 16(%rsp), %r12
    movl $__lasm_formats+24, %edx
    movq %r15, %rdi
    movq $-1, %rsi
    movq %r12, %rcx
    callq __lasm_read
    movl (%r12), %eax
    testq %rbx, %rbx
    je .l277_1
    testl %eax, %eax
    je .l277_2
    movq 48(%rsp), %r14
.l277_2:
    movq %r14, (%rbx)
.l277_1:
    fldz
    testl %eax, %eax
    je .l277_3
    fstp %st(0)
    movl $0, 8(%rsp)
    movq $0, (%rsp)
    cmpl $1, %eax
    jne .l277_4
    movl 24(%rsp), %ecx
    cmpl $2147483647, %ecx
    jne .l277_5
.l277_4:
    xorl %ecx, %ecx
    cmpl $3, %eax
    sete %cl
    orl $-2, %ecx
    shll $30, %ecx
    movl %ecx, 4(%rsp)
    movl $32767, %eax
    jmp .l277_6
.l277_5:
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
.l277_6:
    movl 20(%rsp), %ecx
    shll $15, %ecx
    orl %eax, %ecx
    movl %ecx, 8(%rsp)
    fldt (%rsp)
.l277_3:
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
    je .l279_0
    movq %rsi, %r14
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l279_1
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l279_2
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l279_3
.l279_0:
    xorl %r13d, %r13d
    jmp .l279_4
.l279_1:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    jne .l279_3
    jmp .l279_5
.l279_2:
    movq %rbx, %rdi
    callq *%rax
    testl %eax, %eax
    js .l279_5
.l279_3:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
    cmpl $45, %ecx
    je .l279_6
    cmpl $43, %ecx
    jne .l279_7
.l279_6:
    movq 8(%rbx), %rax
    incq %rax
    movq %rax, 8(%rbx)
    xorl %esi, %esi
    decq %r14
    je .l279_8
    movq 40(%rbx), %rcx
    testq %rcx, %rcx
    je .l279_9
    cmpq 16(%rbx), %rax
    jae .l279_10
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    jmp .l279_11
.l279_8:
    xorl %r13d, %r13d
    jmp .l279_12
.l279_9:
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    testl %eax, %eax
    je .l279_13
.l279_11:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
.l279_7:
    cmpl $48, %ecx
    je .l279_14
    cmpl $110, %ecx
    je .l279_15
    cmpl $105, %ecx
    jne .l279_5
    leaq -3(%r14), %r12
    movb $105, %bpl
    xorl %r15d, %r15d
.l279_16:
    movl $0, %eax
    cmpq %r15, %r14
    je .l279_17
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l279_18
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l279_19
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l279_17
.l279_18:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l279_20
.l279_17:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
.l279_21:
    movsbl %bpl, %eax
    cmpl %eax, %ecx
    jne .l279_22
    movq 8(%rbx), %rax
    incq %rax
    movq %rax, 8(%rbx)
    movb .l279_23+1(%r15), %bpl
    incq %r15
    cmpq $3, %r15
    jne .l279_16
    jmp .l279_24
.l279_19:
    movq %rbx, %rdi
    callq *%rax
    testl %eax, %eax
    jns .l279_17
.l279_20:
    xorl %ecx, %ecx
    jmp .l279_21
.l279_15:
    leaq -3(%r14), %rax
    movq %rax, 8(%rsp)
    movq %r14, %r12
    negq %r12
    movb $110, %r15b
    movq $-3, %r13
    xorl %ebp, %ebp
.l279_25:
    leaq (%r12,%r13), %rcx
    movl $0, %eax
    cmpq $-3, %rcx
    je .l279_26
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l279_27
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l279_28
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l279_26
.l279_27:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l279_29
.l279_26:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
.l279_30:
    movsbl %r15b, %eax
    cmpl %eax, %ecx
    jne .l279_31
    incq 8(%rbx)
    decq %r14
    movb .l279_32+4(%r13), %r15b
    testb %r15b, %r15b
    sete %bpl
    incq %r13
    jne .l279_25
    jmp .l279_33
.l279_28:
    movq %rbx, %rdi
    callq *%rax
    testl %eax, %eax
    jns .l279_26
.l279_29:
    xorl %ecx, %ecx
    jmp .l279_30
.l279_14:
    movq 8(%rbx), %rax
    incq %rax
    movq %rax, 8(%rbx)
    movq %r14, %r13
    decq %r13
    je .l279_34
    movq 40(%rbx), %rcx
    testq %rcx, %rcx
    je .l279_35
    cmpq 16(%rbx), %rax
    jae .l279_36
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    jmp .l279_37
.l279_10:
    movq %rbx, %rdi
    callq *%rcx
    xorl %esi, %esi
    testl %eax, %eax
    jns .l279_11
.l279_13:
    movq %r14, %r13
    jmp .l279_12
.l279_22:
    xorl %esi, %esi
    jmp .l279_38
.l279_33:
    movq 8(%rsp), %r14
.l279_31:
    cmpq $-1, %r14
.l279_39:
    setne %al
    andb %bpl, %al
    movzbl %al, %esi
    jmp .l279_38
.l279_24:
    xorl %esi, %esi
    cmpq $2, %r14
    je .l279_38
    cmpq $3, %r14
    je .l279_40
    movq 40(%rbx), %rcx
    testq %rcx, %rcx
    je .l279_41
    cmpq 16(%rbx), %rax
    jae .l279_42
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %esi
    jmp .l279_40
.l279_34:
    xorl %eax, %eax
    jmp .l279_37
.l279_35:
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    testl %eax, %eax
    je .l279_43
.l279_37:
    leal -65(%rax), %ecx
    leal 32(%rax), %edx
    cmpl $26, %ecx
    cmovael %eax, %edx
    movl $1, %esi
    cmpl $120, %edx
    jne .l279_12
    incq 8(%rbx)
    addq $-2, %r14
    xorl %r12d, %r12d
    movl $112, %r15d
.l279_5:
    movq %r14, %r13
.l279_4:
    xorl %esi, %esi
.l279_12:
    movl %r15d, 20(%rsp)
    xorl %r15d, %r15d
.l279_44:
    xorl %eax, %eax
    movq %r13, %r14
    subq %r15, %r14
    je .l279_45
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l279_46
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l279_47
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l279_45
.l279_46:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l279_48
.l279_45:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
    leal -48(%rcx), %eax
    cmpl $10, %eax
    jae .l279_49
    jmp .l279_50
.l279_47:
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
    jns .l279_45
.l279_48:
    xorl %ecx, %ecx
.l279_49:
    testb %r12b, %r12b
    jne .l279_51
    leal -65(%rcx), %eax
    leal 32(%rcx), %edx
    cmpl $26, %eax
    cmovael %ecx, %edx
    addl $-97, %edx
    cmpl $6, %edx
    jae .l279_51
.l279_50:
    movl $1, %esi
    movl %ebp, %eax
    jmp .l279_52
.l279_51:
    cmpl $46, %ecx
    jne .l279_53
    movl $1, %eax
    testl %ebp, %ebp
    jne .l279_53
.l279_52:
    incq 8(%rbx)
    incq %r15
    movl %eax, %ebp
    jmp .l279_44
.l279_53:
    testl %esi, %esi
    je .l279_38
    cmpl 20(%rsp), %ecx
    jne .l279_38
    movq 8(%rbx), %rax
    incq %rax
    movq %rax, 8(%rbx)
    decq %r13
    subq %r15, %r13
    jne .l279_54
    xorl %r13d, %r13d
    jmp .l279_55
.l279_54:
    movq 40(%rbx), %rcx
    testq %rcx, %rcx
    je .l279_56
    cmpq 16(%rbx), %rax
    jae .l279_57
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    jmp .l279_58
.l279_56:
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    testl %eax, %eax
    jne .l279_58
    jmp .l279_55
.l279_57:
    movq %rbx, %rdi
    movq %rsi, %r15
    callq *%rcx
    movq %r15, %rsi
    testl %eax, %eax
    js .l279_55
.l279_58:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
    cmpl $43, %ecx
    je .l279_59
    cmpl $45, %ecx
    jne .l279_55
.l279_59:
    incq 8(%rbx)
    addq $-2, %r14
    movq %r14, %r13
    jmp .l279_55
.l279_60:
    incq 8(%rbx)
.l279_55:
    xorl %eax, %eax
    subq $1, %r13
    jb .l279_61
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l279_62
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l279_63
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l279_61
.l279_62:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    jne .l279_61
    jmp .l279_38
.l279_63:
    movq %rbx, %rdi
    movq %rsi, %r14
    callq *%rax
    movq %r14, %rsi
    testl %eax, %eax
    js .l279_38
.l279_61:
    leal -65(%rax), %ecx
    leal 32(%rax), %edx
    cmpl $26, %ecx
    cmovael %eax, %edx
    addl $-48, %edx
    cmpl $9, %edx
    jbe .l279_60
.l279_38:
    movl %esi, %eax
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l279_36:
    movq %rbx, %rdi
    callq *%rcx
    testl %eax, %eax
    jns .l279_37
.l279_43:
    movl $1, %esi
    jmp .l279_12
.l279_41:
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %esi
    testl %esi, %esi
    je .l279_64
.l279_40:
    leal -65(%rsi), %eax
    leal 32(%rsi), %ecx
    cmpl $26, %eax
    cmovael %esi, %ecx
    movl $1, %esi
    cmpl $105, %ecx
    jne .l279_38
    leaq -8(%r14), %rax
    movq %rax, 8(%rsp)
    negq %r14
    movb $105, %r15b
    movl $3, %r13d
    xorl %ebp, %ebp
.l279_65:
    movq %r14, %rcx
    movl $0, %eax
    addq %r13, %rcx
    je .l279_66
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l279_67
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l279_68
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l279_66
.l279_67:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l279_69
.l279_66:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
.l279_70:
    movsbl %r15b, %eax
    cmpl %eax, %ecx
    jne .l279_71
    incq 8(%rbx)
    decq %r12
    movb .l279_72-2(%r13), %r15b
    testb %r15b, %r15b
    sete %bpl
    incq %r13
    cmpq $8, %r13
    jne .l279_65
    jmp .l279_73
.l279_68:
    movq %rbx, %rdi
    callq *%rax
    testl %eax, %eax
    jns .l279_66
.l279_69:
    xorl %ecx, %ecx
    jmp .l279_70
.l279_73:
    movq 8(%rsp), %r12
.l279_71:
    cmpq $-1, %r12
    jmp .l279_39
.l279_42:
    movq %rbx, %rdi
    callq *%rcx
    movl %eax, %esi
    testl %eax, %eax
    jns .l279_40
.l279_64:
    movl $1, %esi
    jmp .l279_38
    .section .rodata
.l279_23:
    .asciz "inf"
.l279_32:
    .asciz "nan"
.l279_72:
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
    je .l280_0
    movq %rdi, %r15
    movq %rdx, 88(%rsp)
    movl %ecx, 100(%rsp)
    xorl %r14d, %r14d
.l280_1:
    movzbl %sil, %edi
    callq isspace
    testl %eax, %eax
    je .l280_2
.l280_3:
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l280_4
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l280_5
    movq (%r15), %rax
    movzbl (%rax,%rcx), %edi
    jmp .l280_6
.l280_4:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    cmpl $1, %eax
    movl $0, %edi
    sbbl %edi, %edi
    orl %eax, %edi
    jmp .l280_6
.l280_5:
    movq %r15, %rdi
    callq *%rax
    movl %eax, %edi
.l280_6:
    callq isspace
    testl %eax, %eax
    je .l280_7
    incq 8(%r15)
    jmp .l280_3
.l280_2:
    movb (%rbp), %al
    cmpb $37, %al
    jne .l280_8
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
    ja .l280_9
    xorl %r12d, %r12d
.l280_10:
    leaq (%r12,%r12,4), %rcx
    movsbq %al, %rax
    leaq (%rax,%rcx,2), %r12
    addq $-48, %r12
    movsbl 1(%rbx), %eax
    incq %rbx
    movl %eax, %ecx
    addl $-48, %ecx
    cmpl $10, %ecx
    jb .l280_10
    jmp .l280_11
.l280_8:
    movq 40(%r15), %rcx
    testq %rcx, %rcx
    je .l280_12
    movq 8(%r15), %rdx
    cmpq 16(%r15), %rdx
    jae .l280_13
    movq (%r15), %rcx
    movzbl (%rcx,%rdx), %ecx
    jmp .l280_14
.l280_9:
    xorl %r12d, %r12d
.l280_11:
    leaq 1(%rbx), %rbp
    addq $2, %rbx
    movl $4, %r13d
    movl $0, 40(%rsp)
.l280_15:
    movzbl %al, %edx
    leal -106(%rdx), %esi
    cmpl $16, %esi
    ja .l280_16
    movl $8, %ecx
    btl %esi, %edi
    jae .l280_17
.l280_18:
    movb (%rbp), %al
    incq %rbp
    incq %rbx
    movl %ecx, %r13d
    jmp .l280_15
.l280_17:
    cmpl $2, %esi
    jne .l280_19
    incl 40(%rsp)
    jmp .l280_18
.l280_19:
    cmpl $4, %esi
    je .l280_20
.l280_16:
    cmpl $76, %edx
    je .l280_21
    cmpl $104, %edx
    jne .l280_22
    movl %r13d, %ecx
    shrl $31, %ecx
    addl %r13d, %ecx
    sarl %ecx
    jmp .l280_18
.l280_21:
    movl $16, %ecx
    jmp .l280_18
.l280_20:
    decq %rbp
    cmpb $42, 14(%rsp)
    jne .l280_23
    movq 16(%rsp), %r14
    jmp .l280_7
.l280_22:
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
    je .l280_24
    cmpl $99, 24(%rsp)
    je .l280_24
    jmp .l280_25
.l280_26:
    incq 8(%r15)
.l280_25:
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l280_27
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l280_28
    movq (%r15), %rax
    movzbl (%rax,%rcx), %edi
    jmp .l280_29
.l280_27:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    cmpl $1, %eax
    movl $0, %edi
    sbbl %edi, %edi
    orl %eax, %edi
    jmp .l280_29
.l280_28:
    movq %r15, %rdi
    callq *%rax
    movl %eax, %edi
.l280_29:
    callq isspace
    testl %eax, %eax
    jne .l280_26
.l280_24:
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l280_30
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l280_31
    movq (%r15), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l280_32
.l280_12:
    movq (%r15), %rcx
    movq 8(%r15), %rdx
    movzbl (%rcx,%rdx), %edx
    cmpl $1, %edx
    movl $0, %ecx
    sbbl %ecx, %ecx
    orl %edx, %ecx
    jmp .l280_14
.l280_13:
    movq %r15, %rdi
    callq *%rcx
    movl %eax, %ecx
    movb (%rbp), %al
.l280_14:
    movzbl %al, %eax
    cmpl %eax, %ecx
    jne .l280_33
    incq 8(%r15)
    jmp .l280_7
.l280_23:
    movq 88(%rsp), %rdx
    movl (%rdx), %ecx
    cmpq $40, %rcx
    movq 16(%rsp), %r14
    ja .l280_34
    movq %rcx, %rax
    addq 16(%rdx), %rax
    addl $8, %ecx
    movl %ecx, (%rdx)
    jmp .l280_35
.l280_30:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    jne .l280_32
    jmp .l280_36
.l280_31:
    movq %r15, %rdi
    callq *%rax
    testl %eax, %eax
    js .l280_36
.l280_32:
    leaq -1(%rbp), %rcx
    movq %rcx, 32(%rsp)
    movq 24(%rsp), %rcx
    cmpl $37, %ecx
    jne .l280_37
    cmpl $37, %eax
    jne .l280_38
    incq 8(%r15)
.l280_39:
    movq 16(%rsp), %r14
    movq 32(%rsp), %rbp
    jmp .l280_7
.l280_37:
    cmpl $99, %ecx
    movl $2147483647, %esi
    movl $1, %eax
    cmoveq %rax, %rsi
    testq %r12, %r12
    cmovneq %r12, %rsi
    leal -91(%rcx), %eax
    cmpl $24, %eax
    ja .l280_40
    movl $16777473, %ecx
    btl %eax, %ecx
    jae .l280_40
    cmpb $42, 14(%rsp)
    jne .l280_41
    xorl %r11d, %r11d
    movq 24(%rsp), %r13
    jmp .l280_42
.l280_34:
    movq 8(%rdx), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%rdx)
.l280_35:
    movq (%rax), %rax
    movq 8(%r15), %rdx
    cmpl $0, 48(%r15)
    je .l280_43
    testq %rdx, %rdx
    je .l280_43
    movq (%r15), %rsi
    xorl %edi, %edi
    movq %rdx, %rcx
.l280_44:
    movb (%rsi,%rdi), %r8b
    andb $-64, %r8b
    xorl %r9d, %r9d
    cmpb $-128, %r8b
    sete %r9b
    subq %r9, %rcx
    incq %rdi
    cmpq %rdi, %rdx
    jne .l280_44
    jmp .l280_45
.l280_43:
    movq %rdx, %rcx
.l280_45:
    cmpl $8, %r13d
    movl $8, %edx
    cmovgel %edx, %r13d
    cmpl $2, %r13d
    je .l280_46
    cmpl $4, %r13d
    je .l280_47
    cmpl $8, %r13d
    jne .l280_48
    movq %rcx, (%rax)
    jmp .l280_7
.l280_41:
    movq 88(%rsp), %rdx
    movl (%rdx), %ecx
    cmpq $40, %rcx
    ja .l280_49
    movq %rcx, %rax
    addq 16(%rdx), %rax
    addl $8, %ecx
    movl %ecx, (%rdx)
    jmp .l280_50
.l280_47:
    movl %ecx, (%rax)
    jmp .l280_7
.l280_46:
    movw %cx, (%rax)
    jmp .l280_7
.l280_48:
    movb %cl, (%rax)
    jmp .l280_7
.l280_40:
    movq 24(%rsp), %rcx
    leal -65(%rcx), %eax
    cmpl $26, %eax
    movq 48(%rsp), %rbx
    cmovael %ecx, %ebx
    leal -97(%rbx), %eax
    cmpl $23, %eax
    ja .l280_38
    movl $9486602, %ecx
    btl %eax, %ecx
    jae .l280_51
    cmpl $8, %r13d
    movl $8, %eax
    cmovgel %eax, %r13d
    cmpl $100, %ebx
    sete %r8b
    cmpl $105, %ebx
    sete 40(%rsp)
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l280_52
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l280_53
    movq (%r15), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l280_54
.l280_49:
    movq 8(%rdx), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%rdx)
.l280_50:
    movq 24(%rsp), %r13
    movq (%rax), %r11
.l280_42:
    cmpl $91, %r13d
    jne .l280_55
    xorl %eax, %eax
    cmpb $94, (%rbp)
    sete %al
    movb (%rbp,%rax), %cl
    movq %rbp, 32(%rsp)
.l280_56:
    testb %cl, %cl
    je .l280_38
    movq 32(%rsp), %rdx
    movb 1(%rdx,%rax), %cl
    incq %rdx
    movq %rdx, 32(%rsp)
    cmpb $93, %cl
    jne .l280_56
    addq %rax, 32(%rsp)
.l280_55:
    movq $0, 104(%rsp)
    movb $1, %al
    movl %eax, 48(%rsp)
.l280_57:
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l280_58
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l280_59
    movq (%r15), %rax
    movzbl (%rax,%rcx), %r12d
    jmp .l280_60
.l280_58:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    cmpl $1, %eax
    movl $0, %r12d
    sbbl %r12d, %r12d
    orl %eax, %r12d
    jmp .l280_60
.l280_59:
    movq %r15, %rdi
    movq %rsi, %r12
    movq %r11, %r13
    callq *%rax
    movq %r13, %r11
    movq 24(%rsp), %r13
    movq %r12, %rsi
    movl %eax, %r12d
.l280_60:
    cmpl $0, 48(%r15)
    je .l280_61
    testl %r12d, %r12d
    js .l280_61
    movl %r12d, %eax
    andl $192, %eax
    cmpl $128, %eax
    jne .l280_62
    xorl %r14d, %r14d
    jmp .l280_63
.l280_61:
    testl %r12d, %r12d
    js .l280_64
.l280_62:
    testq %rsi, %rsi
    je .l280_64
    cmpl $115, %r13d
    jne .l280_65
    movl %r12d, %edi
    movq %rsi, %r13
    movq %r11, %r14
    callq isspace
    movq %r14, %r11
    movq %r13, %rsi
    movq 24(%rsp), %r13
    movq $-1, %r14
    testl %eax, %eax
    je .l280_63
    jmp .l280_64
.l280_65:
    movq $-1, %r14
    cmpl $91, %r13d
    jne .l280_63
    movb (%rbp), %al
    xorl %ecx, %ecx
    cmpb $94, %al
    sete %cl
    leaq (%rcx,%rbp), %rdx
    cmpq 32(%rsp), %rdx
    jae .l280_66
    movq %rbx, %r10
    movq %rdx, %rdi
.l280_67:
    movzbl -1(%r10,%rcx), %r8d
    cmpl $45, %r8d
    jne .l280_68
    cmpq %rdx, %rdi
    jbe .l280_68
    leaq (%r10,%rcx), %r9
    cmpq 32(%rsp), %r9
    jae .l280_68
    movzbl -2(%r10,%rcx), %r8d
    cmpl %r8d, %r12d
    jl .l280_69
    movzbl (%r9), %r8d
    cmpl %r8d, %r12d
    ja .l280_69
    jmp .l280_70
.l280_68:
    cmpl %r8d, %r12d
    je .l280_70
.l280_69:
    incq %rdi
    incq %r10
    cmpq 32(%rsp), %rdi
    jb .l280_67
.l280_66:
    cmpb $94, %al
    movq $-1, %r14
    je .l280_63
    jmp .l280_64
.l280_70:
    cmpb $94, %al
    movq $-1, %r14
    je .l280_64
.l280_63:
    testq %r11, %r11
    je .l280_71
    cmpl $0, 40(%rsp)
    je .l280_72
    movq %rsi, %r13
    movb %r12b, 64(%rsp)
    movl $1, %edx
    movq %r11, %rdi
    leaq 64(%rsp), %rsi
    leaq 104(%rsp), %rcx
    movq %r11, %r12
    callq mbrtowc
    cmpq $-1, %rax
    je .l280_73
    shrq $61, %rax
    notl %eax
    andl $4, %eax
    addq %rax, %r12
    movq %r13, %rsi
    movq 24(%rsp), %r13
    movq %r12, %r11
    jmp .l280_74
.l280_71:
    xorl %r11d, %r11d
    jmp .l280_74
.l280_72:
    movb %r12b, (%r11)
    incq %r11
.l280_74:
    addq %r14, %rsi
    incq 8(%r15)
    movl $0, 48(%rsp)
    jmp .l280_57
.l280_64:
    movl $1, %edx
    testb $1, 48(%rsp)
    je .l280_75
    movq 16(%rsp), %r14
    movl %r14d, %eax
    jmp .l280_76
.l280_75:
    cmpl $99, %r13d
    movq 32(%rsp), %rbp
    je .l280_77
    testq %r11, %r11
    je .l280_77
    cmpl $0, 40(%rsp)
    je .l280_78
    movl $0, (%r11)
    jmp .l280_77
.l280_73:
    movq 16(%rsp), %r14
    cmpl $1, %r14d
    movl $0, %eax
    sbbl %eax, %eax
    orl %r14d, %eax
    movl $1, %edx
    jmp .l280_76
.l280_51:
    movl $113, %ecx
    btl %eax, %ecx
    jae .l280_38
    movq 8(%r15), %r12
    movq %r15, %rdi
    callq __lasm_float_text
    testl %eax, %eax
    je .l280_38
    cmpb $42, 14(%rsp)
    je .l280_39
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
    ja .l280_79
    movq %rcx, %rax
    addq 16(%rdx), %rax
    addl $8, %ecx
    movl %ecx, (%rdx)
    jmp .l280_80
.l280_52:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l280_81
.l280_54:
    leal -65(%rax), %ecx
    leal 32(%rax), %ebp
    cmpl $26, %ecx
    cmovael %eax, %ebp
    jmp .l280_82
.l280_53:
    movq %r15, %rdi
    movq %rsi, %r14
    movl %r8d, %ebp
    callq *%rax
    movl %ebp, %r8d
    movq %r14, %rsi
    testl %eax, %eax
    jns .l280_54
.l280_81:
    xorl %ebp, %ebp
.l280_82:
    xorl %edi, %edi
    cmpl $105, %ebx
    je .l280_83
    movl $8, %edi
    cmpl $111, %ebx
    je .l280_83
    movl %ebx, %eax
    andl $-9, %eax
    movl $16, %edi
    cmpl $112, %eax
    je .l280_83
    xorl %eax, %eax
    cmpl $98, %ebx
    setne %al
    leal 2(,%rax,8), %edi
.l280_83:
    cmpl $45, %ebp
    movl %ebp, 60(%rsp)
    je .l280_84
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l280_85
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l280_86
    movq (%r15), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l280_87
.l280_78:
    movb $0, (%r11)
.l280_77:
    xorl %eax, %eax
    cmpb $42, 14(%rsp)
    setne %al
    movq 16(%rsp), %r14
    addl %eax, %r14d
    movl $4, %edx
    movl 84(%rsp), %eax
    jmp .l280_88
.l280_85:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    jne .l280_87
    jmp .l280_89
.l280_86:
    movl %edi, 24(%rsp)
    movq %r15, %rdi
    movq %rsi, %r14
    movl %r8d, %r12d
    callq *%rax
    movl %r12d, %r8d
    movl 24(%rsp), %edi
    movq %r14, %rsi
    testl %eax, %eax
    js .l280_89
.l280_87:
    leal -65(%rax), %ecx
    leal 32(%rax), %edx
    cmpl $26, %ecx
    cmovael %eax, %edx
    cmpl $43, %edx
    jne .l280_89
.l280_84:
    incq 8(%r15)
    decq %rsi
    je .l280_90
.l280_89:
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l280_91
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l280_92
    movq (%r15), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l280_93
.l280_91:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    jne .l280_93
    jmp .l280_94
.l280_90:
    xorl %eax, %eax
    xorl %esi, %esi
    jmp .l280_93
.l280_92:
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
    js .l280_94
.l280_93:
    leal -65(%rax), %ecx
    leal 32(%rax), %edx
    cmpl $26, %ecx
    cmovael %eax, %edx
    cmpl $48, %edx
    jne .l280_94
    movq 8(%r15), %rax
    incq %rax
    movq %rax, 8(%r15)
    movq %rsi, %r14
    decq %r14
    je .l280_95
    movq 40(%r15), %rcx
    testq %rcx, %rcx
    je .l280_96
    cmpq 16(%r15), %rax
    jae .l280_97
    movq (%r15), %rcx
    movzbl (%rcx,%rax), %eax
    jmp .l280_98
.l280_94:
    testl %edi, %edi
    movl $10, %eax
    cmovel %eax, %edi
    xorl %r9d, %r9d
    jmp .l280_99
.l280_95:
    xorl %eax, %eax
    jmp .l280_98
.l280_79:
    movq 8(%rdx), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%rdx)
.l280_80:
    movq (%rax), %rax
    cmpl $16, %r13d
    jne .l280_100
    movl $0, 72(%rsp)
    movq $0, 64(%rsp)
    movl 104(%rsp), %ecx
    testl %ecx, %ecx
    je .l280_101
    cmpl $1, %ecx
    movq 16(%rsp), %r14
    jne .l280_102
    movl 112(%rsp), %edx
    cmpl $2147483647, %edx
    jne .l280_103
.l280_102:
    xorl %edx, %edx
    cmpl $3, %ecx
    sete %dl
    orl $-2, %edx
    shll $30, %edx
    movl %edx, 68(%rsp)
    movl $32767, %ecx
    jmp .l280_104
.l280_100:
    movl 104(%rsp), %edx
    cmpl $0, 40(%rsp)
    je .l280_105
    cmpl $3, %edx
    movq 16(%rsp), %r14
    je .l280_106
    movabsq $9218868437227405312, %rcx
    cmpl $2, %edx
    je .l280_107
    cmpl $1, %edx
    jne .l280_108
    movl 112(%rsp), %edx
    cmpl $2147483647, %edx
    je .l280_107
    addl $1022, %edx
    shlq $52, %rdx
    addq 116(%rsp), %rdx
    movq %rdx, %rcx
    jmp .l280_107
.l280_96:
    movq (%r15), %rcx
    movzbl (%rcx,%rax), %eax
    testl %eax, %eax
    jne .l280_98
    jmp .l280_109
.l280_97:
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
    js .l280_109
.l280_98:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
    testb $10, %dil
    jne .l280_110
    cmpl $120, %ecx
    jne .l280_110
    incq 8(%r15)
    addq $-2, %rsi
    movl $16, %edi
    jmp .l280_111
.l280_110:
    cmpl $7, %edi
    ja .l280_109
    cmpl $0, 100(%rsp)
    je .l280_109
    cmpl $98, %ecx
    jne .l280_109
    incq 8(%r15)
    addq $-2, %rsi
    movl $2, %edi
.l280_111:
    movl $1, %r9d
.l280_99:
    movq %rsi, %r14
.l280_112:
    cmpl $105, %ebx
    je .l280_113
    movq $-1, %r12
    cmpl $100, %ebx
    jne .l280_114
.l280_113:
    movabsq $9223372036854775807, %rax
    leaq 1(%rax), %r12
    cmpl $45, %ebp
    cmovneq %rax, %r12
.l280_114:
    movq %rbx, 48(%rsp)
    orb 40(%rsp), %r8b
    movb %r8b, 15(%rsp)
    movl %edi, %r8d
    xorl %ebp, %ebp
    xorl %ebx, %ebx
    movl %edi, 24(%rsp)
    movq %r8, 144(%rsp)
.l280_115:
    movl $0, %eax
    subq $1, %r14
    jb .l280_116
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l280_117
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l280_118
    movq (%r15), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l280_116
.l280_117:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l280_119
.l280_116:
    leal -65(%rax), %ecx
    leal 32(%rax), %edx
    cmpl $26, %ecx
    cmovael %eax, %edx
    leal -48(%rdx), %ecx
    cmpl $10, %ecx
    jae .l280_120
    jmp .l280_121
.l280_118:
    movq %r15, %rdi
    movq %r14, 40(%rsp)
    movl %r9d, %r14d
    callq *%rax
    movq 144(%rsp), %r8
    movl %r14d, %r9d
    movq 40(%rsp), %r14
    movl 24(%rsp), %edi
    testl %eax, %eax
    jns .l280_116
.l280_119:
    xorl %edx, %edx
.l280_120:
    leal -65(%rdx), %eax
    leal 32(%rdx), %ecx
    cmpl $26, %eax
    cmovael %edx, %ecx
    leal -97(%rcx), %eax
    cmpl $5, %eax
    ja .l280_122
    addl $-87, %ecx
.l280_121:
    cmpl %edi, %ecx
    jae .l280_122
    movq %rbp, %rax
    mulq %r8
    movl $1, %r9d
    movl $1, %edx
    movq %rax, %rbp
    jo .l280_123
    movl %ecx, %eax
    leaq (%rax,%rbp), %rsi
    movl $1, %ecx
    cmpq %r12, %rsi
    ja .l280_124
    movl %ebx, %ecx
.l280_124:
    addq %rax, %rbp
    jb .l280_123
    movl %ecx, %edx
.l280_123:
    incq 8(%r15)
    movl %edx, %ebx
    jmp .l280_115
.l280_122:
    testl %ebx, %ebx
    je .l280_125
    movl $34, __lasm_errno(%rip)
    movq %r12, %rbp
.l280_125:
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
    je .l280_76
    cmpb $42, 14(%rsp)
    movq 32(%rsp), %rbp
    je .l280_88
    movq 88(%rsp), %rsi
    movl (%rsi), %edx
    cmpq $40, %rdx
    ja .l280_126
    movq %rdx, %rax
    addq 16(%rsi), %rax
    addl $8, %edx
    movl %edx, (%rsi)
    jmp .l280_127
.l280_76:
    movq 32(%rsp), %rbp
.l280_88:
    movl %eax, 84(%rsp)
    cmpl $4, %edx
    jne .l280_128
.l280_7:
    movb 1(%rbp), %sil
    incq %rbp
    movl %r14d, %eax
    testb %sil, %sil
    jne .l280_1
    jmp .l280_128
.l280_126:
    movq 8(%rsi), %rax
    leaq 8(%rax), %rdx
    movq %rdx, 8(%rsi)
.l280_127:
    movq 48(%rsp), %rdx
    cmpl $112, %edx
    movq (%rax), %rax
    movl $8, %edx
    cmovel %edx, %r13d
    cmpl $2, %r13d
    je .l280_129
    cmpl $4, %r13d
    je .l280_130
    cmpl $8, %r13d
    jne .l280_131
    movq %rcx, (%rax)
    jmp .l280_132
.l280_109:
    testl %edi, %edi
    movl $8, %eax
    cmovel %eax, %edi
    movl $1, %r9d
    jmp .l280_112
.l280_130:
    movl %ecx, (%rax)
    jmp .l280_132
.l280_129:
    movw %cx, (%rax)
    jmp .l280_132
.l280_131:
    movb %cl, (%rax)
    jmp .l280_132
.l280_105:
    cmpl $3, %edx
    movq 16(%rsp), %r14
    je .l280_133
    movl $2139095040, %ecx
    cmpl $2, %edx
    je .l280_134
    cmpl $1, %edx
    jne .l280_135
    movl 112(%rsp), %edx
    cmpl $2147483647, %edx
    je .l280_134
    shll $23, %edx
    movl 116(%rsp), %ecx
    addl %edx, %ecx
    addl $1056964608, %ecx
    jmp .l280_134
.l280_101:
    movq 16(%rsp), %r14
    jmp .l280_104
.l280_103:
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
.l280_104:
    movl 108(%rsp), %edx
    shll $15, %edx
    orl %ecx, %edx
    movl %edx, 72(%rsp)
    fldt 64(%rsp)
    fstpt (%rax)
    jmp .l280_132
.l280_106:
    movabsq $9221120237041090560, %rcx
    jmp .l280_107
.l280_108:
    xorl %ecx, %ecx
.l280_107:
    movl 108(%rsp), %edx
    shlq $63, %rdx
    orq %rcx, %rdx
    movq %rdx, (%rax)
    jmp .l280_132
.l280_133:
    movl $2143289344, %ecx
    jmp .l280_134
.l280_135:
    xorl %ecx, %ecx
.l280_134:
    movl 108(%rsp), %edx
    shll $31, %edx
    orl %ecx, %edx
    movl %edx, (%rax)
.l280_132:
    incl %r14d
    jmp .l280_7
.l280_0:
    xorl %eax, %eax
    jmp .l280_128
.l280_38:
    movq 16(%rsp), %rax
    jmp .l280_128
.l280_33:
    xorl %eax, %eax
    cmpl $1, %r14d
    sbbl %eax, %eax
    orl %r14d, %eax
    testl %ecx, %ecx
    cmovnsl %r14d, %eax
    jmp .l280_128
.l280_36:
    xorl %eax, %eax
    movq 16(%rsp), %rcx
    cmpl $1, %ecx
    sbbl %eax, %eax
    orl %ecx, %eax
.l280_128:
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
    js .l281_0
    movq (%r14), %rax
    movq 16(%r14), %rcx
    cmpq 24(%r14), %rcx
    jne .l281_1
    leaq (%rcx,%rcx), %rdx
    testq %rcx, %rcx
    movl $256, %r15d
    cmovneq %rdx, %r15
    movq %rax, %rdi
    movq %r15, %rsi
    callq realloc
    testq %rax, %rax
    je .l281_2
    movq %rax, (%r14)
    movq %r15, 24(%r14)
    movq 16(%r14), %rcx
.l281_1:
    leaq 1(%rcx), %rdx
    movq %rdx, 16(%r14)
    movb %bl, (%rax,%rcx)
.l281_0:
    movl %ebx, %eax
    popq %rbx
    popq %r14
    popq %r15
    retq
.l281_2:
    movq 32(%r14), %rsi
    movl %ebx, %edi
    callq ungetc
    movl $-1, %ebx
    jmp .l281_0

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
    jae .l282_0
    movq 8(%rsp), %rcx
    movzbl (%rcx,%rax), %edi
    movq %rbx, %rsi
    callq ungetc
.l282_0:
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
    je .l284_0
    movaps %xmm0, 128(%rsp)
    movaps %xmm1, 144(%rsp)
    movaps %xmm2, 160(%rsp)
    movaps %xmm3, 176(%rsp)
    movaps %xmm4, 192(%rsp)
    movaps %xmm5, 208(%rsp)
    movaps %xmm6, 224(%rsp)
    movaps %xmm7, 240(%rsp)
.l284_0:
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
    je .l286_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l286_0:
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
    je .l288_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l288_0:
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
    je .l290_0
    movaps %xmm0, 128(%rsp)
    movaps %xmm1, 144(%rsp)
    movaps %xmm2, 160(%rsp)
    movaps %xmm3, 176(%rsp)
    movaps %xmm4, 192(%rsp)
    movaps %xmm5, 208(%rsp)
    movaps %xmm6, 224(%rsp)
    movaps %xmm7, 240(%rsp)
.l290_0:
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
    je .l292_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l292_0:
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
    je .l296_0
    movaps %xmm0, 128(%rsp)
    movaps %xmm1, 144(%rsp)
    movaps %xmm2, 160(%rsp)
    movaps %xmm3, 176(%rsp)
    movaps %xmm4, 192(%rsp)
    movaps %xmm5, 208(%rsp)
    movaps %xmm6, 224(%rsp)
    movaps %xmm7, 240(%rsp)
.l296_0:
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
    je .l301_0
    leaq -136(%rbp), %rsi
    movq %r13, (%rsi)
    xorl %edi, %edi
    movq $-1, %rdx
    xorl %ecx, %ecx
    xorl %r8d, %r8d
    callq wcsnrtombs
    movq %rax, %r15
.l301_0:
    movl $-1, %ebx
    testq %r14, %r14
    js .l301_1
    testq %r15, %r15
    js .l301_1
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
    je .l301_2
    incq %r15
    xorl %edi, %edi
    movq %r15, %rsi
    callq realloc
    testq %rax, %rax
    je .l301_3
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
    jmp .l301_4
.l301_2:
    movq %r12, %rdi
    movq %rbx, %rsi
    movq -56(%rbp), %rdx
    movl -44(%rbp), %ecx
    movl $1, %r8d
    callq __lasm_scan_file
    movl %eax, %ebx
    jmp .l301_4
.l301_3:
    movl $-1, %ebx
.l301_4:
    movq -64(%rbp), %rsp
.l301_1:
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
    je .l303_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l303_0:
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
    je .l305_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l305_0:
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
    je .l307_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l307_0:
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
    je .l309_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l309_0:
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
    je .l311_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l311_0:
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
    je .l313_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l313_0:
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
    je .l315_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l315_0:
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
    movl $.l321_0, %r10d
    cmovneq %rsi, %r10
    cmoveq %rsi, %rdi
    movq $-2, %rax
    testq %r9, %r9
    je .l321_1
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    movl 4(%r8), %edx
    testl %edx, %edx
    je .l321_2
    movl (%r8), %esi
    xorl %r11d, %r11d
.l321_3:
    leal (%r11,%rdx), %ebx
    subl %r9d, %ebx
    leal -1(%rdx), %ecx
    leaq (%r11,%rcx), %r14
    incq %r14
    leal (%rdx,%rdx,2), %ecx
    leal -6(,%rcx,2), %ecx
.l321_4:
    cmpq %r11, %r9
    je .l321_5
    movzbl (%r10,%r11), %ebp
    movl %ebp, %r15d
    andl $-64, %r15d
    cmpl $128, %r15d
    jne .l321_6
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
    jne .l321_7
    cmpb $3, %dl
    je .l321_8
    movzbl %dl, %r12d
    cmpl $2, %r12d
    jne .l321_7
    cmpl $2048, %r15d
    jb .l321_6
    andl $-2048, %r15d
    cmpl $55296, %r15d
    jne .l321_7
    jmp .l321_6
.l321_8:
    addl $-1114112, %r15d
    cmpl $-1048576, %r15d
    jb .l321_6
.l321_7:
    decl %edx
    addl $-6, %ecx
    incq %r11
    testl %edx, %edx
    jne .l321_4
    movq $0, (%r8)
    testq %rdi, %rdi
    je .l321_9
    movl %ebp, (%rdi)
.l321_9:
    movq %r14, %rax
    jmp .l321_10
.l321_2:
    movzbl (%r10), %esi
    testb %sil, %sil
    js .l321_11
    testq %rdi, %rdi
    je .l321_12
    movl %esi, (%rdi)
.l321_12:
    xorl %eax, %eax
    testl %esi, %esi
    setne %al
    jmp .l321_10
.l321_5:
    movl %esi, (%r8)
    movl %ebx, 4(%r8)
    jmp .l321_10
.l321_11:
    cmpb $-62, %sil
    jae .l321_13
.l321_6:
    movq $0, (%r8)
    movl $84, __lasm_errno(%rip)
    movq $-1, %rax
.l321_10:
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
.l321_1:
    retq
.l321_13:
    movl $1, %edx
    cmpb $-32, %sil
    jb .l321_14
    movl $2, %edx
    cmpb $-16, %sil
    jb .l321_14
    movl $3, %edx
    cmpb $-12, %sil
    ja .l321_6
.l321_14:
    movl $63, %r11d
    movl %edx, %ecx
    shrl %cl, %r11d
    andl %esi, %r11d
    movl %edx, %esi
    shll $24, %esi
    orl %r11d, %esi
    movl $1, %r11d
    jmp .l321_3
    .section .rodata
.l321_0:
    .zero 1
    .balign 4

wcrtomb:
    movl $1, %eax
    testq %rdi, %rdi
    je .l322_0
    cmpl $127, %esi
    ja .l322_1
    movb %sil, (%rdi)
    retq
.l322_1:
    cmpl $1114111, %esi
    ja .l322_2
    movl %esi, %eax
    andl $2095104, %eax
    cmpl $55296, %eax
    je .l322_2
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
.l322_3:
    movl %esi, %r9d
    shrl %cl, %r9d
    andb $63, %r9b
    orb $-128, %r9b
    movb %r9b, 1(%rdi,%r8)
    addl $-6, %ecx
    incq %r8
    cmpq %r8, %rdx
    jne .l322_3
.l322_0:
    retq
.l322_2:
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
    je .l324_0
    xorl %eax, %eax
    cmpl $0, 4(%rdi)
    sete %al
    retq
.l324_0:
    movl $1, %eax
    retq

__ctype_get_mb_cur_max:
    movl $4, %eax
    retq

mbtowc:
    pushq %rax
    movq $0, (%rsp)
    testq %rsi, %rsi
    je .l326_0
    movq %rsp, %rcx
    callq mbrtowc
    movq %rax, %rcx
    testq %rax, %rax
    movq $-1, %rax
    cmovnsq %rcx, %rax
    jmp .l326_1
.l326_0:
    xorl %eax, %eax
.l326_1:
    popq %rcx
    retq

mblen:
    pushq %rax
    movq $0, (%rsp)
    testq %rdi, %rdi
    je .l327_0
    movq %rsi, %rdx
    movq %rdi, %rsi
    movq %rsp, %rcx
    xorl %edi, %edi
    callq mbrtowc
    movq %rax, %rcx
    testq %rax, %rax
    movq $-1, %rax
    cmovnsq %rcx, %rax
    jmp .l327_1
.l327_0:
    xorl %eax, %eax
.l327_1:
    popq %rcx
    retq

wctomb:
    testq %rdi, %rdi
    je .l328_0
    pushq %rax
    callq wcrtomb
    addq $8, %rsp
    retq
.l328_0:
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
    jne .l329_0
    cmpq %rbx, %r15
    jae .l329_0
    movq %r8, %r13
    xorl %r14d, %r14d
.l329_1:
    movq %rbx, %rdx
    subq %r15, %rdx
    leaq 12(%rsp), %rdi
    movq %r15, %rsi
    movq %r13, %rcx
    callq mbrtowc
    cmpq $-2, %rax
    je .l329_2
    testq %rax, %rax
    js .l329_3
    testq %r12, %r12
    je .l329_4
    movl 12(%rsp), %ecx
    movl %ecx, (%r12,%r14,4)
    testq %rax, %rax
    jne .l329_5
    jmp .l329_6
.l329_4:
    testq %rax, %rax
    je .l329_7
.l329_5:
    testq %r12, %r12
    sete %cl
    addq %rax, %r15
    incq %r14
    cmpq %rbp, %r14
    setb %al
    orb %cl, %al
    cmpb $1, %al
    jne .l329_0
    cmpq %rbx, %r15
    jb .l329_1
    jmp .l329_0
.l329_2:
    movq %rbx, %r15
    jmp .l329_0
.l329_3:
    movq $-1, %r14
.l329_0:
    testq %r12, %r12
    je .l329_7
.l329_8:
    movq 16(%rsp), %rax
    movq %r15, (%rax)
.l329_7:
    movq %r14, %rax
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l329_6:
    xorl %r15d, %r15d
    jmp .l329_8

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
    je .l332_0
    movq %rcx, %r12
    movq %rdx, %r13
    xorl %r14d, %r14d
    leaq 12(%rsp), %rbp
.l332_1:
    movl (%rbx), %esi
    movq %rbp, %rdi
    callq wcrtomb
    testq %rax, %rax
    js .l332_2
    leaq (%rax,%r14), %rcx
    testq %r15, %r15
    je .l332_3
    cmpq %r12, %rcx
    ja .l332_4
.l332_3:
    testq %r15, %r15
    je .l332_5
    testq %rax, %rax
    je .l332_5
    leaq (%r15,%r14), %rdx
    xorl %esi, %esi
.l332_6:
    movb 12(%rsp,%rsi), %dil
    movb %dil, (%rdx,%rsi)
    incq %rsi
    cmpq %rax, %rsi
    jl .l332_6
.l332_5:
    cmpl $0, (%rbx)
    je .l332_7
    decq %r13
    addq $4, %rbx
    movq %rcx, %r14
    testq %r13, %r13
    jne .l332_1
    jmp .l332_8
.l332_0:
    xorl %ecx, %ecx
.l332_8:
    movq %rcx, %r14
    jmp .l332_9
.l332_2:
    movq $-1, %r14
.l332_9:
    testq %r15, %r15
    je .l332_10
.l332_4:
    movq 16(%rsp), %rax
    movq %rbx, (%rax)
.l332_10:
    movq %r14, %rax
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l332_7:
    testq %r15, %r15
    je .l332_10
    xorl %ebx, %ebx
    jmp .l332_4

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
.l339_0:
    cmpl $0, 4(%rdi,%rax,4)
    leaq 1(%rax), %rax
    jne .l339_0
    retq

wcsnlen:
    xorl %eax, %eax
    testq %rsi, %rsi
    je .l340_0
.l340_1:
    cmpl $0, (%rdi,%rax,4)
    je .l340_0
    incq %rax
    cmpq %rax, %rsi
    jne .l340_1
    movq %rsi, %rax
.l340_0:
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
    je .l343_0
    xorl %ecx, %ecx
.l343_1:
    movl %esi, (%rax,%rcx,4)
    incq %rcx
    cmpq %rcx, %rdx
    jne .l343_1
.l343_0:
    retq

wmemchr:
    testq %rdx, %rdx
    je .l344_0
    movq %rdi, %rax
.l344_1:
    cmpl %esi, (%rax)
    je .l344_2
    addq $4, %rax
    decq %rdx
    jne .l344_1
.l344_0:
    xorl %eax, %eax
.l344_2:
    retq

wmemcmp:
    testq %rdx, %rdx
    je .l345_0
    xorl %eax, %eax
.l345_1:
    movl (%rsi,%rax,4), %ecx
    cmpl %ecx, (%rdi,%rax,4)
    jne .l345_2
    incq %rax
    cmpq %rax, %rdx
    jne .l345_1
.l345_0:
    xorl %eax, %eax
    retq
.l345_2:
    setge %al
    movzbl %al, %eax
    leal -1(,%rax,2), %eax
    retq

wcpcpy:
    movq %rdi, %rax
    movl (%rsi), %ecx
    movl %ecx, (%rdi)
    testl %ecx, %ecx
    je .l346_0
    addq $4, %rsi
.l346_1:
    movl (%rsi), %ecx
    movl %ecx, 4(%rax)
    addq $4, %rax
    addq $4, %rsi
    testl %ecx, %ecx
    jne .l346_1
.l346_0:
    retq

wcscpy:
    movq %rdi, %rax
    movl (%rsi), %ecx
    movl %ecx, (%rdi)
    testl %ecx, %ecx
    je .l347_0
    movl $4, %ecx
.l347_1:
    movl (%rsi,%rcx), %edx
    movl %edx, (%rax,%rcx)
    addq $4, %rcx
    testl %edx, %edx
    jne .l347_1
.l347_0:
    retq

wcsncpy:
    movq %rdi, %rax
    xorl %ecx, %ecx
    testq %rdx, %rdx
    je .l348_0
.l348_1:
    movl (%rsi,%rcx,4), %edi
    testl %edi, %edi
    je .l348_0
    movl %edi, (%rax,%rcx,4)
    incq %rcx
    cmpq %rcx, %rdx
    jne .l348_1
    jmp .l348_2
.l348_0:
    cmpq %rdx, %rcx
    jae .l348_2
.l348_3:
    movl $0, (%rax,%rcx,4)
    incq %rcx
    cmpq %rcx, %rdx
    jne .l348_3
.l348_2:
    retq

wcscat:
    movq %rdi, %rax
    movq %rdi, %rcx
.l349_0:
    cmpl $0, (%rcx)
    leaq 4(%rcx), %rcx
    jne .l349_0
    movl (%rsi), %edx
    movl %edx, -4(%rcx)
    testl %edx, %edx
    je .l349_1
    addq $4, %rsi
.l349_2:
    movl (%rsi), %edx
    movl %edx, (%rcx)
    addq $4, %rsi
    addq $4, %rcx
    testl %edx, %edx
    jne .l349_2
.l349_1:
    retq

wcsncat:
    pushq %r15
    pushq %r14
    pushq %rbx
    movq %rdi, %rbx
    leaq -4(%rdi), %r14
.l350_0:
    cmpl $0, 4(%r14)
    leaq 4(%r14), %r14
    jne .l350_0
    xorl %r15d, %r15d
    testq %rdx, %rdx
    je .l350_1
.l350_2:
    cmpl $0, (%rsi,%r15,4)
    je .l350_1
    incq %r15
    cmpq %r15, %rdx
    jne .l350_2
    movq %rdx, %r15
.l350_1:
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
    je .l351_0
    decq %rdx
    xorl %ecx, %ecx
    xorl %eax, %eax
.l351_1:
    movl (%rdi,%rcx,4), %r8d
    cmpl (%rsi,%rcx,4), %r8d
    jne .l351_2
    testl %r8d, %r8d
    je .l351_3
    leaq 1(%rcx), %r8
    cmpq %rcx, %rdx
    movq %r8, %rcx
    jne .l351_1
.l351_3:
    retq
.l351_0:
    xorl %eax, %eax
    retq
.l351_2:
    setge %al
    movzbl %al, %eax
    leal -1(,%rax,2), %eax
    retq

wcscmp:
    xorl %ecx, %ecx
    xorl %eax, %eax
.l352_0:
    movl (%rdi,%rcx,4), %edx
    cmpl (%rsi,%rcx,4), %edx
    jne .l352_1
    testl %edx, %edx
    je .l352_2
    leaq 1(%rcx), %rdx
    cmpq $-2, %rcx
    movq %rdx, %rcx
    jne .l352_0
.l352_2:
    retq
.l352_1:
    setge %al
    movzbl %al, %eax
    leal -1(,%rax,2), %eax
    retq

wcscoll:
    xorl %ecx, %ecx
    xorl %eax, %eax
.l353_0:
    movl (%rdi,%rcx,4), %edx
    cmpl (%rsi,%rcx,4), %edx
    jne .l353_1
    testl %edx, %edx
    je .l353_2
    leaq 1(%rcx), %rdx
    cmpq $-2, %rcx
    movq %rdx, %rcx
    jne .l353_0
.l353_2:
    retq
.l353_1:
    setge %al
    movzbl %al, %eax
    leal -1(,%rax,2), %eax
    retq

wcschr:
    movq %rdi, %rax
    movl (%rdi), %ecx
.l354_0:
    cmpl %esi, %ecx
    je .l354_1
    testl %ecx, %ecx
    je .l354_2
    movl 4(%rax), %ecx
    addq $4, %rax
    jmp .l354_0
.l354_2:
    xorl %eax, %eax
.l354_1:
    retq

wcsrchr:
    xorl %eax, %eax
.l355_0:
    movl (%rdi), %ecx
    cmpl %esi, %ecx
    cmoveq %rdi, %rax
    addq $4, %rdi
    testl %ecx, %ecx
    jne .l355_0
    retq

wcsspn:
    movl (%rdi), %ecx
    testl %ecx, %ecx
    je .l356_0
    movl (%rsi), %edx
    addq $4, %rsi
    xorl %eax, %eax
.l356_1:
    cmpl %ecx, %edx
    je .l356_2
    movq %rsi, %r8
    movl %edx, %r9d
.l356_3:
    testl %r9d, %r9d
    je .l356_4
    movl (%r8), %r9d
    addq $4, %r8
    cmpl %ecx, %r9d
    jne .l356_3
.l356_2:
    movl 4(%rdi,%rax,4), %ecx
    incq %rax
    testl %ecx, %ecx
    jne .l356_1
.l356_4:
    retq
.l356_0:
    xorl %eax, %eax
    retq

wcscspn:
    movl (%rdi), %ecx
    testl %ecx, %ecx
    je .l357_0
    movl (%rsi), %edx
    addq $4, %rsi
    xorl %eax, %eax
.l357_1:
    cmpl %ecx, %edx
    je .l357_2
    movq %rsi, %r8
    movl %edx, %r9d
.l357_3:
    testl %r9d, %r9d
    je .l357_4
    movl (%r8), %r9d
    addq $4, %r8
    cmpl %ecx, %r9d
    jne .l357_3
    jmp .l357_2
.l357_4:
    movl 4(%rdi,%rax,4), %ecx
    incq %rax
    testl %ecx, %ecx
    jne .l357_1
    jmp .l357_2
.l357_0:
    xorl %eax, %eax
.l357_2:
    retq

wcspbrk:
    movl (%rdi), %ecx
    testl %ecx, %ecx
    je .l358_0
    movl (%rsi), %edx
    addq $4, %rsi
    xorl %eax, %eax
.l358_1:
    cmpl %ecx, %edx
    je .l358_2
    movq %rsi, %r8
    movl %edx, %r9d
.l358_3:
    testl %r9d, %r9d
    je .l358_4
    movl (%r8), %r9d
    addq $4, %r8
    cmpl %ecx, %r9d
    jne .l358_3
    jmp .l358_2
.l358_4:
    movl 4(%rdi,%rax,4), %ecx
    incq %rax
    testl %ecx, %ecx
    jne .l358_1
    jmp .l358_2
.l358_0:
    xorl %eax, %eax
.l358_2:
    leaq (%rdi,%rax,4), %rcx
    xorl %eax, %eax
    cmpl $0, (%rcx)
    cmovneq %rcx, %rax
    retq

wcsstr:
    movq %rdi, %rax
    xorl %ecx, %ecx
.l359_0:
    cmpl $0, (%rsi,%rcx,4)
    leaq 1(%rcx), %rcx
    jne .l359_0
    cmpq $1, %rcx
    jne .l359_1
.l359_2:
    retq
.l359_1:
    movl $2, %edx
.l359_3:
    movl -8(%rax,%rdx,4), %edi
    cmpl -8(%rsi,%rdx,4), %edi
    jne .l359_4
    testl %edi, %edi
    je .l359_2
    leaq 1(%rdx), %rdi
    cmpq %rdx, %rcx
    movq %rdi, %rdx
    jne .l359_3
    jmp .l359_2
.l359_4:
    cmpl $0, (%rax)
    je .l359_5
    addq $4, %rax
    jmp .l359_1
.l359_5:
    xorl %eax, %eax
    retq

wcstok:
    testq %rdi, %rdi
    jne .l360_0
    movq (%rdx), %rdi
    testq %rdi, %rdi
    je .l360_1
.l360_0:
    movl (%rdi), %ecx
    testl %ecx, %ecx
    je .l360_2
    movl (%rsi), %eax
    leaq 4(%rsi), %r9
    xorl %r8d, %r8d
.l360_3:
    cmpl %ecx, %eax
    je .l360_4
    movq %r9, %r10
    movl %eax, %r11d
.l360_5:
    testl %r11d, %r11d
    je .l360_6
    movl (%r10), %r11d
    addq $4, %r10
    cmpl %ecx, %r11d
    jne .l360_5
.l360_4:
    movl 4(%rdi,%r8,4), %ecx
    incq %r8
    testl %ecx, %ecx
    jne .l360_3
.l360_2:
    movq $0, (%rdx)
.l360_1:
    xorl %eax, %eax
    retq
.l360_6:
    leaq (%rdi,%r8,4), %rax
    movl (%rsi), %r8d
    addq $4, %rsi
    xorl %edi, %edi
.l360_7:
    cmpl %ecx, %r8d
    je .l360_8
    movq %rsi, %r9
    movl %r8d, %r10d
.l360_9:
    testl %r10d, %r10d
    je .l360_10
    movl (%r9), %r10d
    addq $4, %r9
    cmpl %ecx, %r10d
    jne .l360_9
    jmp .l360_8
.l360_10:
    movl 4(%rax,%rdi,4), %ecx
    incq %rdi
    testl %ecx, %ecx
    jne .l360_7
.l360_8:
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
.l361_0:
    cmpl $0, (%rbx,%r14)
    leaq 4(%r14), %r14
    jne .l361_0
    movq %r14, %rdi
    callq malloc
    testq %rax, %rax
    je .l361_1
    movq %rax, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    addq $8, %rsp
    popq %rbx
    popq %r14
    jmp memcpy
.l361_1:
    xorl %eax, %eax
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq

__lasm_in_class:
    xorl %eax, %eax
    cmpl $0, __lasm_utf8(%rip)
    je .l362_0
    testl %edx, %edx
    jle .l362_0
    xorl %eax, %eax
.l362_1:
    leal (%rax,%rdx), %r8d
    movl %r8d, %ecx
    shrl $31, %ecx
    addl %r8d, %ecx
    sarl %ecx
    movslq %ecx, %r8
    cmpl %edi, (%rsi,%r8,4)
    ja .l362_2
    incl %ecx
    movl %ecx, %eax
    jmp .l362_3
.l362_2:
    movl %ecx, %edx
.l362_3:
    cmpl %edx, %eax
    jl .l362_1
    andl $1, %eax
.l362_0:
    retq

__lasm_other_case:
    cmpl $0, __lasm_utf8(%rip)
    je .l363_0
    xorl %eax, %eax
    testl %edx, %edx
    jle .l363_1
    movl %edx, %ecx
.l363_2:
    leal (%rcx,%rax), %r9d
    movl %r9d, %r8d
    shrl $31, %r8d
    addl %r9d, %r8d
    sarl %r8d
    leal 1(,%r8,4), %r9d
    movslq %r9d, %r9
    cmpl %edi, (%rsi,%r9,4)
    jb .l363_3
    movl %r8d, %ecx
    jmp .l363_4
.l363_3:
    incl %r8d
    movl %r8d, %eax
.l363_4:
    cmpl %ecx, %eax
    jl .l363_2
.l363_1:
    cmpl %edx, %eax
    jge .l363_0
    shll $2, %eax
    movslq %eax, %rcx
    movl %edi, %eax
    subl (%rsi,%rcx,4), %eax
    jb .l363_0
    xorl %edx, %edx
    divl 8(%rsi,%rcx,4)
    testl %edx, %edx
    jne .l363_0
    addl 12(%rsi,%rcx,4), %edi
.l363_0:
    movl %edi, %eax
    retq

towlower:
    cmpl $127, %edi
    ja .l364_0
    leal -65(%rdi), %ecx
    leal 32(%rdi), %eax
    cmpl $26, %ecx
    cmovael %edi, %eax
    retq
.l364_0:
    movl $__lasm_to_lower, %esi
    movl $182, %edx
    jmp __lasm_other_case

towupper:
    cmpl $127, %edi
    ja .l365_0
    leal -97(%rdi), %ecx
    leal -32(%rdi), %eax
    cmpl $26, %ecx
    cmovael %edi, %eax
    retq
.l365_0:
    movl $__lasm_to_upper, %esi
    movl $200, %edx
    jmp __lasm_other_case

iswupper:
    cmpl $127, %edi
    ja .l366_0
    addl $-65, %edi
    xorl %eax, %eax
    cmpl $26, %edi
    setb %al
    retq
.l366_0:
    movl $__lasm_wide_upper, %esi
    movl $1308, %edx
    jmp __lasm_in_class

iswlower:
    cmpl $127, %edi
    ja .l367_0
    addl $-97, %edi
    xorl %eax, %eax
    cmpl $26, %edi
    setb %al
    retq
.l367_0:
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
    ja .l369_0
    orl $32, %edi
    addl $-97, %edi
    xorl %eax, %eax
    cmpl $26, %edi
    setb %al
    retq
.l369_0:
    movl $__lasm_wide_alpha, %esi
    movl $1544, %edx
    jmp __lasm_in_class

iswalnum:
    leal -58(%rdi), %ecx
    movl $1, %eax
    cmpl $-11, %ecx
    ja .l370_0
    cmpl $127, %edi
    ja .l370_1
    orl $32, %edi
    addl $-97, %edi
    xorl %eax, %eax
    cmpl $26, %edi
    setb %al
.l370_0:
    retq
.l370_1:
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
    jb .l372_0
    cmpl $0, __lasm_utf8(%rip)
    je .l372_0
    movl $1, %eax
    cmpl $5760, %edi
    je .l372_1
    cmpl $8199, %edi
    je .l372_2
    leal -8192(%rdi), %ecx
    cmpl $11, %ecx
    jb .l372_1
.l372_2:
    leal -8232(%rdi), %ecx
    cmpl $55, %ecx
    ja .l372_3
    movabsq $36028797018963971, %rdx
    btq %rcx, %rdx
    jb .l372_1
.l372_3:
    cmpl $12288, %edi
    jne .l372_4
.l372_1:
    retq
.l372_0:
    cmpl $32, %edi
    sete %al
    addl $-9, %edi
    cmpl $5, %edi
    setb %cl
    orb %al, %cl
    movzbl %cl, %eax
    retq
.l372_4:
    xorl %eax, %eax
    retq

iswblank:
    pushq %rbx
    movl %edi, %ebx
    cmpl $127, %edi
    ja .l373_0
    cmpl $32, %ebx
    sete %cl
    cmpl $9, %ebx
    sete %al
    orb %cl, %al
    jmp .l373_1
.l373_0:
    movl %ebx, %edi
    callq iswspace
    testl %eax, %eax
    setne %cl
    andl $-2, %ebx
    cmpl $8232, %ebx
    setne %al
    andb %cl, %al
.l373_1:
    movzbl %al, %eax
    popq %rbx
    retq

iswcntrl:
    movl $1, %eax
    cmpl $32, %edi
    jb .l374_0
    cmpl $127, %edi
    je .l374_0
    cmpl $0, __lasm_utf8(%rip)
    je .l374_1
    movl %edi, %eax
    andl $-32, %eax
    cmpl $128, %eax
    sete %al
    andl $-2, %edi
    cmpl $8232, %edi
    sete %cl
    orb %al, %cl
    movzbl %cl, %eax
.l374_0:
    retq
.l374_1:
    xorl %eax, %eax
    retq

iswgraph:
    cmpl $127, %edi
    ja .l375_0
    addl $-33, %edi
    xorl %eax, %eax
    cmpl $94, %edi
    setb %al
    retq
.l375_0:
    movl $__lasm_wide_graph, %esi
    movl $1426, %edx
    jmp __lasm_in_class

iswprint:
    pushq %rbx
    movl %edi, %ebx
    cmpl $127, %edi
    ja .l376_0
    addl $-32, %ebx
    xorl %eax, %eax
    cmpl $95, %ebx
    setb %al
    jmp .l376_1
.l376_0:
    movl $__lasm_wide_graph, %esi
    movl %ebx, %edi
    movl $1426, %edx
    callq __lasm_in_class
    movl %eax, %ecx
    movl $1, %eax
    testl %ecx, %ecx
    je .l376_2
.l376_1:
    popq %rbx
    retq
.l376_2:
    movl %ebx, %edi
    popq %rbx
    jmp iswblank

iswpunct:
    pushq %rbx
    movl %edi, %ebx
    cmpl $127, %edi
    ja .l377_0
    leal -33(%rbx), %ecx
    xorl %eax, %eax
    cmpl $94, %ecx
    setb %al
    jmp .l377_1
.l377_0:
    movl $__lasm_wide_graph, %esi
    movl %ebx, %edi
    movl $1426, %edx
    callq __lasm_in_class
.l377_1:
    testl %eax, %eax
    je .l377_2
    movl %ebx, %edi
    callq iswalnum
    xorl $1, %eax
    jmp .l377_3
.l377_2:
    xorl %eax, %eax
.l377_3:
    popq %rbx
    retq

wcwidth:
    pushq %rbx
    movl %edi, %ebx
    cmpl $127, %edi
    ja .l378_0
    leal -32(%rbx), %eax
    xorl %ecx, %ecx
    negl %ebx
    sbbl %ecx, %ecx
    cmpl $95, %eax
    movl $1, %eax
    cmovael %ecx, %eax
    jmp .l378_1
.l378_0:
    movl $__lasm_wide_none, %esi
    movl %ebx, %edi
    movl $712, %edx
    callq __lasm_in_class
    movl %eax, %ecx
    xorl %eax, %eax
    testl %ecx, %ecx
    jne .l378_1
    movl $__lasm_wide_double, %esi
    movl %ebx, %edi
    movl $254, %edx
    callq __lasm_in_class
    movl %eax, %ecx
    movl $2, %eax
    testl %ecx, %ecx
    jne .l378_1
    movl %ebx, %edi
    callq iswprint
    movl %eax, %ecx
    xorl %eax, %eax
    cmpl $1, %ecx
    sbbl %eax, %eax
    orl $1, %eax
.l378_1:
    popq %rbx
    retq

wcswidth:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    pushq %rax
    testq %rsi, %rsi
    je .l379_0
    movq %rsi, %r14
    movq %rdi, %r15
    xorl %r12d, %r12d
    xorl %ebx, %ebx
.l379_1:
    movl (%r15,%r12,4), %edi
    testl %edi, %edi
    je .l379_2
    callq wcwidth
    testl %eax, %eax
    js .l379_3
    addl %eax, %ebx
    incq %r12
    cmpq %r12, %r14
    jne .l379_1
    jmp .l379_2
.l379_0:
    xorl %ebx, %ebx
    jmp .l379_2
.l379_3:
    movl $-1, %ebx
.l379_2:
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
.l380_0:
    movq %r14, %rdi
    movq %r15, %rsi
    callq strcmp
    testl %eax, %eax
    je .l380_1
    incq %rbx
    addq $8, %r15
    cmpq $13, %rbx
    jne .l380_0
    xorl %ebx, %ebx
.l380_1:
    movq %rbx, %rax
    popq %rbx
    popq %r14
    popq %r15
    retq

iswctype:
    cmpq $6, %rsi
    jg .l381_0
    cmpq $3, %rsi
    jg .l381_1
    cmpq $1, %rsi
    je .l381_2
    cmpq $2, %rsi
    je .l381_3
    movl $0, %eax
    cmpq $3, %rsi
    jne .l381_4
    jmp iswblank
.l381_0:
    cmpq $9, %rsi
    jg .l381_5
    cmpq $7, %rsi
    je .l381_6
    cmpq $8, %rsi
    je .l381_7
    movl $0, %eax
    cmpq $9, %rsi
    jne .l381_4
    jmp iswpunct
.l381_1:
    cmpq $4, %rsi
    je .l381_8
    cmpq $5, %rsi
    je .l381_9
    movl $0, %eax
    cmpq $6, %rsi
    jne .l381_4
    cmpl $127, %edi
    ja .l381_10
    addl $-33, %edi
    xorl %eax, %eax
    cmpl $94, %edi
    jmp .l381_11
.l381_5:
    cmpq $10, %rsi
    je .l381_12
    cmpq $11, %rsi
    je .l381_13
    movl $0, %eax
    cmpq $12, %rsi
    jne .l381_4
    leal -48(%rdi), %eax
    cmpl $10, %eax
    setb %al
    orl $32, %edi
    addl $-97, %edi
    cmpl $6, %edi
    setb %cl
    jmp .l381_14
.l381_2:
    jmp iswalnum
.l381_6:
    cmpl $127, %edi
    jbe .l381_15
    movl $__lasm_wide_lower, %esi
    movl $1342, %edx
    jmp __lasm_in_class
.l381_8:
    movl $1, %eax
    cmpl $32, %edi
    jb .l381_4
    cmpl $127, %edi
    je .l381_4
    cmpl $0, __lasm_utf8(%rip)
    movl $0, %eax
    je .l381_4
    movl %edi, %eax
    andl $-32, %eax
    cmpl $128, %eax
    sete %al
    andl $-2, %edi
    cmpl $8232, %edi
    sete %cl
.l381_14:
    orb %al, %cl
    movzbl %cl, %eax
    retq
.l381_12:
    jmp iswspace
.l381_3:
    cmpl $127, %edi
    ja .l381_16
    orl $32, %edi
.l381_15:
    addl $-97, %edi
    jmp .l381_17
.l381_7:
    jmp iswprint
.l381_9:
    addl $-48, %edi
    xorl %eax, %eax
    cmpl $10, %edi
    jmp .l381_11
.l381_13:
    cmpl $127, %edi
    ja .l381_18
    addl $-65, %edi
.l381_17:
    xorl %eax, %eax
    cmpl $26, %edi
.l381_11:
    setb %al
.l381_4:
    retq
.l381_10:
    movl $__lasm_wide_graph, %esi
    movl $1426, %edx
    jmp __lasm_in_class
.l381_16:
    movl $__lasm_wide_alpha, %esi
    movl $1544, %edx
    jmp __lasm_in_class
.l381_18:
    movl $__lasm_wide_upper, %esi
    movl $1308, %edx
    jmp __lasm_in_class

wctrans:
    pushq %rbx
    movq %rdi, %rbx
    movl $.l382_0, %esi
    callq strcmp
    testl %eax, %eax
    je .l382_1
    movl $.l382_2, %esi
    movq %rbx, %rdi
    callq strcmp
    movl %eax, %ecx
    xorl %eax, %eax
    testl %ecx, %ecx
    sete %al
    addl %eax, %eax
    jmp .l382_3
.l382_1:
    movl $1, %eax
.l382_3:
    popq %rbx
    retq
    .section .rodata
.l382_0:
    .asciz "tolower"
.l382_2:
    .asciz "toupper"
    .balign 4

towctrans:
    cmpq $2, %rsi
    je .l383_0
    cmpq $1, %rsi
    jne .l383_1
    cmpl $127, %edi
    ja .l383_2
    leal -65(%rdi), %eax
    leal 32(%rdi), %ecx
    jmp .l383_3
.l383_0:
    cmpl $127, %edi
    ja .l383_4
    leal -97(%rdi), %eax
    leal -32(%rdi), %ecx
.l383_3:
    cmpl $26, %eax
    cmovael %edi, %ecx
    movl %ecx, %edi
.l383_1:
    movl %edi, %eax
    retq
.l383_2:
    movl $__lasm_to_lower, %esi
    movl $182, %edx
    jmp __lasm_other_case
.l383_4:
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
.l384_0:
    movl (%r14,%r15), %edi
    cmpl $127, %edi
    ja .l384_1
    leal -65(%rdi), %eax
    leal 32(%rdi), %ebp
    cmpl $26, %eax
    cmovael %edi, %ebp
    jmp .l384_2
.l384_1:
    movl $__lasm_to_lower, %esi
    movl $182, %edx
    callq __lasm_other_case
    movl %eax, %ebp
.l384_2:
    movl (%rbx,%r15), %edi
    cmpl $127, %edi
    ja .l384_3
    leal -65(%rdi), %ecx
    leal 32(%rdi), %eax
    cmpl $26, %ecx
    cmovael %edi, %eax
    jmp .l384_4
.l384_3:
    movl $__lasm_to_lower, %esi
    movl $182, %edx
    callq __lasm_other_case
.l384_4:
    cmpl %eax, %ebp
    jne .l384_5
    testl %ebp, %ebp
    je .l384_6
    addq $4, %r15
    jmp .l384_0
.l384_5:
    xorl %ecx, %ecx
    cmpl %eax, %ebp
    sbbl %ecx, %ecx
    orl $1, %ecx
    jmp .l384_7
.l384_6:
    xorl %ecx, %ecx
.l384_7:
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
.l385_0:
    movl (%r14,%r13,4), %r12d
    cmpl $127, %r12d
    jg .l385_1
    leal -58(%r12), %eax
    cmpl $-11, %eax
    ja .l385_2
    movl %r12d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l385_2
.l385_1:
    movl %r12d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l385_2
    addl $-40, %r12d
    cmpl $55, %r12d
    ja .l385_3
    btq %r12, %r15
    jae .l385_3
.l385_2:
    incq %r13
    jmp .l385_0
.l385_3:
    movq %rsp, %r12
    leaq 16(%r13), %rax
    andq $-16, %rax
    subq %rax, %r12
    movq %r12, %rsp
    testq %r13, %r13
    je .l385_4
    xorl %eax, %eax
.l385_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r12,%rax)
    incq %rax
    cmpq %rax, %r13
    jne .l385_5
.l385_4:
    movb $0, (%r12,%r13)
    leaq -56(%rbp), %rsi
    movq %r12, %rdi
    movl -44(%rbp), %edx
    callq strtol
    testq %rbx, %rbx
    je .l385_6
    movq -56(%rbp), %rcx
    subq %r12, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l385_6:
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
.l386_0:
    movl (%r14,%r13,4), %r12d
    cmpl $127, %r12d
    jg .l386_1
    leal -58(%r12), %eax
    cmpl $-11, %eax
    ja .l386_2
    movl %r12d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l386_2
.l386_1:
    movl %r12d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l386_2
    addl $-40, %r12d
    cmpl $55, %r12d
    ja .l386_3
    btq %r12, %r15
    jae .l386_3
.l386_2:
    incq %r13
    jmp .l386_0
.l386_3:
    movq %rsp, %r12
    leaq 16(%r13), %rax
    andq $-16, %rax
    subq %rax, %r12
    movq %r12, %rsp
    testq %r13, %r13
    je .l386_4
    xorl %eax, %eax
.l386_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r12,%rax)
    incq %rax
    cmpq %rax, %r13
    jne .l386_5
.l386_4:
    movb $0, (%r12,%r13)
    leaq -56(%rbp), %rsi
    movq %r12, %rdi
    movl -44(%rbp), %edx
    callq __isoc23_strtol
    testq %rbx, %rbx
    je .l386_6
    movq -56(%rbp), %rcx
    subq %r12, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l386_6:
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
.l387_0:
    movl (%r14,%r13,4), %r12d
    cmpl $127, %r12d
    jg .l387_1
    leal -58(%r12), %eax
    cmpl $-11, %eax
    ja .l387_2
    movl %r12d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l387_2
.l387_1:
    movl %r12d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l387_2
    addl $-40, %r12d
    cmpl $55, %r12d
    ja .l387_3
    btq %r12, %r15
    jae .l387_3
.l387_2:
    incq %r13
    jmp .l387_0
.l387_3:
    movq %rsp, %r12
    leaq 16(%r13), %rax
    andq $-16, %rax
    subq %rax, %r12
    movq %r12, %rsp
    testq %r13, %r13
    je .l387_4
    xorl %eax, %eax
.l387_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r12,%rax)
    incq %rax
    cmpq %rax, %r13
    jne .l387_5
.l387_4:
    movb $0, (%r12,%r13)
    leaq -56(%rbp), %rsi
    movq %r12, %rdi
    movl -44(%rbp), %edx
    callq strtoul
    testq %rbx, %rbx
    je .l387_6
    movq -56(%rbp), %rcx
    subq %r12, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l387_6:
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
.l388_0:
    movl (%r14,%r13,4), %r12d
    cmpl $127, %r12d
    jg .l388_1
    leal -58(%r12), %eax
    cmpl $-11, %eax
    ja .l388_2
    movl %r12d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l388_2
.l388_1:
    movl %r12d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l388_2
    addl $-40, %r12d
    cmpl $55, %r12d
    ja .l388_3
    btq %r12, %r15
    jae .l388_3
.l388_2:
    incq %r13
    jmp .l388_0
.l388_3:
    movq %rsp, %r12
    leaq 16(%r13), %rax
    andq $-16, %rax
    subq %rax, %r12
    movq %r12, %rsp
    testq %r13, %r13
    je .l388_4
    xorl %eax, %eax
.l388_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r12,%rax)
    incq %rax
    cmpq %rax, %r13
    jne .l388_5
.l388_4:
    movb $0, (%r12,%r13)
    leaq -56(%rbp), %rsi
    movq %r12, %rdi
    movl -44(%rbp), %edx
    callq __isoc23_strtoul
    testq %rbx, %rbx
    je .l388_6
    movq -56(%rbp), %rcx
    subq %r12, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l388_6:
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
.l389_0:
    movl (%r14,%r13,4), %r12d
    cmpl $127, %r12d
    jg .l389_1
    leal -58(%r12), %eax
    cmpl $-11, %eax
    ja .l389_2
    movl %r12d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l389_2
.l389_1:
    movl %r12d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l389_2
    addl $-40, %r12d
    cmpl $55, %r12d
    ja .l389_3
    btq %r12, %r15
    jae .l389_3
.l389_2:
    incq %r13
    jmp .l389_0
.l389_3:
    movq %rsp, %r12
    leaq 16(%r13), %rax
    andq $-16, %rax
    subq %rax, %r12
    movq %r12, %rsp
    testq %r13, %r13
    je .l389_4
    xorl %eax, %eax
.l389_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r12,%rax)
    incq %rax
    cmpq %rax, %r13
    jne .l389_5
.l389_4:
    movb $0, (%r12,%r13)
    leaq -56(%rbp), %rsi
    movq %r12, %rdi
    movl -44(%rbp), %edx
    callq strtoll
    testq %rbx, %rbx
    je .l389_6
    movq -56(%rbp), %rcx
    subq %r12, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l389_6:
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
.l390_0:
    movl (%r14,%r13,4), %r12d
    cmpl $127, %r12d
    jg .l390_1
    leal -58(%r12), %eax
    cmpl $-11, %eax
    ja .l390_2
    movl %r12d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l390_2
.l390_1:
    movl %r12d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l390_2
    addl $-40, %r12d
    cmpl $55, %r12d
    ja .l390_3
    btq %r12, %r15
    jae .l390_3
.l390_2:
    incq %r13
    jmp .l390_0
.l390_3:
    movq %rsp, %r12
    leaq 16(%r13), %rax
    andq $-16, %rax
    subq %rax, %r12
    movq %r12, %rsp
    testq %r13, %r13
    je .l390_4
    xorl %eax, %eax
.l390_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r12,%rax)
    incq %rax
    cmpq %rax, %r13
    jne .l390_5
.l390_4:
    movb $0, (%r12,%r13)
    leaq -56(%rbp), %rsi
    movq %r12, %rdi
    movl -44(%rbp), %edx
    callq __isoc23_strtoll
    testq %rbx, %rbx
    je .l390_6
    movq -56(%rbp), %rcx
    subq %r12, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l390_6:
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
.l391_0:
    movl (%r14,%r13,4), %r12d
    cmpl $127, %r12d
    jg .l391_1
    leal -58(%r12), %eax
    cmpl $-11, %eax
    ja .l391_2
    movl %r12d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l391_2
.l391_1:
    movl %r12d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l391_2
    addl $-40, %r12d
    cmpl $55, %r12d
    ja .l391_3
    btq %r12, %r15
    jae .l391_3
.l391_2:
    incq %r13
    jmp .l391_0
.l391_3:
    movq %rsp, %r12
    leaq 16(%r13), %rax
    andq $-16, %rax
    subq %rax, %r12
    movq %r12, %rsp
    testq %r13, %r13
    je .l391_4
    xorl %eax, %eax
.l391_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r12,%rax)
    incq %rax
    cmpq %rax, %r13
    jne .l391_5
.l391_4:
    movb $0, (%r12,%r13)
    leaq -56(%rbp), %rsi
    movq %r12, %rdi
    movl -44(%rbp), %edx
    callq strtoull
    testq %rbx, %rbx
    je .l391_6
    movq -56(%rbp), %rcx
    subq %r12, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l391_6:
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
.l392_0:
    movl (%r14,%r13,4), %r12d
    cmpl $127, %r12d
    jg .l392_1
    leal -58(%r12), %eax
    cmpl $-11, %eax
    ja .l392_2
    movl %r12d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l392_2
.l392_1:
    movl %r12d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l392_2
    addl $-40, %r12d
    cmpl $55, %r12d
    ja .l392_3
    btq %r12, %r15
    jae .l392_3
.l392_2:
    incq %r13
    jmp .l392_0
.l392_3:
    movq %rsp, %r12
    leaq 16(%r13), %rax
    andq $-16, %rax
    subq %rax, %r12
    movq %r12, %rsp
    testq %r13, %r13
    je .l392_4
    xorl %eax, %eax
.l392_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r12,%rax)
    incq %rax
    cmpq %rax, %r13
    jne .l392_5
.l392_4:
    movb $0, (%r12,%r13)
    leaq -56(%rbp), %rsi
    movq %r12, %rdi
    movl -44(%rbp), %edx
    callq __isoc23_strtoull
    testq %rbx, %rbx
    je .l392_6
    movq -56(%rbp), %rcx
    subq %r12, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l392_6:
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
.l393_0:
    movl (%r14,%r12,4), %r15d
    cmpl $127, %r15d
    jg .l393_1
    leal -58(%r15), %eax
    cmpl $-11, %eax
    ja .l393_2
    movl %r15d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l393_2
.l393_1:
    movl %r15d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l393_2
    addl $-40, %r15d
    cmpl $55, %r15d
    ja .l393_3
    btq %r15, %r13
    jae .l393_3
.l393_2:
    incq %r12
    jmp .l393_0
.l393_3:
    movq %rsp, %r15
    leaq 16(%r12), %rax
    andq $-16, %rax
    subq %rax, %r15
    movq %r15, %rsp
    testq %r12, %r12
    je .l393_4
    xorl %eax, %eax
.l393_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r15,%rax)
    incq %rax
    cmpq %rax, %r12
    jne .l393_5
.l393_4:
    movb $0, (%r15,%r12)
    leaq -48(%rbp), %rsi
    movq %r15, %rdi
    callq strtof
    testq %rbx, %rbx
    je .l393_6
    movq -48(%rbp), %rax
    subq %r15, %rax
    leaq (%r14,%rax,4), %rax
    movq %rax, (%rbx)
.l393_6:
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
.l394_0:
    movl (%r14,%r12,4), %r15d
    cmpl $127, %r15d
    jg .l394_1
    leal -58(%r15), %eax
    cmpl $-11, %eax
    ja .l394_2
    movl %r15d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l394_2
.l394_1:
    movl %r15d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l394_2
    addl $-40, %r15d
    cmpl $55, %r15d
    ja .l394_3
    btq %r15, %r13
    jae .l394_3
.l394_2:
    incq %r12
    jmp .l394_0
.l394_3:
    movq %rsp, %r15
    leaq 16(%r12), %rax
    andq $-16, %rax
    subq %rax, %r15
    movq %r15, %rsp
    testq %r12, %r12
    je .l394_4
    xorl %eax, %eax
.l394_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r15,%rax)
    incq %rax
    cmpq %rax, %r12
    jne .l394_5
.l394_4:
    movb $0, (%r15,%r12)
    leaq -48(%rbp), %rsi
    movq %r15, %rdi
    callq strtod
    testq %rbx, %rbx
    je .l394_6
    movq -48(%rbp), %rax
    subq %r15, %rax
    leaq (%r14,%rax,4), %rax
    movq %rax, (%rbx)
.l394_6:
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
.l395_0:
    movl (%r14,%r12,4), %r15d
    cmpl $127, %r15d
    jg .l395_1
    leal -58(%r15), %eax
    cmpl $-11, %eax
    ja .l395_2
    movl %r15d, %eax
    orl $32, %eax
    addl $-123, %eax
    cmpl $-27, %eax
    ja .l395_2
.l395_1:
    movl %r15d, %edi
    callq iswspace
    testl %eax, %eax
    jne .l395_2
    addl $-40, %r15d
    cmpl $55, %r15d
    ja .l395_3
    btq %r15, %r13
    jae .l395_3
.l395_2:
    incq %r12
    jmp .l395_0
.l395_3:
    movq %rsp, %r15
    leaq 16(%r12), %rax
    andq $-16, %rax
    subq %rax, %r15
    movq %r15, %rsp
    testq %r12, %r12
    je .l395_4
    xorl %eax, %eax
.l395_5:
    movb (%r14,%rax,4), %cl
    movb %cl, (%r15,%rax)
    incq %rax
    cmpq %rax, %r12
    jne .l395_5
.l395_4:
    movb $0, (%r15,%r12)
    leaq -48(%rbp), %rsi
    movq %r15, %rdi
    callq strtold
    testq %rbx, %rbx
    je .l395_6
    movq -48(%rbp), %rax
    subq %r15, %rax
    leaq (%r14,%rax,4), %rax
    movq %rax, (%rbx)
.l395_6:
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
.l396_0:
    movq %rbx, %rdi
    callq fgetc
    testl %eax, %eax
    js .l396_1
    movb %al, 11(%rsp)
    movl $1, %edx
    movq %r15, %rdi
    movq %r12, %rsi
    movq %r14, %rcx
    callq mbrtowc
    testq %rax, %rax
    jns .l396_2
    cmpq $-1, %rax
    jne .l396_0
    movl $-1, %eax
    jmp .l396_3
.l396_1:
    movl $-1, %eax
    cmpl $0, 20(%rsp)
    je .l396_3
    movl $84, __lasm_errno(%rip)
    jmp .l396_3
.l396_2:
    movl 12(%rsp), %eax
.l396_3:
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
.l399_0:
    cmpq %r12, %r15
    je .l399_1
    movq %r14, %rdi
    callq fgetwc
    cmpl $-1, %eax
    je .l399_2
    movl %eax, (%rbx,%r12,4)
    incq %r12
    cmpl $10, %eax
    jne .l399_0
.l399_2:
    movl %r12d, %r15d
.l399_1:
    testl %r15d, %r15d
    je .l399_3
    movslq %r15d, %rax
    movl $0, (%rbx,%rax,4)
    jmp .l399_4
.l399_3:
    xorl %ebx, %ebx
.l399_4:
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
    ja .l400_0
    pushq %rbx
    movl %edi, %ebx
    callq ungetc
    testl %eax, %eax
    movl $-1, %eax
    cmovnsl %ebx, %eax
    popq %rbx
.l400_0:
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
    jle .l401_0
    movq %rax, %r15
    leaq 12(%rsp), %rdi
    movl $1, %esi
    movq %rax, %rdx
    movq %r14, %rcx
    callq fwrite
    cmpq %r15, %rax
    movl $-1, %eax
    cmovel %ebx, %eax
    jmp .l401_1
.l401_0:
    movl $-1, %eax
.l401_1:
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
    je .l404_0
    movq %rsi, %rbx
    leaq 16(%rsp), %r14
    leaq 8(%rsp), %r15
    movl $-1, %ebp
.l404_1:
    movl $256, %ecx
    movq %r14, %rdi
    movq %r15, %rsi
    movq $-1, %rdx
    callq wcsnrtombs
    testq %rax, %rax
    js .l404_2
    movq %rax, %r12
    movl $1, %esi
    movq %r14, %rdi
    movq %rax, %rdx
    movq %rbx, %rcx
    callq fwrite
    cmpq %r12, %rax
    jne .l404_2
    cmpq $0, 8(%rsp)
    jne .l404_1
.l404_0:
    movl $1, %ebp
.l404_2:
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
    jbe .l418_0
    xorl %eax, %eax
    retq
.l418_0:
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
    je .l418_1
    movl $1, %eax
    movl %ebx, %ecx
    shll %cl, %eax
    cmpl $6, %ebx
    movl $8127, %ebp
    cmovnel %eax, %ebp
    cmpb $0, (%r14)
    je .l418_2
.l418_3:
    movl $.l418_4, %esi
    movq %r14, %rdi
    callq strcmp
    testl %eax, %eax
    je .l418_5
    movl $.l418_6, %esi
    movq %r14, %rdi
    callq strcmp
    testl %eax, %eax
    je .l418_5
    movl $.l418_7, %esi
    movq %r14, %rdi
    callq strcmp
    testl %eax, %eax
    je .l418_8
    movl $.l418_9, %esi
    movq %r14, %rdi
    callq strcmp
    testl %eax, %eax
    je .l418_8
    xorl %eax, %eax
    jmp .l418_10
.l418_5:
    notl %ebp
    andl __lasm_locale(%rip), %ebp
    jmp .l418_11
.l418_1:
    movl __lasm_locale(%rip), %ebp
    jmp .l418_12
.l418_2:
    movl $.l418_13, %edi
    callq getenv
    testq %rax, %rax
    je .l418_14
    movq %rax, %r14
    cmpb $0, (%rax)
    jne .l418_3
.l418_14:
    movl %ebx, %eax
    leaq (%rax,%rax,8), %rax
    leaq __lasm_kinds(,%rax,2), %rdi
    callq getenv
    testq %rax, %rax
    je .l418_15
    movq %rax, %r14
    cmpb $0, (%rax)
    jne .l418_3
.l418_15:
    movl $.l418_16, %edi
    callq getenv
    testq %rax, %rax
    je .l418_17
    cmpb $0, (%rax)
    movl $.l418_7, %r14d
    cmovneq %rax, %r14
    jmp .l418_3
.l418_8:
    orl __lasm_locale(%rip), %ebp
.l418_11:
    movl %ebp, __lasm_locale(%rip)
    movl %ebp, %eax
    andl $1, %eax
    movl %eax, __lasm_utf8(%rip)
.l418_12:
    cmpl $6, %ebx
    jne .l418_18
    testl %ebp, %ebp
    je .l418_19
    cmpl $8127, %ebp
    jne .l418_20
.l418_19:
    testl %ebp, %ebp
    movl $.l418_4, %ecx
    movl $.l418_7, %eax
    cmoveq %rcx, %rax
    jmp .l418_10
.l418_18:
    btl %ebx, %ebp
    movl $.l418_4, %ecx
    movl $.l418_7, %eax
    cmovaeq %rcx, %rax
    jmp .l418_10
.l418_20:
    movl $__lasm_locale_name, %r14d
    movl $__lasm_kinds, %ebx
    xorl %r15d, %r15d
    movl $.l418_4, %r12d
.l418_21:
    testl %r15d, %r15d
    je .l418_22
    cmpl $6, %r15d
    je .l418_23
    movb $59, (%r14)
    incq %r14
.l418_22:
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
    movl $.l418_7, %esi
    cmovaeq %r12, %rsi
    callq strcpy
    movq %rax, %rdi
    callq strlen
    leaq (%rax,%r13), %r14
    incq %r14
.l418_23:
    incq %r15
    addq $18, %rbx
    cmpq $13, %r15
    jne .l418_21
    movl $__lasm_locale_name, %eax
.l418_10:
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l418_17:
    movl $.l418_7, %r14d
    jmp .l418_3
    .section .rodata
.l418_4:
    .asciz "C"
.l418_6:
    .asciz "POSIX"
.l418_7:
    .asciz "C.UTF-8"
.l418_9:
    .asciz "C.utf8"
.l418_13:
    .asciz "LC_ALL"
.l418_16:
    .asciz "LANG"
    .balign 4

strcoll:
    jmp strcmp

__lasm_conventions:
    .quad .l420_0, .l420_1, .l420_1, .l420_1, .l420_1, .l420_1, .l420_1, .l420_1
    .quad .l420_1, .l420_1
    .zero 14,127
    .zero 2
    .section .rodata
.l420_0:
    .asciz "."
.l420_1:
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
    jns .l425_0
    movl %eax, %ecx
    negl %ecx
    movl %ecx, __lasm_errno(%rip)
.l425_0:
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
    jns .l426_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
.l426_0:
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
    jns .l427_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
.l427_0:
    movq -16(%rsp), %rax
    testq %r8, %r8
    je .l427_1
    movq %rax, (%r8)
.l427_1:
    retq

clock:
    leaq -16(%rsp), %rsi
    movl $228, %eax
    movl $2, %edi
    xorl %edx, %edx
    syscall
    testq %rax, %rax
    jns .l428_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
.l428_0:
    imulq $1000000, -16(%rsp), %rcx
    movl -8(%rsp), %eax
    imulq $274877907, %rax, %rax
    shrq $38, %rax
    addq %rcx, %rax
    retq

timespec_get:
    xorl %eax, %eax
    cmpl $1, %esi
    jne .l429_0
    movq %rdi, %rcx
    movl $228, %eax
    xorl %edi, %edi
    movq %rcx, %rsi
    xorl %edx, %edx
    syscall
    movq %rax, %rcx
    movl $1, %eax
    testq %rcx, %rcx
    js .l429_1
.l429_0:
    retq
.l429_1:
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
    jne .l431_0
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
    jg .l431_1
    addl $59, %r8d
    xorl %eax, %eax
    testb $3, %dil
    jne .l431_2
    imull $-1030792151, %edi, %eax
    addl $85899344, %eax
    rorl $2, %eax
    cmpl $42949673, %eax
    setae %al
    testb $12, %dil
    sete %cl
    orb %al, %cl
    movzbl %cl, %eax
.l431_2:
    addl %eax, %r8d
    jmp .l431_3
.l431_0:
    movl $75, __lasm_errno(%rip)
    xorl %esi, %esi
    jmp .l431_4
.l431_1:
    addl $-306, %r8d
.l431_3:
    movl %r8d, 28(%rsi)
    movl $0, 32(%rsi)
.l431_4:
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
    je .l432_0
    cmpl $43, %ecx
    jne .l432_1
.l432_0:
    incq %rdx
    movq %rdx, (%rdi)
.l432_1:
    xorl %esi, %esi
    movl $3600, %r9d
    movl $167, %r8d
.l432_2:
    cmpl $3600, %r9d
    movl $59, %r10d
    cmovel %r8d, %r10d
    movsbl (%rdx), %r11d
    addl $-58, %r11d
    movl $1073741824, %eax
    cmpl $-10, %r11d
    jb .l432_3
    incq %rdx
    xorl %r11d, %r11d
.l432_4:
    leal (%r11,%r11,4), %r11d
    movq %rdx, (%rdi)
    movsbl -1(%rdx), %ebx
    leal (%rbx,%r11,2), %r11d
    addl $-48, %r11d
    movsbl (%rdx), %ebx
    leal -48(%rbx), %ebp
    incq %rdx
    cmpl $9, %ebp
    ja .l432_5
    cmpl %r10d, %r11d
    jle .l432_4
.l432_5:
    cmpl %r10d, %r11d
    ja .l432_3
    imull %r9d, %r11d
    addl %r11d, %esi
    cmpl $1, %r9d
    je .l432_6
    cmpb $58, %bl
    jne .l432_6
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
    ja .l432_2
.l432_6:
    movl %esi, %eax
    negl %eax
    cmpb $45, %cl
    cmovnel %esi, %eax
.l432_3:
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
    jne .l433_0
    movb 1(%rdi), %al
    incq %rdi
.l433_0:
    testb %al, %al
    movl $.l433_1, %esi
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
.l433_2:
    movb (%rcx), %sil
    movsbl %sil, %edi
    movl %edi, %r8d
    orl $32, %r8d
    addl $-97, %r8d
    cmpl $26, %r8d
    jb .l433_3
    cmpb $60, %dl
    jne .l433_4
    addl $-48, %edi
    cmpl $10, %edi
    jb .l433_3
    cmpb $45, %sil
    je .l433_3
    movzbl %sil, %edi
    cmpl $43, %edi
    jne .l433_5
.l433_3:
    cmpl $14, %eax
    jg .l433_6
    movslq %eax, %rdi
    incl %eax
    movb %sil, (%rbx,%rdi)
.l433_6:
    incq %rcx
    jmp .l433_2
.l433_4:
    cmpl $2, %eax
    jg .l433_7
.l433_8:
    movb $0, (%rbx)
    jmp .l433_9
.l433_5:
    cmpl $3, %eax
    jl .l433_8
    cmpb $62, %sil
    jne .l433_8
    incq %rcx
.l433_7:
    movl %eax, %eax
    movb $0, (%rbx,%rax)
    leaq 8(%rsp), %rdi
    movq %rcx, (%rdi)
    callq __lasm_zone_time
    cmpl $1073741824, %eax
    je .l433_9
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
.l433_10:
    movb (%rax), %sil
    movsbl %sil, %edi
    movl %edi, %r8d
    orl $32, %r8d
    addl $-97, %r8d
    cmpl $26, %r8d
    jb .l433_11
    cmpb $60, %dl
    jne .l433_12
    addl $-48, %edi
    cmpl $10, %edi
    jb .l433_11
    cmpb $45, %sil
    je .l433_11
    movzbl %sil, %edi
    cmpl $43, %edi
    jne .l433_13
.l433_11:
    cmpl $14, %ecx
    jg .l433_14
    movslq %ecx, %rdi
    incl %ecx
    movb %sil, 16(%rbx,%rdi)
.l433_14:
    incq %rax
    jmp .l433_10
.l433_12:
    cmpl $2, %ecx
    jg .l433_15
.l433_16:
    movb $0, 16(%rbx)
    movq $-16, %rax
.l433_17:
    movb 16(%rbx,%rax), %cl
    movb %cl, 32(%rbx,%rax)
    incq %rax
    jne .l433_17
    jmp .l433_9
.l433_13:
    cmpl $3, %ecx
    jl .l433_16
    cmpb $62, %sil
    jne .l433_16
    incq %rax
.l433_15:
    movl %ecx, %ecx
    movb $0, 16(%rbx,%rcx)
    movq %rax, 8(%rsp)
    movl $3600, %ecx
    addl 32(%rbx), %ecx
    movl %ecx, 36(%rbx)
    movzbl (%rax), %eax
    testl %eax, %eax
    je .l433_18
    cmpl $44, %eax
    je .l433_18
    leaq 8(%rsp), %rdi
    callq __lasm_zone_time
    cmpl $1073741824, %eax
    je .l433_18
    negl %eax
    movl %eax, 36(%rbx)
.l433_18:
    movl $1, 40(%rbx)
    movq 8(%rsp), %rax
    movb (%rax), %cl
    testb %cl, %cl
    je .l433_19
    cmpb $44, %cl
    jne .l433_19
    movb $0, 44(%rbx)
    movl $7200, 52(%rbx)
    movzbl 1(%rax), %edx
    cmpl $74, %edx
    je .l433_20
    cmpl $77, %edx
    jne .l433_21
    movb $77, 44(%rbx)
    movsbl 2(%rax), %edx
    addq $2, %rax
    leal -58(%rdx), %esi
    movl $-1, %ecx
    cmpl $-10, %esi
    jb .l433_22
    xorl %esi, %esi
.l433_23:
    leal (%rsi,%rsi,4), %ecx
    leal (%rdx,%rcx,2), %esi
    addl $-48, %esi
    movsbl 1(%rax), %edx
    incq %rax
    leal -48(%rdx), %ecx
    cmpl $9, %ecx
    ja .l433_24
    cmpl $13, %esi
    jl .l433_23
.l433_24:
    cmpl $13, %esi
    movl $-1, %ecx
    cmovll %esi, %ecx
.l433_22:
    movw %cx, 46(%rbx)
    leaq 1(%rax), %rsi
    movq %rsi, (%rsp)
    cmpb $46, (%rax)
    jne .l433_19
    movsbl (%rsi), %eax
    leal -58(%rax), %edi
    movl $-1, %edx
    cmpl $-10, %edi
    jb .l433_25
    xorl %edi, %edi
.l433_26:
    leal (%rdi,%rdi,4), %edx
    leal (%rax,%rdx,2), %edi
    addl $-48, %edi
    movsbl 1(%rsi), %eax
    incq %rsi
    leal -48(%rax), %edx
    cmpl $9, %edx
    ja .l433_27
    cmpl $6, %edi
    jl .l433_26
.l433_27:
    cmpl $6, %edi
    movl $-1, %edx
    cmovll %edi, %edx
.l433_25:
    movw %dx, 48(%rbx)
    leaq 1(%rsi), %rax
    movq %rax, (%rsp)
    cmpb $46, (%rsi)
    jne .l433_19
    movsbl (%rax), %edi
    leal -58(%rdi), %r8d
    movl $-1, %esi
    cmpl $-10, %r8d
    jb .l433_28
    xorl %r8d, %r8d
.l433_29:
    leal (%r8,%r8,4), %esi
    leal (%rdi,%rsi,2), %r8d
    addl $-48, %r8d
    movsbl 1(%rax), %edi
    incq %rax
    leal -48(%rdi), %esi
    cmpl $9, %esi
    ja .l433_30
    cmpl $7, %r8d
    jl .l433_29
.l433_30:
    movq %rax, (%rsp)
    cmpl $7, %r8d
    movl $-1, %esi
    cmovll %r8d, %esi
.l433_28:
    movw %si, 50(%rbx)
    testw %cx, %cx
    jle .l433_19
    testw %dx, %dx
    jg .l433_31
    jmp .l433_19
.l433_20:
    movb $74, 44(%rbx)
    movb 2(%rax), %dl
    addq $2, %rax
    movb $1, %cl
    jmp .l433_32
.l433_21:
    incq %rax
    xorl %ecx, %ecx
.l433_32:
    movsbl %dl, %edx
    leal -58(%rdx), %esi
    cmpl $-10, %esi
    jae .l433_33
    movw $-1, 50(%rbx)
    jmp .l433_19
.l433_33:
    xorl %edi, %edi
.l433_34:
    leal (%rdi,%rdi,4), %esi
    leal (%rdx,%rsi,2), %edi
    addl $-48, %edi
    movsbl 1(%rax), %edx
    incq %rax
    leal -48(%rdx), %esi
    cmpl $9, %esi
    ja .l433_35
    cmpl $366, %edi
    jl .l433_34
.l433_35:
    movq %rax, (%rsp)
    cmpl $366, %edi
    movl $65535, %esi
    cmovll %edi, %esi
    movw %si, 50(%rbx)
    testw %si, %si
    sete %dl
    testb %dl, %cl
    jne .l433_19
.l433_31:
    testw %si, %si
    js .l433_19
    cmpb $47, (%rax)
    jne .l433_36
    incq %rax
    movq %rsp, %rdi
    movq %rax, (%rdi)
    callq __lasm_zone_time
    movl %eax, 52(%rbx)
    cmpl $1073741824, %eax
    je .l433_19
    movq (%rsp), %rax
.l433_36:
    movq %rax, 8(%rsp)
    leaq 1(%rax), %rcx
    movq %rcx, (%rsp)
    cmpb $44, (%rax)
    jne .l433_19
    movb $0, 56(%rbx)
    movl $7200, 64(%rbx)
    movzbl (%rcx), %edx
    cmpl $74, %edx
    je .l433_37
    cmpl $77, %edx
    jne .l433_38
    leaq 2(%rax), %rcx
    movq %rcx, (%rsp)
    movb $77, 56(%rbx)
    movsbl 2(%rax), %edx
    leal -58(%rdx), %esi
    movw $-1, %ax
    cmpl $-10, %esi
    jb .l433_39
    xorl %esi, %esi
.l433_40:
    leal (%rsi,%rsi,4), %eax
    leal (%rdx,%rax,2), %esi
    addl $-48, %esi
    movsbl 1(%rcx), %edx
    incq %rcx
    leal -48(%rdx), %eax
    cmpl $9, %eax
    ja .l433_41
    cmpl $13, %esi
    jl .l433_40
.l433_41:
    cmpl $13, %esi
    movl $65535, %eax
    cmovll %esi, %eax
.l433_39:
    movw %ax, 58(%rbx)
    leaq 1(%rcx), %rsi
    movq %rsi, (%rsp)
    cmpb $46, (%rcx)
    jne .l433_19
    movsbl (%rsi), %ecx
    leal -58(%rcx), %edi
    movw $-1, %dx
    cmpl $-10, %edi
    jb .l433_42
    xorl %edi, %edi
.l433_43:
    leal (%rdi,%rdi,4), %edx
    leal (%rcx,%rdx,2), %edi
    addl $-48, %edi
    movsbl 1(%rsi), %ecx
    incq %rsi
    leal -48(%rcx), %edx
    cmpl $9, %edx
    ja .l433_44
    cmpl $6, %edi
    jl .l433_43
.l433_44:
    cmpl $6, %edi
    movl $65535, %edx
    cmovll %edi, %edx
.l433_42:
    movw %dx, 60(%rbx)
    leaq 1(%rsi), %rcx
    movq %rcx, (%rsp)
    cmpb $46, (%rsi)
    jne .l433_19
    movsbl (%rcx), %edi
    leal -58(%rdi), %r8d
    movw $-1, %si
    cmpl $-10, %r8d
    jb .l433_45
    xorl %r8d, %r8d
.l433_46:
    leal (%r8,%r8,4), %esi
    leal (%rdi,%rsi,2), %r8d
    addl $-48, %r8d
    movsbl 1(%rcx), %edi
    incq %rcx
    leal -48(%rdi), %esi
    cmpl $9, %esi
    ja .l433_47
    cmpl $7, %r8d
    jl .l433_46
.l433_47:
    movq %rcx, (%rsp)
    cmpl $7, %r8d
    movl $65535, %esi
    cmovll %r8d, %esi
.l433_45:
    movw %si, 62(%rbx)
    testw %ax, %ax
    jle .l433_19
    testw %dx, %dx
    jg .l433_48
    jmp .l433_19
.l433_37:
    leaq 2(%rax), %rcx
    movq %rcx, (%rsp)
    movb $74, 56(%rbx)
    movb 2(%rax), %dl
    movb $1, %al
    jmp .l433_49
.l433_38:
    xorl %eax, %eax
.l433_49:
    movsbl %dl, %edx
    leal -58(%rdx), %esi
    cmpl $-10, %esi
    jae .l433_50
    movw $-1, 62(%rbx)
    jmp .l433_19
.l433_50:
    xorl %edi, %edi
.l433_51:
    leal (%rdi,%rdi,4), %esi
    leal (%rdx,%rsi,2), %edi
    addl $-48, %edi
    movsbl 1(%rcx), %edx
    incq %rcx
    leal -48(%rdx), %esi
    cmpl $9, %esi
    ja .l433_52
    cmpl $366, %edi
    jl .l433_51
.l433_52:
    movq %rcx, (%rsp)
    cmpl $366, %edi
    movl $65535, %esi
    cmovll %edi, %esi
    movw %si, 62(%rbx)
    testw %si, %si
    sete %dl
    testb %dl, %al
    jne .l433_19
.l433_48:
    testw %si, %si
    js .l433_19
    cmpb $47, (%rcx)
    jne .l433_9
    incq %rcx
    movq %rsp, %rdi
    movq %rcx, (%rdi)
    callq __lasm_zone_time
    movl %eax, 64(%rbx)
    cmpl $1073741824, %eax
    jne .l433_9
.l433_19:
    movl $7200, %eax
    movl %eax, 52(%rbx)
    movabsq $8590131277, %rcx
    movq %rcx, 44(%rbx)
    movabsq $4295688269, %rcx
    movq %rcx, 56(%rbx)
    movl %eax, 64(%rbx)
.l433_9:
    addq $16, %rsp
    popq %rbx
    retq
    .section .rodata
.l433_1:
    .asciz "UTC0"
    .balign 4

tzset:
    pushq %rax
    movl $.l434_0, %edi
    callq getenv
    testq %rax, %rax
    movl $.l434_1, %edi
    cmovneq %rax, %rdi
    xorl %eax, %eax
.l434_2:
    movb (%rdi,%rax), %cl
    cmpb %cl, __lasm_zone_text(%rax)
    jne .l434_3
    testb %cl, %cl
    je .l434_3
    incq %rax
    cmpq $63, %rax
    jne .l434_2
    movl $63, %eax
.l434_3:
    movl %eax, %eax
    movb __lasm_zone_text(%rax), %cl
    cmpb (%rdi,%rax), %cl
    je .l434_4
    xorl %eax, %eax
.l434_5:
    movb (%rdi,%rax), %cl
    testb %cl, %cl
    je .l434_6
    movb %cl, __lasm_zone_text(%rax)
    incq %rax
    cmpq $63, %rax
    jne .l434_5
    movl $63, %eax
.l434_6:
    movl %eax, %eax
    movb $0, __lasm_zone_text(%rax)
    movl $__lasm_zone, %esi
    callq __lasm_zone_read
    movslq __lasm_zone+32(%rip), %rax
    movq %rax, %rcx
    negq %rcx
    movq %rcx, timezone(%rip)
    xorl %ecx, %ecx
    cmpl __lasm_zone+36(%rip), %eax
    setne %cl
    movl %ecx, daylight(%rip)
.l434_4:
    popq %rax
    retq
    .section .rodata
.l434_0:
    .asciz "TZ"
.l434_1:
    .zero 1
    .balign 4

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
    callq __lasm_split
    xorl %r15d, %r15d
    testq %rax, %rax
    je .l435_0
    cmpl $0, __lasm_zone+40(%rip)
    je .l435_1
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
    jne .l435_2
    imull $23593, %r10d, %edx
    rorw $2, %dx
    movzwl %dx, %edx
    cmpl $656, %edx
    setae %dl
    testb $12, %r10b
    sete %r9b
    orb %dl, %r9b
    movzbl %r9b, %r11d
.l435_2:
    leaq 1900(%rax), %r9
    addq %rcx, %r8
    addq $-719162, %r8
    movzbl __lasm_zone+44(%rip), %eax
    cmpl $77, %eax
    je .l435_3
    cmpl $74, %eax
    jne .l435_4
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
    jmp .l435_5
.l435_3:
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
    jne .l435_6
    orl $28, %r11d
    jmp .l435_7
.l435_4:
    movswq __lasm_zone+50(%rip), %rax
    addq %r8, %rax
    jmp .l435_5
.l435_6:
    cmpw $8, %ax
    setge %cl
    xorb %cl, %al
    movzbl %al, %r11d
    andl $1, %r11d
    orl $30, %r11d
.l435_7:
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
.l435_5:
    imulq $86400, %rax, %rax
    movslq __lasm_zone+52(%rip), %r11
    addq %rax, %r11
    movslq __lasm_zone+32(%rip), %rax
    xorl %ebp, %ebp
    testb $3, %r10b
    jne .l435_8
    imull $23593, %r10d, %ecx
    rorw $2, %cx
    movzwl %cx, %ecx
    cmpl $656, %ecx
    setae %cl
    testb $12, %r10b
    sete %dl
    orb %cl, %dl
    movzbl %dl, %ebp
.l435_8:
    subq %rax, %r11
    movzbl __lasm_zone+56(%rip), %eax
    cmpl $77, %eax
    je .l435_9
    cmpl $74, %eax
    jne .l435_10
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
    jmp .l435_11
.l435_9:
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
    jne .l435_12
    orl $28, %ebp
    jmp .l435_13
.l435_10:
    movswq __lasm_zone+62(%rip), %rax
    addq %rax, %r8
    jmp .l435_11
.l435_12:
    cmpw $8, %ax
    setge %cl
    xorb %cl, %al
    movzbl %al, %ebp
    andl $1, %ebp
    orl $30, %ebp
.l435_13:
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
.l435_11:
    imulq $86400, %r8, %rcx
    movslq __lasm_zone+64(%rip), %rax
    addq %rcx, %rax
    movslq __lasm_zone+36(%rip), %rcx
    subq %rcx, %rax
    cmpq %rax, %r11
    jle .l435_14
    cmpq %r14, %rax
    setg %cl
    cmpq %r14, %r11
    setle %al
    orb %cl, %al
    jmp .l435_15
.l435_14:
    cmpq %r14, %r11
    setle %cl
    cmpq %r14, %rax
    setg %al
    andb %cl, %al
.l435_15:
    movzbl %al, %r15d
.l435_1:
    movl %r15d, %r12d
    movslq __lasm_zone+32(,%r12,4), %rdi
    addq %r14, %rdi
    movq %rbx, %rsi
    callq __lasm_split
    testq %rax, %rax
    je .l435_0
    movl %r15d, 32(%rbx)
    movl %r12d, %eax
    shll $4, %eax
    leaq __lasm_zone(%rax), %rax
    movslq __lasm_zone+32(,%r12,4), %rcx
    movq %rcx, 40(%rbx)
    movq %rax, 48(%rbx)
    jmp .l435_16
.l435_0:
    xorl %ebx, %ebx
.l435_16:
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
    movq $.l436_0, 48(%rsi)
    movq (%rdi), %rdi
    jmp __lasm_split
    .section .rodata
.l436_0:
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
    movq $.l438_0, __lasm_date+48(%rip)
    movq (%rdi), %rdi
    movl $__lasm_date, %esi
    jmp __lasm_split
    .section .rodata
.l438_0:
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
    pushq %r12
    pushq %rbx
    subq $64, %rsp
    movq %rdi, %rbx
    callq tzset
    movl 32(%rbx), %ebp
    movq %rbx, %rdi
    callq __lasm_join
    movq %rax, %r14
    cmpq $-1, %rax
    jne .l441_0
    movq $-1, %rax
    cmpl $59, (%rbx)
    jne .l441_1
.l441_0:
    movl __lasm_zone+40(%rip), %eax
    testl %ebp, %ebp
    jle .l441_2
    testl %eax, %eax
    jne .l441_2
    movslq __lasm_zone+32(%rip), %rax
    subq %rax, %r14
    addq $-3600, %r14
    movq %r14, %r15
    jmp .l441_3
.l441_2:
    xorl %ecx, %ecx
    testl %ebp, %ebp
    setg %cl
    movslq __lasm_zone+32(,%rcx,4), %rcx
    movq %r14, %r15
    subq %rcx, %r15
    testl %ebp, %ebp
    jns .l441_3
    testl %eax, %eax
    je .l441_3
    leaq 8(%rsp), %r12
    movq %r15, %rdi
    movq %r12, %rsi
    callq __lasm_local
    cmpl $0, 32(%r12)
    je .l441_3
    movslq __lasm_zone+36(%rip), %rax
    subq %rax, %r14
    leaq 8(%rsp), %r12
    movq %r14, %rdi
    movq %r12, %rsi
    callq __lasm_local
    cmpl $0, 32(%r12)
    cmoveq %r15, %r14
    testq %rax, %rax
    cmovneq %r14, %r15
.l441_3:
    movq %r15, %rdi
    movq %rbx, %rsi
    callq __lasm_local
    movq %rax, %rcx
    xorl %eax, %eax
    cmpq $1, %rcx
    sbbq %rax, %rax
    orq %r15, %rax
.l441_1:
    addq $64, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    popq %rbp
    retq

mktime:
    jmp __lasm_join_local

timegm:
    movq $0, 40(%rdi)
    movq $.l443_0, 48(%rdi)
    jmp __lasm_join
    .section .rodata
.l443_0:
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
.l444_0:
    movzbl (%rsi), %ecx
    cmpl $37, %ecx
    je .l444_1
    testl %ecx, %ecx
    je .l444_2
    movq 16(%r15), %rax
    cmpq 8(%r15), %rax
    jae .l444_3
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
.l444_3:
    incq %rax
    movq %rax, 16(%r15)
    movq %rsi, %r14
    jmp .l444_4
.l444_1:
    xorl %edi, %edi
    movb $1, %r11b
    movl 28(%rsp), %ecx
    xorl %r12d, %r12d
    movq %rsi, %r14
.l444_5:
    incq %r14
.l444_6:
    movzbl (%r14), %r9d
    movl %r9d, %eax
    addl $-35, %eax
    cmpl $60, %eax
    ja .l444_7
    btq %rax, %rbx
    jae .l444_8
    incq %r14
    movl %r9d, %r12d
    jmp .l444_6
.l444_8:
    testq %rax, %rax
    je .l444_9
    cmpq $59, %rax
    jne .l444_7
    movl $1, %ecx
    jmp .l444_5
.l444_9:
    movl $1, %edi
    xorl %r11d, %r11d
    jmp .l444_5
.l444_7:
    movl %ecx, 16(%rsp)
    movsbl %r9b, %eax
    leal -48(%rax), %ecx
    xorl %r13d, %r13d
    cmpl $9, %ecx
    ja .l444_10
    xorl %ecx, %ecx
.l444_11:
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
    jb .l444_11
.l444_10:
    cmpb $79, %r9b
    je .l444_12
    movzbl %r9b, %eax
    cmpl $69, %eax
    jne .l444_13
.l444_12:
    movl %edi, %edx
    movb 1(%r14), %r9b
    incq %r14
    jmp .l444_14
.l444_13:
    movl %edi, %edx
.l444_14:
    movslq 20(%rbp), %rdi
    leaq 1900(%rdi), %r10
    movzbl %r9b, %r8d
    movl $1, %ebp
    movb $48, %cl
    movb $1, %al
    cmpl $96, %r8d
    jg .l444_15
    cmpl $76, %r8d
    jle .l444_16
    cmpl $84, %r8d
    jle .l444_17
    cmpl $87, %r8d
    jg .l444_18
    cmpl $85, %r8d
    je .l444_19
    cmpl $86, %r8d
    movq 8(%rsp), %rbp
    je .l444_20
    cmpl $87, %r8d
    jne .l444_21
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
    jmp .l444_22
.l444_15:
    cmpl $108, %r8d
    jle .l444_23
    cmpl $115, %r8d
    jle .l444_24
    cmpl $119, %r8d
    jg .l444_25
    cmpl $116, %r8d
    je .l444_26
    movb $48, 7(%rsp)
    cmpl $117, %r8d
    je .l444_27
    cmpl $119, %r8d
    jne .l444_28
    movq 8(%rsp), %rax
    movslq 24(%rax), %r10
    jmp .l444_29
.l444_16:
    cmpl $67, %r8d
    jg .l444_30
    cmpl $64, %r8d
    jle .l444_31
    cmpl $65, %r8d
    je .l444_32
    cmpl $66, %r8d
    je .l444_33
    cmpl $67, %r8d
    jne .l444_28
    movb $48, 7(%rsp)
    movq %r10, %rax
    movabsq $-6640827866535438581, %rdx
    imulq %rdx
    addq %r10, %rdx
    movq %rdx, %rax
    shrq $63, %rax
    sarq $6, %rdx
    addq %rax, %rdx
    imulq $100, %rdx, %rax
    subq %rax, %r10
    sarq $63, %r10
    addq %rdx, %r10
    jmp .l444_29
.l444_23:
    cmpl $102, %r8d
    jg .l444_34
    cmpl $98, %r8d
    movq 8(%rsp), %rbp
    jle .l444_35
    cmpl $99, %r8d
    je .l444_36
    cmpl $100, %r8d
    je .l444_37
    cmpl $101, %r8d
    jne .l444_21
    movslq 12(%rbp), %r10
    movb $32, 7(%rsp)
    jmp .l444_38
.l444_30:
    cmpl $70, %r8d
    jle .l444_39
    cmpl $71, %r8d
    movq 8(%rsp), %rbp
    je .l444_20
    cmpl $72, %r8d
    je .l444_40
    cmpl $73, %r8d
    je .l444_41
    jmp .l444_21
.l444_34:
    cmpl $105, %r8d
    movq 8(%rsp), %rbp
    jle .l444_42
    cmpl $106, %r8d
    je .l444_43
    cmpl $107, %r8d
    je .l444_44
    cmpl $108, %r8d
    jne .l444_21
    movb $32, %cl
.l444_41:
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
    movslq %eax, %r10
    jmp .l444_38
.l444_17:
    cmpl $81, %r8d
    jle .l444_45
    cmpl $82, %r8d
    movq 8(%rsp), %rbp
    je .l444_46
    cmpl $83, %r8d
    je .l444_47
    cmpl $84, %r8d
    je .l444_48
    jmp .l444_28
.l444_24:
    cmpl $111, %r8d
    jle .l444_49
    cmpl $112, %r8d
    je .l444_50
    cmpl $114, %r8d
    je .l444_51
    cmpl $115, %r8d
    jne .l444_28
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
    movq %rax, %r10
    movb $32, 7(%rsp)
    jmp .l444_29
.l444_18:
    cmpl $88, %r8d
    je .l444_48
    movb $48, 7(%rsp)
    cmpl $89, %r8d
    je .l444_29
    cmpl $90, %r8d
    jne .l444_28
    movq 8(%rsp), %rbp
    movq 48(%rbp), %rcx
    testb $1, %r11b
    movl $0, %eax
    movl 16(%rsp), %esi
    cmovel %eax, %esi
    movl %esi, 16(%rsp)
    testq %rcx, %rcx
    movl $.l444_52, %eax
    cmoveq %rax, %rcx
    movl %r11d, %eax
    jmp .l444_53
.l444_25:
    cmpl $120, %r8d
    movq 8(%rsp), %rbp
    je .l444_54
    cmpl $121, %r8d
    je .l444_55
    cmpl $122, %r8d
    jne .l444_21
    cmpl $0, 32(%rbp)
    js .l444_4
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
.l444_56:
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
    jne .l444_56
    movb $0, 37(%rsp)
    movq 16(%r15), %rax
    cmpq 8(%r15), %rax
    jae .l444_57
    movq (%r15), %rdx
    movb %cl, (%rdx,%rax)
    movq 16(%r15), %rax
.l444_57:
    incq %rax
    movq %rax, 16(%r15)
    cmpb $95, %r12b
    je .l444_58
    movzbl %r12b, %edx
    movl $1, %ecx
    cmpl $45, %edx
    jne .l444_59
.l444_58:
    movl $1, %ecx
.l444_60:
    cmpb $48, 32(%rsp,%rcx)
    jne .l444_61
    cmpb $95, %r12b
    jne .l444_62
    cmpq 8(%r15), %rax
    jae .l444_63
    movq (%r15), %rdx
    movb $32, (%rdx,%rax)
    movq 16(%r15), %rax
.l444_63:
    incq %rax
    movq %rax, 16(%r15)
.l444_62:
    incq %rcx
    cmpq $4, %rcx
    jne .l444_60
    movl $4, %ecx
    jmp .l444_59
.l444_31:
    testl %r8d, %r8d
    je .l444_64
    cmpl $37, %r8d
    movq 8(%rsp), %rbp
    jne .l444_21
    movl $.l444_65, %ecx
    jmp .l444_53
.l444_35:
    cmpl $97, %r8d
    je .l444_32
    cmpl $98, %r8d
    je .l444_33
    jmp .l444_28
.l444_39:
    cmpl $68, %r8d
    movq 8(%rsp), %rbp
    je .l444_54
    cmpl $70, %r8d
    jne .l444_21
    movl $.l444_66, %esi
    jmp .l444_67
.l444_42:
    cmpl $103, %r8d
    je .l444_20
    cmpl $104, %r8d
    jne .l444_28
.l444_33:
    movq 8(%rsp), %rbp
    movl 16(%rbp), %ecx
    cmpq $12, %rcx
    leaq (%rcx,%rcx,4), %rcx
    leaq __lasm_months(%rcx,%rcx), %rcx
    jmp .l444_68
.l444_20:
    movl 24(%rbp), %eax
    movl 28(%rbp), %ebp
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
    leal (,%rax,8), %r11d
    subl %eax, %r11d
    subl %edx, %r11d
    leal (%r11,%rbp), %esi
    cmpl $-4, %esi
    jg .l444_69
    leaq 1899(%rdi), %r10
    movq %r10, %rax
    movabsq $-6640827866535438581, %rdx
    imulq %rdx
    leaq (%rdx,%rdi), %rax
    addq $1899, %rax
    movq %rax, %rdx
    shrq $63, %rdx
    sarq $8, %rax
    addq %rdx, %rax
    imulq $400, %rax, %rdx
    movq %r10, %rax
    subq %rdx, %rax
    xorl %edx, %edx
    testb $3, %al
    jne .l444_70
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
.l444_70:
    leal (%rsi,%rdx), %eax
    addl $368, %eax
    jmp .l444_71
.l444_45:
    cmpl $77, %r8d
    movq 8(%rsp), %rbp
    je .l444_72
    cmpl $80, %r8d
    jne .l444_21
    cmpl $12, 8(%rbp)
    movl $.l444_73, %ecx
    movl $.l444_74, %esi
    cmovgeq %rsi, %rcx
    movl $0, 16(%rsp)
    jmp .l444_53
.l444_49:
    cmpl $109, %r8d
    je .l444_75
    movl $.l444_76, %ecx
    cmpl $110, %r8d
    movq 8(%rsp), %rbp
    movl $100, %edx
    je .l444_77
    jmp .l444_21
.l444_32:
    movq 8(%rsp), %rbp
    movl 24(%rbp), %ecx
    cmpq $7, %rcx
    leaq (%rcx,%rcx,4), %rcx
    leaq __lasm_days(%rcx,%rcx), %rcx
.l444_68:
    movl $.l444_78, %esi
    cmovaeq %rsi, %rcx
    orl %edx, 16(%rsp)
    addl $-97, %r8d
    cmpl $7, %r8d
    ja .l444_53
    movl $131, %esi
    btl %r8d, %esi
    jae .l444_53
    movl $3, %edx
    jmp .l444_77
.l444_48:
    movl $.l444_79, %esi
    jmp .l444_80
.l444_54:
    movl $.l444_81, %esi
    jmp .l444_67
.l444_69:
    movq %r10, %rax
    movabsq $-6640827866535438581, %rdx
    imulq %rdx
    addq %r10, %rdx
    movq %rdx, %rax
    shrq $63, %rax
    sarq $8, %rdx
    addq %rax, %rdx
    imulq $400, %rdx, %rdx
    movq %r10, %rax
    subq %rdx, %rax
    xorl %edx, %edx
    testb $3, %al
    jne .l444_82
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
.l444_82:
    leal (%r11,%rbp), %eax
    addl $3, %eax
    orl $362, %edx
    addq $1901, %rdi
    cmpl %edx, %esi
    cmovgeq %rdi, %r10
    movl $0, %edx
    cmovgel %edx, %eax
.l444_71:
    cmpb $71, %r9b
    je .l444_83
    movb $48, 7(%rsp)
    cmpl $86, %r8d
    jne .l444_84
    cltq
    imulq $-1840700269, %rax, %rcx
    shrq $32, %rcx
    addl %ecx, %eax
    movl %eax, %ecx
    sarl $2, %ecx
    shrl $31, %eax
    addl %ecx, %eax
    incl %eax
    movslq %eax, %r10
    jmp .l444_85
.l444_36:
    movl $.l444_86, %esi
    jmp .l444_67
.l444_43:
    movb $48, 7(%rsp)
    movslq 28(%rbp), %r10
    incq %r10
    movl $3, %ebp
    jmp .l444_29
.l444_83:
    movb $48, 7(%rsp)
    jmp .l444_85
.l444_46:
    movl $.l444_87, %esi
    jmp .l444_67
.l444_50:
    testb $1, %r11b
    movl $.l444_74, %esi
    movl $.l444_88, %ecx
    cmovneq %rcx, %rsi
    movl $.l444_73, %ecx
    movl $.l444_89, %edi
    cmovneq %rdi, %rcx
    movq 8(%rsp), %rbp
    cmpl $12, 8(%rbp)
    cmovgeq %rsi, %rcx
    jmp .l444_53
.l444_37:
    movb $48, 7(%rsp)
    movslq 12(%rbp), %r10
    jmp .l444_38
.l444_40:
    movb $48, 7(%rsp)
    jmp .l444_90
.l444_44:
    movb $32, 7(%rsp)
.l444_90:
    movslq 8(%rbp), %r10
    jmp .l444_38
.l444_19:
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
.l444_22:
    movl %eax, %ecx
    shrl $31, %ecx
    sarl $2, %eax
    addl %ecx, %eax
    movslq %eax, %r10
    jmp .l444_38
.l444_26:
    movl $.l444_91, %ecx
    movq 8(%rsp), %rbp
.l444_53:
    movl $100, %edx
.l444_77:
    movl %edx, %esi
    xorl %edx, %edx
.l444_92:
    cmpb $0, (%rcx,%rdx)
    je .l444_93
    incq %rdx
    cmpq %rdx, %rsi
    jne .l444_92
    movl %esi, %edx
.l444_93:
    subl %edx, %r13d
    jle .l444_94
    cmpb $43, %r12b
    sete %sil
    shlb $4, %sil
    orb $32, %sil
    cmpb $48, %r12b
    movzbl %sil, %esi
    movl $48, %edi
    cmovel %edi, %esi
    movq 16(%r15), %rdi
.l444_95:
    cmpq 8(%r15), %rdi
    jae .l444_96
    movq (%r15), %r8
    movb %sil, (%r8,%rdi)
    movq 16(%r15), %rdi
.l444_96:
    incq %rdi
    movq %rdi, 16(%r15)
    decl %r13d
    jne .l444_95
.l444_94:
    testl %edx, %edx
    je .l444_4
    movl %edx, %edx
    xorl %esi, %esi
    movl 16(%rsp), %r10d
.l444_97:
    testl %r10d, %r10d
    je .l444_98
    movsbl (%rcx,%rsi), %edi
    leal -97(%rdi), %r8d
    cmpl $25, %r8d
    ja .l444_98
    addb $-32, %dil
    jmp .l444_99
.l444_98:
    movsbl (%rcx,%rsi), %r8d
    leal -91(%r8), %edi
    movl %r8d, %r9d
    orb $32, %r9b
    cmpl $-26, %edi
    movzbl %r9b, %edi
    cmovbl %r8d, %edi
    testb $1, %al
    cmovnel %r8d, %edi
.l444_99:
    movq 16(%r15), %r8
    cmpq 8(%r15), %r8
    jae .l444_100
    movq (%r15), %r9
    movb %dil, (%r9,%r8)
    movq 16(%r15), %r8
.l444_100:
    incq %r8
    movq %r8, 16(%r15)
    incq %rsi
    cmpq %rsi, %rdx
    jne .l444_97
    jmp .l444_4
.l444_64:
    decq %r14
.l444_28:
    movq 8(%rsp), %rbp
.l444_21:
    cmpq %r14, %rsi
    ja .l444_4
    movq 16(%r15), %rax
.l444_101:
    cmpq 8(%r15), %rax
    jae .l444_102
    movb (%rsi), %cl
    movq (%r15), %rdx
    movb %cl, (%rdx,%rax)
    movq 16(%r15), %rax
.l444_102:
    incq %rax
    movq %rax, 16(%r15)
    incq %rsi
    cmpq %r14, %rsi
    jbe .l444_101
    jmp .l444_4
.l444_47:
    movb $48, 7(%rsp)
    movslq (%rbp), %r10
    jmp .l444_38
.l444_51:
    movl $.l444_103, %esi
.l444_80:
    movq 8(%rsp), %rbp
.l444_67:
    xorps %xmm0, %xmm0
    movaps %xmm0, 32(%rsp)
    movq $0, 48(%rsp)
    testl %r13d, %r13d
    je .l444_104
    leaq 32(%rsp), %rdi
    movq %rbp, %rdx
    movl 16(%rsp), %ecx
    movq %rsi, %rbp
    callq __lasm_date_text
    movq %rbp, %rsi
    movq 8(%rsp), %rbp
    movslq %r13d, %rax
    subq 48(%rsp), %rax
    jle .l444_104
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
.l444_105:
    cmpq 8(%r15), %rdx
    jae .l444_106
    movq (%r15), %rdi
    movb %cl, (%rdi,%rdx)
    movq 16(%r15), %rdx
.l444_106:
    incq %rdx
    movq %rdx, 16(%r15)
    decq %rax
    cmpq $1, %rax
    jg .l444_105
.l444_104:
    movq %r15, %rdi
    movq %rbp, %rdx
    movl 16(%rsp), %ecx
    callq __lasm_date_text
    jmp .l444_4
.l444_27:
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
    movslq %eax, %r10
    jmp .l444_29
.l444_55:
    movb $48, 7(%rsp)
    movq %r10, %rax
    movabsq $-6640827866535438581, %rdx
    imulq %rdx
    addq %r10, %rdx
    movq %rdx, %rax
    shrq $63, %rax
    sarq $6, %rdx
    addq %rax, %rdx
    imulq $100, %rdx, %rax
    movq %r10, %rdx
    subq %rax, %rdx
    negq %rax
    addq %rax, %r10
    addq $100, %r10
    cmpq $-100, %rdx
    cmovbq %rdx, %r10
    jmp .l444_38
.l444_72:
    movb $48, 7(%rsp)
    movslq 4(%rbp), %r10
    jmp .l444_38
.l444_75:
    movb $48, 7(%rsp)
    movq 8(%rsp), %rax
    movslq 16(%rax), %r10
    incq %r10
.l444_38:
    movl $2, %ebp
.l444_29:
    movq %r10, %rdi
    sarq $63, %rdi
    movq %r10, %rsi
    negq %rsi
    movq %r10, 16(%rsp)
    cmovsq %r10, %rsi
    movl $1, %eax
    xorl %r10d, %r10d
    movabsq $-3689348814741910323, %rcx
.l444_107:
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
    ja .l444_107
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
    jns .l444_108
    cmpb $48, %dl
    jne .l444_108
    cmpq 8(%r15), %rax
    jae .l444_109
    movq (%r15), %rsi
    movb $45, (%rsi,%rax)
    movq 16(%r15), %rax
.l444_109:
    incq %rax
    movq %rax, 16(%r15)
.l444_108:
    leaq (%rdi,%rbp), %rsi
    subq %r10, %rsi
    testl %esi, %esi
    jle .l444_110
    subl %r9d, %edi
    addl %edi, %ebp
.l444_111:
    cmpq 8(%r15), %rax
    jae .l444_112
    movq (%r15), %rsi
    movb %dl, (%rsi,%rax)
    movq 16(%r15), %rax
.l444_112:
    incq %rax
    movq %rax, 16(%r15)
    decl %ebp
    cmpl $1, %ebp
    ja .l444_111
.l444_110:
    testq %rcx, %rcx
    jns .l444_113
    cmpb $48, %dl
    movq 8(%rsp), %rbp
    je .l444_114
    cmpq 8(%r15), %rax
    jae .l444_115
    movq (%r15), %rcx
    movb $45, (%rcx,%rax)
    movq 16(%r15), %rax
.l444_115:
    incq %rax
    movq %rax, 16(%r15)
    jmp .l444_114
.l444_113:
    movq 8(%rsp), %rbp
.l444_114:
    movslq %r8d, %rcx
    decq %rcx
.l444_116:
    cmpq 8(%r15), %rax
    jae .l444_117
    movb 32(%rsp,%rcx), %dl
    movq (%r15), %rsi
    movb %dl, (%rsi,%rax)
    movq 16(%r15), %rax
.l444_117:
    incq %rax
    movq %rax, 16(%r15)
    movq %rcx, %rdx
    decq %rdx
    testl %ecx, %ecx
    movq %rdx, %rcx
    jne .l444_116
.l444_4:
    incq %r14
    movq %r14, %rsi
    jmp .l444_0
.l444_84:
    movq %r10, %rax
    movabsq $-6640827866535438581, %rdx
    imulq %rdx
    addq %r10, %rdx
    movq %rdx, %rax
    shrq $63, %rax
    sarq $6, %rdx
    addq %rax, %rdx
    imulq $100, %rdx, %rax
    movq %r10, %rdx
    subq %rax, %rdx
    negq %rax
    addq %rax, %r10
    addq $100, %r10
    cmpq $-100, %rdx
    cmovbq %rdx, %r10
.l444_85:
    xorl %ebp, %ebp
    cmpb $71, %r9b
    setne %bpl
    incl %ebp
    jmp .l444_29
.l444_61:
    cmpl $4, %ecx
    ja .l444_4
.l444_59:
    movl %ecx, %ecx
.l444_118:
    cmpq 8(%r15), %rax
    jae .l444_119
    movb 32(%rsp,%rcx), %dl
    movq (%r15), %rsi
    movb %dl, (%rsi,%rax)
    movq 16(%r15), %rax
.l444_119:
    incq %rax
    movq %rax, 16(%r15)
    incq %rcx
    cmpq $5, %rcx
    jne .l444_118
    jmp .l444_4
.l444_2:
    addq $88, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
.l444_52:
    .zero 1
.l444_65:
    .asciz "%"
.l444_66:
    .asciz "%Y-%m-%d"
.l444_73:
    .asciz "am"
.l444_74:
    .asciz "pm"
.l444_76:
    .asciz "\n"
.l444_78:
    .asciz "?"
.l444_79:
    .asciz "%H:%M:%S"
.l444_81:
    .asciz "%m/%d/%y"
.l444_86:
    .asciz "%a %b %e %H:%M:%S %Y"
.l444_87:
    .asciz "%H:%M"
.l444_88:
    .asciz "PM"
.l444_89:
    .asciz "AM"
.l444_91:
    .asciz "\t"
.l444_103:
    .asciz "%I:%M:%S %p"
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
    jae .l445_0
    movb $0, (%rbx,%rax)
    jmp .l445_1
.l445_0:
    xorl %eax, %eax
.l445_1:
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
    movl $.l446_0, %edx
    movq %rbx, %rdi
    callq strftime
    movq %rbx, %rax
    popq %rbx
    retq
    .section .rodata
.l446_0:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

asctime:
    pushq %rax
    movq %rdi, %rcx
    movl $__lasm_date_line, %edi
    movl $26, %esi
    movl $.l447_0, %edx
    callq strftime
    movl $__lasm_date_line, %eax
    popq %rcx
    retq
    .section .rodata
.l447_0:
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
    je .l448_0
    movq %rsp, %rcx
    movl $26, %esi
    movl $.l448_1, %edx
    movq %rbx, %rdi
    callq strftime
    jmp .l448_2
.l448_0:
    xorl %ebx, %ebx
.l448_2:
    movq %rbx, %rax
    addq $56, %rsp
    popq %rbx
    popq %r14
    retq
    .section .rodata
.l448_1:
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
    .zero 64
    .balign 4

timezone:
    .quad 0
    .balign 4

daylight:
    .long 0
    .balign 4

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
    jl .l460_0
    mulsd .l460_1(%rip), %xmm0
    movl $2046, %eax
    cmpl %eax, %edi
    cmovll %edi, %eax
    addl $-1023, %eax
    cmpl $2047, %edi
    movl $1023, %edi
    cmovbl %eax, %edi
    jmp .l460_2
.l460_0:
    cmpl $-1023, %edi
    jg .l460_2
    mulsd .l460_3(%rip), %xmm0
    cmpl $-1992, %edi
    ja .l460_4
    mulsd .l460_3(%rip), %xmm0
    leal 1938(%rdi), %eax
    cmpl $-2960, %edi
    movl $-1022, %edi
    cmovael %eax, %edi
    jmp .l460_2
.l460_4:
    addl $969, %edi
.l460_2:
    addl $1023, %edi
    shlq $52, %rdi
    movq %rdi, %xmm1
    mulsd %xmm0, %xmm1
    movapd %xmm1, %xmm0
    retq
    .section .rodata
.l460_1:
    .quad 0x7fe0000000000000
    .balign 8
.l460_3:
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
    jp .l465_0
    ucomisd .l465_1(%rip), %xmm0
    jbe .l465_2
    movsd .l465_3(%rip), %xmm2
    jmp .l465_4
.l465_2:
    xorpd %xmm2, %xmm2
    movsd .l465_5(%rip), %xmm3
    ucomisd %xmm0, %xmm3
    jbe .l465_6
.l465_4:
    movapd %xmm2, %xmm0
    retq
.l465_6:
    movsd .l465_7(%rip), %xmm3
    mulsd %xmm0, %xmm3
    movsd .l465_8(%rip), %xmm2
    addsd %xmm2, %xmm3
    roundsd $9, %xmm3, %xmm4
    cvttsd2si %xmm4, %edi
    movsd .l465_9(%rip), %xmm5
    mulsd %xmm4, %xmm5
    addsd %xmm0, %xmm5
    movsd .l465_10(%rip), %xmm0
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
    mulsd .l465_11(%rip), %xmm4
    addsd %xmm4, %xmm1
    addsd %xmm0, %xmm1
    movapd %xmm3, %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm3
    movsd .l465_12(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l465_13(%rip), %xmm4
    addsd %xmm1, %xmm3
    mulsd %xmm0, %xmm4
    addsd .l465_14(%rip), %xmm4
    movapd %xmm0, %xmm1
    mulsd %xmm0, %xmm4
    addsd .l465_15(%rip), %xmm4
    mulsd %xmm0, %xmm1
    mulsd %xmm0, %xmm4
    addsd .l465_16(%rip), %xmm4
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
    movsd .l465_17(%rip), %xmm6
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
    mulsd .l465_18(%rip), %xmm3
    movsd .l465_8(%rip), %xmm1
    mulsd %xmm3, %xmm1
    ucomisd %xmm1, %xmm0
    jbe .l465_19
    addsd %xmm2, %xmm3
    movapd %xmm3, %xmm0
    jmp scalbn
.l465_19:
    movsd .l465_20(%rip), %xmm1
    mulsd %xmm3, %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l465_21
    subsd %xmm3, %xmm2
.l465_21:
    movapd %xmm2, %xmm0
    jmp scalbn
.l465_0:
    movapd %xmm0, %xmm2
    jmp .l465_4
    .section .rodata
.l465_1:
    .quad 0x4086300000000000
    .balign 8
.l465_3:
    .quad 0x7ff0000000000000
.l465_5:
    .quad 0xc087500000000000
.l465_7:
    .quad 0x40471547652b82fe
.l465_8:
    .quad 0x3fe0000000000000
.l465_9:
    .quad 0xbf962e42fee00000
.l465_10:
    .quad 0xbd9a39ef35600000
.l465_11:
    .quad 0xbb993c7673007e5f
.l465_12:
    .quad 0x3f2a01a01a01a01a
.l465_13:
    .quad 0x3f56c16c16c16c17
.l465_14:
    .quad 0x3f81111111111111
.l465_15:
    .quad 0x3fa5555555555555
.l465_16:
    .quad 0x3fc5555555555555
.l465_17:
    .quad 0x41a0000002000000
.l465_18:
    .quad 0x3cb0000000000000
.l465_20:
    .quad 0xbfe0000000000000
    .balign 4

exp:
    xorps %xmm1, %xmm1
    jmp __lasm_exp

exp2:
    movapd .l467_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    ucomisd .l467_1(%rip), %xmm1
    jbe .l467_2
    xorpd %xmm1, %xmm1
    jmp __lasm_exp
.l467_2:
    xorps %xmm1, %xmm1
    roundsd $9, %xmm0, %xmm1
    ucomisd %xmm0, %xmm1
    jne .l467_3
    jp .l467_3
    cvttsd2si %xmm0, %eax
    cmpl $1024, %eax
    jl .l467_4
    movl $2046, %ecx
    cmpl %ecx, %eax
    cmovll %eax, %ecx
    addl $-1023, %ecx
    cmpl $2047, %eax
    movl $1023, %eax
    cmovbl %ecx, %eax
    movsd .l467_5(%rip), %xmm1
    jmp .l467_6
.l467_3:
    movsd .l467_7(%rip), %xmm1
    addsd %xmm0, %xmm1
    roundsd $9, %xmm1, %xmm1
    ucomisd .l467_8(%rip), %xmm1
    jbe .l467_9
    pushq %rax
    subsd %xmm1, %xmm0
    movsd %xmm1, (%rsp)
    movsd .l467_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l467_11(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movsd .l467_12(%rip), %xmm3
    movapd %xmm2, %xmm4
    mulsd %xmm3, %xmm4
    subsd %xmm1, %xmm4
    movsd .l467_13(%rip), %xmm5
    movapd %xmm0, %xmm6
    subsd %xmm2, %xmm6
    mulsd %xmm5, %xmm2
    subsd %xmm2, %xmm4
    mulsd %xmm6, %xmm3
    addsd %xmm4, %xmm3
    mulsd %xmm5, %xmm6
    mulsd .l467_14(%rip), %xmm0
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
.l467_4:
    cmpl $-1023, %eax
    jg .l467_15
    cmpl $-1992, %eax
    ja .l467_16
    leal 1938(%rax), %ecx
    cmpl $-2960, %eax
    movl $-1022, %eax
    cmovael %ecx, %eax
    xorpd %xmm1, %xmm1
    jmp .l467_6
.l467_9:
    movsd .l467_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l467_11(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l467_12(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    movsd .l467_13(%rip), %xmm6
    mulsd %xmm6, %xmm2
    subsd %xmm2, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    mulsd %xmm6, %xmm3
    subsd %xmm3, %xmm4
    mulsd .l467_14(%rip), %xmm0
    xorpd %xmm2, %xmm2
    addsd %xmm0, %xmm2
    addsd %xmm4, %xmm2
    movapd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    jmp __lasm_exp
.l467_15:
    movsd .l467_17(%rip), %xmm1
    jmp .l467_6
.l467_16:
    addl $969, %eax
    movsd .l467_18(%rip), %xmm1
.l467_6:
    addl $1023, %eax
    shlq $52, %rax
    movq %rax, %xmm0
    mulsd %xmm1, %xmm0
    retq
    .section .rodata
    .balign 16
.l467_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l467_1:
    .quad 0x4091300000000000
.l467_5:
    .quad 0x7fe0000000000000
.l467_7:
    .quad 0x3fe0000000000000
.l467_8:
    .quad 0xc08fe00000000000
.l467_10:
    .quad 0x3fe62e42fefa39ef
.l467_11:
    .quad 0x41a0000002000000
.l467_12:
    .quad 0x3fe62e4300000000
.l467_13:
    .quad 0x3e205c6110000000
.l467_14:
    .quad 0x3c7abc9e3b39803f
.l467_17:
    .quad 0x3ff0000000000000
.l467_18:
    .quad 0x0360000000000000
    .balign 4

exp10:
    movapd .l468_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    ucomisd .l468_1(%rip), %xmm1
    jbe .l468_2
    mulsd .l468_3(%rip), %xmm0
    xorpd %xmm1, %xmm1
    jmp __lasm_exp
.l468_2:
    movsd .l468_4(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l468_5(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l468_6(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    movsd .l468_7(%rip), %xmm6
    mulsd %xmm6, %xmm2
    addsd %xmm5, %xmm2
    mulsd %xmm3, %xmm4
    addsd %xmm2, %xmm4
    mulsd %xmm6, %xmm3
    addsd %xmm4, %xmm3
    mulsd .l468_8(%rip), %xmm0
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
.l468_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l468_1:
    .quad 0x4079000000000000
.l468_3:
    .quad 0x4008000000000000
.l468_4:
    .quad 0x40026bb1bbb55516
.l468_5:
    .quad 0x41a0000002000000
.l468_6:
    .quad 0x40026bb1b8000000
.l468_7:
    .quad 0x3e5daaa8b0000000
.l468_8:
    .quad 0xbcaf48ad494ea3e9
    .balign 4

__lasm_expm1:
    movsd .l469_0(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movsd .l469_1(%rip), %xmm1
    addsd %xmm1, %xmm2
    roundsd $9, %xmm2, %xmm3
    cvttsd2si %xmm3, %eax
    movsd .l469_2(%rip), %xmm4
    mulsd %xmm3, %xmm4
    addsd %xmm0, %xmm4
    movsd .l469_3(%rip), %xmm0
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
    mulsd .l469_4(%rip), %xmm3
    xorpd %xmm5, %xmm5
    addsd %xmm3, %xmm5
    addsd %xmm0, %xmm5
    movapd %xmm2, %xmm0
    addsd %xmm5, %xmm0
    movsd .l469_5(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l469_6(%rip), %xmm4
    subsd %xmm0, %xmm2
    mulsd %xmm0, %xmm4
    addsd .l469_7(%rip), %xmm4
    addsd %xmm5, %xmm2
    mulsd %xmm0, %xmm4
    addsd .l469_8(%rip), %xmm4
    movapd %xmm0, %xmm3
    mulsd %xmm0, %xmm4
    addsd .l469_9(%rip), %xmm4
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
    movsd .l469_10(%rip), %xmm5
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
    movsd .l469_11(%rip), %xmm3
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
.l469_0:
    .quad 0x40471547652b82fe
.l469_1:
    .quad 0x3fe0000000000000
.l469_2:
    .quad 0xbf962e42fee00000
.l469_3:
    .quad 0xbd9a39ef35600000
.l469_4:
    .quad 0xbb993c7673007e5f
.l469_5:
    .quad 0x3f2a01a01a01a01a
.l469_6:
    .quad 0x3f56c16c16c16c17
.l469_7:
    .quad 0x3f81111111111111
.l469_8:
    .quad 0x3fa5555555555555
.l469_9:
    .quad 0x3fc5555555555555
.l469_10:
    .quad 0x41a0000002000000
.l469_11:
    .quad 0xbff0000000000000
    .balign 4

expm1:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    je .l470_0
    movapd .l470_1(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l470_2(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l470_3
.l470_0:
    retq
.l470_3:
    ucomisd .l470_4(%rip), %xmm0
    jbe .l470_5
    xorpd %xmm1, %xmm1
    jmp __lasm_exp
.l470_5:
    movsd .l470_6(%rip), %xmm2
    ucomisd %xmm0, %xmm2
    jbe .l470_7
    movsd .l470_8(%rip), %xmm0
    retq
.l470_7:
    movsd .l470_9(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l470_10
    movapd %xmm0, %xmm1
    mulsd %xmm0, %xmm1
    movsd .l470_11(%rip), %xmm3
    mulsd %xmm1, %xmm3
    movapd %xmm3, %xmm2
    addsd %xmm0, %xmm2
    mulsd %xmm0, %xmm1
    movsd .l470_12(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l470_13(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l470_14(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l470_15(%rip), %xmm4
    mulsd %xmm0, %xmm4
    subsd %xmm2, %xmm0
    addsd %xmm3, %xmm0
    addsd .l470_16(%rip), %xmm4
    mulsd %xmm1, %xmm4
    addsd %xmm0, %xmm4
    addsd %xmm2, %xmm4
    movapd %xmm4, %xmm0
    retq
.l470_10:
    pushq %rax
    callq __lasm_expm1
    addq $8, %rsp
    retq
    .section .rodata
    .balign 16
.l470_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l470_2:
    .quad 0x3c90000000000000
.l470_4:
    .quad 0x4086280000000000
.l470_6:
    .quad 0xc044000000000000
.l470_8:
    .quad 0xbff0000000000000
.l470_9:
    .quad 0x3f761e4f765fd8ae
.l470_11:
    .quad 0x3fe0000000000000
.l470_12:
    .quad 0x3f2a01a01a01a01a
.l470_13:
    .quad 0x3f56c16c16c16c17
.l470_14:
    .quad 0x3f81111111111111
.l470_15:
    .quad 0x3fa5555555555555
.l470_16:
    .quad 0x3fc5555555555555
    .balign 4

__lasm_log:
    movsd .l471_0(%rip), %xmm3
    ucomisd %xmm0, %xmm3
    movsd .l471_1(%rip), %xmm2
    movapd %xmm0, %xmm4
    jbe .l471_2
    mulsd %xmm2, %xmm4
.l471_2:
    movq %xmm4, %rdx
    movabsq $-4604508406521266176, %rax
    addq %rdx, %rax
    movq %rax, %rsi
    sarq $52, %rsi
    leal -54(%rsi), %ecx
    ucomisd %xmm0, %xmm3
    jbe .l471_3
    mulsd %xmm2, %xmm1
.l471_3:
    cmovbel %esi, %ecx
    movabsq $-4503599627370496, %rdi
    andq %rdi, %rax
    subq %rax, %rdx
    movq %rdx, %xmm2
    xorpd %xmm4, %xmm4
    cmpl $1001, %esi
    jge .l471_4
    movabsq $4607182418800017408, %rsi
    subq %rax, %rsi
    movq %rsi, %xmm0
    mulsd %xmm0, %xmm1
    movapd %xmm1, %xmm4
.l471_4:
    movsd .l471_5(%rip), %xmm0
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
    addsd .l471_6(%rip), %xmm1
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
    movsd .l471_7(%rip), %xmm1
    mulsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    subsd %xmm3, %xmm4
    movapd %xmm3, %xmm2
    movapd %xmm3, %xmm5
    movsd .l471_8(%rip), %xmm6
    mulsd %xmm3, %xmm6
    addsd .l471_9(%rip), %xmm6
    mulsd %xmm3, %xmm6
    movsd .l471_10(%rip), %xmm7
    subsd %xmm6, %xmm7
    mulsd %xmm3, %xmm7
    movsd .l471_11(%rip), %xmm6
    subsd %xmm7, %xmm6
    mulsd %xmm3, %xmm6
    movsd .l471_12(%rip), %xmm7
    subsd %xmm6, %xmm7
    mulsd %xmm3, %xmm7
    movsd .l471_13(%rip), %xmm9
    subsd %xmm7, %xmm9
    xorps %xmm6, %xmm6
    cvtsi2sd %ecx, %xmm6
    mulsd %xmm3, %xmm9
    movsd .l471_14(%rip), %xmm10
    mulsd %xmm6, %xmm10
    movsd __lasm_log_table-4312(%rax,%rax,2), %xmm7
    movapd %xmm10, %xmm8
    addsd %xmm7, %xmm8
    movapd %xmm8, %xmm11
    addsd %xmm3, %xmm11
    mulsd .l471_15(%rip), %xmm6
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
    movsd .l471_16(%rip), %xmm3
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
    movsd .l471_17(%rip), %xmm5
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
.l471_0:
    .quad 0x0010000000000000
.l471_1:
    .quad 0x4350000000000000
.l471_5:
    .quad 0x4070000000000000
.l471_6:
    .quad 0xbff0000000000000
.l471_7:
    .quad 0x41a0000002000000
.l471_8:
    .quad 0xbfbc71c71c71c71c
.l471_9:
    .quad 0x3fc0000000000000
.l471_10:
    .quad 0x3fc2492492492492
.l471_11:
    .quad 0x3fc5555555555555
.l471_12:
    .quad 0x3fc999999999999a
.l471_13:
    .quad 0x3fd0000000000000
.l471_14:
    .quad 0x3fe62e42fefa2000
.l471_15:
    .quad 0x3d69ef35793c7673
.l471_16:
    .quad 0x3fd5555555555555
.l471_17:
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
    je .l472_0
    pushq %rax
    xorps %xmm1, %xmm1
    callq __lasm_log
    movapd %xmm0, %xmm1
    addq $8, %rsp
    jmp .l472_1
.l472_0:
    xorpd %xmm1, %xmm1
    movdqa %xmm0, %xmm2
    cmpltsd %xmm1, %xmm2
    movsd .l472_2(%rip), %xmm3
    andpd %xmm2, %xmm3
    andnpd %xmm0, %xmm2
    orpd %xmm3, %xmm2
    cmpeqsd %xmm1, %xmm0
    movapd %xmm0, %xmm3
    andnpd %xmm2, %xmm3
    movsd .l472_3(%rip), %xmm1
    andpd %xmm0, %xmm1
    orpd %xmm3, %xmm1
.l472_1:
    movapd %xmm1, %xmm0
    retq
    .section .rodata
    .balign 8
.l472_2:
    .quad 0x7ff8000000000000
.l472_3:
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
    je .l473_0
    pushq %rax
    xorpd %xmm1, %xmm1
    movapd %xmm2, %xmm0
    callq __lasm_log
    movapd %xmm0, %xmm2
    movapd %xmm1, %xmm0
    movsd .l473_1(%rip), %xmm3
    movapd %xmm2, %xmm1
    mulsd %xmm3, %xmm1
    movsd .l473_2(%rip), %xmm4
    mulsd %xmm2, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm2, %xmm5
    subsd %xmm5, %xmm4
    movapd %xmm2, %xmm5
    subsd %xmm4, %xmm5
    movsd .l473_3(%rip), %xmm6
    movapd %xmm4, %xmm7
    mulsd %xmm6, %xmm7
    subsd %xmm1, %xmm7
    movsd .l473_4(%rip), %xmm8
    mulsd %xmm8, %xmm4
    subsd %xmm4, %xmm7
    mulsd %xmm5, %xmm6
    addsd %xmm7, %xmm6
    mulsd %xmm8, %xmm5
    subsd %xmm5, %xmm6
    mulsd .l473_5(%rip), %xmm2
    mulsd %xmm3, %xmm0
    addsd %xmm2, %xmm0
    addsd %xmm6, %xmm0
    addsd %xmm1, %xmm0
    addq $8, %rsp
    retq
.l473_0:
    pxor %xmm0, %xmm0
    movdqa %xmm2, %xmm1
    cmpltsd %xmm0, %xmm1
    movsd .l473_6(%rip), %xmm3
    andpd %xmm1, %xmm3
    andnpd %xmm2, %xmm1
    orpd %xmm3, %xmm1
    cmpeqsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    andnpd %xmm1, %xmm3
    movsd .l473_7(%rip), %xmm0
    andpd %xmm2, %xmm0
    orpd %xmm3, %xmm0
    retq
    .section .rodata
.l473_1:
    .quad 0x3ff71547652b82fe
.l473_2:
    .quad 0x41a0000002000000
.l473_3:
    .quad 0x3ff7154768000000
.l473_4:
    .quad 0x3e46a3e810000000
.l473_5:
    .quad 0x3c7777d0ffda0d24
    .balign 8
.l473_6:
    .quad 0x7ff8000000000000
.l473_7:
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
    je .l474_0
    pushq %rax
    xorpd %xmm1, %xmm1
    movapd %xmm2, %xmm0
    callq __lasm_log
    movapd %xmm0, %xmm2
    movapd %xmm1, %xmm0
    movsd .l474_1(%rip), %xmm3
    movapd %xmm2, %xmm1
    mulsd %xmm3, %xmm1
    movsd .l474_2(%rip), %xmm4
    mulsd %xmm2, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm2, %xmm5
    subsd %xmm5, %xmm4
    movapd %xmm2, %xmm5
    subsd %xmm4, %xmm5
    movsd .l474_3(%rip), %xmm6
    movapd %xmm4, %xmm7
    mulsd %xmm6, %xmm7
    subsd %xmm1, %xmm7
    movsd .l474_4(%rip), %xmm8
    mulsd %xmm8, %xmm4
    subsd %xmm4, %xmm7
    mulsd %xmm5, %xmm6
    addsd %xmm7, %xmm6
    mulsd %xmm8, %xmm5
    subsd %xmm5, %xmm6
    mulsd .l474_5(%rip), %xmm2
    mulsd %xmm3, %xmm0
    addsd %xmm2, %xmm0
    addsd %xmm6, %xmm0
    addsd %xmm1, %xmm0
    addq $8, %rsp
    retq
.l474_0:
    pxor %xmm0, %xmm0
    movdqa %xmm2, %xmm1
    cmpltsd %xmm0, %xmm1
    movsd .l474_6(%rip), %xmm3
    andpd %xmm1, %xmm3
    andnpd %xmm2, %xmm1
    orpd %xmm3, %xmm1
    cmpeqsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    andnpd %xmm1, %xmm3
    movsd .l474_7(%rip), %xmm0
    andpd %xmm2, %xmm0
    orpd %xmm3, %xmm0
    retq
    .section .rodata
.l474_1:
    .quad 0x3fdbcb7b1526e50e
.l474_2:
    .quad 0x41a0000002000000
.l474_3:
    .quad 0x3fdbcb7b18000000
.l474_4:
    .quad 0x3e26c8d790000000
.l474_5:
    .quad 0x3c695355baaafad3
    .balign 8
.l474_6:
    .quad 0x7ff8000000000000
.l474_7:
    .quad 0xfff0000000000000
    .balign 4

log1p:
    ucomisd .l475_0(%rip), %xmm0
    je .l475_1
    movapd .l475_2(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l475_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    ja .l475_1
    movsd .l475_4(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jae .l475_5
    pushq %rax
    movsd .l475_6(%rip), %xmm3
    movapd %xmm0, %xmm2
    addsd %xmm3, %xmm2
    movsd .l475_4(%rip), %xmm1
    addsd %xmm2, %xmm1
    subsd %xmm1, %xmm0
    subsd %xmm2, %xmm1
    addsd %xmm3, %xmm1
    addsd %xmm0, %xmm1
    movapd %xmm2, %xmm0
    callq __lasm_log
    addq $8, %rsp
.l475_1:
    retq
.l475_5:
    cmpeqsd .l475_4(%rip), %xmm0
    movq %xmm0, %rax
    andl $1, %eax
    movsd .l475_7(,%rax,8), %xmm0
    retq
    .section .rodata
    .balign 8
.l475_0:
    .quad 0x7ff0000000000000
    .balign 16
.l475_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l475_3:
    .quad 0x3c90000000000000
.l475_4:
    .quad 0xbff0000000000000
.l475_6:
    .quad 0x3ff0000000000000
.l475_7:
    .quad 0x7ff8000000000000, 0xfff0000000000000
    .balign 4

pow:
    pushq %rbx
    subq $32, %rsp
    movapd %xmm1, %xmm5
    movsd .l476_0(%rip), %xmm1
    ucomisd %xmm1, %xmm0
    jne .l476_1
    jnp .l476_2
.l476_1:
    movapd %xmm0, %xmm4
    xorpd %xmm0, %xmm0
    ucomisd %xmm0, %xmm5
    jne .l476_3
    jnp .l476_2
.l476_3:
    ucomisd %xmm5, %xmm4
    jp .l476_4
    movapd .l476_5(%rip), %xmm2
    movapd %xmm4, %xmm0
    andpd %xmm2, %xmm0
    andpd %xmm5, %xmm2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm5, %xmm1
    cmpeqpd %xmm5, %xmm1
    movsd .l476_6(%rip), %xmm3
    xorl %ebx, %ebx
    ucomisd %xmm2, %xmm3
    cmplepd %xmm2, %xmm3
    orpd %xmm1, %xmm3
    movd %xmm3, %eax
    jbe .l476_7
    testb $1, %al
    je .l476_7
    cvttsd2si %xmm5, %rbx
    andb $1, %bl
.l476_7:
    ucomisd .l476_8(%rip), %xmm2
    jb .l476_9
    movsd .l476_0(%rip), %xmm1
    ucomisd %xmm1, %xmm0
    jne .l476_10
    jnp .l476_2
.l476_10:
    xorpd %xmm1, %xmm1
    xorpd %xmm2, %xmm2
    cmpnltpd %xmm5, %xmm2
    movsd .l476_0(%rip), %xmm3
    cmpltpd %xmm0, %xmm3
    xorpd %xmm2, %xmm3
    movd %xmm3, %eax
    testb $1, %al
    je .l476_2
    movsd .l476_8(%rip), %xmm1
    jmp .l476_2
.l476_9:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm4
    jne .l476_11
    jnp .l476_12
.l476_11:
    ucomisd .l476_8(%rip), %xmm0
    jae .l476_12
    ucomisd %xmm4, %xmm1
    seta %cl
    xorb $1, %al
    testb %al, %cl
    jne .l476_13
    movsd .l476_0(%rip), %xmm1
    ucomisd %xmm1, %xmm0
    jne .l476_14
    jnp .l476_15
.l476_14:
    xorpd %xmm1, %xmm1
    ucomisd .l476_16(%rip), %xmm2
    jbe .l476_17
    xorpd %xmm2, %xmm2
    cmpnltpd %xmm5, %xmm2
    movsd .l476_0(%rip), %xmm3
    cmpltpd %xmm0, %xmm3
    xorpd %xmm2, %xmm3
    movd %xmm3, %eax
    testb $1, %al
    je .l476_15
    movsd .l476_8(%rip), %xmm1
    jmp .l476_15
.l476_12:
    cmpnltpd %xmm1, %xmm5
    movapd %xmm4, %xmm0
    cmpeqpd %xmm1, %xmm0
    xorpd %xmm5, %xmm0
    movd %xmm0, %eax
    testb $1, %al
    je .l476_18
    movsd .l476_8(%rip), %xmm1
.l476_18:
    testb %bl, %bl
    je .l476_2
    andpd .l476_5(%rip), %xmm1
    andpd .l476_19(%rip), %xmm4
    orpd %xmm4, %xmm1
    jmp .l476_2
.l476_13:
    movsd .l476_20(%rip), %xmm1
    jmp .l476_2
.l476_17:
    movapd %xmm4, 16(%rsp)
    movapd %xmm5, (%rsp)
    callq __lasm_log
    movsd .l476_21(%rip), %xmm2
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
.l476_15:
    testb %bl, %bl
    jne .l476_22
    movapd %xmm1, %xmm0
    jmp .l476_23
.l476_22:
    movapd .l476_19(%rip), %xmm0
    xorpd %xmm1, %xmm0
.l476_23:
    xorpd %xmm2, %xmm2
    cmpltsd %xmm2, %xmm4
    andpd %xmm4, %xmm0
    andnpd %xmm1, %xmm4
    orpd %xmm0, %xmm4
.l476_24:
    movapd %xmm4, %xmm1
.l476_2:
    movapd %xmm1, %xmm0
    addq $32, %rsp
    popq %rbx
    retq
.l476_4:
    addsd %xmm5, %xmm4
    jmp .l476_24
    .section .rodata
    .balign 8
.l476_0:
    .quad 0x3ff0000000000000
    .balign 16
.l476_5:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l476_6:
    .quad 0x4340000000000000
.l476_8:
    .quad 0x7ff0000000000000
.l476_16:
    .quad 0x4400000000000000
.l476_19:
    .quad 0x8000000000000000, 0x8000000000000000
.l476_20:
    .quad 0x7ff8000000000000
.l476_21:
    .quad 0x41a0000002000000
    .balign 4

cbrt:
    movapd %xmm0, %xmm2
    xorpd %xmm0, %xmm0
    ucomisd %xmm0, %xmm2
    jne .l477_0
    jnp .l477_1
.l477_0:
    movapd .l477_2(%rip), %xmm0
    andpd %xmm2, %xmm0
    movsd .l477_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l477_1
    subq $24, %rsp
    xorpd %xmm1, %xmm1
    movapd %xmm2, (%rsp)
    callq __lasm_log
    movsd .l477_4(%rip), %xmm3
    movapd %xmm0, %xmm2
    mulsd %xmm3, %xmm2
    movsd .l477_5(%rip), %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm0, %xmm5
    subsd %xmm5, %xmm4
    movapd %xmm0, %xmm5
    subsd %xmm4, %xmm5
    movsd .l477_6(%rip), %xmm6
    movapd %xmm4, %xmm7
    mulsd %xmm6, %xmm7
    subsd %xmm2, %xmm7
    movsd .l477_7(%rip), %xmm8
    mulsd %xmm8, %xmm4
    subsd %xmm4, %xmm7
    mulsd %xmm5, %xmm6
    addsd %xmm7, %xmm6
    mulsd %xmm8, %xmm5
    mulsd .l477_8(%rip), %xmm0
    subsd %xmm5, %xmm6
    mulsd %xmm3, %xmm1
    addsd %xmm0, %xmm1
    addsd %xmm6, %xmm1
    movapd %xmm2, %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm2
    addsd %xmm2, %xmm1
    callq __lasm_exp
    andpd .l477_2(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l477_9(%rip), %xmm1
    orpd %xmm1, %xmm0
    addq $24, %rsp
    retq
.l477_1:
    movapd %xmm2, %xmm0
    retq
    .section .rodata
    .balign 16
.l477_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l477_3:
    .quad 0x7ff0000000000000
.l477_4:
    .quad 0x3fd5555555555555
.l477_5:
    .quad 0x41a0000002000000
.l477_6:
    .quad 0x3fd5555558000000
.l477_7:
    .quad 0x3e25555558000000
.l477_8:
    .quad 0x3c75555555555555
.l477_9:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

__lasm_half_exp:
    movsd .l478_0(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movsd .l478_1(%rip), %xmm1
    addsd %xmm1, %xmm2
    roundsd $9, %xmm2, %xmm2
    cvttsd2si %xmm2, %edi
    movsd .l478_2(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd %xmm3, %xmm0
    movsd .l478_3(%rip), %xmm3
    mulsd %xmm2, %xmm3
    movapd %xmm3, %xmm5
    addsd %xmm0, %xmm5
    movapd %xmm5, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm5, %xmm6
    subsd %xmm4, %xmm6
    subsd %xmm6, %xmm0
    subsd %xmm4, %xmm3
    mulsd .l478_4(%rip), %xmm2
    addsd %xmm3, %xmm0
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm3, %xmm0
    movapd %xmm5, %xmm4
    addsd %xmm0, %xmm4
    subsd %xmm4, %xmm5
    addsd %xmm5, %xmm0
    movsd .l478_5(%rip), %xmm2
    mulsd %xmm4, %xmm2
    addsd .l478_6(%rip), %xmm2
    movapd %xmm4, %xmm3
    mulsd %xmm4, %xmm2
    addsd .l478_7(%rip), %xmm2
    mulsd %xmm4, %xmm3
    mulsd %xmm4, %xmm2
    addsd .l478_8(%rip), %xmm2
    mulsd %xmm4, %xmm2
    addsd .l478_9(%rip), %xmm2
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
    movsd .l478_10(%rip), %xmm6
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
.l478_0:
    .quad 0x40471547652b82fe
.l478_1:
    .quad 0x3fe0000000000000
.l478_2:
    .quad 0xbf962e42fee00000
.l478_3:
    .quad 0xbd9a39ef35600000
.l478_4:
    .quad 0xbb993c7673007e5f
.l478_5:
    .quad 0x3f2a01a01a01a01a
.l478_6:
    .quad 0x3f56c16c16c16c17
.l478_7:
    .quad 0x3f81111111111111
.l478_8:
    .quad 0x3fa5555555555555
.l478_9:
    .quad 0x3fc5555555555555
.l478_10:
    .quad 0x41a0000002000000
    .balign 4

sinh:
    subq $24, %rsp
    movapd %xmm0, %xmm3
    movapd .l479_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l479_1(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l479_2
    movsd .l479_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    ja .l479_2
    movsd .l479_4(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l479_5
    movapd %xmm3, %xmm0
    mulsd %xmm3, %xmm0
    movsd .l479_6(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l479_7(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l479_8(%rip), %xmm1
    mulsd %xmm0, %xmm1
    mulsd %xmm3, %xmm0
    addsd .l479_9(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd %xmm1, %xmm3
.l479_2:
    movapd %xmm3, %xmm0
.l479_10:
    addq $24, %rsp
    retq
.l479_5:
    ucomisd .l479_11(%rip), %xmm1
    jbe .l479_12
    ucomisd .l479_13(%rip), %xmm1
    ja .l479_14
    movapd %xmm1, %xmm0
    movapd %xmm3, (%rsp)
    callq __lasm_half_exp
    movapd (%rsp), %xmm3
.l479_14:
    andpd .l479_15(%rip), %xmm3
    andpd .l479_0(%rip), %xmm0
    orpd %xmm3, %xmm0
    jmp .l479_10
.l479_12:
    movapd %xmm1, %xmm0
    movapd %xmm3, (%rsp)
    callq __lasm_expm1
    movsd .l479_16(%rip), %xmm2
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
    movsd .l479_17(%rip), %xmm6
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
    mulsd .l479_18(%rip), %xmm0
    andpd .l479_0(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l479_15(%rip), %xmm1
    orpd %xmm1, %xmm0
    jmp .l479_10
    .section .rodata
    .balign 16
.l479_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l479_1:
    .quad 0x7ff0000000000000
.l479_3:
    .quad 0x3e30000000000000
.l479_4:
    .quad 0x3f947ae147ae147b
.l479_6:
    .quad 0x3ec71de3a556c734
.l479_7:
    .quad 0x3f2a01a01a01a01a
.l479_8:
    .quad 0x3f81111111111111
.l479_9:
    .quad 0x3fc5555555555555
.l479_11:
    .quad 0x4044000000000000
.l479_13:
    .quad 0x4086380000000000
.l479_15:
    .quad 0x8000000000000000, 0x8000000000000000
.l479_16:
    .quad 0x3ff0000000000000
.l479_17:
    .quad 0x41a0000002000000
.l479_18:
    .quad 0x3fe0000000000000
    .balign 4

cosh:
    movapd %xmm0, %xmm1
    andpd .l480_0(%rip), %xmm1
    movsd .l480_1(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l480_2
    ucomisd .l480_3(%rip), %xmm1
    jbe .l480_4
    ucomisd .l480_5(%rip), %xmm1
    ja .l480_6
    movapd %xmm1, %xmm0
    jmp __lasm_half_exp
.l480_2:
    movapd %xmm1, %xmm0
    retq
.l480_4:
    movsd .l480_7(%rip), %xmm0
    mulsd %xmm1, %xmm0
    movsd .l480_8(%rip), %xmm2
    addsd %xmm2, %xmm0
    roundsd $9, %xmm0, %xmm0
    cvttsd2si %xmm0, %eax
    movsd .l480_9(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd %xmm1, %xmm3
    movsd .l480_10(%rip), %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm4, %xmm1
    addsd %xmm3, %xmm1
    movapd %xmm1, %xmm5
    subsd %xmm3, %xmm5
    subsd %xmm5, %xmm4
    subsd %xmm1, %xmm5
    addsd %xmm3, %xmm5
    mulsd .l480_11(%rip), %xmm0
    addsd %xmm4, %xmm5
    xorpd %xmm3, %xmm3
    addsd %xmm0, %xmm3
    addsd %xmm5, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    movsd .l480_12(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l480_13(%rip), %xmm3
    movapd %xmm0, %xmm4
    mulsd %xmm0, %xmm3
    addsd .l480_14(%rip), %xmm3
    mulsd %xmm0, %xmm4
    mulsd %xmm0, %xmm3
    addsd .l480_15(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l480_16(%rip), %xmm3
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
    movsd .l480_17(%rip), %xmm1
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
    movsd .l480_18(%rip), %xmm4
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
.l480_6:
    retq
    .section .rodata
    .balign 16
.l480_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l480_1:
    .quad 0x7ff0000000000000
.l480_3:
    .quad 0x4044000000000000
.l480_5:
    .quad 0x4086380000000000
.l480_7:
    .quad 0x40471547652b82fe
.l480_8:
    .quad 0x3fe0000000000000
.l480_9:
    .quad 0xbf962e42fee00000
.l480_10:
    .quad 0xbd9a39ef35600000
.l480_11:
    .quad 0xbb993c7673007e5f
.l480_12:
    .quad 0x3f2a01a01a01a01a
.l480_13:
    .quad 0x3f56c16c16c16c17
.l480_14:
    .quad 0x3f81111111111111
.l480_15:
    .quad 0x3fa5555555555555
.l480_16:
    .quad 0x3fc5555555555555
.l480_17:
    .quad 0x41a0000002000000
.l480_18:
    .quad 0x3ff0000000000000
    .balign 4

tanh:
    movapd %xmm0, %xmm3
    movapd .l481_0(%rip), %xmm0
    andpd %xmm3, %xmm0
    movsd .l481_1(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l481_2
    movsd .l481_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    ja .l481_4
    ucomisd .l481_5(%rip), %xmm0
    ja .l481_6
    movsd .l481_7(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l481_8
    movapd %xmm3, %xmm0
    mulsd %xmm3, %xmm0
    movsd .l481_9(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l481_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l481_11(%rip), %xmm2
    subsd %xmm1, %xmm2
    mulsd %xmm0, %xmm2
    mulsd %xmm3, %xmm0
    movsd .l481_12(%rip), %xmm1
    subsd %xmm2, %xmm1
    mulsd %xmm0, %xmm1
    subsd %xmm1, %xmm3
    jmp .l481_4
.l481_2:
    ucomisd %xmm3, %xmm3
    jp .l481_4
.l481_6:
    andpd .l481_13(%rip), %xmm3
    orpd .l481_14(%rip), %xmm3
.l481_4:
    movapd %xmm3, %xmm0
    retq
.l481_8:
    subq $24, %rsp
    addsd %xmm0, %xmm0
    movapd %xmm3, (%rsp)
    callq __lasm_expm1
    movsd .l481_15(%rip), %xmm3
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
    movsd .l481_16(%rip), %xmm6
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
    andpd .l481_0(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l481_13(%rip), %xmm1
    orpd %xmm1, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l481_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l481_1:
    .quad 0x7ff0000000000000
.l481_3:
    .quad 0x3e30000000000000
.l481_5:
    .quad 0x4036000000000000
.l481_7:
    .quad 0x3f847ae147ae147b
.l481_9:
    .quad 0xbf9664f4882c10fa
.l481_10:
    .quad 0x3faba1ba1ba1ba1c
.l481_11:
    .quad 0x3fc1111111111111
.l481_12:
    .quad 0x3fd5555555555555
.l481_13:
    .quad 0x8000000000000000, 0x8000000000000000
.l481_14:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l481_15:
    .quad 0x4000000000000000
.l481_16:
    .quad 0x41a0000002000000
    .balign 4

asinh:
    subq $24, %rsp
    movapd %xmm0, %xmm4
    movapd .l482_0(%rip), %xmm0
    andpd %xmm4, %xmm0
    movsd .l482_1(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l482_2
    movsd .l482_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    ja .l482_2
    ucomisd .l482_4(%rip), %xmm0
    jbe .l482_5
    xorpd %xmm1, %xmm1
    movapd %xmm4, (%rsp)
    callq __lasm_log
    movsd .l482_6(%rip), %xmm2
    movapd %xmm0, %xmm3
    addsd %xmm2, %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm3, %xmm5
    subsd %xmm4, %xmm5
    subsd %xmm5, %xmm0
    subsd %xmm4, %xmm2
    addsd %xmm2, %xmm0
    addsd .l482_7(%rip), %xmm1
    addsd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    jmp .l482_8
.l482_5:
    movsd .l482_9(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    movapd %xmm4, %xmm1
    mulsd %xmm4, %xmm1
    jbe .l482_10
    movapd %xmm1, %xmm0
    mulsd %xmm4, %xmm0
    movsd .l482_11(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd .l482_12(%rip), %xmm2
    mulsd %xmm1, %xmm2
    movsd .l482_13(%rip), %xmm3
    subsd %xmm2, %xmm3
    mulsd %xmm1, %xmm3
    movsd .l482_14(%rip), %xmm1
    subsd %xmm3, %xmm1
    mulsd %xmm0, %xmm1
    subsd %xmm1, %xmm4
.l482_2:
    movapd %xmm4, %xmm0
    jmp .l482_15
.l482_10:
    movapd %xmm4, (%rsp)
    movsd .l482_16(%rip), %xmm2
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
    movsd .l482_17(%rip), %xmm4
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
    jne .l482_18
    jnp .l482_19
.l482_18:
    xorps %xmm1, %xmm1
    sqrtsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l482_16(%rip), %xmm5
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
.l482_19:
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
.l482_8:
    andpd .l482_0(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l482_20(%rip), %xmm1
    orpd %xmm1, %xmm0
.l482_15:
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l482_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l482_1:
    .quad 0x7ff0000000000000
.l482_3:
    .quad 0x3e30000000000000
.l482_4:
    .quad 0x41b0000000000000
.l482_6:
    .quad 0x3fe62e42fefa39ef
.l482_7:
    .quad 0x3c7abc9e3b39803f
.l482_9:
    .quad 0x3f847ae147ae147b
.l482_11:
    .quad 0xbf9f1c71c71c71c7
.l482_12:
    .quad 0x3fa6db6db6db6db7
.l482_13:
    .quad 0x3fb3333333333333
.l482_14:
    .quad 0x3fc5555555555555
.l482_16:
    .quad 0x41a0000002000000
.l482_17:
    .quad 0x3ff0000000000000
.l482_20:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

acosh:
    pushq %rax
    ucomisd .l483_0(%rip), %xmm0
    jae .l483_1
    movapd %xmm0, %xmm1
    cmpunordsd %xmm0, %xmm1
    andpd %xmm1, %xmm0
    movsd .l483_2(%rip), %xmm2
    andnpd %xmm2, %xmm1
    orpd %xmm0, %xmm1
    jmp .l483_3
.l483_1:
    movsd .l483_4(%rip), %xmm1
    ucomisd %xmm1, %xmm0
    jae .l483_3
    ucomisd .l483_5(%rip), %xmm0
    jbe .l483_6
    xorpd %xmm1, %xmm1
    callq __lasm_log
    movsd .l483_7(%rip), %xmm2
    movapd %xmm0, %xmm3
    addsd %xmm2, %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm3, %xmm5
    subsd %xmm4, %xmm5
    subsd %xmm5, %xmm0
    subsd %xmm4, %xmm2
    addsd %xmm0, %xmm2
    addsd .l483_8(%rip), %xmm1
    addsd %xmm2, %xmm1
    addsd %xmm3, %xmm1
    jmp .l483_3
.l483_6:
    addsd .l483_9(%rip), %xmm0
    movapd %xmm0, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l483_10(%rip), %xmm1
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
    jne .l483_11
    jnp .l483_12
.l483_11:
    xorps %xmm3, %xmm3
    sqrtsd %xmm2, %xmm3
    movapd %xmm3, %xmm4
    mulsd %xmm3, %xmm4
    movsd .l483_10(%rip), %xmm5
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
.l483_12:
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
    movsd .l483_0(%rip), %xmm4
    movapd %xmm2, %xmm0
    addsd %xmm4, %xmm0
    movsd .l483_9(%rip), %xmm1
    addsd %xmm0, %xmm1
    subsd %xmm1, %xmm2
    subsd %xmm0, %xmm1
    addsd %xmm4, %xmm1
    addsd %xmm2, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_log
    movapd %xmm0, %xmm1
.l483_3:
    movapd %xmm1, %xmm0
    popq %rax
    retq
    .section .rodata
    .balign 8
.l483_0:
    .quad 0x3ff0000000000000
.l483_2:
    .quad 0x7ff8000000000000
.l483_4:
    .quad 0x7ff0000000000000
.l483_5:
    .quad 0x41b0000000000000
.l483_7:
    .quad 0x3fe62e42fefa39ef
.l483_8:
    .quad 0x3c7abc9e3b39803f
.l483_9:
    .quad 0xbff0000000000000
.l483_10:
    .quad 0x41a0000002000000
    .balign 4

atanh:
    movapd %xmm0, %xmm2
    movapd .l484_0(%rip), %xmm5
    andpd %xmm0, %xmm5
    movsd .l484_1(%rip), %xmm1
    ucomisd %xmm5, %xmm1
    jbe .l484_2
    movsd .l484_3(%rip), %xmm0
    ucomisd %xmm5, %xmm0
    ja .l484_4
    movsd .l484_5(%rip), %xmm0
    ucomisd %xmm5, %xmm0
    jbe .l484_6
    movapd %xmm2, %xmm0
    mulsd %xmm2, %xmm0
    movsd .l484_7(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l484_8(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l484_9(%rip), %xmm1
    mulsd %xmm0, %xmm1
    mulsd %xmm2, %xmm0
    addsd .l484_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd %xmm1, %xmm2
    jmp .l484_4
.l484_2:
    ucomisd .l484_1(%rip), %xmm5
    jne .l484_11
    jp .l484_11
    andpd .l484_12(%rip), %xmm2
    orpd .l484_13(%rip), %xmm2
    jmp .l484_4
.l484_11:
    movapd %xmm2, %xmm0
    cmpunordsd %xmm2, %xmm0
    andpd %xmm0, %xmm2
    movsd .l484_14(%rip), %xmm1
    andnpd %xmm1, %xmm0
    orpd %xmm0, %xmm2
.l484_4:
    movapd %xmm2, %xmm0
    retq
.l484_6:
    subq $24, %rsp
    movapd %xmm2, (%rsp)
    movapd %xmm5, %xmm2
    addsd %xmm1, %xmm2
    movsd .l484_15(%rip), %xmm0
    movapd %xmm2, %xmm4
    addsd %xmm0, %xmm4
    movapd %xmm1, %xmm3
    subsd %xmm5, %xmm3
    movapd %xmm5, %xmm6
    subsd %xmm4, %xmm6
    subsd %xmm2, %xmm4
    addsd %xmm1, %xmm4
    addsd %xmm6, %xmm4
    movapd .l484_12(%rip), %xmm6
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
    movsd .l484_16(%rip), %xmm6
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
    mulsd .l484_17(%rip), %xmm0
    movapd .l484_0(%rip), %xmm1
    andpd %xmm1, %xmm0
    andnpd (%rsp), %xmm1
    orpd %xmm1, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l484_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l484_1:
    .quad 0x3ff0000000000000
.l484_3:
    .quad 0x3e30000000000000
.l484_5:
    .quad 0x3f847ae147ae147b
.l484_7:
    .quad 0x3fbc71c71c71c71c
.l484_8:
    .quad 0x3fc2492492492492
.l484_9:
    .quad 0x3fc999999999999a
.l484_10:
    .quad 0x3fd5555555555555
.l484_12:
    .quad 0x8000000000000000, 0x8000000000000000
.l484_13:
    .quad 0x7ff0000000000000, 0x7ff0000000000000
.l484_14:
    .quad 0x7ff8000000000000
.l484_15:
    .quad 0xbff0000000000000
.l484_16:
    .quad 0x41a0000002000000
.l484_17:
    .quad 0x3fe0000000000000
    .balign 4

__lasm_quarters:
    movapd .l485_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l485_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jae .l485_2
    movsd .l485_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l485_4
    movsd .l485_5(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l485_6(%rip), %xmm1
    roundsd $9, %xmm1, %xmm3
    movsd .l485_7(%rip), %xmm2
    mulsd %xmm3, %xmm2
    addsd %xmm0, %xmm2
    movsd .l485_8(%rip), %xmm0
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
    movsd .l485_9(%rip), %xmm2
    mulsd %xmm3, %xmm2
    movsd .l485_10(%rip), %xmm4
    mulsd %xmm3, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm3, %xmm5
    subsd %xmm5, %xmm4
    cvttsd2si %xmm3, %eax
    subsd %xmm4, %xmm3
    movsd .l485_11(%rip), %xmm5
    movapd %xmm4, %xmm6
    mulsd %xmm5, %xmm6
    subsd %xmm2, %xmm6
    movsd .l485_12(%rip), %xmm7
    mulsd %xmm7, %xmm4
    subsd %xmm4, %xmm6
    mulsd %xmm3, %xmm5
    addsd %xmm6, %xmm5
    mulsd %xmm7, %xmm3
    subsd %xmm3, %xmm5
    movapd %xmm1, %xmm3
    subsd %xmm2, %xmm3
    xorpd .l485_13(%rip), %xmm2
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
    jmp .l485_14
.l485_2:
    movsd %xmm0, (%rdi)
    movq $0, 8(%rdi)
    xorl %eax, %eax
    retq
.l485_4:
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
.l485_15:
    movl $0, %r10d
    cmpq $37, %r9
    ja .l485_16
    movl __lasm_two_over_pi(,%r9,4), %r10d
.l485_16:
    movl %r10d, -40(%rsp,%r8,4)
    incq %r8
    incq %r9
    cmpq $7, %r8
    jne .l485_15
    movl %esi, %r8d
    movl $8, %r9d
    xorl %esi, %esi
.l485_17:
    movl -48(%rsp,%r9,4), %r10d
    imulq %r8, %r10
    addq %r10, %rsi
    movl %esi, -88(%rsp,%r9,4)
    shrq $32, %rsi
    decq %r9
    cmpq $1, %r9
    jne .l485_17
    orq $1048576, %rdx
    movl %esi, -84(%rsp)
    movl $28, %esi
    xorl %r8d, %r8d
.l485_18:
    movl -44(%rsp,%rsi), %r9d
    imulq %rdx, %r9
    movl -88(%rsp,%rsi), %r10d
    addq %r8, %r10
    addq %r9, %r10
    movl %r10d, -88(%rsp,%rsi)
    movq %r10, %r8
    shrq $32, %r8
    addq $-4, %rsi
    jne .l485_18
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
.l485_19:
    leaq (%rax,%rsi), %r8
    cmpq $8, %r8
    jg .l485_20
    leaq (%rax,%rsi), %r9
    addq $-8, %r9
    movl -4(%rdx,%rsi,4), %r8d
    shlq $32, %r8
    testq %r9, %r9
    je .l485_21
    movl (%rdx,%rsi,4), %r9d
    jmp .l485_22
.l485_20:
    xorl %r8d, %r8d
.l485_21:
    xorl %r9d, %r9d
.l485_22:
    movl %r9d, %r9d
    orq %r8, %r9
    shlq %cl, %r9
    shrq $32, %r9
    movl %r9d, -120(%rsp,%rsi,4)
    incq %rsi
    cmpq $5, %rsi
    jne .l485_19
    movl -120(%rsp), %ecx
    movl -116(%rsp), %eax
    testl %eax, %eax
    js .l485_23
    movl %eax, %edx
    jmp .l485_24
.l485_23:
    xorl %edx, %edx
.l485_25:
    notl -116(%rsp,%rdx,4)
    incq %rdx
    cmpq $4, %rdx
    jne .l485_25
    incl %ecx
    movl -116(%rsp), %edx
.l485_24:
    testl %eax, %eax
    movl %edx, %eax
    cvtsi2sd %rax, %xmm3
    setns %dl
    mulsd .l485_26(%rip), %xmm3
    movl -112(%rsp), %eax
    cvtsi2sd %rax, %xmm2
    mulsd .l485_27(%rip), %xmm2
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
    mulsd .l485_28(%rip), %xmm5
    subsd %xmm4, %xmm2
    movl -104(%rsp), %eax
    cvtsi2sd %rax, %xmm6
    addsd %xmm3, %xmm2
    mulsd .l485_29(%rip), %xmm6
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
    movsd .l485_30(%rip), %xmm4
    movapd %xmm3, %xmm1
    mulsd %xmm4, %xmm1
    movsd .l485_10(%rip), %xmm5
    mulsd %xmm3, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm3, %xmm6
    subsd %xmm6, %xmm5
    movapd %xmm3, %xmm6
    subsd %xmm5, %xmm6
    movsd .l485_31(%rip), %xmm7
    movapd %xmm5, %xmm8
    mulsd %xmm7, %xmm8
    subsd %xmm1, %xmm8
    movsd .l485_32(%rip), %xmm9
    mulsd %xmm9, %xmm5
    subsd %xmm5, %xmm8
    mulsd %xmm6, %xmm7
    addsd %xmm8, %xmm7
    mulsd %xmm9, %xmm6
    subsd %xmm6, %xmm7
    mulsd .l485_33(%rip), %xmm3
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
    jne .l485_34
    movapd .l485_13(%rip), %xmm0
    xorpd %xmm0, %xmm3
    xorpd %xmm0, %xmm1
.l485_34:
    movsd %xmm3, (%rdi)
    movsd %xmm1, 8(%rdi)
.l485_14:
    andl $3, %eax
    retq
    .section .rodata
    .balign 16
.l485_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l485_1:
    .quad 0x3fe921fb54442d18
.l485_3:
    .quad 0x4130000000000000
.l485_5:
    .quad 0x3fe45f306dc9c883
.l485_6:
    .quad 0x3fe0000000000000
.l485_7:
    .quad 0xbff921fb54400000
.l485_8:
    .quad 0xbdd0b4611a600000
.l485_9:
    .quad 0x3ba3198a2e037073
.l485_10:
    .quad 0x41a0000002000000
.l485_11:
    .quad 0x3ba3198a30000000
.l485_12:
    .quad 0x39efc8f8d0000000
.l485_13:
    .quad 0x8000000000000000, 0x8000000000000000
.l485_26:
    .quad 0x3df0000000000000
.l485_27:
    .quad 0x3bf0000000000000
.l485_28:
    .quad 0x39f0000000000000
.l485_29:
    .quad 0x37f0000000000000
.l485_30:
    .quad 0x3ff921fb54442d18
.l485_31:
    .quad 0x3ff921fb58000000
.l485_32:
    .quad 0x3e4dde9740000000
.l485_33:
    .quad 0x3c91a62633145c07
    .balign 4

__lasm_sin:
    movapd %xmm0, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l486_0(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l486_1(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l486_2(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l486_3(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l486_4(%rip), %xmm3
    movapd %xmm2, %xmm4
    mulsd %xmm2, %xmm3
    addsd .l486_5(%rip), %xmm3
    mulsd %xmm0, %xmm4
    mulsd %xmm2, %xmm3
    addsd .l486_6(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l486_7(%rip), %xmm3
    mulsd %xmm4, %xmm3
    mulsd .l486_8(%rip), %xmm2
    addsd .l486_9(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd %xmm3, %xmm2
    addsd %xmm2, %xmm0
    retq
    .section .rodata
    .balign 8
.l486_0:
    .quad 0x3ce952c77030ad4a
.l486_1:
    .quad 0xbd6ae7f3e733b81f
.l486_2:
    .quad 0x3de6124613a86d09
.l486_3:
    .quad 0xbe5ae64567f544e4
.l486_4:
    .quad 0x3ec71de3a556c734
.l486_5:
    .quad 0xbf2a01a01a01a01a
.l486_6:
    .quad 0x3f81111111111111
.l486_7:
    .quad 0xbfc5555555555555
.l486_8:
    .quad 0xbfe0000000000000
.l486_9:
    .quad 0x3ff0000000000000
    .balign 4

__lasm_cos:
    movapd %xmm0, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l487_0(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l487_1(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l487_2(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l487_3(%rip), %xmm3
    mulsd %xmm0, %xmm1
    mulsd %xmm2, %xmm3
    addsd .l487_4(%rip), %xmm3
    movapd %xmm2, %xmm0
    mulsd %xmm2, %xmm3
    addsd .l487_5(%rip), %xmm3
    mulsd %xmm2, %xmm0
    mulsd %xmm2, %xmm3
    addsd .l487_6(%rip), %xmm3
    mulsd %xmm0, %xmm3
    mulsd .l487_7(%rip), %xmm2
    movsd .l487_8(%rip), %xmm0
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
.l487_0:
    .quad 0x3d2ae7f3e733b81f
.l487_1:
    .quad 0xbda93974a8c07c9d
.l487_2:
    .quad 0x3e21eed8eff8d898
.l487_3:
    .quad 0xbe927e4fb7789f5c
.l487_4:
    .quad 0x3efa01a01a01a01a
.l487_5:
    .quad 0xbf56c16c16c16c17
.l487_6:
    .quad 0x3fa5555555555555
.l487_7:
    .quad 0xbfe0000000000000
.l487_8:
    .quad 0x3ff0000000000000
    .balign 4

sin:
    movapd .l488_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l488_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l488_2
    movsd .l488_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    ja .l488_4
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
    jne .l488_5
    callq __lasm_sin
    jmp .l488_6
.l488_2:
    movapd %xmm0, %xmm1
    cmpunordsd %xmm0, %xmm1
    andpd %xmm1, %xmm0
    movsd .l488_7(%rip), %xmm2
    andnpd %xmm2, %xmm1
    orpd %xmm1, %xmm0
    retq
.l488_5:
    callq __lasm_cos
.l488_6:
    cmpl $2, %ebx
    jb .l488_8
    xorpd .l488_9(%rip), %xmm0
.l488_8:
    addq $24, %rsp
    popq %rbx
    popq %r14
.l488_4:
    retq
    .section .rodata
    .balign 16
.l488_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l488_1:
    .quad 0x7ff0000000000000
.l488_3:
    .quad 0x3e40000000000000
.l488_7:
    .quad 0x7ff8000000000000
.l488_9:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

cos:
    movapd %xmm0, %xmm1
    movapd .l489_0(%rip), %xmm0
    andpd %xmm1, %xmm0
    movsd .l489_1(%rip), %xmm2
    ucomisd %xmm0, %xmm2
    jbe .l489_2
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
    jne .l489_3
    callq __lasm_cos
    jmp .l489_4
.l489_2:
    movapd %xmm1, %xmm0
    cmpunordsd %xmm1, %xmm0
    andpd %xmm0, %xmm1
    movsd .l489_5(%rip), %xmm2
    andnpd %xmm2, %xmm0
    orpd %xmm1, %xmm0
    retq
.l489_3:
    callq __lasm_sin
.l489_4:
    testb $2, %bpl
    je .l489_6
    xorps .l489_7(%rip), %xmm0
.l489_6:
    addq $24, %rsp
    popq %rbx
    popq %rbp
    retq
    .section .rodata
    .balign 16
.l489_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l489_1:
    .quad 0x7ff0000000000000
.l489_5:
    .quad 0x7ff8000000000000
.l489_7:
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
    movapd .l490_0(%rip), %xmm2
    andpd %xmm0, %xmm2
    movsd .l490_1(%rip), %xmm1
    ucomisd %xmm2, %xmm1
    jbe .l490_2
    leaq 56(%rsp), %r15
    movapd %xmm0, 32(%rsp)
    movq %r15, %rdi
    movapd %xmm2, 16(%rsp)
    callq __lasm_quarters
    movl %eax, %ebp
    movsd .l490_3(%rip), %xmm0
    ucomisd 16(%rsp), %xmm0
    movsd (%r15), %xmm0
    movsd 8(%r15), %xmm1
    ja .l490_4
    movsd %xmm0, 16(%rsp)
    movsd 16(%rsp), %xmm0
    movsd %xmm1, 8(%rsp)
    movsd 8(%rsp), %xmm1
    callq __lasm_sin
    movsd 8(%rsp), %xmm1
    movaps %xmm0, 32(%rsp)
    movsd 16(%rsp), %xmm0
.l490_4:
    callq __lasm_cos
    testb $1, %bpl
    je .l490_5
    movapd %xmm0, %xmm1
    movapd 32(%rsp), %xmm2
    jmp .l490_6
.l490_2:
    movapd %xmm0, %xmm2
    cmpunordsd %xmm0, %xmm2
    andpd %xmm2, %xmm0
    movsd .l490_7(%rip), %xmm1
    andnpd %xmm1, %xmm2
    orpd %xmm0, %xmm2
    movlpd %xmm2, (%rbx)
    movlpd %xmm2, (%r14)
    jmp .l490_8
.l490_5:
    movapd 32(%rsp), %xmm1
    movapd %xmm0, %xmm2
.l490_6:
    movapd .l490_9(%rip), %xmm0
    cmpl $2, %ebp
    jb .l490_10
    xorpd %xmm0, %xmm1
.l490_10:
    movsd %xmm1, (%r14)
    incl %ebp
    testb $2, %bpl
    je .l490_11
    xorpd %xmm0, %xmm2
.l490_11:
    movsd %xmm2, (%rbx)
.l490_8:
    addq $72, %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
    .balign 16
.l490_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l490_1:
    .quad 0x7ff0000000000000
.l490_3:
    .quad 0x3e40000000000000
.l490_7:
    .quad 0x7ff8000000000000
.l490_9:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

tan:
    movapd .l491_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l491_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l491_2
    movsd .l491_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    ja .l491_4
    pushq %rbx
    subq $16, %rsp
    movq %rsp, %rbx
    movq %rbx, %rdi
    callq __lasm_quarters
    movsd (%rbx), %xmm0
    movapd %xmm0, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l491_5(%rip), %xmm1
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
    movsd .l491_6(%rip), %xmm4
    mulsd %xmm2, %xmm4
    addsd .l491_7(%rip), %xmm4
    movapd %xmm0, %xmm6
    mulsd %xmm2, %xmm4
    addsd .l491_8(%rip), %xmm4
    mulsd %xmm2, %xmm6
    mulsd %xmm2, %xmm4
    addsd .l491_9(%rip), %xmm4
    mulsd %xmm2, %xmm4
    addsd .l491_10(%rip), %xmm4
    mulsd %xmm2, %xmm4
    addsd .l491_11(%rip), %xmm4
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
    addsd .l491_12(%rip), %xmm4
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
    movsd .l491_13(%rip), %xmm8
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
    movsd .l491_14(%rip), %xmm8
    mulsd %xmm8, %xmm5
    movapd %xmm4, %xmm6
    addsd %xmm13, %xmm6
    movapd %xmm6, %xmm7
    subsd %xmm13, %xmm7
    movapd %xmm6, %xmm9
    subsd %xmm7, %xmm9
    subsd %xmm9, %xmm13
    movsd .l491_15(%rip), %xmm9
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
    movsd .l491_16(%rip), %xmm10
    mulsd %xmm2, %xmm10
    addsd .l491_17(%rip), %xmm10
    subsd %xmm12, %xmm11
    mulsd %xmm2, %xmm10
    addsd .l491_18(%rip), %xmm10
    addsd %xmm13, %xmm11
    mulsd %xmm2, %xmm10
    addsd %xmm6, %xmm11
    movapd %xmm4, %xmm6
    addsd %xmm11, %xmm6
    subsd %xmm6, %xmm4
    addsd .l491_19(%rip), %xmm10
    addsd %xmm11, %xmm4
    mulsd %xmm2, %xmm10
    addsd .l491_20(%rip), %xmm10
    mulsd %xmm2, %xmm10
    addsd .l491_21(%rip), %xmm10
    mulsd %xmm2, %xmm10
    mulsd %xmm2, %xmm2
    addsd .l491_22(%rip), %xmm10
    mulsd %xmm2, %xmm10
    movsd .l491_23(%rip), %xmm2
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
    jne .l491_24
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
    jmp .l491_25
.l491_2:
    movapd %xmm0, %xmm1
    cmpunordsd %xmm0, %xmm1
    andpd %xmm1, %xmm0
    movsd .l491_26(%rip), %xmm2
    andnpd %xmm2, %xmm1
    orpd %xmm1, %xmm0
    retq
.l491_24:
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
    xorpd .l491_27(%rip), %xmm0
.l491_25:
    addq $16, %rsp
    popq %rbx
.l491_4:
    retq
    .section .rodata
    .balign 16
.l491_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l491_1:
    .quad 0x7ff0000000000000
.l491_3:
    .quad 0x3e40000000000000
.l491_5:
    .quad 0x41a0000002000000
.l491_6:
    .quad 0x3ce952c77030ad4a
.l491_7:
    .quad 0xbd6ae7f3e733b81f
.l491_8:
    .quad 0x3de6124613a86d09
.l491_9:
    .quad 0xbe5ae64567f544e4
.l491_10:
    .quad 0x3ec71de3a556c734
.l491_11:
    .quad 0xbf2a01a01a01a01a
.l491_12:
    .quad 0x3f81111111111111
.l491_13:
    .quad 0xc018000000000000
.l491_14:
    .quad 0xbfe0000000000000
.l491_15:
    .quad 0x3ff0000000000000
.l491_16:
    .quad 0x3d2ae7f3e733b81f
.l491_17:
    .quad 0xbda93974a8c07c9d
.l491_18:
    .quad 0x3e21eed8eff8d898
.l491_19:
    .quad 0xbe927e4fb7789f5c
.l491_20:
    .quad 0x3efa01a01a01a01a
.l491_21:
    .quad 0xbf56c16c16c16c17
.l491_22:
    .quad 0x3fa5555555555555
.l491_23:
    .quad 0xbff0000000000000
.l491_26:
    .quad 0x7ff8000000000000
.l491_27:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

__lasm_atan:
    ucomisd .l492_0(%rip), %xmm0
    jbe .l492_1
    movsd .l492_0(%rip), %xmm4
    movapd %xmm4, %xmm3
    divsd %xmm0, %xmm3
    movapd %xmm3, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l492_2(%rip), %xmm5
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
    jmp .l492_3
.l492_1:
    movapd %xmm0, %xmm2
.l492_3:
    movsd .l492_4(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l492_5(%rip), %xmm3
    cvttsd2si %xmm3, %eax
    testl %eax, %eax
    je .l492_6
    xorps %xmm6, %xmm6
    cvtsi2sd %eax, %xmm6
    mulsd .l492_7(%rip), %xmm6
    movapd .l492_8(%rip), %xmm4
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
    movsd .l492_0(%rip), %xmm1
    movapd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    movsd .l492_9(%rip), %xmm8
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
    movsd .l492_2(%rip), %xmm7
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
.l492_6:
    cltq
    shlq $4, %rax
    ucomisd .l492_0(%rip), %xmm0
    movapd %xmm2, %xmm0
    mulsd %xmm2, %xmm0
    movsd .l492_10(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l492_11(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l492_12(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l492_13(%rip), %xmm3
    movapd %xmm2, %xmm4
    mulsd %xmm0, %xmm3
    addsd .l492_14(%rip), %xmm3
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
    jbe .l492_15
    movapd .l492_8(%rip), %xmm2
    xorpd %xmm0, %xmm2
    movsd .l492_16(%rip), %xmm3
    movsd .l492_17(%rip), %xmm4
    subsd %xmm1, %xmm4
    movapd %xmm3, %xmm1
    subsd %xmm0, %xmm1
    movsd .l492_18(%rip), %xmm0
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
.l492_15:
    retq
    .section .rodata
    .balign 8
.l492_0:
    .quad 0x3ff0000000000000
.l492_2:
    .quad 0x41a0000002000000
.l492_4:
    .quad 0x4030000000000000
.l492_5:
    .quad 0x3fe0000000000000
.l492_7:
    .quad 0x3fb0000000000000
    .balign 16
.l492_8:
    .quad 0x8000000000000000, 0x8000000000000000
.l492_9:
    .quad 0xbff0000000000000
.l492_10:
    .quad 0xbfb745d1745d1746
.l492_11:
    .quad 0x3fbc71c71c71c71c
.l492_12:
    .quad 0xbfc2492492492492
.l492_13:
    .quad 0x3fc999999999999a
.l492_14:
    .quad 0xbfd5555555555555
.l492_16:
    .quad 0x3ff921fb54442d18
.l492_17:
    .quad 0x3c91a62633145c07
.l492_18:
    .quad 0xbff921fb54442d18
    .balign 4

atan:
    movapd %xmm0, %xmm2
    ucomisd %xmm0, %xmm0
    jp .l493_0
    movapd .l493_1(%rip), %xmm0
    andpd %xmm2, %xmm0
    movsd .l493_2(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    ja .l493_0
    ucomisd .l493_3(%rip), %xmm0
    jbe .l493_4
    andpd .l493_5(%rip), %xmm2
    orpd .l493_6(%rip), %xmm2
.l493_0:
    movapd %xmm2, %xmm0
    retq
.l493_4:
    subq $24, %rsp
    xorpd %xmm1, %xmm1
    movapd %xmm2, (%rsp)
    callq __lasm_atan
    andpd .l493_1(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l493_5(%rip), %xmm1
    orpd %xmm1, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l493_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l493_2:
    .quad 0x3e40000000000000
.l493_3:
    .quad 0x43b0000000000000
.l493_5:
    .quad 0x8000000000000000, 0x8000000000000000
.l493_6:
    .quad 0x3ff921fb54442d18, 0x3ff921fb54442d18
    .balign 4

atan2:
    pushq %rbx
    subq $16, %rsp
    movapd %xmm0, %xmm6
    ucomisd %xmm0, %xmm1
    jp .l494_0
    movq %xmm1, %rbx
    xorpd %xmm0, %xmm0
    ucomisd %xmm0, %xmm6
    jne .l494_1
    jp .l494_1
    testq %rbx, %rbx
    jns .l494_2
.l494_3:
    andpd .l494_4(%rip), %xmm6
    orpd .l494_5(%rip), %xmm6
    jmp .l494_2
.l494_1:
    ucomisd %xmm0, %xmm1
    jne .l494_6
    jp .l494_6
    andpd .l494_4(%rip), %xmm6
    orpd .l494_7(%rip), %xmm6
    jmp .l494_2
.l494_6:
    movapd .l494_8(%rip), %xmm0
    movapd %xmm6, %xmm2
    andpd %xmm0, %xmm2
    andpd %xmm1, %xmm0
    ucomisd .l494_9(%rip), %xmm2
    jae .l494_10
    ucomisd .l494_9(%rip), %xmm0
    jae .l494_10
    ucomisd .l494_11(%rip), %xmm2
    ja .l494_12
    ucomisd .l494_11(%rip), %xmm0
    ja .l494_12
    movsd .l494_13(%rip), %xmm3
    ucomisd %xmm2, %xmm3
    ja .l494_14
    ucomisd %xmm0, %xmm3
    jbe .l494_15
.l494_14:
    movsd .l494_11(%rip), %xmm3
    jmp .l494_16
.l494_10:
    movsd .l494_9(%rip), %xmm3
    xorl %eax, %eax
    ucomisd %xmm3, %xmm0
    setb %al
    movapd %xmm3, %xmm0
    cmpnlesd %xmm2, %xmm0
    movsd .l494_17(,%rax,8), %xmm1
    andnpd %xmm1, %xmm0
    movapd %xmm0, %xmm1
    jb .l494_18
    movsd .l494_19(%rip), %xmm1
.l494_18:
    ucomisd %xmm3, %xmm2
    jae .l494_20
    movsd .l494_21(%rip), %xmm1
.l494_20:
    testq %rbx, %rbx
    js .l494_22
    movapd %xmm0, %xmm1
.l494_22:
    andpd .l494_8(%rip), %xmm1
    andpd .l494_4(%rip), %xmm6
    orpd %xmm1, %xmm6
    jmp .l494_2
.l494_12:
    movsd .l494_23(%rip), %xmm3
.l494_16:
    mulsd %xmm3, %xmm2
    mulsd %xmm3, %xmm0
.l494_15:
    movsd .l494_24(%rip), %xmm3
    mulsd %xmm0, %xmm3
    ucomisd %xmm2, %xmm3
    jbe .l494_25
    testq %rbx, %rbx
    js .l494_3
    divsd %xmm1, %xmm6
.l494_2:
    movapd %xmm6, %xmm0
.l494_26:
    addq $16, %rsp
    popq %rbx
    retq
.l494_25:
    movsd .l494_27(%rip), %xmm1
    mulsd %xmm0, %xmm1
    ucomisd %xmm1, %xmm2
    jbe .l494_28
    movsd .l494_29(%rip), %xmm1
    movsd .l494_30(%rip), %xmm0
    jmp .l494_31
.l494_28:
    movapd %xmm2, %xmm1
    divsd %xmm0, %xmm1
    movapd %xmm0, %xmm3
    mulsd %xmm1, %xmm3
    movsd .l494_32(%rip), %xmm4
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
.l494_31:
    testq %rbx, %rbx
    jns .l494_33
    movapd .l494_4(%rip), %xmm2
    xorpd %xmm0, %xmm2
    movsd .l494_21(%rip), %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movsd .l494_34(%rip), %xmm5
    addsd %xmm4, %xmm5
    subsd %xmm5, %xmm2
    subsd %xmm4, %xmm5
    addsd %xmm3, %xmm5
    addsd %xmm2, %xmm5
    movsd .l494_35(%rip), %xmm0
    subsd %xmm1, %xmm0
    addsd %xmm5, %xmm0
    addsd %xmm4, %xmm0
.l494_33:
    andpd .l494_4(%rip), %xmm6
    andpd .l494_8(%rip), %xmm0
    orpd %xmm6, %xmm0
    jmp .l494_26
.l494_0:
    addsd %xmm1, %xmm6
    jmp .l494_2
    .section .rodata
.l494_4:
    .quad 0x8000000000000000, 0x8000000000000000
.l494_5:
    .quad 0x400921fb54442d18, 0x400921fb54442d18
.l494_7:
    .quad 0x3ff921fb54442d18, 0x3ff921fb54442d18
    .balign 16
.l494_8:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l494_9:
    .quad 0x7ff0000000000000
.l494_11:
    .quad 0x5f30000000000000
.l494_13:
    .quad 0x26f0000000000000
.l494_17:
    .quad 0x3fe921fb54442d18, 0x3ff921fb54442d18
.l494_19:
    .quad 0x4002d97c7f3321d2
.l494_21:
    .quad 0x400921fb54442d18
.l494_23:
    .quad 0x1a70000000000000
.l494_24:
    .quad 0x3c30000000000000
.l494_27:
    .quad 0x43b0000000000000
.l494_29:
    .quad 0x3c91a62633145c07
.l494_30:
    .quad 0x3ff921fb54442d18
.l494_32:
    .quad 0x41a0000002000000
.l494_34:
    .quad 0xc00921fb54442d18
.l494_35:
    .quad 0x3ca1a62633145c07
    .balign 4

asin:
    movapd %xmm0, %xmm8
    movapd .l495_0(%rip), %xmm2
    andpd %xmm0, %xmm2
    movsd .l495_1(%rip), %xmm1
    ucomisd %xmm2, %xmm1
    jae .l495_2
    movapd %xmm8, %xmm0
    cmpunordsd %xmm8, %xmm0
    andpd %xmm0, %xmm8
    movsd .l495_3(%rip), %xmm1
    andnpd %xmm1, %xmm0
    orpd %xmm0, %xmm8
    jmp .l495_4
.l495_2:
    movsd .l495_5(%rip), %xmm0
    ucomisd %xmm2, %xmm0
    jbe .l495_6
.l495_4:
    movapd %xmm8, %xmm0
    retq
.l495_6:
    movapd %xmm8, %xmm3
    mulsd %xmm8, %xmm3
    movsd .l495_7(%rip), %xmm0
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
    xorpd .l495_8(%rip), %xmm3
    movsd .l495_9(%rip), %xmm5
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
    jne .l495_10
    jnp .l495_11
.l495_10:
    xorps %xmm1, %xmm1
    sqrtsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l495_7(%rip), %xmm5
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
.l495_11:
    subq $24, %rsp
    movsd .l495_12(%rip), %xmm1
    mulsd %xmm3, %xmm1
    ucomisd %xmm1, %xmm2
    jbe .l495_13
    movsd .l495_14(%rip), %xmm0
    jmp .l495_15
.l495_13:
    movapd %xmm2, %xmm1
    divsd %xmm3, %xmm1
    movapd %xmm3, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l495_7(%rip), %xmm5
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
.l495_15:
    andpd .l495_8(%rip), %xmm8
    andpd .l495_0(%rip), %xmm0
    orpd %xmm8, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l495_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l495_1:
    .quad 0x3ff0000000000000
.l495_3:
    .quad 0x7ff8000000000000
.l495_5:
    .quad 0x3e40000000000000
.l495_7:
    .quad 0x41a0000002000000
.l495_8:
    .quad 0x8000000000000000, 0x8000000000000000
.l495_9:
    .quad 0xbff0000000000000
.l495_12:
    .quad 0x43b0000000000000
.l495_14:
    .quad 0x3ff921fb54442d18
    .balign 4

acos:
    subq $24, %rsp
    movapd %xmm0, %xmm10
    movapd .l496_0(%rip), %xmm0
    andpd %xmm10, %xmm0
    movsd .l496_1(%rip), %xmm5
    ucomisd %xmm0, %xmm5
    jae .l496_2
    movapd %xmm10, %xmm0
    cmpunordsd %xmm10, %xmm0
    andpd %xmm0, %xmm10
    movsd .l496_3(%rip), %xmm1
    andnpd %xmm1, %xmm0
    orpd %xmm10, %xmm0
    jmp .l496_4
.l496_2:
    movsd .l496_5(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l496_6
    movsd .l496_7(%rip), %xmm0
    jmp .l496_4
.l496_6:
    ucomisd .l496_8(%rip), %xmm0
    jbe .l496_9
    movapd .l496_10(%rip), %xmm4
    xorpd %xmm0, %xmm4
    movapd %xmm5, %xmm2
    subsd %xmm0, %xmm2
    movsd .l496_11(%rip), %xmm1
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
    movsd .l496_12(%rip), %xmm5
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
    jmp .l496_13
.l496_9:
    movapd %xmm10, %xmm1
    mulsd %xmm10, %xmm1
    movsd .l496_12(%rip), %xmm2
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
    xorpd .l496_10(%rip), %xmm1
    movsd .l496_11(%rip), %xmm4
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
.l496_13:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm3
    jne .l496_14
    jnp .l496_15
.l496_14:
    xorps %xmm1, %xmm1
    sqrtsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l496_12(%rip), %xmm5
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
.l496_15:
    movsd .l496_16(%rip), %xmm1
    mulsd %xmm0, %xmm1
    ucomisd %xmm1, %xmm3
    jbe .l496_17
    movsd .l496_18(%rip), %xmm1
    movsd .l496_7(%rip), %xmm0
    jmp .l496_19
.l496_17:
    movapd %xmm3, %xmm1
    divsd %xmm0, %xmm1
    movapd %xmm0, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l496_12(%rip), %xmm5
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
    movsd .l496_20(%rip), %xmm3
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
.l496_19:
    xorpd %xmm2, %xmm2
    ucomisd %xmm10, %xmm2
    jbe .l496_4
    movapd .l496_10(%rip), %xmm2
    xorpd %xmm0, %xmm2
    movsd .l496_21(%rip), %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movsd .l496_22(%rip), %xmm5
    addsd %xmm4, %xmm5
    subsd %xmm5, %xmm2
    subsd %xmm4, %xmm5
    addsd %xmm3, %xmm5
    addsd %xmm2, %xmm5
    movsd .l496_23(%rip), %xmm0
    subsd %xmm1, %xmm0
    addsd %xmm5, %xmm0
    addsd %xmm4, %xmm0
.l496_4:
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l496_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l496_1:
    .quad 0x3ff0000000000000
.l496_3:
    .quad 0x7ff8000000000000
.l496_5:
    .quad 0x3c30000000000000
.l496_7:
    .quad 0x3ff921fb54442d18
.l496_8:
    .quad 0x3fe0000000000000
.l496_10:
    .quad 0x8000000000000000, 0x8000000000000000
.l496_11:
    .quad 0xbff0000000000000
.l496_12:
    .quad 0x41a0000002000000
.l496_16:
    .quad 0x43b0000000000000
.l496_18:
    .quad 0x3c91a62633145c07
.l496_20:
    .quad 0x8000000000000000
.l496_21:
    .quad 0x400921fb54442d18
.l496_22:
    .quad 0xc00921fb54442d18
.l496_23:
    .quad 0x3ca1a62633145c07
    .balign 4

hypot:
    movapd %xmm0, %xmm2
    movapd .l497_0(%rip), %xmm4
    movapd %xmm0, %xmm3
    andpd %xmm4, %xmm3
    movsd .l497_1(%rip), %xmm0
    ucomisd %xmm0, %xmm3
    jae .l497_2
    andpd %xmm1, %xmm4
    ucomisd .l497_1(%rip), %xmm4
    jae .l497_2
    ucomisd %xmm1, %xmm2
    jp .l497_3
    movapd %xmm3, %xmm1
    minsd %xmm4, %xmm1
    movapd %xmm4, %xmm2
    maxsd %xmm3, %xmm2
    movsd .l497_4(%rip), %xmm0
    mulsd %xmm2, %xmm0
    ucomisd %xmm1, %xmm0
    jae .l497_3
    ucomisd .l497_5(%rip), %xmm2
    jbe .l497_6
    movsd .l497_7(%rip), %xmm0
    mulsd %xmm0, %xmm2
    mulsd %xmm0, %xmm1
    movsd .l497_8(%rip), %xmm0
    jmp .l497_9
.l497_3:
    addsd %xmm4, %xmm3
    movapd %xmm3, %xmm0
    retq
.l497_6:
    movsd .l497_10(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l497_11
    movsd .l497_8(%rip), %xmm0
    mulsd %xmm0, %xmm2
    mulsd %xmm0, %xmm1
    movsd .l497_7(%rip), %xmm0
    jmp .l497_9
.l497_11:
    movsd .l497_12(%rip), %xmm0
.l497_9:
    movapd %xmm2, %xmm3
    mulsd %xmm2, %xmm3
    movsd .l497_13(%rip), %xmm4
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
    jne .l497_14
    jnp .l497_15
.l497_14:
    subsd %xmm1, %xmm4
    addsd %xmm4, %xmm2
    xorps %xmm3, %xmm3
    sqrtsd %xmm1, %xmm3
    movapd %xmm3, %xmm4
    mulsd %xmm3, %xmm4
    movsd .l497_13(%rip), %xmm5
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
.l497_15:
    mulsd %xmm1, %xmm0
.l497_2:
    retq
    .section .rodata
    .balign 16
.l497_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l497_1:
    .quad 0x7ff0000000000000
.l497_4:
    .quad 0x3c30000000000000
.l497_5:
    .quad 0x5f30000000000000
.l497_7:
    .quad 0x1a70000000000000
.l497_8:
    .quad 0x6570000000000000
.l497_10:
    .quad 0x26f0000000000000
.l497_12:
    .quad 0x3ff0000000000000
.l497_13:
    .quad 0x41a0000002000000
    .balign 4

hypotf:
    cvtss2sd %xmm0, %xmm2
    movaps .l498_0(%rip), %xmm3
    andps %xmm2, %xmm3
    movss .l498_1(%rip), %xmm0
    ucomisd .l498_2(%rip), %xmm3
    jb .l498_3
.l498_4:
    retq
.l498_3:
    cvtss2sd %xmm1, %xmm1
    movaps .l498_0(%rip), %xmm3
    andps %xmm1, %xmm3
    ucomisd .l498_2(%rip), %xmm3
    jae .l498_4
    mulsd %xmm2, %xmm2
    mulsd %xmm1, %xmm1
    addsd %xmm2, %xmm1
    xorps %xmm0, %xmm0
    sqrtsd %xmm1, %xmm0
    cvtsd2ss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 16
.l498_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 4
.l498_1:
    .long 0x7f800000
    .balign 8
.l498_2:
    .quad 0x7ff0000000000000
    .balign 4

fmod:
    movapd %xmm0, %xmm4
    ucomisd %xmm1, %xmm0
    jp .l499_0
    movapd .l499_1(%rip), %xmm2
    andpd %xmm4, %xmm2
    ucomisd .l499_2(%rip), %xmm2
    movsd .l499_3(%rip), %xmm0
    jae .l499_4
    xorpd %xmm3, %xmm3
    ucomisd %xmm3, %xmm1
    jne .l499_5
    jnp .l499_4
.l499_5:
    andpd .l499_1(%rip), %xmm1
    movsd .l499_2(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l499_6
    movq %xmm2, %rax
    movq %xmm1, %rdx
    cmpq %rax, %rdx
    ja .l499_6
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
.l499_7:
    cmpq %rsi, %r9
    jae .l499_8
    decl %ecx
    leaq -1(,%rax,2), %r9
    addq %rax, %rax
    jmp .l499_7
.l499_8:
    andq %rsi, %rdx
    testl %r8d, %r8d
    je .l499_9
    addq %rdx, %rsi
    incq %rsi
    jmp .l499_10
.l499_9:
    leaq (%rdx,%rdx), %rsi
    decl %edi
    shrq $51, %rdx
    movq %rsi, %rdx
    je .l499_9
.l499_10:
    cmpl %ecx, %edi
    jle .l499_11
.l499_6:
    movapd %xmm4, %xmm0
    retq
.l499_11:
    subq $24, %rsp
    xorl %edx, %edx
    cmpq %rsi, %rax
    cmovaeq %rsi, %rdx
    subq %rdx, %rax
    movl %edi, %edx
    subl %ecx, %edx
    movaps %xmm4, (%rsp)
    je .l499_12
.l499_13:
    addq %rax, %rax
    cmpq %rsi, %rax
    jb .l499_14
    movq %rsi, %rcx
    jmp .l499_15
.l499_14:
    xorl %ecx, %ecx
.l499_15:
    subq %rcx, %rax
    incl %edx
    jne .l499_13
.l499_12:
    movq %rax, %xmm0
    punpckldq .l499_16(%rip), %xmm0
    subpd .l499_17(%rip), %xmm0
    haddpd %xmm0, %xmm0
    addl $-1075, %edi
    callq scalbn
    movapd (%rsp), %xmm1
    andpd .l499_18(%rip), %xmm1
    orpd .l499_19(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movapd %xmm1, %xmm0
    addq $24, %rsp
.l499_4:
    retq
.l499_0:
    addsd %xmm1, %xmm4
    jmp .l499_6
    .section .rodata
    .balign 16
.l499_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l499_2:
    .quad 0x7ff0000000000000
.l499_3:
    .quad 0x7ff8000000000000
.l499_16:
    .long 1127219200, 1160773632, 0, 0
.l499_17:
    .quad 0x4330000000000000, 0x4530000000000000
.l499_18:
    .quad 0x8000000000000000, 0x8000000000000000
.l499_19:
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
    jp .l500_0
    movapd .l500_1(%rip), %xmm2
    movapd %xmm5, %xmm4
    andpd %xmm2, %xmm4
    xorl %r15d, %r15d
    ucomisd .l500_2(%rip), %xmm4
    movsd .l500_3(%rip), %xmm0
    jae .l500_4
    xorpd %xmm3, %xmm3
    ucomisd %xmm3, %xmm1
    jne .l500_5
    jnp .l500_4
.l500_5:
    andpd %xmm1, %xmm2
    movsd .l500_2(%rip), %xmm0
    ucomisd %xmm2, %xmm0
    jbe .l500_6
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
.l500_7:
    cmpq %rcx, %r9
    jae .l500_8
    decl %edx
    leaq -1(,%rax,2), %r9
    addq %rax, %rax
    jmp .l500_7
.l500_8:
    andq %rcx, %rsi
    testl %r8d, %r8d
    je .l500_9
    addq %rsi, %rcx
    incq %rcx
    jmp .l500_10
.l500_9:
    leaq (%rsi,%rsi), %rcx
    decl %edi
    shrq $51, %rsi
    movq %rcx, %rsi
    je .l500_9
.l500_10:
    cmpl %edx, %edi
    jle .l500_11
    movapd %xmm4, %xmm0
    addsd %xmm4, %xmm0
    ucomisd %xmm2, %xmm0
    jbe .l500_6
    incl %edx
    cmpl %edi, %edx
    jl .l500_6
    andpd .l500_12(%rip), %xmm5
    orpd .l500_13(%rip), %xmm5
    subsd %xmm2, %xmm4
    mulsd %xmm5, %xmm4
    movl $1, %r15d
    movapd %xmm4, %xmm0
    jmp .l500_4
.l500_11:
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
    je .l500_14
.l500_15:
    addq %rax, %rax
    xorl %esi, %esi
    cmpq %rcx, %rax
    setae %sil
    leal (%rsi,%r15,2), %r15d
    movl $0, %edx
    cmovaeq %rcx, %rdx
    subq %rdx, %rax
    incl %r8d
    jne .l500_15
.l500_14:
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
    punpckldq .l500_16(%rip), %xmm0
    subpd .l500_17(%rip), %xmm0
    haddpd %xmm0, %xmm0
    addl $-1075, %edi
    callq scalbn
    movzbl %bpl, %eax
    movapd .l500_12(%rip), %xmm1
    movapd 16(%rsp), %xmm2
    andpd %xmm1, %xmm2
    orpd .l500_13(%rip), %xmm2
    testb %bpl, %bpl
    je .l500_18
    xorpd %xmm1, %xmm0
.l500_18:
    movaps (%rsp), %xmm1
    addl %eax, %r15d
    mulsd %xmm0, %xmm2
    andl $7, %r15d
    movapd %xmm2, %xmm0
    jmp .l500_4
.l500_0:
    addsd %xmm1, %xmm5
    xorl %r15d, %r15d
.l500_6:
    movapd %xmm5, %xmm0
.l500_4:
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
.l500_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l500_2:
    .quad 0x7ff0000000000000
.l500_3:
    .quad 0x7ff8000000000000
.l500_12:
    .quad 0x8000000000000000, 0x8000000000000000
.l500_13:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l500_16:
    .long 1127219200, 1160773632, 0, 0
.l500_17:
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
    jne .l503_0
    jp .l503_0
.l503_1:
    retq
.l503_0:
    movapd .l503_2(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l503_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l503_1
    movsd .l503_4(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l503_5
    mulsd .l503_6(%rip), %xmm0
.l503_5:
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
.l503_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l503_3:
    .quad 0x7ff0000000000000
.l503_4:
    .quad 0x0010000000000000
.l503_6:
    .quad 0x4350000000000000
    .balign 4

frexpf:
    movl $0, (%rdi)
    xorps %xmm1, %xmm1
    ucomiss %xmm1, %xmm0
    jne .l504_0
    jp .l504_0
.l504_1:
    retq
.l504_0:
    cvtss2sd %xmm0, %xmm2
    movaps .l504_2(%rip), %xmm1
    andps %xmm2, %xmm1
    movsd .l504_3(%rip), %xmm3
    ucomisd %xmm1, %xmm3
    jbe .l504_1
    movsd .l504_4(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l504_5
    mulsd .l504_6(%rip), %xmm2
.l504_5:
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
.l504_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l504_3:
    .quad 0x7ff0000000000000
.l504_4:
    .quad 0x0010000000000000
.l504_6:
    .quad 0x4350000000000000
    .balign 4

ilogb:
    movl $-2147483648, %eax
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jne .l505_0
    jp .l505_0
    retq
.l505_0:
    movapd .l505_1(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l505_2(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l505_3
    movsd .l505_4(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l505_5
    mulsd .l505_6(%rip), %xmm0
.l505_5:
    movq %xmm0, %rax
    shrq $52, %rax
    andl $2047, %eax
    leal -1077(%rax), %ecx
    addl $-1023, %eax
    ucomisd %xmm1, %xmm2
    cmoval %ecx, %eax
    retq
.l505_3:
    xorl %eax, %eax
    ucomisd %xmm0, %xmm0
    setp %al
    addl $2147483647, %eax
    retq
    .section .rodata
    .balign 16
.l505_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l505_2:
    .quad 0x7ff0000000000000
.l505_4:
    .quad 0x0010000000000000
.l505_6:
    .quad 0x4350000000000000
    .balign 4

ilogbf:
    movl $-2147483648, %eax
    xorps %xmm1, %xmm1
    ucomiss %xmm1, %xmm0
    jne .l506_0
    jp .l506_0
    retq
.l506_0:
    cvtss2sd %xmm0, %xmm2
    movaps .l506_1(%rip), %xmm1
    andps %xmm2, %xmm1
    movsd .l506_2(%rip), %xmm3
    ucomisd %xmm1, %xmm3
    jbe .l506_3
    movsd .l506_4(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l506_5
    mulsd .l506_6(%rip), %xmm2
.l506_5:
    movq %xmm2, %rax
    shrq $52, %rax
    andl $2047, %eax
    leal -1077(%rax), %ecx
    addl $-1023, %eax
    ucomisd %xmm1, %xmm0
    cmoval %ecx, %eax
    retq
.l506_3:
    xorl %eax, %eax
    ucomiss %xmm0, %xmm0
    setp %al
    addl $2147483647, %eax
    retq
    .section .rodata
    .balign 16
.l506_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l506_2:
    .quad 0x7ff0000000000000
.l506_4:
    .quad 0x0010000000000000
.l506_6:
    .quad 0x4350000000000000
    .balign 4

logb:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jne .l507_0
    jp .l507_0
    movsd .l507_1(%rip), %xmm0
    retq
.l507_0:
    movapd .l507_2(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l507_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l507_4
    movsd .l507_5(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l507_6
    mulsd .l507_7(%rip), %xmm0
.l507_6:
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
.l507_4:
    mulsd %xmm0, %xmm0
    retq
    .section .rodata
    .balign 8
.l507_1:
    .quad 0xfff0000000000000
    .balign 16
.l507_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l507_3:
    .quad 0x7ff0000000000000
.l507_5:
    .quad 0x0010000000000000
.l507_7:
    .quad 0x4350000000000000
    .balign 4

logbf:
    xorps %xmm1, %xmm1
    ucomiss %xmm1, %xmm0
    jne .l508_0
    jp .l508_0
    movsd .l508_1(%rip), %xmm0
    jmp .l508_2
.l508_0:
    cvtss2sd %xmm0, %xmm0
    movaps .l508_3(%rip), %xmm1
    andps %xmm0, %xmm1
    movsd .l508_4(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l508_5
    movsd .l508_6(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l508_7
    mulsd .l508_8(%rip), %xmm0
.l508_7:
    movq %xmm0, %rax
    shrq $52, %rax
    andl $2047, %eax
    leal -1077(%rax), %ecx
    addl $-1023, %eax
    ucomisd %xmm1, %xmm2
    cmoval %ecx, %eax
    xorps %xmm0, %xmm0
    cvtsi2sd %eax, %xmm0
    jmp .l508_2
.l508_5:
    mulsd %xmm0, %xmm0
.l508_2:
    cvtsd2ss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 8
.l508_1:
    .quad 0xfff0000000000000
    .balign 16
.l508_3:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l508_4:
    .quad 0x7ff0000000000000
.l508_6:
    .quad 0x0010000000000000
.l508_8:
    .quad 0x4350000000000000
    .balign 4

modf:
    movapd .l509_0(%rip), %xmm2
    andpd %xmm0, %xmm2
    roundsd $11, %xmm0, %xmm3
    movapd %xmm2, %xmm1
    cmpltsd .l509_1(%rip), %xmm1
    andpd %xmm1, %xmm3
    andnpd %xmm0, %xmm1
    orpd %xmm3, %xmm1
    movlpd %xmm1, (%rdi)
    ucomisd %xmm0, %xmm0
    jp .l509_2
    ucomisd .l509_3(%rip), %xmm2
    jb .l509_4
    andpd .l509_5(%rip), %xmm0
    retq
.l509_4:
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    andpd .l509_0(%rip), %xmm2
    andpd .l509_5(%rip), %xmm0
    orpd %xmm2, %xmm0
.l509_2:
    retq
    .section .rodata
    .balign 16
.l509_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l509_1:
    .quad 0x4330000000000000
.l509_3:
    .quad 0x7ff0000000000000
.l509_5:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

modff:
    cvtss2sd %xmm0, %xmm1
    movaps .l510_0(%rip), %xmm3
    andps %xmm1, %xmm3
    roundsd $11, %xmm1, %xmm4
    movaps %xmm3, %xmm2
    cmpltsd .l510_1(%rip), %xmm2
    andpd %xmm2, %xmm4
    andnpd %xmm1, %xmm2
    orpd %xmm4, %xmm2
    ucomiss %xmm0, %xmm0
    jp .l510_2
    ucomisd .l510_3(%rip), %xmm3
    jb .l510_4
    andpd .l510_5(%rip), %xmm1
    jmp .l510_2
.l510_4:
    movapd %xmm1, %xmm0
    subsd %xmm2, %xmm0
    andpd .l510_0(%rip), %xmm0
    andpd .l510_5(%rip), %xmm1
    orpd %xmm0, %xmm1
.l510_2:
    xorps %xmm0, %xmm0
    cvtsd2ss %xmm1, %xmm0
    xorps %xmm1, %xmm1
    cvtsd2ss %xmm2, %xmm1
    movss %xmm1, (%rdi)
    retq
    .section .rodata
    .balign 16
.l510_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l510_1:
    .quad 0x4330000000000000
.l510_3:
    .quad 0x7ff0000000000000
.l510_5:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

copysign:
    andps .l511_0(%rip), %xmm1
    andps .l511_1(%rip), %xmm0
    orps %xmm1, %xmm0
    retq
    .section .rodata
    .balign 16
.l511_0:
    .quad 0x8000000000000000, 0x8000000000000000
.l511_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 4

copysignf:
    andps .l512_0(%rip), %xmm1
    andps .l512_1(%rip), %xmm0
    orps %xmm1, %xmm0
    retq
    .section .rodata
    .balign 16
.l512_0:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
.l512_1:
    .long 0x7fffffff, 0x7fffffff, 0x7fffffff, 0x7fffffff
    .balign 4

fdim:
    ucomisd %xmm1, %xmm0
    jp .l513_0
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    cmpltsd %xmm0, %xmm1
    andpd %xmm2, %xmm1
    movapd %xmm1, %xmm0
    retq
.l513_0:
    addsd %xmm1, %xmm0
    retq

fdimf:
    ucomiss %xmm1, %xmm0
    jp .l514_0
    movaps %xmm0, %xmm2
    subss %xmm1, %xmm2
    cmpltss %xmm0, %xmm1
    andps %xmm2, %xmm1
    movaps %xmm1, %xmm0
    retq
.l514_0:
    addss %xmm1, %xmm0
    retq

nextafter:
    ucomisd %xmm1, %xmm0
    jp .l515_0
    jne .l515_1
    jnp .l515_2
.l515_1:
    xorpd %xmm2, %xmm2
    ucomisd %xmm2, %xmm0
    jne .l515_3
    jp .l515_3
    andpd .l515_4(%rip), %xmm1
    orpd .l515_5(%rip), %xmm1
    jmp .l515_2
.l515_3:
    movq %xmm0, %rax
    cmpnltpd %xmm0, %xmm2
    cmpltpd %xmm1, %xmm0
    xorpd %xmm2, %xmm0
    movq %xmm0, %rcx
    notq %rcx
    orq $1, %rcx
    addq %rax, %rcx
    movq %rcx, %xmm1
.l515_2:
    movdqa %xmm1, %xmm0
    retq
.l515_0:
    addsd %xmm0, %xmm1
    jmp .l515_2
    .section .rodata
    .balign 16
.l515_4:
    .quad 0x8000000000000000, 0x8000000000000000
.l515_5:
    .quad 0x0000000000000001, 0x0000000000000001
    .balign 4

nextafterf:
    ucomiss %xmm1, %xmm0
    jp .l516_0
    jne .l516_1
    jnp .l516_2
.l516_1:
    xorps %xmm2, %xmm2
    ucomiss %xmm2, %xmm0
    jne .l516_3
    jp .l516_3
    andps .l516_4(%rip), %xmm1
    orps .l516_5(%rip), %xmm1
    jmp .l516_2
.l516_3:
    movd %xmm0, %eax
    cmpnltps %xmm0, %xmm2
    cmpltps %xmm1, %xmm0
    xorps %xmm2, %xmm0
    movd %xmm0, %ecx
    notl %ecx
    orl $1, %ecx
    addl %eax, %ecx
    movd %ecx, %xmm1
.l516_2:
    movdqa %xmm1, %xmm0
    retq
.l516_0:
    addss %xmm0, %xmm1
    jmp .l516_2
    .section .rodata
    .balign 16
.l516_4:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
.l516_5:
    .long 0x00000001, 0x00000001, 0x00000001, 0x00000001
    .balign 4

round:
    movapd .l517_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l517_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l517_2
    xorps %xmm2, %xmm2
    roundsd $11, %xmm0, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movapd .l517_0(%rip), %xmm1
    movapd .l517_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l517_4(%rip), %xmm4
    andpd %xmm1, %xmm3
    movsd .l517_5(%rip), %xmm5
    cmpnlesd %xmm3, %xmm5
    movsd .l517_6(%rip), %xmm3
    andpd %xmm5, %xmm3
    andnpd %xmm4, %xmm5
    orpd %xmm3, %xmm5
    addsd %xmm2, %xmm5
    andpd %xmm1, %xmm5
    andnpd %xmm0, %xmm1
    orpd %xmm5, %xmm1
    movapd %xmm1, %xmm0
.l517_2:
    retq
    .section .rodata
    .balign 16
.l517_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l517_1:
    .quad 0x4330000000000000
.l517_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l517_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l517_5:
    .quad 0x3fe0000000000000
.l517_6:
    .quad 0x8000000000000000
    .balign 4

roundf:
    cvtss2sd %xmm0, %xmm1
    movaps .l518_0(%rip), %xmm2
    andps %xmm1, %xmm2
    movsd .l518_1(%rip), %xmm3
    ucomisd %xmm2, %xmm3
    jbe .l518_2
    xorps %xmm2, %xmm2
    roundsd $11, %xmm1, %xmm2
    movapd %xmm1, %xmm3
    subsd %xmm2, %xmm3
    andpd .l518_0(%rip), %xmm3
    xorps %xmm0, %xmm0
    cvtsd2ss %xmm1, %xmm0
    andpd .l518_3(%rip), %xmm1
    orpd .l518_4(%rip), %xmm1
    movsd .l518_5(%rip), %xmm4
    cmpnlesd %xmm3, %xmm4
    movsd .l518_6(%rip), %xmm3
    andpd %xmm4, %xmm3
    andnpd %xmm1, %xmm4
    orpd %xmm3, %xmm4
    addsd %xmm2, %xmm4
    xorps %xmm1, %xmm1
    cvtsd2ss %xmm4, %xmm1
    andps .l518_7(%rip), %xmm1
    andps .l518_8(%rip), %xmm0
    orps %xmm1, %xmm0
.l518_2:
    retq
    .section .rodata
    .balign 16
.l518_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l518_1:
    .quad 0x4330000000000000
.l518_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l518_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l518_5:
    .quad 0x3fe0000000000000
.l518_6:
    .quad 0x8000000000000000
.l518_7:
    .long 0x7fffffff, 0x7fffffff, 0x7fffffff, 0x7fffffff
.l518_8:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
    .balign 4

roundeven:
    movapd .l519_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l519_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l519_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    andpd .l519_0(%rip), %xmm2
    ucomisd .l519_3(%rip), %xmm2
    ja .l519_4
    movsd .l519_3(%rip), %xmm3
    ucomisd %xmm3, %xmm2
    jne .l519_5
    jp .l519_5
    mulsd %xmm1, %xmm3
    xorps %xmm2, %xmm2
    roundsd $11, %xmm3, %xmm2
    ucomisd %xmm3, %xmm2
    jne .l519_4
    jnp .l519_5
.l519_4:
    movapd .l519_6(%rip), %xmm2
    andpd %xmm0, %xmm2
    orpd .l519_7(%rip), %xmm2
    addsd %xmm2, %xmm1
.l519_5:
    andpd .l519_6(%rip), %xmm0
    andpd .l519_0(%rip), %xmm1
    orpd %xmm0, %xmm1
    movapd %xmm1, %xmm0
.l519_2:
    retq
    .section .rodata
    .balign 16
.l519_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l519_1:
    .quad 0x4330000000000000
.l519_3:
    .quad 0x3fe0000000000000
.l519_6:
    .quad 0x8000000000000000, 0x8000000000000000
.l519_7:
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
    movapd .l527_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l527_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l527_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd .l527_0(%rip), %xmm3
    movapd .l527_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l527_4(%rip), %xmm4
    andpd %xmm3, %xmm2
    movsd .l527_5(%rip), %xmm5
    cmpnlesd %xmm2, %xmm5
    movsd .l527_6(%rip), %xmm2
    andpd %xmm5, %xmm2
    andnpd %xmm4, %xmm5
    orpd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    andpd %xmm3, %xmm5
    andnpd %xmm0, %xmm3
    orpd %xmm5, %xmm3
    movapd %xmm3, %xmm0
.l527_2:
    cvttsd2si %xmm0, %rax
    retq
    .section .rodata
    .balign 16
.l527_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l527_1:
    .quad 0x4330000000000000
.l527_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l527_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l527_5:
    .quad 0x3fe0000000000000
.l527_6:
    .quad 0x8000000000000000
    .balign 4

lroundf:
    cvtss2sd %xmm0, %xmm0
    movaps .l528_0(%rip), %xmm1
    andps %xmm0, %xmm1
    movsd .l528_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l528_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd .l528_0(%rip), %xmm3
    movapd .l528_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l528_4(%rip), %xmm4
    andpd %xmm3, %xmm2
    movsd .l528_5(%rip), %xmm5
    cmpnlesd %xmm2, %xmm5
    movsd .l528_6(%rip), %xmm2
    andpd %xmm5, %xmm2
    andnpd %xmm4, %xmm5
    orpd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    andpd %xmm3, %xmm5
    andnpd %xmm0, %xmm3
    orpd %xmm5, %xmm3
    movapd %xmm3, %xmm0
.l528_2:
    cvttsd2si %xmm0, %rax
    retq
    .section .rodata
    .balign 16
.l528_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l528_1:
    .quad 0x4330000000000000
.l528_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l528_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l528_5:
    .quad 0x3fe0000000000000
.l528_6:
    .quad 0x8000000000000000
    .balign 4

llround:
    movapd .l529_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l529_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l529_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd .l529_0(%rip), %xmm3
    movapd .l529_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l529_4(%rip), %xmm4
    andpd %xmm3, %xmm2
    movsd .l529_5(%rip), %xmm5
    cmpnlesd %xmm2, %xmm5
    movsd .l529_6(%rip), %xmm2
    andpd %xmm5, %xmm2
    andnpd %xmm4, %xmm5
    orpd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    andpd %xmm3, %xmm5
    andnpd %xmm0, %xmm3
    orpd %xmm5, %xmm3
    movapd %xmm3, %xmm0
.l529_2:
    cvttsd2si %xmm0, %rax
    retq
    .section .rodata
    .balign 16
.l529_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l529_1:
    .quad 0x4330000000000000
.l529_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l529_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l529_5:
    .quad 0x3fe0000000000000
.l529_6:
    .quad 0x8000000000000000
    .balign 4

llroundf:
    cvtss2sd %xmm0, %xmm0
    movaps .l530_0(%rip), %xmm1
    andps %xmm0, %xmm1
    movsd .l530_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l530_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd .l530_0(%rip), %xmm3
    movapd .l530_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l530_4(%rip), %xmm4
    andpd %xmm3, %xmm2
    movsd .l530_5(%rip), %xmm5
    cmpnlesd %xmm2, %xmm5
    movsd .l530_6(%rip), %xmm2
    andpd %xmm5, %xmm2
    andnpd %xmm4, %xmm5
    orpd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    andpd %xmm3, %xmm5
    andnpd %xmm0, %xmm3
    orpd %xmm5, %xmm3
    movapd %xmm3, %xmm0
.l530_2:
    cvttsd2si %xmm0, %rax
    retq
    .section .rodata
    .balign 16
.l530_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l530_1:
    .quad 0x4330000000000000
.l530_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l530_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l530_5:
    .quad 0x3fe0000000000000
.l530_6:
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
    je .l535_0
    movapd %xmm1, %xmm0
    jmp .l535_1
.l535_0:
    movsd .l535_2(%rip), %xmm0
.l535_1:
    cmpl $2, %eax
    jb .l535_3
    movsd .l535_2(%rip), %xmm2
.l535_4:
    mulsd %xmm1, %xmm1
    movapd %xmm2, %xmm3
    testb $2, %al
    je .l535_5
    movapd %xmm1, %xmm3
.l535_5:
    mulsd %xmm3, %xmm0
    movl %eax, %ecx
    shrl %ecx
    cmpl $3, %eax
    movl %ecx, %eax
    ja .l535_4
.l535_3:
    testl %edi, %edi
    jns .l535_6
    movsd .l535_2(%rip), %xmm1
    divsd %xmm0, %xmm1
    movapd %xmm1, %xmm0
.l535_6:
    retq
    .section .rodata
    .balign 8
.l535_2:
    .quad 0x3ff0000000000000
    .balign 4

__powisf2:
    movaps %xmm0, %xmm1
    movl %edi, %eax
    negl %eax
    cmovsl %edi, %eax
    testb $1, %al
    je .l536_0
    movaps %xmm1, %xmm0
    jmp .l536_1
.l536_0:
    movss .l536_2(%rip), %xmm0
.l536_1:
    cmpl $2, %eax
    jb .l536_3
    movss .l536_2(%rip), %xmm2
.l536_4:
    mulss %xmm1, %xmm1
    movaps %xmm2, %xmm3
    testb $2, %al
    je .l536_5
    movaps %xmm1, %xmm3
.l536_5:
    mulss %xmm3, %xmm0
    movl %eax, %ecx
    shrl %ecx
    cmpl $3, %eax
    movl %ecx, %eax
    ja .l536_4
.l536_3:
    testl %edi, %edi
    jns .l536_6
    movss .l536_2(%rip), %xmm1
    divss %xmm0, %xmm1
    movaps %xmm1, %xmm0
.l536_6:
    retq
    .section .rodata
    .balign 4
.l536_2:
    .long 0x3f800000
    .balign 4

__lasm_erfc:
    subq $24, %rsp
    movapd %xmm0, %xmm3
    mulsd %xmm0, %xmm3
    movsd .l537_0(%rip), %xmm1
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
    movsd .l537_1(%rip), %xmm6
.l537_2:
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
    jne .l537_2
    addsd %xmm5, %xmm1
    addsd %xmm1, %xmm2
    movsd .l537_3(%rip), %xmm5
    movapd %xmm5, %xmm6
    divsd %xmm3, %xmm6
    movapd %xmm3, %xmm7
    mulsd %xmm6, %xmm7
    movsd .l537_0(%rip), %xmm1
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
    movsd .l537_4(%rip), %xmm6
    movapd %xmm0, %xmm9
    mulsd %xmm6, %xmm9
    movsd .l537_5(%rip), %xmm4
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
    movsd .l537_6(%rip), %xmm13
    movapd %xmm11, %xmm14
    mulsd %xmm13, %xmm14
    subsd %xmm10, %xmm14
    movsd .l537_7(%rip), %xmm15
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
    movsd .l537_8(%rip), %xmm11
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
    movsd .l537_9(%rip), %xmm7
    mulsd %xmm3, %xmm7
    addsd %xmm6, %xmm7
    roundsd $9, %xmm7, %xmm7
    cvttsd2si %xmm7, %edi
    movsd .l537_10(%rip), %xmm8
    mulsd %xmm7, %xmm8
    subsd %xmm3, %xmm8
    movsd .l537_11(%rip), %xmm9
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
    mulsd .l537_12(%rip), %xmm7
    subsd %xmm2, %xmm7
    addsd %xmm9, %xmm7
    movapd %xmm3, %xmm2
    addsd %xmm7, %xmm2
    subsd %xmm2, %xmm3
    addsd %xmm7, %xmm3
    movsd .l537_13(%rip), %xmm8
    mulsd %xmm2, %xmm8
    addsd .l537_14(%rip), %xmm8
    movapd %xmm2, %xmm7
    mulsd %xmm2, %xmm8
    addsd .l537_15(%rip), %xmm8
    mulsd %xmm2, %xmm7
    mulsd %xmm2, %xmm8
    addsd .l537_16(%rip), %xmm8
    mulsd %xmm2, %xmm8
    addsd .l537_17(%rip), %xmm8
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
    ucomisd .l537_18(%rip), %xmm0
    jbe .l537_19
    movapd %xmm1, %xmm0
    addq $24, %rsp
    jmp scalbn
.l537_19:
    subsd %xmm1, %xmm5
    addsd %xmm5, %xmm13
    movsd %xmm13, 16(%rsp)
    addl $1023, %edi
    shlq $52, %rdi
    movq %rdi, 8(%rsp)
    mulsd .l537_20(%rip), %xmm0
    movsd %xmm1, (%rsp)
    xorpd %xmm1, %xmm1
    callq __lasm_exp
    movsd 8(%rsp), %xmm2
    movsd (%rsp), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l537_21(%rip), %xmm0
    movsd .l537_22(%rip), %xmm1
    divsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    movsd 16(%rsp), %xmm0
    mulsd %xmm2, %xmm0
    addsd %xmm1, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 8
.l537_0:
    .quad 0x41a0000002000000
.l537_1:
    .quad 0x3fd0000000000000
.l537_3:
    .quad 0x3ff0000000000000
.l537_4:
    .quad 0x3fe0000000000000
.l537_5:
    .quad 0x400921fb54442d18
.l537_6:
    .quad 0x400921fb58000000
.l537_7:
    .quad 0x3e5dde9740000000
.l537_8:
    .quad 0xbca1a62633145c07
.l537_9:
    .quad 0xc0471547652b82fe
.l537_10:
    .quad 0xbf962e42fee00000
.l537_11:
    .quad 0xbd9a39ef35600000
.l537_12:
    .quad 0xbb993c7673007e5f
.l537_13:
    .quad 0x3f2a01a01a01a01a
.l537_14:
    .quad 0x3f56c16c16c16c17
.l537_15:
    .quad 0x3f81111111111111
.l537_16:
    .quad 0x3fa5555555555555
.l537_17:
    .quad 0x3fc5555555555555
.l537_18:
    .quad 0x4018000000000000
.l537_20:
    .quad 0x402921fb54442d18
.l537_21:
    .quad 0xbff0000000000000
.l537_22:
    .quad 0xc000000000000000
    .balign 4

__lasm_erf:
    subq $24, %rsp
    movapd .l538_0(%rip), %xmm1
    xorpd %xmm0, %xmm1
    mulsd %xmm0, %xmm1
    movsd .l538_1(%rip), %xmm2
    movl $1, %eax
    movl $3, %ecx
.l538_2:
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
    jne .l538_2
    xorpd %xmm2, %xmm2
    movl $144, %eax
.l538_3:
    addsd -128(%rsp,%rax), %xmm2
    addq $-8, %rax
    jne .l538_3
    addsd %xmm0, %xmm0
    movsd .l538_4(%rip), %xmm4
    movapd %xmm0, %xmm1
    divsd %xmm4, %xmm1
    movapd %xmm1, %xmm5
    mulsd %xmm4, %xmm5
    movsd .l538_5(%rip), %xmm3
    movapd %xmm1, %xmm6
    mulsd %xmm3, %xmm6
    movapd %xmm6, %xmm7
    subsd %xmm1, %xmm7
    subsd %xmm7, %xmm6
    movapd %xmm1, %xmm7
    subsd %xmm6, %xmm7
    movsd .l538_6(%rip), %xmm8
    movapd %xmm6, %xmm9
    mulsd %xmm8, %xmm9
    subsd %xmm5, %xmm9
    movsd .l538_7(%rip), %xmm10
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
    movsd .l538_8(%rip), %xmm6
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
.l538_0:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 8
.l538_1:
    .quad 0x3ff0000000000000
.l538_4:
    .quad 0x3ffc5bf891b4ef6b
.l538_5:
    .quad 0x41a0000002000000
.l538_6:
    .quad 0x3ffc5bf890000000
.l538_7:
    .quad 0x3e3b4ef6b0000000
.l538_8:
    .quad 0x3c9618f13eb7ca89
    .balign 4

erf:
    subq $24, %rsp
    movapd %xmm0, %xmm2
    ucomisd %xmm0, %xmm0
    jp .l539_0
    movapd .l539_1(%rip), %xmm0
    andpd %xmm2, %xmm0
    movsd .l539_2(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l539_3
    movsd .l539_4(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l539_5
    mulsd .l539_6(%rip), %xmm2
    jmp .l539_0
.l539_3:
    ucomisd .l539_7(%rip), %xmm0
    jbe .l539_8
    movsd .l539_9(%rip), %xmm0
    jmp .l539_10
.l539_5:
    movapd %xmm2, %xmm0
    callq __lasm_erf
    movapd %xmm0, %xmm2
.l539_0:
    movapd %xmm2, %xmm0
    jmp .l539_11
.l539_8:
    movapd %xmm2, (%rsp)
    callq __lasm_erfc
    movapd (%rsp), %xmm2
    movapd %xmm0, %xmm1
    movsd .l539_9(%rip), %xmm0
    subsd %xmm1, %xmm0
.l539_10:
    andpd .l539_12(%rip), %xmm2
    andpd .l539_1(%rip), %xmm0
    orpd %xmm2, %xmm0
.l539_11:
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l539_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l539_2:
    .quad 0x3fe0000000000000
.l539_4:
    .quad 0x0170000000000000
.l539_6:
    .quad 0x3ff20dd750429b6d
.l539_7:
    .quad 0x4018000000000000
.l539_9:
    .quad 0x3ff0000000000000
.l539_12:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

erfc:
    pushq %rax
    ucomisd %xmm0, %xmm0
    jp .l540_0
    movapd .l540_1(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l540_2(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l540_3
    xorpd .l540_4(%rip), %xmm0
    callq __lasm_erf
    movsd .l540_5(%rip), %xmm2
    movapd %xmm0, %xmm3
    addsd %xmm2, %xmm3
    movsd .l540_6(%rip), %xmm4
    addsd %xmm3, %xmm4
    subsd %xmm4, %xmm0
    subsd %xmm3, %xmm4
    addsd %xmm2, %xmm4
    addsd %xmm0, %xmm4
    xorpd %xmm2, %xmm2
    addsd %xmm1, %xmm2
    addsd %xmm4, %xmm2
    addsd %xmm3, %xmm2
    jmp .l540_7
.l540_3:
    xorpd %xmm2, %xmm2
    ucomisd .l540_8(%rip), %xmm0
    jbe .l540_9
.l540_7:
    movapd %xmm2, %xmm0
    popq %rax
    retq
.l540_9:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jbe .l540_10
    popq %rax
    jmp __lasm_erfc
.l540_10:
    movsd .l540_11(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l540_12
    movsd .l540_13(%rip), %xmm2
    jmp .l540_7
.l540_12:
    xorpd .l540_4(%rip), %xmm0
    callq __lasm_erfc
    movsd .l540_13(%rip), %xmm2
    subsd %xmm0, %xmm2
    jmp .l540_7
.l540_0:
    movapd %xmm0, %xmm2
    jmp .l540_7
    .section .rodata
    .balign 16
.l540_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l540_2:
    .quad 0x3fe0000000000000
.l540_4:
    .quad 0x8000000000000000, 0x8000000000000000
.l540_5:
    .quad 0x3ff0000000000000
.l540_6:
    .quad 0xbff0000000000000
.l540_8:
    .quad 0x403b4ccccccccccd
.l540_11:
    .quad 0xc018000000000000
.l540_13:
    .quad 0x4000000000000000
    .balign 4

__lasm_stirling:
    subq $40, %rsp
    movsd .l541_0(%rip), %xmm4
    divsd %xmm0, %xmm4
    movapd %xmm0, 16(%rsp)
    movapd %xmm4, %xmm2
    mulsd %xmm4, %xmm2
    movsd .l541_1(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l541_2(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l541_3(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l541_4(%rip), %xmm3
    movsd %xmm1, (%rsp)
    mulsd %xmm2, %xmm3
    addsd .l541_5(%rip), %xmm3
    mulsd %xmm2, %xmm4
    mulsd %xmm2, %xmm3
    addsd .l541_6(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l541_7(%rip), %xmm3
    mulsd %xmm4, %xmm3
    movsd %xmm3, 8(%rsp)
    callq __lasm_log
    movsd .l541_8(%rip), %xmm3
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
    movsd .l541_9(%rip), %xmm3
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
    movapd .l541_10(%rip), %xmm4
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
    movsd .l541_11(%rip), %xmm4
    movapd %xmm0, %xmm5
    addsd %xmm4, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm0, %xmm6
    movapd %xmm5, %xmm7
    subsd %xmm6, %xmm7
    subsd %xmm7, %xmm0
    subsd %xmm6, %xmm4
    addsd .l541_12(%rip), %xmm1
    addsd %xmm0, %xmm4
    addsd %xmm4, %xmm1
    movapd %xmm5, %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm5
    addsd %xmm5, %xmm1
    movsd .l541_13(%rip), %xmm5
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
    movsd .l541_0(%rip), %xmm12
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
.l541_0:
    .quad 0x3ff0000000000000
.l541_1:
    .quad 0xbf9e4286cb0f5398
.l541_2:
    .quad 0x3f7a41a41a41a41a
.l541_3:
    .quad 0xbf5f6ab0d9993c7d
.l541_4:
    .quad 0x3f4b951e2b18ff23
.l541_5:
    .quad 0xbf43813813813814
.l541_6:
    .quad 0x3f4a01a01a01a01a
.l541_7:
    .quad 0xbf66c16c16c16c17
.l541_8:
    .quad 0xbfe0000000000000
.l541_9:
    .quad 0x41a0000002000000
    .balign 16
.l541_10:
    .quad 0x8000000000000000, 0x8000000000000000
.l541_11:
    .quad 0x3fed67f1c864beb5
.l541_12:
    .quad 0xbc865b5a1b7ff5df
.l541_13:
    .quad 0x4028000000000000
    .balign 4

tgamma:
    pushq %rbx
    subq $80, %rsp
    movapd %xmm0, %xmm10
    ucomisd .l542_0(%rip), %xmm0
    je .l542_1
    movapd .l542_2(%rip), %xmm0
    andpd %xmm10, %xmm0
    movsd .l542_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l542_4
    movsd .l542_5(%rip), %xmm0
    divsd %xmm10, %xmm0
    jmp .l542_6
.l542_1:
    movapd %xmm10, %xmm0
.l542_6:
    addq $80, %rsp
    popq %rbx
    retq
.l542_4:
    movsd .l542_7(%rip), %xmm0
    ucomisd %xmm10, %xmm0
    jbe .l542_8
    xorps %xmm0, %xmm0
    roundsd $9, %xmm10, %xmm0
    ucomisd %xmm10, %xmm0
    jne .l542_8
    jp .l542_8
    xorpd %xmm0, %xmm0
    ucomisd %xmm10, %xmm0
    jbe .l542_9
    movsd .l542_10(%rip), %xmm0
    jmp .l542_6
.l542_8:
    ucomisd .l542_11(%rip), %xmm10
    jbe .l542_12
    movsd .l542_0(%rip), %xmm0
    jmp .l542_6
.l542_12:
    movsd .l542_13(%rip), %xmm0
    ucomisd %xmm10, %xmm0
    movapd %xmm10, (%rsp)
    jbe .l542_14
    movapd %xmm10, %xmm0
    callq rint
    movapd %xmm0, 32(%rsp)
    movapd (%rsp), %xmm1
    subsd %xmm0, %xmm1
    movapd .l542_2(%rip), %xmm0
    movapd %xmm1, (%rsp)
    andpd %xmm1, %xmm0
    ucomisd .l542_15(%rip), %xmm0
    jbe .l542_16
    movsd .l542_17(%rip), %xmm2
    subsd %xmm0, %xmm2
    movsd .l542_18(%rip), %xmm1
    mulsd %xmm2, %xmm1
    movsd .l542_19(%rip), %xmm0
    mulsd %xmm2, %xmm0
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    subsd %xmm3, %xmm0
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    movsd .l542_20(%rip), %xmm4
    movapd %xmm0, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    movsd .l542_21(%rip), %xmm5
    mulsd %xmm5, %xmm0
    subsd %xmm0, %xmm4
    mulsd %xmm5, %xmm3
    mulsd .l542_22(%rip), %xmm2
    subsd %xmm3, %xmm4
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_cos
    jmp .l542_23
.l542_9:
    movsd .l542_5(%rip), %xmm0
    ucomisd .l542_24(%rip), %xmm10
    jbe .l542_6
    xorpd %xmm1, %xmm1
    movsd .l542_24(%rip), %xmm4
    movl $3, %eax
    movsd .l542_19(%rip), %xmm2
    xorpd %xmm3, %xmm3
.l542_25:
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
    ja .l542_25
    jmp .l542_6
.l542_14:
    xorpd %xmm12, %xmm12
    ucomisd %xmm10, %xmm12
    movapd %xmm10, %xmm0
    xorpd %xmm1, %xmm1
    jbe .l542_26
    movapd .l542_27(%rip), %xmm2
    xorpd %xmm10, %xmm2
    movsd .l542_5(%rip), %xmm3
    movapd %xmm3, %xmm0
    subsd %xmm10, %xmm0
    movsd .l542_28(%rip), %xmm1
    addsd %xmm0, %xmm1
    subsd %xmm1, %xmm2
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    addsd %xmm2, %xmm1
.l542_26:
    movsd .l542_29(%rip), %xmm2
    ucomisd %xmm0, %xmm2
    jbe .l542_30
    movsd .l542_5(%rip), %xmm3
    xorpd %xmm4, %xmm4
    movsd .l542_19(%rip), %xmm5
    movapd %xmm3, %xmm13
.l542_31:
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
    ja .l542_31
    jmp .l542_32
.l542_16:
    movsd .l542_18(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l542_19(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l542_20(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    movsd .l542_21(%rip), %xmm5
    mulsd %xmm5, %xmm2
    subsd %xmm2, %xmm4
    mulsd %xmm5, %xmm3
    subsd %xmm3, %xmm4
    movsd .l542_22(%rip), %xmm2
    mulsd %xmm0, %xmm2
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_sin
.l542_23:
    movapd %xmm0, %xmm1
    movapd 32(%rsp), %xmm4
    mulsd .l542_17(%rip), %xmm4
    xorps %xmm2, %xmm2
    roundsd $9, %xmm4, %xmm2
    xorpd %xmm0, %xmm0
    movapd (%rsp), %xmm3
    cmpltpd %xmm0, %xmm3
    cmpeqpd %xmm4, %xmm2
    xorpd %xmm3, %xmm2
    movd %xmm2, %eax
    testb $1, %al
    jne .l542_33
    xorpd .l542_27(%rip), %xmm1
.l542_33:
    cmpltsd %xmm0, %xmm1
    movsd .l542_34(%rip), %xmm0
    andpd %xmm1, %xmm0
    jmp .l542_6
.l542_30:
    movsd .l542_5(%rip), %xmm13
.l542_32:
    movsd %xmm13, 24(%rsp)
    movsd %xmm12, 32(%rsp)
    callq __lasm_stirling
    movsd .l542_35(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movsd .l542_17(%rip), %xmm7
    addsd %xmm7, %xmm2
    roundsd $9, %xmm2, %xmm2
    cvttsd2si %xmm2, %ebx
    movsd .l542_36(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd %xmm0, %xmm3
    movsd .l542_37(%rip), %xmm4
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
    mulsd .l542_38(%rip), %xmm2
    addsd %xmm1, %xmm2
    addsd %xmm4, %xmm2
    movapd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    subsd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    movsd .l542_39(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd .l542_40(%rip), %xmm2
    movapd %xmm1, %xmm3
    mulsd %xmm1, %xmm2
    addsd .l542_41(%rip), %xmm2
    mulsd %xmm1, %xmm3
    mulsd %xmm1, %xmm2
    addsd .l542_42(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd .l542_43(%rip), %xmm2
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
    movsd .l542_19(%rip), %xmm9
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
    jbe .l542_44
    movapd %xmm2, %xmm0
    jmp .l542_45
.l542_44:
    movsd %xmm10, 32(%rsp)
    movsd %xmm2, 24(%rsp)
    subsd %xmm2, %xmm8
    movsd %xmm8, 56(%rsp)
    callq rint
    movapd %xmm0, 64(%rsp)
    movapd (%rsp), %xmm1
    subsd %xmm0, %xmm1
    movapd .l542_2(%rip), %xmm0
    movapd %xmm1, (%rsp)
    andpd %xmm1, %xmm0
    ucomisd .l542_15(%rip), %xmm0
    jbe .l542_46
    movsd .l542_17(%rip), %xmm5
    subsd %xmm0, %xmm5
    movsd .l542_18(%rip), %xmm1
    mulsd %xmm5, %xmm1
    movsd .l542_19(%rip), %xmm0
    mulsd %xmm5, %xmm0
    movapd %xmm0, %xmm2
    subsd %xmm5, %xmm2
    subsd %xmm2, %xmm0
    movapd %xmm5, %xmm2
    subsd %xmm0, %xmm2
    movsd .l542_20(%rip), %xmm3
    movapd %xmm0, %xmm4
    mulsd %xmm3, %xmm4
    subsd %xmm1, %xmm4
    mulsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movsd .l542_21(%rip), %xmm4
    mulsd %xmm4, %xmm0
    subsd %xmm0, %xmm3
    mulsd %xmm4, %xmm2
    mulsd .l542_22(%rip), %xmm5
    subsd %xmm2, %xmm3
    xorpd %xmm2, %xmm2
    addsd %xmm5, %xmm2
    addsd %xmm3, %xmm2
    movapd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    callq __lasm_cos
    jmp .l542_47
.l542_46:
    movsd .l542_18(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l542_19(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l542_20(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    movsd .l542_21(%rip), %xmm5
    mulsd %xmm5, %xmm2
    subsd %xmm2, %xmm4
    mulsd %xmm5, %xmm3
    subsd %xmm3, %xmm4
    movsd .l542_22(%rip), %xmm2
    mulsd %xmm0, %xmm2
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_sin
.l542_47:
    movapd 64(%rsp), %xmm4
    mulsd .l542_17(%rip), %xmm4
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
    movsd .l542_19(%rip), %xmm10
    jne .l542_48
    xorpd .l542_27(%rip), %xmm0
.l542_48:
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
    movsd .l542_18(%rip), %xmm0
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
    addsd .l542_22(%rip), %xmm0
    addsd %xmm1, %xmm2
    mulsd %xmm4, %xmm2
    subsd %xmm2, %xmm0
    divsd %xmm3, %xmm0
    addsd %xmm4, %xmm0
    negl %ebx
.l542_45:
    movl %ebx, %edi
    addq $80, %rsp
    popq %rbx
    jmp scalbn
    .section .rodata
    .balign 8
.l542_0:
    .quad 0x7ff0000000000000
    .balign 16
.l542_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l542_3:
    .quad 0x3c90000000000000
.l542_5:
    .quad 0x3ff0000000000000
.l542_7:
    .quad 0x4039000000000000
.l542_10:
    .quad 0x7ff8000000000000
.l542_11:
    .quad 0x4065800000000000
.l542_13:
    .quad 0xc067000000000000
.l542_15:
    .quad 0x3fd0000000000000
.l542_17:
    .quad 0x3fe0000000000000
.l542_18:
    .quad 0x400921fb54442d18
.l542_19:
    .quad 0x41a0000002000000
.l542_20:
    .quad 0x400921fb58000000
.l542_21:
    .quad 0x3e5dde9740000000
.l542_22:
    .quad 0x3ca1a62633145c07
.l542_24:
    .quad 0x4000000000000000
.l542_27:
    .quad 0x8000000000000000, 0x8000000000000000
.l542_28:
    .quad 0xbff0000000000000
.l542_29:
    .quad 0x402e000000000000
.l542_34:
    .quad 0x8000000000000000
.l542_35:
    .quad 0x40471547652b82fe
.l542_36:
    .quad 0xbf962e42fee00000
.l542_37:
    .quad 0xbd9a39ef35600000
.l542_38:
    .quad 0xbb993c7673007e5f
.l542_39:
    .quad 0x3f2a01a01a01a01a
.l542_40:
    .quad 0x3f56c16c16c16c17
.l542_41:
    .quad 0x3f81111111111111
.l542_42:
    .quad 0x3fa5555555555555
.l542_43:
    .quad 0x3fc5555555555555
    .balign 4

lgamma_r:
    pushq %rbx
    subq $64, %rsp
    movq %rdi, %rbx
    movapd %xmm0, %xmm6
    movapd .l543_0(%rip), %xmm4
    andpd %xmm0, %xmm4
    movl $-1, %eax
    xorpd %xmm0, %xmm0
    ucomisd %xmm6, %xmm0
    ja .l543_1
    ucomisd %xmm0, %xmm6
    jne .l543_2
    jp .l543_2
    movmskpd %xmm6, %eax
    andl $1, %eax
    negl %eax
    orl $1, %eax
    jmp .l543_1
.l543_2:
    movl $1, %eax
.l543_1:
    movl %eax, (%rbx)
    ucomisd .l543_3(%rip), %xmm4
    je .l543_4
    movsd .l543_5(%rip), %xmm0
    ucomisd %xmm4, %xmm0
    jbe .l543_6
    xorpd %xmm0, %xmm0
    ucomisd %xmm0, %xmm6
    jne .l543_7
    jp .l543_7
.l543_8:
    movsd .l543_3(%rip), %xmm4
    jmp .l543_9
.l543_4:
    mulsd %xmm6, %xmm6
    movapd %xmm6, %xmm4
    jmp .l543_9
.l543_6:
    ucomisd .l543_10(%rip), %xmm6
    jbe .l543_11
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
    je .l543_12
    xorpd %xmm1, %xmm1
    movapd %xmm6, %xmm0
    movaps %xmm6, (%rsp)
    callq __lasm_log
    movapd (%rsp), %xmm6
    movapd %xmm0, %xmm4
    jmp .l543_13
.l543_11:
    xorpd %xmm0, %xmm0
    ucomisd %xmm6, %xmm0
    jbe .l543_14
    xorps %xmm0, %xmm0
    roundsd $9, %xmm6, %xmm0
    ucomisd %xmm6, %xmm0
    jne .l543_15
    jp .l543_15
    movl $1, (%rbx)
    jmp .l543_8
.l543_7:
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
    jne .l543_16
    xorpd %xmm1, %xmm1
    movapd %xmm4, %xmm0
    callq __lasm_log
    movapd %xmm0, %xmm4
.l543_16:
    xorpd .l543_17(%rip), %xmm4
    jmp .l543_9
.l543_12:
    xorpd %xmm0, %xmm0
    movapd %xmm6, %xmm1
    cmpltsd %xmm0, %xmm1
    movsd .l543_18(%rip), %xmm2
    andpd %xmm1, %xmm2
    andnpd %xmm6, %xmm1
    orpd %xmm2, %xmm1
    cmpeqsd %xmm6, %xmm0
    movsd .l543_19(%rip), %xmm4
    andpd %xmm0, %xmm4
    andnpd %xmm1, %xmm0
    orpd %xmm0, %xmm4
.l543_13:
    addsd .l543_20(%rip), %xmm4
    mulsd %xmm6, %xmm4
.l543_9:
    movapd %xmm4, %xmm0
    addq $64, %rsp
    popq %rbx
    retq
.l543_14:
    movsd .l543_21(%rip), %xmm0
    xorl %eax, %eax
    ucomisd %xmm6, %xmm0
    seta %al
    movsd .l543_22(,%rax,8), %xmm2
    addsd %xmm6, %xmm2
    movapd .l543_0(%rip), %xmm1
    andpd %xmm2, %xmm1
    movsd .l543_23(%rip), %xmm3
    ucomisd %xmm1, %xmm3
    jbe .l543_24
    ucomisd %xmm6, %xmm0
    movsd .l543_25(%rip), %xmm0
    mulsd %xmm2, %xmm0
    movsd .l543_26(%rip), %xmm1
    mulsd %xmm2, %xmm1
    movapd %xmm1, %xmm3
    subsd %xmm2, %xmm3
    subsd %xmm3, %xmm1
    movapd %xmm2, %xmm3
    subsd %xmm1, %xmm3
    movsd .l543_27(%rip), %xmm4
    movapd %xmm1, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm0, %xmm5
    movsd .l543_28(%rip), %xmm6
    mulsd %xmm6, %xmm1
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    mulsd %xmm6, %xmm3
    subsd %xmm3, %xmm4
    movsd .l543_29(%rip), %xmm1
    mulsd %xmm2, %xmm1
    movsd .l543_30(%rip), %xmm5
    mulsd %xmm2, %xmm5
    addsd .l543_31(%rip), %xmm5
    addsd %xmm4, %xmm1
    mulsd %xmm2, %xmm5
    addsd .l543_32(%rip), %xmm5
    movapd %xmm2, %xmm3
    mulsd %xmm2, %xmm5
    addsd .l543_33(%rip), %xmm5
    mulsd %xmm2, %xmm3
    mulsd %xmm2, %xmm5
    addsd .l543_34(%rip), %xmm5
    mulsd %xmm3, %xmm5
    subsd %xmm1, %xmm5
    movapd %xmm5, %xmm1
    subsd %xmm0, %xmm1
    jbe .l543_35
    movapd %xmm1, %xmm4
    jmp .l543_9
.l543_24:
    movsd .l543_36(%rip), %xmm2
    ucomisd %xmm6, %xmm2
    movapd %xmm6, (%rsp)
    jbe .l543_37
    movsd .l543_38(%rip), %xmm3
    xorpd %xmm4, %xmm4
    movsd .l543_26(%rip), %xmm5
    xorpd %xmm12, %xmm12
    movapd %xmm3, %xmm13
    movapd %xmm6, %xmm0
    xorpd %xmm1, %xmm1
.l543_39:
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
    ja .l543_39
    jmp .l543_40
.l543_15:
    movapd %xmm6, %xmm0
    movapd %xmm6, (%rsp)
    callq rint
    movapd (%rsp), %xmm1
    movapd %xmm0, 32(%rsp)
    subsd %xmm0, %xmm1
    movapd .l543_0(%rip), %xmm0
    movapd %xmm1, 16(%rsp)
    andpd %xmm1, %xmm0
    ucomisd .l543_41(%rip), %xmm0
    jbe .l543_42
    movsd .l543_43(%rip), %xmm2
    subsd %xmm0, %xmm2
    movsd .l543_44(%rip), %xmm1
    mulsd %xmm2, %xmm1
    movsd .l543_26(%rip), %xmm0
    mulsd %xmm2, %xmm0
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    subsd %xmm3, %xmm0
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    movsd .l543_45(%rip), %xmm4
    movapd %xmm0, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    movsd .l543_46(%rip), %xmm5
    mulsd %xmm5, %xmm0
    subsd %xmm0, %xmm4
    mulsd %xmm5, %xmm3
    mulsd .l543_47(%rip), %xmm2
    subsd %xmm3, %xmm4
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_cos
    jmp .l543_48
.l543_35:
    xorpd %xmm4, %xmm4
    ucomisd %xmm4, %xmm2
    jne .l543_49
    jnp .l543_9
.l543_49:
    xorpd .l543_17(%rip), %xmm0
    subsd %xmm1, %xmm0
    addsd %xmm0, %xmm5
    movsd %xmm5, 16(%rsp)
    movsd .l543_38(%rip), %xmm3
    movapd %xmm2, %xmm0
    addsd %xmm3, %xmm0
    movsd %xmm1, (%rsp)
    movsd .l543_20(%rip), %xmm1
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
    jmp .l543_50
.l543_37:
    movsd .l543_38(%rip), %xmm13
    xorpd %xmm1, %xmm1
    movapd %xmm6, %xmm0
    xorpd %xmm12, %xmm12
.l543_40:
    movsd %xmm13, 32(%rsp)
    movsd %xmm12, 16(%rsp)
    callq __lasm_stirling
    movapd %xmm0, %xmm4
    movapd (%rsp), %xmm0
    ucomisd .l543_36(%rip), %xmm0
    jae .l543_9
    movsd 32(%rsp), %xmm0
    movsd %xmm1, (%rsp)
    movsd 16(%rsp), %xmm1
    movapd %xmm4, 16(%rsp)
    callq __lasm_log
    movapd 16(%rsp), %xmm5
    movapd %xmm5, %xmm2
    subsd %xmm0, %xmm2
    xorpd .l543_17(%rip), %xmm0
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
    jmp .l543_9
.l543_42:
    movsd .l543_44(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l543_26(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l543_45(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    movsd .l543_46(%rip), %xmm5
    mulsd %xmm5, %xmm2
    subsd %xmm2, %xmm4
    mulsd %xmm5, %xmm3
    subsd %xmm3, %xmm4
    movsd .l543_47(%rip), %xmm2
    mulsd %xmm0, %xmm2
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_sin
.l543_48:
    movapd 32(%rsp), %xmm4
    mulsd .l543_43(%rip), %xmm4
    xorps %xmm1, %xmm1
    roundsd $9, %xmm4, %xmm1
    xorpd %xmm3, %xmm3
    movapd 16(%rsp), %xmm2
    cmpltpd %xmm3, %xmm2
    cmpeqpd %xmm4, %xmm1
    xorpd %xmm2, %xmm1
    movd %xmm1, %eax
    movapd .l543_17(%rip), %xmm5
    movapd %xmm0, %xmm1
    testb $1, %al
    movapd (%rsp), %xmm4
    jne .l543_51
    movapd %xmm0, %xmm1
    xorpd %xmm5, %xmm1
.l543_51:
    xorl %eax, %eax
    ucomisd %xmm1, %xmm3
    setbe %al
    leal -1(%rax,%rax), %eax
    movl %eax, (%rbx)
    xorpd %xmm4, %xmm5
    movsd .l543_38(%rip), %xmm6
    movapd %xmm6, %xmm2
    subsd %xmm4, %xmm2
    movsd .l543_20(%rip), %xmm1
    addsd %xmm2, %xmm1
    subsd %xmm1, %xmm5
    subsd %xmm2, %xmm1
    addsd %xmm6, %xmm1
    addsd %xmm5, %xmm1
    movsd .l543_36(%rip), %xmm5
    ucomisd %xmm2, %xmm5
    jbe .l543_52
    movapd %xmm0, (%rsp)
    movsd .l543_38(%rip), %xmm7
    xorpd %xmm0, %xmm0
    movsd .l543_26(%rip), %xmm8
    movapd %xmm7, %xmm6
.l543_53:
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
    ja .l543_53
    mulsd .l543_44(%rip), %xmm3
    movapd (%rsp), %xmm0
.l543_52:
    movsd .l543_44(%rip), %xmm5
    mulsd %xmm6, %xmm5
    movsd .l543_26(%rip), %xmm10
    movapd %xmm6, %xmm4
    mulsd %xmm10, %xmm4
    movapd %xmm4, %xmm7
    subsd %xmm6, %xmm7
    subsd %xmm7, %xmm4
    movapd %xmm6, %xmm7
    subsd %xmm4, %xmm7
    movsd .l543_45(%rip), %xmm8
    movapd %xmm4, %xmm9
    mulsd %xmm8, %xmm9
    subsd %xmm5, %xmm9
    mulsd %xmm7, %xmm8
    addsd %xmm9, %xmm8
    movsd .l543_46(%rip), %xmm9
    mulsd %xmm9, %xmm4
    subsd %xmm4, %xmm8
    mulsd %xmm9, %xmm7
    subsd %xmm7, %xmm8
    mulsd .l543_47(%rip), %xmm6
    addsd %xmm3, %xmm6
    addsd %xmm8, %xmm6
    movapd %xmm5, %xmm3
    addsd %xmm6, %xmm3
    subsd %xmm3, %xmm5
    addsd %xmm6, %xmm5
    andpd .l543_0(%rip), %xmm0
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
    movsd .l543_54(%rip), %xmm4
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
    xorpd .l543_17(%rip), %xmm5
    movapd %xmm1, %xmm2
    subsd %xmm0, %xmm2
    movapd %xmm1, %xmm3
    subsd %xmm2, %xmm3
    subsd %xmm3, %xmm0
    subsd %xmm2, %xmm5
    addsd %xmm0, %xmm5
    subsd (%rsp), %xmm4
    addsd %xmm5, %xmm4
.l543_50:
    addsd %xmm1, %xmm4
    jmp .l543_9
    .section .rodata
    .balign 16
.l543_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l543_3:
    .quad 0x7ff0000000000000
.l543_5:
    .quad 0x3c90000000000000
.l543_10:
    .quad 0x43b0000000000000
.l543_17:
    .quad 0x8000000000000000, 0x8000000000000000
.l543_18:
    .quad 0x7ff8000000000000
.l543_19:
    .quad 0xfff0000000000000
.l543_20:
    .quad 0xbff0000000000000
.l543_21:
    .quad 0x3ff8000000000000
.l543_22:
    .quad 0xc000000000000000, 0xbff0000000000000
.l543_23:
    .quad 0x3f60000000000000
.l543_25:
    .quad 0x3fe2788cfc6fb619
.l543_26:
    .quad 0x41a0000002000000
.l543_27:
    .quad 0x3fe2788d00000000
.l543_28:
    .quad 0x3e3c824f38000000
.l543_29:
    .quad 0xbc56cb90701fbfab
.l543_30:
    .quad 0x3fc5b40cb100c306
.l543_31:
    .quad 0xbfca8b9c17aa6149
.l543_32:
    .quad 0x3fd151322ac7d848
.l543_33:
    .quad 0xbfd9a4d55beab2d7
.l543_34:
    .quad 0x3fea51a6625307d3
.l543_36:
    .quad 0x402e000000000000
.l543_38:
    .quad 0x3ff0000000000000
.l543_41:
    .quad 0x3fd0000000000000
.l543_43:
    .quad 0x3fe0000000000000
.l543_44:
    .quad 0x400921fb54442d18
.l543_45:
    .quad 0x400921fb58000000
.l543_46:
    .quad 0x3e5dde9740000000
.l543_47:
    .quad 0x3ca1a62633145c07
.l543_54:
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
    movsd .l545_0(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    movsd %xmm0, 32(%rsp)
    jbe .l545_1
    movsd .l545_2(%rip), %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm4, %xmm6
    mulsd %xmm4, %xmm6
    movsd .l545_3(%rip), %xmm5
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
    je .l545_4
    movapd %xmm4, %xmm13
    jmp .l545_5
.l545_1:
    movsd .l545_6(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l545_7
    leal (,%rbx,4), %eax
    cvtsi2sd %eax, %xmm9
    xorpd %xmm10, %xmm10
    movsd .l545_8(%rip), %xmm5
    movl $1, %eax
    movl $8, %ecx
    movapd .l545_9(%rip), %xmm1
    movsd .l545_10(%rip), %xmm2
    movapd .l545_11(%rip), %xmm3
    movsd .l545_12(%rip), %xmm4
    movl $1, %edx
    movapd %xmm5, %xmm11
.l545_13:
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
    ja .l545_14
    ucomisd %xmm6, %xmm2
    ja .l545_14
    movapd %xmm5, %xmm6
    testb $2, %dl
    je .l545_15
    movapd %xmm5, %xmm6
    xorpd %xmm3, %xmm6
.l545_15:
    movapd %xmm6, %xmm7
    testb $1, %dl
    je .l545_16
    movapd %xmm4, %xmm7
.l545_16:
    movapd %xmm4, %xmm8
    je .l545_17
    movapd %xmm6, %xmm8
.l545_17:
    addsd %xmm7, %xmm11
    addsd %xmm8, %xmm10
    incl %edx
    addl $2, %eax
    addl $8, %ecx
    cmpl $60, %edx
    jne .l545_13
    jmp .l545_14
.l545_4:
    movsd .l545_8(%rip), %xmm13
.l545_5:
    addsd %xmm3, %xmm1
    movsd 8(%rsp), %xmm0
    mulsd %xmm0, %xmm0
    movsd %xmm0, 8(%rsp)
    xorpd %xmm0, %xmm0
    je .l545_18
    movapd %xmm4, %xmm0
.l545_18:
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
    movsd .l545_8(%rip), %xmm4
    xorpd %xmm10, %xmm10
    xorpd %xmm3, %xmm3
    movapd %xmm13, %xmm2
    xorpd %xmm1, %xmm1
    movsd %xmm1, 24(%rsp)
    xorpd %xmm9, %xmm9
    xorpd %xmm11, %xmm11
.l545_19:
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
    mulsd .l545_20(%rip), %xmm6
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
    je .l545_21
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
    movsd .l545_3(%rip), %xmm5
    mulsd %xmm3, %xmm14
    addsd %xmm6, %xmm14
    mulsd %xmm3, %xmm15
    addsd %xmm14, %xmm15
    subsd %xmm2, %xmm4
    subsd %xmm15, %xmm4
    movapd %xmm7, %xmm2
    mulsd .l545_12(%rip), %xmm2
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
.l545_21:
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
    xorpd .l545_11(%rip), %xmm8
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
    mulsd .l545_20(%rip), %xmm0
    subsd %xmm0, %xmm6
    divsd %xmm13, %xmm6
    movapd %xmm10, %xmm13
    addsd %xmm6, %xmm13
    subsd %xmm13, %xmm10
    addsd %xmm6, %xmm10
    testl %ebp, %ebp
    je .l545_22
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
.l545_22:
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
    andpd .l545_9(%rip), %xmm0
    movsd .l545_23(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    movsd .l545_3(%rip), %xmm5
    movsd .l545_8(%rip), %xmm4
    ja .l545_24
    leal 1(%rax), %ecx
    cmpl $90, %eax
    movl %ecx, %eax
    jne .l545_19
.l545_24:
    testl %ebp, %ebp
    je .l545_25
    xorpd %xmm1, %xmm1
    movsd 80(%rsp), %xmm0
    movsd %xmm2, (%rsp)
    movsd %xmm3, 16(%rsp)
    callq __lasm_log
    movsd .l545_3(%rip), %xmm13
    movsd .l545_26(%rip), %xmm3
    movapd %xmm0, %xmm2
    addsd %xmm3, %xmm2
    movapd %xmm2, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm2, %xmm5
    subsd %xmm4, %xmm5
    subsd %xmm5, %xmm0
    subsd %xmm4, %xmm3
    addsd %xmm0, %xmm3
    addsd .l545_27(%rip), %xmm1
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
    je .l545_28
    movsd .l545_2(%rip), %xmm3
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
    movsd .l545_8(%rip), %xmm11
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
    jmp .l545_29
.l545_7:
    xorpd %xmm10, %xmm10
    movsd .l545_8(%rip), %xmm11
.l545_14:
    movsd %xmm11, 16(%rsp)
    movsd %xmm10, (%rsp)
    leaq 56(%rsp), %rdi
    leaq 48(%rsp), %rsi
    callq sincos
    testl %ebx, %ebx
    je .l545_30
    movsd 56(%rsp), %xmm3
    movsd 48(%rsp), %xmm2
    movapd %xmm3, %xmm1
    subsd %xmm2, %xmm1
    addsd %xmm2, %xmm3
    xorpd .l545_11(%rip), %xmm3
    jmp .l545_31
.l545_30:
    movsd 48(%rsp), %xmm2
    movsd 56(%rsp), %xmm3
    movapd %xmm2, %xmm1
    addsd %xmm3, %xmm1
    subsd %xmm2, %xmm3
.l545_31:
    testl %ebp, %ebp
    movsd 32(%rsp), %xmm0
    movsd (%rsp), %xmm2
    movsd 16(%rsp), %xmm4
    je .l545_32
    mulsd %xmm3, %xmm4
    mulsd %xmm1, %xmm2
    addsd %xmm4, %xmm2
    jmp .l545_33
.l545_32:
    mulsd %xmm1, %xmm4
    mulsd %xmm3, %xmm2
    subsd %xmm2, %xmm4
    movapd %xmm4, %xmm2
.l545_33:
    mulsd .l545_34(%rip), %xmm2
    movsd %xmm2, (%rsp)
    callq sqrt
    movsd (%rsp), %xmm2
    divsd %xmm0, %xmm2
    jmp .l545_25
.l545_28:
    movapd 64(%rsp), %xmm6
    movsd 24(%rsp), %xmm7
.l545_29:
    movapd %xmm1, %xmm2
    subsd %xmm6, %xmm2
    xorpd .l545_11(%rip), %xmm6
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
    movsd .l545_35(%rip), %xmm3
    movapd %xmm0, %xmm1
    divsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    mulsd %xmm3, %xmm4
    movsd .l545_3(%rip), %xmm5
    mulsd %xmm1, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm1, %xmm6
    subsd %xmm6, %xmm5
    movapd %xmm1, %xmm6
    subsd %xmm5, %xmm6
    movsd .l545_36(%rip), %xmm7
    movapd %xmm5, %xmm8
    mulsd %xmm7, %xmm8
    subsd %xmm4, %xmm8
    movsd .l545_37(%rip), %xmm9
    mulsd %xmm9, %xmm5
    subsd %xmm5, %xmm8
    mulsd %xmm6, %xmm7
    addsd %xmm8, %xmm7
    mulsd %xmm9, %xmm6
    subsd %xmm6, %xmm7
    subsd %xmm4, %xmm0
    subsd %xmm7, %xmm0
    addsd %xmm2, %xmm0
    movsd .l545_38(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd %xmm0, %xmm2
    divsd %xmm3, %xmm2
    addsd %xmm1, %xmm2
.l545_25:
    movapd %xmm2, %xmm0
    addq $104, %rsp
    popq %rbx
    popq %rbp
    retq
    .section .rodata
    .balign 8
.l545_0:
    .quad 0x4039000000000000
.l545_2:
    .quad 0x3fe0000000000000
.l545_3:
    .quad 0x41a0000002000000
.l545_6:
    .quad 0x43b0000000000000
.l545_8:
    .quad 0x3ff0000000000000
    .balign 16
.l545_9:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l545_10:
    .quad 0x3c30000000000000
.l545_11:
    .quad 0x8000000000000000, 0x8000000000000000
.l545_12:
    .quad 0x8000000000000000
.l545_20:
    .quad 0x0000000000000000
.l545_23:
    .quad 0x3910000000000000
.l545_26:
    .quad 0x3fe2788cfc6fb619
.l545_27:
    .quad 0xbc56cb90701fbfab
.l545_34:
    .quad 0x3fe20dd750429b6d
.l545_35:
    .quad 0x3ff921fb54442d18
.l545_36:
    .quad 0x3ff921fb58000000
.l545_37:
    .quad 0x3e4dde9740000000
.l545_38:
    .quad 0xbc91a62633145c07
    .balign 4

j0:
    movapd .l546_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l546_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l546_2
    movapd %xmm1, %xmm0
    xorl %edi, %edi
    xorl %esi, %esi
    jmp __lasm_bessel
.l546_2:
    movapd %xmm0, %xmm1
    cmpordsd %xmm0, %xmm1
    andnpd %xmm0, %xmm1
    movapd %xmm1, %xmm0
    retq
    .section .rodata
    .balign 16
.l546_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l546_1:
    .quad 0x7ff0000000000000
    .balign 4

j1:
    movapd %xmm0, %xmm3
    movapd .l547_0(%rip), %xmm0
    andpd %xmm3, %xmm0
    movsd .l547_1(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l547_2
    movsd .l547_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l547_4
    mulsd .l547_5(%rip), %xmm3
    jmp .l547_6
.l547_2:
    ucomisd %xmm3, %xmm3
    jp .l547_6
    andpd .l547_7(%rip), %xmm3
    jmp .l547_6
.l547_4:
    subq $24, %rsp
    movl $1, %edi
    xorl %esi, %esi
    movapd %xmm3, (%rsp)
    callq __lasm_bessel
    movapd (%rsp), %xmm3
    movapd .l547_7(%rip), %xmm1
    xorpd %xmm0, %xmm1
    xorpd %xmm2, %xmm2
    cmpltsd %xmm2, %xmm3
    movapd %xmm3, %xmm2
    andnpd %xmm0, %xmm2
    andpd %xmm1, %xmm3
    orpd %xmm2, %xmm3
    addq $24, %rsp
.l547_6:
    movapd %xmm3, %xmm0
    retq
    .section .rodata
    .balign 16
.l547_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l547_1:
    .quad 0x7ff0000000000000
.l547_3:
    .quad 0x3e40000000000000
.l547_5:
    .quad 0x3fe0000000000000
.l547_7:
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
    je .l548_0
    xorl %edi, %edi
    movl $1, %esi
    jmp __lasm_bessel
.l548_0:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jne .l548_1
    jp .l548_1
    movsd .l548_2(%rip), %xmm1
    jmp .l548_3
.l548_1:
    ucomisd .l548_4(%rip), %xmm0
    jae .l548_3
    xorpd %xmm2, %xmm2
    movapd %xmm0, %xmm1
    cmpltsd %xmm2, %xmm1
    movsd .l548_5(%rip), %xmm2
    andpd %xmm1, %xmm2
    andnpd %xmm0, %xmm1
    orpd %xmm2, %xmm1
.l548_3:
    movapd %xmm1, %xmm0
    retq
    .section .rodata
    .balign 8
.l548_2:
    .quad 0xfff0000000000000
.l548_4:
    .quad 0x7ff0000000000000
.l548_5:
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
    je .l549_0
    movsd .l549_1(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l549_2
    mulsd .l549_3(%rip), %xmm0
    movsd .l549_4(%rip), %xmm1
    divsd %xmm0, %xmm1
    jmp .l549_5
.l549_0:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jne .l549_6
    jp .l549_6
    movsd .l549_7(%rip), %xmm1
    jmp .l549_5
.l549_2:
    movl $1, %edi
    movl $1, %esi
    jmp __lasm_bessel
.l549_6:
    ucomisd .l549_8(%rip), %xmm0
    jae .l549_5
    xorpd %xmm2, %xmm2
    movapd %xmm0, %xmm1
    cmpltsd %xmm2, %xmm1
    movsd .l549_9(%rip), %xmm2
    andpd %xmm1, %xmm2
    andnpd %xmm0, %xmm1
    orpd %xmm2, %xmm1
.l549_5:
    movapd %xmm1, %xmm0
    retq
    .section .rodata
.l549_1:
    .quad 0x3c90000000000000
.l549_3:
    .quad 0x3ff921fb54442d18
.l549_4:
    .quad 0xbff0000000000000
    .balign 8
.l549_7:
    .quad 0xfff0000000000000
.l549_8:
    .quad 0x7ff0000000000000
.l549_9:
    .quad 0x7ff8000000000000
    .balign 4

jn:
    pushq %rbx
    subq $80, %rsp
    movapd %xmm0, %xmm2
    ucomisd %xmm0, %xmm0
    jp .l550_0
    testl %edi, %edi
    js .l550_1
    movapd %xmm2, %xmm0
    jmp .l550_2
.l550_1:
    movapd .l550_3(%rip), %xmm0
    xorpd %xmm2, %xmm0
.l550_2:
    movl %edi, %ebx
    negl %ebx
    cmovsl %edi, %ebx
    cmpl $1, %ebx
    ja .l550_4
    testl %edi, %edi
    je .l550_5
    addq $80, %rsp
    popq %rbx
    jmp j1
.l550_4:
    movq %xmm2, %rax
    btrq $63, %rax
    movabsq $9218868437227405312, %rcx
    cmpq %rcx, %rax
    setne %cl
    testq %rax, %rax
    setne %al
    testb %cl, %al
    jne .l550_6
    xorpd %xmm2, %xmm2
    testb $1, %bl
    je .l550_0
    andpd .l550_3(%rip), %xmm0
    jmp .l550_7
.l550_6:
    movapd %xmm0, 64(%rsp)
    andpd .l550_8(%rip), %xmm2
    xorps %xmm0, %xmm0
    cvtsi2sd %ebx, %xmm0
    ucomisd %xmm0, %xmm2
    movapd %xmm2, 16(%rsp)
    jae .l550_9
    movsd .l550_10(%rip), %xmm1
    divsd %xmm2, %xmm1
    movsd %xmm1, 8(%rsp)
    mulsd .l550_11(%rip), %xmm0
    callq sqrt
    movsd 8(%rsp), %xmm8
    addsd %xmm0, %xmm0
    cvttsd2si %xmm0, %eax
    leal (%rbx,%rax), %ecx
    addl $60, %ecx
    xorpd %xmm6, %xmm6
    xorpd %xmm3, %xmm3
    cmpl %ebx, %ecx
    jl .l550_12
    addl %ebx, %eax
    addl $61, %eax
    movsd .l550_13(%rip), %xmm0
.l550_14:
    decl %eax
    xorps %xmm1, %xmm1
    cvtsi2sd %eax, %xmm1
    mulsd %xmm8, %xmm1
    subsd %xmm3, %xmm1
    movapd %xmm0, %xmm3
    divsd %xmm1, %xmm3
    cmpl %ebx, %eax
    jg .l550_14
.l550_12:
    leal 1(%rbx), %eax
    movsd .l550_13(%rip), %xmm0
    movsd .l550_15(%rip), %xmm1
    movsd .l550_16(%rip), %xmm2
    movsd .l550_17(%rip), %xmm7
    movapd %xmm0, %xmm9
    movapd %xmm3, 32(%rsp)
    movapd %xmm3, %xmm5
.l550_18:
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
    jne .l550_19
    movapd %xmm9, %xmm5
    movapd %xmm3, %xmm9
    jmp .l550_20
.l550_19:
    mulsd %xmm7, %xmm3
    mulsd %xmm7, %xmm9
    movapd %xmm9, %xmm5
    movapd %xmm3, %xmm9
    movapd %xmm4, %xmm6
.l550_20:
    decl %eax
    cmpl $2, %eax
    jg .l550_18
    movsd %xmm5, 48(%rsp)
    movsd %xmm9, 56(%rsp)
    movsd %xmm6, 8(%rsp)
    movapd 16(%rsp), %xmm0
    xorl %edi, %edi
    xorl %esi, %esi
    callq __lasm_bessel
    movapd 16(%rsp), %xmm2
    movapd %xmm0, %xmm4
    movsd .l550_21(%rip), %xmm0
    ucomisd %xmm2, %xmm0
    jbe .l550_22
    mulsd .l550_23(%rip), %xmm2
    jmp .l550_24
.l550_5:
    movapd .l550_8(%rip), %xmm0
    andpd %xmm2, %xmm0
    movsd .l550_25(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l550_26
    xorl %edi, %edi
    xorl %esi, %esi
    addq $80, %rsp
    popq %rbx
    jmp __lasm_bessel
.l550_9:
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
.l550_27:
    movapd %xmm0, %xmm2
    xorps %xmm0, %xmm0
    cvtsi2sd %ecx, %xmm0
    divsd %xmm1, %xmm0
    mulsd %xmm2, %xmm0
    subsd %xmm3, %xmm0
    addl $2, %ecx
    movapd %xmm2, %xmm3
    decl %eax
    jne .l550_27
.l550_28:
    movapd %xmm0, %xmm3
    testb $1, %bl
    je .l550_29
    movapd .l550_3(%rip), %xmm3
    xorpd %xmm0, %xmm3
.l550_29:
    xorpd %xmm1, %xmm1
    movapd 64(%rsp), %xmm2
    cmpnltsd %xmm1, %xmm2
    movapd %xmm2, %xmm1
    andnpd %xmm3, %xmm1
    andpd %xmm0, %xmm2
    orpd %xmm1, %xmm2
    jmp .l550_0
.l550_26:
    movapd %xmm2, %xmm0
    cmpordsd %xmm2, %xmm0
    andnpd %xmm2, %xmm0
.l550_7:
    movapd %xmm0, %xmm2
.l550_0:
    movapd %xmm2, %xmm0
    addq $80, %rsp
    popq %rbx
    retq
.l550_22:
    movapd %xmm2, %xmm0
    movl $1, %edi
    xorl %esi, %esi
    movapd %xmm4, 16(%rsp)
    callq __lasm_bessel
    movapd 16(%rsp), %xmm4
    movapd %xmm0, %xmm2
.l550_24:
    movapd .l550_8(%rip), %xmm3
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
    movsd .l550_17(%rip), %xmm4
    jbe .l550_28
    ucomisd %xmm1, %xmm0
    jne .l550_30
    jnp .l550_28
.l550_30:
    movsd .l550_31(%rip), %xmm2
.l550_32:
    mulsd %xmm4, %xmm0
    addsd %xmm2, %xmm3
    ucomisd %xmm1, %xmm3
    jbe .l550_28
    ucomisd %xmm1, %xmm0
    jne .l550_32
    jp .l550_32
    jmp .l550_28
    .section .rodata
    .balign 16
.l550_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l550_8:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l550_10:
    .quad 0x4000000000000000
.l550_11:
    .quad 0x4044000000000000
.l550_13:
    .quad 0x3ff0000000000000
.l550_15:
    .quad 0xd2b0000000000000
.l550_16:
    .quad 0x52b0000000000000
.l550_17:
    .quad 0x2d30000000000000
.l550_21:
    .quad 0x3e40000000000000
.l550_23:
    .quad 0x3fe0000000000000
.l550_25:
    .quad 0x7ff0000000000000
.l550_31:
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
    je .l551_0
    movl %edi, %ebx
    movaps %xmm0, 16(%rsp)
    callq y0
    movsd %xmm0, 8(%rsp)
    movapd 16(%rsp), %xmm0
    callq y1
    testl %ebx, %ebx
    je .l551_1
    cmpl $2, %r14d
    jb .l551_2
    ucomisd .l551_3(%rip), %xmm0
    jbe .l551_2
    movl $2, %eax
    movsd .l551_3(%rip), %xmm1
    movl $2, %ecx
    movapd 16(%rsp), %xmm3
    movsd 8(%rsp), %xmm4
.l551_4:
    movapd %xmm4, %xmm2
    movapd %xmm0, %xmm4
    xorps %xmm0, %xmm0
    cvtsi2sd %eax, %xmm0
    divsd %xmm3, %xmm0
    mulsd %xmm4, %xmm0
    subsd %xmm2, %xmm0
    cmpl %r14d, %ecx
    jae .l551_2
    incl %ecx
    addl $2, %eax
    ucomisd %xmm1, %xmm0
    ja .l551_4
.l551_2:
    cmpl $-2147483647, %ebp
    jne .l551_5
    xorpd .l551_6(%rip), %xmm0
    jmp .l551_5
.l551_0:
    xorpd %xmm3, %xmm3
    ucomisd %xmm3, %xmm0
    jne .l551_7
    jp .l551_7
    movsd .l551_3(%rip), %xmm3
    jmp .l551_8
.l551_1:
    movsd 8(%rsp), %xmm0
    jmp .l551_5
.l551_7:
    ucomisd .l551_9(%rip), %xmm0
    jae .l551_8
    xorpd %xmm1, %xmm1
    movapd %xmm0, %xmm3
    cmpltsd %xmm1, %xmm3
    movsd .l551_10(%rip), %xmm1
    andpd %xmm3, %xmm1
    andnpd %xmm0, %xmm3
    orpd %xmm1, %xmm3
.l551_8:
    cmpl $-2147483647, %ebp
    je .l551_11
    movapd %xmm3, %xmm1
    jmp .l551_12
.l551_11:
    movapd .l551_6(%rip), %xmm1
    xorpd %xmm3, %xmm1
.l551_12:
    xorpd %xmm2, %xmm2
    cmpeqsd %xmm2, %xmm0
    andpd %xmm0, %xmm1
    andnpd %xmm3, %xmm0
    orpd %xmm1, %xmm0
.l551_5:
    addq $32, %rsp
    popq %rbx
    popq %r14
    popq %rbp
    retq
    .section .rodata
    .balign 8
.l551_3:
    .quad 0xfff0000000000000
    .balign 16
.l551_6:
    .quad 0x8000000000000000, 0x8000000000000000
.l551_9:
    .quad 0x7ff0000000000000
.l551_10:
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
    je .l558_0
    pushq %rax
    xorps %xmm1, %xmm1
    callq __lasm_log
    addq $8, %rsp
    jmp .l558_1
.l558_0:
    xorps %xmm2, %xmm2
    ucomiss %xmm1, %xmm2
    jbe .l558_2
    movsd .l558_3(%rip), %xmm0
.l558_2:
    ucomiss %xmm2, %xmm1
    jne .l558_1
    jp .l558_1
    movsd .l558_4(%rip), %xmm0
.l558_1:
    cvtsd2ss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 8
.l558_3:
    .quad 0x7ff8000000000000
.l558_4:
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
    movaps .l579_0(%rip), %xmm0
    andps %xmm2, %xmm0
    movsd .l579_1(%rip), %xmm3
    ucomisd %xmm0, %xmm3
    jbe .l579_2
    pushq %rax
    xorl %edi, %edi
    xorl %esi, %esi
    callq __lasm_bessel
    addq $8, %rsp
    jmp .l579_3
.l579_2:
    ucomiss %xmm1, %xmm1
    xorps %xmm0, %xmm0
    jnp .l579_3
    movaps %xmm2, %xmm0
.l579_3:
    cvtsd2ss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 16
.l579_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l579_1:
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
    jnp .l597_0
    ucomisd %xmm5, %xmm5
    jnp .l597_0
    movapd %xmm0, %xmm10
    subsd %xmm0, %xmm10
    xorpd %xmm11, %xmm11
    movapd %xmm0, %xmm12
    cmpordpd %xmm11, %xmm12
    cmpunordpd %xmm11, %xmm10
    andpd %xmm12, %xmm10
    movd %xmm10, %ecx
    testb $1, %cl
    je .l597_1
    movapd %xmm1, %xmm11
    subsd %xmm1, %xmm11
    jmp .l597_2
.l597_1:
    ucomisd %xmm1, %xmm1
    movb $1, %al
    jp .l597_3
    movapd %xmm1, %xmm11
    subsd %xmm1, %xmm11
    ucomisd %xmm11, %xmm11
    jnp .l597_3
.l597_2:
    andb $1, %cl
    movzbl %cl, %eax
    movapd .l597_4(%rip), %xmm10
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
    movapd .l597_5(%rip), %xmm1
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
.l597_3:
    ucomisd %xmm2, %xmm2
    movapd %xmm2, %xmm11
    subsd %xmm2, %xmm11
    jp .l597_6
    ucomisd %xmm11, %xmm11
    jnp .l597_6
    movapd %xmm3, %xmm10
    subsd %xmm3, %xmm10
    jmp .l597_7
.l597_6:
    ucomisd %xmm3, %xmm3
    jp .l597_8
    movapd %xmm3, %xmm10
    subsd %xmm3, %xmm10
    ucomisd %xmm10, %xmm10
    jnp .l597_8
.l597_7:
    cmpunordsd %xmm11, %xmm11
    movsd .l597_9(%rip), %xmm4
    andpd %xmm4, %xmm11
    movapd .l597_4(%rip), %xmm5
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
    movapd .l597_5(%rip), %xmm4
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
.l597_10:
    movapd %xmm2, %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm3, %xmm5
    mulsd %xmm1, %xmm5
    subsd %xmm5, %xmm4
    movsd .l597_11(%rip), %xmm5
    mulsd %xmm5, %xmm4
    mulsd %xmm0, %xmm3
    mulsd %xmm1, %xmm2
    addsd %xmm3, %xmm2
    mulsd %xmm5, %xmm2
    movapd %xmm2, %xmm5
.l597_0:
    movapd %xmm4, %xmm0
    movapd %xmm5, %xmm1
    retq
.l597_8:
    testb %al, %al
    je .l597_10
    ucomisd %xmm9, %xmm9
    jp .l597_12
    subsd %xmm9, %xmm9
    ucomisd %xmm9, %xmm9
    jp .l597_13
.l597_12:
    ucomisd %xmm8, %xmm8
    jp .l597_14
    subsd %xmm8, %xmm8
    ucomisd %xmm8, %xmm8
    jp .l597_13
.l597_14:
    ucomisd %xmm7, %xmm7
    jp .l597_15
    subsd %xmm7, %xmm7
    ucomisd %xmm7, %xmm7
    jp .l597_13
.l597_15:
    ucomisd %xmm6, %xmm6
    jp .l597_0
    subsd %xmm6, %xmm6
    ucomisd %xmm6, %xmm6
    jnp .l597_0
.l597_13:
    movapd .l597_5(%rip), %xmm5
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
    jmp .l597_10
    .section .rodata
    .balign 16
.l597_4:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l597_5:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 8
.l597_9:
    .quad 0x3ff0000000000000
.l597_11:
    .quad 0x7ff0000000000000
    .balign 4

__divdc3:
    pushq %rbp
    pushq %rbx
    subq $152, %rsp
    movapd %xmm0, %xmm4
    movapd .l598_0(%rip), %xmm7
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
    je .l598_1
    movapd %xmm0, %xmm4
    subsd %xmm0, %xmm4
    ucomisd %xmm4, %xmm4
    movapd %xmm3, %xmm6
    movapd %xmm2, %xmm5
    jp .l598_1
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
.l598_1:
    maxsd %xmm7, %xmm8
    ucomisd %xmm9, %xmm8
    je .l598_2
    movapd %xmm8, %xmm0
    subsd %xmm8, %xmm0
    ucomisd %xmm0, %xmm0
    jp .l598_2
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
.l598_2:
    movapd %xmm5, %xmm0
    mulsd %xmm5, %xmm0
    movapd %xmm6, %xmm4
    mulsd %xmm6, %xmm4
    addsd %xmm0, %xmm4
    xorpd %xmm0, %xmm0
    movsd %xmm4, 80(%rsp)
    ucomisd %xmm0, %xmm4
    jne .l598_3
    jnp .l598_4
.l598_3:
    movapd 16(%rsp), %xmm0
    subsd %xmm0, %xmm0
    ucomisd %xmm0, %xmm0
    movapd %xmm1, %xmm4
    subsd %xmm1, %xmm4
    jp .l598_5
    ucomisd %xmm4, %xmm4
    jnp .l598_4
.l598_5:
    ucomisd %xmm4, %xmm4
    movapd .l598_0(%rip), %xmm5
    movapd 16(%rsp), %xmm4
    andpd %xmm4, %xmm5
    cmpunordsd %xmm0, %xmm0
    andpd %xmm0, %xmm4
    andnpd %xmm5, %xmm0
    orpd %xmm0, %xmm4
    movapd %xmm4, 16(%rsp)
    jp .l598_6
    andpd .l598_0(%rip), %xmm1
.l598_6:
    movapd %xmm3, %xmm6
    movapd %xmm2, %xmm5
.l598_4:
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
    jnp .l598_7
    ucomisd %xmm1, %xmm1
    jnp .l598_7
    xorpd %xmm0, %xmm0
    movsd 80(%rsp), %xmm2
    ucomisd %xmm0, %xmm2
    movapd 96(%rsp), %xmm4
    jne .l598_8
    jp .l598_8
    ucomisd %xmm4, %xmm4
    jnp .l598_9
    movapd 16(%rsp), %xmm0
    ucomisd %xmm0, %xmm0
    jnp .l598_9
.l598_8:
    movapd 16(%rsp), %xmm0
    ucomisd %xmm0, %xmm0
    subsd %xmm0, %xmm0
    movapd 48(%rsp), %xmm6
    jp .l598_10
    ucomisd %xmm0, %xmm0
    jnp .l598_10
    movapd %xmm6, %xmm2
    subsd %xmm6, %xmm2
    ucomisd %xmm2, %xmm2
    movapd 64(%rsp), %xmm5
    movapd 32(%rsp), %xmm7
    jnp .l598_11
    jmp .l598_12
.l598_10:
    movapd %xmm6, %xmm2
    subsd %xmm6, %xmm2
    ucomisd %xmm4, %xmm2
    movapd 64(%rsp), %xmm5
    movapd 32(%rsp), %xmm7
    jp .l598_12
    movapd %xmm4, %xmm3
    subsd %xmm4, %xmm3
    ucomisd %xmm3, %xmm3
    jnp .l598_12
.l598_11:
    movapd %xmm7, %xmm2
    subsd %xmm7, %xmm2
    ucomisd %xmm2, %xmm2
    jp .l598_13
    cmpunordsd %xmm0, %xmm0
    movsd .l598_14(%rip), %xmm1
    andpd %xmm1, %xmm0
    movapd 16(%rsp), %xmm3
    movapd %xmm3, %xmm2
    cmpordsd %xmm3, %xmm2
    andpd %xmm0, %xmm2
    movapd .l598_15(%rip), %xmm0
    andpd .l598_0(%rip), %xmm3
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
    movsd .l598_16(%rip), %xmm0
    mulsd %xmm0, %xmm8
    mulsd %xmm5, %xmm4
    mulsd %xmm1, %xmm3
    subsd %xmm3, %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm4, %xmm1
    jmp .l598_7
.l598_9:
    movapd 48(%rsp), %xmm1
    andpd .l598_0(%rip), %xmm1
    orpd .l598_17(%rip), %xmm1
    movapd 16(%rsp), %xmm8
    mulsd %xmm1, %xmm8
    mulsd %xmm4, %xmm1
    jmp .l598_7
.l598_13:
    movapd %xmm6, %xmm2
    subsd %xmm6, %xmm2
.l598_12:
    ucomisd %xmm6, %xmm6
    jp .l598_18
    ucomisd %xmm2, %xmm2
    jnp .l598_18
    ucomisd %xmm0, %xmm0
    jnp .l598_19
    jmp .l598_7
.l598_18:
    movapd %xmm7, %xmm3
    subsd %xmm7, %xmm3
    ucomisd %xmm3, %xmm3
    jnp .l598_7
    ucomisd %xmm7, %xmm0
    jp .l598_7
.l598_19:
    movapd %xmm4, %xmm0
    subsd %xmm4, %xmm0
    ucomisd %xmm0, %xmm0
    jp .l598_7
    cmpunordsd %xmm2, %xmm2
    movsd .l598_14(%rip), %xmm0
    andpd %xmm0, %xmm2
    movapd %xmm6, %xmm1
    cmpordsd %xmm6, %xmm1
    andpd %xmm2, %xmm1
    movapd .l598_15(%rip), %xmm2
    andpd .l598_0(%rip), %xmm6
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
.l598_7:
    movapd %xmm8, %xmm0
    addq $152, %rsp
    popq %rbx
    popq %rbp
    retq
    .section .rodata
    .balign 16
.l598_0:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 8
.l598_14:
    .quad 0x3ff0000000000000
.l598_15:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l598_16:
    .quad 0x7ff0000000000000
.l598_17:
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
    jnp .l599_0
    ucomiss %xmm5, %xmm5
    jnp .l599_0
    movaps %xmm0, %xmm10
    subss %xmm0, %xmm10
    xorps %xmm11, %xmm11
    movaps %xmm0, %xmm12
    cmpordps %xmm11, %xmm12
    cmpunordps %xmm11, %xmm10
    andps %xmm12, %xmm10
    movd %xmm10, %ecx
    testb $1, %cl
    je .l599_1
    movaps %xmm1, %xmm12
    subss %xmm1, %xmm12
    jmp .l599_2
.l599_1:
    ucomiss %xmm1, %xmm1
    movb $1, %al
    jp .l599_3
    movaps %xmm1, %xmm12
    subss %xmm1, %xmm12
    ucomiss %xmm12, %xmm12
    jnp .l599_3
.l599_2:
    andb $1, %cl
    movzbl %cl, %eax
    xorps %xmm10, %xmm10
    cvtsi2ss %eax, %xmm10
    movaps .l599_4(%rip), %xmm11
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
    movaps .l599_5(%rip), %xmm0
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
.l599_3:
    ucomiss %xmm2, %xmm2
    movaps %xmm2, %xmm11
    subss %xmm2, %xmm11
    jp .l599_6
    ucomiss %xmm11, %xmm11
    jnp .l599_6
    movaps %xmm3, %xmm10
    subss %xmm3, %xmm10
    jmp .l599_7
.l599_6:
    ucomiss %xmm3, %xmm3
    jp .l599_8
    movaps %xmm3, %xmm10
    subss %xmm3, %xmm10
    ucomiss %xmm10, %xmm10
    jnp .l599_8
.l599_7:
    cmpunordss %xmm11, %xmm11
    movss .l599_9(%rip), %xmm4
    andps %xmm4, %xmm11
    movaps .l599_4(%rip), %xmm5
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
    movaps .l599_5(%rip), %xmm4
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
.l599_10:
    movaps %xmm2, %xmm4
    mulss %xmm0, %xmm4
    movaps %xmm3, %xmm5
    mulss %xmm1, %xmm5
    subss %xmm5, %xmm4
    movss .l599_11(%rip), %xmm5
    mulss %xmm5, %xmm4
    mulss %xmm0, %xmm3
    mulss %xmm1, %xmm2
    addss %xmm3, %xmm2
    mulss %xmm5, %xmm2
    movaps %xmm2, %xmm5
.l599_0:
    insertps $16, %xmm5, %xmm4
    movaps %xmm4, %xmm0
    retq
.l599_8:
    testb %al, %al
    je .l599_10
    ucomiss %xmm9, %xmm9
    jp .l599_12
    subss %xmm9, %xmm9
    ucomiss %xmm9, %xmm9
    jp .l599_13
.l599_12:
    ucomiss %xmm8, %xmm8
    jp .l599_14
    subss %xmm8, %xmm8
    ucomiss %xmm8, %xmm8
    jp .l599_13
.l599_14:
    ucomiss %xmm7, %xmm7
    jp .l599_15
    subss %xmm7, %xmm7
    ucomiss %xmm7, %xmm7
    jp .l599_13
.l599_15:
    ucomiss %xmm6, %xmm6
    jp .l599_0
    subss %xmm6, %xmm6
    ucomiss %xmm6, %xmm6
    jnp .l599_0
.l599_13:
    movaps .l599_5(%rip), %xmm5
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
    jmp .l599_10
    .section .rodata
    .balign 16
.l599_4:
    .long 0x7fffffff, 0x7fffffff, 0x7fffffff, 0x7fffffff
.l599_5:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
    .balign 4
.l599_9:
    .long 0x3f800000
.l599_11:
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
    jne .l600_0
    jnp .l600_1
.l600_0:
    movaps %xmm0, %xmm4
    subss %xmm0, %xmm4
    movaps %xmm1, %xmm5
    subss %xmm1, %xmm5
    ucomiss %xmm5, %xmm4
    jp .l600_2
.l600_1:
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
    jnp .l600_3
    ucomiss %xmm5, %xmm5
    jnp .l600_3
    xorps %xmm7, %xmm7
    ucomiss %xmm7, %xmm6
    jne .l600_4
    jp .l600_4
    ucomiss %xmm1, %xmm1
    jnp .l600_5
    ucomiss %xmm0, %xmm0
    jnp .l600_5
.l600_4:
    ucomiss %xmm0, %xmm0
    movaps %xmm0, %xmm6
    subss %xmm0, %xmm6
    jp .l600_6
    ucomiss %xmm6, %xmm6
    jnp .l600_6
    movaps %xmm2, %xmm7
    subss %xmm2, %xmm7
    ucomiss %xmm7, %xmm7
    jnp .l600_7
    jmp .l600_8
.l600_6:
    movaps %xmm2, %xmm7
    subss %xmm2, %xmm7
    ucomiss %xmm1, %xmm7
    jp .l600_8
    movaps %xmm1, %xmm8
    subss %xmm1, %xmm8
    ucomiss %xmm8, %xmm8
    jnp .l600_8
.l600_7:
    movaps %xmm3, %xmm7
    subss %xmm3, %xmm7
    ucomiss %xmm7, %xmm7
    jp .l600_9
    cmpunordss %xmm6, %xmm6
    movss .l600_10(%rip), %xmm4
    andps %xmm4, %xmm6
    movaps %xmm0, %xmm5
    cmpordss %xmm0, %xmm5
    andps %xmm6, %xmm5
    movaps .l600_11(%rip), %xmm6
    andps .l600_12(%rip), %xmm0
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
    movss .l600_13(%rip), %xmm5
    mulss %xmm5, %xmm4
    mulss %xmm2, %xmm1
    mulss %xmm3, %xmm0
    subss %xmm0, %xmm1
    mulss %xmm5, %xmm1
    movaps %xmm1, %xmm5
    jmp .l600_3
.l600_5:
    andps .l600_12(%rip), %xmm2
    orps .l600_14(%rip), %xmm2
    mulss %xmm2, %xmm0
    mulss %xmm1, %xmm2
    movaps %xmm0, %xmm4
    jmp .l600_15
.l600_2:
    ucomiss %xmm5, %xmm5
    movaps .l600_12(%rip), %xmm5
    andps %xmm0, %xmm5
    cmpunordss %xmm4, %xmm4
    andps %xmm4, %xmm0
    andnps %xmm5, %xmm4
    orps %xmm4, %xmm0
    jp .l600_1
    andps .l600_12(%rip), %xmm1
    jmp .l600_1
.l600_9:
    movaps %xmm2, %xmm7
    subss %xmm2, %xmm7
.l600_8:
    ucomiss %xmm2, %xmm2
    jp .l600_16
    ucomiss %xmm7, %xmm7
    jnp .l600_16
    ucomiss %xmm6, %xmm6
    jnp .l600_17
    jmp .l600_3
.l600_16:
    movaps %xmm3, %xmm8
    subss %xmm3, %xmm8
    ucomiss %xmm8, %xmm8
    jnp .l600_3
    ucomiss %xmm3, %xmm6
    jp .l600_3
.l600_17:
    movaps %xmm1, %xmm6
    subss %xmm1, %xmm6
    ucomiss %xmm6, %xmm6
    jp .l600_3
    cmpunordss %xmm7, %xmm7
    movss .l600_10(%rip), %xmm4
    andps %xmm4, %xmm7
    movaps %xmm2, %xmm5
    cmpordss %xmm2, %xmm5
    andps %xmm7, %xmm5
    movaps .l600_11(%rip), %xmm6
    andps .l600_12(%rip), %xmm2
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
.l600_15:
    movaps %xmm2, %xmm5
.l600_3:
    insertps $16, %xmm5, %xmm4
    movaps %xmm4, %xmm0
    retq
    .section .rodata
    .balign 4
.l600_10:
    .long 0x3f800000
.l600_11:
    .long 0x7fffffff, 0x7fffffff, 0x7fffffff, 0x7fffffff
    .balign 16
.l600_12:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
.l600_13:
    .long 0x7f800000
.l600_14:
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
    xorps .l606_0(%rip), %xmm1
    retq
    .section .rodata
    .balign 16
.l606_0:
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
    flds .l615_0(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    jae .l615_1
    flds .l615_2(%rip)
    fucompi %st(1), %st
    fstp %st(0)
    fldz
    jb .l615_3
.l615_1:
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
.l615_3:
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
.l615_0:
    .long 0x3f000000
.l615_2:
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
.l622_0:
    fprem
    fnstsw %ax
    btl $10, %eax
    jb .l622_0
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
    jnp .l630_0
    fxch %st(1)
    fucompi %st(0), %st
    jnp .l630_1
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
    jne .l630_2
    fld %st(1)
    fsub %st(2), %st
    jmp .l630_3
.l630_1:
    fstp %st(5)
    fstp %st(3)
    fstp %st(1)
    fstp %st(0)
    jmp .l630_4
.l630_0:
    fstp %st(6)
    fstp %st(4)
    fstp %st(2)
    fstp %st(0)
    fstp %st(1)
.l630_4:
    fstp %st(1)
    jmp .l630_5
.l630_2:
    fxch %st(1)
    fucomi %st(0), %st
    fld %st(0)
    fsub %st(1), %st
    movb $1, %al
    jp .l630_6
    fucomi %st(0), %st
    fxch %st(1)
    fxch %st(2)
    fxch %st(1)
    jnp .l630_7
.l630_3:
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
.l630_8:
    fxch %st(2)
    fucomi %st(0), %st
    fld %st(0)
    fsub %st(1), %st
    jp .l630_9
    fucomi %st(0), %st
    jnp .l630_9
    fstp %st(2)
    fld %st(3)
    fsub %st(4), %st
    fldz
    jmp .l630_10
.l630_9:
    fxch %st(4)
    fucomi %st(0), %st
    fld %st(0)
    fsub %st(1), %st
    fxch %st(1)
    fxch %st(5)
    fxch %st(3)
    jp .l630_11
    fxch %st(1)
    fucomi %st(0), %st
    fxch %st(1)
    jnp .l630_11
.l630_10:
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
.l630_12:
    fld %st(1)
    fmul %st(3), %st
    fld %st(1)
    fmul %st(5), %st
    fsubrp %st, %st(1)
    flds .l630_13(%rip)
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
.l630_5:
    fldz
    fldz
    fldz
    fldz
    fldz
.l630_14:
    fstp %st(4)
    fstp %st(2)
    fstp %st(0)
    fstp %st(0)
    fstp %st(0)
    fldt -108(%rsp)
    fxch %st(1)
    addq $152, %rsp
    retq
.l630_11:
    fstp %st(1)
    fstp %st(2)
    testb %al, %al
    je .l630_15
    fldt 140(%rsp)
    fucomi %st(0), %st
    fsub %st, %st(0)
    fldt -120(%rsp)
    fxch %st(3)
    fxch %st(5)
    fxch %st(4)
    fxch %st(2)
    fxch %st(3)
    jp .l630_16
    fxch %st(1)
    fucompi %st(0), %st
    fldz
    fxch %st(1)
    jp .l630_17
.l630_16:
    fstp %st(1)
    fldt 128(%rsp)
    fucomi %st(0), %st
    fsub %st, %st(0)
    fxch %st(1)
    jp .l630_18
    fxch %st(1)
    fucompi %st(0), %st
    fldz
    fxch %st(1)
    jp .l630_17
.l630_18:
    fstp %st(1)
    fldt 116(%rsp)
    fucomi %st(0), %st
    fsub %st, %st(0)
    fxch %st(1)
    jp .l630_19
    fxch %st(1)
    fucompi %st(0), %st
    fldz
    fxch %st(1)
    jp .l630_17
.l630_19:
    fstp %st(1)
    fldt 104(%rsp)
    fucomi %st(0), %st
    fsub %st, %st(0)
    jp .l630_20
    fucompi %st(0), %st
    fldz
    fxch %st(1)
    jnp .l630_14
.l630_17:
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
    jmp .l630_12
.l630_7:
    fstp %st(0)
    fxch %st(1)
    jmp .l630_8
.l630_15:
    fstp %st(1)
    fldt -120(%rsp)
    fxch %st(2)
    fxch %st(3)
    jmp .l630_12
.l630_6:
    fstp %st(0)
    jmp .l630_8
.l630_20:
    fstp %st(4)
    fstp %st(2)
    fstp %st(0)
    fstp %st(1)
    fstp %st(0)
    jmp .l630_5
    .section .rodata
    .balign 4
.l630_13:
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
    je .l631_0
    fstp %st(0)
    fstp %st(0)
    fucompi %st(0), %st
    fld %st(1)
    fld %st(4)
    fldz
    fxch %st(2)
    fxch %st(1)
    jp .l631_0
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
.l631_0:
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
    je .l631_1
    fucompi %st(0), %st
    fldt -56(%rsp)
    jp .l631_2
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
    jmp .l631_3
.l631_2:
    fstp %st(2)
.l631_3:
    fxch %st(1)
    jmp .l631_4
.l631_1:
    fstp %st(0)
    fstp %st(1)
    fldt -56(%rsp)
.l631_4:
    fld %st(2)
    fmul %st(3), %st
    fld %st(2)
    fmul %st(3), %st
    faddp %st, %st(1)
    fldz
    fxch %st(1)
    fucomi %st(1), %st
    jne .l631_5
    jnp .l631_6
.l631_5:
    fldt -116(%rsp)
    fsub %st, %st(0)
    fucomi %st(0), %st
    fldt -128(%rsp)
    fsub %st, %st(0)
    jp .l631_7
    fucomi %st(0), %st
    jp .l631_7
    fstp %st(0)
    fstp %st(0)
.l631_6:
    fstp %st(2)
    fstp %st(0)
    fldt -116(%rsp)
    fldt -128(%rsp)
    fxch %st(2)
    fxch %st(4)
    fxch %st(1)
    fxch %st(3)
    fxch %st(2)
    jmp .l631_8
.l631_7:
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
    jp .l631_9
    fldt -128(%rsp)
    fstpt 48(%rsp)
    testb $-128, 57(%rsp)
    fldz
    fcmovne %st(1), %st
    fstp %st(1)
    fldt -80(%rsp)
    fxch %st(1)
.l631_8:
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
    jnp .l631_10
    fxch %st(2)
    fucomi %st(0), %st
    jnp .l631_11
    fldz
    fxch %st(3)
    fucompi %st(3), %st
    fstp %st(2)
    fldt -68(%rsp)
    jne .l631_12
    jp .l631_12
    fldt -128(%rsp)
    fucompi %st(0), %st
    jnp .l631_13
    fucomi %st(0), %st
    jnp .l631_13
.l631_12:
    fxch %st(1)
    fstpt -116(%rsp)
    fucomi %st(0), %st
    fld %st(0)
    fsub %st(1), %st
    fldt -44(%rsp)
    jp .l631_14
    fxch %st(1)
    fucomi %st(0), %st
    fxch %st(1)
    jnp .l631_14
    fld %st(0)
    fsub %st(1), %st
    fucomi %st(0), %st
    fldt -92(%rsp)
    fldt -128(%rsp)
    jnp .l631_15
    jmp .l631_16
.l631_11:
    fstp %st(2)
    jmp .l631_17
.l631_14:
    fldt -128(%rsp)
    fld %st(0)
    fsub %st(1), %st
    fstpt 124(%rsp)
    fld %st(1)
    fsub %st(2), %st
    fucomi %st(1), %st
    fldt -92(%rsp)
    jp .l631_18
    fxch %st(1)
    fstpt 112(%rsp)
    fldt 124(%rsp)
    fucompi %st(0), %st
    fldt 112(%rsp)
    fxch %st(2)
    jnp .l631_16
.l631_15:
    fstp %st(2)
    fstp %st(1)
    fld %st(0)
    fxch %st(1)
    fsub %st, %st(0)
    fucompi %st(0), %st
    jp .l631_19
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
    flds .l631_20(%rip)
    fmul %st, %st(2)
    jmp .l631_21
.l631_13:
    fstp %st(2)
    fstp %st(0)
    fldt -44(%rsp)
    fstpt 32(%rsp)
    testb $-128, 41(%rsp)
    flds .l631_22(%rip)
    flds .l631_20(%rip)
    fcmovne %st(1), %st
    fstp %st(1)
    fmul %st, %st(1)
    fldt -128(%rsp)
    jmp .l631_21
.l631_18:
    fxch %st(1)
    fxch %st(2)
.l631_16:
    fxch %st(3)
    fucomi %st(0), %st
    jp .l631_23
    fxch %st(2)
    fucomi %st(0), %st
    fxch %st(2)
    jnp .l631_23
    fstp %st(1)
    fxch %st(3)
    fucompi %st(0), %st
    fldt -116(%rsp)
    jp .l631_24
.l631_25:
    fxch %st(2)
    fsub %st, %st(0)
    fucompi %st(0), %st
    fxch %st(1)
    fxch %st(3)
    fxch %st(1)
    jp .l631_26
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
.l631_21:
    fmulp %st, %st(1)
    fldz
    fldz
    fldz
    fxch %st(3)
    fxch %st(4)
    fxch %st(3)
    jmp .l631_26
.l631_23:
    fstp %st(3)
    fld %st(0)
    fxch %st(1)
    fsub %st, %st(0)
    fucompi %st(0), %st
    jnp .l631_27
    fxch %st(3)
    fucompi %st(3), %st
    fstp %st(2)
    fldt -128(%rsp)
    fldt -116(%rsp)
    fxch %st(2)
    fxch %st(3)
    fxch %st(1)
    fxch %st(2)
    jnp .l631_25
.l631_24:
    fstp %st(2)
    fstp %st(2)
    fstp %st(2)
.l631_10:
    fstp %st(0)
.l631_17:
    fldz
    fldz
    fldz
.l631_26:
    fstp %st(2)
    fstp %st(0)
    fstp %st(0)
    addq $136, %rsp
    retq
.l631_27:
    fstp %st(3)
    fstp %st(1)
    fstp %st(2)
    fstp %st(1)
    fstp %st(0)
    fldt -116(%rsp)
    jmp .l631_17
.l631_9:
    fstp %st(0)
    fldt -80(%rsp)
    fldt -128(%rsp)
    jmp .l631_8
.l631_19:
    fld %st(1)
    fsub %st(2), %st
    fldt -128(%rsp)
    fxch %st(1)
    fxch %st(2)
    fxch %st(1)
    jmp .l631_16
    .section .rodata
.l631_20:
    .long 0x7f800000
    .balign 4
.l631_22:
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
    jae .l632_0
    fstp %st(2)
    fldz
    jmp .l632_1
.l632_0:
    movl %eax, %ecx
    fxch %st(2)
.l632_2:
    shrl %ecx
    fmul %st, %st(0)
    testb $2, %al
    fld %st(0)
    fcmove %st(2), %st
    fmulp %st, %st(3)
    cmpl $3, %eax
    movl %ecx, %eax
    ja .l632_2
.l632_1:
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
    jae .l633_0
    testq %r8, %r8
    je .l633_1
    movq %rdi, (%r8)
    movq %rax, 8(%r8)
.l633_1:
    xorl %r10d, %r10d
.l633_2:
    xorl %esi, %esi
.l633_3:
    movq %r10, %rax
    movq %rsi, %rdx
    popq %rbx
    popq %r14
    retq
.l633_0:
    movq %rdx, %r9
    testq %r11, %r11
    je .l633_4
    bsrq %r11, %rbx
    xorq $63, %rbx
    je .l633_5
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
    je .l633_3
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
    jmp .l633_3
.l633_4:
    testq %r9, %r9
    je .l633_6
    testq %rax, %rax
    je .l633_7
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
    je .l633_3
    movl %r11d, %ecx
    shrq %cl, %rdx
    movq %rdx, (%r8)
    movq $0, 8(%r8)
    jmp .l633_3
.l633_5:
    movl $1, %r10d
    testq %r8, %r8
    je .l633_2
    subq %r9, %rdi
    sbbq %r11, %rax
    movq %rdi, (%r8)
    movq %rax, 8(%r8)
    jmp .l633_2
.l633_7:
    xorl %esi, %esi
    movq %rdi, %rax
    xorl %edx, %edx
    divq %r9
    movq %rax, %r10
    testq %r8, %r8
    je .l633_3
    movq %rdx, (%r8)
    movq $0, 8(%r8)
    jmp .l633_2
.l633_6:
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
    je .l640_0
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
    punpckldq .l640_1(%rip), %xmm0
    subpd .l640_2(%rip), %xmm0
    haddpd %xmm0, %xmm0
    movl $64, %edi
    subl %ecx, %edi
    jmp scalbn
.l640_0:
    movq %rdi, %xmm0
    punpckldq .l640_1(%rip), %xmm0
    subpd .l640_2(%rip), %xmm0
    haddpd %xmm0, %xmm0
    retq
    .section .rodata
    .balign 16
.l640_1:
    .long 1127219200, 1160773632, 0, 0
.l640_2:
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
    xorps .l641_0(%rip), %xmm0
    popq %rax
    retq
    .section .rodata
    .balign 16
.l641_0:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

__floatuntisf:
    testq %rsi, %rsi
    je .l642_0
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
    js .l642_1
    cvtsi2ss %rax, %xmm0
    jmp .l642_2
.l642_0:
    testq %rdi, %rdi
    js .l642_3
    cvtsi2ss %rdi, %xmm0
    retq
.l642_1:
    shrq %rsi
    andl $1, %eax
    orq %rsi, %rax
    cvtsi2ss %rax, %xmm0
    addss %xmm0, %xmm0
.l642_2:
    movss %xmm0, 4(%rsp)
    movl $64, %edi
    subl %ecx, %edi
    movsd .l642_4(%rip), %xmm0
    callq scalbn
    cvtsd2ss %xmm0, %xmm0
    mulss 4(%rsp), %xmm0
    addq $8, %rsp
    retq
.l642_3:
    movq %rdi, %rax
    shrq %rax
    andl $1, %edi
    orq %rax, %rdi
    cvtsi2ss %rdi, %xmm0
    addss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 8
.l642_4:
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
    xorps .l643_0(%rip), %xmm0
    popq %rax
    retq
    .section .rodata
    .balign 16
.l643_0:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
    .balign 4

__fixunsdfti:
    ucomisd .l644_0(%rip), %xmm0
    jae .l644_1
    xorl %eax, %eax
    xorl %edx, %edx
    retq
.l644_1:
    movq $-1, %rax
    ucomisd .l644_2(%rip), %xmm0
    movq $-1, %rdx
    jae .l644_3
    movsd .l644_4(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l644_5(%rip), %xmm2
    cvttsd2si %xmm1, %rax
    subsd %xmm2, %xmm1
    cvttsd2si %xmm1, %rcx
    movq %rax, %rdx
    sarq $63, %rdx
    andq %rcx, %rdx
    orq %rax, %rdx
    movq %rdx, %xmm1
    punpckldq .l644_6(%rip), %xmm1
    subpd .l644_7(%rip), %xmm1
    haddpd %xmm1, %xmm1
    mulsd .l644_8(%rip), %xmm1
    addsd %xmm0, %xmm1
    cvttsd2si %xmm1, %rcx
    movq %rcx, %rsi
    sarq $63, %rsi
    subsd %xmm2, %xmm1
    cvttsd2si %xmm1, %rax
    andq %rsi, %rax
    orq %rcx, %rax
.l644_3:
    retq
    .section .rodata
    .balign 8
.l644_0:
    .quad 0x3ff0000000000000
.l644_2:
    .quad 0x47f0000000000000
.l644_4:
    .quad 0x3bf0000000000000
.l644_5:
    .quad 0x43e0000000000000
    .balign 16
.l644_6:
    .long 1127219200, 1160773632, 0, 0
.l644_7:
    .quad 0x4330000000000000, 0x4530000000000000
.l644_8:
    .quad 0xc3f0000000000000
    .balign 4

__fixdfti:
    movapd .l645_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    ucomisd .l645_1(%rip), %xmm1
    jae .l645_2
    ucomisd .l645_3(%rip), %xmm1
    jae .l645_4
    xorl %esi, %esi
    xorl %ecx, %ecx
    jmp .l645_5
.l645_2:
    xorpd %xmm1, %xmm1
    xorl %eax, %eax
    ucomisd %xmm1, %xmm0
    seta %al
    negq %rax
    movabsq $-9223372036854775808, %rdx
    sbbq $0, %rdx
    retq
.l645_4:
    movq $-1, %rsi
    ucomisd .l645_6(%rip), %xmm1
    movq $-1, %rcx
    jae .l645_5
    movsd .l645_7(%rip), %xmm2
    mulsd %xmm1, %xmm2
    movsd .l645_8(%rip), %xmm3
    cvttsd2si %xmm2, %rax
    subsd %xmm3, %xmm2
    cvttsd2si %xmm2, %rdx
    movq %rax, %rcx
    sarq $63, %rcx
    andq %rdx, %rcx
    orq %rax, %rcx
    movq %rcx, %xmm2
    punpckldq .l645_9(%rip), %xmm2
    subpd .l645_10(%rip), %xmm2
    haddpd %xmm2, %xmm2
    mulsd .l645_11(%rip), %xmm2
    addsd %xmm1, %xmm2
    cvttsd2si %xmm2, %rax
    movq %rax, %rdx
    sarq $63, %rdx
    subsd %xmm3, %xmm2
    cvttsd2si %xmm2, %rsi
    andq %rdx, %rsi
    orq %rax, %rsi
.l645_5:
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
.l645_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l645_1:
    .quad 0x47e0000000000000
.l645_3:
    .quad 0x3ff0000000000000
.l645_6:
    .quad 0x47f0000000000000
.l645_7:
    .quad 0x3bf0000000000000
.l645_8:
    .quad 0x43e0000000000000
.l645_9:
    .long 1127219200, 1160773632, 0, 0
.l645_10:
    .quad 0x4330000000000000, 0x4530000000000000
.l645_11:
    .quad 0xc3f0000000000000
    .balign 4

__fixunssfti:
    ucomiss .l646_0(%rip), %xmm0
    jae .l646_1
    xorl %eax, %eax
    xorl %edx, %edx
    retq
.l646_1:
    cvtss2sd %xmm0, %xmm0
    movq $-1, %rax
    ucomisd .l646_2(%rip), %xmm0
    movq $-1, %rdx
    jae .l646_3
    movsd .l646_4(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l646_5(%rip), %xmm2
    cvttsd2si %xmm1, %rax
    subsd %xmm2, %xmm1
    cvttsd2si %xmm1, %rcx
    movq %rax, %rdx
    sarq $63, %rdx
    andq %rcx, %rdx
    orq %rax, %rdx
    movq %rdx, %xmm1
    punpckldq .l646_6(%rip), %xmm1
    subpd .l646_7(%rip), %xmm1
    haddpd %xmm1, %xmm1
    mulsd .l646_8(%rip), %xmm1
    addsd %xmm0, %xmm1
    cvttsd2si %xmm1, %rcx
    movq %rcx, %rsi
    sarq $63, %rsi
    subsd %xmm2, %xmm1
    cvttsd2si %xmm1, %rax
    andq %rsi, %rax
    orq %rcx, %rax
.l646_3:
    retq
    .section .rodata
    .balign 4
.l646_0:
    .long 0x3f800000
    .balign 8
.l646_2:
    .quad 0x47f0000000000000
.l646_4:
    .quad 0x3bf0000000000000
.l646_5:
    .quad 0x43e0000000000000
    .balign 16
.l646_6:
    .long 1127219200, 1160773632, 0, 0
.l646_7:
    .quad 0x4330000000000000, 0x4530000000000000
.l646_8:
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
    jae .l648_0
    fstp %st(0)
    xorl %eax, %eax
    xorl %edx, %edx
    jmp .l648_1
.l648_0:
    movq $-1, %rax
    fldl .l648_2(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    movq $-1, %rdx
    jae .l648_3
    fld %st(0)
    fmuls .l648_4(%rip)
    flds .l648_5(%rip)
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
    fadds .l648_6(,%rax,4)
    fmuls .l648_7(%rip)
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
.l648_1:
    fldz
.l648_3:
    fstp %st(0)
    retq
    .section .rodata
    .balign 8
.l648_2:
    .quad 0x47f0000000000000
    .balign 4
.l648_4:
    .long 0x1f800000
.l648_5:
    .long 0x5f000000
.l648_6:
    .quad 6881500230622117888
.l648_7:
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
    flds .l649_0(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    jae .l649_1
    fld1
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    jae .l649_2
    fstp %st(0)
    xorl %esi, %esi
    xorl %ecx, %ecx
    jmp .l649_3
.l649_1:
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
.l649_2:
    movq $-1, %rsi
    fldl .l649_4(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    movq $-1, %rcx
    jae .l649_5
    fld %st(0)
    fmuls .l649_6(%rip)
    flds .l649_7(%rip)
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
    fadds .l649_8(,%rax,4)
    fmuls .l649_9(%rip)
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
.l649_3:
    fldz
.l649_5:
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
.l649_0:
    .long 0x7f000000
    .balign 8
.l649_4:
    .quad 0x47f0000000000000
.l649_6:
    .long 0x1f800000
.l649_7:
    .long 0x5f000000
.l649_8:
    .quad 6881500230622117888
.l649_9:
    .long 0xdf800000
    .balign 4

__floatuntixf:
    testq %rsi, %rsi
    je .l650_0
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
    ja .l650_1
    jne .l650_2
    movl %esi, %eax
    andl $1, %eax
    je .l650_2
.l650_1:
    movq %rsi, -16(%rsp)
    xorl %eax, %eax
    testq %rsi, %rsi
    sets %al
    fildll -16(%rsp)
    fadds .l650_3(,%rax,4)
    fld1
    faddp %st, %st(1)
    movl $64, %eax
    subl %ecx, %eax
    movl %eax, -32(%rsp)
    fildl -32(%rsp)
    fxch %st(1)
    fscale
    jmp .l650_4
.l650_0:
    movq %rdi, -24(%rsp)
    xorl %eax, %eax
    testq %rdi, %rdi
    sets %al
    fildll -24(%rsp)
    fadds .l650_3(,%rax,4)
    retq
.l650_2:
    movq %rsi, -8(%rsp)
    xorl %eax, %eax
    testq %rsi, %rsi
    sets %al
    fildll -8(%rsp)
    fadds .l650_3(,%rax,4)
    movl $64, %eax
    subl %ecx, %eax
    movl %eax, -28(%rsp)
    fildl -28(%rsp)
    fxch %st(1)
    fscale
.l650_4:
    fstp %st(1)
    retq
    .section .rodata
    .balign 8
.l650_3:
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
.l652_0:
    movl %edx, %ecx
    negb %cl
    movl %edi, %esi
    shrl %cl, %esi
    movl %edx, %ecx
    testl %esi, %esi
    je .l652_1
    xorl %ecx, %ecx
.l652_1:
    shll %cl, %edi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $2, %edx
    movl %ecx, %edx
    jae .l652_0
    retq

__clzdi2:
    movq %rdi, %rdx
    xorl %eax, %eax
    shrq $32, %rdx
    je .l653_0
    movl $16, %esi
.l653_1:
    movl %esi, %ecx
    negb %cl
    movl %edx, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l653_2
    xorl %ecx, %ecx
.l653_2:
    shll %cl, %edx
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $2, %esi
    movl %ecx, %esi
    jae .l653_1
    retq
.l653_0:
    movl $16, %edx
.l653_3:
    movl %edx, %ecx
    negb %cl
    movl %edi, %esi
    shrl %cl, %esi
    movl %edx, %ecx
    testl %esi, %esi
    je .l653_4
    xorl %ecx, %ecx
.l653_4:
    shll %cl, %edi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l653_3
    addl $32, %eax
    retq

__ctzsi2:
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l654_0:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l654_1
    xorl %ecx, %ecx
.l654_1:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l654_0
    movl $31, %eax
    subl %edx, %eax
    retq

__ctzdi2:
    testl %edi, %edi
    je .l655_0
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l655_1:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l655_2
    xorl %ecx, %ecx
.l655_2:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l655_1
    movl $31, %eax
    jmp .l655_3
.l655_0:
    shrq $32, %rdi
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l655_4:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l655_5
    xorl %ecx, %ecx
.l655_5:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l655_4
    movl $63, %eax
.l655_3:
    subl %edx, %eax
    retq

__ffsdi2:
    testq %rdi, %rdi
    je .l656_0
    pushq %rax
    callq __ctzdi2
    incl %eax
    addq $8, %rsp
    retq
.l656_0:
    xorl %eax, %eax
    retq

__ffssi2:
    testl %edi, %edi
    je .l657_0
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l657_1:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l657_2
    xorl %ecx, %ecx
.l657_2:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l657_1
    movl $32, %eax
    subl %edx, %eax
    retq
.l657_0:
    xorl %eax, %eax
    retq

ffs:
    testl %edi, %edi
    je .l658_0
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l658_1:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l658_2
    xorl %ecx, %ecx
.l658_2:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l658_1
    movl $32, %eax
    subl %edx, %eax
    retq
.l658_0:
    xorl %eax, %eax
    retq

ffsll:
    testq %rdi, %rdi
    je .l659_0
    pushq %rax
    callq __ctzdi2
    incl %eax
    addq $8, %rsp
    retq
.l659_0:
    xorl %eax, %eax
    retq

ffsl:
    testq %rdi, %rdi
    je .l660_0
    pushq %rax
    callq __ctzdi2
    incl %eax
    addq $8, %rsp
    retq
.l660_0:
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
    je .l667_0
    cmpl $31, %ecx
    jne .l667_1
    movl %edi, %ecx
    shll $13, %ecx
    xorl %edx, %edx
    testl %edi, %edi
    setne %dl
    shll $22, %edx
    orl %ecx, %edx
    addl %edx, %eax
    addl $2139095040, %eax
    jmp .l667_2
.l667_0:
    cvtsi2ss %edi, %xmm0
    mulss .l667_3(%rip), %xmm0
    testl %eax, %eax
    je .l667_4
    xorps .l667_5(%rip), %xmm0
    retq
.l667_1:
    shll $23, %ecx
    shll $13, %edi
    orl %ecx, %edi
    addl %edi, %eax
    addl $939524096, %eax
.l667_2:
    movd %eax, %xmm0
.l667_4:
    retq
    .section .rodata
    .balign 4
.l667_3:
    .long 0x33800000
    .balign 16
.l667_5:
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
    jne .l668_0
    movl %esi, %ecx
    shll %cl, %eax
    testq %rdi, %rdi
    je .l668_1
    movb $52, %cl
    subb %sil, %cl
    decb %sil
    shrq %cl, %rdi
    btsl %esi, %edi
    jmp .l668_2
.l668_0:
    movl %eax, %r9d
    sarl %r9d
    addl %r9d, %r8d
    addl $-1023, %r8d
    cmpl %eax, %r8d
    jge .l668_3
    addq %rcx, %rdi
    incq %rdi
    testl %r8d, %r8d
    jle .l668_4
    movl $52, %eax
    subl %esi, %eax
    jmp .l668_5
.l668_3:
    movl %esi, %ecx
    shll %cl, %eax
    orl %eax, %edx
    movl %edx, %eax
    retq
.l668_1:
    xorl %edi, %edi
.l668_2:
    orl %edx, %edi
    orl %edi, %eax
    retq
.l668_4:
    addl %esi, %r8d
    movl $53, %ecx
    subl %r8d, %ecx
    cmpl $54, %ecx
    movl $54, %eax
    cmovll %ecx, %eax
    xorl %r8d, %r8d
.l668_5:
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
    ja .l668_6
    sete %al
    movl %edi, %ecx
    andb %al, %cl
    movzbl %cl, %eax
.l668_6:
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
    jp .l676_0
    movsd %xmm0, 8(%rsp)
    fldl 8(%rsp)
    fucomi %st(1), %st
    jne .l676_1
    jnp .l676_2
.l676_1:
    movl %edi, %eax
    andl $1, %eax
    jne .l676_2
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
    jmp .l676_3
.l676_2:
    fstp %st(1)
.l676_0:
    fstp %st(0)
.l676_3:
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
    je .l688_0
    cmpl $32767, %esi
    jl .l688_1
    movabsq $9223090561878065152, %rax
    orq %rax, %rdi
.l688_0:
    xorl %edx, %edx
    movq %rdi, %rcx
    jmp .l688_2
.l688_1:
    testl %esi, %esi
    jle .l688_3
    movl %esi, %r9d
    jmp .l688_4
.l688_3:
    movl $1, %r8d
    subl %esi, %r8d
    movl $128, %ecx
    cmpl %ecx, %r8d
    cmovgel %ecx, %r8d
    xorl %r9d, %r9d
    cmpl $127, %r8d
    jbe .l688_5
    movl $1, %eax
    xorl %edx, %edx
    jmp .l688_4
.l688_5:
    cmpl $-63, %esi
    jg .l688_6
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
    jmp .l688_7
.l688_6:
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
.l688_7:
    movq %rcx, %rax
.l688_4:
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
    ja .l688_8
    cmpl $16384, %eax
    jne .l688_9
    movl %edx, %eax
    andl $1, %eax
    je .l688_9
.l688_8:
    addq $1, %rdx
    adcq $0, %rcx
.l688_9:
    orq %rdi, %rcx
.l688_2:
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
    je .l689_0
    cmpq %rcx, %r8
    je .l689_0
    leaq (%rdi,%rdi), %rbx
    orq %rsi, %rbx
    jne .l689_1
    leaq (%rdx,%rdx), %rcx
    orq %rax, %rcx
    je .l689_2
.l689_1:
    movabsq $-9223372036854775808, %r11
    movabsq $281474976710655, %r10
    movq %rdi, %r14
    shrq $48, %r14
    movq %rdi, %r9
    andl $32767, %r14d
    je .l689_3
    shldq $15, %rsi, %r9
    orq %r11, %r9
    movq %rsi, %r15
    shlq $15, %r15
    jmp .l689_4
.l689_0:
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
    ja .l689_5
    andb %bl, %r11b
    jne .l689_5
    testb %bpl, %bpl
    je .l689_6
    cmpq %rcx, %r10
    sete %r8b
    testq %rax, %rax
    setne %r9b
    cmpq %rcx, %r10
    ja .l689_7
    andb %r9b, %r8b
    je .l689_8
.l689_7:
    btsq $47, %rdx
    movq %rax, -96(%rsp)
    movq %rdx, -88(%rsp)
    movaps -96(%rsp), %xmm0
    jmp .l689_9
.l689_5:
    testb %bpl, %bpl
    je .l689_8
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
    jmp .l689_9
.l689_8:
    btsq $47, %rdi
    movq %rsi, -112(%rsp)
    movq %rdi, -104(%rsp)
    movaps -112(%rsp), %xmm0
    jmp .l689_9
.l689_3:
    andq %r10, %r9
    movq %r9, %rcx
    orq %rsi, %rcx
    je .l689_10
    xorl %r8d, %r8d
    movl $32, %ebp
    testq %r9, %r9
    je .l689_11
    movq %r9, %r14
.l689_12:
    movl %ebp, %ecx
    negb %cl
    movq %r14, %r15
    shrq %cl, %r15
    movl %ebp, %ecx
    testq %r15, %r15
    je .l689_13
    xorl %ecx, %ecx
.l689_13:
    shlq %cl, %r14
    addl %ecx, %r8d
    movl %ebp, %ecx
    shrl %ecx
    cmpl $2, %ebp
    movl %ecx, %ebp
    jae .l689_12
    xorl %ecx, %ecx
    testq %r14, %r14
    sete %cl
    addl %ecx, %r8d
    jne .l689_14
    xorl %r8d, %r8d
    movq %rsi, %r15
    jmp .l689_15
.l689_6:
    cmpq %rcx, %r9
    jne .l689_16
    cmpq %rdx, %rdi
    je .l689_17
    cmpq %rcx, %r8
    jne .l689_17
    movaps .l689_18(%rip), %xmm0
    jmp .l689_9
.l689_2:
    andq %rdi, %rdx
    movq %rdx, -40(%rsp)
    movq $0, -48(%rsp)
    movaps -48(%rsp), %xmm0
    jmp .l689_9
.l689_16:
    movq %rdx, -56(%rsp)
    movq %rax, -64(%rsp)
    movaps -64(%rsp), %xmm0
    jmp .l689_9
.l689_10:
    xorl %r14d, %r14d
    movq %rsi, %r15
    jmp .l689_4
.l689_11:
    movq %rsi, %r14
.l689_19:
    movl %ebp, %ecx
    negb %cl
    movq %r14, %r15
    shrq %cl, %r15
    movl %ebp, %ecx
    testq %r15, %r15
    je .l689_20
    xorl %ecx, %ecx
.l689_20:
    shlq %cl, %r14
    addl %ecx, %r8d
    movl %ebp, %ecx
    shrl %ecx
    cmpl $1, %ebp
    movl %ecx, %ebp
    ja .l689_19
    cmpq $1, %r14
    adcl $64, %r8d
.l689_14:
    cmpl $64, %r8d
    jl .l689_21
    movq %rsi, %r9
    movl %r8d, %ecx
    shlq %cl, %r9
    xorl %r15d, %r15d
    jmp .l689_15
.l689_21:
    movl %r8d, %ecx
    shldq %cl, %rsi, %r9
    movq %rsi, %r15
    shlq %cl, %r15
.l689_15:
    movl $16, %r14d
    subl %r8d, %r14d
.l689_4:
    movq %rdx, %rcx
    shrq $48, %rcx
    andl $32767, %ecx
    je .l689_22
    movq %rdx, %r10
    shldq $15, %rax, %r10
    orq %r11, %r10
    movq %rax, %r12
    shlq $15, %r12
    jmp .l689_23
.l689_22:
    andq %rdx, %r10
    movq %r10, %rcx
    orq %rax, %rcx
    je .l689_24
    xorl %r8d, %r8d
    movl $32, %ebp
    testq %r10, %r10
    je .l689_25
    movq %r10, %r12
.l689_26:
    movl %ebp, %ecx
    negb %cl
    movq %r12, %r13
    shrq %cl, %r13
    movl %ebp, %ecx
    testq %r13, %r13
    je .l689_27
    xorl %ecx, %ecx
.l689_27:
    shlq %cl, %r12
    addl %ecx, %r8d
    movl %ebp, %ecx
    shrl %ecx
    cmpl $2, %ebp
    movl %ecx, %ebp
    jae .l689_26
    xorl %ecx, %ecx
    testq %r12, %r12
    sete %cl
    addl %ecx, %r8d
    jne .l689_28
    xorl %r8d, %r8d
    movq %rax, %r12
    jmp .l689_29
.l689_24:
    xorl %ecx, %ecx
    movq %rax, %r12
    jmp .l689_23
.l689_25:
    movq %rax, %r12
.l689_30:
    movl %ebp, %ecx
    negb %cl
    movq %r12, %r13
    shrq %cl, %r13
    movl %ebp, %ecx
    testq %r13, %r13
    je .l689_31
    xorl %ecx, %ecx
.l689_31:
    shlq %cl, %r12
    addl %ecx, %r8d
    movl %ebp, %ecx
    shrl %ecx
    cmpl $1, %ebp
    movl %ecx, %ebp
    ja .l689_30
    cmpq $1, %r12
    adcl $64, %r8d
.l689_28:
    cmpl $64, %r8d
    jl .l689_32
    movq %rax, %r10
    movl %r8d, %ecx
    shlq %cl, %r10
    xorl %r12d, %r12d
    jmp .l689_29
.l689_32:
    movl %r8d, %ecx
    shldq %cl, %rax, %r10
    movq %rax, %r12
    shlq %cl, %r12
.l689_29:
    movl $16, %ecx
    subl %r8d, %ecx
.l689_23:
    testq %rbx, %rbx
    je .l689_33
    leaq (%rdx,%rdx), %r8
    orq %rax, %r8
    je .l689_34
    andq %r11, %rdi
    andq %r11, %rdx
    cmpl %ecx, %r14d
    jge .l689_35
.l689_36:
    movq %rdx, %rax
    movl %ecx, %esi
    movq %r10, %r11
    movq %r12, %r8
    jmp .l689_37
.l689_33:
    movq %rdx, -24(%rsp)
    movq %rax, -32(%rsp)
    movaps -32(%rsp), %xmm0
    jmp .l689_9
.l689_34:
    movq %rdi, -8(%rsp)
    movq %rsi, -16(%rsp)
    movaps -16(%rsp), %xmm0
    jmp .l689_9
.l689_35:
    jne .l689_38
    xorl %eax, %eax
    cmpq %r12, %r15
    setae %al
    xorl %esi, %esi
    cmpq %r10, %r9
    setae %sil
    cmovel %eax, %esi
    testb %sil, %sil
    je .l689_36
    movq %rdi, %rax
    movl %r14d, %esi
    movq %r9, %r11
    movq %r15, %r8
    movq %r12, %r15
    movq %r10, %r9
    jmp .l689_39
.l689_38:
    movq %rdi, %rax
    movl %r14d, %esi
    movq %r9, %r11
    movq %r15, %r8
    movq %r12, %r15
    movq %r10, %r9
    movl %ecx, %r14d
.l689_39:
    movq %rdx, %rdi
.l689_37:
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
    je .l689_40
    cmpl $128, %ebp
    jl .l689_41
    xorl %ecx, %ecx
    orq %rdx, %r8
    setne %cl
    jmp .l689_42
.l689_41:
    cmpl $64, %ebp
    jl .l689_43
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
.l689_42:
    xorl %edx, %edx
    jmp .l689_44
.l689_17:
    movq %rdi, -72(%rsp)
    movq %rsi, -80(%rsp)
    movaps -80(%rsp), %xmm0
    jmp .l689_9
.l689_43:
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
.l689_44:
    movq %rcx, %r8
.l689_40:
    shrq $2, %r11
    orq %rbx, %r10
    cmpq %rdi, %rax
    jne .l689_45
    addq %r10, %r8
    adcq %r11, %rdx
    jmp .l689_46
.l689_45:
    subq %r8, %r10
    sbbq %rdx, %r11
    movq %r11, %rdx
    movq %r10, %r8
.l689_46:
    movq %r8, %rcx
    orq %rdx, %rcx
    je .l689_47
    addl $2, %esi
    xorl %edi, %edi
    movl $32, %r9d
    testq %rdx, %rdx
    je .l689_48
    movq %rdx, %r10
.l689_49:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l689_50
    xorl %ecx, %ecx
.l689_50:
    shlq %cl, %r10
    addl %ecx, %edi
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l689_49
    cmpq $1, %r10
    adcl $0, %edi
    subl %edi, %esi
    testl %edi, %edi
    jne .l689_51
    jmp .l689_52
.l689_47:
    xorps %xmm0, %xmm0
.l689_9:
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l689_48:
    movq %r8, %r10
.l689_53:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l689_54
    xorl %ecx, %ecx
.l689_54:
    shlq %cl, %r10
    addl %ecx, %edi
    movl %r9d, %ecx
    shrl %ecx
    cmpl $1, %r9d
    movl %ecx, %r9d
    ja .l689_53
    cmpq $1, %r10
    adcl $64, %edi
    subl %edi, %esi
.l689_51:
    cmpl $64, %edi
    jl .l689_55
    movl %edi, %ecx
    shlq %cl, %r8
    movq %r8, %rdx
    xorl %r8d, %r8d
    jmp .l689_52
.l689_55:
    movl %edi, %ecx
    shldq %cl, %r8, %rdx
    shlq %cl, %r8
.l689_52:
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
.l689_18:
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
    je .l692_0
    movq %r9, %rcx
    andq %rax, %rcx
    cmpq %rax, %rcx
    je .l692_0
    leaq (%r11,%r11), %rax
    orq %rdi, %rax
    je .l692_1
    leaq (%r9,%r9), %rax
    orq %r10, %rax
    je .l692_1
    movabsq $281474976710655, %r14
    movq %r11, %rcx
    shrq $48, %rcx
    andl $32767, %ecx
    je .l692_2
    shldq $15, %rdi, %r11
    orq %rdx, %r11
    shlq $15, %rdi
    jmp .l692_3
.l692_0:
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
    ja .l692_4
    andb %cl, %sil
    jne .l692_4
    testb %r8b, %r8b
    je .l692_5
    cmpq %rax, %rdx
    sete %cl
    testq %r10, %r10
    setne %sil
    cmpq %rax, %rdx
    ja .l692_6
    andb %cl, %sil
    je .l692_7
.l692_6:
    btsq $47, %r9
    movq %r10, -48(%rsp)
    movq %r9, -40(%rsp)
    movaps -48(%rsp), %xmm0
    jmp .l692_8
.l692_1:
    movq %r15, -8(%rsp)
    movq $0, -16(%rsp)
    movaps -16(%rsp), %xmm0
    jmp .l692_8
.l692_4:
    testb %r8b, %r8b
    je .l692_7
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
    jmp .l692_8
.l692_7:
    btsq $47, %r11
    movq %rdi, -64(%rsp)
    movq %r11, -56(%rsp)
    movaps -64(%rsp), %xmm0
    jmp .l692_8
.l692_5:
    addq %r11, %r11
    movaps .l692_9(%rip), %xmm0
    orq %rdi, %r11
    je .l692_8
    addq %r9, %r9
    orq %r10, %r9
    je .l692_8
    orq %rax, %r15
    movq %r15, -24(%rsp)
    movq $0, -32(%rsp)
    movaps -32(%rsp), %xmm0
    jmp .l692_8
.l692_2:
    andq %r14, %r11
    movq %r11, %rax
    orq %rdi, %rax
    je .l692_10
    xorl %eax, %eax
    testq %r11, %r11
    je .l692_11
    movl $32, %ebx
    movq %r11, %rsi
.l692_12:
    movl %ebx, %ecx
    negb %cl
    movq %rsi, %r8
    shrq %cl, %r8
    movl %ebx, %ecx
    testq %r8, %r8
    je .l692_13
    xorl %ecx, %ecx
.l692_13:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %ebx, %ecx
    shrl %ecx
    cmpl $2, %ebx
    movl %ecx, %ebx
    jae .l692_12
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %eax
    jne .l692_14
    xorl %eax, %eax
    jmp .l692_15
.l692_10:
    xorl %ecx, %ecx
    jmp .l692_3
.l692_11:
    movl $32, %esi
    movq %rdi, %rbx
.l692_16:
    movl %esi, %ecx
    negb %cl
    movq %rbx, %r8
    shrq %cl, %r8
    movl %esi, %ecx
    testq %r8, %r8
    je .l692_17
    xorl %ecx, %ecx
.l692_17:
    shlq %cl, %rbx
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l692_16
    cmpq $1, %rbx
    adcl $64, %eax
.l692_14:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l692_18
    shlq %cl, %rdi
    movq %rdi, %r11
    xorl %edi, %edi
    jmp .l692_15
.l692_18:
    shldq %cl, %rdi, %r11
    shlq %cl, %rdi
.l692_15:
    movl $16, %ecx
    subl %eax, %ecx
.l692_3:
    movq %r9, %rax
    shrq $48, %rax
    andl $32767, %eax
    movq %r15, -112(%rsp)
    movq %rcx, -120(%rsp)
    je .l692_19
    movq %rax, -128(%rsp)
    shldq $15, %r10, %r9
    orq %rdx, %r9
    shlq $15, %r10
    jmp .l692_20
.l692_19:
    andq %r14, %r9
    movq %r9, %rax
    orq %r10, %rax
    je .l692_21
    xorl %eax, %eax
    testq %r9, %r9
    je .l692_22
    movl $32, %esi
    movq %r9, %rdx
.l692_23:
    movl %esi, %ecx
    negb %cl
    movq %rdx, %r8
    shrq %cl, %r8
    movl %esi, %ecx
    testq %r8, %r8
    je .l692_24
    xorl %ecx, %ecx
.l692_24:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $2, %esi
    movl %ecx, %esi
    jae .l692_23
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l692_25
    xorl %eax, %eax
    jmp .l692_26
.l692_21:
    xorl %eax, %eax
    movq %rax, -128(%rsp)
    jmp .l692_20
.l692_22:
    movl $32, %edx
    movq %r10, %rsi
.l692_27:
    movl %edx, %ecx
    negb %cl
    movq %rsi, %r8
    shrq %cl, %r8
    movl %edx, %ecx
    testq %r8, %r8
    je .l692_28
    xorl %ecx, %ecx
.l692_28:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l692_27
    cmpq $1, %rsi
    adcl $64, %eax
.l692_25:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l692_29
    shlq %cl, %r10
    movq %r10, %r9
    xorl %r10d, %r10d
    jmp .l692_26
.l692_29:
    shldq %cl, %r10, %r9
    shlq %cl, %r10
.l692_26:
    movl $16, %ecx
    subl %eax, %ecx
    movq %rcx, -128(%rsp)
.l692_20:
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
    je .l692_30
    testq %rdx, %rdx
    movq -112(%rsp), %rdi
    je .l692_31
    xorl %r8d, %r8d
    movl $32, %esi
    movq %rdx, %r9
.l692_32:
    movl %esi, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %esi, %ecx
    testq %r10, %r10
    je .l692_33
    xorl %ecx, %ecx
.l692_33:
    shlq %cl, %r9
    addl %ecx, %r8d
    movl %esi, %ecx
    shrl %ecx
    cmpl $2, %esi
    movl %ecx, %esi
    jae .l692_32
    cmpq $1, %r9
    adcl $0, %r8d
    movq -120(%rsp), %rsi
    addl -128(%rsp), %esi
    subl %r8d, %esi
    addl $-16382, %esi
    testl %r8d, %r8d
    jne .l692_34
    jmp .l692_35
.l692_30:
    movq -112(%rsp), %rax
    movq %rax, 8(%rsp)
    movq $0, (%rsp)
    movaps (%rsp), %xmm0
.l692_8:
    addq $56, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l692_31:
    xorl %r8d, %r8d
    movl $32, %esi
    movq %rax, %r9
.l692_36:
    movl %esi, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %esi, %ecx
    testq %r10, %r10
    je .l692_37
    xorl %ecx, %ecx
.l692_37:
    shlq %cl, %r9
    addl %ecx, %r8d
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l692_36
    cmpq $1, %r9
    adcl $64, %r8d
    movq -120(%rsp), %rsi
    addl -128(%rsp), %esi
    subl %r8d, %esi
    addl $-16382, %esi
.l692_34:
    cmpl $64, %r8d
    jl .l692_38
    movl %r8d, %ecx
    shlq %cl, %rax
    movq %rax, %rdx
    xorl %eax, %eax
    jmp .l692_35
.l692_38:
    movl %r8d, %ecx
    shldq %cl, %rax, %rdx
    shlq %cl, %rax
.l692_35:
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
.l692_9:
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
    je .l693_0
    movq %r10, %rsi
    andq %rax, %rsi
    cmpq %rax, %rsi
    je .l693_0
    leaq (%r10,%r10), %rsi
    leaq (%rdx,%rdx), %rcx
    orq %r8, %rcx
    orq %r9, %rsi
    je .l693_1
    testq %rcx, %rcx
    je .l693_2
    movabsq $281474976710655, %rbx
    movq %rdx, %rsi
    shrq $48, %rsi
    andl $32767, %esi
    je .l693_3
    shldq $15, %r8, %rdx
    orq %r11, %rdx
    shlq $15, %r8
    jmp .l693_4
.l693_0:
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
    ja .l693_5
    andb %sil, %bl
    jne .l693_5
    testb %bpl, %bpl
    je .l693_6
    cmpq %rax, %r11
    sete %cl
    testq %r9, %r9
    setne %sil
    cmpq %rax, %r11
    ja .l693_7
    andb %cl, %sil
    je .l693_8
.l693_7:
    btsq $47, %r10
    movq %r9, -96(%rsp)
    movq %r10, -88(%rsp)
    movaps -96(%rsp), %xmm0
    jmp .l693_9
.l693_5:
    testb %bpl, %bpl
    je .l693_8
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
    jmp .l693_9
.l693_8:
    btsq $47, %rdx
    movq %r8, -112(%rsp)
    movq %rdx, -104(%rsp)
    movaps -112(%rsp), %xmm0
    jmp .l693_9
.l693_1:
    testq %rcx, %rcx
    je .l693_10
    orq %rax, %rdi
    movq %rdi, -56(%rsp)
    movq $0, -64(%rsp)
    movaps -64(%rsp), %xmm0
    jmp .l693_9
.l693_6:
    andq %r10, %rdx
    notq %rdx
    testq %rdx, %rax
    jne .l693_11
.l693_10:
    movaps .l693_12(%rip), %xmm0
    jmp .l693_9
.l693_2:
    movq %rdi, -40(%rsp)
    movq $0, -48(%rsp)
    movaps -48(%rsp), %xmm0
    jmp .l693_9
.l693_3:
    andq %rbx, %rdx
    movq %rdx, %rax
    orq %r8, %rax
    je .l693_13
    xorl %eax, %eax
    testq %rdx, %rdx
    je .l693_14
    movl $32, %ebp
    movq %rdx, %rsi
.l693_15:
    movl %ebp, %ecx
    negb %cl
    movq %rsi, %r14
    shrq %cl, %r14
    movl %ebp, %ecx
    testq %r14, %r14
    je .l693_16
    xorl %ecx, %ecx
.l693_16:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %ebp, %ecx
    shrl %ecx
    cmpl $2, %ebp
    movl %ecx, %ebp
    jae .l693_15
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %eax
    jne .l693_17
    xorl %eax, %eax
    jmp .l693_18
.l693_11:
    movq %rdi, %rdx
    orq %rax, %rdx
    cmpq %rax, %rcx
    cmovneq %rdi, %rdx
    movq %rdx, -72(%rsp)
    movq $0, -80(%rsp)
    movaps -80(%rsp), %xmm0
.l693_9:
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    popq %rbp
    retq
.l693_13:
    xorl %esi, %esi
    jmp .l693_4
.l693_14:
    movl $32, %esi
    movq %r8, %r14
.l693_19:
    movl %esi, %ecx
    negb %cl
    movq %r14, %r15
    shrq %cl, %r15
    movl %esi, %ecx
    testq %r15, %r15
    je .l693_20
    xorl %ecx, %ecx
.l693_20:
    shlq %cl, %r14
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l693_19
    cmpq $1, %r14
    adcl $64, %eax
.l693_17:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l693_21
    shlq %cl, %r8
    movq %r8, %rdx
    xorl %r8d, %r8d
    jmp .l693_18
.l693_21:
    shldq %cl, %r8, %rdx
    shlq %cl, %r8
.l693_18:
    movl $16, %esi
    subl %eax, %esi
.l693_4:
    movq %r10, %rcx
    shrq $48, %rcx
    andl $32767, %ecx
    je .l693_22
    shldq $15, %r9, %r10
    orq %r11, %r10
    shlq $15, %r9
    jmp .l693_23
.l693_22:
    andq %rbx, %r10
    movq %r10, %rax
    orq %r9, %rax
    je .l693_24
    xorl %eax, %eax
    testq %r10, %r10
    je .l693_25
    movl $32, %ebx
    movq %r10, %r11
.l693_26:
    movl %ebx, %ecx
    negb %cl
    movq %r11, %r14
    shrq %cl, %r14
    movl %ebx, %ecx
    testq %r14, %r14
    je .l693_27
    xorl %ecx, %ecx
.l693_27:
    shlq %cl, %r11
    addl %ecx, %eax
    movl %ebx, %ecx
    shrl %ecx
    cmpl $2, %ebx
    movl %ecx, %ebx
    jae .l693_26
    xorl %ecx, %ecx
    testq %r11, %r11
    sete %cl
    addl %ecx, %eax
    jne .l693_28
    xorl %eax, %eax
    jmp .l693_29
.l693_24:
    xorl %ecx, %ecx
    jmp .l693_23
.l693_25:
    movl $32, %r11d
    movq %r9, %rbx
.l693_30:
    movl %r11d, %ecx
    negb %cl
    movq %rbx, %r14
    shrq %cl, %r14
    movl %r11d, %ecx
    testq %r14, %r14
    je .l693_31
    xorl %ecx, %ecx
.l693_31:
    shlq %cl, %rbx
    addl %ecx, %eax
    movl %r11d, %ecx
    shrl %ecx
    cmpl $1, %r11d
    movl %ecx, %r11d
    ja .l693_30
    cmpq $1, %rbx
    adcl $64, %eax
.l693_28:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l693_32
    shlq %cl, %r9
    movq %r9, %r10
    xorl %r9d, %r9d
    jmp .l693_29
.l693_32:
    shldq %cl, %r9, %r10
    shlq %cl, %r9
.l693_29:
    movl $16, %ecx
    subl %eax, %ecx
.l693_23:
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
    je .l693_33
    addl $16383, %esi
    jmp .l693_34
.l693_33:
    andq $-2, %rdx
    shrq $63, %rcx
    orq %rdx, %rcx
    addq %r8, %r8
    addl $16382, %esi
    movq %rcx, %rax
.l693_34:
    movl $128, %r10d
    xorl %edx, %edx
    xorl %ecx, %ecx
.l693_35:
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
    jne .l693_36
    subq %r9, %r8
    sbbq %r11, %rax
    cmpq $64, %r10
    jb .l693_37
    addb $-65, %bl
    btsq %rbx, %rdx
    jmp .l693_36
.l693_37:
    btsq %r10, %rcx
.l693_36:
    shldq $1, %r8, %rax
    addq %r8, %r8
    cmpq $12, %r10
    ja .l693_35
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
.l693_12:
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
    ja .l695_0
    andb %sil, %dil
    jne .l695_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l695_0
    andb %r9b, %r10b
    jne .l695_0
    leaq (%rdx,%rdx), %r8
    orq %rcx, %r8
    jne .l695_1
    leaq (%rsi,%rsi), %r8
    orq %rdi, %r8
    je .l695_2
.l695_1:
    xorq %rdx, %rsi
    js .l695_0
    xorq %rdi, %rcx
    xorl %eax, %eax
    orq %rsi, %rcx
    setne %al
.l695_0:
    retq
.l695_2:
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
    ja .l696_0
    andb %sil, %dil
    jne .l696_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l696_0
    andb %r9b, %r10b
    jne .l696_0
    leaq (%rdx,%rdx), %r8
    orq %rcx, %r8
    jne .l696_1
    leaq (%rsi,%rsi), %r8
    orq %rdi, %r8
    je .l696_2
.l696_1:
    xorq %rdx, %rsi
    js .l696_0
    xorq %rdi, %rcx
    xorl %eax, %eax
    orq %rsi, %rcx
    setne %al
.l696_0:
    retq
.l696_2:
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
    ja .l697_0
    andb %sil, %dil
    jne .l697_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l697_0
    andb %r9b, %r10b
    jne .l697_0
    leaq (%rcx,%rcx), %rax
    orq %rdx, %rax
    jne .l697_1
    leaq (%rsi,%rsi), %rax
    orq %rdi, %rax
    je .l697_2
.l697_1:
    movq %rsi, %rax
    xorq %rcx, %rax
    js .l697_3
    cmpq %rdi, %rdx
    jne .l697_4
    cmpq %rsi, %rcx
    jne .l697_4
.l697_2:
    xorl %eax, %eax
    jmp .l697_0
.l697_3:
    xorl %edx, %edx
    testq %rcx, %rcx
    setns %dl
    shlq $33, %rdx
    movabsq $-4294967296, %rax
    addq %rdx, %rax
    jmp .l697_0
.l697_4:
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
.l697_0:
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
    ja .l698_0
    andb %sil, %dil
    jne .l698_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l698_0
    andb %r9b, %r10b
    jne .l698_0
    leaq (%rcx,%rcx), %rax
    orq %rdx, %rax
    jne .l698_1
    leaq (%rsi,%rsi), %rax
    orq %rdi, %rax
    je .l698_2
.l698_1:
    movq %rsi, %rax
    xorq %rcx, %rax
    js .l698_3
    cmpq %rdi, %rdx
    jne .l698_4
    cmpq %rsi, %rcx
    jne .l698_4
.l698_2:
    xorl %eax, %eax
    jmp .l698_0
.l698_3:
    xorl %edx, %edx
    testq %rcx, %rcx
    setns %dl
    shlq $33, %rdx
    movabsq $-4294967296, %rax
    addq %rdx, %rax
    jmp .l698_0
.l698_4:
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
.l698_0:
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
    ja .l699_0
    andb %sil, %dil
    jne .l699_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l699_0
    andb %r9b, %r10b
    jne .l699_0
    leaq (%rcx,%rcx), %r8
    orq %rdx, %r8
    jne .l699_1
    leaq (%rsi,%rsi), %r8
    orq %rdi, %r8
    je .l699_2
.l699_1:
    movq %rsi, %r8
    xorq %rcx, %r8
    js .l699_3
    cmpq %rdi, %rdx
    jne .l699_4
    cmpq %rsi, %rcx
    jne .l699_4
.l699_2:
    xorl %eax, %eax
    jmp .l699_0
.l699_3:
    testq %rcx, %rcx
    movabsq $4294967296, %rcx
    cmovnsq %rcx, %rax
    jmp .l699_0
.l699_4:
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
.l699_0:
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
    ja .l700_0
    andb %sil, %dil
    jne .l700_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l700_0
    andb %r9b, %r10b
    jne .l700_0
    leaq (%rcx,%rcx), %r8
    orq %rdx, %r8
    jne .l700_1
    leaq (%rsi,%rsi), %r8
    orq %rdi, %r8
    je .l700_2
.l700_1:
    movq %rsi, %r8
    xorq %rcx, %r8
    js .l700_3
    cmpq %rdi, %rdx
    jne .l700_4
    cmpq %rsi, %rcx
    jne .l700_4
.l700_2:
    xorl %eax, %eax
    jmp .l700_0
.l700_3:
    testq %rcx, %rcx
    movabsq $4294967296, %rcx
    cmovnsq %rcx, %rax
    jmp .l700_0
.l700_4:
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
.l700_0:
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
    je .l702_0
    cmpl $2047, %ecx
    jne .l702_1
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
.l702_0:
    testq %rdx, %rdx
    je .l702_2
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %r8
.l702_3:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l702_4
    xorl %ecx, %ecx
.l702_4:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l702_3
    cmpq $1, %r8
    adcl $0, %eax
    movl $15372, %esi
    subl %eax, %esi
    testl %eax, %eax
    je .l702_5
    cmpl $63, %eax
    jbe .l702_6
    xorl %edx, %edx
    jmp .l702_5
.l702_1:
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
.l702_2:
    movq %rdi, -16(%rsp)
    movq $0, -24(%rsp)
    movaps -24(%rsp), %xmm0
    retq
.l702_6:
    movl %eax, %ecx
    shlq %cl, %rdx
.l702_5:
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
    je .l703_0
    movzbl %al, %ecx
    cmpl $255, %ecx
    jne .l703_1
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
.l703_0:
    testq %rdx, %rdx
    je .l703_2
    shlq $32, %rdx
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %r8
.l703_3:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l703_4
    xorl %ecx, %ecx
.l703_4:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l703_3
    cmpq $1, %r8
    adcl $0, %eax
    movl $16265, %esi
    subl %eax, %esi
    testl %eax, %eax
    je .l703_5
    cmpl $63, %eax
    jbe .l703_6
    xorl %edx, %edx
    jmp .l703_5
.l703_1:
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
.l703_2:
    movq %rdi, -16(%rsp)
    movq $0, -24(%rsp)
    movaps -24(%rsp), %xmm0
    retq
.l703_6:
    movl %eax, %ecx
    shlq %cl, %rdx
.l703_5:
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
    ja .l704_0
    andb %cl, %dl
    jne .l704_0
    movabsq $9218868437227405312, %r8
    movq %rsi, %rcx
    notq %rcx
    testq %rcx, %rax
    je .l704_1
    movq %rsi, %rdx
    shrq $48, %rdx
    andl $32767, %edx
    je .l704_2
    movq %rsi, %r10
    shldq $15, %r9, %r10
    orq %rdi, %r10
    shlq $15, %r9
    jmp .l704_3
.l704_0:
    shrdq $48, %rsi, %r9
    shrq $12, %r9
    movabsq $9221120237041090560, %r8
    orq %r9, %r8
.l704_1:
    andq %rdi, %rsi
    orq %r8, %rsi
    movq %rsi, %xmm0
    popq %rbx
    retq
.l704_2:
    movabsq $281474976710655, %r10
    andq %rsi, %r10
    movq %r10, %rax
    orq %r9, %rax
    je .l704_4
    xorl %eax, %eax
    testq %r10, %r10
    je .l704_5
    movl $32, %r11d
    movq %r10, %rdx
.l704_6:
    movl %r11d, %ecx
    negb %cl
    movq %rdx, %rbx
    shrq %cl, %rbx
    movl %r11d, %ecx
    testq %rbx, %rbx
    je .l704_7
    xorl %ecx, %ecx
.l704_7:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %r11d, %ecx
    shrl %ecx
    cmpl $2, %r11d
    movl %ecx, %r11d
    jae .l704_6
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l704_8
    xorl %eax, %eax
    jmp .l704_9
.l704_4:
    xorl %eax, %eax
    testq %r9, %r9
    setne %al
    movl $1, %r8d
    orq %rax, %r10
    jne .l704_10
    jmp .l704_11
.l704_5:
    movl $32, %edx
    movq %r9, %r11
.l704_12:
    movl %edx, %ecx
    negb %cl
    movq %r11, %rbx
    shrq %cl, %rbx
    movl %edx, %ecx
    testq %rbx, %rbx
    je .l704_13
    xorl %ecx, %ecx
.l704_13:
    shlq %cl, %r11
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l704_12
    cmpq $1, %r11
    adcl $64, %eax
.l704_8:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l704_14
    shlq %cl, %r9
    movq %r9, %r10
    xorl %r9d, %r9d
    jmp .l704_9
.l704_14:
    shldq %cl, %r9, %r10
    shlq %cl, %r9
.l704_9:
    movl $16, %edx
    subl %eax, %edx
.l704_3:
    xorl %eax, %eax
    testq %r9, %r9
    setne %al
    orq %r10, %rax
    je .l704_11
    cmpl $17406, %edx
    jg .l704_1
    cmpl $15360, %edx
    jg .l704_15
    movl $1, %r8d
    cmpl $15298, %edx
    jl .l704_10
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
.l704_10:
    movq %r8, %rcx
    shrq $11, %rcx
    movq %r8, %rax
    jmp .l704_16
.l704_11:
    xorl %r8d, %r8d
    jmp .l704_1
.l704_15:
    addl $1024, %edx
    shrq $11, %r10
    shlq $52, %rdx
    movabsq $-4503599627370496, %rcx
    addq %r10, %rcx
    addq %rdx, %rcx
.l704_16:
    andl $2047, %eax
    movl $1, %r8d
    cmpq $1024, %rax
    ja .l704_17
    cmpl $1024, %eax
    sete %al
    movl %ecx, %edx
    andb %al, %dl
    movzbl %dl, %r8d
.l704_17:
    addq %rcx, %r8
    jmp .l704_1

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
    ja .l705_0
    andb %cl, %dl
    jne .l705_0
    movq %rsi, %rcx
    notq %rcx
    movl $2139095040, %edi
    testq %rcx, %rax
    je .l705_1
    movq %rsi, %rdx
    shrq $48, %rdx
    andl $32767, %edx
    je .l705_2
    movq %rsi, %rax
    shldq $15, %r8, %rax
    movabsq $9223372036854775807, %r9
    incq %r9
    orq %rax, %r9
    shlq $15, %r8
    jmp .l705_3
.l705_0:
    movq %rsi, %rdi
    shrq $25, %rdi
    andl $4194303, %edi
    orq $2143289344, %rdi
.l705_1:
    shrq $32, %rsi
    andl $-2147483648, %esi
    orl %edi, %esi
    movd %esi, %xmm0
    retq
.l705_2:
    movabsq $281474976710655, %r9
    andq %rsi, %r9
    movq %r9, %rax
    orq %r8, %rax
    je .l705_4
    xorl %eax, %eax
    testq %r9, %r9
    je .l705_5
    movl $32, %r10d
    movq %r9, %rdx
.l705_6:
    movl %r10d, %ecx
    negb %cl
    movq %rdx, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l705_7
    xorl %ecx, %ecx
.l705_7:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l705_6
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l705_8
    xorl %eax, %eax
    jmp .l705_9
.l705_4:
    xorl %eax, %eax
    testq %r8, %r8
    setne %al
    movl $1, %edi
    orq %rax, %r9
    jne .l705_10
    jmp .l705_11
.l705_5:
    movl $32, %edx
    movq %r8, %r10
.l705_12:
    movl %edx, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %edx, %ecx
    testq %r11, %r11
    je .l705_13
    xorl %ecx, %ecx
.l705_13:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l705_12
    cmpq $1, %r10
    adcl $64, %eax
.l705_8:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l705_14
    shlq %cl, %r8
    movq %r8, %r9
    xorl %r8d, %r8d
    jmp .l705_9
.l705_14:
    shldq %cl, %r8, %r9
    shlq %cl, %r8
.l705_9:
    movl $16, %edx
    subl %eax, %edx
.l705_3:
    xorl %eax, %eax
    testq %r8, %r8
    setne %al
    orq %r9, %rax
    je .l705_11
    cmpl $16510, %edx
    jg .l705_1
    cmpl $16256, %edx
    jg .l705_15
    movl $1, %edi
    cmpl $16194, %edx
    jl .l705_10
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
.l705_10:
    movq %rdi, %rcx
    shrq $40, %rcx
    movq %rdi, %rax
    jmp .l705_16
.l705_11:
    xorl %edi, %edi
    jmp .l705_1
.l705_15:
    addl $-16256, %edx
    shrq $40, %r9
    movl %edx, %ecx
    shlq $23, %rcx
    addq %r9, %rcx
    addq $-8388608, %rcx
.l705_16:
    movabsq $549755813888, %rdx
    movabsq $1099511627775, %r8
    andq %rax, %r8
    movl $1, %edi
    cmpq %rdx, %r8
    ja .l705_17
    sete %al
    movl %ecx, %edx
    andb %al, %dl
    movzbl %dl, %edi
.l705_17:
    addq %rcx, %rdi
    jmp .l705_1

__floatunditf:
    testq %rdi, %rdi
    je .l706_0
    movq %rdi, %rdx
    xorl %eax, %eax
    movl $32, %esi
.l706_1:
    movl %esi, %ecx
    negb %cl
    movq %rdi, %r8
    shrq %cl, %r8
    movl %esi, %ecx
    testq %r8, %r8
    je .l706_2
    xorl %ecx, %ecx
.l706_2:
    shlq %cl, %rdi
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l706_1
    cmpq $1, %rdi
    adcl $0, %eax
    movl $16446, %esi
    subl %eax, %esi
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %edi, %edi
    xorl %ecx, %ecx
    jmp __lasm_quad_pack
.l706_0:
    xorps %xmm0, %xmm0
    retq

__floatditf:
    movq %rdi, %rdx
    negq %rdx
    cmovsq %rdi, %rdx
    jae .l707_0
    movabsq $-9223372036854775808, %rax
    andq %rax, %rdi
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %r8
.l707_1:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l707_2
    xorl %ecx, %ecx
.l707_2:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l707_1
    cmpq $1, %r8
    adcl $0, %eax
    movl $16446, %esi
    subl %eax, %esi
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %ecx, %ecx
    jmp __lasm_quad_pack
.l707_0:
    xorps %xmm0, %xmm0
    retq

__floatunsitf:
    testl %edi, %edi
    je .l708_0
    movl %edi, %edx
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %rdi
.l708_1:
    movl %esi, %ecx
    negb %cl
    movq %rdi, %r8
    shrq %cl, %r8
    movl %esi, %ecx
    testq %r8, %r8
    je .l708_2
    xorl %ecx, %ecx
.l708_2:
    shlq %cl, %rdi
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l708_1
    cmpq $1, %rdi
    adcl $0, %eax
    movl $16446, %esi
    subl %eax, %esi
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %edi, %edi
    xorl %ecx, %ecx
    jmp __lasm_quad_pack
.l708_0:
    xorps %xmm0, %xmm0
    retq

__floatsitf:
    movl %edi, %edx
    negl %edx
    cmovsl %edi, %edx
    jae .l709_0
    andl $-2147483648, %edi
    shlq $32, %rdi
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %r8
.l709_1:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l709_2
    xorl %ecx, %ecx
.l709_2:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l709_1
    cmpq $1, %r8
    adcl $0, %eax
    movl $16446, %esi
    subl %eax, %esi
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %ecx, %ecx
    jmp __lasm_quad_pack
.l709_0:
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
    je .l710_0
    shrdq $49, %rsi, %r8
    orq %rdx, %r8
    movq %r8, %rdi
    jmp .l710_1
.l710_0:
    movabsq $281474976710655, %rdi
    andq %rsi, %rdi
    movq %rdi, %rax
    orq %r8, %rax
    je .l710_2
    xorl %eax, %eax
    testq %rdi, %rdi
    je .l710_3
    movl $32, %r10d
    movq %rdi, %r9
.l710_4:
    movl %r10d, %ecx
    negb %cl
    movq %r9, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l710_5
    xorl %ecx, %ecx
.l710_5:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l710_4
    xorl %ecx, %ecx
    testq %r9, %r9
    sete %cl
    addl %ecx, %eax
    jne .l710_6
    xorl %eax, %eax
    jmp .l710_7
.l710_3:
    movl $32, %r9d
    movq %r8, %r10
.l710_8:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l710_9
    xorl %ecx, %ecx
.l710_9:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $1, %r9d
    movl %ecx, %r9d
    ja .l710_8
    cmpq $1, %r10
    adcl $64, %eax
.l710_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l710_10
    shlq %cl, %r8
    movq %r8, %rdi
    jmp .l710_7
.l710_10:
    shldq %cl, %r8, %rdi
.l710_7:
    movl $16, %r9d
    subl %eax, %r9d
.l710_1:
    cmpl $16383, %r9d
    jge .l710_11
.l710_2:
    xorl %eax, %eax
    retq
.l710_11:
    leal -16383(%r9), %eax
    cmpl $31, %eax
    jae .l710_12
    movb $62, %cl
    subb %r9b, %cl
    shrq %cl, %rdi
    movq %rdi, %rax
    negq %rax
    testq %rdx, %rsi
    cmoveq %rdi, %rax
    retq
.l710_12:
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
    je .l711_0
    shrdq $49, %rsi, %r8
    orq %rdx, %r8
    movq %r8, %rdi
    jmp .l711_1
.l711_0:
    movabsq $281474976710655, %rdi
    andq %rsi, %rdi
    movq %rdi, %rax
    orq %r8, %rax
    je .l711_2
    xorl %eax, %eax
    testq %rdi, %rdi
    je .l711_3
    movl $32, %r10d
    movq %rdi, %r9
.l711_4:
    movl %r10d, %ecx
    negb %cl
    movq %r9, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l711_5
    xorl %ecx, %ecx
.l711_5:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l711_4
    xorl %ecx, %ecx
    testq %r9, %r9
    sete %cl
    addl %ecx, %eax
    jne .l711_6
    xorl %eax, %eax
    jmp .l711_7
.l711_3:
    movl $32, %r9d
    movq %r8, %r10
.l711_8:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l711_9
    xorl %ecx, %ecx
.l711_9:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $1, %r9d
    movl %ecx, %r9d
    ja .l711_8
    cmpq $1, %r10
    adcl $64, %eax
.l711_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l711_10
    shlq %cl, %r8
    movq %r8, %rdi
    jmp .l711_7
.l711_10:
    shldq %cl, %r8, %rdi
.l711_7:
    movl $16, %r9d
    subl %eax, %r9d
.l711_1:
    cmpl $16383, %r9d
    jge .l711_11
.l711_2:
    xorl %eax, %eax
    retq
.l711_11:
    leal -16383(%r9), %eax
    cmpl $63, %eax
    jae .l711_12
    movb $62, %cl
    subb %r9b, %cl
    shrq %cl, %rdi
    movq %rdi, %rax
    negq %rax
    testq %rdx, %rsi
    cmoveq %rdi, %rax
    retq
.l711_12:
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
    je .l712_0
    shrdq $49, %rsi, %rdi
    btsq $63, %rdi
    movq %rdi, %rdx
    jmp .l712_1
.l712_0:
    movabsq $281474976710655, %rdx
    andq %rsi, %rdx
    movq %rdx, %rax
    orq %rdi, %rax
    je .l712_2
    xorl %eax, %eax
    testq %rdx, %rdx
    je .l712_3
    movl $32, %r9d
    movq %rdx, %r8
.l712_4:
    movl %r9d, %ecx
    negb %cl
    movq %r8, %r10
    shrq %cl, %r10
    movl %r9d, %ecx
    testq %r10, %r10
    je .l712_5
    xorl %ecx, %ecx
.l712_5:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l712_4
    xorl %ecx, %ecx
    testq %r8, %r8
    sete %cl
    addl %ecx, %eax
    jne .l712_6
    xorl %eax, %eax
    jmp .l712_7
.l712_2:
    xorl %eax, %eax
    retq
.l712_3:
    movl $32, %r8d
    movq %rdi, %r9
.l712_8:
    movl %r8d, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %r8d, %ecx
    testq %r10, %r10
    je .l712_9
    xorl %ecx, %ecx
.l712_9:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r8d, %ecx
    shrl %ecx
    cmpl $1, %r8d
    movl %ecx, %r8d
    ja .l712_8
    cmpq $1, %r9
    adcl $64, %eax
.l712_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l712_10
    shlq %cl, %rdi
    movq %rdi, %rdx
    jmp .l712_7
.l712_10:
    shldq %cl, %rdi, %rdx
.l712_7:
    movl $16, %r8d
    subl %eax, %r8d
.l712_1:
    xorl %eax, %eax
    testq %rsi, %rsi
    js .l712_11
    cmpl $16383, %r8d
    jl .l712_11
    leal -16383(%r8), %ecx
    movl $-1, %eax
    cmpl $31, %ecx
    ja .l712_11
    movb $62, %cl
    subb %r8b, %cl
    shrq %cl, %rdx
    movl %edx, %eax
.l712_11:
    retq

__fixunstfdi:
    movaps %xmm0, -24(%rsp)
    movq -24(%rsp), %rdi
    movq -16(%rsp), %rsi
    movq %rsi, %r8
    shrq $48, %r8
    andl $32767, %r8d
    je .l713_0
    shrdq $49, %rsi, %rdi
    btsq $63, %rdi
    movq %rdi, %rdx
    jmp .l713_1
.l713_0:
    movabsq $281474976710655, %rdx
    andq %rsi, %rdx
    movq %rdx, %rax
    orq %rdi, %rax
    je .l713_2
    xorl %eax, %eax
    testq %rdx, %rdx
    je .l713_3
    movl $32, %r9d
    movq %rdx, %r8
.l713_4:
    movl %r9d, %ecx
    negb %cl
    movq %r8, %r10
    shrq %cl, %r10
    movl %r9d, %ecx
    testq %r10, %r10
    je .l713_5
    xorl %ecx, %ecx
.l713_5:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l713_4
    xorl %ecx, %ecx
    testq %r8, %r8
    sete %cl
    addl %ecx, %eax
    jne .l713_6
    xorl %eax, %eax
    jmp .l713_7
.l713_2:
    xorl %eax, %eax
    retq
.l713_3:
    movl $32, %r8d
    movq %rdi, %r9
.l713_8:
    movl %r8d, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %r8d, %ecx
    testq %r10, %r10
    je .l713_9
    xorl %ecx, %ecx
.l713_9:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r8d, %ecx
    shrl %ecx
    cmpl $1, %r8d
    movl %ecx, %r8d
    ja .l713_8
    cmpq $1, %r9
    adcl $64, %eax
.l713_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l713_10
    shlq %cl, %rdi
    movq %rdi, %rdx
    jmp .l713_7
.l713_10:
    shldq %cl, %rdi, %rdx
.l713_7:
    movl $16, %r8d
    subl %eax, %r8d
.l713_1:
    xorl %eax, %eax
    testq %rsi, %rsi
    js .l713_11
    cmpl $16383, %r8d
    jl .l713_11
    leal -16383(%r8), %ecx
    movq $-1, %rax
    cmpl $63, %ecx
    ja .l713_11
    movb $62, %cl
    subb %r8b, %cl
    shrq %cl, %rdx
    movq %rdx, %rax
.l713_11:
    retq

__floatuntitf:
    movq %rsi, %rcx
    orq %rdi, %rcx
    je .l714_0
    movq %rsi, %rdx
    movq %rdi, %rax
    xorl %edi, %edi
    testq %rsi, %rsi
    je .l714_1
    movl $32, %r8d
    movq %rdx, %rsi
.l714_2:
    movl %r8d, %ecx
    negb %cl
    movq %rsi, %r9
    shrq %cl, %r9
    movl %r8d, %ecx
    testq %r9, %r9
    je .l714_3
    xorl %ecx, %ecx
.l714_3:
    shlq %cl, %rsi
    addl %ecx, %edi
    movl %r8d, %ecx
    shrl %ecx
    cmpl $2, %r8d
    movl %ecx, %r8d
    jae .l714_2
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %edi
    jne .l714_4
    movl $16510, %esi
    jmp .l714_5
.l714_0:
    xorps %xmm0, %xmm0
    retq
.l714_1:
    movl $32, %esi
    movq %rax, %r8
.l714_6:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l714_7
    xorl %ecx, %ecx
.l714_7:
    shlq %cl, %r8
    addl %ecx, %edi
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l714_6
    cmpq $1, %r8
    adcl $64, %edi
.l714_4:
    movl $16510, %esi
    subl %edi, %esi
    cmpl $64, %edi
    jl .l714_8
    movl %edi, %ecx
    shlq %cl, %rax
    movq %rax, %rdx
    xorl %eax, %eax
    jmp .l714_5
.l714_8:
    movl %edi, %ecx
    shldq %cl, %rax, %rdx
    shlq %cl, %rax
.l714_5:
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
    je .l715_0
    xorl %r8d, %r8d
    testq %rdx, %rdx
    je .l715_1
    movl $32, %r9d
    movq %rdx, %rsi
.l715_2:
    movl %r9d, %ecx
    negb %cl
    movq %rsi, %r10
    shrq %cl, %r10
    movl %r9d, %ecx
    testq %r10, %r10
    je .l715_3
    xorl %ecx, %ecx
.l715_3:
    shlq %cl, %rsi
    addl %ecx, %r8d
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l715_2
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %r8d
    jne .l715_4
    movl $16510, %esi
    jmp .l715_5
.l715_0:
    movq %rdi, -16(%rsp)
    movq $0, -24(%rsp)
    movaps -24(%rsp), %xmm0
    retq
.l715_1:
    movl $32, %esi
    movq %rax, %r9
.l715_6:
    movl %esi, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %esi, %ecx
    testq %r10, %r10
    je .l715_7
    xorl %ecx, %ecx
.l715_7:
    shlq %cl, %r9
    addl %ecx, %r8d
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l715_6
    cmpq $1, %r9
    adcl $64, %r8d
.l715_4:
    movl $16510, %esi
    subl %r8d, %esi
    cmpl $64, %r8d
    jl .l715_8
    movl %r8d, %ecx
    shlq %cl, %rax
    movq %rax, %rdx
    xorl %eax, %eax
    jmp .l715_5
.l715_8:
    movl %r8d, %ecx
    shldq %cl, %rax, %rdx
    shlq %cl, %rax
.l715_5:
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
    je .l716_0
    movq %rdi, %r9
    shldq $15, %r8, %r9
    orq %rsi, %r9
    shlq $15, %r8
    jmp .l716_1
.l716_0:
    movabsq $281474976710655, %r9
    andq %rdi, %r9
    movq %r9, %rax
    orq %r8, %rax
    je .l716_2
    xorl %eax, %eax
    testq %r9, %r9
    je .l716_3
    movl $32, %r10d
    movq %r9, %rdx
.l716_4:
    movl %r10d, %ecx
    negb %cl
    movq %rdx, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l716_5
    xorl %ecx, %ecx
.l716_5:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l716_4
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l716_6
    xorl %eax, %eax
    jmp .l716_7
.l716_3:
    movl $32, %edx
    movq %r8, %r10
.l716_8:
    movl %edx, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %edx, %ecx
    testq %r11, %r11
    je .l716_9
    xorl %ecx, %ecx
.l716_9:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l716_8
    cmpq $1, %r10
    adcl $64, %eax
.l716_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l716_10
    shlq %cl, %r8
    movq %r8, %r9
    xorl %r8d, %r8d
    jmp .l716_7
.l716_10:
    shldq %cl, %r8, %r9
    shlq %cl, %r8
.l716_7:
    movl $16, %edx
    subl %eax, %edx
.l716_1:
    cmpl $16383, %edx
    jge .l716_11
.l716_2:
    xorl %eax, %eax
    xorl %edx, %edx
    retq
.l716_11:
    leal -16383(%rdx), %eax
    cmpl $127, %eax
    jae .l716_12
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
.l716_12:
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
    je .l717_0
    movq %rdx, %rdi
    shldq $15, %rsi, %rdi
    btsq $63, %rdi
    shlq $15, %rsi
    jmp .l717_1
.l717_0:
    movabsq $281474976710655, %rdi
    andq %rdx, %rdi
    movq %rdi, %rax
    orq %rsi, %rax
    je .l717_2
    xorl %eax, %eax
    testq %rdi, %rdi
    je .l717_3
    movl $32, %r9d
    movq %rdi, %r8
.l717_4:
    movl %r9d, %ecx
    negb %cl
    movq %r8, %r10
    shrq %cl, %r10
    movl %r9d, %ecx
    testq %r10, %r10
    je .l717_5
    xorl %ecx, %ecx
.l717_5:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l717_4
    xorl %ecx, %ecx
    testq %r8, %r8
    sete %cl
    addl %ecx, %eax
    jne .l717_6
    xorl %eax, %eax
    jmp .l717_7
.l717_2:
    xorl %eax, %eax
    jmp .l717_8
.l717_3:
    movl $32, %r8d
    movq %rsi, %r9
.l717_9:
    movl %r8d, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %r8d, %ecx
    testq %r10, %r10
    je .l717_10
    xorl %ecx, %ecx
.l717_10:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r8d, %ecx
    shrl %ecx
    cmpl $1, %r8d
    movl %ecx, %r8d
    ja .l717_9
    cmpq $1, %r9
    adcl $64, %eax
.l717_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l717_11
    shlq %cl, %rsi
    movq %rsi, %rdi
    xorl %esi, %esi
    jmp .l717_7
.l717_11:
    shldq %cl, %rsi, %rdi
    shlq %cl, %rsi
.l717_7:
    movl $16, %r8d
    subl %eax, %r8d
.l717_1:
    xorl %eax, %eax
    testq %rdx, %rdx
    js .l717_8
    movl $0, %edx
    cmpl $16383, %r8d
    jl .l717_12
    leal -16383(%r8), %ecx
    movq $-1, %rax
    movq $-1, %rdx
    cmpl $127, %ecx
    ja .l717_12
    movb $126, %cl
    subb %r8b, %cl
    shrdq %cl, %rdi, %rsi
    shrq %cl, %rdi
    xorl %edx, %edx
    testb $64, %cl
    cmovneq %rdi, %rsi
    cmoveq %rdi, %rdx
    movq %rsi, %rax
.l717_12:
    retq
.l717_8:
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
    jne .l718_0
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
.l718_0:
    cmpl $1, %esi
    adcl $0, %esi
    testq %rdx, %rdx
    je .l718_1
    xorl %eax, %eax
    movl $32, %r8d
    movq %rdx, %r9
.l718_2:
    movl %r8d, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %r8d, %ecx
    testq %r10, %r10
    je .l718_3
    xorl %ecx, %ecx
.l718_3:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r8d, %ecx
    shrl %ecx
    cmpl $1, %r8d
    movl %ecx, %r8d
    ja .l718_2
    cmpq $1, %r9
    adcl $0, %eax
    subl %eax, %esi
    testl %eax, %eax
    je .l718_4
    cmpl $63, %eax
    jbe .l718_5
    xorl %edx, %edx
    jmp .l718_4
.l718_1:
    movq %rdi, -16(%rsp)
    movq $0, -24(%rsp)
    movaps -24(%rsp), %xmm0
    retq
.l718_5:
    movl %eax, %ecx
    shlq %cl, %rdx
.l718_4:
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
    jne .l719_0
    leaq -1(%rdx), %r10
    andq %rsi, %r10
    cmpq %rax, %r10
    sete %cl
    testq %r8, %r8
    setne %dil
    cmpq %rax, %r10
    ja .l719_1
    andb %cl, %dil
    je .l719_2
.l719_1:
    shldq $15, %r8, %rsi
    movabsq $-4611686018427387904, %rdx
    orq %rsi, %rdx
    jmp .l719_2
.l719_0:
    movl %r9d, %edi
    andl $32768, %edi
    andl $32767, %r9d
    je .l719_3
    shldq $15, %r8, %rsi
    orq %rdx, %rsi
    shlq $15, %r8
    jmp .l719_4
.l719_3:
    movabsq $281474976710655, %rax
    andq %rax, %rsi
    movq %rsi, %rax
    orq %r8, %rax
    je .l719_5
    xorl %eax, %eax
    testq %rsi, %rsi
    je .l719_6
    movl $32, %r10d
    movq %rsi, %r9
.l719_7:
    movl %r10d, %ecx
    negb %cl
    movq %r9, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l719_8
    xorl %ecx, %ecx
.l719_8:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l719_7
    xorl %ecx, %ecx
    testq %r9, %r9
    sete %cl
    addl %ecx, %eax
    jne .l719_9
    movl $16, %r9d
    jmp .l719_4
.l719_5:
    movl $1, %eax
.l719_10:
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
.l719_11:
    movq %rax, %r8
.l719_4:
    cmpq %rdx, %r8
    ja .l719_12
    jne .l719_13
    movl %esi, %eax
    andl $1, %eax
    je .l719_13
.l719_12:
    incq %rsi
    jne .l719_13
    incl %r9d
    movq %rdx, %rsi
    jmp .l719_14
.l719_13:
    testl %r9d, %r9d
    jne .l719_14
    movw $1, %ax
    testq %rsi, %rsi
    js .l719_15
    jmp .l719_14
.l719_6:
    movl $32, %r9d
    movq %r8, %r10
.l719_16:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l719_17
    xorl %ecx, %ecx
.l719_17:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $1, %r9d
    movl %ecx, %r9d
    ja .l719_16
    cmpq $1, %r10
    adcl $64, %eax
.l719_9:
    cmpl $64, %eax
    jl .l719_18
    movq %r8, %rsi
    movl %eax, %ecx
    shlq %cl, %rsi
    movl $16, %r9d
    subl %eax, %r9d
    xorl %r8d, %r8d
    jmp .l719_19
.l719_18:
    movl %eax, %ecx
    shldq %cl, %r8, %rsi
    shlq %cl, %r8
    leal -16(%rax), %r9d
    negl %r9d
    cmpl $16, %eax
    jl .l719_4
.l719_19:
    movl $1, %eax
    subl %r9d, %eax
    movl $128, %ecx
    cmpl %ecx, %eax
    cmovgel %ecx, %eax
    cmpl $127, %eax
    jbe .l719_20
    xorl %esi, %esi
    xorl %r9d, %r9d
.l719_14:
    movl $32767, %eax
    cmpl %eax, %r9d
    cmovaeq %rdx, %rsi
    cmovael %eax, %r9d
    movl %r9d, %eax
.l719_15:
    orl %edi, %eax
    movzwl %ax, %r9d
    movq %rsi, %rdx
.l719_2:
    movq %rdx, -40(%rsp)
    movw %r9w, -32(%rsp)
    fldt -40(%rsp)
    retq
.l719_20:
    cmpl $-63, %r9d
    jg .l719_10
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
    jmp .l719_11

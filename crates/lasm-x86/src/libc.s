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

__lasm_open:
    movq %rdi, %rcx
    movslq %esi, %rdx
    movl $257, %eax
    movl $438, %r10d
    movq $-100, %rdi
    movq %rcx, %rsi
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
    jmp __lasm_open

openat:
    movq %rsi, %rdi
    movl %edx, %esi
    jmp __lasm_open

creat:
    movl $577, %esi
    jmp __lasm_open

lseek:
    movslq %edi, %rdi
    movslq %edx, %rdx
    movl $8, %eax
    syscall
    cmpq $-4095, %rax
    jb .l156_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l156_0:
    retq

unlink:
    movq %rdi, %rsi
    movl $263, %eax
    movq $-100, %rdi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l157_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l157_0:
    retq

remove:
    movq %rdi, %rsi
    movl $263, %eax
    movq $-100, %rdi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l158_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l158_0:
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
    jb .l159_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l159_0:
    retq

fdopen:
    cmpl $63, %edi
    jbe .l160_0
.l160_1:
    movl $22, __lasm_errno(%rip)
    xorl %eax, %eax
    retq
.l160_0:
    movzbl (%rsi), %eax
    addl $-97, %eax
    cmpl $22, %eax
    ja .l160_1
    movl $4325377, %ecx
    btl %eax, %ecx
    jae .l160_1
    movl %edi, %eax
    movq $-2, %rdx
    movl %edi, %ecx
    rolq %cl, %rdx
    movl $0, __lasm_streams(,%rax,4)
    andq %rdx, __lasm_unwritten(%rip)
    retq

fopen:
    pushq %rbp
    pushq %rbx
    pushq %rax
    movzbl (%rsi), %eax
    leal -97(%rax), %ecx
    cmpl $22, %ecx
    ja .l161_0
    movl $4325377, %edx
    btl %ecx, %edx
    jae .l161_0
    incq %rsi
    xorl %edx, %edx
    xorl %ecx, %ecx
.l161_1:
    movzbl (%rsi), %r8d
    testl %r8d, %r8d
    je .l161_2
    cmpl $44, %r8d
    je .l161_2
    xorl %r9d, %r9d
    cmpb $43, %r8b
    sete %r9b
    orl %r9d, %edx
    xorl %r9d, %r9d
    cmpb $120, %r8b
    sete %r9b
    shll $7, %r9d
    orl %r9d, %ecx
    incq %rsi
    jmp .l161_1
.l161_2:
    xorl %esi, %esi
    cmpb $114, %al
    setne %sil
    testl %edx, %edx
    movl $2, %edx
    cmovel %esi, %edx
    xorl %ebx, %ebx
    cmpb $97, %al
    movl $1088, %esi
    cmovnel %ebx, %esi
    cmpb $119, %al
    movl $576, %ebp
    cmovnel %esi, %ebp
    orl %edx, %ebp
    orl %ecx, %ebp
    movl %ebp, %esi
    callq __lasm_open
    testl %eax, %eax
    js .l161_3
    cmpl $64, %eax
    jb .l161_4
    movl %eax, %edi
    xorl %ebx, %ebx
    movl $3, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    movl $24, __lasm_errno(%rip)
    jmp .l161_3
.l161_0:
    movl $22, __lasm_errno(%rip)
    xorl %ebx, %ebx
    jmp .l161_3
.l161_4:
    btl $10, %ebp
    movl %eax, %ebx
    jae .l161_5
    movl $8, %eax
    movl $2, %edx
    movq %rbx, %rdi
    xorl %esi, %esi
    syscall
    cmpq $-4095, %rax
    jb .l161_5
    negl %eax
    movl %eax, __lasm_errno(%rip)
.l161_5:
    movq $-2, %rax
    movl %ebx, %ecx
    rolq %cl, %rax
    movl $0, __lasm_streams(,%rbx,4)
    andq %rax, __lasm_unwritten(%rip)
.l161_3:
    movq %rbx, %rax
    addq $8, %rsp
    popq %rbx
    popq %rbp
    retq

fopen64:
    jmp fopen

fclose:
    movslq %edi, %rdi
    movl $3, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l163_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l163_0:
    retq

fileno:
    movq %rdi, %rax
    retq

__lasm_take:
    movq %rsi, %r9
    movq %rdi, %r10
    movslq %edx, %rdi
    testq %rsi, %rsi
    je .l165_0
    movzwl __lasm_streams(,%rdi,4), %eax
    testw %ax, %ax
    je .l165_0
    decb %al
    movb %al, (%r10)
    movw $0, __lasm_streams(,%rdi,4)
    movl $1, %r8d
    jmp .l165_1
.l165_0:
    xorl %r8d, %r8d
    jmp .l165_1
.l165_2:
    leaq (%r10,%r8), %rsi
    movq %r9, %rdx
    subq %r8, %rdx
    xorl %eax, %eax
    syscall
    cmpq $-4095, %rax
    jae .l165_3
    testq %rax, %rax
    jle .l165_4
    addq %rax, %r8
.l165_1:
    cmpq %r9, %r8
    jb .l165_2
    jmp .l165_5
.l165_3:
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movw $2, %ax
    jmp .l165_6
.l165_4:
    cmpq $1, %rax
    movw $2, %ax
    sbbw $0, %ax
.l165_6:
    orw %ax, __lasm_streams+2(,%rdi,4)
.l165_5:
    movq %r8, %rax
    retq

fread:
    testq %rsi, %rsi
    je .l166_0
    pushq %rbx
    movq %rsi, %rbx
    movq %rsi, %rax
    mulq %rdx
    jno .l166_1
    xorl %eax, %eax
    jmp .l166_2
.l166_0:
    xorl %eax, %eax
    retq
.l166_1:
    movq %rax, %rsi
    movq %rcx, %rdx
    callq __lasm_take
    xorl %edx, %edx
    divq %rbx
.l166_2:
    popq %rbx
    retq

__fread_chk:
    pushq %rbx
    movq %rdx, %rbx
    movq %rdx, %rax
    mulq %rcx
    jo .l167_0
    cmpq %rsi, %rax
    ja .l167_0
    testq %rbx, %rbx
    je .l167_1
    movq %rax, %rsi
    movq %r8, %rdx
    callq __lasm_take
    xorl %edx, %edx
    divq %rbx
    jmp .l167_2
.l167_1:
    xorl %eax, %eax
.l167_2:
    popq %rbx
    retq
.l167_0:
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
    je .l172_0
    movslq %esi, %rcx
    cmpw $0, __lasm_streams(,%rcx,4)
    je .l172_1
.l172_0:
    retq
.l172_1:
    movzbl %dil, %eax
    leal 1(%rax), %edx
    movw %dx, __lasm_streams(,%rcx,4)
    andb $-2, __lasm_streams+2(,%rcx,4)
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
    jle .l173_0
    movq %rdx, %r15
    movl %esi, %r14d
    movq %rdi, %rbx
    leal -1(%r14), %r13d
    xorl %ebp, %ebp
    leaq 7(%rsp), %r12
.l173_1:
    cmpq %rbp, %r13
    je .l173_2
    movl $1, %esi
    movq %r12, %rdi
    movq %r15, %rdx
    callq __lasm_take
    testq %rax, %rax
    je .l173_3
    movb 7(%rsp), %al
    movb %al, (%rbx,%rbp)
    incq %rbp
    cmpb $10, %al
    jne .l173_1
.l173_3:
    movl %ebp, %r13d
.l173_2:
    cmpl $1, %r14d
    je .l173_4
    testl %r13d, %r13d
    jne .l173_4
.l173_0:
    xorl %ebx, %ebx
    jmp .l173_5
.l173_4:
    movslq %r13d, %rax
    movb $0, (%rbx,%rax)
.l173_5:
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
    jle .l174_0
    movl %edx, %eax
    cmpq %rsi, %rax
    ja .l174_1
.l174_0:
    movl %edx, %esi
    movq %rcx, %rdx
    jmp fgets
.l174_1:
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
.l175_0:
    movl $1, %esi
    leaq 3(%rsp), %rdi
    movq 16(%rsp), %rdx
    callq __lasm_take
    movq %rax, %r12
    movq $-1, %r13
    orq %r14, %rax
    je .l175_1
    movb 3(%rsp), %r15b
    movq (%rbx), %rax
    testq %rax, %rax
    je .l175_2
    leaq 2(%r14), %rdx
    movq (%rbp), %rcx
    cmpq %rcx, %rdx
    jbe .l175_3
    leaq (%rcx,%rcx), %rbp
    cmpq $60, %rcx
    movl $120, %ecx
    cmovbq %rcx, %rbp
    jmp .l175_4
.l175_2:
    movl $120, %ebp
.l175_4:
    movq %rax, %rdi
    movq %rbp, %rsi
    callq realloc
    testq %rax, %rax
    je .l175_1
    movq %rax, (%rbx)
    movq 8(%rsp), %rcx
    movq %rbp, (%rcx)
    movq %rcx, %rbp
.l175_3:
    testq %r12, %r12
    je .l175_5
    leaq 1(%r14), %r13
    movb %r15b, (%rax,%r14)
    testq %r12, %r12
    je .l175_6
    movzbl %r15b, %eax
    movq %r13, %r14
    cmpl 4(%rsp), %eax
    jne .l175_0
    jmp .l175_6
.l175_5:
    movq %r14, %r13
.l175_6:
    movq (%rbx), %rax
    movb $0, (%rax,%r13)
.l175_1:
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
    jne .l177_0
    cmpw $1, __lasm_streams(,%rdi,4)
    adcq $-1, %rsi
.l177_0:
    movslq %edx, %rdx
    movl $8, %eax
    syscall
    cmpq $-4095, %rax
    jb .l177_1
    negl %eax
    movl %eax, __lasm_errno(%rip)
    jmp .l177_2
.l177_1:
    testq %rax, %rax
    js .l177_2
    movw $0, __lasm_streams(,%rdi,4)
    andb $-2, __lasm_streams+2(,%rdi,4)
    xorl %eax, %eax
    retq
.l177_2:
    movl $-1, %eax
    retq

ftell:
    movslq %edi, %rdi
    movl $8, %eax
    movl $1, %edx
    xorl %esi, %esi
    syscall
    cmpq $-4095, %rax
    jb .l178_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
    retq
.l178_0:
    testq %rax, %rax
    js .l178_1
    cmpw $1, __lasm_streams(,%rdi,4)
    adcq $-1, %rax
.l178_1:
    retq

fseeko:
    jmp fseek

ftello:
    jmp ftell

fgetpos:
    pushq %rbx
    movq %rsi, %rbx
    callq ftell
    movq %rax, (%rbx)
    sarq $63, %rax
    popq %rbx
    retq

fsetpos:
    movq (%rsi), %rsi
    movslq %edi, %rdi
    movl $8, %eax
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l182_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    jmp .l182_1
.l182_0:
    testq %rax, %rax
    js .l182_1
    movw $0, __lasm_streams(,%rdi,4)
    andb $-2, __lasm_streams+2(,%rdi,4)
    xorl %eax, %eax
    retq
.l182_1:
    movl $-1, %eax
    retq

lseek64:
    movslq %edi, %rdi
    movslq %edx, %rdx
    movl $8, %eax
    syscall
    cmpq $-4095, %rax
    jb .l183_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    movq $-1, %rax
.l183_0:
    retq

fseeko64:
    jmp fseek

ftello64:
    jmp ftell

open64:
    jmp __lasm_open

feof:
    movslq %edi, %rax
    movzwl __lasm_streams+2(,%rax,4), %eax
    andl $1, %eax
    retq

ferror:
    movslq %edi, %rcx
    movl $1, %eax
    testb $2, __lasm_streams+2(,%rcx,4)
    jne .l188_0
    movq __lasm_unwritten(%rip), %rcx
    xorl %eax, %eax
    btq %rdi, %rcx
    setb %al
.l188_0:
    retq

clearerr:
    movq %rdi, %rcx
    movslq %ecx, %rax
    movq $-2, %rdx
    rolq %cl, %rdx
    movw $0, __lasm_streams+2(,%rax,4)
    andq %rdx, __lasm_unwritten(%rip)
    retq

rewind:
    movq %rdi, %r8
    movslq %r8d, %rdi
    movl $8, %eax
    xorl %esi, %esi
    xorl %edx, %edx
    syscall
    cmpq $-4095, %rax
    jb .l190_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
    jmp .l190_1
.l190_0:
    testq %rax, %rax
    js .l190_1
    movw $0, __lasm_streams(,%rdi,4)
.l190_1:
    movq $-2, %rax
    movl %r8d, %ecx
    rolq %cl, %rax
    movw $0, __lasm_streams+2(,%rdi,4)
    andq %rax, __lasm_unwritten(%rip)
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
.l194_0:
    movzbl __lasm_errors(%rax), %ecx
    cmpl %edx, %ecx
    je .l194_1
    addq $53, %rax
    cmpq $1219, %rax
    jne .l194_0
    movl $__lasm_error_text, %ebx
    movl $__lasm_error_text, %edi
    movl $.l194_2, %esi
    xorl %eax, %eax
    callq sprintf
    jmp .l194_3
.l194_1:
    leaq __lasm_errors+1(%rax), %rbx
.l194_3:
    movq %rbx, %rax
    popq %rbx
    retq
    .section .rodata
.l194_2:
    .asciz "Unknown error %d"
    .balign 4

perror:
    pushq %rbx
    movq %rdi, %rbx
    movl __lasm_errno(%rip), %edi
    callq strerror
    testq %rbx, %rbx
    je .l195_0
    cmpb $0, (%rbx)
    je .l195_0
    movl $2, %edi
    movl $.l195_1, %esi
    movq %rbx, %rdx
    movq %rax, %rcx
    xorl %eax, %eax
    popq %rbx
    jmp fprintf
.l195_0:
    movl $2, %edi
    movl $.l195_2, %esi
    movq %rax, %rdx
    xorl %eax, %eax
    popq %rbx
    jmp fprintf
    .section .rodata
.l195_1:
    .asciz "%s: %s\n"
.l195_2:
    .asciz "%s\n"
    .balign 4

__lasm_streams:
    .zero 256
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
    .byte 75
    .asciz "Value too large for defined data type\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 84
    .asciz "Invalid or incomplete multibyte or wide character\000\000"
    .balign 4

__lasm_error_text:
    .zero 32
    .balign 4

__lasm_fives:
    cmpl $13, %esi
    jl .l199_0
    movl (%rdi), %eax
.l199_1:
    testl %eax, %eax
    jle .l199_2
    movl %eax, %ecx
    xorl %r8d, %r8d
    xorl %edx, %edx
.l199_3:
    movl 4(%rdi,%r8,4), %r9d
    imulq $1220703125, %r9, %r9
    addq %rdx, %r9
    movl %r9d, 4(%rdi,%r8,4)
    movq %r9, %rdx
    shrq $32, %rdx
    incq %r8
    cmpq %r8, %rcx
    jne .l199_3
    shrq $32, %r9
    je .l199_2
    incl %eax
    movl %eax, (%rdi)
    movl %edx, 4(%rdi,%rcx,4)
.l199_2:
    leal -13(%rsi), %ecx
    cmpl $25, %esi
    movl %ecx, %esi
    jg .l199_1
    jmp .l199_4
.l199_0:
    movl %esi, %ecx
.l199_4:
    testl %ecx, %ecx
    je .l199_5
    movl $1, %eax
.l199_6:
    leal (%rax,%rax,4), %eax
    decl %ecx
    jne .l199_6
    movl %eax, %ecx
    jmp .l199_7
.l199_5:
    movl $1, %ecx
.l199_7:
    movl (%rdi), %eax
    testl %eax, %eax
    jle .l199_8
    xorl %esi, %esi
    xorl %edx, %edx
.l199_9:
    movl 4(%rdi,%rsi,4), %r8d
    imulq %rcx, %r8
    addq %rdx, %r8
    movl %r8d, 4(%rdi,%rsi,4)
    movq %r8, %rdx
    shrq $32, %rdx
    incq %rsi
    cmpq %rsi, %rax
    jne .l199_9
    shrq $32, %r8
    je .l199_8
    leal 1(%rax), %ecx
    movl %ecx, (%rdi)
    movl %edx, 4(%rdi,%rax,4)
.l199_8:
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
    js .l200_0
    andl $-32, %ecx
    movl %esi, %eax
    subl %ecx, %eax
    movl $32, %edx
    subl %eax, %edx
    movslq %r8d, %r10
.l200_1:
    movq %r9, %r11
    movl 4(%rdi,%r9,4), %ebx
    movl %eax, %ecx
    shll %cl, %ebx
    addq $-1, %r9
    setb %cl
    xorl %ebp, %ebp
    testl %eax, %eax
    je .l200_2
    testb %cl, %cl
    je .l200_2
    movl 4(%rdi,%r9,4), %ebp
    movl %edx, %ecx
    shrl %cl, %ebp
.l200_2:
    orl %ebx, %ebp
    leaq (%r11,%r10), %rcx
    movl %ebp, 4(%rdi,%rcx,4)
    testq %r11, %r11
    jg .l200_1
.l200_0:
    cmpl $32, %esi
    jl .l200_3
    movl %r8d, %eax
    xorl %ecx, %ecx
.l200_4:
    movl $0, 4(%rdi,%rcx,4)
    incq %rcx
    cmpq %rcx, %rax
    jne .l200_4
.l200_3:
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
    js .l201_0
    movq %r12, %rdi
    movl %edx, %esi
    jmp .l201_1
.l201_0:
    movl %edx, %esi
    negl %esi
    movq %r15, %rdi
.l201_1:
    movl %edx, %ebx
    callq __lasm_raise
    addl %r13d, %ebx
    movl (%r15), %ecx
    movl (%r12), %eax
    cmpl %eax, %ecx
    cmovgl %ecx, %eax
    movl %ebx, %ebp
.l201_2:
    leal 1(%rcx), %edx
    movl %edx, (%r15)
    movslq %ecx, %rcx
    movl $0, 4(%r15,%rcx,4)
    movl (%r15), %ecx
    cmpl %eax, %ecx
    jle .l201_2
    jmp .l201_3
.l201_4:
    leal 1(%rcx), %edx
    movl %edx, (%r12)
    movslq %ecx, %rcx
    movl $0, 4(%r12,%rcx,4)
.l201_3:
    movl (%r12), %ecx
    cmpl %eax, %ecx
    jle .l201_4
    leal 1(%rax), %ecx
    testl %ecx, %ecx
    movl $1, %edx
    cmovlel %ecx, %edx
    decl %edx
    movl %edx, 4(%rsp)
    leaq -1(%rcx), %rdi
    movl %ecx, %esi
.l201_5:
    cmpl $2, %esi
    jl .l201_6
    movl %edi, %r8d
    shlq $2, %r8
    movl 4(%r15,%r8), %r9d
    decl %esi
    decq %rdi
    cmpl 4(%r12,%r8), %r9d
    je .l201_5
    jmp .l201_7
.l201_6:
    movl 4(%rsp), %esi
.l201_7:
    movslq %esi, %rdi
    movl 4(%r15,%rdi,4), %esi
    movl 4(%r12,%rdi,4), %edi
    testl %eax, %eax
    js .l201_8
    xorl %r8d, %r8d
    xorl %r10d, %r10d
    xorl %r9d, %r9d
.l201_9:
    movl 4(%r15,%r8,4), %r11d
    cmpl %edi, %esi
    jb .l201_10
    movl 4(%r12,%r8,4), %ebx
    movl %r9d, %r9d
    addq %rbx, %r9
    subq %r9, %r11
    movq %r11, %r9
    shrq $63, %r9
.l201_10:
    leal (%r10,%r11,2), %r10d
    movl %r10d, 4(%r15,%r8,4)
    shrl $31, %r11d
    incq %r8
    movl %r11d, %r10d
    cmpq %r8, %rcx
    jne .l201_9
.l201_8:
    cmpl %edi, %esi
    jae .l201_11
    leaq -1(%rcx), %rdi
    movl %ecx, %esi
.l201_12:
    cmpl $2, %esi
    jl .l201_13
    movl %edi, %r8d
    shlq $2, %r8
    movl 4(%r15,%r8), %r9d
    decl %esi
    decq %rdi
    cmpl 4(%r12,%r8), %r9d
    je .l201_12
    jmp .l201_14
.l201_11:
    movl %ebp, %r8d
    jmp .l201_15
.l201_13:
    movl 4(%rsp), %esi
.l201_14:
    testl %eax, %eax
    js .l201_16
    movslq %esi, %rdi
    movl 4(%r15,%rdi,4), %esi
    movl 4(%r12,%rdi,4), %edi
    xorl %r8d, %r8d
    xorl %r10d, %r10d
    xorl %r9d, %r9d
.l201_17:
    movl 4(%r15,%r8,4), %r11d
    cmpl %edi, %esi
    jb .l201_18
    movl 4(%r12,%r8,4), %ebx
    movl %r9d, %r9d
    addq %rbx, %r9
    subq %r9, %r11
    movq %r11, %r9
    shrq $63, %r9
.l201_18:
    leal (%r10,%r11,2), %r10d
    movl %r10d, 4(%r15,%r8,4)
    shrl $31, %r11d
    incq %r8
    movl %r11d, %r10d
    cmpq %r8, %rcx
    jne .l201_17
.l201_16:
    movl %ebp, %r8d
    decl %r8d
.l201_15:
    xorps %xmm0, %xmm0
    movups %xmm0, (%r14)
    movq 8(%rsp), %rdx
    movl 4(%rdx), %r9d
    xorl %esi, %esi
    movl %r8d, %edi
    subl %r9d, %edi
    cmovgel %esi, %edi
    addl (%rdx), %edi
    js .l201_19
    movl %r9d, 16(%rsp)
    movl %r8d, 20(%rsp)
    je .l201_20
    leaq -1(%rcx), %r8
    movl $1, %r10d
    xorl %r9d, %r9d
.l201_21:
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
.l201_22:
    cmpl $2, %esi
    jl .l201_23
    movl %r10d, %r11d
    shlq $2, %r11
    movl 4(%r15,%r11), %ebx
    decl %esi
    decq %r10
    cmpl 4(%r12,%r11), %ebx
    je .l201_22
    jmp .l201_24
.l201_23:
    movl 4(%rsp), %esi
.l201_24:
    movslq %esi, %rsi
    movl 4(%r15,%rsi,4), %r11d
    movl 4(%r12,%rsi,4), %r13d
    testl %eax, %eax
    js .l201_25
    xorl %r10d, %r10d
    xorl %ebp, %ebp
    xorl %ebx, %ebx
.l201_26:
    movl 4(%r15,%r10,4), %esi
    cmpl %r13d, %r11d
    jb .l201_27
    movl 4(%r12,%r10,4), %edx
    movl %ebx, %ebx
    addq %rdx, %rbx
    subq %rbx, %rsi
    movq %rsi, %rbx
    shrq $63, %rbx
.l201_27:
    leal (%rbp,%rsi,2), %edx
    movl %edx, 4(%r15,%r10,4)
    shrl $31, %esi
    incq %r10
    movl %esi, %ebp
    cmpq %r10, %rcx
    jne .l201_26
.l201_25:
    xorl %r10d, %r10d
    cmpl %r13d, %r11d
    setae %r10b
    incl %r9d
    cmpl %edi, %r9d
    jl .l201_21
    jmp .l201_28
.l201_19:
    movl $34, __lasm_errno(%rip)
    movl %r9d, %eax
    jmp .l201_29
.l201_20:
    movl $1, %r10d
.l201_28:
    testl %eax, %eax
    movl 20(%rsp), %eax
    movl 16(%rsp), %edi
    js .l201_30
    xorl %edx, %edx
    xorl %esi, %esi
.l201_31:
    orl 4(%r15,%rdx,4), %esi
    incq %rdx
    cmpq %rdx, %rcx
    jne .l201_31
    jmp .l201_32
.l201_30:
    xorl %esi, %esi
.l201_32:
    cmpl %edi, %eax
    jge .l201_33
    movl %r10d, %ecx
    orl %esi, %ecx
    je .l201_34
    movl $34, __lasm_errno(%rip)
.l201_33:
    testl %r10d, %r10d
    je .l201_34
    testl %esi, %esi
    jne .l201_35
    testb $1, (%r14)
    je .l201_34
.l201_35:
    xorl %edx, %edx
.l201_36:
    incl (%r14,%rdx,4)
    jne .l201_34
    leaq 1(%rdx), %rcx
    cmpq $3, %rdx
    movq %rcx, %rdx
    jne .l201_36
.l201_34:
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
    jle .l201_37
    movl $34, __lasm_errno(%rip)
    movl $2147483647, %eax
    jmp .l201_29
.l201_37:
    cmpl %edi, %eax
    jge .l201_29
    movq 8(%rsp), %rax
    movl 4(%rax), %eax
.l201_29:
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
    jae .l202_0
    xorl %eax, %eax
    cmpb $45, (%rdi)
    sete %al
    movl %eax, 4(%rcx)
    movzbl (%rdi), %eax
    cmpl $43, %eax
    je .l202_1
    cmpl $45, %eax
    jne .l202_2
.l202_1:
    incq %rdi
    jmp .l202_2
.l202_0:
    movl $0, 4(%rcx)
.l202_2:
    cmpq %rsi, %rdi
    movq %rsi, %rbx
    cmovaq %rdi, %rbx
    movl %ebx, %eax
    subl %edi, %eax
    movb $105, %r8b
    xorl %r14d, %r14d
.l202_3:
    leaq (%rdi,%r14), %r9
    cmpq %rsi, %r9
    jae .l202_4
    movzbl (%r9), %r9d
    leal -65(%r9), %r10d
    leal 32(%r9), %r11d
    cmpl $26, %r10d
    cmovael %r9d, %r11d
    movsbl %r8b, %r8d
    cmpl %r8d, %r11d
    jne .l202_5
    movb .l202_6+1(%r14), %r8b
    incq %r14
    cmpq $8, %r14
    jne .l202_3
    movl $2, (%rcx)
    jmp .l202_7
.l202_4:
    movl %eax, %r14d
.l202_5:
    cmpl $2, %r14d
    jbe .l202_8
    movl $2, (%rcx)
    movl $3, %eax
    cmpl $8, %r14d
    jne .l202_9
.l202_7:
    movl $8, %eax
.l202_9:
    addq %rax, %rdi
.l202_10:
    movq %rdi, 32(%rcx)
.l202_11:
    addq $10440, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l202_8:
    subq %rdi, %rbx
    movb $110, %r8b
    xorl %r14d, %r14d
.l202_12:
    cmpq %r14, %rbx
    je .l202_13
    movzbl (%rdi,%r14), %r9d
    leal -65(%r9), %r10d
    leal 32(%r9), %r11d
    cmpl $26, %r10d
    cmovael %r9d, %r11d
    movsbl %r8b, %r8d
    cmpl %r8d, %r11d
    jne .l202_14
    movb .l202_15+1(%r14), %r8b
    incq %r14
    cmpq $3, %r14
    jne .l202_12
    jmp .l202_16
.l202_14:
    movl %r14d, %eax
.l202_13:
    cmpl $3, %eax
    jne .l202_17
.l202_16:
    movl $3, (%rcx)
    leaq 3(%rdi), %rax
    movq %rax, 32(%rcx)
    cmpq %rsi, %rax
    jae .l202_11
    cmpb $40, 3(%rdi)
    jne .l202_11
    leaq 4(%rdi), %rax
    cmpq %rsi, %rax
    jae .l202_11
    subq %rdi, %rsi
    addq $5, %rdi
    addq $-4, %rsi
.l202_18:
    movzbl -1(%rdi), %eax
    cmpl $95, %eax
    je .l202_19
    leal -48(%rax), %edx
    cmpl $10, %edx
    jb .l202_19
    leal -65(%rax), %r8d
    leal 32(%rax), %edx
    cmpl $26, %r8d
    cmovael %eax, %edx
    addl $-97, %edx
    cmpl $25, %edx
    ja .l202_20
.l202_19:
    incq %rdi
    decq %rsi
    jne .l202_18
    jmp .l202_11
.l202_17:
    cmpq %rsi, %rdi
    movq %rcx, 24(%rsp)
    movq %rdx, 16(%rsp)
    jae .l202_21
    cmpb $48, (%rdi)
    jne .l202_21
    leaq 1(%rdi), %r8
    xorl %ebx, %ebx
    movl $0, %eax
    cmpq %rsi, %r8
    jae .l202_22
    movzbl (%r8), %eax
.l202_22:
    leal -65(%rax), %ecx
    leal 32(%rax), %r8d
    cmpl $26, %ecx
    cmovael %eax, %r8d
    cmpl $120, %r8d
    jne .l202_23
    leaq 2(%rdi), %rcx
    xorl %eax, %eax
    cmpq %rsi, %rcx
    jae .l202_24
    xorl %ecx, %ecx
    cmpb $46, 2(%rdi)
    sete %cl
    addq %rdi, %rcx
    addq $2, %rcx
    cmpq %rsi, %rcx
    jae .l202_24
    movzbl (%rcx), %eax
    leal -48(%rax), %ebx
    cmpl $10, %ebx
    jb .l202_25
.l202_24:
    leal -65(%rax), %ecx
    leal 32(%rax), %r8d
    cmpl $26, %ecx
    cmovael %eax, %r8d
    leal -97(%r8), %eax
    addl $-87, %r8d
    cmpl $6, %eax
    movl $-1, %ebx
    cmovbl %r8d, %ebx
.l202_25:
    notl %ebx
    shrl $31, %ebx
    leaq (%rdi,%rbx,2), %rdi
    jmp .l202_23
.l202_21:
    xorl %ebx, %ebx
.l202_23:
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
.l202_26:
    cmpq %rsi, %rdi
    jae .l202_27
    movzbl (%rdi), %edx
    testl %ebp, %ebp
    setne %r8b
    cmpl $46, %edx
    jne .l202_28
    testl %ebp, %ebp
    jne .l202_28
    movl %r14d, %edx
    movl $1, %ebp
    jmp .l202_29
.l202_27:
    testl %ebp, %ebp
    setne %r8b
    xorl %edx, %edx
.l202_30:
    movq %rbx, %r15
    testl %ebx, %ebx
    je .l202_31
    leal -65(%rdx), %ebx
    leal 32(%rdx), %eax
    cmpl $26, %ebx
    cmovael %edx, %eax
    leal -97(%rax), %edx
    cmpl $5, %edx
    ja .l202_31
    addl $-87, %eax
    movq %r15, %rbx
.l202_32:
    leal 1(%r14), %edx
    orl %eax, %r14d
    movl %edx, %r14d
    movl $0, %r15d
    cmovel %r15d, %r14d
    cmpl $11571, %r14d
    jl .l202_33
    orl 12(%rsp), %eax
    xorb $1, %r8b
    movzbl %r8b, %r8d
    addl %r8d, %ecx
    movl $1, %r13d
    movl %eax, 12(%rsp)
    jmp .l202_29
.l202_33:
    subl %ebp, %ecx
    imull %r10d, %r12d
    addl %r12d, %eax
    imull %r10d, %r9d
    movl $1, %r13d
    cmpl %r11d, %r9d
    jne .l202_34
    movl %eax, %r8d
    movl 32(%rsp), %eax
    testl %eax, %eax
    jle .l202_35
    xorl %r15d, %r15d
.l202_36:
    movl 36(%rsp,%r15,4), %edx
    imulq %r11, %rdx
    addq %r8, %rdx
    movl %edx, 36(%rsp,%r15,4)
    shrq $32, %rdx
    incq %r15
    movq %rdx, %r8
    cmpq %r15, %rax
    jne .l202_36
    jmp .l202_37
.l202_28:
    leal -48(%rdx), %eax
    cmpl $10, %eax
    jae .l202_30
    jmp .l202_32
.l202_34:
    movl %r14d, %edx
    movl %eax, %r12d
    jmp .l202_29
.l202_35:
    movq %r8, %rdx
.l202_37:
    movl $1, %r9d
    xorl %r12d, %r12d
    testq %rdx, %rdx
    je .l202_38
    leal 1(%rax), %r8d
    movl %r8d, 32(%rsp)
    cltq
    movl %edx, 36(%rsp,%rax,4)
.l202_38:
    movl %r14d, %edx
    movl $1, %r13d
.l202_29:
    incq %rdi
    movl %edx, %r14d
    jmp .l202_26
.l202_31:
    testl %r13d, %r13d
    movq 24(%rsp), %rbx
    movq 16(%rsp), %r13
    je .l202_11
    cmpl $1, %r9d
    je .l202_39
    movl %r12d, %r10d
    movl 32(%rsp), %eax
    testl %eax, %eax
    jle .l202_40
    movl %r9d, %r8d
    xorl %r11d, %r11d
.l202_41:
    movl 36(%rsp,%r11,4), %edx
    imulq %r8, %rdx
    addq %r10, %rdx
    movl %edx, 36(%rsp,%r11,4)
    shrq $32, %rdx
    incq %r11
    movq %rdx, %r10
    cmpq %r11, %rax
    jne .l202_41
    jmp .l202_42
.l202_40:
    movq %r10, %rdx
.l202_42:
    testq %rdx, %rdx
    je .l202_39
    leal 1(%rax), %r8d
    movl %r8d, 32(%rsp)
    cltq
    movl %edx, 36(%rsp,%rax,4)
.l202_39:
    cmpl $0, 12(%rsp)
    je .l202_43
    testl %r15d, %r15d
    movl $10, %eax
    movl $16, %r8d
    cmoveq %rax, %r8
    movl 32(%rsp), %eax
    movl $1, %edx
    testl %eax, %eax
    jle .l202_44
    xorl %r9d, %r9d
.l202_45:
    movl 36(%rsp,%r9,4), %r10d
    imulq %r8, %r10
    addq %rdx, %r10
    movl %r10d, 36(%rsp,%r9,4)
    movq %r10, %rdx
    shrq $32, %rdx
    incq %r9
    cmpq %r9, %rax
    jne .l202_45
    shrq $32, %r10
    je .l202_46
.l202_44:
    leal 1(%rax), %r8d
    movl %r8d, 32(%rsp)
    cltq
    movl %edx, 36(%rsp,%rax,4)
.l202_46:
    decl %ecx
.l202_43:
    xorl %ebp, %ebp
    movq %rdi, 32(%rbx)
    movl $0, %eax
    cmpq %rsi, %rdi
    jae .l202_47
    movzbl (%rdi), %eax
.l202_47:
    leal -65(%rax), %edx
    leal 32(%rax), %r8d
    cmpl $26, %edx
    cmovael %eax, %r8d
    testl %r15d, %r15d
    movl $101, %eax
    movl $112, %edx
    cmovel %eax, %edx
    cmpl %edx, %r8d
    jne .l202_48
    leaq 1(%rdi), %r10
    xorl %r9d, %r9d
    cmpq %rsi, %r10
    jae .l202_49
    movzbl (%r10), %eax
    cmpl $45, %eax
    je .l202_50
    cmpl $43, %eax
    jne .l202_49
.l202_50:
    cmpb $45, %al
    sete %r8b
    addq $2, %rdi
    movq %rdi, %r10
    jmp .l202_51
.l202_49:
    xorl %r8d, %r8d
.l202_51:
    cmpq %rsi, %r10
    jae .l202_52
    movzbl (%r10), %edi
    leal -58(%rdi), %eax
    xorl %r9d, %r9d
    cmpl $-10, %eax
    jb .l202_53
    movq %r10, %rdx
    notq %rdx
    addq %rsi, %rdx
    xorl %r9d, %r9d
.l202_54:
    movl %r9d, %r11d
    cmpl $100000000, %r9d
    leal (%r11,%r11,4), %r9d
    movsbl %dil, %edi
    leal -48(%rdi,%r9,2), %r9d
    cmovgel %r11d, %r9d
    testq %rdx, %rdx
    je .l202_55
    incq %r10
    movzbl (%r10), %edi
    movl %edi, %r11d
    addl $-48, %r11d
    decq %rdx
    cmpl $9, %r11d
    jbe .l202_54
.l202_53:
    movq %r10, %rsi
    cmpl $-10, %eax
    jb .l202_52
.l202_55:
    movq %rsi, 32(%rbx)
.l202_52:
    movl %r9d, %ebp
    negl %ebp
    testb %r8b, %r8b
    cmovel %r9d, %ebp
.l202_48:
    movl $1, (%rbx)
    movl 4(%r13), %eax
    movl %eax, 8(%rbx)
    xorps %xmm0, %xmm0
    movups %xmm0, 12(%rbx)
    cmpl $0, 32(%rsp)
    je .l202_11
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
    jle .l202_56
    movl $34, __lasm_errno(%rip)
    movl $2147483647, 8(%rbx)
    jmp .l202_11
.l202_56:
    movslq 4(%r13), %rcx
    imulq $1431655766, %rcx, %rcx
    movq %rcx, %rdx
    shrq $32, %rdx
    shrq $63, %rcx
    addl %edx, %ecx
    addl $-20, %ecx
    cmpl %ecx, %eax
    jge .l202_57
    movl $34, __lasm_errno(%rip)
    jmp .l202_11
.l202_20:
    cmpl $41, %eax
    je .l202_10
    jmp .l202_11
.l202_57:
    leaq 12(%rbx), %r14
    testl %r15d, %r15d
    jne .l202_58
    testl %ebp, %ebp
    je .l202_58
    leaq 32(%rsp), %rax
    leaq 5236(%rsp), %rdi
    cmovgq %rax, %rdi
    movl %ebp, %esi
    negl %esi
    cmovsl %ebp, %esi
    callq __lasm_fives
.l202_58:
    leaq 32(%rsp), %rdi
    leaq 5236(%rsp), %rsi
    movl %ebp, %edx
    movq %r13, %rcx
    movq %r14, %r8
    callq __lasm_round
    movl %eax, 8(%rbx)
    jmp .l202_11
    .section .rodata
.l202_6:
    .asciz "infinity"
.l202_15:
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
.l203_0:
    movzbl 1(%r15), %edi
    incq %r15
    callq isspace
    testl %eax, %eax
    jne .l203_0
    movq %rsp, %r12
    movl $__lasm_formats, %edx
    movq %r15, %rdi
    movq $-1, %rsi
    movq %r12, %rcx
    callq __lasm_read
    movl (%r12), %ecx
    testq %rbx, %rbx
    je .l203_1
    testl %ecx, %ecx
    je .l203_2
    movq 32(%rsp), %r14
.l203_2:
    movq %r14, (%rbx)
.l203_1:
    movl $2139095040, %eax
    cmpl $1, %ecx
    jg .l203_3
    testl %ecx, %ecx
    je .l203_4
    cmpl $1, %ecx
    jne .l203_5
    movl 8(%rsp), %ecx
    cmpl $2147483647, %ecx
    je .l203_6
    shll $23, %ecx
    movl 12(%rsp), %eax
    addl %ecx, %eax
    addl $1056964608, %eax
    jmp .l203_6
.l203_3:
    cmpl $2, %ecx
    je .l203_6
    cmpl $3, %ecx
    jne .l203_5
    movl $2143289344, %eax
    jmp .l203_6
.l203_5:
    xorl %eax, %eax
.l203_6:
    movl 4(%rsp), %ecx
    shll $31, %ecx
    orl %eax, %ecx
    movd %ecx, %xmm0
.l203_7:
    addq $40, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq
.l203_4:
    pxor %xmm0, %xmm0
    jmp .l203_7

strtod:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    subq $40, %rsp
    movq %rsi, %rbx
    movq %rdi, %r14
    leaq -1(%rdi), %r15
.l204_0:
    movzbl 1(%r15), %edi
    incq %r15
    callq isspace
    testl %eax, %eax
    jne .l204_0
    movq %rsp, %r12
    movl $__lasm_formats+12, %edx
    movq %r15, %rdi
    movq $-1, %rsi
    movq %r12, %rcx
    callq __lasm_read
    movl (%r12), %ecx
    testq %rbx, %rbx
    je .l204_1
    testl %ecx, %ecx
    je .l204_2
    movq 32(%rsp), %r14
.l204_2:
    movq %r14, (%rbx)
.l204_1:
    movabsq $9218868437227405312, %rax
    cmpl $1, %ecx
    jg .l204_3
    testl %ecx, %ecx
    je .l204_4
    cmpl $1, %ecx
    jne .l204_5
    movl 8(%rsp), %ecx
    cmpl $2147483647, %ecx
    je .l204_6
    addl $1022, %ecx
    shlq $52, %rcx
    addq 12(%rsp), %rcx
    movq %rcx, %rax
    jmp .l204_6
.l204_3:
    cmpl $2, %ecx
    je .l204_6
    cmpl $3, %ecx
    jne .l204_5
    movabsq $9221120237041090560, %rax
    jmp .l204_6
.l204_5:
    xorl %eax, %eax
.l204_6:
    movl 4(%rsp), %ecx
    shlq $63, %rcx
    orq %rax, %rcx
    movq %rcx, %xmm0
.l204_7:
    addq $40, %rsp
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    retq
.l204_4:
    pxor %xmm0, %xmm0
    jmp .l204_7

strtold:
    pushq %r15
    pushq %r14
    pushq %r12
    pushq %rbx
    subq $56, %rsp
    movq %rsi, %rbx
    movq %rdi, %r14
    leaq -1(%rdi), %r15
.l205_0:
    movzbl 1(%r15), %edi
    incq %r15
    callq isspace
    testl %eax, %eax
    jne .l205_0
    leaq 16(%rsp), %r12
    movl $__lasm_formats+24, %edx
    movq %r15, %rdi
    movq $-1, %rsi
    movq %r12, %rcx
    callq __lasm_read
    movl (%r12), %eax
    testq %rbx, %rbx
    je .l205_1
    testl %eax, %eax
    je .l205_2
    movq 48(%rsp), %r14
.l205_2:
    movq %r14, (%rbx)
.l205_1:
    fldz
    testl %eax, %eax
    je .l205_3
    fstp %st(0)
    movl $0, 8(%rsp)
    movq $0, (%rsp)
    cmpl $1, %eax
    jne .l205_4
    movl 24(%rsp), %ecx
    cmpl $2147483647, %ecx
    jne .l205_5
.l205_4:
    xorl %ecx, %ecx
    cmpl $3, %eax
    sete %cl
    orl $-2, %ecx
    shll $30, %ecx
    movl %ecx, 4(%rsp)
    movl $32767, %eax
    jmp .l205_6
.l205_5:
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
.l205_6:
    movl 20(%rsp), %ecx
    shll $15, %ecx
    orl %eax, %ecx
    movl %ecx, 8(%rsp)
    fldt (%rsp)
.l205_3:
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
    je .l207_0
    movq %rsi, %r14
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l207_1
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l207_2
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l207_3
.l207_0:
    xorl %r13d, %r13d
    jmp .l207_4
.l207_1:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    jne .l207_3
    jmp .l207_5
.l207_2:
    movq %rbx, %rdi
    callq *%rax
    testl %eax, %eax
    js .l207_5
.l207_3:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
    cmpl $45, %ecx
    je .l207_6
    cmpl $43, %ecx
    jne .l207_7
.l207_6:
    movq 8(%rbx), %rax
    incq %rax
    movq %rax, 8(%rbx)
    xorl %esi, %esi
    decq %r14
    je .l207_8
    movq 40(%rbx), %rcx
    testq %rcx, %rcx
    je .l207_9
    cmpq 16(%rbx), %rax
    jae .l207_10
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    jmp .l207_11
.l207_8:
    xorl %r13d, %r13d
    jmp .l207_12
.l207_9:
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    testl %eax, %eax
    je .l207_13
.l207_11:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
.l207_7:
    cmpl $48, %ecx
    je .l207_14
    cmpl $110, %ecx
    je .l207_15
    cmpl $105, %ecx
    jne .l207_5
    leaq -3(%r14), %r12
    movb $105, %bpl
    xorl %r15d, %r15d
.l207_16:
    movl $0, %eax
    cmpq %r15, %r14
    je .l207_17
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l207_18
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l207_19
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l207_17
.l207_18:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l207_20
.l207_17:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
.l207_21:
    movsbl %bpl, %eax
    cmpl %eax, %ecx
    jne .l207_22
    movq 8(%rbx), %rax
    incq %rax
    movq %rax, 8(%rbx)
    movb .l207_23+1(%r15), %bpl
    incq %r15
    cmpq $3, %r15
    jne .l207_16
    jmp .l207_24
.l207_19:
    movq %rbx, %rdi
    callq *%rax
    testl %eax, %eax
    jns .l207_17
.l207_20:
    xorl %ecx, %ecx
    jmp .l207_21
.l207_15:
    leaq -3(%r14), %rax
    movq %rax, 8(%rsp)
    movq %r14, %r12
    negq %r12
    movb $110, %r15b
    movq $-3, %r13
    xorl %ebp, %ebp
.l207_25:
    leaq (%r12,%r13), %rcx
    movl $0, %eax
    cmpq $-3, %rcx
    je .l207_26
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l207_27
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l207_28
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l207_26
.l207_27:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l207_29
.l207_26:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
.l207_30:
    movsbl %r15b, %eax
    cmpl %eax, %ecx
    jne .l207_31
    incq 8(%rbx)
    decq %r14
    movb .l207_32+4(%r13), %r15b
    testb %r15b, %r15b
    sete %bpl
    incq %r13
    jne .l207_25
    jmp .l207_33
.l207_28:
    movq %rbx, %rdi
    callq *%rax
    testl %eax, %eax
    jns .l207_26
.l207_29:
    xorl %ecx, %ecx
    jmp .l207_30
.l207_14:
    movq 8(%rbx), %rax
    incq %rax
    movq %rax, 8(%rbx)
    movq %r14, %r13
    decq %r13
    je .l207_34
    movq 40(%rbx), %rcx
    testq %rcx, %rcx
    je .l207_35
    cmpq 16(%rbx), %rax
    jae .l207_36
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    jmp .l207_37
.l207_10:
    movq %rbx, %rdi
    callq *%rcx
    xorl %esi, %esi
    testl %eax, %eax
    jns .l207_11
.l207_13:
    movq %r14, %r13
    jmp .l207_12
.l207_22:
    xorl %esi, %esi
    jmp .l207_38
.l207_33:
    movq 8(%rsp), %r14
.l207_31:
    cmpq $-1, %r14
.l207_39:
    setne %al
    andb %bpl, %al
    movzbl %al, %esi
    jmp .l207_38
.l207_24:
    xorl %esi, %esi
    cmpq $2, %r14
    je .l207_38
    cmpq $3, %r14
    je .l207_40
    movq 40(%rbx), %rcx
    testq %rcx, %rcx
    je .l207_41
    cmpq 16(%rbx), %rax
    jae .l207_42
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %esi
    jmp .l207_40
.l207_34:
    xorl %eax, %eax
    jmp .l207_37
.l207_35:
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    testl %eax, %eax
    je .l207_43
.l207_37:
    leal -65(%rax), %ecx
    leal 32(%rax), %edx
    cmpl $26, %ecx
    cmovael %eax, %edx
    movl $1, %esi
    cmpl $120, %edx
    jne .l207_12
    incq 8(%rbx)
    addq $-2, %r14
    xorl %r12d, %r12d
    movl $112, %r15d
.l207_5:
    movq %r14, %r13
.l207_4:
    xorl %esi, %esi
.l207_12:
    movl %r15d, 20(%rsp)
    xorl %r15d, %r15d
.l207_44:
    xorl %eax, %eax
    movq %r13, %r14
    subq %r15, %r14
    je .l207_45
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l207_46
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l207_47
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l207_45
.l207_46:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l207_48
.l207_45:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
    leal -48(%rcx), %eax
    cmpl $10, %eax
    jae .l207_49
    jmp .l207_50
.l207_47:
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
    jns .l207_45
.l207_48:
    xorl %ecx, %ecx
.l207_49:
    testb %r12b, %r12b
    jne .l207_51
    leal -65(%rcx), %eax
    leal 32(%rcx), %edx
    cmpl $26, %eax
    cmovael %ecx, %edx
    addl $-97, %edx
    cmpl $6, %edx
    jae .l207_51
.l207_50:
    movl $1, %esi
    movl %ebp, %eax
    jmp .l207_52
.l207_51:
    cmpl $46, %ecx
    jne .l207_53
    movl $1, %eax
    testl %ebp, %ebp
    jne .l207_53
.l207_52:
    incq 8(%rbx)
    incq %r15
    movl %eax, %ebp
    jmp .l207_44
.l207_53:
    testl %esi, %esi
    je .l207_38
    cmpl 20(%rsp), %ecx
    jne .l207_38
    movq 8(%rbx), %rax
    incq %rax
    movq %rax, 8(%rbx)
    decq %r13
    subq %r15, %r13
    jne .l207_54
    xorl %r13d, %r13d
    jmp .l207_55
.l207_54:
    movq 40(%rbx), %rcx
    testq %rcx, %rcx
    je .l207_56
    cmpq 16(%rbx), %rax
    jae .l207_57
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    jmp .l207_58
.l207_56:
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %eax
    testl %eax, %eax
    jne .l207_58
    jmp .l207_55
.l207_57:
    movq %rbx, %rdi
    movq %rsi, %r15
    callq *%rcx
    movq %r15, %rsi
    testl %eax, %eax
    js .l207_55
.l207_58:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
    cmpl $43, %ecx
    je .l207_59
    cmpl $45, %ecx
    jne .l207_55
.l207_59:
    incq 8(%rbx)
    addq $-2, %r14
    movq %r14, %r13
    jmp .l207_55
.l207_60:
    incq 8(%rbx)
.l207_55:
    xorl %eax, %eax
    subq $1, %r13
    jb .l207_61
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l207_62
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l207_63
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l207_61
.l207_62:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    jne .l207_61
    jmp .l207_38
.l207_63:
    movq %rbx, %rdi
    movq %rsi, %r14
    callq *%rax
    movq %r14, %rsi
    testl %eax, %eax
    js .l207_38
.l207_61:
    leal -65(%rax), %ecx
    leal 32(%rax), %edx
    cmpl $26, %ecx
    cmovael %eax, %edx
    addl $-48, %edx
    cmpl $9, %edx
    jbe .l207_60
.l207_38:
    movl %esi, %eax
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l207_36:
    movq %rbx, %rdi
    callq *%rcx
    testl %eax, %eax
    jns .l207_37
.l207_43:
    movl $1, %esi
    jmp .l207_12
.l207_41:
    movq (%rbx), %rcx
    movzbl (%rcx,%rax), %esi
    testl %esi, %esi
    je .l207_64
.l207_40:
    leal -65(%rsi), %eax
    leal 32(%rsi), %ecx
    cmpl $26, %eax
    cmovael %esi, %ecx
    movl $1, %esi
    cmpl $105, %ecx
    jne .l207_38
    leaq -8(%r14), %rax
    movq %rax, 8(%rsp)
    negq %r14
    movb $105, %r15b
    movl $3, %r13d
    xorl %ebp, %ebp
.l207_65:
    movq %r14, %rcx
    movl $0, %eax
    addq %r13, %rcx
    je .l207_66
    movq 40(%rbx), %rax
    testq %rax, %rax
    je .l207_67
    movq 8(%rbx), %rcx
    cmpq 16(%rbx), %rcx
    jae .l207_68
    movq (%rbx), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l207_66
.l207_67:
    movq (%rbx), %rax
    movq 8(%rbx), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l207_69
.l207_66:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
.l207_70:
    movsbl %r15b, %eax
    cmpl %eax, %ecx
    jne .l207_71
    incq 8(%rbx)
    decq %r12
    movb .l207_72-2(%r13), %r15b
    testb %r15b, %r15b
    sete %bpl
    incq %r13
    cmpq $8, %r13
    jne .l207_65
    jmp .l207_73
.l207_68:
    movq %rbx, %rdi
    callq *%rax
    testl %eax, %eax
    jns .l207_66
.l207_69:
    xorl %ecx, %ecx
    jmp .l207_70
.l207_73:
    movq 8(%rsp), %r12
.l207_71:
    cmpq $-1, %r12
    jmp .l207_39
.l207_42:
    movq %rbx, %rdi
    callq *%rcx
    movl %eax, %esi
    testl %eax, %eax
    jns .l207_40
.l207_64:
    movl $1, %esi
    jmp .l207_38
    .section .rodata
.l207_23:
    .asciz "inf"
.l207_32:
    .asciz "nan"
.l207_72:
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
    je .l208_0
    movq %rdi, %r15
    movq %rdx, 88(%rsp)
    movl %ecx, 100(%rsp)
    xorl %r14d, %r14d
.l208_1:
    movzbl %sil, %edi
    callq isspace
    testl %eax, %eax
    je .l208_2
.l208_3:
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l208_4
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l208_5
    movq (%r15), %rax
    movzbl (%rax,%rcx), %edi
    jmp .l208_6
.l208_4:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    cmpl $1, %eax
    movl $0, %edi
    sbbl %edi, %edi
    orl %eax, %edi
    jmp .l208_6
.l208_5:
    movq %r15, %rdi
    callq *%rax
    movl %eax, %edi
.l208_6:
    callq isspace
    testl %eax, %eax
    je .l208_7
    incq 8(%r15)
    jmp .l208_3
.l208_2:
    movb (%rbp), %al
    cmpb $37, %al
    jne .l208_8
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
    ja .l208_9
    xorl %r12d, %r12d
.l208_10:
    leaq (%r12,%r12,4), %rcx
    movsbq %al, %rax
    leaq (%rax,%rcx,2), %r12
    addq $-48, %r12
    movsbl 1(%rbx), %eax
    incq %rbx
    movl %eax, %ecx
    addl $-48, %ecx
    cmpl $10, %ecx
    jb .l208_10
    jmp .l208_11
.l208_8:
    movq 40(%r15), %rcx
    testq %rcx, %rcx
    je .l208_12
    movq 8(%r15), %rdx
    cmpq 16(%r15), %rdx
    jae .l208_13
    movq (%r15), %rcx
    movzbl (%rcx,%rdx), %ecx
    jmp .l208_14
.l208_9:
    xorl %r12d, %r12d
.l208_11:
    leaq 1(%rbx), %rbp
    addq $2, %rbx
    movl $4, %r13d
    movl $0, 40(%rsp)
.l208_15:
    movzbl %al, %edx
    leal -106(%rdx), %esi
    cmpl $16, %esi
    ja .l208_16
    movl $8, %ecx
    btl %esi, %edi
    jae .l208_17
.l208_18:
    movb (%rbp), %al
    incq %rbp
    incq %rbx
    movl %ecx, %r13d
    jmp .l208_15
.l208_17:
    cmpl $2, %esi
    jne .l208_19
    incl 40(%rsp)
    jmp .l208_18
.l208_19:
    cmpl $4, %esi
    je .l208_20
.l208_16:
    cmpl $76, %edx
    je .l208_21
    cmpl $104, %edx
    jne .l208_22
    movl %r13d, %ecx
    shrl $31, %ecx
    addl %r13d, %ecx
    sarl %ecx
    jmp .l208_18
.l208_21:
    movl $16, %ecx
    jmp .l208_18
.l208_20:
    decq %rbp
    cmpb $42, 14(%rsp)
    jne .l208_23
    movq 16(%rsp), %r14
    jmp .l208_7
.l208_22:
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
    je .l208_24
    cmpl $99, 24(%rsp)
    je .l208_24
    jmp .l208_25
.l208_26:
    incq 8(%r15)
.l208_25:
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l208_27
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l208_28
    movq (%r15), %rax
    movzbl (%rax,%rcx), %edi
    jmp .l208_29
.l208_27:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    cmpl $1, %eax
    movl $0, %edi
    sbbl %edi, %edi
    orl %eax, %edi
    jmp .l208_29
.l208_28:
    movq %r15, %rdi
    callq *%rax
    movl %eax, %edi
.l208_29:
    callq isspace
    testl %eax, %eax
    jne .l208_26
.l208_24:
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l208_30
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l208_31
    movq (%r15), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l208_32
.l208_12:
    movq (%r15), %rcx
    movq 8(%r15), %rdx
    movzbl (%rcx,%rdx), %edx
    cmpl $1, %edx
    movl $0, %ecx
    sbbl %ecx, %ecx
    orl %edx, %ecx
    jmp .l208_14
.l208_13:
    movq %r15, %rdi
    callq *%rcx
    movl %eax, %ecx
    movb (%rbp), %al
.l208_14:
    movzbl %al, %eax
    cmpl %eax, %ecx
    jne .l208_33
    incq 8(%r15)
    jmp .l208_7
.l208_23:
    movq 88(%rsp), %rdx
    movl (%rdx), %ecx
    cmpq $40, %rcx
    movq 16(%rsp), %r14
    ja .l208_34
    movq %rcx, %rax
    addq 16(%rdx), %rax
    addl $8, %ecx
    movl %ecx, (%rdx)
    jmp .l208_35
.l208_30:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    jne .l208_32
    jmp .l208_36
.l208_31:
    movq %r15, %rdi
    callq *%rax
    testl %eax, %eax
    js .l208_36
.l208_32:
    leaq -1(%rbp), %rcx
    movq %rcx, 32(%rsp)
    movq 24(%rsp), %rcx
    cmpl $37, %ecx
    jne .l208_37
    cmpl $37, %eax
    jne .l208_38
    incq 8(%r15)
.l208_39:
    movq 16(%rsp), %r14
    movq 32(%rsp), %rbp
    jmp .l208_7
.l208_37:
    cmpl $99, %ecx
    movl $2147483647, %esi
    movl $1, %eax
    cmoveq %rax, %rsi
    testq %r12, %r12
    cmovneq %r12, %rsi
    leal -91(%rcx), %eax
    cmpl $24, %eax
    ja .l208_40
    movl $16777473, %ecx
    btl %eax, %ecx
    jae .l208_40
    cmpb $42, 14(%rsp)
    jne .l208_41
    xorl %r11d, %r11d
    movq 24(%rsp), %r13
    jmp .l208_42
.l208_34:
    movq 8(%rdx), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%rdx)
.l208_35:
    movq (%rax), %rax
    movq 8(%r15), %rdx
    cmpl $0, 48(%r15)
    je .l208_43
    testq %rdx, %rdx
    je .l208_43
    movq (%r15), %rsi
    xorl %edi, %edi
    movq %rdx, %rcx
.l208_44:
    movb (%rsi,%rdi), %r8b
    andb $-64, %r8b
    xorl %r9d, %r9d
    cmpb $-128, %r8b
    sete %r9b
    subq %r9, %rcx
    incq %rdi
    cmpq %rdi, %rdx
    jne .l208_44
    jmp .l208_45
.l208_43:
    movq %rdx, %rcx
.l208_45:
    cmpl $8, %r13d
    movl $8, %edx
    cmovgel %edx, %r13d
    cmpl $2, %r13d
    je .l208_46
    cmpl $4, %r13d
    je .l208_47
    cmpl $8, %r13d
    jne .l208_48
    movq %rcx, (%rax)
    jmp .l208_7
.l208_41:
    movq 88(%rsp), %rdx
    movl (%rdx), %ecx
    cmpq $40, %rcx
    ja .l208_49
    movq %rcx, %rax
    addq 16(%rdx), %rax
    addl $8, %ecx
    movl %ecx, (%rdx)
    jmp .l208_50
.l208_47:
    movl %ecx, (%rax)
    jmp .l208_7
.l208_46:
    movw %cx, (%rax)
    jmp .l208_7
.l208_48:
    movb %cl, (%rax)
    jmp .l208_7
.l208_40:
    movq 24(%rsp), %rcx
    leal -65(%rcx), %eax
    cmpl $26, %eax
    movq 48(%rsp), %rbx
    cmovael %ecx, %ebx
    leal -97(%rbx), %eax
    cmpl $23, %eax
    ja .l208_38
    movl $9486602, %ecx
    btl %eax, %ecx
    jae .l208_51
    cmpl $8, %r13d
    movl $8, %eax
    cmovgel %eax, %r13d
    cmpl $100, %ebx
    sete %r8b
    cmpl $105, %ebx
    sete 40(%rsp)
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l208_52
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l208_53
    movq (%r15), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l208_54
.l208_49:
    movq 8(%rdx), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%rdx)
.l208_50:
    movq 24(%rsp), %r13
    movq (%rax), %r11
.l208_42:
    cmpl $91, %r13d
    jne .l208_55
    xorl %eax, %eax
    cmpb $94, (%rbp)
    sete %al
    movb (%rbp,%rax), %cl
    movq %rbp, 32(%rsp)
.l208_56:
    testb %cl, %cl
    je .l208_38
    movq 32(%rsp), %rdx
    movb 1(%rdx,%rax), %cl
    incq %rdx
    movq %rdx, 32(%rsp)
    cmpb $93, %cl
    jne .l208_56
    addq %rax, 32(%rsp)
.l208_55:
    movq $0, 104(%rsp)
    movb $1, %al
    movl %eax, 48(%rsp)
.l208_57:
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l208_58
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l208_59
    movq (%r15), %rax
    movzbl (%rax,%rcx), %r12d
    jmp .l208_60
.l208_58:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    cmpl $1, %eax
    movl $0, %r12d
    sbbl %r12d, %r12d
    orl %eax, %r12d
    jmp .l208_60
.l208_59:
    movq %r15, %rdi
    movq %rsi, %r12
    movq %r11, %r13
    callq *%rax
    movq %r13, %r11
    movq 24(%rsp), %r13
    movq %r12, %rsi
    movl %eax, %r12d
.l208_60:
    cmpl $0, 48(%r15)
    je .l208_61
    testl %r12d, %r12d
    js .l208_61
    movl %r12d, %eax
    andl $192, %eax
    cmpl $128, %eax
    jne .l208_62
    xorl %r14d, %r14d
    jmp .l208_63
.l208_61:
    testl %r12d, %r12d
    js .l208_64
.l208_62:
    testq %rsi, %rsi
    je .l208_64
    cmpl $115, %r13d
    jne .l208_65
    movl %r12d, %edi
    movq %rsi, %r13
    movq %r11, %r14
    callq isspace
    movq %r14, %r11
    movq %r13, %rsi
    movq 24(%rsp), %r13
    movq $-1, %r14
    testl %eax, %eax
    je .l208_63
    jmp .l208_64
.l208_65:
    movq $-1, %r14
    cmpl $91, %r13d
    jne .l208_63
    movb (%rbp), %al
    xorl %ecx, %ecx
    cmpb $94, %al
    sete %cl
    leaq (%rcx,%rbp), %rdx
    cmpq 32(%rsp), %rdx
    jae .l208_66
    movq %rbx, %r10
    movq %rdx, %rdi
.l208_67:
    movzbl -1(%r10,%rcx), %r8d
    cmpl $45, %r8d
    jne .l208_68
    cmpq %rdx, %rdi
    jbe .l208_68
    leaq (%r10,%rcx), %r9
    cmpq 32(%rsp), %r9
    jae .l208_68
    movzbl -2(%r10,%rcx), %r8d
    cmpl %r8d, %r12d
    jl .l208_69
    movzbl (%r9), %r8d
    cmpl %r8d, %r12d
    ja .l208_69
    jmp .l208_70
.l208_68:
    cmpl %r8d, %r12d
    je .l208_70
.l208_69:
    incq %rdi
    incq %r10
    cmpq 32(%rsp), %rdi
    jb .l208_67
.l208_66:
    cmpb $94, %al
    movq $-1, %r14
    je .l208_63
    jmp .l208_64
.l208_70:
    cmpb $94, %al
    movq $-1, %r14
    je .l208_64
.l208_63:
    testq %r11, %r11
    je .l208_71
    cmpl $0, 40(%rsp)
    je .l208_72
    movq %rsi, %r13
    movb %r12b, 64(%rsp)
    movl $1, %edx
    movq %r11, %rdi
    leaq 64(%rsp), %rsi
    leaq 104(%rsp), %rcx
    movq %r11, %r12
    callq mbrtowc
    cmpq $-1, %rax
    je .l208_73
    shrq $61, %rax
    notl %eax
    andl $4, %eax
    addq %rax, %r12
    movq %r13, %rsi
    movq 24(%rsp), %r13
    movq %r12, %r11
    jmp .l208_74
.l208_71:
    xorl %r11d, %r11d
    jmp .l208_74
.l208_72:
    movb %r12b, (%r11)
    incq %r11
.l208_74:
    addq %r14, %rsi
    incq 8(%r15)
    movl $0, 48(%rsp)
    jmp .l208_57
.l208_64:
    movl $1, %edx
    testb $1, 48(%rsp)
    je .l208_75
    movq 16(%rsp), %r14
    movl %r14d, %eax
    jmp .l208_76
.l208_75:
    cmpl $99, %r13d
    movq 32(%rsp), %rbp
    je .l208_77
    testq %r11, %r11
    je .l208_77
    cmpl $0, 40(%rsp)
    je .l208_78
    movl $0, (%r11)
    jmp .l208_77
.l208_73:
    movq 16(%rsp), %r14
    cmpl $1, %r14d
    movl $0, %eax
    sbbl %eax, %eax
    orl %r14d, %eax
    movl $1, %edx
    jmp .l208_76
.l208_51:
    movl $113, %ecx
    btl %eax, %ecx
    jae .l208_38
    movq 8(%r15), %r12
    movq %r15, %rdi
    callq __lasm_float_text
    testl %eax, %eax
    je .l208_38
    cmpb $42, 14(%rsp)
    je .l208_39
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
    ja .l208_79
    movq %rcx, %rax
    addq 16(%rdx), %rax
    addl $8, %ecx
    movl %ecx, (%rdx)
    jmp .l208_80
.l208_52:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l208_81
.l208_54:
    leal -65(%rax), %ecx
    leal 32(%rax), %ebp
    cmpl $26, %ecx
    cmovael %eax, %ebp
    jmp .l208_82
.l208_53:
    movq %r15, %rdi
    movq %rsi, %r14
    movl %r8d, %ebp
    callq *%rax
    movl %ebp, %r8d
    movq %r14, %rsi
    testl %eax, %eax
    jns .l208_54
.l208_81:
    xorl %ebp, %ebp
.l208_82:
    xorl %edi, %edi
    cmpl $105, %ebx
    je .l208_83
    movl $8, %edi
    cmpl $111, %ebx
    je .l208_83
    movl %ebx, %eax
    andl $-9, %eax
    movl $16, %edi
    cmpl $112, %eax
    je .l208_83
    xorl %eax, %eax
    cmpl $98, %ebx
    setne %al
    leal 2(,%rax,8), %edi
.l208_83:
    cmpl $45, %ebp
    movl %ebp, 60(%rsp)
    je .l208_84
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l208_85
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l208_86
    movq (%r15), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l208_87
.l208_78:
    movb $0, (%r11)
.l208_77:
    xorl %eax, %eax
    cmpb $42, 14(%rsp)
    setne %al
    movq 16(%rsp), %r14
    addl %eax, %r14d
    movl $4, %edx
    movl 84(%rsp), %eax
    jmp .l208_88
.l208_85:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    jne .l208_87
    jmp .l208_89
.l208_86:
    movl %edi, 24(%rsp)
    movq %r15, %rdi
    movq %rsi, %r14
    movl %r8d, %r12d
    callq *%rax
    movl %r12d, %r8d
    movl 24(%rsp), %edi
    movq %r14, %rsi
    testl %eax, %eax
    js .l208_89
.l208_87:
    leal -65(%rax), %ecx
    leal 32(%rax), %edx
    cmpl $26, %ecx
    cmovael %eax, %edx
    cmpl $43, %edx
    jne .l208_89
.l208_84:
    incq 8(%r15)
    decq %rsi
    je .l208_90
.l208_89:
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l208_91
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l208_92
    movq (%r15), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l208_93
.l208_91:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    jne .l208_93
    jmp .l208_94
.l208_90:
    xorl %eax, %eax
    xorl %esi, %esi
    jmp .l208_93
.l208_92:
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
    js .l208_94
.l208_93:
    leal -65(%rax), %ecx
    leal 32(%rax), %edx
    cmpl $26, %ecx
    cmovael %eax, %edx
    cmpl $48, %edx
    jne .l208_94
    movq 8(%r15), %rax
    incq %rax
    movq %rax, 8(%r15)
    movq %rsi, %r14
    decq %r14
    je .l208_95
    movq 40(%r15), %rcx
    testq %rcx, %rcx
    je .l208_96
    cmpq 16(%r15), %rax
    jae .l208_97
    movq (%r15), %rcx
    movzbl (%rcx,%rax), %eax
    jmp .l208_98
.l208_94:
    testl %edi, %edi
    movl $10, %eax
    cmovel %eax, %edi
    xorl %r9d, %r9d
    jmp .l208_99
.l208_95:
    xorl %eax, %eax
    jmp .l208_98
.l208_79:
    movq 8(%rdx), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%rdx)
.l208_80:
    movq (%rax), %rax
    cmpl $16, %r13d
    jne .l208_100
    movl $0, 72(%rsp)
    movq $0, 64(%rsp)
    movl 104(%rsp), %ecx
    testl %ecx, %ecx
    je .l208_101
    cmpl $1, %ecx
    movq 16(%rsp), %r14
    jne .l208_102
    movl 112(%rsp), %edx
    cmpl $2147483647, %edx
    jne .l208_103
.l208_102:
    xorl %edx, %edx
    cmpl $3, %ecx
    sete %dl
    orl $-2, %edx
    shll $30, %edx
    movl %edx, 68(%rsp)
    movl $32767, %ecx
    jmp .l208_104
.l208_100:
    movl 104(%rsp), %edx
    cmpl $0, 40(%rsp)
    je .l208_105
    cmpl $3, %edx
    movq 16(%rsp), %r14
    je .l208_106
    movabsq $9218868437227405312, %rcx
    cmpl $2, %edx
    je .l208_107
    cmpl $1, %edx
    jne .l208_108
    movl 112(%rsp), %edx
    cmpl $2147483647, %edx
    je .l208_107
    addl $1022, %edx
    shlq $52, %rdx
    addq 116(%rsp), %rdx
    movq %rdx, %rcx
    jmp .l208_107
.l208_96:
    movq (%r15), %rcx
    movzbl (%rcx,%rax), %eax
    testl %eax, %eax
    jne .l208_98
    jmp .l208_109
.l208_97:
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
    js .l208_109
.l208_98:
    leal -65(%rax), %edx
    leal 32(%rax), %ecx
    cmpl $26, %edx
    cmovael %eax, %ecx
    testb $10, %dil
    jne .l208_110
    cmpl $120, %ecx
    jne .l208_110
    incq 8(%r15)
    addq $-2, %rsi
    movl $16, %edi
    jmp .l208_111
.l208_110:
    cmpl $7, %edi
    ja .l208_109
    cmpl $0, 100(%rsp)
    je .l208_109
    cmpl $98, %ecx
    jne .l208_109
    incq 8(%r15)
    addq $-2, %rsi
    movl $2, %edi
.l208_111:
    movl $1, %r9d
.l208_99:
    movq %rsi, %r14
.l208_112:
    cmpl $105, %ebx
    je .l208_113
    movq $-1, %r12
    cmpl $100, %ebx
    jne .l208_114
.l208_113:
    movabsq $9223372036854775807, %rax
    leaq 1(%rax), %r12
    cmpl $45, %ebp
    cmovneq %rax, %r12
.l208_114:
    movq %rbx, 48(%rsp)
    orb 40(%rsp), %r8b
    movb %r8b, 15(%rsp)
    movl %edi, %r8d
    xorl %ebp, %ebp
    xorl %ebx, %ebx
    movl %edi, 24(%rsp)
    movq %r8, 144(%rsp)
.l208_115:
    movl $0, %eax
    subq $1, %r14
    jb .l208_116
    movq 40(%r15), %rax
    testq %rax, %rax
    je .l208_117
    movq 8(%r15), %rcx
    cmpq 16(%r15), %rcx
    jae .l208_118
    movq (%r15), %rax
    movzbl (%rax,%rcx), %eax
    jmp .l208_116
.l208_117:
    movq (%r15), %rax
    movq 8(%r15), %rcx
    movzbl (%rax,%rcx), %eax
    testl %eax, %eax
    je .l208_119
.l208_116:
    leal -65(%rax), %ecx
    leal 32(%rax), %edx
    cmpl $26, %ecx
    cmovael %eax, %edx
    leal -48(%rdx), %ecx
    cmpl $10, %ecx
    jae .l208_120
    jmp .l208_121
.l208_118:
    movq %r15, %rdi
    movq %r14, 40(%rsp)
    movl %r9d, %r14d
    callq *%rax
    movq 144(%rsp), %r8
    movl %r14d, %r9d
    movq 40(%rsp), %r14
    movl 24(%rsp), %edi
    testl %eax, %eax
    jns .l208_116
.l208_119:
    xorl %edx, %edx
.l208_120:
    leal -65(%rdx), %eax
    leal 32(%rdx), %ecx
    cmpl $26, %eax
    cmovael %edx, %ecx
    leal -97(%rcx), %eax
    cmpl $5, %eax
    ja .l208_122
    addl $-87, %ecx
.l208_121:
    cmpl %edi, %ecx
    jae .l208_122
    movq %rbp, %rax
    mulq %r8
    movl $1, %r9d
    movl $1, %edx
    movq %rax, %rbp
    jo .l208_123
    movl %ecx, %eax
    leaq (%rax,%rbp), %rsi
    movl $1, %ecx
    cmpq %r12, %rsi
    ja .l208_124
    movl %ebx, %ecx
.l208_124:
    addq %rax, %rbp
    jb .l208_123
    movl %ecx, %edx
.l208_123:
    incq 8(%r15)
    movl %edx, %ebx
    jmp .l208_115
.l208_122:
    testl %ebx, %ebx
    je .l208_125
    movl $34, __lasm_errno(%rip)
    movq %r12, %rbp
.l208_125:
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
    je .l208_76
    cmpb $42, 14(%rsp)
    movq 32(%rsp), %rbp
    je .l208_88
    movq 88(%rsp), %rsi
    movl (%rsi), %edx
    cmpq $40, %rdx
    ja .l208_126
    movq %rdx, %rax
    addq 16(%rsi), %rax
    addl $8, %edx
    movl %edx, (%rsi)
    jmp .l208_127
.l208_76:
    movq 32(%rsp), %rbp
.l208_88:
    movl %eax, 84(%rsp)
    cmpl $4, %edx
    jne .l208_128
.l208_7:
    movb 1(%rbp), %sil
    incq %rbp
    movl %r14d, %eax
    testb %sil, %sil
    jne .l208_1
    jmp .l208_128
.l208_126:
    movq 8(%rsi), %rax
    leaq 8(%rax), %rdx
    movq %rdx, 8(%rsi)
.l208_127:
    movq 48(%rsp), %rdx
    cmpl $112, %edx
    movq (%rax), %rax
    movl $8, %edx
    cmovel %edx, %r13d
    cmpl $2, %r13d
    je .l208_129
    cmpl $4, %r13d
    je .l208_130
    cmpl $8, %r13d
    jne .l208_131
    movq %rcx, (%rax)
    jmp .l208_132
.l208_109:
    testl %edi, %edi
    movl $8, %eax
    cmovel %eax, %edi
    movl $1, %r9d
    jmp .l208_112
.l208_130:
    movl %ecx, (%rax)
    jmp .l208_132
.l208_129:
    movw %cx, (%rax)
    jmp .l208_132
.l208_131:
    movb %cl, (%rax)
    jmp .l208_132
.l208_105:
    cmpl $3, %edx
    movq 16(%rsp), %r14
    je .l208_133
    movl $2139095040, %ecx
    cmpl $2, %edx
    je .l208_134
    cmpl $1, %edx
    jne .l208_135
    movl 112(%rsp), %edx
    cmpl $2147483647, %edx
    je .l208_134
    shll $23, %edx
    movl 116(%rsp), %ecx
    addl %edx, %ecx
    addl $1056964608, %ecx
    jmp .l208_134
.l208_101:
    movq 16(%rsp), %r14
    jmp .l208_104
.l208_103:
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
.l208_104:
    movl 108(%rsp), %edx
    shll $15, %edx
    orl %ecx, %edx
    movl %edx, 72(%rsp)
    fldt 64(%rsp)
    fstpt (%rax)
    jmp .l208_132
.l208_106:
    movabsq $9221120237041090560, %rcx
    jmp .l208_107
.l208_108:
    xorl %ecx, %ecx
.l208_107:
    movl 108(%rsp), %edx
    shlq $63, %rdx
    orq %rcx, %rdx
    movq %rdx, (%rax)
    jmp .l208_132
.l208_133:
    movl $2143289344, %ecx
    jmp .l208_134
.l208_135:
    xorl %ecx, %ecx
.l208_134:
    movl 108(%rsp), %edx
    shll $31, %edx
    orl %ecx, %edx
    movl %edx, (%rax)
.l208_132:
    incl %r14d
    jmp .l208_7
.l208_0:
    xorl %eax, %eax
    jmp .l208_128
.l208_38:
    movq 16(%rsp), %rax
    jmp .l208_128
.l208_33:
    xorl %eax, %eax
    cmpl $1, %r14d
    sbbl %eax, %eax
    orl %r14d, %eax
    testl %ecx, %ecx
    cmovnsl %r14d, %eax
    jmp .l208_128
.l208_36:
    xorl %eax, %eax
    movq 16(%rsp), %rcx
    cmpl $1, %ecx
    sbbl %eax, %eax
    orl %ecx, %eax
.l208_128:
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
    js .l209_0
    movq (%r14), %rax
    movq 16(%r14), %rcx
    cmpq 24(%r14), %rcx
    jne .l209_1
    leaq (%rcx,%rcx), %rdx
    testq %rcx, %rcx
    movl $256, %r15d
    cmovneq %rdx, %r15
    movq %rax, %rdi
    movq %r15, %rsi
    callq realloc
    testq %rax, %rax
    je .l209_2
    movq %rax, (%r14)
    movq %r15, 24(%r14)
    movq 16(%r14), %rcx
.l209_1:
    leaq 1(%rcx), %rdx
    movq %rdx, 16(%r14)
    movb %bl, (%rax,%rcx)
.l209_0:
    movl %ebx, %eax
    popq %rbx
    popq %r14
    popq %r15
    retq
.l209_2:
    movq 32(%r14), %rsi
    movl %ebx, %edi
    callq ungetc
    movl $-1, %ebx
    jmp .l209_0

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
    jae .l210_0
    movq 8(%rsp), %rcx
    movzbl (%rcx,%rax), %edi
    movq %rbx, %rsi
    callq ungetc
.l210_0:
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
    je .l212_0
    movaps %xmm0, 128(%rsp)
    movaps %xmm1, 144(%rsp)
    movaps %xmm2, 160(%rsp)
    movaps %xmm3, 176(%rsp)
    movaps %xmm4, 192(%rsp)
    movaps %xmm5, 208(%rsp)
    movaps %xmm6, 224(%rsp)
    movaps %xmm7, 240(%rsp)
.l212_0:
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
    je .l214_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l214_0:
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
    je .l216_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l216_0:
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
    je .l218_0
    movaps %xmm0, 128(%rsp)
    movaps %xmm1, 144(%rsp)
    movaps %xmm2, 160(%rsp)
    movaps %xmm3, 176(%rsp)
    movaps %xmm4, 192(%rsp)
    movaps %xmm5, 208(%rsp)
    movaps %xmm6, 224(%rsp)
    movaps %xmm7, 240(%rsp)
.l218_0:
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
    je .l220_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l220_0:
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
    je .l222_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l222_0:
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
    je .l224_0
    movaps %xmm0, 128(%rsp)
    movaps %xmm1, 144(%rsp)
    movaps %xmm2, 160(%rsp)
    movaps %xmm3, 176(%rsp)
    movaps %xmm4, 192(%rsp)
    movaps %xmm5, 208(%rsp)
    movaps %xmm6, 224(%rsp)
    movaps %xmm7, 240(%rsp)
.l224_0:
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
    je .l226_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l226_0:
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
    je .l228_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l228_0:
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
    je .l229_0
    leaq -136(%rbp), %rsi
    movq %r13, (%rsi)
    xorl %edi, %edi
    movq $-1, %rdx
    xorl %ecx, %ecx
    xorl %r8d, %r8d
    callq wcsnrtombs
    movq %rax, %r15
.l229_0:
    movl $-1, %ebx
    testq %r14, %r14
    js .l229_1
    testq %r15, %r15
    js .l229_1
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
    je .l229_2
    incq %r15
    xorl %edi, %edi
    movq %r15, %rsi
    callq realloc
    testq %rax, %rax
    je .l229_3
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
    jmp .l229_4
.l229_2:
    movq %r12, %rdi
    movq %rbx, %rsi
    movq -56(%rbp), %rdx
    movl -44(%rbp), %ecx
    movl $1, %r8d
    callq __lasm_scan_file
    movl %eax, %ebx
    jmp .l229_4
.l229_3:
    movl $-1, %ebx
.l229_4:
    movq -64(%rbp), %rsp
.l229_1:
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
    je .l231_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l231_0:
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
    je .l233_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l233_0:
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
    je .l235_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l235_0:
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
    je .l237_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l237_0:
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
    je .l239_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l239_0:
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
    je .l241_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l241_0:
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
    je .l243_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l243_0:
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
    je .l245_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l245_0:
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
    je .l247_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l247_0:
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
    movl $.l249_0, %r10d
    cmovneq %rsi, %r10
    cmoveq %rsi, %rdi
    movq $-2, %rax
    testq %r9, %r9
    je .l249_1
    pushq %rbp
    pushq %r15
    pushq %r14
    pushq %r13
    pushq %r12
    pushq %rbx
    movl 4(%r8), %edx
    testl %edx, %edx
    je .l249_2
    movl (%r8), %esi
    xorl %r11d, %r11d
.l249_3:
    leal (%r11,%rdx), %ebx
    subl %r9d, %ebx
    leal -1(%rdx), %ecx
    leaq (%r11,%rcx), %r14
    incq %r14
    leal (%rdx,%rdx,2), %ecx
    leal -6(,%rcx,2), %ecx
.l249_4:
    cmpq %r11, %r9
    je .l249_5
    movzbl (%r10,%r11), %ebp
    movl %ebp, %r15d
    andl $-64, %r15d
    cmpl $128, %r15d
    jne .l249_6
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
    jne .l249_7
    cmpb $3, %dl
    je .l249_8
    movzbl %dl, %r12d
    cmpl $2, %r12d
    jne .l249_7
    cmpl $2048, %r15d
    jb .l249_6
    andl $-2048, %r15d
    cmpl $55296, %r15d
    jne .l249_7
    jmp .l249_6
.l249_8:
    addl $-1114112, %r15d
    cmpl $-1048576, %r15d
    jb .l249_6
.l249_7:
    decl %edx
    addl $-6, %ecx
    incq %r11
    testl %edx, %edx
    jne .l249_4
    movq $0, (%r8)
    testq %rdi, %rdi
    je .l249_9
    movl %ebp, (%rdi)
.l249_9:
    movq %r14, %rax
    jmp .l249_10
.l249_2:
    movzbl (%r10), %esi
    testb %sil, %sil
    js .l249_11
    testq %rdi, %rdi
    je .l249_12
    movl %esi, (%rdi)
.l249_12:
    xorl %eax, %eax
    testl %esi, %esi
    setne %al
    jmp .l249_10
.l249_5:
    movl %esi, (%r8)
    movl %ebx, 4(%r8)
    jmp .l249_10
.l249_11:
    cmpb $-62, %sil
    jae .l249_13
.l249_6:
    movq $0, (%r8)
    movl $84, __lasm_errno(%rip)
    movq $-1, %rax
.l249_10:
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
.l249_1:
    retq
.l249_13:
    movl $1, %edx
    cmpb $-32, %sil
    jb .l249_14
    movl $2, %edx
    cmpb $-16, %sil
    jb .l249_14
    movl $3, %edx
    cmpb $-12, %sil
    ja .l249_6
.l249_14:
    movl $63, %r11d
    movl %edx, %ecx
    shrl %cl, %r11d
    andl %esi, %r11d
    movl %edx, %esi
    shll $24, %esi
    orl %r11d, %esi
    movl $1, %r11d
    jmp .l249_3
    .section .rodata
.l249_0:
    .zero 1
    .balign 4

wcrtomb:
    movl $1, %eax
    testq %rdi, %rdi
    je .l250_0
    cmpl $127, %esi
    ja .l250_1
    movb %sil, (%rdi)
    retq
.l250_1:
    cmpl $1114111, %esi
    ja .l250_2
    movl %esi, %eax
    andl $2095104, %eax
    cmpl $55296, %eax
    je .l250_2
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
.l250_3:
    movl %esi, %r9d
    shrl %cl, %r9d
    andb $63, %r9b
    orb $-128, %r9b
    movb %r9b, 1(%rdi,%r8)
    addl $-6, %ecx
    incq %r8
    cmpq %r8, %rdx
    jne .l250_3
.l250_0:
    retq
.l250_2:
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
    je .l252_0
    xorl %eax, %eax
    cmpl $0, 4(%rdi)
    sete %al
    retq
.l252_0:
    movl $1, %eax
    retq

__ctype_get_mb_cur_max:
    movl $4, %eax
    retq

mbtowc:
    pushq %rax
    movq $0, (%rsp)
    testq %rsi, %rsi
    je .l254_0
    movq %rsp, %rcx
    callq mbrtowc
    movq %rax, %rcx
    testq %rax, %rax
    movq $-1, %rax
    cmovnsq %rcx, %rax
    jmp .l254_1
.l254_0:
    xorl %eax, %eax
.l254_1:
    popq %rcx
    retq

mblen:
    pushq %rax
    movq $0, (%rsp)
    testq %rdi, %rdi
    je .l255_0
    movq %rsi, %rdx
    movq %rdi, %rsi
    movq %rsp, %rcx
    xorl %edi, %edi
    callq mbrtowc
    movq %rax, %rcx
    testq %rax, %rax
    movq $-1, %rax
    cmovnsq %rcx, %rax
    jmp .l255_1
.l255_0:
    xorl %eax, %eax
.l255_1:
    popq %rcx
    retq

wctomb:
    testq %rdi, %rdi
    je .l256_0
    pushq %rax
    callq wcrtomb
    addq $8, %rsp
    retq
.l256_0:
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
    jne .l257_0
    cmpq %rbx, %r15
    jae .l257_0
    movq %r8, %r13
    xorl %r14d, %r14d
.l257_1:
    movq %rbx, %rdx
    subq %r15, %rdx
    leaq 12(%rsp), %rdi
    movq %r15, %rsi
    movq %r13, %rcx
    callq mbrtowc
    cmpq $-2, %rax
    je .l257_2
    testq %rax, %rax
    js .l257_3
    testq %r12, %r12
    je .l257_4
    movl 12(%rsp), %ecx
    movl %ecx, (%r12,%r14,4)
    testq %rax, %rax
    jne .l257_5
    jmp .l257_6
.l257_4:
    testq %rax, %rax
    je .l257_7
.l257_5:
    testq %r12, %r12
    sete %cl
    addq %rax, %r15
    incq %r14
    cmpq %rbp, %r14
    setb %al
    orb %cl, %al
    cmpb $1, %al
    jne .l257_0
    cmpq %rbx, %r15
    jb .l257_1
    jmp .l257_0
.l257_2:
    movq %rbx, %r15
    jmp .l257_0
.l257_3:
    movq $-1, %r14
.l257_0:
    testq %r12, %r12
    je .l257_7
.l257_8:
    movq 16(%rsp), %rax
    movq %r15, (%rax)
.l257_7:
    movq %r14, %rax
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l257_6:
    xorl %r15d, %r15d
    jmp .l257_8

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
    je .l260_0
    movq %rcx, %r12
    movq %rdx, %r13
    xorl %r14d, %r14d
    leaq 12(%rsp), %rbp
.l260_1:
    movl (%rbx), %esi
    movq %rbp, %rdi
    callq wcrtomb
    testq %rax, %rax
    js .l260_2
    leaq (%rax,%r14), %rcx
    testq %r15, %r15
    je .l260_3
    cmpq %r12, %rcx
    ja .l260_4
.l260_3:
    testq %r15, %r15
    je .l260_5
    testq %rax, %rax
    je .l260_5
    leaq (%r15,%r14), %rdx
    xorl %esi, %esi
.l260_6:
    movb 12(%rsp,%rsi), %dil
    movb %dil, (%rdx,%rsi)
    incq %rsi
    cmpq %rax, %rsi
    jl .l260_6
.l260_5:
    cmpl $0, (%rbx)
    je .l260_7
    decq %r13
    addq $4, %rbx
    movq %rcx, %r14
    testq %r13, %r13
    jne .l260_1
    jmp .l260_8
.l260_0:
    xorl %ecx, %ecx
.l260_8:
    movq %rcx, %r14
    jmp .l260_9
.l260_2:
    movq $-1, %r14
.l260_9:
    testq %r15, %r15
    je .l260_10
.l260_4:
    movq 16(%rsp), %rax
    movq %rbx, (%rax)
.l260_10:
    movq %r14, %rax
    addq $24, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l260_7:
    testq %r15, %r15
    je .l260_10
    xorl %ebx, %ebx
    jmp .l260_4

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
.l267_0:
    cmpl $0, 4(%rdi,%rax,4)
    leaq 1(%rax), %rax
    jne .l267_0
    retq

wcsnlen:
    xorl %eax, %eax
    testq %rsi, %rsi
    je .l268_0
.l268_1:
    cmpl $0, (%rdi,%rax,4)
    je .l268_0
    incq %rax
    cmpq %rax, %rsi
    jne .l268_1
    movq %rsi, %rax
.l268_0:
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
    je .l271_0
    xorl %ecx, %ecx
.l271_1:
    movl %esi, (%rax,%rcx,4)
    incq %rcx
    cmpq %rcx, %rdx
    jne .l271_1
.l271_0:
    retq

wmemchr:
    testq %rdx, %rdx
    je .l272_0
    movq %rdi, %rax
.l272_1:
    cmpl %esi, (%rax)
    je .l272_2
    addq $4, %rax
    decq %rdx
    jne .l272_1
.l272_0:
    xorl %eax, %eax
.l272_2:
    retq

wmemcmp:
    testq %rdx, %rdx
    je .l273_0
    xorl %eax, %eax
.l273_1:
    movl (%rsi,%rax,4), %ecx
    cmpl %ecx, (%rdi,%rax,4)
    jne .l273_2
    incq %rax
    cmpq %rax, %rdx
    jne .l273_1
.l273_0:
    xorl %eax, %eax
    retq
.l273_2:
    setge %al
    movzbl %al, %eax
    leal -1(,%rax,2), %eax
    retq

wcpcpy:
    movq %rdi, %rax
    movl (%rsi), %ecx
    movl %ecx, (%rdi)
    testl %ecx, %ecx
    je .l274_0
    addq $4, %rsi
.l274_1:
    movl (%rsi), %ecx
    movl %ecx, 4(%rax)
    addq $4, %rax
    addq $4, %rsi
    testl %ecx, %ecx
    jne .l274_1
.l274_0:
    retq

wcscpy:
    movq %rdi, %rax
    movl (%rsi), %ecx
    movl %ecx, (%rdi)
    testl %ecx, %ecx
    je .l275_0
    movl $4, %ecx
.l275_1:
    movl (%rsi,%rcx), %edx
    movl %edx, (%rax,%rcx)
    addq $4, %rcx
    testl %edx, %edx
    jne .l275_1
.l275_0:
    retq

wcsncpy:
    movq %rdi, %rax
    xorl %ecx, %ecx
    testq %rdx, %rdx
    je .l276_0
.l276_1:
    movl (%rsi,%rcx,4), %edi
    testl %edi, %edi
    je .l276_0
    movl %edi, (%rax,%rcx,4)
    incq %rcx
    cmpq %rcx, %rdx
    jne .l276_1
    jmp .l276_2
.l276_0:
    cmpq %rdx, %rcx
    jae .l276_2
.l276_3:
    movl $0, (%rax,%rcx,4)
    incq %rcx
    cmpq %rcx, %rdx
    jne .l276_3
.l276_2:
    retq

wcscat:
    movq %rdi, %rax
    movq %rdi, %rcx
.l277_0:
    cmpl $0, (%rcx)
    leaq 4(%rcx), %rcx
    jne .l277_0
    movl (%rsi), %edx
    movl %edx, -4(%rcx)
    testl %edx, %edx
    je .l277_1
    addq $4, %rsi
.l277_2:
    movl (%rsi), %edx
    movl %edx, (%rcx)
    addq $4, %rsi
    addq $4, %rcx
    testl %edx, %edx
    jne .l277_2
.l277_1:
    retq

wcsncat:
    pushq %r15
    pushq %r14
    pushq %rbx
    movq %rdi, %rbx
    leaq -4(%rdi), %r14
.l278_0:
    cmpl $0, 4(%r14)
    leaq 4(%r14), %r14
    jne .l278_0
    xorl %r15d, %r15d
    testq %rdx, %rdx
    je .l278_1
.l278_2:
    cmpl $0, (%rsi,%r15,4)
    je .l278_1
    incq %r15
    cmpq %r15, %rdx
    jne .l278_2
    movq %rdx, %r15
.l278_1:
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
    je .l279_0
    decq %rdx
    xorl %ecx, %ecx
    xorl %eax, %eax
.l279_1:
    movl (%rdi,%rcx,4), %r8d
    cmpl (%rsi,%rcx,4), %r8d
    jne .l279_2
    testl %r8d, %r8d
    je .l279_3
    leaq 1(%rcx), %r8
    cmpq %rcx, %rdx
    movq %r8, %rcx
    jne .l279_1
.l279_3:
    retq
.l279_0:
    xorl %eax, %eax
    retq
.l279_2:
    setge %al
    movzbl %al, %eax
    leal -1(,%rax,2), %eax
    retq

wcscmp:
    xorl %ecx, %ecx
    xorl %eax, %eax
.l280_0:
    movl (%rdi,%rcx,4), %edx
    cmpl (%rsi,%rcx,4), %edx
    jne .l280_1
    testl %edx, %edx
    je .l280_2
    leaq 1(%rcx), %rdx
    cmpq $-2, %rcx
    movq %rdx, %rcx
    jne .l280_0
.l280_2:
    retq
.l280_1:
    setge %al
    movzbl %al, %eax
    leal -1(,%rax,2), %eax
    retq

wcscoll:
    xorl %ecx, %ecx
    xorl %eax, %eax
.l281_0:
    movl (%rdi,%rcx,4), %edx
    cmpl (%rsi,%rcx,4), %edx
    jne .l281_1
    testl %edx, %edx
    je .l281_2
    leaq 1(%rcx), %rdx
    cmpq $-2, %rcx
    movq %rdx, %rcx
    jne .l281_0
.l281_2:
    retq
.l281_1:
    setge %al
    movzbl %al, %eax
    leal -1(,%rax,2), %eax
    retq

wcschr:
    movq %rdi, %rax
    movl (%rdi), %ecx
.l282_0:
    cmpl %esi, %ecx
    je .l282_1
    testl %ecx, %ecx
    je .l282_2
    movl 4(%rax), %ecx
    addq $4, %rax
    jmp .l282_0
.l282_2:
    xorl %eax, %eax
.l282_1:
    retq

wcsrchr:
    xorl %eax, %eax
.l283_0:
    movl (%rdi), %ecx
    cmpl %esi, %ecx
    cmoveq %rdi, %rax
    addq $4, %rdi
    testl %ecx, %ecx
    jne .l283_0
    retq

wcsspn:
    movl (%rdi), %ecx
    testl %ecx, %ecx
    je .l284_0
    movl (%rsi), %edx
    addq $4, %rsi
    xorl %eax, %eax
.l284_1:
    cmpl %ecx, %edx
    je .l284_2
    movq %rsi, %r8
    movl %edx, %r9d
.l284_3:
    testl %r9d, %r9d
    je .l284_4
    movl (%r8), %r9d
    addq $4, %r8
    cmpl %ecx, %r9d
    jne .l284_3
.l284_2:
    movl 4(%rdi,%rax,4), %ecx
    incq %rax
    testl %ecx, %ecx
    jne .l284_1
.l284_4:
    retq
.l284_0:
    xorl %eax, %eax
    retq

wcscspn:
    movl (%rdi), %ecx
    testl %ecx, %ecx
    je .l285_0
    movl (%rsi), %edx
    addq $4, %rsi
    xorl %eax, %eax
.l285_1:
    cmpl %ecx, %edx
    je .l285_2
    movq %rsi, %r8
    movl %edx, %r9d
.l285_3:
    testl %r9d, %r9d
    je .l285_4
    movl (%r8), %r9d
    addq $4, %r8
    cmpl %ecx, %r9d
    jne .l285_3
    jmp .l285_2
.l285_4:
    movl 4(%rdi,%rax,4), %ecx
    incq %rax
    testl %ecx, %ecx
    jne .l285_1
    jmp .l285_2
.l285_0:
    xorl %eax, %eax
.l285_2:
    retq

wcspbrk:
    movl (%rdi), %ecx
    testl %ecx, %ecx
    je .l286_0
    movl (%rsi), %edx
    addq $4, %rsi
    xorl %eax, %eax
.l286_1:
    cmpl %ecx, %edx
    je .l286_2
    movq %rsi, %r8
    movl %edx, %r9d
.l286_3:
    testl %r9d, %r9d
    je .l286_4
    movl (%r8), %r9d
    addq $4, %r8
    cmpl %ecx, %r9d
    jne .l286_3
    jmp .l286_2
.l286_4:
    movl 4(%rdi,%rax,4), %ecx
    incq %rax
    testl %ecx, %ecx
    jne .l286_1
    jmp .l286_2
.l286_0:
    xorl %eax, %eax
.l286_2:
    leaq (%rdi,%rax,4), %rcx
    xorl %eax, %eax
    cmpl $0, (%rcx)
    cmovneq %rcx, %rax
    retq

wcsstr:
    movq %rdi, %rax
    xorl %ecx, %ecx
.l287_0:
    cmpl $0, (%rsi,%rcx,4)
    leaq 1(%rcx), %rcx
    jne .l287_0
    cmpq $1, %rcx
    jne .l287_1
.l287_2:
    retq
.l287_1:
    movl $2, %edx
.l287_3:
    movl -8(%rax,%rdx,4), %edi
    cmpl -8(%rsi,%rdx,4), %edi
    jne .l287_4
    testl %edi, %edi
    je .l287_2
    leaq 1(%rdx), %rdi
    cmpq %rdx, %rcx
    movq %rdi, %rdx
    jne .l287_3
    jmp .l287_2
.l287_4:
    cmpl $0, (%rax)
    je .l287_5
    addq $4, %rax
    jmp .l287_1
.l287_5:
    xorl %eax, %eax
    retq

wcstok:
    testq %rdi, %rdi
    jne .l288_0
    movq (%rdx), %rdi
    testq %rdi, %rdi
    je .l288_1
.l288_0:
    movl (%rdi), %ecx
    testl %ecx, %ecx
    je .l288_2
    movl (%rsi), %eax
    leaq 4(%rsi), %r9
    xorl %r8d, %r8d
.l288_3:
    cmpl %ecx, %eax
    je .l288_4
    movq %r9, %r10
    movl %eax, %r11d
.l288_5:
    testl %r11d, %r11d
    je .l288_6
    movl (%r10), %r11d
    addq $4, %r10
    cmpl %ecx, %r11d
    jne .l288_5
.l288_4:
    movl 4(%rdi,%r8,4), %ecx
    incq %r8
    testl %ecx, %ecx
    jne .l288_3
.l288_2:
    movq $0, (%rdx)
.l288_1:
    xorl %eax, %eax
    retq
.l288_6:
    leaq (%rdi,%r8,4), %rax
    movl (%rsi), %r8d
    addq $4, %rsi
    xorl %edi, %edi
.l288_7:
    cmpl %ecx, %r8d
    je .l288_8
    movq %rsi, %r9
    movl %r8d, %r10d
.l288_9:
    testl %r10d, %r10d
    je .l288_10
    movl (%r9), %r10d
    addq $4, %r9
    cmpl %ecx, %r10d
    jne .l288_9
    jmp .l288_8
.l288_10:
    movl 4(%rax,%rdi,4), %ecx
    incq %rdi
    testl %ecx, %ecx
    jne .l288_7
.l288_8:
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
.l289_0:
    cmpl $0, (%rbx,%r14)
    leaq 4(%r14), %r14
    jne .l289_0
    movq %r14, %rdi
    callq malloc
    testq %rax, %rax
    je .l289_1
    movq %rax, %rdi
    movq %rbx, %rsi
    movq %r14, %rdx
    addq $8, %rsp
    popq %rbx
    popq %r14
    jmp memcpy
.l289_1:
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
    jb .l303_0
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
.l303_0:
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
    jne .l304_0
    movl $4, %eax
.l304_1:
    testl %ecx, %ecx
    je .l304_2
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
    je .l304_1
.l304_0:
    xorl %eax, %eax
    cmpl %edx, %ecx
    sbbl %eax, %eax
    orl $1, %eax
    retq
.l304_2:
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
.l305_0:
    movl (%r14,%rax,4), %esi
    leal -58(%rsi), %edi
    cmpl $-11, %edi
    ja .l305_1
    movl %esi, %edi
    andl $-33, %edi
    addl $-91, %edi
    cmpl $-27, %edi
    ja .l305_1
    cmpl $32, %esi
    sete %dil
    leal -9(%rsi), %r8d
    cmpl $5, %r8d
    setb %r8b
    orb %dil, %r8b
    jne .l305_1
    addl $-40, %esi
    cmpl $55, %esi
    ja .l305_2
    btq %rsi, %rcx
    jae .l305_2
.l305_1:
    incq %rax
    jmp .l305_0
.l305_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l305_3
    xorl %ecx, %ecx
.l305_4:
    movb (%r14,%rcx,4), %sil
    movb %sil, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l305_4
.l305_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq strtol
    testq %rbx, %rbx
    je .l305_5
    movq -32(%rbp), %rcx
    subq %r15, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l305_5:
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
.l306_0:
    movl (%r14,%rax,4), %esi
    leal -58(%rsi), %edi
    cmpl $-11, %edi
    ja .l306_1
    movl %esi, %edi
    andl $-33, %edi
    addl $-91, %edi
    cmpl $-27, %edi
    ja .l306_1
    cmpl $32, %esi
    sete %dil
    leal -9(%rsi), %r8d
    cmpl $5, %r8d
    setb %r8b
    orb %dil, %r8b
    jne .l306_1
    addl $-40, %esi
    cmpl $55, %esi
    ja .l306_2
    btq %rsi, %rcx
    jae .l306_2
.l306_1:
    incq %rax
    jmp .l306_0
.l306_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l306_3
    xorl %ecx, %ecx
.l306_4:
    movb (%r14,%rcx,4), %sil
    movb %sil, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l306_4
.l306_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq __isoc23_strtol
    testq %rbx, %rbx
    je .l306_5
    movq -32(%rbp), %rcx
    subq %r15, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l306_5:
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
.l307_0:
    movl (%r14,%rax,4), %esi
    leal -58(%rsi), %edi
    cmpl $-11, %edi
    ja .l307_1
    movl %esi, %edi
    andl $-33, %edi
    addl $-91, %edi
    cmpl $-27, %edi
    ja .l307_1
    cmpl $32, %esi
    sete %dil
    leal -9(%rsi), %r8d
    cmpl $5, %r8d
    setb %r8b
    orb %dil, %r8b
    jne .l307_1
    addl $-40, %esi
    cmpl $55, %esi
    ja .l307_2
    btq %rsi, %rcx
    jae .l307_2
.l307_1:
    incq %rax
    jmp .l307_0
.l307_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l307_3
    xorl %ecx, %ecx
.l307_4:
    movb (%r14,%rcx,4), %sil
    movb %sil, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l307_4
.l307_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq strtoul
    testq %rbx, %rbx
    je .l307_5
    movq -32(%rbp), %rcx
    subq %r15, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l307_5:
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
.l308_0:
    movl (%r14,%rax,4), %esi
    leal -58(%rsi), %edi
    cmpl $-11, %edi
    ja .l308_1
    movl %esi, %edi
    andl $-33, %edi
    addl $-91, %edi
    cmpl $-27, %edi
    ja .l308_1
    cmpl $32, %esi
    sete %dil
    leal -9(%rsi), %r8d
    cmpl $5, %r8d
    setb %r8b
    orb %dil, %r8b
    jne .l308_1
    addl $-40, %esi
    cmpl $55, %esi
    ja .l308_2
    btq %rsi, %rcx
    jae .l308_2
.l308_1:
    incq %rax
    jmp .l308_0
.l308_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l308_3
    xorl %ecx, %ecx
.l308_4:
    movb (%r14,%rcx,4), %sil
    movb %sil, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l308_4
.l308_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq __isoc23_strtoul
    testq %rbx, %rbx
    je .l308_5
    movq -32(%rbp), %rcx
    subq %r15, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l308_5:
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
.l309_0:
    movl (%r14,%rax,4), %esi
    leal -58(%rsi), %edi
    cmpl $-11, %edi
    ja .l309_1
    movl %esi, %edi
    andl $-33, %edi
    addl $-91, %edi
    cmpl $-27, %edi
    ja .l309_1
    cmpl $32, %esi
    sete %dil
    leal -9(%rsi), %r8d
    cmpl $5, %r8d
    setb %r8b
    orb %dil, %r8b
    jne .l309_1
    addl $-40, %esi
    cmpl $55, %esi
    ja .l309_2
    btq %rsi, %rcx
    jae .l309_2
.l309_1:
    incq %rax
    jmp .l309_0
.l309_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l309_3
    xorl %ecx, %ecx
.l309_4:
    movb (%r14,%rcx,4), %sil
    movb %sil, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l309_4
.l309_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq strtoll
    testq %rbx, %rbx
    je .l309_5
    movq -32(%rbp), %rcx
    subq %r15, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l309_5:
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
.l310_0:
    movl (%r14,%rax,4), %esi
    leal -58(%rsi), %edi
    cmpl $-11, %edi
    ja .l310_1
    movl %esi, %edi
    andl $-33, %edi
    addl $-91, %edi
    cmpl $-27, %edi
    ja .l310_1
    cmpl $32, %esi
    sete %dil
    leal -9(%rsi), %r8d
    cmpl $5, %r8d
    setb %r8b
    orb %dil, %r8b
    jne .l310_1
    addl $-40, %esi
    cmpl $55, %esi
    ja .l310_2
    btq %rsi, %rcx
    jae .l310_2
.l310_1:
    incq %rax
    jmp .l310_0
.l310_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l310_3
    xorl %ecx, %ecx
.l310_4:
    movb (%r14,%rcx,4), %sil
    movb %sil, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l310_4
.l310_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq __isoc23_strtoll
    testq %rbx, %rbx
    je .l310_5
    movq -32(%rbp), %rcx
    subq %r15, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l310_5:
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
.l311_0:
    movl (%r14,%rax,4), %esi
    leal -58(%rsi), %edi
    cmpl $-11, %edi
    ja .l311_1
    movl %esi, %edi
    andl $-33, %edi
    addl $-91, %edi
    cmpl $-27, %edi
    ja .l311_1
    cmpl $32, %esi
    sete %dil
    leal -9(%rsi), %r8d
    cmpl $5, %r8d
    setb %r8b
    orb %dil, %r8b
    jne .l311_1
    addl $-40, %esi
    cmpl $55, %esi
    ja .l311_2
    btq %rsi, %rcx
    jae .l311_2
.l311_1:
    incq %rax
    jmp .l311_0
.l311_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l311_3
    xorl %ecx, %ecx
.l311_4:
    movb (%r14,%rcx,4), %sil
    movb %sil, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l311_4
.l311_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq strtoull
    testq %rbx, %rbx
    je .l311_5
    movq -32(%rbp), %rcx
    subq %r15, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l311_5:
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
.l312_0:
    movl (%r14,%rax,4), %esi
    leal -58(%rsi), %edi
    cmpl $-11, %edi
    ja .l312_1
    movl %esi, %edi
    andl $-33, %edi
    addl $-91, %edi
    cmpl $-27, %edi
    ja .l312_1
    cmpl $32, %esi
    sete %dil
    leal -9(%rsi), %r8d
    cmpl $5, %r8d
    setb %r8b
    orb %dil, %r8b
    jne .l312_1
    addl $-40, %esi
    cmpl $55, %esi
    ja .l312_2
    btq %rsi, %rcx
    jae .l312_2
.l312_1:
    incq %rax
    jmp .l312_0
.l312_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l312_3
    xorl %ecx, %ecx
.l312_4:
    movb (%r14,%rcx,4), %sil
    movb %sil, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l312_4
.l312_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq __isoc23_strtoull
    testq %rbx, %rbx
    je .l312_5
    movq -32(%rbp), %rcx
    subq %r15, %rcx
    leaq (%r14,%rcx,4), %rcx
    movq %rcx, (%rbx)
.l312_5:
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
.l313_0:
    movl (%r14,%rax,4), %edx
    leal -58(%rdx), %esi
    cmpl $-11, %esi
    ja .l313_1
    movl %edx, %esi
    andl $-33, %esi
    addl $-91, %esi
    cmpl $-27, %esi
    ja .l313_1
    cmpl $32, %edx
    sete %sil
    leal -9(%rdx), %edi
    cmpl $5, %edi
    setb %dil
    orb %sil, %dil
    jne .l313_1
    addl $-40, %edx
    cmpl $55, %edx
    ja .l313_2
    btq %rdx, %rcx
    jae .l313_2
.l313_1:
    incq %rax
    jmp .l313_0
.l313_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l313_3
    xorl %ecx, %ecx
.l313_4:
    movb (%r14,%rcx,4), %dl
    movb %dl, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l313_4
.l313_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq strtof
    testq %rbx, %rbx
    je .l313_5
    movq -32(%rbp), %rax
    subq %r15, %rax
    leaq (%r14,%rax,4), %rax
    movq %rax, (%rbx)
.l313_5:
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
.l314_0:
    movl (%r14,%rax,4), %edx
    leal -58(%rdx), %esi
    cmpl $-11, %esi
    ja .l314_1
    movl %edx, %esi
    andl $-33, %esi
    addl $-91, %esi
    cmpl $-27, %esi
    ja .l314_1
    cmpl $32, %edx
    sete %sil
    leal -9(%rdx), %edi
    cmpl $5, %edi
    setb %dil
    orb %sil, %dil
    jne .l314_1
    addl $-40, %edx
    cmpl $55, %edx
    ja .l314_2
    btq %rdx, %rcx
    jae .l314_2
.l314_1:
    incq %rax
    jmp .l314_0
.l314_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l314_3
    xorl %ecx, %ecx
.l314_4:
    movb (%r14,%rcx,4), %dl
    movb %dl, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l314_4
.l314_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq strtod
    testq %rbx, %rbx
    je .l314_5
    movq -32(%rbp), %rax
    subq %r15, %rax
    leaq (%r14,%rax,4), %rax
    movq %rax, (%rbx)
.l314_5:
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
.l315_0:
    movl (%r14,%rax,4), %edx
    leal -58(%rdx), %esi
    cmpl $-11, %esi
    ja .l315_1
    movl %edx, %esi
    andl $-33, %esi
    addl $-91, %esi
    cmpl $-27, %esi
    ja .l315_1
    cmpl $32, %edx
    sete %sil
    leal -9(%rdx), %edi
    cmpl $5, %edi
    setb %dil
    orb %sil, %dil
    jne .l315_1
    addl $-40, %edx
    cmpl $55, %edx
    ja .l315_2
    btq %rdx, %rcx
    jae .l315_2
.l315_1:
    incq %rax
    jmp .l315_0
.l315_2:
    movq %rsp, %r15
    leaq 16(%rax), %rcx
    andq $-16, %rcx
    subq %rcx, %r15
    movq %r15, %rsp
    testq %rax, %rax
    je .l315_3
    xorl %ecx, %ecx
.l315_4:
    movb (%r14,%rcx,4), %dl
    movb %dl, (%r15,%rcx)
    incq %rcx
    cmpq %rcx, %rax
    jne .l315_4
.l315_3:
    movb $0, (%r15,%rax)
    leaq -32(%rbp), %rsi
    movq %r15, %rdi
    callq strtold
    testq %rbx, %rbx
    je .l315_5
    movq -32(%rbp), %rax
    subq %r15, %rax
    leaq (%r14,%rax,4), %rax
    movq %rax, (%rbx)
.l315_5:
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
.l316_0:
    movq %rbx, %rdi
    callq fgetc
    testl %eax, %eax
    js .l316_1
    movb %al, 11(%rsp)
    movl $1, %edx
    movq %r15, %rdi
    movq %r12, %rsi
    movq %r14, %rcx
    callq mbrtowc
    testq %rax, %rax
    jns .l316_2
    cmpq $-1, %rax
    jne .l316_0
    movl $-1, %eax
    jmp .l316_3
.l316_1:
    movl $-1, %eax
    cmpl $0, 20(%rsp)
    je .l316_3
    movl $84, __lasm_errno(%rip)
    jmp .l316_3
.l316_2:
    movl 12(%rsp), %eax
.l316_3:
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
.l319_0:
    cmpq %r12, %r15
    je .l319_1
    movq %r14, %rdi
    callq fgetwc
    cmpl $-1, %eax
    je .l319_2
    movl %eax, (%rbx,%r12,4)
    incq %r12
    cmpl $10, %eax
    jne .l319_0
.l319_2:
    movl %r12d, %r15d
.l319_1:
    testl %r15d, %r15d
    je .l319_3
    movslq %r15d, %rax
    movl $0, (%rbx,%rax,4)
    jmp .l319_4
.l319_3:
    xorl %ebx, %ebx
.l319_4:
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
    ja .l320_0
    pushq %rbx
    movl %edi, %ebx
    callq ungetc
    testl %eax, %eax
    movl $-1, %eax
    cmovnsl %ebx, %eax
    popq %rbx
.l320_0:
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
    jle .l321_0
    movq %rax, %r15
    leaq 12(%rsp), %rdi
    movl $1, %esi
    movq %rax, %rdx
    movq %r14, %rcx
    callq fwrite
    cmpq %r15, %rax
    movl $-1, %eax
    cmovel %ebx, %eax
    jmp .l321_1
.l321_0:
    movl $-1, %eax
.l321_1:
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
    je .l324_0
    movq %rsi, %rbx
    leaq 16(%rsp), %r14
    leaq 8(%rsp), %r15
    movl $-1, %ebp
.l324_1:
    movl $256, %ecx
    movq %r14, %rdi
    movq %r15, %rsi
    movq $-1, %rdx
    callq wcsnrtombs
    testq %rax, %rax
    js .l324_2
    movq %rax, %r12
    movl $1, %esi
    movq %r14, %rdi
    movq %rax, %rdx
    movq %rbx, %rcx
    callq fwrite
    cmpq %r12, %rax
    jne .l324_2
    cmpq $0, 8(%rsp)
    jne .l324_1
.l324_0:
    movl $1, %ebp
.l324_2:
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
    jbe .l329_0
    xorl %ebx, %ebx
    jmp .l329_1
.l329_0:
    movq %rsi, %r14
    movl $.l329_2, %ebx
    testq %rsi, %rsi
    je .l329_1
    cmpb $0, (%r14)
    je .l329_1
    movl $.l329_2, %esi
    movq %r14, %rdi
    callq strcmp
    testl %eax, %eax
    je .l329_1
    movl $.l329_3, %esi
    movq %r14, %rdi
    callq strcmp
    testl %eax, %eax
    je .l329_1
    movl $.l329_4, %ebx
    movl $.l329_4, %esi
    movq %r14, %rdi
    callq strcmp
    testl %eax, %eax
    je .l329_1
    movl $.l329_5, %esi
    movq %r14, %rdi
    callq strcmp
    xorl %ebx, %ebx
    testl %eax, %eax
    movl $.l329_4, %eax
    cmoveq %rax, %rbx
.l329_1:
    movq %rbx, %rax
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq
    .section .rodata
.l329_2:
    .asciz "C"
.l329_3:
    .asciz "POSIX"
.l329_4:
    .asciz "C.UTF-8"
.l329_5:
    .asciz "C.utf8"
    .balign 4

strcoll:
    jmp strcmp

__lasm_conventions:
    .quad .l331_0, .l331_1, .l331_1, .l331_1, .l331_1, .l331_1, .l331_1, .l331_1
    .quad .l331_1, .l331_1
    .zero 14,127
    .zero 2
    .section .rodata
.l331_0:
    .asciz "."
.l331_1:
    .zero 1
    .balign 4

clock_gettime:
    movslq %edi, %rdi
    movl $228, %eax
    xorl %edx, %edx
    syscall
    testq %rax, %rax
    jns .l332_0
    movl %eax, %ecx
    negl %ecx
    movl %ecx, __lasm_errno(%rip)
.l332_0:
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
    jns .l333_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
.l333_0:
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
    jns .l334_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
.l334_0:
    movq -16(%rsp), %rax
    testq %r8, %r8
    je .l334_1
    movq %rax, (%r8)
.l334_1:
    retq

clock:
    leaq -16(%rsp), %rsi
    movl $228, %eax
    movl $2, %edi
    xorl %edx, %edx
    syscall
    testq %rax, %rax
    jns .l335_0
    negl %eax
    movl %eax, __lasm_errno(%rip)
.l335_0:
    imulq $1000000, -16(%rsp), %rcx
    movl -8(%rsp), %eax
    imulq $274877907, %rax, %rax
    shrq $38, %rax
    addq %rcx, %rax
    retq

timespec_get:
    xorl %eax, %eax
    cmpl $1, %esi
    jne .l336_0
    movq %rdi, %rcx
    movl $228, %eax
    xorl %edi, %edi
    movq %rcx, %rsi
    xorl %edx, %edx
    syscall
    movq %rax, %rcx
    movl $1, %eax
    testq %rcx, %rcx
    js .l336_1
.l336_0:
    retq
.l336_1:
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
    jne .l338_0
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
    jg .l338_1
    addl $59, %r8d
    xorl %eax, %eax
    testb $3, %dil
    jne .l338_2
    imull $-1030792151, %edi, %eax
    addl $85899344, %eax
    rorl $2, %eax
    cmpl $42949673, %eax
    setae %al
    testb $12, %dil
    sete %cl
    orb %al, %cl
    movzbl %cl, %eax
.l338_2:
    addl %eax, %r8d
    jmp .l338_3
.l338_0:
    movl $75, __lasm_errno(%rip)
    xorl %esi, %esi
    jmp .l338_4
.l338_1:
    addl $-306, %r8d
.l338_3:
    movl %r8d, 28(%rsi)
    movl $0, 32(%rsi)
.l338_4:
    movq %rsi, %rax
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    popq %rbp
    retq

gmtime_r:
    movq $0, 40(%rsi)
    movq $.l339_0, 48(%rsi)
    movq (%rdi), %rdi
    jmp __lasm_split
    .section .rodata
.l339_0:
    .asciz "GMT"
    .balign 4

localtime_r:
    movq $0, 40(%rsi)
    movq $.l340_0, 48(%rsi)
    movq (%rdi), %rdi
    jmp __lasm_split
    .section .rodata
.l340_0:
    .asciz "UTC"
    .balign 4

gmtime:
    movq $0, __lasm_date+40(%rip)
    movq $.l341_0, __lasm_date+48(%rip)
    movq (%rdi), %rdi
    movl $__lasm_date, %esi
    jmp __lasm_split
    .section .rodata
.l341_0:
    .asciz "GMT"
    .balign 4

localtime:
    movq $0, __lasm_date+40(%rip)
    movq $.l342_0, __lasm_date+48(%rip)
    movq (%rdi), %rdi
    movl $__lasm_date, %esi
    jmp __lasm_split
    .section .rodata
.l342_0:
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
    movq $.l344_0, 48(%rdi)
    jmp __lasm_join
    .section .rodata
.l344_0:
    .asciz "UTC"
    .balign 4

timegm:
    movq $0, 40(%rdi)
    movq $.l345_0, 48(%rdi)
    jmp __lasm_join
    .section .rodata
.l345_0:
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
.l346_0:
    movzbl (%rsi), %ecx
    cmpl $37, %ecx
    je .l346_1
    testl %ecx, %ecx
    je .l346_2
    movq 16(%r15), %rax
    cmpq 8(%r15), %rax
    jae .l346_3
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
.l346_3:
    incq %rax
    movq %rax, 16(%r15)
    movq %rsi, %r14
    jmp .l346_4
.l346_1:
    xorl %edx, %edx
    movb $1, %r10b
    movl 12(%rsp), %ecx
    xorl %r12d, %r12d
    movq %rsi, %r14
.l346_5:
    incq %r14
.l346_6:
    movzbl (%r14), %r9d
    movl %r9d, %eax
    addl $-35, %eax
    cmpl $60, %eax
    ja .l346_7
    btq %rax, %rbx
    jae .l346_8
    incq %r14
    movl %r9d, %r12d
    jmp .l346_6
.l346_8:
    testq %rax, %rax
    je .l346_9
    cmpq $59, %rax
    jne .l346_7
    movl $1, %ecx
    jmp .l346_5
.l346_9:
    movl $1, %edx
    xorl %r10d, %r10d
    jmp .l346_5
.l346_7:
    movl %ecx, 8(%rsp)
    movsbl %r9b, %eax
    leal -48(%rax), %ecx
    xorl %r13d, %r13d
    cmpl $9, %ecx
    ja .l346_10
    xorl %ecx, %ecx
.l346_11:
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
    jb .l346_11
.l346_10:
    cmpb $79, %r9b
    je .l346_12
    movzbl %r9b, %eax
    cmpl $69, %eax
    jne .l346_13
.l346_12:
    movb 1(%r14), %r9b
    incq %r14
.l346_13:
    movslq 20(%rbp), %r11
    leaq 1900(%r11), %rcx
    movzbl %r9b, %r8d
    movl $1, %ebp
    movb $48, %dil
    movl $100, %eax
    cmpl $96, %r8d
    jg .l346_14
    cmpl $76, %r8d
    jle .l346_15
    cmpl $84, %r8d
    jle .l346_16
    cmpl $87, %r8d
    jg .l346_17
    cmpl $85, %r8d
    je .l346_18
    cmpl $86, %r8d
    movq (%rsp), %rbp
    je .l346_19
    cmpl $87, %r8d
    jne .l346_20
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
    jmp .l346_21
.l346_14:
    cmpl $108, %r8d
    jle .l346_22
    cmpl $115, %r8d
    jle .l346_23
    cmpl $119, %r8d
    jg .l346_24
    cmpl $116, %r8d
    je .l346_25
    cmpl $117, %r8d
    je .l346_26
    cmpl $119, %r8d
    jne .l346_27
    movq (%rsp), %rax
    movslq 24(%rax), %rcx
    jmp .l346_28
.l346_15:
    cmpl $67, %r8d
    jg .l346_29
    cmpl $64, %r8d
    jle .l346_30
    cmpl $65, %r8d
    je .l346_31
    cmpl $66, %r8d
    je .l346_32
    cmpl $67, %r8d
    jne .l346_27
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
    jmp .l346_28
.l346_22:
    cmpl $102, %r8d
    jg .l346_33
    cmpl $98, %r8d
    movq (%rsp), %rbp
    jle .l346_34
    cmpl $99, %r8d
    je .l346_35
    cmpl $100, %r8d
    je .l346_36
    cmpl $101, %r8d
    jne .l346_20
    movslq 12(%rbp), %rcx
    movb $32, %dil
    jmp .l346_37
.l346_29:
    cmpl $70, %r8d
    jle .l346_38
    cmpl $71, %r8d
    movq (%rsp), %rbp
    je .l346_19
    cmpl $72, %r8d
    je .l346_39
    cmpl $73, %r8d
    je .l346_40
    jmp .l346_20
.l346_33:
    cmpl $105, %r8d
    movq (%rsp), %rbp
    jle .l346_41
    cmpl $106, %r8d
    je .l346_42
    cmpl $107, %r8d
    je .l346_43
    cmpl $108, %r8d
    jne .l346_20
    movb $32, %dil
.l346_40:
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
    jmp .l346_37
.l346_16:
    cmpl $81, %r8d
    jle .l346_44
    cmpl $82, %r8d
    movq (%rsp), %rbp
    je .l346_45
    cmpl $83, %r8d
    je .l346_46
    cmpl $84, %r8d
    je .l346_47
    jmp .l346_27
.l346_23:
    cmpl $111, %r8d
    jle .l346_48
    cmpl $112, %r8d
    je .l346_49
    cmpl $114, %r8d
    je .l346_50
    cmpl $115, %r8d
    jne .l346_27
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
    jmp .l346_28
.l346_17:
    cmpl $88, %r8d
    je .l346_47
    cmpl $89, %r8d
    je .l346_28
    cmpl $90, %r8d
    jne .l346_27
    movq (%rsp), %rbp
    movq 48(%rbp), %rcx
    testq %rcx, %rcx
    movl $.l346_51, %edx
    cmoveq %rdx, %rcx
    testb $1, %r10b
    jne .l346_52
    cmpb $71, (%rcx)
    movl $.l346_53, %ecx
    movl $.l346_54, %edx
    cmoveq %rdx, %rcx
    jmp .l346_55
.l346_24:
    cmpl $120, %r8d
    movq (%rsp), %rbp
    je .l346_56
    cmpl $121, %r8d
    je .l346_57
    cmpl $122, %r8d
    jne .l346_20
    cmpl $0, 32(%rbp)
    js .l346_4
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
.l346_58:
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
    jne .l346_58
    movb $0, 21(%rsp)
    movq 16(%r15), %rax
    cmpq 8(%r15), %rax
    jae .l346_59
    movq (%r15), %rdx
    movb %cl, (%rdx,%rax)
    movq 16(%r15), %rax
.l346_59:
    incq %rax
    movq %rax, 16(%r15)
    cmpb $95, %r12b
    je .l346_60
    movzbl %r12b, %edx
    movl $1, %ecx
    cmpl $45, %edx
    jne .l346_61
.l346_60:
    movl $1, %ecx
.l346_62:
    cmpb $48, 16(%rsp,%rcx)
    jne .l346_63
    cmpb $95, %r12b
    jne .l346_64
    cmpq 8(%r15), %rax
    jae .l346_65
    movq (%r15), %rdx
    movb $32, (%rdx,%rax)
    movq 16(%r15), %rax
.l346_65:
    incq %rax
    movq %rax, 16(%r15)
.l346_64:
    incq %rcx
    cmpq $4, %rcx
    jne .l346_62
    movl $4, %ecx
    jmp .l346_61
.l346_30:
    testl %r8d, %r8d
    je .l346_66
    cmpl $37, %r8d
    movq (%rsp), %rbp
    jne .l346_20
    movl $.l346_67, %ecx
    jmp .l346_52
.l346_34:
    cmpl $97, %r8d
    je .l346_31
    cmpl $98, %r8d
    je .l346_32
    jmp .l346_27
.l346_38:
    cmpl $68, %r8d
    movq (%rsp), %rbp
    je .l346_56
    cmpl $70, %r8d
    jne .l346_20
    movl $.l346_68, %esi
    jmp .l346_69
.l346_41:
    cmpl $103, %r8d
    je .l346_19
    cmpl $104, %r8d
    jne .l346_27
.l346_32:
    movq (%rsp), %rbp
    movl 16(%rbp), %ecx
    cmpq $12, %rcx
    leaq (%rcx,%rcx,4), %rcx
    leaq __lasm_months(%rcx,%rcx), %rcx
    jmp .l346_70
.l346_19:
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
    jg .l346_71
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
    jne .l346_72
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
.l346_72:
    leal (%rsi,%rdx), %eax
    addl $368, %eax
    jmp .l346_73
.l346_44:
    cmpl $77, %r8d
    movq (%rsp), %rbp
    je .l346_74
    cmpl $80, %r8d
    jne .l346_20
    cmpl $12, 8(%rbp)
    movl $.l346_75, %ecx
    movl $.l346_76, %edx
    cmovgeq %rdx, %rcx
.l346_55:
    movl $0, 8(%rsp)
    jmp .l346_52
.l346_48:
    cmpl $109, %r8d
    je .l346_77
    movl $.l346_78, %ecx
    cmpl $110, %r8d
    movq (%rsp), %rbp
    je .l346_52
    jmp .l346_20
.l346_31:
    movq (%rsp), %rbp
    movl 24(%rbp), %ecx
    cmpq $7, %rcx
    leaq (%rcx,%rcx,4), %rcx
    leaq __lasm_days(%rcx,%rcx), %rcx
.l346_70:
    movl $.l346_79, %esi
    cmovaeq %rsi, %rcx
    orl %edx, 8(%rsp)
    addl $-97, %r8d
    cmpl $7, %r8d
    ja .l346_52
    movl $131, %edx
    btl %r8d, %edx
    jae .l346_52
    movl $3, %eax
    jmp .l346_52
.l346_47:
    movl $.l346_80, %esi
    jmp .l346_81
.l346_56:
    movl $.l346_82, %esi
    jmp .l346_69
.l346_71:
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
    jne .l346_83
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
.l346_83:
    leal (%r10,%rbp), %eax
    addl $3, %eax
    orl $362, %edx
    addq $1901, %r11
    cmpl %edx, %esi
    cmovgeq %r11, %rcx
    movl $0, %edx
    cmovgel %edx, %eax
.l346_73:
    cmpb $71, %r9b
    je .l346_84
    cmpl $86, %r8d
    jne .l346_85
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
    jmp .l346_84
.l346_35:
    movl $.l346_86, %esi
    jmp .l346_69
.l346_42:
    movslq 28(%rbp), %rcx
    incq %rcx
    movl $3, %ebp
    jmp .l346_28
.l346_45:
    movl $.l346_87, %esi
    jmp .l346_69
.l346_49:
    testb $1, %r10b
    movl $.l346_76, %edx
    movl $.l346_88, %ecx
    cmovneq %rcx, %rdx
    movl $.l346_75, %ecx
    movl $.l346_89, %esi
    cmovneq %rsi, %rcx
    movq (%rsp), %rbp
    cmpl $12, 8(%rbp)
    cmovgeq %rdx, %rcx
    jmp .l346_52
.l346_36:
    movslq 12(%rbp), %rcx
    jmp .l346_37
.l346_43:
    movb $32, %dil
.l346_39:
    movslq 8(%rbp), %rcx
    jmp .l346_37
.l346_18:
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
.l346_21:
    movl %eax, %ecx
    shrl $31, %ecx
    sarl $2, %eax
    addl %ecx, %eax
    movslq %eax, %rcx
    jmp .l346_37
.l346_25:
    movl $.l346_90, %ecx
    movq (%rsp), %rbp
.l346_52:
    movl %eax, %edx
    xorl %eax, %eax
.l346_91:
    cmpb $0, (%rcx,%rax)
    je .l346_92
    incq %rax
    cmpq %rax, %rdx
    jne .l346_91
    movl %edx, %eax
.l346_92:
    subl %eax, %r13d
    jle .l346_93
    cmpb $43, %r12b
    sete %dl
    shlb $4, %dl
    orb $32, %dl
    cmpb $48, %r12b
    movzbl %dl, %edx
    movl $48, %esi
    cmovel %esi, %edx
    movq 16(%r15), %rsi
.l346_94:
    cmpq 8(%r15), %rsi
    jae .l346_95
    movq (%r15), %rdi
    movb %dl, (%rdi,%rsi)
    movq 16(%r15), %rsi
.l346_95:
    incq %rsi
    movq %rsi, 16(%r15)
    decl %r13d
    jne .l346_94
.l346_93:
    testl %eax, %eax
    je .l346_4
    movl %eax, %eax
    xorl %edx, %edx
    movl 8(%rsp), %r10d
.l346_96:
    movq 16(%r15), %rsi
    cmpq 8(%r15), %rsi
    jae .l346_97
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
.l346_97:
    incq %rsi
    movq %rsi, 16(%r15)
    incq %rdx
    cmpq %rdx, %rax
    jne .l346_96
    jmp .l346_4
.l346_66:
    decq %r14
.l346_27:
    movq (%rsp), %rbp
.l346_20:
    cmpq %r14, %rsi
    ja .l346_4
    movq 16(%r15), %rax
.l346_98:
    cmpq 8(%r15), %rax
    jae .l346_99
    movb (%rsi), %cl
    movq (%r15), %rdx
    movb %cl, (%rdx,%rax)
    movq 16(%r15), %rax
.l346_99:
    incq %rax
    movq %rax, 16(%r15)
    incq %rsi
    cmpq %r14, %rsi
    jbe .l346_98
    jmp .l346_4
.l346_46:
    movslq (%rbp), %rcx
    jmp .l346_37
.l346_50:
    movl $.l346_100, %esi
.l346_81:
    movq (%rsp), %rbp
.l346_69:
    xorps %xmm0, %xmm0
    movaps %xmm0, 16(%rsp)
    movq $0, 32(%rsp)
    testl %r13d, %r13d
    je .l346_101
    leaq 16(%rsp), %rdi
    movq %rbp, %rdx
    movl 8(%rsp), %ecx
    movq %rsi, %rbp
    callq __lasm_date_text
    movq %rbp, %rsi
    movq (%rsp), %rbp
    movslq %r13d, %rax
    subq 32(%rsp), %rax
    jle .l346_101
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
.l346_102:
    cmpq 8(%r15), %rdx
    jae .l346_103
    movq (%r15), %rdi
    movb %cl, (%rdi,%rdx)
    movq 16(%r15), %rdx
.l346_103:
    incq %rdx
    movq %rdx, 16(%r15)
    decq %rax
    cmpq $1, %rax
    jg .l346_102
.l346_101:
    movq %r15, %rdi
    movq %rbp, %rdx
    movl 8(%rsp), %ecx
    callq __lasm_date_text
    jmp .l346_4
.l346_26:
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
    jmp .l346_28
.l346_57:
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
    jmp .l346_37
.l346_74:
    movslq 4(%rbp), %rcx
    jmp .l346_37
.l346_77:
    movq (%rsp), %rax
    movslq 16(%rax), %rcx
    incq %rcx
.l346_37:
    movl $2, %ebp
.l346_28:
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
.l346_104:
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
    ja .l346_104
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
    jns .l346_105
    cmpb $48, %dl
    jne .l346_105
    cmpq 8(%r15), %rax
    jae .l346_106
    movq (%r15), %rsi
    movb $45, (%rsi,%rax)
    movq 16(%r15), %rax
.l346_106:
    incq %rax
    movq %rax, 16(%r15)
.l346_105:
    leaq (%r9,%rbp), %rsi
    subq %r11, %rsi
    testl %esi, %esi
    jle .l346_107
    subl %r10d, %r9d
    addl %r9d, %ebp
.l346_108:
    cmpq 8(%r15), %rax
    jae .l346_109
    movq (%r15), %rsi
    movb %dl, (%rsi,%rax)
    movq 16(%r15), %rax
.l346_109:
    incq %rax
    movq %rax, 16(%r15)
    decl %ebp
    cmpl $1, %ebp
    ja .l346_108
.l346_107:
    testq %rcx, %rcx
    jns .l346_110
    cmpb $48, %dl
    movq (%rsp), %rbp
    je .l346_111
    cmpq 8(%r15), %rax
    jae .l346_112
    movq (%r15), %rcx
    movb $45, (%rcx,%rax)
    movq 16(%r15), %rax
.l346_112:
    incq %rax
    movq %rax, 16(%r15)
    jmp .l346_111
.l346_110:
    movq (%rsp), %rbp
.l346_111:
    movslq %r8d, %rcx
    decq %rcx
.l346_113:
    cmpq 8(%r15), %rax
    jae .l346_114
    movb 16(%rsp,%rcx), %dl
    movq (%r15), %rsi
    movb %dl, (%rsi,%rax)
    movq 16(%r15), %rax
.l346_114:
    incq %rax
    movq %rax, 16(%r15)
    movq %rcx, %rdx
    decq %rdx
    testl %ecx, %ecx
    movq %rdx, %rcx
    jne .l346_113
.l346_4:
    incq %r14
    movq %r14, %rsi
    jmp .l346_0
.l346_85:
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
.l346_84:
    xorl %ebp, %ebp
    cmpb $71, %r9b
    setne %bpl
    incl %ebp
    jmp .l346_28
.l346_63:
    cmpl $4, %ecx
    ja .l346_4
.l346_61:
    movl %ecx, %ecx
.l346_115:
    cmpq 8(%r15), %rax
    jae .l346_116
    movb 16(%rsp,%rcx), %dl
    movq (%r15), %rsi
    movb %dl, (%rsi,%rax)
    movq 16(%r15), %rax
.l346_116:
    incq %rax
    movq %rax, 16(%r15)
    incq %rcx
    cmpq $5, %rcx
    jne .l346_115
    jmp .l346_4
.l346_2:
    addq $88, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
.l346_51:
    .zero 1
.l346_53:
    .asciz "utc"
.l346_54:
    .asciz "gmt"
.l346_67:
    .asciz "%"
.l346_68:
    .asciz "%Y-%m-%d"
.l346_75:
    .asciz "am"
.l346_76:
    .asciz "pm"
.l346_78:
    .asciz "\n"
.l346_79:
    .asciz "?"
.l346_80:
    .asciz "%H:%M:%S"
.l346_82:
    .asciz "%m/%d/%y"
.l346_86:
    .asciz "%a %b %e %H:%M:%S %Y"
.l346_87:
    .asciz "%H:%M"
.l346_88:
    .asciz "PM"
.l346_89:
    .asciz "AM"
.l346_90:
    .asciz "\t"
.l346_100:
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
    jae .l347_0
    movb $0, (%rbx,%rax)
    jmp .l347_1
.l347_0:
    xorl %eax, %eax
.l347_1:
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
    movl $.l348_0, %esi
    movq %r14, %rdi
    xorl %ecx, %ecx
    callq __lasm_date_text
    movq 16(%r14), %rax
    cmpq $25, %rax
    ja .l348_1
    movb $0, (%rbx,%rax)
.l348_1:
    movq %rbx, %rax
    addq $24, %rsp
    popq %rbx
    popq %r14
    retq
    .section .rodata
.l348_0:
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
    movq $.l350_0, 48(%rsi)
    movq (%rdi), %rdi
    callq __lasm_split
    testq %rax, %rax
    je .l350_1
    leaq 8(%rsp), %rdi
    movq %rbx, %rsi
    callq asctime_r
    jmp .l350_2
.l350_1:
    xorl %ebx, %ebx
.l350_2:
    movq %rbx, %rax
    addq $64, %rsp
    popq %rbx
    retq
    .section .rodata
.l350_0:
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
    jl .l356_0
    mulsd .l356_1(%rip), %xmm0
    movl $2046, %eax
    cmpl %eax, %edi
    cmovll %edi, %eax
    addl $-1023, %eax
    cmpl $2047, %edi
    movl $1023, %edi
    cmovbl %eax, %edi
    jmp .l356_2
.l356_0:
    cmpl $-1023, %edi
    jg .l356_2
    mulsd .l356_3(%rip), %xmm0
    cmpl $-1992, %edi
    ja .l356_4
    mulsd .l356_3(%rip), %xmm0
    leal 1938(%rdi), %eax
    cmpl $-2960, %edi
    movl $-1022, %edi
    cmovael %eax, %edi
    jmp .l356_2
.l356_4:
    addl $969, %edi
.l356_2:
    addl $1023, %edi
    shlq $52, %rdi
    movq %rdi, %xmm1
    mulsd %xmm0, %xmm1
    movapd %xmm1, %xmm0
    retq
    .section .rodata
.l356_1:
    .quad 0x7fe0000000000000
    .balign 8
.l356_3:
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
    jp .l361_0
    ucomisd .l361_1(%rip), %xmm0
    jbe .l361_2
    movsd .l361_3(%rip), %xmm2
    jmp .l361_4
.l361_2:
    xorpd %xmm2, %xmm2
    movsd .l361_5(%rip), %xmm3
    ucomisd %xmm0, %xmm3
    jbe .l361_6
.l361_4:
    movapd %xmm2, %xmm0
    retq
.l361_6:
    movsd .l361_7(%rip), %xmm3
    mulsd %xmm0, %xmm3
    movsd .l361_8(%rip), %xmm2
    addsd %xmm2, %xmm3
    roundsd $9, %xmm3, %xmm4
    cvttsd2si %xmm4, %edi
    movsd .l361_9(%rip), %xmm5
    mulsd %xmm4, %xmm5
    addsd %xmm0, %xmm5
    movsd .l361_10(%rip), %xmm0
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
    mulsd .l361_11(%rip), %xmm4
    addsd %xmm4, %xmm1
    addsd %xmm0, %xmm1
    movapd %xmm3, %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm3
    movsd .l361_12(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l361_13(%rip), %xmm4
    addsd %xmm1, %xmm3
    mulsd %xmm0, %xmm4
    addsd .l361_14(%rip), %xmm4
    movapd %xmm0, %xmm1
    mulsd %xmm0, %xmm4
    addsd .l361_15(%rip), %xmm4
    mulsd %xmm0, %xmm1
    mulsd %xmm0, %xmm4
    addsd .l361_16(%rip), %xmm4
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
    movsd .l361_17(%rip), %xmm6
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
    mulsd .l361_18(%rip), %xmm3
    movsd .l361_8(%rip), %xmm1
    mulsd %xmm3, %xmm1
    ucomisd %xmm1, %xmm0
    jbe .l361_19
    addsd %xmm2, %xmm3
    movapd %xmm3, %xmm0
    jmp scalbn
.l361_19:
    movsd .l361_20(%rip), %xmm1
    mulsd %xmm3, %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l361_21
    subsd %xmm3, %xmm2
.l361_21:
    movapd %xmm2, %xmm0
    jmp scalbn
.l361_0:
    movapd %xmm0, %xmm2
    jmp .l361_4
    .section .rodata
.l361_1:
    .quad 0x4086300000000000
    .balign 8
.l361_3:
    .quad 0x7ff0000000000000
.l361_5:
    .quad 0xc087500000000000
.l361_7:
    .quad 0x40471547652b82fe
.l361_8:
    .quad 0x3fe0000000000000
.l361_9:
    .quad 0xbf962e42fee00000
.l361_10:
    .quad 0xbd9a39ef35600000
.l361_11:
    .quad 0xbb993c7673007e5f
.l361_12:
    .quad 0x3f2a01a01a01a01a
.l361_13:
    .quad 0x3f56c16c16c16c17
.l361_14:
    .quad 0x3f81111111111111
.l361_15:
    .quad 0x3fa5555555555555
.l361_16:
    .quad 0x3fc5555555555555
.l361_17:
    .quad 0x41a0000002000000
.l361_18:
    .quad 0x3cb0000000000000
.l361_20:
    .quad 0xbfe0000000000000
    .balign 4

exp:
    xorps %xmm1, %xmm1
    jmp __lasm_exp

exp2:
    movapd .l363_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    ucomisd .l363_1(%rip), %xmm1
    jbe .l363_2
    xorpd %xmm1, %xmm1
    jmp __lasm_exp
.l363_2:
    xorps %xmm1, %xmm1
    roundsd $9, %xmm0, %xmm1
    ucomisd %xmm0, %xmm1
    jne .l363_3
    jp .l363_3
    cvttsd2si %xmm0, %eax
    cmpl $1024, %eax
    jl .l363_4
    movl $2046, %ecx
    cmpl %ecx, %eax
    cmovll %eax, %ecx
    addl $-1023, %ecx
    cmpl $2047, %eax
    movl $1023, %eax
    cmovbl %ecx, %eax
    movsd .l363_5(%rip), %xmm1
    jmp .l363_6
.l363_3:
    movsd .l363_7(%rip), %xmm1
    addsd %xmm0, %xmm1
    roundsd $9, %xmm1, %xmm1
    ucomisd .l363_8(%rip), %xmm1
    jbe .l363_9
    pushq %rax
    subsd %xmm1, %xmm0
    movsd %xmm1, (%rsp)
    movsd .l363_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l363_11(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movsd .l363_12(%rip), %xmm3
    movapd %xmm2, %xmm4
    mulsd %xmm3, %xmm4
    subsd %xmm1, %xmm4
    movsd .l363_13(%rip), %xmm5
    movapd %xmm0, %xmm6
    subsd %xmm2, %xmm6
    mulsd %xmm5, %xmm2
    subsd %xmm2, %xmm4
    mulsd %xmm6, %xmm3
    addsd %xmm4, %xmm3
    mulsd %xmm5, %xmm6
    mulsd .l363_14(%rip), %xmm0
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
.l363_4:
    cmpl $-1023, %eax
    jg .l363_15
    cmpl $-1992, %eax
    ja .l363_16
    leal 1938(%rax), %ecx
    cmpl $-2960, %eax
    movl $-1022, %eax
    cmovael %ecx, %eax
    xorpd %xmm1, %xmm1
    jmp .l363_6
.l363_9:
    movsd .l363_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l363_11(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l363_12(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    movsd .l363_13(%rip), %xmm6
    mulsd %xmm6, %xmm2
    subsd %xmm2, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    mulsd %xmm6, %xmm3
    subsd %xmm3, %xmm4
    mulsd .l363_14(%rip), %xmm0
    xorpd %xmm2, %xmm2
    addsd %xmm0, %xmm2
    addsd %xmm4, %xmm2
    movapd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    jmp __lasm_exp
.l363_15:
    movsd .l363_17(%rip), %xmm1
    jmp .l363_6
.l363_16:
    addl $969, %eax
    movsd .l363_18(%rip), %xmm1
.l363_6:
    addl $1023, %eax
    shlq $52, %rax
    movq %rax, %xmm0
    mulsd %xmm1, %xmm0
    retq
    .section .rodata
    .balign 16
.l363_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l363_1:
    .quad 0x4091300000000000
.l363_5:
    .quad 0x7fe0000000000000
.l363_7:
    .quad 0x3fe0000000000000
.l363_8:
    .quad 0xc08fe00000000000
.l363_10:
    .quad 0x3fe62e42fefa39ef
.l363_11:
    .quad 0x41a0000002000000
.l363_12:
    .quad 0x3fe62e4300000000
.l363_13:
    .quad 0x3e205c6110000000
.l363_14:
    .quad 0x3c7abc9e3b39803f
.l363_17:
    .quad 0x3ff0000000000000
.l363_18:
    .quad 0x0360000000000000
    .balign 4

exp10:
    movapd .l364_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    ucomisd .l364_1(%rip), %xmm1
    jbe .l364_2
    mulsd .l364_3(%rip), %xmm0
    xorpd %xmm1, %xmm1
    jmp __lasm_exp
.l364_2:
    movsd .l364_4(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l364_5(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l364_6(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    movsd .l364_7(%rip), %xmm6
    mulsd %xmm6, %xmm2
    addsd %xmm5, %xmm2
    mulsd %xmm3, %xmm4
    addsd %xmm2, %xmm4
    mulsd %xmm6, %xmm3
    addsd %xmm4, %xmm3
    mulsd .l364_8(%rip), %xmm0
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
.l364_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l364_1:
    .quad 0x4079000000000000
.l364_3:
    .quad 0x4008000000000000
.l364_4:
    .quad 0x40026bb1bbb55516
.l364_5:
    .quad 0x41a0000002000000
.l364_6:
    .quad 0x40026bb1b8000000
.l364_7:
    .quad 0x3e5daaa8b0000000
.l364_8:
    .quad 0xbcaf48ad494ea3e9
    .balign 4

__lasm_expm1:
    movsd .l365_0(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movsd .l365_1(%rip), %xmm1
    addsd %xmm1, %xmm2
    roundsd $9, %xmm2, %xmm3
    cvttsd2si %xmm3, %eax
    movsd .l365_2(%rip), %xmm4
    mulsd %xmm3, %xmm4
    addsd %xmm0, %xmm4
    movsd .l365_3(%rip), %xmm0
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
    mulsd .l365_4(%rip), %xmm3
    xorpd %xmm5, %xmm5
    addsd %xmm3, %xmm5
    addsd %xmm0, %xmm5
    movapd %xmm2, %xmm0
    addsd %xmm5, %xmm0
    movsd .l365_5(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l365_6(%rip), %xmm4
    subsd %xmm0, %xmm2
    mulsd %xmm0, %xmm4
    addsd .l365_7(%rip), %xmm4
    addsd %xmm5, %xmm2
    mulsd %xmm0, %xmm4
    addsd .l365_8(%rip), %xmm4
    movapd %xmm0, %xmm3
    mulsd %xmm0, %xmm4
    addsd .l365_9(%rip), %xmm4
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
    movsd .l365_10(%rip), %xmm5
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
    movsd .l365_11(%rip), %xmm3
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
.l365_0:
    .quad 0x40471547652b82fe
.l365_1:
    .quad 0x3fe0000000000000
.l365_2:
    .quad 0xbf962e42fee00000
.l365_3:
    .quad 0xbd9a39ef35600000
.l365_4:
    .quad 0xbb993c7673007e5f
.l365_5:
    .quad 0x3f2a01a01a01a01a
.l365_6:
    .quad 0x3f56c16c16c16c17
.l365_7:
    .quad 0x3f81111111111111
.l365_8:
    .quad 0x3fa5555555555555
.l365_9:
    .quad 0x3fc5555555555555
.l365_10:
    .quad 0x41a0000002000000
.l365_11:
    .quad 0xbff0000000000000
    .balign 4

expm1:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    je .l366_0
    movapd .l366_1(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l366_2(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l366_3
.l366_0:
    retq
.l366_3:
    ucomisd .l366_4(%rip), %xmm0
    jbe .l366_5
    xorpd %xmm1, %xmm1
    jmp __lasm_exp
.l366_5:
    movsd .l366_6(%rip), %xmm2
    ucomisd %xmm0, %xmm2
    jbe .l366_7
    movsd .l366_8(%rip), %xmm0
    retq
.l366_7:
    movsd .l366_9(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l366_10
    movapd %xmm0, %xmm1
    mulsd %xmm0, %xmm1
    movsd .l366_11(%rip), %xmm3
    mulsd %xmm1, %xmm3
    movapd %xmm3, %xmm2
    addsd %xmm0, %xmm2
    mulsd %xmm0, %xmm1
    movsd .l366_12(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l366_13(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l366_14(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l366_15(%rip), %xmm4
    mulsd %xmm0, %xmm4
    subsd %xmm2, %xmm0
    addsd %xmm3, %xmm0
    addsd .l366_16(%rip), %xmm4
    mulsd %xmm1, %xmm4
    addsd %xmm0, %xmm4
    addsd %xmm2, %xmm4
    movapd %xmm4, %xmm0
    retq
.l366_10:
    pushq %rax
    callq __lasm_expm1
    addq $8, %rsp
    retq
    .section .rodata
    .balign 16
.l366_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l366_2:
    .quad 0x3c90000000000000
.l366_4:
    .quad 0x4086280000000000
.l366_6:
    .quad 0xc044000000000000
.l366_8:
    .quad 0xbff0000000000000
.l366_9:
    .quad 0x3f761e4f765fd8ae
.l366_11:
    .quad 0x3fe0000000000000
.l366_12:
    .quad 0x3f2a01a01a01a01a
.l366_13:
    .quad 0x3f56c16c16c16c17
.l366_14:
    .quad 0x3f81111111111111
.l366_15:
    .quad 0x3fa5555555555555
.l366_16:
    .quad 0x3fc5555555555555
    .balign 4

__lasm_log:
    movsd .l367_0(%rip), %xmm3
    ucomisd %xmm0, %xmm3
    movsd .l367_1(%rip), %xmm2
    movapd %xmm0, %xmm4
    jbe .l367_2
    mulsd %xmm2, %xmm4
.l367_2:
    movq %xmm4, %rdx
    movabsq $-4604508406521266176, %rax
    addq %rdx, %rax
    movq %rax, %rsi
    sarq $52, %rsi
    leal -54(%rsi), %ecx
    ucomisd %xmm0, %xmm3
    jbe .l367_3
    mulsd %xmm2, %xmm1
.l367_3:
    cmovbel %esi, %ecx
    movabsq $-4503599627370496, %rdi
    andq %rdi, %rax
    subq %rax, %rdx
    movq %rdx, %xmm2
    xorpd %xmm4, %xmm4
    cmpl $1001, %esi
    jge .l367_4
    movabsq $4607182418800017408, %rsi
    subq %rax, %rsi
    movq %rsi, %xmm0
    mulsd %xmm0, %xmm1
    movapd %xmm1, %xmm4
.l367_4:
    movsd .l367_5(%rip), %xmm0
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
    addsd .l367_6(%rip), %xmm1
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
    movsd .l367_7(%rip), %xmm1
    mulsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    subsd %xmm3, %xmm4
    movapd %xmm3, %xmm2
    movapd %xmm3, %xmm5
    movsd .l367_8(%rip), %xmm6
    mulsd %xmm3, %xmm6
    addsd .l367_9(%rip), %xmm6
    mulsd %xmm3, %xmm6
    movsd .l367_10(%rip), %xmm7
    subsd %xmm6, %xmm7
    mulsd %xmm3, %xmm7
    movsd .l367_11(%rip), %xmm6
    subsd %xmm7, %xmm6
    mulsd %xmm3, %xmm6
    movsd .l367_12(%rip), %xmm7
    subsd %xmm6, %xmm7
    mulsd %xmm3, %xmm7
    movsd .l367_13(%rip), %xmm9
    subsd %xmm7, %xmm9
    xorps %xmm6, %xmm6
    cvtsi2sd %ecx, %xmm6
    mulsd %xmm3, %xmm9
    movsd .l367_14(%rip), %xmm10
    mulsd %xmm6, %xmm10
    movsd __lasm_log_table-4312(%rax,%rax,2), %xmm7
    movapd %xmm10, %xmm8
    addsd %xmm7, %xmm8
    movapd %xmm8, %xmm11
    addsd %xmm3, %xmm11
    mulsd .l367_15(%rip), %xmm6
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
    movsd .l367_16(%rip), %xmm3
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
    movsd .l367_17(%rip), %xmm5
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
.l367_0:
    .quad 0x0010000000000000
.l367_1:
    .quad 0x4350000000000000
.l367_5:
    .quad 0x4070000000000000
.l367_6:
    .quad 0xbff0000000000000
.l367_7:
    .quad 0x41a0000002000000
.l367_8:
    .quad 0xbfbc71c71c71c71c
.l367_9:
    .quad 0x3fc0000000000000
.l367_10:
    .quad 0x3fc2492492492492
.l367_11:
    .quad 0x3fc5555555555555
.l367_12:
    .quad 0x3fc999999999999a
.l367_13:
    .quad 0x3fd0000000000000
.l367_14:
    .quad 0x3fe62e42fefa2000
.l367_15:
    .quad 0x3d69ef35793c7673
.l367_16:
    .quad 0x3fd5555555555555
.l367_17:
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
    je .l368_0
    pushq %rax
    xorps %xmm1, %xmm1
    callq __lasm_log
    movapd %xmm0, %xmm1
    addq $8, %rsp
    jmp .l368_1
.l368_0:
    xorpd %xmm1, %xmm1
    movdqa %xmm0, %xmm2
    cmpltsd %xmm1, %xmm2
    movsd .l368_2(%rip), %xmm3
    andpd %xmm2, %xmm3
    andnpd %xmm0, %xmm2
    orpd %xmm3, %xmm2
    cmpeqsd %xmm1, %xmm0
    movapd %xmm0, %xmm3
    andnpd %xmm2, %xmm3
    movsd .l368_3(%rip), %xmm1
    andpd %xmm0, %xmm1
    orpd %xmm3, %xmm1
.l368_1:
    movapd %xmm1, %xmm0
    retq
    .section .rodata
    .balign 8
.l368_2:
    .quad 0x7ff8000000000000
.l368_3:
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
    je .l369_0
    pushq %rax
    xorpd %xmm1, %xmm1
    movapd %xmm2, %xmm0
    callq __lasm_log
    movapd %xmm0, %xmm2
    movapd %xmm1, %xmm0
    movsd .l369_1(%rip), %xmm3
    movapd %xmm2, %xmm1
    mulsd %xmm3, %xmm1
    movsd .l369_2(%rip), %xmm4
    mulsd %xmm2, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm2, %xmm5
    subsd %xmm5, %xmm4
    movapd %xmm2, %xmm5
    subsd %xmm4, %xmm5
    movsd .l369_3(%rip), %xmm6
    movapd %xmm4, %xmm7
    mulsd %xmm6, %xmm7
    subsd %xmm1, %xmm7
    movsd .l369_4(%rip), %xmm8
    mulsd %xmm8, %xmm4
    subsd %xmm4, %xmm7
    mulsd %xmm5, %xmm6
    addsd %xmm7, %xmm6
    mulsd %xmm8, %xmm5
    subsd %xmm5, %xmm6
    mulsd .l369_5(%rip), %xmm2
    mulsd %xmm3, %xmm0
    addsd %xmm2, %xmm0
    addsd %xmm6, %xmm0
    addsd %xmm1, %xmm0
    addq $8, %rsp
    retq
.l369_0:
    pxor %xmm0, %xmm0
    movdqa %xmm2, %xmm1
    cmpltsd %xmm0, %xmm1
    movsd .l369_6(%rip), %xmm3
    andpd %xmm1, %xmm3
    andnpd %xmm2, %xmm1
    orpd %xmm3, %xmm1
    cmpeqsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    andnpd %xmm1, %xmm3
    movsd .l369_7(%rip), %xmm0
    andpd %xmm2, %xmm0
    orpd %xmm3, %xmm0
    retq
    .section .rodata
.l369_1:
    .quad 0x3ff71547652b82fe
.l369_2:
    .quad 0x41a0000002000000
.l369_3:
    .quad 0x3ff7154768000000
.l369_4:
    .quad 0x3e46a3e810000000
.l369_5:
    .quad 0x3c7777d0ffda0d24
    .balign 8
.l369_6:
    .quad 0x7ff8000000000000
.l369_7:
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
    je .l370_0
    pushq %rax
    xorpd %xmm1, %xmm1
    movapd %xmm2, %xmm0
    callq __lasm_log
    movapd %xmm0, %xmm2
    movapd %xmm1, %xmm0
    movsd .l370_1(%rip), %xmm3
    movapd %xmm2, %xmm1
    mulsd %xmm3, %xmm1
    movsd .l370_2(%rip), %xmm4
    mulsd %xmm2, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm2, %xmm5
    subsd %xmm5, %xmm4
    movapd %xmm2, %xmm5
    subsd %xmm4, %xmm5
    movsd .l370_3(%rip), %xmm6
    movapd %xmm4, %xmm7
    mulsd %xmm6, %xmm7
    subsd %xmm1, %xmm7
    movsd .l370_4(%rip), %xmm8
    mulsd %xmm8, %xmm4
    subsd %xmm4, %xmm7
    mulsd %xmm5, %xmm6
    addsd %xmm7, %xmm6
    mulsd %xmm8, %xmm5
    subsd %xmm5, %xmm6
    mulsd .l370_5(%rip), %xmm2
    mulsd %xmm3, %xmm0
    addsd %xmm2, %xmm0
    addsd %xmm6, %xmm0
    addsd %xmm1, %xmm0
    addq $8, %rsp
    retq
.l370_0:
    pxor %xmm0, %xmm0
    movdqa %xmm2, %xmm1
    cmpltsd %xmm0, %xmm1
    movsd .l370_6(%rip), %xmm3
    andpd %xmm1, %xmm3
    andnpd %xmm2, %xmm1
    orpd %xmm3, %xmm1
    cmpeqsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    andnpd %xmm1, %xmm3
    movsd .l370_7(%rip), %xmm0
    andpd %xmm2, %xmm0
    orpd %xmm3, %xmm0
    retq
    .section .rodata
.l370_1:
    .quad 0x3fdbcb7b1526e50e
.l370_2:
    .quad 0x41a0000002000000
.l370_3:
    .quad 0x3fdbcb7b18000000
.l370_4:
    .quad 0x3e26c8d790000000
.l370_5:
    .quad 0x3c695355baaafad3
    .balign 8
.l370_6:
    .quad 0x7ff8000000000000
.l370_7:
    .quad 0xfff0000000000000
    .balign 4

log1p:
    ucomisd .l371_0(%rip), %xmm0
    je .l371_1
    movapd .l371_2(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l371_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    ja .l371_1
    movsd .l371_4(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jae .l371_5
    pushq %rax
    movsd .l371_6(%rip), %xmm3
    movapd %xmm0, %xmm2
    addsd %xmm3, %xmm2
    movsd .l371_4(%rip), %xmm1
    addsd %xmm2, %xmm1
    subsd %xmm1, %xmm0
    subsd %xmm2, %xmm1
    addsd %xmm3, %xmm1
    addsd %xmm0, %xmm1
    movapd %xmm2, %xmm0
    callq __lasm_log
    addq $8, %rsp
.l371_1:
    retq
.l371_5:
    cmpeqsd .l371_4(%rip), %xmm0
    movq %xmm0, %rax
    andl $1, %eax
    movsd .l371_7(,%rax,8), %xmm0
    retq
    .section .rodata
    .balign 8
.l371_0:
    .quad 0x7ff0000000000000
    .balign 16
.l371_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l371_3:
    .quad 0x3c90000000000000
.l371_4:
    .quad 0xbff0000000000000
.l371_6:
    .quad 0x3ff0000000000000
.l371_7:
    .quad 0x7ff8000000000000, 0xfff0000000000000
    .balign 4

pow:
    pushq %rbx
    subq $32, %rsp
    movapd %xmm1, %xmm5
    movsd .l372_0(%rip), %xmm1
    ucomisd %xmm1, %xmm0
    jne .l372_1
    jnp .l372_2
.l372_1:
    movapd %xmm0, %xmm4
    xorpd %xmm0, %xmm0
    ucomisd %xmm0, %xmm5
    jne .l372_3
    jnp .l372_2
.l372_3:
    ucomisd %xmm5, %xmm4
    jp .l372_4
    movapd .l372_5(%rip), %xmm2
    movapd %xmm4, %xmm0
    andpd %xmm2, %xmm0
    andpd %xmm5, %xmm2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm5, %xmm1
    cmpeqpd %xmm5, %xmm1
    movsd .l372_6(%rip), %xmm3
    xorl %ebx, %ebx
    ucomisd %xmm2, %xmm3
    cmplepd %xmm2, %xmm3
    orpd %xmm1, %xmm3
    movd %xmm3, %eax
    jbe .l372_7
    testb $1, %al
    je .l372_7
    cvttsd2si %xmm5, %rbx
    andb $1, %bl
.l372_7:
    ucomisd .l372_8(%rip), %xmm2
    jb .l372_9
    movsd .l372_0(%rip), %xmm1
    ucomisd %xmm1, %xmm0
    jne .l372_10
    jnp .l372_2
.l372_10:
    xorpd %xmm1, %xmm1
    xorpd %xmm2, %xmm2
    cmpnltpd %xmm5, %xmm2
    movsd .l372_0(%rip), %xmm3
    cmpltpd %xmm0, %xmm3
    xorpd %xmm2, %xmm3
    movd %xmm3, %eax
    testb $1, %al
    je .l372_2
    movsd .l372_8(%rip), %xmm1
    jmp .l372_2
.l372_9:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm4
    jne .l372_11
    jnp .l372_12
.l372_11:
    ucomisd .l372_8(%rip), %xmm0
    jae .l372_12
    ucomisd %xmm4, %xmm1
    seta %cl
    xorb $1, %al
    testb %al, %cl
    jne .l372_13
    movsd .l372_0(%rip), %xmm1
    ucomisd %xmm1, %xmm0
    jne .l372_14
    jnp .l372_15
.l372_14:
    xorpd %xmm1, %xmm1
    ucomisd .l372_16(%rip), %xmm2
    jbe .l372_17
    xorpd %xmm2, %xmm2
    cmpnltpd %xmm5, %xmm2
    movsd .l372_0(%rip), %xmm3
    cmpltpd %xmm0, %xmm3
    xorpd %xmm2, %xmm3
    movd %xmm3, %eax
    testb $1, %al
    je .l372_15
    movsd .l372_8(%rip), %xmm1
    jmp .l372_15
.l372_12:
    cmpnltpd %xmm1, %xmm5
    movapd %xmm4, %xmm0
    cmpeqpd %xmm1, %xmm0
    xorpd %xmm5, %xmm0
    movd %xmm0, %eax
    testb $1, %al
    je .l372_18
    movsd .l372_8(%rip), %xmm1
.l372_18:
    testb %bl, %bl
    je .l372_2
    andpd .l372_5(%rip), %xmm1
    andpd .l372_19(%rip), %xmm4
    orpd %xmm4, %xmm1
    jmp .l372_2
.l372_13:
    movsd .l372_20(%rip), %xmm1
    jmp .l372_2
.l372_17:
    movapd %xmm4, 16(%rsp)
    movapd %xmm5, (%rsp)
    callq __lasm_log
    movsd .l372_21(%rip), %xmm2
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
.l372_15:
    testb %bl, %bl
    jne .l372_22
    movapd %xmm1, %xmm0
    jmp .l372_23
.l372_22:
    movapd .l372_19(%rip), %xmm0
    xorpd %xmm1, %xmm0
.l372_23:
    xorpd %xmm2, %xmm2
    cmpltsd %xmm2, %xmm4
    andpd %xmm4, %xmm0
    andnpd %xmm1, %xmm4
    orpd %xmm0, %xmm4
.l372_24:
    movapd %xmm4, %xmm1
.l372_2:
    movapd %xmm1, %xmm0
    addq $32, %rsp
    popq %rbx
    retq
.l372_4:
    addsd %xmm5, %xmm4
    jmp .l372_24
    .section .rodata
    .balign 8
.l372_0:
    .quad 0x3ff0000000000000
    .balign 16
.l372_5:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l372_6:
    .quad 0x4340000000000000
.l372_8:
    .quad 0x7ff0000000000000
.l372_16:
    .quad 0x4400000000000000
.l372_19:
    .quad 0x8000000000000000, 0x8000000000000000
.l372_20:
    .quad 0x7ff8000000000000
.l372_21:
    .quad 0x41a0000002000000
    .balign 4

cbrt:
    movapd %xmm0, %xmm2
    xorpd %xmm0, %xmm0
    ucomisd %xmm0, %xmm2
    jne .l373_0
    jnp .l373_1
.l373_0:
    movapd .l373_2(%rip), %xmm0
    andpd %xmm2, %xmm0
    movsd .l373_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l373_1
    subq $24, %rsp
    xorpd %xmm1, %xmm1
    movapd %xmm2, (%rsp)
    callq __lasm_log
    movsd .l373_4(%rip), %xmm3
    movapd %xmm0, %xmm2
    mulsd %xmm3, %xmm2
    movsd .l373_5(%rip), %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm0, %xmm5
    subsd %xmm5, %xmm4
    movapd %xmm0, %xmm5
    subsd %xmm4, %xmm5
    movsd .l373_6(%rip), %xmm6
    movapd %xmm4, %xmm7
    mulsd %xmm6, %xmm7
    subsd %xmm2, %xmm7
    movsd .l373_7(%rip), %xmm8
    mulsd %xmm8, %xmm4
    subsd %xmm4, %xmm7
    mulsd %xmm5, %xmm6
    addsd %xmm7, %xmm6
    mulsd %xmm8, %xmm5
    mulsd .l373_8(%rip), %xmm0
    subsd %xmm5, %xmm6
    mulsd %xmm3, %xmm1
    addsd %xmm0, %xmm1
    addsd %xmm6, %xmm1
    movapd %xmm2, %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm2
    addsd %xmm2, %xmm1
    callq __lasm_exp
    andpd .l373_2(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l373_9(%rip), %xmm1
    orpd %xmm1, %xmm0
    addq $24, %rsp
    retq
.l373_1:
    movapd %xmm2, %xmm0
    retq
    .section .rodata
    .balign 16
.l373_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l373_3:
    .quad 0x7ff0000000000000
.l373_4:
    .quad 0x3fd5555555555555
.l373_5:
    .quad 0x41a0000002000000
.l373_6:
    .quad 0x3fd5555558000000
.l373_7:
    .quad 0x3e25555558000000
.l373_8:
    .quad 0x3c75555555555555
.l373_9:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

__lasm_half_exp:
    movsd .l374_0(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movsd .l374_1(%rip), %xmm1
    addsd %xmm1, %xmm2
    roundsd $9, %xmm2, %xmm2
    cvttsd2si %xmm2, %edi
    movsd .l374_2(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd %xmm3, %xmm0
    movsd .l374_3(%rip), %xmm3
    mulsd %xmm2, %xmm3
    movapd %xmm3, %xmm5
    addsd %xmm0, %xmm5
    movapd %xmm5, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm5, %xmm6
    subsd %xmm4, %xmm6
    subsd %xmm6, %xmm0
    subsd %xmm4, %xmm3
    mulsd .l374_4(%rip), %xmm2
    addsd %xmm3, %xmm0
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm3, %xmm0
    movapd %xmm5, %xmm4
    addsd %xmm0, %xmm4
    subsd %xmm4, %xmm5
    addsd %xmm5, %xmm0
    movsd .l374_5(%rip), %xmm2
    mulsd %xmm4, %xmm2
    addsd .l374_6(%rip), %xmm2
    movapd %xmm4, %xmm3
    mulsd %xmm4, %xmm2
    addsd .l374_7(%rip), %xmm2
    mulsd %xmm4, %xmm3
    mulsd %xmm4, %xmm2
    addsd .l374_8(%rip), %xmm2
    mulsd %xmm4, %xmm2
    addsd .l374_9(%rip), %xmm2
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
    movsd .l374_10(%rip), %xmm6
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
.l374_0:
    .quad 0x40471547652b82fe
.l374_1:
    .quad 0x3fe0000000000000
.l374_2:
    .quad 0xbf962e42fee00000
.l374_3:
    .quad 0xbd9a39ef35600000
.l374_4:
    .quad 0xbb993c7673007e5f
.l374_5:
    .quad 0x3f2a01a01a01a01a
.l374_6:
    .quad 0x3f56c16c16c16c17
.l374_7:
    .quad 0x3f81111111111111
.l374_8:
    .quad 0x3fa5555555555555
.l374_9:
    .quad 0x3fc5555555555555
.l374_10:
    .quad 0x41a0000002000000
    .balign 4

sinh:
    subq $24, %rsp
    movapd %xmm0, %xmm3
    movapd .l375_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l375_1(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l375_2
    movsd .l375_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    ja .l375_2
    movsd .l375_4(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l375_5
    movapd %xmm3, %xmm0
    mulsd %xmm3, %xmm0
    movsd .l375_6(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l375_7(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l375_8(%rip), %xmm1
    mulsd %xmm0, %xmm1
    mulsd %xmm3, %xmm0
    addsd .l375_9(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd %xmm1, %xmm3
.l375_2:
    movapd %xmm3, %xmm0
.l375_10:
    addq $24, %rsp
    retq
.l375_5:
    ucomisd .l375_11(%rip), %xmm1
    jbe .l375_12
    ucomisd .l375_13(%rip), %xmm1
    ja .l375_14
    movapd %xmm1, %xmm0
    movapd %xmm3, (%rsp)
    callq __lasm_half_exp
    movapd (%rsp), %xmm3
.l375_14:
    andpd .l375_15(%rip), %xmm3
    andpd .l375_0(%rip), %xmm0
    orpd %xmm3, %xmm0
    jmp .l375_10
.l375_12:
    movapd %xmm1, %xmm0
    movapd %xmm3, (%rsp)
    callq __lasm_expm1
    movsd .l375_16(%rip), %xmm2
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
    movsd .l375_17(%rip), %xmm6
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
    mulsd .l375_18(%rip), %xmm0
    andpd .l375_0(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l375_15(%rip), %xmm1
    orpd %xmm1, %xmm0
    jmp .l375_10
    .section .rodata
    .balign 16
.l375_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l375_1:
    .quad 0x7ff0000000000000
.l375_3:
    .quad 0x3e30000000000000
.l375_4:
    .quad 0x3f947ae147ae147b
.l375_6:
    .quad 0x3ec71de3a556c734
.l375_7:
    .quad 0x3f2a01a01a01a01a
.l375_8:
    .quad 0x3f81111111111111
.l375_9:
    .quad 0x3fc5555555555555
.l375_11:
    .quad 0x4044000000000000
.l375_13:
    .quad 0x4086380000000000
.l375_15:
    .quad 0x8000000000000000, 0x8000000000000000
.l375_16:
    .quad 0x3ff0000000000000
.l375_17:
    .quad 0x41a0000002000000
.l375_18:
    .quad 0x3fe0000000000000
    .balign 4

cosh:
    movapd %xmm0, %xmm1
    andpd .l376_0(%rip), %xmm1
    movsd .l376_1(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l376_2
    ucomisd .l376_3(%rip), %xmm1
    jbe .l376_4
    ucomisd .l376_5(%rip), %xmm1
    ja .l376_6
    movapd %xmm1, %xmm0
    jmp __lasm_half_exp
.l376_2:
    movapd %xmm1, %xmm0
    retq
.l376_4:
    movsd .l376_7(%rip), %xmm0
    mulsd %xmm1, %xmm0
    movsd .l376_8(%rip), %xmm2
    addsd %xmm2, %xmm0
    roundsd $9, %xmm0, %xmm0
    cvttsd2si %xmm0, %eax
    movsd .l376_9(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd %xmm1, %xmm3
    movsd .l376_10(%rip), %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm4, %xmm1
    addsd %xmm3, %xmm1
    movapd %xmm1, %xmm5
    subsd %xmm3, %xmm5
    subsd %xmm5, %xmm4
    subsd %xmm1, %xmm5
    addsd %xmm3, %xmm5
    mulsd .l376_11(%rip), %xmm0
    addsd %xmm4, %xmm5
    xorpd %xmm3, %xmm3
    addsd %xmm0, %xmm3
    addsd %xmm5, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    movsd .l376_12(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l376_13(%rip), %xmm3
    movapd %xmm0, %xmm4
    mulsd %xmm0, %xmm3
    addsd .l376_14(%rip), %xmm3
    mulsd %xmm0, %xmm4
    mulsd %xmm0, %xmm3
    addsd .l376_15(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l376_16(%rip), %xmm3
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
    movsd .l376_17(%rip), %xmm1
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
    movsd .l376_18(%rip), %xmm4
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
.l376_6:
    retq
    .section .rodata
    .balign 16
.l376_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l376_1:
    .quad 0x7ff0000000000000
.l376_3:
    .quad 0x4044000000000000
.l376_5:
    .quad 0x4086380000000000
.l376_7:
    .quad 0x40471547652b82fe
.l376_8:
    .quad 0x3fe0000000000000
.l376_9:
    .quad 0xbf962e42fee00000
.l376_10:
    .quad 0xbd9a39ef35600000
.l376_11:
    .quad 0xbb993c7673007e5f
.l376_12:
    .quad 0x3f2a01a01a01a01a
.l376_13:
    .quad 0x3f56c16c16c16c17
.l376_14:
    .quad 0x3f81111111111111
.l376_15:
    .quad 0x3fa5555555555555
.l376_16:
    .quad 0x3fc5555555555555
.l376_17:
    .quad 0x41a0000002000000
.l376_18:
    .quad 0x3ff0000000000000
    .balign 4

tanh:
    movapd %xmm0, %xmm3
    movapd .l377_0(%rip), %xmm0
    andpd %xmm3, %xmm0
    movsd .l377_1(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l377_2
    movsd .l377_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    ja .l377_4
    ucomisd .l377_5(%rip), %xmm0
    ja .l377_6
    movsd .l377_7(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l377_8
    movapd %xmm3, %xmm0
    mulsd %xmm3, %xmm0
    movsd .l377_9(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l377_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l377_11(%rip), %xmm2
    subsd %xmm1, %xmm2
    mulsd %xmm0, %xmm2
    mulsd %xmm3, %xmm0
    movsd .l377_12(%rip), %xmm1
    subsd %xmm2, %xmm1
    mulsd %xmm0, %xmm1
    subsd %xmm1, %xmm3
    jmp .l377_4
.l377_2:
    ucomisd %xmm3, %xmm3
    jp .l377_4
.l377_6:
    andpd .l377_13(%rip), %xmm3
    orpd .l377_14(%rip), %xmm3
.l377_4:
    movapd %xmm3, %xmm0
    retq
.l377_8:
    subq $24, %rsp
    addsd %xmm0, %xmm0
    movapd %xmm3, (%rsp)
    callq __lasm_expm1
    movsd .l377_15(%rip), %xmm3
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
    movsd .l377_16(%rip), %xmm6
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
    andpd .l377_0(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l377_13(%rip), %xmm1
    orpd %xmm1, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l377_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l377_1:
    .quad 0x7ff0000000000000
.l377_3:
    .quad 0x3e30000000000000
.l377_5:
    .quad 0x4036000000000000
.l377_7:
    .quad 0x3f847ae147ae147b
.l377_9:
    .quad 0xbf9664f4882c10fa
.l377_10:
    .quad 0x3faba1ba1ba1ba1c
.l377_11:
    .quad 0x3fc1111111111111
.l377_12:
    .quad 0x3fd5555555555555
.l377_13:
    .quad 0x8000000000000000, 0x8000000000000000
.l377_14:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l377_15:
    .quad 0x4000000000000000
.l377_16:
    .quad 0x41a0000002000000
    .balign 4

asinh:
    subq $24, %rsp
    movapd %xmm0, %xmm4
    movapd .l378_0(%rip), %xmm0
    andpd %xmm4, %xmm0
    movsd .l378_1(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l378_2
    movsd .l378_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    ja .l378_2
    ucomisd .l378_4(%rip), %xmm0
    jbe .l378_5
    xorpd %xmm1, %xmm1
    movapd %xmm4, (%rsp)
    callq __lasm_log
    movsd .l378_6(%rip), %xmm2
    movapd %xmm0, %xmm3
    addsd %xmm2, %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm3, %xmm5
    subsd %xmm4, %xmm5
    subsd %xmm5, %xmm0
    subsd %xmm4, %xmm2
    addsd %xmm2, %xmm0
    addsd .l378_7(%rip), %xmm1
    addsd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    jmp .l378_8
.l378_5:
    movsd .l378_9(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    movapd %xmm4, %xmm1
    mulsd %xmm4, %xmm1
    jbe .l378_10
    movapd %xmm1, %xmm0
    mulsd %xmm4, %xmm0
    movsd .l378_11(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd .l378_12(%rip), %xmm2
    mulsd %xmm1, %xmm2
    movsd .l378_13(%rip), %xmm3
    subsd %xmm2, %xmm3
    mulsd %xmm1, %xmm3
    movsd .l378_14(%rip), %xmm1
    subsd %xmm3, %xmm1
    mulsd %xmm0, %xmm1
    subsd %xmm1, %xmm4
.l378_2:
    movapd %xmm4, %xmm0
    jmp .l378_15
.l378_10:
    movapd %xmm4, (%rsp)
    movsd .l378_16(%rip), %xmm2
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
    movsd .l378_17(%rip), %xmm4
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
    jne .l378_18
    jnp .l378_19
.l378_18:
    xorps %xmm1, %xmm1
    sqrtsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l378_16(%rip), %xmm5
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
.l378_19:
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
.l378_8:
    andpd .l378_0(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l378_20(%rip), %xmm1
    orpd %xmm1, %xmm0
.l378_15:
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l378_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l378_1:
    .quad 0x7ff0000000000000
.l378_3:
    .quad 0x3e30000000000000
.l378_4:
    .quad 0x41b0000000000000
.l378_6:
    .quad 0x3fe62e42fefa39ef
.l378_7:
    .quad 0x3c7abc9e3b39803f
.l378_9:
    .quad 0x3f847ae147ae147b
.l378_11:
    .quad 0xbf9f1c71c71c71c7
.l378_12:
    .quad 0x3fa6db6db6db6db7
.l378_13:
    .quad 0x3fb3333333333333
.l378_14:
    .quad 0x3fc5555555555555
.l378_16:
    .quad 0x41a0000002000000
.l378_17:
    .quad 0x3ff0000000000000
.l378_20:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

acosh:
    pushq %rax
    ucomisd .l379_0(%rip), %xmm0
    jae .l379_1
    movapd %xmm0, %xmm1
    cmpunordsd %xmm0, %xmm1
    andpd %xmm1, %xmm0
    movsd .l379_2(%rip), %xmm2
    andnpd %xmm2, %xmm1
    orpd %xmm0, %xmm1
    jmp .l379_3
.l379_1:
    movsd .l379_4(%rip), %xmm1
    ucomisd %xmm1, %xmm0
    jae .l379_3
    ucomisd .l379_5(%rip), %xmm0
    jbe .l379_6
    xorpd %xmm1, %xmm1
    callq __lasm_log
    movsd .l379_7(%rip), %xmm2
    movapd %xmm0, %xmm3
    addsd %xmm2, %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm3, %xmm5
    subsd %xmm4, %xmm5
    subsd %xmm5, %xmm0
    subsd %xmm4, %xmm2
    addsd %xmm0, %xmm2
    addsd .l379_8(%rip), %xmm1
    addsd %xmm2, %xmm1
    addsd %xmm3, %xmm1
    jmp .l379_3
.l379_6:
    addsd .l379_9(%rip), %xmm0
    movapd %xmm0, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l379_10(%rip), %xmm1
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
    jne .l379_11
    jnp .l379_12
.l379_11:
    xorps %xmm3, %xmm3
    sqrtsd %xmm2, %xmm3
    movapd %xmm3, %xmm4
    mulsd %xmm3, %xmm4
    movsd .l379_10(%rip), %xmm5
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
.l379_12:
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
    movsd .l379_0(%rip), %xmm4
    movapd %xmm2, %xmm0
    addsd %xmm4, %xmm0
    movsd .l379_9(%rip), %xmm1
    addsd %xmm0, %xmm1
    subsd %xmm1, %xmm2
    subsd %xmm0, %xmm1
    addsd %xmm4, %xmm1
    addsd %xmm2, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_log
    movapd %xmm0, %xmm1
.l379_3:
    movapd %xmm1, %xmm0
    popq %rax
    retq
    .section .rodata
    .balign 8
.l379_0:
    .quad 0x3ff0000000000000
.l379_2:
    .quad 0x7ff8000000000000
.l379_4:
    .quad 0x7ff0000000000000
.l379_5:
    .quad 0x41b0000000000000
.l379_7:
    .quad 0x3fe62e42fefa39ef
.l379_8:
    .quad 0x3c7abc9e3b39803f
.l379_9:
    .quad 0xbff0000000000000
.l379_10:
    .quad 0x41a0000002000000
    .balign 4

atanh:
    movapd %xmm0, %xmm2
    movapd .l380_0(%rip), %xmm5
    andpd %xmm0, %xmm5
    movsd .l380_1(%rip), %xmm1
    ucomisd %xmm5, %xmm1
    jbe .l380_2
    movsd .l380_3(%rip), %xmm0
    ucomisd %xmm5, %xmm0
    ja .l380_4
    movsd .l380_5(%rip), %xmm0
    ucomisd %xmm5, %xmm0
    jbe .l380_6
    movapd %xmm2, %xmm0
    mulsd %xmm2, %xmm0
    movsd .l380_7(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l380_8(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l380_9(%rip), %xmm1
    mulsd %xmm0, %xmm1
    mulsd %xmm2, %xmm0
    addsd .l380_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd %xmm1, %xmm2
    jmp .l380_4
.l380_2:
    ucomisd .l380_1(%rip), %xmm5
    jne .l380_11
    jp .l380_11
    andpd .l380_12(%rip), %xmm2
    orpd .l380_13(%rip), %xmm2
    jmp .l380_4
.l380_11:
    movapd %xmm2, %xmm0
    cmpunordsd %xmm2, %xmm0
    andpd %xmm0, %xmm2
    movsd .l380_14(%rip), %xmm1
    andnpd %xmm1, %xmm0
    orpd %xmm0, %xmm2
.l380_4:
    movapd %xmm2, %xmm0
    retq
.l380_6:
    subq $24, %rsp
    movapd %xmm2, (%rsp)
    movapd %xmm5, %xmm2
    addsd %xmm1, %xmm2
    movsd .l380_15(%rip), %xmm0
    movapd %xmm2, %xmm4
    addsd %xmm0, %xmm4
    movapd %xmm1, %xmm3
    subsd %xmm5, %xmm3
    movapd %xmm5, %xmm6
    subsd %xmm4, %xmm6
    subsd %xmm2, %xmm4
    addsd %xmm1, %xmm4
    addsd %xmm6, %xmm4
    movapd .l380_12(%rip), %xmm6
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
    movsd .l380_16(%rip), %xmm6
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
    mulsd .l380_17(%rip), %xmm0
    movapd .l380_0(%rip), %xmm1
    andpd %xmm1, %xmm0
    andnpd (%rsp), %xmm1
    orpd %xmm1, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l380_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l380_1:
    .quad 0x3ff0000000000000
.l380_3:
    .quad 0x3e30000000000000
.l380_5:
    .quad 0x3f847ae147ae147b
.l380_7:
    .quad 0x3fbc71c71c71c71c
.l380_8:
    .quad 0x3fc2492492492492
.l380_9:
    .quad 0x3fc999999999999a
.l380_10:
    .quad 0x3fd5555555555555
.l380_12:
    .quad 0x8000000000000000, 0x8000000000000000
.l380_13:
    .quad 0x7ff0000000000000, 0x7ff0000000000000
.l380_14:
    .quad 0x7ff8000000000000
.l380_15:
    .quad 0xbff0000000000000
.l380_16:
    .quad 0x41a0000002000000
.l380_17:
    .quad 0x3fe0000000000000
    .balign 4

__lasm_quarters:
    movapd .l381_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l381_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jae .l381_2
    movsd .l381_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l381_4
    movsd .l381_5(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l381_6(%rip), %xmm1
    roundsd $9, %xmm1, %xmm3
    movsd .l381_7(%rip), %xmm2
    mulsd %xmm3, %xmm2
    addsd %xmm0, %xmm2
    movsd .l381_8(%rip), %xmm0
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
    movsd .l381_9(%rip), %xmm2
    mulsd %xmm3, %xmm2
    movsd .l381_10(%rip), %xmm4
    mulsd %xmm3, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm3, %xmm5
    subsd %xmm5, %xmm4
    cvttsd2si %xmm3, %eax
    subsd %xmm4, %xmm3
    movsd .l381_11(%rip), %xmm5
    movapd %xmm4, %xmm6
    mulsd %xmm5, %xmm6
    subsd %xmm2, %xmm6
    movsd .l381_12(%rip), %xmm7
    mulsd %xmm7, %xmm4
    subsd %xmm4, %xmm6
    mulsd %xmm3, %xmm5
    addsd %xmm6, %xmm5
    mulsd %xmm7, %xmm3
    subsd %xmm3, %xmm5
    movapd %xmm1, %xmm3
    subsd %xmm2, %xmm3
    xorpd .l381_13(%rip), %xmm2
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
    jmp .l381_14
.l381_2:
    movsd %xmm0, (%rdi)
    movq $0, 8(%rdi)
    xorl %eax, %eax
    retq
.l381_4:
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
.l381_15:
    movl $0, %r10d
    cmpq $37, %r9
    ja .l381_16
    movl __lasm_two_over_pi(,%r9,4), %r10d
.l381_16:
    movl %r10d, -40(%rsp,%r8,4)
    incq %r8
    incq %r9
    cmpq $7, %r8
    jne .l381_15
    movl %esi, %r8d
    movl $8, %r9d
    xorl %esi, %esi
.l381_17:
    movl -48(%rsp,%r9,4), %r10d
    imulq %r8, %r10
    addq %r10, %rsi
    movl %esi, -88(%rsp,%r9,4)
    shrq $32, %rsi
    decq %r9
    cmpq $1, %r9
    jne .l381_17
    orq $1048576, %rdx
    movl %esi, -84(%rsp)
    movl $28, %esi
    xorl %r8d, %r8d
.l381_18:
    movl -44(%rsp,%rsi), %r9d
    imulq %rdx, %r9
    movl -88(%rsp,%rsi), %r10d
    addq %r8, %r10
    addq %r9, %r10
    movl %r10d, -88(%rsp,%rsi)
    movq %r10, %r8
    shrq $32, %r8
    addq $-4, %rsi
    jne .l381_18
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
.l381_19:
    leaq (%rax,%rsi), %r8
    cmpq $8, %r8
    jg .l381_20
    leaq (%rax,%rsi), %r9
    addq $-8, %r9
    movl -4(%rdx,%rsi,4), %r8d
    shlq $32, %r8
    testq %r9, %r9
    je .l381_21
    movl (%rdx,%rsi,4), %r9d
    jmp .l381_22
.l381_20:
    xorl %r8d, %r8d
.l381_21:
    xorl %r9d, %r9d
.l381_22:
    movl %r9d, %r9d
    orq %r8, %r9
    shlq %cl, %r9
    shrq $32, %r9
    movl %r9d, -120(%rsp,%rsi,4)
    incq %rsi
    cmpq $5, %rsi
    jne .l381_19
    movl -120(%rsp), %ecx
    movl -116(%rsp), %eax
    testl %eax, %eax
    js .l381_23
    movl %eax, %edx
    jmp .l381_24
.l381_23:
    xorl %edx, %edx
.l381_25:
    notl -116(%rsp,%rdx,4)
    incq %rdx
    cmpq $4, %rdx
    jne .l381_25
    incl %ecx
    movl -116(%rsp), %edx
.l381_24:
    testl %eax, %eax
    movl %edx, %eax
    cvtsi2sd %rax, %xmm3
    setns %dl
    mulsd .l381_26(%rip), %xmm3
    movl -112(%rsp), %eax
    cvtsi2sd %rax, %xmm2
    mulsd .l381_27(%rip), %xmm2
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
    mulsd .l381_28(%rip), %xmm5
    subsd %xmm4, %xmm2
    movl -104(%rsp), %eax
    cvtsi2sd %rax, %xmm6
    addsd %xmm3, %xmm2
    mulsd .l381_29(%rip), %xmm6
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
    movsd .l381_30(%rip), %xmm4
    movapd %xmm3, %xmm1
    mulsd %xmm4, %xmm1
    movsd .l381_10(%rip), %xmm5
    mulsd %xmm3, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm3, %xmm6
    subsd %xmm6, %xmm5
    movapd %xmm3, %xmm6
    subsd %xmm5, %xmm6
    movsd .l381_31(%rip), %xmm7
    movapd %xmm5, %xmm8
    mulsd %xmm7, %xmm8
    subsd %xmm1, %xmm8
    movsd .l381_32(%rip), %xmm9
    mulsd %xmm9, %xmm5
    subsd %xmm5, %xmm8
    mulsd %xmm6, %xmm7
    addsd %xmm8, %xmm7
    mulsd %xmm9, %xmm6
    subsd %xmm6, %xmm7
    mulsd .l381_33(%rip), %xmm3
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
    jne .l381_34
    movapd .l381_13(%rip), %xmm0
    xorpd %xmm0, %xmm3
    xorpd %xmm0, %xmm1
.l381_34:
    movsd %xmm3, (%rdi)
    movsd %xmm1, 8(%rdi)
.l381_14:
    andl $3, %eax
    retq
    .section .rodata
    .balign 16
.l381_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l381_1:
    .quad 0x3fe921fb54442d18
.l381_3:
    .quad 0x4130000000000000
.l381_5:
    .quad 0x3fe45f306dc9c883
.l381_6:
    .quad 0x3fe0000000000000
.l381_7:
    .quad 0xbff921fb54400000
.l381_8:
    .quad 0xbdd0b4611a600000
.l381_9:
    .quad 0x3ba3198a2e037073
.l381_10:
    .quad 0x41a0000002000000
.l381_11:
    .quad 0x3ba3198a30000000
.l381_12:
    .quad 0x39efc8f8d0000000
.l381_13:
    .quad 0x8000000000000000, 0x8000000000000000
.l381_26:
    .quad 0x3df0000000000000
.l381_27:
    .quad 0x3bf0000000000000
.l381_28:
    .quad 0x39f0000000000000
.l381_29:
    .quad 0x37f0000000000000
.l381_30:
    .quad 0x3ff921fb54442d18
.l381_31:
    .quad 0x3ff921fb58000000
.l381_32:
    .quad 0x3e4dde9740000000
.l381_33:
    .quad 0x3c91a62633145c07
    .balign 4

__lasm_sin:
    movapd %xmm0, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l382_0(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l382_1(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l382_2(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l382_3(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l382_4(%rip), %xmm3
    movapd %xmm2, %xmm4
    mulsd %xmm2, %xmm3
    addsd .l382_5(%rip), %xmm3
    mulsd %xmm0, %xmm4
    mulsd %xmm2, %xmm3
    addsd .l382_6(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l382_7(%rip), %xmm3
    mulsd %xmm4, %xmm3
    mulsd .l382_8(%rip), %xmm2
    addsd .l382_9(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd %xmm3, %xmm2
    addsd %xmm2, %xmm0
    retq
    .section .rodata
    .balign 8
.l382_0:
    .quad 0x3ce952c77030ad4a
.l382_1:
    .quad 0xbd6ae7f3e733b81f
.l382_2:
    .quad 0x3de6124613a86d09
.l382_3:
    .quad 0xbe5ae64567f544e4
.l382_4:
    .quad 0x3ec71de3a556c734
.l382_5:
    .quad 0xbf2a01a01a01a01a
.l382_6:
    .quad 0x3f81111111111111
.l382_7:
    .quad 0xbfc5555555555555
.l382_8:
    .quad 0xbfe0000000000000
.l382_9:
    .quad 0x3ff0000000000000
    .balign 4

__lasm_cos:
    movapd %xmm0, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l383_0(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l383_1(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l383_2(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l383_3(%rip), %xmm3
    mulsd %xmm0, %xmm1
    mulsd %xmm2, %xmm3
    addsd .l383_4(%rip), %xmm3
    movapd %xmm2, %xmm0
    mulsd %xmm2, %xmm3
    addsd .l383_5(%rip), %xmm3
    mulsd %xmm2, %xmm0
    mulsd %xmm2, %xmm3
    addsd .l383_6(%rip), %xmm3
    mulsd %xmm0, %xmm3
    mulsd .l383_7(%rip), %xmm2
    movsd .l383_8(%rip), %xmm0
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
.l383_0:
    .quad 0x3d2ae7f3e733b81f
.l383_1:
    .quad 0xbda93974a8c07c9d
.l383_2:
    .quad 0x3e21eed8eff8d898
.l383_3:
    .quad 0xbe927e4fb7789f5c
.l383_4:
    .quad 0x3efa01a01a01a01a
.l383_5:
    .quad 0xbf56c16c16c16c17
.l383_6:
    .quad 0x3fa5555555555555
.l383_7:
    .quad 0xbfe0000000000000
.l383_8:
    .quad 0x3ff0000000000000
    .balign 4

sin:
    movapd .l384_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l384_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l384_2
    movsd .l384_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    ja .l384_4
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
    jne .l384_5
    callq __lasm_sin
    jmp .l384_6
.l384_2:
    movapd %xmm0, %xmm1
    cmpunordsd %xmm0, %xmm1
    andpd %xmm1, %xmm0
    movsd .l384_7(%rip), %xmm2
    andnpd %xmm2, %xmm1
    orpd %xmm1, %xmm0
    retq
.l384_5:
    callq __lasm_cos
.l384_6:
    cmpl $2, %ebx
    jb .l384_8
    xorpd .l384_9(%rip), %xmm0
.l384_8:
    addq $24, %rsp
    popq %rbx
    popq %r14
.l384_4:
    retq
    .section .rodata
    .balign 16
.l384_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l384_1:
    .quad 0x7ff0000000000000
.l384_3:
    .quad 0x3e40000000000000
.l384_7:
    .quad 0x7ff8000000000000
.l384_9:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

cos:
    movapd %xmm0, %xmm1
    movapd .l385_0(%rip), %xmm0
    andpd %xmm1, %xmm0
    movsd .l385_1(%rip), %xmm2
    ucomisd %xmm0, %xmm2
    jbe .l385_2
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
    jne .l385_3
    callq __lasm_cos
    jmp .l385_4
.l385_2:
    movapd %xmm1, %xmm0
    cmpunordsd %xmm1, %xmm0
    andpd %xmm0, %xmm1
    movsd .l385_5(%rip), %xmm2
    andnpd %xmm2, %xmm0
    orpd %xmm1, %xmm0
    retq
.l385_3:
    callq __lasm_sin
.l385_4:
    testb $2, %bpl
    je .l385_6
    xorps .l385_7(%rip), %xmm0
.l385_6:
    addq $24, %rsp
    popq %rbx
    popq %rbp
    retq
    .section .rodata
    .balign 16
.l385_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l385_1:
    .quad 0x7ff0000000000000
.l385_5:
    .quad 0x7ff8000000000000
.l385_7:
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
    movapd .l386_0(%rip), %xmm2
    andpd %xmm0, %xmm2
    movsd .l386_1(%rip), %xmm1
    ucomisd %xmm2, %xmm1
    jbe .l386_2
    leaq 56(%rsp), %r15
    movapd %xmm0, 32(%rsp)
    movq %r15, %rdi
    movapd %xmm2, 16(%rsp)
    callq __lasm_quarters
    movl %eax, %ebp
    movsd .l386_3(%rip), %xmm0
    ucomisd 16(%rsp), %xmm0
    movsd (%r15), %xmm0
    movsd 8(%r15), %xmm1
    ja .l386_4
    movsd %xmm0, 16(%rsp)
    movsd 16(%rsp), %xmm0
    movsd %xmm1, 8(%rsp)
    movsd 8(%rsp), %xmm1
    callq __lasm_sin
    movsd 8(%rsp), %xmm1
    movaps %xmm0, 32(%rsp)
    movsd 16(%rsp), %xmm0
.l386_4:
    callq __lasm_cos
    testb $1, %bpl
    je .l386_5
    movapd %xmm0, %xmm1
    movapd 32(%rsp), %xmm2
    jmp .l386_6
.l386_2:
    movapd %xmm0, %xmm2
    cmpunordsd %xmm0, %xmm2
    andpd %xmm2, %xmm0
    movsd .l386_7(%rip), %xmm1
    andnpd %xmm1, %xmm2
    orpd %xmm0, %xmm2
    movlpd %xmm2, (%rbx)
    movlpd %xmm2, (%r14)
    jmp .l386_8
.l386_5:
    movapd 32(%rsp), %xmm1
    movapd %xmm0, %xmm2
.l386_6:
    movapd .l386_9(%rip), %xmm0
    cmpl $2, %ebp
    jb .l386_10
    xorpd %xmm0, %xmm1
.l386_10:
    movsd %xmm1, (%r14)
    incl %ebp
    testb $2, %bpl
    je .l386_11
    xorpd %xmm0, %xmm2
.l386_11:
    movsd %xmm2, (%rbx)
.l386_8:
    addq $72, %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
    .balign 16
.l386_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l386_1:
    .quad 0x7ff0000000000000
.l386_3:
    .quad 0x3e40000000000000
.l386_7:
    .quad 0x7ff8000000000000
.l386_9:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

tan:
    movapd .l387_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l387_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l387_2
    movsd .l387_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    ja .l387_4
    pushq %rbx
    subq $16, %rsp
    movq %rsp, %rbx
    movq %rbx, %rdi
    callq __lasm_quarters
    movsd (%rbx), %xmm0
    movapd %xmm0, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l387_5(%rip), %xmm1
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
    movsd .l387_6(%rip), %xmm4
    mulsd %xmm2, %xmm4
    addsd .l387_7(%rip), %xmm4
    movapd %xmm0, %xmm6
    mulsd %xmm2, %xmm4
    addsd .l387_8(%rip), %xmm4
    mulsd %xmm2, %xmm6
    mulsd %xmm2, %xmm4
    addsd .l387_9(%rip), %xmm4
    mulsd %xmm2, %xmm4
    addsd .l387_10(%rip), %xmm4
    mulsd %xmm2, %xmm4
    addsd .l387_11(%rip), %xmm4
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
    addsd .l387_12(%rip), %xmm4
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
    movsd .l387_13(%rip), %xmm8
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
    movsd .l387_14(%rip), %xmm8
    mulsd %xmm8, %xmm5
    movapd %xmm4, %xmm6
    addsd %xmm13, %xmm6
    movapd %xmm6, %xmm7
    subsd %xmm13, %xmm7
    movapd %xmm6, %xmm9
    subsd %xmm7, %xmm9
    subsd %xmm9, %xmm13
    movsd .l387_15(%rip), %xmm9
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
    movsd .l387_16(%rip), %xmm10
    mulsd %xmm2, %xmm10
    addsd .l387_17(%rip), %xmm10
    subsd %xmm12, %xmm11
    mulsd %xmm2, %xmm10
    addsd .l387_18(%rip), %xmm10
    addsd %xmm13, %xmm11
    mulsd %xmm2, %xmm10
    addsd %xmm6, %xmm11
    movapd %xmm4, %xmm6
    addsd %xmm11, %xmm6
    subsd %xmm6, %xmm4
    addsd .l387_19(%rip), %xmm10
    addsd %xmm11, %xmm4
    mulsd %xmm2, %xmm10
    addsd .l387_20(%rip), %xmm10
    mulsd %xmm2, %xmm10
    addsd .l387_21(%rip), %xmm10
    mulsd %xmm2, %xmm10
    mulsd %xmm2, %xmm2
    addsd .l387_22(%rip), %xmm10
    mulsd %xmm2, %xmm10
    movsd .l387_23(%rip), %xmm2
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
    jne .l387_24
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
    jmp .l387_25
.l387_2:
    movapd %xmm0, %xmm1
    cmpunordsd %xmm0, %xmm1
    andpd %xmm1, %xmm0
    movsd .l387_26(%rip), %xmm2
    andnpd %xmm2, %xmm1
    orpd %xmm1, %xmm0
    retq
.l387_24:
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
    xorpd .l387_27(%rip), %xmm0
.l387_25:
    addq $16, %rsp
    popq %rbx
.l387_4:
    retq
    .section .rodata
    .balign 16
.l387_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l387_1:
    .quad 0x7ff0000000000000
.l387_3:
    .quad 0x3e40000000000000
.l387_5:
    .quad 0x41a0000002000000
.l387_6:
    .quad 0x3ce952c77030ad4a
.l387_7:
    .quad 0xbd6ae7f3e733b81f
.l387_8:
    .quad 0x3de6124613a86d09
.l387_9:
    .quad 0xbe5ae64567f544e4
.l387_10:
    .quad 0x3ec71de3a556c734
.l387_11:
    .quad 0xbf2a01a01a01a01a
.l387_12:
    .quad 0x3f81111111111111
.l387_13:
    .quad 0xc018000000000000
.l387_14:
    .quad 0xbfe0000000000000
.l387_15:
    .quad 0x3ff0000000000000
.l387_16:
    .quad 0x3d2ae7f3e733b81f
.l387_17:
    .quad 0xbda93974a8c07c9d
.l387_18:
    .quad 0x3e21eed8eff8d898
.l387_19:
    .quad 0xbe927e4fb7789f5c
.l387_20:
    .quad 0x3efa01a01a01a01a
.l387_21:
    .quad 0xbf56c16c16c16c17
.l387_22:
    .quad 0x3fa5555555555555
.l387_23:
    .quad 0xbff0000000000000
.l387_26:
    .quad 0x7ff8000000000000
.l387_27:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

__lasm_atan:
    ucomisd .l388_0(%rip), %xmm0
    jbe .l388_1
    movsd .l388_0(%rip), %xmm4
    movapd %xmm4, %xmm3
    divsd %xmm0, %xmm3
    movapd %xmm3, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l388_2(%rip), %xmm5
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
    jmp .l388_3
.l388_1:
    movapd %xmm0, %xmm2
.l388_3:
    movsd .l388_4(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l388_5(%rip), %xmm3
    cvttsd2si %xmm3, %eax
    testl %eax, %eax
    je .l388_6
    xorps %xmm6, %xmm6
    cvtsi2sd %eax, %xmm6
    mulsd .l388_7(%rip), %xmm6
    movapd .l388_8(%rip), %xmm4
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
    movsd .l388_0(%rip), %xmm1
    movapd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    movsd .l388_9(%rip), %xmm8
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
    movsd .l388_2(%rip), %xmm7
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
.l388_6:
    cltq
    shlq $4, %rax
    ucomisd .l388_0(%rip), %xmm0
    movapd %xmm2, %xmm0
    mulsd %xmm2, %xmm0
    movsd .l388_10(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l388_11(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l388_12(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l388_13(%rip), %xmm3
    movapd %xmm2, %xmm4
    mulsd %xmm0, %xmm3
    addsd .l388_14(%rip), %xmm3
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
    jbe .l388_15
    movapd .l388_8(%rip), %xmm2
    xorpd %xmm0, %xmm2
    movsd .l388_16(%rip), %xmm3
    movsd .l388_17(%rip), %xmm4
    subsd %xmm1, %xmm4
    movapd %xmm3, %xmm1
    subsd %xmm0, %xmm1
    movsd .l388_18(%rip), %xmm0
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
.l388_15:
    retq
    .section .rodata
    .balign 8
.l388_0:
    .quad 0x3ff0000000000000
.l388_2:
    .quad 0x41a0000002000000
.l388_4:
    .quad 0x4030000000000000
.l388_5:
    .quad 0x3fe0000000000000
.l388_7:
    .quad 0x3fb0000000000000
    .balign 16
.l388_8:
    .quad 0x8000000000000000, 0x8000000000000000
.l388_9:
    .quad 0xbff0000000000000
.l388_10:
    .quad 0xbfb745d1745d1746
.l388_11:
    .quad 0x3fbc71c71c71c71c
.l388_12:
    .quad 0xbfc2492492492492
.l388_13:
    .quad 0x3fc999999999999a
.l388_14:
    .quad 0xbfd5555555555555
.l388_16:
    .quad 0x3ff921fb54442d18
.l388_17:
    .quad 0x3c91a62633145c07
.l388_18:
    .quad 0xbff921fb54442d18
    .balign 4

atan:
    movapd %xmm0, %xmm2
    ucomisd %xmm0, %xmm0
    jp .l389_0
    movapd .l389_1(%rip), %xmm0
    andpd %xmm2, %xmm0
    movsd .l389_2(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    ja .l389_0
    ucomisd .l389_3(%rip), %xmm0
    jbe .l389_4
    andpd .l389_5(%rip), %xmm2
    orpd .l389_6(%rip), %xmm2
.l389_0:
    movapd %xmm2, %xmm0
    retq
.l389_4:
    subq $24, %rsp
    xorpd %xmm1, %xmm1
    movapd %xmm2, (%rsp)
    callq __lasm_atan
    andpd .l389_1(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l389_5(%rip), %xmm1
    orpd %xmm1, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l389_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l389_2:
    .quad 0x3e40000000000000
.l389_3:
    .quad 0x43b0000000000000
.l389_5:
    .quad 0x8000000000000000, 0x8000000000000000
.l389_6:
    .quad 0x3ff921fb54442d18, 0x3ff921fb54442d18
    .balign 4

atan2:
    pushq %rbx
    subq $16, %rsp
    movapd %xmm0, %xmm6
    ucomisd %xmm0, %xmm1
    jp .l390_0
    movq %xmm1, %rbx
    xorpd %xmm0, %xmm0
    ucomisd %xmm0, %xmm6
    jne .l390_1
    jp .l390_1
    testq %rbx, %rbx
    jns .l390_2
.l390_3:
    andpd .l390_4(%rip), %xmm6
    orpd .l390_5(%rip), %xmm6
    jmp .l390_2
.l390_1:
    ucomisd %xmm0, %xmm1
    jne .l390_6
    jp .l390_6
    andpd .l390_4(%rip), %xmm6
    orpd .l390_7(%rip), %xmm6
    jmp .l390_2
.l390_6:
    movapd .l390_8(%rip), %xmm0
    movapd %xmm6, %xmm2
    andpd %xmm0, %xmm2
    andpd %xmm1, %xmm0
    ucomisd .l390_9(%rip), %xmm2
    jae .l390_10
    ucomisd .l390_9(%rip), %xmm0
    jae .l390_10
    ucomisd .l390_11(%rip), %xmm2
    ja .l390_12
    ucomisd .l390_11(%rip), %xmm0
    ja .l390_12
    movsd .l390_13(%rip), %xmm3
    ucomisd %xmm2, %xmm3
    ja .l390_14
    ucomisd %xmm0, %xmm3
    jbe .l390_15
.l390_14:
    movsd .l390_11(%rip), %xmm3
    jmp .l390_16
.l390_10:
    movsd .l390_9(%rip), %xmm3
    xorl %eax, %eax
    ucomisd %xmm3, %xmm0
    setb %al
    movapd %xmm3, %xmm0
    cmpnlesd %xmm2, %xmm0
    movsd .l390_17(,%rax,8), %xmm1
    andnpd %xmm1, %xmm0
    movapd %xmm0, %xmm1
    jb .l390_18
    movsd .l390_19(%rip), %xmm1
.l390_18:
    ucomisd %xmm3, %xmm2
    jae .l390_20
    movsd .l390_21(%rip), %xmm1
.l390_20:
    testq %rbx, %rbx
    js .l390_22
    movapd %xmm0, %xmm1
.l390_22:
    andpd .l390_8(%rip), %xmm1
    andpd .l390_4(%rip), %xmm6
    orpd %xmm1, %xmm6
    jmp .l390_2
.l390_12:
    movsd .l390_23(%rip), %xmm3
.l390_16:
    mulsd %xmm3, %xmm2
    mulsd %xmm3, %xmm0
.l390_15:
    movsd .l390_24(%rip), %xmm3
    mulsd %xmm0, %xmm3
    ucomisd %xmm2, %xmm3
    jbe .l390_25
    testq %rbx, %rbx
    js .l390_3
    divsd %xmm1, %xmm6
.l390_2:
    movapd %xmm6, %xmm0
.l390_26:
    addq $16, %rsp
    popq %rbx
    retq
.l390_25:
    movsd .l390_27(%rip), %xmm1
    mulsd %xmm0, %xmm1
    ucomisd %xmm1, %xmm2
    jbe .l390_28
    movsd .l390_29(%rip), %xmm1
    movsd .l390_30(%rip), %xmm0
    jmp .l390_31
.l390_28:
    movapd %xmm2, %xmm1
    divsd %xmm0, %xmm1
    movapd %xmm0, %xmm3
    mulsd %xmm1, %xmm3
    movsd .l390_32(%rip), %xmm4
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
.l390_31:
    testq %rbx, %rbx
    jns .l390_33
    movapd .l390_4(%rip), %xmm2
    xorpd %xmm0, %xmm2
    movsd .l390_21(%rip), %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movsd .l390_34(%rip), %xmm5
    addsd %xmm4, %xmm5
    subsd %xmm5, %xmm2
    subsd %xmm4, %xmm5
    addsd %xmm3, %xmm5
    addsd %xmm2, %xmm5
    movsd .l390_35(%rip), %xmm0
    subsd %xmm1, %xmm0
    addsd %xmm5, %xmm0
    addsd %xmm4, %xmm0
.l390_33:
    andpd .l390_4(%rip), %xmm6
    andpd .l390_8(%rip), %xmm0
    orpd %xmm6, %xmm0
    jmp .l390_26
.l390_0:
    addsd %xmm1, %xmm6
    jmp .l390_2
    .section .rodata
.l390_4:
    .quad 0x8000000000000000, 0x8000000000000000
.l390_5:
    .quad 0x400921fb54442d18, 0x400921fb54442d18
.l390_7:
    .quad 0x3ff921fb54442d18, 0x3ff921fb54442d18
    .balign 16
.l390_8:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l390_9:
    .quad 0x7ff0000000000000
.l390_11:
    .quad 0x5f30000000000000
.l390_13:
    .quad 0x26f0000000000000
.l390_17:
    .quad 0x3fe921fb54442d18, 0x3ff921fb54442d18
.l390_19:
    .quad 0x4002d97c7f3321d2
.l390_21:
    .quad 0x400921fb54442d18
.l390_23:
    .quad 0x1a70000000000000
.l390_24:
    .quad 0x3c30000000000000
.l390_27:
    .quad 0x43b0000000000000
.l390_29:
    .quad 0x3c91a62633145c07
.l390_30:
    .quad 0x3ff921fb54442d18
.l390_32:
    .quad 0x41a0000002000000
.l390_34:
    .quad 0xc00921fb54442d18
.l390_35:
    .quad 0x3ca1a62633145c07
    .balign 4

asin:
    movapd %xmm0, %xmm8
    movapd .l391_0(%rip), %xmm2
    andpd %xmm0, %xmm2
    movsd .l391_1(%rip), %xmm1
    ucomisd %xmm2, %xmm1
    jae .l391_2
    movapd %xmm8, %xmm0
    cmpunordsd %xmm8, %xmm0
    andpd %xmm0, %xmm8
    movsd .l391_3(%rip), %xmm1
    andnpd %xmm1, %xmm0
    orpd %xmm0, %xmm8
    jmp .l391_4
.l391_2:
    movsd .l391_5(%rip), %xmm0
    ucomisd %xmm2, %xmm0
    jbe .l391_6
.l391_4:
    movapd %xmm8, %xmm0
    retq
.l391_6:
    movapd %xmm8, %xmm3
    mulsd %xmm8, %xmm3
    movsd .l391_7(%rip), %xmm0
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
    xorpd .l391_8(%rip), %xmm3
    movsd .l391_9(%rip), %xmm5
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
    jne .l391_10
    jnp .l391_11
.l391_10:
    xorps %xmm1, %xmm1
    sqrtsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l391_7(%rip), %xmm5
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
.l391_11:
    subq $24, %rsp
    movsd .l391_12(%rip), %xmm1
    mulsd %xmm3, %xmm1
    ucomisd %xmm1, %xmm2
    jbe .l391_13
    movsd .l391_14(%rip), %xmm0
    jmp .l391_15
.l391_13:
    movapd %xmm2, %xmm1
    divsd %xmm3, %xmm1
    movapd %xmm3, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l391_7(%rip), %xmm5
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
.l391_15:
    andpd .l391_8(%rip), %xmm8
    andpd .l391_0(%rip), %xmm0
    orpd %xmm8, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l391_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l391_1:
    .quad 0x3ff0000000000000
.l391_3:
    .quad 0x7ff8000000000000
.l391_5:
    .quad 0x3e40000000000000
.l391_7:
    .quad 0x41a0000002000000
.l391_8:
    .quad 0x8000000000000000, 0x8000000000000000
.l391_9:
    .quad 0xbff0000000000000
.l391_12:
    .quad 0x43b0000000000000
.l391_14:
    .quad 0x3ff921fb54442d18
    .balign 4

acos:
    subq $24, %rsp
    movapd %xmm0, %xmm10
    movapd .l392_0(%rip), %xmm0
    andpd %xmm10, %xmm0
    movsd .l392_1(%rip), %xmm5
    ucomisd %xmm0, %xmm5
    jae .l392_2
    movapd %xmm10, %xmm0
    cmpunordsd %xmm10, %xmm0
    andpd %xmm0, %xmm10
    movsd .l392_3(%rip), %xmm1
    andnpd %xmm1, %xmm0
    orpd %xmm10, %xmm0
    jmp .l392_4
.l392_2:
    movsd .l392_5(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l392_6
    movsd .l392_7(%rip), %xmm0
    jmp .l392_4
.l392_6:
    ucomisd .l392_8(%rip), %xmm0
    jbe .l392_9
    movapd .l392_10(%rip), %xmm4
    xorpd %xmm0, %xmm4
    movapd %xmm5, %xmm2
    subsd %xmm0, %xmm2
    movsd .l392_11(%rip), %xmm1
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
    movsd .l392_12(%rip), %xmm5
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
    jmp .l392_13
.l392_9:
    movapd %xmm10, %xmm1
    mulsd %xmm10, %xmm1
    movsd .l392_12(%rip), %xmm2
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
    xorpd .l392_10(%rip), %xmm1
    movsd .l392_11(%rip), %xmm4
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
.l392_13:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm3
    jne .l392_14
    jnp .l392_15
.l392_14:
    xorps %xmm1, %xmm1
    sqrtsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l392_12(%rip), %xmm5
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
.l392_15:
    movsd .l392_16(%rip), %xmm1
    mulsd %xmm0, %xmm1
    ucomisd %xmm1, %xmm3
    jbe .l392_17
    movsd .l392_18(%rip), %xmm1
    movsd .l392_7(%rip), %xmm0
    jmp .l392_19
.l392_17:
    movapd %xmm3, %xmm1
    divsd %xmm0, %xmm1
    movapd %xmm0, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l392_12(%rip), %xmm5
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
    movsd .l392_20(%rip), %xmm3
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
.l392_19:
    xorpd %xmm2, %xmm2
    ucomisd %xmm10, %xmm2
    jbe .l392_4
    movapd .l392_10(%rip), %xmm2
    xorpd %xmm0, %xmm2
    movsd .l392_21(%rip), %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movsd .l392_22(%rip), %xmm5
    addsd %xmm4, %xmm5
    subsd %xmm5, %xmm2
    subsd %xmm4, %xmm5
    addsd %xmm3, %xmm5
    addsd %xmm2, %xmm5
    movsd .l392_23(%rip), %xmm0
    subsd %xmm1, %xmm0
    addsd %xmm5, %xmm0
    addsd %xmm4, %xmm0
.l392_4:
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l392_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l392_1:
    .quad 0x3ff0000000000000
.l392_3:
    .quad 0x7ff8000000000000
.l392_5:
    .quad 0x3c30000000000000
.l392_7:
    .quad 0x3ff921fb54442d18
.l392_8:
    .quad 0x3fe0000000000000
.l392_10:
    .quad 0x8000000000000000, 0x8000000000000000
.l392_11:
    .quad 0xbff0000000000000
.l392_12:
    .quad 0x41a0000002000000
.l392_16:
    .quad 0x43b0000000000000
.l392_18:
    .quad 0x3c91a62633145c07
.l392_20:
    .quad 0x8000000000000000
.l392_21:
    .quad 0x400921fb54442d18
.l392_22:
    .quad 0xc00921fb54442d18
.l392_23:
    .quad 0x3ca1a62633145c07
    .balign 4

hypot:
    movapd %xmm0, %xmm2
    movapd .l393_0(%rip), %xmm4
    movapd %xmm0, %xmm3
    andpd %xmm4, %xmm3
    movsd .l393_1(%rip), %xmm0
    ucomisd %xmm0, %xmm3
    jae .l393_2
    andpd %xmm1, %xmm4
    ucomisd .l393_1(%rip), %xmm4
    jae .l393_2
    ucomisd %xmm1, %xmm2
    jp .l393_3
    movapd %xmm3, %xmm1
    minsd %xmm4, %xmm1
    movapd %xmm4, %xmm2
    maxsd %xmm3, %xmm2
    movsd .l393_4(%rip), %xmm0
    mulsd %xmm2, %xmm0
    ucomisd %xmm1, %xmm0
    jae .l393_3
    ucomisd .l393_5(%rip), %xmm2
    jbe .l393_6
    movsd .l393_7(%rip), %xmm0
    mulsd %xmm0, %xmm2
    mulsd %xmm0, %xmm1
    movsd .l393_8(%rip), %xmm0
    jmp .l393_9
.l393_3:
    addsd %xmm4, %xmm3
    movapd %xmm3, %xmm0
    retq
.l393_6:
    movsd .l393_10(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l393_11
    movsd .l393_8(%rip), %xmm0
    mulsd %xmm0, %xmm2
    mulsd %xmm0, %xmm1
    movsd .l393_7(%rip), %xmm0
    jmp .l393_9
.l393_11:
    movsd .l393_12(%rip), %xmm0
.l393_9:
    movapd %xmm2, %xmm3
    mulsd %xmm2, %xmm3
    movsd .l393_13(%rip), %xmm4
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
    jne .l393_14
    jnp .l393_15
.l393_14:
    subsd %xmm1, %xmm4
    addsd %xmm4, %xmm2
    xorps %xmm3, %xmm3
    sqrtsd %xmm1, %xmm3
    movapd %xmm3, %xmm4
    mulsd %xmm3, %xmm4
    movsd .l393_13(%rip), %xmm5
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
.l393_15:
    mulsd %xmm1, %xmm0
.l393_2:
    retq
    .section .rodata
    .balign 16
.l393_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l393_1:
    .quad 0x7ff0000000000000
.l393_4:
    .quad 0x3c30000000000000
.l393_5:
    .quad 0x5f30000000000000
.l393_7:
    .quad 0x1a70000000000000
.l393_8:
    .quad 0x6570000000000000
.l393_10:
    .quad 0x26f0000000000000
.l393_12:
    .quad 0x3ff0000000000000
.l393_13:
    .quad 0x41a0000002000000
    .balign 4

hypotf:
    cvtss2sd %xmm0, %xmm2
    movaps .l394_0(%rip), %xmm3
    andps %xmm2, %xmm3
    movss .l394_1(%rip), %xmm0
    ucomisd .l394_2(%rip), %xmm3
    jb .l394_3
.l394_4:
    retq
.l394_3:
    cvtss2sd %xmm1, %xmm1
    movaps .l394_0(%rip), %xmm3
    andps %xmm1, %xmm3
    ucomisd .l394_2(%rip), %xmm3
    jae .l394_4
    mulsd %xmm2, %xmm2
    mulsd %xmm1, %xmm1
    addsd %xmm2, %xmm1
    xorps %xmm0, %xmm0
    sqrtsd %xmm1, %xmm0
    cvtsd2ss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 16
.l394_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 4
.l394_1:
    .long 0x7f800000
    .balign 8
.l394_2:
    .quad 0x7ff0000000000000
    .balign 4

fmod:
    movapd %xmm0, %xmm4
    ucomisd %xmm1, %xmm0
    jp .l395_0
    movapd .l395_1(%rip), %xmm2
    andpd %xmm4, %xmm2
    ucomisd .l395_2(%rip), %xmm2
    movsd .l395_3(%rip), %xmm0
    jae .l395_4
    xorpd %xmm3, %xmm3
    ucomisd %xmm3, %xmm1
    jne .l395_5
    jnp .l395_4
.l395_5:
    andpd .l395_1(%rip), %xmm1
    movsd .l395_2(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l395_6
    movq %xmm2, %rax
    movq %xmm1, %rdx
    cmpq %rax, %rdx
    ja .l395_6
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
.l395_7:
    cmpq %rsi, %r9
    jae .l395_8
    decl %ecx
    leaq -1(,%rax,2), %r9
    addq %rax, %rax
    jmp .l395_7
.l395_8:
    andq %rsi, %rdx
    testl %r8d, %r8d
    je .l395_9
    addq %rdx, %rsi
    incq %rsi
    jmp .l395_10
.l395_9:
    leaq (%rdx,%rdx), %rsi
    decl %edi
    shrq $51, %rdx
    movq %rsi, %rdx
    je .l395_9
.l395_10:
    cmpl %ecx, %edi
    jle .l395_11
.l395_6:
    movapd %xmm4, %xmm0
    retq
.l395_11:
    subq $24, %rsp
    xorl %edx, %edx
    cmpq %rsi, %rax
    cmovaeq %rsi, %rdx
    subq %rdx, %rax
    movl %edi, %edx
    subl %ecx, %edx
    movaps %xmm4, (%rsp)
    je .l395_12
.l395_13:
    addq %rax, %rax
    cmpq %rsi, %rax
    jb .l395_14
    movq %rsi, %rcx
    jmp .l395_15
.l395_14:
    xorl %ecx, %ecx
.l395_15:
    subq %rcx, %rax
    incl %edx
    jne .l395_13
.l395_12:
    movq %rax, %xmm0
    punpckldq .l395_16(%rip), %xmm0
    subpd .l395_17(%rip), %xmm0
    haddpd %xmm0, %xmm0
    addl $-1075, %edi
    callq scalbn
    movapd (%rsp), %xmm1
    andpd .l395_18(%rip), %xmm1
    orpd .l395_19(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movapd %xmm1, %xmm0
    addq $24, %rsp
.l395_4:
    retq
.l395_0:
    addsd %xmm1, %xmm4
    jmp .l395_6
    .section .rodata
    .balign 16
.l395_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l395_2:
    .quad 0x7ff0000000000000
.l395_3:
    .quad 0x7ff8000000000000
.l395_16:
    .long 1127219200, 1160773632, 0, 0
.l395_17:
    .quad 0x4330000000000000, 0x4530000000000000
.l395_18:
    .quad 0x8000000000000000, 0x8000000000000000
.l395_19:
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
    jp .l396_0
    movapd .l396_1(%rip), %xmm2
    movapd %xmm5, %xmm4
    andpd %xmm2, %xmm4
    xorl %r15d, %r15d
    ucomisd .l396_2(%rip), %xmm4
    movsd .l396_3(%rip), %xmm0
    jae .l396_4
    xorpd %xmm3, %xmm3
    ucomisd %xmm3, %xmm1
    jne .l396_5
    jnp .l396_4
.l396_5:
    andpd %xmm1, %xmm2
    movsd .l396_2(%rip), %xmm0
    ucomisd %xmm2, %xmm0
    jbe .l396_6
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
.l396_7:
    cmpq %rcx, %r9
    jae .l396_8
    decl %edx
    leaq -1(,%rax,2), %r9
    addq %rax, %rax
    jmp .l396_7
.l396_8:
    andq %rcx, %rsi
    testl %r8d, %r8d
    je .l396_9
    addq %rsi, %rcx
    incq %rcx
    jmp .l396_10
.l396_9:
    leaq (%rsi,%rsi), %rcx
    decl %edi
    shrq $51, %rsi
    movq %rcx, %rsi
    je .l396_9
.l396_10:
    cmpl %edx, %edi
    jle .l396_11
    movapd %xmm4, %xmm0
    addsd %xmm4, %xmm0
    ucomisd %xmm2, %xmm0
    jbe .l396_6
    incl %edx
    cmpl %edi, %edx
    jl .l396_6
    andpd .l396_12(%rip), %xmm5
    orpd .l396_13(%rip), %xmm5
    subsd %xmm2, %xmm4
    mulsd %xmm5, %xmm4
    movl $1, %r15d
    movapd %xmm4, %xmm0
    jmp .l396_4
.l396_11:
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
    je .l396_14
.l396_15:
    addq %rax, %rax
    xorl %esi, %esi
    cmpq %rcx, %rax
    setae %sil
    leal (%rsi,%r15,2), %r15d
    movl $0, %edx
    cmovaeq %rcx, %rdx
    subq %rdx, %rax
    incl %r8d
    jne .l396_15
.l396_14:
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
    punpckldq .l396_16(%rip), %xmm0
    subpd .l396_17(%rip), %xmm0
    haddpd %xmm0, %xmm0
    addl $-1075, %edi
    callq scalbn
    movzbl %bpl, %eax
    movapd .l396_12(%rip), %xmm1
    movapd 16(%rsp), %xmm2
    andpd %xmm1, %xmm2
    orpd .l396_13(%rip), %xmm2
    testb %bpl, %bpl
    je .l396_18
    xorpd %xmm1, %xmm0
.l396_18:
    movaps (%rsp), %xmm1
    addl %eax, %r15d
    mulsd %xmm0, %xmm2
    andl $7, %r15d
    movapd %xmm2, %xmm0
    jmp .l396_4
.l396_0:
    addsd %xmm1, %xmm5
    xorl %r15d, %r15d
.l396_6:
    movapd %xmm5, %xmm0
.l396_4:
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
.l396_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l396_2:
    .quad 0x7ff0000000000000
.l396_3:
    .quad 0x7ff8000000000000
.l396_12:
    .quad 0x8000000000000000, 0x8000000000000000
.l396_13:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l396_16:
    .long 1127219200, 1160773632, 0, 0
.l396_17:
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
    jne .l399_0
    jp .l399_0
.l399_1:
    retq
.l399_0:
    movapd .l399_2(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l399_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l399_1
    movsd .l399_4(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l399_5
    mulsd .l399_6(%rip), %xmm0
.l399_5:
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
.l399_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l399_3:
    .quad 0x7ff0000000000000
.l399_4:
    .quad 0x0010000000000000
.l399_6:
    .quad 0x4350000000000000
    .balign 4

frexpf:
    movl $0, (%rdi)
    xorps %xmm1, %xmm1
    ucomiss %xmm1, %xmm0
    jne .l400_0
    jp .l400_0
.l400_1:
    retq
.l400_0:
    cvtss2sd %xmm0, %xmm2
    movaps .l400_2(%rip), %xmm1
    andps %xmm2, %xmm1
    movsd .l400_3(%rip), %xmm3
    ucomisd %xmm1, %xmm3
    jbe .l400_1
    movsd .l400_4(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l400_5
    mulsd .l400_6(%rip), %xmm2
.l400_5:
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
.l400_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l400_3:
    .quad 0x7ff0000000000000
.l400_4:
    .quad 0x0010000000000000
.l400_6:
    .quad 0x4350000000000000
    .balign 4

ilogb:
    movl $-2147483648, %eax
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jne .l401_0
    jp .l401_0
    retq
.l401_0:
    movapd .l401_1(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l401_2(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l401_3
    movsd .l401_4(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l401_5
    mulsd .l401_6(%rip), %xmm0
.l401_5:
    movq %xmm0, %rax
    shrq $52, %rax
    andl $2047, %eax
    leal -1077(%rax), %ecx
    addl $-1023, %eax
    ucomisd %xmm1, %xmm2
    cmoval %ecx, %eax
    retq
.l401_3:
    xorl %eax, %eax
    ucomisd %xmm0, %xmm0
    setp %al
    addl $2147483647, %eax
    retq
    .section .rodata
    .balign 16
.l401_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l401_2:
    .quad 0x7ff0000000000000
.l401_4:
    .quad 0x0010000000000000
.l401_6:
    .quad 0x4350000000000000
    .balign 4

ilogbf:
    movl $-2147483648, %eax
    xorps %xmm1, %xmm1
    ucomiss %xmm1, %xmm0
    jne .l402_0
    jp .l402_0
    retq
.l402_0:
    cvtss2sd %xmm0, %xmm2
    movaps .l402_1(%rip), %xmm1
    andps %xmm2, %xmm1
    movsd .l402_2(%rip), %xmm3
    ucomisd %xmm1, %xmm3
    jbe .l402_3
    movsd .l402_4(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l402_5
    mulsd .l402_6(%rip), %xmm2
.l402_5:
    movq %xmm2, %rax
    shrq $52, %rax
    andl $2047, %eax
    leal -1077(%rax), %ecx
    addl $-1023, %eax
    ucomisd %xmm1, %xmm0
    cmoval %ecx, %eax
    retq
.l402_3:
    xorl %eax, %eax
    ucomiss %xmm0, %xmm0
    setp %al
    addl $2147483647, %eax
    retq
    .section .rodata
    .balign 16
.l402_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l402_2:
    .quad 0x7ff0000000000000
.l402_4:
    .quad 0x0010000000000000
.l402_6:
    .quad 0x4350000000000000
    .balign 4

logb:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jne .l403_0
    jp .l403_0
    movsd .l403_1(%rip), %xmm0
    retq
.l403_0:
    movapd .l403_2(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l403_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l403_4
    movsd .l403_5(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l403_6
    mulsd .l403_7(%rip), %xmm0
.l403_6:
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
.l403_4:
    mulsd %xmm0, %xmm0
    retq
    .section .rodata
    .balign 8
.l403_1:
    .quad 0xfff0000000000000
    .balign 16
.l403_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l403_3:
    .quad 0x7ff0000000000000
.l403_5:
    .quad 0x0010000000000000
.l403_7:
    .quad 0x4350000000000000
    .balign 4

logbf:
    xorps %xmm1, %xmm1
    ucomiss %xmm1, %xmm0
    jne .l404_0
    jp .l404_0
    movsd .l404_1(%rip), %xmm0
    jmp .l404_2
.l404_0:
    cvtss2sd %xmm0, %xmm0
    movaps .l404_3(%rip), %xmm1
    andps %xmm0, %xmm1
    movsd .l404_4(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l404_5
    movsd .l404_6(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l404_7
    mulsd .l404_8(%rip), %xmm0
.l404_7:
    movq %xmm0, %rax
    shrq $52, %rax
    andl $2047, %eax
    leal -1077(%rax), %ecx
    addl $-1023, %eax
    ucomisd %xmm1, %xmm2
    cmoval %ecx, %eax
    xorps %xmm0, %xmm0
    cvtsi2sd %eax, %xmm0
    jmp .l404_2
.l404_5:
    mulsd %xmm0, %xmm0
.l404_2:
    cvtsd2ss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 8
.l404_1:
    .quad 0xfff0000000000000
    .balign 16
.l404_3:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l404_4:
    .quad 0x7ff0000000000000
.l404_6:
    .quad 0x0010000000000000
.l404_8:
    .quad 0x4350000000000000
    .balign 4

modf:
    movapd .l405_0(%rip), %xmm2
    andpd %xmm0, %xmm2
    roundsd $11, %xmm0, %xmm3
    movapd %xmm2, %xmm1
    cmpltsd .l405_1(%rip), %xmm1
    andpd %xmm1, %xmm3
    andnpd %xmm0, %xmm1
    orpd %xmm3, %xmm1
    movlpd %xmm1, (%rdi)
    ucomisd %xmm0, %xmm0
    jp .l405_2
    ucomisd .l405_3(%rip), %xmm2
    jb .l405_4
    andpd .l405_5(%rip), %xmm0
    retq
.l405_4:
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    andpd .l405_0(%rip), %xmm2
    andpd .l405_5(%rip), %xmm0
    orpd %xmm2, %xmm0
.l405_2:
    retq
    .section .rodata
    .balign 16
.l405_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l405_1:
    .quad 0x4330000000000000
.l405_3:
    .quad 0x7ff0000000000000
.l405_5:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

modff:
    cvtss2sd %xmm0, %xmm1
    movaps .l406_0(%rip), %xmm3
    andps %xmm1, %xmm3
    roundsd $11, %xmm1, %xmm4
    movaps %xmm3, %xmm2
    cmpltsd .l406_1(%rip), %xmm2
    andpd %xmm2, %xmm4
    andnpd %xmm1, %xmm2
    orpd %xmm4, %xmm2
    ucomiss %xmm0, %xmm0
    jp .l406_2
    ucomisd .l406_3(%rip), %xmm3
    jb .l406_4
    andpd .l406_5(%rip), %xmm1
    jmp .l406_2
.l406_4:
    movapd %xmm1, %xmm0
    subsd %xmm2, %xmm0
    andpd .l406_0(%rip), %xmm0
    andpd .l406_5(%rip), %xmm1
    orpd %xmm0, %xmm1
.l406_2:
    xorps %xmm0, %xmm0
    cvtsd2ss %xmm1, %xmm0
    xorps %xmm1, %xmm1
    cvtsd2ss %xmm2, %xmm1
    movss %xmm1, (%rdi)
    retq
    .section .rodata
    .balign 16
.l406_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l406_1:
    .quad 0x4330000000000000
.l406_3:
    .quad 0x7ff0000000000000
.l406_5:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

copysign:
    andps .l407_0(%rip), %xmm1
    andps .l407_1(%rip), %xmm0
    orps %xmm1, %xmm0
    retq
    .section .rodata
    .balign 16
.l407_0:
    .quad 0x8000000000000000, 0x8000000000000000
.l407_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 4

copysignf:
    andps .l408_0(%rip), %xmm1
    andps .l408_1(%rip), %xmm0
    orps %xmm1, %xmm0
    retq
    .section .rodata
    .balign 16
.l408_0:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
.l408_1:
    .long 0x7fffffff, 0x7fffffff, 0x7fffffff, 0x7fffffff
    .balign 4

fdim:
    ucomisd %xmm1, %xmm0
    jp .l409_0
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    cmpltsd %xmm0, %xmm1
    andpd %xmm2, %xmm1
    movapd %xmm1, %xmm0
    retq
.l409_0:
    addsd %xmm1, %xmm0
    retq

fdimf:
    ucomiss %xmm1, %xmm0
    jp .l410_0
    movaps %xmm0, %xmm2
    subss %xmm1, %xmm2
    cmpltss %xmm0, %xmm1
    andps %xmm2, %xmm1
    movaps %xmm1, %xmm0
    retq
.l410_0:
    addss %xmm1, %xmm0
    retq

nextafter:
    ucomisd %xmm1, %xmm0
    jp .l411_0
    jne .l411_1
    jnp .l411_2
.l411_1:
    xorpd %xmm2, %xmm2
    ucomisd %xmm2, %xmm0
    jne .l411_3
    jp .l411_3
    andpd .l411_4(%rip), %xmm1
    orpd .l411_5(%rip), %xmm1
    jmp .l411_2
.l411_3:
    movq %xmm0, %rax
    cmpnltpd %xmm0, %xmm2
    cmpltpd %xmm1, %xmm0
    xorpd %xmm2, %xmm0
    movq %xmm0, %rcx
    notq %rcx
    orq $1, %rcx
    addq %rax, %rcx
    movq %rcx, %xmm1
.l411_2:
    movdqa %xmm1, %xmm0
    retq
.l411_0:
    addsd %xmm0, %xmm1
    jmp .l411_2
    .section .rodata
    .balign 16
.l411_4:
    .quad 0x8000000000000000, 0x8000000000000000
.l411_5:
    .quad 0x0000000000000001, 0x0000000000000001
    .balign 4

nextafterf:
    ucomiss %xmm1, %xmm0
    jp .l412_0
    jne .l412_1
    jnp .l412_2
.l412_1:
    xorps %xmm2, %xmm2
    ucomiss %xmm2, %xmm0
    jne .l412_3
    jp .l412_3
    andps .l412_4(%rip), %xmm1
    orps .l412_5(%rip), %xmm1
    jmp .l412_2
.l412_3:
    movd %xmm0, %eax
    cmpnltps %xmm0, %xmm2
    cmpltps %xmm1, %xmm0
    xorps %xmm2, %xmm0
    movd %xmm0, %ecx
    notl %ecx
    orl $1, %ecx
    addl %eax, %ecx
    movd %ecx, %xmm1
.l412_2:
    movdqa %xmm1, %xmm0
    retq
.l412_0:
    addss %xmm0, %xmm1
    jmp .l412_2
    .section .rodata
    .balign 16
.l412_4:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
.l412_5:
    .long 0x00000001, 0x00000001, 0x00000001, 0x00000001
    .balign 4

round:
    movapd .l413_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l413_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l413_2
    xorps %xmm2, %xmm2
    roundsd $11, %xmm0, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movapd .l413_0(%rip), %xmm1
    movapd .l413_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l413_4(%rip), %xmm4
    andpd %xmm1, %xmm3
    movsd .l413_5(%rip), %xmm5
    cmpnlesd %xmm3, %xmm5
    movsd .l413_6(%rip), %xmm3
    andpd %xmm5, %xmm3
    andnpd %xmm4, %xmm5
    orpd %xmm3, %xmm5
    addsd %xmm2, %xmm5
    andpd %xmm1, %xmm5
    andnpd %xmm0, %xmm1
    orpd %xmm5, %xmm1
    movapd %xmm1, %xmm0
.l413_2:
    retq
    .section .rodata
    .balign 16
.l413_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l413_1:
    .quad 0x4330000000000000
.l413_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l413_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l413_5:
    .quad 0x3fe0000000000000
.l413_6:
    .quad 0x8000000000000000
    .balign 4

roundf:
    cvtss2sd %xmm0, %xmm1
    movaps .l414_0(%rip), %xmm2
    andps %xmm1, %xmm2
    movsd .l414_1(%rip), %xmm3
    ucomisd %xmm2, %xmm3
    jbe .l414_2
    xorps %xmm2, %xmm2
    roundsd $11, %xmm1, %xmm2
    movapd %xmm1, %xmm3
    subsd %xmm2, %xmm3
    andpd .l414_0(%rip), %xmm3
    xorps %xmm0, %xmm0
    cvtsd2ss %xmm1, %xmm0
    andpd .l414_3(%rip), %xmm1
    orpd .l414_4(%rip), %xmm1
    movsd .l414_5(%rip), %xmm4
    cmpnlesd %xmm3, %xmm4
    movsd .l414_6(%rip), %xmm3
    andpd %xmm4, %xmm3
    andnpd %xmm1, %xmm4
    orpd %xmm3, %xmm4
    addsd %xmm2, %xmm4
    xorps %xmm1, %xmm1
    cvtsd2ss %xmm4, %xmm1
    andps .l414_7(%rip), %xmm1
    andps .l414_8(%rip), %xmm0
    orps %xmm1, %xmm0
.l414_2:
    retq
    .section .rodata
    .balign 16
.l414_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l414_1:
    .quad 0x4330000000000000
.l414_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l414_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l414_5:
    .quad 0x3fe0000000000000
.l414_6:
    .quad 0x8000000000000000
.l414_7:
    .long 0x7fffffff, 0x7fffffff, 0x7fffffff, 0x7fffffff
.l414_8:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
    .balign 4

roundeven:
    movapd .l415_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l415_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l415_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    andpd .l415_0(%rip), %xmm2
    ucomisd .l415_3(%rip), %xmm2
    ja .l415_4
    movsd .l415_3(%rip), %xmm3
    ucomisd %xmm3, %xmm2
    jne .l415_5
    jp .l415_5
    mulsd %xmm1, %xmm3
    xorps %xmm2, %xmm2
    roundsd $11, %xmm3, %xmm2
    ucomisd %xmm3, %xmm2
    jne .l415_4
    jnp .l415_5
.l415_4:
    movapd .l415_6(%rip), %xmm2
    andpd %xmm0, %xmm2
    orpd .l415_7(%rip), %xmm2
    addsd %xmm2, %xmm1
.l415_5:
    andpd .l415_6(%rip), %xmm0
    andpd .l415_0(%rip), %xmm1
    orpd %xmm0, %xmm1
    movapd %xmm1, %xmm0
.l415_2:
    retq
    .section .rodata
    .balign 16
.l415_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l415_1:
    .quad 0x4330000000000000
.l415_3:
    .quad 0x3fe0000000000000
.l415_6:
    .quad 0x8000000000000000, 0x8000000000000000
.l415_7:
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
    movapd .l423_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l423_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l423_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd .l423_0(%rip), %xmm3
    movapd .l423_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l423_4(%rip), %xmm4
    andpd %xmm3, %xmm2
    movsd .l423_5(%rip), %xmm5
    cmpnlesd %xmm2, %xmm5
    movsd .l423_6(%rip), %xmm2
    andpd %xmm5, %xmm2
    andnpd %xmm4, %xmm5
    orpd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    andpd %xmm3, %xmm5
    andnpd %xmm0, %xmm3
    orpd %xmm5, %xmm3
    movapd %xmm3, %xmm0
.l423_2:
    cvttsd2si %xmm0, %rax
    retq
    .section .rodata
    .balign 16
.l423_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l423_1:
    .quad 0x4330000000000000
.l423_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l423_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l423_5:
    .quad 0x3fe0000000000000
.l423_6:
    .quad 0x8000000000000000
    .balign 4

lroundf:
    cvtss2sd %xmm0, %xmm0
    movaps .l424_0(%rip), %xmm1
    andps %xmm0, %xmm1
    movsd .l424_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l424_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd .l424_0(%rip), %xmm3
    movapd .l424_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l424_4(%rip), %xmm4
    andpd %xmm3, %xmm2
    movsd .l424_5(%rip), %xmm5
    cmpnlesd %xmm2, %xmm5
    movsd .l424_6(%rip), %xmm2
    andpd %xmm5, %xmm2
    andnpd %xmm4, %xmm5
    orpd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    andpd %xmm3, %xmm5
    andnpd %xmm0, %xmm3
    orpd %xmm5, %xmm3
    movapd %xmm3, %xmm0
.l424_2:
    cvttsd2si %xmm0, %rax
    retq
    .section .rodata
    .balign 16
.l424_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l424_1:
    .quad 0x4330000000000000
.l424_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l424_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l424_5:
    .quad 0x3fe0000000000000
.l424_6:
    .quad 0x8000000000000000
    .balign 4

llround:
    movapd .l425_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l425_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l425_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd .l425_0(%rip), %xmm3
    movapd .l425_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l425_4(%rip), %xmm4
    andpd %xmm3, %xmm2
    movsd .l425_5(%rip), %xmm5
    cmpnlesd %xmm2, %xmm5
    movsd .l425_6(%rip), %xmm2
    andpd %xmm5, %xmm2
    andnpd %xmm4, %xmm5
    orpd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    andpd %xmm3, %xmm5
    andnpd %xmm0, %xmm3
    orpd %xmm5, %xmm3
    movapd %xmm3, %xmm0
.l425_2:
    cvttsd2si %xmm0, %rax
    retq
    .section .rodata
    .balign 16
.l425_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l425_1:
    .quad 0x4330000000000000
.l425_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l425_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l425_5:
    .quad 0x3fe0000000000000
.l425_6:
    .quad 0x8000000000000000
    .balign 4

llroundf:
    cvtss2sd %xmm0, %xmm0
    movaps .l426_0(%rip), %xmm1
    andps %xmm0, %xmm1
    movsd .l426_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l426_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd .l426_0(%rip), %xmm3
    movapd .l426_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l426_4(%rip), %xmm4
    andpd %xmm3, %xmm2
    movsd .l426_5(%rip), %xmm5
    cmpnlesd %xmm2, %xmm5
    movsd .l426_6(%rip), %xmm2
    andpd %xmm5, %xmm2
    andnpd %xmm4, %xmm5
    orpd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    andpd %xmm3, %xmm5
    andnpd %xmm0, %xmm3
    orpd %xmm5, %xmm3
    movapd %xmm3, %xmm0
.l426_2:
    cvttsd2si %xmm0, %rax
    retq
    .section .rodata
    .balign 16
.l426_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l426_1:
    .quad 0x4330000000000000
.l426_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l426_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l426_5:
    .quad 0x3fe0000000000000
.l426_6:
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
    je .l431_0
    movapd %xmm1, %xmm0
    jmp .l431_1
.l431_0:
    movsd .l431_2(%rip), %xmm0
.l431_1:
    cmpl $2, %eax
    jb .l431_3
    movsd .l431_2(%rip), %xmm2
.l431_4:
    mulsd %xmm1, %xmm1
    movapd %xmm2, %xmm3
    testb $2, %al
    je .l431_5
    movapd %xmm1, %xmm3
.l431_5:
    mulsd %xmm3, %xmm0
    movl %eax, %ecx
    shrl %ecx
    cmpl $3, %eax
    movl %ecx, %eax
    ja .l431_4
.l431_3:
    testl %edi, %edi
    jns .l431_6
    movsd .l431_2(%rip), %xmm1
    divsd %xmm0, %xmm1
    movapd %xmm1, %xmm0
.l431_6:
    retq
    .section .rodata
    .balign 8
.l431_2:
    .quad 0x3ff0000000000000
    .balign 4

__powisf2:
    movaps %xmm0, %xmm1
    movl %edi, %eax
    negl %eax
    cmovsl %edi, %eax
    testb $1, %al
    je .l432_0
    movaps %xmm1, %xmm0
    jmp .l432_1
.l432_0:
    movss .l432_2(%rip), %xmm0
.l432_1:
    cmpl $2, %eax
    jb .l432_3
    movss .l432_2(%rip), %xmm2
.l432_4:
    mulss %xmm1, %xmm1
    movaps %xmm2, %xmm3
    testb $2, %al
    je .l432_5
    movaps %xmm1, %xmm3
.l432_5:
    mulss %xmm3, %xmm0
    movl %eax, %ecx
    shrl %ecx
    cmpl $3, %eax
    movl %ecx, %eax
    ja .l432_4
.l432_3:
    testl %edi, %edi
    jns .l432_6
    movss .l432_2(%rip), %xmm1
    divss %xmm0, %xmm1
    movaps %xmm1, %xmm0
.l432_6:
    retq
    .section .rodata
    .balign 4
.l432_2:
    .long 0x3f800000
    .balign 4

__lasm_erfc:
    subq $24, %rsp
    movapd %xmm0, %xmm3
    mulsd %xmm0, %xmm3
    movsd .l433_0(%rip), %xmm1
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
    movsd .l433_1(%rip), %xmm6
.l433_2:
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
    jne .l433_2
    addsd %xmm5, %xmm1
    addsd %xmm1, %xmm2
    movsd .l433_3(%rip), %xmm5
    movapd %xmm5, %xmm6
    divsd %xmm3, %xmm6
    movapd %xmm3, %xmm7
    mulsd %xmm6, %xmm7
    movsd .l433_0(%rip), %xmm1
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
    movsd .l433_4(%rip), %xmm6
    movapd %xmm0, %xmm9
    mulsd %xmm6, %xmm9
    movsd .l433_5(%rip), %xmm4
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
    movsd .l433_6(%rip), %xmm13
    movapd %xmm11, %xmm14
    mulsd %xmm13, %xmm14
    subsd %xmm10, %xmm14
    movsd .l433_7(%rip), %xmm15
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
    movsd .l433_8(%rip), %xmm11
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
    movsd .l433_9(%rip), %xmm7
    mulsd %xmm3, %xmm7
    addsd %xmm6, %xmm7
    roundsd $9, %xmm7, %xmm7
    cvttsd2si %xmm7, %edi
    movsd .l433_10(%rip), %xmm8
    mulsd %xmm7, %xmm8
    subsd %xmm3, %xmm8
    movsd .l433_11(%rip), %xmm9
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
    mulsd .l433_12(%rip), %xmm7
    subsd %xmm2, %xmm7
    addsd %xmm9, %xmm7
    movapd %xmm3, %xmm2
    addsd %xmm7, %xmm2
    subsd %xmm2, %xmm3
    addsd %xmm7, %xmm3
    movsd .l433_13(%rip), %xmm8
    mulsd %xmm2, %xmm8
    addsd .l433_14(%rip), %xmm8
    movapd %xmm2, %xmm7
    mulsd %xmm2, %xmm8
    addsd .l433_15(%rip), %xmm8
    mulsd %xmm2, %xmm7
    mulsd %xmm2, %xmm8
    addsd .l433_16(%rip), %xmm8
    mulsd %xmm2, %xmm8
    addsd .l433_17(%rip), %xmm8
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
    ucomisd .l433_18(%rip), %xmm0
    jbe .l433_19
    movapd %xmm1, %xmm0
    addq $24, %rsp
    jmp scalbn
.l433_19:
    subsd %xmm1, %xmm5
    addsd %xmm5, %xmm13
    movsd %xmm13, 16(%rsp)
    addl $1023, %edi
    shlq $52, %rdi
    movq %rdi, 8(%rsp)
    mulsd .l433_20(%rip), %xmm0
    movsd %xmm1, (%rsp)
    xorpd %xmm1, %xmm1
    callq __lasm_exp
    movsd 8(%rsp), %xmm2
    movsd (%rsp), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l433_21(%rip), %xmm0
    movsd .l433_22(%rip), %xmm1
    divsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    movsd 16(%rsp), %xmm0
    mulsd %xmm2, %xmm0
    addsd %xmm1, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 8
.l433_0:
    .quad 0x41a0000002000000
.l433_1:
    .quad 0x3fd0000000000000
.l433_3:
    .quad 0x3ff0000000000000
.l433_4:
    .quad 0x3fe0000000000000
.l433_5:
    .quad 0x400921fb54442d18
.l433_6:
    .quad 0x400921fb58000000
.l433_7:
    .quad 0x3e5dde9740000000
.l433_8:
    .quad 0xbca1a62633145c07
.l433_9:
    .quad 0xc0471547652b82fe
.l433_10:
    .quad 0xbf962e42fee00000
.l433_11:
    .quad 0xbd9a39ef35600000
.l433_12:
    .quad 0xbb993c7673007e5f
.l433_13:
    .quad 0x3f2a01a01a01a01a
.l433_14:
    .quad 0x3f56c16c16c16c17
.l433_15:
    .quad 0x3f81111111111111
.l433_16:
    .quad 0x3fa5555555555555
.l433_17:
    .quad 0x3fc5555555555555
.l433_18:
    .quad 0x4018000000000000
.l433_20:
    .quad 0x402921fb54442d18
.l433_21:
    .quad 0xbff0000000000000
.l433_22:
    .quad 0xc000000000000000
    .balign 4

__lasm_erf:
    subq $24, %rsp
    movapd .l434_0(%rip), %xmm1
    xorpd %xmm0, %xmm1
    mulsd %xmm0, %xmm1
    movsd .l434_1(%rip), %xmm2
    movl $1, %eax
    movl $3, %ecx
.l434_2:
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
    jne .l434_2
    xorpd %xmm2, %xmm2
    movl $144, %eax
.l434_3:
    addsd -128(%rsp,%rax), %xmm2
    addq $-8, %rax
    jne .l434_3
    addsd %xmm0, %xmm0
    movsd .l434_4(%rip), %xmm4
    movapd %xmm0, %xmm1
    divsd %xmm4, %xmm1
    movapd %xmm1, %xmm5
    mulsd %xmm4, %xmm5
    movsd .l434_5(%rip), %xmm3
    movapd %xmm1, %xmm6
    mulsd %xmm3, %xmm6
    movapd %xmm6, %xmm7
    subsd %xmm1, %xmm7
    subsd %xmm7, %xmm6
    movapd %xmm1, %xmm7
    subsd %xmm6, %xmm7
    movsd .l434_6(%rip), %xmm8
    movapd %xmm6, %xmm9
    mulsd %xmm8, %xmm9
    subsd %xmm5, %xmm9
    movsd .l434_7(%rip), %xmm10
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
    movsd .l434_8(%rip), %xmm6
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
.l434_0:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 8
.l434_1:
    .quad 0x3ff0000000000000
.l434_4:
    .quad 0x3ffc5bf891b4ef6b
.l434_5:
    .quad 0x41a0000002000000
.l434_6:
    .quad 0x3ffc5bf890000000
.l434_7:
    .quad 0x3e3b4ef6b0000000
.l434_8:
    .quad 0x3c9618f13eb7ca89
    .balign 4

erf:
    subq $24, %rsp
    movapd %xmm0, %xmm2
    ucomisd %xmm0, %xmm0
    jp .l435_0
    movapd .l435_1(%rip), %xmm0
    andpd %xmm2, %xmm0
    movsd .l435_2(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l435_3
    movsd .l435_4(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l435_5
    mulsd .l435_6(%rip), %xmm2
    jmp .l435_0
.l435_3:
    ucomisd .l435_7(%rip), %xmm0
    jbe .l435_8
    movsd .l435_9(%rip), %xmm0
    jmp .l435_10
.l435_5:
    movapd %xmm2, %xmm0
    callq __lasm_erf
    movapd %xmm0, %xmm2
.l435_0:
    movapd %xmm2, %xmm0
    jmp .l435_11
.l435_8:
    movapd %xmm2, (%rsp)
    callq __lasm_erfc
    movapd (%rsp), %xmm2
    movapd %xmm0, %xmm1
    movsd .l435_9(%rip), %xmm0
    subsd %xmm1, %xmm0
.l435_10:
    andpd .l435_12(%rip), %xmm2
    andpd .l435_1(%rip), %xmm0
    orpd %xmm2, %xmm0
.l435_11:
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l435_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l435_2:
    .quad 0x3fe0000000000000
.l435_4:
    .quad 0x0170000000000000
.l435_6:
    .quad 0x3ff20dd750429b6d
.l435_7:
    .quad 0x4018000000000000
.l435_9:
    .quad 0x3ff0000000000000
.l435_12:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

erfc:
    pushq %rax
    ucomisd %xmm0, %xmm0
    jp .l436_0
    movapd .l436_1(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l436_2(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l436_3
    xorpd .l436_4(%rip), %xmm0
    callq __lasm_erf
    movsd .l436_5(%rip), %xmm2
    movapd %xmm0, %xmm3
    addsd %xmm2, %xmm3
    movsd .l436_6(%rip), %xmm4
    addsd %xmm3, %xmm4
    subsd %xmm4, %xmm0
    subsd %xmm3, %xmm4
    addsd %xmm2, %xmm4
    addsd %xmm0, %xmm4
    xorpd %xmm2, %xmm2
    addsd %xmm1, %xmm2
    addsd %xmm4, %xmm2
    addsd %xmm3, %xmm2
    jmp .l436_7
.l436_3:
    xorpd %xmm2, %xmm2
    ucomisd .l436_8(%rip), %xmm0
    jbe .l436_9
.l436_7:
    movapd %xmm2, %xmm0
    popq %rax
    retq
.l436_9:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jbe .l436_10
    popq %rax
    jmp __lasm_erfc
.l436_10:
    movsd .l436_11(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l436_12
    movsd .l436_13(%rip), %xmm2
    jmp .l436_7
.l436_12:
    xorpd .l436_4(%rip), %xmm0
    callq __lasm_erfc
    movsd .l436_13(%rip), %xmm2
    subsd %xmm0, %xmm2
    jmp .l436_7
.l436_0:
    movapd %xmm0, %xmm2
    jmp .l436_7
    .section .rodata
    .balign 16
.l436_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l436_2:
    .quad 0x3fe0000000000000
.l436_4:
    .quad 0x8000000000000000, 0x8000000000000000
.l436_5:
    .quad 0x3ff0000000000000
.l436_6:
    .quad 0xbff0000000000000
.l436_8:
    .quad 0x403b4ccccccccccd
.l436_11:
    .quad 0xc018000000000000
.l436_13:
    .quad 0x4000000000000000
    .balign 4

__lasm_stirling:
    subq $40, %rsp
    movsd .l437_0(%rip), %xmm4
    divsd %xmm0, %xmm4
    movapd %xmm0, 16(%rsp)
    movapd %xmm4, %xmm2
    mulsd %xmm4, %xmm2
    movsd .l437_1(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l437_2(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l437_3(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l437_4(%rip), %xmm3
    movsd %xmm1, (%rsp)
    mulsd %xmm2, %xmm3
    addsd .l437_5(%rip), %xmm3
    mulsd %xmm2, %xmm4
    mulsd %xmm2, %xmm3
    addsd .l437_6(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l437_7(%rip), %xmm3
    mulsd %xmm4, %xmm3
    movsd %xmm3, 8(%rsp)
    callq __lasm_log
    movsd .l437_8(%rip), %xmm3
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
    movsd .l437_9(%rip), %xmm3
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
    movapd .l437_10(%rip), %xmm4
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
    movsd .l437_11(%rip), %xmm4
    movapd %xmm0, %xmm5
    addsd %xmm4, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm0, %xmm6
    movapd %xmm5, %xmm7
    subsd %xmm6, %xmm7
    subsd %xmm7, %xmm0
    subsd %xmm6, %xmm4
    addsd .l437_12(%rip), %xmm1
    addsd %xmm0, %xmm4
    addsd %xmm4, %xmm1
    movapd %xmm5, %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm5
    addsd %xmm5, %xmm1
    movsd .l437_13(%rip), %xmm5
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
    movsd .l437_0(%rip), %xmm12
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
.l437_0:
    .quad 0x3ff0000000000000
.l437_1:
    .quad 0xbf9e4286cb0f5398
.l437_2:
    .quad 0x3f7a41a41a41a41a
.l437_3:
    .quad 0xbf5f6ab0d9993c7d
.l437_4:
    .quad 0x3f4b951e2b18ff23
.l437_5:
    .quad 0xbf43813813813814
.l437_6:
    .quad 0x3f4a01a01a01a01a
.l437_7:
    .quad 0xbf66c16c16c16c17
.l437_8:
    .quad 0xbfe0000000000000
.l437_9:
    .quad 0x41a0000002000000
    .balign 16
.l437_10:
    .quad 0x8000000000000000, 0x8000000000000000
.l437_11:
    .quad 0x3fed67f1c864beb5
.l437_12:
    .quad 0xbc865b5a1b7ff5df
.l437_13:
    .quad 0x4028000000000000
    .balign 4

tgamma:
    pushq %rbx
    subq $80, %rsp
    movapd %xmm0, %xmm10
    ucomisd .l438_0(%rip), %xmm0
    je .l438_1
    movapd .l438_2(%rip), %xmm0
    andpd %xmm10, %xmm0
    movsd .l438_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l438_4
    movsd .l438_5(%rip), %xmm0
    divsd %xmm10, %xmm0
    jmp .l438_6
.l438_1:
    movapd %xmm10, %xmm0
.l438_6:
    addq $80, %rsp
    popq %rbx
    retq
.l438_4:
    movsd .l438_7(%rip), %xmm0
    ucomisd %xmm10, %xmm0
    jbe .l438_8
    xorps %xmm0, %xmm0
    roundsd $9, %xmm10, %xmm0
    ucomisd %xmm10, %xmm0
    jne .l438_8
    jp .l438_8
    xorpd %xmm0, %xmm0
    ucomisd %xmm10, %xmm0
    jbe .l438_9
    movsd .l438_10(%rip), %xmm0
    jmp .l438_6
.l438_8:
    ucomisd .l438_11(%rip), %xmm10
    jbe .l438_12
    movsd .l438_0(%rip), %xmm0
    jmp .l438_6
.l438_12:
    movsd .l438_13(%rip), %xmm0
    ucomisd %xmm10, %xmm0
    movapd %xmm10, (%rsp)
    jbe .l438_14
    movapd %xmm10, %xmm0
    callq rint
    movapd %xmm0, 32(%rsp)
    movapd (%rsp), %xmm1
    subsd %xmm0, %xmm1
    movapd .l438_2(%rip), %xmm0
    movapd %xmm1, (%rsp)
    andpd %xmm1, %xmm0
    ucomisd .l438_15(%rip), %xmm0
    jbe .l438_16
    movsd .l438_17(%rip), %xmm2
    subsd %xmm0, %xmm2
    movsd .l438_18(%rip), %xmm1
    mulsd %xmm2, %xmm1
    movsd .l438_19(%rip), %xmm0
    mulsd %xmm2, %xmm0
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    subsd %xmm3, %xmm0
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    movsd .l438_20(%rip), %xmm4
    movapd %xmm0, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    movsd .l438_21(%rip), %xmm5
    mulsd %xmm5, %xmm0
    subsd %xmm0, %xmm4
    mulsd %xmm5, %xmm3
    mulsd .l438_22(%rip), %xmm2
    subsd %xmm3, %xmm4
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_cos
    jmp .l438_23
.l438_9:
    movsd .l438_5(%rip), %xmm0
    ucomisd .l438_24(%rip), %xmm10
    jbe .l438_6
    xorpd %xmm1, %xmm1
    movsd .l438_24(%rip), %xmm4
    movl $3, %eax
    movsd .l438_19(%rip), %xmm2
    xorpd %xmm3, %xmm3
.l438_25:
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
    ja .l438_25
    jmp .l438_6
.l438_14:
    xorpd %xmm12, %xmm12
    ucomisd %xmm10, %xmm12
    movapd %xmm10, %xmm0
    xorpd %xmm1, %xmm1
    jbe .l438_26
    movapd .l438_27(%rip), %xmm2
    xorpd %xmm10, %xmm2
    movsd .l438_5(%rip), %xmm3
    movapd %xmm3, %xmm0
    subsd %xmm10, %xmm0
    movsd .l438_28(%rip), %xmm1
    addsd %xmm0, %xmm1
    subsd %xmm1, %xmm2
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    addsd %xmm2, %xmm1
.l438_26:
    movsd .l438_29(%rip), %xmm2
    ucomisd %xmm0, %xmm2
    jbe .l438_30
    movsd .l438_5(%rip), %xmm3
    xorpd %xmm4, %xmm4
    movsd .l438_19(%rip), %xmm5
    movapd %xmm3, %xmm13
.l438_31:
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
    ja .l438_31
    jmp .l438_32
.l438_16:
    movsd .l438_18(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l438_19(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l438_20(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    movsd .l438_21(%rip), %xmm5
    mulsd %xmm5, %xmm2
    subsd %xmm2, %xmm4
    mulsd %xmm5, %xmm3
    subsd %xmm3, %xmm4
    movsd .l438_22(%rip), %xmm2
    mulsd %xmm0, %xmm2
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_sin
.l438_23:
    movapd %xmm0, %xmm1
    movapd 32(%rsp), %xmm4
    mulsd .l438_17(%rip), %xmm4
    xorps %xmm2, %xmm2
    roundsd $9, %xmm4, %xmm2
    xorpd %xmm0, %xmm0
    movapd (%rsp), %xmm3
    cmpltpd %xmm0, %xmm3
    cmpeqpd %xmm4, %xmm2
    xorpd %xmm3, %xmm2
    movd %xmm2, %eax
    testb $1, %al
    jne .l438_33
    xorpd .l438_27(%rip), %xmm1
.l438_33:
    cmpltsd %xmm0, %xmm1
    movsd .l438_34(%rip), %xmm0
    andpd %xmm1, %xmm0
    jmp .l438_6
.l438_30:
    movsd .l438_5(%rip), %xmm13
.l438_32:
    movsd %xmm13, 24(%rsp)
    movsd %xmm12, 32(%rsp)
    callq __lasm_stirling
    movsd .l438_35(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movsd .l438_17(%rip), %xmm7
    addsd %xmm7, %xmm2
    roundsd $9, %xmm2, %xmm2
    cvttsd2si %xmm2, %ebx
    movsd .l438_36(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd %xmm0, %xmm3
    movsd .l438_37(%rip), %xmm4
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
    mulsd .l438_38(%rip), %xmm2
    addsd %xmm1, %xmm2
    addsd %xmm4, %xmm2
    movapd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    subsd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    movsd .l438_39(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd .l438_40(%rip), %xmm2
    movapd %xmm1, %xmm3
    mulsd %xmm1, %xmm2
    addsd .l438_41(%rip), %xmm2
    mulsd %xmm1, %xmm3
    mulsd %xmm1, %xmm2
    addsd .l438_42(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd .l438_43(%rip), %xmm2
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
    movsd .l438_19(%rip), %xmm9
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
    jbe .l438_44
    movapd %xmm2, %xmm0
    jmp .l438_45
.l438_44:
    movsd %xmm10, 32(%rsp)
    movsd %xmm2, 24(%rsp)
    subsd %xmm2, %xmm8
    movsd %xmm8, 56(%rsp)
    callq rint
    movapd %xmm0, 64(%rsp)
    movapd (%rsp), %xmm1
    subsd %xmm0, %xmm1
    movapd .l438_2(%rip), %xmm0
    movapd %xmm1, (%rsp)
    andpd %xmm1, %xmm0
    ucomisd .l438_15(%rip), %xmm0
    jbe .l438_46
    movsd .l438_17(%rip), %xmm5
    subsd %xmm0, %xmm5
    movsd .l438_18(%rip), %xmm1
    mulsd %xmm5, %xmm1
    movsd .l438_19(%rip), %xmm0
    mulsd %xmm5, %xmm0
    movapd %xmm0, %xmm2
    subsd %xmm5, %xmm2
    subsd %xmm2, %xmm0
    movapd %xmm5, %xmm2
    subsd %xmm0, %xmm2
    movsd .l438_20(%rip), %xmm3
    movapd %xmm0, %xmm4
    mulsd %xmm3, %xmm4
    subsd %xmm1, %xmm4
    mulsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movsd .l438_21(%rip), %xmm4
    mulsd %xmm4, %xmm0
    subsd %xmm0, %xmm3
    mulsd %xmm4, %xmm2
    mulsd .l438_22(%rip), %xmm5
    subsd %xmm2, %xmm3
    xorpd %xmm2, %xmm2
    addsd %xmm5, %xmm2
    addsd %xmm3, %xmm2
    movapd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    callq __lasm_cos
    jmp .l438_47
.l438_46:
    movsd .l438_18(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l438_19(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l438_20(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    movsd .l438_21(%rip), %xmm5
    mulsd %xmm5, %xmm2
    subsd %xmm2, %xmm4
    mulsd %xmm5, %xmm3
    subsd %xmm3, %xmm4
    movsd .l438_22(%rip), %xmm2
    mulsd %xmm0, %xmm2
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_sin
.l438_47:
    movapd 64(%rsp), %xmm4
    mulsd .l438_17(%rip), %xmm4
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
    movsd .l438_19(%rip), %xmm10
    jne .l438_48
    xorpd .l438_27(%rip), %xmm0
.l438_48:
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
    movsd .l438_18(%rip), %xmm0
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
    addsd .l438_22(%rip), %xmm0
    addsd %xmm1, %xmm2
    mulsd %xmm4, %xmm2
    subsd %xmm2, %xmm0
    divsd %xmm3, %xmm0
    addsd %xmm4, %xmm0
    negl %ebx
.l438_45:
    movl %ebx, %edi
    addq $80, %rsp
    popq %rbx
    jmp scalbn
    .section .rodata
    .balign 8
.l438_0:
    .quad 0x7ff0000000000000
    .balign 16
.l438_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l438_3:
    .quad 0x3c90000000000000
.l438_5:
    .quad 0x3ff0000000000000
.l438_7:
    .quad 0x4039000000000000
.l438_10:
    .quad 0x7ff8000000000000
.l438_11:
    .quad 0x4065800000000000
.l438_13:
    .quad 0xc067000000000000
.l438_15:
    .quad 0x3fd0000000000000
.l438_17:
    .quad 0x3fe0000000000000
.l438_18:
    .quad 0x400921fb54442d18
.l438_19:
    .quad 0x41a0000002000000
.l438_20:
    .quad 0x400921fb58000000
.l438_21:
    .quad 0x3e5dde9740000000
.l438_22:
    .quad 0x3ca1a62633145c07
.l438_24:
    .quad 0x4000000000000000
.l438_27:
    .quad 0x8000000000000000, 0x8000000000000000
.l438_28:
    .quad 0xbff0000000000000
.l438_29:
    .quad 0x402e000000000000
.l438_34:
    .quad 0x8000000000000000
.l438_35:
    .quad 0x40471547652b82fe
.l438_36:
    .quad 0xbf962e42fee00000
.l438_37:
    .quad 0xbd9a39ef35600000
.l438_38:
    .quad 0xbb993c7673007e5f
.l438_39:
    .quad 0x3f2a01a01a01a01a
.l438_40:
    .quad 0x3f56c16c16c16c17
.l438_41:
    .quad 0x3f81111111111111
.l438_42:
    .quad 0x3fa5555555555555
.l438_43:
    .quad 0x3fc5555555555555
    .balign 4

lgamma_r:
    pushq %rbx
    subq $64, %rsp
    movq %rdi, %rbx
    movapd %xmm0, %xmm6
    movapd .l439_0(%rip), %xmm4
    andpd %xmm0, %xmm4
    movl $-1, %eax
    xorpd %xmm0, %xmm0
    ucomisd %xmm6, %xmm0
    ja .l439_1
    ucomisd %xmm0, %xmm6
    jne .l439_2
    jp .l439_2
    movmskpd %xmm6, %eax
    andl $1, %eax
    negl %eax
    orl $1, %eax
    jmp .l439_1
.l439_2:
    movl $1, %eax
.l439_1:
    movl %eax, (%rbx)
    ucomisd .l439_3(%rip), %xmm4
    je .l439_4
    movsd .l439_5(%rip), %xmm0
    ucomisd %xmm4, %xmm0
    jbe .l439_6
    xorpd %xmm0, %xmm0
    ucomisd %xmm0, %xmm6
    jne .l439_7
    jp .l439_7
.l439_8:
    movsd .l439_3(%rip), %xmm4
    jmp .l439_9
.l439_4:
    mulsd %xmm6, %xmm6
    movapd %xmm6, %xmm4
    jmp .l439_9
.l439_6:
    ucomisd .l439_10(%rip), %xmm6
    jbe .l439_11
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
    je .l439_12
    xorpd %xmm1, %xmm1
    movapd %xmm6, %xmm0
    movaps %xmm6, (%rsp)
    callq __lasm_log
    movapd (%rsp), %xmm6
    movapd %xmm0, %xmm4
    jmp .l439_13
.l439_11:
    xorpd %xmm0, %xmm0
    ucomisd %xmm6, %xmm0
    jbe .l439_14
    xorps %xmm0, %xmm0
    roundsd $9, %xmm6, %xmm0
    ucomisd %xmm6, %xmm0
    jne .l439_15
    jp .l439_15
    movl $1, (%rbx)
    jmp .l439_8
.l439_7:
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
    jne .l439_16
    xorpd %xmm1, %xmm1
    movapd %xmm4, %xmm0
    callq __lasm_log
    movapd %xmm0, %xmm4
.l439_16:
    xorpd .l439_17(%rip), %xmm4
    jmp .l439_9
.l439_12:
    xorpd %xmm0, %xmm0
    movapd %xmm6, %xmm1
    cmpltsd %xmm0, %xmm1
    movsd .l439_18(%rip), %xmm2
    andpd %xmm1, %xmm2
    andnpd %xmm6, %xmm1
    orpd %xmm2, %xmm1
    cmpeqsd %xmm6, %xmm0
    movsd .l439_19(%rip), %xmm4
    andpd %xmm0, %xmm4
    andnpd %xmm1, %xmm0
    orpd %xmm0, %xmm4
.l439_13:
    addsd .l439_20(%rip), %xmm4
    mulsd %xmm6, %xmm4
.l439_9:
    movapd %xmm4, %xmm0
    addq $64, %rsp
    popq %rbx
    retq
.l439_14:
    movsd .l439_21(%rip), %xmm0
    xorl %eax, %eax
    ucomisd %xmm6, %xmm0
    seta %al
    movsd .l439_22(,%rax,8), %xmm2
    addsd %xmm6, %xmm2
    movapd .l439_0(%rip), %xmm1
    andpd %xmm2, %xmm1
    movsd .l439_23(%rip), %xmm3
    ucomisd %xmm1, %xmm3
    jbe .l439_24
    ucomisd %xmm6, %xmm0
    movsd .l439_25(%rip), %xmm0
    mulsd %xmm2, %xmm0
    movsd .l439_26(%rip), %xmm1
    mulsd %xmm2, %xmm1
    movapd %xmm1, %xmm3
    subsd %xmm2, %xmm3
    subsd %xmm3, %xmm1
    movapd %xmm2, %xmm3
    subsd %xmm1, %xmm3
    movsd .l439_27(%rip), %xmm4
    movapd %xmm1, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm0, %xmm5
    movsd .l439_28(%rip), %xmm6
    mulsd %xmm6, %xmm1
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    mulsd %xmm6, %xmm3
    subsd %xmm3, %xmm4
    movsd .l439_29(%rip), %xmm1
    mulsd %xmm2, %xmm1
    movsd .l439_30(%rip), %xmm5
    mulsd %xmm2, %xmm5
    addsd .l439_31(%rip), %xmm5
    addsd %xmm4, %xmm1
    mulsd %xmm2, %xmm5
    addsd .l439_32(%rip), %xmm5
    movapd %xmm2, %xmm3
    mulsd %xmm2, %xmm5
    addsd .l439_33(%rip), %xmm5
    mulsd %xmm2, %xmm3
    mulsd %xmm2, %xmm5
    addsd .l439_34(%rip), %xmm5
    mulsd %xmm3, %xmm5
    subsd %xmm1, %xmm5
    movapd %xmm5, %xmm1
    subsd %xmm0, %xmm1
    jbe .l439_35
    movapd %xmm1, %xmm4
    jmp .l439_9
.l439_24:
    movsd .l439_36(%rip), %xmm2
    ucomisd %xmm6, %xmm2
    movapd %xmm6, (%rsp)
    jbe .l439_37
    movsd .l439_38(%rip), %xmm3
    xorpd %xmm4, %xmm4
    movsd .l439_26(%rip), %xmm5
    xorpd %xmm12, %xmm12
    movapd %xmm3, %xmm13
    movapd %xmm6, %xmm0
    xorpd %xmm1, %xmm1
.l439_39:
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
    ja .l439_39
    jmp .l439_40
.l439_15:
    movapd %xmm6, %xmm0
    movapd %xmm6, (%rsp)
    callq rint
    movapd (%rsp), %xmm1
    movapd %xmm0, 32(%rsp)
    subsd %xmm0, %xmm1
    movapd .l439_0(%rip), %xmm0
    movapd %xmm1, 16(%rsp)
    andpd %xmm1, %xmm0
    ucomisd .l439_41(%rip), %xmm0
    jbe .l439_42
    movsd .l439_43(%rip), %xmm2
    subsd %xmm0, %xmm2
    movsd .l439_44(%rip), %xmm1
    mulsd %xmm2, %xmm1
    movsd .l439_26(%rip), %xmm0
    mulsd %xmm2, %xmm0
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    subsd %xmm3, %xmm0
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    movsd .l439_45(%rip), %xmm4
    movapd %xmm0, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    movsd .l439_46(%rip), %xmm5
    mulsd %xmm5, %xmm0
    subsd %xmm0, %xmm4
    mulsd %xmm5, %xmm3
    mulsd .l439_47(%rip), %xmm2
    subsd %xmm3, %xmm4
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_cos
    jmp .l439_48
.l439_35:
    xorpd %xmm4, %xmm4
    ucomisd %xmm4, %xmm2
    jne .l439_49
    jnp .l439_9
.l439_49:
    xorpd .l439_17(%rip), %xmm0
    subsd %xmm1, %xmm0
    addsd %xmm0, %xmm5
    movsd %xmm5, 16(%rsp)
    movsd .l439_38(%rip), %xmm3
    movapd %xmm2, %xmm0
    addsd %xmm3, %xmm0
    movsd %xmm1, (%rsp)
    movsd .l439_20(%rip), %xmm1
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
    jmp .l439_50
.l439_37:
    movsd .l439_38(%rip), %xmm13
    xorpd %xmm1, %xmm1
    movapd %xmm6, %xmm0
    xorpd %xmm12, %xmm12
.l439_40:
    movsd %xmm13, 32(%rsp)
    movsd %xmm12, 16(%rsp)
    callq __lasm_stirling
    movapd %xmm0, %xmm4
    movapd (%rsp), %xmm0
    ucomisd .l439_36(%rip), %xmm0
    jae .l439_9
    movsd 32(%rsp), %xmm0
    movsd %xmm1, (%rsp)
    movsd 16(%rsp), %xmm1
    movapd %xmm4, 16(%rsp)
    callq __lasm_log
    movapd 16(%rsp), %xmm5
    movapd %xmm5, %xmm2
    subsd %xmm0, %xmm2
    xorpd .l439_17(%rip), %xmm0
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
    jmp .l439_9
.l439_42:
    movsd .l439_44(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l439_26(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l439_45(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    movsd .l439_46(%rip), %xmm5
    mulsd %xmm5, %xmm2
    subsd %xmm2, %xmm4
    mulsd %xmm5, %xmm3
    subsd %xmm3, %xmm4
    movsd .l439_47(%rip), %xmm2
    mulsd %xmm0, %xmm2
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm4, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_sin
.l439_48:
    movapd 32(%rsp), %xmm4
    mulsd .l439_43(%rip), %xmm4
    xorps %xmm1, %xmm1
    roundsd $9, %xmm4, %xmm1
    xorpd %xmm3, %xmm3
    movapd 16(%rsp), %xmm2
    cmpltpd %xmm3, %xmm2
    cmpeqpd %xmm4, %xmm1
    xorpd %xmm2, %xmm1
    movd %xmm1, %eax
    movapd .l439_17(%rip), %xmm5
    movapd %xmm0, %xmm1
    testb $1, %al
    movapd (%rsp), %xmm4
    jne .l439_51
    movapd %xmm0, %xmm1
    xorpd %xmm5, %xmm1
.l439_51:
    xorl %eax, %eax
    ucomisd %xmm1, %xmm3
    setbe %al
    leal -1(%rax,%rax), %eax
    movl %eax, (%rbx)
    xorpd %xmm4, %xmm5
    movsd .l439_38(%rip), %xmm6
    movapd %xmm6, %xmm2
    subsd %xmm4, %xmm2
    movsd .l439_20(%rip), %xmm1
    addsd %xmm2, %xmm1
    subsd %xmm1, %xmm5
    subsd %xmm2, %xmm1
    addsd %xmm6, %xmm1
    addsd %xmm5, %xmm1
    movsd .l439_36(%rip), %xmm5
    ucomisd %xmm2, %xmm5
    jbe .l439_52
    movapd %xmm0, (%rsp)
    movsd .l439_38(%rip), %xmm7
    xorpd %xmm0, %xmm0
    movsd .l439_26(%rip), %xmm8
    movapd %xmm7, %xmm6
.l439_53:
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
    ja .l439_53
    mulsd .l439_44(%rip), %xmm3
    movapd (%rsp), %xmm0
.l439_52:
    movsd .l439_44(%rip), %xmm5
    mulsd %xmm6, %xmm5
    movsd .l439_26(%rip), %xmm10
    movapd %xmm6, %xmm4
    mulsd %xmm10, %xmm4
    movapd %xmm4, %xmm7
    subsd %xmm6, %xmm7
    subsd %xmm7, %xmm4
    movapd %xmm6, %xmm7
    subsd %xmm4, %xmm7
    movsd .l439_45(%rip), %xmm8
    movapd %xmm4, %xmm9
    mulsd %xmm8, %xmm9
    subsd %xmm5, %xmm9
    mulsd %xmm7, %xmm8
    addsd %xmm9, %xmm8
    movsd .l439_46(%rip), %xmm9
    mulsd %xmm9, %xmm4
    subsd %xmm4, %xmm8
    mulsd %xmm9, %xmm7
    subsd %xmm7, %xmm8
    mulsd .l439_47(%rip), %xmm6
    addsd %xmm3, %xmm6
    addsd %xmm8, %xmm6
    movapd %xmm5, %xmm3
    addsd %xmm6, %xmm3
    subsd %xmm3, %xmm5
    addsd %xmm6, %xmm5
    andpd .l439_0(%rip), %xmm0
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
    movsd .l439_54(%rip), %xmm4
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
    xorpd .l439_17(%rip), %xmm5
    movapd %xmm1, %xmm2
    subsd %xmm0, %xmm2
    movapd %xmm1, %xmm3
    subsd %xmm2, %xmm3
    subsd %xmm3, %xmm0
    subsd %xmm2, %xmm5
    addsd %xmm0, %xmm5
    subsd (%rsp), %xmm4
    addsd %xmm5, %xmm4
.l439_50:
    addsd %xmm1, %xmm4
    jmp .l439_9
    .section .rodata
    .balign 16
.l439_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l439_3:
    .quad 0x7ff0000000000000
.l439_5:
    .quad 0x3c90000000000000
.l439_10:
    .quad 0x43b0000000000000
.l439_17:
    .quad 0x8000000000000000, 0x8000000000000000
.l439_18:
    .quad 0x7ff8000000000000
.l439_19:
    .quad 0xfff0000000000000
.l439_20:
    .quad 0xbff0000000000000
.l439_21:
    .quad 0x3ff8000000000000
.l439_22:
    .quad 0xc000000000000000, 0xbff0000000000000
.l439_23:
    .quad 0x3f60000000000000
.l439_25:
    .quad 0x3fe2788cfc6fb619
.l439_26:
    .quad 0x41a0000002000000
.l439_27:
    .quad 0x3fe2788d00000000
.l439_28:
    .quad 0x3e3c824f38000000
.l439_29:
    .quad 0xbc56cb90701fbfab
.l439_30:
    .quad 0x3fc5b40cb100c306
.l439_31:
    .quad 0xbfca8b9c17aa6149
.l439_32:
    .quad 0x3fd151322ac7d848
.l439_33:
    .quad 0xbfd9a4d55beab2d7
.l439_34:
    .quad 0x3fea51a6625307d3
.l439_36:
    .quad 0x402e000000000000
.l439_38:
    .quad 0x3ff0000000000000
.l439_41:
    .quad 0x3fd0000000000000
.l439_43:
    .quad 0x3fe0000000000000
.l439_44:
    .quad 0x400921fb54442d18
.l439_45:
    .quad 0x400921fb58000000
.l439_46:
    .quad 0x3e5dde9740000000
.l439_47:
    .quad 0x3ca1a62633145c07
.l439_54:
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
    movsd .l441_0(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    movsd %xmm0, 32(%rsp)
    jbe .l441_1
    movsd .l441_2(%rip), %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm4, %xmm6
    mulsd %xmm4, %xmm6
    movsd .l441_3(%rip), %xmm5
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
    je .l441_4
    movapd %xmm4, %xmm13
    jmp .l441_5
.l441_1:
    movsd .l441_6(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l441_7
    leal (,%rbx,4), %eax
    cvtsi2sd %eax, %xmm9
    xorpd %xmm10, %xmm10
    movsd .l441_8(%rip), %xmm5
    movl $1, %eax
    movl $8, %ecx
    movapd .l441_9(%rip), %xmm1
    movsd .l441_10(%rip), %xmm2
    movapd .l441_11(%rip), %xmm3
    movsd .l441_12(%rip), %xmm4
    movl $1, %edx
    movapd %xmm5, %xmm11
.l441_13:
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
    ja .l441_14
    ucomisd %xmm6, %xmm2
    ja .l441_14
    movapd %xmm5, %xmm6
    testb $2, %dl
    je .l441_15
    movapd %xmm5, %xmm6
    xorpd %xmm3, %xmm6
.l441_15:
    movapd %xmm6, %xmm7
    testb $1, %dl
    je .l441_16
    movapd %xmm4, %xmm7
.l441_16:
    movapd %xmm4, %xmm8
    je .l441_17
    movapd %xmm6, %xmm8
.l441_17:
    addsd %xmm7, %xmm11
    addsd %xmm8, %xmm10
    incl %edx
    addl $2, %eax
    addl $8, %ecx
    cmpl $60, %edx
    jne .l441_13
    jmp .l441_14
.l441_4:
    movsd .l441_8(%rip), %xmm13
.l441_5:
    addsd %xmm3, %xmm1
    movsd 8(%rsp), %xmm0
    mulsd %xmm0, %xmm0
    movsd %xmm0, 8(%rsp)
    xorpd %xmm0, %xmm0
    je .l441_18
    movapd %xmm4, %xmm0
.l441_18:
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
    movsd .l441_8(%rip), %xmm4
    xorpd %xmm10, %xmm10
    xorpd %xmm3, %xmm3
    movapd %xmm13, %xmm2
    xorpd %xmm1, %xmm1
    movsd %xmm1, 24(%rsp)
    xorpd %xmm9, %xmm9
    xorpd %xmm11, %xmm11
.l441_19:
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
    mulsd .l441_20(%rip), %xmm6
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
    je .l441_21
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
    movsd .l441_3(%rip), %xmm5
    mulsd %xmm3, %xmm14
    addsd %xmm6, %xmm14
    mulsd %xmm3, %xmm15
    addsd %xmm14, %xmm15
    subsd %xmm2, %xmm4
    subsd %xmm15, %xmm4
    movapd %xmm7, %xmm2
    mulsd .l441_12(%rip), %xmm2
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
.l441_21:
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
    xorpd .l441_11(%rip), %xmm8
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
    mulsd .l441_20(%rip), %xmm0
    subsd %xmm0, %xmm6
    divsd %xmm13, %xmm6
    movapd %xmm10, %xmm13
    addsd %xmm6, %xmm13
    subsd %xmm13, %xmm10
    addsd %xmm6, %xmm10
    testl %ebp, %ebp
    je .l441_22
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
.l441_22:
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
    andpd .l441_9(%rip), %xmm0
    movsd .l441_23(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    movsd .l441_3(%rip), %xmm5
    movsd .l441_8(%rip), %xmm4
    ja .l441_24
    leal 1(%rax), %ecx
    cmpl $90, %eax
    movl %ecx, %eax
    jne .l441_19
.l441_24:
    testl %ebp, %ebp
    je .l441_25
    xorpd %xmm1, %xmm1
    movsd 80(%rsp), %xmm0
    movsd %xmm2, (%rsp)
    movsd %xmm3, 16(%rsp)
    callq __lasm_log
    movsd .l441_3(%rip), %xmm13
    movsd .l441_26(%rip), %xmm3
    movapd %xmm0, %xmm2
    addsd %xmm3, %xmm2
    movapd %xmm2, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm2, %xmm5
    subsd %xmm4, %xmm5
    subsd %xmm5, %xmm0
    subsd %xmm4, %xmm3
    addsd %xmm0, %xmm3
    addsd .l441_27(%rip), %xmm1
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
    je .l441_28
    movsd .l441_2(%rip), %xmm3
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
    movsd .l441_8(%rip), %xmm11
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
    jmp .l441_29
.l441_7:
    xorpd %xmm10, %xmm10
    movsd .l441_8(%rip), %xmm11
.l441_14:
    movsd %xmm11, 16(%rsp)
    movsd %xmm10, (%rsp)
    leaq 56(%rsp), %rdi
    leaq 48(%rsp), %rsi
    callq sincos
    testl %ebx, %ebx
    je .l441_30
    movsd 56(%rsp), %xmm3
    movsd 48(%rsp), %xmm2
    movapd %xmm3, %xmm1
    subsd %xmm2, %xmm1
    addsd %xmm2, %xmm3
    xorpd .l441_11(%rip), %xmm3
    jmp .l441_31
.l441_30:
    movsd 48(%rsp), %xmm2
    movsd 56(%rsp), %xmm3
    movapd %xmm2, %xmm1
    addsd %xmm3, %xmm1
    subsd %xmm2, %xmm3
.l441_31:
    testl %ebp, %ebp
    movsd 32(%rsp), %xmm0
    movsd (%rsp), %xmm2
    movsd 16(%rsp), %xmm4
    je .l441_32
    mulsd %xmm3, %xmm4
    mulsd %xmm1, %xmm2
    addsd %xmm4, %xmm2
    jmp .l441_33
.l441_32:
    mulsd %xmm1, %xmm4
    mulsd %xmm3, %xmm2
    subsd %xmm2, %xmm4
    movapd %xmm4, %xmm2
.l441_33:
    mulsd .l441_34(%rip), %xmm2
    movsd %xmm2, (%rsp)
    callq sqrt
    movsd (%rsp), %xmm2
    divsd %xmm0, %xmm2
    jmp .l441_25
.l441_28:
    movapd 64(%rsp), %xmm6
    movsd 24(%rsp), %xmm7
.l441_29:
    movapd %xmm1, %xmm2
    subsd %xmm6, %xmm2
    xorpd .l441_11(%rip), %xmm6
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
    movsd .l441_35(%rip), %xmm3
    movapd %xmm0, %xmm1
    divsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    mulsd %xmm3, %xmm4
    movsd .l441_3(%rip), %xmm5
    mulsd %xmm1, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm1, %xmm6
    subsd %xmm6, %xmm5
    movapd %xmm1, %xmm6
    subsd %xmm5, %xmm6
    movsd .l441_36(%rip), %xmm7
    movapd %xmm5, %xmm8
    mulsd %xmm7, %xmm8
    subsd %xmm4, %xmm8
    movsd .l441_37(%rip), %xmm9
    mulsd %xmm9, %xmm5
    subsd %xmm5, %xmm8
    mulsd %xmm6, %xmm7
    addsd %xmm8, %xmm7
    mulsd %xmm9, %xmm6
    subsd %xmm6, %xmm7
    subsd %xmm4, %xmm0
    subsd %xmm7, %xmm0
    addsd %xmm2, %xmm0
    movsd .l441_38(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd %xmm0, %xmm2
    divsd %xmm3, %xmm2
    addsd %xmm1, %xmm2
.l441_25:
    movapd %xmm2, %xmm0
    addq $104, %rsp
    popq %rbx
    popq %rbp
    retq
    .section .rodata
    .balign 8
.l441_0:
    .quad 0x4039000000000000
.l441_2:
    .quad 0x3fe0000000000000
.l441_3:
    .quad 0x41a0000002000000
.l441_6:
    .quad 0x43b0000000000000
.l441_8:
    .quad 0x3ff0000000000000
    .balign 16
.l441_9:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l441_10:
    .quad 0x3c30000000000000
.l441_11:
    .quad 0x8000000000000000, 0x8000000000000000
.l441_12:
    .quad 0x8000000000000000
.l441_20:
    .quad 0x0000000000000000
.l441_23:
    .quad 0x3910000000000000
.l441_26:
    .quad 0x3fe2788cfc6fb619
.l441_27:
    .quad 0xbc56cb90701fbfab
.l441_34:
    .quad 0x3fe20dd750429b6d
.l441_35:
    .quad 0x3ff921fb54442d18
.l441_36:
    .quad 0x3ff921fb58000000
.l441_37:
    .quad 0x3e4dde9740000000
.l441_38:
    .quad 0xbc91a62633145c07
    .balign 4

j0:
    movapd .l442_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l442_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l442_2
    movapd %xmm1, %xmm0
    xorl %edi, %edi
    xorl %esi, %esi
    jmp __lasm_bessel
.l442_2:
    movapd %xmm0, %xmm1
    cmpordsd %xmm0, %xmm1
    andnpd %xmm0, %xmm1
    movapd %xmm1, %xmm0
    retq
    .section .rodata
    .balign 16
.l442_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l442_1:
    .quad 0x7ff0000000000000
    .balign 4

j1:
    movapd %xmm0, %xmm3
    movapd .l443_0(%rip), %xmm0
    andpd %xmm3, %xmm0
    movsd .l443_1(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l443_2
    movsd .l443_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l443_4
    mulsd .l443_5(%rip), %xmm3
    jmp .l443_6
.l443_2:
    ucomisd %xmm3, %xmm3
    jp .l443_6
    andpd .l443_7(%rip), %xmm3
    jmp .l443_6
.l443_4:
    subq $24, %rsp
    movl $1, %edi
    xorl %esi, %esi
    movapd %xmm3, (%rsp)
    callq __lasm_bessel
    movapd (%rsp), %xmm3
    movapd .l443_7(%rip), %xmm1
    xorpd %xmm0, %xmm1
    xorpd %xmm2, %xmm2
    cmpltsd %xmm2, %xmm3
    movapd %xmm3, %xmm2
    andnpd %xmm0, %xmm2
    andpd %xmm1, %xmm3
    orpd %xmm2, %xmm3
    addq $24, %rsp
.l443_6:
    movapd %xmm3, %xmm0
    retq
    .section .rodata
    .balign 16
.l443_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l443_1:
    .quad 0x7ff0000000000000
.l443_3:
    .quad 0x3e40000000000000
.l443_5:
    .quad 0x3fe0000000000000
.l443_7:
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
    je .l444_0
    xorl %edi, %edi
    movl $1, %esi
    jmp __lasm_bessel
.l444_0:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jne .l444_1
    jp .l444_1
    movsd .l444_2(%rip), %xmm1
    jmp .l444_3
.l444_1:
    ucomisd .l444_4(%rip), %xmm0
    jae .l444_3
    xorpd %xmm2, %xmm2
    movapd %xmm0, %xmm1
    cmpltsd %xmm2, %xmm1
    movsd .l444_5(%rip), %xmm2
    andpd %xmm1, %xmm2
    andnpd %xmm0, %xmm1
    orpd %xmm2, %xmm1
.l444_3:
    movapd %xmm1, %xmm0
    retq
    .section .rodata
    .balign 8
.l444_2:
    .quad 0xfff0000000000000
.l444_4:
    .quad 0x7ff0000000000000
.l444_5:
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
    je .l445_0
    movsd .l445_1(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l445_2
    mulsd .l445_3(%rip), %xmm0
    movsd .l445_4(%rip), %xmm1
    divsd %xmm0, %xmm1
    jmp .l445_5
.l445_0:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jne .l445_6
    jp .l445_6
    movsd .l445_7(%rip), %xmm1
    jmp .l445_5
.l445_2:
    movl $1, %edi
    movl $1, %esi
    jmp __lasm_bessel
.l445_6:
    ucomisd .l445_8(%rip), %xmm0
    jae .l445_5
    xorpd %xmm2, %xmm2
    movapd %xmm0, %xmm1
    cmpltsd %xmm2, %xmm1
    movsd .l445_9(%rip), %xmm2
    andpd %xmm1, %xmm2
    andnpd %xmm0, %xmm1
    orpd %xmm2, %xmm1
.l445_5:
    movapd %xmm1, %xmm0
    retq
    .section .rodata
.l445_1:
    .quad 0x3c90000000000000
.l445_3:
    .quad 0x3ff921fb54442d18
.l445_4:
    .quad 0xbff0000000000000
    .balign 8
.l445_7:
    .quad 0xfff0000000000000
.l445_8:
    .quad 0x7ff0000000000000
.l445_9:
    .quad 0x7ff8000000000000
    .balign 4

jn:
    pushq %rbx
    subq $80, %rsp
    movapd %xmm0, %xmm2
    ucomisd %xmm0, %xmm0
    jp .l446_0
    testl %edi, %edi
    js .l446_1
    movapd %xmm2, %xmm0
    jmp .l446_2
.l446_1:
    movapd .l446_3(%rip), %xmm0
    xorpd %xmm2, %xmm0
.l446_2:
    movl %edi, %ebx
    negl %ebx
    cmovsl %edi, %ebx
    cmpl $1, %ebx
    ja .l446_4
    testl %edi, %edi
    je .l446_5
    addq $80, %rsp
    popq %rbx
    jmp j1
.l446_4:
    movq %xmm2, %rax
    btrq $63, %rax
    movabsq $9218868437227405312, %rcx
    cmpq %rcx, %rax
    setne %cl
    testq %rax, %rax
    setne %al
    testb %cl, %al
    jne .l446_6
    xorpd %xmm2, %xmm2
    testb $1, %bl
    je .l446_0
    andpd .l446_3(%rip), %xmm0
    jmp .l446_7
.l446_6:
    movapd %xmm0, 64(%rsp)
    andpd .l446_8(%rip), %xmm2
    xorps %xmm0, %xmm0
    cvtsi2sd %ebx, %xmm0
    ucomisd %xmm0, %xmm2
    movapd %xmm2, 16(%rsp)
    jae .l446_9
    movsd .l446_10(%rip), %xmm1
    divsd %xmm2, %xmm1
    movsd %xmm1, 8(%rsp)
    mulsd .l446_11(%rip), %xmm0
    callq sqrt
    movsd 8(%rsp), %xmm8
    addsd %xmm0, %xmm0
    cvttsd2si %xmm0, %eax
    leal (%rbx,%rax), %ecx
    addl $60, %ecx
    xorpd %xmm6, %xmm6
    xorpd %xmm3, %xmm3
    cmpl %ebx, %ecx
    jl .l446_12
    addl %ebx, %eax
    addl $61, %eax
    movsd .l446_13(%rip), %xmm0
.l446_14:
    decl %eax
    xorps %xmm1, %xmm1
    cvtsi2sd %eax, %xmm1
    mulsd %xmm8, %xmm1
    subsd %xmm3, %xmm1
    movapd %xmm0, %xmm3
    divsd %xmm1, %xmm3
    cmpl %ebx, %eax
    jg .l446_14
.l446_12:
    leal 1(%rbx), %eax
    movsd .l446_13(%rip), %xmm0
    movsd .l446_15(%rip), %xmm1
    movsd .l446_16(%rip), %xmm2
    movsd .l446_17(%rip), %xmm7
    movapd %xmm0, %xmm9
    movapd %xmm3, 32(%rsp)
    movapd %xmm3, %xmm5
.l446_18:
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
    jne .l446_19
    movapd %xmm9, %xmm5
    movapd %xmm3, %xmm9
    jmp .l446_20
.l446_19:
    mulsd %xmm7, %xmm3
    mulsd %xmm7, %xmm9
    movapd %xmm9, %xmm5
    movapd %xmm3, %xmm9
    movapd %xmm4, %xmm6
.l446_20:
    decl %eax
    cmpl $2, %eax
    jg .l446_18
    movsd %xmm5, 48(%rsp)
    movsd %xmm9, 56(%rsp)
    movsd %xmm6, 8(%rsp)
    movapd 16(%rsp), %xmm0
    xorl %edi, %edi
    xorl %esi, %esi
    callq __lasm_bessel
    movapd 16(%rsp), %xmm2
    movapd %xmm0, %xmm4
    movsd .l446_21(%rip), %xmm0
    ucomisd %xmm2, %xmm0
    jbe .l446_22
    mulsd .l446_23(%rip), %xmm2
    jmp .l446_24
.l446_5:
    movapd .l446_8(%rip), %xmm0
    andpd %xmm2, %xmm0
    movsd .l446_25(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l446_26
    xorl %edi, %edi
    xorl %esi, %esi
    addq $80, %rsp
    popq %rbx
    jmp __lasm_bessel
.l446_9:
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
.l446_27:
    movapd %xmm0, %xmm2
    xorps %xmm0, %xmm0
    cvtsi2sd %ecx, %xmm0
    divsd %xmm1, %xmm0
    mulsd %xmm2, %xmm0
    subsd %xmm3, %xmm0
    addl $2, %ecx
    movapd %xmm2, %xmm3
    decl %eax
    jne .l446_27
.l446_28:
    movapd %xmm0, %xmm3
    testb $1, %bl
    je .l446_29
    movapd .l446_3(%rip), %xmm3
    xorpd %xmm0, %xmm3
.l446_29:
    xorpd %xmm1, %xmm1
    movapd 64(%rsp), %xmm2
    cmpnltsd %xmm1, %xmm2
    movapd %xmm2, %xmm1
    andnpd %xmm3, %xmm1
    andpd %xmm0, %xmm2
    orpd %xmm1, %xmm2
    jmp .l446_0
.l446_26:
    movapd %xmm2, %xmm0
    cmpordsd %xmm2, %xmm0
    andnpd %xmm2, %xmm0
.l446_7:
    movapd %xmm0, %xmm2
.l446_0:
    movapd %xmm2, %xmm0
    addq $80, %rsp
    popq %rbx
    retq
.l446_22:
    movapd %xmm2, %xmm0
    movl $1, %edi
    xorl %esi, %esi
    movapd %xmm4, 16(%rsp)
    callq __lasm_bessel
    movapd 16(%rsp), %xmm4
    movapd %xmm0, %xmm2
.l446_24:
    movapd .l446_8(%rip), %xmm3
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
    movsd .l446_17(%rip), %xmm4
    jbe .l446_28
    ucomisd %xmm1, %xmm0
    jne .l446_30
    jnp .l446_28
.l446_30:
    movsd .l446_31(%rip), %xmm2
.l446_32:
    mulsd %xmm4, %xmm0
    addsd %xmm2, %xmm3
    ucomisd %xmm1, %xmm3
    jbe .l446_28
    ucomisd %xmm1, %xmm0
    jne .l446_32
    jp .l446_32
    jmp .l446_28
    .section .rodata
    .balign 16
.l446_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l446_8:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l446_10:
    .quad 0x4000000000000000
.l446_11:
    .quad 0x4044000000000000
.l446_13:
    .quad 0x3ff0000000000000
.l446_15:
    .quad 0xd2b0000000000000
.l446_16:
    .quad 0x52b0000000000000
.l446_17:
    .quad 0x2d30000000000000
.l446_21:
    .quad 0x3e40000000000000
.l446_23:
    .quad 0x3fe0000000000000
.l446_25:
    .quad 0x7ff0000000000000
.l446_31:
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
    je .l447_0
    movl %edi, %ebx
    movaps %xmm0, 16(%rsp)
    callq y0
    movsd %xmm0, 8(%rsp)
    movapd 16(%rsp), %xmm0
    callq y1
    testl %ebx, %ebx
    je .l447_1
    cmpl $2, %r14d
    jb .l447_2
    ucomisd .l447_3(%rip), %xmm0
    jbe .l447_2
    movl $2, %eax
    movsd .l447_3(%rip), %xmm1
    movl $2, %ecx
    movapd 16(%rsp), %xmm3
    movsd 8(%rsp), %xmm4
.l447_4:
    movapd %xmm4, %xmm2
    movapd %xmm0, %xmm4
    xorps %xmm0, %xmm0
    cvtsi2sd %eax, %xmm0
    divsd %xmm3, %xmm0
    mulsd %xmm4, %xmm0
    subsd %xmm2, %xmm0
    cmpl %r14d, %ecx
    jae .l447_2
    incl %ecx
    addl $2, %eax
    ucomisd %xmm1, %xmm0
    ja .l447_4
.l447_2:
    cmpl $-2147483647, %ebp
    jne .l447_5
    xorpd .l447_6(%rip), %xmm0
    jmp .l447_5
.l447_0:
    xorpd %xmm3, %xmm3
    ucomisd %xmm3, %xmm0
    jne .l447_7
    jp .l447_7
    movsd .l447_3(%rip), %xmm3
    jmp .l447_8
.l447_1:
    movsd 8(%rsp), %xmm0
    jmp .l447_5
.l447_7:
    ucomisd .l447_9(%rip), %xmm0
    jae .l447_8
    xorpd %xmm1, %xmm1
    movapd %xmm0, %xmm3
    cmpltsd %xmm1, %xmm3
    movsd .l447_10(%rip), %xmm1
    andpd %xmm3, %xmm1
    andnpd %xmm0, %xmm3
    orpd %xmm1, %xmm3
.l447_8:
    cmpl $-2147483647, %ebp
    je .l447_11
    movapd %xmm3, %xmm1
    jmp .l447_12
.l447_11:
    movapd .l447_6(%rip), %xmm1
    xorpd %xmm3, %xmm1
.l447_12:
    xorpd %xmm2, %xmm2
    cmpeqsd %xmm2, %xmm0
    andpd %xmm0, %xmm1
    andnpd %xmm3, %xmm0
    orpd %xmm1, %xmm0
.l447_5:
    addq $32, %rsp
    popq %rbx
    popq %r14
    popq %rbp
    retq
    .section .rodata
    .balign 8
.l447_3:
    .quad 0xfff0000000000000
    .balign 16
.l447_6:
    .quad 0x8000000000000000, 0x8000000000000000
.l447_9:
    .quad 0x7ff0000000000000
.l447_10:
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
    je .l454_0
    pushq %rax
    xorps %xmm1, %xmm1
    callq __lasm_log
    addq $8, %rsp
    jmp .l454_1
.l454_0:
    xorps %xmm2, %xmm2
    ucomiss %xmm1, %xmm2
    jbe .l454_2
    movsd .l454_3(%rip), %xmm0
.l454_2:
    ucomiss %xmm2, %xmm1
    jne .l454_1
    jp .l454_1
    movsd .l454_4(%rip), %xmm0
.l454_1:
    cvtsd2ss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 8
.l454_3:
    .quad 0x7ff8000000000000
.l454_4:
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
    movaps .l475_0(%rip), %xmm0
    andps %xmm2, %xmm0
    movsd .l475_1(%rip), %xmm3
    ucomisd %xmm0, %xmm3
    jbe .l475_2
    pushq %rax
    xorl %edi, %edi
    xorl %esi, %esi
    callq __lasm_bessel
    addq $8, %rsp
    jmp .l475_3
.l475_2:
    ucomiss %xmm1, %xmm1
    xorps %xmm0, %xmm0
    jnp .l475_3
    movaps %xmm2, %xmm0
.l475_3:
    cvtsd2ss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 16
.l475_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l475_1:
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
    jnp .l493_0
    ucomisd %xmm5, %xmm5
    jnp .l493_0
    movapd %xmm0, %xmm10
    subsd %xmm0, %xmm10
    xorpd %xmm11, %xmm11
    movapd %xmm0, %xmm12
    cmpordpd %xmm11, %xmm12
    cmpunordpd %xmm11, %xmm10
    andpd %xmm12, %xmm10
    movd %xmm10, %ecx
    testb $1, %cl
    je .l493_1
    movapd %xmm1, %xmm11
    subsd %xmm1, %xmm11
    jmp .l493_2
.l493_1:
    ucomisd %xmm1, %xmm1
    movb $1, %al
    jp .l493_3
    movapd %xmm1, %xmm11
    subsd %xmm1, %xmm11
    ucomisd %xmm11, %xmm11
    jnp .l493_3
.l493_2:
    andb $1, %cl
    movzbl %cl, %eax
    movapd .l493_4(%rip), %xmm10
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
    movapd .l493_5(%rip), %xmm1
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
.l493_3:
    ucomisd %xmm2, %xmm2
    movapd %xmm2, %xmm11
    subsd %xmm2, %xmm11
    jp .l493_6
    ucomisd %xmm11, %xmm11
    jnp .l493_6
    movapd %xmm3, %xmm10
    subsd %xmm3, %xmm10
    jmp .l493_7
.l493_6:
    ucomisd %xmm3, %xmm3
    jp .l493_8
    movapd %xmm3, %xmm10
    subsd %xmm3, %xmm10
    ucomisd %xmm10, %xmm10
    jnp .l493_8
.l493_7:
    cmpunordsd %xmm11, %xmm11
    movsd .l493_9(%rip), %xmm4
    andpd %xmm4, %xmm11
    movapd .l493_4(%rip), %xmm5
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
    movapd .l493_5(%rip), %xmm4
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
.l493_10:
    movapd %xmm2, %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm3, %xmm5
    mulsd %xmm1, %xmm5
    subsd %xmm5, %xmm4
    movsd .l493_11(%rip), %xmm5
    mulsd %xmm5, %xmm4
    mulsd %xmm0, %xmm3
    mulsd %xmm1, %xmm2
    addsd %xmm3, %xmm2
    mulsd %xmm5, %xmm2
    movapd %xmm2, %xmm5
.l493_0:
    movapd %xmm4, %xmm0
    movapd %xmm5, %xmm1
    retq
.l493_8:
    testb %al, %al
    je .l493_10
    ucomisd %xmm9, %xmm9
    jp .l493_12
    subsd %xmm9, %xmm9
    ucomisd %xmm9, %xmm9
    jp .l493_13
.l493_12:
    ucomisd %xmm8, %xmm8
    jp .l493_14
    subsd %xmm8, %xmm8
    ucomisd %xmm8, %xmm8
    jp .l493_13
.l493_14:
    ucomisd %xmm7, %xmm7
    jp .l493_15
    subsd %xmm7, %xmm7
    ucomisd %xmm7, %xmm7
    jp .l493_13
.l493_15:
    ucomisd %xmm6, %xmm6
    jp .l493_0
    subsd %xmm6, %xmm6
    ucomisd %xmm6, %xmm6
    jnp .l493_0
.l493_13:
    movapd .l493_5(%rip), %xmm5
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
    jmp .l493_10
    .section .rodata
    .balign 16
.l493_4:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l493_5:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 8
.l493_9:
    .quad 0x3ff0000000000000
.l493_11:
    .quad 0x7ff0000000000000
    .balign 4

__divdc3:
    pushq %rbp
    pushq %rbx
    subq $152, %rsp
    movapd %xmm0, %xmm4
    movapd .l494_0(%rip), %xmm7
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
    je .l494_1
    movapd %xmm0, %xmm4
    subsd %xmm0, %xmm4
    ucomisd %xmm4, %xmm4
    movapd %xmm3, %xmm6
    movapd %xmm2, %xmm5
    jp .l494_1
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
.l494_1:
    maxsd %xmm7, %xmm8
    ucomisd %xmm9, %xmm8
    je .l494_2
    movapd %xmm8, %xmm0
    subsd %xmm8, %xmm0
    ucomisd %xmm0, %xmm0
    jp .l494_2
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
.l494_2:
    movapd %xmm5, %xmm0
    mulsd %xmm5, %xmm0
    movapd %xmm6, %xmm4
    mulsd %xmm6, %xmm4
    addsd %xmm0, %xmm4
    xorpd %xmm0, %xmm0
    movsd %xmm4, 80(%rsp)
    ucomisd %xmm0, %xmm4
    jne .l494_3
    jnp .l494_4
.l494_3:
    movapd 16(%rsp), %xmm0
    subsd %xmm0, %xmm0
    ucomisd %xmm0, %xmm0
    movapd %xmm1, %xmm4
    subsd %xmm1, %xmm4
    jp .l494_5
    ucomisd %xmm4, %xmm4
    jnp .l494_4
.l494_5:
    ucomisd %xmm4, %xmm4
    movapd .l494_0(%rip), %xmm5
    movapd 16(%rsp), %xmm4
    andpd %xmm4, %xmm5
    cmpunordsd %xmm0, %xmm0
    andpd %xmm0, %xmm4
    andnpd %xmm5, %xmm0
    orpd %xmm0, %xmm4
    movapd %xmm4, 16(%rsp)
    jp .l494_6
    andpd .l494_0(%rip), %xmm1
.l494_6:
    movapd %xmm3, %xmm6
    movapd %xmm2, %xmm5
.l494_4:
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
    jnp .l494_7
    ucomisd %xmm1, %xmm1
    jnp .l494_7
    xorpd %xmm0, %xmm0
    movsd 80(%rsp), %xmm2
    ucomisd %xmm0, %xmm2
    movapd 96(%rsp), %xmm4
    jne .l494_8
    jp .l494_8
    ucomisd %xmm4, %xmm4
    jnp .l494_9
    movapd 16(%rsp), %xmm0
    ucomisd %xmm0, %xmm0
    jnp .l494_9
.l494_8:
    movapd 16(%rsp), %xmm0
    ucomisd %xmm0, %xmm0
    subsd %xmm0, %xmm0
    movapd 48(%rsp), %xmm6
    jp .l494_10
    ucomisd %xmm0, %xmm0
    jnp .l494_10
    movapd %xmm6, %xmm2
    subsd %xmm6, %xmm2
    ucomisd %xmm2, %xmm2
    movapd 64(%rsp), %xmm5
    movapd 32(%rsp), %xmm7
    jnp .l494_11
    jmp .l494_12
.l494_10:
    movapd %xmm6, %xmm2
    subsd %xmm6, %xmm2
    ucomisd %xmm4, %xmm2
    movapd 64(%rsp), %xmm5
    movapd 32(%rsp), %xmm7
    jp .l494_12
    movapd %xmm4, %xmm3
    subsd %xmm4, %xmm3
    ucomisd %xmm3, %xmm3
    jnp .l494_12
.l494_11:
    movapd %xmm7, %xmm2
    subsd %xmm7, %xmm2
    ucomisd %xmm2, %xmm2
    jp .l494_13
    cmpunordsd %xmm0, %xmm0
    movsd .l494_14(%rip), %xmm1
    andpd %xmm1, %xmm0
    movapd 16(%rsp), %xmm3
    movapd %xmm3, %xmm2
    cmpordsd %xmm3, %xmm2
    andpd %xmm0, %xmm2
    movapd .l494_15(%rip), %xmm0
    andpd .l494_0(%rip), %xmm3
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
    movsd .l494_16(%rip), %xmm0
    mulsd %xmm0, %xmm8
    mulsd %xmm5, %xmm4
    mulsd %xmm1, %xmm3
    subsd %xmm3, %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm4, %xmm1
    jmp .l494_7
.l494_9:
    movapd 48(%rsp), %xmm1
    andpd .l494_0(%rip), %xmm1
    orpd .l494_17(%rip), %xmm1
    movapd 16(%rsp), %xmm8
    mulsd %xmm1, %xmm8
    mulsd %xmm4, %xmm1
    jmp .l494_7
.l494_13:
    movapd %xmm6, %xmm2
    subsd %xmm6, %xmm2
.l494_12:
    ucomisd %xmm6, %xmm6
    jp .l494_18
    ucomisd %xmm2, %xmm2
    jnp .l494_18
    ucomisd %xmm0, %xmm0
    jnp .l494_19
    jmp .l494_7
.l494_18:
    movapd %xmm7, %xmm3
    subsd %xmm7, %xmm3
    ucomisd %xmm3, %xmm3
    jnp .l494_7
    ucomisd %xmm7, %xmm0
    jp .l494_7
.l494_19:
    movapd %xmm4, %xmm0
    subsd %xmm4, %xmm0
    ucomisd %xmm0, %xmm0
    jp .l494_7
    cmpunordsd %xmm2, %xmm2
    movsd .l494_14(%rip), %xmm0
    andpd %xmm0, %xmm2
    movapd %xmm6, %xmm1
    cmpordsd %xmm6, %xmm1
    andpd %xmm2, %xmm1
    movapd .l494_15(%rip), %xmm2
    andpd .l494_0(%rip), %xmm6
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
.l494_7:
    movapd %xmm8, %xmm0
    addq $152, %rsp
    popq %rbx
    popq %rbp
    retq
    .section .rodata
    .balign 16
.l494_0:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 8
.l494_14:
    .quad 0x3ff0000000000000
.l494_15:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l494_16:
    .quad 0x7ff0000000000000
.l494_17:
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
    jnp .l495_0
    ucomiss %xmm5, %xmm5
    jnp .l495_0
    movaps %xmm0, %xmm10
    subss %xmm0, %xmm10
    xorps %xmm11, %xmm11
    movaps %xmm0, %xmm12
    cmpordps %xmm11, %xmm12
    cmpunordps %xmm11, %xmm10
    andps %xmm12, %xmm10
    movd %xmm10, %ecx
    testb $1, %cl
    je .l495_1
    movaps %xmm1, %xmm12
    subss %xmm1, %xmm12
    jmp .l495_2
.l495_1:
    ucomiss %xmm1, %xmm1
    movb $1, %al
    jp .l495_3
    movaps %xmm1, %xmm12
    subss %xmm1, %xmm12
    ucomiss %xmm12, %xmm12
    jnp .l495_3
.l495_2:
    andb $1, %cl
    movzbl %cl, %eax
    xorps %xmm10, %xmm10
    cvtsi2ss %eax, %xmm10
    movaps .l495_4(%rip), %xmm11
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
    movaps .l495_5(%rip), %xmm0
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
.l495_3:
    ucomiss %xmm2, %xmm2
    movaps %xmm2, %xmm11
    subss %xmm2, %xmm11
    jp .l495_6
    ucomiss %xmm11, %xmm11
    jnp .l495_6
    movaps %xmm3, %xmm10
    subss %xmm3, %xmm10
    jmp .l495_7
.l495_6:
    ucomiss %xmm3, %xmm3
    jp .l495_8
    movaps %xmm3, %xmm10
    subss %xmm3, %xmm10
    ucomiss %xmm10, %xmm10
    jnp .l495_8
.l495_7:
    cmpunordss %xmm11, %xmm11
    movss .l495_9(%rip), %xmm4
    andps %xmm4, %xmm11
    movaps .l495_4(%rip), %xmm5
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
    movaps .l495_5(%rip), %xmm4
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
.l495_10:
    movaps %xmm2, %xmm4
    mulss %xmm0, %xmm4
    movaps %xmm3, %xmm5
    mulss %xmm1, %xmm5
    subss %xmm5, %xmm4
    movss .l495_11(%rip), %xmm5
    mulss %xmm5, %xmm4
    mulss %xmm0, %xmm3
    mulss %xmm1, %xmm2
    addss %xmm3, %xmm2
    mulss %xmm5, %xmm2
    movaps %xmm2, %xmm5
.l495_0:
    insertps $16, %xmm5, %xmm4
    movaps %xmm4, %xmm0
    retq
.l495_8:
    testb %al, %al
    je .l495_10
    ucomiss %xmm9, %xmm9
    jp .l495_12
    subss %xmm9, %xmm9
    ucomiss %xmm9, %xmm9
    jp .l495_13
.l495_12:
    ucomiss %xmm8, %xmm8
    jp .l495_14
    subss %xmm8, %xmm8
    ucomiss %xmm8, %xmm8
    jp .l495_13
.l495_14:
    ucomiss %xmm7, %xmm7
    jp .l495_15
    subss %xmm7, %xmm7
    ucomiss %xmm7, %xmm7
    jp .l495_13
.l495_15:
    ucomiss %xmm6, %xmm6
    jp .l495_0
    subss %xmm6, %xmm6
    ucomiss %xmm6, %xmm6
    jnp .l495_0
.l495_13:
    movaps .l495_5(%rip), %xmm5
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
    jmp .l495_10
    .section .rodata
    .balign 16
.l495_4:
    .long 0x7fffffff, 0x7fffffff, 0x7fffffff, 0x7fffffff
.l495_5:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
    .balign 4
.l495_9:
    .long 0x3f800000
.l495_11:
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
    jne .l496_0
    jnp .l496_1
.l496_0:
    movaps %xmm0, %xmm4
    subss %xmm0, %xmm4
    movaps %xmm1, %xmm5
    subss %xmm1, %xmm5
    ucomiss %xmm5, %xmm4
    jp .l496_2
.l496_1:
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
    jnp .l496_3
    ucomiss %xmm5, %xmm5
    jnp .l496_3
    xorps %xmm7, %xmm7
    ucomiss %xmm7, %xmm6
    jne .l496_4
    jp .l496_4
    ucomiss %xmm1, %xmm1
    jnp .l496_5
    ucomiss %xmm0, %xmm0
    jnp .l496_5
.l496_4:
    ucomiss %xmm0, %xmm0
    movaps %xmm0, %xmm6
    subss %xmm0, %xmm6
    jp .l496_6
    ucomiss %xmm6, %xmm6
    jnp .l496_6
    movaps %xmm2, %xmm7
    subss %xmm2, %xmm7
    ucomiss %xmm7, %xmm7
    jnp .l496_7
    jmp .l496_8
.l496_6:
    movaps %xmm2, %xmm7
    subss %xmm2, %xmm7
    ucomiss %xmm1, %xmm7
    jp .l496_8
    movaps %xmm1, %xmm8
    subss %xmm1, %xmm8
    ucomiss %xmm8, %xmm8
    jnp .l496_8
.l496_7:
    movaps %xmm3, %xmm7
    subss %xmm3, %xmm7
    ucomiss %xmm7, %xmm7
    jp .l496_9
    cmpunordss %xmm6, %xmm6
    movss .l496_10(%rip), %xmm4
    andps %xmm4, %xmm6
    movaps %xmm0, %xmm5
    cmpordss %xmm0, %xmm5
    andps %xmm6, %xmm5
    movaps .l496_11(%rip), %xmm6
    andps .l496_12(%rip), %xmm0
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
    movss .l496_13(%rip), %xmm5
    mulss %xmm5, %xmm4
    mulss %xmm2, %xmm1
    mulss %xmm3, %xmm0
    subss %xmm0, %xmm1
    mulss %xmm5, %xmm1
    movaps %xmm1, %xmm5
    jmp .l496_3
.l496_5:
    andps .l496_12(%rip), %xmm2
    orps .l496_14(%rip), %xmm2
    mulss %xmm2, %xmm0
    mulss %xmm1, %xmm2
    movaps %xmm0, %xmm4
    jmp .l496_15
.l496_2:
    ucomiss %xmm5, %xmm5
    movaps .l496_12(%rip), %xmm5
    andps %xmm0, %xmm5
    cmpunordss %xmm4, %xmm4
    andps %xmm4, %xmm0
    andnps %xmm5, %xmm4
    orps %xmm4, %xmm0
    jp .l496_1
    andps .l496_12(%rip), %xmm1
    jmp .l496_1
.l496_9:
    movaps %xmm2, %xmm7
    subss %xmm2, %xmm7
.l496_8:
    ucomiss %xmm2, %xmm2
    jp .l496_16
    ucomiss %xmm7, %xmm7
    jnp .l496_16
    ucomiss %xmm6, %xmm6
    jnp .l496_17
    jmp .l496_3
.l496_16:
    movaps %xmm3, %xmm8
    subss %xmm3, %xmm8
    ucomiss %xmm8, %xmm8
    jnp .l496_3
    ucomiss %xmm3, %xmm6
    jp .l496_3
.l496_17:
    movaps %xmm1, %xmm6
    subss %xmm1, %xmm6
    ucomiss %xmm6, %xmm6
    jp .l496_3
    cmpunordss %xmm7, %xmm7
    movss .l496_10(%rip), %xmm4
    andps %xmm4, %xmm7
    movaps %xmm2, %xmm5
    cmpordss %xmm2, %xmm5
    andps %xmm7, %xmm5
    movaps .l496_11(%rip), %xmm6
    andps .l496_12(%rip), %xmm2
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
.l496_15:
    movaps %xmm2, %xmm5
.l496_3:
    insertps $16, %xmm5, %xmm4
    movaps %xmm4, %xmm0
    retq
    .section .rodata
    .balign 4
.l496_10:
    .long 0x3f800000
.l496_11:
    .long 0x7fffffff, 0x7fffffff, 0x7fffffff, 0x7fffffff
    .balign 16
.l496_12:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
.l496_13:
    .long 0x7f800000
.l496_14:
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
    xorps .l502_0(%rip), %xmm1
    retq
    .section .rodata
    .balign 16
.l502_0:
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
    flds .l511_0(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    jae .l511_1
    flds .l511_2(%rip)
    fucompi %st(1), %st
    fstp %st(0)
    fldz
    jb .l511_3
.l511_1:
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
.l511_3:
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
.l511_0:
    .long 0x3f000000
.l511_2:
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
.l518_0:
    fprem
    fnstsw %ax
    btl $10, %eax
    jb .l518_0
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
    jnp .l526_0
    fxch %st(1)
    fucompi %st(0), %st
    jnp .l526_1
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
    jne .l526_2
    fld %st(1)
    fsub %st(2), %st
    jmp .l526_3
.l526_1:
    fstp %st(5)
    fstp %st(3)
    fstp %st(1)
    fstp %st(0)
    jmp .l526_4
.l526_0:
    fstp %st(6)
    fstp %st(4)
    fstp %st(2)
    fstp %st(0)
    fstp %st(1)
.l526_4:
    fstp %st(1)
    jmp .l526_5
.l526_2:
    fxch %st(1)
    fucomi %st(0), %st
    fld %st(0)
    fsub %st(1), %st
    movb $1, %al
    jp .l526_6
    fucomi %st(0), %st
    fxch %st(1)
    fxch %st(2)
    fxch %st(1)
    jnp .l526_7
.l526_3:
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
.l526_8:
    fxch %st(2)
    fucomi %st(0), %st
    fld %st(0)
    fsub %st(1), %st
    jp .l526_9
    fucomi %st(0), %st
    jnp .l526_9
    fstp %st(2)
    fld %st(3)
    fsub %st(4), %st
    fldz
    jmp .l526_10
.l526_9:
    fxch %st(4)
    fucomi %st(0), %st
    fld %st(0)
    fsub %st(1), %st
    fxch %st(1)
    fxch %st(5)
    fxch %st(3)
    jp .l526_11
    fxch %st(1)
    fucomi %st(0), %st
    fxch %st(1)
    jnp .l526_11
.l526_10:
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
.l526_12:
    fld %st(1)
    fmul %st(3), %st
    fld %st(1)
    fmul %st(5), %st
    fsubrp %st, %st(1)
    flds .l526_13(%rip)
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
.l526_5:
    fldz
    fldz
    fldz
    fldz
    fldz
.l526_14:
    fstp %st(4)
    fstp %st(2)
    fstp %st(0)
    fstp %st(0)
    fstp %st(0)
    fldt -108(%rsp)
    fxch %st(1)
    addq $152, %rsp
    retq
.l526_11:
    fstp %st(1)
    fstp %st(2)
    testb %al, %al
    je .l526_15
    fldt 140(%rsp)
    fucomi %st(0), %st
    fsub %st, %st(0)
    fldt -120(%rsp)
    fxch %st(3)
    fxch %st(5)
    fxch %st(4)
    fxch %st(2)
    fxch %st(3)
    jp .l526_16
    fxch %st(1)
    fucompi %st(0), %st
    fldz
    fxch %st(1)
    jp .l526_17
.l526_16:
    fstp %st(1)
    fldt 128(%rsp)
    fucomi %st(0), %st
    fsub %st, %st(0)
    fxch %st(1)
    jp .l526_18
    fxch %st(1)
    fucompi %st(0), %st
    fldz
    fxch %st(1)
    jp .l526_17
.l526_18:
    fstp %st(1)
    fldt 116(%rsp)
    fucomi %st(0), %st
    fsub %st, %st(0)
    fxch %st(1)
    jp .l526_19
    fxch %st(1)
    fucompi %st(0), %st
    fldz
    fxch %st(1)
    jp .l526_17
.l526_19:
    fstp %st(1)
    fldt 104(%rsp)
    fucomi %st(0), %st
    fsub %st, %st(0)
    jp .l526_20
    fucompi %st(0), %st
    fldz
    fxch %st(1)
    jnp .l526_14
.l526_17:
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
    jmp .l526_12
.l526_7:
    fstp %st(0)
    fxch %st(1)
    jmp .l526_8
.l526_15:
    fstp %st(1)
    fldt -120(%rsp)
    fxch %st(2)
    fxch %st(3)
    jmp .l526_12
.l526_6:
    fstp %st(0)
    jmp .l526_8
.l526_20:
    fstp %st(4)
    fstp %st(2)
    fstp %st(0)
    fstp %st(1)
    fstp %st(0)
    jmp .l526_5
    .section .rodata
    .balign 4
.l526_13:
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
    je .l527_0
    fstp %st(0)
    fstp %st(0)
    fucompi %st(0), %st
    fld %st(1)
    fld %st(4)
    fldz
    fxch %st(2)
    fxch %st(1)
    jp .l527_0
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
.l527_0:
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
    je .l527_1
    fucompi %st(0), %st
    fldt -56(%rsp)
    jp .l527_2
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
    jmp .l527_3
.l527_2:
    fstp %st(2)
.l527_3:
    fxch %st(1)
    jmp .l527_4
.l527_1:
    fstp %st(0)
    fstp %st(1)
    fldt -56(%rsp)
.l527_4:
    fld %st(2)
    fmul %st(3), %st
    fld %st(2)
    fmul %st(3), %st
    faddp %st, %st(1)
    fldz
    fxch %st(1)
    fucomi %st(1), %st
    jne .l527_5
    jnp .l527_6
.l527_5:
    fldt -116(%rsp)
    fsub %st, %st(0)
    fucomi %st(0), %st
    fldt -128(%rsp)
    fsub %st, %st(0)
    jp .l527_7
    fucomi %st(0), %st
    jp .l527_7
    fstp %st(0)
    fstp %st(0)
.l527_6:
    fstp %st(2)
    fstp %st(0)
    fldt -116(%rsp)
    fldt -128(%rsp)
    fxch %st(2)
    fxch %st(4)
    fxch %st(1)
    fxch %st(3)
    fxch %st(2)
    jmp .l527_8
.l527_7:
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
    jp .l527_9
    fldt -128(%rsp)
    fstpt 48(%rsp)
    testb $-128, 57(%rsp)
    fldz
    fcmovne %st(1), %st
    fstp %st(1)
    fldt -80(%rsp)
    fxch %st(1)
.l527_8:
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
    jnp .l527_10
    fxch %st(2)
    fucomi %st(0), %st
    jnp .l527_11
    fldz
    fxch %st(3)
    fucompi %st(3), %st
    fstp %st(2)
    fldt -68(%rsp)
    jne .l527_12
    jp .l527_12
    fldt -128(%rsp)
    fucompi %st(0), %st
    jnp .l527_13
    fucomi %st(0), %st
    jnp .l527_13
.l527_12:
    fxch %st(1)
    fstpt -116(%rsp)
    fucomi %st(0), %st
    fld %st(0)
    fsub %st(1), %st
    fldt -44(%rsp)
    jp .l527_14
    fxch %st(1)
    fucomi %st(0), %st
    fxch %st(1)
    jnp .l527_14
    fld %st(0)
    fsub %st(1), %st
    fucomi %st(0), %st
    fldt -92(%rsp)
    fldt -128(%rsp)
    jnp .l527_15
    jmp .l527_16
.l527_11:
    fstp %st(2)
    jmp .l527_17
.l527_14:
    fldt -128(%rsp)
    fld %st(0)
    fsub %st(1), %st
    fstpt 124(%rsp)
    fld %st(1)
    fsub %st(2), %st
    fucomi %st(1), %st
    fldt -92(%rsp)
    jp .l527_18
    fxch %st(1)
    fstpt 112(%rsp)
    fldt 124(%rsp)
    fucompi %st(0), %st
    fldt 112(%rsp)
    fxch %st(2)
    jnp .l527_16
.l527_15:
    fstp %st(2)
    fstp %st(1)
    fld %st(0)
    fxch %st(1)
    fsub %st, %st(0)
    fucompi %st(0), %st
    jp .l527_19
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
    flds .l527_20(%rip)
    fmul %st, %st(2)
    jmp .l527_21
.l527_13:
    fstp %st(2)
    fstp %st(0)
    fldt -44(%rsp)
    fstpt 32(%rsp)
    testb $-128, 41(%rsp)
    flds .l527_22(%rip)
    flds .l527_20(%rip)
    fcmovne %st(1), %st
    fstp %st(1)
    fmul %st, %st(1)
    fldt -128(%rsp)
    jmp .l527_21
.l527_18:
    fxch %st(1)
    fxch %st(2)
.l527_16:
    fxch %st(3)
    fucomi %st(0), %st
    jp .l527_23
    fxch %st(2)
    fucomi %st(0), %st
    fxch %st(2)
    jnp .l527_23
    fstp %st(1)
    fxch %st(3)
    fucompi %st(0), %st
    fldt -116(%rsp)
    jp .l527_24
.l527_25:
    fxch %st(2)
    fsub %st, %st(0)
    fucompi %st(0), %st
    fxch %st(1)
    fxch %st(3)
    fxch %st(1)
    jp .l527_26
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
.l527_21:
    fmulp %st, %st(1)
    fldz
    fldz
    fldz
    fxch %st(3)
    fxch %st(4)
    fxch %st(3)
    jmp .l527_26
.l527_23:
    fstp %st(3)
    fld %st(0)
    fxch %st(1)
    fsub %st, %st(0)
    fucompi %st(0), %st
    jnp .l527_27
    fxch %st(3)
    fucompi %st(3), %st
    fstp %st(2)
    fldt -128(%rsp)
    fldt -116(%rsp)
    fxch %st(2)
    fxch %st(3)
    fxch %st(1)
    fxch %st(2)
    jnp .l527_25
.l527_24:
    fstp %st(2)
    fstp %st(2)
    fstp %st(2)
.l527_10:
    fstp %st(0)
.l527_17:
    fldz
    fldz
    fldz
.l527_26:
    fstp %st(2)
    fstp %st(0)
    fstp %st(0)
    addq $136, %rsp
    retq
.l527_27:
    fstp %st(3)
    fstp %st(1)
    fstp %st(2)
    fstp %st(1)
    fstp %st(0)
    fldt -116(%rsp)
    jmp .l527_17
.l527_9:
    fstp %st(0)
    fldt -80(%rsp)
    fldt -128(%rsp)
    jmp .l527_8
.l527_19:
    fld %st(1)
    fsub %st(2), %st
    fldt -128(%rsp)
    fxch %st(1)
    fxch %st(2)
    fxch %st(1)
    jmp .l527_16
    .section .rodata
.l527_20:
    .long 0x7f800000
    .balign 4
.l527_22:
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
    jae .l528_0
    fstp %st(2)
    fldz
    jmp .l528_1
.l528_0:
    movl %eax, %ecx
    fxch %st(2)
.l528_2:
    shrl %ecx
    fmul %st, %st(0)
    testb $2, %al
    fld %st(0)
    fcmove %st(2), %st
    fmulp %st, %st(3)
    cmpl $3, %eax
    movl %ecx, %eax
    ja .l528_2
.l528_1:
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
    jae .l529_0
    testq %r8, %r8
    je .l529_1
    movq %rdi, (%r8)
    movq %rax, 8(%r8)
.l529_1:
    xorl %r10d, %r10d
.l529_2:
    xorl %esi, %esi
.l529_3:
    movq %r10, %rax
    movq %rsi, %rdx
    popq %rbx
    popq %r14
    retq
.l529_0:
    movq %rdx, %r9
    testq %r11, %r11
    je .l529_4
    bsrq %r11, %rbx
    xorq $63, %rbx
    je .l529_5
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
    je .l529_3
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
    jmp .l529_3
.l529_4:
    testq %r9, %r9
    je .l529_6
    testq %rax, %rax
    je .l529_7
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
    je .l529_3
    movl %r11d, %ecx
    shrq %cl, %rdx
    movq %rdx, (%r8)
    movq $0, 8(%r8)
    jmp .l529_3
.l529_5:
    movl $1, %r10d
    testq %r8, %r8
    je .l529_2
    subq %r9, %rdi
    sbbq %r11, %rax
    movq %rdi, (%r8)
    movq %rax, 8(%r8)
    jmp .l529_2
.l529_7:
    xorl %esi, %esi
    movq %rdi, %rax
    xorl %edx, %edx
    divq %r9
    movq %rax, %r10
    testq %r8, %r8
    je .l529_3
    movq %rdx, (%r8)
    movq $0, 8(%r8)
    jmp .l529_2
.l529_6:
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
    je .l536_0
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
    punpckldq .l536_1(%rip), %xmm0
    subpd .l536_2(%rip), %xmm0
    haddpd %xmm0, %xmm0
    movl $64, %edi
    subl %ecx, %edi
    jmp scalbn
.l536_0:
    movq %rdi, %xmm0
    punpckldq .l536_1(%rip), %xmm0
    subpd .l536_2(%rip), %xmm0
    haddpd %xmm0, %xmm0
    retq
    .section .rodata
    .balign 16
.l536_1:
    .long 1127219200, 1160773632, 0, 0
.l536_2:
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
    xorps .l537_0(%rip), %xmm0
    popq %rax
    retq
    .section .rodata
    .balign 16
.l537_0:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

__floatuntisf:
    testq %rsi, %rsi
    je .l538_0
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
    js .l538_1
    cvtsi2ss %rax, %xmm0
    jmp .l538_2
.l538_0:
    testq %rdi, %rdi
    js .l538_3
    cvtsi2ss %rdi, %xmm0
    retq
.l538_1:
    shrq %rsi
    andl $1, %eax
    orq %rsi, %rax
    cvtsi2ss %rax, %xmm0
    addss %xmm0, %xmm0
.l538_2:
    movss %xmm0, 4(%rsp)
    movl $64, %edi
    subl %ecx, %edi
    movsd .l538_4(%rip), %xmm0
    callq scalbn
    cvtsd2ss %xmm0, %xmm0
    mulss 4(%rsp), %xmm0
    addq $8, %rsp
    retq
.l538_3:
    movq %rdi, %rax
    shrq %rax
    andl $1, %edi
    orq %rax, %rdi
    cvtsi2ss %rdi, %xmm0
    addss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 8
.l538_4:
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
    xorps .l539_0(%rip), %xmm0
    popq %rax
    retq
    .section .rodata
    .balign 16
.l539_0:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
    .balign 4

__fixunsdfti:
    ucomisd .l540_0(%rip), %xmm0
    jae .l540_1
    xorl %eax, %eax
    xorl %edx, %edx
    retq
.l540_1:
    movq $-1, %rax
    ucomisd .l540_2(%rip), %xmm0
    movq $-1, %rdx
    jae .l540_3
    movsd .l540_4(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l540_5(%rip), %xmm2
    cvttsd2si %xmm1, %rax
    subsd %xmm2, %xmm1
    cvttsd2si %xmm1, %rcx
    movq %rax, %rdx
    sarq $63, %rdx
    andq %rcx, %rdx
    orq %rax, %rdx
    movq %rdx, %xmm1
    punpckldq .l540_6(%rip), %xmm1
    subpd .l540_7(%rip), %xmm1
    haddpd %xmm1, %xmm1
    mulsd .l540_8(%rip), %xmm1
    addsd %xmm0, %xmm1
    cvttsd2si %xmm1, %rcx
    movq %rcx, %rsi
    sarq $63, %rsi
    subsd %xmm2, %xmm1
    cvttsd2si %xmm1, %rax
    andq %rsi, %rax
    orq %rcx, %rax
.l540_3:
    retq
    .section .rodata
    .balign 8
.l540_0:
    .quad 0x3ff0000000000000
.l540_2:
    .quad 0x47f0000000000000
.l540_4:
    .quad 0x3bf0000000000000
.l540_5:
    .quad 0x43e0000000000000
    .balign 16
.l540_6:
    .long 1127219200, 1160773632, 0, 0
.l540_7:
    .quad 0x4330000000000000, 0x4530000000000000
.l540_8:
    .quad 0xc3f0000000000000
    .balign 4

__fixdfti:
    movapd .l541_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    ucomisd .l541_1(%rip), %xmm1
    jae .l541_2
    ucomisd .l541_3(%rip), %xmm1
    jae .l541_4
    xorl %esi, %esi
    xorl %ecx, %ecx
    jmp .l541_5
.l541_2:
    xorpd %xmm1, %xmm1
    xorl %eax, %eax
    ucomisd %xmm1, %xmm0
    seta %al
    negq %rax
    movabsq $-9223372036854775808, %rdx
    sbbq $0, %rdx
    retq
.l541_4:
    movq $-1, %rsi
    ucomisd .l541_6(%rip), %xmm1
    movq $-1, %rcx
    jae .l541_5
    movsd .l541_7(%rip), %xmm2
    mulsd %xmm1, %xmm2
    movsd .l541_8(%rip), %xmm3
    cvttsd2si %xmm2, %rax
    subsd %xmm3, %xmm2
    cvttsd2si %xmm2, %rdx
    movq %rax, %rcx
    sarq $63, %rcx
    andq %rdx, %rcx
    orq %rax, %rcx
    movq %rcx, %xmm2
    punpckldq .l541_9(%rip), %xmm2
    subpd .l541_10(%rip), %xmm2
    haddpd %xmm2, %xmm2
    mulsd .l541_11(%rip), %xmm2
    addsd %xmm1, %xmm2
    cvttsd2si %xmm2, %rax
    movq %rax, %rdx
    sarq $63, %rdx
    subsd %xmm3, %xmm2
    cvttsd2si %xmm2, %rsi
    andq %rdx, %rsi
    orq %rax, %rsi
.l541_5:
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
.l541_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l541_1:
    .quad 0x47e0000000000000
.l541_3:
    .quad 0x3ff0000000000000
.l541_6:
    .quad 0x47f0000000000000
.l541_7:
    .quad 0x3bf0000000000000
.l541_8:
    .quad 0x43e0000000000000
.l541_9:
    .long 1127219200, 1160773632, 0, 0
.l541_10:
    .quad 0x4330000000000000, 0x4530000000000000
.l541_11:
    .quad 0xc3f0000000000000
    .balign 4

__fixunssfti:
    ucomiss .l542_0(%rip), %xmm0
    jae .l542_1
    xorl %eax, %eax
    xorl %edx, %edx
    retq
.l542_1:
    cvtss2sd %xmm0, %xmm0
    movq $-1, %rax
    ucomisd .l542_2(%rip), %xmm0
    movq $-1, %rdx
    jae .l542_3
    movsd .l542_4(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l542_5(%rip), %xmm2
    cvttsd2si %xmm1, %rax
    subsd %xmm2, %xmm1
    cvttsd2si %xmm1, %rcx
    movq %rax, %rdx
    sarq $63, %rdx
    andq %rcx, %rdx
    orq %rax, %rdx
    movq %rdx, %xmm1
    punpckldq .l542_6(%rip), %xmm1
    subpd .l542_7(%rip), %xmm1
    haddpd %xmm1, %xmm1
    mulsd .l542_8(%rip), %xmm1
    addsd %xmm0, %xmm1
    cvttsd2si %xmm1, %rcx
    movq %rcx, %rsi
    sarq $63, %rsi
    subsd %xmm2, %xmm1
    cvttsd2si %xmm1, %rax
    andq %rsi, %rax
    orq %rcx, %rax
.l542_3:
    retq
    .section .rodata
    .balign 4
.l542_0:
    .long 0x3f800000
    .balign 8
.l542_2:
    .quad 0x47f0000000000000
.l542_4:
    .quad 0x3bf0000000000000
.l542_5:
    .quad 0x43e0000000000000
    .balign 16
.l542_6:
    .long 1127219200, 1160773632, 0, 0
.l542_7:
    .quad 0x4330000000000000, 0x4530000000000000
.l542_8:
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
    jae .l544_0
    fstp %st(0)
    xorl %eax, %eax
    xorl %edx, %edx
    jmp .l544_1
.l544_0:
    movq $-1, %rax
    fldl .l544_2(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    movq $-1, %rdx
    jae .l544_3
    fld %st(0)
    fmuls .l544_4(%rip)
    flds .l544_5(%rip)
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
    fadds .l544_6(,%rax,4)
    fmuls .l544_7(%rip)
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
.l544_1:
    fldz
.l544_3:
    fstp %st(0)
    retq
    .section .rodata
    .balign 8
.l544_2:
    .quad 0x47f0000000000000
    .balign 4
.l544_4:
    .long 0x1f800000
.l544_5:
    .long 0x5f000000
.l544_6:
    .quad 6881500230622117888
.l544_7:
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
    flds .l545_0(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    jae .l545_1
    fld1
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    jae .l545_2
    fstp %st(0)
    xorl %esi, %esi
    xorl %ecx, %ecx
    jmp .l545_3
.l545_1:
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
.l545_2:
    movq $-1, %rsi
    fldl .l545_4(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    movq $-1, %rcx
    jae .l545_5
    fld %st(0)
    fmuls .l545_6(%rip)
    flds .l545_7(%rip)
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
    fadds .l545_8(,%rax,4)
    fmuls .l545_9(%rip)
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
.l545_3:
    fldz
.l545_5:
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
.l545_0:
    .long 0x7f000000
    .balign 8
.l545_4:
    .quad 0x47f0000000000000
.l545_6:
    .long 0x1f800000
.l545_7:
    .long 0x5f000000
.l545_8:
    .quad 6881500230622117888
.l545_9:
    .long 0xdf800000
    .balign 4

__floatuntixf:
    testq %rsi, %rsi
    je .l546_0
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
    ja .l546_1
    jne .l546_2
    movl %esi, %eax
    andl $1, %eax
    je .l546_2
.l546_1:
    movq %rsi, -16(%rsp)
    xorl %eax, %eax
    testq %rsi, %rsi
    sets %al
    fildll -16(%rsp)
    fadds .l546_3(,%rax,4)
    fld1
    faddp %st, %st(1)
    movl $64, %eax
    subl %ecx, %eax
    movl %eax, -32(%rsp)
    fildl -32(%rsp)
    fxch %st(1)
    fscale
    jmp .l546_4
.l546_0:
    movq %rdi, -24(%rsp)
    xorl %eax, %eax
    testq %rdi, %rdi
    sets %al
    fildll -24(%rsp)
    fadds .l546_3(,%rax,4)
    retq
.l546_2:
    movq %rsi, -8(%rsp)
    xorl %eax, %eax
    testq %rsi, %rsi
    sets %al
    fildll -8(%rsp)
    fadds .l546_3(,%rax,4)
    movl $64, %eax
    subl %ecx, %eax
    movl %eax, -28(%rsp)
    fildl -28(%rsp)
    fxch %st(1)
    fscale
.l546_4:
    fstp %st(1)
    retq
    .section .rodata
    .balign 8
.l546_3:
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
.l548_0:
    movl %edx, %ecx
    negb %cl
    movl %edi, %esi
    shrl %cl, %esi
    movl %edx, %ecx
    testl %esi, %esi
    je .l548_1
    xorl %ecx, %ecx
.l548_1:
    shll %cl, %edi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $2, %edx
    movl %ecx, %edx
    jae .l548_0
    retq

__clzdi2:
    movq %rdi, %rdx
    xorl %eax, %eax
    shrq $32, %rdx
    je .l549_0
    movl $16, %esi
.l549_1:
    movl %esi, %ecx
    negb %cl
    movl %edx, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l549_2
    xorl %ecx, %ecx
.l549_2:
    shll %cl, %edx
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $2, %esi
    movl %ecx, %esi
    jae .l549_1
    retq
.l549_0:
    movl $16, %edx
.l549_3:
    movl %edx, %ecx
    negb %cl
    movl %edi, %esi
    shrl %cl, %esi
    movl %edx, %ecx
    testl %esi, %esi
    je .l549_4
    xorl %ecx, %ecx
.l549_4:
    shll %cl, %edi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l549_3
    addl $32, %eax
    retq

__ctzsi2:
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l550_0:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l550_1
    xorl %ecx, %ecx
.l550_1:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l550_0
    movl $31, %eax
    subl %edx, %eax
    retq

__ctzdi2:
    testl %edi, %edi
    je .l551_0
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l551_1:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l551_2
    xorl %ecx, %ecx
.l551_2:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l551_1
    movl $31, %eax
    jmp .l551_3
.l551_0:
    shrq $32, %rdi
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l551_4:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l551_5
    xorl %ecx, %ecx
.l551_5:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l551_4
    movl $63, %eax
.l551_3:
    subl %edx, %eax
    retq

__ffsdi2:
    testq %rdi, %rdi
    je .l552_0
    pushq %rax
    callq __ctzdi2
    incl %eax
    addq $8, %rsp
    retq
.l552_0:
    xorl %eax, %eax
    retq

__ffssi2:
    testl %edi, %edi
    je .l553_0
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l553_1:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l553_2
    xorl %ecx, %ecx
.l553_2:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l553_1
    movl $32, %eax
    subl %edx, %eax
    retq
.l553_0:
    xorl %eax, %eax
    retq

ffs:
    testl %edi, %edi
    je .l554_0
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l554_1:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l554_2
    xorl %ecx, %ecx
.l554_2:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l554_1
    movl $32, %eax
    subl %edx, %eax
    retq
.l554_0:
    xorl %eax, %eax
    retq

ffsll:
    testq %rdi, %rdi
    je .l555_0
    pushq %rax
    callq __ctzdi2
    incl %eax
    addq $8, %rsp
    retq
.l555_0:
    xorl %eax, %eax
    retq

ffsl:
    testq %rdi, %rdi
    je .l556_0
    pushq %rax
    callq __ctzdi2
    incl %eax
    addq $8, %rsp
    retq
.l556_0:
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
    je .l563_0
    cmpl $31, %ecx
    jne .l563_1
    movl %edi, %ecx
    shll $13, %ecx
    xorl %edx, %edx
    testl %edi, %edi
    setne %dl
    shll $22, %edx
    orl %ecx, %edx
    addl %edx, %eax
    addl $2139095040, %eax
    jmp .l563_2
.l563_0:
    cvtsi2ss %edi, %xmm0
    mulss .l563_3(%rip), %xmm0
    testl %eax, %eax
    je .l563_4
    xorps .l563_5(%rip), %xmm0
    retq
.l563_1:
    shll $23, %ecx
    shll $13, %edi
    orl %ecx, %edi
    addl %edi, %eax
    addl $939524096, %eax
.l563_2:
    movd %eax, %xmm0
.l563_4:
    retq
    .section .rodata
    .balign 4
.l563_3:
    .long 0x33800000
    .balign 16
.l563_5:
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
    jne .l564_0
    movl %esi, %ecx
    shll %cl, %eax
    testq %rdi, %rdi
    je .l564_1
    movb $52, %cl
    subb %sil, %cl
    decb %sil
    shrq %cl, %rdi
    btsl %esi, %edi
    jmp .l564_2
.l564_0:
    movl %eax, %r9d
    sarl %r9d
    addl %r9d, %r8d
    addl $-1023, %r8d
    cmpl %eax, %r8d
    jge .l564_3
    addq %rcx, %rdi
    incq %rdi
    testl %r8d, %r8d
    jle .l564_4
    movl $52, %eax
    subl %esi, %eax
    jmp .l564_5
.l564_3:
    movl %esi, %ecx
    shll %cl, %eax
    orl %eax, %edx
    movl %edx, %eax
    retq
.l564_1:
    xorl %edi, %edi
.l564_2:
    orl %edx, %edi
    orl %edi, %eax
    retq
.l564_4:
    addl %esi, %r8d
    movl $53, %ecx
    subl %r8d, %ecx
    cmpl $54, %ecx
    movl $54, %eax
    cmovll %ecx, %eax
    xorl %r8d, %r8d
.l564_5:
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
    ja .l564_6
    sete %al
    movl %edi, %ecx
    andb %al, %cl
    movzbl %cl, %eax
.l564_6:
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
    jp .l572_0
    movsd %xmm0, 8(%rsp)
    fldl 8(%rsp)
    fucomi %st(1), %st
    jne .l572_1
    jnp .l572_2
.l572_1:
    movl %edi, %eax
    andl $1, %eax
    jne .l572_2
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
    jmp .l572_3
.l572_2:
    fstp %st(1)
.l572_0:
    fstp %st(0)
.l572_3:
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
    je .l584_0
    cmpl $32767, %esi
    jl .l584_1
    movabsq $9223090561878065152, %rax
    orq %rax, %rdi
.l584_0:
    xorl %edx, %edx
    movq %rdi, %rcx
    jmp .l584_2
.l584_1:
    testl %esi, %esi
    jle .l584_3
    movl %esi, %r9d
    jmp .l584_4
.l584_3:
    movl $1, %r8d
    subl %esi, %r8d
    movl $128, %ecx
    cmpl %ecx, %r8d
    cmovgel %ecx, %r8d
    xorl %r9d, %r9d
    cmpl $127, %r8d
    jbe .l584_5
    movl $1, %eax
    xorl %edx, %edx
    jmp .l584_4
.l584_5:
    cmpl $-63, %esi
    jg .l584_6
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
    jmp .l584_7
.l584_6:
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
.l584_7:
    movq %rcx, %rax
.l584_4:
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
    ja .l584_8
    cmpl $16384, %eax
    jne .l584_9
    movl %edx, %eax
    andl $1, %eax
    je .l584_9
.l584_8:
    addq $1, %rdx
    adcq $0, %rcx
.l584_9:
    orq %rdi, %rcx
.l584_2:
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
    je .l585_0
    cmpq %rcx, %r8
    je .l585_0
    leaq (%rdi,%rdi), %rbx
    orq %rsi, %rbx
    jne .l585_1
    leaq (%rdx,%rdx), %rcx
    orq %rax, %rcx
    je .l585_2
.l585_1:
    movabsq $-9223372036854775808, %r11
    movabsq $281474976710655, %r10
    movq %rdi, %r14
    shrq $48, %r14
    movq %rdi, %r9
    andl $32767, %r14d
    je .l585_3
    shldq $15, %rsi, %r9
    orq %r11, %r9
    movq %rsi, %r15
    shlq $15, %r15
    jmp .l585_4
.l585_0:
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
    ja .l585_5
    andb %bl, %r11b
    jne .l585_5
    testb %bpl, %bpl
    je .l585_6
    cmpq %rcx, %r10
    sete %r8b
    testq %rax, %rax
    setne %r9b
    cmpq %rcx, %r10
    ja .l585_7
    andb %r9b, %r8b
    je .l585_8
.l585_7:
    btsq $47, %rdx
    movq %rax, -96(%rsp)
    movq %rdx, -88(%rsp)
    movaps -96(%rsp), %xmm0
    jmp .l585_9
.l585_5:
    testb %bpl, %bpl
    je .l585_8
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
    jmp .l585_9
.l585_8:
    btsq $47, %rdi
    movq %rsi, -112(%rsp)
    movq %rdi, -104(%rsp)
    movaps -112(%rsp), %xmm0
    jmp .l585_9
.l585_3:
    andq %r10, %r9
    movq %r9, %rcx
    orq %rsi, %rcx
    je .l585_10
    xorl %r8d, %r8d
    movl $32, %ebp
    testq %r9, %r9
    je .l585_11
    movq %r9, %r14
.l585_12:
    movl %ebp, %ecx
    negb %cl
    movq %r14, %r15
    shrq %cl, %r15
    movl %ebp, %ecx
    testq %r15, %r15
    je .l585_13
    xorl %ecx, %ecx
.l585_13:
    shlq %cl, %r14
    addl %ecx, %r8d
    movl %ebp, %ecx
    shrl %ecx
    cmpl $2, %ebp
    movl %ecx, %ebp
    jae .l585_12
    xorl %ecx, %ecx
    testq %r14, %r14
    sete %cl
    addl %ecx, %r8d
    jne .l585_14
    xorl %r8d, %r8d
    movq %rsi, %r15
    jmp .l585_15
.l585_6:
    cmpq %rcx, %r9
    jne .l585_16
    cmpq %rdx, %rdi
    je .l585_17
    cmpq %rcx, %r8
    jne .l585_17
    movaps .l585_18(%rip), %xmm0
    jmp .l585_9
.l585_2:
    andq %rdi, %rdx
    movq %rdx, -40(%rsp)
    movq $0, -48(%rsp)
    movaps -48(%rsp), %xmm0
    jmp .l585_9
.l585_16:
    movq %rdx, -56(%rsp)
    movq %rax, -64(%rsp)
    movaps -64(%rsp), %xmm0
    jmp .l585_9
.l585_10:
    xorl %r14d, %r14d
    movq %rsi, %r15
    jmp .l585_4
.l585_11:
    movq %rsi, %r14
.l585_19:
    movl %ebp, %ecx
    negb %cl
    movq %r14, %r15
    shrq %cl, %r15
    movl %ebp, %ecx
    testq %r15, %r15
    je .l585_20
    xorl %ecx, %ecx
.l585_20:
    shlq %cl, %r14
    addl %ecx, %r8d
    movl %ebp, %ecx
    shrl %ecx
    cmpl $1, %ebp
    movl %ecx, %ebp
    ja .l585_19
    cmpq $1, %r14
    adcl $64, %r8d
.l585_14:
    cmpl $64, %r8d
    jl .l585_21
    movq %rsi, %r9
    movl %r8d, %ecx
    shlq %cl, %r9
    xorl %r15d, %r15d
    jmp .l585_15
.l585_21:
    movl %r8d, %ecx
    shldq %cl, %rsi, %r9
    movq %rsi, %r15
    shlq %cl, %r15
.l585_15:
    movl $16, %r14d
    subl %r8d, %r14d
.l585_4:
    movq %rdx, %rcx
    shrq $48, %rcx
    andl $32767, %ecx
    je .l585_22
    movq %rdx, %r10
    shldq $15, %rax, %r10
    orq %r11, %r10
    movq %rax, %r12
    shlq $15, %r12
    jmp .l585_23
.l585_22:
    andq %rdx, %r10
    movq %r10, %rcx
    orq %rax, %rcx
    je .l585_24
    xorl %r8d, %r8d
    movl $32, %ebp
    testq %r10, %r10
    je .l585_25
    movq %r10, %r12
.l585_26:
    movl %ebp, %ecx
    negb %cl
    movq %r12, %r13
    shrq %cl, %r13
    movl %ebp, %ecx
    testq %r13, %r13
    je .l585_27
    xorl %ecx, %ecx
.l585_27:
    shlq %cl, %r12
    addl %ecx, %r8d
    movl %ebp, %ecx
    shrl %ecx
    cmpl $2, %ebp
    movl %ecx, %ebp
    jae .l585_26
    xorl %ecx, %ecx
    testq %r12, %r12
    sete %cl
    addl %ecx, %r8d
    jne .l585_28
    xorl %r8d, %r8d
    movq %rax, %r12
    jmp .l585_29
.l585_24:
    xorl %ecx, %ecx
    movq %rax, %r12
    jmp .l585_23
.l585_25:
    movq %rax, %r12
.l585_30:
    movl %ebp, %ecx
    negb %cl
    movq %r12, %r13
    shrq %cl, %r13
    movl %ebp, %ecx
    testq %r13, %r13
    je .l585_31
    xorl %ecx, %ecx
.l585_31:
    shlq %cl, %r12
    addl %ecx, %r8d
    movl %ebp, %ecx
    shrl %ecx
    cmpl $1, %ebp
    movl %ecx, %ebp
    ja .l585_30
    cmpq $1, %r12
    adcl $64, %r8d
.l585_28:
    cmpl $64, %r8d
    jl .l585_32
    movq %rax, %r10
    movl %r8d, %ecx
    shlq %cl, %r10
    xorl %r12d, %r12d
    jmp .l585_29
.l585_32:
    movl %r8d, %ecx
    shldq %cl, %rax, %r10
    movq %rax, %r12
    shlq %cl, %r12
.l585_29:
    movl $16, %ecx
    subl %r8d, %ecx
.l585_23:
    testq %rbx, %rbx
    je .l585_33
    leaq (%rdx,%rdx), %r8
    orq %rax, %r8
    je .l585_34
    andq %r11, %rdi
    andq %r11, %rdx
    cmpl %ecx, %r14d
    jge .l585_35
.l585_36:
    movq %rdx, %rax
    movl %ecx, %esi
    movq %r10, %r11
    movq %r12, %r8
    jmp .l585_37
.l585_33:
    movq %rdx, -24(%rsp)
    movq %rax, -32(%rsp)
    movaps -32(%rsp), %xmm0
    jmp .l585_9
.l585_34:
    movq %rdi, -8(%rsp)
    movq %rsi, -16(%rsp)
    movaps -16(%rsp), %xmm0
    jmp .l585_9
.l585_35:
    jne .l585_38
    xorl %eax, %eax
    cmpq %r12, %r15
    setae %al
    xorl %esi, %esi
    cmpq %r10, %r9
    setae %sil
    cmovel %eax, %esi
    testb %sil, %sil
    je .l585_36
    movq %rdi, %rax
    movl %r14d, %esi
    movq %r9, %r11
    movq %r15, %r8
    movq %r12, %r15
    movq %r10, %r9
    jmp .l585_39
.l585_38:
    movq %rdi, %rax
    movl %r14d, %esi
    movq %r9, %r11
    movq %r15, %r8
    movq %r12, %r15
    movq %r10, %r9
    movl %ecx, %r14d
.l585_39:
    movq %rdx, %rdi
.l585_37:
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
    je .l585_40
    cmpl $128, %ebp
    jl .l585_41
    xorl %ecx, %ecx
    orq %rdx, %r8
    setne %cl
    jmp .l585_42
.l585_41:
    cmpl $64, %ebp
    jl .l585_43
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
.l585_42:
    xorl %edx, %edx
    jmp .l585_44
.l585_17:
    movq %rdi, -72(%rsp)
    movq %rsi, -80(%rsp)
    movaps -80(%rsp), %xmm0
    jmp .l585_9
.l585_43:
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
.l585_44:
    movq %rcx, %r8
.l585_40:
    shrq $2, %r11
    orq %rbx, %r10
    cmpq %rdi, %rax
    jne .l585_45
    addq %r10, %r8
    adcq %r11, %rdx
    jmp .l585_46
.l585_45:
    subq %r8, %r10
    sbbq %rdx, %r11
    movq %r11, %rdx
    movq %r10, %r8
.l585_46:
    movq %r8, %rcx
    orq %rdx, %rcx
    je .l585_47
    addl $2, %esi
    xorl %edi, %edi
    movl $32, %r9d
    testq %rdx, %rdx
    je .l585_48
    movq %rdx, %r10
.l585_49:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l585_50
    xorl %ecx, %ecx
.l585_50:
    shlq %cl, %r10
    addl %ecx, %edi
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l585_49
    cmpq $1, %r10
    adcl $0, %edi
    subl %edi, %esi
    testl %edi, %edi
    jne .l585_51
    jmp .l585_52
.l585_47:
    xorps %xmm0, %xmm0
.l585_9:
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l585_48:
    movq %r8, %r10
.l585_53:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l585_54
    xorl %ecx, %ecx
.l585_54:
    shlq %cl, %r10
    addl %ecx, %edi
    movl %r9d, %ecx
    shrl %ecx
    cmpl $1, %r9d
    movl %ecx, %r9d
    ja .l585_53
    cmpq $1, %r10
    adcl $64, %edi
    subl %edi, %esi
.l585_51:
    cmpl $64, %edi
    jl .l585_55
    movl %edi, %ecx
    shlq %cl, %r8
    movq %r8, %rdx
    xorl %r8d, %r8d
    jmp .l585_52
.l585_55:
    movl %edi, %ecx
    shldq %cl, %r8, %rdx
    shlq %cl, %r8
.l585_52:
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
.l585_18:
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
    je .l588_0
    movq %r9, %rcx
    andq %rax, %rcx
    cmpq %rax, %rcx
    je .l588_0
    leaq (%r11,%r11), %rax
    orq %rdi, %rax
    je .l588_1
    leaq (%r9,%r9), %rax
    orq %r10, %rax
    je .l588_1
    movabsq $281474976710655, %r14
    movq %r11, %rcx
    shrq $48, %rcx
    andl $32767, %ecx
    je .l588_2
    shldq $15, %rdi, %r11
    orq %rdx, %r11
    shlq $15, %rdi
    jmp .l588_3
.l588_0:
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
    ja .l588_4
    andb %cl, %sil
    jne .l588_4
    testb %r8b, %r8b
    je .l588_5
    cmpq %rax, %rdx
    sete %cl
    testq %r10, %r10
    setne %sil
    cmpq %rax, %rdx
    ja .l588_6
    andb %cl, %sil
    je .l588_7
.l588_6:
    btsq $47, %r9
    movq %r10, -48(%rsp)
    movq %r9, -40(%rsp)
    movaps -48(%rsp), %xmm0
    jmp .l588_8
.l588_1:
    movq %r15, -8(%rsp)
    movq $0, -16(%rsp)
    movaps -16(%rsp), %xmm0
    jmp .l588_8
.l588_4:
    testb %r8b, %r8b
    je .l588_7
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
    jmp .l588_8
.l588_7:
    btsq $47, %r11
    movq %rdi, -64(%rsp)
    movq %r11, -56(%rsp)
    movaps -64(%rsp), %xmm0
    jmp .l588_8
.l588_5:
    addq %r11, %r11
    movaps .l588_9(%rip), %xmm0
    orq %rdi, %r11
    je .l588_8
    addq %r9, %r9
    orq %r10, %r9
    je .l588_8
    orq %rax, %r15
    movq %r15, -24(%rsp)
    movq $0, -32(%rsp)
    movaps -32(%rsp), %xmm0
    jmp .l588_8
.l588_2:
    andq %r14, %r11
    movq %r11, %rax
    orq %rdi, %rax
    je .l588_10
    xorl %eax, %eax
    testq %r11, %r11
    je .l588_11
    movl $32, %ebx
    movq %r11, %rsi
.l588_12:
    movl %ebx, %ecx
    negb %cl
    movq %rsi, %r8
    shrq %cl, %r8
    movl %ebx, %ecx
    testq %r8, %r8
    je .l588_13
    xorl %ecx, %ecx
.l588_13:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %ebx, %ecx
    shrl %ecx
    cmpl $2, %ebx
    movl %ecx, %ebx
    jae .l588_12
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %eax
    jne .l588_14
    xorl %eax, %eax
    jmp .l588_15
.l588_10:
    xorl %ecx, %ecx
    jmp .l588_3
.l588_11:
    movl $32, %esi
    movq %rdi, %rbx
.l588_16:
    movl %esi, %ecx
    negb %cl
    movq %rbx, %r8
    shrq %cl, %r8
    movl %esi, %ecx
    testq %r8, %r8
    je .l588_17
    xorl %ecx, %ecx
.l588_17:
    shlq %cl, %rbx
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l588_16
    cmpq $1, %rbx
    adcl $64, %eax
.l588_14:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l588_18
    shlq %cl, %rdi
    movq %rdi, %r11
    xorl %edi, %edi
    jmp .l588_15
.l588_18:
    shldq %cl, %rdi, %r11
    shlq %cl, %rdi
.l588_15:
    movl $16, %ecx
    subl %eax, %ecx
.l588_3:
    movq %r9, %rax
    shrq $48, %rax
    andl $32767, %eax
    movq %r15, -112(%rsp)
    movq %rcx, -120(%rsp)
    je .l588_19
    movq %rax, -128(%rsp)
    shldq $15, %r10, %r9
    orq %rdx, %r9
    shlq $15, %r10
    jmp .l588_20
.l588_19:
    andq %r14, %r9
    movq %r9, %rax
    orq %r10, %rax
    je .l588_21
    xorl %eax, %eax
    testq %r9, %r9
    je .l588_22
    movl $32, %esi
    movq %r9, %rdx
.l588_23:
    movl %esi, %ecx
    negb %cl
    movq %rdx, %r8
    shrq %cl, %r8
    movl %esi, %ecx
    testq %r8, %r8
    je .l588_24
    xorl %ecx, %ecx
.l588_24:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $2, %esi
    movl %ecx, %esi
    jae .l588_23
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l588_25
    xorl %eax, %eax
    jmp .l588_26
.l588_21:
    xorl %eax, %eax
    movq %rax, -128(%rsp)
    jmp .l588_20
.l588_22:
    movl $32, %edx
    movq %r10, %rsi
.l588_27:
    movl %edx, %ecx
    negb %cl
    movq %rsi, %r8
    shrq %cl, %r8
    movl %edx, %ecx
    testq %r8, %r8
    je .l588_28
    xorl %ecx, %ecx
.l588_28:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l588_27
    cmpq $1, %rsi
    adcl $64, %eax
.l588_25:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l588_29
    shlq %cl, %r10
    movq %r10, %r9
    xorl %r10d, %r10d
    jmp .l588_26
.l588_29:
    shldq %cl, %r10, %r9
    shlq %cl, %r10
.l588_26:
    movl $16, %ecx
    subl %eax, %ecx
    movq %rcx, -128(%rsp)
.l588_20:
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
    je .l588_30
    testq %rdx, %rdx
    movq -112(%rsp), %rdi
    je .l588_31
    xorl %r8d, %r8d
    movl $32, %esi
    movq %rdx, %r9
.l588_32:
    movl %esi, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %esi, %ecx
    testq %r10, %r10
    je .l588_33
    xorl %ecx, %ecx
.l588_33:
    shlq %cl, %r9
    addl %ecx, %r8d
    movl %esi, %ecx
    shrl %ecx
    cmpl $2, %esi
    movl %ecx, %esi
    jae .l588_32
    cmpq $1, %r9
    adcl $0, %r8d
    movq -120(%rsp), %rsi
    addl -128(%rsp), %esi
    subl %r8d, %esi
    addl $-16382, %esi
    testl %r8d, %r8d
    jne .l588_34
    jmp .l588_35
.l588_30:
    movq -112(%rsp), %rax
    movq %rax, 8(%rsp)
    movq $0, (%rsp)
    movaps (%rsp), %xmm0
.l588_8:
    addq $56, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l588_31:
    xorl %r8d, %r8d
    movl $32, %esi
    movq %rax, %r9
.l588_36:
    movl %esi, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %esi, %ecx
    testq %r10, %r10
    je .l588_37
    xorl %ecx, %ecx
.l588_37:
    shlq %cl, %r9
    addl %ecx, %r8d
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l588_36
    cmpq $1, %r9
    adcl $64, %r8d
    movq -120(%rsp), %rsi
    addl -128(%rsp), %esi
    subl %r8d, %esi
    addl $-16382, %esi
.l588_34:
    cmpl $64, %r8d
    jl .l588_38
    movl %r8d, %ecx
    shlq %cl, %rax
    movq %rax, %rdx
    xorl %eax, %eax
    jmp .l588_35
.l588_38:
    movl %r8d, %ecx
    shldq %cl, %rax, %rdx
    shlq %cl, %rax
.l588_35:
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
.l588_9:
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
    je .l589_0
    movq %r10, %rsi
    andq %rax, %rsi
    cmpq %rax, %rsi
    je .l589_0
    leaq (%r10,%r10), %rsi
    leaq (%rdx,%rdx), %rcx
    orq %r8, %rcx
    orq %r9, %rsi
    je .l589_1
    testq %rcx, %rcx
    je .l589_2
    movabsq $281474976710655, %rbx
    movq %rdx, %rsi
    shrq $48, %rsi
    andl $32767, %esi
    je .l589_3
    shldq $15, %r8, %rdx
    orq %r11, %rdx
    shlq $15, %r8
    jmp .l589_4
.l589_0:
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
    ja .l589_5
    andb %sil, %bl
    jne .l589_5
    testb %bpl, %bpl
    je .l589_6
    cmpq %rax, %r11
    sete %cl
    testq %r9, %r9
    setne %sil
    cmpq %rax, %r11
    ja .l589_7
    andb %cl, %sil
    je .l589_8
.l589_7:
    btsq $47, %r10
    movq %r9, -96(%rsp)
    movq %r10, -88(%rsp)
    movaps -96(%rsp), %xmm0
    jmp .l589_9
.l589_5:
    testb %bpl, %bpl
    je .l589_8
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
    jmp .l589_9
.l589_8:
    btsq $47, %rdx
    movq %r8, -112(%rsp)
    movq %rdx, -104(%rsp)
    movaps -112(%rsp), %xmm0
    jmp .l589_9
.l589_1:
    testq %rcx, %rcx
    je .l589_10
    orq %rax, %rdi
    movq %rdi, -56(%rsp)
    movq $0, -64(%rsp)
    movaps -64(%rsp), %xmm0
    jmp .l589_9
.l589_6:
    andq %r10, %rdx
    notq %rdx
    testq %rdx, %rax
    jne .l589_11
.l589_10:
    movaps .l589_12(%rip), %xmm0
    jmp .l589_9
.l589_2:
    movq %rdi, -40(%rsp)
    movq $0, -48(%rsp)
    movaps -48(%rsp), %xmm0
    jmp .l589_9
.l589_3:
    andq %rbx, %rdx
    movq %rdx, %rax
    orq %r8, %rax
    je .l589_13
    xorl %eax, %eax
    testq %rdx, %rdx
    je .l589_14
    movl $32, %ebp
    movq %rdx, %rsi
.l589_15:
    movl %ebp, %ecx
    negb %cl
    movq %rsi, %r14
    shrq %cl, %r14
    movl %ebp, %ecx
    testq %r14, %r14
    je .l589_16
    xorl %ecx, %ecx
.l589_16:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %ebp, %ecx
    shrl %ecx
    cmpl $2, %ebp
    movl %ecx, %ebp
    jae .l589_15
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %eax
    jne .l589_17
    xorl %eax, %eax
    jmp .l589_18
.l589_11:
    movq %rdi, %rdx
    orq %rax, %rdx
    cmpq %rax, %rcx
    cmovneq %rdi, %rdx
    movq %rdx, -72(%rsp)
    movq $0, -80(%rsp)
    movaps -80(%rsp), %xmm0
.l589_9:
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    popq %rbp
    retq
.l589_13:
    xorl %esi, %esi
    jmp .l589_4
.l589_14:
    movl $32, %esi
    movq %r8, %r14
.l589_19:
    movl %esi, %ecx
    negb %cl
    movq %r14, %r15
    shrq %cl, %r15
    movl %esi, %ecx
    testq %r15, %r15
    je .l589_20
    xorl %ecx, %ecx
.l589_20:
    shlq %cl, %r14
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l589_19
    cmpq $1, %r14
    adcl $64, %eax
.l589_17:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l589_21
    shlq %cl, %r8
    movq %r8, %rdx
    xorl %r8d, %r8d
    jmp .l589_18
.l589_21:
    shldq %cl, %r8, %rdx
    shlq %cl, %r8
.l589_18:
    movl $16, %esi
    subl %eax, %esi
.l589_4:
    movq %r10, %rcx
    shrq $48, %rcx
    andl $32767, %ecx
    je .l589_22
    shldq $15, %r9, %r10
    orq %r11, %r10
    shlq $15, %r9
    jmp .l589_23
.l589_22:
    andq %rbx, %r10
    movq %r10, %rax
    orq %r9, %rax
    je .l589_24
    xorl %eax, %eax
    testq %r10, %r10
    je .l589_25
    movl $32, %ebx
    movq %r10, %r11
.l589_26:
    movl %ebx, %ecx
    negb %cl
    movq %r11, %r14
    shrq %cl, %r14
    movl %ebx, %ecx
    testq %r14, %r14
    je .l589_27
    xorl %ecx, %ecx
.l589_27:
    shlq %cl, %r11
    addl %ecx, %eax
    movl %ebx, %ecx
    shrl %ecx
    cmpl $2, %ebx
    movl %ecx, %ebx
    jae .l589_26
    xorl %ecx, %ecx
    testq %r11, %r11
    sete %cl
    addl %ecx, %eax
    jne .l589_28
    xorl %eax, %eax
    jmp .l589_29
.l589_24:
    xorl %ecx, %ecx
    jmp .l589_23
.l589_25:
    movl $32, %r11d
    movq %r9, %rbx
.l589_30:
    movl %r11d, %ecx
    negb %cl
    movq %rbx, %r14
    shrq %cl, %r14
    movl %r11d, %ecx
    testq %r14, %r14
    je .l589_31
    xorl %ecx, %ecx
.l589_31:
    shlq %cl, %rbx
    addl %ecx, %eax
    movl %r11d, %ecx
    shrl %ecx
    cmpl $1, %r11d
    movl %ecx, %r11d
    ja .l589_30
    cmpq $1, %rbx
    adcl $64, %eax
.l589_28:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l589_32
    shlq %cl, %r9
    movq %r9, %r10
    xorl %r9d, %r9d
    jmp .l589_29
.l589_32:
    shldq %cl, %r9, %r10
    shlq %cl, %r9
.l589_29:
    movl $16, %ecx
    subl %eax, %ecx
.l589_23:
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
    je .l589_33
    addl $16383, %esi
    jmp .l589_34
.l589_33:
    andq $-2, %rdx
    shrq $63, %rcx
    orq %rdx, %rcx
    addq %r8, %r8
    addl $16382, %esi
    movq %rcx, %rax
.l589_34:
    movl $128, %r10d
    xorl %edx, %edx
    xorl %ecx, %ecx
.l589_35:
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
    jne .l589_36
    subq %r9, %r8
    sbbq %r11, %rax
    cmpq $64, %r10
    jb .l589_37
    addb $-65, %bl
    btsq %rbx, %rdx
    jmp .l589_36
.l589_37:
    btsq %r10, %rcx
.l589_36:
    shldq $1, %r8, %rax
    addq %r8, %r8
    cmpq $12, %r10
    ja .l589_35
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
.l589_12:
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
    ja .l591_0
    andb %sil, %dil
    jne .l591_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l591_0
    andb %r9b, %r10b
    jne .l591_0
    leaq (%rdx,%rdx), %r8
    orq %rcx, %r8
    jne .l591_1
    leaq (%rsi,%rsi), %r8
    orq %rdi, %r8
    je .l591_2
.l591_1:
    xorq %rdx, %rsi
    js .l591_0
    xorq %rdi, %rcx
    xorl %eax, %eax
    orq %rsi, %rcx
    setne %al
.l591_0:
    retq
.l591_2:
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
    ja .l592_0
    andb %sil, %dil
    jne .l592_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l592_0
    andb %r9b, %r10b
    jne .l592_0
    leaq (%rdx,%rdx), %r8
    orq %rcx, %r8
    jne .l592_1
    leaq (%rsi,%rsi), %r8
    orq %rdi, %r8
    je .l592_2
.l592_1:
    xorq %rdx, %rsi
    js .l592_0
    xorq %rdi, %rcx
    xorl %eax, %eax
    orq %rsi, %rcx
    setne %al
.l592_0:
    retq
.l592_2:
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
    ja .l593_0
    andb %sil, %dil
    jne .l593_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l593_0
    andb %r9b, %r10b
    jne .l593_0
    leaq (%rcx,%rcx), %rax
    orq %rdx, %rax
    jne .l593_1
    leaq (%rsi,%rsi), %rax
    orq %rdi, %rax
    je .l593_2
.l593_1:
    movq %rsi, %rax
    xorq %rcx, %rax
    js .l593_3
    cmpq %rdi, %rdx
    jne .l593_4
    cmpq %rsi, %rcx
    jne .l593_4
.l593_2:
    xorl %eax, %eax
    jmp .l593_0
.l593_3:
    xorl %edx, %edx
    testq %rcx, %rcx
    setns %dl
    shlq $33, %rdx
    movabsq $-4294967296, %rax
    addq %rdx, %rax
    jmp .l593_0
.l593_4:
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
.l593_0:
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
    ja .l594_0
    andb %sil, %dil
    jne .l594_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l594_0
    andb %r9b, %r10b
    jne .l594_0
    leaq (%rcx,%rcx), %rax
    orq %rdx, %rax
    jne .l594_1
    leaq (%rsi,%rsi), %rax
    orq %rdi, %rax
    je .l594_2
.l594_1:
    movq %rsi, %rax
    xorq %rcx, %rax
    js .l594_3
    cmpq %rdi, %rdx
    jne .l594_4
    cmpq %rsi, %rcx
    jne .l594_4
.l594_2:
    xorl %eax, %eax
    jmp .l594_0
.l594_3:
    xorl %edx, %edx
    testq %rcx, %rcx
    setns %dl
    shlq $33, %rdx
    movabsq $-4294967296, %rax
    addq %rdx, %rax
    jmp .l594_0
.l594_4:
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
.l594_0:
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
    ja .l595_0
    andb %sil, %dil
    jne .l595_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l595_0
    andb %r9b, %r10b
    jne .l595_0
    leaq (%rcx,%rcx), %r8
    orq %rdx, %r8
    jne .l595_1
    leaq (%rsi,%rsi), %r8
    orq %rdi, %r8
    je .l595_2
.l595_1:
    movq %rsi, %r8
    xorq %rcx, %r8
    js .l595_3
    cmpq %rdi, %rdx
    jne .l595_4
    cmpq %rsi, %rcx
    jne .l595_4
.l595_2:
    xorl %eax, %eax
    jmp .l595_0
.l595_3:
    testq %rcx, %rcx
    movabsq $4294967296, %rcx
    cmovnsq %rcx, %rax
    jmp .l595_0
.l595_4:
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
.l595_0:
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
    ja .l596_0
    andb %sil, %dil
    jne .l596_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l596_0
    andb %r9b, %r10b
    jne .l596_0
    leaq (%rcx,%rcx), %r8
    orq %rdx, %r8
    jne .l596_1
    leaq (%rsi,%rsi), %r8
    orq %rdi, %r8
    je .l596_2
.l596_1:
    movq %rsi, %r8
    xorq %rcx, %r8
    js .l596_3
    cmpq %rdi, %rdx
    jne .l596_4
    cmpq %rsi, %rcx
    jne .l596_4
.l596_2:
    xorl %eax, %eax
    jmp .l596_0
.l596_3:
    testq %rcx, %rcx
    movabsq $4294967296, %rcx
    cmovnsq %rcx, %rax
    jmp .l596_0
.l596_4:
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
.l596_0:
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
    je .l598_0
    cmpl $2047, %ecx
    jne .l598_1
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
.l598_0:
    testq %rdx, %rdx
    je .l598_2
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %r8
.l598_3:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l598_4
    xorl %ecx, %ecx
.l598_4:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l598_3
    cmpq $1, %r8
    adcl $0, %eax
    movl $15372, %esi
    subl %eax, %esi
    testl %eax, %eax
    je .l598_5
    cmpl $63, %eax
    jbe .l598_6
    xorl %edx, %edx
    jmp .l598_5
.l598_1:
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
.l598_2:
    movq %rdi, -16(%rsp)
    movq $0, -24(%rsp)
    movaps -24(%rsp), %xmm0
    retq
.l598_6:
    movl %eax, %ecx
    shlq %cl, %rdx
.l598_5:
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
    je .l599_0
    movzbl %al, %ecx
    cmpl $255, %ecx
    jne .l599_1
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
.l599_0:
    testq %rdx, %rdx
    je .l599_2
    shlq $32, %rdx
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %r8
.l599_3:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l599_4
    xorl %ecx, %ecx
.l599_4:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l599_3
    cmpq $1, %r8
    adcl $0, %eax
    movl $16265, %esi
    subl %eax, %esi
    testl %eax, %eax
    je .l599_5
    cmpl $63, %eax
    jbe .l599_6
    xorl %edx, %edx
    jmp .l599_5
.l599_1:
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
.l599_2:
    movq %rdi, -16(%rsp)
    movq $0, -24(%rsp)
    movaps -24(%rsp), %xmm0
    retq
.l599_6:
    movl %eax, %ecx
    shlq %cl, %rdx
.l599_5:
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
    ja .l600_0
    andb %cl, %dl
    jne .l600_0
    movabsq $9218868437227405312, %r8
    movq %rsi, %rcx
    notq %rcx
    testq %rcx, %rax
    je .l600_1
    movq %rsi, %rdx
    shrq $48, %rdx
    andl $32767, %edx
    je .l600_2
    movq %rsi, %r10
    shldq $15, %r9, %r10
    orq %rdi, %r10
    shlq $15, %r9
    jmp .l600_3
.l600_0:
    shrdq $48, %rsi, %r9
    shrq $12, %r9
    movabsq $9221120237041090560, %r8
    orq %r9, %r8
.l600_1:
    andq %rdi, %rsi
    orq %r8, %rsi
    movq %rsi, %xmm0
    popq %rbx
    retq
.l600_2:
    movabsq $281474976710655, %r10
    andq %rsi, %r10
    movq %r10, %rax
    orq %r9, %rax
    je .l600_4
    xorl %eax, %eax
    testq %r10, %r10
    je .l600_5
    movl $32, %r11d
    movq %r10, %rdx
.l600_6:
    movl %r11d, %ecx
    negb %cl
    movq %rdx, %rbx
    shrq %cl, %rbx
    movl %r11d, %ecx
    testq %rbx, %rbx
    je .l600_7
    xorl %ecx, %ecx
.l600_7:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %r11d, %ecx
    shrl %ecx
    cmpl $2, %r11d
    movl %ecx, %r11d
    jae .l600_6
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l600_8
    xorl %eax, %eax
    jmp .l600_9
.l600_4:
    xorl %eax, %eax
    testq %r9, %r9
    setne %al
    movl $1, %r8d
    orq %rax, %r10
    jne .l600_10
    jmp .l600_11
.l600_5:
    movl $32, %edx
    movq %r9, %r11
.l600_12:
    movl %edx, %ecx
    negb %cl
    movq %r11, %rbx
    shrq %cl, %rbx
    movl %edx, %ecx
    testq %rbx, %rbx
    je .l600_13
    xorl %ecx, %ecx
.l600_13:
    shlq %cl, %r11
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l600_12
    cmpq $1, %r11
    adcl $64, %eax
.l600_8:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l600_14
    shlq %cl, %r9
    movq %r9, %r10
    xorl %r9d, %r9d
    jmp .l600_9
.l600_14:
    shldq %cl, %r9, %r10
    shlq %cl, %r9
.l600_9:
    movl $16, %edx
    subl %eax, %edx
.l600_3:
    xorl %eax, %eax
    testq %r9, %r9
    setne %al
    orq %r10, %rax
    je .l600_11
    cmpl $17406, %edx
    jg .l600_1
    cmpl $15360, %edx
    jg .l600_15
    movl $1, %r8d
    cmpl $15298, %edx
    jl .l600_10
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
.l600_10:
    movq %r8, %rcx
    shrq $11, %rcx
    movq %r8, %rax
    jmp .l600_16
.l600_11:
    xorl %r8d, %r8d
    jmp .l600_1
.l600_15:
    addl $1024, %edx
    shrq $11, %r10
    shlq $52, %rdx
    movabsq $-4503599627370496, %rcx
    addq %r10, %rcx
    addq %rdx, %rcx
.l600_16:
    andl $2047, %eax
    movl $1, %r8d
    cmpq $1024, %rax
    ja .l600_17
    cmpl $1024, %eax
    sete %al
    movl %ecx, %edx
    andb %al, %dl
    movzbl %dl, %r8d
.l600_17:
    addq %rcx, %r8
    jmp .l600_1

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
    ja .l601_0
    andb %cl, %dl
    jne .l601_0
    movq %rsi, %rcx
    notq %rcx
    movl $2139095040, %edi
    testq %rcx, %rax
    je .l601_1
    movq %rsi, %rdx
    shrq $48, %rdx
    andl $32767, %edx
    je .l601_2
    movq %rsi, %rax
    shldq $15, %r8, %rax
    movabsq $9223372036854775807, %r9
    incq %r9
    orq %rax, %r9
    shlq $15, %r8
    jmp .l601_3
.l601_0:
    movq %rsi, %rdi
    shrq $25, %rdi
    andl $4194303, %edi
    orq $2143289344, %rdi
.l601_1:
    shrq $32, %rsi
    andl $-2147483648, %esi
    orl %edi, %esi
    movd %esi, %xmm0
    retq
.l601_2:
    movabsq $281474976710655, %r9
    andq %rsi, %r9
    movq %r9, %rax
    orq %r8, %rax
    je .l601_4
    xorl %eax, %eax
    testq %r9, %r9
    je .l601_5
    movl $32, %r10d
    movq %r9, %rdx
.l601_6:
    movl %r10d, %ecx
    negb %cl
    movq %rdx, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l601_7
    xorl %ecx, %ecx
.l601_7:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l601_6
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l601_8
    xorl %eax, %eax
    jmp .l601_9
.l601_4:
    xorl %eax, %eax
    testq %r8, %r8
    setne %al
    movl $1, %edi
    orq %rax, %r9
    jne .l601_10
    jmp .l601_11
.l601_5:
    movl $32, %edx
    movq %r8, %r10
.l601_12:
    movl %edx, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %edx, %ecx
    testq %r11, %r11
    je .l601_13
    xorl %ecx, %ecx
.l601_13:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l601_12
    cmpq $1, %r10
    adcl $64, %eax
.l601_8:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l601_14
    shlq %cl, %r8
    movq %r8, %r9
    xorl %r8d, %r8d
    jmp .l601_9
.l601_14:
    shldq %cl, %r8, %r9
    shlq %cl, %r8
.l601_9:
    movl $16, %edx
    subl %eax, %edx
.l601_3:
    xorl %eax, %eax
    testq %r8, %r8
    setne %al
    orq %r9, %rax
    je .l601_11
    cmpl $16510, %edx
    jg .l601_1
    cmpl $16256, %edx
    jg .l601_15
    movl $1, %edi
    cmpl $16194, %edx
    jl .l601_10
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
.l601_10:
    movq %rdi, %rcx
    shrq $40, %rcx
    movq %rdi, %rax
    jmp .l601_16
.l601_11:
    xorl %edi, %edi
    jmp .l601_1
.l601_15:
    addl $-16256, %edx
    shrq $40, %r9
    movl %edx, %ecx
    shlq $23, %rcx
    addq %r9, %rcx
    addq $-8388608, %rcx
.l601_16:
    movabsq $549755813888, %rdx
    movabsq $1099511627775, %r8
    andq %rax, %r8
    movl $1, %edi
    cmpq %rdx, %r8
    ja .l601_17
    sete %al
    movl %ecx, %edx
    andb %al, %dl
    movzbl %dl, %edi
.l601_17:
    addq %rcx, %rdi
    jmp .l601_1

__floatunditf:
    testq %rdi, %rdi
    je .l602_0
    movq %rdi, %rdx
    xorl %eax, %eax
    movl $32, %esi
.l602_1:
    movl %esi, %ecx
    negb %cl
    movq %rdi, %r8
    shrq %cl, %r8
    movl %esi, %ecx
    testq %r8, %r8
    je .l602_2
    xorl %ecx, %ecx
.l602_2:
    shlq %cl, %rdi
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l602_1
    cmpq $1, %rdi
    adcl $0, %eax
    movl $16446, %esi
    subl %eax, %esi
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %edi, %edi
    xorl %ecx, %ecx
    jmp __lasm_quad_pack
.l602_0:
    xorps %xmm0, %xmm0
    retq

__floatditf:
    movq %rdi, %rdx
    negq %rdx
    cmovsq %rdi, %rdx
    jae .l603_0
    movabsq $-9223372036854775808, %rax
    andq %rax, %rdi
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %r8
.l603_1:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l603_2
    xorl %ecx, %ecx
.l603_2:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l603_1
    cmpq $1, %r8
    adcl $0, %eax
    movl $16446, %esi
    subl %eax, %esi
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %ecx, %ecx
    jmp __lasm_quad_pack
.l603_0:
    xorps %xmm0, %xmm0
    retq

__floatunsitf:
    testl %edi, %edi
    je .l604_0
    movl %edi, %edx
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %rdi
.l604_1:
    movl %esi, %ecx
    negb %cl
    movq %rdi, %r8
    shrq %cl, %r8
    movl %esi, %ecx
    testq %r8, %r8
    je .l604_2
    xorl %ecx, %ecx
.l604_2:
    shlq %cl, %rdi
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l604_1
    cmpq $1, %rdi
    adcl $0, %eax
    movl $16446, %esi
    subl %eax, %esi
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %edi, %edi
    xorl %ecx, %ecx
    jmp __lasm_quad_pack
.l604_0:
    xorps %xmm0, %xmm0
    retq

__floatsitf:
    movl %edi, %edx
    negl %edx
    cmovsl %edi, %edx
    jae .l605_0
    andl $-2147483648, %edi
    shlq $32, %rdi
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %r8
.l605_1:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l605_2
    xorl %ecx, %ecx
.l605_2:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l605_1
    cmpq $1, %r8
    adcl $0, %eax
    movl $16446, %esi
    subl %eax, %esi
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %ecx, %ecx
    jmp __lasm_quad_pack
.l605_0:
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
    je .l606_0
    shrdq $49, %rsi, %r8
    orq %rdx, %r8
    movq %r8, %rdi
    jmp .l606_1
.l606_0:
    movabsq $281474976710655, %rdi
    andq %rsi, %rdi
    movq %rdi, %rax
    orq %r8, %rax
    je .l606_2
    xorl %eax, %eax
    testq %rdi, %rdi
    je .l606_3
    movl $32, %r10d
    movq %rdi, %r9
.l606_4:
    movl %r10d, %ecx
    negb %cl
    movq %r9, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l606_5
    xorl %ecx, %ecx
.l606_5:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l606_4
    xorl %ecx, %ecx
    testq %r9, %r9
    sete %cl
    addl %ecx, %eax
    jne .l606_6
    xorl %eax, %eax
    jmp .l606_7
.l606_3:
    movl $32, %r9d
    movq %r8, %r10
.l606_8:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l606_9
    xorl %ecx, %ecx
.l606_9:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $1, %r9d
    movl %ecx, %r9d
    ja .l606_8
    cmpq $1, %r10
    adcl $64, %eax
.l606_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l606_10
    shlq %cl, %r8
    movq %r8, %rdi
    jmp .l606_7
.l606_10:
    shldq %cl, %r8, %rdi
.l606_7:
    movl $16, %r9d
    subl %eax, %r9d
.l606_1:
    cmpl $16383, %r9d
    jge .l606_11
.l606_2:
    xorl %eax, %eax
    retq
.l606_11:
    leal -16383(%r9), %eax
    cmpl $31, %eax
    jae .l606_12
    movb $62, %cl
    subb %r9b, %cl
    shrq %cl, %rdi
    movq %rdi, %rax
    negq %rax
    testq %rdx, %rsi
    cmoveq %rdi, %rax
    retq
.l606_12:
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
    je .l607_0
    shrdq $49, %rsi, %r8
    orq %rdx, %r8
    movq %r8, %rdi
    jmp .l607_1
.l607_0:
    movabsq $281474976710655, %rdi
    andq %rsi, %rdi
    movq %rdi, %rax
    orq %r8, %rax
    je .l607_2
    xorl %eax, %eax
    testq %rdi, %rdi
    je .l607_3
    movl $32, %r10d
    movq %rdi, %r9
.l607_4:
    movl %r10d, %ecx
    negb %cl
    movq %r9, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l607_5
    xorl %ecx, %ecx
.l607_5:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l607_4
    xorl %ecx, %ecx
    testq %r9, %r9
    sete %cl
    addl %ecx, %eax
    jne .l607_6
    xorl %eax, %eax
    jmp .l607_7
.l607_3:
    movl $32, %r9d
    movq %r8, %r10
.l607_8:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l607_9
    xorl %ecx, %ecx
.l607_9:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $1, %r9d
    movl %ecx, %r9d
    ja .l607_8
    cmpq $1, %r10
    adcl $64, %eax
.l607_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l607_10
    shlq %cl, %r8
    movq %r8, %rdi
    jmp .l607_7
.l607_10:
    shldq %cl, %r8, %rdi
.l607_7:
    movl $16, %r9d
    subl %eax, %r9d
.l607_1:
    cmpl $16383, %r9d
    jge .l607_11
.l607_2:
    xorl %eax, %eax
    retq
.l607_11:
    leal -16383(%r9), %eax
    cmpl $63, %eax
    jae .l607_12
    movb $62, %cl
    subb %r9b, %cl
    shrq %cl, %rdi
    movq %rdi, %rax
    negq %rax
    testq %rdx, %rsi
    cmoveq %rdi, %rax
    retq
.l607_12:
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
    je .l608_0
    shrdq $49, %rsi, %rdi
    btsq $63, %rdi
    movq %rdi, %rdx
    jmp .l608_1
.l608_0:
    movabsq $281474976710655, %rdx
    andq %rsi, %rdx
    movq %rdx, %rax
    orq %rdi, %rax
    je .l608_2
    xorl %eax, %eax
    testq %rdx, %rdx
    je .l608_3
    movl $32, %r9d
    movq %rdx, %r8
.l608_4:
    movl %r9d, %ecx
    negb %cl
    movq %r8, %r10
    shrq %cl, %r10
    movl %r9d, %ecx
    testq %r10, %r10
    je .l608_5
    xorl %ecx, %ecx
.l608_5:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l608_4
    xorl %ecx, %ecx
    testq %r8, %r8
    sete %cl
    addl %ecx, %eax
    jne .l608_6
    xorl %eax, %eax
    jmp .l608_7
.l608_2:
    xorl %eax, %eax
    retq
.l608_3:
    movl $32, %r8d
    movq %rdi, %r9
.l608_8:
    movl %r8d, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %r8d, %ecx
    testq %r10, %r10
    je .l608_9
    xorl %ecx, %ecx
.l608_9:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r8d, %ecx
    shrl %ecx
    cmpl $1, %r8d
    movl %ecx, %r8d
    ja .l608_8
    cmpq $1, %r9
    adcl $64, %eax
.l608_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l608_10
    shlq %cl, %rdi
    movq %rdi, %rdx
    jmp .l608_7
.l608_10:
    shldq %cl, %rdi, %rdx
.l608_7:
    movl $16, %r8d
    subl %eax, %r8d
.l608_1:
    xorl %eax, %eax
    testq %rsi, %rsi
    js .l608_11
    cmpl $16383, %r8d
    jl .l608_11
    leal -16383(%r8), %ecx
    movl $-1, %eax
    cmpl $31, %ecx
    ja .l608_11
    movb $62, %cl
    subb %r8b, %cl
    shrq %cl, %rdx
    movl %edx, %eax
.l608_11:
    retq

__fixunstfdi:
    movaps %xmm0, -24(%rsp)
    movq -24(%rsp), %rdi
    movq -16(%rsp), %rsi
    movq %rsi, %r8
    shrq $48, %r8
    andl $32767, %r8d
    je .l609_0
    shrdq $49, %rsi, %rdi
    btsq $63, %rdi
    movq %rdi, %rdx
    jmp .l609_1
.l609_0:
    movabsq $281474976710655, %rdx
    andq %rsi, %rdx
    movq %rdx, %rax
    orq %rdi, %rax
    je .l609_2
    xorl %eax, %eax
    testq %rdx, %rdx
    je .l609_3
    movl $32, %r9d
    movq %rdx, %r8
.l609_4:
    movl %r9d, %ecx
    negb %cl
    movq %r8, %r10
    shrq %cl, %r10
    movl %r9d, %ecx
    testq %r10, %r10
    je .l609_5
    xorl %ecx, %ecx
.l609_5:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l609_4
    xorl %ecx, %ecx
    testq %r8, %r8
    sete %cl
    addl %ecx, %eax
    jne .l609_6
    xorl %eax, %eax
    jmp .l609_7
.l609_2:
    xorl %eax, %eax
    retq
.l609_3:
    movl $32, %r8d
    movq %rdi, %r9
.l609_8:
    movl %r8d, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %r8d, %ecx
    testq %r10, %r10
    je .l609_9
    xorl %ecx, %ecx
.l609_9:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r8d, %ecx
    shrl %ecx
    cmpl $1, %r8d
    movl %ecx, %r8d
    ja .l609_8
    cmpq $1, %r9
    adcl $64, %eax
.l609_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l609_10
    shlq %cl, %rdi
    movq %rdi, %rdx
    jmp .l609_7
.l609_10:
    shldq %cl, %rdi, %rdx
.l609_7:
    movl $16, %r8d
    subl %eax, %r8d
.l609_1:
    xorl %eax, %eax
    testq %rsi, %rsi
    js .l609_11
    cmpl $16383, %r8d
    jl .l609_11
    leal -16383(%r8), %ecx
    movq $-1, %rax
    cmpl $63, %ecx
    ja .l609_11
    movb $62, %cl
    subb %r8b, %cl
    shrq %cl, %rdx
    movq %rdx, %rax
.l609_11:
    retq

__floatuntitf:
    movq %rsi, %rcx
    orq %rdi, %rcx
    je .l610_0
    movq %rsi, %rdx
    movq %rdi, %rax
    xorl %edi, %edi
    testq %rsi, %rsi
    je .l610_1
    movl $32, %r8d
    movq %rdx, %rsi
.l610_2:
    movl %r8d, %ecx
    negb %cl
    movq %rsi, %r9
    shrq %cl, %r9
    movl %r8d, %ecx
    testq %r9, %r9
    je .l610_3
    xorl %ecx, %ecx
.l610_3:
    shlq %cl, %rsi
    addl %ecx, %edi
    movl %r8d, %ecx
    shrl %ecx
    cmpl $2, %r8d
    movl %ecx, %r8d
    jae .l610_2
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %edi
    jne .l610_4
    movl $16510, %esi
    jmp .l610_5
.l610_0:
    xorps %xmm0, %xmm0
    retq
.l610_1:
    movl $32, %esi
    movq %rax, %r8
.l610_6:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l610_7
    xorl %ecx, %ecx
.l610_7:
    shlq %cl, %r8
    addl %ecx, %edi
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l610_6
    cmpq $1, %r8
    adcl $64, %edi
.l610_4:
    movl $16510, %esi
    subl %edi, %esi
    cmpl $64, %edi
    jl .l610_8
    movl %edi, %ecx
    shlq %cl, %rax
    movq %rax, %rdx
    xorl %eax, %eax
    jmp .l610_5
.l610_8:
    movl %edi, %ecx
    shldq %cl, %rax, %rdx
    shlq %cl, %rax
.l610_5:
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
    je .l611_0
    xorl %r8d, %r8d
    testq %rdx, %rdx
    je .l611_1
    movl $32, %r9d
    movq %rdx, %rsi
.l611_2:
    movl %r9d, %ecx
    negb %cl
    movq %rsi, %r10
    shrq %cl, %r10
    movl %r9d, %ecx
    testq %r10, %r10
    je .l611_3
    xorl %ecx, %ecx
.l611_3:
    shlq %cl, %rsi
    addl %ecx, %r8d
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l611_2
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %r8d
    jne .l611_4
    movl $16510, %esi
    jmp .l611_5
.l611_0:
    movq %rdi, -16(%rsp)
    movq $0, -24(%rsp)
    movaps -24(%rsp), %xmm0
    retq
.l611_1:
    movl $32, %esi
    movq %rax, %r9
.l611_6:
    movl %esi, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %esi, %ecx
    testq %r10, %r10
    je .l611_7
    xorl %ecx, %ecx
.l611_7:
    shlq %cl, %r9
    addl %ecx, %r8d
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l611_6
    cmpq $1, %r9
    adcl $64, %r8d
.l611_4:
    movl $16510, %esi
    subl %r8d, %esi
    cmpl $64, %r8d
    jl .l611_8
    movl %r8d, %ecx
    shlq %cl, %rax
    movq %rax, %rdx
    xorl %eax, %eax
    jmp .l611_5
.l611_8:
    movl %r8d, %ecx
    shldq %cl, %rax, %rdx
    shlq %cl, %rax
.l611_5:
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
    je .l612_0
    movq %rdi, %r9
    shldq $15, %r8, %r9
    orq %rsi, %r9
    shlq $15, %r8
    jmp .l612_1
.l612_0:
    movabsq $281474976710655, %r9
    andq %rdi, %r9
    movq %r9, %rax
    orq %r8, %rax
    je .l612_2
    xorl %eax, %eax
    testq %r9, %r9
    je .l612_3
    movl $32, %r10d
    movq %r9, %rdx
.l612_4:
    movl %r10d, %ecx
    negb %cl
    movq %rdx, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l612_5
    xorl %ecx, %ecx
.l612_5:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l612_4
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l612_6
    xorl %eax, %eax
    jmp .l612_7
.l612_3:
    movl $32, %edx
    movq %r8, %r10
.l612_8:
    movl %edx, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %edx, %ecx
    testq %r11, %r11
    je .l612_9
    xorl %ecx, %ecx
.l612_9:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l612_8
    cmpq $1, %r10
    adcl $64, %eax
.l612_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l612_10
    shlq %cl, %r8
    movq %r8, %r9
    xorl %r8d, %r8d
    jmp .l612_7
.l612_10:
    shldq %cl, %r8, %r9
    shlq %cl, %r8
.l612_7:
    movl $16, %edx
    subl %eax, %edx
.l612_1:
    cmpl $16383, %edx
    jge .l612_11
.l612_2:
    xorl %eax, %eax
    xorl %edx, %edx
    retq
.l612_11:
    leal -16383(%rdx), %eax
    cmpl $127, %eax
    jae .l612_12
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
.l612_12:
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
    je .l613_0
    movq %rdx, %rdi
    shldq $15, %rsi, %rdi
    btsq $63, %rdi
    shlq $15, %rsi
    jmp .l613_1
.l613_0:
    movabsq $281474976710655, %rdi
    andq %rdx, %rdi
    movq %rdi, %rax
    orq %rsi, %rax
    je .l613_2
    xorl %eax, %eax
    testq %rdi, %rdi
    je .l613_3
    movl $32, %r9d
    movq %rdi, %r8
.l613_4:
    movl %r9d, %ecx
    negb %cl
    movq %r8, %r10
    shrq %cl, %r10
    movl %r9d, %ecx
    testq %r10, %r10
    je .l613_5
    xorl %ecx, %ecx
.l613_5:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l613_4
    xorl %ecx, %ecx
    testq %r8, %r8
    sete %cl
    addl %ecx, %eax
    jne .l613_6
    xorl %eax, %eax
    jmp .l613_7
.l613_2:
    xorl %eax, %eax
    jmp .l613_8
.l613_3:
    movl $32, %r8d
    movq %rsi, %r9
.l613_9:
    movl %r8d, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %r8d, %ecx
    testq %r10, %r10
    je .l613_10
    xorl %ecx, %ecx
.l613_10:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r8d, %ecx
    shrl %ecx
    cmpl $1, %r8d
    movl %ecx, %r8d
    ja .l613_9
    cmpq $1, %r9
    adcl $64, %eax
.l613_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l613_11
    shlq %cl, %rsi
    movq %rsi, %rdi
    xorl %esi, %esi
    jmp .l613_7
.l613_11:
    shldq %cl, %rsi, %rdi
    shlq %cl, %rsi
.l613_7:
    movl $16, %r8d
    subl %eax, %r8d
.l613_1:
    xorl %eax, %eax
    testq %rdx, %rdx
    js .l613_8
    movl $0, %edx
    cmpl $16383, %r8d
    jl .l613_12
    leal -16383(%r8), %ecx
    movq $-1, %rax
    movq $-1, %rdx
    cmpl $127, %ecx
    ja .l613_12
    movb $126, %cl
    subb %r8b, %cl
    shrdq %cl, %rdi, %rsi
    shrq %cl, %rdi
    xorl %edx, %edx
    testb $64, %cl
    cmovneq %rdi, %rsi
    cmoveq %rdi, %rdx
    movq %rsi, %rax
.l613_12:
    retq
.l613_8:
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
    jne .l614_0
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
.l614_0:
    cmpl $1, %esi
    adcl $0, %esi
    testq %rdx, %rdx
    je .l614_1
    xorl %eax, %eax
    movl $32, %r8d
    movq %rdx, %r9
.l614_2:
    movl %r8d, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %r8d, %ecx
    testq %r10, %r10
    je .l614_3
    xorl %ecx, %ecx
.l614_3:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r8d, %ecx
    shrl %ecx
    cmpl $1, %r8d
    movl %ecx, %r8d
    ja .l614_2
    cmpq $1, %r9
    adcl $0, %eax
    subl %eax, %esi
    testl %eax, %eax
    je .l614_4
    cmpl $63, %eax
    jbe .l614_5
    xorl %edx, %edx
    jmp .l614_4
.l614_1:
    movq %rdi, -16(%rsp)
    movq $0, -24(%rsp)
    movaps -24(%rsp), %xmm0
    retq
.l614_5:
    movl %eax, %ecx
    shlq %cl, %rdx
.l614_4:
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
    jne .l615_0
    leaq -1(%rdx), %r10
    andq %rsi, %r10
    cmpq %rax, %r10
    sete %cl
    testq %r8, %r8
    setne %dil
    cmpq %rax, %r10
    ja .l615_1
    andb %cl, %dil
    je .l615_2
.l615_1:
    shldq $15, %r8, %rsi
    movabsq $-4611686018427387904, %rdx
    orq %rsi, %rdx
    jmp .l615_2
.l615_0:
    movl %r9d, %edi
    andl $32768, %edi
    andl $32767, %r9d
    je .l615_3
    shldq $15, %r8, %rsi
    orq %rdx, %rsi
    shlq $15, %r8
    jmp .l615_4
.l615_3:
    movabsq $281474976710655, %rax
    andq %rax, %rsi
    movq %rsi, %rax
    orq %r8, %rax
    je .l615_5
    xorl %eax, %eax
    testq %rsi, %rsi
    je .l615_6
    movl $32, %r10d
    movq %rsi, %r9
.l615_7:
    movl %r10d, %ecx
    negb %cl
    movq %r9, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l615_8
    xorl %ecx, %ecx
.l615_8:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l615_7
    xorl %ecx, %ecx
    testq %r9, %r9
    sete %cl
    addl %ecx, %eax
    jne .l615_9
    movl $16, %r9d
    jmp .l615_4
.l615_5:
    movl $1, %eax
.l615_10:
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
.l615_11:
    movq %rax, %r8
.l615_4:
    cmpq %rdx, %r8
    ja .l615_12
    jne .l615_13
    movl %esi, %eax
    andl $1, %eax
    je .l615_13
.l615_12:
    incq %rsi
    jne .l615_13
    incl %r9d
    movq %rdx, %rsi
    jmp .l615_14
.l615_13:
    testl %r9d, %r9d
    jne .l615_14
    movw $1, %ax
    testq %rsi, %rsi
    js .l615_15
    jmp .l615_14
.l615_6:
    movl $32, %r9d
    movq %r8, %r10
.l615_16:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l615_17
    xorl %ecx, %ecx
.l615_17:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $1, %r9d
    movl %ecx, %r9d
    ja .l615_16
    cmpq $1, %r10
    adcl $64, %eax
.l615_9:
    cmpl $64, %eax
    jl .l615_18
    movq %r8, %rsi
    movl %eax, %ecx
    shlq %cl, %rsi
    movl $16, %r9d
    subl %eax, %r9d
    xorl %r8d, %r8d
    jmp .l615_19
.l615_18:
    movl %eax, %ecx
    shldq %cl, %r8, %rsi
    shlq %cl, %r8
    leal -16(%rax), %r9d
    negl %r9d
    cmpl $16, %eax
    jl .l615_4
.l615_19:
    movl $1, %eax
    subl %r9d, %eax
    movl $128, %ecx
    cmpl %ecx, %eax
    cmovgel %ecx, %eax
    cmpl $127, %eax
    jbe .l615_20
    xorl %esi, %esi
    xorl %r9d, %r9d
.l615_14:
    movl $32767, %eax
    cmpl %eax, %r9d
    cmovaeq %rdx, %rsi
    cmovael %eax, %r9d
    movl %r9d, %eax
.l615_15:
    orl %edi, %eax
    movzwl %ax, %r9d
    movq %rsi, %rdx
.l615_2:
    movq %rdx, -40(%rsp)
    movw %r9w, -32(%rsp)
    fldt -40(%rsp)
    retq
.l615_20:
    cmpl $-63, %r9d
    jg .l615_10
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
    jmp .l615_11

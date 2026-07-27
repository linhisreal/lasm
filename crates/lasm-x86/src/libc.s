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
    movq %rcx, %r9
    movq %rdx, %r10
    movq %rsi, %r8
    movq %rdi, %rbx
    imulq %rsi, %r10
    xorl %ecx, %ecx
.l101_0:
    movq %rcx, %r14
    movq %r10, %rdx
    subq %rcx, %rdx
    jbe .l101_1
    leaq (%rbx,%r14), %rsi
    movl $1, %eax
    movq %r9, %rdi
    syscall
    leaq (%rax,%r14), %rcx
    testq %rax, %rax
    jg .l101_0
.l101_1:
    testq %r8, %r8
    je .l101_2
    movq %r14, %rax
    xorl %edx, %edx
    divq %r8
    jmp .l101_3
.l101_2:
    xorl %eax, %eax
.l101_3:
    popq %rbx
    popq %r14
    retq

fputc:
    movq %rsi, %r8
    leaq -1(%rsp), %rsi
    movb %dil, (%rsi)
    movb $1, %cl
    movl $1, %edx
.l102_0:
    movl %ecx, %r9d
    testb $1, %cl
    je .l102_1
    movl $1, %eax
    movq %r8, %rdi
    syscall
    xorl %ecx, %ecx
    testq %rax, %rax
    jg .l102_0
.l102_1:
    movzbl -1(%rsp), %ecx
    testb $1, %r9b
    movl $-1, %eax
    cmovel %ecx, %eax
    retq

putc:
    movq %rsi, %r8
    leaq -1(%rsp), %rsi
    movb %dil, (%rsi)
    movb $1, %cl
    movl $1, %edx
.l103_0:
    movl %ecx, %r9d
    testb $1, %cl
    je .l103_1
    movl $1, %eax
    movq %r8, %rdi
    syscall
    xorl %ecx, %ecx
    testq %rax, %rax
    jg .l103_0
.l103_1:
    movzbl -1(%rsp), %ecx
    testb $1, %r9b
    movl $-1, %eax
    cmovel %ecx, %eax
    retq

putchar:
    leaq -1(%rsp), %rsi
    movb %dil, (%rsi)
    movb $1, %cl
    movl $1, %edi
    movl $1, %edx
.l104_0:
    movl %ecx, %r8d
    testb $1, %cl
    je .l104_1
    movl $1, %eax
    syscall
    xorl %ecx, %ecx
    testq %rax, %rax
    jg .l104_0
.l104_1:
    movzbl -1(%rsp), %ecx
    testb $1, %r8b
    movl $-1, %eax
    cmovel %ecx, %eax
    retq

fputs:
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rsi, %rbx
    movq %rdi, %r14
    callq strlen
    movq %rax, %r8
    xorl %ecx, %ecx
.l105_0:
    movq %rcx, %r9
    movq %r8, %rdx
    subq %rcx, %rdx
    jbe .l105_1
    leaq (%r14,%r9), %rsi
    movl $1, %eax
    movq %rbx, %rdi
    syscall
    leaq (%rax,%r9), %rcx
    testq %rax, %rax
    jg .l105_0
.l105_1:
    xorl %eax, %eax
    cmpq %r9, %r8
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
    movq %rdi, %r14
    addq %rdx, 24(%rdi)
    movq %rsi, %r8
    movq 8(%rdi), %rdi
    testq %rdi, %rdi
    je .l107_0
    movq 16(%r14), %rax
    cmpq %rbx, %rax
    cmovbq %rax, %rbx
    movq %r8, %rsi
    movq %rbx, %rdx
    callq memcpy
    addq %rbx, 8(%r14)
    subq %rbx, 16(%r14)
    jmp .l107_1
.l107_0:
    movq 32(%r14), %r9
    leaq (%r9,%rbx), %rax
    cmpq $257, %rax
    jb .l107_2
    leaq 40(%r14), %r10
    movq (%r14), %rdi
    xorl %r15d, %r15d
.l107_3:
    movq %r9, %rdx
    subq %r15, %rdx
    jbe .l107_4
    leaq (%r10,%r15), %rsi
    movl $1, %eax
    syscall
    addq %rax, %r15
    testq %rax, %rax
    jg .l107_3
.l107_4:
    movq $0, 32(%r14)
    xorl %r9d, %r9d
.l107_2:
    cmpq $257, %rbx
    jb .l107_5
    movq (%r14), %rdi
    xorl %r9d, %r9d
.l107_6:
    movq %rbx, %rdx
    subq %r9, %rdx
    jbe .l107_1
    leaq (%r8,%r9), %rsi
    movl $1, %eax
    syscall
    addq %rax, %r9
    testq %rax, %rax
    jg .l107_6
    jmp .l107_1
.l107_5:
    leaq (%r14,%r9), %rdi
    addq $40, %rdi
    movq %r8, %rsi
    movq %rbx, %rdx
    callq memcpy
    addq %rbx, 32(%r14)
.l107_1:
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
    pushq %r15
    pushq %r14
    pushq %rbx
    subq $304, %rsp
    movq %rdi, %rbx
    leaq 16(%rsp), %r14
    xorl %r15d, %r15d
    movl $288, %edx
    movq %r14, %rdi
    xorl %esi, %esi
    callq memset@PLT
    movq $1, -8(%r14)
    movq %rbx, %rdi
    callq strlen
    leaq 8(%rsp), %r14
    movq %r14, %rdi
    movq %rbx, %rsi
    movq %rax, %rdx
    callq __lasm_put
    movl $.l109_0, %esi
    movl $1, %edx
    movq %r14, %rdi
    callq __lasm_put
    leaq 48(%rsp), %r8
    movq -40(%r8), %rdi
    movq -8(%r8), %r9
.l109_1:
    movq %r9, %rdx
    subq %r15, %rdx
    jbe .l109_2
    leaq (%r8,%r15), %rsi
    movl $1, %eax
    syscall
    addq %rax, %r15
    testq %rax, %rax
    jg .l109_1
.l109_2:
    movl 32(%rsp), %eax
    addq $304, %rsp
    popq %rbx
    popq %r14
    popq %r15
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
    subq $40, %rsp
    movq %r9, 32(%rsp)
    movq %r8, %r15
    movq %rcx, %rbp
    movq %rdx, %r13
    movl %esi, 12(%rsp)
    movq %rdi, %r14
    movq 96(%rsp), %r12
    movq %rcx, %rdi
    callq strlen
    movq %rax, %rbx
    movq %r15, 16(%rsp)
    addq %r15, %rax
    movq %r12, 24(%rsp)
    addq %r12, %rax
    subq %rax, %r13
    testb $1, 12(%rsp)
    jne .l110_0
    movq %r14, %rdi
    movl $32, %esi
    movq %r13, %rdx
    callq __lasm_repeat
    movq %r14, %rdi
    movq %rbp, %rsi
    movq %rbx, %rdx
    callq __lasm_put
    movq %r14, %rdi
    movl $48, %esi
    movq 16(%rsp), %rdx
    callq __lasm_repeat
    movq %r14, %rdi
    movq 32(%rsp), %rsi
    movq 24(%rsp), %rdx
    addq $40, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    jmp __lasm_put
.l110_0:
    movq %r14, %rdi
    movq %rbp, %rsi
    movq %rbx, %rdx
    callq __lasm_put
    movq %r14, %rdi
    movl $48, %esi
    movq 16(%rsp), %rdx
    callq __lasm_repeat
    movq %r14, %rdi
    movq 32(%rsp), %rsi
    movq 24(%rsp), %rdx
    callq __lasm_put
    movq %r14, %rdi
    movl $32, %esi
    movq %r13, %rdx
    addq $40, %rsp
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
.l114_0:
    leaq 2(%r12), %r15
    movl $1, %r13d
    subq %r12, %r13
    movq %r12, %r14
.l114_1:
    movzbl (%r14), %eax
    testl %eax, %eax
    je .l114_2
    cmpl $37, %eax
    je .l114_2
    incq %r14
    incq %r15
    decq %r13
    jmp .l114_1
.l114_2:
    movq %r14, %rdx
    subq %r12, %rdx
    movq 24(%rsp), %rdi
    movq %r12, %rsi
    callq __lasm_put
    cmpb $0, (%r14)
    je .l114_3
    xorl %ebp, %ebp
    movq 136(%rsp), %r10
.l114_4:
    movb -1(%r15), %sil
    movzbl %sil, %eax
    cmpl $42, %eax
    jle .l114_5
    cmpl $48, %eax
    je .l114_6
    movl $1, %ecx
    cmpl $45, %eax
    je .l114_7
    cmpl $43, %eax
    jne .l114_8
    movl $2, %ecx
    jmp .l114_7
.l114_5:
    cmpl $32, %eax
    je .l114_9
    cmpl $35, %eax
    jne .l114_10
    movl $8, %ecx
    jmp .l114_7
.l114_9:
    movl $4, %ecx
    jmp .l114_7
.l114_6:
    movl $16, %ecx
.l114_7:
    orl %ecx, %ebp
    incq %r15
    jmp .l114_4
.l114_10:
    cmpl $42, %eax
    jne .l114_8
    movl (%r10), %ecx
    cmpq $40, %rcx
    ja .l114_11
    movq %rcx, %rax
    addq 16(%r10), %rax
    addl $8, %ecx
    movl %ecx, (%r10)
    jmp .l114_12
.l114_8:
    decq %r15
    xorl %r11d, %r11d
    jmp .l114_13
.l114_11:
    movq 8(%r10), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%r10)
.l114_12:
    movl (%rax), %eax
    movl %eax, %r11d
    negl %r11d
    cmovsl %eax, %r11d
    shrl $31, %eax
    orl %eax, %ebp
    movb (%r15), %sil
.l114_13:
    movsbl %sil, %eax
    addl $-48, %eax
    cmpl $9, %eax
    ja .l114_14
.l114_15:
    leaq (%r11,%r11,4), %rax
    movsbq %sil, %rcx
    leaq (%rcx,%rax,2), %r11
    addq $-48, %r11
    movsbl 1(%r15), %esi
    incq %r15
    movl %esi, %eax
    addl $-48, %eax
    cmpl $10, %eax
    jb .l114_15
.l114_14:
    movq $-1, %r9
    cmpb $46, %sil
    jne .l114_16
    movb 1(%r15), %sil
    cmpb $42, %sil
    jne .l114_17
    movl (%r10), %ecx
    cmpq $40, %rcx
    ja .l114_18
    movq %rcx, %rax
    addq 16(%r10), %rax
    addl $8, %ecx
    movl %ecx, (%r10)
    jmp .l114_19
.l114_17:
    incq %r15
    xorl %r9d, %r9d
    jmp .l114_20
.l114_18:
    movq 8(%r10), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%r10)
.l114_19:
    movslq (%rax), %r9
    movb 2(%r15), %sil
    addq $2, %r15
.l114_20:
    movsbl %sil, %eax
    addl $-48, %eax
    cmpl $9, %eax
    ja .l114_16
.l114_21:
    leaq (%r9,%r9,4), %rax
    movsbq %sil, %rcx
    leaq (%rcx,%rax,2), %r9
    addq $-48, %r9
    movsbl 1(%r15), %esi
    incq %r15
    movl %esi, %eax
    addl $-48, %eax
    cmpl $10, %eax
    jb .l114_21
.l114_16:
    leaq 1(%r15), %r12
    addq %r15, %r13
    movl $4, %ecx
.l114_22:
    movzbl %sil, %eax
    leal -76(%rax), %edi
    cmpl $46, %edi
    ja .l114_23
    movl $8, %edx
    btq %rdi, %rbx
    jae .l114_24
.l114_25:
    movb (%r12), %sil
    incq %r12
    incq %r13
    movl %edx, %ecx
    jmp .l114_22
.l114_24:
    testq %rdi, %rdi
    je .l114_26
    cmpq $28, %rdi
    jne .l114_23
    movl %ecx, %edx
    shrl $31, %edx
    addl %ecx, %edx
    sarl %edx
    jmp .l114_25
.l114_26:
    movl $16, %edx
    jmp .l114_25
.l114_23:
    movb $0, 22(%rsp)
    movw $0, 20(%rsp)
    addl $-65, %eax
    cmpl $6, %eax
    ja .l114_27
    movl $113, %edx
    btl %eax, %edx
    jae .l114_27
    orl $32, %ebp
    addb $32, %sil
.l114_27:
    movsbl %sil, %edx
    movzbl %dl, %edi
    cmpl $104, %edi
    jg .l114_28
    cmpl $98, %edi
    jle .l114_29
    leal -101(%rdi), %eax
    cmpl $3, %eax
    jb .l114_30
    cmpl $99, %edi
    je .l114_31
    cmpl $100, %edi
    je .l114_32
    jmp .l114_33
.l114_28:
    leal -105(%rdi), %eax
    cmpl $15, %eax
    ja .l114_33
    movl $37057, %r8d
    btl %eax, %r8d
    jae .l114_34
.l114_32:
    cmpb $112, %sil
    jne .l114_35
    movl (%r10), %edi
    cmpq $40, %rdi
    ja .l114_36
    movq %rdi, %rax
    addq 16(%r10), %rax
    addl $8, %edi
    movl %edi, (%r10)
    jmp .l114_37
.l114_29:
    cmpl $96, %edi
    jg .l114_38
    cmpl $37, %edi
    je .l114_39
    cmpl $88, %edi
    je .l114_32
    testl %edi, %edi
    jne .l114_33
    jmp .l114_3
.l114_35:
    movq %r11, 32(%rsp)
    movl (%r10), %eax
    cmpl $8, %ecx
    movl $3435973837, %r11d
    movabsq $-3689348814741910323, %r14
    jl .l114_40
    cmpl $40, %eax
    ja .l114_41
    movq %rax, %r8
    addq 16(%r10), %r8
    addl $8, %eax
    movl %eax, (%r10)
    jmp .l114_42
.l114_34:
    cmpl $5, %eax
    je .l114_43
    cmpl $10, %eax
    jne .l114_33
    movl (%r10), %ecx
    cmpq $40, %rcx
    ja .l114_44
    movq %rcx, %rax
    addq 16(%r10), %rax
    addl $8, %ecx
    movl %ecx, (%r10)
    jmp .l114_45
.l114_38:
    cmpl $97, %edi
    je .l114_30
    cmpl $98, %edi
    je .l114_32
.l114_33:
    movq 24(%rsp), %rdi
    movq %r14, %rsi
    movq %r13, %rdx
    callq __lasm_put
    jmp .l114_0
.l114_30:
    cmpl $16, %ecx
    jne .l114_46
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
    jne .l114_47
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
.l114_47:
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
.l114_48:
    movl 112(%rsp,%rax,4), %ecx
    movl %ecx, 48(%rsp,%rax,4)
    incq %rax
    cmpq $4, %rax
    jne .l114_48
    movl 72(%rsp), %ecx
    jmp .l114_49
.l114_36:
    movq 8(%r10), %rax
    leaq 8(%rax), %rdi
    movq %rdi, 8(%r10)
.l114_37:
    movq (%rax), %rax
    testq %rax, %rax
    je .l114_50
    movq %r11, 32(%rsp)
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
    jmp .l114_51
.l114_40:
    cmpl $40, %eax
    ja .l114_52
    movq %rax, %r8
    addq 16(%r10), %r8
    addl $8, %eax
    movl %eax, (%r10)
    jmp .l114_53
.l114_46:
    movl 4(%r10), %ecx
    movq %r11, %r14
    cmpq $160, %rcx
    ja .l114_54
    movq %rcx, %rax
    addq 16(%r10), %rax
    addl $16, %ecx
    movl %ecx, 4(%r10)
    jmp .l114_55
.l114_50:
    movq $5, (%rsp)
    movl $.l114_56, %ecx
    movl $.l114_57, %r9d
    movq 24(%rsp), %rdi
    movl %ebp, %esi
    movq %r11, %rdx
    xorl %r8d, %r8d
    callq __lasm_field
    jmp .l114_0
.l114_41:
    movq 8(%r10), %r8
    leaq 8(%r8), %rax
    movq %rax, 8(%r10)
.l114_42:
    movq (%r8), %rax
    jmp .l114_58
.l114_52:
    movq 8(%r10), %r8
    leaq 8(%r8), %rax
    movq %rax, 8(%r10)
.l114_53:
    movl (%r8), %eax
.l114_58:
    cmpb $105, %sil
    je .l114_59
    cmpl $100, %edi
    jne .l114_60
.l114_59:
    cmpl $7, %ecx
    jg .l114_61
    cmpl $4, %ecx
    je .l114_62
    cmpl $2, %ecx
    movswl %ax, %ecx
    movsbl %al, %eax
    cmovel %ecx, %eax
.l114_62:
    cltq
.l114_61:
    movq %rax, %rdi
    negq %rdi
    cmovsq %rax, %rdi
    testq %rax, %rax
    js .l114_63
    movl %ebp, %ecx
    andl $6, %ecx
    je .l114_51
.l114_63:
    testb $2, %bpl
    movl $43, %ecx
    movl $32, %r8d
    cmovel %r8d, %ecx
    testq %rax, %rax
    movl $45, %eax
    cmovsl %eax, %ecx
    movb %cl, 20(%rsp)
    jmp .l114_51
.l114_60:
    cmpl $2, %ecx
    movl $255, %r8d
    movl $65535, %r10d
    cmoveq %r10, %r8
    cmpl $4, %ecx
    movq $-1, %rcx
    cmovgeq %rcx, %r8
    andq %r8, %rax
    cmpb $98, %sil
    je .l114_64
    cmpl $111, %edi
    jne .l114_65
    movl $3, %ecx
    movb $1, %r10b
    jmp .l114_66
.l114_31:
    movl (%r10), %ecx
    cmpq $40, %rcx
    ja .l114_67
    movq %rcx, %rax
    addq 16(%r10), %rax
    addl $8, %ecx
    movl %ecx, (%r10)
    jmp .l114_68
.l114_39:
    movl $.l114_69, %esi
    movl $1, %edx
    movq 24(%rsp), %rdi
    callq __lasm_put
    jmp .l114_0
.l114_43:
    movl (%r10), %edx
    cmpq $40, %rdx
    ja .l114_70
    movq %rdx, %rax
    addq 16(%r10), %rax
    addl $8, %edx
    movl %edx, (%r10)
    jmp .l114_71
.l114_54:
    movq 8(%r10), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%r10)
.l114_55:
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
    movq %r14, %r11
.l114_49:
    cmpb $97, %sil
    jne .l114_72
    testl %ecx, %ecx
    jne .l114_72
    movq 24(%rsp), %rdi
    leaq 48(%rsp), %rsi
    movl %ebp, %edx
    movq %r11, %rcx
    movq %r9, %r8
    callq __lasm_hexfloat
    jmp .l114_0
.l114_72:
    movq 24(%rsp), %rdi
    leaq 48(%rsp), %rsi
    movl %ebp, %ecx
    movq %r11, %r8
    callq __lasm_float
    jmp .l114_0
.l114_67:
    movq 8(%r10), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%r10)
.l114_68:
    movb (%rax), %al
    movb %al, 160(%rsp)
    movq $1, (%rsp)
    movl $.l114_56, %ecx
    movq 24(%rsp), %rdi
    movl %ebp, %esi
    movq %r11, %rdx
    xorl %r8d, %r8d
    leaq 160(%rsp), %r9
    callq __lasm_field
    jmp .l114_0
.l114_70:
    movq 8(%r10), %rax
    leaq 8(%rax), %rdx
    movq %rdx, 8(%r10)
.l114_71:
    movq (%rax), %rax
    movq 24(%rsp), %rdx
    movq 24(%rdx), %rdx
    cmpl $2, %ecx
    je .l114_73
    cmpl $4, %ecx
    je .l114_74
    cmpl $8, %ecx
    jne .l114_75
    movq %rdx, (%rax)
    jmp .l114_0
.l114_44:
    movq 8(%r10), %rax
    leaq 8(%rax), %rcx
    movq %rcx, 8(%r10)
.l114_45:
    movq %r11, %r15
    movq (%rax), %rax
    cmpq $6, %r9
    movl $.l114_56, %r14d
    movl $.l114_76, %ecx
    cmovaeq %rcx, %r14
    testq %rax, %rax
    cmovneq %rax, %r14
    movq %r14, %rdi
    testq %r9, %r9
    js .l114_77
    movq %r9, %rsi
    callq strnlen
    jmp .l114_78
.l114_64:
    movl $1, %ecx
    xorl %r10d, %r10d
    jmp .l114_66
.l114_65:
    movq %rax, %rdi
.l114_51:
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
.l114_66:
    testq %rax, %rax
    je .l114_79
    movl %ebp, %edi
    andl $8, %edi
    je .l114_79
    testl %ecx, %ecx
    je .l114_80
    cmpl $4, %ecx
    je .l114_81
    cmpl $1, %ecx
    jne .l114_82
.l114_81:
    cmpb $112, %sil
    movb $48, 20(%rsp)
    movl $120, %edi
    cmovel %edi, %edx
    movb %dl, 21(%rsp)
    cmpb $88, %sil
    movl $.l114_83, %edx
    movl $.l114_84, %esi
    cmoveq %rsi, %rdx
    jmp .l114_85
.l114_79:
    testl %ecx, %ecx
    je .l114_80
.l114_82:
    cmpb $88, %sil
    movl $.l114_83, %edx
    movl $.l114_84, %esi
    cmoveq %rsi, %rdx
    testq %rax, %rax
    je .l114_86
.l114_85:
    movl $-1, %esi
    shll %cl, %esi
    notl %esi
    movl %ecx, %ecx
    movl $63, %r15d
.l114_87:
    movl %eax, %edi
    andl %esi, %edi
    shrq %cl, %rax
    movb (%rdx,%rdi), %dil
    movb %dil, 48(%rsp,%r15)
    decq %r15
    testq %rax, %rax
    jne .l114_87
    incl %r15d
    jmp .l114_88
.l114_80:
    movq %rax, %rcx
    shrq $32, %rcx
    movl $64, %r15d
    je .l114_89
    movl $63, %r15d
.l114_90:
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
    ja .l114_90
    incl %r15d
.l114_89:
    testl %eax, %eax
    je .l114_88
    movslq %r15d, %rcx
    leaq 47(%rsp), %rdx
    addq %rdx, %rcx
.l114_91:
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
    jae .l114_91
    jmp .l114_88
.l114_86:
    movl $64, %r15d
.l114_88:
    testq %r9, %r9
    movq %r9, %r14
    movl $1, %eax
    cmovsq %rax, %r14
    movl $64, %eax
    subl %r15d, %eax
    movslq %eax, %r13
    subq %r13, %r14
    testq %r9, %r9
    jns .l114_92
    movl %ebp, %eax
    andl $17, %eax
    cmpl $16, %eax
    leaq 20(%rsp), %rcx
    jne .l114_93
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
    jmp .l114_94
.l114_92:
    leaq 20(%rsp), %rcx
.l114_93:
    movq 32(%rsp), %rdx
.l114_94:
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
    jmp .l114_0
.l114_77:
    callq strlen
.l114_78:
    movq %rax, (%rsp)
    movl $.l114_56, %ecx
    movq 24(%rsp), %rdi
    movl %ebp, %esi
    movq %r15, %rdx
    xorl %r8d, %r8d
    movq %r14, %r9
    callq __lasm_field
    jmp .l114_0
.l114_74:
    movl %edx, (%rax)
    jmp .l114_0
.l114_73:
    movw %dx, (%rax)
    jmp .l114_0
.l114_75:
    movb %dl, (%rax)
    jmp .l114_0
.l114_3:
    addq $184, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
.l114_56:
    .zero 1
.l114_57:
    .asciz "(nil)"
.l114_69:
    .asciz "%"
.l114_76:
    .asciz "(null)"
.l114_83:
    .asciz "0123456789abcdef"
.l114_84:
    .asciz "0123456789ABCDEF"
    .balign 4

vfprintf:
    pushq %rbx
    subq $320, %rsp
    movq %rdi, %rbx
    leaq 24(%rsp), %rdi
    movq %rbx, (%rdi)
    movq $0, 8(%rdi)
    xorps %xmm0, %xmm0
    movups %xmm0, 24(%rdi)
    movq 16(%rdx), %rcx
    movq %rsp, %rax
    movq %rcx, 16(%rax)
    movups (%rdx), %xmm0
    movaps %xmm0, (%rax)
    movq %rax, %rdx
    callq __lasm_print
    leaq 64(%rsp), %r8
    xorl %r9d, %r9d
    movq -8(%r8), %r10
.l115_0:
    movq %r10, %rdx
    subq %r9, %rdx
    jbe .l115_1
    leaq (%r8,%r9), %rsi
    movl $1, %eax
    movq %rbx, %rdi
    syscall
    addq %rax, %r9
    testq %rax, %rax
    jg .l115_0
.l115_1:
    movl 48(%rsp), %eax
    addq $320, %rsp
    popq %rbx
    retq

vsnprintf:
    pushq %rbx
    subq $336, %rsp
    testq %rsi, %rsi
    leaq 15(%rsp), %rax
    cmovneq %rdi, %rax
    leaq 40(%rsp), %rbx
    movq %rax, 8(%rbx)
    xorl %eax, %eax
    subq $1, %rsi
    cmovaeq %rsi, %rax
    movq %rax, 16(%rbx)
    xorps %xmm0, %xmm0
    movups %xmm0, 24(%rbx)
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
    movl 24(%rbx), %eax
    addq $336, %rsp
    popq %rbx
    retq

vsprintf:
    pushq %rbx
    subq $320, %rsp
    leaq 24(%rsp), %rbx
    movq %rdi, 8(%rbx)
    movq $2147483646, 16(%rbx)
    xorps %xmm0, %xmm0
    movups %xmm0, 24(%rbx)
    movq 16(%rdx), %rcx
    movq %rsp, %rax
    movq %rcx, 16(%rax)
    movups (%rdx), %xmm0
    movaps %xmm0, (%rax)
    movq %rbx, %rdi
    movq %rax, %rdx
    callq __lasm_print
    movq 8(%rbx), %rax
    movb $0, (%rax)
    movl 24(%rbx), %eax
    addq $320, %rsp
    popq %rbx
    retq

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
    je .l119_0
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.l119_0:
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
    movq %r10, 16(%rdx)
    leaq 224(%rsp), %rax
    movq %rax, 8(%rdx)
    movabsq $206158430224, %rax
    movq %rax, (%rdx)
    callq vfprintf
    addq $216, %rsp
    retq

sprintf:
    pushq %rbx
    subq $544, %rsp
    leaq 64(%rsp), %r10
    movq %rdx, 16(%r10)
    movq %rcx, 24(%r10)
    movq %r8, 32(%r10)
    movq %r9, 40(%r10)
    testb %al, %al
    je .l121_0
    movaps %xmm0, 112(%rsp)
    movaps %xmm1, 128(%rsp)
    movaps %xmm2, 144(%rsp)
    movaps %xmm3, 160(%rsp)
    movaps %xmm4, 176(%rsp)
    movaps %xmm5, 192(%rsp)
    movaps %xmm6, 208(%rsp)
    movaps %xmm7, 224(%rsp)
.l121_0:
    movq %r10, 16(%rsp)
    leaq 560(%rsp), %rax
    movq %rax, 8(%rsp)
    movabsq $206158430224, %rax
    movq %rax, (%rsp)
    leaq 248(%rsp), %rbx
    movq %rdi, 8(%rbx)
    movq $2147483646, 16(%rbx)
    xorps %xmm0, %xmm0
    movups %xmm0, 24(%rbx)
    leaq 32(%rsp), %rdx
    movq %r10, 16(%rdx)
    movq (%rsp), %rax
    movq %rax, (%rdx)
    movq 8(%rsp), %rax
    movq %rax, 8(%rdx)
    movq %rbx, %rdi
    callq __lasm_print
    movq 8(%rbx), %rax
    movb $0, (%rax)
    movl 24(%rbx), %eax
    addq $544, %rsp
    popq %rbx
    retq

snprintf:
    pushq %rbx
    subq $560, %rsp
    leaq 80(%rsp), %r10
    movq %rcx, 24(%r10)
    movq %r8, 32(%r10)
    movq %r9, 40(%r10)
    testb %al, %al
    je .l122_0
    movaps %xmm0, 128(%rsp)
    movaps %xmm1, 144(%rsp)
    movaps %xmm2, 160(%rsp)
    movaps %xmm3, 176(%rsp)
    movaps %xmm4, 192(%rsp)
    movaps %xmm5, 208(%rsp)
    movaps %xmm6, 224(%rsp)
    movaps %xmm7, 240(%rsp)
.l122_0:
    movq %r10, 32(%rsp)
    leaq 576(%rsp), %rax
    movq %rax, 24(%rsp)
    movabsq $206158430232, %rax
    testq %rsi, %rsi
    leaq 15(%rsp), %rcx
    cmovneq %rdi, %rcx
    movq %rax, 16(%rsp)
    leaq 264(%rsp), %rbx
    movq %rcx, 8(%rbx)
    xorl %eax, %eax
    subq $1, %rsi
    cmovaeq %rsi, %rax
    movq %rax, 16(%rbx)
    xorps %xmm0, %xmm0
    movups %xmm0, 24(%rbx)
    leaq 48(%rsp), %rax
    movq %r10, 16(%rax)
    movq 16(%rsp), %rcx
    movq %rcx, (%rax)
    movq 24(%rsp), %rcx
    movq %rcx, 8(%rax)
    movq %rbx, %rdi
    movq %rdx, %rsi
    movq %rax, %rdx
    callq __lasm_print
    movq 8(%rbx), %rax
    movb $0, (%rax)
    movl 24(%rbx), %eax
    addq $560, %rsp
    popq %rbx
    retq

__printf_chk:
    subq $216, %rsp
    leaq 32(%rsp), %rdi
    movq %rdx, 16(%rdi)
    movq %rcx, 24(%rdi)
    movq %r8, 32(%rdi)
    movq %r9, 40(%rdi)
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
    pushq %rbx
    subq $336, %rsp
    cmpq %rsi, %rcx
    jb .l125_0
    testq %rsi, %rsi
    leaq 15(%rsp), %rax
    cmoveq %rax, %rdi
    leaq 40(%rsp), %rbx
    movq %rdi, 8(%rbx)
    xorl %eax, %eax
    subq $1, %rsi
    cmovaeq %rsi, %rax
    movq %rax, 16(%rbx)
    xorps %xmm0, %xmm0
    movups %xmm0, 24(%rbx)
    movq 16(%r9), %rax
    leaq 16(%rsp), %rdx
    movq %rax, 16(%rdx)
    movups (%r9), %xmm0
    movaps %xmm0, (%rdx)
    movq %rbx, %rdi
    movq %r8, %rsi
    callq __lasm_print
    movq 8(%rbx), %rax
    movb $0, (%rax)
    movl 24(%rbx), %eax
    addq $336, %rsp
    popq %rbx
    retq
.l125_0:
    callq __chk_fail

__vsprintf_chk:
    pushq %r14
    pushq %rbx
    subq $344, %rsp
    movq %rdx, %rbx
    movl $2147483647, %eax
    cmpq %rax, %rdx
    cmovbq %rdx, %rax
    testq %rdx, %rdx
    leaq 15(%rsp), %rdx
    cmovneq %rdi, %rdx
    leaq 48(%rsp), %r14
    movq %rdx, 8(%r14)
    xorl %edx, %edx
    subq $1, %rax
    cmovaeq %rax, %rdx
    movq %rdx, 16(%r14)
    xorps %xmm0, %xmm0
    movups %xmm0, 24(%r14)
    movq 16(%r8), %rax
    leaq 16(%rsp), %rdx
    movq %rax, 16(%rdx)
    movups (%r8), %xmm0
    movaps %xmm0, (%rdx)
    movq %r14, %rdi
    movq %rcx, %rsi
    callq __lasm_print
    movq 8(%r14), %rax
    movb $0, (%rax)
    movq 24(%r14), %rax
    movslq %eax, %rcx
    cmpq %rbx, %rcx
    jae .l126_0
    addq $344, %rsp
    popq %rbx
    popq %r14
    retq
.l126_0:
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
    movq %rsp, %r9
    movq %rdx, 16(%r9)
    leaq 224(%rsp), %rax
    movq %rax, 8(%r9)
    movabsq $206158430248, %rax
    movq %rax, (%r9)
    callq __vsnprintf_chk
    addq $216, %rsp
    retq

__sprintf_chk:
    subq $216, %rsp
    leaq 32(%rsp), %rsi
    movq %r8, 32(%rsi)
    movq %r9, 40(%rsi)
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
    movq %rsp, %r8
    movq %rsi, 16(%r8)
    leaq 224(%rsp), %rax
    movq %rax, 8(%r8)
    movabsq $206158430240, %rax
    movq %rax, (%r8)
    callq __vsprintf_chk
    addq $216, %rsp
    retq

stdin:
    .quad 0
    .balign 4

stdout:
    .quad 1
    .balign 4

stderr:
    .quad 2
    .balign 4

scalbn:
    cmpl $1024, %edi
    jl .l134_0
    mulsd .l134_1(%rip), %xmm0
    movl $2046, %eax
    cmpl %eax, %edi
    cmovll %edi, %eax
    addl $-1023, %eax
    cmpl $2047, %edi
    movl $1023, %edi
    cmovbl %eax, %edi
    jmp .l134_2
.l134_0:
    cmpl $-1023, %edi
    jg .l134_2
    mulsd .l134_3(%rip), %xmm0
    cmpl $-1992, %edi
    ja .l134_4
    mulsd .l134_3(%rip), %xmm0
    leal 1938(%rdi), %eax
    cmpl $-2960, %edi
    movl $-1022, %edi
    cmovael %eax, %edi
    jmp .l134_2
.l134_4:
    addl $969, %edi
.l134_2:
    addl $1023, %edi
    shlq $52, %rdi
    movq %rdi, %xmm1
    mulsd %xmm0, %xmm1
    movapd %xmm1, %xmm0
    retq
    .section .rodata
.l134_1:
    .quad 0x7fe0000000000000
    .balign 8
.l134_3:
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
    jp .l139_0
    ucomisd .l139_1(%rip), %xmm0
    jbe .l139_2
    movsd .l139_3(%rip), %xmm2
    jmp .l139_4
.l139_2:
    xorpd %xmm2, %xmm2
    movsd .l139_5(%rip), %xmm3
    ucomisd %xmm0, %xmm3
    jbe .l139_6
.l139_4:
    movapd %xmm2, %xmm0
    retq
.l139_6:
    movsd .l139_7(%rip), %xmm3
    mulsd %xmm0, %xmm3
    movsd .l139_8(%rip), %xmm2
    addsd %xmm2, %xmm3
    roundsd $9, %xmm3, %xmm4
    cvttsd2si %xmm4, %edi
    movsd .l139_9(%rip), %xmm5
    mulsd %xmm4, %xmm5
    addsd %xmm0, %xmm5
    movsd .l139_10(%rip), %xmm0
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
    mulsd .l139_11(%rip), %xmm4
    addsd %xmm4, %xmm1
    addsd %xmm0, %xmm1
    movapd %xmm3, %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm3
    movsd .l139_12(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l139_13(%rip), %xmm4
    addsd %xmm1, %xmm3
    mulsd %xmm0, %xmm4
    addsd .l139_14(%rip), %xmm4
    movapd %xmm0, %xmm1
    mulsd %xmm0, %xmm4
    addsd .l139_15(%rip), %xmm4
    mulsd %xmm0, %xmm1
    mulsd %xmm0, %xmm4
    addsd .l139_16(%rip), %xmm4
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
    movsd .l139_17(%rip), %xmm6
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
    mulsd .l139_18(%rip), %xmm3
    movsd .l139_8(%rip), %xmm1
    mulsd %xmm3, %xmm1
    ucomisd %xmm1, %xmm0
    jbe .l139_19
    addsd %xmm2, %xmm3
    movapd %xmm3, %xmm0
    jmp scalbn
.l139_19:
    movsd .l139_20(%rip), %xmm1
    mulsd %xmm3, %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l139_21
    subsd %xmm3, %xmm2
.l139_21:
    movapd %xmm2, %xmm0
    jmp scalbn
.l139_0:
    movapd %xmm0, %xmm2
    jmp .l139_4
    .section .rodata
.l139_1:
    .quad 0x4086300000000000
    .balign 8
.l139_3:
    .quad 0x7ff0000000000000
.l139_5:
    .quad 0xc087500000000000
.l139_7:
    .quad 0x40471547652b82fe
.l139_8:
    .quad 0x3fe0000000000000
.l139_9:
    .quad 0xbf962e42fee00000
.l139_10:
    .quad 0xbd9a39ef35600000
.l139_11:
    .quad 0xbb993c7673007e5f
.l139_12:
    .quad 0x3f2a01a01a01a01a
.l139_13:
    .quad 0x3f56c16c16c16c17
.l139_14:
    .quad 0x3f81111111111111
.l139_15:
    .quad 0x3fa5555555555555
.l139_16:
    .quad 0x3fc5555555555555
.l139_17:
    .quad 0x41a0000002000000
.l139_18:
    .quad 0x3cb0000000000000
.l139_20:
    .quad 0xbfe0000000000000
    .balign 4

exp:
    xorps %xmm1, %xmm1
    jmp __lasm_exp

exp2:
    movapd .l141_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    ucomisd .l141_1(%rip), %xmm1
    jbe .l141_2
    xorpd %xmm1, %xmm1
    jmp __lasm_exp
.l141_2:
    xorps %xmm1, %xmm1
    roundsd $9, %xmm0, %xmm1
    ucomisd %xmm0, %xmm1
    jne .l141_3
    jp .l141_3
    cvttsd2si %xmm0, %eax
    cmpl $1024, %eax
    jl .l141_4
    movl $2046, %ecx
    cmpl %ecx, %eax
    cmovll %eax, %ecx
    addl $-1023, %ecx
    cmpl $2047, %eax
    movl $1023, %eax
    cmovbl %ecx, %eax
    movsd .l141_5(%rip), %xmm1
    jmp .l141_6
.l141_3:
    movsd .l141_7(%rip), %xmm1
    addsd %xmm0, %xmm1
    roundsd $9, %xmm1, %xmm1
    ucomisd .l141_8(%rip), %xmm1
    jbe .l141_9
    pushq %rax
    subsd %xmm1, %xmm0
    movsd %xmm1, (%rsp)
    movsd .l141_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l141_11(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movsd .l141_12(%rip), %xmm3
    movapd %xmm2, %xmm4
    mulsd %xmm3, %xmm4
    subsd %xmm1, %xmm4
    movsd .l141_13(%rip), %xmm5
    movapd %xmm0, %xmm6
    subsd %xmm2, %xmm6
    mulsd %xmm5, %xmm2
    subsd %xmm2, %xmm4
    mulsd %xmm6, %xmm3
    addsd %xmm4, %xmm3
    mulsd %xmm5, %xmm6
    mulsd .l141_14(%rip), %xmm0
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
.l141_4:
    cmpl $-1023, %eax
    jg .l141_15
    cmpl $-1992, %eax
    ja .l141_16
    leal 1938(%rax), %ecx
    cmpl $-2960, %eax
    movl $-1022, %eax
    cmovael %ecx, %eax
    xorpd %xmm1, %xmm1
    jmp .l141_6
.l141_9:
    movsd .l141_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l141_11(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l141_12(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    movsd .l141_13(%rip), %xmm6
    mulsd %xmm6, %xmm2
    subsd %xmm2, %xmm5
    mulsd %xmm3, %xmm4
    addsd %xmm5, %xmm4
    mulsd %xmm6, %xmm3
    subsd %xmm3, %xmm4
    mulsd .l141_14(%rip), %xmm0
    xorpd %xmm2, %xmm2
    addsd %xmm0, %xmm2
    addsd %xmm4, %xmm2
    movapd %xmm1, %xmm0
    addsd %xmm2, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm2, %xmm1
    jmp __lasm_exp
.l141_15:
    movsd .l141_17(%rip), %xmm1
    jmp .l141_6
.l141_16:
    addl $969, %eax
    movsd .l141_18(%rip), %xmm1
.l141_6:
    addl $1023, %eax
    shlq $52, %rax
    movq %rax, %xmm0
    mulsd %xmm1, %xmm0
    retq
    .section .rodata
    .balign 16
.l141_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l141_1:
    .quad 0x4091300000000000
.l141_5:
    .quad 0x7fe0000000000000
.l141_7:
    .quad 0x3fe0000000000000
.l141_8:
    .quad 0xc08fe00000000000
.l141_10:
    .quad 0x3fe62e42fefa39ef
.l141_11:
    .quad 0x41a0000002000000
.l141_12:
    .quad 0x3fe62e4300000000
.l141_13:
    .quad 0x3e205c6110000000
.l141_14:
    .quad 0x3c7abc9e3b39803f
.l141_17:
    .quad 0x3ff0000000000000
.l141_18:
    .quad 0x0360000000000000
    .balign 4

exp10:
    movapd .l142_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    ucomisd .l142_1(%rip), %xmm1
    jbe .l142_2
    mulsd .l142_3(%rip), %xmm0
    xorpd %xmm1, %xmm1
    jmp __lasm_exp
.l142_2:
    movsd .l142_4(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l142_5(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    subsd %xmm0, %xmm3
    subsd %xmm3, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movsd .l142_6(%rip), %xmm4
    movapd %xmm2, %xmm5
    mulsd %xmm4, %xmm5
    subsd %xmm1, %xmm5
    movsd .l142_7(%rip), %xmm6
    mulsd %xmm6, %xmm2
    addsd %xmm5, %xmm2
    mulsd %xmm3, %xmm4
    addsd %xmm2, %xmm4
    mulsd %xmm6, %xmm3
    addsd %xmm4, %xmm3
    mulsd .l142_8(%rip), %xmm0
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
.l142_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l142_1:
    .quad 0x4079000000000000
.l142_3:
    .quad 0x4008000000000000
.l142_4:
    .quad 0x40026bb1bbb55516
.l142_5:
    .quad 0x41a0000002000000
.l142_6:
    .quad 0x40026bb1b8000000
.l142_7:
    .quad 0x3e5daaa8b0000000
.l142_8:
    .quad 0xbcaf48ad494ea3e9
    .balign 4

__lasm_expm1:
    movsd .l143_0(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movsd .l143_1(%rip), %xmm1
    addsd %xmm1, %xmm2
    roundsd $9, %xmm2, %xmm3
    cvttsd2si %xmm3, %eax
    movsd .l143_2(%rip), %xmm4
    mulsd %xmm3, %xmm4
    addsd %xmm0, %xmm4
    movsd .l143_3(%rip), %xmm0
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
    mulsd .l143_4(%rip), %xmm3
    xorpd %xmm5, %xmm5
    addsd %xmm3, %xmm5
    addsd %xmm0, %xmm5
    movapd %xmm2, %xmm0
    addsd %xmm5, %xmm0
    movsd .l143_5(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l143_6(%rip), %xmm4
    subsd %xmm0, %xmm2
    mulsd %xmm0, %xmm4
    addsd .l143_7(%rip), %xmm4
    addsd %xmm5, %xmm2
    mulsd %xmm0, %xmm4
    addsd .l143_8(%rip), %xmm4
    movapd %xmm0, %xmm3
    mulsd %xmm0, %xmm4
    addsd .l143_9(%rip), %xmm4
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
    movsd .l143_10(%rip), %xmm5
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
    movsd .l143_11(%rip), %xmm3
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
.l143_0:
    .quad 0x40471547652b82fe
.l143_1:
    .quad 0x3fe0000000000000
.l143_2:
    .quad 0xbf962e42fee00000
.l143_3:
    .quad 0xbd9a39ef35600000
.l143_4:
    .quad 0xbb993c7673007e5f
.l143_5:
    .quad 0x3f2a01a01a01a01a
.l143_6:
    .quad 0x3f56c16c16c16c17
.l143_7:
    .quad 0x3f81111111111111
.l143_8:
    .quad 0x3fa5555555555555
.l143_9:
    .quad 0x3fc5555555555555
.l143_10:
    .quad 0x41a0000002000000
.l143_11:
    .quad 0xbff0000000000000
    .balign 4

expm1:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    je .l144_0
    movapd .l144_1(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l144_2(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l144_3
.l144_0:
    retq
.l144_3:
    ucomisd .l144_4(%rip), %xmm0
    jbe .l144_5
    xorpd %xmm1, %xmm1
    jmp __lasm_exp
.l144_5:
    movsd .l144_6(%rip), %xmm2
    ucomisd %xmm0, %xmm2
    jbe .l144_7
    movsd .l144_8(%rip), %xmm0
    retq
.l144_7:
    movsd .l144_9(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l144_10
    movapd %xmm0, %xmm1
    mulsd %xmm0, %xmm1
    movsd .l144_11(%rip), %xmm3
    mulsd %xmm1, %xmm3
    movapd %xmm3, %xmm2
    addsd %xmm0, %xmm2
    mulsd %xmm0, %xmm1
    movsd .l144_12(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l144_13(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l144_14(%rip), %xmm4
    mulsd %xmm0, %xmm4
    addsd .l144_15(%rip), %xmm4
    mulsd %xmm0, %xmm4
    subsd %xmm2, %xmm0
    addsd %xmm3, %xmm0
    addsd .l144_16(%rip), %xmm4
    mulsd %xmm1, %xmm4
    addsd %xmm0, %xmm4
    addsd %xmm2, %xmm4
    movapd %xmm4, %xmm0
    retq
.l144_10:
    pushq %rax
    callq __lasm_expm1
    addq $8, %rsp
    retq
    .section .rodata
    .balign 16
.l144_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l144_2:
    .quad 0x3c90000000000000
.l144_4:
    .quad 0x4086280000000000
.l144_6:
    .quad 0xc044000000000000
.l144_8:
    .quad 0xbff0000000000000
.l144_9:
    .quad 0x3f761e4f765fd8ae
.l144_11:
    .quad 0x3fe0000000000000
.l144_12:
    .quad 0x3f2a01a01a01a01a
.l144_13:
    .quad 0x3f56c16c16c16c17
.l144_14:
    .quad 0x3f81111111111111
.l144_15:
    .quad 0x3fa5555555555555
.l144_16:
    .quad 0x3fc5555555555555
    .balign 4

__lasm_log:
    movsd .l145_0(%rip), %xmm3
    ucomisd %xmm0, %xmm3
    movsd .l145_1(%rip), %xmm2
    movapd %xmm0, %xmm4
    jbe .l145_2
    mulsd %xmm2, %xmm4
.l145_2:
    movq %xmm4, %rdx
    movabsq $-4604508406521266176, %rax
    addq %rdx, %rax
    movq %rax, %rsi
    sarq $52, %rsi
    leal -54(%rsi), %ecx
    ucomisd %xmm0, %xmm3
    jbe .l145_3
    mulsd %xmm2, %xmm1
.l145_3:
    cmovbel %esi, %ecx
    movabsq $-4503599627370496, %rdi
    andq %rdi, %rax
    subq %rax, %rdx
    movq %rdx, %xmm2
    xorpd %xmm4, %xmm4
    cmpl $1001, %esi
    jge .l145_4
    movabsq $4607182418800017408, %rsi
    subq %rax, %rsi
    movq %rsi, %xmm0
    mulsd %xmm0, %xmm1
    movapd %xmm1, %xmm4
.l145_4:
    movsd .l145_5(%rip), %xmm0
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
    addsd .l145_6(%rip), %xmm1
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
    movsd .l145_7(%rip), %xmm1
    mulsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    subsd %xmm3, %xmm4
    movapd %xmm3, %xmm2
    movapd %xmm3, %xmm5
    movsd .l145_8(%rip), %xmm6
    mulsd %xmm3, %xmm6
    addsd .l145_9(%rip), %xmm6
    mulsd %xmm3, %xmm6
    movsd .l145_10(%rip), %xmm7
    subsd %xmm6, %xmm7
    mulsd %xmm3, %xmm7
    movsd .l145_11(%rip), %xmm6
    subsd %xmm7, %xmm6
    mulsd %xmm3, %xmm6
    movsd .l145_12(%rip), %xmm7
    subsd %xmm6, %xmm7
    mulsd %xmm3, %xmm7
    movsd .l145_13(%rip), %xmm9
    subsd %xmm7, %xmm9
    xorps %xmm6, %xmm6
    cvtsi2sd %ecx, %xmm6
    mulsd %xmm3, %xmm9
    movsd .l145_14(%rip), %xmm10
    mulsd %xmm6, %xmm10
    movsd __lasm_log_table-4312(%rax,%rax,2), %xmm7
    movapd %xmm10, %xmm8
    addsd %xmm7, %xmm8
    movapd %xmm8, %xmm11
    addsd %xmm3, %xmm11
    mulsd .l145_15(%rip), %xmm6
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
    movsd .l145_16(%rip), %xmm3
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
    movsd .l145_17(%rip), %xmm5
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
.l145_0:
    .quad 0x0010000000000000
.l145_1:
    .quad 0x4350000000000000
.l145_5:
    .quad 0x4070000000000000
.l145_6:
    .quad 0xbff0000000000000
.l145_7:
    .quad 0x41a0000002000000
.l145_8:
    .quad 0xbfbc71c71c71c71c
.l145_9:
    .quad 0x3fc0000000000000
.l145_10:
    .quad 0x3fc2492492492492
.l145_11:
    .quad 0x3fc5555555555555
.l145_12:
    .quad 0x3fc999999999999a
.l145_13:
    .quad 0x3fd0000000000000
.l145_14:
    .quad 0x3fe62e42fefa2000
.l145_15:
    .quad 0x3d69ef35793c7673
.l145_16:
    .quad 0x3fd5555555555555
.l145_17:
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
    je .l146_0
    pushq %rax
    xorps %xmm1, %xmm1
    callq __lasm_log
    movapd %xmm0, %xmm1
    addq $8, %rsp
    jmp .l146_1
.l146_0:
    xorpd %xmm1, %xmm1
    movdqa %xmm0, %xmm2
    cmpltsd %xmm1, %xmm2
    movsd .l146_2(%rip), %xmm3
    andpd %xmm2, %xmm3
    andnpd %xmm0, %xmm2
    orpd %xmm3, %xmm2
    cmpeqsd %xmm1, %xmm0
    movapd %xmm0, %xmm3
    andnpd %xmm2, %xmm3
    movsd .l146_3(%rip), %xmm1
    andpd %xmm0, %xmm1
    orpd %xmm3, %xmm1
.l146_1:
    movapd %xmm1, %xmm0
    retq
    .section .rodata
    .balign 8
.l146_2:
    .quad 0x7ff8000000000000
.l146_3:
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
    je .l147_0
    pushq %rax
    xorpd %xmm1, %xmm1
    movapd %xmm2, %xmm0
    callq __lasm_log
    movapd %xmm0, %xmm2
    movapd %xmm1, %xmm0
    movsd .l147_1(%rip), %xmm3
    movapd %xmm2, %xmm1
    mulsd %xmm3, %xmm1
    movsd .l147_2(%rip), %xmm4
    mulsd %xmm2, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm2, %xmm5
    subsd %xmm5, %xmm4
    movapd %xmm2, %xmm5
    subsd %xmm4, %xmm5
    movsd .l147_3(%rip), %xmm6
    movapd %xmm4, %xmm7
    mulsd %xmm6, %xmm7
    subsd %xmm1, %xmm7
    movsd .l147_4(%rip), %xmm8
    mulsd %xmm8, %xmm4
    subsd %xmm4, %xmm7
    mulsd %xmm5, %xmm6
    addsd %xmm7, %xmm6
    mulsd %xmm8, %xmm5
    subsd %xmm5, %xmm6
    mulsd .l147_5(%rip), %xmm2
    mulsd %xmm3, %xmm0
    addsd %xmm2, %xmm0
    addsd %xmm6, %xmm0
    addsd %xmm1, %xmm0
    addq $8, %rsp
    retq
.l147_0:
    pxor %xmm0, %xmm0
    movdqa %xmm2, %xmm1
    cmpltsd %xmm0, %xmm1
    movsd .l147_6(%rip), %xmm3
    andpd %xmm1, %xmm3
    andnpd %xmm2, %xmm1
    orpd %xmm3, %xmm1
    cmpeqsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    andnpd %xmm1, %xmm3
    movsd .l147_7(%rip), %xmm0
    andpd %xmm2, %xmm0
    orpd %xmm3, %xmm0
    retq
    .section .rodata
.l147_1:
    .quad 0x3ff71547652b82fe
.l147_2:
    .quad 0x41a0000002000000
.l147_3:
    .quad 0x3ff7154768000000
.l147_4:
    .quad 0x3e46a3e810000000
.l147_5:
    .quad 0x3c7777d0ffda0d24
    .balign 8
.l147_6:
    .quad 0x7ff8000000000000
.l147_7:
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
    je .l148_0
    pushq %rax
    xorpd %xmm1, %xmm1
    movapd %xmm2, %xmm0
    callq __lasm_log
    movapd %xmm0, %xmm2
    movapd %xmm1, %xmm0
    movsd .l148_1(%rip), %xmm3
    movapd %xmm2, %xmm1
    mulsd %xmm3, %xmm1
    movsd .l148_2(%rip), %xmm4
    mulsd %xmm2, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm2, %xmm5
    subsd %xmm5, %xmm4
    movapd %xmm2, %xmm5
    subsd %xmm4, %xmm5
    movsd .l148_3(%rip), %xmm6
    movapd %xmm4, %xmm7
    mulsd %xmm6, %xmm7
    subsd %xmm1, %xmm7
    movsd .l148_4(%rip), %xmm8
    mulsd %xmm8, %xmm4
    subsd %xmm4, %xmm7
    mulsd %xmm5, %xmm6
    addsd %xmm7, %xmm6
    mulsd %xmm8, %xmm5
    subsd %xmm5, %xmm6
    mulsd .l148_5(%rip), %xmm2
    mulsd %xmm3, %xmm0
    addsd %xmm2, %xmm0
    addsd %xmm6, %xmm0
    addsd %xmm1, %xmm0
    addq $8, %rsp
    retq
.l148_0:
    pxor %xmm0, %xmm0
    movdqa %xmm2, %xmm1
    cmpltsd %xmm0, %xmm1
    movsd .l148_6(%rip), %xmm3
    andpd %xmm1, %xmm3
    andnpd %xmm2, %xmm1
    orpd %xmm3, %xmm1
    cmpeqsd %xmm0, %xmm2
    movapd %xmm2, %xmm3
    andnpd %xmm1, %xmm3
    movsd .l148_7(%rip), %xmm0
    andpd %xmm2, %xmm0
    orpd %xmm3, %xmm0
    retq
    .section .rodata
.l148_1:
    .quad 0x3fdbcb7b1526e50e
.l148_2:
    .quad 0x41a0000002000000
.l148_3:
    .quad 0x3fdbcb7b18000000
.l148_4:
    .quad 0x3e26c8d790000000
.l148_5:
    .quad 0x3c695355baaafad3
    .balign 8
.l148_6:
    .quad 0x7ff8000000000000
.l148_7:
    .quad 0xfff0000000000000
    .balign 4

log1p:
    ucomisd .l149_0(%rip), %xmm0
    je .l149_1
    movapd .l149_2(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l149_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    ja .l149_1
    movsd .l149_4(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jae .l149_5
    pushq %rax
    movsd .l149_6(%rip), %xmm3
    movapd %xmm0, %xmm2
    addsd %xmm3, %xmm2
    movsd .l149_4(%rip), %xmm1
    addsd %xmm2, %xmm1
    subsd %xmm1, %xmm0
    subsd %xmm2, %xmm1
    addsd %xmm3, %xmm1
    addsd %xmm0, %xmm1
    movapd %xmm2, %xmm0
    callq __lasm_log
    addq $8, %rsp
.l149_1:
    retq
.l149_5:
    cmpeqsd .l149_4(%rip), %xmm0
    movq %xmm0, %rax
    andl $1, %eax
    movsd .l149_7(,%rax,8), %xmm0
    retq
    .section .rodata
    .balign 8
.l149_0:
    .quad 0x7ff0000000000000
    .balign 16
.l149_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l149_3:
    .quad 0x3c90000000000000
.l149_4:
    .quad 0xbff0000000000000
.l149_6:
    .quad 0x3ff0000000000000
.l149_7:
    .quad 0x7ff8000000000000, 0xfff0000000000000
    .balign 4

pow:
    pushq %rbx
    subq $32, %rsp
    movapd %xmm1, %xmm5
    movsd .l150_0(%rip), %xmm1
    ucomisd %xmm1, %xmm0
    jne .l150_1
    jnp .l150_2
.l150_1:
    movapd %xmm0, %xmm4
    xorpd %xmm0, %xmm0
    ucomisd %xmm0, %xmm5
    jne .l150_3
    jnp .l150_2
.l150_3:
    ucomisd %xmm5, %xmm4
    jp .l150_4
    movapd .l150_5(%rip), %xmm2
    movapd %xmm4, %xmm0
    andpd %xmm2, %xmm0
    andpd %xmm5, %xmm2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm5, %xmm1
    cmpeqpd %xmm5, %xmm1
    movsd .l150_6(%rip), %xmm3
    xorl %ebx, %ebx
    ucomisd %xmm2, %xmm3
    cmplepd %xmm2, %xmm3
    orpd %xmm1, %xmm3
    movd %xmm3, %eax
    jbe .l150_7
    testb $1, %al
    je .l150_7
    cvttsd2si %xmm5, %rbx
    andb $1, %bl
.l150_7:
    ucomisd .l150_8(%rip), %xmm2
    jb .l150_9
    movsd .l150_0(%rip), %xmm1
    ucomisd %xmm1, %xmm0
    jne .l150_10
    jnp .l150_2
.l150_10:
    xorpd %xmm1, %xmm1
    xorpd %xmm2, %xmm2
    cmpnltpd %xmm5, %xmm2
    movsd .l150_0(%rip), %xmm3
    cmpltpd %xmm0, %xmm3
    xorpd %xmm2, %xmm3
    movd %xmm3, %eax
    testb $1, %al
    je .l150_2
    movsd .l150_8(%rip), %xmm1
    jmp .l150_2
.l150_9:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm4
    jne .l150_11
    jnp .l150_12
.l150_11:
    ucomisd .l150_8(%rip), %xmm0
    jae .l150_12
    ucomisd %xmm4, %xmm1
    seta %cl
    xorb $1, %al
    testb %al, %cl
    jne .l150_13
    movsd .l150_0(%rip), %xmm1
    ucomisd %xmm1, %xmm0
    jne .l150_14
    jnp .l150_15
.l150_14:
    xorpd %xmm1, %xmm1
    ucomisd .l150_16(%rip), %xmm2
    jbe .l150_17
    xorpd %xmm2, %xmm2
    cmpnltpd %xmm5, %xmm2
    movsd .l150_0(%rip), %xmm3
    cmpltpd %xmm0, %xmm3
    xorpd %xmm2, %xmm3
    movd %xmm3, %eax
    testb $1, %al
    je .l150_15
    movsd .l150_8(%rip), %xmm1
    jmp .l150_15
.l150_12:
    cmpnltpd %xmm1, %xmm5
    movapd %xmm4, %xmm0
    cmpeqpd %xmm1, %xmm0
    xorpd %xmm5, %xmm0
    movd %xmm0, %eax
    testb $1, %al
    je .l150_18
    movsd .l150_8(%rip), %xmm1
.l150_18:
    testb %bl, %bl
    je .l150_2
    andpd .l150_5(%rip), %xmm1
    andpd .l150_19(%rip), %xmm4
    orpd %xmm4, %xmm1
    jmp .l150_2
.l150_13:
    movsd .l150_20(%rip), %xmm1
    jmp .l150_2
.l150_17:
    movapd %xmm4, 16(%rsp)
    movapd %xmm5, (%rsp)
    callq __lasm_log
    movsd .l150_21(%rip), %xmm2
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
.l150_15:
    testb %bl, %bl
    jne .l150_22
    movapd %xmm1, %xmm0
    jmp .l150_23
.l150_22:
    movapd .l150_19(%rip), %xmm0
    xorpd %xmm1, %xmm0
.l150_23:
    xorpd %xmm2, %xmm2
    cmpltsd %xmm2, %xmm4
    andpd %xmm4, %xmm0
    andnpd %xmm1, %xmm4
    orpd %xmm0, %xmm4
.l150_24:
    movapd %xmm4, %xmm1
.l150_2:
    movapd %xmm1, %xmm0
    addq $32, %rsp
    popq %rbx
    retq
.l150_4:
    addsd %xmm5, %xmm4
    jmp .l150_24
    .section .rodata
    .balign 8
.l150_0:
    .quad 0x3ff0000000000000
    .balign 16
.l150_5:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l150_6:
    .quad 0x4340000000000000
.l150_8:
    .quad 0x7ff0000000000000
.l150_16:
    .quad 0x4400000000000000
.l150_19:
    .quad 0x8000000000000000, 0x8000000000000000
.l150_20:
    .quad 0x7ff8000000000000
.l150_21:
    .quad 0x41a0000002000000
    .balign 4

cbrt:
    movapd %xmm0, %xmm2
    xorpd %xmm0, %xmm0
    ucomisd %xmm0, %xmm2
    jne .l151_0
    jnp .l151_1
.l151_0:
    movapd .l151_2(%rip), %xmm0
    andpd %xmm2, %xmm0
    movsd .l151_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l151_1
    subq $24, %rsp
    xorpd %xmm1, %xmm1
    movapd %xmm2, (%rsp)
    callq __lasm_log
    movsd .l151_4(%rip), %xmm3
    movapd %xmm0, %xmm2
    mulsd %xmm3, %xmm2
    movsd .l151_5(%rip), %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm0, %xmm5
    subsd %xmm5, %xmm4
    movapd %xmm0, %xmm5
    subsd %xmm4, %xmm5
    movsd .l151_6(%rip), %xmm6
    movapd %xmm4, %xmm7
    mulsd %xmm6, %xmm7
    subsd %xmm2, %xmm7
    movsd .l151_7(%rip), %xmm8
    mulsd %xmm8, %xmm4
    subsd %xmm4, %xmm7
    mulsd %xmm5, %xmm6
    addsd %xmm7, %xmm6
    mulsd %xmm8, %xmm5
    mulsd .l151_8(%rip), %xmm0
    subsd %xmm5, %xmm6
    mulsd %xmm3, %xmm1
    addsd %xmm0, %xmm1
    addsd %xmm6, %xmm1
    movapd %xmm2, %xmm0
    addsd %xmm1, %xmm0
    subsd %xmm0, %xmm2
    addsd %xmm2, %xmm1
    callq __lasm_exp
    andpd .l151_2(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l151_9(%rip), %xmm1
    orpd %xmm1, %xmm0
    addq $24, %rsp
    retq
.l151_1:
    movapd %xmm2, %xmm0
    retq
    .section .rodata
    .balign 16
.l151_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l151_3:
    .quad 0x7ff0000000000000
.l151_4:
    .quad 0x3fd5555555555555
.l151_5:
    .quad 0x41a0000002000000
.l151_6:
    .quad 0x3fd5555558000000
.l151_7:
    .quad 0x3e25555558000000
.l151_8:
    .quad 0x3c75555555555555
.l151_9:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

__lasm_half_exp:
    movsd .l152_0(%rip), %xmm2
    mulsd %xmm0, %xmm2
    movsd .l152_1(%rip), %xmm1
    addsd %xmm1, %xmm2
    roundsd $9, %xmm2, %xmm2
    cvttsd2si %xmm2, %edi
    movsd .l152_2(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd %xmm3, %xmm0
    movsd .l152_3(%rip), %xmm3
    mulsd %xmm2, %xmm3
    movapd %xmm3, %xmm5
    addsd %xmm0, %xmm5
    movapd %xmm5, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm5, %xmm6
    subsd %xmm4, %xmm6
    subsd %xmm6, %xmm0
    subsd %xmm4, %xmm3
    mulsd .l152_4(%rip), %xmm2
    addsd %xmm3, %xmm0
    xorpd %xmm3, %xmm3
    addsd %xmm2, %xmm3
    addsd %xmm3, %xmm0
    movapd %xmm5, %xmm4
    addsd %xmm0, %xmm4
    subsd %xmm4, %xmm5
    addsd %xmm5, %xmm0
    movsd .l152_5(%rip), %xmm2
    mulsd %xmm4, %xmm2
    addsd .l152_6(%rip), %xmm2
    movapd %xmm4, %xmm3
    mulsd %xmm4, %xmm2
    addsd .l152_7(%rip), %xmm2
    mulsd %xmm4, %xmm3
    mulsd %xmm4, %xmm2
    addsd .l152_8(%rip), %xmm2
    mulsd %xmm4, %xmm2
    addsd .l152_9(%rip), %xmm2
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
    movsd .l152_10(%rip), %xmm6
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
.l152_0:
    .quad 0x40471547652b82fe
.l152_1:
    .quad 0x3fe0000000000000
.l152_2:
    .quad 0xbf962e42fee00000
.l152_3:
    .quad 0xbd9a39ef35600000
.l152_4:
    .quad 0xbb993c7673007e5f
.l152_5:
    .quad 0x3f2a01a01a01a01a
.l152_6:
    .quad 0x3f56c16c16c16c17
.l152_7:
    .quad 0x3f81111111111111
.l152_8:
    .quad 0x3fa5555555555555
.l152_9:
    .quad 0x3fc5555555555555
.l152_10:
    .quad 0x41a0000002000000
    .balign 4

sinh:
    subq $24, %rsp
    movapd %xmm0, %xmm3
    movapd .l153_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l153_1(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l153_2
    movsd .l153_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    ja .l153_2
    movsd .l153_4(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l153_5
    movapd %xmm3, %xmm0
    mulsd %xmm3, %xmm0
    movsd .l153_6(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l153_7(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l153_8(%rip), %xmm1
    mulsd %xmm0, %xmm1
    mulsd %xmm3, %xmm0
    addsd .l153_9(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd %xmm1, %xmm3
.l153_2:
    movapd %xmm3, %xmm0
.l153_10:
    addq $24, %rsp
    retq
.l153_5:
    ucomisd .l153_11(%rip), %xmm1
    jbe .l153_12
    ucomisd .l153_13(%rip), %xmm1
    ja .l153_14
    movapd %xmm1, %xmm0
    movapd %xmm3, (%rsp)
    callq __lasm_half_exp
    movapd (%rsp), %xmm3
.l153_14:
    andpd .l153_15(%rip), %xmm3
    andpd .l153_0(%rip), %xmm0
    orpd %xmm3, %xmm0
    jmp .l153_10
.l153_12:
    movapd %xmm1, %xmm0
    movapd %xmm3, (%rsp)
    callq __lasm_expm1
    movsd .l153_16(%rip), %xmm2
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
    movsd .l153_17(%rip), %xmm6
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
    mulsd .l153_18(%rip), %xmm0
    andpd .l153_0(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l153_15(%rip), %xmm1
    orpd %xmm1, %xmm0
    jmp .l153_10
    .section .rodata
    .balign 16
.l153_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l153_1:
    .quad 0x7ff0000000000000
.l153_3:
    .quad 0x3e30000000000000
.l153_4:
    .quad 0x3f947ae147ae147b
.l153_6:
    .quad 0x3ec71de3a556c734
.l153_7:
    .quad 0x3f2a01a01a01a01a
.l153_8:
    .quad 0x3f81111111111111
.l153_9:
    .quad 0x3fc5555555555555
.l153_11:
    .quad 0x4044000000000000
.l153_13:
    .quad 0x4086380000000000
.l153_15:
    .quad 0x8000000000000000, 0x8000000000000000
.l153_16:
    .quad 0x3ff0000000000000
.l153_17:
    .quad 0x41a0000002000000
.l153_18:
    .quad 0x3fe0000000000000
    .balign 4

cosh:
    movapd %xmm0, %xmm1
    andpd .l154_0(%rip), %xmm1
    movsd .l154_1(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l154_2
    ucomisd .l154_3(%rip), %xmm1
    jbe .l154_4
    ucomisd .l154_5(%rip), %xmm1
    ja .l154_6
    movapd %xmm1, %xmm0
    jmp __lasm_half_exp
.l154_2:
    movapd %xmm1, %xmm0
    retq
.l154_4:
    movsd .l154_7(%rip), %xmm0
    mulsd %xmm1, %xmm0
    movsd .l154_8(%rip), %xmm2
    addsd %xmm2, %xmm0
    roundsd $9, %xmm0, %xmm0
    cvttsd2si %xmm0, %eax
    movsd .l154_9(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd %xmm1, %xmm3
    movsd .l154_10(%rip), %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm4, %xmm1
    addsd %xmm3, %xmm1
    movapd %xmm1, %xmm5
    subsd %xmm3, %xmm5
    subsd %xmm5, %xmm4
    subsd %xmm1, %xmm5
    addsd %xmm3, %xmm5
    mulsd .l154_11(%rip), %xmm0
    addsd %xmm4, %xmm5
    xorpd %xmm3, %xmm3
    addsd %xmm0, %xmm3
    addsd %xmm5, %xmm3
    movapd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    subsd %xmm0, %xmm1
    addsd %xmm3, %xmm1
    movsd .l154_12(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l154_13(%rip), %xmm3
    movapd %xmm0, %xmm4
    mulsd %xmm0, %xmm3
    addsd .l154_14(%rip), %xmm3
    mulsd %xmm0, %xmm4
    mulsd %xmm0, %xmm3
    addsd .l154_15(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l154_16(%rip), %xmm3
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
    movsd .l154_17(%rip), %xmm1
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
    movsd .l154_18(%rip), %xmm4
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
.l154_6:
    retq
    .section .rodata
    .balign 16
.l154_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l154_1:
    .quad 0x7ff0000000000000
.l154_3:
    .quad 0x4044000000000000
.l154_5:
    .quad 0x4086380000000000
.l154_7:
    .quad 0x40471547652b82fe
.l154_8:
    .quad 0x3fe0000000000000
.l154_9:
    .quad 0xbf962e42fee00000
.l154_10:
    .quad 0xbd9a39ef35600000
.l154_11:
    .quad 0xbb993c7673007e5f
.l154_12:
    .quad 0x3f2a01a01a01a01a
.l154_13:
    .quad 0x3f56c16c16c16c17
.l154_14:
    .quad 0x3f81111111111111
.l154_15:
    .quad 0x3fa5555555555555
.l154_16:
    .quad 0x3fc5555555555555
.l154_17:
    .quad 0x41a0000002000000
.l154_18:
    .quad 0x3ff0000000000000
    .balign 4

tanh:
    movapd %xmm0, %xmm3
    movapd .l155_0(%rip), %xmm0
    andpd %xmm3, %xmm0
    movsd .l155_1(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l155_2
    movsd .l155_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    ja .l155_4
    ucomisd .l155_5(%rip), %xmm0
    ja .l155_6
    movsd .l155_7(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l155_8
    movapd %xmm3, %xmm0
    mulsd %xmm3, %xmm0
    movsd .l155_9(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l155_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l155_11(%rip), %xmm2
    subsd %xmm1, %xmm2
    mulsd %xmm0, %xmm2
    mulsd %xmm3, %xmm0
    movsd .l155_12(%rip), %xmm1
    subsd %xmm2, %xmm1
    mulsd %xmm0, %xmm1
    subsd %xmm1, %xmm3
    jmp .l155_4
.l155_2:
    ucomisd %xmm3, %xmm3
    jp .l155_4
.l155_6:
    andpd .l155_13(%rip), %xmm3
    orpd .l155_14(%rip), %xmm3
.l155_4:
    movapd %xmm3, %xmm0
    retq
.l155_8:
    subq $24, %rsp
    addsd %xmm0, %xmm0
    movapd %xmm3, (%rsp)
    callq __lasm_expm1
    movsd .l155_15(%rip), %xmm3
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
    movsd .l155_16(%rip), %xmm6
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
    andpd .l155_0(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l155_13(%rip), %xmm1
    orpd %xmm1, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l155_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l155_1:
    .quad 0x7ff0000000000000
.l155_3:
    .quad 0x3e30000000000000
.l155_5:
    .quad 0x4036000000000000
.l155_7:
    .quad 0x3f847ae147ae147b
.l155_9:
    .quad 0xbf9664f4882c10fa
.l155_10:
    .quad 0x3faba1ba1ba1ba1c
.l155_11:
    .quad 0x3fc1111111111111
.l155_12:
    .quad 0x3fd5555555555555
.l155_13:
    .quad 0x8000000000000000, 0x8000000000000000
.l155_14:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l155_15:
    .quad 0x4000000000000000
.l155_16:
    .quad 0x41a0000002000000
    .balign 4

asinh:
    subq $24, %rsp
    movapd %xmm0, %xmm4
    movapd .l156_0(%rip), %xmm0
    andpd %xmm4, %xmm0
    movsd .l156_1(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l156_2
    movsd .l156_3(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    ja .l156_2
    ucomisd .l156_4(%rip), %xmm0
    jbe .l156_5
    xorpd %xmm1, %xmm1
    movapd %xmm4, (%rsp)
    callq __lasm_log
    movsd .l156_6(%rip), %xmm2
    movapd %xmm0, %xmm3
    addsd %xmm2, %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm3, %xmm5
    subsd %xmm4, %xmm5
    subsd %xmm5, %xmm0
    subsd %xmm4, %xmm2
    addsd %xmm2, %xmm0
    addsd .l156_7(%rip), %xmm1
    addsd %xmm1, %xmm0
    addsd %xmm3, %xmm0
    jmp .l156_8
.l156_5:
    movsd .l156_9(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    movapd %xmm4, %xmm1
    mulsd %xmm4, %xmm1
    jbe .l156_10
    movapd %xmm1, %xmm0
    mulsd %xmm4, %xmm0
    movsd .l156_11(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd .l156_12(%rip), %xmm2
    mulsd %xmm1, %xmm2
    movsd .l156_13(%rip), %xmm3
    subsd %xmm2, %xmm3
    mulsd %xmm1, %xmm3
    movsd .l156_14(%rip), %xmm1
    subsd %xmm3, %xmm1
    mulsd %xmm0, %xmm1
    subsd %xmm1, %xmm4
.l156_2:
    movapd %xmm4, %xmm0
    jmp .l156_15
.l156_10:
    movapd %xmm4, (%rsp)
    movsd .l156_16(%rip), %xmm2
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
    movsd .l156_17(%rip), %xmm4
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
    jne .l156_18
    jnp .l156_19
.l156_18:
    xorps %xmm1, %xmm1
    sqrtsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l156_16(%rip), %xmm5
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
.l156_19:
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
.l156_8:
    andpd .l156_0(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l156_20(%rip), %xmm1
    orpd %xmm1, %xmm0
.l156_15:
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l156_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l156_1:
    .quad 0x7ff0000000000000
.l156_3:
    .quad 0x3e30000000000000
.l156_4:
    .quad 0x41b0000000000000
.l156_6:
    .quad 0x3fe62e42fefa39ef
.l156_7:
    .quad 0x3c7abc9e3b39803f
.l156_9:
    .quad 0x3f847ae147ae147b
.l156_11:
    .quad 0xbf9f1c71c71c71c7
.l156_12:
    .quad 0x3fa6db6db6db6db7
.l156_13:
    .quad 0x3fb3333333333333
.l156_14:
    .quad 0x3fc5555555555555
.l156_16:
    .quad 0x41a0000002000000
.l156_17:
    .quad 0x3ff0000000000000
.l156_20:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

acosh:
    pushq %rax
    ucomisd .l157_0(%rip), %xmm0
    jae .l157_1
    movapd %xmm0, %xmm1
    cmpunordsd %xmm0, %xmm1
    andpd %xmm1, %xmm0
    movsd .l157_2(%rip), %xmm2
    andnpd %xmm2, %xmm1
    orpd %xmm0, %xmm1
    jmp .l157_3
.l157_1:
    movsd .l157_4(%rip), %xmm1
    ucomisd %xmm1, %xmm0
    jae .l157_3
    ucomisd .l157_5(%rip), %xmm0
    jbe .l157_6
    xorpd %xmm1, %xmm1
    callq __lasm_log
    movsd .l157_7(%rip), %xmm2
    movapd %xmm0, %xmm3
    addsd %xmm2, %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movapd %xmm3, %xmm5
    subsd %xmm4, %xmm5
    subsd %xmm5, %xmm0
    subsd %xmm4, %xmm2
    addsd %xmm0, %xmm2
    addsd .l157_8(%rip), %xmm1
    addsd %xmm2, %xmm1
    addsd %xmm3, %xmm1
    jmp .l157_3
.l157_6:
    addsd .l157_9(%rip), %xmm0
    movapd %xmm0, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l157_10(%rip), %xmm1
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
    jne .l157_11
    jnp .l157_12
.l157_11:
    xorps %xmm3, %xmm3
    sqrtsd %xmm2, %xmm3
    movapd %xmm3, %xmm4
    mulsd %xmm3, %xmm4
    movsd .l157_10(%rip), %xmm5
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
.l157_12:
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
    movsd .l157_0(%rip), %xmm4
    movapd %xmm2, %xmm0
    addsd %xmm4, %xmm0
    movsd .l157_9(%rip), %xmm1
    addsd %xmm0, %xmm1
    subsd %xmm1, %xmm2
    subsd %xmm0, %xmm1
    addsd %xmm4, %xmm1
    addsd %xmm2, %xmm1
    addsd %xmm3, %xmm1
    callq __lasm_log
    movapd %xmm0, %xmm1
.l157_3:
    movapd %xmm1, %xmm0
    popq %rax
    retq
    .section .rodata
    .balign 8
.l157_0:
    .quad 0x3ff0000000000000
.l157_2:
    .quad 0x7ff8000000000000
.l157_4:
    .quad 0x7ff0000000000000
.l157_5:
    .quad 0x41b0000000000000
.l157_7:
    .quad 0x3fe62e42fefa39ef
.l157_8:
    .quad 0x3c7abc9e3b39803f
.l157_9:
    .quad 0xbff0000000000000
.l157_10:
    .quad 0x41a0000002000000
    .balign 4

atanh:
    movapd %xmm0, %xmm2
    movapd .l158_0(%rip), %xmm5
    andpd %xmm0, %xmm5
    movsd .l158_1(%rip), %xmm1
    ucomisd %xmm5, %xmm1
    jbe .l158_2
    movsd .l158_3(%rip), %xmm0
    ucomisd %xmm5, %xmm0
    ja .l158_4
    movsd .l158_5(%rip), %xmm0
    ucomisd %xmm5, %xmm0
    jbe .l158_6
    movapd %xmm2, %xmm0
    mulsd %xmm2, %xmm0
    movsd .l158_7(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l158_8(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l158_9(%rip), %xmm1
    mulsd %xmm0, %xmm1
    mulsd %xmm2, %xmm0
    addsd .l158_10(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd %xmm1, %xmm2
    jmp .l158_4
.l158_2:
    ucomisd .l158_1(%rip), %xmm5
    jne .l158_11
    jp .l158_11
    andpd .l158_12(%rip), %xmm2
    orpd .l158_13(%rip), %xmm2
    jmp .l158_4
.l158_11:
    movapd %xmm2, %xmm0
    cmpunordsd %xmm2, %xmm0
    andpd %xmm0, %xmm2
    movsd .l158_14(%rip), %xmm1
    andnpd %xmm1, %xmm0
    orpd %xmm0, %xmm2
.l158_4:
    movapd %xmm2, %xmm0
    retq
.l158_6:
    subq $24, %rsp
    movapd %xmm2, (%rsp)
    movapd %xmm5, %xmm2
    addsd %xmm1, %xmm2
    movsd .l158_15(%rip), %xmm0
    movapd %xmm2, %xmm4
    addsd %xmm0, %xmm4
    movapd %xmm1, %xmm3
    subsd %xmm5, %xmm3
    movapd %xmm5, %xmm6
    subsd %xmm4, %xmm6
    subsd %xmm2, %xmm4
    addsd %xmm1, %xmm4
    addsd %xmm6, %xmm4
    movapd .l158_12(%rip), %xmm6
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
    movsd .l158_16(%rip), %xmm6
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
    mulsd .l158_17(%rip), %xmm0
    movapd .l158_0(%rip), %xmm1
    andpd %xmm1, %xmm0
    andnpd (%rsp), %xmm1
    orpd %xmm1, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l158_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l158_1:
    .quad 0x3ff0000000000000
.l158_3:
    .quad 0x3e30000000000000
.l158_5:
    .quad 0x3f847ae147ae147b
.l158_7:
    .quad 0x3fbc71c71c71c71c
.l158_8:
    .quad 0x3fc2492492492492
.l158_9:
    .quad 0x3fc999999999999a
.l158_10:
    .quad 0x3fd5555555555555
.l158_12:
    .quad 0x8000000000000000, 0x8000000000000000
.l158_13:
    .quad 0x7ff0000000000000, 0x7ff0000000000000
.l158_14:
    .quad 0x7ff8000000000000
.l158_15:
    .quad 0xbff0000000000000
.l158_16:
    .quad 0x41a0000002000000
.l158_17:
    .quad 0x3fe0000000000000
    .balign 4

__lasm_quarters:
    movapd .l159_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l159_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jae .l159_2
    movsd .l159_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l159_4
    movsd .l159_5(%rip), %xmm1
    mulsd %xmm0, %xmm1
    addsd .l159_6(%rip), %xmm1
    roundsd $9, %xmm1, %xmm3
    movsd .l159_7(%rip), %xmm2
    mulsd %xmm3, %xmm2
    addsd %xmm0, %xmm2
    movsd .l159_8(%rip), %xmm0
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
    movsd .l159_9(%rip), %xmm2
    mulsd %xmm3, %xmm2
    movsd .l159_10(%rip), %xmm4
    mulsd %xmm3, %xmm4
    movapd %xmm4, %xmm5
    subsd %xmm3, %xmm5
    subsd %xmm5, %xmm4
    cvttsd2si %xmm3, %eax
    subsd %xmm4, %xmm3
    movsd .l159_11(%rip), %xmm5
    movapd %xmm4, %xmm6
    mulsd %xmm5, %xmm6
    subsd %xmm2, %xmm6
    movsd .l159_12(%rip), %xmm7
    mulsd %xmm7, %xmm4
    subsd %xmm4, %xmm6
    mulsd %xmm3, %xmm5
    addsd %xmm6, %xmm5
    mulsd %xmm7, %xmm3
    subsd %xmm3, %xmm5
    movapd %xmm1, %xmm3
    subsd %xmm2, %xmm3
    xorpd .l159_13(%rip), %xmm2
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
    jmp .l159_14
.l159_2:
    movsd %xmm0, (%rdi)
    movq $0, 8(%rdi)
    xorl %eax, %eax
    retq
.l159_4:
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
.l159_15:
    movl $0, %r10d
    cmpq $37, %r9
    ja .l159_16
    movl __lasm_two_over_pi(,%r9,4), %r10d
.l159_16:
    movl %r10d, -40(%rsp,%r8,4)
    incq %r8
    incq %r9
    cmpq $7, %r8
    jne .l159_15
    movl %esi, %r8d
    movl $8, %r9d
    xorl %esi, %esi
.l159_17:
    movl -48(%rsp,%r9,4), %r10d
    imulq %r8, %r10
    addq %r10, %rsi
    movl %esi, -88(%rsp,%r9,4)
    shrq $32, %rsi
    decq %r9
    cmpq $1, %r9
    jne .l159_17
    orq $1048576, %rdx
    movl %esi, -84(%rsp)
    movl $28, %esi
    xorl %r8d, %r8d
.l159_18:
    movl -44(%rsp,%rsi), %r9d
    imulq %rdx, %r9
    movl -88(%rsp,%rsi), %r10d
    addq %r8, %r10
    addq %r9, %r10
    movl %r10d, -88(%rsp,%rsi)
    movq %r10, %r8
    shrq $32, %r8
    addq $-4, %rsi
    jne .l159_18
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
.l159_19:
    leaq (%rax,%rsi), %r8
    cmpq $8, %r8
    jg .l159_20
    leaq (%rax,%rsi), %r9
    addq $-8, %r9
    movl -4(%rdx,%rsi,4), %r8d
    shlq $32, %r8
    testq %r9, %r9
    je .l159_21
    movl (%rdx,%rsi,4), %r9d
    jmp .l159_22
.l159_20:
    xorl %r8d, %r8d
.l159_21:
    xorl %r9d, %r9d
.l159_22:
    movl %r9d, %r9d
    orq %r8, %r9
    shlq %cl, %r9
    shrq $32, %r9
    movl %r9d, -120(%rsp,%rsi,4)
    incq %rsi
    cmpq $5, %rsi
    jne .l159_19
    movl -120(%rsp), %ecx
    movl -116(%rsp), %eax
    testl %eax, %eax
    js .l159_23
    movl %eax, %edx
    jmp .l159_24
.l159_23:
    xorl %edx, %edx
.l159_25:
    notl -116(%rsp,%rdx,4)
    incq %rdx
    cmpq $4, %rdx
    jne .l159_25
    incl %ecx
    movl -116(%rsp), %edx
.l159_24:
    testl %eax, %eax
    movl %edx, %eax
    cvtsi2sd %rax, %xmm3
    setns %dl
    mulsd .l159_26(%rip), %xmm3
    movl -112(%rsp), %eax
    cvtsi2sd %rax, %xmm2
    mulsd .l159_27(%rip), %xmm2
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
    mulsd .l159_28(%rip), %xmm5
    subsd %xmm4, %xmm2
    movl -104(%rsp), %eax
    cvtsi2sd %rax, %xmm6
    addsd %xmm3, %xmm2
    mulsd .l159_29(%rip), %xmm6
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
    movsd .l159_30(%rip), %xmm4
    movapd %xmm3, %xmm1
    mulsd %xmm4, %xmm1
    movsd .l159_10(%rip), %xmm5
    mulsd %xmm3, %xmm5
    movapd %xmm5, %xmm6
    subsd %xmm3, %xmm6
    subsd %xmm6, %xmm5
    movapd %xmm3, %xmm6
    subsd %xmm5, %xmm6
    movsd .l159_31(%rip), %xmm7
    movapd %xmm5, %xmm8
    mulsd %xmm7, %xmm8
    subsd %xmm1, %xmm8
    movsd .l159_32(%rip), %xmm9
    mulsd %xmm9, %xmm5
    subsd %xmm5, %xmm8
    mulsd %xmm6, %xmm7
    addsd %xmm8, %xmm7
    mulsd %xmm9, %xmm6
    subsd %xmm6, %xmm7
    mulsd .l159_33(%rip), %xmm3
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
    jne .l159_34
    movapd .l159_13(%rip), %xmm0
    xorpd %xmm0, %xmm3
    xorpd %xmm0, %xmm1
.l159_34:
    movsd %xmm3, (%rdi)
    movsd %xmm1, 8(%rdi)
.l159_14:
    andl $3, %eax
    retq
    .section .rodata
    .balign 16
.l159_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l159_1:
    .quad 0x3fe921fb54442d18
.l159_3:
    .quad 0x4130000000000000
.l159_5:
    .quad 0x3fe45f306dc9c883
.l159_6:
    .quad 0x3fe0000000000000
.l159_7:
    .quad 0xbff921fb54400000
.l159_8:
    .quad 0xbdd0b4611a600000
.l159_9:
    .quad 0x3ba3198a2e037073
.l159_10:
    .quad 0x41a0000002000000
.l159_11:
    .quad 0x3ba3198a30000000
.l159_12:
    .quad 0x39efc8f8d0000000
.l159_13:
    .quad 0x8000000000000000, 0x8000000000000000
.l159_26:
    .quad 0x3df0000000000000
.l159_27:
    .quad 0x3bf0000000000000
.l159_28:
    .quad 0x39f0000000000000
.l159_29:
    .quad 0x37f0000000000000
.l159_30:
    .quad 0x3ff921fb54442d18
.l159_31:
    .quad 0x3ff921fb58000000
.l159_32:
    .quad 0x3e4dde9740000000
.l159_33:
    .quad 0x3c91a62633145c07
    .balign 4

__lasm_sin:
    movapd %xmm0, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l160_0(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l160_1(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l160_2(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l160_3(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l160_4(%rip), %xmm3
    movapd %xmm2, %xmm4
    mulsd %xmm2, %xmm3
    addsd .l160_5(%rip), %xmm3
    mulsd %xmm0, %xmm4
    mulsd %xmm2, %xmm3
    addsd .l160_6(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l160_7(%rip), %xmm3
    mulsd %xmm4, %xmm3
    mulsd .l160_8(%rip), %xmm2
    addsd .l160_9(%rip), %xmm2
    mulsd %xmm1, %xmm2
    addsd %xmm3, %xmm2
    addsd %xmm2, %xmm0
    retq
    .section .rodata
    .balign 8
.l160_0:
    .quad 0x3ce952c77030ad4a
.l160_1:
    .quad 0xbd6ae7f3e733b81f
.l160_2:
    .quad 0x3de6124613a86d09
.l160_3:
    .quad 0xbe5ae64567f544e4
.l160_4:
    .quad 0x3ec71de3a556c734
.l160_5:
    .quad 0xbf2a01a01a01a01a
.l160_6:
    .quad 0x3f81111111111111
.l160_7:
    .quad 0xbfc5555555555555
.l160_8:
    .quad 0xbfe0000000000000
.l160_9:
    .quad 0x3ff0000000000000
    .balign 4

__lasm_cos:
    movapd %xmm0, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l161_0(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l161_1(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l161_2(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l161_3(%rip), %xmm3
    mulsd %xmm0, %xmm1
    mulsd %xmm2, %xmm3
    addsd .l161_4(%rip), %xmm3
    movapd %xmm2, %xmm0
    mulsd %xmm2, %xmm3
    addsd .l161_5(%rip), %xmm3
    mulsd %xmm2, %xmm0
    mulsd %xmm2, %xmm3
    addsd .l161_6(%rip), %xmm3
    mulsd %xmm0, %xmm3
    mulsd .l161_7(%rip), %xmm2
    movsd .l161_8(%rip), %xmm0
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
.l161_0:
    .quad 0x3d2ae7f3e733b81f
.l161_1:
    .quad 0xbda93974a8c07c9d
.l161_2:
    .quad 0x3e21eed8eff8d898
.l161_3:
    .quad 0xbe927e4fb7789f5c
.l161_4:
    .quad 0x3efa01a01a01a01a
.l161_5:
    .quad 0xbf56c16c16c16c17
.l161_6:
    .quad 0x3fa5555555555555
.l161_7:
    .quad 0xbfe0000000000000
.l161_8:
    .quad 0x3ff0000000000000
    .balign 4

sin:
    movapd .l162_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l162_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l162_2
    movsd .l162_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    ja .l162_4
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
    jne .l162_5
    callq __lasm_sin
    jmp .l162_6
.l162_2:
    movapd %xmm0, %xmm1
    cmpunordsd %xmm0, %xmm1
    andpd %xmm1, %xmm0
    movsd .l162_7(%rip), %xmm2
    andnpd %xmm2, %xmm1
    orpd %xmm1, %xmm0
    retq
.l162_5:
    callq __lasm_cos
.l162_6:
    cmpl $2, %ebx
    jb .l162_8
    xorpd .l162_9(%rip), %xmm0
.l162_8:
    addq $24, %rsp
    popq %rbx
    popq %r14
.l162_4:
    retq
    .section .rodata
    .balign 16
.l162_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l162_1:
    .quad 0x7ff0000000000000
.l162_3:
    .quad 0x3e40000000000000
.l162_7:
    .quad 0x7ff8000000000000
.l162_9:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

cos:
    movapd %xmm0, %xmm1
    movapd .l163_0(%rip), %xmm0
    andpd %xmm1, %xmm0
    movsd .l163_1(%rip), %xmm2
    ucomisd %xmm0, %xmm2
    jbe .l163_2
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
    jne .l163_3
    callq __lasm_cos
    jmp .l163_4
.l163_2:
    movapd %xmm1, %xmm0
    cmpunordsd %xmm1, %xmm0
    andpd %xmm0, %xmm1
    movsd .l163_5(%rip), %xmm2
    andnpd %xmm2, %xmm0
    orpd %xmm1, %xmm0
    retq
.l163_3:
    callq __lasm_sin
.l163_4:
    testb $2, %bpl
    je .l163_6
    xorps .l163_7(%rip), %xmm0
.l163_6:
    addq $24, %rsp
    popq %rbx
    popq %rbp
    retq
    .section .rodata
    .balign 16
.l163_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l163_1:
    .quad 0x7ff0000000000000
.l163_5:
    .quad 0x7ff8000000000000
.l163_7:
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
    movapd .l164_0(%rip), %xmm2
    andpd %xmm0, %xmm2
    movsd .l164_1(%rip), %xmm1
    ucomisd %xmm2, %xmm1
    jbe .l164_2
    leaq 56(%rsp), %r15
    movapd %xmm0, 32(%rsp)
    movq %r15, %rdi
    movapd %xmm2, 16(%rsp)
    callq __lasm_quarters
    movl %eax, %ebp
    movsd .l164_3(%rip), %xmm0
    ucomisd 16(%rsp), %xmm0
    movsd (%r15), %xmm0
    movsd 8(%r15), %xmm1
    ja .l164_4
    movsd %xmm0, 16(%rsp)
    movsd 16(%rsp), %xmm0
    movsd %xmm1, 8(%rsp)
    movsd 8(%rsp), %xmm1
    callq __lasm_sin
    movsd 8(%rsp), %xmm1
    movaps %xmm0, 32(%rsp)
    movsd 16(%rsp), %xmm0
.l164_4:
    callq __lasm_cos
    testb $1, %bpl
    je .l164_5
    movapd %xmm0, %xmm1
    movapd 32(%rsp), %xmm2
    jmp .l164_6
.l164_2:
    movapd %xmm0, %xmm2
    cmpunordsd %xmm0, %xmm2
    andpd %xmm2, %xmm0
    movsd .l164_7(%rip), %xmm1
    andnpd %xmm1, %xmm2
    orpd %xmm0, %xmm2
    movlpd %xmm2, (%rbx)
    movlpd %xmm2, (%r14)
    jmp .l164_8
.l164_5:
    movapd 32(%rsp), %xmm1
    movapd %xmm0, %xmm2
.l164_6:
    movapd .l164_9(%rip), %xmm0
    cmpl $2, %ebp
    jb .l164_10
    xorpd %xmm0, %xmm1
.l164_10:
    movsd %xmm1, (%r14)
    incl %ebp
    testb $2, %bpl
    je .l164_11
    xorpd %xmm0, %xmm2
.l164_11:
    movsd %xmm2, (%rbx)
.l164_8:
    addq $72, %rsp
    popq %rbx
    popq %r14
    popq %r15
    popq %rbp
    retq
    .section .rodata
    .balign 16
.l164_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l164_1:
    .quad 0x7ff0000000000000
.l164_3:
    .quad 0x3e40000000000000
.l164_7:
    .quad 0x7ff8000000000000
.l164_9:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

tan:
    movapd .l165_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l165_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l165_2
    movsd .l165_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    ja .l165_4
    pushq %rbx
    subq $16, %rsp
    movq %rsp, %rbx
    movq %rbx, %rdi
    callq __lasm_quarters
    movsd (%rbx), %xmm0
    movapd %xmm0, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l165_5(%rip), %xmm1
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
    movsd .l165_6(%rip), %xmm4
    mulsd %xmm2, %xmm4
    addsd .l165_7(%rip), %xmm4
    movapd %xmm0, %xmm6
    mulsd %xmm2, %xmm4
    addsd .l165_8(%rip), %xmm4
    mulsd %xmm2, %xmm6
    mulsd %xmm2, %xmm4
    addsd .l165_9(%rip), %xmm4
    mulsd %xmm2, %xmm4
    addsd .l165_10(%rip), %xmm4
    mulsd %xmm2, %xmm4
    addsd .l165_11(%rip), %xmm4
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
    addsd .l165_12(%rip), %xmm4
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
    movsd .l165_13(%rip), %xmm8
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
    movsd .l165_14(%rip), %xmm8
    mulsd %xmm8, %xmm5
    movapd %xmm4, %xmm6
    addsd %xmm13, %xmm6
    movapd %xmm6, %xmm7
    subsd %xmm13, %xmm7
    movapd %xmm6, %xmm9
    subsd %xmm7, %xmm9
    subsd %xmm9, %xmm13
    movsd .l165_15(%rip), %xmm9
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
    movsd .l165_16(%rip), %xmm10
    mulsd %xmm2, %xmm10
    addsd .l165_17(%rip), %xmm10
    subsd %xmm12, %xmm11
    mulsd %xmm2, %xmm10
    addsd .l165_18(%rip), %xmm10
    addsd %xmm13, %xmm11
    mulsd %xmm2, %xmm10
    addsd %xmm6, %xmm11
    movapd %xmm4, %xmm6
    addsd %xmm11, %xmm6
    subsd %xmm6, %xmm4
    addsd .l165_19(%rip), %xmm10
    addsd %xmm11, %xmm4
    mulsd %xmm2, %xmm10
    addsd .l165_20(%rip), %xmm10
    mulsd %xmm2, %xmm10
    addsd .l165_21(%rip), %xmm10
    mulsd %xmm2, %xmm10
    mulsd %xmm2, %xmm2
    addsd .l165_22(%rip), %xmm10
    mulsd %xmm2, %xmm10
    movsd .l165_23(%rip), %xmm2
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
    jne .l165_24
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
    jmp .l165_25
.l165_2:
    movapd %xmm0, %xmm1
    cmpunordsd %xmm0, %xmm1
    andpd %xmm1, %xmm0
    movsd .l165_26(%rip), %xmm2
    andnpd %xmm2, %xmm1
    orpd %xmm1, %xmm0
    retq
.l165_24:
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
    xorpd .l165_27(%rip), %xmm0
.l165_25:
    addq $16, %rsp
    popq %rbx
.l165_4:
    retq
    .section .rodata
    .balign 16
.l165_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l165_1:
    .quad 0x7ff0000000000000
.l165_3:
    .quad 0x3e40000000000000
.l165_5:
    .quad 0x41a0000002000000
.l165_6:
    .quad 0x3ce952c77030ad4a
.l165_7:
    .quad 0xbd6ae7f3e733b81f
.l165_8:
    .quad 0x3de6124613a86d09
.l165_9:
    .quad 0xbe5ae64567f544e4
.l165_10:
    .quad 0x3ec71de3a556c734
.l165_11:
    .quad 0xbf2a01a01a01a01a
.l165_12:
    .quad 0x3f81111111111111
.l165_13:
    .quad 0xc018000000000000
.l165_14:
    .quad 0xbfe0000000000000
.l165_15:
    .quad 0x3ff0000000000000
.l165_16:
    .quad 0x3d2ae7f3e733b81f
.l165_17:
    .quad 0xbda93974a8c07c9d
.l165_18:
    .quad 0x3e21eed8eff8d898
.l165_19:
    .quad 0xbe927e4fb7789f5c
.l165_20:
    .quad 0x3efa01a01a01a01a
.l165_21:
    .quad 0xbf56c16c16c16c17
.l165_22:
    .quad 0x3fa5555555555555
.l165_23:
    .quad 0xbff0000000000000
.l165_26:
    .quad 0x7ff8000000000000
.l165_27:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

__lasm_atan:
    ucomisd .l166_0(%rip), %xmm0
    jbe .l166_1
    movsd .l166_0(%rip), %xmm4
    movapd %xmm4, %xmm3
    divsd %xmm0, %xmm3
    movapd %xmm3, %xmm2
    mulsd %xmm0, %xmm2
    movsd .l166_2(%rip), %xmm5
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
    jmp .l166_3
.l166_1:
    movapd %xmm0, %xmm2
.l166_3:
    movsd .l166_4(%rip), %xmm3
    mulsd %xmm2, %xmm3
    addsd .l166_5(%rip), %xmm3
    cvttsd2si %xmm3, %eax
    testl %eax, %eax
    je .l166_6
    xorps %xmm6, %xmm6
    cvtsi2sd %eax, %xmm6
    mulsd .l166_7(%rip), %xmm6
    movapd .l166_8(%rip), %xmm4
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
    movsd .l166_0(%rip), %xmm1
    movapd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    movsd .l166_9(%rip), %xmm8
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
    movsd .l166_2(%rip), %xmm7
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
.l166_6:
    cltq
    shlq $4, %rax
    ucomisd .l166_0(%rip), %xmm0
    movapd %xmm2, %xmm0
    mulsd %xmm2, %xmm0
    movsd .l166_10(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l166_11(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l166_12(%rip), %xmm3
    mulsd %xmm0, %xmm3
    addsd .l166_13(%rip), %xmm3
    movapd %xmm2, %xmm4
    mulsd %xmm0, %xmm3
    addsd .l166_14(%rip), %xmm3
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
    jbe .l166_15
    movapd .l166_8(%rip), %xmm2
    xorpd %xmm0, %xmm2
    movsd .l166_16(%rip), %xmm3
    movsd .l166_17(%rip), %xmm4
    subsd %xmm1, %xmm4
    movapd %xmm3, %xmm1
    subsd %xmm0, %xmm1
    movsd .l166_18(%rip), %xmm0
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
.l166_15:
    retq
    .section .rodata
    .balign 8
.l166_0:
    .quad 0x3ff0000000000000
.l166_2:
    .quad 0x41a0000002000000
.l166_4:
    .quad 0x4030000000000000
.l166_5:
    .quad 0x3fe0000000000000
.l166_7:
    .quad 0x3fb0000000000000
    .balign 16
.l166_8:
    .quad 0x8000000000000000, 0x8000000000000000
.l166_9:
    .quad 0xbff0000000000000
.l166_10:
    .quad 0xbfb745d1745d1746
.l166_11:
    .quad 0x3fbc71c71c71c71c
.l166_12:
    .quad 0xbfc2492492492492
.l166_13:
    .quad 0x3fc999999999999a
.l166_14:
    .quad 0xbfd5555555555555
.l166_16:
    .quad 0x3ff921fb54442d18
.l166_17:
    .quad 0x3c91a62633145c07
.l166_18:
    .quad 0xbff921fb54442d18
    .balign 4

atan:
    movapd %xmm0, %xmm2
    ucomisd %xmm0, %xmm0
    jp .l167_0
    movapd .l167_1(%rip), %xmm0
    andpd %xmm2, %xmm0
    movsd .l167_2(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    ja .l167_0
    ucomisd .l167_3(%rip), %xmm0
    jbe .l167_4
    andpd .l167_5(%rip), %xmm2
    orpd .l167_6(%rip), %xmm2
.l167_0:
    movapd %xmm2, %xmm0
    retq
.l167_4:
    subq $24, %rsp
    xorpd %xmm1, %xmm1
    movapd %xmm2, (%rsp)
    callq __lasm_atan
    andpd .l167_1(%rip), %xmm0
    movapd (%rsp), %xmm1
    andpd .l167_5(%rip), %xmm1
    orpd %xmm1, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l167_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l167_2:
    .quad 0x3e40000000000000
.l167_3:
    .quad 0x43b0000000000000
.l167_5:
    .quad 0x8000000000000000, 0x8000000000000000
.l167_6:
    .quad 0x3ff921fb54442d18, 0x3ff921fb54442d18
    .balign 4

atan2:
    pushq %rbx
    subq $16, %rsp
    movapd %xmm0, %xmm6
    ucomisd %xmm0, %xmm1
    jp .l168_0
    movq %xmm1, %rbx
    xorpd %xmm0, %xmm0
    ucomisd %xmm0, %xmm6
    jne .l168_1
    jp .l168_1
    testq %rbx, %rbx
    jns .l168_2
.l168_3:
    andpd .l168_4(%rip), %xmm6
    orpd .l168_5(%rip), %xmm6
    jmp .l168_2
.l168_1:
    ucomisd %xmm0, %xmm1
    jne .l168_6
    jp .l168_6
    andpd .l168_4(%rip), %xmm6
    orpd .l168_7(%rip), %xmm6
    jmp .l168_2
.l168_6:
    movapd .l168_8(%rip), %xmm0
    movapd %xmm6, %xmm2
    andpd %xmm0, %xmm2
    andpd %xmm1, %xmm0
    ucomisd .l168_9(%rip), %xmm2
    jae .l168_10
    ucomisd .l168_9(%rip), %xmm0
    jae .l168_10
    ucomisd .l168_11(%rip), %xmm2
    ja .l168_12
    ucomisd .l168_11(%rip), %xmm0
    ja .l168_12
    movsd .l168_13(%rip), %xmm3
    ucomisd %xmm2, %xmm3
    ja .l168_14
    ucomisd %xmm0, %xmm3
    jbe .l168_15
.l168_14:
    movsd .l168_11(%rip), %xmm3
    jmp .l168_16
.l168_10:
    movsd .l168_9(%rip), %xmm3
    xorl %eax, %eax
    ucomisd %xmm3, %xmm0
    setb %al
    movapd %xmm3, %xmm0
    cmpnlesd %xmm2, %xmm0
    movsd .l168_17(,%rax,8), %xmm1
    andnpd %xmm1, %xmm0
    movapd %xmm0, %xmm1
    jb .l168_18
    movsd .l168_19(%rip), %xmm1
.l168_18:
    ucomisd %xmm3, %xmm2
    jae .l168_20
    movsd .l168_21(%rip), %xmm1
.l168_20:
    testq %rbx, %rbx
    js .l168_22
    movapd %xmm0, %xmm1
.l168_22:
    andpd .l168_8(%rip), %xmm1
    andpd .l168_4(%rip), %xmm6
    orpd %xmm1, %xmm6
    jmp .l168_2
.l168_12:
    movsd .l168_23(%rip), %xmm3
.l168_16:
    mulsd %xmm3, %xmm2
    mulsd %xmm3, %xmm0
.l168_15:
    movsd .l168_24(%rip), %xmm3
    mulsd %xmm0, %xmm3
    ucomisd %xmm2, %xmm3
    jbe .l168_25
    testq %rbx, %rbx
    js .l168_3
    divsd %xmm1, %xmm6
.l168_2:
    movapd %xmm6, %xmm0
.l168_26:
    addq $16, %rsp
    popq %rbx
    retq
.l168_25:
    movsd .l168_27(%rip), %xmm1
    mulsd %xmm0, %xmm1
    ucomisd %xmm1, %xmm2
    jbe .l168_28
    movsd .l168_29(%rip), %xmm1
    movsd .l168_30(%rip), %xmm0
    jmp .l168_31
.l168_28:
    movapd %xmm2, %xmm1
    divsd %xmm0, %xmm1
    movapd %xmm0, %xmm3
    mulsd %xmm1, %xmm3
    movsd .l168_32(%rip), %xmm4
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
.l168_31:
    testq %rbx, %rbx
    jns .l168_33
    movapd .l168_4(%rip), %xmm2
    xorpd %xmm0, %xmm2
    movsd .l168_21(%rip), %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movsd .l168_34(%rip), %xmm5
    addsd %xmm4, %xmm5
    subsd %xmm5, %xmm2
    subsd %xmm4, %xmm5
    addsd %xmm3, %xmm5
    addsd %xmm2, %xmm5
    movsd .l168_35(%rip), %xmm0
    subsd %xmm1, %xmm0
    addsd %xmm5, %xmm0
    addsd %xmm4, %xmm0
.l168_33:
    andpd .l168_4(%rip), %xmm6
    andpd .l168_8(%rip), %xmm0
    orpd %xmm6, %xmm0
    jmp .l168_26
.l168_0:
    addsd %xmm1, %xmm6
    jmp .l168_2
    .section .rodata
.l168_4:
    .quad 0x8000000000000000, 0x8000000000000000
.l168_5:
    .quad 0x400921fb54442d18, 0x400921fb54442d18
.l168_7:
    .quad 0x3ff921fb54442d18, 0x3ff921fb54442d18
    .balign 16
.l168_8:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l168_9:
    .quad 0x7ff0000000000000
.l168_11:
    .quad 0x5f30000000000000
.l168_13:
    .quad 0x26f0000000000000
.l168_17:
    .quad 0x3fe921fb54442d18, 0x3ff921fb54442d18
.l168_19:
    .quad 0x4002d97c7f3321d2
.l168_21:
    .quad 0x400921fb54442d18
.l168_23:
    .quad 0x1a70000000000000
.l168_24:
    .quad 0x3c30000000000000
.l168_27:
    .quad 0x43b0000000000000
.l168_29:
    .quad 0x3c91a62633145c07
.l168_30:
    .quad 0x3ff921fb54442d18
.l168_32:
    .quad 0x41a0000002000000
.l168_34:
    .quad 0xc00921fb54442d18
.l168_35:
    .quad 0x3ca1a62633145c07
    .balign 4

asin:
    movapd %xmm0, %xmm8
    movapd .l169_0(%rip), %xmm2
    andpd %xmm0, %xmm2
    movsd .l169_1(%rip), %xmm1
    ucomisd %xmm2, %xmm1
    jae .l169_2
    movapd %xmm8, %xmm0
    cmpunordsd %xmm8, %xmm0
    andpd %xmm0, %xmm8
    movsd .l169_3(%rip), %xmm1
    andnpd %xmm1, %xmm0
    orpd %xmm0, %xmm8
    jmp .l169_4
.l169_2:
    movsd .l169_5(%rip), %xmm0
    ucomisd %xmm2, %xmm0
    jbe .l169_6
.l169_4:
    movapd %xmm8, %xmm0
    retq
.l169_6:
    movapd %xmm8, %xmm3
    mulsd %xmm8, %xmm3
    movsd .l169_7(%rip), %xmm0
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
    xorpd .l169_8(%rip), %xmm3
    movsd .l169_9(%rip), %xmm5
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
    jne .l169_10
    jnp .l169_11
.l169_10:
    xorps %xmm1, %xmm1
    sqrtsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l169_7(%rip), %xmm5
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
.l169_11:
    subq $24, %rsp
    movsd .l169_12(%rip), %xmm1
    mulsd %xmm3, %xmm1
    ucomisd %xmm1, %xmm2
    jbe .l169_13
    movsd .l169_14(%rip), %xmm0
    jmp .l169_15
.l169_13:
    movapd %xmm2, %xmm1
    divsd %xmm3, %xmm1
    movapd %xmm3, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l169_7(%rip), %xmm5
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
.l169_15:
    andpd .l169_8(%rip), %xmm8
    andpd .l169_0(%rip), %xmm0
    orpd %xmm8, %xmm0
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l169_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l169_1:
    .quad 0x3ff0000000000000
.l169_3:
    .quad 0x7ff8000000000000
.l169_5:
    .quad 0x3e40000000000000
.l169_7:
    .quad 0x41a0000002000000
.l169_8:
    .quad 0x8000000000000000, 0x8000000000000000
.l169_9:
    .quad 0xbff0000000000000
.l169_12:
    .quad 0x43b0000000000000
.l169_14:
    .quad 0x3ff921fb54442d18
    .balign 4

acos:
    subq $24, %rsp
    movapd %xmm0, %xmm10
    movapd .l170_0(%rip), %xmm0
    andpd %xmm10, %xmm0
    movsd .l170_1(%rip), %xmm5
    ucomisd %xmm0, %xmm5
    jae .l170_2
    movapd %xmm10, %xmm0
    cmpunordsd %xmm10, %xmm0
    andpd %xmm0, %xmm10
    movsd .l170_3(%rip), %xmm1
    andnpd %xmm1, %xmm0
    orpd %xmm10, %xmm0
    jmp .l170_4
.l170_2:
    movsd .l170_5(%rip), %xmm1
    ucomisd %xmm0, %xmm1
    jbe .l170_6
    movsd .l170_7(%rip), %xmm0
    jmp .l170_4
.l170_6:
    ucomisd .l170_8(%rip), %xmm0
    jbe .l170_9
    movapd .l170_10(%rip), %xmm4
    xorpd %xmm0, %xmm4
    movapd %xmm5, %xmm2
    subsd %xmm0, %xmm2
    movsd .l170_11(%rip), %xmm1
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
    movsd .l170_12(%rip), %xmm5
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
    jmp .l170_13
.l170_9:
    movapd %xmm10, %xmm1
    mulsd %xmm10, %xmm1
    movsd .l170_12(%rip), %xmm2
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
    xorpd .l170_10(%rip), %xmm1
    movsd .l170_11(%rip), %xmm4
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
.l170_13:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm3
    jne .l170_14
    jnp .l170_15
.l170_14:
    xorps %xmm1, %xmm1
    sqrtsd %xmm3, %xmm1
    movapd %xmm1, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l170_12(%rip), %xmm5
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
.l170_15:
    movsd .l170_16(%rip), %xmm1
    mulsd %xmm0, %xmm1
    ucomisd %xmm1, %xmm3
    jbe .l170_17
    movsd .l170_18(%rip), %xmm1
    movsd .l170_7(%rip), %xmm0
    jmp .l170_19
.l170_17:
    movapd %xmm3, %xmm1
    divsd %xmm0, %xmm1
    movapd %xmm0, %xmm4
    mulsd %xmm1, %xmm4
    movsd .l170_12(%rip), %xmm5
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
    movsd .l170_20(%rip), %xmm3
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
.l170_19:
    xorpd %xmm2, %xmm2
    ucomisd %xmm10, %xmm2
    jbe .l170_4
    movapd .l170_10(%rip), %xmm2
    xorpd %xmm0, %xmm2
    movsd .l170_21(%rip), %xmm3
    movapd %xmm3, %xmm4
    subsd %xmm0, %xmm4
    movsd .l170_22(%rip), %xmm5
    addsd %xmm4, %xmm5
    subsd %xmm5, %xmm2
    subsd %xmm4, %xmm5
    addsd %xmm3, %xmm5
    addsd %xmm2, %xmm5
    movsd .l170_23(%rip), %xmm0
    subsd %xmm1, %xmm0
    addsd %xmm5, %xmm0
    addsd %xmm4, %xmm0
.l170_4:
    addq $24, %rsp
    retq
    .section .rodata
    .balign 16
.l170_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l170_1:
    .quad 0x3ff0000000000000
.l170_3:
    .quad 0x7ff8000000000000
.l170_5:
    .quad 0x3c30000000000000
.l170_7:
    .quad 0x3ff921fb54442d18
.l170_8:
    .quad 0x3fe0000000000000
.l170_10:
    .quad 0x8000000000000000, 0x8000000000000000
.l170_11:
    .quad 0xbff0000000000000
.l170_12:
    .quad 0x41a0000002000000
.l170_16:
    .quad 0x43b0000000000000
.l170_18:
    .quad 0x3c91a62633145c07
.l170_20:
    .quad 0x8000000000000000
.l170_21:
    .quad 0x400921fb54442d18
.l170_22:
    .quad 0xc00921fb54442d18
.l170_23:
    .quad 0x3ca1a62633145c07
    .balign 4

hypot:
    movapd %xmm0, %xmm2
    movapd .l171_0(%rip), %xmm4
    movapd %xmm0, %xmm3
    andpd %xmm4, %xmm3
    movsd .l171_1(%rip), %xmm0
    ucomisd %xmm0, %xmm3
    jae .l171_2
    andpd %xmm1, %xmm4
    ucomisd .l171_1(%rip), %xmm4
    jae .l171_2
    ucomisd %xmm1, %xmm2
    jp .l171_3
    movapd %xmm3, %xmm1
    minsd %xmm4, %xmm1
    movapd %xmm4, %xmm2
    maxsd %xmm3, %xmm2
    movsd .l171_4(%rip), %xmm0
    mulsd %xmm2, %xmm0
    ucomisd %xmm1, %xmm0
    jae .l171_3
    ucomisd .l171_5(%rip), %xmm2
    jbe .l171_6
    movsd .l171_7(%rip), %xmm0
    mulsd %xmm0, %xmm2
    mulsd %xmm0, %xmm1
    movsd .l171_8(%rip), %xmm0
    jmp .l171_9
.l171_3:
    addsd %xmm4, %xmm3
    movapd %xmm3, %xmm0
    retq
.l171_6:
    movsd .l171_10(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l171_11
    movsd .l171_8(%rip), %xmm0
    mulsd %xmm0, %xmm2
    mulsd %xmm0, %xmm1
    movsd .l171_7(%rip), %xmm0
    jmp .l171_9
.l171_11:
    movsd .l171_12(%rip), %xmm0
.l171_9:
    movapd %xmm2, %xmm3
    mulsd %xmm2, %xmm3
    movsd .l171_13(%rip), %xmm4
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
    jne .l171_14
    jnp .l171_15
.l171_14:
    subsd %xmm1, %xmm4
    addsd %xmm4, %xmm2
    xorps %xmm3, %xmm3
    sqrtsd %xmm1, %xmm3
    movapd %xmm3, %xmm4
    mulsd %xmm3, %xmm4
    movsd .l171_13(%rip), %xmm5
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
.l171_15:
    mulsd %xmm1, %xmm0
.l171_2:
    retq
    .section .rodata
    .balign 16
.l171_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l171_1:
    .quad 0x7ff0000000000000
.l171_4:
    .quad 0x3c30000000000000
.l171_5:
    .quad 0x5f30000000000000
.l171_7:
    .quad 0x1a70000000000000
.l171_8:
    .quad 0x6570000000000000
.l171_10:
    .quad 0x26f0000000000000
.l171_12:
    .quad 0x3ff0000000000000
.l171_13:
    .quad 0x41a0000002000000
    .balign 4

hypotf:
    cvtss2sd %xmm0, %xmm2
    movaps .l172_0(%rip), %xmm3
    andps %xmm2, %xmm3
    movss .l172_1(%rip), %xmm0
    ucomisd .l172_2(%rip), %xmm3
    jb .l172_3
.l172_4:
    retq
.l172_3:
    cvtss2sd %xmm1, %xmm1
    movaps .l172_0(%rip), %xmm3
    andps %xmm1, %xmm3
    ucomisd .l172_2(%rip), %xmm3
    jae .l172_4
    mulsd %xmm2, %xmm2
    mulsd %xmm1, %xmm1
    addsd %xmm2, %xmm1
    xorps %xmm0, %xmm0
    sqrtsd %xmm1, %xmm0
    cvtsd2ss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 16
.l172_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 4
.l172_1:
    .long 0x7f800000
    .balign 8
.l172_2:
    .quad 0x7ff0000000000000
    .balign 4

fmod:
    movapd %xmm0, %xmm4
    ucomisd %xmm1, %xmm0
    jp .l173_0
    movapd .l173_1(%rip), %xmm2
    andpd %xmm4, %xmm2
    ucomisd .l173_2(%rip), %xmm2
    movsd .l173_3(%rip), %xmm0
    jae .l173_4
    xorpd %xmm3, %xmm3
    ucomisd %xmm3, %xmm1
    jne .l173_5
    jnp .l173_4
.l173_5:
    andpd .l173_1(%rip), %xmm1
    movsd .l173_2(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l173_6
    movq %xmm2, %rax
    movq %xmm1, %rdx
    cmpq %rax, %rdx
    ja .l173_6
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
.l173_7:
    cmpq %rsi, %r9
    jae .l173_8
    decl %ecx
    leaq -1(,%rax,2), %r9
    addq %rax, %rax
    jmp .l173_7
.l173_8:
    andq %rsi, %rdx
    testl %r8d, %r8d
    je .l173_9
    addq %rdx, %rsi
    incq %rsi
    jmp .l173_10
.l173_9:
    leaq (%rdx,%rdx), %rsi
    decl %edi
    shrq $51, %rdx
    movq %rsi, %rdx
    je .l173_9
.l173_10:
    cmpl %ecx, %edi
    jle .l173_11
.l173_6:
    movapd %xmm4, %xmm0
    retq
.l173_11:
    subq $24, %rsp
    xorl %edx, %edx
    cmpq %rsi, %rax
    cmovaeq %rsi, %rdx
    subq %rdx, %rax
    movl %edi, %edx
    subl %ecx, %edx
    movaps %xmm4, (%rsp)
    je .l173_12
.l173_13:
    addq %rax, %rax
    cmpq %rsi, %rax
    jb .l173_14
    movq %rsi, %rcx
    jmp .l173_15
.l173_14:
    xorl %ecx, %ecx
.l173_15:
    subq %rcx, %rax
    incl %edx
    jne .l173_13
.l173_12:
    movq %rax, %xmm0
    punpckldq .l173_16(%rip), %xmm0
    subpd .l173_17(%rip), %xmm0
    haddpd %xmm0, %xmm0
    addl $-1075, %edi
    callq scalbn
    movapd (%rsp), %xmm1
    andpd .l173_18(%rip), %xmm1
    orpd .l173_19(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movapd %xmm1, %xmm0
    addq $24, %rsp
.l173_4:
    retq
.l173_0:
    addsd %xmm1, %xmm4
    jmp .l173_6
    .section .rodata
    .balign 16
.l173_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l173_2:
    .quad 0x7ff0000000000000
.l173_3:
    .quad 0x7ff8000000000000
.l173_16:
    .long 1127219200, 1160773632, 0, 0
.l173_17:
    .quad 0x4330000000000000, 0x4530000000000000
.l173_18:
    .quad 0x8000000000000000, 0x8000000000000000
.l173_19:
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
    jp .l174_0
    movapd .l174_1(%rip), %xmm2
    movapd %xmm5, %xmm4
    andpd %xmm2, %xmm4
    xorl %r15d, %r15d
    ucomisd .l174_2(%rip), %xmm4
    movsd .l174_3(%rip), %xmm0
    jae .l174_4
    xorpd %xmm3, %xmm3
    ucomisd %xmm3, %xmm1
    jne .l174_5
    jnp .l174_4
.l174_5:
    andpd %xmm1, %xmm2
    movsd .l174_2(%rip), %xmm0
    ucomisd %xmm2, %xmm0
    jbe .l174_6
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
.l174_7:
    cmpq %rcx, %r9
    jae .l174_8
    decl %edx
    leaq -1(,%rax,2), %r9
    addq %rax, %rax
    jmp .l174_7
.l174_8:
    andq %rcx, %rsi
    testl %r8d, %r8d
    je .l174_9
    addq %rsi, %rcx
    incq %rcx
    jmp .l174_10
.l174_9:
    leaq (%rsi,%rsi), %rcx
    decl %edi
    shrq $51, %rsi
    movq %rcx, %rsi
    je .l174_9
.l174_10:
    cmpl %edx, %edi
    jle .l174_11
    movapd %xmm4, %xmm0
    addsd %xmm4, %xmm0
    ucomisd %xmm2, %xmm0
    jbe .l174_6
    incl %edx
    cmpl %edi, %edx
    jl .l174_6
    andpd .l174_12(%rip), %xmm5
    orpd .l174_13(%rip), %xmm5
    subsd %xmm2, %xmm4
    mulsd %xmm5, %xmm4
    movl $1, %r15d
    movapd %xmm4, %xmm0
    jmp .l174_4
.l174_11:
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
    je .l174_14
.l174_15:
    addq %rax, %rax
    xorl %esi, %esi
    cmpq %rcx, %rax
    setae %sil
    leal (%rsi,%r15,2), %r15d
    movl $0, %edx
    cmovaeq %rcx, %rdx
    subq %rdx, %rax
    incl %r8d
    jne .l174_15
.l174_14:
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
    punpckldq .l174_16(%rip), %xmm0
    subpd .l174_17(%rip), %xmm0
    haddpd %xmm0, %xmm0
    addl $-1075, %edi
    callq scalbn
    movzbl %bpl, %eax
    movapd .l174_12(%rip), %xmm1
    movapd 16(%rsp), %xmm2
    andpd %xmm1, %xmm2
    orpd .l174_13(%rip), %xmm2
    testb %bpl, %bpl
    je .l174_18
    xorpd %xmm1, %xmm0
.l174_18:
    movaps (%rsp), %xmm1
    addl %eax, %r15d
    mulsd %xmm0, %xmm2
    andl $7, %r15d
    movapd %xmm2, %xmm0
    jmp .l174_4
.l174_0:
    addsd %xmm1, %xmm5
    xorl %r15d, %r15d
.l174_6:
    movapd %xmm5, %xmm0
.l174_4:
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
.l174_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l174_2:
    .quad 0x7ff0000000000000
.l174_3:
    .quad 0x7ff8000000000000
.l174_12:
    .quad 0x8000000000000000, 0x8000000000000000
.l174_13:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l174_16:
    .long 1127219200, 1160773632, 0, 0
.l174_17:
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
    jne .l177_0
    jp .l177_0
.l177_1:
    retq
.l177_0:
    movapd .l177_2(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l177_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l177_1
    movsd .l177_4(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l177_5
    mulsd .l177_6(%rip), %xmm0
.l177_5:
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
.l177_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l177_3:
    .quad 0x7ff0000000000000
.l177_4:
    .quad 0x0010000000000000
.l177_6:
    .quad 0x4350000000000000
    .balign 4

frexpf:
    movl $0, (%rdi)
    xorps %xmm1, %xmm1
    ucomiss %xmm1, %xmm0
    jne .l178_0
    jp .l178_0
.l178_1:
    retq
.l178_0:
    cvtss2sd %xmm0, %xmm2
    movaps .l178_2(%rip), %xmm1
    andps %xmm2, %xmm1
    movsd .l178_3(%rip), %xmm3
    ucomisd %xmm1, %xmm3
    jbe .l178_1
    movsd .l178_4(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l178_5
    mulsd .l178_6(%rip), %xmm2
.l178_5:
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
.l178_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l178_3:
    .quad 0x7ff0000000000000
.l178_4:
    .quad 0x0010000000000000
.l178_6:
    .quad 0x4350000000000000
    .balign 4

ilogb:
    movl $-2147483648, %eax
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jne .l179_0
    jp .l179_0
    retq
.l179_0:
    movapd .l179_1(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l179_2(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l179_3
    movsd .l179_4(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l179_5
    mulsd .l179_6(%rip), %xmm0
.l179_5:
    movq %xmm0, %rax
    shrq $52, %rax
    andl $2047, %eax
    leal -1077(%rax), %ecx
    addl $-1023, %eax
    ucomisd %xmm1, %xmm2
    cmoval %ecx, %eax
    retq
.l179_3:
    xorl %eax, %eax
    ucomisd %xmm0, %xmm0
    setp %al
    addl $2147483647, %eax
    retq
    .section .rodata
    .balign 16
.l179_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l179_2:
    .quad 0x7ff0000000000000
.l179_4:
    .quad 0x0010000000000000
.l179_6:
    .quad 0x4350000000000000
    .balign 4

ilogbf:
    movl $-2147483648, %eax
    xorps %xmm1, %xmm1
    ucomiss %xmm1, %xmm0
    jne .l180_0
    jp .l180_0
    retq
.l180_0:
    cvtss2sd %xmm0, %xmm2
    movaps .l180_1(%rip), %xmm1
    andps %xmm2, %xmm1
    movsd .l180_2(%rip), %xmm3
    ucomisd %xmm1, %xmm3
    jbe .l180_3
    movsd .l180_4(%rip), %xmm0
    ucomisd %xmm1, %xmm0
    jbe .l180_5
    mulsd .l180_6(%rip), %xmm2
.l180_5:
    movq %xmm2, %rax
    shrq $52, %rax
    andl $2047, %eax
    leal -1077(%rax), %ecx
    addl $-1023, %eax
    ucomisd %xmm1, %xmm0
    cmoval %ecx, %eax
    retq
.l180_3:
    xorl %eax, %eax
    ucomiss %xmm0, %xmm0
    setp %al
    addl $2147483647, %eax
    retq
    .section .rodata
    .balign 16
.l180_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l180_2:
    .quad 0x7ff0000000000000
.l180_4:
    .quad 0x0010000000000000
.l180_6:
    .quad 0x4350000000000000
    .balign 4

logb:
    xorpd %xmm1, %xmm1
    ucomisd %xmm1, %xmm0
    jne .l181_0
    jp .l181_0
    movsd .l181_1(%rip), %xmm0
    retq
.l181_0:
    movapd .l181_2(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l181_3(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l181_4
    movsd .l181_5(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l181_6
    mulsd .l181_7(%rip), %xmm0
.l181_6:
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
.l181_4:
    mulsd %xmm0, %xmm0
    retq
    .section .rodata
    .balign 8
.l181_1:
    .quad 0xfff0000000000000
    .balign 16
.l181_2:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l181_3:
    .quad 0x7ff0000000000000
.l181_5:
    .quad 0x0010000000000000
.l181_7:
    .quad 0x4350000000000000
    .balign 4

logbf:
    xorps %xmm1, %xmm1
    ucomiss %xmm1, %xmm0
    jne .l182_0
    jp .l182_0
    movsd .l182_1(%rip), %xmm0
    jmp .l182_2
.l182_0:
    cvtss2sd %xmm0, %xmm0
    movaps .l182_3(%rip), %xmm1
    andps %xmm0, %xmm1
    movsd .l182_4(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l182_5
    movsd .l182_6(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l182_7
    mulsd .l182_8(%rip), %xmm0
.l182_7:
    movq %xmm0, %rax
    shrq $52, %rax
    andl $2047, %eax
    leal -1077(%rax), %ecx
    addl $-1023, %eax
    ucomisd %xmm1, %xmm2
    cmoval %ecx, %eax
    xorps %xmm0, %xmm0
    cvtsi2sd %eax, %xmm0
    jmp .l182_2
.l182_5:
    mulsd %xmm0, %xmm0
.l182_2:
    cvtsd2ss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 8
.l182_1:
    .quad 0xfff0000000000000
    .balign 16
.l182_3:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l182_4:
    .quad 0x7ff0000000000000
.l182_6:
    .quad 0x0010000000000000
.l182_8:
    .quad 0x4350000000000000
    .balign 4

modf:
    movapd .l183_0(%rip), %xmm2
    andpd %xmm0, %xmm2
    roundsd $11, %xmm0, %xmm3
    movapd %xmm2, %xmm1
    cmpltsd .l183_1(%rip), %xmm1
    andpd %xmm1, %xmm3
    andnpd %xmm0, %xmm1
    orpd %xmm3, %xmm1
    movlpd %xmm1, (%rdi)
    ucomisd %xmm0, %xmm0
    jp .l183_2
    ucomisd .l183_3(%rip), %xmm2
    jb .l183_4
    andpd .l183_5(%rip), %xmm0
    retq
.l183_4:
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    andpd .l183_0(%rip), %xmm2
    andpd .l183_5(%rip), %xmm0
    orpd %xmm2, %xmm0
.l183_2:
    retq
    .section .rodata
    .balign 16
.l183_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l183_1:
    .quad 0x4330000000000000
.l183_3:
    .quad 0x7ff0000000000000
.l183_5:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

modff:
    cvtss2sd %xmm0, %xmm1
    movaps .l184_0(%rip), %xmm3
    andps %xmm1, %xmm3
    roundsd $11, %xmm1, %xmm4
    movaps %xmm3, %xmm2
    cmpltsd .l184_1(%rip), %xmm2
    andpd %xmm2, %xmm4
    andnpd %xmm1, %xmm2
    orpd %xmm4, %xmm2
    ucomiss %xmm0, %xmm0
    jp .l184_2
    ucomisd .l184_3(%rip), %xmm3
    jb .l184_4
    andpd .l184_5(%rip), %xmm1
    jmp .l184_2
.l184_4:
    movapd %xmm1, %xmm0
    subsd %xmm2, %xmm0
    andpd .l184_0(%rip), %xmm0
    andpd .l184_5(%rip), %xmm1
    orpd %xmm0, %xmm1
.l184_2:
    xorps %xmm0, %xmm0
    cvtsd2ss %xmm1, %xmm0
    xorps %xmm1, %xmm1
    cvtsd2ss %xmm2, %xmm1
    movss %xmm1, (%rdi)
    retq
    .section .rodata
    .balign 16
.l184_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l184_1:
    .quad 0x4330000000000000
.l184_3:
    .quad 0x7ff0000000000000
.l184_5:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

copysign:
    andps .l185_0(%rip), %xmm1
    andps .l185_1(%rip), %xmm0
    orps %xmm1, %xmm0
    retq
    .section .rodata
    .balign 16
.l185_0:
    .quad 0x8000000000000000, 0x8000000000000000
.l185_1:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 4

copysignf:
    andps .l186_0(%rip), %xmm1
    andps .l186_1(%rip), %xmm0
    orps %xmm1, %xmm0
    retq
    .section .rodata
    .balign 16
.l186_0:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
.l186_1:
    .long 0x7fffffff, 0x7fffffff, 0x7fffffff, 0x7fffffff
    .balign 4

fdim:
    ucomisd %xmm1, %xmm0
    jp .l187_0
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    cmpltsd %xmm0, %xmm1
    andpd %xmm2, %xmm1
    movapd %xmm1, %xmm0
    retq
.l187_0:
    addsd %xmm1, %xmm0
    retq

fdimf:
    ucomiss %xmm1, %xmm0
    jp .l188_0
    movaps %xmm0, %xmm2
    subss %xmm1, %xmm2
    cmpltss %xmm0, %xmm1
    andps %xmm2, %xmm1
    movaps %xmm1, %xmm0
    retq
.l188_0:
    addss %xmm1, %xmm0
    retq

nextafter:
    ucomisd %xmm1, %xmm0
    jp .l189_0
    jne .l189_1
    jnp .l189_2
.l189_1:
    xorpd %xmm2, %xmm2
    ucomisd %xmm2, %xmm0
    jne .l189_3
    jp .l189_3
    andpd .l189_4(%rip), %xmm1
    orpd .l189_5(%rip), %xmm1
    jmp .l189_2
.l189_3:
    movq %xmm0, %rax
    cmpnltpd %xmm0, %xmm2
    cmpltpd %xmm1, %xmm0
    xorpd %xmm2, %xmm0
    movq %xmm0, %rcx
    notq %rcx
    orq $1, %rcx
    addq %rax, %rcx
    movq %rcx, %xmm1
.l189_2:
    movdqa %xmm1, %xmm0
    retq
.l189_0:
    addsd %xmm0, %xmm1
    jmp .l189_2
    .section .rodata
    .balign 16
.l189_4:
    .quad 0x8000000000000000, 0x8000000000000000
.l189_5:
    .quad 0x0000000000000001, 0x0000000000000001
    .balign 4

nextafterf:
    ucomiss %xmm1, %xmm0
    jp .l190_0
    jne .l190_1
    jnp .l190_2
.l190_1:
    xorps %xmm2, %xmm2
    ucomiss %xmm2, %xmm0
    jne .l190_3
    jp .l190_3
    andps .l190_4(%rip), %xmm1
    orps .l190_5(%rip), %xmm1
    jmp .l190_2
.l190_3:
    movd %xmm0, %eax
    cmpnltps %xmm0, %xmm2
    cmpltps %xmm1, %xmm0
    xorps %xmm2, %xmm0
    movd %xmm0, %ecx
    notl %ecx
    orl $1, %ecx
    addl %eax, %ecx
    movd %ecx, %xmm1
.l190_2:
    movdqa %xmm1, %xmm0
    retq
.l190_0:
    addss %xmm0, %xmm1
    jmp .l190_2
    .section .rodata
    .balign 16
.l190_4:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
.l190_5:
    .long 0x00000001, 0x00000001, 0x00000001, 0x00000001
    .balign 4

round:
    movapd .l191_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l191_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l191_2
    xorps %xmm2, %xmm2
    roundsd $11, %xmm0, %xmm2
    movapd %xmm0, %xmm3
    subsd %xmm2, %xmm3
    movapd .l191_0(%rip), %xmm1
    movapd .l191_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l191_4(%rip), %xmm4
    andpd %xmm1, %xmm3
    movsd .l191_5(%rip), %xmm5
    cmpnlesd %xmm3, %xmm5
    movsd .l191_6(%rip), %xmm3
    andpd %xmm5, %xmm3
    andnpd %xmm4, %xmm5
    orpd %xmm3, %xmm5
    addsd %xmm2, %xmm5
    andpd %xmm1, %xmm5
    andnpd %xmm0, %xmm1
    orpd %xmm5, %xmm1
    movapd %xmm1, %xmm0
.l191_2:
    retq
    .section .rodata
    .balign 16
.l191_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l191_1:
    .quad 0x4330000000000000
.l191_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l191_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l191_5:
    .quad 0x3fe0000000000000
.l191_6:
    .quad 0x8000000000000000
    .balign 4

roundf:
    cvtss2sd %xmm0, %xmm1
    movaps .l192_0(%rip), %xmm2
    andps %xmm1, %xmm2
    movsd .l192_1(%rip), %xmm3
    ucomisd %xmm2, %xmm3
    jbe .l192_2
    xorps %xmm2, %xmm2
    roundsd $11, %xmm1, %xmm2
    movapd %xmm1, %xmm3
    subsd %xmm2, %xmm3
    andpd .l192_0(%rip), %xmm3
    xorps %xmm0, %xmm0
    cvtsd2ss %xmm1, %xmm0
    andpd .l192_3(%rip), %xmm1
    orpd .l192_4(%rip), %xmm1
    movsd .l192_5(%rip), %xmm4
    cmpnlesd %xmm3, %xmm4
    movsd .l192_6(%rip), %xmm3
    andpd %xmm4, %xmm3
    andnpd %xmm1, %xmm4
    orpd %xmm3, %xmm4
    addsd %xmm2, %xmm4
    xorps %xmm1, %xmm1
    cvtsd2ss %xmm4, %xmm1
    andps .l192_7(%rip), %xmm1
    andps .l192_8(%rip), %xmm0
    orps %xmm1, %xmm0
.l192_2:
    retq
    .section .rodata
    .balign 16
.l192_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l192_1:
    .quad 0x4330000000000000
.l192_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l192_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l192_5:
    .quad 0x3fe0000000000000
.l192_6:
    .quad 0x8000000000000000
.l192_7:
    .long 0x7fffffff, 0x7fffffff, 0x7fffffff, 0x7fffffff
.l192_8:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
    .balign 4

roundeven:
    movapd .l193_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l193_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l193_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    andpd .l193_0(%rip), %xmm2
    ucomisd .l193_3(%rip), %xmm2
    ja .l193_4
    movsd .l193_3(%rip), %xmm3
    ucomisd %xmm3, %xmm2
    jne .l193_5
    jp .l193_5
    mulsd %xmm1, %xmm3
    xorps %xmm2, %xmm2
    roundsd $11, %xmm3, %xmm2
    ucomisd %xmm3, %xmm2
    jne .l193_4
    jnp .l193_5
.l193_4:
    movapd .l193_6(%rip), %xmm2
    andpd %xmm0, %xmm2
    orpd .l193_7(%rip), %xmm2
    addsd %xmm2, %xmm1
.l193_5:
    andpd .l193_6(%rip), %xmm0
    andpd .l193_0(%rip), %xmm1
    orpd %xmm0, %xmm1
    movapd %xmm1, %xmm0
.l193_2:
    retq
    .section .rodata
    .balign 16
.l193_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l193_1:
    .quad 0x4330000000000000
.l193_3:
    .quad 0x3fe0000000000000
.l193_6:
    .quad 0x8000000000000000, 0x8000000000000000
.l193_7:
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
    movapd .l201_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l201_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l201_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd .l201_0(%rip), %xmm3
    movapd .l201_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l201_4(%rip), %xmm4
    andpd %xmm3, %xmm2
    movsd .l201_5(%rip), %xmm5
    cmpnlesd %xmm2, %xmm5
    movsd .l201_6(%rip), %xmm2
    andpd %xmm5, %xmm2
    andnpd %xmm4, %xmm5
    orpd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    andpd %xmm3, %xmm5
    andnpd %xmm0, %xmm3
    orpd %xmm5, %xmm3
    movapd %xmm3, %xmm0
.l201_2:
    cvttsd2si %xmm0, %rax
    retq
    .section .rodata
    .balign 16
.l201_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l201_1:
    .quad 0x4330000000000000
.l201_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l201_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l201_5:
    .quad 0x3fe0000000000000
.l201_6:
    .quad 0x8000000000000000
    .balign 4

lroundf:
    cvtss2sd %xmm0, %xmm0
    movaps .l202_0(%rip), %xmm1
    andps %xmm0, %xmm1
    movsd .l202_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l202_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd .l202_0(%rip), %xmm3
    movapd .l202_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l202_4(%rip), %xmm4
    andpd %xmm3, %xmm2
    movsd .l202_5(%rip), %xmm5
    cmpnlesd %xmm2, %xmm5
    movsd .l202_6(%rip), %xmm2
    andpd %xmm5, %xmm2
    andnpd %xmm4, %xmm5
    orpd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    andpd %xmm3, %xmm5
    andnpd %xmm0, %xmm3
    orpd %xmm5, %xmm3
    movapd %xmm3, %xmm0
.l202_2:
    cvttsd2si %xmm0, %rax
    retq
    .section .rodata
    .balign 16
.l202_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l202_1:
    .quad 0x4330000000000000
.l202_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l202_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l202_5:
    .quad 0x3fe0000000000000
.l202_6:
    .quad 0x8000000000000000
    .balign 4

llround:
    movapd .l203_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    movsd .l203_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l203_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd .l203_0(%rip), %xmm3
    movapd .l203_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l203_4(%rip), %xmm4
    andpd %xmm3, %xmm2
    movsd .l203_5(%rip), %xmm5
    cmpnlesd %xmm2, %xmm5
    movsd .l203_6(%rip), %xmm2
    andpd %xmm5, %xmm2
    andnpd %xmm4, %xmm5
    orpd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    andpd %xmm3, %xmm5
    andnpd %xmm0, %xmm3
    orpd %xmm5, %xmm3
    movapd %xmm3, %xmm0
.l203_2:
    cvttsd2si %xmm0, %rax
    retq
    .section .rodata
    .balign 16
.l203_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l203_1:
    .quad 0x4330000000000000
.l203_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l203_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l203_5:
    .quad 0x3fe0000000000000
.l203_6:
    .quad 0x8000000000000000
    .balign 4

llroundf:
    cvtss2sd %xmm0, %xmm0
    movaps .l204_0(%rip), %xmm1
    andps %xmm0, %xmm1
    movsd .l204_1(%rip), %xmm2
    ucomisd %xmm1, %xmm2
    jbe .l204_2
    xorps %xmm1, %xmm1
    roundsd $11, %xmm0, %xmm1
    movapd %xmm0, %xmm2
    subsd %xmm1, %xmm2
    movapd .l204_0(%rip), %xmm3
    movapd .l204_3(%rip), %xmm4
    andpd %xmm0, %xmm4
    orpd .l204_4(%rip), %xmm4
    andpd %xmm3, %xmm2
    movsd .l204_5(%rip), %xmm5
    cmpnlesd %xmm2, %xmm5
    movsd .l204_6(%rip), %xmm2
    andpd %xmm5, %xmm2
    andnpd %xmm4, %xmm5
    orpd %xmm2, %xmm5
    addsd %xmm1, %xmm5
    andpd %xmm3, %xmm5
    andnpd %xmm0, %xmm3
    orpd %xmm5, %xmm3
    movapd %xmm3, %xmm0
.l204_2:
    cvttsd2si %xmm0, %rax
    retq
    .section .rodata
    .balign 16
.l204_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l204_1:
    .quad 0x4330000000000000
.l204_3:
    .quad 0x8000000000000000, 0x8000000000000000
.l204_4:
    .quad 0x3ff0000000000000, 0x3ff0000000000000
.l204_5:
    .quad 0x3fe0000000000000
.l204_6:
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
    je .l209_0
    movapd %xmm1, %xmm0
    jmp .l209_1
.l209_0:
    movsd .l209_2(%rip), %xmm0
.l209_1:
    cmpl $2, %eax
    jb .l209_3
    movsd .l209_2(%rip), %xmm2
.l209_4:
    mulsd %xmm1, %xmm1
    movapd %xmm2, %xmm3
    testb $2, %al
    je .l209_5
    movapd %xmm1, %xmm3
.l209_5:
    mulsd %xmm3, %xmm0
    movl %eax, %ecx
    shrl %ecx
    cmpl $3, %eax
    movl %ecx, %eax
    ja .l209_4
.l209_3:
    testl %edi, %edi
    jns .l209_6
    movsd .l209_2(%rip), %xmm1
    divsd %xmm0, %xmm1
    movapd %xmm1, %xmm0
.l209_6:
    retq
    .section .rodata
    .balign 8
.l209_2:
    .quad 0x3ff0000000000000
    .balign 4

__powisf2:
    movaps %xmm0, %xmm1
    movl %edi, %eax
    negl %eax
    cmovsl %edi, %eax
    testb $1, %al
    je .l210_0
    movaps %xmm1, %xmm0
    jmp .l210_1
.l210_0:
    movss .l210_2(%rip), %xmm0
.l210_1:
    cmpl $2, %eax
    jb .l210_3
    movss .l210_2(%rip), %xmm2
.l210_4:
    mulss %xmm1, %xmm1
    movaps %xmm2, %xmm3
    testb $2, %al
    je .l210_5
    movaps %xmm1, %xmm3
.l210_5:
    mulss %xmm3, %xmm0
    movl %eax, %ecx
    shrl %ecx
    cmpl $3, %eax
    movl %ecx, %eax
    ja .l210_4
.l210_3:
    testl %edi, %edi
    jns .l210_6
    movss .l210_2(%rip), %xmm1
    divss %xmm0, %xmm1
    movaps %xmm1, %xmm0
.l210_6:
    retq
    .section .rodata
    .balign 4
.l210_2:
    .long 0x3f800000
    .balign 4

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
    je .l215_0
    pushq %rax
    xorps %xmm1, %xmm1
    callq __lasm_log
    addq $8, %rsp
    jmp .l215_1
.l215_0:
    xorps %xmm2, %xmm2
    ucomiss %xmm1, %xmm2
    jbe .l215_2
    movsd .l215_3(%rip), %xmm0
.l215_2:
    ucomiss %xmm2, %xmm1
    jne .l215_1
    jp .l215_1
    movsd .l215_4(%rip), %xmm0
.l215_1:
    cvtsd2ss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 8
.l215_3:
    .quad 0x7ff8000000000000
.l215_4:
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

__lasm_two_over_pi:
    .long 2734261102, 1313084713, 4230436817, 4113882560, 3680671129, 1011060801, 4266746795, 3736847713
    .long 3072618042, 1112396512, 105459434, 164729372, 4263373596, 2972297022, 3900847605, 784024708
    .long 3919343654, 3026157121, 965858873, 2203269620, 2625920907, 3187222587, 536385535, 3724908559
    .long 4012839307, 1510632735, 1832287951, 667617719, 1330003814, 2657085997, 1965537991, 3957715323
    .long 1023883767, 2320667370, 1811636145, 529358088, 1443049542, 4235946923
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
    jnp .l244_0
    ucomisd %xmm5, %xmm5
    jnp .l244_0
    movapd %xmm0, %xmm10
    subsd %xmm0, %xmm10
    xorpd %xmm11, %xmm11
    movapd %xmm0, %xmm12
    cmpordpd %xmm11, %xmm12
    cmpunordpd %xmm11, %xmm10
    andpd %xmm12, %xmm10
    movd %xmm10, %ecx
    testb $1, %cl
    je .l244_1
    movapd %xmm1, %xmm11
    subsd %xmm1, %xmm11
    jmp .l244_2
.l244_1:
    ucomisd %xmm1, %xmm1
    movb $1, %al
    jp .l244_3
    movapd %xmm1, %xmm11
    subsd %xmm1, %xmm11
    ucomisd %xmm11, %xmm11
    jnp .l244_3
.l244_2:
    andb $1, %cl
    movzbl %cl, %eax
    movapd .l244_4(%rip), %xmm10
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
    movapd .l244_5(%rip), %xmm1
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
.l244_3:
    ucomisd %xmm2, %xmm2
    movapd %xmm2, %xmm11
    subsd %xmm2, %xmm11
    jp .l244_6
    ucomisd %xmm11, %xmm11
    jnp .l244_6
    movapd %xmm3, %xmm10
    subsd %xmm3, %xmm10
    jmp .l244_7
.l244_6:
    ucomisd %xmm3, %xmm3
    jp .l244_8
    movapd %xmm3, %xmm10
    subsd %xmm3, %xmm10
    ucomisd %xmm10, %xmm10
    jnp .l244_8
.l244_7:
    cmpunordsd %xmm11, %xmm11
    movsd .l244_9(%rip), %xmm4
    andpd %xmm4, %xmm11
    movapd .l244_4(%rip), %xmm5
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
    movapd .l244_5(%rip), %xmm4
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
.l244_10:
    movapd %xmm2, %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm3, %xmm5
    mulsd %xmm1, %xmm5
    subsd %xmm5, %xmm4
    movsd .l244_11(%rip), %xmm5
    mulsd %xmm5, %xmm4
    mulsd %xmm0, %xmm3
    mulsd %xmm1, %xmm2
    addsd %xmm3, %xmm2
    mulsd %xmm5, %xmm2
    movapd %xmm2, %xmm5
.l244_0:
    movapd %xmm4, %xmm0
    movapd %xmm5, %xmm1
    retq
.l244_8:
    testb %al, %al
    je .l244_10
    ucomisd %xmm9, %xmm9
    jp .l244_12
    subsd %xmm9, %xmm9
    ucomisd %xmm9, %xmm9
    jp .l244_13
.l244_12:
    ucomisd %xmm8, %xmm8
    jp .l244_14
    subsd %xmm8, %xmm8
    ucomisd %xmm8, %xmm8
    jp .l244_13
.l244_14:
    ucomisd %xmm7, %xmm7
    jp .l244_15
    subsd %xmm7, %xmm7
    ucomisd %xmm7, %xmm7
    jp .l244_13
.l244_15:
    ucomisd %xmm6, %xmm6
    jp .l244_0
    subsd %xmm6, %xmm6
    ucomisd %xmm6, %xmm6
    jnp .l244_0
.l244_13:
    movapd .l244_5(%rip), %xmm5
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
    jmp .l244_10
    .section .rodata
    .balign 16
.l244_4:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l244_5:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 8
.l244_9:
    .quad 0x3ff0000000000000
.l244_11:
    .quad 0x7ff0000000000000
    .balign 4

__divdc3:
    pushq %rbp
    pushq %rbx
    subq $152, %rsp
    movapd %xmm0, %xmm4
    movapd .l245_0(%rip), %xmm7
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
    je .l245_1
    movapd %xmm0, %xmm4
    subsd %xmm0, %xmm4
    ucomisd %xmm4, %xmm4
    movapd %xmm3, %xmm6
    movapd %xmm2, %xmm5
    jp .l245_1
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
.l245_1:
    maxsd %xmm7, %xmm8
    ucomisd %xmm9, %xmm8
    je .l245_2
    movapd %xmm8, %xmm0
    subsd %xmm8, %xmm0
    ucomisd %xmm0, %xmm0
    jp .l245_2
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
.l245_2:
    movapd %xmm5, %xmm0
    mulsd %xmm5, %xmm0
    movapd %xmm6, %xmm4
    mulsd %xmm6, %xmm4
    addsd %xmm0, %xmm4
    xorpd %xmm0, %xmm0
    movsd %xmm4, 80(%rsp)
    ucomisd %xmm0, %xmm4
    jne .l245_3
    jnp .l245_4
.l245_3:
    movapd 16(%rsp), %xmm0
    subsd %xmm0, %xmm0
    ucomisd %xmm0, %xmm0
    movapd %xmm1, %xmm4
    subsd %xmm1, %xmm4
    jp .l245_5
    ucomisd %xmm4, %xmm4
    jnp .l245_4
.l245_5:
    ucomisd %xmm4, %xmm4
    movapd .l245_0(%rip), %xmm5
    movapd 16(%rsp), %xmm4
    andpd %xmm4, %xmm5
    cmpunordsd %xmm0, %xmm0
    andpd %xmm0, %xmm4
    andnpd %xmm5, %xmm0
    orpd %xmm0, %xmm4
    movapd %xmm4, 16(%rsp)
    jp .l245_6
    andpd .l245_0(%rip), %xmm1
.l245_6:
    movapd %xmm3, %xmm6
    movapd %xmm2, %xmm5
.l245_4:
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
    jnp .l245_7
    ucomisd %xmm1, %xmm1
    jnp .l245_7
    xorpd %xmm0, %xmm0
    movsd 80(%rsp), %xmm2
    ucomisd %xmm0, %xmm2
    movapd 96(%rsp), %xmm4
    jne .l245_8
    jp .l245_8
    ucomisd %xmm4, %xmm4
    jnp .l245_9
    movapd 16(%rsp), %xmm0
    ucomisd %xmm0, %xmm0
    jnp .l245_9
.l245_8:
    movapd 16(%rsp), %xmm0
    ucomisd %xmm0, %xmm0
    subsd %xmm0, %xmm0
    movapd 48(%rsp), %xmm6
    jp .l245_10
    ucomisd %xmm0, %xmm0
    jnp .l245_10
    movapd %xmm6, %xmm2
    subsd %xmm6, %xmm2
    ucomisd %xmm2, %xmm2
    movapd 64(%rsp), %xmm5
    movapd 32(%rsp), %xmm7
    jnp .l245_11
    jmp .l245_12
.l245_10:
    movapd %xmm6, %xmm2
    subsd %xmm6, %xmm2
    ucomisd %xmm4, %xmm2
    movapd 64(%rsp), %xmm5
    movapd 32(%rsp), %xmm7
    jp .l245_12
    movapd %xmm4, %xmm3
    subsd %xmm4, %xmm3
    ucomisd %xmm3, %xmm3
    jnp .l245_12
.l245_11:
    movapd %xmm7, %xmm2
    subsd %xmm7, %xmm2
    ucomisd %xmm2, %xmm2
    jp .l245_13
    cmpunordsd %xmm0, %xmm0
    movsd .l245_14(%rip), %xmm1
    andpd %xmm1, %xmm0
    movapd 16(%rsp), %xmm3
    movapd %xmm3, %xmm2
    cmpordsd %xmm3, %xmm2
    andpd %xmm0, %xmm2
    movapd .l245_15(%rip), %xmm0
    andpd .l245_0(%rip), %xmm3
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
    movsd .l245_16(%rip), %xmm0
    mulsd %xmm0, %xmm8
    mulsd %xmm5, %xmm4
    mulsd %xmm1, %xmm3
    subsd %xmm3, %xmm4
    mulsd %xmm0, %xmm4
    movapd %xmm4, %xmm1
    jmp .l245_7
.l245_9:
    movapd 48(%rsp), %xmm1
    andpd .l245_0(%rip), %xmm1
    orpd .l245_17(%rip), %xmm1
    movapd 16(%rsp), %xmm8
    mulsd %xmm1, %xmm8
    mulsd %xmm4, %xmm1
    jmp .l245_7
.l245_13:
    movapd %xmm6, %xmm2
    subsd %xmm6, %xmm2
.l245_12:
    ucomisd %xmm6, %xmm6
    jp .l245_18
    ucomisd %xmm2, %xmm2
    jnp .l245_18
    ucomisd %xmm0, %xmm0
    jnp .l245_19
    jmp .l245_7
.l245_18:
    movapd %xmm7, %xmm3
    subsd %xmm7, %xmm3
    ucomisd %xmm3, %xmm3
    jnp .l245_7
    ucomisd %xmm7, %xmm0
    jp .l245_7
.l245_19:
    movapd %xmm4, %xmm0
    subsd %xmm4, %xmm0
    ucomisd %xmm0, %xmm0
    jp .l245_7
    cmpunordsd %xmm2, %xmm2
    movsd .l245_14(%rip), %xmm0
    andpd %xmm0, %xmm2
    movapd %xmm6, %xmm1
    cmpordsd %xmm6, %xmm1
    andpd %xmm2, %xmm1
    movapd .l245_15(%rip), %xmm2
    andpd .l245_0(%rip), %xmm6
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
.l245_7:
    movapd %xmm8, %xmm0
    addq $152, %rsp
    popq %rbx
    popq %rbp
    retq
    .section .rodata
    .balign 16
.l245_0:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 8
.l245_14:
    .quad 0x3ff0000000000000
.l245_15:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
.l245_16:
    .quad 0x7ff0000000000000
.l245_17:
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
    jnp .l246_0
    ucomiss %xmm5, %xmm5
    jnp .l246_0
    movaps %xmm0, %xmm10
    subss %xmm0, %xmm10
    xorps %xmm11, %xmm11
    movaps %xmm0, %xmm12
    cmpordps %xmm11, %xmm12
    cmpunordps %xmm11, %xmm10
    andps %xmm12, %xmm10
    movd %xmm10, %ecx
    testb $1, %cl
    je .l246_1
    movaps %xmm1, %xmm12
    subss %xmm1, %xmm12
    jmp .l246_2
.l246_1:
    ucomiss %xmm1, %xmm1
    movb $1, %al
    jp .l246_3
    movaps %xmm1, %xmm12
    subss %xmm1, %xmm12
    ucomiss %xmm12, %xmm12
    jnp .l246_3
.l246_2:
    andb $1, %cl
    movzbl %cl, %eax
    xorps %xmm10, %xmm10
    cvtsi2ss %eax, %xmm10
    movaps .l246_4(%rip), %xmm11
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
    movaps .l246_5(%rip), %xmm0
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
.l246_3:
    ucomiss %xmm2, %xmm2
    movaps %xmm2, %xmm11
    subss %xmm2, %xmm11
    jp .l246_6
    ucomiss %xmm11, %xmm11
    jnp .l246_6
    movaps %xmm3, %xmm10
    subss %xmm3, %xmm10
    jmp .l246_7
.l246_6:
    ucomiss %xmm3, %xmm3
    jp .l246_8
    movaps %xmm3, %xmm10
    subss %xmm3, %xmm10
    ucomiss %xmm10, %xmm10
    jnp .l246_8
.l246_7:
    cmpunordss %xmm11, %xmm11
    movss .l246_9(%rip), %xmm4
    andps %xmm4, %xmm11
    movaps .l246_4(%rip), %xmm5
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
    movaps .l246_5(%rip), %xmm4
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
.l246_10:
    movaps %xmm2, %xmm4
    mulss %xmm0, %xmm4
    movaps %xmm3, %xmm5
    mulss %xmm1, %xmm5
    subss %xmm5, %xmm4
    movss .l246_11(%rip), %xmm5
    mulss %xmm5, %xmm4
    mulss %xmm0, %xmm3
    mulss %xmm1, %xmm2
    addss %xmm3, %xmm2
    mulss %xmm5, %xmm2
    movaps %xmm2, %xmm5
.l246_0:
    insertps $16, %xmm5, %xmm4
    movaps %xmm4, %xmm0
    retq
.l246_8:
    testb %al, %al
    je .l246_10
    ucomiss %xmm9, %xmm9
    jp .l246_12
    subss %xmm9, %xmm9
    ucomiss %xmm9, %xmm9
    jp .l246_13
.l246_12:
    ucomiss %xmm8, %xmm8
    jp .l246_14
    subss %xmm8, %xmm8
    ucomiss %xmm8, %xmm8
    jp .l246_13
.l246_14:
    ucomiss %xmm7, %xmm7
    jp .l246_15
    subss %xmm7, %xmm7
    ucomiss %xmm7, %xmm7
    jp .l246_13
.l246_15:
    ucomiss %xmm6, %xmm6
    jp .l246_0
    subss %xmm6, %xmm6
    ucomiss %xmm6, %xmm6
    jnp .l246_0
.l246_13:
    movaps .l246_5(%rip), %xmm5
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
    jmp .l246_10
    .section .rodata
    .balign 16
.l246_4:
    .long 0x7fffffff, 0x7fffffff, 0x7fffffff, 0x7fffffff
.l246_5:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
    .balign 4
.l246_9:
    .long 0x3f800000
.l246_11:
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
    jne .l247_0
    jnp .l247_1
.l247_0:
    movaps %xmm0, %xmm4
    subss %xmm0, %xmm4
    movaps %xmm1, %xmm5
    subss %xmm1, %xmm5
    ucomiss %xmm5, %xmm4
    jp .l247_2
.l247_1:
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
    jnp .l247_3
    ucomiss %xmm5, %xmm5
    jnp .l247_3
    xorps %xmm7, %xmm7
    ucomiss %xmm7, %xmm6
    jne .l247_4
    jp .l247_4
    ucomiss %xmm1, %xmm1
    jnp .l247_5
    ucomiss %xmm0, %xmm0
    jnp .l247_5
.l247_4:
    ucomiss %xmm0, %xmm0
    movaps %xmm0, %xmm6
    subss %xmm0, %xmm6
    jp .l247_6
    ucomiss %xmm6, %xmm6
    jnp .l247_6
    movaps %xmm2, %xmm7
    subss %xmm2, %xmm7
    ucomiss %xmm7, %xmm7
    jnp .l247_7
    jmp .l247_8
.l247_6:
    movaps %xmm2, %xmm7
    subss %xmm2, %xmm7
    ucomiss %xmm1, %xmm7
    jp .l247_8
    movaps %xmm1, %xmm8
    subss %xmm1, %xmm8
    ucomiss %xmm8, %xmm8
    jnp .l247_8
.l247_7:
    movaps %xmm3, %xmm7
    subss %xmm3, %xmm7
    ucomiss %xmm7, %xmm7
    jp .l247_9
    cmpunordss %xmm6, %xmm6
    movss .l247_10(%rip), %xmm4
    andps %xmm4, %xmm6
    movaps %xmm0, %xmm5
    cmpordss %xmm0, %xmm5
    andps %xmm6, %xmm5
    movaps .l247_11(%rip), %xmm6
    andps .l247_12(%rip), %xmm0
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
    movss .l247_13(%rip), %xmm5
    mulss %xmm5, %xmm4
    mulss %xmm2, %xmm1
    mulss %xmm3, %xmm0
    subss %xmm0, %xmm1
    mulss %xmm5, %xmm1
    movaps %xmm1, %xmm5
    jmp .l247_3
.l247_5:
    andps .l247_12(%rip), %xmm2
    orps .l247_14(%rip), %xmm2
    mulss %xmm2, %xmm0
    mulss %xmm1, %xmm2
    movaps %xmm0, %xmm4
    jmp .l247_15
.l247_2:
    ucomiss %xmm5, %xmm5
    movaps .l247_12(%rip), %xmm5
    andps %xmm0, %xmm5
    cmpunordss %xmm4, %xmm4
    andps %xmm4, %xmm0
    andnps %xmm5, %xmm4
    orps %xmm4, %xmm0
    jp .l247_1
    andps .l247_12(%rip), %xmm1
    jmp .l247_1
.l247_9:
    movaps %xmm2, %xmm7
    subss %xmm2, %xmm7
.l247_8:
    ucomiss %xmm2, %xmm2
    jp .l247_16
    ucomiss %xmm7, %xmm7
    jnp .l247_16
    ucomiss %xmm6, %xmm6
    jnp .l247_17
    jmp .l247_3
.l247_16:
    movaps %xmm3, %xmm8
    subss %xmm3, %xmm8
    ucomiss %xmm8, %xmm8
    jnp .l247_3
    ucomiss %xmm3, %xmm6
    jp .l247_3
.l247_17:
    movaps %xmm1, %xmm6
    subss %xmm1, %xmm6
    ucomiss %xmm6, %xmm6
    jp .l247_3
    cmpunordss %xmm7, %xmm7
    movss .l247_10(%rip), %xmm4
    andps %xmm4, %xmm7
    movaps %xmm2, %xmm5
    cmpordss %xmm2, %xmm5
    andps %xmm7, %xmm5
    movaps .l247_11(%rip), %xmm6
    andps .l247_12(%rip), %xmm2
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
.l247_15:
    movaps %xmm2, %xmm5
.l247_3:
    insertps $16, %xmm5, %xmm4
    movaps %xmm4, %xmm0
    retq
    .section .rodata
    .balign 4
.l247_10:
    .long 0x3f800000
.l247_11:
    .long 0x7fffffff, 0x7fffffff, 0x7fffffff, 0x7fffffff
    .balign 16
.l247_12:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
.l247_13:
    .long 0x7f800000
.l247_14:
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
    xorps .l253_0(%rip), %xmm1
    retq
    .section .rodata
    .balign 16
.l253_0:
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
    flds .l262_0(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    jae .l262_1
    flds .l262_2(%rip)
    fucompi %st(1), %st
    fstp %st(0)
    fldz
    jb .l262_3
.l262_1:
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
.l262_3:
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
.l262_0:
    .long 0x3f000000
.l262_2:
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
.l269_0:
    fprem
    fnstsw %ax
    btl $10, %eax
    jb .l269_0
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
    jnp .l277_0
    fxch %st(1)
    fucompi %st(0), %st
    jnp .l277_1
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
    jne .l277_2
    fld %st(1)
    fsub %st(2), %st
    jmp .l277_3
.l277_1:
    fstp %st(5)
    fstp %st(3)
    fstp %st(1)
    fstp %st(0)
    jmp .l277_4
.l277_0:
    fstp %st(6)
    fstp %st(4)
    fstp %st(2)
    fstp %st(0)
    fstp %st(1)
.l277_4:
    fstp %st(1)
    jmp .l277_5
.l277_2:
    fxch %st(1)
    fucomi %st(0), %st
    fld %st(0)
    fsub %st(1), %st
    movb $1, %al
    jp .l277_6
    fucomi %st(0), %st
    fxch %st(1)
    fxch %st(2)
    fxch %st(1)
    jnp .l277_7
.l277_3:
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
.l277_8:
    fxch %st(2)
    fucomi %st(0), %st
    fld %st(0)
    fsub %st(1), %st
    jp .l277_9
    fucomi %st(0), %st
    jnp .l277_9
    fstp %st(2)
    fld %st(3)
    fsub %st(4), %st
    fldz
    jmp .l277_10
.l277_9:
    fxch %st(4)
    fucomi %st(0), %st
    fld %st(0)
    fsub %st(1), %st
    fxch %st(1)
    fxch %st(5)
    fxch %st(3)
    jp .l277_11
    fxch %st(1)
    fucomi %st(0), %st
    fxch %st(1)
    jnp .l277_11
.l277_10:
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
.l277_12:
    fld %st(1)
    fmul %st(3), %st
    fld %st(1)
    fmul %st(5), %st
    fsubrp %st, %st(1)
    flds .l277_13(%rip)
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
.l277_5:
    fldz
    fldz
    fldz
    fldz
    fldz
.l277_14:
    fstp %st(4)
    fstp %st(2)
    fstp %st(0)
    fstp %st(0)
    fstp %st(0)
    fldt -108(%rsp)
    fxch %st(1)
    addq $152, %rsp
    retq
.l277_11:
    fstp %st(1)
    fstp %st(2)
    testb %al, %al
    je .l277_15
    fldt 140(%rsp)
    fucomi %st(0), %st
    fsub %st, %st(0)
    fldt -120(%rsp)
    fxch %st(3)
    fxch %st(5)
    fxch %st(4)
    fxch %st(2)
    fxch %st(3)
    jp .l277_16
    fxch %st(1)
    fucompi %st(0), %st
    fldz
    fxch %st(1)
    jp .l277_17
.l277_16:
    fstp %st(1)
    fldt 128(%rsp)
    fucomi %st(0), %st
    fsub %st, %st(0)
    fxch %st(1)
    jp .l277_18
    fxch %st(1)
    fucompi %st(0), %st
    fldz
    fxch %st(1)
    jp .l277_17
.l277_18:
    fstp %st(1)
    fldt 116(%rsp)
    fucomi %st(0), %st
    fsub %st, %st(0)
    fxch %st(1)
    jp .l277_19
    fxch %st(1)
    fucompi %st(0), %st
    fldz
    fxch %st(1)
    jp .l277_17
.l277_19:
    fstp %st(1)
    fldt 104(%rsp)
    fucomi %st(0), %st
    fsub %st, %st(0)
    jp .l277_20
    fucompi %st(0), %st
    fldz
    fxch %st(1)
    jnp .l277_14
.l277_17:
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
    jmp .l277_12
.l277_7:
    fstp %st(0)
    fxch %st(1)
    jmp .l277_8
.l277_15:
    fstp %st(1)
    fldt -120(%rsp)
    fxch %st(2)
    fxch %st(3)
    jmp .l277_12
.l277_6:
    fstp %st(0)
    jmp .l277_8
.l277_20:
    fstp %st(4)
    fstp %st(2)
    fstp %st(0)
    fstp %st(1)
    fstp %st(0)
    jmp .l277_5
    .section .rodata
    .balign 4
.l277_13:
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
    je .l278_0
    fstp %st(0)
    fstp %st(0)
    fucompi %st(0), %st
    fld %st(1)
    fld %st(4)
    fldz
    fxch %st(2)
    fxch %st(1)
    jp .l278_0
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
.l278_0:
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
    je .l278_1
    fucompi %st(0), %st
    fldt -56(%rsp)
    jp .l278_2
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
    jmp .l278_3
.l278_2:
    fstp %st(2)
.l278_3:
    fxch %st(1)
    jmp .l278_4
.l278_1:
    fstp %st(0)
    fstp %st(1)
    fldt -56(%rsp)
.l278_4:
    fld %st(2)
    fmul %st(3), %st
    fld %st(2)
    fmul %st(3), %st
    faddp %st, %st(1)
    fldz
    fxch %st(1)
    fucomi %st(1), %st
    jne .l278_5
    jnp .l278_6
.l278_5:
    fldt -116(%rsp)
    fsub %st, %st(0)
    fucomi %st(0), %st
    fldt -128(%rsp)
    fsub %st, %st(0)
    jp .l278_7
    fucomi %st(0), %st
    jp .l278_7
    fstp %st(0)
    fstp %st(0)
.l278_6:
    fstp %st(2)
    fstp %st(0)
    fldt -116(%rsp)
    fldt -128(%rsp)
    fxch %st(2)
    fxch %st(4)
    fxch %st(1)
    fxch %st(3)
    fxch %st(2)
    jmp .l278_8
.l278_7:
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
    jp .l278_9
    fldt -128(%rsp)
    fstpt 48(%rsp)
    testb $-128, 57(%rsp)
    fldz
    fcmovne %st(1), %st
    fstp %st(1)
    fldt -80(%rsp)
    fxch %st(1)
.l278_8:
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
    jnp .l278_10
    fxch %st(2)
    fucomi %st(0), %st
    jnp .l278_11
    fldz
    fxch %st(3)
    fucompi %st(3), %st
    fstp %st(2)
    fldt -68(%rsp)
    jne .l278_12
    jp .l278_12
    fldt -128(%rsp)
    fucompi %st(0), %st
    jnp .l278_13
    fucomi %st(0), %st
    jnp .l278_13
.l278_12:
    fxch %st(1)
    fstpt -116(%rsp)
    fucomi %st(0), %st
    fld %st(0)
    fsub %st(1), %st
    fldt -44(%rsp)
    jp .l278_14
    fxch %st(1)
    fucomi %st(0), %st
    fxch %st(1)
    jnp .l278_14
    fld %st(0)
    fsub %st(1), %st
    fucomi %st(0), %st
    fldt -92(%rsp)
    fldt -128(%rsp)
    jnp .l278_15
    jmp .l278_16
.l278_11:
    fstp %st(2)
    jmp .l278_17
.l278_14:
    fldt -128(%rsp)
    fld %st(0)
    fsub %st(1), %st
    fstpt 124(%rsp)
    fld %st(1)
    fsub %st(2), %st
    fucomi %st(1), %st
    fldt -92(%rsp)
    jp .l278_18
    fxch %st(1)
    fstpt 112(%rsp)
    fldt 124(%rsp)
    fucompi %st(0), %st
    fldt 112(%rsp)
    fxch %st(2)
    jnp .l278_16
.l278_15:
    fstp %st(2)
    fstp %st(1)
    fld %st(0)
    fxch %st(1)
    fsub %st, %st(0)
    fucompi %st(0), %st
    jp .l278_19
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
    flds .l278_20(%rip)
    fmul %st, %st(2)
    jmp .l278_21
.l278_13:
    fstp %st(2)
    fstp %st(0)
    fldt -44(%rsp)
    fstpt 32(%rsp)
    testb $-128, 41(%rsp)
    flds .l278_22(%rip)
    flds .l278_20(%rip)
    fcmovne %st(1), %st
    fstp %st(1)
    fmul %st, %st(1)
    fldt -128(%rsp)
    jmp .l278_21
.l278_18:
    fxch %st(1)
    fxch %st(2)
.l278_16:
    fxch %st(3)
    fucomi %st(0), %st
    jp .l278_23
    fxch %st(2)
    fucomi %st(0), %st
    fxch %st(2)
    jnp .l278_23
    fstp %st(1)
    fxch %st(3)
    fucompi %st(0), %st
    fldt -116(%rsp)
    jp .l278_24
.l278_25:
    fxch %st(2)
    fsub %st, %st(0)
    fucompi %st(0), %st
    fxch %st(1)
    fxch %st(3)
    fxch %st(1)
    jp .l278_26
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
.l278_21:
    fmulp %st, %st(1)
    fldz
    fldz
    fldz
    fxch %st(3)
    fxch %st(4)
    fxch %st(3)
    jmp .l278_26
.l278_23:
    fstp %st(3)
    fld %st(0)
    fxch %st(1)
    fsub %st, %st(0)
    fucompi %st(0), %st
    jnp .l278_27
    fxch %st(3)
    fucompi %st(3), %st
    fstp %st(2)
    fldt -128(%rsp)
    fldt -116(%rsp)
    fxch %st(2)
    fxch %st(3)
    fxch %st(1)
    fxch %st(2)
    jnp .l278_25
.l278_24:
    fstp %st(2)
    fstp %st(2)
    fstp %st(2)
.l278_10:
    fstp %st(0)
.l278_17:
    fldz
    fldz
    fldz
.l278_26:
    fstp %st(2)
    fstp %st(0)
    fstp %st(0)
    addq $136, %rsp
    retq
.l278_27:
    fstp %st(3)
    fstp %st(1)
    fstp %st(2)
    fstp %st(1)
    fstp %st(0)
    fldt -116(%rsp)
    jmp .l278_17
.l278_9:
    fstp %st(0)
    fldt -80(%rsp)
    fldt -128(%rsp)
    jmp .l278_8
.l278_19:
    fld %st(1)
    fsub %st(2), %st
    fldt -128(%rsp)
    fxch %st(1)
    fxch %st(2)
    fxch %st(1)
    jmp .l278_16
    .section .rodata
.l278_20:
    .long 0x7f800000
    .balign 4
.l278_22:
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
    jae .l279_0
    fstp %st(2)
    fldz
    jmp .l279_1
.l279_0:
    movl %eax, %ecx
    fxch %st(2)
.l279_2:
    shrl %ecx
    fmul %st, %st(0)
    testb $2, %al
    fld %st(0)
    fcmove %st(2), %st
    fmulp %st, %st(3)
    cmpl $3, %eax
    movl %ecx, %eax
    ja .l279_2
.l279_1:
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
    jae .l280_0
    testq %r8, %r8
    je .l280_1
    movq %rdi, (%r8)
    movq %rax, 8(%r8)
.l280_1:
    xorl %r10d, %r10d
.l280_2:
    xorl %esi, %esi
.l280_3:
    movq %r10, %rax
    movq %rsi, %rdx
    popq %rbx
    popq %r14
    retq
.l280_0:
    movq %rdx, %r9
    testq %r11, %r11
    je .l280_4
    bsrq %r11, %rbx
    xorq $63, %rbx
    je .l280_5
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
    je .l280_3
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
    jmp .l280_3
.l280_4:
    testq %r9, %r9
    je .l280_6
    testq %rax, %rax
    je .l280_7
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
    je .l280_3
    movl %r11d, %ecx
    shrq %cl, %rdx
    movq %rdx, (%r8)
    movq $0, 8(%r8)
    jmp .l280_3
.l280_5:
    movl $1, %r10d
    testq %r8, %r8
    je .l280_2
    subq %r9, %rdi
    sbbq %r11, %rax
    movq %rdi, (%r8)
    movq %rax, 8(%r8)
    jmp .l280_2
.l280_7:
    xorl %esi, %esi
    movq %rdi, %rax
    xorl %edx, %edx
    divq %r9
    movq %rax, %r10
    testq %r8, %r8
    je .l280_3
    movq %rdx, (%r8)
    movq $0, 8(%r8)
    jmp .l280_2
.l280_6:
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
    je .l287_0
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
    punpckldq .l287_1(%rip), %xmm0
    subpd .l287_2(%rip), %xmm0
    haddpd %xmm0, %xmm0
    movl $64, %edi
    subl %ecx, %edi
    jmp scalbn
.l287_0:
    movq %rdi, %xmm0
    punpckldq .l287_1(%rip), %xmm0
    subpd .l287_2(%rip), %xmm0
    haddpd %xmm0, %xmm0
    retq
    .section .rodata
    .balign 16
.l287_1:
    .long 1127219200, 1160773632, 0, 0
.l287_2:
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
    xorps .l288_0(%rip), %xmm0
    popq %rax
    retq
    .section .rodata
    .balign 16
.l288_0:
    .quad 0x8000000000000000, 0x8000000000000000
    .balign 4

__floatuntisf:
    testq %rsi, %rsi
    je .l289_0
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
    js .l289_1
    cvtsi2ss %rax, %xmm0
    jmp .l289_2
.l289_0:
    testq %rdi, %rdi
    js .l289_3
    cvtsi2ss %rdi, %xmm0
    retq
.l289_1:
    shrq %rsi
    andl $1, %eax
    orq %rsi, %rax
    cvtsi2ss %rax, %xmm0
    addss %xmm0, %xmm0
.l289_2:
    movss %xmm0, 4(%rsp)
    movl $64, %edi
    subl %ecx, %edi
    movsd .l289_4(%rip), %xmm0
    callq scalbn
    cvtsd2ss %xmm0, %xmm0
    mulss 4(%rsp), %xmm0
    addq $8, %rsp
    retq
.l289_3:
    movq %rdi, %rax
    shrq %rax
    andl $1, %edi
    orq %rax, %rdi
    cvtsi2ss %rdi, %xmm0
    addss %xmm0, %xmm0
    retq
    .section .rodata
    .balign 8
.l289_4:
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
    xorps .l290_0(%rip), %xmm0
    popq %rax
    retq
    .section .rodata
    .balign 16
.l290_0:
    .long 0x80000000, 0x80000000, 0x80000000, 0x80000000
    .balign 4

__fixunsdfti:
    ucomisd .l291_0(%rip), %xmm0
    jae .l291_1
    xorl %eax, %eax
    xorl %edx, %edx
    retq
.l291_1:
    movq $-1, %rax
    ucomisd .l291_2(%rip), %xmm0
    movq $-1, %rdx
    jae .l291_3
    movsd .l291_4(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l291_5(%rip), %xmm2
    cvttsd2si %xmm1, %rax
    subsd %xmm2, %xmm1
    cvttsd2si %xmm1, %rcx
    movq %rax, %rdx
    sarq $63, %rdx
    andq %rcx, %rdx
    orq %rax, %rdx
    movq %rdx, %xmm1
    punpckldq .l291_6(%rip), %xmm1
    subpd .l291_7(%rip), %xmm1
    haddpd %xmm1, %xmm1
    mulsd .l291_8(%rip), %xmm1
    addsd %xmm0, %xmm1
    cvttsd2si %xmm1, %rcx
    movq %rcx, %rsi
    sarq $63, %rsi
    subsd %xmm2, %xmm1
    cvttsd2si %xmm1, %rax
    andq %rsi, %rax
    orq %rcx, %rax
.l291_3:
    retq
    .section .rodata
    .balign 8
.l291_0:
    .quad 0x3ff0000000000000
.l291_2:
    .quad 0x47f0000000000000
.l291_4:
    .quad 0x3bf0000000000000
.l291_5:
    .quad 0x43e0000000000000
    .balign 16
.l291_6:
    .long 1127219200, 1160773632, 0, 0
.l291_7:
    .quad 0x4330000000000000, 0x4530000000000000
.l291_8:
    .quad 0xc3f0000000000000
    .balign 4

__fixdfti:
    movapd .l292_0(%rip), %xmm1
    andpd %xmm0, %xmm1
    ucomisd .l292_1(%rip), %xmm1
    jae .l292_2
    ucomisd .l292_3(%rip), %xmm1
    jae .l292_4
    xorl %esi, %esi
    xorl %ecx, %ecx
    jmp .l292_5
.l292_2:
    xorpd %xmm1, %xmm1
    xorl %eax, %eax
    ucomisd %xmm1, %xmm0
    seta %al
    negq %rax
    movabsq $-9223372036854775808, %rdx
    sbbq $0, %rdx
    retq
.l292_4:
    movq $-1, %rsi
    ucomisd .l292_6(%rip), %xmm1
    movq $-1, %rcx
    jae .l292_5
    movsd .l292_7(%rip), %xmm2
    mulsd %xmm1, %xmm2
    movsd .l292_8(%rip), %xmm3
    cvttsd2si %xmm2, %rax
    subsd %xmm3, %xmm2
    cvttsd2si %xmm2, %rdx
    movq %rax, %rcx
    sarq $63, %rcx
    andq %rdx, %rcx
    orq %rax, %rcx
    movq %rcx, %xmm2
    punpckldq .l292_9(%rip), %xmm2
    subpd .l292_10(%rip), %xmm2
    haddpd %xmm2, %xmm2
    mulsd .l292_11(%rip), %xmm2
    addsd %xmm1, %xmm2
    cvttsd2si %xmm2, %rax
    movq %rax, %rdx
    sarq $63, %rdx
    subsd %xmm3, %xmm2
    cvttsd2si %xmm2, %rsi
    andq %rdx, %rsi
    orq %rax, %rsi
.l292_5:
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
.l292_0:
    .quad 0x7fffffffffffffff, 0x7fffffffffffffff
    .balign 8
.l292_1:
    .quad 0x47e0000000000000
.l292_3:
    .quad 0x3ff0000000000000
.l292_6:
    .quad 0x47f0000000000000
.l292_7:
    .quad 0x3bf0000000000000
.l292_8:
    .quad 0x43e0000000000000
.l292_9:
    .long 1127219200, 1160773632, 0, 0
.l292_10:
    .quad 0x4330000000000000, 0x4530000000000000
.l292_11:
    .quad 0xc3f0000000000000
    .balign 4

__fixunssfti:
    ucomiss .l293_0(%rip), %xmm0
    jae .l293_1
    xorl %eax, %eax
    xorl %edx, %edx
    retq
.l293_1:
    cvtss2sd %xmm0, %xmm0
    movq $-1, %rax
    ucomisd .l293_2(%rip), %xmm0
    movq $-1, %rdx
    jae .l293_3
    movsd .l293_4(%rip), %xmm1
    mulsd %xmm0, %xmm1
    movsd .l293_5(%rip), %xmm2
    cvttsd2si %xmm1, %rax
    subsd %xmm2, %xmm1
    cvttsd2si %xmm1, %rcx
    movq %rax, %rdx
    sarq $63, %rdx
    andq %rcx, %rdx
    orq %rax, %rdx
    movq %rdx, %xmm1
    punpckldq .l293_6(%rip), %xmm1
    subpd .l293_7(%rip), %xmm1
    haddpd %xmm1, %xmm1
    mulsd .l293_8(%rip), %xmm1
    addsd %xmm0, %xmm1
    cvttsd2si %xmm1, %rcx
    movq %rcx, %rsi
    sarq $63, %rsi
    subsd %xmm2, %xmm1
    cvttsd2si %xmm1, %rax
    andq %rsi, %rax
    orq %rcx, %rax
.l293_3:
    retq
    .section .rodata
    .balign 4
.l293_0:
    .long 0x3f800000
    .balign 8
.l293_2:
    .quad 0x47f0000000000000
.l293_4:
    .quad 0x3bf0000000000000
.l293_5:
    .quad 0x43e0000000000000
    .balign 16
.l293_6:
    .long 1127219200, 1160773632, 0, 0
.l293_7:
    .quad 0x4330000000000000, 0x4530000000000000
.l293_8:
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
    jae .l295_0
    fstp %st(0)
    xorl %eax, %eax
    xorl %edx, %edx
    jmp .l295_1
.l295_0:
    movq $-1, %rax
    fldl .l295_2(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    movq $-1, %rdx
    jae .l295_3
    fld %st(0)
    fmuls .l295_4(%rip)
    flds .l295_5(%rip)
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
    fadds .l295_6(,%rax,4)
    fmuls .l295_7(%rip)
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
.l295_1:
    fldz
.l295_3:
    fstp %st(0)
    retq
    .section .rodata
    .balign 8
.l295_2:
    .quad 0x47f0000000000000
    .balign 4
.l295_4:
    .long 0x1f800000
.l295_5:
    .long 0x5f000000
.l295_6:
    .quad 6881500230622117888
.l295_7:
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
    flds .l296_0(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    jae .l296_1
    fld1
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    jae .l296_2
    fstp %st(0)
    xorl %esi, %esi
    xorl %ecx, %ecx
    jmp .l296_3
.l296_1:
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
.l296_2:
    movq $-1, %rsi
    fldl .l296_4(%rip)
    fxch %st(1)
    fucomi %st(1), %st
    fstp %st(1)
    movq $-1, %rcx
    jae .l296_5
    fld %st(0)
    fmuls .l296_6(%rip)
    flds .l296_7(%rip)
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
    fadds .l296_8(,%rax,4)
    fmuls .l296_9(%rip)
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
.l296_3:
    fldz
.l296_5:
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
.l296_0:
    .long 0x7f000000
    .balign 8
.l296_4:
    .quad 0x47f0000000000000
.l296_6:
    .long 0x1f800000
.l296_7:
    .long 0x5f000000
.l296_8:
    .quad 6881500230622117888
.l296_9:
    .long 0xdf800000
    .balign 4

__floatuntixf:
    testq %rsi, %rsi
    je .l297_0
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
    ja .l297_1
    jne .l297_2
    movl %esi, %eax
    andl $1, %eax
    je .l297_2
.l297_1:
    movq %rsi, -16(%rsp)
    xorl %eax, %eax
    testq %rsi, %rsi
    sets %al
    fildll -16(%rsp)
    fadds .l297_3(,%rax,4)
    fld1
    faddp %st, %st(1)
    movl $64, %eax
    subl %ecx, %eax
    movl %eax, -32(%rsp)
    fildl -32(%rsp)
    fxch %st(1)
    fscale
    jmp .l297_4
.l297_0:
    movq %rdi, -24(%rsp)
    xorl %eax, %eax
    testq %rdi, %rdi
    sets %al
    fildll -24(%rsp)
    fadds .l297_3(,%rax,4)
    retq
.l297_2:
    movq %rsi, -8(%rsp)
    xorl %eax, %eax
    testq %rsi, %rsi
    sets %al
    fildll -8(%rsp)
    fadds .l297_3(,%rax,4)
    movl $64, %eax
    subl %ecx, %eax
    movl %eax, -28(%rsp)
    fildl -28(%rsp)
    fxch %st(1)
    fscale
.l297_4:
    fstp %st(1)
    retq
    .section .rodata
    .balign 8
.l297_3:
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
.l299_0:
    movl %edx, %ecx
    negb %cl
    movl %edi, %esi
    shrl %cl, %esi
    movl %edx, %ecx
    testl %esi, %esi
    je .l299_1
    xorl %ecx, %ecx
.l299_1:
    shll %cl, %edi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $2, %edx
    movl %ecx, %edx
    jae .l299_0
    retq

__clzdi2:
    movq %rdi, %rdx
    xorl %eax, %eax
    shrq $32, %rdx
    je .l300_0
    movl $16, %esi
.l300_1:
    movl %esi, %ecx
    negb %cl
    movl %edx, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l300_2
    xorl %ecx, %ecx
.l300_2:
    shll %cl, %edx
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $2, %esi
    movl %ecx, %esi
    jae .l300_1
    retq
.l300_0:
    movl $16, %edx
.l300_3:
    movl %edx, %ecx
    negb %cl
    movl %edi, %esi
    shrl %cl, %esi
    movl %edx, %ecx
    testl %esi, %esi
    je .l300_4
    xorl %ecx, %ecx
.l300_4:
    shll %cl, %edi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l300_3
    addl $32, %eax
    retq

__ctzsi2:
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l301_0:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l301_1
    xorl %ecx, %ecx
.l301_1:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l301_0
    movl $31, %eax
    subl %edx, %eax
    retq

__ctzdi2:
    testl %edi, %edi
    je .l302_0
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l302_1:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l302_2
    xorl %ecx, %ecx
.l302_2:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l302_1
    movl $31, %eax
    jmp .l302_3
.l302_0:
    shrq $32, %rdi
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l302_4:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l302_5
    xorl %ecx, %ecx
.l302_5:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l302_4
    movl $63, %eax
.l302_3:
    subl %edx, %eax
    retq

__ffsdi2:
    testq %rdi, %rdi
    je .l303_0
    pushq %rax
    callq __ctzdi2
    incl %eax
    addq $8, %rsp
    retq
.l303_0:
    xorl %eax, %eax
    retq

__ffssi2:
    testl %edi, %edi
    je .l304_0
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l304_1:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l304_2
    xorl %ecx, %ecx
.l304_2:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l304_1
    movl $32, %eax
    subl %edx, %eax
    retq
.l304_0:
    xorl %eax, %eax
    retq

ffs:
    testl %edi, %edi
    je .l305_0
    movl %edi, %eax
    negl %eax
    andl %edi, %eax
    xorl %edx, %edx
    movl $16, %esi
.l305_1:
    movl %esi, %ecx
    negb %cl
    movl %eax, %edi
    shrl %cl, %edi
    movl %esi, %ecx
    testl %edi, %edi
    je .l305_2
    xorl %ecx, %ecx
.l305_2:
    shll %cl, %eax
    addl %ecx, %edx
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l305_1
    movl $32, %eax
    subl %edx, %eax
    retq
.l305_0:
    xorl %eax, %eax
    retq

ffsll:
    testq %rdi, %rdi
    je .l306_0
    pushq %rax
    callq __ctzdi2
    incl %eax
    addq $8, %rsp
    retq
.l306_0:
    xorl %eax, %eax
    retq

ffsl:
    testq %rdi, %rdi
    je .l307_0
    pushq %rax
    callq __ctzdi2
    incl %eax
    addq $8, %rsp
    retq
.l307_0:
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
    je .l314_0
    cmpl $31, %ecx
    jne .l314_1
    movl %edi, %ecx
    shll $13, %ecx
    xorl %edx, %edx
    testl %edi, %edi
    setne %dl
    shll $22, %edx
    orl %ecx, %edx
    addl %edx, %eax
    addl $2139095040, %eax
    jmp .l314_2
.l314_0:
    cvtsi2ss %edi, %xmm0
    mulss .l314_3(%rip), %xmm0
    testl %eax, %eax
    je .l314_4
    xorps .l314_5(%rip), %xmm0
    retq
.l314_1:
    shll $23, %ecx
    shll $13, %edi
    orl %ecx, %edi
    addl %edi, %eax
    addl $939524096, %eax
.l314_2:
    movd %eax, %xmm0
.l314_4:
    retq
    .section .rodata
    .balign 4
.l314_3:
    .long 0x33800000
    .balign 16
.l314_5:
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
    jne .l315_0
    movl %esi, %ecx
    shll %cl, %eax
    testq %rdi, %rdi
    je .l315_1
    movb $52, %cl
    subb %sil, %cl
    decb %sil
    shrq %cl, %rdi
    btsl %esi, %edi
    jmp .l315_2
.l315_0:
    movl %eax, %r9d
    sarl %r9d
    addl %r9d, %r8d
    addl $-1023, %r8d
    cmpl %eax, %r8d
    jge .l315_3
    addq %rcx, %rdi
    incq %rdi
    testl %r8d, %r8d
    jle .l315_4
    movl $52, %eax
    subl %esi, %eax
    jmp .l315_5
.l315_3:
    movl %esi, %ecx
    shll %cl, %eax
    orl %eax, %edx
    movl %edx, %eax
    retq
.l315_1:
    xorl %edi, %edi
.l315_2:
    orl %edx, %edi
    orl %edi, %eax
    retq
.l315_4:
    addl %esi, %r8d
    movl $53, %ecx
    subl %r8d, %ecx
    cmpl $54, %ecx
    movl $54, %eax
    cmovll %ecx, %eax
    xorl %r8d, %r8d
.l315_5:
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
    ja .l315_6
    sete %al
    movl %edi, %ecx
    andb %al, %cl
    movzbl %cl, %eax
.l315_6:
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
    jp .l323_0
    movsd %xmm0, 8(%rsp)
    fldl 8(%rsp)
    fucomi %st(1), %st
    jne .l323_1
    jnp .l323_2
.l323_1:
    movl %edi, %eax
    andl $1, %eax
    jne .l323_2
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
    jmp .l323_3
.l323_2:
    fstp %st(1)
.l323_0:
    fstp %st(0)
.l323_3:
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
    je .l335_0
    cmpl $32767, %esi
    jl .l335_1
    movabsq $9223090561878065152, %rax
    orq %rax, %rdi
.l335_0:
    xorl %edx, %edx
    movq %rdi, %rcx
    jmp .l335_2
.l335_1:
    testl %esi, %esi
    jle .l335_3
    movl %esi, %r9d
    jmp .l335_4
.l335_3:
    movl $1, %r8d
    subl %esi, %r8d
    movl $128, %ecx
    cmpl %ecx, %r8d
    cmovgel %ecx, %r8d
    xorl %r9d, %r9d
    cmpl $127, %r8d
    jbe .l335_5
    movl $1, %eax
    xorl %edx, %edx
    jmp .l335_4
.l335_5:
    cmpl $-63, %esi
    jg .l335_6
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
    jmp .l335_7
.l335_6:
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
.l335_7:
    movq %rcx, %rax
.l335_4:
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
    ja .l335_8
    cmpl $16384, %eax
    jne .l335_9
    movl %edx, %eax
    andl $1, %eax
    je .l335_9
.l335_8:
    addq $1, %rdx
    adcq $0, %rcx
.l335_9:
    orq %rdi, %rcx
.l335_2:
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
    je .l336_0
    cmpq %rcx, %r8
    je .l336_0
    leaq (%rdi,%rdi), %rbx
    orq %rsi, %rbx
    jne .l336_1
    leaq (%rdx,%rdx), %rcx
    orq %rax, %rcx
    je .l336_2
.l336_1:
    movabsq $-9223372036854775808, %r11
    movabsq $281474976710655, %r10
    movq %rdi, %r14
    shrq $48, %r14
    movq %rdi, %r9
    andl $32767, %r14d
    je .l336_3
    shldq $15, %rsi, %r9
    orq %r11, %r9
    movq %rsi, %r15
    shlq $15, %r15
    jmp .l336_4
.l336_0:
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
    ja .l336_5
    andb %bl, %r11b
    jne .l336_5
    testb %bpl, %bpl
    je .l336_6
    cmpq %rcx, %r10
    sete %r8b
    testq %rax, %rax
    setne %r9b
    cmpq %rcx, %r10
    ja .l336_7
    andb %r9b, %r8b
    je .l336_8
.l336_7:
    btsq $47, %rdx
    movq %rax, -96(%rsp)
    movq %rdx, -88(%rsp)
    movaps -96(%rsp), %xmm0
    jmp .l336_9
.l336_5:
    testb %bpl, %bpl
    je .l336_8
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
    jmp .l336_9
.l336_8:
    btsq $47, %rdi
    movq %rsi, -112(%rsp)
    movq %rdi, -104(%rsp)
    movaps -112(%rsp), %xmm0
    jmp .l336_9
.l336_3:
    andq %r10, %r9
    movq %r9, %rcx
    orq %rsi, %rcx
    je .l336_10
    xorl %r8d, %r8d
    movl $32, %ebp
    testq %r9, %r9
    je .l336_11
    movq %r9, %r14
.l336_12:
    movl %ebp, %ecx
    negb %cl
    movq %r14, %r15
    shrq %cl, %r15
    movl %ebp, %ecx
    testq %r15, %r15
    je .l336_13
    xorl %ecx, %ecx
.l336_13:
    shlq %cl, %r14
    addl %ecx, %r8d
    movl %ebp, %ecx
    shrl %ecx
    cmpl $2, %ebp
    movl %ecx, %ebp
    jae .l336_12
    xorl %ecx, %ecx
    testq %r14, %r14
    sete %cl
    addl %ecx, %r8d
    jne .l336_14
    xorl %r8d, %r8d
    movq %rsi, %r15
    jmp .l336_15
.l336_6:
    cmpq %rcx, %r9
    jne .l336_16
    cmpq %rdx, %rdi
    je .l336_17
    cmpq %rcx, %r8
    jne .l336_17
    movaps .l336_18(%rip), %xmm0
    jmp .l336_9
.l336_2:
    andq %rdi, %rdx
    movq %rdx, -40(%rsp)
    movq $0, -48(%rsp)
    movaps -48(%rsp), %xmm0
    jmp .l336_9
.l336_16:
    movq %rdx, -56(%rsp)
    movq %rax, -64(%rsp)
    movaps -64(%rsp), %xmm0
    jmp .l336_9
.l336_10:
    xorl %r14d, %r14d
    movq %rsi, %r15
    jmp .l336_4
.l336_11:
    movq %rsi, %r14
.l336_19:
    movl %ebp, %ecx
    negb %cl
    movq %r14, %r15
    shrq %cl, %r15
    movl %ebp, %ecx
    testq %r15, %r15
    je .l336_20
    xorl %ecx, %ecx
.l336_20:
    shlq %cl, %r14
    addl %ecx, %r8d
    movl %ebp, %ecx
    shrl %ecx
    cmpl $1, %ebp
    movl %ecx, %ebp
    ja .l336_19
    cmpq $1, %r14
    adcl $64, %r8d
.l336_14:
    cmpl $64, %r8d
    jl .l336_21
    movq %rsi, %r9
    movl %r8d, %ecx
    shlq %cl, %r9
    xorl %r15d, %r15d
    jmp .l336_15
.l336_21:
    movl %r8d, %ecx
    shldq %cl, %rsi, %r9
    movq %rsi, %r15
    shlq %cl, %r15
.l336_15:
    movl $16, %r14d
    subl %r8d, %r14d
.l336_4:
    movq %rdx, %rcx
    shrq $48, %rcx
    andl $32767, %ecx
    je .l336_22
    movq %rdx, %r10
    shldq $15, %rax, %r10
    orq %r11, %r10
    movq %rax, %r12
    shlq $15, %r12
    jmp .l336_23
.l336_22:
    andq %rdx, %r10
    movq %r10, %rcx
    orq %rax, %rcx
    je .l336_24
    xorl %r8d, %r8d
    movl $32, %ebp
    testq %r10, %r10
    je .l336_25
    movq %r10, %r12
.l336_26:
    movl %ebp, %ecx
    negb %cl
    movq %r12, %r13
    shrq %cl, %r13
    movl %ebp, %ecx
    testq %r13, %r13
    je .l336_27
    xorl %ecx, %ecx
.l336_27:
    shlq %cl, %r12
    addl %ecx, %r8d
    movl %ebp, %ecx
    shrl %ecx
    cmpl $2, %ebp
    movl %ecx, %ebp
    jae .l336_26
    xorl %ecx, %ecx
    testq %r12, %r12
    sete %cl
    addl %ecx, %r8d
    jne .l336_28
    xorl %r8d, %r8d
    movq %rax, %r12
    jmp .l336_29
.l336_24:
    xorl %ecx, %ecx
    movq %rax, %r12
    jmp .l336_23
.l336_25:
    movq %rax, %r12
.l336_30:
    movl %ebp, %ecx
    negb %cl
    movq %r12, %r13
    shrq %cl, %r13
    movl %ebp, %ecx
    testq %r13, %r13
    je .l336_31
    xorl %ecx, %ecx
.l336_31:
    shlq %cl, %r12
    addl %ecx, %r8d
    movl %ebp, %ecx
    shrl %ecx
    cmpl $1, %ebp
    movl %ecx, %ebp
    ja .l336_30
    cmpq $1, %r12
    adcl $64, %r8d
.l336_28:
    cmpl $64, %r8d
    jl .l336_32
    movq %rax, %r10
    movl %r8d, %ecx
    shlq %cl, %r10
    xorl %r12d, %r12d
    jmp .l336_29
.l336_32:
    movl %r8d, %ecx
    shldq %cl, %rax, %r10
    movq %rax, %r12
    shlq %cl, %r12
.l336_29:
    movl $16, %ecx
    subl %r8d, %ecx
.l336_23:
    testq %rbx, %rbx
    je .l336_33
    leaq (%rdx,%rdx), %r8
    orq %rax, %r8
    je .l336_34
    andq %r11, %rdi
    andq %r11, %rdx
    cmpl %ecx, %r14d
    jge .l336_35
.l336_36:
    movq %rdx, %rax
    movl %ecx, %esi
    movq %r10, %r11
    movq %r12, %r8
    jmp .l336_37
.l336_33:
    movq %rdx, -24(%rsp)
    movq %rax, -32(%rsp)
    movaps -32(%rsp), %xmm0
    jmp .l336_9
.l336_34:
    movq %rdi, -8(%rsp)
    movq %rsi, -16(%rsp)
    movaps -16(%rsp), %xmm0
    jmp .l336_9
.l336_35:
    jne .l336_38
    xorl %eax, %eax
    cmpq %r12, %r15
    setae %al
    xorl %esi, %esi
    cmpq %r10, %r9
    setae %sil
    cmovel %eax, %esi
    testb %sil, %sil
    je .l336_36
    movq %rdi, %rax
    movl %r14d, %esi
    movq %r9, %r11
    movq %r15, %r8
    movq %r12, %r15
    movq %r10, %r9
    jmp .l336_39
.l336_38:
    movq %rdi, %rax
    movl %r14d, %esi
    movq %r9, %r11
    movq %r15, %r8
    movq %r12, %r15
    movq %r10, %r9
    movl %ecx, %r14d
.l336_39:
    movq %rdx, %rdi
.l336_37:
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
    je .l336_40
    cmpl $128, %ebp
    jl .l336_41
    xorl %ecx, %ecx
    orq %rdx, %r8
    setne %cl
    jmp .l336_42
.l336_41:
    cmpl $64, %ebp
    jl .l336_43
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
.l336_42:
    xorl %edx, %edx
    jmp .l336_44
.l336_17:
    movq %rdi, -72(%rsp)
    movq %rsi, -80(%rsp)
    movaps -80(%rsp), %xmm0
    jmp .l336_9
.l336_43:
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
.l336_44:
    movq %rcx, %r8
.l336_40:
    shrq $2, %r11
    orq %rbx, %r10
    cmpq %rdi, %rax
    jne .l336_45
    addq %r10, %r8
    adcq %r11, %rdx
    jmp .l336_46
.l336_45:
    subq %r8, %r10
    sbbq %rdx, %r11
    movq %r11, %rdx
    movq %r10, %r8
.l336_46:
    movq %r8, %rcx
    orq %rdx, %rcx
    je .l336_47
    addl $2, %esi
    xorl %edi, %edi
    movl $32, %r9d
    testq %rdx, %rdx
    je .l336_48
    movq %rdx, %r10
.l336_49:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l336_50
    xorl %ecx, %ecx
.l336_50:
    shlq %cl, %r10
    addl %ecx, %edi
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l336_49
    cmpq $1, %r10
    adcl $0, %edi
    subl %edi, %esi
    testl %edi, %edi
    jne .l336_51
    jmp .l336_52
.l336_47:
    xorps %xmm0, %xmm0
.l336_9:
    addq $8, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l336_48:
    movq %r8, %r10
.l336_53:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l336_54
    xorl %ecx, %ecx
.l336_54:
    shlq %cl, %r10
    addl %ecx, %edi
    movl %r9d, %ecx
    shrl %ecx
    cmpl $1, %r9d
    movl %ecx, %r9d
    ja .l336_53
    cmpq $1, %r10
    adcl $64, %edi
    subl %edi, %esi
.l336_51:
    cmpl $64, %edi
    jl .l336_55
    movl %edi, %ecx
    shlq %cl, %r8
    movq %r8, %rdx
    xorl %r8d, %r8d
    jmp .l336_52
.l336_55:
    movl %edi, %ecx
    shldq %cl, %r8, %rdx
    shlq %cl, %r8
.l336_52:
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
.l336_18:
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
    je .l339_0
    movq %r9, %rcx
    andq %rax, %rcx
    cmpq %rax, %rcx
    je .l339_0
    leaq (%r11,%r11), %rax
    orq %rdi, %rax
    je .l339_1
    leaq (%r9,%r9), %rax
    orq %r10, %rax
    je .l339_1
    movabsq $281474976710655, %r14
    movq %r11, %rcx
    shrq $48, %rcx
    andl $32767, %ecx
    je .l339_2
    shldq $15, %rdi, %r11
    orq %rdx, %r11
    shlq $15, %rdi
    jmp .l339_3
.l339_0:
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
    ja .l339_4
    andb %cl, %sil
    jne .l339_4
    testb %r8b, %r8b
    je .l339_5
    cmpq %rax, %rdx
    sete %cl
    testq %r10, %r10
    setne %sil
    cmpq %rax, %rdx
    ja .l339_6
    andb %cl, %sil
    je .l339_7
.l339_6:
    btsq $47, %r9
    movq %r10, -48(%rsp)
    movq %r9, -40(%rsp)
    movaps -48(%rsp), %xmm0
    jmp .l339_8
.l339_1:
    movq %r15, -8(%rsp)
    movq $0, -16(%rsp)
    movaps -16(%rsp), %xmm0
    jmp .l339_8
.l339_4:
    testb %r8b, %r8b
    je .l339_7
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
    jmp .l339_8
.l339_7:
    btsq $47, %r11
    movq %rdi, -64(%rsp)
    movq %r11, -56(%rsp)
    movaps -64(%rsp), %xmm0
    jmp .l339_8
.l339_5:
    addq %r11, %r11
    movaps .l339_9(%rip), %xmm0
    orq %rdi, %r11
    je .l339_8
    addq %r9, %r9
    orq %r10, %r9
    je .l339_8
    orq %rax, %r15
    movq %r15, -24(%rsp)
    movq $0, -32(%rsp)
    movaps -32(%rsp), %xmm0
    jmp .l339_8
.l339_2:
    andq %r14, %r11
    movq %r11, %rax
    orq %rdi, %rax
    je .l339_10
    xorl %eax, %eax
    testq %r11, %r11
    je .l339_11
    movl $32, %ebx
    movq %r11, %rsi
.l339_12:
    movl %ebx, %ecx
    negb %cl
    movq %rsi, %r8
    shrq %cl, %r8
    movl %ebx, %ecx
    testq %r8, %r8
    je .l339_13
    xorl %ecx, %ecx
.l339_13:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %ebx, %ecx
    shrl %ecx
    cmpl $2, %ebx
    movl %ecx, %ebx
    jae .l339_12
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %eax
    jne .l339_14
    xorl %eax, %eax
    jmp .l339_15
.l339_10:
    xorl %ecx, %ecx
    jmp .l339_3
.l339_11:
    movl $32, %esi
    movq %rdi, %rbx
.l339_16:
    movl %esi, %ecx
    negb %cl
    movq %rbx, %r8
    shrq %cl, %r8
    movl %esi, %ecx
    testq %r8, %r8
    je .l339_17
    xorl %ecx, %ecx
.l339_17:
    shlq %cl, %rbx
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l339_16
    cmpq $1, %rbx
    adcl $64, %eax
.l339_14:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l339_18
    shlq %cl, %rdi
    movq %rdi, %r11
    xorl %edi, %edi
    jmp .l339_15
.l339_18:
    shldq %cl, %rdi, %r11
    shlq %cl, %rdi
.l339_15:
    movl $16, %ecx
    subl %eax, %ecx
.l339_3:
    movq %r9, %rax
    shrq $48, %rax
    andl $32767, %eax
    movq %r15, -112(%rsp)
    movq %rcx, -120(%rsp)
    je .l339_19
    movq %rax, -128(%rsp)
    shldq $15, %r10, %r9
    orq %rdx, %r9
    shlq $15, %r10
    jmp .l339_20
.l339_19:
    andq %r14, %r9
    movq %r9, %rax
    orq %r10, %rax
    je .l339_21
    xorl %eax, %eax
    testq %r9, %r9
    je .l339_22
    movl $32, %esi
    movq %r9, %rdx
.l339_23:
    movl %esi, %ecx
    negb %cl
    movq %rdx, %r8
    shrq %cl, %r8
    movl %esi, %ecx
    testq %r8, %r8
    je .l339_24
    xorl %ecx, %ecx
.l339_24:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $2, %esi
    movl %ecx, %esi
    jae .l339_23
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l339_25
    xorl %eax, %eax
    jmp .l339_26
.l339_21:
    xorl %eax, %eax
    movq %rax, -128(%rsp)
    jmp .l339_20
.l339_22:
    movl $32, %edx
    movq %r10, %rsi
.l339_27:
    movl %edx, %ecx
    negb %cl
    movq %rsi, %r8
    shrq %cl, %r8
    movl %edx, %ecx
    testq %r8, %r8
    je .l339_28
    xorl %ecx, %ecx
.l339_28:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l339_27
    cmpq $1, %rsi
    adcl $64, %eax
.l339_25:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l339_29
    shlq %cl, %r10
    movq %r10, %r9
    xorl %r10d, %r10d
    jmp .l339_26
.l339_29:
    shldq %cl, %r10, %r9
    shlq %cl, %r10
.l339_26:
    movl $16, %ecx
    subl %eax, %ecx
    movq %rcx, -128(%rsp)
.l339_20:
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
    je .l339_30
    testq %rdx, %rdx
    movq -112(%rsp), %rdi
    je .l339_31
    xorl %r8d, %r8d
    movl $32, %esi
    movq %rdx, %r9
.l339_32:
    movl %esi, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %esi, %ecx
    testq %r10, %r10
    je .l339_33
    xorl %ecx, %ecx
.l339_33:
    shlq %cl, %r9
    addl %ecx, %r8d
    movl %esi, %ecx
    shrl %ecx
    cmpl $2, %esi
    movl %ecx, %esi
    jae .l339_32
    cmpq $1, %r9
    adcl $0, %r8d
    movq -120(%rsp), %rsi
    addl -128(%rsp), %esi
    subl %r8d, %esi
    addl $-16382, %esi
    testl %r8d, %r8d
    jne .l339_34
    jmp .l339_35
.l339_30:
    movq -112(%rsp), %rax
    movq %rax, 8(%rsp)
    movq $0, (%rsp)
    movaps (%rsp), %xmm0
.l339_8:
    addq $56, %rsp
    popq %rbx
    popq %r12
    popq %r13
    popq %r14
    popq %r15
    popq %rbp
    retq
.l339_31:
    xorl %r8d, %r8d
    movl $32, %esi
    movq %rax, %r9
.l339_36:
    movl %esi, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %esi, %ecx
    testq %r10, %r10
    je .l339_37
    xorl %ecx, %ecx
.l339_37:
    shlq %cl, %r9
    addl %ecx, %r8d
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l339_36
    cmpq $1, %r9
    adcl $64, %r8d
    movq -120(%rsp), %rsi
    addl -128(%rsp), %esi
    subl %r8d, %esi
    addl $-16382, %esi
.l339_34:
    cmpl $64, %r8d
    jl .l339_38
    movl %r8d, %ecx
    shlq %cl, %rax
    movq %rax, %rdx
    xorl %eax, %eax
    jmp .l339_35
.l339_38:
    movl %r8d, %ecx
    shldq %cl, %rax, %rdx
    shlq %cl, %rax
.l339_35:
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
.l339_9:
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
    je .l340_0
    movq %r10, %rsi
    andq %rax, %rsi
    cmpq %rax, %rsi
    je .l340_0
    leaq (%r10,%r10), %rsi
    leaq (%rdx,%rdx), %rcx
    orq %r8, %rcx
    orq %r9, %rsi
    je .l340_1
    testq %rcx, %rcx
    je .l340_2
    movabsq $281474976710655, %rbx
    movq %rdx, %rsi
    shrq $48, %rsi
    andl $32767, %esi
    je .l340_3
    shldq $15, %r8, %rdx
    orq %r11, %rdx
    shlq $15, %r8
    jmp .l340_4
.l340_0:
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
    ja .l340_5
    andb %sil, %bl
    jne .l340_5
    testb %bpl, %bpl
    je .l340_6
    cmpq %rax, %r11
    sete %cl
    testq %r9, %r9
    setne %sil
    cmpq %rax, %r11
    ja .l340_7
    andb %cl, %sil
    je .l340_8
.l340_7:
    btsq $47, %r10
    movq %r9, -96(%rsp)
    movq %r10, -88(%rsp)
    movaps -96(%rsp), %xmm0
    jmp .l340_9
.l340_5:
    testb %bpl, %bpl
    je .l340_8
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
    jmp .l340_9
.l340_8:
    btsq $47, %rdx
    movq %r8, -112(%rsp)
    movq %rdx, -104(%rsp)
    movaps -112(%rsp), %xmm0
    jmp .l340_9
.l340_1:
    testq %rcx, %rcx
    je .l340_10
    orq %rax, %rdi
    movq %rdi, -56(%rsp)
    movq $0, -64(%rsp)
    movaps -64(%rsp), %xmm0
    jmp .l340_9
.l340_6:
    andq %r10, %rdx
    notq %rdx
    testq %rdx, %rax
    jne .l340_11
.l340_10:
    movaps .l340_12(%rip), %xmm0
    jmp .l340_9
.l340_2:
    movq %rdi, -40(%rsp)
    movq $0, -48(%rsp)
    movaps -48(%rsp), %xmm0
    jmp .l340_9
.l340_3:
    andq %rbx, %rdx
    movq %rdx, %rax
    orq %r8, %rax
    je .l340_13
    xorl %eax, %eax
    testq %rdx, %rdx
    je .l340_14
    movl $32, %ebp
    movq %rdx, %rsi
.l340_15:
    movl %ebp, %ecx
    negb %cl
    movq %rsi, %r14
    shrq %cl, %r14
    movl %ebp, %ecx
    testq %r14, %r14
    je .l340_16
    xorl %ecx, %ecx
.l340_16:
    shlq %cl, %rsi
    addl %ecx, %eax
    movl %ebp, %ecx
    shrl %ecx
    cmpl $2, %ebp
    movl %ecx, %ebp
    jae .l340_15
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %eax
    jne .l340_17
    xorl %eax, %eax
    jmp .l340_18
.l340_11:
    movq %rdi, %rdx
    orq %rax, %rdx
    cmpq %rax, %rcx
    cmovneq %rdi, %rdx
    movq %rdx, -72(%rsp)
    movq $0, -80(%rsp)
    movaps -80(%rsp), %xmm0
.l340_9:
    popq %rbx
    popq %r12
    popq %r14
    popq %r15
    popq %rbp
    retq
.l340_13:
    xorl %esi, %esi
    jmp .l340_4
.l340_14:
    movl $32, %esi
    movq %r8, %r14
.l340_19:
    movl %esi, %ecx
    negb %cl
    movq %r14, %r15
    shrq %cl, %r15
    movl %esi, %ecx
    testq %r15, %r15
    je .l340_20
    xorl %ecx, %ecx
.l340_20:
    shlq %cl, %r14
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l340_19
    cmpq $1, %r14
    adcl $64, %eax
.l340_17:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l340_21
    shlq %cl, %r8
    movq %r8, %rdx
    xorl %r8d, %r8d
    jmp .l340_18
.l340_21:
    shldq %cl, %r8, %rdx
    shlq %cl, %r8
.l340_18:
    movl $16, %esi
    subl %eax, %esi
.l340_4:
    movq %r10, %rcx
    shrq $48, %rcx
    andl $32767, %ecx
    je .l340_22
    shldq $15, %r9, %r10
    orq %r11, %r10
    shlq $15, %r9
    jmp .l340_23
.l340_22:
    andq %rbx, %r10
    movq %r10, %rax
    orq %r9, %rax
    je .l340_24
    xorl %eax, %eax
    testq %r10, %r10
    je .l340_25
    movl $32, %ebx
    movq %r10, %r11
.l340_26:
    movl %ebx, %ecx
    negb %cl
    movq %r11, %r14
    shrq %cl, %r14
    movl %ebx, %ecx
    testq %r14, %r14
    je .l340_27
    xorl %ecx, %ecx
.l340_27:
    shlq %cl, %r11
    addl %ecx, %eax
    movl %ebx, %ecx
    shrl %ecx
    cmpl $2, %ebx
    movl %ecx, %ebx
    jae .l340_26
    xorl %ecx, %ecx
    testq %r11, %r11
    sete %cl
    addl %ecx, %eax
    jne .l340_28
    xorl %eax, %eax
    jmp .l340_29
.l340_24:
    xorl %ecx, %ecx
    jmp .l340_23
.l340_25:
    movl $32, %r11d
    movq %r9, %rbx
.l340_30:
    movl %r11d, %ecx
    negb %cl
    movq %rbx, %r14
    shrq %cl, %r14
    movl %r11d, %ecx
    testq %r14, %r14
    je .l340_31
    xorl %ecx, %ecx
.l340_31:
    shlq %cl, %rbx
    addl %ecx, %eax
    movl %r11d, %ecx
    shrl %ecx
    cmpl $1, %r11d
    movl %ecx, %r11d
    ja .l340_30
    cmpq $1, %rbx
    adcl $64, %eax
.l340_28:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l340_32
    shlq %cl, %r9
    movq %r9, %r10
    xorl %r9d, %r9d
    jmp .l340_29
.l340_32:
    shldq %cl, %r9, %r10
    shlq %cl, %r9
.l340_29:
    movl $16, %ecx
    subl %eax, %ecx
.l340_23:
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
    je .l340_33
    addl $16383, %esi
    jmp .l340_34
.l340_33:
    andq $-2, %rdx
    shrq $63, %rcx
    orq %rdx, %rcx
    addq %r8, %r8
    addl $16382, %esi
    movq %rcx, %rax
.l340_34:
    movl $128, %r10d
    xorl %edx, %edx
    xorl %ecx, %ecx
.l340_35:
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
    jne .l340_36
    subq %r9, %r8
    sbbq %r11, %rax
    cmpq $64, %r10
    jb .l340_37
    addb $-65, %bl
    btsq %rbx, %rdx
    jmp .l340_36
.l340_37:
    btsq %r10, %rcx
.l340_36:
    shldq $1, %r8, %rax
    addq %r8, %r8
    cmpq $12, %r10
    ja .l340_35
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
.l340_12:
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
    ja .l342_0
    andb %sil, %dil
    jne .l342_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l342_0
    andb %r9b, %r10b
    jne .l342_0
    leaq (%rdx,%rdx), %r8
    orq %rcx, %r8
    jne .l342_1
    leaq (%rsi,%rsi), %r8
    orq %rdi, %r8
    je .l342_2
.l342_1:
    xorq %rdx, %rsi
    js .l342_0
    xorq %rdi, %rcx
    xorl %eax, %eax
    orq %rsi, %rcx
    setne %al
.l342_0:
    retq
.l342_2:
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
    ja .l343_0
    andb %sil, %dil
    jne .l343_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l343_0
    andb %r9b, %r10b
    jne .l343_0
    leaq (%rdx,%rdx), %r8
    orq %rcx, %r8
    jne .l343_1
    leaq (%rsi,%rsi), %r8
    orq %rdi, %r8
    je .l343_2
.l343_1:
    xorq %rdx, %rsi
    js .l343_0
    xorq %rdi, %rcx
    xorl %eax, %eax
    orq %rsi, %rcx
    setne %al
.l343_0:
    retq
.l343_2:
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
    ja .l344_0
    andb %sil, %dil
    jne .l344_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l344_0
    andb %r9b, %r10b
    jne .l344_0
    leaq (%rcx,%rcx), %rax
    orq %rdx, %rax
    jne .l344_1
    leaq (%rsi,%rsi), %rax
    orq %rdi, %rax
    je .l344_2
.l344_1:
    movq %rsi, %rax
    xorq %rcx, %rax
    js .l344_3
    cmpq %rdi, %rdx
    jne .l344_4
    cmpq %rsi, %rcx
    jne .l344_4
.l344_2:
    xorl %eax, %eax
    jmp .l344_0
.l344_3:
    xorl %edx, %edx
    testq %rcx, %rcx
    setns %dl
    shlq $33, %rdx
    movabsq $-4294967296, %rax
    addq %rdx, %rax
    jmp .l344_0
.l344_4:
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
.l344_0:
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
    ja .l345_0
    andb %sil, %dil
    jne .l345_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l345_0
    andb %r9b, %r10b
    jne .l345_0
    leaq (%rcx,%rcx), %rax
    orq %rdx, %rax
    jne .l345_1
    leaq (%rsi,%rsi), %rax
    orq %rdi, %rax
    je .l345_2
.l345_1:
    movq %rsi, %rax
    xorq %rcx, %rax
    js .l345_3
    cmpq %rdi, %rdx
    jne .l345_4
    cmpq %rsi, %rcx
    jne .l345_4
.l345_2:
    xorl %eax, %eax
    jmp .l345_0
.l345_3:
    xorl %edx, %edx
    testq %rcx, %rcx
    setns %dl
    shlq $33, %rdx
    movabsq $-4294967296, %rax
    addq %rdx, %rax
    jmp .l345_0
.l345_4:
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
.l345_0:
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
    ja .l346_0
    andb %sil, %dil
    jne .l346_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l346_0
    andb %r9b, %r10b
    jne .l346_0
    leaq (%rcx,%rcx), %r8
    orq %rdx, %r8
    jne .l346_1
    leaq (%rsi,%rsi), %r8
    orq %rdi, %r8
    je .l346_2
.l346_1:
    movq %rsi, %r8
    xorq %rcx, %r8
    js .l346_3
    cmpq %rdi, %rdx
    jne .l346_4
    cmpq %rsi, %rcx
    jne .l346_4
.l346_2:
    xorl %eax, %eax
    jmp .l346_0
.l346_3:
    testq %rcx, %rcx
    movabsq $4294967296, %rcx
    cmovnsq %rcx, %rax
    jmp .l346_0
.l346_4:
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
.l346_0:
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
    ja .l347_0
    andb %sil, %dil
    jne .l347_0
    movabsq $9223372036854775807, %r11
    movq -40(%rsp), %rdi
    movq -32(%rsp), %rsi
    andq %rsi, %r11
    cmpq %r8, %r11
    sete %r9b
    testq %rdi, %rdi
    setne %r10b
    cmpq %r8, %r11
    ja .l347_0
    andb %r9b, %r10b
    jne .l347_0
    leaq (%rcx,%rcx), %r8
    orq %rdx, %r8
    jne .l347_1
    leaq (%rsi,%rsi), %r8
    orq %rdi, %r8
    je .l347_2
.l347_1:
    movq %rsi, %r8
    xorq %rcx, %r8
    js .l347_3
    cmpq %rdi, %rdx
    jne .l347_4
    cmpq %rsi, %rcx
    jne .l347_4
.l347_2:
    xorl %eax, %eax
    jmp .l347_0
.l347_3:
    testq %rcx, %rcx
    movabsq $4294967296, %rcx
    cmovnsq %rcx, %rax
    jmp .l347_0
.l347_4:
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
.l347_0:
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
    je .l349_0
    cmpl $2047, %ecx
    jne .l349_1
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
.l349_0:
    testq %rdx, %rdx
    je .l349_2
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %r8
.l349_3:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l349_4
    xorl %ecx, %ecx
.l349_4:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l349_3
    cmpq $1, %r8
    adcl $0, %eax
    movl $15372, %esi
    subl %eax, %esi
    testl %eax, %eax
    je .l349_5
    cmpl $63, %eax
    jbe .l349_6
    xorl %edx, %edx
    jmp .l349_5
.l349_1:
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
.l349_2:
    movq %rdi, -16(%rsp)
    movq $0, -24(%rsp)
    movaps -24(%rsp), %xmm0
    retq
.l349_6:
    movl %eax, %ecx
    shlq %cl, %rdx
.l349_5:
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
    je .l350_0
    movzbl %al, %ecx
    cmpl $255, %ecx
    jne .l350_1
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
.l350_0:
    testq %rdx, %rdx
    je .l350_2
    shlq $32, %rdx
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %r8
.l350_3:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l350_4
    xorl %ecx, %ecx
.l350_4:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l350_3
    cmpq $1, %r8
    adcl $0, %eax
    movl $16265, %esi
    subl %eax, %esi
    testl %eax, %eax
    je .l350_5
    cmpl $63, %eax
    jbe .l350_6
    xorl %edx, %edx
    jmp .l350_5
.l350_1:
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
.l350_2:
    movq %rdi, -16(%rsp)
    movq $0, -24(%rsp)
    movaps -24(%rsp), %xmm0
    retq
.l350_6:
    movl %eax, %ecx
    shlq %cl, %rdx
.l350_5:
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
    ja .l351_0
    andb %cl, %dl
    jne .l351_0
    movabsq $9218868437227405312, %r8
    movq %rsi, %rcx
    notq %rcx
    testq %rcx, %rax
    je .l351_1
    movq %rsi, %rdx
    shrq $48, %rdx
    andl $32767, %edx
    je .l351_2
    movq %rsi, %r10
    shldq $15, %r9, %r10
    orq %rdi, %r10
    shlq $15, %r9
    jmp .l351_3
.l351_0:
    shrdq $48, %rsi, %r9
    shrq $12, %r9
    movabsq $9221120237041090560, %r8
    orq %r9, %r8
.l351_1:
    andq %rdi, %rsi
    orq %r8, %rsi
    movq %rsi, %xmm0
    popq %rbx
    retq
.l351_2:
    movabsq $281474976710655, %r10
    andq %rsi, %r10
    movq %r10, %rax
    orq %r9, %rax
    je .l351_4
    xorl %eax, %eax
    testq %r10, %r10
    je .l351_5
    movl $32, %r11d
    movq %r10, %rdx
.l351_6:
    movl %r11d, %ecx
    negb %cl
    movq %rdx, %rbx
    shrq %cl, %rbx
    movl %r11d, %ecx
    testq %rbx, %rbx
    je .l351_7
    xorl %ecx, %ecx
.l351_7:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %r11d, %ecx
    shrl %ecx
    cmpl $2, %r11d
    movl %ecx, %r11d
    jae .l351_6
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l351_8
    xorl %eax, %eax
    jmp .l351_9
.l351_4:
    xorl %eax, %eax
    testq %r9, %r9
    setne %al
    movl $1, %r8d
    orq %rax, %r10
    jne .l351_10
    jmp .l351_11
.l351_5:
    movl $32, %edx
    movq %r9, %r11
.l351_12:
    movl %edx, %ecx
    negb %cl
    movq %r11, %rbx
    shrq %cl, %rbx
    movl %edx, %ecx
    testq %rbx, %rbx
    je .l351_13
    xorl %ecx, %ecx
.l351_13:
    shlq %cl, %r11
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l351_12
    cmpq $1, %r11
    adcl $64, %eax
.l351_8:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l351_14
    shlq %cl, %r9
    movq %r9, %r10
    xorl %r9d, %r9d
    jmp .l351_9
.l351_14:
    shldq %cl, %r9, %r10
    shlq %cl, %r9
.l351_9:
    movl $16, %edx
    subl %eax, %edx
.l351_3:
    xorl %eax, %eax
    testq %r9, %r9
    setne %al
    orq %r10, %rax
    je .l351_11
    cmpl $17406, %edx
    jg .l351_1
    cmpl $15360, %edx
    jg .l351_15
    movl $1, %r8d
    cmpl $15298, %edx
    jl .l351_10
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
.l351_10:
    movq %r8, %rcx
    shrq $11, %rcx
    movq %r8, %rax
    jmp .l351_16
.l351_11:
    xorl %r8d, %r8d
    jmp .l351_1
.l351_15:
    addl $1024, %edx
    shrq $11, %r10
    shlq $52, %rdx
    movabsq $-4503599627370496, %rcx
    addq %r10, %rcx
    addq %rdx, %rcx
.l351_16:
    andl $2047, %eax
    movl $1, %r8d
    cmpq $1024, %rax
    ja .l351_17
    cmpl $1024, %eax
    sete %al
    movl %ecx, %edx
    andb %al, %dl
    movzbl %dl, %r8d
.l351_17:
    addq %rcx, %r8
    jmp .l351_1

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
    ja .l352_0
    andb %cl, %dl
    jne .l352_0
    movq %rsi, %rcx
    notq %rcx
    movl $2139095040, %edi
    testq %rcx, %rax
    je .l352_1
    movq %rsi, %rdx
    shrq $48, %rdx
    andl $32767, %edx
    je .l352_2
    movq %rsi, %rax
    shldq $15, %r8, %rax
    movabsq $9223372036854775807, %r9
    incq %r9
    orq %rax, %r9
    shlq $15, %r8
    jmp .l352_3
.l352_0:
    movq %rsi, %rdi
    shrq $25, %rdi
    andl $4194303, %edi
    orq $2143289344, %rdi
.l352_1:
    shrq $32, %rsi
    andl $-2147483648, %esi
    orl %edi, %esi
    movd %esi, %xmm0
    retq
.l352_2:
    movabsq $281474976710655, %r9
    andq %rsi, %r9
    movq %r9, %rax
    orq %r8, %rax
    je .l352_4
    xorl %eax, %eax
    testq %r9, %r9
    je .l352_5
    movl $32, %r10d
    movq %r9, %rdx
.l352_6:
    movl %r10d, %ecx
    negb %cl
    movq %rdx, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l352_7
    xorl %ecx, %ecx
.l352_7:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l352_6
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l352_8
    xorl %eax, %eax
    jmp .l352_9
.l352_4:
    xorl %eax, %eax
    testq %r8, %r8
    setne %al
    movl $1, %edi
    orq %rax, %r9
    jne .l352_10
    jmp .l352_11
.l352_5:
    movl $32, %edx
    movq %r8, %r10
.l352_12:
    movl %edx, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %edx, %ecx
    testq %r11, %r11
    je .l352_13
    xorl %ecx, %ecx
.l352_13:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l352_12
    cmpq $1, %r10
    adcl $64, %eax
.l352_8:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l352_14
    shlq %cl, %r8
    movq %r8, %r9
    xorl %r8d, %r8d
    jmp .l352_9
.l352_14:
    shldq %cl, %r8, %r9
    shlq %cl, %r8
.l352_9:
    movl $16, %edx
    subl %eax, %edx
.l352_3:
    xorl %eax, %eax
    testq %r8, %r8
    setne %al
    orq %r9, %rax
    je .l352_11
    cmpl $16510, %edx
    jg .l352_1
    cmpl $16256, %edx
    jg .l352_15
    movl $1, %edi
    cmpl $16194, %edx
    jl .l352_10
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
.l352_10:
    movq %rdi, %rcx
    shrq $40, %rcx
    movq %rdi, %rax
    jmp .l352_16
.l352_11:
    xorl %edi, %edi
    jmp .l352_1
.l352_15:
    addl $-16256, %edx
    shrq $40, %r9
    movl %edx, %ecx
    shlq $23, %rcx
    addq %r9, %rcx
    addq $-8388608, %rcx
.l352_16:
    movabsq $549755813888, %rdx
    movabsq $1099511627775, %r8
    andq %rax, %r8
    movl $1, %edi
    cmpq %rdx, %r8
    ja .l352_17
    sete %al
    movl %ecx, %edx
    andb %al, %dl
    movzbl %dl, %edi
.l352_17:
    addq %rcx, %rdi
    jmp .l352_1

__floatunditf:
    testq %rdi, %rdi
    je .l353_0
    movq %rdi, %rdx
    xorl %eax, %eax
    movl $32, %esi
.l353_1:
    movl %esi, %ecx
    negb %cl
    movq %rdi, %r8
    shrq %cl, %r8
    movl %esi, %ecx
    testq %r8, %r8
    je .l353_2
    xorl %ecx, %ecx
.l353_2:
    shlq %cl, %rdi
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l353_1
    cmpq $1, %rdi
    adcl $0, %eax
    movl $16446, %esi
    subl %eax, %esi
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %edi, %edi
    xorl %ecx, %ecx
    jmp __lasm_quad_pack
.l353_0:
    xorps %xmm0, %xmm0
    retq

__floatditf:
    movq %rdi, %rdx
    negq %rdx
    cmovsq %rdi, %rdx
    jae .l354_0
    movabsq $-9223372036854775808, %rax
    andq %rax, %rdi
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %r8
.l354_1:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l354_2
    xorl %ecx, %ecx
.l354_2:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l354_1
    cmpq $1, %r8
    adcl $0, %eax
    movl $16446, %esi
    subl %eax, %esi
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %ecx, %ecx
    jmp __lasm_quad_pack
.l354_0:
    xorps %xmm0, %xmm0
    retq

__floatunsitf:
    testl %edi, %edi
    je .l355_0
    movl %edi, %edx
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %rdi
.l355_1:
    movl %esi, %ecx
    negb %cl
    movq %rdi, %r8
    shrq %cl, %r8
    movl %esi, %ecx
    testq %r8, %r8
    je .l355_2
    xorl %ecx, %ecx
.l355_2:
    shlq %cl, %rdi
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l355_1
    cmpq $1, %rdi
    adcl $0, %eax
    movl $16446, %esi
    subl %eax, %esi
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %edi, %edi
    xorl %ecx, %ecx
    jmp __lasm_quad_pack
.l355_0:
    xorps %xmm0, %xmm0
    retq

__floatsitf:
    movl %edi, %edx
    negl %edx
    cmovsl %edi, %edx
    jae .l356_0
    andl $-2147483648, %edi
    shlq $32, %rdi
    xorl %eax, %eax
    movl $32, %esi
    movq %rdx, %r8
.l356_1:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l356_2
    xorl %ecx, %ecx
.l356_2:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l356_1
    cmpq $1, %r8
    adcl $0, %eax
    movl $16446, %esi
    subl %eax, %esi
    movl %eax, %ecx
    shlq %cl, %rdx
    xorl %ecx, %ecx
    jmp __lasm_quad_pack
.l356_0:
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
    je .l357_0
    shrdq $49, %rsi, %r8
    orq %rdx, %r8
    movq %r8, %rdi
    jmp .l357_1
.l357_0:
    movabsq $281474976710655, %rdi
    andq %rsi, %rdi
    movq %rdi, %rax
    orq %r8, %rax
    je .l357_2
    xorl %eax, %eax
    testq %rdi, %rdi
    je .l357_3
    movl $32, %r10d
    movq %rdi, %r9
.l357_4:
    movl %r10d, %ecx
    negb %cl
    movq %r9, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l357_5
    xorl %ecx, %ecx
.l357_5:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l357_4
    xorl %ecx, %ecx
    testq %r9, %r9
    sete %cl
    addl %ecx, %eax
    jne .l357_6
    xorl %eax, %eax
    jmp .l357_7
.l357_3:
    movl $32, %r9d
    movq %r8, %r10
.l357_8:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l357_9
    xorl %ecx, %ecx
.l357_9:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $1, %r9d
    movl %ecx, %r9d
    ja .l357_8
    cmpq $1, %r10
    adcl $64, %eax
.l357_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l357_10
    shlq %cl, %r8
    movq %r8, %rdi
    jmp .l357_7
.l357_10:
    shldq %cl, %r8, %rdi
.l357_7:
    movl $16, %r9d
    subl %eax, %r9d
.l357_1:
    cmpl $16383, %r9d
    jge .l357_11
.l357_2:
    xorl %eax, %eax
    retq
.l357_11:
    leal -16383(%r9), %eax
    cmpl $31, %eax
    jae .l357_12
    movb $62, %cl
    subb %r9b, %cl
    shrq %cl, %rdi
    movq %rdi, %rax
    negq %rax
    testq %rdx, %rsi
    cmoveq %rdi, %rax
    retq
.l357_12:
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
    je .l358_0
    shrdq $49, %rsi, %r8
    orq %rdx, %r8
    movq %r8, %rdi
    jmp .l358_1
.l358_0:
    movabsq $281474976710655, %rdi
    andq %rsi, %rdi
    movq %rdi, %rax
    orq %r8, %rax
    je .l358_2
    xorl %eax, %eax
    testq %rdi, %rdi
    je .l358_3
    movl $32, %r10d
    movq %rdi, %r9
.l358_4:
    movl %r10d, %ecx
    negb %cl
    movq %r9, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l358_5
    xorl %ecx, %ecx
.l358_5:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l358_4
    xorl %ecx, %ecx
    testq %r9, %r9
    sete %cl
    addl %ecx, %eax
    jne .l358_6
    xorl %eax, %eax
    jmp .l358_7
.l358_3:
    movl $32, %r9d
    movq %r8, %r10
.l358_8:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l358_9
    xorl %ecx, %ecx
.l358_9:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $1, %r9d
    movl %ecx, %r9d
    ja .l358_8
    cmpq $1, %r10
    adcl $64, %eax
.l358_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l358_10
    shlq %cl, %r8
    movq %r8, %rdi
    jmp .l358_7
.l358_10:
    shldq %cl, %r8, %rdi
.l358_7:
    movl $16, %r9d
    subl %eax, %r9d
.l358_1:
    cmpl $16383, %r9d
    jge .l358_11
.l358_2:
    xorl %eax, %eax
    retq
.l358_11:
    leal -16383(%r9), %eax
    cmpl $63, %eax
    jae .l358_12
    movb $62, %cl
    subb %r9b, %cl
    shrq %cl, %rdi
    movq %rdi, %rax
    negq %rax
    testq %rdx, %rsi
    cmoveq %rdi, %rax
    retq
.l358_12:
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
    je .l359_0
    shrdq $49, %rsi, %rdi
    btsq $63, %rdi
    movq %rdi, %rdx
    jmp .l359_1
.l359_0:
    movabsq $281474976710655, %rdx
    andq %rsi, %rdx
    movq %rdx, %rax
    orq %rdi, %rax
    je .l359_2
    xorl %eax, %eax
    testq %rdx, %rdx
    je .l359_3
    movl $32, %r9d
    movq %rdx, %r8
.l359_4:
    movl %r9d, %ecx
    negb %cl
    movq %r8, %r10
    shrq %cl, %r10
    movl %r9d, %ecx
    testq %r10, %r10
    je .l359_5
    xorl %ecx, %ecx
.l359_5:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l359_4
    xorl %ecx, %ecx
    testq %r8, %r8
    sete %cl
    addl %ecx, %eax
    jne .l359_6
    xorl %eax, %eax
    jmp .l359_7
.l359_2:
    xorl %eax, %eax
    retq
.l359_3:
    movl $32, %r8d
    movq %rdi, %r9
.l359_8:
    movl %r8d, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %r8d, %ecx
    testq %r10, %r10
    je .l359_9
    xorl %ecx, %ecx
.l359_9:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r8d, %ecx
    shrl %ecx
    cmpl $1, %r8d
    movl %ecx, %r8d
    ja .l359_8
    cmpq $1, %r9
    adcl $64, %eax
.l359_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l359_10
    shlq %cl, %rdi
    movq %rdi, %rdx
    jmp .l359_7
.l359_10:
    shldq %cl, %rdi, %rdx
.l359_7:
    movl $16, %r8d
    subl %eax, %r8d
.l359_1:
    xorl %eax, %eax
    testq %rsi, %rsi
    js .l359_11
    cmpl $16383, %r8d
    jl .l359_11
    leal -16383(%r8), %ecx
    movl $-1, %eax
    cmpl $31, %ecx
    ja .l359_11
    movb $62, %cl
    subb %r8b, %cl
    shrq %cl, %rdx
    movl %edx, %eax
.l359_11:
    retq

__fixunstfdi:
    movaps %xmm0, -24(%rsp)
    movq -24(%rsp), %rdi
    movq -16(%rsp), %rsi
    movq %rsi, %r8
    shrq $48, %r8
    andl $32767, %r8d
    je .l360_0
    shrdq $49, %rsi, %rdi
    btsq $63, %rdi
    movq %rdi, %rdx
    jmp .l360_1
.l360_0:
    movabsq $281474976710655, %rdx
    andq %rsi, %rdx
    movq %rdx, %rax
    orq %rdi, %rax
    je .l360_2
    xorl %eax, %eax
    testq %rdx, %rdx
    je .l360_3
    movl $32, %r9d
    movq %rdx, %r8
.l360_4:
    movl %r9d, %ecx
    negb %cl
    movq %r8, %r10
    shrq %cl, %r10
    movl %r9d, %ecx
    testq %r10, %r10
    je .l360_5
    xorl %ecx, %ecx
.l360_5:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l360_4
    xorl %ecx, %ecx
    testq %r8, %r8
    sete %cl
    addl %ecx, %eax
    jne .l360_6
    xorl %eax, %eax
    jmp .l360_7
.l360_2:
    xorl %eax, %eax
    retq
.l360_3:
    movl $32, %r8d
    movq %rdi, %r9
.l360_8:
    movl %r8d, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %r8d, %ecx
    testq %r10, %r10
    je .l360_9
    xorl %ecx, %ecx
.l360_9:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r8d, %ecx
    shrl %ecx
    cmpl $1, %r8d
    movl %ecx, %r8d
    ja .l360_8
    cmpq $1, %r9
    adcl $64, %eax
.l360_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l360_10
    shlq %cl, %rdi
    movq %rdi, %rdx
    jmp .l360_7
.l360_10:
    shldq %cl, %rdi, %rdx
.l360_7:
    movl $16, %r8d
    subl %eax, %r8d
.l360_1:
    xorl %eax, %eax
    testq %rsi, %rsi
    js .l360_11
    cmpl $16383, %r8d
    jl .l360_11
    leal -16383(%r8), %ecx
    movq $-1, %rax
    cmpl $63, %ecx
    ja .l360_11
    movb $62, %cl
    subb %r8b, %cl
    shrq %cl, %rdx
    movq %rdx, %rax
.l360_11:
    retq

__floatuntitf:
    movq %rsi, %rcx
    orq %rdi, %rcx
    je .l361_0
    movq %rsi, %rdx
    movq %rdi, %rax
    xorl %edi, %edi
    testq %rsi, %rsi
    je .l361_1
    movl $32, %r8d
    movq %rdx, %rsi
.l361_2:
    movl %r8d, %ecx
    negb %cl
    movq %rsi, %r9
    shrq %cl, %r9
    movl %r8d, %ecx
    testq %r9, %r9
    je .l361_3
    xorl %ecx, %ecx
.l361_3:
    shlq %cl, %rsi
    addl %ecx, %edi
    movl %r8d, %ecx
    shrl %ecx
    cmpl $2, %r8d
    movl %ecx, %r8d
    jae .l361_2
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %edi
    jne .l361_4
    movl $16510, %esi
    jmp .l361_5
.l361_0:
    xorps %xmm0, %xmm0
    retq
.l361_1:
    movl $32, %esi
    movq %rax, %r8
.l361_6:
    movl %esi, %ecx
    negb %cl
    movq %r8, %r9
    shrq %cl, %r9
    movl %esi, %ecx
    testq %r9, %r9
    je .l361_7
    xorl %ecx, %ecx
.l361_7:
    shlq %cl, %r8
    addl %ecx, %edi
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l361_6
    cmpq $1, %r8
    adcl $64, %edi
.l361_4:
    movl $16510, %esi
    subl %edi, %esi
    cmpl $64, %edi
    jl .l361_8
    movl %edi, %ecx
    shlq %cl, %rax
    movq %rax, %rdx
    xorl %eax, %eax
    jmp .l361_5
.l361_8:
    movl %edi, %ecx
    shldq %cl, %rax, %rdx
    shlq %cl, %rax
.l361_5:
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
    je .l362_0
    xorl %r8d, %r8d
    testq %rdx, %rdx
    je .l362_1
    movl $32, %r9d
    movq %rdx, %rsi
.l362_2:
    movl %r9d, %ecx
    negb %cl
    movq %rsi, %r10
    shrq %cl, %r10
    movl %r9d, %ecx
    testq %r10, %r10
    je .l362_3
    xorl %ecx, %ecx
.l362_3:
    shlq %cl, %rsi
    addl %ecx, %r8d
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l362_2
    xorl %ecx, %ecx
    testq %rsi, %rsi
    sete %cl
    addl %ecx, %r8d
    jne .l362_4
    movl $16510, %esi
    jmp .l362_5
.l362_0:
    movq %rdi, -16(%rsp)
    movq $0, -24(%rsp)
    movaps -24(%rsp), %xmm0
    retq
.l362_1:
    movl $32, %esi
    movq %rax, %r9
.l362_6:
    movl %esi, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %esi, %ecx
    testq %r10, %r10
    je .l362_7
    xorl %ecx, %ecx
.l362_7:
    shlq %cl, %r9
    addl %ecx, %r8d
    movl %esi, %ecx
    shrl %ecx
    cmpl $1, %esi
    movl %ecx, %esi
    ja .l362_6
    cmpq $1, %r9
    adcl $64, %r8d
.l362_4:
    movl $16510, %esi
    subl %r8d, %esi
    cmpl $64, %r8d
    jl .l362_8
    movl %r8d, %ecx
    shlq %cl, %rax
    movq %rax, %rdx
    xorl %eax, %eax
    jmp .l362_5
.l362_8:
    movl %r8d, %ecx
    shldq %cl, %rax, %rdx
    shlq %cl, %rax
.l362_5:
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
    je .l363_0
    movq %rdi, %r9
    shldq $15, %r8, %r9
    orq %rsi, %r9
    shlq $15, %r8
    jmp .l363_1
.l363_0:
    movabsq $281474976710655, %r9
    andq %rdi, %r9
    movq %r9, %rax
    orq %r8, %rax
    je .l363_2
    xorl %eax, %eax
    testq %r9, %r9
    je .l363_3
    movl $32, %r10d
    movq %r9, %rdx
.l363_4:
    movl %r10d, %ecx
    negb %cl
    movq %rdx, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l363_5
    xorl %ecx, %ecx
.l363_5:
    shlq %cl, %rdx
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l363_4
    xorl %ecx, %ecx
    testq %rdx, %rdx
    sete %cl
    addl %ecx, %eax
    jne .l363_6
    xorl %eax, %eax
    jmp .l363_7
.l363_3:
    movl $32, %edx
    movq %r8, %r10
.l363_8:
    movl %edx, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %edx, %ecx
    testq %r11, %r11
    je .l363_9
    xorl %ecx, %ecx
.l363_9:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %edx, %ecx
    shrl %ecx
    cmpl $1, %edx
    movl %ecx, %edx
    ja .l363_8
    cmpq $1, %r10
    adcl $64, %eax
.l363_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l363_10
    shlq %cl, %r8
    movq %r8, %r9
    xorl %r8d, %r8d
    jmp .l363_7
.l363_10:
    shldq %cl, %r8, %r9
    shlq %cl, %r8
.l363_7:
    movl $16, %edx
    subl %eax, %edx
.l363_1:
    cmpl $16383, %edx
    jge .l363_11
.l363_2:
    xorl %eax, %eax
    xorl %edx, %edx
    retq
.l363_11:
    leal -16383(%rdx), %eax
    cmpl $127, %eax
    jae .l363_12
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
.l363_12:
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
    je .l364_0
    movq %rdx, %rdi
    shldq $15, %rsi, %rdi
    btsq $63, %rdi
    shlq $15, %rsi
    jmp .l364_1
.l364_0:
    movabsq $281474976710655, %rdi
    andq %rdx, %rdi
    movq %rdi, %rax
    orq %rsi, %rax
    je .l364_2
    xorl %eax, %eax
    testq %rdi, %rdi
    je .l364_3
    movl $32, %r9d
    movq %rdi, %r8
.l364_4:
    movl %r9d, %ecx
    negb %cl
    movq %r8, %r10
    shrq %cl, %r10
    movl %r9d, %ecx
    testq %r10, %r10
    je .l364_5
    xorl %ecx, %ecx
.l364_5:
    shlq %cl, %r8
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $2, %r9d
    movl %ecx, %r9d
    jae .l364_4
    xorl %ecx, %ecx
    testq %r8, %r8
    sete %cl
    addl %ecx, %eax
    jne .l364_6
    xorl %eax, %eax
    jmp .l364_7
.l364_2:
    xorl %eax, %eax
    jmp .l364_8
.l364_3:
    movl $32, %r8d
    movq %rsi, %r9
.l364_9:
    movl %r8d, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %r8d, %ecx
    testq %r10, %r10
    je .l364_10
    xorl %ecx, %ecx
.l364_10:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r8d, %ecx
    shrl %ecx
    cmpl $1, %r8d
    movl %ecx, %r8d
    ja .l364_9
    cmpq $1, %r9
    adcl $64, %eax
.l364_6:
    movl %eax, %ecx
    cmpl $64, %eax
    jl .l364_11
    shlq %cl, %rsi
    movq %rsi, %rdi
    xorl %esi, %esi
    jmp .l364_7
.l364_11:
    shldq %cl, %rsi, %rdi
    shlq %cl, %rsi
.l364_7:
    movl $16, %r8d
    subl %eax, %r8d
.l364_1:
    xorl %eax, %eax
    testq %rdx, %rdx
    js .l364_8
    movl $0, %edx
    cmpl $16383, %r8d
    jl .l364_12
    leal -16383(%r8), %ecx
    movq $-1, %rax
    movq $-1, %rdx
    cmpl $127, %ecx
    ja .l364_12
    movb $126, %cl
    subb %r8b, %cl
    shrdq %cl, %rdi, %rsi
    shrq %cl, %rdi
    xorl %edx, %edx
    testb $64, %cl
    cmovneq %rdi, %rsi
    cmoveq %rdi, %rdx
    movq %rsi, %rax
.l364_12:
    retq
.l364_8:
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
    jne .l365_0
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
.l365_0:
    cmpl $1, %esi
    adcl $0, %esi
    testq %rdx, %rdx
    je .l365_1
    xorl %eax, %eax
    movl $32, %r8d
    movq %rdx, %r9
.l365_2:
    movl %r8d, %ecx
    negb %cl
    movq %r9, %r10
    shrq %cl, %r10
    movl %r8d, %ecx
    testq %r10, %r10
    je .l365_3
    xorl %ecx, %ecx
.l365_3:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r8d, %ecx
    shrl %ecx
    cmpl $1, %r8d
    movl %ecx, %r8d
    ja .l365_2
    cmpq $1, %r9
    adcl $0, %eax
    subl %eax, %esi
    testl %eax, %eax
    je .l365_4
    cmpl $63, %eax
    jbe .l365_5
    xorl %edx, %edx
    jmp .l365_4
.l365_1:
    movq %rdi, -16(%rsp)
    movq $0, -24(%rsp)
    movaps -24(%rsp), %xmm0
    retq
.l365_5:
    movl %eax, %ecx
    shlq %cl, %rdx
.l365_4:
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
    jne .l366_0
    leaq -1(%rdx), %r10
    andq %rsi, %r10
    cmpq %rax, %r10
    sete %cl
    testq %r8, %r8
    setne %dil
    cmpq %rax, %r10
    ja .l366_1
    andb %cl, %dil
    je .l366_2
.l366_1:
    shldq $15, %r8, %rsi
    movabsq $-4611686018427387904, %rdx
    orq %rsi, %rdx
    jmp .l366_2
.l366_0:
    movl %r9d, %edi
    andl $32768, %edi
    andl $32767, %r9d
    je .l366_3
    shldq $15, %r8, %rsi
    orq %rdx, %rsi
    shlq $15, %r8
    jmp .l366_4
.l366_3:
    movabsq $281474976710655, %rax
    andq %rax, %rsi
    movq %rsi, %rax
    orq %r8, %rax
    je .l366_5
    xorl %eax, %eax
    testq %rsi, %rsi
    je .l366_6
    movl $32, %r10d
    movq %rsi, %r9
.l366_7:
    movl %r10d, %ecx
    negb %cl
    movq %r9, %r11
    shrq %cl, %r11
    movl %r10d, %ecx
    testq %r11, %r11
    je .l366_8
    xorl %ecx, %ecx
.l366_8:
    shlq %cl, %r9
    addl %ecx, %eax
    movl %r10d, %ecx
    shrl %ecx
    cmpl $2, %r10d
    movl %ecx, %r10d
    jae .l366_7
    xorl %ecx, %ecx
    testq %r9, %r9
    sete %cl
    addl %ecx, %eax
    jne .l366_9
    movl $16, %r9d
    jmp .l366_4
.l366_5:
    movl $1, %eax
.l366_10:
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
.l366_11:
    movq %rax, %r8
.l366_4:
    cmpq %rdx, %r8
    ja .l366_12
    jne .l366_13
    movl %esi, %eax
    andl $1, %eax
    je .l366_13
.l366_12:
    incq %rsi
    jne .l366_13
    incl %r9d
    movq %rdx, %rsi
    jmp .l366_14
.l366_13:
    testl %r9d, %r9d
    jne .l366_14
    movw $1, %ax
    testq %rsi, %rsi
    js .l366_15
    jmp .l366_14
.l366_6:
    movl $32, %r9d
    movq %r8, %r10
.l366_16:
    movl %r9d, %ecx
    negb %cl
    movq %r10, %r11
    shrq %cl, %r11
    movl %r9d, %ecx
    testq %r11, %r11
    je .l366_17
    xorl %ecx, %ecx
.l366_17:
    shlq %cl, %r10
    addl %ecx, %eax
    movl %r9d, %ecx
    shrl %ecx
    cmpl $1, %r9d
    movl %ecx, %r9d
    ja .l366_16
    cmpq $1, %r10
    adcl $64, %eax
.l366_9:
    cmpl $64, %eax
    jl .l366_18
    movq %r8, %rsi
    movl %eax, %ecx
    shlq %cl, %rsi
    movl $16, %r9d
    subl %eax, %r9d
    xorl %r8d, %r8d
    jmp .l366_19
.l366_18:
    movl %eax, %ecx
    shldq %cl, %r8, %rsi
    shlq %cl, %r8
    leal -16(%rax), %r9d
    negl %r9d
    cmpl $16, %eax
    jl .l366_4
.l366_19:
    movl $1, %eax
    subl %r9d, %eax
    movl $128, %ecx
    cmpl %ecx, %eax
    cmovgel %ecx, %eax
    cmpl $127, %eax
    jbe .l366_20
    xorl %esi, %esi
    xorl %r9d, %r9d
.l366_14:
    movl $32767, %eax
    cmpl %eax, %r9d
    cmovaeq %rdx, %rsi
    cmovael %eax, %r9d
    movl %r9d, %eax
.l366_15:
    orl %edi, %eax
    movzwl %ax, %r9d
    movq %rsi, %rdx
.l366_2:
    movq %rdx, -40(%rsp)
    movw %r9w, -32(%rsp)
    fldt -40(%rsp)
    retq
.l366_20:
    cmpl $-63, %r9d
    jg .l366_10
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
    jmp .l366_11

# exit: 0
# cvtsd2ss and cvtss2sd over rounding, overflow, subnormal and NaN inputs; exits with the wrong count.
.data
narrows:
    .quad 0x3FF0000000000000, 0x3F800000
    .quad 0xC004000000000000, 0xC0200000
    .quad 0x3FB999999999999A, 0x3DCCCCCD
    .quad 0x7E37E43C8800759C, 0x7F800000
    .quad 0xFE37E43C8800759C, 0xFF800000
    .quad 0x47EFFFFFF0000000, 0x7F800000
    .quad 0x37A16C262777579C, 0x000116C2
    .quad 0x358DEE7A4AD4B81F, 0x00000000
    .quad 0x7FF0000000000000, 0x7F800000
    .quad 0x8000000000000000, 0x80000000
    .quad 0x3FF0000010000000, 0x3F800000
    .quad 0x3FF0000030000000, 0x3F800002
    .quad 0x36A0000000000000, 0x00000001
    .quad 0x3690000000000000, 0x00000000
    .quad 0x3698000000000000, 0x00000001
    .quad 0x7FF0000000000001, 0x7FC00000
    .quad 0xFFF8DEADBEEF0000, 0xFFC6F56D
widens:
    .quad 0x3F800000, 0x3FF0000000000000
    .quad 0xC0200000, 0xC004000000000000
    .quad 0x3DCCCCCD, 0x3FB99999A0000000
    .quad 0x000116C2, 0x37A16C2000000000
    .quad 0x7F800000, 0x7FF0000000000000
    .quad 0x80000000, 0x8000000000000000
    .quad 0x7F7FFFFF, 0x47EFFFFFE0000000
    .quad 0x7F800001, 0x7FF8000020000000
    .quad 0xFFC12345, 0xFFF82468A0000000
    .quad 0x00000001, 0x36A0000000000000
end:

.text
main:
    xorl %ebx, %ebx
    leaq narrows(%rip), %rsi
1:
    movsd (%rsi), %xmm0
    cvtsd2ss %xmm0, %xmm1
    movd %xmm1, %eax
    cmpl 8(%rsi), %eax
    je 2f
    incl %ebx
2:
    addq $16, %rsi
    leaq widens(%rip), %rdi
    cmpq %rdi, %rsi
    jne 1b
3:
    movss (%rsi), %xmm0
    cvtss2sd %xmm0, %xmm1
    movq %xmm1, %rax
    cmpq 8(%rsi), %rax
    je 4f
    incl %ebx
4:
    addq $16, %rsi
    leaq end(%rip), %rdi
    cmpq %rdi, %rsi
    jne 3b
    movl %ebx, %eax
    ret

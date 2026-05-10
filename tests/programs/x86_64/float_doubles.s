# exit: 9
# Each check that passes adds one to ebx.
main:
    xorl %ebx, %ebx
    movsd nan_payload(%rip), %xmm0
    movsd one(%rip), %xmm1
    addsd %xmm1, %xmm0
    mulsd %xmm1, %xmm0
    movq %xmm0, %rax
    cmpq quiet_payload(%rip), %rax
    jne 1f
    incl %ebx
1:  movsd inf(%rip), %xmm2
    subsd %xmm2, %xmm2
    movq %xmm2, %rax
    cmpq default_nan(%rip), %rax
    jne 1f
    incl %ebx
1:  movsd minus_one(%rip), %xmm3
    sqrtsd %xmm3, %xmm3
    movq %xmm3, %rax
    cmpq default_nan(%rip), %rax
    jne 1f
    incl %ebx
1:  movsd minus_zero(%rip), %xmm4
    xorpd %xmm5, %xmm5
    mulsd %xmm1, %xmm4
    addsd %xmm4, %xmm4
    movq %xmm4, %rax
    cmpq minus_zero(%rip), %rax
    jne 1f
    incl %ebx
1:  movss third(%rip), %xmm6
    movss three(%rip), %xmm7
    mulss %xmm7, %xmm6
    movd %xmm6, %eax
    cmpl $0x3F800000, %eax
    jne 1f
    incl %ebx
1:  movl $-7, %eax
    cvtsi2sdl %eax, %xmm0
    divsd %xmm1, %xmm0
    movq %xmm0, %rax
    cmpq minus_seven(%rip), %rax
    jne 1f
    incl %ebx
1:  movsd tiny(%rip), %xmm0
    mulsd %xmm0, %xmm0
    movq %xmm0, %rax
    testq %rax, %rax
    jne 1f
    incl %ebx
1:  movsd big(%rip), %xmm0
    mulsd %xmm0, %xmm0
    movq %xmm0, %rax
    cmpq inf(%rip), %rax
    jne 1f
    incl %ebx
1:  movsd one(%rip), %xmm0
    movsd tenth(%rip), %xmm1
    addsd %xmm1, %xmm0
    addsd %xmm1, %xmm0
    movq %xmm0, %rax
    cmpq one_point_two(%rip), %rax
    jne 1f
    incl %ebx
1:  movl %ebx, %eax
    ret
.section .rodata
.align 8
nan_payload: .quad 0x7FF0000000001234
quiet_payload: .quad 0x7FF8000000001234
default_nan: .quad 0xFFF8000000000000
one: .quad 0x3FF0000000000000
inf: .quad 0x7FF0000000000000
minus_one: .quad 0xBFF0000000000000
minus_zero: .quad 0x8000000000000000
minus_seven: .quad 0xC01C000000000000
tiny: .quad 0x0000000000000001
big: .quad 0x7FE0000000000000
tenth: .quad 0x3FB999999999999A
one_point_two: .quad 0x3FF3333333333334
third: .long 0x3EAAAAAB
three: .long 0x40400000

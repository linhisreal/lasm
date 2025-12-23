# exit: 10
# Each truncation that matches hardware adds one to ebx.
main:
    xorl %ebx, %ebx
    cvttsd2si neg(%rip), %eax
    cmpl $-2, %eax
    jne 1f
    incl %ebx
1:
    cvttsd2si half(%rip), %eax
    cmpl $0, %eax
    jne 1f
    incl %ebx
1:
    cvttsd2si nan(%rip), %eax
    cmpl $0x80000000, %eax
    jne 1f
    incl %ebx
1:
    cvttsd2si big(%rip), %eax
    cmpl $0x80000000, %eax
    jne 1f
    incl %ebx
1:
    cvttsd2siq bigneg(%rip), %rax
    movabsq $-3000000000, %rcx
    cmpq %rcx, %rax
    jne 1f
    incl %ebx
1:
    cvttsd2siq huge(%rip), %rax
    movabsq $0x8000000000000000, %rcx
    cmpq %rcx, %rax
    jne 1f
    incl %ebx
1:
    cvttss2si single(%rip), %eax
    cmpl $2, %eax
    jne 1f
    incl %ebx
1:
    cvttsd2si top(%rip), %eax
    cmpl $2147483647, %eax
    jne 1f
    incl %ebx
1:
    cvttsd2si bottom(%rip), %eax
    cmpl $-2147483648, %eax
    jne 1f
    incl %ebx
1:
    movq $-1, %rax
    cvttsd2si one(%rip), %eax
    cmpq $1, %rax
    jne 1f
    incl %ebx
1:
    movl %ebx, %eax
    ret
    .section .rodata
neg: .double -2.7
half: .double -0.5
nan: .quad 0x7FF8000000000000
big: .double 3e9
bigneg: .double -3e9
huge: .double 1e19
top: .double 2147483647.9
bottom: .double -2147483648.9
one: .double 1
single: .float 2.99

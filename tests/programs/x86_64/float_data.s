# exit: 39
# (1.5 - 2.25 + 0.5 + 10) * 4, with every constant from .double and .float.
main:
    movsd x(%rip), %xmm0
    addsd x+8(%rip), %xmm0
    movss y(%rip), %xmm1
    addss y+4(%rip), %xmm1
    cvtss2sd %xmm1, %xmm1
    addsd %xmm1, %xmm0
    mulsd four(%rip), %xmm0
    cvttsd2si %xmm0, %eax
    ret
    .section .rodata
x:  .double 1.5, -2.25
y:  .float 0.5, 1e1
four: .double 4

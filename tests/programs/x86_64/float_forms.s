# exit: 6
.text
.globl main
main:
    movss half(%rip), %xmm0
    addss one(%rip), %xmm0
    addss one+4(%rip), %xmm0
    cvtss2sd %xmm0, %xmm0
    addsd big(%rip), %xmm0
    subsd big+8(%rip), %xmm0
    addsd big+16(%rip), %xmm0
    cvttsd2si %xmm0, %eax
    ret
.data
half: .float .5
one: .float 1.,-.5
.balign 8
big: .double 1.e2, +9.65e1, +1.5

# Divide by zero with ZE unmasked.
.data
mx: .long 0x1d80
one: .double 1.5
.text
main:
    ldmxcsr mx(%rip)
    movsd one(%rip), %xmm0
    xorpd %xmm1, %xmm1
    divsd %xmm1, %xmm0
    ret

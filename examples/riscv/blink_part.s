# Finds Workspace.LasmPart and toggles its Transparency every half second.
.data
path: .ascii "Workspace.LasmPart"
prop: .ascii "Transparency"
.align 3
solid: .word 0, 0
faded: .word 0, 0x3FE80000

.text
_start:
    la a0, path
    li a1, 18
    li a7, 0x1001
    ecall
    beqz a0, missing
    mv s0, a0
blink:
    la a3, faded
    call set_transparency
    la a3, solid
    call set_transparency
    j blink

set_transparency:
    mv a0, s0
    la a1, prop
    li a2, 12
    li a7, 0x1003
    ecall
    li a0, 500
    li a7, 0x1000
    ecall
    ret

missing:
    li a0, 1
    li a7, 93
    ecall

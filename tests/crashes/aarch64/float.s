main:
    fmov d0, #2.5
    fmov s1, #-0.75
    movi v2.4s, #3
    mov x3, #-1
    cmp x3, #0
    fmul d0, d0, d0
    ldr x0, [x3, #8]
    ret

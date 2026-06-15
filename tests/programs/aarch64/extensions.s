# exit: 0
    .arch armv8.5-a+crypto+sha3+sm4+fp16+dotprod+i8mm+rcpc
    .text
    .global main
main:
    stp x29, x30, [sp, #-32]!
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sdot v0.4s, v1.16b, v2.16b
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    udot v0.4s, v1.16b, v2.16b
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    usdot v0.4s, v1.16b, v2.16b
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sdot v0.4s, v1.16b, v2.4b[0]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sdot v0.4s, v1.16b, v2.4b[1]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sdot v0.4s, v1.16b, v2.4b[3]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    udot v0.4s, v1.16b, v2.4b[0]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    udot v0.4s, v1.16b, v2.4b[1]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    udot v0.4s, v1.16b, v2.4b[3]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    usdot v0.4s, v1.16b, v2.4b[0]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    usdot v0.4s, v1.16b, v2.4b[1]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    usdot v0.4s, v1.16b, v2.4b[3]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sudot v0.4s, v1.16b, v2.4b[0]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sudot v0.4s, v1.16b, v2.4b[1]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sudot v0.4s, v1.16b, v2.4b[3]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sdot v0.2s, v1.8b, v2.8b
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    udot v0.2s, v1.8b, v2.8b
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    usdot v0.2s, v1.8b, v2.8b
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sdot v0.2s, v1.8b, v2.4b[0]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sdot v0.2s, v1.8b, v2.4b[1]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sdot v0.2s, v1.8b, v2.4b[3]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    udot v0.2s, v1.8b, v2.4b[0]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    udot v0.2s, v1.8b, v2.4b[1]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    udot v0.2s, v1.8b, v2.4b[3]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    usdot v0.2s, v1.8b, v2.4b[0]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    usdot v0.2s, v1.8b, v2.4b[1]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    usdot v0.2s, v1.8b, v2.4b[3]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sudot v0.2s, v1.8b, v2.4b[0]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sudot v0.2s, v1.8b, v2.4b[1]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sudot v0.2s, v1.8b, v2.4b[3]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    smmla v0.4s, v1.16b, v2.16b
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    ummla v0.4s, v1.16b, v2.16b
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    usmmla v0.4s, v1.16b, v2.16b
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4s, v1.4s, v2.4s, #0
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4s, v1.4s, v2.s[0], #0
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4s, v1.4s, v2.s[1], #0
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4s, v1.4s, v2.4s, #90
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4s, v1.4s, v2.s[0], #90
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4s, v1.4s, v2.s[1], #90
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4s, v1.4s, v2.4s, #180
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4s, v1.4s, v2.s[0], #180
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4s, v1.4s, v2.s[1], #180
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4s, v1.4s, v2.4s, #270
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4s, v1.4s, v2.s[0], #270
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4s, v1.4s, v2.s[1], #270
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcadd v0.4s, v1.4s, v2.4s, #90
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcadd v0.4s, v1.4s, v2.4s, #270
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.2s, v1.2s, v2.2s, #0
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.2s, v1.2s, v2.2s, #90
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.2s, v1.2s, v2.2s, #180
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.2s, v1.2s, v2.2s, #270
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcadd v0.2s, v1.2s, v2.2s, #90
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcadd v0.2s, v1.2s, v2.2s, #270
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.2d, v1.2d, v2.2d, #0
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.2d, v1.2d, v2.2d, #90
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.2d, v1.2d, v2.2d, #180
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.2d, v1.2d, v2.2d, #270
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcadd v0.2d, v1.2d, v2.2d, #90
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcadd v0.2d, v1.2d, v2.2d, #270
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.8h, v1.8h, v2.8h, #0
    bl show
    b 2f
    .ltorg
2:
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.8h, v1.8h, v2.h[0], #0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.8h, v1.8h, v2.h[1], #0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.8h, v1.8h, v2.h[3], #0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.8h, v1.8h, v2.8h, #90
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.8h, v1.8h, v2.h[0], #90
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.8h, v1.8h, v2.h[1], #90
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.8h, v1.8h, v2.h[3], #90
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.8h, v1.8h, v2.8h, #180
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.8h, v1.8h, v2.h[0], #180
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.8h, v1.8h, v2.h[1], #180
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.8h, v1.8h, v2.h[3], #180
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.8h, v1.8h, v2.8h, #270
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.8h, v1.8h, v2.h[0], #270
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.8h, v1.8h, v2.h[1], #270
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.8h, v1.8h, v2.h[3], #270
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcadd v0.8h, v1.8h, v2.8h, #90
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcadd v0.8h, v1.8h, v2.8h, #270
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4h, v1.4h, v2.4h, #0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4h, v1.4h, v2.h[0], #0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4h, v1.4h, v2.h[1], #0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4h, v1.4h, v2.4h, #90
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4h, v1.4h, v2.h[0], #90
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4h, v1.4h, v2.h[1], #90
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4h, v1.4h, v2.4h, #180
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4h, v1.4h, v2.h[0], #180
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4h, v1.4h, v2.h[1], #180
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4h, v1.4h, v2.4h, #270
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4h, v1.4h, v2.h[0], #270
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcmla v0.4h, v1.4h, v2.h[1], #270
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcadd v0.4h, v1.4h, v2.4h, #90
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fcadd v0.4h, v1.4h, v2.4h, #270
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    aese v0.16b, v1.16b
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    aesd v0.16b, v1.16b
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    aesmc v0.16b, v1.16b
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    aesimc v0.16b, v1.16b
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sha1c q0, s1, v2.4s
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sha1p q0, s1, v2.4s
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sha1m q0, s1, v2.4s
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sha1h s0, s1
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sha1su0 v0.4s, v1.4s, v2.4s
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sha1su1 v0.4s, v1.4s
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sha256h q0, q1, v2.4s
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sha256h2 q0, q1, v2.4s
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sha256su0 v0.4s, v1.4s
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sha256su1 v0.4s, v1.4s, v2.4s
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sha512h q0, q1, v2.2d
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sha512h2 q0, q1, v2.2d
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sha512su0 v0.2d, v1.2d
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sha512su1 v0.2d, v1.2d, v2.2d
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    eor3 v0.16b, v1.16b, v2.16b, v3.16b
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    bcax v0.16b, v1.16b, v2.16b, v3.16b
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    rax1 v0.2d, v1.2d, v2.2d
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    xar v0.2d, v1.2d, v2.2d, #0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    xar v0.2d, v1.2d, v2.2d, #1
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    xar v0.2d, v1.2d, v2.2d, #31
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    xar v0.2d, v1.2d, v2.2d, #32
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    xar v0.2d, v1.2d, v2.2d, #45
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    xar v0.2d, v1.2d, v2.2d, #63
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sm3partw1 v0.4s, v1.4s, v2.4s
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sm3partw2 v0.4s, v1.4s, v2.4s
    bl show
    b 2f
    .ltorg
2:
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sm3ss1 v0.4s, v1.4s, v2.4s, v3.4s
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sm3tt1a v0.4s, v1.4s, v2.s[0]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sm3tt1a v0.4s, v1.4s, v2.s[3]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sm3tt1b v0.4s, v1.4s, v2.s[0]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sm3tt1b v0.4s, v1.4s, v2.s[3]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sm3tt2a v0.4s, v1.4s, v2.s[0]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sm3tt2a v0.4s, v1.4s, v2.s[3]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sm3tt2b v0.4s, v1.4s, v2.s[0]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sm3tt2b v0.4s, v1.4s, v2.s[3]
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sm4e v0.4s, v1.4s
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    sm4ekey v0.4s, v1.4s, v2.4s
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x0, d1
    fmov x1, d2
    crc32b w0, w0, w1
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x0, d1
    fmov x1, d2
    crc32h w0, w0, w1
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x0, d1
    fmov x1, d2
    crc32w w0, w0, w1
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x0, d1
    fmov x1, d2
    crc32cb w0, w0, w1
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x0, d1
    fmov x1, d2
    crc32ch w0, w0, w1
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x0, d1
    fmov x1, d2
    crc32cw w0, w0, w1
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x0, d1
    fmov x1, d2
    crc32x w0, w0, x1
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x0, d1
    fmov x1, d2
    crc32cx w0, w0, x1
    fmov d0, x0
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint32z v0.4s, v1.4s
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint32z v0.4s, v2.4s
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint32z v0.2s, v1.2s
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint32z v0.2s, v2.2s
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint32z v0.2d, v1.2d
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint32z v0.2d, v2.2d
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint32z s0, s1
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint32z d0, d2
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint32z d0, d1
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint32x v0.4s, v1.4s
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint32x v0.4s, v2.4s
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint32x v0.2s, v1.2s
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint32x v0.2s, v2.2s
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint32x v0.2d, v1.2d
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint32x v0.2d, v2.2d
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint32x s0, s1
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint32x d0, d2
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint32x d0, d1
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint64z v0.4s, v1.4s
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint64z v0.4s, v2.4s
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint64z v0.2s, v1.2s
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint64z v0.2s, v2.2s
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint64z v0.2d, v1.2d
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint64z v0.2d, v2.2d
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint64z s0, s1
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint64z d0, d2
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint64z d0, d1
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint64x v0.4s, v1.4s
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint64x v0.4s, v2.4s
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint64x v0.2s, v1.2s
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint64x v0.2s, v2.2s
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint64x v0.2d, v1.2d
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint64x v0.2d, v2.2d
    bl show
    ldr x9, =fset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint64x s0, s1
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint64x d0, d2
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    frint64x d0, d1
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fjcvtzs w0, d0
    mrs x1, nzcv
    fmov d0, x0
    mov v0.d[1], x1
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    mov v0.16b, v0.16b
    mov d0, v0.d[1]
    fjcvtzs w0, d0
    mrs x1, nzcv
    fmov d0, x0
    mov v0.d[1], x1
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fjcvtzs w0, d1
    mrs x1, nzcv
    fmov d0, x0
    mov v0.d[1], x1
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    mov v0.16b, v1.16b
    mov d0, v0.d[1]
    fjcvtzs w0, d0
    mrs x1, nzcv
    fmov d0, x0
    mov v0.d[1], x1
    bl show
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fjcvtzs w0, d2
    mrs x1, nzcv
    fmov d0, x0
    mov v0.d[1], x1
    bl show
    b 2f
    .ltorg
2:
    ldr x9, =dset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    mov v0.16b, v2.16b
    mov d0, v0.d[1]
    fjcvtzs w0, d0
    mrs x1, nzcv
    fmov d0, x0
    mov v0.d[1], x1
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #0
    msr nzcv, x0
    cfinv
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #0
    msr nzcv, x0
    axflag
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #0
    msr nzcv, x0
    xaflag
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #0
    msr nzcv, x0
    rmif x1, #5, #10
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #0
    msr nzcv, x0
    rmif x1, #60, #15
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #0
    msr nzcv, x0
    setf8 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #0
    msr nzcv, x0
    setf16 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #268435456
    msr nzcv, x0
    cfinv
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #268435456
    msr nzcv, x0
    axflag
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #268435456
    msr nzcv, x0
    xaflag
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #268435456
    msr nzcv, x0
    rmif x1, #5, #10
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #268435456
    msr nzcv, x0
    rmif x1, #60, #15
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #268435456
    msr nzcv, x0
    setf8 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #268435456
    msr nzcv, x0
    setf16 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #536870912
    msr nzcv, x0
    cfinv
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #536870912
    msr nzcv, x0
    axflag
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #536870912
    msr nzcv, x0
    xaflag
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #536870912
    msr nzcv, x0
    rmif x1, #5, #10
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #536870912
    msr nzcv, x0
    rmif x1, #60, #15
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #536870912
    msr nzcv, x0
    setf8 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #536870912
    msr nzcv, x0
    setf16 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #805306368
    msr nzcv, x0
    cfinv
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #805306368
    msr nzcv, x0
    axflag
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #805306368
    msr nzcv, x0
    xaflag
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #805306368
    msr nzcv, x0
    rmif x1, #5, #10
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #805306368
    msr nzcv, x0
    rmif x1, #60, #15
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #805306368
    msr nzcv, x0
    setf8 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #805306368
    msr nzcv, x0
    setf16 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1073741824
    msr nzcv, x0
    cfinv
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1073741824
    msr nzcv, x0
    axflag
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1073741824
    msr nzcv, x0
    xaflag
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1073741824
    msr nzcv, x0
    rmif x1, #5, #10
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1073741824
    msr nzcv, x0
    rmif x1, #60, #15
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1073741824
    msr nzcv, x0
    setf8 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1073741824
    msr nzcv, x0
    setf16 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1342177280
    msr nzcv, x0
    cfinv
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1342177280
    msr nzcv, x0
    axflag
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1342177280
    msr nzcv, x0
    xaflag
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1342177280
    msr nzcv, x0
    rmif x1, #5, #10
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1342177280
    msr nzcv, x0
    rmif x1, #60, #15
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1342177280
    msr nzcv, x0
    setf8 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1342177280
    msr nzcv, x0
    setf16 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #2147483648
    msr nzcv, x0
    cfinv
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #2147483648
    msr nzcv, x0
    axflag
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #2147483648
    msr nzcv, x0
    xaflag
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #2147483648
    msr nzcv, x0
    rmif x1, #5, #10
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #2147483648
    msr nzcv, x0
    rmif x1, #60, #15
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #2147483648
    msr nzcv, x0
    setf8 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #2147483648
    msr nzcv, x0
    setf16 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1610612736
    msr nzcv, x0
    cfinv
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1610612736
    msr nzcv, x0
    axflag
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1610612736
    msr nzcv, x0
    xaflag
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1610612736
    msr nzcv, x0
    rmif x1, #5, #10
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1610612736
    msr nzcv, x0
    rmif x1, #60, #15
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1610612736
    msr nzcv, x0
    setf8 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #1610612736
    msr nzcv, x0
    setf16 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #2415919104
    msr nzcv, x0
    cfinv
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #2415919104
    msr nzcv, x0
    axflag
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #2415919104
    msr nzcv, x0
    xaflag
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    b 2f
    .ltorg
2:
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #2415919104
    msr nzcv, x0
    rmif x1, #5, #10
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #2415919104
    msr nzcv, x0
    rmif x1, #60, #15
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #2415919104
    msr nzcv, x0
    setf8 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #2415919104
    msr nzcv, x0
    setf16 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #4026531840
    msr nzcv, x0
    cfinv
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #4026531840
    msr nzcv, x0
    axflag
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #4026531840
    msr nzcv, x0
    xaflag
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #4026531840
    msr nzcv, x0
    rmif x1, #5, #10
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #4026531840
    msr nzcv, x0
    rmif x1, #60, #15
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #4026531840
    msr nzcv, x0
    setf8 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    fmov x1, d0
    mov x0, #4026531840
    msr nzcv, x0
    setf16 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    mov w1, #0
    setf8 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    mov w1, #128
    setf8 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    mov w1, #256
    setf8 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    mov w1, #384
    setf8 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    mov w1, #32768
    setf8 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    mov w1, #65536
    setf8 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    mov w1, #98304
    setf8 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    mov w1, #32767
    setf8 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    mov w1, #0
    setf16 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    mov w1, #128
    setf16 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    mov w1, #256
    setf16 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    mov w1, #384
    setf16 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    mov w1, #32768
    setf16 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    mov w1, #65536
    setf16 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    mov w1, #98304
    setf16 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    ldr x9, =iset
    ldp q0, q1, [x9]
    ldr q2, [x9, #32]
    ext v3.16b, v1.16b, v2.16b, #5
    mov w1, #32767
    setf16 w1
    mrs x0, nzcv
    movi v0.2d, #0
    fmov d0, x0
    bl show
    mov w0, #0
    ldp x29, x30, [sp], #32
    ret
show:
    umov x0, v0.d[0]
    umov x1, v0.d[1]
    ldr x2, =hexbuf
    mov w3, #16
1:
    and w4, w0, #15
    and w5, w1, #15
    cmp w4, #10
    add w6, w4, #48
    add w7, w4, #87
    csel w4, w6, w7, lo
    cmp w5, #10
    add w6, w5, #48
    add w7, w5, #87
    csel w5, w6, w7, lo
    sub w3, w3, #1
    add x8, x2, #17
    strb w4, [x8, w3, uxtw]
    strb w5, [x2, w3, uxtw]
    lsr x0, x0, #4
    lsr x1, x1, #4
    cbnz w3, 1b
    mov x0, #1
    mov x1, x2
    mov x2, #34
    mov x8, #64
    svc #0
    ret
    .data
    .p2align 4
iset: .quad 0x80007fff01ff00fe, 0xffffffff00000000, 0x7fffffff80000000, 0x123456789abcdef0, 0x000102037f80ff01, 0x8000000080000000
sset: .quad 0x80007fff01ff00fe, 0x7fffffff80000000, 0x01ff0708f9f8f7ff, 0x0000001f00000020, 0x000fff10fff0ffef, 0xffffffffffffffbf
fset: .quad 0x000000013f7fffff, 0x807fffff7f800000, 0x3fc0000040200000, 0xc2f6000000000000, 0x7fc12345ffa00001, 0x7e80000000200000
gset: .quad 0x00000000c0400000, 0x7f7fffff40400000, 0xff80000080000000, 0x005000003eaaaaab, 0x7f00000000800000, 0x4b80000100000010
dset: .quad 0x3ff8000000000000, 0x4008000000000000, 0x0008000000000001, 0x7ff0000000000000, 0x7fe1234500000000, 0x0000000000000001
eset: .quad 0x7ff8000000012345, 0xc004000000000000, 0x0000000000000000, 0xfff0000000000000, 0x0003ffffffffffff, 0x7fefffffffffffff
nset: .quad 0x4f0000004effffff, 0xcf000000cf000001, 0x5f0000005effffff, 0xdf0000003f000000, 0xbfc00000bf000000, 0x40200000c0200000
mset: .quad 0x41dfffffffc00000, 0xc1e0000000200000, 0x43e0000000000000, 0xc3e0000000000001, 0x41f0000000100000, 0xc520000000080000
hexbuf: .ascii "0000000000000000 0000000000000000\n"

main:
    vmov.f64 d0, #2.5
    vmov.f32 s2, #-0.75
    vmov.i32 q1, #3
    mvn r3, #0
    cmp r3, #0
    vmul.f64 d0, d0, d0
    ldr r0, [r3, #8]
    bx lr

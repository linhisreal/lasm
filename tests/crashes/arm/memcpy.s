main:
    push {r11, lr}
    mov r0, #0x200000
    ldr r1, =src
    mov r2, #8
    bl memcpy
    mov r0, #0
    pop {r11, pc}
    .data
src: .word 1, 2

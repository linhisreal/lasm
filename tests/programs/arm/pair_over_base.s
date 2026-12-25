# exit: 16
.text
.globl main
main:
    push {r4, lr}
    ldr r0, =pair
    ldrexd r0, r1, [r0]
    ldr r2, =7
    cmp r0, r2
    bne wrong
    cmp r1, #9
    bne wrong
    ldr r3, =pair
    ldaexd r2, r3, [r3]
    cmp r2, #7
    bne wrong
    cmp r3, #9
    bne wrong
    ldr r0, =pair
    ldrd r0, r1, [r0]
    add r0, r0, r1
    pop {r4, pc}
wrong:
    mov r0, #1
    pop {r4, pc}
.data
.balign 8
pair:
    .word 7, 9

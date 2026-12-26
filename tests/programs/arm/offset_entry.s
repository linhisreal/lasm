# exit: 7
    .syntax unified
    .text
    .thumb
    .thumb_func
step:
    push {r4, lr}
    mov r4, r0
    ldr r1, [r4]
    cmp r1, #3
    bgt .Ldone
    adds r1, r1, #1
    str r1, [r4]
    beq .Lbad
    pop {r4, pc}
.Ldone:
    pop {r4, pc}
.Lbad:
    udf #255
    .thumb_func
finish:
    ldr r1, [r0]
    adds r1, r1, #4
    str r1, [r0]
    b step

    .global main
    .thumb_func
main:
    push {r3, lr}
    movs r0, #2
    str r0, [sp]
    ldr r3, .Lwhere
.Lhere:
    add r3, pc
    mov r0, sp
    blx r3
    ldr r0, [sp]
    adds r0, r0, #1
    pop {r3, pc}
    .align 2
.Lwhere:
    .word finish-(.Lhere+4)

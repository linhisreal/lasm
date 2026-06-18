# exit: 0
    .syntax unified
    .arch armv7-a
    .data
    .p2align 2
values:
    .word 0, 1, 0xffffffff, 0x80000000, 0x7fffffff, 0x80008000, 0x7fff8001, 0x80ff7f01, 0x12345678, 0xdeadbeef
line: .ascii "00000000\n"
    .text
    .arm
    .arm
a0:
    sadd16 r0, r1, r2
    bx lr
a1:
    sasx r0, r1, r2
    bx lr
a2:
    ssax r0, r1, r2
    bx lr
a3:
    ssub16 r0, r1, r2
    bx lr
a4:
    sadd8 r0, r1, r2
    bx lr
a5:
    ssub8 r0, r1, r2
    bx lr
a6:
    qadd16 r0, r1, r2
    bx lr
a7:
    qasx r0, r1, r2
    bx lr
a8:
    qsax r0, r1, r2
    bx lr
a9:
    qsub16 r0, r1, r2
    bx lr
a10:
    qadd8 r0, r1, r2
    bx lr
a11:
    qsub8 r0, r1, r2
    bx lr
a12:
    shadd16 r0, r1, r2
    bx lr
a13:
    shasx r0, r1, r2
    bx lr
a14:
    shsax r0, r1, r2
    bx lr
a15:
    shsub16 r0, r1, r2
    bx lr
a16:
    shadd8 r0, r1, r2
    bx lr
a17:
    shsub8 r0, r1, r2
    bx lr
a18:
    uadd16 r0, r1, r2
    bx lr
a19:
    uasx r0, r1, r2
    bx lr
a20:
    usax r0, r1, r2
    bx lr
a21:
    usub16 r0, r1, r2
    bx lr
a22:
    uadd8 r0, r1, r2
    bx lr
a23:
    usub8 r0, r1, r2
    bx lr
a24:
    uqadd16 r0, r1, r2
    bx lr
a25:
    uqasx r0, r1, r2
    bx lr
a26:
    uqsax r0, r1, r2
    bx lr
a27:
    uqsub16 r0, r1, r2
    bx lr
a28:
    uqadd8 r0, r1, r2
    bx lr
a29:
    uqsub8 r0, r1, r2
    bx lr
a30:
    uhadd16 r0, r1, r2
    bx lr
a31:
    uhasx r0, r1, r2
    bx lr
a32:
    uhsax r0, r1, r2
    bx lr
a33:
    uhsub16 r0, r1, r2
    bx lr
a34:
    uhadd8 r0, r1, r2
    bx lr
a35:
    uhsub8 r0, r1, r2
    bx lr
a36:
    qadd r0, r1, r2
    bx lr
a37:
    qsub r0, r1, r2
    bx lr
a38:
    qdadd r0, r1, r2
    bx lr
a39:
    qdsub r0, r1, r2
    bx lr
a40:
    sel r0, r1, r2
    bx lr
a41:
    usad8 r0, r1, r2
    bx lr
a42:
    smuad r0, r1, r2
    bx lr
a43:
    smuadx r0, r1, r2
    bx lr
a44:
    smusd r0, r1, r2
    bx lr
a45:
    smusdx r0, r1, r2
    bx lr
a46:
    pkhbt r0, r1, r2
    bx lr
a47:
    pkhtb r0, r1, r2
    bx lr
a48:
    usada8 r0, r1, r2, r3
    bx lr
a49:
    smlad r0, r1, r2, r3
    bx lr
a50:
    smladx r0, r1, r2, r3
    bx lr
a51:
    smlsd r0, r1, r2, r3
    bx lr
a52:
    smlsdx r0, r1, r2, r3
    bx lr
a53:
    smlabb r0, r1, r2, r3
    bx lr
a54:
    smlabt r0, r1, r2, r3
    bx lr
a55:
    smlatb r0, r1, r2, r3
    bx lr
a56:
    smlatt r0, r1, r2, r3
    bx lr
a57:
    smlawb r0, r1, r2, r3
    bx lr
a58:
    smlawt r0, r1, r2, r3
    bx lr
a59:
    smlald r0, r3, r1, r2
    bx lr
a60:
    smlaldx r0, r3, r1, r2
    bx lr
a61:
    smlsld r0, r3, r1, r2
    bx lr
a62:
    smlsldx r0, r3, r1, r2
    bx lr
a63:
    pkhbt r0, r1, r2, lsl #7
    bx lr
a64:
    pkhbt r0, r1, r2, lsl #31
    bx lr
a65:
    pkhtb r0, r1, r2, asr #9
    bx lr
a66:
    pkhtb r0, r1, r2, asr #32
    bx lr
a67:
    ssat16 r0, #1, r1
    bx lr
a68:
    ssat16 r0, #9, r1
    bx lr
a69:
    ssat16 r0, #16, r1
    bx lr
a70:
    usat16 r0, #0, r1
    bx lr
a71:
    usat16 r0, #7, r1
    bx lr
a72:
    usat16 r0, #15, r1
    bx lr
a73:
    ssat r0, #12, r1
    bx lr
a74:
    ssat r0, #32, r1
    bx lr
a75:
    ssat r0, #20, r1, lsl #3
    bx lr
a76:
    usat r0, #8, r1
    bx lr
a77:
    usat r0, #31, r1, asr #4
    bx lr
a78:
    sxtb16 r0, r1
    bx lr
a79:
    sxtb16 r0, r1, ror #8
    bx lr
a80:
    sxtb16 r0, r1, ror #16
    bx lr
a81:
    uxtb16 r0, r1
    bx lr
a82:
    uxtb16 r0, r1, ror #8
    bx lr
a83:
    uxtb16 r0, r1, ror #16
    bx lr
a84:
    sxtab16 r0, r1, r2
    bx lr
a85:
    sxtab16 r0, r1, r2, ror #24
    bx lr
a86:
    uxtab16 r0, r1, r2
    bx lr
a87:
    uxtab16 r0, r1, r2, ror #24
    bx lr
a88:
    uadd8 r1, r1, r1
    bx lr
a89:
    qsub16 r2, r1, r2
    bx lr
a90:
    qdsub r1, r1, r1
    bx lr
a91:
    smlald r1, r2, r1, r2
    bx lr
a92:
    pkhtb r2, r1, r2, asr #1
    bx lr
ac:
    cmp r1, r2
    uadd8lt r0, r1, r2
    qaddlt r3, r1, r2
    selge r0, r1, r2
    bx lr
    .thumb
    .thumb_func
t0:
    sadd16 r0, r1, r2
    bx lr
    .thumb_func
t1:
    sasx r0, r1, r2
    bx lr
    .thumb_func
t2:
    ssax r0, r1, r2
    bx lr
    .thumb_func
t3:
    ssub16 r0, r1, r2
    bx lr
    .thumb_func
t4:
    sadd8 r0, r1, r2
    bx lr
    .thumb_func
t5:
    ssub8 r0, r1, r2
    bx lr
    .thumb_func
t6:
    qadd16 r0, r1, r2
    bx lr
    .thumb_func
t7:
    qasx r0, r1, r2
    bx lr
    .thumb_func
t8:
    qsax r0, r1, r2
    bx lr
    .thumb_func
t9:
    qsub16 r0, r1, r2
    bx lr
    .thumb_func
t10:
    qadd8 r0, r1, r2
    bx lr
    .thumb_func
t11:
    qsub8 r0, r1, r2
    bx lr
    .thumb_func
t12:
    shadd16 r0, r1, r2
    bx lr
    .thumb_func
t13:
    shasx r0, r1, r2
    bx lr
    .thumb_func
t14:
    shsax r0, r1, r2
    bx lr
    .thumb_func
t15:
    shsub16 r0, r1, r2
    bx lr
    .thumb_func
t16:
    shadd8 r0, r1, r2
    bx lr
    .thumb_func
t17:
    shsub8 r0, r1, r2
    bx lr
    .thumb_func
t18:
    uadd16 r0, r1, r2
    bx lr
    .thumb_func
t19:
    uasx r0, r1, r2
    bx lr
    .thumb_func
t20:
    usax r0, r1, r2
    bx lr
    .thumb_func
t21:
    usub16 r0, r1, r2
    bx lr
    .thumb_func
t22:
    uadd8 r0, r1, r2
    bx lr
    .thumb_func
t23:
    usub8 r0, r1, r2
    bx lr
    .thumb_func
t24:
    uqadd16 r0, r1, r2
    bx lr
    .thumb_func
t25:
    uqasx r0, r1, r2
    bx lr
    .thumb_func
t26:
    uqsax r0, r1, r2
    bx lr
    .thumb_func
t27:
    uqsub16 r0, r1, r2
    bx lr
    .thumb_func
t28:
    uqadd8 r0, r1, r2
    bx lr
    .thumb_func
t29:
    uqsub8 r0, r1, r2
    bx lr
    .thumb_func
t30:
    uhadd16 r0, r1, r2
    bx lr
    .thumb_func
t31:
    uhasx r0, r1, r2
    bx lr
    .thumb_func
t32:
    uhsax r0, r1, r2
    bx lr
    .thumb_func
t33:
    uhsub16 r0, r1, r2
    bx lr
    .thumb_func
t34:
    uhadd8 r0, r1, r2
    bx lr
    .thumb_func
t35:
    uhsub8 r0, r1, r2
    bx lr
    .thumb_func
t36:
    qadd r0, r1, r2
    bx lr
    .thumb_func
t37:
    qsub r0, r1, r2
    bx lr
    .thumb_func
t38:
    qdadd r0, r1, r2
    bx lr
    .thumb_func
t39:
    qdsub r0, r1, r2
    bx lr
    .thumb_func
t40:
    sel r0, r1, r2
    bx lr
    .thumb_func
t41:
    usad8 r0, r1, r2
    bx lr
    .thumb_func
t42:
    smuad r0, r1, r2
    bx lr
    .thumb_func
t43:
    smuadx r0, r1, r2
    bx lr
    .thumb_func
t44:
    smusd r0, r1, r2
    bx lr
    .thumb_func
t45:
    smusdx r0, r1, r2
    bx lr
    .thumb_func
t46:
    pkhbt r0, r1, r2
    bx lr
    .thumb_func
t47:
    pkhtb r0, r1, r2
    bx lr
    .thumb_func
t48:
    usada8 r0, r1, r2, r3
    bx lr
    .thumb_func
t49:
    smlad r0, r1, r2, r3
    bx lr
    .thumb_func
t50:
    smladx r0, r1, r2, r3
    bx lr
    .thumb_func
t51:
    smlsd r0, r1, r2, r3
    bx lr
    .thumb_func
t52:
    smlsdx r0, r1, r2, r3
    bx lr
    .thumb_func
t53:
    smlabb r0, r1, r2, r3
    bx lr
    .thumb_func
t54:
    smlabt r0, r1, r2, r3
    bx lr
    .thumb_func
t55:
    smlatb r0, r1, r2, r3
    bx lr
    .thumb_func
t56:
    smlatt r0, r1, r2, r3
    bx lr
    .thumb_func
t57:
    smlawb r0, r1, r2, r3
    bx lr
    .thumb_func
t58:
    smlawt r0, r1, r2, r3
    bx lr
    .thumb_func
t59:
    smlald r0, r3, r1, r2
    bx lr
    .thumb_func
t60:
    smlaldx r0, r3, r1, r2
    bx lr
    .thumb_func
t61:
    smlsld r0, r3, r1, r2
    bx lr
    .thumb_func
t62:
    smlsldx r0, r3, r1, r2
    bx lr
    .thumb_func
t63:
    pkhbt r0, r1, r2, lsl #7
    bx lr
    .thumb_func
t64:
    pkhbt r0, r1, r2, lsl #31
    bx lr
    .thumb_func
t65:
    pkhtb r0, r1, r2, asr #9
    bx lr
    .thumb_func
t66:
    pkhtb r0, r1, r2, asr #32
    bx lr
    .thumb_func
t67:
    ssat16 r0, #1, r1
    bx lr
    .thumb_func
t68:
    ssat16 r0, #9, r1
    bx lr
    .thumb_func
t69:
    ssat16 r0, #16, r1
    bx lr
    .thumb_func
t70:
    usat16 r0, #0, r1
    bx lr
    .thumb_func
t71:
    usat16 r0, #7, r1
    bx lr
    .thumb_func
t72:
    usat16 r0, #15, r1
    bx lr
    .thumb_func
t73:
    ssat r0, #12, r1
    bx lr
    .thumb_func
t74:
    ssat r0, #32, r1
    bx lr
    .thumb_func
t75:
    ssat r0, #20, r1, lsl #3
    bx lr
    .thumb_func
t76:
    usat r0, #8, r1
    bx lr
    .thumb_func
t77:
    usat r0, #31, r1, asr #4
    bx lr
    .thumb_func
t78:
    sxtb16 r0, r1
    bx lr
    .thumb_func
t79:
    sxtb16 r0, r1, ror #8
    bx lr
    .thumb_func
t80:
    sxtb16 r0, r1, ror #16
    bx lr
    .thumb_func
t81:
    uxtb16 r0, r1
    bx lr
    .thumb_func
t82:
    uxtb16 r0, r1, ror #8
    bx lr
    .thumb_func
t83:
    uxtb16 r0, r1, ror #16
    bx lr
    .thumb_func
t84:
    sxtab16 r0, r1, r2
    bx lr
    .thumb_func
t85:
    sxtab16 r0, r1, r2, ror #24
    bx lr
    .thumb_func
t86:
    uxtab16 r0, r1, r2
    bx lr
    .thumb_func
t87:
    uxtab16 r0, r1, r2, ror #24
    bx lr
    .thumb_func
t88:
    uadd8 r1, r1, r1
    bx lr
    .thumb_func
t89:
    qsub16 r2, r1, r2
    bx lr
    .thumb_func
t90:
    qdsub r1, r1, r1
    bx lr
    .thumb_func
t91:
    smlald r1, r2, r1, r2
    bx lr
    .thumb_func
t92:
    pkhtb r2, r1, r2, asr #1
    bx lr
    .thumb_func
tc:
    cmp r1, r2
    itte lt
    uadd8lt r0, r1, r2
    qaddlt r3, r1, r2
    selge r0, r1, r2
    bx lr
    .arm
    .p2align 2
    .global _start
_start:
    mov r11, #0
    ldr r10, =a0
    bl sweep
    ldr r10, =a1
    bl sweep
    ldr r10, =a2
    bl sweep
    ldr r10, =a3
    bl sweep
    ldr r10, =a4
    bl sweep
    ldr r10, =a5
    bl sweep
    ldr r10, =a6
    bl sweep
    ldr r10, =a7
    bl sweep
    ldr r10, =a8
    bl sweep
    ldr r10, =a9
    bl sweep
    ldr r10, =a10
    bl sweep
    ldr r10, =a11
    bl sweep
    ldr r10, =a12
    bl sweep
    ldr r10, =a13
    bl sweep
    ldr r10, =a14
    bl sweep
    ldr r10, =a15
    bl sweep
    ldr r10, =a16
    bl sweep
    ldr r10, =a17
    bl sweep
    ldr r10, =a18
    bl sweep
    ldr r10, =a19
    bl sweep
    ldr r10, =a20
    bl sweep
    ldr r10, =a21
    bl sweep
    ldr r10, =a22
    bl sweep
    ldr r10, =a23
    bl sweep
    ldr r10, =a24
    bl sweep
    ldr r10, =a25
    bl sweep
    ldr r10, =a26
    bl sweep
    ldr r10, =a27
    bl sweep
    ldr r10, =a28
    bl sweep
    ldr r10, =a29
    bl sweep
    ldr r10, =a30
    bl sweep
    ldr r10, =a31
    bl sweep
    ldr r10, =a32
    bl sweep
    ldr r10, =a33
    bl sweep
    ldr r10, =a34
    bl sweep
    ldr r10, =a35
    bl sweep
    ldr r10, =a36
    bl sweep
    ldr r10, =a37
    bl sweep
    ldr r10, =a38
    bl sweep
    ldr r10, =a39
    bl sweep
    ldr r10, =a40
    bl sweep
    ldr r10, =a41
    bl sweep
    ldr r10, =a42
    bl sweep
    ldr r10, =a43
    bl sweep
    ldr r10, =a44
    bl sweep
    ldr r10, =a45
    bl sweep
    ldr r10, =a46
    bl sweep
    ldr r10, =a47
    bl sweep
    ldr r10, =a48
    bl sweep
    ldr r10, =a49
    bl sweep
    ldr r10, =a50
    bl sweep
    ldr r10, =a51
    bl sweep
    ldr r10, =a52
    bl sweep
    ldr r10, =a53
    bl sweep
    ldr r10, =a54
    bl sweep
    ldr r10, =a55
    bl sweep
    ldr r10, =a56
    bl sweep
    ldr r10, =a57
    bl sweep
    ldr r10, =a58
    bl sweep
    ldr r10, =a59
    bl sweep
    ldr r10, =a60
    bl sweep
    ldr r10, =a61
    bl sweep
    ldr r10, =a62
    bl sweep
    ldr r10, =a63
    bl sweep
    ldr r10, =a64
    bl sweep
    ldr r10, =a65
    bl sweep
    ldr r10, =a66
    bl sweep
    ldr r10, =a67
    bl sweep
    ldr r10, =a68
    bl sweep
    ldr r10, =a69
    bl sweep
    ldr r10, =a70
    bl sweep
    ldr r10, =a71
    bl sweep
    ldr r10, =a72
    bl sweep
    ldr r10, =a73
    bl sweep
    ldr r10, =a74
    bl sweep
    ldr r10, =a75
    bl sweep
    ldr r10, =a76
    bl sweep
    ldr r10, =a77
    bl sweep
    ldr r10, =a78
    bl sweep
    ldr r10, =a79
    bl sweep
    ldr r10, =a80
    bl sweep
    ldr r10, =a81
    bl sweep
    ldr r10, =a82
    bl sweep
    ldr r10, =a83
    bl sweep
    ldr r10, =a84
    bl sweep
    ldr r10, =a85
    bl sweep
    ldr r10, =a86
    bl sweep
    ldr r10, =a87
    bl sweep
    ldr r10, =a88
    bl sweep
    ldr r10, =a89
    bl sweep
    ldr r10, =a90
    bl sweep
    ldr r10, =a91
    bl sweep
    ldr r10, =a92
    bl sweep
    ldr r10, =ac
    bl sweep
    ldr r10, =t0
    bl sweep
    ldr r10, =t1
    bl sweep
    ldr r10, =t2
    bl sweep
    ldr r10, =t3
    bl sweep
    ldr r10, =t4
    bl sweep
    ldr r10, =t5
    bl sweep
    ldr r10, =t6
    bl sweep
    ldr r10, =t7
    bl sweep
    ldr r10, =t8
    bl sweep
    ldr r10, =t9
    bl sweep
    ldr r10, =t10
    bl sweep
    ldr r10, =t11
    bl sweep
    ldr r10, =t12
    bl sweep
    ldr r10, =t13
    bl sweep
    ldr r10, =t14
    bl sweep
    ldr r10, =t15
    bl sweep
    ldr r10, =t16
    bl sweep
    ldr r10, =t17
    bl sweep
    ldr r10, =t18
    bl sweep
    ldr r10, =t19
    bl sweep
    ldr r10, =t20
    bl sweep
    ldr r10, =t21
    bl sweep
    ldr r10, =t22
    bl sweep
    ldr r10, =t23
    bl sweep
    ldr r10, =t24
    bl sweep
    ldr r10, =t25
    bl sweep
    ldr r10, =t26
    bl sweep
    ldr r10, =t27
    bl sweep
    ldr r10, =t28
    bl sweep
    ldr r10, =t29
    bl sweep
    ldr r10, =t30
    bl sweep
    ldr r10, =t31
    bl sweep
    ldr r10, =t32
    bl sweep
    ldr r10, =t33
    bl sweep
    ldr r10, =t34
    bl sweep
    ldr r10, =t35
    bl sweep
    ldr r10, =t36
    bl sweep
    ldr r10, =t37
    bl sweep
    ldr r10, =t38
    bl sweep
    ldr r10, =t39
    bl sweep
    ldr r10, =t40
    bl sweep
    ldr r10, =t41
    bl sweep
    ldr r10, =t42
    bl sweep
    ldr r10, =t43
    bl sweep
    ldr r10, =t44
    bl sweep
    ldr r10, =t45
    bl sweep
    ldr r10, =t46
    bl sweep
    ldr r10, =t47
    bl sweep
    ldr r10, =t48
    bl sweep
    ldr r10, =t49
    bl sweep
    ldr r10, =t50
    bl sweep
    ldr r10, =t51
    bl sweep
    ldr r10, =t52
    bl sweep
    ldr r10, =t53
    bl sweep
    ldr r10, =t54
    bl sweep
    ldr r10, =t55
    bl sweep
    ldr r10, =t56
    bl sweep
    ldr r10, =t57
    bl sweep
    ldr r10, =t58
    bl sweep
    ldr r10, =t59
    bl sweep
    ldr r10, =t60
    bl sweep
    ldr r10, =t61
    bl sweep
    ldr r10, =t62
    bl sweep
    ldr r10, =t63
    bl sweep
    ldr r10, =t64
    bl sweep
    ldr r10, =t65
    bl sweep
    ldr r10, =t66
    bl sweep
    ldr r10, =t67
    bl sweep
    ldr r10, =t68
    bl sweep
    ldr r10, =t69
    bl sweep
    ldr r10, =t70
    bl sweep
    ldr r10, =t71
    bl sweep
    ldr r10, =t72
    bl sweep
    ldr r10, =t73
    bl sweep
    ldr r10, =t74
    bl sweep
    ldr r10, =t75
    bl sweep
    ldr r10, =t76
    bl sweep
    ldr r10, =t77
    bl sweep
    ldr r10, =t78
    bl sweep
    ldr r10, =t79
    bl sweep
    ldr r10, =t80
    bl sweep
    ldr r10, =t81
    bl sweep
    ldr r10, =t82
    bl sweep
    ldr r10, =t83
    bl sweep
    ldr r10, =t84
    bl sweep
    ldr r10, =t85
    bl sweep
    ldr r10, =t86
    bl sweep
    ldr r10, =t87
    bl sweep
    ldr r10, =t88
    bl sweep
    ldr r10, =t89
    bl sweep
    ldr r10, =t90
    bl sweep
    ldr r10, =t91
    bl sweep
    ldr r10, =t92
    bl sweep
    ldr r10, =tc
    bl sweep
    mov r0, #0
    mov r7, #1
    svc #0
    .ltorg
@ Runs the function at r10 on every pair of values and prints a checksum of what it leaves.
sweep:
    push {r4-r9, lr}
    mov r8, #0
    mov r5, #0
1:  mov r6, #0
2:  ldr r12, =values
    ldr r1, [r12, r5, lsl #2]
    ldr r2, [r12, r6, lsl #2]
    eor r0, r1, r2, ror #5
    add r3, r2, r1, lsl #1
    ldr r9, =0x0b0a1234
    mul r4, r9, r6
    bic r4, r4, #0x08000000
    msr apsr_nzcvqg, r4
    blx r10
    mrs r4, apsr
    ldr r9, =0xf80f0000
    and r4, r4, r9
    ldr r9, =0x01000193
    eor r8, r8, r0
    mul r8, r9, r8
    eor r8, r8, r1, ror #3
    mul r8, r9, r8
    eor r8, r8, r2, ror #7
    mul r8, r9, r8
    eor r8, r8, r3, ror #11
    mul r8, r9, r8
    eor r8, r8, r4, ror #13
    mul r8, r9, r8
    eor r8, r8, r8, lsr #15
    add r6, r6, #1
    cmp r6, #10
    blt 2b
    add r5, r5, #1
    cmp r5, #10
    blt 1b
    ldr r1, =line
    mov r2, #7
3:  and r3, r8, #15
    cmp r3, #10
    addlt r3, r3, #48
    addge r3, r3, #87
    strb r3, [r1, r2]
    lsr r8, r8, #4
    subs r2, r2, #1
    bpl 3b
    mov r0, #1
    mov r2, #9
    mov r7, #4
    svc #0
    pop {r4-r9, pc}
    .ltorg

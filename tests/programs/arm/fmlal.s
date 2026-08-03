# exit: 0
@ vfmal and vfmsl, and the helpers for the alternative half format.
.syntax unified
.arch armv8.2-a
.fpu crypto-neon-fp-armv8
.arch_extension fp16fml
.text
.global _start
_start:
    ldr r8, =rows
1:  vld1.16 {q1, q2}, [r8]!
    vld1.32 {q3}, [r8]!
    vmov q0, q3
    vfmal.f16 q0, d2, d4
    vmov r0, s3
    bl show
    vmov r0, s2
    bl show
    vmov r0, s1
    bl show
    vmov r0, s0
    bl show
    vmov q0, q3
    vfmal.f16 q0, d3, d5
    vmov r0, s3
    bl show
    vmov r0, s2
    bl show
    vmov r0, s1
    bl show
    vmov r0, s0
    bl show
    vmov q0, q3
    vfmsl.f16 q0, d2, d4
    vmov r0, s3
    bl show
    vmov r0, s2
    bl show
    vmov r0, s1
    bl show
    vmov r0, s0
    bl show
    vmov q0, q3
    vfmsl.f16 q0, d3, d5[3]
    vmov r0, s3
    bl show
    vmov r0, s2
    bl show
    vmov r0, s1
    bl show
    vmov r0, s0
    bl show
    vmov q0, q3
    vfmal.f16 d0, s5, s9
    vmov r0, s3
    bl show
    vmov r0, s2
    bl show
    vmov r0, s1
    bl show
    vmov r0, s0
    bl show
    vmov q0, q3
    vfmsl.f16 d1, s4, s10[1]
    vmov r0, s3
    bl show
    vmov r0, s2
    bl show
    vmov r0, s1
    bl show
    vmov r0, s0
    bl show
    ldr r0, =end
    cmp r8, r0
    bne 1b
    ldr r8, =halves
3:  ldrh r0, [r8], #2
    bl __gnu_h2f_alternative
    bl show
    ldr r0, =singles
    cmp r8, r0
    bne 3b
4:  ldr r0, [r8], #4
    bl __gnu_f2h_alternative
    bl show
    ldr r0, =doubles
    cmp r8, r0
    bne 4b
5:  ldrd r0, r1, [r8], #8
    bl __gnu_d2h_alternative
    bl show
    ldr r0, =done
    cmp r8, r0
    bne 5b
    mov r0, #0
    mov r7, #1
    svc #0

@ Writes r0 as hex.
show:
    ldr r1, =text
    mov r2, #8
2:  lsr r3, r0, #28
    lsl r0, r0, #4
    cmp r3, #10
    addlo r3, r3, #48
    addhs r3, r3, #87
    strb r3, [r1], #1
    subs r2, r2, #1
    bne 2b
    mov r3, #10
    strb r3, [r1]
    mov r0, #1
    ldr r1, =text
    mov r2, #9
    mov r7, #4
    svc #0
    bx lr

.data
.p2align 4
rows:
    .hword 0x73CF, 0xDB5B, 0x73AB, 0xDAE4, 0x7C00, 0xCDCC, 0x79CB, 0x7C00
    .hword 0x8000, 0x986E, 0xF6FA, 0xA767, 0x7C00, 0x0000, 0xD4EA, 0x8000
    .word 0x00000001, 0x7FC00001, 0x00800000, 0xCF44DD3F
    .hword 0xFC00, 0x7C01, 0x0000, 0xC732, 0x5387, 0xFC00, 0x7C01, 0xFD23
    .hword 0xFF66, 0x0001, 0x7E05, 0x7C01, 0xFD23, 0x0001, 0x3C00, 0x3C00
    .word 0x00000000, 0x80000000, 0x75139237, 0x4B7FFFFF
    .hword 0xFD23, 0x0001, 0x0000, 0x0000, 0xFC00, 0x8000, 0x7851, 0xFAF8
    .hword 0x0001, 0x3555, 0x03E0, 0x3C00, 0x7C01, 0x3C00, 0x8000, 0x7706
    .word 0x80000000, 0x90F5380E, 0x32D03FDD, 0xFF800000
    .hword 0x2D7C, 0x303A, 0xFC00, 0x7BFF, 0x6B52, 0x1DD3, 0xFC00, 0x7E05
    .hword 0x64EF, 0xA44F, 0x8000, 0x7BFF, 0x3697, 0x0000, 0xC5CE, 0xFD23
    .word 0xDD44FD36, 0xFF800000, 0x00000000, 0x7FC00001
    .hword 0x0001, 0x0001, 0x356F, 0x7C01, 0x03F8, 0x4900, 0x9F45, 0x2091
    .hword 0x7C01, 0xD15B, 0xFC00, 0x2891, 0x3253, 0xE1D7, 0x0001, 0x8000
    .word 0x7BD55EE6, 0x4B7FFFFF, 0x2ECDCC0A, 0xFF800000
    .hword 0x3C00, 0x09E8, 0x7E05, 0x3D08, 0x41C9, 0xD2DF, 0xFD23, 0x7C00
    .hword 0xA74C, 0x0001, 0xFC00, 0xFC00, 0x0000, 0x7E05, 0x6953, 0x8000
    .word 0xEDE26C2E, 0x80000000, 0x7F800001, 0x00800000
end:
halves: .hword 0, 1, 0x3C00, 0x7BFF, 0x7C00, 0x7E00, 0x7FFF, 0xFC00, 0xFFFF, 0x8001
singles:
    .word 0, 0x477FEFFF, 0x477FF000, 0x47800000, 0x47801000, 0x47803000, 0x47FFEFFF
    .word 0xC7FFF000, 0x7F800000, 0xFFC00000, 0x33000001, 0xB8800000
.p2align 3
doubles:
    .quad 0, 0x40EFFDFFFFFFFFFF, 0x40EFFE0000000000, 0x40F0020000000000, 0x40F0020000000001
    .quad 0x40F0060000000000, 0x40FFFDFFFFFFFFFF, 0xC0FFFE0000000000, 0x7FF0000000000000, 0xFFF8000000000001
done:
text: .skip 9

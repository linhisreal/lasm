# exit: 0
@ VFP, NEON and `it` blocks given as numbers, from C clang compiled for A32 and Thumb.
.syntax unified
.arch armv7ve
.fpu neon-vfpv4
.text
.global _start
_start:
    ldr r0, =floats
    ldr r1, =bytes
    ldr r2, =out
    bl f
    bl show
    ldr r0, =floats
    ldr r1, =bytes
    ldr r2, =out
    bl g
    bl show
    mov r0, #0
    mov r7, #1
    svc #0

f:
    .inst 0xe92d4800  @ push {r11, lr}
    .inst 0xe1a03000  @ mov r3, r0
    .inst 0xf461640f  @ vld3.8 {d22, d23, d24}, [r1]
    .inst 0xf2c04f54  @ vmov.f32 q10, #2.500000e+00
    .inst 0xf4230a8d  @ vld1.32 {d0, d1}, [r3]!
    .inst 0xf2602150  @ vorr q9, q0, q0
    .inst 0xf4630a8f  @ vld1.32 {d16, d17}, [r3]
    .inst 0xe1a03002  @ mov r3, r2
    .inst 0xf3e021e0  @ vmla.f32 q9, q8, d0[1]
    .inst 0xf4432a8d  @ vst1.32 {d18, d19}, [r3]!
    .inst 0xf3422df4  @ vmul.f32 q9, q9, q10
    .inst 0xf3c94a38  @ vshll.u8 q10, d24, #0x1
    .inst 0xf3c648a7  @ vmlal.u8 q10, d22, d23
    .inst 0xf3606e60  @ vcgt.f32 q11, q0, q8
    .inst 0xf3fb2762  @ vcvt.s32.f32 q9, q9
    .inst 0xeeb70a00  @ vmov.f32 s0, #1.000000e+00
    .inst 0xeebe1a00  @ vmov.f32 s2, #-5.000000e-01
    .inst 0xf4434a8d  @ vst1.32 {d20, d21}, [r3]!
    .inst 0xf3cc1974  @ vqrshrn.u16 d17, q10, #0x4
    .inst 0xf443170d  @ vst1.8 {d17}, [r3]!
    .inst 0xf2c00010  @ vmov.i32 d16, #0x0
    .inst 0xf4436a8d  @ vst1.32 {d22, d23}, [r3]!
    .inst 0xf4432a8f  @ vst1.32 {d18, d19}, [r3]
    .inst 0xe3a03001  @ mov r3, #1
    .inst 0xee023a10  @ vmov s4, r3
    .inst 0xecb03a01  @ vldmia r0!, {s6}
    .inst 0xe2833001  @ add r3, r3, #1
    .inst 0xeef81bc2  @ vcvt.f64.s32 d17, s4
    .inst 0xe3530009  @ cmp r3, #9
    .inst 0xeef72ac3  @ vcvt.f64.f32 d18, s6
    .inst 0xeec21ba1  @ vdiv.f64 d17, d18, d17
    .inst 0xeeb02a41  @ vmov.f32 s4, s2
    .inst 0xee700ba1  @ vadd.f64 d16, d16, d17
    .inst 0xeea02a03  @ vfma.f32 s4, s0, s6
    .inst 0xeeb00a42  @ vmov.f32 s0, s4
    .inst 0x1afffff3  @ bne
    .inst 0xeef71ac2  @ vcvt.f64.f32 d17, s4
    .inst 0xe5d1c000  @ ldrb r12, [r1]
    .inst 0xe5d1e001  @ ldrb lr, [r1, #0x1]
    .inst 0xee701ba1  @ vadd.f64 d17, d16, d17
    .inst 0xeebd0be1  @ vcvt.s32.f64 s0, d17
    .inst 0xeeb01a08  @ vmov.f32 s2, #3.000000e+00
    .inst 0xee100a10  @ vmov r0, s0
    .inst 0xeef32b00  @ vmov.f64 d18, #1.600000e+01
    .inst 0xee600ba2  @ vmul.f64 d16, d16, d18
    .inst 0xeeb42a41  @ vcmp.f32 s4, s2
    .inst 0xeef1fa10  @ vmrs APSR_nzcv, fpscr
    .inst 0xeebc4ac2  @ vcvt.u32.f32 s8, s4
    .inst 0xeebd3be0  @ vcvt.s32.f64 s6, d16
    .inst 0xee143a10  @ vmov r3, s8
    .inst 0xed823a12  @ vstr s6, [r2, #72]
    .inst 0xd1a03000  @ movle r3, r0
    .inst 0xe15c000e  @ cmp r12, lr
    .inst 0x95d10003  @ ldrbls r0, [r1, #0x3]
    .inst 0xe582304c  @ str r3, [r2, #0x4c]
    .inst 0x92400007  @ subls r0, r0, #7
    .inst 0x85d10002  @ ldrbhi r0, [r1, #0x2]
    .inst 0x80800080  @ addhi r0, r0, r0, lsl #1
    .inst 0xe5820050  @ str r0, [r2, #0x50]
    .inst 0xe8bd8800  @ pop {r11, pc}

@ Writes the 21 words at `out` as hex.
show:
    push {r4, r5, lr}
    ldr r4, =out
    mov r5, #21
1:  ldr r0, [r4], #4
    ldr r1, =text
    mov r2, #8
2:  lsr r3, r0, #28
    lsl r0, r0, #4
    cmp r3, #10
    ite lo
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
    subs r5, r5, #1
    bne 1b
    pop {r4, r5, pc}
    .ltorg

.thumb
.type g, %function
.thumb_func
g:
    .inst.n 0xb580  @ push {r7, lr}
    .inst.n 0x4603  @ mov r3, r0
    .inst.w 0xf961640f  @ vld3.8 {d22, d23, d24}, [r1]
    .inst.w 0xefc04f54  @ vmov.f32 q10, #2.500000e+00
    .inst.w 0xf9230a8d  @ vld1.32 {d0, d1}, [r3]!
    .inst.w 0xef602150  @ vorr q9, q0, q0
    .inst.w 0xf9630a8f  @ vld1.32 {d16, d17}, [r3]
    .inst.n 0x4613  @ mov r3, r2
    .inst.w 0xffe021e0  @ vmla.f32 q9, q8, d0[1]
    .inst.w 0xf9432a8d  @ vst1.32 {d18, d19}, [r3]!
    .inst.w 0xff422df4  @ vmul.f32 q9, q9, q10
    .inst.w 0xffc94a38  @ vshll.u8 q10, d24, #0x1
    .inst.w 0xffc648a7  @ vmlal.u8 q10, d22, d23
    .inst.w 0xff606e60  @ vcgt.f32 q11, q0, q8
    .inst.w 0xfffb2762  @ vcvt.s32.f32 q9, q9
    .inst.w 0xeeb70a00  @ vmov.f32 s0, #1.000000e+00
    .inst.w 0xeebe1a00  @ vmov.f32 s2, #-5.000000e-01
    .inst.w 0xf9434a8d  @ vst1.32 {d20, d21}, [r3]!
    .inst.w 0xffcc1974  @ vqrshrn.u16 d17, q10, #0x4
    .inst.w 0xf943170d  @ vst1.8 {d17}, [r3]!
    .inst.w 0xefc00010  @ vmov.i32 d16, #0x0
    .inst.w 0xf9436a8d  @ vst1.32 {d22, d23}, [r3]!
    .inst.w 0xf9432a8f  @ vst1.32 {d18, d19}, [r3]
    .inst.n 0x2301  @ movs r3, #0x1
    .inst.w 0xee023a10  @ vmov s4, r3
    .inst.w 0xecb03a01  @ vldmia r0!, {s6}
    .inst.n 0x3301  @ adds r3, #0x1
    .inst.w 0xeef81bc2  @ vcvt.f64.s32 d17, s4
    .inst.n 0x2b09  @ cmp r3, #0x9
    .inst.w 0xeef72ac3  @ vcvt.f64.f32 d18, s6
    .inst.w 0xeec21ba1  @ vdiv.f64 d17, d18, d17
    .inst.w 0xeeb02a41  @ vmov.f32 s4, s2
    .inst.w 0xee700ba1  @ vadd.f64 d16, d16, d17
    .inst.w 0xeea02a03  @ vfma.f32 s4, s0, s6
    .inst.w 0xeeb00a42  @ vmov.f32 s0, s4
    .inst.n 0xd1ea  @ bne
    .inst.w 0xeef71ac2  @ vcvt.f64.f32 d17, s4
    .inst.w 0xf891c000  @ ldrb.w r12, [r1]
    .inst.w 0xf891e001  @ ldrb.w lr, [r1, #0x1]
    .inst.w 0xeef32b00  @ vmov.f64 d18, #1.600000e+01
    .inst.w 0xee701ba1  @ vadd.f64 d17, d16, d17
    .inst.w 0xee600ba2  @ vmul.f64 d16, d16, d18
    .inst.w 0xeebd0be1  @ vcvt.s32.f64 s0, d17
    .inst.w 0xeeb01a08  @ vmov.f32 s2, #3.000000e+00
    .inst.w 0xeebc4ac2  @ vcvt.u32.f32 s8, s4
    .inst.w 0xeebd3be0  @ vcvt.s32.f64 s6, d16
    .inst.w 0xeeb42a41  @ vcmp.f32 s4, s2
    .inst.w 0xee143a10  @ vmov r3, s8
    .inst.w 0xeef1fa10  @ vmrs APSR_nzcv, fpscr
    .inst.w 0xee100a10  @ vmov r0, s0
    .inst.n 0xbfd8  @ it le
    .inst.n 0x4603  @ movle r3, r0
    .inst.n 0x64d3  @ str r3, [r2, #0x4c]
    .inst.n 0x45f4  @ cmp r12, lr
    .inst.w 0xed823a12  @ vstr s6, [r2, #72]
    .inst.n 0xbf99  @ ittee ls
    .inst.n 0x78c8  @ ldrbls r0, [r1, #0x3]
    .inst.n 0x3807  @ subls r0, #0x7
    .inst.n 0x7888  @ ldrbhi r0, [r1, #0x2]
    .inst.w 0xeb000040  @ addhi.w r0, r0, r0, lsl #1
    .inst.n 0x6510  @ str r0, [r2, #0x50]
    .inst.n 0xbd80  @ pop {r7, pc}

.data
.balign 16
floats: .float 1.5, -2.25, 3.75, 0.5, 4.0, 1.25, -6.5, 2.0
bytes: .byte 200, 3, 77, 9, 250, 16, 31, 8, 129, 5, 64, 99, 1, 2, 180, 7, 13, 241, 90, 33, 60, 71, 22, 255
.bss
.balign 16
out: .skip 84
text: .skip 9

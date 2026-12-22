    .syntax unified
    .arch armv8-a
    .fpu neon-fp-armv8
    .arm
    .data
    .p2align 3
ints:
    .word 0x80007fff, 0x1ff00fe, 0xffffffff, 0x0, 0x7fffffff, 0x80000000, 0x12345678, 0x9abcdef0
    .word 0x10203, 0x7f80ff01, 0x80000000, 0x80000000, 0x102fefd, 0x1, 0xdeadbeef, 0x7fff8000
    .word 0x5fb02fe, 0x11f0ff08, 0x3, 0xfffffffd, 0xfffffff0, 0x1f, 0x200021, 0xffdfffe0
    .word 0x80007fff, 0x1ff00fe, 0xffffffff, 0x0, 0x7fffffff, 0x80000000, 0x12345678, 0x9abcdef0
floats:
    .word 0x3fc00000, 0xc0200000, 0x7f800000, 0x80000000, 0x4f000000, 0xcf000001, 0x3f000000, 0x40490fdb
    .word 0x40200000, 0x3fc00000, 0xff800000, 0x0, 0x4b800001, 0x3dcccccd, 0xbf000000, 0x7fc00000
    .word 0xbfc00000, 0x40200000, 0x3f800000, 0xc2f60000, 0x5f000000, 0x4f800000, 0x7fc00000, 0x322bcc77
    .word 0x3fc00000, 0xc0200000, 0x7f800000, 0x80000000, 0x4f000000, 0xcf000001, 0x3f000000, 0x40490fdb
tiny:
    .word 0x1, 0x807fffff, 0x800000, 0x80800001, 0x7fc12345, 0xffa00001, 0x400000, 0x3f7fffff
    .word 0x80000001, 0x7fffff, 0x800001, 0x3f7fffff, 0x7e800000, 0x7f7fffff, 0x3f800000, 0x80800000
    .word 0x7f800000, 0x10, 0x3f000000, 0xffffff, 0x800000, 0xff800000, 0x807fffff, 0xd800000
    .word 0x1, 0x807fffff, 0x800000, 0x80800001, 0x7fc12345, 0xffa00001, 0x400000, 0x3f7fffff
shift:
    .word 0x80007fff, 0x1ff00fe, 0xffffffff, 0x0, 0x7fffffff, 0x80000000, 0x1, 0x0
    .word 0x1ff0708, 0xf9f8f7ff, 0x1f, 0x20, 0x40, 0x0, 0xffffffc0, 0xff
    .word 0xfff10, 0xfff0ffef, 0xffffffe0, 0xffffffdf, 0x3f, 0x7f, 0xffffffbf, 0x80
    .word 0x80007fff, 0x1ff00fe, 0xffffffff, 0x0, 0x7fffffff, 0x80000000, 0x1, 0x0
scratch: .space 96
hexbuf: .ascii "0000000000000000\n"
    .text
    .global main
main:
    push {r4-r11, lr}
    vpush {d8-d15}
    ldr r10, =ints
    ldr r11, =floats
    add r12, r10, #0
    bl load
    vadd.i8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vadd.i8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vadd.i8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vadd.i16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vadd.i16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vadd.i16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vadd.i32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vadd.i32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vadd.i32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vadd.i64 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vadd.i64 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vadd.i64 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vsub.i8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vsub.i8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vsub.i8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vsub.i16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vsub.i16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vsub.i16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vsub.i32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vsub.i32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vsub.i32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vsub.i64 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vsub.i64 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vsub.i64 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmul.i8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmul.i8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmul.i8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmul.i16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmul.i16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmul.i16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmul.i32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmul.i32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmul.i32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmla.i8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmla.i8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmla.i8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmla.i16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmla.i16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmla.i16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmla.i32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmla.i32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmla.i32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmls.i8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmls.i8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmls.i8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmls.i16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmls.i16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmls.i16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmls.i32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmls.i32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmls.i32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmax.s8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmax.s8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmax.s8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmax.s16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmax.s16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmax.s16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmax.s32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmax.s32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmax.s32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmax.u8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmax.u8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmax.u8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmax.u16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmax.u16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmax.u16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmax.u32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmax.u32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmax.u32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmin.s8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmin.s8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmin.s8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmin.s16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmin.s16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmin.s16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmin.s32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmin.s32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmin.s32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmin.u8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmin.u8 q0, q1, q2
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #64
    bl load
    vmin.u8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmin.u16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmin.u16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmin.u16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vmin.u32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmin.u32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmin.u32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vabd.s8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vabd.s8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vabd.s8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vabd.s16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vabd.s16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vabd.s16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vabd.s32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vabd.s32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vabd.s32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vabd.u8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vabd.u8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vabd.u8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vabd.u16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vabd.u16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vabd.u16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vabd.u32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vabd.u32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vabd.u32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vaba.s8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vaba.s8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vaba.s8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vaba.s16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vaba.s16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vaba.s16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vaba.s32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vaba.s32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vaba.s32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vaba.u8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vaba.u8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vaba.u8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vaba.u16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vaba.u16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vaba.u16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vaba.u32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vaba.u32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vaba.u32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vceq.i8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vceq.i8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vceq.i8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vceq.i16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vceq.i16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vceq.i16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vceq.i32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vceq.i32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vceq.i32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vcgt.s8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vcgt.s8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vcgt.s8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vcgt.s16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vcgt.s16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vcgt.s16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vcgt.s32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vcgt.s32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vcgt.s32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vcgt.u8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vcgt.u8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vcgt.u8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vcgt.u16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vcgt.u16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vcgt.u16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vcgt.u32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vcgt.u32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vcgt.u32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vcge.s8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vcge.s8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vcge.s8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vcge.s16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vcge.s16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vcge.s16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vcge.s32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vcge.s32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vcge.s32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vcge.u8 q0, q1, q2
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #32
    bl load
    vcge.u8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vcge.u8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vcge.u16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vcge.u16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vcge.u16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vcge.u32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vcge.u32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vcge.u32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vclt.s8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vclt.s8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vclt.s8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vclt.s16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vclt.s16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vclt.s16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vclt.s32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vclt.s32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vclt.s32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vclt.u8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vclt.u8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vclt.u8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vclt.u16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vclt.u16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vclt.u16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vclt.u32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vclt.u32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vclt.u32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vcle.s8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vcle.s8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vcle.s8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vcle.s16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vcle.s16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vcle.s16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vcle.s32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vcle.s32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vcle.s32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vcle.u8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vcle.u8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vcle.u8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vcle.u16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vcle.u16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vcle.u16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vcle.u32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vcle.u32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vcle.u32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vtst.8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vtst.8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vtst.8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vtst.16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vtst.16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vtst.16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vtst.32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vtst.32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vtst.32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vqadd.s8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vqadd.s8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vqadd.s8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vqadd.s16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vqadd.s16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vqadd.s16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vqadd.s32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vqadd.s32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vqadd.s32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vqadd.s64 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vqadd.s64 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vqadd.s64 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vqadd.u8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vqadd.u8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vqadd.u8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vqadd.u16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vqadd.u16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vqadd.u16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vqadd.u32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vqadd.u32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vqadd.u32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vqadd.u64 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vqadd.u64 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vqadd.u64 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vqsub.s8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vqsub.s8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vqsub.s8 q0, q1, q2
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #0
    bl load
    vqsub.s16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vqsub.s16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vqsub.s16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vqsub.s32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vqsub.s32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vqsub.s32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vqsub.s64 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vqsub.s64 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vqsub.s64 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vqsub.u8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vqsub.u8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vqsub.u8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vqsub.u16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vqsub.u16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vqsub.u16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vqsub.u32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vqsub.u32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vqsub.u32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vqsub.u64 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vqsub.u64 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vqsub.u64 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vhadd.s8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vhadd.s8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vhadd.s8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vhadd.s16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vhadd.s16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vhadd.s16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vhadd.s32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vhadd.s32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vhadd.s32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vhadd.u8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vhadd.u8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vhadd.u8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vhadd.u16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vhadd.u16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vhadd.u16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vhadd.u32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vhadd.u32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vhadd.u32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vrhadd.s8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vrhadd.s8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vrhadd.s8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vrhadd.s16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vrhadd.s16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vrhadd.s16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vrhadd.s32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vrhadd.s32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vrhadd.s32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vrhadd.u8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vrhadd.u8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vrhadd.u8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vrhadd.u16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vrhadd.u16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vrhadd.u16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vrhadd.u32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vrhadd.u32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vrhadd.u32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vhsub.s8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vhsub.s8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vhsub.s8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vhsub.s16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vhsub.s16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vhsub.s16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vhsub.s32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vhsub.s32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vhsub.s32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vhsub.u8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vhsub.u8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vhsub.u8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vhsub.u16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vhsub.u16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vhsub.u16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vhsub.u32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vhsub.u32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vhsub.u32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vshl.s8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vshl.s8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vshl.s8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vshl.s16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vshl.s16 q0, q1, q2
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #64
    bl load
    vshl.s16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vshl.s32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vshl.s32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vshl.s32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vshl.s64 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vshl.s64 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vshl.s64 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vshl.u8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vshl.u8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vshl.u8 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vshl.u16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vshl.u16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vshl.u16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vshl.u32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vshl.u32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vshl.u32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vshl.u64 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vshl.u64 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vshl.u64 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vand q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vand q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vand q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vorr q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vorr q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vorr q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    veor q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    veor q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    veor q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vbic q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vbic q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vbic q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vorn q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vorn q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vorn q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vbsl q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vbsl q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vbsl q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vbit q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vbit q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vbit q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vbif q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vbif q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vbif q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vadd.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vadd.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vadd.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vadd.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vadd.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vadd.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vsub.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vsub.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vsub.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vsub.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vsub.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vsub.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vmul.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vmul.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vmul.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vmul.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vmul.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vmul.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vmla.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vmla.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vmla.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vmla.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vmla.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vmla.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vmls.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vmls.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vmls.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vmls.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vmls.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vmls.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vfma.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vfma.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vfma.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vfma.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vfma.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vfma.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vfms.f32 q0, q1, q2
    bl show
    b 2f
    .ltorg
2:
    add r12, r11, #32
    bl load
    vfms.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vfms.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vfms.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vfms.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vfms.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vmax.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vmax.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vmax.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vmax.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vmax.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vmax.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vmin.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vmin.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vmin.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vmin.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vmin.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vmin.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vmaxnm.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vmaxnm.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vmaxnm.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vmaxnm.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vmaxnm.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vmaxnm.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vminnm.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vminnm.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vminnm.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vminnm.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vminnm.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vminnm.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vabd.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vabd.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vabd.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vabd.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vabd.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vabd.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vceq.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vceq.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vceq.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vceq.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vceq.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vceq.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vcgt.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vcgt.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vcgt.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vcgt.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vcgt.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vcgt.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vcge.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vcge.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vcge.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vcge.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vcge.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vcge.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vclt.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vclt.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vclt.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vclt.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vclt.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vclt.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vcle.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vcle.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vcle.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vcle.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vcle.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vcle.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vacge.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vacge.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vacge.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vacge.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vacge.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vacge.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vacgt.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vacgt.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vacgt.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vacgt.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vacgt.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vacgt.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vacle.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vacle.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vacle.f32 q0, q1, q2
    bl show
    b 2f
    .ltorg
2:
    add r12, r11, #128
    bl load
    vacle.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vacle.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vacle.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vaclt.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vaclt.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vaclt.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vaclt.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vaclt.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vaclt.f32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vext.8 q0, q1, q2, #1
    bl show
    add r12, r10, #32
    bl load
    vext.8 q0, q1, q2, #1
    bl show
    add r12, r10, #64
    bl load
    vext.8 q0, q1, q2, #1
    bl show
    add r12, r10, #0
    bl load
    vext.16 q0, q1, q2, #1
    bl show
    add r12, r10, #32
    bl load
    vext.16 q0, q1, q2, #1
    bl show
    add r12, r10, #64
    bl load
    vext.16 q0, q1, q2, #1
    bl show
    add r12, r10, #0
    bl load
    vext.32 q0, q1, q2, #1
    bl show
    add r12, r10, #32
    bl load
    vext.32 q0, q1, q2, #1
    bl show
    add r12, r10, #64
    bl load
    vext.32 q0, q1, q2, #1
    bl show
    add r12, r10, #0
    bl load
    vext.8 q0, q1, q2, #11
    bl show
    add r12, r10, #32
    bl load
    vext.8 q0, q1, q2, #11
    bl show
    add r12, r10, #64
    bl load
    vext.8 q0, q1, q2, #11
    bl show
    add r12, r10, #0
    bl load
    vext.64 q0, q1, q2, #1
    bl show
    add r12, r10, #32
    bl load
    vext.64 q0, q1, q2, #1
    bl show
    add r12, r10, #64
    bl load
    vext.64 q0, q1, q2, #1
    bl show
    add r12, r10, #0
    bl load
    vadd.i8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vadd.i8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vadd.i8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vadd.i16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vadd.i16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vadd.i16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vadd.i32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vadd.i32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vadd.i32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vadd.i64 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vadd.i64 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vadd.i64 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vsub.i8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vsub.i8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vsub.i8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vsub.i16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vsub.i16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vsub.i16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vsub.i32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vsub.i32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vsub.i32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vsub.i64 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vsub.i64 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vsub.i64 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmul.i8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmul.i8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmul.i8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmul.i16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmul.i16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmul.i16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmul.i32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmul.i32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmul.i32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmla.i8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmla.i8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmla.i8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmla.i16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmla.i16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmla.i16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmla.i32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmla.i32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmla.i32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmls.i8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmls.i8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmls.i8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmls.i16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmls.i16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmls.i16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmls.i32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmls.i32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmls.i32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmax.s8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmax.s8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmax.s8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmax.s16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmax.s16 d1, d3, d4
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #64
    bl load
    vmax.s16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmax.s32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmax.s32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmax.s32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmax.u8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmax.u8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmax.u8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmax.u16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmax.u16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmax.u16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmax.u32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmax.u32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmax.u32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmin.s8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmin.s8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmin.s8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmin.s16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmin.s16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmin.s16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmin.s32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmin.s32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmin.s32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmin.u8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmin.u8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmin.u8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmin.u16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmin.u16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmin.u16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmin.u32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmin.u32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmin.u32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vabd.s8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vabd.s8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vabd.s8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vabd.s16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vabd.s16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vabd.s16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vabd.s32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vabd.s32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vabd.s32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vabd.u8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vabd.u8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vabd.u8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vabd.u16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vabd.u16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vabd.u16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vabd.u32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vabd.u32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vabd.u32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vaba.s8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vaba.s8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vaba.s8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vaba.s16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vaba.s16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vaba.s16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vaba.s32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vaba.s32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vaba.s32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vaba.u8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vaba.u8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vaba.u8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vaba.u16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vaba.u16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vaba.u16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vaba.u32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vaba.u32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vaba.u32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vceq.i8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vceq.i8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vceq.i8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vceq.i16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vceq.i16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vceq.i16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vceq.i32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vceq.i32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vceq.i32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vcgt.s8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vcgt.s8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vcgt.s8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vcgt.s16 d1, d3, d4
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #32
    bl load
    vcgt.s16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vcgt.s16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vcgt.s32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vcgt.s32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vcgt.s32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vcgt.u8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vcgt.u8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vcgt.u8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vcgt.u16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vcgt.u16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vcgt.u16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vcgt.u32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vcgt.u32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vcgt.u32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vcge.s8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vcge.s8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vcge.s8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vcge.s16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vcge.s16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vcge.s16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vcge.s32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vcge.s32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vcge.s32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vcge.u8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vcge.u8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vcge.u8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vcge.u16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vcge.u16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vcge.u16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vcge.u32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vcge.u32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vcge.u32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vclt.s8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vclt.s8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vclt.s8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vclt.s16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vclt.s16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vclt.s16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vclt.s32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vclt.s32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vclt.s32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vclt.u8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vclt.u8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vclt.u8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vclt.u16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vclt.u16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vclt.u16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vclt.u32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vclt.u32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vclt.u32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vcle.s8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vcle.s8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vcle.s8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vcle.s16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vcle.s16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vcle.s16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vcle.s32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vcle.s32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vcle.s32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vcle.u8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vcle.u8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vcle.u8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vcle.u16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vcle.u16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vcle.u16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vcle.u32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vcle.u32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vcle.u32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vtst.8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vtst.8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vtst.8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vtst.16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vtst.16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vtst.16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vtst.32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vtst.32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vtst.32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqadd.s8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqadd.s8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqadd.s8 d1, d3, d4
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #0
    bl load
    vqadd.s16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqadd.s16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqadd.s16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqadd.s32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqadd.s32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqadd.s32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqadd.s64 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqadd.s64 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqadd.s64 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqadd.u8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqadd.u8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqadd.u8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqadd.u16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqadd.u16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqadd.u16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqadd.u32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqadd.u32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqadd.u32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqadd.u64 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqadd.u64 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqadd.u64 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqsub.s8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqsub.s8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqsub.s8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqsub.s16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqsub.s16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqsub.s16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqsub.s32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqsub.s32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqsub.s32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqsub.s64 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqsub.s64 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqsub.s64 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqsub.u8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqsub.u8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqsub.u8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqsub.u16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqsub.u16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqsub.u16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqsub.u32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqsub.u32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqsub.u32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqsub.u64 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqsub.u64 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqsub.u64 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vhadd.s8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vhadd.s8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vhadd.s8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vhadd.s16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vhadd.s16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vhadd.s16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vhadd.s32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vhadd.s32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vhadd.s32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vhadd.u8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vhadd.u8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vhadd.u8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vhadd.u16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vhadd.u16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vhadd.u16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vhadd.u32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vhadd.u32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vhadd.u32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vrhadd.s8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vrhadd.s8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vrhadd.s8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vrhadd.s16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vrhadd.s16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vrhadd.s16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vrhadd.s32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vrhadd.s32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vrhadd.s32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vrhadd.u8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vrhadd.u8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vrhadd.u8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vrhadd.u16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vrhadd.u16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vrhadd.u16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vrhadd.u32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vrhadd.u32 d1, d3, d4
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #64
    bl load
    vrhadd.u32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vhsub.s8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vhsub.s8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vhsub.s8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vhsub.s16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vhsub.s16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vhsub.s16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vhsub.s32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vhsub.s32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vhsub.s32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vhsub.u8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vhsub.u8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vhsub.u8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vhsub.u16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vhsub.u16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vhsub.u16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vhsub.u32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vhsub.u32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vhsub.u32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vshl.s8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vshl.s8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vshl.s8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vshl.s16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vshl.s16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vshl.s16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vshl.s32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vshl.s32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vshl.s32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vshl.s64 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vshl.s64 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vshl.s64 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vshl.u8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vshl.u8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vshl.u8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vshl.u16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vshl.u16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vshl.u16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vshl.u32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vshl.u32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vshl.u32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vshl.u64 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vshl.u64 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vshl.u64 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vand d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vand d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vand d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vorr d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vorr d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vorr d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    veor d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    veor d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    veor d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vbic d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vbic d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vbic d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vorn d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vorn d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vorn d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vbsl d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vbsl d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vbsl d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vbit d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vbit d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vbit d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vbif d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vbif d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vbif d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vadd.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vadd.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vadd.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vadd.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vadd.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vadd.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vsub.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vsub.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vsub.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vsub.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vsub.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vsub.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vmul.f32 d1, d3, d4
    bl show
    b 2f
    .ltorg
2:
    add r12, r11, #32
    bl load
    vmul.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vmul.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vmul.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vmul.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vmul.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vmla.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vmla.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vmla.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vmla.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vmla.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vmla.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vmls.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vmls.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vmls.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vmls.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vmls.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vmls.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vfma.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vfma.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vfma.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vfma.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vfma.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vfma.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vfms.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vfms.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vfms.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vfms.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vfms.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vfms.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vmax.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vmax.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vmax.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vmax.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vmax.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vmax.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vmin.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vmin.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vmin.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vmin.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vmin.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vmin.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vmaxnm.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vmaxnm.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vmaxnm.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vmaxnm.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vmaxnm.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vmaxnm.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vminnm.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vminnm.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vminnm.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vminnm.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vminnm.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vminnm.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vabd.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vabd.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vabd.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vabd.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vabd.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vabd.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vceq.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vceq.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vceq.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vceq.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vceq.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vceq.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vcgt.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vcgt.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vcgt.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vcgt.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vcgt.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vcgt.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vcge.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vcge.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vcge.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vcge.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vcge.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vcge.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vclt.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vclt.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vclt.f32 d1, d3, d4
    bl show
    b 2f
    .ltorg
2:
    add r12, r11, #128
    bl load
    vclt.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vclt.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vclt.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vcle.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vcle.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vcle.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vcle.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vcle.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vcle.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vacge.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vacge.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vacge.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vacge.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vacge.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vacge.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vacgt.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vacgt.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vacgt.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vacgt.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vacgt.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vacgt.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vacle.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vacle.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vacle.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vacle.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vacle.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vacle.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vaclt.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vaclt.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vaclt.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vaclt.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vaclt.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vaclt.f32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vpadd.i8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vpadd.i8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vpadd.i8 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vpadd.i16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vpadd.i16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vpadd.i16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vpadd.i32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vpadd.i32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vpadd.i32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vpmax.s8 d1, d3, d4
    vpmin.s8 d2, d4, d3
    bl show
    add r12, r10, #32
    bl load
    vpmax.s8 d1, d3, d4
    vpmin.s8 d2, d4, d3
    bl show
    add r12, r10, #64
    bl load
    vpmax.s8 d1, d3, d4
    vpmin.s8 d2, d4, d3
    bl show
    add r12, r10, #0
    bl load
    vpmax.s16 d1, d3, d4
    vpmin.s16 d2, d4, d3
    bl show
    add r12, r10, #32
    bl load
    vpmax.s16 d1, d3, d4
    vpmin.s16 d2, d4, d3
    bl show
    add r12, r10, #64
    bl load
    vpmax.s16 d1, d3, d4
    vpmin.s16 d2, d4, d3
    bl show
    add r12, r10, #0
    bl load
    vpmax.s32 d1, d3, d4
    vpmin.s32 d2, d4, d3
    bl show
    add r12, r10, #32
    bl load
    vpmax.s32 d1, d3, d4
    vpmin.s32 d2, d4, d3
    bl show
    add r12, r10, #64
    bl load
    vpmax.s32 d1, d3, d4
    vpmin.s32 d2, d4, d3
    bl show
    add r12, r10, #0
    bl load
    vpmax.u8 d1, d3, d4
    vpmin.u8 d2, d4, d3
    bl show
    add r12, r10, #32
    bl load
    vpmax.u8 d1, d3, d4
    vpmin.u8 d2, d4, d3
    bl show
    add r12, r10, #64
    bl load
    vpmax.u8 d1, d3, d4
    vpmin.u8 d2, d4, d3
    bl show
    add r12, r10, #0
    bl load
    vpmax.u16 d1, d3, d4
    vpmin.u16 d2, d4, d3
    bl show
    add r12, r10, #32
    bl load
    vpmax.u16 d1, d3, d4
    vpmin.u16 d2, d4, d3
    bl show
    add r12, r10, #64
    bl load
    vpmax.u16 d1, d3, d4
    vpmin.u16 d2, d4, d3
    bl show
    add r12, r10, #0
    bl load
    vpmax.u32 d1, d3, d4
    vpmin.u32 d2, d4, d3
    bl show
    add r12, r10, #32
    bl load
    vpmax.u32 d1, d3, d4
    vpmin.u32 d2, d4, d3
    bl show
    add r12, r10, #64
    bl load
    vpmax.u32 d1, d3, d4
    vpmin.u32 d2, d4, d3
    bl show
    add r12, r11, #0
    bl load
    vpadd.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vpadd.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vpadd.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vpadd.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vpadd.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vpadd.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vpmax.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vpmax.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vpmax.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vpmax.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vpmax.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vpmax.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vpmin.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vpmin.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vpmin.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vpmin.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vpmin.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vpmin.f32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vext.8 d1, d3, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vext.8 d1, d3, d4, #1
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #64
    bl load
    vext.8 d1, d3, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vext.16 d1, d3, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vext.16 d1, d3, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vext.16 d1, d3, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vext.32 d1, d3, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vext.32 d1, d3, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vext.32 d1, d3, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vext.8 d1, d3, d4, #6
    bl show
    add r12, r10, #32
    bl load
    vext.8 d1, d3, d4, #6
    bl show
    add r12, r10, #64
    bl load
    vext.8 d1, d3, d4, #6
    bl show
    add r12, r10, #0
    bl load
    vadd.i8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vadd.i8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vadd.i8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vadd.i16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vadd.i16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vadd.i16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vadd.i32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vadd.i32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vadd.i32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vadd.i64 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vadd.i64 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vadd.i64 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vsub.i8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vsub.i8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vsub.i8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vsub.i16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vsub.i16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vsub.i16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vsub.i32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vsub.i32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vsub.i32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vsub.i64 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vsub.i64 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vsub.i64 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmul.i8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vmul.i8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmul.i8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmul.i16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vmul.i16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmul.i16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmul.i32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vmul.i32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmul.i32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmla.i8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vmla.i8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmla.i8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmla.i16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vmla.i16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmla.i16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmla.i32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vmla.i32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmla.i32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmls.i8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vmls.i8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmls.i8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmls.i16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vmls.i16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmls.i16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmls.i32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vmls.i32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmls.i32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmax.s8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vmax.s8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmax.s8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmax.s16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vmax.s16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmax.s16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmax.s32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vmax.s32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmax.s32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmax.u8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vmax.u8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmax.u8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmax.u16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vmax.u16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmax.u16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmax.u32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vmax.u32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmax.u32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmin.s8 q1, q1, q0
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #32
    bl load
    vmin.s8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmin.s8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmin.s16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vmin.s16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmin.s16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmin.s32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vmin.s32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmin.s32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmin.u8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vmin.u8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmin.u8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmin.u16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vmin.u16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmin.u16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vmin.u32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vmin.u32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vmin.u32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vabd.s8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vabd.s8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vabd.s8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vabd.s16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vabd.s16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vabd.s16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vabd.s32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vabd.s32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vabd.s32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vabd.u8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vabd.u8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vabd.u8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vabd.u16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vabd.u16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vabd.u16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vabd.u32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vabd.u32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vabd.u32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vaba.s8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vaba.s8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vaba.s8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vaba.s16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vaba.s16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vaba.s16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vaba.s32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vaba.s32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vaba.s32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vaba.u8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vaba.u8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vaba.u8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vaba.u16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vaba.u16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vaba.u16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vaba.u32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vaba.u32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vaba.u32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vceq.i8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vceq.i8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vceq.i8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vceq.i16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vceq.i16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vceq.i16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vceq.i32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vceq.i32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vceq.i32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vcgt.s8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vcgt.s8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vcgt.s8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vcgt.s16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vcgt.s16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vcgt.s16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vcgt.s32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vcgt.s32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vcgt.s32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vcgt.u8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vcgt.u8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vcgt.u8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vcgt.u16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vcgt.u16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vcgt.u16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vcgt.u32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vcgt.u32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vcgt.u32 q1, q1, q0
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #0
    bl load
    vcge.s8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vcge.s8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vcge.s8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vcge.s16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vcge.s16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vcge.s16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vcge.s32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vcge.s32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vcge.s32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vcge.u8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vcge.u8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vcge.u8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vcge.u16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vcge.u16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vcge.u16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vcge.u32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vcge.u32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vcge.u32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vclt.s8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vclt.s8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vclt.s8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vclt.s16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vclt.s16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vclt.s16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vclt.s32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vclt.s32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vclt.s32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vclt.u8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vclt.u8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vclt.u8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vclt.u16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vclt.u16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vclt.u16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vclt.u32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vclt.u32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vclt.u32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vcle.s8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vcle.s8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vcle.s8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vcle.s16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vcle.s16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vcle.s16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vcle.s32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vcle.s32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vcle.s32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vcle.u8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vcle.u8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vcle.u8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vcle.u16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vcle.u16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vcle.u16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vcle.u32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vcle.u32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vcle.u32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vtst.8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vtst.8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vtst.8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vtst.16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vtst.16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vtst.16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vtst.32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vtst.32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vtst.32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vqadd.s8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vqadd.s8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vqadd.s8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vqadd.s16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vqadd.s16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vqadd.s16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vqadd.s32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vqadd.s32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vqadd.s32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vqadd.s64 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vqadd.s64 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vqadd.s64 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vqadd.u8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vqadd.u8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vqadd.u8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vqadd.u16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vqadd.u16 q1, q1, q0
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #64
    bl load
    vqadd.u16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vqadd.u32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vqadd.u32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vqadd.u32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vqadd.u64 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vqadd.u64 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vqadd.u64 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vqsub.s8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vqsub.s8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vqsub.s8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vqsub.s16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vqsub.s16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vqsub.s16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vqsub.s32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vqsub.s32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vqsub.s32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vqsub.s64 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vqsub.s64 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vqsub.s64 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vqsub.u8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vqsub.u8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vqsub.u8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vqsub.u16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vqsub.u16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vqsub.u16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vqsub.u32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vqsub.u32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vqsub.u32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vqsub.u64 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vqsub.u64 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vqsub.u64 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vhadd.s8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vhadd.s8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vhadd.s8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vhadd.s16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vhadd.s16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vhadd.s16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vhadd.s32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vhadd.s32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vhadd.s32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vhadd.u8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vhadd.u8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vhadd.u8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vhadd.u16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vhadd.u16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vhadd.u16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vhadd.u32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vhadd.u32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vhadd.u32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vrhadd.s8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vrhadd.s8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vrhadd.s8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vrhadd.s16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vrhadd.s16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vrhadd.s16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vrhadd.s32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vrhadd.s32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vrhadd.s32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vrhadd.u8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vrhadd.u8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vrhadd.u8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vrhadd.u16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vrhadd.u16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vrhadd.u16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vrhadd.u32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vrhadd.u32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vrhadd.u32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vhsub.s8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vhsub.s8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vhsub.s8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vhsub.s16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vhsub.s16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vhsub.s16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vhsub.s32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vhsub.s32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vhsub.s32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vhsub.u8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vhsub.u8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vhsub.u8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vhsub.u16 q1, q1, q0
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #32
    bl load
    vhsub.u16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vhsub.u16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vhsub.u32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vhsub.u32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vhsub.u32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vshl.s8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vshl.s8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vshl.s8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vshl.s16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vshl.s16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vshl.s16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vshl.s32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vshl.s32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vshl.s32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vshl.s64 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vshl.s64 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vshl.s64 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vshl.u8 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vshl.u8 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vshl.u8 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vshl.u16 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vshl.u16 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vshl.u16 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vshl.u32 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vshl.u32 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vshl.u32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vshl.u64 q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vshl.u64 q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vshl.u64 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vand q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vand q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vand q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vorr q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vorr q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vorr q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    veor q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    veor q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    veor q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vbic q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vbic q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vbic q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vorn q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vorn q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vorn q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vbsl q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vbsl q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vbsl q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vbit q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vbit q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vbit q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vbif q1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vbif q1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vbif q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vadd.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vadd.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vadd.f32 q1, q1, q0
    bl show
    add r12, r11, #128
    bl load
    vadd.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vadd.f32 q1, q1, q0
    bl show
    add r12, r11, #192
    bl load
    vadd.f32 q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vsub.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vsub.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vsub.f32 q1, q1, q0
    bl show
    add r12, r11, #128
    bl load
    vsub.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vsub.f32 q1, q1, q0
    bl show
    add r12, r11, #192
    bl load
    vsub.f32 q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vmul.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vmul.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vmul.f32 q1, q1, q0
    bl show
    add r12, r11, #128
    bl load
    vmul.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vmul.f32 q1, q1, q0
    bl show
    add r12, r11, #192
    bl load
    vmul.f32 q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vmla.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vmla.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vmla.f32 q1, q1, q0
    bl show
    add r12, r11, #128
    bl load
    vmla.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vmla.f32 q1, q1, q0
    bl show
    add r12, r11, #192
    bl load
    vmla.f32 q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vmls.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vmls.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vmls.f32 q1, q1, q0
    bl show
    b 2f
    .ltorg
2:
    add r12, r11, #128
    bl load
    vmls.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vmls.f32 q1, q1, q0
    bl show
    add r12, r11, #192
    bl load
    vmls.f32 q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vfma.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vfma.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vfma.f32 q1, q1, q0
    bl show
    add r12, r11, #128
    bl load
    vfma.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vfma.f32 q1, q1, q0
    bl show
    add r12, r11, #192
    bl load
    vfma.f32 q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vfms.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vfms.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vfms.f32 q1, q1, q0
    bl show
    add r12, r11, #128
    bl load
    vfms.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vfms.f32 q1, q1, q0
    bl show
    add r12, r11, #192
    bl load
    vfms.f32 q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vmax.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vmax.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vmax.f32 q1, q1, q0
    bl show
    add r12, r11, #128
    bl load
    vmax.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vmax.f32 q1, q1, q0
    bl show
    add r12, r11, #192
    bl load
    vmax.f32 q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vmin.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vmin.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vmin.f32 q1, q1, q0
    bl show
    add r12, r11, #128
    bl load
    vmin.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vmin.f32 q1, q1, q0
    bl show
    add r12, r11, #192
    bl load
    vmin.f32 q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vmaxnm.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vmaxnm.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vmaxnm.f32 q1, q1, q0
    bl show
    add r12, r11, #128
    bl load
    vmaxnm.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vmaxnm.f32 q1, q1, q0
    bl show
    add r12, r11, #192
    bl load
    vmaxnm.f32 q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vminnm.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vminnm.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vminnm.f32 q1, q1, q0
    bl show
    add r12, r11, #128
    bl load
    vminnm.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vminnm.f32 q1, q1, q0
    bl show
    add r12, r11, #192
    bl load
    vminnm.f32 q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vabd.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vabd.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vabd.f32 q1, q1, q0
    bl show
    add r12, r11, #128
    bl load
    vabd.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vabd.f32 q1, q1, q0
    bl show
    add r12, r11, #192
    bl load
    vabd.f32 q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vceq.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vceq.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vceq.f32 q1, q1, q0
    bl show
    add r12, r11, #128
    bl load
    vceq.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vceq.f32 q1, q1, q0
    bl show
    add r12, r11, #192
    bl load
    vceq.f32 q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vcgt.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vcgt.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vcgt.f32 q1, q1, q0
    bl show
    add r12, r11, #128
    bl load
    vcgt.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vcgt.f32 q1, q1, q0
    bl show
    add r12, r11, #192
    bl load
    vcgt.f32 q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vcge.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vcge.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vcge.f32 q1, q1, q0
    bl show
    add r12, r11, #128
    bl load
    vcge.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vcge.f32 q1, q1, q0
    bl show
    add r12, r11, #192
    bl load
    vcge.f32 q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vclt.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vclt.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vclt.f32 q1, q1, q0
    bl show
    add r12, r11, #128
    bl load
    vclt.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vclt.f32 q1, q1, q0
    bl show
    add r12, r11, #192
    bl load
    vclt.f32 q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vcle.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vcle.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vcle.f32 q1, q1, q0
    bl show
    add r12, r11, #128
    bl load
    vcle.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vcle.f32 q1, q1, q0
    bl show
    add r12, r11, #192
    bl load
    vcle.f32 q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vacge.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vacge.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vacge.f32 q1, q1, q0
    bl show
    add r12, r11, #128
    bl load
    vacge.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vacge.f32 q1, q1, q0
    bl show
    b 2f
    .ltorg
2:
    add r12, r11, #192
    bl load
    vacge.f32 q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vacgt.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vacgt.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vacgt.f32 q1, q1, q0
    bl show
    add r12, r11, #128
    bl load
    vacgt.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vacgt.f32 q1, q1, q0
    bl show
    add r12, r11, #192
    bl load
    vacgt.f32 q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vacle.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vacle.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vacle.f32 q1, q1, q0
    bl show
    add r12, r11, #128
    bl load
    vacle.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vacle.f32 q1, q1, q0
    bl show
    add r12, r11, #192
    bl load
    vacle.f32 q1, q1, q0
    bl show
    add r12, r11, #0
    bl load
    vaclt.f32 q1, q1, q0
    bl show
    add r12, r11, #32
    bl load
    vaclt.f32 q1, q1, q0
    bl show
    add r12, r11, #64
    bl load
    vaclt.f32 q1, q1, q0
    bl show
    add r12, r11, #128
    bl load
    vaclt.f32 q1, q1, q0
    bl show
    add r12, r11, #160
    bl load
    vaclt.f32 q1, q1, q0
    bl show
    add r12, r11, #192
    bl load
    vaclt.f32 q1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vext.8 q1, q1, q0, #1
    bl show
    add r12, r10, #32
    bl load
    vext.8 q1, q1, q0, #1
    bl show
    add r12, r10, #64
    bl load
    vext.8 q1, q1, q0, #1
    bl show
    add r12, r10, #0
    bl load
    vext.16 q1, q1, q0, #1
    bl show
    add r12, r10, #32
    bl load
    vext.16 q1, q1, q0, #1
    bl show
    add r12, r10, #64
    bl load
    vext.16 q1, q1, q0, #1
    bl show
    add r12, r10, #0
    bl load
    vext.32 q1, q1, q0, #1
    bl show
    add r12, r10, #32
    bl load
    vext.32 q1, q1, q0, #1
    bl show
    add r12, r10, #64
    bl load
    vext.32 q1, q1, q0, #1
    bl show
    add r12, r10, #0
    bl load
    vext.8 q1, q1, q0, #11
    bl show
    add r12, r10, #32
    bl load
    vext.8 q1, q1, q0, #11
    bl show
    add r12, r10, #64
    bl load
    vext.8 q1, q1, q0, #11
    bl show
    add r12, r10, #0
    bl load
    vext.64 q1, q1, q0, #1
    bl show
    add r12, r10, #32
    bl load
    vext.64 q1, q1, q0, #1
    bl show
    add r12, r10, #64
    bl load
    vext.64 q1, q1, q0, #1
    bl show
    add r12, r10, #0
    bl load
    vabs.s8 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vabs.s8 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vabs.s8 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vneg.s8 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vneg.s8 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vneg.s8 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vcls.s8 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vcls.s8 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vcls.s8 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vclz.i8 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vclz.i8 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vclz.i8 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vabs.s16 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vabs.s16 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vabs.s16 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vneg.s16 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vneg.s16 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vneg.s16 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vcls.s16 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vcls.s16 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vcls.s16 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vclz.i16 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vclz.i16 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vclz.i16 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vabs.s32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vabs.s32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vabs.s32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vneg.s32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vneg.s32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vneg.s32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vcls.s32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vcls.s32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vcls.s32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vclz.i32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vclz.i32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vclz.i32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vcnt.8 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vcnt.8 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vcnt.8 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vmvn q0, q1
    bl show
    add r12, r10, #32
    bl load
    vmvn q0, q1
    bl show
    add r12, r10, #64
    bl load
    vmvn q0, q1
    bl show
    add r12, r10, #0
    bl load
    vrev16.8 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vrev16.8 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vrev16.8 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vrev32.8 q0, q1
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #32
    bl load
    vrev32.8 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vrev32.8 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vrev32.16 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vrev32.16 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vrev32.16 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vrev64.8 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vrev64.8 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vrev64.8 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vrev64.16 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vrev64.16 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vrev64.16 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vrev64.32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vrev64.32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vrev64.32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vpaddl.s8 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vpaddl.s8 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vpaddl.s8 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vpadal.s8 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vpadal.s8 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vpadal.s8 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vpaddl.s16 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vpaddl.s16 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vpaddl.s16 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vpadal.s16 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vpadal.s16 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vpadal.s16 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vpaddl.s32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vpaddl.s32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vpaddl.s32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vpadal.s32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vpadal.s32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vpadal.s32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vpaddl.u8 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vpaddl.u8 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vpaddl.u8 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vpadal.u8 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vpadal.u8 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vpadal.u8 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vpaddl.u16 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vpaddl.u16 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vpaddl.u16 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vpadal.u16 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vpadal.u16 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vpadal.u16 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vpaddl.u32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vpaddl.u32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vpaddl.u32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vpadal.u32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vpadal.u32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vpadal.u32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vceq.i8 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vceq.i8 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vceq.i8 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vceq.i16 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vceq.i16 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vceq.i16 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vceq.i32 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vceq.i32 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vceq.i32 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vcgt.s8 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vcgt.s8 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vcgt.s8 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vcgt.s16 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vcgt.s16 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vcgt.s16 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vcgt.s32 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vcgt.s32 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vcgt.s32 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vcge.s8 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vcge.s8 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vcge.s8 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vcge.s16 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vcge.s16 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vcge.s16 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vcge.s32 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vcge.s32 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vcge.s32 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vclt.s8 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vclt.s8 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vclt.s8 q0, q1, #0
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #0
    bl load
    vclt.s16 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vclt.s16 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vclt.s16 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vclt.s32 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vclt.s32 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vclt.s32 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vcle.s8 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vcle.s8 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vcle.s8 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vcle.s16 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vcle.s16 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vcle.s16 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vcle.s32 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vcle.s32 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vcle.s32 q0, q1, #0
    bl show
    add r12, r11, #0
    bl load
    vceq.f32 q0, q1, #0
    bl show
    add r12, r11, #32
    bl load
    vceq.f32 q0, q1, #0
    bl show
    add r12, r11, #64
    bl load
    vceq.f32 q0, q1, #0
    bl show
    add r12, r11, #128
    bl load
    vceq.f32 q0, q1, #0
    bl show
    add r12, r11, #160
    bl load
    vceq.f32 q0, q1, #0
    bl show
    add r12, r11, #192
    bl load
    vceq.f32 q0, q1, #0
    bl show
    add r12, r11, #0
    bl load
    vcgt.f32 q0, q1, #0
    bl show
    add r12, r11, #32
    bl load
    vcgt.f32 q0, q1, #0
    bl show
    add r12, r11, #64
    bl load
    vcgt.f32 q0, q1, #0
    bl show
    add r12, r11, #128
    bl load
    vcgt.f32 q0, q1, #0
    bl show
    add r12, r11, #160
    bl load
    vcgt.f32 q0, q1, #0
    bl show
    add r12, r11, #192
    bl load
    vcgt.f32 q0, q1, #0
    bl show
    add r12, r11, #0
    bl load
    vcge.f32 q0, q1, #0
    bl show
    add r12, r11, #32
    bl load
    vcge.f32 q0, q1, #0
    bl show
    add r12, r11, #64
    bl load
    vcge.f32 q0, q1, #0
    bl show
    add r12, r11, #128
    bl load
    vcge.f32 q0, q1, #0
    bl show
    add r12, r11, #160
    bl load
    vcge.f32 q0, q1, #0
    bl show
    add r12, r11, #192
    bl load
    vcge.f32 q0, q1, #0
    bl show
    add r12, r11, #0
    bl load
    vclt.f32 q0, q1, #0
    bl show
    add r12, r11, #32
    bl load
    vclt.f32 q0, q1, #0
    bl show
    add r12, r11, #64
    bl load
    vclt.f32 q0, q1, #0
    bl show
    add r12, r11, #128
    bl load
    vclt.f32 q0, q1, #0
    bl show
    add r12, r11, #160
    bl load
    vclt.f32 q0, q1, #0
    bl show
    add r12, r11, #192
    bl load
    vclt.f32 q0, q1, #0
    bl show
    add r12, r11, #0
    bl load
    vcle.f32 q0, q1, #0
    bl show
    add r12, r11, #32
    bl load
    vcle.f32 q0, q1, #0
    bl show
    add r12, r11, #64
    bl load
    vcle.f32 q0, q1, #0
    bl show
    add r12, r11, #128
    bl load
    vcle.f32 q0, q1, #0
    bl show
    add r12, r11, #160
    bl load
    vcle.f32 q0, q1, #0
    bl show
    add r12, r11, #192
    bl load
    vcle.f32 q0, q1, #0
    bl show
    add r12, r11, #0
    bl load
    vabs.f32 q0, q1
    bl show
    add r12, r11, #32
    bl load
    vabs.f32 q0, q1
    bl show
    add r12, r11, #64
    bl load
    vabs.f32 q0, q1
    bl show
    add r12, r11, #128
    bl load
    vabs.f32 q0, q1
    bl show
    add r12, r11, #160
    bl load
    vabs.f32 q0, q1
    bl show
    add r12, r11, #192
    bl load
    vabs.f32 q0, q1
    bl show
    add r12, r11, #0
    bl load
    vneg.f32 q0, q1
    bl show
    add r12, r11, #32
    bl load
    vneg.f32 q0, q1
    bl show
    add r12, r11, #64
    bl load
    vneg.f32 q0, q1
    bl show
    add r12, r11, #128
    bl load
    vneg.f32 q0, q1
    bl show
    add r12, r11, #160
    bl load
    vneg.f32 q0, q1
    bl show
    add r12, r11, #192
    bl load
    vneg.f32 q0, q1
    bl show
    add r12, r11, #0
    bl load
    vrintn.f32 q0, q1
    bl show
    add r12, r11, #32
    bl load
    vrintn.f32 q0, q1
    bl show
    add r12, r11, #64
    bl load
    vrintn.f32 q0, q1
    bl show
    add r12, r11, #128
    bl load
    vrintn.f32 q0, q1
    bl show
    add r12, r11, #160
    bl load
    vrintn.f32 q0, q1
    bl show
    add r12, r11, #192
    bl load
    vrintn.f32 q0, q1
    bl show
    add r12, r11, #0
    bl load
    vrinta.f32 q0, q1
    bl show
    add r12, r11, #32
    bl load
    vrinta.f32 q0, q1
    bl show
    add r12, r11, #64
    bl load
    vrinta.f32 q0, q1
    bl show
    add r12, r11, #128
    bl load
    vrinta.f32 q0, q1
    bl show
    add r12, r11, #160
    bl load
    vrinta.f32 q0, q1
    bl show
    add r12, r11, #192
    bl load
    vrinta.f32 q0, q1
    bl show
    add r12, r11, #0
    bl load
    vrintm.f32 q0, q1
    bl show
    add r12, r11, #32
    bl load
    vrintm.f32 q0, q1
    bl show
    add r12, r11, #64
    bl load
    vrintm.f32 q0, q1
    bl show
    add r12, r11, #128
    bl load
    vrintm.f32 q0, q1
    bl show
    add r12, r11, #160
    bl load
    vrintm.f32 q0, q1
    bl show
    add r12, r11, #192
    bl load
    vrintm.f32 q0, q1
    bl show
    add r12, r11, #0
    bl load
    vrintp.f32 q0, q1
    bl show
    add r12, r11, #32
    bl load
    vrintp.f32 q0, q1
    bl show
    add r12, r11, #64
    bl load
    vrintp.f32 q0, q1
    bl show
    add r12, r11, #128
    bl load
    vrintp.f32 q0, q1
    bl show
    add r12, r11, #160
    bl load
    vrintp.f32 q0, q1
    bl show
    b 2f
    .ltorg
2:
    add r12, r11, #192
    bl load
    vrintp.f32 q0, q1
    bl show
    add r12, r11, #0
    bl load
    vrintz.f32 q0, q1
    bl show
    add r12, r11, #32
    bl load
    vrintz.f32 q0, q1
    bl show
    add r12, r11, #64
    bl load
    vrintz.f32 q0, q1
    bl show
    add r12, r11, #128
    bl load
    vrintz.f32 q0, q1
    bl show
    add r12, r11, #160
    bl load
    vrintz.f32 q0, q1
    bl show
    add r12, r11, #192
    bl load
    vrintz.f32 q0, q1
    bl show
    add r12, r11, #0
    bl load
    vrintx.f32 q0, q1
    bl show
    add r12, r11, #32
    bl load
    vrintx.f32 q0, q1
    bl show
    add r12, r11, #64
    bl load
    vrintx.f32 q0, q1
    bl show
    add r12, r11, #128
    bl load
    vrintx.f32 q0, q1
    bl show
    add r12, r11, #160
    bl load
    vrintx.f32 q0, q1
    bl show
    add r12, r11, #192
    bl load
    vrintx.f32 q0, q1
    bl show
    add r12, r11, #0
    bl load
    vcvt.s32.f32 q0, q1
    bl show
    add r12, r11, #32
    bl load
    vcvt.s32.f32 q0, q1
    bl show
    add r12, r11, #64
    bl load
    vcvt.s32.f32 q0, q1
    bl show
    add r12, r11, #128
    bl load
    vcvt.s32.f32 q0, q1
    bl show
    add r12, r11, #160
    bl load
    vcvt.s32.f32 q0, q1
    bl show
    add r12, r11, #192
    bl load
    vcvt.s32.f32 q0, q1
    bl show
    add r12, r11, #0
    bl load
    vcvta.s32.f32 q0, q1
    bl show
    add r12, r11, #32
    bl load
    vcvta.s32.f32 q0, q1
    bl show
    add r12, r11, #64
    bl load
    vcvta.s32.f32 q0, q1
    bl show
    add r12, r11, #128
    bl load
    vcvta.s32.f32 q0, q1
    bl show
    add r12, r11, #160
    bl load
    vcvta.s32.f32 q0, q1
    bl show
    add r12, r11, #192
    bl load
    vcvta.s32.f32 q0, q1
    bl show
    add r12, r11, #0
    bl load
    vcvtn.s32.f32 q0, q1
    bl show
    add r12, r11, #32
    bl load
    vcvtn.s32.f32 q0, q1
    bl show
    add r12, r11, #64
    bl load
    vcvtn.s32.f32 q0, q1
    bl show
    add r12, r11, #128
    bl load
    vcvtn.s32.f32 q0, q1
    bl show
    add r12, r11, #160
    bl load
    vcvtn.s32.f32 q0, q1
    bl show
    add r12, r11, #192
    bl load
    vcvtn.s32.f32 q0, q1
    bl show
    add r12, r11, #0
    bl load
    vcvtm.s32.f32 q0, q1
    bl show
    add r12, r11, #32
    bl load
    vcvtm.s32.f32 q0, q1
    bl show
    add r12, r11, #64
    bl load
    vcvtm.s32.f32 q0, q1
    bl show
    add r12, r11, #128
    bl load
    vcvtm.s32.f32 q0, q1
    bl show
    add r12, r11, #160
    bl load
    vcvtm.s32.f32 q0, q1
    bl show
    add r12, r11, #192
    bl load
    vcvtm.s32.f32 q0, q1
    bl show
    add r12, r11, #0
    bl load
    vcvtp.s32.f32 q0, q1
    bl show
    add r12, r11, #32
    bl load
    vcvtp.s32.f32 q0, q1
    bl show
    add r12, r11, #64
    bl load
    vcvtp.s32.f32 q0, q1
    bl show
    add r12, r11, #128
    bl load
    vcvtp.s32.f32 q0, q1
    bl show
    add r12, r11, #160
    bl load
    vcvtp.s32.f32 q0, q1
    bl show
    add r12, r11, #192
    bl load
    vcvtp.s32.f32 q0, q1
    bl show
    add r12, r11, #0
    bl load
    vcvt.s32.f32 q0, q1, #5
    bl show
    add r12, r11, #32
    bl load
    vcvt.s32.f32 q0, q1, #5
    bl show
    add r12, r11, #64
    bl load
    vcvt.s32.f32 q0, q1, #5
    bl show
    add r12, r11, #128
    bl load
    vcvt.s32.f32 q0, q1, #5
    bl show
    add r12, r11, #160
    bl load
    vcvt.s32.f32 q0, q1, #5
    bl show
    add r12, r11, #192
    bl load
    vcvt.s32.f32 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vcvt.f32.s32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vcvt.f32.s32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vcvt.f32.s32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vcvt.f32.s32 q0, q1, #7
    bl show
    add r12, r10, #32
    bl load
    vcvt.f32.s32 q0, q1, #7
    bl show
    add r12, r10, #64
    bl load
    vcvt.f32.s32 q0, q1, #7
    bl show
    add r12, r11, #0
    bl load
    vcvt.u32.f32 q0, q1
    bl show
    add r12, r11, #32
    bl load
    vcvt.u32.f32 q0, q1
    bl show
    add r12, r11, #64
    bl load
    vcvt.u32.f32 q0, q1
    bl show
    add r12, r11, #128
    bl load
    vcvt.u32.f32 q0, q1
    bl show
    add r12, r11, #160
    bl load
    vcvt.u32.f32 q0, q1
    bl show
    add r12, r11, #192
    bl load
    vcvt.u32.f32 q0, q1
    bl show
    add r12, r11, #0
    bl load
    vcvta.u32.f32 q0, q1
    bl show
    add r12, r11, #32
    bl load
    vcvta.u32.f32 q0, q1
    bl show
    add r12, r11, #64
    bl load
    vcvta.u32.f32 q0, q1
    bl show
    add r12, r11, #128
    bl load
    vcvta.u32.f32 q0, q1
    bl show
    add r12, r11, #160
    bl load
    vcvta.u32.f32 q0, q1
    bl show
    add r12, r11, #192
    bl load
    vcvta.u32.f32 q0, q1
    bl show
    add r12, r11, #0
    bl load
    vcvtn.u32.f32 q0, q1
    bl show
    add r12, r11, #32
    bl load
    vcvtn.u32.f32 q0, q1
    bl show
    add r12, r11, #64
    bl load
    vcvtn.u32.f32 q0, q1
    bl show
    add r12, r11, #128
    bl load
    vcvtn.u32.f32 q0, q1
    bl show
    add r12, r11, #160
    bl load
    vcvtn.u32.f32 q0, q1
    bl show
    add r12, r11, #192
    bl load
    vcvtn.u32.f32 q0, q1
    bl show
    add r12, r11, #0
    bl load
    vcvtm.u32.f32 q0, q1
    bl show
    add r12, r11, #32
    bl load
    vcvtm.u32.f32 q0, q1
    bl show
    add r12, r11, #64
    bl load
    vcvtm.u32.f32 q0, q1
    bl show
    add r12, r11, #128
    bl load
    vcvtm.u32.f32 q0, q1
    bl show
    add r12, r11, #160
    bl load
    vcvtm.u32.f32 q0, q1
    bl show
    add r12, r11, #192
    bl load
    vcvtm.u32.f32 q0, q1
    bl show
    add r12, r11, #0
    bl load
    vcvtp.u32.f32 q0, q1
    bl show
    b 2f
    .ltorg
2:
    add r12, r11, #32
    bl load
    vcvtp.u32.f32 q0, q1
    bl show
    add r12, r11, #64
    bl load
    vcvtp.u32.f32 q0, q1
    bl show
    add r12, r11, #128
    bl load
    vcvtp.u32.f32 q0, q1
    bl show
    add r12, r11, #160
    bl load
    vcvtp.u32.f32 q0, q1
    bl show
    add r12, r11, #192
    bl load
    vcvtp.u32.f32 q0, q1
    bl show
    add r12, r11, #0
    bl load
    vcvt.u32.f32 q0, q1, #5
    bl show
    add r12, r11, #32
    bl load
    vcvt.u32.f32 q0, q1, #5
    bl show
    add r12, r11, #64
    bl load
    vcvt.u32.f32 q0, q1, #5
    bl show
    add r12, r11, #128
    bl load
    vcvt.u32.f32 q0, q1, #5
    bl show
    add r12, r11, #160
    bl load
    vcvt.u32.f32 q0, q1, #5
    bl show
    add r12, r11, #192
    bl load
    vcvt.u32.f32 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vcvt.f32.u32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vcvt.f32.u32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vcvt.f32.u32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vcvt.f32.u32 q0, q1, #7
    bl show
    add r12, r10, #32
    bl load
    vcvt.f32.u32 q0, q1, #7
    bl show
    add r12, r10, #64
    bl load
    vcvt.f32.u32 q0, q1, #7
    bl show
    add r12, r10, #0
    bl load
    vshl.i8 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vshl.i8 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vshl.i8 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vsli.8 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vsli.8 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vsli.8 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vshl.i8 q0, q1, #3
    bl show
    add r12, r10, #32
    bl load
    vshl.i8 q0, q1, #3
    bl show
    add r12, r10, #64
    bl load
    vshl.i8 q0, q1, #3
    bl show
    add r12, r10, #0
    bl load
    vsli.8 q0, q1, #3
    bl show
    add r12, r10, #32
    bl load
    vsli.8 q0, q1, #3
    bl show
    add r12, r10, #64
    bl load
    vsli.8 q0, q1, #3
    bl show
    add r12, r10, #0
    bl load
    vshl.i8 q0, q1, #7
    bl show
    add r12, r10, #32
    bl load
    vshl.i8 q0, q1, #7
    bl show
    add r12, r10, #64
    bl load
    vshl.i8 q0, q1, #7
    bl show
    add r12, r10, #0
    bl load
    vsli.8 q0, q1, #7
    bl show
    add r12, r10, #32
    bl load
    vsli.8 q0, q1, #7
    bl show
    add r12, r10, #64
    bl load
    vsli.8 q0, q1, #7
    bl show
    add r12, r10, #0
    bl load
    vshr.s8 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.s8 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.s8 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.s8 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.s8 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.s8 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.s8 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.s8 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.s8 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.s8 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.s8 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.s8 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.u8 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.u8 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.u8 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.u8 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.u8 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.u8 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.u8 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.u8 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.u8 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.u8 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.u8 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.u8 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsri.8 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsri.8 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsri.8 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.s8 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.s8 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.s8 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.s8 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.s8 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.s8 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.s8 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.s8 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.s8 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.s8 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.s8 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.s8 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.u8 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.u8 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.u8 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.u8 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.u8 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.u8 q0, q1, #5
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #0
    bl load
    vsra.u8 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.u8 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.u8 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.u8 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.u8 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.u8 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsri.8 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsri.8 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsri.8 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.s8 q0, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vshr.s8 q0, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vshr.s8 q0, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vrshr.s8 q0, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vrshr.s8 q0, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vrshr.s8 q0, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vsra.s8 q0, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vsra.s8 q0, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vsra.s8 q0, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vrsra.s8 q0, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vrsra.s8 q0, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vrsra.s8 q0, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vshr.u8 q0, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vshr.u8 q0, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vshr.u8 q0, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vrshr.u8 q0, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vrshr.u8 q0, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vrshr.u8 q0, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vsra.u8 q0, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vsra.u8 q0, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vsra.u8 q0, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vrsra.u8 q0, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vrsra.u8 q0, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vrsra.u8 q0, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vsri.8 q0, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vsri.8 q0, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vsri.8 q0, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vshl.i16 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vshl.i16 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vshl.i16 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vsli.16 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vsli.16 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vsli.16 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vshl.i16 q0, q1, #3
    bl show
    add r12, r10, #32
    bl load
    vshl.i16 q0, q1, #3
    bl show
    add r12, r10, #64
    bl load
    vshl.i16 q0, q1, #3
    bl show
    add r12, r10, #0
    bl load
    vsli.16 q0, q1, #3
    bl show
    add r12, r10, #32
    bl load
    vsli.16 q0, q1, #3
    bl show
    add r12, r10, #64
    bl load
    vsli.16 q0, q1, #3
    bl show
    add r12, r10, #0
    bl load
    vshl.i16 q0, q1, #15
    bl show
    add r12, r10, #32
    bl load
    vshl.i16 q0, q1, #15
    bl show
    add r12, r10, #64
    bl load
    vshl.i16 q0, q1, #15
    bl show
    add r12, r10, #0
    bl load
    vsli.16 q0, q1, #15
    bl show
    add r12, r10, #32
    bl load
    vsli.16 q0, q1, #15
    bl show
    add r12, r10, #64
    bl load
    vsli.16 q0, q1, #15
    bl show
    add r12, r10, #0
    bl load
    vshr.s16 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.s16 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.s16 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.s16 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.s16 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.s16 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.s16 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.s16 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.s16 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.s16 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.s16 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.s16 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.u16 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.u16 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.u16 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.u16 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.u16 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.u16 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.u16 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.u16 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.u16 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.u16 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.u16 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.u16 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsri.16 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsri.16 q0, q1, #1
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #64
    bl load
    vsri.16 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.s16 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.s16 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.s16 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.s16 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.s16 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.s16 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.s16 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.s16 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.s16 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.s16 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.s16 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.s16 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.u16 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.u16 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.u16 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.u16 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.u16 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.u16 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.u16 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.u16 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.u16 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.u16 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.u16 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.u16 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsri.16 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsri.16 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsri.16 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.s16 q0, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vshr.s16 q0, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vshr.s16 q0, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vrshr.s16 q0, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vrshr.s16 q0, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vrshr.s16 q0, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vsra.s16 q0, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vsra.s16 q0, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vsra.s16 q0, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vrsra.s16 q0, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vrsra.s16 q0, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vrsra.s16 q0, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vshr.u16 q0, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vshr.u16 q0, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vshr.u16 q0, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vrshr.u16 q0, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vrshr.u16 q0, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vrshr.u16 q0, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vsra.u16 q0, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vsra.u16 q0, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vsra.u16 q0, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vrsra.u16 q0, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vrsra.u16 q0, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vrsra.u16 q0, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vsri.16 q0, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vsri.16 q0, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vsri.16 q0, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vshl.i32 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vshl.i32 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vshl.i32 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vsli.32 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vsli.32 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vsli.32 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vshl.i32 q0, q1, #3
    bl show
    add r12, r10, #32
    bl load
    vshl.i32 q0, q1, #3
    bl show
    add r12, r10, #64
    bl load
    vshl.i32 q0, q1, #3
    bl show
    add r12, r10, #0
    bl load
    vsli.32 q0, q1, #3
    bl show
    add r12, r10, #32
    bl load
    vsli.32 q0, q1, #3
    bl show
    add r12, r10, #64
    bl load
    vsli.32 q0, q1, #3
    bl show
    add r12, r10, #0
    bl load
    vshl.i32 q0, q1, #31
    bl show
    add r12, r10, #32
    bl load
    vshl.i32 q0, q1, #31
    bl show
    add r12, r10, #64
    bl load
    vshl.i32 q0, q1, #31
    bl show
    add r12, r10, #0
    bl load
    vsli.32 q0, q1, #31
    bl show
    add r12, r10, #32
    bl load
    vsli.32 q0, q1, #31
    bl show
    add r12, r10, #64
    bl load
    vsli.32 q0, q1, #31
    bl show
    add r12, r10, #0
    bl load
    vshr.s32 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.s32 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.s32 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.s32 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.s32 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.s32 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.s32 q0, q1, #1
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #32
    bl load
    vsra.s32 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.s32 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.s32 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.s32 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.s32 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.u32 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.u32 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.u32 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.u32 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.u32 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.u32 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.u32 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.u32 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.u32 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.u32 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.u32 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.u32 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsri.32 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsri.32 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsri.32 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.s32 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.s32 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.s32 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.s32 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.s32 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.s32 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.s32 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.s32 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.s32 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.s32 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.s32 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.s32 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.u32 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.u32 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.u32 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.u32 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.u32 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.u32 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.u32 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.u32 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.u32 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.u32 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.u32 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.u32 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsri.32 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsri.32 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsri.32 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.s32 q0, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vshr.s32 q0, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vshr.s32 q0, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vrshr.s32 q0, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vrshr.s32 q0, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vrshr.s32 q0, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vsra.s32 q0, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vsra.s32 q0, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vsra.s32 q0, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vrsra.s32 q0, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vrsra.s32 q0, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vrsra.s32 q0, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vshr.u32 q0, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vshr.u32 q0, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vshr.u32 q0, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vrshr.u32 q0, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vrshr.u32 q0, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vrshr.u32 q0, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vsra.u32 q0, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vsra.u32 q0, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vsra.u32 q0, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vrsra.u32 q0, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vrsra.u32 q0, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vrsra.u32 q0, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vsri.32 q0, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vsri.32 q0, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vsri.32 q0, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vshl.i64 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vshl.i64 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vshl.i64 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vsli.64 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vsli.64 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vsli.64 q0, q1, #0
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #0
    bl load
    vshl.i64 q0, q1, #3
    bl show
    add r12, r10, #32
    bl load
    vshl.i64 q0, q1, #3
    bl show
    add r12, r10, #64
    bl load
    vshl.i64 q0, q1, #3
    bl show
    add r12, r10, #0
    bl load
    vsli.64 q0, q1, #3
    bl show
    add r12, r10, #32
    bl load
    vsli.64 q0, q1, #3
    bl show
    add r12, r10, #64
    bl load
    vsli.64 q0, q1, #3
    bl show
    add r12, r10, #0
    bl load
    vshl.i64 q0, q1, #63
    bl show
    add r12, r10, #32
    bl load
    vshl.i64 q0, q1, #63
    bl show
    add r12, r10, #64
    bl load
    vshl.i64 q0, q1, #63
    bl show
    add r12, r10, #0
    bl load
    vsli.64 q0, q1, #63
    bl show
    add r12, r10, #32
    bl load
    vsli.64 q0, q1, #63
    bl show
    add r12, r10, #64
    bl load
    vsli.64 q0, q1, #63
    bl show
    add r12, r10, #0
    bl load
    vshr.s64 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.s64 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.s64 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.s64 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.s64 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.s64 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.s64 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.s64 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.s64 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.s64 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.s64 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.s64 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.u64 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.u64 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.u64 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.u64 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.u64 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.u64 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.u64 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.u64 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.u64 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.u64 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.u64 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.u64 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsri.64 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsri.64 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsri.64 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.s64 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.s64 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.s64 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.s64 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.s64 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.s64 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.s64 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.s64 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.s64 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.s64 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.s64 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.s64 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.u64 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.u64 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.u64 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.u64 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.u64 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.u64 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.u64 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.u64 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.u64 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.u64 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.u64 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.u64 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsri.64 q0, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsri.64 q0, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsri.64 q0, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.s64 q0, q1, #64
    bl show
    add r12, r10, #32
    bl load
    vshr.s64 q0, q1, #64
    bl show
    add r12, r10, #64
    bl load
    vshr.s64 q0, q1, #64
    bl show
    add r12, r10, #0
    bl load
    vrshr.s64 q0, q1, #64
    bl show
    add r12, r10, #32
    bl load
    vrshr.s64 q0, q1, #64
    bl show
    add r12, r10, #64
    bl load
    vrshr.s64 q0, q1, #64
    bl show
    add r12, r10, #0
    bl load
    vsra.s64 q0, q1, #64
    bl show
    add r12, r10, #32
    bl load
    vsra.s64 q0, q1, #64
    bl show
    add r12, r10, #64
    bl load
    vsra.s64 q0, q1, #64
    bl show
    add r12, r10, #0
    bl load
    vrsra.s64 q0, q1, #64
    bl show
    add r12, r10, #32
    bl load
    vrsra.s64 q0, q1, #64
    bl show
    add r12, r10, #64
    bl load
    vrsra.s64 q0, q1, #64
    bl show
    add r12, r10, #0
    bl load
    vshr.u64 q0, q1, #64
    bl show
    add r12, r10, #32
    bl load
    vshr.u64 q0, q1, #64
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #64
    bl load
    vshr.u64 q0, q1, #64
    bl show
    add r12, r10, #0
    bl load
    vrshr.u64 q0, q1, #64
    bl show
    add r12, r10, #32
    bl load
    vrshr.u64 q0, q1, #64
    bl show
    add r12, r10, #64
    bl load
    vrshr.u64 q0, q1, #64
    bl show
    add r12, r10, #0
    bl load
    vsra.u64 q0, q1, #64
    bl show
    add r12, r10, #32
    bl load
    vsra.u64 q0, q1, #64
    bl show
    add r12, r10, #64
    bl load
    vsra.u64 q0, q1, #64
    bl show
    add r12, r10, #0
    bl load
    vrsra.u64 q0, q1, #64
    bl show
    add r12, r10, #32
    bl load
    vrsra.u64 q0, q1, #64
    bl show
    add r12, r10, #64
    bl load
    vrsra.u64 q0, q1, #64
    bl show
    add r12, r10, #0
    bl load
    vsri.64 q0, q1, #64
    bl show
    add r12, r10, #32
    bl load
    vsri.64 q0, q1, #64
    bl show
    add r12, r10, #64
    bl load
    vsri.64 q0, q1, #64
    bl show
    add r12, r10, #0
    bl load
    vtrn.8 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vtrn.8 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vtrn.8 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vzip.8 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vzip.8 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vzip.8 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vuzp.8 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vuzp.8 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vuzp.8 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vtrn.16 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vtrn.16 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vtrn.16 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vzip.16 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vzip.16 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vzip.16 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vuzp.16 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vuzp.16 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vuzp.16 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vtrn.32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vtrn.32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vtrn.32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vzip.32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vzip.32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vzip.32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vuzp.32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vuzp.32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vuzp.32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vswp q0, q1
    bl show
    add r12, r10, #32
    bl load
    vswp q0, q1
    bl show
    add r12, r10, #64
    bl load
    vswp q0, q1
    bl show
    add r12, r10, #0
    bl load
    vdup.8 q0, r4
    bl show
    add r12, r10, #32
    bl load
    vdup.8 q0, r4
    bl show
    add r12, r10, #64
    bl load
    vdup.8 q0, r4
    bl show
    add r12, r10, #0
    bl load
    vdup.8 q0, d3[7]
    bl show
    add r12, r10, #32
    bl load
    vdup.8 q0, d3[7]
    bl show
    add r12, r10, #64
    bl load
    vdup.8 q0, d3[7]
    bl show
    add r12, r10, #0
    bl load
    vdup.16 q0, r4
    bl show
    add r12, r10, #32
    bl load
    vdup.16 q0, r4
    bl show
    add r12, r10, #64
    bl load
    vdup.16 q0, r4
    bl show
    add r12, r10, #0
    bl load
    vdup.16 q0, d3[3]
    bl show
    add r12, r10, #32
    bl load
    vdup.16 q0, d3[3]
    bl show
    add r12, r10, #64
    bl load
    vdup.16 q0, d3[3]
    bl show
    add r12, r10, #0
    bl load
    vdup.32 q0, r4
    bl show
    add r12, r10, #32
    bl load
    vdup.32 q0, r4
    bl show
    add r12, r10, #64
    bl load
    vdup.32 q0, r4
    bl show
    add r12, r10, #0
    bl load
    vdup.32 q0, d3[1]
    bl show
    add r12, r10, #32
    bl load
    vdup.32 q0, d3[1]
    bl show
    add r12, r10, #64
    bl load
    vdup.32 q0, d3[1]
    bl show
    add r12, r10, #0
    bl load
    vabs.s8 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vabs.s8 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vabs.s8 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vneg.s8 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vneg.s8 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vneg.s8 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vcls.s8 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vcls.s8 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vcls.s8 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vclz.i8 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vclz.i8 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vclz.i8 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vabs.s16 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vabs.s16 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vabs.s16 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vneg.s16 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vneg.s16 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vneg.s16 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vcls.s16 d1, d4
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #32
    bl load
    vcls.s16 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vcls.s16 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vclz.i16 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vclz.i16 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vclz.i16 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vabs.s32 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vabs.s32 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vabs.s32 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vneg.s32 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vneg.s32 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vneg.s32 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vcls.s32 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vcls.s32 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vcls.s32 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vclz.i32 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vclz.i32 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vclz.i32 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vcnt.8 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vcnt.8 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vcnt.8 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vmvn d1, d4
    bl show
    add r12, r10, #32
    bl load
    vmvn d1, d4
    bl show
    add r12, r10, #64
    bl load
    vmvn d1, d4
    bl show
    add r12, r10, #0
    bl load
    vrev16.8 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vrev16.8 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vrev16.8 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vrev32.8 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vrev32.8 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vrev32.8 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vrev32.16 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vrev32.16 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vrev32.16 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vrev64.8 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vrev64.8 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vrev64.8 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vrev64.16 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vrev64.16 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vrev64.16 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vrev64.32 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vrev64.32 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vrev64.32 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vpaddl.s8 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vpaddl.s8 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vpaddl.s8 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vpadal.s8 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vpadal.s8 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vpadal.s8 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vpaddl.s16 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vpaddl.s16 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vpaddl.s16 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vpadal.s16 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vpadal.s16 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vpadal.s16 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vpaddl.s32 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vpaddl.s32 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vpaddl.s32 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vpadal.s32 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vpadal.s32 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vpadal.s32 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vpaddl.u8 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vpaddl.u8 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vpaddl.u8 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vpadal.u8 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vpadal.u8 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vpadal.u8 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vpaddl.u16 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vpaddl.u16 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vpaddl.u16 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vpadal.u16 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vpadal.u16 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vpadal.u16 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vpaddl.u32 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vpaddl.u32 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vpaddl.u32 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vpadal.u32 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vpadal.u32 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vpadal.u32 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vceq.i8 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vceq.i8 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vceq.i8 d1, d4, #0
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #0
    bl load
    vceq.i16 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vceq.i16 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vceq.i16 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vceq.i32 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vceq.i32 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vceq.i32 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vcgt.s8 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vcgt.s8 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vcgt.s8 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vcgt.s16 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vcgt.s16 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vcgt.s16 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vcgt.s32 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vcgt.s32 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vcgt.s32 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vcge.s8 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vcge.s8 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vcge.s8 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vcge.s16 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vcge.s16 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vcge.s16 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vcge.s32 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vcge.s32 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vcge.s32 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vclt.s8 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vclt.s8 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vclt.s8 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vclt.s16 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vclt.s16 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vclt.s16 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vclt.s32 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vclt.s32 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vclt.s32 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vcle.s8 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vcle.s8 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vcle.s8 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vcle.s16 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vcle.s16 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vcle.s16 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vcle.s32 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vcle.s32 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vcle.s32 d1, d4, #0
    bl show
    add r12, r11, #0
    bl load
    vceq.f32 d1, d4, #0
    bl show
    add r12, r11, #32
    bl load
    vceq.f32 d1, d4, #0
    bl show
    add r12, r11, #64
    bl load
    vceq.f32 d1, d4, #0
    bl show
    add r12, r11, #128
    bl load
    vceq.f32 d1, d4, #0
    bl show
    add r12, r11, #160
    bl load
    vceq.f32 d1, d4, #0
    bl show
    add r12, r11, #192
    bl load
    vceq.f32 d1, d4, #0
    bl show
    add r12, r11, #0
    bl load
    vcgt.f32 d1, d4, #0
    bl show
    add r12, r11, #32
    bl load
    vcgt.f32 d1, d4, #0
    bl show
    add r12, r11, #64
    bl load
    vcgt.f32 d1, d4, #0
    bl show
    add r12, r11, #128
    bl load
    vcgt.f32 d1, d4, #0
    bl show
    add r12, r11, #160
    bl load
    vcgt.f32 d1, d4, #0
    bl show
    add r12, r11, #192
    bl load
    vcgt.f32 d1, d4, #0
    bl show
    add r12, r11, #0
    bl load
    vcge.f32 d1, d4, #0
    bl show
    add r12, r11, #32
    bl load
    vcge.f32 d1, d4, #0
    bl show
    add r12, r11, #64
    bl load
    vcge.f32 d1, d4, #0
    bl show
    add r12, r11, #128
    bl load
    vcge.f32 d1, d4, #0
    bl show
    add r12, r11, #160
    bl load
    vcge.f32 d1, d4, #0
    bl show
    add r12, r11, #192
    bl load
    vcge.f32 d1, d4, #0
    bl show
    add r12, r11, #0
    bl load
    vclt.f32 d1, d4, #0
    bl show
    add r12, r11, #32
    bl load
    vclt.f32 d1, d4, #0
    bl show
    add r12, r11, #64
    bl load
    vclt.f32 d1, d4, #0
    bl show
    add r12, r11, #128
    bl load
    vclt.f32 d1, d4, #0
    bl show
    add r12, r11, #160
    bl load
    vclt.f32 d1, d4, #0
    bl show
    add r12, r11, #192
    bl load
    vclt.f32 d1, d4, #0
    bl show
    add r12, r11, #0
    bl load
    vcle.f32 d1, d4, #0
    bl show
    add r12, r11, #32
    bl load
    vcle.f32 d1, d4, #0
    bl show
    add r12, r11, #64
    bl load
    vcle.f32 d1, d4, #0
    bl show
    add r12, r11, #128
    bl load
    vcle.f32 d1, d4, #0
    bl show
    add r12, r11, #160
    bl load
    vcle.f32 d1, d4, #0
    bl show
    add r12, r11, #192
    bl load
    vcle.f32 d1, d4, #0
    bl show
    add r12, r11, #0
    bl load
    vabs.f32 d1, d4
    bl show
    add r12, r11, #32
    bl load
    vabs.f32 d1, d4
    bl show
    add r12, r11, #64
    bl load
    vabs.f32 d1, d4
    bl show
    add r12, r11, #128
    bl load
    vabs.f32 d1, d4
    bl show
    add r12, r11, #160
    bl load
    vabs.f32 d1, d4
    bl show
    add r12, r11, #192
    bl load
    vabs.f32 d1, d4
    bl show
    add r12, r11, #0
    bl load
    vneg.f32 d1, d4
    bl show
    add r12, r11, #32
    bl load
    vneg.f32 d1, d4
    bl show
    b 2f
    .ltorg
2:
    add r12, r11, #64
    bl load
    vneg.f32 d1, d4
    bl show
    add r12, r11, #128
    bl load
    vneg.f32 d1, d4
    bl show
    add r12, r11, #160
    bl load
    vneg.f32 d1, d4
    bl show
    add r12, r11, #192
    bl load
    vneg.f32 d1, d4
    bl show
    add r12, r11, #0
    bl load
    vrintn.f32 d1, d4
    bl show
    add r12, r11, #32
    bl load
    vrintn.f32 d1, d4
    bl show
    add r12, r11, #64
    bl load
    vrintn.f32 d1, d4
    bl show
    add r12, r11, #128
    bl load
    vrintn.f32 d1, d4
    bl show
    add r12, r11, #160
    bl load
    vrintn.f32 d1, d4
    bl show
    add r12, r11, #192
    bl load
    vrintn.f32 d1, d4
    bl show
    add r12, r11, #0
    bl load
    vrinta.f32 d1, d4
    bl show
    add r12, r11, #32
    bl load
    vrinta.f32 d1, d4
    bl show
    add r12, r11, #64
    bl load
    vrinta.f32 d1, d4
    bl show
    add r12, r11, #128
    bl load
    vrinta.f32 d1, d4
    bl show
    add r12, r11, #160
    bl load
    vrinta.f32 d1, d4
    bl show
    add r12, r11, #192
    bl load
    vrinta.f32 d1, d4
    bl show
    add r12, r11, #0
    bl load
    vrintm.f32 d1, d4
    bl show
    add r12, r11, #32
    bl load
    vrintm.f32 d1, d4
    bl show
    add r12, r11, #64
    bl load
    vrintm.f32 d1, d4
    bl show
    add r12, r11, #128
    bl load
    vrintm.f32 d1, d4
    bl show
    add r12, r11, #160
    bl load
    vrintm.f32 d1, d4
    bl show
    add r12, r11, #192
    bl load
    vrintm.f32 d1, d4
    bl show
    add r12, r11, #0
    bl load
    vrintp.f32 d1, d4
    bl show
    add r12, r11, #32
    bl load
    vrintp.f32 d1, d4
    bl show
    add r12, r11, #64
    bl load
    vrintp.f32 d1, d4
    bl show
    add r12, r11, #128
    bl load
    vrintp.f32 d1, d4
    bl show
    add r12, r11, #160
    bl load
    vrintp.f32 d1, d4
    bl show
    add r12, r11, #192
    bl load
    vrintp.f32 d1, d4
    bl show
    add r12, r11, #0
    bl load
    vrintz.f32 d1, d4
    bl show
    add r12, r11, #32
    bl load
    vrintz.f32 d1, d4
    bl show
    add r12, r11, #64
    bl load
    vrintz.f32 d1, d4
    bl show
    add r12, r11, #128
    bl load
    vrintz.f32 d1, d4
    bl show
    add r12, r11, #160
    bl load
    vrintz.f32 d1, d4
    bl show
    add r12, r11, #192
    bl load
    vrintz.f32 d1, d4
    bl show
    add r12, r11, #0
    bl load
    vrintx.f32 d1, d4
    bl show
    add r12, r11, #32
    bl load
    vrintx.f32 d1, d4
    bl show
    add r12, r11, #64
    bl load
    vrintx.f32 d1, d4
    bl show
    add r12, r11, #128
    bl load
    vrintx.f32 d1, d4
    bl show
    add r12, r11, #160
    bl load
    vrintx.f32 d1, d4
    bl show
    add r12, r11, #192
    bl load
    vrintx.f32 d1, d4
    bl show
    add r12, r11, #0
    bl load
    vcvt.s32.f32 d1, d4
    bl show
    add r12, r11, #32
    bl load
    vcvt.s32.f32 d1, d4
    bl show
    add r12, r11, #64
    bl load
    vcvt.s32.f32 d1, d4
    bl show
    add r12, r11, #128
    bl load
    vcvt.s32.f32 d1, d4
    bl show
    add r12, r11, #160
    bl load
    vcvt.s32.f32 d1, d4
    bl show
    add r12, r11, #192
    bl load
    vcvt.s32.f32 d1, d4
    bl show
    add r12, r11, #0
    bl load
    vcvta.s32.f32 d1, d4
    bl show
    add r12, r11, #32
    bl load
    vcvta.s32.f32 d1, d4
    bl show
    add r12, r11, #64
    bl load
    vcvta.s32.f32 d1, d4
    bl show
    add r12, r11, #128
    bl load
    vcvta.s32.f32 d1, d4
    bl show
    add r12, r11, #160
    bl load
    vcvta.s32.f32 d1, d4
    bl show
    add r12, r11, #192
    bl load
    vcvta.s32.f32 d1, d4
    bl show
    add r12, r11, #0
    bl load
    vcvtn.s32.f32 d1, d4
    bl show
    add r12, r11, #32
    bl load
    vcvtn.s32.f32 d1, d4
    bl show
    add r12, r11, #64
    bl load
    vcvtn.s32.f32 d1, d4
    bl show
    add r12, r11, #128
    bl load
    vcvtn.s32.f32 d1, d4
    bl show
    add r12, r11, #160
    bl load
    vcvtn.s32.f32 d1, d4
    bl show
    add r12, r11, #192
    bl load
    vcvtn.s32.f32 d1, d4
    bl show
    add r12, r11, #0
    bl load
    vcvtm.s32.f32 d1, d4
    bl show
    add r12, r11, #32
    bl load
    vcvtm.s32.f32 d1, d4
    bl show
    add r12, r11, #64
    bl load
    vcvtm.s32.f32 d1, d4
    bl show
    add r12, r11, #128
    bl load
    vcvtm.s32.f32 d1, d4
    bl show
    add r12, r11, #160
    bl load
    vcvtm.s32.f32 d1, d4
    bl show
    add r12, r11, #192
    bl load
    vcvtm.s32.f32 d1, d4
    bl show
    add r12, r11, #0
    bl load
    vcvtp.s32.f32 d1, d4
    bl show
    add r12, r11, #32
    bl load
    vcvtp.s32.f32 d1, d4
    bl show
    add r12, r11, #64
    bl load
    vcvtp.s32.f32 d1, d4
    bl show
    add r12, r11, #128
    bl load
    vcvtp.s32.f32 d1, d4
    bl show
    add r12, r11, #160
    bl load
    vcvtp.s32.f32 d1, d4
    bl show
    add r12, r11, #192
    bl load
    vcvtp.s32.f32 d1, d4
    bl show
    add r12, r11, #0
    bl load
    vcvt.s32.f32 d1, d4, #5
    bl show
    add r12, r11, #32
    bl load
    vcvt.s32.f32 d1, d4, #5
    bl show
    add r12, r11, #64
    bl load
    vcvt.s32.f32 d1, d4, #5
    bl show
    add r12, r11, #128
    bl load
    vcvt.s32.f32 d1, d4, #5
    bl show
    add r12, r11, #160
    bl load
    vcvt.s32.f32 d1, d4, #5
    bl show
    add r12, r11, #192
    bl load
    vcvt.s32.f32 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vcvt.f32.s32 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vcvt.f32.s32 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vcvt.f32.s32 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vcvt.f32.s32 d1, d4, #7
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #32
    bl load
    vcvt.f32.s32 d1, d4, #7
    bl show
    add r12, r10, #64
    bl load
    vcvt.f32.s32 d1, d4, #7
    bl show
    add r12, r11, #0
    bl load
    vcvt.u32.f32 d1, d4
    bl show
    add r12, r11, #32
    bl load
    vcvt.u32.f32 d1, d4
    bl show
    add r12, r11, #64
    bl load
    vcvt.u32.f32 d1, d4
    bl show
    add r12, r11, #128
    bl load
    vcvt.u32.f32 d1, d4
    bl show
    add r12, r11, #160
    bl load
    vcvt.u32.f32 d1, d4
    bl show
    add r12, r11, #192
    bl load
    vcvt.u32.f32 d1, d4
    bl show
    add r12, r11, #0
    bl load
    vcvta.u32.f32 d1, d4
    bl show
    add r12, r11, #32
    bl load
    vcvta.u32.f32 d1, d4
    bl show
    add r12, r11, #64
    bl load
    vcvta.u32.f32 d1, d4
    bl show
    add r12, r11, #128
    bl load
    vcvta.u32.f32 d1, d4
    bl show
    add r12, r11, #160
    bl load
    vcvta.u32.f32 d1, d4
    bl show
    add r12, r11, #192
    bl load
    vcvta.u32.f32 d1, d4
    bl show
    add r12, r11, #0
    bl load
    vcvtn.u32.f32 d1, d4
    bl show
    add r12, r11, #32
    bl load
    vcvtn.u32.f32 d1, d4
    bl show
    add r12, r11, #64
    bl load
    vcvtn.u32.f32 d1, d4
    bl show
    add r12, r11, #128
    bl load
    vcvtn.u32.f32 d1, d4
    bl show
    add r12, r11, #160
    bl load
    vcvtn.u32.f32 d1, d4
    bl show
    add r12, r11, #192
    bl load
    vcvtn.u32.f32 d1, d4
    bl show
    add r12, r11, #0
    bl load
    vcvtm.u32.f32 d1, d4
    bl show
    add r12, r11, #32
    bl load
    vcvtm.u32.f32 d1, d4
    bl show
    add r12, r11, #64
    bl load
    vcvtm.u32.f32 d1, d4
    bl show
    add r12, r11, #128
    bl load
    vcvtm.u32.f32 d1, d4
    bl show
    add r12, r11, #160
    bl load
    vcvtm.u32.f32 d1, d4
    bl show
    add r12, r11, #192
    bl load
    vcvtm.u32.f32 d1, d4
    bl show
    add r12, r11, #0
    bl load
    vcvtp.u32.f32 d1, d4
    bl show
    add r12, r11, #32
    bl load
    vcvtp.u32.f32 d1, d4
    bl show
    add r12, r11, #64
    bl load
    vcvtp.u32.f32 d1, d4
    bl show
    add r12, r11, #128
    bl load
    vcvtp.u32.f32 d1, d4
    bl show
    add r12, r11, #160
    bl load
    vcvtp.u32.f32 d1, d4
    bl show
    add r12, r11, #192
    bl load
    vcvtp.u32.f32 d1, d4
    bl show
    add r12, r11, #0
    bl load
    vcvt.u32.f32 d1, d4, #5
    bl show
    add r12, r11, #32
    bl load
    vcvt.u32.f32 d1, d4, #5
    bl show
    add r12, r11, #64
    bl load
    vcvt.u32.f32 d1, d4, #5
    bl show
    add r12, r11, #128
    bl load
    vcvt.u32.f32 d1, d4, #5
    bl show
    add r12, r11, #160
    bl load
    vcvt.u32.f32 d1, d4, #5
    bl show
    add r12, r11, #192
    bl load
    vcvt.u32.f32 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vcvt.f32.u32 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vcvt.f32.u32 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vcvt.f32.u32 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vcvt.f32.u32 d1, d4, #7
    bl show
    add r12, r10, #32
    bl load
    vcvt.f32.u32 d1, d4, #7
    bl show
    add r12, r10, #64
    bl load
    vcvt.f32.u32 d1, d4, #7
    bl show
    add r12, r10, #0
    bl load
    vshl.i8 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vshl.i8 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vshl.i8 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vsli.8 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vsli.8 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vsli.8 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vshl.i8 d1, d4, #3
    bl show
    add r12, r10, #32
    bl load
    vshl.i8 d1, d4, #3
    bl show
    add r12, r10, #64
    bl load
    vshl.i8 d1, d4, #3
    bl show
    add r12, r10, #0
    bl load
    vsli.8 d1, d4, #3
    bl show
    add r12, r10, #32
    bl load
    vsli.8 d1, d4, #3
    bl show
    add r12, r10, #64
    bl load
    vsli.8 d1, d4, #3
    bl show
    add r12, r10, #0
    bl load
    vshl.i8 d1, d4, #7
    bl show
    add r12, r10, #32
    bl load
    vshl.i8 d1, d4, #7
    bl show
    add r12, r10, #64
    bl load
    vshl.i8 d1, d4, #7
    bl show
    add r12, r10, #0
    bl load
    vsli.8 d1, d4, #7
    bl show
    add r12, r10, #32
    bl load
    vsli.8 d1, d4, #7
    bl show
    add r12, r10, #64
    bl load
    vsli.8 d1, d4, #7
    bl show
    add r12, r10, #0
    bl load
    vshr.s8 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.s8 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.s8 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.s8 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.s8 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.s8 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.s8 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.s8 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.s8 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.s8 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.s8 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.s8 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.u8 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.u8 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.u8 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.u8 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.u8 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.u8 d1, d4, #1
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #0
    bl load
    vsra.u8 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.u8 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.u8 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.u8 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.u8 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.u8 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vsri.8 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vsri.8 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vsri.8 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.s8 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.s8 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.s8 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.s8 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.s8 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.s8 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.s8 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.s8 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.s8 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.s8 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.s8 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.s8 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.u8 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.u8 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.u8 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.u8 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.u8 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.u8 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.u8 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.u8 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.u8 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.u8 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.u8 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.u8 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vsri.8 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vsri.8 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vsri.8 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.s8 d1, d4, #8
    bl show
    add r12, r10, #32
    bl load
    vshr.s8 d1, d4, #8
    bl show
    add r12, r10, #64
    bl load
    vshr.s8 d1, d4, #8
    bl show
    add r12, r10, #0
    bl load
    vrshr.s8 d1, d4, #8
    bl show
    add r12, r10, #32
    bl load
    vrshr.s8 d1, d4, #8
    bl show
    add r12, r10, #64
    bl load
    vrshr.s8 d1, d4, #8
    bl show
    add r12, r10, #0
    bl load
    vsra.s8 d1, d4, #8
    bl show
    add r12, r10, #32
    bl load
    vsra.s8 d1, d4, #8
    bl show
    add r12, r10, #64
    bl load
    vsra.s8 d1, d4, #8
    bl show
    add r12, r10, #0
    bl load
    vrsra.s8 d1, d4, #8
    bl show
    add r12, r10, #32
    bl load
    vrsra.s8 d1, d4, #8
    bl show
    add r12, r10, #64
    bl load
    vrsra.s8 d1, d4, #8
    bl show
    add r12, r10, #0
    bl load
    vshr.u8 d1, d4, #8
    bl show
    add r12, r10, #32
    bl load
    vshr.u8 d1, d4, #8
    bl show
    add r12, r10, #64
    bl load
    vshr.u8 d1, d4, #8
    bl show
    add r12, r10, #0
    bl load
    vrshr.u8 d1, d4, #8
    bl show
    add r12, r10, #32
    bl load
    vrshr.u8 d1, d4, #8
    bl show
    add r12, r10, #64
    bl load
    vrshr.u8 d1, d4, #8
    bl show
    add r12, r10, #0
    bl load
    vsra.u8 d1, d4, #8
    bl show
    add r12, r10, #32
    bl load
    vsra.u8 d1, d4, #8
    bl show
    add r12, r10, #64
    bl load
    vsra.u8 d1, d4, #8
    bl show
    add r12, r10, #0
    bl load
    vrsra.u8 d1, d4, #8
    bl show
    add r12, r10, #32
    bl load
    vrsra.u8 d1, d4, #8
    bl show
    add r12, r10, #64
    bl load
    vrsra.u8 d1, d4, #8
    bl show
    add r12, r10, #0
    bl load
    vsri.8 d1, d4, #8
    bl show
    add r12, r10, #32
    bl load
    vsri.8 d1, d4, #8
    bl show
    add r12, r10, #64
    bl load
    vsri.8 d1, d4, #8
    bl show
    add r12, r10, #0
    bl load
    vshl.i16 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vshl.i16 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vshl.i16 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vsli.16 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vsli.16 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vsli.16 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vshl.i16 d1, d4, #3
    bl show
    add r12, r10, #32
    bl load
    vshl.i16 d1, d4, #3
    bl show
    add r12, r10, #64
    bl load
    vshl.i16 d1, d4, #3
    bl show
    add r12, r10, #0
    bl load
    vsli.16 d1, d4, #3
    bl show
    add r12, r10, #32
    bl load
    vsli.16 d1, d4, #3
    bl show
    add r12, r10, #64
    bl load
    vsli.16 d1, d4, #3
    bl show
    add r12, r10, #0
    bl load
    vshl.i16 d1, d4, #15
    bl show
    add r12, r10, #32
    bl load
    vshl.i16 d1, d4, #15
    bl show
    add r12, r10, #64
    bl load
    vshl.i16 d1, d4, #15
    bl show
    add r12, r10, #0
    bl load
    vsli.16 d1, d4, #15
    bl show
    add r12, r10, #32
    bl load
    vsli.16 d1, d4, #15
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #64
    bl load
    vsli.16 d1, d4, #15
    bl show
    add r12, r10, #0
    bl load
    vshr.s16 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.s16 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.s16 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.s16 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.s16 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.s16 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.s16 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.s16 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.s16 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.s16 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.s16 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.s16 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.u16 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.u16 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.u16 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.u16 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.u16 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.u16 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.u16 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.u16 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.u16 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.u16 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.u16 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.u16 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vsri.16 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vsri.16 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vsri.16 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.s16 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.s16 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.s16 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.s16 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.s16 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.s16 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.s16 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.s16 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.s16 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.s16 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.s16 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.s16 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.u16 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.u16 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.u16 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.u16 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.u16 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.u16 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.u16 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.u16 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.u16 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.u16 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.u16 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.u16 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vsri.16 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vsri.16 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vsri.16 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.s16 d1, d4, #16
    bl show
    add r12, r10, #32
    bl load
    vshr.s16 d1, d4, #16
    bl show
    add r12, r10, #64
    bl load
    vshr.s16 d1, d4, #16
    bl show
    add r12, r10, #0
    bl load
    vrshr.s16 d1, d4, #16
    bl show
    add r12, r10, #32
    bl load
    vrshr.s16 d1, d4, #16
    bl show
    add r12, r10, #64
    bl load
    vrshr.s16 d1, d4, #16
    bl show
    add r12, r10, #0
    bl load
    vsra.s16 d1, d4, #16
    bl show
    add r12, r10, #32
    bl load
    vsra.s16 d1, d4, #16
    bl show
    add r12, r10, #64
    bl load
    vsra.s16 d1, d4, #16
    bl show
    add r12, r10, #0
    bl load
    vrsra.s16 d1, d4, #16
    bl show
    add r12, r10, #32
    bl load
    vrsra.s16 d1, d4, #16
    bl show
    add r12, r10, #64
    bl load
    vrsra.s16 d1, d4, #16
    bl show
    add r12, r10, #0
    bl load
    vshr.u16 d1, d4, #16
    bl show
    add r12, r10, #32
    bl load
    vshr.u16 d1, d4, #16
    bl show
    add r12, r10, #64
    bl load
    vshr.u16 d1, d4, #16
    bl show
    add r12, r10, #0
    bl load
    vrshr.u16 d1, d4, #16
    bl show
    add r12, r10, #32
    bl load
    vrshr.u16 d1, d4, #16
    bl show
    add r12, r10, #64
    bl load
    vrshr.u16 d1, d4, #16
    bl show
    add r12, r10, #0
    bl load
    vsra.u16 d1, d4, #16
    bl show
    add r12, r10, #32
    bl load
    vsra.u16 d1, d4, #16
    bl show
    add r12, r10, #64
    bl load
    vsra.u16 d1, d4, #16
    bl show
    add r12, r10, #0
    bl load
    vrsra.u16 d1, d4, #16
    bl show
    add r12, r10, #32
    bl load
    vrsra.u16 d1, d4, #16
    bl show
    add r12, r10, #64
    bl load
    vrsra.u16 d1, d4, #16
    bl show
    add r12, r10, #0
    bl load
    vsri.16 d1, d4, #16
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #32
    bl load
    vsri.16 d1, d4, #16
    bl show
    add r12, r10, #64
    bl load
    vsri.16 d1, d4, #16
    bl show
    add r12, r10, #0
    bl load
    vshl.i32 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vshl.i32 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vshl.i32 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vsli.32 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vsli.32 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vsli.32 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vshl.i32 d1, d4, #3
    bl show
    add r12, r10, #32
    bl load
    vshl.i32 d1, d4, #3
    bl show
    add r12, r10, #64
    bl load
    vshl.i32 d1, d4, #3
    bl show
    add r12, r10, #0
    bl load
    vsli.32 d1, d4, #3
    bl show
    add r12, r10, #32
    bl load
    vsli.32 d1, d4, #3
    bl show
    add r12, r10, #64
    bl load
    vsli.32 d1, d4, #3
    bl show
    add r12, r10, #0
    bl load
    vshl.i32 d1, d4, #31
    bl show
    add r12, r10, #32
    bl load
    vshl.i32 d1, d4, #31
    bl show
    add r12, r10, #64
    bl load
    vshl.i32 d1, d4, #31
    bl show
    add r12, r10, #0
    bl load
    vsli.32 d1, d4, #31
    bl show
    add r12, r10, #32
    bl load
    vsli.32 d1, d4, #31
    bl show
    add r12, r10, #64
    bl load
    vsli.32 d1, d4, #31
    bl show
    add r12, r10, #0
    bl load
    vshr.s32 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.s32 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.s32 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.s32 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.s32 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.s32 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.s32 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.s32 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.s32 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.s32 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.s32 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.s32 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.u32 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.u32 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.u32 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.u32 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.u32 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.u32 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.u32 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.u32 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.u32 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.u32 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.u32 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.u32 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vsri.32 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vsri.32 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vsri.32 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.s32 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.s32 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.s32 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.s32 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.s32 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.s32 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.s32 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.s32 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.s32 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.s32 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.s32 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.s32 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.u32 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.u32 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.u32 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.u32 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.u32 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.u32 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.u32 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.u32 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.u32 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.u32 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.u32 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.u32 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vsri.32 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vsri.32 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vsri.32 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.s32 d1, d4, #32
    bl show
    add r12, r10, #32
    bl load
    vshr.s32 d1, d4, #32
    bl show
    add r12, r10, #64
    bl load
    vshr.s32 d1, d4, #32
    bl show
    add r12, r10, #0
    bl load
    vrshr.s32 d1, d4, #32
    bl show
    add r12, r10, #32
    bl load
    vrshr.s32 d1, d4, #32
    bl show
    add r12, r10, #64
    bl load
    vrshr.s32 d1, d4, #32
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #0
    bl load
    vsra.s32 d1, d4, #32
    bl show
    add r12, r10, #32
    bl load
    vsra.s32 d1, d4, #32
    bl show
    add r12, r10, #64
    bl load
    vsra.s32 d1, d4, #32
    bl show
    add r12, r10, #0
    bl load
    vrsra.s32 d1, d4, #32
    bl show
    add r12, r10, #32
    bl load
    vrsra.s32 d1, d4, #32
    bl show
    add r12, r10, #64
    bl load
    vrsra.s32 d1, d4, #32
    bl show
    add r12, r10, #0
    bl load
    vshr.u32 d1, d4, #32
    bl show
    add r12, r10, #32
    bl load
    vshr.u32 d1, d4, #32
    bl show
    add r12, r10, #64
    bl load
    vshr.u32 d1, d4, #32
    bl show
    add r12, r10, #0
    bl load
    vrshr.u32 d1, d4, #32
    bl show
    add r12, r10, #32
    bl load
    vrshr.u32 d1, d4, #32
    bl show
    add r12, r10, #64
    bl load
    vrshr.u32 d1, d4, #32
    bl show
    add r12, r10, #0
    bl load
    vsra.u32 d1, d4, #32
    bl show
    add r12, r10, #32
    bl load
    vsra.u32 d1, d4, #32
    bl show
    add r12, r10, #64
    bl load
    vsra.u32 d1, d4, #32
    bl show
    add r12, r10, #0
    bl load
    vrsra.u32 d1, d4, #32
    bl show
    add r12, r10, #32
    bl load
    vrsra.u32 d1, d4, #32
    bl show
    add r12, r10, #64
    bl load
    vrsra.u32 d1, d4, #32
    bl show
    add r12, r10, #0
    bl load
    vsri.32 d1, d4, #32
    bl show
    add r12, r10, #32
    bl load
    vsri.32 d1, d4, #32
    bl show
    add r12, r10, #64
    bl load
    vsri.32 d1, d4, #32
    bl show
    add r12, r10, #0
    bl load
    vshl.i64 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vshl.i64 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vshl.i64 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vsli.64 d1, d4, #0
    bl show
    add r12, r10, #32
    bl load
    vsli.64 d1, d4, #0
    bl show
    add r12, r10, #64
    bl load
    vsli.64 d1, d4, #0
    bl show
    add r12, r10, #0
    bl load
    vshl.i64 d1, d4, #3
    bl show
    add r12, r10, #32
    bl load
    vshl.i64 d1, d4, #3
    bl show
    add r12, r10, #64
    bl load
    vshl.i64 d1, d4, #3
    bl show
    add r12, r10, #0
    bl load
    vsli.64 d1, d4, #3
    bl show
    add r12, r10, #32
    bl load
    vsli.64 d1, d4, #3
    bl show
    add r12, r10, #64
    bl load
    vsli.64 d1, d4, #3
    bl show
    add r12, r10, #0
    bl load
    vshl.i64 d1, d4, #63
    bl show
    add r12, r10, #32
    bl load
    vshl.i64 d1, d4, #63
    bl show
    add r12, r10, #64
    bl load
    vshl.i64 d1, d4, #63
    bl show
    add r12, r10, #0
    bl load
    vsli.64 d1, d4, #63
    bl show
    add r12, r10, #32
    bl load
    vsli.64 d1, d4, #63
    bl show
    add r12, r10, #64
    bl load
    vsli.64 d1, d4, #63
    bl show
    add r12, r10, #0
    bl load
    vshr.s64 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.s64 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.s64 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.s64 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.s64 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.s64 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.s64 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.s64 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.s64 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.s64 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.s64 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.s64 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.u64 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.u64 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.u64 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.u64 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.u64 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.u64 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.u64 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.u64 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.u64 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.u64 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.u64 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.u64 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vsri.64 d1, d4, #1
    bl show
    add r12, r10, #32
    bl load
    vsri.64 d1, d4, #1
    bl show
    add r12, r10, #64
    bl load
    vsri.64 d1, d4, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.s64 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.s64 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.s64 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.s64 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.s64 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.s64 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.s64 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.s64 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.s64 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.s64 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.s64 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.s64 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.u64 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.u64 d1, d4, #5
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #64
    bl load
    vshr.u64 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.u64 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.u64 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.u64 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.u64 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.u64 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.u64 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.u64 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.u64 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.u64 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vsri.64 d1, d4, #5
    bl show
    add r12, r10, #32
    bl load
    vsri.64 d1, d4, #5
    bl show
    add r12, r10, #64
    bl load
    vsri.64 d1, d4, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.s64 d1, d4, #64
    bl show
    add r12, r10, #32
    bl load
    vshr.s64 d1, d4, #64
    bl show
    add r12, r10, #64
    bl load
    vshr.s64 d1, d4, #64
    bl show
    add r12, r10, #0
    bl load
    vrshr.s64 d1, d4, #64
    bl show
    add r12, r10, #32
    bl load
    vrshr.s64 d1, d4, #64
    bl show
    add r12, r10, #64
    bl load
    vrshr.s64 d1, d4, #64
    bl show
    add r12, r10, #0
    bl load
    vsra.s64 d1, d4, #64
    bl show
    add r12, r10, #32
    bl load
    vsra.s64 d1, d4, #64
    bl show
    add r12, r10, #64
    bl load
    vsra.s64 d1, d4, #64
    bl show
    add r12, r10, #0
    bl load
    vrsra.s64 d1, d4, #64
    bl show
    add r12, r10, #32
    bl load
    vrsra.s64 d1, d4, #64
    bl show
    add r12, r10, #64
    bl load
    vrsra.s64 d1, d4, #64
    bl show
    add r12, r10, #0
    bl load
    vshr.u64 d1, d4, #64
    bl show
    add r12, r10, #32
    bl load
    vshr.u64 d1, d4, #64
    bl show
    add r12, r10, #64
    bl load
    vshr.u64 d1, d4, #64
    bl show
    add r12, r10, #0
    bl load
    vrshr.u64 d1, d4, #64
    bl show
    add r12, r10, #32
    bl load
    vrshr.u64 d1, d4, #64
    bl show
    add r12, r10, #64
    bl load
    vrshr.u64 d1, d4, #64
    bl show
    add r12, r10, #0
    bl load
    vsra.u64 d1, d4, #64
    bl show
    add r12, r10, #32
    bl load
    vsra.u64 d1, d4, #64
    bl show
    add r12, r10, #64
    bl load
    vsra.u64 d1, d4, #64
    bl show
    add r12, r10, #0
    bl load
    vrsra.u64 d1, d4, #64
    bl show
    add r12, r10, #32
    bl load
    vrsra.u64 d1, d4, #64
    bl show
    add r12, r10, #64
    bl load
    vrsra.u64 d1, d4, #64
    bl show
    add r12, r10, #0
    bl load
    vsri.64 d1, d4, #64
    bl show
    add r12, r10, #32
    bl load
    vsri.64 d1, d4, #64
    bl show
    add r12, r10, #64
    bl load
    vsri.64 d1, d4, #64
    bl show
    add r12, r10, #0
    bl load
    vtrn.8 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vtrn.8 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vtrn.8 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vzip.8 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vzip.8 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vzip.8 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vuzp.8 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vuzp.8 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vuzp.8 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vtrn.16 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vtrn.16 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vtrn.16 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vzip.16 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vzip.16 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vzip.16 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vuzp.16 d1, d4
    bl show
    add r12, r10, #32
    bl load
    vuzp.16 d1, d4
    bl show
    add r12, r10, #64
    bl load
    vuzp.16 d1, d4
    bl show
    add r12, r10, #0
    bl load
    vtrn.32 d1, d3
    bl show
    add r12, r10, #32
    bl load
    vtrn.32 d1, d3
    bl show
    add r12, r10, #64
    bl load
    vtrn.32 d1, d3
    bl show
    add r12, r10, #0
    bl load
    vswp d1, d4
    bl show
    add r12, r10, #32
    bl load
    vswp d1, d4
    bl show
    add r12, r10, #64
    bl load
    vswp d1, d4
    bl show
    add r12, r10, #0
    bl load
    vdup.8 d1, r4
    bl show
    add r12, r10, #32
    bl load
    vdup.8 d1, r4
    bl show
    add r12, r10, #64
    bl load
    vdup.8 d1, r4
    bl show
    add r12, r10, #0
    bl load
    vdup.8 d1, d3[7]
    bl show
    add r12, r10, #32
    bl load
    vdup.8 d1, d3[7]
    bl show
    add r12, r10, #64
    bl load
    vdup.8 d1, d3[7]
    bl show
    add r12, r10, #0
    bl load
    vdup.16 d1, r4
    bl show
    add r12, r10, #32
    bl load
    vdup.16 d1, r4
    bl show
    add r12, r10, #64
    bl load
    vdup.16 d1, r4
    bl show
    add r12, r10, #0
    bl load
    vdup.16 d1, d3[3]
    bl show
    add r12, r10, #32
    bl load
    vdup.16 d1, d3[3]
    bl show
    add r12, r10, #64
    bl load
    vdup.16 d1, d3[3]
    bl show
    add r12, r10, #0
    bl load
    vdup.32 d1, r4
    bl show
    add r12, r10, #32
    bl load
    vdup.32 d1, r4
    bl show
    add r12, r10, #64
    bl load
    vdup.32 d1, r4
    bl show
    add r12, r10, #0
    bl load
    vdup.32 d1, d3[1]
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #32
    bl load
    vdup.32 d1, d3[1]
    bl show
    add r12, r10, #64
    bl load
    vdup.32 d1, d3[1]
    bl show
    add r12, r10, #0
    bl load
    vabs.s8 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vabs.s8 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vabs.s8 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vneg.s8 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vneg.s8 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vneg.s8 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vcls.s8 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vcls.s8 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vcls.s8 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vclz.i8 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vclz.i8 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vclz.i8 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vabs.s16 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vabs.s16 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vabs.s16 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vneg.s16 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vneg.s16 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vneg.s16 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vcls.s16 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vcls.s16 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vcls.s16 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vclz.i16 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vclz.i16 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vclz.i16 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vabs.s32 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vabs.s32 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vabs.s32 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vneg.s32 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vneg.s32 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vneg.s32 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vcls.s32 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vcls.s32 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vcls.s32 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vclz.i32 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vclz.i32 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vclz.i32 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vcnt.8 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vcnt.8 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vcnt.8 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vmvn q1, q1
    bl show
    add r12, r10, #32
    bl load
    vmvn q1, q1
    bl show
    add r12, r10, #64
    bl load
    vmvn q1, q1
    bl show
    add r12, r10, #0
    bl load
    vrev16.8 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vrev16.8 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vrev16.8 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vrev32.8 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vrev32.8 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vrev32.8 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vrev32.16 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vrev32.16 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vrev32.16 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vrev64.8 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vrev64.8 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vrev64.8 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vrev64.16 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vrev64.16 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vrev64.16 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vrev64.32 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vrev64.32 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vrev64.32 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vpaddl.s8 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vpaddl.s8 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vpaddl.s8 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vpadal.s8 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vpadal.s8 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vpadal.s8 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vpaddl.s16 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vpaddl.s16 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vpaddl.s16 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vpadal.s16 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vpadal.s16 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vpadal.s16 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vpaddl.s32 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vpaddl.s32 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vpaddl.s32 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vpadal.s32 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vpadal.s32 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vpadal.s32 q1, q1
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #0
    bl load
    vpaddl.u8 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vpaddl.u8 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vpaddl.u8 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vpadal.u8 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vpadal.u8 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vpadal.u8 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vpaddl.u16 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vpaddl.u16 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vpaddl.u16 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vpadal.u16 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vpadal.u16 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vpadal.u16 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vpaddl.u32 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vpaddl.u32 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vpaddl.u32 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vpadal.u32 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vpadal.u32 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vpadal.u32 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vceq.i8 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vceq.i8 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vceq.i8 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vceq.i16 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vceq.i16 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vceq.i16 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vceq.i32 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vceq.i32 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vceq.i32 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vcgt.s8 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vcgt.s8 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vcgt.s8 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vcgt.s16 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vcgt.s16 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vcgt.s16 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vcgt.s32 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vcgt.s32 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vcgt.s32 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vcge.s8 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vcge.s8 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vcge.s8 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vcge.s16 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vcge.s16 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vcge.s16 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vcge.s32 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vcge.s32 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vcge.s32 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vclt.s8 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vclt.s8 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vclt.s8 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vclt.s16 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vclt.s16 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vclt.s16 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vclt.s32 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vclt.s32 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vclt.s32 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vcle.s8 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vcle.s8 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vcle.s8 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vcle.s16 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vcle.s16 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vcle.s16 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vcle.s32 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vcle.s32 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vcle.s32 q1, q1, #0
    bl show
    add r12, r11, #0
    bl load
    vceq.f32 q1, q1, #0
    bl show
    add r12, r11, #32
    bl load
    vceq.f32 q1, q1, #0
    bl show
    add r12, r11, #64
    bl load
    vceq.f32 q1, q1, #0
    bl show
    add r12, r11, #128
    bl load
    vceq.f32 q1, q1, #0
    bl show
    add r12, r11, #160
    bl load
    vceq.f32 q1, q1, #0
    bl show
    add r12, r11, #192
    bl load
    vceq.f32 q1, q1, #0
    bl show
    add r12, r11, #0
    bl load
    vcgt.f32 q1, q1, #0
    bl show
    add r12, r11, #32
    bl load
    vcgt.f32 q1, q1, #0
    bl show
    add r12, r11, #64
    bl load
    vcgt.f32 q1, q1, #0
    bl show
    add r12, r11, #128
    bl load
    vcgt.f32 q1, q1, #0
    bl show
    add r12, r11, #160
    bl load
    vcgt.f32 q1, q1, #0
    bl show
    add r12, r11, #192
    bl load
    vcgt.f32 q1, q1, #0
    bl show
    add r12, r11, #0
    bl load
    vcge.f32 q1, q1, #0
    bl show
    add r12, r11, #32
    bl load
    vcge.f32 q1, q1, #0
    bl show
    add r12, r11, #64
    bl load
    vcge.f32 q1, q1, #0
    bl show
    add r12, r11, #128
    bl load
    vcge.f32 q1, q1, #0
    bl show
    add r12, r11, #160
    bl load
    vcge.f32 q1, q1, #0
    bl show
    b 2f
    .ltorg
2:
    add r12, r11, #192
    bl load
    vcge.f32 q1, q1, #0
    bl show
    add r12, r11, #0
    bl load
    vclt.f32 q1, q1, #0
    bl show
    add r12, r11, #32
    bl load
    vclt.f32 q1, q1, #0
    bl show
    add r12, r11, #64
    bl load
    vclt.f32 q1, q1, #0
    bl show
    add r12, r11, #128
    bl load
    vclt.f32 q1, q1, #0
    bl show
    add r12, r11, #160
    bl load
    vclt.f32 q1, q1, #0
    bl show
    add r12, r11, #192
    bl load
    vclt.f32 q1, q1, #0
    bl show
    add r12, r11, #0
    bl load
    vcle.f32 q1, q1, #0
    bl show
    add r12, r11, #32
    bl load
    vcle.f32 q1, q1, #0
    bl show
    add r12, r11, #64
    bl load
    vcle.f32 q1, q1, #0
    bl show
    add r12, r11, #128
    bl load
    vcle.f32 q1, q1, #0
    bl show
    add r12, r11, #160
    bl load
    vcle.f32 q1, q1, #0
    bl show
    add r12, r11, #192
    bl load
    vcle.f32 q1, q1, #0
    bl show
    add r12, r11, #0
    bl load
    vabs.f32 q1, q1
    bl show
    add r12, r11, #32
    bl load
    vabs.f32 q1, q1
    bl show
    add r12, r11, #64
    bl load
    vabs.f32 q1, q1
    bl show
    add r12, r11, #128
    bl load
    vabs.f32 q1, q1
    bl show
    add r12, r11, #160
    bl load
    vabs.f32 q1, q1
    bl show
    add r12, r11, #192
    bl load
    vabs.f32 q1, q1
    bl show
    add r12, r11, #0
    bl load
    vneg.f32 q1, q1
    bl show
    add r12, r11, #32
    bl load
    vneg.f32 q1, q1
    bl show
    add r12, r11, #64
    bl load
    vneg.f32 q1, q1
    bl show
    add r12, r11, #128
    bl load
    vneg.f32 q1, q1
    bl show
    add r12, r11, #160
    bl load
    vneg.f32 q1, q1
    bl show
    add r12, r11, #192
    bl load
    vneg.f32 q1, q1
    bl show
    add r12, r11, #0
    bl load
    vrintn.f32 q1, q1
    bl show
    add r12, r11, #32
    bl load
    vrintn.f32 q1, q1
    bl show
    add r12, r11, #64
    bl load
    vrintn.f32 q1, q1
    bl show
    add r12, r11, #128
    bl load
    vrintn.f32 q1, q1
    bl show
    add r12, r11, #160
    bl load
    vrintn.f32 q1, q1
    bl show
    add r12, r11, #192
    bl load
    vrintn.f32 q1, q1
    bl show
    add r12, r11, #0
    bl load
    vrinta.f32 q1, q1
    bl show
    add r12, r11, #32
    bl load
    vrinta.f32 q1, q1
    bl show
    add r12, r11, #64
    bl load
    vrinta.f32 q1, q1
    bl show
    add r12, r11, #128
    bl load
    vrinta.f32 q1, q1
    bl show
    add r12, r11, #160
    bl load
    vrinta.f32 q1, q1
    bl show
    add r12, r11, #192
    bl load
    vrinta.f32 q1, q1
    bl show
    add r12, r11, #0
    bl load
    vrintm.f32 q1, q1
    bl show
    add r12, r11, #32
    bl load
    vrintm.f32 q1, q1
    bl show
    add r12, r11, #64
    bl load
    vrintm.f32 q1, q1
    bl show
    add r12, r11, #128
    bl load
    vrintm.f32 q1, q1
    bl show
    add r12, r11, #160
    bl load
    vrintm.f32 q1, q1
    bl show
    add r12, r11, #192
    bl load
    vrintm.f32 q1, q1
    bl show
    add r12, r11, #0
    bl load
    vrintp.f32 q1, q1
    bl show
    add r12, r11, #32
    bl load
    vrintp.f32 q1, q1
    bl show
    add r12, r11, #64
    bl load
    vrintp.f32 q1, q1
    bl show
    add r12, r11, #128
    bl load
    vrintp.f32 q1, q1
    bl show
    add r12, r11, #160
    bl load
    vrintp.f32 q1, q1
    bl show
    add r12, r11, #192
    bl load
    vrintp.f32 q1, q1
    bl show
    add r12, r11, #0
    bl load
    vrintz.f32 q1, q1
    bl show
    add r12, r11, #32
    bl load
    vrintz.f32 q1, q1
    bl show
    add r12, r11, #64
    bl load
    vrintz.f32 q1, q1
    bl show
    add r12, r11, #128
    bl load
    vrintz.f32 q1, q1
    bl show
    add r12, r11, #160
    bl load
    vrintz.f32 q1, q1
    bl show
    add r12, r11, #192
    bl load
    vrintz.f32 q1, q1
    bl show
    add r12, r11, #0
    bl load
    vrintx.f32 q1, q1
    bl show
    add r12, r11, #32
    bl load
    vrintx.f32 q1, q1
    bl show
    add r12, r11, #64
    bl load
    vrintx.f32 q1, q1
    bl show
    add r12, r11, #128
    bl load
    vrintx.f32 q1, q1
    bl show
    add r12, r11, #160
    bl load
    vrintx.f32 q1, q1
    bl show
    add r12, r11, #192
    bl load
    vrintx.f32 q1, q1
    bl show
    add r12, r11, #0
    bl load
    vcvt.s32.f32 q1, q1
    bl show
    add r12, r11, #32
    bl load
    vcvt.s32.f32 q1, q1
    bl show
    add r12, r11, #64
    bl load
    vcvt.s32.f32 q1, q1
    bl show
    add r12, r11, #128
    bl load
    vcvt.s32.f32 q1, q1
    bl show
    add r12, r11, #160
    bl load
    vcvt.s32.f32 q1, q1
    bl show
    add r12, r11, #192
    bl load
    vcvt.s32.f32 q1, q1
    bl show
    add r12, r11, #0
    bl load
    vcvta.s32.f32 q1, q1
    bl show
    add r12, r11, #32
    bl load
    vcvta.s32.f32 q1, q1
    bl show
    add r12, r11, #64
    bl load
    vcvta.s32.f32 q1, q1
    bl show
    add r12, r11, #128
    bl load
    vcvta.s32.f32 q1, q1
    bl show
    add r12, r11, #160
    bl load
    vcvta.s32.f32 q1, q1
    bl show
    add r12, r11, #192
    bl load
    vcvta.s32.f32 q1, q1
    bl show
    add r12, r11, #0
    bl load
    vcvtn.s32.f32 q1, q1
    bl show
    add r12, r11, #32
    bl load
    vcvtn.s32.f32 q1, q1
    bl show
    add r12, r11, #64
    bl load
    vcvtn.s32.f32 q1, q1
    bl show
    add r12, r11, #128
    bl load
    vcvtn.s32.f32 q1, q1
    bl show
    add r12, r11, #160
    bl load
    vcvtn.s32.f32 q1, q1
    bl show
    add r12, r11, #192
    bl load
    vcvtn.s32.f32 q1, q1
    bl show
    add r12, r11, #0
    bl load
    vcvtm.s32.f32 q1, q1
    bl show
    b 2f
    .ltorg
2:
    add r12, r11, #32
    bl load
    vcvtm.s32.f32 q1, q1
    bl show
    add r12, r11, #64
    bl load
    vcvtm.s32.f32 q1, q1
    bl show
    add r12, r11, #128
    bl load
    vcvtm.s32.f32 q1, q1
    bl show
    add r12, r11, #160
    bl load
    vcvtm.s32.f32 q1, q1
    bl show
    add r12, r11, #192
    bl load
    vcvtm.s32.f32 q1, q1
    bl show
    add r12, r11, #0
    bl load
    vcvtp.s32.f32 q1, q1
    bl show
    add r12, r11, #32
    bl load
    vcvtp.s32.f32 q1, q1
    bl show
    add r12, r11, #64
    bl load
    vcvtp.s32.f32 q1, q1
    bl show
    add r12, r11, #128
    bl load
    vcvtp.s32.f32 q1, q1
    bl show
    add r12, r11, #160
    bl load
    vcvtp.s32.f32 q1, q1
    bl show
    add r12, r11, #192
    bl load
    vcvtp.s32.f32 q1, q1
    bl show
    add r12, r11, #0
    bl load
    vcvt.s32.f32 q1, q1, #5
    bl show
    add r12, r11, #32
    bl load
    vcvt.s32.f32 q1, q1, #5
    bl show
    add r12, r11, #64
    bl load
    vcvt.s32.f32 q1, q1, #5
    bl show
    add r12, r11, #128
    bl load
    vcvt.s32.f32 q1, q1, #5
    bl show
    add r12, r11, #160
    bl load
    vcvt.s32.f32 q1, q1, #5
    bl show
    add r12, r11, #192
    bl load
    vcvt.s32.f32 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vcvt.f32.s32 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vcvt.f32.s32 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vcvt.f32.s32 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vcvt.f32.s32 q1, q1, #7
    bl show
    add r12, r10, #32
    bl load
    vcvt.f32.s32 q1, q1, #7
    bl show
    add r12, r10, #64
    bl load
    vcvt.f32.s32 q1, q1, #7
    bl show
    add r12, r11, #0
    bl load
    vcvt.u32.f32 q1, q1
    bl show
    add r12, r11, #32
    bl load
    vcvt.u32.f32 q1, q1
    bl show
    add r12, r11, #64
    bl load
    vcvt.u32.f32 q1, q1
    bl show
    add r12, r11, #128
    bl load
    vcvt.u32.f32 q1, q1
    bl show
    add r12, r11, #160
    bl load
    vcvt.u32.f32 q1, q1
    bl show
    add r12, r11, #192
    bl load
    vcvt.u32.f32 q1, q1
    bl show
    add r12, r11, #0
    bl load
    vcvta.u32.f32 q1, q1
    bl show
    add r12, r11, #32
    bl load
    vcvta.u32.f32 q1, q1
    bl show
    add r12, r11, #64
    bl load
    vcvta.u32.f32 q1, q1
    bl show
    add r12, r11, #128
    bl load
    vcvta.u32.f32 q1, q1
    bl show
    add r12, r11, #160
    bl load
    vcvta.u32.f32 q1, q1
    bl show
    add r12, r11, #192
    bl load
    vcvta.u32.f32 q1, q1
    bl show
    add r12, r11, #0
    bl load
    vcvtn.u32.f32 q1, q1
    bl show
    add r12, r11, #32
    bl load
    vcvtn.u32.f32 q1, q1
    bl show
    add r12, r11, #64
    bl load
    vcvtn.u32.f32 q1, q1
    bl show
    add r12, r11, #128
    bl load
    vcvtn.u32.f32 q1, q1
    bl show
    add r12, r11, #160
    bl load
    vcvtn.u32.f32 q1, q1
    bl show
    add r12, r11, #192
    bl load
    vcvtn.u32.f32 q1, q1
    bl show
    add r12, r11, #0
    bl load
    vcvtm.u32.f32 q1, q1
    bl show
    add r12, r11, #32
    bl load
    vcvtm.u32.f32 q1, q1
    bl show
    add r12, r11, #64
    bl load
    vcvtm.u32.f32 q1, q1
    bl show
    add r12, r11, #128
    bl load
    vcvtm.u32.f32 q1, q1
    bl show
    add r12, r11, #160
    bl load
    vcvtm.u32.f32 q1, q1
    bl show
    add r12, r11, #192
    bl load
    vcvtm.u32.f32 q1, q1
    bl show
    add r12, r11, #0
    bl load
    vcvtp.u32.f32 q1, q1
    bl show
    add r12, r11, #32
    bl load
    vcvtp.u32.f32 q1, q1
    bl show
    add r12, r11, #64
    bl load
    vcvtp.u32.f32 q1, q1
    bl show
    add r12, r11, #128
    bl load
    vcvtp.u32.f32 q1, q1
    bl show
    add r12, r11, #160
    bl load
    vcvtp.u32.f32 q1, q1
    bl show
    add r12, r11, #192
    bl load
    vcvtp.u32.f32 q1, q1
    bl show
    add r12, r11, #0
    bl load
    vcvt.u32.f32 q1, q1, #5
    bl show
    add r12, r11, #32
    bl load
    vcvt.u32.f32 q1, q1, #5
    bl show
    add r12, r11, #64
    bl load
    vcvt.u32.f32 q1, q1, #5
    bl show
    add r12, r11, #128
    bl load
    vcvt.u32.f32 q1, q1, #5
    bl show
    add r12, r11, #160
    bl load
    vcvt.u32.f32 q1, q1, #5
    bl show
    add r12, r11, #192
    bl load
    vcvt.u32.f32 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vcvt.f32.u32 q1, q1
    bl show
    add r12, r10, #32
    bl load
    vcvt.f32.u32 q1, q1
    bl show
    add r12, r10, #64
    bl load
    vcvt.f32.u32 q1, q1
    bl show
    add r12, r10, #0
    bl load
    vcvt.f32.u32 q1, q1, #7
    bl show
    add r12, r10, #32
    bl load
    vcvt.f32.u32 q1, q1, #7
    bl show
    add r12, r10, #64
    bl load
    vcvt.f32.u32 q1, q1, #7
    bl show
    add r12, r10, #0
    bl load
    vshl.i8 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vshl.i8 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vshl.i8 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vsli.8 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vsli.8 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vsli.8 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vshl.i8 q1, q1, #3
    bl show
    add r12, r10, #32
    bl load
    vshl.i8 q1, q1, #3
    bl show
    add r12, r10, #64
    bl load
    vshl.i8 q1, q1, #3
    bl show
    add r12, r10, #0
    bl load
    vsli.8 q1, q1, #3
    bl show
    add r12, r10, #32
    bl load
    vsli.8 q1, q1, #3
    bl show
    add r12, r10, #64
    bl load
    vsli.8 q1, q1, #3
    bl show
    add r12, r10, #0
    bl load
    vshl.i8 q1, q1, #7
    bl show
    add r12, r10, #32
    bl load
    vshl.i8 q1, q1, #7
    bl show
    add r12, r10, #64
    bl load
    vshl.i8 q1, q1, #7
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #0
    bl load
    vsli.8 q1, q1, #7
    bl show
    add r12, r10, #32
    bl load
    vsli.8 q1, q1, #7
    bl show
    add r12, r10, #64
    bl load
    vsli.8 q1, q1, #7
    bl show
    add r12, r10, #0
    bl load
    vshr.s8 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.s8 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.s8 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.s8 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.s8 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.s8 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.s8 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.s8 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.s8 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.s8 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.s8 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.s8 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.u8 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.u8 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.u8 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.u8 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.u8 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.u8 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.u8 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.u8 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.u8 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.u8 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.u8 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.u8 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsri.8 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsri.8 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsri.8 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.s8 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.s8 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.s8 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.s8 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.s8 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.s8 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.s8 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.s8 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.s8 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.s8 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.s8 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.s8 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.u8 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.u8 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.u8 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.u8 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.u8 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.u8 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.u8 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.u8 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.u8 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.u8 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.u8 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.u8 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsri.8 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsri.8 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsri.8 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.s8 q1, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vshr.s8 q1, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vshr.s8 q1, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vrshr.s8 q1, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vrshr.s8 q1, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vrshr.s8 q1, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vsra.s8 q1, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vsra.s8 q1, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vsra.s8 q1, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vrsra.s8 q1, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vrsra.s8 q1, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vrsra.s8 q1, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vshr.u8 q1, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vshr.u8 q1, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vshr.u8 q1, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vrshr.u8 q1, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vrshr.u8 q1, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vrshr.u8 q1, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vsra.u8 q1, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vsra.u8 q1, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vsra.u8 q1, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vrsra.u8 q1, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vrsra.u8 q1, q1, #8
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #64
    bl load
    vrsra.u8 q1, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vsri.8 q1, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vsri.8 q1, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vsri.8 q1, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vshl.i16 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vshl.i16 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vshl.i16 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vsli.16 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vsli.16 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vsli.16 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vshl.i16 q1, q1, #3
    bl show
    add r12, r10, #32
    bl load
    vshl.i16 q1, q1, #3
    bl show
    add r12, r10, #64
    bl load
    vshl.i16 q1, q1, #3
    bl show
    add r12, r10, #0
    bl load
    vsli.16 q1, q1, #3
    bl show
    add r12, r10, #32
    bl load
    vsli.16 q1, q1, #3
    bl show
    add r12, r10, #64
    bl load
    vsli.16 q1, q1, #3
    bl show
    add r12, r10, #0
    bl load
    vshl.i16 q1, q1, #15
    bl show
    add r12, r10, #32
    bl load
    vshl.i16 q1, q1, #15
    bl show
    add r12, r10, #64
    bl load
    vshl.i16 q1, q1, #15
    bl show
    add r12, r10, #0
    bl load
    vsli.16 q1, q1, #15
    bl show
    add r12, r10, #32
    bl load
    vsli.16 q1, q1, #15
    bl show
    add r12, r10, #64
    bl load
    vsli.16 q1, q1, #15
    bl show
    add r12, r10, #0
    bl load
    vshr.s16 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.s16 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.s16 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.s16 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.s16 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.s16 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.s16 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.s16 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.s16 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.s16 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.s16 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.s16 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.u16 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.u16 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.u16 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.u16 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.u16 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.u16 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.u16 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.u16 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.u16 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.u16 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.u16 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.u16 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsri.16 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsri.16 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsri.16 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.s16 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.s16 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.s16 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.s16 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.s16 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.s16 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.s16 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.s16 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.s16 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.s16 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.s16 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.s16 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.u16 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.u16 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.u16 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.u16 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.u16 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.u16 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.u16 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.u16 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.u16 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.u16 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.u16 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.u16 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsri.16 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsri.16 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsri.16 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.s16 q1, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vshr.s16 q1, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vshr.s16 q1, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vrshr.s16 q1, q1, #16
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #32
    bl load
    vrshr.s16 q1, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vrshr.s16 q1, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vsra.s16 q1, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vsra.s16 q1, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vsra.s16 q1, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vrsra.s16 q1, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vrsra.s16 q1, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vrsra.s16 q1, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vshr.u16 q1, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vshr.u16 q1, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vshr.u16 q1, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vrshr.u16 q1, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vrshr.u16 q1, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vrshr.u16 q1, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vsra.u16 q1, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vsra.u16 q1, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vsra.u16 q1, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vrsra.u16 q1, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vrsra.u16 q1, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vrsra.u16 q1, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vsri.16 q1, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vsri.16 q1, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vsri.16 q1, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vshl.i32 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vshl.i32 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vshl.i32 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vsli.32 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vsli.32 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vsli.32 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vshl.i32 q1, q1, #3
    bl show
    add r12, r10, #32
    bl load
    vshl.i32 q1, q1, #3
    bl show
    add r12, r10, #64
    bl load
    vshl.i32 q1, q1, #3
    bl show
    add r12, r10, #0
    bl load
    vsli.32 q1, q1, #3
    bl show
    add r12, r10, #32
    bl load
    vsli.32 q1, q1, #3
    bl show
    add r12, r10, #64
    bl load
    vsli.32 q1, q1, #3
    bl show
    add r12, r10, #0
    bl load
    vshl.i32 q1, q1, #31
    bl show
    add r12, r10, #32
    bl load
    vshl.i32 q1, q1, #31
    bl show
    add r12, r10, #64
    bl load
    vshl.i32 q1, q1, #31
    bl show
    add r12, r10, #0
    bl load
    vsli.32 q1, q1, #31
    bl show
    add r12, r10, #32
    bl load
    vsli.32 q1, q1, #31
    bl show
    add r12, r10, #64
    bl load
    vsli.32 q1, q1, #31
    bl show
    add r12, r10, #0
    bl load
    vshr.s32 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.s32 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.s32 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.s32 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.s32 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.s32 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.s32 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.s32 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.s32 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.s32 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.s32 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.s32 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.u32 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.u32 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.u32 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.u32 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.u32 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.u32 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.u32 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.u32 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.u32 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.u32 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.u32 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.u32 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsri.32 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsri.32 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsri.32 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.s32 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.s32 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.s32 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.s32 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.s32 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.s32 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.s32 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.s32 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.s32 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.s32 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.s32 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.s32 q1, q1, #5
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #0
    bl load
    vshr.u32 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.u32 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.u32 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.u32 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.u32 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.u32 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.u32 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.u32 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.u32 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.u32 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.u32 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.u32 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsri.32 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsri.32 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsri.32 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.s32 q1, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vshr.s32 q1, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vshr.s32 q1, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vrshr.s32 q1, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vrshr.s32 q1, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vrshr.s32 q1, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vsra.s32 q1, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vsra.s32 q1, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vsra.s32 q1, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vrsra.s32 q1, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vrsra.s32 q1, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vrsra.s32 q1, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vshr.u32 q1, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vshr.u32 q1, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vshr.u32 q1, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vrshr.u32 q1, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vrshr.u32 q1, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vrshr.u32 q1, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vsra.u32 q1, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vsra.u32 q1, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vsra.u32 q1, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vrsra.u32 q1, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vrsra.u32 q1, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vrsra.u32 q1, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vsri.32 q1, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vsri.32 q1, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vsri.32 q1, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vshl.i64 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vshl.i64 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vshl.i64 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vsli.64 q1, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vsli.64 q1, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vsli.64 q1, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vshl.i64 q1, q1, #3
    bl show
    add r12, r10, #32
    bl load
    vshl.i64 q1, q1, #3
    bl show
    add r12, r10, #64
    bl load
    vshl.i64 q1, q1, #3
    bl show
    add r12, r10, #0
    bl load
    vsli.64 q1, q1, #3
    bl show
    add r12, r10, #32
    bl load
    vsli.64 q1, q1, #3
    bl show
    add r12, r10, #64
    bl load
    vsli.64 q1, q1, #3
    bl show
    add r12, r10, #0
    bl load
    vshl.i64 q1, q1, #63
    bl show
    add r12, r10, #32
    bl load
    vshl.i64 q1, q1, #63
    bl show
    add r12, r10, #64
    bl load
    vshl.i64 q1, q1, #63
    bl show
    add r12, r10, #0
    bl load
    vsli.64 q1, q1, #63
    bl show
    add r12, r10, #32
    bl load
    vsli.64 q1, q1, #63
    bl show
    add r12, r10, #64
    bl load
    vsli.64 q1, q1, #63
    bl show
    add r12, r10, #0
    bl load
    vshr.s64 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.s64 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.s64 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.s64 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.s64 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.s64 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.s64 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.s64 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsra.s64 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.s64 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.s64 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.s64 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.u64 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vshr.u64 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vshr.u64 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrshr.u64 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrshr.u64 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrshr.u64 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsra.u64 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsra.u64 q1, q1, #1
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #64
    bl load
    vsra.u64 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrsra.u64 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrsra.u64 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrsra.u64 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vsri.64 q1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vsri.64 q1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vsri.64 q1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vshr.s64 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.s64 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.s64 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.s64 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.s64 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.s64 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.s64 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.s64 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.s64 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.s64 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.s64 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.s64 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.u64 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vshr.u64 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vshr.u64 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrshr.u64 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrshr.u64 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrshr.u64 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsra.u64 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsra.u64 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsra.u64 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vrsra.u64 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vrsra.u64 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vrsra.u64 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vsri.64 q1, q1, #5
    bl show
    add r12, r10, #32
    bl load
    vsri.64 q1, q1, #5
    bl show
    add r12, r10, #64
    bl load
    vsri.64 q1, q1, #5
    bl show
    add r12, r10, #0
    bl load
    vshr.s64 q1, q1, #64
    bl show
    add r12, r10, #32
    bl load
    vshr.s64 q1, q1, #64
    bl show
    add r12, r10, #64
    bl load
    vshr.s64 q1, q1, #64
    bl show
    add r12, r10, #0
    bl load
    vrshr.s64 q1, q1, #64
    bl show
    add r12, r10, #32
    bl load
    vrshr.s64 q1, q1, #64
    bl show
    add r12, r10, #64
    bl load
    vrshr.s64 q1, q1, #64
    bl show
    add r12, r10, #0
    bl load
    vsra.s64 q1, q1, #64
    bl show
    add r12, r10, #32
    bl load
    vsra.s64 q1, q1, #64
    bl show
    add r12, r10, #64
    bl load
    vsra.s64 q1, q1, #64
    bl show
    add r12, r10, #0
    bl load
    vrsra.s64 q1, q1, #64
    bl show
    add r12, r10, #32
    bl load
    vrsra.s64 q1, q1, #64
    bl show
    add r12, r10, #64
    bl load
    vrsra.s64 q1, q1, #64
    bl show
    add r12, r10, #0
    bl load
    vshr.u64 q1, q1, #64
    bl show
    add r12, r10, #32
    bl load
    vshr.u64 q1, q1, #64
    bl show
    add r12, r10, #64
    bl load
    vshr.u64 q1, q1, #64
    bl show
    add r12, r10, #0
    bl load
    vrshr.u64 q1, q1, #64
    bl show
    add r12, r10, #32
    bl load
    vrshr.u64 q1, q1, #64
    bl show
    add r12, r10, #64
    bl load
    vrshr.u64 q1, q1, #64
    bl show
    add r12, r10, #0
    bl load
    vsra.u64 q1, q1, #64
    bl show
    add r12, r10, #32
    bl load
    vsra.u64 q1, q1, #64
    bl show
    add r12, r10, #64
    bl load
    vsra.u64 q1, q1, #64
    bl show
    add r12, r10, #0
    bl load
    vrsra.u64 q1, q1, #64
    bl show
    add r12, r10, #32
    bl load
    vrsra.u64 q1, q1, #64
    bl show
    add r12, r10, #64
    bl load
    vrsra.u64 q1, q1, #64
    bl show
    add r12, r10, #0
    bl load
    vsri.64 q1, q1, #64
    bl show
    add r12, r10, #32
    bl load
    vsri.64 q1, q1, #64
    bl show
    add r12, r10, #64
    bl load
    vsri.64 q1, q1, #64
    bl show
    add r12, r10, #0
    bl load
    vtrn.8 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vtrn.8 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vtrn.8 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vzip.8 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vzip.8 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vzip.8 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vuzp.8 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vuzp.8 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vuzp.8 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vtrn.16 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vtrn.16 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vtrn.16 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vzip.16 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vzip.16 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vzip.16 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vuzp.16 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vuzp.16 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vuzp.16 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vtrn.32 q0, q1
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #32
    bl load
    vtrn.32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vtrn.32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vzip.32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vzip.32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vzip.32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vuzp.32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vuzp.32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vuzp.32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vswp q1, q1
    bl show
    add r12, r10, #32
    bl load
    vswp q1, q1
    bl show
    add r12, r10, #64
    bl load
    vswp q1, q1
    bl show
    add r12, r10, #0
    bl load
    vdup.8 q1, r4
    bl show
    add r12, r10, #32
    bl load
    vdup.8 q1, r4
    bl show
    add r12, r10, #64
    bl load
    vdup.8 q1, r4
    bl show
    add r12, r10, #0
    bl load
    vdup.8 q1, d3[7]
    bl show
    add r12, r10, #32
    bl load
    vdup.8 q1, d3[7]
    bl show
    add r12, r10, #64
    bl load
    vdup.8 q1, d3[7]
    bl show
    add r12, r10, #0
    bl load
    vdup.16 q1, r4
    bl show
    add r12, r10, #32
    bl load
    vdup.16 q1, r4
    bl show
    add r12, r10, #64
    bl load
    vdup.16 q1, r4
    bl show
    add r12, r10, #0
    bl load
    vdup.16 q1, d3[3]
    bl show
    add r12, r10, #32
    bl load
    vdup.16 q1, d3[3]
    bl show
    add r12, r10, #64
    bl load
    vdup.16 q1, d3[3]
    bl show
    add r12, r10, #0
    bl load
    vdup.32 q1, r4
    bl show
    add r12, r10, #32
    bl load
    vdup.32 q1, r4
    bl show
    add r12, r10, #64
    bl load
    vdup.32 q1, r4
    bl show
    add r12, r10, #0
    bl load
    vdup.32 q1, d3[1]
    bl show
    add r12, r10, #32
    bl load
    vdup.32 q1, d3[1]
    bl show
    add r12, r10, #64
    bl load
    vdup.32 q1, d3[1]
    bl show
    add r12, r10, #0
    bl load
    vaddl.s8 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vaddl.s8 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vaddl.s8 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vsubl.s8 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vsubl.s8 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vsubl.s8 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmull.s8 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmull.s8 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmull.s8 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmlal.s8 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmlal.s8 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmlal.s8 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmlsl.s8 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmlsl.s8 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmlsl.s8 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vabdl.s8 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vabdl.s8 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vabdl.s8 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vabal.s8 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vabal.s8 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vabal.s8 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vaddw.s8 q1, q0, d5
    bl show
    add r12, r10, #32
    bl load
    vaddw.s8 q1, q0, d5
    bl show
    add r12, r10, #64
    bl load
    vaddw.s8 q1, q0, d5
    bl show
    add r12, r10, #0
    bl load
    vsubw.s8 q1, q0, d5
    bl show
    add r12, r10, #32
    bl load
    vsubw.s8 q1, q0, d5
    bl show
    add r12, r10, #64
    bl load
    vsubw.s8 q1, q0, d5
    bl show
    add r12, r10, #0
    bl load
    vmovl.s8 q0, d3
    bl show
    add r12, r10, #32
    bl load
    vmovl.s8 q0, d3
    bl show
    add r12, r10, #64
    bl load
    vmovl.s8 q0, d3
    bl show
    add r12, r10, #0
    bl load
    vshll.s8 q1, d2, #3
    bl show
    add r12, r10, #32
    bl load
    vshll.s8 q1, d2, #3
    bl show
    add r12, r10, #64
    bl load
    vshll.s8 q1, d2, #3
    bl show
    add r12, r10, #0
    bl load
    vqmovn.s16 d1, q1
    bl show
    add r12, r10, #32
    bl load
    vqmovn.s16 d1, q1
    bl show
    add r12, r10, #64
    bl load
    vqmovn.s16 d1, q1
    bl show
    add r12, r10, #0
    bl load
    vaddl.s16 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vaddl.s16 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vaddl.s16 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vsubl.s16 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vsubl.s16 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vsubl.s16 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmull.s16 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmull.s16 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmull.s16 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmlal.s16 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmlal.s16 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmlal.s16 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmlsl.s16 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmlsl.s16 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmlsl.s16 q0, d3, d4
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #0
    bl load
    vabdl.s16 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vabdl.s16 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vabdl.s16 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vabal.s16 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vabal.s16 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vabal.s16 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vaddw.s16 q1, q0, d5
    bl show
    add r12, r10, #32
    bl load
    vaddw.s16 q1, q0, d5
    bl show
    add r12, r10, #64
    bl load
    vaddw.s16 q1, q0, d5
    bl show
    add r12, r10, #0
    bl load
    vsubw.s16 q1, q0, d5
    bl show
    add r12, r10, #32
    bl load
    vsubw.s16 q1, q0, d5
    bl show
    add r12, r10, #64
    bl load
    vsubw.s16 q1, q0, d5
    bl show
    add r12, r10, #0
    bl load
    vmovl.s16 q0, d3
    bl show
    add r12, r10, #32
    bl load
    vmovl.s16 q0, d3
    bl show
    add r12, r10, #64
    bl load
    vmovl.s16 q0, d3
    bl show
    add r12, r10, #0
    bl load
    vshll.s16 q1, d2, #3
    bl show
    add r12, r10, #32
    bl load
    vshll.s16 q1, d2, #3
    bl show
    add r12, r10, #64
    bl load
    vshll.s16 q1, d2, #3
    bl show
    add r12, r10, #0
    bl load
    vqmovn.s32 d1, q1
    bl show
    add r12, r10, #32
    bl load
    vqmovn.s32 d1, q1
    bl show
    add r12, r10, #64
    bl load
    vqmovn.s32 d1, q1
    bl show
    add r12, r10, #0
    bl load
    vmull.s16 q0, d5, d3[1]
    bl show
    add r12, r10, #32
    bl load
    vmull.s16 q0, d5, d3[1]
    bl show
    add r12, r10, #64
    bl load
    vmull.s16 q0, d5, d3[1]
    bl show
    add r12, r10, #0
    bl load
    vmlal.s16 q0, d5, d3[1]
    bl show
    add r12, r10, #32
    bl load
    vmlal.s16 q0, d5, d3[1]
    bl show
    add r12, r10, #64
    bl load
    vmlal.s16 q0, d5, d3[1]
    bl show
    add r12, r10, #0
    bl load
    vmlsl.s16 q0, d5, d3[1]
    bl show
    add r12, r10, #32
    bl load
    vmlsl.s16 q0, d5, d3[1]
    bl show
    add r12, r10, #64
    bl load
    vmlsl.s16 q0, d5, d3[1]
    bl show
    add r12, r10, #0
    bl load
    vaddl.s32 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vaddl.s32 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vaddl.s32 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vsubl.s32 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vsubl.s32 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vsubl.s32 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmull.s32 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmull.s32 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmull.s32 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmlal.s32 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmlal.s32 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmlal.s32 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmlsl.s32 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmlsl.s32 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmlsl.s32 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vabdl.s32 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vabdl.s32 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vabdl.s32 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vabal.s32 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vabal.s32 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vabal.s32 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vaddw.s32 q1, q0, d5
    bl show
    add r12, r10, #32
    bl load
    vaddw.s32 q1, q0, d5
    bl show
    add r12, r10, #64
    bl load
    vaddw.s32 q1, q0, d5
    bl show
    add r12, r10, #0
    bl load
    vsubw.s32 q1, q0, d5
    bl show
    add r12, r10, #32
    bl load
    vsubw.s32 q1, q0, d5
    bl show
    add r12, r10, #64
    bl load
    vsubw.s32 q1, q0, d5
    bl show
    add r12, r10, #0
    bl load
    vmovl.s32 q0, d3
    bl show
    add r12, r10, #32
    bl load
    vmovl.s32 q0, d3
    bl show
    add r12, r10, #64
    bl load
    vmovl.s32 q0, d3
    bl show
    add r12, r10, #0
    bl load
    vshll.s32 q1, d2, #3
    bl show
    add r12, r10, #32
    bl load
    vshll.s32 q1, d2, #3
    bl show
    add r12, r10, #64
    bl load
    vshll.s32 q1, d2, #3
    bl show
    add r12, r10, #0
    bl load
    vqmovn.s64 d1, q1
    bl show
    add r12, r10, #32
    bl load
    vqmovn.s64 d1, q1
    bl show
    add r12, r10, #64
    bl load
    vqmovn.s64 d1, q1
    bl show
    add r12, r10, #0
    bl load
    vmull.s32 q0, d5, d3[1]
    bl show
    add r12, r10, #32
    bl load
    vmull.s32 q0, d5, d3[1]
    bl show
    add r12, r10, #64
    bl load
    vmull.s32 q0, d5, d3[1]
    bl show
    add r12, r10, #0
    bl load
    vmlal.s32 q0, d5, d3[1]
    bl show
    add r12, r10, #32
    bl load
    vmlal.s32 q0, d5, d3[1]
    bl show
    add r12, r10, #64
    bl load
    vmlal.s32 q0, d5, d3[1]
    bl show
    add r12, r10, #0
    bl load
    vmlsl.s32 q0, d5, d3[1]
    bl show
    add r12, r10, #32
    bl load
    vmlsl.s32 q0, d5, d3[1]
    bl show
    add r12, r10, #64
    bl load
    vmlsl.s32 q0, d5, d3[1]
    bl show
    add r12, r10, #0
    bl load
    vaddl.u8 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vaddl.u8 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vaddl.u8 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vsubl.u8 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vsubl.u8 q0, d3, d4
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #64
    bl load
    vsubl.u8 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmull.u8 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmull.u8 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmull.u8 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmlal.u8 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmlal.u8 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmlal.u8 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmlsl.u8 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmlsl.u8 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmlsl.u8 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vabdl.u8 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vabdl.u8 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vabdl.u8 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vabal.u8 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vabal.u8 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vabal.u8 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vaddw.u8 q1, q0, d5
    bl show
    add r12, r10, #32
    bl load
    vaddw.u8 q1, q0, d5
    bl show
    add r12, r10, #64
    bl load
    vaddw.u8 q1, q0, d5
    bl show
    add r12, r10, #0
    bl load
    vsubw.u8 q1, q0, d5
    bl show
    add r12, r10, #32
    bl load
    vsubw.u8 q1, q0, d5
    bl show
    add r12, r10, #64
    bl load
    vsubw.u8 q1, q0, d5
    bl show
    add r12, r10, #0
    bl load
    vmovl.u8 q0, d3
    bl show
    add r12, r10, #32
    bl load
    vmovl.u8 q0, d3
    bl show
    add r12, r10, #64
    bl load
    vmovl.u8 q0, d3
    bl show
    add r12, r10, #0
    bl load
    vshll.u8 q1, d2, #3
    bl show
    add r12, r10, #32
    bl load
    vshll.u8 q1, d2, #3
    bl show
    add r12, r10, #64
    bl load
    vshll.u8 q1, d2, #3
    bl show
    add r12, r10, #0
    bl load
    vqmovn.u16 d1, q1
    bl show
    add r12, r10, #32
    bl load
    vqmovn.u16 d1, q1
    bl show
    add r12, r10, #64
    bl load
    vqmovn.u16 d1, q1
    bl show
    add r12, r10, #0
    bl load
    vaddl.u16 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vaddl.u16 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vaddl.u16 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vsubl.u16 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vsubl.u16 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vsubl.u16 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmull.u16 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmull.u16 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmull.u16 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmlal.u16 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmlal.u16 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmlal.u16 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmlsl.u16 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmlsl.u16 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmlsl.u16 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vabdl.u16 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vabdl.u16 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vabdl.u16 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vabal.u16 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vabal.u16 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vabal.u16 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vaddw.u16 q1, q0, d5
    bl show
    add r12, r10, #32
    bl load
    vaddw.u16 q1, q0, d5
    bl show
    add r12, r10, #64
    bl load
    vaddw.u16 q1, q0, d5
    bl show
    add r12, r10, #0
    bl load
    vsubw.u16 q1, q0, d5
    bl show
    add r12, r10, #32
    bl load
    vsubw.u16 q1, q0, d5
    bl show
    add r12, r10, #64
    bl load
    vsubw.u16 q1, q0, d5
    bl show
    add r12, r10, #0
    bl load
    vmovl.u16 q0, d3
    bl show
    add r12, r10, #32
    bl load
    vmovl.u16 q0, d3
    bl show
    add r12, r10, #64
    bl load
    vmovl.u16 q0, d3
    bl show
    add r12, r10, #0
    bl load
    vshll.u16 q1, d2, #3
    bl show
    add r12, r10, #32
    bl load
    vshll.u16 q1, d2, #3
    bl show
    add r12, r10, #64
    bl load
    vshll.u16 q1, d2, #3
    bl show
    add r12, r10, #0
    bl load
    vqmovn.u32 d1, q1
    bl show
    add r12, r10, #32
    bl load
    vqmovn.u32 d1, q1
    bl show
    add r12, r10, #64
    bl load
    vqmovn.u32 d1, q1
    bl show
    add r12, r10, #0
    bl load
    vmull.u16 q0, d5, d3[1]
    bl show
    add r12, r10, #32
    bl load
    vmull.u16 q0, d5, d3[1]
    bl show
    add r12, r10, #64
    bl load
    vmull.u16 q0, d5, d3[1]
    bl show
    add r12, r10, #0
    bl load
    vmlal.u16 q0, d5, d3[1]
    bl show
    add r12, r10, #32
    bl load
    vmlal.u16 q0, d5, d3[1]
    bl show
    add r12, r10, #64
    bl load
    vmlal.u16 q0, d5, d3[1]
    bl show
    add r12, r10, #0
    bl load
    vmlsl.u16 q0, d5, d3[1]
    bl show
    add r12, r10, #32
    bl load
    vmlsl.u16 q0, d5, d3[1]
    bl show
    add r12, r10, #64
    bl load
    vmlsl.u16 q0, d5, d3[1]
    bl show
    add r12, r10, #0
    bl load
    vaddl.u32 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vaddl.u32 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vaddl.u32 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vsubl.u32 q0, d3, d4
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #32
    bl load
    vsubl.u32 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vsubl.u32 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmull.u32 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmull.u32 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmull.u32 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmlal.u32 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmlal.u32 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmlal.u32 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vmlsl.u32 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmlsl.u32 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmlsl.u32 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vabdl.u32 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vabdl.u32 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vabdl.u32 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vabal.u32 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vabal.u32 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vabal.u32 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vaddw.u32 q1, q0, d5
    bl show
    add r12, r10, #32
    bl load
    vaddw.u32 q1, q0, d5
    bl show
    add r12, r10, #64
    bl load
    vaddw.u32 q1, q0, d5
    bl show
    add r12, r10, #0
    bl load
    vsubw.u32 q1, q0, d5
    bl show
    add r12, r10, #32
    bl load
    vsubw.u32 q1, q0, d5
    bl show
    add r12, r10, #64
    bl load
    vsubw.u32 q1, q0, d5
    bl show
    add r12, r10, #0
    bl load
    vmovl.u32 q0, d3
    bl show
    add r12, r10, #32
    bl load
    vmovl.u32 q0, d3
    bl show
    add r12, r10, #64
    bl load
    vmovl.u32 q0, d3
    bl show
    add r12, r10, #0
    bl load
    vshll.u32 q1, d2, #3
    bl show
    add r12, r10, #32
    bl load
    vshll.u32 q1, d2, #3
    bl show
    add r12, r10, #64
    bl load
    vshll.u32 q1, d2, #3
    bl show
    add r12, r10, #0
    bl load
    vqmovn.u64 d1, q1
    bl show
    add r12, r10, #32
    bl load
    vqmovn.u64 d1, q1
    bl show
    add r12, r10, #64
    bl load
    vqmovn.u64 d1, q1
    bl show
    add r12, r10, #0
    bl load
    vmull.u32 q0, d5, d3[1]
    bl show
    add r12, r10, #32
    bl load
    vmull.u32 q0, d5, d3[1]
    bl show
    add r12, r10, #64
    bl load
    vmull.u32 q0, d5, d3[1]
    bl show
    add r12, r10, #0
    bl load
    vmlal.u32 q0, d5, d3[1]
    bl show
    add r12, r10, #32
    bl load
    vmlal.u32 q0, d5, d3[1]
    bl show
    add r12, r10, #64
    bl load
    vmlal.u32 q0, d5, d3[1]
    bl show
    add r12, r10, #0
    bl load
    vmlsl.u32 q0, d5, d3[1]
    bl show
    add r12, r10, #32
    bl load
    vmlsl.u32 q0, d5, d3[1]
    bl show
    add r12, r10, #64
    bl load
    vmlsl.u32 q0, d5, d3[1]
    bl show
    add r12, r10, #0
    bl load
    vshll.i8 q1, d2, #8
    bl show
    add r12, r10, #32
    bl load
    vshll.i8 q1, d2, #8
    bl show
    add r12, r10, #64
    bl load
    vshll.i8 q1, d2, #8
    bl show
    add r12, r10, #0
    bl load
    vmovn.i16 d3, q0
    bl show
    add r12, r10, #32
    bl load
    vmovn.i16 d3, q0
    bl show
    add r12, r10, #64
    bl load
    vmovn.i16 d3, q0
    bl show
    add r12, r10, #0
    bl load
    vqmovun.s16 d0, q1
    bl show
    add r12, r10, #32
    bl load
    vqmovun.s16 d0, q1
    bl show
    add r12, r10, #64
    bl load
    vqmovun.s16 d0, q1
    bl show
    add r12, r10, #0
    bl load
    vshrn.i16 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vshrn.i16 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vshrn.i16 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrshrn.i16 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrshrn.i16 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrshrn.i16 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vshrn.i16 d1, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vshrn.i16 d1, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vshrn.i16 d1, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vrshrn.i16 d1, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vrshrn.i16 d1, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vrshrn.i16 d1, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vshll.i16 q1, d2, #16
    bl show
    add r12, r10, #32
    bl load
    vshll.i16 q1, d2, #16
    bl show
    add r12, r10, #64
    bl load
    vshll.i16 q1, d2, #16
    bl show
    add r12, r10, #0
    bl load
    vmovn.i32 d3, q0
    bl show
    add r12, r10, #32
    bl load
    vmovn.i32 d3, q0
    bl show
    add r12, r10, #64
    bl load
    vmovn.i32 d3, q0
    bl show
    add r12, r10, #0
    bl load
    vqmovun.s32 d0, q1
    bl show
    add r12, r10, #32
    bl load
    vqmovun.s32 d0, q1
    bl show
    add r12, r10, #64
    bl load
    vqmovun.s32 d0, q1
    bl show
    add r12, r10, #0
    bl load
    vshrn.i32 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vshrn.i32 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vshrn.i32 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrshrn.i32 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrshrn.i32 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrshrn.i32 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vshrn.i32 d1, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vshrn.i32 d1, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vshrn.i32 d1, q1, #16
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #0
    bl load
    vrshrn.i32 d1, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vrshrn.i32 d1, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vrshrn.i32 d1, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vshll.i32 q1, d2, #32
    bl show
    add r12, r10, #32
    bl load
    vshll.i32 q1, d2, #32
    bl show
    add r12, r10, #64
    bl load
    vshll.i32 q1, d2, #32
    bl show
    add r12, r10, #0
    bl load
    vmovn.i64 d3, q0
    bl show
    add r12, r10, #32
    bl load
    vmovn.i64 d3, q0
    bl show
    add r12, r10, #64
    bl load
    vmovn.i64 d3, q0
    bl show
    add r12, r10, #0
    bl load
    vqmovun.s64 d0, q1
    bl show
    add r12, r10, #32
    bl load
    vqmovun.s64 d0, q1
    bl show
    add r12, r10, #64
    bl load
    vqmovun.s64 d0, q1
    bl show
    add r12, r10, #0
    bl load
    vshrn.i64 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vshrn.i64 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vshrn.i64 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vrshrn.i64 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vrshrn.i64 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vrshrn.i64 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vshrn.i64 d1, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vshrn.i64 d1, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vshrn.i64 d1, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vrshrn.i64 d1, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vrshrn.i64 d1, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vrshrn.i64 d1, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vmul.i16 q0, q1, d4[1]
    bl show
    add r12, r10, #32
    bl load
    vmul.i16 q0, q1, d4[1]
    bl show
    add r12, r10, #64
    bl load
    vmul.i16 q0, q1, d4[1]
    bl show
    add r12, r10, #0
    bl load
    vmul.i16 d1, d3, d0[0]
    bl show
    add r12, r10, #32
    bl load
    vmul.i16 d1, d3, d0[0]
    bl show
    add r12, r10, #64
    bl load
    vmul.i16 d1, d3, d0[0]
    bl show
    add r12, r10, #0
    bl load
    vmla.i16 q0, q1, d4[1]
    bl show
    add r12, r10, #32
    bl load
    vmla.i16 q0, q1, d4[1]
    bl show
    add r12, r10, #64
    bl load
    vmla.i16 q0, q1, d4[1]
    bl show
    add r12, r10, #0
    bl load
    vmla.i16 d1, d3, d0[0]
    bl show
    add r12, r10, #32
    bl load
    vmla.i16 d1, d3, d0[0]
    bl show
    add r12, r10, #64
    bl load
    vmla.i16 d1, d3, d0[0]
    bl show
    add r12, r10, #0
    bl load
    vmls.i16 q0, q1, d4[1]
    bl show
    add r12, r10, #32
    bl load
    vmls.i16 q0, q1, d4[1]
    bl show
    add r12, r10, #64
    bl load
    vmls.i16 q0, q1, d4[1]
    bl show
    add r12, r10, #0
    bl load
    vmls.i16 d1, d3, d0[0]
    bl show
    add r12, r10, #32
    bl load
    vmls.i16 d1, d3, d0[0]
    bl show
    add r12, r10, #64
    bl load
    vmls.i16 d1, d3, d0[0]
    bl show
    add r12, r10, #0
    bl load
    vmul.i32 q0, q1, d4[1]
    bl show
    add r12, r10, #32
    bl load
    vmul.i32 q0, q1, d4[1]
    bl show
    add r12, r10, #64
    bl load
    vmul.i32 q0, q1, d4[1]
    bl show
    add r12, r10, #0
    bl load
    vmul.i32 d1, d3, d0[0]
    bl show
    add r12, r10, #32
    bl load
    vmul.i32 d1, d3, d0[0]
    bl show
    add r12, r10, #64
    bl load
    vmul.i32 d1, d3, d0[0]
    bl show
    add r12, r10, #0
    bl load
    vmla.i32 q0, q1, d4[1]
    bl show
    add r12, r10, #32
    bl load
    vmla.i32 q0, q1, d4[1]
    bl show
    add r12, r10, #64
    bl load
    vmla.i32 q0, q1, d4[1]
    bl show
    add r12, r10, #0
    bl load
    vmla.i32 d1, d3, d0[0]
    bl show
    add r12, r10, #32
    bl load
    vmla.i32 d1, d3, d0[0]
    bl show
    add r12, r10, #64
    bl load
    vmla.i32 d1, d3, d0[0]
    bl show
    add r12, r10, #0
    bl load
    vmls.i32 q0, q1, d4[1]
    bl show
    add r12, r10, #32
    bl load
    vmls.i32 q0, q1, d4[1]
    bl show
    add r12, r10, #64
    bl load
    vmls.i32 q0, q1, d4[1]
    bl show
    add r12, r10, #0
    bl load
    vmls.i32 d1, d3, d0[0]
    bl show
    add r12, r10, #32
    bl load
    vmls.i32 d1, d3, d0[0]
    bl show
    add r12, r10, #64
    bl load
    vmls.i32 d1, d3, d0[0]
    bl show
    add r12, r11, #0
    bl load
    vmul.f32 q0, q1, d4[1]
    bl show
    add r12, r11, #32
    bl load
    vmul.f32 q0, q1, d4[1]
    bl show
    add r12, r11, #64
    bl load
    vmul.f32 q0, q1, d4[1]
    bl show
    add r12, r11, #128
    bl load
    vmul.f32 q0, q1, d4[1]
    bl show
    add r12, r11, #160
    bl load
    vmul.f32 q0, q1, d4[1]
    bl show
    add r12, r11, #192
    bl load
    vmul.f32 q0, q1, d4[1]
    bl show
    add r12, r11, #0
    bl load
    vmul.f32 d1, d3, d0[0]
    bl show
    add r12, r11, #32
    bl load
    vmul.f32 d1, d3, d0[0]
    bl show
    add r12, r11, #64
    bl load
    vmul.f32 d1, d3, d0[0]
    bl show
    add r12, r11, #128
    bl load
    vmul.f32 d1, d3, d0[0]
    bl show
    add r12, r11, #160
    bl load
    vmul.f32 d1, d3, d0[0]
    bl show
    add r12, r11, #192
    bl load
    vmul.f32 d1, d3, d0[0]
    bl show
    add r12, r11, #0
    bl load
    vmla.f32 q0, q1, d4[1]
    bl show
    add r12, r11, #32
    bl load
    vmla.f32 q0, q1, d4[1]
    bl show
    add r12, r11, #64
    bl load
    vmla.f32 q0, q1, d4[1]
    bl show
    add r12, r11, #128
    bl load
    vmla.f32 q0, q1, d4[1]
    bl show
    add r12, r11, #160
    bl load
    vmla.f32 q0, q1, d4[1]
    bl show
    add r12, r11, #192
    bl load
    vmla.f32 q0, q1, d4[1]
    bl show
    add r12, r11, #0
    bl load
    vmla.f32 d1, d3, d0[0]
    bl show
    add r12, r11, #32
    bl load
    vmla.f32 d1, d3, d0[0]
    bl show
    b 2f
    .ltorg
2:
    add r12, r11, #64
    bl load
    vmla.f32 d1, d3, d0[0]
    bl show
    add r12, r11, #128
    bl load
    vmla.f32 d1, d3, d0[0]
    bl show
    add r12, r11, #160
    bl load
    vmla.f32 d1, d3, d0[0]
    bl show
    add r12, r11, #192
    bl load
    vmla.f32 d1, d3, d0[0]
    bl show
    add r12, r11, #0
    bl load
    vmls.f32 q0, q1, d4[1]
    bl show
    add r12, r11, #32
    bl load
    vmls.f32 q0, q1, d4[1]
    bl show
    add r12, r11, #64
    bl load
    vmls.f32 q0, q1, d4[1]
    bl show
    add r12, r11, #128
    bl load
    vmls.f32 q0, q1, d4[1]
    bl show
    add r12, r11, #160
    bl load
    vmls.f32 q0, q1, d4[1]
    bl show
    add r12, r11, #192
    bl load
    vmls.f32 q0, q1, d4[1]
    bl show
    add r12, r11, #0
    bl load
    vmls.f32 d1, d3, d0[0]
    bl show
    add r12, r11, #32
    bl load
    vmls.f32 d1, d3, d0[0]
    bl show
    add r12, r11, #64
    bl load
    vmls.f32 d1, d3, d0[0]
    bl show
    add r12, r11, #128
    bl load
    vmls.f32 d1, d3, d0[0]
    bl show
    add r12, r11, #160
    bl load
    vmls.f32 d1, d3, d0[0]
    bl show
    add r12, r11, #192
    bl load
    vmls.f32 d1, d3, d0[0]
    bl show
    add r12, r10, #0
    bl load
    vtbl.8 d1, {d2}, d1
    vmov.i8 d0, #3
    bl show
    add r12, r10, #32
    bl load
    vtbl.8 d1, {d2}, d1
    vmov.i8 d0, #3
    bl show
    add r12, r10, #64
    bl load
    vtbl.8 d1, {d2}, d1
    vmov.i8 d0, #3
    bl show
    add r12, r10, #0
    bl load
    vmov.i8 d6, #7
    vand d6, d6, d4
    vtbl.8 d1, {d2}, d6
    bl show
    add r12, r10, #32
    bl load
    vmov.i8 d6, #7
    vand d6, d6, d4
    vtbl.8 d1, {d2}, d6
    bl show
    add r12, r10, #64
    bl load
    vmov.i8 d6, #7
    vand d6, d6, d4
    vtbl.8 d1, {d2}, d6
    bl show
    add r12, r10, #0
    bl load
    vmov.i8 d6, #15
    vand d6, d6, d4
    vtbx.8 d1, {d2}, d6
    bl show
    add r12, r10, #32
    bl load
    vmov.i8 d6, #15
    vand d6, d6, d4
    vtbx.8 d1, {d2}, d6
    bl show
    add r12, r10, #64
    bl load
    vmov.i8 d6, #15
    vand d6, d6, d4
    vtbx.8 d1, {d2}, d6
    bl show
    add r12, r10, #0
    bl load
    vtbl.8 d1, {d2, d3}, d1
    vmov.i8 d0, #3
    bl show
    add r12, r10, #32
    bl load
    vtbl.8 d1, {d2, d3}, d1
    vmov.i8 d0, #3
    bl show
    add r12, r10, #64
    bl load
    vtbl.8 d1, {d2, d3}, d1
    vmov.i8 d0, #3
    bl show
    add r12, r10, #0
    bl load
    vmov.i8 d6, #7
    vand d6, d6, d4
    vtbl.8 d1, {d2, d3}, d6
    bl show
    add r12, r10, #32
    bl load
    vmov.i8 d6, #7
    vand d6, d6, d4
    vtbl.8 d1, {d2, d3}, d6
    bl show
    add r12, r10, #64
    bl load
    vmov.i8 d6, #7
    vand d6, d6, d4
    vtbl.8 d1, {d2, d3}, d6
    bl show
    add r12, r10, #0
    bl load
    vmov.i8 d6, #15
    vand d6, d6, d4
    vtbx.8 d1, {d2, d3}, d6
    bl show
    add r12, r10, #32
    bl load
    vmov.i8 d6, #15
    vand d6, d6, d4
    vtbx.8 d1, {d2, d3}, d6
    bl show
    add r12, r10, #64
    bl load
    vmov.i8 d6, #15
    vand d6, d6, d4
    vtbx.8 d1, {d2, d3}, d6
    bl show
    add r12, r10, #0
    bl load
    vtbl.8 d1, {d2-d4}, d1
    vmov.i8 d0, #3
    bl show
    add r12, r10, #32
    bl load
    vtbl.8 d1, {d2-d4}, d1
    vmov.i8 d0, #3
    bl show
    add r12, r10, #64
    bl load
    vtbl.8 d1, {d2-d4}, d1
    vmov.i8 d0, #3
    bl show
    add r12, r10, #0
    bl load
    vmov.i8 d6, #7
    vand d6, d6, d4
    vtbl.8 d1, {d2-d4}, d6
    bl show
    add r12, r10, #32
    bl load
    vmov.i8 d6, #7
    vand d6, d6, d4
    vtbl.8 d1, {d2-d4}, d6
    bl show
    add r12, r10, #64
    bl load
    vmov.i8 d6, #7
    vand d6, d6, d4
    vtbl.8 d1, {d2-d4}, d6
    bl show
    add r12, r10, #0
    bl load
    vmov.i8 d6, #15
    vand d6, d6, d4
    vtbx.8 d1, {d2-d4}, d6
    bl show
    add r12, r10, #32
    bl load
    vmov.i8 d6, #15
    vand d6, d6, d4
    vtbx.8 d1, {d2-d4}, d6
    bl show
    add r12, r10, #64
    bl load
    vmov.i8 d6, #15
    vand d6, d6, d4
    vtbx.8 d1, {d2-d4}, d6
    bl show
    add r12, r10, #0
    bl load
    vtbl.8 d1, {d2-d5}, d1
    vmov.i8 d0, #3
    bl show
    add r12, r10, #32
    bl load
    vtbl.8 d1, {d2-d5}, d1
    vmov.i8 d0, #3
    bl show
    add r12, r10, #64
    bl load
    vtbl.8 d1, {d2-d5}, d1
    vmov.i8 d0, #3
    bl show
    add r12, r10, #0
    bl load
    vmov.i8 d6, #7
    vand d6, d6, d4
    vtbl.8 d1, {d2-d5}, d6
    bl show
    add r12, r10, #32
    bl load
    vmov.i8 d6, #7
    vand d6, d6, d4
    vtbl.8 d1, {d2-d5}, d6
    bl show
    add r12, r10, #64
    bl load
    vmov.i8 d6, #7
    vand d6, d6, d4
    vtbl.8 d1, {d2-d5}, d6
    bl show
    add r12, r10, #0
    bl load
    vmov.i8 d6, #15
    vand d6, d6, d4
    vtbx.8 d1, {d2-d5}, d6
    bl show
    add r12, r10, #32
    bl load
    vmov.i8 d6, #15
    vand d6, d6, d4
    vtbx.8 d1, {d2-d5}, d6
    bl show
    add r12, r10, #64
    bl load
    vmov.i8 d6, #15
    vand d6, d6, d4
    vtbx.8 d1, {d2-d5}, d6
    bl show
    add r12, r10, #0
    bl load
    vmov.i32 q0, #0xab00
    bl show
    add r12, r10, #32
    bl load
    vmov.i32 q0, #0xab00
    bl show
    add r12, r10, #64
    bl load
    vmov.i32 q0, #0xab00
    bl show
    add r12, r10, #0
    bl load
    vmvn.i32 q0, #0xab00
    bl show
    add r12, r10, #32
    bl load
    vmvn.i32 q0, #0xab00
    bl show
    add r12, r10, #64
    bl load
    vmvn.i32 q0, #0xab00
    bl show
    add r12, r10, #0
    bl load
    vmvn.i16 d1, #0x12
    bl show
    add r12, r10, #32
    bl load
    vmvn.i16 d1, #0x12
    bl show
    add r12, r10, #64
    bl load
    vmvn.i16 d1, #0x12
    bl show
    add r12, r10, #0
    bl load
    vorr.i32 q1, #0x7f00
    bl show
    add r12, r10, #32
    bl load
    vorr.i32 q1, #0x7f00
    bl show
    add r12, r10, #64
    bl load
    vorr.i32 q1, #0x7f00
    bl show
    add r12, r10, #0
    bl load
    vorr.i16 d1, #0x55
    bl show
    add r12, r10, #32
    bl load
    vorr.i16 d1, #0x55
    bl show
    add r12, r10, #64
    bl load
    vorr.i16 d1, #0x55
    bl show
    add r12, r10, #0
    bl load
    vbic.i32 d2, #0xff
    bl show
    add r12, r10, #32
    bl load
    vbic.i32 d2, #0xff
    bl show
    add r12, r10, #64
    bl load
    vbic.i32 d2, #0xff
    bl show
    add r12, r10, #0
    bl load
    vbic.i16 q0, #0xf000
    bl show
    add r12, r10, #32
    bl load
    vbic.i16 q0, #0xf000
    bl show
    add r12, r10, #64
    bl load
    vbic.i16 q0, #0xf000
    bl show
    add r12, r10, #0
    bl load
    vmov.i32 d1, #0x12ffff
    bl show
    add r12, r10, #32
    bl load
    vmov.i32 d1, #0x12ffff
    bl show
    add r12, r10, #64
    bl load
    vmov.i32 d1, #0x12ffff
    bl show
    add r12, r10, #0
    bl load
    vadd.i32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vadd.i32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vadd.i32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vmul.f32 d1, d2
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #32
    bl load
    vmul.f32 d1, d2
    bl show
    add r12, r10, #64
    bl load
    vmul.f32 d1, d2
    bl show
    add r12, r10, #0
    bl load
    vshr.u32 q1, #7
    bl show
    add r12, r10, #32
    bl load
    vshr.u32 q1, #7
    bl show
    add r12, r10, #64
    bl load
    vshr.u32 q1, #7
    bl show
    add r12, r10, #0
    bl load
    vshl.i16 d3, #2
    bl show
    add r12, r10, #32
    bl load
    vshl.i16 d3, #2
    bl show
    add r12, r10, #64
    bl load
    vshl.i16 d3, #2
    bl show
    add r12, r10, #0
    bl load
    vceq.i8 d1, #0
    bl show
    add r12, r10, #32
    bl load
    vceq.i8 d1, #0
    bl show
    add r12, r10, #64
    bl load
    vceq.i8 d1, #0
    bl show
    add r12, r10, #0
    bl load
    vadd.i16 d1, d2
    bl show
    add r12, r10, #32
    bl load
    vadd.i16 d1, d2
    bl show
    add r12, r10, #64
    bl load
    vadd.i16 d1, d2
    bl show
    add r12, r10, #0
    bl load
    vmax.s32 q0, q2
    bl show
    add r12, r10, #32
    bl load
    vmax.s32 q0, q2
    bl show
    add r12, r10, #64
    bl load
    vmax.s32 q0, q2
    bl show
    add r12, r10, #0
    bl load
    vext.8 d1, d2, #3
    bl show
    add r12, r10, #32
    bl load
    vext.8 d1, d2, #3
    bl show
    add r12, r10, #64
    bl load
    vext.8 d1, d2, #3
    bl show
    add r12, r10, #0
    bl load
    vld1.8 {d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #32
    bl load
    vld1.8 {d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #64
    bl load
    vld1.8 {d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #0
    bl load
    vst1.8 {d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst1.8 {d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst1.8 {d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld1.8 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #32
    bl load
    vld1.8 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #64
    bl load
    vld1.8 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #0
    bl load
    vst1.8 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst1.8 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst1.8 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld1.8 {d1-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld1.8 {d1-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld1.8 {d1-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst1.8 {d1-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst1.8 {d1-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst1.8 {d1-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld1.8 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld1.8 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld1.8 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst1.8 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst1.8 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst1.8 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld1.8 {d0[5]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld1.8 {d0[5]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld1.8 {d0[5]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vst1.8 {d0[5]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #32
    bl load
    vst1.8 {d0[5]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #64
    bl load
    vst1.8 {d0[5]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #0
    bl load
    vld1.8 {d0[5]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #32
    bl load
    vld1.8 {d0[5]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #64
    bl load
    vld1.8 {d0[5]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #0
    bl load
    vld1.8 {d0[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #32
    bl load
    vld1.8 {d0[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #64
    bl load
    vld1.8 {d0[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #0
    bl load
    vld1.16 {d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #32
    bl load
    vld1.16 {d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #64
    bl load
    vld1.16 {d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #0
    bl load
    vst1.16 {d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst1.16 {d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst1.16 {d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld1.16 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #32
    bl load
    vld1.16 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #64
    bl load
    vld1.16 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #0
    bl load
    vst1.16 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst1.16 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst1.16 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld1.16 {d1-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld1.16 {d1-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld1.16 {d1-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst1.16 {d1-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst1.16 {d1-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst1.16 {d1-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld1.16 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld1.16 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld1.16 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst1.16 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst1.16 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst1.16 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #0
    bl load
    vld1.16 {d0[3]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld1.16 {d0[3]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld1.16 {d0[3]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vst1.16 {d0[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #32
    bl load
    vst1.16 {d0[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #64
    bl load
    vst1.16 {d0[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #0
    bl load
    vld1.16 {d0[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #32
    bl load
    vld1.16 {d0[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #64
    bl load
    vld1.16 {d0[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #0
    bl load
    vld1.16 {d0[3]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld1.16 {d0[3]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld1.16 {d0[3]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vst1.16 {d0[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #32
    bl load
    vst1.16 {d0[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #64
    bl load
    vst1.16 {d0[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #0
    bl load
    vld1.16 {d0[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #32
    bl load
    vld1.16 {d0[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #64
    bl load
    vld1.16 {d0[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #0
    bl load
    vld1.16 {d0[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #32
    bl load
    vld1.16 {d0[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #64
    bl load
    vld1.16 {d0[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #0
    bl load
    vld1.32 {d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #32
    bl load
    vld1.32 {d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #64
    bl load
    vld1.32 {d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #0
    bl load
    vst1.32 {d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst1.32 {d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst1.32 {d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld1.32 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #32
    bl load
    vld1.32 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #64
    bl load
    vld1.32 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #0
    bl load
    vst1.32 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst1.32 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst1.32 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld1.32 {d1-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld1.32 {d1-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld1.32 {d1-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst1.32 {d1-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst1.32 {d1-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst1.32 {d1-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld1.32 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld1.32 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld1.32 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst1.32 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst1.32 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst1.32 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld1.32 {d0[1]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld1.32 {d0[1]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld1.32 {d0[1]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vst1.32 {d0[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #32
    bl load
    vst1.32 {d0[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #64
    bl load
    vst1.32 {d0[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #0
    bl load
    vld1.32 {d0[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #32
    bl load
    vld1.32 {d0[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #64
    bl load
    vld1.32 {d0[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #0
    bl load
    vld1.32 {d0[1]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld1.32 {d0[1]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld1.32 {d0[1]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vst1.32 {d0[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #32
    bl load
    vst1.32 {d0[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #64
    bl load
    vst1.32 {d0[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #0
    bl load
    vld1.32 {d0[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #32
    bl load
    vld1.32 {d0[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #64
    bl load
    vld1.32 {d0[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #0
    bl load
    vld1.32 {d0[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #32
    bl load
    vld1.32 {d0[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #64
    bl load
    vld1.32 {d0[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #0
    bl load
    vld1.64 {d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #32
    bl load
    vld1.64 {d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #64
    bl load
    vld1.64 {d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #0
    bl load
    vst1.64 {d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst1.64 {d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst1.64 {d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld1.64 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #32
    bl load
    vld1.64 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #64
    bl load
    vld1.64 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #0
    bl load
    vst1.64 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst1.64 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst1.64 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld1.64 {d1-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld1.64 {d1-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #64
    bl load
    vld1.64 {d1-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst1.64 {d1-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst1.64 {d1-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst1.64 {d1-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld1.64 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld1.64 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld1.64 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst1.64 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst1.64 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst1.64 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld1.32 {d0[], d1[]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld1.32 {d0[], d1[]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld1.32 {d0[], d1[]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vld1.8 {q0, q1}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld1.8 {q0, q1}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld1.8 {q0, q1}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vld2.8 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #32
    bl load
    vld2.8 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #64
    bl load
    vld2.8 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #0
    bl load
    vst2.8 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst2.8 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst2.8 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld2.8 {d0, d2}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #32
    bl load
    vld2.8 {d0, d2}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #64
    bl load
    vld2.8 {d0, d2}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #0
    bl load
    vst2.8 {d0, d2}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst2.8 {d0, d2}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst2.8 {d0, d2}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld2.8 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld2.8 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld2.8 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst2.8 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst2.8 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst2.8 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld2.8 {d1, d2, d3, d4}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld2.8 {d1, d2, d3, d4}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld2.8 {d1, d2, d3, d4}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst2.8 {d1, d2, d3, d4}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst2.8 {d1, d2, d3, d4}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst2.8 {d1, d2, d3, d4}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld2.8 {d0[5], d1[5]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld2.8 {d0[5], d1[5]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld2.8 {d0[5], d1[5]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vst2.8 {d0[5], d1[5]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #32
    bl load
    vst2.8 {d0[5], d1[5]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #64
    bl load
    vst2.8 {d0[5], d1[5]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #0
    bl load
    vld2.8 {d0[5], d1[5]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #32
    bl load
    vld2.8 {d0[5], d1[5]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #64
    bl load
    vld2.8 {d0[5], d1[5]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #0
    bl load
    vld2.8 {d0[], d1[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #32
    bl load
    vld2.8 {d0[], d1[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #64
    bl load
    vld2.8 {d0[], d1[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #0
    bl load
    vld2.16 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #32
    bl load
    vld2.16 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #64
    bl load
    vld2.16 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #0
    bl load
    vst2.16 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst2.16 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst2.16 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld2.16 {d0, d2}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #32
    bl load
    vld2.16 {d0, d2}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #64
    bl load
    vld2.16 {d0, d2}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #0
    bl load
    vst2.16 {d0, d2}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst2.16 {d0, d2}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst2.16 {d0, d2}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld2.16 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld2.16 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld2.16 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst2.16 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst2.16 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst2.16 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld2.16 {d1, d2, d3, d4}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld2.16 {d1, d2, d3, d4}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld2.16 {d1, d2, d3, d4}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst2.16 {d1, d2, d3, d4}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst2.16 {d1, d2, d3, d4}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst2.16 {d1, d2, d3, d4}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld2.16 {d0[3], d1[3]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld2.16 {d0[3], d1[3]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld2.16 {d0[3], d1[3]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vst2.16 {d0[3], d1[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #32
    bl load
    vst2.16 {d0[3], d1[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #64
    bl load
    vst2.16 {d0[3], d1[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #0
    bl load
    vld2.16 {d0[3], d1[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #32
    bl load
    vld2.16 {d0[3], d1[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #64
    bl load
    vld2.16 {d0[3], d1[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #0
    bl load
    vld2.16 {d0[3], d2[3]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld2.16 {d0[3], d2[3]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld2.16 {d0[3], d2[3]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vst2.16 {d0[3], d2[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #32
    bl load
    vst2.16 {d0[3], d2[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #64
    bl load
    vst2.16 {d0[3], d2[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #0
    bl load
    vld2.16 {d0[3], d2[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #32
    bl load
    vld2.16 {d0[3], d2[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #64
    bl load
    vld2.16 {d0[3], d2[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #0
    bl load
    vld2.16 {d0[], d1[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #32
    bl load
    vld2.16 {d0[], d1[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #64
    bl load
    vld2.16 {d0[], d1[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #0
    bl load
    vld2.32 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #32
    bl load
    vld2.32 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #64
    bl load
    vld2.32 {d0, d1}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #0
    bl load
    vst2.32 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst2.32 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst2.32 {d0, d1}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld2.32 {d0, d2}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #32
    bl load
    vld2.32 {d0, d2}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #64
    bl load
    vld2.32 {d0, d2}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #0
    bl load
    vst2.32 {d0, d2}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst2.32 {d0, d2}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst2.32 {d0, d2}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld2.32 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld2.32 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld2.32 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst2.32 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst2.32 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst2.32 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld2.32 {d1, d2, d3, d4}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld2.32 {d1, d2, d3, d4}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld2.32 {d1, d2, d3, d4}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst2.32 {d1, d2, d3, d4}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst2.32 {d1, d2, d3, d4}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst2.32 {d1, d2, d3, d4}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld2.32 {d0[1], d1[1]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld2.32 {d0[1], d1[1]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld2.32 {d0[1], d1[1]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vst2.32 {d0[1], d1[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #32
    bl load
    vst2.32 {d0[1], d1[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #64
    bl load
    vst2.32 {d0[1], d1[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #0
    bl load
    vld2.32 {d0[1], d1[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #32
    bl load
    vld2.32 {d0[1], d1[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #64
    bl load
    vld2.32 {d0[1], d1[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #0
    bl load
    vld2.32 {d0[1], d2[1]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld2.32 {d0[1], d2[1]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld2.32 {d0[1], d2[1]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vst2.32 {d0[1], d2[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #32
    bl load
    vst2.32 {d0[1], d2[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #64
    bl load
    vst2.32 {d0[1], d2[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #0
    bl load
    vld2.32 {d0[1], d2[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #32
    bl load
    vld2.32 {d0[1], d2[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #64
    bl load
    vld2.32 {d0[1], d2[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #0
    bl load
    vld2.32 {d0[], d1[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #32
    bl load
    vld2.32 {d0[], d1[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #64
    bl load
    vld2.32 {d0[], d1[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #0
    bl load
    vld3.8 {d0-d2}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld3.8 {d0-d2}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld3.8 {d0-d2}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst3.8 {d0-d2}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst3.8 {d0-d2}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst3.8 {d0-d2}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld3.8 {d0, d2, d4}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #32
    bl load
    vld3.8 {d0, d2, d4}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #64
    bl load
    vld3.8 {d0, d2, d4}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #0
    bl load
    vst3.8 {d0, d2, d4}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst3.8 {d0, d2, d4}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst3.8 {d0, d2, d4}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld3.8 {d0[5], d1[5], d2[5]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld3.8 {d0[5], d1[5], d2[5]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld3.8 {d0[5], d1[5], d2[5]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vst3.8 {d0[5], d1[5], d2[5]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #32
    bl load
    vst3.8 {d0[5], d1[5], d2[5]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #64
    bl load
    vst3.8 {d0[5], d1[5], d2[5]}, [r8]
    vldm r8, {d0-d3}
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #0
    bl load
    vld3.8 {d0[5], d1[5], d2[5]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #32
    bl load
    vld3.8 {d0[5], d1[5], d2[5]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #64
    bl load
    vld3.8 {d0[5], d1[5], d2[5]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #0
    bl load
    vld3.8 {d0[], d1[], d2[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #32
    bl load
    vld3.8 {d0[], d1[], d2[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #64
    bl load
    vld3.8 {d0[], d1[], d2[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #0
    bl load
    vld3.16 {d0-d2}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld3.16 {d0-d2}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld3.16 {d0-d2}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst3.16 {d0-d2}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst3.16 {d0-d2}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst3.16 {d0-d2}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld3.16 {d0, d2, d4}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #32
    bl load
    vld3.16 {d0, d2, d4}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #64
    bl load
    vld3.16 {d0, d2, d4}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #0
    bl load
    vst3.16 {d0, d2, d4}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst3.16 {d0, d2, d4}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst3.16 {d0, d2, d4}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld3.16 {d0[3], d1[3], d2[3]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld3.16 {d0[3], d1[3], d2[3]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld3.16 {d0[3], d1[3], d2[3]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vst3.16 {d0[3], d1[3], d2[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #32
    bl load
    vst3.16 {d0[3], d1[3], d2[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #64
    bl load
    vst3.16 {d0[3], d1[3], d2[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #0
    bl load
    vld3.16 {d0[3], d1[3], d2[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #32
    bl load
    vld3.16 {d0[3], d1[3], d2[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #64
    bl load
    vld3.16 {d0[3], d1[3], d2[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #0
    bl load
    vld3.16 {d0[3], d2[3], d4[3]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld3.16 {d0[3], d2[3], d4[3]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld3.16 {d0[3], d2[3], d4[3]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vst3.16 {d0[3], d2[3], d4[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #32
    bl load
    vst3.16 {d0[3], d2[3], d4[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #64
    bl load
    vst3.16 {d0[3], d2[3], d4[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #0
    bl load
    vld3.16 {d0[3], d2[3], d4[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #32
    bl load
    vld3.16 {d0[3], d2[3], d4[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #64
    bl load
    vld3.16 {d0[3], d2[3], d4[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #0
    bl load
    vld3.16 {d0[], d1[], d2[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #32
    bl load
    vld3.16 {d0[], d1[], d2[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #64
    bl load
    vld3.16 {d0[], d1[], d2[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #0
    bl load
    vld3.32 {d0-d2}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld3.32 {d0-d2}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld3.32 {d0-d2}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst3.32 {d0-d2}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst3.32 {d0-d2}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst3.32 {d0-d2}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld3.32 {d0, d2, d4}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #32
    bl load
    vld3.32 {d0, d2, d4}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #64
    bl load
    vld3.32 {d0, d2, d4}, [r5]!
    sub r6, r5, r7
    vmov.32 d3[0], r6
    bl show
    add r12, r10, #0
    bl load
    vst3.32 {d0, d2, d4}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst3.32 {d0, d2, d4}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst3.32 {d0, d2, d4}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld3.32 {d0[1], d1[1], d2[1]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld3.32 {d0[1], d1[1], d2[1]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld3.32 {d0[1], d1[1], d2[1]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vst3.32 {d0[1], d1[1], d2[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #32
    bl load
    vst3.32 {d0[1], d1[1], d2[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #64
    bl load
    vst3.32 {d0[1], d1[1], d2[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #0
    bl load
    vld3.32 {d0[1], d1[1], d2[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #32
    bl load
    vld3.32 {d0[1], d1[1], d2[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #64
    bl load
    vld3.32 {d0[1], d1[1], d2[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #0
    bl load
    vld3.32 {d0[1], d2[1], d4[1]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld3.32 {d0[1], d2[1], d4[1]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld3.32 {d0[1], d2[1], d4[1]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vst3.32 {d0[1], d2[1], d4[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #32
    bl load
    vst3.32 {d0[1], d2[1], d4[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #64
    bl load
    vst3.32 {d0[1], d2[1], d4[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #0
    bl load
    vld3.32 {d0[1], d2[1], d4[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #32
    bl load
    vld3.32 {d0[1], d2[1], d4[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #64
    bl load
    vld3.32 {d0[1], d2[1], d4[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #0
    bl load
    vld3.32 {d0[], d1[], d2[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #32
    bl load
    vld3.32 {d0[], d1[], d2[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #64
    bl load
    vld3.32 {d0[], d1[], d2[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #0
    bl load
    vld4.8 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld4.8 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld4.8 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst4.8 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst4.8 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst4.8 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld4.8 {d1, d3, d5, d7}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld4.8 {d1, d3, d5, d7}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #64
    bl load
    vld4.8 {d1, d3, d5, d7}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst4.8 {d1, d3, d5, d7}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst4.8 {d1, d3, d5, d7}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst4.8 {d1, d3, d5, d7}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld4.8 {d0[5], d1[5], d2[5], d3[5]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld4.8 {d0[5], d1[5], d2[5], d3[5]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld4.8 {d0[5], d1[5], d2[5], d3[5]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vst4.8 {d0[5], d1[5], d2[5], d3[5]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #32
    bl load
    vst4.8 {d0[5], d1[5], d2[5], d3[5]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #64
    bl load
    vst4.8 {d0[5], d1[5], d2[5], d3[5]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #0
    bl load
    vld4.8 {d0[5], d1[5], d2[5], d3[5]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #32
    bl load
    vld4.8 {d0[5], d1[5], d2[5], d3[5]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #64
    bl load
    vld4.8 {d0[5], d1[5], d2[5], d3[5]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #0
    bl load
    vld4.8 {d0[], d1[], d2[], d3[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #32
    bl load
    vld4.8 {d0[], d1[], d2[], d3[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #64
    bl load
    vld4.8 {d0[], d1[], d2[], d3[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #0
    bl load
    vld4.16 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld4.16 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld4.16 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst4.16 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst4.16 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst4.16 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld4.16 {d1, d3, d5, d7}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld4.16 {d1, d3, d5, d7}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld4.16 {d1, d3, d5, d7}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst4.16 {d1, d3, d5, d7}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst4.16 {d1, d3, d5, d7}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst4.16 {d1, d3, d5, d7}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld4.16 {d0[3], d1[3], d2[3], d3[3]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld4.16 {d0[3], d1[3], d2[3], d3[3]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld4.16 {d0[3], d1[3], d2[3], d3[3]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vst4.16 {d0[3], d1[3], d2[3], d3[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #32
    bl load
    vst4.16 {d0[3], d1[3], d2[3], d3[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #64
    bl load
    vst4.16 {d0[3], d1[3], d2[3], d3[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #0
    bl load
    vld4.16 {d0[3], d1[3], d2[3], d3[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #32
    bl load
    vld4.16 {d0[3], d1[3], d2[3], d3[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #64
    bl load
    vld4.16 {d0[3], d1[3], d2[3], d3[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #0
    bl load
    vld4.16 {d0[3], d2[3], d4[3], d6[3]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld4.16 {d0[3], d2[3], d4[3], d6[3]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld4.16 {d0[3], d2[3], d4[3], d6[3]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vst4.16 {d0[3], d2[3], d4[3], d6[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #32
    bl load
    vst4.16 {d0[3], d2[3], d4[3], d6[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #64
    bl load
    vst4.16 {d0[3], d2[3], d4[3], d6[3]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #0
    bl load
    vld4.16 {d0[3], d2[3], d4[3], d6[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #32
    bl load
    vld4.16 {d0[3], d2[3], d4[3], d6[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #64
    bl load
    vld4.16 {d0[3], d2[3], d4[3], d6[3]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #0
    bl load
    vld4.16 {d0[], d1[], d2[], d3[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #32
    bl load
    vld4.16 {d0[], d1[], d2[], d3[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #64
    bl load
    vld4.16 {d0[], d1[], d2[], d3[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #0
    bl load
    vld4.32 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld4.32 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld4.32 {d0-d3}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst4.32 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst4.32 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst4.32 {d0-d3}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld4.32 {d1, d3, d5, d7}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #32
    bl load
    vld4.32 {d1, d3, d5, d7}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #64
    bl load
    vld4.32 {d1, d3, d5, d7}, [r5]!
    sub r6, r5, r7
    nop
    bl show
    add r12, r10, #0
    bl load
    vst4.32 {d1, d3, d5, d7}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #32
    bl load
    vst4.32 {d1, d3, d5, d7}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #64
    bl load
    vst4.32 {d1, d3, d5, d7}, [r8]!
    vldmdb r8!, {d0-d2}
    bl show
    add r12, r10, #0
    bl load
    vld4.32 {d0[1], d1[1], d2[1], d3[1]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld4.32 {d0[1], d1[1], d2[1], d3[1]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld4.32 {d0[1], d1[1], d2[1], d3[1]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vst4.32 {d0[1], d1[1], d2[1], d3[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #32
    bl load
    vst4.32 {d0[1], d1[1], d2[1], d3[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #64
    bl load
    vst4.32 {d0[1], d1[1], d2[1], d3[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #0
    bl load
    vld4.32 {d0[1], d1[1], d2[1], d3[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #32
    bl load
    vld4.32 {d0[1], d1[1], d2[1], d3[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #64
    bl load
    vld4.32 {d0[1], d1[1], d2[1], d3[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #0
    bl load
    vld4.32 {d0[1], d2[1], d4[1], d6[1]}, [r5]
    bl show
    add r12, r10, #32
    bl load
    vld4.32 {d0[1], d2[1], d4[1], d6[1]}, [r5]
    bl show
    add r12, r10, #64
    bl load
    vld4.32 {d0[1], d2[1], d4[1], d6[1]}, [r5]
    bl show
    add r12, r10, #0
    bl load
    vst4.32 {d0[1], d2[1], d4[1], d6[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #32
    bl load
    vst4.32 {d0[1], d2[1], d4[1], d6[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #64
    bl load
    vst4.32 {d0[1], d2[1], d4[1], d6[1]}, [r8]
    vldm r8, {d0-d3}
    bl show
    add r12, r10, #0
    bl load
    vld4.32 {d0[1], d2[1], d4[1], d6[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #32
    bl load
    vld4.32 {d0[1], d2[1], d4[1], d6[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #64
    bl load
    vld4.32 {d0[1], d2[1], d4[1], d6[1]}, [r5], r9
    sub r6, r5, r7
    vmov.32 d3[1], r6
    bl show
    add r12, r10, #0
    bl load
    vld4.32 {d0[], d1[], d2[], d3[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #32
    bl load
    vld4.32 {d0[], d1[], d2[], d3[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r10, #64
    bl load
    vld4.32 {d0[], d1[], d2[], d3[]}, [r5]!
    sub r6, r5, r7
    eor r4, r4, r6
    bl show
    add r12, r11, #256
    bl load
    vrshl.s8 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vrshl.s8 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vrshl.s8 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vrshl.s16 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vrshl.s16 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vrshl.s16 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vrshl.s32 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vrshl.s32 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vrshl.s32 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vrshl.s64 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vrshl.s64 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vrshl.s64 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vrshl.u8 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vrshl.u8 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vrshl.u8 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vrshl.u16 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vrshl.u16 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vrshl.u16 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vrshl.u32 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vrshl.u32 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vrshl.u32 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vrshl.u64 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vrshl.u64 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vrshl.u64 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vqshl.s8 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vqshl.s8 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vqshl.s8 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vqshl.s16 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vqshl.s16 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vqshl.s16 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vqshl.s32 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vqshl.s32 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vqshl.s32 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vqshl.s64 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vqshl.s64 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vqshl.s64 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vqshl.u8 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vqshl.u8 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vqshl.u8 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vqshl.u16 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vqshl.u16 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vqshl.u16 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vqshl.u32 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vqshl.u32 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vqshl.u32 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vqshl.u64 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vqshl.u64 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vqshl.u64 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vqrshl.s8 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vqrshl.s8 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vqrshl.s8 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vqrshl.s16 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vqrshl.s16 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vqrshl.s16 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vqrshl.s32 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vqrshl.s32 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vqrshl.s32 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vqrshl.s64 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vqrshl.s64 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vqrshl.s64 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vqrshl.u8 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vqrshl.u8 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vqrshl.u8 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vqrshl.u16 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vqrshl.u16 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vqrshl.u16 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vqrshl.u32 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vqrshl.u32 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vqrshl.u32 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vqrshl.u64 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vqrshl.u64 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vqrshl.u64 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vqdmulh.s16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vqdmulh.s16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vqdmulh.s16 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vqdmulh.s16 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vqdmulh.s16 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vqdmulh.s16 q0, q1, q2
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #0
    bl load
    vqdmulh.s16 q0, q1, d2[1]
    bl show
    add r12, r10, #32
    bl load
    vqdmulh.s16 q0, q1, d2[1]
    bl show
    add r12, r10, #64
    bl load
    vqdmulh.s16 q0, q1, d2[1]
    bl show
    add r12, r10, #0
    bl load
    vqdmulh.s32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vqdmulh.s32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vqdmulh.s32 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vqdmulh.s32 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vqdmulh.s32 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vqdmulh.s32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vqdmulh.s32 q0, q1, d2[1]
    bl show
    add r12, r10, #32
    bl load
    vqdmulh.s32 q0, q1, d2[1]
    bl show
    add r12, r10, #64
    bl load
    vqdmulh.s32 q0, q1, d2[1]
    bl show
    add r12, r10, #0
    bl load
    vqrdmulh.s16 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vqrdmulh.s16 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vqrdmulh.s16 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vqrdmulh.s16 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vqrdmulh.s16 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vqrdmulh.s16 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vqrdmulh.s16 q0, q1, d2[1]
    bl show
    add r12, r10, #32
    bl load
    vqrdmulh.s16 q0, q1, d2[1]
    bl show
    add r12, r10, #64
    bl load
    vqrdmulh.s16 q0, q1, d2[1]
    bl show
    add r12, r10, #0
    bl load
    vqrdmulh.s32 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vqrdmulh.s32 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vqrdmulh.s32 q0, q1, q2
    bl show
    add r12, r11, #256
    bl load
    vqrdmulh.s32 q0, q1, q2
    bl show
    add r12, r11, #288
    bl load
    vqrdmulh.s32 q0, q1, q2
    bl show
    add r12, r11, #320
    bl load
    vqrdmulh.s32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vqrdmulh.s32 q0, q1, d2[1]
    bl show
    add r12, r10, #32
    bl load
    vqrdmulh.s32 q0, q1, d2[1]
    bl show
    add r12, r10, #64
    bl load
    vqrdmulh.s32 q0, q1, d2[1]
    bl show
    add r12, r10, #0
    bl load
    vmul.p8 q0, q1, q2
    bl show
    add r12, r10, #32
    bl load
    vmul.p8 q0, q1, q2
    bl show
    add r12, r10, #64
    bl load
    vmul.p8 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vrecps.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vrecps.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vrecps.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vrecps.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vrecps.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vrecps.f32 q0, q1, q2
    bl show
    add r12, r11, #0
    bl load
    vrsqrts.f32 q0, q1, q2
    bl show
    add r12, r11, #32
    bl load
    vrsqrts.f32 q0, q1, q2
    bl show
    add r12, r11, #64
    bl load
    vrsqrts.f32 q0, q1, q2
    bl show
    add r12, r11, #128
    bl load
    vrsqrts.f32 q0, q1, q2
    bl show
    add r12, r11, #160
    bl load
    vrsqrts.f32 q0, q1, q2
    bl show
    add r12, r11, #192
    bl load
    vrsqrts.f32 q0, q1, q2
    bl show
    add r12, r10, #0
    bl load
    vqabs.s8 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vqabs.s8 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vqabs.s8 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vqneg.s8 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vqneg.s8 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vqneg.s8 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vqabs.s16 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vqabs.s16 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vqabs.s16 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vqneg.s16 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vqneg.s16 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vqneg.s16 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vqabs.s32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vqabs.s32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vqabs.s32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vqneg.s32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vqneg.s32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vqneg.s32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vrecpe.u32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vrecpe.u32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vrecpe.u32 q0, q1
    bl show
    add r12, r11, #0
    bl load
    vrecpe.f32 q0, q1
    bl show
    add r12, r11, #32
    bl load
    vrecpe.f32 q0, q1
    bl show
    add r12, r11, #64
    bl load
    vrecpe.f32 q0, q1
    bl show
    add r12, r11, #128
    bl load
    vrecpe.f32 q0, q1
    bl show
    add r12, r11, #160
    bl load
    vrecpe.f32 q0, q1
    bl show
    add r12, r11, #192
    bl load
    vrecpe.f32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vrsqrte.u32 q0, q1
    bl show
    add r12, r10, #32
    bl load
    vrsqrte.u32 q0, q1
    bl show
    add r12, r10, #64
    bl load
    vrsqrte.u32 q0, q1
    bl show
    add r12, r11, #0
    bl load
    vrsqrte.f32 q0, q1
    bl show
    add r12, r11, #32
    bl load
    vrsqrte.f32 q0, q1
    bl show
    add r12, r11, #64
    bl load
    vrsqrte.f32 q0, q1
    bl show
    add r12, r11, #128
    bl load
    vrsqrte.f32 q0, q1
    bl show
    add r12, r11, #160
    bl load
    vrsqrte.f32 q0, q1
    bl show
    b 2f
    .ltorg
2:
    add r12, r11, #192
    bl load
    vrsqrte.f32 q0, q1
    bl show
    add r12, r10, #0
    bl load
    vqshl.s8 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vqshl.s8 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vqshl.s8 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vqshl.u8 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vqshl.u8 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vqshl.u8 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s8 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s8 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s8 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vqshl.s8 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshl.s8 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshl.s8 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshl.u8 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshl.u8 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshl.u8 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s8 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s8 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s8 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshl.s8 q0, q1, #7
    bl show
    add r12, r10, #32
    bl load
    vqshl.s8 q0, q1, #7
    bl show
    add r12, r10, #64
    bl load
    vqshl.s8 q0, q1, #7
    bl show
    add r12, r10, #0
    bl load
    vqshl.u8 q0, q1, #7
    bl show
    add r12, r10, #32
    bl load
    vqshl.u8 q0, q1, #7
    bl show
    add r12, r10, #64
    bl load
    vqshl.u8 q0, q1, #7
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s8 q0, q1, #7
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s8 q0, q1, #7
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s8 q0, q1, #7
    bl show
    add r12, r10, #0
    bl load
    vqshl.s16 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vqshl.s16 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vqshl.s16 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vqshl.u16 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vqshl.u16 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vqshl.u16 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s16 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s16 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s16 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vqshl.s16 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshl.s16 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshl.s16 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshl.u16 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshl.u16 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshl.u16 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s16 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s16 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s16 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshl.s16 q0, q1, #15
    bl show
    add r12, r10, #32
    bl load
    vqshl.s16 q0, q1, #15
    bl show
    add r12, r10, #64
    bl load
    vqshl.s16 q0, q1, #15
    bl show
    add r12, r10, #0
    bl load
    vqshl.u16 q0, q1, #15
    bl show
    add r12, r10, #32
    bl load
    vqshl.u16 q0, q1, #15
    bl show
    add r12, r10, #64
    bl load
    vqshl.u16 q0, q1, #15
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s16 q0, q1, #15
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s16 q0, q1, #15
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s16 q0, q1, #15
    bl show
    add r12, r10, #0
    bl load
    vqshl.s32 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vqshl.s32 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vqshl.s32 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vqshl.u32 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vqshl.u32 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vqshl.u32 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s32 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s32 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s32 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vqshl.s32 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshl.s32 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshl.s32 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshl.u32 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshl.u32 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshl.u32 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s32 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s32 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s32 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshl.s32 q0, q1, #31
    bl show
    add r12, r10, #32
    bl load
    vqshl.s32 q0, q1, #31
    bl show
    add r12, r10, #64
    bl load
    vqshl.s32 q0, q1, #31
    bl show
    add r12, r10, #0
    bl load
    vqshl.u32 q0, q1, #31
    bl show
    add r12, r10, #32
    bl load
    vqshl.u32 q0, q1, #31
    bl show
    add r12, r10, #64
    bl load
    vqshl.u32 q0, q1, #31
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s32 q0, q1, #31
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #32
    bl load
    vqshlu.s32 q0, q1, #31
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s32 q0, q1, #31
    bl show
    add r12, r10, #0
    bl load
    vqshl.s64 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vqshl.s64 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vqshl.s64 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vqshl.u64 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vqshl.u64 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vqshl.u64 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s64 q0, q1, #0
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s64 q0, q1, #0
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s64 q0, q1, #0
    bl show
    add r12, r10, #0
    bl load
    vqshl.s64 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshl.s64 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshl.s64 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshl.u64 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshl.u64 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshl.u64 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s64 q0, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s64 q0, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s64 q0, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshl.s64 q0, q1, #63
    bl show
    add r12, r10, #32
    bl load
    vqshl.s64 q0, q1, #63
    bl show
    add r12, r10, #64
    bl load
    vqshl.s64 q0, q1, #63
    bl show
    add r12, r10, #0
    bl load
    vqshl.u64 q0, q1, #63
    bl show
    add r12, r10, #32
    bl load
    vqshl.u64 q0, q1, #63
    bl show
    add r12, r10, #64
    bl load
    vqshl.u64 q0, q1, #63
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s64 q0, q1, #63
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s64 q0, q1, #63
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s64 q0, q1, #63
    bl show
    add r12, r11, #256
    bl load
    vrshl.s8 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vrshl.s8 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vrshl.s8 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vrshl.s16 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vrshl.s16 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vrshl.s16 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vrshl.s32 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vrshl.s32 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vrshl.s32 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vrshl.s64 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vrshl.s64 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vrshl.s64 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vrshl.u8 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vrshl.u8 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vrshl.u8 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vrshl.u16 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vrshl.u16 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vrshl.u16 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vrshl.u32 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vrshl.u32 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vrshl.u32 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vrshl.u64 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vrshl.u64 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vrshl.u64 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vqshl.s8 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vqshl.s8 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vqshl.s8 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vqshl.s16 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vqshl.s16 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vqshl.s16 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vqshl.s32 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vqshl.s32 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vqshl.s32 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vqshl.s64 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vqshl.s64 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vqshl.s64 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vqshl.u8 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vqshl.u8 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vqshl.u8 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vqshl.u16 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vqshl.u16 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vqshl.u16 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vqshl.u32 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vqshl.u32 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vqshl.u32 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vqshl.u64 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vqshl.u64 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vqshl.u64 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vqrshl.s8 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vqrshl.s8 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vqrshl.s8 d1, d3, d4
    bl show
    b 2f
    .ltorg
2:
    add r12, r11, #256
    bl load
    vqrshl.s16 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vqrshl.s16 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vqrshl.s16 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vqrshl.s32 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vqrshl.s32 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vqrshl.s32 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vqrshl.s64 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vqrshl.s64 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vqrshl.s64 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vqrshl.u8 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vqrshl.u8 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vqrshl.u8 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vqrshl.u16 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vqrshl.u16 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vqrshl.u16 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vqrshl.u32 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vqrshl.u32 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vqrshl.u32 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vqrshl.u64 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vqrshl.u64 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vqrshl.u64 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqdmulh.s16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqdmulh.s16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqdmulh.s16 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vqdmulh.s16 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vqdmulh.s16 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vqdmulh.s16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqdmulh.s16 d1, d3, d2[1]
    bl show
    add r12, r10, #32
    bl load
    vqdmulh.s16 d1, d3, d2[1]
    bl show
    add r12, r10, #64
    bl load
    vqdmulh.s16 d1, d3, d2[1]
    bl show
    add r12, r10, #0
    bl load
    vqdmulh.s32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqdmulh.s32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqdmulh.s32 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vqdmulh.s32 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vqdmulh.s32 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vqdmulh.s32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqdmulh.s32 d1, d3, d2[1]
    bl show
    add r12, r10, #32
    bl load
    vqdmulh.s32 d1, d3, d2[1]
    bl show
    add r12, r10, #64
    bl load
    vqdmulh.s32 d1, d3, d2[1]
    bl show
    add r12, r10, #0
    bl load
    vqrdmulh.s16 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqrdmulh.s16 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqrdmulh.s16 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vqrdmulh.s16 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vqrdmulh.s16 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vqrdmulh.s16 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqrdmulh.s16 d1, d3, d2[1]
    bl show
    add r12, r10, #32
    bl load
    vqrdmulh.s16 d1, d3, d2[1]
    bl show
    add r12, r10, #64
    bl load
    vqrdmulh.s16 d1, d3, d2[1]
    bl show
    add r12, r10, #0
    bl load
    vqrdmulh.s32 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqrdmulh.s32 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqrdmulh.s32 d1, d3, d4
    bl show
    add r12, r11, #256
    bl load
    vqrdmulh.s32 d1, d3, d4
    bl show
    add r12, r11, #288
    bl load
    vqrdmulh.s32 d1, d3, d4
    bl show
    add r12, r11, #320
    bl load
    vqrdmulh.s32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqrdmulh.s32 d1, d3, d2[1]
    bl show
    add r12, r10, #32
    bl load
    vqrdmulh.s32 d1, d3, d2[1]
    bl show
    add r12, r10, #64
    bl load
    vqrdmulh.s32 d1, d3, d2[1]
    bl show
    add r12, r10, #0
    bl load
    vmul.p8 d1, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmul.p8 d1, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmul.p8 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vrecps.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vrecps.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vrecps.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vrecps.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vrecps.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vrecps.f32 d1, d3, d4
    bl show
    add r12, r11, #0
    bl load
    vrsqrts.f32 d1, d3, d4
    bl show
    add r12, r11, #32
    bl load
    vrsqrts.f32 d1, d3, d4
    bl show
    add r12, r11, #64
    bl load
    vrsqrts.f32 d1, d3, d4
    bl show
    add r12, r11, #128
    bl load
    vrsqrts.f32 d1, d3, d4
    bl show
    add r12, r11, #160
    bl load
    vrsqrts.f32 d1, d3, d4
    bl show
    add r12, r11, #192
    bl load
    vrsqrts.f32 d1, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqabs.s8 d1, d3
    bl show
    add r12, r10, #32
    bl load
    vqabs.s8 d1, d3
    bl show
    add r12, r10, #64
    bl load
    vqabs.s8 d1, d3
    bl show
    add r12, r10, #0
    bl load
    vqneg.s8 d1, d3
    bl show
    add r12, r10, #32
    bl load
    vqneg.s8 d1, d3
    bl show
    add r12, r10, #64
    bl load
    vqneg.s8 d1, d3
    bl show
    add r12, r10, #0
    bl load
    vqabs.s16 d1, d3
    bl show
    add r12, r10, #32
    bl load
    vqabs.s16 d1, d3
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #64
    bl load
    vqabs.s16 d1, d3
    bl show
    add r12, r10, #0
    bl load
    vqneg.s16 d1, d3
    bl show
    add r12, r10, #32
    bl load
    vqneg.s16 d1, d3
    bl show
    add r12, r10, #64
    bl load
    vqneg.s16 d1, d3
    bl show
    add r12, r10, #0
    bl load
    vqabs.s32 d1, d3
    bl show
    add r12, r10, #32
    bl load
    vqabs.s32 d1, d3
    bl show
    add r12, r10, #64
    bl load
    vqabs.s32 d1, d3
    bl show
    add r12, r10, #0
    bl load
    vqneg.s32 d1, d3
    bl show
    add r12, r10, #32
    bl load
    vqneg.s32 d1, d3
    bl show
    add r12, r10, #64
    bl load
    vqneg.s32 d1, d3
    bl show
    add r12, r10, #0
    bl load
    vrecpe.u32 d1, d3
    bl show
    add r12, r10, #32
    bl load
    vrecpe.u32 d1, d3
    bl show
    add r12, r10, #64
    bl load
    vrecpe.u32 d1, d3
    bl show
    add r12, r11, #0
    bl load
    vrecpe.f32 d1, d3
    bl show
    add r12, r11, #32
    bl load
    vrecpe.f32 d1, d3
    bl show
    add r12, r11, #64
    bl load
    vrecpe.f32 d1, d3
    bl show
    add r12, r11, #128
    bl load
    vrecpe.f32 d1, d3
    bl show
    add r12, r11, #160
    bl load
    vrecpe.f32 d1, d3
    bl show
    add r12, r11, #192
    bl load
    vrecpe.f32 d1, d3
    bl show
    add r12, r10, #0
    bl load
    vrsqrte.u32 d1, d3
    bl show
    add r12, r10, #32
    bl load
    vrsqrte.u32 d1, d3
    bl show
    add r12, r10, #64
    bl load
    vrsqrte.u32 d1, d3
    bl show
    add r12, r11, #0
    bl load
    vrsqrte.f32 d1, d3
    bl show
    add r12, r11, #32
    bl load
    vrsqrte.f32 d1, d3
    bl show
    add r12, r11, #64
    bl load
    vrsqrte.f32 d1, d3
    bl show
    add r12, r11, #128
    bl load
    vrsqrte.f32 d1, d3
    bl show
    add r12, r11, #160
    bl load
    vrsqrte.f32 d1, d3
    bl show
    add r12, r11, #192
    bl load
    vrsqrte.f32 d1, d3
    bl show
    add r12, r10, #0
    bl load
    vqshl.s8 d1, d3, #0
    bl show
    add r12, r10, #32
    bl load
    vqshl.s8 d1, d3, #0
    bl show
    add r12, r10, #64
    bl load
    vqshl.s8 d1, d3, #0
    bl show
    add r12, r10, #0
    bl load
    vqshl.u8 d1, d3, #0
    bl show
    add r12, r10, #32
    bl load
    vqshl.u8 d1, d3, #0
    bl show
    add r12, r10, #64
    bl load
    vqshl.u8 d1, d3, #0
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s8 d1, d3, #0
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s8 d1, d3, #0
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s8 d1, d3, #0
    bl show
    add r12, r10, #0
    bl load
    vqshl.s8 d1, d3, #1
    bl show
    add r12, r10, #32
    bl load
    vqshl.s8 d1, d3, #1
    bl show
    add r12, r10, #64
    bl load
    vqshl.s8 d1, d3, #1
    bl show
    add r12, r10, #0
    bl load
    vqshl.u8 d1, d3, #1
    bl show
    add r12, r10, #32
    bl load
    vqshl.u8 d1, d3, #1
    bl show
    add r12, r10, #64
    bl load
    vqshl.u8 d1, d3, #1
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s8 d1, d3, #1
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s8 d1, d3, #1
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s8 d1, d3, #1
    bl show
    add r12, r10, #0
    bl load
    vqshl.s8 d1, d3, #7
    bl show
    add r12, r10, #32
    bl load
    vqshl.s8 d1, d3, #7
    bl show
    add r12, r10, #64
    bl load
    vqshl.s8 d1, d3, #7
    bl show
    add r12, r10, #0
    bl load
    vqshl.u8 d1, d3, #7
    bl show
    add r12, r10, #32
    bl load
    vqshl.u8 d1, d3, #7
    bl show
    add r12, r10, #64
    bl load
    vqshl.u8 d1, d3, #7
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s8 d1, d3, #7
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s8 d1, d3, #7
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s8 d1, d3, #7
    bl show
    add r12, r10, #0
    bl load
    vqshl.s16 d1, d3, #0
    bl show
    add r12, r10, #32
    bl load
    vqshl.s16 d1, d3, #0
    bl show
    add r12, r10, #64
    bl load
    vqshl.s16 d1, d3, #0
    bl show
    add r12, r10, #0
    bl load
    vqshl.u16 d1, d3, #0
    bl show
    add r12, r10, #32
    bl load
    vqshl.u16 d1, d3, #0
    bl show
    add r12, r10, #64
    bl load
    vqshl.u16 d1, d3, #0
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s16 d1, d3, #0
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s16 d1, d3, #0
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s16 d1, d3, #0
    bl show
    add r12, r10, #0
    bl load
    vqshl.s16 d1, d3, #1
    bl show
    add r12, r10, #32
    bl load
    vqshl.s16 d1, d3, #1
    bl show
    add r12, r10, #64
    bl load
    vqshl.s16 d1, d3, #1
    bl show
    add r12, r10, #0
    bl load
    vqshl.u16 d1, d3, #1
    bl show
    add r12, r10, #32
    bl load
    vqshl.u16 d1, d3, #1
    bl show
    add r12, r10, #64
    bl load
    vqshl.u16 d1, d3, #1
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s16 d1, d3, #1
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s16 d1, d3, #1
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s16 d1, d3, #1
    bl show
    add r12, r10, #0
    bl load
    vqshl.s16 d1, d3, #15
    bl show
    add r12, r10, #32
    bl load
    vqshl.s16 d1, d3, #15
    bl show
    add r12, r10, #64
    bl load
    vqshl.s16 d1, d3, #15
    bl show
    add r12, r10, #0
    bl load
    vqshl.u16 d1, d3, #15
    bl show
    add r12, r10, #32
    bl load
    vqshl.u16 d1, d3, #15
    bl show
    add r12, r10, #64
    bl load
    vqshl.u16 d1, d3, #15
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s16 d1, d3, #15
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #32
    bl load
    vqshlu.s16 d1, d3, #15
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s16 d1, d3, #15
    bl show
    add r12, r10, #0
    bl load
    vqshl.s32 d1, d3, #0
    bl show
    add r12, r10, #32
    bl load
    vqshl.s32 d1, d3, #0
    bl show
    add r12, r10, #64
    bl load
    vqshl.s32 d1, d3, #0
    bl show
    add r12, r10, #0
    bl load
    vqshl.u32 d1, d3, #0
    bl show
    add r12, r10, #32
    bl load
    vqshl.u32 d1, d3, #0
    bl show
    add r12, r10, #64
    bl load
    vqshl.u32 d1, d3, #0
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s32 d1, d3, #0
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s32 d1, d3, #0
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s32 d1, d3, #0
    bl show
    add r12, r10, #0
    bl load
    vqshl.s32 d1, d3, #1
    bl show
    add r12, r10, #32
    bl load
    vqshl.s32 d1, d3, #1
    bl show
    add r12, r10, #64
    bl load
    vqshl.s32 d1, d3, #1
    bl show
    add r12, r10, #0
    bl load
    vqshl.u32 d1, d3, #1
    bl show
    add r12, r10, #32
    bl load
    vqshl.u32 d1, d3, #1
    bl show
    add r12, r10, #64
    bl load
    vqshl.u32 d1, d3, #1
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s32 d1, d3, #1
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s32 d1, d3, #1
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s32 d1, d3, #1
    bl show
    add r12, r10, #0
    bl load
    vqshl.s32 d1, d3, #31
    bl show
    add r12, r10, #32
    bl load
    vqshl.s32 d1, d3, #31
    bl show
    add r12, r10, #64
    bl load
    vqshl.s32 d1, d3, #31
    bl show
    add r12, r10, #0
    bl load
    vqshl.u32 d1, d3, #31
    bl show
    add r12, r10, #32
    bl load
    vqshl.u32 d1, d3, #31
    bl show
    add r12, r10, #64
    bl load
    vqshl.u32 d1, d3, #31
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s32 d1, d3, #31
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s32 d1, d3, #31
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s32 d1, d3, #31
    bl show
    add r12, r10, #0
    bl load
    vqshl.s64 d1, d3, #0
    bl show
    add r12, r10, #32
    bl load
    vqshl.s64 d1, d3, #0
    bl show
    add r12, r10, #64
    bl load
    vqshl.s64 d1, d3, #0
    bl show
    add r12, r10, #0
    bl load
    vqshl.u64 d1, d3, #0
    bl show
    add r12, r10, #32
    bl load
    vqshl.u64 d1, d3, #0
    bl show
    add r12, r10, #64
    bl load
    vqshl.u64 d1, d3, #0
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s64 d1, d3, #0
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s64 d1, d3, #0
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s64 d1, d3, #0
    bl show
    add r12, r10, #0
    bl load
    vqshl.s64 d1, d3, #1
    bl show
    add r12, r10, #32
    bl load
    vqshl.s64 d1, d3, #1
    bl show
    add r12, r10, #64
    bl load
    vqshl.s64 d1, d3, #1
    bl show
    add r12, r10, #0
    bl load
    vqshl.u64 d1, d3, #1
    bl show
    add r12, r10, #32
    bl load
    vqshl.u64 d1, d3, #1
    bl show
    add r12, r10, #64
    bl load
    vqshl.u64 d1, d3, #1
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s64 d1, d3, #1
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s64 d1, d3, #1
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s64 d1, d3, #1
    bl show
    add r12, r10, #0
    bl load
    vqshl.s64 d1, d3, #63
    bl show
    add r12, r10, #32
    bl load
    vqshl.s64 d1, d3, #63
    bl show
    add r12, r10, #64
    bl load
    vqshl.s64 d1, d3, #63
    bl show
    add r12, r10, #0
    bl load
    vqshl.u64 d1, d3, #63
    bl show
    add r12, r10, #32
    bl load
    vqshl.u64 d1, d3, #63
    bl show
    add r12, r10, #64
    bl load
    vqshl.u64 d1, d3, #63
    bl show
    add r12, r10, #0
    bl load
    vqshlu.s64 d1, d3, #63
    bl show
    add r12, r10, #32
    bl load
    vqshlu.s64 d1, d3, #63
    bl show
    add r12, r10, #64
    bl load
    vqshlu.s64 d1, d3, #63
    bl show
    add r12, r10, #0
    bl load
    vqdmull.s16 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqdmull.s16 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqdmull.s16 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqdmull.s16 q0, d3, d3
    bl show
    add r12, r10, #32
    bl load
    vqdmull.s16 q0, d3, d3
    bl show
    add r12, r10, #64
    bl load
    vqdmull.s16 q0, d3, d3
    bl show
    add r12, r10, #0
    bl load
    vqdmull.s16 q1, d5, d2[1]
    bl show
    add r12, r10, #32
    bl load
    vqdmull.s16 q1, d5, d2[1]
    bl show
    add r12, r10, #64
    bl load
    vqdmull.s16 q1, d5, d2[1]
    bl show
    add r12, r10, #0
    bl load
    vqdmlal.s16 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqdmlal.s16 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqdmlal.s16 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqdmlal.s16 q0, d3, d3
    bl show
    add r12, r10, #32
    bl load
    vqdmlal.s16 q0, d3, d3
    bl show
    add r12, r10, #64
    bl load
    vqdmlal.s16 q0, d3, d3
    bl show
    add r12, r10, #0
    bl load
    vqdmlal.s16 q1, d5, d2[1]
    bl show
    add r12, r10, #32
    bl load
    vqdmlal.s16 q1, d5, d2[1]
    bl show
    add r12, r10, #64
    bl load
    vqdmlal.s16 q1, d5, d2[1]
    bl show
    add r12, r10, #0
    bl load
    vqdmlsl.s16 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqdmlsl.s16 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqdmlsl.s16 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqdmlsl.s16 q0, d3, d3
    bl show
    add r12, r10, #32
    bl load
    vqdmlsl.s16 q0, d3, d3
    bl show
    add r12, r10, #64
    bl load
    vqdmlsl.s16 q0, d3, d3
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #0
    bl load
    vqdmlsl.s16 q1, d5, d2[1]
    bl show
    add r12, r10, #32
    bl load
    vqdmlsl.s16 q1, d5, d2[1]
    bl show
    add r12, r10, #64
    bl load
    vqdmlsl.s16 q1, d5, d2[1]
    bl show
    add r12, r10, #0
    bl load
    vqdmull.s32 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqdmull.s32 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqdmull.s32 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqdmull.s32 q0, d3, d3
    bl show
    add r12, r10, #32
    bl load
    vqdmull.s32 q0, d3, d3
    bl show
    add r12, r10, #64
    bl load
    vqdmull.s32 q0, d3, d3
    bl show
    add r12, r10, #0
    bl load
    vqdmull.s32 q1, d5, d2[1]
    bl show
    add r12, r10, #32
    bl load
    vqdmull.s32 q1, d5, d2[1]
    bl show
    add r12, r10, #64
    bl load
    vqdmull.s32 q1, d5, d2[1]
    bl show
    add r12, r10, #0
    bl load
    vqdmlal.s32 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqdmlal.s32 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqdmlal.s32 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqdmlal.s32 q0, d3, d3
    bl show
    add r12, r10, #32
    bl load
    vqdmlal.s32 q0, d3, d3
    bl show
    add r12, r10, #64
    bl load
    vqdmlal.s32 q0, d3, d3
    bl show
    add r12, r10, #0
    bl load
    vqdmlal.s32 q1, d5, d2[1]
    bl show
    add r12, r10, #32
    bl load
    vqdmlal.s32 q1, d5, d2[1]
    bl show
    add r12, r10, #64
    bl load
    vqdmlal.s32 q1, d5, d2[1]
    bl show
    add r12, r10, #0
    bl load
    vqdmlsl.s32 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vqdmlsl.s32 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vqdmlsl.s32 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vqdmlsl.s32 q0, d3, d3
    bl show
    add r12, r10, #32
    bl load
    vqdmlsl.s32 q0, d3, d3
    bl show
    add r12, r10, #64
    bl load
    vqdmlsl.s32 q0, d3, d3
    bl show
    add r12, r10, #0
    bl load
    vqdmlsl.s32 q1, d5, d2[1]
    bl show
    add r12, r10, #32
    bl load
    vqdmlsl.s32 q1, d5, d2[1]
    bl show
    add r12, r10, #64
    bl load
    vqdmlsl.s32 q1, d5, d2[1]
    bl show
    add r12, r10, #0
    bl load
    vmull.p8 q0, d3, d4
    bl show
    add r12, r10, #32
    bl load
    vmull.p8 q0, d3, d4
    bl show
    add r12, r10, #64
    bl load
    vmull.p8 q0, d3, d4
    bl show
    add r12, r10, #0
    bl load
    vaddhn.i16 d1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vaddhn.i16 d1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vaddhn.i16 d1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vsubhn.i16 d1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vsubhn.i16 d1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vsubhn.i16 d1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vraddhn.i16 d1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vraddhn.i16 d1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vraddhn.i16 d1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vrsubhn.i16 d1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vrsubhn.i16 d1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vrsubhn.i16 d1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vqshrn.s16 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshrn.s16 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshrn.s16 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshrn.u16 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshrn.u16 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshrn.u16 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqrshrn.s16 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqrshrn.s16 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqrshrn.s16 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqrshrn.u16 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqrshrn.u16 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqrshrn.u16 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshrun.s16 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshrun.s16 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshrun.s16 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqrshrun.s16 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqrshrun.s16 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqrshrun.s16 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshrn.s16 d1, q1, #7
    bl show
    add r12, r10, #32
    bl load
    vqshrn.s16 d1, q1, #7
    bl show
    add r12, r10, #64
    bl load
    vqshrn.s16 d1, q1, #7
    bl show
    add r12, r10, #0
    bl load
    vqshrn.u16 d1, q1, #7
    bl show
    add r12, r10, #32
    bl load
    vqshrn.u16 d1, q1, #7
    bl show
    add r12, r10, #64
    bl load
    vqshrn.u16 d1, q1, #7
    bl show
    add r12, r10, #0
    bl load
    vqrshrn.s16 d1, q1, #7
    bl show
    add r12, r10, #32
    bl load
    vqrshrn.s16 d1, q1, #7
    bl show
    add r12, r10, #64
    bl load
    vqrshrn.s16 d1, q1, #7
    bl show
    add r12, r10, #0
    bl load
    vqrshrn.u16 d1, q1, #7
    bl show
    add r12, r10, #32
    bl load
    vqrshrn.u16 d1, q1, #7
    bl show
    add r12, r10, #64
    bl load
    vqrshrn.u16 d1, q1, #7
    bl show
    add r12, r10, #0
    bl load
    vqshrun.s16 d1, q1, #7
    bl show
    add r12, r10, #32
    bl load
    vqshrun.s16 d1, q1, #7
    bl show
    add r12, r10, #64
    bl load
    vqshrun.s16 d1, q1, #7
    bl show
    add r12, r10, #0
    bl load
    vqrshrun.s16 d1, q1, #7
    bl show
    add r12, r10, #32
    bl load
    vqrshrun.s16 d1, q1, #7
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #64
    bl load
    vqrshrun.s16 d1, q1, #7
    bl show
    add r12, r10, #0
    bl load
    vqshrn.s16 d1, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vqshrn.s16 d1, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vqshrn.s16 d1, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vqshrn.u16 d1, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vqshrn.u16 d1, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vqshrn.u16 d1, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vqrshrn.s16 d1, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vqrshrn.s16 d1, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vqrshrn.s16 d1, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vqrshrn.u16 d1, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vqrshrn.u16 d1, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vqrshrn.u16 d1, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vqshrun.s16 d1, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vqshrun.s16 d1, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vqshrun.s16 d1, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vqrshrun.s16 d1, q1, #8
    bl show
    add r12, r10, #32
    bl load
    vqrshrun.s16 d1, q1, #8
    bl show
    add r12, r10, #64
    bl load
    vqrshrun.s16 d1, q1, #8
    bl show
    add r12, r10, #0
    bl load
    vaddhn.i32 d1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vaddhn.i32 d1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vaddhn.i32 d1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vsubhn.i32 d1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vsubhn.i32 d1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vsubhn.i32 d1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vraddhn.i32 d1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vraddhn.i32 d1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vraddhn.i32 d1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vrsubhn.i32 d1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vrsubhn.i32 d1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vrsubhn.i32 d1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vqshrn.s32 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshrn.s32 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshrn.s32 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshrn.u32 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshrn.u32 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshrn.u32 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqrshrn.s32 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqrshrn.s32 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqrshrn.s32 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqrshrn.u32 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqrshrn.u32 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqrshrn.u32 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshrun.s32 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshrun.s32 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshrun.s32 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqrshrun.s32 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqrshrun.s32 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqrshrun.s32 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshrn.s32 d1, q1, #15
    bl show
    add r12, r10, #32
    bl load
    vqshrn.s32 d1, q1, #15
    bl show
    add r12, r10, #64
    bl load
    vqshrn.s32 d1, q1, #15
    bl show
    add r12, r10, #0
    bl load
    vqshrn.u32 d1, q1, #15
    bl show
    add r12, r10, #32
    bl load
    vqshrn.u32 d1, q1, #15
    bl show
    add r12, r10, #64
    bl load
    vqshrn.u32 d1, q1, #15
    bl show
    add r12, r10, #0
    bl load
    vqrshrn.s32 d1, q1, #15
    bl show
    add r12, r10, #32
    bl load
    vqrshrn.s32 d1, q1, #15
    bl show
    add r12, r10, #64
    bl load
    vqrshrn.s32 d1, q1, #15
    bl show
    add r12, r10, #0
    bl load
    vqrshrn.u32 d1, q1, #15
    bl show
    add r12, r10, #32
    bl load
    vqrshrn.u32 d1, q1, #15
    bl show
    add r12, r10, #64
    bl load
    vqrshrn.u32 d1, q1, #15
    bl show
    add r12, r10, #0
    bl load
    vqshrun.s32 d1, q1, #15
    bl show
    add r12, r10, #32
    bl load
    vqshrun.s32 d1, q1, #15
    bl show
    add r12, r10, #64
    bl load
    vqshrun.s32 d1, q1, #15
    bl show
    add r12, r10, #0
    bl load
    vqrshrun.s32 d1, q1, #15
    bl show
    add r12, r10, #32
    bl load
    vqrshrun.s32 d1, q1, #15
    bl show
    add r12, r10, #64
    bl load
    vqrshrun.s32 d1, q1, #15
    bl show
    add r12, r10, #0
    bl load
    vqshrn.s32 d1, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vqshrn.s32 d1, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vqshrn.s32 d1, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vqshrn.u32 d1, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vqshrn.u32 d1, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vqshrn.u32 d1, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vqrshrn.s32 d1, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vqrshrn.s32 d1, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vqrshrn.s32 d1, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vqrshrn.u32 d1, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vqrshrn.u32 d1, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vqrshrn.u32 d1, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vqshrun.s32 d1, q1, #16
    bl show
    b 2f
    .ltorg
2:
    add r12, r10, #32
    bl load
    vqshrun.s32 d1, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vqshrun.s32 d1, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vqrshrun.s32 d1, q1, #16
    bl show
    add r12, r10, #32
    bl load
    vqrshrun.s32 d1, q1, #16
    bl show
    add r12, r10, #64
    bl load
    vqrshrun.s32 d1, q1, #16
    bl show
    add r12, r10, #0
    bl load
    vaddhn.i64 d1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vaddhn.i64 d1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vaddhn.i64 d1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vsubhn.i64 d1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vsubhn.i64 d1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vsubhn.i64 d1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vraddhn.i64 d1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vraddhn.i64 d1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vraddhn.i64 d1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vrsubhn.i64 d1, q1, q0
    bl show
    add r12, r10, #32
    bl load
    vrsubhn.i64 d1, q1, q0
    bl show
    add r12, r10, #64
    bl load
    vrsubhn.i64 d1, q1, q0
    bl show
    add r12, r10, #0
    bl load
    vqshrn.s64 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshrn.s64 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshrn.s64 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshrn.u64 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshrn.u64 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshrn.u64 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqrshrn.s64 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqrshrn.s64 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqrshrn.s64 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqrshrn.u64 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqrshrn.u64 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqrshrn.u64 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshrun.s64 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqshrun.s64 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqshrun.s64 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqrshrun.s64 d1, q1, #1
    bl show
    add r12, r10, #32
    bl load
    vqrshrun.s64 d1, q1, #1
    bl show
    add r12, r10, #64
    bl load
    vqrshrun.s64 d1, q1, #1
    bl show
    add r12, r10, #0
    bl load
    vqshrn.s64 d1, q1, #31
    bl show
    add r12, r10, #32
    bl load
    vqshrn.s64 d1, q1, #31
    bl show
    add r12, r10, #64
    bl load
    vqshrn.s64 d1, q1, #31
    bl show
    add r12, r10, #0
    bl load
    vqshrn.u64 d1, q1, #31
    bl show
    add r12, r10, #32
    bl load
    vqshrn.u64 d1, q1, #31
    bl show
    add r12, r10, #64
    bl load
    vqshrn.u64 d1, q1, #31
    bl show
    add r12, r10, #0
    bl load
    vqrshrn.s64 d1, q1, #31
    bl show
    add r12, r10, #32
    bl load
    vqrshrn.s64 d1, q1, #31
    bl show
    add r12, r10, #64
    bl load
    vqrshrn.s64 d1, q1, #31
    bl show
    add r12, r10, #0
    bl load
    vqrshrn.u64 d1, q1, #31
    bl show
    add r12, r10, #32
    bl load
    vqrshrn.u64 d1, q1, #31
    bl show
    add r12, r10, #64
    bl load
    vqrshrn.u64 d1, q1, #31
    bl show
    add r12, r10, #0
    bl load
    vqshrun.s64 d1, q1, #31
    bl show
    add r12, r10, #32
    bl load
    vqshrun.s64 d1, q1, #31
    bl show
    add r12, r10, #64
    bl load
    vqshrun.s64 d1, q1, #31
    bl show
    add r12, r10, #0
    bl load
    vqrshrun.s64 d1, q1, #31
    bl show
    add r12, r10, #32
    bl load
    vqrshrun.s64 d1, q1, #31
    bl show
    add r12, r10, #64
    bl load
    vqrshrun.s64 d1, q1, #31
    bl show
    add r12, r10, #0
    bl load
    vqshrn.s64 d1, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vqshrn.s64 d1, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vqshrn.s64 d1, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vqshrn.u64 d1, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vqshrn.u64 d1, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vqshrn.u64 d1, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vqrshrn.s64 d1, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vqrshrn.s64 d1, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vqrshrn.s64 d1, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vqrshrn.u64 d1, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vqrshrn.u64 d1, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vqrshrn.u64 d1, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vqshrun.s64 d1, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vqshrun.s64 d1, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vqshrun.s64 d1, q1, #32
    bl show
    add r12, r10, #0
    bl load
    vqrshrun.s64 d1, q1, #32
    bl show
    add r12, r10, #32
    bl load
    vqrshrun.s64 d1, q1, #32
    bl show
    add r12, r10, #64
    bl load
    vqrshrun.s64 d1, q1, #32
    bl show
    mov r0, #0
    vpop {d8-d15}
    pop {r4-r11, pc}
@ Fills d0-d7 from r12, with d6 and d7 repeating d0 and d1.
load:
    vldm r12, {d0-d3}
    vldr d4, [r12, #32]
    vldr d5, [r12, #40]
    vmov d6, d0
    vmov d7, d1
    mov r4, #0x81
    ldr r5, =ints + 4
    mov r7, r5
    mov r9, #12
    ldr r8, =scratch + 24
    vstm r8, {d2-d5}
    bx lr
@ Prints d0-d5 and r4 folded into 64 bits.
show:
    vpush {d0-d5}
    mov r0, r4
    mov r1, #0
    mov r2, #6
1:
    pop {r3, r6}
    eor r0, r3, r0, ror #7
    eor r1, r6, r1, ror #11
    subs r2, r2, #1
    bne 1b
    ldr r2, =hexbuf + 16
    mov r3, #16
2:
    and r6, r0, #15
    cmp r6, #10
    addlo r6, r6, #48
    addhs r6, r6, #87
    strb r6, [r2, #-1]!
    lsr r0, r0, #4
    subs r3, r3, #1
    cmp r3, #8
    moveq r0, r1
    cmp r3, #0
    bne 2b
    mov r0, #1
    ldr r1, =hexbuf
    mov r2, #17
    mov r7, #4
    svc #0
    bx lr

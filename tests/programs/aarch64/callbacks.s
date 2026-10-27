	.text
	.file	"callbacks.c"
	.globl	f0                              // -- Begin function f0
	.p2align	2
	.type	f0,@function
f0:                                     // @f0
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	ldr	w8, [x1]
	stp	x22, x21, [sp, #16]             // 16-byte Folded Spill
	mov	w21, w2
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x19, x1
	mov	x20, x0
	cmp	w8, #899
	mov	x29, sp
	b.gt	.LBB0_4
// %bb.1:
	mov	w9, #5                          // =0x5
	mov	x10, x19
.LBB0_2:                                // =>This Inner Loop Header: Depth=1
	ldr	w11, [x10]
	and	w12, w8, w9
	add	w22, w8, #1
	eor	w11, w11, w12
	str	w11, [x10]
	ldr	x10, [x10, #8]
	cbz	x10, .LBB0_5
// %bb.3:                               //   in Loop: Header=BB0_2 Depth=1
	cmp	w8, #899
	mov	w8, w22
	b.lt	.LBB0_2
	b	.LBB0_5
.LBB0_4:
	mov	w22, w8
.LBB0_5:
	cmp	w21, #0
	b.le	.LBB0_8
// %bb.6:
	ldr	x8, [x20]
	subs	w2, w21, #1
	mov	x0, x20
	mov	x1, x19
	blr	x8
	cmp	w21, #1
	add	w22, w0, w22
	b.eq	.LBB0_8
// %bb.7:
	and	w8, w22, #0x3
	sub	w2, w21, #2
	mov	x0, x20
	add	x8, x20, w8, uxtw #3
	mov	x1, x19
	ldr	x8, [x8, #72]
	blr	x8
	add	w22, w0, w22
.LBB0_8:
	and	w8, w22, #0x3
	ldr	w9, [x19]
	subs	w2, w21, #1
	add	w8, w8, #2
	add	x8, x20, w8, uxtw #2
	ldr	w10, [x8, #36]
	add	w9, w10, w9
	str	w9, [x8, #36]
	b.lt	.LBB0_10
// %bb.9:
	ldr	x8, [x20]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	add	w22, w0, w22
.LBB0_10:
	and	w0, w22, #0x3ff
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	ret
.Lfunc_end0:
	.size	f0, .Lfunc_end0-f0
                                        // -- End function
	.globl	m0                              // -- Begin function m0
	.p2align	2
	.type	m0,@function
m0:                                     // @m0
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	ldr	w8, [x0, #32]
	stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
	mov	x19, x1
	mov	x29, sp
	add	w9, w8, #1
	cmp	w8, #40
	str	w9, [x0, #32]
	b.gt	.LBB1_2
// %bb.1:
	mov	x20, x0
	mov	w0, #48                         // =0x30
	bl	malloc
	ldp	q2, q0, [x19, #16]
	ldr	q1, [x19]
	str	q1, [x0]
	stp	q2, q0, [x0, #16]
	ldr	x8, [x20, #8]
	str	wzr, [x0]
	str	x0, [x20, #24]
	stp	x19, x8, [x0, #8]
	mov	x19, x0
.LBB1_2:
	mov	x0, x19
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	ret
.Lfunc_end1:
	.size	m0, .Lfunc_end1-m0
                                        // -- End function
	.globl	f1                              // -- Begin function f1
	.p2align	2
	.type	f1,@function
f1:                                     // @f1
// %bb.0:
	stp	x29, x30, [sp, #-64]!           // 16-byte Folded Spill
	ldr	w8, [x1]
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	mov	x29, sp
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	subs	w19, w2, #2
	add	w22, w8, #1
	str	x23, [sp, #16]                  // 8-byte Folded Spill
	b.lt	.LBB2_2
// %bb.1:
	ldr	x8, [x0, #64]
	mov	w2, w19
	mov	x20, x0
	blr	x8
	ldr	w8, [x0]
	and	w9, w22, #0xf
	and	w10, w22, #0x3
	add	x23, x20, #72
	mov	x21, x0
	mov	w2, w19
	add	w8, w8, w9
	ldr	x9, [x23, w10, uxtw #3]
	mov	x1, x21
	str	w8, [x0]
	mov	x0, x20
	blr	x9
	add	w22, w0, w22
	mov	x0, x20
	mov	x1, x21
	and	w8, w22, #0x3
	mov	w2, w19
	ldr	x8, [x23, w8, uxtw #3]
	blr	x8
	mov	x1, x21
	add	w22, w0, w22
.LBB2_2:
	cmp	w22, #899
	b.gt	.LBB2_6
// %bb.3:
	mov	w8, #38                         // =0x26
.LBB2_4:                                // =>This Inner Loop Header: Depth=1
	ldr	w9, [x1]
	and	w10, w22, w8
	eor	w9, w9, w10
	str	w9, [x1]
	ldr	x1, [x1, #8]
	add	w9, w22, #1
	cbz	x1, .LBB2_7
// %bb.5:                               //   in Loop: Header=BB2_4 Depth=1
	cmp	w22, #899
	mov	w22, w9
	b.lt	.LBB2_4
	b	.LBB2_7
.LBB2_6:
	mov	w9, w22
.LBB2_7:
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	and	w0, w9, #0x3ff
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldr	x23, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #64             // 16-byte Folded Reload
	ret
.Lfunc_end2:
	.size	f1, .Lfunc_end2-f1
                                        // -- End function
	.globl	m1                              // -- Begin function m1
	.p2align	2
	.type	m1,@function
m1:                                     // @m1
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	ldr	w8, [x0, #32]
	stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
	mov	x19, x1
	mov	x29, sp
	add	w9, w8, #1
	cmp	w8, #40
	str	w9, [x0, #32]
	b.gt	.LBB3_2
// %bb.1:
	mov	x20, x0
	mov	w0, #48                         // =0x30
	bl	malloc
	ldp	q2, q0, [x19, #16]
	mov	w8, #1                          // =0x1
	ldr	q1, [x19]
	stp	q2, q0, [x0, #16]
	str	q1, [x0]
	str	w8, [x0]
	ldr	x8, [x20, #8]
	str	x0, [x20, #24]
	stp	x19, x8, [x0, #8]
	mov	x19, x0
.LBB3_2:
	mov	x0, x19
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	ret
.Lfunc_end3:
	.size	m1, .Lfunc_end3-m1
                                        // -- End function
	.globl	f2                              // -- Begin function f2
	.p2align	2
	.type	f2,@function
f2:                                     // @f2
// %bb.0:
	stp	x29, x30, [sp, #-64]!           // 16-byte Folded Spill
	ldr	w9, [x1]
	stp	x24, x23, [sp, #16]             // 16-byte Folded Spill
	mov	x29, sp
	ldr	w10, [x0, #32]
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	subs	w21, w2, #2
	add	w23, w9, #2
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	mov	w20, w2
	and	w24, w23, #0x3
	add	w10, w23, w10
	mov	x19, x0
	add	w8, w24, #1
	str	w10, [x1, #24]
	add	x11, x0, w8, uxtw #2
	ldr	w10, [x11, #36]
	add	w9, w10, w9
	str	w9, [x11, #36]
	b.lt	.LBB4_2
// %bb.1:
	ldr	x8, [x19, #64]
	mov	x0, x19
	mov	w2, w21
	blr	x8
	add	x8, x19, w24, uxtw #3
	ldr	w9, [x0]
	and	w10, w23, #0xf
	mov	x22, x0
	mov	w2, w21
	add	w9, w9, w10
	ldr	x8, [x8, #72]
	mov	x1, x22
	str	w9, [x0]
	mov	x0, x19
	blr	x8
	add	w23, w0, w23
	ldr	w8, [x22]
	mov	x1, x22
	and	w9, w23, #0x3
	add	w9, w9, #1
	add	x9, x19, w9, uxtw #2
	ldr	w10, [x9, #36]
	add	w8, w10, w8
	str	w8, [x9, #36]
	b	.LBB4_3
.LBB4_2:
	add	x8, x19, x8, lsl #2
	ldr	w9, [x1]
	cmp	w20, #1
	ldr	w10, [x8, #36]
	add	w9, w10, w9
	str	w9, [x8, #36]
	b.ne	.LBB4_10
.LBB4_3:
	ldr	x8, [x1, #8]
	cbz	x8, .LBB4_5
// %bb.4:
	ldr	x9, [x1, #16]
	sub	w2, w20, #1
	mov	x0, x19
	mov	x21, x1
	mov	x1, x8
	blr	x9
	mov	x1, x21
	mov	w8, #1                          // =0x1
	add	w23, w0, w23
	tbnz	w23, #0, .LBB4_6
	b	.LBB4_7
.LBB4_5:
	mov	w8, #1                          // =0x1
	tbz	w23, #0, .LBB4_7
.LBB4_6:
	and	w9, w23, #0xff
	mov	w10, #171                       // =0xab
	mul	w9, w9, w10
	mov	w10, #6                         // =0x6
	lsr	w9, w9, #10
	msub	w9, w9, w10, w23
	adrp	x10, F
	add	x10, x10, :lo12:F
	and	x9, x9, #0xff
	ldr	x9, [x10, x9, lsl #3]
	str	x9, [x19]
.LBB4_7:
	cbz	w8, .LBB4_9
// %bb.8:
	ldr	x8, [x19]
	sub	w2, w20, #1
	mov	x0, x19
	blr	x8
	add	w23, w0, w23
.LBB4_9:
	and	w0, w23, #0x3ff
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #64             // 16-byte Folded Reload
	ret
.LBB4_10:
	mov	w8, wzr
	tbnz	w23, #0, .LBB4_6
	b	.LBB4_7
.Lfunc_end4:
	.size	f2, .Lfunc_end4-f2
                                        // -- End function
	.globl	m2                              // -- Begin function m2
	.p2align	2
	.type	m2,@function
m2:                                     // @m2
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	ldr	w8, [x0, #32]
	stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
	mov	x19, x1
	mov	x29, sp
	add	w9, w8, #1
	cmp	w8, #40
	str	w9, [x0, #32]
	b.gt	.LBB5_2
// %bb.1:
	mov	x20, x0
	mov	w0, #48                         // =0x30
	bl	malloc
	ldp	q2, q0, [x19, #16]
	mov	w8, #2                          // =0x2
	ldr	q1, [x19]
	stp	q2, q0, [x0, #16]
	str	q1, [x0]
	str	w8, [x0]
	ldr	x8, [x20, #8]
	str	x0, [x20, #24]
	stp	x19, x8, [x0, #8]
	mov	x19, x0
.LBB5_2:
	mov	x0, x19
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	ret
.Lfunc_end5:
	.size	m2, .Lfunc_end5-m2
                                        // -- End function
	.globl	f3                              // -- Begin function f3
	.p2align	2
	.type	f3,@function
f3:                                     // @f3
// %bb.0:
	stp	x29, x30, [sp, #-64]!           // 16-byte Folded Spill
	str	x23, [sp, #16]                  // 8-byte Folded Spill
	ldr	w23, [x1]
	mov	x29, sp
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	mov	w21, w2
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	mov	x19, x0
	subs	w20, w2, #2
	add	w22, w23, #3
	b.ge	.LBB6_12
// %bb.1:
	tbnz	w22, #3, .LBB6_13
.LBB6_2:
	cmp	w23, #896
	b.gt	.LBB6_14
.LBB6_3:
	mov	x9, x1
.LBB6_4:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [x9]
	and	w10, w22, #0x3f
	eor	w8, w8, w10
	str	w8, [x9]
	ldr	x9, [x9, #8]
	add	w8, w22, #1
	cbz	x9, .LBB6_6
// %bb.5:                               //   in Loop: Header=BB6_4 Depth=1
	cmp	w22, #899
	mov	w22, w8
	b.lt	.LBB6_4
.LBB6_6:
	cmp	w8, #899
	b.gt	.LBB6_15
.LBB6_7:
	mov	x9, x1
.LBB6_8:                                // =>This Inner Loop Header: Depth=1
	ldr	w10, [x9]
	and	w11, w8, #0x1c
	add	w22, w8, #1
	eor	w10, w10, w11
	str	w10, [x9]
	ldr	x9, [x9, #8]
	cbz	x9, .LBB6_10
// %bb.9:                               //   in Loop: Header=BB6_8 Depth=1
	cmp	w8, #899
	mov	w8, w22
	b.lt	.LBB6_8
.LBB6_10:
	subs	w21, w21, #1
	b.le	.LBB6_16
.LBB6_11:
	ldr	x8, [x19, #64]
	mov	x0, x19
	mov	w2, w20
	blr	x8
	ldr	w8, [x0]
	and	w9, w22, #0xf
	mov	x1, x0
	add	w8, w8, w9
	str	w8, [x0]
	b	.LBB6_17
.LBB6_12:
	ldr	x8, [x19, #64]
	mov	x0, x19
	mov	w2, w20
	blr	x8
	ldr	w8, [x0]
	and	w9, w22, #0xf
	mov	x1, x0
	add	w8, w8, w9
	str	w8, [x0]
	tbz	w22, #3, .LBB6_2
.LBB6_13:
	and	w8, w22, #0xff
	mov	w9, #171                        // =0xab
	mul	w8, w8, w9
	mov	w9, #6                          // =0x6
	lsr	w8, w8, #10
	msub	w8, w8, w9, w22
	adrp	x9, F
	add	x9, x9, :lo12:F
	and	x8, x8, #0xff
	ldr	x8, [x9, x8, lsl #3]
	str	x8, [x19]
	cmp	w23, #896
	b.le	.LBB6_3
.LBB6_14:
	mov	w8, w22
	cmp	w8, #899
	b.le	.LBB6_7
.LBB6_15:
	mov	w22, w8
	subs	w21, w21, #1
	b.gt	.LBB6_11
.LBB6_16:
	b.ne	.LBB6_19
.LBB6_17:
	ldr	x0, [x19, #16]
	cbz	x0, .LBB6_19
// %bb.18:
	ldr	x8, [x0, #8]
	mov	w2, w21
	blr	x8
	add	w22, w0, w22
.LBB6_19:
	and	w0, w22, #0x3ff
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldr	x23, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #64             // 16-byte Folded Reload
	ret
.Lfunc_end6:
	.size	f3, .Lfunc_end6-f3
                                        // -- End function
	.globl	m3                              // -- Begin function m3
	.p2align	2
	.type	m3,@function
m3:                                     // @m3
// %bb.0:
	ldr	w9, [x1, #28]
	ldr	w10, [x1]
	mov	w11, #43691                     // =0xaaab
	movk	w11, #43690, lsl #16
	mov	w12, #6                         // =0x6
	mov	x8, x0
	and	w9, w9, #0x7
	mov	x0, x1
	add	w9, w10, w9
	add	w10, w9, w2
	str	w9, [x1]
	umull	x11, w10, w11
	lsr	x11, x11, #34
	msub	w10, w11, w12, w10
	adrp	x11, M
	add	x11, x11, :lo12:M
	ldr	x10, [x11, w10, uxtw #3]
	str	x10, [x8, #64]
	ret
.Lfunc_end7:
	.size	m3, .Lfunc_end7-m3
                                        // -- End function
	.globl	f4                              // -- Begin function f4
	.p2align	2
	.type	f4,@function
f4:                                     // @f4
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	ldr	w8, [x1]
	stp	x22, x21, [sp, #16]             // 16-byte Folded Spill
	mov	w21, w2
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x19, x1
	mov	x20, x0
	subs	w2, w2, #1
	add	w22, w8, #4
	mov	x29, sp
	b.lt	.LBB8_2
// %bb.1:
	ldr	x8, [x20]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	add	w22, w0, w22
.LBB8_2:
	tbz	w22, #3, .LBB8_4
// %bb.3:
	and	w8, w22, #0xff
	mov	w9, #171                        // =0xab
	mul	w8, w8, w9
	mov	w9, #6                          // =0x6
	lsr	w8, w8, #10
	msub	w8, w8, w9, w22
	adrp	x9, F
	add	x9, x9, :lo12:F
	and	x8, x8, #0xff
	ldr	x8, [x9, x8, lsl #3]
	str	x8, [x20]
.LBB8_4:
	subs	w2, w21, #1
	b.lt	.LBB8_7
// %bb.5:
	ldr	x8, [x20]
	mov	x0, x20
	mov	x1, x19
	blr	x8
	cmp	w21, #1
	add	w22, w0, w22
	b.eq	.LBB8_7
// %bb.6:
	and	w8, w22, #0x3
	sub	w2, w21, #2
	mov	x0, x20
	add	x8, x20, w8, uxtw #3
	mov	x1, x19
	ldr	x8, [x8, #72]
	blr	x8
	add	w22, w0, w22
.LBB8_7:
	and	w8, w22, #0x3
	ldr	w9, [x19]
	and	w0, w22, #0x3ff
	add	w8, w8, #1
	ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
	add	x8, x20, w8, uxtw #2
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldr	w10, [x8, #36]
	add	w9, w10, w9
	str	w9, [x8, #36]
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	ret
.Lfunc_end8:
	.size	f4, .Lfunc_end8-f4
                                        // -- End function
	.globl	m4                              // -- Begin function m4
	.p2align	2
	.type	m4,@function
m4:                                     // @m4
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	ldr	w8, [x0, #32]
	stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
	mov	x19, x1
	mov	x29, sp
	add	w9, w8, #1
	cmp	w8, #40
	str	w9, [x0, #32]
	b.gt	.LBB9_2
// %bb.1:
	mov	x20, x0
	mov	w0, #48                         // =0x30
	bl	malloc
	ldp	q2, q0, [x19, #16]
	mov	w8, #4                          // =0x4
	ldr	q1, [x19]
	stp	q2, q0, [x0, #16]
	str	q1, [x0]
	str	w8, [x0]
	ldr	x8, [x20, #8]
	str	x0, [x20, #24]
	stp	x19, x8, [x0, #8]
	mov	x19, x0
.LBB9_2:
	mov	x0, x19
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	ret
.Lfunc_end9:
	.size	m4, .Lfunc_end9-m4
                                        // -- End function
	.globl	f5                              // -- Begin function f5
	.p2align	2
	.type	f5,@function
f5:                                     // @f5
// %bb.0:
	stp	x29, x30, [sp, #-48]!           // 16-byte Folded Spill
	ldr	w8, [x1]
	stp	x22, x21, [sp, #16]             // 16-byte Folded Spill
	cmp	w2, #0
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
	mov	x20, x1
	mov	x19, x0
	add	w22, w8, #5
	mov	x29, sp
	b.le	.LBB10_6
// %bb.1:
	ldr	x8, [x19]
	sub	w21, w2, #1
	mov	x0, x19
	mov	x1, x20
	mov	w2, w21
	blr	x8
	ldr	w8, [x19, #32]
	add	w22, w0, w22
	ldr	x0, [x19, #16]
	add	w8, w22, w8
	str	w8, [x20, #28]
	cbz	x0, .LBB10_3
// %bb.2:
	ldr	x8, [x0, #8]
	mov	x1, x20
	mov	w2, w21
	blr	x8
	add	w22, w0, w22
.LBB10_3:
	tbz	w22, #3, .LBB10_5
.LBB10_4:
	and	w8, w22, #0xff
	mov	w9, #171                        // =0xab
	mul	w8, w8, w9
	mov	w9, #6                          // =0x6
	lsr	w8, w8, #10
	msub	w8, w8, w9, w22
	adrp	x9, F
	add	x9, x9, :lo12:F
	and	x8, x8, #0xff
	ldr	x8, [x9, x8, lsl #3]
	str	x8, [x19]
.LBB10_5:
	and	w0, w22, #0x3ff
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #48             // 16-byte Folded Reload
	ret
.LBB10_6:
	ldr	w8, [x19, #32]
	add	w8, w8, w22
	str	w8, [x20, #28]
	tbnz	w22, #3, .LBB10_4
	b	.LBB10_5
.Lfunc_end10:
	.size	f5, .Lfunc_end10-f5
                                        // -- End function
	.globl	m5                              // -- Begin function m5
	.p2align	2
	.type	m5,@function
m5:                                     // @m5
// %bb.0:
	mov	w9, #43691                      // =0xaaab
	add	w10, w2, #5
	mov	x8, x0
	movk	w9, #10922, lsl #16
	smull	x9, w10, w9
	lsr	x11, x9, #63
	lsr	x9, x9, #32
	add	w9, w9, w11
	mov	w11, #6                         // =0x6
	msub	w9, w9, w11, w10
	ldr	x10, [x1, #8]
	adrp	x11, F
	add	x11, x11, :lo12:F
	cmp	x10, #0
	ldr	x9, [x11, w9, sxtw #3]
	csel	x0, x1, x10, eq
	str	x0, [x8, #24]
	str	x9, [x0, #16]
	ret
.Lfunc_end11:
	.size	m5, .Lfunc_end11-m5
                                        // -- End function
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #368
	adrp	x8, .L__const.main.u
	add	x8, x8, :lo12:.L__const.main.u
	stp	x29, x30, [sp, #320]            // 16-byte Folded Spill
	ldp	q0, q1, [x8, #64]
	add	x29, sp, #320
	ldp	q2, q3, [x8]
	ldr	x9, [x8, #96]
	ldp	q5, q4, [x8, #32]
	adrp	x8, .L__const.main.z
	add	x8, x8, :lo12:.L__const.main.z
	stp	q0, q1, [x29, #-48]
	adrp	x10, f0
	add	x10, x10, :lo12:f0
	stp	q2, q3, [x29, #-112]
	add	x0, sp, #96
	stp	q2, q3, [sp, #96]
	ldr	q2, [x8, #32]
	mov	x1, sp
	stp	q5, q4, [sp, #128]
	mov	w2, #3                          // =0x3
	stp	q0, q1, [sp, #160]
	ldp	q0, q1, [x8]
	mov	w8, #4                          // =0x4
	stp	x20, x19, [sp, #352]            // 16-byte Folded Spill
	adrp	x20, f2
	add	x20, x20, :lo12:f2
	str	w8, [sp]
	add	x8, sp, #48
	stp	x8, x20, [sp, #8]
	sub	x8, x29, #112
	str	x8, [sp, #112]
	adrp	x8, m0
	add	x8, x8, :lo12:m0
	str	x28, [sp, #336]                 // 8-byte Folded Spill
	stur	x9, [x29, #-16]
	stp	q5, q4, [x29, #-80]
	stp	q0, q1, [sp, #48]
	str	q2, [sp, #80]
	stp	xzr, xzr, [sp, #32]
	str	xzr, [sp, #24]
	str	x10, [sp, #96]
	str	x9, [sp, #192]
	str	x8, [sp, #160]
	bl	f0
	mov	w19, w0
	adrp	x8, f1
	add	x8, x8, :lo12:f1
	adrp	x9, m1
	add	x9, x9, :lo12:m1
	add	x0, sp, #96
	mov	x1, sp
	mov	w2, #3                          // =0x3
	str	x8, [sp, #96]
	str	x9, [sp, #160]
	bl	f1
	adrp	x8, m2
	add	x8, x8, :lo12:m2
	sub	w9, w0, w19
	add	x0, sp, #96
	mov	x1, sp
	mov	w2, #3                          // =0x3
	add	w19, w9, w19, lsl #5
	str	x20, [sp, #96]
	str	x8, [sp, #160]
	bl	f2
	sub	w9, w0, w19
	adrp	x8, f3
	add	x8, x8, :lo12:f3
	add	w19, w9, w19, lsl #5
	adrp	x9, m3
	add	x9, x9, :lo12:m3
	add	x0, sp, #96
	mov	x1, sp
	mov	w2, #3                          // =0x3
	str	x8, [sp, #96]
	str	x9, [sp, #160]
	bl	f3
	sub	w9, w0, w19
	adrp	x8, f4
	add	x8, x8, :lo12:f4
	add	w19, w9, w19, lsl #5
	adrp	x9, m4
	add	x9, x9, :lo12:m4
	add	x0, sp, #96
	mov	x1, sp
	mov	w2, #3                          // =0x3
	str	x8, [sp, #96]
	str	x9, [sp, #160]
	bl	f4
	sub	w9, w0, w19
	adrp	x8, f5
	add	x8, x8, :lo12:f5
	add	w19, w9, w19, lsl #5
	adrp	x9, m5
	add	x9, x9, :lo12:m5
	add	x0, sp, #96
	mov	x1, sp
	mov	w2, #3                          // =0x3
	str	x8, [sp, #96]
	str	x9, [sp, #160]
	bl	f5
	sub	w8, w0, w19
	ldr	w2, [sp, #128]
	ldr	w3, [sp, #140]
	add	w1, w8, w19, lsl #5
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	bl	printf
	ldp	x20, x19, [sp, #352]            // 16-byte Folded Reload
	mov	w0, wzr
	ldp	x29, x30, [sp, #320]            // 16-byte Folded Reload
	ldr	x28, [sp, #336]                 // 8-byte Folded Reload
	add	sp, sp, #368
	ret
.Lfunc_end12:
	.size	main, .Lfunc_end12-main
                                        // -- End function
	.type	F,@object                       // @F
	.section	.rodata,"a",@progbits
	.globl	F
	.p2align	3, 0x0
F:
	.xword	f0
	.xword	f1
	.xword	f2
	.xword	f3
	.xword	f4
	.xword	f5
	.size	F, 48

	.type	M,@object                       // @M
	.globl	M
	.p2align	3, 0x0
M:
	.xword	m0
	.xword	m1
	.xword	m2
	.xword	m3
	.xword	m4
	.xword	m5
	.size	M, 48

	.type	.L__const.main.u,@object        // @__const.main.u
	.p2align	3, 0x0
.L__const.main.u:
	.xword	f1
	.xword	f2
	.xword	0
	.xword	0
	.word	0                               // 0x0
	.zero	24
	.zero	4
	.xword	m0
	.xword	f0
	.xword	f1
	.xword	f2
	.xword	f3
	.size	.L__const.main.u, 104

	.type	.L__const.main.z,@object        // @__const.main.z
	.p2align	3, 0x0
.L__const.main.z:
	.word	3                               // 0x3
	.zero	4
	.xword	0
	.xword	f1
	.zero	16
	.xword	0
	.size	.L__const.main.z, 48

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d %d %d\n"
	.size	.L.str, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym f0
	.addrsig_sym m0
	.addrsig_sym f1
	.addrsig_sym m1
	.addrsig_sym f2
	.addrsig_sym m2
	.addrsig_sym f3
	.addrsig_sym m3
	.addrsig_sym f4
	.addrsig_sym m4
	.addrsig_sym f5
	.addrsig_sym m5

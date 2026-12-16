	.text
	.file	"variadic.c"
	.globl	sum                             // -- Begin function sum
	.p2align	2
	.type	sum,@function
sum:                                    // @sum
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #224
	.cfi_def_cfa_offset 224
	stp	q0, q1, [sp]
	movi	d0, #0000000000000000
	mov	x8, #-56                        // =0xffffffffffffffc8
	mov	x9, sp
	movk	x8, #65408, lsl #32
	add	x10, sp, #136
	add	x9, x9, #128
	cmp	w0, #1
	stp	x1, x2, [sp, #136]
	stp	x9, x8, [sp, #208]
	add	x8, x10, #56
	add	x9, sp, #224
	stp	x3, x4, [sp, #152]
	stp	x5, x6, [sp, #168]
	stp	q2, q3, [sp, #32]
	stp	q4, q5, [sp, #64]
	stp	q6, q7, [sp, #96]
	str	x8, [sp, #200]
	stp	x7, x9, [sp, #184]
	b.lt	.LBB0_8
// %bb.1:
	ldr	x9, [sp, #192]
	ldr	x8, [sp, #208]
	ldr	w11, [sp, #220]
	b	.LBB0_4
.LBB0_2:                                //   in Loop: Header=BB0_4 Depth=1
	add	x11, x8, w11, sxtw
	mov	x12, x9
	mov	x9, x11
.LBB0_3:                                //   in Loop: Header=BB0_4 Depth=1
	ldr	d1, [x9]
	subs	w0, w0, #1
	mov	w11, w10
	mov	x9, x12
	fadd	d0, d0, d1
	b.eq	.LBB0_8
.LBB0_4:                                // =>This Inner Loop Header: Depth=1
	tbnz	w11, #31, .LBB0_6
// %bb.5:                               //   in Loop: Header=BB0_4 Depth=1
	mov	w10, w11
	b	.LBB0_7
.LBB0_6:                                //   in Loop: Header=BB0_4 Depth=1
	add	w10, w11, #16
	cmn	w11, #16
	str	w10, [sp, #220]
	b.ls	.LBB0_2
.LBB0_7:                                //   in Loop: Header=BB0_4 Depth=1
	add	x12, x9, #8
	str	x12, [sp, #192]
	b	.LBB0_3
.LBB0_8:
	add	sp, sp, #224
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end0:
	.size	sum, .Lfunc_end0-sum
	.cfi_endproc
                                        // -- End function
	.globl	mixed                           // -- Begin function mixed
	.p2align	2
	.type	mixed,@function
mixed:                                  // @mixed
	.cfi_startproc
// %bb.0:
	ldrb	w10, [x0]
	cbz	w10, .LBB1_20
// %bb.1:
	movi	d0, #0000000000000000
	add	x8, x0, #1
	mov	w9, #1                          // =0x1
	b	.LBB1_7
.LBB1_2:                                //   in Loop: Header=BB1_7 Depth=1
	ldrsw	x10, [x1, #24]
	tbnz	w10, #31, .LBB1_18
.LBB1_3:                                //   in Loop: Header=BB1_7 Depth=1
	ldr	x10, [x1]
	add	x11, x10, #8
	str	x11, [x1]
.LBB1_4:                                //   in Loop: Header=BB1_7 Depth=1
	ldr	x10, [x10]
.LBB1_5:                                //   in Loop: Header=BB1_7 Depth=1
	scvtf	d1, x10
.LBB1_6:                                //   in Loop: Header=BB1_7 Depth=1
	scvtf	d2, w9
	ldrb	w10, [x8], #1
	add	w9, w9, w9, lsl #1
	fmul	d1, d1, d2
	fadd	d0, d0, d1
	cbz	w10, .LBB1_21
.LBB1_7:                                // =>This Inner Loop Header: Depth=1
	cmp	w10, #108
	b.eq	.LBB1_2
// %bb.8:                               //   in Loop: Header=BB1_7 Depth=1
	cmp	w10, #100
	b.ne	.LBB1_12
// %bb.9:                               //   in Loop: Header=BB1_7 Depth=1
	ldrsw	x10, [x1, #28]
	tbz	w10, #31, .LBB1_15
// %bb.10:                              //   in Loop: Header=BB1_7 Depth=1
	add	w11, w10, #16
	cmn	w10, #16
	str	w11, [x1, #28]
	b.hi	.LBB1_15
// %bb.11:                              //   in Loop: Header=BB1_7 Depth=1
	ldr	x11, [x1, #16]
	ldr	d1, [x11, x10]
	b	.LBB1_6
.LBB1_12:                               //   in Loop: Header=BB1_7 Depth=1
	ldrsw	x10, [x1, #24]
	tbz	w10, #31, .LBB1_16
// %bb.13:                              //   in Loop: Header=BB1_7 Depth=1
	add	w11, w10, #8
	cmn	w10, #8
	str	w11, [x1, #24]
	b.hi	.LBB1_16
// %bb.14:                              //   in Loop: Header=BB1_7 Depth=1
	ldr	x11, [x1, #8]
	add	x10, x11, x10
	b	.LBB1_17
.LBB1_15:                               //   in Loop: Header=BB1_7 Depth=1
	ldr	x10, [x1]
	add	x11, x10, #8
	str	x11, [x1]
	ldr	d1, [x10]
	b	.LBB1_6
.LBB1_16:                               //   in Loop: Header=BB1_7 Depth=1
	ldr	x10, [x1]
	add	x11, x10, #8
	str	x11, [x1]
.LBB1_17:                               //   in Loop: Header=BB1_7 Depth=1
	ldrsw	x10, [x10]
	b	.LBB1_5
.LBB1_18:                               //   in Loop: Header=BB1_7 Depth=1
	add	w11, w10, #8
	cmn	w10, #8
	str	w11, [x1, #24]
	b.hi	.LBB1_3
// %bb.19:                              //   in Loop: Header=BB1_7 Depth=1
	ldr	x11, [x1, #8]
	add	x10, x11, x10
	b	.LBB1_4
.LBB1_20:
	movi	d0, #0000000000000000
.LBB1_21:
	ret
.Lfunc_end1:
	.size	mixed, .Lfunc_end1-mixed
	.cfi_endproc
                                        // -- End function
	.globl	told                            // -- Begin function told
	.p2align	2
	.type	told,@function
told:                                   // @told
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #336
	.cfi_def_cfa_offset 336
	str	d8, [sp, #288]                  // 8-byte Folded Spill
	stp	x29, x30, [sp, #304]            // 16-byte Folded Spill
	stp	x28, x19, [sp, #320]            // 16-byte Folded Spill
	add	x29, sp, #304
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -8
	.cfi_offset w28, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	.cfi_offset b8, -48
	add	x9, sp, #136
	add	x8, x29, #32
	mov	x10, sp
	add	x9, x9, #56
	stp	q0, q1, [sp]
	mov	x19, x0
	stp	x8, x9, [x29, #-48]
	mov	x9, #-56                        // =0xffffffffffffffc8
	add	x8, x10, #128
	movk	x9, #65408, lsl #32
	ldur	q0, [x29, #-48]
	stp	x1, x2, [sp, #136]
	stp	x8, x9, [x29, #-32]
	sub	x1, x29, #112
	ldur	q1, [x29, #-32]
	stp	x3, x4, [sp, #152]
	stp	x5, x6, [sp, #168]
	str	x7, [sp, #184]
	stp	q2, q3, [sp, #32]
	stp	q4, q5, [sp, #64]
	stp	q6, q7, [sp, #96]
	stp	q0, q1, [x29, #-112]
	stp	q0, q1, [x29, #-80]
	bl	mixed
	fmov	d8, d0
	ldp	q0, q1, [x29, #-80]
	sub	x1, x29, #112
	mov	x0, x19
	stp	q0, q1, [x29, #-112]
	bl	mixed
	fadd	d0, d0, d0
	fsub	d0, d8, d0
	.cfi_def_cfa wsp, 336
	ldp	x28, x19, [sp, #320]            // 16-byte Folded Reload
	ldr	d8, [sp, #288]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp, #304]            // 16-byte Folded Reload
	add	sp, sp, #336
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	.cfi_restore b8
	ret
.Lfunc_end2:
	.size	told, .Lfunc_end2-told
	.cfi_endproc
                                        // -- End function
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	str	x19, [sp, #48]                  // 8-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 32
	.cfi_offset w19, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	mov	x8, #140737488355328            // =0x800000000000
	fmov	d0, #1.50000000
	fmov	d1, #2.25000000
	movk	x8, #49168, lsl #48
	mov	w0, #3                          // =0x3
	fmov	d2, x8
	bl	sum
	adrp	x19, .L.str
	add	x19, x19, :lo12:.L.str
	mov	x0, x19
	bl	printf
	fmov	d0, #1.00000000
	fmov	d1, #2.00000000
	mov	x8, #4623226492472524800        // =0x4029000000000000
	fmov	d2, #3.00000000
	fmov	d3, #4.00000000
	mov	x9, #4622382067542392832        // =0x4026000000000000
	fmov	d4, #5.00000000
	fmov	d5, #6.00000000
	stp	x9, x8, [sp, #16]
	fmov	d6, #7.00000000
	fmov	d7, #8.00000000
	mov	x8, #4621819117588971520        // =0x4024000000000000
	mov	x9, #4621256167635550208        // =0x4022000000000000
	mov	w0, #12                         // =0xc
	stp	x9, x8, [sp]
	bl	sum
	mov	x0, x19
	bl	printf
	fmov	d0, #2.50000000
	fmov	d1, #4.50000000
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	mov	w1, #1                          // =0x1
	mov	w2, #3                          // =0x3
	bl	told
	mov	x0, x19
	bl	printf
	mov	x8, #140737488355328            // =0x800000000000
	fmov	d0, #1.50000000
	fmov	d1, #2.50000000
	movk	x8, #16424, lsl #48
	fmov	d2, #4.50000000
	fmov	d3, #6.50000000
	fmov	d6, x8
	fmov	d4, #9.50000000
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	fmov	d5, #11.50000000
	mov	w1, #3                          // =0x3
	mov	w2, #5                          // =0x5
	mov	w3, #7                          // =0x7
	mov	w4, #8                          // =0x8
	mov	w5, #10                         // =0xa
	bl	told
	mov	x0, x19
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 64
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	ldr	x19, [sp, #48]                  // 8-byte Folded Reload
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end3:
	.size	main, .Lfunc_end3-main
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%.3f\n"
	.size	.L.str, 6

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"idld"
	.size	.L.str.1, 5

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"ddididlldidd"
	.size	.L.str.2, 13

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

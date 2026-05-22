# exit: 0
	.text
	.file	"vectors.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	mov	x29, sp
	mov	w0, #7                          // =0x7
	bl	fill
	bl	arith
	bl	report
	bl	logic
	bl	report
	bl	widen
	bl	report
	bl	reduce
	bl	shuffle
	bl	report
	mov	w0, wzr
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.p2align	2                               // -- Begin function fill
	.type	fill,@function
fill:                                   // @fill
// %bb.0:
	sub	sp, sp, #16
	str	w0, [sp, #12]
	ldr	w8, [sp, #12]
	str	w8, [sp, #8]
	str	wzr, [sp, #4]
	b	.LBB1_1
.LBB1_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #4]
	subs	w8, w8, #203
	b.ge	.LBB1_4
	b	.LBB1_2
.LBB1_2:                                //   in Loop: Header=BB1_1 Depth=1
	ldr	w8, [sp, #8]
	mov	w9, #20077                      // =0x4e6d
	movk	w9, #16838, lsl #16
	mul	w8, w8, w9
	mov	w9, #12345                      // =0x3039
	add	w8, w8, w9
	str	w8, [sp, #8]
	ldr	w8, [sp, #8]
	lsr	w8, w8, #8
	subs	w8, w8, #1024, lsl #12          // =4194304
	ldrsw	x10, [sp, #4]
	adrp	x9, a
	add	x9, x9, :lo12:a
	str	w8, [x9, x10, lsl #2]
	ldr	w8, [sp, #8]
	mov	w10, #1000                      // =0x3e8
	udiv	w9, w8, w10
	mul	w9, w9, w10
	subs	w8, w8, w9
	subs	w8, w8, #500
	ldrsw	x10, [sp, #4]
	adrp	x9, b
	add	x9, x9, :lo12:b
	str	w8, [x9, x10, lsl #2]
	ldr	w8, [sp, #8]
	lsr	w8, w8, #3
	ldrsw	x10, [sp, #4]
	adrp	x9, s
	add	x9, x9, :lo12:s
	strh	w8, [x9, x10, lsl #1]
	ldr	w8, [sp, #8]
	lsr	w8, w8, #11
	ldrsw	x10, [sp, #4]
	adrp	x9, t
	add	x9, x9, :lo12:t
	strh	w8, [x9, x10, lsl #1]
	ldr	w8, [sp, #8]
	lsr	w8, w8, #5
	ldrsw	x10, [sp, #4]
	adrp	x9, u
	add	x9, x9, :lo12:u
	strb	w8, [x9, x10]
	ldr	w8, [sp, #8]
	lsr	w8, w8, #17
	ldrsw	x10, [sp, #4]
	adrp	x9, w
	add	x9, x9, :lo12:w
	strb	w8, [x9, x10]
	ldr	w8, [sp, #8]
                                        // kill: def $x8 killed $w8
	mov	x9, #7919                       // =0x1eef
	mul	x8, x8, x9
	mov	x9, #1099511627776              // =0x10000000000
	subs	x8, x8, x9
	ldrsw	x10, [sp, #4]
	adrp	x9, l
	add	x9, x9, :lo12:l
	str	x8, [x9, x10, lsl #3]
	ldr	w8, [sp, #8]
	mov	w10, #2001                      // =0x7d1
	udiv	w9, w8, w10
	mul	w9, w9, w10
	subs	w8, w8, w9
	subs	w8, w8, #1000
	scvtf	s0, w8
	fmov	s1, #8.00000000
	fdiv	s0, s0, s1
	ldrsw	x9, [sp, #4]
	adrp	x8, f
	add	x8, x8, :lo12:f
	str	s0, [x8, x9, lsl #2]
	ldr	w8, [sp, #8]
	mov	w10, #777                       // =0x309
	udiv	w9, w8, w10
	mul	w9, w9, w10
	subs	w8, w8, w9
	scvtf	s0, w8
	fmov	s1, #0.25000000
	fmul	s0, s0, s1
	ldrsw	x9, [sp, #4]
	adrp	x8, g
	add	x8, x8, :lo12:g
	str	s0, [x8, x9, lsl #2]
	ldr	w8, [sp, #8]
	mov	w10, #4097                      // =0x1001
	udiv	w9, w8, w10
	mul	w9, w9, w10
	subs	w8, w8, w9
	scvtf	d0, w8
	fmov	d1, #16.00000000
	fdiv	d0, d0, d1
	ldrsw	x9, [sp, #4]
	adrp	x8, d
	add	x8, x8, :lo12:d
	str	d0, [x8, x9, lsl #3]
	b	.LBB1_3
.LBB1_3:                                //   in Loop: Header=BB1_1 Depth=1
	ldr	w8, [sp, #4]
	add	w8, w8, #1
	str	w8, [sp, #4]
	b	.LBB1_1
.LBB1_4:
	add	sp, sp, #16
	ret
.Lfunc_end1:
	.size	fill, .Lfunc_end1-fill
                                        // -- End function
	.p2align	2                               // -- Begin function arith
	.type	arith,@function
arith:                                  // @arith
// %bb.0:
	sub	sp, sp, #32
	str	wzr, [sp, #28]
	b	.LBB2_1
.LBB2_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #28]
	subs	w8, w8, #203
	b.ge	.LBB2_4
	b	.LBB2_2
.LBB2_2:                                //   in Loop: Header=BB2_1 Depth=1
	ldrsw	x8, [sp, #28]
	adrp	x9, a
	add	x9, x9, :lo12:a
	ldr	w8, [x9, x8, lsl #2]
	ldrsw	x11, [sp, #28]
	adrp	x10, b
	add	x10, x10, :lo12:b
	ldr	w10, [x10, x11, lsl #2]
	mov	w11, #3                         // =0x3
	mul	w10, w10, w11
	add	w8, w8, w10
	ldrsw	x10, [sp, #28]
	ldr	w9, [x9, x10, lsl #2]
	subs	w8, w8, w9, asr #2
	ldrsw	x10, [sp, #28]
	adrp	x9, c
	add	x9, x9, :lo12:c
	str	w8, [x9, x10, lsl #2]
	b	.LBB2_3
.LBB2_3:                                //   in Loop: Header=BB2_1 Depth=1
	ldr	w8, [sp, #28]
	add	w8, w8, #1
	str	w8, [sp, #28]
	b	.LBB2_1
.LBB2_4:
	str	wzr, [sp, #24]
	b	.LBB2_5
.LBB2_5:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #24]
	subs	w8, w8, #203
	b.ge	.LBB2_8
	b	.LBB2_6
.LBB2_6:                                //   in Loop: Header=BB2_5 Depth=1
	ldrsw	x8, [sp, #24]
	adrp	x9, s
	add	x9, x9, :lo12:s
	ldrsh	w8, [x9, x8, lsl #1]
	ldrsw	x11, [sp, #24]
	adrp	x10, t
	add	x10, x10, :lo12:t
	ldrsh	w10, [x10, x11, lsl #1]
	mul	w8, w8, w10
	add	w8, w8, #5
	ldrsw	x10, [sp, #24]
	strh	w8, [x9, x10, lsl #1]
	b	.LBB2_7
.LBB2_7:                                //   in Loop: Header=BB2_5 Depth=1
	ldr	w8, [sp, #24]
	add	w8, w8, #1
	str	w8, [sp, #24]
	b	.LBB2_5
.LBB2_8:
	str	wzr, [sp, #20]
	b	.LBB2_9
.LBB2_9:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #20]
	subs	w8, w8, #203
	b.ge	.LBB2_12
	b	.LBB2_10
.LBB2_10:                               //   in Loop: Header=BB2_9 Depth=1
	ldrsw	x8, [sp, #20]
	adrp	x9, u
	add	x9, x9, :lo12:u
	ldrb	w8, [x9, x8]
	ldrsw	x11, [sp, #20]
	adrp	x10, w
	add	x10, x10, :lo12:w
	ldrb	w10, [x10, x11]
	add	w8, w8, w10
	ldrsw	x10, [sp, #20]
	strb	w8, [x9, x10]
	b	.LBB2_11
.LBB2_11:                               //   in Loop: Header=BB2_9 Depth=1
	ldr	w8, [sp, #20]
	add	w8, w8, #1
	str	w8, [sp, #20]
	b	.LBB2_9
.LBB2_12:
	str	wzr, [sp, #16]
	b	.LBB2_13
.LBB2_13:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #16]
	subs	w8, w8, #203
	b.ge	.LBB2_16
	b	.LBB2_14
.LBB2_14:                               //   in Loop: Header=BB2_13 Depth=1
	ldrsw	x8, [sp, #16]
	adrp	x9, l
	add	x9, x9, :lo12:l
	ldr	x8, [x9, x8, lsl #3]
	mov	x10, #3                         // =0x3
	mul	x8, x8, x10
	ldrsw	x10, [sp, #16]
	ldr	x10, [x9, x10, lsl #3]
	add	x8, x8, x10, asr #5
	ldrsw	x10, [sp, #16]
	str	x8, [x9, x10, lsl #3]
	b	.LBB2_15
.LBB2_15:                               //   in Loop: Header=BB2_13 Depth=1
	ldr	w8, [sp, #16]
	add	w8, w8, #1
	str	w8, [sp, #16]
	b	.LBB2_13
.LBB2_16:
	str	wzr, [sp, #12]
	b	.LBB2_17
.LBB2_17:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #12]
	subs	w8, w8, #203
	b.ge	.LBB2_20
	b	.LBB2_18
.LBB2_18:                               //   in Loop: Header=BB2_17 Depth=1
	ldrsw	x9, [sp, #12]
	adrp	x8, f
	add	x8, x8, :lo12:f
	ldr	s0, [x8, x9, lsl #2]
	ldrsw	x10, [sp, #12]
	adrp	x9, g
	add	x9, x9, :lo12:g
	ldr	s1, [x9, x10, lsl #2]
	fmul	s0, s0, s1
	fmov	s1, #1.50000000
	fadd	s0, s0, s1
	ldrsw	x9, [sp, #12]
	str	s0, [x8, x9, lsl #2]
	b	.LBB2_19
.LBB2_19:                               //   in Loop: Header=BB2_17 Depth=1
	ldr	w8, [sp, #12]
	add	w8, w8, #1
	str	w8, [sp, #12]
	b	.LBB2_17
.LBB2_20:
	str	wzr, [sp, #8]
	b	.LBB2_21
.LBB2_21:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #8]
	subs	w8, w8, #203
	b.ge	.LBB2_24
	b	.LBB2_22
.LBB2_22:                               //   in Loop: Header=BB2_21 Depth=1
	ldrsw	x9, [sp, #8]
	adrp	x8, d
	add	x8, x8, :lo12:d
	ldr	d0, [x8, x9, lsl #3]
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	ldrsw	x9, [sp, #8]
	ldr	d1, [x8, x9, lsl #3]
	fmov	d2, #4.00000000
	fdiv	d1, d1, d2
	fsub	d0, d0, d1
	ldrsw	x9, [sp, #8]
	str	d0, [x8, x9, lsl #3]
	b	.LBB2_23
.LBB2_23:                               //   in Loop: Header=BB2_21 Depth=1
	ldr	w8, [sp, #8]
	add	w8, w8, #1
	str	w8, [sp, #8]
	b	.LBB2_21
.LBB2_24:
	add	sp, sp, #32
	ret
.Lfunc_end2:
	.size	arith, .Lfunc_end2-arith
                                        // -- End function
	.p2align	2                               // -- Begin function report
	.type	report,@function
report:                                 // @report
// %bb.0:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	adrp	x0, a
	add	x0, x0, :lo12:a
	mov	x1, #812                        // =0x32c
	str	x1, [sp, #16]                   // 8-byte Folded Spill
	bl	hash
	bl	print_num
	ldr	x1, [sp, #16]                   // 8-byte Folded Reload
	adrp	x0, b
	add	x0, x0, :lo12:b
	bl	hash
	bl	print_num
	ldr	x1, [sp, #16]                   // 8-byte Folded Reload
	adrp	x0, c
	add	x0, x0, :lo12:c
	bl	hash
	bl	print_num
	adrp	x0, s
	add	x0, x0, :lo12:s
	mov	x1, #406                        // =0x196
	str	x1, [sp]                        // 8-byte Folded Spill
	bl	hash
	bl	print_num
	ldr	x1, [sp]                        // 8-byte Folded Reload
	adrp	x0, t
	add	x0, x0, :lo12:t
	bl	hash
	bl	print_num
	adrp	x0, u
	add	x0, x0, :lo12:u
	mov	x1, #203                        // =0xcb
	str	x1, [sp, #8]                    // 8-byte Folded Spill
	bl	hash
	bl	print_num
	ldr	x1, [sp, #8]                    // 8-byte Folded Reload
	adrp	x0, w
	add	x0, x0, :lo12:w
	bl	hash
	bl	print_num
	adrp	x0, l
	add	x0, x0, :lo12:l
	mov	x1, #1624                       // =0x658
	stur	x1, [x29, #-8]                  // 8-byte Folded Spill
	bl	hash
	bl	print_num
	ldr	x1, [sp, #16]                   // 8-byte Folded Reload
	adrp	x0, f
	add	x0, x0, :lo12:f
	bl	hash
	bl	print_num
	ldr	x1, [sp, #16]                   // 8-byte Folded Reload
	adrp	x0, g
	add	x0, x0, :lo12:g
	bl	hash
	bl	print_num
	ldur	x1, [x29, #-8]                  // 8-byte Folded Reload
	adrp	x0, d
	add	x0, x0, :lo12:d
	bl	hash
	bl	print_num
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	ret
.Lfunc_end3:
	.size	report, .Lfunc_end3-report
                                        // -- End function
	.p2align	2                               // -- Begin function logic
	.type	logic,@function
logic:                                  // @logic
// %bb.0:
	sub	sp, sp, #48
	str	wzr, [sp, #44]
	b	.LBB4_1
.LBB4_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #44]
	subs	w8, w8, #203
	b.ge	.LBB4_4
	b	.LBB4_2
.LBB4_2:                                //   in Loop: Header=BB4_1 Depth=1
	ldrsw	x9, [sp, #44]
	adrp	x8, a
	add	x8, x8, :lo12:a
	ldr	w8, [x8, x9, lsl #2]
	mov	w9, #65295                      // =0xff0f
	and	w8, w8, w9
	ldrsw	x10, [sp, #44]
	adrp	x9, b
	add	x9, x9, :lo12:b
	ldr	w9, [x9, x10, lsl #2]
	mov	w10, #85                        // =0x55
	eor	w9, w9, w10
	orr	w8, w8, w9
	ldrsw	x10, [sp, #44]
	adrp	x9, c
	add	x9, x9, :lo12:c
	str	w8, [x9, x10, lsl #2]
	b	.LBB4_3
.LBB4_3:                                //   in Loop: Header=BB4_1 Depth=1
	ldr	w8, [sp, #44]
	add	w8, w8, #1
	str	w8, [sp, #44]
	b	.LBB4_1
.LBB4_4:
	str	wzr, [sp, #40]
	b	.LBB4_5
.LBB4_5:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #40]
	subs	w8, w8, #203
	b.ge	.LBB4_11
	b	.LBB4_6
.LBB4_6:                                //   in Loop: Header=BB4_5 Depth=1
	ldrsw	x9, [sp, #40]
	adrp	x8, a
	add	x8, x8, :lo12:a
	ldr	w8, [x8, x9, lsl #2]
	ldrsw	x10, [sp, #40]
	adrp	x9, b
	add	x9, x9, :lo12:b
	ldr	w9, [x9, x10, lsl #2]
	subs	w8, w8, w9
	b.le	.LBB4_8
	b	.LBB4_7
.LBB4_7:                                //   in Loop: Header=BB4_5 Depth=1
	ldrsw	x9, [sp, #40]
	adrp	x8, a
	add	x8, x8, :lo12:a
	ldr	w8, [x8, x9, lsl #2]
	str	w8, [sp, #20]                   // 4-byte Folded Spill
	b	.LBB4_9
.LBB4_8:                                //   in Loop: Header=BB4_5 Depth=1
	ldrsw	x9, [sp, #40]
	adrp	x8, b
	add	x8, x8, :lo12:b
	ldr	w8, [x8, x9, lsl #2]
	str	w8, [sp, #20]                   // 4-byte Folded Spill
	b	.LBB4_9
.LBB4_9:                                //   in Loop: Header=BB4_5 Depth=1
	ldr	w8, [sp, #20]                   // 4-byte Folded Reload
	ldrsw	x10, [sp, #40]
	adrp	x9, a
	add	x9, x9, :lo12:a
	str	w8, [x9, x10, lsl #2]
	b	.LBB4_10
.LBB4_10:                               //   in Loop: Header=BB4_5 Depth=1
	ldr	w8, [sp, #40]
	add	w8, w8, #1
	str	w8, [sp, #40]
	b	.LBB4_5
.LBB4_11:
	str	wzr, [sp, #36]
	b	.LBB4_12
.LBB4_12:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #36]
	subs	w8, w8, #203
	b.ge	.LBB4_18
	b	.LBB4_13
.LBB4_13:                               //   in Loop: Header=BB4_12 Depth=1
	ldrsw	x9, [sp, #36]
	adrp	x8, b
	add	x8, x8, :lo12:b
	ldr	w8, [x8, x9, lsl #2]
	tbz	w8, #31, .LBB4_15
	b	.LBB4_14
.LBB4_14:                               //   in Loop: Header=BB4_12 Depth=1
	ldrsw	x9, [sp, #36]
	adrp	x8, b
	add	x8, x8, :lo12:b
	ldr	w9, [x8, x9, lsl #2]
	mov	w8, wzr
	subs	w8, w8, w9
	str	w8, [sp, #16]                   // 4-byte Folded Spill
	b	.LBB4_16
.LBB4_15:                               //   in Loop: Header=BB4_12 Depth=1
	ldrsw	x9, [sp, #36]
	adrp	x8, b
	add	x8, x8, :lo12:b
	ldr	w8, [x8, x9, lsl #2]
	str	w8, [sp, #16]                   // 4-byte Folded Spill
	b	.LBB4_16
.LBB4_16:                               //   in Loop: Header=BB4_12 Depth=1
	ldr	w8, [sp, #16]                   // 4-byte Folded Reload
	ldrsw	x10, [sp, #36]
	adrp	x9, b
	add	x9, x9, :lo12:b
	str	w8, [x9, x10, lsl #2]
	b	.LBB4_17
.LBB4_17:                               //   in Loop: Header=BB4_12 Depth=1
	ldr	w8, [sp, #36]
	add	w8, w8, #1
	str	w8, [sp, #36]
	b	.LBB4_12
.LBB4_18:
	str	wzr, [sp, #32]
	b	.LBB4_19
.LBB4_19:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #32]
	subs	w8, w8, #203
	b.ge	.LBB4_25
	b	.LBB4_20
.LBB4_20:                               //   in Loop: Header=BB4_19 Depth=1
	ldrsw	x9, [sp, #32]
	adrp	x8, u
	add	x8, x8, :lo12:u
	ldrb	w8, [x8, x9]
	ldrsw	x10, [sp, #32]
	adrp	x9, w
	add	x9, x9, :lo12:w
	ldrb	w9, [x9, x10]
	subs	w8, w8, w9
	b.le	.LBB4_22
	b	.LBB4_21
.LBB4_21:                               //   in Loop: Header=BB4_19 Depth=1
	ldrsw	x9, [sp, #32]
	adrp	x8, u
	add	x8, x8, :lo12:u
	ldrb	w8, [x8, x9]
	ldrsw	x10, [sp, #32]
	adrp	x9, w
	add	x9, x9, :lo12:w
	ldrb	w9, [x9, x10]
	subs	w8, w8, w9
	str	w8, [sp, #12]                   // 4-byte Folded Spill
	b	.LBB4_23
.LBB4_22:                               //   in Loop: Header=BB4_19 Depth=1
	ldrsw	x9, [sp, #32]
	adrp	x8, w
	add	x8, x8, :lo12:w
	ldrb	w8, [x8, x9]
	ldrsw	x10, [sp, #32]
	adrp	x9, u
	add	x9, x9, :lo12:u
	ldrb	w9, [x9, x10]
	subs	w8, w8, w9
	str	w8, [sp, #12]                   // 4-byte Folded Spill
	b	.LBB4_23
.LBB4_23:                               //   in Loop: Header=BB4_19 Depth=1
	ldr	w8, [sp, #12]                   // 4-byte Folded Reload
	ldrsw	x10, [sp, #32]
	adrp	x9, u
	add	x9, x9, :lo12:u
	strb	w8, [x9, x10]
	b	.LBB4_24
.LBB4_24:                               //   in Loop: Header=BB4_19 Depth=1
	ldr	w8, [sp, #32]
	add	w8, w8, #1
	str	w8, [sp, #32]
	b	.LBB4_19
.LBB4_25:
	str	wzr, [sp, #28]
	b	.LBB4_26
.LBB4_26:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #28]
	subs	w8, w8, #203
	b.ge	.LBB4_32
	b	.LBB4_27
.LBB4_27:                               //   in Loop: Header=BB4_26 Depth=1
	ldrsw	x9, [sp, #28]
	adrp	x8, t
	add	x8, x8, :lo12:t
	ldrsh	w8, [x8, x9, lsl #1]
	ldrsw	x10, [sp, #28]
	adrp	x9, s
	add	x9, x9, :lo12:s
	ldrsh	w9, [x9, x10, lsl #1]
	subs	w8, w8, w9
	b.ne	.LBB4_29
	b	.LBB4_28
.LBB4_28:                               //   in Loop: Header=BB4_26 Depth=1
	mov	w8, #1                          // =0x1
	str	w8, [sp, #8]                    // 4-byte Folded Spill
	b	.LBB4_30
.LBB4_29:                               //   in Loop: Header=BB4_26 Depth=1
	ldrsw	x9, [sp, #28]
	adrp	x8, t
	add	x8, x8, :lo12:t
	ldrsh	w8, [x8, x9, lsl #1]
	lsl	w8, w8, #1
	str	w8, [sp, #8]                    // 4-byte Folded Spill
	b	.LBB4_30
.LBB4_30:                               //   in Loop: Header=BB4_26 Depth=1
	ldr	w8, [sp, #8]                    // 4-byte Folded Reload
	ldrsw	x10, [sp, #28]
	adrp	x9, t
	add	x9, x9, :lo12:t
	strh	w8, [x9, x10, lsl #1]
	b	.LBB4_31
.LBB4_31:                               //   in Loop: Header=BB4_26 Depth=1
	ldr	w8, [sp, #28]
	add	w8, w8, #1
	str	w8, [sp, #28]
	b	.LBB4_26
.LBB4_32:
	str	wzr, [sp, #24]
	b	.LBB4_33
.LBB4_33:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #24]
	subs	w8, w8, #203
	b.ge	.LBB4_39
	b	.LBB4_34
.LBB4_34:                               //   in Loop: Header=BB4_33 Depth=1
	ldrsw	x9, [sp, #24]
	adrp	x8, f
	add	x8, x8, :lo12:f
	ldr	s0, [x8, x9, lsl #2]
	ldrsw	x9, [sp, #24]
	adrp	x8, g
	add	x8, x8, :lo12:g
	ldr	s1, [x8, x9, lsl #2]
	fcmp	s0, s1
	b.pl	.LBB4_36
	b	.LBB4_35
.LBB4_35:                               //   in Loop: Header=BB4_33 Depth=1
	ldrsw	x9, [sp, #24]
	adrp	x8, g
	add	x8, x8, :lo12:g
	ldr	s0, [x8, x9, lsl #2]
	str	s0, [sp, #4]                    // 4-byte Folded Spill
	b	.LBB4_37
.LBB4_36:                               //   in Loop: Header=BB4_33 Depth=1
	ldrsw	x9, [sp, #24]
	adrp	x8, f
	add	x8, x8, :lo12:f
	ldr	s0, [x8, x9, lsl #2]
	str	s0, [sp, #4]                    // 4-byte Folded Spill
	b	.LBB4_37
.LBB4_37:                               //   in Loop: Header=BB4_33 Depth=1
	ldr	s0, [sp, #4]                    // 4-byte Folded Reload
	ldrsw	x9, [sp, #24]
	adrp	x8, f
	add	x8, x8, :lo12:f
	str	s0, [x8, x9, lsl #2]
	b	.LBB4_38
.LBB4_38:                               //   in Loop: Header=BB4_33 Depth=1
	ldr	w8, [sp, #24]
	add	w8, w8, #1
	str	w8, [sp, #24]
	b	.LBB4_33
.LBB4_39:
	add	sp, sp, #48
	ret
.Lfunc_end4:
	.size	logic, .Lfunc_end4-logic
                                        // -- End function
	.p2align	2                               // -- Begin function widen
	.type	widen,@function
widen:                                  // @widen
// %bb.0:
	sub	sp, sp, #32
	str	wzr, [sp, #28]
	b	.LBB5_1
.LBB5_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #28]
	subs	w8, w8, #203
	b.ge	.LBB5_4
	b	.LBB5_2
.LBB5_2:                                //   in Loop: Header=BB5_1 Depth=1
	ldrsw	x9, [sp, #28]
	adrp	x8, s
	add	x8, x8, :lo12:s
	ldrsh	w8, [x8, x9, lsl #1]
	ldrsw	x10, [sp, #28]
	adrp	x9, t
	add	x9, x9, :lo12:t
	ldrsh	w9, [x9, x10, lsl #1]
	mul	w8, w8, w9
	ldrsw	x10, [sp, #28]
	adrp	x9, c
	add	x9, x9, :lo12:c
	str	w8, [x9, x10, lsl #2]
	b	.LBB5_3
.LBB5_3:                                //   in Loop: Header=BB5_1 Depth=1
	ldr	w8, [sp, #28]
	add	w8, w8, #1
	str	w8, [sp, #28]
	b	.LBB5_1
.LBB5_4:
	str	wzr, [sp, #24]
	b	.LBB5_5
.LBB5_5:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #24]
	subs	w8, w8, #203
	b.ge	.LBB5_8
	b	.LBB5_6
.LBB5_6:                                //   in Loop: Header=BB5_5 Depth=1
	ldrsw	x9, [sp, #24]
	adrp	x8, u
	add	x8, x8, :lo12:u
	ldrb	w8, [x8, x9]
	ldrsw	x10, [sp, #24]
	adrp	x9, w
	add	x9, x9, :lo12:w
	ldrb	w9, [x9, x10]
	add	w8, w8, w9
	ldrsw	x10, [sp, #24]
	adrp	x9, s
	add	x9, x9, :lo12:s
	strh	w8, [x9, x10, lsl #1]
	b	.LBB5_7
.LBB5_7:                                //   in Loop: Header=BB5_5 Depth=1
	ldr	w8, [sp, #24]
	add	w8, w8, #1
	str	w8, [sp, #24]
	b	.LBB5_5
.LBB5_8:
	str	wzr, [sp, #20]
	b	.LBB5_9
.LBB5_9:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #20]
	subs	w8, w8, #203
	b.ge	.LBB5_12
	b	.LBB5_10
.LBB5_10:                               //   in Loop: Header=BB5_9 Depth=1
	ldrsw	x9, [sp, #20]
	adrp	x8, a
	add	x8, x8, :lo12:a
	ldrsw	x8, [x8, x9, lsl #2]
	ldrsw	x10, [sp, #20]
	adrp	x9, b
	add	x9, x9, :lo12:b
	ldrsw	x9, [x9, x10, lsl #2]
	mul	x8, x8, x9
	ldrsw	x10, [sp, #20]
	adrp	x9, l
	add	x9, x9, :lo12:l
	str	x8, [x9, x10, lsl #3]
	b	.LBB5_11
.LBB5_11:                               //   in Loop: Header=BB5_9 Depth=1
	ldr	w8, [sp, #20]
	add	w8, w8, #1
	str	w8, [sp, #20]
	b	.LBB5_9
.LBB5_12:
	str	wzr, [sp, #16]
	b	.LBB5_13
.LBB5_13:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #16]
	subs	w8, w8, #203
	b.ge	.LBB5_16
	b	.LBB5_14
.LBB5_14:                               //   in Loop: Header=BB5_13 Depth=1
	ldrsw	x9, [sp, #16]
	adrp	x8, f
	add	x8, x8, :lo12:f
	ldr	s0, [x8, x9, lsl #2]
	fcvt	d0, s0
	ldrsw	x9, [sp, #16]
	adrp	x8, d
	add	x8, x8, :lo12:d
	str	d0, [x8, x9, lsl #3]
	b	.LBB5_15
.LBB5_15:                               //   in Loop: Header=BB5_13 Depth=1
	ldr	w8, [sp, #16]
	add	w8, w8, #1
	str	w8, [sp, #16]
	b	.LBB5_13
.LBB5_16:
	str	wzr, [sp, #12]
	b	.LBB5_17
.LBB5_17:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #12]
	subs	w8, w8, #203
	b.ge	.LBB5_20
	b	.LBB5_18
.LBB5_18:                               //   in Loop: Header=BB5_17 Depth=1
	ldrsw	x9, [sp, #12]
	adrp	x8, g
	add	x8, x8, :lo12:g
	ldr	s0, [x8, x9, lsl #2]
	fcvtzs	w8, s0
	ldrsw	x10, [sp, #12]
	adrp	x9, a
	add	x9, x9, :lo12:a
	str	w8, [x9, x10, lsl #2]
	b	.LBB5_19
.LBB5_19:                               //   in Loop: Header=BB5_17 Depth=1
	ldr	w8, [sp, #12]
	add	w8, w8, #1
	str	w8, [sp, #12]
	b	.LBB5_17
.LBB5_20:
	str	wzr, [sp, #8]
	b	.LBB5_21
.LBB5_21:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #8]
	subs	w8, w8, #203
	b.ge	.LBB5_24
	b	.LBB5_22
.LBB5_22:                               //   in Loop: Header=BB5_21 Depth=1
	ldrsw	x9, [sp, #8]
	adrp	x8, b
	add	x8, x8, :lo12:b
	ldr	s0, [x8, x9, lsl #2]
	scvtf	s0, s0
	ldrsw	x9, [sp, #8]
	adrp	x8, g
	add	x8, x8, :lo12:g
	str	s0, [x8, x9, lsl #2]
	b	.LBB5_23
.LBB5_23:                               //   in Loop: Header=BB5_21 Depth=1
	ldr	w8, [sp, #8]
	add	w8, w8, #1
	str	w8, [sp, #8]
	b	.LBB5_21
.LBB5_24:
	str	wzr, [sp, #4]
	b	.LBB5_25
.LBB5_25:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #4]
	subs	w8, w8, #203
	b.ge	.LBB5_28
	b	.LBB5_26
.LBB5_26:                               //   in Loop: Header=BB5_25 Depth=1
	ldrsw	x9, [sp, #4]
	adrp	x8, c
	add	x8, x8, :lo12:c
	ldr	w8, [x8, x9, lsl #2]
	asr	w8, w8, #4
	ldrsw	x10, [sp, #4]
	adrp	x9, u
	add	x9, x9, :lo12:u
	strb	w8, [x9, x10]
	b	.LBB5_27
.LBB5_27:                               //   in Loop: Header=BB5_25 Depth=1
	ldr	w8, [sp, #4]
	add	w8, w8, #1
	str	w8, [sp, #4]
	b	.LBB5_25
.LBB5_28:
	add	sp, sp, #32
	ret
.Lfunc_end5:
	.size	widen, .Lfunc_end5-widen
                                        // -- End function
	.p2align	2                               // -- Begin function reduce
	.type	reduce,@function
reduce:                                 // @reduce
// %bb.0:
	sub	sp, sp, #80
	stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #64
	stur	xzr, [x29, #-8]
	mov	w8, #-2147483647                // =0x80000001
	stur	w8, [x29, #-12]
	mov	w8, #2147483647                 // =0x7fffffff
	stur	w8, [x29, #-16]
	stur	wzr, [x29, #-20]
	sturb	wzr, [x29, #-21]
	movi	d0, #0000000000000000
	stur	s0, [x29, #-28]
	str	wzr, [sp, #32]
	b	.LBB6_1
.LBB6_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #32]
	subs	w8, w8, #203
	b.ge	.LBB6_10
	b	.LBB6_2
.LBB6_2:                                //   in Loop: Header=BB6_1 Depth=1
	ldrsw	x9, [sp, #32]
	adrp	x8, a
	add	x8, x8, :lo12:a
	ldrsw	x10, [x8, x9, lsl #2]
	ldur	x9, [x29, #-8]
	add	x9, x9, x10
	stur	x9, [x29, #-8]
	ldrsw	x9, [sp, #32]
	ldr	w8, [x8, x9, lsl #2]
	ldur	w9, [x29, #-12]
	subs	w8, w8, w9
	b.le	.LBB6_4
	b	.LBB6_3
.LBB6_3:                                //   in Loop: Header=BB6_1 Depth=1
	ldrsw	x9, [sp, #32]
	adrp	x8, a
	add	x8, x8, :lo12:a
	ldr	w8, [x8, x9, lsl #2]
	str	w8, [sp, #8]                    // 4-byte Folded Spill
	b	.LBB6_5
.LBB6_4:                                //   in Loop: Header=BB6_1 Depth=1
	ldur	w8, [x29, #-12]
	str	w8, [sp, #8]                    // 4-byte Folded Spill
	b	.LBB6_5
.LBB6_5:                                //   in Loop: Header=BB6_1 Depth=1
	ldr	w8, [sp, #8]                    // 4-byte Folded Reload
	stur	w8, [x29, #-12]
	ldrsw	x9, [sp, #32]
	adrp	x8, b
	add	x8, x8, :lo12:b
	ldr	w8, [x8, x9, lsl #2]
	ldur	w9, [x29, #-16]
	subs	w8, w8, w9
	b.ge	.LBB6_7
	b	.LBB6_6
.LBB6_6:                                //   in Loop: Header=BB6_1 Depth=1
	ldrsw	x9, [sp, #32]
	adrp	x8, b
	add	x8, x8, :lo12:b
	ldr	w8, [x8, x9, lsl #2]
	str	w8, [sp, #4]                    // 4-byte Folded Spill
	b	.LBB6_8
.LBB6_7:                                //   in Loop: Header=BB6_1 Depth=1
	ldur	w8, [x29, #-16]
	str	w8, [sp, #4]                    // 4-byte Folded Spill
	b	.LBB6_8
.LBB6_8:                                //   in Loop: Header=BB6_1 Depth=1
	ldr	w8, [sp, #4]                    // 4-byte Folded Reload
	stur	w8, [x29, #-16]
	b	.LBB6_9
.LBB6_9:                                //   in Loop: Header=BB6_1 Depth=1
	ldr	w8, [sp, #32]
	add	w8, w8, #1
	str	w8, [sp, #32]
	b	.LBB6_1
.LBB6_10:
	str	wzr, [sp, #28]
	b	.LBB6_11
.LBB6_11:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #28]
	subs	w8, w8, #203
	b.ge	.LBB6_17
	b	.LBB6_12
.LBB6_12:                               //   in Loop: Header=BB6_11 Depth=1
	ldrsw	x9, [sp, #28]
	adrp	x8, u
	add	x8, x8, :lo12:u
	ldrb	w10, [x8, x9]
	ldur	w9, [x29, #-20]
	add	w9, w9, w10
	stur	w9, [x29, #-20]
	ldrsw	x9, [sp, #28]
	ldrb	w8, [x8, x9]
	ldurb	w9, [x29, #-21]
	subs	w8, w8, w9
	b.le	.LBB6_14
	b	.LBB6_13
.LBB6_13:                               //   in Loop: Header=BB6_11 Depth=1
	ldrsw	x9, [sp, #28]
	adrp	x8, u
	add	x8, x8, :lo12:u
	ldrb	w8, [x8, x9]
	str	w8, [sp]                        // 4-byte Folded Spill
	b	.LBB6_15
.LBB6_14:                               //   in Loop: Header=BB6_11 Depth=1
	ldurb	w8, [x29, #-21]
	str	w8, [sp]                        // 4-byte Folded Spill
	b	.LBB6_15
.LBB6_15:                               //   in Loop: Header=BB6_11 Depth=1
	ldr	w8, [sp]                        // 4-byte Folded Reload
	sturb	w8, [x29, #-21]
	b	.LBB6_16
.LBB6_16:                               //   in Loop: Header=BB6_11 Depth=1
	ldr	w8, [sp, #28]
	add	w8, w8, #1
	str	w8, [sp, #28]
	b	.LBB6_11
.LBB6_17:
	str	wzr, [sp, #24]
	b	.LBB6_18
.LBB6_18:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #24]
	subs	w8, w8, #203
	b.ge	.LBB6_21
	b	.LBB6_19
.LBB6_19:                               //   in Loop: Header=BB6_18 Depth=1
	ldrsw	x9, [sp, #24]
	adrp	x8, f
	add	x8, x8, :lo12:f
	ldr	s0, [x8, x9, lsl #2]
	ldrsw	x9, [sp, #24]
	adrp	x8, g
	add	x8, x8, :lo12:g
	ldr	s1, [x8, x9, lsl #2]
	fmul	s1, s0, s1
	ldur	s0, [x29, #-28]
	fadd	s0, s0, s1
	stur	s0, [x29, #-28]
	b	.LBB6_20
.LBB6_20:                               //   in Loop: Header=BB6_18 Depth=1
	ldr	w8, [sp, #24]
	add	w8, w8, #1
	str	w8, [sp, #24]
	b	.LBB6_18
.LBB6_21:
	str	wzr, [sp, #20]
	str	wzr, [sp, #16]
	b	.LBB6_22
.LBB6_22:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #16]
	subs	w8, w8, #203
	b.ge	.LBB6_25
	b	.LBB6_23
.LBB6_23:                               //   in Loop: Header=BB6_22 Depth=1
	ldrsw	x9, [sp, #16]
	adrp	x8, a
	add	x8, x8, :lo12:a
	ldr	w9, [x8, x9, lsl #2]
	ldrsw	x10, [sp, #16]
	adrp	x8, c
	add	x8, x8, :lo12:c
	ldr	w10, [x8, x10, lsl #2]
	ldr	w8, [sp, #20]
	subs	w9, w9, w10
	cinc	w8, w8, eq
	str	w8, [sp, #20]
	b	.LBB6_24
.LBB6_24:                               //   in Loop: Header=BB6_22 Depth=1
	ldr	w8, [sp, #16]
	add	w8, w8, #1
	str	w8, [sp, #16]
	b	.LBB6_22
.LBB6_25:
	ldur	x0, [x29, #-8]
	bl	print_num
	ldursw	x0, [x29, #-12]
	bl	print_num
	ldursw	x0, [x29, #-16]
	bl	print_num
	ldur	w8, [x29, #-20]
	mov	w0, w8
	bl	print_num
	ldurb	w8, [x29, #-21]
	mov	w0, w8
	bl	print_num
	ldur	s0, [x29, #-28]
	str	s0, [sp, #12]
	ldr	w8, [sp, #12]
	mov	w0, w8
	bl	print_num
	ldrsw	x0, [sp, #20]
	bl	print_num
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	add	sp, sp, #80
	ret
.Lfunc_end6:
	.size	reduce, .Lfunc_end6-reduce
                                        // -- End function
	.p2align	2                               // -- Begin function shuffle
	.type	shuffle,@function
shuffle:                                // @shuffle
// %bb.0:
	sub	sp, sp, #32
	str	wzr, [sp, #28]
	b	.LBB7_1
.LBB7_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #28]
	subs	w8, w8, #101
	b.ge	.LBB7_4
	b	.LBB7_2
.LBB7_2:                                //   in Loop: Header=BB7_1 Depth=1
	ldrsw	x8, [sp, #28]
	adrp	x9, a
	add	x9, x9, :lo12:a
	ldr	w8, [x9, x8, lsl #2]
	str	w8, [sp, #24]
	ldr	w8, [sp, #28]
	mov	w10, #202                       // =0xca
	subs	w8, w10, w8
	ldr	w8, [x9, w8, sxtw #2]
	ldrsw	x11, [sp, #28]
	str	w8, [x9, x11, lsl #2]
	ldr	w8, [sp, #24]
	ldr	w11, [sp, #28]
	subs	w10, w10, w11
	str	w8, [x9, w10, sxtw #2]
	b	.LBB7_3
.LBB7_3:                                //   in Loop: Header=BB7_1 Depth=1
	ldr	w8, [sp, #28]
	add	w8, w8, #1
	str	w8, [sp, #28]
	b	.LBB7_1
.LBB7_4:
	str	wzr, [sp, #20]
	b	.LBB7_5
.LBB7_5:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #20]
	subs	w8, w8, #101
	b.ge	.LBB7_8
	b	.LBB7_6
.LBB7_6:                                //   in Loop: Header=BB7_5 Depth=1
	ldrsw	x10, [sp, #20]
	adrp	x9, u
	add	x9, x9, :lo12:u
	mov	x8, x9
	add	x8, x8, x10
	ldrb	w8, [x8]
	strb	w8, [sp, #19]
	ldr	w8, [sp, #20]
	mov	w10, #202                       // =0xca
	subs	w8, w10, w8
	add	x8, x9, w8, sxtw
	ldrb	w8, [x8]
	ldrsw	x12, [sp, #20]
	mov	x11, x9
	add	x11, x11, x12
	strb	w8, [x11]
	ldrb	w8, [sp, #19]
	ldr	w11, [sp, #20]
	subs	w10, w10, w11
	add	x9, x9, w10, sxtw
	strb	w8, [x9]
	b	.LBB7_7
.LBB7_7:                                //   in Loop: Header=BB7_5 Depth=1
	ldr	w8, [sp, #20]
	add	w8, w8, #1
	str	w8, [sp, #20]
	b	.LBB7_5
.LBB7_8:
	str	wzr, [sp, #12]
	b	.LBB7_9
.LBB7_9:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #12]
	subs	w8, w8, #101
	b.ge	.LBB7_12
	b	.LBB7_10
.LBB7_10:                               //   in Loop: Header=BB7_9 Depth=1
	ldr	w8, [sp, #12]
	mov	w10, #2                         // =0x2
	mul	w8, w10, w8
	adrp	x9, a
	add	x9, x9, :lo12:a
	ldr	w8, [x9, w8, sxtw #2]
	ldr	w11, [sp, #12]
	mul	w11, w10, w11
	add	w11, w11, #1
	ldr	w9, [x9, w11, sxtw #2]
	add	w8, w8, w9
	ldrsw	x11, [sp, #12]
	adrp	x9, c
	add	x9, x9, :lo12:c
	str	w8, [x9, x11, lsl #2]
	ldr	w8, [sp, #12]
	mul	w8, w10, w8
	adrp	x9, s
	add	x9, x9, :lo12:s
	ldrsh	w8, [x9, w8, sxtw #1]
	ldr	w11, [sp, #12]
	mul	w10, w10, w11
	add	w10, w10, #1
	ldrsh	w9, [x9, w10, sxtw #1]
	subs	w8, w8, w9
	ldrsw	x10, [sp, #12]
	adrp	x9, t
	add	x9, x9, :lo12:t
	strh	w8, [x9, x10, lsl #1]
	b	.LBB7_11
.LBB7_11:                               //   in Loop: Header=BB7_9 Depth=1
	ldr	w8, [sp, #12]
	add	w8, w8, #1
	str	w8, [sp, #12]
	b	.LBB7_9
.LBB7_12:
	add	sp, sp, #32
	ret
.Lfunc_end7:
	.size	shuffle, .Lfunc_end7-shuffle
                                        // -- End function
	.p2align	2                               // -- Begin function print_num
	.type	print_num,@function
print_num:                              // @print_num
// %bb.0:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	add	x29, sp, #48
	stur	x0, [x29, #-8]
	mov	w8, #23                         // =0x17
	str	w8, [sp, #12]
	ldrsw	x9, [sp, #12]
	add	x8, sp, #16
	add	x9, x8, x9
	mov	w8, #10                         // =0xa
	strb	w8, [x9]
	b	.LBB8_1
.LBB8_1:                                // =>This Inner Loop Header: Depth=1
	ldur	x8, [x29, #-8]
	mov	x9, #10                         // =0xa
	udiv	x10, x8, x9
	mul	x10, x10, x9
	subs	x8, x8, x10
	add	x8, x8, #48
	ldr	w10, [sp, #12]
	subs	w11, w10, #1
	str	w11, [sp, #12]
	add	x10, sp, #16
                                        // kill: def $w8 killed $w8 killed $x8
	strb	w8, [x10, w11, sxtw]
	ldur	x8, [x29, #-8]
	udiv	x8, x8, x9
	stur	x8, [x29, #-8]
	b	.LBB8_2
.LBB8_2:                                //   in Loop: Header=BB8_1 Depth=1
	ldur	x8, [x29, #-8]
	cbnz	x8, .LBB8_1
	b	.LBB8_3
.LBB8_3:
	ldrsw	x9, [sp, #12]
	add	x8, sp, #16
	add	x0, x8, x9
	ldr	w9, [sp, #12]
	mov	w8, #24                         // =0x18
	subs	w9, w8, w9
                                        // implicit-def: $x8
	mov	w8, w9
	sxtw	x1, w8
	bl	print
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #64
	ret
.Lfunc_end8:
	.size	print_num, .Lfunc_end8-print_num
                                        // -- End function
	.p2align	2                               // -- Begin function hash
	.type	hash,@function
hash:                                   // @hash
// %bb.0:
	sub	sp, sp, #48
	str	x0, [sp, #40]
	str	x1, [sp, #32]
	ldr	x8, [sp, #40]
	str	x8, [sp, #24]
	mov	x8, #899                        // =0x383
	movk	x8, #29597, lsl #16
	movk	x8, #4016, lsl #32
	movk	x8, #5221, lsl #48
	str	x8, [sp, #16]
	str	xzr, [sp, #8]
	b	.LBB9_1
.LBB9_1:                                // =>This Inner Loop Header: Depth=1
	ldr	x8, [sp, #8]
	ldr	x9, [sp, #32]
	subs	x8, x8, x9
	b.hs	.LBB9_4
	b	.LBB9_2
.LBB9_2:                                //   in Loop: Header=BB9_1 Depth=1
	ldr	x8, [sp, #16]
	ldr	x9, [sp, #24]
	ldr	x10, [sp, #8]
	ldrb	w9, [x9, x10]
                                        // kill: def $x9 killed $w9
	eor	x8, x8, x9
	mov	x9, #435                        // =0x1b3
	movk	x9, #256, lsl #32
	mul	x8, x8, x9
	str	x8, [sp, #16]
	b	.LBB9_3
.LBB9_3:                                //   in Loop: Header=BB9_1 Depth=1
	ldr	x8, [sp, #8]
	add	x8, x8, #1
	str	x8, [sp, #8]
	b	.LBB9_1
.LBB9_4:
	ldr	x0, [sp, #16]
	add	sp, sp, #48
	ret
.Lfunc_end9:
	.size	hash, .Lfunc_end9-hash
                                        // -- End function
	.p2align	2                               // -- Begin function print
	.type	print,@function
print:                                  // @print
// %bb.0:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	add	x29, sp, #16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x2, [sp, #8]
	ldr	x3, [sp]
	mov	x0, #64                         // =0x40
	mov	x1, #1                          // =0x1
	bl	sys3
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	ret
.Lfunc_end10:
	.size	print, .Lfunc_end10-print
                                        // -- End function
	.p2align	2                               // -- Begin function sys3
	.type	sys3,@function
sys3:                                   // @sys3
// %bb.0:
	sub	sp, sp, #64
	str	x0, [sp, #56]
	str	x1, [sp, #48]
	str	x2, [sp, #40]
	str	x3, [sp, #32]
	ldr	x8, [sp, #56]
	str	x8, [sp, #24]
	ldr	x8, [sp, #48]
	str	x8, [sp, #16]
	ldr	x8, [sp, #40]
	str	x8, [sp, #8]
	ldr	x8, [sp, #32]
	str	x8, [sp]
	ldr	x0, [sp, #16]
	ldr	x8, [sp, #24]
	ldr	x1, [sp, #8]
	ldr	x2, [sp]
	//APP
	svc	#0
	//NO_APP
	str	x0, [sp, #16]
	ldr	x0, [sp, #16]
	add	sp, sp, #64
	ret
.Lfunc_end11:
	.size	sys3, .Lfunc_end11-sys3
                                        // -- End function
	.type	a,@object                       // @a
	.local	a
	.comm	a,812,4
	.type	b,@object                       // @b
	.local	b
	.comm	b,812,4
	.type	s,@object                       // @s
	.local	s
	.comm	s,406,2
	.type	t,@object                       // @t
	.local	t
	.comm	t,406,2
	.type	u,@object                       // @u
	.local	u
	.comm	u,203,1
	.type	w,@object                       // @w
	.local	w
	.comm	w,203,1
	.type	l,@object                       // @l
	.local	l
	.comm	l,1624,8
	.type	f,@object                       // @f
	.local	f
	.comm	f,812,4
	.type	g,@object                       // @g
	.local	g
	.comm	g,812,4
	.type	d,@object                       // @d
	.local	d
	.comm	d,1624,8
	.type	c,@object                       // @c
	.local	c
	.comm	c,812,4
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym fill
	.addrsig_sym arith
	.addrsig_sym report
	.addrsig_sym logic
	.addrsig_sym widen
	.addrsig_sym reduce
	.addrsig_sym shuffle
	.addrsig_sym print_num
	.addrsig_sym hash
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym a
	.addrsig_sym b
	.addrsig_sym s
	.addrsig_sym t
	.addrsig_sym u
	.addrsig_sym w
	.addrsig_sym l
	.addrsig_sym f
	.addrsig_sym g
	.addrsig_sym d
	.addrsig_sym c

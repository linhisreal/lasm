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
	stp	x28, x27, [sp, #-80]!           // 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
	mov	w12, #20077                     // =0x4e6d
	mov	w16, #19923                     // =0x4dd3
	mov	w4, #21387                      // =0x538b
	mov	w7, #12737                      // =0x31c1
	mov	w21, #61441                     // =0xf001
	stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
	mov	x8, xzr
	adrp	x9, a
	add	x9, x9, :lo12:a
	mov	w10, #7                         // =0x7
	adrp	x11, b
	add	x11, x11, :lo12:b
	movk	w12, #16838, lsl #16
	adrp	x13, s
	add	x13, x13, :lo12:s
	mov	w14, #12345                     // =0x3039
	adrp	x15, t
	add	x15, x15, :lo12:t
	movk	w16, #4194, lsl #16
	adrp	x17, u
	add	x17, x17, :lo12:u
	mov	w18, #1000                      // =0x3e8
	adrp	x0, w
	add	x0, x0, :lo12:w
	mov	w1, #7919                       // =0x1eef
	adrp	x2, l
	add	x2, x2, :lo12:l
	mov	x3, #-1099511627776             // =0xffffff0000000000
	movk	w4, #1539, lsl #16
	mov	w5, #2001                       // =0x7d1
	adrp	x6, f
	add	x6, x6, :lo12:f
	movk	w7, #20833, lsl #16
	mov	w19, #777                       // =0x309
	adrp	x20, g
	add	x20, x20, :lo12:g
	movk	w21, #255, lsl #16
	adrp	x22, d
	add	x22, x22, :lo12:d
	stp	x26, x25, [sp, #16]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             // 16-byte Folded Spill
.LBB1_1:                                // =>This Inner Loop Header: Depth=1
	madd	w10, w10, w12, w14
	umull	x23, w10, w7
	lsr	w27, w10, #3
	lsr	w28, w10, #11
	umull	x24, w10, w4
	umull	x26, w10, w16
	lsr	x23, x23, #32
	lsr	x24, x24, #32
	sub	w25, w10, w23
	lsr	x26, x26, #38
	add	w23, w23, w25, lsr #1
	sub	w25, w10, w24
	add	w24, w24, w25, lsr #1
	lsl	x25, x8, #1
	msub	w26, w26, w18, w10
	lsr	w23, w23, #9
	lsr	w24, w24, #10
	strh	w27, [x13, x25]
	umull	x27, w10, w21
	msub	w23, w23, w19, w10
	strh	w28, [x15, x25]
	lsr	w25, w10, #5
	msub	w24, w24, w5, w10
	strb	w25, [x17, x8]
	lsr	w25, w10, #17
	strb	w25, [x0, x8]
	lsr	x25, x27, #36
	lsr	w27, w10, #8
	scvtf	s0, w23, #2
	lsl	x23, x8, #2
	sub	w24, w24, #1000
	add	w25, w25, w25, lsl #12
	sub	w27, w27, #1024, lsl #12        // =4194304
	str	w27, [x9, x23]
	lsl	x27, x8, #3
	add	x8, x8, #1
	str	s0, [x20, x23]
	scvtf	s0, w24, #3
	sub	w25, w10, w25
	umaddl	x24, w10, w1, x3
	cmp	x8, #203
	str	s0, [x6, x23]
	scvtf	d0, w25, #4
	str	x24, [x2, x27]
	sub	w24, w26, #500
	str	w24, [x11, x23]
	str	d0, [x22, x27]
	b.ne	.LBB1_1
// %bb.2:
	ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
	ldp	x28, x27, [sp], #80             // 16-byte Folded Reload
	ret
.Lfunc_end1:
	.size	fill, .Lfunc_end1-fill
                                        // -- End function
	.p2align	2                               // -- Begin function arith
	.type	arith,@function
arith:                                  // @arith
// %bb.0:
	mov	x8, xzr
	adrp	x9, a
	add	x9, x9, :lo12:a
	adrp	x10, b
	add	x10, x10, :lo12:b
	adrp	x11, c
	add	x11, x11, :lo12:c
.LBB2_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w12, [x9, x8]
	ldr	w13, [x10, x8]
	add	w13, w13, w13, lsl #1
	sub	w12, w12, w12, asr #2
	add	w12, w12, w13
	str	w12, [x11, x8]
	add	x8, x8, #4
	cmp	x8, #812
	b.ne	.LBB2_1
// %bb.2:
	mov	x8, xzr
	adrp	x9, s
	add	x9, x9, :lo12:s
	adrp	x10, t
	add	x10, x10, :lo12:t
	mov	w11, #5                         // =0x5
.LBB2_3:                                // =>This Inner Loop Header: Depth=1
	ldrh	w12, [x9, x8]
	ldrh	w13, [x10, x8]
	madd	w12, w13, w12, w11
	strh	w12, [x9, x8]
	add	x8, x8, #2
	cmp	x8, #406
	b.ne	.LBB2_3
// %bb.4:
	mov	x8, xzr
	adrp	x9, u
	add	x9, x9, :lo12:u
	adrp	x10, w
	add	x10, x10, :lo12:w
.LBB2_5:                                // =>This Inner Loop Header: Depth=1
	ldrb	w11, [x9, x8]
	ldrb	w12, [x10, x8]
	add	w11, w12, w11
	strb	w11, [x9, x8]
	add	x8, x8, #1
	cmp	x8, #203
	b.ne	.LBB2_5
// %bb.6:
	mov	x8, xzr
	adrp	x9, l
	add	x9, x9, :lo12:l
.LBB2_7:                                // =>This Inner Loop Header: Depth=1
	ldr	x10, [x9, x8]
	add	x11, x10, x10, lsl #1
	add	x10, x11, x10, asr #5
	str	x10, [x9, x8]
	add	x8, x8, #8
	cmp	x8, #1624
	b.ne	.LBB2_7
// %bb.8:
	fmov	s0, #1.50000000
	mov	x8, xzr
	adrp	x9, f
	add	x9, x9, :lo12:f
	adrp	x10, g
	add	x10, x10, :lo12:g
.LBB2_9:                                // =>This Inner Loop Header: Depth=1
	ldr	s1, [x9, x8]
	ldr	s2, [x10, x8]
	fmul	s1, s1, s2
	fadd	s1, s1, s0
	str	s1, [x9, x8]
	add	x8, x8, #4
	cmp	x8, #812
	b.ne	.LBB2_9
// %bb.10:
	fmov	d0, #0.50000000
	fmov	d1, #-0.25000000
	mov	x8, xzr
	adrp	x9, d
	add	x9, x9, :lo12:d
.LBB2_11:                               // =>This Inner Loop Header: Depth=1
	ldr	d2, [x9, x8]
	fmul	d3, d2, d0
	fmul	d2, d2, d1
	fadd	d2, d3, d2
	str	d2, [x9, x8]
	add	x8, x8, #8
	cmp	x8, #1624
	b.ne	.LBB2_11
// %bb.12:
	ret
.Lfunc_end2:
	.size	arith, .Lfunc_end2-arith
                                        // -- End function
	.p2align	2                               // -- Begin function report
	.type	report,@function
report:                                 // @report
// %bb.0:
	mov	x9, #899                        // =0x383
	mov	x10, #435                       // =0x1b3
	mov	x11, xzr
	movk	x9, #29597, lsl #16
	movk	x10, #256, lsl #32
	adrp	x12, a
	add	x12, x12, :lo12:a
	movk	x9, #4016, lsl #32
	movk	x9, #5221, lsl #48
	mov	x8, x9
.LBB3_1:                                // =>This Inner Loop Header: Depth=1
	ldrb	w13, [x12, x11]
	add	x11, x11, #1
	cmp	x11, #812
	eor	x8, x8, x13
	mul	x8, x8, x10
	b.ne	.LBB3_1
// %bb.2:
	sub	sp, sp, #32
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w12, #10                        // =0xa
	mov	x13, #4294967296                // =0x100000000
	mov	w11, #22                        // =0x16
	movk	x15, #52429
	add	x16, sp, #8
	mov	x14, #4294967296                // =0x100000000
	strb	w12, [sp, #31]
.LBB3_3:                                // =>This Inner Loop Header: Depth=1
	umulh	x17, x8, x15
	cmp	x8, #9
	add	x14, x14, x13
	lsr	x17, x17, #3
	msub	w18, w17, w12, w8
	orr	w8, w18, #0x30
	strb	w8, [x16, x11]
	sub	x11, x11, #1
	mov	x8, x17
	b.hi	.LBB3_3
// %bb.4:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x14, #32
	add	x8, x8, x11
	mov	x12, xzr
	adrp	x11, b
	add	x11, x11, :lo12:b
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, x9
.LBB3_5:                                // =>This Inner Loop Header: Depth=1
	ldrb	w13, [x11, x12]
	add	x12, x12, #1
	cmp	x12, #812
	eor	x8, x8, x13
	mul	x8, x8, x10
	b.ne	.LBB3_5
// %bb.6:
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w12, #10                        // =0xa
	mov	x13, #4294967296                // =0x100000000
	mov	w11, #22                        // =0x16
	movk	x15, #52429
	add	x16, sp, #8
	mov	x14, #4294967296                // =0x100000000
	strb	w12, [sp, #31]
.LBB3_7:                                // =>This Inner Loop Header: Depth=1
	umulh	x17, x8, x15
	cmp	x8, #9
	add	x14, x14, x13
	lsr	x17, x17, #3
	msub	w18, w17, w12, w8
	orr	w8, w18, #0x30
	strb	w8, [x16, x11]
	sub	x11, x11, #1
	mov	x8, x17
	b.hi	.LBB3_7
// %bb.8:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x14, #32
	add	x8, x8, x11
	mov	x12, xzr
	adrp	x11, c
	add	x11, x11, :lo12:c
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, x9
.LBB3_9:                                // =>This Inner Loop Header: Depth=1
	ldrb	w13, [x11, x12]
	add	x12, x12, #1
	cmp	x12, #812
	eor	x8, x8, x13
	mul	x8, x8, x10
	b.ne	.LBB3_9
// %bb.10:
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w12, #10                        // =0xa
	mov	x13, #4294967296                // =0x100000000
	mov	w11, #22                        // =0x16
	movk	x15, #52429
	add	x16, sp, #8
	mov	x14, #4294967296                // =0x100000000
	strb	w12, [sp, #31]
.LBB3_11:                               // =>This Inner Loop Header: Depth=1
	umulh	x17, x8, x15
	cmp	x8, #9
	add	x14, x14, x13
	lsr	x17, x17, #3
	msub	w18, w17, w12, w8
	orr	w8, w18, #0x30
	strb	w8, [x16, x11]
	sub	x11, x11, #1
	mov	x8, x17
	b.hi	.LBB3_11
// %bb.12:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x14, #32
	add	x8, x8, x11
	mov	x12, xzr
	adrp	x11, s
	add	x11, x11, :lo12:s
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, x9
.LBB3_13:                               // =>This Inner Loop Header: Depth=1
	ldrb	w13, [x11, x12]
	add	x12, x12, #1
	cmp	x12, #406
	eor	x8, x8, x13
	mul	x8, x8, x10
	b.ne	.LBB3_13
// %bb.14:
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w12, #10                        // =0xa
	mov	x13, #4294967296                // =0x100000000
	mov	w11, #22                        // =0x16
	movk	x15, #52429
	add	x16, sp, #8
	mov	x14, #4294967296                // =0x100000000
	strb	w12, [sp, #31]
.LBB3_15:                               // =>This Inner Loop Header: Depth=1
	umulh	x17, x8, x15
	cmp	x8, #9
	add	x14, x14, x13
	lsr	x17, x17, #3
	msub	w18, w17, w12, w8
	orr	w8, w18, #0x30
	strb	w8, [x16, x11]
	sub	x11, x11, #1
	mov	x8, x17
	b.hi	.LBB3_15
// %bb.16:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x14, #32
	add	x8, x8, x11
	mov	x12, xzr
	adrp	x11, t
	add	x11, x11, :lo12:t
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, x9
.LBB3_17:                               // =>This Inner Loop Header: Depth=1
	ldrb	w13, [x11, x12]
	add	x12, x12, #1
	cmp	x12, #406
	eor	x8, x8, x13
	mul	x8, x8, x10
	b.ne	.LBB3_17
// %bb.18:
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w12, #10                        // =0xa
	mov	x13, #4294967296                // =0x100000000
	mov	w11, #22                        // =0x16
	movk	x15, #52429
	add	x16, sp, #8
	mov	x14, #4294967296                // =0x100000000
	strb	w12, [sp, #31]
.LBB3_19:                               // =>This Inner Loop Header: Depth=1
	umulh	x17, x8, x15
	cmp	x8, #9
	add	x14, x14, x13
	lsr	x17, x17, #3
	msub	w18, w17, w12, w8
	orr	w8, w18, #0x30
	strb	w8, [x16, x11]
	sub	x11, x11, #1
	mov	x8, x17
	b.hi	.LBB3_19
// %bb.20:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x14, #32
	add	x8, x8, x11
	mov	x12, xzr
	adrp	x11, u
	add	x11, x11, :lo12:u
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, x9
.LBB3_21:                               // =>This Inner Loop Header: Depth=1
	ldrb	w13, [x11, x12]
	add	x12, x12, #1
	cmp	x12, #203
	eor	x8, x8, x13
	mul	x8, x8, x10
	b.ne	.LBB3_21
// %bb.22:
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w12, #10                        // =0xa
	mov	x13, #4294967296                // =0x100000000
	mov	w11, #22                        // =0x16
	movk	x15, #52429
	add	x16, sp, #8
	mov	x14, #4294967296                // =0x100000000
	strb	w12, [sp, #31]
.LBB3_23:                               // =>This Inner Loop Header: Depth=1
	umulh	x17, x8, x15
	cmp	x8, #9
	add	x14, x14, x13
	lsr	x17, x17, #3
	msub	w18, w17, w12, w8
	orr	w8, w18, #0x30
	strb	w8, [x16, x11]
	sub	x11, x11, #1
	mov	x8, x17
	b.hi	.LBB3_23
// %bb.24:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x14, #32
	add	x8, x8, x11
	mov	x12, xzr
	adrp	x11, w
	add	x11, x11, :lo12:w
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, x9
.LBB3_25:                               // =>This Inner Loop Header: Depth=1
	ldrb	w13, [x11, x12]
	add	x12, x12, #1
	cmp	x12, #203
	eor	x8, x8, x13
	mul	x8, x8, x10
	b.ne	.LBB3_25
// %bb.26:
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w12, #10                        // =0xa
	mov	x13, #4294967296                // =0x100000000
	mov	w11, #22                        // =0x16
	movk	x15, #52429
	add	x16, sp, #8
	mov	x14, #4294967296                // =0x100000000
	strb	w12, [sp, #31]
.LBB3_27:                               // =>This Inner Loop Header: Depth=1
	umulh	x17, x8, x15
	cmp	x8, #9
	add	x14, x14, x13
	lsr	x17, x17, #3
	msub	w18, w17, w12, w8
	orr	w8, w18, #0x30
	strb	w8, [x16, x11]
	sub	x11, x11, #1
	mov	x8, x17
	b.hi	.LBB3_27
// %bb.28:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x14, #32
	add	x8, x8, x11
	mov	x12, xzr
	adrp	x11, l
	add	x11, x11, :lo12:l
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, x9
.LBB3_29:                               // =>This Inner Loop Header: Depth=1
	ldrb	w13, [x11, x12]
	add	x12, x12, #1
	cmp	x12, #1624
	eor	x8, x8, x13
	mul	x8, x8, x10
	b.ne	.LBB3_29
// %bb.30:
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w12, #10                        // =0xa
	mov	x13, #4294967296                // =0x100000000
	mov	w11, #22                        // =0x16
	movk	x15, #52429
	add	x16, sp, #8
	mov	x14, #4294967296                // =0x100000000
	strb	w12, [sp, #31]
.LBB3_31:                               // =>This Inner Loop Header: Depth=1
	umulh	x17, x8, x15
	cmp	x8, #9
	add	x14, x14, x13
	lsr	x17, x17, #3
	msub	w18, w17, w12, w8
	orr	w8, w18, #0x30
	strb	w8, [x16, x11]
	sub	x11, x11, #1
	mov	x8, x17
	b.hi	.LBB3_31
// %bb.32:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x14, #32
	add	x8, x8, x11
	mov	x12, xzr
	adrp	x11, f
	add	x11, x11, :lo12:f
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, x9
.LBB3_33:                               // =>This Inner Loop Header: Depth=1
	ldrb	w13, [x11, x12]
	add	x12, x12, #1
	cmp	x12, #812
	eor	x8, x8, x13
	mul	x8, x8, x10
	b.ne	.LBB3_33
// %bb.34:
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w12, #10                        // =0xa
	mov	x13, #4294967296                // =0x100000000
	mov	w11, #22                        // =0x16
	movk	x15, #52429
	add	x16, sp, #8
	mov	x14, #4294967296                // =0x100000000
	strb	w12, [sp, #31]
.LBB3_35:                               // =>This Inner Loop Header: Depth=1
	umulh	x17, x8, x15
	cmp	x8, #9
	add	x14, x14, x13
	lsr	x17, x17, #3
	msub	w18, w17, w12, w8
	orr	w8, w18, #0x30
	strb	w8, [x16, x11]
	sub	x11, x11, #1
	mov	x8, x17
	b.hi	.LBB3_35
// %bb.36:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x14, #32
	add	x8, x8, x11
	mov	x12, xzr
	adrp	x11, g
	add	x11, x11, :lo12:g
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, x9
.LBB3_37:                               // =>This Inner Loop Header: Depth=1
	ldrb	w13, [x11, x12]
	add	x12, x12, #1
	cmp	x12, #812
	eor	x8, x8, x13
	mul	x8, x8, x10
	b.ne	.LBB3_37
// %bb.38:
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w12, #10                        // =0xa
	mov	x13, #4294967296                // =0x100000000
	mov	w11, #22                        // =0x16
	movk	x15, #52429
	add	x16, sp, #8
	mov	x14, #4294967296                // =0x100000000
	strb	w12, [sp, #31]
.LBB3_39:                               // =>This Inner Loop Header: Depth=1
	umulh	x17, x8, x15
	cmp	x8, #9
	add	x14, x14, x13
	lsr	x17, x17, #3
	msub	w18, w17, w12, w8
	orr	w8, w18, #0x30
	strb	w8, [x16, x11]
	sub	x11, x11, #1
	mov	x8, x17
	b.hi	.LBB3_39
// %bb.40:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x14, #32
	add	x8, x8, x11
	mov	x12, xzr
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	adrp	x8, d
	add	x8, x8, :lo12:d
.LBB3_41:                               // =>This Inner Loop Header: Depth=1
	ldrb	w11, [x8, x12]
	add	x12, x12, #1
	cmp	x12, #1624
	eor	x9, x9, x11
	mul	x9, x9, x10
	b.ne	.LBB3_41
// %bb.42:
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w10, #10                        // =0xa
	mov	x11, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x13, #52429
	add	x14, sp, #8
	mov	x12, #4294967296                // =0x100000000
	strb	w10, [sp, #31]
.LBB3_43:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x9, x13
	cmp	x9, #9
	add	x12, x12, x11
	lsr	x15, x15, #3
	msub	w16, w15, w10, w9
	orr	w9, w16, #0x30
	strb	w9, [x14, x8]
	sub	x8, x8, #1
	mov	x9, x15
	b.hi	.LBB3_43
// %bb.44:
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x9, x8
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	add	sp, sp, #32
	ret
.Lfunc_end3:
	.size	report, .Lfunc_end3-report
                                        // -- End function
	.p2align	2                               // -- Begin function logic
	.type	logic,@function
logic:                                  // @logic
// %bb.0:
	mov	x10, xzr
	adrp	x9, a
	add	x9, x9, :lo12:a
	mov	w11, #65295                     // =0xff0f
	adrp	x8, b
	add	x8, x8, :lo12:b
	mov	w12, #85                        // =0x55
	adrp	x13, c
	add	x13, x13, :lo12:c
.LBB4_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w14, [x9, x10]
	ldr	w15, [x8, x10]
	and	w14, w14, w11
	eor	w15, w15, w12
	orr	w14, w15, w14
	str	w14, [x13, x10]
	add	x10, x10, #4
	cmp	x10, #812
	b.ne	.LBB4_1
// %bb.2:
	mov	x10, xzr
.LBB4_3:                                // =>This Inner Loop Header: Depth=1
	ldr	w11, [x9, x10]
	ldr	w12, [x8, x10]
	cmp	w11, w12
	csel	w11, w11, w12, gt
	str	w11, [x9, x10]
	add	x10, x10, #4
	cmp	x10, #812
	b.ne	.LBB4_3
// %bb.4:
	mov	x9, xzr
.LBB4_5:                                // =>This Inner Loop Header: Depth=1
	ldr	w10, [x8, x9]
	cmp	w10, #0
	cneg	w10, w10, mi
	str	w10, [x8, x9]
	add	x9, x9, #4
	cmp	x9, #812
	b.ne	.LBB4_5
// %bb.6:
	mov	x8, xzr
	adrp	x9, u
	add	x9, x9, :lo12:u
	adrp	x10, w
	add	x10, x10, :lo12:w
.LBB4_7:                                // =>This Inner Loop Header: Depth=1
	ldrb	w11, [x9, x8]
	ldrb	w12, [x10, x8]
	sub	w13, w12, w11
	subs	w11, w11, w12
	csel	w11, w11, w13, hi
	strb	w11, [x9, x8]
	add	x8, x8, #1
	cmp	x8, #203
	b.ne	.LBB4_7
// %bb.8:
	mov	x8, xzr
	adrp	x9, t
	add	x9, x9, :lo12:t
	adrp	x10, s
	add	x10, x10, :lo12:s
.LBB4_9:                                // =>This Inner Loop Header: Depth=1
	ldrh	w11, [x9, x8]
	ldrh	w12, [x10, x8]
	lsl	w13, w11, #1
	cmp	w11, w12
	csinc	w11, w13, wzr, ne
	strh	w11, [x9, x8]
	add	x8, x8, #2
	cmp	x8, #406
	b.ne	.LBB4_9
// %bb.10:
	mov	x8, xzr
	adrp	x9, f
	add	x9, x9, :lo12:f
	adrp	x10, g
	add	x10, x10, :lo12:g
.LBB4_11:                               // =>This Inner Loop Header: Depth=1
	ldr	s0, [x9, x8]
	ldr	s1, [x10, x8]
	fcmp	s0, s1
	fcsel	s0, s1, s0, mi
	str	s0, [x9, x8]
	add	x8, x8, #4
	cmp	x8, #812
	b.ne	.LBB4_11
// %bb.12:
	ret
.Lfunc_end4:
	.size	logic, .Lfunc_end4-logic
                                        // -- End function
	.p2align	2                               // -- Begin function widen
	.type	widen,@function
widen:                                  // @widen
// %bb.0:
	mov	x9, xzr
	adrp	x10, s
	add	x10, x10, :lo12:s
	adrp	x11, t
	add	x11, x11, :lo12:t
	adrp	x8, c
	add	x8, x8, :lo12:c
.LBB5_1:                                // =>This Inner Loop Header: Depth=1
	lsl	x12, x9, #1
	ldrsh	w13, [x10, x12]
	ldrsh	w12, [x11, x12]
	mul	w12, w12, w13
	str	w12, [x8, x9, lsl #2]
	add	x9, x9, #1
	cmp	x9, #203
	b.ne	.LBB5_1
// %bb.2:
	mov	x11, xzr
	adrp	x9, u
	add	x9, x9, :lo12:u
	adrp	x12, w
	add	x12, x12, :lo12:w
.LBB5_3:                                // =>This Inner Loop Header: Depth=1
	ldrb	w13, [x9, x11]
	ldrb	w14, [x12, x11]
	add	w13, w14, w13
	strh	w13, [x10, x11, lsl #1]
	add	x11, x11, #1
	cmp	x11, #203
	b.ne	.LBB5_3
// %bb.4:
	mov	x12, xzr
	adrp	x11, a
	add	x11, x11, :lo12:a
	adrp	x10, b
	add	x10, x10, :lo12:b
	adrp	x13, l
	add	x13, x13, :lo12:l
.LBB5_5:                                // =>This Inner Loop Header: Depth=1
	lsl	x14, x12, #2
	ldrsw	x15, [x11, x14]
	ldrsw	x14, [x10, x14]
	smull	x14, w14, w15
	str	x14, [x13, x12, lsl #3]
	add	x12, x12, #1
	cmp	x12, #203
	b.ne	.LBB5_5
// %bb.6:
	mov	x12, xzr
	adrp	x13, f
	add	x13, x13, :lo12:f
	adrp	x14, d
	add	x14, x14, :lo12:d
.LBB5_7:                                // =>This Inner Loop Header: Depth=1
	ldr	s0, [x13, x12, lsl #2]
	fcvt	d0, s0
	str	d0, [x14, x12, lsl #3]
	add	x12, x12, #1
	cmp	x12, #203
	b.ne	.LBB5_7
// %bb.8:
	mov	x13, xzr
	adrp	x12, g
	add	x12, x12, :lo12:g
.LBB5_9:                                // =>This Inner Loop Header: Depth=1
	ldr	s0, [x12, x13]
	fcvtzs	w14, s0
	str	w14, [x11, x13]
	add	x13, x13, #4
	cmp	x13, #812
	b.ne	.LBB5_9
// %bb.10:
	mov	x11, xzr
.LBB5_11:                               // =>This Inner Loop Header: Depth=1
	ldr	s0, [x10, x11]
	scvtf	s0, s0
	str	s0, [x12, x11]
	add	x11, x11, #4
	cmp	x11, #812
	b.ne	.LBB5_11
// %bb.12:
	mov	x10, xzr
.LBB5_13:                               // =>This Inner Loop Header: Depth=1
	ldr	w11, [x8, x10, lsl #2]
	lsr	w11, w11, #4
	strb	w11, [x9, x10]
	add	x10, x10, #1
	cmp	x10, #203
	b.ne	.LBB5_13
// %bb.14:
	ret
.Lfunc_end5:
	.size	widen, .Lfunc_end5-widen
                                        // -- End function
	.p2align	2                               // -- Begin function reduce
	.type	reduce,@function
reduce:                                 // @reduce
// %bb.0:
	mov	x9, xzr
	mov	x8, xzr
	mov	w13, #-2147483647               // =0x80000001
	adrp	x14, a
	add	x14, x14, :lo12:a
	mov	w12, #2147483647                // =0x7fffffff
	adrp	x10, b
	add	x10, x10, :lo12:b
.LBB6_1:                                // =>This Inner Loop Header: Depth=1
	ldrsw	x11, [x14, x9]
	ldr	w15, [x10, x9]
	add	x9, x9, #4
	cmp	w11, w13
	add	x8, x8, x11
	csel	w13, w11, w13, gt
	cmp	w15, w12
	csel	w12, w15, w12, lt
	cmp	x9, #812
	b.ne	.LBB6_1
// %bb.2:
	mov	x9, xzr
	mov	w10, wzr
	mov	w11, wzr
	adrp	x15, u
	add	x15, x15, :lo12:u
.LBB6_3:                                // =>This Inner Loop Header: Depth=1
	ldrb	w16, [x15, x9]
	and	w10, w10, #0xff
	add	x9, x9, #1
	cmp	w16, w10
	add	w11, w11, w16
	csel	w10, w16, w10, hi
	cmp	x9, #203
	b.ne	.LBB6_3
// %bb.4:
	movi	d0, #0000000000000000
	mov	x9, xzr
	adrp	x15, f
	add	x15, x15, :lo12:f
	adrp	x16, g
	add	x16, x16, :lo12:g
.LBB6_5:                                // =>This Inner Loop Header: Depth=1
	ldr	s1, [x15, x9]
	ldr	s2, [x16, x9]
	add	x9, x9, #4
	cmp	x9, #812
	fmul	s1, s1, s2
	fadd	s0, s0, s1
	b.ne	.LBB6_5
// %bb.6:
	mov	x15, xzr
	mov	w9, wzr
	adrp	x16, c
	add	x16, x16, :lo12:c
.LBB6_7:                                // =>This Inner Loop Header: Depth=1
	ldr	w17, [x14, x15]
	ldr	w18, [x16, x15]
	add	x15, x15, #4
	cmp	w17, w18
	cinc	w9, w9, eq
	cmp	x15, #812
	b.ne	.LBB6_7
// %bb.8:
	sub	sp, sp, #32
	mov	x18, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w14, #10                        // =0xa
	mov	x16, #4294967296                // =0x100000000
	mov	w15, #22                        // =0x16
	movk	x18, #52429
	add	x0, sp, #8
	mov	x17, #4294967296                // =0x100000000
	strb	w14, [sp, #31]
.LBB6_9:                                // =>This Inner Loop Header: Depth=1
	umulh	x1, x8, x18
	cmp	x8, #9
	add	x17, x17, x16
	lsr	x1, x1, #3
	msub	w2, w1, w14, w8
	orr	w8, w2, #0x30
	strb	w8, [x0, x15]
	sub	x15, x15, #1
	mov	x8, x1
	b.hi	.LBB6_9
// %bb.10:
	add	x14, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x17, #32
	add	x8, x14, x15
	sxtw	x18, w13
	mov	x17, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w8, #10                         // =0xa
	mov	x13, #4294967296                // =0x100000000
	mov	w15, #22                        // =0x16
	movk	x17, #52429
	mov	x16, #4294967296                // =0x100000000
	strb	w8, [sp, #31]
.LBB6_11:                               // =>This Inner Loop Header: Depth=1
	umulh	x0, x18, x17
	cmp	x18, #9
	add	x16, x16, x13
	lsr	x0, x0, #3
	msub	w1, w0, w8, w18
	orr	w18, w1, #0x30
	strb	w18, [x14, x15]
	sub	x15, x15, #1
	mov	x18, x0
	b.hi	.LBB6_11
// %bb.12:
	add	x13, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x16, #32
	add	x8, x13, x15
	sxtw	x17, w12
	mov	x16, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w8, #10                         // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w14, #22                        // =0x16
	movk	x16, #52429
	mov	x15, #4294967296                // =0x100000000
	strb	w8, [sp, #31]
.LBB6_13:                               // =>This Inner Loop Header: Depth=1
	umulh	x18, x17, x16
	cmp	x17, #9
	add	x15, x15, x12
	lsr	x18, x18, #3
	msub	w0, w18, w8, w17
	orr	w17, w0, #0x30
	strb	w17, [x13, x14]
	sub	x14, x14, #1
	mov	x17, x18
	b.hi	.LBB6_13
// %bb.14:
	add	x12, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x15, #32
	add	x8, x12, x14
	mov	x16, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w13, #10                        // =0xa
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x14, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x16, #52429
	mov	x15, #4294967296                // =0x100000000
	strb	w13, [sp, #31]
.LBB6_15:                               // =>This Inner Loop Header: Depth=1
	umulh	x17, x11, x16
	cmp	x11, #9
	add	x15, x15, x14
	lsr	x17, x17, #3
	msub	w18, w17, w13, w11
	orr	w11, w18, #0x30
	strb	w11, [x12, x8]
	sub	x8, x8, #1
	mov	x11, x17
	b.hi	.LBB6_15
// %bb.16:
	add	x11, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x15, #32
	add	x8, x11, x8
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w12, #10                        // =0xa
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x13, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x15, #52429
	mov	x14, #4294967296                // =0x100000000
	strb	w12, [sp, #31]
.LBB6_17:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x10, x15
	cmp	x10, #9
	add	x14, x14, x13
	lsr	x16, x16, #3
	msub	w17, w16, w12, w10
	orr	w10, w17, #0x30
	strb	w10, [x11, x8]
	sub	x8, x8, #1
	mov	x10, x16
	b.hi	.LBB6_17
// %bb.18:
	add	x10, sp, #8
	asr	x2, x14, #32
	mov	w0, #1                          // =0x1
	add	x8, x10, x8
	fmov	w14, s0
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w11, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x15, #52429
	mov	x13, #4294967296                // =0x100000000
	strb	w11, [sp, #31]
.LBB6_19:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x14, x15
	cmp	x14, #9
	add	x13, x13, x12
	lsr	x16, x16, #3
	msub	w17, w16, w11, w14
	orr	w14, w17, #0x30
	strb	w14, [x10, x8]
	sub	x8, x8, #1
	mov	x14, x16
	b.hi	.LBB6_19
// %bb.20:
	add	x10, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x10, x8
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w11, #10                        // =0xa
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x14, #52429
	mov	x13, #4294967296                // =0x100000000
	strb	w11, [sp, #31]
.LBB6_21:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x9, x14
	cmp	x9, #9
	add	x13, x13, x12
	lsr	x15, x15, #3
	msub	w16, w15, w11, w9
	orr	w9, w16, #0x30
	strb	w9, [x10, x8]
	sub	x8, x8, #1
	mov	x9, x15
	b.hi	.LBB6_21
// %bb.22:
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x9, x8
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	add	sp, sp, #32
	ret
.Lfunc_end6:
	.size	reduce, .Lfunc_end6-reduce
                                        // -- End function
	.p2align	2                               // -- Begin function shuffle
	.type	shuffle,@function
shuffle:                                // @shuffle
// %bb.0:
	mov	x8, xzr
	mov	w9, #808                        // =0x328
	adrp	x10, a
	add	x10, x10, :lo12:a
.LBB7_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w11, [x10, x9]
	ldr	w12, [x10, x8]
	str	w11, [x10, x8]
	add	x8, x8, #4
	str	w12, [x10, x9]
	sub	x9, x9, #4
	cmp	x9, #404
	b.ne	.LBB7_1
// %bb.2:
	mov	x8, xzr
	mov	w9, #202                        // =0xca
	adrp	x10, u
	add	x10, x10, :lo12:u
.LBB7_3:                                // =>This Inner Loop Header: Depth=1
	ldrb	w11, [x10, x9]
	ldrb	w12, [x10, x8]
	strb	w11, [x10, x8]
	add	x8, x8, #1
	cmp	x8, #101
	strb	w12, [x10, x9]
	sub	x9, x9, #1
	b.ne	.LBB7_3
// %bb.4:
	mov	x8, xzr
	adrp	x9, s+2
	add	x9, x9, :lo12:s+2
	adrp	x10, a+4
	add	x10, x10, :lo12:a+4
	adrp	x11, c
	add	x11, x11, :lo12:c
	adrp	x12, t
	add	x12, x12, :lo12:t
.LBB7_5:                                // =>This Inner Loop Header: Depth=1
	ldp	w13, w14, [x10, #-4]
	ldurh	w15, [x9, #-2]
	ldrh	w16, [x9], #4
	add	x10, x10, #8
	add	w13, w14, w13
	str	w13, [x11, x8, lsl #2]
	sub	w13, w15, w16
	strh	w13, [x12, x8, lsl #1]
	add	x8, x8, #1
	cmp	x8, #101
	b.ne	.LBB7_5
// %bb.6:
	ret
.Lfunc_end7:
	.size	shuffle, .Lfunc_end7-shuffle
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

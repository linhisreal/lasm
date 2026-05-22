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
	movi	v0.4s, #3
	mov	x8, xzr
	adrp	x9, a
	add	x9, x9, :lo12:a
	adrp	x10, b
	add	x10, x10, :lo12:b
	adrp	x11, c
	add	x11, x11, :lo12:c
.LBB2_1:                                // =>This Inner Loop Header: Depth=1
	add	x12, x9, x8
	ldp	q1, q2, [x12]
	add	x12, x10, x8
	sshr	v3.4s, v1.4s, #2
	sshr	v4.4s, v2.4s, #2
	sub	v1.4s, v1.4s, v3.4s
	sub	v2.4s, v2.4s, v4.4s
	ldp	q3, q4, [x12]
	add	x12, x11, x8
	add	x8, x8, #32
	cmp	x8, #800
	mla	v1.4s, v3.4s, v0.4s
	mla	v2.4s, v4.4s, v0.4s
	stp	q1, q2, [x12]
	b.ne	.LBB2_1
// %bb.2:
	adrp	x9, a+800
	add	x9, x9, :lo12:a+800
	adrp	x10, b+800
	add	x10, x10, :lo12:b+800
	mov	x8, xzr
	ldp	w11, w14, [x10]
	ldp	w12, w13, [x9]
	ldr	w9, [x9, #8]
	ldr	w10, [x10, #8]
	add	w11, w11, w11, lsl #1
	add	w14, w14, w14, lsl #1
	sub	w12, w12, w12, asr #2
	sub	w13, w13, w13, asr #2
	add	w10, w10, w10, lsl #1
	sub	w9, w9, w9, asr #2
	add	w11, w12, w11
	add	w12, w13, w14
	adrp	x13, c+800
	add	x13, x13, :lo12:c+800
	add	w10, w9, w10
	adrp	x9, s
	add	x9, x9, :lo12:s
	str	w10, [x13, #8]
	adrp	x10, t
	add	x10, x10, :lo12:t
	stp	w11, w12, [x13]
.LBB2_3:                                // =>This Inner Loop Header: Depth=1
	movi	v0.8h, #5
	add	x11, x9, x8
	add	x12, x10, x8
	movi	v1.8h, #5
	ldp	q2, q5, [x12]
	ldp	q3, q4, [x11]
	add	x8, x8, #32
	cmp	x8, #384
	mla	v0.8h, v2.8h, v3.8h
	mla	v1.8h, v5.8h, v4.8h
	stp	q0, q1, [x11]
	b.ne	.LBB2_3
// %bb.4:
	adrp	x9, s+384
	add	x9, x9, :lo12:s+384
	adrp	x11, t+384
	add	x11, x11, :lo12:t+384
	ldrh	w12, [x9]
	ldrh	w14, [x9, #2]
	ldrh	w13, [x11]
	ldrh	w15, [x11, #2]
	mov	w10, #5                         // =0x5
	ldrh	w16, [x11, #4]
	ldrh	w17, [x11, #12]
	ldrh	w18, [x11, #14]
	madd	w12, w13, w12, w10
	ldrh	w13, [x9, #4]
	mov	x8, xzr
	madd	w14, w15, w14, w10
	ldrh	w15, [x11, #8]
	madd	w13, w16, w13, w10
	ldrh	w16, [x11, #10]
	strh	w12, [x9]
	ldrh	w12, [x9, #6]
	strh	w14, [x9, #2]
	ldrh	w14, [x11, #6]
	strh	w13, [x9, #4]
	ldrh	w13, [x9, #8]
	madd	w12, w14, w12, w10
	ldrh	w14, [x9, #10]
	madd	w13, w15, w13, w10
	ldrh	w15, [x9, #12]
	madd	w14, w16, w14, w10
	ldrh	w16, [x9, #14]
	strh	w12, [x9, #6]
	madd	w12, w17, w15, w10
	ldrh	w15, [x11, #16]
	strh	w13, [x9, #8]
	madd	w13, w18, w16, w10
	ldrh	w16, [x9, #18]
	strh	w14, [x9, #10]
	ldrh	w14, [x9, #16]
	ldrh	w17, [x11, #18]
	strh	w12, [x9, #12]
	adrp	x12, u
	add	x12, x12, :lo12:u
	strh	w13, [x9, #14]
	adrp	x13, w
	add	x13, x13, :lo12:w
	ldp	q0, q3, [x13]
	madd	w14, w15, w14, w10
	ldp	q1, q2, [x12]
	ldrh	w11, [x11, #20]
	madd	w15, w17, w16, w10
	strh	w14, [x9, #16]
	ldrh	w14, [x9, #20]
	add	v0.16b, v0.16b, v1.16b
	ldp	q1, q5, [x13, #32]
	add	v2.16b, v3.16b, v2.16b
	ldp	q4, q3, [x12, #32]
	madd	w10, w11, w14, w10
	ldrb	w11, [x12, #200]
	ldrb	w14, [x13, #200]
	strh	w15, [x9, #18]
	add	v1.16b, v1.16b, v4.16b
	add	v3.16b, v5.16b, v3.16b
	stp	q0, q2, [x12]
	strh	w10, [x9, #20]
	add	w9, w14, w11
	ldrb	w10, [x12, #201]
	ldrb	w11, [x13, #201]
	strb	w9, [x12, #200]
	ldrb	w9, [x12, #202]
	stp	q1, q3, [x12, #32]
	ldp	q0, q1, [x12, #64]
	ldp	q2, q3, [x13, #64]
	add	w10, w11, w10
	strb	w10, [x12, #201]
	add	v0.16b, v2.16b, v0.16b
	ldp	q2, q5, [x13, #96]
	add	v1.16b, v3.16b, v1.16b
	ldp	q4, q3, [x12, #96]
	add	v2.16b, v2.16b, v4.16b
	ldp	q4, q7, [x13, #128]
	add	v3.16b, v5.16b, v3.16b
	ldp	q6, q5, [x12, #128]
	stp	q0, q1, [x12, #64]
	add	v4.16b, v4.16b, v6.16b
	add	v0.16b, v7.16b, v5.16b
	stp	q2, q3, [x12, #96]
	ldp	q1, q2, [x12, #160]
	ldp	q5, q3, [x13, #160]
	stp	q4, q0, [x12, #128]
	add	v0.16b, v3.16b, v2.16b
	ldr	d2, [x12, #192]
	ldr	d3, [x13, #192]
	add	v1.16b, v5.16b, v1.16b
	ldrb	w13, [x13, #202]
	add	v2.8b, v3.8b, v2.8b
	add	w11, w13, w9
	adrp	x9, l
	add	x9, x9, :lo12:l
	strb	w11, [x12, #202]
	stp	q1, q0, [x12, #160]
	str	d2, [x12, #192]
.LBB2_5:                                // =>This Inner Loop Header: Depth=1
	add	x10, x9, x8
	add	x8, x8, #16
	ldp	x11, x12, [x10]
	cmp	x8, #1616
	add	x13, x11, x11, lsl #1
	add	x14, x12, x12, lsl #1
	add	x11, x13, x11, asr #5
	add	x12, x14, x12, asr #5
	stp	x11, x12, [x10]
	b.ne	.LBB2_5
// %bb.6:
	adrp	x10, l+1616
	fmov	v0.4s, #1.50000000
	mov	x8, xzr
	ldr	x9, [x10, :lo12:l+1616]
	add	x11, x9, x9, lsl #1
	add	x11, x11, x9, asr #5
	adrp	x9, f
	add	x9, x9, :lo12:f
	str	x11, [x10, :lo12:l+1616]
	adrp	x10, g
	add	x10, x10, :lo12:g
.LBB2_7:                                // =>This Inner Loop Header: Depth=1
	add	x11, x9, x8
	add	x12, x10, x8
	add	x8, x8, #32
	ldp	q1, q4, [x12]
	cmp	x8, #800
	ldp	q2, q3, [x11]
	fmul	v1.4s, v2.4s, v1.4s
	fmul	v2.4s, v3.4s, v4.4s
	fadd	v1.4s, v1.4s, v0.4s
	fadd	v2.4s, v2.4s, v0.4s
	stp	q1, q2, [x11]
	b.ne	.LBB2_7
// %bb.8:
	adrp	x9, f+800
	add	x9, x9, :lo12:f+800
	adrp	x10, g+800
	add	x10, x10, :lo12:g+800
	ldp	s1, s2, [x9]
	ldp	s0, s3, [x10]
	ldr	s4, [x10, #8]
	mov	x8, xzr
	fmul	s0, s1, s0
	ldr	s1, [x9, #8]
	fmul	s2, s2, s3
	fmov	s3, #1.50000000
	fmul	s1, s1, s4
	fadd	s4, s0, s3
	fadd	s2, s2, s3
	fmov	v0.2d, #0.50000000
	fadd	s3, s1, s3
	fmov	v1.2d, #0.25000000
	stp	s4, s2, [x9]
	str	s3, [x9, #8]
	adrp	x9, d
	add	x9, x9, :lo12:d
.LBB2_9:                                // =>This Inner Loop Header: Depth=1
	add	x10, x9, x8
	add	x8, x8, #32
	ldp	q2, q3, [x10]
	cmp	x8, #1600
	fmul	v4.2d, v2.2d, v0.2d
	fmul	v2.2d, v2.2d, v1.2d
	fmul	v5.2d, v3.2d, v0.2d
	fmul	v3.2d, v3.2d, v1.2d
	fsub	v2.2d, v4.2d, v2.2d
	fsub	v3.2d, v5.2d, v3.2d
	stp	q2, q3, [x10]
	b.ne	.LBB2_9
// %bb.10:
	adrp	x8, d+1600
	add	x8, x8, :lo12:d+1600
	fmov	d0, #0.50000000
	fmov	d1, #0.25000000
	ldp	d2, d3, [x8]
	ldr	d4, [x8, #16]
	fmul	d5, d2, d0
	fmul	d2, d2, d1
	fmul	d6, d3, d0
	fmul	d3, d3, d1
	fmul	d0, d4, d0
	fmul	d1, d4, d1
	fsub	d2, d5, d2
	fsub	d3, d6, d3
	fsub	d0, d0, d1
	stp	d2, d3, [x8]
	str	d0, [x8, #16]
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
	mov	w9, #65295                      // =0xff0f
	movi	v0.4s, #85
	mov	x8, xzr
	dup	v1.4s, w9
	adrp	x10, a
	add	x10, x10, :lo12:a
	adrp	x9, b
	add	x9, x9, :lo12:b
	adrp	x11, c
	add	x11, x11, :lo12:c
.LBB4_1:                                // =>This Inner Loop Header: Depth=1
	add	x12, x10, x8
	add	x13, x9, x8
	ldp	q2, q5, [x13]
	ldp	q3, q4, [x12]
	add	x12, x11, x8
	add	x8, x8, #32
	eor	v2.16b, v2.16b, v0.16b
	eor	v5.16b, v5.16b, v0.16b
	cmp	x8, #800
	and	v3.16b, v3.16b, v1.16b
	and	v4.16b, v4.16b, v1.16b
	orr	v2.16b, v2.16b, v3.16b
	orr	v3.16b, v5.16b, v4.16b
	stp	q2, q3, [x12]
	b.ne	.LBB4_1
// %bb.2:
	adrp	x11, a+800
	add	x11, x11, :lo12:a+800
	adrp	x8, b+800
	add	x8, x8, :lo12:b+800
	mov	w14, #65295                     // =0xff0f
	mov	w17, #85                        // =0x55
	ldp	w13, w15, [x11]
	ldp	w16, w18, [x8]
	ldr	w0, [x11, #8]
	ldr	w1, [x8, #8]
	mov	x12, xzr
	and	w13, w13, w14
	and	w15, w15, w14
	eor	w16, w16, w17
	and	w14, w0, w14
	orr	w13, w16, w13
	eor	w16, w18, w17
	orr	w15, w16, w15
	eor	w16, w1, w17
	adrp	x17, c+800
	add	x17, x17, :lo12:c+800
	stp	w13, w15, [x17]
	orr	w13, w16, w14
	str	w13, [x17, #8]
.LBB4_3:                                // =>This Inner Loop Header: Depth=1
	add	x13, x10, x12
	add	x14, x9, x12
	add	x12, x12, #32
	ldp	q0, q3, [x14]
	cmp	x12, #800
	ldp	q1, q2, [x13]
	smax	v0.4s, v1.4s, v0.4s
	smax	v1.4s, v2.4s, v3.4s
	stp	q0, q1, [x13]
	b.ne	.LBB4_3
// %bb.4:
	ldp	w12, w15, [x8]
	ldp	w13, w14, [x11]
	ldr	w16, [x11, #8]
	ldr	w17, [x8, #8]
	mov	x10, xzr
	cmp	w13, w12
	csel	w12, w13, w12, gt
	cmp	w14, w15
	csel	w13, w14, w15, gt
	cmp	w16, w17
	stp	w12, w13, [x11]
	csel	w12, w16, w17, gt
	str	w12, [x11, #8]
.LBB4_5:                                // =>This Inner Loop Header: Depth=1
	add	x11, x9, x10
	add	x10, x10, #32
	ldp	q0, q1, [x11]
	cmp	x10, #800
	abs	v0.4s, v0.4s
	abs	v1.4s, v1.4s
	stp	q0, q1, [x11]
	b.ne	.LBB4_5
// %bb.6:
	adrp	x10, u
	add	x10, x10, :lo12:u
	adrp	x11, w
	add	x11, x11, :lo12:w
	ldp	q1, q2, [x10]
	ldp	q0, q3, [x11]
	ldrb	w14, [x11, #201]
	ldp	q4, q5, [x11, #32]
	mov	x9, xzr
	ldp	w12, w13, [x8]
	uabd	v0.16b, v1.16b, v0.16b
	uabd	v2.16b, v2.16b, v3.16b
	ldp	q1, q3, [x10, #32]
	cmp	w12, #0
	stp	q0, q2, [x10]
	cneg	w12, w12, mi
	cmp	w13, #0
	uabd	v1.16b, v1.16b, v4.16b
	uabd	v0.16b, v3.16b, v5.16b
	cneg	w13, w13, mi
	ldp	q4, q2, [x10, #64]
	stp	w12, w13, [x8]
	ldp	q6, q3, [x11, #64]
	ldr	w12, [x8, #8]
	stp	q1, q0, [x10, #32]
	ldp	q5, q1, [x10, #96]
	cmp	w12, #0
	uabd	v4.16b, v4.16b, v6.16b
	uabd	v0.16b, v2.16b, v3.16b
	cneg	w12, w12, mi
	ldp	q6, q2, [x11, #96]
	str	w12, [x8, #8]
	ldrb	w8, [x10, #200]
	ldrb	w12, [x11, #200]
	stp	q4, q0, [x10, #64]
	uabd	v3.16b, v5.16b, v6.16b
	uabd	v0.16b, v1.16b, v2.16b
	sub	w13, w12, w8
	ldp	q5, q1, [x10, #128]
	subs	w8, w8, w12
	ldp	q6, q2, [x11, #128]
	ldrb	w12, [x10, #201]
	stp	q3, q0, [x10, #96]
	csel	w8, w8, w13, hi
	ldrb	w13, [x10, #202]
	strb	w8, [x10, #200]
	sub	w8, w14, w12
	subs	w12, w12, w14
	uabd	v4.16b, v5.16b, v6.16b
	uabd	v0.16b, v1.16b, v2.16b
	csel	w8, w12, w8, hi
	ldp	q5, q1, [x10, #160]
	strb	w8, [x10, #201]
	ldp	q6, q2, [x11, #160]
	stp	q4, q0, [x10, #128]
	uabd	v3.16b, v5.16b, v6.16b
	uabd	v0.16b, v1.16b, v2.16b
	ldr	d1, [x10, #192]
	ldr	d2, [x11, #192]
	ldrb	w11, [x11, #202]
	stp	q3, q0, [x10, #160]
	uabd	v0.8b, v1.8b, v2.8b
	sub	w8, w11, w13
	subs	w11, w13, w11
	csel	w11, w11, w8, hi
	adrp	x8, t
	add	x8, x8, :lo12:t
	str	d0, [x10, #192]
	strb	w11, [x10, #202]
	adrp	x10, s
	add	x10, x10, :lo12:s
.LBB4_7:                                // =>This Inner Loop Header: Depth=1
	add	x11, x8, x9
	add	x12, x10, x9
	add	x9, x9, #32
	ldp	q0, q1, [x11]
	cmp	x9, #384
	ldp	q2, q3, [x12]
	add	v4.8h, v0.8h, v0.8h
	cmeq	v0.8h, v0.8h, v2.8h
	add	v2.8h, v1.8h, v1.8h
	cmeq	v1.8h, v1.8h, v3.8h
	bic	v3.16b, v4.16b, v0.16b
	bic	v2.16b, v2.16b, v1.16b
	sub	v0.8h, v3.8h, v0.8h
	sub	v1.8h, v2.8h, v1.8h
	stp	q0, q1, [x11]
	b.ne	.LBB4_7
// %bb.8:
	adrp	x9, t+384
	add	x9, x9, :lo12:t+384
	adrp	x10, s+384
	add	x10, x10, :lo12:s+384
	ldrh	w11, [x9]
	ldrh	w13, [x9, #2]
	ldrh	w12, [x10]
	ldrh	w15, [x10, #2]
	ldrh	w16, [x9, #20]
	lsl	w14, w11, #1
	mov	x8, xzr
	cmp	w11, w12
	ldrh	w12, [x9, #4]
	lsl	w11, w13, #1
	csinc	w14, w14, wzr, ne
	cmp	w13, w15
	ldrh	w13, [x10, #4]
	lsl	w15, w12, #1
	strh	w14, [x9]
	ldrh	w14, [x9, #6]
	csinc	w11, w11, wzr, ne
	cmp	w12, w13
	ldrh	w12, [x10, #6]
	strh	w11, [x9, #2]
	csinc	w11, w15, wzr, ne
	lsl	w13, w14, #1
	strh	w11, [x9, #4]
	cmp	w14, w12
	ldrh	w11, [x9, #8]
	csinc	w12, w13, wzr, ne
	ldrh	w13, [x10, #8]
	ldrh	w14, [x9, #10]
	strh	w12, [x9, #6]
	lsl	w12, w11, #1
	ldrh	w15, [x10, #10]
	cmp	w11, w13
	lsl	w11, w14, #1
	ldrh	w13, [x9, #12]
	csinc	w12, w12, wzr, ne
	cmp	w14, w15
	ldrh	w14, [x10, #12]
	strh	w12, [x9, #8]
	csinc	w11, w11, wzr, ne
	lsl	w12, w13, #1
	strh	w11, [x9, #10]
	cmp	w13, w14
	ldrh	w11, [x9, #14]
	csinc	w12, w12, wzr, ne
	ldrh	w13, [x10, #14]
	ldrh	w14, [x9, #16]
	strh	w12, [x9, #12]
	lsl	w12, w11, #1
	ldrh	w15, [x10, #16]
	cmp	w11, w13
	ldrh	w13, [x9, #18]
	lsl	w11, w14, #1
	csinc	w12, w12, wzr, ne
	cmp	w14, w15
	ldrh	w14, [x10, #18]
	lsl	w15, w13, #1
	ldrh	w10, [x10, #20]
	csinc	w11, w11, wzr, ne
	cmp	w13, w14
	strh	w12, [x9, #14]
	lsl	w12, w16, #1
	strh	w11, [x9, #16]
	csinc	w11, w15, wzr, ne
	cmp	w16, w10
	strh	w11, [x9, #18]
	csinc	w11, w12, wzr, ne
	adrp	x10, f
	add	x10, x10, :lo12:f
	strh	w11, [x9, #20]
	adrp	x9, g
	add	x9, x9, :lo12:g
.LBB4_9:                                // =>This Inner Loop Header: Depth=1
	add	x11, x10, x8
	add	x12, x9, x8
	add	x8, x8, #32
	ldp	q0, q3, [x12]
	cmp	x8, #800
	ldp	q1, q2, [x11]
	fcmgt	v4.4s, v0.4s, v1.4s
	fcmgt	v5.4s, v3.4s, v2.4s
	bif	v0.16b, v1.16b, v4.16b
	mov	v1.16b, v5.16b
	bsl	v1.16b, v3.16b, v2.16b
	stp	q0, q1, [x11]
	b.ne	.LBB4_9
// %bb.10:
	adrp	x8, f+800
	add	x8, x8, :lo12:f+800
	adrp	x9, g+800
	add	x9, x9, :lo12:g+800
	ldp	s1, s2, [x8]
	ldp	s0, s3, [x9]
	ldr	s4, [x9, #8]
	fcmp	s1, s0
	fcsel	s0, s0, s1, mi
	fcmp	s2, s3
	ldr	s1, [x8, #8]
	fcsel	s2, s3, s2, mi
	fcmp	s1, s4
	fcsel	s1, s4, s1, mi
	stp	s0, s2, [x8]
	str	s1, [x8, #8]
	ret
.Lfunc_end4:
	.size	logic, .Lfunc_end4-logic
                                        // -- End function
	.p2align	2                               // -- Begin function widen
	.type	widen,@function
widen:                                  // @widen
// %bb.0:
	adrp	x8, c+32
	add	x8, x8, :lo12:c+32
	adrp	x9, s
	add	x9, x9, :lo12:s
	mov	w10, #16                        // =0x10
	adrp	x11, t
	add	x11, x11, :lo12:t
.LBB5_1:                                // =>This Inner Loop Header: Depth=1
	add	x12, x9, x10
	add	x13, x11, x10
	add	x10, x10, #32
	ldp	q0, q3, [x13, #-16]
	cmp	x10, #400
	ldp	q1, q2, [x12, #-16]
	smull2	v4.4s, v0.8h, v1.8h
	smull	v0.4s, v0.4h, v1.4h
	smull2	v1.4s, v3.8h, v2.8h
	smull	v2.4s, v3.4h, v2.4h
	stp	q0, q4, [x8, #-32]
	stp	q2, q1, [x8], #64
	b.ne	.LBB5_1
// %bb.2:
	adrp	x12, t+384
	add	x12, x12, :lo12:t+384
	ldrsh	w8, [x9, #384]
	ldrsh	w10, [x12]
	ldrsh	w11, [x9, #386]
	ldrsh	w13, [x12, #2]
	ldrsh	w14, [x9, #388]
	ldrsh	w15, [x12, #4]
	ldrsh	w16, [x12, #6]
	mul	w8, w10, w8
	ldrsh	w10, [x9, #390]
	mul	w13, w13, w11
	adrp	x11, c+768
	add	x11, x11, :lo12:c+768
	mul	w14, w15, w14
	ldrsh	w15, [x9, #394]
	mul	w10, w16, w10
	ldrsh	w16, [x12, #10]
	stp	w8, w13, [x11]
	adrp	x8, u
	add	x8, x8, :lo12:u
	ldp	d1, d2, [x8]
	ldrsh	w13, [x9, #392]
	stp	w14, w10, [x11, #8]
	adrp	x10, w
	add	x10, x10, :lo12:w
	ldp	d0, d3, [x10]
	ldrsh	w14, [x12, #8]
	ldrb	w17, [x8, #197]
	ldrb	w18, [x10, #197]
	mul	w13, w14, w13
	uaddl	v0.8h, v0.8b, v1.8b
	ldp	d1, d5, [x10, #16]
	uaddl	v2.8h, v3.8b, v2.8b
	ldp	d4, d3, [x8, #16]
	mul	w14, w16, w15
	ldrsh	w15, [x9, #398]
	ldrsh	w16, [x12, #14]
	uaddl	v1.8h, v1.8b, v4.8b
	uaddl	v3.8h, v5.8b, v3.8b
	stp	q0, q2, [x9]
	ldp	d4, d5, [x8, #48]
	stp	w13, w14, [x11, #16]
	ldrsh	w13, [x9, #396]
	ldrsh	w14, [x12, #12]
	stp	q1, q3, [x9, #32]
	ldp	d0, d1, [x8, #32]
	ldp	d2, d3, [x10, #32]
	mul	w13, w14, w13
	mul	w14, w16, w15
	ldrsh	w15, [x9, #402]
	ldrsh	w16, [x12, #18]
	uaddl	v0.8h, v2.8b, v0.8b
	ldp	d2, d6, [x10, #48]
	uaddl	v1.8h, v3.8b, v1.8b
	stp	w13, w14, [x11, #24]
	ldrsh	w13, [x9, #400]
	ldrsh	w14, [x12, #16]
	ldrsh	w12, [x12, #20]
	uaddl	v2.8h, v2.8b, v4.8b
	uaddl	v4.8h, v6.8b, v5.8b
	ldp	d7, d5, [x8, #64]
	mul	w13, w14, w13
	ldp	d3, d6, [x10, #64]
	stp	q0, q1, [x9, #64]
	mul	w14, w16, w15
	ldrsh	w15, [x9, #404]
	ldrb	w16, [x10, #194]
	stp	q2, q4, [x9, #96]
	ldp	d2, d4, [x8, #80]
	uaddl	v3.8h, v3.8b, v7.8b
	uaddl	v0.8h, v6.8b, v5.8b
	mul	w12, w12, w15
	ldp	d1, d5, [x10, #80]
	stp	w13, w14, [x11, #32]
	ldrb	w13, [x8, #193]
	ldrb	w14, [x10, #193]
	ldrb	w15, [x8, #194]
	str	w12, [x11, #40]
	ldrb	w11, [x8, #192]
	ldrb	w12, [x10, #192]
	stp	q3, q0, [x9, #128]
	uaddl	v0.8h, v1.8b, v2.8b
	uaddl	v1.8h, v5.8b, v4.8b
	ldp	d2, d3, [x8, #96]
	add	w11, w12, w11
	ldp	d4, d5, [x10, #96]
	add	w12, w14, w13
	strh	w11, [x9, #384]
	ldrb	w11, [x8, #195]
	ldrb	w14, [x10, #195]
	stp	q0, q1, [x9, #160]
	add	w13, w16, w15
	ldrb	w15, [x8, #196]
	uaddl	v2.8h, v4.8b, v2.8b
	uaddl	v3.8h, v5.8b, v3.8b
	ldrb	w16, [x10, #196]
	ldp	d4, d0, [x8, #112]
	add	w11, w14, w11
	ldp	d5, d1, [x10, #112]
	add	w14, w16, w15
	strh	w12, [x9, #386]
	ldrb	w12, [x10, #198]
	ldrb	w16, [x10, #199]
	stp	q2, q3, [x9, #192]
	add	w15, w18, w17
	uaddl	v4.8h, v5.8b, v4.8b
	uaddl	v0.8h, v1.8b, v0.8b
	strh	w13, [x9, #388]
	ldp	d1, d2, [x8, #128]
	strh	w11, [x9, #390]
	ldp	d3, d5, [x10, #128]
	ldrb	w11, [x8, #198]
	ldrb	w13, [x8, #199]
	strh	w14, [x9, #392]
	ldrb	w14, [x10, #201]
	stp	q4, q0, [x9, #224]
	add	w11, w12, w11
	uaddl	v0.8h, v3.8b, v1.8b
	uaddl	v1.8h, v5.8b, v2.8b
	add	w12, w16, w13
	ldp	d2, d3, [x8, #144]
	strh	w15, [x9, #394]
	ldp	d4, d5, [x10, #144]
	strh	w11, [x9, #396]
	strh	w12, [x9, #398]
	ldrb	w11, [x8, #200]
	ldrb	w12, [x10, #200]
	stp	q0, q1, [x9, #256]
	ldrb	w13, [x8, #201]
	ldrb	w15, [x8, #202]
	uaddl	v0.8h, v4.8b, v2.8b
	uaddl	v1.8h, v5.8b, v3.8b
	add	w11, w12, w11
	ldp	d2, d3, [x8, #160]
	add	w12, w14, w13
	ldp	d4, d5, [x10, #160]
	strh	w11, [x9, #400]
	strh	w12, [x9, #402]
	mov	w12, #16                        // =0x10
	adrp	x11, a
	add	x11, x11, :lo12:a
	stp	q0, q1, [x9, #288]
	uaddl	v0.8h, v4.8b, v2.8b
	uaddl	v1.8h, v5.8b, v3.8b
	ldp	d2, d5, [x10, #176]
	ldrb	w10, [x10, #202]
	ldp	d3, d4, [x8, #176]
	add	w13, w10, w15
	adrp	x10, l+32
	add	x10, x10, :lo12:l+32
	stp	q0, q1, [x9, #320]
	uaddl	v2.8h, v2.8b, v3.8b
	uaddl	v0.8h, v5.8b, v4.8b
	strh	w13, [x9, #404]
	stp	q2, q0, [x9, #352]
	adrp	x9, b
	add	x9, x9, :lo12:b
.LBB5_3:                                // =>This Inner Loop Header: Depth=1
	add	x13, x11, x12
	add	x14, x9, x12
	add	x12, x12, #32
	ldp	q0, q3, [x14, #-16]
	cmp	x12, #816
	ldp	q1, q2, [x13, #-16]
	smull2	v4.2d, v0.4s, v1.4s
	smull	v0.2d, v0.2s, v1.2s
	smull2	v1.2d, v3.4s, v2.4s
	smull	v2.2d, v3.2s, v2.2s
	stp	q0, q4, [x10, #-32]
	stp	q2, q1, [x10], #64
	b.ne	.LBB5_3
// %bb.4:
	adrp	x12, a+800
	add	x12, x12, :lo12:a+800
	adrp	x10, b+800
	add	x10, x10, :lo12:b+800
	mov	x13, xzr
	ldpsw	x14, x17, [x10]
	ldpsw	x15, x16, [x12]
	ldrsw	x18, [x10, #8]
	smull	x14, w14, w15
	ldrsw	x15, [x12, #8]
	smull	x16, w17, w16
	adrp	x17, l+1600
	add	x17, x17, :lo12:l+1600
	smull	x15, w18, w15
	stp	x14, x16, [x17]
	adrp	x14, d+32
	add	x14, x14, :lo12:d+32
	str	x15, [x17, #16]
	adrp	x15, f
	add	x15, x15, :lo12:f
.LBB5_5:                                // =>This Inner Loop Header: Depth=1
	add	x16, x15, x13
	add	x13, x13, #32
	ldp	q0, q1, [x16]
	cmp	x13, #800
	fcvtl2	v2.2d, v0.4s
	fcvtl	v0.2d, v0.2s
	fcvtl2	v3.2d, v1.4s
	fcvtl	v1.2d, v1.2s
	stp	q0, q2, [x14, #-32]
	stp	q1, q3, [x14], #64
	b.ne	.LBB5_5
// %bb.6:
	adrp	x13, f+800
	add	x13, x13, :lo12:f+800
	mov	x14, xzr
	ldp	s0, s1, [x13]
	ldr	s2, [x13, #8]
	adrp	x13, d+1600
	add	x13, x13, :lo12:d+1600
	fcvt	d2, s2
	fcvt	d0, s0
	fcvt	d1, s1
	str	d2, [x13, #16]
	stp	d0, d1, [x13]
	adrp	x13, g
	add	x13, x13, :lo12:g
.LBB5_7:                                // =>This Inner Loop Header: Depth=1
	add	x15, x13, x14
	ldp	q0, q1, [x15]
	add	x15, x11, x14
	add	x14, x14, #32
	cmp	x14, #800
	fcvtzs	v0.4s, v0.4s
	fcvtzs	v1.4s, v1.4s
	stp	q0, q1, [x15]
	b.ne	.LBB5_7
// %bb.8:
	adrp	x11, g+800
	add	x11, x11, :lo12:g+800
	mov	x14, xzr
	ldp	s0, s1, [x11]
	ldr	s2, [x11, #8]
	fcvtzs	w17, s2
	fcvtzs	w15, s0
	fcvtzs	w16, s1
	str	w17, [x12, #8]
	stp	w15, w16, [x12]
.LBB5_9:                                // =>This Inner Loop Header: Depth=1
	add	x12, x9, x14
	ldp	q0, q1, [x12]
	add	x12, x13, x14
	add	x14, x14, #32
	cmp	x14, #800
	scvtf	v0.4s, v0.4s
	scvtf	v1.4s, v1.4s
	stp	q0, q1, [x12]
	b.ne	.LBB5_9
// %bb.10:
	adrp	x9, c
	add	x9, x9, :lo12:c
	ldr	s18, [x10, #8]
	ldp	q0, q1, [x9, #32]
	ldp	q2, q3, [x9]
	scvtf	s18, s18
	ldp	q4, q5, [x9, #96]
	ldp	q6, q7, [x9, #64]
	xtn	v1.4h, v1.4s
	xtn	v0.4h, v0.4s
	xtn	v3.4h, v3.4s
	xtn	v2.4h, v2.4s
	xtn	v5.4h, v5.4s
	xtn	v4.4h, v4.4s
	str	s18, [x11, #8]
	xtn	v7.4h, v7.4s
	xtn	v6.4h, v6.4s
	ushr	v1.4h, v1.4h, #4
	ldp	s16, s17, [x10]
	ushr	v0.4h, v0.4h, #4
	ushr	v3.4h, v3.4h, #4
	ushr	v2.4h, v2.4h, #4
	ushr	v5.4h, v5.4h, #4
	ushr	v4.4h, v4.4h, #4
	ldr	w10, [x9, #800]
	ushr	v7.4h, v7.4h, #4
	ushr	v6.4h, v6.4h, #4
	scvtf	s16, s16
	mov	v0.d[1], v1.d[0]
	mov	v2.d[1], v3.d[0]
	scvtf	s17, s17
	mov	v4.d[1], v5.d[0]
	ldp	q24, q25, [x9, #416]
	mov	v6.d[1], v7.d[0]
	ldp	q27, q28, [x9, #608]
	lsr	w10, w10, #4
	uzp1	v0.16b, v2.16b, v0.16b
	stp	s16, s17, [x11]
	ldp	q2, q3, [x9, #128]
	strb	w10, [x8, #200]
	uzp1	v1.16b, v6.16b, v4.16b
	ldp	q16, q17, [x9, #192]
	ldp	q4, q5, [x9, #160]
	ldr	w10, [x9, #804]
	ldp	q6, q7, [x9, #224]
	xtn	v18.4h, v3.4s
	xtn	v2.4h, v2.4s
	xtn	v17.4h, v17.4s
	lsr	w10, w10, #4
	stp	q0, q1, [x8]
	xtn	v1.4h, v16.4s
	xtn	v5.4h, v5.4s
	xtn	v4.4h, v4.4s
	xtn	v7.4h, v7.4s
	xtn	v6.4h, v6.4s
	ushr	v16.4h, v18.4h, #4
	ldp	q18, q19, [x9, #288]
	strb	w10, [x8, #201]
	ushr	v20.4h, v1.4h, #4
	ldp	q1, q21, [x9, #352]
	ushr	v0.4h, v5.4h, #4
	ushr	v3.4h, v4.4h, #4
	ushr	v4.4h, v2.4h, #4
	ushr	v2.4h, v7.4h, #4
	ushr	v5.4h, v6.4h, #4
	ushr	v6.4h, v17.4h, #4
	ldp	q7, q17, [x9, #256]
	xtn	v19.4h, v19.4s
	xtn	v18.4h, v18.4s
	xtn	v21.4h, v21.4s
	xtn	v22.4h, v1.4s
	mov	v4.d[1], v16.d[0]
	mov	v20.d[1], v6.d[0]
	mov	v3.d[1], v0.d[0]
	xtn	v17.4h, v17.4s
	xtn	v7.4h, v7.4s
	mov	v5.d[1], v2.d[0]
	ldp	q6, q16, [x9, #320]
	ushr	v19.4h, v19.4h, #4
	ushr	v0.4h, v18.4h, #4
	ushr	v18.4h, v21.4h, #4
	ushr	v2.4h, v22.4h, #4
	ldp	q22, q23, [x9, #384]
	xtn	v21.4h, v6.4s
	ushr	v17.4h, v17.4h, #4
	ushr	v1.4h, v7.4h, #4
	xtn	v16.4h, v16.4s
	uzp1	v6.16b, v4.16b, v3.16b
	uzp1	v7.16b, v20.16b, v5.16b
	mov	v0.d[1], v19.d[0]
	xtn	v3.4h, v25.4s
	xtn	v4.4h, v24.4s
	xtn	v5.4h, v23.4s
	xtn	v19.4h, v22.4s
	mov	v1.d[1], v17.d[0]
	ldp	q22, q23, [x9, #480]
	ushr	v17.4h, v21.4h, #4
	ldp	q20, q21, [x9, #448]
	mov	v2.d[1], v18.d[0]
	ushr	v16.4h, v16.4h, #4
	ushr	v3.4h, v3.4h, #4
	ushr	v18.4h, v4.4h, #4
	xtn	v22.4h, v22.4s
	ushr	v4.4h, v5.4h, #4
	xtn	v5.4h, v23.4s
	xtn	v20.4h, v20.4s
	ldp	q23, q24, [x9, #512]
	ldp	q25, q26, [x9, #544]
	ushr	v19.4h, v19.4h, #4
	mov	v17.d[1], v16.d[0]
	mov	v18.d[1], v3.d[0]
	xtn	v21.4h, v21.4s
	ushr	v3.4h, v22.4h, #4
	xtn	v22.4h, v23.4s
	xtn	v24.4h, v24.4s
	xtn	v16.4h, v26.4s
	xtn	v25.4h, v25.4s
	mov	v19.d[1], v4.d[0]
	ushr	v4.4h, v20.4h, #4
	ldp	q20, q23, [x9, #576]
	ushr	v26.4h, v5.4h, #4
	ushr	v21.4h, v21.4h, #4
	stp	q6, q7, [x8, #32]
	ushr	v24.4h, v24.4h, #4
	uzp1	v1.16b, v1.16b, v0.16b
	uzp1	v2.16b, v17.16b, v2.16b
	ushr	v29.4h, v16.4h, #4
	ushr	v5.4h, v25.4h, #4
	ushr	v16.4h, v22.4h, #4
	xtn	v22.4h, v28.4s
	xtn	v25.4h, v27.4s
	xtn	v23.4h, v23.4s
	xtn	v20.4h, v20.4s
	uzp1	v0.16b, v19.16b, v18.16b
	mov	v3.d[1], v26.d[0]
	mov	v4.d[1], v21.d[0]
	mov	v16.d[1], v24.d[0]
	mov	v5.d[1], v29.d[0]
	ldp	q27, q28, [x9, #768]
	stp	q1, q2, [x8, #64]
	ushr	v17.4h, v22.4h, #4
	ushr	v6.4h, v25.4h, #4
	ushr	v18.4h, v23.4h, #4
	ushr	v7.4h, v20.4h, #4
	ldp	q19, q20, [x9, #672]
	ldp	q21, q22, [x9, #640]
	xtn	v27.4h, v27.4s
	ldp	q23, q24, [x9, #704]
	mov	v6.d[1], v17.d[0]
	ldp	q25, q26, [x9, #736]
	xtn	v20.4h, v20.4s
	xtn	v19.4h, v19.4s
	xtn	v22.4h, v22.4s
	xtn	v21.4h, v21.4s
	xtn	v24.4h, v24.4s
	xtn	v23.4h, v23.4s
	xtn	v17.4h, v28.4s
	xtn	v26.4h, v26.4s
	xtn	v25.4h, v25.4s
	mov	v7.d[1], v18.d[0]
	ushr	v18.4h, v20.4h, #4
	uzp1	v3.16b, v4.16b, v3.16b
	uzp1	v5.16b, v16.16b, v5.16b
	ushr	v19.4h, v19.4h, #4
	ushr	v20.4h, v22.4h, #4
	ushr	v21.4h, v21.4h, #4
	ushr	v24.4h, v24.4h, #4
	ushr	v23.4h, v23.4h, #4
	ushr	v4.4h, v17.4h, #4
	ushr	v22.4h, v26.4h, #4
	ushr	v25.4h, v25.4h, #4
	ushr	v17.4h, v27.4h, #4
	mov	v19.d[1], v18.d[0]
	mov	v21.d[1], v20.d[0]
	uzp1	v1.16b, v7.16b, v6.16b
	mov	v23.d[1], v24.d[0]
	stp	q0, q3, [x8, #96]
	ldr	w9, [x9, #808]
	mov	v25.d[1], v22.d[0]
	mov	v17.d[1], v4.d[0]
	lsr	w9, w9, #4
	uzp1	v0.16b, v21.16b, v19.16b
	stp	q5, q1, [x8, #128]
	strb	w9, [x8, #202]
	uzp1	v2.16b, v23.16b, v25.16b
	xtn	v1.8b, v17.8h
	stp	q0, q2, [x8, #160]
	str	d1, [x8, #192]
	ret
.Lfunc_end5:
	.size	widen, .Lfunc_end5-widen
                                        // -- End function
	.p2align	2                               // -- Begin function reduce
	.type	reduce,@function
reduce:                                 // @reduce
// %bb.0:
	mov	w8, #-2147483647                // =0x80000001
	movi	v0.2d, #0000000000000000
	movi	v1.2d, #0000000000000000
	dup	v2.4s, w8
	movi	v4.2d, #0000000000000000
	mov	x9, xzr
	movi	v3.2d, #0000000000000000
	mvni	v5.4s, #128, lsl #24
	adrp	x8, a
	add	x8, x8, :lo12:a
	mvni	v6.4s, #128, lsl #24
	adrp	x10, b
	add	x10, x10, :lo12:b
	mov	v7.16b, v2.16b
.LBB6_1:                                // =>This Inner Loop Header: Depth=1
	add	x11, x8, x9
	add	x12, x10, x9
	add	x9, x9, #32
	ldp	q16, q17, [x11]
	cmp	x9, #800
	ldp	q18, q19, [x12]
	saddw2	v1.2d, v1.2d, v16.4s
	saddw	v0.2d, v0.2d, v16.2s
	smax	v2.4s, v16.4s, v2.4s
	saddw2	v3.2d, v3.2d, v17.4s
	saddw	v4.2d, v4.2d, v17.2s
	smax	v7.4s, v17.4s, v7.4s
	smin	v5.4s, v18.4s, v5.4s
	smin	v6.4s, v19.4s, v6.4s
	b.ne	.LBB6_1
// %bb.2:
	sub	sp, sp, #96
	adrp	x9, u
	add	x9, x9, :lo12:u
	stp	d9, d8, [sp, #80]               // 16-byte Folded Spill
	ldp	q24, q17, [x9, #32]
	stp	d13, d12, [sp, #48]             // 16-byte Folded Spill
	ldp	q23, q18, [x9]
	smax	v2.4s, v2.4s, v7.4s
	ldp	q20, q16, [x9, #64]
	smin	v5.4s, v5.4s, v6.4s
	ldp	q22, q19, [x9, #96]
	add	v0.2d, v4.2d, v0.2d
	uaddl2	v21.8h, v18.16b, v17.16b
	uaddl	v26.8h, v18.8b, v17.8b
	uaddl	v30.8h, v23.8b, v24.8b
	ushll2	v25.8h, v16.16b, #0
	uaddl2	v8.8h, v23.16b, v24.16b
	ushll	v27.8h, v16.8b, #0
	ushll2	v28.8h, v19.16b, #0
	ushll	v9.8h, v20.8b, #0
	ushll2	v12.8h, v20.16b, #0
	stp	d11, d10, [sp, #64]             // 16-byte Folded Spill
	ushll	v10.8h, v19.8b, #0
	umax	v23.16b, v24.16b, v23.16b
	uaddl	v29.4s, v21.4h, v25.4h
	uaddl2	v31.4s, v21.8h, v25.8h
	uaddl	v13.4s, v26.4h, v27.4h
	ldp	q25, q21, [x9, #128]
	uaddl2	v26.4s, v26.8h, v27.8h
	str	d14, [sp, #32]                  // 8-byte Folded Spill
	umax	v17.16b, v17.16b, v18.16b
	ldr	d6, [x9, #192]
	umax	v20.16b, v20.16b, v23.16b
	smaxv	s2, v2.4s
	add	v1.2d, v3.2d, v1.2d
	uaddw	v27.4s, v29.4s, v28.4h
	uaddw2	v28.4s, v31.4s, v28.8h
	uaddl2	v31.4s, v30.8h, v9.8h
	uaddl	v30.4s, v30.4h, v9.4h
	uaddl	v9.4s, v8.4h, v12.4h
	ushll	v29.8h, v22.8b, #0
	uaddl2	v8.4s, v8.8h, v12.8h
	ushll2	v12.8h, v22.16b, #0
	ushll2	v11.8h, v21.16b, #0
	uaddw2	v14.4s, v26.4s, v10.8h
	uaddw	v10.4s, v13.4s, v10.4h
	ushll	v18.8h, v25.8b, #0
	uaddw2	v31.4s, v31.4s, v29.8h
	umax	v16.16b, v16.16b, v17.16b
	adrp	x11, a+800
	add	x11, x11, :lo12:a+800
	uaddw	v29.4s, v30.4s, v29.4h
	uaddw	v30.4s, v9.4s, v12.4h
	uaddw	v26.4s, v27.4s, v11.4h
	uaddw2	v27.4s, v28.4s, v11.8h
	ldrsw	x17, [x11, #8]
	ushll	v28.8h, v21.8b, #0
	uaddw2	v8.4s, v8.4s, v12.8h
	ldrb	w1, [x9, #201]
	ushll2	v9.8h, v25.16b, #0
	ldp	q11, q24, [x9, #160]
	uaddw	v29.4s, v29.4s, v18.4h
	uaddw2	v18.4s, v31.4s, v18.8h
	umax	v20.16b, v22.16b, v20.16b
	uaddw	v10.4s, v10.4s, v28.4h
	uaddw2	v28.4s, v14.4s, v28.8h
	mov	x10, xzr
	uaddw	v30.4s, v30.4s, v9.4h
	ushll2	v12.8h, v24.16b, #0
	uaddw2	v8.4s, v8.4s, v9.8h
	ushll	v9.8h, v24.8b, #0
	ushll2	v31.8h, v11.16b, #0
	ushll	v17.8h, v11.8b, #0
	ldpsw	x15, x13, [x11]
	uaddw	v26.4s, v26.4s, v12.4h
	umax	v16.16b, v19.16b, v16.16b
	uaddw2	v27.4s, v27.4s, v12.8h
	uaddw2	v23.4s, v28.4s, v9.8h
	uaddw	v28.4s, v10.4s, v9.4h
	uaddw	v30.4s, v30.4s, v31.4h
	add	x2, x13, x17
	uaddw2	v18.4s, v18.4s, v17.8h
	uaddw	v17.4s, v29.4s, v17.4h
	uaddw2	v31.4s, v8.4s, v31.8h
	umax	v20.16b, v25.16b, v20.16b
	ushll	v4.8h, v6.8b, #0
	umax	v16.16b, v21.16b, v16.16b
	sminv	s5, v5.4s
	fmov	w18, s2
	add	v19.4s, v26.4s, v30.4s
	add	v0.2d, v0.2d, v1.2d
	add	v17.4s, v28.4s, v17.4s
	add	v18.4s, v23.4s, v18.4s
	cmp	w15, w18
	add	v22.4s, v27.4s, v31.4s
	csel	w18, w15, w18, gt
	umax	v16.16b, v24.16b, v16.16b
	fmov	w0, s5
	add	v17.4s, v17.4s, v19.4s
	umax	v19.16b, v11.16b, v20.16b
	add	v18.4s, v18.4s, v22.4s
	umax	v16.16b, v19.16b, v16.16b
	add	v17.4s, v17.4s, v18.4s
	movi	v18.2d, #0000000000000000
	umaxv	b16, v16.16b
	addv	s17, v17.4s
	fmov	w12, s16
	mov	v18.s[0], v17.s[0]
	dup	v3.8b, w12
	adrp	x12, b+800
	add	x12, x12, :lo12:b+800
	ldp	w14, w16, [x12]
	uaddw	v7.4s, v18.4s, v4.4h
	ldr	w12, [x12, #8]
	umax	v2.8b, v6.8b, v3.8b
	cmp	w14, w0
	addp	d3, v0.2d
	csel	w14, w14, w0, lt
	cmp	w13, w18
	ldrb	w0, [x9, #200]
	uaddw2	v1.4s, v7.4s, v4.8h
	csel	w18, w13, w18, gt
	cmp	w16, w14
	csel	w16, w16, w14, lt
	cmp	w17, w18
	ldrb	w9, [x9, #202]
	umaxv	b2, v2.8b
	csel	w14, w17, w18, gt
	cmp	w12, w16
	csel	w13, w12, w16, lt
	fmov	x12, d3
	movi	d0, #0000000000000000
	addv	s1, v1.4s
	add	w18, w1, w9
	fmov	w17, s2
	add	x12, x12, x15
	fmov	w15, s1
	cmp	w0, w17
	csel	w16, w0, w17, hi
	cmp	w1, w16
	add	w17, w15, w0
	add	x15, x12, x2
	csel	w0, w1, w16, hi
	add	w12, w17, w18
	adrp	x16, f
	add	x16, x16, :lo12:f
	cmp	w9, w0
	adrp	x17, g
	add	x17, x17, :lo12:g
	csel	w9, w9, w0, hi
.LBB6_3:                                // =>This Inner Loop Header: Depth=1
	add	x18, x16, x10
	add	x0, x17, x10
	add	x10, x10, #32
	ldp	q1, q4, [x0]
	cmp	x10, #800
	ldp	q2, q3, [x18]
	fmul	v1.4s, v2.4s, v1.4s
	mov	s2, v1.s[1]
	fadd	s0, s0, s1
	mov	s5, v1.s[2]
	mov	s1, v1.s[3]
	fadd	s0, s0, s2
	fmul	v2.4s, v3.4s, v4.4s
	fadd	s0, s0, s5
	mov	s3, v2.s[2]
	fadd	s0, s0, s1
	mov	s1, v2.s[1]
	fadd	s0, s0, s2
	fadd	s0, s0, s1
	mov	s1, v2.s[3]
	fadd	s0, s0, s3
	fadd	s0, s0, s1
	b.ne	.LBB6_3
// %bb.4:
	adrp	x10, f+800
	add	x10, x10, :lo12:f+800
	adrp	x17, g+800
	add	x17, x17, :lo12:g+800
	ldp	s2, s3, [x10]
	ldp	s1, s4, [x17]
	mov	x16, xzr
	fmul	s1, s2, s1
	ldr	s2, [x10, #8]
	fadd	s0, s0, s1
	fmul	s1, s3, s4
	ldr	s3, [x17, #8]
	adrp	x17, c
	add	x17, x17, :lo12:c
	fadd	s0, s0, s1
	fmul	s1, s2, s3
	fadd	s2, s0, s1
	movi	v0.2d, #0000000000000000
	movi	v1.2d, #0000000000000000
	fmov	w10, s2
.LBB6_5:                                // =>This Inner Loop Header: Depth=1
	add	x18, x8, x16
	add	x0, x17, x16
	add	x16, x16, #32
	ldp	q2, q3, [x18]
	cmp	x16, #800
	ldp	q4, q5, [x0]
	cmeq	v2.4s, v2.4s, v4.4s
	cmeq	v3.4s, v3.4s, v5.4s
	sub	v0.4s, v0.4s, v2.4s
	sub	v1.4s, v1.4s, v3.4s
	b.ne	.LBB6_5
// %bb.6:
	add	v0.4s, v1.4s, v0.4s
	adrp	x8, c+800
	add	x8, x8, :lo12:c+800
	ldp	w16, w0, [x8]
	ldp	w17, w18, [x11]
	ldr	w11, [x11, #8]
	ldr	w1, [x8, #8]
	mov	w8, #10                         // =0xa
	addv	s0, v0.4s
	strb	w8, [sp, #31]
	cmp	w17, w16
	mov	x17, #4294967296                // =0x100000000
	fmov	w16, s0
	cinc	w16, w16, eq
	cmp	w18, w0
	mov	x0, #-3689348814741910324       // =0xcccccccccccccccc
	cinc	w18, w16, eq
	cmp	w11, w1
	mov	w16, #22                        // =0x16
	cinc	w11, w18, eq
	movk	x0, #52429
	add	x1, sp, #8
	mov	x18, #4294967296                // =0x100000000
.LBB6_7:                                // =>This Inner Loop Header: Depth=1
	umulh	x2, x15, x0
	cmp	x15, #9
	add	x18, x18, x17
	lsr	x2, x2, #3
	msub	w3, w2, w8, w15
	orr	w15, w3, #0x30
	strb	w15, [x1, x16]
	sub	x16, x16, #1
	mov	x15, x2
	b.hi	.LBB6_7
// %bb.8:
	add	x15, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x18, #32
	add	x8, x15, x16
	mov	x18, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w16, #22                        // =0x16
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	sxtw	x0, w14
	mov	w8, #10                         // =0xa
	mov	x14, #4294967296                // =0x100000000
	movk	x18, #52429
	mov	x17, #4294967296                // =0x100000000
	strb	w8, [sp, #31]
.LBB6_9:                                // =>This Inner Loop Header: Depth=1
	umulh	x1, x0, x18
	cmp	x0, #9
	add	x17, x17, x14
	lsr	x1, x1, #3
	msub	w2, w1, w8, w0
	orr	w0, w2, #0x30
	strb	w0, [x15, x16]
	sub	x16, x16, #1
	mov	x0, x1
	b.hi	.LBB6_9
// %bb.10:
	add	x14, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x17, #32
	add	x8, x14, x16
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
	mov	x17, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w14, #10                        // =0xa
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x15, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x17, #52429
	mov	x16, #4294967296                // =0x100000000
	strb	w14, [sp, #31]
.LBB6_13:                               // =>This Inner Loop Header: Depth=1
	umulh	x18, x12, x17
	cmp	x12, #9
	add	x16, x16, x15
	lsr	x18, x18, #3
	msub	w0, w18, w14, w12
	orr	w12, w0, #0x30
	strb	w12, [x13, x8]
	sub	x8, x8, #1
	mov	x12, x18
	b.hi	.LBB6_13
// %bb.14:
	add	x12, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x16, #32
	add	x8, x12, x8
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
	umulh	x17, x9, x16
	cmp	x9, #9
	add	x15, x15, x14
	lsr	x17, x17, #3
	msub	w18, w17, w13, w9
	orr	w9, w18, #0x30
	strb	w9, [x12, x8]
	sub	x8, x8, #1
	mov	x9, x17
	b.hi	.LBB6_15
// %bb.16:
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x15, #32
	add	x8, x9, x8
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
	strb	w10, [x9, x8]
	sub	x8, x8, #1
	mov	x10, x16
	b.hi	.LBB6_17
// %bb.18:
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x14, #32
	add	x8, x9, x8
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w10, #10                        // =0xa
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x14, #52429
	mov	x13, #4294967296                // =0x100000000
	strb	w10, [sp, #31]
.LBB6_19:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x11, x14
	cmp	x11, #9
	add	x13, x13, x12
	lsr	x15, x15, #3
	msub	w16, w15, w10, w11
	orr	w11, w16, #0x30
	strb	w11, [x9, x8]
	sub	x8, x8, #1
	mov	x11, x15
	b.hi	.LBB6_19
// %bb.20:
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x9, x8
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldp	d9, d8, [sp, #80]               // 16-byte Folded Reload
	ldr	d14, [sp, #32]                  // 8-byte Folded Reload
	ldp	d11, d10, [sp, #64]             // 16-byte Folded Reload
	ldp	d13, d12, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #96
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
	adrp	x9, a
	add	x9, x9, :lo12:a
	adrp	x10, t
	add	x10, x10, :lo12:t
	adrp	x11, c
	add	x11, x11, :lo12:c
	adrp	x12, s
	add	x12, x12, :lo12:s
.LBB7_5:                                // =>This Inner Loop Header: Depth=1
	mov	x13, x9
	add	x14, x12, x8
	add	x9, x9, #64
	ld2	{ v0.4s, v1.4s }, [x13], #32
	ld2	{ v2.4s, v3.4s }, [x13]
	add	x13, x11, x8
	add	x8, x8, #32
	ld2	{ v4.8h, v5.8h }, [x14]
	cmp	x8, #384
	add	v0.4s, v1.4s, v0.4s
	add	v1.4s, v3.4s, v2.4s
	sub	v2.8h, v4.8h, v5.8h
	stp	q0, q1, [x13]
	str	q2, [x10], #16
	b.ne	.LBB7_5
// %bb.6:
	adrp	x8, a+768
	add	x8, x8, :lo12:a+768
	adrp	x12, s+384
	add	x12, x12, :lo12:s+384
	adrp	x9, c+384
	add	x9, x9, :lo12:c+384
	ldp	w10, w11, [x8]
	ldrh	w13, [x12]
	ldrh	w14, [x12, #2]
	ldrh	w16, [x12, #6]
	ldp	w17, w18, [x8, #24]
	sub	w13, w13, w14
	add	w10, w11, w10
	adrp	x11, t+192
	add	x11, x11, :lo12:t+192
	ldp	w14, w15, [x8, #8]
	strh	w13, [x11]
	ldrh	w13, [x12, #4]
	add	w14, w15, w14
	stp	w10, w14, [x9]
	sub	w10, w13, w16
	ldrh	w13, [x12, #8]
	ldrh	w14, [x12, #10]
	strh	w10, [x11, #2]
	ldp	w15, w16, [x8, #16]
	sub	w10, w13, w14
	ldrh	w14, [x12, #12]
	strh	w10, [x11, #4]
	add	w10, w18, w17
	add	w13, w16, w15
	ldrh	w15, [x12, #14]
	stp	w13, w10, [x9, #8]
	ldp	w10, w8, [x8, #32]
	sub	w13, w14, w15
	ldrh	w14, [x12, #16]
	ldrh	w12, [x12, #18]
	strh	w13, [x11, #6]
	add	w8, w8, w10
	str	w8, [x9, #16]
	sub	w8, w14, w12
	strh	w8, [x11, #8]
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
	.comm	s,406,16
	.type	t,@object                       // @t
	.local	t
	.comm	t,406,2
	.type	u,@object                       // @u
	.local	u
	.comm	u,203,16
	.type	w,@object                       // @w
	.local	w
	.comm	w,203,16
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
	.comm	c,812,64
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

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
	stp	x24, x23, [sp, #-48]!           // 16-byte Folded Spill
	mov	w11, #20077                     // =0x4e6d
	mov	w14, #19923                     // =0x4dd3
	mov	w0, #21387                      // =0x538b
	mov	w2, #12737                      // =0x31c1
	mov	w4, #61441                      // =0xf001
	mov	x8, xzr
	mov	w9, #7                          // =0x7
	mov	w10, #416                       // =0x1a0
	movk	w11, #16838, lsl #16
	mov	w12, #12345                     // =0x3039
	adrp	x13, .L_MergedGlobals
	add	x13, x13, :lo12:.L_MergedGlobals
	movk	w14, #4194, lsl #16
	mov	w15, #1000                      // =0x3e8
	mov	w16, #7919                      // =0x1eef
	mov	x17, #-1099511627776            // =0xffffff0000000000
	adrp	x18, .L_MergedGlobals.1
	add	x18, x18, :lo12:.L_MergedGlobals.1
	movk	w0, #1539, lsl #16
	mov	w1, #2001                       // =0x7d1
	movk	w2, #20833, lsl #16
	mov	w3, #777                        // =0x309
	movk	w4, #255, lsl #16
	adrp	x5, d
	add	x5, x5, :lo12:d
	stp	x22, x21, [sp, #16]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
.LBB1_1:                                // =>This Inner Loop Header: Depth=1
	madd	w9, w9, w11, w12
	add	x21, x13, x10
	lsl	x20, x8, #2
	add	x10, x10, #2
	umull	x7, w9, w2
	lsr	w23, w9, #3
	umull	x6, w9, w0
	umull	x19, w9, w14
	strh	w23, [x21]
	lsr	w23, w9, #8
	lsr	x7, x7, #32
	lsr	x6, x6, #32
	sub	w24, w9, w7
	lsr	x19, x19, #38
	sub	w22, w9, w6
	add	w7, w7, w24, lsr #1
	umull	x24, w9, w4
	add	w6, w6, w22, lsr #1
	lsr	w22, w9, #11
	msub	w19, w19, w15, w9
	lsr	w7, w7, #9
	lsr	w6, w6, #10
	strh	w22, [x21, #416]
	add	x21, x13, x20
	sub	w22, w23, #1024, lsl #12        // =4194304
	msub	w7, w7, w3, w9
	sub	w19, w19, #500
	msub	w6, w6, w1, w9
	str	w22, [x21, #1280]
	lsr	x22, x24, #36
	str	w19, [x21, #2096]
	lsr	w19, w9, #5
	scvtf	s0, w7, #2
	add	w22, w22, w22, lsl #12
	add	x7, x13, x8
	sub	w6, w6, #1000
	strb	w19, [x7]
	lsr	w19, w9, #17
	scvtf	s1, w6, #3
	sub	w22, w9, w22
	lsl	x6, x8, #3
	str	s0, [x18, x20]
	umaddl	x20, w9, w16, x17
	scvtf	d0, w22, #4
	add	x8, x8, #1
	strb	w19, [x7, #208]
	add	x7, x18, x6
	cmp	x8, #203
	str	s1, [x21, #2912]
	str	x20, [x7, #1648]
	str	d0, [x5, x6]
	b.ne	.LBB1_1
// %bb.2:
	ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
	ldp	x24, x23, [sp], #48             // 16-byte Folded Reload
	ret
.Lfunc_end1:
	.size	fill, .Lfunc_end1-fill
                                        // -- End function
	.p2align	2                               // -- Begin function arith
	.type	arith,@function
arith:                                  // @arith
// %bb.0:
	movi	v0.4s, #3
	mov	x10, xzr
	adrp	x8, .L_MergedGlobals
	add	x8, x8, :lo12:.L_MergedGlobals
	adrp	x9, .L_MergedGlobals.1
	add	x9, x9, :lo12:.L_MergedGlobals.1
.LBB2_1:                                // =>This Inner Loop Header: Depth=1
	add	x11, x8, x10
	ldr	q1, [x11, #1280]
	ldr	q2, [x11, #1296]
	sshr	v3.4s, v1.4s, #2
	sshr	v4.4s, v2.4s, #2
	sub	v1.4s, v1.4s, v3.4s
	sub	v2.4s, v2.4s, v4.4s
	ldr	q3, [x11, #2096]
	ldr	q4, [x11, #2112]
	add	x11, x9, x10
	add	x10, x10, #32
	cmp	x10, #800
	mla	v1.4s, v3.4s, v0.4s
	mla	v2.4s, v4.4s, v0.4s
	stp	q1, q2, [x11, #832]
	b.ne	.LBB2_1
// %bb.2:
	movi	v0.8h, #5
	movi	v1.8h, #5
	ldr	w13, [x8, #2084]
	ldp	q2, q3, [x8, #416]
	movi	v6.8h, #5
	ldp	q4, q5, [x8, #832]
	movi	v17.8h, #5
	ldr	w14, [x8, #2900]
	ldr	w11, [x8, #2080]
	ldr	w12, [x8, #2896]
	ldr	w15, [x8, #2088]
	ldr	w16, [x8, #2904]
	sub	w13, w13, w13, asr #2
	mla	v0.8h, v4.8h, v2.8h
	movi	v2.8h, #5
	mla	v1.8h, v5.8h, v3.8h
	ldp	q3, q16, [x8, #864]
	movi	v4.8h, #5
	ldp	q5, q7, [x8, #448]
	add	w14, w14, w14, lsl #1
	add	w12, w12, w12, lsl #1
	sub	w11, w11, w11, asr #2
	sub	w15, w15, w15, asr #2
	stp	q0, q1, [x8, #416]
	movi	v0.8h, #5
	movi	v1.8h, #5
	mla	v6.8h, v3.8h, v5.8h
	mla	v2.8h, v16.8h, v7.8h
	add	w13, w13, w14
	ldp	q5, q7, [x8, #480]
	add	w14, w16, w16, lsl #1
	ldp	q3, q16, [x8, #896]
	add	w11, w11, w12
	adrp	x12, .L_MergedGlobals.1+1632
	add	x12, x12, :lo12:.L_MergedGlobals.1+1632
	mov	x10, xzr
	stp	q6, q2, [x8, #448]
	mla	v4.8h, v3.8h, v5.8h
	mla	v17.8h, v16.8h, v7.8h
	stp	w11, w13, [x12]
	ldp	q2, q3, [x8, #512]
	add	w11, w15, w14
	ldp	q5, q6, [x8, #928]
	str	w11, [x12, #8]
	ldrh	w12, [x8, #800]
	ldrh	w13, [x8, #1216]
	ldrh	w14, [x8, #802]
	stp	q4, q17, [x8, #480]
	movi	v4.8h, #5
	movi	v17.8h, #5
	mla	v0.8h, v5.8h, v2.8h
	movi	v2.8h, #5
	mla	v1.8h, v6.8h, v3.8h
	ldp	q3, q16, [x8, #960]
	movi	v5.8h, #5
	ldp	q6, q7, [x8, #544]
	ldrh	w15, [x8, #1218]
	mov	w11, #5                         // =0x5
	madd	w12, w13, w12, w11
	stp	q0, q1, [x8, #512]
	movi	v0.8h, #5
	movi	v1.8h, #5
	mla	v4.8h, v3.8h, v6.8h
	mla	v2.8h, v16.8h, v7.8h
	madd	w13, w15, w14, w11
	ldp	q6, q7, [x8, #576]
	ldrh	w14, [x8, #804]
	ldp	q3, q16, [x8, #992]
	ldrh	w15, [x8, #1220]
	strh	w12, [x8, #800]
	stp	q4, q2, [x8, #544]
	ldr	q2, [x8, #1024]
	madd	w12, w15, w14, w11
	mla	v5.8h, v3.8h, v6.8h
	mla	v17.8h, v16.8h, v7.8h
	ldr	q6, [x8, #1040]
	ldp	q3, q4, [x8, #608]
	ldr	q7, [x8, #1072]
	movi	v16.8h, #5
	ldrh	w14, [x8, #806]
	ldrh	w15, [x8, #1222]
	strh	w13, [x8, #802]
	ldrh	w13, [x8, #1224]
	mla	v0.8h, v2.8h, v3.8h
	movi	v3.8h, #5
	stp	q5, q17, [x8, #576]
	mla	v1.8h, v6.8h, v4.8h
	ldp	q4, q5, [x8, #640]
	movi	v2.8h, #5
	ldr	q6, [x8, #1056]
	madd	w14, w15, w14, w11
	strh	w12, [x8, #804]
	ldrh	w12, [x8, #808]
	ldrh	w15, [x8, #1226]
	mla	v3.8h, v7.8h, v5.8h
	movi	v5.8h, #5
	movi	v7.8h, #5
	stp	q0, q1, [x8, #608]
	ldp	q0, q1, [x8, #672]
	mla	v2.8h, v6.8h, v4.8h
	ldr	q4, [x8, #1088]
	ldr	q6, [x8, #1104]
	strh	w14, [x8, #806]
	ldrh	w14, [x8, #810]
	madd	w12, w13, w12, w11
	mla	v5.8h, v4.8h, v0.8h
	movi	v4.8h, #5
	mla	v7.8h, v6.8h, v1.8h
	ldp	q17, q1, [x8, #704]
	ldr	q0, [x8, #1120]
	ldr	q6, [x8, #1136]
	stp	q2, q3, [x8, #640]
	movi	v2.8h, #5
	ldr	q3, [x8, #1152]
	madd	w13, w15, w14, w11
	ldrh	w14, [x8, #812]
	mla	v4.8h, v0.8h, v17.8h
	movi	v0.8h, #5
	mla	v16.8h, v6.8h, v1.8h
	stp	q5, q7, [x8, #672]
	ldp	q5, q6, [x8, #736]
	ldr	q7, [x8, #1168]
	movi	v1.8h, #5
	ldrh	w15, [x8, #1228]
	strh	w12, [x8, #808]
	mla	v0.8h, v3.8h, v5.8h
	movi	v3.8h, #5
	mla	v2.8h, v7.8h, v6.8h
	stp	q4, q16, [x8, #704]
	ldp	q4, q5, [x8, #768]
	ldr	q6, [x8, #1184]
	ldr	q7, [x8, #1200]
	madd	w12, w15, w14, w11
	ldrh	w14, [x8, #814]
	ldrh	w15, [x8, #1230]
	strh	w13, [x8, #810]
	mla	v3.8h, v6.8h, v4.8h
	mla	v1.8h, v7.8h, v5.8h
	stp	q0, q2, [x8, #736]
	ldp	q4, q0, [x8]
	madd	w14, w15, w14, w11
	ldp	q5, q2, [x8, #208]
	strh	w12, [x8, #812]
	ldrh	w12, [x8, #816]
	ldrh	w13, [x8, #1232]
	stp	q3, q1, [x8, #768]
	add	v4.16b, v5.16b, v4.16b
	add	v0.16b, v2.16b, v0.16b
	strh	w14, [x8, #814]
	ldp	q2, q3, [x8, #240]
	madd	w12, w13, w12, w11
	ldrh	w13, [x8, #818]
	ldrh	w14, [x8, #1234]
	stp	q4, q0, [x8]
	ldp	q1, q0, [x8, #32]
	madd	w13, w14, w13, w11
	strh	w12, [x8, #816]
	ldrh	w12, [x8, #820]
	add	v1.16b, v2.16b, v1.16b
	ldp	q2, q5, [x8, #272]
	add	v0.16b, v3.16b, v0.16b
	ldp	q4, q3, [x8, #64]
	strh	w13, [x8, #818]
	ldrh	w13, [x8, #1236]
	add	v2.16b, v2.16b, v4.16b
	ldp	q4, q7, [x8, #304]
	add	v3.16b, v5.16b, v3.16b
	ldp	q6, q5, [x8, #96]
	stp	q1, q0, [x8, #32]
	madd	w11, w13, w12, w11
	ldrb	w12, [x8, #200]
	ldrb	w13, [x8, #408]
	add	v4.16b, v4.16b, v6.16b
	add	v0.16b, v7.16b, v5.16b
	stp	q2, q3, [x8, #64]
	ldp	q2, q3, [x8, #336]
	ldp	q5, q6, [x8, #368]
	strh	w11, [x8, #820]
	add	w11, w13, w12
	ldrb	w12, [x8, #409]
	stp	q4, q0, [x8, #96]
	ldp	q1, q0, [x8, #128]
	strb	w11, [x8, #200]
	ldrb	w11, [x8, #201]
	add	v1.16b, v2.16b, v1.16b
	ldp	q2, q4, [x8, #160]
	add	v0.16b, v3.16b, v0.16b
	add	w11, w12, w11
	ldrb	w12, [x8, #410]
	strb	w11, [x8, #201]
	ldrb	w11, [x8, #202]
	add	v2.16b, v5.16b, v2.16b
	add	v3.16b, v6.16b, v4.16b
	ldr	d4, [x8, #192]
	ldr	d5, [x8, #400]
	add	w11, w12, w11
	stp	q1, q0, [x8, #128]
	add	v0.8b, v5.8b, v4.8b
	strb	w11, [x8, #202]
	stp	q2, q3, [x8, #160]
	str	d0, [x8, #192]
.LBB2_3:                                // =>This Inner Loop Header: Depth=1
	add	x11, x9, x10
	add	x10, x10, #16
	ldr	x12, [x11, #1648]
	ldr	x13, [x11, #1656]
	cmp	x10, #1616
	add	x14, x12, x12, lsl #1
	add	x15, x13, x13, lsl #1
	add	x12, x14, x12, asr #5
	add	x13, x15, x13, asr #5
	str	x12, [x11, #1648]
	str	x13, [x11, #1656]
	b.ne	.LBB2_3
// %bb.4:
	adrp	x11, .L_MergedGlobals.1+3264
	fmov	v0.4s, #1.50000000
	mov	x10, xzr
	ldr	x12, [x11, :lo12:.L_MergedGlobals.1+3264]
	add	x13, x12, x12, lsl #1
	add	x12, x13, x12, asr #5
	str	x12, [x11, :lo12:.L_MergedGlobals.1+3264]
.LBB2_5:                                // =>This Inner Loop Header: Depth=1
	add	x12, x9, x10
	add	x11, x8, x10
	add	x10, x10, #32
	ldp	q2, q4, [x12]
	ldr	q1, [x11, #2912]
	ldr	q3, [x11, #2928]
	cmp	x10, #800
	fmul	v1.4s, v1.4s, v2.4s
	fmul	v2.4s, v3.4s, v4.4s
	fadd	v1.4s, v1.4s, v0.4s
	fadd	v2.4s, v2.4s, v0.4s
	str	q1, [x11, #2912]
	str	q2, [x11, #2928]
	b.ne	.LBB2_5
// %bb.6:
	adrp	x9, .L_MergedGlobals+3712
	add	x9, x9, :lo12:.L_MergedGlobals+3712
	adrp	x10, .L_MergedGlobals.1+800
	add	x10, x10, :lo12:.L_MergedGlobals.1+800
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
.LBB2_7:                                // =>This Inner Loop Header: Depth=1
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
	b.ne	.LBB2_7
// %bb.8:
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
	mov	x12, xzr
	movk	x9, #29597, lsl #16
	movk	x10, #256, lsl #32
	adrp	x11, .L_MergedGlobals
	add	x11, x11, :lo12:.L_MergedGlobals
	movk	x9, #4016, lsl #32
	movk	x9, #5221, lsl #48
	mov	x8, x9
.LBB3_1:                                // =>This Inner Loop Header: Depth=1
	add	x13, x11, x12
	add	x12, x12, #1
	ldrb	w13, [x13, #1280]
	cmp	x12, #812
	eor	x8, x8, x13
	mul	x8, x8, x10
	b.ne	.LBB3_1
// %bb.2:
	sub	sp, sp, #32
	mov	x16, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w13, #10                        // =0xa
	mov	x14, #4294967296                // =0x100000000
	mov	w12, #22                        // =0x16
	movk	x16, #52429
	add	x17, sp, #8
	mov	x15, #4294967296                // =0x100000000
	strb	w13, [sp, #31]
.LBB3_3:                                // =>This Inner Loop Header: Depth=1
	umulh	x18, x8, x16
	cmp	x8, #9
	add	x15, x15, x14
	lsr	x18, x18, #3
	msub	w0, w18, w13, w8
	orr	w8, w0, #0x30
	strb	w8, [x17, x12]
	sub	x12, x12, #1
	mov	x8, x18
	b.hi	.LBB3_3
// %bb.4:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x15, #32
	add	x8, x8, x12
	mov	x13, xzr
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, x9
.LBB3_5:                                // =>This Inner Loop Header: Depth=1
	add	x12, x11, x13
	add	x13, x13, #1
	ldrb	w12, [x12, #2096]
	cmp	x13, #812
	eor	x8, x8, x12
	mul	x8, x8, x10
	b.ne	.LBB3_5
// %bb.6:
	mov	x16, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w13, #10                        // =0xa
	mov	x14, #4294967296                // =0x100000000
	mov	w12, #22                        // =0x16
	movk	x16, #52429
	add	x17, sp, #8
	mov	x15, #4294967296                // =0x100000000
	strb	w13, [sp, #31]
.LBB3_7:                                // =>This Inner Loop Header: Depth=1
	umulh	x18, x8, x16
	cmp	x8, #9
	add	x15, x15, x14
	lsr	x18, x18, #3
	msub	w0, w18, w13, w8
	orr	w8, w0, #0x30
	strb	w8, [x17, x12]
	sub	x12, x12, #1
	mov	x8, x18
	b.hi	.LBB3_7
// %bb.8:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x15, #32
	add	x8, x8, x12
	mov	x13, xzr
	adrp	x12, .L_MergedGlobals.1
	add	x12, x12, :lo12:.L_MergedGlobals.1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, x9
.LBB3_9:                                // =>This Inner Loop Header: Depth=1
	add	x14, x12, x13
	add	x13, x13, #1
	ldrb	w14, [x14, #832]
	cmp	x13, #812
	eor	x8, x8, x14
	mul	x8, x8, x10
	b.ne	.LBB3_9
// %bb.10:
	mov	x17, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w14, #10                        // =0xa
	mov	x15, #4294967296                // =0x100000000
	mov	w13, #22                        // =0x16
	movk	x17, #52429
	add	x18, sp, #8
	mov	x16, #4294967296                // =0x100000000
	strb	w14, [sp, #31]
.LBB3_11:                               // =>This Inner Loop Header: Depth=1
	umulh	x0, x8, x17
	cmp	x8, #9
	add	x16, x16, x15
	lsr	x0, x0, #3
	msub	w1, w0, w14, w8
	orr	w8, w1, #0x30
	strb	w8, [x18, x13]
	sub	x13, x13, #1
	mov	x8, x0
	b.hi	.LBB3_11
// %bb.12:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x16, #32
	add	x8, x8, x13
	mov	x14, xzr
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, x9
.LBB3_13:                               // =>This Inner Loop Header: Depth=1
	add	x13, x11, x14
	add	x14, x14, #1
	ldrb	w13, [x13, #416]
	cmp	x14, #406
	eor	x8, x8, x13
	mul	x8, x8, x10
	b.ne	.LBB3_13
// %bb.14:
	mov	x17, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w14, #10                        // =0xa
	mov	x15, #4294967296                // =0x100000000
	mov	w13, #22                        // =0x16
	movk	x17, #52429
	add	x18, sp, #8
	mov	x16, #4294967296                // =0x100000000
	strb	w14, [sp, #31]
.LBB3_15:                               // =>This Inner Loop Header: Depth=1
	umulh	x0, x8, x17
	cmp	x8, #9
	add	x16, x16, x15
	lsr	x0, x0, #3
	msub	w1, w0, w14, w8
	orr	w8, w1, #0x30
	strb	w8, [x18, x13]
	sub	x13, x13, #1
	mov	x8, x0
	b.hi	.LBB3_15
// %bb.16:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x16, #32
	add	x8, x8, x13
	mov	x14, xzr
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, x9
.LBB3_17:                               // =>This Inner Loop Header: Depth=1
	add	x13, x11, x14
	add	x14, x14, #1
	ldrb	w13, [x13, #832]
	cmp	x14, #406
	eor	x8, x8, x13
	mul	x8, x8, x10
	b.ne	.LBB3_17
// %bb.18:
	mov	x17, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w14, #10                        // =0xa
	mov	x15, #4294967296                // =0x100000000
	mov	w13, #22                        // =0x16
	movk	x17, #52429
	add	x18, sp, #8
	mov	x16, #4294967296                // =0x100000000
	strb	w14, [sp, #31]
.LBB3_19:                               // =>This Inner Loop Header: Depth=1
	umulh	x0, x8, x17
	cmp	x8, #9
	add	x16, x16, x15
	lsr	x0, x0, #3
	msub	w1, w0, w14, w8
	orr	w8, w1, #0x30
	strb	w8, [x18, x13]
	sub	x13, x13, #1
	mov	x8, x0
	b.hi	.LBB3_19
// %bb.20:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x16, #32
	add	x8, x8, x13
	mov	x14, xzr
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, x9
.LBB3_21:                               // =>This Inner Loop Header: Depth=1
	ldrb	w13, [x11, x14]
	add	x14, x14, #1
	cmp	x14, #203
	eor	x8, x8, x13
	mul	x8, x8, x10
	b.ne	.LBB3_21
// %bb.22:
	mov	x17, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w14, #10                        // =0xa
	mov	x15, #4294967296                // =0x100000000
	mov	w13, #22                        // =0x16
	movk	x17, #52429
	add	x18, sp, #8
	mov	x16, #4294967296                // =0x100000000
	strb	w14, [sp, #31]
.LBB3_23:                               // =>This Inner Loop Header: Depth=1
	umulh	x0, x8, x17
	cmp	x8, #9
	add	x16, x16, x15
	lsr	x0, x0, #3
	msub	w1, w0, w14, w8
	orr	w8, w1, #0x30
	strb	w8, [x18, x13]
	sub	x13, x13, #1
	mov	x8, x0
	b.hi	.LBB3_23
// %bb.24:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x16, #32
	add	x8, x8, x13
	mov	x14, xzr
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, x9
.LBB3_25:                               // =>This Inner Loop Header: Depth=1
	add	x13, x11, x14
	add	x14, x14, #1
	ldrb	w13, [x13, #208]
	cmp	x14, #203
	eor	x8, x8, x13
	mul	x8, x8, x10
	b.ne	.LBB3_25
// %bb.26:
	mov	x17, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w14, #10                        // =0xa
	mov	x15, #4294967296                // =0x100000000
	mov	w13, #22                        // =0x16
	movk	x17, #52429
	add	x18, sp, #8
	mov	x16, #4294967296                // =0x100000000
	strb	w14, [sp, #31]
.LBB3_27:                               // =>This Inner Loop Header: Depth=1
	umulh	x0, x8, x17
	cmp	x8, #9
	add	x16, x16, x15
	lsr	x0, x0, #3
	msub	w1, w0, w14, w8
	orr	w8, w1, #0x30
	strb	w8, [x18, x13]
	sub	x13, x13, #1
	mov	x8, x0
	b.hi	.LBB3_27
// %bb.28:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x16, #32
	add	x8, x8, x13
	mov	x14, xzr
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, x9
.LBB3_29:                               // =>This Inner Loop Header: Depth=1
	add	x13, x12, x14
	add	x14, x14, #1
	ldrb	w13, [x13, #1648]
	cmp	x14, #1624
	eor	x8, x8, x13
	mul	x8, x8, x10
	b.ne	.LBB3_29
// %bb.30:
	mov	x17, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w14, #10                        // =0xa
	mov	x15, #4294967296                // =0x100000000
	mov	w13, #22                        // =0x16
	movk	x17, #52429
	add	x18, sp, #8
	mov	x16, #4294967296                // =0x100000000
	strb	w14, [sp, #31]
.LBB3_31:                               // =>This Inner Loop Header: Depth=1
	umulh	x0, x8, x17
	cmp	x8, #9
	add	x16, x16, x15
	lsr	x0, x0, #3
	msub	w1, w0, w14, w8
	orr	w8, w1, #0x30
	strb	w8, [x18, x13]
	sub	x13, x13, #1
	mov	x8, x0
	b.hi	.LBB3_31
// %bb.32:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x16, #32
	add	x8, x8, x13
	mov	x14, xzr
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, x9
.LBB3_33:                               // =>This Inner Loop Header: Depth=1
	add	x13, x11, x14
	add	x14, x14, #1
	ldrb	w13, [x13, #2912]
	cmp	x14, #812
	eor	x8, x8, x13
	mul	x8, x8, x10
	b.ne	.LBB3_33
// %bb.34:
	mov	x16, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w13, #10                        // =0xa
	mov	x14, #4294967296                // =0x100000000
	mov	w11, #22                        // =0x16
	movk	x16, #52429
	add	x17, sp, #8
	mov	x15, #4294967296                // =0x100000000
	strb	w13, [sp, #31]
.LBB3_35:                               // =>This Inner Loop Header: Depth=1
	umulh	x18, x8, x16
	cmp	x8, #9
	add	x15, x15, x14
	lsr	x18, x18, #3
	msub	w0, w18, w13, w8
	orr	w8, w0, #0x30
	strb	w8, [x17, x11]
	sub	x11, x11, #1
	mov	x8, x18
	b.hi	.LBB3_35
// %bb.36:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x15, #32
	add	x8, x8, x11
	mov	x13, xzr
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, x9
.LBB3_37:                               // =>This Inner Loop Header: Depth=1
	ldrb	w11, [x12, x13]
	add	x13, x13, #1
	cmp	x13, #812
	eor	x8, x8, x11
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
	mov	w8, #65295                      // =0xff0f
	movi	v0.4s, #85
	mov	x10, xzr
	dup	v1.4s, w8
	adrp	x8, .L_MergedGlobals
	add	x8, x8, :lo12:.L_MergedGlobals
	adrp	x9, .L_MergedGlobals.1
	add	x9, x9, :lo12:.L_MergedGlobals.1
.LBB4_1:                                // =>This Inner Loop Header: Depth=1
	add	x11, x8, x10
	ldr	q2, [x11, #1280]
	ldr	q3, [x11, #2096]
	ldr	q4, [x11, #1296]
	ldr	q5, [x11, #2112]
	add	x11, x9, x10
	add	x10, x10, #32
	and	v2.16b, v2.16b, v1.16b
	eor	v3.16b, v3.16b, v0.16b
	and	v4.16b, v4.16b, v1.16b
	eor	v5.16b, v5.16b, v0.16b
	cmp	x10, #800
	orr	v2.16b, v3.16b, v2.16b
	orr	v3.16b, v5.16b, v4.16b
	stp	q2, q3, [x11, #832]
	b.ne	.LBB4_1
// %bb.2:
	stp	d15, d14, [sp, #-64]!           // 16-byte Folded Spill
	ldr	q0, [x8, #1280]
	ldr	q1, [x8, #1296]
	mov	w11, #65295                     // =0xff0f
	ldr	q2, [x8, #2096]
	ldr	q3, [x8, #2112]
	mov	w12, #85                        // =0x55
	ldr	q4, [x8, #1312]
	ldr	q5, [x8, #1328]
	ldr	q6, [x8, #2128]
	ldr	q7, [x8, #2144]
	smax	v17.4s, v0.4s, v2.4s
	smax	v16.4s, v1.4s, v3.4s
	ldr	q18, [x8, #1344]
	ldr	q19, [x8, #2160]
	smax	v4.4s, v4.4s, v6.4s
	smax	v7.4s, v5.4s, v7.4s
	ldr	q1, [x8, #1360]
	ldr	q2, [x8, #2176]
	smax	v0.4s, v18.4s, v19.4s
	ldr	q3, [x8, #1376]
	ldr	q5, [x8, #1392]
	ldr	q6, [x8, #2192]
	ldr	q18, [x8, #2208]
	smax	v24.4s, v1.4s, v2.4s
	ldr	q19, [x8, #1408]
	ldr	q20, [x8, #1424]
	ldr	q21, [x8, #2224]
	ldr	q22, [x8, #2240]
	smax	v29.4s, v3.4s, v6.4s
	smax	v1.4s, v5.4s, v18.4s
	ldr	q23, [x8, #1440]
	ldr	q25, [x8, #2256]
	smax	v3.4s, v19.4s, v21.4s
	stp	d9, d8, [sp, #48]               // 16-byte Folded Spill
	smax	v6.4s, v20.4s, v22.4s
	ldr	q5, [x8, #1456]
	smax	v2.4s, v23.4s, v25.4s
	ldr	q18, [x8, #2272]
	ldr	q19, [x8, #1472]
	ldr	q20, [x8, #1488]
	ldr	q21, [x8, #2288]
	ldr	q22, [x8, #2304]
	ldr	q25, [x8, #1504]
	smax	v23.4s, v5.4s, v18.4s
	ldr	q28, [x8, #2320]
	ldr	q31, [x8, #1536]
	smax	v27.4s, v19.4s, v21.4s
	smax	v5.4s, v20.4s, v22.4s
	ldr	q8, [x8, #2352]
	ldr	q26, [x8, #1520]
	smax	v21.4s, v25.4s, v28.4s
	ldr	q30, [x8, #2336]
	str	q17, [x8, #1280]
	ldr	q17, [x8, #1552]
	smax	v18.4s, v31.4s, v8.4s
	ldr	q19, [x8, #2368]
	ldr	q20, [x8, #1568]
	ldr	q28, [x8, #2384]
	smax	v26.4s, v26.4s, v30.4s
	ldr	q31, [x8, #1600]
	ldr	q8, [x8, #2416]
	smax	v25.4s, v17.4s, v19.4s
	ldr	q22, [x8, #1584]
	ldr	q30, [x8, #2400]
	smax	v28.4s, v20.4s, v28.4s
	str	q16, [x8, #1296]
	smax	v19.4s, v31.4s, v8.4s
	str	q4, [x8, #1312]
	ldr	q4, [x8, #1616]
	str	q7, [x8, #1328]
	smax	v22.4s, v22.4s, v30.4s
	ldr	q7, [x8, #2432]
	ldr	q16, [x8, #1632]
	ldr	q17, [x8, #1648]
	ldr	q20, [x8, #2448]
	smax	v30.4s, v4.4s, v7.4s
	ldr	q31, [x8, #2464]
	ldr	q8, [x8, #1664]
	smax	v20.4s, v16.4s, v20.4s
	ldr	q9, [x8, #2480]
	str	q0, [x8, #1344]
	smax	v7.4s, v17.4s, v31.4s
	str	q24, [x8, #1360]
	ldr	q0, [x8, #1680]
	smax	v17.4s, v8.4s, v9.4s
	str	q29, [x8, #1376]
	ldr	q4, [x8, #2496]
	ldr	q16, [x8, #1696]
	ldr	q24, [x8, #1712]
	ldr	q29, [x8, #2512]
	smax	v31.4s, v0.4s, v4.4s
	ldr	q8, [x8, #2528]
	stp	d11, d10, [sp, #32]             // 16-byte Folded Spill
	smax	v4.4s, v16.4s, v29.4s
	ldr	q9, [x8, #1728]
	ldr	q10, [x8, #2544]
	str	q1, [x8, #1392]
	smax	v1.4s, v24.4s, v8.4s
	ldr	q16, [x8, #1760]
	smax	v0.4s, v9.4s, v10.4s
	str	q3, [x8, #1408]
	ldr	q3, [x8, #1744]
	str	q6, [x8, #1424]
	ldr	q6, [x8, #2560]
	ldr	q8, [x8, #2576]
	ldr	q29, [x8, #1776]
	ldr	q9, [x8, #2592]
	ldr	q10, [x8, #1792]
	smax	v24.4s, v3.4s, v6.4s
	smax	v16.4s, v16.4s, v8.4s
	ldr	q11, [x8, #2608]
	smax	v3.4s, v29.4s, v9.4s
	str	q23, [x8, #1456]
	ldr	q6, [x8, #1808]
	ldr	q23, [x8, #2624]
	stp	d13, d12, [sp, #16]             // 16-byte Folded Spill
	ldr	q29, [x8, #1824]
	str	q2, [x8, #1440]
	smax	v2.4s, v10.4s, v11.4s
	ldr	q8, [x8, #1840]
	str	q27, [x8, #1472]
	smax	v27.4s, v6.4s, v23.4s
	ldr	q9, [x8, #2640]
	ldr	q10, [x8, #2656]
	ldr	q11, [x8, #1856]
	ldr	q12, [x8, #2672]
	smax	v23.4s, v29.4s, v9.4s
	str	q1, [x8, #1712]
	ldr	q1, [x8, #2160]
	smax	v6.4s, v8.4s, v10.4s
	str	q5, [x8, #1488]
	smax	v5.4s, v11.4s, v12.4s
	str	q21, [x8, #1504]
	ldr	q21, [x8, #1872]
	ldr	q8, [x8, #1888]
	str	q26, [x8, #1520]
	ldr	q26, [x8, #2688]
	ldr	q9, [x8, #1904]
	ldr	q10, [x8, #2704]
	ldr	q11, [x8, #2720]
	ldr	q12, [x8, #1920]
	smax	v29.4s, v21.4s, v26.4s
	ldr	q13, [x8, #2736]
	str	q16, [x8, #1760]
	abs	v16.4s, v1.4s
	smax	v26.4s, v8.4s, v10.4s
	smax	v21.4s, v9.4s, v11.4s
	ldr	q1, [x8, #2208]
	str	q18, [x8, #1536]
	smax	v18.4s, v12.4s, v13.4s
	str	q25, [x8, #1552]
	ldr	q25, [x8, #1936]
	ldr	q9, [x8, #1952]
	str	q28, [x8, #1568]
	ldr	q28, [x8, #2752]
	ldr	q10, [x8, #1968]
	ldr	q11, [x8, #2768]
	ldr	q12, [x8, #2784]
	ldr	q13, [x8, #1984]
	smax	v8.4s, v25.4s, v28.4s
	ldr	q14, [x8, #2800]
	str	q7, [x8, #1648]
	smax	v28.4s, v9.4s, v11.4s
	smax	v25.4s, v10.4s, v12.4s
	str	q17, [x8, #1664]
	ldr	q7, [x8, #2064]
	ldr	q17, [x8, #2880]
	str	q4, [x8, #1696]
	ldr	q4, [x8, #2128]
	str	q24, [x8, #1744]
	ldr	q24, [x8, #2192]
	str	q27, [x8, #1808]
	abs	v27.4s, v1.4s
	ldr	q1, [x8, #2256]
	str	q22, [x8, #1584]
	smax	v22.4s, v13.4s, v14.4s
	ldr	q10, [x8, #2016]
	str	q19, [x8, #1600]
	ldr	q19, [x8, #2000]
	ldr	q11, [x8, #2032]
	str	q30, [x8, #1616]
	ldr	q30, [x8, #2816]
	ldr	q12, [x8, #2832]
	ldr	q13, [x8, #2848]
	ldr	q14, [x8, #2048]
	ldr	q15, [x8, #2864]
	smax	v9.4s, v19.4s, v30.4s
	smax	v30.4s, v10.4s, v12.4s
	str	q31, [x8, #1680]
	smax	v31.4s, v7.4s, v17.4s
	abs	v17.4s, v4.4s
	smax	v19.4s, v14.4s, v15.4s
	str	q0, [x8, #1728]
	ldr	q0, [x8, #2144]
	ldr	q4, [x8, #2176]
	str	q3, [x8, #1776]
	abs	v3.4s, v24.4s
	abs	v24.4s, v1.4s
	ldr	q1, [x8, #2272]
	str	q20, [x8, #1632]
	smax	v20.4s, v11.4s, v13.4s
	abs	v13.4s, v0.4s
	abs	v0.4s, v4.4s
	ldr	q10, [x8, #2096]
	abs	v15.4s, v1.4s
	ldr	q11, [x8, #2112]
	str	q2, [x8, #1792]
	abs	v12.4s, v10.4s
	ldr	q2, [x8, #2224]
	ldr	q4, [x8, #2240]
	abs	v7.4s, v11.4s
	ldr	q1, [x8, #2320]
	str	q5, [x8, #1856]
	abs	v14.4s, v2.4s
	abs	v2.4s, v4.4s
	ldr	q4, [x8, #2288]
	abs	v10.4s, v1.4s
	ldr	q5, [x8, #2304]
	str	q21, [x8, #1904]
	ldr	q1, [x8, #2336]
	ldr	q21, [x8, #2368]
	str	q6, [x8, #1840]
	abs	v6.4s, v4.4s
	str	q29, [x8, #1872]
	abs	v29.4s, v5.4s
	abs	v4.4s, v1.4s
	str	q8, [x8, #1936]
	abs	v8.4s, v21.4s
	ldr	q5, [x8, #2352]
	ldr	q1, [x8, #2384]
	ldr	q21, [x8, #2432]
	str	q18, [x8, #1920]
	ldr	w10, [x8, #2080]
	ldr	w13, [x8, #2896]
	abs	v18.4s, v5.4s
	abs	v11.4s, v1.4s
	str	q22, [x8, #1984]
	and	w14, w10, w11
	eor	w13, w13, w12
	adrp	x10, .L_MergedGlobals.1+1632
	add	x10, x10, :lo12:.L_MergedGlobals.1+1632
	orr	w13, w13, w14
	ldr	q1, [x8, #2400]
	str	q9, [x8, #2000]
	abs	v9.4s, v21.4s
	ldr	q5, [x8, #2416]
	ldr	q22, [x8, #2448]
	str	q20, [x8, #2032]
	ldr	q20, [x8, #2480]
	ldr	q21, [x8, #2496]
	str	q7, [x8, #2112]
	ldr	q7, [x8, #2528]
	str	q26, [x8, #1888]
	ldr	w14, [x8, #2084]
	ldr	w15, [x8, #2900]
	abs	v26.4s, v7.4s
	str	q28, [x8, #1952]
	abs	v28.4s, v1.4s
	abs	v1.4s, v5.4s
	abs	v5.4s, v22.4s
	and	w14, w14, w11
	eor	w15, w15, w12
	str	q25, [x8, #1968]
	abs	v25.4s, v20.4s
	abs	v20.4s, v21.4s
	orr	w14, w15, w14
	ldr	q22, [x8, #2512]
	ldr	q21, [x8, #2560]
	ldr	q7, [x8, #2576]
	str	q0, [x8, #2176]
	ldr	q0, [x8, #2592]
	str	q12, [x8, #2096]
	abs	v12.4s, v22.4s
	str	q16, [x8, #2160]
	abs	v16.4s, v21.4s
	abs	v21.4s, v7.4s
	abs	v22.4s, v0.4s
	ldr	q7, [x8, #2624]
	ldr	q0, [x8, #2640]
	str	q14, [x8, #2224]
	ldrh	w16, [x8, #820]
	abs	v14.4s, v7.4s
	abs	v7.4s, v0.4s
	ldr	q0, [x8, #2656]
	str	q24, [x8, #2256]
	abs	v24.4s, v0.4s
	ldr	q0, [x8, #2704]
	str	q13, [x8, #2144]
	str	q3, [x8, #2192]
	ldr	q3, [x8, #2608]
	str	q2, [x8, #2240]
	abs	v13.4s, v0.4s
	ldr	q2, [x8, #2672]
	ldr	q0, [x8, #2720]
	str	q4, [x8, #2336]
	ldr	q4, [x8, #2752]
	str	q19, [x8, #2048]
	ldr	q19, [x8, #2464]
	str	q30, [x8, #2016]
	abs	v30.4s, v0.4s
	abs	v0.4s, v4.4s
	str	q31, [x8, #2064]
	abs	v31.4s, v2.4s
	abs	v19.4s, v19.4s
	str	q17, [x8, #2128]
	ldr	q17, [x8, #2544]
	ldr	q2, [x8, #2736]
	str	q27, [x8, #2208]
	abs	v27.4s, v3.4s
	ldr	q3, [x8, #2688]
	str	q6, [x8, #2288]
	ldr	q6, [x8, #2768]
	ldr	q4, [x8, #2784]
	str	q23, [x8, #1824]
	abs	v23.4s, v17.4s
	abs	v17.4s, v3.4s
	str	q29, [x8, #2304]
	abs	v3.4s, v2.4s
	abs	v2.4s, v6.4s
	str	q18, [x8, #2352]
	abs	v29.4s, v4.4s
	str	q28, [x8, #2400]
	ldp	q6, q28, [x8, #208]
	ldp	q18, q4, [x8]
	str	q1, [x8, #2416]
	str	q5, [x8, #2448]
	str	q19, [x8, #2464]
	uabd	v1.16b, v18.16b, v6.16b
	uabd	v5.16b, v4.16b, v28.16b
	str	q10, [x8, #2320]
	ldp	q18, q19, [x8, #32]
	str	q9, [x8, #2432]
	ldp	q6, q28, [x8, #240]
	str	q26, [x8, #2528]
	str	q23, [x8, #2544]
	str	q16, [x8, #2560]
	uabd	v4.16b, v18.16b, v6.16b
	ldr	q6, [x8, #2800]
	ldr	q18, [x8, #2816]
	str	q21, [x8, #2576]
	uabd	v19.16b, v19.16b, v28.16b
	abs	v10.4s, v6.4s
	abs	v9.4s, v18.4s
	str	q22, [x8, #2592]
	ldp	q6, q26, [x8, #272]
	str	q27, [x8, #2608]
	ldp	q18, q23, [x8, #64]
	str	q7, [x8, #2640]
	str	q11, [x8, #2384]
	ldr	q11, [x8, #2864]
	str	q25, [x8, #2480]
	ldr	q25, [x8, #2832]
	uabd	v6.16b, v18.16b, v6.16b
	uabd	v21.16b, v23.16b, v26.16b
	str	q20, [x8, #2496]
	ldp	q18, q22, [x8, #96]
	ldr	q20, [x8, #2848]
	ldp	q16, q23, [x8, #304]
	str	q8, [x8, #2368]
	ldp	q26, q7, [x8, #128]
	abs	v8.4s, v25.4s
	abs	v25.4s, v20.4s
	abs	v20.4s, v11.4s
	str	q31, [x8, #2672]
	uabd	v16.16b, v18.16b, v16.16b
	ldp	q18, q27, [x8, #336]
	uabd	v22.16b, v22.16b, v23.16b
	ldp	q31, q11, [x8, #368]
	str	q12, [x8, #2512]
	uabd	v23.16b, v26.16b, v18.16b
	ldp	q26, q28, [x8, #160]
	str	q24, [x8, #2656]
	uabd	v24.16b, v7.16b, v27.16b
	ldr	q18, [x8, #2880]
	str	q30, [x8, #2720]
	ldp	q27, q30, [x8, #832]
	uabd	v7.16b, v26.16b, v31.16b
	ldp	q31, q12, [x8, #416]
	str	q17, [x8, #2688]
	uabd	v17.16b, v28.16b, v11.16b
	ldr	d26, [x8, #192]
	ldr	d28, [x8, #400]
	add	v11.8h, v27.8h, v27.8h
	str	q3, [x8, #2736]
	str	q2, [x8, #2768]
	abs	v18.4s, v18.4s
	uabd	v3.8b, v26.8b, v28.8b
	cmeq	v26.8h, v27.8h, v31.8h
	str	q29, [x8, #2784]
	ldp	q2, q27, [x8, #864]
	str	q20, [x8, #2864]
	ldp	q28, q31, [x8, #448]
	stp	q1, q5, [x8]
	stp	q4, q19, [x8, #32]
	bic	v11.16b, v11.16b, v26.16b
	str	q0, [x8, #2752]
	cmeq	v0.8h, v30.8h, v12.8h
	add	v30.8h, v30.8h, v30.8h
	cmeq	v29.8h, v27.8h, v31.8h
	add	v31.8h, v2.8h, v2.8h
	cmeq	v28.8h, v2.8h, v28.8h
	stp	q6, q21, [x8, #64]
	add	v27.8h, v27.8h, v27.8h
	stp	q16, q22, [x8, #96]
	ldp	q6, q16, [x8, #512]
	str	q9, [x8, #2816]
	ldp	q2, q9, [x8, #896]
	bic	v20.16b, v31.16b, v28.16b
	str	q8, [x8, #2832]
	str	q25, [x8, #2848]
	ldp	q8, q25, [x8, #480]
	str	q18, [x8, #2880]
	bic	v18.16b, v30.16b, v0.16b
	add	v5.8h, v9.8h, v9.8h
	sub	v1.8h, v20.8h, v28.8h
	ldp	q19, q20, [x8, #928]
	str	q10, [x8, #2800]
	add	v10.8h, v2.8h, v2.8h
	cmeq	v8.8h, v2.8h, v8.8h
	sub	v2.8h, v11.8h, v26.8h
	sub	v18.8h, v18.8h, v0.8h
	cmeq	v25.8h, v9.8h, v25.8h
	add	v21.8h, v19.8h, v19.8h
	cmeq	v6.8h, v19.8h, v6.8h
	bic	v26.16b, v27.16b, v29.16b
	stp	q7, q17, [x8, #160]
	cmeq	v16.8h, v20.8h, v16.8h
	add	v20.8h, v20.8h, v20.8h
	str	d3, [x8, #192]
	ldp	q17, q3, [x8, #960]
	bic	v27.16b, v10.16b, v8.16b
	bic	v5.16b, v5.16b, v25.16b
	sub	v4.8h, v26.8h, v29.8h
	bic	v19.16b, v21.16b, v6.16b
	ldp	d11, d10, [sp, #32]             // 16-byte Folded Reload
	stp	q23, q24, [x8, #128]
	stp	q2, q18, [x8, #832]
	add	v18.8h, v3.8h, v3.8h
	sub	v0.8h, v27.8h, v8.8h
	sub	v6.8h, v19.8h, v6.8h
	ldp	q7, q19, [x8, #544]
	sub	v5.8h, v5.8h, v25.8h
	bic	v2.16b, v20.16b, v16.16b
	stp	q1, q4, [x8, #864]
	stp	w13, w14, [x10]
	ldr	w13, [x8, #2088]
	ldr	w14, [x8, #2904]
	cmeq	v3.8h, v3.8h, v19.8h
	cmeq	v7.8h, v17.8h, v7.8h
	add	v17.8h, v17.8h, v17.8h
	sub	v2.8h, v2.8h, v16.8h
	and	w11, w13, w11
	eor	w12, w14, w12
	stp	q0, q5, [x8, #896]
	ldp	q4, q0, [x8, #992]
	bic	v1.16b, v18.16b, v3.16b
	orr	w11, w12, w11
	ldr	w12, [x8, #2080]
	bic	v17.16b, v17.16b, v7.16b
	ldr	w13, [x8, #2896]
	str	w11, [x10, #8]
	add	v5.8h, v4.8h, v4.8h
	stp	q6, q2, [x8, #928]
	ldr	w11, [x8, #2900]
	sub	v1.8h, v1.8h, v3.8h
	ldp	q16, q3, [x8, #576]
	sub	v7.8h, v17.8h, v7.8h
	ldr	q17, [x8, #1056]
	cmp	w12, w13
	csel	w10, w12, w13, gt
	ldr	w12, [x8, #2088]
	ldr	w13, [x8, #2904]
	cmeq	v4.8h, v4.8h, v16.8h
	add	v18.8h, v17.8h, v17.8h
	str	w10, [x8, #2080]
	ldr	w10, [x8, #2084]
	str	q13, [x8, #2704]
	stp	q7, q1, [x8, #960]
	cmeq	v1.8h, v0.8h, v3.8h
	ldr	q3, [x8, #1024]
	bic	v2.16b, v5.16b, v4.16b
	ldr	q5, [x8, #1040]
	add	v0.8h, v0.8h, v0.8h
	add	v7.8h, v3.8h, v3.8h
	cmp	w10, w11
	str	q15, [x8, #2272]
	add	v16.8h, v5.8h, v5.8h
	csel	w10, w10, w11, gt
	cmp	w12, w13
	sub	v2.8h, v2.8h, v4.8h
	ldp	q4, q6, [x8, #608]
	bic	v0.16b, v0.16b, v1.16b
	ldr	w11, [x8, #2896]
	str	w10, [x8, #2084]
	csel	w10, w12, w13, gt
	ldr	w12, [x8, #2900]
	str	q14, [x8, #2624]
	cmeq	v3.8h, v3.8h, v4.8h
	cmeq	v4.8h, v5.8h, v6.8h
	cmp	w11, #0
	ldp	q5, q6, [x8, #640]
	sub	v0.8h, v0.8h, v1.8h
	ldr	q1, [x8, #1072]
	str	w10, [x8, #2088]
	cneg	w10, w11, mi
	bic	v7.16b, v7.16b, v3.16b
	bic	v16.16b, v16.16b, v4.16b
	cmp	w12, #0
	cmeq	v5.8h, v17.8h, v5.8h
	ldr	w11, [x8, #2904]
	str	w10, [x8, #2896]
	stp	q2, q0, [x8, #992]
	cneg	w10, w12, mi
	ldr	q0, [x8, #1104]
	sub	v3.8h, v7.8h, v3.8h
	sub	v4.8h, v16.8h, v4.8h
	add	v7.8h, v1.8h, v1.8h
	bic	v17.16b, v18.16b, v5.16b
	cmeq	v1.8h, v1.8h, v6.8h
	ldr	q6, [x8, #1088]
	str	w10, [x8, #2900]
	ldrb	w10, [x8, #200]
	ldrb	w12, [x8, #408]
	cmp	w11, #0
	ldp	d9, d8, [sp, #48]               // 16-byte Folded Reload
	sub	v5.8h, v17.8h, v5.8h
	ldp	q16, q17, [x8, #672]
	bic	v7.16b, v7.16b, v1.16b
	str	q4, [x8, #1040]
	ldr	q4, [x8, #1120]
	str	q3, [x8, #1024]
	cneg	w11, w11, mi
	sub	w13, w12, w10
	cmeq	v16.8h, v6.8h, v16.8h
	add	v6.8h, v6.8h, v6.8h
	cmeq	v3.8h, v0.8h, v17.8h
	sub	v1.8h, v7.8h, v1.8h
	str	q5, [x8, #1056]
	ldr	q5, [x8, #1136]
	add	v0.8h, v0.8h, v0.8h
	subs	w10, w10, w12
	str	w11, [x8, #2904]
	csel	w10, w10, w13, hi
	ldrb	w11, [x8, #409]
	ldrb	w12, [x8, #202]
	bic	v2.16b, v6.16b, v16.16b
	ldp	q6, q7, [x8, #704]
	strb	w10, [x8, #200]
	ldrb	w10, [x8, #201]
	ldrb	w13, [x8, #410]
	str	q1, [x8, #1072]
	bic	v0.16b, v0.16b, v3.16b
	sub	v2.8h, v2.8h, v16.8h
	add	v16.8h, v4.8h, v4.8h
	cmeq	v4.8h, v4.8h, v6.8h
	add	v6.8h, v5.8h, v5.8h
	cmeq	v5.8h, v5.8h, v7.8h
	sub	w14, w11, w10
	subs	w10, w10, w11
	sub	w11, w13, w12
	sub	v0.8h, v0.8h, v3.8h
	csel	w10, w10, w14, hi
	subs	w12, w12, w13
	ldrh	w13, [x8, #1218]
	bic	v7.16b, v16.16b, v4.16b
	strb	w10, [x8, #201]
	csel	w10, w12, w11, hi
	bic	v1.16b, v6.16b, v5.16b
	str	q2, [x8, #1088]
	ldr	q2, [x8, #1152]
	strb	w10, [x8, #202]
	ldrh	w10, [x8, #1216]
	ldrh	w11, [x8, #800]
	sub	v3.8h, v7.8h, v4.8h
	ldr	q4, [x8, #1168]
	add	v7.8h, v2.8h, v2.8h
	sub	v1.8h, v1.8h, v5.8h
	ldp	q6, q5, [x8, #736]
	lsl	w12, w10, #1
	cmp	w10, w11
	ldrh	w10, [x8, #802]
	ldrh	w14, [x8, #1220]
	str	q0, [x8, #1104]
	cmeq	v2.8h, v2.8h, v6.8h
	add	v6.8h, v4.8h, v4.8h
	cmeq	v4.8h, v4.8h, v5.8h
	csinc	w11, w12, wzr, ne
	lsl	w12, w13, #1
	cmp	w13, w10
	ldrh	w10, [x8, #804]
	str	q3, [x8, #1120]
	ldrh	w13, [x8, #1222]
	strh	w11, [x8, #1216]
	csinc	w11, w12, wzr, ne
	lsl	w12, w14, #1
	bic	v3.16b, v6.16b, v4.16b
	cmp	w14, w10
	ldrh	w10, [x8, #806]
	bic	v0.16b, v7.16b, v2.16b
	strh	w11, [x8, #1218]
	csinc	w11, w12, wzr, ne
	lsl	w12, w13, #1
	ldrh	w14, [x8, #1224]
	cmp	w13, w10
	ldrh	w10, [x8, #808]
	sub	v3.8h, v3.8h, v4.8h
	str	q1, [x8, #1136]
	ldp	q5, q4, [x8, #768]
	ldr	q1, [x8, #1184]
	sub	v0.8h, v0.8h, v2.8h
	ldr	q2, [x8, #1200]
	strh	w11, [x8, #1220]
	csinc	w11, w12, wzr, ne
	lsl	w12, w14, #1
	ldrh	w13, [x8, #1226]
	cmp	w14, w10
	ldrh	w10, [x8, #810]
	add	v6.8h, v1.8h, v1.8h
	cmeq	v1.8h, v1.8h, v5.8h
	add	v5.8h, v2.8h, v2.8h
	strh	w11, [x8, #1222]
	csinc	w11, w12, wzr, ne
	lsl	w12, w13, #1
	ldrh	w14, [x8, #1228]
	cmp	w13, w10
	ldrh	w10, [x8, #812]
	cmeq	v2.8h, v2.8h, v4.8h
	strh	w11, [x8, #1224]
	csinc	w11, w12, wzr, ne
	lsl	w12, w14, #1
	ldrh	w13, [x8, #1230]
	cmp	w14, w10
	ldrh	w10, [x8, #814]
	bic	v4.16b, v6.16b, v1.16b
	bic	v5.16b, v5.16b, v2.16b
	strh	w11, [x8, #1226]
	csinc	w11, w12, wzr, ne
	lsl	w12, w13, #1
	ldrh	w14, [x8, #1232]
	cmp	w13, w10
	ldrh	w10, [x8, #816]
	ldrh	w13, [x8, #1234]
	strh	w11, [x8, #1228]
	csinc	w11, w12, wzr, ne
	lsl	w12, w14, #1
	cmp	w14, w10
	ldrh	w10, [x8, #818]
	ldrh	w14, [x8, #1236]
	sub	v1.8h, v4.8h, v1.8h
	sub	v2.8h, v5.8h, v2.8h
	lsl	w15, w13, #1
	csinc	w12, w12, wzr, ne
	cmp	w13, w10
	lsl	w10, w14, #1
	ldp	d13, d12, [sp, #16]             // 16-byte Folded Reload
	strh	w11, [x8, #1230]
	csinc	w11, w15, wzr, ne
	cmp	w14, w16
	str	q0, [x8, #1152]
	strh	w11, [x8, #1234]
	csinc	w11, w10, wzr, ne
	mov	x10, xzr
	str	q3, [x8, #1168]
	str	q1, [x8, #1184]
	str	q2, [x8, #1200]
	strh	w12, [x8, #1232]
	strh	w11, [x8, #1236]
	ldp	d15, d14, [sp], #64             // 16-byte Folded Reload
.LBB4_3:                                // =>This Inner Loop Header: Depth=1
	add	x12, x9, x10
	add	x11, x8, x10
	add	x10, x10, #32
	ldp	q1, q3, [x12]
	ldr	q0, [x11, #2912]
	ldr	q2, [x11, #2928]
	cmp	x10, #800
	fcmgt	v4.4s, v1.4s, v0.4s
	fcmgt	v5.4s, v3.4s, v2.4s
	bit	v0.16b, v1.16b, v4.16b
	mov	v1.16b, v5.16b
	bsl	v1.16b, v3.16b, v2.16b
	str	q0, [x11, #2912]
	str	q1, [x11, #2928]
	b.ne	.LBB4_3
// %bb.4:
	adrp	x8, .L_MergedGlobals+3712
	add	x8, x8, :lo12:.L_MergedGlobals+3712
	adrp	x9, .L_MergedGlobals.1+800
	add	x9, x9, :lo12:.L_MergedGlobals.1+800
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
	adrp	x8, .L_MergedGlobals
	add	x8, x8, :lo12:.L_MergedGlobals
	adrp	x9, .L_MergedGlobals.1+832
	add	x9, x9, :lo12:.L_MergedGlobals.1+832
	ldp	q0, q3, [x8, #832]
	ldp	q1, q2, [x8, #416]
	ldrsh	w11, [x8, #800]
	ldp	q6, q7, [x8, #448]
	ldrsh	w12, [x8, #1216]
	ldrsh	w13, [x8, #802]
	ldrsh	w14, [x8, #1218]
	mov	x10, xzr
	smull2	v4.4s, v0.8h, v1.8h
	smull	v0.4s, v0.4h, v1.4h
	smull2	v5.4s, v3.8h, v2.8h
	smull	v2.4s, v3.4h, v2.4h
	ldp	q1, q3, [x8, #864]
	mul	w11, w12, w11
	ldrsh	w15, [x8, #1222]
	ldrsh	w16, [x8, #1226]
	mul	w12, w14, w13
	ldrsh	w13, [x8, #804]
	ldrsh	w14, [x8, #1220]
	smull2	v16.4s, v1.8h, v6.8h
	smull	v1.4s, v1.4h, v6.4h
	stp	q0, q4, [x9]
	smull2	v0.4s, v3.8h, v7.8h
	stp	q2, q5, [x9, #32]
	smull	v2.4s, v3.4h, v7.4h
	ldp	q4, q5, [x8, #896]
	str	w11, [x9, #768]
	ldrsh	w11, [x8, #806]
	str	w12, [x9, #772]
	mul	w12, w14, w13
	stp	q1, q16, [x9, #64]
	ldp	q3, q1, [x8, #480]
	stp	q2, q0, [x9, #96]
	ldrsh	w13, [x8, #808]
	ldrsh	w14, [x8, #1224]
	mul	w11, w15, w11
	ldrsh	w15, [x8, #810]
	str	w12, [x9, #776]
	smull2	v6.4s, v4.8h, v3.8h
	smull	v0.4s, v4.4h, v3.4h
	smull2	v2.4s, v5.8h, v1.8h
	ldp	q3, q7, [x8, #928]
	smull	v1.4s, v5.4h, v1.4h
	ldp	q4, q5, [x8, #512]
	mul	w13, w14, w13
	mul	w12, w16, w15
	str	w11, [x9, #780]
	ldrsh	w11, [x8, #812]
	stp	q0, q6, [x9, #128]
	ldrsh	w14, [x8, #1230]
	ldrsh	w15, [x8, #1232]
	smull2	v16.4s, v3.8h, v4.8h
	smull	v0.4s, v3.4h, v4.4h
	smull2	v3.4s, v7.8h, v5.8h
	stp	q1, q2, [x9, #160]
	smull	v1.4s, v7.4h, v5.4h
	ldp	q4, q2, [x8, #544]
	str	w13, [x9, #784]
	ldp	q6, q5, [x8, #960]
	ldrsh	w13, [x8, #1228]
	stp	q0, q16, [x9, #192]
	stp	q1, q3, [x9, #224]
	mul	w11, w13, w11
	ldrsh	w13, [x8, #816]
	smull2	v7.4s, v6.8h, v4.8h
	smull	v0.4s, v6.4h, v4.4h
	smull2	v4.4s, v5.8h, v2.8h
	smull	v1.4s, v5.4h, v2.4h
	ldp	q3, q5, [x8, #992]
	str	w12, [x9, #788]
	ldrsh	w12, [x8, #814]
	mul	w13, w15, w13
	str	w11, [x9, #792]
	ldrsh	w11, [x8, #818]
	stp	q0, q7, [x9, #256]
	ldp	q2, q0, [x8, #576]
	stp	q1, q4, [x9, #288]
	ldr	q7, [x8, #1040]
	mul	w12, w14, w12
	str	w13, [x9, #800]
	ldrsh	w13, [x8, #820]
	ldrsh	w14, [x8, #1236]
	smull2	v6.4s, v3.8h, v2.8h
	smull	v1.4s, v3.4h, v2.4h
	smull2	v2.4s, v5.8h, v0.8h
	smull	v0.4s, v5.4h, v0.4h
	ldp	q4, q5, [x8, #608]
	ldr	q3, [x8, #1024]
	str	w12, [x9, #796]
	ldrsh	w12, [x8, #1234]
	smull2	v16.4s, v3.8h, v4.8h
	stp	q1, q6, [x9, #320]
	smull	v1.4s, v3.4h, v4.4h
	stp	q0, q2, [x9, #352]
	ldp	q4, q2, [x8, #640]
	ldr	q6, [x8, #1056]
	smull2	v3.4s, v7.8h, v5.8h
	smull	v0.4s, v7.4h, v5.4h
	ldr	q5, [x8, #1072]
	mul	w11, w12, w11
	smull2	v7.4s, v6.8h, v4.8h
	stp	q1, q16, [x9, #384]
	smull	v1.4s, v6.4h, v4.4h
	smull2	v4.4s, v5.8h, v2.8h
	mul	w12, w14, w13
	ldrb	w13, [x8, #401]
	stp	q0, q3, [x9, #416]
	smull	v0.4s, v5.4h, v2.4h
	ldr	q3, [x8, #1088]
	ldr	q5, [x8, #1104]
	str	w11, [x9, #804]
	ldrb	w11, [x8, #400]
	stp	q1, q7, [x9, #448]
	ldp	q2, q1, [x8, #672]
	ldr	q7, [x8, #1136]
	str	w12, [x9, #808]
	ldrb	w12, [x8, #193]
	stp	q0, q4, [x9, #480]
	ldrb	w14, [x8, #402]
	smull2	v6.4s, v3.8h, v2.8h
	smull	v0.4s, v3.4h, v2.4h
	smull2	v2.4s, v5.8h, v1.8h
	smull	v1.4s, v5.4h, v1.4h
	ldp	q4, q5, [x8, #704]
	ldr	q3, [x8, #1120]
	smull2	v16.4s, v3.8h, v4.8h
	stp	q0, q6, [x9, #512]
	smull	v0.4s, v3.4h, v4.4h
	smull2	v3.4s, v7.8h, v5.8h
	stp	q1, q2, [x9, #544]
	smull	v1.4s, v7.4h, v5.4h
	ldp	q4, q2, [x8, #736]
	ldr	q6, [x8, #1152]
	stp	q0, q16, [x9, #576]
	ldr	q0, [x8, #1168]
	stp	q1, q3, [x9, #608]
	ldr	q3, [x8, #1184]
	smull2	v5.4s, v6.8h, v4.8h
	smull2	v1.4s, v0.8h, v2.8h
	smull	v0.4s, v0.4h, v2.4h
	smull	v4.4s, v6.4h, v4.4h
	stp	q4, q5, [x9, #640]
	stp	q0, q1, [x9, #672]
	ldp	q2, q0, [x8, #768]
	smull	v1.4s, v3.4h, v2.4h
	smull2	v2.4s, v3.8h, v2.8h
	stp	q1, q2, [x9, #704]
	ldr	q2, [x8, #1200]
	smull	v1.4s, v2.4h, v0.4h
	smull2	v0.4s, v2.8h, v0.8h
	stp	q1, q0, [x9, #736]
	ldp	d0, d3, [x8, #208]
	ldp	d1, d2, [x8]
	ldrb	w9, [x8, #192]
	add	w9, w11, w9
	ldrb	w11, [x8, #194]
	uaddl	v0.8h, v0.8b, v1.8b
	ldp	d1, d5, [x8, #224]
	uaddl	v2.8h, v3.8b, v2.8b
	ldp	d4, d3, [x8, #16]
	strh	w9, [x8, #800]
	add	w9, w13, w12
	ldrb	w12, [x8, #403]
	strh	w9, [x8, #802]
	add	w9, w14, w11
	ldrb	w11, [x8, #195]
	uaddl	v1.8h, v1.8b, v4.8b
	uaddl	v3.8h, v5.8b, v3.8b
	strh	w9, [x8, #804]
	stp	q0, q2, [x8, #416]
	add	w9, w12, w11
	ldrb	w11, [x8, #196]
	ldrb	w12, [x8, #404]
	strh	w9, [x8, #806]
	ldrb	w13, [x8, #198]
	ldrb	w14, [x8, #406]
	stp	q1, q3, [x8, #448]
	ldp	d0, d1, [x8, #32]
	ldp	d2, d3, [x8, #240]
	add	w9, w12, w11
	ldrb	w11, [x8, #197]
	ldrb	w12, [x8, #405]
	strh	w9, [x8, #808]
	ldrb	w9, [x8, #199]
	uaddl	v0.8h, v2.8b, v0.8b
	ldp	d2, d5, [x8, #256]
	uaddl	v1.8h, v3.8b, v1.8b
	ldp	d4, d3, [x8, #48]
	add	w11, w12, w11
	add	w12, w14, w13
	ldrb	w13, [x8, #407]
	strh	w11, [x8, #810]
	ldrb	w11, [x8, #200]
	uaddl	v2.8h, v2.8b, v4.8b
	ldp	d4, d7, [x8, #272]
	uaddl	v3.8h, v5.8b, v3.8b
	ldp	d6, d5, [x8, #64]
	stp	q0, q1, [x8, #480]
	add	w9, w13, w9
	ldrb	w13, [x8, #408]
	strh	w12, [x8, #812]
	ldrb	w12, [x8, #202]
	uaddl	v4.8h, v4.8b, v6.8b
	uaddl	v0.8h, v7.8b, v5.8b
	add	w11, w13, w11
	stp	q2, q3, [x8, #512]
	ldp	d2, d3, [x8, #288]
	strh	w9, [x8, #814]
	ldrb	w9, [x8, #201]
	ldrb	w13, [x8, #410]
	strh	w11, [x8, #816]
	ldrb	w11, [x8, #409]
	stp	q4, q0, [x8, #544]
	ldp	d1, d0, [x8, #80]
	add	w9, w11, w9
	add	w11, w13, w12
	strh	w9, [x8, #818]
	adrp	x9, .L_MergedGlobals.1
	add	x9, x9, :lo12:.L_MergedGlobals.1
	uaddl	v1.8h, v2.8b, v1.8b
	ldp	d2, d5, [x8, #304]
	uaddl	v0.8h, v3.8b, v0.8b
	ldp	d4, d3, [x8, #96]
	strh	w11, [x8, #820]
	add	x11, x8, #1280
	uaddl	v2.8h, v2.8b, v4.8b
	ldp	d4, d7, [x8, #320]
	uaddl	v3.8h, v5.8b, v3.8b
	ldp	d6, d5, [x8, #112]
	stp	q1, q0, [x8, #576]
	uaddl	v4.8h, v4.8b, v6.8b
	uaddl	v0.8h, v7.8b, v5.8b
	stp	q2, q3, [x8, #608]
	ldp	d2, d3, [x8, #336]
	stp	q4, q0, [x8, #640]
	ldp	d0, d1, [x8, #128]
	ldp	d4, d5, [x8, #352]
	uaddl	v0.8h, v2.8b, v0.8b
	uaddl	v1.8h, v3.8b, v1.8b
	ldp	d2, d3, [x8, #144]
	uaddl	v2.8h, v4.8b, v2.8b
	stp	q0, q1, [x8, #672]
	uaddl	v0.8h, v5.8b, v3.8b
	ldp	d1, d3, [x8, #160]
	ldp	d4, d5, [x8, #368]
	stp	q2, q0, [x8, #704]
	uaddl	v1.8h, v4.8b, v1.8b
	uaddl	v2.8h, v5.8b, v3.8b
	ldp	d0, d5, [x8, #384]
	ldp	d3, d4, [x8, #176]
	stp	q1, q2, [x8, #736]
	uaddl	v0.8h, v0.8b, v3.8b
	uaddl	v1.8h, v5.8b, v4.8b
	stp	q0, q1, [x8, #768]
.LBB5_1:                                // =>This Inner Loop Header: Depth=1
	ldp	q0, q3, [x11, #816]
	add	x12, x9, x10
	ldp	q1, q2, [x11], #32
	add	x10, x10, #64
	cmp	x10, #1600
	smull2	v4.2d, v0.4s, v1.4s
	smull	v0.2d, v0.2s, v1.2s
	smull2	v1.2d, v3.4s, v2.4s
	smull	v2.2d, v3.2s, v2.2s
	str	q4, [x12, #1664]
	str	q0, [x12, #1648]
	str	q1, [x12, #1696]
	str	q2, [x12, #1680]
	b.ne	.LBB5_1
// %bb.2:
	ldr	q0, [x8, #2912]
	ldr	q1, [x8, #2928]
	adrp	x11, d
	add	x11, x11, :lo12:d
	ldr	q3, [x8, #2944]
	ldr	q5, [x8, #2960]
	fcvtl2	v2.2d, v0.4s
	fcvtl	v0.2d, v0.2s
	fcvtl2	v4.2d, v1.4s
	fcvtl	v1.2d, v1.2s
	fcvtl2	v6.2d, v3.4s
	ldr	q7, [x8, #3424]
	ldr	q16, [x8, #3456]
	ldr	q17, [x8, #3488]
	ldr	q23, [x8, #3664]
	ldrsw	x10, [x8, #2080]
	ldrsw	x12, [x8, #2896]
	ldrsw	x13, [x8, #2084]
	stp	q0, q2, [x11]
	fcvtl	v2.2d, v3.2s
	ldr	q0, [x8, #2976]
	fcvtl2	v3.2d, v5.4s
	stp	q1, q4, [x11, #32]
	fcvtl	v4.2d, v5.2s
	fcvtl2	v5.2d, v0.4s
	fcvtl	v0.2d, v0.2s
	ldr	q1, [x8, #2992]
	smull	x10, w12, w10
	ldrsw	x16, [x8, #2900]
	ldrsw	x14, [x8, #2088]
	stp	q2, q6, [x11, #64]
	ldr	q6, [x8, #3008]
	fcvtl2	v2.2d, v1.4s
	stp	q4, q3, [x11, #96]
	fcvtl	v1.2d, v1.2s
	ldr	q3, [x8, #3024]
	fcvtl2	v4.2d, v6.4s
	stp	q0, q5, [x11, #128]
	fcvtl	v0.2d, v6.2s
	ldr	q6, [x8, #3040]
	fcvtl2	v5.2d, v3.4s
	str	x10, [x9, #3248]
	ldrsw	x15, [x8, #2904]
	smull	x13, w16, w13
	stp	q1, q2, [x11, #160]
	fcvtl	v1.2d, v3.2s
	fcvtl2	v3.2d, v6.4s
	stp	q0, q4, [x11, #192]
	fcvtl	v0.2d, v6.2s
	ldr	q2, [x8, #3056]
	ldr	q6, [x8, #3072]
	smull	x14, w15, w14
	str	x13, [x9, #3256]
	fcvtl2	v4.2d, v2.4s
	stp	q1, q5, [x11, #224]
	fcvtl	v1.2d, v2.2s
	fcvtl2	v5.2d, v6.4s
	stp	q0, q3, [x11, #256]
	fcvtl	v0.2d, v6.2s
	ldr	q2, [x8, #3088]
	ldr	q6, [x8, #3104]
	str	x14, [x9, #3264]
	fcvtl2	v3.2d, v2.4s
	fcvtl	v2.2d, v2.2s
	stp	q1, q4, [x11, #288]
	fcvtl2	v4.2d, v6.4s
	ldr	q1, [x8, #3120]
	stp	q0, q5, [x11, #320]
	fcvtl	v5.2d, v6.2s
	ldr	q6, [x8, #3136]
	fcvtl2	v0.2d, v1.4s
	fcvtl	v1.2d, v1.2s
	stp	q2, q3, [x11, #352]
	fcvtl2	v3.2d, v6.4s
	ldr	q2, [x8, #3152]
	stp	q5, q4, [x11, #384]
	fcvtl	v4.2d, v6.2s
	ldr	q6, [x8, #3168]
	fcvtl2	v5.2d, v2.4s
	stp	q1, q0, [x11, #416]
	fcvtl	v0.2d, v2.2s
	fcvtl2	v2.2d, v6.4s
	ldr	q1, [x8, #3184]
	stp	q4, q3, [x11, #448]
	fcvtl	v3.2d, v6.2s
	ldr	q6, [x8, #3200]
	fcvtl2	v4.2d, v1.4s
	stp	q0, q5, [x11, #480]
	fcvtl	v1.2d, v1.2s
	fcvtl2	v5.2d, v6.4s
	ldr	q0, [x8, #3216]
	stp	q3, q2, [x11, #512]
	fcvtl	v2.2d, v6.2s
	ldr	q6, [x8, #3232]
	fcvtl2	v3.2d, v0.4s
	stp	q1, q4, [x11, #544]
	fcvtl	v0.2d, v0.2s
	fcvtl2	v4.2d, v6.4s
	ldr	q1, [x8, #3248]
	stp	q2, q5, [x11, #576]
	fcvtl	v5.2d, v6.2s
	ldr	q6, [x8, #3264]
	fcvtl2	v2.2d, v1.4s
	stp	q0, q3, [x11, #608]
	fcvtl	v1.2d, v1.2s
	fcvtl2	v3.2d, v6.4s
	ldr	q0, [x8, #3280]
	stp	q5, q4, [x11, #640]
	fcvtl	v4.2d, v6.2s
	ldr	q6, [x8, #3296]
	fcvtl2	v5.2d, v0.4s
	stp	q1, q2, [x11, #672]
	fcvtl	v0.2d, v0.2s
	fcvtl2	v2.2d, v6.4s
	ldr	q1, [x8, #3312]
	stp	q4, q3, [x11, #704]
	fcvtl	v3.2d, v6.2s
	ldr	q6, [x8, #3328]
	fcvtl2	v4.2d, v1.4s
	fcvtl	v1.2d, v1.2s
	stp	q0, q5, [x11, #736]
	ldr	q0, [x8, #3344]
	fcvtl2	v5.2d, v6.4s
	stp	q3, q2, [x11, #768]
	fcvtl	v2.2d, v6.2s
	fcvtl2	v3.2d, v0.4s
	ldr	q6, [x8, #3360]
	fcvtl	v0.2d, v0.2s
	stp	q1, q4, [x11, #800]
	ldr	q1, [x8, #3376]
	fcvtl2	v4.2d, v6.4s
	stp	q2, q5, [x11, #832]
	fcvtl	v5.2d, v6.2s
	ldr	q6, [x8, #3392]
	fcvtl2	v2.2d, v1.4s
	fcvtl	v1.2d, v1.2s
	stp	q0, q3, [x11, #864]
	ldr	q3, [x8, #3408]
	fcvtl	v0.2d, v6.2s
	fcvtl2	v6.2d, v6.4s
	stp	q5, q4, [x11, #896]
	fcvtl	v4.2d, v3.2s
	fcvtl2	v3.2d, v3.4s
	ldr	q5, [x8, #3440]
	stp	q1, q2, [x11, #928]
	fcvtl	v2.2d, v7.2s
	fcvtl2	v7.2d, v7.4s
	stp	q0, q6, [x11, #960]
	ldr	q6, [x8, #3472]
	fcvtl	v1.2d, v5.2s
	fcvtl2	v5.2d, v5.4s
	fcvtl	v0.2d, v16.2s
	fcvtl2	v16.2d, v16.4s
	stp	q4, q3, [x11, #992]
	fcvtl	v3.2d, v6.2s
	fcvtl2	v4.2d, v6.4s
	ldr	q6, [x8, #3504]
	str	q2, [x11, #1024]
	str	q7, [x11, #1040]
	fcvtl	v7.2d, v17.2s
	fcvtl2	v17.2d, v17.4s
	ldr	q2, [x8, #3520]
	fcvtl	v18.2d, v6.2s
	str	q5, [x11, #1072]
	fcvtl2	v5.2d, v6.4s
	ldr	q6, [x8, #3536]
	str	q1, [x11, #1056]
	fcvtl	v1.2d, v2.2s
	fcvtl2	v19.2d, v2.4s
	ldr	q2, [x8, #3552]
	str	q16, [x11, #1104]
	fcvtl	v16.2d, v6.2s
	str	q0, [x11, #1088]
	fcvtl2	v0.2d, v6.4s
	ldr	q6, [x8, #3568]
	str	q4, [x11, #1136]
	fcvtl	v4.2d, v2.2s
	fcvtl2	v20.2d, v2.4s
	ldr	q2, [x8, #3584]
	str	q17, [x11, #1168]
	ldr	q17, [x8, #3600]
	str	q3, [x11, #1120]
	fcvtl	v3.2d, v6.2s
	fcvtl2	v6.2d, v6.4s
	str	q5, [x11, #1200]
	ldr	q5, [x8, #3616]
	fcvtl	v21.2d, v2.2s
	fcvtl2	v22.2d, v2.4s
	fcvtl	v2.2d, v17.2s
	fcvtl2	v17.2d, v17.4s
	str	q7, [x11, #1152]
	fcvtl	v7.2d, v5.2s
	str	q18, [x11, #1184]
	ldr	q18, [x8, #3632]
	str	q19, [x11, #1232]
	fcvtl2	v19.2d, v5.4s
	ldr	q5, [x8, #3648]
	str	q0, [x11, #1264]
	fcvtl	v0.2d, v23.2s
	str	q20, [x11, #1296]
	fcvtl2	v20.2d, v23.4s
	ldr	q23, [x8, #3696]
	str	q1, [x11, #1216]
	fcvtl	v1.2d, v18.2s
	fcvtl2	v18.2d, v18.4s
	str	q16, [x11, #1248]
	fcvtl	v16.2d, v5.2s
	fcvtl2	v24.2d, v5.4s
	ldr	q5, [x8, #3680]
	str	q6, [x11, #1328]
	ldr	s6, [x8, #3712]
	str	q3, [x11, #1312]
	fcvtl	v3.2d, v23.2s
	str	q22, [x11, #1360]
	fcvtl2	v22.2d, v23.4s
	fcvtl2	v25.2d, v5.4s
	str	q17, [x11, #1392]
	ldp	q17, q23, [x9]
	str	q4, [x11, #1280]
	fcvtl	v4.2d, v5.2s
	fcvt	d5, s6
	ldr	s6, [x8, #3716]
	str	q19, [x11, #1424]
	str	q7, [x11, #1408]
	fcvt	d26, s6
	fcvtzs	v6.4s, v17.4s
	str	q18, [x11, #1456]
	ldp	q7, q17, [x9, #32]
	str	q21, [x11, #1344]
	ldp	q18, q19, [x9, #64]
	ldr	s21, [x8, #3720]
	str	q2, [x11, #1376]
	fcvtzs	v2.4s, v23.4s
	str	q1, [x11, #1440]
	fcvtzs	v23.4s, v7.4s
	fcvt	d21, s21
	fcvtzs	v7.4s, v18.4s
	fcvtzs	v1.4s, v19.4s
	str	q16, [x11, #1472]
	ldp	q16, q18, [x9, #96]
	str	q20, [x11, #1520]
	ldp	q19, q20, [x9, #128]
	str	q24, [x11, #1488]
	str	q0, [x11, #1504]
	fcvtzs	v17.4s, v17.4s
	fcvtzs	v24.4s, v16.4s
	str	q4, [x11, #1536]
	fcvtzs	v18.4s, v18.4s
	fcvtzs	v16.4s, v19.4s
	fcvtzs	v0.4s, v20.4s
	str	q22, [x11, #1584]
	ldp	q4, q19, [x9, #160]
	str	q25, [x11, #1552]
	ldp	q20, q22, [x9, #192]
	str	q3, [x11, #1568]
	str	d5, [x11, #1600]
	fcvtzs	v25.4s, v4.4s
	str	d21, [x11, #1616]
	fcvtzs	v19.4s, v19.4s
	fcvtzs	v5.4s, v20.4s
	fcvtzs	v3.4s, v22.4s
	str	d26, [x11, #1608]
	ldp	q4, q20, [x9, #224]
	str	q6, [x8, #1280]
	ldp	q21, q22, [x9, #256]
	str	q2, [x8, #1296]
	str	q17, [x8, #1328]
	fcvtzs	v26.4s, v4.4s
	str	q23, [x8, #1312]
	fcvtzs	v20.4s, v20.4s
	fcvtzs	v6.4s, v21.4s
	fcvtzs	v2.4s, v22.4s
	str	q7, [x8, #1344]
	ldp	q4, q21, [x9, #288]
	str	q1, [x8, #1360]
	ldp	q17, q22, [x9, #320]
	str	q18, [x8, #1392]
	str	q16, [x8, #1408]
	fcvtzs	v23.4s, v4.4s
	str	q0, [x8, #1424]
	fcvtzs	v21.4s, v21.4s
	fcvtzs	v7.4s, v17.4s
	fcvtzs	v1.4s, v22.4s
	str	q19, [x8, #1456]
	ldp	q4, q17, [x9, #352]
	str	q24, [x8, #1376]
	ldp	q18, q22, [x9, #384]
	str	q25, [x8, #1440]
	str	q5, [x8, #1472]
	fcvtzs	v27.4s, v17.4s
	ldp	q0, q17, [x9, #416]
	fcvtzs	v16.4s, v18.4s
	ldp	q18, q19, [x9, #448]
	fcvtzs	v24.4s, v4.4s
	fcvtzs	v4.4s, v22.4s
	str	q3, [x8, #1488]
	fcvtzs	v22.4s, v0.4s
	fcvtzs	v25.4s, v17.4s
	str	q26, [x8, #1504]
	fcvtzs	v17.4s, v18.4s
	fcvtzs	v5.4s, v19.4s
	str	q20, [x8, #1520]
	ldp	q0, q3, [x9, #480]
	str	q6, [x8, #1536]
	ldp	q18, q19, [x9, #512]
	str	q2, [x8, #1552]
	str	q23, [x8, #1568]
	fcvtzs	v20.4s, v0.4s
	fcvtzs	v26.4s, v3.4s
	str	q24, [x8, #1632]
	fcvtzs	v6.4s, v18.4s
	fcvtzs	v2.4s, v19.4s
	str	q4, [x8, #1680]
	ldp	q0, q3, [x9, #544]
	str	q7, [x8, #1600]
	ldp	q18, q19, [x9, #576]
	str	q1, [x8, #1616]
	str	q25, [x8, #1712]
	fcvtzs	v28.4s, v0.4s
	fcvtzs	v0.4s, v3.4s
	str	q5, [x8, #1744]
	fcvtzs	v3.4s, v19.4s
	ldp	q19, q23, [x9, #640]
	fcvtzs	v1.4s, v18.4s
	ldp	q7, q18, [x9, #608]
	str	q6, [x8, #1792]
	fcvtzs	v4.4s, v23.4s
	ldp	q23, q24, [x9, #704]
	fcvtzs	v18.4s, v18.4s
	str	q21, [x8, #1584]
	fcvtzs	v21.4s, v7.4s
	str	q16, [x8, #1664]
	fcvtzs	v7.4s, v19.4s
	fcvtzs	v5.4s, v24.4s
	ldp	q24, q25, [x9, #768]
	ldp	q16, q19, [x9, #672]
	str	q3, [x8, #1872]
	str	q18, [x8, #1904]
	fcvtzs	v6.4s, v25.4s
	ldr	q25, [x8, #2112]
	str	q17, [x8, #1728]
	fcvtzs	v19.4s, v19.4s
	str	q20, [x8, #1760]
	scvtf	v3.4s, v25.4s
	ldr	q25, [x8, #2128]
	str	q22, [x8, #1696]
	ldp	q17, q20, [x9, #736]
	fcvtzs	v22.4s, v16.4s
	scvtf	v18.4s, v25.4s
	ldr	q25, [x8, #2176]
	str	q4, [x8, #1936]
	fcvtzs	v16.4s, v23.4s
	str	q26, [x8, #1776]
	ldr	q26, [x8, #2160]
	scvtf	v4.4s, v25.4s
	ldr	q25, [x8, #2192]
	fcvtzs	v23.4s, v17.4s
	fcvtzs	v20.4s, v20.4s
	fcvtzs	v17.4s, v24.4s
	ldr	q24, [x8, #2096]
	str	q21, [x8, #1888]
	ldr	q21, [x8, #2144]
	str	q19, [x8, #1968]
	scvtf	v19.4s, v25.4s
	ldr	q25, [x8, #2240]
	scvtf	v24.4s, v24.4s
	str	q7, [x8, #1920]
	scvtf	v7.4s, v21.4s
	scvtf	v21.4s, v26.4s
	str	q22, [x8, #1952]
	ldr	q22, [x8, #2208]
	ldr	q26, [x8, #2224]
	str	q5, [x8, #2000]
	scvtf	v5.4s, v25.4s
	ldr	q25, [x8, #2256]
	str	q16, [x8, #1984]
	scvtf	v16.4s, v22.4s
	scvtf	v22.4s, v26.4s
	str	q23, [x8, #2016]
	ldr	q23, [x8, #2272]
	ldr	q26, [x8, #2288]
	str	q20, [x8, #2032]
	scvtf	v20.4s, v25.4s
	ldr	q25, [x8, #2304]
	str	q17, [x8, #2048]
	scvtf	v17.4s, v23.4s
	scvtf	v23.4s, v26.4s
	str	q6, [x8, #2064]
	ldr	q26, [x8, #2352]
	scvtf	v6.4s, v25.4s
	ldr	q25, [x8, #2320]
	stp	q24, q3, [x9]
	ldr	q24, [x8, #2336]
	stp	q18, q7, [x9, #32]
	ldr	q3, [x8, #2368]
	scvtf	v25.4s, v25.4s
	stp	q21, q4, [x9, #64]
	ldr	q21, [x8, #2400]
	scvtf	v18.4s, v24.4s
	scvtf	v24.4s, v26.4s
	ldr	q26, [x8, #2416]
	stp	q22, q5, [x9, #128]
	ldr	q22, [x8, #2464]
	ldr	q7, [x8, #2384]
	ldr	q4, [x8, #2432]
	stp	q19, q16, [x9, #96]
	scvtf	v19.4s, v21.4s
	scvtf	v21.4s, v26.4s
	ldr	q26, [x8, #2480]
	ldr	q5, [x8, #2496]
	stp	q20, q17, [x9, #160]
	scvtf	v20.4s, v22.4s
	ldr	q17, [x8, #2512]
	ldr	q22, [x8, #2528]
	scvtf	v3.4s, v3.4s
	scvtf	v7.4s, v7.4s
	stp	q23, q6, [x9, #192]
	ldr	q6, [x8, #2560]
	scvtf	v4.4s, v4.4s
	str	q27, [x8, #1648]
	scvtf	v26.4s, v26.4s
	scvtf	v5.4s, v5.4s
	ldr	q23, [x8, #2544]
	scvtf	v27.4s, v17.4s
	stp	q25, q18, [x9, #224]
	scvtf	v25.4s, v22.4s
	scvtf	v22.4s, v6.4s
	ldr	q6, [x8, #2576]
	ldr	q16, [x8, #2448]
	scvtf	v23.4s, v23.4s
	stp	q24, q3, [x9, #256]
	ldr	q17, [x8, #2592]
	scvtf	v24.4s, v6.4s
	stp	q7, q19, [x9, #288]
	ldr	q6, [x8, #2640]
	ldr	q7, [x8, #2656]
	scvtf	v16.4s, v16.4s
	stp	q21, q4, [x9, #320]
	ldr	q4, [x8, #2688]
	ldr	q18, [x8, #2608]
	stp	q26, q5, [x9, #384]
	ldr	q5, [x8, #2784]
	ldr	q3, [x8, #2624]
	stp	q27, q25, [x9, #416]
	ldr	q25, [x8, #2800]
	scvtf	v19.4s, v6.4s
	str	q28, [x8, #1824]
	scvtf	v28.4s, v17.4s
	scvtf	v17.4s, v7.4s
	scvtf	v6.4s, v4.4s
	ldr	q4, [x8, #2704]
	stp	q23, q22, [x9, #448]
	scvtf	v23.4s, v5.4s
	scvtf	v5.4s, v25.4s
	scvtf	v29.4s, v18.4s
	ldp	q25, q26, [x9, #864]
	scvtf	v3.4s, v3.4s
	ldr	q18, [x8, #2672]
	stp	q16, q20, [x9, #352]
	ldr	q16, [x8, #2720]
	scvtf	v20.4s, v4.4s
	ldr	q4, [x8, #2752]
	stp	q24, q28, [x9, #480]
	stp	q19, q17, [x9, #544]
	xtn	v19.4h, v26.4s
	xtn	v25.4h, v25.4s
	scvtf	v7.4s, v18.4s
	ldr	q18, [x8, #2736]
	scvtf	v21.4s, v16.4s
	scvtf	v16.4s, v4.4s
	ldr	q4, [x8, #2768]
	stp	q29, q3, [x9, #512]
	ldr	q3, [x8, #2848]
	scvtf	v18.4s, v18.4s
	ldr	q24, [x8, #2832]
	scvtf	v22.4s, v4.4s
	ushr	v19.4h, v19.4h, #4
	ldr	q4, [x8, #2816]
	scvtf	v17.4s, v3.4s
	ushr	v3.4h, v25.4h, #4
	stp	q7, q6, [x9, #576]
	ldp	q6, q28, [x9, #832]
	stp	q20, q21, [x9, #608]
	stp	q18, q16, [x9, #640]
	ldp	q16, q18, [x9, #928]
	mov	v3.d[1], v19.d[0]
	stp	q22, q23, [x9, #672]
	ldr	q26, [x8, #2864]
	ldp	q19, q22, [x9, #896]
	xtn	v21.4h, v28.4s
	xtn	v6.4h, v6.4s
	ldr	q7, [x8, #2880]
	scvtf	v4.4s, v4.4s
	scvtf	v24.4s, v24.4s
	ldr	s27, [x8, #2896]
	xtn	v16.4h, v16.4s
	xtn	v22.4h, v22.4s
	ldr	s20, [x8, #2900]
	scvtf	v25.4s, v26.4s
	scvtf	v7.4s, v7.4s
	xtn	v19.4h, v19.4s
	ushr	v21.4h, v21.4h, #4
	xtn	v18.4h, v18.4s
	ushr	v6.4h, v6.4h, #4
	scvtf	s26, s27
	ldr	s23, [x8, #2904]
	scvtf	s20, s20
	stp	q5, q4, [x9, #704]
	ushr	v5.4h, v16.4h, #4
	ushr	v16.4h, v22.4h, #4
	stp	q24, q17, [x9, #736]
	ldp	q17, q22, [x9, #992]
	scvtf	s23, s23
	mov	v6.d[1], v21.d[0]
	ushr	v4.4h, v19.4h, #4
	stp	q25, q7, [x9, #768]
	ldp	q19, q21, [x9, #960]
	ldr	q7, [x9, #1056]
	str	q2, [x8, #1808]
	ldr	s2, [x9, #800]
	ushr	v18.4h, v18.4h, #4
	str	s26, [x9, #800]
	ldr	q26, [x9, #1072]
	ldr	q24, [x9, #1024]
	str	q0, [x8, #1840]
	ldr	s0, [x9, #804]
	ldr	q25, [x9, #1040]
	xtn	v17.4h, v17.4s
	str	s20, [x9, #804]
	xtn	v20.4h, v7.4s
	xtn	v22.4h, v22.4s
	xtn	v19.4h, v19.4s
	xtn	v26.4h, v26.4s
	str	q1, [x8, #1856]
	ldr	s1, [x9, #808]
	xtn	v21.4h, v21.4s
	xtn	v25.4h, v25.4s
	str	s23, [x9, #808]
	xtn	v23.4h, v24.4s
	mov	v5.d[1], v18.d[0]
	mov	v4.d[1], v16.d[0]
	ushr	v7.4h, v17.4h, #4
	ushr	v17.4h, v20.4h, #4
	ldr	q20, [x9, #1136]
	ldr	q24, [x9, #1120]
	ushr	v18.4h, v22.4h, #4
	ushr	v16.4h, v19.4h, #4
	ushr	v19.4h, v26.4h, #4
	ushr	v21.4h, v21.4h, #4
	ushr	v22.4h, v25.4h, #4
	ushr	v23.4h, v23.4h, #4
	uzp1	v6.16b, v6.16b, v3.16b
	uzp1	v4.16b, v4.16b, v5.16b
	xtn	v3.4h, v20.4s
	xtn	v5.4h, v24.4s
	mov	v7.d[1], v18.d[0]
	mov	v17.d[1], v19.d[0]
	ldr	q18, [x9, #1088]
	ldr	q19, [x9, #1104]
	mov	v16.d[1], v21.d[0]
	mov	v23.d[1], v22.d[0]
	ldr	q21, [x9, #1168]
	ldr	q22, [x9, #1184]
	ldr	q24, [x9, #1200]
	ushr	v25.4h, v3.4h, #4
	xtn	v18.4h, v18.4s
	ushr	v3.4h, v5.4h, #4
	xtn	v5.4h, v19.4s
	ldr	q20, [x9, #1152]
	xtn	v19.4h, v24.4s
	xtn	v22.4h, v22.4s
	xtn	v21.4h, v21.4s
	fcvtzs	w11, s2
	xtn	v2.4h, v20.4s
	stp	q6, q4, [x8]
	ushr	v18.4h, v18.4h, #4
	uzp1	v4.16b, v16.16b, v7.16b
	uzp1	v20.16b, v23.16b, v17.16b
	ushr	v5.4h, v5.4h, #4
	ldr	q16, [x9, #1216]
	ldr	q17, [x9, #1232]
	ushr	v6.4h, v19.4h, #4
	ushr	v19.4h, v22.4h, #4
	ushr	v7.4h, v21.4h, #4
	ldr	q21, [x9, #1248]
	ldr	q22, [x9, #1264]
	ldr	q23, [x9, #1280]
	ldr	q24, [x9, #1296]
	ushr	v2.4h, v2.4h, #4
	xtn	v17.4h, v17.4s
	xtn	v22.4h, v22.4s
	xtn	v21.4h, v21.4s
	xtn	v16.4h, v16.4s
	mov	v18.d[1], v5.d[0]
	xtn	v5.4h, v24.4s
	xtn	v23.4h, v23.4s
	mov	v3.d[1], v25.d[0]
	ldr	q25, [x9, #1312]
	ldr	q26, [x9, #1328]
	mov	v19.d[1], v6.d[0]
	mov	v2.d[1], v7.d[0]
	stp	q4, q20, [x8, #32]
	ushr	v22.4h, v22.4h, #4
	ushr	v6.4h, v21.4h, #4
	ushr	v21.4h, v17.4h, #4
	ushr	v7.4h, v16.4h, #4
	ushr	v5.4h, v5.4h, #4
	ushr	v17.4h, v23.4h, #4
	xtn	v26.4h, v26.4s
	xtn	v25.4h, v25.4s
	ldr	q4, [x9, #1376]
	uzp1	v19.16b, v2.16b, v19.16b
	mov	v6.d[1], v22.d[0]
	ldr	q2, [x9, #1344]
	mov	v7.d[1], v21.d[0]
	mov	v17.d[1], v5.d[0]
	ldr	q5, [x9, #1392]
	ldr	q20, [x9, #1408]
	ldr	q21, [x9, #1424]
	ldr	q22, [x9, #1440]
	ldr	q23, [x9, #1456]
	ushr	v24.4h, v26.4h, #4
	ushr	v16.4h, v25.4h, #4
	xtn	v5.4h, v5.4s
	xtn	v4.4h, v4.4s
	xtn	v2.4h, v2.4s
	xtn	v23.4h, v23.4s
	xtn	v22.4h, v22.4s
	xtn	v21.4h, v21.4s
	xtn	v20.4h, v20.4s
	uzp1	v18.16b, v18.16b, v3.16b
	ldr	q3, [x9, #1360]
	mov	v16.d[1], v24.d[0]
	fcvtzs	w12, s0
	fcvtzs	w10, s1
	xtn	v24.4h, v3.4s
	ushr	v25.4h, v5.4h, #4
	ushr	v3.4h, v4.4h, #4
	ushr	v5.4h, v2.4h, #4
	ushr	v23.4h, v23.4h, #4
	ushr	v2.4h, v22.4h, #4
	ushr	v21.4h, v21.4h, #4
	ushr	v4.4h, v20.4h, #4
	stp	q18, q19, [x8, #64]
	uzp1	v0.16b, v7.16b, v6.16b
	uzp1	v1.16b, v17.16b, v16.16b
	ldr	q6, [x9, #1472]
	mov	v2.d[1], v23.d[0]
	ldr	q7, [x9, #1488]
	ldr	q16, [x9, #1520]
	mov	v4.d[1], v21.d[0]
	ldr	q17, [x9, #1504]
	ldr	q18, [x9, #1536]
	ldr	q19, [x9, #1552]
	ldr	q20, [x9, #1568]
	ldr	q21, [x9, #1584]
	ldr	q22, [x9, #1600]
	ldr	q23, [x9, #1616]
	xtn	v16.4h, v16.4s
	xtn	v17.4h, v17.4s
	xtn	v7.4h, v7.4s
	xtn	v6.4h, v6.4s
	xtn	v21.4h, v21.4s
	xtn	v20.4h, v20.4s
	xtn	v19.4h, v19.4s
	xtn	v18.4h, v18.4s
	xtn	v23.4h, v23.4s
	xtn	v22.4h, v22.4s
	ushr	v24.4h, v24.4h, #4
	ushr	v16.4h, v16.4h, #4
	mov	v3.d[1], v25.d[0]
	ushr	v17.4h, v17.4h, #4
	ushr	v7.4h, v7.4h, #4
	ushr	v6.4h, v6.4h, #4
	ushr	v21.4h, v21.4h, #4
	ushr	v20.4h, v20.4h, #4
	ushr	v19.4h, v19.4h, #4
	ushr	v18.4h, v18.4h, #4
	ushr	v23.4h, v23.4h, #4
	ushr	v22.4h, v22.4h, #4
	mov	v5.d[1], v24.d[0]
	mov	v17.d[1], v16.d[0]
	mov	v6.d[1], v7.d[0]
	mov	v20.d[1], v21.d[0]
	str	w11, [x8, #2080]
	uzp1	v2.16b, v4.16b, v2.16b
	mov	v18.d[1], v19.d[0]
	mov	v22.d[1], v23.d[0]
	str	w10, [x8, #2088]
	stp	q0, q1, [x8, #96]
	ldr	w10, [x9, #1632]
	ldr	w11, [x9, #1636]
	uzp1	v3.16b, v5.16b, v3.16b
	uzp1	v4.16b, v6.16b, v17.16b
	ldr	w9, [x9, #1640]
	lsr	w10, w10, #4
	lsr	w11, w11, #4
	str	w12, [x8, #2084]
	uzp1	v0.16b, v18.16b, v20.16b
	xtn	v1.8b, v22.8h
	lsr	w9, w9, #4
	strb	w10, [x8, #200]
	stp	q3, q2, [x8, #128]
	strb	w11, [x8, #201]
	stp	q4, q0, [x8, #160]
	str	d1, [x8, #192]
	strb	w9, [x8, #202]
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
	dup	v4.4s, w8
	movi	v2.2d, #0000000000000000
	mov	x9, xzr
	movi	v3.2d, #0000000000000000
	mvni	v5.4s, #128, lsl #24
	adrp	x8, .L_MergedGlobals
	add	x8, x8, :lo12:.L_MergedGlobals
	mvni	v6.4s, #128, lsl #24
	mov	v7.16b, v4.16b
.LBB6_1:                                // =>This Inner Loop Header: Depth=1
	add	x10, x8, x9
	add	x9, x9, #32
	ldr	q16, [x10, #1280]
	ldr	q17, [x10, #1296]
	ldr	q18, [x10, #2096]
	ldr	q19, [x10, #2112]
	cmp	x9, #800
	saddw2	v1.2d, v1.2d, v16.4s
	saddw	v0.2d, v0.2d, v16.2s
	saddw2	v3.2d, v3.2d, v17.4s
	saddw	v2.2d, v2.2d, v17.2s
	smax	v4.4s, v16.4s, v4.4s
	smax	v7.4s, v17.4s, v7.4s
	smin	v5.4s, v18.4s, v5.4s
	smin	v6.4s, v19.4s, v6.4s
	b.ne	.LBB6_1
// %bb.2:
	sub	sp, sp, #96
	ldp	q24, q17, [x8, #32]
	smax	v4.4s, v4.4s, v7.4s
	ldp	q23, q18, [x8]
	smin	v5.4s, v5.4s, v6.4s
	ldp	q20, q16, [x8, #64]
	add	v0.2d, v2.2d, v0.2d
	ldp	q21, q19, [x8, #96]
	add	v1.2d, v3.2d, v1.2d
	uaddl2	v22.8h, v18.16b, v17.16b
	uaddl	v26.8h, v18.8b, v17.8b
	uaddl2	v28.8h, v23.16b, v24.16b
	ushll2	v25.8h, v16.16b, #0
	ushll	v27.8h, v16.8b, #0
	stp	d9, d8, [sp, #80]               // 16-byte Folded Spill
	ushll2	v30.8h, v20.16b, #0
	uaddl	v8.8h, v23.8b, v24.8b
	stp	d11, d10, [sp, #64]             // 16-byte Folded Spill
	ushll2	v29.8h, v19.16b, #0
	ushll	v11.8h, v20.8b, #0
	stp	d13, d12, [sp, #48]             // 16-byte Folded Spill
	uaddl	v31.4s, v22.4h, v25.4h
	uaddl2	v9.4s, v22.8h, v25.8h
	uaddl	v12.4s, v26.4h, v27.4h
	ldp	q25, q22, [x8, #128]
	uaddl2	v26.4s, v26.8h, v27.8h
	ushll	v10.8h, v19.8b, #0
	uaddl2	v27.4s, v28.8h, v30.8h
	uaddl	v28.4s, v28.4h, v30.4h
	ushll2	v13.8h, v21.16b, #0
	str	d14, [sp, #32]                  // 8-byte Folded Spill
	umax	v23.16b, v24.16b, v23.16b
	uaddw	v30.4s, v31.4s, v29.4h
	uaddw2	v29.4s, v9.4s, v29.8h
	uaddl	v9.4s, v8.4h, v11.4h
	uaddl2	v8.4s, v8.8h, v11.8h
	ushll2	v31.8h, v22.16b, #0
	ushll	v11.8h, v21.8b, #0
	uaddw2	v14.4s, v26.4s, v10.8h
	uaddw	v10.4s, v12.4s, v10.4h
	ldr	d6, [x8, #192]
	uaddw2	v12.4s, v27.4s, v13.8h
	uaddw	v28.4s, v28.4s, v13.4h
	ldr	w11, [x8, #2896]
	ushll	v13.8h, v22.8b, #0
	uaddw	v26.4s, v30.4s, v31.4h
	ldrsw	x12, [x8, #2084]
	uaddw2	v27.4s, v29.4s, v31.8h
	uaddw	v29.4s, v9.4s, v11.4h
	ldr	w13, [x8, #2900]
	uaddw2	v31.4s, v8.4s, v11.8h
	umax	v17.16b, v17.16b, v18.16b
	ldrsw	x15, [x8, #2088]
	ushll2	v30.8h, v25.16b, #0
	ushll	v24.8h, v25.8b, #0
	ldr	w16, [x8, #2904]
	uaddw	v8.4s, v10.4s, v13.4h
	ldp	q10, q18, [x8, #160]
	umax	v20.16b, v20.16b, v23.16b
	uaddw2	v9.4s, v14.4s, v13.8h
	smaxv	s4, v4.4s
	uaddw	v28.4s, v28.4s, v30.4h
	uaddw2	v30.4s, v12.4s, v30.8h
	ldrb	w18, [x8, #201]
	uaddw	v29.4s, v29.4s, v24.4h
	uaddw2	v24.4s, v31.4s, v24.8h
	mov	x10, xzr
	umax	v16.16b, v16.16b, v17.16b
	ushll	v11.8h, v18.8b, #0
	ushll2	v31.8h, v18.16b, #0
	ushll2	v23.8h, v10.16b, #0
	ushll	v17.8h, v10.8b, #0
	umax	v20.16b, v21.16b, v20.16b
	sminv	s2, v5.4s
	ushll	v7.8h, v6.8b, #0
	fmov	w14, s4
	uaddw	v8.4s, v8.4s, v11.4h
	uaddw	v26.4s, v26.4s, v31.4h
	uaddw2	v9.4s, v9.4s, v11.8h
	uaddw2	v30.4s, v30.4s, v23.8h
	uaddw	v23.4s, v28.4s, v23.4h
	uaddw2	v24.4s, v24.4s, v17.8h
	uaddw	v17.4s, v29.4s, v17.4h
	umax	v16.16b, v19.16b, v16.16b
	uaddw2	v27.4s, v27.4s, v31.8h
	umax	v20.16b, v25.16b, v20.16b
	fmov	w17, s2
	add	v0.2d, v0.2d, v1.2d
	add	v19.4s, v26.4s, v23.4s
	add	v23.4s, v9.4s, v24.4s
	add	v17.4s, v8.4s, v17.4s
	umax	v16.16b, v22.16b, v16.16b
	add	v21.4s, v27.4s, v30.4s
	add	v17.4s, v17.4s, v19.4s
	umax	v19.16b, v10.16b, v20.16b
	umax	v16.16b, v18.16b, v16.16b
	add	v21.4s, v23.4s, v21.4s
	movi	v18.2d, #0000000000000000
	umax	v16.16b, v19.16b, v16.16b
	add	v17.4s, v17.4s, v21.4s
	umaxv	b16, v16.16b
	addv	s17, v17.4s
	fmov	w9, s16
	mov	v18.s[0], v17.s[0]
	dup	v16.8b, w9
	ldrsw	x9, [x8, #2080]
	uaddw	v3.4s, v18.4s, v7.4h
	cmp	w9, w14
	csel	w14, w9, w14, gt
	cmp	w11, w17
	umax	v5.8b, v6.8b, v16.8b
	csel	w11, w11, w17, lt
	cmp	w12, w14
	csel	w14, w12, w14, gt
	cmp	w13, w11
	ldrb	w17, [x8, #200]
	uaddw2	v1.4s, v3.4s, v7.8h
	addp	d3, v0.2d
	csel	w11, w13, w11, lt
	cmp	w15, w14
	add	x12, x12, x15
	movi	d0, #0000000000000000
	umaxv	b2, v5.8b
	csel	w14, w15, w14, gt
	cmp	w16, w11
	csel	w13, w16, w11, lt
	ldrb	w16, [x8, #202]
	addv	s1, v1.4s
	fmov	x15, d3
	fmov	w11, s2
	add	x9, x15, x9
	fmov	w15, s1
	cmp	w17, w11
	csel	w11, w17, w11, hi
	cmp	w18, w11
	add	w17, w15, w17
	add	x15, x9, x12
	csel	w11, w18, w11, hi
	add	w18, w18, w16
	cmp	w16, w11
	add	w12, w17, w18
	csel	w9, w16, w11, hi
	adrp	x11, .L_MergedGlobals.1
	add	x11, x11, :lo12:.L_MergedGlobals.1
.LBB6_3:                                // =>This Inner Loop Header: Depth=1
	add	x17, x11, x10
	add	x16, x8, x10
	add	x10, x10, #32
	ldp	q2, q3, [x17]
	ldr	q1, [x16, #2912]
	cmp	x10, #800
	fmul	v1.4s, v1.4s, v2.4s
	mov	s2, v1.s[1]
	fadd	s0, s0, s1
	mov	s4, v1.s[2]
	mov	s1, v1.s[3]
	fadd	s0, s0, s2
	ldr	q2, [x16, #2928]
	fmul	v2.4s, v2.4s, v3.4s
	fadd	s0, s0, s4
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
	adrp	x10, .L_MergedGlobals+3712
	add	x10, x10, :lo12:.L_MergedGlobals+3712
	adrp	x16, .L_MergedGlobals.1+800
	add	x16, x16, :lo12:.L_MergedGlobals.1+800
	ldp	s2, s3, [x10]
	ldp	s1, s4, [x16]
	fmul	s1, s2, s1
	ldr	s2, [x10, #8]
	fadd	s0, s0, s1
	fmul	s1, s3, s4
	ldr	s3, [x16, #8]
	mov	x16, xzr
	fadd	s0, s0, s1
	fmul	s1, s2, s3
	fadd	s2, s0, s1
	movi	v0.2d, #0000000000000000
	movi	v1.2d, #0000000000000000
	fmov	w10, s2
.LBB6_5:                                // =>This Inner Loop Header: Depth=1
	add	x18, x11, x16
	add	x17, x8, x16
	add	x16, x16, #32
	ldp	q4, q5, [x18, #832]
	ldr	q2, [x17, #1280]
	ldr	q3, [x17, #1296]
	cmp	x16, #800
	cmeq	v2.4s, v2.4s, v4.4s
	cmeq	v3.4s, v3.4s, v5.4s
	sub	v0.4s, v0.4s, v2.4s
	sub	v1.4s, v1.4s, v3.4s
	b.ne	.LBB6_5
// %bb.6:
	add	v0.4s, v1.4s, v0.4s
	adrp	x8, .L_MergedGlobals+2080
	add	x8, x8, :lo12:.L_MergedGlobals+2080
	adrp	x11, .L_MergedGlobals.1+1632
	add	x11, x11, :lo12:.L_MergedGlobals.1+1632
	ldr	w1, [x8, #8]
	ldp	w16, w0, [x11]
	ldp	w17, w18, [x8]
	addv	s0, v0.4s
	ldr	w11, [x11, #8]
	mov	w8, #10                         // =0xa
	strb	w8, [sp, #31]
	cmp	w17, w16
	mov	x17, #4294967296                // =0x100000000
	fmov	w16, s0
	cinc	w16, w16, eq
	cmp	w18, w0
	mov	x0, #-3689348814741910324       // =0xcccccccccccccccc
	cinc	w18, w16, eq
	cmp	w1, w11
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
	mov	x9, xzr
	adrp	x10, .L_MergedGlobals+2088
	add	x10, x10, :lo12:.L_MergedGlobals+2088
	adrp	x8, .L_MergedGlobals
	add	x8, x8, :lo12:.L_MergedGlobals
.LBB7_1:                                // =>This Inner Loop Header: Depth=1
	add	x11, x8, x9
	ldr	w12, [x10]
	add	x9, x9, #4
	ldr	w13, [x11, #1280]
	cmp	x9, #404
	str	w12, [x11, #1280]
	str	w13, [x10], #-4
	b.ne	.LBB7_1
// %bb.2:
	mov	x9, xzr
	mov	w10, #202                       // =0xca
.LBB7_3:                                // =>This Inner Loop Header: Depth=1
	ldrb	w11, [x8, x10]
	ldrb	w12, [x8, x9]
	strb	w11, [x8, x9]
	add	x9, x9, #1
	cmp	x9, #101
	strb	w12, [x8, x10]
	sub	x10, x10, #1
	b.ne	.LBB7_3
// %bb.4:
	adrp	x8, .L_MergedGlobals+416
	add	x8, x8, :lo12:.L_MergedGlobals+416
	add	x9, x8, #896
	add	x10, x8, #864
	add	x11, x8, #928
	ld2	{ v0.4s, v1.4s }, [x9]
	ld2	{ v2.4s, v3.4s }, [x10]
	adrp	x9, .L_MergedGlobals.1+832
	add	x9, x9, :lo12:.L_MergedGlobals.1+832
	mov	x10, x8
	add	x12, x8, #960
	add	x16, x8, #352
	add	v0.4s, v1.4s, v0.4s
	add	v1.4s, v3.4s, v2.4s
	stp	q1, q0, [x9]
	ld2	{ v0.8h, v1.8h }, [x10], #32
	ld2	{ v2.4s, v3.4s }, [x12]
	ld2	{ v4.4s, v5.4s }, [x11]
	ld2	{ v6.8h, v7.8h }, [x10]
	add	x10, x8, #992
	ld2	{ v16.4s, v17.4s }, [x10]
	add	x10, x8, #1088
	add	x11, x8, #1024
	ld2	{ v18.4s, v19.4s }, [x11]
	add	x11, x8, #1120
	ldrh	w12, [x8, #384]
	ldrh	w13, [x8, #386]
	ldr	w14, [x8, #1640]
	ldr	w15, [x8, #1644]
	ldr	w17, [x8, #1652]
	add	v2.4s, v3.4s, v2.4s
	sub	v0.8h, v0.8h, v1.8h
	add	v3.4s, v5.4s, v4.4s
	ld2	{ v4.4s, v5.4s }, [x10]
	add	x10, x8, #1056
	sub	v1.8h, v6.8h, v7.8h
	ld2	{ v6.4s, v7.4s }, [x10]
	add	x10, x8, #64
	stp	q3, q2, [x9, #32]
	add	v2.4s, v17.4s, v16.4s
	ld2	{ v16.8h, v17.8h }, [x10]
	add	x10, x8, #96
	stp	q0, q1, [x8, #416]
	add	v0.4s, v19.4s, v18.4s
	add	v1.4s, v5.4s, v4.4s
	ld2	{ v3.8h, v4.8h }, [x10]
	add	x10, x8, #1152
	add	v5.4s, v7.4s, v6.4s
	ld2	{ v6.4s, v7.4s }, [x10]
	add	x10, x8, #1216
	ld2	{ v20.4s, v21.4s }, [x10]
	add	x10, x8, #1184
	ld2	{ v18.4s, v19.4s }, [x11]
	add	x11, x8, #1248
	stp	q2, q0, [x9, #64]
	ld2	{ v22.4s, v23.4s }, [x10]
	sub	v0.8h, v16.8h, v17.8h
	add	x10, x8, #128
	stp	q5, q1, [x9, #96]
	sub	v1.8h, v3.8h, v4.8h
	ld2	{ v4.8h, v5.8h }, [x10]
	add	x10, x8, #160
	add	v3.4s, v7.4s, v6.4s
	ld2	{ v16.8h, v17.8h }, [x10]
	add	x10, x8, #1280
	add	v2.4s, v19.4s, v18.4s
	add	v6.4s, v21.4s, v20.4s
	ld2	{ v18.4s, v19.4s }, [x10]
	add	x10, x8, #1344
	ld2	{ v20.4s, v21.4s }, [x11]
	add	x11, x8, #1312
	stp	q0, q1, [x8, #448]
	add	v0.4s, v23.4s, v22.4s
	sub	v1.8h, v4.8h, v5.8h
	stp	q2, q3, [x9, #128]
	ld2	{ v3.4s, v4.4s }, [x10]
	add	x10, x8, #192
	add	v2.4s, v19.4s, v18.4s
	stp	q0, q6, [x9, #160]
	sub	v0.8h, v16.8h, v17.8h
	add	v5.4s, v21.4s, v20.4s
	ld2	{ v6.4s, v7.4s }, [x11]
	add	x11, x8, #1376
	ld2	{ v16.8h, v17.8h }, [x10]
	add	x10, x8, #224
	stp	q1, q0, [x8, #480]
	ld2	{ v0.8h, v1.8h }, [x10]
	add	x10, x8, #1408
	stp	q5, q2, [x9, #192]
	add	v2.4s, v4.4s, v3.4s
	ld2	{ v3.4s, v4.4s }, [x10]
	add	x10, x8, #1472
	add	v5.4s, v7.4s, v6.4s
	ld2	{ v6.4s, v7.4s }, [x11]
	add	x11, x8, #1440
	sub	v16.8h, v16.8h, v17.8h
	ld2	{ v17.4s, v18.4s }, [x10]
	add	x10, x8, #256
	ld2	{ v19.4s, v20.4s }, [x11]
	add	x11, x8, #1504
	ld2	{ v21.8h, v22.8h }, [x10]
	add	x10, x8, #288
	sub	v0.8h, v0.8h, v1.8h
	ld2	{ v23.4s, v24.4s }, [x11]
	add	v3.4s, v4.4s, v3.4s
	add	x11, x8, #1568
	stp	q5, q2, [x9, #224]
	ld2	{ v1.8h, v2.8h }, [x10]
	add	x10, x8, #1536
	add	v6.4s, v7.4s, v6.4s
	ld2	{ v4.4s, v5.4s }, [x10]
	add	x10, x8, #1600
	stp	q16, q0, [x8, #512]
	add	v0.4s, v18.4s, v17.4s
	ld2	{ v16.4s, v17.4s }, [x10]
	add	v7.4s, v20.4s, v19.4s
	sub	v18.8h, v21.8h, v22.8h
	add	x10, x8, #320
	ld2	{ v19.4s, v20.4s }, [x11]
	ldr	w11, [x8, #1636]
	stp	q6, q3, [x9, #256]
	sub	v1.8h, v1.8h, v2.8h
	add	v2.4s, v5.4s, v4.4s
	stp	q7, q0, [x9, #288]
	add	v0.4s, v24.4s, v23.4s
	ld2	{ v4.8h, v5.8h }, [x10]
	ldr	w10, [x8, #1632]
	add	v3.4s, v20.4s, v19.4s
	add	w10, w11, w10
	sub	w11, w12, w13
	add	w12, w15, w14
	stp	q18, q1, [x8, #544]
	add	v1.4s, v17.4s, v16.4s
	stp	q0, q2, [x9, #320]
	ldrh	w13, [x8, #388]
	ldrh	w14, [x8, #390]
	ldr	w15, [x8, #1648]
	str	w10, [x9, #384]
	ldrh	w10, [x8, #392]
	sub	w13, w13, w14
	sub	v2.8h, v4.8h, v5.8h
	strh	w11, [x8, #608]
	add	w14, w17, w15
	stp	q3, q1, [x9, #352]
	ldr	w11, [x8, #1656]
	str	w12, [x9, #388]
	ldr	w12, [x8, #1660]
	ld2	{ v0.8h, v1.8h }, [x16]
	ldrh	w16, [x8, #394]
	strh	w13, [x8, #610]
	ldrh	w13, [x8, #396]
	add	w11, w12, w11
	str	w14, [x9, #392]
	ldrh	w14, [x8, #398]
	sub	w10, w10, w16
	str	w11, [x9, #396]
	ldr	w11, [x8, #1668]
	strh	w10, [x8, #612]
	sub	w10, w13, w14
	ldrh	w12, [x8, #400]
	strh	w10, [x8, #614]
	ldr	w10, [x8, #1664]
	ldrh	w13, [x8, #402]
	sub	v0.8h, v0.8h, v1.8h
	add	w10, w11, w10
	sub	w11, w12, w13
	str	w10, [x9, #400]
	strh	w11, [x8, #616]
	stp	q2, q0, [x8, #576]
	ret
.Lfunc_end7:
	.size	shuffle, .Lfunc_end7-shuffle
                                        // -- End function
	.type	d,@object                       // @d
	.local	d
	.comm	d,1624,32
	.type	.L_MergedGlobals,@object        // @_MergedGlobals
	.local	.L_MergedGlobals
	.comm	.L_MergedGlobals,3724,64
	.type	.L_MergedGlobals.1,@object      // @_MergedGlobals.1
	.local	.L_MergedGlobals.1
	.comm	.L_MergedGlobals.1,3272,64
.set u, .L_MergedGlobals
	.size	u, 203
.set w, .L_MergedGlobals+208
	.size	w, 203
.set s, .L_MergedGlobals+416
	.size	s, 406
.set t, .L_MergedGlobals+832
	.size	t, 406
.set a, .L_MergedGlobals+1280
	.size	a, 812
.set b, .L_MergedGlobals+2096
	.size	b, 812
.set f, .L_MergedGlobals+2912
	.size	f, 812
.set g, .L_MergedGlobals.1
	.size	g, 812
.set c, .L_MergedGlobals.1+832
	.size	c, 812
.set l, .L_MergedGlobals.1+1648
	.size	l, 1624
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym .L_MergedGlobals
	.addrsig_sym .L_MergedGlobals.1

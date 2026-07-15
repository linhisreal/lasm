	.text
	.file	"heap.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function main
.LCPI0_0:
	.byte	0                               // 0x0
	.byte	1                               // 0x1
	.byte	2                               // 0x2
	.byte	3                               // 0x3
	.byte	4                               // 0x4
	.byte	5                               // 0x5
	.byte	6                               // 0x6
	.byte	7                               // 0x7
	.byte	8                               // 0x8
	.byte	9                               // 0x9
	.byte	10                              // 0xa
	.byte	11                              // 0xb
	.byte	12                              // 0xc
	.byte	13                              // 0xd
	.byte	14                              // 0xe
	.byte	15                              // 0xf
.LCPI0_1:
	.xword	14                              // 0xe
	.xword	15                              // 0xf
.LCPI0_2:
	.xword	12                              // 0xc
	.xword	13                              // 0xd
.LCPI0_3:
	.xword	10                              // 0xa
	.xword	11                              // 0xb
.LCPI0_4:
	.xword	8                               // 0x8
	.xword	9                               // 0x9
.LCPI0_5:
	.xword	6                               // 0x6
	.xword	7                               // 0x7
.LCPI0_6:
	.xword	4                               // 0x4
	.xword	5                               // 0x5
.LCPI0_7:
	.xword	2                               // 0x2
	.xword	3                               // 0x3
.LCPI0_8:
	.xword	0                               // 0x0
	.xword	1                               // 0x1
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #384
	mov	w0, #222                        // =0xde
	mov	x1, xzr
	mov	w2, #12288                      // =0x3000
	mov	w3, #3                          // =0x3
	mov	w4, #34                         // =0x22
	mov	x5, #-1                         // =0xffffffffffffffff
	stp	x29, x30, [sp, #288]            // 16-byte Folded Spill
	add	x29, sp, #288
	stp	x28, x27, [sp, #304]            // 16-byte Folded Spill
	stp	x26, x25, [sp, #320]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #336]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #352]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #368]            // 16-byte Folded Spill
	bl	sys6
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x19, x0
	mov	w9, #10                         // =0xa
	mov	x10, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	and	x14, x0, #0xfff
	movk	x12, #52429
	sub	x13, x29, #96
	mov	x11, #4294967296                // =0x100000000
	sturb	w9, [x29, #-73]
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x12
	cmp	x14, #9
	add	x11, x11, x10
	lsr	x15, x15, #3
	msub	w16, w15, w9, w14
	orr	w14, w16, #0x30
	strb	w14, [x13, x8]
	sub	x8, x8, #1
	mov	x14, x15
	b.hi	.LBB0_1
// %bb.2:
	sub	x9, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x9, x8
	mov	x10, xzr
	mov	w9, wzr
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
.LBB0_3:                                // =>This Inner Loop Header: Depth=1
	ldrb	w8, [x19, x10]
	add	x10, x10, #1
	cmp	x10, #3, lsl #12                // =12288
	sub	w8, w8, w9
	add	w9, w8, w9, lsl #5
	b.ne	.LBB0_3
// %bb.4:
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w10, #10                        // =0xa
	mov	x11, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x12, #52429
	sub	x13, x29, #96
	mov	x14, #4294967296                // =0x100000000
	sturb	w10, [x29, #-73]
.LBB0_5:                                // =>This Inner Loop Header: Depth=1
	umulh	x15, x9, x12
	cmp	x9, #9
	add	x14, x14, x11
	lsr	x15, x15, #3
	msub	w16, w15, w10, w9
	orr	w9, w16, #0x30
	strb	w9, [x13, x8]
	sub	x8, x8, #1
	mov	x9, x15
	b.hi	.LBB0_5
// %bb.6:
	sub	x9, x29, #96
	movi	v0.16b, #7
	movi	v1.16b, #16
	add	x8, x9, x8
	mov	w0, #1                          // =0x1
	adrp	x21, .LCPI0_0
	asr	x2, x14, #32
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldr	q2, [x21, :lo12:.LCPI0_0]
	mov	x8, xzr
.LBB0_7:                                // =>This Inner Loop Header: Depth=1
	movi	v3.16b, #1
	mla	v3.16b, v2.16b, v0.16b
	add	v2.16b, v2.16b, v1.16b
	str	q3, [x19, x8]
	add	x8, x8, #16
	cmp	x8, #3, lsl #12                 // =12288
	b.ne	.LBB0_7
// %bb.8:
	add	x0, x19, #1, lsl #12            // =4096
	mov	x2, xzr
	mov	w8, #215                        // =0xd7
	mov	w1, #1                          // =0x1
	//APP
	svc	#0
	//NO_APP
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w9, #10                         // =0xa
	mov	x10, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x12, #52429
	sub	x13, x29, #96
	mov	x11, #4294967296                // =0x100000000
	sturb	w9, [x29, #-73]
.LBB0_9:                                // =>This Inner Loop Header: Depth=1
	umulh	x14, x0, x12
	cmp	x0, #9
	add	x11, x11, x10
	lsr	x14, x14, #3
	msub	w15, w14, w9, w0
	mov	x0, x14
	orr	w15, w15, #0x30
	strb	w15, [x13, x8]
	sub	x8, x8, #1
	b.hi	.LBB0_9
// %bb.10:
	sub	x20, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x20, x8
	mov	w3, #3                          // =0x3
	mov	w4, #50                         // =0x32
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	add	x1, x19, #1, lsl #12            // =4096
	mov	w0, #222                        // =0xde
	mov	w2, #4096                       // =0x1000
	mov	x5, #-1                         // =0xffffffffffffffff
	bl	sys6
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w8, #10                         // =0xa
	mov	x10, #4294967296                // =0x100000000
	sub	x13, x0, x19
	mov	w9, #22                         // =0x16
	movk	x12, #52429
	mov	x11, #4294967296                // =0x100000000
	sturb	w8, [x29, #-73]
.LBB0_11:                               // =>This Inner Loop Header: Depth=1
	umulh	x14, x13, x12
	cmp	x13, #9
	add	x11, x11, x10
	lsr	x14, x14, #3
	msub	w15, w14, w8, w13
	orr	w13, w15, #0x30
	strb	w13, [x20, x9]
	sub	x9, x9, #1
	mov	x13, x14
	b.hi	.LBB0_11
// %bb.12:
	sub	x8, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x8, x9
	mov	x10, xzr
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w8, wzr
.LBB0_13:                               // =>This Inner Loop Header: Depth=1
	ldrb	w9, [x19, x10]
	add	x10, x10, #1
	cmp	x10, #3, lsl #12                // =12288
	sub	w9, w9, w8
	add	w8, w9, w8, lsl #5
	b.ne	.LBB0_13
// %bb.14:
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w10, #10                        // =0xa
	mov	x11, #4294967296                // =0x100000000
	mov	w9, #22                         // =0x16
	movk	x13, #52429
	sub	x14, x29, #96
	mov	x12, #4294967296                // =0x100000000
	sturb	w10, [x29, #-73]
.LBB0_15:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x8, x13
	cmp	x8, #9
	add	x12, x12, x11
	lsr	x15, x15, #3
	msub	w16, w15, w10, w8
	orr	w8, w16, #0x30
	strb	w8, [x14, x9]
	sub	x9, x9, #1
	mov	x8, x15
	b.hi	.LBB0_15
// %bb.16:
	sub	x20, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x20, x9
	mov	w4, #34                         // =0x22
	mov	w3, #3                          // =0x3
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	add	x1, x19, #1, lsl #12            // =4096
	mov	w0, #222                        // =0xde
	mov	w2, #4096                       // =0x1000
	movk	w4, #16, lsl #16
	mov	x5, #-1                         // =0xffffffffffffffff
	bl	sys6
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w8, #10                         // =0xa
	mov	x10, #4294967296                // =0x100000000
	neg	x13, x0
	mov	w9, #22                         // =0x16
	movk	x12, #52429
	mov	x11, #4294967296                // =0x100000000
	sturb	w8, [x29, #-73]
.LBB0_17:                               // =>This Inner Loop Header: Depth=1
	umulh	x14, x13, x12
	cmp	x13, #9
	add	x11, x11, x10
	lsr	x14, x14, #3
	msub	w15, w14, w8, w13
	orr	w13, w15, #0x30
	strb	w13, [x20, x9]
	sub	x9, x9, #1
	mov	x13, x14
	b.hi	.LBB0_17
// %bb.18:
	sub	x20, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x20, x9
	mov	w3, #3                          // =0x3
	mov	w4, #50                         // =0x32
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	add	x1, x19, #1
	mov	w0, #222                        // =0xde
	mov	w2, #4096                       // =0x1000
	mov	x5, #-1                         // =0xffffffffffffffff
	bl	sys6
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w8, #10                         // =0xa
	mov	x10, #4294967296                // =0x100000000
	neg	x13, x0
	mov	w9, #22                         // =0x16
	movk	x12, #52429
	mov	x11, #4294967296                // =0x100000000
	sturb	w8, [x29, #-73]
.LBB0_19:                               // =>This Inner Loop Header: Depth=1
	umulh	x14, x13, x12
	cmp	x13, #9
	add	x11, x11, x10
	lsr	x14, x14, #3
	msub	w15, w14, w8, w13
	orr	w13, w15, #0x30
	strb	w13, [x20, x9]
	sub	x9, x9, #1
	mov	x13, x14
	b.hi	.LBB0_19
// %bb.20:
	sub	x20, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x20, x9
	mov	w3, #3                          // =0x3
	mov	w4, #34                         // =0x22
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w0, #222                        // =0xde
	mov	x1, xzr
	mov	x2, xzr
	mov	x5, #-1                         // =0xffffffffffffffff
	bl	sys6
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w8, #10                         // =0xa
	mov	x10, #4294967296                // =0x100000000
	neg	x13, x0
	mov	w9, #22                         // =0x16
	movk	x12, #52429
	mov	x11, #4294967296                // =0x100000000
	sturb	w8, [x29, #-73]
.LBB0_21:                               // =>This Inner Loop Header: Depth=1
	umulh	x14, x13, x12
	cmp	x13, #9
	add	x11, x11, x10
	lsr	x14, x14, #3
	msub	w15, w14, w8, w13
	orr	w13, w15, #0x30
	strb	w13, [x20, x9]
	sub	x9, x9, #1
	mov	x13, x14
	b.hi	.LBB0_21
// %bb.22:
	sub	x20, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x20, x9
	mov	w3, #3                          // =0x3
	mov	w4, #32                         // =0x20
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w0, #222                        // =0xde
	mov	x1, xzr
	mov	w2, #4096                       // =0x1000
	mov	x5, #-1                         // =0xffffffffffffffff
	bl	sys6
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w8, #10                         // =0xa
	mov	x10, #4294967296                // =0x100000000
	neg	x13, x0
	mov	w9, #22                         // =0x16
	movk	x12, #52429
	mov	x11, #4294967296                // =0x100000000
	sturb	w8, [x29, #-73]
.LBB0_23:                               // =>This Inner Loop Header: Depth=1
	umulh	x14, x13, x12
	cmp	x13, #9
	add	x11, x11, x10
	lsr	x14, x14, #3
	msub	w15, w14, w8, w13
	orr	w13, w15, #0x30
	strb	w13, [x20, x9]
	sub	x9, x9, #1
	mov	x13, x14
	b.hi	.LBB0_23
// %bb.24:
	sub	x20, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x20, x9
	mov	w3, #3                          // =0x3
	mov	w4, #2                          // =0x2
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w0, #222                        // =0xde
	mov	x1, xzr
	mov	w2, #4096                       // =0x1000
	mov	x5, #-1                         // =0xffffffffffffffff
	bl	sys6
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w8, #10                         // =0xa
	mov	x9, #4294967296                 // =0x100000000
	neg	x13, x0
	mov	w10, #22                        // =0x16
	movk	x12, #52429
	mov	x11, #4294967296                // =0x100000000
	sturb	w8, [x29, #-73]
.LBB0_25:                               // =>This Inner Loop Header: Depth=1
	umulh	x14, x13, x12
	cmp	x13, #9
	add	x11, x11, x9
	lsr	x14, x14, #3
	msub	w15, w14, w8, w13
	orr	w13, w15, #0x30
	strb	w13, [x20, x10]
	sub	x10, x10, #1
	mov	x13, x14
	b.hi	.LBB0_25
// %bb.26:
	sub	x9, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x9, x10
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w10, #10                        // =0xa
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	add	x0, x19, #1
	mov	w8, #215                        // =0xd7
	mov	w1, #4096                       // =0x1000
	mov	x2, xzr
	//APP
	svc	#0
	//NO_APP
	mov	x11, #4294967296                // =0x100000000
	neg	x14, x0
	mov	w8, #22                         // =0x16
	movk	x13, #52429
	mov	x12, #4294967296                // =0x100000000
	sturb	w10, [x29, #-73]
.LBB0_27:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x12, x12, x11
	lsr	x15, x15, #3
	msub	w16, w15, w10, w14
	orr	w14, w16, #0x30
	strb	w14, [x9, x8]
	sub	x8, x8, #1
	mov	x14, x15
	b.hi	.LBB0_27
// %bb.28:
	sub	x9, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x9, x8
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w10, #10                        // =0xa
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w8, #215                        // =0xd7
	mov	x0, x19
	mov	x1, xzr
	mov	x2, xzr
	//APP
	svc	#0
	//NO_APP
	mov	x11, #4294967296                // =0x100000000
	neg	x14, x0
	mov	w8, #22                         // =0x16
	movk	x13, #52429
	mov	x12, #4294967296                // =0x100000000
	sturb	w10, [x29, #-73]
.LBB0_29:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x12, x12, x11
	lsr	x15, x15, #3
	msub	w16, w15, w10, w14
	orr	w14, w16, #0x30
	strb	w14, [x9, x8]
	sub	x8, x8, #1
	mov	x14, x15
	b.hi	.LBB0_29
// %bb.30:
	sub	x9, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x9, x8
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w10, #10                        // =0xa
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x0, x19
	mov	w8, #226                        // =0xe2
	mov	w1, #4096                       // =0x1000
	mov	w2, #1                          // =0x1
	//APP
	svc	#0
	//NO_APP
	mov	x11, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x13, #52429
	mov	x12, #4294967296                // =0x100000000
	sturb	w10, [x29, #-73]
.LBB0_31:                               // =>This Inner Loop Header: Depth=1
	umulh	x14, x0, x13
	cmp	x0, #9
	add	x12, x12, x11
	lsr	x14, x14, #3
	msub	w15, w14, w10, w0
	mov	x0, x14
	orr	w15, w15, #0x30
	strb	w15, [x9, x8]
	sub	x8, x8, #1
	b.hi	.LBB0_31
// %bb.32:
	sub	x9, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x9, x8
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w10, #10                        // =0xa
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x0, x19
	mov	w8, #226                        // =0xe2
	mov	w1, #4096                       // =0x1000
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	mov	x11, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x13, #52429
	mov	x12, #4294967296                // =0x100000000
	sturb	w10, [x29, #-73]
.LBB0_33:                               // =>This Inner Loop Header: Depth=1
	umulh	x14, x0, x13
	cmp	x0, #9
	add	x12, x12, x11
	lsr	x14, x14, #3
	msub	w15, w14, w10, w0
	mov	x0, x14
	orr	w15, w15, #0x30
	strb	w15, [x9, x8]
	sub	x8, x8, #1
	b.hi	.LBB0_33
// %bb.34:
	sub	x10, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x10, x8
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w11, #10                        // =0xa
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w8, #214                        // =0xd6
	mov	x0, xzr
	mov	x1, xzr
	mov	x2, xzr
	//APP
	svc	#0
	//NO_APP
	mov	x9, x0
	mov	x12, #4294967296                // =0x100000000
	and	x15, x0, #0xfff
	mov	w8, #22                         // =0x16
	movk	x14, #52429
	mov	x13, #4294967296                // =0x100000000
	sturb	w11, [x29, #-73]
.LBB0_35:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x15, x14
	cmp	x15, #9
	add	x13, x13, x12
	lsr	x16, x16, #3
	msub	w17, w16, w11, w15
	orr	w15, w17, #0x30
	strb	w15, [x10, x8]
	sub	x8, x8, #1
	mov	x15, x16
	b.hi	.LBB0_35
// %bb.36:
	sub	x10, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x10, x8
	mov	w12, #10000                     // =0x2710
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	add	x0, x9, x12
	mov	w8, #214                        // =0xd6
	mov	w11, #10                        // =0xa
	mov	x1, xzr
	mov	x2, xzr
	//APP
	svc	#0
	//NO_APP
	sub	x15, x0, x9
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x14, #52429
	mov	x13, #4294967296                // =0x100000000
	sturb	w11, [x29, #-73]
.LBB0_37:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x15, x14
	cmp	x15, #9
	add	x13, x13, x12
	lsr	x16, x16, #3
	msub	w17, w16, w11, w15
	orr	w15, w17, #0x30
	strb	w15, [x10, x8]
	sub	x8, x8, #1
	mov	x15, x16
	b.hi	.LBB0_37
// %bb.38:
	sub	x11, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x11, x8
	mov	w10, wzr
	mov	x11, x9
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w8, #10000                      // =0x2710
.LBB0_39:                               // =>This Inner Loop Header: Depth=1
	ldrb	w12, [x11], #1
	subs	x8, x8, #1
	sub	w12, w12, w10
	add	w10, w12, w10, lsl #5
	b.ne	.LBB0_39
// %bb.40:
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w11, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x14, #52429
	sub	x15, x29, #96
	mov	x13, #4294967296                // =0x100000000
	sturb	w11, [x29, #-73]
.LBB0_41:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x10, x14
	cmp	x10, #9
	add	x13, x13, x12
	lsr	x16, x16, #3
	msub	w17, w16, w11, w10
	orr	w10, w17, #0x30
	strb	w10, [x15, x8]
	sub	x8, x8, #1
	mov	x10, x16
	b.hi	.LBB0_41
// %bb.42:
	sub	x10, x29, #96
	movi	v0.16b, #7
	movi	v1.16b, #16
	add	x8, x10, x8
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldr	q2, [x21, :lo12:.LCPI0_0]
	mov	x8, #-10000                     // =0xffffffffffffd8f0
.LBB0_43:                               // =>This Inner Loop Header: Depth=1
	movi	v3.16b, #3
	add	x10, x9, x8
	adds	x8, x8, #16
	mla	v3.16b, v2.16b, v0.16b
	add	v2.16b, v2.16b, v1.16b
	str	q3, [x10, #10000]
	b.ne	.LBB0_43
// %bb.44:
	mov	w10, #10000                     // =0x2710
	mov	x11, x9
.LBB0_45:                               // =>This Inner Loop Header: Depth=1
	ldrb	w12, [x11], #1
	subs	x10, x10, #1
	sub	w12, w12, w8
	add	w8, w12, w8, lsl #5
	b.ne	.LBB0_45
// %bb.46:
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w10, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w11, #22                        // =0x16
	movk	x14, #52429
	sub	x15, x29, #96
	mov	x13, #4294967296                // =0x100000000
	sturb	w10, [x29, #-73]
.LBB0_47:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x8, x14
	cmp	x8, #9
	add	x13, x13, x12
	lsr	x16, x16, #3
	msub	w17, w16, w10, w8
	orr	w8, w17, #0x30
	strb	w8, [x15, x11]
	sub	x11, x11, #1
	mov	x8, x16
	b.hi	.LBB0_47
// %bb.48:
	sub	x10, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x10, x11
	mov	w12, #5000                      // =0x1388
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	add	x0, x9, x12
	mov	w8, #214                        // =0xd6
	mov	w11, #10                        // =0xa
	mov	x1, xzr
	mov	x2, xzr
	//APP
	svc	#0
	//NO_APP
	sub	x15, x0, x9
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x14, #52429
	mov	x13, #4294967296                // =0x100000000
	sturb	w11, [x29, #-73]
.LBB0_49:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x15, x14
	cmp	x15, #9
	add	x13, x13, x12
	lsr	x16, x16, #3
	msub	w17, w16, w11, w15
	orr	w15, w17, #0x30
	strb	w15, [x10, x8]
	sub	x8, x8, #1
	mov	x15, x16
	b.hi	.LBB0_49
// %bb.50:
	sub	x10, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x10, x8
	mov	w12, #20000                     // =0x4e20
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	add	x0, x9, x12
	mov	w8, #214                        // =0xd6
	mov	w11, #10                        // =0xa
	mov	x1, xzr
	mov	x2, xzr
	//APP
	svc	#0
	//NO_APP
	sub	x15, x0, x9
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x14, #52429
	mov	x13, #4294967296                // =0x100000000
	sturb	w11, [x29, #-73]
.LBB0_51:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x15, x14
	cmp	x15, #9
	add	x13, x13, x12
	lsr	x16, x16, #3
	msub	w17, w16, w11, w15
	orr	w15, w17, #0x30
	strb	w15, [x10, x8]
	sub	x8, x8, #1
	mov	x15, x16
	b.hi	.LBB0_51
// %bb.52:
	sub	x11, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x11, x8
	mov	w10, wzr
	mov	x11, x9
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w8, #5000                       // =0x1388
.LBB0_53:                               // =>This Inner Loop Header: Depth=1
	ldrb	w12, [x11], #1
	subs	x8, x8, #1
	sub	w12, w12, w10
	add	w10, w12, w10, lsl #5
	b.ne	.LBB0_53
// %bb.54:
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w11, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x14, #52429
	sub	x15, x29, #96
	mov	x13, #4294967296                // =0x100000000
	sturb	w11, [x29, #-73]
.LBB0_55:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x10, x14
	cmp	x10, #9
	add	x13, x13, x12
	lsr	x16, x16, #3
	msub	w17, w16, w11, w10
	orr	w10, w17, #0x30
	strb	w10, [x15, x8]
	sub	x8, x8, #1
	mov	x10, x16
	b.hi	.LBB0_55
// %bb.56:
	sub	x11, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x11, x8
	mov	w10, wzr
	mov	w11, #11808                     // =0x2e20
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	add	x8, x9, #2, lsl #12             // =8192
.LBB0_57:                               // =>This Inner Loop Header: Depth=1
	ldrb	w12, [x8], #1
	subs	x11, x11, #1
	sub	w12, w12, w10
	add	w10, w12, w10, lsl #5
	b.ne	.LBB0_57
// %bb.58:
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w11, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x14, #52429
	sub	x15, x29, #96
	mov	x13, #4294967296                // =0x100000000
	sturb	w11, [x29, #-73]
.LBB0_59:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x10, x14
	cmp	x10, #9
	add	x13, x13, x12
	lsr	x16, x16, #3
	msub	w17, w16, w11, w10
	orr	w10, w17, #0x30
	strb	w10, [x15, x8]
	sub	x8, x8, #1
	mov	x10, x16
	b.hi	.LBB0_59
// %bb.60:
	sub	x10, x29, #96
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
	mov	w8, #214                        // =0xd6
	mov	w0, #4096                       // =0x1000
	mov	x1, xzr
	mov	x2, xzr
	//APP
	svc	#0
	//NO_APP
	mov	x12, #4294967296                // =0x100000000
	sub	x15, x0, x9
	mov	w8, #22                         // =0x16
	movk	x14, #52429
	mov	x13, #4294967296                // =0x100000000
	sturb	w11, [x29, #-73]
.LBB0_61:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x15, x14
	cmp	x15, #9
	add	x13, x13, x12
	lsr	x16, x16, #3
	msub	w17, w16, w11, w15
	orr	w15, w17, #0x30
	strb	w15, [x10, x8]
	sub	x8, x8, #1
	mov	x15, x16
	b.hi	.LBB0_61
// %bb.62:
	sub	x10, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x10, x8
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w11, #10                        // =0xa
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w8, #214                        // =0xd6
	mov	x0, x9
	mov	x1, xzr
	mov	x2, xzr
	//APP
	svc	#0
	//NO_APP
	mov	x12, #4294967296                // =0x100000000
	sub	x14, x0, x9
	mov	w8, #22                         // =0x16
	movk	x13, #52429
	mov	x9, #4294967296                 // =0x100000000
	sturb	w11, [x29, #-73]
.LBB0_63:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x9, x9, x12
	lsr	x15, x15, #3
	msub	w16, w15, w11, w14
	orr	w14, w16, #0x30
	strb	w14, [x10, x8]
	sub	x8, x8, #1
	mov	x14, x15
	b.hi	.LBB0_63
// %bb.64:
	sub	x6, x29, #96
	mov	w0, #1                          // =0x1
	movi	v0.2d, #0000000000000000
	add	x8, x6, x8
	asr	x2, x9, #32
	adrp	x14, .LCPI0_1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	adrp	x8, .LCPI0_4
	adrp	x15, .LCPI0_2
	adrp	x16, .LCPI0_3
	ldr	q3, [x8, :lo12:.LCPI0_4]
	adrp	x8, .LCPI0_5
	adrp	x13, .LCPI0_6
	ldr	q4, [x8, :lo12:.LCPI0_5]
	mov	w8, #16                         // =0x10
	adrp	x18, .LCPI0_7
	adrp	x3, .LCPI0_8
	dup	v5.2d, x8
	stp	q0, q0, [x29, #-96]
	stp	q0, q0, [x29, #-64]
	ldr	q0, [x14, :lo12:.LCPI0_1]
	ldr	q1, [x15, :lo12:.LCPI0_2]
	ldr	q2, [x16, :lo12:.LCPI0_3]
	ldr	q6, [x13, :lo12:.LCPI0_6]
	ldr	q7, [x18, :lo12:.LCPI0_7]
	ldr	q16, [x3, :lo12:.LCPI0_8]
	mov	w4, wzr
	mov	x5, xzr
	mov	w17, wzr
	mov	w7, #40                         // =0x28
	mov	w20, #105                       // =0x69
	mov	w21, #8389                      // =0x20c5
	mov	w22, #500                       // =0x1f4
	mov	w23, #37                        // =0x25
	adrp	x24, unused
	add	x24, x24, :lo12:unused
	adrp	x25, unused
.LBB0_65:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_68 Depth 2
                                        //     Child Loop BB0_74 Depth 2
                                        //     Child Loop BB0_108 Depth 2
	add	w8, w5, w5, lsl #2
	and	x28, x8, #0x7
	ldr	x8, [x6, x28, lsl #3]
	cbz	x8, .LBB0_67
// %bb.66:                              //   in Loop: Header=BB0_65 Depth=1
	ldr	x9, [x25, :lo12:unused]
	str	x9, [x8, #-16]!
	str	x8, [x25, :lo12:unused]
.LBB0_67:                               //   in Loop: Header=BB0_65 Depth=1
	mul	w8, w5, w23
	ubfx	w10, w4, #2, #14
	mul	w10, w10, w21
	ubfx	w9, w8, #2, #14
	mul	w9, w9, w21
	lsr	w10, w10, #20
	lsr	w9, w9, #20
	msub	w8, w9, w22, w8
	msub	w9, w10, w22, w7
	add	w8, w8, #40
	and	w10, w9, #0xffff
	and	x30, x8, #0xffff
	and	x26, x9, #0xffff
	add	w8, w10, #15
	add	w9, w30, #15
	and	x27, x8, #0x1fff0
	and	x11, x9, #0x7f0
	mov	x8, x24
.LBB0_68:                               //   Parent Loop BB0_65 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x9, x8
	ldr	x8, [x8]
	cbz	x8, .LBB0_71
// %bb.69:                              //   in Loop: Header=BB0_68 Depth=2
	ldr	x10, [x8, #8]
	cmp	x10, x11
	b.lt	.LBB0_68
// %bb.70:                              //   in Loop: Header=BB0_65 Depth=1
	ldr	x10, [x8], #16
	str	x10, [x9]
	b	.LBB0_73
.LBB0_71:                               //   in Loop: Header=BB0_65 Depth=1
	mov	x0, xzr
	mov	w8, #214                        // =0xd6
	mov	x1, xzr
	mov	x2, xzr
	//APP
	svc	#0
	//NO_APP
	add	x12, x0, #16
	add	x10, x12, x11
	mov	x9, x0
	mov	w8, #214                        // =0xd6
	mov	x0, x10
	mov	x1, xzr
	mov	x2, xzr
	//APP
	svc	#0
	//NO_APP
	cmp	x10, x0
	mov	x8, xzr
	b.ne	.LBB0_73
// %bb.72:                              //   in Loop: Header=BB0_65 Depth=1
	mov	x8, x12
	str	x11, [x9, #8]
.LBB0_73:                               //   in Loop: Header=BB0_65 Depth=1
	sub	x10, x30, #1
	mov	v18.16b, v16.16b
	mov	v19.16b, v7.16b
	dup	v17.2d, x10
	mov	v20.16b, v6.16b
	add	x9, x8, #7
	mov	v21.16b, v4.16b
	mov	v22.16b, v3.16b
	mov	x10, x20
	mov	v23.16b, v2.16b
	mov	v24.16b, v1.16b
	str	x8, [x6, x28, lsl #3]
	mov	v25.16b, v0.16b
.LBB0_74:                               //   Parent Loop BB0_65 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	cmhs	v26.2d, v17.2d, v18.2d
	xtn	v26.2s, v26.2d
	xtn	v27.4h, v26.4s
	xtn	v27.8b, v27.8h
	umov	w11, v27.b[0]
	tbz	w11, #0, .LBB0_76
// %bb.75:                              //   in Loop: Header=BB0_74 Depth=2
	sub	w11, w10, #105
	sturb	w11, [x9, #-7]
.LBB0_76:                               //   in Loop: Header=BB0_74 Depth=2
	xtn	v26.4h, v26.4s
	xtn	v26.8b, v26.8h
	umov	w11, v26.b[1]
	tbz	w11, #0, .LBB0_78
// %bb.77:                              //   in Loop: Header=BB0_74 Depth=2
	sub	w11, w10, #98
	sturb	w11, [x9, #-6]
.LBB0_78:                               //   in Loop: Header=BB0_74 Depth=2
	cmhs	v26.2d, v17.2d, v19.2d
	xtn2	v27.4s, v26.2d
	xtn	v27.4h, v27.4s
	xtn	v27.8b, v27.8h
	umov	w11, v27.b[2]
	tbz	w11, #0, .LBB0_80
// %bb.79:                              //   in Loop: Header=BB0_74 Depth=2
	sub	w11, w10, #91
	sturb	w11, [x9, #-5]
.LBB0_80:                               //   in Loop: Header=BB0_74 Depth=2
	xtn2	v26.4s, v26.2d
	xtn	v26.4h, v26.4s
	xtn	v26.8b, v26.8h
	umov	w11, v26.b[3]
	tbz	w11, #0, .LBB0_82
// %bb.81:                              //   in Loop: Header=BB0_74 Depth=2
	sub	w11, w10, #84
	sturb	w11, [x9, #-4]
.LBB0_82:                               //   in Loop: Header=BB0_74 Depth=2
	cmhs	v26.2d, v17.2d, v20.2d
	xtn	v26.2s, v26.2d
	xtn2	v27.8h, v26.4s
	xtn	v27.8b, v27.8h
	umov	w11, v27.b[4]
	tbz	w11, #0, .LBB0_84
// %bb.83:                              //   in Loop: Header=BB0_74 Depth=2
	sub	w11, w10, #77
	sturb	w11, [x9, #-3]
.LBB0_84:                               //   in Loop: Header=BB0_74 Depth=2
	xtn2	v26.8h, v26.4s
	xtn	v26.8b, v26.8h
	umov	w11, v26.b[5]
	tbz	w11, #0, .LBB0_86
// %bb.85:                              //   in Loop: Header=BB0_74 Depth=2
	sub	w11, w10, #70
	sturb	w11, [x9, #-2]
.LBB0_86:                               //   in Loop: Header=BB0_74 Depth=2
	cmhs	v26.2d, v17.2d, v21.2d
	xtn2	v27.4s, v26.2d
	xtn2	v27.8h, v27.4s
	xtn	v27.8b, v27.8h
	umov	w11, v27.b[6]
	tbz	w11, #0, .LBB0_88
// %bb.87:                              //   in Loop: Header=BB0_74 Depth=2
	sub	w11, w10, #63
	sturb	w11, [x9, #-1]
.LBB0_88:                               //   in Loop: Header=BB0_74 Depth=2
	xtn2	v26.4s, v26.2d
	xtn2	v26.8h, v26.4s
	xtn	v26.8b, v26.8h
	umov	w11, v26.b[7]
	tbz	w11, #0, .LBB0_90
// %bb.89:                              //   in Loop: Header=BB0_74 Depth=2
	sub	w11, w10, #56
	strb	w11, [x9]
.LBB0_90:                               //   in Loop: Header=BB0_74 Depth=2
	cmhs	v26.2d, v17.2d, v22.2d
	xtn	v26.2s, v26.2d
	xtn	v27.4h, v26.4s
	xtn	v27.8b, v27.8h
	umov	w11, v27.b[0]
	tbz	w11, #0, .LBB0_92
// %bb.91:                              //   in Loop: Header=BB0_74 Depth=2
	sub	w11, w10, #49
	strb	w11, [x9, #1]
.LBB0_92:                               //   in Loop: Header=BB0_74 Depth=2
	xtn	v26.4h, v26.4s
	xtn	v26.8b, v26.8h
	umov	w11, v26.b[1]
	tbz	w11, #0, .LBB0_94
// %bb.93:                              //   in Loop: Header=BB0_74 Depth=2
	sub	w11, w10, #42
	strb	w11, [x9, #2]
.LBB0_94:                               //   in Loop: Header=BB0_74 Depth=2
	cmhs	v26.2d, v17.2d, v23.2d
	xtn2	v27.4s, v26.2d
	xtn	v27.4h, v27.4s
	xtn	v27.8b, v27.8h
	umov	w11, v27.b[2]
	tbz	w11, #0, .LBB0_96
// %bb.95:                              //   in Loop: Header=BB0_74 Depth=2
	sub	w11, w10, #35
	strb	w11, [x9, #3]
.LBB0_96:                               //   in Loop: Header=BB0_74 Depth=2
	xtn2	v26.4s, v26.2d
	xtn	v26.4h, v26.4s
	xtn	v26.8b, v26.8h
	umov	w11, v26.b[3]
	tbz	w11, #0, .LBB0_98
// %bb.97:                              //   in Loop: Header=BB0_74 Depth=2
	sub	w11, w10, #28
	strb	w11, [x9, #4]
.LBB0_98:                               //   in Loop: Header=BB0_74 Depth=2
	cmhs	v26.2d, v17.2d, v24.2d
	xtn	v26.2s, v26.2d
	xtn2	v27.8h, v26.4s
	xtn	v27.8b, v27.8h
	umov	w11, v27.b[4]
	tbz	w11, #0, .LBB0_100
// %bb.99:                              //   in Loop: Header=BB0_74 Depth=2
	sub	w11, w10, #21
	strb	w11, [x9, #5]
.LBB0_100:                              //   in Loop: Header=BB0_74 Depth=2
	xtn2	v26.8h, v26.4s
	xtn	v26.8b, v26.8h
	umov	w11, v26.b[5]
	tbz	w11, #0, .LBB0_102
// %bb.101:                             //   in Loop: Header=BB0_74 Depth=2
	sub	w11, w10, #14
	strb	w11, [x9, #6]
.LBB0_102:                              //   in Loop: Header=BB0_74 Depth=2
	cmhs	v26.2d, v17.2d, v25.2d
	xtn2	v27.4s, v26.2d
	xtn2	v27.8h, v27.4s
	xtn	v27.8b, v27.8h
	umov	w11, v27.b[6]
	tbz	w11, #0, .LBB0_104
// %bb.103:                             //   in Loop: Header=BB0_74 Depth=2
	sub	w11, w10, #7
	strb	w11, [x9, #7]
.LBB0_104:                              //   in Loop: Header=BB0_74 Depth=2
	xtn2	v26.4s, v26.2d
	xtn2	v26.8h, v26.4s
	xtn	v26.8b, v26.8h
	umov	w11, v26.b[7]
	tbz	w11, #0, .LBB0_106
// %bb.105:                             //   in Loop: Header=BB0_74 Depth=2
	strb	w10, [x9, #8]
.LBB0_106:                              //   in Loop: Header=BB0_74 Depth=2
	add	v20.2d, v20.2d, v5.2d
	add	v19.2d, v19.2d, v5.2d
	subs	x27, x27, #16
	add	v18.2d, v18.2d, v5.2d
	add	v21.2d, v21.2d, v5.2d
	add	x10, x10, #112
	add	v22.2d, v22.2d, v5.2d
	add	v23.2d, v23.2d, v5.2d
	add	x9, x9, #16
	add	v24.2d, v24.2d, v5.2d
	add	v25.2d, v25.2d, v5.2d
	b.ne	.LBB0_74
// %bb.107:                             //   in Loop: Header=BB0_65 Depth=1
	mov	w9, wzr
.LBB0_108:                              //   Parent Loop BB0_65 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldrb	w10, [x8], #1
	subs	x26, x26, #1
	sub	w10, w10, w9
	add	w9, w10, w9, lsl #5
	b.ne	.LBB0_108
// %bb.109:                             //   in Loop: Header=BB0_65 Depth=1
	add	x5, x5, #1
	add	w17, w9, w17
	add	x20, x20, #1
	cmp	x5, #400
	add	w7, w7, #37
	add	w4, w4, #37
	b.ne	.LBB0_65
// %bb.110:
	mov	x0, #-3689348814741910324       // =0xcccccccccccccccc
	mov	w9, #10                         // =0xa
	mov	x10, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x0, #52429
	sub	x1, x29, #32
	mov	x11, #4294967296                // =0x100000000
	sturb	w9, [x29, #-9]
.LBB0_111:                              // =>This Inner Loop Header: Depth=1
	umulh	x12, x17, x0
	cmp	x17, #10
	add	x11, x11, x10
	lsr	x12, x12, #3
	msub	w2, w12, w9, w17
	orr	w17, w2, #0x30
	strb	w17, [x1, x8]
	sub	x8, x8, #1
	mov	x17, x12
	b.hs	.LBB0_111
// %bb.112:
	sub	x9, x29, #32
	ldr	q0, [x14, :lo12:.LCPI0_1]
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x11, #32
	adrp	x9, .LCPI0_4
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	str	q0, [sp, #112]                  // 16-byte Folded Spill
	ldr	q0, [x15, :lo12:.LCPI0_2]
	mov	w8, #4                          // =0x4
	dup	v20.2d, x8
	mov	w8, #16                         // =0x10
	mov	w24, #100                       // =0x64
	str	q0, [sp, #96]                   // 16-byte Folded Spill
	ldr	q0, [x16, :lo12:.LCPI0_3]
	dup	v22.2d, x8
	adrp	x8, .LCPI0_5
	mov	w27, #1000                      // =0x3e8
	dup	v19.2d, x24
	str	q0, [sp, #80]                   // 16-byte Folded Spill
	ldr	q0, [x9, :lo12:.LCPI0_4]
	dup	v21.2d, x27
	ldr	q17, [x18, :lo12:.LCPI0_7]
	ldr	q18, [x3, :lo12:.LCPI0_8]
	mov	x20, #-3689348814741910324      // =0xcccccccccccccccc
	str	q0, [sp, #64]                   // 16-byte Folded Spill
	ldr	q0, [x8, :lo12:.LCPI0_5]
	mov	x21, xzr
	mov	w23, wzr
	mov	w22, #105                       // =0x69
	mov	w28, #10                        // =0xa
	str	q0, [sp, #16]                   // 16-byte Folded Spill
	ldr	q0, [x13, :lo12:.LCPI0_6]
	movk	x20, #52429
	sub	x25, x29, #96
	mov	x26, #4294967296                // =0x100000000
	stp	q18, q17, [x29, #-128]          // 32-byte Folded Spill
	str	q0, [sp]                        // 16-byte Folded Spill
	stp	q22, q21, [sp, #32]             // 32-byte Folded Spill
	stp	q20, q19, [sp, #128]            // 32-byte Folded Spill
.LBB0_113:                              // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_114 Depth 2
                                        //     Child Loop BB0_116 Depth 2
                                        //     Child Loop BB0_118 Depth 2
                                        //     Child Loop BB0_128 Depth 2
                                        //     Child Loop BB0_162 Depth 2
                                        //     Child Loop BB0_164 Depth 2
	mov	w2, #34464                      // =0x86a0
	mov	w0, #222                        // =0xde
	mov	x1, xzr
	movk	w2, #1, lsl #16
	mov	w3, #3                          // =0x3
	mov	w4, #33                         // =0x21
	mov	x5, #-1                         // =0xffffffffffffffff
	bl	sys6
	mov	x9, xzr
	mov	w8, wzr
.LBB0_114:                              //   Parent Loop BB0_113 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldrb	w10, [x0, x9]
	add	x9, x9, #1
	cmp	x9, #100
	sub	w10, w10, w8
	add	w8, w10, w8, lsl #5
	b.ne	.LBB0_114
// %bb.115:                             //   in Loop: Header=BB0_113 Depth=1
	mov	w11, #33464                     // =0x82b8
	ldp	q18, q17, [x29, #-128]          // 32-byte Folded Reload
	movk	w11, #1, lsl #16
	mov	x10, xzr
	mov	w9, wzr
	add	x11, x0, x11
.LBB0_116:                              //   Parent Loop BB0_113 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldrb	w12, [x11, x10]
	add	x10, x10, #1
	cmp	x10, #1000
	sub	w12, w12, w9
	add	w9, w12, w9, lsl #5
	b.ne	.LBB0_116
// %bb.117:                             //   in Loop: Header=BB0_113 Depth=1
	mov	v0.16b, v18.16b
	mov	v1.16b, v17.16b
	mov	x10, xzr
	ldp	q20, q19, [sp, #128]            // 32-byte Folded Reload
	add	x11, x0, #1
	ldp	q22, q21, [sp, #32]             // 32-byte Folded Reload
.LBB0_118:                              //   Parent Loop BB0_113 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	cmhi	v2.2d, v19.2d, v0.2d
	xtn	v2.2s, v2.2d
	xtn	v2.4h, v2.4s
	umov	w12, v2.h[0]
	tbz	w12, #0, .LBB0_120
// %bb.119:                             //   in Loop: Header=BB0_118 Depth=2
	add	w12, w21, w10
	sturb	w12, [x11, #-1]
.LBB0_120:                              //   in Loop: Header=BB0_118 Depth=2
	dup	v2.2d, x24
	cmhi	v2.2d, v2.2d, v0.2d
	xtn	v2.2s, v2.2d
	xtn	v2.4h, v2.4s
	umov	w12, v2.h[1]
	tbz	w12, #0, .LBB0_122
// %bb.121:                             //   in Loop: Header=BB0_118 Depth=2
	add	w12, w21, w10
	add	w12, w12, #7
	strb	w12, [x11]
.LBB0_122:                              //   in Loop: Header=BB0_118 Depth=2
	dup	v2.2d, x24
	cmhi	v2.2d, v2.2d, v1.2d
	xtn2	v2.4s, v2.2d
	xtn	v2.4h, v2.4s
	umov	w12, v2.h[2]
	tbz	w12, #0, .LBB0_124
// %bb.123:                             //   in Loop: Header=BB0_118 Depth=2
	add	w12, w21, w10
	add	w12, w12, #14
	strb	w12, [x11, #1]
.LBB0_124:                              //   in Loop: Header=BB0_118 Depth=2
	dup	v2.2d, x24
	cmhi	v2.2d, v2.2d, v1.2d
	xtn2	v2.4s, v2.2d
	xtn	v2.4h, v2.4s
	umov	w12, v2.h[3]
	tbz	w12, #0, .LBB0_126
// %bb.125:                             //   in Loop: Header=BB0_118 Depth=2
	add	w12, w21, w10
	add	w12, w12, #21
	strb	w12, [x11, #2]
.LBB0_126:                              //   in Loop: Header=BB0_118 Depth=2
	add	v1.2d, v1.2d, v20.2d
	add	v0.2d, v0.2d, v20.2d
	add	x10, x10, #28
	cmp	x10, #700
	add	x11, x11, #4
	b.ne	.LBB0_118
// %bb.127:                             //   in Loop: Header=BB0_113 Depth=1
	mov	w11, #33471                     // =0x82bf
	mov	v0.16b, v18.16b
	mov	v1.16b, v17.16b
	ldp	q2, q3, [sp]                    // 32-byte Folded Reload
	movk	w11, #1, lsl #16
	ldp	q4, q5, [sp, #64]               // 32-byte Folded Reload
	mov	x10, xzr
	ldp	q6, q7, [sp, #96]               // 32-byte Folded Reload
	add	x11, x0, x11
	mov	x12, x22
.LBB0_128:                              //   Parent Loop BB0_113 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	cmhi	v16.2d, v21.2d, v0.2d
	xtn	v16.2s, v16.2d
	xtn	v16.4h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w13, v16.b[0]
	tbz	w13, #0, .LBB0_130
// %bb.129:                             //   in Loop: Header=BB0_128 Depth=2
	sub	w13, w12, #105
	add	x14, x11, x10
	sturb	w13, [x14, #-7]
.LBB0_130:                              //   in Loop: Header=BB0_128 Depth=2
	dup	v16.2d, x27
	cmhi	v16.2d, v16.2d, v0.2d
	xtn	v16.2s, v16.2d
	xtn	v16.4h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w13, v16.b[1]
	tbz	w13, #0, .LBB0_132
// %bb.131:                             //   in Loop: Header=BB0_128 Depth=2
	sub	w13, w12, #98
	add	x14, x11, x10
	sturb	w13, [x14, #-6]
.LBB0_132:                              //   in Loop: Header=BB0_128 Depth=2
	dup	v16.2d, x27
	cmhi	v16.2d, v16.2d, v1.2d
	xtn2	v16.4s, v16.2d
	xtn	v16.4h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w13, v16.b[2]
	tbz	w13, #0, .LBB0_134
// %bb.133:                             //   in Loop: Header=BB0_128 Depth=2
	sub	w13, w12, #91
	add	x14, x11, x10
	sturb	w13, [x14, #-5]
.LBB0_134:                              //   in Loop: Header=BB0_128 Depth=2
	dup	v16.2d, x27
	cmhi	v16.2d, v16.2d, v1.2d
	xtn2	v16.4s, v16.2d
	xtn	v16.4h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w13, v16.b[3]
	tbz	w13, #0, .LBB0_136
// %bb.135:                             //   in Loop: Header=BB0_128 Depth=2
	sub	w13, w12, #84
	add	x14, x11, x10
	sturb	w13, [x14, #-4]
.LBB0_136:                              //   in Loop: Header=BB0_128 Depth=2
	dup	v16.2d, x27
	cmhi	v16.2d, v16.2d, v2.2d
	xtn	v16.2s, v16.2d
	xtn2	v16.8h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w13, v16.b[4]
	tbz	w13, #0, .LBB0_138
// %bb.137:                             //   in Loop: Header=BB0_128 Depth=2
	sub	w13, w12, #77
	add	x14, x11, x10
	sturb	w13, [x14, #-3]
.LBB0_138:                              //   in Loop: Header=BB0_128 Depth=2
	dup	v16.2d, x27
	cmhi	v16.2d, v16.2d, v2.2d
	xtn	v16.2s, v16.2d
	xtn2	v16.8h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w13, v16.b[5]
	tbz	w13, #0, .LBB0_140
// %bb.139:                             //   in Loop: Header=BB0_128 Depth=2
	sub	w13, w12, #70
	add	x14, x11, x10
	sturb	w13, [x14, #-2]
.LBB0_140:                              //   in Loop: Header=BB0_128 Depth=2
	dup	v16.2d, x27
	cmhi	v16.2d, v16.2d, v3.2d
	xtn2	v16.4s, v16.2d
	xtn2	v16.8h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w13, v16.b[6]
	tbz	w13, #0, .LBB0_142
// %bb.141:                             //   in Loop: Header=BB0_128 Depth=2
	sub	w13, w12, #63
	add	x14, x11, x10
	sturb	w13, [x14, #-1]
.LBB0_142:                              //   in Loop: Header=BB0_128 Depth=2
	dup	v16.2d, x27
	cmhi	v16.2d, v16.2d, v3.2d
	xtn2	v16.4s, v16.2d
	xtn2	v16.8h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w13, v16.b[7]
	tbz	w13, #0, .LBB0_144
// %bb.143:                             //   in Loop: Header=BB0_128 Depth=2
	sub	w13, w12, #56
	strb	w13, [x11, x10]
.LBB0_144:                              //   in Loop: Header=BB0_128 Depth=2
	dup	v16.2d, x27
	cmhi	v16.2d, v16.2d, v4.2d
	xtn	v16.2s, v16.2d
	xtn	v16.4h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w13, v16.b[0]
	tbz	w13, #0, .LBB0_146
// %bb.145:                             //   in Loop: Header=BB0_128 Depth=2
	sub	w13, w12, #49
	add	x14, x11, x10
	strb	w13, [x14, #1]
.LBB0_146:                              //   in Loop: Header=BB0_128 Depth=2
	dup	v16.2d, x27
	cmhi	v16.2d, v16.2d, v4.2d
	xtn	v16.2s, v16.2d
	xtn	v16.4h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w13, v16.b[1]
	tbz	w13, #0, .LBB0_148
// %bb.147:                             //   in Loop: Header=BB0_128 Depth=2
	sub	w13, w12, #42
	add	x14, x11, x10
	strb	w13, [x14, #2]
.LBB0_148:                              //   in Loop: Header=BB0_128 Depth=2
	dup	v16.2d, x27
	cmhi	v16.2d, v16.2d, v5.2d
	xtn2	v16.4s, v16.2d
	xtn	v16.4h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w13, v16.b[2]
	tbz	w13, #0, .LBB0_150
// %bb.149:                             //   in Loop: Header=BB0_128 Depth=2
	sub	w13, w12, #35
	add	x14, x11, x10
	strb	w13, [x14, #3]
.LBB0_150:                              //   in Loop: Header=BB0_128 Depth=2
	dup	v16.2d, x27
	cmhi	v16.2d, v16.2d, v5.2d
	xtn2	v16.4s, v16.2d
	xtn	v16.4h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w13, v16.b[3]
	tbz	w13, #0, .LBB0_152
// %bb.151:                             //   in Loop: Header=BB0_128 Depth=2
	sub	w13, w12, #28
	add	x14, x11, x10
	strb	w13, [x14, #4]
.LBB0_152:                              //   in Loop: Header=BB0_128 Depth=2
	dup	v16.2d, x27
	cmhi	v16.2d, v16.2d, v6.2d
	xtn	v16.2s, v16.2d
	xtn2	v16.8h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w13, v16.b[4]
	tbz	w13, #0, .LBB0_154
// %bb.153:                             //   in Loop: Header=BB0_128 Depth=2
	sub	w13, w12, #21
	add	x14, x11, x10
	strb	w13, [x14, #5]
.LBB0_154:                              //   in Loop: Header=BB0_128 Depth=2
	dup	v16.2d, x27
	cmhi	v16.2d, v16.2d, v6.2d
	xtn	v16.2s, v16.2d
	xtn2	v16.8h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w13, v16.b[5]
	tbz	w13, #0, .LBB0_156
// %bb.155:                             //   in Loop: Header=BB0_128 Depth=2
	sub	w13, w12, #14
	add	x14, x11, x10
	strb	w13, [x14, #6]
.LBB0_156:                              //   in Loop: Header=BB0_128 Depth=2
	dup	v16.2d, x27
	cmhi	v16.2d, v16.2d, v7.2d
	xtn2	v16.4s, v16.2d
	xtn2	v16.8h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w13, v16.b[6]
	tbz	w13, #0, .LBB0_158
// %bb.157:                             //   in Loop: Header=BB0_128 Depth=2
	sub	w13, w12, #7
	add	x14, x11, x10
	strb	w13, [x14, #7]
.LBB0_158:                              //   in Loop: Header=BB0_128 Depth=2
	dup	v16.2d, x27
	cmhi	v16.2d, v16.2d, v7.2d
	xtn2	v16.4s, v16.2d
	xtn2	v16.8h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w13, v16.b[7]
	tbz	w13, #0, .LBB0_160
// %bb.159:                             //   in Loop: Header=BB0_128 Depth=2
	add	x13, x11, x10
	strb	w12, [x13, #8]
.LBB0_160:                              //   in Loop: Header=BB0_128 Depth=2
	add	v2.2d, v2.2d, v22.2d
	add	v1.2d, v1.2d, v22.2d
	add	x10, x10, #16
	add	v0.2d, v0.2d, v22.2d
	add	v3.2d, v3.2d, v22.2d
	cmp	x10, #1008
	add	v4.2d, v4.2d, v22.2d
	add	v5.2d, v5.2d, v22.2d
	add	x12, x12, #112
	add	v6.2d, v6.2d, v22.2d
	add	v7.2d, v7.2d, v22.2d
	b.ne	.LBB0_128
// %bb.161:                             //   in Loop: Header=BB0_113 Depth=1
	mov	w12, #34464                     // =0x86a0
	mov	w10, wzr
	mov	x11, x0
	movk	w12, #1, lsl #16
.LBB0_162:                              //   Parent Loop BB0_113 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldrb	w13, [x11], #1
	subs	x12, x12, #1
	sub	w13, w13, w10
	add	w10, w13, w10, lsl #5
	b.ne	.LBB0_162
// %bb.163:                             //   in Loop: Header=BB0_113 Depth=1
	add	w8, w8, w23
	mov	w1, #34464                      // =0x86a0
	mov	x2, xzr
	add	w9, w8, w9
	mov	w8, #215                        // =0xd7
	movk	w1, #1, lsl #16
	//APP
	svc	#0
	//NO_APP
	mov	x8, #4294967296                 // =0x100000000
	mov	w11, #22                        // =0x16
	sturb	w28, [x29, #-73]
.LBB0_164:                              //   Parent Loop BB0_113 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	umulh	x12, x0, x20
	cmp	x0, #9
	add	x8, x8, x26
	lsr	x12, x12, #3
	msub	w13, w12, w28, w0
	mov	x0, x12
	orr	w13, w13, #0x30
	strb	w13, [x25, x11]
	sub	x11, x11, #1
	b.hi	.LBB0_164
// %bb.165:                             //   in Loop: Header=BB0_113 Depth=1
	asr	x2, x8, #32
	add	x8, x25, x11
	mov	w0, #1                          // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	add	x21, x21, #1
	add	w23, w9, w10
	add	x22, x22, #1
	cmp	x21, #40
	b.ne	.LBB0_113
// %bb.166:
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w9, #10                         // =0xa
	mov	x10, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x12, #52429
	sub	x13, x29, #96
	mov	x11, #4294967296                // =0x100000000
	sturb	w9, [x29, #-73]
.LBB0_167:                              // =>This Inner Loop Header: Depth=1
	umulh	x14, x23, x12
	cmp	x23, #9
	add	x11, x11, x10
	lsr	x14, x14, #3
	msub	w15, w14, w9, w23
	mov	x23, x14
	orr	w15, w15, #0x30
	strb	w15, [x13, x8]
	sub	x8, x8, #1
	b.hi	.LBB0_167
// %bb.168:
	sub	x9, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x9, x8
	mov	w3, #3                          // =0x3
	mov	w4, #34                         // =0x22
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w0, #222                        // =0xde
	mov	x1, xzr
	mov	w2, #8192                       // =0x2000
	mov	x5, #-1                         // =0xffffffffffffffff
	bl	sys6
	movi	v0.16b, #7
	movi	v1.16b, #16
	adrp	x8, .LCPI0_0
	ldr	q2, [x8, :lo12:.LCPI0_0]
	mov	x1, x0
	mov	x8, xzr
.LBB0_169:                              // =>This Inner Loop Header: Depth=1
	movi	v3.16b, #9
	mla	v3.16b, v2.16b, v0.16b
	add	v2.16b, v2.16b, v1.16b
	str	q3, [x1, x8]
	add	x8, x8, #16
	cmp	x8, #2, lsl #12                 // =8192
	b.ne	.LBB0_169
// %bb.170:
	mov	x8, xzr
	mov	w22, wzr
.LBB0_171:                              // =>This Inner Loop Header: Depth=1
	ldrb	w9, [x1, x8]
	add	x8, x8, #1
	cmp	x8, #2, lsl #12                 // =8192
	sub	w9, w9, w22
	add	w22, w9, w22, lsl #5
	b.ne	.LBB0_171
// %bb.172:
	mov	w3, #16384                      // =0x4000
	mov	w21, #16384                     // =0x4000
	mov	w0, #216                        // =0xd8
	mov	w2, #8192                       // =0x2000
	movk	w3, #1, lsl #16
	mov	w4, #1                          // =0x1
	mov	x5, xzr
	movk	w21, #1, lsl #16
	bl	sys6
	mov	x20, x0
	mov	x9, xzr
	mov	w8, wzr
.LBB0_173:                              // =>This Inner Loop Header: Depth=1
	ldrb	w10, [x20, x9]
	add	x9, x9, #1
	cmp	x9, #2, lsl #12                 // =8192
	sub	w10, w10, w8
	add	w8, w10, w8, lsl #5
	b.ne	.LBB0_173
// %bb.174:
	cmp	w8, w22
	mov	w10, #10                        // =0xa
	mov	w0, #1                          // =0x1
	cset	w8, eq
	sturb	w10, [x29, #-73]
	sub	x10, x29, #96
	orr	w8, w8, #0x30
	add	x1, x10, #22
	mov	w2, #2                          // =0x2
	sturb	w8, [x29, #-74]
	mov	w8, #64                         // =0x40
	mov	w9, wzr
	//APP
	svc	#0
	//NO_APP
	mov	w8, #8192                       // =0x2000
.LBB0_175:                              // =>This Inner Loop Header: Depth=1
	ldrb	w10, [x20, x8]
	add	x8, x8, #1
	cmp	x8, x21
	sub	w10, w10, w9
	add	w9, w10, w9, lsl #5
	b.ne	.LBB0_175
// %bb.176:
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w10, #10                        // =0xa
	mov	x11, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x13, #52429
	sub	x14, x29, #96
	mov	x12, #4294967296                // =0x100000000
	sturb	w10, [x29, #-73]
.LBB0_177:                              // =>This Inner Loop Header: Depth=1
	umulh	x15, x9, x13
	cmp	x9, #9
	add	x12, x12, x11
	lsr	x15, x15, #3
	msub	w16, w15, w10, w9
	orr	w9, w16, #0x30
	strb	w9, [x14, x8]
	sub	x8, x8, #1
	mov	x9, x15
	b.hi	.LBB0_177
// %bb.178:
	sub	x21, x29, #96
	asr	x2, x12, #32
	mov	w0, #1                          // =0x1
	add	x8, x21, x8
	mov	w3, #4096                       // =0x1000
	mov	x4, xzr
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w2, #16384                      // =0x4000
	mov	w0, #216                        // =0xd8
	mov	x1, x20
	movk	w2, #1, lsl #16
	mov	x5, xzr
	bl	sys6
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w8, #10                         // =0xa
	mov	x10, #4294967296                // =0x100000000
	sub	x13, x0, x20
	mov	w9, #22                         // =0x16
	movk	x12, #52429
	mov	x11, #4294967296                // =0x100000000
	sturb	w8, [x29, #-73]
.LBB0_179:                              // =>This Inner Loop Header: Depth=1
	umulh	x14, x13, x12
	cmp	x13, #9
	add	x11, x11, x10
	lsr	x14, x14, #3
	msub	w15, w14, w8, w13
	orr	w13, w15, #0x30
	strb	w13, [x21, x9]
	sub	x9, x9, #1
	mov	x13, x14
	b.hi	.LBB0_179
// %bb.180:
	sub	x8, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x8, x9
	mov	x10, xzr
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w8, wzr
.LBB0_181:                              // =>This Inner Loop Header: Depth=1
	ldrb	w9, [x20, x10]
	add	x10, x10, #1
	cmp	x10, #1, lsl #12                // =4096
	sub	w9, w9, w8
	add	w8, w9, w8, lsl #5
	b.ne	.LBB0_181
// %bb.182:
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w10, #10                        // =0xa
	mov	x11, #4294967296                // =0x100000000
	mov	w9, #22                         // =0x16
	movk	x13, #52429
	sub	x14, x29, #96
	mov	x12, #4294967296                // =0x100000000
	sturb	w10, [x29, #-73]
.LBB0_183:                              // =>This Inner Loop Header: Depth=1
	umulh	x15, x8, x13
	cmp	x8, #9
	add	x12, x12, x11
	lsr	x15, x15, #3
	msub	w16, w15, w10, w8
	orr	w8, w16, #0x30
	strb	w8, [x14, x9]
	sub	x9, x9, #1
	mov	x8, x15
	b.hi	.LBB0_183
// %bb.184:
	sub	x8, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x8, x9
	mov	x10, xzr
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w8, wzr
.LBB0_185:                              // =>This Inner Loop Header: Depth=1
	ldrb	w9, [x19, x10]
	add	x10, x10, #1
	cmp	x10, #3, lsl #12                // =12288
	sub	w9, w9, w8
	add	w8, w9, w8, lsl #5
	b.ne	.LBB0_185
// %bb.186:
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w10, #10                        // =0xa
	mov	x11, #4294967296                // =0x100000000
	mov	w9, #22                         // =0x16
	movk	x13, #52429
	sub	x14, x29, #96
	mov	x12, #4294967296                // =0x100000000
	sturb	w10, [x29, #-73]
.LBB0_187:                              // =>This Inner Loop Header: Depth=1
	umulh	x15, x8, x13
	cmp	x8, #9
	add	x12, x12, x11
	lsr	x15, x15, #3
	msub	w16, w15, w10, w8
	orr	w8, w16, #0x30
	strb	w8, [x14, x9]
	sub	x9, x9, #1
	mov	x8, x15
	b.hi	.LBB0_187
// %bb.188:
	sub	x8, x29, #96
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x8, x9
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldp	x20, x19, [sp, #368]            // 16-byte Folded Reload
	mov	w0, wzr
	ldp	x22, x21, [sp, #352]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #336]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #320]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #304]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #288]            // 16-byte Folded Reload
	add	sp, sp, #384
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.p2align	2                               // -- Begin function sys6
	.type	sys6,@function
sys6:                                   // @sys6
// %bb.0:
	mov	x9, x1
	mov	x8, x0
	mov	x1, x2
	mov	x0, x9
	mov	x2, x3
	mov	x3, x4
	mov	x4, x5
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	ret
.Lfunc_end1:
	.size	sys6, .Lfunc_end1-sys6
                                        // -- End function
	.type	unused,@object                  // @unused
	.local	unused
	.comm	unused,8,8
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

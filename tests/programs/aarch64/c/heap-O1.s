	.text
	.file	"heap.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #176
	mov	w0, #222                        // =0xde
	mov	x1, xzr
	mov	w2, #12288                      // =0x3000
	mov	w3, #3                          // =0x3
	mov	w4, #34                         // =0x22
	mov	x5, #-1                         // =0xffffffffffffffff
	stp	x29, x30, [sp, #96]             // 16-byte Folded Spill
	add	x29, sp, #96
	stp	x26, x25, [sp, #112]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #128]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #144]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #160]            // 16-byte Folded Spill
	bl	sys6
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x19, x0
	mov	w9, #10                         // =0xa
	mov	x10, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	and	x14, x0, #0xfff
	movk	x12, #52429
	mov	x13, sp
	mov	x11, #4294967296                // =0x100000000
	strb	w9, [sp, #23]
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
	mov	x10, sp
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x10, x8
	mov	x9, xzr
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w8, wzr
.LBB0_3:                                // =>This Inner Loop Header: Depth=1
	ldrb	w10, [x19, x9]
	add	x9, x9, #1
	cmp	x9, #3, lsl #12                 // =12288
	sub	w10, w10, w8
	add	w8, w10, w8, lsl #5
	b.ne	.LBB0_3
// %bb.4:
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w10, #10                        // =0xa
	mov	x11, #4294967296                // =0x100000000
	mov	w9, #22                         // =0x16
	movk	x13, #52429
	mov	x14, sp
	mov	x12, #4294967296                // =0x100000000
	strb	w10, [sp, #23]
.LBB0_5:                                // =>This Inner Loop Header: Depth=1
	umulh	x15, x8, x13
	cmp	x8, #9
	add	x12, x12, x11
	lsr	x15, x15, #3
	msub	w16, w15, w10, w8
	orr	w8, w16, #0x30
	strb	w8, [x14, x9]
	sub	x9, x9, #1
	mov	x8, x15
	b.hi	.LBB0_5
// %bb.6:
	mov	x8, sp
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x8, x9
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, xzr
.LBB0_7:                                // =>This Inner Loop Header: Depth=1
	lsl	w9, w8, #3
	sub	w9, w9, w8
	add	w9, w9, #1
	strb	w9, [x19, x8]
	add	x8, x8, #1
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
	mov	x13, sp
	mov	x11, #4294967296                // =0x100000000
	strb	w9, [sp, #23]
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
	mov	x20, sp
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
	strb	w8, [sp, #23]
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
	mov	x8, sp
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
	mov	x14, sp
	mov	x12, #4294967296                // =0x100000000
	strb	w10, [sp, #23]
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
	mov	x20, sp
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
	strb	w8, [sp, #23]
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
	mov	x20, sp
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
	strb	w8, [sp, #23]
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
	mov	x20, sp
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
	strb	w8, [sp, #23]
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
	mov	x20, sp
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
	strb	w8, [sp, #23]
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
	mov	x20, sp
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
	strb	w8, [sp, #23]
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
	mov	x9, sp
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
	strb	w10, [sp, #23]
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
	mov	x9, sp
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
	strb	w10, [sp, #23]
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
	mov	x9, sp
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
	strb	w10, [sp, #23]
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
	mov	x9, sp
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
	strb	w10, [sp, #23]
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
	mov	x10, sp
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
	strb	w11, [sp, #23]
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
	mov	x10, sp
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
	strb	w11, [sp, #23]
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
	mov	x11, sp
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
	mov	x15, sp
	mov	x13, #4294967296                // =0x100000000
	strb	w11, [sp, #23]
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
	mov	x11, sp
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x11, x8
	mov	x10, xzr
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w8, #10000                      // =0x2710
.LBB0_43:                               // =>This Inner Loop Header: Depth=1
	lsl	w11, w10, #3
	sub	w11, w11, w10
	add	w11, w11, #3
	strb	w11, [x9, x10]
	add	x10, x10, #1
	cmp	x10, x8
	b.ne	.LBB0_43
// %bb.44:
	mov	w8, wzr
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
	mov	x15, sp
	mov	x13, #4294967296                // =0x100000000
	strb	w10, [sp, #23]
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
	mov	x10, sp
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
	strb	w11, [sp, #23]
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
	mov	x10, sp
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
	strb	w11, [sp, #23]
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
	mov	x11, sp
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
	mov	x15, sp
	mov	x13, #4294967296                // =0x100000000
	strb	w11, [sp, #23]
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
	mov	x11, sp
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
	mov	x15, sp
	mov	x13, #4294967296                // =0x100000000
	strb	w11, [sp, #23]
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
	mov	x10, sp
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
	strb	w11, [sp, #23]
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
	mov	x10, sp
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
	strb	w11, [sp, #23]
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
	movi	v0.2d, #0000000000000000
	mov	x14, sp
	mov	w0, #1                          // =0x1
	add	x8, x14, x8
	asr	x2, x9, #32
	mov	w16, #19923                     // =0x4dd3
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w12, wzr
	mov	x13, xzr
	mov	w11, wzr
	mov	w15, #40                        // =0x28
	movk	w16, #4194, lsl #16
	mov	w17, #500                       // =0x1f4
	mov	w18, #37                        // =0x25
	adrp	x3, unused
	add	x3, x3, :lo12:unused
	adrp	x4, unused
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
.LBB0_65:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_68 Depth 2
                                        //     Child Loop BB0_75 Depth 2
                                        //     Child Loop BB0_77 Depth 2
	add	w8, w13, w13, lsl #2
	and	x6, x8, #0x7
	ldr	x8, [x14, x6, lsl #3]
	cbz	x8, .LBB0_67
// %bb.66:                              //   in Loop: Header=BB0_65 Depth=1
	ldr	x9, [x4, :lo12:unused]
	str	x9, [x8, #-16]!
	str	x8, [x4, :lo12:unused]
.LBB0_67:                               //   in Loop: Header=BB0_65 Depth=1
	mul	w8, w13, w18
	umull	x10, w12, w16
	umull	x9, w8, w16
	lsr	x10, x10, #37
	lsr	x9, x9, #37
	msub	w7, w10, w17, w15
	msub	w8, w9, w17, w8
	mov	x9, x3
	mov	x5, x7
	add	w8, w8, #40
	add	w8, w8, #15
	and	x20, x8, #0x7f0
.LBB0_68:                               //   Parent Loop BB0_65 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	mov	x10, x9
	ldr	x9, [x9]
                                        // implicit-def: $x8
	cbz	x9, .LBB0_71
// %bb.69:                              //   in Loop: Header=BB0_68 Depth=2
	ldr	x8, [x9, #8]
	cmp	x8, x20
	b.lt	.LBB0_68
// %bb.70:                              //   in Loop: Header=BB0_65 Depth=1
	mov	x8, x9
	ldr	x0, [x8], #16
	str	x0, [x10]
.LBB0_71:                               //   in Loop: Header=BB0_65 Depth=1
	cbnz	x9, .LBB0_74
// %bb.72:                              //   in Loop: Header=BB0_65 Depth=1
	mov	x0, xzr
	mov	w8, #214                        // =0xd6
	mov	x1, xzr
	mov	x2, xzr
	//APP
	svc	#0
	//NO_APP
	add	x21, x0, #16
	add	x10, x21, x20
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
	b.ne	.LBB0_74
// %bb.73:                              //   in Loop: Header=BB0_65 Depth=1
	mov	x8, x21
	str	x20, [x9, #8]
.LBB0_74:                               //   in Loop: Header=BB0_65 Depth=1
	mov	x9, x13
	mov	x10, x8
	str	x8, [x14, x6, lsl #3]
.LBB0_75:                               //   Parent Loop BB0_65 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	subs	x7, x7, #1
	strb	w9, [x10], #1
	add	x9, x9, #7
	b.ne	.LBB0_75
// %bb.76:                              //   in Loop: Header=BB0_65 Depth=1
	mov	w9, wzr
.LBB0_77:                               //   Parent Loop BB0_65 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldrb	w10, [x8], #1
	subs	x5, x5, #1
	sub	w10, w10, w9
	add	w9, w10, w9, lsl #5
	b.ne	.LBB0_77
// %bb.78:                              //   in Loop: Header=BB0_65 Depth=1
	add	x13, x13, #1
	add	w11, w9, w11
	add	w15, w15, #37
	cmp	x13, #400
	add	w12, w12, #37
	b.ne	.LBB0_65
// %bb.79:
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w9, #10                         // =0xa
	mov	x10, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x13, #52429
	sub	x14, x29, #24
	mov	x12, #4294967296                // =0x100000000
	sturb	w9, [x29, #-1]
.LBB0_80:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x11, x13
	cmp	x11, #10
	add	x12, x12, x10
	lsr	x15, x15, #3
	msub	w16, w15, w9, w11
	orr	w11, w16, #0x30
	strb	w11, [x14, x8]
	sub	x8, x8, #1
	mov	x11, x15
	b.hs	.LBB0_80
// %bb.81:
	sub	x9, x29, #24
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x9, x8
	mov	w21, #33464                     // =0x82b8
	mov	x24, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x20, xzr
	mov	w22, wzr
	movk	w21, #1, lsl #16
	mov	w23, #10                        // =0xa
	movk	x24, #52429
	mov	x25, sp
	mov	x26, #4294967296                // =0x100000000
.LBB0_82:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_83 Depth 2
                                        //     Child Loop BB0_85 Depth 2
                                        //     Child Loop BB0_87 Depth 2
                                        //     Child Loop BB0_89 Depth 2
                                        //     Child Loop BB0_91 Depth 2
                                        //     Child Loop BB0_93 Depth 2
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
.LBB0_83:                               //   Parent Loop BB0_82 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldrb	w10, [x0, x9]
	add	x9, x9, #1
	cmp	x9, #100
	sub	w10, w10, w8
	add	w8, w10, w8, lsl #5
	b.ne	.LBB0_83
// %bb.84:                              //   in Loop: Header=BB0_82 Depth=1
	mov	x11, xzr
	mov	w9, wzr
	add	x10, x0, x21
.LBB0_85:                               //   Parent Loop BB0_82 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldrb	w12, [x10, x11]
	add	x11, x11, #1
	cmp	x11, #1000
	sub	w12, w12, w9
	add	w9, w12, w9, lsl #5
	b.ne	.LBB0_85
// %bb.86:                              //   in Loop: Header=BB0_82 Depth=1
	mov	x11, xzr
	mov	x12, x0
.LBB0_87:                               //   Parent Loop BB0_82 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	add	w13, w20, w11
	add	x11, x11, #7
	cmp	x11, #700
	strb	w13, [x12], #1
	b.ne	.LBB0_87
// %bb.88:                              //   in Loop: Header=BB0_82 Depth=1
	mov	x11, xzr
	mov	x12, x20
.LBB0_89:                               //   Parent Loop BB0_82 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	strb	w12, [x10, x11]
	add	x11, x11, #1
	add	x12, x12, #7
	cmp	x11, #1000
	b.ne	.LBB0_89
// %bb.90:                              //   in Loop: Header=BB0_82 Depth=1
	mov	w12, #34464                     // =0x86a0
	mov	w10, wzr
	mov	x11, x0
	movk	w12, #1, lsl #16
.LBB0_91:                               //   Parent Loop BB0_82 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	ldrb	w13, [x11], #1
	subs	x12, x12, #1
	sub	w13, w13, w10
	add	w10, w13, w10, lsl #5
	b.ne	.LBB0_91
// %bb.92:                              //   in Loop: Header=BB0_82 Depth=1
	add	w8, w8, w22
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
	strb	w23, [sp, #23]
.LBB0_93:                               //   Parent Loop BB0_82 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	umulh	x12, x0, x24
	cmp	x0, #9
	add	x8, x8, x26
	lsr	x12, x12, #3
	msub	w13, w12, w23, w0
	mov	x0, x12
	orr	w13, w13, #0x30
	strb	w13, [x25, x11]
	sub	x11, x11, #1
	b.hi	.LBB0_93
// %bb.94:                              //   in Loop: Header=BB0_82 Depth=1
	asr	x2, x8, #32
	add	x8, x25, x11
	mov	w0, #1                          // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	add	x20, x20, #1
	add	w22, w9, w10
	cmp	x20, #40
	b.ne	.LBB0_82
// %bb.95:
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w9, #10                         // =0xa
	mov	x10, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x12, #52429
	mov	x13, sp
	mov	x11, #4294967296                // =0x100000000
	strb	w9, [sp, #23]
.LBB0_96:                               // =>This Inner Loop Header: Depth=1
	umulh	x14, x22, x12
	cmp	x22, #9
	add	x11, x11, x10
	lsr	x14, x14, #3
	msub	w15, w14, w9, w22
	mov	x22, x14
	orr	w15, w15, #0x30
	strb	w15, [x13, x8]
	sub	x8, x8, #1
	b.hi	.LBB0_96
// %bb.97:
	mov	x9, sp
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
	mov	x1, x0
	mov	x8, xzr
.LBB0_98:                               // =>This Inner Loop Header: Depth=1
	lsl	w9, w8, #3
	sub	w9, w9, w8
	add	w9, w9, #9
	strb	w9, [x1, x8]
	add	x8, x8, #1
	cmp	x8, #2, lsl #12                 // =8192
	b.ne	.LBB0_98
// %bb.99:
	mov	x8, xzr
	mov	w22, wzr
.LBB0_100:                              // =>This Inner Loop Header: Depth=1
	ldrb	w9, [x1, x8]
	add	x8, x8, #1
	cmp	x8, #2, lsl #12                 // =8192
	sub	w9, w9, w22
	add	w22, w9, w22, lsl #5
	b.ne	.LBB0_100
// %bb.101:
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
.LBB0_102:                              // =>This Inner Loop Header: Depth=1
	ldrb	w10, [x20, x9]
	add	x9, x9, #1
	cmp	x9, #2, lsl #12                 // =8192
	sub	w10, w10, w8
	add	w8, w10, w8, lsl #5
	b.ne	.LBB0_102
// %bb.103:
	cmp	w8, w22
	mov	w8, #10                         // =0xa
	mov	w0, #1                          // =0x1
	cset	w10, eq
	strb	w8, [sp, #23]
	mov	w2, #2                          // =0x2
	orr	w8, w10, #0x30
	mov	x10, sp
	mov	w9, wzr
	strb	w8, [sp, #22]
	add	x1, x10, #22
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w8, #8192                       // =0x2000
.LBB0_104:                              // =>This Inner Loop Header: Depth=1
	ldrb	w10, [x20, x8]
	add	x8, x8, #1
	cmp	x8, x21
	sub	w10, w10, w9
	add	w9, w10, w9, lsl #5
	b.ne	.LBB0_104
// %bb.105:
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w10, #10                        // =0xa
	mov	x11, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x13, #52429
	mov	x14, sp
	mov	x12, #4294967296                // =0x100000000
	strb	w10, [sp, #23]
.LBB0_106:                              // =>This Inner Loop Header: Depth=1
	umulh	x15, x9, x13
	cmp	x9, #9
	add	x12, x12, x11
	lsr	x15, x15, #3
	msub	w16, w15, w10, w9
	orr	w9, w16, #0x30
	strb	w9, [x14, x8]
	sub	x8, x8, #1
	mov	x9, x15
	b.hi	.LBB0_106
// %bb.107:
	mov	x21, sp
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
	strb	w8, [sp, #23]
.LBB0_108:                              // =>This Inner Loop Header: Depth=1
	umulh	x14, x13, x12
	cmp	x13, #9
	add	x11, x11, x10
	lsr	x14, x14, #3
	msub	w15, w14, w8, w13
	orr	w13, w15, #0x30
	strb	w13, [x21, x9]
	sub	x9, x9, #1
	mov	x13, x14
	b.hi	.LBB0_108
// %bb.109:
	mov	x8, sp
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
.LBB0_110:                              // =>This Inner Loop Header: Depth=1
	ldrb	w9, [x20, x10]
	add	x10, x10, #1
	cmp	x10, #1, lsl #12                // =4096
	sub	w9, w9, w8
	add	w8, w9, w8, lsl #5
	b.ne	.LBB0_110
// %bb.111:
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w10, #10                        // =0xa
	mov	x11, #4294967296                // =0x100000000
	mov	w9, #22                         // =0x16
	movk	x13, #52429
	mov	x14, sp
	mov	x12, #4294967296                // =0x100000000
	strb	w10, [sp, #23]
.LBB0_112:                              // =>This Inner Loop Header: Depth=1
	umulh	x15, x8, x13
	cmp	x8, #9
	add	x12, x12, x11
	lsr	x15, x15, #3
	msub	w16, w15, w10, w8
	orr	w8, w16, #0x30
	strb	w8, [x14, x9]
	sub	x9, x9, #1
	mov	x8, x15
	b.hi	.LBB0_112
// %bb.113:
	mov	x8, sp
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
.LBB0_114:                              // =>This Inner Loop Header: Depth=1
	ldrb	w9, [x19, x10]
	add	x10, x10, #1
	cmp	x10, #3, lsl #12                // =12288
	sub	w9, w9, w8
	add	w8, w9, w8, lsl #5
	b.ne	.LBB0_114
// %bb.115:
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w10, #10                        // =0xa
	mov	x11, #4294967296                // =0x100000000
	mov	w9, #22                         // =0x16
	movk	x13, #52429
	mov	x14, sp
	mov	x12, #4294967296                // =0x100000000
	strb	w10, [sp, #23]
.LBB0_116:                              // =>This Inner Loop Header: Depth=1
	umulh	x15, x8, x13
	cmp	x8, #9
	add	x12, x12, x11
	lsr	x15, x15, #3
	msub	w16, w15, w10, w8
	orr	w8, w16, #0x30
	strb	w8, [x14, x9]
	sub	x9, x9, #1
	mov	x8, x15
	b.hi	.LBB0_116
// %bb.117:
	mov	x8, sp
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x8, x9
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldp	x20, x19, [sp, #160]            // 16-byte Folded Reload
	mov	w0, wzr
	ldp	x22, x21, [sp, #144]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #128]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #112]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #96]             // 16-byte Folded Reload
	add	sp, sp, #176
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

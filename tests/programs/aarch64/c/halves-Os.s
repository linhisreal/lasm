	.text
	.file	"halves.c"
	.globl	poly                            // -- Begin function poly
	.p2align	2
	.type	poly,@function
poly:                                   // @poly
// %bb.0:
	fmul	h3, h0, h0
	fdiv	h0, h0, h2
	fmul	h1, h3, h1
	fsub	h0, h1, h0
	fmov	h1, #1.50000000
	fadd	h0, h0, h1
	ret
.Lfunc_end0:
	.size	poly, .Lfunc_end0-poly
                                        // -- End function
	.globl	larger                          // -- Begin function larger
	.p2align	2
	.type	larger,@function
larger:                                 // @larger
// %bb.0:
	fcmp	h0, h1
	fcsel	h0, h0, h1, gt
	ret
.Lfunc_end1:
	.size	larger, .Lfunc_end1-larger
                                        // -- End function
	.globl	axpy                            // -- Begin function axpy
	.p2align	2
	.type	axpy,@function
axpy:                                   // @axpy
// %bb.0:
	cmp	w2, #1
	b.lt	.LBB2_3
// %bb.1:
	mov	w8, w2
.LBB2_2:                                // =>This Inner Loop Header: Depth=1
	ldr	h1, [x1], #2
	ldr	h2, [x0]
	subs	x8, x8, #1
	fmul	h1, h1, h0
	fadd	h1, h2, h1
	str	h1, [x0], #2
	b.ne	.LBB2_2
.LBB2_3:
	ret
.Lfunc_end2:
	.size	axpy, .Lfunc_end2-axpy
                                        // -- End function
	.globl	sum                             // -- Begin function sum
	.p2align	2
	.type	sum,@function
sum:                                    // @sum
// %bb.0:
	movi	d0, #0000000000000000
	cmp	w1, #1
	b.lt	.LBB3_3
// %bb.1:
	mov	w8, w1
.LBB3_2:                                // =>This Inner Loop Header: Depth=1
	ldr	h1, [x0], #2
	subs	x8, x8, #1
	fcvt	s1, h1
	fadd	s0, s0, s1
	b.ne	.LBB3_2
.LBB3_3:
	ret
.Lfunc_end3:
	.size	sum, .Lfunc_end3-sum
                                        // -- End function
	.globl	whole                           // -- Begin function whole
	.p2align	2
	.type	whole,@function
whole:                                  // @whole
// %bb.0:
	cmp	w2, #1
	b.lt	.LBB4_3
// %bb.1:
	mov	w8, w2
.LBB4_2:                                // =>This Inner Loop Header: Depth=1
	ldr	h0, [x1], #2
	subs	x8, x8, #1
	fcvtzs	w9, h0
	strh	w9, [x0], #2
	b.ne	.LBB4_2
.LBB4_3:
	ret
.Lfunc_end4:
	.size	whole, .Lfunc_end4-whole
                                        // -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function main
.LCPI5_0:
	.xword	6                               // 0x6
	.xword	7                               // 0x7
.LCPI5_1:
	.xword	4                               // 0x4
	.xword	5                               // 0x5
.LCPI5_2:
	.xword	2                               // 0x2
	.xword	3                               // 0x3
.LCPI5_3:
	.xword	0                               // 0x0
	.xword	1                               // 0x1
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #160
	mov	w10, #20077                     // =0x4e6d
	stp	x20, x19, [sp, #144]            // 16-byte Folded Spill
	mov	x8, xzr
	mov	w9, #12345                      // =0x3039
	movk	w10, #16838, lsl #16
	adrp	x20, main.table
	add	x20, x20, :lo12:main.table
	mov	w11, #49151                     // =0xbfff
	mov	w12, #1040187392                // =0x3e000000
	mov	w13, #12345                     // =0x3039
	stp	d11, d10, [sp, #32]             // 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               // 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #64
	stp	x28, x27, [sp, #80]             // 16-byte Folded Spill
	stp	x26, x25, [sp, #96]             // 16-byte Folded Spill
	stp	x24, x23, [sp, #112]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #128]            // 16-byte Folded Spill
.LBB5_1:                                // =>This Inner Loop Header: Depth=1
	madd	w13, w13, w10, w9
	lsr	w14, w13, #15
	and	w15, w11, w13, lsr #15
	bics	wzr, w12, w13
	csel	w14, w15, w14, eq
	strh	w14, [x20, x8]
	add	x8, x8, #2
	cmp	x8, #48
	b.ne	.LBB5_1
// %bb.2:
	fmov	h11, #3.00000000
	mov	x26, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x21, xzr
	mov	w22, #-17                       // =0xffffffef
	mov	w25, #10                        // =0xa
	movk	x26, #52429
	add	x27, sp, #8
	mov	x28, #4294967296                // =0x100000000
	mov	w23, #15360                     // =0x3c00
	adrp	x19, main.out
	add	x19, x19, :lo12:main.out
.LBB5_3:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB5_4 Depth 2
                                        //     Child Loop BB5_6 Depth 2
                                        //     Child Loop BB5_8 Depth 2
                                        //     Child Loop BB5_10 Depth 2
                                        //     Child Loop BB5_12 Depth 2
	cmp	x21, #17
	mov	w8, #7                          // =0x7
	add	w9, w22, #6
	csel	w8, w8, w22, lo
	cmp	x21, #11
	mov	w10, #13                        // =0xd
	csel	w9, w10, w9, lo
	add	w8, w8, w21
	ldr	h8, [x20, x21, lsl #1]
	add	w9, w9, w21
	ldr	h9, [x20, w8, uxtw #1]
	ldr	h10, [x20, w9, uxtw #1]
	fmov	s0, s8
	fmov	s1, s9
	fmov	s2, s10
	bl	poly
                                        // kill: def $h0 killed $h0 def $s0
	fmov	w24, s0
	fmov	s1, s9
	fmov	s0, s8
	bl	larger
                                        // kill: def $h0 killed $h0 def $s0
	fmov	w8, s0
	mov	w9, #22                         // =0x16
	strb	w25, [sp, #31]
	and	x10, x8, #0xffff
	mov	x8, #4294967296                 // =0x100000000
	bfi	x10, x24, #16, #16
.LBB5_4:                                //   Parent Loop BB5_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	umulh	x11, x10, x26
	cmp	x10, #9
	add	x8, x8, x28
	lsr	x11, x11, #3
	msub	w12, w11, w25, w10
	orr	w10, w12, #0x30
	strb	w10, [x27, x9]
	sub	x9, x9, #1
	mov	x10, x11
	b.hi	.LBB5_4
// %bb.5:                               //   in Loop: Header=BB5_3 Depth=1
	fcvtzs	w10, h8
	asr	x2, x8, #32
	add	x8, x27, x9
	mov	w0, #1                          // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, #4294967296                 // =0x100000000
	mov	w9, #22                         // =0x16
	strb	w25, [sp, #31]
.LBB5_6:                                //   Parent Loop BB5_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	umulh	x11, x10, x26
	cmp	x10, #9
	add	x8, x8, x28
	lsr	x11, x11, #3
	msub	w12, w11, w25, w10
	orr	w10, w12, #0x30
	strb	w10, [x27, x9]
	sub	x9, x9, #1
	mov	x10, x11
	b.hi	.LBB5_6
// %bb.7:                               //   in Loop: Header=BB5_3 Depth=1
	fneg	h0, h9
	fcmp	h9, #0.0
	asr	x2, x8, #32
	add	x8, x27, x9
	mov	w0, #1                          // =0x1
	mov	w9, #22                         // =0x16
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, #4294967296                 // =0x100000000
	strb	w25, [sp, #31]
	fcsel	h0, h0, h9, mi
	fcvtzu	w10, h0
.LBB5_8:                                //   Parent Loop BB5_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	umulh	x11, x10, x26
	cmp	x10, #9
	add	x8, x8, x28
	lsr	x11, x11, #3
	msub	w12, w11, w25, w10
	orr	w10, w12, #0x30
	strb	w10, [x27, x9]
	sub	x9, x9, #1
	mov	x10, x11
	b.hi	.LBB5_8
// %bb.9:                               //   in Loop: Header=BB5_3 Depth=1
	mov	w10, #54497                     // =0xd4e1
	fmul	h0, h8, h11
	asr	x2, x8, #32
	movk	w10, #32096, lsl #16
	add	x8, x27, x9
	mov	w0, #1                          // =0x1
	lsr	w10, w10, w21
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	strb	w25, [sp, #31]
	scvtf	h1, w10
	fmov	w9, s0
	and	x10, x9, #0xffff
	mov	w9, #22                         // =0x16
	fmov	w8, s1
	bfi	x10, x8, #16, #16
	mov	x8, #4294967296                 // =0x100000000
.LBB5_10:                               //   Parent Loop BB5_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	umulh	x11, x10, x26
	cmp	x10, #9
	add	x8, x8, x28
	lsr	x11, x11, #3
	msub	w12, w11, w25, w10
	orr	w10, w12, #0x30
	strb	w10, [x27, x9]
	sub	x9, x9, #1
	mov	x10, x11
	b.hi	.LBB5_10
// %bb.11:                              //   in Loop: Header=BB5_3 Depth=1
	fcmp	h8, h10
	asr	x2, x8, #32
	add	x8, x27, x9
	mov	w0, #1                          // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, #4294967296                 // =0x100000000
	strb	w25, [sp, #31]
	cset	w10, ge
	cset	w11, eq
	fcmp	h8, h9
	cset	w12, ne
	cset	w13, mi
	orr	x12, x13, x12, lsl #3
	orr	x9, x12, x11, lsl #1
	orr	x10, x9, x10, lsl #2
	mov	w9, #22                         // =0x16
.LBB5_12:                               //   Parent Loop BB5_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	umulh	x11, x10, x26
	cmp	x10, #9
	add	x8, x8, x28
	lsr	x11, x11, #3
	msub	w12, w11, w25, w10
	orr	w10, w12, #0x30
	strb	w10, [x27, x9]
	sub	x9, x9, #1
	mov	x10, x11
	b.hi	.LBB5_12
// %bb.13:                              //   in Loop: Header=BB5_3 Depth=1
	asr	x2, x8, #32
	add	x8, x27, x9
	mov	w9, #40                         // =0x28
	madd	w9, w21, w9, w23
	mov	w0, #1                          // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	strh	w9, [x19, x21, lsl #1]
	add	x21, x21, #1
	cmp	x21, #24
	b.ne	.LBB5_3
// %bb.14:
	fmov	h0, #0.25000000
	adrp	x1, main.table
	add	x1, x1, :lo12:main.table
	mov	x0, x19
	mov	w2, #24                         // =0x18
	bl	axpy
	mov	x11, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x9, xzr
	mov	w10, #10                        // =0xa
	movk	x11, #52429
	add	x12, sp, #8
	mov	x13, #4294967296                // =0x100000000
.LBB5_15:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB5_16 Depth 2
	ldrh	w15, [x19, x9, lsl #1]
	mov	x8, #4294967296                 // =0x100000000
	mov	w14, #22                        // =0x16
	strb	w10, [sp, #31]
.LBB5_16:                               //   Parent Loop BB5_15 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	umulh	x16, x15, x11
	cmp	x15, #9
	add	x8, x8, x13
	lsr	x16, x16, #3
	msub	w17, w16, w10, w15
	orr	w15, w17, #0x30
	strb	w15, [x12, x14]
	sub	x14, x14, #1
	mov	x15, x16
	b.hi	.LBB5_16
// %bb.17:                              //   in Loop: Header=BB5_15 Depth=1
	asr	x2, x8, #32
	add	x8, x12, x14
	mov	w0, #1                          // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	add	x9, x9, #1
	cmp	x9, #24
	b.ne	.LBB5_15
// %bb.18:
	adrp	x9, .LCPI5_0
	mov	w12, #8                         // =0x8
	adrp	x10, .LCPI5_1
	ldr	q0, [x9, :lo12:.LCPI5_0]
	mov	w9, #23                         // =0x17
	adrp	x11, .LCPI5_2
	adrp	x13, .LCPI5_3
	dup	v1.2d, x12
	dup	v2.2d, x9
	fmov	s3, #1.25000000
	fmov	s4, #-9.00000000
	ldr	q5, [x10, :lo12:.LCPI5_1]
	ldr	q6, [x11, :lo12:.LCPI5_2]
	ldr	q7, [x13, :lo12:.LCPI5_3]
	mov	x8, xzr
	adrp	x10, main.small+8
	add	x10, x10, :lo12:main.small+8
.LBB5_19:                               // =>This Inner Loop Header: Depth=1
	cmhi	v16.2d, v2.2d, v7.2d
	xtn	v16.2s, v16.2d
	xtn	v16.4h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w11, v16.b[0]
	tbz	w11, #0, .LBB5_21
// %bb.20:                              //   in Loop: Header=BB5_19 Depth=1
	scvtf	s16, w8
	fmul	s16, s16, s3
	fadd	s16, s16, s4
	fcvt	h16, s16
	stur	h16, [x10, #-8]
.LBB5_21:                               //   in Loop: Header=BB5_19 Depth=1
	dup	v16.2d, x9
	cmhi	v16.2d, v16.2d, v7.2d
	xtn	v16.2s, v16.2d
	xtn	v16.4h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w11, v16.b[1]
	tbz	w11, #0, .LBB5_23
// %bb.22:                              //   in Loop: Header=BB5_19 Depth=1
	add	w11, w8, #1
	scvtf	s16, w11
	fmul	s16, s16, s3
	fadd	s16, s16, s4
	fcvt	h16, s16
	stur	h16, [x10, #-6]
.LBB5_23:                               //   in Loop: Header=BB5_19 Depth=1
	dup	v16.2d, x9
	cmhi	v16.2d, v16.2d, v6.2d
	xtn2	v16.4s, v16.2d
	xtn	v16.4h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w11, v16.b[2]
	tbz	w11, #0, .LBB5_25
// %bb.24:                              //   in Loop: Header=BB5_19 Depth=1
	add	w11, w8, #2
	scvtf	s16, w11
	fmul	s16, s16, s3
	fadd	s16, s16, s4
	fcvt	h16, s16
	stur	h16, [x10, #-4]
.LBB5_25:                               //   in Loop: Header=BB5_19 Depth=1
	dup	v16.2d, x9
	cmhi	v16.2d, v16.2d, v6.2d
	xtn2	v16.4s, v16.2d
	xtn	v16.4h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w11, v16.b[3]
	tbz	w11, #0, .LBB5_27
// %bb.26:                              //   in Loop: Header=BB5_19 Depth=1
	add	w11, w8, #3
	scvtf	s16, w11
	fmul	s16, s16, s3
	fadd	s16, s16, s4
	fcvt	h16, s16
	stur	h16, [x10, #-2]
.LBB5_27:                               //   in Loop: Header=BB5_19 Depth=1
	dup	v16.2d, x9
	cmhi	v16.2d, v16.2d, v5.2d
	xtn	v16.2s, v16.2d
	xtn2	v16.8h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w11, v16.b[4]
	tbz	w11, #0, .LBB5_29
// %bb.28:                              //   in Loop: Header=BB5_19 Depth=1
	add	w11, w8, #4
	scvtf	s16, w11
	fmul	s16, s16, s3
	fadd	s16, s16, s4
	fcvt	h16, s16
	str	h16, [x10]
.LBB5_29:                               //   in Loop: Header=BB5_19 Depth=1
	dup	v16.2d, x9
	cmhi	v16.2d, v16.2d, v5.2d
	xtn	v16.2s, v16.2d
	xtn2	v16.8h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w11, v16.b[5]
	tbz	w11, #0, .LBB5_31
// %bb.30:                              //   in Loop: Header=BB5_19 Depth=1
	add	w11, w8, #5
	scvtf	s16, w11
	fmul	s16, s16, s3
	fadd	s16, s16, s4
	fcvt	h16, s16
	str	h16, [x10, #2]
.LBB5_31:                               //   in Loop: Header=BB5_19 Depth=1
	dup	v16.2d, x9
	cmhi	v16.2d, v16.2d, v0.2d
	xtn2	v16.4s, v16.2d
	xtn2	v16.8h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w11, v16.b[6]
	tbz	w11, #0, .LBB5_33
// %bb.32:                              //   in Loop: Header=BB5_19 Depth=1
	add	w11, w8, #6
	scvtf	s16, w11
	fmul	s16, s16, s3
	fadd	s16, s16, s4
	fcvt	h16, s16
	str	h16, [x10, #4]
.LBB5_33:                               //   in Loop: Header=BB5_19 Depth=1
	dup	v16.2d, x9
	cmhi	v16.2d, v16.2d, v0.2d
	xtn2	v16.4s, v16.2d
	xtn2	v16.8h, v16.4s
	xtn	v16.8b, v16.8h
	umov	w11, v16.b[7]
	tbz	w11, #0, .LBB5_35
// %bb.34:                              //   in Loop: Header=BB5_19 Depth=1
	add	w11, w8, #7
	scvtf	s16, w11
	fmul	s16, s16, s3
	fadd	s16, s16, s4
	fcvt	h16, s16
	str	h16, [x10, #6]
.LBB5_35:                               //   in Loop: Header=BB5_19 Depth=1
	add	v5.2d, v5.2d, v1.2d
	add	v6.2d, v6.2d, v1.2d
	add	x8, x8, #8
	add	v7.2d, v7.2d, v1.2d
	add	v0.2d, v0.2d, v1.2d
	cmp	x8, #24
	add	x10, x10, #16
	b.ne	.LBB5_19
// %bb.36:
	adrp	x0, main.small
	add	x0, x0, :lo12:main.small
	mov	w1, #23                         // =0x17
	bl	sum
	fmov	w11, s0
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w8, #10                         // =0xa
	mov	x10, #4294967296                // =0x100000000
	mov	w9, #22                         // =0x16
	movk	x13, #52429
	add	x14, sp, #8
	mov	x12, #4294967296                // =0x100000000
	strb	w8, [sp, #31]
.LBB5_37:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x11, x13
	cmp	x11, #9
	add	x12, x12, x10
	lsr	x15, x15, #3
	msub	w16, w15, w8, w11
	orr	w11, w16, #0x30
	strb	w11, [x14, x9]
	sub	x9, x9, #1
	mov	x11, x15
	b.hi	.LBB5_37
// %bb.38:
	add	x20, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x20, x9
	adrp	x19, main.ints
	add	x19, x19, :lo12:main.ints
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	adrp	x1, main.small
	add	x1, x1, :lo12:main.small
	mov	x0, x19
	mov	w2, #23                         // =0x17
	bl	whole
	mov	x11, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x9, xzr
	mov	w10, #10                        // =0xa
	movk	x11, #52429
	mov	x12, #4294967296                // =0x100000000
.LBB5_39:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB5_40 Depth 2
	ldrsh	x8, [x19, x9, lsl #1]
	mov	w13, #22                        // =0x16
	strb	w10, [sp, #31]
	and	x14, x8, #0xffffffff
	mov	x8, #4294967296                 // =0x100000000
.LBB5_40:                               //   Parent Loop BB5_39 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	umulh	x15, x14, x11
	cmp	x14, #9
	add	x8, x8, x12
	lsr	x15, x15, #3
	msub	w16, w15, w10, w14
	orr	w14, w16, #0x30
	strb	w14, [x20, x13]
	sub	x13, x13, #1
	mov	x14, x15
	b.hi	.LBB5_40
// %bb.41:                              //   in Loop: Header=BB5_39 Depth=1
	asr	x2, x8, #32
	add	x8, x20, x13
	mov	w0, #1                          // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	add	x9, x9, #1
	cmp	x9, #23
	b.ne	.LBB5_39
// %bb.42:
	ldp	x20, x19, [sp, #144]            // 16-byte Folded Reload
	mov	w0, wzr
	ldp	x22, x21, [sp, #128]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #96]             // 16-byte Folded Reload
	ldp	x28, x27, [sp, #80]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               // 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #160
	ret
.Lfunc_end5:
	.size	main, .Lfunc_end5-main
                                        // -- End function
	.type	main.table,@object              // @main.table
	.local	main.table
	.comm	main.table,48,2
	.type	main.out,@object                // @main.out
	.local	main.out
	.comm	main.out,48,2
	.type	main.small,@object              // @main.small
	.local	main.small
	.comm	main.small,46,2
	.type	main.ints,@object               // @main.ints
	.local	main.ints
	.comm	main.ints,46,2
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym main.table
	.addrsig_sym main.out
	.addrsig_sym main.small
	.addrsig_sym main.ints

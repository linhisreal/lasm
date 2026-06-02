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
                                        // kill: def $h0 killed $h0 def $q0
	b.lt	.LBB2_8
// %bb.1:
	cmp	w2, #16
	mov	w8, w2
	b.hs	.LBB2_3
// %bb.2:
	mov	x9, xzr
	b	.LBB2_6
.LBB2_3:
	and	x9, x8, #0x7ffffff0
	add	x10, x1, #16
	add	x11, x0, #16
	mov	x12, x9
.LBB2_4:                                // =>This Inner Loop Header: Depth=1
	ldp	q1, q2, [x10, #-16]
	subs	x12, x12, #16
	ldp	q3, q4, [x11, #-16]
	add	x10, x10, #32
	fmul	v1.8h, v1.8h, v0.h[0]
	fmul	v2.8h, v2.8h, v0.h[0]
	fadd	v1.8h, v3.8h, v1.8h
	fadd	v2.8h, v4.8h, v2.8h
	stp	q1, q2, [x11, #-16]
	add	x11, x11, #32
	b.ne	.LBB2_4
// %bb.5:
	cmp	x9, x8
	b.eq	.LBB2_8
.LBB2_6:
	lsl	x11, x9, #1
	sub	x8, x8, x9
	add	x10, x0, x11
	add	x11, x1, x11
.LBB2_7:                                // =>This Inner Loop Header: Depth=1
	ldr	h1, [x11], #2
	ldr	h2, [x10]
	subs	x8, x8, #1
	fmul	h1, h1, h0
	fadd	h1, h2, h1
	str	h1, [x10], #2
	b.ne	.LBB2_7
.LBB2_8:
	ret
.Lfunc_end2:
	.size	axpy, .Lfunc_end2-axpy
                                        // -- End function
	.globl	sum                             // -- Begin function sum
	.p2align	2
	.type	sum,@function
sum:                                    // @sum
// %bb.0:
	cmp	w1, #1
	b.lt	.LBB3_3
// %bb.1:
	movi	d0, #0000000000000000
	cmp	w1, #16
	mov	w8, w1
	b.hs	.LBB3_4
// %bb.2:
	mov	x9, xzr
	b	.LBB3_7
.LBB3_3:
	movi	d0, #0000000000000000
	ret
.LBB3_4:
	and	x9, x8, #0x7ffffff0
	add	x10, x0, #16
	mov	x11, x9
.LBB3_5:                                // =>This Inner Loop Header: Depth=1
	ldp	q1, q2, [x10, #-16]
	subs	x11, x11, #16
	add	x10, x10, #32
	fcvtl	v3.4s, v1.4h
	fcvtl2	v1.4s, v1.8h
	mov	s4, v3.s[1]
	fadd	s0, s0, s3
	mov	s5, v3.s[2]
	mov	s3, v3.s[3]
	fadd	s0, s0, s4
	mov	s4, v1.s[2]
	fadd	s0, s0, s5
	fadd	s0, s0, s3
	mov	s3, v1.s[1]
	fadd	s0, s0, s1
	mov	s1, v1.s[3]
	fadd	s0, s0, s3
	fcvtl	v3.4s, v2.4h
	fcvtl2	v2.4s, v2.8h
	fadd	s0, s0, s4
	mov	s4, v3.s[2]
	fadd	s0, s0, s1
	mov	s1, v3.s[1]
	fadd	s0, s0, s3
	fadd	s0, s0, s1
	mov	s1, v3.s[3]
	mov	s3, v2.s[2]
	fadd	s0, s0, s4
	fadd	s0, s0, s1
	mov	s1, v2.s[1]
	fadd	s0, s0, s2
	fadd	s0, s0, s1
	mov	s1, v2.s[3]
	fadd	s0, s0, s3
	fadd	s0, s0, s1
	b.ne	.LBB3_5
// %bb.6:
	cmp	x9, x8
	b.eq	.LBB3_9
.LBB3_7:
	add	x10, x0, x9, lsl #1
	sub	x8, x8, x9
.LBB3_8:                                // =>This Inner Loop Header: Depth=1
	ldr	h1, [x10], #2
	subs	x8, x8, #1
	fcvt	s1, h1
	fadd	s0, s0, s1
	b.ne	.LBB3_8
.LBB3_9:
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
	b.lt	.LBB4_8
// %bb.1:
	cmp	w2, #16
	mov	w8, w2
	b.hs	.LBB4_3
// %bb.2:
	mov	x9, xzr
	b	.LBB4_6
.LBB4_3:
	and	x9, x8, #0x7ffffff0
	add	x10, x1, #16
	add	x11, x0, #16
	mov	x12, x9
.LBB4_4:                                // =>This Inner Loop Header: Depth=1
	ldp	q0, q1, [x10, #-16]
	subs	x12, x12, #16
	add	x10, x10, #32
	fcvtzs	v0.8h, v0.8h
	fcvtzs	v1.8h, v1.8h
	stp	q0, q1, [x11, #-16]
	add	x11, x11, #32
	b.ne	.LBB4_4
// %bb.5:
	cmp	x9, x8
	b.eq	.LBB4_8
.LBB4_6:
	lsl	x11, x9, #1
	sub	x8, x8, x9
	add	x10, x0, x11
	add	x11, x1, x11
.LBB4_7:                                // =>This Inner Loop Header: Depth=1
	ldr	h0, [x11], #2
	subs	x8, x8, #1
	fcvtzs	w9, h0
	strh	w9, [x10], #2
	b.ne	.LBB4_7
.LBB4_8:
	ret
.Lfunc_end4:
	.size	whole, .Lfunc_end4-whole
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0                          // -- Begin function main
.LCPI5_0:
	.hword	0xc880                          // half -9
	.hword	0xc7c0                          // half -7.75
	.hword	0xc680                          // half -6.5
	.hword	0xc540                          // half -5.25
.LCPI5_1:
	.hword	0xc400                          // half -4
	.hword	0xc180                          // half -2.75
	.hword	0xbe00                          // half -1.5
	.hword	0xb400                          // half -0.25
.LCPI5_2:
	.hword	0x3c00                          // half 1
	.hword	0x4080                          // half 2.25
	.hword	0x4300                          // half 3.5
	.hword	0x44c0                          // half 4.75
.LCPI5_3:
	.hword	0x4600                          // half 6
	.hword	0x4740                          // half 7.25
	.hword	0x4840                          // half 8.5
	.hword	0x48e0                          // half 9.75
.LCPI5_4:
	.hword	0x4980                          // half 11
	.hword	0x4a20                          // half 12.25
	.hword	0x4ac0                          // half 13.5
	.hword	0x4b60                          // half 14.75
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
	bics	wzr, w12, w13
	and	w15, w14, w11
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
	adrp	x8, .LCPI5_0
	adrp	x0, main.small
	add	x0, x0, :lo12:main.small
	ldr	d0, [x8, :lo12:.LCPI5_0]
	adrp	x8, .LCPI5_1
	mov	w1, #23                         // =0x17
	ldr	d1, [x8, :lo12:.LCPI5_1]
	adrp	x8, .LCPI5_2
	ldr	d2, [x8, :lo12:.LCPI5_2]
	adrp	x8, .LCPI5_3
	stp	d0, d1, [x0]
	ldr	d0, [x8, :lo12:.LCPI5_3]
	adrp	x8, .LCPI5_4
	ldr	d1, [x8, :lo12:.LCPI5_4]
	mov	w8, #19616                      // =0x4ca0
	stp	d2, d0, [x0, #16]
	fmov	h0, w8
	mov	w8, #19456                      // =0x4c00
	movk	w8, #19536, lsl #16
	str	d1, [x0, #32]
	str	w8, [x0, #40]
	str	h0, [x0, #44]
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
.LBB5_19:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x11, x13
	cmp	x11, #9
	add	x12, x12, x10
	lsr	x15, x15, #3
	msub	w16, w15, w8, w11
	orr	w11, w16, #0x30
	strb	w11, [x14, x9]
	sub	x9, x9, #1
	mov	x11, x15
	b.hi	.LBB5_19
// %bb.20:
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
.LBB5_21:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB5_22 Depth 2
	ldrsh	x8, [x19, x9, lsl #1]
	mov	w13, #22                        // =0x16
	strb	w10, [sp, #31]
	and	x14, x8, #0xffffffff
	mov	x8, #4294967296                 // =0x100000000
.LBB5_22:                               //   Parent Loop BB5_21 Depth=1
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
	b.hi	.LBB5_22
// %bb.23:                              //   in Loop: Header=BB5_21 Depth=1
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
	b.ne	.LBB5_21
// %bb.24:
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
	.comm	main.small,46,8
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

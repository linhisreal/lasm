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
	.globl	main                            // -- Begin function main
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
	mov	w22, #43691                     // =0xaaab
	mov	x25, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x21, xzr
	movk	w22, #43690, lsl #16
	mov	w23, #24                        // =0x18
	mov	w24, #10                        // =0xa
	movk	x25, #52429
	add	x26, sp, #8
	mov	x27, #4294967296                // =0x100000000
	adrp	x19, main.out
	add	x19, x19, :lo12:main.out
.LBB5_3:                                // =>This Loop Header: Depth=1
                                        //     Child Loop BB5_4 Depth 2
                                        //     Child Loop BB5_6 Depth 2
                                        //     Child Loop BB5_8 Depth 2
                                        //     Child Loop BB5_10 Depth 2
                                        //     Child Loop BB5_12 Depth 2
	add	w8, w21, #7
	add	w9, w21, #13
	ldr	h8, [x20, x21, lsl #1]
	umull	x10, w8, w22
	umull	x11, w9, w22
	fmov	s0, s8
	lsr	x10, x10, #36
	lsr	x11, x11, #36
	msub	w8, w10, w23, w8
	msub	w9, w11, w23, w9
	ldr	h9, [x20, w8, uxtw #1]
	ldr	h10, [x20, w9, uxtw #1]
	fmov	s1, s9
	fmov	s2, s10
	bl	poly
                                        // kill: def $h0 killed $h0 def $s0
	fmov	w28, s0
	fmov	s1, s9
	fmov	s0, s8
	bl	larger
                                        // kill: def $h0 killed $h0 def $s0
	fmov	w8, s0
	mov	w9, #22                         // =0x16
	strb	w24, [sp, #31]
	and	x10, x8, #0xffff
	mov	x8, #4294967296                 // =0x100000000
	bfi	x10, x28, #16, #16
.LBB5_4:                                //   Parent Loop BB5_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	umulh	x11, x10, x25
	cmp	x10, #9
	add	x8, x8, x27
	lsr	x11, x11, #3
	msub	w12, w11, w24, w10
	orr	w10, w12, #0x30
	strb	w10, [x26, x9]
	sub	x9, x9, #1
	mov	x10, x11
	b.hi	.LBB5_4
// %bb.5:                               //   in Loop: Header=BB5_3 Depth=1
	fcvtzs	w10, h8
	asr	x2, x8, #32
	add	x8, x26, x9
	mov	w0, #1                          // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, #4294967296                 // =0x100000000
	mov	w9, #22                         // =0x16
	strb	w24, [sp, #31]
.LBB5_6:                                //   Parent Loop BB5_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	umulh	x11, x10, x25
	cmp	x10, #9
	add	x8, x8, x27
	lsr	x11, x11, #3
	msub	w12, w11, w24, w10
	orr	w10, w12, #0x30
	strb	w10, [x26, x9]
	sub	x9, x9, #1
	mov	x10, x11
	b.hi	.LBB5_6
// %bb.7:                               //   in Loop: Header=BB5_3 Depth=1
	fneg	h0, h9
	fcmp	h9, #0.0
	asr	x2, x8, #32
	add	x8, x26, x9
	mov	w0, #1                          // =0x1
	mov	w9, #22                         // =0x16
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, #4294967296                 // =0x100000000
	strb	w24, [sp, #31]
	fcsel	h0, h0, h9, mi
	fcvtzu	w10, h0
.LBB5_8:                                //   Parent Loop BB5_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	umulh	x11, x10, x25
	cmp	x10, #9
	add	x8, x8, x27
	lsr	x11, x11, #3
	msub	w12, w11, w24, w10
	orr	w10, w12, #0x30
	strb	w10, [x26, x9]
	sub	x9, x9, #1
	mov	x10, x11
	b.hi	.LBB5_8
// %bb.9:                               //   in Loop: Header=BB5_3 Depth=1
	mov	w10, #54497                     // =0xd4e1
	fmul	h0, h8, h11
	asr	x2, x8, #32
	movk	w10, #32096, lsl #16
	add	x8, x26, x9
	mov	w0, #1                          // =0x1
	lsr	w10, w10, w21
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	strb	w24, [sp, #31]
	scvtf	h1, w10
	fmov	w9, s0
	and	x10, x9, #0xffff
	mov	w9, #22                         // =0x16
	fmov	w8, s1
	bfi	x10, x8, #16, #16
	mov	x8, #4294967296                 // =0x100000000
.LBB5_10:                               //   Parent Loop BB5_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
	umulh	x11, x10, x25
	cmp	x10, #9
	add	x8, x8, x27
	lsr	x11, x11, #3
	msub	w12, w11, w24, w10
	orr	w10, w12, #0x30
	strb	w10, [x26, x9]
	sub	x9, x9, #1
	mov	x10, x11
	b.hi	.LBB5_10
// %bb.11:                              //   in Loop: Header=BB5_3 Depth=1
	fcmp	h8, h10
	asr	x2, x8, #32
	add	x8, x26, x9
	mov	w0, #1                          // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x8, #4294967296                 // =0x100000000
	strb	w24, [sp, #31]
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
	umulh	x11, x10, x25
	cmp	x10, #9
	add	x8, x8, x27
	lsr	x11, x11, #3
	msub	w12, w11, w24, w10
	orr	w10, w12, #0x30
	strb	w10, [x26, x9]
	sub	x9, x9, #1
	mov	x10, x11
	b.hi	.LBB5_12
// %bb.13:                              //   in Loop: Header=BB5_3 Depth=1
	asr	x2, x8, #32
	add	x8, x26, x9
	mov	w9, #40                         // =0x28
	mov	w10, #15360                     // =0x3c00
	madd	w9, w21, w9, w10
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
	fmov	s0, #1.25000000
	fmov	s1, #-9.00000000
	mov	x8, xzr
	adrp	x9, main.small
	add	x9, x9, :lo12:main.small
.LBB5_19:                               // =>This Inner Loop Header: Depth=1
	scvtf	s2, w8
	fmul	s2, s2, s0
	fadd	s2, s2, s1
	fcvt	h2, s2
	str	h2, [x9, x8, lsl #1]
	add	x8, x8, #1
	cmp	x8, #23
	b.ne	.LBB5_19
// %bb.20:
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
.LBB5_21:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x11, x13
	cmp	x11, #9
	add	x12, x12, x10
	lsr	x15, x15, #3
	msub	w16, w15, w8, w11
	orr	w11, w16, #0x30
	strb	w11, [x14, x9]
	sub	x9, x9, #1
	mov	x11, x15
	b.hi	.LBB5_21
// %bb.22:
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
.LBB5_23:                               // =>This Loop Header: Depth=1
                                        //     Child Loop BB5_24 Depth 2
	ldrsh	x8, [x19, x9, lsl #1]
	mov	w13, #22                        // =0x16
	strb	w10, [sp, #31]
	and	x14, x8, #0xffffffff
	mov	x8, #4294967296                 // =0x100000000
.LBB5_24:                               //   Parent Loop BB5_23 Depth=1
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
	b.hi	.LBB5_24
// %bb.25:                              //   in Loop: Header=BB5_23 Depth=1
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
	b.ne	.LBB5_23
// %bb.26:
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

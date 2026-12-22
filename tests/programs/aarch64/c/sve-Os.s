	.text
	.file	"sve.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	mov	w15, #20077                     // =0x4e6d
	mov	w16, #17816                     // =0x4598
	mov	x8, xzr
	adrp	x9, ints
	add	x9, x9, :lo12:ints
	adrp	x10, shorts
	add	x10, x10, :lo12:shorts
	adrp	x11, bytes
	add	x11, x11, :lo12:bytes
	adrp	x12, floats
	add	x12, x12, :lo12:floats
	mov	w13, #12345                     // =0x3039
	adrp	x14, doubles
	add	x14, x14, :lo12:doubles
	movk	w15, #16838, lsl #16
	movk	w16, #636, lsl #16
	mov	w17, #103                       // =0x67
	adrp	x18, picks
	add	x18, x18, :lo12:picks
	mov	w0, #12345                      // =0x3039
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	madd	w0, w0, w15, w13
	lsr	w1, w0, #20
	lsr	w2, w0, #9
	lsr	w3, w0, #12
	sub	w1, w1, #2048
	umull	x4, w2, w16
	scvtf	s0, w1, #4
	asr	w1, w0, #8
	str	w1, [x9, x8, lsl #2]
	sub	w1, w3, #128, lsl #12           // =524288
	lsr	x3, x4, #32
	str	s0, [x12, x8, lsl #2]
	scvtf	d0, w1, #6
	lsr	w1, w0, #13
	strh	w1, [x10, x8, lsl #1]
	lsr	w1, w0, #21
	strb	w1, [x11, x8]
	msub	w1, w3, w17, w2
	str	d0, [x14, x8, lsl #3]
	str	w1, [x18, x8, lsl #2]
	add	x8, x8, #1
	cmp	x8, #103
	b.ne	.LBB0_1
// %bb.2:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	mov	w9, #103                        // =0x67
	ptrue	p1.s
	index	z0.s, #0, #1
	whilelo	p0.s, xzr, x9
	cntw	x10
	stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
	mov	z1.s, w10
	mov	x8, xzr
	adrp	x19, main.sums
	add	x19, x19, :lo12:main.sums
	mov	x29, sp
.LBB0_3:                                // =>This Inner Loop Header: Depth=1
	movprfx	z2, z0
	scvtf	z2.s, p1/m, z0.s
	st1w	{ z2.s }, p0, [x19, x8, lsl #2]
	incw	x8
	whilelo	p0.s, x8, x9
	add	z0.s, z0.s, z1.s
	b.mi	.LBB0_3
// %bb.4:
	bl	saxpy
	mov	w8, #103                        // =0x67
	movi	d0, #0000000000000000
	mov	x9, xzr
	whilelo	p0.s, xzr, x8
.LBB0_5:                                // =>This Inner Loop Header: Depth=1
	ld1w	{ z1.s }, p0/z, [x19, x9, lsl #2]
	incw	x9
	fadda	s0, p0, s0, z1.s
	whilelo	p0.s, x9, x8
	b.mi	.LBB0_5
// %bb.6:
	fcvtzs	x1, s0, #5
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	bl	put
	bl	above
	mov	x1, x0
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	put
	bl	dot
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x1, w0
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	bl	put
	bl	gather
	fcvtzs	x1, d0, #6
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	bl	put
	bl	scaled
	mov	x8, xzr
	mov	x1, xzr
	adrp	x9, main.work
	add	x9, x9, :lo12:main.work
.LBB0_7:                                // =>This Inner Loop Header: Depth=1
	ldrsw	x10, [x9, x8]
	add	x8, x8, #4
	cmp	x8, #412
	sub	x10, x10, x1
	add	x1, x10, x1, lsl #5
	b.ne	.LBB0_7
// %bb.8:
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	bl	put
	mov	w9, #71                         // =0x47
	ptrue	p1.b
	index	z0.b, #0, #1
	whilelo	p0.b, xzr, x9
	rdvl	x10, #1
	mov	z2.b, #79                       // =0x4f
	mov	z1.b, w10
	mov	z3.b, #26                       // =0x1a
	mov	x8, xzr
	adrp	x19, main.text
	add	x19, x19, :lo12:main.text
.LBB0_9:                                // =>This Inner Loop Header: Depth=1
	umulh	z4.b, z0.b, z2.b
	lsr	z4.b, z4.b, #3
	msb	z4.b, p1/m, z3.b, z0.b
	add	z0.b, z0.b, z1.b
	add	z4.b, z4.b, #97                 // =0x61
	st1b	{ z4.b }, p0, [x19, x8]
	addvl	x8, x8, #1
	whilelo	p0.b, x8, x9
	b.mi	.LBB0_9
// %bb.10:
	mov	x0, x19
	bl	length
	adrp	x20, .L.str.5
	add	x20, x20, :lo12:.L.str.5
	mov	x1, x0
	mov	x0, x20
	bl	put
	add	x0, x19, #69
	bl	length
	mov	x1, x0
	mov	x0, x20
	bl	put
	bl	smallest
                                        // kill: def $w0 killed $w0 def $x0
	sxtw	x1, w0
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	bl	put
	bl	squeezed
                                        // kill: def $w0 killed $w0 def $x0
	cmp	w0, #1
	b.lt	.LBB0_13
// %bb.11:
	mov	x19, xzr
	mov	w8, w0
	adrp	x9, main.work
	add	x9, x9, :lo12:main.work
.LBB0_12:                               // =>This Inner Loop Header: Depth=1
	ldrsw	x10, [x9], #4
	subs	x8, x8, #1
	sub	x10, x10, x19
	add	x19, x10, x19, lsl #5
	b.ne	.LBB0_12
	b	.LBB0_14
.LBB0_13:
	mov	x19, xzr
.LBB0_14:
	sxtw	x1, w0
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	bl	put
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	mov	x1, x19
	bl	put
	bl	horner
	fcvtzs	x1, s0, #16
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	bl	put
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	mov	w0, wzr
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.p2align	2                               // -- Begin function saxpy
	.type	saxpy,@function
saxpy:                                  // @saxpy
// %bb.0:
	mov	w9, #103                        // =0x67
	ptrue	p0.s
	mov	x8, xzr
	whilelo	p1.s, xzr, x9
	adrp	x10, floats
	add	x10, x10, :lo12:floats
	fmov	z0.s, #0.50000000
	adrp	x11, main.sums
	add	x11, x11, :lo12:main.sums
.LBB1_1:                                // =>This Inner Loop Header: Depth=1
	ld1w	{ z1.s }, p1/z, [x10, x8, lsl #2]
	ld1w	{ z2.s }, p1/z, [x11, x8, lsl #2]
	fmad	z1.s, p0/m, z0.s, z2.s
	st1w	{ z1.s }, p1, [x11, x8, lsl #2]
	incw	x8
	whilelo	p1.s, x8, x9
	b.mi	.LBB1_1
// %bb.2:
	ret
.Lfunc_end1:
	.size	saxpy, .Lfunc_end1-saxpy
                                        // -- End function
	.p2align	2                               // -- Begin function put
	.type	put,@function
put:                                    // @put
// %bb.0:
	mov	x9, x1
	mov	x8, xzr
.LBB2_1:                                // =>This Inner Loop Header: Depth=1
	ldrb	w10, [x0, x8]
	add	x8, x8, #1
	cbnz	w10, .LBB2_1
// %bb.2:
	sub	sp, sp, #32
	mov	x1, x0
	mov	w0, #1                          // =0x1
	sub	x2, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w10, #1                         // =0x1
	adrp	x8, .L.str.11
	add	x8, x8, :lo12:.L.str.11
	cmp	x9, #0
	adrp	x11, .L.str.10
	add	x11, x11, :lo12:.L.str.10
	mov	w0, #1                          // =0x1
	cinc	x2, x10, lt
	csel	x1, x11, x8, lt
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	cneg	x11, x9, mi
	mov	w9, #10                         // =0xa
	mov	x10, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x13, #52429
	add	x14, sp, #8
	mov	x12, #4294967296                // =0x100000000
	strb	w9, [sp, #31]
.LBB2_3:                                // =>This Inner Loop Header: Depth=1
	umulh	x15, x11, x13
	cmp	x11, #9
	add	x12, x12, x10
	lsr	x15, x15, #3
	msub	w16, w15, w9, w11
	orr	w11, w16, #0x30
	strb	w11, [x14, x8]
	sub	x8, x8, #1
	mov	x11, x15
	b.hi	.LBB2_3
// %bb.4:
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
.Lfunc_end2:
	.size	put, .Lfunc_end2-put
                                        // -- End function
	.p2align	2                               // -- Begin function above
	.type	above,@function
above:                                  // @above
// %bb.0:
	mov	w9, #103                        // =0x67
	ptrue	p0.d
	mov	z0.d, #0                        // =0x0
	whilelo	p1.d, xzr, x9
	mov	w10, #1000                      // =0x3e8
	mov	x8, xzr
	mov	z1.d, x10
	adrp	x10, ints
	add	x10, x10, :lo12:ints
	mov	z2.d, z0.d
.LBB3_1:                                // =>This Inner Loop Header: Depth=1
	ld1w	{ z3.d }, p1/z, [x10, x8, lsl #2]
	movprfx	z4, z3
	sxtw	z4.d, p0/m, z3.d
	cmpgt	p2.d, p0/z, z4.d, z1.d
	incd	x8
	sel	z3.d, p2, z3.d, z0.d
	and	z3.d, z3.d, #0xffffffff
	add	z2.d, p1/m, z2.d, z3.d
	whilelo	p1.d, x8, x9
	b.mi	.LBB3_1
// %bb.2:
	uaddv	d0, p0, z2.d
	fmov	x0, d0
	ret
.Lfunc_end3:
	.size	above, .Lfunc_end3-above
                                        // -- End function
	.p2align	2                               // -- Begin function dot
	.type	dot,@function
dot:                                    // @dot
// %bb.0:
	mov	w9, #100                        // =0x64
	ptrue	p1.s
	mov	z0.s, #0                        // =0x0
	whilelo	p0.s, xzr, x9
	mov	x8, xzr
	adrp	x10, bytes
	add	x10, x10, :lo12:bytes
	mov	w11, #3                         // =0x3
.LBB4_1:                                // =>This Inner Loop Header: Depth=1
	add	x12, x10, x8
	ld1sb	{ z1.s }, p0/z, [x10, x8]
	incw	x8
	ld1sb	{ z2.s }, p0/z, [x12, x11]
	mla	z0.s, p0/m, z2.s, z1.s
	whilelo	p0.s, x8, x9
	b.mi	.LBB4_1
// %bb.2:
	uaddv	d0, p1, z0.s
	fmov	x0, d0
                                        // kill: def $w0 killed $w0 killed $x0
	ret
.Lfunc_end4:
	.size	dot, .Lfunc_end4-dot
                                        // -- End function
	.p2align	2                               // -- Begin function gather
	.type	gather,@function
gather:                                 // @gather
// %bb.0:
	movi	d0, #0000000000000000
	mov	x8, xzr
	adrp	x9, picks
	add	x9, x9, :lo12:picks
	adrp	x10, doubles
	add	x10, x10, :lo12:doubles
.LBB5_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w11, [x9, x8]
	add	x8, x8, #4
	cmp	x8, #412
	ldr	d1, [x10, x11, lsl #3]
	fadd	d0, d0, d1
	b.ne	.LBB5_1
// %bb.2:
	ret
.Lfunc_end5:
	.size	gather, .Lfunc_end5-gather
                                        // -- End function
	.p2align	2                               // -- Begin function scaled
	.type	scaled,@function
scaled:                                 // @scaled
// %bb.0:
	mov	w9, #103                        // =0x67
	ptrue	p0.s
	mov	w10, #18725                     // =0x4925
	whilelo	p1.s, xzr, x9
	movk	w10, #9362, lsl #16
	mov	x8, xzr
	mov	z0.s, w10
	adrp	x10, shorts
	add	x10, x10, :lo12:shorts
	adrp	x11, main.work
	add	x11, x11, :lo12:main.work
.LBB6_1:                                // =>This Inner Loop Header: Depth=1
	ld1h	{ z1.s }, p1/z, [x10, x8, lsl #1]
	movprfx	z2, z1
	sxth	z2.s, p0/m, z1.s
	cmpgt	p2.s, p1/z, z2.s, #-1
	mov	z3.d, z1.d
	subr	z1.s, z1.s, #0                  // =0x0
	and	z1.s, z1.s, #0xffff
	and	z3.s, z3.s, #0xffff
	umulh	z4.s, z1.s, z0.s
	mul	z3.s, z3.s, #7
	sub	z1.s, z1.s, z4.s
	usra	z4.s, z1.s, #1
	lsr	z1.s, z4.s, #2
	subr	z1.s, z1.s, #0                  // =0x0
	mov	z1.s, p2/m, z3.s
	st1w	{ z1.s }, p1, [x11, x8, lsl #2]
	incw	x8
	whilelo	p1.s, x8, x9
	b.mi	.LBB6_1
// %bb.2:
	ret
.Lfunc_end6:
	.size	scaled, .Lfunc_end6-scaled
                                        // -- End function
	.p2align	2                               // -- Begin function length
	.type	length,@function
length:                                 // @length
// %bb.0:
	ptrue	p0.b
	setffr
	mov	x8, xzr
	ldff1b	{ z0.b }, p0/z, [x0]
	rdffr	p1.b, p0/z
.LBB7_1:                                // =>This Inner Loop Header: Depth=1
	cmpeq	p2.b, p1/z, z0.b, #0
	b.ne	.LBB7_3
// %bb.2:                               //   in Loop: Header=BB7_1 Depth=1
	cntp	x9, p0, p1.b
	setffr
	add	x8, x9, x8
	ldff1b	{ z0.b }, p0/z, [x0, x8]
	rdffr	p1.b, p0/z
	b	.LBB7_1
.LBB7_3:
	brkb	p1.b, p0/z, p2.b
	cntp	x9, p0, p1.b
	add	x0, x9, x8
	ret
.Lfunc_end7:
	.size	length, .Lfunc_end7-length
                                        // -- End function
	.p2align	2                               // -- Begin function smallest
	.type	smallest,@function
smallest:                               // @smallest
// %bb.0:
	mov	z0.s, #0x7fffffff
	mov	x8, xzr
	mov	w9, #103                        // =0x67
	adrp	x10, ints
	add	x10, x10, :lo12:ints
.LBB8_1:                                // =>This Inner Loop Header: Depth=1
	whilelt	p0.s, w8, w9
	ld1w	{ z1.s }, p0/z, [x10, x8, lsl #2]
	incw	x8
	cmp	x8, #103
	smin	z0.s, p0/m, z0.s, z1.s
	b.lo	.LBB8_1
// %bb.2:
	ptrue	p0.s
	sminv	s0, p0, z0.s
	fmov	w0, s0
	ret
.Lfunc_end8:
	.size	smallest, .Lfunc_end8-smallest
                                        // -- End function
	.p2align	2                               // -- Begin function squeezed
	.type	squeezed,@function
squeezed:                               // @squeezed
// %bb.0:
	ptrue	p0.s
	mov	x8, xzr
	mov	w0, wzr
	adrp	x9, ints
	add	x9, x9, :lo12:ints
	mov	w10, #103                       // =0x67
	adrp	x11, main.work
	add	x11, x11, :lo12:main.work
.LBB9_1:                                // =>This Inner Loop Header: Depth=1
	whilelt	p1.s, w8, w10
	sxtw	x13, w0
	ld1w	{ z0.s }, p1/z, [x9, x8, lsl #2]
	incw	x8
	mov	z1.d, z0.d
	and	z1.s, z1.s, #0x1
	cmpne	p2.s, p1/z, z1.s, #0
	cmp	x8, #103
	cntp	x12, p1, p2.s
	compact	z0.s, p2, z0.s
	st1w	{ z0.s }, p0, [x11, x13, lsl #2]
	add	w0, w0, w12
	b.lo	.LBB9_1
// %bb.2:
                                        // kill: def $w0 killed $w0 killed $x0
	ret
.Lfunc_end9:
	.size	squeezed, .Lfunc_end9-squeezed
                                        // -- End function
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0                          // -- Begin function horner
.LCPI10_0:
	.word	0x3c088865                      // float 0.00833330024
	.text
	.p2align	2
	.type	horner,@function
horner:                                 // @horner
// %bb.0:
	ptrue	p0.s
	adrp	x8, .LCPI10_0
	add	x8, x8, :lo12:.LCPI10_0
	fmov	z1.s, #0.75000000
	adrp	x9, horner.c
	add	x9, x9, :lo12:horner.c
	ld1rw	{ z0.s }, p0/z, [x8]
	mov	w8, #4                          // =0x4
.LBB10_1:                               // =>This Inner Loop Header: Depth=1
	add	x10, x9, x8
	add	x8, x8, #4
	ld1rw	{ z2.s }, p0/z, [x10]
	cmp	x8, #24
	fmad	z0.s, p0/m, z1.s, z2.s
	b.ne	.LBB10_1
// %bb.2:
	faddv	s0, p0, z0.s
	cntw	x8
	ucvtf	s1, x8
	fdiv	s0, s0, s1
	ret
.Lfunc_end10:
	.size	horner, .Lfunc_end10-horner
                                        // -- End function
	.type	main.work,@object               // @main.work
	.local	main.work
	.comm	main.work,668,4
	.type	main.sums,@object               // @main.sums
	.local	main.sums
	.comm	main.sums,412,4
	.type	main.text,@object               // @main.text
	.local	main.text
	.comm	main.text,80,1
	.type	floats,@object                  // @floats
	.local	floats
	.comm	floats,412,4
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"saxpy"
	.size	.L.str, 6

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"above"
	.size	.L.str.1, 6

	.type	ints,@object                    // @ints
	.local	ints
	.comm	ints,412,4
	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"dot"
	.size	.L.str.2, 4

	.type	bytes,@object                   // @bytes
	.local	bytes
	.comm	bytes,103,1
	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"gather"
	.size	.L.str.3, 7

	.type	doubles,@object                 // @doubles
	.local	doubles
	.comm	doubles,824,8
	.type	picks,@object                   // @picks
	.local	picks
	.comm	picks,412,4
	.type	shorts,@object                  // @shorts
	.local	shorts
	.comm	shorts,206,2
	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"scaled"
	.size	.L.str.4, 7

	.type	.L.str.5,@object                // @.str.5
.L.str.5:
	.asciz	"length"
	.size	.L.str.5, 7

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"smallest"
	.size	.L.str.6, 9

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"kept"
	.size	.L.str.7, 5

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"squeezed"
	.size	.L.str.8, 9

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"horner"
	.size	.L.str.9, 7

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	" -"
	.size	.L.str.10, 3

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	" "
	.size	.L.str.11, 2

	.type	horner.c,@object                // @horner.c
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
horner.c:
	.word	0x3c088865                      // float 0.00833330024
	.word	0x3d2aaab4                      // float 0.0416667014
	.word	0x3e2aaaad                      // float 0.166666701
	.word	0x3f000000                      // float 0.5
	.word	0x3f800000                      // float 1
	.word	0x3f800000                      // float 1
	.size	horner.c, 24

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym main.text
	.addrsig_sym ints

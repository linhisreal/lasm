	.text
	.file	"sve.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #96
	mov	w11, #20077                     // =0x4e6d
	mov	w12, #17816                     // =0x4598
	stp	x22, x21, [sp, #64]             // 16-byte Folded Spill
	mov	x8, xzr
	mov	w9, #12345                      // =0x3039
	mov	w10, #804                       // =0x324
	movk	w11, #16838, lsl #16
	adrp	x21, .L_MergedGlobals
	add	x21, x21, :lo12:.L_MergedGlobals
	movk	w12, #636, lsl #16
	mov	w13, #103                       // =0x67
	mov	w14, #12345                     // =0x3039
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	stp	x24, x23, [sp, #48]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	madd	w14, w14, w11, w9
	lsr	w16, w14, #9
	lsr	w15, w14, #20
	lsr	w18, w14, #12
	asr	w17, w14, #8
	umull	x0, w16, w12
	sub	w15, w15, #2048
	sub	w18, w18, #128, lsl #12         // =524288
	scvtf	s0, w15, #4
	add	x15, x21, x10
	scvtf	d1, w18, #6
	str	w17, [x15, #412]
	lsr	w17, w14, #21
	add	x18, x21, x8
	lsr	x0, x0, #32
	add	x10, x10, #4
	strb	w17, [x18, #80]
	lsr	w17, w14, #13
	add	x18, x21, x8, lsl #1
	msub	w16, w0, w13, w16
	add	x0, x21, x8, lsl #3
	cmp	x10, #1216
	add	x8, x8, #1
	str	s0, [x15]
	strh	w17, [x18, #184]
	str	d1, [x0, #2712]
	str	w16, [x15, #824]
	b.ne	.LBB0_1
// %bb.2:
	rdvl	x9, #1
	ptrue	p0.s
	index	z0.s, #0, #1
	lsr	x22, x9, #4
	mov	w9, #124                        // =0x7c
	cntw	x10
	mov	z1.s, w10
	mov	w10, #100                       // =0x64
	mov	x8, xzr
	mul	x9, x22, x9
	and	x9, x9, x10
	mov	x10, #98                        // =0x62
.LBB0_3:                                // =>This Inner Loop Header: Depth=1
	movprfx	z2, z0
	scvtf	z2.s, p0/m, z0.s
	add	z0.s, z0.s, z1.s
	add	x11, x21, x8, lsl #2
	incw	x8
	cmp	x9, x8
	st1w	{ z2.s }, p0, [x11, x10, lsl #2]
	b.ne	.LBB0_3
.LBB0_4:                                // =>This Inner Loop Header: Depth=1
	scvtf	s0, w9
	add	x8, x21, x9, lsl #2
	add	x9, x9, #1
	cmp	x9, #103
	str	s0, [x8, #392]
	b.ne	.LBB0_4
// %bb.5:
	bl	saxpy
	mov	w9, #124                        // =0x7c
	ptrue	p0.s
	movi	d0, #0000000000000000
	mul	x9, x22, x9
	mov	w10, #100                       // =0x64
	mov	x8, xzr
	and	x9, x9, x10
	mov	x10, #98                        // =0x62
.LBB0_6:                                // =>This Inner Loop Header: Depth=1
	add	x11, x21, x8, lsl #2
	incw	x8
	cmp	x9, x8
	ld1w	{ z1.s }, p0/z, [x11, x10, lsl #2]
	fadda	s0, p0, s0, z1.s
	b.ne	.LBB0_6
// %bb.7:
	lsl	x8, x9, #2
.LBB0_8:                                // =>This Inner Loop Header: Depth=1
	add	x9, x21, x8
	add	x8, x8, #4
	ldr	s1, [x9, #392]
	cmp	x8, #412
	fadd	s0, s0, s1
	b.ne	.LBB0_8
// %bb.9:
	fcvtzs	x9, s0, #5
	mov	w0, #1                          // =0x1
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	mov	w8, #64                         // =0x40
	mov	w2, #5                          // =0x5
	//APP
	svc	#0
	//NO_APP
	adrp	x19, .L.str.11
	add	x19, x19, :lo12:.L.str.11
	mov	w10, #1                         // =0x1
	adrp	x20, .L.str.10
	add	x20, x20, :lo12:.L.str.10
	cmp	x9, #0
	mov	w0, #1                          // =0x1
	mov	w8, #64                         // =0x40
	cinc	x2, x10, lt
	csel	x1, x20, x19, lt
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
.LBB0_10:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x11, x13
	cmp	x11, #9
	add	x12, x12, x10
	lsr	x15, x15, #3
	msub	w16, w15, w9, w11
	orr	w11, w16, #0x30
	strb	w11, [x14, x8]
	sub	x8, x8, #1
	mov	x11, x15
	b.hi	.LBB0_10
// %bb.11:
	add	x23, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x23, x8
	mov	w24, #1                         // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	bl	above
	mov	x9, x0
	cmp	x0, #0
	mov	w0, #1                          // =0x1
	adrp	x1, .L.str.1
	add	x1, x1, :lo12:.L.str.1
	mov	w8, #64                         // =0x40
	mov	w2, #5                          // =0x5
	//APP
	svc	#0
	//NO_APP
	csel	x1, x20, x19, lt
	mov	w0, #1                          // =0x1
	cinc	x2, x24, lt
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w8, #10                         // =0xa
	cneg	x13, x9, mi
	mov	x10, #4294967296                // =0x100000000
	mov	w9, #22                         // =0x16
	movk	x12, #52429
	mov	x11, #4294967296                // =0x100000000
	strb	w8, [sp, #31]
.LBB0_12:                               // =>This Inner Loop Header: Depth=1
	umulh	x14, x13, x12
	cmp	x13, #9
	add	x11, x11, x10
	lsr	x14, x14, #3
	msub	w15, w14, w8, w13
	orr	w13, w15, #0x30
	strb	w13, [x23, x9]
	sub	x9, x9, #1
	mov	x13, x14
	b.hi	.LBB0_12
// %bb.13:
	add	x23, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x23, x9
	mov	w24, #1                         // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	bl	dot
	mov	w9, w0
	cmp	w0, #0
	mov	w0, #1                          // =0x1
	adrp	x1, .L.str.2
	add	x1, x1, :lo12:.L.str.2
	mov	w8, #64                         // =0x40
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	csel	x1, x20, x19, lt
	mov	w0, #1                          // =0x1
	cinc	x2, x24, lt
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w8, #10                         // =0xa
	cneg	w13, w9, mi
	mov	x10, #4294967296                // =0x100000000
	mov	w9, #22                         // =0x16
	movk	x12, #52429
	mov	x11, #4294967296                // =0x100000000
	strb	w8, [sp, #31]
.LBB0_14:                               // =>This Inner Loop Header: Depth=1
	umulh	x14, x13, x12
	cmp	x13, #9
	add	x11, x11, x10
	lsr	x14, x14, #3
	msub	w15, w14, w8, w13
	orr	w13, w15, #0x30
	strb	w13, [x23, x9]
	sub	x9, x9, #1
	mov	x13, x14
	b.hi	.LBB0_14
// %bb.15:
	add	x23, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x23, x9
	mov	w24, #1                         // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	bl	gather
	fcvtzs	x9, d0, #6
	mov	w0, #1                          // =0x1
	adrp	x1, .L.str.3
	add	x1, x1, :lo12:.L.str.3
	mov	w8, #64                         // =0x40
	mov	w2, #6                          // =0x6
	//APP
	svc	#0
	//NO_APP
	mov	w8, #64                         // =0x40
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w0, #1                          // =0x1
	mov	x10, #4294967296                // =0x100000000
	movk	x12, #52429
	cmp	x9, #0
	mov	x11, #4294967296                // =0x100000000
	cinc	x2, x24, lt
	csel	x1, x20, x19, lt
	//APP
	svc	#0
	//NO_APP
	mov	w8, #10                         // =0xa
	cneg	x13, x9, mi
	mov	w9, #22                         // =0x16
	strb	w8, [sp, #31]
.LBB0_16:                               // =>This Inner Loop Header: Depth=1
	umulh	x14, x13, x12
	cmp	x13, #9
	add	x11, x11, x10
	lsr	x14, x14, #3
	msub	w15, w14, w8, w13
	orr	w13, w15, #0x30
	strb	w13, [x23, x9]
	sub	x9, x9, #1
	mov	x13, x14
	b.hi	.LBB0_16
// %bb.17:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x8, x9
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	bl	scaled
	mov	x8, xzr
	mov	x9, xzr
.LBB0_18:                               // =>This Inner Loop Header: Depth=1
	add	x10, x21, x8
	add	x8, x8, #4
	ldrsw	x10, [x10, #2040]
	cmp	x8, #412
	sub	x10, x10, x9
	add	x9, x10, x9, lsl #5
	b.ne	.LBB0_18
// %bb.19:
	ptrue	p1.s
	mov	w0, #1                          // =0x1
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
	mov	w8, #64                         // =0x40
	mov	w2, #6                          // =0x6
	//APP
	svc	#0
	//NO_APP
	mov	w10, #1                         // =0x1
	cmp	x9, #0
	mov	w0, #1                          // =0x1
	cinc	x2, x10, lt
	csel	x1, x20, x19, lt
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
.LBB0_20:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x11, x13
	cmp	x11, #9
	add	x12, x12, x10
	lsr	x15, x15, #3
	msub	w16, w15, w9, w11
	orr	w11, w16, #0x30
	strb	w11, [x14, x8]
	sub	x8, x8, #1
	mov	x11, x15
	b.hi	.LBB0_20
// %bb.21:
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x9, x8
	cmp	x22, #8
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	b.ls	.LBB0_23
// %bb.22:
	mov	x8, xzr
	b	.LBB0_30
.LBB0_23:
	cmp	x22, #4
	b.ls	.LBB0_25
// %bb.24:
	mov	x8, xzr
	b	.LBB0_28
.LBB0_25:
	ptrue	p0.b
	index	z0.b, #0, #1
	rdvl	x8, #1
	mov	z1.b, w8
	mov	z2.b, #79                       // =0x4f
	mov	z3.b, #26                       // =0x1a
	rdvl	x8, #7
	mov	x9, xzr
	and	x8, x8, #0x40
.LBB0_26:                               // =>This Inner Loop Header: Depth=1
	umulh	z4.b, z0.b, z2.b
	lsr	z4.b, z4.b, #3
	msb	z4.b, p0/m, z3.b, z0.b
	add	z0.b, z0.b, z1.b
	add	z4.b, z4.b, #97                 // =0x61
	st1b	{ z4.b }, p0, [x21, x9]
	addvl	x9, x9, #1
	cmp	x8, x9
	b.ne	.LBB0_26
// %bb.27:
	mov	w9, #71                         // =0x47
	cnth	x10
	sub	x9, x9, x8
	cmp	x9, x10
	b.lo	.LBB0_30
.LBB0_28:
	mov	z0.h, #26                       // =0x1a
	ptrue	p0.h
	mov	x9, x8
	index	z1.h, w9, #1
	cnth	x8
	mov	z4.h, w8
	cnth	x8, all, mul #15
	uunpkhi	z2.s, z0.h
	uunpklo	z3.s, z0.h
	and	x8, x8, #0x40
.LBB0_29:                               // =>This Inner Loop Header: Depth=1
	mov	z5.d, z1.d
	and	z5.h, z5.h, #0xff
	uunpkhi	z6.s, z5.h
	uunpklo	z5.s, z5.h
	udiv	z6.s, p1/m, z6.s, z2.s
	udiv	z5.s, p1/m, z5.s, z3.s
	uzp1	z5.h, z5.h, z6.h
	msb	z5.h, p0/m, z0.h, z1.h
	add	z1.h, z1.h, z4.h
	add	z5.h, z5.h, #97                 // =0x61
	st1b	{ z5.h }, p0, [x21, x9]
	inch	x9
	cmp	x8, x9
	b.ne	.LBB0_29
.LBB0_30:
	mov	w9, #79                         // =0x4f
	mov	w10, #26                        // =0x1a
.LBB0_31:                               // =>This Inner Loop Header: Depth=1
	and	w11, w8, #0xff
	mul	w11, w11, w9
	lsr	w11, w11, #11
	msub	w11, w11, w10, w8
	add	w11, w11, #97
	strb	w11, [x21, x8]
	add	x8, x8, #1
	cmp	x8, #71
	b.ne	.LBB0_31
// %bb.32:
	adrp	x0, .L_MergedGlobals
	add	x0, x0, :lo12:.L_MergedGlobals
	bl	length
	mov	x9, x0
	mov	w0, #1                          // =0x1
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	mov	w8, #64                         // =0x40
	mov	w2, #6                          // =0x6
	//APP
	svc	#0
	//NO_APP
	mov	w10, #1                         // =0x1
	cmp	x9, #0
	mov	w0, #1                          // =0x1
	cinc	x2, x10, lt
	csel	x1, x20, x19, lt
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
.LBB0_33:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x11, x13
	cmp	x11, #9
	add	x12, x12, x10
	lsr	x15, x15, #3
	msub	w16, w15, w9, w11
	orr	w11, w16, #0x30
	strb	w11, [x14, x8]
	sub	x8, x8, #1
	mov	x11, x15
	b.hi	.LBB0_33
// %bb.34:
	add	x21, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x21, x8
	mov	w22, #1                         // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	adrp	x0, .L_MergedGlobals+69
	add	x0, x0, :lo12:.L_MergedGlobals+69
	bl	length
	mov	x9, x0
	cmp	x0, #0
	mov	w0, #1                          // =0x1
	adrp	x1, .L.str.5
	add	x1, x1, :lo12:.L.str.5
	mov	w8, #64                         // =0x40
	mov	w2, #6                          // =0x6
	//APP
	svc	#0
	//NO_APP
	csel	x1, x20, x19, lt
	mov	w0, #1                          // =0x1
	cinc	x2, x22, lt
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w8, #10                         // =0xa
	cneg	x13, x9, mi
	mov	x10, #4294967296                // =0x100000000
	mov	w9, #22                         // =0x16
	movk	x12, #52429
	mov	x11, #4294967296                // =0x100000000
	strb	w8, [sp, #31]
.LBB0_35:                               // =>This Inner Loop Header: Depth=1
	umulh	x14, x13, x12
	cmp	x13, #9
	add	x11, x11, x10
	lsr	x14, x14, #3
	msub	w15, w14, w8, w13
	orr	w13, w15, #0x30
	strb	w13, [x21, x9]
	sub	x9, x9, #1
	mov	x13, x14
	b.hi	.LBB0_35
// %bb.36:
	add	x21, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x21, x9
	mov	w22, #1                         // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	bl	smallest
	mov	w9, w0
	cmp	w0, #0
	mov	w0, #1                          // =0x1
	adrp	x1, .L.str.6
	add	x1, x1, :lo12:.L.str.6
	mov	w8, #64                         // =0x40
	mov	w2, #8                          // =0x8
	//APP
	svc	#0
	//NO_APP
	csel	x1, x20, x19, lt
	mov	w0, #1                          // =0x1
	cinc	x2, x22, lt
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w8, #10                         // =0xa
	cneg	w13, w9, mi
	mov	x10, #4294967296                // =0x100000000
	mov	w9, #22                         // =0x16
	movk	x12, #52429
	mov	x11, #4294967296                // =0x100000000
	strb	w8, [sp, #31]
.LBB0_37:                               // =>This Inner Loop Header: Depth=1
	umulh	x14, x13, x12
	cmp	x13, #9
	add	x11, x11, x10
	lsr	x14, x14, #3
	msub	w15, w14, w8, w13
	orr	w13, w15, #0x30
	strb	w13, [x21, x9]
	sub	x9, x9, #1
	mov	x13, x14
	b.hi	.LBB0_37
// %bb.38:
	add	x21, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x21, x9
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	bl	squeezed
	mov	w9, w0
	cmp	w0, #1
	b.lt	.LBB0_41
// %bb.39:
	mov	x10, xzr
	mov	w8, w9
	adrp	x11, .L_MergedGlobals+2040
	add	x11, x11, :lo12:.L_MergedGlobals+2040
.LBB0_40:                               // =>This Inner Loop Header: Depth=1
	ldrsw	x12, [x11], #4
	subs	x8, x8, #1
	sub	x12, x12, x10
	add	x10, x12, x10, lsl #5
	b.ne	.LBB0_40
	b	.LBB0_42
.LBB0_41:
	mov	x10, xzr
.LBB0_42:
	mov	w0, #1                          // =0x1
	adrp	x1, .L.str.7
	add	x1, x1, :lo12:.L.str.7
	mov	w8, #64                         // =0x40
	mov	w2, #4                          // =0x4
	//APP
	svc	#0
	//NO_APP
	mov	w11, #1                         // =0x1
	cmp	w9, #0
	mov	w0, #1                          // =0x1
	cinc	x2, x11, lt
	csel	x1, x20, x19, lt
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w8, #10                         // =0xa
	cneg	w14, w9, mi
	mov	x9, #4294967296                 // =0x100000000
	mov	w11, #22                        // =0x16
	movk	x13, #52429
	mov	x12, #4294967296                // =0x100000000
	strb	w8, [sp, #31]
.LBB0_43:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x12, x12, x9
	lsr	x15, x15, #3
	msub	w16, w15, w8, w14
	orr	w14, w16, #0x30
	strb	w14, [x21, x11]
	sub	x11, x11, #1
	mov	x14, x15
	b.hi	.LBB0_43
// %bb.44:
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x9, x11
	mov	w11, #1                         // =0x1
	cmp	x10, #0
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w0, #1                          // =0x1
	adrp	x1, .L.str.8
	add	x1, x1, :lo12:.L.str.8
	mov	w8, #64                         // =0x40
	mov	w2, #8                          // =0x8
	//APP
	svc	#0
	//NO_APP
	mov	w0, #1                          // =0x1
	cinc	x2, x11, lt
	csel	x1, x20, x19, lt
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w8, #10                         // =0xa
	cneg	x14, x10, mi
	mov	x11, #4294967296                // =0x100000000
	mov	w10, #22                        // =0x16
	movk	x13, #52429
	mov	x12, #4294967296                // =0x100000000
	strb	w8, [sp, #31]
.LBB0_45:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x12, x12, x11
	lsr	x15, x15, #3
	msub	w16, w15, w8, w14
	orr	w14, w16, #0x30
	strb	w14, [x9, x10]
	sub	x10, x10, #1
	mov	x14, x15
	b.hi	.LBB0_45
// %bb.46:
	add	x21, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x21, x10
	mov	w22, #1                         // =0x1
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	bl	horner
	fcvtzs	x9, s0, #16
	mov	w0, #1                          // =0x1
	adrp	x1, .L.str.9
	add	x1, x1, :lo12:.L.str.9
	mov	w8, #64                         // =0x40
	mov	w2, #6                          // =0x6
	//APP
	svc	#0
	//NO_APP
	mov	w8, #64                         // =0x40
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w0, #1                          // =0x1
	mov	x10, #4294967296                // =0x100000000
	movk	x12, #52429
	cmp	x9, #0
	mov	x11, #4294967296                // =0x100000000
	cinc	x2, x22, lt
	csel	x1, x20, x19, lt
	//APP
	svc	#0
	//NO_APP
	mov	w8, #10                         // =0xa
	cneg	x13, x9, mi
	mov	w9, #22                         // =0x16
	strb	w8, [sp, #31]
.LBB0_47:                               // =>This Inner Loop Header: Depth=1
	umulh	x14, x13, x12
	cmp	x13, #9
	add	x11, x11, x10
	lsr	x14, x14, #3
	msub	w15, w14, w8, w13
	orr	w13, w15, #0x30
	strb	w13, [x21, x9]
	sub	x9, x9, #1
	mov	x13, x14
	b.hi	.LBB0_47
// %bb.48:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x8, x9
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
	mov	w0, wzr
	ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #96
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.p2align	2                               // -- Begin function saxpy
	.type	saxpy,@function
saxpy:                                  // @saxpy
// %bb.0:
	rdvl	x8, #1
	mov	w10, #124                       // =0x7c
	ptrue	p0.s
	lsr	x8, x8, #4
	fmov	z0.s, #0.50000000
	mov	w11, #100                       // =0x64
	mov	x9, xzr
	mov	x12, #98                        // =0x62
	mul	x10, x8, x10
	adrp	x8, .L_MergedGlobals
	add	x8, x8, :lo12:.L_MergedGlobals
	and	x10, x10, x11
	mov	x11, #201                       // =0xc9
.LBB1_1:                                // =>This Inner Loop Header: Depth=1
	add	x13, x8, x9, lsl #2
	incw	x9
	cmp	x10, x9
	ld1w	{ z1.s }, p0/z, [x13, x11, lsl #2]
	ld1w	{ z2.s }, p0/z, [x13, x12, lsl #2]
	fmad	z1.s, p0/m, z0.s, z2.s
	st1w	{ z1.s }, p0, [x13, x12, lsl #2]
	b.ne	.LBB1_1
// %bb.2:
	fmov	s0, #0.50000000
	lsl	x9, x10, #2
.LBB1_3:                                // =>This Inner Loop Header: Depth=1
	add	x10, x8, x9
	add	x9, x9, #4
	ldr	s1, [x10, #804]
	ldr	s2, [x10, #392]
	cmp	x9, #412
	fmadd	s1, s1, s0, s2
	str	s1, [x10, #392]
	b.ne	.LBB1_3
// %bb.4:
	ret
.Lfunc_end1:
	.size	saxpy, .Lfunc_end1-saxpy
                                        // -- End function
	.p2align	2                               // -- Begin function above
	.type	above,@function
above:                                  // @above
// %bb.0:
	rdvl	x8, #1
	mov	w10, #126                       // =0x7e
	ptrue	p0.d
	lsr	x8, x8, #4
	mov	z0.d, #0                        // =0x0
	mov	w11, #102                       // =0x66
	mov	x9, xzr
	mul	x10, x8, x10
	mov	w8, #1000                       // =0x3e8
	mov	z1.d, x8
	mov	z2.d, z0.d
	adrp	x8, .L_MergedGlobals
	add	x8, x8, :lo12:.L_MergedGlobals
	and	x10, x10, x11
	mov	x11, #304                       // =0x130
.LBB2_1:                                // =>This Inner Loop Header: Depth=1
	add	x12, x8, x9, lsl #2
	incd	x9
	ld1sw	{ z3.d }, p0/z, [x12, x11, lsl #2]
	cmpgt	p1.d, p0/z, z3.d, z1.d
	cmp	x10, x9
	sel	z3.d, p1, z3.d, z0.d
	adr	z2.d, [z2.d, z3.d, uxtw]
	b.ne	.LBB2_1
// %bb.2:
	uaddv	d0, p0, z2.d
	lsl	x9, x10, #2
	fmov	x0, d0
.LBB2_3:                                // =>This Inner Loop Header: Depth=1
	add	x10, x8, x9
	add	x9, x9, #4
	ldr	w10, [x10, #1216]
	cmp	w10, #1000
	csel	w10, w10, wzr, gt
	cmp	x9, #412
	add	x0, x0, x10
	b.ne	.LBB2_3
// %bb.4:
	ret
.Lfunc_end2:
	.size	above, .Lfunc_end2-above
                                        // -- End function
	.p2align	2                               // -- Begin function dot
	.type	dot,@function
dot:                                    // @dot
// %bb.0:
	rdvl	x8, #1
	mov	w9, #124                        // =0x7c
	ptrue	p0.s
	lsr	x8, x8, #4
	mov	z0.s, #0                        // =0x0
	mov	w11, #100                       // =0x64
	mov	x10, xzr
	mov	w12, #83                        // =0x53
	mul	x9, x8, x9
	adrp	x8, .L_MergedGlobals
	add	x8, x8, :lo12:.L_MergedGlobals
	and	x9, x9, x11
	mov	w11, #80                        // =0x50
.LBB3_1:                                // =>This Inner Loop Header: Depth=1
	add	x13, x8, x10
	incw	x10
	ld1sb	{ z1.s }, p0/z, [x13, x11]
	ld1sb	{ z2.s }, p0/z, [x13, x12]
	cmp	x9, x10
	mla	z0.s, p0/m, z2.s, z1.s
	b.ne	.LBB3_1
// %bb.2:
	uaddv	d0, p0, z0.s
	cmp	x9, #100
	fmov	x0, d0
	b.eq	.LBB3_4
.LBB3_3:                                // =>This Inner Loop Header: Depth=1
	add	x10, x8, x9
	add	x9, x9, #1
	ldrsb	w11, [x10, #80]
	ldrsb	w10, [x10, #83]
	cmp	x9, #100
	madd	w0, w10, w11, w0
	b.ne	.LBB3_3
.LBB3_4:
                                        // kill: def $w0 killed $w0 killed $x0
	ret
.Lfunc_end3:
	.size	dot, .Lfunc_end3-dot
                                        // -- End function
	.p2align	2                               // -- Begin function gather
	.type	gather,@function
gather:                                 // @gather
// %bb.0:
	movi	d0, #0000000000000000
	mov	x8, xzr
	adrp	x9, .L_MergedGlobals
	add	x9, x9, :lo12:.L_MergedGlobals
.LBB4_1:                                // =>This Inner Loop Header: Depth=1
	add	x10, x9, x8
	add	x8, x8, #4
	ldr	w10, [x10, #1628]
	cmp	x8, #412
	add	x10, x9, x10, lsl #3
	ldr	d1, [x10, #2712]
	fadd	d0, d0, d1
	b.ne	.LBB4_1
// %bb.2:
	ret
.Lfunc_end4:
	.size	gather, .Lfunc_end4-gather
                                        // -- End function
	.p2align	2                               // -- Begin function scaled
	.type	scaled,@function
scaled:                                 // @scaled
// %bb.0:
	rdvl	x8, #1
	mov	w10, #124                       // =0x7c
	ptrue	p0.s
	lsr	x8, x8, #4
	mov	w11, #100                       // =0x64
	mov	x9, xzr
	mul	x8, x8, x10
	mov	w10, #18725                     // =0x4925
	movk	w10, #9362, lsl #16
	mov	z0.s, w10
	adrp	x10, .L_MergedGlobals+2040
	add	x10, x10, :lo12:.L_MergedGlobals+2040
	and	x8, x8, x11
	mov	x11, #-928                      // =0xfffffffffffffc60
.LBB5_1:                                // =>This Inner Loop Header: Depth=1
	add	x12, x10, x9, lsl #1
	ld1sh	{ z1.s }, p0/z, [x12, x11, lsl #1]
	mov	z2.d, z1.d
	cmplt	p1.s, p0/z, z1.s, #0
	subr	z1.s, z1.s, #0                  // =0x0
	and	z1.s, z1.s, #0xffff
	and	z2.s, z2.s, #0xffff
	umulh	z3.s, z1.s, z0.s
	mul	z2.s, z2.s, #7
	sub	z1.s, z1.s, z3.s
	usra	z3.s, z1.s, #1
	lsr	z1.s, z3.s, #2
	subr	z1.s, z1.s, #0                  // =0x0
	sel	z1.s, p1, z1.s, z2.s
	st1w	{ z1.s }, p0, [x10, x9, lsl #2]
	incw	x9
	cmp	x8, x9
	b.ne	.LBB5_1
// %bb.2:
	adrp	x9, .L_MergedGlobals
	add	x9, x9, :lo12:.L_MergedGlobals
	mov	w10, #9363                      // =0x2493
	b	.LBB5_4
.LBB5_3:                                //   in Loop: Header=BB5_4 Depth=1
	lsl	w12, w11, #3
	sub	w11, w12, w11
	add	x12, x9, x8, lsl #2
	add	x8, x8, #1
	cmp	x8, #103
	str	w11, [x12, #2040]
	b.eq	.LBB5_6
.LBB5_4:                                // =>This Inner Loop Header: Depth=1
	add	x11, x9, x8, lsl #1
	ldrsh	w12, [x11, #184]
	and	w11, w12, #0xffff
	tbz	w12, #31, .LBB5_3
// %bb.5:                               //   in Loop: Header=BB5_4 Depth=1
	neg	w11, w11
	and	w12, w11, #0xffff
	mul	w12, w12, w10
	lsr	w12, w12, #16
	sub	w11, w11, w12
	and	w11, w11, #0xfffe
	add	w11, w12, w11, lsr #1
	neg	w11, w11, lsr #2
	add	x12, x9, x8, lsl #2
	add	x8, x8, #1
	cmp	x8, #103
	str	w11, [x12, #2040]
	b.ne	.LBB5_4
.LBB5_6:
	ret
.Lfunc_end5:
	.size	scaled, .Lfunc_end5-scaled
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
	cmpeq	p2.b, p1/z, z0.b, #0
	b.ne	.LBB6_2
.LBB6_1:                                // =>This Inner Loop Header: Depth=1
	cntp	x9, p0, p1.b
	setffr
	add	x8, x9, x8
	ldff1b	{ z0.b }, p0/z, [x0, x8]
	rdffr	p1.b, p0/z
	cmpeq	p2.b, p1/z, z0.b, #0
	b.eq	.LBB6_1
.LBB6_2:
	brkb	p1.b, p0/z, p2.b
	cntp	x9, p0, p1.b
	add	x0, x9, x8
	ret
.Lfunc_end6:
	.size	length, .Lfunc_end6-length
                                        // -- End function
	.p2align	2                               // -- Begin function smallest
	.type	smallest,@function
smallest:                               // @smallest
// %bb.0:
	mov	z0.s, #0x7fffffff
	mov	x8, xzr
	mov	w9, #103                        // =0x67
	adrp	x10, .L_MergedGlobals
	add	x10, x10, :lo12:.L_MergedGlobals
	mov	x11, #304                       // =0x130
.LBB7_1:                                // =>This Inner Loop Header: Depth=1
	whilelt	p0.s, w8, w9
	add	x12, x10, x8, lsl #2
	incw	x8
	cmp	x8, #103
	ld1w	{ z1.s }, p0/z, [x12, x11, lsl #2]
	smin	z0.s, p0/m, z0.s, z1.s
	b.lo	.LBB7_1
// %bb.2:
	ptrue	p0.s
	sminv	s0, p0, z0.s
	fmov	w0, s0
	ret
.Lfunc_end7:
	.size	smallest, .Lfunc_end7-smallest
                                        // -- End function
	.p2align	2                               // -- Begin function squeezed
	.type	squeezed,@function
squeezed:                               // @squeezed
// %bb.0:
	ptrue	p0.s
	mov	x8, xzr
	mov	w0, wzr
	adrp	x9, .L_MergedGlobals
	add	x9, x9, :lo12:.L_MergedGlobals
	mov	w10, #103                       // =0x67
	mov	x11, #304                       // =0x130
	mov	x12, #510                       // =0x1fe
.LBB8_1:                                // =>This Inner Loop Header: Depth=1
	whilelt	p1.s, w8, w10
	add	x13, x9, x8, lsl #2
	add	x14, x9, w0, sxtw #2
	incw	x8
	ld1w	{ z0.s }, p1/z, [x13, x11, lsl #2]
	mov	z1.d, z0.d
	and	z1.s, z1.s, #0x1
	cmpne	p2.s, p1/z, z1.s, #0
	cmp	x8, #103
	cntp	x13, p1, p2.s
	compact	z0.s, p2, z0.s
	st1w	{ z0.s }, p0, [x14, x12, lsl #2]
	add	w0, w0, w13
	b.lo	.LBB8_1
// %bb.2:
	ret
.Lfunc_end8:
	.size	squeezed, .Lfunc_end8-squeezed
                                        // -- End function
	.p2align	2                               // -- Begin function horner
	.type	horner,@function
horner:                                 // @horner
// %bb.0:
	ptrue	p0.s
	mov	w8, #34917                      // =0x8865
	mov	w9, #43700                      // =0xaab4
	movk	w8, #15368, lsl #16
	movk	w9, #15658, lsl #16
	fmov	z2.s, #0.75000000
	mov	z0.s, w8
	mov	z1.s, w9
	mov	w8, #43693                      // =0xaaad
	movk	w8, #15914, lsl #16
	fmad	z0.s, p0/m, z2.s, z1.s
	mov	z1.s, w8
	cntw	x8
	fmad	z0.s, p0/m, z2.s, z1.s
	fmov	z1.s, #0.50000000
	fmad	z0.s, p0/m, z2.s, z1.s
	fmov	z1.s, #1.00000000
	fmad	z0.s, p0/m, z2.s, z1.s
	fmad	z0.s, p0/m, z2.s, z1.s
	ucvtf	s1, x8
	faddv	s0, p0, z0.s
	fdiv	s0, s0, s1
	ret
.Lfunc_end9:
	.size	horner, .Lfunc_end9-horner
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"saxpy"
	.size	.L.str, 6

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"above"
	.size	.L.str.1, 6

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"dot"
	.size	.L.str.2, 4

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"gather"
	.size	.L.str.3, 7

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

	.type	.L_MergedGlobals,@object        // @_MergedGlobals
	.local	.L_MergedGlobals
	.comm	.L_MergedGlobals,3536,8
.set main.text, .L_MergedGlobals
	.size	main.text, 80
.set bytes, .L_MergedGlobals+80
	.size	bytes, 103
.set shorts, .L_MergedGlobals+184
	.size	shorts, 206
.set main.sums, .L_MergedGlobals+392
	.size	main.sums, 412
.set floats, .L_MergedGlobals+804
	.size	floats, 412
.set ints, .L_MergedGlobals+1216
	.size	ints, 412
.set picks, .L_MergedGlobals+1628
	.size	picks, 412
.set main.work, .L_MergedGlobals+2040
	.size	main.work, 668
.set doubles, .L_MergedGlobals+2712
	.size	doubles, 824
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym .L_MergedGlobals

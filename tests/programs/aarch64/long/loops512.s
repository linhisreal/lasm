# exit: 0
# vector-bits: 512
	.text
	.file	"loops512.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	str	d8, [sp, #-64]!                 // 8-byte Folded Spill
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, #8]              // 16-byte Folded Spill
	str	x23, [sp, #24]                  // 8-byte Folded Spill
	stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
	add	x29, sp, #8
	.cfi_def_cfa w29, 56
	.cfi_offset w19, -8
	.cfi_offset w20, -16
	.cfi_offset w21, -24
	.cfi_offset w22, -32
	.cfi_offset w23, -40
	.cfi_offset w30, -48
	.cfi_offset w29, -56
	.cfi_offset b8, -64
	bl	iota
	bl	dot
	fmov	s8, s0
	bl	isum
	mov	w19, w0
	bl	bsum
	mov	w20, w0
	bl	cond
	mov	w21, w0
	bl	mx
	add	w8, w19, w20
	add	w9, w21, w0
	add	w23, w8, w9
	bl	conv
	bl	toint
	bl	widen
	bl	blend
	bl	gather
	bl	clampf
	bl	sqd
	bl	deint
	bl	dot
	fadd	s8, s0, s8
	bl	isum
	mov	w19, w0
	bl	bsum
	mov	w20, w0
	bl	cond
	mov	w21, w0
	bl	mx
	add	w8, w19, w20
	mov	w22, w0
	add	w8, w8, w21
	add	w19, w8, w23
	bl	conv
	bl	toint
	bl	widen
	bl	blend
	bl	gather
	bl	clampf
	bl	sqd
	bl	deint
	adrp	x8, fc+20
	adrp	x9, fa+16
	fcvt	d0, s8
	ldr	s1, [x8, :lo12:fc+20]
	ldr	s2, [x9, :lo12:fa+16]
	adrp	x8, ib+28
	ldr	w2, [x8, :lo12:ib+28]
	adrp	x8, la+72
	adrp	x9, bb+11
	fcvt	d1, s1
	fcvt	d3, s2
	adrp	x10, db+24
	ldr	x3, [x8, :lo12:la+72]
	ldrb	w4, [x9, :lo12:bb+11]
	ldr	d2, [x10, :lo12:db+24]
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	add	w1, w19, w22
	bl	printf
	mov	w0, wzr
	.cfi_def_cfa wsp, 64
	ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
	ldr	x23, [sp, #24]                  // 8-byte Folded Reload
	ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
	ldp	x29, x30, [sp, #8]              // 16-byte Folded Reload
	ldr	d8, [sp], #64                   // 8-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w30
	.cfi_restore w29
	.cfi_restore b8
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function iota
	.type	iota,@function
iota:                                   // @iota
	.cfi_startproc
// %bb.0:
	index	z1.d, #0, #1
	ptrue	p0.d
	cntd	x11
	adrp	x9, ia
	add	x9, x9, :lo12:ia
	mov	z0.d, x11
	adrp	x11, ib
	add	x11, x11, :lo12:ib
	adrp	x13, fa
	add	x13, x13, :lo12:fa
	adrp	x15, fb
	add	x15, x15, :lo12:fb
	adrp	x0, ba
	add	x0, x0, :lo12:ba
	adrp	x2, sa
	add	x2, x2, :lo12:sa
	adrp	x3, idx
	add	x3, x3, :lo12:idx
	fmov	z2.s, #0.25000000
	mov	z7.d, z1.d
	mov	z16.d, z1.d
	mov	z6.d, z1.d
	mov	z3.d, z1.d
	mov	x10, x9
	mov	x12, x11
	mov	x14, x13
	mov	x16, x15
	adrp	x17, da
	add	x17, x17, :lo12:da
	mov	x1, x0
	mov	x4, x2
	mov	x5, x3
	mov	x8, xzr
	inch	x10
	inch	x12
	inch	x14
	inch	x16
	addvl	x18, x17, #1
	incd	x1
	incw	x4
	inch	x5
.LBB1_1:                                // =>This Inner Loop Header: Depth=1
	add	z4.d, z7.d, z0.d
	st1w	{ z7.d }, p0, [x11, x8, lsl #2]
	movprfx	z18, z7
	scvtf	z18.s, p0/m, z7.s
	scvtf	z7.d, p0/m, z7.s
	add	z5.d, z1.d, z0.d
	add	z17.d, z16.d, z0.d
	st1b	{ z16.d }, p0, [x0, x8]
	add	z16.d, z3.d, z0.d
	mul	z1.d, z1.d, #7
	mul	z3.d, z3.d, #17
	st1h	{ z6.d }, p0, [x2, x8, lsl #1]
	add	z6.d, z6.d, z0.d
	st1w	{ z4.d }, p0, [x12, x8, lsl #2]
	movprfx	z19, z4
	scvtf	z19.s, p0/m, z4.s
	movprfx	z20, z4
	scvtf	z20.d, p0/m, z4.s
	st1d	{ z7.d }, p0, [x17, x8, lsl #3]
	mov	z7.d, z5.d
	add	z21.d, z16.d, z0.d
	mul	z16.d, z16.d, #17
	eor	z1.d, z1.d, #0x3
	st1h	{ z6.d }, p0, [x4, x8, lsl #1]
	and	z3.d, z3.d, #0x3ff
	add	z6.d, z6.d, z0.d
	st1b	{ z17.d }, p0, [x1, x8]
	mul	z7.d, z7.d, #7
	st1w	{ z18.d }, p0, [x13, x8, lsl #2]
	st1w	{ z1.d }, p0, [x9, x8, lsl #2]
	movprfx	z1, z18
	fmul	z1.s, p0/m, z1.s, z2.s
	movprfx	z18, z19
	fmul	z18.s, p0/m, z18.s, z2.s
	and	z16.d, z16.d, #0x3ff
	st1w	{ z3.d }, p0, [x3, x8, lsl #2]
	mov	z3.d, z21.d
	st1w	{ z1.d }, p0, [x15, x8, lsl #2]
	add	z1.d, z5.d, z0.d
	eor	z7.d, z7.d, #0x3
	st1w	{ z19.d }, p0, [x14, x8, lsl #2]
	st1w	{ z16.d }, p0, [x5, x8, lsl #2]
	add	z16.d, z17.d, z0.d
	st1d	{ z20.d }, p0, [x18, x8, lsl #3]
	st1w	{ z7.d }, p0, [x10, x8, lsl #2]
	add	z7.d, z4.d, z0.d
	st1w	{ z18.d }, p0, [x16, x8, lsl #2]
	incw	x8
	cmp	x8, #1024
	b.ne	.LBB1_1
// %bb.2:
	ret
.Lfunc_end1:
	.size	iota, .Lfunc_end1-iota
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function dot
	.type	dot,@function
dot:                                    // @dot
	.cfi_startproc
// %bb.0:
	ptrue	p0.s
	mov	z0.s, #0                        // =0x0
	adrp	x9, fa
	add	x9, x9, :lo12:fa
	adrp	x10, fb
	add	x10, x10, :lo12:fb
	mov	x8, xzr
	addvl	x11, x9, #1
	addvl	x12, x10, #1
	mov	z1.d, z0.d
.LBB2_1:                                // =>This Inner Loop Header: Depth=1
	ld1w	{ z2.s }, p0/z, [x9, x8, lsl #2]
	ld1w	{ z3.s }, p0/z, [x11, x8, lsl #2]
	ld1w	{ z4.s }, p0/z, [x10, x8, lsl #2]
	ld1w	{ z5.s }, p0/z, [x12, x8, lsl #2]
	inch	x8
	cmp	x8, #1024
	fmla	z0.s, p0/m, z4.s, z2.s
	fmla	z1.s, p0/m, z5.s, z3.s
	b.ne	.LBB2_1
// %bb.2:
	fadd	z0.s, z1.s, z0.s
	faddv	s0, p0, z0.s
                                        // kill: def $s0 killed $s0 killed $z0
	ret
.Lfunc_end2:
	.size	dot, .Lfunc_end2-dot
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function isum
	.type	isum,@function
isum:                                   // @isum
	.cfi_startproc
// %bb.0:
	ptrue	p0.s
	mov	z0.s, #0                        // =0x0
	adrp	x9, ia
	add	x9, x9, :lo12:ia
	adrp	x10, ib
	add	x10, x10, :lo12:ib
	mov	x8, xzr
	addvl	x11, x9, #1
	addvl	x12, x10, #1
	mov	z1.d, z0.d
.LBB3_1:                                // =>This Inner Loop Header: Depth=1
	ld1w	{ z2.s }, p0/z, [x9, x8, lsl #2]
	ld1w	{ z3.s }, p0/z, [x11, x8, lsl #2]
	ld1w	{ z4.s }, p0/z, [x10, x8, lsl #2]
	ld1w	{ z5.s }, p0/z, [x12, x8, lsl #2]
	inch	x8
	cmp	x8, #1024
	mla	z0.s, p0/m, z4.s, z2.s
	mla	z1.s, p0/m, z5.s, z3.s
	b.ne	.LBB3_1
// %bb.2:
	add	z0.s, z1.s, z0.s
	uaddv	d0, p0, z0.s
	fmov	x0, d0
                                        // kill: def $w0 killed $w0 killed $x0
	ret
.Lfunc_end3:
	.size	isum, .Lfunc_end3-isum
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function bsum
	.type	bsum,@function
bsum:                                   // @bsum
	.cfi_startproc
// %bb.0:
	ptrue	p0.s
	mov	z0.s, #0                        // =0x0
	adrp	x9, ba
	add	x9, x9, :lo12:ba
	mov	x8, xzr
	mov	x10, x9
	mov	z1.d, z0.d
	incw	x10
.LBB4_1:                                // =>This Inner Loop Header: Depth=1
	ld1b	{ z2.s }, p0/z, [x9, x8]
	ld1b	{ z3.s }, p0/z, [x10, x8]
	inch	x8
	cmp	x8, #1024
	add	z0.s, z0.s, z2.s
	add	z1.s, z1.s, z3.s
	b.ne	.LBB4_1
// %bb.2:
	add	z0.s, z1.s, z0.s
	uaddv	d0, p0, z0.s
	fmov	x0, d0
                                        // kill: def $w0 killed $w0 killed $x0
	ret
.Lfunc_end4:
	.size	bsum, .Lfunc_end4-bsum
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function cond
	.type	cond,@function
cond:                                   // @cond
	.cfi_startproc
// %bb.0:
	ptrue	p0.s
	mov	z0.s, #0                        // =0x0
	adrp	x9, ia
	add	x9, x9, :lo12:ia
	adrp	x10, ib
	add	x10, x10, :lo12:ib
	mov	x8, xzr
	addvl	x11, x9, #1
	addvl	x12, x10, #1
	mov	z1.d, z0.d
.LBB5_1:                                // =>This Inner Loop Header: Depth=1
	ld1w	{ z2.s }, p0/z, [x9, x8, lsl #2]
	ld1w	{ z3.s }, p0/z, [x11, x8, lsl #2]
	ld1w	{ z4.s }, p0/z, [x10, x8, lsl #2]
	ld1w	{ z5.s }, p0/z, [x12, x8, lsl #2]
	inch	x8
	cmplt	p1.s, p0/z, z2.s, #6
	cmplt	p2.s, p0/z, z3.s, #6
	add	z2.s, z0.s, z4.s
	add	z3.s, z1.s, z5.s
	cmp	x8, #1024
	sel	z0.s, p1, z0.s, z2.s
	sel	z1.s, p2, z1.s, z3.s
	b.ne	.LBB5_1
// %bb.2:
	add	z0.s, z1.s, z0.s
	uaddv	d0, p0, z0.s
	fmov	x0, d0
                                        // kill: def $w0 killed $w0 killed $x0
	ret
.Lfunc_end5:
	.size	cond, .Lfunc_end5-cond
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function mx
	.type	mx,@function
mx:                                     // @mx
	.cfi_startproc
// %bb.0:
	ptrue	p0.s
	adrp	x9, ia
	add	x9, x9, :lo12:ia
	mov	x8, xzr
	addvl	x10, x9, #1
	ld1rw	{ z0.s }, p0/z, [x9]
	mov	z1.d, z0.d
.LBB6_1:                                // =>This Inner Loop Header: Depth=1
	ld1w	{ z2.s }, p0/z, [x9, x8, lsl #2]
	ld1w	{ z3.s }, p0/z, [x10, x8, lsl #2]
	inch	x8
	cmp	x8, #1024
	smax	z0.s, p0/m, z0.s, z2.s
	smax	z1.s, p0/m, z1.s, z3.s
	b.ne	.LBB6_1
// %bb.2:
	smax	z0.s, p0/m, z0.s, z1.s
	smaxv	s0, p0, z0.s
	fmov	w0, s0
	ret
.Lfunc_end6:
	.size	mx, .Lfunc_end6-mx
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function conv
	.type	conv,@function
conv:                                   // @conv
	.cfi_startproc
// %bb.0:
	ptrue	p0.s
	adrp	x9, ia
	add	x9, x9, :lo12:ia
	fmov	z0.s, #0.50000000
	adrp	x11, fc
	add	x11, x11, :lo12:fc
	fmov	z1.s, #1.00000000
	mov	x8, xzr
	addvl	x10, x9, #1
	addvl	x12, x11, #1
.LBB7_1:                                // =>This Inner Loop Header: Depth=1
	ld1w	{ z2.s }, p0/z, [x9, x8, lsl #2]
	ld1w	{ z3.s }, p0/z, [x10, x8, lsl #2]
	scvtf	z2.s, p0/m, z2.s
	scvtf	z3.s, p0/m, z3.s
	fmad	z2.s, p0/m, z0.s, z1.s
	fmad	z3.s, p0/m, z0.s, z1.s
	st1w	{ z2.s }, p0, [x11, x8, lsl #2]
	st1w	{ z3.s }, p0, [x12, x8, lsl #2]
	inch	x8
	cmp	x8, #1024
	b.ne	.LBB7_1
// %bb.2:
	ret
.Lfunc_end7:
	.size	conv, .Lfunc_end7-conv
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function toint
	.type	toint,@function
toint:                                  // @toint
	.cfi_startproc
// %bb.0:
	ptrue	p0.s
	adrp	x9, fa
	add	x9, x9, :lo12:fa
	adrp	x11, ib
	add	x11, x11, :lo12:ib
	mov	x8, xzr
	addvl	x10, x9, #1
	addvl	x12, x11, #1
.LBB8_1:                                // =>This Inner Loop Header: Depth=1
	ld1w	{ z0.s }, p0/z, [x9, x8, lsl #2]
	ld1w	{ z1.s }, p0/z, [x10, x8, lsl #2]
	fcvtzs	z0.s, p0/m, z0.s
	fcvtzs	z1.s, p0/m, z1.s
	and	z0.s, z0.s, #0xff
	and	z1.s, z1.s, #0xff
	st1w	{ z0.s }, p0, [x11, x8, lsl #2]
	st1w	{ z1.s }, p0, [x12, x8, lsl #2]
	inch	x8
	cmp	x8, #1024
	b.ne	.LBB8_1
// %bb.2:
	ret
.Lfunc_end8:
	.size	toint, .Lfunc_end8-toint
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function widen
	.type	widen,@function
widen:                                  // @widen
	.cfi_startproc
// %bb.0:
	ptrue	p0.d
	adrp	x9, ia
	add	x9, x9, :lo12:ia
	adrp	x10, sa
	add	x10, x10, :lo12:sa
	mov	z0.d, #3                        // =0x3
	mov	x11, x9
	mov	x12, x10
	adrp	x13, la
	add	x13, x13, :lo12:la
	mov	x8, xzr
	inch	x11
	incw	x12
	addvl	x14, x13, #1
.LBB9_1:                                // =>This Inner Loop Header: Depth=1
	ld1sw	{ z1.d }, p0/z, [x9, x8, lsl #2]
	ld1sh	{ z2.d }, p0/z, [x10, x8, lsl #1]
	ld1sw	{ z3.d }, p0/z, [x11, x8, lsl #2]
	ld1sh	{ z4.d }, p0/z, [x12, x8, lsl #1]
	mad	z1.d, p0/m, z0.d, z2.d
	movprfx	z2, z4
	mla	z2.d, p0/m, z3.d, z0.d
	st1d	{ z1.d }, p0, [x13, x8, lsl #3]
	st1d	{ z2.d }, p0, [x14, x8, lsl #3]
	incw	x8
	cmp	x8, #1024
	b.ne	.LBB9_1
// %bb.2:
	ret
.Lfunc_end9:
	.size	widen, .Lfunc_end9-widen
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function blend
	.type	blend,@function
blend:                                  // @blend
	.cfi_startproc
// %bb.0:
	ptrue	p0.h
	adrp	x9, ba
	add	x9, x9, :lo12:ba
	mov	z0.h, #3                        // =0x3
	adrp	x11, bb
	add	x11, x11, :lo12:bb
	mov	x10, x9
	mov	x12, x11
	mov	x8, xzr
	inch	x10
	inch	x12
.LBB10_1:                               // =>This Inner Loop Header: Depth=1
	ld1b	{ z1.h }, p0/z, [x9, x8]
	ld1b	{ z2.h }, p0/z, [x11, x8]
	ld1b	{ z3.h }, p0/z, [x10, x8]
	ld1b	{ z4.h }, p0/z, [x12, x8]
	mad	z1.h, p0/m, z0.h, z2.h
	movprfx	z2, z4
	mla	z2.h, p0/m, z3.h, z0.h
	lsr	z2.h, z2.h, #2
	lsr	z1.h, z1.h, #2
	st1b	{ z1.h }, p0, [x11, x8]
	st1b	{ z2.h }, p0, [x12, x8]
	addvl	x8, x8, #1
	cmp	x8, #1024
	b.ne	.LBB10_1
// %bb.2:
	ret
.Lfunc_end10:
	.size	blend, .Lfunc_end10-blend
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function gather
	.type	gather,@function
gather:                                 // @gather
	.cfi_startproc
// %bb.0:
	mov	x8, xzr
	adrp	x9, idx
	add	x9, x9, :lo12:idx
	adrp	x10, ia
	add	x10, x10, :lo12:ia
	adrp	x11, ib
	add	x11, x11, :lo12:ib
.LBB11_1:                               // =>This Inner Loop Header: Depth=1
	add	x12, x9, x8
	add	x14, x11, x8
	add	x8, x8, #8
	ldpsw	x13, x12, [x12]
	cmp	x8, #1, lsl #12                 // =4096
	ldr	w13, [x10, x13, lsl #2]
	ldr	w12, [x10, x12, lsl #2]
	stp	w13, w12, [x14]
	b.ne	.LBB11_1
// %bb.2:
	ret
.Lfunc_end11:
	.size	gather, .Lfunc_end11-gather
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function clampf
	.type	clampf,@function
clampf:                                 // @clampf
	.cfi_startproc
// %bb.0:
	ptrue	p0.s
	adrp	x9, fa
	add	x9, x9, :lo12:fa
	fmov	z0.s, #1.00000000
	adrp	x11, fc
	add	x11, x11, :lo12:fc
	mov	x8, xzr
	addvl	x10, x9, #1
	addvl	x12, x11, #1
.LBB12_1:                               // =>This Inner Loop Header: Depth=1
	ld1w	{ z1.s }, p0/z, [x9, x8, lsl #2]
	ld1w	{ z2.s }, p0/z, [x10, x8, lsl #2]
	fcmge	p1.s, p0/z, z0.s, z1.s
	fcmge	p2.s, p0/z, z0.s, z2.s
	fcmge	p3.s, p1/z, z1.s, #0.0
	fcmge	p4.s, p2/z, z2.s, #0.0
	fcmlt	p1.s, p1/z, z1.s, #0.0
	fcmlt	p2.s, p2/z, z2.s, #0.0
	sel	z1.s, p3, z1.s, z0.s
	sel	z2.s, p4, z2.s, z0.s
	mov	z1.s, p1/m, #0                  // =0x0
	mov	z2.s, p2/m, #0                  // =0x0
	st1w	{ z1.s }, p0, [x11, x8, lsl #2]
	st1w	{ z2.s }, p0, [x12, x8, lsl #2]
	inch	x8
	cmp	x8, #1024
	b.ne	.LBB12_1
// %bb.2:
	ret
.Lfunc_end12:
	.size	clampf, .Lfunc_end12-clampf
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function sqd
	.type	sqd,@function
sqd:                                    // @sqd
	.cfi_startproc
// %bb.0:
	ptrue	p0.d
	adrp	x9, da
	add	x9, x9, :lo12:da
	adrp	x11, db
	add	x11, x11, :lo12:db
	mov	x8, xzr
	addvl	x10, x9, #1
	addvl	x12, x11, #1
.LBB13_1:                               // =>This Inner Loop Header: Depth=1
	ld1d	{ z0.d }, p0/z, [x9, x8, lsl #3]
	movprfx	z1, z0
	fsqrt	z1.d, p0/m, z0.d
	ld1d	{ z2.d }, p0/z, [x10, x8, lsl #3]
	movprfx	z3, z2
	fsqrt	z3.d, p0/m, z2.d
	fadd	z0.d, p0/m, z0.d, #1.0
	fdivr	z0.d, p0/m, z0.d, z1.d
	movprfx	z1, z2
	fadd	z1.d, p0/m, z1.d, #1.0
	fdivr	z1.d, p0/m, z1.d, z3.d
	st1d	{ z0.d }, p0, [x11, x8, lsl #3]
	st1d	{ z1.d }, p0, [x12, x8, lsl #3]
	incw	x8
	cmp	x8, #1024
	b.ne	.LBB13_1
// %bb.2:
	ret
.Lfunc_end13:
	.size	sqd, .Lfunc_end13-sqd
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function deint
	.type	deint,@function
deint:                                  // @deint
	.cfi_startproc
// %bb.0:
	ptrue	p0.s
	adrp	x9, fa
	add	x9, x9, :lo12:fa
	mov	x8, xzr
	addvl	x10, x9, #1
	adrp	x11, fb
	add	x11, x11, :lo12:fb
.LBB14_1:                               // =>This Inner Loop Header: Depth=1
	ld2w	{ z0.s, z1.s }, p0/z, [x11]
	ld2w	{ z2.s, z3.s }, p0/z, [x11, #2, mul vl]
	addvl	x11, x11, #4
	fmul	z4.s, z0.s, z0.s
	movprfx	z0, z4
	fmla	z0.s, p0/m, z1.s, z1.s
	st1w	{ z0.s }, p0, [x9, x8, lsl #2]
	fmul	z5.s, z2.s, z2.s
	movprfx	z1, z5
	fmla	z1.s, p0/m, z3.s, z3.s
	st1w	{ z1.s }, p0, [x10, x8, lsl #2]
	inch	x8
	cmp	x8, #512
	b.ne	.LBB14_1
// %bb.2:
	ret
.Lfunc_end14:
	.size	deint, .Lfunc_end14-deint
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%g %d %g %d %ld %d %g %g\n"
	.size	.L.str, 26

	.type	fc,@object                      // @fc
	.bss
	.globl	fc
	.p2align	2, 0x0
fc:
	.zero	4096
	.size	fc, 4096

	.type	ib,@object                      // @ib
	.globl	ib
	.p2align	2, 0x0
ib:
	.zero	4096
	.size	ib, 4096

	.type	la,@object                      // @la
	.globl	la
	.p2align	3, 0x0
la:
	.zero	8192
	.size	la, 8192

	.type	bb,@object                      // @bb
	.globl	bb
bb:
	.zero	1024
	.size	bb, 1024

	.type	db,@object                      // @db
	.globl	db
	.p2align	3, 0x0
db:
	.zero	8192
	.size	db, 8192

	.type	fa,@object                      // @fa
	.globl	fa
	.p2align	2, 0x0
fa:
	.zero	4096
	.size	fa, 4096

	.type	fb,@object                      // @fb
	.globl	fb
	.p2align	2, 0x0
fb:
	.zero	4096
	.size	fb, 4096

	.type	da,@object                      // @da
	.globl	da
	.p2align	3, 0x0
da:
	.zero	8192
	.size	da, 8192

	.type	ia,@object                      // @ia
	.globl	ia
	.p2align	2, 0x0
ia:
	.zero	4096
	.size	ia, 4096

	.type	ba,@object                      // @ba
	.globl	ba
ba:
	.zero	1024
	.size	ba, 1024

	.type	sa,@object                      // @sa
	.globl	sa
	.p2align	1, 0x0
sa:
	.zero	2048
	.size	sa, 2048

	.type	idx,@object                     // @idx
	.globl	idx
	.p2align	2, 0x0
idx:
	.zero	4096
	.size	idx, 4096

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

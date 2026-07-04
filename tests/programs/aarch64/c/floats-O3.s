# exit: 0
	.text
	.file	"floats.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	adrp	x8, .L_MergedGlobals+40
	add	x8, x8, :lo12:.L_MergedGlobals+40
	mov	w9, #10                         // =0xa
	ldr	d2, [x8, #32]
	ldr	d6, [x8, #40]
	ldr	d3, [x8, #48]
	ldr	d16, [x8, #56]
	ldr	d5, [x8, #64]
	ldr	d20, [x8, #72]
	fadd	d7, d2, d6
	ldr	s0, [x8]
	ldr	s1, [x8, #4]
	fmul	d19, d16, d16
	ldr	s4, [x8, #8]
	ldr	s17, [x8, #12]
	str	d19, [sp, #-32]!
	fmov	x12, d7
	ldr	d7, [sp]
	ldr	d18, [sp]
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x11, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x13, #52429
	add	x14, sp, #8
	mov	x10, #4294967296                // =0x100000000
	strb	w9, [sp, #31]
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	umulh	x15, x12, x13
	cmp	x12, #9
	add	x10, x10, x11
	lsr	x15, x15, #3
	msub	w16, w15, w9, w12
	orr	w12, w16, #0x30
	strb	w12, [x14, x8]
	sub	x8, x8, #1
	mov	x12, x15
	b.hi	.LBB0_1
// %bb.2:
	fsub	d21, d2, d3
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x10, #32
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w10, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	fmov	x14, d21
	movk	x13, #52429
	mov	x11, #4294967296                // =0x100000000
	strb	w10, [sp, #31]
.LBB0_3:                                // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x11, x11, x12
	lsr	x15, x15, #3
	msub	w16, w15, w10, w14
	orr	w14, w16, #0x30
	strb	w14, [x9, x8]
	sub	x8, x8, #1
	mov	x14, x15
	b.hi	.LBB0_3
// %bb.4:
	fmul	d21, d2, d3
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x11, #32
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w11, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	fmov	x14, d21
	movk	x13, #52429
	mov	x10, #4294967296                // =0x100000000
	strb	w11, [sp, #31]
.LBB0_5:                                // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x10, x10, x12
	lsr	x15, x15, #3
	msub	w16, w15, w11, w14
	orr	w14, w16, #0x30
	strb	w14, [x9, x8]
	sub	x8, x8, #1
	mov	x14, x15
	b.hi	.LBB0_5
// %bb.6:
	fdiv	d21, d3, d20
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x10, #32
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w10, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x13, #52429
	mov	x11, #4294967296                // =0x100000000
	strb	w10, [sp, #31]
	fmov	x14, d21
.LBB0_7:                                // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x11, x11, x12
	lsr	x15, x15, #3
	msub	w16, w15, w10, w14
	orr	w14, w16, #0x30
	strb	w14, [x9, x8]
	sub	x8, x8, #1
	mov	x14, x15
	b.hi	.LBB0_7
// %bb.8:
	fmadd	d21, d2, d6, d3
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x11, #32
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w10, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	fmov	x14, d21
	movk	x13, #52429
	mov	x11, #4294967296                // =0x100000000
	strb	w10, [sp, #31]
.LBB0_9:                                // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x11, x11, x12
	lsr	x15, x15, #3
	msub	w16, w15, w10, w14
	orr	w14, w16, #0x30
	strb	w14, [x9, x8]
	sub	x8, x8, #1
	mov	x14, x15
	b.hi	.LBB0_9
// %bb.10:
	fnmadd	d21, d2, d6, d3
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x11, #32
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w11, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	fmov	x14, d21
	movk	x13, #52429
	mov	x10, #4294967296                // =0x100000000
	strb	w11, [sp, #31]
.LBB0_11:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x10, x10, x12
	lsr	x15, x15, #3
	msub	w16, w15, w11, w14
	orr	w14, w16, #0x30
	strb	w14, [x9, x8]
	sub	x8, x8, #1
	mov	x14, x15
	b.hi	.LBB0_11
// %bb.12:
	fsqrt	d20, d20
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x10, #32
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w8, #10                         // =0xa
	mov	x11, #4294967296                // =0x100000000
	mov	w10, #22                        // =0x16
	movk	x13, #52429
	mov	x12, #4294967296                // =0x100000000
	strb	w8, [sp, #31]
	fmov	x14, d20
.LBB0_13:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x12, x12, x11
	lsr	x15, x15, #3
	msub	w16, w15, w8, w14
	orr	w14, w16, #0x30
	strb	w14, [x9, x10]
	sub	x10, x10, #1
	mov	x14, x15
	b.hi	.LBB0_13
// %bb.14:
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x9, x10
	fmov	x10, d6
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w8, #10                         // =0xa
	mov	x11, #4294967296                // =0x100000000
	movk	x13, #52429
	and	x14, x10, #0x7fffffffffffffff
	mov	w10, #22                        // =0x16
	mov	x12, #4294967296                // =0x100000000
	strb	w8, [sp, #31]
.LBB0_15:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x12, x12, x11
	lsr	x15, x15, #3
	msub	w16, w15, w8, w14
	orr	w14, w16, #0x30
	strb	w14, [x9, x10]
	sub	x10, x10, #1
	mov	x14, x15
	b.hi	.LBB0_15
// %bb.16:
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x9, x10
	fmov	x10, d5
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w8, #10                         // =0xa
	mov	x11, #4294967296                // =0x100000000
	movk	x13, #52429
	eor	x14, x10, #0x8000000000000000
	mov	w10, #22                        // =0x16
	mov	x12, #4294967296                // =0x100000000
	strb	w8, [sp, #31]
.LBB0_17:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x12, x12, x11
	lsr	x15, x15, #3
	msub	w16, w15, w8, w14
	orr	w14, w16, #0x30
	strb	w14, [x9, x10]
	sub	x10, x10, #1
	mov	x14, x15
	b.hi	.LBB0_17
// %bb.18:
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	fmov	x14, d19
	add	x8, x9, x10
	asr	x2, x12, #32
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w10, #10                        // =0xa
	mov	x11, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x13, #52429
	mov	x12, #4294967296                // =0x100000000
	strb	w10, [sp, #31]
.LBB0_19:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x12, x12, x11
	lsr	x15, x15, #3
	msub	w16, w15, w10, w14
	orr	w14, w16, #0x30
	strb	w14, [x9, x8]
	sub	x8, x8, #1
	mov	x14, x15
	b.hi	.LBB0_19
// %bb.20:
	fsub	d7, d7, d18
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x12, #32
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w10, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	fmov	x14, d7
	movk	x13, #52429
	mov	x11, #4294967296                // =0x100000000
	strb	w10, [sp, #31]
.LBB0_21:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x11, x11, x12
	lsr	x15, x15, #3
	msub	w16, w15, w10, w14
	orr	w14, w16, #0x30
	strb	w14, [x9, x8]
	sub	x8, x8, #1
	mov	x14, x15
	b.hi	.LBB0_21
// %bb.22:
	fadd	s18, s0, s1
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x11, #32
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w11, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	fmov	w13, s18
	movk	x14, #52429
	mov	x10, #4294967296                // =0x100000000
	strb	w11, [sp, #31]
.LBB0_23:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x13, x14
	cmp	x13, #9
	add	x10, x10, x12
	lsr	x15, x15, #3
	msub	w16, w15, w11, w13
	orr	w13, w16, #0x30
	strb	w13, [x9, x8]
	sub	x8, x8, #1
	mov	x13, x15
	b.hi	.LBB0_23
// %bb.24:
	fnmsub	s18, s0, s4, s1
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x10, #32
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w11, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	fmov	w13, s18
	movk	x14, #52429
	mov	x10, #4294967296                // =0x100000000
	strb	w11, [sp, #31]
.LBB0_25:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x13, x14
	cmp	x13, #9
	add	x10, x10, x12
	lsr	x15, x15, #3
	msub	w16, w15, w11, w13
	orr	w13, w16, #0x30
	strb	w13, [x9, x8]
	sub	x8, x8, #1
	mov	x13, x15
	b.hi	.LBB0_25
// %bb.26:
	fmov	s18, #3.00000000
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x10, #32
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	fdiv	s18, s4, s18
	mov	w11, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x14, #52429
	mov	x10, #4294967296                // =0x100000000
	strb	w11, [sp, #31]
	fmov	w13, s18
.LBB0_27:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x13, x14
	cmp	x13, #9
	add	x10, x10, x12
	lsr	x15, x15, #3
	msub	w16, w15, w11, w13
	orr	w13, w16, #0x30
	strb	w13, [x9, x8]
	sub	x8, x8, #1
	mov	x13, x15
	b.hi	.LBB0_27
// %bb.28:
	fmov	s18, #10.00000000
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x10, #32
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	fmul	s17, s17, s18
	mov	w11, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x14, #52429
	mov	x10, #4294967296                // =0x100000000
	strb	w11, [sp, #31]
	fmov	w13, s17
.LBB0_29:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x13, x14
	cmp	x13, #9
	add	x10, x10, x12
	lsr	x15, x15, #3
	msub	w16, w15, w11, w13
	orr	w13, w16, #0x30
	strb	w13, [x9, x8]
	sub	x8, x8, #1
	mov	x13, x15
	b.hi	.LBB0_29
// %bb.30:
	fsqrt	s17, s4
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x10, #32
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w11, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x14, #52429
	mov	x10, #4294967296                // =0x100000000
	strb	w11, [sp, #31]
	fmov	w13, s17
.LBB0_31:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x13, x14
	cmp	x13, #9
	add	x10, x10, x12
	lsr	x15, x15, #3
	msub	w16, w15, w11, w13
	orr	w13, w16, #0x30
	strb	w13, [x9, x8]
	sub	x8, x8, #1
	mov	x13, x15
	b.hi	.LBB0_31
// %bb.32:
	fcvt	d17, s4
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x10, #32
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w10, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	fmov	x14, d17
	movk	x13, #52429
	mov	x11, #4294967296                // =0x100000000
	strb	w10, [sp, #31]
.LBB0_33:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x11, x11, x12
	lsr	x15, x15, #3
	msub	w16, w15, w10, w14
	orr	w14, w16, #0x30
	strb	w14, [x9, x8]
	sub	x8, x8, #1
	mov	x14, x15
	b.hi	.LBB0_33
// %bb.34:
	fcvt	s17, d3
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x11, #32
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w11, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	fmov	w13, s17
	movk	x14, #52429
	mov	x10, #4294967296                // =0x100000000
	strb	w11, [sp, #31]
.LBB0_35:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x13, x14
	cmp	x13, #9
	add	x10, x10, x12
	lsr	x15, x15, #3
	msub	w16, w15, w11, w13
	orr	w13, w16, #0x30
	strb	w13, [x9, x8]
	sub	x8, x8, #1
	mov	x13, x15
	b.hi	.LBB0_35
// %bb.36:
	fcvt	s16, d16
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x10, #32
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w10, #10                        // =0xa
	mov	x11, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	fmov	w13, s16
	movk	x14, #52429
	mov	x12, #4294967296                // =0x100000000
	strb	w10, [sp, #31]
.LBB0_37:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x13, x14
	cmp	x13, #9
	add	x12, x12, x11
	lsr	x15, x15, #3
	msub	w16, w15, w10, w13
	orr	w13, w16, #0x30
	strb	w13, [x9, x8]
	sub	x8, x8, #1
	mov	x13, x15
	b.hi	.LBB0_37
// %bb.38:
	add	x10, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x10, x8
	adrp	x9, .L_MergedGlobals+16
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldr	x8, [x9, :lo12:.L_MergedGlobals+16]
	mov	x11, #4294967296                // =0x100000000
	mov	w12, #22                        // =0x16
	movk	x14, #52429
	mov	x13, #4294967296                // =0x100000000
	scvtf	d16, x8
	mov	w8, #10                         // =0xa
	strb	w8, [sp, #31]
	fmov	x15, d16
.LBB0_39:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x15, x14
	cmp	x15, #9
	add	x13, x13, x11
	lsr	x16, x16, #3
	msub	w17, w16, w8, w15
	orr	w15, w17, #0x30
	strb	w15, [x10, x12]
	sub	x12, x12, #1
	mov	x15, x16
	b.hi	.LBB0_39
// %bb.40:
	add	x11, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x11, x12
	adrp	x10, .L_MergedGlobals+24
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldr	x8, [x10, :lo12:.L_MergedGlobals+24]
	mov	x13, #4294967296                // =0x100000000
	mov	w12, #22                        // =0x16
	movk	x15, #52429
	mov	x14, #4294967296                // =0x100000000
	scvtf	d16, x8
	mov	w8, #10                         // =0xa
	strb	w8, [sp, #31]
	fmov	x16, d16
.LBB0_41:                               // =>This Inner Loop Header: Depth=1
	umulh	x17, x16, x15
	cmp	x16, #9
	add	x14, x14, x13
	lsr	x17, x17, #3
	msub	w18, w17, w8, w16
	orr	w16, w18, #0x30
	strb	w16, [x11, x12]
	sub	x12, x12, #1
	mov	x16, x17
	b.hi	.LBB0_41
// %bb.42:
	add	x11, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x14, #32
	add	x8, x11, x12
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x12, #4294967296                // =0x100000000
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldr	x8, [x10, :lo12:.L_MergedGlobals+24]
	mov	w10, #10                        // =0xa
	movk	x15, #52429
	mov	x13, #4294967296                // =0x100000000
	strb	w10, [sp, #31]
	scvtf	s16, x8
	mov	w8, #22                         // =0x16
	fmov	w14, s16
.LBB0_43:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x14, x15
	cmp	x14, #9
	add	x13, x13, x12
	lsr	x16, x16, #3
	msub	w17, w16, w10, w14
	orr	w14, w17, #0x30
	strb	w14, [x11, x8]
	sub	x8, x8, #1
	mov	x14, x16
	b.hi	.LBB0_43
// %bb.44:
	add	x10, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x10, x8
	adrp	x11, .L_MergedGlobals
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldr	x8, [x11, :lo12:.L_MergedGlobals]
	mov	x11, #4294967296                // =0x100000000
	mov	w12, #22                        // =0x16
	movk	x14, #52429
	mov	x13, #4294967296                // =0x100000000
	ucvtf	d16, x8
	mov	w8, #10                         // =0xa
	strb	w8, [sp, #31]
	fmov	x15, d16
.LBB0_45:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x15, x14
	cmp	x15, #9
	add	x13, x13, x11
	lsr	x16, x16, #3
	msub	w17, w16, w8, w15
	orr	w15, w17, #0x30
	strb	w15, [x10, x12]
	sub	x12, x12, #1
	mov	x15, x16
	b.hi	.LBB0_45
// %bb.46:
	add	x11, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x11, x12
	adrp	x10, .L_MergedGlobals+8
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldr	x8, [x10, :lo12:.L_MergedGlobals+8]
	mov	x13, #4294967296                // =0x100000000
	mov	w12, #22                        // =0x16
	movk	x15, #52429
	mov	x14, #4294967296                // =0x100000000
	ucvtf	d16, x8
	mov	w8, #10                         // =0xa
	strb	w8, [sp, #31]
	fmov	x16, d16
.LBB0_47:                               // =>This Inner Loop Header: Depth=1
	umulh	x17, x16, x15
	cmp	x16, #9
	add	x14, x14, x13
	lsr	x17, x17, #3
	msub	w18, w17, w8, w16
	orr	w16, w18, #0x30
	strb	w16, [x11, x12]
	sub	x12, x12, #1
	mov	x16, x17
	b.hi	.LBB0_47
// %bb.48:
	add	x11, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x14, #32
	add	x8, x11, x12
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x12, #4294967296                // =0x100000000
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldr	x8, [x10, :lo12:.L_MergedGlobals+8]
	mov	w10, #10                        // =0xa
	movk	x15, #52429
	mov	x13, #4294967296                // =0x100000000
	strb	w10, [sp, #31]
	ucvtf	s16, x8
	mov	w8, #22                         // =0x16
	fmov	w14, s16
.LBB0_49:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x14, x15
	cmp	x14, #9
	add	x13, x13, x12
	lsr	x16, x16, #3
	msub	w17, w16, w10, w14
	orr	w14, w17, #0x30
	strb	w14, [x11, x8]
	sub	x8, x8, #1
	mov	x14, x16
	b.hi	.LBB0_49
// %bb.50:
	add	x10, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x10, x8
	adrp	x11, .L_MergedGlobals+32
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldr	x8, [x11, :lo12:.L_MergedGlobals+32]
	mov	x12, #4294967296                // =0x100000000
	mov	w11, #22                        // =0x16
	movk	x14, #52429
	mov	x13, #4294967296                // =0x100000000
	ucvtf	d16, w8
	mov	w8, #10                         // =0xa
	strb	w8, [sp, #31]
	fmov	x15, d16
.LBB0_51:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x15, x14
	cmp	x15, #9
	add	x13, x13, x12
	lsr	x16, x16, #3
	msub	w17, w16, w8, w15
	orr	w15, w17, #0x30
	strb	w15, [x10, x11]
	sub	x11, x11, #1
	mov	x15, x16
	b.hi	.LBB0_51
// %bb.52:
	add	x10, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x10, x11
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x11, #4294967296                // =0x100000000
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldr	x8, [x9, :lo12:.L_MergedGlobals+16]
	mov	w9, #10                         // =0xa
	movk	x14, #52429
	mov	x12, #4294967296                // =0x100000000
	strb	w9, [sp, #31]
	scvtf	s16, w8
	mov	w8, #22                         // =0x16
	fmov	w13, s16
.LBB0_53:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x13, x14
	cmp	x13, #9
	add	x12, x12, x11
	lsr	x15, x15, #3
	msub	w16, w15, w9, w13
	orr	w13, w16, #0x30
	strb	w13, [x10, x8]
	sub	x8, x8, #1
	mov	x13, x15
	b.hi	.LBB0_53
// %bb.54:
	add	x9, sp, #8
	fcvtzs	x10, d6
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x12, #32
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w11, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x14, #52429
	mov	x13, #4294967296                // =0x100000000
	strb	w11, [sp, #31]
.LBB0_55:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x10, x14
	cmp	x10, #9
	add	x13, x13, x12
	lsr	x15, x15, #3
	msub	w16, w15, w11, w10
	orr	w10, w16, #0x30
	strb	w10, [x9, x8]
	sub	x8, x8, #1
	mov	x10, x15
	b.hi	.LBB0_55
// %bb.56:
	add	x10, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x10, x8
	adrp	x9, .L_MergedGlobals+128
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldr	d16, [x9, :lo12:.L_MergedGlobals+128]
	mov	w8, #10                         // =0xa
	mov	w12, #22                        // =0x16
	movk	x14, #52429
	mov	x13, #4294967296                // =0x100000000
	strb	w8, [sp, #31]
	fcvtzs	w11, d16
	sxtw	x15, w11
	mov	x11, #4294967296                // =0x100000000
.LBB0_57:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x15, x14
	cmp	x15, #9
	add	x13, x13, x11
	lsr	x16, x16, #3
	msub	w17, w16, w8, w15
	orr	w15, w17, #0x30
	strb	w15, [x10, x12]
	sub	x12, x12, #1
	mov	x15, x16
	b.hi	.LBB0_57
// %bb.58:
	add	x11, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x11, x12
	adrp	x10, .L_MergedGlobals+136
	mov	x16, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldr	d16, [x10, :lo12:.L_MergedGlobals+136]
	mov	w12, #10                        // =0xa
	mov	x13, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x16, #52429
	mov	x14, #4294967296                // =0x100000000
	fcvtzs	x15, d16
	strb	w12, [sp, #31]
.LBB0_59:                               // =>This Inner Loop Header: Depth=1
	umulh	x17, x15, x16
	cmp	x15, #9
	add	x14, x14, x13
	lsr	x17, x17, #3
	msub	w18, w17, w12, w15
	orr	w15, w18, #0x30
	strb	w15, [x11, x8]
	sub	x8, x8, #1
	mov	x15, x17
	b.hi	.LBB0_59
// %bb.60:
	add	x11, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x14, #32
	add	x8, x11, x8
	mov	x16, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w12, #10                        // =0xa
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	adrp	x8, .L_MergedGlobals+144
	mov	x13, #4294967296                // =0x100000000
	movk	x16, #52429
	ldr	d16, [x8, :lo12:.L_MergedGlobals+144]
	mov	w8, #22                         // =0x16
	mov	x14, #4294967296                // =0x100000000
	strb	w12, [sp, #31]
	fcvtzs	x15, d16
.LBB0_61:                               // =>This Inner Loop Header: Depth=1
	umulh	x17, x15, x16
	cmp	x15, #9
	add	x14, x14, x13
	lsr	x17, x17, #3
	msub	w18, w17, w12, w15
	orr	w15, w18, #0x30
	strb	w15, [x11, x8]
	sub	x8, x8, #1
	mov	x15, x17
	b.hi	.LBB0_61
// %bb.62:
	add	x11, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x14, #32
	add	x8, x11, x8
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x12, #4294967296                // =0x100000000
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldr	d16, [x10, :lo12:.L_MergedGlobals+136]
	mov	w10, #10                        // =0xa
	mov	w8, #22                         // =0x16
	movk	x15, #52429
	mov	x13, #4294967296                // =0x100000000
	strb	w10, [sp, #31]
	fcvtzu	x14, d16
.LBB0_63:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x14, x15
	cmp	x14, #9
	add	x13, x13, x12
	lsr	x16, x16, #3
	msub	w17, w16, w10, w14
	orr	w14, w17, #0x30
	strb	w14, [x11, x8]
	sub	x8, x8, #1
	mov	x14, x16
	b.hi	.LBB0_63
// %bb.64:
	add	x10, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x10, x8
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w12, #10                        // =0xa
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	adrp	x8, .L_MergedGlobals+152
	mov	x13, #4294967296                // =0x100000000
	movk	x15, #52429
	ldr	d16, [x8, :lo12:.L_MergedGlobals+152]
	mov	w8, #22                         // =0x16
	mov	x11, #4294967296                // =0x100000000
	strb	w12, [sp, #31]
	fcvtzu	w14, d16
.LBB0_65:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x14, x15
	cmp	x14, #9
	add	x11, x11, x13
	lsr	x16, x16, #3
	msub	w17, w16, w12, w14
	orr	w14, w17, #0x30
	strb	w14, [x10, x8]
	sub	x8, x8, #1
	mov	x14, x16
	b.hi	.LBB0_65
// %bb.66:
	fcvtzs	w12, s1
	add	x10, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x10, x8
	asr	x2, x11, #32
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w8, #10                         // =0xa
	mov	w11, #22                        // =0x16
	movk	x14, #52429
	sxtw	x15, w12
	mov	x12, #4294967296                // =0x100000000
	mov	x13, #4294967296                // =0x100000000
	strb	w8, [sp, #31]
.LBB0_67:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x15, x14
	cmp	x15, #9
	add	x13, x13, x12
	lsr	x16, x16, #3
	msub	w17, w16, w8, w15
	orr	w15, w17, #0x30
	strb	w15, [x10, x11]
	sub	x11, x11, #1
	mov	x15, x16
	b.hi	.LBB0_67
// %bb.68:
	add	x10, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x10, x11
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w11, #10                        // =0xa
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	adrp	x8, .L_MergedGlobals+68
	mov	x12, #4294967296                // =0x100000000
	movk	x15, #52429
	ldr	s16, [x8, :lo12:.L_MergedGlobals+68]
	mov	w8, #22                         // =0x16
	mov	x13, #4294967296                // =0x100000000
	strb	w11, [sp, #31]
	fcvtzs	x14, s16
.LBB0_69:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x14, x15
	cmp	x14, #9
	add	x13, x13, x12
	lsr	x16, x16, #3
	msub	w17, w16, w11, w14
	orr	w14, w17, #0x30
	strb	w14, [x10, x8]
	sub	x8, x8, #1
	mov	x14, x16
	b.hi	.LBB0_69
// %bb.70:
	add	x11, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x11, x8
	adrp	x10, .L_MergedGlobals+120
	mov	x16, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldr	d16, [x10, :lo12:.L_MergedGlobals+120]
	mov	w12, #10                        // =0xa
	mov	x13, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x16, #52429
	mov	x14, #4294967296                // =0x100000000
	fcvtas	x15, d16
	strb	w12, [sp, #31]
.LBB0_71:                               // =>This Inner Loop Header: Depth=1
	umulh	x17, x15, x16
	cmp	x15, #9
	add	x14, x14, x13
	lsr	x17, x17, #3
	msub	w18, w17, w12, w15
	orr	w15, w18, #0x30
	strb	w15, [x11, x8]
	sub	x8, x8, #1
	mov	x15, x17
	b.hi	.LBB0_71
// %bb.72:
	add	x11, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x14, #32
	add	x8, x11, x8
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x13, #4294967296                // =0x100000000
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldr	d16, [x9, :lo12:.L_MergedGlobals+128]
	mov	w9, #10                         // =0xa
	mov	w8, #22                         // =0x16
	movk	x15, #52429
	mov	x12, #4294967296                // =0x100000000
	strb	w9, [sp, #31]
	fcvtas	x14, d16
.LBB0_73:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x14, x15
	cmp	x14, #9
	add	x12, x12, x13
	lsr	x16, x16, #3
	msub	w17, w16, w9, w14
	orr	w14, w17, #0x30
	strb	w14, [x11, x8]
	sub	x8, x8, #1
	mov	x14, x16
	b.hi	.LBB0_73
// %bb.74:
	frintm	d16, d6
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x12, #32
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w11, #10                        // =0xa
	mov	x13, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	fmov	x15, d16
	movk	x14, #52429
	mov	x12, #4294967296                // =0x100000000
	strb	w11, [sp, #31]
.LBB0_75:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x15, x14
	cmp	x15, #9
	add	x12, x12, x13
	lsr	x16, x16, #3
	msub	w17, w16, w11, w15
	orr	w15, w17, #0x30
	strb	w15, [x9, x8]
	sub	x8, x8, #1
	mov	x15, x16
	b.hi	.LBB0_75
// %bb.76:
	frintp	d16, d6
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x12, #32
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w11, #10                        // =0xa
	mov	x13, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	fmov	x15, d16
	movk	x14, #52429
	mov	x12, #4294967296                // =0x100000000
	strb	w11, [sp, #31]
.LBB0_77:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x15, x14
	cmp	x15, #9
	add	x12, x12, x13
	lsr	x16, x16, #3
	msub	w17, w16, w11, w15
	orr	w15, w17, #0x30
	strb	w15, [x9, x8]
	sub	x8, x8, #1
	mov	x15, x16
	b.hi	.LBB0_77
// %bb.78:
	frintz	d16, d6
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x12, #32
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w11, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	fmov	x15, d16
	movk	x14, #52429
	mov	x13, #4294967296                // =0x100000000
	strb	w11, [sp, #31]
.LBB0_79:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x15, x14
	cmp	x15, #9
	add	x13, x13, x12
	lsr	x16, x16, #3
	msub	w17, w16, w11, w15
	orr	w15, w17, #0x30
	strb	w15, [x9, x8]
	sub	x8, x8, #1
	mov	x15, x16
	b.hi	.LBB0_79
// %bb.80:
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x9, x8
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x12, #4294967296                // =0x100000000
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldr	d16, [x10, :lo12:.L_MergedGlobals+120]
	mov	w8, #10                         // =0xa
	mov	w11, #22                        // =0x16
	movk	x14, #52429
	mov	x13, #4294967296                // =0x100000000
	strb	w8, [sp, #31]
	frinta	d16, d16
	fmov	x15, d16
.LBB0_81:                               // =>This Inner Loop Header: Depth=1
	umulh	x16, x15, x14
	cmp	x15, #9
	add	x13, x13, x12
	lsr	x16, x16, #3
	msub	w17, w16, w8, w15
	orr	w15, w17, #0x30
	strb	w15, [x9, x11]
	sub	x11, x11, #1
	mov	x15, x16
	b.hi	.LBB0_81
// %bb.82:
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x13, #32
	add	x8, x9, x11
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w11, #10                        // =0xa
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldr	d16, [x10, :lo12:.L_MergedGlobals+120]
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x13, #52429
	mov	x10, #4294967296                // =0x100000000
	strb	w11, [sp, #31]
	frintx	d16, d16
	fmov	x14, d16
.LBB0_83:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x10, x10, x12
	lsr	x15, x15, #3
	msub	w16, w15, w11, w14
	orr	w14, w16, #0x30
	strb	w14, [x9, x8]
	sub	x8, x8, #1
	mov	x14, x15
	b.hi	.LBB0_83
// %bb.84:
	frintm	s16, s1
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x10, #32
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w11, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	fmov	w13, s16
	movk	x14, #52429
	mov	x10, #4294967296                // =0x100000000
	strb	w11, [sp, #31]
.LBB0_85:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x13, x14
	cmp	x13, #9
	add	x10, x10, x12
	lsr	x15, x15, #3
	msub	w16, w15, w11, w13
	orr	w13, w16, #0x30
	strb	w13, [x9, x8]
	sub	x8, x8, #1
	mov	x13, x15
	b.hi	.LBB0_85
// %bb.86:
	fminnm	d16, d2, d6
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x10, #32
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w10, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	fmov	x14, d16
	movk	x13, #52429
	mov	x11, #4294967296                // =0x100000000
	strb	w10, [sp, #31]
.LBB0_87:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x11, x11, x12
	lsr	x15, x15, #3
	msub	w16, w15, w10, w14
	orr	w14, w16, #0x30
	strb	w14, [x9, x8]
	sub	x8, x8, #1
	mov	x14, x15
	b.hi	.LBB0_87
// %bb.88:
	fmaxnm	d16, d7, d6
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x11, #32
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w10, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	fmov	x14, d16
	movk	x13, #52429
	mov	x11, #4294967296                // =0x100000000
	strb	w10, [sp, #31]
.LBB0_89:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x11, x11, x12
	lsr	x15, x15, #3
	msub	w16, w15, w10, w14
	orr	w14, w16, #0x30
	strb	w14, [x9, x8]
	sub	x8, x8, #1
	mov	x14, x15
	b.hi	.LBB0_89
// %bb.90:
	fminnm	s16, s0, s1
	add	x10, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x10, x8
	asr	x2, x11, #32
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w11, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	fmov	w13, s16
	movk	x14, #52429
	mov	x9, #4294967296                 // =0x100000000
	strb	w11, [sp, #31]
.LBB0_91:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x13, x14
	cmp	x13, #9
	add	x9, x9, x12
	lsr	x15, x15, #3
	msub	w16, w15, w11, w13
	orr	w13, w16, #0x30
	strb	w13, [x10, x8]
	sub	x8, x8, #1
	mov	x13, x15
	b.hi	.LBB0_91
// %bb.92:
	fcmp	d2, d6
	mov	w3, #20                         // =0x14
	cset	w10, ne
	cset	w11, ge
	cset	w12, gt
	cset	w13, mi
	fcmp	d7, d2
	cset	w14, lt
	cset	w15, gt
	cset	w16, mi
	fcmp	d7, d7
	cset	w17, vs
	cset	w18, vc
	fcmp	s1, s0
	cset	w0, ls
	fcmp	s0, s1
	cset	w1, mi
	fcmp	d5, #0.0
	cset	w2, eq
	fcmp	d2, d2
	csel	x3, x3, xzr, vc
	orr	x13, x3, x13
	orr	x12, x13, x12, lsl #1
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	movk	x13, #52429
	orr	x11, x12, x11, lsl #3
	mov	x12, #4294967296                // =0x100000000
	orr	x10, x11, x10, lsl #5
	orr	x10, x10, x2, lsl #13
	asr	x2, x9, #32
	orr	x10, x10, x1, lsl #11
	orr	x10, x10, x0, lsl #12
	mov	w0, #1                          // =0x1
	orr	x10, x10, x16, lsl #6
	orr	x11, x10, x15, lsl #7
	add	x10, sp, #8
	add	x8, x10, x8
	orr	x11, x11, x18, lsl #8
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w8, #10                         // =0xa
	orr	x9, x11, x17, lsl #9
	mov	x11, #4294967296                // =0x100000000
	strb	w8, [sp, #31]
	orr	x14, x9, x14, lsl #10
	mov	w9, #22                         // =0x16
.LBB0_93:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x12, x12, x11
	lsr	x15, x15, #3
	msub	w16, w15, w8, w14
	orr	w14, w16, #0x30
	strb	w14, [x10, x9]
	sub	x9, x9, #1
	mov	x14, x15
	b.hi	.LBB0_93
// %bb.94:
	add	x8, sp, #8
	movi	d6, #0000000000000000
	movi	d5, #0000000000000000
	add	x8, x8, x9
	mov	w0, #1                          // =0x1
	fmov	d7, #1.00000000
	fmov	d16, #1.00000000
	asr	x2, x12, #32
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w8, #1                          // =0x1
.LBB0_95:                               // =>This Inner Loop Header: Depth=1
	fdiv	d17, d7, d16
	scvtf	s18, w8
	fadd	d16, d16, d7
	add	w8, w8, #1
	cmp	w8, #101
	fmadd	s5, s4, s18, s5
	fadd	d6, d6, d17
	b.ne	.LBB0_95
// %bb.96:
	fmov	x11, d6
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w9, #10                         // =0xa
	mov	x10, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x13, #52429
	add	x14, sp, #8
	mov	x12, #4294967296                // =0x100000000
	strb	w9, [sp, #31]
.LBB0_97:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x11, x13
	cmp	x11, #9
	add	x12, x12, x10
	lsr	x15, x15, #3
	msub	w16, w15, w9, w11
	orr	w11, w16, #0x30
	strb	w11, [x14, x8]
	sub	x8, x8, #1
	mov	x11, x15
	b.hi	.LBB0_97
// %bb.98:
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	fmov	w13, s5
	add	x8, x9, x8
	asr	x2, x12, #32
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w11, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x14, #52429
	mov	x10, #4294967296                // =0x100000000
	strb	w11, [sp, #31]
.LBB0_99:                               // =>This Inner Loop Header: Depth=1
	umulh	x15, x13, x14
	cmp	x13, #9
	add	x10, x10, x12
	lsr	x15, x15, #3
	msub	w16, w15, w11, w13
	orr	w13, w16, #0x30
	strb	w13, [x9, x8]
	sub	x8, x8, #1
	mov	x13, x15
	b.hi	.LBB0_99
// %bb.100:
	fcmp	d2, d3
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x10, #32
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	fcsel	d2, d2, d3, gt
	mov	w11, #10                        // =0xa
	mov	x12, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x13, #52429
	mov	x10, #4294967296                // =0x100000000
	strb	w11, [sp, #31]
	fmov	x14, d2
.LBB0_101:                              // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x13
	cmp	x14, #9
	add	x10, x10, x12
	lsr	x15, x15, #3
	msub	w16, w15, w11, w14
	orr	w14, w16, #0x30
	strb	w14, [x9, x8]
	sub	x8, x8, #1
	mov	x14, x15
	b.hi	.LBB0_101
// %bb.102:
	fcmp	s0, s1
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	add	x8, x9, x8
	asr	x2, x10, #32
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	fcsel	s0, s0, s1, mi
	mov	w10, #10                        // =0xa
	mov	x11, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x14, #52429
	mov	x12, #4294967296                // =0x100000000
	strb	w10, [sp, #31]
	fmov	w13, s0
.LBB0_103:                              // =>This Inner Loop Header: Depth=1
	umulh	x15, x13, x14
	cmp	x13, #9
	add	x12, x12, x11
	lsr	x15, x15, #3
	msub	w16, w15, w10, w13
	orr	w13, w16, #0x30
	strb	w13, [x9, x8]
	sub	x8, x8, #1
	mov	x13, x15
	b.hi	.LBB0_103
// %bb.104:
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x12, #32
	add	x8, x9, x8
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w0, wzr
	add	sp, sp, #32
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.type	.L_MergedGlobals,@object        // @_MergedGlobals
	.data
	.p2align	3, 0x0
.L_MergedGlobals:
	.xword	-1                              // 0xffffffffffffffff
	.xword	-9223372036854775807            // 0x8000000000000001
	.xword	-5                              // 0xfffffffffffffffb
	.xword	9007199254740993                // 0x20000000000001
	.xword	-1                              // 0xffffffffffffffff
	.word	0x3fc00000                      // float 1.5
	.word	0xc0100000                      // float -2.25
	.word	0x3dcccccd                      // float 0.100000001
	.word	0x7f61b1e6                      // float 3.00000001E+38
	.word	0x80000000                      // float -0
	.word	0x40400000                      // float 3
	.word	0x40200000                      // float 2.5
	.word	0xc0f80000                      // float -7.75
	.xword	0x3ff8000000000000              // double 1.5
	.xword	0xc002000000000000              // double -2.25
	.xword	0x3fb999999999999a              // double 0.10000000000000001
	.xword	0x7e37e43c8800759c              // double 1.0000000000000001E+300
	.xword	0x8000000000000000              // double -0
	.xword	0x4008000000000000              // double 3
	.xword	0x4004000000000000              // double 2.5
	.xword	0xc004000000000000              // double -2.5
	.xword	0x43e158e460913d00              // double 1.0E+19
	.xword	0xc3e158e460913d00              // double -1.0E+19
	.xword	0x41edcd6500000000              // double 4.0E+9
	.size	.L_MergedGlobals, 160

.set vu, .L_MergedGlobals
	.size	vu, 16
.set vl, .L_MergedGlobals+16
	.size	vl, 24
.set vf, .L_MergedGlobals+40
	.size	vf, 32
.set vd, .L_MergedGlobals+72
	.size	vd, 88
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym .L_MergedGlobals

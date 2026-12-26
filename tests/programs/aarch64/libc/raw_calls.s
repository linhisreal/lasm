# exit: 3
	.text
	.file	"raw_calls.c"
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0                          // -- Begin function main
.LCPI0_0:
	.byte	51                              // 0x33
	.byte	51                              // 0x33
	.byte	55                              // 0x37
	.byte	10                              // 0xa
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_1:
	.byte	51                              // 0x33
	.byte	52                              // 0x34
	.byte	49                              // 0x31
	.byte	10                              // 0xa
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_2:
	.byte	51                              // 0x33
	.byte	52                              // 0x34
	.byte	51                              // 0x33
	.byte	10                              // 0xa
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_3:
	.byte	51                              // 0x33
	.byte	52                              // 0x34
	.byte	52                              // 0x34
	.byte	10                              // 0xa
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_4:
	.byte	51                              // 0x33
	.byte	52                              // 0x34
	.byte	53                              // 0x35
	.byte	10                              // 0xa
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_5:
	.byte	51                              // 0x33
	.byte	54                              // 0x36
	.byte	48                              // 0x30
	.byte	10                              // 0xa
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_6:
	.byte	51                              // 0x33
	.byte	54                              // 0x36
	.byte	51                              // 0x33
	.byte	10                              // 0xa
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_7:
	.byte	51                              // 0x33
	.byte	54                              // 0x36
	.byte	54                              // 0x36
	.byte	10                              // 0xa
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_8:
	.byte	51                              // 0x33
	.byte	55                              // 0x37
	.byte	48                              // 0x30
	.byte	10                              // 0xa
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_9:
	.byte	51                              // 0x33
	.byte	56                              // 0x38
	.byte	51                              // 0x33
	.byte	10                              // 0xa
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #272
	.cfi_def_cfa_offset 272
	str	x29, [sp, #256]                 // 8-byte Folded Spill
	.cfi_offset w29, -16
	.cfi_remember_state
	mov	x0, xzr
	mov	w8, #174                        // =0xae
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	lsr	x8, x0, #63
	adrp	x9, .L.str
	add	x9, x9, :lo12:.L.str
	mov	w11, #13                        // =0xd
	eor	w8, w8, #0x1
	stp	x9, x11, [sp, #176]
	adrp	x11, .L.str.37
	add	x11, x11, :lo12:.L.str.37
	orr	w8, w8, #0x30
	add	x13, sp, #144
	strb	w8, [sp, #166]
	mov	w8, #1                          // =0x1
	mov	w12, #10                        // =0xa
	stp	x11, x8, [sp, #192]
	add	x9, x13, #22
	mov	w8, #2                          // =0x2
	strb	w12, [sp, #167]
	mov	w0, #1                          // =0x1
	add	x1, sp, #176
	stp	x9, x8, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	adrp	x9, big
	add	x9, x9, :lo12:big
	mov	x0, x9
	mov	w8, #160                        // =0xa0
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x14, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x10, xzr
	cneg	x15, x0, mi
	mov	x8, #98784247808                // =0x1700000000
	movk	x14, #52429
	mov	x16, #-4294967296               // =0xffffffff00000000
	strb	w12, [sp, #167]
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	umulh	x17, x15, x14
	add	x1, x13, x10
	cmp	x15, #9
	sub	x10, x10, #1
	add	x8, x8, x16
	lsr	x17, x17, #3
	msub	w18, w17, w12, w15
	mov	x15, x17
	orr	w18, w18, #0x30
	strb	w18, [x1, #22]
	b.hi	.LBB0_1
// %bb.2:
	tbnz	x0, #63, .LBB0_4
// %bb.3:
	asr	x8, x8, #32
	add	w10, w10, #23
	b	.LBB0_5
.LBB0_4:
	add	w10, w10, #22
	add	x12, sp, #144
	mov	w13, #45                        // =0x2d
	sxtw	x8, w10
	strb	w13, [x12, x8]
.LBB0_5:
	adrp	x13, .L.str.1
	add	x13, x13, :lo12:.L.str.1
	mov	w14, #5                         // =0x5
	stp	x13, x14, [sp, #176]
	mov	w14, #24                        // =0x18
	add	x15, sp, #144
	sub	w10, w14, w10
	mov	w13, #1                         // =0x1
	add	x8, x15, x8
	sxtw	x10, w10
	stp	x11, x13, [sp, #192]
	mov	w0, #1                          // =0x1
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	stp	x8, x10, [sp, #208]
	mov	w8, #66                         // =0x42
	add	x1, sp, #176
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	mov	w8, #2608                       // =0xa30
	mov	x12, xzr
	strh	w8, [sp, #166]
	add	x8, x15, #22
	str	x9, [sp, #176]
.LBB0_6:                                // =>This Inner Loop Header: Depth=1
	ldrb	w10, [x9, x12]
	add	x12, x12, #1
	cbnz	w10, .LBB0_6
// %bb.7:
	sub	x12, x12, #1
	mov	w0, #1                          // =0x1
	mov	x3, xzr
	stp	x12, x11, [sp, #184]
	mov	w12, #1                         // =0x1
	mov	x4, xzr
	stp	x12, x8, [sp, #200]
	mov	w12, #2                         // =0x2
	mov	x5, xzr
	str	x12, [sp, #216]
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	mov	w8, #59                         // =0x3b
	add	x0, sp, #264
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x10, xzr
	mov	w12, #10                        // =0xa
	cneg	x15, x0, mi
	mov	x8, #98784247808                // =0x1700000000
	movk	x13, #52429
	add	x14, sp, #144
	mov	x16, #-4294967296               // =0xffffffff00000000
	strb	w12, [sp, #167]
.LBB0_8:                                // =>This Inner Loop Header: Depth=1
	umulh	x17, x15, x13
	add	x1, x14, x10
	cmp	x15, #9
	sub	x10, x10, #1
	add	x8, x8, x16
	lsr	x17, x17, #3
	msub	w18, w17, w12, w15
	mov	x15, x17
	orr	w18, w18, #0x30
	strb	w18, [x1, #22]
	b.hi	.LBB0_8
// %bb.9:
	tbnz	x0, #63, .LBB0_11
// %bb.10:
	asr	x8, x8, #32
	add	w10, w10, #23
	b	.LBB0_12
.LBB0_11:
	add	w10, w10, #22
	add	x12, sp, #144
	mov	w13, #45                        // =0x2d
	sxtw	x8, w10
	strb	w13, [x12, x8]
.LBB0_12:
	adrp	x12, .L.str.2
	add	x12, x12, :lo12:.L.str.2
	mov	w13, #4                         // =0x4
	stp	x12, x13, [sp, #176]
	mov	w13, #24                        // =0x18
	add	x12, sp, #144
	sub	w10, w13, w10
	mov	w14, #1                         // =0x1
	add	x8, x12, x8
	sxtw	x10, w10
	stp	x11, x14, [sp, #192]
	mov	w0, #1                          // =0x1
	add	x1, sp, #176
	mov	w2, #3                          // =0x3
	mov	x3, xzr
	stp	x8, x10, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	w8, #220                        // =0xdc
	mov	w0, #17                         // =0x11
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	x10, x0
	cbnz	x0, .LBB0_19
// %bb.13:
	adrp	x8, .L__const.main.w
	add	x8, x8, :lo12:.L__const.main.w
	ldrsw	x0, [sp, #268]
	ldp	q0, q1, [x8]
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	add	x1, sp, #144
	mov	w8, #66                         // =0x42
	mov	w2, #2                          // =0x2
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	stp	q0, q1, [sp, #144]
	mov	x13, xzr
	mov	w14, #10                        // =0xa
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x8, #98784247808                // =0x1700000000
	cneg	x17, x0, mi
	movk	x15, #52429
	add	x16, sp, #64
	mov	x18, #-4294967296               // =0xffffffff00000000
	strb	w14, [sp, #87]
.LBB0_14:                               // =>This Inner Loop Header: Depth=1
	umulh	x1, x17, x15
	add	x3, x16, x13
	cmp	x17, #9
	sub	x13, x13, #1
	add	x8, x8, x18
	lsr	x1, x1, #3
	msub	w2, w1, w14, w17
	mov	x17, x1
	orr	w2, w2, #0x30
	strb	w2, [x3, #22]
	b.hi	.LBB0_14
// %bb.15:
	tbnz	x0, #63, .LBB0_17
// %bb.16:
	asr	x8, x8, #32
	add	w13, w13, #23
	b	.LBB0_18
.LBB0_17:
	add	w13, w13, #22
	add	x14, sp, #64
	mov	w15, #45                        // =0x2d
	sxtw	x8, w13
	strb	w15, [x14, x8]
.LBB0_18:
	adrp	x14, .L.str.5
	add	x14, x14, :lo12:.L.str.5
	mov	w15, #12                        // =0xc
	stp	x14, x15, [sp, #176]
	mov	w15, #24                        // =0x18
	add	x16, sp, #64
	sub	w13, w15, w13
	mov	w14, #1                         // =0x1
	add	x8, x16, x8
	sxtw	x13, w13
	stp	x11, x14, [sp, #192]
	mov	w0, #1                          // =0x1
	add	x1, sp, #176
	mov	w2, #3                          // =0x3
	mov	x3, xzr
	stp	x8, x13, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	w8, #94                         // =0x5e
	mov	w0, #7                          // =0x7
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
.LBB0_19:
	mov	x0, x10
	str	wzr, [sp, #140]
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	add	x1, sp, #140
	mov	w8, #260                        // =0x104
	//APP
	svc	#0
	//NO_APP
	cmp	x0, x10
	mov	w14, #4                         // =0x4
	mov	w10, #10                        // =0xa
	cset	w8, eq
	strb	w10, [sp, #167]
	mov	w0, #1                          // =0x1
	orr	w8, w8, #0x30
	add	x1, sp, #176
	mov	w2, #3                          // =0x3
	strb	w8, [sp, #166]
	adrp	x8, .L.str.6
	add	x8, x8, :lo12:.L.str.6
	stp	x8, x14, [sp, #176]
	mov	w8, #1                          // =0x1
	add	x14, x12, #22
	stp	x11, x8, [sp, #192]
	mov	w8, #2                          // =0x2
	mov	x3, xzr
	stp	x14, x8, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	ldr	w8, [sp, #140]
	mov	x13, xzr
	mov	x14, #98784247808               // =0x1700000000
	movk	x15, #52429
	mov	x17, #-4294967296               // =0xffffffff00000000
	strb	w10, [sp, #167]
	cmp	w8, #0
	cneg	w16, w8, mi
.LBB0_20:                               // =>This Inner Loop Header: Depth=1
	umulh	x18, x16, x15
	add	x1, x12, x13
	cmp	x16, #9
	sub	x13, x13, #1
	add	x14, x14, x17
	lsr	x18, x18, #3
	msub	w0, w18, w10, w16
	mov	x16, x18
	orr	w0, w0, #0x30
	strb	w0, [x1, #22]
	b.hi	.LBB0_20
// %bb.21:
	tbnz	w8, #31, .LBB0_23
// %bb.22:
	asr	x8, x14, #32
	add	w12, w13, #23
	b	.LBB0_24
.LBB0_23:
	add	w12, w13, #22
	add	x10, sp, #144
	mov	w13, #45                        // =0x2d
	sxtw	x8, w12
	strb	w13, [x10, x8]
.LBB0_24:
	adrp	x13, .L.str.7
	add	x13, x13, :lo12:.L.str.7
	mov	w14, #6                         // =0x6
	stp	x13, x14, [sp, #176]
	mov	w14, #24                        // =0x18
	mov	w13, #1                         // =0x1
	sub	w12, w14, w12
	add	x14, sp, #144
	stp	x11, x13, [sp, #192]
	sxtw	x12, w12
	add	x8, x14, x8
	mov	w0, #1                          // =0x1
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	stp	x8, x12, [sp, #208]
	mov	w8, #66                         // =0x42
	add	x1, sp, #176
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	add	x8, sp, #136
	mov	w12, #3                         // =0x3
	str	wzr, [sp, #136]
	ldrsw	x0, [sp, #268]
	stp	x8, x12, [sp, #144]
	add	x8, sp, #120
	mov	w12, #9                         // =0x9
	strh	wzr, [sp, #128]
	mov	x1, xzr
	mov	x2, xzr
	str	xzr, [sp, #120]
	mov	x3, xzr
	mov	x4, xzr
	stp	x8, x12, [sp, #160]
	mov	w8, #57                         // =0x39
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	add	x1, sp, #144
	mov	w8, #65                         // =0x41
	ldrsw	x0, [sp, #264]
	mov	w2, #2                          // =0x2
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x10, xzr
	mov	w12, #10                        // =0xa
	cneg	x15, x0, mi
	mov	x8, #98784247808                // =0x1700000000
	movk	x13, #52429
	add	x14, sp, #64
	mov	x16, #-4294967296               // =0xffffffff00000000
	strb	w12, [sp, #87]
.LBB0_25:                               // =>This Inner Loop Header: Depth=1
	umulh	x17, x15, x13
	add	x1, x14, x10
	cmp	x15, #9
	sub	x10, x10, #1
	add	x8, x8, x16
	lsr	x17, x17, #3
	msub	w18, w17, w12, w15
	mov	x15, x17
	orr	w18, w18, #0x30
	strb	w18, [x1, #22]
	b.hi	.LBB0_25
// %bb.26:
	tbnz	x0, #63, .LBB0_28
// %bb.27:
	asr	x8, x8, #32
	add	w12, w10, #23
	b	.LBB0_29
.LBB0_28:
	add	w12, w10, #22
	add	x10, sp, #64
	mov	w13, #45                        // =0x2d
	sxtw	x8, w12
	strb	w13, [x10, x8]
.LBB0_29:
	adrp	x13, .L.str.8
	add	x13, x13, :lo12:.L.str.8
	mov	w14, #5                         // =0x5
	stp	x13, x14, [sp, #176]
	mov	w14, #24                        // =0x18
	add	x15, sp, #64
	sub	w12, w14, w12
	mov	w13, #1                         // =0x1
	add	x8, x15, x8
	sxtw	x12, w12
	stp	x11, x13, [sp, #192]
	mov	w0, #1                          // =0x1
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	stp	x8, x12, [sp, #208]
	mov	w8, #66                         // =0x42
	add	x1, sp, #176
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	mov	w8, #2609                       // =0xa31
	mov	x10, xzr
	strh	w8, [sp, #86]
	add	x12, sp, #136
	add	x8, x15, #22
	str	x12, [sp, #176]
.LBB0_30:                               // =>This Inner Loop Header: Depth=1
	ldrb	w13, [x12, x10]
	add	x10, x10, #1
	cbnz	w13, .LBB0_30
// %bb.31:
	sub	x10, x10, #1
	mov	w0, #1                          // =0x1
	mov	x3, xzr
	stp	x10, x11, [sp, #184]
	mov	w10, #1                         // =0x1
	mov	x4, xzr
	stp	x10, x8, [sp, #200]
	mov	w10, #2                         // =0x2
	mov	w8, #66                         // =0x42
	str	x10, [sp, #216]
	mov	x5, xzr
	add	x1, sp, #176
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	mov	w8, #2610                       // =0xa32
	add	x13, sp, #64
	mov	x12, xzr
	strh	w8, [sp, #86]
	add	x10, sp, #120
	add	x8, x13, #22
	str	x10, [sp, #176]
.LBB0_32:                               // =>This Inner Loop Header: Depth=1
	ldrb	w13, [x10, x12]
	add	x12, x12, #1
	cbnz	w13, .LBB0_32
// %bb.33:
	sub	x12, x12, #1
	mov	w0, #1                          // =0x1
	mov	x3, xzr
	stp	x12, x11, [sp, #184]
	mov	w12, #1                         // =0x1
	mov	x4, xzr
	stp	x12, x8, [sp, #200]
	mov	w12, #2                         // =0x2
	mov	x5, xzr
	str	x12, [sp, #216]
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	add	x1, sp, #144
	ldrsw	x0, [sp, #264]
	mov	w8, #65                         // =0x41
	mov	w2, #2                          // =0x2
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x13, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x10, xzr
	mov	w12, #10                        // =0xa
	cneg	x15, x0, mi
	mov	x8, #98784247808                // =0x1700000000
	movk	x13, #52429
	add	x14, sp, #64
	mov	x16, #-4294967296               // =0xffffffff00000000
	strb	w12, [sp, #87]
.LBB0_34:                               // =>This Inner Loop Header: Depth=1
	umulh	x17, x15, x13
	add	x1, x14, x10
	cmp	x15, #9
	sub	x10, x10, #1
	add	x8, x8, x16
	lsr	x17, x17, #3
	msub	w18, w17, w12, w15
	mov	x15, x17
	orr	w18, w18, #0x30
	strb	w18, [x1, #22]
	b.hi	.LBB0_34
// %bb.35:
	tbnz	x0, #63, .LBB0_37
// %bb.36:
	asr	x8, x8, #32
	add	w12, w10, #23
	b	.LBB0_38
.LBB0_37:
	add	w12, w10, #22
	add	x10, sp, #64
	mov	w13, #45                        // =0x2d
	sxtw	x8, w12
	strb	w13, [x10, x8]
.LBB0_38:
	adrp	x10, .L.str.9
	add	x10, x10, :lo12:.L.str.9
	mov	w13, #3                         // =0x3
	stp	x10, x13, [sp, #176]
	mov	w13, #24                        // =0x18
	add	x10, sp, #64
	sub	w12, w13, w12
	mov	w14, #1                         // =0x1
	add	x8, x10, x8
	sxtw	x12, w12
	stp	x11, x14, [sp, #192]
	mov	w0, #1                          // =0x1
	add	x1, sp, #176
	mov	w2, #3                          // =0x3
	mov	x3, xzr
	stp	x8, x12, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	w8, #220                        // =0xdc
	mov	w0, #17                         // =0x11
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cbnz	x0, .LBB0_40
// %bb.39:
	mov	w8, #172                        // =0xac
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	mov	x12, x0
	//APP
	svc	#0
	//NO_APP
	mov	w8, #129                        // =0x81
	mov	w1, #15                         // =0xf
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	w8, #2608                       // =0xa30
	mov	w13, #8                         // =0x8
	mov	w0, #1                          // =0x1
	strh	w8, [sp, #86]
	adrp	x8, .L.str.10
	add	x8, x8, :lo12:.L.str.10
	stp	x8, x13, [sp, #176]
	mov	w8, #1                          // =0x1
	add	x13, x10, #22
	stp	x11, x8, [sp, #192]
	mov	w8, #2                          // =0x2
	add	x1, sp, #176
	stp	x13, x8, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	x0, x12
.LBB0_40:
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	add	x1, sp, #140
	mov	w8, #260                        // =0x104
	//APP
	svc	#0
	//NO_APP
	mov	x15, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x12, xzr
	ldr	w8, [sp, #140]
	mov	w14, #10                        // =0xa
	mov	x13, #98784247808               // =0x1700000000
	movk	x15, #52429
	mov	x16, #-4294967296               // =0xffffffff00000000
	strb	w14, [sp, #87]
	cmp	w8, #0
	cneg	w17, w8, mi
.LBB0_41:                               // =>This Inner Loop Header: Depth=1
	umulh	x18, x17, x15
	add	x1, x10, x12
	cmp	x17, #9
	sub	x12, x12, #1
	add	x13, x13, x16
	lsr	x18, x18, #3
	msub	w0, w18, w14, w17
	mov	x17, x18
	orr	w0, w0, #0x30
	strb	w0, [x1, #22]
	b.hi	.LBB0_41
// %bb.42:
	tbnz	w8, #31, .LBB0_44
// %bb.43:
	asr	x8, x13, #32
	add	w12, w12, #23
	b	.LBB0_45
.LBB0_44:
	add	w12, w12, #22
	add	x10, sp, #64
	mov	w13, #45                        // =0x2d
	sxtw	x8, w12
	strb	w13, [x10, x8]
.LBB0_45:
	mov	w16, #24                        // =0x18
	adrp	x10, .L.str.11
	add	x10, x10, :lo12:.L.str.11
	mov	w14, #9                         // =0x9
	sub	w12, w16, w12
	mov	w15, #1                         // =0x1
	stp	x10, x14, [sp, #176]
	add	x14, sp, #64
	sxtw	x12, w12
	add	x8, x14, x8
	stp	x11, x15, [sp, #192]
	mov	w0, #1                          // =0x1
	stp	x8, x12, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	add	x1, sp, #176
	adrp	x12, on
	add	x12, x12, :lo12:on
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	mov	w8, #4                          // =0x4
	stp	xzr, xzr, [sp, #192]
	stp	x12, x8, [sp, #176]
	mov	w0, #10                         // =0xa
	mov	w8, #134                        // =0x86
	mov	x2, xzr
	mov	w3, #8                          // =0x8
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x16, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x13, xzr
	mov	w8, #10                         // =0xa
	cneg	x17, x0, mi
	mov	x15, #98784247808               // =0x1700000000
	movk	x16, #52429
	mov	x18, #-4294967296               // =0xffffffff00000000
	strb	w8, [sp, #87]
.LBB0_46:                               // =>This Inner Loop Header: Depth=1
	umulh	x1, x17, x16
	add	x3, x14, x13
	cmp	x17, #9
	sub	x13, x13, #1
	add	x15, x15, x18
	lsr	x1, x1, #3
	msub	w2, w1, w8, w17
	mov	x17, x1
	orr	w2, w2, #0x30
	strb	w2, [x3, #22]
	b.hi	.LBB0_46
// %bb.47:
	tbnz	x0, #63, .LBB0_49
// %bb.48:
	asr	x8, x15, #32
	add	w13, w13, #23
	b	.LBB0_50
.LBB0_49:
	add	w13, w13, #22
	add	x14, sp, #64
	mov	w15, #45                        // =0x2d
	sxtw	x8, w13
	strb	w15, [x14, x8]
.LBB0_50:
	mov	w17, #24                        // =0x18
	adrp	x15, .L.str.12
	add	x15, x15, :lo12:.L.str.12
	mov	w16, #9                         // =0x9
	sub	w13, w17, w13
	mov	w0, #1                          // =0x1
	stp	x15, x16, [sp, #176]
	add	x15, sp, #64
	sxtw	x13, w13
	mov	w16, #1                         // =0x1
	add	x8, x15, x8
	mov	x3, xzr
	stp	x11, x16, [sp, #192]
	mov	x4, xzr
	mov	x5, xzr
	stp	x8, x13, [sp, #208]
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	mov	w8, #172                        // =0xac
	mov	x0, xzr
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	w8, #129                        // =0x81
	mov	w1, #10                         // =0xa
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	adrp	x13, hits
	ldr	w8, [x13, :lo12:hits]
	mov	x18, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x14, xzr
	mov	w16, #10                        // =0xa
	mov	x17, #98784247808               // =0x1700000000
	movk	x18, #52429
	cmp	w8, #0
	mov	x1, #-4294967296                // =0xffffffff00000000
	strb	w16, [sp, #87]
	cneg	w0, w8, mi
.LBB0_51:                               // =>This Inner Loop Header: Depth=1
	umulh	x2, x0, x18
	add	x4, x15, x14
	cmp	x0, #9
	sub	x14, x14, #1
	add	x17, x17, x1
	lsr	x2, x2, #3
	msub	w3, w2, w16, w0
	mov	x0, x2
	orr	w3, w3, #0x30
	strb	w3, [x4, #22]
	b.hi	.LBB0_51
// %bb.52:
	tbnz	w8, #31, .LBB0_54
// %bb.53:
	asr	x8, x17, #32
	add	w14, w14, #23
	b	.LBB0_55
.LBB0_54:
	add	w14, w14, #22
	add	x15, sp, #64
	mov	w16, #45                        // =0x2d
	sxtw	x8, w14
	strb	w16, [x15, x8]
.LBB0_55:
	mov	w18, #24                        // =0x18
	adrp	x16, .L.str.13
	add	x16, x16, :lo12:.L.str.13
	mov	w17, #4                         // =0x4
	sub	w14, w18, w14
	mov	w0, #1                          // =0x1
	stp	x16, x17, [sp, #176]
	add	x16, sp, #64
	sxtw	x14, w14
	mov	w17, #1                         // =0x1
	add	x8, x16, x8
	mov	x3, xzr
	stp	x11, x17, [sp, #192]
	mov	x4, xzr
	mov	x5, xzr
	stp	x8, x14, [sp, #208]
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	adrp	x14, last
	ldr	w8, [x14, :lo12:last]
	mov	x0, #-3689348814741910324       // =0xcccccccccccccccc
	mov	x15, xzr
	mov	w18, #10                        // =0xa
	mov	x17, #98784247808               // =0x1700000000
	movk	x0, #52429
	cmp	w8, #0
	mov	x1, #-4294967296                // =0xffffffff00000000
	strb	w18, [sp, #87]
	cneg	w2, w8, mi
.LBB0_56:                               // =>This Inner Loop Header: Depth=1
	umulh	x3, x2, x0
	add	x5, x16, x15
	cmp	x2, #9
	sub	x15, x15, #1
	add	x17, x17, x1
	lsr	x3, x3, #3
	msub	w4, w3, w18, w2
	mov	x2, x3
	orr	w4, w4, #0x30
	strb	w4, [x5, #22]
	b.hi	.LBB0_56
// %bb.57:
	tbnz	w8, #31, .LBB0_59
// %bb.58:
	asr	x8, x17, #32
	add	w17, w15, #23
	b	.LBB0_60
.LBB0_59:
	add	w17, w15, #22
	add	x15, sp, #64
	mov	w16, #45                        // =0x2d
	sxtw	x8, w17
	strb	w16, [x15, x8]
.LBB0_60:
	mov	w0, #24                         // =0x18
	adrp	x16, .L.str.14
	add	x16, x16, :lo12:.L.str.14
	mov	w18, #4                         // =0x4
	sub	w17, w0, w17
	mov	w0, #1                          // =0x1
	stp	x16, x18, [sp, #176]
	add	x16, sp, #64
	sxtw	x17, w17
	mov	w18, #1                         // =0x1
	add	x8, x16, x8
	mov	x3, xzr
	stp	x11, x18, [sp, #192]
	mov	x4, xzr
	mov	x5, xzr
	stp	x8, x17, [sp, #208]
	mov	w8, #66                         // =0x42
	add	x1, sp, #176
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	mov	x8, #9                          // =0x9
	mov	w17, #512                       // =0x200
	movk	x8, #9, lsl #32
	mov	x0, xzr
	stp	x8, x17, [sp, #104]
	add	x1, sp, #112
	add	x2, sp, #104
	mov	w8, #135                        // =0x87
	mov	w3, #8                          // =0x8
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x18, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x15, xzr
	mov	w17, #10                        // =0xa
	cneg	x2, x0, mi
	mov	x8, #98784247808                // =0x1700000000
	movk	x18, #52429
	mov	x1, #-4294967296                // =0xffffffff00000000
	strb	w17, [sp, #87]
.LBB0_61:                               // =>This Inner Loop Header: Depth=1
	umulh	x3, x2, x18
	add	x5, x16, x15
	cmp	x2, #9
	sub	x15, x15, #1
	add	x8, x8, x1
	lsr	x3, x3, #3
	msub	w4, w3, w17, w2
	mov	x2, x3
	orr	w4, w4, #0x30
	strb	w4, [x5, #22]
	b.hi	.LBB0_61
// %bb.62:
	tbnz	x0, #63, .LBB0_64
// %bb.63:
	asr	x8, x8, #32
	add	w16, w15, #23
	b	.LBB0_65
.LBB0_64:
	add	w16, w15, #22
	add	x15, sp, #64
	mov	w17, #45                        // =0x2d
	sxtw	x8, w16
	strb	w17, [x15, x8]
.LBB0_65:
	mov	w18, #24                        // =0x18
	adrp	x15, .L.str.15
	add	x15, x15, :lo12:.L.str.15
	mov	w17, #4                         // =0x4
	sub	w16, w18, w16
	mov	w0, #1                          // =0x1
	stp	x15, x17, [sp, #176]
	add	x15, sp, #64
	sxtw	x16, w16
	mov	w17, #1                         // =0x1
	add	x8, x15, x8
	mov	x3, xzr
	stp	x11, x17, [sp, #192]
	mov	x4, xzr
	mov	x5, xzr
	stp	x8, x16, [sp, #208]
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	mov	x1, #-3689348814741910324       // =0xcccccccccccccccc
	ldr	w2, [sp, #104]
	mov	w16, #10                        // =0xa
	mov	x17, #4294967296                // =0x100000000
	mov	x8, #98784247808                // =0x1700000000
	mov	w0, #22                         // =0x16
	movk	x1, #52429
	mov	x3, #-4294967296                // =0xffffffff00000000
	mov	x18, #4294967296                // =0x100000000
	strb	w16, [sp, #87]
.LBB0_66:                               // =>This Inner Loop Header: Depth=1
	umulh	x4, x2, x1
	cmp	x2, #9
	add	x18, x18, x17
	add	x8, x8, x3
	lsr	x4, x4, #3
	msub	w5, w4, w16, w2
	orr	w2, w5, #0x30
	strb	w2, [x15, x0]
	sub	x0, x0, #1
	mov	x2, x4
	b.hi	.LBB0_66
// %bb.67:
	adrp	x15, .L.str.16
	add	x15, x15, :lo12:.L.str.16
	mov	w17, #3                         // =0x3
	stp	x15, x17, [sp, #176]
	add	x17, sp, #64
	asr	x18, x18, #32
	add	x8, x17, x8, asr #32
	mov	w0, #1                          // =0x1
	mov	x3, xzr
	stp	x11, x0, [sp, #192]
	mov	w0, #1                          // =0x1
	mov	x4, xzr
	stp	x8, x18, [sp, #208]
	mov	x5, xzr
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	mov	x0, xzr
	mov	w8, #172                        // =0xac
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	w8, #129                        // =0x81
	mov	w1, #10                         // =0xa
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	ldr	w8, [x13, :lo12:hits]
	mov	x1, #-3689348814741910324       // =0xcccccccccccccccc
	mov	x16, xzr
	mov	w18, #10                        // =0xa
	mov	x0, #98784247808                // =0x1700000000
	movk	x1, #52429
	cmp	w8, #0
	mov	x3, #-4294967296                // =0xffffffff00000000
	strb	w18, [sp, #87]
	cneg	w2, w8, mi
.LBB0_68:                               // =>This Inner Loop Header: Depth=1
	umulh	x4, x2, x1
	add	x6, x17, x16
	cmp	x2, #9
	sub	x16, x16, #1
	add	x0, x0, x3
	lsr	x4, x4, #3
	msub	w5, w4, w18, w2
	mov	x2, x4
	orr	w5, w5, #0x30
	strb	w5, [x6, #22]
	b.hi	.LBB0_68
// %bb.69:
	tbnz	w8, #31, .LBB0_71
// %bb.70:
	asr	x8, x0, #32
	add	w17, w16, #23
	b	.LBB0_72
.LBB0_71:
	add	w17, w16, #22
	add	x16, sp, #64
	mov	w18, #45                        // =0x2d
	sxtw	x8, w17
	strb	w18, [x16, x8]
.LBB0_72:
	mov	w0, #24                         // =0x18
	adrp	x16, .L.str.17
	add	x16, x16, :lo12:.L.str.17
	mov	w18, #4                         // =0x4
	sub	w17, w0, w17
	mov	w0, #1                          // =0x1
	stp	x16, x18, [sp, #176]
	add	x16, sp, #64
	sxtw	x17, w17
	mov	w18, #1                         // =0x1
	add	x8, x16, x8
	mov	x3, xzr
	stp	x11, x18, [sp, #192]
	mov	x4, xzr
	mov	x5, xzr
	stp	x8, x17, [sp, #208]
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	add	x1, sp, #112
	mov	w0, #1                          // =0x1
	add	x2, sp, #104
	mov	w8, #135                        // =0x87
	mov	w3, #8                          // =0x8
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	x2, #-3689348814741910324       // =0xcccccccccccccccc
	mov	w18, #10                        // =0xa
	ldr	w3, [sp, #104]
	mov	x0, #4294967296                 // =0x100000000
	mov	x8, #98784247808                // =0x1700000000
	mov	w1, #22                         // =0x16
	movk	x2, #52429
	mov	x4, #-4294967296                // =0xffffffff00000000
	mov	x17, #4294967296                // =0x100000000
	strb	w18, [sp, #87]
.LBB0_73:                               // =>This Inner Loop Header: Depth=1
	umulh	x5, x3, x2
	cmp	x3, #9
	add	x17, x17, x0
	add	x8, x8, x4
	lsr	x5, x5, #3
	msub	w6, w5, w18, w3
	orr	w3, w6, #0x30
	strb	w3, [x16, x1]
	sub	x1, x1, #1
	mov	x3, x5
	b.hi	.LBB0_73
// %bb.74:
	mov	w18, #3                         // =0x3
	asr	x17, x17, #32
	mov	w0, #1                          // =0x1
	stp	x15, x18, [sp, #176]
	add	x15, sp, #64
	mov	w18, #1                         // =0x1
	add	x8, x15, x8, asr #32
	stp	x11, x18, [sp, #192]
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	add	x1, sp, #176
	stp	x8, x17, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	mov	x16, xzr
	mov	w18, #10                        // =0xa
	ldr	w8, [x13, :lo12:hits]
	mov	x0, #-3689348814741910324       // =0xcccccccccccccccc
	mov	x17, #98784247808               // =0x1700000000
	movk	x0, #52429
	mov	x1, #-4294967296                // =0xffffffff00000000
	strb	w18, [sp, #87]
	cmp	w8, #0
	cneg	w2, w8, mi
.LBB0_75:                               // =>This Inner Loop Header: Depth=1
	umulh	x3, x2, x0
	add	x5, x15, x16
	cmp	x2, #9
	sub	x16, x16, #1
	add	x17, x17, x1
	lsr	x3, x3, #3
	msub	w4, w3, w18, w2
	mov	x2, x3
	orr	w4, w4, #0x30
	strb	w4, [x5, #22]
	b.hi	.LBB0_75
// %bb.76:
	tbnz	w8, #31, .LBB0_78
// %bb.77:
	asr	x8, x17, #32
	add	w17, w16, #23
	b	.LBB0_79
.LBB0_78:
	add	w17, w16, #22
	add	x15, sp, #64
	mov	w16, #45                        // =0x2d
	sxtw	x8, w17
	strb	w16, [x15, x8]
.LBB0_79:
	mov	w0, #24                         // =0x18
	adrp	x16, .L.str.18
	add	x16, x16, :lo12:.L.str.18
	mov	w18, #4                         // =0x4
	sub	w17, w0, w17
	mov	w0, #1                          // =0x1
	stp	x16, x18, [sp, #176]
	add	x16, sp, #64
	sxtw	x17, w17
	mov	w18, #1                         // =0x1
	add	x8, x16, x8
	mov	x3, xzr
	stp	x11, x18, [sp, #192]
	mov	x4, xzr
	mov	x5, xzr
	stp	x8, x17, [sp, #208]
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	stp	xzr, xzr, [sp, #192]
	stp	x18, xzr, [sp, #176]
	mov	w0, #12                         // =0xc
	mov	w8, #134                        // =0x86
	mov	x2, xzr
	mov	w3, #8                          // =0x8
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x18, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x15, xzr
	mov	w17, #10                        // =0xa
	cneg	x2, x0, mi
	mov	x8, #98784247808                // =0x1700000000
	movk	x18, #52429
	mov	x1, #-4294967296                // =0xffffffff00000000
	strb	w17, [sp, #87]
.LBB0_80:                               // =>This Inner Loop Header: Depth=1
	umulh	x3, x2, x18
	add	x5, x16, x15
	cmp	x2, #9
	sub	x15, x15, #1
	add	x8, x8, x1
	lsr	x3, x3, #3
	msub	w4, w3, w17, w2
	mov	x2, x3
	orr	w4, w4, #0x30
	strb	w4, [x5, #22]
	b.hi	.LBB0_80
// %bb.81:
	tbnz	x0, #63, .LBB0_83
// %bb.82:
	asr	x8, x8, #32
	add	w17, w15, #23
	b	.LBB0_84
.LBB0_83:
	add	w17, w15, #22
	add	x15, sp, #64
	mov	w16, #45                        // =0x2d
	sxtw	x8, w17
	strb	w16, [x15, x8]
.LBB0_84:
	mov	w0, #24                         // =0x18
	adrp	x16, .L.str.19
	add	x16, x16, :lo12:.L.str.19
	mov	w18, #6                         // =0x6
	sub	w17, w0, w17
	mov	w0, #1                          // =0x1
	stp	x16, x18, [sp, #176]
	add	x16, sp, #64
	sxtw	x17, w17
	mov	w18, #1                         // =0x1
	add	x8, x16, x8
	mov	x3, xzr
	stp	x11, x18, [sp, #192]
	mov	x4, xzr
	mov	x5, xzr
	stp	x8, x17, [sp, #208]
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	mov	w8, #172                        // =0xac
	mov	x0, xzr
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	w8, #129                        // =0x81
	mov	w1, #12                         // =0xc
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	stp	xzr, xzr, [sp, #192]
	stp	x12, xzr, [sp, #176]
	mov	w0, #9                          // =0x9
	add	x1, sp, #176
	mov	w8, #134                        // =0x86
	mov	x2, xzr
	mov	w3, #8                          // =0x8
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x18, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x15, xzr
	mov	w17, #10                        // =0xa
	cneg	x2, x0, mi
	mov	x8, #98784247808                // =0x1700000000
	movk	x18, #52429
	mov	x1, #-4294967296                // =0xffffffff00000000
	strb	w17, [sp, #87]
.LBB0_85:                               // =>This Inner Loop Header: Depth=1
	umulh	x3, x2, x18
	add	x5, x16, x15
	cmp	x2, #9
	sub	x15, x15, #1
	add	x8, x8, x1
	lsr	x3, x3, #3
	msub	w4, w3, w17, w2
	mov	x2, x3
	orr	w4, w4, #0x30
	strb	w4, [x5, #22]
	b.hi	.LBB0_85
// %bb.86:
	tbnz	x0, #63, .LBB0_88
// %bb.87:
	asr	x8, x8, #32
	add	w17, w15, #23
	b	.LBB0_89
.LBB0_88:
	add	w17, w15, #22
	add	x15, sp, #64
	mov	w16, #45                        // =0x2d
	sxtw	x8, w17
	strb	w16, [x15, x8]
.LBB0_89:
	mov	w0, #24                         // =0x18
	adrp	x16, .L.str.20
	add	x16, x16, :lo12:.L.str.20
	mov	w18, #3                         // =0x3
	sub	w17, w0, w17
	mov	w0, #1                          // =0x1
	stp	x16, x18, [sp, #176]
	add	x16, sp, #64
	sxtw	x17, w17
	mov	w18, #1                         // =0x1
	add	x8, x16, x8
	mov	x3, xzr
	stp	x11, x18, [sp, #192]
	mov	x4, xzr
	mov	x5, xzr
	stp	x8, x17, [sp, #208]
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	mov	w8, #172                        // =0xac
	mov	x0, xzr
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	w8, #129                        // =0x81
	mov	w1, #99                         // =0x63
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x18, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x15, xzr
	mov	w17, #10                        // =0xa
	cneg	x2, x0, mi
	mov	x8, #98784247808                // =0x1700000000
	movk	x18, #52429
	mov	x1, #-4294967296                // =0xffffffff00000000
	strb	w17, [sp, #87]
.LBB0_90:                               // =>This Inner Loop Header: Depth=1
	umulh	x3, x2, x18
	add	x5, x16, x15
	cmp	x2, #9
	sub	x15, x15, #1
	add	x8, x8, x1
	lsr	x3, x3, #3
	msub	w4, w3, w17, w2
	mov	x2, x3
	orr	w4, w4, #0x30
	strb	w4, [x5, #22]
	b.hi	.LBB0_90
// %bb.91:
	tbnz	x0, #63, .LBB0_93
// %bb.92:
	asr	x8, x8, #32
	add	w17, w15, #23
	b	.LBB0_94
.LBB0_93:
	add	w17, w15, #22
	add	x15, sp, #64
	mov	w16, #45                        // =0x2d
	sxtw	x8, w17
	strb	w16, [x15, x8]
.LBB0_94:
	mov	w0, #24                         // =0x18
	adrp	x16, .L.str.21
	add	x16, x16, :lo12:.L.str.21
	mov	w18, #6                         // =0x6
	sub	w17, w0, w17
	mov	w0, #1                          // =0x1
	stp	x16, x18, [sp, #176]
	add	x16, sp, #64
	sxtw	x17, w17
	mov	w18, #1                         // =0x1
	add	x8, x16, x8
	mov	x3, xzr
	stp	x11, x18, [sp, #192]
	mov	x4, xzr
	mov	x5, xzr
	stp	x8, x17, [sp, #208]
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	mov	w8, #129                        // =0x81
	mov	w0, #57599                      // =0xe0ff
	mov	x1, xzr
	mov	x2, xzr
	movk	w0, #1525, lsl #16
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x18, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x15, xzr
	mov	w17, #10                        // =0xa
	cneg	x2, x0, mi
	mov	x8, #98784247808                // =0x1700000000
	movk	x18, #52429
	mov	x1, #-4294967296                // =0xffffffff00000000
	strb	w17, [sp, #87]
.LBB0_95:                               // =>This Inner Loop Header: Depth=1
	umulh	x3, x2, x18
	add	x5, x16, x15
	cmp	x2, #9
	sub	x15, x15, #1
	add	x8, x8, x1
	lsr	x3, x3, #3
	msub	w4, w3, w17, w2
	mov	x2, x3
	orr	w4, w4, #0x30
	strb	w4, [x5, #22]
	b.hi	.LBB0_95
// %bb.96:
	tbnz	x0, #63, .LBB0_98
// %bb.97:
	asr	x8, x8, #32
	add	w16, w15, #23
	b	.LBB0_99
.LBB0_98:
	add	w16, w15, #22
	add	x15, sp, #64
	mov	w17, #45                        // =0x2d
	sxtw	x8, w16
	strb	w17, [x15, x8]
.LBB0_99:
	adrp	x15, .L.str.22
	add	x15, x15, :lo12:.L.str.22
	mov	w17, #4                         // =0x4
	stp	x15, x17, [sp, #176]
	mov	w17, #24                        // =0x18
	add	x15, sp, #64
	sub	w16, w17, w16
	mov	w18, #1                         // =0x1
	add	x8, x15, x8
	sxtw	x16, w16
	stp	x11, x18, [sp, #192]
	mov	w0, #1                          // =0x1
	add	x1, sp, #176
	mov	w2, #3                          // =0x3
	mov	x3, xzr
	stp	x8, x16, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	w8, #220                        // =0xdc
	mov	w0, #17                         // =0x11
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cbnz	x0, .LBB0_101
// %bb.100:
	mov	w8, #16384                      // =0x4000
	mov	x2, xzr
	mov	x4, xzr
	str	w8, [sp, #112]
	mov	x5, xzr
	mov	x16, x0
	add	x1, sp, #112
	mov	w8, #135                        // =0x87
	mov	w3, #8                          // =0x8
	//APP
	svc	#0
	//NO_APP
	mov	w8, #172                        // =0xac
	mov	x1, xzr
	mov	x0, xzr
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	w8, #129                        // =0x81
	mov	w1, #15                         // =0xf
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	w8, #2609                       // =0xa31
	mov	w17, #4                         // =0x4
	strh	w8, [sp, #86]
	adrp	x8, .L.str.23
	add	x8, x8, :lo12:.L.str.23
	stp	x8, x17, [sp, #176]
	mov	w17, #1                         // =0x1
	add	x18, x15, #22
	mov	w6, #2                          // =0x2
	stp	x11, x17, [sp, #192]
	mov	w0, #1                          // =0x1
	stp	x18, x6, [sp, #208]
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	add	x1, sp, #112
	mov	w0, #1                          // =0x1
	mov	w8, #135                        // =0x87
	mov	x2, xzr
	mov	w3, #8                          // =0x8
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	w7, #2608                       // =0xa30
	mov	w8, #8                          // =0x8
	adrp	x0, .L.str.10
	add	x0, x0, :lo12:.L.str.10
	strh	w7, [sp, #86]
	stp	x0, x8, [sp, #176]
	mov	w0, #1                          // =0x1
	add	x1, sp, #176
	stp	x11, x17, [sp, #192]
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	stp	x18, x6, [sp, #208]
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	x0, x16
.LBB0_101:
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	add	x1, sp, #140
	mov	w8, #260                        // =0x104
	//APP
	svc	#0
	//NO_APP
	mov	x16, xzr
	mov	w18, #10                        // =0xa
	ldr	w8, [sp, #140]
	mov	x0, #-3689348814741910324       // =0xcccccccccccccccc
	mov	x17, #98784247808               // =0x1700000000
	movk	x0, #52429
	mov	x1, #-4294967296                // =0xffffffff00000000
	strb	w18, [sp, #87]
	cmp	w8, #0
	cneg	w2, w8, mi
.LBB0_102:                              // =>This Inner Loop Header: Depth=1
	umulh	x3, x2, x0
	add	x5, x15, x16
	cmp	x2, #9
	sub	x16, x16, #1
	add	x17, x17, x1
	lsr	x3, x3, #3
	msub	w4, w3, w18, w2
	mov	x2, x3
	orr	w4, w4, #0x30
	strb	w4, [x5, #22]
	b.hi	.LBB0_102
// %bb.103:
	tbnz	w8, #31, .LBB0_105
// %bb.104:
	asr	x8, x17, #32
	add	w17, w16, #23
	b	.LBB0_106
.LBB0_105:
	add	w17, w16, #22
	add	x15, sp, #64
	mov	w16, #45                        // =0x2d
	sxtw	x8, w17
	strb	w16, [x15, x8]
.LBB0_106:
	mov	w16, #9                         // =0x9
	mov	w18, #1                         // =0x1
	mov	w0, #1                          // =0x1
	stp	x10, x16, [sp, #176]
	mov	w10, #24                        // =0x18
	add	x16, sp, #64
	sub	w10, w10, w17
	add	x8, x16, x8
	stp	x11, x18, [sp, #192]
	sxtw	x10, w10
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	add	x1, sp, #176
	mov	w2, #3                          // =0x3
	stp	x8, x10, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	w17, #10                        // =0xa
	//APP
	svc	#0
	//NO_APP
	adrp	x1, .L.str.24
	add	x1, x1, :lo12:.L.str.24
	mov	x0, #-100                       // =0xffffffffffffff9c
	mov	w8, #56                         // =0x38
	mov	w2, #578                        // =0x242
	mov	w3, #384                        // =0x180
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	x10, x0
	stp	x11, x18, [sp, #192]
	cmp	w10, #2
	mov	w0, #4                          // =0x4
	mov	w18, #2                         // =0x2
	cset	w8, gt
	strb	w17, [sp, #87]
	sxtw	x10, w10
	orr	w8, w8, #0x30
	add	x1, sp, #176
	mov	w2, #3                          // =0x3
	strb	w8, [sp, #86]
	adrp	x8, .L.str.25
	add	x8, x8, :lo12:.L.str.25
	stp	x8, x0, [sp, #176]
	add	x8, x16, #22
	mov	w0, #1                          // =0x1
	stp	x8, x18, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	x0, x10
	adrp	x1, .L.str.27
	add	x1, x1, :lo12:.L.str.27
	mov	w8, #68                         // =0x44
	mov	w2, #8                          // =0x8
	mov	w3, #4                          // =0x4
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x18, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x15, xzr
	cneg	x1, x0, mi
	mov	x8, #98784247808                // =0x1700000000
	movk	x18, #52429
	mov	x2, #-4294967296                // =0xffffffff00000000
	strb	w17, [sp, #87]
.LBB0_107:                              // =>This Inner Loop Header: Depth=1
	umulh	x3, x1, x18
	add	x5, x16, x15
	cmp	x1, #9
	sub	x15, x15, #1
	add	x8, x8, x2
	lsr	x3, x3, #3
	msub	w4, w3, w17, w1
	mov	x1, x3
	orr	w4, w4, #0x30
	strb	w4, [x5, #22]
	b.hi	.LBB0_107
// %bb.108:
	tbnz	x0, #63, .LBB0_110
// %bb.109:
	asr	x8, x8, #32
	add	w17, w15, #23
	b	.LBB0_111
.LBB0_110:
	add	w17, w15, #22
	add	x15, sp, #64
	mov	w16, #45                        // =0x2d
	sxtw	x8, w17
	strb	w16, [x15, x8]
.LBB0_111:
	mov	w0, #24                         // =0x18
	adrp	x16, .L.str.26
	add	x16, x16, :lo12:.L.str.26
	mov	w18, #6                         // =0x6
	sub	w17, w0, w17
	mov	w0, #1                          // =0x1
	stp	x16, x18, [sp, #176]
	add	x16, sp, #64
	sxtw	x17, w17
	mov	w18, #1                         // =0x1
	add	x8, x16, x8
	mov	x3, xzr
	stp	x11, x18, [sp, #192]
	mov	x4, xzr
	mov	x5, xzr
	stp	x8, x17, [sp, #208]
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	add	x1, sp, #120
	mov	x0, x10
	mov	w8, #67                         // =0x43
	mov	w2, #4                          // =0x4
	mov	w3, #6                          // =0x6
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x18, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x15, xzr
	mov	w17, #10                        // =0xa
	cneg	x2, x0, mi
	mov	x8, #98784247808                // =0x1700000000
	movk	x18, #52429
	mov	x1, #-4294967296                // =0xffffffff00000000
	strb	w17, [sp, #87]
.LBB0_112:                              // =>This Inner Loop Header: Depth=1
	umulh	x3, x2, x18
	add	x5, x16, x15
	cmp	x2, #9
	sub	x15, x15, #1
	add	x8, x8, x1
	lsr	x3, x3, #3
	msub	w4, w3, w17, w2
	mov	x2, x3
	orr	w4, w4, #0x30
	strb	w4, [x5, #22]
	b.hi	.LBB0_112
// %bb.113:
	tbnz	x0, #63, .LBB0_115
// %bb.114:
	asr	x8, x8, #32
	add	w16, w15, #23
	b	.LBB0_116
.LBB0_115:
	add	w16, w15, #22
	add	x15, sp, #64
	mov	w17, #45                        // =0x2d
	sxtw	x8, w16
	strb	w17, [x15, x8]
.LBB0_116:
	adrp	x17, .L.str.28
	add	x17, x17, :lo12:.L.str.28
	mov	w18, #5                         // =0x5
	stp	x17, x18, [sp, #176]
	mov	w18, #24                        // =0x18
	add	x6, sp, #64
	sub	w16, w18, w16
	mov	w17, #1                         // =0x1
	add	x8, x6, x8
	sxtw	x16, w16
	stp	x11, x17, [sp, #192]
	mov	w0, #1                          // =0x1
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	stp	x8, x16, [sp, #208]
	mov	w8, #66                         // =0x42
	add	x1, sp, #176
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	mov	w8, #2608                       // =0xa30
	mov	x15, xzr
	strh	w8, [sp, #86]
	add	x16, sp, #120
	add	x8, x6, #22
	strb	wzr, [sp, #124]
	strb	wzr, [sp, #122]
	str	x16, [sp, #176]
.LBB0_117:                              // =>This Inner Loop Header: Depth=1
	ldrb	w17, [x16, x15]
	add	x15, x15, #1
	cbnz	w17, .LBB0_117
// %bb.118:
	sub	x15, x15, #1
	mov	w0, #1                          // =0x1
	add	x1, sp, #176
	stp	x15, x11, [sp, #184]
	mov	w15, #1                         // =0x1
	mov	w2, #3                          // =0x3
	stp	x15, x8, [sp, #200]
	mov	w15, #2                         // =0x2
	mov	w8, #66                         // =0x42
	str	x15, [sp, #216]
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	w8, #80                         // =0x50
	mov	x0, x10
	mov	x1, x9
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	adrp	x15, .L.str.38
	add	x15, x15, :lo12:.L.str.38
	cbnz	x0, .LBB0_120
// %bb.119:
	ldr	w8, [x9, #48]
	cmp	w8, #12
	b.eq	.LBB0_121
.LBB0_120:
	adrp	x8, .LCPI0_0
	mov	w16, #13                        // =0xd
	mov	w0, #1                          // =0x1
	ldr	d0, [x8, :lo12:.LCPI0_0]
	stp	x15, x16, [sp, #176]
	add	x8, sp, #64
	mov	w16, #1                         // =0x1
	add	x8, x8, #20
	add	x1, sp, #176
	stp	x11, x16, [sp, #192]
	mov	w16, #4                         // =0x4
	mov	w2, #3                          // =0x3
	str	s0, [sp, #84]
	mov	x3, xzr
	mov	x4, xzr
	stp	x8, x16, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
.LBB0_121:
	adrp	x8, big+16
	mov	w16, #33152                     // =0x8180
	ldr	w8, [x8, :lo12:big+16]
	cmp	w8, w16
	b.eq	.LBB0_123
// %bb.122:
	adrp	x8, .LCPI0_1
	mov	w16, #13                        // =0xd
	mov	w0, #1                          // =0x1
	ldr	d0, [x8, :lo12:.LCPI0_1]
	stp	x15, x16, [sp, #176]
	add	x8, sp, #64
	mov	w16, #1                         // =0x1
	add	x8, x8, #20
	add	x1, sp, #176
	stp	x11, x16, [sp, #192]
	mov	w16, #4                         // =0x4
	mov	w2, #3                          // =0x3
	str	s0, [sp, #84]
	mov	x3, xzr
	mov	x4, xzr
	stp	x8, x16, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
.LBB0_123:
	mov	x0, #-100                       // =0xffffffffffffff9c
	adrp	x1, .L.str.24
	add	x1, x1, :lo12:.L.str.24
	mov	w8, #79                         // =0x4f
	mov	x2, x9
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cbnz	x0, .LBB0_125
// %bb.124:
	ldr	w8, [x9, #48]
	cmp	w8, #12
	b.eq	.LBB0_126
.LBB0_125:
	adrp	x8, .LCPI0_2
	mov	w9, #13                         // =0xd
	mov	w0, #1                          // =0x1
	ldr	d0, [x8, :lo12:.LCPI0_2]
	stp	x15, x9, [sp, #176]
	add	x8, sp, #64
	mov	w9, #1                          // =0x1
	add	x8, x8, #20
	add	x1, sp, #176
	stp	x11, x9, [sp, #192]
	mov	w9, #4                          // =0x4
	mov	w2, #3                          // =0x3
	str	s0, [sp, #84]
	mov	x3, xzr
	mov	x4, xzr
	stp	x8, x9, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
.LBB0_126:
	adrp	x9, big
	add	x9, x9, :lo12:big
	mov	x0, #-100                       // =0xffffffffffffff9c
	adrp	x1, .L.str.29
	add	x1, x1, :lo12:.L.str.29
	mov	w8, #79                         // =0x4f
	mov	x2, x9
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cmn	x0, #2
	b.eq	.LBB0_128
// %bb.127:
	adrp	x8, .LCPI0_3
	mov	w16, #13                        // =0xd
	mov	w0, #1                          // =0x1
	ldr	d0, [x8, :lo12:.LCPI0_3]
	stp	x15, x16, [sp, #176]
	add	x8, sp, #64
	mov	w16, #1                         // =0x1
	add	x8, x8, #20
	add	x1, sp, #176
	stp	x11, x16, [sp, #192]
	mov	w16, #4                         // =0x4
	mov	w2, #3                          // =0x3
	str	s0, [sp, #84]
	mov	x3, xzr
	mov	x4, xzr
	stp	x8, x16, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
.LBB0_128:
	mov	x0, x9
	mov	w8, #169                        // =0xa9
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cbnz	x0, .LBB0_130
// %bb.129:
	ldr	x8, [x9]
	mov	w9, #4096                       // =0x1000
	movk	w9, #24414, lsl #16
	cmp	x8, x9
	b.hi	.LBB0_131
.LBB0_130:
	adrp	x8, .LCPI0_4
	mov	w9, #13                         // =0xd
	mov	w0, #1                          // =0x1
	ldr	d0, [x8, :lo12:.LCPI0_4]
	stp	x15, x9, [sp, #176]
	add	x8, sp, #64
	mov	w9, #1                          // =0x1
	add	x8, x8, #20
	add	x1, sp, #176
	stp	x11, x9, [sp, #192]
	mov	w9, #4                          // =0x4
	mov	w2, #3                          // =0x3
	str	s0, [sp, #84]
	mov	x3, xzr
	mov	x4, xzr
	stp	x8, x9, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
.LBB0_131:
	mov	x0, x10
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	mov	w8, #29                         // =0x1d
	adrp	x2, big
	add	x2, x2, :lo12:big
	mov	w1, #21505                      // =0x5401
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x17, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x9, xzr
	mov	w16, #10                        // =0xa
	cneg	x1, x0, mi
	mov	x8, #98784247808                // =0x1700000000
	movk	x17, #52429
	add	x18, sp, #64
	mov	x2, #-4294967296                // =0xffffffff00000000
	strb	w16, [sp, #87]
.LBB0_132:                              // =>This Inner Loop Header: Depth=1
	umulh	x3, x1, x17
	add	x5, x18, x9
	cmp	x1, #9
	sub	x9, x9, #1
	add	x8, x8, x2
	lsr	x3, x3, #3
	msub	w4, w3, w16, w1
	mov	x1, x3
	orr	w4, w4, #0x30
	strb	w4, [x5, #22]
	b.hi	.LBB0_132
// %bb.133:
	tbnz	x0, #63, .LBB0_135
// %bb.134:
	asr	x8, x8, #32
	add	w18, w9, #23
	b	.LBB0_136
.LBB0_135:
	add	w18, w9, #22
	add	x9, sp, #64
	mov	w16, #45                        // =0x2d
	sxtw	x8, w18
	strb	w16, [x9, x8]
.LBB0_136:
	mov	w1, #24                         // =0x18
	adrp	x9, .L.str.30
	add	x9, x9, :lo12:.L.str.30
	mov	w17, #5                         // =0x5
	sub	w18, w1, w18
	mov	w0, #1                          // =0x1
	stp	x9, x17, [sp, #176]
	add	x17, sp, #64
	sxtw	x18, w18
	add	x8, x17, x8
	stp	x11, x0, [sp, #192]
	mov	w0, #1                          // =0x1
	stp	x8, x18, [sp, #208]
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	mov	w1, #21505                      // =0x5401
	mov	w0, #77                         // =0x4d
	adrp	x2, big
	add	x2, x2, :lo12:big
	mov	w8, #29                         // =0x1d
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x1, #-3689348814741910324       // =0xcccccccccccccccc
	mov	x16, xzr
	mov	w18, #10                        // =0xa
	cneg	x3, x0, mi
	mov	x8, #98784247808                // =0x1700000000
	movk	x1, #52429
	mov	x2, #-4294967296                // =0xffffffff00000000
	strb	w18, [sp, #87]
.LBB0_137:                              // =>This Inner Loop Header: Depth=1
	umulh	x4, x3, x1
	add	x6, x17, x16
	cmp	x3, #9
	sub	x16, x16, #1
	add	x8, x8, x2
	lsr	x4, x4, #3
	msub	w5, w4, w18, w3
	mov	x3, x4
	orr	w5, w5, #0x30
	strb	w5, [x6, #22]
	b.hi	.LBB0_137
// %bb.138:
	tbnz	x0, #63, .LBB0_140
// %bb.139:
	asr	x8, x8, #32
	add	w17, w16, #23
	b	.LBB0_141
.LBB0_140:
	add	w17, w16, #22
	add	x16, sp, #64
	mov	w18, #45                        // =0x2d
	sxtw	x8, w17
	strb	w18, [x16, x8]
.LBB0_141:
	mov	w0, #24                         // =0x18
	mov	w18, #5                         // =0x5
	mov	x3, xzr
	sub	w17, w0, w17
	stp	x9, x18, [sp, #176]
	add	x9, sp, #64
	sxtw	x17, w17
	mov	w18, #1                         // =0x1
	add	x8, x9, x8
	stp	x11, x18, [sp, #192]
	mov	w0, #1                          // =0x1
	mov	x4, xzr
	stp	x8, x17, [sp, #208]
	mov	x5, xzr
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	mov	x0, x10
	mov	w8, #32                         // =0x20
	mov	w1, #2                          // =0x2
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x17, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x16, xzr
	mov	w10, #10                        // =0xa
	cneg	x1, x0, mi
	mov	x8, #98784247808                // =0x1700000000
	movk	x17, #52429
	mov	x18, #-4294967296               // =0xffffffff00000000
	strb	w10, [sp, #87]
.LBB0_142:                              // =>This Inner Loop Header: Depth=1
	umulh	x2, x1, x17
	add	x4, x9, x16
	cmp	x1, #9
	sub	x16, x16, #1
	add	x8, x8, x18
	lsr	x2, x2, #3
	msub	w3, w2, w10, w1
	mov	x1, x2
	orr	w3, w3, #0x30
	strb	w3, [x4, #22]
	b.hi	.LBB0_142
// %bb.143:
	tbnz	x0, #63, .LBB0_145
// %bb.144:
	asr	x8, x8, #32
	add	w16, w16, #23
	b	.LBB0_146
.LBB0_145:
	add	w16, w16, #22
	add	x9, sp, #64
	mov	w10, #45                        // =0x2d
	sxtw	x8, w16
	strb	w10, [x9, x8]
.LBB0_146:
	mov	w18, #24                        // =0x18
	adrp	x10, .L.str.31
	add	x10, x10, :lo12:.L.str.31
	mov	w17, #4                         // =0x4
	sub	w16, w18, w16
	mov	w0, #1                          // =0x1
	stp	x10, x17, [sp, #176]
	add	x10, sp, #64
	sxtw	x16, w16
	mov	w17, #1                         // =0x1
	add	x8, x10, x8
	mov	x3, xzr
	stp	x11, x17, [sp, #192]
	mov	x4, xzr
	mov	x5, xzr
	stp	x8, x16, [sp, #208]
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	mov	w8, #99                         // =0x63
	adrp	x0, big
	add	x0, x0, :lo12:big
	mov	w1, #24                         // =0x18
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x17, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x9, xzr
	mov	w16, #10                        // =0xa
	cneg	x1, x0, mi
	mov	x8, #98784247808                // =0x1700000000
	movk	x17, #52429
	mov	x18, #-4294967296               // =0xffffffff00000000
	strb	w16, [sp, #87]
.LBB0_147:                              // =>This Inner Loop Header: Depth=1
	umulh	x2, x1, x17
	add	x4, x10, x9
	cmp	x1, #9
	sub	x9, x9, #1
	add	x8, x8, x18
	lsr	x2, x2, #3
	msub	w3, w2, w16, w1
	mov	x1, x2
	orr	w3, w3, #0x30
	strb	w3, [x4, #22]
	b.hi	.LBB0_147
// %bb.148:
	tbnz	x0, #63, .LBB0_150
// %bb.149:
	asr	x8, x8, #32
	add	w16, w9, #23
	b	.LBB0_151
.LBB0_150:
	add	w16, w9, #22
	add	x9, sp, #64
	mov	w10, #45                        // =0x2d
	sxtw	x8, w16
	strb	w10, [x9, x8]
.LBB0_151:
	mov	w18, #24                        // =0x18
	adrp	x10, .L.str.32
	add	x10, x10, :lo12:.L.str.32
	mov	w17, #6                         // =0x6
	sub	w16, w18, w16
	mov	w0, #1                          // =0x1
	stp	x10, x17, [sp, #176]
	add	x10, sp, #64
	sxtw	x16, w16
	mov	w17, #1                         // =0x1
	add	x8, x10, x8
	mov	x3, xzr
	stp	x11, x17, [sp, #192]
	mov	x4, xzr
	mov	x5, xzr
	stp	x8, x16, [sp, #208]
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	adrp	x1, .L.str.24
	add	x1, x1, :lo12:.L.str.24
	mov	x0, #-100                       // =0xffffffffffffff9c
	mov	w8, #35                         // =0x23
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	w8, #179                        // =0xb3
	adrp	x0, big
	add	x0, x0, :lo12:big
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x17, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x9, xzr
	mov	w16, #10                        // =0xa
	cneg	x1, x0, mi
	mov	x8, #98784247808                // =0x1700000000
	movk	x17, #52429
	mov	x18, #-4294967296               // =0xffffffff00000000
	strb	w16, [sp, #87]
.LBB0_152:                              // =>This Inner Loop Header: Depth=1
	umulh	x2, x1, x17
	add	x4, x10, x9
	cmp	x1, #9
	sub	x9, x9, #1
	add	x8, x8, x18
	lsr	x2, x2, #3
	msub	w3, w2, w16, w1
	mov	x1, x2
	orr	w3, w3, #0x30
	strb	w3, [x4, #22]
	b.hi	.LBB0_152
// %bb.153:
	tbnz	x0, #63, .LBB0_155
// %bb.154:
	asr	x8, x8, #32
	add	w16, w9, #23
	b	.LBB0_156
.LBB0_155:
	add	w16, w9, #22
	add	x9, sp, #64
	mov	w10, #45                        // =0x2d
	sxtw	x8, w16
	strb	w10, [x9, x8]
.LBB0_156:
	mov	w18, #24                        // =0x18
	adrp	x10, .L.str.33
	add	x10, x10, :lo12:.L.str.33
	mov	w17, #7                         // =0x7
	sub	w16, w18, w16
	mov	w0, #1                          // =0x1
	stp	x10, x17, [sp, #176]
	add	x10, sp, #64
	sxtw	x16, w16
	mov	w17, #1                         // =0x1
	add	x8, x10, x8
	mov	x3, xzr
	stp	x11, x17, [sp, #192]
	mov	x4, xzr
	mov	x5, xzr
	stp	x8, x16, [sp, #208]
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	adrp	x1, big
	add	x1, x1, :lo12:big
	mov	x0, xzr
	mov	w8, #165                        // =0xa5
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x17, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x9, xzr
	mov	w16, #10                        // =0xa
	cneg	x1, x0, mi
	mov	x8, #98784247808                // =0x1700000000
	movk	x17, #52429
	mov	x18, #-4294967296               // =0xffffffff00000000
	strb	w16, [sp, #87]
.LBB0_157:                              // =>This Inner Loop Header: Depth=1
	umulh	x2, x1, x17
	add	x4, x10, x9
	cmp	x1, #9
	sub	x9, x9, #1
	add	x8, x8, x18
	lsr	x2, x2, #3
	msub	w3, w2, w16, w1
	mov	x1, x2
	orr	w3, w3, #0x30
	strb	w3, [x4, #22]
	b.hi	.LBB0_157
// %bb.158:
	tbnz	x0, #63, .LBB0_160
// %bb.159:
	asr	x8, x8, #32
	add	w16, w9, #23
	b	.LBB0_161
.LBB0_160:
	add	w16, w9, #22
	add	x9, sp, #64
	mov	w10, #45                        // =0x2d
	sxtw	x8, w16
	strb	w10, [x9, x8]
.LBB0_161:
	mov	w18, #24                        // =0x18
	adrp	x10, .L.str.34
	add	x10, x10, :lo12:.L.str.34
	mov	w17, #5                         // =0x5
	sub	w16, w18, w16
	mov	w0, #1                          // =0x1
	stp	x10, x17, [sp, #176]
	add	x10, sp, #64
	sxtw	x16, w16
	mov	w17, #1                         // =0x1
	add	x8, x10, x8
	mov	x3, xzr
	stp	x11, x17, [sp, #192]
	mov	x4, xzr
	mov	x5, xzr
	stp	x8, x16, [sp, #208]
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	adrp	x1, big
	add	x1, x1, :lo12:big
	mov	w0, #1                          // =0x1
	mov	w8, #114                        // =0x72
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x17, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x9, xzr
	mov	w16, #10                        // =0xa
	cneg	x1, x0, mi
	mov	x8, #98784247808                // =0x1700000000
	movk	x17, #52429
	mov	x18, #-4294967296               // =0xffffffff00000000
	strb	w16, [sp, #87]
.LBB0_162:                              // =>This Inner Loop Header: Depth=1
	umulh	x2, x1, x17
	add	x4, x10, x9
	cmp	x1, #9
	sub	x9, x9, #1
	add	x8, x8, x18
	lsr	x2, x2, #3
	msub	w3, w2, w16, w1
	mov	x1, x2
	orr	w3, w3, #0x30
	strb	w3, [x4, #22]
	b.hi	.LBB0_162
// %bb.163:
	tbnz	x0, #63, .LBB0_165
// %bb.164:
	asr	x8, x8, #32
	add	w16, w9, #23
	b	.LBB0_166
.LBB0_165:
	add	w16, w9, #22
	add	x9, sp, #64
	mov	w10, #45                        // =0x2d
	sxtw	x8, w16
	strb	w10, [x9, x8]
.LBB0_166:
	mov	w18, #24                        // =0x18
	adrp	x10, .L.str.35
	add	x10, x10, :lo12:.L.str.35
	mov	w17, #3                         // =0x3
	sub	w16, w18, w16
	mov	w0, #1                          // =0x1
	stp	x10, x17, [sp, #176]
	add	x10, sp, #64
	sxtw	x16, w16
	mov	w17, #1                         // =0x1
	add	x8, x10, x8
	mov	x3, xzr
	stp	x11, x17, [sp, #192]
	mov	x4, xzr
	mov	x5, xzr
	stp	x8, x16, [sp, #208]
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	adrp	x3, big
	add	x3, x3, :lo12:big
	mov	x0, xzr
	mov	w8, #261                        // =0x105
	mov	w1, #7                          // =0x7
	mov	x2, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cmp	x0, #0
	mov	x17, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x9, xzr
	mov	w16, #10                        // =0xa
	cneg	x1, x0, mi
	mov	x8, #98784247808                // =0x1700000000
	movk	x17, #52429
	mov	x18, #-4294967296               // =0xffffffff00000000
	strb	w16, [sp, #87]
.LBB0_167:                              // =>This Inner Loop Header: Depth=1
	umulh	x2, x1, x17
	add	x4, x10, x9
	cmp	x1, #9
	sub	x9, x9, #1
	add	x8, x8, x18
	lsr	x2, x2, #3
	msub	w3, w2, w16, w1
	mov	x1, x2
	orr	w3, w3, #0x30
	strb	w3, [x4, #22]
	b.hi	.LBB0_167
// %bb.168:
	tbnz	x0, #63, .LBB0_170
// %bb.169:
	asr	x8, x8, #32
	add	w9, w9, #23
	b	.LBB0_171
.LBB0_170:
	add	w9, w9, #22
	add	x10, sp, #64
	mov	w16, #45                        // =0x2d
	sxtw	x8, w9
	strb	w16, [x10, x8]
.LBB0_171:
	adrp	x10, .L.str.36
	add	x10, x10, :lo12:.L.str.36
	mov	w16, #5                         // =0x5
	stp	x10, x16, [sp, #176]
	mov	w16, #24                        // =0x18
	add	x17, sp, #64
	sub	w9, w16, w9
	add	x8, x17, x8
	mov	w10, #1                         // =0x1
	sxtw	x9, w9
	stp	x11, x10, [sp, #192]
	mov	w0, #1                          // =0x1
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	stp	x8, x9, [sp, #208]
	adrp	x8, .L__const.main.t
	add	x8, x8, :lo12:.L__const.main.t
	ldp	q0, q1, [x8]
	adrp	x9, .L__const.main.t2
	add	x9, x9, :lo12:.L__const.main.t2
	add	x1, sp, #176
	mov	w8, #66                         // =0x42
	mov	w2, #3                          // =0x3
	//APP
	svc	#0
	//NO_APP
	mov	w8, #4                          // =0x4
	stp	q0, q1, [sp, #64]
	ldp	q2, q0, [x9]
	stp	x12, x8, [sp, #176]
	mov	w0, #14                         // =0xe
	mov	w8, #134                        // =0x86
	stp	xzr, xzr, [sp, #192]
	mov	x2, xzr
	mov	w3, #8                          // =0x8
	stp	q2, q0, [sp, #32]
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	str	wzr, [x13, :lo12:hits]
	add	x1, sp, #64
	mov	x0, xzr
	mov	w8, #103                        // =0x67
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cbz	x0, .LBB0_173
// %bb.172:
	adrp	x8, .LCPI0_5
	mov	w9, #13                         // =0xd
	mov	w0, #1                          // =0x1
	ldr	d0, [x8, :lo12:.LCPI0_5]
	stp	x15, x9, [sp, #176]
	mov	x8, sp
	mov	w9, #1                          // =0x1
	add	x8, x8, #20
	add	x1, sp, #176
	stp	x11, x9, [sp, #192]
	mov	w9, #4                          // =0x4
	mov	w2, #3                          // =0x3
	str	s0, [sp, #20]
	mov	x3, xzr
	mov	x4, xzr
	stp	x8, x9, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
.LBB0_173:                              // =>This Inner Loop Header: Depth=1
	ldr	w8, [x13, :lo12:hits]
	cbz	w8, .LBB0_173
// %bb.174:
	ldr	w8, [x14, :lo12:last]
	cmp	w8, #14
	b.eq	.LBB0_176
// %bb.175:
	adrp	x8, .LCPI0_6
	mov	w9, #13                         // =0xd
	mov	w0, #1                          // =0x1
	ldr	d0, [x8, :lo12:.LCPI0_6]
	stp	x15, x9, [sp, #176]
	mov	x8, sp
	mov	w9, #1                          // =0x1
	add	x8, x8, #20
	add	x1, sp, #176
	stp	x11, x9, [sp, #192]
	mov	w9, #4                          // =0x4
	mov	w2, #3                          // =0x3
	str	s0, [sp, #20]
	mov	x3, xzr
	mov	x4, xzr
	stp	x8, x9, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
.LBB0_176:
	mov	x0, xzr
	add	x1, sp, #32
	mov	w8, #103                        // =0x67
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	mov	x1, sp
	mov	x0, xzr
	mov	w8, #102                        // =0x66
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	ldr	x8, [sp, #16]
	and	x8, x8, #0xfffffffffffffffe
	cmp	x8, #4
	b.eq	.LBB0_178
// %bb.177:
	adrp	x8, .LCPI0_7
	mov	w9, #13                         // =0xd
	mov	w0, #1                          // =0x1
	ldr	d0, [x8, :lo12:.LCPI0_7]
	stp	x15, x9, [sp, #176]
	add	x8, sp, #232
	mov	w9, #1                          // =0x1
	add	x8, x8, #20
	add	x1, sp, #176
	stp	x11, x9, [sp, #192]
	mov	w9, #4                          // =0x4
	mov	w2, #3                          // =0x3
	str	s0, [sp, #252]
	mov	x3, xzr
	mov	x4, xzr
	stp	x8, x9, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
.LBB0_178:
	mov	x0, xzr
	str	xzr, [sp, #48]
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	add	x1, sp, #32
	mov	x2, sp
	mov	w8, #103                        // =0x67
	//APP
	svc	#0
	//NO_APP
	mov	x0, xzr
	mov	x1, sp
	mov	w8, #102                        // =0x66
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	ldp	x8, x9, [sp, #16]
	orr	x8, x8, x9
	cbz	x8, .LBB0_180
// %bb.179:
	adrp	x8, .LCPI0_8
	mov	w9, #13                         // =0xd
	mov	w0, #1                          // =0x1
	ldr	d0, [x8, :lo12:.LCPI0_8]
	stp	x15, x9, [sp, #176]
	add	x8, sp, #232
	mov	w9, #1                          // =0x1
	add	x8, x8, #20
	add	x1, sp, #176
	stp	x11, x9, [sp, #192]
	mov	w9, #4                          // =0x4
	mov	w2, #3                          // =0x3
	str	s0, [sp, #252]
	mov	x3, xzr
	mov	x4, xzr
	stp	x8, x9, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
.LBB0_180:
	mov	w0, #17                         // =0x11
	mov	w8, #220                        // =0xdc
	mov	x1, xzr
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	cbz	x0, .LBB0_184
// %bb.181:
	add	x1, sp, #140
	mov	w8, #260                        // =0x104
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
	ldr	w8, [sp, #140]
	cmp	w8, #14
	b.eq	.LBB0_183
// %bb.182:
	adrp	x8, .LCPI0_9
	mov	w9, #13                         // =0xd
	mov	w0, #1                          // =0x1
	ldr	d0, [x8, :lo12:.LCPI0_9]
	stp	x15, x9, [sp, #176]
	add	x8, sp, #232
	mov	w9, #1                          // =0x1
	add	x8, x8, #20
	add	x1, sp, #176
	stp	x11, x9, [sp, #192]
	mov	w9, #4                          // =0x4
	mov	w2, #3                          // =0x3
	str	s0, [sp, #252]
	mov	x3, xzr
	mov	x4, xzr
	stp	x8, x9, [sp, #208]
	mov	w8, #66                         // =0x42
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
.LBB0_183:
	ldr	x29, [sp, #256]                 // 8-byte Folded Reload
	mov	w0, #3                          // =0x3
	add	sp, sp, #272
	.cfi_def_cfa_offset 0
	.cfi_restore w29
	ret
.LBB0_184:
	.cfi_restore_state
	movi	v0.2d, #0000000000000000
	mov	w0, #14                         // =0xe
	add	x1, sp, #176
	mov	w8, #134                        // =0x86
	mov	x2, xzr
	mov	w3, #8                          // =0x8
	mov	x4, xzr
	mov	x5, xzr
	stp	q0, q0, [sp, #176]
	//APP
	svc	#0
	//NO_APP
	add	x1, sp, #64
	mov	w8, #103                        // =0x67
	mov	x0, xzr
	mov	x2, xzr
	mov	x3, xzr
	mov	x4, xzr
	mov	x5, xzr
	//APP
	svc	#0
	//NO_APP
.LBB0_185:                              // =>This Inner Loop Header: Depth=1
	b	.LBB0_185
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function on
	.type	on,@function
on:                                     // @on
	.cfi_startproc
// %bb.0:
	adrp	x9, hits
	ldr	w8, [x9, :lo12:hits]
	add	w10, w8, #1
	adrp	x8, last
	str	w10, [x9, :lo12:hits]
	str	w0, [x8, :lo12:last]
	ldr	w9, [x1]
	cmp	w9, w0
	b.eq	.LBB1_2
// %bb.1:
	mov	w9, #-1                         // =0xffffffff
	str	w9, [x8, :lo12:last]
.LBB1_2:
	ret
.Lfunc_end1:
	.size	on, .Lfunc_end1-on
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"uid is number"
	.size	.L.str, 14

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"uname"
	.size	.L.str.1, 6

	.type	big,@object                     // @big
	.local	big
	.comm	big,512,8
	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"pipe"
	.size	.L.str.2, 5

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"from "
	.size	.L.str.3, 6

	.type	.L.str.4,@object                // @.str.4
.L.str.4:
	.asciz	"child"
	.size	.L.str.4, 6

	.type	.L__const.main.w,@object        // @__const.main.w
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__const.main.w:
	.xword	.L.str.3
	.xword	5                               // 0x5
	.xword	.L.str.4
	.xword	5                               // 0x5
	.size	.L__const.main.w, 32

	.type	.L.str.5,@object                // @.str.5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.5:
	.asciz	"child writes"
	.size	.L.str.5, 13

	.type	.L.str.6,@object                // @.str.6
.L.str.6:
	.asciz	"wait"
	.size	.L.str.6, 5

	.type	.L.str.7,@object                // @.str.7
.L.str.7:
	.asciz	"status"
	.size	.L.str.7, 7

	.type	.L.str.8,@object                // @.str.8
.L.str.8:
	.asciz	"readv"
	.size	.L.str.8, 6

	.type	.L.str.9,@object                // @.str.9
.L.str.9:
	.asciz	"end"
	.size	.L.str.9, 4

	.type	.L.str.10,@object               // @.str.10
.L.str.10:
	.asciz	"not here"
	.size	.L.str.10, 9

	.type	.L.str.11,@object               // @.str.11
.L.str.11:
	.asciz	"killed by"
	.size	.L.str.11, 10

	.type	.L.str.12,@object               // @.str.12
.L.str.12:
	.asciz	"sigaction"
	.size	.L.str.12, 10

	.type	.L.str.13,@object               // @.str.13
.L.str.13:
	.asciz	"hits"
	.size	.L.str.13, 5

	.type	hits,@object                    // @hits
	.local	hits
	.comm	hits,4,4
	.type	.L.str.14,@object               // @.str.14
.L.str.14:
	.asciz	"last"
	.size	.L.str.14, 5

	.type	last,@object                    // @last
	.local	last
	.comm	last,4,4
	.type	.L.str.15,@object               // @.str.15
.L.str.15:
	.asciz	"mask"
	.size	.L.str.15, 5

	.type	.L.str.16,@object               // @.str.16
.L.str.16:
	.asciz	"old"
	.size	.L.str.16, 4

	.type	.L.str.17,@object               // @.str.17
.L.str.17:
	.asciz	"kept"
	.size	.L.str.17, 5

	.type	.L.str.18,@object               // @.str.18
.L.str.18:
	.asciz	"then"
	.size	.L.str.18, 5

	.type	.L.str.19,@object               // @.str.19
.L.str.19:
	.asciz	"ignore"
	.size	.L.str.19, 7

	.type	.L.str.20,@object               // @.str.20
.L.str.20:
	.asciz	"bad"
	.size	.L.str.20, 4

	.type	.L.str.21,@object               // @.str.21
.L.str.21:
	.asciz	"badsig"
	.size	.L.str.21, 7

	.type	.L.str.22,@object               // @.str.22
.L.str.22:
	.asciz	"none"
	.size	.L.str.22, 5

	.type	.L.str.23,@object               // @.str.23
.L.str.23:
	.asciz	"held"
	.size	.L.str.23, 5

	.type	.L.str.24,@object               // @.str.24
.L.str.24:
	.asciz	"raw.tmp"
	.size	.L.str.24, 8

	.type	.L.str.25,@object               // @.str.25
.L.str.25:
	.asciz	"open"
	.size	.L.str.25, 5

	.type	.L.str.26,@object               // @.str.26
.L.str.26:
	.asciz	"pwrite"
	.size	.L.str.26, 7

	.type	.L.str.27,@object               // @.str.27
.L.str.27:
	.asciz	"abcdefgh"
	.size	.L.str.27, 9

	.type	.L.str.28,@object               // @.str.28
.L.str.28:
	.asciz	"pread"
	.size	.L.str.28, 6

	.type	.L.str.29,@object               // @.str.29
.L.str.29:
	.asciz	"nope"
	.size	.L.str.29, 5

	.type	.L.str.30,@object               // @.str.30
.L.str.30:
	.asciz	"ioctl"
	.size	.L.str.30, 6

	.type	.L.str.31,@object               // @.str.31
.L.str.31:
	.asciz	"lock"
	.size	.L.str.31, 5

	.type	.L.str.32,@object               // @.str.32
.L.str.32:
	.asciz	"robust"
	.size	.L.str.32, 7

	.type	.L.str.33,@object               // @.str.33
.L.str.33:
	.asciz	"sysinfo"
	.size	.L.str.33, 8

	.type	.L.str.34,@object               // @.str.34
.L.str.34:
	.asciz	"usage"
	.size	.L.str.34, 6

	.type	.L.str.35,@object               // @.str.35
.L.str.35:
	.asciz	"res"
	.size	.L.str.35, 4

	.type	.L.str.36,@object               // @.str.36
.L.str.36:
	.asciz	"limit"
	.size	.L.str.36, 6

	.type	.L__const.main.t,@object        // @__const.main.t
	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	3, 0x0
.L__const.main.t:
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	20000                           // 0x4e20
	.size	.L__const.main.t, 32

	.type	.L__const.main.t2,@object       // @__const.main.t2
	.p2align	3, 0x0
.L__const.main.t2:
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	5                               // 0x5
	.xword	0                               // 0x0
	.size	.L__const.main.t2, 32

	.type	.L.str.37,@object               // @.str.37
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.37:
	.asciz	" "
	.size	.L.str.37, 2

	.type	.L.str.38,@object               // @.str.38
.L.str.38:
	.asciz	"wrong at line"
	.size	.L.str.38, 14

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym on
	.addrsig_sym big
	.addrsig_sym hits
	.addrsig_sym last

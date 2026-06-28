	.text
	.file	"sve.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #80
	bl	fill
	stur	wzr, [x29, #-4]
	b	.LBB0_1
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	ldur	w8, [x29, #-4]
	subs	w8, w8, #103
	b.ge	.LBB0_4
	b	.LBB0_2
.LBB0_2:                                //   in Loop: Header=BB0_1 Depth=1
	ldur	s0, [x29, #-4]
	scvtf	s0, s0
	ldursw	x9, [x29, #-4]
	adrp	x8, main.sums
	add	x8, x8, :lo12:main.sums
	str	s0, [x8, x9, lsl #2]
	b	.LBB0_3
.LBB0_3:                                //   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-4]
	add	w8, w8, #1
	stur	w8, [x29, #-4]
	b	.LBB0_1
.LBB0_4:
	adrp	x0, main.sums
	add	x0, x0, :lo12:main.sums
	adrp	x1, floats
	add	x1, x1, :lo12:floats
	fmov	s0, #0.50000000
	mov	w2, #103                        // =0x67
	bl	saxpy
	movi	d0, #0000000000000000
	stur	s0, [x29, #-8]
	stur	wzr, [x29, #-12]
	b	.LBB0_5
.LBB0_5:                                // =>This Inner Loop Header: Depth=1
	ldur	w8, [x29, #-12]
	subs	w8, w8, #103
	b.ge	.LBB0_8
	b	.LBB0_6
.LBB0_6:                                //   in Loop: Header=BB0_5 Depth=1
	ldursw	x9, [x29, #-12]
	adrp	x8, main.sums
	add	x8, x8, :lo12:main.sums
	ldr	s1, [x8, x9, lsl #2]
	ldur	s0, [x29, #-8]
	fadd	s0, s0, s1
	stur	s0, [x29, #-8]
	b	.LBB0_7
.LBB0_7:                                //   in Loop: Header=BB0_5 Depth=1
	ldur	w8, [x29, #-12]
	add	w8, w8, #1
	stur	w8, [x29, #-12]
	b	.LBB0_5
.LBB0_8:
	ldur	s0, [x29, #-8]
	movi	v1.2s, #66, lsl #24
                                        // kill: def $s1 killed $s1 killed $d1
	fmul	s0, s0, s1
	fcvtzs	x1, s0
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	bl	put
	adrp	x0, ints
	add	x0, x0, :lo12:ints
	mov	w1, #103                        // =0x67
	str	w1, [sp, #36]                   // 4-byte Folded Spill
	mov	w2, #1000                       // =0x3e8
	bl	above
	mov	x1, x0
	adrp	x0, .L.str.1
	add	x0, x0, :lo12:.L.str.1
	bl	put
	adrp	x8, bytes
	add	x8, x8, :lo12:bytes
	mov	x0, x8
	add	x1, x8, #3
	mov	w2, #100                        // =0x64
	bl	dot
                                        // implicit-def: $x8
	mov	w8, w0
	sxtw	x1, w8
	adrp	x0, .L.str.2
	add	x0, x0, :lo12:.L.str.2
	bl	put
	ldr	w2, [sp, #36]                   // 4-byte Folded Reload
	adrp	x0, doubles
	add	x0, x0, :lo12:doubles
	adrp	x1, picks
	add	x1, x1, :lo12:picks
	bl	gather
	mov	x8, #4634204016564240384        // =0x4050000000000000
	fmov	d1, x8
	fmul	d0, d0, d1
	fcvtzs	x1, d0
	adrp	x0, .L.str.3
	add	x0, x0, :lo12:.L.str.3
	bl	put
	ldr	w2, [sp, #36]                   // 4-byte Folded Reload
	adrp	x0, main.work
	add	x0, x0, :lo12:main.work
	adrp	x1, shorts
	add	x1, x1, :lo12:shorts
	mov	w3, #7                          // =0x7
	bl	scaled
	stur	xzr, [x29, #-24]
	stur	wzr, [x29, #-28]
	b	.LBB0_9
.LBB0_9:                                // =>This Inner Loop Header: Depth=1
	ldur	w8, [x29, #-28]
	subs	w8, w8, #103
	b.ge	.LBB0_12
	b	.LBB0_10
.LBB0_10:                               //   in Loop: Header=BB0_9 Depth=1
	ldur	x8, [x29, #-24]
	mov	x9, #31                         // =0x1f
	mul	x8, x8, x9
	ldursw	x10, [x29, #-28]
	adrp	x9, main.work
	add	x9, x9, :lo12:main.work
	ldrsw	x9, [x9, x10, lsl #2]
	add	x8, x8, x9
	stur	x8, [x29, #-24]
	b	.LBB0_11
.LBB0_11:                               //   in Loop: Header=BB0_9 Depth=1
	ldur	w8, [x29, #-28]
	add	w8, w8, #1
	stur	w8, [x29, #-28]
	b	.LBB0_9
.LBB0_12:
	ldur	x1, [x29, #-24]
	adrp	x0, .L.str.4
	add	x0, x0, :lo12:.L.str.4
	bl	put
	stur	wzr, [x29, #-32]
	b	.LBB0_13
.LBB0_13:                               // =>This Inner Loop Header: Depth=1
	ldur	w8, [x29, #-32]
	subs	w8, w8, #71
	b.ge	.LBB0_16
	b	.LBB0_14
.LBB0_14:                               //   in Loop: Header=BB0_13 Depth=1
	ldur	w8, [x29, #-32]
	mov	w10, #26                        // =0x1a
	sdiv	w9, w8, w10
	mul	w9, w9, w10
	subs	w8, w8, w9
	add	w8, w8, #97
	ldursw	x10, [x29, #-32]
	adrp	x9, main.text
	add	x9, x9, :lo12:main.text
	strb	w8, [x9, x10]
	b	.LBB0_15
.LBB0_15:                               //   in Loop: Header=BB0_13 Depth=1
	ldur	w8, [x29, #-32]
	add	w8, w8, #1
	stur	w8, [x29, #-32]
	b	.LBB0_13
.LBB0_16:
	adrp	x0, main.text
	add	x0, x0, :lo12:main.text
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	bl	length
	mov	x1, x0
	adrp	x0, .L.str.5
	add	x0, x0, :lo12:.L.str.5
	str	x0, [sp, #16]                   // 8-byte Folded Spill
	bl	put
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	add	x0, x8, #69
	bl	length
	mov	x1, x0
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	bl	put
	adrp	x0, ints
	add	x0, x0, :lo12:ints
	str	x0, [sp, #24]                   // 8-byte Folded Spill
	mov	w1, #103                        // =0x67
	str	w1, [sp, #32]                   // 4-byte Folded Spill
	bl	smallest
                                        // implicit-def: $x8
	mov	w8, w0
	sxtw	x1, w8
	adrp	x0, .L.str.6
	add	x0, x0, :lo12:.L.str.6
	bl	put
	ldr	x1, [sp, #24]                   // 8-byte Folded Reload
	ldr	w2, [sp, #32]                   // 4-byte Folded Reload
	adrp	x0, main.work
	add	x0, x0, :lo12:main.work
	bl	squeezed
	stur	w0, [x29, #-36]
	stur	xzr, [x29, #-24]
	str	wzr, [sp, #40]
	b	.LBB0_17
.LBB0_17:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #40]
	ldur	w9, [x29, #-36]
	subs	w8, w8, w9
	b.ge	.LBB0_20
	b	.LBB0_18
.LBB0_18:                               //   in Loop: Header=BB0_17 Depth=1
	ldur	x8, [x29, #-24]
	mov	x9, #31                         // =0x1f
	mul	x8, x8, x9
	ldrsw	x10, [sp, #40]
	adrp	x9, main.work
	add	x9, x9, :lo12:main.work
	ldrsw	x9, [x9, x10, lsl #2]
	add	x8, x8, x9
	stur	x8, [x29, #-24]
	b	.LBB0_19
.LBB0_19:                               //   in Loop: Header=BB0_17 Depth=1
	ldr	w8, [sp, #40]
	add	w8, w8, #1
	str	w8, [sp, #40]
	b	.LBB0_17
.LBB0_20:
	ldursw	x1, [x29, #-36]
	adrp	x0, .L.str.7
	add	x0, x0, :lo12:.L.str.7
	bl	put
	ldur	x1, [x29, #-24]
	adrp	x0, .L.str.8
	add	x0, x0, :lo12:.L.str.8
	bl	put
	fmov	s0, #0.75000000
	bl	horner
	mov	w8, #1199570944                 // =0x47800000
	fmov	s1, w8
	fmul	s0, s0, s1
	fcvtzs	x1, s0
	adrp	x0, .L.str.9
	add	x0, x0, :lo12:.L.str.9
	bl	put
	mov	w0, wzr
	ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
	add	sp, sp, #96
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.p2align	2                               // -- Begin function fill
	.type	fill,@function
fill:                                   // @fill
// %bb.0:
	sub	sp, sp, #16
	mov	w8, #12345                      // =0x3039
	str	w8, [sp, #12]
	str	wzr, [sp, #8]
	b	.LBB1_1
.LBB1_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #8]
	subs	w8, w8, #103
	b.ge	.LBB1_4
	b	.LBB1_2
.LBB1_2:                                //   in Loop: Header=BB1_1 Depth=1
	ldr	w8, [sp, #12]
	mov	w9, #20077                      // =0x4e6d
	movk	w9, #16838, lsl #16
	mul	w8, w8, w9
	mov	w9, #12345                      // =0x3039
	add	w8, w8, w9
	str	w8, [sp, #12]
	ldr	w8, [sp, #12]
	asr	w8, w8, #8
	ldrsw	x10, [sp, #8]
	adrp	x9, ints
	add	x9, x9, :lo12:ints
	str	w8, [x9, x10, lsl #2]
	ldr	w8, [sp, #12]
	lsr	w8, w8, #13
	ldrsw	x10, [sp, #8]
	adrp	x9, shorts
	add	x9, x9, :lo12:shorts
	strh	w8, [x9, x10, lsl #1]
	ldr	w8, [sp, #12]
	lsr	w8, w8, #21
	ldrsw	x10, [sp, #8]
	adrp	x9, bytes
	add	x9, x9, :lo12:bytes
	strb	w8, [x9, x10]
	ldr	w8, [sp, #12]
	lsr	w8, w8, #20
	subs	w8, w8, #2048
	scvtf	s0, w8
	fmov	s1, #16.00000000
	fdiv	s0, s0, s1
	ldrsw	x9, [sp, #8]
	adrp	x8, floats
	add	x8, x8, :lo12:floats
	str	s0, [x8, x9, lsl #2]
	ldr	w8, [sp, #12]
	lsr	w8, w8, #12
	subs	w8, w8, #128, lsl #12           // =524288
	scvtf	d0, w8
	mov	x8, #4634204016564240384        // =0x4050000000000000
	fmov	d1, x8
	fdiv	d0, d0, d1
	ldrsw	x9, [sp, #8]
	adrp	x8, doubles
	add	x8, x8, :lo12:doubles
	str	d0, [x8, x9, lsl #3]
	ldr	w8, [sp, #12]
	lsr	w8, w8, #9
	mov	w10, #103                       // =0x67
	udiv	w9, w8, w10
	mul	w9, w9, w10
	subs	w8, w8, w9
	ldrsw	x10, [sp, #8]
	adrp	x9, picks
	add	x9, x9, :lo12:picks
	str	w8, [x9, x10, lsl #2]
	b	.LBB1_3
.LBB1_3:                                //   in Loop: Header=BB1_1 Depth=1
	ldr	w8, [sp, #8]
	add	w8, w8, #1
	str	w8, [sp, #8]
	b	.LBB1_1
.LBB1_4:
	add	sp, sp, #16
	ret
.Lfunc_end1:
	.size	fill, .Lfunc_end1-fill
                                        // -- End function
	.p2align	2                               // -- Begin function saxpy
	.type	saxpy,@function
saxpy:                                  // @saxpy
// %bb.0:
	sub	sp, sp, #32
	str	x0, [sp, #24]
	str	x1, [sp, #16]
	str	s0, [sp, #12]
	str	w2, [sp, #8]
	str	wzr, [sp, #4]
	b	.LBB2_1
.LBB2_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #4]
	ldr	w9, [sp, #8]
	subs	w8, w8, w9
	b.ge	.LBB2_4
	b	.LBB2_2
.LBB2_2:                                //   in Loop: Header=BB2_1 Depth=1
	ldr	s0, [sp, #12]
	ldr	x8, [sp, #16]
	ldrsw	x9, [sp, #4]
	ldr	s1, [x8, x9, lsl #2]
	ldr	x8, [sp, #24]
	ldrsw	x9, [sp, #4]
	add	x8, x8, x9, lsl #2
	ldr	s2, [x8]
	fmadd	s0, s0, s1, s2
	str	s0, [x8]
	b	.LBB2_3
.LBB2_3:                                //   in Loop: Header=BB2_1 Depth=1
	ldr	w8, [sp, #4]
	add	w8, w8, #1
	str	w8, [sp, #4]
	b	.LBB2_1
.LBB2_4:
	add	sp, sp, #32
	ret
.Lfunc_end2:
	.size	saxpy, .Lfunc_end2-saxpy
                                        // -- End function
	.p2align	2                               // -- Begin function put
	.type	put,@function
put:                                    // @put
// %bb.0:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	stur	x0, [x29, #-8]
	str	x1, [sp, #16]
	str	wzr, [sp, #12]
	b	.LBB3_1
.LBB3_1:                                // =>This Inner Loop Header: Depth=1
	ldur	x8, [x29, #-8]
	ldrsw	x9, [sp, #12]
	add	x8, x8, x9
	ldrb	w8, [x8]
	cbz	w8, .LBB3_3
	b	.LBB3_2
.LBB3_2:                                //   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [sp, #12]
	add	w8, w8, #1
	str	w8, [sp, #12]
	b	.LBB3_1
.LBB3_3:
	ldur	x0, [x29, #-8]
	ldrsw	x1, [sp, #12]
	bl	print
	ldr	x10, [sp, #16]
	adrp	x9, .L.str.11
	add	x9, x9, :lo12:.L.str.11
	adrp	x8, .L.str.10
	add	x8, x8, :lo12:.L.str.10
	subs	x10, x10, #0
	csel	x0, x8, x9, lt
	ldr	x9, [sp, #16]
	mov	w8, #2                          // =0x2
	subs	x9, x9, #0
	csinc	w9, w8, wzr, lt
                                        // implicit-def: $x8
	mov	w8, w9
	sxtw	x1, w8
	bl	print
	ldr	x8, [sp, #16]
	tbz	x8, #63, .LBB3_5
	b	.LBB3_4
.LBB3_4:
	ldr	x9, [sp, #16]
	mov	x8, xzr
	subs	x8, x8, x9
	str	x8, [sp]                        // 8-byte Folded Spill
	b	.LBB3_6
.LBB3_5:
	ldr	x8, [sp, #16]
	str	x8, [sp]                        // 8-byte Folded Spill
	b	.LBB3_6
.LBB3_6:
	ldr	x0, [sp]                        // 8-byte Folded Reload
	bl	print_num
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	ret
.Lfunc_end3:
	.size	put, .Lfunc_end3-put
                                        // -- End function
	.p2align	2                               // -- Begin function above
	.type	above,@function
above:                                  // @above
// %bb.0:
	sub	sp, sp, #32
	str	x0, [sp, #24]
	str	w1, [sp, #20]
	str	w2, [sp, #16]
	str	xzr, [sp, #8]
	str	wzr, [sp, #4]
	b	.LBB4_1
.LBB4_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #4]
	ldr	w9, [sp, #20]
	subs	w8, w8, w9
	b.ge	.LBB4_6
	b	.LBB4_2
.LBB4_2:                                //   in Loop: Header=BB4_1 Depth=1
	ldr	x8, [sp, #24]
	ldrsw	x9, [sp, #4]
	ldr	w8, [x8, x9, lsl #2]
	ldr	w9, [sp, #16]
	subs	w8, w8, w9
	b.le	.LBB4_4
	b	.LBB4_3
.LBB4_3:                                //   in Loop: Header=BB4_1 Depth=1
	ldr	x8, [sp, #24]
	ldrsw	x9, [sp, #4]
	ldrsw	x9, [x8, x9, lsl #2]
	ldr	x8, [sp, #8]
	add	x8, x8, x9
	str	x8, [sp, #8]
	b	.LBB4_4
.LBB4_4:                                //   in Loop: Header=BB4_1 Depth=1
	b	.LBB4_5
.LBB4_5:                                //   in Loop: Header=BB4_1 Depth=1
	ldr	w8, [sp, #4]
	add	w8, w8, #1
	str	w8, [sp, #4]
	b	.LBB4_1
.LBB4_6:
	ldr	x0, [sp, #8]
	add	sp, sp, #32
	ret
.Lfunc_end4:
	.size	above, .Lfunc_end4-above
                                        // -- End function
	.p2align	2                               // -- Begin function dot
	.type	dot,@function
dot:                                    // @dot
// %bb.0:
	sub	sp, sp, #32
	str	x0, [sp, #24]
	str	x1, [sp, #16]
	str	w2, [sp, #12]
	str	wzr, [sp, #8]
	str	wzr, [sp, #4]
	b	.LBB5_1
.LBB5_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #4]
	ldr	w9, [sp, #12]
	subs	w8, w8, w9
	b.ge	.LBB5_4
	b	.LBB5_2
.LBB5_2:                                //   in Loop: Header=BB5_1 Depth=1
	ldr	x8, [sp, #24]
	ldrsw	x9, [sp, #4]
	ldrsb	w8, [x8, x9]
	ldr	x9, [sp, #16]
	ldrsw	x10, [sp, #4]
	ldrsb	w9, [x9, x10]
	mul	w9, w8, w9
	ldr	w8, [sp, #8]
	add	w8, w8, w9
	str	w8, [sp, #8]
	b	.LBB5_3
.LBB5_3:                                //   in Loop: Header=BB5_1 Depth=1
	ldr	w8, [sp, #4]
	add	w8, w8, #1
	str	w8, [sp, #4]
	b	.LBB5_1
.LBB5_4:
	ldr	w0, [sp, #8]
	add	sp, sp, #32
	ret
.Lfunc_end5:
	.size	dot, .Lfunc_end5-dot
                                        // -- End function
	.p2align	2                               // -- Begin function gather
	.type	gather,@function
gather:                                 // @gather
// %bb.0:
	sub	sp, sp, #48
	str	x0, [sp, #40]
	str	x1, [sp, #32]
	str	w2, [sp, #28]
	movi	d0, #0000000000000000
	str	d0, [sp, #16]
	str	wzr, [sp, #12]
	b	.LBB6_1
.LBB6_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #12]
	ldr	w9, [sp, #28]
	subs	w8, w8, w9
	b.ge	.LBB6_4
	b	.LBB6_2
.LBB6_2:                                //   in Loop: Header=BB6_1 Depth=1
	ldr	x8, [sp, #40]
	ldr	x9, [sp, #32]
	ldrsw	x10, [sp, #12]
	ldr	w9, [x9, x10, lsl #2]
                                        // kill: def $x9 killed $w9
	ldr	d1, [x8, x9, lsl #3]
	ldr	d0, [sp, #16]
	fadd	d0, d0, d1
	str	d0, [sp, #16]
	b	.LBB6_3
.LBB6_3:                                //   in Loop: Header=BB6_1 Depth=1
	ldr	w8, [sp, #12]
	add	w8, w8, #1
	str	w8, [sp, #12]
	b	.LBB6_1
.LBB6_4:
	ldr	d0, [sp, #16]
	add	sp, sp, #48
	ret
.Lfunc_end6:
	.size	gather, .Lfunc_end6-gather
                                        // -- End function
	.p2align	2                               // -- Begin function scaled
	.type	scaled,@function
scaled:                                 // @scaled
// %bb.0:
	sub	sp, sp, #32
	str	x0, [sp, #24]
	str	x1, [sp, #16]
	str	w2, [sp, #12]
	str	w3, [sp, #8]
	str	wzr, [sp, #4]
	b	.LBB7_1
.LBB7_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #4]
	ldr	w9, [sp, #12]
	subs	w8, w8, w9
	b.ge	.LBB7_7
	b	.LBB7_2
.LBB7_2:                                //   in Loop: Header=BB7_1 Depth=1
	ldr	x8, [sp, #16]
	ldrsw	x9, [sp, #4]
	ldrsh	w8, [x8, x9, lsl #1]
	tbz	w8, #31, .LBB7_4
	b	.LBB7_3
.LBB7_3:                                //   in Loop: Header=BB7_1 Depth=1
	ldr	x8, [sp, #16]
	ldrsw	x9, [sp, #4]
	ldrsh	w8, [x8, x9, lsl #1]
	ldr	w9, [sp, #8]
	sdiv	w8, w8, w9
	str	w8, [sp]                        // 4-byte Folded Spill
	b	.LBB7_5
.LBB7_4:                                //   in Loop: Header=BB7_1 Depth=1
	ldr	x8, [sp, #16]
	ldrsw	x9, [sp, #4]
	ldrsh	w8, [x8, x9, lsl #1]
	ldr	w9, [sp, #8]
	mul	w8, w8, w9
	str	w8, [sp]                        // 4-byte Folded Spill
	b	.LBB7_5
.LBB7_5:                                //   in Loop: Header=BB7_1 Depth=1
	ldr	w8, [sp]                        // 4-byte Folded Reload
	ldr	x9, [sp, #24]
	ldrsw	x10, [sp, #4]
	str	w8, [x9, x10, lsl #2]
	b	.LBB7_6
.LBB7_6:                                //   in Loop: Header=BB7_1 Depth=1
	ldr	w8, [sp, #4]
	add	w8, w8, #1
	str	w8, [sp, #4]
	b	.LBB7_1
.LBB7_7:
	add	sp, sp, #32
	ret
.Lfunc_end7:
	.size	scaled, .Lfunc_end7-scaled
                                        // -- End function
	.p2align	2                               // -- Begin function length
	.type	length,@function
length:                                 // @length
// %bb.0:
	str	x29, [sp, #-16]!                // 8-byte Folded Spill
	sub	sp, sp, #16
	addvl	sp, sp, #-3
	str	x0, [sp, #8]
	mov	x8, xzr
	str	x8, [sp]
	ptrue	p0.b
	add	x8, sp, #16
	str	p0, [x8, #23, mul vl]
	b	.LBB8_1
.LBB8_1:                                // =>This Inner Loop Header: Depth=1
	setffr
	add	x8, sp, #16
	ldr	p0, [x8, #23, mul vl]
	ldr	x8, [sp, #8]
	ldr	x9, [sp]
	ldff1b	{ z0.b }, p0/z, [x8, x9]
	ptrue	p1.b
	add	x8, sp, #16
	st1b	{ z0.b }, p1, [x8, #1, mul vl]
	add	x8, sp, #16
	ldr	p0, [x8, #23, mul vl]
	rdffr	p0.b, p0/z
	add	x8, sp, #16
	str	p0, [x8, #7, mul vl]
	add	x8, sp, #16
	ldr	p0, [x8, #7, mul vl]
	add	x8, sp, #16
	ld1b	{ z0.b }, p1/z, [x8, #1, mul vl]
	cmpeq	p0.b, p0/z, z0.b, #0
	add	x8, sp, #16
	str	p0, [x8, #6, mul vl]
	add	x8, sp, #16
	ldr	p0, [x8, #23, mul vl]
	add	x8, sp, #16
	ldr	p1, [x8, #6, mul vl]
	ptest	p0, p1.b
	cset	w8, eq
	tbnz	w8, #0, .LBB8_3
	b	.LBB8_2
.LBB8_2:
	ldr	x8, [sp]
	add	x9, sp, #16
	ldr	p0, [x9, #23, mul vl]
	add	x9, sp, #16
	ldr	p1, [x9, #6, mul vl]
	brkb	p1.b, p0/z, p1.b
	cntp	x9, p0, p1.b
	add	x0, x8, x9
	addvl	sp, sp, #3
	add	sp, sp, #16
	ldr	x29, [sp], #16                  // 8-byte Folded Reload
	ret
.LBB8_3:                                //   in Loop: Header=BB8_1 Depth=1
	add	x8, sp, #16
	ldr	p0, [x8, #23, mul vl]
	add	x8, sp, #16
	ldr	p1, [x8, #7, mul vl]
	cntp	x9, p0, p1.b
	ldr	x8, [sp]
	add	x8, x8, x9
	str	x8, [sp]
	b	.LBB8_1
.Lfunc_end8:
	.size	length, .Lfunc_end8-length
                                        // -- End function
	.p2align	2                               // -- Begin function smallest
	.type	smallest,@function
smallest:                               // @smallest
// %bb.0:
	str	x29, [sp, #-16]!                // 8-byte Folded Spill
	sub	sp, sp, #16
	addvl	sp, sp, #-2
	str	x0, [sp, #8]
	str	w1, [sp, #4]
	mov	z0.s, #0x7fffffff
	ptrue	p0.s
	add	x8, sp, #16
	st1w	{ z0.s }, p0, [x8, #1, mul vl]
	mov	w8, wzr
	str	w8, [sp]
	b	.LBB9_1
.LBB9_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp]
	ldr	w9, [sp, #4]
	subs	w8, w8, w9
	b.ge	.LBB9_4
	b	.LBB9_2
.LBB9_2:                                //   in Loop: Header=BB9_1 Depth=1
	ldr	w8, [sp]
	ldr	w9, [sp, #4]
	whilelt	p0.s, w8, w9
	add	x8, sp, #16
	str	p0, [x8, #7, mul vl]
	add	x8, sp, #16
	ldr	p1, [x8, #7, mul vl]
	ptrue	p0.s
	add	x8, sp, #16
	ld1w	{ z0.s }, p0/z, [x8, #1, mul vl]
	ldr	x8, [sp, #8]
	ldrsw	x9, [sp]
	ld1w	{ z1.s }, p1/z, [x8, x9, lsl #2]
	smin	z0.s, p1/m, z0.s, z1.s
	add	x8, sp, #16
	st1w	{ z0.s }, p0, [x8, #1, mul vl]
	b	.LBB9_3
.LBB9_3:                                //   in Loop: Header=BB9_1 Depth=1
	ldr	w9, [sp]
                                        // implicit-def: $x8
	mov	w8, w9
	incw	x8
                                        // kill: def $w8 killed $w8 killed $x8
	str	w8, [sp]
	b	.LBB9_1
.LBB9_4:
	ptrue	p0.s
	ptrue	p1.s
	add	x8, sp, #16
	ld1w	{ z0.s }, p1/z, [x8, #1, mul vl]
	sminv	s0, p0, z0.s
	fmov	w0, s0
	addvl	sp, sp, #2
	add	sp, sp, #16
	ldr	x29, [sp], #16                  // 8-byte Folded Reload
	ret
.Lfunc_end9:
	.size	smallest, .Lfunc_end9-smallest
                                        // -- End function
	.p2align	2                               // -- Begin function squeezed
	.type	squeezed,@function
squeezed:                               // @squeezed
// %bb.0:
	str	x29, [sp, #-16]!                // 8-byte Folded Spill
	sub	sp, sp, #32
	addvl	sp, sp, #-3
	str	x0, [sp, #24]
	str	x1, [sp, #16]
	str	w2, [sp, #12]
	mov	w8, wzr
	str	w8, [sp, #8]
	str	w8, [sp, #4]
	b	.LBB10_1
.LBB10_1:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #4]
	ldr	w9, [sp, #12]
	subs	w8, w8, w9
	b.ge	.LBB10_4
	b	.LBB10_2
.LBB10_2:                               //   in Loop: Header=BB10_1 Depth=1
	ldr	w8, [sp, #4]
	ldr	w9, [sp, #12]
	whilelt	p0.s, w8, w9
	add	x8, sp, #32
	str	p0, [x8, #23, mul vl]
	add	x8, sp, #32
	ldr	p0, [x8, #23, mul vl]
	ldr	x8, [sp, #16]
	ldrsw	x9, [sp, #4]
	ld1w	{ z0.s }, p0/z, [x8, x9, lsl #2]
	ptrue	p2.s
	add	x8, sp, #32
	st1w	{ z0.s }, p2, [x8, #1, mul vl]
	add	x8, sp, #32
	ldr	p0, [x8, #23, mul vl]
	add	x8, sp, #32
	ld1w	{ z0.s }, p2/z, [x8, #1, mul vl]
	and	z0.s, z0.s, #0x1
	cmpne	p0.s, p0/z, z0.s, #0
	add	x8, sp, #32
	str	p0, [x8, #7, mul vl]
	ptrue	p0.s
	ldr	x8, [sp, #24]
	ldrsw	x9, [sp, #8]
	add	x10, sp, #32
	ldr	p1, [x10, #7, mul vl]
	add	x10, sp, #32
	ld1w	{ z0.s }, p2/z, [x10, #1, mul vl]
	compact	z0.s, p1, z0.s
	st1w	{ z0.s }, p0, [x8, x9, lsl #2]
	add	x8, sp, #32
	ldr	p0, [x8, #23, mul vl]
	add	x8, sp, #32
	ldr	p1, [x8, #7, mul vl]
	cntp	x9, p0, p1.s
	ldr	w8, [sp, #8]
                                        // kill: def $w9 killed $w9 killed $x9
	add	w8, w8, w9
	str	w8, [sp, #8]
	b	.LBB10_3
.LBB10_3:                               //   in Loop: Header=BB10_1 Depth=1
	ldr	w9, [sp, #4]
                                        // implicit-def: $x8
	mov	w8, w9
	incw	x8
                                        // kill: def $w8 killed $w8 killed $x8
	str	w8, [sp, #4]
	b	.LBB10_1
.LBB10_4:
	ldr	w0, [sp, #8]
	addvl	sp, sp, #3
	add	sp, sp, #32
	ldr	x29, [sp], #16                  // 8-byte Folded Reload
	ret
.Lfunc_end10:
	.size	squeezed, .Lfunc_end10-squeezed
                                        // -- End function
	.p2align	2                               // -- Begin function horner
	.type	horner,@function
horner:                                 // @horner
// %bb.0:
	str	x29, [sp, #-16]!                // 8-byte Folded Spill
	sub	sp, sp, #16
	addvl	sp, sp, #-3
	str	s0, [sp, #12]
	ptrue	p0.s
	add	x8, sp, #16
	str	p0, [x8, #23, mul vl]
	ptrue	p0.s
	ld1rw	{ z0.s }, p0/z, [sp, #12]
	add	x8, sp, #16
	st1w	{ z0.s }, p0, [x8, #1, mul vl]
	adrp	x8, horner.c
	add	x8, x8, :lo12:horner.c
	ld1rw	{ z0.s }, p0/z, [x8]
	add	x8, sp, #16
	st1w	{ z0.s }, p0, [x8]
	mov	w8, #1                          // =0x1
	str	w8, [sp, #8]
	b	.LBB11_1
.LBB11_1:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #8]
	subs	w8, w8, #5
	b.gt	.LBB11_4
	b	.LBB11_2
.LBB11_2:                               //   in Loop: Header=BB11_1 Depth=1
	add	x8, sp, #16
	ldr	p1, [x8, #23, mul vl]
	ptrue	p0.s
	add	x8, sp, #16
	ld1w	{ z2.s }, p0/z, [x8]
	add	x8, sp, #16
	ld1w	{ z1.s }, p0/z, [x8, #1, mul vl]
	ldrsw	x9, [sp, #8]
	adrp	x8, horner.c
	add	x8, x8, :lo12:horner.c
	add	x8, x8, x9, lsl #2
	ld1rw	{ z0.s }, p0/z, [x8]
	fmla	z0.s, p1/m, z1.s, z2.s
	add	x8, sp, #16
	st1w	{ z0.s }, p0, [x8]
	b	.LBB11_3
.LBB11_3:                               //   in Loop: Header=BB11_1 Depth=1
	ldr	w8, [sp, #8]
	add	w8, w8, #1
	str	w8, [sp, #8]
	b	.LBB11_1
.LBB11_4:
	add	x8, sp, #16
	ldr	p0, [x8, #23, mul vl]
	ptrue	p1.s
	add	x8, sp, #16
	ld1w	{ z0.s }, p1/z, [x8]
	faddv	s0, p0, z0.s
                                        // kill: def $s0 killed $s0 killed $z0
	cntw	x8
	ucvtf	s1, x8
	fdiv	s0, s0, s1
	addvl	sp, sp, #3
	add	sp, sp, #16
	ldr	x29, [sp], #16                  // 8-byte Folded Reload
	ret
.Lfunc_end11:
	.size	horner, .Lfunc_end11-horner
                                        // -- End function
	.p2align	2                               // -- Begin function print
	.type	print,@function
print:                                  // @print
// %bb.0:
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	add	x29, sp, #16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x2, [sp, #8]
	ldr	x3, [sp]
	mov	x0, #64                         // =0x40
	mov	x1, #1                          // =0x1
	bl	sys3
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	ret
.Lfunc_end12:
	.size	print, .Lfunc_end12-print
                                        // -- End function
	.p2align	2                               // -- Begin function print_num
	.type	print_num,@function
print_num:                              // @print_num
// %bb.0:
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	add	x29, sp, #48
	stur	x0, [x29, #-8]
	mov	w8, #23                         // =0x17
	str	w8, [sp, #12]
	ldrsw	x9, [sp, #12]
	add	x8, sp, #16
	add	x9, x8, x9
	mov	w8, #10                         // =0xa
	strb	w8, [x9]
	b	.LBB13_1
.LBB13_1:                               // =>This Inner Loop Header: Depth=1
	ldur	x8, [x29, #-8]
	mov	x9, #10                         // =0xa
	udiv	x10, x8, x9
	mul	x10, x10, x9
	subs	x8, x8, x10
	add	x8, x8, #48
	ldr	w10, [sp, #12]
	subs	w11, w10, #1
	str	w11, [sp, #12]
	add	x10, sp, #16
                                        // kill: def $w8 killed $w8 killed $x8
	strb	w8, [x10, w11, sxtw]
	ldur	x8, [x29, #-8]
	udiv	x8, x8, x9
	stur	x8, [x29, #-8]
	b	.LBB13_2
.LBB13_2:                               //   in Loop: Header=BB13_1 Depth=1
	ldur	x8, [x29, #-8]
	cbnz	x8, .LBB13_1
	b	.LBB13_3
.LBB13_3:
	ldrsw	x9, [sp, #12]
	add	x8, sp, #16
	add	x0, x8, x9
	ldr	w9, [sp, #12]
	mov	w8, #24                         // =0x18
	subs	w9, w8, w9
                                        // implicit-def: $x8
	mov	w8, w9
	sxtw	x1, w8
	bl	print
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #64
	ret
.Lfunc_end13:
	.size	print_num, .Lfunc_end13-print_num
                                        // -- End function
	.p2align	2                               // -- Begin function sys3
	.type	sys3,@function
sys3:                                   // @sys3
// %bb.0:
	sub	sp, sp, #64
	str	x0, [sp, #56]
	str	x1, [sp, #48]
	str	x2, [sp, #40]
	str	x3, [sp, #32]
	ldr	x8, [sp, #56]
	str	x8, [sp, #24]
	ldr	x8, [sp, #48]
	str	x8, [sp, #16]
	ldr	x8, [sp, #40]
	str	x8, [sp, #8]
	ldr	x8, [sp, #32]
	str	x8, [sp]
	ldr	x0, [sp, #16]
	ldr	x8, [sp, #24]
	ldr	x1, [sp, #8]
	ldr	x2, [sp]
	//APP
	svc	#0
	//NO_APP
	str	x0, [sp, #16]
	ldr	x0, [sp, #16]
	add	sp, sp, #64
	ret
.Lfunc_end14:
	.size	sys3, .Lfunc_end14-sys3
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
	.addrsig_sym fill
	.addrsig_sym saxpy
	.addrsig_sym put
	.addrsig_sym above
	.addrsig_sym dot
	.addrsig_sym gather
	.addrsig_sym scaled
	.addrsig_sym length
	.addrsig_sym smallest
	.addrsig_sym squeezed
	.addrsig_sym horner
	.addrsig_sym print
	.addrsig_sym print_num
	.addrsig_sym sys3
	.addrsig_sym main.work
	.addrsig_sym main.sums
	.addrsig_sym main.text
	.addrsig_sym floats
	.addrsig_sym ints
	.addrsig_sym bytes
	.addrsig_sym doubles
	.addrsig_sym picks
	.addrsig_sym shorts
	.addrsig_sym horner.c

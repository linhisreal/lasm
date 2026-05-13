# exit: 0
	.text
	.file	"arith.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #176
	stp	x29, x30, [sp, #160]            // 16-byte Folded Spill
	add	x29, sp, #160
	mov	w8, #9                          // =0x9
	stur	w8, [x29, #-4]
	stur	wzr, [x29, #-8]
	b	.LBB0_1
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	ldur	w8, [x29, #-8]
	ldur	w9, [x29, #-4]
	subs	w8, w8, w9
	b.ge	.LBB0_43
	b	.LBB0_2
.LBB0_2:                                //   in Loop: Header=BB0_1 Depth=1
	ldursw	x9, [x29, #-8]
	adrp	x8, values
	add	x8, x8, :lo12:values
	ldr	x9, [x8, x9, lsl #3]
	stur	x9, [x29, #-16]
	ldur	w9, [x29, #-8]
	add	w9, w9, #3
	ldur	w11, [x29, #-4]
	sdiv	w10, w9, w11
	mul	w10, w10, w11
	subs	w9, w9, w10
	ldr	x8, [x8, w9, sxtw #3]
	stur	x8, [x29, #-24]
	ldur	x8, [x29, #-16]
	stur	x8, [x29, #-32]
	ldur	x8, [x29, #-24]
	stur	x8, [x29, #-40]
	ldur	w8, [x29, #-8]
	mov	w11, #6                         // =0x6
	sdiv	w9, w8, w11
	mul	w9, w9, w11
	subs	w9, w8, w9
	adrp	x8, small
	add	x8, x8, :lo12:small
	ldr	w9, [x8, w9, sxtw #2]
	stur	w9, [x29, #-44]
	ldur	w9, [x29, #-8]
	add	w9, w9, #1
	sdiv	w10, w9, w11
	mul	w10, w10, w11
	subs	w9, w9, w10
	ldr	w8, [x8, w9, sxtw #2]
	stur	w8, [x29, #-48]
	ldur	x8, [x29, #-24]
	and	x8, x8, #0x3f
                                        // kill: def $w8 killed $w8 killed $x8
	stur	w8, [x29, #-52]
	ldur	x8, [x29, #-16]
	cbz	x8, .LBB0_4
	b	.LBB0_3
.LBB0_3:                                //   in Loop: Header=BB0_1 Depth=1
	ldur	x8, [x29, #-16]
	clz	x8, x8
                                        // kill: def $w8 killed $w8 killed $x8
	str	w8, [sp, #60]                   // 4-byte Folded Spill
	b	.LBB0_5
.LBB0_4:                                //   in Loop: Header=BB0_1 Depth=1
	mov	w8, #64                         // =0x40
	str	w8, [sp, #60]                   // 4-byte Folded Spill
	b	.LBB0_5
.LBB0_5:                                //   in Loop: Header=BB0_1 Depth=1
	ldr	w9, [sp, #60]                   // 4-byte Folded Reload
                                        // implicit-def: $x8
	mov	w8, w9
	sxtw	x0, w8
	bl	mix
	ldur	x8, [x29, #-16]
	cbz	x8, .LBB0_7
	b	.LBB0_6
.LBB0_6:                                //   in Loop: Header=BB0_1 Depth=1
	ldur	x8, [x29, #-16]
	rbit	x8, x8
	clz	x8, x8
                                        // kill: def $w8 killed $w8 killed $x8
	str	w8, [sp, #56]                   // 4-byte Folded Spill
	b	.LBB0_8
.LBB0_7:                                //   in Loop: Header=BB0_1 Depth=1
	mov	w8, #64                         // =0x40
	str	w8, [sp, #56]                   // 4-byte Folded Spill
	b	.LBB0_8
.LBB0_8:                                //   in Loop: Header=BB0_1 Depth=1
	ldr	w9, [sp, #56]                   // 4-byte Folded Reload
                                        // implicit-def: $x8
	mov	w8, w9
	sxtw	x0, w8
	bl	mix
	ldur	w8, [x29, #-44]
	cbz	w8, .LBB0_10
	b	.LBB0_9
.LBB0_9:                                //   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-44]
	clz	w8, w8
	str	w8, [sp, #52]                   // 4-byte Folded Spill
	b	.LBB0_11
.LBB0_10:                               //   in Loop: Header=BB0_1 Depth=1
	mov	w8, #32                         // =0x20
	str	w8, [sp, #52]                   // 4-byte Folded Spill
	b	.LBB0_11
.LBB0_11:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	w9, [sp, #52]                   // 4-byte Folded Reload
                                        // implicit-def: $x8
	mov	w8, w9
	sxtw	x0, w8
	bl	mix
	ldur	w8, [x29, #-44]
	cbz	w8, .LBB0_13
	b	.LBB0_12
.LBB0_12:                               //   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-44]
	rbit	w8, w8
	clz	w8, w8
	str	w8, [sp, #48]                   // 4-byte Folded Spill
	b	.LBB0_14
.LBB0_13:                               //   in Loop: Header=BB0_1 Depth=1
	mov	w8, #32                         // =0x20
	str	w8, [sp, #48]                   // 4-byte Folded Spill
	b	.LBB0_14
.LBB0_14:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	w9, [sp, #48]                   // 4-byte Folded Reload
                                        // implicit-def: $x8
	mov	w8, w9
	sxtw	x0, w8
	bl	mix
	ldur	x8, [x29, #-16]
	ldur	x9, [x29, #-24]
	add	x0, x8, x9
	bl	mix
	ldur	x8, [x29, #-16]
	ldur	x9, [x29, #-24]
	subs	x0, x8, x9
	bl	mix
	ldur	x8, [x29, #-16]
	ldur	x9, [x29, #-24]
	mul	x0, x8, x9
	bl	mix
	ldur	x8, [x29, #-24]
	cbz	x8, .LBB0_16
	b	.LBB0_15
.LBB0_15:                               //   in Loop: Header=BB0_1 Depth=1
	ldur	x8, [x29, #-16]
	ldur	x9, [x29, #-24]
	udiv	x8, x8, x9
	str	x8, [sp, #40]                   // 8-byte Folded Spill
	b	.LBB0_17
.LBB0_16:                               //   in Loop: Header=BB0_1 Depth=1
	mov	x8, #1                          // =0x1
	str	x8, [sp, #40]                   // 8-byte Folded Spill
	b	.LBB0_17
.LBB0_17:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	x0, [sp, #40]                   // 8-byte Folded Reload
	bl	mix
	ldur	x8, [x29, #-24]
	cbz	x8, .LBB0_19
	b	.LBB0_18
.LBB0_18:                               //   in Loop: Header=BB0_1 Depth=1
	ldur	x8, [x29, #-16]
	ldur	x10, [x29, #-24]
	udiv	x9, x8, x10
	mul	x9, x9, x10
	subs	x8, x8, x9
	str	x8, [sp, #32]                   // 8-byte Folded Spill
	b	.LBB0_20
.LBB0_19:                               //   in Loop: Header=BB0_1 Depth=1
	mov	x8, #2                          // =0x2
	str	x8, [sp, #32]                   // 8-byte Folded Spill
	b	.LBB0_20
.LBB0_20:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	x0, [sp, #32]                   // 8-byte Folded Reload
	bl	mix
	ldur	x8, [x29, #-40]
	cbz	x8, .LBB0_24
	b	.LBB0_21
.LBB0_21:                               //   in Loop: Header=BB0_1 Depth=1
	ldur	x8, [x29, #-32]
	mov	x9, #-9223372036854775808       // =0x8000000000000000
	subs	x8, x8, x9
	b.ne	.LBB0_23
	b	.LBB0_22
.LBB0_22:                               //   in Loop: Header=BB0_1 Depth=1
	ldur	x8, [x29, #-40]
	adds	x8, x8, #1
	b.eq	.LBB0_24
	b	.LBB0_23
.LBB0_23:                               //   in Loop: Header=BB0_1 Depth=1
	ldur	x8, [x29, #-32]
	ldur	x9, [x29, #-40]
	sdiv	x8, x8, x9
	str	x8, [sp, #24]                   // 8-byte Folded Spill
	b	.LBB0_25
.LBB0_24:                               //   in Loop: Header=BB0_1 Depth=1
	mov	x8, #3                          // =0x3
	str	x8, [sp, #24]                   // 8-byte Folded Spill
	b	.LBB0_25
.LBB0_25:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	x0, [sp, #24]                   // 8-byte Folded Reload
	bl	mix
	ldur	x8, [x29, #-40]
	cbz	x8, .LBB0_29
	b	.LBB0_26
.LBB0_26:                               //   in Loop: Header=BB0_1 Depth=1
	ldur	x8, [x29, #-32]
	mov	x9, #-9223372036854775808       // =0x8000000000000000
	subs	x8, x8, x9
	b.ne	.LBB0_28
	b	.LBB0_27
.LBB0_27:                               //   in Loop: Header=BB0_1 Depth=1
	ldur	x8, [x29, #-40]
	adds	x8, x8, #1
	b.eq	.LBB0_29
	b	.LBB0_28
.LBB0_28:                               //   in Loop: Header=BB0_1 Depth=1
	ldur	x8, [x29, #-32]
	ldur	x10, [x29, #-40]
	sdiv	x9, x8, x10
	mul	x9, x9, x10
	subs	x8, x8, x9
	str	x8, [sp, #16]                   // 8-byte Folded Spill
	b	.LBB0_30
.LBB0_29:                               //   in Loop: Header=BB0_1 Depth=1
	mov	x8, #4                          // =0x4
	str	x8, [sp, #16]                   // 8-byte Folded Spill
	b	.LBB0_30
.LBB0_30:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	bl	mix
	ldur	w8, [x29, #-48]
	cbz	w8, .LBB0_32
	b	.LBB0_31
.LBB0_31:                               //   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-44]
	ldur	w9, [x29, #-48]
	udiv	w8, w8, w9
	str	w8, [sp, #12]                   // 4-byte Folded Spill
	b	.LBB0_33
.LBB0_32:                               //   in Loop: Header=BB0_1 Depth=1
	mov	w8, #5                          // =0x5
	str	w8, [sp, #12]                   // 4-byte Folded Spill
	b	.LBB0_33
.LBB0_33:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #12]                   // 4-byte Folded Reload
	mov	w8, w8
	mov	w0, w8
	bl	mix
	ldur	w8, [x29, #-48]
	cbz	w8, .LBB0_35
	b	.LBB0_34
.LBB0_34:                               //   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-44]
	ldur	w10, [x29, #-48]
	udiv	w9, w8, w10
	mul	w9, w9, w10
	subs	w8, w8, w9
	str	w8, [sp, #8]                    // 4-byte Folded Spill
	b	.LBB0_36
.LBB0_35:                               //   in Loop: Header=BB0_1 Depth=1
	mov	w8, #6                          // =0x6
	str	w8, [sp, #8]                    // 4-byte Folded Spill
	b	.LBB0_36
.LBB0_36:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #8]                    // 4-byte Folded Reload
	mov	w8, w8
	mov	w0, w8
	bl	mix
	ldur	w8, [x29, #-48]
	cbz	w8, .LBB0_40
	b	.LBB0_37
.LBB0_37:                               //   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-44]
	mov	w9, #-2147483648                // =0x80000000
	subs	w8, w8, w9
	b.ne	.LBB0_39
	b	.LBB0_38
.LBB0_38:                               //   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-48]
	adds	w8, w8, #1
	b.eq	.LBB0_40
	b	.LBB0_39
.LBB0_39:                               //   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-44]
	ldur	w9, [x29, #-48]
	sdiv	w8, w8, w9
	str	w8, [sp, #4]                    // 4-byte Folded Spill
	b	.LBB0_41
.LBB0_40:                               //   in Loop: Header=BB0_1 Depth=1
	mov	w8, #7                          // =0x7
	str	w8, [sp, #4]                    // 4-byte Folded Spill
	b	.LBB0_41
.LBB0_41:                               //   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #4]                    // 4-byte Folded Reload
	mov	w8, w8
	mov	w0, w8
	bl	mix
	ldur	x8, [x29, #-16]
	ldur	w9, [x29, #-52]
                                        // kill: def $x9 killed $w9
	lsl	x0, x8, x9
	bl	mix
	ldur	x8, [x29, #-16]
	ldur	w9, [x29, #-52]
                                        // kill: def $x9 killed $w9
	lsr	x0, x8, x9
	bl	mix
	ldur	x8, [x29, #-32]
	ldur	w9, [x29, #-52]
                                        // kill: def $x9 killed $w9
	asr	x0, x8, x9
	bl	mix
	ldur	w8, [x29, #-44]
	ldur	w9, [x29, #-52]
	and	w9, w9, #0x1f
	lsl	w8, w8, w9
	mov	w8, w8
	mov	w0, w8
	bl	mix
	ldur	w8, [x29, #-44]
	ldur	w9, [x29, #-52]
	and	w9, w9, #0x1f
	lsr	w8, w8, w9
	mov	w8, w8
	mov	w0, w8
	bl	mix
	ldur	w8, [x29, #-44]
	ldur	w9, [x29, #-52]
	and	w9, w9, #0x1f
	asr	w8, w8, w9
	mov	w8, w8
	mov	w0, w8
	bl	mix
	ldur	x9, [x29, #-16]
	ldur	x8, [x29, #-16]
	lsl	x8, x8, #51
	orr	x0, x8, x9, lsr #13
	bl	mix
	ldur	x8, [x29, #-16]
	rev	x0, x8
	bl	mix
	ldur	w8, [x29, #-44]
	rev	w8, w8
	mov	w8, w8
	mov	w0, w8
	bl	mix
	ldur	x10, [x29, #-16]
	mov	x11, xzr
	ldur	x12, [x29, #-24]
	mul	x9, x10, x12
	mul	x8, x11, x12
	mul	x11, x10, x11
	umulh	x10, x10, x12
	add	x8, x8, x11
	add	x8, x8, x10
                                        // implicit-def: $q0
	mov	v0.d[0], x9
	mov	v0.d[1], x8
	str	q0, [sp, #80]
	ldr	q0, [sp, #80]
                                        // kill: def $d1 killed $d0
	mov	d0, v0.d[1]
	fmov	x0, d0
	bl	mix
	ldur	x10, [x29, #-32]
	asr	x8, x10, #63
	ldur	x12, [x29, #-40]
	asr	x11, x12, #63
	mul	x9, x10, x12
	mul	x8, x8, x12
	mul	x11, x10, x11
	umulh	x10, x10, x12
	add	x8, x8, x11
	add	x8, x8, x10
                                        // implicit-def: $q0
	mov	v0.d[0], x9
	mov	v0.d[1], x8
	str	q0, [sp, #64]
	ldr	q0, [sp, #64]
                                        // kill: def $d1 killed $d0
	mov	d0, v0.d[1]
	fmov	x0, d0
	bl	mix
	ldur	w8, [x29, #-44]
                                        // kill: def $x8 killed $w8
	ldur	w9, [x29, #-48]
                                        // kill: def $x9 killed $w9
	mul	x0, x8, x9
	bl	mix
	ldursw	x8, [x29, #-44]
	ldursw	x9, [x29, #-48]
	mul	x0, x8, x9
	bl	mix
	ldur	x8, [x29, #-16]
	ldur	x9, [x29, #-24]
	subs	x8, x8, x9
	cset	w9, lo
                                        // implicit-def: $x8
	mov	w8, w9
	and	x0, x8, #0x1
	bl	mix
	ldur	x8, [x29, #-32]
	ldur	x9, [x29, #-40]
	subs	x8, x8, x9
	cset	w9, lt
                                        // implicit-def: $x8
	mov	w8, w9
	and	x0, x8, #0x1
	bl	mix
	ldur	x8, [x29, #-16]
	ldur	x9, [x29, #-24]
	subs	x8, x8, x9
	cset	w9, hs
                                        // implicit-def: $x8
	mov	w8, w9
	and	x0, x8, #0x1
	bl	mix
	ldur	x8, [x29, #-32]
	ldur	x9, [x29, #-40]
	subs	x8, x8, x9
	cset	w9, ge
                                        // implicit-def: $x8
	mov	w8, w9
	and	x0, x8, #0x1
	bl	mix
	ldur	w8, [x29, #-44]
	ldur	w9, [x29, #-48]
	subs	w8, w8, w9
	cset	w9, lo
                                        // implicit-def: $x8
	mov	w8, w9
	and	x0, x8, #0x1
	bl	mix
	ldur	w8, [x29, #-44]
	ldur	w9, [x29, #-48]
	subs	w8, w8, w9
	cset	w9, lt
                                        // implicit-def: $x8
	mov	w8, w9
	and	x0, x8, #0x1
	bl	mix
	ldur	x10, [x29, #-16]
	ldur	x11, [x29, #-24]
	mov	w9, #13                         // =0xd
	mov	w8, #11                         // =0xb
	subs	x10, x10, x11
	csel	w9, w8, w9, eq
                                        // implicit-def: $x8
	mov	w8, w9
	sxtw	x0, w8
	bl	mix
	ldur	x8, [x29, #-16]
	and	x8, x8, #0xff0
	lsr	x0, x8, #4
	bl	mix
	ldur	x8, [x29, #-16]
	sxtb	x0, w8
	bl	mix
	ldur	x8, [x29, #-16]
	sxth	x0, w8
	bl	mix
	ldur	x8, [x29, #-16]
	sxtw	x0, w8
	bl	mix
	adrp	x8, h
	ldr	x0, [x8, :lo12:h]
	bl	print_num
	b	.LBB0_42
.LBB0_42:                               //   in Loop: Header=BB0_1 Depth=1
	ldur	w8, [x29, #-8]
	add	w8, w8, #1
	stur	w8, [x29, #-8]
	b	.LBB0_1
.LBB0_43:
	mov	w0, wzr
	ldp	x29, x30, [sp, #160]            // 16-byte Folded Reload
	add	sp, sp, #176
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.p2align	2                               // -- Begin function mix
	.type	mix,@function
mix:                                    // @mix
// %bb.0:
	sub	sp, sp, #16
	str	x0, [sp, #8]
	adrp	x9, h
	ldr	x8, [x9, :lo12:h]
	ldr	x10, [sp, #8]
	eor	x8, x8, x10
	mov	x10, #435                       // =0x1b3
	movk	x10, #256, lsl #32
	mul	x8, x8, x10
	str	x8, [x9, :lo12:h]
	add	sp, sp, #16
	ret
.Lfunc_end1:
	.size	mix, .Lfunc_end1-mix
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
	b	.LBB2_1
.LBB2_1:                                // =>This Inner Loop Header: Depth=1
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
	b	.LBB2_2
.LBB2_2:                                //   in Loop: Header=BB2_1 Depth=1
	ldur	x8, [x29, #-8]
	cbnz	x8, .LBB2_1
	b	.LBB2_3
.LBB2_3:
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
.Lfunc_end2:
	.size	print_num, .Lfunc_end2-print_num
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
.Lfunc_end3:
	.size	print, .Lfunc_end3-print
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
.Lfunc_end4:
	.size	sys3, .Lfunc_end4-sys3
                                        // -- End function
	.type	values,@object                  // @values
	.data
	.p2align	3, 0x0
values:
	.xword	0                               // 0x0
	.xword	1                               // 0x1
	.xword	7                               // 0x7
	.xword	-9223372036854775808            // 0x8000000000000000
	.xword	-81985529216486896              // 0xfedcba9876543210
	.xword	67553994410561280               // 0xf0000000000f00
	.xword	4294967295                      // 0xffffffff
	.xword	-1                              // 0xffffffffffffffff
	.xword	1000000007                      // 0x3b9aca07
	.size	values, 72

	.type	small,@object                   // @small
	.p2align	2, 0x0
small:
	.word	0                               // 0x0
	.word	1                               // 0x1
	.word	2147483648                      // 0x80000000
	.word	305419896                       // 0x12345678
	.word	61680                           // 0xf0f0
	.word	4294967295                      // 0xffffffff
	.size	small, 24

	.type	h,@object                       // @h
	.p2align	3, 0x0
h:
	.xword	1469598103934665603             // 0x14650fb0739d0383
	.size	h, 8

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym mix
	.addrsig_sym print_num
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym values
	.addrsig_sym small
	.addrsig_sym h

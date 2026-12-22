	.text
	.file	"halves.c"
	.globl	poly                            // -- Begin function poly
	.p2align	2
	.type	poly,@function
poly:                                   // @poly
// %bb.0:
	sub	sp, sp, #16
	str	h0, [sp, #14]
	str	h1, [sp, #12]
	str	h2, [sp, #10]
	ldr	h0, [sp, #14]
	ldr	h1, [sp, #14]
	fmul	h0, h0, h1
	str	h0, [sp, #8]
	ldr	h0, [sp, #8]
	ldr	h1, [sp, #12]
	fmul	h0, h0, h1
	str	h0, [sp, #6]
	ldr	h0, [sp, #14]
	ldr	h1, [sp, #10]
	fdiv	h0, h0, h1
	str	h0, [sp, #4]
	ldr	h0, [sp, #6]
	ldr	h1, [sp, #4]
	fsub	h0, h0, h1
	fmov	h1, #1.50000000
	fadd	h0, h0, h1
	add	sp, sp, #16
	ret
.Lfunc_end0:
	.size	poly, .Lfunc_end0-poly
                                        // -- End function
	.globl	larger                          // -- Begin function larger
	.p2align	2
	.type	larger,@function
larger:                                 // @larger
// %bb.0:
	sub	sp, sp, #16
	str	h0, [sp, #14]
	str	h1, [sp, #12]
	ldr	h0, [sp, #14]
	ldr	h1, [sp, #12]
	fcvt	s0, h0
	fcvt	s1, h1
	fcmp	s0, s1
	b.le	.LBB1_2
	b	.LBB1_1
.LBB1_1:
	ldr	h0, [sp, #14]
	str	h0, [sp, #10]                   // 2-byte Folded Spill
	b	.LBB1_3
.LBB1_2:
	ldr	h0, [sp, #12]
	str	h0, [sp, #10]                   // 2-byte Folded Spill
	b	.LBB1_3
.LBB1_3:
	ldr	h0, [sp, #10]                   // 2-byte Folded Reload
	add	sp, sp, #16
	ret
.Lfunc_end1:
	.size	larger, .Lfunc_end1-larger
                                        // -- End function
	.globl	axpy                            // -- Begin function axpy
	.p2align	2
	.type	axpy,@function
axpy:                                   // @axpy
// %bb.0:
	sub	sp, sp, #32
	str	x0, [sp, #24]
	str	x1, [sp, #16]
	str	h0, [sp, #14]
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
	ldr	h0, [sp, #14]
	ldr	x8, [sp, #16]
	ldrsw	x9, [sp, #4]
	ldr	h1, [x8, x9, lsl #1]
	fmul	h1, h0, h1
	ldr	x8, [sp, #24]
	ldrsw	x9, [sp, #4]
	add	x8, x8, x9, lsl #1
	ldr	h0, [x8]
	fadd	h0, h0, h1
	str	h0, [x8]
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
	.size	axpy, .Lfunc_end2-axpy
                                        // -- End function
	.globl	sum                             // -- Begin function sum
	.p2align	2
	.type	sum,@function
sum:                                    // @sum
// %bb.0:
	sub	sp, sp, #32
	str	x0, [sp, #24]
	str	w1, [sp, #20]
	movi	d0, #0000000000000000
	str	s0, [sp, #16]
	str	wzr, [sp, #12]
	b	.LBB3_1
.LBB3_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #12]
	ldr	w9, [sp, #20]
	subs	w8, w8, w9
	b.ge	.LBB3_4
	b	.LBB3_2
.LBB3_2:                                //   in Loop: Header=BB3_1 Depth=1
	ldr	x8, [sp, #24]
	ldrsw	x9, [sp, #12]
	ldr	h0, [x8, x9, lsl #1]
	fcvt	s1, h0
	ldr	s0, [sp, #16]
	fadd	s0, s0, s1
	str	s0, [sp, #16]
	b	.LBB3_3
.LBB3_3:                                //   in Loop: Header=BB3_1 Depth=1
	ldr	w8, [sp, #12]
	add	w8, w8, #1
	str	w8, [sp, #12]
	b	.LBB3_1
.LBB3_4:
	ldr	s0, [sp, #16]
	add	sp, sp, #32
	ret
.Lfunc_end3:
	.size	sum, .Lfunc_end3-sum
                                        // -- End function
	.globl	whole                           // -- Begin function whole
	.p2align	2
	.type	whole,@function
whole:                                  // @whole
// %bb.0:
	sub	sp, sp, #32
	str	x0, [sp, #24]
	str	x1, [sp, #16]
	str	w2, [sp, #12]
	str	wzr, [sp, #8]
	b	.LBB4_1
.LBB4_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #8]
	ldr	w9, [sp, #12]
	subs	w8, w8, w9
	b.ge	.LBB4_4
	b	.LBB4_2
.LBB4_2:                                //   in Loop: Header=BB4_1 Depth=1
	ldr	x8, [sp, #16]
	ldrsw	x9, [sp, #8]
	ldr	h0, [x8, x9, lsl #1]
	fcvtzs	w8, h0
	ldr	x9, [sp, #24]
	ldrsw	x10, [sp, #8]
	strh	w8, [x9, x10, lsl #1]
	b	.LBB4_3
.LBB4_3:                                //   in Loop: Header=BB4_1 Depth=1
	ldr	w8, [sp, #8]
	add	w8, w8, #1
	str	w8, [sp, #8]
	b	.LBB4_1
.LBB4_4:
	add	sp, sp, #32
	ret
.Lfunc_end4:
	.size	whole, .Lfunc_end4-whole
                                        // -- End function
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #80
	mov	w8, #12345                      // =0x3039
	stur	w8, [x29, #-4]
	stur	wzr, [x29, #-12]
	b	.LBB5_1
.LBB5_1:                                // =>This Inner Loop Header: Depth=1
	ldur	w8, [x29, #-12]
	subs	w8, w8, #24
	b.ge	.LBB5_6
	b	.LBB5_2
.LBB5_2:                                //   in Loop: Header=BB5_1 Depth=1
	ldur	w8, [x29, #-4]
	mov	w9, #20077                      // =0x4e6d
	movk	w9, #16838, lsl #16
	mul	w8, w8, w9
	mov	w9, #12345                      // =0x3039
	add	w8, w8, w9
	stur	w8, [x29, #-4]
	ldur	w8, [x29, #-4]
	lsr	w9, w8, #15
	ldursw	x10, [x29, #-12]
	adrp	x8, main.table
	add	x8, x8, :lo12:main.table
	strh	w9, [x8, x10, lsl #1]
	ldursw	x9, [x29, #-12]
	ldrh	w8, [x8, x9, lsl #1]
	mov	w9, #31744                      // =0x7c00
	and	w8, w8, #0x7c00
	subs	w8, w8, w9
	b.ne	.LBB5_4
	b	.LBB5_3
.LBB5_3:                                //   in Loop: Header=BB5_1 Depth=1
	ldursw	x9, [x29, #-12]
	adrp	x8, main.table
	add	x8, x8, :lo12:main.table
	add	x9, x8, x9, lsl #1
	ldrh	w8, [x9]
	eor	w8, w8, #0x4000
	strh	w8, [x9]
	b	.LBB5_4
.LBB5_4:                                //   in Loop: Header=BB5_1 Depth=1
	b	.LBB5_5
.LBB5_5:                                //   in Loop: Header=BB5_1 Depth=1
	ldur	w8, [x29, #-12]
	add	w8, w8, #1
	stur	w8, [x29, #-12]
	b	.LBB5_1
.LBB5_6:
	stur	wzr, [x29, #-16]
	b	.LBB5_7
.LBB5_7:                                // =>This Inner Loop Header: Depth=1
	ldur	w8, [x29, #-16]
	subs	w8, w8, #24
	b.ge	.LBB5_13
	b	.LBB5_8
.LBB5_8:                                //   in Loop: Header=BB5_7 Depth=1
	ldursw	x9, [x29, #-16]
	adrp	x8, main.table
	add	x8, x8, :lo12:main.table
	str	x8, [sp, #24]                   // 8-byte Folded Spill
	ldrh	w0, [x8, x9, lsl #1]
	bl	from
	ldr	x8, [sp, #24]                   // 8-byte Folded Reload
	stur	h0, [x29, #-18]
	ldur	w9, [x29, #-16]
	add	w9, w9, #7
	mov	w11, #24                        // =0x18
	str	w11, [sp, #20]                  // 4-byte Folded Spill
	sdiv	w10, w9, w11
	mul	w10, w10, w11
	subs	w9, w9, w10
	ldrh	w0, [x8, w9, sxtw #1]
	bl	from
	ldr	w11, [sp, #20]                  // 4-byte Folded Reload
	ldr	x8, [sp, #24]                   // 8-byte Folded Reload
	stur	h0, [x29, #-20]
	ldur	w9, [x29, #-16]
	add	w9, w9, #13
	sdiv	w10, w9, w11
	mul	w10, w10, w11
	subs	w9, w9, w10
	ldrh	w0, [x8, w9, sxtw #1]
	bl	from
	stur	h0, [x29, #-22]
	ldur	h0, [x29, #-18]
	ldur	h1, [x29, #-20]
	ldur	h2, [x29, #-22]
	bl	poly
	bl	bits
	str	w0, [sp, #36]                   // 4-byte Folded Spill
	ldur	h0, [x29, #-18]
	ldur	h1, [x29, #-20]
	bl	larger
	bl	bits
	ldr	w8, [sp, #36]                   // 4-byte Folded Reload
	orr	w8, w0, w8, lsl #16
	mov	w8, w8
	mov	w0, w8
	bl	print_num
	ldur	h0, [x29, #-18]
	fcvtzs	w8, h0
	mov	w8, w8
	mov	w0, w8
	bl	print_num
	ldur	h0, [x29, #-20]
	movi	d1, #0000000000000000
	fcvt	s0, h0
	fcvt	s1, h1
	fcmp	s0, s1
	b.pl	.LBB5_10
	b	.LBB5_9
.LBB5_9:                                //   in Loop: Header=BB5_7 Depth=1
	ldur	h0, [x29, #-20]
	fneg	h0, h0
	str	h0, [sp, #18]                   // 2-byte Folded Spill
	b	.LBB5_11
.LBB5_10:                               //   in Loop: Header=BB5_7 Depth=1
	ldur	h0, [x29, #-20]
	str	h0, [sp, #18]                   // 2-byte Folded Spill
	b	.LBB5_11
.LBB5_11:                               //   in Loop: Header=BB5_7 Depth=1
	ldr	h0, [sp, #18]                   // 2-byte Folded Reload
	fcvtzu	w8, h0
	mov	w8, w8
	mov	w0, w8
	bl	print_num
	ldur	w8, [x29, #-4]
	ldur	w9, [x29, #-16]
	lsr	w8, w8, w9
	scvtf	h0, w8
	bl	bits
	str	w0, [sp, #12]                   // 4-byte Folded Spill
	ldur	h0, [x29, #-18]
	fcvt	d0, h0
	fmov	d1, #3.00000000
	fmul	d0, d0, d1
	fcvt	h0, d0
	bl	bits
	ldr	w8, [sp, #12]                   // 4-byte Folded Reload
	orr	w8, w0, w8, lsl #16
	mov	w8, w8
	mov	w0, w8
	bl	print_num
	ldur	h0, [x29, #-18]
	ldur	h1, [x29, #-20]
	fcvt	s0, h0
	fcvt	s1, h1
	fcmp	s0, s1
	cset	w8, mi
	ldur	h0, [x29, #-18]
	ldur	h1, [x29, #-22]
	fcvt	s0, h0
	fcvt	s1, h1
	fcmp	s0, s1
	cset	w9, eq
	orr	w8, w8, w9, lsl #1
	ldur	h0, [x29, #-18]
	ldur	h1, [x29, #-22]
	fcvt	s0, h0
	fcvt	s1, h1
	fcmp	s0, s1
	cset	w9, ge
	orr	w8, w8, w9, lsl #2
	ldur	h0, [x29, #-18]
	ldur	h1, [x29, #-20]
	fcvt	s0, h0
	fcvt	s1, h1
	fcmp	s0, s1
	cset	w9, ne
	orr	w8, w8, w9, lsl #3
	mov	w8, w8
	mov	w0, w8
	bl	print_num
	ldur	w8, [x29, #-16]
	mov	w9, #40                         // =0x28
	mul	w9, w8, w9
	mov	w8, #15360                      // =0x3c00
	add	w0, w8, w9
	bl	from
	ldursw	x9, [x29, #-16]
	adrp	x8, main.out
	add	x8, x8, :lo12:main.out
	str	h0, [x8, x9, lsl #1]
	b	.LBB5_12
.LBB5_12:                               //   in Loop: Header=BB5_7 Depth=1
	ldur	w8, [x29, #-16]
	add	w8, w8, #1
	stur	w8, [x29, #-16]
	b	.LBB5_7
.LBB5_13:
	adrp	x0, main.out
	add	x0, x0, :lo12:main.out
	adrp	x1, main.table
	add	x1, x1, :lo12:main.table
	fmov	h0, #0.25000000
	mov	w2, #24                         // =0x18
	bl	axpy
	stur	wzr, [x29, #-28]
	b	.LBB5_14
.LBB5_14:                               // =>This Inner Loop Header: Depth=1
	ldur	w8, [x29, #-28]
	subs	w8, w8, #24
	b.ge	.LBB5_17
	b	.LBB5_15
.LBB5_15:                               //   in Loop: Header=BB5_14 Depth=1
	ldursw	x9, [x29, #-28]
	adrp	x8, main.out
	add	x8, x8, :lo12:main.out
	ldr	h0, [x8, x9, lsl #1]
	bl	bits
	mov	w8, w0
	mov	w0, w8
	bl	print_num
	b	.LBB5_16
.LBB5_16:                               //   in Loop: Header=BB5_14 Depth=1
	ldur	w8, [x29, #-28]
	add	w8, w8, #1
	stur	w8, [x29, #-28]
	b	.LBB5_14
.LBB5_17:
	stur	wzr, [x29, #-32]
	b	.LBB5_18
.LBB5_18:                               // =>This Inner Loop Header: Depth=1
	ldur	w8, [x29, #-32]
	subs	w8, w8, #23
	b.ge	.LBB5_21
	b	.LBB5_19
.LBB5_19:                               //   in Loop: Header=BB5_18 Depth=1
	ldur	s0, [x29, #-32]
	scvtf	s0, s0
	fmov	s1, #1.25000000
	fmul	s0, s0, s1
	fmov	s1, #9.00000000
	fsub	s0, s0, s1
	fcvt	h0, s0
	ldursw	x9, [x29, #-32]
	adrp	x8, main.small
	add	x8, x8, :lo12:main.small
	str	h0, [x8, x9, lsl #1]
	b	.LBB5_20
.LBB5_20:                               //   in Loop: Header=BB5_18 Depth=1
	ldur	w8, [x29, #-32]
	add	w8, w8, #1
	stur	w8, [x29, #-32]
	b	.LBB5_18
.LBB5_21:
	adrp	x0, main.small
	add	x0, x0, :lo12:main.small
	str	x0, [sp]                        // 8-byte Folded Spill
	mov	w1, #23                         // =0x17
	str	w1, [sp, #8]                    // 4-byte Folded Spill
	bl	sum
	stur	s0, [x29, #-36]
	ldur	s0, [x29, #-36]
	stur	s0, [x29, #-8]
	ldur	w8, [x29, #-8]
	mov	w0, w8
	bl	print_num
	ldr	x1, [sp]                        // 8-byte Folded Reload
	ldr	w2, [sp, #8]                    // 4-byte Folded Reload
	adrp	x0, main.ints
	add	x0, x0, :lo12:main.ints
	bl	whole
	str	wzr, [sp, #40]
	b	.LBB5_22
.LBB5_22:                               // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #40]
	subs	w8, w8, #23
	b.ge	.LBB5_25
	b	.LBB5_23
.LBB5_23:                               //   in Loop: Header=BB5_22 Depth=1
	ldrsw	x9, [sp, #40]
	adrp	x8, main.ints
	add	x8, x8, :lo12:main.ints
	ldrsh	w8, [x8, x9, lsl #1]
	mov	w8, w8
	mov	w0, w8
	bl	print_num
	b	.LBB5_24
.LBB5_24:                               //   in Loop: Header=BB5_22 Depth=1
	ldr	w8, [sp, #40]
	add	w8, w8, #1
	str	w8, [sp, #40]
	b	.LBB5_22
.LBB5_25:
	mov	w0, wzr
	ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
	add	sp, sp, #96
	ret
.Lfunc_end5:
	.size	main, .Lfunc_end5-main
                                        // -- End function
	.p2align	2                               // -- Begin function from
	.type	from,@function
from:                                   // @from
// %bb.0:
	sub	sp, sp, #16
	strh	w0, [sp, #14]
	ldrh	w8, [sp, #14]
	strh	w8, [sp, #12]
	ldr	h0, [sp, #12]
	add	sp, sp, #16
	ret
.Lfunc_end6:
	.size	from, .Lfunc_end6-from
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
	b	.LBB7_1
.LBB7_1:                                // =>This Inner Loop Header: Depth=1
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
	b	.LBB7_2
.LBB7_2:                                //   in Loop: Header=BB7_1 Depth=1
	ldur	x8, [x29, #-8]
	cbnz	x8, .LBB7_1
	b	.LBB7_3
.LBB7_3:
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
.Lfunc_end7:
	.size	print_num, .Lfunc_end7-print_num
                                        // -- End function
	.p2align	2                               // -- Begin function bits
	.type	bits,@function
bits:                                   // @bits
// %bb.0:
	sub	sp, sp, #16
	str	h0, [sp, #14]
	ldr	h0, [sp, #14]
	str	h0, [sp, #12]
	ldrh	w0, [sp, #12]
	add	sp, sp, #16
	ret
.Lfunc_end8:
	.size	bits, .Lfunc_end8-bits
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
.Lfunc_end9:
	.size	print, .Lfunc_end9-print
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
.Lfunc_end10:
	.size	sys3, .Lfunc_end10-sys3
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
	.addrsig_sym poly
	.addrsig_sym larger
	.addrsig_sym axpy
	.addrsig_sym sum
	.addrsig_sym whole
	.addrsig_sym from
	.addrsig_sym print_num
	.addrsig_sym bits
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym main.table
	.addrsig_sym main.out
	.addrsig_sym main.small
	.addrsig_sym main.ints

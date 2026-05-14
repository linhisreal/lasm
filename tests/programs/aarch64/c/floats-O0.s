# exit: 0
	.text
	.file	"floats.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #192
	stp	x29, x30, [sp, #176]            // 16-byte Folded Spill
	add	x29, sp, #176
	adrp	x9, vd
	adrp	x8, vd
	add	x8, x8, :lo12:vd
	str	x8, [sp, #48]                   // 8-byte Folded Spill
	ldr	d0, [x9, :lo12:vd]
	stur	d0, [x29, #-8]
	ldr	d0, [x8, #8]
	stur	d0, [x29, #-16]
	ldr	d0, [x8, #16]
	stur	d0, [x29, #-24]
	ldr	d0, [x8, #24]
	stur	d0, [x29, #-32]
	ldr	d0, [x8, #32]
	stur	d0, [x29, #-40]
	ldr	d0, [x8, #40]
	stur	d0, [x29, #-48]
	adrp	x9, vf
	adrp	x8, vf
	add	x8, x8, :lo12:vf
	str	x8, [sp, #40]                   // 8-byte Folded Spill
	ldr	s0, [x9, :lo12:vf]
	stur	s0, [x29, #-52]
	ldr	s0, [x8, #4]
	stur	s0, [x29, #-56]
	ldr	s0, [x8, #8]
	stur	s0, [x29, #-60]
	ldr	s0, [x8, #12]
	stur	s0, [x29, #-64]
	ldur	d0, [x29, #-32]
	ldur	d1, [x29, #-32]
	fmul	d0, d0, d1
	stur	d0, [x29, #-72]
	ldur	d0, [x29, #-72]
	ldur	d1, [x29, #-72]
	fsub	d0, d0, d1
	stur	d0, [x29, #-80]
	ldur	d0, [x29, #-8]
	ldur	d1, [x29, #-16]
	fadd	d0, d0, d1
	bl	bits64
	bl	print_num
	ldur	d0, [x29, #-8]
	ldur	d1, [x29, #-24]
	fsub	d0, d0, d1
	bl	bits64
	bl	print_num
	ldur	d0, [x29, #-8]
	ldur	d1, [x29, #-24]
	fmul	d0, d0, d1
	bl	bits64
	bl	print_num
	ldur	d0, [x29, #-24]
	ldur	d1, [x29, #-48]
	fdiv	d0, d0, d1
	bl	bits64
	bl	print_num
	ldur	d0, [x29, #-8]
	ldur	d1, [x29, #-16]
	ldur	d2, [x29, #-24]
	fmadd	d0, d0, d1, d2
	bl	bits64
	bl	print_num
	ldur	d0, [x29, #-8]
	ldur	d1, [x29, #-16]
	ldur	d2, [x29, #-24]
	fnmadd	d0, d0, d1, d2
	bl	bits64
	bl	print_num
	ldur	d0, [x29, #-48]
	fsqrt	d0, d0
	bl	bits64
	bl	print_num
	ldur	d0, [x29, #-16]
	fabs	d0, d0
	bl	bits64
	bl	print_num
	ldur	d0, [x29, #-40]
	fneg	d0, d0
	bl	bits64
	bl	print_num
	ldur	d0, [x29, #-32]
	ldur	d1, [x29, #-32]
	fmul	d0, d0, d1
	bl	bits64
	bl	print_num
	ldur	d0, [x29, #-80]
	bl	bits64
	bl	print_num
	ldur	s0, [x29, #-52]
	ldur	s1, [x29, #-56]
	fadd	s0, s0, s1
	bl	bits32
	bl	print_num
	ldur	s0, [x29, #-52]
	ldur	s1, [x29, #-60]
	ldur	s2, [x29, #-56]
	fnmsub	s0, s0, s1, s2
	bl	bits32
	bl	print_num
	ldur	s0, [x29, #-60]
	fmov	s1, #3.00000000
	fdiv	s0, s0, s1
	bl	bits32
	bl	print_num
	ldur	s0, [x29, #-64]
	fmov	s1, #10.00000000
	fmul	s0, s0, s1
	bl	bits32
	bl	print_num
	ldur	s0, [x29, #-60]
	fsqrt	s0, s0
	bl	bits32
	bl	print_num
	ldur	s0, [x29, #-60]
	fcvt	d0, s0
	bl	bits64
	bl	print_num
	ldur	d0, [x29, #-24]
	fcvt	s0, d0
	bl	bits32
	bl	print_num
	ldur	d0, [x29, #-32]
	fcvt	s0, d0
	bl	bits32
	bl	print_num
	adrp	x8, vl
	str	x8, [sp, #32]                   // 8-byte Folded Spill
	adrp	x9, vl
	add	x9, x9, :lo12:vl
	str	x9, [sp, #24]                   // 8-byte Folded Spill
	ldr	d0, [x8, :lo12:vl]
	scvtf	d0, d0
	bl	bits64
	bl	print_num
	ldr	x8, [sp, #24]                   // 8-byte Folded Reload
	ldr	d0, [x8, #8]
	scvtf	d0, d0
	bl	bits64
	bl	print_num
	ldr	x8, [sp, #24]                   // 8-byte Folded Reload
	ldr	d0, [x8, #8]
	fmov	x8, d0
	scvtf	s0, x8
	bl	bits32
	bl	print_num
	adrp	x8, vu
	adrp	x9, vu
	add	x9, x9, :lo12:vu
	str	x9, [sp, #16]                   // 8-byte Folded Spill
	ldr	d0, [x8, :lo12:vu]
	ucvtf	d0, d0
	bl	bits64
	bl	print_num
	ldr	x8, [sp, #16]                   // 8-byte Folded Reload
	ldr	d0, [x8, #8]
	ucvtf	d0, d0
	bl	bits64
	bl	print_num
	ldr	x8, [sp, #16]                   // 8-byte Folded Reload
	ldr	d0, [x8, #8]
	fmov	x8, d0
	ucvtf	s0, x8
	bl	bits32
	bl	print_num
	ldr	x8, [sp, #24]                   // 8-byte Folded Reload
	ldr	x8, [x8, #16]
                                        // kill: def $w8 killed $w8 killed $x8
	ucvtf	d0, w8
	bl	bits64
	bl	print_num
	ldr	x8, [sp, #32]                   // 8-byte Folded Reload
	ldr	x8, [x8, :lo12:vl]
                                        // kill: def $w8 killed $w8 killed $x8
	scvtf	s0, w8
	bl	bits32
	bl	print_num
	ldur	d0, [x29, #-16]
	fcvtzs	x0, d0
	bl	print_num
	ldr	x8, [sp, #48]                   // 8-byte Folded Reload
	ldr	d0, [x8, #56]
	fcvtzs	w9, d0
                                        // implicit-def: $x8
	mov	w8, w9
	sxtw	x0, w8
	bl	print_num
	ldr	x8, [sp, #48]                   // 8-byte Folded Reload
	ldr	d0, [x8, #64]
	fcvtzs	x0, d0
	bl	print_num
	ldr	x8, [sp, #48]                   // 8-byte Folded Reload
	ldr	d0, [x8, #72]
	fcvtzs	x0, d0
	bl	print_num
	ldr	x8, [sp, #48]                   // 8-byte Folded Reload
	ldr	d0, [x8, #64]
	fcvtzu	x0, d0
	bl	print_num
	ldr	x8, [sp, #48]                   // 8-byte Folded Reload
	ldr	d0, [x8, #80]
	fcvtzu	w8, d0
	mov	w8, w8
	mov	w0, w8
	bl	print_num
	ldur	s0, [x29, #-56]
	fcvtzs	w9, s0
                                        // implicit-def: $x8
	mov	w8, w9
	sxtw	x0, w8
	bl	print_num
	ldr	x8, [sp, #40]                   // 8-byte Folded Reload
	ldr	s0, [x8, #28]
	fcvtzs	x0, s0
	bl	print_num
	ldr	x8, [sp, #48]                   // 8-byte Folded Reload
	ldr	d0, [x8, #48]
	fcvtas	x0, d0
	bl	print_num
	ldr	x8, [sp, #48]                   // 8-byte Folded Reload
	ldr	d0, [x8, #56]
	fcvtas	x0, d0
	bl	print_num
	ldur	d0, [x29, #-16]
	frintm	d0, d0
	bl	bits64
	bl	print_num
	ldur	d0, [x29, #-16]
	frintp	d0, d0
	bl	bits64
	bl	print_num
	ldur	d0, [x29, #-16]
	frintz	d0, d0
	bl	bits64
	bl	print_num
	ldr	x8, [sp, #48]                   // 8-byte Folded Reload
	ldr	d0, [x8, #48]
	frinta	d0, d0
	bl	bits64
	bl	print_num
	ldr	x8, [sp, #48]                   // 8-byte Folded Reload
	ldr	d0, [x8, #48]
	frintx	d0, d0
	bl	bits64
	bl	print_num
	ldur	s0, [x29, #-56]
	frintm	s0, s0
	bl	bits32
	bl	print_num
	ldur	d0, [x29, #-8]
	ldur	d1, [x29, #-16]
	fminnm	d0, d0, d1
	bl	bits64
	bl	print_num
	ldur	d0, [x29, #-80]
	ldur	d1, [x29, #-16]
	fmaxnm	d0, d0, d1
	bl	bits64
	bl	print_num
	ldur	s0, [x29, #-52]
	ldur	s1, [x29, #-56]
	fminnm	s0, s0, s1
	bl	bits32
	bl	print_num
	stur	wzr, [x29, #-84]
	ldur	d0, [x29, #-8]
	ldur	d1, [x29, #-16]
	fcmp	d0, d1
	cset	w9, mi
	ldur	w8, [x29, #-84]
	orr	w8, w8, w9
	stur	w8, [x29, #-84]
	ldur	d0, [x29, #-8]
	ldur	d1, [x29, #-16]
	fcmp	d0, d1
	cset	w9, gt
	mov	w8, #1                          // =0x1
	str	w8, [sp, #68]                   // 4-byte Folded Spill
	ldur	w8, [x29, #-84]
	orr	w8, w8, w9, lsl #1
	stur	w8, [x29, #-84]
	ldur	d0, [x29, #-8]
	ldur	d1, [x29, #-8]
	fcmp	d0, d1
	cset	w9, ls
	ldur	w8, [x29, #-84]
	orr	w8, w8, w9, lsl #2
	stur	w8, [x29, #-84]
	ldur	d0, [x29, #-8]
	ldur	d1, [x29, #-16]
	fcmp	d0, d1
	cset	w9, ge
	ldur	w8, [x29, #-84]
	orr	w8, w8, w9, lsl #3
	stur	w8, [x29, #-84]
	ldur	d0, [x29, #-8]
	ldur	d1, [x29, #-8]
	fcmp	d0, d1
	cset	w9, eq
	ldur	w8, [x29, #-84]
	orr	w8, w8, w9, lsl #4
	stur	w8, [x29, #-84]
	ldur	d0, [x29, #-8]
	ldur	d1, [x29, #-16]
	fcmp	d0, d1
	cset	w9, ne
	ldur	w8, [x29, #-84]
	orr	w8, w8, w9, lsl #5
	stur	w8, [x29, #-84]
	ldur	d0, [x29, #-80]
	ldur	d1, [x29, #-8]
	fcmp	d0, d1
	cset	w9, mi
	ldur	w8, [x29, #-84]
	orr	w8, w8, w9, lsl #6
	stur	w8, [x29, #-84]
	ldur	d0, [x29, #-80]
	ldur	d1, [x29, #-8]
	fcmp	d0, d1
	cset	w9, gt
	ldur	w8, [x29, #-84]
	orr	w8, w8, w9, lsl #7
	stur	w8, [x29, #-84]
	ldur	d0, [x29, #-80]
	ldur	d1, [x29, #-80]
	fcmp	d0, d1
	cset	w9, eq
	ldur	w8, [x29, #-84]
	orr	w8, w8, w9, lsl #8
	stur	w8, [x29, #-84]
	ldur	d0, [x29, #-80]
	ldur	d1, [x29, #-80]
	fcmp	d0, d1
	cset	w9, ne
	ldur	w8, [x29, #-84]
	orr	w8, w8, w9, lsl #9
	stur	w8, [x29, #-84]
	ldur	d0, [x29, #-80]
	ldur	d1, [x29, #-8]
	fcmp	d0, d1
	cset	w9, lt
	ldur	w8, [x29, #-84]
	orr	w8, w8, w9, lsl #10
	stur	w8, [x29, #-84]
	ldur	s0, [x29, #-52]
	ldur	s1, [x29, #-56]
	fcmp	s0, s1
	cset	w9, mi
	ldur	w8, [x29, #-84]
	orr	w8, w8, w9, lsl #11
	stur	w8, [x29, #-84]
	ldur	s0, [x29, #-56]
	ldur	s1, [x29, #-52]
	fcmp	s0, s1
	cset	w9, ls
	ldur	w8, [x29, #-84]
	orr	w8, w8, w9, lsl #12
	stur	w8, [x29, #-84]
	ldur	d0, [x29, #-40]
	movi	d1, #0000000000000000
	str	d1, [sp, #56]                   // 8-byte Folded Spill
	fcmp	d0, #0.0
	cset	w9, eq
	ldur	w8, [x29, #-84]
	orr	w8, w8, w9, lsl #13
	stur	w8, [x29, #-84]
	ldursw	x0, [x29, #-84]
	bl	print_num
	ldr	d0, [sp, #56]                   // 8-byte Folded Reload
	ldr	w8, [sp, #68]                   // 4-byte Folded Reload
	str	d0, [sp, #80]
	movi	d0, #0000000000000000
	str	s0, [sp, #76]
	str	w8, [sp, #72]
	b	.LBB0_1
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #72]
	subs	w8, w8, #100
	b.gt	.LBB0_4
	b	.LBB0_2
.LBB0_2:                                //   in Loop: Header=BB0_1 Depth=1
	ldr	s0, [sp, #72]
	fmov	w8, s0
	scvtf	d1, w8
	fmov	d0, #1.00000000
	fdiv	d1, d0, d1
	ldr	d0, [sp, #80]
	fadd	d0, d0, d1
	str	d0, [sp, #80]
	ldur	s0, [x29, #-60]
	ldr	s1, [sp, #72]
	scvtf	s1, s1
	ldr	s2, [sp, #76]
	fmadd	s0, s0, s1, s2
	str	s0, [sp, #76]
	b	.LBB0_3
.LBB0_3:                                //   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #72]
	add	w8, w8, #1
	str	w8, [sp, #72]
	b	.LBB0_1
.LBB0_4:
	ldr	d0, [sp, #80]
	bl	bits64
	bl	print_num
	ldr	s0, [sp, #76]
	bl	bits32
	bl	print_num
	ldur	d0, [x29, #-8]
	ldur	d1, [x29, #-24]
	fcmp	d0, d1
	b.le	.LBB0_6
	b	.LBB0_5
.LBB0_5:
	ldur	d0, [x29, #-8]
	str	d0, [sp, #8]                    // 8-byte Folded Spill
	b	.LBB0_7
.LBB0_6:
	ldur	d0, [x29, #-24]
	str	d0, [sp, #8]                    // 8-byte Folded Spill
	b	.LBB0_7
.LBB0_7:
	ldr	d0, [sp, #8]                    // 8-byte Folded Reload
	bl	bits64
	bl	print_num
	ldur	s0, [x29, #-52]
	ldur	s1, [x29, #-56]
	fcmp	s0, s1
	b.pl	.LBB0_9
	b	.LBB0_8
.LBB0_8:
	ldur	s0, [x29, #-52]
	str	s0, [sp, #4]                    // 4-byte Folded Spill
	b	.LBB0_10
.LBB0_9:
	ldur	s0, [x29, #-56]
	str	s0, [sp, #4]                    // 4-byte Folded Spill
	b	.LBB0_10
.LBB0_10:
	ldr	s0, [sp, #4]                    // 4-byte Folded Reload
	bl	bits32
	bl	print_num
	mov	w0, wzr
	ldp	x29, x30, [sp, #176]            // 16-byte Folded Reload
	add	sp, sp, #192
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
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
	b	.LBB1_1
.LBB1_1:                                // =>This Inner Loop Header: Depth=1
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
	b	.LBB1_2
.LBB1_2:                                //   in Loop: Header=BB1_1 Depth=1
	ldur	x8, [x29, #-8]
	cbnz	x8, .LBB1_1
	b	.LBB1_3
.LBB1_3:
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
.Lfunc_end1:
	.size	print_num, .Lfunc_end1-print_num
                                        // -- End function
	.p2align	2                               // -- Begin function bits64
	.type	bits64,@function
bits64:                                 // @bits64
// %bb.0:
	sub	sp, sp, #16
	str	d0, [sp, #8]
	ldr	d0, [sp, #8]
	str	d0, [sp]
	ldr	x0, [sp]
	add	sp, sp, #16
	ret
.Lfunc_end2:
	.size	bits64, .Lfunc_end2-bits64
                                        // -- End function
	.p2align	2                               // -- Begin function bits32
	.type	bits32,@function
bits32:                                 // @bits32
// %bb.0:
	sub	sp, sp, #16
	str	s0, [sp, #12]
	ldr	s0, [sp, #12]
	str	s0, [sp, #8]
	ldr	w8, [sp, #8]
	mov	w0, w8
	add	sp, sp, #16
	ret
.Lfunc_end3:
	.size	bits32, .Lfunc_end3-bits32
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
.Lfunc_end4:
	.size	print, .Lfunc_end4-print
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
.Lfunc_end5:
	.size	sys3, .Lfunc_end5-sys3
                                        // -- End function
	.type	vd,@object                      // @vd
	.data
	.p2align	3, 0x0
vd:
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
	.size	vd, 88

	.type	vf,@object                      // @vf
	.p2align	2, 0x0
vf:
	.word	0x3fc00000                      // float 1.5
	.word	0xc0100000                      // float -2.25
	.word	0x3dcccccd                      // float 0.100000001
	.word	0x7f61b1e6                      // float 3.00000001E+38
	.word	0x80000000                      // float -0
	.word	0x40400000                      // float 3
	.word	0x40200000                      // float 2.5
	.word	0xc0f80000                      // float -7.75
	.size	vf, 32

	.type	vl,@object                      // @vl
	.p2align	3, 0x0
vl:
	.xword	-5                              // 0xfffffffffffffffb
	.xword	9007199254740993                // 0x20000000000001
	.xword	-1                              // 0xffffffffffffffff
	.size	vl, 24

	.type	vu,@object                      // @vu
	.p2align	3, 0x0
vu:
	.xword	-1                              // 0xffffffffffffffff
	.xword	-9223372036854775807            // 0x8000000000000001
	.size	vu, 16

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym print_num
	.addrsig_sym bits64
	.addrsig_sym bits32
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym vd
	.addrsig_sym vf
	.addrsig_sym vl
	.addrsig_sym vu

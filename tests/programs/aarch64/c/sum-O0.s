# exit: 4
	.text
	.file	"sum.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	stur	xzr, [x29, #-8]
	mov	w8, #5                          // =0x5
	stur	w8, [x29, #-12]
	str	wzr, [sp, #16]
	b	.LBB0_1
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #16]
	ldur	w9, [x29, #-12]
	subs	w8, w8, w9
	b.hs	.LBB0_4
	b	.LBB0_2
.LBB0_2:                                //   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #16]
	mov	w9, w8
	adrp	x8, values
	add	x8, x8, :lo12:values
	ldr	x9, [x8, x9, lsl #3]
	ldur	x8, [x29, #-8]
	add	x8, x8, x9
	stur	x8, [x29, #-8]
	b	.LBB0_3
.LBB0_3:                                //   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #16]
	add	w8, w8, #1
	str	w8, [sp, #16]
	b	.LBB0_1
.LBB0_4:
	ldur	x0, [x29, #-8]
	bl	print_num
	str	wzr, [sp, #12]
	str	wzr, [sp, #8]
	b	.LBB0_5
.LBB0_5:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #8]
	ldur	w9, [x29, #-12]
	subs	w8, w8, w9
	b.hs	.LBB0_10
	b	.LBB0_6
.LBB0_6:                                //   in Loop: Header=BB0_5 Depth=1
	ldr	w8, [sp, #8]
	mov	w9, w8
	adrp	x8, values
	add	x8, x8, :lo12:values
	ldr	x8, [x8, x9, lsl #3]
	subs	x8, x8, #1000
	b.ls	.LBB0_8
	b	.LBB0_7
.LBB0_7:                                //   in Loop: Header=BB0_5 Depth=1
	ldr	w8, [sp, #12]
	add	w8, w8, #1
	str	w8, [sp, #12]
	b	.LBB0_8
.LBB0_8:                                //   in Loop: Header=BB0_5 Depth=1
	b	.LBB0_9
.LBB0_9:                                //   in Loop: Header=BB0_5 Depth=1
	ldr	w8, [sp, #8]
	add	w8, w8, #1
	str	w8, [sp, #8]
	b	.LBB0_5
.LBB0_10:
	ldr	w0, [sp, #12]
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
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
.Lfunc_end2:
	.size	print, .Lfunc_end2-print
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
.Lfunc_end3:
	.size	sys3, .Lfunc_end3-sys3
                                        // -- End function
	.type	values,@object                  // @values
	.data
	.p2align	3, 0x0
values:
	.xword	5                               // 0x5
	.xword	-7                              // 0xfffffffffffffff9
	.xword	1099511627776                   // 0x10000000000
	.xword	123456789                       // 0x75bcd15
	.xword	-1                              // 0xffffffffffffffff
	.size	values, 40

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym print_num
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym values

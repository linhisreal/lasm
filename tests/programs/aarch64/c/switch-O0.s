# exit: 0
	.text
	.file	"switch.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	mov	w8, #8                          // =0x8
	stur	w8, [x29, #-4]
	str	xzr, [sp, #16]
	str	wzr, [sp, #12]
	b	.LBB0_1
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #12]
	ldur	w9, [x29, #-4]
	subs	w8, w8, w9
	b.ge	.LBB0_4
	b	.LBB0_2
.LBB0_2:                                //   in Loop: Header=BB0_1 Depth=1
	ldr	w0, [sp, #12]
	bl	pick
	ldr	x8, [sp, #16]
	add	x8, x8, w0, sxtw
	str	x8, [sp, #16]
	ldr	x0, [sp, #16]
	bl	print_num
	b	.LBB0_3
.LBB0_3:                                //   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #12]
	add	w8, w8, #1
	str	w8, [sp, #12]
	b	.LBB0_1
.LBB0_4:
	mov	w0, wzr
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.p2align	2                               // -- Begin function pick
	.type	pick,@function
pick:                                   // @pick
// %bb.0:
	sub	sp, sp, #16
	str	w0, [sp, #8]
	ldr	w8, [sp, #8]
	str	w8, [sp, #4]                    // 4-byte Folded Spill
	cbz	w8, .LBB1_7
	b	.LBB1_1
.LBB1_1:
	ldr	w8, [sp, #4]                    // 4-byte Folded Reload
	subs	w8, w8, #1
	b.eq	.LBB1_8
	b	.LBB1_2
.LBB1_2:
	ldr	w8, [sp, #4]                    // 4-byte Folded Reload
	subs	w8, w8, #2
	b.eq	.LBB1_9
	b	.LBB1_3
.LBB1_3:
	ldr	w8, [sp, #4]                    // 4-byte Folded Reload
	subs	w8, w8, #3
	b.eq	.LBB1_10
	b	.LBB1_4
.LBB1_4:
	ldr	w8, [sp, #4]                    // 4-byte Folded Reload
	subs	w8, w8, #4
	b.eq	.LBB1_11
	b	.LBB1_5
.LBB1_5:
	ldr	w8, [sp, #4]                    // 4-byte Folded Reload
	subs	w8, w8, #5
	b.eq	.LBB1_12
	b	.LBB1_6
.LBB1_6:
	ldr	w8, [sp, #4]                    // 4-byte Folded Reload
	subs	w8, w8, #6
	b.eq	.LBB1_13
	b	.LBB1_14
.LBB1_7:
	mov	w8, #11                         // =0xb
	str	w8, [sp, #12]
	b	.LBB1_15
.LBB1_8:
	mov	w8, #23                         // =0x17
	str	w8, [sp, #12]
	b	.LBB1_15
.LBB1_9:
	mov	w8, #37                         // =0x25
	str	w8, [sp, #12]
	b	.LBB1_15
.LBB1_10:
	mov	w8, #41                         // =0x29
	str	w8, [sp, #12]
	b	.LBB1_15
.LBB1_11:
	mov	w8, #59                         // =0x3b
	str	w8, [sp, #12]
	b	.LBB1_15
.LBB1_12:
	mov	w8, #67                         // =0x43
	str	w8, [sp, #12]
	b	.LBB1_15
.LBB1_13:
	mov	w8, #73                         // =0x49
	str	w8, [sp, #12]
	b	.LBB1_15
.LBB1_14:
	mov	w8, #-1                         // =0xffffffff
	str	w8, [sp, #12]
	b	.LBB1_15
.LBB1_15:
	ldr	w0, [sp, #12]
	add	sp, sp, #16
	ret
.Lfunc_end1:
	.size	pick, .Lfunc_end1-pick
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
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym pick
	.addrsig_sym print_num
	.addrsig_sym print
	.addrsig_sym sys3

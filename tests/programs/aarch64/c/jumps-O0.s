# exit: 0
	.text
	.file	"jumps.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	mov	w8, #80                         // =0x50
	stur	w8, [x29, #-4]
	mov	x8, #1                          // =0x1
	str	x8, [sp, #16]
	str	wzr, [sp, #12]
	b	.LBB0_1
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	ldr	w8, [sp, #12]
	ldur	w9, [x29, #-4]
	subs	w8, w8, w9
	b.ge	.LBB0_6
	b	.LBB0_2
.LBB0_2:                                //   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #12]
	mov	w10, #17                        // =0x11
	sdiv	w9, w8, w10
	mul	w9, w9, w10
	subs	w0, w8, w9
	ldr	x1, [sp, #16]
	bl	step
	str	x0, [sp, #16]
	ldr	w8, [sp, #12]
	mov	w10, #8                         // =0x8
	sdiv	w9, w8, w10
	mul	w9, w9, w10
	subs	w8, w8, w9
	subs	w8, w8, #7
	b.ne	.LBB0_4
	b	.LBB0_3
.LBB0_3:                                //   in Loop: Header=BB0_1 Depth=1
	ldr	x0, [sp, #16]
	bl	print_num
	b	.LBB0_4
.LBB0_4:                                //   in Loop: Header=BB0_1 Depth=1
	b	.LBB0_5
.LBB0_5:                                //   in Loop: Header=BB0_1 Depth=1
	ldr	w8, [sp, #12]
	add	w8, w8, #1
	str	w8, [sp, #12]
	b	.LBB0_1
.LBB0_6:
	mov	w0, wzr
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.p2align	2                               // -- Begin function step
	.type	step,@function
step:                                   // @step
// %bb.0:
	sub	sp, sp, #32
	str	w0, [sp, #20]
	str	x1, [sp, #8]
	ldr	w8, [sp, #20]
	subs	w8, w8, #0
	mov	w8, w8
                                        // kill: def $x8 killed $w8
	str	x8, [sp]                        // 8-byte Folded Spill
	subs	x8, x8, #15
	b.hi	.LBB1_18
// %bb.1:
	ldr	x11, [sp]                       // 8-byte Folded Reload
	adrp	x10, .LJTI1_0
	add	x10, x10, :lo12:.LJTI1_0
.Ltmp0:
	adr	x8, .Ltmp0
	ldrsw	x9, [x10, x11, lsl #2]
	add	x8, x8, x9
	br	x8
.LBB1_2:
	ldr	x8, [sp, #8]
	add	x8, x8, #7
	str	x8, [sp, #24]
	b	.LBB1_19
.LBB1_3:
	ldr	x8, [sp, #8]
	mov	x9, #3                          // =0x3
	mul	x8, x8, x9
	str	x8, [sp, #24]
	b	.LBB1_19
.LBB1_4:
	ldr	x8, [sp, #8]
	mov	x9, #85                         // =0x55
	eor	x8, x8, x9
	str	x8, [sp, #24]
	b	.LBB1_19
.LBB1_5:
	ldr	x8, [sp, #8]
	lsr	x8, x8, #1
	str	x8, [sp, #24]
	b	.LBB1_19
.LBB1_6:
	ldr	x8, [sp, #8]
	subs	x8, x8, #11
	str	x8, [sp, #24]
	b	.LBB1_19
.LBB1_7:
	ldr	x8, [sp, #8]
	lsl	x8, x8, #2
	str	x8, [sp, #24]
	b	.LBB1_19
.LBB1_8:
	ldr	x9, [sp, #8]
	mov	x8, #65535                      // =0xffff
	bic	x8, x8, x9
	str	x8, [sp, #24]
	b	.LBB1_19
.LBB1_9:
	ldr	x8, [sp, #8]
	mov	x10, #1000                      // =0x3e8
	udiv	x9, x8, x10
	mul	x9, x9, x10
	subs	x8, x8, x9
	str	x8, [sp, #24]
	b	.LBB1_19
.LBB1_10:
	ldr	x8, [sp, #8]
	ldr	x9, [sp, #8]
	add	x8, x8, x9, lsr #3
	str	x8, [sp, #24]
	b	.LBB1_19
.LBB1_11:
	ldr	x8, [sp, #8]
	orr	x8, x8, #0x100
	str	x8, [sp, #24]
	b	.LBB1_19
.LBB1_12:
	ldr	x8, [sp, #8]
	mov	x9, #5                          // =0x5
	mul	x8, x8, x9
	add	x8, x8, #1
	str	x8, [sp, #24]
	b	.LBB1_19
.LBB1_13:
	ldr	x8, [sp, #8]
	and	x8, x8, #0xfff
	str	x8, [sp, #24]
	b	.LBB1_19
.LBB1_14:
	ldr	x8, [sp, #8]
	add	x8, x8, #1234
	str	x8, [sp, #24]
	b	.LBB1_19
.LBB1_15:
	ldr	x8, [sp, #8]
	lsr	x8, x8, #2
	add	x8, x8, #99
	str	x8, [sp, #24]
	b	.LBB1_19
.LBB1_16:
	ldr	x8, [sp, #8]
	mov	x9, #7                          // =0x7
	mul	x8, x8, x9
	str	x8, [sp, #24]
	b	.LBB1_19
.LBB1_17:
	ldr	x8, [sp, #8]
	ldr	x9, [sp, #8]
	subs	x8, x8, x9, lsr #4
	str	x8, [sp, #24]
	b	.LBB1_19
.LBB1_18:
	ldr	x8, [sp, #8]
	str	x8, [sp, #24]
	b	.LBB1_19
.LBB1_19:
	ldr	x0, [sp, #24]
	add	sp, sp, #32
	ret
.Lfunc_end1:
	.size	step, .Lfunc_end1-step
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.LJTI1_0:
	.word	.LBB1_2-.Ltmp0
	.word	.LBB1_3-.Ltmp0
	.word	.LBB1_4-.Ltmp0
	.word	.LBB1_5-.Ltmp0
	.word	.LBB1_6-.Ltmp0
	.word	.LBB1_7-.Ltmp0
	.word	.LBB1_8-.Ltmp0
	.word	.LBB1_9-.Ltmp0
	.word	.LBB1_10-.Ltmp0
	.word	.LBB1_11-.Ltmp0
	.word	.LBB1_12-.Ltmp0
	.word	.LBB1_13-.Ltmp0
	.word	.LBB1_14-.Ltmp0
	.word	.LBB1_15-.Ltmp0
	.word	.LBB1_16-.Ltmp0
	.word	.LBB1_17-.Ltmp0
                                        // -- End function
	.text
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
	.addrsig_sym step
	.addrsig_sym print_num
	.addrsig_sym print
	.addrsig_sym sys3

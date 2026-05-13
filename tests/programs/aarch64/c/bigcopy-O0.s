# exit: 0
	.text
	.file	"bigcopy.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	str	x28, [sp, #16]                  // 8-byte Folded Spill
	mov	x29, sp
	sub	sp, sp, #1008
	add	x0, sp, #688
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	x2, #320                        // =0x140
	str	x2, [sp, #32]                   // 8-byte Folded Spill
	adrp	x1, g
	add	x1, x1, :lo12:g
	str	x1, [sp, #24]                   // 8-byte Folded Spill
	bl	memcpy
	ldr	x1, [sp, #8]                    // 8-byte Folded Reload
	ldr	x2, [sp, #32]                   // 8-byte Folded Reload
	mov	x8, #7                          // =0x7
	str	x8, [sp, #1000]
	add	x0, sp, #368
	str	x0, [sp, #16]                   // 8-byte Folded Spill
	bl	memcpy
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	bl	ends
	bl	print_num
	ldr	x1, [sp, #24]                   // 8-byte Folded Reload
	ldr	x2, [sp, #32]                   // 8-byte Folded Reload
	add	x0, sp, #48
	str	x0, [sp, #40]                   // 8-byte Folded Spill
	bl	memcpy
	ldr	x0, [sp, #40]                   // 8-byte Folded Reload
	bl	ends
	bl	print_num
	mov	w0, wzr
	add	sp, sp, #1008
	ldr	x28, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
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
	.p2align	2                               // -- Begin function ends
	.type	ends,@function
ends:                                   // @ends
// %bb.0:
	sub	sp, sp, #16
	mov	x8, x0
	str	x8, [sp, #8]
	ldr	x8, [x0]
	mov	x9, #100                        // =0x64
	mul	x8, x8, x9
	ldr	x9, [x0, #152]
	mov	x10, #10                        // =0xa
	mul	x9, x9, x10
	add	x8, x8, x9
	ldr	x9, [x0, #312]
	add	x0, x8, x9
	add	sp, sp, #16
	ret
.Lfunc_end2:
	.size	ends, .Lfunc_end2-ends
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
	.type	g,@object                       // @g
	.data
	.p2align	3, 0x0
g:
	.xword	3                               // 0x3
	.xword	1                               // 0x1
	.xword	4                               // 0x4
	.xword	1                               // 0x1
	.xword	5                               // 0x5
	.xword	9                               // 0x9
	.xword	2                               // 0x2
	.xword	6                               // 0x6
	.xword	5                               // 0x5
	.xword	3                               // 0x3
	.xword	5                               // 0x5
	.xword	8                               // 0x8
	.xword	9                               // 0x9
	.xword	7                               // 0x7
	.xword	9                               // 0x9
	.xword	3                               // 0x3
	.xword	2                               // 0x2
	.xword	3                               // 0x3
	.xword	8                               // 0x8
	.xword	4                               // 0x4
	.zero	160
	.size	g, 320

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym print_num
	.addrsig_sym ends
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym g

# exit: 0
	.text
	.file	"structs.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #160
	stp	x29, x30, [sp, #144]            // 16-byte Folded Spill
	add	x29, sp, #144
	sub	x0, x29, #48
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	x2, #48                         // =0x30
	str	x2, [sp]                        // 8-byte Folded Spill
	adrp	x8, shapes
	add	x8, x8, :lo12:shapes
	add	x1, x8, #48
	bl	memcpy
	ldur	x0, [x29, #-48]
	ldur	x1, [x29, #-40]
	bl	swap
	ldr	x8, [sp]                        // 8-byte Folded Reload
	mov	x9, x1
	ldr	x1, [sp, #8]                    // 8-byte Folded Reload
	stur	x0, [x29, #-64]
	stur	x9, [x29, #-56]
	ldur	q0, [x29, #-64]
	stur	q0, [x29, #-48]
	str	x8, [sp, #72]
	ldr	x2, [sp, #72]
	add	x0, sp, #24
	str	x0, [sp, #16]                   // 8-byte Folded Spill
	bl	copy
	ldr	x8, [sp, #24]
	mov	x9, #1000                       // =0x3e8
	mul	x8, x8, x9
	ldr	x9, [sp, #32]
	mov	x10, #100                       // =0x64
	mul	x9, x9, x10
	add	x8, x8, x9
	ldr	x9, [sp, #40]
	mov	x10, #10                        // =0xa
	mul	x9, x9, x10
	add	x8, x8, x9
	ldr	x9, [sp, #48]
	add	x0, x8, x9
	bl	print_num
	ldr	x8, [sp, #16]                   // 8-byte Folded Reload
	add	x0, x8, #32
	mov	x1, #6                          // =0x6
	bl	print
	adrp	x0, .L.str
	add	x0, x0, :lo12:.L.str
	mov	x1, #1                          // =0x1
	bl	print
	mov	w0, wzr
	ldp	x29, x30, [sp, #144]            // 16-byte Folded Reload
	add	sp, sp, #160
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.p2align	2                               // -- Begin function swap
	.type	swap,@function
swap:                                   // @swap
// %bb.0:
	sub	sp, sp, #32
	str	x0, [sp]
	str	x1, [sp, #8]
	ldr	x8, [sp, #8]
	str	x8, [sp, #16]
	ldr	x8, [sp]
	str	x8, [sp, #24]
	ldr	x0, [sp, #16]
	ldr	x1, [sp, #24]
	add	sp, sp, #32
	ret
.Lfunc_end1:
	.size	swap, .Lfunc_end1-swap
                                        // -- End function
	.p2align	2                               // -- Begin function copy
	.type	copy,@function
copy:                                   // @copy
// %bb.0:
	sub	sp, sp, #48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	stur	x0, [x29, #-8]
	str	x1, [sp, #16]
	str	x2, [sp, #8]
	ldur	x0, [x29, #-8]
	ldr	x1, [sp, #16]
	ldr	x2, [sp, #8]
	bl	memcpy
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	ret
.Lfunc_end2:
	.size	copy, .Lfunc_end2-copy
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
	b	.LBB3_1
.LBB3_1:                                // =>This Inner Loop Header: Depth=1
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
	b	.LBB3_2
.LBB3_2:                                //   in Loop: Header=BB3_1 Depth=1
	ldur	x8, [x29, #-8]
	cbnz	x8, .LBB3_1
	b	.LBB3_3
.LBB3_3:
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
.Lfunc_end3:
	.size	print_num, .Lfunc_end3-print_num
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
	.type	shapes,@object                  // @shapes
	.data
	.p2align	3, 0x0
shapes:
	.xword	1                               // 0x1
	.xword	2                               // 0x2
	.xword	3                               // 0x3
	.xword	4                               // 0x4
	.asciz	"first\000\000\000\000\000\000\000\000\000\000"
	.xword	5                               // 0x5
	.xword	6                               // 0x6
	.xword	7                               // 0x7
	.xword	8                               // 0x8
	.asciz	"second\000\000\000\000\000\000\000\000\000"
	.size	shapes, 96

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"\n"
	.size	.L.str, 2

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym swap
	.addrsig_sym copy
	.addrsig_sym print_num
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym shapes

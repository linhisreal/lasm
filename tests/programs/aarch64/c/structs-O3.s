# exit: 0
	.text
	.file	"structs.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #160
	adrp	x8, shapes+48
	add	x8, x8, :lo12:shapes+48
	mov	w0, #5                          // =0x5
	ldp	q0, q1, [x8]
	ldr	q2, [x8, #32]
	mov	w1, #6                          // =0x6
	stp	x29, x30, [sp, #144]            // 16-byte Folded Spill
	add	x29, sp, #144
	str	q2, [sp, #96]
	stp	q0, q1, [sp, #64]
	bl	swap
	mov	w8, #48                         // =0x30
	stp	x0, x1, [sp, #64]
	add	x0, sp, #8
	str	x8, [sp, #56]
	add	x1, sp, #64
	ldr	x2, [sp, #56]
	bl	copy
	ldp	x8, x10, [sp, #8]
	mov	w9, #1000                       // =0x3e8
	sub	x13, x29, #24
	mul	x8, x8, x9
	mov	w9, #100                        // =0x64
	madd	x8, x10, x9, x8
	ldp	x10, x11, [sp, #24]
	mov	w9, #10                         // =0xa
	sturb	w9, [x29, #-1]
	madd	x12, x10, x9, x8
	mov	x10, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	add	x14, x12, x11
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	x11, #4294967296                // =0x100000000
	movk	x12, #52429
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	umulh	x15, x14, x12
	cmp	x14, #9
	add	x11, x11, x10
	lsr	x15, x15, #3
	msub	w16, w15, w9, w14
	orr	w14, w16, #0x30
	strb	w14, [x13, x8]
	sub	x8, x8, #1
	mov	x14, x15
	b.hi	.LBB0_1
// %bb.2:
	sub	x9, x29, #24
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x9, x8
	add	x10, sp, #8
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w0, #1                          // =0x1
	add	x1, x10, #32
	mov	w8, #64                         // =0x40
	mov	w2, #6                          // =0x6
	//APP
	svc	#0
	//NO_APP
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	mov	w0, #1                          // =0x1
	mov	w8, #64                         // =0x40
	mov	w2, #1                          // =0x1
	//APP
	svc	#0
	//NO_APP
	ldp	x29, x30, [sp, #144]            // 16-byte Folded Reload
	mov	w0, wzr
	add	sp, sp, #160
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.p2align	2                               // -- Begin function swap
	.type	swap,@function
swap:                                   // @swap
// %bb.0:
	mov	x8, x0
	mov	x0, x1
	mov	x1, x8
	ret
.Lfunc_end1:
	.size	swap, .Lfunc_end1-swap
                                        // -- End function
	.p2align	2                               // -- Begin function copy
	.type	copy,@function
copy:                                   // @copy
// %bb.0:
	b	memcpy
.Lfunc_end2:
	.size	copy, .Lfunc_end2-copy
                                        // -- End function
	.type	shapes,@object                  // @shapes
	.section	.rodata,"a",@progbits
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

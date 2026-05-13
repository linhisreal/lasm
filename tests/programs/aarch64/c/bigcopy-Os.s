# exit: 0
	.text
	.file	"bigcopy.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #352
	adrp	x1, g
	add	x1, x1, :lo12:g
	mov	x0, sp
	mov	w2, #312                        // =0x138
	stp	x29, x30, [sp, #320]            // 16-byte Folded Spill
	add	x29, sp, #320
	stp	x28, x19, [sp, #336]            // 16-byte Folded Spill
	mov	x19, sp
	bl	memcpy
	mov	w8, #7                          // =0x7
	mov	x0, sp
	str	x8, [sp, #312]
	bl	ends
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w8, #10                         // =0xa
	mov	x10, #4294967296                // =0x100000000
	mov	w9, #22                         // =0x16
	movk	x12, #52429
	mov	x11, #4294967296                // =0x100000000
	strb	w8, [sp, #23]
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	umulh	x13, x0, x12
	cmp	x0, #9
	add	x11, x11, x10
	lsr	x13, x13, #3
	msub	w14, w13, w8, w0
	mov	x0, x13
	orr	w14, w14, #0x30
	strb	w14, [x19, x9]
	sub	x9, x9, #1
	b.hi	.LBB0_1
// %bb.2:
	mov	x19, sp
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x19, x9
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	adrp	x0, g
	add	x0, x0, :lo12:g
	bl	ends
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w8, #10                         // =0xa
	mov	x10, #4294967296                // =0x100000000
	mov	w9, #22                         // =0x16
	movk	x12, #52429
	mov	x11, #4294967296                // =0x100000000
	strb	w8, [sp, #23]
.LBB0_3:                                // =>This Inner Loop Header: Depth=1
	umulh	x13, x0, x12
	cmp	x0, #9
	add	x11, x11, x10
	lsr	x13, x13, #3
	msub	w14, w13, w8, w0
	mov	x0, x13
	orr	w14, w14, #0x30
	strb	w14, [x19, x9]
	sub	x9, x9, #1
	b.hi	.LBB0_3
// %bb.4:
	mov	x8, sp
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x8, x9
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldp	x28, x19, [sp, #336]            // 16-byte Folded Reload
	mov	w0, wzr
	ldp	x29, x30, [sp, #320]            // 16-byte Folded Reload
	add	sp, sp, #352
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.p2align	2                               // -- Begin function ends
	.type	ends,@function
ends:                                   // @ends
// %bb.0:
	ldr	x8, [x0]
	mov	w9, #100                        // =0x64
	mov	w10, #10                        // =0xa
	mul	x8, x8, x9
	ldr	x9, [x0, #152]
	madd	x8, x9, x10, x8
	ldr	x9, [x0, #312]
	add	x0, x8, x9
	ret
.Lfunc_end1:
	.size	ends, .Lfunc_end1-ends
                                        // -- End function
	.type	g,@object                       // @g
	.section	.rodata,"a",@progbits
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

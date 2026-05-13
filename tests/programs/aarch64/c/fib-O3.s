# exit: 0
	.text
	.file	"fib.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #48
	mov	w0, #20                         // =0x14
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	bl	fib
	mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w9, #10                         // =0xa
	mov	x10, #4294967296                // =0x100000000
	mov	w8, #22                         // =0x16
	movk	x12, #52429
	add	x13, sp, #8
	mov	x11, #4294967296                // =0x100000000
	strb	w9, [sp, #31]
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	umulh	x14, x0, x12
	cmp	x0, #9
	add	x11, x11, x10
	lsr	x14, x14, #3
	msub	w15, w14, w9, w0
	mov	x0, x14
	orr	w15, w15, #0x30
	strb	w15, [x13, x8]
	sub	x8, x8, #1
	b.hi	.LBB0_1
// %bb.2:
	add	x9, sp, #8
	mov	w0, #1                          // =0x1
	asr	x2, x11, #32
	add	x8, x9, x8
	add	x1, x8, #1
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	mov	w0, wzr
	add	sp, sp, #48
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.p2align	2                               // -- Begin function fib
	.type	fib,@function
fib:                                    // @fib
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	cmp	x0, #2
	stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
	mov	x29, sp
	b.ge	.LBB1_2
// %bb.1:
	add	x0, x0, xzr
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	ret
.LBB1_2:
	mov	x19, xzr
	mov	x20, x0
.LBB1_3:                                // =>This Inner Loop Header: Depth=1
	sub	x0, x20, #1
	bl	fib
	mov	x8, x0
	sub	x0, x20, #2
	cmp	x20, #3
	add	x19, x8, x19
	mov	x20, x0
	b.hi	.LBB1_3
// %bb.4:
	add	x0, x0, x19
	ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	ret
.Lfunc_end1:
	.size	fib, .Lfunc_end1-fib
                                        // -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

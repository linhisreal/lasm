# exit: 4
	.text
	.file	"sum.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #32
	mov	x11, #52498                     // =0xcd12
	mov	x10, #-3689348814741910324      // =0xcccccccccccccccc
	mov	w8, #10                         // =0xa
	movk	x11, #1883, lsl #16
	mov	w9, #22                         // =0x16
	movk	x10, #52429
	movk	x11, #256, lsl #32
	add	x12, sp, #8
	strb	w8, [sp, #31]
.LBB0_1:                                // =>This Inner Loop Header: Depth=1
	umulh	x13, x11, x10
	cmp	x11, #9
	lsr	x13, x13, #3
	msub	w14, w13, w8, w11
	orr	w11, w14, #0x30
	strb	w11, [x12, x9]
	sub	x9, x9, #1
	mov	x11, x13
	b.hi	.LBB0_1
// %bb.2:
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	mov	w2, #14                         // =0xe
	add	x1, x8, #10
	mov	w8, #64                         // =0x40
	//APP
	svc	#0
	//NO_APP
	mov	w0, #4                          // =0x4
	add	sp, sp, #32
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

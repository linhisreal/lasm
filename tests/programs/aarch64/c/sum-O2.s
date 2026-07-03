# exit: 4
	.text
	.file	"sum.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #32
	mov	x10, #12337                     // =0x3031
	mov	w9, #13368                      // =0x3438
	mov	w8, #2610                       // =0xa32
	movk	x10, #14649, lsl #16
	movk	w9, #13877, lsl #16
	strh	w8, [sp, #30]
	movk	x10, #13110, lsl #32
	add	x8, sp, #8
	stur	w9, [sp, #26]
	movk	x10, #12341, lsl #48
	mov	w0, #1                          // =0x1
	add	x1, x8, #10
	stur	x10, [sp, #18]
	mov	w8, #64                         // =0x40
	mov	w2, #14                         // =0xe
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

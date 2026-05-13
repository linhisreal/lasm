# exit: 0
	.text
	.file	"hello.c"
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	mov	w0, #1                          // =0x1
	adrp	x1, .L.str
	add	x1, x1, :lo12:.L.str
	mov	w8, #64                         // =0x40
	mov	w2, #13                         // =0xd
	//APP
	svc	#0
	//NO_APP
	mov	w0, wzr
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"hello from C\n"
	.size	.L.str, 14

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

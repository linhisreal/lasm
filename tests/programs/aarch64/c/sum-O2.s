# exit: 4
	.text
	.file	"sum.c"
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0                          // -- Begin function main
.LCPI0_0:
	.byte	56                              // 0x38
	.byte	52                              // 0x34
	.byte	53                              // 0x35
	.byte	54                              // 0x36
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_1:
	.byte	49                              // 0x31
	.byte	48                              // 0x30
	.byte	57                              // 0x39
	.byte	57                              // 0x39
	.byte	54                              // 0x36
	.byte	51                              // 0x33
	.byte	53                              // 0x35
	.byte	48                              // 0x30
	.text
	.globl	main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	sub	sp, sp, #32
	adrp	x8, .LCPI0_0
	adrp	x10, .LCPI0_1
	mov	w9, #2610                       // =0xa32
	ldr	d0, [x8, :lo12:.LCPI0_0]
	ldr	d1, [x10, :lo12:.LCPI0_1]
	strh	w9, [sp, #30]
	add	x8, sp, #8
	mov	w0, #1                          // =0x1
	mov	w2, #14                         // =0xe
	stur	s0, [sp, #26]
	add	x1, x8, #10
	mov	w8, #64                         // =0x40
	stur	d1, [sp, #18]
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

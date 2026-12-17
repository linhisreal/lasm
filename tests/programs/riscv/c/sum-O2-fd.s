# exit: 4
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"sum.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -32
	li	a0, 10
	sb	a0, 31(sp)
	li	a0, 54
	sb	a0, 30(sp)
	li	a1, 56
	sb	a1, 29(sp)
	li	a1, 55
	sb	a1, 28(sp)
	sb	a0, 27(sp)
	li	a0, 53
	sb	a0, 26(sp)
	li	a0, 52
	sb	a0, 25(sp)
	li	a0, 51
	sb	a0, 24(sp)
	li	a0, 50
	sb	a0, 23(sp)
	addi	a1, sp, 22
	li	a0, 49
	sb	a0, 22(sp)
	li	a2, 10
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 4
	addi	sp, sp, 32
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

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
	li	t3, 0
	li	a0, 10
	sb	a0, 31(sp)
	li	t0, -23
	addi	a1, sp, 30
	lui	a2, 30141
	addi	a5, a2, -750
	lui	a4, 838861
	addi	a7, a4, -819
	addi	a6, a4, -820
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	srli	a2, a5, 1
	slli	a4, t3, 31
	or	a2, a2, a4
	srli	t1, t3, 1
	add	a4, a2, t1
	sltu	a0, a4, a2
	add	a0, a0, a4
	mulhu	a4, a0, a7
	srli	t2, a4, 2
	andi	a4, a4, -4
	add	a4, a4, t2
	sub	a0, a0, a4
	sub	a4, a2, a0
	mul	t2, a4, a6
	mulhu	a3, a4, a7
	add	a3, a3, t2
	sltu	a0, a2, a0
	sub	a0, t1, a0
	mul	a0, a0, a7
	seqz	a2, t3
	add	t3, a3, a0
	slli	a0, a4, 1
	sub	a0, a5, a0
	sltiu	a3, a5, 10
	mul	a5, a4, a7
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a3
	addi	t0, t0, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_1
# %bb.2:
	addi	a2, t0, 24
	addi	a0, sp, 8
	sub	a1, a0, t0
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

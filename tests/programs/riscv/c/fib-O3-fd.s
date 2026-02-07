# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"fib.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	li	a0, 20
	call	fib
	srai	t3, a0, 31
	li	a1, 10
	sb	a1, 27(sp)
	li	t0, -23
	addi	a2, sp, 26
	lui	a4, 838861
	addi	a7, a4, -819
	addi	a6, a4, -820
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	srli	a4, a0, 1
	slli	a5, t3, 31
	or	a4, a4, a5
	srli	t1, t3, 1
	add	a5, a4, t1
	sltu	a1, a5, a4
	add	a1, a1, a5
	mulhu	a5, a1, a7
	srli	t2, a5, 2
	andi	a5, a5, -4
	add	a5, a5, t2
	sub	a1, a1, a5
	sub	a5, a4, a1
	mul	t2, a5, a6
	mulhu	a3, a5, a7
	add	a3, a3, t2
	sltu	a1, a4, a1
	sub	a1, t1, a1
	mul	a1, a1, a7
	seqz	a4, t3
	add	t3, a3, a1
	slli	a1, a5, 1
	sub	a1, a0, a1
	sltiu	a0, a0, 10
	mul	a3, a5, a7
	ori	a1, a1, 48
	sb	a1, 0(a2)
	and	a4, a4, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a3
	beqz	a4, .LBB0_1
# %bb.2:
	addi	a2, t0, 24
	addi	a0, sp, 4
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function fib
	.type	fib,@function
fib:                                    # @fib
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	sw	s2, 0(sp)                       # 4-byte Folded Spill
	li	s0, 0
	li	a1, 2
	blt	a0, a1, .LBB1_3
# %bb.1:
	li	s2, 3
.LBB1_2:                                # =>This Inner Loop Header: Depth=1
	mv	s1, a0
	addi	a0, a0, -1
	call	fib
	mv	a1, a0
	addi	a0, s1, -2
	add	s0, s0, a1
	bltu	s2, s1, .LBB1_2
.LBB1_3:
	add	a0, a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end1:
	.size	fib, .Lfunc_end1-fib
                                        # -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

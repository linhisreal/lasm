# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"bigcopy.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -176
	sw	ra, 172(sp)                     # 4-byte Folded Spill
	lui	a0, %hi(g)
	addi	a1, a0, %lo(g)
	addi	a0, sp, 12
	li	a2, 156
	call	memcpy
	li	a0, 7
	sw	a0, 168(sp)
	addi	a0, sp, 12
	call	ends
	srai	t3, a0, 31
	li	a1, 10
	sb	a1, 35(sp)
	li	t0, -23
	addi	a2, sp, 34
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
	addi	a0, sp, 12
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(g)
	addi	a0, a0, %lo(g)
	call	ends
	srai	t3, a0, 31
	li	a1, 10
	sb	a1, 35(sp)
	li	t0, -23
	addi	a2, sp, 34
	lui	a4, 838861
	addi	a7, a4, -819
	addi	a6, a4, -820
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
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
	beqz	a4, .LBB0_3
# %bb.4:
	addi	a2, t0, 24
	addi	a0, sp, 12
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	lw	ra, 172(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 176
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function ends
	.type	ends,@function
ends:                                   # @ends
# %bb.0:
	lw	a1, 0(a0)
	li	a2, 100
	lw	a3, 76(a0)
	mul	a1, a1, a2
	lw	a0, 156(a0)
	li	a2, 10
	mul	a2, a3, a2
	add	a1, a1, a2
	add	a0, a0, a1
	ret
.Lfunc_end1:
	.size	ends, .Lfunc_end1-ends
                                        # -- End function
	.type	g,@object                       # @g
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
g:
	.word	3                               # 0x3
	.word	1                               # 0x1
	.word	4                               # 0x4
	.word	1                               # 0x1
	.word	5                               # 0x5
	.word	9                               # 0x9
	.word	2                               # 0x2
	.word	6                               # 0x6
	.word	5                               # 0x5
	.word	3                               # 0x3
	.word	5                               # 0x5
	.word	8                               # 0x8
	.word	9                               # 0x9
	.word	7                               # 0x7
	.word	9                               # 0x9
	.word	3                               # 0x3
	.word	2                               # 0x2
	.word	3                               # 0x3
	.word	8                               # 0x8
	.word	4                               # 0x4
	.zero	80
	.size	g, 160

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

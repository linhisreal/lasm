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
	addi	sp, sp, -192
	sw	ra, 188(sp)                     # 4-byte Folded Spill
	sw	s0, 184(sp)                     # 4-byte Folded Spill
	sw	s1, 180(sp)                     # 4-byte Folded Spill
	sw	s2, 176(sp)                     # 4-byte Folded Spill
	sw	s3, 172(sp)                     # 4-byte Folded Spill
	sw	s4, 168(sp)                     # 4-byte Folded Spill
	lui	a0, %hi(g)
	addi	a1, a0, %lo(g)
	addi	a0, sp, 8
	li	a2, 156
	call	memcpy
	li	a0, 7
	sw	a0, 164(sp)
	addi	a0, sp, 8
	call	ends
	mv	s0, a0
	srai	s2, a0, 31
	li	s3, 10
	sb	s3, 31(sp)
	li	s4, -23
	addi	s1, sp, 30
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s3
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s4, s4, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB0_1
# %bb.2:
	addi	a2, s4, 24
	addi	a0, sp, 8
	sub	a1, a0, s4
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(g)
	addi	a0, a0, %lo(g)
	call	ends
	mv	s0, a0
	srai	s2, a0, 31
	li	s3, 10
	sb	s3, 31(sp)
	li	s4, -23
	addi	s1, sp, 30
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s3
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s4, s4, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB0_3
# %bb.4:
	addi	a2, s4, 24
	addi	a0, sp, 8
	sub	a1, a0, s4
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	lw	ra, 188(sp)                     # 4-byte Folded Reload
	lw	s0, 184(sp)                     # 4-byte Folded Reload
	lw	s1, 180(sp)                     # 4-byte Folded Reload
	lw	s2, 176(sp)                     # 4-byte Folded Reload
	lw	s3, 172(sp)                     # 4-byte Folded Reload
	lw	s4, 168(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 192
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

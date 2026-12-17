# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"structs.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -128
	sw	ra, 124(sp)                     # 4-byte Folded Spill
	sw	s0, 120(sp)                     # 4-byte Folded Spill
	sw	s1, 116(sp)                     # 4-byte Folded Spill
	sw	s2, 112(sp)                     # 4-byte Folded Spill
	sw	s3, 108(sp)                     # 4-byte Folded Spill
	sw	s4, 104(sp)                     # 4-byte Folded Spill
	lui	a0, %hi(shapes+32)
	addi	a1, a0, %lo(shapes+32)
	addi	a0, sp, 48
	li	a2, 32
	li	s0, 32
	call	memcpy
	li	a0, 5
	li	a1, 6
	call	swap
	sw	a0, 48(sp)
	sw	a1, 52(sp)
	sw	s0, 44(sp)
	lw	a2, 44(sp)
	addi	a0, sp, 12
	addi	a1, sp, 48
	call	copy
	lw	a0, 12(sp)
	lw	a1, 16(sp)
	li	a2, 1000
	mul	a0, a0, a2
	li	a2, 100
	mul	a1, a1, a2
	lw	a2, 20(sp)
	lw	a3, 24(sp)
	add	a0, a0, a1
	li	s2, 10
	mul	a1, a2, s2
	add	a1, a1, a3
	add	s0, a0, a1
	srai	s4, s0, 31
	sb	s2, 103(sp)
	li	s3, -23
	addi	s1, sp, 102
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s4
	li	a3, 0
	call	__udivdi3
	seqz	a2, s4
	mul	a3, a0, s2
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s3, s3, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s4, a1
	beqz	a2, .LBB0_1
# %bb.2:
	addi	a2, s3, 24
	addi	a0, sp, 80
	sub	a1, a0, s3
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	addi	a1, sp, 28
	li	a2, 6
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(.L.str)
	addi	a1, a0, %lo(.L.str)
	li	a2, 1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	lw	ra, 124(sp)                     # 4-byte Folded Reload
	lw	s0, 120(sp)                     # 4-byte Folded Reload
	lw	s1, 116(sp)                     # 4-byte Folded Reload
	lw	s2, 112(sp)                     # 4-byte Folded Reload
	lw	s3, 108(sp)                     # 4-byte Folded Reload
	lw	s4, 104(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 128
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function swap
	.type	swap,@function
swap:                                   # @swap
# %bb.0:
	mv	a2, a0
	mv	a0, a1
	mv	a1, a2
	ret
.Lfunc_end1:
	.size	swap, .Lfunc_end1-swap
                                        # -- End function
	.p2align	1                               # -- Begin function copy
	.type	copy,@function
copy:                                   # @copy
# %bb.0:
	tail	memcpy
.Lfunc_end2:
	.size	copy, .Lfunc_end2-copy
                                        # -- End function
	.type	shapes,@object                  # @shapes
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
shapes:
	.word	1                               # 0x1
	.word	2                               # 0x2
	.word	3                               # 0x3
	.word	4                               # 0x4
	.asciz	"first\000\000\000\000\000\000\000\000\000\000"
	.word	5                               # 0x5
	.word	6                               # 0x6
	.word	7                               # 0x7
	.word	8                               # 0x8
	.asciz	"second\000\000\000\000\000\000\000\000\000"
	.size	shapes, 64

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"\n"
	.size	.L.str, 2

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

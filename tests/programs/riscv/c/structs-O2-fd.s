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
	addi	sp, sp, -96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	zero, 64(sp)
	sw	zero, 60(sp)
	li	a0, 8
	sw	a0, 48(sp)
	li	a0, 7
	sw	a0, 44(sp)
	li	a0, 6
	sw	a0, 40(sp)
	li	a0, 5
	sw	a0, 36(sp)
	lui	a0, 6
	addi	a0, a0, 1134
	sw	a0, 56(sp)
	lui	a0, 456246
	addi	a0, a0, 1395
	sw	a0, 52(sp)
	li	a0, 5
	li	a1, 6
	call	swap
	sw	a0, 36(sp)
	sw	a1, 40(sp)
	li	a0, 32
	sw	a0, 32(sp)
	lw	a2, 32(sp)
	mv	a0, sp
	addi	a1, sp, 36
	call	copy
	lw	a0, 0(sp)
	lw	a1, 4(sp)
	li	a2, 1000
	mul	a0, a0, a2
	li	a2, 100
	mul	a1, a1, a2
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	add	a0, a0, a1
	li	a1, 10
	mul	a2, a2, a1
	add	a2, a2, a3
	add	t3, a0, a2
	srai	a4, t3, 31
	sb	a1, 91(sp)
	li	a7, -23
	addi	a1, sp, 90
	lui	a3, 838861
	addi	t0, a3, -819
	addi	a6, a3, -820
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	srli	a3, t3, 1
	slli	a5, a4, 31
	or	a3, a3, a5
	srli	t1, a4, 1
	add	a5, a3, t1
	sltu	a2, a5, a3
	add	a2, a2, a5
	mulhu	a5, a2, t0
	srli	t2, a5, 2
	andi	a5, a5, -4
	add	a5, a5, t2
	sub	a2, a2, a5
	sub	a5, a3, a2
	mul	t2, a5, a6
	mulhu	a0, a5, t0
	add	a0, a0, t2
	sltu	a2, a3, a2
	sub	a2, t1, a2
	mul	a2, a2, t0
	seqz	a3, a4
	add	a4, a0, a2
	slli	a0, a5, 1
	sub	a0, t3, a0
	sltiu	a2, t3, 10
	mul	t3, a5, t0
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a2, a2, a3
	addi	a7, a7, 1
	addi	a1, a1, -1
	beqz	a2, .LBB0_1
# %bb.2:
	addi	a2, a7, 24
	addi	a0, sp, 68
	sub	a1, a0, a7
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	addi	a1, sp, 16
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
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 96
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

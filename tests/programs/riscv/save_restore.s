# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"sr.c"
	.globl	f                               # -- Begin function f
	.p2align	1
	.type	f,@function
f:                                      # @f
# %bb.0:
	call	t0, __riscv_save_12
	addi	sp, sp, -16
	mv	s4, a6
	mv	s5, a2
	mv	s7, a1
	mv	s0, a0
	li	s1, 0
	li	s3, 0
	sw	a5, 12(sp)                      # 4-byte Folded Spill
	addi	a5, a5, 1
	add	a0, a5, a4
	mul	a0, a3, a0
	sub	s10, a0, a2
	addi	s10, s10, 1
	sw	a5, 8(sp)                       # 4-byte Folded Spill
	mul	s2, a3, a5
	not	s11, s2
	mv	s8, a3
	mul	a0, a4, a3
	sub	s9, a2, a0
	addi	s2, s2, 1
	lui	a0, %hi(.L.str)
	addi	s6, a0, %lo(.L.str)
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	add	a1, s0, s1
	mv	a0, s6
	call	printf
	mul	a0, s0, s7
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	mul	a1, s4, a1
	add	a2, s3, a0
	add	a0, a2, a1
	add	s3, s9, a0
	add	s0, s0, s7
	xor	s7, s7, s5
	add	s5, s5, s8
	addi	s1, s1, 1
	add	s10, s10, s11
	lw	a1, 8(sp)                       # 4-byte Folded Reload
	mul	a1, a1, s4
	add	a1, a1, s9
	add	s9, s9, s2
	add	s4, a1, a2
	li	a1, 3
	bne	s1, a1, .LBB0_1
# %bb.2:
	sub	a0, a0, s10
	addi	sp, sp, 16
	tail	__riscv_restore_12
.Lfunc_end0:
	.size	f, .Lfunc_end0-f
                                        # -- End function
	.globl	k                               # -- Begin function k
	.p2align	1
	.type	k,@function
k:                                      # @k
# %bb.0:
	call	t0, __riscv_save_3
	li	s0, 0
	li	a1, 2
	blt	a0, a1, .LBB1_3
# %bb.1:
	li	s2, 3
.LBB1_2:                                # =>This Inner Loop Header: Depth=1
	mv	s1, a0
	addi	a0, a0, -1
	call	k
	mv	a1, a0
	addi	a0, s1, -2
	add	s0, s0, a1
	bltu	s2, s1, .LBB1_2
.LBB1_3:
	add	a0, a0, s0
	tail	__riscv_restore_3
.Lfunc_end1:
	.size	k, .Lfunc_end1-k
                                        # -- End function
	.globl	m                               # -- Begin function m
	.p2align	1
	.type	m,@function
m:                                      # @m
# %bb.0:
	call	t0, __riscv_save_3
	mv	s0, a2
	mv	s2, a1
	mv	s1, a0
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	mv	a2, s1
	mv	a3, a1
	call	printf
	srai	a0, s0, 31
	mul	a1, s0, s2
	mulhu	a2, s0, s1
	add	a1, a1, a2
	mul	a0, a0, s1
	add	s2, a1, a0
	mul	s1, s0, s1
	mv	a0, s0
	call	k
	srai	a1, a0, 31
	add	a0, a0, s1
	sltu	a2, a0, s1
	add	a1, a1, s2
	add	a1, a1, a2
	tail	__riscv_restore_3
.Lfunc_end2:
	.size	m, .Lfunc_end2-m
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	call	t0, __riscv_save_1
	li	a0, 1
	li	a1, 2
	li	a2, 3
	li	a3, 4
	li	a4, 5
	li	a5, 6
	li	a6, 7
	call	f
	mv	a1, a0
	lui	a0, %hi(.L.str)
	addi	s0, a0, %lo(.L.str)
	mv	a0, s0
	call	printf
	li	a0, 12
	call	k
	mv	a1, a0
	mv	a0, s0
	call	printf
	li	a1, 2
	li	a2, 5
	li	a0, 0
	call	m
	mv	a2, a0
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	mv	a3, a1
	call	printf
	li	a0, 0
	tail	__riscv_restore_1
.Lfunc_end3:
	.size	main, .Lfunc_end3-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d\n"
	.size	.L.str, 4

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"%lld\n"
	.size	.L.str.1, 6

	.section	".note.GNU-stack","",@progbits
	.addrsig

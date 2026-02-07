# exit: 134
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"smash.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str)
	addi	a1, a0, %lo(.L.str)
	li	a2, 7
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	call	victim
	lui	a0, %hi(.L.str.1)
	addi	a1, a0, %lo(.L.str.1)
	li	a2, 6
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function victim
	.type	victim,@function
victim:                                 # @victim
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	lui	s0, %hi(__stack_chk_guard)
	lw	a0, %lo(__stack_chk_guard)(s0)
	sw	a0, 20(sp)
	addi	a0, sp, 12
	call	fill
	lw	a0, %lo(__stack_chk_guard)(s0)
	lw	a1, 20(sp)
	bne	a0, a1, .LBB1_2
# %bb.1:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB1_2:
	call	__stack_chk_fail
.Lfunc_end1:
	.size	victim, .Lfunc_end1-victim
                                        # -- End function
	.p2align	1                               # -- Begin function fill
	.type	fill,@function
fill:                                   # @fill
# %bb.0:
	addi	a1, a0, 32
	li	a2, 120
.LBB2_1:                                # =>This Inner Loop Header: Depth=1
	sb	a2, 0(a0)
	addi	a0, a0, 1
	bne	a0, a1, .LBB2_1
# %bb.2:
	ret
.Lfunc_end2:
	.size	fill, .Lfunc_end2-fill
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"before\n"
	.size	.L.str, 8

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"after\n"
	.size	.L.str.1, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

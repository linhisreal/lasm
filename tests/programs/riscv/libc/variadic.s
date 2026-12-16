	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"variadic.c"
	.globl	sum                             # -- Begin function sum
	.p2align	1
	.type	sum,@function
sum:                                    # @sum
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	sw	a7, 44(sp)
	sw	a6, 40(sp)
	sw	a5, 36(sp)
	sw	a4, 32(sp)
	sw	a3, 28(sp)
	sw	a2, 24(sp)
	sw	a1, 20(sp)
	addi	a0, sp, 20
	sw	a0, 0(sp)
	blez	s0, .LBB0_4
# %bb.1:
	lw	s1, 0(sp)
	li	a0, 0
	li	a1, 0
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	addi	s1, s1, 7
	andi	s1, s1, -8
	lw	a2, 0(s1)
	lw	a3, 4(s1)
	addi	s1, s1, 8
	call	__adddf3
	addi	s0, s0, -1
	bnez	s0, .LBB0_2
# %bb.3:
	sw	s1, 0(sp)
	j	.LBB0_5
.LBB0_4:
	li	a0, 0
	li	a1, 0
.LBB0_5:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end0:
	.size	sum, .Lfunc_end0-sum
                                        # -- End function
	.globl	mixed                           # -- Begin function mixed
	.p2align	1
	.type	mixed,@function
mixed:                                  # @mixed
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	sw	s8, 8(sp)                       # 4-byte Folded Spill
	lbu	s0, 0(a0)
	beqz	s0, .LBB1_9
# %bb.1:
	mv	s2, a1
	li	s3, 0
	li	s4, 0
	addi	s7, a0, 1
	li	s1, 1
	li	s5, 108
	li	s6, 100
	j	.LBB1_4
.LBB1_2:                                #   in Loop: Header=BB1_4 Depth=1
	addi	s2, s2, 7
	andi	s2, s2, -8
	lw	a3, 4(s2)
	lw	a2, 0(s2)
	addi	s2, s2, 8
.LBB1_3:                                #   in Loop: Header=BB1_4 Depth=1
	call	__muldf3
	mv	a2, s3
	mv	a3, s4
	call	__adddf3
	lbu	s0, 0(s7)
	mv	s3, a0
	mv	s4, a1
	slli	a0, s1, 1
	add	s1, s1, a0
	addi	s7, s7, 1
	beqz	s0, .LBB1_10
.LBB1_4:                                # =>This Inner Loop Header: Depth=1
	mv	a0, s1
	call	__floatsidf
	andi	a2, s0, 255
	beq	a2, s5, .LBB1_7
# %bb.5:                                #   in Loop: Header=BB1_4 Depth=1
	beq	a2, s6, .LBB1_2
# %bb.6:                                #   in Loop: Header=BB1_4 Depth=1
	mv	s8, a1
	mv	s0, a0
	lw	a0, 0(s2)
	addi	s2, s2, 4
	srai	a1, a0, 31
	j	.LBB1_8
.LBB1_7:                                #   in Loop: Header=BB1_4 Depth=1
	mv	s8, a1
	mv	s0, a0
	addi	s2, s2, 7
	andi	s2, s2, -8
	lw	a1, 4(s2)
	lw	a0, 0(s2)
	addi	s2, s2, 8
.LBB1_8:                                #   in Loop: Header=BB1_4 Depth=1
	call	__floatdidf
	mv	a2, a0
	mv	a3, a1
	mv	a0, s0
	mv	a1, s8
	j	.LBB1_3
.LBB1_9:
	li	s3, 0
	li	s4, 0
.LBB1_10:
	mv	a0, s3
	mv	a1, s4
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	lw	s8, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end1:
	.size	mixed, .Lfunc_end1-mixed
                                        # -- End function
	.globl	told                            # -- Begin function told
	.p2align	1
	.type	told,@function
told:                                   # @told
# %bb.0:
	addi	sp, sp, -64
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	mv	s0, a0
	sw	a7, 60(sp)
	sw	a6, 56(sp)
	sw	a5, 52(sp)
	sw	a4, 48(sp)
	sw	a3, 44(sp)
	sw	a2, 40(sp)
	sw	a1, 36(sp)
	addi	a0, sp, 36
	sw	a0, 12(sp)
	sw	a0, 8(sp)
	addi	a1, sp, 36
	mv	a0, s0
	call	mixed
	lw	a2, 8(sp)
	mv	s1, a0
	mv	s2, a1
	mv	a0, s0
	mv	a1, a2
	call	mixed
	mv	a2, a0
	mv	a3, a1
	call	__adddf3
	mv	a2, a0
	mv	a3, a1
	mv	a0, s1
	mv	a1, s2
	call	__subdf3
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.Lfunc_end2:
	.size	told, .Lfunc_end2-told
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	s0, 88(sp)                      # 4-byte Folded Spill
	sw	s1, 84(sp)                      # 4-byte Folded Spill
	li	a0, 3
	lui	a3, 262016
	lui	a5, 262176
	lui	a7, 786696
	li	a2, 0
	li	a4, 0
	li	a6, 0
	call	sum
	mv	a2, a0
	lui	a0, %hi(.L.str)
	addi	s0, a0, %lo(.L.str)
	mv	a0, s0
	mv	a3, a1
	call	printf
	lui	a0, 262800
	sw	a0, 68(sp)
	sw	zero, 64(sp)
	lui	a0, 262752
	sw	a0, 60(sp)
	sw	zero, 56(sp)
	lui	a0, 262720
	sw	a0, 52(sp)
	sw	zero, 48(sp)
	lui	a0, 262688
	sw	a0, 44(sp)
	sw	zero, 40(sp)
	lui	a0, 262656
	sw	a0, 36(sp)
	sw	zero, 32(sp)
	lui	a0, 262592
	sw	a0, 28(sp)
	sw	zero, 24(sp)
	lui	a0, 262528
	sw	a0, 20(sp)
	sw	zero, 16(sp)
	lui	a0, 262464
	sw	a0, 12(sp)
	sw	zero, 8(sp)
	lui	a0, 262400
	sw	a0, 4(sp)
	li	a0, 12
	lui	a3, 261888
	lui	a5, 262144
	lui	a7, 262272
	sw	zero, 0(sp)
	li	a2, 0
	li	a4, 0
	li	a6, 0
	call	sum
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	li	a1, 1
	lui	a3, 262208
	li	a4, 3
	lui	a7, 262432
	lui	s1, 262432
	li	a2, 0
	li	a5, 0
	li	a6, 0
	call	told
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
	lui	a0, 262792
	sw	a0, 68(sp)
	sw	zero, 64(sp)
	lui	a0, 262768
	sw	a0, 60(sp)
	sw	zero, 56(sp)
	li	a0, 10
	sw	a0, 48(sp)
	lui	a0, 262704
	sw	a0, 44(sp)
	sw	zero, 40(sp)
	sw	zero, 36(sp)
	li	a0, 8
	sw	a0, 32(sp)
	sw	zero, 28(sp)
	li	a0, 7
	sw	a0, 24(sp)
	lui	a0, 262560
	sw	a0, 20(sp)
	sw	zero, 16(sp)
	li	a0, 5
	sw	a0, 8(sp)
	sw	s1, 4(sp)
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	lui	a3, 262016
	lui	a5, 262208
	li	a6, 3
	sw	zero, 0(sp)
	li	a2, 0
	li	a4, 0
	call	told
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
	li	a0, 0
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	lw	s0, 88(sp)                      # 4-byte Folded Reload
	lw	s1, 84(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 96
	ret
.Lfunc_end3:
	.size	main, .Lfunc_end3-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%.3f\n"
	.size	.L.str, 6

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"idld"
	.size	.L.str.1, 5

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"ddididlldidd"
	.size	.L.str.2, 13

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"heap.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -128
	sw	ra, 124(sp)                     # 4-byte Folded Spill
	sw	s0, 120(sp)                     # 4-byte Folded Spill
	addi	s0, sp, 128
	li	a0, 0
	sw	a0, -40(s0)                     # 4-byte Folded Spill
	sw	a0, -12(s0)
	lui	a1, 3
	sw	a1, -68(s0)                     # 4-byte Folded Spill
	li	a2, 34
	sw	a2, -60(s0)                     # 4-byte Folded Spill
	call	map
	lw	a1, -40(s0)                     # 4-byte Folded Reload
	sw	a0, -16(s0)
	lw	a0, -16(s0)
	slli	a0, a0, 20
	srli	a0, a0, 20
	call	print_num
	lw	a1, -68(s0)                     # 4-byte Folded Reload
	lw	a0, -16(s0)
	call	sum
	lw	a1, -40(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a1, -68(s0)                     # 4-byte Folded Reload
	lw	a0, -16(s0)
	li	a2, 1
	sw	a2, -52(s0)                     # 4-byte Folded Spill
	call	fill
	lw	a2, -52(s0)                     # 4-byte Folded Reload
	lw	a3, -40(s0)                     # 4-byte Folded Reload
	lw	a0, -16(s0)
	lui	a1, 1
	sw	a1, -44(s0)                     # 4-byte Folded Spill
	add	a1, a1, a0
	li	a0, 215
	sw	a0, -56(s0)                     # 4-byte Folded Spill
	call	sys3
	srai	a1, a0, 31
	call	print_num
	lw	a1, -44(s0)                     # 4-byte Folded Reload
	lw	a0, -16(s0)
	add	a0, a0, a1
	li	a2, 50
	sw	a2, -64(s0)                     # 4-byte Folded Spill
	call	map
	lw	a1, -16(s0)
	sub	a0, a0, a1
	srai	a1, a0, 31
	call	print_num
	lw	a1, -68(s0)                     # 4-byte Folded Reload
	lw	a0, -16(s0)
	call	sum
	lw	a1, -40(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a1, -44(s0)                     # 4-byte Folded Reload
	lw	a0, -16(s0)
	add	a0, a0, a1
	lui	a2, 256
	addi	a2, a2, 34
	call	map
	mv	a1, a0
	lw	a0, -40(s0)                     # 4-byte Folded Reload
	sub	a0, a0, a1
	srai	a1, a0, 31
	call	print_num
	lw	a2, -64(s0)                     # 4-byte Folded Reload
	lw	a1, -44(s0)                     # 4-byte Folded Reload
	lw	a0, -16(s0)
	addi	a0, a0, 1
	call	map
	mv	a1, a0
	lw	a0, -40(s0)                     # 4-byte Folded Reload
	sub	a0, a0, a1
	srai	a1, a0, 31
	call	print_num
	lw	a2, -60(s0)                     # 4-byte Folded Reload
	lw	a1, -40(s0)                     # 4-byte Folded Reload
	mv	a0, a1
	call	map
	mv	a1, a0
	lw	a0, -40(s0)                     # 4-byte Folded Reload
	sub	a0, a0, a1
	srai	a1, a0, 31
	call	print_num
	lw	a1, -44(s0)                     # 4-byte Folded Reload
	lw	a0, -40(s0)                     # 4-byte Folded Reload
	li	a2, 32
	call	map
	mv	a1, a0
	lw	a0, -40(s0)                     # 4-byte Folded Reload
	sub	a0, a0, a1
	srai	a1, a0, 31
	call	print_num
	lw	a1, -44(s0)                     # 4-byte Folded Reload
	lw	a0, -40(s0)                     # 4-byte Folded Reload
	li	a2, 2
	call	map
	mv	a1, a0
	lw	a0, -40(s0)                     # 4-byte Folded Reload
	sub	a0, a0, a1
	srai	a1, a0, 31
	call	print_num
	lw	a0, -56(s0)                     # 4-byte Folded Reload
	lw	a2, -44(s0)                     # 4-byte Folded Reload
	lw	a3, -40(s0)                     # 4-byte Folded Reload
	lw	a1, -16(s0)
	addi	a1, a1, 1
	call	sys3
	mv	a1, a0
	lw	a0, -40(s0)                     # 4-byte Folded Reload
	sub	a0, a0, a1
	srai	a1, a0, 31
	call	print_num
	lw	a0, -56(s0)                     # 4-byte Folded Reload
	lw	a3, -40(s0)                     # 4-byte Folded Reload
	lw	a1, -16(s0)
	mv	a2, a3
	call	sys3
	mv	a1, a0
	lw	a0, -40(s0)                     # 4-byte Folded Reload
	sub	a0, a0, a1
	srai	a1, a0, 31
	call	print_num
	lw	a3, -52(s0)                     # 4-byte Folded Reload
	lw	a2, -44(s0)                     # 4-byte Folded Reload
	lw	a1, -16(s0)
	li	a0, 226
	sw	a0, -48(s0)                     # 4-byte Folded Spill
	call	sys3
	srai	a1, a0, 31
	call	print_num
	lw	a0, -48(s0)                     # 4-byte Folded Reload
	lw	a2, -44(s0)                     # 4-byte Folded Reload
	lw	a1, -16(s0)
	li	a3, 3
	call	sys3
	srai	a1, a0, 31
	call	print_num
	call	heap
	lw	a0, -40(s0)                     # 4-byte Folded Reload
	sw	a0, -20(s0)
	sw	a0, -24(s0)
	j	.LBB0_1
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	lw	a1, -24(s0)
	li	a0, 39
	blt	a0, a1, .LBB0_4
	j	.LBB0_2
.LBB0_2:                                #   in Loop: Header=BB0_1 Depth=1
	lui	a0, 24
	sw	a0, -96(s0)                     # 4-byte Folded Spill
	addi	a1, a0, 1696
	sw	a1, -76(s0)                     # 4-byte Folded Spill
	li	a0, 0
	sw	a0, -72(s0)                     # 4-byte Folded Spill
	li	a2, 33
	call	map
	sw	a0, -28(s0)
	lw	a0, -28(s0)
	li	a1, 100
	sw	a1, -92(s0)                     # 4-byte Folded Spill
	call	sum
	lw	a1, -96(s0)                     # 4-byte Folded Reload
	sw	a0, -88(s0)                     # 4-byte Folded Spill
	lw	a0, -28(s0)
	addi	a1, a1, 696
	sw	a1, -84(s0)                     # 4-byte Folded Spill
	add	a0, a0, a1
	li	a1, 1000
	sw	a1, -80(s0)                     # 4-byte Folded Spill
	call	sum
	lw	a1, -92(s0)                     # 4-byte Folded Reload
	mv	a2, a0
	lw	a0, -88(s0)                     # 4-byte Folded Reload
	add	a2, a2, a0
	lw	a0, -20(s0)
	add	a0, a0, a2
	sw	a0, -20(s0)
	lw	a0, -28(s0)
	lw	a2, -24(s0)
	call	fill
	lw	a2, -84(s0)                     # 4-byte Folded Reload
	lw	a1, -80(s0)                     # 4-byte Folded Reload
	lw	a0, -28(s0)
	add	a0, a0, a2
	lw	a2, -24(s0)
	call	fill
	lw	a1, -76(s0)                     # 4-byte Folded Reload
	lw	a0, -28(s0)
	call	sum
	lw	a2, -76(s0)                     # 4-byte Folded Reload
	lw	a3, -72(s0)                     # 4-byte Folded Reload
	mv	a1, a0
	lw	a0, -20(s0)
	add	a0, a0, a1
	sw	a0, -20(s0)
	lw	a1, -28(s0)
	li	a0, 215
	call	sys3
	srai	a1, a0, 31
	call	print_num
	j	.LBB0_3
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	lw	a0, -24(s0)
	addi	a0, a0, 1
	sw	a0, -24(s0)
	j	.LBB0_1
.LBB0_4:
	lw	a0, -20(s0)
	li	a1, 0
	sw	a1, -100(s0)                    # 4-byte Folded Spill
	call	print_num
	lw	a0, -100(s0)                    # 4-byte Folded Reload
	lui	a1, 2
	sw	a1, -116(s0)                    # 4-byte Folded Spill
	li	a2, 34
	call	map
	lw	a1, -116(s0)                    # 4-byte Folded Reload
	sw	a0, -32(s0)
	lw	a0, -32(s0)
	li	a2, 9
	call	fill
	lw	a1, -116(s0)                    # 4-byte Folded Reload
	lw	a0, -32(s0)
	call	sum
	lw	a2, -116(s0)                    # 4-byte Folded Reload
	lw	a6, -100(s0)                    # 4-byte Folded Reload
	sw	a0, -36(s0)
	lw	a1, -32(s0)
	li	a0, 216
	sw	a0, -112(s0)                    # 4-byte Folded Spill
	lui	a3, 20
	sw	a3, -108(s0)                    # 4-byte Folded Spill
	li	a4, 1
	mv	a5, a6
	call	sys6
	lw	a1, -116(s0)                    # 4-byte Folded Reload
	sw	a0, -32(s0)
	lw	a0, -32(s0)
	call	sum
	lw	a1, -100(s0)                    # 4-byte Folded Reload
	lw	a2, -36(s0)
	xor	a0, a0, a2
	seqz	a0, a0
	call	print_num
	lw	a1, -116(s0)                    # 4-byte Folded Reload
	lw	a0, -32(s0)
	add	a0, a0, a1
	lui	a1, 18
	call	sum
	lw	a1, -100(s0)                    # 4-byte Folded Reload
	call	print_num
	lw	a0, -112(s0)                    # 4-byte Folded Reload
	lw	a2, -108(s0)                    # 4-byte Folded Reload
	lw	a6, -100(s0)                    # 4-byte Folded Reload
	lw	a1, -32(s0)
	lui	a3, 1
	sw	a3, -104(s0)                    # 4-byte Folded Spill
	mv	a4, a6
	mv	a5, a6
	call	sys6
	lw	a1, -32(s0)
	sub	a0, a0, a1
	srai	a1, a0, 31
	call	print_num
	lw	a1, -104(s0)                    # 4-byte Folded Reload
	lw	a0, -32(s0)
	call	sum
	lw	a1, -100(s0)                    # 4-byte Folded Reload
	call	print_num
	lw	a0, -16(s0)
	lui	a1, 3
	call	sum
	lw	a1, -100(s0)                    # 4-byte Folded Reload
	call	print_num
	lw	a0, -100(s0)                    # 4-byte Folded Reload
	lw	ra, 124(sp)                     # 4-byte Folded Reload
	lw	s0, 120(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 128
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function map
	.type	map,@function
map:                                    # @map
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
	sw	a0, -12(s0)
	sw	a1, -16(s0)
	sw	a2, -20(s0)
	lw	a1, -12(s0)
	lw	a2, -16(s0)
	lw	a4, -20(s0)
	li	a0, 222
	li	a3, 3
	li	a5, -1
	li	a6, 0
	call	sys6
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end1:
	.size	map, .Lfunc_end1-map
                                        # -- End function
	.p2align	1                               # -- Begin function print_num
	.type	print_num,@function
print_num:                              # @print_num
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 48
                                        # kill: def $x12 killed $x11
                                        # kill: def $x12 killed $x10
	sw	a1, -12(s0)
	sw	a0, -16(s0)
	li	a0, 23
	sw	a0, -44(s0)
	lw	a1, -44(s0)
	addi	a0, s0, -40
	add	a1, a1, a0
	li	a0, 10
	sb	a0, 0(a1)
	j	.LBB2_1
.LBB2_1:                                # =>This Inner Loop Header: Depth=1
	lw	a3, -16(s0)
	lw	a0, -12(s0)
	slli	a2, a0, 31
	srli	a1, a3, 1
	or	a1, a1, a2
	srli	a0, a0, 1
	add	a0, a0, a1
	sltu	a1, a0, a1
	add	a1, a1, a0
	lui	a0, 838861
	addi	a2, a0, -819
	mulhu	a4, a1, a2
	srli	a5, a4, 2
	andi	a4, a4, 124
	add	a4, a4, a5
	sub	a1, a1, a4
	slli	a1, a1, 1
	andi	a3, a3, 1
	or	a1, a1, a3
	ori	a1, a1, 48
	lw	a3, -44(s0)
	addi	a4, a3, -1
	sw	a4, -44(s0)
	addi	a3, s0, -40
	add	a3, a3, a4
	sb	a1, 0(a3)
	lw	a3, -16(s0)
	lw	a1, -12(s0)
	slli	a4, a1, 31
	srli	a3, a3, 1
	or	a4, a4, a3
	srli	a3, a1, 1
	add	a1, a4, a3
	sltu	a5, a1, a4
	add	a1, a1, a5
	mulhu	a5, a1, a2
	srli	a6, a5, 2
	andi	a5, a5, -4
	add	a5, a5, a6
	sub	a5, a1, a5
	sub	a1, a4, a5
	addi	a0, a0, -820
	mul	a6, a1, a0
	mulhu	a0, a1, a2
	add	a0, a0, a6
	sltu	a4, a4, a5
	sub	a3, a3, a4
	mul	a3, a3, a2
	add	a0, a0, a3
	mul	a1, a1, a2
	sw	a1, -16(s0)
	sw	a0, -12(s0)
	j	.LBB2_2
.LBB2_2:                                #   in Loop: Header=BB2_1 Depth=1
	lw	a1, -12(s0)
	lw	a0, -16(s0)
	or	a0, a0, a1
	bnez	a0, .LBB2_1
	j	.LBB2_3
.LBB2_3:
	lw	a2, -44(s0)
	addi	a0, s0, -40
	add	a0, a0, a2
	li	a1, 24
	sub	a1, a1, a2
	call	print
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end2:
	.size	print_num, .Lfunc_end2-print_num
                                        # -- End function
	.p2align	1                               # -- Begin function sum
	.type	sum,@function
sum:                                    # @sum
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
	sw	a0, -12(s0)
	sw	a1, -16(s0)
	li	a0, 0
	sw	a0, -20(s0)
	sw	a0, -24(s0)
	j	.LBB3_1
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	lw	a0, -24(s0)
	lw	a1, -16(s0)
	bge	a0, a1, .LBB3_4
	j	.LBB3_2
.LBB3_2:                                #   in Loop: Header=BB3_1 Depth=1
	lw	a1, -20(s0)
	slli	a0, a1, 5
	sub	a0, a0, a1
	lw	a1, -12(s0)
	lw	a2, -24(s0)
	add	a1, a1, a2
	lbu	a1, 0(a1)
	add	a0, a0, a1
	sw	a0, -20(s0)
	j	.LBB3_3
.LBB3_3:                                #   in Loop: Header=BB3_1 Depth=1
	lw	a0, -24(s0)
	addi	a0, a0, 1
	sw	a0, -24(s0)
	j	.LBB3_1
.LBB3_4:
	lw	a0, -20(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end3:
	.size	sum, .Lfunc_end3-sum
                                        # -- End function
	.p2align	1                               # -- Begin function fill
	.type	fill,@function
fill:                                   # @fill
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
	sw	a0, -12(s0)
	sw	a1, -16(s0)
	sw	a2, -20(s0)
	li	a0, 0
	sw	a0, -24(s0)
	j	.LBB4_1
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	lw	a0, -24(s0)
	lw	a1, -16(s0)
	bge	a0, a1, .LBB4_4
	j	.LBB4_2
.LBB4_2:                                #   in Loop: Header=BB4_1 Depth=1
	lw	a0, -20(s0)
	lw	a2, -24(s0)
	slli	a1, a2, 3
	sub	a1, a1, a2
	add	a0, a0, a1
	lw	a1, -12(s0)
	add	a1, a1, a2
	sb	a0, 0(a1)
	j	.LBB4_3
.LBB4_3:                                #   in Loop: Header=BB4_1 Depth=1
	lw	a0, -24(s0)
	addi	a0, a0, 1
	sw	a0, -24(s0)
	j	.LBB4_1
.LBB4_4:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end4:
	.size	fill, .Lfunc_end4-fill
                                        # -- End function
	.p2align	1                               # -- Begin function sys3
	.type	sys3,@function
sys3:                                   # @sys3
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 48
	sw	a0, -12(s0)
	sw	a1, -16(s0)
	sw	a2, -20(s0)
	sw	a3, -24(s0)
	lw	a0, -16(s0)
	sw	a0, -28(s0)
	lw	a0, -20(s0)
	sw	a0, -32(s0)
	lw	a0, -24(s0)
	sw	a0, -36(s0)
	lw	a0, -12(s0)
	sw	a0, -40(s0)
	lw	a0, -28(s0)
	lw	a1, -32(s0)
	lw	a2, -36(s0)
	lw	a7, -40(s0)
	#APP
	ecall
	#NO_APP
	sw	a0, -28(s0)
	lw	a0, -28(s0)
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end5:
	.size	sys3, .Lfunc_end5-sys3
                                        # -- End function
	.p2align	1                               # -- Begin function heap
	.type	heap,@function
heap:                                   # @heap
# %bb.0:
	addi	sp, sp, -96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	s0, 88(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 96
	li	a0, 0
	sw	a0, -64(s0)                     # 4-byte Folded Spill
	call	brk
	lw	a1, -64(s0)                     # 4-byte Folded Reload
	sw	a0, -12(s0)
	lw	a0, -12(s0)
	slli	a0, a0, 20
	srli	a0, a0, 20
	call	print_num
	lw	a0, -12(s0)
	lui	a1, 2
	sw	a1, -72(s0)                     # 4-byte Folded Spill
	addi	a1, a1, 1808
	sw	a1, -80(s0)                     # 4-byte Folded Spill
	add	a0, a0, a1
	call	brk
	lw	a1, -12(s0)
	sub	a0, a0, a1
	srai	a1, a0, 31
	call	print_num
	lw	a1, -80(s0)                     # 4-byte Folded Reload
	lw	a0, -12(s0)
	call	sum
	lw	a1, -64(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a1, -80(s0)                     # 4-byte Folded Reload
	lw	a0, -12(s0)
	li	a2, 3
	call	fill
	lw	a1, -80(s0)                     # 4-byte Folded Reload
	lw	a0, -12(s0)
	call	sum
	lw	a1, -64(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a0, -12(s0)
	lui	a1, 1
	sw	a1, -68(s0)                     # 4-byte Folded Spill
	addi	a1, a1, 904
	sw	a1, -76(s0)                     # 4-byte Folded Spill
	add	a0, a0, a1
	call	brk
	lw	a1, -12(s0)
	sub	a0, a0, a1
	srai	a1, a0, 31
	call	print_num
	lw	a0, -12(s0)
	lui	a1, 5
	addi	a1, a1, -480
	add	a0, a0, a1
	call	brk
	lw	a1, -12(s0)
	sub	a0, a0, a1
	srai	a1, a0, 31
	call	print_num
	lw	a1, -76(s0)                     # 4-byte Folded Reload
	lw	a0, -12(s0)
	call	sum
	lw	a1, -64(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	lw	a0, -12(s0)
	add	a0, a0, a1
	lui	a1, 3
	addi	a1, a1, -480
	call	sum
	lw	a1, -64(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	call	brk
	lw	a1, -12(s0)
	sub	a0, a0, a1
	srai	a1, a0, 31
	call	print_num
	lw	a0, -12(s0)
	call	brk
	lw	a1, -12(s0)
	sub	a0, a0, a1
	srai	a1, a0, 31
	call	print_num
	lw	a0, -64(s0)                     # 4-byte Folded Reload
	sw	a0, -16(s0)
	sw	a0, -20(s0)
	sw	a0, -24(s0)
	sw	a0, -28(s0)
	sw	a0, -32(s0)
	sw	a0, -36(s0)
	sw	a0, -40(s0)
	sw	a0, -44(s0)
	sw	a0, -48(s0)
	sw	a0, -52(s0)
	j	.LBB6_1
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	lw	a1, -52(s0)
	li	a0, 399
	blt	a0, a1, .LBB6_6
	j	.LBB6_2
.LBB6_2:                                #   in Loop: Header=BB6_1 Depth=1
	lw	a1, -52(s0)
	slli	a0, a1, 2
	add	a0, a0, a1
	srai	a1, a0, 31
	srli	a1, a1, 29
	add	a1, a1, a0
	andi	a1, a1, -8
	sub	a0, a0, a1
	sw	a0, -56(s0)
	lw	a0, -52(s0)
	li	a1, 37
	mul	a0, a0, a1
	lui	a1, 67109
	addi	a1, a1, -557
	mulh	a1, a0, a1
	srli	a2, a1, 31
	srai	a1, a1, 5
	add	a1, a1, a2
	li	a2, 500
	mul	a1, a1, a2
	sub	a0, a0, a1
	addi	a0, a0, 40
	sw	a0, -60(s0)
	lw	a0, -56(s0)
	slli	a1, a0, 2
	addi	a0, s0, -48
	add	a0, a0, a1
	lw	a0, 0(a0)
	beqz	a0, .LBB6_4
	j	.LBB6_3
.LBB6_3:                                #   in Loop: Header=BB6_1 Depth=1
	lw	a0, -56(s0)
	slli	a1, a0, 2
	addi	a0, s0, -48
	add	a0, a0, a1
	lw	a0, 0(a0)
	call	give
	j	.LBB6_4
.LBB6_4:                                #   in Loop: Header=BB6_1 Depth=1
	lw	a0, -60(s0)
	call	take
	mv	a1, a0
	lw	a0, -56(s0)
	slli	a2, a0, 2
	addi	a0, s0, -48
	sw	a0, -84(s0)                     # 4-byte Folded Spill
	add	a2, a2, a0
	sw	a1, 0(a2)
	lw	a1, -56(s0)
	slli	a1, a1, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	lw	a1, -60(s0)
	lw	a2, -52(s0)
	call	fill
	lw	a0, -84(s0)                     # 4-byte Folded Reload
	lw	a1, -56(s0)
	slli	a1, a1, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	lw	a1, -60(s0)
	call	sum
	mv	a1, a0
	lw	a0, -16(s0)
	add	a0, a0, a1
	sw	a0, -16(s0)
	j	.LBB6_5
.LBB6_5:                                #   in Loop: Header=BB6_1 Depth=1
	lw	a0, -52(s0)
	addi	a0, a0, 1
	sw	a0, -52(s0)
	j	.LBB6_1
.LBB6_6:
	lw	a0, -16(s0)
	li	a1, 0
	call	print_num
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	lw	s0, 88(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 96
	ret
.Lfunc_end6:
	.size	heap, .Lfunc_end6-heap
                                        # -- End function
	.p2align	1                               # -- Begin function sys6
	.type	sys6,@function
sys6:                                   # @sys6
# %bb.0:
	addi	sp, sp, -64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 64
	sw	a0, -12(s0)
	sw	a1, -16(s0)
	sw	a2, -20(s0)
	sw	a3, -24(s0)
	sw	a4, -28(s0)
	sw	a5, -32(s0)
	sw	a6, -36(s0)
	lw	a0, -12(s0)
	sw	a0, -40(s0)
	lw	a0, -16(s0)
	sw	a0, -44(s0)
	lw	a0, -20(s0)
	sw	a0, -48(s0)
	lw	a0, -24(s0)
	sw	a0, -52(s0)
	lw	a0, -28(s0)
	sw	a0, -56(s0)
	lw	a0, -32(s0)
	sw	a0, -60(s0)
	lw	a0, -36(s0)
	sw	a0, -64(s0)
	lw	a0, -44(s0)
	lw	a7, -40(s0)
	lw	a1, -48(s0)
	lw	a2, -52(s0)
	lw	a3, -56(s0)
	lw	a4, -60(s0)
	lw	a5, -64(s0)
	#APP
	ecall
	#NO_APP
	sw	a0, -44(s0)
	lw	a0, -44(s0)
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.Lfunc_end7:
	.size	sys6, .Lfunc_end7-sys6
                                        # -- End function
	.p2align	1                               # -- Begin function print
	.type	print,@function
print:                                  # @print
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	sw	a0, -12(s0)
	sw	a1, -16(s0)
	lw	a2, -12(s0)
	lw	a3, -16(s0)
	li	a0, 64
	li	a1, 1
	call	sys3
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end8:
	.size	print, .Lfunc_end8-print
                                        # -- End function
	.p2align	1                               # -- Begin function brk
	.type	brk,@function
brk:                                    # @brk
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	sw	a0, -12(s0)
	lw	a1, -12(s0)
	li	a0, 214
	li	a3, 0
	mv	a2, a3
	call	sys3
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end9:
	.size	brk, .Lfunc_end9-brk
                                        # -- End function
	.p2align	1                               # -- Begin function give
	.type	give,@function
give:                                   # @give
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	sw	a0, -12(s0)
	lw	a0, -12(s0)
	addi	a0, a0, -8
	sw	a0, -16(s0)
	lui	a1, %hi(unused)
	lw	a0, %lo(unused)(a1)
	lw	a2, -16(s0)
	sw	a0, 0(a2)
	lw	a0, -16(s0)
	sw	a0, %lo(unused)(a1)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end10:
	.size	give, .Lfunc_end10-give
                                        # -- End function
	.p2align	1                               # -- Begin function take
	.type	take,@function
take:                                   # @take
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
	sw	a0, -16(s0)
	lw	a0, -16(s0)
	addi	a0, a0, 15
	andi	a0, a0, -16
	sw	a0, -16(s0)
	lui	a0, %hi(unused)
	addi	a0, a0, %lo(unused)
	sw	a0, -20(s0)
	j	.LBB11_1
.LBB11_1:                               # =>This Inner Loop Header: Depth=1
	lw	a0, -20(s0)
	lw	a0, 0(a0)
	beqz	a0, .LBB11_6
	j	.LBB11_2
.LBB11_2:                               #   in Loop: Header=BB11_1 Depth=1
	lw	a0, -20(s0)
	lw	a0, 0(a0)
	lw	a0, 4(a0)
	lw	a1, -16(s0)
	blt	a0, a1, .LBB11_4
	j	.LBB11_3
.LBB11_3:
	lw	a0, -20(s0)
	lw	a0, 0(a0)
	sw	a0, -24(s0)
	lw	a0, -24(s0)
	lw	a0, 0(a0)
	lw	a1, -20(s0)
	sw	a0, 0(a1)
	lw	a0, -24(s0)
	addi	a0, a0, 8
	sw	a0, -12(s0)
	j	.LBB11_9
.LBB11_4:                               #   in Loop: Header=BB11_1 Depth=1
	j	.LBB11_5
.LBB11_5:                               #   in Loop: Header=BB11_1 Depth=1
	lw	a0, -20(s0)
	lw	a0, 0(a0)
	sw	a0, -20(s0)
	j	.LBB11_1
.LBB11_6:
	li	a0, 0
	call	brk
	sw	a0, -28(s0)
	lw	a0, -28(s0)
	lw	a1, -16(s0)
	add	a0, a0, a1
	addi	a0, a0, 8
	call	brk
	lw	a1, -28(s0)
	lw	a2, -16(s0)
	add	a1, a1, a2
	addi	a1, a1, 8
	beq	a0, a1, .LBB11_8
	j	.LBB11_7
.LBB11_7:
	li	a0, 0
	sw	a0, -12(s0)
	j	.LBB11_9
.LBB11_8:
	lw	a0, -16(s0)
	lw	a1, -28(s0)
	sw	a0, 4(a1)
	lw	a0, -28(s0)
	addi	a0, a0, 8
	sw	a0, -12(s0)
	j	.LBB11_9
.LBB11_9:
	lw	a0, -12(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end11:
	.size	take, .Lfunc_end11-take
                                        # -- End function
	.type	unused,@object                  # @unused
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
unused:
	.word	0
	.size	unused, 4

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym map
	.addrsig_sym print_num
	.addrsig_sym sum
	.addrsig_sym fill
	.addrsig_sym sys3
	.addrsig_sym heap
	.addrsig_sym sys6
	.addrsig_sym print
	.addrsig_sym brk
	.addrsig_sym give
	.addrsig_sym take
	.addrsig_sym unused

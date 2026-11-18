# exit: 4
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_c2p0_zicsr2p0"
	.file	"float.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -112
	sw	ra, 108(sp)                     # 4-byte Folded Spill
	sw	s0, 104(sp)                     # 4-byte Folded Spill
	addi	s0, sp, 112
	li	a0, 0
	sw	a0, -12(s0)
	sw	a0, -20(s0)
	sw	a0, -24(s0)
	sw	a0, -28(s0)
	j	.LBB0_1
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	lw	a1, -28(s0)
	li	a0, 4
	blt	a0, a1, .LBB0_4
	j	.LBB0_2
.LBB0_2:                                #   in Loop: Header=BB0_1 Depth=1
	lw	a0, -28(s0)
	slli	a0, a0, 3
	lui	a1, %hi(dv)
	addi	a2, a1, %lo(dv)
	add	a0, a0, a2
	lw	a1, 4(a0)
	lw	a0, 0(a0)
	lw	a3, -28(s0)
	slli	a3, a3, 3
	add	a2, a2, a3
	lw	a3, 4(a2)
	lw	a2, 0(a2)
	lw	a4, -24(s0)
	sw	a4, -64(s0)                     # 4-byte Folded Spill
	lw	a4, -20(s0)
	sw	a4, -60(s0)                     # 4-byte Folded Spill
	call	__muldf3
	lw	a2, -64(s0)                     # 4-byte Folded Reload
	lw	a3, -60(s0)                     # 4-byte Folded Reload
	call	__adddf3
	sw	a1, -20(s0)
	sw	a0, -24(s0)
	j	.LBB0_3
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	lw	a0, -28(s0)
	addi	a0, a0, 1
	sw	a0, -28(s0)
	j	.LBB0_1
.LBB0_4:
	lw	a1, -20(s0)
	lw	a0, -24(s0)
	call	bits
	li	a1, 0
	sw	a1, -68(s0)                     # 4-byte Folded Spill
	call	print_num
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	sw	a0, -32(s0)
	sw	a0, -36(s0)
	j	.LBB0_5
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	lw	a1, -36(s0)
	li	a0, 3
	blt	a0, a1, .LBB0_8
	j	.LBB0_6
.LBB0_6:                                #   in Loop: Header=BB0_5 Depth=1
	lw	a0, -36(s0)
	slli	a1, a0, 2
	lui	a0, %hi(fv)
	addi	a0, a0, %lo(fv)
	add	a0, a0, a1
	flw	fa5, 0(a0)
	lui	a0, 263168
	fmv.w.x	fa4, a0
	fdiv.s	fa4, fa5, fa4
	flw	fa5, -32(s0)
	fadd.s	fa5, fa5, fa4
	fsw	fa5, -32(s0)
	j	.LBB0_7
.LBB0_7:                                #   in Loop: Header=BB0_5 Depth=1
	lw	a0, -36(s0)
	addi	a0, a0, 1
	sw	a0, -36(s0)
	j	.LBB0_5
.LBB0_8:
	flw	fa0, -32(s0)
	call	fbits
	li	a1, 0
	sw	a1, -72(s0)                     # 4-byte Folded Spill
	call	print_num
	lui	a0, %hi(dv)
	sw	a0, -92(s0)                     # 4-byte Folded Spill
	addi	a0, a0, %lo(dv)
	sw	a0, -76(s0)                     # 4-byte Folded Spill
	lw	a1, 20(a0)
	lw	a0, 16(a0)
	call	poly
	call	bits
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a1, -76(s0)                     # 4-byte Folded Reload
	lw	a0, 24(a1)
	lw	a1, 28(a1)
	call	sqrt
	call	bits
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	call	print_num
	lui	a0, %hi(fv)
	sw	a0, -80(s0)                     # 4-byte Folded Spill
	addi	a0, a0, %lo(fv)
	sw	a0, -88(s0)                     # 4-byte Folded Spill
	flw	fa5, 4(a0)
	fsqrt.s	fa0, fa5
	call	fbits
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a1, -76(s0)                     # 4-byte Folded Reload
	lw	a0, 8(a1)
	lw	a1, 12(a1)
	slli	a1, a1, 1
	srli	a1, a1, 1
	call	bits
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a0, -92(s0)                     # 4-byte Folded Reload
	lw	a3, -76(s0)                     # 4-byte Folded Reload
	lw	a1, %lo(dv+4)(a0)
	lw	a0, %lo(dv)(a0)
	lw	a2, 8(a3)
	lw	a3, 12(a3)
	call	fmin
	call	bits
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a0, -92(s0)                     # 4-byte Folded Reload
	lw	a3, -76(s0)                     # 4-byte Folded Reload
	lw	a1, %lo(dv+4)(a0)
	lw	a0, %lo(dv)(a0)
	lw	a2, 8(a3)
	lw	a3, 12(a3)
	call	fmax
	call	bits
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a1, -76(s0)                     # 4-byte Folded Reload
	lw	a2, -72(s0)                     # 4-byte Folded Reload
	lw	a0, 24(a1)
	lw	a1, 28(a1)
	lui	a3, 262272
	call	__divdf3
	call	__fixdfsi
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a0, -88(s0)                     # 4-byte Folded Reload
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	flw	fa5, 8(a0)
	fcvt.w.s	a0, fa5, rtz
	call	print_num
	lw	a0, -88(s0)                     # 4-byte Folded Reload
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	flw	fa5, 4(a0)
	fcvt.w.s	a0, fa5, rtz
	call	print_num
	lui	a1, %hi(iv)
	addi	a0, a1, %lo(iv)
	sw	a0, -84(s0)                     # 4-byte Folded Spill
	lw	a0, %lo(iv)(a1)
	lw	a1, %lo(iv+4)(a1)
	call	__floatdidf
	call	bits
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a1, -84(s0)                     # 4-byte Folded Reload
	lw	a0, 8(a1)
	lw	a1, 12(a1)
	call	__floatdisf
	call	fbits
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a1, -84(s0)                     # 4-byte Folded Reload
	lw	a0, 16(a1)
	lw	a1, 20(a1)
	call	__floatdidf
	call	bits
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a0, -80(s0)                     # 4-byte Folded Reload
	flw	fa0, %lo(fv)(a0)
	call	__extendsfdf2
	call	bits
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a1, -76(s0)                     # 4-byte Folded Reload
	lw	a0, 16(a1)
	lw	a1, 20(a1)
	call	__truncdfsf2
	call	fbits
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	call	print_num
	lw	a0, -72(s0)                     # 4-byte Folded Reload
	sw	a0, -40(s0)
	j	.LBB0_9
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	lw	a1, -40(s0)
	li	a0, 7
	blt	a0, a1, .LBB0_12
	j	.LBB0_10
.LBB0_10:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a0, -40(s0)
	call	__floatsidf
	lui	a4, %hi(dv)
	lw	a3, %lo(dv+4)(a4)
	lw	a2, %lo(dv)(a4)
	addi	a4, a4, %lo(dv)
	lw	a5, 32(a4)
	sw	a5, -100(s0)                    # 4-byte Folded Spill
	lw	a4, 36(a4)
	sw	a4, -96(s0)                     # 4-byte Folded Spill
	call	__muldf3
	lw	a2, -100(s0)                    # 4-byte Folded Reload
	lw	a3, -96(s0)                     # 4-byte Folded Reload
	call	__adddf3
	mv	a2, a1
	lw	a3, -40(s0)
	lui	a1, %hi(scaled)
	addi	a1, a1, %lo(scaled)
	slli	a3, a3, 3
	add	a1, a1, a3
	sw	a2, 4(a1)
	sw	a0, 0(a1)
	j	.LBB0_11
.LBB0_11:                               #   in Loop: Header=BB0_9 Depth=1
	lw	a0, -40(s0)
	addi	a0, a0, 1
	sw	a0, -40(s0)
	j	.LBB0_9
.LBB0_12:
	lui	a0, %hi(scaled)
	addi	a0, a0, %lo(scaled)
	lw	a1, 60(a0)
	lw	a0, 56(a0)
	call	bits
	li	a1, 0
	sw	a1, -104(s0)                    # 4-byte Folded Spill
	call	print_num
	lw	a0, -104(s0)                    # 4-byte Folded Reload
	sw	a0, -44(s0)
	sw	a0, -48(s0)
	j	.LBB0_13
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	lw	a1, -48(s0)
	li	a0, 5
	blt	a0, a1, .LBB0_18
	j	.LBB0_14
.LBB0_14:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a0, -48(s0)
	slli	a1, a0, 3
	lui	a0, %hi(dv)
	addi	a0, a0, %lo(dv)
	add	a1, a1, a0
	lw	a0, 0(a1)
	lw	a1, 4(a1)
	li	a2, 0
	sw	a2, -108(s0)                    # 4-byte Folded Spill
	lui	a3, 261888
	call	__gtdf2
	mv	a1, a0
	lw	a0, -108(s0)                    # 4-byte Folded Reload
	bge	a0, a1, .LBB0_16
	j	.LBB0_15
.LBB0_15:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a0, -44(s0)
	addi	a0, a0, 1
	sw	a0, -44(s0)
	j	.LBB0_16
.LBB0_16:                               #   in Loop: Header=BB0_13 Depth=1
	j	.LBB0_17
.LBB0_17:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a0, -48(s0)
	addi	a0, a0, 1
	sw	a0, -48(s0)
	j	.LBB0_13
.LBB0_18:
	lui	a0, %hi(dv)
	addi	a3, a0, %lo(dv)
	lw	a1, 44(a3)
	lw	a0, 40(a3)
	lw	a2, 40(a3)
	lw	a3, 44(a3)
	call	__divdf3
	sw	a1, -52(s0)
	sw	a0, -56(s0)
	lw	a2, -56(s0)
	lw	a3, -52(s0)
	mv	a0, a2
	mv	a1, a3
	call	__unorddf2
	beqz	a0, .LBB0_20
	j	.LBB0_19
.LBB0_19:
	lw	a0, -44(s0)
	addi	a0, a0, 1
	sw	a0, -44(s0)
	j	.LBB0_20
.LBB0_20:
	lw	a0, -56(s0)
	lw	a1, -52(s0)
	li	a3, 0
	sw	a3, -112(s0)                    # 4-byte Folded Spill
	mv	a2, a3
	call	__gtdf2
	mv	a1, a0
	lw	a0, -112(s0)                    # 4-byte Folded Reload
	blt	a0, a1, .LBB0_23
	j	.LBB0_21
.LBB0_21:
	lw	a0, -56(s0)
	lw	a1, -52(s0)
	li	a3, 0
	mv	a2, a3
	call	__ltdf2
	bltz	a0, .LBB0_23
	j	.LBB0_22
.LBB0_22:
	lw	a0, -56(s0)
	lw	a1, -52(s0)
	li	a3, 0
	mv	a2, a3
	call	__nedf2
	bnez	a0, .LBB0_24
	j	.LBB0_23
.LBB0_23:
	lw	a0, -44(s0)
	addi	a0, a0, 10
	sw	a0, -44(s0)
	j	.LBB0_24
.LBB0_24:
	lw	a0, -44(s0)
	lw	ra, 108(sp)                     # 4-byte Folded Reload
	lw	s0, 104(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 112
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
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
	j	.LBB1_1
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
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
	j	.LBB1_2
.LBB1_2:                                #   in Loop: Header=BB1_1 Depth=1
	lw	a1, -12(s0)
	lw	a0, -16(s0)
	or	a0, a0, a1
	bnez	a0, .LBB1_1
	j	.LBB1_3
.LBB1_3:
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
.Lfunc_end1:
	.size	print_num, .Lfunc_end1-print_num
                                        # -- End function
	.p2align	1                               # -- Begin function bits
	.type	bits,@function
bits:                                   # @bits
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
                                        # kill: def $x12 killed $x11
                                        # kill: def $x12 killed $x10
	sw	a1, -12(s0)
	sw	a0, -16(s0)
	lw	a0, -16(s0)
	lw	a1, -12(s0)
	sw	a1, -20(s0)
	sw	a0, -24(s0)
	lw	a0, -24(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end2:
	.size	bits, .Lfunc_end2-bits
                                        # -- End function
	.p2align	1                               # -- Begin function fbits
	.type	fbits,@function
fbits:                                  # @fbits
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	fsw	fa0, -12(s0)
	flw	fa5, -12(s0)
	fsw	fa5, -16(s0)
	lw	a0, -16(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end3:
	.size	fbits, .Lfunc_end3-fbits
                                        # -- End function
	.p2align	1                               # -- Begin function poly
	.type	poly,@function
poly:                                   # @poly
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
                                        # kill: def $x12 killed $x11
                                        # kill: def $x12 killed $x10
	sw	a1, -12(s0)
	sw	a0, -16(s0)
	lw	a2, -16(s0)
	sw	a2, -28(s0)                     # 4-byte Folded Spill
	lw	a3, -12(s0)
	sw	a3, -24(s0)                     # 4-byte Folded Spill
	mv	a0, a2
	mv	a1, a3
	call	__adddf3
	li	a2, 0
	sw	a2, -20(s0)                     # 4-byte Folded Spill
	lui	a3, 786560
	call	__adddf3
	lw	a2, -28(s0)                     # 4-byte Folded Reload
	lw	a3, -24(s0)                     # 4-byte Folded Reload
	call	__muldf3
	lw	a2, -20(s0)                     # 4-byte Folded Reload
	lui	a3, 261632
	call	__adddf3
	lw	a2, -20(s0)                     # 4-byte Folded Reload
	lui	a3, 262592
	call	__divdf3
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end4:
	.size	poly, .Lfunc_end4-poly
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
.Lfunc_end5:
	.size	print, .Lfunc_end5-print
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
.Lfunc_end6:
	.size	sys3, .Lfunc_end6-sys3
                                        # -- End function
	.type	dv,@object                      # @dv
	.data
	.p2align	3, 0x0
dv:
	.quad	0x3ff8000000000000              # double 1.5
	.quad	0xc002000000000000              # double -2.25
	.quad	0x3fb999999999999a              # double 0.10000000000000001
	.quad	0x4202a05f20000000              # double 1.0E+10
	.quad	0x4008000000000000              # double 3
	.quad	0x0000000000000000              # double 0
	.size	dv, 48

	.type	fv,@object                      # @fv
	.p2align	2, 0x0
fv:
	.word	0x3dcccccd                      # float 0.100000001
	.word	0x40200000                      # float 2.5
	.word	0xc0f80000                      # float -7.75
	.word	0x3a83126f                      # float 0.00100000005
	.size	fv, 16

	.type	iv,@object                      # @iv
	.p2align	3, 0x0
iv:
	.quad	-7                              # 0xfffffffffffffff9
	.quad	9007199254740993                # 0x20000000000001
	.quad	123456789                       # 0x75bcd15
	.size	iv, 24

	.type	scaled,@object                  # @scaled
	.local	scaled
	.comm	scaled,64,8
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym print_num
	.addrsig_sym bits
	.addrsig_sym fbits
	.addrsig_sym poly
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym dv
	.addrsig_sym fv
	.addrsig_sym iv
	.addrsig_sym scaled

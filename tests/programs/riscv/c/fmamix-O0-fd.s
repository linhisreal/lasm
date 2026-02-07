# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"fmamix.c"
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function main
.LCPI0_0:
	.quad	0x3fe0000000000000              # double 0.5
	.text
	.globl	main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -144
	sw	ra, 140(sp)                     # 4-byte Folded Spill
	sw	s0, 136(sp)                     # 4-byte Folded Spill
	addi	s0, sp, 144
	li	a0, 0
	sw	a0, -12(s0)
	sw	a0, -16(s0)
	j	.LBB0_1
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	lw	a1, -16(s0)
	li	a0, 599
	blt	a0, a1, .LBB0_12
	j	.LBB0_2
.LBB0_2:                                #   in Loop: Header=BB0_1 Depth=1
	li	a0, 40
	sw	a0, -56(s0)                     # 4-byte Folded Spill
	call	pick
	lw	a0, -56(s0)                     # 4-byte Folded Reload
	lw	a2, -16(s0)
	lui	a1, %hi(as)
	addi	a1, a1, %lo(as)
	slli	a2, a2, 3
	add	a1, a1, a2
	fsd	fa0, 0(a1)
	call	pick
	lw	a1, -16(s0)
	lui	a0, %hi(bs)
	addi	a0, a0, %lo(bs)
	slli	a1, a1, 3
	add	a0, a0, a1
	fsd	fa0, 0(a0)
	lw	a0, -16(s0)
	lui	a1, 699051
	addi	a1, a1, -1365
	mul	a0, a0, a1
	lui	a1, 174763
	addi	a1, a1, -1366
	add	a1, a1, a0
	lui	a0, 349525
	addi	a0, a0, 1364
	bltu	a0, a1, .LBB0_4
	j	.LBB0_3
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	lw	a0, -16(s0)
	slli	a1, a0, 3
	lui	a0, %hi(as)
	addi	a0, a0, %lo(as)
	add	a0, a0, a1
	fld	fa5, 0(a0)
	fneg.d	fa5, fa5
	lui	a0, %hi(bs)
	addi	a0, a0, %lo(bs)
	add	a0, a0, a1
	fld	fa4, 0(a0)
	fmul.d	fa0, fa5, fa4
	fsd	fa0, -64(s0)                    # 8-byte Folded Spill
	j	.LBB0_7
.LBB0_4:                                #   in Loop: Header=BB0_1 Depth=1
	lw	a0, -16(s0)
	lui	a1, 349525
	addi	a1, a1, 1366
	mulh	a1, a0, a1
	srli	a2, a1, 31
	add	a2, a2, a1
	slli	a1, a2, 1
	add	a1, a1, a2
	sub	a0, a0, a1
	li	a1, 90
	sw	a1, -72(s0)                     # 4-byte Folded Spill
	li	a2, 4
	li	a1, 1
	sw	a2, -68(s0)                     # 4-byte Folded Spill
	beq	a0, a1, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_1 Depth=1
	lw	a0, -72(s0)                     # 4-byte Folded Reload
	sw	a0, -68(s0)                     # 4-byte Folded Spill
.LBB0_6:                                #   in Loop: Header=BB0_1 Depth=1
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	call	pick
	fsd	fa0, -64(s0)                    # 8-byte Folded Spill
	j	.LBB0_7
.LBB0_7:                                #   in Loop: Header=BB0_1 Depth=1
	fld	fa5, -64(s0)                    # 8-byte Folded Reload
	lw	a0, -16(s0)
	slli	a1, a0, 3
	lui	a0, %hi(cs)
	addi	a0, a0, %lo(cs)
	add	a0, a0, a1
	fsd	fa5, 0(a0)
	li	a0, 20
	sw	a0, -76(s0)                     # 4-byte Folded Spill
	call	pick
	lw	a0, -76(s0)                     # 4-byte Folded Reload
	fcvt.s.d	fa5, fa0
	lw	a2, -16(s0)
	lui	a1, %hi(fa)
	addi	a1, a1, %lo(fa)
	slli	a2, a2, 2
	add	a1, a1, a2
	fsw	fa5, 0(a1)
	call	pick
	fcvt.s.d	fa5, fa0
	lw	a1, -16(s0)
	lui	a0, %hi(fb)
	addi	a0, a0, %lo(fb)
	slli	a1, a1, 2
	add	a0, a0, a1
	fsw	fa5, 0(a0)
	lw	a0, -16(s0)
	srli	a1, a0, 31
	add	a1, a1, a0
	andi	a1, a1, -2
	sub	a0, a0, a1
	beqz	a0, .LBB0_9
	j	.LBB0_8
.LBB0_8:                                #   in Loop: Header=BB0_1 Depth=1
	li	a0, 50
	call	pick
	fcvt.s.d	fa5, fa0
	fsw	fa5, -80(s0)                    # 4-byte Folded Spill
	j	.LBB0_10
.LBB0_9:                                #   in Loop: Header=BB0_1 Depth=1
	lw	a0, -16(s0)
	slli	a1, a0, 2
	lui	a0, %hi(fa)
	addi	a0, a0, %lo(fa)
	add	a0, a0, a1
	flw	fa5, 0(a0)
	fneg.s	fa5, fa5
	lui	a0, %hi(fb)
	addi	a0, a0, %lo(fb)
	add	a0, a0, a1
	flw	fa4, 0(a0)
	fmul.s	fa5, fa5, fa4
	fsw	fa5, -80(s0)                    # 4-byte Folded Spill
	j	.LBB0_10
.LBB0_10:                               #   in Loop: Header=BB0_1 Depth=1
	flw	fa5, -80(s0)                    # 4-byte Folded Reload
	lw	a0, -16(s0)
	slli	a1, a0, 2
	lui	a0, %hi(fc)
	addi	a0, a0, %lo(fc)
	add	a0, a0, a1
	fsw	fa5, 0(a0)
	j	.LBB0_11
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	lw	a0, -16(s0)
	addi	a0, a0, 1
	sw	a0, -16(s0)
	j	.LBB0_1
.LBB0_12:
	lui	a0, 835370
	addi	a0, a0, -796
	sw	a0, -20(s0)
	lui	a0, 541218
	addi	a0, a0, 805
	sw	a0, -24(s0)
	li	a0, 0
	sw	a0, -28(s0)
	j	.LBB0_13
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	lw	a1, -28(s0)
	li	a0, 599
	blt	a0, a1, .LBB0_16
	j	.LBB0_14
.LBB0_14:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a0, -20(s0)
	sw	a0, -120(s0)                    # 4-byte Folded Spill
	lw	a0, -24(s0)
	sw	a0, -124(s0)                    # 4-byte Folded Spill
	lw	a0, -28(s0)
	slli	a1, a0, 3
	lui	a0, %hi(as)
	addi	a0, a0, %lo(as)
	sw	a0, -100(s0)                    # 4-byte Folded Spill
	add	a0, a0, a1
	fld	fa5, 0(a0)
	lui	a0, %hi(bs)
	addi	a0, a0, %lo(bs)
	sw	a0, -96(s0)                     # 4-byte Folded Spill
	add	a0, a0, a1
	fld	fa4, 0(a0)
	lui	a0, %hi(cs)
	addi	a0, a0, %lo(cs)
	sw	a0, -116(s0)                    # 4-byte Folded Spill
	add	a0, a0, a1
	fld	fa3, 0(a0)
	fmadd.d	fa0, fa5, fa4, fa3
	call	bits
	mv	a2, a0
	lw	a0, -124(s0)                    # 4-byte Folded Reload
	mv	a3, a1
	lw	a1, -120(s0)                    # 4-byte Folded Reload
	call	mix
	lw	a3, -100(s0)                    # 4-byte Folded Reload
	lw	a2, -96(s0)                     # 4-byte Folded Reload
	mv	a4, a0
	lw	a0, -116(s0)                    # 4-byte Folded Reload
	sw	a4, -112(s0)                    # 4-byte Folded Spill
	mv	a4, a1
	lw	a1, -112(s0)                    # 4-byte Folded Reload
	sw	a4, -20(s0)
	sw	a1, -24(s0)
	lw	a1, -20(s0)
	sw	a1, -104(s0)                    # 4-byte Folded Spill
	lw	a1, -24(s0)
	sw	a1, -108(s0)                    # 4-byte Folded Spill
	lw	a1, -28(s0)
	slli	a1, a1, 3
	add	a3, a3, a1
	fld	fa5, 0(a3)
	add	a2, a2, a1
	fld	fa4, 0(a2)
	add	a0, a0, a1
	fld	fa3, 0(a0)
	fnmsub.d	fa0, fa5, fa4, fa3
	call	bits
	mv	a2, a0
	lw	a0, -108(s0)                    # 4-byte Folded Reload
	mv	a3, a1
	lw	a1, -104(s0)                    # 4-byte Folded Reload
	call	mix
	lw	a2, -100(s0)                    # 4-byte Folded Reload
	mv	a3, a0
	lw	a0, -96(s0)                     # 4-byte Folded Reload
	sw	a3, -92(s0)                     # 4-byte Folded Spill
	mv	a3, a1
	lw	a1, -92(s0)                     # 4-byte Folded Reload
	sw	a3, -20(s0)
	sw	a1, -24(s0)
	lw	a1, -20(s0)
	sw	a1, -84(s0)                     # 4-byte Folded Spill
	lw	a1, -24(s0)
	sw	a1, -88(s0)                     # 4-byte Folded Spill
	lw	a1, -28(s0)
	slli	a1, a1, 3
	add	a2, a2, a1
	fld	fa5, 0(a2)
	add	a0, a0, a1
	fld	fa4, 0(a0)
	fcvt.d.w	fa3, zero
	fmadd.d	fa0, fa5, fa4, fa3
	call	bits
	mv	a2, a0
	lw	a0, -88(s0)                     # 4-byte Folded Reload
	mv	a3, a1
	lw	a1, -84(s0)                     # 4-byte Folded Reload
	call	mix
	sw	a1, -20(s0)
	sw	a0, -24(s0)
	lw	a1, -28(s0)
	lui	a0, %hi(fa)
	addi	a0, a0, %lo(fa)
	slli	a1, a1, 2
	add	a0, a0, a1
	flw	fa5, 0(a0)
	lui	a0, %hi(fb)
	addi	a0, a0, %lo(fb)
	add	a0, a0, a1
	flw	fa4, 0(a0)
	lui	a0, %hi(fc)
	addi	a0, a0, %lo(fc)
	add	a0, a0, a1
	flw	fa3, 0(a0)
	fmadd.s	fa5, fa5, fa4, fa3
	fsw	fa5, -32(s0)
	lw	a0, -32(s0)
	sw	a0, -36(s0)
	lw	a1, -20(s0)
	lw	a0, -24(s0)
	lw	a2, -36(s0)
	li	a3, 0
	call	mix
	sw	a1, -20(s0)
	sw	a0, -24(s0)
	j	.LBB0_15
.LBB0_15:                               #   in Loop: Header=BB0_13 Depth=1
	lw	a0, -28(s0)
	addi	a0, a0, 1
	sw	a0, -28(s0)
	j	.LBB0_13
.LBB0_16:
	lw	a1, -20(s0)
	lw	a0, -24(s0)
	call	print_num
	li	a0, 0
	sw	a0, -40(s0)
	j	.LBB0_17
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	lw	a1, -40(s0)
	li	a0, 599
	blt	a0, a1, .LBB0_20
	j	.LBB0_18
.LBB0_18:                               #   in Loop: Header=BB0_17 Depth=1
	lw	a0, -40(s0)
	slli	a1, a0, 3
	lui	a0, %hi(as)
	addi	a0, a0, %lo(as)
	add	a0, a0, a1
	fld	fa5, 0(a0)
	lui	a0, %hi(bs)
	addi	a0, a0, %lo(bs)
	add	a0, a0, a1
	fld	fa4, 0(a0)
	lui	a0, %hi(cs)
	addi	a0, a0, %lo(cs)
	add	a0, a0, a1
	fld	fa3, 0(a0)
	lui	a1, %hi(.LCPI0_0)
	fld	fa2, %lo(.LCPI0_0)(a1)
	fmul.d	fa3, fa3, fa2
	fmadd.d	fa5, fa5, fa4, fa3
	fsd	fa5, 0(a0)
	j	.LBB0_19
.LBB0_19:                               #   in Loop: Header=BB0_17 Depth=1
	lw	a0, -40(s0)
	addi	a0, a0, 1
	sw	a0, -40(s0)
	j	.LBB0_17
.LBB0_20:
	li	a0, 0
	sw	a0, -44(s0)
	sw	a0, -48(s0)
	sw	a0, -52(s0)
	j	.LBB0_21
.LBB0_21:                               # =>This Inner Loop Header: Depth=1
	lw	a1, -52(s0)
	li	a0, 599
	blt	a0, a1, .LBB0_24
	j	.LBB0_22
.LBB0_22:                               #   in Loop: Header=BB0_21 Depth=1
	lw	a0, -44(s0)
	sw	a0, -128(s0)                    # 4-byte Folded Spill
	lw	a0, -48(s0)
	sw	a0, -132(s0)                    # 4-byte Folded Spill
	lw	a0, -52(s0)
	slli	a1, a0, 3
	lui	a0, %hi(cs)
	addi	a0, a0, %lo(cs)
	add	a0, a0, a1
	fld	fa0, 0(a0)
	call	bits
	mv	a2, a0
	lw	a0, -132(s0)                    # 4-byte Folded Reload
	mv	a3, a1
	lw	a1, -128(s0)                    # 4-byte Folded Reload
	call	mix
	sw	a1, -44(s0)
	sw	a0, -48(s0)
	j	.LBB0_23
.LBB0_23:                               #   in Loop: Header=BB0_21 Depth=1
	lw	a0, -52(s0)
	addi	a0, a0, 1
	sw	a0, -52(s0)
	j	.LBB0_21
.LBB0_24:
	lw	a1, -44(s0)
	lw	a0, -48(s0)
	call	print_num
	li	a0, 0
	lw	ra, 140(sp)                     # 4-byte Folded Reload
	lw	s0, 136(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 144
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function pick
	.type	pick,@function
pick:                                   # @pick
# %bb.0:
	addi	sp, sp, -64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 64
	sw	a0, -12(s0)
	call	next
	sw	a1, -20(s0)
	sw	a0, -24(s0)
	lbu	a0, -17(s0)
	lw	a1, -12(s0)
	sw	a1, -56(s0)                     # 4-byte Folded Spill
	srai	a2, a1, 31
	sw	a2, -60(s0)                     # 4-byte Folded Spill
	slli	a2, a1, 1
	srai	a3, a2, 31
	li	a1, 0
	call	__umoddi3
	lw	a4, -60(s0)                     # 4-byte Folded Reload
	lw	a2, -56(s0)                     # 4-byte Folded Reload
	sw	a0, -52(s0)                     # 4-byte Folded Spill
	mv	a0, a1
	lw	a1, -52(s0)                     # 4-byte Folded Reload
	sltu	a3, a1, a2
	sub	a0, a0, a4
	sub	a0, a0, a3
	sub	a2, a1, a2
	addi	a1, a2, 1023
	sltu	a2, a1, a2
	add	a0, a0, a2
	sw	a1, -32(s0)
	sw	a0, -28(s0)
	lw	a1, -24(s0)
	lw	a0, -20(s0)
	lui	a2, 524544
	addi	a2, a2, -1
	and	a0, a0, a2
	lw	a2, -32(s0)
	slli	a2, a2, 20
	or	a0, a0, a2
	sw	a1, -40(s0)
	sw	a0, -36(s0)
	lw	a0, -36(s0)
	sw	a0, -44(s0)
	lw	a0, -40(s0)
	sw	a0, -48(s0)
	fld	fa0, -48(s0)
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.Lfunc_end1:
	.size	pick, .Lfunc_end1-pick
                                        # -- End function
	.p2align	1                               # -- Begin function mix
	.type	mix,@function
mix:                                    # @mix
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
                                        # kill: def $x14 killed $x13
                                        # kill: def $x14 killed $x12
                                        # kill: def $x14 killed $x11
                                        # kill: def $x14 killed $x10
	sw	a1, -12(s0)
	sw	a0, -16(s0)
	sw	a3, -20(s0)
	sw	a2, -24(s0)
	lw	a0, -16(s0)
	lw	a2, -12(s0)
	lw	a1, -24(s0)
	lw	a3, -20(s0)
	xor	a3, a3, a2
	xor	a0, a0, a1
	li	a2, 435
	mulhu	a1, a0, a2
	slli	a4, a0, 8
	add	a1, a1, a4
	mul	a3, a3, a2
	add	a1, a1, a3
	mul	a0, a0, a2
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end2:
	.size	mix, .Lfunc_end2-mix
                                        # -- End function
	.p2align	1                               # -- Begin function bits
	.type	bits,@function
bits:                                   # @bits
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
	fsd	fa0, -16(s0)
	lw	a0, -12(s0)
	sw	a0, -20(s0)
	lw	a0, -16(s0)
	sw	a0, -24(s0)
	lw	a0, -24(s0)
	lw	a1, -20(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end3:
	.size	bits, .Lfunc_end3-bits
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
	j	.LBB4_1
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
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
	j	.LBB4_2
.LBB4_2:                                #   in Loop: Header=BB4_1 Depth=1
	lw	a1, -12(s0)
	lw	a0, -16(s0)
	or	a0, a0, a1
	bnez	a0, .LBB4_1
	j	.LBB4_3
.LBB4_3:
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
.Lfunc_end4:
	.size	print_num, .Lfunc_end4-print_num
                                        # -- End function
	.p2align	1                               # -- Begin function next
	.type	next,@function
next:                                   # @next
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	lui	a1, %hi(state)
	lw	a0, %lo(state+4)(a1)
	lw	a2, %lo(state)(a1)
	srli	a4, a2, 19
	slli	a3, a0, 13
	or	a4, a4, a3
	slli	a3, a2, 13
	xor	a0, a0, a4
	xor	a2, a2, a3
	sw	a2, %lo(state)(a1)
	sw	a0, %lo(state+4)(a1)
	lw	a0, %lo(state)(a1)
	lw	a2, %lo(state+4)(a1)
	slli	a4, a2, 25
	srli	a3, a0, 7
	or	a4, a4, a3
	srli	a3, a2, 7
	xor	a0, a0, a4
	xor	a2, a2, a3
	sw	a2, %lo(state+4)(a1)
	sw	a0, %lo(state)(a1)
	lw	a0, %lo(state+4)(a1)
	lw	a2, %lo(state)(a1)
	srli	a4, a2, 15
	slli	a3, a0, 17
	or	a4, a4, a3
	slli	a3, a2, 17
	xor	a0, a0, a4
	xor	a2, a2, a3
	sw	a2, %lo(state)(a1)
	sw	a0, %lo(state+4)(a1)
	lw	a0, %lo(state)(a1)
	lw	a1, %lo(state+4)(a1)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end5:
	.size	next, .Lfunc_end5-next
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
.Lfunc_end6:
	.size	print, .Lfunc_end6-print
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
.Lfunc_end7:
	.size	sys3, .Lfunc_end7-sys3
                                        # -- End function
	.type	as,@object                      # @as
	.local	as
	.comm	as,4800,8
	.type	bs,@object                      # @bs
	.local	bs
	.comm	bs,4800,8
	.type	cs,@object                      # @cs
	.local	cs
	.comm	cs,4800,8
	.type	fa,@object                      # @fa
	.local	fa
	.comm	fa,2400,4
	.type	fb,@object                      # @fb
	.local	fb
	.comm	fb,2400,4
	.type	fc,@object                      # @fc
	.local	fc
	.comm	fc,2400,4
	.type	state,@object                   # @state
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0
state:
	.quad	-7046029254386353131            # 0x9e3779b97f4a7c15
	.size	state, 8

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym pick
	.addrsig_sym mix
	.addrsig_sym bits
	.addrsig_sym print_num
	.addrsig_sym next
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym as
	.addrsig_sym bs
	.addrsig_sym cs
	.addrsig_sym fa
	.addrsig_sym fb
	.addrsig_sym fc
	.addrsig_sym state

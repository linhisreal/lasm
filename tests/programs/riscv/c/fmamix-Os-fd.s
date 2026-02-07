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
	sw	s1, 132(sp)                     # 4-byte Folded Spill
	sw	s2, 128(sp)                     # 4-byte Folded Spill
	sw	s3, 124(sp)                     # 4-byte Folded Spill
	sw	s4, 120(sp)                     # 4-byte Folded Spill
	sw	s5, 116(sp)                     # 4-byte Folded Spill
	sw	s6, 112(sp)                     # 4-byte Folded Spill
	sw	s7, 108(sp)                     # 4-byte Folded Spill
	sw	s8, 104(sp)                     # 4-byte Folded Spill
	sw	s9, 100(sp)                     # 4-byte Folded Spill
	sw	s10, 96(sp)                     # 4-byte Folded Spill
	li	s10, 0
	li	a6, -1
	lui	s3, 524544
	addi	s3, s3, -1
	lui	a1, %hi(state)
	lw	a3, %lo(state+4)(a1)
	lw	a2, %lo(state)(a1)
	lui	a1, %hi(fc)
	addi	s4, a1, %lo(fc)
	lui	a1, %hi(fb)
	addi	s5, a1, %lo(fb)
	lui	a1, %hi(fa)
	addi	s6, a1, %lo(fa)
	lui	a1, %hi(cs)
	addi	s7, a1, %lo(cs)
	lui	a1, %hi(bs)
	addi	s8, a1, %lo(bs)
	lui	a1, %hi(as)
	addi	s9, a1, %lo(as)
	li	a7, 205
	li	t0, 80
	lui	t1, 699056
	lui	t2, 524288
	li	t3, 40
	li	t4, 600
	li	t5, 41
	li	t6, 100
	li	s2, 1
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	srli	a1, a2, 19
	slli	a4, a3, 13
	or	a1, a1, a4
	slli	a4, a2, 13
	xor	a1, a1, a3
	xor	a2, a2, a4
	srli	a3, a2, 7
	slli	a4, a1, 25
	or	a3, a3, a4
	srli	a4, a1, 7
	xor	a2, a2, a3
	xor	a1, a1, a4
	slli	a3, a1, 17
	srli	a4, a2, 15
	or	a3, a3, a4
	slli	a4, a2, 17
	xor	a2, a2, a4
	xor	a1, a1, a3
	srli	a3, a1, 24
	mul	a4, a3, a7
	srli	a4, a4, 14
	mul	a4, a4, t0
	sub	a3, a3, a4
	andi	a3, a3, 255
	addi	a3, a3, 983
	and	a4, a2, a6
	and	a5, a1, s3
	slli	a3, a3, 20
	or	a5, a5, a3
	sw	a4, 0(s9)
	sw	a5, 4(s9)
	srli	a3, a2, 19
	slli	s0, a1, 13
	or	a3, a3, s0
	slli	s0, a2, 13
	xor	a1, a1, a3
	xor	a2, a2, s0
	srli	a3, a2, 7
	slli	s0, a1, 25
	or	a3, a3, s0
	srli	s0, a1, 7
	xor	a2, a2, a3
	xor	a1, a1, s0
	slli	a3, a1, 17
	srli	s0, a2, 15
	or	a3, a3, s0
	slli	s0, a2, 17
	xor	a2, a2, s0
	xor	a3, a3, a1
	srli	a1, a3, 24
	mul	s0, a1, a7
	srli	s0, s0, 14
	mul	s0, s0, t0
	sub	a1, a1, s0
	andi	a1, a1, 255
	addi	a1, a1, 983
	and	s1, a2, a6
	and	s0, a3, s3
	slli	a1, a1, 20
	or	a1, a1, s0
	sw	s1, 0(s8)
	slli	s0, s10, 16
	mulhu	s0, s0, t1
	srli	s0, s0, 17
	slli	a0, s0, 1
	sub	s0, s10, s0
	sub	s0, s0, a0
	slli	s0, s0, 16
	sw	a1, 4(s8)
	beqz	s0, .LBB0_7
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	srli	s0, s0, 16
	li	a4, 8
	beq	s0, s2, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_1 Depth=1
	li	a4, 180
.LBB0_4:                                #   in Loop: Header=BB0_1 Depth=1
	li	a5, 1019
	beq	s0, s2, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_1 Depth=1
	li	a5, 933
.LBB0_6:                                #   in Loop: Header=BB0_1 Depth=1
	srli	a0, a2, 19
	slli	a1, a3, 13
	or	a0, a0, a1
	slli	a1, a2, 13
	xor	a0, a0, a3
	xor	a1, a1, a2
	srli	a2, a1, 7
	slli	a3, a0, 25
	or	a2, a2, a3
	srli	a3, a0, 7
	xor	a1, a1, a2
	xor	a0, a0, a3
	slli	a2, a0, 17
	srli	a3, a1, 15
	or	a3, a3, a2
	slli	a2, a1, 17
	xor	a2, a2, a1
	xor	a3, a3, a0
	srli	a0, a3, 24
	remu	a0, a0, a4
	add	a0, a0, a5
	and	a1, a3, s3
	and	a4, a2, a6
	slli	a0, a0, 20
	sw	a4, 64(sp)
	or	a0, a0, a1
	sw	a0, 68(sp)
	fld	fa5, 64(sp)
	j	.LBB0_8
.LBB0_7:                                #   in Loop: Header=BB0_1 Depth=1
	sw	s1, 56(sp)
	sw	a1, 60(sp)
	fld	fa5, 56(sp)
	sw	a4, 48(sp)
	xor	a0, a5, t2
	sw	a0, 52(sp)
	fld	fa4, 48(sp)
	fmul.d	fa5, fa4, fa5
.LBB0_8:                                #   in Loop: Header=BB0_1 Depth=1
	fsd	fa5, 0(s7)
	srli	a0, a2, 19
	slli	a1, a3, 13
	or	a0, a0, a1
	slli	a1, a2, 13
	xor	a0, a0, a3
	xor	a1, a1, a2
	srli	a2, a1, 7
	slli	a3, a0, 25
	or	a2, a2, a3
	srli	a3, a0, 7
	xor	a1, a1, a2
	xor	a0, a0, a3
	slli	a2, a0, 17
	srli	a3, a1, 15
	or	a2, a2, a3
	slli	a3, a1, 17
	xor	a1, a1, a3
	xor	a0, a0, a2
	srli	a2, a0, 24
	mul	a3, a2, a7
	srli	a3, a3, 13
	mul	a3, a3, t3
	sub	a2, a2, a3
	andi	a2, a2, 255
	addi	a2, a2, 1003
	and	a3, a0, s3
	and	a4, a1, a6
	slli	a2, a2, 20
	sw	a4, 40(sp)
	or	a2, a2, a3
	sw	a2, 44(sp)
	fld	fa5, 40(sp)
	fcvt.s.d	fa5, fa5
	fsw	fa5, 0(s6)
	srli	a2, a1, 19
	slli	a3, a0, 13
	or	a2, a2, a3
	slli	a3, a1, 13
	xor	a0, a0, a2
	xor	a1, a1, a3
	srli	a2, a1, 7
	slli	a3, a0, 25
	or	a2, a2, a3
	srli	a3, a0, 7
	xor	a1, a1, a2
	xor	a0, a0, a3
	slli	a2, a0, 17
	srli	a3, a1, 15
	or	a3, a3, a2
	slli	a2, a1, 17
	xor	a2, a2, a1
	xor	a3, a3, a0
	srli	a0, a3, 24
	mul	a1, a0, a7
	srli	a1, a1, 13
	mul	a1, a1, t3
	sub	a0, a0, a1
	andi	a0, a0, 255
	addi	a0, a0, 1003
	and	a1, a3, s3
	and	a4, a2, a6
	slli	a0, a0, 20
	sw	a4, 32(sp)
	or	a0, a0, a1
	sw	a0, 36(sp)
	fld	fa4, 32(sp)
	fcvt.s.d	fa4, fa4
	andi	a0, s10, 1
	fsw	fa4, 0(s5)
	bnez	a0, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_1 Depth=1
	fneg.s	fa5, fa5
	fmul.s	fa5, fa5, fa4
	j	.LBB0_11
.LBB0_10:                               #   in Loop: Header=BB0_1 Depth=1
	srli	a0, a2, 19
	slli	a1, a3, 13
	or	a0, a0, a1
	slli	a1, a2, 13
	xor	a0, a0, a3
	xor	a1, a1, a2
	srli	a2, a1, 7
	slli	a3, a0, 25
	or	a2, a2, a3
	srli	a3, a0, 7
	xor	a1, a1, a2
	xor	a0, a0, a3
	slli	a2, a0, 17
	srli	a3, a1, 15
	or	a3, a3, a2
	slli	a2, a1, 17
	xor	a2, a2, a1
	xor	a3, a3, a0
	srli	a0, a3, 24
	mul	a1, a0, t5
	srli	a1, a1, 12
	mul	a1, a1, t6
	sub	a0, a0, a1
	andi	a0, a0, 255
	addi	a0, a0, 973
	and	a1, a3, s3
	and	a4, a2, a6
	slli	a0, a0, 20
	sw	a4, 24(sp)
	or	a0, a0, a1
	sw	a0, 28(sp)
	fld	fa5, 24(sp)
	fcvt.s.d	fa5, fa5
.LBB0_11:                               #   in Loop: Header=BB0_1 Depth=1
	fsw	fa5, 0(s4)
	addi	s10, s10, 1
	addi	s4, s4, 4
	addi	s5, s5, 4
	addi	s6, s6, 4
	addi	s7, s7, 8
	addi	s8, s8, 8
	addi	s9, s9, 8
	bne	s10, t4, .LBB0_1
# %bb.12:
	li	s2, 256
	li	s3, 435
	lui	a0, %hi(state)
	sw	a2, %lo(state)(a0)
	sw	a3, %lo(state+4)(a0)
	lui	a0, %hi(fc)
	addi	a0, a0, %lo(fc)
	lui	a1, %hi(fb)
	addi	a7, a1, %lo(fb)
	lui	a2, %hi(fa)
	addi	t0, a2, %lo(fa)
	lui	a3, %hi(cs)
	addi	t1, a3, %lo(cs)
	lui	a4, %hi(bs)
	addi	a4, a4, %lo(bs)
	lui	a5, %hi(as)
	addi	a5, a5, %lo(as)
	lui	s1, 835370
	addi	s6, s1, -796
	lui	s1, 541218
	addi	s0, s1, 805
	addi	s1, a0, 2047
	addi	a6, s1, 353
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	fld	fa5, 0(a5)
	fld	fa4, 0(a4)
	fld	fa3, 0(t1)
	fmadd.d	fa2, fa5, fa4, fa3
	fsd	fa2, 8(sp)
	lw	s1, 12(sp)
	lw	a1, 8(sp)
	xor	s1, s6, s1
	xor	a1, a1, s0
	mul	s0, a1, s2
	mulhu	a2, a1, s3
	add	a2, a2, s0
	mul	s1, s1, s3
	fnmsub.d	fa3, fa5, fa4, fa3
	fsd	fa3, 0(sp)
	lw	s0, 4(sp)
	lw	a3, 0(sp)
	add	a2, a2, s1
	mul	a1, a1, s3
	xor	a2, a2, s0
	xor	a1, a1, a3
	mul	a3, a1, s2
	mulhu	s1, a1, s3
	add	a3, a3, s1
	mul	a2, a2, s3
	fcvt.d.w	fa3, zero
	fmadd.d	fa5, fa5, fa4, fa3
	fsd	fa5, 16(sp)
	lw	s1, 20(sp)
	lw	s0, 16(sp)
	add	a2, a2, a3
	mul	a1, a1, s3
	xor	a2, a2, s1
	xor	a1, a1, s0
	mul	a2, a2, s3
	mul	a3, a1, s2
	mulhu	s1, a1, s3
	flw	fa5, 0(t0)
	flw	fa4, 0(a7)
	flw	fa3, 0(a0)
	add	a3, a3, s1
	add	a2, a2, a3
	mul	a1, a1, s3
	fmadd.s	fa5, fa5, fa4, fa3
	fmv.x.w	a3, fa5
	xor	a1, a1, a3
	mul	a3, a1, s2
	mulhu	s1, a1, s3
	add	a3, a3, s1
	mul	s6, a2, s3
	add	s6, s6, a3
	mul	s0, a1, s3
	addi	a0, a0, 4
	addi	a7, a7, 4
	addi	t0, t0, 4
	addi	t1, t1, 8
	addi	a4, a4, 8
	addi	a5, a5, 8
	bne	a0, a6, .LBB0_13
# %bb.14:
	li	s5, 10
	sb	s5, 95(sp)
	li	s4, -23
	addi	s1, sp, 94
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s6
	li	a3, 0
	call	__udivdi3
	seqz	a2, s6
	mul	a3, a0, s5
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s4, s4, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s6, a1
	beqz	a2, .LBB0_15
# %bb.16:
	addi	a2, s4, 24
	addi	a0, sp, 72
	sub	a1, a0, s4
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(cs)
	addi	a0, a0, %lo(cs)
	lui	a1, %hi(bs)
	addi	a1, a1, %lo(bs)
	lui	a2, %hi(as)
	addi	a2, a2, %lo(as)
	lui	a3, %hi(.LCPI0_0)
	fld	fa5, %lo(.LCPI0_0)(a3)
	lui	a3, 1
	addi	a3, a3, 704
	add	a3, a3, a0
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	fld	fa4, 0(a2)
	fld	fa3, 0(a0)
	fld	fa2, 0(a1)
	fmul.d	fa3, fa3, fa5
	fmadd.d	fa4, fa4, fa2, fa3
	fsd	fa4, 0(a0)
	addi	a0, a0, 8
	addi	a1, a1, 8
	addi	a2, a2, 8
	bne	a0, a3, .LBB0_17
# %bb.18:
	li	s0, 0
	li	s1, 0
	lui	a0, %hi(cs)
	addi	a0, a0, %lo(cs)
	lui	a1, 1
	addi	a1, a1, 704
	add	a1, a1, a0
.LBB0_19:                               # =>This Inner Loop Header: Depth=1
	lw	a2, 4(a0)
	lw	a3, 0(a0)
	xor	a2, a2, s1
	xor	a3, a3, s0
	mul	a4, a3, s2
	mulhu	a5, a3, s3
	add	a4, a4, a5
	mul	s1, a2, s3
	add	s1, s1, a4
	addi	a0, a0, 8
	mul	s0, a3, s3
	bne	a0, a1, .LBB0_19
# %bb.20:
	li	s3, 10
	sb	s3, 95(sp)
	li	s2, -23
	addi	s4, sp, 94
.LBB0_21:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s1
	li	a3, 0
	call	__udivdi3
	seqz	a2, s1
	mul	a3, a0, s3
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s4)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s2, s2, 1
	addi	s4, s4, -1
	mv	s0, a0
	mv	s1, a1
	beqz	a2, .LBB0_21
# %bb.22:
	addi	a2, s2, 24
	addi	a0, sp, 72
	sub	a1, a0, s2
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	lw	ra, 140(sp)                     # 4-byte Folded Reload
	lw	s0, 136(sp)                     # 4-byte Folded Reload
	lw	s1, 132(sp)                     # 4-byte Folded Reload
	lw	s2, 128(sp)                     # 4-byte Folded Reload
	lw	s3, 124(sp)                     # 4-byte Folded Reload
	lw	s4, 120(sp)                     # 4-byte Folded Reload
	lw	s5, 116(sp)                     # 4-byte Folded Reload
	lw	s6, 112(sp)                     # 4-byte Folded Reload
	lw	s7, 108(sp)                     # 4-byte Folded Reload
	lw	s8, 104(sp)                     # 4-byte Folded Reload
	lw	s9, 100(sp)                     # 4-byte Folded Reload
	lw	s10, 96(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 144
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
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

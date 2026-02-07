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
	sw	s0, 140(sp)                     # 4-byte Folded Spill
	sw	s1, 136(sp)                     # 4-byte Folded Spill
	sw	s2, 132(sp)                     # 4-byte Folded Spill
	sw	s3, 128(sp)                     # 4-byte Folded Spill
	sw	s4, 124(sp)                     # 4-byte Folded Spill
	sw	s5, 120(sp)                     # 4-byte Folded Spill
	sw	s6, 116(sp)                     # 4-byte Folded Spill
	sw	s7, 112(sp)                     # 4-byte Folded Spill
	sw	s8, 108(sp)                     # 4-byte Folded Spill
	sw	s9, 104(sp)                     # 4-byte Folded Spill
	sw	s10, 100(sp)                    # 4-byte Folded Spill
	li	s10, 0
	li	a6, -1
	lui	a7, 524544
	addi	a7, a7, -1
	lui	a1, %hi(state)
	lw	s0, %lo(state+4)(a1)
	lw	s1, %lo(state)(a1)
	lui	a1, %hi(fc)
	addi	t0, a1, %lo(fc)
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
	li	t1, 205
	li	t2, 80
	lui	t3, 699056
	lui	t4, 524288
	li	t5, 40
	li	t6, 600
	li	s2, 41
	li	s3, 100
	li	s4, 1
	j	.LBB0_3
.LBB0_1:                                #   in Loop: Header=BB0_3 Depth=1
	fneg.s	fa5, fa5
	fmul.s	fa5, fa5, fa4
.LBB0_2:                                #   in Loop: Header=BB0_3 Depth=1
	fsw	fa5, 0(t0)
	addi	s10, s10, 1
	addi	t0, t0, 4
	addi	s5, s5, 4
	addi	s6, s6, 4
	addi	s7, s7, 8
	addi	s8, s8, 8
	addi	s9, s9, 8
	beq	s10, t6, .LBB0_12
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	srli	a1, s1, 19
	slli	a2, s0, 13
	or	a1, a1, a2
	slli	a2, s1, 13
	xor	a1, a1, s0
	xor	a2, a2, s1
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
	mul	a4, a3, t1
	srli	a4, a4, 14
	mul	a4, a4, t2
	sub	a3, a3, a4
	andi	a3, a3, 255
	addi	a3, a3, 983
	and	a4, a2, a6
	and	a5, a1, a7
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
	xor	s0, s0, a2
	xor	s1, a3, a1
	srli	a1, s1, 24
	mul	a2, a1, t1
	srli	a2, a2, 14
	mul	a2, a2, t2
	sub	a1, a1, a2
	andi	a1, a1, 255
	addi	a1, a1, 983
	and	a3, s0, a6
	and	a2, s1, a7
	slli	a1, a1, 20
	or	a2, a2, a1
	sw	a3, 0(s8)
	slli	a1, s10, 16
	mulhu	a1, a1, t3
	srli	a1, a1, 17
	slli	a0, a1, 1
	sub	a1, s10, a1
	sub	a1, a1, a0
	slli	a1, a1, 16
	sw	a2, 4(s8)
	beqz	a1, .LBB0_9
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	srli	a1, a1, 16
	li	a4, 8
	beq	a1, s4, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_3 Depth=1
	li	a4, 180
.LBB0_6:                                #   in Loop: Header=BB0_3 Depth=1
	li	a5, 1019
	beq	a1, s4, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_3 Depth=1
	li	a5, 933
.LBB0_8:                                #   in Loop: Header=BB0_3 Depth=1
	srli	a0, s0, 19
	slli	a1, s1, 13
	or	a0, a0, a1
	slli	a1, s0, 13
	xor	a0, a0, s1
	xor	a1, a1, s0
	srli	a2, a1, 7
	slli	a3, a0, 25
	or	a2, a2, a3
	srli	a3, a0, 7
	xor	a1, a1, a2
	xor	a0, a0, a3
	slli	a2, a0, 17
	srli	a3, a1, 15
	or	a2, a2, a3
	slli	s0, a1, 17
	xor	s0, s0, a1
	xor	s1, a2, a0
	srli	a0, s1, 24
	remu	a0, a0, a4
	add	a0, a0, a5
	and	a1, s1, a7
	and	a2, s0, a6
	slli	a0, a0, 20
	sw	a2, 64(sp)
	or	a0, a0, a1
	sw	a0, 68(sp)
	fld	fa5, 64(sp)
	j	.LBB0_10
.LBB0_9:                                #   in Loop: Header=BB0_3 Depth=1
	sw	a3, 56(sp)
	sw	a2, 60(sp)
	fld	fa5, 56(sp)
	sw	a4, 48(sp)
	xor	a0, a5, t4
	sw	a0, 52(sp)
	fld	fa4, 48(sp)
	fmul.d	fa5, fa4, fa5
.LBB0_10:                               #   in Loop: Header=BB0_3 Depth=1
	fsd	fa5, 0(s7)
	srli	a0, s0, 19
	slli	a1, s1, 13
	or	a0, a0, a1
	slli	a1, s0, 13
	xor	a0, a0, s1
	xor	a1, a1, s0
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
	mul	a3, a2, t1
	srli	a3, a3, 13
	mul	a3, a3, t5
	sub	a2, a2, a3
	andi	a2, a2, 255
	addi	a2, a2, 1003
	and	a3, a0, a7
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
	or	a2, a2, a3
	slli	s1, a1, 17
	xor	s1, s1, a1
	xor	s0, a2, a0
	srli	a0, s0, 24
	mul	a1, a0, t1
	srli	a1, a1, 13
	mul	a1, a1, t5
	sub	a0, a0, a1
	andi	a0, a0, 255
	addi	a0, a0, 1003
	and	a1, s0, a7
	and	a2, s1, a6
	slli	a0, a0, 20
	sw	a2, 32(sp)
	or	a0, a0, a1
	sw	a0, 36(sp)
	fld	fa4, 32(sp)
	fcvt.s.d	fa4, fa4
	andi	a0, s10, 1
	fsw	fa4, 0(s5)
	beqz	a0, .LBB0_1
# %bb.11:                               #   in Loop: Header=BB0_3 Depth=1
	srli	a0, s1, 19
	slli	a1, s0, 13
	or	a0, a0, a1
	slli	a1, s1, 13
	xor	a0, a0, s0
	xor	a1, a1, s1
	srli	a2, a1, 7
	slli	a3, a0, 25
	or	a2, a2, a3
	srli	a3, a0, 7
	xor	a1, a1, a2
	xor	a0, a0, a3
	slli	a2, a0, 17
	srli	a3, a1, 15
	or	a2, a2, a3
	slli	s1, a1, 17
	xor	s1, s1, a1
	xor	s0, a2, a0
	srli	a0, s0, 24
	mul	a1, a0, s2
	srli	a1, a1, 12
	mul	a1, a1, s3
	sub	a0, a0, a1
	andi	a0, a0, 255
	addi	a0, a0, 973
	and	a1, s0, a7
	and	a2, s1, a6
	slli	a0, a0, 20
	sw	a2, 24(sp)
	or	a0, a0, a1
	sw	a0, 28(sp)
	fld	fa5, 24(sp)
	fcvt.s.d	fa5, fa5
	j	.LBB0_2
.LBB0_12:
	li	a6, 256
	li	t0, 435
	lui	a0, %hi(state)
	sw	s1, %lo(state)(a0)
	sw	s0, %lo(state+4)(a0)
	lui	a0, %hi(fc)
	addi	a0, a0, %lo(fc)
	lui	a1, %hi(fb)
	addi	t1, a1, %lo(fb)
	lui	a2, %hi(fa)
	addi	t2, a2, %lo(fa)
	lui	a3, %hi(cs)
	addi	t3, a3, %lo(cs)
	lui	a3, %hi(bs)
	addi	s1, a3, %lo(bs)
	lui	a3, %hi(as)
	addi	s0, a3, %lo(as)
	lui	a3, 835370
	addi	a2, a3, -796
	lui	a3, 541218
	addi	a3, a3, 805
	addi	a1, a0, 2047
	addi	a7, a1, 353
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	fld	fa5, 0(s0)
	fld	fa4, 0(s1)
	fld	fa3, 0(t3)
	fmadd.d	fa2, fa5, fa4, fa3
	fsd	fa2, 8(sp)
	lw	a1, 12(sp)
	lw	a4, 8(sp)
	xor	a1, a1, a2
	xor	a3, a3, a4
	mul	a2, a3, a6
	mulhu	a4, a3, t0
	add	a2, a2, a4
	mul	a1, a1, t0
	fnmsub.d	fa3, fa5, fa4, fa3
	fsd	fa3, 0(sp)
	lw	a4, 4(sp)
	lw	a5, 0(sp)
	add	a1, a1, a2
	mul	a2, a3, t0
	xor	a1, a1, a4
	xor	a2, a2, a5
	mul	a3, a2, a6
	mulhu	a4, a2, t0
	add	a3, a3, a4
	mul	a1, a1, t0
	fcvt.d.w	fa3, zero
	fmadd.d	fa5, fa5, fa4, fa3
	fsd	fa5, 16(sp)
	lw	a4, 20(sp)
	lw	a5, 16(sp)
	add	a1, a1, a3
	mul	a2, a2, t0
	xor	a1, a1, a4
	xor	a2, a2, a5
	mul	a1, a1, t0
	mul	a3, a2, a6
	mulhu	a4, a2, t0
	flw	fa5, 0(t2)
	flw	fa4, 0(t1)
	flw	fa3, 0(a0)
	add	a3, a3, a4
	add	a1, a1, a3
	mul	a2, a2, t0
	fmadd.s	fa5, fa5, fa4, fa3
	fmv.x.w	a3, fa5
	xor	a3, a3, a2
	mul	a2, a3, a6
	mulhu	a4, a3, t0
	add	a2, a2, a4
	mul	a1, a1, t0
	add	a2, a2, a1
	mul	a3, a3, t0
	addi	a0, a0, 4
	addi	t1, t1, 4
	addi	t2, t2, 4
	addi	t3, t3, 8
	addi	s1, s1, 8
	addi	s0, s0, 8
	bne	a0, a7, .LBB0_13
# %bb.14:
	li	a0, 10
	sb	a0, 99(sp)
	li	t2, -23
	addi	a1, sp, 98
	lui	a5, 838861
	addi	t1, a5, -819
	addi	a7, a5, -820
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a3, 1
	slli	a4, a2, 31
	or	a4, a4, s1
	srli	a5, a2, 1
	add	s1, a4, a5
	sltu	s0, s1, a4
	add	s0, s0, s1
	mulhu	s1, s0, t1
	srli	a0, s1, 2
	andi	s1, s1, -4
	add	a0, a0, s1
	sub	s0, s0, a0
	sub	a0, a4, s0
	mul	t3, a0, a7
	mulhu	s1, a0, t1
	add	t3, t3, s1
	sltu	a4, a4, s0
	sub	a5, a5, a4
	mul	a4, a5, t1
	seqz	a2, a2
	add	a4, a4, t3
	slli	a5, a0, 1
	sub	a5, a3, a5
	sltiu	a3, a3, 10
	mul	a0, a0, t1
	ori	a5, a5, 48
	sb	a5, 0(a1)
	and	a5, a2, a3
	addi	t2, t2, 1
	addi	a1, a1, -1
	mv	a3, a0
	mv	a2, a4
	beqz	a5, .LBB0_15
# %bb.16:
	addi	a2, t2, 24
	addi	a0, sp, 76
	sub	a1, a0, t2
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
	li	a0, 0
	li	s0, 0
	lui	a2, %hi(cs)
	addi	a2, a2, %lo(cs)
	lui	a3, 1
	addi	a3, a3, 704
	add	a3, a3, a2
.LBB0_19:                               # =>This Inner Loop Header: Depth=1
	lw	a1, 4(a2)
	lw	a4, 0(a2)
	xor	a1, a1, s0
	xor	a0, a0, a4
	mul	a4, a0, a6
	mulhu	a5, a0, t0
	add	a4, a4, a5
	mul	s0, a1, t0
	add	s0, s0, a4
	addi	a2, a2, 8
	mul	a0, a0, t0
	bne	a2, a3, .LBB0_19
# %bb.20:
	li	a2, 10
	sb	a2, 99(sp)
	li	t0, -23
	addi	a2, sp, 98
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_21:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	a1, s0, 31
	or	a1, a1, s1
	srli	a5, s0, 1
	add	s1, a1, a5
	sltu	a4, s1, a1
	add	a4, a4, s1
	mulhu	s1, a4, a7
	srli	a3, s1, 2
	andi	s1, s1, -4
	add	a3, a3, s1
	sub	a4, a4, a3
	sub	a3, a1, a4
	mul	t1, a3, a6
	mulhu	s1, a3, a7
	add	t1, t1, s1
	sltu	a1, a1, a4
	sub	a5, a5, a1
	mul	a1, a5, a7
	seqz	a4, s0
	add	s0, t1, a1
	slli	a1, a3, 1
	sub	a1, a0, a1
	sltiu	a0, a0, 10
	mul	a3, a3, a7
	ori	a1, a1, 48
	sb	a1, 0(a2)
	and	a4, a4, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a3
	beqz	a4, .LBB0_21
# %bb.22:
	addi	a2, t0, 24
	addi	a0, sp, 76
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	lw	s0, 140(sp)                     # 4-byte Folded Reload
	lw	s1, 136(sp)                     # 4-byte Folded Reload
	lw	s2, 132(sp)                     # 4-byte Folded Reload
	lw	s3, 128(sp)                     # 4-byte Folded Reload
	lw	s4, 124(sp)                     # 4-byte Folded Reload
	lw	s5, 120(sp)                     # 4-byte Folded Reload
	lw	s6, 116(sp)                     # 4-byte Folded Reload
	lw	s7, 112(sp)                     # 4-byte Folded Reload
	lw	s8, 108(sp)                     # 4-byte Folded Reload
	lw	s9, 104(sp)                     # 4-byte Folded Reload
	lw	s10, 100(sp)                    # 4-byte Folded Reload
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

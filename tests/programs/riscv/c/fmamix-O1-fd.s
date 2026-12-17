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
	addi	sp, sp, -176
	sw	ra, 172(sp)                     # 4-byte Folded Spill
	sw	s0, 168(sp)                     # 4-byte Folded Spill
	sw	s1, 164(sp)                     # 4-byte Folded Spill
	sw	s2, 160(sp)                     # 4-byte Folded Spill
	sw	s3, 156(sp)                     # 4-byte Folded Spill
	sw	s4, 152(sp)                     # 4-byte Folded Spill
	sw	s5, 148(sp)                     # 4-byte Folded Spill
	sw	s6, 144(sp)                     # 4-byte Folded Spill
	sw	s7, 140(sp)                     # 4-byte Folded Spill
	sw	s8, 136(sp)                     # 4-byte Folded Spill
	sw	s9, 132(sp)                     # 4-byte Folded Spill
	sw	s10, 128(sp)                    # 4-byte Folded Spill
	sw	s11, 124(sp)                    # 4-byte Folded Spill
	li	s9, 0
	li	s10, 0
	li	s2, -1
	lui	s3, 524544
	addi	s3, s3, -1
	lui	a0, %hi(state)
	lw	s5, %lo(state+4)(a0)
	lw	s4, %lo(state)(a0)
	lui	a0, %hi(cs)
	addi	s6, a0, %lo(cs)
	lui	a0, %hi(bs)
	addi	s7, a0, %lo(bs)
	lui	a0, %hi(as)
	addi	s8, a0, %lo(as)
	lui	a0, 699051
	addi	a0, a0, -1365
	sw	a0, 20(sp)                      # 4-byte Folded Spill
	lui	a0, 209715
	addi	s11, a0, 820
	lui	a0, %hi(fa)
	addi	a0, a0, %lo(fa)
	sw	a0, 16(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(fb)
	addi	a0, a0, %lo(fb)
	sw	a0, 12(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(fc)
	addi	a0, a0, %lo(fc)
	sw	a0, 8(sp)                       # 4-byte Folded Spill
	j	.LBB0_3
.LBB0_1:                                #   in Loop: Header=BB0_3 Depth=1
	fneg.s	fa5, fa5
	fmul.s	fa5, fa5, fa4
.LBB0_2:                                #   in Loop: Header=BB0_3 Depth=1
	lw	a0, 8(sp)                       # 4-byte Folded Reload
	add	a0, a0, s9
	fsw	fa5, 0(a0)
	addi	s10, s10, 1
	addi	s9, s9, 4
	addi	s6, s6, 8
	addi	s7, s7, 8
	addi	s8, s8, 8
	li	a0, 600
	beq	s10, a0, .LBB0_12
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	lw	a0, 20(sp)                      # 4-byte Folded Reload
	mulhu	a0, s10, a0
	srli	a0, a0, 1
	li	a1, 12
	mul	a6, a0, a1
	srli	a1, s4, 19
	slli	a2, s5, 13
	or	a1, a1, a2
	slli	a2, s4, 13
	xor	a1, a1, s5
	xor	a2, a2, s4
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
	xor	a4, a4, a2
	xor	a2, a3, a1
	srli	a1, a2, 28
	mulhu	a3, a1, s11
	slli	a5, a3, 2
	or	a3, a3, a5
	sub	a3, a1, a3
	and	a0, a4, s2
	and	a5, a2, s3
	slli	a3, a3, 24
	srli	a1, a2, 4
	lui	t0, 3840
	and	a1, a1, t0
	or	a1, a1, a3
	lui	a7, 251648
	add	a1, a1, a7
	or	a3, a1, a5
	sw	a0, 0(s8)
	sw	a3, 4(s8)
	srli	a1, a4, 19
	slli	a5, a2, 13
	or	a1, a1, a5
	slli	a5, a4, 13
	xor	a1, a1, a2
	xor	a4, a4, a5
	srli	a2, a4, 7
	slli	a5, a1, 25
	or	a2, a2, a5
	srli	a5, a1, 7
	xor	a2, a2, a4
	xor	a5, a5, a1
	slli	a1, a5, 17
	srli	a4, a2, 15
	or	a4, a4, a1
	slli	a1, a2, 17
	xor	a1, a1, a2
	xor	s0, a4, a5
	srli	a2, s0, 28
	mulhu	a4, a2, s11
	slli	a5, a4, 2
	or	a4, a4, a5
	sub	a2, a2, a4
	and	a4, a1, s2
	and	a5, s0, s3
	slli	a2, a2, 24
	srli	s1, s0, 4
	and	s1, s1, t0
	or	a2, a2, s1
	add	a2, a2, a7
	or	a5, a5, a2
	sw	a4, 0(s7)
	sw	a5, 4(s7)
	bne	a6, s9, .LBB0_5
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	sw	a4, 80(sp)
	sw	a5, 84(sp)
	fld	fa5, 80(sp)
	sw	a0, 72(sp)
	lui	a0, 524288
	xor	a0, a0, a3
	sw	a0, 76(sp)
	fld	fa4, 72(sp)
	fmul.d	fa5, fa4, fa5
	j	.LBB0_10
.LBB0_5:                                #   in Loop: Header=BB0_3 Depth=1
	addi	s4, a6, 4
	li	a2, 8
	beq	s4, s9, .LBB0_7
# %bb.6:                                #   in Loop: Header=BB0_3 Depth=1
	li	a2, 180
.LBB0_7:                                #   in Loop: Header=BB0_3 Depth=1
	srli	a0, a1, 19
	slli	a3, s0, 13
	or	a0, a0, a3
	slli	a3, a1, 13
	xor	a0, a0, s0
	xor	a1, a1, a3
	srli	a3, a1, 7
	slli	a4, a0, 25
	or	a3, a3, a4
	srli	a4, a0, 7
	xor	s1, a3, a1
	xor	a0, a0, a4
	slli	a1, a0, 17
	srli	a3, s1, 15
	or	a1, a1, a3
	xor	s0, a1, a0
	srli	a0, s0, 24
	li	a1, 0
	li	a3, 0
	call	__umoddi3
	li	a2, 4
	beq	s4, s9, .LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_3 Depth=1
	li	a2, 90
.LBB0_9:                                #   in Loop: Header=BB0_3 Depth=1
	slli	a1, s1, 17
	xor	a1, a1, s1
	sub	a0, a0, a2
	and	a2, a1, s2
	and	a3, s0, s3
	slli	a0, a0, 20
	lui	a4, 261888
	or	a3, a3, a4
	sw	a2, 88(sp)
	add	a0, a0, a3
	sw	a0, 92(sp)
	fld	fa5, 88(sp)
.LBB0_10:                               #   in Loop: Header=BB0_3 Depth=1
	fsd	fa5, 0(s6)
	srli	a0, a1, 19
	slli	a2, s0, 13
	or	a0, a0, a2
	slli	a2, a1, 13
	xor	a0, a0, s0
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
	srli	a2, a0, 27
	mulhu	a3, a2, s11
	slli	a4, a3, 2
	sub	a2, a2, a3
	sub	a2, a2, a4
	and	a3, a0, s3
	and	a4, a1, s2
	slli	a2, a2, 23
	srli	a5, a0, 4
	lui	s1, 1792
	and	a5, a5, s1
	or	a2, a2, a5
	lui	a5, 256768
	add	a2, a2, a5
	sw	a4, 64(sp)
	or	a2, a2, a3
	sw	a2, 68(sp)
	fld	fa5, 64(sp)
	fcvt.s.d	fa5, fa5
	lw	a2, 16(sp)                      # 4-byte Folded Reload
	add	a2, a2, s9
	fsw	fa5, 0(a2)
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
	slli	a3, a1, 17
	xor	s4, a3, a1
	xor	s5, a2, a0
	srli	a0, s5, 27
	mulhu	a1, a0, s11
	slli	a2, a1, 2
	sub	a0, a0, a1
	sub	a0, a0, a2
	and	a1, s5, s3
	and	a2, s4, s2
	slli	a0, a0, 23
	srli	a3, s5, 4
	and	a3, a3, s1
	or	a0, a0, a3
	add	a0, a0, a5
	sw	a2, 56(sp)
	or	a0, a0, a1
	sw	a0, 60(sp)
	fld	fa4, 56(sp)
	fcvt.s.d	fa4, fa4
	lw	a0, 12(sp)                      # 4-byte Folded Reload
	add	a0, a0, s9
	andi	a1, s10, 1
	fsw	fa4, 0(a0)
	beqz	a1, .LBB0_1
# %bb.11:                               #   in Loop: Header=BB0_3 Depth=1
	srli	a0, s4, 19
	slli	a1, s5, 13
	or	a0, a0, a1
	slli	a1, s4, 13
	xor	a0, a0, s5
	xor	a1, a1, s4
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
	xor	s4, a3, a1
	xor	s5, a2, a0
	srli	a0, s5, 24
	li	a2, 100
	li	a1, 0
	li	a3, 0
	call	__umoddi3
	and	a1, s4, s2
	and	a2, s5, s3
	slli	a0, a0, 20
	sw	a1, 48(sp)
	lui	a1, 249088
	add	a2, a2, a1
	add	a0, a0, a2
	sw	a0, 52(sp)
	fld	fa5, 48(sp)
	fcvt.s.d	fa5, fa5
	j	.LBB0_2
.LBB0_12:
	li	a6, 256
	li	t0, 435
	lui	a0, %hi(state)
	sw	s4, %lo(state)(a0)
	sw	s5, %lo(state+4)(a0)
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
	fsd	fa2, 32(sp)
	lw	a1, 36(sp)
	lw	a4, 32(sp)
	xor	a1, a1, a2
	xor	a3, a3, a4
	mul	a2, a3, a6
	mulhu	a4, a3, t0
	add	a2, a2, a4
	mul	a1, a1, t0
	fnmsub.d	fa3, fa5, fa4, fa3
	fsd	fa3, 24(sp)
	lw	a4, 28(sp)
	lw	a5, 24(sp)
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
	fsd	fa5, 40(sp)
	lw	a4, 44(sp)
	lw	a5, 40(sp)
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
	sb	a0, 123(sp)
	li	t2, -23
	addi	a1, sp, 122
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
	addi	a0, sp, 100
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
	sb	a2, 123(sp)
	li	t0, -23
	addi	a2, sp, 122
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
	addi	a0, sp, 100
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	lw	ra, 172(sp)                     # 4-byte Folded Reload
	lw	s0, 168(sp)                     # 4-byte Folded Reload
	lw	s1, 164(sp)                     # 4-byte Folded Reload
	lw	s2, 160(sp)                     # 4-byte Folded Reload
	lw	s3, 156(sp)                     # 4-byte Folded Reload
	lw	s4, 152(sp)                     # 4-byte Folded Reload
	lw	s5, 148(sp)                     # 4-byte Folded Reload
	lw	s6, 144(sp)                     # 4-byte Folded Reload
	lw	s7, 140(sp)                     # 4-byte Folded Reload
	lw	s8, 136(sp)                     # 4-byte Folded Reload
	lw	s9, 132(sp)                     # 4-byte Folded Reload
	lw	s10, 128(sp)                    # 4-byte Folded Reload
	lw	s11, 124(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 176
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

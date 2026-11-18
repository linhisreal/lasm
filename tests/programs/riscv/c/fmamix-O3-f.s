# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_c2p0_zicsr2p0"
	.file	"fmamix.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	s0, 88(sp)                      # 4-byte Folded Spill
	sw	s1, 84(sp)                      # 4-byte Folded Spill
	sw	s2, 80(sp)                      # 4-byte Folded Spill
	sw	s3, 76(sp)                      # 4-byte Folded Spill
	sw	s4, 72(sp)                      # 4-byte Folded Spill
	sw	s5, 68(sp)                      # 4-byte Folded Spill
	sw	s6, 64(sp)                      # 4-byte Folded Spill
	sw	s7, 60(sp)                      # 4-byte Folded Spill
	sw	s8, 56(sp)                      # 4-byte Folded Spill
	sw	s9, 52(sp)                      # 4-byte Folded Spill
	sw	s10, 48(sp)                     # 4-byte Folded Spill
	sw	s11, 44(sp)                     # 4-byte Folded Spill
	fsw	fs0, 40(sp)                     # 4-byte Folded Spill
	li	s2, 0
	lui	s3, 524544
	addi	s3, s3, -1
	lui	a0, %hi(state)
	lw	s11, %lo(state+4)(a0)
	lw	s10, %lo(state)(a0)
	lui	a0, %hi(fc)
	addi	a1, a0, %lo(fc)
	lui	a0, %hi(fb)
	addi	s1, a0, %lo(fb)
	lui	a0, %hi(fa)
	addi	s6, a0, %lo(fa)
	lui	a0, %hi(cs)
	addi	s7, a0, %lo(cs)
	lui	a0, %hi(bs)
	addi	s8, a0, %lo(bs)
	lui	a0, %hi(as)
	addi	s9, a0, %lo(as)
	li	s4, 205
	li	s5, 40
	j	.LBB0_3
.LBB0_1:                                #   in Loop: Header=BB0_3 Depth=1
	fneg.s	fa5, fs0
	fmul.s	fa0, fa5, fa0
.LBB0_2:                                #   in Loop: Header=BB0_3 Depth=1
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	fsw	fa0, 0(a1)
	addi	s2, s2, 1
	addi	a1, a1, 4
	addi	s1, s1, 4
	addi	s6, s6, 4
	addi	s7, s7, 8
	addi	s8, s8, 8
	addi	s9, s9, 8
	li	a0, 600
	beq	s2, a0, .LBB0_12
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	sw	s1, 8(sp)                       # 4-byte Folded Spill
	sw	a1, 12(sp)                      # 4-byte Folded Spill
	srli	a0, s10, 19
	slli	a1, s11, 13
	or	a0, a0, a1
	slli	a1, s10, 13
	xor	a0, a0, s11
	xor	a1, a1, s10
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
	xor	a3, a3, a1
	xor	a2, a2, a0
	srli	a0, a2, 24
	li	a6, 205
	mul	a1, a0, a6
	srli	a1, a1, 14
	li	a7, 80
	mul	a1, a1, a7
	sub	a0, a0, a1
	andi	a0, a0, 255
	addi	a1, a0, 983
	li	s10, -1
	and	a0, a3, s10
	and	a4, a2, s3
	slli	a1, a1, 20
	or	a1, a1, a4
	sw	a0, 0(s9)
	sw	a1, 4(s9)
	srli	a4, a3, 19
	slli	a5, a2, 13
	or	a4, a4, a5
	slli	a5, a3, 13
	xor	a2, a2, a4
	xor	a3, a3, a5
	srli	a4, a3, 7
	slli	a5, a2, 25
	or	a4, a4, a5
	srli	a5, a2, 7
	xor	a3, a3, a4
	xor	a2, a2, a5
	slli	a4, a2, 17
	srli	a5, a3, 15
	or	a4, a4, a5
	slli	s1, a3, 17
	xor	s1, s1, a3
	xor	s0, a4, a2
	srli	a2, s0, 24
	mul	a3, a2, a6
	srli	a3, a3, 14
	mul	a3, a3, a7
	sub	a2, a2, a3
	andi	a2, a2, 255
	addi	a3, a2, 983
	and	a2, s1, s10
	and	a4, s0, s3
	slli	a3, a3, 20
	or	a3, a3, a4
	sw	a2, 0(s8)
	slli	a4, s2, 16
	lui	a5, 699056
	mulhu	a4, a4, a5
	srli	a4, a4, 17
	slli	a5, a4, 1
	sub	a4, s2, a4
	sub	a4, a4, a5
	slli	a4, a4, 16
	sw	a3, 4(s8)
	beqz	a4, .LBB0_9
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	srli	a2, a4, 16
	li	a0, 8
	li	a1, 1
	beq	a2, a1, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_3 Depth=1
	li	a0, 180
.LBB0_6:                                #   in Loop: Header=BB0_3 Depth=1
	li	a1, 1019
	li	a3, 1
	beq	a2, a3, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_3 Depth=1
	li	a1, 933
.LBB0_8:                                #   in Loop: Header=BB0_3 Depth=1
	srli	a2, s1, 19
	slli	a3, s0, 13
	or	a2, a2, a3
	slli	a3, s1, 13
	xor	a2, a2, s0
	xor	a3, a3, s1
	srli	a4, a3, 7
	slli	a5, a2, 25
	or	a4, a4, a5
	srli	a5, a2, 7
	xor	a3, a3, a4
	xor	a2, a2, a5
	slli	a4, a2, 17
	srli	a5, a3, 15
	or	a4, a4, a5
	slli	s1, a3, 17
	xor	s1, s1, a3
	xor	s0, a4, a2
	srli	a2, s0, 24
	remu	a0, a2, a0
	add	a1, a1, a0
	and	a0, s1, s10
	and	a2, s0, s3
	slli	a1, a1, 20
	or	a1, a1, a2
	j	.LBB0_10
.LBB0_9:                                #   in Loop: Header=BB0_3 Depth=1
	lui	a4, 524288
	xor	a1, a1, a4
	call	__muldf3
.LBB0_10:                               #   in Loop: Header=BB0_3 Depth=1
	sw	a0, 0(s7)
	sw	a1, 4(s7)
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
	slli	a3, a1, 17
	xor	s0, a3, a1
	xor	s1, a2, a0
	srli	a0, s1, 24
	mul	a1, a0, s4
	srli	a1, a1, 13
	mul	a1, a1, s5
	sub	a0, a0, a1
	andi	a0, a0, 255
	addi	a1, a0, 1003
	and	a0, s0, s10
	and	a2, s1, s3
	slli	a1, a1, 20
	or	a1, a1, a2
	call	__truncdfsf2
	fmv.s	fs0, fa0
	fsw	fa0, 0(s6)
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
	li	s0, -1
	xor	s10, a3, a1
	xor	s11, a2, a0
	srli	a0, s11, 24
	mul	a1, a0, s4
	srli	a1, a1, 13
	mul	a1, a1, s5
	sub	a0, a0, a1
	andi	a0, a0, 255
	addi	a1, a0, 1003
	and	a0, s10, s0
	and	a2, s11, s3
	slli	a1, a1, 20
	or	a1, a1, a2
	call	__truncdfsf2
	andi	a0, s2, 1
	lw	s1, 8(sp)                       # 4-byte Folded Reload
	fsw	fa0, 0(s1)
	beqz	a0, .LBB0_1
# %bb.11:                               #   in Loop: Header=BB0_3 Depth=1
	srli	a0, s10, 19
	slli	a1, s11, 13
	or	a0, a0, a1
	slli	a1, s10, 13
	xor	a0, a0, s11
	xor	a1, a1, s10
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
	xor	s10, a3, a1
	xor	s11, a2, a0
	srli	a0, s11, 24
	li	a1, 41
	mul	a1, a0, a1
	srli	a1, a1, 12
	li	a2, 100
	mul	a1, a1, a2
	sub	a0, a0, a1
	andi	a0, a0, 255
	addi	a1, a0, 973
	and	a0, s10, s0
	and	a2, s11, s3
	slli	a1, a1, 20
	or	a1, a1, a2
	call	__truncdfsf2
	j	.LBB0_2
.LBB0_12:
	lui	a0, %hi(state)
	sw	s10, %lo(state)(a0)
	sw	s11, %lo(state+4)(a0)
	lui	a0, %hi(fc)
	addi	s8, a0, %lo(fc)
	lui	a0, %hi(fb)
	addi	a4, a0, %lo(fb)
	lui	a0, %hi(fa)
	addi	a5, a0, %lo(fa)
	lui	a0, %hi(cs)
	addi	s11, a0, %lo(cs)
	lui	a0, %hi(bs)
	addi	s6, a0, %lo(bs)
	lui	a0, %hi(as)
	addi	s7, a0, %lo(as)
	lui	a0, 835370
	addi	s10, a0, -796
	lui	a0, 541218
	addi	s9, a0, 805
	addi	a0, s8, 2047
	addi	a0, a0, 353
	sw	a0, 0(sp)                       # 4-byte Folded Spill
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	sw	a5, 8(sp)                       # 4-byte Folded Spill
	sw	a4, 12(sp)                      # 4-byte Folded Spill
	lw	s4, 0(s7)
	lw	s5, 4(s7)
	lw	s2, 0(s6)
	lw	s3, 4(s6)
	lw	s0, 0(s11)
	lw	s1, 4(s11)
	mv	a0, s4
	mv	a1, s5
	mv	a2, s2
	mv	a3, s3
	mv	a4, s0
	mv	a5, s1
	call	fma
	xor	a1, s10, a1
	xor	a0, s9, a0
	li	a2, 256
	mul	a2, a0, a2
	li	s9, 435
	mulhu	a3, a0, s9
	add	a2, a2, a3
	mul	a1, a1, s9
	add	a1, a1, a2
	sw	a1, 4(sp)                       # 4-byte Folded Spill
	mul	s10, a0, s9
	lui	a0, 524288
	xor	a1, s5, a0
	mv	a0, s4
	mv	a2, s2
	mv	a3, s3
	mv	a4, s0
	mv	a5, s1
	call	fma
	lw	a2, 4(sp)                       # 4-byte Folded Reload
	xor	a1, a1, a2
	xor	a0, s10, a0
	li	a2, 256
	mul	a2, a0, a2
	mulhu	a3, a0, s9
	add	a2, a2, a3
	mul	a1, a1, s9
	add	s0, a2, a1
	mul	s1, a0, s9
	mv	a0, s4
	mv	a1, s5
	mv	a2, s2
	mv	a3, s3
	li	a4, 0
	li	a5, 0
	call	fma
	lw	a5, 8(sp)                       # 4-byte Folded Reload
	lw	a4, 12(sp)                      # 4-byte Folded Reload
	xor	a1, a1, s0
	xor	a0, a0, s1
	mul	a1, a1, s9
	li	s1, 256
	mul	a2, a0, s1
	mulhu	a3, a0, s9
	flw	fa5, 0(a5)
	flw	fa4, 0(a4)
	flw	fa3, 0(s8)
	add	a2, a2, a3
	add	a1, a1, a2
	mul	a0, a0, s9
	fmadd.s	fa5, fa5, fa4, fa3
	fmv.x.w	a2, fa5
	xor	a0, a0, a2
	mul	s10, a1, s9
	mul	a1, a0, s1
	mulhu	a2, a0, s9
	add	a1, a1, a2
	add	s10, s10, a1
	mul	s9, a0, s9
	addi	s8, s8, 4
	addi	a4, a4, 4
	addi	a5, a5, 4
	addi	s11, s11, 8
	addi	s6, s6, 8
	addi	s7, s7, 8
	lw	a0, 0(sp)                       # 4-byte Folded Reload
	bne	s8, a0, .LBB0_13
# %bb.14:
	li	a0, 10
	sb	a0, 39(sp)
	li	a0, -23
	addi	a1, sp, 38
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	srli	a4, s9, 1
	slli	a5, s10, 31
	or	a4, a4, a5
	srli	s1, s10, 1
	add	a5, a4, s1
	sltu	s0, a5, a4
	add	a5, a5, s0
	mulhu	s0, a5, a7
	srli	a3, s0, 2
	andi	s0, s0, -4
	add	a3, a3, s0
	sub	a5, a5, a3
	sub	a3, a4, a5
	mul	s0, a3, a6
	mulhu	a2, a3, a7
	add	a2, a2, s0
	sltu	a4, a4, a5
	sub	s1, s1, a4
	mul	a4, s1, a7
	seqz	a5, s10
	add	s10, a2, a4
	slli	a2, a3, 1
	sub	a2, s9, a2
	sltiu	a4, s9, 10
	mul	s9, a3, a7
	ori	a2, a2, 48
	sb	a2, 0(a1)
	and	a4, a4, a5
	addi	a0, a0, 1
	addi	a1, a1, -1
	beqz	a4, .LBB0_15
# %bb.16:
	addi	a2, a0, 24
	addi	a1, sp, 16
	sub	a1, a1, a0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(cs)
	addi	s0, a0, %lo(cs)
	lui	a0, %hi(bs)
	addi	s6, a0, %lo(bs)
	lui	a0, %hi(as)
	addi	s1, a0, %lo(as)
	lui	a0, 1
	addi	s7, a0, 704
	add	s7, s7, s0
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	lw	s4, 0(s1)
	lw	s5, 4(s1)
	lw	s2, 0(s6)
	lw	s3, 4(s6)
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	lui	a3, 261632
	li	a2, 0
	call	__muldf3
	mv	a4, a0
	mv	a5, a1
	mv	a0, s4
	mv	a1, s5
	mv	a2, s2
	mv	a3, s3
	call	fma
	sw	a0, 0(s0)
	sw	a1, 4(s0)
	addi	s0, s0, 8
	addi	s6, s6, 8
	addi	s1, s1, 8
	bne	s0, s7, .LBB0_17
# %bb.18:
	li	a0, 0
	li	s0, 0
	lui	a2, %hi(cs)
	addi	a2, a2, %lo(cs)
	lui	a3, 1
	addi	a3, a3, 704
	add	a3, a3, a2
	li	a6, 256
	li	s1, 435
.LBB0_19:                               # =>This Inner Loop Header: Depth=1
	lw	a1, 4(a2)
	lw	a4, 0(a2)
	xor	a1, a1, s0
	xor	a0, a0, a4
	mul	a4, a0, a6
	mulhu	a5, a0, s1
	add	a4, a4, a5
	mul	s0, a1, s1
	add	s0, s0, a4
	addi	a2, a2, 8
	mul	a0, a0, s1
	bne	a2, a3, .LBB0_19
# %bb.20:
	li	a2, 10
	sb	a2, 39(sp)
	li	t0, -23
	addi	a2, sp, 38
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
	addi	a0, sp, 16
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	lw	s0, 88(sp)                      # 4-byte Folded Reload
	lw	s1, 84(sp)                      # 4-byte Folded Reload
	lw	s2, 80(sp)                      # 4-byte Folded Reload
	lw	s3, 76(sp)                      # 4-byte Folded Reload
	lw	s4, 72(sp)                      # 4-byte Folded Reload
	lw	s5, 68(sp)                      # 4-byte Folded Reload
	lw	s6, 64(sp)                      # 4-byte Folded Reload
	lw	s7, 60(sp)                      # 4-byte Folded Reload
	lw	s8, 56(sp)                      # 4-byte Folded Reload
	lw	s9, 52(sp)                      # 4-byte Folded Reload
	lw	s10, 48(sp)                     # 4-byte Folded Reload
	lw	s11, 44(sp)                     # 4-byte Folded Reload
	flw	fs0, 40(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 96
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

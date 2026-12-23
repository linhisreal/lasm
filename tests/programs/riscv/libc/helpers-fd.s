	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"helpers.c"
	.section	.rodata.cst32,"aM",@progbits,32
.LCPI0_0:                               # -- Begin function main
	.ascii	"\000\001\034\002\035\016\030\003\036\026\024\017\031\021\004\b\037\033\r\027\025\023\020\007\032\f\022\006\013\005\n\t"
	.text
	.globl	main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -1280
	sw	ra, 1276(sp)                    # 4-byte Folded Spill
	sw	s0, 1272(sp)                    # 4-byte Folded Spill
	sw	s1, 1268(sp)                    # 4-byte Folded Spill
	sw	s2, 1264(sp)                    # 4-byte Folded Spill
	sw	s3, 1260(sp)                    # 4-byte Folded Spill
	sw	s4, 1256(sp)                    # 4-byte Folded Spill
	sw	s5, 1252(sp)                    # 4-byte Folded Spill
	sw	s6, 1248(sp)                    # 4-byte Folded Spill
	sw	s7, 1244(sp)                    # 4-byte Folded Spill
	sw	s8, 1240(sp)                    # 4-byte Folded Spill
	sw	s9, 1236(sp)                    # 4-byte Folded Spill
	sw	s10, 1232(sp)                   # 4-byte Folded Spill
	sw	s11, 1228(sp)                   # 4-byte Folded Spill
	fsd	fs0, 1216(sp)                   # 8-byte Folded Spill
	fsd	fs1, 1208(sp)                   # 8-byte Folded Spill
	fsd	fs2, 1200(sp)                   # 8-byte Folded Spill
	fsd	fs3, 1192(sp)                   # 8-byte Folded Spill
	fsd	fs4, 1184(sp)                   # 8-byte Folded Spill
	fsd	fs5, 1176(sp)                   # 8-byte Folded Spill
	fsd	fs6, 1168(sp)                   # 8-byte Folded Spill
	fsd	fs7, 1160(sp)                   # 8-byte Folded Spill
	lui	a0, %hi(bits.values)
	addi	s11, a0, %lo(bits.values)
	addi	s2, sp, 1136
	lui	a0, 349525
	addi	a5, a0, 1365
	lui	a0, 209715
	addi	s1, a0, 819
	lui	a0, 61681
	addi	a6, a0, -241
	lui	a0, 4112
	addi	s0, a0, 257
	lui	a0, 30667
	addi	a0, a0, 1329
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.LCPI0_0)
	addi	a0, a0, %lo(.LCPI0_0)
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	lui	a0, 16
	addi	a0, a0, -256
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	sw	a0, 68(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	li	s9, 21
	li	s10, 42
	lui	a0, 244
	addi	a0, a0, 583
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	sw	a5, 92(sp)                      # 4-byte Folded Spill
	sw	a6, 88(sp)                      # 4-byte Folded Spill
	sw	s0, 84(sp)                      # 4-byte Folded Spill
	sw	s1, 56(sp)                      # 4-byte Folded Spill
	j	.LBB0_3
.LBB0_1:                                #   in Loop: Header=BB0_3 Depth=1
	mv	a6, a7
	mv	a7, s7
.LBB0_2:                                #   in Loop: Header=BB0_3 Depth=1
	srai	a1, a1, 31
	and	a2, a1, t0
	srai	a0, a0, 31
	and	a5, a5, a0
	mv	a0, s8
	call	printf
	sw	zero, 1140(sp)
	lw	s0, 60(sp)                      # 4-byte Folded Reload
	sw	s0, 1136(sp)
	#APP
	#NO_APP
	lw	a3, 1140(sp)
	lw	a2, 1136(sp)
	mv	a0, s4
	mv	a1, s6
	call	__udivdi3
	sw	zero, 1140(sp)
	sw	s0, 1136(sp)
	#APP
	#NO_APP
	lw	a3, 1140(sp)
	lw	a2, 1136(sp)
	mv	s5, a0
	mv	s3, a1
	mv	a0, s4
	mv	a1, s6
	call	__umoddi3
	li	s1, -1
	sw	s1, 1140(sp)
	li	s0, -77
	sw	s0, 1136(sp)
	#APP
	#NO_APP
	lw	a3, 1140(sp)
	lw	a2, 1136(sp)
	mv	s7, a0
	mv	s8, a1
	mv	a0, s4
	mv	a1, s6
	call	__divdi3
	sw	s1, 1140(sp)
	sw	s0, 1136(sp)
	#APP
	#NO_APP
	lw	a3, 1140(sp)
	lw	a2, 1136(sp)
	mv	s9, a0
	mv	s10, a1
	mv	a0, s4
	mv	a1, s6
	call	__moddi3
	sw	a1, 4(sp)
	sw	a0, 0(sp)
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	mv	a2, s5
	mv	a3, s3
	mv	a4, s7
	mv	a5, s8
	mv	a6, s9
	mv	a7, s10
	call	printf
	addi	s11, s11, 8
	lui	a0, %hi(bits.values)
	addi	a0, a0, %lo(bits.values)
	addi	a0, a0, 40
	lw	a5, 92(sp)                      # 4-byte Folded Reload
	lw	a6, 88(sp)                      # 4-byte Folded Reload
	lw	s0, 84(sp)                      # 4-byte Folded Reload
	li	s9, 21
	li	s10, 42
	lw	s1, 56(sp)                      # 4-byte Folded Reload
	beq	s11, a0, .LBB0_43
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	lw	a0, 4(s11)
	lw	a1, 0(s11)
	sw	a0, 1140(sp)
	sw	a1, 1136(sp)
	#APP
	#NO_APP
	lw	s6, 1140(sp)
	lw	s4, 1136(sp)
	srli	a0, s6, 1
	srli	s5, s4, 1
	bnez	s6, .LBB0_6
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	or	a1, s4, s5
	srli	a2, a1, 2
	or	a1, a1, a2
	srli	a2, a1, 4
	or	a1, a1, a2
	srli	a2, a1, 8
	or	a1, a1, a2
	srli	a2, a1, 16
	or	a1, a1, a2
	not	a1, a1
	srli	a2, a1, 1
	and	a2, a2, a5
	sub	a1, a1, a2
	and	a2, a1, s1
	srli	a1, a1, 2
	and	a1, a1, s1
	add	a1, a1, a2
	srli	a2, a1, 4
	add	a1, a1, a2
	and	a1, a1, a6
	mul	a1, a1, s0
	srli	a1, a1, 24
	addi	a1, a1, 32
	lw	s8, 64(sp)                      # 4-byte Folded Reload
	beqz	s4, .LBB0_7
.LBB0_5:                                #   in Loop: Header=BB0_3 Depth=1
	neg	a2, s4
	and	a2, s4, a2
	lw	a3, 80(sp)                      # 4-byte Folded Reload
	mul	a2, a2, a3
	srli	a2, a2, 27
	lw	a3, 76(sp)                      # 4-byte Folded Reload
	add	a2, a2, a3
	lbu	a2, 0(a2)
	j	.LBB0_8
.LBB0_6:                                #   in Loop: Header=BB0_3 Depth=1
	or	a1, s6, a0
	srli	a2, a1, 2
	or	a1, a1, a2
	srli	a2, a1, 4
	or	a1, a1, a2
	srli	a2, a1, 8
	or	a1, a1, a2
	srli	a2, a1, 16
	or	a1, a1, a2
	not	a1, a1
	srli	a2, a1, 1
	and	a2, a2, a5
	sub	a1, a1, a2
	and	a2, a1, s1
	srli	a1, a1, 2
	and	a1, a1, s1
	add	a1, a1, a2
	srli	a2, a1, 4
	add	a1, a1, a2
	and	a1, a1, a6
	mul	a1, a1, s0
	srli	a1, a1, 24
	lw	s8, 64(sp)                      # 4-byte Folded Reload
	bnez	s4, .LBB0_5
.LBB0_7:                                #   in Loop: Header=BB0_3 Depth=1
	neg	a2, s6
	and	a2, s6, a2
	lw	a3, 80(sp)                      # 4-byte Folded Reload
	mul	a2, a2, a3
	srli	a2, a2, 27
	lw	a3, 76(sp)                      # 4-byte Folded Reload
	add	a2, a2, a3
	lbu	a2, 0(a2)
	addi	a2, a2, 32
.LBB0_8:                                #   in Loop: Header=BB0_3 Depth=1
	or	a3, s4, s6
	seqz	a3, a3
	addi	a4, a2, 1
	addi	a3, a3, -1
	and	a3, a3, a4
	and	a0, a0, a5
	sub	a0, s6, a0
	and	a4, a0, s1
	srli	a0, a0, 2
	and	a0, a0, s1
	add	a0, a0, a4
	srli	a4, a0, 4
	add	a0, a0, a4
	and	a0, a0, a6
	mul	a0, a0, s0
	srli	a0, a0, 24
	and	a4, s5, a5
	sub	a4, s4, a4
	and	a5, a4, s1
	srli	a4, a4, 2
	and	a4, a4, s1
	add	a4, a4, a5
	srli	a5, a4, 4
	add	a4, a4, a5
	and	a4, a4, a6
	mul	a4, a4, s0
	srli	a4, a4, 24
	add	a4, a4, a0
	andi	a5, a4, 1
	srli	a0, s6, 8
	lw	a7, 72(sp)                      # 4-byte Folded Reload
	and	a0, a0, a7
	srli	s0, s6, 24
	or	a0, a0, s0
	and	s0, s6, a7
	slli	s0, s0, 8
	slli	s1, s6, 24
	or	s0, s0, s1
	or	a6, s0, a0
	srli	a0, s4, 8
	and	a0, a0, a7
	srli	s1, s4, 24
	or	a0, a0, s1
	and	s1, s4, a7
	slli	s1, s1, 8
	slli	s0, s4, 24
	or	s0, s0, s1
	or	a7, s0, a0
	lw	a0, 68(sp)                      # 4-byte Folded Reload
	call	printf
	sw	zero, 1136(sp)
	#APP
	#NO_APP
	lw	a0, 1136(sp)
	addi	a1, a0, -32
	sll	t0, s4, a0
	bltz	a1, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_3 Depth=1
	mv	a3, t0
	j	.LBB0_11
.LBB0_10:                               #   in Loop: Header=BB0_3 Depth=1
	sll	a2, s6, a0
	not	a0, a0
	srl	a3, s5, a0
	or	a3, a3, a2
.LBB0_11:                               #   in Loop: Header=BB0_3 Depth=1
	sw	zero, 1136(sp)
	#APP
	#NO_APP
	lw	a4, 1136(sp)
	slli	s0, s6, 1
	addi	a0, a4, -32
	srl	a5, s6, a4
	bltz	a0, .LBB0_13
# %bb.12:                               #   in Loop: Header=BB0_3 Depth=1
	mv	a4, a5
	j	.LBB0_14
.LBB0_13:                               #   in Loop: Header=BB0_3 Depth=1
	srl	a2, s4, a4
	not	a4, a4
	sll	a4, s0, a4
	or	a4, a4, a2
.LBB0_14:                               #   in Loop: Header=BB0_3 Depth=1
	sw	zero, 1136(sp)
	#APP
	#NO_APP
	lw	a2, 1136(sp)
	sra	a7, s6, a2
	addi	s1, a2, -32
	srai	s7, s6, 31
	bltz	s1, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_3 Depth=1
	mv	a6, a7
	mv	a7, s7
	j	.LBB0_17
.LBB0_16:                               #   in Loop: Header=BB0_3 Depth=1
	srl	s1, s4, a2
	not	a2, a2
	sll	a2, s0, a2
	or	a6, s1, a2
.LBB0_17:                               #   in Loop: Header=BB0_3 Depth=1
	srai	a1, a1, 31
	and	a2, a1, t0
	srai	a0, a0, 31
	and	a5, a5, a0
	mv	a0, s8
	call	printf
	sw	s9, 1136(sp)
	#APP
	#NO_APP
	lw	a0, 1136(sp)
	addi	a1, a0, -32
	sll	t0, s4, a0
	bltz	a1, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_3 Depth=1
	mv	a3, t0
	j	.LBB0_20
.LBB0_19:                               #   in Loop: Header=BB0_3 Depth=1
	sll	a2, s6, a0
	not	a0, a0
	srl	a3, s5, a0
	or	a3, a3, a2
.LBB0_20:                               #   in Loop: Header=BB0_3 Depth=1
	sw	s9, 1136(sp)
	#APP
	#NO_APP
	lw	a4, 1136(sp)
	addi	a0, a4, -32
	srl	a5, s6, a4
	bltz	a0, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_3 Depth=1
	mv	a4, a5
	j	.LBB0_23
.LBB0_22:                               #   in Loop: Header=BB0_3 Depth=1
	srl	a2, s4, a4
	not	a4, a4
	sll	a4, s0, a4
	or	a4, a4, a2
.LBB0_23:                               #   in Loop: Header=BB0_3 Depth=1
	sw	s9, 1136(sp)
	#APP
	#NO_APP
	lw	a2, 1136(sp)
	addi	s1, a2, -32
	sra	a7, s6, a2
	bltz	s1, .LBB0_25
# %bb.24:                               #   in Loop: Header=BB0_3 Depth=1
	mv	a6, a7
	mv	a7, s7
	j	.LBB0_26
.LBB0_25:                               #   in Loop: Header=BB0_3 Depth=1
	srl	s1, s4, a2
	not	a2, a2
	sll	a2, s0, a2
	or	a6, s1, a2
.LBB0_26:                               #   in Loop: Header=BB0_3 Depth=1
	srai	a1, a1, 31
	and	a2, a1, t0
	srai	a0, a0, 31
	and	a5, a5, a0
	mv	a0, s8
	call	printf
	sw	s10, 1136(sp)
	#APP
	#NO_APP
	lw	a0, 1136(sp)
	addi	a1, a0, -32
	sll	t0, s4, a0
	bltz	a1, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_3 Depth=1
	mv	a3, t0
	j	.LBB0_29
.LBB0_28:                               #   in Loop: Header=BB0_3 Depth=1
	sll	a2, s6, a0
	not	a0, a0
	srl	a3, s5, a0
	or	a3, a3, a2
.LBB0_29:                               #   in Loop: Header=BB0_3 Depth=1
	sw	s10, 1136(sp)
	#APP
	#NO_APP
	lw	a4, 1136(sp)
	addi	a0, a4, -32
	srl	a5, s6, a4
	bltz	a0, .LBB0_31
# %bb.30:                               #   in Loop: Header=BB0_3 Depth=1
	mv	a4, a5
	j	.LBB0_32
.LBB0_31:                               #   in Loop: Header=BB0_3 Depth=1
	srl	a2, s4, a4
	not	a4, a4
	sll	a4, s0, a4
	or	a4, a4, a2
.LBB0_32:                               #   in Loop: Header=BB0_3 Depth=1
	sw	s10, 1136(sp)
	#APP
	#NO_APP
	lw	a2, 1136(sp)
	addi	s1, a2, -32
	sra	a7, s6, a2
	bltz	s1, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_3 Depth=1
	mv	a6, a7
	mv	a7, s7
	j	.LBB0_35
.LBB0_34:                               #   in Loop: Header=BB0_3 Depth=1
	srl	s1, s4, a2
	not	a2, a2
	sll	a2, s0, a2
	or	a6, s1, a2
.LBB0_35:                               #   in Loop: Header=BB0_3 Depth=1
	li	s1, 63
	srai	a1, a1, 31
	and	a2, a1, t0
	srai	a0, a0, 31
	and	a5, a5, a0
	mv	a0, s8
	call	printf
	sw	s1, 1136(sp)
	#APP
	#NO_APP
	lw	a0, 1136(sp)
	addi	a1, a0, -32
	sll	t0, s4, a0
	bltz	a1, .LBB0_37
# %bb.36:                               #   in Loop: Header=BB0_3 Depth=1
	mv	a3, t0
	j	.LBB0_38
.LBB0_37:                               #   in Loop: Header=BB0_3 Depth=1
	sll	a2, s6, a0
	not	a0, a0
	srl	a3, s5, a0
	or	a3, a3, a2
.LBB0_38:                               #   in Loop: Header=BB0_3 Depth=1
	sw	s1, 1136(sp)
	#APP
	#NO_APP
	lw	a4, 1136(sp)
	addi	a0, a4, -32
	srl	a5, s6, a4
	bltz	a0, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_3 Depth=1
	mv	a4, a5
	j	.LBB0_41
.LBB0_40:                               #   in Loop: Header=BB0_3 Depth=1
	srl	a2, s4, a4
	not	a4, a4
	sll	a4, s0, a4
	or	a4, a4, a2
.LBB0_41:                               #   in Loop: Header=BB0_3 Depth=1
	sw	s1, 1136(sp)
	#APP
	#NO_APP
	lw	a2, 1136(sp)
	addi	s1, a2, -32
	sra	a7, s6, a2
	bgez	s1, .LBB0_1
# %bb.42:                               #   in Loop: Header=BB0_3 Depth=1
	srl	s1, s4, a2
	not	a2, a2
	sll	a2, s0, a2
	or	a6, s1, a2
	j	.LBB0_2
.LBB0_43:
	lui	a0, 261914
	addi	a0, a0, -1639
	sw	a0, 1140(sp)
	lui	a0, 629146
	addi	a0, a0, -1638
	sw	a0, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	fld	fa0, 1136(sp)
	li	a0, -7
	sw	a0, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	lw	a0, 1136(sp)
	call	__powidf2
	fsd	fa0, 96(sp)
	lw	a2, 96(sp)
	lw	a3, 100(sp)
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	printf
	lui	a0, 262016
	sw	a0, 1140(sp)
	sw	zero, 1136(sp)
	lui	s2, 262144
	sw	s2, 1148(sp)
	sw	zero, 1144(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	fld	fa0, 1136(sp)
	fld	fa1, 1144(sp)
	lui	s1, 261376
	sw	s1, 1140(sp)
	sw	zero, 1136(sp)
	lui	s0, 786560
	sw	s0, 1148(sp)
	sw	zero, 1144(sp)
	#APP
	#NO_APP
	fld	fa2, 1136(sp)
	fld	fa3, 1144(sp)
	fmul.d	fa5, fa0, fa2
	fmul.d	fa4, fa1, fa3
	fmul.d	ft0, fa0, fa3
	fmul.d	ft1, fa1, fa2
	fsub.d	fs0, fa5, fa4
	feq.d	a0, fs0, fs0
	fadd.d	fs1, ft1, ft0
	bnez	a0, .LBB0_44
	j	.LBB0_48
.LBB0_44:
	fsd	fs0, 1136(sp)
	fsd	fs1, 1144(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	fld	fa0, 1136(sp)
	fld	fa1, 1144(sp)
	sw	s1, 1140(sp)
	sw	zero, 1136(sp)
	sw	s0, 1148(sp)
	sw	zero, 1144(sp)
	#APP
	#NO_APP
	fld	fa2, 1136(sp)
	fld	fa3, 1144(sp)
	call	__divdc3
	lui	a0, 261120
	sw	a0, 1136(sp)
	sw	s2, 1140(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	flw	fa5, 1136(sp)
	flw	fa4, 1140(sp)
	lui	s0, 256000
	sw	s0, 1136(sp)
	lui	s1, 787456
	sw	s1, 1140(sp)
	#APP
	#NO_APP
	flw	fa2, 1136(sp)
	flw	fa3, 1140(sp)
	fmv.d	fs2, fa0
	fmv.d	fs5, fa1
	fmul.s	fa1, fa5, fa2
	fmul.s	fa0, fa4, fa3
	fmul.s	ft0, fa5, fa3
	fmul.s	ft1, fa4, fa2
	fsub.s	fs3, fa1, fa0
	feq.s	a0, fs3, fs3
	fadd.s	fs4, ft1, ft0
	bnez	a0, .LBB0_45
	j	.LBB0_50
.LBB0_45:
	fsw	fs3, 1136(sp)
	fsw	fs4, 1140(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	flw	fa0, 1136(sp)
	flw	fa1, 1140(sp)
	sw	s0, 1136(sp)
	sw	s1, 1140(sp)
	#APP
	#NO_APP
	flw	fa2, 1136(sp)
	flw	fa3, 1140(sp)
	call	__divsc3
	fmv.s	fs6, fa0
	fmv.s	fs7, fa1
	fsd	fs5, 0(sp)
	fsd	fs0, 96(sp)
	lw	a2, 96(sp)
	lw	a3, 100(sp)
	fsd	fs1, 96(sp)
	lw	a4, 96(sp)
	lw	a5, 100(sp)
	fsd	fs2, 96(sp)
	lw	a6, 96(sp)
	lw	a7, 100(sp)
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	printf
	fcvt.d.s	fa5, fs3
	fcvt.d.s	fa4, fs4
	fcvt.d.s	fa3, fs6
	fcvt.d.s	fa2, fs7
	fsd	fa2, 0(sp)
	fsd	fa3, 96(sp)
	lw	a6, 96(sp)
	lw	a7, 100(sp)
	fsd	fa5, 96(sp)
	lw	a2, 96(sp)
	lw	a3, 100(sp)
	fsd	fa4, 96(sp)
	lw	a4, 96(sp)
	lw	a5, 100(sp)
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	call	printf
	lui	a0, 516990
	addi	a0, a0, 1084
	sw	a0, 1140(sp)
	lui	a1, 557063
	addi	a1, a1, 1436
	sw	a1, 1136(sp)
	sw	a0, 1148(sp)
	sw	a1, 1144(sp)
	addi	a2, sp, 1136
	#APP
	#NO_APP
	fld	fa0, 1136(sp)
	fld	fa1, 1144(sp)
	sw	a0, 1140(sp)
	sw	a1, 1136(sp)
	sw	a0, 1148(sp)
	sw	a1, 1144(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	fld	fa2, 1136(sp)
	fld	fa3, 1144(sp)
	call	__divdc3
	fsd	fa0, 96(sp)
	lw	a2, 96(sp)
	lw	a3, 100(sp)
	fsd	fa1, 96(sp)
	lw	a4, 96(sp)
	lw	a5, 100(sp)
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	call	printf
	lui	a0, 262128
	sw	a0, 1148(sp)
	sw	zero, 1144(sp)
	sw	zero, 1140(sp)
	sw	zero, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	lw	a4, 1136(sp)
	sw	a4, 52(sp)                      # 4-byte Folded Spill
	lw	a5, 1140(sp)
	sw	a5, 48(sp)                      # 4-byte Folded Spill
	lw	s1, 1144(sp)
	sw	s1, 44(sp)                      # 4-byte Folded Spill
	lw	s0, 1148(sp)
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	lui	a0, 262152
	sw	a0, 1148(sp)
	sw	zero, 1144(sp)
	sw	zero, 1140(sp)
	sw	zero, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	lw	a3, 1136(sp)
	sw	a3, 56(sp)                      # 4-byte Folded Spill
	lw	a0, 1140(sp)
	sw	a0, 68(sp)                      # 4-byte Folded Spill
	lw	a1, 1144(sp)
	sw	a1, 64(sp)                      # 4-byte Folded Spill
	lw	a2, 1148(sp)
	sw	a2, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 1116(sp)
	sw	s1, 1112(sp)
	sw	a5, 1108(sp)
	sw	a4, 1104(sp)
	sw	a2, 1100(sp)
	sw	a1, 1096(sp)
	sw	a0, 1092(sp)
	addi	a0, sp, 1120
	addi	a1, sp, 1104
	addi	a2, sp, 1088
	sw	a3, 1088(sp)
	call	__divtf3
	lw	s7, 1120(sp)
	lw	s3, 1124(sp)
	lw	s4, 1128(sp)
	lw	s1, 1132(sp)
	lui	a0, 786845
	addi	a0, a0, 1779
	sw	a0, 1148(sp)
	lui	a0, 283648
	sw	a0, 1144(sp)
	sw	zero, 1140(sp)
	sw	zero, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	lw	s2, 1136(sp)
	lw	s6, 1140(sp)
	sw	s6, 92(sp)                      # 4-byte Folded Spill
	lw	s9, 1144(sp)
	lw	s10, 1148(sp)
	sw	s10, 88(sp)                     # 4-byte Folded Spill
	lui	a0, %hi(.L.str.26)
	addi	a0, a0, %lo(.L.str.26)
	sw	a0, 12(sp)                      # 4-byte Folded Spill
	lui	a1, %hi(.L.str.7)
	addi	a1, a1, %lo(.L.str.7)
	call	printf
	srli	a1, s1, 24
	lui	a0, %hi(.L.str.27)
	addi	s0, a0, %lo(.L.str.27)
	mv	a0, s0
	call	printf
	slli	a1, s1, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s1, 255
	mv	a0, s0
	call	printf
	srli	a1, s4, 24
	mv	a0, s0
	call	printf
	slli	a1, s4, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s4, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s4, 255
	sw	s4, 76(sp)                      # 4-byte Folded Spill
	mv	a0, s0
	call	printf
	srli	a1, s3, 24
	mv	a0, s0
	call	printf
	slli	a1, s3, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s3, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s3, 255
	mv	a0, s0
	call	printf
	srli	a1, s7, 24
	mv	a0, s0
	call	printf
	slli	a1, s7, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s7, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s7, 255
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	sw	s1, 924(sp)
	mv	s8, s1
	sw	s4, 920(sp)
	sw	s3, 916(sp)
	mv	s11, s3
	sw	s7, 912(sp)
	sw	s10, 908(sp)
	sw	s9, 904(sp)
	sw	s6, 900(sp)
	addi	a0, sp, 928
	addi	a1, sp, 912
	addi	a2, sp, 896
	sw	s2, 896(sp)
	mv	s6, s2
	sw	s2, 84(sp)                      # 4-byte Folded Spill
	call	__addtf3
	lw	s3, 928(sp)
	lw	s4, 932(sp)
	lw	s5, 936(sp)
	lw	s1, 940(sp)
	lui	a0, %hi(.L.str.8)
	addi	a1, a0, %lo(.L.str.8)
	lw	s2, 12(sp)                      # 4-byte Folded Reload
	mv	a0, s2
	call	printf
	srli	a1, s1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s1, 255
	mv	a0, s0
	call	printf
	srli	a1, s5, 24
	mv	a0, s0
	call	printf
	slli	a1, s5, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s5, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s5, 255
	mv	a0, s0
	call	printf
	srli	a1, s4, 24
	mv	a0, s0
	call	printf
	slli	a1, s4, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s4, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s4, 255
	mv	a0, s0
	call	printf
	srli	a1, s3, 24
	mv	a0, s0
	call	printf
	slli	a1, s3, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s3, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s3, 255
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	sw	s8, 876(sp)
	lw	s10, 76(sp)                     # 4-byte Folded Reload
	sw	s10, 872(sp)
	sw	s11, 80(sp)                     # 4-byte Folded Spill
	sw	s11, 868(sp)
	sw	s7, 864(sp)
	lw	s4, 88(sp)                      # 4-byte Folded Reload
	sw	s4, 860(sp)
	sw	s9, 856(sp)
	sw	s9, 72(sp)                      # 4-byte Folded Spill
	lw	a0, 92(sp)                      # 4-byte Folded Reload
	sw	a0, 852(sp)
	addi	a0, sp, 880
	addi	a1, sp, 864
	addi	a2, sp, 848
	sw	s6, 848(sp)
	call	__multf3
	lw	s5, 880(sp)
	sw	s5, 16(sp)                      # 4-byte Folded Spill
	lw	s3, 884(sp)
	lw	s6, 888(sp)
	sw	s6, 24(sp)                      # 4-byte Folded Spill
	lw	s1, 892(sp)
	sw	s1, 28(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.9)
	addi	a1, a0, %lo(.L.str.9)
	mv	a0, s2
	call	printf
	srli	a1, s1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s1, 255
	mv	a0, s0
	call	printf
	srli	a1, s6, 24
	mv	a0, s0
	call	printf
	slli	a1, s6, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s6, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s6, 255
	mv	a0, s0
	call	printf
	sw	s3, 20(sp)                      # 4-byte Folded Spill
	srli	a1, s3, 24
	mv	a0, s0
	call	printf
	slli	a1, s3, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s3, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s3, 255
	mv	a0, s0
	call	printf
	srli	a1, s5, 24
	mv	a0, s0
	call	printf
	slli	a1, s5, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s5, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s5, 255
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	sw	s8, 796(sp)
	mv	s3, s8
	sw	s10, 792(sp)
	mv	s5, s10
	sw	s11, 788(sp)
	sw	s7, 784(sp)
	mv	s6, s7
	sw	s4, 812(sp)
	sw	s9, 808(sp)
	lw	s4, 92(sp)                      # 4-byte Folded Reload
	sw	s4, 804(sp)
	addi	a0, sp, 816
	addi	a1, sp, 800
	addi	a2, sp, 784
	lw	a3, 84(sp)                      # 4-byte Folded Reload
	sw	a3, 800(sp)
	call	__subtf3
	lw	s11, 816(sp)
	lw	s8, 820(sp)
	lw	s10, 824(sp)
	lw	s1, 828(sp)
	lui	a0, %hi(.L.str.10)
	addi	a1, a0, %lo(.L.str.10)
	mv	s7, s2
	mv	a0, s2
	call	printf
	srli	a1, s1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s1, 255
	mv	a0, s0
	call	printf
	srli	a1, s10, 24
	mv	a0, s0
	call	printf
	slli	a1, s10, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s10, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s10, 255
	mv	a0, s0
	call	printf
	srli	a1, s8, 24
	mv	a0, s0
	call	printf
	slli	a1, s8, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s8, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s8, 255
	mv	a0, s0
	call	printf
	srli	a1, s11, 24
	mv	a0, s0
	call	printf
	slli	a1, s11, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s11, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s11, 255
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	sw	s3, 748(sp)
	sw	s3, 32(sp)                      # 4-byte Folded Spill
	sw	s5, 744(sp)
	mv	s9, s5
	lw	s2, 80(sp)                      # 4-byte Folded Reload
	sw	s2, 740(sp)
	sw	s6, 736(sp)
	sw	s6, 36(sp)                      # 4-byte Folded Spill
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	sw	a0, 764(sp)
	lw	s5, 72(sp)                      # 4-byte Folded Reload
	sw	s5, 760(sp)
	sw	s4, 756(sp)
	addi	a0, sp, 768
	addi	a1, sp, 752
	addi	a2, sp, 736
	lw	s4, 84(sp)                      # 4-byte Folded Reload
	sw	s4, 752(sp)
	call	__divtf3
	lw	s11, 768(sp)
	lw	s8, 772(sp)
	lw	s10, 776(sp)
	lw	s1, 780(sp)
	lui	a0, %hi(.L.str.11)
	addi	a1, a0, %lo(.L.str.11)
	mv	a0, s7
	call	printf
	srli	a1, s1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s1, 255
	mv	a0, s0
	call	printf
	srli	a1, s10, 24
	mv	a0, s0
	call	printf
	slli	a1, s10, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s10, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s10, 255
	mv	a0, s0
	call	printf
	srli	a1, s8, 24
	mv	a0, s0
	call	printf
	slli	a1, s8, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s8, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s8, 255
	mv	a0, s0
	call	printf
	srli	a1, s11, 24
	mv	a0, s0
	call	printf
	slli	a1, s11, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s11, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s11, 255
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	sw	s3, 1084(sp)
	sw	s9, 1080(sp)
	sw	s2, 1076(sp)
	addi	a0, sp, 1072
	sw	s6, 1072(sp)
	call	__trunctfdf2
	fmv.d	fs0, fa0
	lui	a0, %hi(.L.str.12)
	addi	a1, a0, %lo(.L.str.12)
	mv	a0, s7
	call	printf
	fsd	fs0, 568(sp)
	lw	s1, 572(sp)
	lw	s8, 568(sp)
	srli	a1, s1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s1, 255
	mv	a0, s0
	call	printf
	srli	a1, s8, 24
	mv	a0, s0
	call	printf
	slli	a1, s8, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s8, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s8, 255
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	lw	a0, 28(sp)                      # 4-byte Folded Reload
	sw	a0, 844(sp)
	lw	a0, 24(sp)                      # 4-byte Folded Reload
	sw	a0, 840(sp)
	lw	a0, 20(sp)                      # 4-byte Folded Reload
	sw	a0, 836(sp)
	addi	a0, sp, 832
	lw	a1, 16(sp)                      # 4-byte Folded Reload
	sw	a1, 832(sp)
	call	__trunctfsf2
	fmv.s	fs0, fa0
	lui	a0, %hi(.L.str.13)
	addi	a1, a0, %lo(.L.str.13)
	mv	s2, s7
	mv	a0, s7
	call	printf
	fmv.x.w	s1, fs0
	srli	a1, s1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s1, 255
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	lw	s7, 88(sp)                      # 4-byte Folded Reload
	sw	s7, 732(sp)
	mv	s6, s5
	sw	s5, 728(sp)
	lw	s5, 92(sp)                      # 4-byte Folded Reload
	sw	s5, 724(sp)
	addi	a0, sp, 720
	sw	s4, 720(sp)
	call	__fixtfsi
	mv	s1, a0
	srli	s3, a0, 24
	lui	a0, %hi(.L.str.14)
	addi	a1, a0, %lo(.L.str.14)
	mv	a0, s2
	call	printf
	mv	a0, s0
	mv	a1, s3
	call	printf
	slli	a1, s1, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s1, 255
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, 524288
	xor	a0, s7, a0
	sw	a0, 1148(sp)
	sw	s6, 1144(sp)
	sw	s5, 1140(sp)
	sw	s4, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	lw	a1, 1136(sp)
	lw	a0, 1140(sp)
	lw	a2, 1144(sp)
	lw	a3, 1148(sp)
	sw	a3, 564(sp)
	sw	a2, 560(sp)
	sw	a0, 556(sp)
	addi	a0, sp, 552
	sw	a1, 552(sp)
	call	__fixunstfsi
	mv	s1, a0
	srli	s3, a0, 24
	lui	a0, %hi(.L.str.15)
	addi	a1, a0, %lo(.L.str.15)
	mv	a0, s2
	call	printf
	mv	a0, s0
	mv	a1, s3
	call	printf
	slli	a1, s1, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s1, 255
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	sw	s7, 684(sp)
	sw	s6, 680(sp)
	sw	s5, 676(sp)
	sw	s4, 672(sp)
	sw	s7, 700(sp)
	sw	s6, 696(sp)
	sw	s5, 692(sp)
	addi	a0, sp, 704
	addi	a1, sp, 688
	addi	a2, sp, 672
	sw	s4, 688(sp)
	call	__multf3
	lw	s7, 704(sp)
	lw	s11, 708(sp)
	lw	s10, 712(sp)
	lw	s8, 716(sp)
	sw	s8, 668(sp)
	sw	s10, 664(sp)
	sw	s11, 660(sp)
	addi	a0, sp, 656
	sw	s7, 656(sp)
	call	__fixtfdi
	mv	s3, a0
	mv	s1, a1
	srli	s4, a0, 24
	srli	s5, a1, 24
	lui	a0, %hi(.L.str.16)
	addi	a1, a0, %lo(.L.str.16)
	mv	a0, s2
	call	printf
	mv	a0, s0
	mv	a1, s5
	call	printf
	slli	a1, s1, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s1, 255
	mv	a0, s0
	call	printf
	mv	a0, s0
	mv	a1, s4
	call	printf
	slli	a1, s3, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s3, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s3, 255
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	sw	s8, 652(sp)
	sw	s10, 648(sp)
	sw	s11, 644(sp)
	addi	a0, sp, 640
	sw	s7, 640(sp)
	call	__fixunstfdi
	mv	s3, a0
	mv	s1, a1
	srli	s4, a0, 24
	srli	s5, a1, 24
	lui	a0, %hi(.L.str.17)
	addi	a1, a0, %lo(.L.str.17)
	mv	a0, s2
	call	printf
	mv	a0, s0
	mv	a1, s5
	call	printf
	slli	a1, s1, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s1, 255
	mv	a0, s0
	call	printf
	mv	a0, s0
	mv	a1, s4
	call	printf
	slli	a1, s3, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s3, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s3, 255
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, 261018
	addi	a0, a0, -1639
	sw	a0, 1140(sp)
	lui	a0, 629146
	addi	a0, a0, -1638
	sw	a0, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	fld	fa0, 1136(sp)
	addi	a0, sp, 536
	call	__extenddftf2
	lw	s3, 536(sp)
	lw	s4, 540(sp)
	lw	s5, 544(sp)
	lw	s1, 548(sp)
	lui	a0, %hi(.L.str.18)
	addi	a1, a0, %lo(.L.str.18)
	mv	a0, s2
	call	printf
	srli	a1, s1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s1, 255
	mv	a0, s0
	call	printf
	srli	a1, s5, 24
	mv	a0, s0
	call	printf
	slli	a1, s5, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s5, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s5, 255
	mv	a0, s0
	call	printf
	srli	a1, s4, 24
	mv	a0, s0
	call	printf
	slli	a1, s4, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s4, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s4, 255
	mv	a0, s0
	call	printf
	srli	a1, s3, 24
	mv	a0, s0
	call	printf
	slli	a1, s3, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s3, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s3, 255
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, 777421
	addi	a0, a0, -819
	sw	a0, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	flw	fa0, 1136(sp)
	addi	a0, sp, 520
	call	__extendsftf2
	lw	s3, 520(sp)
	lw	s4, 524(sp)
	lw	s5, 528(sp)
	lw	s1, 532(sp)
	lui	a0, %hi(.L.str.19)
	addi	a1, a0, %lo(.L.str.19)
	mv	a0, s2
	call	printf
	srli	a1, s1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s1, 255
	mv	a0, s0
	call	printf
	srli	a1, s5, 24
	mv	a0, s0
	call	printf
	slli	a1, s5, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s5, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s5, 255
	mv	a0, s0
	call	printf
	srli	a1, s4, 24
	mv	a0, s0
	call	printf
	slli	a1, s4, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s4, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s4, 255
	mv	a0, s0
	call	printf
	srli	a1, s3, 24
	mv	a0, s0
	call	printf
	slli	a1, s3, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s3, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s3, 255
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	li	a0, -5
	sw	a0, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	lw	a1, 1136(sp)
	addi	a0, sp, 504
	call	__floatsitf
	lw	s3, 504(sp)
	lw	s4, 508(sp)
	lw	s5, 512(sp)
	lw	s1, 516(sp)
	lui	a0, %hi(.L.str.20)
	addi	a1, a0, %lo(.L.str.20)
	mv	a0, s2
	call	printf
	srli	a1, s1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s1, 255
	mv	a0, s0
	call	printf
	srli	a1, s5, 24
	mv	a0, s0
	call	printf
	slli	a1, s5, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s5, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s5, 255
	mv	a0, s0
	call	printf
	srli	a1, s4, 24
	mv	a0, s0
	call	printf
	slli	a1, s4, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s4, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s4, 255
	mv	a0, s0
	call	printf
	srli	a1, s3, 24
	mv	a0, s0
	call	printf
	slli	a1, s3, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s3, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s3, 255
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, 976563
	addi	a0, a0, -2048
	sw	a0, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	lw	a1, 1136(sp)
	addi	a0, sp, 488
	call	__floatunsitf
	lw	s3, 488(sp)
	lw	s4, 492(sp)
	lw	s5, 496(sp)
	lw	s1, 500(sp)
	lui	a0, %hi(.L.str.21)
	addi	a1, a0, %lo(.L.str.21)
	mv	a0, s2
	call	printf
	srli	a1, s1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s1, 255
	mv	a0, s0
	call	printf
	srli	a1, s5, 24
	mv	a0, s0
	call	printf
	slli	a1, s5, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s5, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s5, 255
	mv	a0, s0
	call	printf
	srli	a1, s4, 24
	mv	a0, s0
	call	printf
	slli	a1, s4, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s4, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s4, 255
	mv	a0, s0
	call	printf
	srli	a1, s3, 24
	mv	a0, s0
	call	printf
	slli	a1, s3, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s3, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s3, 255
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	li	a0, -2
	sw	a0, 1140(sp)
	lui	a0, 876449
	addi	a0, a0, -512
	sw	a0, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	lw	a2, 1140(sp)
	lw	a1, 1136(sp)
	addi	a0, sp, 472
	call	__floatditf
	lw	s3, 472(sp)
	lw	s4, 476(sp)
	lw	s5, 480(sp)
	lw	s1, 484(sp)
	lui	a0, %hi(.L.str.22)
	addi	a1, a0, %lo(.L.str.22)
	mv	a0, s2
	call	printf
	srli	a1, s1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s1, 255
	mv	a0, s0
	call	printf
	srli	a1, s5, 24
	mv	a0, s0
	call	printf
	slli	a1, s5, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s5, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s5, 255
	mv	a0, s0
	call	printf
	srli	a1, s4, 24
	mv	a0, s0
	call	printf
	slli	a1, s4, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s4, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s4, 255
	mv	a0, s0
	call	printf
	srli	a1, s3, 24
	mv	a0, s0
	call	printf
	slli	a1, s3, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s3, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s3, 255
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	li	a0, -1
	sw	a0, 1140(sp)
	sw	a0, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	lw	a2, 1140(sp)
	lw	a1, 1136(sp)
	addi	a0, sp, 456
	call	__floatunditf
	lw	s3, 456(sp)
	lw	s4, 460(sp)
	lw	s5, 464(sp)
	lw	s1, 468(sp)
	lui	a0, %hi(.L.str.23)
	addi	a1, a0, %lo(.L.str.23)
	mv	a0, s2
	call	printf
	srli	a1, s1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s1, 255
	mv	a0, s0
	call	printf
	srli	a1, s5, 24
	mv	a0, s0
	call	printf
	slli	a1, s5, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s5, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s5, 255
	mv	a0, s0
	call	printf
	srli	a1, s4, 24
	mv	a0, s0
	call	printf
	slli	a1, s4, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s4, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s4, 255
	mv	a0, s0
	call	printf
	srli	a1, s3, 24
	mv	a0, s0
	call	printf
	slli	a1, s3, 8
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	slli	a1, s3, 16
	srli	a1, a1, 24
	mv	a0, s0
	call	printf
	andi	a1, s3, 255
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	sw	s4, 1052(sp)
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	sw	s3, 1048(sp)
	lw	s1, 48(sp)                      # 4-byte Folded Reload
	sw	s1, 1044(sp)
	lw	s0, 52(sp)                      # 4-byte Folded Reload
	sw	s0, 1040(sp)
	lw	s10, 32(sp)                     # 4-byte Folded Reload
	sw	s10, 1068(sp)
	lw	s9, 76(sp)                      # 4-byte Folded Reload
	sw	s9, 1064(sp)
	lw	s6, 80(sp)                      # 4-byte Folded Reload
	sw	s6, 1060(sp)
	addi	a0, sp, 1056
	addi	a1, sp, 1040
	lw	s5, 36(sp)                      # 4-byte Folded Reload
	sw	s5, 1056(sp)
	call	__lttf2
	slti	a0, a0, 0
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 1020(sp)
	mv	s8, s4
	sw	s3, 1016(sp)
	mv	s7, s3
	sw	s1, 1012(sp)
	sw	s0, 1008(sp)
	sw	s10, 1036(sp)
	mv	s11, s10
	sw	s9, 1032(sp)
	mv	s10, s9
	sw	s6, 1028(sp)
	addi	a0, sp, 1024
	addi	a1, sp, 1008
	sw	s5, 1024(sp)
	mv	s9, s5
	call	__gttf2
	sgtz	a0, a0
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	lw	a0, 60(sp)                      # 4-byte Folded Reload
	sw	a0, 988(sp)
	lw	a0, 64(sp)                      # 4-byte Folded Reload
	sw	a0, 984(sp)
	lw	a0, 68(sp)                      # 4-byte Folded Reload
	sw	a0, 980(sp)
	lw	a0, 56(sp)                      # 4-byte Folded Reload
	sw	a0, 976(sp)
	sw	s11, 1004(sp)
	sw	s10, 1000(sp)
	sw	s6, 996(sp)
	addi	a0, sp, 992
	addi	a1, sp, 976
	sw	s5, 992(sp)
	call	__letf2
	slti	a0, a0, 1
	sw	a0, 68(sp)                      # 4-byte Folded Spill
	sw	s4, 620(sp)
	sw	s3, 616(sp)
	sw	s1, 612(sp)
	sw	s0, 608(sp)
	lw	s4, 88(sp)                      # 4-byte Folded Reload
	sw	s4, 636(sp)
	lw	s3, 72(sp)                      # 4-byte Folded Reload
	sw	s3, 632(sp)
	lw	s2, 92(sp)                      # 4-byte Folded Reload
	sw	s2, 628(sp)
	addi	a0, sp, 624
	addi	a1, sp, 608
	lw	s5, 84(sp)                      # 4-byte Folded Reload
	sw	s5, 624(sp)
	call	__getf2
	slti	a0, a0, 0
	xori	a0, a0, 1
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	sw	s8, 956(sp)
	sw	s7, 952(sp)
	sw	s1, 948(sp)
	sw	s0, 944(sp)
	sw	s11, 972(sp)
	sw	s10, 968(sp)
	sw	s6, 964(sp)
	addi	a0, sp, 960
	addi	a1, sp, 944
	sw	s9, 960(sp)
	call	__eqtf2
	seqz	s0, a0
	sw	s4, 588(sp)
	sw	s3, 584(sp)
	sw	s2, 580(sp)
	sw	s5, 576(sp)
	sw	s4, 604(sp)
	sw	s3, 600(sp)
	sw	s2, 596(sp)
	addi	a0, sp, 592
	addi	a1, sp, 576
	sw	s5, 592(sp)
	call	__unordtf2
	snez	a6, a0
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	lw	a1, 28(sp)                      # 4-byte Folded Reload
	lw	a2, 24(sp)                      # 4-byte Folded Reload
	addi	s3, sp, 1136
	lw	a3, 68(sp)                      # 4-byte Folded Reload
	lw	a4, 64(sp)                      # 4-byte Folded Reload
	mv	a5, s0
	call	printf
	lui	s2, 246128
	sw	s2, 1148(sp)
	sw	zero, 1144(sp)
	sw	zero, 1140(sp)
	sw	zero, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	lw	a0, 1136(sp)
	lw	a1, 1140(sp)
	lw	a2, 1144(sp)
	lw	a3, 1148(sp)
	sw	s2, 1148(sp)
	sw	zero, 1144(sp)
	sw	zero, 1140(sp)
	sw	zero, 1136(sp)
	addi	a4, sp, 1136
	#APP
	#NO_APP
	lw	a4, 1136(sp)
	lw	a5, 1140(sp)
	lw	s1, 1144(sp)
	lw	s0, 1148(sp)
	sw	a3, 436(sp)
	sw	a2, 432(sp)
	sw	a1, 428(sp)
	sw	a0, 424(sp)
	sw	s0, 420(sp)
	sw	s1, 416(sp)
	sw	a5, 412(sp)
	addi	a0, sp, 440
	addi	a1, sp, 424
	addi	a2, sp, 408
	sw	a4, 408(sp)
	call	__multf3
	lw	s0, 452(sp)
	lw	s7, 448(sp)
	lw	s5, 444(sp)
	lw	s4, 440(sp)
	li	s1, 15
.LBB0_46:                               # =>This Inner Loop Header: Depth=1
	sw	s2, 1148(sp)
	sw	zero, 1144(sp)
	sw	zero, 1140(sp)
	sw	zero, 1136(sp)
	#APP
	#NO_APP
	lw	a0, 1136(sp)
	lw	a1, 1140(sp)
	lw	a2, 1144(sp)
	lw	a3, 1148(sp)
	sw	s4, 376(sp)
	sw	s5, 380(sp)
	sw	s7, 384(sp)
	sw	a3, 372(sp)
	sw	a2, 368(sp)
	sw	a1, 364(sp)
	sw	a0, 360(sp)
	addi	a0, sp, 392
	addi	a1, sp, 376
	addi	a2, sp, 360
	sw	s0, 388(sp)
	call	__multf3
	lw	s0, 404(sp)
	lw	s7, 400(sp)
	lw	s5, 396(sp)
	lw	s4, 392(sp)
	addi	s1, s1, -1
	bnez	s1, .LBB0_46
# %bb.47:
	lui	a0, %hi(.L.str.26)
	addi	s2, a0, %lo(.L.str.26)
	lui	a0, %hi(.L.str.25)
	addi	a1, a0, %lo(.L.str.25)
	mv	a0, s2
	call	printf
	srli	a1, s0, 24
	lui	a0, %hi(.L.str.27)
	addi	s3, a0, %lo(.L.str.27)
	mv	a0, s3
	call	printf
	slli	a1, s0, 8
	srli	a1, a1, 24
	mv	a0, s3
	call	printf
	slli	a1, s0, 16
	srli	a1, a1, 24
	mv	a0, s3
	call	printf
	andi	a1, s0, 255
	mv	a0, s3
	call	printf
	srli	a1, s7, 24
	mv	a0, s3
	call	printf
	slli	a1, s7, 8
	srli	a1, a1, 24
	mv	a0, s3
	call	printf
	slli	a1, s7, 16
	srli	a1, a1, 24
	mv	a0, s3
	call	printf
	andi	a1, s7, 255
	mv	a0, s3
	call	printf
	srli	a1, s5, 24
	mv	a0, s3
	call	printf
	slli	a1, s5, 8
	srli	a1, a1, 24
	mv	a0, s3
	call	printf
	slli	a1, s5, 16
	srli	a1, a1, 24
	mv	a0, s3
	call	printf
	andi	a1, s5, 255
	mv	a0, s3
	call	printf
	srli	a1, s4, 24
	mv	a0, s3
	call	printf
	slli	a1, s4, 8
	srli	a1, a1, 24
	mv	a0, s3
	call	printf
	slli	a1, s4, 16
	srli	a1, a1, 24
	mv	a0, s3
	call	printf
	andi	a1, s4, 255
	mv	a0, s3
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, 253133
	addi	a0, a0, -819
	sw	a0, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	flw	fa0, 1136(sp)
	call	__truncsfhf2
	lui	a0, 265984
	addi	a0, a0, -512
	sw	a0, 1140(sp)
	sw	zero, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	fld	fs0, 1136(sp)
	lui	a0, 257171
	addi	a0, a0, -1421
	sw	a0, 1140(sp)
	lui	a0, 463118
	addi	a0, a0, 1108
	sw	a0, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	fld	fs1, 1136(sp)
	fmv.x.w	s0, fa0
	lui	a0, %hi(.L.str.29)
	addi	a1, a0, %lo(.L.str.29)
	mv	a0, s2
	call	printf
	slli	a1, s0, 16
	srli	a1, a1, 24
	mv	a0, s3
	call	printf
	andi	a1, s0, 255
	mv	a0, s3
	call	printf
	fmv.d	fa0, fs0
	call	__truncdfhf2
	fmv.x.w	s1, fa0
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.30)
	addi	a1, a0, %lo(.L.str.30)
	mv	a0, s2
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s3
	call	printf
	andi	a1, s1, 255
	mv	a0, s3
	call	printf
	fmv.d	fa0, fs1
	call	__truncdfhf2
	fmv.x.w	s1, fa0
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.31)
	addi	a1, a0, %lo(.L.str.31)
	mv	a0, s2
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s3
	call	printf
	andi	a1, s1, 255
	mv	a0, s3
	call	printf
	li	a0, 10
	call	putchar
	sh	s0, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	lhu	a0, 1136(sp)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fmv.s	fs0, fa0
	lui	a0, %hi(.L.str.32)
	addi	a1, a0, %lo(.L.str.32)
	mv	a0, s2
	call	printf
	fmv.x.w	s0, fs0
	srli	a1, s0, 24
	mv	a0, s3
	call	printf
	slli	a1, s0, 8
	srli	a1, a1, 24
	mv	a0, s3
	call	printf
	slli	a1, s0, 16
	srli	a1, a1, 24
	mv	a0, s3
	call	printf
	andi	a1, s0, 255
	mv	a0, s3
	call	printf
	li	a0, 10
	call	putchar
	sh	s1, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	lhu	a0, 1136(sp)
	fmv.w.x	fa0, a0
	call	__extendhfsf2
	fcvt.d.s	fs0, fa0
	lui	a0, %hi(.L.str.33)
	addi	a1, a0, %lo(.L.str.33)
	mv	a0, s2
	call	printf
	fsd	fs0, 264(sp)
	lw	s0, 268(sp)
	lw	s1, 264(sp)
	srli	a1, s0, 24
	mv	a0, s3
	call	printf
	slli	a1, s0, 8
	srli	a1, a1, 24
	mv	a0, s3
	call	printf
	slli	a1, s0, 16
	srli	a1, a1, 24
	mv	a0, s3
	call	printf
	andi	a1, s0, 255
	mv	a0, s3
	call	printf
	srli	a1, s1, 24
	mv	a0, s3
	call	printf
	slli	a1, s1, 8
	srli	a1, a1, 24
	mv	a0, s3
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s3
	call	printf
	andi	a1, s1, 255
	mv	a0, s3
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, 262144
	sw	a0, 1148(sp)
	sw	zero, 1144(sp)
	sw	zero, 1140(sp)
	sw	zero, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	lw	a2, 1136(sp)
	lw	a0, 1140(sp)
	lw	a1, 1144(sp)
	lw	a3, 1148(sp)
	sw	a3, 332(sp)
	sw	a1, 328(sp)
	sw	a0, 324(sp)
	addi	a0, sp, 336
	addi	a1, sp, 320
	sw	a2, 320(sp)
	call	sqrtl
	lw	s2, 336(sp)
	lw	s3, 340(sp)
	lw	s0, 344(sp)
	lw	s1, 348(sp)
	lui	a0, 262233
	sw	a0, 228(sp)
	sw	zero, 224(sp)
	sw	zero, 220(sp)
	sw	zero, 216(sp)
	sw	s1, 244(sp)
	sw	s0, 240(sp)
	sw	s3, 236(sp)
	addi	a0, sp, 248
	addi	a1, sp, 232
	addi	a2, sp, 216
	sw	s2, 232(sp)
	call	__multf3
	lw	a2, 248(sp)
	lw	a0, 252(sp)
	lw	a1, 256(sp)
	lw	a3, 260(sp)
	sw	a3, 196(sp)
	sw	a1, 192(sp)
	sw	a0, 188(sp)
	addi	a0, sp, 200
	addi	a1, sp, 184
	sw	a2, 184(sp)
	call	floorl
	lw	s4, 200(sp)
	lw	s5, 204(sp)
	lw	s6, 208(sp)
	lw	s7, 212(sp)
	lui	a0, 786521
	sw	a0, 148(sp)
	sw	zero, 144(sp)
	sw	zero, 140(sp)
	sw	zero, 136(sp)
	sw	s1, 164(sp)
	sw	s0, 160(sp)
	sw	s3, 156(sp)
	addi	a0, sp, 168
	addi	a1, sp, 152
	addi	a2, sp, 136
	sw	s2, 152(sp)
	call	__multf3
	lw	a2, 168(sp)
	lw	a0, 172(sp)
	lw	a1, 176(sp)
	lw	a3, 180(sp)
	sw	a3, 116(sp)
	sw	a1, 112(sp)
	sw	a0, 108(sp)
	addi	a0, sp, 120
	addi	a1, sp, 104
	sw	a2, 104(sp)
	call	roundl
	lw	a0, 120(sp)
	lw	a1, 124(sp)
	lw	a2, 128(sp)
	lw	a3, 132(sp)
	sw	s1, 316(sp)
	sw	s0, 312(sp)
	sw	s3, 308(sp)
	sw	s2, 304(sp)
	sw	a3, 284(sp)
	sw	a2, 280(sp)
	sw	a1, 276(sp)
	sw	a0, 272(sp)
	sw	s7, 300(sp)
	sw	s6, 296(sp)
	sw	s5, 292(sp)
	lui	a0, %hi(.L.str.34)
	addi	a0, a0, %lo(.L.str.34)
	addi	a1, sp, 304
	addi	a2, sp, 288
	addi	a3, sp, 272
	sw	s4, 288(sp)
	call	printf
	sw	zero, 1140(sp)
	li	a0, 6
	sw	a0, 1136(sp)
	lui	a0, %hi(shared)
	addi	s0, a0, %lo(shared)
	li	a2, 2
	li	a3, 5
	mv	a0, s0
	li	a1, 0
	call	__atomic_fetch_add_8
	mv	a2, a0
	lui	a0, %hi(.L.str.35)
	addi	s1, a0, %lo(.L.str.35)
	mv	a0, s1
	mv	a3, a1
	call	printf
	li	a1, 6
	li	a3, 2
	mv	a0, s0
	li	a2, 0
	call	__atomic_exchange_8
	mv	a2, a0
	mv	a0, s1
	mv	a3, a1
	call	printf
	addi	a1, sp, 1136
	li	a2, 9
	li	a4, 5
	mv	a0, s0
	li	a3, 0
	li	a5, 0
	call	__atomic_compare_exchange_8
	mv	a1, a0
	lui	a0, %hi(.L.str.36)
	addi	s1, a0, %lo(.L.str.36)
	mv	a0, s1
	call	printf
	addi	a1, sp, 1136
	li	a2, 10
	li	a4, 3
	mv	a0, s0
	li	a3, 0
	li	a5, 0
	call	__atomic_compare_exchange_8
	mv	a1, a0
	mv	a0, s1
	call	printf
	lw	s2, 1140(sp)
	lw	s1, 1136(sp)
	mv	a0, s0
	li	a1, 0
	call	__atomic_load_8
	mv	a4, a0
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	mv	a2, s1
	mv	a3, s2
	mv	a5, a1
	call	printf
	lui	a0, %hi(small)
	addi	a2, a0, %lo(small)
	li	a1, 24
	amoor.w	a1, a1, (a2)
	li	a3, 28
	amoand.w.aqrl	a2, a3, (a2)
	lw	a3, %lo(small)(a0)
	lui	a0, %hi(.L.str.38)
	addi	a0, a0, %lo(.L.str.38)
	call	printf
	li	a0, 0
	lw	ra, 1276(sp)                    # 4-byte Folded Reload
	lw	s0, 1272(sp)                    # 4-byte Folded Reload
	lw	s1, 1268(sp)                    # 4-byte Folded Reload
	lw	s2, 1264(sp)                    # 4-byte Folded Reload
	lw	s3, 1260(sp)                    # 4-byte Folded Reload
	lw	s4, 1256(sp)                    # 4-byte Folded Reload
	lw	s5, 1252(sp)                    # 4-byte Folded Reload
	lw	s6, 1248(sp)                    # 4-byte Folded Reload
	lw	s7, 1244(sp)                    # 4-byte Folded Reload
	lw	s8, 1240(sp)                    # 4-byte Folded Reload
	lw	s9, 1236(sp)                    # 4-byte Folded Reload
	lw	s10, 1232(sp)                   # 4-byte Folded Reload
	lw	s11, 1228(sp)                   # 4-byte Folded Reload
	fld	fs0, 1216(sp)                   # 8-byte Folded Reload
	fld	fs1, 1208(sp)                   # 8-byte Folded Reload
	fld	fs2, 1200(sp)                   # 8-byte Folded Reload
	fld	fs3, 1192(sp)                   # 8-byte Folded Reload
	fld	fs4, 1184(sp)                   # 8-byte Folded Reload
	fld	fs5, 1176(sp)                   # 8-byte Folded Reload
	fld	fs6, 1168(sp)                   # 8-byte Folded Reload
	fld	fs7, 1160(sp)                   # 8-byte Folded Reload
	addi	sp, sp, 1280
	ret
.LBB0_48:
	feq.d	a0, fs1, fs1
	beqz	a0, .LBB0_49
	j	.LBB0_44
.LBB0_49:
	call	__muldc3
	fmv.d	fs0, fa0
	fmv.d	fs1, fa1
	j	.LBB0_44
.LBB0_50:
	feq.s	a0, fs4, fs4
	beqz	a0, .LBB0_51
	j	.LBB0_45
.LBB0_51:
	fmv.s	fa0, fa5
	fmv.s	fa1, fa4
	call	__mulsc3
	fmv.s	fs3, fa0
	fmv.s	fs4, fa1
	j	.LBB0_45
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.type	bits.values,@object             # @bits.values
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
bits.values:
	.quad	1                               # 0x1
	.quad	128                             # 0x80
	.quad	-1085102596613472256            # 0xf0f0f0f000000000
	.quad	-9223372036854775807            # 0x8000000000000001
	.quad	81985529216486895               # 0x123456789abcdef
	.size	bits.values, 40

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d %d %d %d %d %llx\n"
	.size	.L.str, 21

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"%llx %llx %llx "
	.size	.L.str.1, 16

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"%llu %llu %lld %lld\n"
	.size	.L.str.2, 21

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"%.15g\n"
	.size	.L.str.3, 7

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"%.14g %.14g %.14g %.14g\n"
	.size	.L.str.4, 25

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"%.6g %.6g %.6g %.6g\n"
	.size	.L.str.5, 21

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"%.14g %.14g\n"
	.size	.L.str.6, 13

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"third"
	.size	.L.str.7, 6

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"third + n"
	.size	.L.str.8, 10

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"third * n"
	.size	.L.str.9, 10

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"n - third"
	.size	.L.str.10, 10

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"n / third"
	.size	.L.str.11, 10

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"(double)third"
	.size	.L.str.12, 14

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"(float)(third * n)"
	.size	.L.str.13, 19

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"(int)n"
	.size	.L.str.14, 7

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"(unsigned)HIDE(-n)"
	.size	.L.str.15, 19

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"(i64)(n * n)"
	.size	.L.str.16, 13

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"(u64)(n * n)"
	.size	.L.str.17, 13

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"(quad)HIDE(0.1)"
	.size	.L.str.18, 16

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"(quad)HIDE(-0.1f)"
	.size	.L.str.19, 18

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"(quad)HIDE(-5)"
	.size	.L.str.20, 15

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"(quad)HIDE(4000000000U)"
	.size	.L.str.21, 24

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"(quad)HIDE(-5000000000LL)"
	.size	.L.str.22, 26

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"(quad)HIDE(18446744073709551615ULL)"
	.size	.L.str.23, 36

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"%d%d%d%d%d%d\n"
	.size	.L.str.24, 14

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"tiny"
	.size	.L.str.25, 5

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"%s "
	.size	.L.str.26, 4

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"%02x"
	.size	.L.str.27, 5

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"h"
	.size	.L.str.29, 2

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"g"
	.size	.L.str.30, 2

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"k"
	.size	.L.str.31, 2

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"(float)HIDE(h)"
	.size	.L.str.32, 15

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"(double)HIDE(k)"
	.size	.L.str.33, 16

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"%.33Lg %.20Lg %.20Lg\n"
	.size	.L.str.34, 22

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"%llu "
	.size	.L.str.35, 6

	.type	shared,@object                  # @shared
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0
shared:
	.quad	5                               # 0x5
	.size	shared, 8

	.type	.L.str.36,@object               # @.str.36
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.36:
	.asciz	"%d "
	.size	.L.str.36, 4

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"%llu %llu "
	.size	.L.str.37, 11

	.type	small,@object                   # @small
	.section	.sdata,"aw",@progbits
	.p2align	2, 0x0
small:
	.word	7                               # 0x7
	.size	small, 4

	.type	.L.str.38,@object               # @.str.38
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.38:
	.asciz	"%u %u %u\n"
	.size	.L.str.38, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym shared
	.addrsig_sym small

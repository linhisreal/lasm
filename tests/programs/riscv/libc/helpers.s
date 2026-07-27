	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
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
	addi	sp, sp, -1216
	sw	ra, 1212(sp)                    # 4-byte Folded Spill
	sw	s0, 1208(sp)                    # 4-byte Folded Spill
	sw	s1, 1204(sp)                    # 4-byte Folded Spill
	sw	s2, 1200(sp)                    # 4-byte Folded Spill
	sw	s3, 1196(sp)                    # 4-byte Folded Spill
	sw	s4, 1192(sp)                    # 4-byte Folded Spill
	sw	s5, 1188(sp)                    # 4-byte Folded Spill
	sw	s6, 1184(sp)                    # 4-byte Folded Spill
	sw	s7, 1180(sp)                    # 4-byte Folded Spill
	sw	s8, 1176(sp)                    # 4-byte Folded Spill
	sw	s9, 1172(sp)                    # 4-byte Folded Spill
	sw	s10, 1168(sp)                   # 4-byte Folded Spill
	sw	s11, 1164(sp)                   # 4-byte Folded Spill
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
	lw	a1, 1140(sp)
	lw	a0, 1136(sp)
	li	a2, -7
	sw	a2, 1136(sp)
	addi	a2, sp, 1136
	#APP
	#NO_APP
	lw	a2, 1136(sp)
	call	__powidf2
	mv	a2, a0
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	mv	a3, a1
	call	printf
	lui	a0, 262016
	sw	a0, 1140(sp)
	sw	zero, 1136(sp)
	lui	a0, 262144
	sw	a0, 1148(sp)
	sw	zero, 1144(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	lw	s4, 1140(sp)
	lw	s5, 1136(sp)
	lw	s8, 1148(sp)
	lw	s9, 1144(sp)
	lui	a0, 261376
	sw	a0, 1140(sp)
	sw	zero, 1136(sp)
	lui	a0, 786560
	sw	a0, 1148(sp)
	sw	zero, 1144(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	lw	s3, 1140(sp)
	lw	s2, 1136(sp)
	lw	s0, 1148(sp)
	lw	s1, 1144(sp)
	mv	a0, s5
	mv	a1, s4
	mv	a2, s2
	mv	a3, s3
	call	__muldf3
	mv	s7, a0
	mv	s6, a1
	mv	a0, s9
	mv	a1, s8
	mv	a2, s1
	mv	a3, s0
	call	__muldf3
	mv	s10, a0
	mv	s11, a1
	sw	s5, 84(sp)                      # 4-byte Folded Spill
	mv	a0, s5
	sw	s4, 92(sp)                      # 4-byte Folded Spill
	mv	a1, s4
	sw	s1, 64(sp)                      # 4-byte Folded Spill
	mv	a2, s1
	sw	s0, 68(sp)                      # 4-byte Folded Spill
	mv	a3, s0
	call	__muldf3
	mv	s4, a0
	mv	s5, a1
	sw	s9, 80(sp)                      # 4-byte Folded Spill
	mv	a0, s9
	sw	s8, 88(sp)                      # 4-byte Folded Spill
	mv	a1, s8
	sw	s2, 72(sp)                      # 4-byte Folded Spill
	mv	a2, s2
	sw	s3, 76(sp)                      # 4-byte Folded Spill
	mv	a3, s3
	call	__muldf3
	mv	s8, a0
	mv	s9, a1
	mv	a0, s7
	mv	a1, s6
	mv	a2, s10
	mv	a3, s11
	call	__subdf3
	mv	s7, a0
	mv	s6, a1
	mv	a0, s8
	mv	a1, s9
	mv	a2, s4
	mv	a3, s5
	call	__adddf3
	mv	s1, a0
	mv	s0, a1
	mv	a0, s7
	mv	a1, s6
	mv	a2, s7
	mv	a3, s6
	call	__unorddf2
	beqz	a0, .LBB0_44
	j	.LBB0_48
.LBB0_44:
	sw	s7, 1120(sp)
	sw	s6, 1124(sp)
	sw	s1, 88(sp)                      # 4-byte Folded Spill
	sw	s1, 1128(sp)
	sw	s0, 92(sp)                      # 4-byte Folded Spill
	sw	s0, 1132(sp)
	addi	a0, sp, 1120
	#APP
	#NO_APP
	lw	a4, 1132(sp)
	lw	a3, 1128(sp)
	lw	a2, 1124(sp)
	lw	a1, 1120(sp)
	lui	a0, 261376
	sw	a0, 1124(sp)
	sw	zero, 1120(sp)
	lui	a0, 786560
	sw	a0, 1132(sp)
	sw	zero, 1128(sp)
	addi	a0, sp, 1120
	#APP
	#NO_APP
	lw	a7, 1128(sp)
	lw	a6, 1124(sp)
	lw	a5, 1120(sp)
	lw	s1, 1132(sp)
	sw	s1, 0(sp)
	call	__divdc3
	lw	a0, 1124(sp)
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	lw	a0, 1120(sp)
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	lw	s5, 1132(sp)
	lw	s4, 1128(sp)
	lui	a0, 261120
	sw	a0, 1104(sp)
	lui	a0, 262144
	sw	a0, 1108(sp)
	addi	a0, sp, 1104
	#APP
	#NO_APP
	lw	s10, 1104(sp)
	lw	s9, 1108(sp)
	lui	a0, 256000
	sw	a0, 1104(sp)
	lui	a0, 787456
	sw	a0, 1108(sp)
	addi	a0, sp, 1104
	#APP
	#NO_APP
	lw	s2, 1104(sp)
	lw	s11, 1108(sp)
	mv	a0, s10
	mv	a1, s2
	call	__mulsf3
	mv	s3, a0
	mv	a0, s9
	mv	a1, s11
	call	__mulsf3
	mv	s1, a0
	mv	a0, s10
	mv	a1, s11
	call	__mulsf3
	mv	s8, a0
	mv	a0, s9
	mv	a1, s2
	call	__mulsf3
	mv	s0, a0
	mv	a0, s3
	mv	a1, s1
	call	__subsf3
	mv	s1, a0
	mv	a0, s0
	mv	a1, s8
	call	__addsf3
	mv	s8, a0
	mv	a0, s1
	mv	a1, s1
	call	__unordsf2
	beqz	a0, .LBB0_45
	j	.LBB0_50
.LBB0_45:
	sw	s1, 1104(sp)
	sw	s8, 1108(sp)
	addi	a0, sp, 1104
	#APP
	#NO_APP
	lw	a1, 1108(sp)
	lw	a0, 1104(sp)
	lui	a2, 256000
	sw	a2, 1104(sp)
	lui	a2, 787456
	sw	a2, 1108(sp)
	addi	a2, sp, 1104
	#APP
	#NO_APP
	lw	a3, 1108(sp)
	lw	a2, 1104(sp)
	call	__divsc3
	mv	s3, a0
	mv	s2, a1
	sw	s5, 4(sp)
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	sw	s4, 0(sp)
	mv	a2, s7
	mv	a3, s6
	lw	a4, 88(sp)                      # 4-byte Folded Reload
	lw	a5, 92(sp)                      # 4-byte Folded Reload
	lw	a6, 80(sp)                      # 4-byte Folded Reload
	lw	a7, 84(sp)                      # 4-byte Folded Reload
	call	printf
	mv	a0, s1
	call	__extendsfdf2
	mv	s5, a0
	mv	s4, a1
	mv	a0, s8
	call	__extendsfdf2
	mv	s6, a0
	mv	s7, a1
	mv	a0, s3
	call	__extendsfdf2
	mv	s0, a0
	mv	s1, a1
	mv	a0, s2
	call	__extendsfdf2
	sw	a1, 4(sp)
	lui	a1, %hi(.L.str.5)
	addi	a1, a1, %lo(.L.str.5)
	sw	a0, 0(sp)
	mv	a0, a1
	mv	a2, s5
	mv	a3, s4
	mv	a4, s6
	mv	a5, s7
	mv	a6, s0
	mv	a7, s1
	call	printf
	lui	a0, 516990
	addi	a0, a0, 1084
	sw	a0, 1108(sp)
	lui	a1, 557063
	addi	a5, a1, 1436
	sw	a5, 1104(sp)
	sw	a0, 1116(sp)
	sw	a5, 1112(sp)
	addi	a1, sp, 1104
	#APP
	#NO_APP
	lw	a4, 1116(sp)
	lw	a3, 1112(sp)
	lw	a2, 1108(sp)
	lw	a1, 1104(sp)
	sw	a0, 1108(sp)
	sw	a5, 1104(sp)
	sw	a0, 1116(sp)
	sw	a5, 1112(sp)
	addi	a0, sp, 1104
	#APP
	#NO_APP
	lw	a7, 1112(sp)
	lw	a6, 1108(sp)
	lw	a5, 1104(sp)
	lw	s1, 1116(sp)
	sw	s1, 0(sp)
	call	__divdc3
	lw	a5, 1116(sp)
	lw	a4, 1112(sp)
	lw	a3, 1108(sp)
	lw	a2, 1104(sp)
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
	sw	s0, 1084(sp)
	sw	s1, 1080(sp)
	sw	a5, 1076(sp)
	sw	a4, 1072(sp)
	sw	a2, 1068(sp)
	sw	a1, 1064(sp)
	sw	a0, 1060(sp)
	addi	a0, sp, 1088
	addi	a1, sp, 1072
	addi	a2, sp, 1056
	sw	a3, 1056(sp)
	call	__divtf3
	lw	s7, 1088(sp)
	lw	s3, 1092(sp)
	lw	s4, 1096(sp)
	lw	s1, 1100(sp)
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
	lw	s9, 1144(sp)
	lw	s11, 1148(sp)
	sw	s11, 92(sp)                     # 4-byte Folded Spill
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
	sw	s3, 76(sp)                      # 4-byte Folded Spill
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
	sw	s1, 892(sp)
	mv	s8, s1
	sw	s4, 888(sp)
	mv	s10, s4
	sw	s3, 884(sp)
	sw	s7, 880(sp)
	sw	s11, 876(sp)
	sw	s9, 872(sp)
	sw	s6, 868(sp)
	mv	s11, s6
	sw	s6, 72(sp)                      # 4-byte Folded Spill
	addi	a0, sp, 896
	addi	a1, sp, 880
	addi	a2, sp, 864
	sw	s2, 864(sp)
	mv	s6, s2
	sw	s2, 84(sp)                      # 4-byte Folded Spill
	call	__addtf3
	lw	s3, 896(sp)
	lw	s4, 900(sp)
	lw	s5, 904(sp)
	lw	s1, 908(sp)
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
	sw	s8, 844(sp)
	sw	s10, 80(sp)                     # 4-byte Folded Spill
	sw	s10, 840(sp)
	lw	s3, 76(sp)                      # 4-byte Folded Reload
	sw	s3, 836(sp)
	sw	s7, 832(sp)
	lw	s5, 92(sp)                      # 4-byte Folded Reload
	sw	s5, 828(sp)
	sw	s9, 824(sp)
	sw	s9, 88(sp)                      # 4-byte Folded Spill
	sw	s11, 820(sp)
	addi	a0, sp, 848
	addi	a1, sp, 832
	addi	a2, sp, 816
	sw	s6, 816(sp)
	call	__multf3
	lw	s6, 848(sp)
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	lw	s4, 852(sp)
	lw	s11, 856(sp)
	sw	s11, 24(sp)                     # 4-byte Folded Spill
	lw	s1, 860(sp)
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
	sw	s4, 20(sp)                      # 4-byte Folded Spill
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
	li	a0, 10
	call	putchar
	sw	s8, 764(sp)
	mv	s11, s8
	sw	s10, 760(sp)
	sw	s3, 756(sp)
	mv	s4, s3
	sw	s7, 752(sp)
	mv	s6, s7
	sw	s5, 780(sp)
	sw	s9, 776(sp)
	lw	s5, 72(sp)                      # 4-byte Folded Reload
	sw	s5, 772(sp)
	addi	a0, sp, 784
	addi	a1, sp, 768
	addi	a2, sp, 752
	lw	a3, 84(sp)                      # 4-byte Folded Reload
	sw	a3, 768(sp)
	call	__subtf3
	lw	s3, 784(sp)
	lw	s8, 788(sp)
	lw	s10, 792(sp)
	lw	s1, 796(sp)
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
	sw	s11, 716(sp)
	mv	s9, s11
	sw	s11, 32(sp)                     # 4-byte Folded Spill
	lw	s2, 80(sp)                      # 4-byte Folded Reload
	sw	s2, 712(sp)
	sw	s4, 708(sp)
	sw	s6, 704(sp)
	sw	s6, 36(sp)                      # 4-byte Folded Spill
	lw	a0, 92(sp)                      # 4-byte Folded Reload
	sw	a0, 732(sp)
	lw	a0, 88(sp)                      # 4-byte Folded Reload
	sw	a0, 728(sp)
	sw	s5, 724(sp)
	addi	a0, sp, 736
	addi	a1, sp, 720
	addi	a2, sp, 704
	lw	s11, 84(sp)                     # 4-byte Folded Reload
	sw	s11, 720(sp)
	call	__divtf3
	lw	s3, 736(sp)
	lw	s8, 740(sp)
	lw	s10, 744(sp)
	lw	s1, 748(sp)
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
	sw	s9, 1052(sp)
	sw	s2, 1048(sp)
	sw	s4, 1044(sp)
	addi	a0, sp, 1040
	sw	s6, 1040(sp)
	call	__trunctfdf2
	mv	s3, a0
	mv	s1, a1
	lui	a0, %hi(.L.str.12)
	addi	a1, a0, %lo(.L.str.12)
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
	lw	a0, 28(sp)                      # 4-byte Folded Reload
	sw	a0, 812(sp)
	lw	a0, 24(sp)                      # 4-byte Folded Reload
	sw	a0, 808(sp)
	lw	a0, 20(sp)                      # 4-byte Folded Reload
	sw	a0, 804(sp)
	addi	a0, sp, 800
	lw	a1, 16(sp)                      # 4-byte Folded Reload
	sw	a1, 800(sp)
	call	__trunctfsf2
	mv	s1, a0
	lui	a0, %hi(.L.str.13)
	addi	a1, a0, %lo(.L.str.13)
	mv	a0, s7
	mv	s2, s7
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
	li	a0, 10
	call	putchar
	lw	s7, 92(sp)                      # 4-byte Folded Reload
	sw	s7, 700(sp)
	lw	s6, 88(sp)                      # 4-byte Folded Reload
	sw	s6, 696(sp)
	sw	s5, 692(sp)
	addi	a0, sp, 688
	mv	s4, s11
	sw	s11, 688(sp)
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
	sw	s11, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	lw	a1, 1136(sp)
	lw	a0, 1140(sp)
	lw	a2, 1144(sp)
	lw	a3, 1148(sp)
	sw	a3, 540(sp)
	sw	a2, 536(sp)
	sw	a0, 532(sp)
	addi	a0, sp, 528
	sw	a1, 528(sp)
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
	sw	s7, 652(sp)
	sw	s6, 648(sp)
	sw	s5, 644(sp)
	sw	s11, 640(sp)
	sw	s7, 668(sp)
	sw	s6, 664(sp)
	sw	s5, 660(sp)
	addi	a0, sp, 672
	addi	a1, sp, 656
	addi	a2, sp, 640
	sw	s11, 656(sp)
	call	__multf3
	lw	s7, 672(sp)
	lw	s11, 676(sp)
	lw	s10, 680(sp)
	lw	s8, 684(sp)
	sw	s8, 636(sp)
	sw	s10, 632(sp)
	sw	s11, 628(sp)
	addi	a0, sp, 624
	sw	s7, 624(sp)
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
	sw	s8, 620(sp)
	sw	s10, 616(sp)
	sw	s11, 612(sp)
	addi	a0, sp, 608
	sw	s7, 608(sp)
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
	lw	a2, 1140(sp)
	lw	a1, 1136(sp)
	addi	a0, sp, 512
	call	__extenddftf2
	lw	s3, 512(sp)
	lw	s4, 516(sp)
	lw	s5, 520(sp)
	lw	s1, 524(sp)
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
	lw	a1, 1136(sp)
	addi	a0, sp, 496
	call	__extendsftf2
	lw	s3, 496(sp)
	lw	s4, 500(sp)
	lw	s5, 504(sp)
	lw	s1, 508(sp)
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
	addi	a0, sp, 480
	call	__floatsitf
	lw	s3, 480(sp)
	lw	s4, 484(sp)
	lw	s5, 488(sp)
	lw	s1, 492(sp)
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
	addi	a0, sp, 464
	call	__floatunsitf
	lw	s3, 464(sp)
	lw	s4, 468(sp)
	lw	s5, 472(sp)
	lw	s1, 476(sp)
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
	addi	a0, sp, 448
	call	__floatditf
	lw	s3, 448(sp)
	lw	s4, 452(sp)
	lw	s5, 456(sp)
	lw	s1, 460(sp)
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
	addi	a0, sp, 432
	call	__floatunditf
	lw	s3, 432(sp)
	lw	s4, 436(sp)
	lw	s5, 440(sp)
	lw	s1, 444(sp)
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
	sw	s4, 1020(sp)
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	sw	s3, 1016(sp)
	lw	s1, 48(sp)                      # 4-byte Folded Reload
	sw	s1, 1012(sp)
	lw	s0, 52(sp)                      # 4-byte Folded Reload
	sw	s0, 1008(sp)
	lw	s6, 32(sp)                      # 4-byte Folded Reload
	sw	s6, 1036(sp)
	lw	s10, 80(sp)                     # 4-byte Folded Reload
	sw	s10, 1032(sp)
	lw	s9, 76(sp)                      # 4-byte Folded Reload
	sw	s9, 1028(sp)
	addi	a0, sp, 1024
	addi	a1, sp, 1008
	lw	s5, 36(sp)                      # 4-byte Folded Reload
	sw	s5, 1024(sp)
	call	__lttf2
	slti	a0, a0, 0
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 988(sp)
	mv	s8, s4
	sw	s3, 984(sp)
	mv	s7, s3
	sw	s1, 980(sp)
	sw	s0, 976(sp)
	sw	s6, 1004(sp)
	sw	s10, 1000(sp)
	mv	s11, s10
	sw	s9, 996(sp)
	mv	s10, s9
	addi	a0, sp, 992
	addi	a1, sp, 976
	sw	s5, 992(sp)
	mv	s9, s5
	call	__gttf2
	sgtz	a0, a0
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	lw	a0, 60(sp)                      # 4-byte Folded Reload
	sw	a0, 956(sp)
	lw	a0, 64(sp)                      # 4-byte Folded Reload
	sw	a0, 952(sp)
	lw	a0, 68(sp)                      # 4-byte Folded Reload
	sw	a0, 948(sp)
	lw	a0, 56(sp)                      # 4-byte Folded Reload
	sw	a0, 944(sp)
	sw	s6, 972(sp)
	sw	s11, 968(sp)
	sw	s10, 964(sp)
	addi	a0, sp, 960
	addi	a1, sp, 944
	sw	s5, 960(sp)
	call	__letf2
	slti	a0, a0, 1
	sw	a0, 68(sp)                      # 4-byte Folded Spill
	sw	s4, 588(sp)
	sw	s3, 584(sp)
	sw	s1, 580(sp)
	sw	s0, 576(sp)
	lw	s4, 92(sp)                      # 4-byte Folded Reload
	sw	s4, 604(sp)
	lw	s3, 88(sp)                      # 4-byte Folded Reload
	sw	s3, 600(sp)
	lw	s2, 72(sp)                      # 4-byte Folded Reload
	sw	s2, 596(sp)
	addi	a0, sp, 592
	addi	a1, sp, 576
	lw	s5, 84(sp)                      # 4-byte Folded Reload
	sw	s5, 592(sp)
	call	__getf2
	slti	a0, a0, 0
	xori	a0, a0, 1
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	sw	s8, 924(sp)
	sw	s7, 920(sp)
	sw	s1, 916(sp)
	sw	s0, 912(sp)
	sw	s6, 940(sp)
	sw	s11, 936(sp)
	sw	s10, 932(sp)
	addi	a0, sp, 928
	addi	a1, sp, 912
	sw	s9, 928(sp)
	call	__eqtf2
	seqz	s0, a0
	sw	s4, 556(sp)
	sw	s3, 552(sp)
	sw	s2, 548(sp)
	sw	s5, 544(sp)
	sw	s4, 572(sp)
	sw	s3, 568(sp)
	sw	s2, 564(sp)
	addi	a0, sp, 560
	addi	a1, sp, 544
	sw	s5, 560(sp)
	call	__unordtf2
	snez	a6, a0
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	lw	a1, 28(sp)                      # 4-byte Folded Reload
	lw	a2, 24(sp)                      # 4-byte Folded Reload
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
	sw	a3, 412(sp)
	sw	a2, 408(sp)
	sw	a1, 404(sp)
	sw	a0, 400(sp)
	sw	s0, 396(sp)
	sw	s1, 392(sp)
	sw	a5, 388(sp)
	addi	a0, sp, 416
	addi	a1, sp, 400
	addi	a2, sp, 384
	sw	a4, 384(sp)
	call	__multf3
	lw	s0, 428(sp)
	lw	s5, 424(sp)
	lw	s4, 420(sp)
	lw	s3, 416(sp)
	li	s1, 15
.LBB0_46:                               # =>This Inner Loop Header: Depth=1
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
	sw	s3, 352(sp)
	sw	s4, 356(sp)
	sw	s5, 360(sp)
	sw	a3, 348(sp)
	sw	a2, 344(sp)
	sw	a1, 340(sp)
	sw	a0, 336(sp)
	addi	a0, sp, 368
	addi	a1, sp, 352
	addi	a2, sp, 336
	sw	s0, 364(sp)
	call	__multf3
	lw	s0, 380(sp)
	lw	s5, 376(sp)
	lw	s4, 372(sp)
	lw	s3, 368(sp)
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
	addi	s7, a0, %lo(.L.str.27)
	mv	a0, s7
	call	printf
	slli	a1, s0, 8
	srli	a1, a1, 24
	mv	a0, s7
	call	printf
	slli	a1, s0, 16
	srli	a1, a1, 24
	mv	a0, s7
	call	printf
	andi	a1, s0, 255
	mv	a0, s7
	call	printf
	srli	a1, s5, 24
	mv	a0, s7
	call	printf
	slli	a1, s5, 8
	srli	a1, a1, 24
	mv	a0, s7
	call	printf
	slli	a1, s5, 16
	srli	a1, a1, 24
	mv	a0, s7
	call	printf
	andi	a1, s5, 255
	mv	a0, s7
	call	printf
	srli	a1, s4, 24
	mv	a0, s7
	call	printf
	slli	a1, s4, 8
	srli	a1, a1, 24
	mv	a0, s7
	call	printf
	slli	a1, s4, 16
	srli	a1, a1, 24
	mv	a0, s7
	call	printf
	andi	a1, s4, 255
	mv	a0, s7
	call	printf
	srli	a1, s3, 24
	mv	a0, s7
	call	printf
	slli	a1, s3, 8
	srli	a1, a1, 24
	mv	a0, s7
	call	printf
	slli	a1, s3, 16
	srli	a1, a1, 24
	mv	a0, s7
	call	printf
	andi	a1, s3, 255
	mv	a0, s7
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, 253133
	addi	a0, a0, -819
	sw	a0, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	lw	a0, 1136(sp)
	call	__truncsfhf2
	lui	a1, 265984
	addi	a1, a1, -512
	sw	a1, 1140(sp)
	sw	zero, 1136(sp)
	addi	a1, sp, 1136
	#APP
	#NO_APP
	lw	s4, 1140(sp)
	lw	s1, 1136(sp)
	lui	a1, 257171
	addi	a1, a1, -1421
	sw	a1, 1140(sp)
	lui	a1, 463118
	addi	a1, a1, 1108
	sw	a1, 1136(sp)
	addi	a1, sp, 1136
	#APP
	#NO_APP
	lw	s5, 1140(sp)
	lw	s6, 1136(sp)
	mv	s3, a0
	lui	a0, %hi(.L.str.29)
	addi	a1, a0, %lo(.L.str.29)
	mv	a0, s2
	call	printf
	slli	a1, s3, 16
	srli	a1, a1, 24
	mv	a0, s7
	call	printf
	andi	a1, s3, 255
	mv	a0, s7
	call	printf
	mv	a0, s1
	mv	a1, s4
	call	__truncdfhf2
	mv	s1, a0
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.30)
	addi	a1, a0, %lo(.L.str.30)
	mv	a0, s2
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s7
	call	printf
	andi	a1, s1, 255
	mv	a0, s7
	call	printf
	mv	a0, s6
	mv	a1, s5
	call	__truncdfhf2
	mv	s4, a0
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.31)
	addi	a1, a0, %lo(.L.str.31)
	mv	a0, s2
	call	printf
	slli	a1, s4, 16
	srli	a1, a1, 24
	mv	a0, s7
	call	printf
	andi	a1, s4, 255
	mv	a0, s7
	call	printf
	li	a0, 10
	call	putchar
	sh	s3, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	lh	a0, 1136(sp)
	call	__extendhfsf2
	mv	s1, a0
	lui	a0, %hi(.L.str.32)
	addi	a1, a0, %lo(.L.str.32)
	mv	a0, s2
	call	printf
	srli	a1, s1, 24
	mv	a0, s7
	call	printf
	slli	a1, s1, 8
	srli	a1, a1, 24
	mv	a0, s7
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s7
	call	printf
	andi	a1, s1, 255
	mv	a0, s7
	call	printf
	li	a0, 10
	call	putchar
	sh	s4, 1136(sp)
	addi	a0, sp, 1136
	#APP
	#NO_APP
	lh	a0, 1136(sp)
	call	__extendhfsf2
	call	__extendsfdf2
	mv	s3, a0
	mv	s1, a1
	lui	a0, %hi(.L.str.33)
	addi	a1, a0, %lo(.L.str.33)
	mv	a0, s2
	call	printf
	srli	a1, s1, 24
	mv	a0, s7
	call	printf
	slli	a1, s1, 8
	srli	a1, a1, 24
	mv	a0, s7
	call	printf
	slli	a1, s1, 16
	srli	a1, a1, 24
	mv	a0, s7
	call	printf
	andi	a1, s1, 255
	mv	a0, s7
	call	printf
	srli	a1, s3, 24
	mv	a0, s7
	call	printf
	slli	a1, s3, 8
	srli	a1, a1, 24
	mv	a0, s7
	call	printf
	slli	a1, s3, 16
	srli	a1, a1, 24
	mv	a0, s7
	call	printf
	andi	a1, s3, 255
	mv	a0, s7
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
	sw	a3, 316(sp)
	sw	a1, 312(sp)
	sw	a0, 308(sp)
	addi	a0, sp, 320
	addi	a1, sp, 304
	sw	a2, 304(sp)
	call	sqrtl
	lw	s2, 320(sp)
	lw	s3, 324(sp)
	lw	s0, 328(sp)
	lw	s1, 332(sp)
	lui	a0, 262233
	sw	a0, 220(sp)
	sw	zero, 216(sp)
	sw	zero, 212(sp)
	sw	zero, 208(sp)
	sw	s1, 236(sp)
	sw	s0, 232(sp)
	sw	s3, 228(sp)
	addi	a0, sp, 240
	addi	a1, sp, 224
	addi	a2, sp, 208
	sw	s2, 224(sp)
	call	__multf3
	lw	a2, 240(sp)
	lw	a0, 244(sp)
	lw	a1, 248(sp)
	lw	a3, 252(sp)
	sw	a3, 188(sp)
	sw	a1, 184(sp)
	sw	a0, 180(sp)
	addi	a0, sp, 192
	addi	a1, sp, 176
	sw	a2, 176(sp)
	call	floorl
	lw	s4, 192(sp)
	lw	s5, 196(sp)
	lw	s6, 200(sp)
	lw	s7, 204(sp)
	lui	a0, 786521
	sw	a0, 140(sp)
	sw	zero, 136(sp)
	sw	zero, 132(sp)
	sw	zero, 128(sp)
	sw	s1, 156(sp)
	sw	s0, 152(sp)
	sw	s3, 148(sp)
	addi	a0, sp, 160
	addi	a1, sp, 144
	addi	a2, sp, 128
	sw	s2, 144(sp)
	call	__multf3
	lw	a2, 160(sp)
	lw	a0, 164(sp)
	lw	a1, 168(sp)
	lw	a3, 172(sp)
	sw	a3, 108(sp)
	sw	a1, 104(sp)
	sw	a0, 100(sp)
	addi	a0, sp, 112
	addi	a1, sp, 96
	sw	a2, 96(sp)
	call	roundl
	lw	a0, 112(sp)
	lw	a1, 116(sp)
	lw	a2, 120(sp)
	lw	a3, 124(sp)
	sw	s1, 300(sp)
	sw	s0, 296(sp)
	sw	s3, 292(sp)
	sw	s2, 288(sp)
	sw	a3, 268(sp)
	sw	a2, 264(sp)
	sw	a1, 260(sp)
	sw	a0, 256(sp)
	sw	s7, 284(sp)
	sw	s6, 280(sp)
	sw	s5, 276(sp)
	lui	a0, %hi(.L.str.34)
	addi	a0, a0, %lo(.L.str.34)
	addi	a1, sp, 288
	addi	a2, sp, 272
	addi	a3, sp, 256
	sw	s4, 272(sp)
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
	lw	ra, 1212(sp)                    # 4-byte Folded Reload
	lw	s0, 1208(sp)                    # 4-byte Folded Reload
	lw	s1, 1204(sp)                    # 4-byte Folded Reload
	lw	s2, 1200(sp)                    # 4-byte Folded Reload
	lw	s3, 1196(sp)                    # 4-byte Folded Reload
	lw	s4, 1192(sp)                    # 4-byte Folded Reload
	lw	s5, 1188(sp)                    # 4-byte Folded Reload
	lw	s6, 1184(sp)                    # 4-byte Folded Reload
	lw	s7, 1180(sp)                    # 4-byte Folded Reload
	lw	s8, 1176(sp)                    # 4-byte Folded Reload
	lw	s9, 1172(sp)                    # 4-byte Folded Reload
	lw	s10, 1168(sp)                   # 4-byte Folded Reload
	lw	s11, 1164(sp)                   # 4-byte Folded Reload
	addi	sp, sp, 1216
	ret
.LBB0_48:
	lw	s9, 68(sp)                      # 4-byte Folded Reload
	lw	s8, 64(sp)                      # 4-byte Folded Reload
	lw	s5, 72(sp)                      # 4-byte Folded Reload
	lw	s4, 76(sp)                      # 4-byte Folded Reload
	lw	s3, 80(sp)                      # 4-byte Folded Reload
	lw	s11, 84(sp)                     # 4-byte Folded Reload
	lw	s2, 88(sp)                      # 4-byte Folded Reload
	lw	s10, 92(sp)                     # 4-byte Folded Reload
	mv	a0, s1
	mv	a1, s0
	mv	a2, s1
	mv	a3, s0
	call	__unorddf2
	bnez	a0, .LBB0_49
	j	.LBB0_44
.LBB0_49:
	addi	a0, sp, 1136
	sw	s9, 0(sp)
	mv	a1, s11
	mv	a2, s10
	mv	a3, s3
	mv	a4, s2
	mv	a5, s5
	mv	a6, s4
	mv	a7, s8
	call	__muldc3
	lw	s6, 1140(sp)
	lw	s7, 1136(sp)
	lw	s0, 1148(sp)
	lw	s1, 1144(sp)
	j	.LBB0_44
.LBB0_50:
	mv	a0, s8
	mv	a1, s8
	call	__unordsf2
	bnez	a0, .LBB0_51
	j	.LBB0_45
.LBB0_51:
	mv	a0, s10
	mv	a1, s9
	mv	a2, s2
	mv	a3, s11
	call	__mulsc3
	mv	s1, a0
	mv	s8, a1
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

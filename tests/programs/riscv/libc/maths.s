	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"maths.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -256
	sw	ra, 252(sp)                     # 4-byte Folded Spill
	sw	s0, 248(sp)                     # 4-byte Folded Spill
	sw	s1, 244(sp)                     # 4-byte Folded Spill
	sw	s2, 240(sp)                     # 4-byte Folded Spill
	sw	s3, 236(sp)                     # 4-byte Folded Spill
	sw	s4, 232(sp)                     # 4-byte Folded Spill
	sw	s5, 228(sp)                     # 4-byte Folded Spill
	sw	s6, 224(sp)                     # 4-byte Folded Spill
	sw	s7, 220(sp)                     # 4-byte Folded Spill
	sw	s8, 216(sp)                     # 4-byte Folded Spill
	sw	s9, 212(sp)                     # 4-byte Folded Spill
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	sin
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_3
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_1
	j	.LBB0_4
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_1
.LBB0_4:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a3, 524288
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 261423
	addi	a3, a0, -1587
	lui	a2, 655360
	mv	a0, s0
	call	printf
	lui	a0, 785994
	addi	a3, a0, -658
	lui	a2, 393216
	mv	a0, s0
	call	printf
	lui	a0, 261807
	addi	a3, a0, -684
	lui	a2, 524288
	mv	a0, s0
	call	printf
	lui	a0, 261887
	addi	a3, a0, -1158
	lui	a2, 655360
	mv	a0, s0
	call	printf
	lui	a0, 785970
	addi	a3, a0, 1711
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 785943
	addi	a3, a0, -1889
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 260928
	addi	a3, a0, -684
	lui	a2, 655360
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	cos
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_7
# %bb.6:                                #   in Loop: Header=BB0_5 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_5
	j	.LBB0_8
.LBB0_7:                                #   in Loop: Header=BB0_5 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_5
.LBB0_8:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 261865
	addi	a3, a0, 541
	lui	a2, 917504
	mv	a0, s0
	call	printf
	lui	a0, 261768
	addi	a3, a0, -1642
	lui	a2, 393216
	mv	a0, s0
	call	printf
	lui	a0, 261653
	addi	a3, a0, -1496
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 260898
	addi	a3, a0, -1067
	lui	a2, 262144
	mv	a0, s0
	call	printf
	lui	a0, 786074
	addi	a3, a0, 759
	lui	a2, 917504
	mv	a0, s0
	call	printf
	lui	a0, 786094
	addi	a3, a0, -1620
	lui	a2, 524288
	mv	a0, s0
	call	printf
	lui	a0, 786174
	addi	a3, a0, 1788
	lui	a2, 917504
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	tan
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_11
# %bb.10:                               #   in Loop: Header=BB0_9 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_9
	j	.LBB0_12
.LBB0_11:                               #   in Loop: Header=BB0_9 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_9
.LBB0_12:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a3, 524288
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 261437
	addi	a3, a0, -982
	lui	a2, 393216
	mv	a0, s0
	call	printf
	lui	a0, 786095
	addi	a3, a0, 1030
	lui	a2, 786432
	mv	a0, s0
	call	printf
	lui	a0, 262031
	addi	a3, a0, -1244
	lui	a2, 393216
	mv	a0, s0
	call	printf
	lui	a0, 262851
	addi	a3, a0, 1005
	lui	a2, 393216
	mv	a0, s0
	call	printf
	lui	a0, 261758
	addi	a3, a0, 1947
	lui	a2, 262144
	mv	a0, s0
	call	printf
	lui	a0, 261708
	addi	a3, a0, -161
	lui	a2, 262144
	mv	a0, s0
	call	printf
	lui	a0, 785217
	addi	a3, a0, -768
	lui	a2, 786432
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	asin
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_15
# %bb.14:                               #   in Loop: Header=BB0_13 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_13
	j	.LBB0_16
.LBB0_15:                               #   in Loop: Header=BB0_13 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_13
.LBB0_16:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a3, 524288
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 261432
	addi	a3, a3, 21
	lui	a2, 655360
	mv	a0, s0
	call	printf
	lui	a3, 786061
	addi	a3, a3, 14
	lui	a2, 393216
	mv	a0, s0
	call	printf
	lui	a0, 262034
	addi	a3, a0, 507
	lui	a2, 393216
	mv	a0, s0
	call	printf
	lui	a0, 261120
	call	asinf
	mv	s1, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_17
	j	.LBB0_385
.LBB0_17:
	mv	a0, s1
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
.LBB0_18:
	lui	a0, 786944
	call	asinf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_19
	j	.LBB0_386
.LBB0_19:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_20:
	lui	a0, 266752
	call	asinf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_21
	j	.LBB0_387
.LBB0_21:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_22:
	lui	a0, 280997
	addi	a0, a0, 555
	call	asinf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_23
	j	.LBB0_388
.LBB0_23:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_24:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_25:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	acos
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_25 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_25
	j	.LBB0_28
.LBB0_27:                               #   in Loop: Header=BB0_25 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_25
.LBB0_28:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a0, 262034
	addi	s1, a0, 507
	lui	a2, 393216
	mv	a0, s0
	mv	a3, s1
	call	printf
	lui	a2, 393216
	mv	a0, s0
	mv	a3, s1
	call	printf
	lui	a0, 261956
	addi	a3, a0, 501
	lui	a2, 917504
	mv	a0, s0
	call	printf
	lui	a0, 262188
	addi	a3, a0, 1281
	lui	a2, 262144
	mv	a0, s0
	call	printf
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a0, 261120
	call	acosf
	mv	s1, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_29
	j	.LBB0_389
.LBB0_29:
	mv	a0, s1
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
.LBB0_30:
	lui	a0, 786944
	call	acosf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_31
	j	.LBB0_390
.LBB0_31:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_32:
	lui	a0, 266752
	call	acosf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_33
	j	.LBB0_391
.LBB0_33:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_34:
	lui	a0, 280997
	addi	a0, a0, 555
	call	acosf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_35
	j	.LBB0_392
.LBB0_35:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_36:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_37:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	atan
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_39
# %bb.38:                               #   in Loop: Header=BB0_37 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_37
	j	.LBB0_40
.LBB0_39:                               #   in Loop: Header=BB0_37 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_37
.LBB0_40:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a3, 524288
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 261418
	addi	a3, a0, 1850
	lui	a2, 524288
	mv	a0, s0
	call	printf
	lui	a0, 785977
	addi	a3, a0, -1263
	lui	a2, 131072
	mv	a0, s0
	call	printf
	lui	a0, 261778
	addi	a3, a0, 507
	lui	a2, 393216
	mv	a0, s0
	call	printf
	lui	a0, 261879
	addi	a3, a0, 779
	lui	a2, 917504
	mv	a0, s0
	call	printf
	lui	a0, 786225
	addi	a3, a0, -1171
	lui	a2, 524288
	mv	a0, s0
	call	printf
	lui	a0, 262009
	addi	a3, a0, -1603
	lui	a2, 131072
	mv	a0, s0
	call	printf
	lui	a0, 262034
	addi	a3, a0, -342
	mv	a0, s0
	li	a2, 0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_41:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	sinh
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_43
# %bb.42:                               #   in Loop: Header=BB0_41 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_41
	j	.LBB0_44
.LBB0_43:                               #   in Loop: Header=BB0_41 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_41
.LBB0_44:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a3, 524288
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 261432
	addi	a3, a0, -702
	lui	a2, 786432
	mv	a0, s0
	call	printf
	lui	a0, 786052
	addi	a3, a0, 1617
	lui	a2, 262144
	mv	a0, s0
	call	printf
	lui	a0, 261933
	addi	a3, a0, -609
	lui	a2, 786432
	mv	a0, s0
	call	printf
	lui	a0, 262161
	addi	a3, a0, -1853
	lui	a2, 655360
	mv	a0, s0
	call	printf
	lui	a0, 786819
	addi	a3, a0, 872
	lui	a2, 786432
	mv	a0, s0
	call	printf
	lui	a0, 265304
	addi	a3, a0, 669
	lui	a2, 786432
	mv	a0, s0
	call	printf
	lui	a0, 280997
	addi	a0, a0, 555
	call	sinhf
	mv	s1, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_45
	j	.LBB0_393
.LBB0_45:
	mv	a0, s1
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
.LBB0_46:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_47:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	cosh
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_49
# %bb.48:                               #   in Loop: Header=BB0_47 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_47
	j	.LBB0_50
.LBB0_49:                               #   in Loop: Header=BB0_47 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_47
.LBB0_50:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 261900
	addi	a3, a0, -1612
	lui	a2, 917504
	mv	a0, s0
	call	printf
	lui	a0, 261953
	addi	a3, a0, 1324
	lui	a2, 131072
	mv	a0, s0
	call	printf
	lui	a0, 262027
	addi	a3, a0, 117
	lui	a2, 393216
	mv	a0, s0
	call	printf
	lui	a0, 262189
	addi	a3, a0, 444
	lui	a2, 131072
	mv	a0, s0
	call	printf
	lui	a0, 262536
	addi	a3, a0, 1910
	lui	a2, 917504
	mv	a0, s0
	call	printf
	lui	a0, 265304
	addi	a3, a0, 669
	lui	a2, 917504
	mv	a0, s0
	call	printf
	lui	a0, 280997
	addi	a0, a0, 555
	call	coshf
	mv	s1, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_51
	j	.LBB0_394
.LBB0_51:
	mv	a0, s1
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
.LBB0_52:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.10)
	addi	a0, a0, %lo(.L.str.10)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_53:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	tanh
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_55
# %bb.54:                               #   in Loop: Header=BB0_53 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_53
	j	.LBB0_56
.LBB0_55:                               #   in Loop: Header=BB0_53 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_53
.LBB0_56:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	li	a0, 0
	call	tanhf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a0, 524288
	call	tanhf
	lui	a3, 524288
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 256410
	addi	a0, a0, -1638
	call	tanhf
	lui	a0, 261418
	addi	a3, a0, 1245
	lui	a2, 786432
	mv	a0, s0
	call	printf
	lui	a0, 783155
	addi	a0, a0, 819
	call	tanhf
	lui	a0, 785973
	addi	a3, a0, 1787
	lui	a2, 131072
	mv	a0, s0
	call	printf
	lui	a0, 260096
	call	tanhf
	lui	a0, 261766
	addi	a3, a0, -262
	lui	a2, 786432
	mv	a0, s0
	call	printf
	lui	a0, 261120
	call	tanhf
	lui	a0, 261839
	addi	a3, a0, 1785
	lui	a2, 524288
	mv	a0, s0
	call	printf
	lui	a0, 786944
	call	tanhf
	lui	a0, 786169
	addi	a3, a0, 600
	lui	a2, 131072
	mv	a0, s0
	call	printf
	lui	a0, 266752
	call	tanhf
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 280997
	addi	a0, a0, 555
	call	tanhf
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_57:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	asinh
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_59
# %bb.58:                               #   in Loop: Header=BB0_57 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_57
	j	.LBB0_60
.LBB0_59:                               #   in Loop: Header=BB0_57 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_57
.LBB0_60:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	li	a0, 0
	call	asinhf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_61
	j	.LBB0_395
.LBB0_61:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_62:
	lui	a0, 524288
	call	asinhf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_63
	j	.LBB0_396
.LBB0_63:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_64:
	lui	a0, 256410
	addi	a0, a0, -1638
	call	asinhf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_65
	j	.LBB0_397
.LBB0_65:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_66:
	lui	a0, 783155
	addi	a0, a0, 819
	call	asinhf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_67
	j	.LBB0_398
.LBB0_67:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_68:
	lui	a0, 260096
	call	asinhf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_69
	j	.LBB0_399
.LBB0_69:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_70:
	lui	a0, 261120
	call	asinhf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_71
	j	.LBB0_400
.LBB0_71:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_72:
	lui	a0, 786944
	call	asinhf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_73
	j	.LBB0_401
.LBB0_73:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_74:
	lui	a0, 266752
	call	asinhf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_75
	j	.LBB0_402
.LBB0_75:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_76:
	lui	a0, 280997
	addi	a0, a0, 555
	call	asinhf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_77
	j	.LBB0_403
.LBB0_77:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_78:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_79:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	acosh
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_81
# %bb.80:                               #   in Loop: Header=BB0_79 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_79
	j	.LBB0_82
.LBB0_81:                               #   in Loop: Header=BB0_79 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_79
.LBB0_82:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	li	a0, 0
	call	acoshf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_83
	j	.LBB0_404
.LBB0_83:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_84:
	lui	a0, 524288
	call	acoshf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_85
	j	.LBB0_405
.LBB0_85:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_86:
	lui	a0, 256410
	addi	a0, a0, -1638
	call	acoshf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_87
	j	.LBB0_406
.LBB0_87:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_88:
	lui	a0, 783155
	addi	a0, a0, 819
	call	acoshf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_89
	j	.LBB0_407
.LBB0_89:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_90:
	lui	a0, 260096
	call	acoshf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_91
	j	.LBB0_408
.LBB0_91:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_92:
	lui	a0, 261120
	call	acoshf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_93
	j	.LBB0_409
.LBB0_93:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_94:
	lui	a0, 786944
	call	acoshf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_95
	j	.LBB0_410
.LBB0_95:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_96:
	lui	a0, 266752
	call	acoshf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_97
	j	.LBB0_411
.LBB0_97:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_98:
	lui	a0, 280997
	addi	a0, a0, 555
	call	acoshf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_99
	j	.LBB0_412
.LBB0_99:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_100:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_101:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	atanh
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_103
# %bb.102:                              #   in Loop: Header=BB0_101 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_101
	j	.LBB0_104
.LBB0_103:                              #   in Loop: Header=BB0_101 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_101
.LBB0_104:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	li	a0, 0
	call	atanhf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_105
	j	.LBB0_413
.LBB0_105:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_106:
	lui	a0, 524288
	call	atanhf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_107
	j	.LBB0_414
.LBB0_107:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_108:
	lui	a0, 256410
	addi	a0, a0, -1638
	call	atanhf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_109
	j	.LBB0_415
.LBB0_109:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_110:
	lui	a0, 783155
	addi	a0, a0, 819
	call	atanhf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_111
	j	.LBB0_416
.LBB0_111:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_112:
	lui	a0, 260096
	call	atanhf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_113
	j	.LBB0_417
.LBB0_113:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_114:
	lui	a0, 261120
	call	atanhf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_115
	j	.LBB0_418
.LBB0_115:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_116:
	lui	a0, 786944
	call	atanhf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_117
	j	.LBB0_419
.LBB0_117:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_118:
	lui	a0, 266752
	call	atanhf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_119
	j	.LBB0_420
.LBB0_119:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_120:
	lui	a0, 280997
	addi	a0, a0, 555
	call	atanhf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_121
	j	.LBB0_421
.LBB0_121:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_122:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.14)
	addi	a0, a0, %lo(.L.str.14)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_123:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	exp
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_125
# %bb.124:                              #   in Loop: Header=BB0_123 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_123
	j	.LBB0_126
.LBB0_125:                              #   in Loop: Header=BB0_123 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_123
.LBB0_126:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 261978
	addi	a3, a0, -1787
	lui	a2, 655360
	mv	a0, s0
	call	printf
	lui	a0, 261629
	addi	a3, a0, -2035
	lui	a2, 786432
	mv	a0, s0
	call	printf
	lui	a0, 262236
	addi	a3, a0, -246
	lui	a2, 524288
	mv	a0, s0
	call	printf
	lui	a0, 262431
	addi	a3, a0, -705
	lui	a2, 917504
	mv	a0, s0
	call	printf
	lui	a0, 260944
	addi	a3, a0, 901
	lui	a2, 786432
	mv	a0, s0
	call	printf
	lui	a0, 265560
	addi	a3, a0, 669
	lui	a2, 786432
	mv	a0, s0
	call	printf
	lui	a0, 280997
	addi	a0, a0, 555
	call	expf
	mv	s1, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_127
	j	.LBB0_422
.LBB0_127:
	mv	a0, s1
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
.LBB0_128:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.15)
	addi	a0, a0, %lo(.L.str.15)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_129:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	exp2
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_131
# %bb.130:                              #   in Loop: Header=BB0_129 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_129
	j	.LBB0_132
.LBB0_131:                              #   in Loop: Header=BB0_129 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_129
.LBB0_132:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 261947
	addi	a3, a0, 708
	lui	a2, 524288
	mv	a0, s0
	call	printf
	lui	a0, 261691
	addi	a3, a0, 708
	lui	a2, 524288
	mv	a0, s0
	call	printf
	lui	a3, 262144
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 262250
	addi	a3, a0, 158
	lui	a2, 393216
	mv	a0, s0
	call	printf
	lui	a0, 261226
	addi	a3, a0, 158
	lui	a2, 393216
	mv	a0, s0
	call	printf
	lui	a3, 264448
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 280997
	addi	a0, a0, 555
	call	exp2f
	mv	s1, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_133
	j	.LBB0_423
.LBB0_133:
	mv	a0, s1
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
.LBB0_134:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_135:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	expm1
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_137
# %bb.136:                              #   in Loop: Header=BB0_135 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_135
	j	.LBB0_138
.LBB0_137:                              #   in Loop: Header=BB0_135 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_135
.LBB0_138:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	li	a0, 0
	call	expm1f
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_139
	j	.LBB0_424
.LBB0_139:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_140:
	lui	a0, 524288
	call	expm1f
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_141
	j	.LBB0_425
.LBB0_141:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_142:
	lui	a0, 256410
	addi	a0, a0, -1638
	call	expm1f
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_143
	j	.LBB0_426
.LBB0_143:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_144:
	lui	a0, 783155
	addi	a0, a0, 819
	call	expm1f
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_145
	j	.LBB0_427
.LBB0_145:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_146:
	lui	a0, 260096
	call	expm1f
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_147
	j	.LBB0_428
.LBB0_147:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_148:
	lui	a0, 261120
	call	expm1f
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_149
	j	.LBB0_429
.LBB0_149:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_150:
	lui	a0, 786944
	call	expm1f
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_151
	j	.LBB0_430
.LBB0_151:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_152:
	lui	a0, 266752
	call	expm1f
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_153
	j	.LBB0_431
.LBB0_153:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_154:
	lui	a0, 280997
	addi	a0, a0, 555
	call	expm1f
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_155
	j	.LBB0_432
.LBB0_155:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_156:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_157:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	log
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_159
# %bb.158:                              #   in Loop: Header=BB0_157 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_157
	j	.LBB0_160
.LBB0_159:                              #   in Loop: Header=BB0_157 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_157
.LBB0_160:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	li	a0, 0
	call	logf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_161
	j	.LBB0_433
.LBB0_161:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_162:
	lui	a0, 524288
	call	logf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_163
	j	.LBB0_434
.LBB0_163:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_164:
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a0, 786228
	addi	a3, a0, 889
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 783155
	addi	a0, a0, 819
	call	logf
	mv	s1, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_165
	j	.LBB0_435
.LBB0_165:
	mv	a0, s1
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
.LBB0_166:
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a0, 261535
	addi	a3, a0, 803
	lui	a2, 917504
	mv	a0, s0
	call	printf
	lui	a0, 786944
	call	logf
	mv	s1, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_167
	j	.LBB0_436
.LBB0_167:
	mv	a0, s1
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
.LBB0_168:
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a0, 262183
	addi	a3, a0, -1103
	lui	a2, 786432
	mv	a0, s0
	call	printf
	lui	a0, 262600
	addi	a3, a0, -1711
	lui	a2, 917504
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_169:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	log2
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_171
# %bb.170:                              #   in Loop: Header=BB0_169 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_169
	j	.LBB0_172
.LBB0_171:                              #   in Loop: Header=BB0_169 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_169
.LBB0_172:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	li	a0, 0
	call	log2f
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_173
	j	.LBB0_437
.LBB0_173:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_174:
	lui	a0, 524288
	call	log2f
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_175
	j	.LBB0_438
.LBB0_175:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_176:
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a0, 786365
	addi	a3, a0, -1380
	lui	a2, 393216
	mv	a0, s0
	call	printf
	lui	a0, 783155
	addi	a0, a0, 819
	call	log2f
	mv	s1, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_177
	j	.LBB0_439
.LBB0_177:
	mv	a0, s1
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
.LBB0_178:
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a0, 261676
	addi	a3, a0, -2045
	lui	a2, 262144
	mv	a0, s0
	call	printf
	lui	a0, 786944
	call	log2f
	mv	s1, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_179
	j	.LBB0_440
.LBB0_179:
	mv	a0, s1
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
.LBB0_180:
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a0, 262313
	addi	a3, a0, 847
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 262729
	addi	a3, a0, -1502
	mv	a0, s0
	li	a2, 0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_181:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	log10
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_183
# %bb.182:                              #   in Loop: Header=BB0_181 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_181
	j	.LBB0_184
.LBB0_183:                              #   in Loop: Header=BB0_181 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_181
.LBB0_184:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	li	a0, 0
	call	log10f
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_185
	j	.LBB0_441
.LBB0_185:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_186:
	lui	a0, 524288
	call	log10f
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_187
	j	.LBB0_442
.LBB0_187:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_188:
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a0, 785932
	addi	a3, a0, -1172
	lui	a2, 131072
	mv	a0, s0
	call	printf
	lui	a0, 783155
	addi	a0, a0, 819
	call	log10f
	mv	s1, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_189
	j	.LBB0_443
.LBB0_189:
	mv	a0, s1
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
.LBB0_190:
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a0, 261225
	addi	a3, a0, -1496
	lui	a2, 524288
	mv	a0, s0
	call	printf
	lui	a0, 786944
	call	log10f
	mv	s1, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_191
	j	.LBB0_444
.LBB0_191:
	mv	a0, s1
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
.LBB0_192:
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 262284
	addi	a3, a0, -1172
	lui	a2, 131072
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.20)
	addi	a0, a0, %lo(.L.str.20)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_193:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	log1p
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_195
# %bb.194:                              #   in Loop: Header=BB0_193 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_193
	j	.LBB0_196
.LBB0_195:                              #   in Loop: Header=BB0_193 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_193
.LBB0_196:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	li	a0, 0
	call	log1pf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_197
	j	.LBB0_445
.LBB0_197:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_198:
	lui	a0, 524288
	call	log1pf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_199
	j	.LBB0_446
.LBB0_199:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_200:
	lui	a0, 256410
	addi	a0, a0, -1638
	call	log1pf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_201
	j	.LBB0_447
.LBB0_201:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_202:
	lui	a0, 783155
	addi	a0, a0, 819
	call	log1pf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_203
	j	.LBB0_448
.LBB0_203:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_204:
	lui	a0, 260096
	call	log1pf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_205
	j	.LBB0_449
.LBB0_205:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_206:
	lui	a0, 261120
	call	log1pf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_207
	j	.LBB0_450
.LBB0_207:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_208:
	lui	a0, 786944
	call	log1pf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_209
	j	.LBB0_451
.LBB0_209:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_210:
	lui	a0, 266752
	call	log1pf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_211
	j	.LBB0_452
.LBB0_211:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_212:
	lui	a0, 280997
	addi	a0, a0, 555
	call	log1pf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_213
	j	.LBB0_453
.LBB0_213:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_214:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.21)
	addi	a0, a0, %lo(.L.str.21)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_215:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	cbrt
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_217
# %bb.216:                              #   in Loop: Header=BB0_215 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_215
	j	.LBB0_218
.LBB0_217:                              #   in Loop: Header=BB0_215 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_215
.LBB0_218:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	li	a0, 0
	call	cbrtf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_219
	j	.LBB0_454
.LBB0_219:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_220:
	lui	a0, 524288
	call	cbrtf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_221
	j	.LBB0_455
.LBB0_221:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_222:
	lui	a0, 256410
	addi	a0, a0, -1638
	call	cbrtf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_223
	j	.LBB0_456
.LBB0_223:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_224:
	lui	a0, 783155
	addi	a0, a0, 819
	call	cbrtf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_225
	j	.LBB0_457
.LBB0_225:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_226:
	lui	a0, 260096
	call	cbrtf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_227
	j	.LBB0_458
.LBB0_227:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_228:
	lui	a0, 261120
	call	cbrtf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_229
	j	.LBB0_459
.LBB0_229:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_230:
	lui	a0, 786944
	call	cbrtf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_231
	j	.LBB0_460
.LBB0_231:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_232:
	lui	a0, 266752
	call	cbrtf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_233
	j	.LBB0_461
.LBB0_233:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_234:
	lui	a0, 280997
	addi	a0, a0, 555
	call	cbrtf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_235
	j	.LBB0_462
.LBB0_235:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_236:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_237:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	sqrt
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_239
# %bb.238:                              #   in Loop: Header=BB0_237 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_237
	j	.LBB0_240
.LBB0_239:                              #   in Loop: Header=BB0_237 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_237
.LBB0_240:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a0, 524288
	call	sqrtf
	mv	s1, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_241
	j	.LBB0_463
.LBB0_241:
	mv	a0, s1
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
.LBB0_242:
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a0, 261656
	addi	a3, a0, 1777
	lui	a2, 524288
	mv	a0, s0
	call	printf
	lui	a0, 783155
	addi	a0, a0, 819
	call	sqrtf
	mv	s1, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_243
	j	.LBB0_464
.LBB0_243:
	mv	a0, s1
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
.LBB0_244:
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 261946
	addi	a3, a0, -1906
	lui	a2, 131072
	mv	a0, s0
	call	printf
	lui	a0, 786944
	call	sqrtf
	mv	s1, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_245
	j	.LBB0_465
.LBB0_245:
	mv	a0, s1
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
.LBB0_246:
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a0, 262293
	addi	a3, a0, -936
	lui	a2, 262144
	mv	a0, s0
	call	printf
	lui	a0, 263193
	addi	a3, a0, 374
	lui	a2, 131072
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.23)
	addi	a0, a0, %lo(.L.str.23)
	call	printf
	lui	a0, %hi(values)
	addi	s1, a0, %lo(values)
	lui	a0, %hi(.L.str.46)
	addi	s2, a0, %lo(.L.str.46)
	addi	s0, s1, 136
.LBB0_247:                              # =>This Inner Loop Header: Depth=1
	lw	a2, 0(s1)
	lw	a0, 4(s1)
	slli	a0, a0, 1
	srli	a3, a0, 1
	mv	a0, s2
	call	printf
	addi	s1, s1, 8
	bne	s1, s0, .LBB0_247
# %bb.248:
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	mv	a0, s2
	call	printf
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s1, a0, %lo(.L.str.47)
	mv	a0, s1
	li	a2, 0
	li	a3, 0
	call	printf
	mv	a0, s1
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a0, 261427
	addi	a3, a0, 819
	lui	a2, 262144
	mv	a0, s1
	call	printf
	lui	a0, 261734
	addi	a3, a0, 1638
	lui	a2, 393216
	mv	a0, s1
	call	printf
	lui	a3, 261888
	mv	a0, s1
	li	a2, 0
	call	printf
	lui	a3, 262016
	mv	a0, s1
	li	a2, 0
	call	printf
	lui	a3, 262208
	mv	a0, s1
	li	a2, 0
	call	printf
	lui	a3, 262720
	mv	a0, s1
	li	a2, 0
	call	printf
	lui	a0, 264501
	addi	a3, a0, -1467
	lui	a2, 393216
	mv	a0, s1
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_249:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	floor
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_251
# %bb.250:                              #   in Loop: Header=BB0_249 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_249
	j	.LBB0_252
.LBB0_251:                              #   in Loop: Header=BB0_249 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_249
.LBB0_252:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a3, 524288
	mv	a0, s0
	li	a2, 0
	call	printf
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a3, 786176
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 786560
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 262720
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 264501
	addi	a3, a0, -2048
	mv	a0, s0
	li	a2, 0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_253:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	ceil
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_255
# %bb.254:                              #   in Loop: Header=BB0_253 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_253
	j	.LBB0_256
.LBB0_255:                              #   in Loop: Header=BB0_253 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_253
.LBB0_256:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a3, 524288
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 524288
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 262144
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 786432
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 262720
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 264501
	addi	a3, a0, -1024
	mv	a0, s0
	li	a2, 0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.26)
	addi	a0, a0, %lo(.L.str.26)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_257:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	trunc
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_259
# %bb.258:                              #   in Loop: Header=BB0_257 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_257
	j	.LBB0_260
.LBB0_259:                              #   in Loop: Header=BB0_257 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_257
.LBB0_260:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a3, 524288
	mv	a0, s0
	li	a2, 0
	call	printf
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a3, 524288
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 786432
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 262720
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 264501
	addi	a3, a0, -2048
	mv	a0, s0
	li	a2, 0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.27)
	addi	a0, a0, %lo(.L.str.27)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_261:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	round
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_263
# %bb.262:                              #   in Loop: Header=BB0_261 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_261
	j	.LBB0_264
.LBB0_263:                              #   in Loop: Header=BB0_261 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_261
.LBB0_264:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a3, 524288
	mv	a0, s0
	li	a2, 0
	call	printf
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a3, 786176
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 262144
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 786560
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 262720
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 264501
	addi	a3, a0, -1024
	mv	a0, s0
	li	a2, 0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.28)
	addi	a0, a0, %lo(.L.str.28)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_265:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	rint
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_267
# %bb.266:                              #   in Loop: Header=BB0_265 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_265
	j	.LBB0_268
.LBB0_267:                              #   in Loop: Header=BB0_265 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_265
.LBB0_268:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a3, 524288
	mv	a0, s0
	li	a2, 0
	call	printf
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a3, 786176
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 262144
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 786432
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 262720
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 264501
	addi	a3, a0, -1024
	mv	a0, s0
	li	a2, 0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.29)
	addi	a0, a0, %lo(.L.str.29)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_269:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	nearbyint
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_271
# %bb.270:                              #   in Loop: Header=BB0_269 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_269
	j	.LBB0_272
.LBB0_271:                              #   in Loop: Header=BB0_269 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_269
.LBB0_272:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a3, 524288
	mv	a0, s0
	li	a2, 0
	call	printf
	mv	a0, s0
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a3, 786176
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 262144
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 786432
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 262720
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 264501
	addi	a3, a0, -1024
	mv	a0, s0
	li	a2, 0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.30)
	addi	a0, a0, %lo(.L.str.30)
	call	printf
	lui	a0, %hi(values)
	addi	s0, a0, %lo(values)
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	addi	s5, s0, 144
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
.LBB0_273:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, 4(s0)
	call	logb
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_275
# %bb.274:                              #   in Loop: Header=BB0_273 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_273
	j	.LBB0_276
.LBB0_275:                              #   in Loop: Header=BB0_273 Depth=1
	mv	a0, s2
	call	printf
	addi	s0, s0, 8
	bne	s0, s5, .LBB0_273
.LBB0_276:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	li	a0, 0
	call	logbf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_277
	j	.LBB0_466
.LBB0_277:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_278:
	lui	a0, 524288
	call	logbf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_279
	j	.LBB0_467
.LBB0_279:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_280:
	lui	a0, 256410
	addi	a0, a0, -1638
	call	logbf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_281
	j	.LBB0_468
.LBB0_281:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_282:
	lui	a0, 783155
	addi	a0, a0, 819
	call	logbf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_283
	j	.LBB0_469
.LBB0_283:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_284:
	lui	a0, 260096
	call	logbf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_285
	j	.LBB0_470
.LBB0_285:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_286:
	lui	a0, 261120
	call	logbf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_287
	j	.LBB0_471
.LBB0_287:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_288:
	lui	a0, 786944
	call	logbf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_289
	j	.LBB0_472
.LBB0_289:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_290:
	lui	a0, 266752
	call	logbf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_291
	j	.LBB0_473
.LBB0_291:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_292:
	lui	a0, 280997
	addi	a0, a0, 555
	call	logbf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_293
	j	.LBB0_474
.LBB0_293:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_294:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	call	printf
	li	s0, 0
	lui	a0, %hi(values)
	addi	s5, a0, %lo(values)
	li	s6, 57
	li	s7, 18
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
	mv	s8, s5
.LBB0_295:                              # =>This Inner Loop Header: Depth=1
	slli	a0, s0, 3
	sub	a0, a0, s0
	addi	a0, a0, 3
	andi	a1, a0, 255
	mul	a1, a1, s6
	srli	a1, a1, 10
	mul	a1, a1, s7
	sub	a0, a0, a1
	andi	a0, a0, 255
	slli	a0, a0, 3
	add	a0, a0, s5
	lw	a2, 0(a0)
	lw	a3, 4(a0)
	lw	a0, 0(s8)
	lw	a1, 4(s8)
	call	pow
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_298
# %bb.296:                              #   in Loop: Header=BB0_295 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
.LBB0_297:                              #   in Loop: Header=BB0_295 Depth=1
	addi	s0, s0, 1
	addi	s8, s8, 8
	bne	s0, s7, .LBB0_295
	j	.LBB0_299
.LBB0_298:                              #   in Loop: Header=BB0_295 Depth=1
	mv	a0, s2
	call	printf
	j	.LBB0_297
.LBB0_299:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a0, 257420
	addi	a3, a0, 1111
	lui	a2, 262144
	mv	a0, s0
	call	printf
	lui	a0, 783155
	addi	a0, a0, 819
	lui	a1, 786944
	call	powf
	mv	s1, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_300
	j	.LBB0_475
.LBB0_300:
	mv	a0, s1
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
.LBB0_301:
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 262016
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 783155
	addi	a1, a0, 819
	lui	a0, 786944
	call	powf
	mv	s1, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_302
	j	.LBB0_476
.LBB0_302:
	mv	a0, s1
	call	__extendsfdf2
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
.LBB0_303:
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	lui	a1, 262143
	addi	a3, a1, -872
	lui	a2, 262144
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.32)
	addi	a0, a0, %lo(.L.str.32)
	call	printf
	li	s0, 0
	lui	a0, %hi(values)
	addi	s5, a0, %lo(values)
	li	s6, 57
	li	s7, 18
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
	mv	s8, s5
.LBB0_304:                              # =>This Inner Loop Header: Depth=1
	slli	a0, s0, 3
	sub	a0, a0, s0
	addi	a0, a0, 3
	andi	a1, a0, 255
	mul	a1, a1, s6
	srli	a1, a1, 10
	mul	a1, a1, s7
	sub	a0, a0, a1
	andi	a0, a0, 255
	slli	a0, a0, 3
	add	a0, a0, s5
	lw	a2, 0(a0)
	lw	a3, 4(a0)
	lw	a0, 0(s8)
	lw	a1, 4(s8)
	call	atan2
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_307
# %bb.305:                              #   in Loop: Header=BB0_304 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
.LBB0_306:                              #   in Loop: Header=BB0_304 Depth=1
	addi	s0, s0, 1
	addi	s8, s8, 8
	bne	s0, s7, .LBB0_304
	j	.LBB0_308
.LBB0_307:                              #   in Loop: Header=BB0_304 Depth=1
	mv	a0, s2
	call	printf
	j	.LBB0_306
.LBB0_308:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a0, 260587
	addi	a3, a0, 1526
	lui	a2, 393216
	mv	a0, s0
	call	printf
	lui	a0, 786543
	addi	a3, a0, 732
	lui	a2, 131072
	mv	a0, s0
	call	printf
	lui	a0, 261677
	addi	a3, a0, 234
	lui	a2, 917504
	mv	a0, s0
	call	printf
	lui	a0, 261879
	addi	a3, a0, 779
	lui	a2, 917504
	mv	a0, s0
	call	printf
	lui	a0, 786392
	addi	a3, a0, 57
	lui	a2, 786432
	mv	a0, s0
	call	printf
	lui	a0, 262026
	addi	a3, a0, 1827
	lui	a2, 524288
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.33)
	addi	a0, a0, %lo(.L.str.33)
	call	printf
	li	s4, 0
	lui	a0, %hi(values)
	addi	s5, a0, %lo(values)
	li	s6, 57
	li	s7, 18
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
	mv	s8, s5
.LBB0_309:                              # =>This Inner Loop Header: Depth=1
	slli	a0, s4, 3
	sub	a0, a0, s4
	addi	a0, a0, 3
	andi	a1, a0, 255
	mul	a1, a1, s6
	srli	a1, a1, 10
	mul	a1, a1, s7
	sub	a0, a0, a1
	andi	a0, a0, 255
	slli	a0, a0, 3
	add	a0, a0, s5
	lw	a2, 0(a0)
	lw	a3, 4(a0)
	lw	a0, 0(s8)
	lw	a1, 4(s8)
	call	hypot
	mv	s0, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_312
# %bb.310:                              #   in Loop: Header=BB0_309 Depth=1
	mv	a0, s3
	mv	a2, s0
	mv	a3, s1
	call	printf
.LBB0_311:                              #   in Loop: Header=BB0_309 Depth=1
	addi	s4, s4, 1
	addi	s8, s8, 8
	bne	s4, s7, .LBB0_309
	j	.LBB0_313
.LBB0_312:                              #   in Loop: Header=BB0_309 Depth=1
	mv	a0, s2
	call	printf
	j	.LBB0_311
.LBB0_313:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, 256410
	addi	a0, a0, -1638
	lui	a1, 266752
	call	hypotf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_314
	j	.LBB0_477
.LBB0_314:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_315:
	lui	a0, 783155
	addi	a0, a0, 819
	lui	a1, 786944
	call	hypotf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_316
	j	.LBB0_478
.LBB0_316:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_317:
	lui	a0, 260096
	lui	a1, 261120
	call	hypotf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_318
	j	.LBB0_479
.LBB0_318:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_319:
	lui	a0, 261120
	lui	a1, 260096
	call	hypotf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_320
	j	.LBB0_480
.LBB0_320:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_321:
	lui	a0, 783155
	addi	a1, a0, 819
	lui	a0, 786944
	call	hypotf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_322
	j	.LBB0_481
.LBB0_322:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_323:
	lui	a0, 256410
	addi	a1, a0, -1638
	lui	a0, 266752
	call	hypotf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	beqz	a0, .LBB0_324
	j	.LBB0_482
.LBB0_324:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_325:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.34)
	addi	a0, a0, %lo(.L.str.34)
	call	printf
	li	s0, 0
	lui	a0, %hi(values)
	addi	s5, a0, %lo(values)
	li	s6, 57
	li	s7, 18
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
	mv	s8, s5
.LBB0_326:                              # =>This Inner Loop Header: Depth=1
	slli	a0, s0, 3
	sub	a0, a0, s0
	addi	a0, a0, 3
	andi	a1, a0, 255
	mul	a1, a1, s6
	srli	a1, a1, 10
	mul	a1, a1, s7
	sub	a0, a0, a1
	andi	a0, a0, 255
	slli	a0, a0, 3
	add	a0, a0, s5
	lw	a2, 0(a0)
	lw	a3, 4(a0)
	lw	a0, 0(s8)
	lw	a1, 4(s8)
	call	fmod
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_329
# %bb.327:                              #   in Loop: Header=BB0_326 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
.LBB0_328:                              #   in Loop: Header=BB0_326 Depth=1
	addi	s0, s0, 1
	addi	s8, s8, 8
	bne	s0, s7, .LBB0_326
	j	.LBB0_330
.LBB0_329:                              #   in Loop: Header=BB0_326 Depth=1
	mv	a0, s2
	call	printf
	j	.LBB0_328
.LBB0_330:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a0, 261427
	addi	a3, a0, 819
	lui	a2, 262144
	mv	a0, s0
	call	printf
	lui	a0, 786022
	addi	a3, a0, 1638
	lui	a2, 393216
	mv	a0, s0
	call	printf
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 261632
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 785818
	addi	a3, a0, -1639
	lui	a2, 786432
	mv	a0, s0
	call	printf
	lui	a0, 261018
	addi	a3, a0, -1645
	mv	a0, s0
	li	a2, 0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.35)
	addi	a0, a0, %lo(.L.str.35)
	call	printf
	li	s0, 0
	lui	a0, %hi(values)
	addi	s5, a0, %lo(values)
	li	s6, 57
	li	s7, 18
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
	mv	s8, s5
.LBB0_331:                              # =>This Inner Loop Header: Depth=1
	slli	a0, s0, 3
	sub	a0, a0, s0
	addi	a0, a0, 3
	andi	a1, a0, 255
	mul	a1, a1, s6
	srli	a1, a1, 10
	mul	a1, a1, s7
	sub	a0, a0, a1
	andi	a0, a0, 255
	slli	a0, a0, 3
	add	a0, a0, s5
	lw	a2, 0(a0)
	lw	a3, 4(a0)
	lw	a0, 0(s8)
	lw	a1, 4(s8)
	call	remainder
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_334
# %bb.332:                              #   in Loop: Header=BB0_331 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
.LBB0_333:                              #   in Loop: Header=BB0_331 Depth=1
	addi	s0, s0, 1
	addi	s8, s8, 8
	bne	s0, s7, .LBB0_331
	j	.LBB0_335
.LBB0_334:                              #   in Loop: Header=BB0_331 Depth=1
	mv	a0, s2
	call	printf
	j	.LBB0_333
.LBB0_335:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, 256410
	addi	s2, a0, -1638
	lui	a1, 266752
	mv	a0, s2
	call	remainderf
	lui	a0, %hi(.L.str.47)
	addi	s1, a0, %lo(.L.str.47)
	lui	a0, 261427
	addi	s3, a0, 819
	lui	a2, 262144
	mv	a0, s1
	mv	a3, s3
	call	printf
	lui	a0, 783155
	addi	s0, a0, 819
	lui	a1, 786944
	mv	a0, s0
	call	remainderf
	lui	a0, 786022
	addi	a3, a0, 1638
	lui	a2, 393216
	mv	a0, s1
	call	printf
	lui	a0, 260096
	lui	a1, 261120
	call	remainderf
	lui	a3, 785920
	mv	a0, s1
	li	a2, 0
	call	printf
	lui	a0, 261120
	lui	a1, 260096
	call	remainderf
	lui	a3, 785920
	mv	a0, s1
	li	a2, 0
	call	printf
	lui	a0, 786944
	mv	a1, s0
	call	remainderf
	mv	a0, s1
	li	a2, 0
	mv	a3, s3
	call	printf
	lui	a0, 266752
	mv	a1, s2
	call	remainderf
	lui	a0, 261018
	addi	a3, a0, -1645
	mv	a0, s1
	li	a2, 0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	call	printf
	li	s0, 0
	lui	a0, %hi(values)
	addi	s5, a0, %lo(values)
	li	s6, 57
	li	s7, 18
	lui	s8, 524288
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
	mv	s1, s5
.LBB0_336:                              # =>This Inner Loop Header: Depth=1
	slli	a0, s0, 3
	sub	a0, a0, s0
	addi	a0, a0, 3
	andi	a1, a0, 255
	mul	a1, a1, s6
	srli	a1, a1, 10
	mul	a1, a1, s7
	sub	a0, a0, a1
	andi	a0, a0, 255
	slli	a0, a0, 3
	add	a0, a0, s5
	lw	a0, 4(a0)
	lw	a1, 4(s1)
	lw	s4, 0(s1)
	and	a0, a0, s8
	slli	a1, a1, 1
	srli	a1, a1, 1
	or	s9, a1, a0
	mv	a0, s4
	mv	a1, s9
	mv	a2, s4
	mv	a3, s9
	call	__unorddf2
	bnez	a0, .LBB0_339
# %bb.337:                              #   in Loop: Header=BB0_336 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s9
	call	printf
.LBB0_338:                              #   in Loop: Header=BB0_336 Depth=1
	addi	s0, s0, 1
	addi	s1, s1, 8
	bne	s0, s7, .LBB0_336
	j	.LBB0_340
.LBB0_339:                              #   in Loop: Header=BB0_336 Depth=1
	mv	a0, s2
	call	printf
	j	.LBB0_338
.LBB0_340:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a0, 261427
	addi	a3, a0, 819
	lui	a2, 262144
	mv	a0, s0
	call	printf
	lui	a0, 786022
	addi	a3, a0, 1638
	lui	a2, 393216
	mv	a0, s0
	call	printf
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 262016
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 786496
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 262720
	mv	a0, s0
	li	a2, 0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	call	printf
	li	s0, 0
	lui	a0, %hi(values)
	addi	s5, a0, %lo(values)
	li	s6, 57
	li	s7, 18
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
	mv	s8, s5
.LBB0_341:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s8)
	lw	a1, 4(s8)
	slli	a2, s0, 3
	sub	a2, a2, s0
	addi	a2, a2, 3
	andi	a3, a2, 255
	mul	a3, a3, s6
	srli	a3, a3, 10
	mul	a3, a3, s7
	sub	a2, a2, a3
	andi	a2, a2, 255
	slli	a2, a2, 3
	add	a3, s5, a2
	lw	a2, 0(a3)
	lw	a3, 4(a3)
	call	fmin
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_344
# %bb.342:                              #   in Loop: Header=BB0_341 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
.LBB0_343:                              #   in Loop: Header=BB0_341 Depth=1
	addi	s0, s0, 1
	addi	s8, s8, 8
	bne	s0, s7, .LBB0_341
	j	.LBB0_345
.LBB0_344:                              #   in Loop: Header=BB0_341 Depth=1
	mv	a0, s2
	call	printf
	j	.LBB0_343
.LBB0_345:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a0, 261427
	addi	s1, a0, 819
	lui	a2, 262144
	mv	a0, s0
	mv	a3, s1
	call	printf
	lui	a3, 786496
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 261888
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 786496
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a2, 262144
	mv	a0, s0
	mv	a3, s1
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.38)
	addi	a0, a0, %lo(.L.str.38)
	call	printf
	li	s0, 0
	lui	a0, %hi(values)
	addi	s5, a0, %lo(values)
	li	s6, 57
	li	s7, 18
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
	mv	s8, s5
.LBB0_346:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s8)
	lw	a1, 4(s8)
	slli	a2, s0, 3
	sub	a2, a2, s0
	addi	a2, a2, 3
	andi	a3, a2, 255
	mul	a3, a3, s6
	srli	a3, a3, 10
	mul	a3, a3, s7
	sub	a2, a2, a3
	andi	a2, a2, 255
	slli	a2, a2, 3
	add	a3, s5, a2
	lw	a2, 0(a3)
	lw	a3, 4(a3)
	call	fmax
	mv	s4, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_349
# %bb.347:                              #   in Loop: Header=BB0_346 Depth=1
	mv	a0, s3
	mv	a2, s4
	mv	a3, s1
	call	printf
.LBB0_348:                              #   in Loop: Header=BB0_346 Depth=1
	addi	s0, s0, 1
	addi	s8, s8, 8
	bne	s0, s7, .LBB0_346
	j	.LBB0_350
.LBB0_349:                              #   in Loop: Header=BB0_346 Depth=1
	mv	a0, s2
	call	printf
	j	.LBB0_348
.LBB0_350:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s0, a0, %lo(.L.str.47)
	lui	a3, 262720
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a0, 786022
	addi	s1, a0, 1638
	lui	a2, 393216
	mv	a0, s0
	mv	a3, s1
	call	printf
	lui	a3, 262016
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a3, 262016
	mv	a0, s0
	li	a2, 0
	call	printf
	lui	a2, 393216
	mv	a0, s0
	mv	a3, s1
	call	printf
	lui	a3, 262720
	mv	a0, s0
	li	a2, 0
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.39)
	addi	a0, a0, %lo(.L.str.39)
	call	printf
	li	s4, 0
	lui	a0, %hi(values)
	addi	s5, a0, %lo(values)
	li	s6, 57
	li	s7, 18
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
	mv	s8, s5
.LBB0_351:                              # =>This Inner Loop Header: Depth=1
	slli	a0, s4, 3
	sub	a0, a0, s4
	addi	a0, a0, 3
	andi	a1, a0, 255
	mul	a1, a1, s6
	srli	a1, a1, 10
	mul	a1, a1, s7
	sub	a0, a0, a1
	andi	a0, a0, 255
	slli	a0, a0, 3
	add	a0, a0, s5
	lw	a2, 0(a0)
	lw	a3, 4(a0)
	lw	a0, 0(s8)
	lw	a1, 4(s8)
	call	fdim
	mv	s0, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_354
# %bb.352:                              #   in Loop: Header=BB0_351 Depth=1
	mv	a0, s3
	mv	a2, s0
	mv	a3, s1
	call	printf
.LBB0_353:                              #   in Loop: Header=BB0_351 Depth=1
	addi	s4, s4, 1
	addi	s8, s8, 8
	bne	s4, s7, .LBB0_351
	j	.LBB0_355
.LBB0_354:                              #   in Loop: Header=BB0_351 Depth=1
	mv	a0, s2
	call	printf
	j	.LBB0_353
.LBB0_355:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, 256410
	addi	a0, a0, -1638
	lui	a1, 266752
	call	fdimf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	bnez	a0, .LBB0_483
# %bb.356:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_357:
	lui	a0, 783155
	addi	a0, a0, 819
	lui	a1, 786944
	call	fdimf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	bnez	a0, .LBB0_484
# %bb.358:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_359:
	lui	a0, 260096
	lui	a1, 261120
	call	fdimf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	bnez	a0, .LBB0_485
# %bb.360:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_361:
	lui	a0, 261120
	lui	a1, 260096
	call	fdimf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	bnez	a0, .LBB0_486
# %bb.362:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_363:
	lui	a0, 783155
	addi	a1, a0, 819
	lui	a0, 786944
	call	fdimf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	bnez	a0, .LBB0_487
# %bb.364:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_365:
	lui	a0, 256410
	addi	a1, a0, -1638
	lui	a0, 266752
	call	fdimf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	bnez	a0, .LBB0_488
# %bb.366:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_367:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	call	printf
	li	s4, 0
	lui	a0, %hi(values)
	addi	s5, a0, %lo(values)
	li	s6, 57
	li	s7, 18
	lui	a0, %hi(.L.str.45)
	addi	s2, a0, %lo(.L.str.45)
	lui	a0, %hi(.L.str.46)
	addi	s3, a0, %lo(.L.str.46)
	mv	s8, s5
.LBB0_368:                              # =>This Inner Loop Header: Depth=1
	slli	a0, s4, 3
	sub	a0, a0, s4
	addi	a0, a0, 3
	andi	a1, a0, 255
	mul	a1, a1, s6
	srli	a1, a1, 10
	mul	a1, a1, s7
	sub	a0, a0, a1
	andi	a0, a0, 255
	slli	a0, a0, 3
	add	a0, a0, s5
	lw	a2, 0(a0)
	lw	a3, 4(a0)
	lw	a0, 0(s8)
	lw	a1, 4(s8)
	call	nextafter
	mv	s0, a0
	mv	s1, a1
	mv	a2, a0
	mv	a3, a1
	call	__unorddf2
	bnez	a0, .LBB0_371
# %bb.369:                              #   in Loop: Header=BB0_368 Depth=1
	mv	a0, s3
	mv	a2, s0
	mv	a3, s1
	call	printf
.LBB0_370:                              #   in Loop: Header=BB0_368 Depth=1
	addi	s4, s4, 1
	addi	s8, s8, 8
	bne	s4, s7, .LBB0_368
	j	.LBB0_372
.LBB0_371:                              #   in Loop: Header=BB0_368 Depth=1
	mv	a0, s2
	call	printf
	j	.LBB0_370
.LBB0_372:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	lui	a0, 256410
	addi	a0, a0, -1638
	lui	a1, 266752
	call	nextafterf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	bnez	a0, .LBB0_489
# %bb.373:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_374:
	lui	a0, 783155
	addi	a0, a0, 819
	lui	a1, 786944
	call	nextafterf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	bnez	a0, .LBB0_490
# %bb.375:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_376:
	lui	a0, 260096
	lui	a1, 261120
	call	nextafterf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	bnez	a0, .LBB0_491
# %bb.377:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_378:
	lui	a0, 261120
	lui	a1, 260096
	call	nextafterf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	bnez	a0, .LBB0_492
# %bb.379:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_380:
	lui	a0, 783155
	addi	a1, a0, 819
	lui	a0, 786944
	call	nextafterf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	bnez	a0, .LBB0_493
# %bb.381:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_382:
	lui	a0, 256410
	addi	a1, a0, -1638
	lui	a0, 266752
	call	nextafterf
	mv	s0, a0
	mv	a1, a0
	call	__unordsf2
	bnez	a0, .LBB0_494
# %bb.383:
	mv	a0, s0
	call	__extendsfdf2
	mv	a2, a0
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	mv	a3, a1
	call	printf
.LBB0_384:
	li	a0, 10
	call	putchar
	lui	a0, 788789
	addi	a1, a0, -1536
	addi	a2, sp, 208
	li	a0, 0
	call	frexp
	lw	s2, 208(sp)
	mv	s4, a0
	mv	s3, a1
	lui	a1, 261760
	li	a2, -1070
	li	a0, 0
	call	ldexp
	mv	s0, a0
	mv	s1, a1
	lui	a0, 571150
	addi	a0, a0, 1579
	lui	a1, 1
	addi	a1, a1, 616
	call	ilogb
	lui	a1, %hi(.L.str.41)
	addi	a1, a1, %lo(.L.str.41)
	sw	a0, 0(sp)
	mv	a0, a1
	mv	a2, s4
	mv	a3, s3
	mv	a4, s2
	mv	a6, s0
	mv	a7, s1
	call	printf
	lui	a1, 786656
	addi	a2, sp, 200
	li	a0, 0
	call	modf
	mv	s0, a0
	mv	s1, a1
	lui	a1, 262176
	addi	a2, sp, 192
	addi	a3, sp, 184
	li	a0, 0
	call	sincos
	lw	a7, 196(sp)
	lw	a6, 192(sp)
	lw	a5, 204(sp)
	lw	a4, 200(sp)
	lw	a1, 184(sp)
	lw	a0, 188(sp)
	sw	a0, 4(sp)
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	sw	a1, 0(sp)
	mv	a2, s0
	mv	a3, s1
	call	printf
	lui	a1, 786496
	li	a0, 0
	call	lround
	mv	s2, a0
	lui	a0, 156480
	addi	a0, a0, 4
	lui	a1, 274631
	addi	a1, a1, -1035
	call	llround
	mv	s1, a0
	mv	s3, a1
	lui	a1, 262208
	li	a0, 0
	call	lrint
	mv	s0, a0
	lui	a0, 629146
	addi	a0, a0, -1638
	lui	a1, 261018
	addi	a1, a1, -1639
	lui	a3, 262720
	lui	a5, 786176
	li	a2, 0
	li	a4, 0
	call	fma
	mv	a6, a0
	mv	a7, a1
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	mv	a1, s2
	mv	a2, s1
	mv	a3, s3
	mv	a4, s0
	call	printf
	lui	a0, 786436
	sw	a0, 28(sp)
	sw	zero, 24(sp)
	sw	zero, 20(sp)
	addi	a0, sp, 32
	addi	a1, sp, 16
	sw	zero, 16(sp)
	call	roundl
	lw	s2, 32(sp)
	lw	s3, 36(sp)
	lw	s0, 40(sp)
	lw	s1, 44(sp)
	lui	a0, 262169
	sw	a0, 156(sp)
	sw	zero, 152(sp)
	sw	zero, 148(sp)
	addi	a0, sp, 160
	addi	a1, sp, 144
	sw	zero, 144(sp)
	call	sqrtl
	lw	a0, 160(sp)
	lw	a1, 164(sp)
	lw	a2, 172(sp)
	lw	a3, 168(sp)
	lui	a4, 524288
	or	a2, a2, a4
	sw	a2, 60(sp)
	sw	a3, 56(sp)
	sw	a1, 52(sp)
	sw	a0, 48(sp)
	lui	a0, 262148
	sw	a0, 76(sp)
	sw	zero, 72(sp)
	sw	zero, 68(sp)
	sw	zero, 64(sp)
	sw	s1, 92(sp)
	sw	s0, 88(sp)
	sw	s3, 84(sp)
	sw	s2, 80(sp)
	lui	a0, 786432
	sw	a0, 108(sp)
	sw	zero, 104(sp)
	sw	zero, 100(sp)
	sw	zero, 96(sp)
	sw	a0, 124(sp)
	sw	zero, 120(sp)
	sw	zero, 116(sp)
	sw	zero, 112(sp)
	lui	a0, 786440
	sw	a0, 140(sp)
	sw	zero, 136(sp)
	sw	zero, 132(sp)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	addi	a1, sp, 128
	addi	a2, sp, 112
	addi	a3, sp, 96
	addi	a4, sp, 80
	addi	a5, sp, 64
	addi	a6, sp, 48
	sw	zero, 128(sp)
	call	printf
	li	a0, 0
	lw	ra, 252(sp)                     # 4-byte Folded Reload
	lw	s0, 248(sp)                     # 4-byte Folded Reload
	lw	s1, 244(sp)                     # 4-byte Folded Reload
	lw	s2, 240(sp)                     # 4-byte Folded Reload
	lw	s3, 236(sp)                     # 4-byte Folded Reload
	lw	s4, 232(sp)                     # 4-byte Folded Reload
	lw	s5, 228(sp)                     # 4-byte Folded Reload
	lw	s6, 224(sp)                     # 4-byte Folded Reload
	lw	s7, 220(sp)                     # 4-byte Folded Reload
	lw	s8, 216(sp)                     # 4-byte Folded Reload
	lw	s9, 212(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 256
	ret
.LBB0_385:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_18
.LBB0_386:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_20
.LBB0_387:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_22
.LBB0_388:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_24
.LBB0_389:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_30
.LBB0_390:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_32
.LBB0_391:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_34
.LBB0_392:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_36
.LBB0_393:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_46
.LBB0_394:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_52
.LBB0_395:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_62
.LBB0_396:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_64
.LBB0_397:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_66
.LBB0_398:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_68
.LBB0_399:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_70
.LBB0_400:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_72
.LBB0_401:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_74
.LBB0_402:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_76
.LBB0_403:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_78
.LBB0_404:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_84
.LBB0_405:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_86
.LBB0_406:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_88
.LBB0_407:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_90
.LBB0_408:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_92
.LBB0_409:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_94
.LBB0_410:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_96
.LBB0_411:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_98
.LBB0_412:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_100
.LBB0_413:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_106
.LBB0_414:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_108
.LBB0_415:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_110
.LBB0_416:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_112
.LBB0_417:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_114
.LBB0_418:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_116
.LBB0_419:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_118
.LBB0_420:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_120
.LBB0_421:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_122
.LBB0_422:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_128
.LBB0_423:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_134
.LBB0_424:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_140
.LBB0_425:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_142
.LBB0_426:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_144
.LBB0_427:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_146
.LBB0_428:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_148
.LBB0_429:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_150
.LBB0_430:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_152
.LBB0_431:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_154
.LBB0_432:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_156
.LBB0_433:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_162
.LBB0_434:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_164
.LBB0_435:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_166
.LBB0_436:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_168
.LBB0_437:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_174
.LBB0_438:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_176
.LBB0_439:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_178
.LBB0_440:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_180
.LBB0_441:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_186
.LBB0_442:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_188
.LBB0_443:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_190
.LBB0_444:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_192
.LBB0_445:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_198
.LBB0_446:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_200
.LBB0_447:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_202
.LBB0_448:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_204
.LBB0_449:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_206
.LBB0_450:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_208
.LBB0_451:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_210
.LBB0_452:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_212
.LBB0_453:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_214
.LBB0_454:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_220
.LBB0_455:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_222
.LBB0_456:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_224
.LBB0_457:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_226
.LBB0_458:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_228
.LBB0_459:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_230
.LBB0_460:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_232
.LBB0_461:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_234
.LBB0_462:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_236
.LBB0_463:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_242
.LBB0_464:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_244
.LBB0_465:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_246
.LBB0_466:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_278
.LBB0_467:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_280
.LBB0_468:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_282
.LBB0_469:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_284
.LBB0_470:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_286
.LBB0_471:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_288
.LBB0_472:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_290
.LBB0_473:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_292
.LBB0_474:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_294
.LBB0_475:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_301
.LBB0_476:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_303
.LBB0_477:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_315
.LBB0_478:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_317
.LBB0_479:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_319
.LBB0_480:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_321
.LBB0_481:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_323
.LBB0_482:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_325
.LBB0_483:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_357
.LBB0_484:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_359
.LBB0_485:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_361
.LBB0_486:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_363
.LBB0_487:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_365
.LBB0_488:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_367
.LBB0_489:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_374
.LBB0_490:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_376
.LBB0_491:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_378
.LBB0_492:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_380
.LBB0_493:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_382
.LBB0_494:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB0_384
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"sin"
	.size	.L.str, 4

	.type	values,@object                  # @values
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
values:
	.quad	0x0000000000000000              # double 0
	.quad	0x8000000000000000              # double -0
	.quad	0x3fd3333333333333              # double 0.29999999999999999
	.quad	0xbfe6666666666666              # double -0.69999999999999996
	.quad	0x3ff0000000000000              # double 1
	.quad	0x3ff8000000000000              # double 1.5
	.quad	0xc004000000000000              # double -2.5
	.quad	0x4024000000000000              # double 10
	.quad	0x40934a456d5cfaad              # double 1234.5678
	.quad	0xc12e848000000000              # double -1.0E+6
	.quad	0x4480f0cf064dd592              # double 1.0E+22
	.quad	0x3e112e0be826d695              # double 1.0000000000000001E-9
	.quad	0x4086340000000000              # double 710.5
	.quad	0xc087480000000000              # double -745
	.quad	0x7e37e43c8800759c              # double 1.0000000000000001E+300
	.quad	0x000012688b70e62b              # double 9.9999999999999694E-311
	.quad	0x7ff0000000000000              # double +Inf
	.quad	0x7ff8000000000000              # double NaN
	.size	values, 144

	.type	.L.str.1,@object                # @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	" |"
	.size	.L.str.1, 3

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"cos"
	.size	.L.str.3, 4

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"tan"
	.size	.L.str.4, 4

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"asin"
	.size	.L.str.5, 5

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"acos"
	.size	.L.str.6, 5

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"atan"
	.size	.L.str.7, 5

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"sinh"
	.size	.L.str.8, 5

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"cosh"
	.size	.L.str.9, 5

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"tanh"
	.size	.L.str.10, 5

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"asinh"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"acosh"
	.size	.L.str.12, 6

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"atanh"
	.size	.L.str.13, 6

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"exp"
	.size	.L.str.14, 4

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"exp2"
	.size	.L.str.15, 5

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"expm1"
	.size	.L.str.16, 6

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"log"
	.size	.L.str.17, 4

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"log2"
	.size	.L.str.18, 5

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"log10"
	.size	.L.str.19, 6

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"log1p"
	.size	.L.str.20, 6

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"cbrt"
	.size	.L.str.21, 5

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"sqrt"
	.size	.L.str.22, 5

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"fabs"
	.size	.L.str.23, 5

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"floor"
	.size	.L.str.24, 6

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"ceil"
	.size	.L.str.25, 5

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"trunc"
	.size	.L.str.26, 6

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"round"
	.size	.L.str.27, 6

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"rint"
	.size	.L.str.28, 5

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"nearbyint"
	.size	.L.str.29, 10

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"logb"
	.size	.L.str.30, 5

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"pow"
	.size	.L.str.31, 4

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"atan2"
	.size	.L.str.32, 6

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"hypot"
	.size	.L.str.33, 6

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"fmod"
	.size	.L.str.34, 5

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"remainder"
	.size	.L.str.35, 10

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"copysign"
	.size	.L.str.36, 9

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"fmin"
	.size	.L.str.37, 5

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"fmax"
	.size	.L.str.38, 5

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	"fdim"
	.size	.L.str.39, 5

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"nextafter"
	.size	.L.str.40, 10

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"%g %d %g %d\n"
	.size	.L.str.41, 13

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	"%g %g %.14g %.14g\n"
	.size	.L.str.42, 19

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"%ld %lld %ld %.17g\n"
	.size	.L.str.43, 20

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"%Lg %Lg %Lg %Lg %Lg %Lg\n"
	.size	.L.str.44, 25

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	" nan"
	.size	.L.str.45, 5

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	" %.14g"
	.size	.L.str.46, 7

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	" %.5g"
	.size	.L.str.47, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

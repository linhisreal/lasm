	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"rounding.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -752
	sw	ra, 748(sp)                     # 4-byte Folded Spill
	sw	s0, 744(sp)                     # 4-byte Folded Spill
	sw	s1, 740(sp)                     # 4-byte Folded Spill
	sw	s2, 736(sp)                     # 4-byte Folded Spill
	sw	s3, 732(sp)                     # 4-byte Folded Spill
	sw	s4, 728(sp)                     # 4-byte Folded Spill
	sw	s5, 724(sp)                     # 4-byte Folded Spill
	sw	s6, 720(sp)                     # 4-byte Folded Spill
	sw	s7, 716(sp)                     # 4-byte Folded Spill
	sw	s8, 712(sp)                     # 4-byte Folded Spill
	sw	s9, 708(sp)                     # 4-byte Folded Spill
	sw	s10, 704(sp)                    # 4-byte Folded Spill
	sw	s11, 700(sp)                    # 4-byte Folded Spill
	fsd	fs0, 688(sp)                    # 8-byte Folded Spill
	li	s3, 0
	lui	a0, %hi(names)
	addi	a0, a0, %lo(names)
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(modes)
	addi	a0, a0, %lo(modes)
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.15)
	addi	a0, a0, %lo(.L.str.15)
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(main.in)
	addi	a1, a0, %lo(main.in)
	lui	a0, %hi(.L.str.17)
	addi	s6, a0, %lo(.L.str.17)
	sw	a1, 44(sp)                      # 4-byte Folded Spill
	addi	s10, a1, 60
	lui	a0, %hi(.L.str.18)
	addi	s5, a0, %lo(.L.str.18)
	lui	a0, 254227
	addi	a0, a0, -501
	sw	a0, 40(sp)                      # 4-byte Folded Spill
	lui	a0, 950893
	addi	s2, a0, 1685
	lui	a0, 778515
	addi	a0, a0, -501
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	lui	a0, 264436
	addi	s7, a0, -82
	lui	a0, 83886
	addi	s8, a0, 328
	lui	a0, %hi(.L.str.2)
	addi	s9, a0, %lo(.L.str.2)
	lui	a0, %hi(.L.str.36)
	addi	s11, a0, %lo(.L.str.36)
	lui	a0, %hi(.L.str.23)
	addi	s4, a0, %lo(.L.str.23)
	lui	a0, %hi(.L.str.37)
	addi	s0, a0, %lo(.L.str.37)
	lui	a0, %hi(.L.str.38)
	addi	s1, a0, %lo(.L.str.38)
	lui	a0, %hi(.L.str.39)
	addi	a0, a0, %lo(.L.str.39)
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.35)
	addi	a0, a0, %lo(.L.str.35)
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	sw	a0, 68(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.20)
	addi	a0, a0, %lo(.L.str.20)
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	sw	s9, 32(sp)                      # 4-byte Folded Spill
	sw	s11, 28(sp)                     # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	j	.LBB0_2
.LBB0_1:                                #   in Loop: Header=BB0_2 Depth=1
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	lw	a1, 64(sp)                      # 4-byte Folded Reload
	call	printf
	li	a0, 31
	call	feclearexcept
	addi	s3, s3, 1
	li	a0, 4
	beq	s3, a0, .LBB0_44
.LBB0_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_3 Depth 2
	slli	a0, s3, 2
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	add	a1, a1, a0
	lw	s9, 0(a1)
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	add	a0, a0, a1
	lw	s11, 0(a0)
	mv	a0, s11
	call	fesetround
	mv	a2, a0
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	mv	a1, s9
	call	printf
	call	fegetround
	xor	a0, a0, s11
	seqz	a1, a0
	lw	a0, 48(sp)                      # 4-byte Folded Reload
	call	printf
	lw	s0, 44(sp)                      # 4-byte Folded Reload
.LBB0_3:                                #   Parent Loop BB0_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	s1, 0(s0)
	mv	a0, s1
	li	a1, 0
	call	strtod
	fmv.d	fs0, fa0
	mv	a0, s1
	li	a1, 0
	call	strtof
	fsd	fs0, 472(sp)
	lw	a2, 472(sp)
	lw	a3, 476(sp)
	fmv.x.w	a4, fa0
	mv	a0, s6
	mv	a1, s1
	call	printf
	addi	s0, s0, 4
	bne	s0, s10, .LBB0_3
# %bb.4:                                #   in Loop: Header=BB0_2 Depth=1
	lui	a0, 261120
	sw	a0, 4(sp)
	sw	zero, 0(sp)
	sw	a0, 12(sp)
	lui	a3, 261120
	lui	a5, 261120
	lui	a7, 261120
	sw	zero, 8(sp)
	mv	a0, s5
	li	a2, 0
	li	a4, 0
	li	a6, 0
	call	printf
	lui	a0, 785408
	sw	a0, 4(sp)
	sw	zero, 0(sp)
	sw	a0, 12(sp)
	lui	a3, 785408
	lui	a5, 785408
	lui	a7, 785408
	sw	zero, 8(sp)
	mv	a0, s5
	li	a2, 0
	li	a4, 0
	li	a6, 0
	call	printf
	lui	a0, 262208
	sw	a0, 4(sp)
	sw	zero, 0(sp)
	sw	a0, 12(sp)
	lui	a3, 262208
	lui	a5, 262208
	lui	a7, 262208
	sw	zero, 8(sp)
	mv	a0, s5
	li	a2, 0
	li	a4, 0
	li	a6, 0
	call	printf
	lui	a0, 786496
	sw	a0, 4(sp)
	sw	zero, 0(sp)
	sw	a0, 12(sp)
	lui	a3, 786496
	lui	a5, 786496
	lui	a7, 786496
	sw	zero, 8(sp)
	mv	a0, s5
	li	a2, 0
	li	a4, 0
	li	a6, 0
	call	printf
	lw	a3, 40(sp)                      # 4-byte Folded Reload
	sw	a3, 4(sp)
	sw	s2, 0(sp)
	sw	a3, 12(sp)
	sw	s2, 8(sp)
	mv	a0, s5
	mv	a2, s2
	mv	a4, s2
	mv	a5, a3
	mv	a6, s2
	mv	a7, a3
	call	printf
	lw	a3, 36(sp)                      # 4-byte Folded Reload
	sw	a3, 4(sp)
	sw	s2, 0(sp)
	sw	a3, 12(sp)
	sw	s2, 8(sp)
	mv	a0, s5
	mv	a2, s2
	mv	a4, s2
	mv	a5, a3
	mv	a6, s2
	mv	a7, a3
	call	printf
	sw	s7, 4(sp)
	sw	s8, 0(sp)
	sw	s7, 12(sp)
	sw	s8, 8(sp)
	mv	a0, s5
	mv	a2, s8
	mv	a3, s7
	mv	a4, s8
	mv	a5, s7
	mv	a6, s8
	mv	a7, s7
	call	printf
	lui	a0, 262784
	sw	a0, 4(sp)
	sw	zero, 0(sp)
	sw	a0, 12(sp)
	lui	a3, 262784
	lui	a5, 262784
	lui	a7, 262784
	sw	zero, 8(sp)
	mv	a0, s5
	li	a2, 0
	li	a4, 0
	li	a6, 0
	call	printf
	li	a0, 31
	call	feclearexcept
	lw	s9, 32(sp)                      # 4-byte Folded Reload
	mv	a0, s9
	li	a1, 0
	call	strtod
	li	a0, 31
	call	fetestexcept
	andi	a1, a0, 16
	mv	a2, s4
	lw	s11, 28(sp)                     # 4-byte Folded Reload
	beqz	a1, .LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	mv	a2, s11
.LBB0_6:                                #   in Loop: Header=BB0_2 Depth=1
	andi	a1, a0, 8
	mv	a3, s4
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	beqz	a1, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
	mv	a3, s0
.LBB0_8:                                #   in Loop: Header=BB0_2 Depth=1
	andi	a1, a0, 4
	mv	a4, s4
	beqz	a1, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_2 Depth=1
	mv	a4, s1
.LBB0_10:                               #   in Loop: Header=BB0_2 Depth=1
	andi	a1, a0, 2
	mv	a5, s4
	beqz	a1, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_2 Depth=1
	lw	a5, 80(sp)                      # 4-byte Folded Reload
.LBB0_12:                               #   in Loop: Header=BB0_2 Depth=1
	andi	a0, a0, 1
	mv	a6, s4
	beqz	a0, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_2 Depth=1
	lw	a6, 76(sp)                      # 4-byte Folded Reload
.LBB0_14:                               #   in Loop: Header=BB0_2 Depth=1
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	mv	a1, s9
	call	printf
	li	a0, 31
	call	feclearexcept
	lw	a0, 72(sp)                      # 4-byte Folded Reload
	li	a1, 0
	call	strtod
	li	a0, 31
	call	fetestexcept
	andi	a1, a0, 16
	mv	a2, s4
	beqz	a1, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_2 Depth=1
	mv	a2, s11
.LBB0_16:                               #   in Loop: Header=BB0_2 Depth=1
	andi	a1, a0, 8
	mv	a3, s4
	beqz	a1, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_2 Depth=1
	mv	a3, s0
.LBB0_18:                               #   in Loop: Header=BB0_2 Depth=1
	andi	a1, a0, 4
	mv	a4, s4
	beqz	a1, .LBB0_20
# %bb.19:                               #   in Loop: Header=BB0_2 Depth=1
	mv	a4, s1
.LBB0_20:                               #   in Loop: Header=BB0_2 Depth=1
	andi	a1, a0, 2
	mv	a5, s4
	beqz	a1, .LBB0_22
# %bb.21:                               #   in Loop: Header=BB0_2 Depth=1
	lw	a5, 80(sp)                      # 4-byte Folded Reload
.LBB0_22:                               #   in Loop: Header=BB0_2 Depth=1
	andi	a0, a0, 1
	mv	a6, s4
	beqz	a0, .LBB0_24
# %bb.23:                               #   in Loop: Header=BB0_2 Depth=1
	lw	a6, 76(sp)                      # 4-byte Folded Reload
.LBB0_24:                               #   in Loop: Header=BB0_2 Depth=1
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	lw	a1, 72(sp)                      # 4-byte Folded Reload
	call	printf
	li	a0, 31
	call	feclearexcept
	lw	a0, 68(sp)                      # 4-byte Folded Reload
	li	a1, 0
	call	strtod
	li	a0, 31
	call	fetestexcept
	andi	a1, a0, 16
	mv	a2, s4
	beqz	a1, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_2 Depth=1
	mv	a2, s11
.LBB0_26:                               #   in Loop: Header=BB0_2 Depth=1
	andi	a1, a0, 8
	mv	a3, s4
	beqz	a1, .LBB0_28
# %bb.27:                               #   in Loop: Header=BB0_2 Depth=1
	mv	a3, s0
.LBB0_28:                               #   in Loop: Header=BB0_2 Depth=1
	andi	a1, a0, 4
	mv	a4, s4
	beqz	a1, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_2 Depth=1
	mv	a4, s1
.LBB0_30:                               #   in Loop: Header=BB0_2 Depth=1
	andi	a1, a0, 2
	mv	a5, s4
	beqz	a1, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_2 Depth=1
	lw	a5, 80(sp)                      # 4-byte Folded Reload
.LBB0_32:                               #   in Loop: Header=BB0_2 Depth=1
	andi	a0, a0, 1
	mv	a6, s4
	beqz	a0, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_2 Depth=1
	lw	a6, 76(sp)                      # 4-byte Folded Reload
.LBB0_34:                               #   in Loop: Header=BB0_2 Depth=1
	lw	a0, 84(sp)                      # 4-byte Folded Reload
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	call	printf
	li	a0, 31
	call	feclearexcept
	lw	a0, 64(sp)                      # 4-byte Folded Reload
	li	a1, 0
	call	strtod
	li	a0, 31
	call	fetestexcept
	andi	a1, a0, 16
	mv	a2, s4
	beqz	a1, .LBB0_36
# %bb.35:                               #   in Loop: Header=BB0_2 Depth=1
	mv	a2, s11
.LBB0_36:                               #   in Loop: Header=BB0_2 Depth=1
	andi	a1, a0, 8
	mv	a3, s4
	beqz	a1, .LBB0_38
# %bb.37:                               #   in Loop: Header=BB0_2 Depth=1
	mv	a3, s0
.LBB0_38:                               #   in Loop: Header=BB0_2 Depth=1
	andi	a1, a0, 4
	mv	a4, s4
	beqz	a1, .LBB0_40
# %bb.39:                               #   in Loop: Header=BB0_2 Depth=1
	mv	a4, s1
.LBB0_40:                               #   in Loop: Header=BB0_2 Depth=1
	andi	a1, a0, 2
	mv	a5, s4
	beqz	a1, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_2 Depth=1
	lw	a5, 80(sp)                      # 4-byte Folded Reload
.LBB0_42:                               #   in Loop: Header=BB0_2 Depth=1
	andi	a0, a0, 1
	mv	a6, s4
	beqz	a0, .LBB0_1
# %bb.43:                               #   in Loop: Header=BB0_2 Depth=1
	lw	a6, 76(sp)                      # 4-byte Folded Reload
	j	.LBB0_1
.LBB0_44:
	li	a0, 0
	call	fesetround
	li	a0, 5
	call	fesetround
	snez	a1, a0
	lui	a0, %hi(.L.str.21)
	addi	s2, a0, %lo(.L.str.21)
	mv	a0, s2
	call	printf
	lui	a0, %hi(.L.str.23)
	addi	s0, a0, %lo(.L.str.23)
	mv	a0, s0
	call	nan
	fsd	fa0, 464(sp)
	lw	s4, 464(sp)
	lw	s3, 468(sp)
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	call	nan
	fsd	fa0, 456(sp)
	lw	s1, 456(sp)
	lw	s5, 460(sp)
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	call	nanf
	fmv.x.w	a6, fa0
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	mv	a2, s4
	mv	a3, s3
	mv	a4, s1
	mv	a5, s5
	call	printf
	li	a0, 24
	call	feraiseexcept
	addi	a0, sp, 480
	li	a1, 8
	call	fegetexceptflag
	li	a0, 31
	call	fetestexcept
	andi	a1, a0, 16
	lui	a2, %hi(.L.str.36)
	addi	s3, a2, %lo(.L.str.36)
	mv	a2, s0
	beqz	a1, .LBB0_46
# %bb.45:
	mv	a2, s3
.LBB0_46:
	andi	a1, a0, 8
	lui	a3, %hi(.L.str.37)
	addi	s4, a3, %lo(.L.str.37)
	mv	a3, s0
	beqz	a1, .LBB0_48
# %bb.47:
	mv	a3, s4
.LBB0_48:
	andi	a1, a0, 4
	lui	a4, %hi(.L.str.38)
	addi	s5, a4, %lo(.L.str.38)
	mv	a4, s0
	beqz	a1, .LBB0_50
# %bb.49:
	mv	a4, s5
.LBB0_50:
	andi	a1, a0, 2
	lui	a5, %hi(.L.str.39)
	addi	s6, a5, %lo(.L.str.39)
	mv	a5, s0
	beqz	a1, .LBB0_52
# %bb.51:
	mv	a5, s6
.LBB0_52:
	andi	a0, a0, 1
	lui	a1, %hi(.L.str.40)
	addi	s7, a1, %lo(.L.str.40)
	mv	a6, s0
	beqz	a0, .LBB0_54
# %bb.53:
	mv	a6, s7
.LBB0_54:
	lui	a0, %hi(.L.str.35)
	addi	s1, a0, %lo(.L.str.35)
	lui	a0, %hi(.L.str.26)
	addi	a1, a0, %lo(.L.str.26)
	mv	a0, s1
	call	printf
	li	a0, 31
	call	feclearexcept
	addi	a0, sp, 480
	li	a1, 24
	call	fesetexceptflag
	li	a0, 31
	call	fetestexcept
	andi	a1, a0, 16
	mv	a2, s0
	beqz	a1, .LBB0_56
# %bb.55:
	mv	a2, s3
.LBB0_56:
	andi	a1, a0, 8
	mv	a3, s0
	beqz	a1, .LBB0_58
# %bb.57:
	mv	a3, s4
.LBB0_58:
	andi	a1, a0, 4
	mv	a4, s0
	beqz	a1, .LBB0_60
# %bb.59:
	mv	a4, s5
.LBB0_60:
	andi	a1, a0, 2
	mv	a5, s0
	beqz	a1, .LBB0_62
# %bb.61:
	mv	a5, s6
.LBB0_62:
	andi	a0, a0, 1
	mv	a6, s0
	beqz	a0, .LBB0_64
# %bb.63:
	mv	a6, s7
.LBB0_64:
	lui	a0, %hi(.L.str.27)
	addi	a1, a0, %lo(.L.str.27)
	mv	a0, s1
	call	printf
	li	a0, 31
	call	feclearexcept
	li	a0, 5
	call	feraiseexcept
	li	a0, 3
	call	fesetround
	addi	a0, sp, 496
	call	feholdexcept
	li	a0, 31
	call	fetestexcept
	andi	a1, a0, 16
	mv	a2, s0
	beqz	a1, .LBB0_66
# %bb.65:
	mv	a2, s3
.LBB0_66:
	andi	a1, a0, 8
	mv	a3, s0
	beqz	a1, .LBB0_68
# %bb.67:
	mv	a3, s4
.LBB0_68:
	andi	a1, a0, 4
	mv	a4, s0
	beqz	a1, .LBB0_70
# %bb.69:
	mv	a4, s5
.LBB0_70:
	andi	a1, a0, 2
	mv	a5, s0
	beqz	a1, .LBB0_72
# %bb.71:
	mv	a5, s6
.LBB0_72:
	andi	a0, a0, 1
	mv	a6, s0
	beqz	a0, .LBB0_74
# %bb.73:
	mv	a6, s7
.LBB0_74:
	lui	a0, %hi(.L.str.28)
	addi	a1, a0, %lo(.L.str.28)
	mv	a0, s1
	call	printf
	li	a0, 31
	call	feclearexcept
	li	a0, 8
	call	feraiseexcept
	li	a0, 2
	call	fesetround
	addi	a0, sp, 496
	call	feupdateenv
	call	fegetround
	addi	a0, a0, -3
	seqz	a1, a0
	mv	a0, s2
	call	printf
	li	a0, 31
	call	fetestexcept
	andi	a1, a0, 16
	mv	a2, s0
	beqz	a1, .LBB0_76
# %bb.75:
	mv	a2, s3
.LBB0_76:
	andi	a1, a0, 8
	mv	a3, s0
	beqz	a1, .LBB0_78
# %bb.77:
	mv	a3, s4
.LBB0_78:
	andi	a1, a0, 4
	mv	a4, s0
	beqz	a1, .LBB0_80
# %bb.79:
	mv	a4, s5
.LBB0_80:
	andi	a1, a0, 2
	mv	a5, s0
	beqz	a1, .LBB0_82
# %bb.81:
	mv	a5, s6
.LBB0_82:
	andi	a0, a0, 1
	mv	a6, s0
	beqz	a0, .LBB0_84
# %bb.83:
	mv	a6, s7
.LBB0_84:
	lui	a0, %hi(.L.str.29)
	addi	a1, a0, %lo(.L.str.29)
	mv	a0, s1
	call	printf
	li	a0, 31
	call	feclearexcept
	addi	a0, sp, 496
	call	fegetenv
	li	a0, -1
	call	fesetenv
	call	fegetround
	seqz	a1, a0
	mv	a0, s2
	call	printf
	addi	a0, sp, 496
	call	fesetenv
	call	fegetround
	addi	a0, a0, -3
	seqz	a1, a0
	mv	a0, s2
	call	printf
	li	a0, 31
	call	fetestexcept
	andi	a1, a0, 16
	mv	a2, s0
	beqz	a1, .LBB0_86
# %bb.85:
	mv	a2, s3
.LBB0_86:
	andi	a1, a0, 8
	mv	a3, s0
	beqz	a1, .LBB0_88
# %bb.87:
	mv	a3, s4
.LBB0_88:
	andi	a1, a0, 4
	mv	a4, s0
	beqz	a1, .LBB0_90
# %bb.89:
	mv	a4, s5
.LBB0_90:
	andi	a1, a0, 2
	mv	a5, s0
	beqz	a1, .LBB0_92
# %bb.91:
	mv	a5, s6
.LBB0_92:
	andi	a0, a0, 1
	beqz	a0, .LBB0_94
# %bb.93:
	mv	s0, s7
.LBB0_94:
	lui	a0, %hi(.L.str.30)
	addi	a1, a0, %lo(.L.str.30)
	mv	a0, s1
	mv	a6, s0
	call	printf
	li	a0, 31
	call	feclearexcept
	lui	a0, 262128
	sw	a0, 684(sp)
	sw	zero, 680(sp)
	sw	zero, 676(sp)
	sw	zero, 672(sp)
	lui	a0, 262152
	sw	a0, 668(sp)
	sw	zero, 664(sp)
	sw	zero, 660(sp)
	sw	zero, 656(sp)
	sw	zero, 652(sp)
	sw	zero, 648(sp)
	sw	zero, 644(sp)
	sw	zero, 640(sp)
	lui	a0, %hi(modes)
	addi	s4, a0, %lo(modes)
	addi	s0, sp, 560
	addi	s3, sp, 624
	lui	a0, %hi(.L.str.41)
	addi	s2, a0, %lo(.L.str.41)
.LBB0_95:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s4)
	call	fesetround
	lw	a0, 672(sp)
	lw	a1, 676(sp)
	lw	a2, 680(sp)
	lw	a3, 684(sp)
	lw	a6, 656(sp)
	lw	a5, 660(sp)
	lw	a4, 664(sp)
	lw	s1, 668(sp)
	sw	a3, 436(sp)
	sw	a2, 432(sp)
	sw	a1, 428(sp)
	sw	a0, 424(sp)
	sw	s1, 420(sp)
	sw	a4, 416(sp)
	sw	a5, 412(sp)
	addi	a0, sp, 440
	addi	a1, sp, 424
	addi	a2, sp, 408
	sw	a6, 408(sp)
	call	__divtf3
	lw	a0, 452(sp)
	lw	a1, 440(sp)
	lw	a2, 444(sp)
	lw	a3, 448(sp)
	sw	a0, 12(s0)
	sw	a1, 0(s0)
	sw	a2, 4(s0)
	sw	a3, 8(s0)
	lw	a0, 672(sp)
	lw	a1, 676(sp)
	lw	a2, 680(sp)
	lw	a3, 684(sp)
	lw	a6, 672(sp)
	lw	a5, 676(sp)
	lw	s1, 680(sp)
	lw	a4, 684(sp)
	sw	a3, 388(sp)
	sw	a2, 384(sp)
	sw	a1, 380(sp)
	sw	a0, 376(sp)
	sw	a4, 372(sp)
	sw	s1, 368(sp)
	sw	a5, 364(sp)
	addi	a0, sp, 392
	addi	a1, sp, 376
	addi	a2, sp, 360
	sw	a6, 360(sp)
	call	__subtf3
	lw	a0, 404(sp)
	lw	a1, 392(sp)
	lw	a2, 396(sp)
	lw	a3, 400(sp)
	sw	a0, 636(sp)
	sw	a1, 624(sp)
	sw	a2, 628(sp)
	sw	a3, 632(sp)
	lw	zero, 632(sp)
	lw	zero, 624(sp)
	lw	zero, 628(sp)
	lw	a1, 636(sp)
	srli	a1, a1, 31
	mv	a0, s2
	call	printf
	addi	s0, s0, 16
	addi	s4, s4, 4
	bne	s0, s3, .LBB0_95
# %bb.96:
	li	a0, 0
	call	fesetround
	lw	a0, 588(sp)
	sw	a0, 84(sp)                      # 4-byte Folded Spill
	lw	a0, 584(sp)
	sw	a0, 80(sp)                      # 4-byte Folded Spill
	lw	a0, 580(sp)
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	lw	a0, 576(sp)
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	lw	a0, 604(sp)
	sw	a0, 76(sp)                      # 4-byte Folded Spill
	lw	a0, 600(sp)
	sw	a0, 68(sp)                      # 4-byte Folded Spill
	lw	s8, 596(sp)
	lw	s9, 592(sp)
	lw	s10, 620(sp)
	lw	s11, 616(sp)
	lw	s2, 612(sp)
	lw	s4, 608(sp)
	lw	s7, 588(sp)
	lw	s3, 584(sp)
	lw	s5, 580(sp)
	lw	s6, 576(sp)
	lw	a0, 560(sp)
	lw	a1, 564(sp)
	lw	a2, 568(sp)
	lw	a3, 572(sp)
	lw	a4, 576(sp)
	lw	a5, 580(sp)
	lw	s0, 584(sp)
	lw	s1, 588(sp)
	sw	a3, 356(sp)
	sw	a2, 352(sp)
	sw	a1, 348(sp)
	sw	a0, 344(sp)
	sw	s1, 340(sp)
	sw	s0, 336(sp)
	sw	a5, 332(sp)
	addi	a0, sp, 344
	addi	a1, sp, 328
	sw	a4, 328(sp)
	call	__eqtf2
	li	s0, 1
	beqz	a0, .LBB0_98
# %bb.97:
	lw	a0, 560(sp)
	lw	a1, 564(sp)
	lw	a2, 568(sp)
	lw	a3, 572(sp)
	lw	a4, 592(sp)
	lw	a5, 596(sp)
	lw	s1, 600(sp)
	lw	s0, 604(sp)
	sw	a3, 324(sp)
	sw	a2, 320(sp)
	sw	a1, 316(sp)
	sw	a0, 312(sp)
	sw	s0, 308(sp)
	sw	s1, 304(sp)
	sw	a5, 300(sp)
	addi	a0, sp, 312
	addi	a1, sp, 296
	sw	a4, 296(sp)
	call	__eqtf2
	seqz	s0, a0
.LBB0_98:
	sw	s6, 264(sp)
	sw	s4, 280(sp)
	sw	s5, 268(sp)
	sw	s2, 284(sp)
	sw	s3, 272(sp)
	sw	s11, 288(sp)
	sw	s7, 276(sp)
	addi	a0, sp, 280
	addi	a1, sp, 264
	sw	s10, 292(sp)
	call	__eqtf2
	seqz	s1, a0
	sw	s9, 232(sp)
	lw	a0, 64(sp)                      # 4-byte Folded Reload
	sw	a0, 248(sp)
	sw	s8, 236(sp)
	lw	a0, 72(sp)                      # 4-byte Folded Reload
	sw	a0, 252(sp)
	lw	a0, 68(sp)                      # 4-byte Folded Reload
	sw	a0, 240(sp)
	lw	a0, 80(sp)                      # 4-byte Folded Reload
	sw	a0, 256(sp)
	lw	a0, 76(sp)                      # 4-byte Folded Reload
	sw	a0, 244(sp)
	addi	a0, sp, 248
	addi	a1, sp, 232
	lw	a2, 84(sp)                      # 4-byte Folded Reload
	sw	a2, 260(sp)
	call	__lttf2
	slti	a1, a0, 0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	mv	a2, s1
	mv	a3, s0
	call	printf
	li	a0, 31
	call	fetestexcept
	andi	a1, a0, 16
	lui	a2, %hi(.L.str.36)
	lui	a3, %hi(.L.str.23)
	addi	s0, a3, %lo(.L.str.23)
	addi	s2, a2, %lo(.L.str.36)
	mv	a2, s0
	beqz	a1, .LBB0_100
# %bb.99:
	mv	a2, s2
.LBB0_100:
	andi	a1, a0, 8
	lui	a3, %hi(.L.str.37)
	addi	s3, a3, %lo(.L.str.37)
	mv	a3, s0
	beqz	a1, .LBB0_102
# %bb.101:
	mv	a3, s3
.LBB0_102:
	andi	a1, a0, 4
	lui	a4, %hi(.L.str.38)
	addi	s4, a4, %lo(.L.str.38)
	mv	a4, s0
	beqz	a1, .LBB0_104
# %bb.103:
	mv	a4, s4
.LBB0_104:
	andi	a1, a0, 2
	lui	a5, %hi(.L.str.39)
	addi	s5, a5, %lo(.L.str.39)
	mv	a5, s0
	beqz	a1, .LBB0_106
# %bb.105:
	mv	a5, s5
.LBB0_106:
	andi	a0, a0, 1
	lui	a1, %hi(.L.str.40)
	addi	s6, a1, %lo(.L.str.40)
	mv	a6, s0
	beqz	a0, .LBB0_108
# %bb.107:
	mv	a6, s6
.LBB0_108:
	lui	a0, %hi(.L.str.35)
	addi	s7, a0, %lo(.L.str.35)
	lui	a0, %hi(.L.str.43)
	addi	a1, a0, %lo(.L.str.43)
	mv	a0, s7
	call	printf
	li	a0, 31
	call	feclearexcept
	lw	a0, 672(sp)
	lw	a1, 676(sp)
	lw	a2, 680(sp)
	lw	a3, 684(sp)
	lw	a6, 640(sp)
	lw	a5, 644(sp)
	lw	s1, 648(sp)
	lw	a4, 652(sp)
	sw	a3, 212(sp)
	sw	a2, 208(sp)
	sw	a1, 204(sp)
	sw	a0, 200(sp)
	sw	a4, 196(sp)
	sw	s1, 192(sp)
	sw	a5, 188(sp)
	addi	a0, sp, 216
	addi	a1, sp, 200
	addi	a2, sp, 184
	sw	a6, 184(sp)
	call	__divtf3
	lw	a0, 224(sp)
	lw	a1, 228(sp)
	lw	a2, 216(sp)
	lw	a3, 220(sp)
	sw	a0, 632(sp)
	sw	a1, 636(sp)
	sw	a2, 624(sp)
	sw	a3, 628(sp)
	li	a0, 31
	call	fetestexcept
	andi	a1, a0, 16
	mv	a2, s0
	beqz	a1, .LBB0_110
# %bb.109:
	mv	a2, s2
.LBB0_110:
	andi	a1, a0, 8
	mv	a3, s0
	beqz	a1, .LBB0_112
# %bb.111:
	mv	a3, s3
.LBB0_112:
	andi	a1, a0, 4
	mv	a4, s0
	beqz	a1, .LBB0_114
# %bb.113:
	mv	a4, s4
.LBB0_114:
	andi	a1, a0, 2
	mv	a5, s0
	beqz	a1, .LBB0_116
# %bb.115:
	mv	a5, s5
.LBB0_116:
	andi	a0, a0, 1
	mv	a6, s0
	beqz	a0, .LBB0_118
# %bb.117:
	mv	a6, s6
.LBB0_118:
	lui	a0, %hi(.L.str.44)
	addi	a1, a0, %lo(.L.str.44)
	mv	a0, s7
	call	printf
	li	a0, 31
	call	feclearexcept
	lw	a0, 640(sp)
	lw	a1, 644(sp)
	lw	a2, 648(sp)
	lw	a3, 652(sp)
	lw	a6, 640(sp)
	lw	a5, 644(sp)
	lw	s1, 648(sp)
	lw	a4, 652(sp)
	sw	a3, 164(sp)
	sw	a2, 160(sp)
	sw	a1, 156(sp)
	sw	a0, 152(sp)
	sw	a4, 148(sp)
	sw	s1, 144(sp)
	sw	a5, 140(sp)
	addi	a0, sp, 168
	addi	a1, sp, 152
	addi	a2, sp, 136
	sw	a6, 136(sp)
	call	__divtf3
	lw	a0, 176(sp)
	lw	a1, 180(sp)
	lw	a2, 168(sp)
	lw	a3, 172(sp)
	sw	a0, 632(sp)
	sw	a1, 636(sp)
	sw	a2, 624(sp)
	sw	a3, 628(sp)
	li	a0, 31
	call	fetestexcept
	andi	a1, a0, 16
	mv	a2, s0
	beqz	a1, .LBB0_120
# %bb.119:
	mv	a2, s2
.LBB0_120:
	andi	a1, a0, 8
	mv	a3, s0
	beqz	a1, .LBB0_122
# %bb.121:
	mv	a3, s3
.LBB0_122:
	andi	a1, a0, 4
	mv	a4, s0
	beqz	a1, .LBB0_124
# %bb.123:
	mv	a4, s4
.LBB0_124:
	andi	a1, a0, 2
	mv	a5, s0
	beqz	a1, .LBB0_126
# %bb.125:
	mv	a5, s5
.LBB0_126:
	andi	a0, a0, 1
	mv	a6, s0
	beqz	a0, .LBB0_128
# %bb.127:
	mv	a6, s6
.LBB0_128:
	lui	a0, %hi(.L.str.45)
	addi	a1, a0, %lo(.L.str.45)
	mv	a0, s7
	call	printf
	li	a0, 31
	call	feclearexcept
	lw	a0, 672(sp)
	lw	a1, 676(sp)
	lw	a2, 680(sp)
	lw	a3, 684(sp)
	lw	a6, 656(sp)
	lw	a5, 660(sp)
	lw	s1, 664(sp)
	lw	a4, 668(sp)
	sw	a3, 116(sp)
	sw	a2, 112(sp)
	sw	a1, 108(sp)
	sw	a0, 104(sp)
	sw	a4, 100(sp)
	sw	s1, 96(sp)
	sw	a5, 92(sp)
	addi	a0, sp, 120
	addi	a1, sp, 104
	addi	a2, sp, 88
	sw	a6, 88(sp)
	call	__addtf3
	lw	a0, 128(sp)
	lw	a1, 132(sp)
	lw	a2, 120(sp)
	lw	a3, 124(sp)
	sw	a0, 632(sp)
	sw	a1, 636(sp)
	sw	a2, 624(sp)
	sw	a3, 628(sp)
	li	a0, 31
	call	fetestexcept
	andi	a1, a0, 16
	mv	a2, s0
	beqz	a1, .LBB0_130
# %bb.129:
	mv	a2, s2
.LBB0_130:
	andi	a1, a0, 8
	mv	a3, s0
	beqz	a1, .LBB0_132
# %bb.131:
	mv	a3, s3
.LBB0_132:
	andi	a1, a0, 4
	mv	a4, s0
	beqz	a1, .LBB0_134
# %bb.133:
	mv	a4, s4
.LBB0_134:
	andi	a1, a0, 2
	mv	a5, s0
	beqz	a1, .LBB0_136
# %bb.135:
	mv	a5, s5
.LBB0_136:
	andi	a0, a0, 1
	beqz	a0, .LBB0_138
# %bb.137:
	mv	s0, s6
.LBB0_138:
	lui	a0, %hi(.L.str.46)
	addi	a1, a0, %lo(.L.str.46)
	mv	a0, s7
	mv	a6, s0
	call	printf
	li	a0, 31
	call	feclearexcept
	li	a0, 0
	lw	ra, 748(sp)                     # 4-byte Folded Reload
	lw	s0, 744(sp)                     # 4-byte Folded Reload
	lw	s1, 740(sp)                     # 4-byte Folded Reload
	lw	s2, 736(sp)                     # 4-byte Folded Reload
	lw	s3, 732(sp)                     # 4-byte Folded Reload
	lw	s4, 728(sp)                     # 4-byte Folded Reload
	lw	s5, 724(sp)                     # 4-byte Folded Reload
	lw	s6, 720(sp)                     # 4-byte Folded Reload
	lw	s7, 716(sp)                     # 4-byte Folded Reload
	lw	s8, 712(sp)                     # 4-byte Folded Reload
	lw	s9, 708(sp)                     # 4-byte Folded Reload
	lw	s10, 704(sp)                    # 4-byte Folded Reload
	lw	s11, 700(sp)                    # 4-byte Folded Reload
	fld	fs0, 688(sp)                    # 8-byte Folded Reload
	addi	sp, sp, 752
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.type	main.in,@object                 # @main.in
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
main.in:
	.word	.L.str
	.word	.L.str.1
	.word	.L.str.2
	.word	.L.str.3
	.word	.L.str.4
	.word	.L.str.5
	.word	.L.str.6
	.word	.L.str.7
	.word	.L.str.8
	.word	.L.str.9
	.word	.L.str.10
	.word	.L.str.11
	.word	.L.str.12
	.word	.L.str.13
	.word	.L.str.14
	.size	main.in, 60

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"0.1"
	.size	.L.str, 4

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"-0.1"
	.size	.L.str.1, 5

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"0.5"
	.size	.L.str.2, 4

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"1e400"
	.size	.L.str.3, 6

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"-1e400"
	.size	.L.str.4, 7

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"1e-400"
	.size	.L.str.5, 7

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"-1e-400"
	.size	.L.str.6, 8

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"1e-310"
	.size	.L.str.7, 7

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"3.5e38"
	.size	.L.str.8, 7

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"16777217"
	.size	.L.str.9, 9

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"9007199254740993"
	.size	.L.str.10, 17

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"nan(123)"
	.size	.L.str.11, 9

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"-nan(0x7ffff)"
	.size	.L.str.12, 14

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"nan(077)"
	.size	.L.str.13, 9

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"nan(12z)"
	.size	.L.str.14, 9

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"%s %d"
	.size	.L.str.15, 6

	.type	names,@object                   # @names
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
names:
	.word	.L.str.31
	.word	.L.str.32
	.word	.L.str.33
	.word	.L.str.34
	.size	names, 16

	.type	modes,@object                   # @modes
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	2, 0x0
modes:
	.word	0                               # 0x0
	.word	2                               # 0x2
	.word	3                               # 0x3
	.word	1                               # 0x1
	.size	modes, 16

	.type	.L.str.16,@object               # @.str.16
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.16:
	.asciz	" %d\n"
	.size	.L.str.16, 5

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"%s %016llx %08x\n"
	.size	.L.str.17, 17

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"%.2f %.0f %.1e %.3g %.0a\n"
	.size	.L.str.18, 26

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"1e999"
	.size	.L.str.19, 6

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"1e-999"
	.size	.L.str.20, 7

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"%d\n"
	.size	.L.str.21, 4

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"%016llx %016llx %08x\n"
	.size	.L.str.22, 22

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.zero	1
	.size	.L.str.23, 1

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"0x55"
	.size	.L.str.24, 5

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"9"
	.size	.L.str.25, 2

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"raised"
	.size	.L.str.26, 7

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"set"
	.size	.L.str.27, 4

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"held"
	.size	.L.str.28, 5

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"updated"
	.size	.L.str.29, 8

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"done"
	.size	.L.str.30, 5

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"nearest"
	.size	.L.str.31, 8

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"down"
	.size	.L.str.32, 5

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"up"
	.size	.L.str.33, 3

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"zero"
	.size	.L.str.34, 5

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"%s:%s%s%s%s%s\n"
	.size	.L.str.35, 15

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	" invalid"
	.size	.L.str.36, 9

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	" by zero"
	.size	.L.str.37, 9

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	" overflow"
	.size	.L.str.38, 10

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	" underflow"
	.size	.L.str.39, 11

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	" inexact"
	.size	.L.str.40, 9

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"%d"
	.size	.L.str.41, 3

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	" %d %d %d\n"
	.size	.L.str.42, 11

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"a third"
	.size	.L.str.43, 8

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"over 0"
	.size	.L.str.44, 7

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"0 / 0"
	.size	.L.str.45, 6

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	"exact"
	.size	.L.str.46, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig

	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"sanitize.c"
	.globl	takes                           # -- Begin function takes
	.p2align	2
	.type	takes,@function
	.word	3238382334                      # 0xc105cafe
	.word	1116732398                      # 0x428ffbee
takes:                                  # @takes
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	mv	s0, ra
	lui	a0, %hi(takes)
	addi	s1, a0, %lo(takes)
	mv	a0, s1
	mv	a1, ra
	call	__cyg_profile_func_enter
	mv	a0, s1
	mv	a1, s0
	call	__cyg_profile_func_exit
	li	a0, 1
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end0:
	.size	takes, .Lfunc_end0-takes
                                        # -- End function
	.globl	gives                           # -- Begin function gives
	.p2align	2
	.type	gives,@function
	.word	3238382334                      # 0xc105cafe
	.word	3703869658                      # 0xdcc490da
gives:                                  # @gives
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	sw	s2, 0(sp)                       # 4-byte Folded Spill
	mv	s1, ra
	mv	s2, a0
	lui	a0, %hi(gives)
	addi	s0, a0, %lo(gives)
	mv	a0, s0
	mv	a1, ra
	call	__cyg_profile_func_enter
	beqz	s2, .LBB1_2
.LBB1_1:
	mv	a0, s0
	mv	a1, s1
	call	__cyg_profile_func_exit
	mv	a0, s2
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB1_2:
	lui	a0, %hi(.L__unnamed_1)
	addi	a0, a0, %lo(.L__unnamed_1)
	lui	a1, %hi(.L__unnamed_2)
	addi	a1, a1, %lo(.L__unnamed_2)
	call	__ubsan_handle_nonnull_return_v1
	j	.LBB1_1
.Lfunc_end1:
	.size	gives, .Lfunc_end1-gives
                                        # -- End function
	.globl	beyond                          # -- Begin function beyond
	.p2align	2
	.type	beyond,@function
	.word	3238382334                      # 0xc105cafe
	.word	2306562238                      # 0x897b58be
beyond:                                 # @beyond
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	sw	s2, 0(sp)                       # 4-byte Folded Spill
	mv	s2, ra
	mv	s0, a0
	lui	a0, %hi(beyond)
	addi	a0, a0, %lo(beyond)
	mv	a1, ra
	call	__cyg_profile_func_enter
	li	a0, 4
	bgeu	s0, a0, .LBB2_8
.LBB2_1:
	slli	s1, s0, 2
	lui	a0, %hi(numbers)
	addi	a0, a0, %lo(numbers)
	add	a2, s1, a0
	bltz	s1, .LBB2_3
# %bb.2:
	sltu	a0, a2, a0
	xori	a0, a0, 1
	j	.LBB2_4
.LBB2_3:
	sltu	a0, a2, s1
.LBB2_4:
	beqz	a2, .LBB2_9
# %bb.5:
	lui	a1, 131072
	add	a1, a1, s0
	srli	a1, a1, 30
	bnez	a1, .LBB2_9
# %bb.6:
	beqz	a0, .LBB2_9
.LBB2_7:
	lui	a0, %hi(numbers)
	addi	a0, a0, %lo(numbers)
	add	a0, a0, s1
	lw	a0, 0(a0)
	srai	a1, a0, 31
	lui	a2, %hi(result)
	sw	a0, %lo(result)(a2)
	lui	a0, %hi(beyond)
	addi	a0, a0, %lo(beyond)
	sw	a1, %lo(result+4)(a2)
	mv	a1, s2
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	__cyg_profile_func_exit
.LBB2_8:
	lui	a0, %hi(.L__unnamed_3)
	addi	a0, a0, %lo(.L__unnamed_3)
	mv	a1, s0
	call	__ubsan_handle_out_of_bounds
	j	.LBB2_1
.LBB2_9:
	lui	a0, %hi(.L__unnamed_4)
	addi	a0, a0, %lo(.L__unnamed_4)
	lui	a1, %hi(numbers)
	addi	a1, a1, %lo(numbers)
	call	__ubsan_handle_pointer_overflow
	j	.LBB2_7
.Lfunc_end2:
	.size	beyond, .Lfunc_end2-beyond
                                        # -- End function
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function main
.LCPI3_0:
	.quad	0xc1e0000000200000              # double -2147483649
.LCPI3_1:
	.quad	0x41e0000000000000              # double 2147483648
.LCPI3_2:
	.quad	0xc3e0000000000001              # double -9.2233720368547778E+18
.LCPI3_3:
	.quad	0x43e0000000000000              # double 9.2233720368547758E+18
	.text
	.globl	main
	.p2align	2
	.type	main,@function
	.word	3238382334                      # 0xc105cafe
	.word	901845932                       # 0x35c113ac
main:                                   # @main
# %bb.0:
	addi	sp, sp, -432
	sw	ra, 428(sp)                     # 4-byte Folded Spill
	sw	s0, 424(sp)                     # 4-byte Folded Spill
	sw	s1, 420(sp)                     # 4-byte Folded Spill
	sw	s2, 416(sp)                     # 4-byte Folded Spill
	sw	s3, 412(sp)                     # 4-byte Folded Spill
	sw	s4, 408(sp)                     # 4-byte Folded Spill
	sw	s5, 404(sp)                     # 4-byte Folded Spill
	sw	s6, 400(sp)                     # 4-byte Folded Spill
	sw	s7, 396(sp)                     # 4-byte Folded Spill
	sw	s8, 392(sp)                     # 4-byte Folded Spill
	sw	s9, 388(sp)                     # 4-byte Folded Spill
	sw	s10, 384(sp)                    # 4-byte Folded Spill
	sw	s11, 380(sp)                    # 4-byte Folded Spill
	fsd	fs0, 368(sp)                    # 8-byte Folded Spill
	addi	s0, sp, 432
	mv	s7, ra
	lui	a0, %hi(main)
	addi	a0, a0, %lo(main)
	mv	a1, ra
	call	__cyg_profile_func_enter
	addi	a0, s0, -72
	addi	s1, s0, -72
	call	pipe
	li	a0, -4
	beq	s1, a0, .LBB3_85
# %bb.1:
	lw	a0, -68(s0)
	li	a1, 2
	call	dup2
.LBB3_2:
	lw	a0, -68(s0)
	call	close
	lui	a0, %hi(zero)
	lw	s3, %lo(zero)(a0)
	lui	s2, %hi(most)
	lw	a1, %lo(most)(s2)
	addi	s1, a1, 1
	blt	s1, a1, .LBB3_86
.LBB3_3:
	srai	a0, s1, 31
	lui	s4, %hi(result)
	sw	s1, %lo(result)(s4)
	sw	a0, %lo(result+4)(s4)
	lui	a0, %hi(minus)
	lw	a1, %lo(minus)(a0)
	lw	a2, %lo(most)(s2)
	mulh	a0, a1, a2
	mul	s1, a1, a2
	srai	s2, s1, 31
	bne	a0, s2, .LBB3_87
.LBB3_4:
	sw	s1, %lo(result)(s4)
	sw	s2, %lo(result+4)(s4)
	lui	s2, %hi(least)
	lw	a1, %lo(least)(s2)
	addi	s1, a1, -1
	bge	s1, a1, .LBB3_88
.LBB3_5:
	srai	a0, s1, 31
	sw	s1, %lo(result)(s4)
	sw	a0, %lo(result+4)(s4)
	lw	a1, %lo(least)(s2)
	sgtz	a0, a1
	neg	s1, a1
	slti	a2, s1, 0
	bne	a0, a2, .LBB3_89
.LBB3_6:
	srai	a0, s1, 31
	sw	s1, %lo(result)(s4)
	sw	a0, %lo(result+4)(s4)
	lui	a0, %hi(forty)
	lw	s1, %lo(forty)(a0)
	li	s2, 31
	bgeu	s1, s2, .LBB3_90
.LBB3_7:
	li	s4, 1
	sll	a0, s4, s1
	srai	a1, a0, 31
	lui	s5, %hi(result)
	sw	a0, %lo(result)(s5)
	sw	a1, %lo(result+4)(s5)
	lui	s6, %hi(minus)
	lw	s1, %lo(minus)(s6)
	bgeu	s1, s2, .LBB3_91
.LBB3_8:
	sll	a0, s4, s1
	srai	a1, a0, 31
	sw	a0, %lo(result)(s5)
	sw	a1, %lo(result+4)(s5)
	lw	s1, %lo(minus)(s6)
	srli	a0, s1, 29
	bnez	a0, .LBB3_92
.LBB3_9:
	slli	s1, s1, 2
	srai	a0, s1, 31
	lui	s2, %hi(result)
	sw	s1, %lo(result)(s2)
	sw	a0, %lo(result+4)(s2)
	lui	a0, %hi(most)
	lw	s1, %lo(most)(a0)
	srli	a0, s1, 30
	bnez	a0, .LBB3_93
.LBB3_10:
	slli	s1, s1, 1
	srai	a0, s1, 31
	sw	s1, %lo(result)(s2)
	sw	a0, %lo(result+4)(s2)
	lui	a0, %hi(wide)
	lw	s2, %lo(wide+4)(a0)
	lw	s4, %lo(wide)(a0)
	lui	a0, %hi(forty)
	lw	a1, %lo(forty)(a0)
	lui	a0, 262144
	add	a0, a0, a1
	slli	s1, a1, 1
	bltz	a0, .LBB3_94
# %bb.11:
	li	a0, 64
	bgeu	s1, a0, .LBB3_95
.LBB3_12:
	addi	a1, s1, -32
	srl	a0, s2, s1
	bltz	a1, .LBB3_14
# %bb.13:
	mv	a2, a0
	j	.LBB3_15
.LBB3_14:
	srl	a2, s4, s1
	not	a3, s1
	slli	s2, s2, 1
	sll	a3, s2, a3
	or	a2, a2, a3
.LBB3_15:
	srai	a1, a1, 31
	and	a0, a0, a1
	lui	s2, %hi(result)
	sw	a0, %lo(result+4)(s2)
	sw	a2, %lo(result)(s2)
	lui	a1, %hi(lowest)
	lw	a0, %lo(lowest+4)(a1)
	lw	a1, %lo(lowest)(a1)
	seqz	a2, a1
	sub	s1, a0, a2
	xor	a2, a0, s1
	and	a2, a2, a0
	addi	s4, a1, -1
	bltz	a2, .LBB3_96
.LBB3_16:
	sw	s4, %lo(result)(s2)
	sw	s1, %lo(result+4)(s2)
	lui	s1, %hi(five)
	lw	a0, %lo(five)(s1)
	call	beyond
	lw	a0, %lo(five)(s1)
	call	beyond
	lw	a1, %lo(five)(s1)
	addi	s1, a1, -5
	bge	s1, a1, .LBB3_97
# %bb.17:
	addi	s2, s1, 1
	blt	s2, s1, .LBB3_98
.LBB3_18:
	slli	s1, s2, 2
	blez	s2, .LBB3_99
.LBB3_19:
	sw	sp, -380(s0)                    # 4-byte Folded Spill
	addi	s1, s1, 15
	andi	s1, s1, -16
	sub	s1, sp, s1
	mv	sp, s1
.LBB3_20:
	li	a0, 1
	sw	a0, 0(s1)
	lui	a0, %hi(five)
	lw	a1, %lo(five)(a0)
	addi	s1, a1, -6
	bge	s1, a1, .LBB3_101
# %bb.21:
	bgez	s1, .LBB3_24
.LBB3_22:
	lui	a0, %hi(five)
	lw	a1, %lo(five)(a0)
	addi	s1, a1, -5
	bge	s1, a1, .LBB3_105
# %bb.23:
	blez	s1, .LBB3_106
.LBB3_24:
	lui	a0, %hi(bytes)
	li	a1, 2
	sb	a1, %lo(bytes)(a0)
	lui	a0, %hi(.L__unnamed_5)
	addi	a0, a0, %lo(.L__unnamed_5)
	li	a1, 2
	call	__ubsan_handle_load_invalid_value
	lui	a0, %hi(result)
	sw	zero, %lo(result+4)(a0)
	sw	zero, %lo(result)(a0)
	lui	a0, %hi(huge)
	fld	fs0, %lo(huge)(a0)
	lui	a0, %hi(.LCPI3_0)
	fld	fa5, %lo(.LCPI3_0)(a0)
	flt.d	a0, fa5, fs0
	beqz	a0, .LBB3_103
# %bb.25:
	lui	a0, %hi(.LCPI3_1)
	fld	fa5, %lo(.LCPI3_1)(a0)
	flt.d	a0, fs0, fa5
	beqz	a0, .LBB3_103
.LBB3_26:
	fcvt.w.d	a0, fs0, rtz
	srai	a1, a0, 31
	lui	a2, %hi(result)
	sw	a0, %lo(result)(a2)
	sw	a1, %lo(result+4)(a2)
	lui	a0, %hi(odd)
	fld	fa0, %lo(odd)(a0)
	lui	a0, %hi(.LCPI3_2)
	fld	fa5, %lo(.LCPI3_2)(a0)
	flt.d	a0, fa5, fa0
	beqz	a0, .LBB3_104
# %bb.27:
	lui	a0, %hi(.LCPI3_3)
	fld	fa5, %lo(.LCPI3_3)(a0)
	flt.d	a0, fa0, fa5
	beqz	a0, .LBB3_104
.LBB3_28:
	call	__fixdfdi
	lui	s2, %hi(result)
	sw	a1, %lo(result+4)(s2)
	sw	a0, %lo(result)(s2)
	beqz	s3, .LBB3_102
# %bb.29:
	lui	a0, %hi(takes)
	addi	s1, a0, %lo(takes)
	mv	a0, s1
	mv	a1, s7
	call	__cyg_profile_func_enter
	mv	a0, s1
	mv	a1, s7
	call	__cyg_profile_func_exit
	sw	zero, %lo(result+4)(s2)
	li	a0, 1
	sw	a0, %lo(result)(s2)
	lui	a0, %hi(gives)
	addi	a0, a0, %lo(gives)
	mv	a1, s7
	call	__cyg_profile_func_enter
.LBB3_30:
	lui	a0, %hi(gives)
	addi	a0, a0, %lo(gives)
	sw	s7, -376(s0)                    # 4-byte Folded Spill
	mv	a1, s7
	call	__cyg_profile_func_exit
	lui	a0, %hi(result)
	sw	zero, %lo(result+4)(a0)
	li	s10, 1
	sw	s10, %lo(result)(a0)
	li	a0, 1
	li	a1, 2
	call	dup2
	lw	a0, -72(s0)
	addi	a1, s0, -113
	li	a2, 1
	call	read
	bne	a0, s10, .LBB3_84
# %bb.31:
	li	s7, 0
	li	s5, 0
	li	s11, 10
	li	s2, 256
	addi	s3, s0, -369
	lui	a0, %hi(.L__unnamed_6)
	addi	a0, a0, %lo(.L__unnamed_6)
	sw	a0, -384(s0)                    # 4-byte Folded Spill
	lui	a0, %hi(.L__unnamed_7)
	addi	a0, a0, %lo(.L__unnamed_7)
	sw	a0, -388(s0)                    # 4-byte Folded Spill
	lui	a0, %hi(.L.str)
	addi	s8, a0, %lo(.L.str)
	lui	a0, %hi(.L__unnamed_8)
	addi	a0, a0, %lo(.L__unnamed_8)
	sw	a0, -392(s0)                    # 4-byte Folded Spill
	lui	a0, %hi(.L__unnamed_9)
	addi	a0, a0, %lo(.L__unnamed_9)
	sw	a0, -416(s0)                    # 4-byte Folded Spill
	lui	a0, %hi(.L__unnamed_10)
	addi	a0, a0, %lo(.L__unnamed_10)
	sw	a0, -420(s0)                    # 4-byte Folded Spill
	lui	a0, %hi(.L__unnamed_11)
	addi	a0, a0, %lo(.L__unnamed_11)
	sw	a0, -424(s0)                    # 4-byte Folded Spill
	lui	a0, %hi(.L__unnamed_12)
	addi	a0, a0, %lo(.L__unnamed_12)
	sw	a0, -408(s0)                    # 4-byte Folded Spill
	lui	a0, %hi(.L__unnamed_13)
	addi	a0, a0, %lo(.L__unnamed_13)
	sw	a0, -404(s0)                    # 4-byte Folded Spill
	lui	a0, %hi(.L__unnamed_14)
	addi	a0, a0, %lo(.L__unnamed_14)
	sw	a0, -412(s0)                    # 4-byte Folded Spill
	lui	a0, %hi(.L__unnamed_15)
	addi	a0, a0, %lo(.L__unnamed_15)
	sw	a0, -396(s0)                    # 4-byte Folded Spill
	lui	a0, %hi(.L__unnamed_16)
	addi	a0, a0, %lo(.L__unnamed_16)
	sw	a0, -400(s0)                    # 4-byte Folded Spill
	li	s4, 1
	j	.LBB3_35
.LBB3_32:                               #   in Loop: Header=BB3_35 Depth=1
	addi	a0, s9, -58
	seqz	s5, a0
.LBB3_33:                               #   in Loop: Header=BB3_35 Depth=1
	mv	s1, s7
	mv	s6, s4
.LBB3_34:                               #   in Loop: Header=BB3_35 Depth=1
	lw	a0, -72(s0)
	addi	a1, s0, -113
	li	a2, 1
	call	read
	mv	s4, s6
	mv	s7, s1
	bne	a0, s10, .LBB3_84
.LBB3_35:                               # =>This Inner Loop Header: Depth=1
	lbu	s9, -113(s0)
	bne	s9, s11, .LBB3_39
# %bb.36:                               #   in Loop: Header=BB3_35 Depth=1
	bgeu	s7, s2, .LBB3_46
# %bb.37:                               #   in Loop: Header=BB3_35 Depth=1
	add	s6, s3, s7
	bltz	s7, .LBB3_47
.LBB3_38:                               #   in Loop: Header=BB3_35 Depth=1
	sltu	a0, s6, s3
	xori	a0, a0, 1
	j	.LBB3_48
.LBB3_39:                               #   in Loop: Header=BB3_35 Depth=1
	bltz	s5, .LBB3_33
# %bb.40:                               #   in Loop: Header=BB3_35 Depth=1
	add	s1, s8, s5
	bltu	s1, s5, .LBB3_55
# %bb.41:                               #   in Loop: Header=BB3_35 Depth=1
	lbu	s6, 0(s1)
	beqz	s6, .LBB3_56
.LBB3_42:                               #   in Loop: Header=BB3_35 Depth=1
	bltu	s1, s8, .LBB3_64
# %bb.43:                               #   in Loop: Header=BB3_35 Depth=1
	bne	s9, s6, .LBB3_32
.LBB3_44:                               #   in Loop: Header=BB3_35 Depth=1
	addi	s1, s5, 1
	blt	s1, s5, .LBB3_65
# %bb.45:                               #   in Loop: Header=BB3_35 Depth=1
	mv	s5, s1
	j	.LBB3_33
.LBB3_46:                               #   in Loop: Header=BB3_35 Depth=1
	lw	a0, -388(s0)                    # 4-byte Folded Reload
	mv	a1, s7
	call	__ubsan_handle_out_of_bounds
	add	s6, s3, s7
	bgez	s7, .LBB3_38
.LBB3_47:                               #   in Loop: Header=BB3_35 Depth=1
	sltu	a0, s6, s7
.LBB3_48:                               #   in Loop: Header=BB3_35 Depth=1
	beqz	s6, .LBB3_54
# %bb.49:                               #   in Loop: Header=BB3_35 Depth=1
	beqz	a0, .LBB3_54
.LBB3_50:                               #   in Loop: Header=BB3_35 Depth=1
	li	s5, 0
	sb	zero, 0(s6)
	li	s6, 1
	beqz	s7, .LBB3_53
# %bb.51:                               #   in Loop: Header=BB3_35 Depth=1
	beqz	s4, .LBB3_53
# %bb.52:                               #   in Loop: Header=BB3_35 Depth=1
	addi	a0, s0, -369
	call	puts
	li	s5, 0
	li	s1, 0
	j	.LBB3_34
.LBB3_53:                               #   in Loop: Header=BB3_35 Depth=1
	mv	s1, s5
	j	.LBB3_34
.LBB3_54:                               #   in Loop: Header=BB3_35 Depth=1
	addi	a1, s0, -369
	lw	a0, -384(s0)                    # 4-byte Folded Reload
	mv	a2, s6
	call	__ubsan_handle_pointer_overflow
	j	.LBB3_50
.LBB3_55:                               #   in Loop: Header=BB3_35 Depth=1
	lw	a0, -392(s0)                    # 4-byte Folded Reload
	mv	a1, s8
	mv	a2, s1
	call	__ubsan_handle_pointer_overflow
	lbu	s6, 0(s1)
	bnez	s6, .LBB3_42
.LBB3_56:                               #   in Loop: Header=BB3_35 Depth=1
	beqz	s4, .LBB3_62
# %bb.57:                               #   in Loop: Header=BB3_35 Depth=1
	li	a0, 120
	bne	s9, a0, .LBB3_62
# %bb.58:                               #   in Loop: Header=BB3_35 Depth=1
	addi	s1, s7, -1
	bge	s1, s7, .LBB3_66
# %bb.59:                               #   in Loop: Header=BB3_35 Depth=1
	bgeu	s1, s2, .LBB3_67
.LBB3_60:                               #   in Loop: Header=BB3_35 Depth=1
	add	s6, s3, s1
	bltz	s1, .LBB3_68
.LBB3_61:                               #   in Loop: Header=BB3_35 Depth=1
	sltu	a0, s6, s3
	xori	a0, a0, 1
	j	.LBB3_69
.LBB3_62:                               #   in Loop: Header=BB3_35 Depth=1
	snez	s6, s4
	li	a0, 39
	bne	s9, a0, .LBB3_72
# %bb.63:                               #   in Loop: Header=BB3_35 Depth=1
	li	s5, -1
	mv	s1, s7
	j	.LBB3_34
.LBB3_64:                               #   in Loop: Header=BB3_35 Depth=1
	lw	a0, -396(s0)                    # 4-byte Folded Reload
	mv	a1, s8
	mv	a2, s1
	call	__ubsan_handle_pointer_overflow
	beq	s9, s6, .LBB3_44
	j	.LBB3_32
.LBB3_65:                               #   in Loop: Header=BB3_35 Depth=1
	li	a2, 1
	lw	a0, -400(s0)                    # 4-byte Folded Reload
	mv	a1, s5
	call	__ubsan_handle_add_overflow
	mv	s5, s1
	j	.LBB3_33
.LBB3_66:                               #   in Loop: Header=BB3_35 Depth=1
	li	a2, 1
	lw	a0, -416(s0)                    # 4-byte Folded Reload
	mv	a1, s7
	call	__ubsan_handle_sub_overflow
	bltu	s1, s2, .LBB3_60
.LBB3_67:                               #   in Loop: Header=BB3_35 Depth=1
	lw	a0, -424(s0)                    # 4-byte Folded Reload
	mv	a1, s1
	call	__ubsan_handle_out_of_bounds
	add	s6, s3, s1
	bgez	s1, .LBB3_61
.LBB3_68:                               #   in Loop: Header=BB3_35 Depth=1
	sltu	a0, s6, s1
.LBB3_69:                               #   in Loop: Header=BB3_35 Depth=1
	beqz	s6, .LBB3_83
# %bb.70:                               #   in Loop: Header=BB3_35 Depth=1
	beqz	a0, .LBB3_83
.LBB3_71:                               #   in Loop: Header=BB3_35 Depth=1
	lbu	a0, 0(s6)
	addi	a0, a0, -48
	snez	s6, a0
.LBB3_72:                               #   in Loop: Header=BB3_35 Depth=1
	addi	s1, s7, 1
	blt	s1, s7, .LBB3_76
# %bb.73:                               #   in Loop: Header=BB3_35 Depth=1
	bgeu	s7, s2, .LBB3_77
# %bb.74:                               #   in Loop: Header=BB3_35 Depth=1
	add	s4, s3, s7
	bltz	s7, .LBB3_78
.LBB3_75:                               #   in Loop: Header=BB3_35 Depth=1
	sltu	a0, s4, s3
	xori	a0, a0, 1
	j	.LBB3_79
.LBB3_76:                               #   in Loop: Header=BB3_35 Depth=1
	li	a2, 1
	lw	a0, -408(s0)                    # 4-byte Folded Reload
	mv	a1, s7
	call	__ubsan_handle_add_overflow
.LBB3_77:                               #   in Loop: Header=BB3_35 Depth=1
	lw	a0, -404(s0)                    # 4-byte Folded Reload
	mv	a1, s7
	call	__ubsan_handle_out_of_bounds
	add	s4, s3, s7
	bgez	s7, .LBB3_75
.LBB3_78:                               #   in Loop: Header=BB3_35 Depth=1
	sltu	a0, s4, s7
.LBB3_79:                               #   in Loop: Header=BB3_35 Depth=1
	beqz	s4, .LBB3_82
# %bb.80:                               #   in Loop: Header=BB3_35 Depth=1
	beqz	a0, .LBB3_82
.LBB3_81:                               #   in Loop: Header=BB3_35 Depth=1
	sb	s9, 0(s4)
	j	.LBB3_34
.LBB3_82:                               #   in Loop: Header=BB3_35 Depth=1
	addi	a1, s0, -369
	lw	a0, -412(s0)                    # 4-byte Folded Reload
	mv	a2, s4
	call	__ubsan_handle_pointer_overflow
	j	.LBB3_81
.LBB3_83:                               #   in Loop: Header=BB3_35 Depth=1
	addi	a1, s0, -369
	lw	a0, -420(s0)                    # 4-byte Folded Reload
	mv	a2, s6
	call	__ubsan_handle_pointer_overflow
	j	.LBB3_71
.LBB3_84:
	lw	sp, -380(s0)                    # 4-byte Folded Reload
	lui	a0, %hi(main)
	addi	a0, a0, %lo(main)
	lw	a1, -376(s0)                    # 4-byte Folded Reload
	call	__cyg_profile_func_exit
	li	a0, 0
	addi	sp, s0, -432
	lw	ra, 428(sp)                     # 4-byte Folded Reload
	lw	s0, 424(sp)                     # 4-byte Folded Reload
	lw	s1, 420(sp)                     # 4-byte Folded Reload
	lw	s2, 416(sp)                     # 4-byte Folded Reload
	lw	s3, 412(sp)                     # 4-byte Folded Reload
	lw	s4, 408(sp)                     # 4-byte Folded Reload
	lw	s5, 404(sp)                     # 4-byte Folded Reload
	lw	s6, 400(sp)                     # 4-byte Folded Reload
	lw	s7, 396(sp)                     # 4-byte Folded Reload
	lw	s8, 392(sp)                     # 4-byte Folded Reload
	lw	s9, 388(sp)                     # 4-byte Folded Reload
	lw	s10, 384(sp)                    # 4-byte Folded Reload
	lw	s11, 380(sp)                    # 4-byte Folded Reload
	fld	fs0, 368(sp)                    # 8-byte Folded Reload
	addi	sp, sp, 432
	ret
.LBB3_85:
	lui	a0, %hi(.L__unnamed_17)
	addi	a0, a0, %lo(.L__unnamed_17)
	li	a1, -4
	li	a2, 0
	call	__ubsan_handle_pointer_overflow
	lw	a0, -68(s0)
	li	a1, 2
	call	dup2
	lui	a0, %hi(.L__unnamed_18)
	addi	a0, a0, %lo(.L__unnamed_18)
	li	a1, -4
	li	a2, 0
	call	__ubsan_handle_pointer_overflow
	j	.LBB3_2
.LBB3_86:
	lui	a0, %hi(.L__unnamed_19)
	addi	a0, a0, %lo(.L__unnamed_19)
	li	a2, 1
	call	__ubsan_handle_add_overflow
	j	.LBB3_3
.LBB3_87:
	lui	a0, %hi(.L__unnamed_20)
	addi	a0, a0, %lo(.L__unnamed_20)
	call	__ubsan_handle_mul_overflow
	j	.LBB3_4
.LBB3_88:
	lui	a0, %hi(.L__unnamed_21)
	addi	a0, a0, %lo(.L__unnamed_21)
	li	a2, 1
	call	__ubsan_handle_sub_overflow
	j	.LBB3_5
.LBB3_89:
	lui	a0, %hi(.L__unnamed_22)
	addi	a0, a0, %lo(.L__unnamed_22)
	call	__ubsan_handle_negate_overflow
	j	.LBB3_6
.LBB3_90:
	lui	a0, %hi(.L__unnamed_23)
	addi	a0, a0, %lo(.L__unnamed_23)
	li	a1, 1
	mv	a2, s1
	call	__ubsan_handle_shift_out_of_bounds
	j	.LBB3_7
.LBB3_91:
	lui	a0, %hi(.L__unnamed_24)
	addi	a0, a0, %lo(.L__unnamed_24)
	li	a1, 1
	mv	a2, s1
	call	__ubsan_handle_shift_out_of_bounds
	j	.LBB3_8
.LBB3_92:
	lui	a0, %hi(.L__unnamed_25)
	addi	a0, a0, %lo(.L__unnamed_25)
	li	a2, 2
	mv	a1, s1
	call	__ubsan_handle_shift_out_of_bounds
	j	.LBB3_9
.LBB3_93:
	lui	a0, %hi(.L__unnamed_26)
	addi	a0, a0, %lo(.L__unnamed_26)
	li	a2, 1
	mv	a1, s1
	call	__ubsan_handle_shift_out_of_bounds
	j	.LBB3_10
.LBB3_94:
	lui	a0, %hi(.L__unnamed_27)
	addi	a0, a0, %lo(.L__unnamed_27)
	li	a2, 2
	call	__ubsan_handle_mul_overflow
	li	a0, 64
	bltu	s1, a0, .LBB3_12
.LBB3_95:
	sw	s4, -80(s0)
	sw	s2, -76(s0)
	lui	a0, %hi(.L__unnamed_28)
	addi	a0, a0, %lo(.L__unnamed_28)
	addi	a1, s0, -80
	mv	a2, s1
	call	__ubsan_handle_shift_out_of_bounds
	j	.LBB3_12
.LBB3_96:
	sw	a1, -88(s0)
	sw	a0, -84(s0)
	sw	zero, -92(s0)
	li	a0, 1
	sw	a0, -96(s0)
	lui	a0, %hi(.L__unnamed_29)
	addi	a0, a0, %lo(.L__unnamed_29)
	addi	a1, s0, -88
	addi	a2, s0, -96
	call	__ubsan_handle_sub_overflow
	j	.LBB3_16
.LBB3_97:
	lui	a0, %hi(.L__unnamed_30)
	addi	a0, a0, %lo(.L__unnamed_30)
	li	a2, 5
	call	__ubsan_handle_sub_overflow
	addi	s2, s1, 1
	bge	s2, s1, .LBB3_18
.LBB3_98:
	lui	a0, %hi(.L__unnamed_31)
	addi	a0, a0, %lo(.L__unnamed_31)
	li	a2, 1
	mv	a1, s1
	call	__ubsan_handle_add_overflow
	slli	s1, s2, 2
	bgtz	s2, .LBB3_19
.LBB3_99:
	lui	a0, %hi(.L__unnamed_32)
	addi	a0, a0, %lo(.L__unnamed_32)
	mv	a1, s2
	call	__ubsan_handle_vla_bound_not_positive
	sw	sp, -380(s0)                    # 4-byte Folded Spill
	addi	s1, s1, 15
	andi	s1, s1, -16
	sub	s1, sp, s1
	mv	sp, s1
	bnez	s2, .LBB3_20
# %bb.100:
	lui	a0, %hi(.L__unnamed_33)
	addi	a0, a0, %lo(.L__unnamed_33)
	li	a1, 0
	call	__ubsan_handle_out_of_bounds
	j	.LBB3_20
.LBB3_101:
	lui	a0, %hi(.L__unnamed_34)
	addi	a0, a0, %lo(.L__unnamed_34)
	li	a2, 6
	call	__ubsan_handle_sub_overflow
	bgez	s1, .LBB3_24
	j	.LBB3_22
.LBB3_102:
	lui	a0, %hi(.L__unnamed_35)
	addi	a0, a0, %lo(.L__unnamed_35)
	call	__ubsan_handle_nonnull_arg
	lui	a0, %hi(takes)
	addi	s1, a0, %lo(takes)
	mv	a0, s1
	mv	a1, s7
	call	__cyg_profile_func_enter
	mv	a0, s1
	mv	a1, s7
	call	__cyg_profile_func_exit
	sw	zero, %lo(result+4)(s2)
	li	a0, 1
	sw	a0, %lo(result)(s2)
	lui	a0, %hi(gives)
	addi	a0, a0, %lo(gives)
	mv	a1, s7
	call	__cyg_profile_func_enter
	lui	a0, %hi(.L__unnamed_1)
	addi	a0, a0, %lo(.L__unnamed_1)
	lui	a1, %hi(.L__unnamed_2)
	addi	a1, a1, %lo(.L__unnamed_2)
	call	__ubsan_handle_nonnull_return_v1
	j	.LBB3_30
.LBB3_103:
	fsd	fs0, -104(s0)
	lui	a0, %hi(.L__unnamed_36)
	addi	a0, a0, %lo(.L__unnamed_36)
	addi	a1, s0, -104
	call	__ubsan_handle_float_cast_overflow
	j	.LBB3_26
.LBB3_104:
	fsd	fa0, -112(s0)
	lui	a0, %hi(.L__unnamed_37)
	addi	a0, a0, %lo(.L__unnamed_37)
	addi	a1, s0, -112
	fmv.d	fs0, fa0
	call	__ubsan_handle_float_cast_overflow
	fmv.d	fa0, fs0
	j	.LBB3_28
.LBB3_105:
	lui	a0, %hi(.L__unnamed_38)
	addi	a0, a0, %lo(.L__unnamed_38)
	li	a2, 5
	call	__ubsan_handle_sub_overflow
	bgtz	s1, .LBB3_24
.LBB3_106:
	lui	a0, %hi(.L__unnamed_39)
	addi	a0, a0, %lo(.L__unnamed_39)
	mv	a1, s1
	call	__ubsan_handle_vla_bound_not_positive
	j	.LBB3_24
.Lfunc_end3:
	.size	main, .Lfunc_end3-main
                                        # -- End function
	.type	most,@object                    # @most
	.section	.sdata,"aw",@progbits
	.globl	most
	.p2align	2, 0x0
most:
	.word	2147483647                      # 0x7fffffff
	.size	most, 4

	.type	least,@object                   # @least
	.globl	least
	.p2align	2, 0x0
least:
	.word	2147483648                      # 0x80000000
	.size	least, 4

	.type	forty,@object                   # @forty
	.globl	forty
	.p2align	2, 0x0
forty:
	.word	40                              # 0x28
	.size	forty, 4

	.type	minus,@object                   # @minus
	.globl	minus
	.p2align	2, 0x0
minus:
	.word	4294967291                      # 0xfffffffb
	.size	minus, 4

	.type	five,@object                    # @five
	.globl	five
	.p2align	2, 0x0
five:
	.word	5                               # 0x5
	.size	five, 4

	.type	lowest,@object                  # @lowest
	.globl	lowest
	.p2align	3, 0x0
lowest:
	.quad	-9223372036854775808            # 0x8000000000000000
	.size	lowest, 8

	.type	wide,@object                    # @wide
	.globl	wide
	.p2align	3, 0x0
wide:
	.quad	7                               # 0x7
	.size	wide, 8

	.type	huge,@object                    # @huge
	.globl	huge
	.p2align	3, 0x0
huge:
	.quad	0x46293e5939a08cea              # double 1.0E+30
	.size	huge, 8

	.type	odd,@object                     # @odd
	.globl	odd
	.p2align	3, 0x0
odd:
	.quad	0xc3f5af1d78b58c40              # double -2.5E+19
	.size	odd, 8

	.type	numbers,@object                 # @numbers
	.data
	.globl	numbers
	.p2align	2, 0x0
numbers:
	.word	1                               # 0x1
	.word	2                               # 0x2
	.word	3                               # 0x3
	.word	4                               # 0x4
	.size	numbers, 16

	.type	.L.src,@object                  # @.src
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.src:
	.asciz	"sanitize.c"
	.size	.L.src, 11

	.type	.L__unnamed_2,@object           # @0
	.data
	.p2align	3, 0x0
.L__unnamed_2:
	.word	.L.src
	.word	22                              # 0x16
	.word	55                              # 0x37
	.size	.L__unnamed_2, 12

	.type	.L__unnamed_1,@object           # @1
	.p2align	3, 0x0
.L__unnamed_1:
	.word	.L.src
	.word	22                              # 0x16
	.word	16                              # 0x10
	.size	.L__unnamed_1, 12

	.type	.L__unnamed_40,@object          # @2
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__unnamed_40:
	.half	65535                           # 0xffff
	.half	0                               # 0x0
	.asciz	"'int[4]'"
	.zero	1
	.size	.L__unnamed_40, 14

	.type	.L__unnamed_41,@object          # @3
	.p2align	3, 0x0
.L__unnamed_41:
	.half	0                               # 0x0
	.half	11                              # 0xb
	.asciz	"'int'"
	.size	.L__unnamed_41, 10

	.type	.L__unnamed_3,@object           # @4
	.data
	.p2align	4, 0x0
.L__unnamed_3:
	.word	.L.src
	.word	24                              # 0x18
	.word	58                              # 0x3a
	.word	.L__unnamed_40
	.word	.L__unnamed_41
	.size	.L__unnamed_3, 20

	.type	.L__unnamed_4,@object           # @5
	.p2align	3, 0x0
.L__unnamed_4:
	.word	.L.src
	.word	24                              # 0x18
	.word	58                              # 0x3a
	.size	.L__unnamed_4, 12

	.type	result,@object                  # @result
	.section	.sbss,"aw",@nobits
	.globl	result
	.p2align	3, 0x0
result:
	.quad	0                               # 0x0
	.size	result, 8

	.type	.L__unnamed_17,@object          # @6
	.data
	.p2align	3, 0x0
.L__unnamed_17:
	.word	.L.src
	.word	30                              # 0x1e
	.word	10                              # 0xa
	.size	.L__unnamed_17, 12

	.type	.L__unnamed_18,@object          # @7
	.p2align	3, 0x0
.L__unnamed_18:
	.word	.L.src
	.word	31                              # 0x1f
	.word	11                              # 0xb
	.size	.L__unnamed_18, 12

	.type	zero,@object                    # @zero
	.section	.sbss,"aw",@nobits
	.globl	zero
	.p2align	2, 0x0
zero:
	.word	0                               # 0x0
	.size	zero, 4

	.type	.L__unnamed_19,@object          # @8
	.data
	.p2align	3, 0x0
.L__unnamed_19:
	.word	.L.src
	.word	33                              # 0x21
	.word	19                              # 0x13
	.word	.L__unnamed_41
	.size	.L__unnamed_19, 16

	.type	.L__unnamed_20,@object          # @9
	.p2align	3, 0x0
.L__unnamed_20:
	.word	.L.src
	.word	34                              # 0x22
	.word	20                              # 0x14
	.word	.L__unnamed_41
	.size	.L__unnamed_20, 16

	.type	.L__unnamed_21,@object          # @10
	.p2align	3, 0x0
.L__unnamed_21:
	.word	.L.src
	.word	35                              # 0x23
	.word	20                              # 0x14
	.word	.L__unnamed_41
	.size	.L__unnamed_21, 16

	.type	.L__unnamed_22,@object          # @11
	.p2align	3, 0x0
.L__unnamed_22:
	.word	.L.src
	.word	36                              # 0x24
	.word	14                              # 0xe
	.word	.L__unnamed_41
	.size	.L__unnamed_22, 16

	.type	.L__unnamed_23,@object          # @12
	.p2align	4, 0x0
.L__unnamed_23:
	.word	.L.src
	.word	37                              # 0x25
	.word	17                              # 0x11
	.word	.L__unnamed_41
	.word	.L__unnamed_41
	.size	.L__unnamed_23, 20

	.type	.L__unnamed_24,@object          # @13
	.p2align	4, 0x0
.L__unnamed_24:
	.word	.L.src
	.word	38                              # 0x26
	.word	17                              # 0x11
	.word	.L__unnamed_41
	.word	.L__unnamed_41
	.size	.L__unnamed_24, 20

	.type	.L__unnamed_25,@object          # @14
	.p2align	4, 0x0
.L__unnamed_25:
	.word	.L.src
	.word	39                              # 0x27
	.word	20                              # 0x14
	.word	.L__unnamed_41
	.word	.L__unnamed_41
	.size	.L__unnamed_25, 20

	.type	.L__unnamed_26,@object          # @15
	.p2align	4, 0x0
.L__unnamed_26:
	.word	.L.src
	.word	40                              # 0x28
	.word	19                              # 0x13
	.word	.L__unnamed_41
	.word	.L__unnamed_41
	.size	.L__unnamed_26, 20

	.type	.L__unnamed_27,@object          # @16
	.p2align	3, 0x0
.L__unnamed_27:
	.word	.L.src
	.word	41                              # 0x29
	.word	28                              # 0x1c
	.word	.L__unnamed_41
	.size	.L__unnamed_27, 16

	.type	.L__unnamed_42,@object          # @17
	.section	.rodata,"a",@progbits
	.p2align	4, 0x0
.L__unnamed_42:
	.half	0                               # 0x0
	.half	12                              # 0xc
	.asciz	"'unsigned long long'"
	.zero	1
	.size	.L__unnamed_42, 26

	.type	.L__unnamed_28,@object          # @18
	.data
	.p2align	4, 0x0
.L__unnamed_28:
	.word	.L.src
	.word	41                              # 0x29
	.word	19                              # 0x13
	.word	.L__unnamed_42
	.word	.L__unnamed_41
	.size	.L__unnamed_28, 20

	.type	.L__unnamed_43,@object          # @19
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	3, 0x0
.L__unnamed_43:
	.half	0                               # 0x0
	.half	13                              # 0xd
	.asciz	"'long long'"
	.size	.L__unnamed_43, 16

	.type	.L__unnamed_29,@object          # @20
	.data
	.p2align	3, 0x0
.L__unnamed_29:
	.word	.L.src
	.word	42                              # 0x2a
	.word	21                              # 0x15
	.word	.L__unnamed_43
	.size	.L__unnamed_29, 16

	.type	.L__unnamed_30,@object          # @21
	.p2align	3, 0x0
.L__unnamed_30:
	.word	.L.src
	.word	45                              # 0x2d
	.word	19                              # 0x13
	.word	.L__unnamed_41
	.size	.L__unnamed_30, 16

	.type	.L__unnamed_31,@object          # @22
	.p2align	3, 0x0
.L__unnamed_31:
	.word	.L.src
	.word	45                              # 0x2d
	.word	23                              # 0x17
	.word	.L__unnamed_41
	.size	.L__unnamed_31, 16

	.type	.L__unnamed_32,@object          # @23
	.p2align	3, 0x0
.L__unnamed_32:
	.word	.L.src
	.word	45                              # 0x2d
	.word	14                              # 0xe
	.word	.L__unnamed_41
	.size	.L__unnamed_32, 16

	.type	.L__unnamed_44,@object          # @24
	.section	.rodata,"a",@progbits
	.p2align	4, 0x0
.L__unnamed_44:
	.half	65535                           # 0xffff
	.half	0                               # 0x0
	.asciz	"'int[five - 5 + 1]'"
	.size	.L__unnamed_44, 24

	.type	.L__unnamed_33,@object          # @25
	.data
	.p2align	4, 0x0
.L__unnamed_33:
	.word	.L.src
	.word	46                              # 0x2e
	.word	5                               # 0x5
	.word	.L__unnamed_44
	.word	.L__unnamed_41
	.size	.L__unnamed_33, 20

	.type	.L__unnamed_34,@object          # @26
	.p2align	3, 0x0
.L__unnamed_34:
	.word	.L.src
	.word	47                              # 0x2f
	.word	20                              # 0x14
	.word	.L__unnamed_41
	.size	.L__unnamed_34, 16

	.type	.L__unnamed_38,@object          # @27
	.p2align	3, 0x0
.L__unnamed_38:
	.word	.L.src
	.word	47                              # 0x2f
	.word	35                              # 0x23
	.word	.L__unnamed_41
	.size	.L__unnamed_38, 16

	.type	.L__unnamed_39,@object          # @28
	.p2align	3, 0x0
.L__unnamed_39:
	.word	.L.src
	.word	47                              # 0x2f
	.word	15                              # 0xf
	.word	.L__unnamed_41
	.size	.L__unnamed_39, 16

	.type	bytes,@object                   # @bytes
	.bss
	.globl	bytes
	.p2align	3, 0x0
bytes:
	.zero	16
	.size	bytes, 16

	.type	.L__unnamed_45,@object          # @29
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__unnamed_45:
	.half	0                               # 0x0
	.half	6                               # 0x6
	.asciz	"'_Bool'"
	.size	.L__unnamed_45, 12

	.type	.L__unnamed_5,@object           # @30
	.data
	.p2align	3, 0x0
.L__unnamed_5:
	.word	.L.src
	.word	49                              # 0x31
	.word	14                              # 0xe
	.word	.L__unnamed_45
	.size	.L__unnamed_5, 16

	.type	.L__unnamed_46,@object          # @31
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__unnamed_46:
	.half	1                               # 0x1
	.half	64                              # 0x40
	.asciz	"'double'"
	.zero	1
	.size	.L__unnamed_46, 14

	.type	.L__unnamed_36,@object          # @32
	.data
	.p2align	4, 0x0
.L__unnamed_36:
	.word	.L.src
	.word	50                              # 0x32
	.word	14                              # 0xe
	.word	.L__unnamed_46
	.word	.L__unnamed_41
	.size	.L__unnamed_36, 20

	.type	.L__unnamed_37,@object          # @33
	.p2align	4, 0x0
.L__unnamed_37:
	.word	.L.src
	.word	51                              # 0x33
	.word	14                              # 0xe
	.word	.L__unnamed_46
	.word	.L__unnamed_43
	.size	.L__unnamed_37, 20

	.type	.L__unnamed_35,@object          # @34
	.p2align	4, 0x0
.L__unnamed_35:
	.word	.L.src
	.word	52                              # 0x34
	.word	20                              # 0x14
	.word	.L.src
	.word	21                              # 0x15
	.word	16                              # 0x10
	.word	1                               # 0x1
	.size	.L__unnamed_35, 28

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	": runtime error: "
	.size	.L.str, 18

	.type	.L__unnamed_47,@object          # @35
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	3, 0x0
.L__unnamed_47:
	.half	65535                           # 0xffff
	.half	0                               # 0x0
	.asciz	"'char[256]'"
	.size	.L__unnamed_47, 16

	.type	.L__unnamed_7,@object           # @36
	.data
	.p2align	4, 0x0
.L__unnamed_7:
	.word	.L.src
	.word	61                              # 0x3d
	.word	13                              # 0xd
	.word	.L__unnamed_47
	.word	.L__unnamed_41
	.size	.L__unnamed_7, 20

	.type	.L__unnamed_6,@object           # @37
	.p2align	3, 0x0
.L__unnamed_6:
	.word	.L.src
	.word	61                              # 0x3d
	.word	13                              # 0xd
	.size	.L__unnamed_6, 12

	.type	.L__unnamed_8,@object           # @38
	.p2align	3, 0x0
.L__unnamed_8:
	.word	.L.src
	.word	67                              # 0x43
	.word	21                              # 0x15
	.size	.L__unnamed_8, 12

	.type	.L__unnamed_9,@object           # @39
	.p2align	3, 0x0
.L__unnamed_9:
	.word	.L.src
	.word	68                              # 0x44
	.word	58                              # 0x3a
	.word	.L__unnamed_41
	.size	.L__unnamed_9, 16

	.type	.L__unnamed_11,@object          # @40
	.p2align	4, 0x0
.L__unnamed_11:
	.word	.L.src
	.word	68                              # 0x44
	.word	46                              # 0x2e
	.word	.L__unnamed_47
	.word	.L__unnamed_41
	.size	.L__unnamed_11, 20

	.type	.L__unnamed_10,@object          # @41
	.p2align	3, 0x0
.L__unnamed_10:
	.word	.L.src
	.word	68                              # 0x44
	.word	46                              # 0x2e
	.size	.L__unnamed_10, 12

	.type	.L__unnamed_12,@object          # @42
	.p2align	3, 0x0
.L__unnamed_12:
	.word	.L.src
	.word	72                              # 0x48
	.word	28                              # 0x1c
	.word	.L__unnamed_41
	.size	.L__unnamed_12, 16

	.type	.L__unnamed_13,@object          # @43
	.p2align	4, 0x0
.L__unnamed_13:
	.word	.L.src
	.word	72                              # 0x48
	.word	17                              # 0x11
	.word	.L__unnamed_47
	.word	.L__unnamed_41
	.size	.L__unnamed_13, 20

	.type	.L__unnamed_14,@object          # @44
	.p2align	3, 0x0
.L__unnamed_14:
	.word	.L.src
	.word	72                              # 0x48
	.word	17                              # 0x11
	.size	.L__unnamed_14, 12

	.type	.L__unnamed_15,@object          # @45
	.p2align	3, 0x0
.L__unnamed_15:
	.word	.L.src
	.word	74                              # 0x4a
	.word	26                              # 0x1a
	.size	.L__unnamed_15, 12

	.type	.L__unnamed_16,@object          # @46
	.p2align	3, 0x0
.L__unnamed_16:
	.word	.L.src
	.word	74                              # 0x4a
	.word	40                              # 0x28
	.word	.L__unnamed_41
	.size	.L__unnamed_16, 16

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym takes
	.addrsig_sym gives
	.addrsig_sym beyond
	.addrsig_sym main
	.addrsig_sym most
	.addrsig_sym least
	.addrsig_sym forty
	.addrsig_sym minus
	.addrsig_sym five
	.addrsig_sym lowest
	.addrsig_sym wide
	.addrsig_sym huge
	.addrsig_sym odd
	.addrsig_sym numbers
	.addrsig_sym result
	.addrsig_sym zero

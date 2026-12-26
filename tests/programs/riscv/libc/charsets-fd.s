# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"charsets.cpp"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception0
# %bb.0:
	addi	sp, sp, -672
	.cfi_def_cfa_offset 672
	sw	ra, 668(sp)                     # 4-byte Folded Spill
	sw	s0, 664(sp)                     # 4-byte Folded Spill
	sw	s1, 660(sp)                     # 4-byte Folded Spill
	sw	s2, 656(sp)                     # 4-byte Folded Spill
	sw	s3, 652(sp)                     # 4-byte Folded Spill
	sw	s4, 648(sp)                     # 4-byte Folded Spill
	sw	s5, 644(sp)                     # 4-byte Folded Spill
	sw	s6, 640(sp)                     # 4-byte Folded Spill
	sw	s7, 636(sp)                     # 4-byte Folded Spill
	sw	s8, 632(sp)                     # 4-byte Folded Spill
	sw	s9, 628(sp)                     # 4-byte Folded Spill
	sw	s10, 624(sp)                    # 4-byte Folded Spill
	sw	s11, 620(sp)                    # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	.cfi_offset s8, -40
	.cfi_offset s9, -44
	.cfi_offset s10, -48
	.cfi_offset s11, -52
	li	a1, 0
	addi	s10, sp, 552
	addi	s3, sp, 576
	addi	s4, sp, 528
	addi	s6, sp, 480
	addi	s11, sp, 600
	lui	a0, %hi(.L__const.main.all)
	addi	a0, a0, %lo(.L__const.main.all)
	sw	a0, 4(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(.L__const.main.texts)
	addi	a0, a0, %lo(.L__const.main.texts)
	sw	a0, 0(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(.L.str.13)
	addi	s7, a0, %lo(.L.str.13)
	lui	a0, %hi(.L.str.40)
	addi	s8, a0, %lo(.L.str.40)
	li	s5, 16
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	sw	a0, 20(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	sw	a0, 16(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.27)
	addi	a0, a0, %lo(.L.str.27)
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.39)
	addi	a0, a0, %lo(.L.str.39)
	sw	a0, 12(sp)                      # 4-byte Folded Spill
	j	.LBB0_2
.LBB0_1:                                #   in Loop: Header=BB0_2 Depth=1
	lw	a1, 8(sp)                       # 4-byte Folded Reload
	addi	a1, a1, 4
	li	a0, 124
	beq	a1, a0, .LBB0_50
.LBB0_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_4 Depth 2
	sw	a1, 8(sp)                       # 4-byte Folded Spill
	lw	a0, 4(sp)                       # 4-byte Folded Reload
	add	a0, a0, a1
	lw	a0, 0(a0)
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	li	s0, 32
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	j	.LBB0_4
.LBB0_3:                                #   in Loop: Header=BB0_4 Depth=2
	addi	s0, s0, -4
	addi	s2, s2, 4
	beqz	s0, .LBB0_1
.LBB0_4:                                #   Parent Loop BB0_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sw	s0, 32(sp)                      # 4-byte Folded Spill
	lw	s9, 0(s2)
	lw	a0, 36(sp)                      # 4-byte Folded Reload
	mv	a1, s7
	call	strcmp
	mv	s0, s8
	beqz	a0, .LBB0_8
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=2
	lw	a0, 36(sp)                      # 4-byte Folded Reload
	lw	a1, 24(sp)                      # 4-byte Folded Reload
	call	strcmp
	beqz	a0, .LBB0_7
# %bb.6:                                #   in Loop: Header=BB0_4 Depth=2
	lw	s0, 12(sp)                      # 4-byte Folded Reload
	j	.LBB0_8
.LBB0_7:                                #   in Loop: Header=BB0_4 Depth=2
	lui	a0, %hi(.L.str.40)
	addi	s0, a0, %lo(.L.str.40)
.LBB0_8:                                #   in Loop: Header=BB0_4 Depth=2
	sw	s10, 544(sp)
	mv	a0, s0
	call	strlen
	mv	s1, a0
	sw	a0, 616(sp)
	mv	a0, s10
	bltu	s1, s5, .LBB0_11
# %bb.9:                                #   in Loop: Header=BB0_4 Depth=2
.Ltmp0:
	addi	a0, sp, 544
	addi	a1, sp, 616
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj
.Ltmp1:
# %bb.10:                               #   in Loop: Header=BB0_4 Depth=2
	lw	a1, 616(sp)
	sw	a0, 544(sp)
	sw	a1, 552(sp)
.LBB0_11:                               #   in Loop: Header=BB0_4 Depth=2
	beqz	s1, .LBB0_15
# %bb.12:                               #   in Loop: Header=BB0_4 Depth=2
	li	a1, 1
	bne	s1, a1, .LBB0_14
# %bb.13:                               #   in Loop: Header=BB0_4 Depth=2
	lbu	a1, 0(s0)
	sb	a1, 0(a0)
	j	.LBB0_15
.LBB0_14:                               #   in Loop: Header=BB0_4 Depth=2
	mv	a1, s0
	mv	a2, s1
	call	memcpy
.LBB0_15:                               #   in Loop: Header=BB0_4 Depth=2
	lw	a0, 616(sp)
	lw	a1, 544(sp)
	sw	a0, 548(sp)
	add	a0, a0, a1
	sb	zero, 0(a0)
	lw	s0, 36(sp)                      # 4-byte Folded Reload
	mv	a0, s0
	call	strlen
	mv	a4, a0
.Ltmp3:
	addi	a0, sp, 544
	li	a1, 0
	li	a2, 0
	mv	a3, s0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp4:
# %bb.16:                               #   in Loop: Header=BB0_4 Depth=2
	sw	s3, 568(sp)
	lw	a1, 0(a0)
	addi	s0, a0, 8
	beq	a1, s0, .LBB0_18
# %bb.17:                               #   in Loop: Header=BB0_4 Depth=2
	lw	a2, 8(a0)
	sw	a2, 576(sp)
	lw	s1, 4(a0)
	sw	a1, 568(sp)
	j	.LBB0_19
.LBB0_18:                               #   in Loop: Header=BB0_4 Depth=2
	lw	s1, 4(a0)
	addi	a2, s1, 1
	mv	s5, s8
	mv	s8, s4
	mv	s4, s11
	mv	s11, a0
	mv	a0, s3
	call	memcpy
	mv	a0, s11
	mv	s11, s4
	mv	s4, s8
	mv	s8, s5
	li	s5, 16
.LBB0_19:                               #   in Loop: Header=BB0_4 Depth=2
	sw	s1, 572(sp)
	sw	s0, 0(a0)
	lw	s0, 568(sp)
	sw	zero, 4(a0)
	sb	zero, 8(a0)
	sw	s4, 520(sp)
	beqz	s9, .LBB0_98
# %bb.20:                               #   in Loop: Header=BB0_4 Depth=2
	mv	a0, s9
	call	strlen
	mv	s1, a0
	sw	a0, 616(sp)
	mv	a0, s4
	bltu	s1, s5, .LBB0_23
# %bb.21:                               #   in Loop: Header=BB0_4 Depth=2
.Ltmp6:
	addi	a0, sp, 520
	addi	a1, sp, 616
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj
.Ltmp7:
# %bb.22:                               #   in Loop: Header=BB0_4 Depth=2
	lw	a1, 616(sp)
	sw	a0, 520(sp)
	sw	a1, 528(sp)
.LBB0_23:                               #   in Loop: Header=BB0_4 Depth=2
	beqz	s1, .LBB0_27
# %bb.24:                               #   in Loop: Header=BB0_4 Depth=2
	li	a1, 1
	bne	s1, a1, .LBB0_26
# %bb.25:                               #   in Loop: Header=BB0_4 Depth=2
	lbu	a1, 0(s9)
	sb	a1, 0(a0)
	j	.LBB0_27
.LBB0_26:                               #   in Loop: Header=BB0_4 Depth=2
	mv	a1, s9
	mv	a2, s1
	call	memcpy
.LBB0_27:                               #   in Loop: Header=BB0_4 Depth=2
	lw	a0, 616(sp)
	lw	a1, 520(sp)
	sw	a0, 524(sp)
	add	a0, a0, a1
	sb	zero, 0(a0)
.Ltmp9:
	addi	a0, sp, 592
	addi	a3, sp, 520
	li	a4, 200
	mv	a1, s0
	lw	a2, 28(sp)                      # 4-byte Folded Reload
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp10:
# %bb.28:                               #   in Loop: Header=BB0_4 Depth=2
	lw	a0, 520(sp)
	beq	a0, s4, .LBB0_30
# %bb.29:                               #   in Loop: Header=BB0_4 Depth=2
	call	_ZdlPv
.LBB0_30:                               #   in Loop: Header=BB0_4 Depth=2
	lw	a0, 568(sp)
	beq	a0, s3, .LBB0_32
# %bb.31:                               #   in Loop: Header=BB0_4 Depth=2
	call	_ZdlPv
.LBB0_32:                               #   in Loop: Header=BB0_4 Depth=2
	lw	a0, 544(sp)
	beq	a0, s10, .LBB0_34
# %bb.33:                               #   in Loop: Header=BB0_4 Depth=2
	call	_ZdlPv
.LBB0_34:                               #   in Loop: Header=BB0_4 Depth=2
	lw	s0, 596(sp)
	beqz	s0, .LBB0_48
# %bb.35:                               #   in Loop: Header=BB0_4 Depth=2
	li	a2, 5
	lw	a0, 36(sp)                      # 4-byte Folded Reload
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	call	strncmp
	beqz	a0, .LBB0_48
# %bb.36:                               #   in Loop: Header=BB0_4 Depth=2
	li	a2, 11
	lw	a0, 36(sp)                      # 4-byte Folded Reload
	lw	a1, 16(sp)                      # 4-byte Folded Reload
	call	strncmp
	beqz	a0, .LBB0_48
# %bb.37:                               #   in Loop: Header=BB0_4 Depth=2
	lw	s1, 592(sp)
	sw	s6, 472(sp)
	sw	s0, 568(sp)
	bltu	s0, s5, .LBB0_40
# %bb.38:                               #   in Loop: Header=BB0_4 Depth=2
.Ltmp12:
	addi	a0, sp, 472
	addi	a1, sp, 568
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj
.Ltmp13:
# %bb.39:                               #   in Loop: Header=BB0_4 Depth=2
	lw	a1, 568(sp)
	sw	a0, 472(sp)
	sw	a1, 480(sp)
	j	.LBB0_42
.LBB0_40:                               #   in Loop: Header=BB0_4 Depth=2
	mv	a0, s6
	li	a1, 1
	bne	s0, a1, .LBB0_42
# %bb.41:                               #   in Loop: Header=BB0_4 Depth=2
	lbu	a0, 0(s1)
	sb	a0, 480(sp)
	j	.LBB0_43
.LBB0_42:                               #   in Loop: Header=BB0_4 Depth=2
	mv	a1, s1
	mv	a2, s0
	call	memcpy
.LBB0_43:                               #   in Loop: Header=BB0_4 Depth=2
	lw	a0, 568(sp)
	lw	a1, 472(sp)
	sw	a0, 476(sp)
	add	a0, a0, a1
	sb	zero, 0(a0)
.Ltmp15:
	addi	a0, sp, 496
	addi	a3, sp, 472
	li	a4, 7
	lw	a1, 28(sp)                      # 4-byte Folded Reload
	lw	a2, 36(sp)                      # 4-byte Folded Reload
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp16:
# %bb.44:                               #   in Loop: Header=BB0_4 Depth=2
	lw	a0, 496(sp)
	addi	a1, sp, 504
	beq	a0, a1, .LBB0_46
# %bb.45:                               #   in Loop: Header=BB0_4 Depth=2
	call	_ZdlPv
.LBB0_46:                               #   in Loop: Header=BB0_4 Depth=2
	lw	a0, 472(sp)
	beq	a0, s6, .LBB0_48
# %bb.47:                               #   in Loop: Header=BB0_4 Depth=2
	call	_ZdlPv
.LBB0_48:                               #   in Loop: Header=BB0_4 Depth=2
	lw	a0, 592(sp)
	lw	s0, 32(sp)                      # 4-byte Folded Reload
	beq	a0, s11, .LBB0_3
# %bb.49:                               #   in Loop: Header=BB0_4 Depth=2
	call	_ZdlPv
	j	.LBB0_3
.LBB0_50:
	addi	s0, sp, 432
	sw	s0, 424(sp)
	li	a0, 130
	sh	a0, 432(sp)
	li	a0, 1
	sw	a0, 428(sp)
.Ltmp18:
	lui	a0, %hi(.L.str.41)
	addi	a1, a0, %lo(.L.str.41)
	lui	a0, %hi(.L.str)
	addi	a2, a0, %lo(.L.str)
	addi	a0, sp, 448
	addi	a3, sp, 424
	li	a4, 200
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp19:
# %bb.51:
	lw	a0, 448(sp)
	addi	a1, sp, 456
	beq	a0, a1, .LBB0_53
# %bb.52:
	call	_ZdlPv
.LBB0_53:
	lw	a0, 424(sp)
	beq	a0, s0, .LBB0_55
# %bb.54:
	call	_ZdlPv
.LBB0_55:
	addi	s0, sp, 384
	sw	s0, 376(sp)
	lui	a0, 1584
	addi	a0, a0, -159
	sw	a0, 384(sp)
	li	a0, 3
	sw	a0, 380(sp)
.Ltmp21:
	lui	a0, %hi(.L.str.41)
	addi	a1, a0, %lo(.L.str.41)
	lui	a0, %hi(.L.str)
	addi	a2, a0, %lo(.L.str)
	addi	a0, sp, 400
	addi	a3, sp, 376
	li	a4, 200
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp22:
# %bb.56:
	lw	a0, 400(sp)
	addi	a1, sp, 408
	beq	a0, a1, .LBB0_58
# %bb.57:
	call	_ZdlPv
.LBB0_58:
	lw	a0, 376(sp)
	beq	a0, s0, .LBB0_60
# %bb.59:
	call	_ZdlPv
.LBB0_60:
	addi	s0, sp, 336
	sw	s0, 328(sp)
	lui	a0, 401930
	addi	a0, a0, 1121
	sw	a0, 336(sp)
	lui	a0, 10
	addi	a0, a0, 676
	sh	a0, 340(sp)
	li	a0, 6
	sw	a0, 332(sp)
	sb	zero, 342(sp)
.Ltmp24:
	lui	a0, %hi(.L.str.46)
	addi	a1, a0, %lo(.L.str.46)
	lui	a0, %hi(.L.str.2)
	addi	a2, a0, %lo(.L.str.2)
	addi	a0, sp, 352
	addi	a3, sp, 328
	li	a4, 200
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp25:
# %bb.61:
	lw	a0, 352(sp)
	addi	a1, sp, 360
	beq	a0, a1, .LBB0_63
# %bb.62:
	call	_ZdlPv
.LBB0_63:
	lw	a0, 328(sp)
	beq	a0, s0, .LBB0_65
# %bb.64:
	call	_ZdlPv
.LBB0_65:
	addi	s0, sp, 288
	sw	s0, 280(sp)
	lui	a0, 212388
	addi	a0, a0, -1644
	sw	a0, 292(sp)
	lui	a0, 198675
	addi	a0, a0, 129
	sw	a0, 288(sp)
	li	a0, 8
	sw	a0, 284(sp)
	sb	zero, 296(sp)
.Ltmp27:
	lui	a0, %hi(.L.str.41)
	addi	a1, a0, %lo(.L.str.41)
	lui	a0, %hi(.L.str.16)
	addi	a2, a0, %lo(.L.str.16)
	addi	a0, sp, 304
	addi	a3, sp, 280
	li	a4, 200
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp28:
# %bb.66:
	lw	a0, 304(sp)
	addi	a1, sp, 312
	beq	a0, a1, .LBB0_68
# %bb.67:
	call	_ZdlPv
.LBB0_68:
	lw	a0, 280(sp)
	beq	a0, s0, .LBB0_70
# %bb.69:
	call	_ZdlPv
.LBB0_70:
	addi	s0, sp, 240
	sw	s0, 232(sp)
	lui	a0, 2649
	addi	a0, a0, 2022
	sw	a0, 240(sp)
	li	a0, 3
	sw	a0, 236(sp)
.Ltmp30:
	lui	a0, %hi(.L.str.49)
	addi	a1, a0, %lo(.L.str.49)
	lui	a0, %hi(.L.str.41)
	addi	a2, a0, %lo(.L.str.41)
	addi	a0, sp, 256
	addi	a3, sp, 232
	li	a4, 200
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp31:
# %bb.71:
	lw	a0, 256(sp)
	addi	a1, sp, 264
	beq	a0, a1, .LBB0_73
# %bb.72:
	call	_ZdlPv
.LBB0_73:
	lw	a0, 232(sp)
	beq	a0, s0, .LBB0_75
# %bb.74:
	call	_ZdlPv
.LBB0_75:
	addi	s0, sp, 192
	sw	s0, 184(sp)
	sw	zero, 188(sp)
	sb	zero, 192(sp)
.Ltmp33:
	lui	a0, %hi(.L.str.51)
	addi	a1, a0, %lo(.L.str.51)
	lui	a0, %hi(.L.str.41)
	addi	a2, a0, %lo(.L.str.41)
	addi	a0, sp, 208
	addi	a3, sp, 184
	li	a4, 200
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp34:
# %bb.76:
	lw	a0, 208(sp)
	addi	a1, sp, 216
	beq	a0, a1, .LBB0_78
# %bb.77:
	call	_ZdlPv
.LBB0_78:
	lw	a0, 184(sp)
	beq	a0, s0, .LBB0_80
# %bb.79:
	call	_ZdlPv
.LBB0_80:
	addi	s3, sp, 144
	addi	s5, sp, 96
	addi	s10, sp, 48
	lui	a0, %hi(.Lconstinit)
	addi	s11, a0, %lo(.Lconstinit)
	li	s2, 24
	lui	a0, %hi(.L.str.58)
	addi	a0, a0, %lo(.L.str.58)
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.60)
	addi	a0, a0, %lo(.L.str.60)
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.59)
	addi	a0, a0, %lo(.L.str.59)
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.41)
	addi	s4, a0, %lo(.L.str.41)
	lui	a0, %hi(.L.str.62)
	addi	s6, a0, %lo(.L.str.62)
	lui	a0, %hi(.L.str.61)
	addi	s7, a0, %lo(.L.str.61)
	lui	a0, %hi(.L.str.64)
	addi	s8, a0, %lo(.L.str.64)
	lui	a0, %hi(.L.str.63)
	addi	s9, a0, %lo(.L.str.63)
	j	.LBB0_82
.LBB0_81:                               #   in Loop: Header=BB0_82 Depth=1
	addi	s2, s2, -4
	addi	s11, s11, 4
	beqz	s2, .LBB0_97
.LBB0_82:                               # =>This Inner Loop Header: Depth=1
	lw	s1, 0(s11)
	li	a0, 6
	mv	a1, s1
	call	setlocale
	snez	a2, a0
	lw	a0, 36(sp)                      # 4-byte Folded Reload
	mv	a1, s1
	call	printf
	mv	s0, s3
	sw	s3, 136(sp)
	li	a0, 53
	sw	a0, 592(sp)
	addi	a0, sp, 136
	addi	a1, sp, 592
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj
	lw	s3, 592(sp)
	mv	s1, a0
	sw	a0, 136(sp)
	sw	s3, 144(sp)
	li	a2, 53
	lw	a1, 32(sp)                      # 4-byte Folded Reload
	call	memcpy
	sw	s3, 140(sp)
	add	s1, s1, s3
	sb	zero, 0(s1)
.Ltmp36:
	addi	a0, sp, 160
	addi	a3, sp, 136
	li	a4, 200
	lw	a1, 28(sp)                      # 4-byte Folded Reload
	mv	a2, s4
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp37:
# %bb.83:                               #   in Loop: Header=BB0_82 Depth=1
	lw	a0, 160(sp)
	addi	a1, sp, 168
	beq	a0, a1, .LBB0_85
# %bb.84:                               #   in Loop: Header=BB0_82 Depth=1
	call	_ZdlPv
.LBB0_85:                               #   in Loop: Header=BB0_82 Depth=1
	lw	a0, 136(sp)
	mv	s3, s0
	beq	a0, s0, .LBB0_87
# %bb.86:                               #   in Loop: Header=BB0_82 Depth=1
	call	_ZdlPv
.LBB0_87:                               #   in Loop: Header=BB0_82 Depth=1
	sw	s5, 88(sp)
	li	a2, 11
	mv	a0, s5
	mv	a1, s6
	call	memcpy
	li	a0, 11
	sw	a0, 92(sp)
	sb	zero, 107(sp)
.Ltmp39:
	addi	a0, sp, 112
	addi	a3, sp, 88
	li	a4, 200
	mv	a1, s7
	mv	a2, s4
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp40:
# %bb.88:                               #   in Loop: Header=BB0_82 Depth=1
	lw	a0, 112(sp)
	addi	a1, sp, 120
	beq	a0, a1, .LBB0_90
# %bb.89:                               #   in Loop: Header=BB0_82 Depth=1
	call	_ZdlPv
.LBB0_90:                               #   in Loop: Header=BB0_82 Depth=1
	lw	a0, 88(sp)
	beq	a0, s5, .LBB0_92
# %bb.91:                               #   in Loop: Header=BB0_82 Depth=1
	call	_ZdlPv
.LBB0_92:                               #   in Loop: Header=BB0_82 Depth=1
	sw	s10, 40(sp)
	li	a2, 14
	mv	a0, s10
	mv	a1, s8
	call	memcpy
	li	a0, 14
	sw	a0, 44(sp)
	sb	zero, 62(sp)
.Ltmp42:
	addi	a0, sp, 64
	addi	a3, sp, 40
	li	a4, 200
	mv	a1, s9
	mv	a2, s4
	call	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp43:
# %bb.93:                               #   in Loop: Header=BB0_82 Depth=1
	lw	a0, 64(sp)
	addi	a1, sp, 72
	beq	a0, a1, .LBB0_95
# %bb.94:                               #   in Loop: Header=BB0_82 Depth=1
	call	_ZdlPv
.LBB0_95:                               #   in Loop: Header=BB0_82 Depth=1
	lw	a0, 40(sp)
	beq	a0, s10, .LBB0_81
# %bb.96:                               #   in Loop: Header=BB0_82 Depth=1
	call	_ZdlPv
	j	.LBB0_81
.LBB0_97:
	li	a0, 0
	lw	ra, 668(sp)                     # 4-byte Folded Reload
	lw	s0, 664(sp)                     # 4-byte Folded Reload
	lw	s1, 660(sp)                     # 4-byte Folded Reload
	lw	s2, 656(sp)                     # 4-byte Folded Reload
	lw	s3, 652(sp)                     # 4-byte Folded Reload
	lw	s4, 648(sp)                     # 4-byte Folded Reload
	lw	s5, 644(sp)                     # 4-byte Folded Reload
	lw	s6, 640(sp)                     # 4-byte Folded Reload
	lw	s7, 636(sp)                     # 4-byte Folded Reload
	lw	s8, 632(sp)                     # 4-byte Folded Reload
	lw	s9, 628(sp)                     # 4-byte Folded Reload
	lw	s10, 624(sp)                    # 4-byte Folded Reload
	lw	s11, 620(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 672
	ret
.LBB0_98:
.Ltmp45:
	lui	a0, %hi(.L.str.70)
	addi	a0, a0, %lo(.L.str.70)
	call	_ZSt19__throw_logic_errorPKc
.Ltmp46:
# %bb.99:
.LBB0_100:
.Ltmp35:
	lw	a1, 184(sp)
	j	.LBB0_107
.LBB0_101:
.Ltmp32:
	lw	a1, 232(sp)
	j	.LBB0_107
.LBB0_102:
.Ltmp29:
	lw	a1, 280(sp)
	j	.LBB0_107
.LBB0_103:
.Ltmp26:
	lw	a1, 328(sp)
	j	.LBB0_107
.LBB0_104:
.Ltmp23:
	lw	a1, 376(sp)
	j	.LBB0_107
.LBB0_105:
.Ltmp20:
	lw	a1, 424(sp)
	j	.LBB0_107
.LBB0_106:
.Ltmp38:
	lw	a1, 136(sp)
.LBB0_107:
	mv	s2, a0
	bne	a1, s0, .LBB0_110
	j	.LBB0_125
.LBB0_108:
.Ltmp41:
	lw	a1, 88(sp)
	mv	s2, a0
	bne	a1, s5, .LBB0_110
	j	.LBB0_125
.LBB0_109:
.Ltmp44:
	lw	a1, 40(sp)
	mv	s2, a0
	beq	a1, s10, .LBB0_125
.LBB0_110:
	mv	a0, a1
	j	.LBB0_124
.LBB0_111:
.Ltmp14:
	mv	s2, a0
	j	.LBB0_114
.LBB0_112:
.Ltmp17:
	lw	a1, 472(sp)
	mv	s2, a0
	beq	a1, s6, .LBB0_114
# %bb.113:
	mv	a0, a1
	call	_ZdlPv
.LBB0_114:
	lw	a0, 592(sp)
	bne	a0, s11, .LBB0_124
	j	.LBB0_125
.LBB0_115:
.Ltmp8:
	mv	s2, a0
	j	.LBB0_121
.LBB0_116:
.Ltmp2:
	call	_Unwind_Resume
.LBB0_117:
.Ltmp47:
	mv	s2, a0
	j	.LBB0_121
.LBB0_118:
.Ltmp5:
	mv	s2, a0
	j	.LBB0_123
.LBB0_119:
.Ltmp11:
	lw	a1, 520(sp)
	mv	s2, a0
	beq	a1, s4, .LBB0_121
# %bb.120:
	mv	a0, a1
	call	_ZdlPv
.LBB0_121:
	lw	a0, 568(sp)
	beq	a0, s3, .LBB0_123
# %bb.122:
	call	_ZdlPv
.LBB0_123:
	lw	a0, 544(sp)
	beq	a0, s10, .LBB0_125
.LBB0_124:
	call	_ZdlPv
.LBB0_125:
	mv	a0, s2
	call	_Unwind_Resume
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table0:
.Lexception0:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.word	.Ltmp0-.Lfunc_begin0            # >> Call Site 1 <<
	.word	.Ltmp1-.Ltmp0                   #   Call between .Ltmp0 and .Ltmp1
	.word	.Ltmp2-.Lfunc_begin0            #     jumps to .Ltmp2
	.byte	0                               #   On action: cleanup
	.word	.Ltmp1-.Lfunc_begin0            # >> Call Site 2 <<
	.word	.Ltmp3-.Ltmp1                   #   Call between .Ltmp1 and .Ltmp3
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp3-.Lfunc_begin0            # >> Call Site 3 <<
	.word	.Ltmp4-.Ltmp3                   #   Call between .Ltmp3 and .Ltmp4
	.word	.Ltmp5-.Lfunc_begin0            #     jumps to .Ltmp5
	.byte	0                               #   On action: cleanup
	.word	.Ltmp4-.Lfunc_begin0            # >> Call Site 4 <<
	.word	.Ltmp6-.Ltmp4                   #   Call between .Ltmp4 and .Ltmp6
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp6-.Lfunc_begin0            # >> Call Site 5 <<
	.word	.Ltmp7-.Ltmp6                   #   Call between .Ltmp6 and .Ltmp7
	.word	.Ltmp8-.Lfunc_begin0            #     jumps to .Ltmp8
	.byte	0                               #   On action: cleanup
	.word	.Ltmp7-.Lfunc_begin0            # >> Call Site 6 <<
	.word	.Ltmp9-.Ltmp7                   #   Call between .Ltmp7 and .Ltmp9
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp9-.Lfunc_begin0            # >> Call Site 7 <<
	.word	.Ltmp10-.Ltmp9                  #   Call between .Ltmp9 and .Ltmp10
	.word	.Ltmp11-.Lfunc_begin0           #     jumps to .Ltmp11
	.byte	0                               #   On action: cleanup
	.word	.Ltmp12-.Lfunc_begin0           # >> Call Site 8 <<
	.word	.Ltmp13-.Ltmp12                 #   Call between .Ltmp12 and .Ltmp13
	.word	.Ltmp14-.Lfunc_begin0           #     jumps to .Ltmp14
	.byte	0                               #   On action: cleanup
	.word	.Ltmp13-.Lfunc_begin0           # >> Call Site 9 <<
	.word	.Ltmp15-.Ltmp13                 #   Call between .Ltmp13 and .Ltmp15
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp15-.Lfunc_begin0           # >> Call Site 10 <<
	.word	.Ltmp16-.Ltmp15                 #   Call between .Ltmp15 and .Ltmp16
	.word	.Ltmp17-.Lfunc_begin0           #     jumps to .Ltmp17
	.byte	0                               #   On action: cleanup
	.word	.Ltmp18-.Lfunc_begin0           # >> Call Site 11 <<
	.word	.Ltmp19-.Ltmp18                 #   Call between .Ltmp18 and .Ltmp19
	.word	.Ltmp20-.Lfunc_begin0           #     jumps to .Ltmp20
	.byte	0                               #   On action: cleanup
	.word	.Ltmp21-.Lfunc_begin0           # >> Call Site 12 <<
	.word	.Ltmp22-.Ltmp21                 #   Call between .Ltmp21 and .Ltmp22
	.word	.Ltmp23-.Lfunc_begin0           #     jumps to .Ltmp23
	.byte	0                               #   On action: cleanup
	.word	.Ltmp24-.Lfunc_begin0           # >> Call Site 13 <<
	.word	.Ltmp25-.Ltmp24                 #   Call between .Ltmp24 and .Ltmp25
	.word	.Ltmp26-.Lfunc_begin0           #     jumps to .Ltmp26
	.byte	0                               #   On action: cleanup
	.word	.Ltmp27-.Lfunc_begin0           # >> Call Site 14 <<
	.word	.Ltmp28-.Ltmp27                 #   Call between .Ltmp27 and .Ltmp28
	.word	.Ltmp29-.Lfunc_begin0           #     jumps to .Ltmp29
	.byte	0                               #   On action: cleanup
	.word	.Ltmp30-.Lfunc_begin0           # >> Call Site 15 <<
	.word	.Ltmp31-.Ltmp30                 #   Call between .Ltmp30 and .Ltmp31
	.word	.Ltmp32-.Lfunc_begin0           #     jumps to .Ltmp32
	.byte	0                               #   On action: cleanup
	.word	.Ltmp33-.Lfunc_begin0           # >> Call Site 16 <<
	.word	.Ltmp34-.Ltmp33                 #   Call between .Ltmp33 and .Ltmp34
	.word	.Ltmp35-.Lfunc_begin0           #     jumps to .Ltmp35
	.byte	0                               #   On action: cleanup
	.word	.Ltmp34-.Lfunc_begin0           # >> Call Site 17 <<
	.word	.Ltmp36-.Ltmp34                 #   Call between .Ltmp34 and .Ltmp36
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp36-.Lfunc_begin0           # >> Call Site 18 <<
	.word	.Ltmp37-.Ltmp36                 #   Call between .Ltmp36 and .Ltmp37
	.word	.Ltmp38-.Lfunc_begin0           #     jumps to .Ltmp38
	.byte	0                               #   On action: cleanup
	.word	.Ltmp37-.Lfunc_begin0           # >> Call Site 19 <<
	.word	.Ltmp39-.Ltmp37                 #   Call between .Ltmp37 and .Ltmp39
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp39-.Lfunc_begin0           # >> Call Site 20 <<
	.word	.Ltmp40-.Ltmp39                 #   Call between .Ltmp39 and .Ltmp40
	.word	.Ltmp41-.Lfunc_begin0           #     jumps to .Ltmp41
	.byte	0                               #   On action: cleanup
	.word	.Ltmp40-.Lfunc_begin0           # >> Call Site 21 <<
	.word	.Ltmp42-.Ltmp40                 #   Call between .Ltmp40 and .Ltmp42
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp42-.Lfunc_begin0           # >> Call Site 22 <<
	.word	.Ltmp43-.Ltmp42                 #   Call between .Ltmp42 and .Ltmp43
	.word	.Ltmp44-.Lfunc_begin0           #     jumps to .Ltmp44
	.byte	0                               #   On action: cleanup
	.word	.Ltmp45-.Lfunc_begin0           # >> Call Site 23 <<
	.word	.Ltmp46-.Ltmp45                 #   Call between .Ltmp45 and .Ltmp46
	.word	.Ltmp47-.Lfunc_begin0           #     jumps to .Ltmp47
	.byte	0                               #   On action: cleanup
	.word	.Ltmp46-.Lfunc_begin0           # >> Call Site 24 <<
	.word	.Lfunc_end0-.Ltmp46             #   Call between .Ltmp46 and .Lfunc_end0
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
	.type	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj,@function
_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj: # @_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception1
# %bb.0:
	addi	sp, sp, -336
	.cfi_def_cfa_offset 336
	sw	ra, 332(sp)                     # 4-byte Folded Spill
	sw	s0, 328(sp)                     # 4-byte Folded Spill
	sw	s1, 324(sp)                     # 4-byte Folded Spill
	sw	s2, 320(sp)                     # 4-byte Folded Spill
	sw	s3, 316(sp)                     # 4-byte Folded Spill
	sw	s4, 312(sp)                     # 4-byte Folded Spill
	sw	s5, 308(sp)                     # 4-byte Folded Spill
	sw	s6, 304(sp)                     # 4-byte Folded Spill
	sw	s7, 300(sp)                     # 4-byte Folded Spill
	sw	s8, 296(sp)                     # 4-byte Folded Spill
	sw	s9, 292(sp)                     # 4-byte Folded Spill
	sw	s10, 288(sp)                    # 4-byte Folded Spill
	sw	s11, 284(sp)                    # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	.cfi_offset s8, -40
	.cfi_offset s9, -44
	.cfi_offset s10, -48
	.cfi_offset s11, -52
	mv	s6, a4
	mv	s2, a3
	mv	s3, a2
	mv	s0, a1
	mv	s5, a0
	mv	a0, a1
	mv	a1, a2
	call	iconv_open
	li	s1, -1
	beq	a0, s1, .LBB1_18
# %bb.1:
	mv	s4, a0
	sw	s0, 4(sp)                       # 4-byte Folded Spill
	sw	s3, 8(sp)                       # 4-byte Folded Spill
	lui	s9, 262144
	addi	s9, s9, -1
	addi	a0, s5, 8
	sw	a0, 0(sp)                       # 4-byte Folded Spill
	sw	a0, 0(s5)
	lw	a0, 0(s2)
	lw	a1, 4(s2)
	sw	zero, 4(s5)
	sb	zero, 8(s5)
	sw	a0, 280(sp)
	sw	a1, 276(sp)
	call	__errno_location
	mv	s0, a0
	li	a0, 0
	addi	s11, sp, 20
	li	s8, 7
	li	s2, 49
.LBB1_2:                                # =>This Inner Loop Header: Depth=1
	mv	s3, a0
	sw	s11, 16(sp)
	sw	s6, 12(sp)
	sw	zero, 0(s0)
.Ltmp48:
	addi	a1, sp, 280
	addi	a2, sp, 276
	addi	a3, sp, 16
	addi	a4, sp, 12
	mv	a0, s4
	call	iconv
.Ltmp49:
# %bb.3:                                #   in Loop: Header=BB1_2 Depth=1
	mv	s10, a0
	beq	a0, s1, .LBB1_5
# %bb.4:                                #   in Loop: Header=BB1_2 Depth=1
	li	s7, 0
	j	.LBB1_6
.LBB1_5:                                #   in Loop: Header=BB1_2 Depth=1
	lw	s7, 0(s0)
.LBB1_6:                                #   in Loop: Header=BB1_2 Depth=1
	lw	a0, 16(sp)
	lw	a1, 4(s5)
	sub	a2, a0, s11
	sub	a0, s9, a1
	bltu	a0, a2, .LBB1_20
# %bb.7:                                #   in Loop: Header=BB1_2 Depth=1
.Ltmp50:
	addi	a1, sp, 20
	mv	a0, s5
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj
.Ltmp51:
# %bb.8:                                #   in Loop: Header=BB1_2 Depth=1
	bne	s7, s8, .LBB1_10
# %bb.9:                                #   in Loop: Header=BB1_2 Depth=1
	addi	a0, s3, 1
	bltu	s3, s2, .LBB1_2
.LBB1_10:
	addi	s0, sp, 20
	sw	s0, 16(sp)
	li	a0, 256
	sw	a0, 12(sp)
.Ltmp53:
	addi	a3, sp, 16
	addi	a4, sp, 12
	mv	a0, s4
	li	a1, 0
	li	a2, 0
	call	iconv
.Ltmp54:
# %bb.11:
	lw	a2, 16(sp)
	lw	a0, 4(s5)
	sub	a2, a2, s0
	sub	a0, s9, a0
	bltu	a0, a2, .LBB1_22
# %bb.12:
.Ltmp55:
	addi	a1, sp, 20
	mv	a0, s5
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj
.Ltmp56:
# %bb.13:
.Ltmp57:
	mv	a0, s4
	call	iconv_close
.Ltmp58:
# %bb.14:
	lui	a0, %hi(.L.str.66)
	addi	a0, a0, %lo(.L.str.66)
	lw	a1, 4(sp)                       # 4-byte Folded Reload
	lw	a2, 8(sp)                       # 4-byte Folded Reload
	call	printf
	lw	s0, 4(s5)
	beqz	s0, .LBB1_17
# %bb.15:
	lw	s1, 0(s5)
	lui	a0, %hi(.L.str.69)
	addi	s2, a0, %lo(.L.str.69)
.LBB1_16:                               # =>This Inner Loop Header: Depth=1
	lbu	a1, 0(s1)
	mv	a0, s2
	call	printf
	addi	s0, s0, -1
	addi	s1, s1, 1
	bnez	s0, .LBB1_16
.LBB1_17:
	lw	a2, 276(sp)
	lui	a0, %hi(.L.str.67)
	addi	a0, a0, %lo(.L.str.67)
	mv	a1, s10
	mv	a3, s7
	call	printf
	j	.LBB1_19
.LBB1_18:
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.65)
	addi	a0, a0, %lo(.L.str.65)
	mv	a1, s0
	mv	a2, s3
	call	printf
	addi	a0, s5, 8
	sw	a0, 0(s5)
	sw	zero, 4(s5)
	sb	zero, 8(s5)
.LBB1_19:
	lw	ra, 332(sp)                     # 4-byte Folded Reload
	lw	s0, 328(sp)                     # 4-byte Folded Reload
	lw	s1, 324(sp)                     # 4-byte Folded Reload
	lw	s2, 320(sp)                     # 4-byte Folded Reload
	lw	s3, 316(sp)                     # 4-byte Folded Reload
	lw	s4, 312(sp)                     # 4-byte Folded Reload
	lw	s5, 308(sp)                     # 4-byte Folded Reload
	lw	s6, 304(sp)                     # 4-byte Folded Reload
	lw	s7, 300(sp)                     # 4-byte Folded Reload
	lw	s8, 296(sp)                     # 4-byte Folded Reload
	lw	s9, 292(sp)                     # 4-byte Folded Reload
	lw	s10, 288(sp)                    # 4-byte Folded Reload
	lw	s11, 284(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 336
	ret
.LBB1_20:
.Ltmp62:
	lui	a0, %hi(.L.str.68)
	addi	a0, a0, %lo(.L.str.68)
	call	_ZSt20__throw_length_errorPKc
.Ltmp63:
# %bb.21:
.LBB1_22:
.Ltmp59:
	lui	a0, %hi(.L.str.68)
	addi	a0, a0, %lo(.L.str.68)
	call	_ZSt20__throw_length_errorPKc
.Ltmp60:
# %bb.23:
.LBB1_24:
.Ltmp61:
	j	.LBB1_27
.LBB1_25:
.Ltmp64:
	j	.LBB1_27
.LBB1_26:
.Ltmp52:
.LBB1_27:
	mv	s0, a0
	lw	a0, 0(s5)
	lw	a1, 0(sp)                       # 4-byte Folded Reload
	beq	a0, a1, .LBB1_29
# %bb.28:
	call	_ZdlPv
.LBB1_29:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end1:
	.size	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj, .Lfunc_end1-_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table1:
.Lexception1:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.word	.Lfunc_begin1-.Lfunc_begin1     # >> Call Site 1 <<
	.word	.Ltmp48-.Lfunc_begin1           #   Call between .Lfunc_begin1 and .Ltmp48
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp48-.Lfunc_begin1           # >> Call Site 2 <<
	.word	.Ltmp51-.Ltmp48                 #   Call between .Ltmp48 and .Ltmp51
	.word	.Ltmp52-.Lfunc_begin1           #     jumps to .Ltmp52
	.byte	0                               #   On action: cleanup
	.word	.Ltmp53-.Lfunc_begin1           # >> Call Site 3 <<
	.word	.Ltmp58-.Ltmp53                 #   Call between .Ltmp53 and .Ltmp58
	.word	.Ltmp61-.Lfunc_begin1           #     jumps to .Ltmp61
	.byte	0                               #   On action: cleanup
	.word	.Ltmp62-.Lfunc_begin1           # >> Call Site 4 <<
	.word	.Ltmp63-.Ltmp62                 #   Call between .Ltmp62 and .Ltmp63
	.word	.Ltmp64-.Lfunc_begin1           #     jumps to .Ltmp64
	.byte	0                               #   On action: cleanup
	.word	.Ltmp59-.Lfunc_begin1           # >> Call Site 5 <<
	.word	.Ltmp60-.Ltmp59                 #   Call between .Ltmp59 and .Ltmp60
	.word	.Ltmp61-.Lfunc_begin1           #     jumps to .Ltmp61
	.byte	0                               #   On action: cleanup
	.word	.Ltmp60-.Lfunc_begin1           # >> Call Site 6 <<
	.word	.Lfunc_end1-.Ltmp60             #   Call between .Ltmp60 and .Lfunc_end1
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end1:
	.p2align	2, 0x0
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"SJIS"
	.size	.L.str, 5

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"CP932"
	.size	.L.str.1, 6

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"EUC-JP"
	.size	.L.str.2, 7

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"EUC-JP-MS"
	.size	.L.str.3, 10

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"ISO-2022-JP"
	.size	.L.str.4, 12

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"ISO-2022-JP-2"
	.size	.L.str.5, 14

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"ISO-2022-JP-3"
	.size	.L.str.6, 14

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"EUC-JISX0213"
	.size	.L.str.7, 13

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"SHIFT_JISX0213"
	.size	.L.str.8, 15

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"EUC-KR"
	.size	.L.str.9, 7

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"UHC"
	.size	.L.str.10, 4

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"CP949"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"JOHAB"
	.size	.L.str.12, 6

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"ISO-2022-KR"
	.size	.L.str.13, 12

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"GB2312"
	.size	.L.str.14, 7

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"GBK"
	.size	.L.str.15, 4

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"GB18030"
	.size	.L.str.16, 8

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"BIG5"
	.size	.L.str.17, 5

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"BIG5-HKSCS"
	.size	.L.str.18, 11

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"EUC-TW"
	.size	.L.str.19, 7

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"ISO-2022-CN-EXT"
	.size	.L.str.20, 16

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"UTF-7"
	.size	.L.str.21, 6

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"UTF-7-IMAP"
	.size	.L.str.22, 11

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"CP1255"
	.size	.L.str.23, 7

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"CP1258"
	.size	.L.str.24, 7

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"TCVN"
	.size	.L.str.25, 5

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"IBM037"
	.size	.L.str.26, 7

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"IBM1390"
	.size	.L.str.27, 8

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"ISO_6937"
	.size	.L.str.28, 9

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"MACINTOSH"
	.size	.L.str.29, 10

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"KOI8-R"
	.size	.L.str.30, 7

	.type	.L__const.main.all,@object      # @__const.main.all
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.L__const.main.all:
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
	.word	.L.str.15
	.word	.L.str.16
	.word	.L.str.17
	.word	.L.str.18
	.word	.L.str.19
	.word	.L.str.20
	.word	.L.str.21
	.word	.L.str.22
	.word	.L.str.23
	.word	.L.str.24
	.word	.L.str.25
	.word	.L.str.26
	.word	.L.str.27
	.word	.L.str.28
	.word	.L.str.29
	.word	.L.str.30
	.size	.L__const.main.all, 124

	.type	.L.str.31,@object               # @.str.31
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.31:
	.asciz	"A\303\251~1\\"
	.size	.L.str.31, 7

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"\346\227\245\346\234\254\350\252\236\343\203\206\343\202\255\343\202\271\343\203\210\343\200\201\357\276\203\357\275\275\357\276\204"
	.size	.L.str.32, 34

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"\355\225\234\352\265\255\354\226\264 \352\260\200\352\260\201\355\236\243"
	.size	.L.str.33, 20

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"\347\256\200\344\275\223\344\270\255\346\226\207"
	.size	.L.str.34, 13

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"\347\271\201\351\253\224\344\270\255\346\226\207\357\274\214\350\207\272\347\201\243"
	.size	.L.str.35, 22

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"Ti\341\272\277ng Vi\341\273\207t"
	.size	.L.str.36, 15

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"\327\251\326\270\327\201\327\234\327\225\326\271\327\235"
	.size	.L.str.37, 15

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"\320\237\321\200\320\270\320\262\320\265\321\202"
	.size	.L.str.38, 13

	.type	.L__const.main.texts,@object    # @__const.main.texts
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.L__const.main.texts:
	.word	.L.str.31
	.word	.L.str.32
	.word	.L.str.33
	.word	.L.str.34
	.word	.L.str.35
	.word	.L.str.36
	.word	.L.str.37
	.word	.L.str.38
	.size	.L__const.main.texts, 32

	.type	.L.str.39,@object               # @.str.39
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.39:
	.asciz	"//TRANSLIT"
	.size	.L.str.39, 11

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.zero	1
	.size	.L.str.40, 1

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"UTF-8"
	.size	.L.str.41, 6

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	"IBM13"
	.size	.L.str.42, 6

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"ISO-2022-CN"
	.size	.L.str.43, 12

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"a\377b"
	.size	.L.str.45, 4

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	"UTF-8//IGNORE"
	.size	.L.str.46, 14

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	"a\244 b\244\242"
	.size	.L.str.47, 7

	.type	.L.str.49,@object               # @.str.49
.L.str.49:
	.asciz	"ASCII"
	.size	.L.str.49, 6

	.type	.L.str.50,@object               # @.str.50
.L.str.50:
	.asciz	"\346\227\245"
	.size	.L.str.50, 4

	.type	.L.str.51,@object               # @.str.51
.L.str.51:
	.asciz	"EUC-XX"
	.size	.L.str.51, 7

	.type	.L.str.52,@object               # @.str.52
.L.str.52:
	.asciz	"C"
	.size	.L.str.52, 2

	.type	.L.str.53,@object               # @.str.53
.L.str.53:
	.asciz	"de_DE.UTF-8"
	.size	.L.str.53, 12

	.type	.L.str.54,@object               # @.str.54
.L.str.54:
	.asciz	"da_DK.UTF-8"
	.size	.L.str.54, 12

	.type	.L.str.55,@object               # @.str.55
.L.str.55:
	.asciz	"ja_JP.UTF-8"
	.size	.L.str.55, 12

	.type	.L.str.56,@object               # @.str.56
.L.str.56:
	.asciz	"ko_KR.UTF-8"
	.size	.L.str.56, 12

	.type	.L.str.57,@object               # @.str.57
.L.str.57:
	.asciz	"tr_TR.UTF-8"
	.size	.L.str.57, 12

	.type	.Lconstinit,@object             # @constinit
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.Lconstinit:
	.word	.L.str.52
	.word	.L.str.53
	.word	.L.str.54
	.word	.L.str.55
	.word	.L.str.56
	.word	.L.str.57
	.size	.Lconstinit, 24

	.type	.L.str.58,@object               # @.str.58
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.58:
	.asciz	"%s %d\n"
	.size	.L.str.58, 7

	.type	.L.str.59,@object               # @.str.59
.L.str.59:
	.asciz	"ASCII//TRANSLIT"
	.size	.L.str.59, 16

	.type	.L.str.60,@object               # @.str.60
.L.str.60:
	.asciz	"\303\204pfel, \303\226l f\303\274r 5 \342\202\254 \342\200\223 \342\200\236Stra\303\237e\342\200\234 \303\205 \303\246 \302\275 \342\200\246"
	.size	.L.str.60, 54

	.type	.L.str.61,@object               # @.str.61
.L.str.61:
	.asciz	"EUC-KR//TRANSLIT"
	.size	.L.str.61, 17

	.type	.L.str.62,@object               # @.str.62
.L.str.62:
	.asciz	"\353\267\201 \342\221\240 \343\216\217"
	.size	.L.str.62, 12

	.type	.L.str.63,@object               # @.str.63
.L.str.63:
	.asciz	"SJIS//TRANSLIT"
	.size	.L.str.63, 15

	.type	.L.str.64,@object               # @.str.64
.L.str.64:
	.asciz	"\345\211\245\345\244\264 \342\200\230x\342\200\231"
	.size	.L.str.64, 15

	.type	.L.str.65,@object               # @.str.65
.L.str.65:
	.asciz	"%s from %s: error %d\n"
	.size	.L.str.65, 22

	.type	.L.str.66,@object               # @.str.66
.L.str.66:
	.asciz	"%s from %s: "
	.size	.L.str.66, 13

	.type	.L.str.67,@object               # @.str.67
.L.str.67:
	.asciz	" (%d, left %zu, error %d)\n"
	.size	.L.str.67, 27

	.type	.L.str.68,@object               # @.str.68
.L.str.68:
	.asciz	"basic_string::append"
	.size	.L.str.68, 21

	.type	.L.str.69,@object               # @.str.69
.L.str.69:
	.asciz	"%02x"
	.size	.L.str.69, 5

	.type	.L.str.70,@object               # @.str.70
.L.str.70:
	.asciz	"basic_string: construction from null is not valid"
	.size	.L.str.70, 50

	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.p2align	2, 0x0
	.type	DW.ref.__gxx_personality_v0,@object
	.size	DW.ref.__gxx_personality_v0, 4
DW.ref.__gxx_personality_v0:
	.word	__gxx_personality_v0
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym _Unwind_Resume

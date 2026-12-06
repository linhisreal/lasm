	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"older_locales.cpp"
                                        # Start of file scope inline assembly
	.globl	_ZSt21ios_base_library_initv

                                        # End of file scope inline assembly
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function main
.LCPI0_0:
	.quad	0x4132d68780000000              # double 1234567.5
.LCPI0_1:
	.quad	0x400a000000000000              # double 3.25
	.text
	.globl	main
	.p2align	1
	.type	main,@function
main:                                   # @main
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception0
# %bb.0:
	addi	sp, sp, -896
	.cfi_def_cfa_offset 896
	sw	ra, 892(sp)                     # 4-byte Folded Spill
	sw	s0, 888(sp)                     # 4-byte Folded Spill
	sw	s1, 884(sp)                     # 4-byte Folded Spill
	sw	s2, 880(sp)                     # 4-byte Folded Spill
	sw	s3, 876(sp)                     # 4-byte Folded Spill
	sw	s4, 872(sp)                     # 4-byte Folded Spill
	sw	s5, 868(sp)                     # 4-byte Folded Spill
	sw	s6, 864(sp)                     # 4-byte Folded Spill
	sw	s7, 860(sp)                     # 4-byte Folded Spill
	sw	s8, 856(sp)                     # 4-byte Folded Spill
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
	lui	s2, %hi(_ZSt4cout)
	lw	a0, %lo(_ZSt4cout)(s2)
	lw	s0, -12(a0)
	addi	a0, sp, 668
	call	_ZNSt6localeC1Ev
.Ltmp0:
	li	a0, 12
	call	_Znwj
.Ltmp1:
# %bb.1:
	mv	s1, a0
	sw	zero, 4(a0)
	lui	a0, %hi(_ZTVSt8numpunctIcE+8)
	addi	a0, a0, %lo(_ZTVSt8numpunctIcE+8)
	sw	a0, 0(s1)
	sw	zero, 8(s1)
.Ltmp2:
	mv	a0, s1
	li	a1, 0
	call	_ZNSt8numpunctIcE22_M_initialize_numpunctEP15__locale_struct
.Ltmp3:
# %bb.2:
	lui	a0, %hi(_ZTV1PIcE+8)
	addi	a0, a0, %lo(_ZTV1PIcE+8)
	sw	a0, 0(s1)
.Ltmp5:
	addi	a0, sp, 236
	addi	a1, sp, 668
	mv	a2, s1
	call	_ZNSt6localeC2I1PIcEEERKS_PT_
.Ltmp6:
# %bb.3:
.Ltmp8:
	addi	a1, s2, %lo(_ZSt4cout)
	add	a1, a1, s0
	addi	a0, sp, 852
	addi	a2, sp, 236
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5imbueERKSt6locale
.Ltmp9:
# %bb.4:
	addi	a0, sp, 852
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 236
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 668
	call	_ZNSt6localeD1Ev
	lui	a0, %hi(_ZSt4cout)
	lw	a1, %lo(_ZSt4cout)(a0)
	lw	a1, -12(a1)
	addi	a0, a0, %lo(_ZSt4cout)
	add	a1, a1, a0
	lw	a2, 12(a1)
	ori	a2, a2, 1
	sw	a2, 12(a1)
	lui	a1, %hi(.LCPI0_0)
	fld	fa0, %lo(.LCPI0_0)(a1)
	call	_ZNSo9_M_insertIdEERSoT_
	li	a1, 32
	sb	a1, 236(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	beqz	a1, .LBB0_6
# %bb.5:
	addi	a1, sp, 236
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	j	.LBB0_7
.LBB0_6:
	li	a1, 32
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
.LBB0_7:
	li	a1, 1
	call	_ZNSo9_M_insertIbEERSoT_
	li	a1, 32
	sb	a1, 236(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	beqz	a1, .LBB0_9
# %bb.8:
	addi	a1, sp, 236
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	j	.LBB0_10
.LBB0_9:
	li	a1, 32
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
.LBB0_10:
	lui	a1, 2411
	addi	a1, a1, 1087
	call	_ZNSolsEi
	li	a1, 10
	sb	a1, 236(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	beqz	a1, .LBB0_12
# %bb.11:
	addi	a1, sp, 236
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	j	.LBB0_13
.LBB0_12:
	li	a1, 10
	call	_ZNSo3putEc
.LBB0_13:
.Ltmp11:
	li	a0, 30
	call	_Znwj
.Ltmp12:
# %bb.14:
	mv	s0, a0
	li	s2, 17
	sw	s2, 4(a0)
	sw	zero, 8(a0)
	addi	s1, a0, 12
	lui	a0, %hi(.L.str)
	addi	a1, a0, %lo(.L.str)
	li	a2, 17
	mv	a0, s1
	call	memcpy
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	s0, a0, .LBB0_130
.LBB0_15:
	sw	s1, 236(sp)
.Ltmp14:
	addi	a0, sp, 668
	addi	a1, sp, 236
	li	a2, 8
	call	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKSsSt13_Ios_Openmode
.Ltmp15:
# %bb.16:
	lw	a1, 236(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, a2, .LBB0_131
.LBB0_17:
	lw	a0, 668(sp)
	lui	a1, %hi(_ZSt4cout)
	lw	a2, %lo(_ZSt4cout)(a1)
	lw	s0, -12(a0)
	lw	a0, -12(a2)
	addi	a2, sp, 668
	add	s0, s0, a2
	addi	a1, a1, %lo(_ZSt4cout)
	add	a0, a0, a1
	addi	a1, a0, 108
	addi	a0, sp, 236
	call	_ZNSt6localeC1ERKS_
.Ltmp17:
	addi	a0, sp, 664
	addi	a2, sp, 236
	mv	a1, s0
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5imbueERKSt6locale
.Ltmp18:
# %bb.18:
	addi	a0, sp, 664
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 236
	call	_ZNSt6localeD1Ev
.Ltmp20:
	addi	a0, sp, 668
	addi	a1, sp, 660
	call	_ZNSi10_M_extractIlEERSiRT_
.Ltmp21:
# %bb.19:
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a2, 12(a1)
	ori	a2, a2, 1
	sw	a2, 12(a1)
.Ltmp22:
	addi	a1, sp, 659
	call	_ZNSi10_M_extractIbEERSiRT_
.Ltmp23:
# %bb.20:
.Ltmp24:
	addi	a1, sp, 648
	call	_ZNSi10_M_extractIdEERSiRT_
.Ltmp25:
# %bb.21:
	lw	a1, 660(sp)
.Ltmp26:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertIlEERSoT_
.Ltmp27:
# %bb.22:
	lbu	a1, 659(sp)
.Ltmp28:
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp29:
# %bb.23:
	fld	fa0, 648(sp)
.Ltmp30:
	call	_ZNSo9_M_insertIdEERSoT_
.Ltmp31:
# %bb.24:
	lw	a1, 668(sp)
	lw	a1, -12(a1)
	addi	a2, sp, 668
	add	a1, a1, a2
	lw	a1, 20(a1)
	andi	a1, a1, 5
	snez	a1, a1
.Ltmp32:
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp33:
# %bb.25:
	li	a1, 10
	sb	a1, 236(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	beqz	a1, .LBB0_27
# %bb.26:
.Ltmp34:
	addi	a1, sp, 236
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp35:
	j	.LBB0_28
.LBB0_27:
.Ltmp36:
	li	a1, 10
	call	_ZNSo3putEc
.Ltmp37:
.LBB0_28:
.Ltmp39:
	addi	a0, sp, 464
	addi	s2, sp, 464
	call	_ZNSt19basic_ostringstreamIwSt11char_traitsIwESaIwEEC1Ev
.Ltmp40:
# %bb.29:
	lw	a0, 464(sp)
	lw	s0, -12(a0)
	addi	a0, sp, 8
	call	_ZNSt6localeC1Ev
.Ltmp42:
	li	a0, 12
	call	_Znwj
.Ltmp43:
# %bb.30:
	mv	s1, a0
	sw	zero, 4(a0)
	lui	a0, %hi(_ZTVSt8numpunctIwE+8)
	addi	a0, a0, %lo(_ZTVSt8numpunctIwE+8)
	sw	a0, 0(s1)
	sw	zero, 8(s1)
.Ltmp44:
	mv	a0, s1
	li	a1, 0
	call	_ZNSt8numpunctIwE22_M_initialize_numpunctEP15__locale_struct
.Ltmp45:
# %bb.31:
	lui	a0, %hi(_ZTV1PIwE+8)
	addi	a0, a0, %lo(_ZTV1PIwE+8)
	sw	a0, 0(s1)
.Ltmp47:
	addi	a0, sp, 236
	addi	a1, sp, 8
	mv	a2, s1
	call	_ZNSt6localeC2I1PIwEEERKS_PT_
.Ltmp48:
# %bb.32:
.Ltmp50:
	add	a1, s2, s0
	addi	a0, sp, 460
	addi	a2, sp, 236
	call	_ZNSt9basic_iosIwSt11char_traitsIwEE5imbueERKSt6locale
.Ltmp51:
# %bb.33:
	addi	a0, sp, 460
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 236
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 8
	call	_ZNSt6localeD1Ev
.Ltmp53:
	lui	a0, 244
	addi	a1, a0, 576
	addi	a0, sp, 464
	call	_ZNSt13basic_ostreamIwSt11char_traitsIwEElsEi
.Ltmp54:
# %bb.34:
.Ltmp55:
	mv	s0, a0
	lui	a0, %hi(.L.str.1)
	addi	a1, a0, %lo(.L.str.1)
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIwSt11char_traitsIwEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp56:
# %bb.35:
.Ltmp57:
	lui	a0, %hi(.LCPI0_1)
	fld	fa0, %lo(.LCPI0_1)(a0)
	mv	a0, s0
	call	_ZNSt13basic_ostreamIwSt11char_traitsIwEE9_M_insertIdEERS2_T_
.Ltmp58:
# %bb.36:
	addi	a1, sp, 468
.Ltmp60:
	addi	a0, sp, 456
	call	_ZNKSt15basic_stringbufIwSt11char_traitsIwESaIwEE3strEv
.Ltmp61:
# %bb.37:
	lw	s1, 456(sp)
	lw	a0, -4(s1)
	bltz	a0, .LBB0_44
# %bb.38:
	lw	a1, -12(s1)
	beqz	a1, .LBB0_44
# %bb.39:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB0_41
# %bb.40:
	bgtz	a0, .LBB0_42
	j	.LBB0_43
.LBB0_41:
	lw	a0, -4(s1)
	fence	r, rw
	blez	a0, .LBB0_43
.LBB0_42:
.Ltmp63:
	addi	a0, sp, 456
	li	a1, 0
	li	a2, 0
	li	a3, 0
	call	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
.Ltmp64:
.LBB0_43:
	lw	s1, 456(sp)
	li	a0, -1
	sw	a0, -4(s1)
.LBB0_44:
	lw	a0, -4(s1)
	mv	s2, s1
	bltz	a0, .LBB0_51
# %bb.45:
	lw	a1, -12(s1)
	mv	s2, s1
	beqz	a1, .LBB0_51
# %bb.46:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB0_48
# %bb.47:
	bgtz	a0, .LBB0_49
	j	.LBB0_50
.LBB0_48:
	lw	a0, -4(s1)
	fence	r, rw
	blez	a0, .LBB0_50
.LBB0_49:
.Ltmp66:
	addi	a0, sp, 456
	li	a1, 0
	li	a2, 0
	li	a3, 0
	call	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
.Ltmp67:
.LBB0_50:
	lw	s2, 456(sp)
	li	a0, -1
	sw	a0, -4(s2)
.LBB0_51:
	lw	a0, -12(s2)
	slli	a0, a0, 2
	add	s2, s2, a0
	beq	s1, s2, .LBB0_57
# %bb.52:
	lui	s3, %hi(_ZSt4cout)
	addi	s0, s3, %lo(_ZSt4cout)
	j	.LBB0_55
.LBB0_53:                               #   in Loop: Header=BB0_55 Depth=1
.Ltmp71:
	andi	a1, a0, 255
	mv	a0, s0
	call	_ZNSo3putEc
.Ltmp72:
.LBB0_54:                               #   in Loop: Header=BB0_55 Depth=1
	addi	s1, s1, 4
	beq	s1, s2, .LBB0_57
.LBB0_55:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s1)
	lw	a1, %lo(_ZSt4cout)(s3)
	sb	a0, 236(sp)
	lw	a1, -12(a1)
	add	a1, a1, s0
	lw	a1, 8(a1)
	beqz	a1, .LBB0_53
# %bb.56:                               #   in Loop: Header=BB0_55 Depth=1
.Ltmp69:
	addi	a1, sp, 236
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp70:
	j	.LBB0_54
.LBB0_57:
	lui	a0, %hi(_ZSt4cout)
	lw	a1, %lo(_ZSt4cout)(a0)
	li	a2, 10
	sb	a2, 236(sp)
	lw	a1, -12(a1)
	addi	a0, a0, %lo(_ZSt4cout)
	add	a1, a1, a0
	lw	a1, 8(a1)
	beqz	a1, .LBB0_59
# %bb.58:
.Ltmp74:
	addi	a1, sp, 236
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp75:
	j	.LBB0_60
.LBB0_59:
.Ltmp76:
	li	a1, 10
	call	_ZNSo3putEc
.Ltmp77:
.LBB0_60:
	addi	a0, sp, 236
	call	_ZNSt6localeC1Ev
.Ltmp79:
	li	a0, 12
	call	_Znwj
.Ltmp80:
# %bb.61:
	mv	s1, a0
	sw	zero, 4(a0)
	lui	a0, %hi(_ZTVSt7collateIcE+8)
	addi	a0, a0, %lo(_ZTVSt7collateIcE+8)
	sw	a0, 0(s1)
.Ltmp81:
	call	_ZNSt6locale5facet15_S_get_c_localeEv
.Ltmp82:
# %bb.62:
	sw	a0, 8(s1)
	lui	a0, %hi(_ZTV2Up+8)
	addi	a0, a0, %lo(_ZTV2Up+8)
	sw	a0, 0(s1)
.Ltmp84:
	addi	a0, sp, 452
	addi	a1, sp, 236
	mv	a2, s1
	call	_ZNSt6localeC2I2UpEERKS_PT_
.Ltmp85:
# %bb.63:
	addi	a0, sp, 236
	call	_ZNSt6localeD1Ev
.Ltmp87:
	li	a0, 14
	call	_Znwj
.Ltmp88:
# %bb.64:
	li	a1, 1
	sw	a1, 4(a0)
	sw	zero, 8(a0)
	addi	a2, a0, 12
	li	a3, 98
	lui	a4, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a4, a4, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sb	a3, 12(a0)
	bne	a0, a4, .LBB0_133
.LBB0_65:
	sw	a2, 236(sp)
	addi	s1, sp, 240
.Ltmp90:
	li	a0, 14
	call	_Znwj
.Ltmp91:
# %bb.66:
	li	a1, 1
	sw	a1, 4(a0)
	sw	zero, 8(a0)
	addi	a2, a0, 12
	li	a3, 99
	lui	a4, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a4, a4, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sb	a3, 12(a0)
	bne	a0, a4, .LBB0_134
.LBB0_67:
	sw	a2, 240(sp)
	addi	s1, sp, 244
.Ltmp93:
	li	a0, 14
	call	_Znwj
.Ltmp94:
# %bb.68:
	li	a1, 1
	sw	a1, 4(a0)
	sw	zero, 8(a0)
	addi	a2, a0, 12
	li	a3, 97
	lui	a4, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a4, a4, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sb	a3, 12(a0)
	bne	a0, a4, .LBB0_135
.LBB0_69:
	sw	a2, 244(sp)
.Ltmp96:
	li	a0, 12
	call	_Znwj
.Ltmp97:
# %bb.70:
	mv	s1, a0
	addi	a1, sp, 248
	sw	a0, 440(sp)
	addi	a0, a0, 12
	sw	a0, 448(sp)
.Ltmp99:
	addi	a0, sp, 236
	mv	a2, s1
	call	_ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_
	mv	a1, a0
.Ltmp100:
# %bb.71:
	lw	a2, 244(sp)
	addi	a0, a2, -12
	lui	a3, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s0, a3, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	a1, 444(sp)
	bne	a0, s0, .LBB0_136
.LBB0_72:
	lw	a1, 240(sp)
	addi	a0, a1, -12
	bne	a0, s0, .LBB0_138
.LBB0_73:
	lw	a1, 236(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, a2, .LBB0_140
.LBB0_74:
	lw	s0, 440(sp)
	lw	s2, 444(sp)
	addi	a0, sp, 436
	addi	a1, sp, 452
	call	_ZNSt6localeC1ERKS_
.Ltmp102:
	addi	a2, sp, 436
	mv	a0, s0
	mv	a1, s2
	call	_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_
.Ltmp103:
# %bb.75:
	addi	a0, sp, 436
	call	_ZNSt6localeD1Ev
	beq	s0, s2, .LBB0_79
# %bb.76:
	lui	a0, %hi(_ZSt4cout)
	addi	s1, a0, %lo(_ZSt4cout)
.LBB0_77:                               # =>This Inner Loop Header: Depth=1
	lw	a1, 0(s0)
	lw	a2, -12(a1)
.Ltmp105:
	mv	a0, s1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp106:
# %bb.78:                               #   in Loop: Header=BB0_77 Depth=1
	addi	s0, s0, 4
	bne	s0, s2, .LBB0_77
.LBB0_79:
	addi	a0, sp, 8
	call	_ZNSt6localeC1Ev
.Ltmp108:
	addi	a0, sp, 236
	addi	a1, sp, 8
	call	_ZNKSt6locale4nameEv
.Ltmp109:
# %bb.80:
	lw	a1, 236(sp)
	lw	a2, -12(a1)
.Ltmp111:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp112:
# %bb.81:
.Ltmp114:
	mv	s0, a0
	addi	a0, sp, 192
	addi	a1, sp, 452
	call	_ZNKSt6locale4nameEv
.Ltmp115:
# %bb.82:
	lw	a1, 192(sp)
	lw	a2, -12(a1)
.Ltmp117:
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp118:
# %bb.83:
	li	a1, 10
	sb	a1, 424(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	beqz	a1, .LBB0_85
# %bb.84:
.Ltmp119:
	addi	a1, sp, 424
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp120:
	j	.LBB0_86
.LBB0_85:
.Ltmp121:
	li	a1, 10
	call	_ZNSo3putEc
.Ltmp122:
.LBB0_86:
	lw	a1, 192(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s0, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, s0, .LBB0_142
.LBB0_87:
	lw	a1, 236(sp)
	addi	a0, a1, -12
	bne	a0, s0, .LBB0_144
.LBB0_88:
	addi	a0, sp, 8
	call	_ZNSt6localeD1Ev
	sw	zero, 428(sp)
	lui	a0, 7699
	addi	a0, a0, 896
	sw	a0, 424(sp)
.Ltmp124:
	addi	a0, sp, 236
	call	_ZNSt18basic_stringstreamIcSt11char_traitsIcESaIcEEC1Ev
.Ltmp125:
# %bb.89:
	addi	a0, sp, 244
	lui	a1, 3
	addi	a1, a1, 57
	sw	a1, 8(sp)
.Ltmp127:
	addi	a1, sp, 8
	li	a2, 0
	call	_ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E
.Ltmp128:
# %bb.90:
	mv	s0, a0
	li	a0, 32
	sb	a0, 192(sp)
	lw	a0, 0(s0)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a0, 8(a0)
	beqz	a0, .LBB0_93
# %bb.91:
.Ltmp129:
	addi	a1, sp, 192
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp130:
# %bb.92:
	mv	s0, a0
	j	.LBB0_94
.LBB0_93:
.Ltmp131:
	li	a1, 32
	mv	a0, s0
	call	_ZNSo3putEc
.Ltmp132:
.LBB0_94:
	addi	a0, sp, 424
	call	gmtime
	mv	a1, a0
	lui	a0, %hi(.L.str.5)
	addi	a2, a0, %lo(.L.str.5)
.Ltmp133:
	mv	a0, s0
	call	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E
.Ltmp134:
# %bb.95:
	addi	a1, sp, 248
.Ltmp136:
	addi	a0, sp, 8
	call	_ZNKSt15basic_stringbufIcSt11char_traitsIcESaIcEE3strEv
.Ltmp137:
# %bb.96:
	lw	a1, 8(sp)
	lw	a2, -12(a1)
.Ltmp139:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp140:
# %bb.97:
	li	a1, 10
	sb	a1, 192(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	beqz	a1, .LBB0_99
# %bb.98:
.Ltmp141:
	addi	a1, sp, 192
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp142:
	j	.LBB0_100
.LBB0_99:
.Ltmp143:
	li	a1, 10
	call	_ZNSo3putEc
.Ltmp144:
.LBB0_100:
	lw	a1, 8(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, a2, .LBB0_146
.LBB0_101:
	addi	a0, sp, 192
	li	a2, 44
	li	a1, 0
	call	memset
.Ltmp146:
	li	a0, 23
	call	_Znwj
.Ltmp147:
# %bb.102:
	mv	s0, a0
	li	s2, 10
	sw	s2, 4(a0)
	sw	zero, 8(a0)
	addi	s1, a0, 12
	lui	a0, %hi(.L.str.6)
	addi	a1, a0, %lo(.L.str.6)
	li	a2, 10
	mv	a0, s1
	call	memcpy
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	s0, a0, .LBB0_148
.LBB0_103:
	sw	s1, 4(sp)
.Ltmp149:
	addi	a0, sp, 8
	addi	a1, sp, 4
	li	a2, 8
	call	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKSsSt13_Ios_Openmode
.Ltmp150:
# %bb.104:
	lui	a0, %hi(.L.str.7)
	addi	a2, a0, %lo(.L.str.7)
.Ltmp152:
	addi	a0, sp, 8
	addi	a1, sp, 192
	addi	s1, sp, 8
	call	_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E
.Ltmp153:
# %bb.105:
	lui	a0, %hi(_ZTTSt19basic_istringstreamIcSt11char_traitsIcESaIcEE)
	lw	s4, %lo(_ZTTSt19basic_istringstreamIcSt11char_traitsIcESaIcEE)(a0)
	addi	s0, a0, %lo(_ZTTSt19basic_istringstreamIcSt11char_traitsIcESaIcEE)
	sw	s4, 8(sp)
	lw	a0, -12(s4)
	lw	s2, 12(s0)
	add	a0, a0, s1
	sw	s2, 0(a0)
	lw	a1, 52(sp)
	lui	a0, %hi(_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE+8)
	addi	a2, a0, %lo(_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE+8)
	addi	a0, a1, -12
	lui	a3, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s1, a3, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	a2, 16(sp)
	bne	a0, s1, .LBB0_149
.LBB0_106:
	lui	a0, %hi(_ZTVSt15basic_streambufIcSt11char_traitsIcEE+8)
	addi	a0, a0, %lo(_ZTVSt15basic_streambufIcSt11char_traitsIcEE+8)
	sw	a0, 16(sp)
	addi	a0, sp, 44
	call	_ZNSt6localeD1Ev
	lw	s5, 4(s0)
	sw	s5, 8(sp)
	lw	a0, -12(s5)
	lw	s3, 8(s0)
	addi	a1, sp, 8
	add	a0, a0, a1
	sw	s3, 0(a0)
	sw	zero, 12(sp)
	addi	a0, sp, 56
	call	_ZNSt8ios_baseD2Ev
	lw	a1, 4(sp)
	addi	a0, a1, -12
	bne	a0, s1, .LBB0_151
.LBB0_107:
	lw	a1, 212(sp)
.Ltmp155:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSolsEi
.Ltmp156:
# %bb.108:
	lw	a1, 208(sp)
.Ltmp157:
	call	_ZNSolsEi
.Ltmp158:
# %bb.109:
	lw	a1, 204(sp)
.Ltmp159:
	call	_ZNSolsEi
.Ltmp160:
# %bb.110:
	li	a1, 10
	sb	a1, 8(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	beqz	a1, .LBB0_112
# %bb.111:
.Ltmp161:
	addi	a1, sp, 8
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp162:
	j	.LBB0_113
.LBB0_112:
.Ltmp163:
	li	a1, 10
	call	_ZNSo3putEc
.Ltmp164:
.LBB0_113:
	lui	a0, %hi(_ZTTSt18basic_stringstreamIcSt11char_traitsIcESaIcEE)
	lw	a1, %lo(_ZTTSt18basic_stringstreamIcSt11char_traitsIcESaIcEE)(a0)
	addi	s0, a0, %lo(_ZTTSt18basic_stringstreamIcSt11char_traitsIcESaIcEE)
	sw	a1, 236(sp)
	lw	a0, -12(a1)
	lw	a1, 32(s0)
	addi	s1, sp, 236
	lw	a2, 36(s0)
	add	a0, a0, s1
	sw	a1, 0(a0)
	lw	a1, 284(sp)
	sw	a2, 244(sp)
	lui	a0, %hi(_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE+8)
	addi	a2, a0, %lo(_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE+8)
	addi	a0, a1, -12
	lui	a3, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a3, a3, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	a2, 248(sp)
	bne	a0, a3, .LBB0_153
.LBB0_114:
	lui	a0, %hi(_ZTVSt15basic_streambufIcSt11char_traitsIcEE+8)
	addi	a0, a0, %lo(_ZTVSt15basic_streambufIcSt11char_traitsIcEE+8)
	sw	a0, 248(sp)
	addi	a0, sp, 276
	call	_ZNSt6localeD1Ev
	lw	a0, 8(s0)
	sw	a0, 236(sp)
	lw	a0, -12(a0)
	lw	a1, 12(s0)
	add	a0, a0, s1
	sw	a1, 0(a0)
	sw	zero, 240(sp)
	addi	a0, sp, 288
	call	_ZNSt8ios_baseD2Ev
	lw	a0, 440(sp)
	lw	s0, 444(sp)
	beq	a0, s0, .LBB0_124
# %bb.115:
	lui	a1, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s1, a1, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	lui	s6, %hi(__libc_single_threaded)
	li	s7, -1
.LBB0_116:                              # =>This Inner Loop Header: Depth=1
	lw	a2, 0(a0)
	addi	a1, a2, -12
	bne	a1, s1, .LBB0_118
.LBB0_117:                              #   in Loop: Header=BB0_116 Depth=1
	addi	a0, a0, 4
	bne	a0, s0, .LBB0_116
	j	.LBB0_123
.LBB0_118:                              #   in Loop: Header=BB0_116 Depth=1
	lbu	a3, %lo(__libc_single_threaded)(s6)
	beqz	a3, .LBB0_120
# %bb.119:                              #   in Loop: Header=BB0_116 Depth=1
	lw	a3, -4(a2)
	addi	a4, a3, -1
	sw	a4, -4(a2)
	j	.LBB0_121
.LBB0_120:                              #   in Loop: Header=BB0_116 Depth=1
	addi	a2, a2, -4
	amoadd.w.aqrl	a3, s7, (a2)
.LBB0_121:                              #   in Loop: Header=BB0_116 Depth=1
	bgtz	a3, .LBB0_117
# %bb.122:                              #   in Loop: Header=BB0_116 Depth=1
	mv	s8, a0
	mv	a0, a1
	call	_ZdlPv
	mv	a0, s8
	j	.LBB0_117
.LBB0_123:
	lw	a0, 440(sp)
.LBB0_124:
	beqz	a0, .LBB0_126
# %bb.125:
	call	_ZdlPv
.LBB0_126:
	addi	a0, sp, 452
	call	_ZNSt6localeD1Ev
	lw	a1, 456(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	addi	s0, a2, %lo(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	bne	a0, s0, .LBB0_155
.LBB0_127:
	lui	a0, %hi(_ZTTSt19basic_ostringstreamIwSt11char_traitsIwESaIwEE)
	lw	a1, %lo(_ZTTSt19basic_ostringstreamIwSt11char_traitsIwESaIwEE)(a0)
	sw	a1, 464(sp)
	lw	a1, -12(a1)
	addi	a0, a0, %lo(_ZTTSt19basic_ostringstreamIwSt11char_traitsIwESaIwEE)
	lw	a0, 12(a0)
	addi	a2, sp, 464
	add	a2, a2, a1
	lw	a1, 504(sp)
	sw	a0, 0(a2)
	lui	a0, %hi(_ZTVSt15basic_stringbufIwSt11char_traitsIwESaIwEE+8)
	addi	a2, a0, %lo(_ZTVSt15basic_stringbufIwSt11char_traitsIwESaIwEE+8)
	addi	a0, a1, -12
	sw	a2, 468(sp)
	bne	a0, s0, .LBB0_157
.LBB0_128:
	lui	a0, %hi(_ZTVSt15basic_streambufIwSt11char_traitsIwEE+8)
	addi	a0, a0, %lo(_ZTVSt15basic_streambufIwSt11char_traitsIwEE+8)
	sw	a0, 468(sp)
	addi	a0, sp, 496
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 508
	call	_ZNSt8ios_baseD2Ev
	sw	s4, 668(sp)
	lw	a0, -12(s4)
	addi	s0, sp, 668
	add	a0, a0, s0
	sw	s2, 0(a0)
	lw	a1, 712(sp)
	lui	a0, %hi(_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE+8)
	addi	a2, a0, %lo(_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE+8)
	addi	a0, a1, -12
	lui	a3, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a3, a3, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	a2, 676(sp)
	bne	a0, a3, .LBB0_159
.LBB0_129:
	lui	a0, %hi(_ZTVSt15basic_streambufIcSt11char_traitsIcEE+8)
	addi	a0, a0, %lo(_ZTVSt15basic_streambufIcSt11char_traitsIcEE+8)
	sw	a0, 676(sp)
	addi	a0, sp, 704
	call	_ZNSt6localeD1Ev
	sw	s5, 668(sp)
	lw	a0, -12(s5)
	add	a0, a0, s0
	sw	s3, 0(a0)
	sw	zero, 672(sp)
	addi	a0, sp, 716
	call	_ZNSt8ios_baseD2Ev
	li	a0, 0
	lw	ra, 892(sp)                     # 4-byte Folded Reload
	lw	s0, 888(sp)                     # 4-byte Folded Reload
	lw	s1, 884(sp)                     # 4-byte Folded Reload
	lw	s2, 880(sp)                     # 4-byte Folded Reload
	lw	s3, 876(sp)                     # 4-byte Folded Reload
	lw	s4, 872(sp)                     # 4-byte Folded Reload
	lw	s5, 868(sp)                     # 4-byte Folded Reload
	lw	s6, 864(sp)                     # 4-byte Folded Reload
	lw	s7, 860(sp)                     # 4-byte Folded Reload
	lw	s8, 856(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 896
	ret
.LBB0_130:
	sw	zero, 8(s0)
	sw	s2, 0(s0)
	sb	zero, 29(s0)
	j	.LBB0_15
.LBB0_131:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_161
# %bb.132:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_162
.LBB0_133:
	sw	zero, 8(a0)
	sw	a1, 0(a0)
	sb	zero, 13(a0)
	j	.LBB0_65
.LBB0_134:
	sw	zero, 8(a0)
	sw	a1, 0(a0)
	sb	zero, 13(a0)
	j	.LBB0_67
.LBB0_135:
	sw	zero, 8(a0)
	sw	a1, 0(a0)
	sb	zero, 13(a0)
	j	.LBB0_69
.LBB0_136:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB0_164
# %bb.137:
	lw	a1, -4(a2)
	addi	a3, a1, -1
	sw	a3, -4(a2)
	j	.LBB0_165
.LBB0_138:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_167
# %bb.139:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_168
.LBB0_140:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_170
# %bb.141:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_171
.LBB0_142:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_173
# %bb.143:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_174
.LBB0_144:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_176
# %bb.145:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_177
.LBB0_146:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_179
# %bb.147:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_180
.LBB0_148:
	sw	zero, 8(s0)
	sw	s2, 0(s0)
	sb	zero, 22(s0)
	j	.LBB0_103
.LBB0_149:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_182
# %bb.150:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_183
.LBB0_151:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_185
# %bb.152:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_186
.LBB0_153:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_188
# %bb.154:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_189
.LBB0_155:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_191
# %bb.156:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_192
.LBB0_157:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_194
# %bb.158:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_195
.LBB0_159:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_197
# %bb.160:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_198
.LBB0_161:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_162:
	bgtz	a2, .LBB0_17
# %bb.163:
	call	_ZdlPv
	j	.LBB0_17
.LBB0_164:
	addi	a2, a2, -4
	li	a1, -1
	amoadd.w.aqrl	a1, a1, (a2)
.LBB0_165:
	bgtz	a1, .LBB0_72
# %bb.166:
	call	_ZdlPv
	j	.LBB0_72
.LBB0_167:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_168:
	bgtz	a2, .LBB0_73
# %bb.169:
	call	_ZdlPv
	j	.LBB0_73
.LBB0_170:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_171:
	bgtz	a2, .LBB0_74
# %bb.172:
	call	_ZdlPv
	j	.LBB0_74
.LBB0_173:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_174:
	bgtz	a2, .LBB0_87
# %bb.175:
	call	_ZdlPv
	j	.LBB0_87
.LBB0_176:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_177:
	bgtz	a2, .LBB0_88
# %bb.178:
	call	_ZdlPv
	j	.LBB0_88
.LBB0_179:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_180:
	bgtz	a2, .LBB0_101
# %bb.181:
	call	_ZdlPv
	j	.LBB0_101
.LBB0_182:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_183:
	bgtz	a2, .LBB0_106
# %bb.184:
	call	_ZdlPv
	j	.LBB0_106
.LBB0_185:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_186:
	bgtz	a2, .LBB0_107
# %bb.187:
	call	_ZdlPv
	j	.LBB0_107
.LBB0_188:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_189:
	bgtz	a2, .LBB0_114
# %bb.190:
	call	_ZdlPv
	j	.LBB0_114
.LBB0_191:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_192:
	bgtz	a2, .LBB0_127
# %bb.193:
	call	_ZdlPv
	j	.LBB0_127
.LBB0_194:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_195:
	bgtz	a2, .LBB0_128
# %bb.196:
	call	_ZdlPv
	j	.LBB0_128
.LBB0_197:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_198:
	bgtz	a2, .LBB0_129
# %bb.199:
	call	_ZdlPv
	j	.LBB0_129
.LBB0_200:
.Ltmp68:
	j	.LBB0_252
.LBB0_201:
.Ltmp65:
	j	.LBB0_252
.LBB0_202:
.Ltmp154:
	mv	s2, a0
	addi	a0, sp, 8
	call	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev
	j	.LBB0_204
.LBB0_203:
.Ltmp151:
	mv	s2, a0
.LBB0_204:
	addi	a0, sp, 4
	call	_ZNSsD2Ev
	j	.LBB0_244
.LBB0_205:
.Ltmp148:
	j	.LBB0_243
.LBB0_206:
.Ltmp138:
	j	.LBB0_243
.LBB0_207:
.Ltmp126:
	j	.LBB0_247
.LBB0_208:
.Ltmp116:
	mv	s2, a0
	j	.LBB0_233
.LBB0_209:
.Ltmp113:
	mv	s2, a0
	j	.LBB0_233
.LBB0_210:
.Ltmp110:
	mv	s2, a0
	j	.LBB0_234
.LBB0_211:
.Ltmp104:
	mv	s2, a0
	addi	a0, sp, 436
	call	_ZNSt6localeD1Ev
	j	.LBB0_248
.LBB0_212:
.Ltmp101:
	mv	s2, a0
	mv	a0, s1
	call	_ZdlPv
	j	.LBB0_214
.LBB0_213:
.Ltmp98:
	mv	s2, a0
.LBB0_214:
	addi	a0, sp, 244
	call	_ZNSsD2Ev
	addi	a0, sp, 240
	call	_ZNSsD2Ev
	addi	a0, sp, 236
	call	_ZNSsD2Ev
	j	.LBB0_249
.LBB0_215:
.Ltmp95:
	j	.LBB0_217
.LBB0_216:
.Ltmp92:
.LBB0_217:
	mv	s2, a0
	addi	s0, sp, 236
.LBB0_218:                              # =>This Inner Loop Header: Depth=1
	addi	s1, s1, -4
	mv	a0, s1
	call	_ZNSsD2Ev
	bne	s1, s0, .LBB0_218
	j	.LBB0_249
.LBB0_219:
.Ltmp89:
	mv	s2, a0
	j	.LBB0_249
.LBB0_220:
.Ltmp83:
	mv	s2, a0
	mv	a0, s1
	call	_ZNSt6locale5facetD2Ev
	mv	a0, s1
	call	_ZdlPv
	addi	a0, sp, 236
	j	.LBB0_250
.LBB0_221:
.Ltmp78:
	j	.LBB0_252
.LBB0_222:
.Ltmp62:
	mv	s2, a0
	j	.LBB0_254
.LBB0_223:
.Ltmp52:
	mv	s2, a0
	addi	a0, sp, 236
	call	_ZNSt6localeD1Ev
	j	.LBB0_237
.LBB0_224:
.Ltmp46:
	mv	s2, a0
	mv	a0, s1
	call	_ZNSt6locale5facetD2Ev
	mv	a0, s1
	call	_ZdlPv
	j	.LBB0_237
.LBB0_225:
.Ltmp41:
	mv	s2, a0
	j	.LBB0_255
.LBB0_226:
.Ltmp19:
	mv	s2, a0
	addi	a0, sp, 236
	call	_ZNSt6localeD1Ev
	j	.LBB0_255
.LBB0_227:
.Ltmp16:
	mv	s2, a0
	addi	a0, sp, 236
	call	_ZNSsD2Ev
	mv	a0, s2
	call	_Unwind_Resume
.LBB0_228:
.Ltmp13:
	call	_Unwind_Resume
.LBB0_229:
.Ltmp10:
	mv	s2, a0
	addi	a0, sp, 236
	call	_ZNSt6localeD1Ev
	j	.LBB0_239
.LBB0_230:
.Ltmp4:
	mv	s2, a0
	mv	a0, s1
	call	_ZNSt6locale5facetD2Ev
	mv	a0, s1
	call	_ZdlPv
	j	.LBB0_239
.LBB0_231:
.Ltmp145:
	mv	s2, a0
	addi	a0, sp, 8
	call	_ZNSsD2Ev
	j	.LBB0_244
.LBB0_232:
.Ltmp123:
	mv	s2, a0
	addi	a0, sp, 192
	call	_ZNSsD2Ev
.LBB0_233:
	addi	a0, sp, 236
	call	_ZNSsD2Ev
.LBB0_234:
	addi	a0, sp, 8
	call	_ZNSt6localeD1Ev
	j	.LBB0_248
.LBB0_235:
.Ltmp86:
	mv	s2, a0
	addi	a0, sp, 236
	j	.LBB0_250
.LBB0_236:
.Ltmp49:
	mv	s2, a0
.LBB0_237:
	addi	a0, sp, 8
	call	_ZNSt6localeD1Ev
	j	.LBB0_254
.LBB0_238:
.Ltmp7:
	mv	s2, a0
.LBB0_239:
	addi	a0, sp, 668
	call	_ZNSt6localeD1Ev
	mv	a0, s2
	call	_Unwind_Resume
.LBB0_240:
.Ltmp135:
	j	.LBB0_243
.LBB0_241:
.Ltmp59:
	mv	s2, a0
	j	.LBB0_254
.LBB0_242:
.Ltmp165:
.LBB0_243:
	mv	s2, a0
.LBB0_244:
	addi	a0, sp, 236
	call	_ZNSt18basic_stringstreamIcSt11char_traitsIcESaIcEED1Ev
	j	.LBB0_248
.LBB0_245:
.Ltmp38:
	mv	s2, a0
	j	.LBB0_255
.LBB0_246:
.Ltmp107:
.LBB0_247:
	mv	s2, a0
.LBB0_248:
	addi	a0, sp, 440
	call	_ZNSt6vectorISsSaISsEED2Ev
.LBB0_249:
	addi	a0, sp, 452
.LBB0_250:
	call	_ZNSt6localeD1Ev
	j	.LBB0_253
.LBB0_251:
.Ltmp73:
.LBB0_252:
	mv	s2, a0
.LBB0_253:
	addi	a0, sp, 456
	call	_ZNSbIwSt11char_traitsIwESaIwEED2Ev
.LBB0_254:
	addi	a0, sp, 464
	call	_ZNSt19basic_ostringstreamIwSt11char_traitsIwESaIwEED1Ev
.LBB0_255:
	addi	a0, sp, 668
	call	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev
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
	.word	.Ltmp7-.Lfunc_begin0            #     jumps to .Ltmp7
	.byte	0                               #   On action: cleanup
	.word	.Ltmp2-.Lfunc_begin0            # >> Call Site 2 <<
	.word	.Ltmp3-.Ltmp2                   #   Call between .Ltmp2 and .Ltmp3
	.word	.Ltmp4-.Lfunc_begin0            #     jumps to .Ltmp4
	.byte	0                               #   On action: cleanup
	.word	.Ltmp5-.Lfunc_begin0            # >> Call Site 3 <<
	.word	.Ltmp6-.Ltmp5                   #   Call between .Ltmp5 and .Ltmp6
	.word	.Ltmp7-.Lfunc_begin0            #     jumps to .Ltmp7
	.byte	0                               #   On action: cleanup
	.word	.Ltmp8-.Lfunc_begin0            # >> Call Site 4 <<
	.word	.Ltmp9-.Ltmp8                   #   Call between .Ltmp8 and .Ltmp9
	.word	.Ltmp10-.Lfunc_begin0           #     jumps to .Ltmp10
	.byte	0                               #   On action: cleanup
	.word	.Ltmp9-.Lfunc_begin0            # >> Call Site 5 <<
	.word	.Ltmp11-.Ltmp9                  #   Call between .Ltmp9 and .Ltmp11
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp11-.Lfunc_begin0           # >> Call Site 6 <<
	.word	.Ltmp12-.Ltmp11                 #   Call between .Ltmp11 and .Ltmp12
	.word	.Ltmp13-.Lfunc_begin0           #     jumps to .Ltmp13
	.byte	0                               #   On action: cleanup
	.word	.Ltmp12-.Lfunc_begin0           # >> Call Site 7 <<
	.word	.Ltmp14-.Ltmp12                 #   Call between .Ltmp12 and .Ltmp14
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp14-.Lfunc_begin0           # >> Call Site 8 <<
	.word	.Ltmp15-.Ltmp14                 #   Call between .Ltmp14 and .Ltmp15
	.word	.Ltmp16-.Lfunc_begin0           #     jumps to .Ltmp16
	.byte	0                               #   On action: cleanup
	.word	.Ltmp17-.Lfunc_begin0           # >> Call Site 9 <<
	.word	.Ltmp18-.Ltmp17                 #   Call between .Ltmp17 and .Ltmp18
	.word	.Ltmp19-.Lfunc_begin0           #     jumps to .Ltmp19
	.byte	0                               #   On action: cleanup
	.word	.Ltmp20-.Lfunc_begin0           # >> Call Site 10 <<
	.word	.Ltmp37-.Ltmp20                 #   Call between .Ltmp20 and .Ltmp37
	.word	.Ltmp38-.Lfunc_begin0           #     jumps to .Ltmp38
	.byte	0                               #   On action: cleanup
	.word	.Ltmp39-.Lfunc_begin0           # >> Call Site 11 <<
	.word	.Ltmp40-.Ltmp39                 #   Call between .Ltmp39 and .Ltmp40
	.word	.Ltmp41-.Lfunc_begin0           #     jumps to .Ltmp41
	.byte	0                               #   On action: cleanup
	.word	.Ltmp42-.Lfunc_begin0           # >> Call Site 12 <<
	.word	.Ltmp43-.Ltmp42                 #   Call between .Ltmp42 and .Ltmp43
	.word	.Ltmp49-.Lfunc_begin0           #     jumps to .Ltmp49
	.byte	0                               #   On action: cleanup
	.word	.Ltmp44-.Lfunc_begin0           # >> Call Site 13 <<
	.word	.Ltmp45-.Ltmp44                 #   Call between .Ltmp44 and .Ltmp45
	.word	.Ltmp46-.Lfunc_begin0           #     jumps to .Ltmp46
	.byte	0                               #   On action: cleanup
	.word	.Ltmp47-.Lfunc_begin0           # >> Call Site 14 <<
	.word	.Ltmp48-.Ltmp47                 #   Call between .Ltmp47 and .Ltmp48
	.word	.Ltmp49-.Lfunc_begin0           #     jumps to .Ltmp49
	.byte	0                               #   On action: cleanup
	.word	.Ltmp50-.Lfunc_begin0           # >> Call Site 15 <<
	.word	.Ltmp51-.Ltmp50                 #   Call between .Ltmp50 and .Ltmp51
	.word	.Ltmp52-.Lfunc_begin0           #     jumps to .Ltmp52
	.byte	0                               #   On action: cleanup
	.word	.Ltmp53-.Lfunc_begin0           # >> Call Site 16 <<
	.word	.Ltmp58-.Ltmp53                 #   Call between .Ltmp53 and .Ltmp58
	.word	.Ltmp59-.Lfunc_begin0           #     jumps to .Ltmp59
	.byte	0                               #   On action: cleanup
	.word	.Ltmp60-.Lfunc_begin0           # >> Call Site 17 <<
	.word	.Ltmp61-.Ltmp60                 #   Call between .Ltmp60 and .Ltmp61
	.word	.Ltmp62-.Lfunc_begin0           #     jumps to .Ltmp62
	.byte	0                               #   On action: cleanup
	.word	.Ltmp63-.Lfunc_begin0           # >> Call Site 18 <<
	.word	.Ltmp64-.Ltmp63                 #   Call between .Ltmp63 and .Ltmp64
	.word	.Ltmp65-.Lfunc_begin0           #     jumps to .Ltmp65
	.byte	0                               #   On action: cleanup
	.word	.Ltmp66-.Lfunc_begin0           # >> Call Site 19 <<
	.word	.Ltmp67-.Ltmp66                 #   Call between .Ltmp66 and .Ltmp67
	.word	.Ltmp68-.Lfunc_begin0           #     jumps to .Ltmp68
	.byte	0                               #   On action: cleanup
	.word	.Ltmp71-.Lfunc_begin0           # >> Call Site 20 <<
	.word	.Ltmp70-.Ltmp71                 #   Call between .Ltmp71 and .Ltmp70
	.word	.Ltmp73-.Lfunc_begin0           #     jumps to .Ltmp73
	.byte	0                               #   On action: cleanup
	.word	.Ltmp74-.Lfunc_begin0           # >> Call Site 21 <<
	.word	.Ltmp77-.Ltmp74                 #   Call between .Ltmp74 and .Ltmp77
	.word	.Ltmp78-.Lfunc_begin0           #     jumps to .Ltmp78
	.byte	0                               #   On action: cleanup
	.word	.Ltmp79-.Lfunc_begin0           # >> Call Site 22 <<
	.word	.Ltmp80-.Ltmp79                 #   Call between .Ltmp79 and .Ltmp80
	.word	.Ltmp86-.Lfunc_begin0           #     jumps to .Ltmp86
	.byte	0                               #   On action: cleanup
	.word	.Ltmp81-.Lfunc_begin0           # >> Call Site 23 <<
	.word	.Ltmp82-.Ltmp81                 #   Call between .Ltmp81 and .Ltmp82
	.word	.Ltmp83-.Lfunc_begin0           #     jumps to .Ltmp83
	.byte	0                               #   On action: cleanup
	.word	.Ltmp84-.Lfunc_begin0           # >> Call Site 24 <<
	.word	.Ltmp85-.Ltmp84                 #   Call between .Ltmp84 and .Ltmp85
	.word	.Ltmp86-.Lfunc_begin0           #     jumps to .Ltmp86
	.byte	0                               #   On action: cleanup
	.word	.Ltmp87-.Lfunc_begin0           # >> Call Site 25 <<
	.word	.Ltmp88-.Ltmp87                 #   Call between .Ltmp87 and .Ltmp88
	.word	.Ltmp89-.Lfunc_begin0           #     jumps to .Ltmp89
	.byte	0                               #   On action: cleanup
	.word	.Ltmp90-.Lfunc_begin0           # >> Call Site 26 <<
	.word	.Ltmp91-.Ltmp90                 #   Call between .Ltmp90 and .Ltmp91
	.word	.Ltmp92-.Lfunc_begin0           #     jumps to .Ltmp92
	.byte	0                               #   On action: cleanup
	.word	.Ltmp93-.Lfunc_begin0           # >> Call Site 27 <<
	.word	.Ltmp94-.Ltmp93                 #   Call between .Ltmp93 and .Ltmp94
	.word	.Ltmp95-.Lfunc_begin0           #     jumps to .Ltmp95
	.byte	0                               #   On action: cleanup
	.word	.Ltmp96-.Lfunc_begin0           # >> Call Site 28 <<
	.word	.Ltmp97-.Ltmp96                 #   Call between .Ltmp96 and .Ltmp97
	.word	.Ltmp98-.Lfunc_begin0           #     jumps to .Ltmp98
	.byte	0                               #   On action: cleanup
	.word	.Ltmp99-.Lfunc_begin0           # >> Call Site 29 <<
	.word	.Ltmp100-.Ltmp99                #   Call between .Ltmp99 and .Ltmp100
	.word	.Ltmp101-.Lfunc_begin0          #     jumps to .Ltmp101
	.byte	0                               #   On action: cleanup
	.word	.Ltmp102-.Lfunc_begin0          # >> Call Site 30 <<
	.word	.Ltmp103-.Ltmp102               #   Call between .Ltmp102 and .Ltmp103
	.word	.Ltmp104-.Lfunc_begin0          #     jumps to .Ltmp104
	.byte	0                               #   On action: cleanup
	.word	.Ltmp105-.Lfunc_begin0          # >> Call Site 31 <<
	.word	.Ltmp106-.Ltmp105               #   Call between .Ltmp105 and .Ltmp106
	.word	.Ltmp107-.Lfunc_begin0          #     jumps to .Ltmp107
	.byte	0                               #   On action: cleanup
	.word	.Ltmp108-.Lfunc_begin0          # >> Call Site 32 <<
	.word	.Ltmp109-.Ltmp108               #   Call between .Ltmp108 and .Ltmp109
	.word	.Ltmp110-.Lfunc_begin0          #     jumps to .Ltmp110
	.byte	0                               #   On action: cleanup
	.word	.Ltmp111-.Lfunc_begin0          # >> Call Site 33 <<
	.word	.Ltmp112-.Ltmp111               #   Call between .Ltmp111 and .Ltmp112
	.word	.Ltmp113-.Lfunc_begin0          #     jumps to .Ltmp113
	.byte	0                               #   On action: cleanup
	.word	.Ltmp114-.Lfunc_begin0          # >> Call Site 34 <<
	.word	.Ltmp115-.Ltmp114               #   Call between .Ltmp114 and .Ltmp115
	.word	.Ltmp116-.Lfunc_begin0          #     jumps to .Ltmp116
	.byte	0                               #   On action: cleanup
	.word	.Ltmp117-.Lfunc_begin0          # >> Call Site 35 <<
	.word	.Ltmp122-.Ltmp117               #   Call between .Ltmp117 and .Ltmp122
	.word	.Ltmp123-.Lfunc_begin0          #     jumps to .Ltmp123
	.byte	0                               #   On action: cleanup
	.word	.Ltmp124-.Lfunc_begin0          # >> Call Site 36 <<
	.word	.Ltmp125-.Ltmp124               #   Call between .Ltmp124 and .Ltmp125
	.word	.Ltmp126-.Lfunc_begin0          #     jumps to .Ltmp126
	.byte	0                               #   On action: cleanup
	.word	.Ltmp127-.Lfunc_begin0          # >> Call Site 37 <<
	.word	.Ltmp134-.Ltmp127               #   Call between .Ltmp127 and .Ltmp134
	.word	.Ltmp135-.Lfunc_begin0          #     jumps to .Ltmp135
	.byte	0                               #   On action: cleanup
	.word	.Ltmp136-.Lfunc_begin0          # >> Call Site 38 <<
	.word	.Ltmp137-.Ltmp136               #   Call between .Ltmp136 and .Ltmp137
	.word	.Ltmp138-.Lfunc_begin0          #     jumps to .Ltmp138
	.byte	0                               #   On action: cleanup
	.word	.Ltmp139-.Lfunc_begin0          # >> Call Site 39 <<
	.word	.Ltmp144-.Ltmp139               #   Call between .Ltmp139 and .Ltmp144
	.word	.Ltmp145-.Lfunc_begin0          #     jumps to .Ltmp145
	.byte	0                               #   On action: cleanup
	.word	.Ltmp144-.Lfunc_begin0          # >> Call Site 40 <<
	.word	.Ltmp146-.Ltmp144               #   Call between .Ltmp144 and .Ltmp146
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp146-.Lfunc_begin0          # >> Call Site 41 <<
	.word	.Ltmp147-.Ltmp146               #   Call between .Ltmp146 and .Ltmp147
	.word	.Ltmp148-.Lfunc_begin0          #     jumps to .Ltmp148
	.byte	0                               #   On action: cleanup
	.word	.Ltmp147-.Lfunc_begin0          # >> Call Site 42 <<
	.word	.Ltmp149-.Ltmp147               #   Call between .Ltmp147 and .Ltmp149
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp149-.Lfunc_begin0          # >> Call Site 43 <<
	.word	.Ltmp150-.Ltmp149               #   Call between .Ltmp149 and .Ltmp150
	.word	.Ltmp151-.Lfunc_begin0          #     jumps to .Ltmp151
	.byte	0                               #   On action: cleanup
	.word	.Ltmp152-.Lfunc_begin0          # >> Call Site 44 <<
	.word	.Ltmp153-.Ltmp152               #   Call between .Ltmp152 and .Ltmp153
	.word	.Ltmp154-.Lfunc_begin0          #     jumps to .Ltmp154
	.byte	0                               #   On action: cleanup
	.word	.Ltmp155-.Lfunc_begin0          # >> Call Site 45 <<
	.word	.Ltmp164-.Ltmp155               #   Call between .Ltmp155 and .Ltmp164
	.word	.Ltmp165-.Lfunc_begin0          #     jumps to .Ltmp165
	.byte	0                               #   On action: cleanup
	.word	.Ltmp164-.Lfunc_begin0          # >> Call Site 46 <<
	.word	.Lfunc_end0-.Ltmp164            #   Call between .Ltmp164 and .Lfunc_end0
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt6localeC2I1PIcEEERKS_PT_,"axG",@progbits,_ZNSt6localeC2I1PIcEEERKS_PT_,comdat
	.weak	_ZNSt6localeC2I1PIcEEERKS_PT_   # -- Begin function _ZNSt6localeC2I1PIcEEERKS_PT_
	.p2align	1
	.type	_ZNSt6localeC2I1PIcEEERKS_PT_,@function
_ZNSt6localeC2I1PIcEEERKS_PT_:          # @_ZNSt6localeC2I1PIcEEERKS_PT_
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception1
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	sw	s2, 0(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	mv	s2, a2
	mv	s1, a1
	mv	s0, a0
	li	a0, 20
	call	_Znwj
	lw	a1, 0(s1)
	mv	s1, a0
.Ltmp166:
	li	a2, 1
	call	_ZNSt6locale5_ImplC1ERKS0_j
.Ltmp167:
# %bb.1:
	sw	s1, 0(s0)
.Ltmp169:
	lui	a0, %hi(_ZNSt8numpunctIcE2idE)
	addi	a1, a0, %lo(_ZNSt8numpunctIcE2idE)
	mv	a0, s1
	mv	a2, s2
	call	_ZNSt6locale5_Impl16_M_install_facetEPKNS_2idEPKNS_5facetE
.Ltmp170:
# %bb.2:
	lw	a0, 0(s0)
	lw	a1, 16(a0)
	lw	a0, 0(a1)
	beqz	a0, .LBB1_4
# %bb.3:
	call	_ZdaPv
	lw	a0, 0(s0)
	lw	a1, 16(a0)
.LBB1_4:
	sw	zero, 0(a1)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB1_5:
.Ltmp171:
	call	__cxa_begin_catch
	lw	a0, 0(s0)
	call	_ZNSt6locale5_Impl19_M_remove_referenceEv
.Ltmp172:
	call	__cxa_rethrow
.Ltmp173:
# %bb.6:
.LBB1_7:
.Ltmp174:
	mv	s0, a0
.Ltmp175:
	call	__cxa_end_catch
.Ltmp176:
	j	.LBB1_10
.LBB1_8:
.Ltmp177:
	call	__clang_call_terminate
.LBB1_9:
.Ltmp168:
	mv	s0, a0
	mv	a0, s1
	call	_ZdlPv
.LBB1_10:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end1:
	.size	_ZNSt6localeC2I1PIcEEERKS_PT_, .Lfunc_end1-_ZNSt6localeC2I1PIcEEERKS_PT_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6localeC2I1PIcEEERKS_PT_,"aG",@progbits,_ZNSt6localeC2I1PIcEEERKS_PT_,comdat
	.p2align	2, 0x0
GCC_except_table1:
.Lexception1:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.word	.Lfunc_begin1-.Lfunc_begin1     # >> Call Site 1 <<
	.word	.Ltmp166-.Lfunc_begin1          #   Call between .Lfunc_begin1 and .Ltmp166
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp166-.Lfunc_begin1          # >> Call Site 2 <<
	.word	.Ltmp167-.Ltmp166               #   Call between .Ltmp166 and .Ltmp167
	.word	.Ltmp168-.Lfunc_begin1          #     jumps to .Ltmp168
	.byte	0                               #   On action: cleanup
	.word	.Ltmp169-.Lfunc_begin1          # >> Call Site 3 <<
	.word	.Ltmp170-.Ltmp169               #   Call between .Ltmp169 and .Ltmp170
	.word	.Ltmp171-.Lfunc_begin1          #     jumps to .Ltmp171
	.byte	1                               #   On action: 1
	.word	.Ltmp170-.Lfunc_begin1          # >> Call Site 4 <<
	.word	.Ltmp172-.Ltmp170               #   Call between .Ltmp170 and .Ltmp172
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp172-.Lfunc_begin1          # >> Call Site 5 <<
	.word	.Ltmp173-.Ltmp172               #   Call between .Ltmp172 and .Ltmp173
	.word	.Ltmp174-.Lfunc_begin1          #     jumps to .Ltmp174
	.byte	0                               #   On action: cleanup
	.word	.Ltmp175-.Lfunc_begin1          # >> Call Site 6 <<
	.word	.Ltmp176-.Ltmp175               #   Call between .Ltmp175 and .Ltmp176
	.word	.Ltmp177-.Lfunc_begin1          #     jumps to .Ltmp177
	.byte	1                               #   On action: 1
	.word	.Ltmp176-.Lfunc_begin1          # >> Call Site 7 <<
	.word	.Lfunc_end1-.Ltmp176            #   Call between .Ltmp176 and .Lfunc_end1
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end1:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase0:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSsD2Ev,"axG",@progbits,_ZNSsD2Ev,comdat
	.weak	_ZNSsD2Ev                       # -- Begin function _ZNSsD2Ev
	.p2align	1
	.type	_ZNSsD2Ev,@function
_ZNSsD2Ev:                              # @_ZNSsD2Ev
	.cfi_startproc
# %bb.0:
	lw	a1, 0(a0)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, a2, .LBB2_2
.LBB2_1:
	ret
.LBB2_2:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB2_4
# %bb.3:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB2_5
.LBB2_4:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB2_5:
	bgtz	a2, .LBB2_1
# %bb.6:
	tail	_ZdlPv
.Lfunc_end2:
	.size	_ZNSsD2Ev, .Lfunc_end2-_ZNSsD2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt6localeC2I1PIwEEERKS_PT_,"axG",@progbits,_ZNSt6localeC2I1PIwEEERKS_PT_,comdat
	.weak	_ZNSt6localeC2I1PIwEEERKS_PT_   # -- Begin function _ZNSt6localeC2I1PIwEEERKS_PT_
	.p2align	1
	.type	_ZNSt6localeC2I1PIwEEERKS_PT_,@function
_ZNSt6localeC2I1PIwEEERKS_PT_:          # @_ZNSt6localeC2I1PIwEEERKS_PT_
.Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception2
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	sw	s2, 0(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	mv	s2, a2
	mv	s1, a1
	mv	s0, a0
	li	a0, 20
	call	_Znwj
	lw	a1, 0(s1)
	mv	s1, a0
.Ltmp178:
	li	a2, 1
	call	_ZNSt6locale5_ImplC1ERKS0_j
.Ltmp179:
# %bb.1:
	sw	s1, 0(s0)
.Ltmp181:
	lui	a0, %hi(_ZNSt8numpunctIwE2idE)
	addi	a1, a0, %lo(_ZNSt8numpunctIwE2idE)
	mv	a0, s1
	mv	a2, s2
	call	_ZNSt6locale5_Impl16_M_install_facetEPKNS_2idEPKNS_5facetE
.Ltmp182:
# %bb.2:
	lw	a0, 0(s0)
	lw	a1, 16(a0)
	lw	a0, 0(a1)
	beqz	a0, .LBB3_4
# %bb.3:
	call	_ZdaPv
	lw	a0, 0(s0)
	lw	a1, 16(a0)
.LBB3_4:
	sw	zero, 0(a1)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB3_5:
.Ltmp183:
	call	__cxa_begin_catch
	lw	a0, 0(s0)
	call	_ZNSt6locale5_Impl19_M_remove_referenceEv
.Ltmp184:
	call	__cxa_rethrow
.Ltmp185:
# %bb.6:
.LBB3_7:
.Ltmp186:
	mv	s0, a0
.Ltmp187:
	call	__cxa_end_catch
.Ltmp188:
	j	.LBB3_10
.LBB3_8:
.Ltmp189:
	call	__clang_call_terminate
.LBB3_9:
.Ltmp180:
	mv	s0, a0
	mv	a0, s1
	call	_ZdlPv
.LBB3_10:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end3:
	.size	_ZNSt6localeC2I1PIwEEERKS_PT_, .Lfunc_end3-_ZNSt6localeC2I1PIwEEERKS_PT_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6localeC2I1PIwEEERKS_PT_,"aG",@progbits,_ZNSt6localeC2I1PIwEEERKS_PT_,comdat
	.p2align	2, 0x0
GCC_except_table3:
.Lexception2:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.word	.Lfunc_begin2-.Lfunc_begin2     # >> Call Site 1 <<
	.word	.Ltmp178-.Lfunc_begin2          #   Call between .Lfunc_begin2 and .Ltmp178
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp178-.Lfunc_begin2          # >> Call Site 2 <<
	.word	.Ltmp179-.Ltmp178               #   Call between .Ltmp178 and .Ltmp179
	.word	.Ltmp180-.Lfunc_begin2          #     jumps to .Ltmp180
	.byte	0                               #   On action: cleanup
	.word	.Ltmp181-.Lfunc_begin2          # >> Call Site 3 <<
	.word	.Ltmp182-.Ltmp181               #   Call between .Ltmp181 and .Ltmp182
	.word	.Ltmp183-.Lfunc_begin2          #     jumps to .Ltmp183
	.byte	1                               #   On action: 1
	.word	.Ltmp182-.Lfunc_begin2          # >> Call Site 4 <<
	.word	.Ltmp184-.Ltmp182               #   Call between .Ltmp182 and .Ltmp184
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp184-.Lfunc_begin2          # >> Call Site 5 <<
	.word	.Ltmp185-.Ltmp184               #   Call between .Ltmp184 and .Ltmp185
	.word	.Ltmp186-.Lfunc_begin2          #     jumps to .Ltmp186
	.byte	0                               #   On action: cleanup
	.word	.Ltmp187-.Lfunc_begin2          # >> Call Site 6 <<
	.word	.Ltmp188-.Ltmp187               #   Call between .Ltmp187 and .Ltmp188
	.word	.Ltmp189-.Lfunc_begin2          #     jumps to .Ltmp189
	.byte	1                               #   On action: 1
	.word	.Ltmp188-.Lfunc_begin2          # >> Call Site 7 <<
	.word	.Lfunc_end3-.Ltmp188            #   Call between .Ltmp188 and .Lfunc_end3
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end2:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase1:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt6localeC2I2UpEERKS_PT_,"axG",@progbits,_ZNSt6localeC2I2UpEERKS_PT_,comdat
	.weak	_ZNSt6localeC2I2UpEERKS_PT_     # -- Begin function _ZNSt6localeC2I2UpEERKS_PT_
	.p2align	1
	.type	_ZNSt6localeC2I2UpEERKS_PT_,@function
_ZNSt6localeC2I2UpEERKS_PT_:            # @_ZNSt6localeC2I2UpEERKS_PT_
.Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception3
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	sw	s2, 0(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	mv	s2, a2
	mv	s1, a1
	mv	s0, a0
	li	a0, 20
	call	_Znwj
	lw	a1, 0(s1)
	mv	s1, a0
.Ltmp190:
	li	a2, 1
	call	_ZNSt6locale5_ImplC1ERKS0_j
.Ltmp191:
# %bb.1:
	sw	s1, 0(s0)
.Ltmp193:
	lui	a0, %hi(_ZNSt7collateIcE2idE)
	addi	a1, a0, %lo(_ZNSt7collateIcE2idE)
	mv	a0, s1
	mv	a2, s2
	call	_ZNSt6locale5_Impl16_M_install_facetEPKNS_2idEPKNS_5facetE
.Ltmp194:
# %bb.2:
	lw	a0, 0(s0)
	lw	a1, 16(a0)
	lw	a0, 0(a1)
	beqz	a0, .LBB4_4
# %bb.3:
	call	_ZdaPv
	lw	a0, 0(s0)
	lw	a1, 16(a0)
.LBB4_4:
	sw	zero, 0(a1)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB4_5:
.Ltmp195:
	call	__cxa_begin_catch
	lw	a0, 0(s0)
	call	_ZNSt6locale5_Impl19_M_remove_referenceEv
.Ltmp196:
	call	__cxa_rethrow
.Ltmp197:
# %bb.6:
.LBB4_7:
.Ltmp198:
	mv	s0, a0
.Ltmp199:
	call	__cxa_end_catch
.Ltmp200:
	j	.LBB4_10
.LBB4_8:
.Ltmp201:
	call	__clang_call_terminate
.LBB4_9:
.Ltmp192:
	mv	s0, a0
	mv	a0, s1
	call	_ZdlPv
.LBB4_10:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end4:
	.size	_ZNSt6localeC2I2UpEERKS_PT_, .Lfunc_end4-_ZNSt6localeC2I2UpEERKS_PT_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6localeC2I2UpEERKS_PT_,"aG",@progbits,_ZNSt6localeC2I2UpEERKS_PT_,comdat
	.p2align	2, 0x0
GCC_except_table4:
.Lexception3:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.word	.Lfunc_begin3-.Lfunc_begin3     # >> Call Site 1 <<
	.word	.Ltmp190-.Lfunc_begin3          #   Call between .Lfunc_begin3 and .Ltmp190
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp190-.Lfunc_begin3          # >> Call Site 2 <<
	.word	.Ltmp191-.Ltmp190               #   Call between .Ltmp190 and .Ltmp191
	.word	.Ltmp192-.Lfunc_begin3          #     jumps to .Ltmp192
	.byte	0                               #   On action: cleanup
	.word	.Ltmp193-.Lfunc_begin3          # >> Call Site 3 <<
	.word	.Ltmp194-.Ltmp193               #   Call between .Ltmp193 and .Ltmp194
	.word	.Ltmp195-.Lfunc_begin3          #     jumps to .Ltmp195
	.byte	1                               #   On action: 1
	.word	.Ltmp194-.Lfunc_begin3          # >> Call Site 4 <<
	.word	.Ltmp196-.Ltmp194               #   Call between .Ltmp194 and .Ltmp196
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp196-.Lfunc_begin3          # >> Call Site 5 <<
	.word	.Ltmp197-.Ltmp196               #   Call between .Ltmp196 and .Ltmp197
	.word	.Ltmp198-.Lfunc_begin3          #     jumps to .Ltmp198
	.byte	0                               #   On action: cleanup
	.word	.Ltmp199-.Lfunc_begin3          # >> Call Site 6 <<
	.word	.Ltmp200-.Ltmp199               #   Call between .Ltmp199 and .Ltmp200
	.word	.Ltmp201-.Lfunc_begin3          #     jumps to .Ltmp201
	.byte	1                               #   On action: 1
	.word	.Ltmp200-.Lfunc_begin3          # >> Call Site 7 <<
	.word	.Lfunc_end4-.Ltmp200            #   Call between .Ltmp200 and .Lfunc_end4
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end3:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase2:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_,"axG",@progbits,_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_,comdat
	.weak	_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_ # -- Begin function _ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_
	.p2align	1
	.type	_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_,@function
_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_: # @_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_
.Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception4
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	mv	s3, a1
	mv	s1, a0
	addi	a0, sp, 12
	mv	a1, a2
	call	_ZNSt6localeC1ERKS_
	addi	a0, sp, 24
	addi	a1, sp, 12
	call	_ZNSt6localeC1ERKS_
	addi	a0, sp, 16
	addi	a1, sp, 24
	call	_ZNSt6localeC1ERKS_
	addi	a0, sp, 24
	call	_ZNSt6localeD1Ev
	beq	s1, s3, .LBB5_7
# %bb.1:
	sub	a0, s3, s1
	srai	a0, a0, 2
	beqz	a0, .LBB5_3
# %bb.2:
	srli	a1, a0, 1
	or	a0, a0, a1
	srli	a1, a0, 2
	or	a0, a0, a1
	srli	a1, a0, 4
	or	a0, a0, a1
	srli	a1, a0, 8
	or	a0, a0, a1
	srli	a1, a0, 16
	or	a0, a0, a1
	not	a0, a0
	srli	a1, a0, 1
	lui	a2, 349525
	addi	a2, a2, 1365
	and	a1, a1, a2
	sub	a0, a0, a1
	lui	a1, 209715
	addi	a1, a1, 819
	and	a2, a0, a1
	srli	a0, a0, 2
	and	a0, a0, a1
	add	a0, a0, a2
	srli	a1, a0, 4
	add	a0, a0, a1
	lui	a1, 61681
	addi	a1, a1, -241
	and	a0, a0, a1
	lui	a1, 4112
	addi	a1, a1, 257
	mul	a0, a0, a1
	srli	a0, a0, 24
	j	.LBB5_4
.LBB5_3:
	li	a0, 32
.LBB5_4:
	slli	a0, a0, 1
	li	s0, 62
	sub	s0, s0, a0
	addi	a0, sp, 24
	addi	a1, sp, 16
	addi	s2, sp, 24
	call	_ZNSt6localeC1ERKS_
.Ltmp202:
	addi	a3, sp, 24
	mv	a0, s1
	mv	a1, s3
	mv	a2, s0
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_
.Ltmp203:
# %bb.5:
	addi	a0, sp, 24
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 20
	addi	a1, sp, 16
	addi	s2, sp, 20
	call	_ZNSt6localeC1ERKS_
.Ltmp205:
	addi	a2, sp, 20
	mv	a0, s1
	mv	a1, s3
	call	_ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
.Ltmp206:
# %bb.6:
	addi	a0, sp, 20
	call	_ZNSt6localeD1Ev
.LBB5_7:
	addi	a0, sp, 16
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 12
	call	_ZNSt6localeD1Ev
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB5_8:
.Ltmp207:
	j	.LBB5_10
.LBB5_9:
.Ltmp204:
.LBB5_10:
	mv	s0, a0
	mv	a0, s2
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 16
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 12
	call	_ZNSt6localeD1Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end5:
	.size	_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_, .Lfunc_end5-_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_
	.cfi_endproc
	.section	.gcc_except_table._ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_,"aG",@progbits,_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_,comdat
	.p2align	2, 0x0
GCC_except_table5:
.Lexception4:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.word	.Ltmp202-.Lfunc_begin4          # >> Call Site 1 <<
	.word	.Ltmp203-.Ltmp202               #   Call between .Ltmp202 and .Ltmp203
	.word	.Ltmp204-.Lfunc_begin4          #     jumps to .Ltmp204
	.byte	0                               #   On action: cleanup
	.word	.Ltmp205-.Lfunc_begin4          # >> Call Site 2 <<
	.word	.Ltmp206-.Ltmp205               #   Call between .Ltmp205 and .Ltmp206
	.word	.Ltmp207-.Lfunc_begin4          #     jumps to .Ltmp207
	.byte	0                               #   On action: cleanup
	.word	.Ltmp206-.Lfunc_begin4          # >> Call Site 3 <<
	.word	.Lfunc_end5-.Ltmp206            #   Call between .Ltmp206 and .Lfunc_end5
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end4:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E,"axG",@progbits,_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E,comdat
	.weak	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E # -- Begin function _ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E
	.p2align	1
	.type	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E,@function
_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E: # @_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E
.Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception5
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	mv	s5, a2
	mv	s2, a1
	mv	s6, a0
	addi	a0, sp, 4
	mv	a1, s6
	call	_ZNSo6sentryC1ERSo
	lbu	a0, 4(sp)
	beqz	a0, .LBB6_14
# %bb.1:
	mv	a0, s5
	call	strlen
	lw	a1, 0(s6)
	lw	a1, -12(a1)
	mv	s3, a0
	add	a1, a1, s6
	addi	a1, a1, 108
	mv	a0, sp
	call	_ZNSt6localeC1ERKS_
	lui	a0, %hi(_ZNSt8time_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE2idE)
	addi	a0, a0, %lo(_ZNSt8time_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE2idE)
	call	_ZNKSt6locale2id5_M_idEv
	lw	a1, 0(sp)
	lw	a1, 4(a1)
	slli	a0, a0, 2
	add	a0, a0, a1
	lw	s4, 0(a0)
	beqz	s4, .LBB6_21
# %bb.2:
	mv	a0, sp
	call	_ZNSt6localeD1Ev
	lw	a0, 0(s6)
	lw	s0, -12(a0)
	add	s0, s0, s6
	lbu	a0, 117(s0)
	lw	s1, 120(s0)
	beqz	a0, .LBB6_4
# %bb.3:
	lbu	a4, 116(s0)
	j	.LBB6_11
.LBB6_4:
	lw	s7, 124(s0)
	beqz	s7, .LBB6_23
# %bb.5:
	lbu	a0, 28(s7)
	beqz	a0, .LBB6_7
# %bb.6:
	lbu	a4, 61(s7)
	j	.LBB6_10
.LBB6_7:
.Ltmp208:
	mv	a0, s7
	call	_ZNKSt5ctypeIcE13_M_widen_initEv
.Ltmp209:
# %bb.8:
	lw	a0, 0(s7)
	lw	a2, 24(a0)
.Ltmp210:
	li	a1, 32
	mv	a0, s7
	jalr	a2
.Ltmp211:
# %bb.9:
	mv	a4, a0
.LBB6_10:
	sb	a4, 116(s0)
	li	a0, 1
	sb	a0, 117(s0)
.LBB6_11:
	add	a7, s5, s3
	seqz	a2, s1
.Ltmp212:
	mv	a0, s4
	mv	a1, s1
	mv	a3, s0
	mv	a5, s2
	mv	a6, s5
	call	_ZNKSt8time_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE3putES3_RSt8ios_basecPK2tmPKcSB_
.Ltmp213:
# %bb.12:
	andi	a0, a1, 255
	beqz	a0, .LBB6_14
# %bb.13:
	lw	a0, 0(s6)
	lw	a0, -12(a0)
	add	a0, a0, s6
	lw	a1, 20(a0)
	ori	a1, a1, 1
.Ltmp214:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.Ltmp215:
.LBB6_14:
	lw	s0, 8(sp)
	lw	a0, 0(s0)
	lw	a0, -12(a0)
	add	s0, s0, a0
	lbu	a0, 13(s0)
	andi	a0, a0, 32
	beqz	a0, .LBB6_20
# %bb.15:
	call	_ZSt18uncaught_exceptionv
	bnez	a0, .LBB6_20
# %bb.16:
	lw	a0, 120(s0)
	beqz	a0, .LBB6_20
# %bb.17:
	lw	a1, 0(a0)
	lw	a1, 24(a1)
.Ltmp236:
	jalr	a1
.Ltmp237:
# %bb.18:
	li	a1, -1
	bne	a0, a1, .LBB6_20
# %bb.19:
	lw	a0, 8(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a0, a0, a1
	lw	a1, 20(a0)
	ori	a1, a1, 1
.Ltmp238:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.Ltmp239:
.LBB6_20:
	mv	a0, s6
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB6_21:
.Ltmp219:
	call	_ZSt16__throw_bad_castv
.Ltmp220:
# %bb.22:
.LBB6_23:
.Ltmp216:
	call	_ZSt16__throw_bad_castv
.Ltmp217:
# %bb.24:
.LBB6_25:
.Ltmp240:
	call	__clang_call_terminate
.LBB6_26:
.Ltmp221:
	mv	s0, a1
	mv	s1, a0
	mv	a0, sp
	call	_ZNSt6localeD1Ev
	j	.LBB6_28
.LBB6_27:
.Ltmp218:
	mv	s0, a1
	mv	s1, a0
.LBB6_28:
	mv	a0, s1
	call	__cxa_begin_catch
	lw	a0, 0(s6)
	lw	a0, -12(a0)
	add	a0, a0, s6
	lw	a1, 20(a0)
	ori	a1, a1, 1
	li	a2, 2
	sw	a1, 20(a0)
	beq	s0, a2, .LBB6_31
# %bb.29:
	lbu	a0, 16(a0)
	andi	a0, a0, 1
	bnez	a0, .LBB6_33
# %bb.30:
.Ltmp227:
	call	__cxa_end_catch
.Ltmp228:
	j	.LBB6_14
.LBB6_31:
.Ltmp230:
	call	__cxa_rethrow
.Ltmp231:
# %bb.32:
.LBB6_33:
.Ltmp222:
	call	__cxa_rethrow
.Ltmp223:
# %bb.34:
.LBB6_35:
.Ltmp224:
	mv	s0, a0
.Ltmp225:
	call	__cxa_end_catch
.Ltmp226:
	j	.LBB6_39
.LBB6_36:
.Ltmp232:
	mv	s0, a0
.Ltmp233:
	call	__cxa_end_catch
.Ltmp234:
	j	.LBB6_39
.LBB6_37:
.Ltmp235:
	call	__clang_call_terminate
.LBB6_38:
.Ltmp229:
	mv	s0, a0
.LBB6_39:
	addi	a0, sp, 4
	call	_ZNSo6sentryD2Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end6:
	.size	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E, .Lfunc_end6-_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E
	.cfi_endproc
	.section	.gcc_except_table._ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E,"aG",@progbits,_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E,comdat
	.p2align	2, 0x0
GCC_except_table6:
.Lexception5:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase3-.Lttbaseref3
.Lttbaseref3:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.word	.Lfunc_begin5-.Lfunc_begin5     # >> Call Site 1 <<
	.word	.Ltmp208-.Lfunc_begin5          #   Call between .Lfunc_begin5 and .Ltmp208
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp208-.Lfunc_begin5          # >> Call Site 2 <<
	.word	.Ltmp213-.Ltmp208               #   Call between .Ltmp208 and .Ltmp213
	.word	.Ltmp218-.Lfunc_begin5          #     jumps to .Ltmp218
	.byte	3                               #   On action: 2
	.word	.Ltmp214-.Lfunc_begin5          # >> Call Site 3 <<
	.word	.Ltmp215-.Ltmp214               #   Call between .Ltmp214 and .Ltmp215
	.word	.Ltmp229-.Lfunc_begin5          #     jumps to .Ltmp229
	.byte	0                               #   On action: cleanup
	.word	.Ltmp236-.Lfunc_begin5          # >> Call Site 4 <<
	.word	.Ltmp239-.Ltmp236               #   Call between .Ltmp236 and .Ltmp239
	.word	.Ltmp240-.Lfunc_begin5          #     jumps to .Ltmp240
	.byte	1                               #   On action: 1
	.word	.Ltmp219-.Lfunc_begin5          # >> Call Site 5 <<
	.word	.Ltmp220-.Ltmp219               #   Call between .Ltmp219 and .Ltmp220
	.word	.Ltmp221-.Lfunc_begin5          #     jumps to .Ltmp221
	.byte	3                               #   On action: 2
	.word	.Ltmp216-.Lfunc_begin5          # >> Call Site 6 <<
	.word	.Ltmp217-.Ltmp216               #   Call between .Ltmp216 and .Ltmp217
	.word	.Ltmp218-.Lfunc_begin5          #     jumps to .Ltmp218
	.byte	3                               #   On action: 2
	.word	.Ltmp217-.Lfunc_begin5          # >> Call Site 7 <<
	.word	.Ltmp227-.Ltmp217               #   Call between .Ltmp217 and .Ltmp227
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp227-.Lfunc_begin5          # >> Call Site 8 <<
	.word	.Ltmp228-.Ltmp227               #   Call between .Ltmp227 and .Ltmp228
	.word	.Ltmp229-.Lfunc_begin5          #     jumps to .Ltmp229
	.byte	0                               #   On action: cleanup
	.word	.Ltmp230-.Lfunc_begin5          # >> Call Site 9 <<
	.word	.Ltmp231-.Ltmp230               #   Call between .Ltmp230 and .Ltmp231
	.word	.Ltmp232-.Lfunc_begin5          #     jumps to .Ltmp232
	.byte	0                               #   On action: cleanup
	.word	.Ltmp222-.Lfunc_begin5          # >> Call Site 10 <<
	.word	.Ltmp223-.Ltmp222               #   Call between .Ltmp222 and .Ltmp223
	.word	.Ltmp224-.Lfunc_begin5          #     jumps to .Ltmp224
	.byte	0                               #   On action: cleanup
	.word	.Ltmp225-.Lfunc_begin5          # >> Call Site 11 <<
	.word	.Ltmp234-.Ltmp225               #   Call between .Ltmp225 and .Ltmp234
	.word	.Ltmp235-.Lfunc_begin5          #     jumps to .Ltmp235
	.byte	1                               #   On action: 1
	.word	.Ltmp234-.Lfunc_begin5          # >> Call Site 12 <<
	.word	.Lfunc_end6-.Ltmp234            #   Call between .Ltmp234 and .Lfunc_end6
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end5:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.byte	2                               # >> Action Record 2 <<
                                        #   Catch TypeInfo 2
	.byte	125                             #   Continue to action 1
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
.Ltmp347:                               # TypeInfo 2
	.word	.L_ZTIN10__cxxabiv115__forced_unwindE.DW.stub-.Ltmp347
	.word	0                               # TypeInfo 1
.Lttbase3:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E,"axG",@progbits,_ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E,comdat
	.weak	_ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E # -- Begin function _ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E
	.p2align	1
	.type	_ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E,@function
_ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E: # @_ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E
.Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception6
# %bb.0:
	addi	sp, sp, -80
	.cfi_def_cfa_offset 80
	sw	ra, 76(sp)                      # 4-byte Folded Spill
	sw	s0, 72(sp)                      # 4-byte Folded Spill
	sw	s1, 68(sp)                      # 4-byte Folded Spill
	sw	s2, 64(sp)                      # 4-byte Folded Spill
	sw	s3, 60(sp)                      # 4-byte Folded Spill
	sw	s4, 56(sp)                      # 4-byte Folded Spill
	sw	s5, 52(sp)                      # 4-byte Folded Spill
	sw	s6, 48(sp)                      # 4-byte Folded Spill
	sw	s7, 44(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	mv	s2, a2
	mv	s3, a1
	mv	s7, a0
	addi	a0, sp, 36
	mv	a1, s7
	call	_ZNSo6sentryC1ERSo
	lbu	a0, 36(sp)
	beqz	a0, .LBB7_14
# %bb.1:
	lw	a0, 0(s7)
	lw	a0, -12(a0)
	add	a0, a0, s7
	addi	a1, a0, 108
	addi	a0, sp, 32
	call	_ZNSt6localeC1ERKS_
	lui	a0, %hi(_ZNSt9money_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE2idE)
	addi	a0, a0, %lo(_ZNSt9money_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE2idE)
	call	_ZNKSt6locale2id5_M_idEv
	lw	a1, 32(sp)
	lw	a1, 4(a1)
	slli	a0, a0, 2
	add	a0, a0, a1
	lw	s4, 0(a0)
	beqz	s4, .LBB7_21
# %bb.2:
	addi	a0, sp, 32
	call	_ZNSt6localeD1Ev
	lw	a0, 0(s7)
	lw	s0, -12(a0)
	add	s0, s0, s7
	lbu	a0, 117(s0)
	lw	s5, 120(s0)
	beqz	a0, .LBB7_4
# %bb.3:
	lbu	s6, 116(s0)
	j	.LBB7_11
.LBB7_4:
	lw	s1, 124(s0)
	beqz	s1, .LBB7_23
# %bb.5:
	lbu	a0, 28(s1)
	beqz	a0, .LBB7_7
# %bb.6:
	lbu	s6, 61(s1)
	j	.LBB7_10
.LBB7_7:
.Ltmp241:
	mv	a0, s1
	call	_ZNKSt5ctypeIcE13_M_widen_initEv
.Ltmp242:
# %bb.8:
	lw	a0, 0(s1)
	lw	a2, 24(a0)
.Ltmp243:
	li	a1, 32
	mv	a0, s1
	jalr	a2
.Ltmp244:
# %bb.9:
	mv	s6, a0
.LBB7_10:
	sb	s6, 116(s0)
	li	a0, 1
	sb	a0, 117(s0)
.LBB7_11:
	lw	a1, 0(s3)
	seqz	s3, s5
	andi	s2, s2, 1
	mv	a0, sp
	call	__floatsitf
	lw	a0, 0(sp)
	lw	a1, 0(s4)
	lw	a2, 4(sp)
	lw	a3, 8(sp)
	lw	a4, 12(sp)
	lw	s1, 8(a1)
.Ltmp245:
	sw	a4, 28(sp)
	sw	a3, 24(sp)
	sw	a2, 20(sp)
	addi	a6, sp, 16
	sw	a0, 16(sp)
	mv	a0, s4
	mv	a1, s5
	mv	a2, s3
	mv	a3, s2
	mv	a4, s0
	mv	a5, s6
	jalr	s1
.Ltmp246:
# %bb.12:
	andi	a0, a1, 255
	beqz	a0, .LBB7_14
# %bb.13:
	lw	a0, 0(s7)
	lw	a0, -12(a0)
	add	a0, a0, s7
	lw	a1, 20(a0)
	ori	a1, a1, 1
.Ltmp247:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.Ltmp248:
.LBB7_14:
	lw	s0, 40(sp)
	lw	a0, 0(s0)
	lw	a0, -12(a0)
	add	s0, s0, a0
	lbu	a0, 13(s0)
	andi	a0, a0, 32
	beqz	a0, .LBB7_20
# %bb.15:
	call	_ZSt18uncaught_exceptionv
	bnez	a0, .LBB7_20
# %bb.16:
	lw	a0, 120(s0)
	beqz	a0, .LBB7_20
# %bb.17:
	lw	a1, 0(a0)
	lw	a1, 24(a1)
.Ltmp269:
	jalr	a1
.Ltmp270:
# %bb.18:
	li	a1, -1
	bne	a0, a1, .LBB7_20
# %bb.19:
	lw	a0, 40(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a0, a0, a1
	lw	a1, 20(a0)
	ori	a1, a1, 1
.Ltmp271:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.Ltmp272:
.LBB7_20:
	mv	a0, s7
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	lw	s0, 72(sp)                      # 4-byte Folded Reload
	lw	s1, 68(sp)                      # 4-byte Folded Reload
	lw	s2, 64(sp)                      # 4-byte Folded Reload
	lw	s3, 60(sp)                      # 4-byte Folded Reload
	lw	s4, 56(sp)                      # 4-byte Folded Reload
	lw	s5, 52(sp)                      # 4-byte Folded Reload
	lw	s6, 48(sp)                      # 4-byte Folded Reload
	lw	s7, 44(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 80
	ret
.LBB7_21:
.Ltmp252:
	call	_ZSt16__throw_bad_castv
.Ltmp253:
# %bb.22:
.LBB7_23:
.Ltmp249:
	call	_ZSt16__throw_bad_castv
.Ltmp250:
# %bb.24:
.LBB7_25:
.Ltmp273:
	call	__clang_call_terminate
.LBB7_26:
.Ltmp254:
	mv	s0, a1
	mv	s1, a0
	addi	a0, sp, 32
	call	_ZNSt6localeD1Ev
	j	.LBB7_28
.LBB7_27:
.Ltmp251:
	mv	s0, a1
	mv	s1, a0
.LBB7_28:
	mv	a0, s1
	call	__cxa_begin_catch
	lw	a0, 0(s7)
	lw	a0, -12(a0)
	add	a0, a0, s7
	lw	a1, 20(a0)
	ori	a1, a1, 1
	li	a2, 2
	sw	a1, 20(a0)
	beq	s0, a2, .LBB7_31
# %bb.29:
	lbu	a0, 16(a0)
	andi	a0, a0, 1
	bnez	a0, .LBB7_33
# %bb.30:
.Ltmp260:
	call	__cxa_end_catch
.Ltmp261:
	j	.LBB7_14
.LBB7_31:
.Ltmp263:
	call	__cxa_rethrow
.Ltmp264:
# %bb.32:
.LBB7_33:
.Ltmp255:
	call	__cxa_rethrow
.Ltmp256:
# %bb.34:
.LBB7_35:
.Ltmp257:
	mv	s0, a0
.Ltmp258:
	call	__cxa_end_catch
.Ltmp259:
	j	.LBB7_39
.LBB7_36:
.Ltmp265:
	mv	s0, a0
.Ltmp266:
	call	__cxa_end_catch
.Ltmp267:
	j	.LBB7_39
.LBB7_37:
.Ltmp268:
	call	__clang_call_terminate
.LBB7_38:
.Ltmp262:
	mv	s0, a0
.LBB7_39:
	addi	a0, sp, 36
	call	_ZNSo6sentryD2Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end7:
	.size	_ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E, .Lfunc_end7-_ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E
	.cfi_endproc
	.section	.gcc_except_table._ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E,"aG",@progbits,_ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E,comdat
	.p2align	2, 0x0
GCC_except_table7:
.Lexception6:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase4-.Lttbaseref4
.Lttbaseref4:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.word	.Lfunc_begin6-.Lfunc_begin6     # >> Call Site 1 <<
	.word	.Ltmp241-.Lfunc_begin6          #   Call between .Lfunc_begin6 and .Ltmp241
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp241-.Lfunc_begin6          # >> Call Site 2 <<
	.word	.Ltmp244-.Ltmp241               #   Call between .Ltmp241 and .Ltmp244
	.word	.Ltmp251-.Lfunc_begin6          #     jumps to .Ltmp251
	.byte	3                               #   On action: 2
	.word	.Ltmp244-.Lfunc_begin6          # >> Call Site 3 <<
	.word	.Ltmp245-.Ltmp244               #   Call between .Ltmp244 and .Ltmp245
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp245-.Lfunc_begin6          # >> Call Site 4 <<
	.word	.Ltmp246-.Ltmp245               #   Call between .Ltmp245 and .Ltmp246
	.word	.Ltmp251-.Lfunc_begin6          #     jumps to .Ltmp251
	.byte	3                               #   On action: 2
	.word	.Ltmp247-.Lfunc_begin6          # >> Call Site 5 <<
	.word	.Ltmp248-.Ltmp247               #   Call between .Ltmp247 and .Ltmp248
	.word	.Ltmp262-.Lfunc_begin6          #     jumps to .Ltmp262
	.byte	0                               #   On action: cleanup
	.word	.Ltmp269-.Lfunc_begin6          # >> Call Site 6 <<
	.word	.Ltmp272-.Ltmp269               #   Call between .Ltmp269 and .Ltmp272
	.word	.Ltmp273-.Lfunc_begin6          #     jumps to .Ltmp273
	.byte	1                               #   On action: 1
	.word	.Ltmp252-.Lfunc_begin6          # >> Call Site 7 <<
	.word	.Ltmp253-.Ltmp252               #   Call between .Ltmp252 and .Ltmp253
	.word	.Ltmp254-.Lfunc_begin6          #     jumps to .Ltmp254
	.byte	3                               #   On action: 2
	.word	.Ltmp249-.Lfunc_begin6          # >> Call Site 8 <<
	.word	.Ltmp250-.Ltmp249               #   Call between .Ltmp249 and .Ltmp250
	.word	.Ltmp251-.Lfunc_begin6          #     jumps to .Ltmp251
	.byte	3                               #   On action: 2
	.word	.Ltmp250-.Lfunc_begin6          # >> Call Site 9 <<
	.word	.Ltmp260-.Ltmp250               #   Call between .Ltmp250 and .Ltmp260
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp260-.Lfunc_begin6          # >> Call Site 10 <<
	.word	.Ltmp261-.Ltmp260               #   Call between .Ltmp260 and .Ltmp261
	.word	.Ltmp262-.Lfunc_begin6          #     jumps to .Ltmp262
	.byte	0                               #   On action: cleanup
	.word	.Ltmp263-.Lfunc_begin6          # >> Call Site 11 <<
	.word	.Ltmp264-.Ltmp263               #   Call between .Ltmp263 and .Ltmp264
	.word	.Ltmp265-.Lfunc_begin6          #     jumps to .Ltmp265
	.byte	0                               #   On action: cleanup
	.word	.Ltmp255-.Lfunc_begin6          # >> Call Site 12 <<
	.word	.Ltmp256-.Ltmp255               #   Call between .Ltmp255 and .Ltmp256
	.word	.Ltmp257-.Lfunc_begin6          #     jumps to .Ltmp257
	.byte	0                               #   On action: cleanup
	.word	.Ltmp258-.Lfunc_begin6          # >> Call Site 13 <<
	.word	.Ltmp267-.Ltmp258               #   Call between .Ltmp258 and .Ltmp267
	.word	.Ltmp268-.Lfunc_begin6          #     jumps to .Ltmp268
	.byte	1                               #   On action: 1
	.word	.Ltmp267-.Lfunc_begin6          # >> Call Site 14 <<
	.word	.Lfunc_end7-.Ltmp267            #   Call between .Ltmp267 and .Lfunc_end7
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end6:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.byte	2                               # >> Action Record 2 <<
                                        #   Catch TypeInfo 2
	.byte	125                             #   Continue to action 1
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
.Ltmp348:                               # TypeInfo 2
	.word	.L_ZTIN10__cxxabiv115__forced_unwindE.DW.stub-.Ltmp348
	.word	0                               # TypeInfo 1
.Lttbase4:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt6vectorISsSaISsEED2Ev,"axG",@progbits,_ZNSt6vectorISsSaISsEED2Ev,comdat
	.weak	_ZNSt6vectorISsSaISsEED2Ev      # -- Begin function _ZNSt6vectorISsSaISsEED2Ev
	.p2align	1
	.type	_ZNSt6vectorISsSaISsEED2Ev,@function
_ZNSt6vectorISsSaISsEED2Ev:             # @_ZNSt6vectorISsSaISsEED2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	sw	s5, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	mv	s2, a0
	lw	a0, 0(a0)
	lw	s1, 4(s2)
	beq	a0, s1, .LBB8_10
# %bb.1:
	lui	a1, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s0, a1, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	lui	s3, %hi(__libc_single_threaded)
	li	s4, -1
.LBB8_2:                                # =>This Inner Loop Header: Depth=1
	lw	a2, 0(a0)
	addi	a1, a2, -12
	bne	a1, s0, .LBB8_4
.LBB8_3:                                #   in Loop: Header=BB8_2 Depth=1
	addi	a0, a0, 4
	bne	a0, s1, .LBB8_2
	j	.LBB8_9
.LBB8_4:                                #   in Loop: Header=BB8_2 Depth=1
	lbu	a3, %lo(__libc_single_threaded)(s3)
	beqz	a3, .LBB8_6
# %bb.5:                                #   in Loop: Header=BB8_2 Depth=1
	lw	a3, -4(a2)
	addi	a4, a3, -1
	sw	a4, -4(a2)
	j	.LBB8_7
.LBB8_6:                                #   in Loop: Header=BB8_2 Depth=1
	addi	a2, a2, -4
	amoadd.w.aqrl	a3, s4, (a2)
.LBB8_7:                                #   in Loop: Header=BB8_2 Depth=1
	bgtz	a3, .LBB8_3
# %bb.8:                                #   in Loop: Header=BB8_2 Depth=1
	mv	s5, a0
	mv	a0, a1
	call	_ZdlPv
	mv	a0, s5
	j	.LBB8_3
.LBB8_9:
	lw	a0, 0(s2)
.LBB8_10:
	beqz	a0, .LBB8_12
# %bb.11:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	tail	_ZdlPv
.LBB8_12:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end8:
	.size	_ZNSt6vectorISsSaISsEED2Ev, .Lfunc_end8-_ZNSt6vectorISsSaISsEED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSbIwSt11char_traitsIwESaIwEED2Ev,"axG",@progbits,_ZNSbIwSt11char_traitsIwESaIwEED2Ev,comdat
	.weak	_ZNSbIwSt11char_traitsIwESaIwEED2Ev # -- Begin function _ZNSbIwSt11char_traitsIwESaIwEED2Ev
	.p2align	1
	.type	_ZNSbIwSt11char_traitsIwESaIwEED2Ev,@function
_ZNSbIwSt11char_traitsIwESaIwEED2Ev:    # @_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	.cfi_startproc
# %bb.0:
	lw	a1, 0(a0)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	bne	a0, a2, .LBB9_2
.LBB9_1:
	ret
.LBB9_2:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB9_4
# %bb.3:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB9_5
.LBB9_4:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB9_5:
	bgtz	a2, .LBB9_1
# %bb.6:
	tail	_ZdlPv
.Lfunc_end9:
	.size	_ZNSbIwSt11char_traitsIwESaIwEED2Ev, .Lfunc_end9-_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZN1PIcED0Ev,"axG",@progbits,_ZN1PIcED0Ev,comdat
	.weak	_ZN1PIcED0Ev                    # -- Begin function _ZN1PIcED0Ev
	.p2align	1
	.type	_ZN1PIcED0Ev,@function
_ZN1PIcED0Ev:                           # @_ZN1PIcED0Ev
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt8numpunctIcED2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end10:
	.size	_ZN1PIcED0Ev, .Lfunc_end10-_ZN1PIcED0Ev
                                        # -- End function
	.section	.text._ZNK1PIcE16do_decimal_pointEv,"axG",@progbits,_ZNK1PIcE16do_decimal_pointEv,comdat
	.weak	_ZNK1PIcE16do_decimal_pointEv   # -- Begin function _ZNK1PIcE16do_decimal_pointEv
	.p2align	1
	.type	_ZNK1PIcE16do_decimal_pointEv,@function
_ZNK1PIcE16do_decimal_pointEv:          # @_ZNK1PIcE16do_decimal_pointEv
# %bb.0:
	li	a0, 44
	ret
.Lfunc_end11:
	.size	_ZNK1PIcE16do_decimal_pointEv, .Lfunc_end11-_ZNK1PIcE16do_decimal_pointEv
                                        # -- End function
	.section	.text._ZNK1PIcE16do_thousands_sepEv,"axG",@progbits,_ZNK1PIcE16do_thousands_sepEv,comdat
	.weak	_ZNK1PIcE16do_thousands_sepEv   # -- Begin function _ZNK1PIcE16do_thousands_sepEv
	.p2align	1
	.type	_ZNK1PIcE16do_thousands_sepEv,@function
_ZNK1PIcE16do_thousands_sepEv:          # @_ZNK1PIcE16do_thousands_sepEv
# %bb.0:
	li	a0, 39
	ret
.Lfunc_end12:
	.size	_ZNK1PIcE16do_thousands_sepEv, .Lfunc_end12-_ZNK1PIcE16do_thousands_sepEv
                                        # -- End function
	.section	.text._ZNK1PIcE11do_groupingEv,"axG",@progbits,_ZNK1PIcE11do_groupingEv,comdat
	.weak	_ZNK1PIcE11do_groupingEv        # -- Begin function _ZNK1PIcE11do_groupingEv
	.p2align	1
	.type	_ZNK1PIcE11do_groupingEv,@function
_ZNK1PIcE11do_groupingEv:               # @_ZNK1PIcE11do_groupingEv
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	li	a0, 14
	call	_Znwj
	li	a2, 1
	sw	a2, 4(a0)
	sw	zero, 8(a0)
	addi	a1, a0, 12
	li	a3, 3
	lui	a4, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a4, a4, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sb	a3, 12(a0)
	bne	a0, a4, .LBB13_2
.LBB13_1:
	sw	a1, 0(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB13_2:
	sw	a2, 0(a0)
	sb	zero, 13(a0)
	j	.LBB13_1
.Lfunc_end13:
	.size	_ZNK1PIcE11do_groupingEv, .Lfunc_end13-_ZNK1PIcE11do_groupingEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNK1PIcE11do_truenameEv,"axG",@progbits,_ZNK1PIcE11do_truenameEv,comdat
	.weak	_ZNK1PIcE11do_truenameEv        # -- Begin function _ZNK1PIcE11do_truenameEv
	.p2align	1
	.type	_ZNK1PIcE11do_truenameEv,@function
_ZNK1PIcE11do_truenameEv:               # @_ZNK1PIcE11do_truenameEv
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	li	a0, 16
	call	_Znwj
	li	a2, 3
	sw	a2, 4(a0)
	sw	zero, 8(a0)
	addi	a1, a0, 12
	li	a3, 121
	sb	a3, 12(a0)
	sb	a3, 13(a0)
	lui	a4, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a4, a4, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sb	a3, 14(a0)
	bne	a0, a4, .LBB14_2
.LBB14_1:
	sw	a1, 0(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB14_2:
	sw	a2, 0(a0)
	sb	zero, 15(a0)
	j	.LBB14_1
.Lfunc_end14:
	.size	_ZNK1PIcE11do_truenameEv, .Lfunc_end14-_ZNK1PIcE11do_truenameEv
	.cfi_endproc
                                        # -- End function
	.section	.text.__clang_call_terminate,"axG",@progbits,__clang_call_terminate,comdat
	.hidden	__clang_call_terminate          # -- Begin function __clang_call_terminate
	.weak	__clang_call_terminate
	.p2align	1
	.type	__clang_call_terminate,@function
__clang_call_terminate:                 # @__clang_call_terminate
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	call	__cxa_begin_catch
	call	_ZSt9terminatev
.Lfunc_end15:
	.size	__clang_call_terminate, .Lfunc_end15-__clang_call_terminate
                                        # -- End function
	.section	.text._ZN1PIwED0Ev,"axG",@progbits,_ZN1PIwED0Ev,comdat
	.weak	_ZN1PIwED0Ev                    # -- Begin function _ZN1PIwED0Ev
	.p2align	1
	.type	_ZN1PIwED0Ev,@function
_ZN1PIwED0Ev:                           # @_ZN1PIwED0Ev
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt8numpunctIwED2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end16:
	.size	_ZN1PIwED0Ev, .Lfunc_end16-_ZN1PIwED0Ev
                                        # -- End function
	.section	.text._ZNK1PIwE16do_decimal_pointEv,"axG",@progbits,_ZNK1PIwE16do_decimal_pointEv,comdat
	.weak	_ZNK1PIwE16do_decimal_pointEv   # -- Begin function _ZNK1PIwE16do_decimal_pointEv
	.p2align	1
	.type	_ZNK1PIwE16do_decimal_pointEv,@function
_ZNK1PIwE16do_decimal_pointEv:          # @_ZNK1PIwE16do_decimal_pointEv
# %bb.0:
	li	a0, 44
	ret
.Lfunc_end17:
	.size	_ZNK1PIwE16do_decimal_pointEv, .Lfunc_end17-_ZNK1PIwE16do_decimal_pointEv
                                        # -- End function
	.section	.text._ZNK1PIwE16do_thousands_sepEv,"axG",@progbits,_ZNK1PIwE16do_thousands_sepEv,comdat
	.weak	_ZNK1PIwE16do_thousands_sepEv   # -- Begin function _ZNK1PIwE16do_thousands_sepEv
	.p2align	1
	.type	_ZNK1PIwE16do_thousands_sepEv,@function
_ZNK1PIwE16do_thousands_sepEv:          # @_ZNK1PIwE16do_thousands_sepEv
# %bb.0:
	li	a0, 39
	ret
.Lfunc_end18:
	.size	_ZNK1PIwE16do_thousands_sepEv, .Lfunc_end18-_ZNK1PIwE16do_thousands_sepEv
                                        # -- End function
	.section	.text._ZNK1PIwE11do_groupingEv,"axG",@progbits,_ZNK1PIwE11do_groupingEv,comdat
	.weak	_ZNK1PIwE11do_groupingEv        # -- Begin function _ZNK1PIwE11do_groupingEv
	.p2align	1
	.type	_ZNK1PIwE11do_groupingEv,@function
_ZNK1PIwE11do_groupingEv:               # @_ZNK1PIwE11do_groupingEv
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	li	a0, 14
	call	_Znwj
	li	a2, 1
	sw	a2, 4(a0)
	sw	zero, 8(a0)
	addi	a1, a0, 12
	li	a3, 3
	lui	a4, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a4, a4, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sb	a3, 12(a0)
	bne	a0, a4, .LBB19_2
.LBB19_1:
	sw	a1, 0(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB19_2:
	sw	a2, 0(a0)
	sb	zero, 13(a0)
	j	.LBB19_1
.Lfunc_end19:
	.size	_ZNK1PIwE11do_groupingEv, .Lfunc_end19-_ZNK1PIwE11do_groupingEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNK1PIwE11do_truenameEv,"axG",@progbits,_ZNK1PIwE11do_truenameEv,comdat
	.weak	_ZNK1PIwE11do_truenameEv        # -- Begin function _ZNK1PIwE11do_truenameEv
	.p2align	1
	.type	_ZNK1PIwE11do_truenameEv,@function
_ZNK1PIwE11do_truenameEv:               # @_ZNK1PIwE11do_truenameEv
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	mv	s2, a0
	li	a0, 28
	call	_Znwj
	mv	s1, a0
	li	s3, 3
	sw	s3, 4(a0)
	sw	zero, 8(a0)
	addi	s0, a0, 12
	li	a1, 121
	li	a2, 3
	mv	a0, s0
	call	wmemset
	lui	a0, %hi(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	addi	a0, a0, %lo(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	bne	s1, a0, .LBB20_2
.LBB20_1:
	sw	s0, 0(s2)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB20_2:
	sw	zero, 8(s1)
	sw	s3, 0(s1)
	sw	zero, 24(s1)
	j	.LBB20_1
.Lfunc_end20:
	.size	_ZNK1PIwE11do_truenameEv, .Lfunc_end20-_ZNK1PIwE11do_truenameEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZN2UpD0Ev,"axG",@progbits,_ZN2UpD0Ev,comdat
	.weak	_ZN2UpD0Ev                      # -- Begin function _ZN2UpD0Ev
	.p2align	1
	.type	_ZN2UpD0Ev,@function
_ZN2UpD0Ev:                             # @_ZN2UpD0Ev
.Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception7
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lui	a0, %hi(_ZTVSt7collateIcE+8)
	addi	a0, a0, %lo(_ZTVSt7collateIcE+8)
	sw	a0, 0(s0)
	addi	a0, s0, 8
.Ltmp274:
	call	_ZNSt6locale5facet19_S_destroy_c_localeERP15__locale_struct
.Ltmp275:
# %bb.1:
	mv	a0, s0
	call	_ZNSt6locale5facetD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB21_2:
.Ltmp276:
	call	__clang_call_terminate
.Lfunc_end21:
	.size	_ZN2UpD0Ev, .Lfunc_end21-_ZN2UpD0Ev
	.cfi_endproc
	.section	.gcc_except_table._ZN2UpD0Ev,"aG",@progbits,_ZN2UpD0Ev,comdat
	.p2align	2, 0x0
GCC_except_table21:
.Lexception7:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase5-.Lttbaseref5
.Lttbaseref5:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end7-.Lcst_begin7
.Lcst_begin7:
	.word	.Ltmp274-.Lfunc_begin7          # >> Call Site 1 <<
	.word	.Ltmp275-.Ltmp274               #   Call between .Ltmp274 and .Ltmp275
	.word	.Ltmp276-.Lfunc_begin7          #     jumps to .Ltmp276
	.byte	1                               #   On action: 1
.Lcst_end7:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase5:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNK2Up10do_compareEPKcS1_S1_S1_,"axG",@progbits,_ZNK2Up10do_compareEPKcS1_S1_S1_,comdat
	.weak	_ZNK2Up10do_compareEPKcS1_S1_S1_ # -- Begin function _ZNK2Up10do_compareEPKcS1_S1_S1_
	.p2align	1
	.type	_ZNK2Up10do_compareEPKcS1_S1_S1_,@function
_ZNK2Up10do_compareEPKcS1_S1_S1_:       # @_ZNK2Up10do_compareEPKcS1_S1_S1_
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	call	_ZNKSt7collateIcE10do_compareEPKcS2_S2_S2_
	neg	a0, a0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end22:
	.size	_ZNK2Up10do_compareEPKcS1_S1_S1_, .Lfunc_end22-_ZNK2Up10do_compareEPKcS1_S1_S1_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_,"axG",@progbits,_ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_,comdat
	.weak	_ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_ # -- Begin function _ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_
	.p2align	1
	.type	_ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_,@function
_ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_: # @_ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_
.Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception8
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	mv	s2, a2
	beq	a0, a1, .LBB23_9
# %bb.1:
	mv	s3, a1
	mv	s0, a0
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s4, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	lui	s5, %hi(__libc_single_threaded)
	li	s6, 1
	mv	s1, s2
	j	.LBB23_4
.LBB23_2:                               #   in Loop: Header=BB23_4 Depth=1
.Ltmp277:
	addi	a1, sp, 15
	mv	a0, a2
	li	a2, 0
	call	_ZNSs4_Rep8_M_cloneERKSaIcEj
.Ltmp278:
.LBB23_3:                               #   in Loop: Header=BB23_4 Depth=1
	sw	a0, 0(s1)
	addi	s0, s0, 4
	addi	s1, s1, 4
	beq	s0, s3, .LBB23_10
.LBB23_4:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, -4(a0)
	addi	a2, a0, -12
	bltz	a1, .LBB23_2
# %bb.5:                                #   in Loop: Header=BB23_4 Depth=1
	beq	a2, s4, .LBB23_3
# %bb.6:                                #   in Loop: Header=BB23_4 Depth=1
	lbu	a2, %lo(__libc_single_threaded)(s5)
	beqz	a2, .LBB23_8
# %bb.7:                                #   in Loop: Header=BB23_4 Depth=1
	addi	a1, a1, 1
	sw	a1, -4(a0)
	j	.LBB23_3
.LBB23_8:                               #   in Loop: Header=BB23_4 Depth=1
	addi	a1, a0, -4
	amoadd.w.aqrl	zero, s6, (a1)
	j	.LBB23_3
.LBB23_9:
	mv	s1, s2
.LBB23_10:
	mv	a0, s1
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB23_11:
.Ltmp279:
	call	__cxa_begin_catch
.Ltmp280:
	mv	a0, s2
	mv	a1, s1
	call	_ZSt8_DestroyIPSsEvT_S1_
.Ltmp281:
# %bb.12:
.Ltmp282:
	call	__cxa_rethrow
.Ltmp283:
# %bb.13:
.LBB23_14:
.Ltmp284:
	mv	s0, a0
.Ltmp285:
	call	__cxa_end_catch
.Ltmp286:
# %bb.15:
	mv	a0, s0
	call	_Unwind_Resume
.LBB23_16:
.Ltmp287:
	call	__clang_call_terminate
.Lfunc_end23:
	.size	_ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_, .Lfunc_end23-_ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_
	.cfi_endproc
	.section	.gcc_except_table._ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_,"aG",@progbits,_ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_,comdat
	.p2align	2, 0x0
GCC_except_table23:
.Lexception8:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase6-.Lttbaseref6
.Lttbaseref6:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end8-.Lcst_begin8
.Lcst_begin8:
	.word	.Ltmp277-.Lfunc_begin8          # >> Call Site 1 <<
	.word	.Ltmp278-.Ltmp277               #   Call between .Ltmp277 and .Ltmp278
	.word	.Ltmp279-.Lfunc_begin8          #     jumps to .Ltmp279
	.byte	1                               #   On action: 1
	.word	.Ltmp278-.Lfunc_begin8          # >> Call Site 2 <<
	.word	.Ltmp280-.Ltmp278               #   Call between .Ltmp278 and .Ltmp280
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp280-.Lfunc_begin8          # >> Call Site 3 <<
	.word	.Ltmp283-.Ltmp280               #   Call between .Ltmp280 and .Ltmp283
	.word	.Ltmp284-.Lfunc_begin8          #     jumps to .Ltmp284
	.byte	0                               #   On action: cleanup
	.word	.Ltmp285-.Lfunc_begin8          # >> Call Site 4 <<
	.word	.Ltmp286-.Ltmp285               #   Call between .Ltmp285 and .Ltmp286
	.word	.Ltmp287-.Lfunc_begin8          #     jumps to .Ltmp287
	.byte	1                               #   On action: 1
	.word	.Ltmp286-.Lfunc_begin8          # >> Call Site 5 <<
	.word	.Lfunc_end23-.Ltmp286           #   Call between .Ltmp286 and .Lfunc_end23
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end8:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase6:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZSt8_DestroyIPSsEvT_S1_,"axG",@progbits,_ZSt8_DestroyIPSsEvT_S1_,comdat
	.weak	_ZSt8_DestroyIPSsEvT_S1_        # -- Begin function _ZSt8_DestroyIPSsEvT_S1_
	.p2align	1
	.type	_ZSt8_DestroyIPSsEvT_S1_,@function
_ZSt8_DestroyIPSsEvT_S1_:               # @_ZSt8_DestroyIPSsEvT_S1_
	.cfi_startproc
# %bb.0:
	beq	a0, a1, .LBB24_10
# %bb.1:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s0, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	lui	s2, %hi(__libc_single_threaded)
	li	s1, -1
.LBB24_2:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 0(a0)
	addi	a2, a3, -12
	bne	a2, s0, .LBB24_4
.LBB24_3:                               #   in Loop: Header=BB24_2 Depth=1
	addi	a0, a0, 4
	bne	a0, a1, .LBB24_2
	j	.LBB24_9
.LBB24_4:                               #   in Loop: Header=BB24_2 Depth=1
	lbu	a4, %lo(__libc_single_threaded)(s2)
	beqz	a4, .LBB24_6
# %bb.5:                                #   in Loop: Header=BB24_2 Depth=1
	lw	a4, -4(a3)
	addi	a5, a4, -1
	sw	a5, -4(a3)
	j	.LBB24_7
.LBB24_6:                               #   in Loop: Header=BB24_2 Depth=1
	addi	a3, a3, -4
	amoadd.w.aqrl	a4, s1, (a3)
.LBB24_7:                               #   in Loop: Header=BB24_2 Depth=1
	bgtz	a4, .LBB24_3
# %bb.8:                                #   in Loop: Header=BB24_2 Depth=1
	mv	s3, a0
	mv	a0, a2
	mv	s4, a1
	call	_ZdlPv
	mv	a0, s3
	mv	a1, s4
	j	.LBB24_3
.LBB24_9:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
.LBB24_10:
	ret
.Lfunc_end24:
	.size	_ZSt8_DestroyIPSsEvT_S1_, .Lfunc_end24-_ZSt8_DestroyIPSsEvT_S1_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSs4_Rep8_M_cloneERKSaIcEj,"axG",@progbits,_ZNSs4_Rep8_M_cloneERKSaIcEj,comdat
	.weak	_ZNSs4_Rep8_M_cloneERKSaIcEj    # -- Begin function _ZNSs4_Rep8_M_cloneERKSaIcEj
	.p2align	1
	.type	_ZNSs4_Rep8_M_cloneERKSaIcEj,@function
_ZNSs4_Rep8_M_cloneERKSaIcEj:           # @_ZNSs4_Rep8_M_cloneERKSaIcEj
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	mv	s1, a0
	lw	s3, 0(a0)
	add	a2, a2, s3
	lui	a0, 262144
	addi	a0, a0, -3
	bgeu	a2, a0, .LBB25_18
# %bb.1:
	lw	a0, 4(s1)
	slli	s0, a0, 1
	bltu	a2, s0, .LBB25_3
# %bb.2:
	mv	s0, a2
.LBB25_3:
	bltu	a0, a2, .LBB25_5
# %bb.4:
	mv	s0, a2
.LBB25_5:
	srli	a1, s0, 2
	li	a2, 1017
	bltu	a1, a2, .LBB25_9
# %bb.6:
	bgeu	a0, s0, .LBB25_9
# %bb.7:
	addi	a0, s0, 29
	slli	a0, a0, 20
	srli	a0, a0, 20
	lui	a1, 1
	add	a1, a1, s0
	sub	s0, a1, a0
	lui	a0, 262144
	addi	a0, a0, -4
	bltu	s0, a0, .LBB25_9
# %bb.8:
	mv	s0, a0
.LBB25_9:
	addi	a0, s0, 13
	bltz	a0, .LBB25_16
# %bb.10:
	call	_Znwj
	sw	s0, 4(a0)
	sw	zero, 8(a0)
	addi	s2, a0, 12
	beqz	s3, .LBB25_14
# %bb.11:
	li	a2, 1
	addi	s1, s1, 12
	bne	s3, a2, .LBB25_13
# %bb.12:
	lbu	a2, 0(s1)
	sb	a2, 0(s2)
	j	.LBB25_14
.LBB25_13:
	mv	s0, a0
	mv	a0, s2
	mv	a1, s1
	mv	a2, s3
	call	memcpy
	mv	a0, s0
.LBB25_14:
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, a2, .LBB25_17
.LBB25_15:
	mv	a0, s2
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB25_16:
	call	_ZSt17__throw_bad_allocv
.LBB25_17:
	sw	zero, 8(a0)
	sw	s3, 0(a0)
	add	a0, a0, s3
	sb	zero, 12(a0)
	j	.LBB25_15
.LBB25_18:
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end25:
	.size	_ZNSs4_Rep8_M_cloneERKSaIcEj, .Lfunc_end25-_ZNSs4_Rep8_M_cloneERKSaIcEj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_,"axG",@progbits,_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_,comdat
	.weak	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_ # -- Begin function _ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_
	.p2align	1
	.type	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_,@function
_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_: # @_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_
.Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception9
# %bb.0:
	addi	sp, sp, -64
	.cfi_def_cfa_offset 64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	sw	s4, 40(sp)                      # 4-byte Folded Spill
	sw	s5, 36(sp)                      # 4-byte Folded Spill
	sw	s6, 32(sp)                      # 4-byte Folded Spill
	sw	s7, 28(sp)                      # 4-byte Folded Spill
	sw	s8, 24(sp)                      # 4-byte Folded Spill
	sw	s9, 20(sp)                      # 4-byte Folded Spill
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
	mv	s4, a0
	sub	s0, a1, a0
	srai	s0, s0, 2
	li	a0, 17
	blt	s0, a0, .LBB26_12
# %bb.1:
	mv	s9, a1
	mv	s2, a3
	addi	s3, s4, 4
	addi	s5, a2, -1
	li	s7, -1
	li	s8, 16
.LBB26_2:                               # =>This Inner Loop Header: Depth=1
	beq	s5, s7, .LBB26_7
# %bb.3:                                #   in Loop: Header=BB26_2 Depth=1
	addi	a0, sp, 4
	mv	a1, s2
	call	_ZNSt6localeC1ERKS_
	slli	s0, s0, 1
	andi	s0, s0, -4
	add	s1, s4, s0
	addi	s6, s9, -4
	addi	a0, sp, 16
	addi	a1, sp, 4
	call	_ZNSt6localeC1ERKS_
.Ltmp288:
	addi	a4, sp, 16
	mv	a0, s4
	mv	a1, s3
	mv	a2, s1
	mv	a3, s6
	call	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_SB_T0_
.Ltmp289:
# %bb.4:                                #   in Loop: Header=BB26_2 Depth=1
	addi	a0, sp, 16
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 12
	addi	a1, sp, 4
	call	_ZNSt6localeC1ERKS_
.Ltmp291:
	addi	a3, sp, 12
	mv	a0, s3
	mv	a1, s9
	mv	a2, s4
	call	_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEET_SB_SB_SB_T0_
.Ltmp292:
# %bb.5:                                #   in Loop: Header=BB26_2 Depth=1
	mv	s1, a0
	addi	a0, sp, 12
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 4
	call	_ZNSt6localeD1Ev
	mv	a0, sp
	mv	a1, s2
	call	_ZNSt6localeC1ERKS_
.Ltmp294:
	mv	a3, sp
	mv	a0, s1
	mv	a1, s9
	mv	a2, s5
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_
.Ltmp295:
# %bb.6:                                #   in Loop: Header=BB26_2 Depth=1
	mv	a0, sp
	call	_ZNSt6localeD1Ev
	sub	s0, s1, s4
	srai	s0, s0, 2
	addi	s5, s5, -1
	mv	s9, s1
	blt	s8, s0, .LBB26_2
	j	.LBB26_12
.LBB26_7:
	addi	a0, sp, 8
	addi	s1, sp, 8
	mv	a1, s2
	call	_ZNSt6localeC1ERKS_
	addi	a0, sp, 16
	addi	a1, sp, 8
	call	_ZNSt6localeC1ERKS_
.Ltmp297:
	addi	a3, sp, 16
	mv	a0, s4
	mv	a1, s9
	mv	a2, s9
	call	_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_T0_
.Ltmp298:
# %bb.8:
	addi	a0, sp, 16
	call	_ZNSt6localeD1Ev
	neg	s0, s4
	li	s1, 4
.LBB26_9:                               # =>This Inner Loop Header: Depth=1
	addi	s9, s9, -4
.Ltmp300:
	addi	a3, sp, 8
	mv	a0, s4
	mv	a1, s9
	mv	a2, s9
	call	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_
.Ltmp301:
# %bb.10:                               #   in Loop: Header=BB26_9 Depth=1
	add	a0, s0, s9
	blt	s1, a0, .LBB26_9
# %bb.11:
	addi	a0, sp, 8
	call	_ZNSt6localeD1Ev
.LBB26_12:
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	lw	s5, 36(sp)                      # 4-byte Folded Reload
	lw	s6, 32(sp)                      # 4-byte Folded Reload
	lw	s7, 28(sp)                      # 4-byte Folded Reload
	lw	s8, 24(sp)                      # 4-byte Folded Reload
	lw	s9, 20(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB26_13:
.Ltmp299:
	mv	s0, a0
	addi	a0, sp, 16
	call	_ZNSt6localeD1Ev
	j	.LBB26_19
.LBB26_14:
.Ltmp290:
	mv	s0, a0
	addi	a0, sp, 16
	j	.LBB26_17
.LBB26_15:
.Ltmp296:
	mv	s0, a0
	mv	s1, sp
	j	.LBB26_19
.LBB26_16:
.Ltmp293:
	mv	s0, a0
	addi	a0, sp, 12
.LBB26_17:
	call	_ZNSt6localeD1Ev
	addi	s1, sp, 4
	j	.LBB26_19
.LBB26_18:
.Ltmp302:
	mv	s0, a0
	addi	s1, sp, 8
.LBB26_19:
	mv	a0, s1
	call	_ZNSt6localeD1Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end26:
	.size	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_, .Lfunc_end26-_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_
	.cfi_endproc
	.section	.gcc_except_table._ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_,"aG",@progbits,_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_,comdat
	.p2align	2, 0x0
GCC_except_table26:
.Lexception9:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end9-.Lcst_begin9
.Lcst_begin9:
	.word	.Ltmp288-.Lfunc_begin9          # >> Call Site 1 <<
	.word	.Ltmp289-.Ltmp288               #   Call between .Ltmp288 and .Ltmp289
	.word	.Ltmp290-.Lfunc_begin9          #     jumps to .Ltmp290
	.byte	0                               #   On action: cleanup
	.word	.Ltmp291-.Lfunc_begin9          # >> Call Site 2 <<
	.word	.Ltmp292-.Ltmp291               #   Call between .Ltmp291 and .Ltmp292
	.word	.Ltmp293-.Lfunc_begin9          #     jumps to .Ltmp293
	.byte	0                               #   On action: cleanup
	.word	.Ltmp294-.Lfunc_begin9          # >> Call Site 3 <<
	.word	.Ltmp295-.Ltmp294               #   Call between .Ltmp294 and .Ltmp295
	.word	.Ltmp296-.Lfunc_begin9          #     jumps to .Ltmp296
	.byte	0                               #   On action: cleanup
	.word	.Ltmp297-.Lfunc_begin9          # >> Call Site 4 <<
	.word	.Ltmp298-.Ltmp297               #   Call between .Ltmp297 and .Ltmp298
	.word	.Ltmp299-.Lfunc_begin9          #     jumps to .Ltmp299
	.byte	0                               #   On action: cleanup
	.word	.Ltmp300-.Lfunc_begin9          # >> Call Site 5 <<
	.word	.Ltmp301-.Ltmp300               #   Call between .Ltmp300 and .Ltmp301
	.word	.Ltmp302-.Lfunc_begin9          #     jumps to .Ltmp302
	.byte	0                               #   On action: cleanup
	.word	.Ltmp301-.Lfunc_begin9          # >> Call Site 6 <<
	.word	.Lfunc_end26-.Ltmp301           #   Call between .Ltmp301 and .Lfunc_end26
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end9:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,"axG",@progbits,_ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,comdat
	.weak	_ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_ # -- Begin function _ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
	.p2align	1
	.type	_ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,@function
_ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_: # @_ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
.Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception10
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	mv	s4, a1
	mv	s3, a0
	sub	a0, a1, a0
	li	a1, 65
	mv	s0, a2
	blt	a0, a1, .LBB27_6
# %bb.1:
	addi	s1, s3, 64
	addi	a0, sp, 12
	addi	s2, sp, 12
	mv	a1, s0
	call	_ZNSt6localeC1ERKS_
.Ltmp306:
	addi	a2, sp, 12
	mv	a0, s3
	mv	a1, s1
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
.Ltmp307:
# %bb.2:
	addi	a0, sp, 12
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 8
	addi	s2, sp, 8
	mv	a1, s0
	call	_ZNSt6localeC1ERKS_
	beq	s1, s4, .LBB27_7
# %bb.3:
	addi	s0, s3, 64
.LBB27_4:                               # =>This Inner Loop Header: Depth=1
	addi	a0, sp, 16
	addi	a1, sp, 8
	call	_ZNSt6localeC1ERKS_
	addi	a0, sp, 20
	addi	a1, sp, 16
	call	_ZNSt6localeC1ERKS_
.Ltmp309:
	addi	a1, sp, 20
	mv	a0, s0
	call	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_
.Ltmp310:
# %bb.5:                                #   in Loop: Header=BB27_4 Depth=1
	addi	a0, sp, 20
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 16
	call	_ZNSt6localeD1Ev
	addi	s1, s1, 4
	addi	s0, s0, 4
	bne	s1, s4, .LBB27_4
	j	.LBB27_7
.LBB27_6:
	addi	a0, sp, 4
	addi	s2, sp, 4
	mv	a1, s0
	call	_ZNSt6localeC1ERKS_
.Ltmp303:
	addi	a2, sp, 4
	mv	a0, s3
	mv	a1, s4
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
.Ltmp304:
.LBB27_7:
	mv	a0, s2
	call	_ZNSt6localeD1Ev
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB27_8:
.Ltmp305:
	mv	s0, a0
	addi	s2, sp, 4
	j	.LBB27_11
.LBB27_9:
.Ltmp308:
	mv	s0, a0
	j	.LBB27_11
.LBB27_10:
.Ltmp311:
	mv	s0, a0
	addi	a0, sp, 20
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 16
	call	_ZNSt6localeD1Ev
	addi	s2, sp, 8
.LBB27_11:
	mv	a0, s2
	call	_ZNSt6localeD1Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end27:
	.size	_ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_, .Lfunc_end27-_ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
	.cfi_endproc
	.section	.gcc_except_table._ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,"aG",@progbits,_ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,comdat
	.p2align	2, 0x0
GCC_except_table27:
.Lexception10:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end10-.Lcst_begin10
.Lcst_begin10:
	.word	.Ltmp306-.Lfunc_begin10         # >> Call Site 1 <<
	.word	.Ltmp307-.Ltmp306               #   Call between .Ltmp306 and .Ltmp307
	.word	.Ltmp308-.Lfunc_begin10         #     jumps to .Ltmp308
	.byte	0                               #   On action: cleanup
	.word	.Ltmp309-.Lfunc_begin10         # >> Call Site 2 <<
	.word	.Ltmp310-.Ltmp309               #   Call between .Ltmp309 and .Ltmp310
	.word	.Ltmp311-.Lfunc_begin10         #     jumps to .Ltmp311
	.byte	0                               #   On action: cleanup
	.word	.Ltmp303-.Lfunc_begin10         # >> Call Site 3 <<
	.word	.Ltmp304-.Ltmp303               #   Call between .Ltmp303 and .Ltmp304
	.word	.Ltmp305-.Lfunc_begin10         #     jumps to .Ltmp305
	.byte	0                               #   On action: cleanup
	.word	.Ltmp304-.Lfunc_begin10         # >> Call Site 4 <<
	.word	.Lfunc_end27-.Ltmp304           #   Call between .Ltmp304 and .Lfunc_end27
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end10:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_T0_,"axG",@progbits,_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_T0_,comdat
	.weak	_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_T0_ # -- Begin function _ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_T0_
	.p2align	1
	.type	_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_T0_,@function
_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_T0_: # @_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_T0_
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	sw	s5, 4(sp)                       # 4-byte Folded Spill
	sw	s6, 0(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	mv	s5, a3
	mv	s3, a2
	mv	s2, a1
	mv	s6, a0
	mv	a2, a3
	call	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_
	bgeu	s2, s3, .LBB28_6
# %bb.1:
	lui	a0, %hi(_ZNSt7collateIcE2idE)
	addi	s4, a0, %lo(_ZNSt7collateIcE2idE)
	mv	s0, s2
	mv	s1, s2
	j	.LBB28_3
.LBB28_2:                               #   in Loop: Header=BB28_3 Depth=1
	addi	s1, s1, 4
	addi	s0, s0, 4
	bgeu	s1, s3, .LBB28_6
.LBB28_3:                               # =>This Inner Loop Header: Depth=1
	mv	a0, s4
	call	_ZNKSt6locale2id5_M_idEv
	lw	a1, 0(s5)
	lw	a1, 4(a1)
	slli	a0, a0, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	beqz	a0, .LBB28_7
# %bb.4:                                #   in Loop: Header=BB28_3 Depth=1
	lw	a1, 0(s1)
	lw	a3, 0(s6)
	lw	a2, 0(a0)
	lw	a4, -12(a1)
	lw	a5, -12(a3)
	lw	a6, 8(a2)
	add	a2, a1, a4
	add	a4, a3, a5
	jalr	a6
	bgez	a0, .LBB28_2
# %bb.5:                                #   in Loop: Header=BB28_3 Depth=1
	mv	a0, s6
	mv	a1, s2
	mv	a2, s0
	mv	a3, s5
	call	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_
	j	.LBB28_2
.LBB28_6:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	lw	s6, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB28_7:
	call	_ZSt16__throw_bad_castv
.Lfunc_end28:
	.size	_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_T0_, .Lfunc_end28-_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_T0_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_,"axG",@progbits,_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_,comdat
	.weak	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_ # -- Begin function _ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_
	.p2align	1
	.type	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_,@function
_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_: # @_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_
.Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception11
# %bb.0:
	addi	sp, sp, -64
	.cfi_def_cfa_offset 64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	sw	s4, 40(sp)                      # 4-byte Folded Spill
	sw	s5, 36(sp)                      # 4-byte Folded Spill
	sw	s6, 32(sp)                      # 4-byte Folded Spill
	sw	s7, 28(sp)                      # 4-byte Folded Spill
	sw	s8, 24(sp)                      # 4-byte Folded Spill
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
	mv	s3, a0
	sub	a0, a1, a0
	srai	s4, a0, 2
	li	a0, 2
	bge	s4, a0, .LBB29_2
.LBB29_1:
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	lw	s5, 36(sp)                      # 4-byte Folded Reload
	lw	s6, 32(sp)                      # 4-byte Folded Reload
	lw	s7, 28(sp)                      # 4-byte Folded Reload
	lw	s8, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB29_2:
	mv	s2, a2
	addi	s0, s4, -2
	srli	s0, s0, 1
	slli	s1, s0, 2
	add	s1, s1, s3
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s5, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s6, s5, 12
	li	s7, -1
	lui	s8, %hi(__libc_single_threaded)
.LBB29_3:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s1)
	sw	s6, 0(s1)
	sw	a0, 16(sp)
	sw	s6, 20(sp)
	addi	a0, sp, 12
	mv	a1, s2
	call	_ZNSt6localeC1ERKS_
.Ltmp312:
	addi	a3, sp, 16
	addi	a4, sp, 12
	mv	a0, s3
	mv	a1, s0
	mv	a2, s4
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_
.Ltmp313:
# %bb.4:                                #   in Loop: Header=BB29_3 Depth=1
	addi	a0, sp, 12
	call	_ZNSt6localeD1Ev
	lw	a1, 16(sp)
	addi	a0, a1, -12
	bne	a0, s5, .LBB29_7
.LBB29_5:                               #   in Loop: Header=BB29_3 Depth=1
	lw	a1, 20(sp)
	addi	a0, a1, -12
	bne	a0, s5, .LBB29_9
.LBB29_6:                               #   in Loop: Header=BB29_3 Depth=1
	addi	s0, s0, -1
	addi	s1, s1, -4
	bne	s0, s7, .LBB29_3
	j	.LBB29_1
.LBB29_7:                               #   in Loop: Header=BB29_3 Depth=1
	lbu	a2, %lo(__libc_single_threaded)(s8)
	beqz	a2, .LBB29_11
# %bb.8:                                #   in Loop: Header=BB29_3 Depth=1
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB29_12
.LBB29_9:                               #   in Loop: Header=BB29_3 Depth=1
	lbu	a2, %lo(__libc_single_threaded)(s8)
	beqz	a2, .LBB29_14
# %bb.10:                               #   in Loop: Header=BB29_3 Depth=1
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB29_15
.LBB29_11:                              #   in Loop: Header=BB29_3 Depth=1
	addi	a1, a1, -4
	amoadd.w.aqrl	a2, s7, (a1)
.LBB29_12:                              #   in Loop: Header=BB29_3 Depth=1
	bgtz	a2, .LBB29_5
# %bb.13:                               #   in Loop: Header=BB29_3 Depth=1
	call	_ZdlPv
	j	.LBB29_5
.LBB29_14:                              #   in Loop: Header=BB29_3 Depth=1
	addi	a1, a1, -4
	amoadd.w.aqrl	a2, s7, (a1)
.LBB29_15:                              #   in Loop: Header=BB29_3 Depth=1
	bgtz	a2, .LBB29_6
# %bb.16:                               #   in Loop: Header=BB29_3 Depth=1
	call	_ZdlPv
	j	.LBB29_6
.LBB29_17:
.Ltmp314:
	mv	s0, a0
	addi	a0, sp, 12
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 16
	call	_ZNSsD2Ev
	addi	a0, sp, 20
	call	_ZNSsD2Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end29:
	.size	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_, .Lfunc_end29-_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_
	.cfi_endproc
	.section	.gcc_except_table._ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_,"aG",@progbits,_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_,comdat
	.p2align	2, 0x0
GCC_except_table29:
.Lexception11:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end11-.Lcst_begin11
.Lcst_begin11:
	.word	.Ltmp312-.Lfunc_begin11         # >> Call Site 1 <<
	.word	.Ltmp313-.Ltmp312               #   Call between .Ltmp312 and .Ltmp313
	.word	.Ltmp314-.Lfunc_begin11         #     jumps to .Ltmp314
	.byte	0                               #   On action: cleanup
	.word	.Ltmp313-.Lfunc_begin11         # >> Call Site 2 <<
	.word	.Lfunc_end29-.Ltmp313           #   Call between .Ltmp313 and .Lfunc_end29
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end11:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_,"axG",@progbits,_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_,comdat
	.weak	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_ # -- Begin function _ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_
	.p2align	1
	.type	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_,@function
_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_: # @_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_
.Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception12
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	lw	a4, 0(a2)
	sw	a4, 12(sp)
	lui	a5, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s1, a5, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a5, s1, 12
	sw	a5, 0(a2)
	lw	a5, 8(s1)
	bgez	a5, .LBB30_2
# %bb.1:
	sw	zero, 8(s1)
.LBB30_2:
	lw	a5, 0(a0)
	lw	s1, -4(a5)
	bgez	s1, .LBB30_4
# %bb.3:
	sw	zero, -4(a5)
.LBB30_4:
	sw	a5, 0(a2)
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s0, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, s0, 12
	sw	a2, 0(a0)
	sub	a1, a1, a0
	srai	s2, a1, 2
	sw	a4, 8(sp)
	sw	a2, 12(sp)
	mv	s1, a0
	addi	a0, sp, 4
	mv	a1, a3
	call	_ZNSt6localeC1ERKS_
.Ltmp315:
	addi	a3, sp, 8
	addi	a4, sp, 4
	mv	a0, s1
	li	a1, 0
	mv	a2, s2
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_
.Ltmp316:
# %bb.5:
	addi	a0, sp, 4
	call	_ZNSt6localeD1Ev
	lw	a1, 8(sp)
	addi	a0, a1, -12
	bne	a0, s0, .LBB30_8
.LBB30_6:
	lw	a1, 12(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, a2, .LBB30_10
.LBB30_7:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB30_8:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB30_12
# %bb.9:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB30_13
.LBB30_10:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB30_15
# %bb.11:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB30_16
.LBB30_12:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB30_13:
	bgtz	a2, .LBB30_6
# %bb.14:
	call	_ZdlPv
	j	.LBB30_6
.LBB30_15:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB30_16:
	bgtz	a2, .LBB30_7
# %bb.17:
	call	_ZdlPv
	j	.LBB30_7
.LBB30_18:
.Ltmp317:
	mv	s0, a0
	addi	a0, sp, 4
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 8
	call	_ZNSsD2Ev
	addi	a0, sp, 12
	call	_ZNSsD2Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end30:
	.size	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_, .Lfunc_end30-_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_
	.cfi_endproc
	.section	.gcc_except_table._ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_,"aG",@progbits,_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_,comdat
	.p2align	2, 0x0
GCC_except_table30:
.Lexception12:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end12-.Lcst_begin12
.Lcst_begin12:
	.word	.Ltmp315-.Lfunc_begin12         # >> Call Site 1 <<
	.word	.Ltmp316-.Ltmp315               #   Call between .Ltmp315 and .Ltmp316
	.word	.Ltmp317-.Lfunc_begin12         #     jumps to .Ltmp317
	.byte	0                               #   On action: cleanup
	.word	.Ltmp316-.Lfunc_begin12         # >> Call Site 2 <<
	.word	.Lfunc_end30-.Ltmp316           #   Call between .Ltmp316 and .Lfunc_end30
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end12:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_,"axG",@progbits,_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_,comdat
	.weak	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_ # -- Begin function _ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_
	.p2align	1
	.type	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_,@function
_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_: # @_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_
.Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception13
# %bb.0:
	addi	sp, sp, -64
	.cfi_def_cfa_offset 64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	sw	s4, 40(sp)                      # 4-byte Folded Spill
	sw	s5, 36(sp)                      # 4-byte Folded Spill
	sw	s6, 32(sp)                      # 4-byte Folded Spill
	sw	s7, 28(sp)                      # 4-byte Folded Spill
	sw	s8, 24(sp)                      # 4-byte Folded Spill
	sw	s9, 20(sp)                      # 4-byte Folded Spill
	sw	s10, 16(sp)                     # 4-byte Folded Spill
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
	mv	s4, a2
	addi	a2, a2, -1
	srli	a5, a2, 31
	add	a2, a2, a5
	srai	s6, a2, 1
	mv	s5, a4
	mv	s2, a3
	mv	s3, a1
	mv	s8, a0
	mv	s10, a1
	bge	a1, s6, .LBB31_10
# %bb.1:
	lui	a0, %hi(_ZNSt7collateIcE2idE)
	addi	s7, a0, %lo(_ZNSt7collateIcE2idE)
	mv	s0, s3
	j	.LBB31_3
.LBB31_2:                               #   in Loop: Header=BB31_3 Depth=1
	sw	a3, 0(a0)
	sw	a1, 0(a2)
	mv	s0, s10
	bge	s10, s6, .LBB31_10
.LBB31_3:                               # =>This Inner Loop Header: Depth=1
	mv	a0, s7
	call	_ZNKSt6locale2id5_M_idEv
	lw	a1, 0(s5)
	lw	a1, 4(a1)
	slli	a0, a0, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	beqz	a0, .LBB31_26
# %bb.4:                                #   in Loop: Header=BB31_3 Depth=1
	slli	s9, s0, 1
	addi	s10, s9, 1
	slli	a1, s10, 2
	add	a2, s8, a1
	addi	s9, s9, 2
	slli	a1, s9, 2
	add	a1, a1, s8
	lw	a1, 0(a1)
	lw	a3, 0(a2)
	lw	a2, 0(a0)
	lw	a4, -12(a1)
	lw	a5, -12(a3)
	lw	s1, 8(a2)
	add	a2, a1, a4
	add	a4, a3, a5
	jalr	s1
	bltz	a0, .LBB31_6
# %bb.5:                                #   in Loop: Header=BB31_3 Depth=1
	mv	s10, s9
.LBB31_6:                               #   in Loop: Header=BB31_3 Depth=1
	slli	a0, s0, 2
	add	a0, a0, s8
	lw	a1, 0(a0)
	lw	a2, -4(a1)
	bgez	a2, .LBB31_8
# %bb.7:                                #   in Loop: Header=BB31_3 Depth=1
	sw	zero, -4(a1)
.LBB31_8:                               #   in Loop: Header=BB31_3 Depth=1
	slli	a2, s10, 2
	add	a2, a2, s8
	lw	a3, 0(a2)
	lw	a4, -4(a3)
	bgez	a4, .LBB31_2
# %bb.9:                                #   in Loop: Header=BB31_3 Depth=1
	sw	zero, -4(a3)
	j	.LBB31_2
.LBB31_10:
	andi	a0, s4, 1
	bnez	a0, .LBB31_17
# %bb.11:
	addi	s4, s4, -2
	srai	a0, s4, 1
	bne	s10, a0, .LBB31_17
# %bb.12:
	slli	a0, s10, 2
	add	a0, a0, s8
	lw	a1, 0(a0)
	lw	a3, -4(a1)
	slli	s0, s10, 1
	addi	s0, s0, 1
	slli	a2, s0, 2
	add	a2, a2, s8
	bgez	a3, .LBB31_14
# %bb.13:
	sw	zero, -4(a1)
.LBB31_14:
	lw	a3, 0(a2)
	lw	a4, -4(a3)
	bgez	a4, .LBB31_16
# %bb.15:
	sw	zero, -4(a3)
.LBB31_16:
	sw	a3, 0(a0)
	sw	a1, 0(a2)
	j	.LBB31_18
.LBB31_17:
	mv	s0, s10
.LBB31_18:
	addi	a0, sp, 12
	mv	a1, s5
	call	_ZNSt6localeC1ERKS_
	lw	a0, 0(s2)
	sw	a0, 8(sp)
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s1, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a0, s1, 12
	sw	a0, 0(s2)
.Ltmp318:
	addi	a3, sp, 8
	addi	a4, sp, 12
	mv	a0, s8
	mv	a1, s0
	mv	a2, s3
	call	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops14_Iter_comp_valISt6localeEEEvT_T0_SC_T1_RT2_
.Ltmp319:
# %bb.19:
	lw	a1, 8(sp)
	addi	a0, a1, -12
	bne	a0, s1, .LBB31_21
.LBB31_20:
	addi	a0, sp, 12
	call	_ZNSt6localeD1Ev
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	lw	s5, 36(sp)                      # 4-byte Folded Reload
	lw	s6, 32(sp)                      # 4-byte Folded Reload
	lw	s7, 28(sp)                      # 4-byte Folded Reload
	lw	s8, 24(sp)                      # 4-byte Folded Reload
	lw	s9, 20(sp)                      # 4-byte Folded Reload
	lw	s10, 16(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB31_21:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB31_23
# %bb.22:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB31_24
.LBB31_23:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB31_24:
	bgtz	a2, .LBB31_20
# %bb.25:
	call	_ZdlPv
	j	.LBB31_20
.LBB31_26:
	call	_ZSt16__throw_bad_castv
.LBB31_27:
.Ltmp320:
	mv	s0, a0
	addi	a0, sp, 8
	call	_ZNSsD2Ev
	addi	a0, sp, 12
	call	_ZNSt6localeD1Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end31:
	.size	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_, .Lfunc_end31-_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_
	.cfi_endproc
	.section	.gcc_except_table._ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_,"aG",@progbits,_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_,comdat
	.p2align	2, 0x0
GCC_except_table31:
.Lexception13:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end13-.Lcst_begin13
.Lcst_begin13:
	.word	.Lfunc_begin13-.Lfunc_begin13   # >> Call Site 1 <<
	.word	.Ltmp318-.Lfunc_begin13         #   Call between .Lfunc_begin13 and .Ltmp318
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp318-.Lfunc_begin13         # >> Call Site 2 <<
	.word	.Ltmp319-.Ltmp318               #   Call between .Ltmp318 and .Ltmp319
	.word	.Ltmp320-.Lfunc_begin13         #     jumps to .Ltmp320
	.byte	0                               #   On action: cleanup
	.word	.Ltmp319-.Lfunc_begin13         # >> Call Site 3 <<
	.word	.Lfunc_end31-.Ltmp319           #   Call between .Ltmp319 and .Lfunc_end31
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end13:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops14_Iter_comp_valISt6localeEEEvT_T0_SC_T1_RT2_,"axG",@progbits,_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops14_Iter_comp_valISt6localeEEEvT_T0_SC_T1_RT2_,comdat
	.weak	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops14_Iter_comp_valISt6localeEEEvT_T0_SC_T1_RT2_ # -- Begin function _ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops14_Iter_comp_valISt6localeEEEvT_T0_SC_T1_RT2_
	.p2align	1
	.type	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops14_Iter_comp_valISt6localeEEEvT_T0_SC_T1_RT2_,@function
_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops14_Iter_comp_valISt6localeEEEvT_T0_SC_T1_RT2_: # @_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops14_Iter_comp_valISt6localeEEEvT_T0_SC_T1_RT2_
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	mv	s2, a3
	mv	s7, a1
	mv	s6, a0
	bge	a2, a1, .LBB32_9
# %bb.1:
	mv	s3, a4
	mv	s5, a2
	lui	a0, %hi(_ZNSt7collateIcE2idE)
	addi	s4, a0, %lo(_ZNSt7collateIcE2idE)
	j	.LBB32_3
.LBB32_2:                               #   in Loop: Header=BB32_3 Depth=1
	sw	a2, 0(a0)
	sw	a1, 0(s1)
	mv	s7, s0
	bge	s5, s0, .LBB32_10
.LBB32_3:                               # =>This Inner Loop Header: Depth=1
	mv	a0, s4
	call	_ZNKSt6locale2id5_M_idEv
	lw	a1, 0(s3)
	lw	a1, 4(a1)
	slli	a0, a0, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	beqz	a0, .LBB32_15
# %bb.4:                                #   in Loop: Header=BB32_3 Depth=1
	addi	a1, s7, -1
	srli	a2, a1, 31
	add	a1, a1, a2
	srai	s0, a1, 1
	slli	s1, s0, 2
	add	s1, s1, s6
	lw	a1, 0(s1)
	lw	a3, 0(s2)
	lw	a2, 0(a0)
	lw	a4, -12(a1)
	lw	a5, -12(a3)
	lw	a6, 8(a2)
	add	a2, a1, a4
	add	a4, a3, a5
	jalr	a6
	bgez	a0, .LBB32_9
# %bb.5:                                #   in Loop: Header=BB32_3 Depth=1
	slli	a0, s7, 2
	add	a0, a0, s6
	lw	a1, 0(a0)
	lw	a2, -4(a1)
	bgez	a2, .LBB32_7
# %bb.6:                                #   in Loop: Header=BB32_3 Depth=1
	sw	zero, -4(a1)
.LBB32_7:                               #   in Loop: Header=BB32_3 Depth=1
	lw	a2, 0(s1)
	lw	a3, -4(a2)
	bgez	a3, .LBB32_2
# %bb.8:                                #   in Loop: Header=BB32_3 Depth=1
	sw	zero, -4(a2)
	j	.LBB32_2
.LBB32_9:
	mv	s0, s7
.LBB32_10:
	slli	s0, s0, 2
	add	s6, s6, s0
	lw	a0, 0(s6)
	lw	a1, -4(a0)
	bgez	a1, .LBB32_12
# %bb.11:
	sw	zero, -4(a0)
.LBB32_12:
	lw	a1, 0(s2)
	lw	a2, -4(a1)
	bgez	a2, .LBB32_14
# %bb.13:
	sw	zero, -4(a1)
.LBB32_14:
	sw	a1, 0(s6)
	sw	a0, 0(s2)
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB32_15:
	call	_ZSt16__throw_bad_castv
.Lfunc_end32:
	.size	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops14_Iter_comp_valISt6localeEEEvT_T0_SC_T1_RT2_, .Lfunc_end32-_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops14_Iter_comp_valISt6localeEEEvT_T0_SC_T1_RT2_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_SB_T0_,"axG",@progbits,_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_SB_T0_,comdat
	.weak	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_SB_T0_ # -- Begin function _ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_SB_T0_
	.p2align	1
	.type	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_SB_T0_,@function
_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_SB_T0_: # @_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_SB_T0_
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	sw	s5, 4(sp)                       # 4-byte Folded Spill
	sw	s6, 0(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	mv	s6, a4
	mv	s3, a3
	mv	s4, a2
	mv	s5, a1
	mv	s2, a0
	lui	a0, %hi(_ZNSt7collateIcE2idE)
	addi	s1, a0, %lo(_ZNSt7collateIcE2idE)
	mv	a0, s1
	call	_ZNKSt6locale2id5_M_idEv
	lw	a1, 0(s6)
	lw	a1, 4(a1)
	slli	a0, a0, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	beqz	a0, .LBB33_36
# %bb.1:
	lw	a1, 0(s5)
	lw	a3, 0(s4)
	lw	a2, 0(a0)
	lw	a4, -12(a1)
	lw	a5, -12(a3)
	lw	s0, 8(a2)
	add	a2, a1, a4
	add	a4, a3, a5
	jalr	s0
	mv	s0, a0
	mv	a0, s1
	call	_ZNKSt6locale2id5_M_idEv
	lw	a1, 0(s6)
	lw	a1, 4(a1)
	slli	a0, a0, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	bltz	s0, .LBB33_11
# %bb.2:
	beqz	a0, .LBB33_36
# %bb.3:
	lw	a1, 0(s5)
	lw	a3, 0(s3)
	lw	a2, 0(a0)
	lw	a4, -12(a1)
	lw	a5, -12(a3)
	lw	s1, 8(a2)
	add	a2, a1, a4
	add	a4, a3, a5
	jalr	s1
	bltz	a0, .LBB33_20
# %bb.4:
	lui	a0, %hi(_ZNSt7collateIcE2idE)
	addi	a0, a0, %lo(_ZNSt7collateIcE2idE)
	call	_ZNKSt6locale2id5_M_idEv
	lw	a1, 0(s6)
	lw	a1, 4(a1)
	slli	a0, a0, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	beqz	a0, .LBB33_36
# %bb.5:
	lw	a1, 0(s4)
	lw	a3, 0(s3)
	lw	a2, 0(a0)
	lw	a4, -12(a1)
	lw	a5, -12(a3)
	lw	s1, 8(a2)
	add	a2, a1, a4
	add	a4, a3, a5
	jalr	s1
	lw	a1, 0(s2)
	lw	a2, -4(a1)
	bltz	a0, .LBB33_25
# %bb.6:
	bgez	a2, .LBB33_8
# %bb.7:
	sw	zero, -4(a1)
.LBB33_8:
	lw	a0, 0(s4)
	lw	a2, -4(a0)
	bgez	a2, .LBB33_10
# %bb.9:
	sw	zero, -4(a0)
.LBB33_10:
	sw	a0, 0(s2)
	sw	a1, 0(s4)
	j	.LBB33_35
.LBB33_11:
	beqz	a0, .LBB33_36
# %bb.12:
	lw	a1, 0(s4)
	lw	a3, 0(s3)
	lw	a2, 0(a0)
	lw	a4, -12(a1)
	lw	a5, -12(a3)
	lw	s1, 8(a2)
	add	a2, a1, a4
	add	a4, a3, a5
	jalr	s1
	bltz	a0, .LBB33_30
# %bb.13:
	lui	a0, %hi(_ZNSt7collateIcE2idE)
	addi	a0, a0, %lo(_ZNSt7collateIcE2idE)
	call	_ZNKSt6locale2id5_M_idEv
	lw	a1, 0(s6)
	lw	a1, 4(a1)
	slli	a0, a0, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	beqz	a0, .LBB33_36
# %bb.14:
	lw	a1, 0(s5)
	lw	a3, 0(s3)
	lw	a2, 0(a0)
	lw	a4, -12(a1)
	lw	a5, -12(a3)
	lw	s1, 8(a2)
	add	a2, a1, a4
	add	a4, a3, a5
	jalr	s1
	lw	a1, 0(s2)
	lw	a2, -4(a1)
	bltz	a0, .LBB33_25
# %bb.15:
	bgez	a2, .LBB33_17
# %bb.16:
	sw	zero, -4(a1)
.LBB33_17:
	lw	a0, 0(s5)
	lw	a2, -4(a0)
	bgez	a2, .LBB33_19
# %bb.18:
	sw	zero, -4(a0)
.LBB33_19:
	sw	a0, 0(s2)
	sw	a1, 0(s5)
	j	.LBB33_35
.LBB33_20:
	lw	a0, 0(s2)
	lw	a1, -4(a0)
	bgez	a1, .LBB33_22
# %bb.21:
	sw	zero, -4(a0)
.LBB33_22:
	lw	a1, 0(s5)
	lw	a2, -4(a1)
	bgez	a2, .LBB33_24
# %bb.23:
	sw	zero, -4(a1)
.LBB33_24:
	sw	a1, 0(s2)
	sw	a0, 0(s5)
	j	.LBB33_35
.LBB33_25:
	bgez	a2, .LBB33_27
# %bb.26:
	sw	zero, -4(a1)
.LBB33_27:
	lw	a0, 0(s3)
	lw	a2, -4(a0)
	bgez	a2, .LBB33_29
# %bb.28:
	sw	zero, -4(a0)
.LBB33_29:
	sw	a0, 0(s2)
	sw	a1, 0(s3)
	j	.LBB33_35
.LBB33_30:
	lw	a0, 0(s2)
	lw	a1, -4(a0)
	bgez	a1, .LBB33_32
# %bb.31:
	sw	zero, -4(a0)
.LBB33_32:
	lw	a1, 0(s4)
	lw	a2, -4(a1)
	bgez	a2, .LBB33_34
# %bb.33:
	sw	zero, -4(a1)
.LBB33_34:
	sw	a1, 0(s2)
	sw	a0, 0(s4)
.LBB33_35:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	lw	s6, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB33_36:
	call	_ZSt16__throw_bad_castv
.Lfunc_end33:
	.size	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_SB_T0_, .Lfunc_end33-_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_SB_T0_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEET_SB_SB_SB_T0_,"axG",@progbits,_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEET_SB_SB_SB_T0_,comdat
	.weak	_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEET_SB_SB_SB_T0_ # -- Begin function _ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEET_SB_SB_SB_T0_
	.p2align	1
	.type	_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEET_SB_SB_SB_T0_,@function
_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEET_SB_SB_SB_T0_: # @_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEET_SB_SB_SB_T0_
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	mv	s2, a3
	mv	s3, a2
	mv	s5, a1
	mv	s6, a0
	lui	a0, %hi(_ZNSt7collateIcE2idE)
	addi	s4, a0, %lo(_ZNSt7collateIcE2idE)
	j	.LBB34_2
.LBB34_1:                               #   in Loop: Header=BB34_2 Depth=1
	sw	a1, 0(s7)
	sw	a0, 0(s5)
	addi	s6, s7, 4
.LBB34_2:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB34_4 Depth 2
                                        #     Child Loop BB34_7 Depth 2
	mv	a0, s4
	call	_ZNKSt6locale2id5_M_idEv
	lw	a1, 0(s2)
	lw	a1, 4(a1)
	slli	a0, a0, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	beqz	a0, .LBB34_15
# %bb.3:                                #   in Loop: Header=BB34_2 Depth=1
	mv	s7, s6
.LBB34_4:                               #   Parent Loop BB34_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a1, 0(s7)
	lw	a3, 0(s3)
	lw	a2, 0(a0)
	lw	a4, -12(a1)
	lw	a5, -12(a3)
	lw	s0, 8(a2)
	add	a2, a1, a4
	add	a4, a3, a5
	jalr	s0
	bgez	a0, .LBB34_6
# %bb.5:                                #   in Loop: Header=BB34_4 Depth=2
	addi	s7, s7, 4
	mv	a0, s4
	call	_ZNKSt6locale2id5_M_idEv
	lw	a1, 0(s2)
	lw	a1, 4(a1)
	slli	a0, a0, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	addi	s6, s6, 4
	bnez	a0, .LBB34_4
	j	.LBB34_15
.LBB34_6:                               #   in Loop: Header=BB34_2 Depth=1
	mv	s0, s5
.LBB34_7:                               #   Parent Loop BB34_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	mv	a0, s4
	call	_ZNKSt6locale2id5_M_idEv
	lw	a1, 0(s2)
	lw	a1, 4(a1)
	slli	a0, a0, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	beqz	a0, .LBB34_15
# %bb.8:                                #   in Loop: Header=BB34_7 Depth=2
	lw	a1, 0(s3)
	lw	a3, -4(s0)
	lw	a2, 0(a0)
	lw	a4, -12(a1)
	lw	a5, -12(a3)
	lw	s1, 8(a2)
	addi	s5, s0, -4
	add	a2, a1, a4
	add	a4, a3, a5
	jalr	s1
	mv	s0, s5
	bltz	a0, .LBB34_7
# %bb.9:                                #   in Loop: Header=BB34_2 Depth=1
	bgeu	s7, s5, .LBB34_14
# %bb.10:                               #   in Loop: Header=BB34_2 Depth=1
	lw	a0, 0(s7)
	lw	a1, -4(a0)
	bgez	a1, .LBB34_12
# %bb.11:                               #   in Loop: Header=BB34_2 Depth=1
	sw	zero, -4(a0)
.LBB34_12:                              #   in Loop: Header=BB34_2 Depth=1
	lw	a1, 0(s5)
	lw	a2, -4(a1)
	bgez	a2, .LBB34_1
# %bb.13:                               #   in Loop: Header=BB34_2 Depth=1
	sw	zero, -4(a1)
	j	.LBB34_1
.LBB34_14:
	mv	a0, s6
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB34_15:
	call	_ZSt16__throw_bad_castv
.Lfunc_end34:
	.size	_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEET_SB_SB_SB_T0_, .Lfunc_end34-_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEET_SB_SB_SB_T0_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,"axG",@progbits,_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,comdat
	.weak	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_ # -- Begin function _ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
	.p2align	1
	.type	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,@function
_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_: # @_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
.Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception14
# %bb.0:
	addi	sp, sp, -64
	.cfi_def_cfa_offset 64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	sw	s4, 40(sp)                      # 4-byte Folded Spill
	sw	s5, 36(sp)                      # 4-byte Folded Spill
	sw	s6, 32(sp)                      # 4-byte Folded Spill
	sw	s7, 28(sp)                      # 4-byte Folded Spill
	sw	s8, 24(sp)                      # 4-byte Folded Spill
	sw	s9, 20(sp)                      # 4-byte Folded Spill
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
	beq	a0, a1, .LBB35_25
# %bb.1:
	mv	s2, a1
	mv	s9, a0
	addi	s1, a0, 4
	beq	s1, a1, .LBB35_25
# %bb.2:
	mv	s3, a2
	lui	a0, %hi(_ZNSt7collateIcE2idE)
	addi	s4, a0, %lo(_ZNSt7collateIcE2idE)
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s5, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s6, s5, 12
	lui	s7, %hi(__libc_single_threaded)
	li	s8, -1
	j	.LBB35_5
.LBB35_3:                               #   in Loop: Header=BB35_5 Depth=1
	addi	a0, a2, -12
	sw	a1, 0(s9)
	bne	a0, s5, .LBB35_20
.LBB35_4:                               #   in Loop: Header=BB35_5 Depth=1
	addi	s1, s1, 4
	beq	s1, s2, .LBB35_25
.LBB35_5:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB35_12 Depth 2
	mv	a0, s4
	call	_ZNKSt6locale2id5_M_idEv
	lw	a1, 0(s3)
	lw	a1, 4(a1)
	slli	a0, a0, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	beqz	a0, .LBB35_26
# %bb.6:                                #   in Loop: Header=BB35_5 Depth=1
	lw	a1, 0(s1)
	lw	a3, 0(s9)
	lw	a2, 0(a0)
	lw	a4, -12(a1)
	lw	a5, -12(a3)
	lw	s0, 8(a2)
	add	a2, a1, a4
	add	a4, a3, a5
	jalr	s0
	bltz	a0, .LBB35_9
# %bb.7:                                #   in Loop: Header=BB35_5 Depth=1
	addi	a0, sp, 12
	mv	a1, s3
	call	_ZNSt6localeC1ERKS_
	addi	a0, sp, 16
	addi	a1, sp, 12
	call	_ZNSt6localeC1ERKS_
.Ltmp321:
	addi	a1, sp, 16
	mv	a0, s1
	call	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_
.Ltmp322:
# %bb.8:                                #   in Loop: Header=BB35_5 Depth=1
	addi	a0, sp, 16
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 12
	call	_ZNSt6localeD1Ev
	j	.LBB35_4
.LBB35_9:                               #   in Loop: Header=BB35_5 Depth=1
	lw	a1, 0(s1)
	sub	a0, s1, s9
	srai	a0, a0, 2
	sw	s6, 0(s1)
	blez	a0, .LBB35_16
# %bb.10:                               #   in Loop: Header=BB35_5 Depth=1
	slli	a0, a0, 2
	sub	a0, s1, a0
	mv	a2, s1
	j	.LBB35_12
.LBB35_11:                              #   in Loop: Header=BB35_12 Depth=2
	addi	a5, a2, -4
	sw	a4, 0(a2)
	sw	a3, -4(a2)
	mv	a2, a5
	beq	a5, a0, .LBB35_16
.LBB35_12:                              #   Parent Loop BB35_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a3, 0(a2)
	lw	a4, -4(a3)
	bgez	a4, .LBB35_14
# %bb.13:                               #   in Loop: Header=BB35_12 Depth=2
	sw	zero, -4(a3)
.LBB35_14:                              #   in Loop: Header=BB35_12 Depth=2
	lw	a4, -4(a2)
	lw	a5, -4(a4)
	bgez	a5, .LBB35_11
# %bb.15:                               #   in Loop: Header=BB35_12 Depth=2
	sw	zero, -4(a4)
	j	.LBB35_11
.LBB35_16:                              #   in Loop: Header=BB35_5 Depth=1
	lw	a2, 0(s9)
	lw	a0, -4(a2)
	bltz	a0, .LBB35_18
# %bb.17:                               #   in Loop: Header=BB35_5 Depth=1
	lw	a0, -4(a1)
	bgez	a0, .LBB35_3
	j	.LBB35_19
.LBB35_18:                              #   in Loop: Header=BB35_5 Depth=1
	sw	zero, -4(a2)
	lw	a0, -4(a1)
	bgez	a0, .LBB35_3
.LBB35_19:                              #   in Loop: Header=BB35_5 Depth=1
	sw	zero, -4(a1)
	j	.LBB35_3
.LBB35_20:                              #   in Loop: Header=BB35_5 Depth=1
	lbu	a1, %lo(__libc_single_threaded)(s7)
	beqz	a1, .LBB35_22
# %bb.21:                               #   in Loop: Header=BB35_5 Depth=1
	lw	a1, -4(a2)
	addi	a3, a1, -1
	sw	a3, -4(a2)
	j	.LBB35_23
.LBB35_22:                              #   in Loop: Header=BB35_5 Depth=1
	addi	a2, a2, -4
	amoadd.w.aqrl	a1, s8, (a2)
.LBB35_23:                              #   in Loop: Header=BB35_5 Depth=1
	bgtz	a1, .LBB35_4
# %bb.24:                               #   in Loop: Header=BB35_5 Depth=1
	call	_ZdlPv
	j	.LBB35_4
.LBB35_25:
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	lw	s5, 36(sp)                      # 4-byte Folded Reload
	lw	s6, 32(sp)                      # 4-byte Folded Reload
	lw	s7, 28(sp)                      # 4-byte Folded Reload
	lw	s8, 24(sp)                      # 4-byte Folded Reload
	lw	s9, 20(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB35_26:
	call	_ZSt16__throw_bad_castv
.LBB35_27:
.Ltmp323:
	mv	s0, a0
	addi	a0, sp, 16
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 12
	call	_ZNSt6localeD1Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end35:
	.size	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_, .Lfunc_end35-_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
	.cfi_endproc
	.section	.gcc_except_table._ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,"aG",@progbits,_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,comdat
	.p2align	2, 0x0
GCC_except_table35:
.Lexception14:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end14-.Lcst_begin14
.Lcst_begin14:
	.word	.Lfunc_begin14-.Lfunc_begin14   # >> Call Site 1 <<
	.word	.Ltmp321-.Lfunc_begin14         #   Call between .Lfunc_begin14 and .Ltmp321
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp321-.Lfunc_begin14         # >> Call Site 2 <<
	.word	.Ltmp322-.Ltmp321               #   Call between .Ltmp321 and .Ltmp322
	.word	.Ltmp323-.Lfunc_begin14         #     jumps to .Ltmp323
	.byte	0                               #   On action: cleanup
	.word	.Ltmp322-.Lfunc_begin14         # >> Call Site 3 <<
	.word	.Lfunc_end35-.Ltmp322           #   Call between .Ltmp322 and .Lfunc_end35
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end14:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_,"axG",@progbits,_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_,comdat
	.weak	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_ # -- Begin function _ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_
	.p2align	1
	.type	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_,@function
_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_: # @_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_
.Lfunc_begin15:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception15
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	mv	s1, a0
	lw	s4, 0(a0)
	mv	s2, a1
	sw	s4, 4(sp)
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	sw	a0, 0(s1)
	lui	a0, %hi(_ZNSt7collateIcE2idE)
	addi	s3, a0, %lo(_ZNSt7collateIcE2idE)
	mv	a0, s3
	call	_ZNKSt6locale2id5_M_idEv
	lw	a1, 0(s2)
	lw	a1, 4(a1)
	slli	a0, a0, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	bnez	a0, .LBB36_4
.LBB36_1:
.Ltmp327:
	call	_ZSt16__throw_bad_castv
.Ltmp328:
# %bb.2:
.LBB36_3:                               #   in Loop: Header=BB36_4 Depth=1
	addi	s0, s1, -4
	sw	a0, 0(s1)
	sw	a1, -4(s1)
	mv	a0, s3
	call	_ZNKSt6locale2id5_M_idEv
	lw	a1, 0(s2)
	lw	a1, 4(a1)
	slli	a0, a0, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	mv	s1, s0
	beqz	a0, .LBB36_1
.LBB36_4:                               # =>This Inner Loop Header: Depth=1
	lw	a3, -4(s1)
	lw	a1, 0(a0)
	lw	a2, -12(s4)
	lw	a4, -12(a3)
	lw	a5, 8(a1)
	add	a2, a2, s4
	add	a4, a4, a3
.Ltmp324:
	mv	a1, s4
	jalr	a5
.Ltmp325:
# %bb.5:                                #   in Loop: Header=BB36_4 Depth=1
	lw	a1, 0(s1)
	lw	a2, -4(a1)
	bgez	a0, .LBB36_10
# %bb.6:                                #   in Loop: Header=BB36_4 Depth=1
	bgez	a2, .LBB36_8
# %bb.7:                                #   in Loop: Header=BB36_4 Depth=1
	sw	zero, -4(a1)
.LBB36_8:                               #   in Loop: Header=BB36_4 Depth=1
	lw	a0, -4(s1)
	lw	a2, -4(a0)
	bgez	a2, .LBB36_3
# %bb.9:                                #   in Loop: Header=BB36_4 Depth=1
	sw	zero, -4(a0)
	j	.LBB36_3
.LBB36_10:
	bltz	a2, .LBB36_14
# %bb.11:
	lw	a0, -4(s4)
	bltz	a0, .LBB36_15
.LBB36_12:
	sw	s4, 0(s1)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	a1, 4(sp)
	bne	a0, a2, .LBB36_16
.LBB36_13:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB36_14:
	sw	zero, -4(a1)
	lw	a0, -4(s4)
	bgez	a0, .LBB36_12
.LBB36_15:
	sw	zero, -4(s4)
	j	.LBB36_12
.LBB36_16:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB36_18
# %bb.17:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB36_19
.LBB36_18:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB36_19:
	bgtz	a2, .LBB36_13
# %bb.20:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	tail	_ZdlPv
.LBB36_21:
.Ltmp326:
	j	.LBB36_23
.LBB36_22:
.Ltmp329:
.LBB36_23:
	mv	s0, a0
	addi	a0, sp, 4
	call	_ZNSsD2Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end36:
	.size	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_, .Lfunc_end36-_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_
	.cfi_endproc
	.section	.gcc_except_table._ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_,"aG",@progbits,_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_,comdat
	.p2align	2, 0x0
GCC_except_table36:
.Lexception15:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end15-.Lcst_begin15
.Lcst_begin15:
	.word	.Ltmp327-.Lfunc_begin15         # >> Call Site 1 <<
	.word	.Ltmp328-.Ltmp327               #   Call between .Ltmp327 and .Ltmp328
	.word	.Ltmp329-.Lfunc_begin15         #     jumps to .Ltmp329
	.byte	0                               #   On action: cleanup
	.word	.Ltmp324-.Lfunc_begin15         # >> Call Site 2 <<
	.word	.Ltmp325-.Ltmp324               #   Call between .Ltmp324 and .Ltmp325
	.word	.Ltmp326-.Lfunc_begin15         #     jumps to .Ltmp326
	.byte	0                               #   On action: cleanup
	.word	.Ltmp325-.Lfunc_begin15         # >> Call Site 3 <<
	.word	.Lfunc_end36-.Ltmp325           #   Call between .Ltmp325 and .Lfunc_end36
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end15:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt6locale5_Impl19_M_remove_referenceEv,"axG",@progbits,_ZNSt6locale5_Impl19_M_remove_referenceEv,comdat
	.weak	_ZNSt6locale5_Impl19_M_remove_referenceEv # -- Begin function _ZNSt6locale5_Impl19_M_remove_referenceEv
	.p2align	1
	.type	_ZNSt6locale5_Impl19_M_remove_referenceEv,@function
_ZNSt6locale5_Impl19_M_remove_referenceEv: # @_ZNSt6locale5_Impl19_M_remove_referenceEv
	.cfi_startproc
# %bb.0:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB37_3
# %bb.1:
	lw	a1, 0(a0)
	addi	a2, a1, -1
	sw	a2, 0(a0)
	li	a2, 1
	bne	a1, a2, .LBB37_4
.LBB37_2:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	call	_ZNSt6locale5_ImplD1Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB37_3:
	li	a1, -1
	amoadd.w.aqrl	a1, a1, (a0)
	li	a2, 1
	beq	a1, a2, .LBB37_2
.LBB37_4:
	ret
.Lfunc_end37:
	.size	_ZNSt6locale5_Impl19_M_remove_referenceEv, .Lfunc_end37-_ZNSt6locale5_Impl19_M_remove_referenceEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj,"axG",@progbits,_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj,comdat
	.weak	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj # -- Begin function _ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
	.p2align	1
	.type	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj,@function
_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj: # @_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	sw	s8, 8(sp)                       # 4-byte Folded Spill
	sw	s9, 4(sp)                       # 4-byte Folded Spill
	sw	s10, 0(sp)                      # 4-byte Folded Spill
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
	mv	s3, a0
	lw	s1, 0(a0)
	lw	s10, -12(s1)
	mv	s4, a3
	mv	s5, a2
	mv	s8, a1
	lw	a0, -8(s1)
	sub	s7, a3, a2
	add	s7, s7, s10
	add	s9, a2, a1
	sub	s2, s10, s9
	bltu	a0, s7, .LBB38_4
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB38_23
# %bb.2:
	lw	a0, -4(s1)
	blez	a0, .LBB38_24
.LBB38_3:
	lw	s1, 0(s3)
.LBB38_4:
	lui	a0, 65536
	addi	a0, a0, -1
	bgeu	s7, a0, .LBB38_42
# %bb.5:
	lw	a1, -8(s1)
	slli	s0, a1, 1
	bgeu	s7, s0, .LBB38_8
# %bb.6:
	bgeu	a1, s7, .LBB38_9
.LBB38_7:
	slli	a0, s0, 2
	bltu	a1, s0, .LBB38_10
	j	.LBB38_14
.LBB38_8:
	mv	s0, s7
	bltu	a1, s7, .LBB38_7
.LBB38_9:
	mv	s0, s7
	slli	a0, s7, 2
	bgeu	a1, s7, .LBB38_14
.LBB38_10:
	addi	a1, a0, 32
	lui	a2, 1
	addi	a3, a2, 1
	bltu	a1, a3, .LBB38_14
# %bb.11:
	addi	a0, a2, -4
	and	a0, a0, a1
	sub	a2, a2, a0
	srli	a2, a2, 2
	add	s0, s0, a2
	lui	a0, 65536
	addi	a0, a0, -2
	bltu	s0, a0, .LBB38_13
# %bb.12:
	mv	s0, a0
.LBB38_13:
	slli	a0, s0, 2
.LBB38_14:
	addi	a0, a0, 16
	bltz	a0, .LBB38_36
# %bb.15:
	call	_Znwj
	sw	s0, 4(a0)
	sw	zero, 8(a0)
	addi	s6, a0, 12
	beqz	s8, .LBB38_18
# %bb.16:
	li	a1, 1
	bne	s8, a1, .LBB38_19
# %bb.17:
	lw	a1, 0(s1)
	sw	a1, 0(s6)
.LBB38_18:
	bne	s10, s9, .LBB38_20
	j	.LBB38_30
.LBB38_19:
	mv	s0, a0
	mv	a0, s6
	mv	a1, s1
	mv	a2, s8
	call	wmemcpy
	mv	a0, s0
	lw	s1, 0(s3)
	beq	s10, s9, .LBB38_30
.LBB38_20:
	beqz	s2, .LBB38_30
# %bb.21:
	slli	s8, s8, 2
	slli	s4, s4, 2
	add	s4, s4, s8
	add	a0, a0, s4
	addi	a0, a0, 12
	slli	s5, s5, 2
	add	a1, s8, s5
	li	a2, 1
	add	a1, a1, s1
	bne	s2, a2, .LBB38_29
# %bb.22:
	lw	a1, 0(a1)
	sw	a1, 0(a0)
	j	.LBB38_30
.LBB38_23:
	lw	a0, -4(s1)
	fence	r, rw
	bgtz	a0, .LBB38_3
.LBB38_24:
	lw	s6, 0(s3)
	beq	s4, s5, .LBB38_32
# %bb.25:
	beq	s10, s9, .LBB38_32
# %bb.26:
	beqz	s2, .LBB38_32
# %bb.27:
	slli	s8, s8, 2
	add	a1, s6, s8
	slli	a0, s4, 2
	add	a0, a0, a1
	slli	s5, s5, 2
	li	a2, 1
	add	a1, a1, s5
	bne	s2, a2, .LBB38_34
# %bb.28:
	lw	a1, 0(a1)
	sw	a1, 0(a0)
	j	.LBB38_32
.LBB38_29:
	mv	a2, s2
	call	wmemcpy
	lw	s1, 0(s3)
.LBB38_30:
	addi	a0, s1, -12
	lui	a1, %hi(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	addi	a1, a1, %lo(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	bne	a0, a1, .LBB38_37
.LBB38_31:
	sw	s6, 0(s3)
.LBB38_32:
	addi	a0, s6, -12
	lui	a1, %hi(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	addi	a1, a1, %lo(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	bne	a0, a1, .LBB38_35
.LBB38_33:
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	lw	s8, 8(sp)                       # 4-byte Folded Reload
	lw	s9, 4(sp)                       # 4-byte Folded Reload
	lw	s10, 0(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB38_34:
	mv	a2, s2
	call	wmemmove
	lw	s6, 0(s3)
	j	.LBB38_32
.LBB38_35:
	sw	zero, -4(s6)
	sw	s7, -12(s6)
	slli	s7, s7, 2
	add	s6, s6, s7
	sw	zero, 0(s6)
	j	.LBB38_33
.LBB38_36:
	call	_ZSt17__throw_bad_allocv
.LBB38_37:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB38_39
# %bb.38:
	lw	a1, -4(s1)
	addi	a2, a1, -1
	sw	a2, -4(s1)
	j	.LBB38_40
.LBB38_39:
	addi	s1, s1, -4
	li	a1, -1
	amoadd.w.aqrl	a1, a1, (s1)
.LBB38_40:
	bgtz	a1, .LBB38_31
# %bb.41:
	call	_ZdlPv
	j	.LBB38_31
.LBB38_42:
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end38:
	.size	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj, .Lfunc_end38-_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E,"axG",@progbits,_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E,comdat
	.weak	_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E # -- Begin function _ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E
	.p2align	1
	.type	_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E,@function
_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E: # @_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E
.Lfunc_begin16:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception16
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	mv	s3, a2
	mv	s2, a1
	mv	s0, a0
	addi	a0, sp, 23
	mv	a1, s0
	li	a2, 0
	call	_ZNSi6sentryC1ERSib
	lbu	a0, 23(sp)
	beqz	a0, .LBB39_5
# %bb.1:
	sw	zero, 16(sp)
	mv	a0, s3
	call	strlen
	lw	a1, 0(s0)
	lw	a1, -12(a1)
	mv	s4, a0
	add	a1, a1, s0
	addi	a1, a1, 108
	addi	a0, sp, 12
	call	_ZNSt6localeC1ERKS_
	lui	a0, %hi(_ZNSt8time_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE2idE)
	addi	a0, a0, %lo(_ZNSt8time_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE2idE)
	call	_ZNKSt6locale2id5_M_idEv
	lw	a1, 12(sp)
	lw	a1, 4(a1)
	slli	a0, a0, 2
	add	a0, a0, a1
	lw	s1, 0(a0)
	beqz	s1, .LBB39_6
# %bb.2:
	add	s4, s4, s3
	addi	a0, sp, 12
	call	_ZNSt6localeD1Ev
	lw	a0, 0(s0)
	lw	a5, -12(a0)
	add	a5, a5, s0
	lw	a1, 120(a5)
.Ltmp330:
	sw	s4, 4(sp)
	li	a2, -1
	li	a4, -1
	addi	a6, sp, 16
	sw	s3, 0(sp)
	mv	a0, s1
	li	a3, 0
	mv	a7, s2
	call	_ZNKSt8time_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE3getES3_S3_RSt8ios_baseRSt12_Ios_IostateP2tmPKcSC_
.Ltmp331:
# %bb.3:
	lw	a1, 16(sp)
	beqz	a1, .LBB39_5
.LBB39_4:
	lw	a0, 0(s0)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a2, 20(a0)
	or	a1, a1, a2
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LBB39_5:
	mv	a0, s0
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB39_6:
.Ltmp333:
	call	_ZSt16__throw_bad_castv
.Ltmp334:
# %bb.7:
.LBB39_8:
.Ltmp332:
	mv	s2, a1
	mv	s1, a0
	j	.LBB39_10
.LBB39_9:
.Ltmp335:
	mv	s2, a1
	mv	s1, a0
	addi	a0, sp, 12
	call	_ZNSt6localeD1Ev
.LBB39_10:
	mv	a0, s1
	call	__cxa_begin_catch
	lw	a0, 0(s0)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a1, 20(a0)
	ori	a1, a1, 1
	li	a2, 2
	sw	a1, 20(a0)
	beq	s2, a2, .LBB39_13
# %bb.11:
	lbu	a0, 16(a0)
	andi	a0, a0, 1
	bnez	a0, .LBB39_15
# %bb.12:
	call	__cxa_end_catch
	lw	a1, 16(sp)
	bnez	a1, .LBB39_4
	j	.LBB39_5
.LBB39_13:
.Ltmp341:
	call	__cxa_rethrow
.Ltmp342:
# %bb.14:
.LBB39_15:
.Ltmp336:
	call	__cxa_rethrow
.Ltmp337:
# %bb.16:
.LBB39_17:
.Ltmp338:
	mv	s0, a0
.Ltmp339:
	call	__cxa_end_catch
.Ltmp340:
	j	.LBB39_19
.LBB39_18:
.Ltmp343:
	mv	s0, a0
.Ltmp344:
	call	__cxa_end_catch
.Ltmp345:
.LBB39_19:
	mv	a0, s0
	call	_Unwind_Resume
.LBB39_20:
.Ltmp346:
	call	__clang_call_terminate
.Lfunc_end39:
	.size	_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E, .Lfunc_end39-_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E
	.cfi_endproc
	.section	.gcc_except_table._ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E,"aG",@progbits,_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E,comdat
	.p2align	2, 0x0
GCC_except_table39:
.Lexception16:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase7-.Lttbaseref7
.Lttbaseref7:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end16-.Lcst_begin16
.Lcst_begin16:
	.word	.Lfunc_begin16-.Lfunc_begin16   # >> Call Site 1 <<
	.word	.Ltmp330-.Lfunc_begin16         #   Call between .Lfunc_begin16 and .Ltmp330
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp330-.Lfunc_begin16         # >> Call Site 2 <<
	.word	.Ltmp331-.Ltmp330               #   Call between .Ltmp330 and .Ltmp331
	.word	.Ltmp332-.Lfunc_begin16         #     jumps to .Ltmp332
	.byte	3                               #   On action: 2
	.word	.Ltmp331-.Lfunc_begin16         # >> Call Site 3 <<
	.word	.Ltmp333-.Ltmp331               #   Call between .Ltmp331 and .Ltmp333
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp333-.Lfunc_begin16         # >> Call Site 4 <<
	.word	.Ltmp334-.Ltmp333               #   Call between .Ltmp333 and .Ltmp334
	.word	.Ltmp335-.Lfunc_begin16         #     jumps to .Ltmp335
	.byte	3                               #   On action: 2
	.word	.Ltmp334-.Lfunc_begin16         # >> Call Site 5 <<
	.word	.Ltmp341-.Ltmp334               #   Call between .Ltmp334 and .Ltmp341
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp341-.Lfunc_begin16         # >> Call Site 6 <<
	.word	.Ltmp342-.Ltmp341               #   Call between .Ltmp341 and .Ltmp342
	.word	.Ltmp343-.Lfunc_begin16         #     jumps to .Ltmp343
	.byte	0                               #   On action: cleanup
	.word	.Ltmp336-.Lfunc_begin16         # >> Call Site 7 <<
	.word	.Ltmp337-.Ltmp336               #   Call between .Ltmp336 and .Ltmp337
	.word	.Ltmp338-.Lfunc_begin16         #     jumps to .Ltmp338
	.byte	0                               #   On action: cleanup
	.word	.Ltmp339-.Lfunc_begin16         # >> Call Site 8 <<
	.word	.Ltmp345-.Ltmp339               #   Call between .Ltmp339 and .Ltmp345
	.word	.Ltmp346-.Lfunc_begin16         #     jumps to .Ltmp346
	.byte	1                               #   On action: 1
	.word	.Ltmp345-.Lfunc_begin16         # >> Call Site 9 <<
	.word	.Lfunc_end39-.Ltmp345           #   Call between .Ltmp345 and .Lfunc_end39
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end16:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.byte	2                               # >> Action Record 2 <<
                                        #   Catch TypeInfo 2
	.byte	125                             #   Continue to action 1
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
.Ltmp349:                               # TypeInfo 2
	.word	.L_ZTIN10__cxxabiv115__forced_unwindE.DW.stub-.Ltmp349
	.word	0                               # TypeInfo 1
.Lttbase7:
	.p2align	2, 0x0
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"1'234'567 yyy 2,5"
	.size	.L.str, 18

	.type	.L.str.1,@object                # @.str.1
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.1:
	.word	32                              # 0x20
	.word	0                               # 0x0
	.size	.L.str.1, 8

	.type	.L.str.5,@object                # @.str.5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.5:
	.asciz	"%Y-%m-%d %A"
	.size	.L.str.5, 12

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"2024-02-29"
	.size	.L.str.6, 11

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"%Y-%m-%d"
	.size	.L.str.7, 9

	.type	_ZTV1PIcE,@object               # @_ZTV1PIcE
	.section	.rodata._ZTV1PIcE,"aG",@progbits,_ZTV1PIcE,comdat
	.weak	_ZTV1PIcE
	.p2align	2, 0x0
_ZTV1PIcE:
	.word	0
	.word	_ZTI1PIcE
	.word	_ZNSt8numpunctIcED2Ev
	.word	_ZN1PIcED0Ev
	.word	_ZNK1PIcE16do_decimal_pointEv
	.word	_ZNK1PIcE16do_thousands_sepEv
	.word	_ZNK1PIcE11do_groupingEv
	.word	_ZNK1PIcE11do_truenameEv
	.word	_ZNKSt8numpunctIcE12do_falsenameEv
	.size	_ZTV1PIcE, 36

	.type	_ZTS1PIcE,@object               # @_ZTS1PIcE
	.section	.rodata._ZTS1PIcE,"aG",@progbits,_ZTS1PIcE,comdat
	.weak	_ZTS1PIcE
_ZTS1PIcE:
	.asciz	"1PIcE"
	.size	_ZTS1PIcE, 6

	.type	_ZTI1PIcE,@object               # @_ZTI1PIcE
	.section	.rodata._ZTI1PIcE,"aG",@progbits,_ZTI1PIcE,comdat
	.weak	_ZTI1PIcE
	.p2align	2, 0x0
_ZTI1PIcE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTS1PIcE
	.word	_ZTISt8numpunctIcE
	.size	_ZTI1PIcE, 12

	.type	.L.str.9,@object                # @.str.9
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.9:
	.asciz	"basic_string::_S_create"
	.size	.L.str.9, 24

	.type	_ZTV1PIwE,@object               # @_ZTV1PIwE
	.section	.rodata._ZTV1PIwE,"aG",@progbits,_ZTV1PIwE,comdat
	.weak	_ZTV1PIwE
	.p2align	2, 0x0
_ZTV1PIwE:
	.word	0
	.word	_ZTI1PIwE
	.word	_ZNSt8numpunctIwED2Ev
	.word	_ZN1PIwED0Ev
	.word	_ZNK1PIwE16do_decimal_pointEv
	.word	_ZNK1PIwE16do_thousands_sepEv
	.word	_ZNK1PIwE11do_groupingEv
	.word	_ZNK1PIwE11do_truenameEv
	.word	_ZNKSt8numpunctIwE12do_falsenameEv
	.size	_ZTV1PIwE, 36

	.type	_ZTS1PIwE,@object               # @_ZTS1PIwE
	.section	.rodata._ZTS1PIwE,"aG",@progbits,_ZTS1PIwE,comdat
	.weak	_ZTS1PIwE
_ZTS1PIwE:
	.asciz	"1PIwE"
	.size	_ZTS1PIwE, 6

	.type	_ZTI1PIwE,@object               # @_ZTI1PIwE
	.section	.rodata._ZTI1PIwE,"aG",@progbits,_ZTI1PIwE,comdat
	.weak	_ZTI1PIwE
	.p2align	2, 0x0
_ZTI1PIwE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTS1PIwE
	.word	_ZTISt8numpunctIwE
	.size	_ZTI1PIwE, 12

	.type	_ZTV2Up,@object                 # @_ZTV2Up
	.section	.rodata._ZTV2Up,"aG",@progbits,_ZTV2Up,comdat
	.weak	_ZTV2Up
	.p2align	2, 0x0
_ZTV2Up:
	.word	0
	.word	_ZTI2Up
	.word	_ZNSt7collateIcED2Ev
	.word	_ZN2UpD0Ev
	.word	_ZNK2Up10do_compareEPKcS1_S1_S1_
	.word	_ZNKSt7collateIcE12do_transformEPKcS2_
	.word	_ZNKSt7collateIcE7do_hashEPKcS2_
	.size	_ZTV2Up, 28

	.type	_ZTS2Up,@object                 # @_ZTS2Up
	.section	.rodata._ZTS2Up,"aG",@progbits,_ZTS2Up,comdat
	.weak	_ZTS2Up
_ZTS2Up:
	.asciz	"2Up"
	.size	_ZTS2Up, 4

	.type	_ZTI2Up,@object                 # @_ZTI2Up
	.section	.rodata._ZTI2Up,"aG",@progbits,_ZTI2Up,comdat
	.weak	_ZTI2Up
	.p2align	2, 0x0
_ZTI2Up:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTS2Up
	.word	_ZTISt7collateIcE
	.size	_ZTI2Up, 12

	.section	".linker-options","e",@llvm_linker_options
	.data
	.p2align	2, 0x0
.L_ZTIN10__cxxabiv115__forced_unwindE.DW.stub:
	.word	_ZTIN10__cxxabiv115__forced_unwindE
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
	.addrsig_sym _ZSt4cout
	.addrsig_sym _ZTVN10__cxxabiv120__si_class_type_infoE
	.addrsig_sym _ZTS1PIcE
	.addrsig_sym _ZTISt8numpunctIcE
	.addrsig_sym _ZTI1PIcE
	.addrsig_sym _ZNSs4_Rep20_S_empty_rep_storageE
	.addrsig_sym _ZTS1PIwE
	.addrsig_sym _ZTISt8numpunctIwE
	.addrsig_sym _ZTI1PIwE
	.addrsig_sym _ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	.addrsig_sym _ZTS2Up
	.addrsig_sym _ZTISt7collateIcE
	.addrsig_sym _ZTI2Up
	.addrsig_sym _ZNSt7collateIcE2idE
	.addrsig_sym _ZNSt8numpunctIcE2idE
	.addrsig_sym _ZNSt8numpunctIwE2idE
	.addrsig_sym _ZTIN10__cxxabiv115__forced_unwindE
	.addrsig_sym _ZNSt9money_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE2idE
	.addrsig_sym _ZNSt8time_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE2idE
	.addrsig_sym _ZNSt8time_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE2idE

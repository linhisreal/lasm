	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"older_strings.cpp"
                                        # Start of file scope inline assembly
	.globl	_ZSt21ios_base_library_initv

                                        # End of file scope inline assembly
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception0
# %bb.0:
	addi	sp, sp, -880
	.cfi_def_cfa_offset 880
	sw	ra, 876(sp)                     # 4-byte Folded Spill
	sw	s0, 872(sp)                     # 4-byte Folded Spill
	sw	s1, 868(sp)                     # 4-byte Folded Spill
	sw	s2, 864(sp)                     # 4-byte Folded Spill
	sw	s3, 860(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
.Ltmp0:
	li	a0, 16
	call	_Znwj
.Ltmp1:
# %bb.1:
	mv	a2, a0
	li	a1, 3
	sw	a1, 4(a0)
	sw	zero, 8(a0)
	addi	a0, a0, 12
	li	a3, 120
	sb	a3, 12(a2)
	sb	a3, 13(a2)
	lui	a4, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a4, a4, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sb	a3, 14(a2)
	bne	a2, a4, .LBB0_55
# %bb.2:
	sw	a0, 856(sp)
	lw	a1, 8(a2)
	bgez	a1, .LBB0_4
.LBB0_3:
.Ltmp3:
	addi	a1, sp, 84
	mv	a0, a2
	li	a2, 0
	call	_ZNSs4_Rep8_M_cloneERKSaIcEj
.Ltmp4:
.LBB0_4:
	lw	a1, 856(sp)
	sw	a0, 852(sp)
	xor	a0, a0, a1
	seqz	a1, a0
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	call	printf
.Ltmp6:
	lui	a0, %hi(.L.str.1)
	addi	a1, a0, %lo(.L.str.1)
	addi	a0, sp, 852
	li	a2, 2
	call	_ZNSs6appendEPKcj
.Ltmp7:
# %bb.5:
	lw	a2, 852(sp)
	lw	a0, -8(a2)
	lw	a1, 856(sp)
	li	a3, 5
	bltu	a0, a3, .LBB0_7
# %bb.6:
	lw	a3, -12(a2)
	j	.LBB0_8
.LBB0_7:
	li	a3, 0
.LBB0_8:
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	call	printf
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a1, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	lw	a0, 4(a1)
	addi	a1, a1, 12
	li	a2, 40
	sw	a1, 848(sp)
	bltu	a0, a2, .LBB0_13
# %bb.9:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	bnez	a1, .LBB0_11
# %bb.10:
	lui	a1, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+8)
	lw	a1, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+8)(a1)
	fence	r, rw
	bgtz	a1, .LBB0_12
	j	.LBB0_16
.LBB0_11:
	lui	a1, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+8)
	lw	a1, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+8)(a1)
	blez	a1, .LBB0_16
.LBB0_12:
	lw	a1, 848(sp)
	mv	a2, a0
.LBB0_13:
	lw	a3, -12(a1)
	addi	a0, a1, -12
	sub	a2, a2, a3
.Ltmp9:
	addi	a1, sp, 84
	call	_ZNSs4_Rep8_M_cloneERKSaIcEj
	mv	a1, a0
.Ltmp10:
# %bb.14:
	lw	a2, 848(sp)
	addi	a0, a2, -12
	lui	a3, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a3, a3, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, a3, .LBB0_59
.LBB0_15:
	sw	a1, 848(sp)
.LBB0_16:
	lw	a1, 852(sp)
	lw	a2, -12(a1)
	bnez	a2, .LBB0_19
# %bb.17:
.Ltmp340:
	lui	a0, %hi(.L.str.34)
	addi	a0, a0, %lo(.L.str.34)
	lui	a1, %hi(.L.str.43)
	addi	a1, a1, %lo(.L.str.43)
	li	a2, 1
	li	a3, 0
	call	_ZSt24__throw_out_of_range_fmtPKcz
.Ltmp341:
# %bb.18:
.LBB0_19:
	addi	a2, a2, -1
	li	a0, 3
	addi	a1, a1, 1
	bltu	a2, a0, .LBB0_21
# %bb.20:
	li	a2, 3
.LBB0_21:
.Ltmp11:
	addi	a0, sp, 848
	call	_ZNSs6assignEPKcj
.Ltmp12:
# %bb.22:
	lw	s0, 848(sp)
	lw	a0, -4(s0)
	bltz	a0, .LBB0_29
# %bb.23:
	lw	a1, -12(s0)
	beqz	a1, .LBB0_29
# %bb.24:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	bnez	a1, .LBB0_26
# %bb.25:
	lw	a0, -4(s0)
	fence	r, rw
.LBB0_26:
	blez	a0, .LBB0_28
# %bb.27:
.Ltmp13:
	addi	a0, sp, 848
	li	a1, 0
	li	a2, 0
	li	a3, 0
	call	_ZNSs9_M_mutateEjjj
.Ltmp14:
.LBB0_28:
	lw	s0, 848(sp)
	li	a0, -1
	sw	a0, -4(s0)
.LBB0_29:
.Ltmp15:
	addi	a0, sp, 848
	call	_ZNSs3endEv
.Ltmp16:
# %bb.30:
.Ltmp17:
	mv	a2, a0
	addi	a0, sp, 848
	li	a3, 5
	li	a4, 113
	mv	a1, s0
	call	_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_jc
.Ltmp18:
# %bb.31:
.Ltmp19:
	addi	a0, sp, 848
	li	a1, 7
	li	a2, 114
	call	_ZNSs6resizeEjc
.Ltmp20:
# %bb.32:
.Ltmp21:
	addi	a0, sp, 848
	li	a1, 115
	call	_ZNSs9push_backEc
.Ltmp22:
# %bb.33:
	lw	a0, 856(sp)
	lw	a1, -4(a0)
	bgez	a1, .LBB0_35
# %bb.34:
	sw	zero, -4(a0)
.LBB0_35:
	lw	a1, 848(sp)
	lw	a2, -4(a1)
	bgez	a2, .LBB0_37
# %bb.36:
	sw	zero, -4(a1)
.LBB0_37:
	sw	a1, 856(sp)
	sw	a0, 848(sp)
	lw	a2, -12(a1)
.Ltmp23:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp24:
# %bb.38:
.Ltmp25:
	li	a1, 124
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp26:
# %bb.39:
	lw	a1, 848(sp)
	lw	a2, -12(a1)
.Ltmp27:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp28:
# %bb.40:
.Ltmp29:
	li	a1, 124
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp30:
# %bb.41:
	mv	s0, a0
	lui	a0, %hi(.L.str.3)
	addi	a1, a0, %lo(.L.str.3)
	addi	a0, sp, 856
	li	a2, -1
	call	_ZNKSs5rfindEPKcj
	mv	a1, a0
.Ltmp31:
	mv	a0, s0
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp32:
# %bb.42:
	mv	s0, a0
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	addi	a0, sp, 856
	li	a2, 0
	call	_ZNKSs13find_first_ofEPKcj
	mv	a1, a0
.Ltmp33:
	mv	a0, s0
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp34:
# %bb.43:
	mv	s0, a0
	lui	a0, %hi(.L.str.5)
	addi	a1, a0, %lo(.L.str.5)
	addi	a0, sp, 856
	li	a2, -1
	call	_ZNKSs16find_last_not_ofEPKcj
	mv	a1, a0
.Ltmp35:
	mv	a0, s0
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp36:
# %bb.44:
	mv	s0, a0
	addi	a0, sp, 856
	addi	a1, sp, 848
	call	_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_
	slli	a0, a0, 24
	srli	a1, a0, 31
.Ltmp37:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp38:
# %bb.45:
.Ltmp39:
	li	a1, 10
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp40:
# %bb.46:
.Ltmp41:
	addi	a0, sp, 84
	addi	s0, sp, 84
	call	_ZNSt14basic_ifstreamIcSt11char_traitsIcEEC1Ev
.Ltmp42:
# %bb.47:
	lw	a0, 84(sp)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a1, 20(a0)
	li	a2, 4
	sw	a2, 16(a0)
.Ltmp44:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.Ltmp45:
# %bb.48:
.Ltmp46:
	lui	a0, %hi(.L.str.6)
	addi	a1, a0, %lo(.L.str.6)
	addi	a0, sp, 84
	li	a2, 8
	call	_ZNSt14basic_ifstreamIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode
.Ltmp47:
# %bb.49:
	lui	a0, %hi(_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE)
	addi	a1, a0, %lo(_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE)
	addi	a0, sp, 84
	call	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED2Ev
	addi	a0, sp, 228
	call	_ZNSt8ios_baseD2Ev
.LBB0_50:
.Ltmp61:
	lui	a0, %hi(.L.str.8)
	addi	a1, a0, %lo(.L.str.8)
	addi	a0, sp, 368
	addi	a2, sp, 644
	call	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp62:
# %bb.51:
.Ltmp64:
	addi	a0, sp, 84
	addi	a1, sp, 368
	li	a2, 8
	addi	s0, sp, 84
	call	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKSsSt13_Ios_Openmode
.Ltmp65:
# %bb.52:
	addi	a0, sp, 368
	call	_ZNSsD2Ev
	lw	a0, 84(sp)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a1, 20(a0)
	li	a2, 4
	sw	a2, 16(a0)
.Ltmp67:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.Ltmp68:
# %bb.53:
.Ltmp70:
	addi	a0, sp, 84
	addi	a1, sp, 368
	call	_ZNSirsERi
.Ltmp71:
# %bb.54:
	addi	a0, sp, 84
	call	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev
	j	.LBB0_74
.LBB0_55:
	sw	zero, 8(a2)
	sw	a1, 0(a2)
	sb	zero, 15(a2)
	sw	a0, 856(sp)
	lw	a1, 8(a2)
	bltz	a1, .LBB0_3
# %bb.56:
	lui	a3, %hi(__libc_single_threaded)
	lbu	a3, %lo(__libc_single_threaded)(a3)
	bnez	a3, .LBB0_58
# %bb.57:
	addi	a2, a2, 8
	li	a1, 1
	amoadd.w.aqrl	zero, a1, (a2)
	j	.LBB0_4
.LBB0_58:
	addi	a1, a1, 1
	sw	a1, 8(a2)
	j	.LBB0_4
.LBB0_59:
	mv	s0, a1
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	bnez	a1, .LBB0_61
# %bb.60:
	addi	a2, a2, -4
	li	a1, -1
	amoadd.w.aqrl	a3, a1, (a2)
	j	.LBB0_62
.LBB0_61:
	lw	a3, -4(a2)
	addi	a1, a3, -1
	sw	a1, -4(a2)
.LBB0_62:
	mv	a1, s0
	bgtz	a3, .LBB0_15
# %bb.63:
	call	_ZdlPv
	mv	a1, s0
	j	.LBB0_15
.LBB0_64:
.Ltmp72:
	j	.LBB0_66
.LBB0_65:
.Ltmp69:
.LBB0_66:
	mv	s1, a1
	mv	s0, a0
	addi	a0, sp, 84
	call	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev
	j	.LBB0_69
.LBB0_67:
.Ltmp66:
	mv	s1, a1
	mv	s0, a0
	addi	a0, sp, 368
	call	_ZNSsD2Ev
	j	.LBB0_69
.LBB0_68:
.Ltmp63:
	mv	s1, a1
	mv	s0, a0
.LBB0_69:
	li	a0, 2
	bne	s1, a0, .LBB0_292
# %bb.70:
	mv	a0, s0
	call	__cxa_begin_catch
	mv	s1, a0
.Ltmp73:
	lui	a0, %hi(_ZSt4cout)
	addi	s0, a0, %lo(_ZSt4cout)
	lui	a0, %hi(.L.str.9)
	addi	a1, a0, %lo(.L.str.9)
	li	a2, 10
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp74:
# %bb.71:
	lw	a0, 0(s1)
	lw	a1, 8(a0)
	mv	a0, s1
	jalr	a1
	mv	a1, a0
.Ltmp75:
	mv	a0, s0
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp76:
# %bb.72:
.Ltmp77:
	li	a1, 10
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp78:
# %bb.73:
.Ltmp82:
	call	__cxa_end_catch
.Ltmp83:
.LBB0_74:
	li	a0, 8
	call	__cxa_allocate_exception
	mv	s0, a0
	sw	zero, 84(sp)
	call	_ZNSt3_V215system_categoryEv
	sw	a0, 88(sp)
.Ltmp85:
	lui	a0, %hi(.L.str.10)
	addi	a1, a0, %lo(.L.str.10)
	addi	a2, sp, 84
	mv	a0, s0
	call	_ZNSt8ios_base7failureC2EPKcRKSt10error_code
.Ltmp86:
# %bb.75:
.Ltmp88:
	lui	a0, %hi(_ZTINSt8ios_base7failureE)
	addi	a1, a0, %lo(_ZTINSt8ios_base7failureE)
	lui	a0, %hi(_ZNSt8ios_base7failureD1Ev)
	addi	a2, a0, %lo(_ZNSt8ios_base7failureD1Ev)
	mv	a0, s0
	call	__cxa_throw
.Ltmp89:
	j	.LBB0_111
.LBB0_76:
.Ltmp84:
	mv	s0, a0
	j	.LBB0_292
.LBB0_77:
.Ltmp90:
	mv	s1, a1
	mv	s2, a0
	j	.LBB0_79
.LBB0_78:
.Ltmp87:
	mv	s1, a1
	mv	s2, a0
	mv	a0, s0
	call	__cxa_free_exception
.LBB0_79:
	li	a0, 1
	bne	s1, a0, .LBB0_86
# %bb.80:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
.Ltmp91:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp92:
# %bb.81:
.Ltmp93:
	li	a1, 10
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp94:
# %bb.82:
.Ltmp98:
	call	__cxa_end_catch
.Ltmp99:
# %bb.83:
	li	a0, 16
	call	__cxa_allocate_exception
	mv	s3, a0
	call	_ZNSt3_V216generic_categoryEv
	mv	s2, a0
.Ltmp101:
	lui	a0, %hi(.L.str.11)
	addi	a1, a0, %lo(.L.str.11)
	addi	a0, sp, 84
	addi	a2, sp, 368
	call	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp102:
# %bb.84:
.Ltmp104:
	li	a1, 5
	addi	a3, sp, 84
	mv	a0, s3
	mv	a2, s2
	call	_ZNSt12system_errorC2ESt10error_codeRKSs
.Ltmp105:
# %bb.85:
.Ltmp107:
	lui	a0, %hi(_ZTISt12system_error)
	addi	a1, a0, %lo(_ZTISt12system_error)
	lui	a0, %hi(_ZNSt12system_errorD1Ev)
	addi	a2, a0, %lo(_ZNSt12system_errorD1Ev)
	mv	a0, s3
	call	__cxa_throw
.Ltmp108:
	j	.LBB0_111
.LBB0_86:
	mv	a0, s2
	j	.LBB0_296
.LBB0_87:
.Ltmp109:
	mv	s1, a1
	mv	s0, a0
	addi	a0, sp, 84
	call	_ZNSsD2Ev
	j	.LBB0_91
.LBB0_88:
.Ltmp106:
	mv	s1, a1
	mv	s0, a0
	addi	a0, sp, 84
	call	_ZNSsD2Ev
	j	.LBB0_90
.LBB0_89:
.Ltmp103:
	mv	s1, a1
	mv	s0, a0
.LBB0_90:
	mv	a0, s3
	call	__cxa_free_exception
.LBB0_91:
	li	a0, 3
	bne	s1, a0, .LBB0_292
# %bb.92:
	mv	a0, s0
	call	__cxa_begin_catch
	mv	s0, a0
	lw	a0, 0(a0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	mv	a1, a0
.Ltmp110:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp111:
# %bb.93:
.Ltmp112:
	li	a1, 124
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp113:
# %bb.94:
	mv	s1, a0
	lw	a1, 12(s0)
	lw	a0, 0(a1)
	lw	a2, 8(s0)
	lw	a3, 12(a0)
.Ltmp115:
	addi	a0, sp, 84
	jalr	a3
.Ltmp116:
# %bb.95:
	lw	a1, 84(sp)
	lw	a2, -12(a1)
.Ltmp118:
	mv	a0, s1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp119:
# %bb.96:
.Ltmp120:
	li	a1, 10
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp121:
# %bb.97:
	addi	a0, sp, 84
	call	_ZNSsD2Ev
.Ltmp125:
	call	__cxa_end_catch
.Ltmp126:
# %bb.98:
	lui	a0, %hi(_ZGVZ4mainE3cat)
	lb	a1, %lo(_ZGVZ4mainE3cat)(a0)
	fence	r, rw
	beqz	a1, .LBB0_112
.LBB0_99:
	li	a0, 7
	sw	a0, 840(sp)
	lui	a0, %hi(_ZZ4mainE3cat)
	addi	a0, a0, %lo(_ZZ4mainE3cat)
	sw	a0, 844(sp)
.Ltmp128:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	addi	a1, sp, 840
	call	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
.Ltmp129:
# %bb.100:
.Ltmp130:
	li	a1, 32
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp131:
# %bb.101:
	mv	s0, a0
	lw	a1, 844(sp)
	lw	a0, 0(a1)
	lw	a2, 840(sp)
	lw	a3, 12(a0)
.Ltmp133:
	addi	a0, sp, 84
	jalr	a3
.Ltmp134:
# %bb.102:
	lw	a1, 84(sp)
	lw	a2, -12(a1)
.Ltmp136:
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp137:
# %bb.103:
.Ltmp138:
	li	a1, 32
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp139:
# %bb.104:
	mv	s0, a0
	lw	a0, 0(s2)
	lw	a3, 12(a0)
.Ltmp141:
	addi	a0, sp, 368
	li	a2, 2
	mv	a1, s2
	jalr	a3
.Ltmp142:
# %bb.105:
	lw	a1, 368(sp)
	lw	a2, -12(a1)
.Ltmp144:
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp145:
# %bb.106:
.Ltmp146:
	li	a1, 10
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp147:
# %bb.107:
	addi	a0, sp, 368
	call	_ZNSsD2Ev
	addi	a0, sp, 84
	call	_ZNSsD2Ev
	li	a0, 8
	call	__cxa_allocate_exception
	mv	s2, a0
.Ltmp149:
	lui	a0, %hi(.L.str.12)
	addi	a1, a0, %lo(.L.str.12)
	addi	a0, sp, 368
	addi	a2, sp, 644
	call	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp150:
# %bb.108:
.Ltmp152:
	lui	a0, %hi(.L.str.13)
	addi	a2, a0, %lo(.L.str.13)
	addi	a0, sp, 84
	addi	a1, sp, 368
	call	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_
.Ltmp153:
# %bb.109:
	li	s3, 1
.Ltmp155:
	addi	a1, sp, 84
	mv	a0, s2
	call	_ZNSt16invalid_argumentC1ERKSs
.Ltmp156:
# %bb.110:
.Ltmp157:
	lui	a0, %hi(_ZTISt16invalid_argument)
	addi	a1, a0, %lo(_ZTISt16invalid_argument)
	lui	a0, %hi(_ZNSt16invalid_argumentD1Ev)
	addi	a2, a0, %lo(_ZNSt16invalid_argumentD1Ev)
	li	s3, 0
	mv	a0, s2
	call	__cxa_throw
.Ltmp158:
.LBB0_111:
.LBB0_112:
	addi	a0, a0, %lo(_ZGVZ4mainE3cat)
	call	__cxa_guard_acquire
	beqz	a0, .LBB0_99
# %bb.113:
	lui	a0, %hi(_ZNSt3_V214error_categoryD2Ev)
	addi	a0, a0, %lo(_ZNSt3_V214error_categoryD2Ev)
	lui	a1, %hi(_ZZ4mainE3cat)
	addi	a1, a1, %lo(_ZZ4mainE3cat)
	lui	a2, %hi(__dso_handle)
	addi	a2, a2, %lo(__dso_handle)
	call	__cxa_atexit
	lui	a0, %hi(_ZGVZ4mainE3cat)
	addi	a0, a0, %lo(_ZGVZ4mainE3cat)
	call	__cxa_guard_release
	j	.LBB0_99
.LBB0_114:
.Ltmp159:
	mv	s1, a1
	mv	s0, a0
	addi	a0, sp, 84
	call	_ZNSsD2Ev
	addi	a0, sp, 368
	call	_ZNSsD2Ev
	bnez	s3, .LBB0_117
	j	.LBB0_118
.LBB0_115:
.Ltmp154:
	mv	s1, a1
	mv	s0, a0
	addi	a0, sp, 368
	call	_ZNSsD2Ev
	j	.LBB0_117
.LBB0_116:
.Ltmp151:
	mv	s1, a1
	mv	s0, a0
.LBB0_117:
	mv	a0, s2
	call	__cxa_free_exception
.LBB0_118:
	li	a0, 4
	bne	s1, a0, .LBB0_292
# %bb.119:
	mv	a0, s0
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
.Ltmp160:
	addi	a0, sp, 84
	addi	a2, sp, 368
	call	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp161:
# %bb.120:
	lw	a1, 84(sp)
	lw	a2, -12(a1)
.Ltmp163:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp164:
# %bb.121:
.Ltmp165:
	li	a1, 10
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp166:
# %bb.122:
	addi	a0, sp, 84
	call	_ZNSsD2Ev
.Ltmp170:
	call	__cxa_end_catch
.Ltmp171:
# %bb.123:
.Ltmp173:
	lui	a0, %hi(.L.str.14)
	addi	a1, a0, %lo(.L.str.14)
	addi	a0, sp, 84
	addi	a2, sp, 368
	call	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp174:
# %bb.124:
.Ltmp176:
	addi	a0, sp, 84
	li	a2, 10
	li	a1, 0
	call	_ZSt4stoiRKSsPji
.Ltmp177:
# %bb.125:
	addi	a0, sp, 84
	call	_ZNSsD2Ev
.LBB0_126:
.Ltmp189:
	lui	a0, %hi(.L.str.15)
	addi	a1, a0, %lo(.L.str.15)
	addi	a0, sp, 84
	addi	a2, sp, 368
	call	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp190:
# %bb.127:
.Ltmp192:
	addi	a0, sp, 836
	addi	a1, sp, 84
	li	a2, 9
	li	a3, -1
	call	_ZNKSs6substrEjj
.Ltmp193:
# %bb.128:
	addi	a0, sp, 836
	call	_ZNSsD2Ev
	addi	a0, sp, 84
	call	_ZNSsD2Ev
	j	.LBB0_135
.LBB0_129:
.Ltmp194:
	mv	s1, a1
	mv	s0, a0
	addi	a0, sp, 84
	call	_ZNSsD2Ev
	j	.LBB0_131
.LBB0_130:
.Ltmp191:
	mv	s1, a1
	mv	s0, a0
.LBB0_131:
	li	a0, 5
	bne	s1, a0, .LBB0_292
# %bb.132:
	mv	a0, s0
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
.Ltmp195:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp196:
# %bb.133:
.Ltmp197:
	li	a1, 10
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp198:
# %bb.134:
.Ltmp202:
	call	__cxa_end_catch
.Ltmp203:
.LBB0_135:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	sw	a0, 832(sp)
	sw	a0, 828(sp)
.Ltmp205:
	lui	a0, %hi(.L.str.16)
	addi	a1, a0, %lo(.L.str.16)
	addi	a0, sp, 84
	addi	a2, sp, 368
	call	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp206:
# %bb.136:
.Ltmp208:
	addi	a0, sp, 644
	addi	a1, sp, 84
	li	a2, 8
	call	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKSsSt13_Ios_Openmode
.Ltmp209:
# %bb.137:
	addi	a0, sp, 84
	call	_ZNSsD2Ev
	lui	a0, %hi(.L.str.17)
	addi	s0, a0, %lo(.L.str.17)
	lui	a0, %hi(.L.str.18)
	addi	s1, a0, %lo(.L.str.18)
.LBB0_138:                              # =>This Inner Loop Header: Depth=1
.Ltmp211:
	addi	a0, sp, 644
	addi	a1, sp, 832
	call	_ZSt7getlineIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RSbIS4_S5_T1_E
.Ltmp212:
# %bb.139:                              #   in Loop: Header=BB0_138 Depth=1
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a0, a0, a1
	lbu	a0, 20(a0)
	andi	a0, a0, 5
	bnez	a0, .LBB0_144
# %bb.140:                              #   in Loop: Header=BB0_138 Depth=1
.Ltmp331:
	addi	a0, sp, 368
	addi	a2, sp, 832
	mv	a1, s0
	call	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_
.Ltmp332:
# %bb.141:                              #   in Loop: Header=BB0_138 Depth=1
.Ltmp334:
	addi	a0, sp, 84
	addi	a1, sp, 368
	mv	a2, s1
	call	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_
.Ltmp335:
# %bb.142:                              #   in Loop: Header=BB0_138 Depth=1
.Ltmp337:
	addi	a0, sp, 828
	addi	a1, sp, 84
	call	_ZNSs6appendERKSs
.Ltmp338:
# %bb.143:                              #   in Loop: Header=BB0_138 Depth=1
	addi	a0, sp, 84
	call	_ZNSsD2Ev
	addi	a0, sp, 368
	call	_ZNSsD2Ev
	j	.LBB0_138
.LBB0_144:
	lw	a1, 828(sp)
	lw	a2, -12(a1)
.Ltmp214:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp215:
# %bb.145:
.Ltmp216:
	li	a1, 10
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp217:
# %bb.146:
.Ltmp219:
	lui	a0, %hi(.L.str.19)
	addi	a1, a0, %lo(.L.str.19)
	addi	a0, sp, 84
	mv	a2, sp
	call	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp220:
# %bb.147:
	lw	a1, 84(sp)
.Ltmp222:
	addi	a0, sp, 368
	li	a2, 16
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode
.Ltmp223:
# %bb.148:
	addi	a0, sp, 84
	call	_ZNSsD2Ev
.Ltmp225:
	lui	a0, %hi(.L.str.20)
	addi	a1, a0, %lo(.L.str.20)
	addi	a0, sp, 368
	li	a2, 3
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp226:
# %bb.149:
.Ltmp227:
	addi	a0, sp, 368
	li	a1, 5
	call	_ZNSolsEi
.Ltmp228:
# %bb.150:
.Ltmp229:
	addi	a0, sp, 368
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEE5closeEv
.Ltmp230:
# %bb.151:
.Ltmp232:
	lui	a0, %hi(.L.str.19)
	addi	a1, a0, %lo(.L.str.19)
	mv	a0, sp
	addi	a2, sp, 80
	call	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp233:
# %bb.152:
.Ltmp235:
	addi	a0, sp, 84
	mv	a1, sp
	li	a2, 24
	call	_ZNSt13basic_fstreamIcSt11char_traitsIcEEC1ERKSsSt13_Ios_Openmode
.Ltmp236:
# %bb.153:
	mv	a0, sp
	call	_ZNSsD2Ev
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	sw	a0, 80(sp)
.Ltmp238:
	addi	a0, sp, 84
	addi	a1, sp, 80
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RSbIS4_S5_T1_E
.Ltmp239:
# %bb.154:
	lw	a1, 80(sp)
	lw	a2, -12(a1)
.Ltmp240:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp241:
# %bb.155:
.Ltmp242:
	li	a1, 10
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp243:
# %bb.156:
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	remove
.Ltmp245:
	lui	a0, %hi(vsnprintf)
	addi	a1, a0, %lo(vsnprintf)
	lui	a0, %hi(.L.str.37)
	addi	a3, a0, %lo(.L.str.37)
	addi	a0, sp, 76
	li	a2, 328
	lui	a5, 262336
	li	a4, 0
	call	_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_jPKS2_PvEjS5_z
.Ltmp246:
# %bb.157:
	lw	a1, 76(sp)
	lw	a2, -12(a1)
.Ltmp248:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp249:
# %bb.158:
.Ltmp251:
	mv	s0, a0
	lui	a0, %hi(.L.str.21)
	addi	a1, a0, %lo(.L.str.21)
	addi	a0, sp, 72
	addi	a2, sp, 71
	call	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp252:
# %bb.159:
.Ltmp254:
	addi	a0, sp, 72
	li	a1, 0
	call	_ZSt4stodRKSsPj
.Ltmp255:
# %bb.160:
.Ltmp256:
	mv	a2, a0
	mv	a3, a1
	mv	a0, s0
	mv	a1, a2
	mv	a2, a3
	call	_ZNSo9_M_insertIdEERSoT_
.Ltmp257:
# %bb.161:
	lui	a1, %hi(.L.str.22)
	addi	a1, a1, %lo(.L.str.22)
	sw	a1, 0(sp)
	lui	a1, 6
	addi	a1, a1, -990
	sw	a1, 4(sp)
.Ltmp259:
	mv	a1, sp
	call	_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE
.Ltmp260:
# %bb.162:
.Ltmp262:
	mv	s0, a0
	lui	a0, %hi(.L.str.23)
	addi	a1, a0, %lo(.L.str.23)
	addi	a0, sp, 60
	li	a2, -1
	li	a3, 48
	li	a4, 49
	call	_ZNSt6bitsetILj5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
.Ltmp263:
# %bb.163:
.Ltmp264:
	addi	a0, sp, 64
	addi	a1, sp, 60
	call	_ZNKSt6bitsetILj5EE9to_stringEv
.Ltmp265:
# %bb.164:
	lw	a1, 64(sp)
	lw	a2, -12(a1)
.Ltmp267:
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp268:
# %bb.165:
.Ltmp269:
	li	a1, 32
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp270:
# %bb.166:
.Ltmp272:
	mv	s0, a0
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	addi	a1, a0, 4
	addi	a2, sp, 51
	call	_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag
.Ltmp273:
# %bb.167:
	sw	a0, 52(sp)
.Ltmp275:
	lui	a0, %hi(.L.str.25)
	addi	a1, a0, %lo(.L.str.25)
	addi	a0, sp, 52
	li	a2, 1
	call	_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsj
.Ltmp276:
# %bb.168:
	lw	a1, 0(a0)
	sw	a1, 56(sp)
	lui	a2, %hi(_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE+12)
	addi	a2, a2, %lo(_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE+12)
	sw	a2, 0(a0)
	lw	a1, -12(a1)
.Ltmp278:
	mv	a0, s0
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp279:
# %bb.169:
.Ltmp281:
	mv	s0, a0
	addi	a0, sp, 44
	li	a1, 3
	li	a2, 120
	addi	a3, sp, 43
	call	_ZNSbIDiSt11char_traitsIDiESaIDiEEC2EjDiRKS1_
.Ltmp282:
# %bb.170:
.Ltmp284:
	lui	a0, %hi(.L.str.26)
	addi	a1, a0, %lo(.L.str.26)
	addi	a0, sp, 44
	call	_ZSteqIDiSt11char_traitsIDiESaIDiEEbRKSbIT_T0_T1_EPKS3_
	mv	a1, a0
.Ltmp285:
# %bb.171:
.Ltmp286:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp287:
# %bb.172:
.Ltmp288:
	li	a1, 10
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp289:
# %bb.173:
	addi	a0, sp, 44
	call	_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev
	addi	a0, sp, 56
	call	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
	addi	a0, sp, 52
	call	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
	addi	a0, sp, 64
	call	_ZNSsD2Ev
	addi	a0, sp, 72
	call	_ZNSsD2Ev
	addi	a0, sp, 76
	call	_ZNSsD2Ev
.Ltmp291:
	lui	a0, %hi(.L.str.27)
	addi	a1, a0, %lo(.L.str.27)
	addi	a0, sp, 32
	call	_ZNSt13runtime_errorC1EPKc
.Ltmp292:
# %bb.174:
	addi	a0, sp, 76
	addi	a1, sp, 32
	call	_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_
	addi	a0, sp, 32
	call	_ZNSt13runtime_errorD1Ev
	lw	a0, 76(sp)
	sw	a0, 28(sp)
	beqz	a0, .LBB0_176
# %bb.175:
	addi	a0, sp, 28
	call	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.LBB0_176:
.Ltmp294:
	addi	a0, sp, 28
	call	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp295:
# %bb.177:
.LBB0_178:
.Ltmp296:
	lw	a2, 28(sp)
	mv	s1, a1
	mv	s0, a0
	beqz	a2, .LBB0_180
# %bb.179:
	addi	a0, sp, 28
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB0_180:
	li	a0, 6
	bne	s1, a0, .LBB0_207
# %bb.181:
	mv	a0, s0
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
.Ltmp297:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp298:
# %bb.182:
.Ltmp299:
	li	a1, 10
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp300:
# %bb.183:
.Ltmp305:
	call	__cxa_end_catch
.Ltmp306:
# %bb.184:
.Ltmp308:
	mv	a0, sp
	call	_ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_
.Ltmp309:
# %bb.185:
.Ltmp311:
	mv	a0, sp
	call	_ZNSt6futureIvE3getEv
.Ltmp312:
# %bb.186:
	mv	a0, sp
	call	_ZNSt14__basic_futureIvED2Ev
.Ltmp314:
	mv	a0, sp
	call	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev
.Ltmp315:
# %bb.187:
.Ltmp317:
	lui	a0, %hi(.L.str.28)
	addi	a2, a0, %lo(.L.str.28)
	addi	a0, sp, 72
	mv	a1, sp
	call	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKw
.Ltmp318:
# %bb.188:
	lw	a1, 72(sp)
	lw	a2, -12(a1)
.Ltmp320:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp321:
# %bb.189:
.Ltmp323:
	mv	s0, a0
	lui	a0, %hi(.L.str.29)
	addi	a2, a0, %lo(.L.str.29)
	addi	a0, sp, 64
	mv	a1, sp
	call	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKc
.Ltmp324:
# %bb.190:
	lw	a0, 64(sp)
	lw	a1, -12(a0)
.Ltmp326:
	mv	a0, s0
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp327:
# %bb.191:
.Ltmp328:
	li	a1, 10
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp329:
# %bb.192:
	addi	a0, sp, 64
	call	_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	addi	a0, sp, 72
	call	_ZNSsD2Ev
	mv	a0, sp
	call	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev
	lw	a0, 76(sp)
	beqz	a0, .LBB0_194
# %bb.193:
	addi	a0, sp, 76
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB0_194:
	addi	a0, sp, 80
	call	_ZNSsD2Ev
	lui	a0, %hi(_ZTTSt13basic_fstreamIcSt11char_traitsIcEE)
	addi	a1, a0, %lo(_ZTTSt13basic_fstreamIcSt11char_traitsIcEE)
	addi	a0, sp, 84
	call	_ZNSt13basic_fstreamIcSt11char_traitsIcEED2Ev
	addi	a0, sp, 232
	call	_ZNSt8ios_baseD2Ev
	addi	a0, sp, 368
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	addi	a0, sp, 644
	call	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev
	addi	a0, sp, 828
	call	_ZNSsD2Ev
	addi	a0, sp, 832
	call	_ZNSsD2Ev
	addi	a0, sp, 848
	call	_ZNSsD2Ev
	addi	a0, sp, 852
	call	_ZNSsD2Ev
	addi	a0, sp, 856
	call	_ZNSsD2Ev
	li	a0, 0
	lw	ra, 876(sp)                     # 4-byte Folded Reload
	lw	s0, 872(sp)                     # 4-byte Folded Reload
	lw	s1, 868(sp)                     # 4-byte Folded Reload
	lw	s2, 864(sp)                     # 4-byte Folded Reload
	lw	s3, 860(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 880
	ret
.LBB0_195:
.Ltmp330:
	mv	s0, a0
	addi	a0, sp, 64
	call	_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	j	.LBB0_199
.LBB0_196:
.Ltmp325:
	j	.LBB0_198
.LBB0_197:
.Ltmp322:
.LBB0_198:
	mv	s0, a0
.LBB0_199:
	addi	a0, sp, 72
	call	_ZNSsD2Ev
	j	.LBB0_201
.LBB0_200:
.Ltmp319:
	mv	s0, a0
.LBB0_201:
	mv	a0, sp
	call	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev
	j	.LBB0_207
.LBB0_202:
.Ltmp316:
	mv	s0, a0
	j	.LBB0_207
.LBB0_203:
.Ltmp313:
	mv	s0, a0
	mv	a0, sp
	call	_ZNSt14__basic_futureIvED2Ev
	j	.LBB0_207
.LBB0_204:
.Ltmp310:
	mv	s0, a0
	j	.LBB0_207
.LBB0_205:
.Ltmp307:
	mv	s0, a0
	j	.LBB0_207
.LBB0_206:
.Ltmp301:
	mv	s0, a0
.Ltmp302:
	call	__cxa_end_catch
.Ltmp303:
.LBB0_207:
	lw	a0, 76(sp)
	beqz	a0, .LBB0_233
# %bb.208:
	addi	a0, sp, 76
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	j	.LBB0_233
.LBB0_209:
.Ltmp293:
	j	.LBB0_232
.LBB0_210:
.Ltmp290:
	mv	s0, a0
	addi	a0, sp, 44
	call	_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev
	j	.LBB0_214
.LBB0_211:
.Ltmp283:
	j	.LBB0_213
.LBB0_212:
.Ltmp280:
.LBB0_213:
	mv	s0, a0
.LBB0_214:
	addi	a0, sp, 56
	call	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
	j	.LBB0_216
.LBB0_215:
.Ltmp277:
	mv	s0, a0
.LBB0_216:
	addi	a0, sp, 52
	call	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
	j	.LBB0_220
.LBB0_217:
.Ltmp274:
	j	.LBB0_219
.LBB0_218:
.Ltmp271:
.LBB0_219:
	mv	s0, a0
.LBB0_220:
	addi	a0, sp, 64
	call	_ZNSsD2Ev
	j	.LBB0_225
.LBB0_221:
.Ltmp266:
	j	.LBB0_224
.LBB0_222:
.Ltmp261:
	j	.LBB0_224
.LBB0_223:
.Ltmp258:
.LBB0_224:
	mv	s0, a0
.LBB0_225:
	addi	a0, sp, 72
	call	_ZNSsD2Ev
	j	.LBB0_229
.LBB0_226:
.Ltmp253:
	j	.LBB0_228
.LBB0_227:
.Ltmp250:
.LBB0_228:
	mv	s0, a0
.LBB0_229:
	addi	a0, sp, 76
	call	_ZNSsD2Ev
	j	.LBB0_233
.LBB0_230:
.Ltmp247:
	j	.LBB0_232
.LBB0_231:
.Ltmp244:
.LBB0_232:
	mv	s0, a0
.LBB0_233:
	addi	a0, sp, 80
	call	_ZNSsD2Ev
	lui	a0, %hi(_ZTTSt13basic_fstreamIcSt11char_traitsIcEE)
	addi	a1, a0, %lo(_ZTTSt13basic_fstreamIcSt11char_traitsIcEE)
	addi	a0, sp, 84
	call	_ZNSt13basic_fstreamIcSt11char_traitsIcEED2Ev
	addi	a0, sp, 232
	call	_ZNSt8ios_baseD2Ev
	j	.LBB0_238
.LBB0_234:
.Ltmp237:
	mv	s0, a0
	mv	a0, sp
	call	_ZNSsD2Ev
	j	.LBB0_238
.LBB0_235:
.Ltmp234:
	j	.LBB0_237
.LBB0_236:
.Ltmp231:
.LBB0_237:
	mv	s0, a0
.LBB0_238:
	addi	a0, sp, 368
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	j	.LBB0_248
.LBB0_239:
.Ltmp224:
	mv	s0, a0
	addi	a0, sp, 84
	call	_ZNSsD2Ev
	j	.LBB0_248
.LBB0_240:
.Ltmp221:
	j	.LBB0_247
.LBB0_241:
.Ltmp218:
	j	.LBB0_247
.LBB0_242:
.Ltmp339:
	mv	s0, a0
	addi	a0, sp, 84
	call	_ZNSsD2Ev
	j	.LBB0_244
.LBB0_243:
.Ltmp336:
	mv	s0, a0
.LBB0_244:
	addi	a0, sp, 368
	call	_ZNSsD2Ev
	j	.LBB0_248
.LBB0_245:
.Ltmp333:
	j	.LBB0_247
.LBB0_246:
.Ltmp213:
.LBB0_247:
	mv	s0, a0
.LBB0_248:
	addi	a0, sp, 644
	call	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev
	j	.LBB0_252
.LBB0_249:
.Ltmp210:
	mv	s0, a0
	addi	a0, sp, 84
	call	_ZNSsD2Ev
	j	.LBB0_252
.LBB0_250:
.Ltmp204:
	mv	s0, a0
	j	.LBB0_292
.LBB0_251:
.Ltmp207:
	mv	s0, a0
.LBB0_252:
	addi	a0, sp, 828
	call	_ZNSsD2Ev
	addi	a0, sp, 832
	j	.LBB0_271
.LBB0_253:
.Ltmp199:
	mv	s0, a0
.Ltmp200:
	call	__cxa_end_catch
.Ltmp201:
	j	.LBB0_292
.LBB0_254:
.Ltmp178:
	mv	s1, a1
	mv	s0, a0
	addi	a0, sp, 84
	call	_ZNSsD2Ev
	j	.LBB0_256
.LBB0_255:
.Ltmp175:
	mv	s1, a1
	mv	s0, a0
.LBB0_256:
	li	a0, 2
	bne	s1, a0, .LBB0_292
# %bb.257:
	mv	a0, s0
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
.Ltmp179:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp180:
# %bb.258:
.Ltmp181:
	li	a1, 10
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp182:
# %bb.259:
.Ltmp186:
	call	__cxa_end_catch
.Ltmp187:
	j	.LBB0_126
.LBB0_260:
.Ltmp188:
	mv	s0, a0
	j	.LBB0_292
.LBB0_261:
.Ltmp183:
	mv	s0, a0
.Ltmp184:
	call	__cxa_end_catch
.Ltmp185:
	j	.LBB0_292
.LBB0_262:
.Ltmp172:
	mv	s0, a0
	j	.LBB0_292
.LBB0_263:
.Ltmp167:
	mv	s0, a0
	addi	a0, sp, 84
	call	_ZNSsD2Ev
	j	.LBB0_265
.LBB0_264:
.Ltmp162:
	mv	s0, a0
.LBB0_265:
.Ltmp168:
	call	__cxa_end_catch
.Ltmp169:
	j	.LBB0_292
.LBB0_266:
.Ltmp148:
	mv	s0, a0
	addi	a0, sp, 368
	call	_ZNSsD2Ev
	j	.LBB0_270
.LBB0_267:
.Ltmp143:
	j	.LBB0_269
.LBB0_268:
.Ltmp140:
.LBB0_269:
	mv	s0, a0
.LBB0_270:
	addi	a0, sp, 84
.LBB0_271:
	call	_ZNSsD2Ev
	j	.LBB0_292
.LBB0_272:
.Ltmp135:
	mv	s0, a0
	j	.LBB0_292
.LBB0_273:
.Ltmp132:
	mv	s0, a0
	j	.LBB0_292
.LBB0_274:
.Ltmp127:
	mv	s0, a0
	j	.LBB0_292
.LBB0_275:
.Ltmp122:
	mv	s0, a0
	addi	a0, sp, 84
	call	_ZNSsD2Ev
	j	.LBB0_279
.LBB0_276:
.Ltmp117:
	j	.LBB0_278
.LBB0_277:
.Ltmp114:
.LBB0_278:
	mv	s0, a0
.LBB0_279:
.Ltmp123:
	call	__cxa_end_catch
.Ltmp124:
	j	.LBB0_292
.LBB0_280:
.Ltmp100:
	mv	s0, a0
	j	.LBB0_292
.LBB0_281:
.Ltmp95:
	mv	s0, a0
.Ltmp96:
	call	__cxa_end_catch
.Ltmp97:
	j	.LBB0_292
.LBB0_282:
.Ltmp79:
	mv	s0, a0
.Ltmp80:
	call	__cxa_end_catch
.Ltmp81:
	j	.LBB0_292
.LBB0_283:
.Ltmp48:
	mv	s1, a1
	mv	s0, a0
	lui	a0, %hi(_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE)
	addi	a1, a0, %lo(_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE)
	addi	a0, sp, 84
	call	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED2Ev
	addi	a0, sp, 228
	call	_ZNSt8ios_baseD2Ev
	j	.LBB0_285
.LBB0_284:
.Ltmp43:
	mv	s1, a1
	mv	s0, a0
.LBB0_285:
	li	a0, 1
	bne	s1, a0, .LBB0_292
# %bb.286:
	mv	a0, s0
	call	__cxa_begin_catch
	mv	s1, a0
.Ltmp49:
	lui	a0, %hi(_ZSt4cout)
	addi	s0, a0, %lo(_ZSt4cout)
	lui	a0, %hi(.L.str.7)
	addi	a1, a0, %lo(.L.str.7)
	li	a2, 8
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp50:
# %bb.287:
	lw	a0, 0(s1)
	lw	a1, 8(a0)
	mv	a0, s1
	jalr	a1
	mv	a1, a0
.Ltmp51:
	mv	a0, s0
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp52:
# %bb.288:
.Ltmp53:
	li	a1, 10
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp54:
# %bb.289:
.Ltmp58:
	call	__cxa_end_catch
.Ltmp59:
	j	.LBB0_50
.LBB0_290:
.Ltmp60:
	mv	s0, a0
	j	.LBB0_292
.LBB0_291:
.Ltmp55:
	mv	s0, a0
.Ltmp56:
	call	__cxa_end_catch
.Ltmp57:
.LBB0_292:
	mv	a0, s0
	j	.LBB0_296
.LBB0_293:
.Ltmp304:
	call	__clang_call_terminate
.LBB0_294:
.Ltmp5:
	j	.LBB0_304
.LBB0_295:
.Ltmp342:
.LBB0_296:
	lw	a2, 848(sp)
	addi	a1, a2, -12
	lui	a3, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a3, a3, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	beq	a1, a3, .LBB0_303
# %bb.297:
	mv	s0, a0
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	bnez	a0, .LBB0_299
# %bb.298:
	addi	a2, a2, -4
	li	a0, -1
	amoadd.w.aqrl	a3, a0, (a2)
	j	.LBB0_300
.LBB0_299:
	lw	a3, -4(a2)
	addi	a0, a3, -1
	sw	a0, -4(a2)
.LBB0_300:
	mv	a0, s0
	bgtz	a3, .LBB0_303
# %bb.301:
	mv	a0, a1
	call	_ZdlPv
	mv	a0, s0
	j	.LBB0_303
.LBB0_302:
.Ltmp8:
.LBB0_303:
	lw	a2, 852(sp)
	addi	a1, a2, -12
	lui	a3, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a3, a3, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a1, a3, .LBB0_308
.LBB0_304:
	lw	a2, 856(sp)
	addi	a1, a2, -12
	lui	a3, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a3, a3, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a1, a3, .LBB0_306
.LBB0_305:
	call	_Unwind_Resume
.LBB0_306:
	lui	a3, %hi(__libc_single_threaded)
	lbu	a3, %lo(__libc_single_threaded)(a3)
	bnez	a3, .LBB0_310
# %bb.307:
	addi	a2, a2, -4
	li	a3, -1
	amoadd.w.aqrl	a3, a3, (a2)
	j	.LBB0_311
.LBB0_308:
	lui	a3, %hi(__libc_single_threaded)
	lbu	a3, %lo(__libc_single_threaded)(a3)
	bnez	a3, .LBB0_313
# %bb.309:
	addi	a2, a2, -4
	li	a3, -1
	amoadd.w.aqrl	a3, a3, (a2)
	j	.LBB0_314
.LBB0_310:
	lw	a3, -4(a2)
	addi	a4, a3, -1
	sw	a4, -4(a2)
.LBB0_311:
	bgtz	a3, .LBB0_305
# %bb.312:
	mv	s0, a0
	mv	a0, a1
	call	_ZdlPv
	mv	a0, s0
	call	_Unwind_Resume
.LBB0_313:
	lw	a3, -4(a2)
	addi	a4, a3, -1
	sw	a4, -4(a2)
.LBB0_314:
	bgtz	a3, .LBB0_304
# %bb.315:
	mv	s0, a0
	mv	a0, a1
	call	_ZdlPv
	mv	a0, s0
	j	.LBB0_304
.LBB0_316:
.Ltmp2:
	call	_Unwind_Resume
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table0:
.Lexception0:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.word	.Ltmp0-.Lfunc_begin0            # >> Call Site 1 <<
	.word	.Ltmp1-.Ltmp0                   #   Call between .Ltmp0 and .Ltmp1
	.word	.Ltmp2-.Lfunc_begin0            #     jumps to .Ltmp2
	.byte	0                               #   On action: cleanup
	.word	.Ltmp3-.Lfunc_begin0            # >> Call Site 2 <<
	.word	.Ltmp4-.Ltmp3                   #   Call between .Ltmp3 and .Ltmp4
	.word	.Ltmp5-.Lfunc_begin0            #     jumps to .Ltmp5
	.byte	0                               #   On action: cleanup
	.word	.Ltmp6-.Lfunc_begin0            # >> Call Site 3 <<
	.word	.Ltmp7-.Ltmp6                   #   Call between .Ltmp6 and .Ltmp7
	.word	.Ltmp8-.Lfunc_begin0            #     jumps to .Ltmp8
	.byte	0                               #   On action: cleanup
	.word	.Ltmp9-.Lfunc_begin0            # >> Call Site 4 <<
	.word	.Ltmp40-.Ltmp9                  #   Call between .Ltmp9 and .Ltmp40
	.word	.Ltmp342-.Lfunc_begin0          #     jumps to .Ltmp342
	.byte	0                               #   On action: cleanup
	.word	.Ltmp41-.Lfunc_begin0           # >> Call Site 5 <<
	.word	.Ltmp42-.Ltmp41                 #   Call between .Ltmp41 and .Ltmp42
	.word	.Ltmp43-.Lfunc_begin0           #     jumps to .Ltmp43
	.byte	3                               #   On action: 2
	.word	.Ltmp44-.Lfunc_begin0           # >> Call Site 6 <<
	.word	.Ltmp47-.Ltmp44                 #   Call between .Ltmp44 and .Ltmp47
	.word	.Ltmp48-.Lfunc_begin0           #     jumps to .Ltmp48
	.byte	3                               #   On action: 2
	.word	.Ltmp61-.Lfunc_begin0           # >> Call Site 7 <<
	.word	.Ltmp62-.Ltmp61                 #   Call between .Ltmp61 and .Ltmp62
	.word	.Ltmp63-.Lfunc_begin0           #     jumps to .Ltmp63
	.byte	5                               #   On action: 3
	.word	.Ltmp64-.Lfunc_begin0           # >> Call Site 8 <<
	.word	.Ltmp65-.Ltmp64                 #   Call between .Ltmp64 and .Ltmp65
	.word	.Ltmp66-.Lfunc_begin0           #     jumps to .Ltmp66
	.byte	5                               #   On action: 3
	.word	.Ltmp67-.Lfunc_begin0           # >> Call Site 9 <<
	.word	.Ltmp68-.Ltmp67                 #   Call between .Ltmp67 and .Ltmp68
	.word	.Ltmp69-.Lfunc_begin0           #     jumps to .Ltmp69
	.byte	5                               #   On action: 3
	.word	.Ltmp70-.Lfunc_begin0           # >> Call Site 10 <<
	.word	.Ltmp71-.Ltmp70                 #   Call between .Ltmp70 and .Ltmp71
	.word	.Ltmp72-.Lfunc_begin0           #     jumps to .Ltmp72
	.byte	5                               #   On action: 3
	.word	.Ltmp71-.Lfunc_begin0           # >> Call Site 11 <<
	.word	.Ltmp73-.Ltmp71                 #   Call between .Ltmp71 and .Ltmp73
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp73-.Lfunc_begin0           # >> Call Site 12 <<
	.word	.Ltmp74-.Ltmp73                 #   Call between .Ltmp73 and .Ltmp74
	.word	.Ltmp79-.Lfunc_begin0           #     jumps to .Ltmp79
	.byte	0                               #   On action: cleanup
	.word	.Ltmp74-.Lfunc_begin0           # >> Call Site 13 <<
	.word	.Ltmp75-.Ltmp74                 #   Call between .Ltmp74 and .Ltmp75
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp75-.Lfunc_begin0           # >> Call Site 14 <<
	.word	.Ltmp78-.Ltmp75                 #   Call between .Ltmp75 and .Ltmp78
	.word	.Ltmp79-.Lfunc_begin0           #     jumps to .Ltmp79
	.byte	0                               #   On action: cleanup
	.word	.Ltmp82-.Lfunc_begin0           # >> Call Site 15 <<
	.word	.Ltmp83-.Ltmp82                 #   Call between .Ltmp82 and .Ltmp83
	.word	.Ltmp84-.Lfunc_begin0           #     jumps to .Ltmp84
	.byte	0                               #   On action: cleanup
	.word	.Ltmp83-.Lfunc_begin0           # >> Call Site 16 <<
	.word	.Ltmp85-.Ltmp83                 #   Call between .Ltmp83 and .Ltmp85
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp85-.Lfunc_begin0           # >> Call Site 17 <<
	.word	.Ltmp86-.Ltmp85                 #   Call between .Ltmp85 and .Ltmp86
	.word	.Ltmp87-.Lfunc_begin0           #     jumps to .Ltmp87
	.byte	3                               #   On action: 2
	.word	.Ltmp88-.Lfunc_begin0           # >> Call Site 18 <<
	.word	.Ltmp89-.Ltmp88                 #   Call between .Ltmp88 and .Ltmp89
	.word	.Ltmp90-.Lfunc_begin0           #     jumps to .Ltmp90
	.byte	3                               #   On action: 2
	.word	.Ltmp89-.Lfunc_begin0           # >> Call Site 19 <<
	.word	.Ltmp91-.Ltmp89                 #   Call between .Ltmp89 and .Ltmp91
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp91-.Lfunc_begin0           # >> Call Site 20 <<
	.word	.Ltmp94-.Ltmp91                 #   Call between .Ltmp91 and .Ltmp94
	.word	.Ltmp95-.Lfunc_begin0           #     jumps to .Ltmp95
	.byte	0                               #   On action: cleanup
	.word	.Ltmp98-.Lfunc_begin0           # >> Call Site 21 <<
	.word	.Ltmp99-.Ltmp98                 #   Call between .Ltmp98 and .Ltmp99
	.word	.Ltmp100-.Lfunc_begin0          #     jumps to .Ltmp100
	.byte	0                               #   On action: cleanup
	.word	.Ltmp99-.Lfunc_begin0           # >> Call Site 22 <<
	.word	.Ltmp101-.Ltmp99                #   Call between .Ltmp99 and .Ltmp101
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp101-.Lfunc_begin0          # >> Call Site 23 <<
	.word	.Ltmp102-.Ltmp101               #   Call between .Ltmp101 and .Ltmp102
	.word	.Ltmp103-.Lfunc_begin0          #     jumps to .Ltmp103
	.byte	7                               #   On action: 4
	.word	.Ltmp104-.Lfunc_begin0          # >> Call Site 24 <<
	.word	.Ltmp105-.Ltmp104               #   Call between .Ltmp104 and .Ltmp105
	.word	.Ltmp106-.Lfunc_begin0          #     jumps to .Ltmp106
	.byte	7                               #   On action: 4
	.word	.Ltmp107-.Lfunc_begin0          # >> Call Site 25 <<
	.word	.Ltmp108-.Ltmp107               #   Call between .Ltmp107 and .Ltmp108
	.word	.Ltmp109-.Lfunc_begin0          #     jumps to .Ltmp109
	.byte	7                               #   On action: 4
	.word	.Ltmp108-.Lfunc_begin0          # >> Call Site 26 <<
	.word	.Ltmp110-.Ltmp108               #   Call between .Ltmp108 and .Ltmp110
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp110-.Lfunc_begin0          # >> Call Site 27 <<
	.word	.Ltmp113-.Ltmp110               #   Call between .Ltmp110 and .Ltmp113
	.word	.Ltmp114-.Lfunc_begin0          #     jumps to .Ltmp114
	.byte	0                               #   On action: cleanup
	.word	.Ltmp115-.Lfunc_begin0          # >> Call Site 28 <<
	.word	.Ltmp116-.Ltmp115               #   Call between .Ltmp115 and .Ltmp116
	.word	.Ltmp117-.Lfunc_begin0          #     jumps to .Ltmp117
	.byte	0                               #   On action: cleanup
	.word	.Ltmp118-.Lfunc_begin0          # >> Call Site 29 <<
	.word	.Ltmp121-.Ltmp118               #   Call between .Ltmp118 and .Ltmp121
	.word	.Ltmp122-.Lfunc_begin0          #     jumps to .Ltmp122
	.byte	0                               #   On action: cleanup
	.word	.Ltmp125-.Lfunc_begin0          # >> Call Site 30 <<
	.word	.Ltmp126-.Ltmp125               #   Call between .Ltmp125 and .Ltmp126
	.word	.Ltmp127-.Lfunc_begin0          #     jumps to .Ltmp127
	.byte	0                               #   On action: cleanup
	.word	.Ltmp128-.Lfunc_begin0          # >> Call Site 31 <<
	.word	.Ltmp131-.Ltmp128               #   Call between .Ltmp128 and .Ltmp131
	.word	.Ltmp132-.Lfunc_begin0          #     jumps to .Ltmp132
	.byte	0                               #   On action: cleanup
	.word	.Ltmp133-.Lfunc_begin0          # >> Call Site 32 <<
	.word	.Ltmp134-.Ltmp133               #   Call between .Ltmp133 and .Ltmp134
	.word	.Ltmp135-.Lfunc_begin0          #     jumps to .Ltmp135
	.byte	0                               #   On action: cleanup
	.word	.Ltmp136-.Lfunc_begin0          # >> Call Site 33 <<
	.word	.Ltmp139-.Ltmp136               #   Call between .Ltmp136 and .Ltmp139
	.word	.Ltmp140-.Lfunc_begin0          #     jumps to .Ltmp140
	.byte	0                               #   On action: cleanup
	.word	.Ltmp141-.Lfunc_begin0          # >> Call Site 34 <<
	.word	.Ltmp142-.Ltmp141               #   Call between .Ltmp141 and .Ltmp142
	.word	.Ltmp143-.Lfunc_begin0          #     jumps to .Ltmp143
	.byte	0                               #   On action: cleanup
	.word	.Ltmp144-.Lfunc_begin0          # >> Call Site 35 <<
	.word	.Ltmp147-.Ltmp144               #   Call between .Ltmp144 and .Ltmp147
	.word	.Ltmp148-.Lfunc_begin0          #     jumps to .Ltmp148
	.byte	0                               #   On action: cleanup
	.word	.Ltmp147-.Lfunc_begin0          # >> Call Site 36 <<
	.word	.Ltmp149-.Ltmp147               #   Call between .Ltmp147 and .Ltmp149
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp149-.Lfunc_begin0          # >> Call Site 37 <<
	.word	.Ltmp150-.Ltmp149               #   Call between .Ltmp149 and .Ltmp150
	.word	.Ltmp151-.Lfunc_begin0          #     jumps to .Ltmp151
	.byte	9                               #   On action: 5
	.word	.Ltmp152-.Lfunc_begin0          # >> Call Site 38 <<
	.word	.Ltmp153-.Ltmp152               #   Call between .Ltmp152 and .Ltmp153
	.word	.Ltmp154-.Lfunc_begin0          #     jumps to .Ltmp154
	.byte	9                               #   On action: 5
	.word	.Ltmp155-.Lfunc_begin0          # >> Call Site 39 <<
	.word	.Ltmp158-.Ltmp155               #   Call between .Ltmp155 and .Ltmp158
	.word	.Ltmp159-.Lfunc_begin0          #     jumps to .Ltmp159
	.byte	9                               #   On action: 5
	.word	.Ltmp158-.Lfunc_begin0          # >> Call Site 40 <<
	.word	.Ltmp160-.Ltmp158               #   Call between .Ltmp158 and .Ltmp160
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp160-.Lfunc_begin0          # >> Call Site 41 <<
	.word	.Ltmp161-.Ltmp160               #   Call between .Ltmp160 and .Ltmp161
	.word	.Ltmp162-.Lfunc_begin0          #     jumps to .Ltmp162
	.byte	0                               #   On action: cleanup
	.word	.Ltmp163-.Lfunc_begin0          # >> Call Site 42 <<
	.word	.Ltmp166-.Ltmp163               #   Call between .Ltmp163 and .Ltmp166
	.word	.Ltmp167-.Lfunc_begin0          #     jumps to .Ltmp167
	.byte	0                               #   On action: cleanup
	.word	.Ltmp170-.Lfunc_begin0          # >> Call Site 43 <<
	.word	.Ltmp171-.Ltmp170               #   Call between .Ltmp170 and .Ltmp171
	.word	.Ltmp172-.Lfunc_begin0          #     jumps to .Ltmp172
	.byte	0                               #   On action: cleanup
	.word	.Ltmp173-.Lfunc_begin0          # >> Call Site 44 <<
	.word	.Ltmp174-.Ltmp173               #   Call between .Ltmp173 and .Ltmp174
	.word	.Ltmp175-.Lfunc_begin0          #     jumps to .Ltmp175
	.byte	5                               #   On action: 3
	.word	.Ltmp176-.Lfunc_begin0          # >> Call Site 45 <<
	.word	.Ltmp177-.Ltmp176               #   Call between .Ltmp176 and .Ltmp177
	.word	.Ltmp178-.Lfunc_begin0          #     jumps to .Ltmp178
	.byte	5                               #   On action: 3
	.word	.Ltmp189-.Lfunc_begin0          # >> Call Site 46 <<
	.word	.Ltmp190-.Ltmp189               #   Call between .Ltmp189 and .Ltmp190
	.word	.Ltmp191-.Lfunc_begin0          #     jumps to .Ltmp191
	.byte	11                              #   On action: 6
	.word	.Ltmp192-.Lfunc_begin0          # >> Call Site 47 <<
	.word	.Ltmp193-.Ltmp192               #   Call between .Ltmp192 and .Ltmp193
	.word	.Ltmp194-.Lfunc_begin0          #     jumps to .Ltmp194
	.byte	11                              #   On action: 6
	.word	.Ltmp193-.Lfunc_begin0          # >> Call Site 48 <<
	.word	.Ltmp195-.Ltmp193               #   Call between .Ltmp193 and .Ltmp195
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp195-.Lfunc_begin0          # >> Call Site 49 <<
	.word	.Ltmp198-.Ltmp195               #   Call between .Ltmp195 and .Ltmp198
	.word	.Ltmp199-.Lfunc_begin0          #     jumps to .Ltmp199
	.byte	0                               #   On action: cleanup
	.word	.Ltmp202-.Lfunc_begin0          # >> Call Site 50 <<
	.word	.Ltmp203-.Ltmp202               #   Call between .Ltmp202 and .Ltmp203
	.word	.Ltmp204-.Lfunc_begin0          #     jumps to .Ltmp204
	.byte	0                               #   On action: cleanup
	.word	.Ltmp205-.Lfunc_begin0          # >> Call Site 51 <<
	.word	.Ltmp206-.Ltmp205               #   Call between .Ltmp205 and .Ltmp206
	.word	.Ltmp207-.Lfunc_begin0          #     jumps to .Ltmp207
	.byte	0                               #   On action: cleanup
	.word	.Ltmp208-.Lfunc_begin0          # >> Call Site 52 <<
	.word	.Ltmp209-.Ltmp208               #   Call between .Ltmp208 and .Ltmp209
	.word	.Ltmp210-.Lfunc_begin0          #     jumps to .Ltmp210
	.byte	0                               #   On action: cleanup
	.word	.Ltmp211-.Lfunc_begin0          # >> Call Site 53 <<
	.word	.Ltmp212-.Ltmp211               #   Call between .Ltmp211 and .Ltmp212
	.word	.Ltmp213-.Lfunc_begin0          #     jumps to .Ltmp213
	.byte	0                               #   On action: cleanup
	.word	.Ltmp331-.Lfunc_begin0          # >> Call Site 54 <<
	.word	.Ltmp332-.Ltmp331               #   Call between .Ltmp331 and .Ltmp332
	.word	.Ltmp333-.Lfunc_begin0          #     jumps to .Ltmp333
	.byte	0                               #   On action: cleanup
	.word	.Ltmp334-.Lfunc_begin0          # >> Call Site 55 <<
	.word	.Ltmp335-.Ltmp334               #   Call between .Ltmp334 and .Ltmp335
	.word	.Ltmp336-.Lfunc_begin0          #     jumps to .Ltmp336
	.byte	0                               #   On action: cleanup
	.word	.Ltmp337-.Lfunc_begin0          # >> Call Site 56 <<
	.word	.Ltmp338-.Ltmp337               #   Call between .Ltmp337 and .Ltmp338
	.word	.Ltmp339-.Lfunc_begin0          #     jumps to .Ltmp339
	.byte	0                               #   On action: cleanup
	.word	.Ltmp214-.Lfunc_begin0          # >> Call Site 57 <<
	.word	.Ltmp217-.Ltmp214               #   Call between .Ltmp214 and .Ltmp217
	.word	.Ltmp218-.Lfunc_begin0          #     jumps to .Ltmp218
	.byte	0                               #   On action: cleanup
	.word	.Ltmp219-.Lfunc_begin0          # >> Call Site 58 <<
	.word	.Ltmp220-.Ltmp219               #   Call between .Ltmp219 and .Ltmp220
	.word	.Ltmp221-.Lfunc_begin0          #     jumps to .Ltmp221
	.byte	0                               #   On action: cleanup
	.word	.Ltmp222-.Lfunc_begin0          # >> Call Site 59 <<
	.word	.Ltmp223-.Ltmp222               #   Call between .Ltmp222 and .Ltmp223
	.word	.Ltmp224-.Lfunc_begin0          #     jumps to .Ltmp224
	.byte	0                               #   On action: cleanup
	.word	.Ltmp225-.Lfunc_begin0          # >> Call Site 60 <<
	.word	.Ltmp230-.Ltmp225               #   Call between .Ltmp225 and .Ltmp230
	.word	.Ltmp231-.Lfunc_begin0          #     jumps to .Ltmp231
	.byte	0                               #   On action: cleanup
	.word	.Ltmp232-.Lfunc_begin0          # >> Call Site 61 <<
	.word	.Ltmp233-.Ltmp232               #   Call between .Ltmp232 and .Ltmp233
	.word	.Ltmp234-.Lfunc_begin0          #     jumps to .Ltmp234
	.byte	0                               #   On action: cleanup
	.word	.Ltmp235-.Lfunc_begin0          # >> Call Site 62 <<
	.word	.Ltmp236-.Ltmp235               #   Call between .Ltmp235 and .Ltmp236
	.word	.Ltmp237-.Lfunc_begin0          #     jumps to .Ltmp237
	.byte	0                               #   On action: cleanup
	.word	.Ltmp238-.Lfunc_begin0          # >> Call Site 63 <<
	.word	.Ltmp243-.Ltmp238               #   Call between .Ltmp238 and .Ltmp243
	.word	.Ltmp244-.Lfunc_begin0          #     jumps to .Ltmp244
	.byte	0                               #   On action: cleanup
	.word	.Ltmp245-.Lfunc_begin0          # >> Call Site 64 <<
	.word	.Ltmp246-.Ltmp245               #   Call between .Ltmp245 and .Ltmp246
	.word	.Ltmp247-.Lfunc_begin0          #     jumps to .Ltmp247
	.byte	0                               #   On action: cleanup
	.word	.Ltmp248-.Lfunc_begin0          # >> Call Site 65 <<
	.word	.Ltmp249-.Ltmp248               #   Call between .Ltmp248 and .Ltmp249
	.word	.Ltmp250-.Lfunc_begin0          #     jumps to .Ltmp250
	.byte	0                               #   On action: cleanup
	.word	.Ltmp251-.Lfunc_begin0          # >> Call Site 66 <<
	.word	.Ltmp252-.Ltmp251               #   Call between .Ltmp251 and .Ltmp252
	.word	.Ltmp253-.Lfunc_begin0          #     jumps to .Ltmp253
	.byte	0                               #   On action: cleanup
	.word	.Ltmp254-.Lfunc_begin0          # >> Call Site 67 <<
	.word	.Ltmp257-.Ltmp254               #   Call between .Ltmp254 and .Ltmp257
	.word	.Ltmp258-.Lfunc_begin0          #     jumps to .Ltmp258
	.byte	0                               #   On action: cleanup
	.word	.Ltmp259-.Lfunc_begin0          # >> Call Site 68 <<
	.word	.Ltmp260-.Ltmp259               #   Call between .Ltmp259 and .Ltmp260
	.word	.Ltmp261-.Lfunc_begin0          #     jumps to .Ltmp261
	.byte	0                               #   On action: cleanup
	.word	.Ltmp262-.Lfunc_begin0          # >> Call Site 69 <<
	.word	.Ltmp265-.Ltmp262               #   Call between .Ltmp262 and .Ltmp265
	.word	.Ltmp266-.Lfunc_begin0          #     jumps to .Ltmp266
	.byte	0                               #   On action: cleanup
	.word	.Ltmp267-.Lfunc_begin0          # >> Call Site 70 <<
	.word	.Ltmp270-.Ltmp267               #   Call between .Ltmp267 and .Ltmp270
	.word	.Ltmp271-.Lfunc_begin0          #     jumps to .Ltmp271
	.byte	0                               #   On action: cleanup
	.word	.Ltmp272-.Lfunc_begin0          # >> Call Site 71 <<
	.word	.Ltmp273-.Ltmp272               #   Call between .Ltmp272 and .Ltmp273
	.word	.Ltmp274-.Lfunc_begin0          #     jumps to .Ltmp274
	.byte	0                               #   On action: cleanup
	.word	.Ltmp275-.Lfunc_begin0          # >> Call Site 72 <<
	.word	.Ltmp276-.Ltmp275               #   Call between .Ltmp275 and .Ltmp276
	.word	.Ltmp277-.Lfunc_begin0          #     jumps to .Ltmp277
	.byte	0                               #   On action: cleanup
	.word	.Ltmp278-.Lfunc_begin0          # >> Call Site 73 <<
	.word	.Ltmp279-.Ltmp278               #   Call between .Ltmp278 and .Ltmp279
	.word	.Ltmp280-.Lfunc_begin0          #     jumps to .Ltmp280
	.byte	0                               #   On action: cleanup
	.word	.Ltmp281-.Lfunc_begin0          # >> Call Site 74 <<
	.word	.Ltmp282-.Ltmp281               #   Call between .Ltmp281 and .Ltmp282
	.word	.Ltmp283-.Lfunc_begin0          #     jumps to .Ltmp283
	.byte	0                               #   On action: cleanup
	.word	.Ltmp284-.Lfunc_begin0          # >> Call Site 75 <<
	.word	.Ltmp289-.Ltmp284               #   Call between .Ltmp284 and .Ltmp289
	.word	.Ltmp290-.Lfunc_begin0          #     jumps to .Ltmp290
	.byte	0                               #   On action: cleanup
	.word	.Ltmp291-.Lfunc_begin0          # >> Call Site 76 <<
	.word	.Ltmp292-.Ltmp291               #   Call between .Ltmp291 and .Ltmp292
	.word	.Ltmp293-.Lfunc_begin0          #     jumps to .Ltmp293
	.byte	0                               #   On action: cleanup
	.word	.Ltmp294-.Lfunc_begin0          # >> Call Site 77 <<
	.word	.Ltmp295-.Ltmp294               #   Call between .Ltmp294 and .Ltmp295
	.word	.Ltmp296-.Lfunc_begin0          #     jumps to .Ltmp296
	.byte	13                              #   On action: 7
	.word	.Ltmp295-.Lfunc_begin0          # >> Call Site 78 <<
	.word	.Ltmp297-.Ltmp295               #   Call between .Ltmp295 and .Ltmp297
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp297-.Lfunc_begin0          # >> Call Site 79 <<
	.word	.Ltmp300-.Ltmp297               #   Call between .Ltmp297 and .Ltmp300
	.word	.Ltmp301-.Lfunc_begin0          #     jumps to .Ltmp301
	.byte	0                               #   On action: cleanup
	.word	.Ltmp305-.Lfunc_begin0          # >> Call Site 80 <<
	.word	.Ltmp306-.Ltmp305               #   Call between .Ltmp305 and .Ltmp306
	.word	.Ltmp307-.Lfunc_begin0          #     jumps to .Ltmp307
	.byte	0                               #   On action: cleanup
	.word	.Ltmp308-.Lfunc_begin0          # >> Call Site 81 <<
	.word	.Ltmp309-.Ltmp308               #   Call between .Ltmp308 and .Ltmp309
	.word	.Ltmp310-.Lfunc_begin0          #     jumps to .Ltmp310
	.byte	0                               #   On action: cleanup
	.word	.Ltmp311-.Lfunc_begin0          # >> Call Site 82 <<
	.word	.Ltmp312-.Ltmp311               #   Call between .Ltmp311 and .Ltmp312
	.word	.Ltmp313-.Lfunc_begin0          #     jumps to .Ltmp313
	.byte	0                               #   On action: cleanup
	.word	.Ltmp314-.Lfunc_begin0          # >> Call Site 83 <<
	.word	.Ltmp315-.Ltmp314               #   Call between .Ltmp314 and .Ltmp315
	.word	.Ltmp316-.Lfunc_begin0          #     jumps to .Ltmp316
	.byte	0                               #   On action: cleanup
	.word	.Ltmp317-.Lfunc_begin0          # >> Call Site 84 <<
	.word	.Ltmp318-.Ltmp317               #   Call between .Ltmp317 and .Ltmp318
	.word	.Ltmp319-.Lfunc_begin0          #     jumps to .Ltmp319
	.byte	0                               #   On action: cleanup
	.word	.Ltmp320-.Lfunc_begin0          # >> Call Site 85 <<
	.word	.Ltmp321-.Ltmp320               #   Call between .Ltmp320 and .Ltmp321
	.word	.Ltmp322-.Lfunc_begin0          #     jumps to .Ltmp322
	.byte	0                               #   On action: cleanup
	.word	.Ltmp323-.Lfunc_begin0          # >> Call Site 86 <<
	.word	.Ltmp324-.Ltmp323               #   Call between .Ltmp323 and .Ltmp324
	.word	.Ltmp325-.Lfunc_begin0          #     jumps to .Ltmp325
	.byte	0                               #   On action: cleanup
	.word	.Ltmp326-.Lfunc_begin0          # >> Call Site 87 <<
	.word	.Ltmp329-.Ltmp326               #   Call between .Ltmp326 and .Ltmp329
	.word	.Ltmp330-.Lfunc_begin0          #     jumps to .Ltmp330
	.byte	0                               #   On action: cleanup
	.word	.Ltmp302-.Lfunc_begin0          # >> Call Site 88 <<
	.word	.Ltmp201-.Ltmp302               #   Call between .Ltmp302 and .Ltmp201
	.word	.Ltmp304-.Lfunc_begin0          #     jumps to .Ltmp304
	.byte	15                              #   On action: 8
	.word	.Ltmp201-.Lfunc_begin0          # >> Call Site 89 <<
	.word	.Ltmp179-.Ltmp201               #   Call between .Ltmp201 and .Ltmp179
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp179-.Lfunc_begin0          # >> Call Site 90 <<
	.word	.Ltmp182-.Ltmp179               #   Call between .Ltmp179 and .Ltmp182
	.word	.Ltmp183-.Lfunc_begin0          #     jumps to .Ltmp183
	.byte	0                               #   On action: cleanup
	.word	.Ltmp186-.Lfunc_begin0          # >> Call Site 91 <<
	.word	.Ltmp187-.Ltmp186               #   Call between .Ltmp186 and .Ltmp187
	.word	.Ltmp188-.Lfunc_begin0          #     jumps to .Ltmp188
	.byte	0                               #   On action: cleanup
	.word	.Ltmp184-.Lfunc_begin0          # >> Call Site 92 <<
	.word	.Ltmp81-.Ltmp184                #   Call between .Ltmp184 and .Ltmp81
	.word	.Ltmp304-.Lfunc_begin0          #     jumps to .Ltmp304
	.byte	15                              #   On action: 8
	.word	.Ltmp81-.Lfunc_begin0           # >> Call Site 93 <<
	.word	.Ltmp49-.Ltmp81                 #   Call between .Ltmp81 and .Ltmp49
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp49-.Lfunc_begin0           # >> Call Site 94 <<
	.word	.Ltmp50-.Ltmp49                 #   Call between .Ltmp49 and .Ltmp50
	.word	.Ltmp55-.Lfunc_begin0           #     jumps to .Ltmp55
	.byte	0                               #   On action: cleanup
	.word	.Ltmp50-.Lfunc_begin0           # >> Call Site 95 <<
	.word	.Ltmp51-.Ltmp50                 #   Call between .Ltmp50 and .Ltmp51
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp51-.Lfunc_begin0           # >> Call Site 96 <<
	.word	.Ltmp54-.Ltmp51                 #   Call between .Ltmp51 and .Ltmp54
	.word	.Ltmp55-.Lfunc_begin0           #     jumps to .Ltmp55
	.byte	0                               #   On action: cleanup
	.word	.Ltmp58-.Lfunc_begin0           # >> Call Site 97 <<
	.word	.Ltmp59-.Ltmp58                 #   Call between .Ltmp58 and .Ltmp59
	.word	.Ltmp60-.Lfunc_begin0           #     jumps to .Ltmp60
	.byte	0                               #   On action: cleanup
	.word	.Ltmp56-.Lfunc_begin0           # >> Call Site 98 <<
	.word	.Ltmp57-.Ltmp56                 #   Call between .Ltmp56 and .Ltmp57
	.word	.Ltmp304-.Lfunc_begin0          #     jumps to .Ltmp304
	.byte	15                              #   On action: 8
	.word	.Ltmp57-.Lfunc_begin0           # >> Call Site 99 <<
	.word	.Lfunc_end0-.Ltmp57             #   Call between .Ltmp57 and .Lfunc_end0
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end0:
	.byte	0                               # >> Action Record 1 <<
                                        #   Cleanup
	.byte	0                               #   No further actions
	.byte	1                               # >> Action Record 2 <<
                                        #   Catch TypeInfo 1
	.byte	125                             #   Continue to action 1
	.byte	2                               # >> Action Record 3 <<
                                        #   Catch TypeInfo 2
	.byte	123                             #   Continue to action 1
	.byte	3                               # >> Action Record 4 <<
                                        #   Catch TypeInfo 3
	.byte	121                             #   Continue to action 1
	.byte	4                               # >> Action Record 5 <<
                                        #   Catch TypeInfo 4
	.byte	119                             #   Continue to action 1
	.byte	5                               # >> Action Record 6 <<
                                        #   Catch TypeInfo 5
	.byte	117                             #   Continue to action 1
	.byte	6                               # >> Action Record 7 <<
                                        #   Catch TypeInfo 6
	.byte	115                             #   Continue to action 1
	.byte	7                               # >> Action Record 8 <<
                                        #   Catch TypeInfo 7
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 7
.Ltmp493:                               # TypeInfo 6
	.word	.L_ZTISt13runtime_error.DW.stub-.Ltmp493
.Ltmp494:                               # TypeInfo 5
	.word	.L_ZTISt12out_of_range.DW.stub-.Ltmp494
.Ltmp495:                               # TypeInfo 4
	.word	.L_ZTISt11logic_error.DW.stub-.Ltmp495
.Ltmp496:                               # TypeInfo 3
	.word	.L_ZTISt12system_error.DW.stub-.Ltmp496
.Ltmp497:                               # TypeInfo 2
	.word	.L_ZTISt9exception.DW.stub-.Ltmp497
.Ltmp498:                               # TypeInfo 1
	.word	.L_ZTINSt8ios_base7failureE.DW.stub-.Ltmp498
.Lttbase0:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_jc,"axG",@progbits,_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_jc,comdat
	.weak	_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_jc # -- Begin function _ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_jc
	.p2align	1
	.type	_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_jc,@function
_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_jc: # @_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_jc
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
	mv	s0, a0
	lw	a0, 0(a0)
	sub	a2, a2, a1
	lw	a5, -12(a0)
	lui	s1, 262144
	addi	s1, s1, -4
	add	s1, s1, a2
	sub	a5, s1, a5
	bltu	a5, a3, .LBB1_6
# %bb.1:
	mv	s2, a4
	mv	s1, a3
	sub	s3, a1, a0
	mv	a0, s0
	mv	a1, s3
	call	_ZNSs9_M_mutateEjjj
	beqz	s1, .LBB1_5
# %bb.2:
	lw	a0, 0(s0)
	li	a1, 1
	add	a0, a0, s3
	bne	s1, a1, .LBB1_4
# %bb.3:
	sb	s2, 0(a0)
	j	.LBB1_5
.LBB1_4:
	mv	a1, s2
	mv	a2, s1
	call	memset
.LBB1_5:
	mv	a0, s0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB1_6:
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end1:
	.size	_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_jc, .Lfunc_end1-_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_jc
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSs3endEv,"axG",@progbits,_ZNSs3endEv,comdat
	.weak	_ZNSs3endEv                     # -- Begin function _ZNSs3endEv
	.p2align	1
	.type	_ZNSs3endEv,@function
_ZNSs3endEv:                            # @_ZNSs3endEv
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	a1, 0(a0)
	lw	a2, -4(a1)
	bltz	a2, .LBB2_7
# %bb.1:
	lw	a3, -12(a1)
	beqz	a3, .LBB2_7
# %bb.2:
	lui	a3, %hi(__libc_single_threaded)
	lbu	a3, %lo(__libc_single_threaded)(a3)
	bnez	a3, .LBB2_4
# %bb.3:
	lw	a2, -4(a1)
	fence	r, rw
.LBB2_4:
	blez	a2, .LBB2_6
# %bb.5:
	mv	s0, a0
	li	a1, 0
	li	a2, 0
	li	a3, 0
	call	_ZNSs9_M_mutateEjjj
	mv	a0, s0
.LBB2_6:
	lw	a1, 0(a0)
	li	a0, -1
	sw	a0, -4(a1)
.LBB2_7:
	lw	a0, -12(a1)
	add	a0, a0, a1
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end2:
	.size	_ZNSs3endEv, .Lfunc_end2-_ZNSs3endEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSs6resizeEjc,"axG",@progbits,_ZNSs6resizeEjc,comdat
	.weak	_ZNSs6resizeEjc                 # -- Begin function _ZNSs6resizeEjc
	.p2align	1
	.type	_ZNSs6resizeEjc,@function
_ZNSs6resizeEjc:                        # @_ZNSs6resizeEjc
	.cfi_startproc
# %bb.0:
	lui	a3, 262144
	addi	a3, a3, -3
	bgeu	a1, a3, .LBB3_6
# %bb.1:
	lw	a3, 0(a0)
	lw	a3, -12(a3)
	bgeu	a3, a1, .LBB3_3
# %bb.2:
	sub	a1, a1, a3
	tail	_ZNSs6appendEjc
.LBB3_3:
	bgeu	a1, a3, .LBB3_5
# %bb.4:
	sub	a2, a3, a1
	li	a3, 0
	tail	_ZNSs9_M_mutateEjjj
.LBB3_5:
	ret
.LBB3_6:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end3:
	.size	_ZNSs6resizeEjc, .Lfunc_end3-_ZNSs6resizeEjc
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSs9push_backEc,"axG",@progbits,_ZNSs9push_backEc,comdat
	.weak	_ZNSs9push_backEc               # -- Begin function _ZNSs9push_backEc
	.p2align	1
	.type	_ZNSs9push_backEc,@function
_ZNSs9push_backEc:                      # @_ZNSs9push_backEc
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
	mv	s0, a0
	lw	a0, 0(a0)
	lw	s1, -12(a0)
	lw	a2, -8(a0)
	addi	s1, s1, 1
	mv	s2, a1
	bltu	a2, s1, .LBB4_5
# %bb.1:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB4_3
# %bb.2:
	lw	a1, -4(a0)
	bgtz	a1, .LBB4_4
	j	.LBB4_12
.LBB4_3:
	lw	a1, -4(a0)
	fence	r, rw
	lw	a0, 0(s0)
	blez	a1, .LBB4_12
.LBB4_4:
	lw	a2, -8(a0)
.LBB4_5:
	bgeu	a2, s1, .LBB4_7
# %bb.6:
	mv	a2, s1
	j	.LBB4_10
.LBB4_7:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB4_9
# %bb.8:
	lw	a1, -4(a0)
	bgtz	a1, .LBB4_10
	j	.LBB4_12
.LBB4_9:
	lw	a1, -4(a0)
	fence	r, rw
	lw	a0, 0(s0)
	blez	a1, .LBB4_12
.LBB4_10:
	lw	a1, -12(a0)
	addi	a0, a0, -12
	sub	a2, a2, a1
	addi	a1, sp, 11
	call	_ZNSs4_Rep8_M_cloneERKSaIcEj
	lw	a2, 0(s0)
	addi	a1, a2, -12
	lui	a3, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a3, a3, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a1, a3, .LBB4_15
.LBB4_11:
	sw	a0, 0(s0)
.LBB4_12:
	lw	a1, -12(a0)
	add	a0, a0, a1
	sb	s2, 0(a0)
	lw	a0, 0(s0)
	addi	a1, a0, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a1, a2, .LBB4_14
.LBB4_13:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB4_14:
	sw	zero, -4(a0)
	sw	s1, -12(a0)
	add	a0, a0, s1
	sb	zero, 0(a0)
	j	.LBB4_13
.LBB4_15:
	lui	a3, %hi(__libc_single_threaded)
	lbu	a3, %lo(__libc_single_threaded)(a3)
	beqz	a3, .LBB4_17
# %bb.16:
	lw	a3, -4(a2)
	addi	a4, a3, -1
	sw	a4, -4(a2)
	j	.LBB4_18
.LBB4_17:
	addi	a2, a2, -4
	li	a3, -1
	amoadd.w.aqrl	a3, a3, (a2)
.LBB4_18:
	bgtz	a3, .LBB4_11
# %bb.19:
	mv	s3, a0
	mv	a0, a1
	call	_ZdlPv
	mv	a0, s3
	j	.LBB4_11
.Lfunc_end4:
	.size	_ZNSs9push_backEc, .Lfunc_end4-_ZNSs9push_backEc
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNKSs5rfindEPKcj,"axG",@progbits,_ZNKSs5rfindEPKcj,comdat
	.weak	_ZNKSs5rfindEPKcj               # -- Begin function _ZNKSs5rfindEPKcj
	.p2align	1
	.type	_ZNKSs5rfindEPKcj,@function
_ZNKSs5rfindEPKcj:                      # @_ZNKSs5rfindEPKcj
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	mv	s2, a2
	mv	s3, a1
	mv	s1, a0
	mv	a0, a1
	call	strlen
	lw	s4, 0(s1)
	lw	s0, -12(s4)
	mv	s1, a0
	li	a0, -1
	bltu	s0, s1, .LBB5_7
# %bb.1:
	sub	s0, s0, s1
	bltu	s0, s2, .LBB5_3
# %bb.2:
	mv	s0, s2
.LBB5_3:
	beqz	s1, .LBB5_6
.LBB5_4:                                # =>This Inner Loop Header: Depth=1
	add	a0, s4, s0
	mv	a1, s3
	mv	a2, s1
	call	memcmp
	beqz	a0, .LBB5_6
# %bb.5:                                #   in Loop: Header=BB5_4 Depth=1
	addi	s0, s0, -1
	li	a0, -1
	bne	s0, a0, .LBB5_4
	j	.LBB5_7
.LBB5_6:
	mv	a0, s0
.LBB5_7:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end5:
	.size	_ZNKSs5rfindEPKcj, .Lfunc_end5-_ZNKSs5rfindEPKcj
                                        # -- End function
	.section	.text._ZNKSs13find_first_ofEPKcj,"axG",@progbits,_ZNKSs13find_first_ofEPKcj,comdat
	.weak	_ZNKSs13find_first_ofEPKcj      # -- Begin function _ZNKSs13find_first_ofEPKcj
	.p2align	1
	.type	_ZNKSs13find_first_ofEPKcj,@function
_ZNKSs13find_first_ofEPKcj:             # @_ZNKSs13find_first_ofEPKcj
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
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	mv	s0, a2
	mv	s2, a1
	mv	s3, a0
	mv	a0, a1
	call	strlen
	mv	s1, a0
	li	a0, -1
	beqz	s1, .LBB6_8
# %bb.1:
	lw	s3, 0(s3)
	lw	a1, -12(s3)
	mv	s4, a1
	bltu	s0, a1, .LBB6_3
# %bb.2:
	mv	s4, s0
.LBB6_3:
	bgeu	s0, a1, .LBB6_8
.LBB6_4:                                # =>This Inner Loop Header: Depth=1
	add	a0, s3, s0
	lbu	a1, 0(a0)
	mv	a0, s2
	mv	a2, s1
	call	memchr
	bnez	a0, .LBB6_7
# %bb.5:                                #   in Loop: Header=BB6_4 Depth=1
	addi	s0, s0, 1
	bne	s4, s0, .LBB6_4
# %bb.6:
	li	a0, -1
	j	.LBB6_8
.LBB6_7:
	mv	a0, s0
.LBB6_8:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end6:
	.size	_ZNKSs13find_first_ofEPKcj, .Lfunc_end6-_ZNKSs13find_first_ofEPKcj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNKSs16find_last_not_ofEPKcj,"axG",@progbits,_ZNKSs16find_last_not_ofEPKcj,comdat
	.weak	_ZNKSs16find_last_not_ofEPKcj   # -- Begin function _ZNKSs16find_last_not_ofEPKcj
	.p2align	1
	.type	_ZNKSs16find_last_not_ofEPKcj,@function
_ZNKSs16find_last_not_ofEPKcj:          # @_ZNKSs16find_last_not_ofEPKcj
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	mv	s2, a2
	mv	s3, a1
	mv	s1, a0
	mv	a0, a1
	call	strlen
	lw	s0, 0(s1)
	lw	s1, -12(s0)
	beqz	s1, .LBB7_7
# %bb.1:
	mv	s4, a0
	addi	s1, s1, -1
	bltu	s1, s2, .LBB7_3
# %bb.2:
	mv	s1, s2
.LBB7_3:
	beqz	s4, .LBB7_6
.LBB7_4:                                # =>This Inner Loop Header: Depth=1
	add	a0, s0, s1
	lbu	a1, 0(a0)
	mv	a0, s3
	mv	a2, s4
	call	memchr
	beqz	a0, .LBB7_6
# %bb.5:                                #   in Loop: Header=BB7_4 Depth=1
	addi	s1, s1, -1
	li	a0, -1
	bne	s1, a0, .LBB7_4
	j	.LBB7_8
.LBB7_6:
	mv	a0, s1
	j	.LBB7_8
.LBB7_7:
	li	a0, -1
.LBB7_8:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end7:
	.size	_ZNKSs16find_last_not_ofEPKcj, .Lfunc_end7-_ZNKSs16find_last_not_ofEPKcj
                                        # -- End function
	.section	.text._ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_,"axG",@progbits,_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_,comdat
	.weak	_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_ # -- Begin function _ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_
	.p2align	1
	.type	_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_,@function
_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_: # @_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	lw	a0, 0(a0)
	lw	a1, 0(a1)
	lw	s0, -12(a0)
	lw	s1, -12(a1)
	mv	a2, s1
	bltu	s1, s0, .LBB8_2
# %bb.1:
	mv	a2, s0
.LBB8_2:
	beqz	a2, .LBB8_4
# %bb.3:
	call	memcmp
	bnez	a0, .LBB8_5
.LBB8_4:
	sub	a0, s0, s1
.LBB8_5:
	seqz	a1, a0
	srai	a0, a0, 31
	andi	a0, a0, 254
	addi	a0, a0, 1
	addi	a1, a1, -1
	and	a0, a0, a1
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end8:
	.size	_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_, .Lfunc_end8-_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_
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
.Lfunc_end9:
	.size	__clang_call_terminate, .Lfunc_end9-__clang_call_terminate
                                        # -- End function
	.section	.text._ZNSsC2ISaIcEEEPKcRKS0_,"axG",@progbits,_ZNSsC2ISaIcEEEPKcRKS0_,comdat
	.weak	_ZNSsC2ISaIcEEEPKcRKS0_         # -- Begin function _ZNSsC2ISaIcEEEPKcRKS0_
	.p2align	1
	.type	_ZNSsC2ISaIcEEEPKcRKS0_,@function
_ZNSsC2ISaIcEEEPKcRKS0_:                # @_ZNSsC2ISaIcEEEPKcRKS0_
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
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	beqz	a1, .LBB10_13
# %bb.1:
	mv	s3, a1
	mv	s2, a0
	mv	a0, a1
	call	strlen
	beqz	a0, .LBB10_8
# %bb.2:
	mv	s1, a0
	lui	a0, 262144
	addi	a0, a0, -3
	bgeu	s1, a0, .LBB10_14
# %bb.3:
	srli	a0, s1, 2
	li	a1, 1017
	mv	s4, s1
	bltu	a0, a1, .LBB10_6
# %bb.4:
	addi	a0, s1, 29
	slli	a0, a0, 20
	srli	a0, a0, 20
	lui	a1, 1
	add	a1, a1, s1
	sub	s4, a1, a0
	lui	a0, 262144
	addi	a0, a0, -4
	bltu	s4, a0, .LBB10_6
# %bb.5:
	mv	s4, a0
.LBB10_6:
	addi	a0, s4, 13
	call	_Znwj
	mv	s0, a0
	sw	s4, 4(a0)
	sw	zero, 8(a0)
	li	a0, 1
	addi	s4, s0, 12
	bne	s1, a0, .LBB10_9
# %bb.7:
	lbu	a0, 0(s3)
	sb	a0, 0(s4)
	j	.LBB10_10
.LBB10_8:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	s4, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	j	.LBB10_11
.LBB10_9:
	mv	a0, s4
	mv	a1, s3
	mv	a2, s1
	call	memcpy
.LBB10_10:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	s0, a0, .LBB10_12
.LBB10_11:
	sw	s4, 0(s2)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB10_12:
	sw	zero, 8(s0)
	sw	s1, 0(s0)
	add	s1, s1, s4
	sb	zero, 0(s1)
	j	.LBB10_11
.LBB10_13:
	lui	a0, %hi(.L.str.30)
	addi	a0, a0, %lo(.L.str.30)
	call	_ZSt19__throw_logic_errorPKc
.LBB10_14:
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end10:
	.size	_ZNSsC2ISaIcEEEPKcRKS0_, .Lfunc_end10-_ZNSsC2ISaIcEEEPKcRKS0_
	.cfi_endproc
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
	bne	a0, a2, .LBB11_2
.LBB11_1:
	ret
.LBB11_2:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB11_4
# %bb.3:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB11_5
.LBB11_4:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB11_5:
	bgtz	a2, .LBB11_1
# %bb.6:
	tail	_ZdlPv
.Lfunc_end11:
	.size	_ZNSsD2Ev, .Lfunc_end11-_ZNSsD2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt8ios_base7failureC2EPKcRKSt10error_code,"axG",@progbits,_ZNSt8ios_base7failureC2EPKcRKSt10error_code,comdat
	.weak	_ZNSt8ios_base7failureC2EPKcRKSt10error_code # -- Begin function _ZNSt8ios_base7failureC2EPKcRKSt10error_code
	.p2align	1
	.type	_ZNSt8ios_base7failureC2EPKcRKSt10error_code,@function
_ZNSt8ios_base7failureC2EPKcRKSt10error_code: # @_ZNSt8ios_base7failureC2EPKcRKSt10error_code
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	addi	a0, sp, 4
	addi	a2, sp, 3
	call	_ZNSsC2ISaIcEEEPKcRKS0_
	addi	a1, sp, 4
	mv	a0, s0
	call	_ZNSt8ios_base7failureC2ERKSs
	lw	a1, 4(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, a2, .LBB12_2
.LBB12_1:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB12_2:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB12_4
# %bb.3:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB12_5
.LBB12_4:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB12_5:
	bgtz	a2, .LBB12_1
# %bb.6:
	call	_ZdlPv
	j	.LBB12_1
.Lfunc_end12:
	.size	_ZNSt8ios_base7failureC2EPKcRKSt10error_code, .Lfunc_end12-_ZNSt8ios_base7failureC2EPKcRKSt10error_code
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt12system_errorC2ESt10error_codeRKSs,"axG",@progbits,_ZNSt12system_errorC2ESt10error_codeRKSs,comdat
	.weak	_ZNSt12system_errorC2ESt10error_codeRKSs # -- Begin function _ZNSt12system_errorC2ESt10error_codeRKSs
	.p2align	1
	.type	_ZNSt12system_errorC2ESt10error_codeRKSs,@function
_ZNSt12system_errorC2ESt10error_codeRKSs: # @_ZNSt12system_errorC2ESt10error_codeRKSs
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception1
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
	lw	a2, 0(a2)
	lw	a4, 12(a2)
	mv	s0, a3
	mv	s2, a1
	mv	s4, a0
	addi	a0, sp, 12
	mv	a1, s3
	mv	a2, s2
	jalr	a4
.Ltmp343:
	lui	a0, %hi(.L.str.32)
	addi	a2, a0, %lo(.L.str.32)
	addi	a0, sp, 12
	li	a3, 2
	li	a1, 0
	call	_ZNSs6insertEjPKcj
.Ltmp344:
# %bb.1:
	lw	a1, 0(a0)
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	s1, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	sw	s1, 0(a0)
	lw	a2, 0(s0)
	lw	a3, -12(a2)
	sw	a1, 16(sp)
.Ltmp346:
	addi	a0, sp, 16
	li	a1, 0
	call	_ZNSs6insertEjPKcj
.Ltmp347:
# %bb.2:
	lw	a1, 0(a0)
	sw	a1, 20(sp)
	sw	s1, 0(a0)
.Ltmp349:
	addi	a1, sp, 20
	mv	a0, s4
	call	_ZNSt13runtime_errorC2ERKSs
.Ltmp350:
# %bb.3:
	lw	a1, 20(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s0, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, s0, .LBB13_7
.LBB13_4:
	lw	a1, 16(sp)
	addi	a0, a1, -12
	bne	a0, s0, .LBB13_9
.LBB13_5:
	lw	a1, 12(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, a2, .LBB13_11
.LBB13_6:
	lui	a0, %hi(_ZTVSt12system_error+8)
	addi	a0, a0, %lo(_ZTVSt12system_error+8)
	sw	a0, 0(s4)
	sw	s2, 8(s4)
	sw	s3, 12(s4)
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB13_7:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB13_13
# %bb.8:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB13_14
.LBB13_9:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB13_16
# %bb.10:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB13_17
.LBB13_11:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB13_19
# %bb.12:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB13_20
.LBB13_13:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB13_14:
	bgtz	a2, .LBB13_4
# %bb.15:
	call	_ZdlPv
	j	.LBB13_4
.LBB13_16:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB13_17:
	bgtz	a2, .LBB13_5
# %bb.18:
	call	_ZdlPv
	j	.LBB13_5
.LBB13_19:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB13_20:
	bgtz	a2, .LBB13_6
# %bb.21:
	call	_ZdlPv
	j	.LBB13_6
.LBB13_22:
.Ltmp351:
	mv	s0, a0
	addi	a0, sp, 20
	call	_ZNSsD2Ev
	j	.LBB13_24
.LBB13_23:
.Ltmp348:
	mv	s0, a0
.LBB13_24:
	addi	a0, sp, 16
	call	_ZNSsD2Ev
	j	.LBB13_26
.LBB13_25:
.Ltmp345:
	mv	s0, a0
.LBB13_26:
	addi	a0, sp, 12
	call	_ZNSsD2Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end13:
	.size	_ZNSt12system_errorC2ESt10error_codeRKSs, .Lfunc_end13-_ZNSt12system_errorC2ESt10error_codeRKSs
	.cfi_endproc
	.section	.gcc_except_table._ZNSt12system_errorC2ESt10error_codeRKSs,"aG",@progbits,_ZNSt12system_errorC2ESt10error_codeRKSs,comdat
	.p2align	2, 0x0
GCC_except_table13:
.Lexception1:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.word	.Lfunc_begin1-.Lfunc_begin1     # >> Call Site 1 <<
	.word	.Ltmp343-.Lfunc_begin1          #   Call between .Lfunc_begin1 and .Ltmp343
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp343-.Lfunc_begin1          # >> Call Site 2 <<
	.word	.Ltmp344-.Ltmp343               #   Call between .Ltmp343 and .Ltmp344
	.word	.Ltmp345-.Lfunc_begin1          #     jumps to .Ltmp345
	.byte	0                               #   On action: cleanup
	.word	.Ltmp346-.Lfunc_begin1          # >> Call Site 3 <<
	.word	.Ltmp347-.Ltmp346               #   Call between .Ltmp346 and .Ltmp347
	.word	.Ltmp348-.Lfunc_begin1          #     jumps to .Ltmp348
	.byte	0                               #   On action: cleanup
	.word	.Ltmp349-.Lfunc_begin1          # >> Call Site 4 <<
	.word	.Ltmp350-.Ltmp349               #   Call between .Ltmp349 and .Ltmp350
	.word	.Ltmp351-.Lfunc_begin1          #     jumps to .Ltmp351
	.byte	0                               #   On action: cleanup
	.word	.Ltmp350-.Lfunc_begin1          # >> Call Site 5 <<
	.word	.Lfunc_end13-.Ltmp350           #   Call between .Ltmp350 and .Lfunc_end13
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end1:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code,"axG",@progbits,_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code,comdat
	.weak	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code # -- Begin function _ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
	.p2align	1
	.type	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code,@function
_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code: # @_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
	.cfi_startproc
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
	mv	s2, a1
	lw	a1, 4(a1)
	lw	a2, 0(a1)
	lw	a2, 8(a2)
	mv	s1, a0
	mv	a0, a1
	jalr	a2
	beqz	a0, .LBB14_2
# %bb.1:
	mv	s0, a0
	call	strlen
	mv	a2, a0
	mv	a0, s1
	mv	a1, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	j	.LBB14_3
.LBB14_2:
	lw	a0, 0(s1)
	lw	a0, -12(a0)
	add	a0, a0, s1
	lw	a1, 20(a0)
	ori	a1, a1, 1
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LBB14_3:
	lw	a0, 0(s1)
	lw	a0, -12(a0)
	add	a0, a0, s1
	lw	a0, 8(a0)
	li	a1, 58
	sb	a1, 15(sp)
	beqz	a0, .LBB14_5
# %bb.4:
	addi	a1, sp, 15
	li	a2, 1
	mv	a0, s1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	mv	s1, a0
	j	.LBB14_6
.LBB14_5:
	li	a1, 58
	mv	a0, s1
	call	_ZNSo3putEc
.LBB14_6:
	lw	a1, 0(s2)
	mv	a0, s1
	call	_ZNSolsEi
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end14:
	.size	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code, .Lfunc_end14-_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
	.cfi_endproc
                                        # -- End function
	.section	.text._ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_,"axG",@progbits,_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_,comdat
	.weak	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_ # -- Begin function _ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_
	.p2align	1
	.type	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_,@function
_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_: # @_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_
	.cfi_startproc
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
	mv	s0, a2
	mv	s1, a1
	mv	s2, a0
	mv	a0, a2
	call	strlen
	mv	a2, a0
	mv	a0, s1
	mv	a1, s0
	call	_ZNSs6appendEPKcj
	lw	a1, 0(a0)
	sw	a1, 0(s2)
	lui	a1, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	a1, a1, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	sw	a1, 0(a0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end15:
	.size	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_, .Lfunc_end15-_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt4stoiRKSsPji,"axG",@progbits,_ZSt4stoiRKSsPji,comdat
	.weak	_ZSt4stoiRKSsPji                # -- Begin function _ZSt4stoiRKSsPji
	.p2align	1
	.type	_ZSt4stoiRKSsPji,@function
_ZSt4stoiRKSsPji:                       # @_ZSt4stoiRKSsPji
.Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception2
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
	lw	s1, 0(a0)
	mv	s3, a2
	mv	s2, a1
	call	__errno_location
	mv	s0, a0
	lw	s4, 0(a0)
	sw	zero, 0(a0)
	addi	a1, sp, 4
	mv	a0, s1
	mv	a2, s3
	call	__isoc23_strtol
	lw	a1, 4(sp)
	beq	a1, s1, .LBB16_7
# %bb.1:
	lw	a2, 0(s0)
	li	a3, 34
	beq	a2, a3, .LBB16_9
# %bb.2:
	beqz	s2, .LBB16_4
# %bb.3:
	sub	a1, a1, s1
	sw	a1, 0(s2)
	lw	a2, 0(s0)
.LBB16_4:
	bnez	a2, .LBB16_6
# %bb.5:
	sw	s4, 0(s0)
.LBB16_6:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB16_7:
.Ltmp354:
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	call	_ZSt24__throw_invalid_argumentPKc
.Ltmp355:
# %bb.8:
.LBB16_9:
.Ltmp352:
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	call	_ZSt20__throw_out_of_rangePKc
.Ltmp353:
# %bb.10:
.LBB16_11:
.Ltmp356:
	lw	a1, 0(s0)
	bnez	a1, .LBB16_13
# %bb.12:
	sw	s4, 0(s0)
.LBB16_13:
	call	_Unwind_Resume
.Lfunc_end16:
	.size	_ZSt4stoiRKSsPji, .Lfunc_end16-_ZSt4stoiRKSsPji
	.cfi_endproc
	.section	.gcc_except_table._ZSt4stoiRKSsPji,"aG",@progbits,_ZSt4stoiRKSsPji,comdat
	.p2align	2, 0x0
GCC_except_table16:
.Lexception2:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.word	.Ltmp354-.Lfunc_begin2          # >> Call Site 1 <<
	.word	.Ltmp353-.Ltmp354               #   Call between .Ltmp354 and .Ltmp353
	.word	.Ltmp356-.Lfunc_begin2          #     jumps to .Ltmp356
	.byte	0                               #   On action: cleanup
	.word	.Ltmp353-.Lfunc_begin2          # >> Call Site 2 <<
	.word	.Lfunc_end16-.Ltmp353           #   Call between .Ltmp353 and .Lfunc_end16
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end2:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNKSs6substrEjj,"axG",@progbits,_ZNKSs6substrEjj,comdat
	.weak	_ZNKSs6substrEjj                # -- Begin function _ZNKSs6substrEjj
	.p2align	1
	.type	_ZNKSs6substrEjj,@function
_ZNKSs6substrEjj:                       # @_ZNKSs6substrEjj
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	lw	a4, 0(a1)
	lw	a4, -12(a4)
	bltu	a4, a2, .LBB17_2
# %bb.1:
	call	_ZNSsC2ERKSsjj
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB17_2:
	lui	a0, %hi(.L.str.34)
	addi	a0, a0, %lo(.L.str.34)
	lui	a1, %hi(.L.str.41)
	addi	a1, a1, %lo(.L.str.41)
	mv	a3, a4
	call	_ZSt24__throw_out_of_range_fmtPKcz
.Lfunc_end17:
	.size	_ZNKSs6substrEjj, .Lfunc_end17-_ZNKSs6substrEjj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_,"axG",@progbits,_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_,comdat
	.weak	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_ # -- Begin function _ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_
	.p2align	1
	.type	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_,@function
_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_: # @_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_
.Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception3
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
	mv	s1, a2
	mv	s4, a1
	mv	s6, a0
	mv	a0, a1
	call	strlen
	lw	s3, 0(s1)
	lw	s2, -12(s3)
	lui	a1, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s1, a1, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	lw	a1, 4(s1)
	mv	s5, a0
	addi	s1, s1, 12
	add	a0, a0, s2
	sw	s1, 0(s6)
	bgeu	a1, a0, .LBB18_2
# %bb.1:
	li	a2, 0
	j	.LBB18_6
.LBB18_2:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB18_4
# %bb.3:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+8)
	lw	a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+8)(a0)
	bgtz	a0, .LBB18_5
	j	.LBB18_9
.LBB18_4:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+8)
	lw	a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+8)(a0)
	fence	r, rw
	blez	a0, .LBB18_9
.LBB18_5:
	lw	s1, 0(s6)
	lw	a2, -12(s1)
	mv	a0, a1
.LBB18_6:
	addi	s0, s1, -12
	sub	a2, a0, a2
.Ltmp357:
	addi	a1, sp, 15
	mv	a0, s0
	call	_ZNSs4_Rep8_M_cloneERKSaIcEj
.Ltmp358:
# %bb.7:
	lui	a1, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a1, a1, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	s0, a1, .LBB18_12
.LBB18_8:
	sw	a0, 0(s6)
.LBB18_9:
.Ltmp359:
	mv	a0, s6
	mv	a1, s4
	mv	a2, s5
	call	_ZNSs6appendEPKcj
.Ltmp360:
# %bb.10:
.Ltmp361:
	mv	a0, s6
	mv	a1, s3
	mv	a2, s2
	call	_ZNSs6appendEPKcj
.Ltmp362:
# %bb.11:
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
.LBB18_12:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB18_14
# %bb.13:
	lw	a1, -4(s1)
	addi	a2, a1, -1
	sw	a2, -4(s1)
	j	.LBB18_15
.LBB18_14:
	addi	s1, s1, -4
	li	a1, -1
	amoadd.w.aqrl	a1, a1, (s1)
.LBB18_15:
	bgtz	a1, .LBB18_8
# %bb.16:
	mv	s1, a0
	mv	a0, s0
	call	_ZdlPv
	mv	a0, s1
	j	.LBB18_8
.LBB18_17:
.Ltmp363:
	mv	s1, a0
	mv	a0, s6
	call	_ZNSsD2Ev
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end18:
	.size	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_, .Lfunc_end18-_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_
	.cfi_endproc
	.section	.gcc_except_table._ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_,"aG",@progbits,_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_,comdat
	.p2align	2, 0x0
GCC_except_table18:
.Lexception3:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.word	.Ltmp357-.Lfunc_begin3          # >> Call Site 1 <<
	.word	.Ltmp362-.Ltmp357               #   Call between .Ltmp357 and .Ltmp362
	.word	.Ltmp363-.Lfunc_begin3          #     jumps to .Ltmp363
	.byte	0                               #   On action: cleanup
	.word	.Ltmp362-.Lfunc_begin3          # >> Call Site 2 <<
	.word	.Lfunc_end18-.Ltmp362           #   Call between .Ltmp362 and .Lfunc_end18
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end3:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE,"axG",@progbits,_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE,comdat
	.weak	_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE # -- Begin function _ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE
	.p2align	1
	.type	_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE,@function
_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE: # @_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE
.Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception4
# %bb.0:
	addi	sp, sp, -208
	.cfi_def_cfa_offset 208
	sw	ra, 204(sp)                     # 4-byte Folded Spill
	sw	s0, 200(sp)                     # 4-byte Folded Spill
	sw	s1, 196(sp)                     # 4-byte Folded Spill
	sw	s2, 192(sp)                     # 4-byte Folded Spill
	sw	s3, 188(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	mv	s1, a1
	mv	s2, a0
	addi	a0, sp, 8
	addi	s0, sp, 8
	call	_ZNSt19basic_ostringstreamIcSt11char_traitsIcESaIcEEC1Ev
	lbu	a1, 4(s1)
	lw	a0, 8(sp)
	sb	a1, 4(sp)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a0, 8(a0)
	beqz	a0, .LBB19_2
# %bb.1:
.Ltmp364:
	addi	a0, sp, 8
	addi	a1, sp, 4
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp365:
	j	.LBB19_3
.LBB19_2:
.Ltmp366:
	addi	a0, sp, 8
	call	_ZNSo3putEc
.Ltmp367:
.LBB19_3:
	lw	s0, 0(s1)
	lbu	a0, 0(s0)
	beqz	a0, .LBB19_15
# %bb.4:
	addi	s3, sp, 16
	addi	s0, s0, 1
	j	.LBB19_7
.LBB19_5:                               #   in Loop: Header=BB19_7 Depth=1
.Ltmp374:
	andi	a1, a0, 255
	addi	a0, sp, 8
	call	_ZNSo3putEc
.Ltmp375:
.LBB19_6:                               #   in Loop: Header=BB19_7 Depth=1
	lbu	a0, 0(s0)
	addi	s0, s0, 1
	beqz	a0, .LBB19_15
.LBB19_7:                               # =>This Inner Loop Header: Depth=1
	lbu	a3, 4(s1)
	lbu	a1, 5(s1)
	andi	a2, a0, 255
	beq	a2, a3, .LBB19_9
# %bb.8:                                #   in Loop: Header=BB19_7 Depth=1
	bne	a2, a1, .LBB19_13
.LBB19_9:                               #   in Loop: Header=BB19_7 Depth=1
	lw	a0, 8(sp)
	sb	a1, 4(sp)
	lw	a0, -12(a0)
	add	a0, a0, s3
	lw	a0, 0(a0)
	beqz	a0, .LBB19_11
# %bb.10:                               #   in Loop: Header=BB19_7 Depth=1
.Ltmp368:
	addi	a0, sp, 8
	addi	a1, sp, 4
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp369:
	j	.LBB19_12
.LBB19_11:                              #   in Loop: Header=BB19_7 Depth=1
.Ltmp370:
	addi	a0, sp, 8
	call	_ZNSo3putEc
.Ltmp371:
.LBB19_12:                              #   in Loop: Header=BB19_7 Depth=1
	lbu	a0, -1(s0)
.LBB19_13:                              #   in Loop: Header=BB19_7 Depth=1
	lw	a1, 8(sp)
	sb	a0, 4(sp)
	lw	a1, -12(a1)
	add	a1, a1, s3
	lw	a1, 0(a1)
	beqz	a1, .LBB19_5
# %bb.14:                               #   in Loop: Header=BB19_7 Depth=1
.Ltmp372:
	addi	a0, sp, 8
	addi	a1, sp, 4
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp373:
	j	.LBB19_6
.LBB19_15:
	lbu	a1, 4(s1)
	lw	a0, 8(sp)
	sb	a1, 4(sp)
	lw	a0, -12(a0)
	addi	a2, sp, 8
	add	a0, a0, a2
	lw	a0, 8(a0)
	beqz	a0, .LBB19_17
# %bb.16:
.Ltmp377:
	addi	a0, sp, 8
	addi	a1, sp, 4
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp378:
	j	.LBB19_18
.LBB19_17:
.Ltmp379:
	addi	a0, sp, 8
	call	_ZNSo3putEc
.Ltmp380:
.LBB19_18:
	addi	a1, sp, 12
.Ltmp382:
	addi	a0, sp, 4
	call	_ZNKSt15basic_stringbufIcSt11char_traitsIcESaIcEE3strEv
.Ltmp383:
# %bb.19:
	lw	a1, 4(sp)
	lw	a2, -12(a1)
.Ltmp385:
	mv	a0, s2
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp386:
# %bb.20:
	mv	s0, a0
	lw	a1, 4(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s1, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, s1, .LBB19_23
.LBB19_21:
	lui	a0, %hi(_ZTTSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE)
	lw	a1, %lo(_ZTTSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE)(a0)
	sw	a1, 8(sp)
	lw	a1, -12(a1)
	addi	a0, a0, %lo(_ZTTSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE)
	lw	a0, 12(a0)
	addi	a2, sp, 8
	add	a2, a2, a1
	lw	a1, 48(sp)
	sw	a0, 0(a2)
	lui	a0, %hi(_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE+8)
	addi	a2, a0, %lo(_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE+8)
	addi	a0, a1, -12
	sw	a2, 12(sp)
	bne	a0, s1, .LBB19_25
.LBB19_22:
	lui	a0, %hi(_ZTVSt15basic_streambufIcSt11char_traitsIcEE+8)
	addi	a0, a0, %lo(_ZTVSt15basic_streambufIcSt11char_traitsIcEE+8)
	sw	a0, 12(sp)
	addi	a0, sp, 40
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 52
	call	_ZNSt8ios_baseD2Ev
	mv	a0, s0
	lw	ra, 204(sp)                     # 4-byte Folded Reload
	lw	s0, 200(sp)                     # 4-byte Folded Reload
	lw	s1, 196(sp)                     # 4-byte Folded Reload
	lw	s2, 192(sp)                     # 4-byte Folded Reload
	lw	s3, 188(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 208
	ret
.LBB19_23:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB19_27
# %bb.24:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB19_28
.LBB19_25:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB19_30
# %bb.26:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB19_31
.LBB19_27:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB19_28:
	bgtz	a2, .LBB19_21
# %bb.29:
	call	_ZdlPv
	j	.LBB19_21
.LBB19_30:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB19_31:
	bgtz	a2, .LBB19_22
# %bb.32:
	call	_ZdlPv
	j	.LBB19_22
.LBB19_33:
.Ltmp387:
	mv	s0, a0
	addi	a0, sp, 4
	call	_ZNSsD2Ev
	j	.LBB19_38
.LBB19_34:
.Ltmp384:
	j	.LBB19_37
.LBB19_35:
.Ltmp381:
	j	.LBB19_37
.LBB19_36:
.Ltmp376:
.LBB19_37:
	mv	s0, a0
.LBB19_38:
	addi	a0, sp, 8
	call	_ZNSt19basic_ostringstreamIcSt11char_traitsIcESaIcEED1Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end19:
	.size	_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE, .Lfunc_end19-_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE,"aG",@progbits,_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE,comdat
	.p2align	2, 0x0
GCC_except_table19:
.Lexception4:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.word	.Lfunc_begin4-.Lfunc_begin4     # >> Call Site 1 <<
	.word	.Ltmp364-.Lfunc_begin4          #   Call between .Lfunc_begin4 and .Ltmp364
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp364-.Lfunc_begin4          # >> Call Site 2 <<
	.word	.Ltmp367-.Ltmp364               #   Call between .Ltmp364 and .Ltmp367
	.word	.Ltmp381-.Lfunc_begin4          #     jumps to .Ltmp381
	.byte	0                               #   On action: cleanup
	.word	.Ltmp374-.Lfunc_begin4          # >> Call Site 3 <<
	.word	.Ltmp373-.Ltmp374               #   Call between .Ltmp374 and .Ltmp373
	.word	.Ltmp376-.Lfunc_begin4          #     jumps to .Ltmp376
	.byte	0                               #   On action: cleanup
	.word	.Ltmp377-.Lfunc_begin4          # >> Call Site 4 <<
	.word	.Ltmp380-.Ltmp377               #   Call between .Ltmp377 and .Ltmp380
	.word	.Ltmp381-.Lfunc_begin4          #     jumps to .Ltmp381
	.byte	0                               #   On action: cleanup
	.word	.Ltmp382-.Lfunc_begin4          # >> Call Site 5 <<
	.word	.Ltmp383-.Ltmp382               #   Call between .Ltmp382 and .Ltmp383
	.word	.Ltmp384-.Lfunc_begin4          #     jumps to .Ltmp384
	.byte	0                               #   On action: cleanup
	.word	.Ltmp385-.Lfunc_begin4          # >> Call Site 6 <<
	.word	.Ltmp386-.Ltmp385               #   Call between .Ltmp385 and .Ltmp386
	.word	.Ltmp387-.Lfunc_begin4          #     jumps to .Ltmp387
	.byte	0                               #   On action: cleanup
	.word	.Ltmp386-.Lfunc_begin4          # >> Call Site 7 <<
	.word	.Lfunc_end19-.Ltmp386           #   Call between .Ltmp386 and .Lfunc_end19
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end4:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZSt4stodRKSsPj,"axG",@progbits,_ZSt4stodRKSsPj,comdat
	.weak	_ZSt4stodRKSsPj                 # -- Begin function _ZSt4stodRKSsPj
	.p2align	1
	.type	_ZSt4stodRKSsPj,@function
_ZSt4stodRKSsPj:                        # @_ZSt4stodRKSsPj
.Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception5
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
	lw	s1, 0(a0)
	mv	s2, a1
	call	__errno_location
	mv	s0, a0
	lw	s3, 0(a0)
	sw	zero, 0(a0)
	addi	a1, sp, 8
	mv	a0, s1
	call	strtod
	lw	a2, 8(sp)
	beq	a2, s1, .LBB20_7
# %bb.1:
	lw	a3, 0(s0)
	li	a4, 34
	beq	a3, a4, .LBB20_9
# %bb.2:
	beqz	s2, .LBB20_4
# %bb.3:
	sub	a2, a2, s1
	sw	a2, 0(s2)
	lw	a3, 0(s0)
.LBB20_4:
	bnez	a3, .LBB20_6
# %bb.5:
	sw	s3, 0(s0)
.LBB20_6:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB20_7:
.Ltmp390:
	lui	a0, %hi(.L.str.38)
	addi	a0, a0, %lo(.L.str.38)
	call	_ZSt24__throw_invalid_argumentPKc
.Ltmp391:
# %bb.8:
.LBB20_9:
.Ltmp388:
	lui	a0, %hi(.L.str.38)
	addi	a0, a0, %lo(.L.str.38)
	call	_ZSt20__throw_out_of_rangePKc
.Ltmp389:
# %bb.10:
.LBB20_11:
.Ltmp392:
	lw	a1, 0(s0)
	bnez	a1, .LBB20_13
# %bb.12:
	sw	s3, 0(s0)
.LBB20_13:
	call	_Unwind_Resume
.Lfunc_end20:
	.size	_ZSt4stodRKSsPj, .Lfunc_end20-_ZSt4stodRKSsPj
	.cfi_endproc
	.section	.gcc_except_table._ZSt4stodRKSsPj,"aG",@progbits,_ZSt4stodRKSsPj,comdat
	.p2align	2, 0x0
GCC_except_table20:
.Lexception5:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.word	.Ltmp390-.Lfunc_begin5          # >> Call Site 1 <<
	.word	.Ltmp389-.Ltmp390               #   Call between .Ltmp390 and .Ltmp389
	.word	.Ltmp392-.Lfunc_begin5          #     jumps to .Ltmp392
	.byte	0                               #   On action: cleanup
	.word	.Ltmp389-.Lfunc_begin5          # >> Call Site 2 <<
	.word	.Lfunc_end20-.Ltmp389           #   Call between .Ltmp389 and .Lfunc_end20
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end5:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt6bitsetILj5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_,"axG",@progbits,_ZNSt6bitsetILj5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_,comdat
	.weak	_ZNSt6bitsetILj5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_ # -- Begin function _ZNSt6bitsetILj5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
	.p2align	1
	.type	_ZNSt6bitsetILj5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_,@function
_ZNSt6bitsetILj5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_: # @_ZNSt6bitsetILj5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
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
	li	a5, -1
	sw	zero, 0(a0)
	beq	a2, a5, .LBB21_2
# %bb.1:
	bnez	a2, .LBB21_3
	j	.LBB21_10
.LBB21_2:
	mv	s2, a0
	mv	a0, a1
	mv	s1, a4
	mv	s0, a3
	mv	s3, a1
	call	strlen
	mv	a1, s3
	mv	a3, s0
	mv	a4, s1
	mv	a2, a0
	mv	a0, s2
	beqz	a2, .LBB21_10
.LBB21_3:
	li	a5, 5
	bltu	a2, a5, .LBB21_5
# %bb.4:
	li	a2, 5
.LBB21_5:
	li	s1, 0
	addi	a2, a2, 31
	li	a6, 31
	li	a7, 1
	j	.LBB21_7
.LBB21_6:                               #   in Loop: Header=BB21_7 Depth=1
	addi	a2, a2, -1
	addi	a1, a1, 1
	beq	a2, a6, .LBB21_10
.LBB21_7:                               # =>This Inner Loop Header: Depth=1
	lbu	s0, 0(a1)
	beq	s0, a3, .LBB21_6
# %bb.8:                                #   in Loop: Header=BB21_7 Depth=1
	bne	s0, a4, .LBB21_11
# %bb.9:                                #   in Loop: Header=BB21_7 Depth=1
	sll	a5, a7, a2
	or	s1, s1, a5
	sw	s1, 0(a0)
	j	.LBB21_6
.LBB21_10:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB21_11:
	lui	a0, %hi(.L.str.49)
	addi	a0, a0, %lo(.L.str.49)
	call	_ZSt24__throw_invalid_argumentPKc
.Lfunc_end21:
	.size	_ZNSt6bitsetILj5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_, .Lfunc_end21-_ZNSt6bitsetILj5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNKSt6bitsetILj5EE9to_stringEv,"axG",@progbits,_ZNKSt6bitsetILj5EE9to_stringEv,comdat
	.weak	_ZNKSt6bitsetILj5EE9to_stringEv # -- Begin function _ZNKSt6bitsetILj5EE9to_stringEv
	.p2align	1
	.type	_ZNKSt6bitsetILj5EE9to_stringEv,@function
_ZNKSt6bitsetILj5EE9to_stringEv:        # @_ZNKSt6bitsetILj5EE9to_stringEv
.Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception6
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	mv	s0, a0
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	sw	a0, 0(s0)
.Ltmp393:
	li	a2, 48
	li	a3, 49
	mv	a0, a1
	mv	a1, s0
	call	_ZNKSt6bitsetILj5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_
.Ltmp394:
# %bb.1:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB22_2:
.Ltmp395:
	mv	s1, a0
	mv	a0, s0
	call	_ZNSsD2Ev
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end22:
	.size	_ZNKSt6bitsetILj5EE9to_stringEv, .Lfunc_end22-_ZNKSt6bitsetILj5EE9to_stringEv
	.cfi_endproc
	.section	.gcc_except_table._ZNKSt6bitsetILj5EE9to_stringEv,"aG",@progbits,_ZNKSt6bitsetILj5EE9to_stringEv,comdat
	.p2align	2, 0x0
GCC_except_table22:
.Lexception6:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.word	.Ltmp393-.Lfunc_begin6          # >> Call Site 1 <<
	.word	.Ltmp394-.Ltmp393               #   Call between .Ltmp393 and .Ltmp394
	.word	.Ltmp395-.Lfunc_begin6          #     jumps to .Ltmp395
	.byte	0                               #   On action: cleanup
	.word	.Ltmp394-.Lfunc_begin6          # >> Call Site 2 <<
	.word	.Lfunc_end22-.Ltmp394           #   Call between .Ltmp394 and .Lfunc_end22
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end6:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZSteqIDiSt11char_traitsIDiESaIDiEEbRKSbIT_T0_T1_EPKS3_,"axG",@progbits,_ZSteqIDiSt11char_traitsIDiESaIDiEEbRKSbIT_T0_T1_EPKS3_,comdat
	.weak	_ZSteqIDiSt11char_traitsIDiESaIDiEEbRKSbIT_T0_T1_EPKS3_ # -- Begin function _ZSteqIDiSt11char_traitsIDiESaIDiEEbRKSbIT_T0_T1_EPKS3_
	.p2align	1
	.type	_ZSteqIDiSt11char_traitsIDiESaIDiEEbRKSbIT_T0_T1_EPKS3_,@function
_ZSteqIDiSt11char_traitsIDiESaIDiEEbRKSbIT_T0_T1_EPKS3_: # @_ZSteqIDiSt11char_traitsIDiESaIDiEEbRKSbIT_T0_T1_EPKS3_
	.cfi_startproc
# %bb.0:
	lw	a2, 0(a0)
	lw	a0, -12(a2)
	addi	a3, a0, 1
	mv	a4, a1
.LBB23_1:                               # =>This Inner Loop Header: Depth=1
	lw	a5, 0(a4)
	addi	a3, a3, -1
	addi	a4, a4, 4
	bnez	a5, .LBB23_1
# %bb.2:
	beqz	a3, .LBB23_4
# %bb.3:
	li	a0, 0
	ret
.LBB23_4:
	beqz	a0, .LBB23_9
# %bb.5:
	addi	a3, a0, -1
.LBB23_6:                               # =>This Inner Loop Header: Depth=1
	lw	a4, 0(a2)
	lw	a5, 0(a1)
	xor	a0, a5, a4
	seqz	a0, a0
	bne	a5, a4, .LBB23_8
# %bb.7:                                #   in Loop: Header=BB23_6 Depth=1
	snez	a4, a3
	addi	a3, a3, -1
	addi	a1, a1, 4
	addi	a2, a2, 4
	bnez	a4, .LBB23_6
.LBB23_8:
	ret
.LBB23_9:
	li	a0, 1
	ret
.Lfunc_end23:
	.size	_ZSteqIDiSt11char_traitsIDiESaIDiEEbRKSbIT_T0_T1_EPKS3_, .Lfunc_end23-_ZSteqIDiSt11char_traitsIDiESaIDiEEbRKSbIT_T0_T1_EPKS3_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSbIDiSt11char_traitsIDiESaIDiEEC2EjDiRKS1_,"axG",@progbits,_ZNSbIDiSt11char_traitsIDiESaIDiEEC2EjDiRKS1_,comdat
	.weak	_ZNSbIDiSt11char_traitsIDiESaIDiEEC2EjDiRKS1_ # -- Begin function _ZNSbIDiSt11char_traitsIDiESaIDiEEC2EjDiRKS1_
	.p2align	1
	.type	_ZNSbIDiSt11char_traitsIDiESaIDiEEC2EjDiRKS1_,@function
_ZNSbIDiSt11char_traitsIDiESaIDiEEC2EjDiRKS1_: # @_ZNSbIDiSt11char_traitsIDiESaIDiEEC2EjDiRKS1_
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
	beqz	a1, .LBB24_6
# %bb.1:
	mv	s1, a1
	lui	a0, 65536
	addi	a0, a0, -1
	bgeu	a1, a0, .LBB24_15
# %bb.2:
	mv	s0, a2
	li	a1, 1017
	slli	a0, s1, 2
	bltu	s1, a1, .LBB24_7
# %bb.3:
	addi	a0, a0, 32
	lui	a1, 1
	addi	a2, a1, -4
	and	a0, a0, a2
	sub	a1, a1, a0
	srli	a1, a1, 2
	add	s3, a1, s1
	lui	a0, 65536
	addi	a0, a0, -2
	bltu	s3, a0, .LBB24_5
# %bb.4:
	mv	s3, a0
.LBB24_5:
	slli	a0, s3, 2
	j	.LBB24_8
.LBB24_6:
	lui	a0, %hi(_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE+12)
	addi	a1, a0, %lo(_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE+12)
	j	.LBB24_13
.LBB24_7:
	mv	s3, s1
.LBB24_8:
	addi	a0, a0, 16
	call	_Znwj
	sw	s3, 4(a0)
	sw	zero, 8(a0)
	li	a2, 1
	addi	a1, a0, 12
	bne	s1, a2, .LBB24_10
# %bb.9:
	sw	s0, 0(a1)
	j	.LBB24_12
.LBB24_10:
	mv	a2, a1
	mv	a3, s1
.LBB24_11:                              # =>This Inner Loop Header: Depth=1
	sw	s0, 0(a2)
	addi	a3, a3, -1
	addi	a2, a2, 4
	bnez	a3, .LBB24_11
.LBB24_12:
	lui	a2, %hi(_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE)
	bne	a0, a2, .LBB24_14
.LBB24_13:
	sw	a1, 0(s2)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB24_14:
	sw	zero, 8(a0)
	sw	s1, 0(a0)
	slli	s1, s1, 2
	add	s1, s1, a1
	sw	zero, 0(s1)
	j	.LBB24_13
.LBB24_15:
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end24:
	.size	_ZNSbIDiSt11char_traitsIDiESaIDiEEC2EjDiRKS1_, .Lfunc_end24-_ZNSbIDiSt11char_traitsIDiESaIDiEEC2EjDiRKS1_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev,"axG",@progbits,_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev,comdat
	.weak	_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev # -- Begin function _ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev
	.p2align	1
	.type	_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev,@function
_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev: # @_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev
	.cfi_startproc
# %bb.0:
	lw	a1, 0(a0)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE)
	bne	a0, a2, .LBB25_2
.LBB25_1:
	ret
.LBB25_2:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB25_4
# %bb.3:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB25_5
.LBB25_4:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB25_5:
	bgtz	a2, .LBB25_1
# %bb.6:
	tail	_ZdlPv
.Lfunc_end25:
	.size	_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev, .Lfunc_end25-_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev,"axG",@progbits,_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev,comdat
	.weak	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev # -- Begin function _ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
	.p2align	1
	.type	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev,@function
_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev: # @_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
	.cfi_startproc
# %bb.0:
	lw	a1, 0(a0)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE)
	bne	a0, a2, .LBB26_2
.LBB26_1:
	ret
.LBB26_2:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB26_4
# %bb.3:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB26_5
.LBB26_4:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB26_5:
	bgtz	a2, .LBB26_1
# %bb.6:
	tail	_ZdlPv
.Lfunc_end26:
	.size	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev, .Lfunc_end26-_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_,"axG",@progbits,_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_,comdat
	.weak	_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_ # -- Begin function _ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_
	.p2align	1
	.type	_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_,@function
_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_: # @_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_
.Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception7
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
	mv	s0, a1
	mv	s2, a0
	li	a0, 8
	call	__cxa_allocate_exception
	mv	s1, a0
	lui	a0, %hi(_ZTISt13runtime_error)
	addi	a1, a0, %lo(_ZTISt13runtime_error)
	lui	a0, %hi(_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv)
	addi	a2, a0, %lo(_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv)
	mv	a0, s1
	call	__cxa_init_primary_exception
	lw	a0, 4(s0)
	lui	a1, %hi(_ZTVSt13runtime_error+8)
	addi	a1, a1, %lo(_ZTVSt13runtime_error+8)
	sw	a1, 0(s1)
	lw	a1, -4(a0)
	addi	a2, a0, -12
	bltz	a1, .LBB27_4
# %bb.1:
	lui	a3, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a3, a3, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	beq	a2, a3, .LBB27_5
# %bb.2:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB27_7
# %bb.3:
	addi	a1, a1, 1
	sw	a1, -4(a0)
	j	.LBB27_5
.LBB27_4:
.Ltmp396:
	addi	a1, sp, 15
	mv	a0, a2
	li	a2, 0
	call	_ZNSs4_Rep8_M_cloneERKSaIcEj
.Ltmp397:
.LBB27_5:
	sw	a0, 4(s1)
	mv	a0, s2
	mv	a1, s1
	call	_ZNSt15__exception_ptr13exception_ptrC1EPv
.LBB27_6:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB27_7:
	addi	a1, a0, -4
	li	a2, 1
	amoadd.w.aqrl	zero, a2, (a1)
	j	.LBB27_5
.LBB27_8:
.Ltmp398:
	mv	s0, a0
	mv	a0, s1
	call	_ZNSt9exceptionD2Ev
	mv	a0, s0
	call	__cxa_begin_catch
	mv	a0, s1
	call	__cxa_free_exception
	mv	a0, s2
	call	_ZSt17current_exceptionv
.Ltmp399:
	call	__cxa_end_catch
.Ltmp400:
	j	.LBB27_6
.LBB27_9:
.Ltmp401:
	call	__clang_call_terminate
.Lfunc_end27:
	.size	_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_, .Lfunc_end27-_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_
	.cfi_endproc
	.section	.gcc_except_table._ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_,"aG",@progbits,_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_,comdat
	.p2align	2, 0x0
GCC_except_table27:
.Lexception7:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end7-.Lcst_begin7
.Lcst_begin7:
	.word	.Lfunc_begin7-.Lfunc_begin7     # >> Call Site 1 <<
	.word	.Ltmp396-.Lfunc_begin7          #   Call between .Lfunc_begin7 and .Ltmp396
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp396-.Lfunc_begin7          # >> Call Site 2 <<
	.word	.Ltmp397-.Ltmp396               #   Call between .Ltmp396 and .Ltmp397
	.word	.Ltmp398-.Lfunc_begin7          #     jumps to .Ltmp398
	.byte	1                               #   On action: 1
	.word	.Ltmp397-.Lfunc_begin7          # >> Call Site 3 <<
	.word	.Ltmp399-.Ltmp397               #   Call between .Ltmp397 and .Ltmp399
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp399-.Lfunc_begin7          # >> Call Site 4 <<
	.word	.Ltmp400-.Ltmp399               #   Call between .Ltmp399 and .Ltmp400
	.word	.Ltmp401-.Lfunc_begin7          #     jumps to .Ltmp401
	.byte	1                               #   On action: 1
.Lcst_end7:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase1:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_
	.type	_ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_,@function
_ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_: # @"_ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_"
.Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception8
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
	mv	s2, a0
	sw	zero, 0(sp)
	sw	zero, 4(sp)
.Ltmp402:
	li	a0, 40
	call	_Znwj
.Ltmp403:
# %bb.1:
	mv	s1, a0
	li	a0, 1
	sw	a0, 4(s1)
	sw	a0, 8(s1)
	lui	a0, %hi(_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE+8)
	addi	a0, a0, %lo(_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE+8)
	sw	a0, 0(s1)
	addi	s4, s1, 12
	sw	zero, 16(s1)
	sw	zero, 20(s1)
	sb	zero, 24(s1)
	sw	zero, 28(s1)
	lui	a0, %hi(_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE+8)
	addi	a0, a0, %lo(_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE+8)
	sw	a0, 12(s1)
.Ltmp405:
	li	a0, 8
	call	_Znwj
.Ltmp406:
# %bb.2:
	mv	s0, a0
	sw	zero, 4(a0)
	sw	zero, 0(a0)
.Ltmp408:
	call	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp409:
# %bb.3:
	lui	a0, %hi(_ZTVNSt13__future_base7_ResultIvEE+8)
	addi	a0, a0, %lo(_ZTVNSt13__future_base7_ResultIvEE+8)
	sw	a0, 0(s0)
	sw	s0, 32(s1)
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	sw	s4, 0(sp)
	sw	s1, 4(sp)
	sw	s4, 0(s2)
	sw	s1, 4(s2)
	beqz	a0, .LBB28_5
# %bb.4:
	lw	a0, 4(s1)
	addi	a0, a0, 1
	sw	a0, 4(s1)
	j	.LBB28_6
.LBB28_5:
	addi	s1, s1, 4
	li	a0, 1
	amoadd.w.aqrl	zero, a0, (s1)
	lw	s4, 0(s2)
	beqz	s4, .LBB28_16
.LBB28_6:
	addi	s4, s4, 12
	andi	a1, s4, -4
	andi	a0, s4, 3
	slli	a2, a0, 3
	li	a0, 255
	sll	a3, a0, a2
	li	a0, 1
	sll	a4, a0, a2
.LBB28_25:                              # =>This Inner Loop Header: Depth=1
	lr.w.aqrl	a5, (a1)
	mv	s1, a4
	xor	s1, s1, a5
	and	s1, s1, a3
	xor	s1, s1, a5
	sc.w.rl	s1, s1, (a1)
	bnez	s1, .LBB28_25
# %bb.26:
	srl	a1, a5, a2
	andi	a1, a1, 255
	bnez	a1, .LBB28_17
# %bb.7:
	lw	s0, 4(sp)
	beqz	s0, .LBB28_14
# %bb.8:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB28_10
# %bb.9:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB28_11
	j	.LBB28_14
.LBB28_10:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB28_14
.LBB28_11:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB28_15
# %bb.12:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB28_14
.LBB28_13:
	lw	a0, 0(s0)
	lw	a1, 12(a0)
	mv	a0, s0
	jalr	a1
.LBB28_14:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB28_15:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB28_13
	j	.LBB28_14
.LBB28_16:
	li	a0, 3
.LBB28_17:
.Ltmp411:
	call	_ZSt20__throw_future_errori
.Ltmp412:
# %bb.18:
.LBB28_19:
.Ltmp410:
	mv	s3, a0
	mv	a0, s0
	call	_ZdlPv
	j	.LBB28_21
.LBB28_20:
.Ltmp407:
	mv	s3, a0
.LBB28_21:
	mv	a0, s4
	call	_ZNSt13__future_base13_State_baseV2D2Ev
	mv	a0, s1
	call	_ZdlPv
	j	.LBB28_24
.LBB28_22:
.Ltmp404:
	mv	s3, a0
	j	.LBB28_24
.LBB28_23:
.Ltmp413:
	mv	s3, a0
	mv	a0, s2
	call	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
.LBB28_24:
	mv	a0, sp
	call	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	mv	a0, s3
	call	_Unwind_Resume
.Lfunc_end28:
	.size	_ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_, .Lfunc_end28-_ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table28:
.Lexception8:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end8-.Lcst_begin8
.Lcst_begin8:
	.word	.Ltmp402-.Lfunc_begin8          # >> Call Site 1 <<
	.word	.Ltmp403-.Ltmp402               #   Call between .Ltmp402 and .Ltmp403
	.word	.Ltmp404-.Lfunc_begin8          #     jumps to .Ltmp404
	.byte	0                               #   On action: cleanup
	.word	.Ltmp405-.Lfunc_begin8          # >> Call Site 2 <<
	.word	.Ltmp406-.Ltmp405               #   Call between .Ltmp405 and .Ltmp406
	.word	.Ltmp407-.Lfunc_begin8          #     jumps to .Ltmp407
	.byte	0                               #   On action: cleanup
	.word	.Ltmp408-.Lfunc_begin8          # >> Call Site 3 <<
	.word	.Ltmp409-.Ltmp408               #   Call between .Ltmp408 and .Ltmp409
	.word	.Ltmp410-.Lfunc_begin8          #     jumps to .Ltmp410
	.byte	0                               #   On action: cleanup
	.word	.Ltmp409-.Lfunc_begin8          # >> Call Site 4 <<
	.word	.Ltmp411-.Ltmp409               #   Call between .Ltmp409 and .Ltmp411
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp411-.Lfunc_begin8          # >> Call Site 5 <<
	.word	.Ltmp412-.Ltmp411               #   Call between .Ltmp411 and .Ltmp412
	.word	.Ltmp413-.Lfunc_begin8          #     jumps to .Ltmp413
	.byte	0                               #   On action: cleanup
	.word	.Ltmp412-.Lfunc_begin8          # >> Call Site 6 <<
	.word	.Lfunc_end28-.Ltmp412           #   Call between .Ltmp412 and .Lfunc_end28
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end8:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt6futureIvE3getEv,"axG",@progbits,_ZNSt6futureIvE3getEv,comdat
	.weak	_ZNSt6futureIvE3getEv           # -- Begin function _ZNSt6futureIvE3getEv
	.p2align	1
	.type	_ZNSt6futureIvE3getEv,@function
_ZNSt6futureIvE3getEv:                  # @_ZNSt6futureIvE3getEv
.Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception9
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	mv	s1, a0
	sw	a0, 0(sp)
.Ltmp414:
	call	_ZNKSt14__basic_futureIvE13_M_get_resultEv
.Ltmp415:
# %bb.1:
	lw	s0, 4(s1)
	sw	zero, 0(s1)
	sw	zero, 4(s1)
	beqz	s0, .LBB29_9
# %bb.2:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB29_4
# %bb.3:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB29_5
	j	.LBB29_9
.LBB29_4:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB29_9
.LBB29_5:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB29_8
# %bb.6:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB29_9
.LBB29_7:
	lw	a0, 0(s0)
	lw	a5, 12(a0)
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	jr	a5
.LBB29_8:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB29_7
.LBB29_9:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB29_10:
.Ltmp416:
	mv	s0, a0
	mv	a0, sp
	call	_ZNSt14__basic_futureIvE6_ResetD2Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end29:
	.size	_ZNSt6futureIvE3getEv, .Lfunc_end29-_ZNSt6futureIvE3getEv
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6futureIvE3getEv,"aG",@progbits,_ZNSt6futureIvE3getEv,comdat
	.p2align	2, 0x0
GCC_except_table29:
.Lexception9:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end9-.Lcst_begin9
.Lcst_begin9:
	.word	.Ltmp414-.Lfunc_begin9          # >> Call Site 1 <<
	.word	.Ltmp415-.Ltmp414               #   Call between .Ltmp414 and .Ltmp415
	.word	.Ltmp416-.Lfunc_begin9          #     jumps to .Ltmp416
	.byte	0                               #   On action: cleanup
	.word	.Ltmp415-.Lfunc_begin9          # >> Call Site 2 <<
	.word	.Lfunc_end29-.Ltmp415           #   Call between .Ltmp415 and .Lfunc_end29
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end9:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt14__basic_futureIvED2Ev,"axG",@progbits,_ZNSt14__basic_futureIvED2Ev,comdat
	.weak	_ZNSt14__basic_futureIvED2Ev    # -- Begin function _ZNSt14__basic_futureIvED2Ev
	.p2align	1
	.type	_ZNSt14__basic_futureIvED2Ev,@function
_ZNSt14__basic_futureIvED2Ev:           # @_ZNSt14__basic_futureIvED2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	s0, 4(a0)
	beqz	s0, .LBB30_8
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB30_3
# %bb.2:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB30_4
	j	.LBB30_8
.LBB30_3:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB30_8
.LBB30_4:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB30_7
# %bb.5:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB30_8
.LBB30_6:
	lw	a0, 0(s0)
	lw	a5, 12(a0)
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	jr	a5
.LBB30_7:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB30_6
.LBB30_8:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end30:
	.size	_ZNSt14__basic_futureIvED2Ev, .Lfunc_end30-_ZNSt14__basic_futureIvED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev,"axG",@progbits,_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev,comdat
	.weak	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev # -- Begin function _ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev
	.p2align	1
	.type	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev,@function
_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev: # @_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev
.Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception10
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	mv	s0, a0
	li	a0, 20
	call	_Znwj
	mv	s1, a0
.Ltmp417:
	li	a1, 0
	call	_ZNSt7codecvtIwc11__mbstate_tEC2Ej
.Ltmp418:
# %bb.1:
	lui	a0, 272
	addi	a0, a0, -1
	sw	a0, 12(s1)
	sw	zero, 16(s1)
	lui	a0, %hi(_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE+8)
	addi	a0, a0, %lo(_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE+8)
	sw	a0, 0(s1)
	sw	s1, 0(s0)
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	sw	a0, 4(s0)
	lui	a0, %hi(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE+12)
	addi	a0, a0, %lo(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE+12)
	sw	a0, 8(s0)
	sw	zero, 12(s0)
	sw	zero, 16(s0)
	sw	zero, 20(s0)
	sh	zero, 24(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB31_2:
.Ltmp419:
	mv	s0, a0
	mv	a0, s1
	call	_ZdlPv
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end31:
	.size	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev, .Lfunc_end31-_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev,"aG",@progbits,_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev,comdat
	.p2align	2, 0x0
GCC_except_table31:
.Lexception10:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end10-.Lcst_begin10
.Lcst_begin10:
	.word	.Lfunc_begin10-.Lfunc_begin10   # >> Call Site 1 <<
	.word	.Ltmp417-.Lfunc_begin10         #   Call between .Lfunc_begin10 and .Ltmp417
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp417-.Lfunc_begin10         # >> Call Site 2 <<
	.word	.Ltmp418-.Ltmp417               #   Call between .Ltmp417 and .Ltmp418
	.word	.Ltmp419-.Lfunc_begin10         #     jumps to .Ltmp419
	.byte	0                               #   On action: cleanup
	.word	.Ltmp418-.Lfunc_begin10         # >> Call Site 3 <<
	.word	.Lfunc_end31-.Ltmp418           #   Call between .Ltmp418 and .Lfunc_end31
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end10:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKw,"axG",@progbits,_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKw,comdat
	.weak	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKw # -- Begin function _ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKw
	.p2align	1
	.type	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKw,@function
_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKw: # @_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKw
	.cfi_startproc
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
	mv	s0, a2
	mv	s2, a1
	mv	s1, a0
	mv	a0, a2
	call	wcslen
	slli	a0, a0, 2
	add	a3, s0, a0
	mv	a0, s1
	mv	a1, s2
	mv	a2, s0
	call	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end32:
	.size	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKw, .Lfunc_end32-_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKw
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKc,"axG",@progbits,_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKc,comdat
	.weak	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKc # -- Begin function _ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKc
	.p2align	1
	.type	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKc,@function
_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKc: # @_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKc
	.cfi_startproc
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
	mv	s0, a2
	mv	s2, a1
	mv	s1, a0
	mv	a0, a2
	call	strlen
	add	a3, s0, a0
	mv	a0, s1
	mv	a1, s2
	mv	a2, s0
	call	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end33:
	.size	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKc, .Lfunc_end33-_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKc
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
	bne	a0, a2, .LBB34_2
.LBB34_1:
	ret
.LBB34_2:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB34_4
# %bb.3:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB34_5
.LBB34_4:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB34_5:
	bgtz	a2, .LBB34_1
# %bb.6:
	tail	_ZdlPv
.Lfunc_end34:
	.size	_ZNSbIwSt11char_traitsIwESaIwEED2Ev, .Lfunc_end34-_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev,"axG",@progbits,_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev,comdat
	.weak	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev # -- Begin function _ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev
	.p2align	1
	.type	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev,@function
_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev: # @_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	a2, 8(a0)
	addi	a1, a2, -12
	lui	a3, %hi(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	addi	a3, a3, %lo(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	bne	a1, a3, .LBB35_5
.LBB35_1:
	lw	a2, 4(a0)
	addi	a1, a2, -12
	lui	a3, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a3, a3, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a1, a3, .LBB35_7
.LBB35_2:
	lw	a0, 0(a0)
	beqz	a0, .LBB35_4
# %bb.3:
	lw	a1, 0(a0)
	lw	a5, 4(a1)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	jr	a5
.LBB35_4:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB35_5:
	lui	a3, %hi(__libc_single_threaded)
	lbu	a3, %lo(__libc_single_threaded)(a3)
	beqz	a3, .LBB35_9
# %bb.6:
	lw	a3, -4(a2)
	addi	a4, a3, -1
	sw	a4, -4(a2)
	j	.LBB35_10
.LBB35_7:
	lui	a3, %hi(__libc_single_threaded)
	lbu	a3, %lo(__libc_single_threaded)(a3)
	beqz	a3, .LBB35_12
# %bb.8:
	lw	a3, -4(a2)
	addi	a4, a3, -1
	sw	a4, -4(a2)
	j	.LBB35_13
.LBB35_9:
	addi	a2, a2, -4
	li	a3, -1
	amoadd.w.aqrl	a3, a3, (a2)
.LBB35_10:
	bgtz	a3, .LBB35_1
# %bb.11:
	mv	s0, a0
	mv	a0, a1
	call	_ZdlPv
	mv	a0, s0
	j	.LBB35_1
.LBB35_12:
	addi	a2, a2, -4
	li	a3, -1
	amoadd.w.aqrl	a3, a3, (a2)
.LBB35_13:
	bgtz	a3, .LBB35_2
# %bb.14:
	mv	s0, a0
	mv	a0, a1
	call	_ZdlPv
	mv	a0, s0
	j	.LBB35_2
.Lfunc_end35:
	.size	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev, .Lfunc_end35-_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZN3CatD0Ev,"axG",@progbits,_ZN3CatD0Ev,comdat
	.weak	_ZN3CatD0Ev                     # -- Begin function _ZN3CatD0Ev
	.p2align	1
	.type	_ZN3CatD0Ev,@function
_ZN3CatD0Ev:                            # @_ZN3CatD0Ev
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt3_V214error_categoryD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end36:
	.size	_ZN3CatD0Ev, .Lfunc_end36-_ZN3CatD0Ev
                                        # -- End function
	.section	.text._ZNK3Cat4nameEv,"axG",@progbits,_ZNK3Cat4nameEv,comdat
	.weak	_ZNK3Cat4nameEv                 # -- Begin function _ZNK3Cat4nameEv
	.p2align	1
	.type	_ZNK3Cat4nameEv,@function
_ZNK3Cat4nameEv:                        # @_ZNK3Cat4nameEv
# %bb.0:
	lui	a0, %hi(.L.str.54)
	addi	a0, a0, %lo(.L.str.54)
	ret
.Lfunc_end37:
	.size	_ZNK3Cat4nameEv, .Lfunc_end37-_ZNK3Cat4nameEv
                                        # -- End function
	.section	.text._ZNK3Cat7messageEi,"axG",@progbits,_ZNK3Cat7messageEi,comdat
	.weak	_ZNK3Cat7messageEi              # -- Begin function _ZNK3Cat7messageEi
	.p2align	1
	.type	_ZNK3Cat7messageEi,@function
_ZNK3Cat7messageEi:                     # @_ZNK3Cat7messageEi
.Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception11
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	a1, a2
	mv	s0, a0
	addi	a0, sp, 4
	call	_ZSt9to_stringi
.Ltmp420:
	lui	a0, %hi(.L.str.55)
	addi	a2, a0, %lo(.L.str.55)
	addi	a0, sp, 4
	li	a3, 5
	li	a1, 0
	call	_ZNSs6insertEjPKcj
.Ltmp421:
# %bb.1:
	lw	a2, 0(a0)
	lui	a1, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a3, a1, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a1, a3, 12
	sw	a1, 0(a0)
	lw	a1, 4(sp)
	addi	a0, a1, -12
	sw	a2, 0(s0)
	bne	a0, a3, .LBB38_3
.LBB38_2:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB38_3:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB38_5
# %bb.4:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB38_6
.LBB38_5:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB38_6:
	bgtz	a2, .LBB38_2
# %bb.7:
	call	_ZdlPv
	j	.LBB38_2
.LBB38_8:
.Ltmp422:
	mv	s0, a0
	addi	a0, sp, 4
	call	_ZNSsD2Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end38:
	.size	_ZNK3Cat7messageEi, .Lfunc_end38-_ZNK3Cat7messageEi
	.cfi_endproc
	.section	.gcc_except_table._ZNK3Cat7messageEi,"aG",@progbits,_ZNK3Cat7messageEi,comdat
	.p2align	2, 0x0
GCC_except_table38:
.Lexception11:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end11-.Lcst_begin11
.Lcst_begin11:
	.word	.Lfunc_begin11-.Lfunc_begin11   # >> Call Site 1 <<
	.word	.Ltmp420-.Lfunc_begin11         #   Call between .Lfunc_begin11 and .Ltmp420
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp420-.Lfunc_begin11         # >> Call Site 2 <<
	.word	.Ltmp421-.Ltmp420               #   Call between .Ltmp420 and .Ltmp421
	.word	.Ltmp422-.Lfunc_begin11         #     jumps to .Ltmp422
	.byte	0                               #   On action: cleanup
	.word	.Ltmp421-.Lfunc_begin11         # >> Call Site 3 <<
	.word	.Lfunc_end38-.Ltmp421           #   Call between .Ltmp421 and .Lfunc_end38
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end11:
	.p2align	2, 0x0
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
	bgeu	a2, a0, .LBB39_18
# %bb.1:
	lw	a0, 4(s1)
	slli	s0, a0, 1
	bltu	a2, s0, .LBB39_3
# %bb.2:
	mv	s0, a2
.LBB39_3:
	bltu	a0, a2, .LBB39_5
# %bb.4:
	mv	s0, a2
.LBB39_5:
	srli	a1, s0, 2
	li	a2, 1017
	bltu	a1, a2, .LBB39_9
# %bb.6:
	bgeu	a0, s0, .LBB39_9
# %bb.7:
	addi	a0, s0, 29
	slli	a0, a0, 20
	srli	a0, a0, 20
	lui	a1, 1
	add	a1, a1, s0
	sub	s0, a1, a0
	lui	a0, 262144
	addi	a0, a0, -4
	bltu	s0, a0, .LBB39_9
# %bb.8:
	mv	s0, a0
.LBB39_9:
	addi	a0, s0, 13
	bltz	a0, .LBB39_16
# %bb.10:
	call	_Znwj
	sw	s0, 4(a0)
	sw	zero, 8(a0)
	addi	s2, a0, 12
	beqz	s3, .LBB39_14
# %bb.11:
	li	a2, 1
	addi	s1, s1, 12
	bne	s3, a2, .LBB39_13
# %bb.12:
	lbu	a2, 0(s1)
	sb	a2, 0(s2)
	j	.LBB39_14
.LBB39_13:
	mv	s0, a0
	mv	a0, s2
	mv	a1, s1
	mv	a2, s3
	call	memcpy
	mv	a0, s0
.LBB39_14:
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, a2, .LBB39_17
.LBB39_15:
	mv	a0, s2
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB39_16:
	call	_ZSt17__throw_bad_allocv
.LBB39_17:
	sw	zero, 8(a0)
	sw	s3, 0(a0)
	add	a0, a0, s3
	sb	zero, 12(a0)
	j	.LBB39_15
.LBB39_18:
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end39:
	.size	_ZNSs4_Rep8_M_cloneERKSaIcEj, .Lfunc_end39-_ZNSs4_Rep8_M_cloneERKSaIcEj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSs6insertEjPKcj,"axG",@progbits,_ZNSs6insertEjPKcj,comdat
	.weak	_ZNSs6insertEjPKcj              # -- Begin function _ZNSs6insertEjPKcj
	.p2align	1
	.type	_ZNSs6insertEjPKcj,@function
_ZNSs6insertEjPKcj:                     # @_ZNSs6insertEjPKcj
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
	lw	a0, 0(a0)
	lw	a4, -12(a0)
	mv	s0, a1
	bltu	a4, a1, .LBB40_31
# %bb.1:
	mv	s3, a3
	lui	a1, 262144
	addi	a1, a1, -4
	sub	a1, a1, a4
	bltu	a1, a3, .LBB40_32
# %bb.2:
	mv	s1, a2
	bltu	a2, a0, .LBB40_6
# %bb.3:
	add	a4, a4, a0
	bltu	a4, s1, .LBB40_6
# %bb.4:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB40_13
# %bb.5:
	lw	a0, -4(a0)
	blez	a0, .LBB40_14
.LBB40_6:
	mv	a0, s2
	mv	a1, s0
	li	a2, 0
	mv	a3, s3
	call	_ZNSs9_M_mutateEjjj
	beqz	s3, .LBB40_12
# %bb.7:
	lw	a0, 0(s2)
	li	a1, 1
	add	a0, a0, s0
	bne	s3, a1, .LBB40_9
# %bb.8:
	lbu	a1, 0(s1)
	sb	a1, 0(a0)
	j	.LBB40_12
.LBB40_9:
	mv	a1, s1
.LBB40_10:
	mv	a2, s3
.LBB40_11:
	call	memcpy
.LBB40_12:
	mv	a0, s2
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB40_13:
	lw	a0, -4(a0)
	fence	r, rw
	bgtz	a0, .LBB40_6
.LBB40_14:
	lw	a0, 0(s2)
	sub	s1, s1, a0
	mv	a0, s2
	mv	a1, s0
	li	a2, 0
	mv	a3, s3
	call	_ZNSs9_M_mutateEjjj
	lw	a0, 0(s2)
	add	a1, a0, s1
	add	a0, a0, s0
	add	a2, a1, s3
	bgeu	a0, a2, .LBB40_19
# %bb.15:
	bge	s1, s0, .LBB40_22
# %bb.16:
	sub	s0, a0, a1
	beqz	s0, .LBB40_26
# %bb.17:
	li	a2, 1
	bne	s0, a2, .LBB40_25
# %bb.18:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	j	.LBB40_26
.LBB40_19:
	beqz	s3, .LBB40_12
# %bb.20:
	li	a2, 1
	bne	s3, a2, .LBB40_10
# %bb.21:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	j	.LBB40_12
.LBB40_22:
	beqz	s3, .LBB40_12
# %bb.23:
	li	a1, 1
	bne	s3, a1, .LBB40_29
# %bb.24:
	lbu	a1, 0(a2)
	sb	a1, 0(a0)
	j	.LBB40_12
.LBB40_25:
	mv	s1, a0
	mv	a2, s0
	call	memcpy
	mv	a0, s1
.LBB40_26:
	sub	a2, s3, s0
	beqz	a2, .LBB40_12
# %bb.27:
	add	s0, s0, a0
	li	a3, 1
	add	a1, a0, s3
	bne	a2, a3, .LBB40_30
# %bb.28:
	lbu	a0, 0(a1)
	sb	a0, 0(s0)
	j	.LBB40_12
.LBB40_29:
	mv	a1, a2
	j	.LBB40_10
.LBB40_30:
	mv	a0, s0
	j	.LBB40_11
.LBB40_31:
	lui	a0, %hi(.L.str.34)
	addi	a0, a0, %lo(.L.str.34)
	lui	a1, %hi(.L.str.33)
	addi	a1, a1, %lo(.L.str.33)
	mv	a2, s0
	mv	a3, a4
	call	_ZSt24__throw_out_of_range_fmtPKcz
.LBB40_32:
	lui	a0, %hi(.L.str.33)
	addi	a0, a0, %lo(.L.str.33)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end40:
	.size	_ZNSs6insertEjPKcj, .Lfunc_end40-_ZNSs6insertEjPKcj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSs9_M_mutateEjjj,"axG",@progbits,_ZNSs9_M_mutateEjjj,comdat
	.weak	_ZNSs9_M_mutateEjjj             # -- Begin function _ZNSs9_M_mutateEjjj
	.p2align	1
	.type	_ZNSs9_M_mutateEjjj,@function
_ZNSs9_M_mutateEjjj:                    # @_ZNSs9_M_mutateEjjj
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
	bltu	a0, s7, .LBB41_4
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB41_22
# %bb.2:
	lw	a0, -4(s1)
	blez	a0, .LBB41_23
.LBB41_3:
	lw	s1, 0(s3)
.LBB41_4:
	lui	a0, 262144
	addi	a0, a0, -3
	bgeu	s7, a0, .LBB41_41
# %bb.5:
	lw	a0, -8(s1)
	slli	s0, a0, 1
	bltu	s7, s0, .LBB41_7
# %bb.6:
	mv	s0, s7
.LBB41_7:
	bltu	a0, s7, .LBB41_9
# %bb.8:
	mv	s0, s7
.LBB41_9:
	srli	a1, s0, 2
	li	a2, 1017
	bltu	a1, a2, .LBB41_13
# %bb.10:
	bgeu	a0, s0, .LBB41_13
# %bb.11:
	addi	a0, s0, 29
	slli	a0, a0, 20
	srli	a0, a0, 20
	lui	a1, 1
	add	a1, a1, s0
	sub	s0, a1, a0
	lui	a0, 262144
	addi	a0, a0, -4
	bltu	s0, a0, .LBB41_13
# %bb.12:
	mv	s0, a0
.LBB41_13:
	addi	a0, s0, 13
	bltz	a0, .LBB41_35
# %bb.14:
	call	_Znwj
	sw	s0, 4(a0)
	sw	zero, 8(a0)
	addi	s6, a0, 12
	beqz	s8, .LBB41_17
# %bb.15:
	li	a1, 1
	bne	s8, a1, .LBB41_18
# %bb.16:
	lbu	a1, 0(s1)
	sb	a1, 0(s6)
.LBB41_17:
	bne	s10, s9, .LBB41_19
	j	.LBB41_29
.LBB41_18:
	mv	s0, a0
	mv	a0, s6
	mv	a1, s1
	mv	a2, s8
	call	memcpy
	mv	a0, s0
	beq	s10, s9, .LBB41_29
.LBB41_19:
	beqz	s2, .LBB41_29
# %bb.20:
	add	a0, a0, s8
	add	a0, a0, s4
	addi	a0, a0, 12
	add	a1, s1, s8
	li	a2, 1
	add	a1, a1, s5
	bne	s2, a2, .LBB41_28
# %bb.21:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	j	.LBB41_29
.LBB41_22:
	lw	a0, -4(s1)
	fence	r, rw
	bgtz	a0, .LBB41_3
.LBB41_23:
	beq	s4, s5, .LBB41_31
# %bb.24:
	beq	s10, s9, .LBB41_31
# %bb.25:
	beqz	s2, .LBB41_31
# %bb.26:
	lw	a0, 0(s3)
	add	a1, a0, s8
	add	a0, a1, s4
	li	a2, 1
	add	a1, a1, s5
	bne	s2, a2, .LBB41_33
# %bb.27:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	j	.LBB41_31
.LBB41_28:
	mv	a2, s2
	call	memcpy
.LBB41_29:
	addi	a0, s1, -12
	lui	a1, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a1, a1, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, a1, .LBB41_36
.LBB41_30:
	sw	s6, 0(s3)
.LBB41_31:
	lw	a0, 0(s3)
	addi	a1, a0, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a1, a2, .LBB41_34
.LBB41_32:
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
.LBB41_33:
	mv	a2, s2
	call	memmove
	j	.LBB41_31
.LBB41_34:
	sw	zero, -4(a0)
	sw	s7, -12(a0)
	add	a0, a0, s7
	sb	zero, 0(a0)
	j	.LBB41_32
.LBB41_35:
	call	_ZSt17__throw_bad_allocv
.LBB41_36:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB41_38
# %bb.37:
	lw	a1, -4(s1)
	addi	a2, a1, -1
	sw	a2, -4(s1)
	j	.LBB41_39
.LBB41_38:
	addi	s1, s1, -4
	li	a1, -1
	amoadd.w.aqrl	a1, a1, (s1)
.LBB41_39:
	bgtz	a1, .LBB41_30
# %bb.40:
	call	_ZdlPv
	j	.LBB41_30
.LBB41_41:
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end41:
	.size	_ZNSs9_M_mutateEjjj, .Lfunc_end41-_ZNSs9_M_mutateEjjj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSs6appendEPKcj,"axG",@progbits,_ZNSs6appendEPKcj,comdat
	.weak	_ZNSs6appendEPKcj               # -- Begin function _ZNSs6appendEPKcj
	.p2align	1
	.type	_ZNSs6appendEPKcj,@function
_ZNSs6appendEPKcj:                      # @_ZNSs6appendEPKcj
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
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	mv	s0, a0
	beqz	a2, .LBB42_29
# %bb.1:
	mv	s1, a2
	lw	a0, 0(s0)
	lw	s2, -12(a0)
	lui	a2, 262144
	addi	a2, a2, -4
	sub	a2, a2, s2
	bltu	a2, s1, .LBB42_41
# %bb.2:
	lw	a2, -8(a0)
	add	s2, s2, s1
	bltu	a2, s2, .LBB42_6
# %bb.3:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB42_5
# %bb.4:
	lw	a2, -4(a0)
	bgtz	a2, .LBB42_6
	j	.LBB42_25
.LBB42_5:
	lw	a2, -4(a0)
	fence	r, rw
	lw	a0, 0(s0)
	blez	a2, .LBB42_25
.LBB42_6:
	bltu	a1, a0, .LBB42_8
# %bb.7:
	lw	a3, -12(a0)
	add	a2, a0, a3
	bgeu	a2, a1, .LBB42_14
.LBB42_8:
	lw	a2, -8(a0)
	bgeu	a2, s2, .LBB42_10
# %bb.9:
	mv	s3, a1
	mv	a2, s2
	j	.LBB42_12
.LBB42_10:
	lui	a3, %hi(__libc_single_threaded)
	lbu	a3, %lo(__libc_single_threaded)(a3)
	beqz	a3, .LBB42_16
# %bb.11:
	mv	s3, a1
	lw	a1, -4(a0)
	blez	a1, .LBB42_17
.LBB42_12:
	lw	a1, -12(a0)
	addi	a0, a0, -12
	sub	a2, a2, a1
	addi	a1, sp, 6
	call	_ZNSs4_Rep8_M_cloneERKSaIcEj
	lw	a3, 0(s0)
	addi	a2, a3, -12
	lui	a1, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a4, a1, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	mv	a1, s3
	bne	a2, a4, .LBB42_31
.LBB42_13:
	sw	a0, 0(s0)
	j	.LBB42_25
.LBB42_14:
	lw	a2, -8(a0)
	sub	s3, a1, a0
	bgeu	a2, s2, .LBB42_18
# %bb.15:
	mv	a2, s2
	j	.LBB42_22
.LBB42_16:
	mv	s3, a1
	lw	a1, -4(a0)
	fence	r, rw
	lw	a0, 0(s0)
	bgtz	a1, .LBB42_12
.LBB42_17:
	mv	a1, s3
	j	.LBB42_25
.LBB42_18:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB42_20
# %bb.19:
	lw	a1, -4(a0)
	bgtz	a1, .LBB42_21
	j	.LBB42_24
.LBB42_20:
	lw	a1, -4(a0)
	fence	r, rw
	lw	a0, 0(s0)
	blez	a1, .LBB42_24
.LBB42_21:
	lw	a3, -12(a0)
.LBB42_22:
	addi	a0, a0, -12
	sub	a2, a2, a3
	addi	a1, sp, 7
	call	_ZNSs4_Rep8_M_cloneERKSaIcEj
	lw	a2, 0(s0)
	addi	a1, a2, -12
	lui	a3, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a3, a3, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a1, a3, .LBB42_36
.LBB42_23:
	sw	a0, 0(s0)
.LBB42_24:
	add	a1, a0, s3
.LBB42_25:
	lw	a2, -12(a0)
	li	a3, 1
	add	a0, a0, a2
	bne	s1, a3, .LBB42_27
# %bb.26:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	j	.LBB42_28
.LBB42_27:
	mv	a2, s1
	call	memcpy
.LBB42_28:
	lw	a0, 0(s0)
	addi	a1, a0, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a1, a2, .LBB42_30
.LBB42_29:
	mv	a0, s0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB42_30:
	sw	zero, -4(a0)
	sw	s2, -12(a0)
	add	a0, a0, s2
	sb	zero, 0(a0)
	j	.LBB42_29
.LBB42_31:
	lui	a4, %hi(__libc_single_threaded)
	lbu	a4, %lo(__libc_single_threaded)(a4)
	beqz	a4, .LBB42_33
# %bb.32:
	lw	a4, -4(a3)
	addi	a5, a4, -1
	sw	a5, -4(a3)
	j	.LBB42_34
.LBB42_33:
	addi	a3, a3, -4
	li	a4, -1
	amoadd.w.aqrl	a4, a4, (a3)
.LBB42_34:
	bgtz	a4, .LBB42_13
# %bb.35:
	mv	s3, a0
	mv	a0, a2
	mv	s4, a1
	call	_ZdlPv
	mv	a1, s4
	mv	a0, s3
	j	.LBB42_13
.LBB42_36:
	mv	s4, a0
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB42_38
# %bb.37:
	lw	a3, -4(a2)
	addi	a0, a3, -1
	sw	a0, -4(a2)
	j	.LBB42_39
.LBB42_38:
	addi	a2, a2, -4
	li	a0, -1
	amoadd.w.aqrl	a3, a0, (a2)
.LBB42_39:
	mv	a0, s4
	bgtz	a3, .LBB42_23
# %bb.40:
	mv	a0, a1
	call	_ZdlPv
	mv	a0, s4
	j	.LBB42_23
.LBB42_41:
	lui	a0, %hi(.L.str.35)
	addi	a0, a0, %lo(.L.str.35)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end42:
	.size	_ZNSs6appendEPKcj, .Lfunc_end42-_ZNSs6appendEPKcj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_jPKS2_PvEjS5_z,"axG",@progbits,_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_jPKS2_PvEjS5_z,comdat
	.weak	_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_jPKS2_PvEjS5_z # -- Begin function _ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_jPKS2_PvEjS5_z
	.p2align	1
	.type	_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_jPKS2_PvEjS5_z,@function
_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_jPKS2_PvEjS5_z: # @_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_jPKS2_PvEjS5_z
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	sw	s5, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -20
	.cfi_offset s0, -24
	.cfi_offset s1, -28
	.cfi_offset s2, -32
	.cfi_offset s3, -36
	.cfi_offset s4, -40
	.cfi_offset s5, -44
	addi	s0, sp, 32
	.cfi_def_cfa s0, 16
	mv	t0, a3
	mv	s1, a1
	mv	s2, a0
	sw	a7, 12(s0)
	sw	a6, 8(s0)
	sw	a5, 4(s0)
	sw	a4, 0(s0)
	addi	a0, a2, 15
	andi	a0, a0, -16
	sub	s3, sp, a0
	mv	sp, s3
	mv	a0, s0
	sw	a0, -32(s0)
	mv	a3, s0
	mv	a0, s3
	mv	a1, a2
	mv	a2, t0
	jalr	s1
	beqz	a0, .LBB43_7
# %bb.1:
	mv	s1, a0
	lui	a0, 262144
	addi	a0, a0, -3
	bgeu	s1, a0, .LBB43_12
# %bb.2:
	srli	a0, s1, 2
	li	a1, 1017
	mv	s4, s1
	bltu	a0, a1, .LBB43_5
# %bb.3:
	addi	a0, s1, 29
	slli	a0, a0, 20
	srli	a0, a0, 20
	lui	a1, 1
	add	a1, a1, s1
	sub	s4, a1, a0
	lui	a0, 262144
	addi	a0, a0, -4
	bltu	s4, a0, .LBB43_5
# %bb.4:
	mv	s4, a0
.LBB43_5:
	addi	a0, s4, 13
	call	_Znwj
	mv	s5, a0
	sw	s4, 4(a0)
	sw	zero, 8(a0)
	li	a0, 1
	addi	s4, s5, 12
	bne	s1, a0, .LBB43_8
# %bb.6:
	lbu	a0, 0(s3)
	sb	a0, 0(s4)
	j	.LBB43_9
.LBB43_7:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	s4, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	j	.LBB43_10
.LBB43_8:
	mv	a0, s4
	mv	a1, s3
	mv	a2, s1
	call	memcpy
.LBB43_9:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	s5, a0, .LBB43_11
.LBB43_10:
	sw	s4, 0(s2)
	addi	sp, s0, -32
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB43_11:
	sw	zero, 8(s5)
	sw	s1, 0(s5)
	add	s1, s1, s4
	sb	zero, 0(s1)
	j	.LBB43_10
.LBB43_12:
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end43:
	.size	_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_jPKS2_PvEjS5_z, .Lfunc_end43-_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_jPKS2_PvEjS5_z
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsj,"axG",@progbits,_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsj,comdat
	.weak	_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsj # -- Begin function _ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsj
	.p2align	1
	.type	_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsj,@function
_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsj: # @_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsj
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
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	mv	s0, a0
	beqz	a2, .LBB44_29
# %bb.1:
	mv	s1, a2
	lw	a0, 0(s0)
	lw	s2, -12(a0)
	lui	a2, 131072
	addi	a2, a2, -2
	sub	a2, a2, s2
	bltu	a2, s1, .LBB44_41
# %bb.2:
	lw	a2, -8(a0)
	add	s2, s2, s1
	bltu	a2, s2, .LBB44_6
# %bb.3:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB44_5
# %bb.4:
	lw	a2, -4(a0)
	bgtz	a2, .LBB44_6
	j	.LBB44_25
.LBB44_5:
	lw	a2, -4(a0)
	fence	r, rw
	lw	a0, 0(s0)
	blez	a2, .LBB44_25
.LBB44_6:
	bltu	a1, a0, .LBB44_8
# %bb.7:
	lw	a3, -12(a0)
	slli	a2, a3, 1
	add	a2, a2, a0
	bgeu	a2, a1, .LBB44_14
.LBB44_8:
	lw	a2, -8(a0)
	bgeu	a2, s2, .LBB44_10
# %bb.9:
	mv	s3, a1
	mv	a2, s2
	j	.LBB44_12
.LBB44_10:
	lui	a3, %hi(__libc_single_threaded)
	lbu	a3, %lo(__libc_single_threaded)(a3)
	beqz	a3, .LBB44_16
# %bb.11:
	mv	s3, a1
	lw	a1, -4(a0)
	blez	a1, .LBB44_17
.LBB44_12:
	lw	a1, -12(a0)
	addi	a0, a0, -12
	sub	a2, a2, a1
	addi	a1, sp, 6
	call	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j
	lw	a3, 0(s0)
	addi	a2, a3, -12
	lui	a1, %hi(_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE)
	addi	a4, a1, %lo(_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE)
	mv	a1, s3
	bne	a2, a4, .LBB44_31
.LBB44_13:
	sw	a0, 0(s0)
	j	.LBB44_25
.LBB44_14:
	lw	a2, -8(a0)
	sub	s3, a1, a0
	bgeu	a2, s2, .LBB44_18
# %bb.15:
	mv	a2, s2
	j	.LBB44_22
.LBB44_16:
	mv	s3, a1
	lw	a1, -4(a0)
	fence	r, rw
	lw	a0, 0(s0)
	bgtz	a1, .LBB44_12
.LBB44_17:
	mv	a1, s3
	j	.LBB44_25
.LBB44_18:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB44_20
# %bb.19:
	lw	a1, -4(a0)
	bgtz	a1, .LBB44_21
	j	.LBB44_24
.LBB44_20:
	lw	a1, -4(a0)
	fence	r, rw
	lw	a0, 0(s0)
	blez	a1, .LBB44_24
.LBB44_21:
	lw	a3, -12(a0)
.LBB44_22:
	addi	a0, a0, -12
	sub	a2, a2, a3
	addi	a1, sp, 7
	call	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j
	lw	a2, 0(s0)
	addi	a1, a2, -12
	lui	a3, %hi(_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE)
	addi	a3, a3, %lo(_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE)
	bne	a1, a3, .LBB44_36
.LBB44_23:
	sw	a0, 0(s0)
.LBB44_24:
	add	a1, a0, s3
.LBB44_25:
	lw	a2, -12(a0)
	slli	a2, a2, 1
	li	a3, 1
	add	a2, a2, a0
	bne	s1, a3, .LBB44_27
# %bb.26:
	lh	a1, 0(a1)
	sh	a1, 0(a2)
	j	.LBB44_28
.LBB44_27:
	slli	s1, s1, 1
	mv	a0, a2
	mv	a2, s1
	call	memcpy
	lw	a0, 0(s0)
.LBB44_28:
	addi	a1, a0, -12
	lui	a2, %hi(_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE)
	bne	a1, a2, .LBB44_30
.LBB44_29:
	mv	a0, s0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB44_30:
	sw	zero, -4(a0)
	sw	s2, -12(a0)
	slli	s2, s2, 1
	add	a0, a0, s2
	sh	zero, 0(a0)
	j	.LBB44_29
.LBB44_31:
	lui	a4, %hi(__libc_single_threaded)
	lbu	a4, %lo(__libc_single_threaded)(a4)
	beqz	a4, .LBB44_33
# %bb.32:
	lw	a4, -4(a3)
	addi	a5, a4, -1
	sw	a5, -4(a3)
	j	.LBB44_34
.LBB44_33:
	addi	a3, a3, -4
	li	a4, -1
	amoadd.w.aqrl	a4, a4, (a3)
.LBB44_34:
	bgtz	a4, .LBB44_13
# %bb.35:
	mv	s3, a0
	mv	a0, a2
	mv	s4, a1
	call	_ZdlPv
	mv	a1, s4
	mv	a0, s3
	j	.LBB44_13
.LBB44_36:
	mv	s4, a0
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB44_38
# %bb.37:
	lw	a3, -4(a2)
	addi	a0, a3, -1
	sw	a0, -4(a2)
	j	.LBB44_39
.LBB44_38:
	addi	a2, a2, -4
	li	a0, -1
	amoadd.w.aqrl	a3, a0, (a2)
.LBB44_39:
	mv	a0, s4
	bgtz	a3, .LBB44_23
# %bb.40:
	mv	a0, a1
	call	_ZdlPv
	mv	a0, s4
	j	.LBB44_23
.LBB44_41:
	lui	a0, %hi(.L.str.35)
	addi	a0, a0, %lo(.L.str.35)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end44:
	.size	_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsj, .Lfunc_end44-_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j,"axG",@progbits,_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j,comdat
	.weak	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j # -- Begin function _ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j
	.p2align	1
	.type	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j,@function
_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j: # @_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j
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
	mv	s0, a0
	lw	s2, 0(a0)
	add	a2, a2, s2
	lui	a0, 131072
	addi	a0, a0, -1
	bgeu	a2, a0, .LBB45_19
# %bb.1:
	lw	a1, 4(s0)
	slli	s1, a1, 1
	bgeu	a2, s1, .LBB45_4
# %bb.2:
	bgeu	a1, a2, .LBB45_5
.LBB45_3:
	slli	a0, s1, 1
	bltu	a1, s1, .LBB45_6
	j	.LBB45_10
.LBB45_4:
	mv	s1, a2
	bltu	a1, a2, .LBB45_3
.LBB45_5:
	mv	s1, a2
	slli	a0, a2, 1
	bgeu	a1, a2, .LBB45_10
.LBB45_6:
	addi	a1, a0, 30
	lui	a2, 1
	addi	a3, a2, 1
	bltu	a1, a3, .LBB45_10
# %bb.7:
	addi	a0, a2, -2
	and	a0, a0, a1
	sub	a2, a2, a0
	srli	a2, a2, 1
	add	s1, s1, a2
	lui	a0, 131072
	addi	a0, a0, -2
	bltu	s1, a0, .LBB45_9
# %bb.8:
	mv	s1, a0
.LBB45_9:
	slli	a0, s1, 1
.LBB45_10:
	addi	a0, a0, 14
	bltz	a0, .LBB45_17
# %bb.11:
	call	_Znwj
	sw	s1, 4(a0)
	sw	zero, 8(a0)
	addi	s1, a0, 12
	beqz	s2, .LBB45_15
# %bb.12:
	li	a2, 1
	addi	s0, s0, 12
	bne	s2, a2, .LBB45_14
# %bb.13:
	lh	a2, 0(s0)
	sh	a2, 0(s1)
	j	.LBB45_15
.LBB45_14:
	slli	a2, s2, 1
	mv	s3, a0
	mv	a0, s1
	mv	a1, s0
	call	memcpy
	mv	a0, s3
.LBB45_15:
	lui	a2, %hi(_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE)
	bne	a0, a2, .LBB45_18
.LBB45_16:
	mv	a0, s1
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB45_17:
	call	_ZSt17__throw_bad_allocv
.LBB45_18:
	sw	zero, 8(a0)
	sw	s2, 0(a0)
	slli	s2, s2, 1
	add	a0, a0, s2
	sh	zero, 12(a0)
	j	.LBB45_16
.LBB45_19:
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end45:
	.size	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j, .Lfunc_end45-_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNKSt14__basic_futureIvE13_M_get_resultEv,"axG",@progbits,_ZNKSt14__basic_futureIvE13_M_get_resultEv,comdat
	.weak	_ZNKSt14__basic_futureIvE13_M_get_resultEv # -- Begin function _ZNKSt14__basic_futureIvE13_M_get_resultEv
	.p2align	1
	.type	_ZNKSt14__basic_futureIvE13_M_get_resultEv,@function
_ZNKSt14__basic_futureIvE13_M_get_resultEv: # @_ZNKSt14__basic_futureIvE13_M_get_resultEv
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
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	lw	s2, 0(a0)
	beqz	s2, .LBB46_7
# %bb.1:
	lw	a0, 0(s2)
	lw	a1, 8(a0)
	lui	s3, 524288
	addi	s0, s3, -1
	mv	a0, s2
	jalr	a1
	lw	a0, 8(s2)
	and	a0, a0, s0
	li	s4, 1
	fence	r, rw
	beq	a0, s4, .LBB46_5
# %bb.2:
	addi	s1, s2, 8
.LBB46_3:                               # =>This Inner Loop Header: Depth=1
	amoor.w	zero, s3, (s1)
	or	a2, a0, s3
	mv	a0, s1
	mv	a1, s1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	li	a6, 0
	li	a7, 0
	call	_ZNSt28__atomic_futex_unsigned_base19_M_futex_wait_untilEPjjbNSt6chrono8durationIxSt5ratioILx1ELx1EEEENS2_IxS3_ILx1ELx1000000000EEEE
	lw	a1, 0(s1)
	fence	r, rw
	beqz	a0, .LBB46_5
# %bb.4:                                #   in Loop: Header=BB46_3 Depth=1
	and	a0, a1, s0
	bne	a0, s4, .LBB46_3
.LBB46_5:
	lw	a0, 4(s2)
	lw	a1, 4(a0)
	bnez	a1, .LBB46_8
# %bb.6:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB46_7:
	li	a0, 3
	call	_ZSt20__throw_future_errori
.LBB46_8:
	sw	a1, 4(sp)
	addi	a0, sp, 4
	call	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.Ltmp423:
	addi	a0, sp, 4
	call	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp424:
# %bb.9:
.LBB46_10:
.Ltmp425:
	lw	a1, 4(sp)
	mv	s0, a0
	beqz	a1, .LBB46_12
# %bb.11:
	addi	a0, sp, 4
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB46_12:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end46:
	.size	_ZNKSt14__basic_futureIvE13_M_get_resultEv, .Lfunc_end46-_ZNKSt14__basic_futureIvE13_M_get_resultEv
	.cfi_endproc
	.section	.gcc_except_table._ZNKSt14__basic_futureIvE13_M_get_resultEv,"aG",@progbits,_ZNKSt14__basic_futureIvE13_M_get_resultEv,comdat
	.p2align	2, 0x0
GCC_except_table46:
.Lexception12:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end12-.Lcst_begin12
.Lcst_begin12:
	.word	.Lfunc_begin12-.Lfunc_begin12   # >> Call Site 1 <<
	.word	.Ltmp423-.Lfunc_begin12         #   Call between .Lfunc_begin12 and .Ltmp423
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp423-.Lfunc_begin12         # >> Call Site 2 <<
	.word	.Ltmp424-.Ltmp423               #   Call between .Ltmp423 and .Ltmp424
	.word	.Ltmp425-.Lfunc_begin12         #     jumps to .Ltmp425
	.byte	0                               #   On action: cleanup
	.word	.Ltmp424-.Lfunc_begin12         # >> Call Site 3 <<
	.word	.Lfunc_end46-.Ltmp424           #   Call between .Ltmp424 and .Lfunc_end46
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end12:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt14__basic_futureIvE6_ResetD2Ev,"axG",@progbits,_ZNSt14__basic_futureIvE6_ResetD2Ev,comdat
	.weak	_ZNSt14__basic_futureIvE6_ResetD2Ev # -- Begin function _ZNSt14__basic_futureIvE6_ResetD2Ev
	.p2align	1
	.type	_ZNSt14__basic_futureIvE6_ResetD2Ev,@function
_ZNSt14__basic_futureIvE6_ResetD2Ev:    # @_ZNSt14__basic_futureIvE6_ResetD2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	a0, 0(a0)
	lw	s0, 4(a0)
	sw	zero, 0(a0)
	sw	zero, 4(a0)
	beqz	s0, .LBB47_8
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB47_3
# %bb.2:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB47_4
	j	.LBB47_8
.LBB47_3:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB47_8
.LBB47_4:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB47_7
# %bb.5:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB47_8
.LBB47_6:
	lw	a0, 0(s0)
	lw	a5, 12(a0)
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	jr	a5
.LBB47_7:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB47_6
.LBB47_8:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end47:
	.size	_ZNSt14__basic_futureIvE6_ResetD2Ev, .Lfunc_end47-_ZNSt14__basic_futureIvE6_ResetD2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev,"axG",@progbits,_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev,comdat
	.weak	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev # -- Begin function _ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	.p2align	1
	.type	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev,@function
_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev: # @_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	s0, 4(a0)
	beqz	s0, .LBB48_8
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB48_3
# %bb.2:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB48_4
	j	.LBB48_8
.LBB48_3:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB48_8
.LBB48_4:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB48_7
# %bb.5:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB48_8
.LBB48_6:
	lw	a0, 0(s0)
	lw	a5, 12(a0)
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	jr	a5
.LBB48_7:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB48_6
.LBB48_8:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end48:
	.size	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end48-_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSsC2ERKSsjj,"axG",@progbits,_ZNSsC2ERKSsjj,comdat
	.weak	_ZNSsC2ERKSsjj                  # -- Begin function _ZNSsC2ERKSsjj
	.p2align	1
	.type	_ZNSsC2ERKSsjj,@function
_ZNSsC2ERKSsjj:                         # @_ZNSsC2ERKSsjj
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
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	lw	a1, 0(a1)
	lw	a4, -12(a1)
	bltu	a4, a2, .LBB49_16
# %bb.1:
	mv	s2, a0
	sub	a4, a4, a2
	bltu	a4, a3, .LBB49_3
# %bb.2:
	mv	a4, a3
.LBB49_3:
	beqz	a4, .LBB49_11
# %bb.4:
	add	s3, a1, a2
	add	a1, a1, a4
	sub	s1, a2, s3
	add	s1, s1, a1
	lui	a0, 262144
	addi	a0, a0, -3
	bgeu	s1, a0, .LBB49_17
# %bb.5:
	srli	a0, s1, 2
	li	a1, 1017
	mv	s0, s1
	bltu	a0, a1, .LBB49_8
# %bb.6:
	addi	a0, s1, 29
	slli	a0, a0, 20
	srli	a0, a0, 20
	lui	a1, 1
	add	a1, a1, s1
	sub	s0, a1, a0
	lui	a0, 262144
	addi	a0, a0, -4
	bltu	s0, a0, .LBB49_8
# %bb.7:
	mv	s0, a0
.LBB49_8:
	addi	a0, s0, 13
	call	_Znwj
	sw	s0, 4(a0)
	sw	zero, 8(a0)
	addi	s0, a0, 12
	beqz	s1, .LBB49_13
# %bb.9:
	li	a1, 1
	bne	s1, a1, .LBB49_12
# %bb.10:
	lbu	a1, 0(s3)
	sb	a1, 0(s0)
	j	.LBB49_13
.LBB49_11:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	s0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	j	.LBB49_14
.LBB49_12:
	mv	s4, a0
	mv	a0, s0
	mv	a1, s3
	mv	a2, s1
	call	memcpy
	mv	a0, s4
.LBB49_13:
	lui	a1, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a1, a1, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, a1, .LBB49_15
.LBB49_14:
	sw	s0, 0(s2)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB49_15:
	sw	zero, 8(a0)
	sw	s1, 0(a0)
	add	s1, s1, s0
	sb	zero, 0(s1)
	j	.LBB49_14
.LBB49_16:
	lui	a0, %hi(.L.str.34)
	addi	a0, a0, %lo(.L.str.34)
	lui	a1, %hi(.L.str.42)
	addi	a1, a1, %lo(.L.str.42)
	mv	a3, a4
	call	_ZSt24__throw_out_of_range_fmtPKcz
.LBB49_17:
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end49:
	.size	_ZNSsC2ERKSsjj, .Lfunc_end49-_ZNSsC2ERKSsjj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSs6assignEPKcj,"axG",@progbits,_ZNSs6assignEPKcj,comdat
	.weak	_ZNSs6assignEPKcj               # -- Begin function _ZNSs6assignEPKcj
	.p2align	1
	.type	_ZNSs6assignEPKcj,@function
_ZNSs6assignEPKcj:                      # @_ZNSs6assignEPKcj
	.cfi_startproc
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
	lui	a3, 262144
	addi	a3, a3, -3
	bgeu	a2, a3, .LBB50_22
# %bb.1:
	mv	s1, a2
	mv	s2, a1
	mv	s0, a0
	lw	a0, 0(a0)
	lw	a2, -12(a0)
	bltu	a1, a0, .LBB50_6
# %bb.2:
	add	a1, a0, a2
	bltu	a1, s2, .LBB50_6
# %bb.3:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB50_10
# %bb.4:
	lw	a0, -4(a0)
	blez	a0, .LBB50_11
.LBB50_5:
	lw	a0, 0(s0)
	lw	a2, -12(a0)
.LBB50_6:
	mv	a0, s0
	li	a1, 0
	mv	a3, s1
	call	_ZNSs9_M_mutateEjjj
	beqz	s1, .LBB50_20
# %bb.7:
	lw	a0, 0(s0)
	li	a1, 1
	bne	s1, a1, .LBB50_9
# %bb.8:
	lbu	a1, 0(s2)
	sb	a1, 0(a0)
	j	.LBB50_20
.LBB50_9:
	mv	a1, s2
	mv	a2, s1
	call	memcpy
	j	.LBB50_20
.LBB50_10:
	lw	a0, -4(a0)
	fence	r, rw
	bgtz	a0, .LBB50_5
.LBB50_11:
	lw	a0, 0(s0)
	sub	a1, s2, a0
	bgeu	a1, s1, .LBB50_15
# %bb.12:
	beq	a0, s2, .LBB50_19
# %bb.13:
	li	a1, 1
	beq	s1, a1, .LBB50_17
# %bb.14:
	mv	a1, s2
	mv	a2, s1
	call	memmove
	j	.LBB50_19
.LBB50_15:
	beqz	s1, .LBB50_19
# %bb.16:
	li	a1, 1
	bne	s1, a1, .LBB50_18
.LBB50_17:
	lbu	a1, 0(s2)
	sb	a1, 0(a0)
	j	.LBB50_19
.LBB50_18:
	mv	a1, s2
	mv	a2, s1
	call	memcpy
.LBB50_19:
	lw	a0, 0(s0)
	addi	a1, a0, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a1, a2, .LBB50_21
.LBB50_20:
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB50_21:
	sw	zero, -4(a0)
	sw	s1, -12(a0)
	add	a0, a0, s1
	sb	zero, 0(a0)
	j	.LBB50_20
.LBB50_22:
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end50:
	.size	_ZNSs6assignEPKcj, .Lfunc_end50-_ZNSs6assignEPKcj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSs6appendEjc,"axG",@progbits,_ZNSs6appendEjc,comdat
	.weak	_ZNSs6appendEjc                 # -- Begin function _ZNSs6appendEjc
	.p2align	1
	.type	_ZNSs6appendEjc,@function
_ZNSs6appendEjc:                        # @_ZNSs6appendEjc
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
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	mv	s0, a0
	beqz	a1, .LBB51_18
# %bb.1:
	mv	s1, a1
	lw	a0, 0(s0)
	lw	s3, -12(a0)
	lui	a1, 262144
	addi	a1, a1, -4
	sub	a1, a1, s3
	bltu	a1, s1, .LBB51_25
# %bb.2:
	mv	s2, a2
	lw	a1, -8(a0)
	add	s3, s3, s1
	bltu	a1, s3, .LBB51_7
# %bb.3:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB51_5
# %bb.4:
	lw	a1, -4(a0)
	bgtz	a1, .LBB51_6
	j	.LBB51_14
.LBB51_5:
	lw	a1, -4(a0)
	fence	r, rw
	lw	a0, 0(s0)
	blez	a1, .LBB51_14
.LBB51_6:
	lw	a1, -8(a0)
.LBB51_7:
	bgeu	a1, s3, .LBB51_9
# %bb.8:
	mv	a1, s3
	j	.LBB51_12
.LBB51_9:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB51_11
# %bb.10:
	lw	a2, -4(a0)
	bgtz	a2, .LBB51_12
	j	.LBB51_14
.LBB51_11:
	lw	a2, -4(a0)
	fence	r, rw
	lw	a0, 0(s0)
	blez	a2, .LBB51_14
.LBB51_12:
	lw	a2, -12(a0)
	addi	a0, a0, -12
	sub	a2, a1, a2
	addi	a1, sp, 7
	call	_ZNSs4_Rep8_M_cloneERKSaIcEj
	lw	a2, 0(s0)
	addi	a1, a2, -12
	lui	a3, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a3, a3, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a1, a3, .LBB51_20
.LBB51_13:
	sw	a0, 0(s0)
.LBB51_14:
	lw	a1, -12(a0)
	li	a2, 1
	add	a0, a0, a1
	bne	s1, a2, .LBB51_16
# %bb.15:
	sb	s2, 0(a0)
	j	.LBB51_17
.LBB51_16:
	mv	a1, s2
	mv	a2, s1
	call	memset
.LBB51_17:
	lw	a0, 0(s0)
	addi	a1, a0, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a1, a2, .LBB51_19
.LBB51_18:
	mv	a0, s0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB51_19:
	sw	zero, -4(a0)
	sw	s3, -12(a0)
	add	a0, a0, s3
	sb	zero, 0(a0)
	j	.LBB51_18
.LBB51_20:
	lui	a3, %hi(__libc_single_threaded)
	lbu	a3, %lo(__libc_single_threaded)(a3)
	beqz	a3, .LBB51_22
# %bb.21:
	lw	a3, -4(a2)
	addi	a4, a3, -1
	sw	a4, -4(a2)
	j	.LBB51_23
.LBB51_22:
	addi	a2, a2, -4
	li	a3, -1
	amoadd.w.aqrl	a3, a3, (a2)
.LBB51_23:
	bgtz	a3, .LBB51_13
# %bb.24:
	mv	s4, a0
	mv	a0, a1
	call	_ZdlPv
	mv	a0, s4
	j	.LBB51_13
.LBB51_25:
	lui	a0, %hi(.L.str.35)
	addi	a0, a0, %lo(.L.str.35)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end51:
	.size	_ZNSs6appendEjc, .Lfunc_end51-_ZNSs6appendEjc
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSs6appendERKSs,"axG",@progbits,_ZNSs6appendERKSs,comdat
	.weak	_ZNSs6appendERKSs               # -- Begin function _ZNSs6appendERKSs
	.p2align	1
	.type	_ZNSs6appendERKSs,@function
_ZNSs6appendERKSs:                      # @_ZNSs6appendERKSs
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
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	mv	s2, a1
	lw	a1, 0(a1)
	lw	s1, -12(a1)
	mv	s0, a0
	beqz	s1, .LBB52_17
# %bb.1:
	lw	a0, 0(s0)
	lw	s3, -12(a0)
	lw	a1, -8(a0)
	add	s3, s3, s1
	bltu	a1, s3, .LBB52_6
# %bb.2:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB52_4
# %bb.3:
	lw	a1, -4(a0)
	bgtz	a1, .LBB52_5
	j	.LBB52_13
.LBB52_4:
	lw	a1, -4(a0)
	fence	r, rw
	lw	a0, 0(s0)
	blez	a1, .LBB52_13
.LBB52_5:
	lw	a1, -8(a0)
.LBB52_6:
	bgeu	a1, s3, .LBB52_8
# %bb.7:
	mv	a1, s3
	j	.LBB52_11
.LBB52_8:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB52_10
# %bb.9:
	lw	a2, -4(a0)
	bgtz	a2, .LBB52_11
	j	.LBB52_13
.LBB52_10:
	lw	a2, -4(a0)
	fence	r, rw
	lw	a0, 0(s0)
	blez	a2, .LBB52_13
.LBB52_11:
	lw	a2, -12(a0)
	addi	a0, a0, -12
	sub	a2, a1, a2
	addi	a1, sp, 7
	call	_ZNSs4_Rep8_M_cloneERKSaIcEj
	lw	a2, 0(s0)
	addi	a1, a2, -12
	lui	a3, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a3, a3, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a1, a3, .LBB52_19
.LBB52_12:
	sw	a0, 0(s0)
.LBB52_13:
	lw	a2, -12(a0)
	lw	a1, 0(s2)
	li	a3, 1
	add	a0, a0, a2
	bne	s1, a3, .LBB52_15
# %bb.14:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	j	.LBB52_16
.LBB52_15:
	mv	a2, s1
	call	memcpy
.LBB52_16:
	lw	a0, 0(s0)
	addi	a1, a0, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a1, a2, .LBB52_18
.LBB52_17:
	mv	a0, s0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB52_18:
	sw	zero, -4(a0)
	sw	s3, -12(a0)
	add	a0, a0, s3
	sb	zero, 0(a0)
	j	.LBB52_17
.LBB52_19:
	lui	a3, %hi(__libc_single_threaded)
	lbu	a3, %lo(__libc_single_threaded)(a3)
	beqz	a3, .LBB52_21
# %bb.20:
	lw	a3, -4(a2)
	addi	a4, a3, -1
	sw	a4, -4(a2)
	j	.LBB52_22
.LBB52_21:
	addi	a2, a2, -4
	li	a3, -1
	amoadd.w.aqrl	a3, a3, (a2)
.LBB52_22:
	bgtz	a3, .LBB52_12
# %bb.23:
	mv	s4, a0
	mv	a0, a1
	call	_ZdlPv
	mv	a0, s4
	j	.LBB52_12
.Lfunc_end52:
	.size	_ZNSs6appendERKSs, .Lfunc_end52-_ZNSs6appendERKSs
	.cfi_endproc
                                        # -- End function
	.section	.rodata.cst32,"aM",@progbits,32
.LCPI53_0:                              # -- Begin function _ZNKSt6bitsetILj5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_
	.ascii	"\000\001\034\002\035\016\030\003\036\026\024\017\031\021\004\b\037\033\r\027\025\023\020\007\032\f\022\006\013\005\n\t"
	.section	.text._ZNKSt6bitsetILj5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_,"axG",@progbits,_ZNKSt6bitsetILj5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_,comdat
	.weak	_ZNKSt6bitsetILj5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_
	.p2align	1
	.type	_ZNKSt6bitsetILj5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_,@function
_ZNKSt6bitsetILj5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_: # @_ZNKSt6bitsetILj5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_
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
	mv	s0, a1
	lw	a1, 0(a1)
	lw	a4, -12(a1)
	mv	s2, a3
	mv	s1, a2
	mv	s3, a0
	li	a3, 5
	mv	a0, s0
	li	a1, 0
	mv	a2, a4
	call	_ZNSs9_M_mutateEjjj
	lw	a0, 0(s0)
	sb	s1, 4(a0)
	sb	s1, 3(a0)
	sb	s1, 2(a0)
	sb	s1, 1(a0)
	sb	s1, 0(a0)
	lw	a0, 0(s3)
	beqz	a0, .LBB53_12
# %bb.1:
	neg	a1, a0
	and	a0, a0, a1
	lui	a1, 30667
	addi	a1, a1, 1329
	mul	a0, a0, a1
	srli	a0, a0, 27
	lui	a1, %hi(.LCPI53_0)
	addi	a1, a1, %lo(.LCPI53_0)
	add	a0, a0, a1
	lbu	s1, 0(a0)
	li	s4, 4
	bltu	s4, s1, .LBB53_12
# %bb.2:
	lui	a0, 30667
	addi	s5, a0, 1329
	lui	a0, %hi(.LCPI53_0)
	addi	s9, a0, %lo(.LCPI53_0)
	li	s6, 5
	lui	s7, %hi(__libc_single_threaded)
	li	s8, -1
.LBB53_3:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	lw	a1, -4(a0)
	bltz	a1, .LBB53_9
# %bb.4:                                #   in Loop: Header=BB53_3 Depth=1
	lw	a2, -12(a0)
	beqz	a2, .LBB53_9
# %bb.5:                                #   in Loop: Header=BB53_3 Depth=1
	lbu	a2, %lo(__libc_single_threaded)(s7)
	beqz	a2, .LBB53_11
# %bb.6:                                #   in Loop: Header=BB53_3 Depth=1
	blez	a1, .LBB53_8
.LBB53_7:                               #   in Loop: Header=BB53_3 Depth=1
	mv	a0, s0
	li	a1, 0
	li	a2, 0
	li	a3, 0
	call	_ZNSs9_M_mutateEjjj
.LBB53_8:                               #   in Loop: Header=BB53_3 Depth=1
	lw	a0, 0(s0)
	sw	s8, -4(a0)
.LBB53_9:                               #   in Loop: Header=BB53_3 Depth=1
	sub	a1, s4, s1
	add	a0, a0, a1
	sb	s2, 0(a0)
	lw	a0, 0(s3)
	addi	s1, s1, 1
	srl	a0, a0, s1
	beqz	a0, .LBB53_12
# %bb.10:                               #   in Loop: Header=BB53_3 Depth=1
	neg	a1, a0
	and	a0, a0, a1
	mul	a0, a0, s5
	srli	a0, a0, 27
	add	a0, a0, s9
	lbu	a0, 0(a0)
	add	s1, s1, a0
	bltu	s1, s6, .LBB53_3
	j	.LBB53_12
.LBB53_11:                              #   in Loop: Header=BB53_3 Depth=1
	lw	a1, -4(a0)
	fence	r, rw
	bgtz	a1, .LBB53_7
	j	.LBB53_8
.LBB53_12:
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
	addi	sp, sp, 48
	ret
.Lfunc_end53:
	.size	_ZNKSt6bitsetILj5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_, .Lfunc_end53-_ZNKSt6bitsetILj5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag,"axG",@progbits,_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag,comdat
	.weak	_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag # -- Begin function _ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag
	.p2align	1
	.type	_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag,@function
_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag: # @_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag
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
	beq	a0, a1, .LBB54_11
# %bb.1:
	mv	s5, a0
	beqz	a0, .LBB54_17
# %bb.2:
	sub	s2, a1, s5
	srai	s4, s2, 1
	lui	a0, 131072
	addi	a0, a0, -1
	bgeu	s4, a0, .LBB54_18
# %bb.3:
	addi	a1, s2, 30
	lui	a2, 1
	addi	a3, a2, 1
	mv	a0, s2
	mv	s1, s4
	bltu	a1, a3, .LBB54_7
# %bb.4:
	addi	a0, a2, -2
	and	a0, a0, a1
	sub	a2, a2, a0
	srli	a2, a2, 1
	add	s1, a2, s4
	lui	a0, 131072
	addi	a0, a0, -2
	bltu	s1, a0, .LBB54_6
# %bb.5:
	mv	s1, a0
.LBB54_6:
	slli	a0, s1, 1
.LBB54_7:
	li	a1, -15
	bge	a1, a0, .LBB54_15
# %bb.8:
	addi	a0, a0, 14
	call	_Znwj
	mv	s0, a0
	sw	s1, 4(a0)
	sw	zero, 8(a0)
	addi	a0, a0, 12
	beqz	s4, .LBB54_13
# %bb.9:
	li	a1, 1
	bne	s4, a1, .LBB54_12
# %bb.10:
	lh	a1, 0(s5)
	sh	a1, 0(a0)
	j	.LBB54_13
.LBB54_11:
	lui	a0, %hi(_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE+12)
	addi	a0, a0, %lo(_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE+12)
	j	.LBB54_14
.LBB54_12:
	mv	s3, a0
	mv	a1, s5
	mv	a2, s2
	call	memcpy
	mv	a0, s3
.LBB54_13:
	lui	a1, %hi(_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE)
	addi	a1, a1, %lo(_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE)
	bne	s0, a1, .LBB54_16
.LBB54_14:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB54_15:
	call	_ZSt17__throw_bad_allocv
.LBB54_16:
	sw	zero, 8(s0)
	sw	s4, 0(s0)
	add	s2, s2, a0
	sh	zero, 0(s2)
	j	.LBB54_14
.LBB54_17:
	lui	a0, %hi(.L.str.30)
	addi	a0, a0, %lo(.L.str.30)
	call	_ZSt19__throw_logic_errorPKc
.LBB54_18:
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end54:
	.size	_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag, .Lfunc_end54-_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv,"axG",@progbits,_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv,comdat
	.weak	_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv # -- Begin function _ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv
	.p2align	1
	.type	_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv,@function
_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv: # @_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv
# %bb.0:
	lw	a1, 0(a0)
	lw	a5, 0(a1)
	jr	a5
.Lfunc_end55:
	.size	_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv, .Lfunc_end55-_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv
                                        # -- End function
	.section	.text._ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,"axG",@progbits,_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,comdat
	.weak	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv # -- Begin function _ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.p2align	1
	.type	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,@function
_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv: # @_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
# %bb.0:
	li	a0, 0
	ret
.Lfunc_end56:
	.size	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv, .Lfunc_end56-_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
                                        # -- End function
	.section	.text._ZNSt13__future_base13_State_baseV2D2Ev,"axG",@progbits,_ZNSt13__future_base13_State_baseV2D2Ev,comdat
	.weak	_ZNSt13__future_base13_State_baseV2D2Ev # -- Begin function _ZNSt13__future_base13_State_baseV2D2Ev
	.p2align	1
	.type	_ZNSt13__future_base13_State_baseV2D2Ev,@function
_ZNSt13__future_base13_State_baseV2D2Ev: # @_ZNSt13__future_base13_State_baseV2D2Ev
.Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception13
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 4(a0)
	lui	a1, %hi(_ZTVNSt13__future_base13_State_baseV2E+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base13_State_baseV2E+8)
	sw	a1, 0(s0)
	beqz	a0, .LBB57_2
# %bb.1:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp426:
	jalr	a1
.Ltmp427:
.LBB57_2:
	sw	zero, 4(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB57_3:
.Ltmp428:
	call	__clang_call_terminate
.Lfunc_end57:
	.size	_ZNSt13__future_base13_State_baseV2D2Ev, .Lfunc_end57-_ZNSt13__future_base13_State_baseV2D2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV2D2Ev,"aG",@progbits,_ZNSt13__future_base13_State_baseV2D2Ev,comdat
	.p2align	2, 0x0
GCC_except_table57:
.Lexception13:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end13-.Lcst_begin13
.Lcst_begin13:
	.word	.Ltmp426-.Lfunc_begin13         # >> Call Site 1 <<
	.word	.Ltmp427-.Ltmp426               #   Call between .Ltmp426 and .Ltmp427
	.word	.Ltmp428-.Lfunc_begin13         #     jumps to .Ltmp428
	.byte	1                               #   On action: 1
.Lcst_end13:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase2:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt13__future_base13_State_baseV2D0Ev,"axG",@progbits,_ZNSt13__future_base13_State_baseV2D0Ev,comdat
	.weak	_ZNSt13__future_base13_State_baseV2D0Ev # -- Begin function _ZNSt13__future_base13_State_baseV2D0Ev
	.p2align	1
	.type	_ZNSt13__future_base13_State_baseV2D0Ev,@function
_ZNSt13__future_base13_State_baseV2D0Ev: # @_ZNSt13__future_base13_State_baseV2D0Ev
.Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception14
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	a1, 4(a0)
	lui	a2, %hi(_ZTVNSt13__future_base13_State_baseV2E+8)
	addi	a2, a2, %lo(_ZTVNSt13__future_base13_State_baseV2E+8)
	sw	a2, 0(a0)
	beqz	a1, .LBB58_2
# %bb.1:
	lw	a2, 0(a1)
	lw	a2, 0(a2)
.Ltmp429:
	mv	s0, a0
	mv	a0, a1
	jalr	a2
	mv	a0, s0
.Ltmp430:
.LBB58_2:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB58_3:
.Ltmp431:
	call	__clang_call_terminate
.Lfunc_end58:
	.size	_ZNSt13__future_base13_State_baseV2D0Ev, .Lfunc_end58-_ZNSt13__future_base13_State_baseV2D0Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV2D0Ev,"aG",@progbits,_ZNSt13__future_base13_State_baseV2D0Ev,comdat
	.p2align	2, 0x0
GCC_except_table58:
.Lexception14:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase3-.Lttbaseref3
.Lttbaseref3:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end14-.Lcst_begin14
.Lcst_begin14:
	.word	.Ltmp429-.Lfunc_begin14         # >> Call Site 1 <<
	.word	.Ltmp430-.Ltmp429               #   Call between .Ltmp429 and .Ltmp430
	.word	.Ltmp431-.Lfunc_begin14         #     jumps to .Ltmp431
	.byte	1                               #   On action: 1
.Lcst_end14:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase3:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,"axG",@progbits,_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,comdat
	.weak	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv # -- Begin function _ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.p2align	1
	.type	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,@function
_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv: # @_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
# %bb.0:
	ret
.Lfunc_end59:
	.size	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv, .Lfunc_end59-_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
                                        # -- End function
	.section	.text._ZNSt13__future_base7_ResultIvE10_M_destroyEv,"axG",@progbits,_ZNSt13__future_base7_ResultIvE10_M_destroyEv,comdat
	.weak	_ZNSt13__future_base7_ResultIvE10_M_destroyEv # -- Begin function _ZNSt13__future_base7_ResultIvE10_M_destroyEv
	.p2align	1
	.type	_ZNSt13__future_base7_ResultIvE10_M_destroyEv,@function
_ZNSt13__future_base7_ResultIvE10_M_destroyEv: # @_ZNSt13__future_base7_ResultIvE10_M_destroyEv
# %bb.0:
	lw	a1, 0(a0)
	lw	a5, 8(a1)
	jr	a5
.Lfunc_end60:
	.size	_ZNSt13__future_base7_ResultIvE10_M_destroyEv, .Lfunc_end60-_ZNSt13__future_base7_ResultIvE10_M_destroyEv
                                        # -- End function
	.section	.text._ZNSt13__future_base7_ResultIvED0Ev,"axG",@progbits,_ZNSt13__future_base7_ResultIvED0Ev,comdat
	.weak	_ZNSt13__future_base7_ResultIvED0Ev # -- Begin function _ZNSt13__future_base7_ResultIvED0Ev
	.p2align	1
	.type	_ZNSt13__future_base7_ResultIvED0Ev,@function
_ZNSt13__future_base7_ResultIvED0Ev:    # @_ZNSt13__future_base7_ResultIvED0Ev
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt13__future_base12_Result_baseD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end61:
	.size	_ZNSt13__future_base7_ResultIvED0Ev, .Lfunc_end61-_ZNSt13__future_base7_ResultIvED0Ev
                                        # -- End function
	.section	.text._ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,"axG",@progbits,_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,comdat
	.weak	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb # -- Begin function _ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
	.p2align	1
	.type	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,@function
_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb: # @_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Lfunc_begin15:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception15
# %bb.0:
	addi	sp, sp, -64
	.cfi_def_cfa_offset 64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	mv	s2, a2
	mv	s3, a0
	sb	zero, 27(sp)
	addi	a0, a0, 16
	lui	a2, %hi(_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb)
	addi	a2, a2, %lo(_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb)
	sw	a2, 16(sp)
	sw	zero, 20(sp)
	sw	s3, 12(sp)
	sw	a1, 8(sp)
	addi	a1, sp, 27
	sw	a1, 4(sp)
	addi	a1, sp, 16
	sw	a1, 28(sp)
	addi	a1, sp, 12
	sw	a1, 32(sp)
	addi	a1, sp, 8
	sw	a1, 36(sp)
	addi	a1, sp, 4
.Lpcrel_hi0:
	auipc	a2, %tls_ie_pcrel_hi(_ZSt15__once_callable)
	lw	s0, %pcrel_lo(.Lpcrel_hi0)(a2)
	sw	a1, 40(sp)
.Lpcrel_hi1:
	auipc	a1, %tls_ie_pcrel_hi(_ZSt11__once_call)
	lw	s1, %pcrel_lo(.Lpcrel_hi1)(a1)
	add	s0, s0, tp
	addi	a1, sp, 28
	sw	a1, 0(s0)
	add	s1, s1, tp
	lui	a1, %hi(_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv)
	addi	a1, a1, %lo(_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv)
	sw	a1, 0(s1)
.Ltmp432:
	lui	a1, %hi(__once_proxy)
	addi	a1, a1, %lo(__once_proxy)
	call	pthread_once
.Ltmp433:
# %bb.1:
	bnez	a0, .LBB62_7
# %bb.2:
	lbu	a0, 27(sp)
	sw	zero, 0(s0)
	sw	zero, 0(s1)
	beqz	a0, .LBB62_5
# %bb.3:
	addi	a0, s3, 8
	li	a1, 1
	amoswap.w.rl	a1, a1, (a0)
	bgez	a1, .LBB62_6
# %bb.4:
	call	_ZNSt28__atomic_futex_unsigned_base19_M_futex_notify_allEPj
	j	.LBB62_6
.LBB62_5:
	beqz	s2, .LBB62_9
.LBB62_6:
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB62_7:
.Ltmp434:
	call	_ZSt20__throw_system_errori
.Ltmp435:
# %bb.8:
.LBB62_9:
	li	a0, 2
	call	_ZSt20__throw_future_errori
.LBB62_10:
.Ltmp436:
	sw	zero, 0(s0)
	sw	zero, 0(s1)
	call	_Unwind_Resume
.Lfunc_end62:
	.size	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb, .Lfunc_end62-_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,"aG",@progbits,_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,comdat
	.p2align	2, 0x0
GCC_except_table62:
.Lexception15:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end15-.Lcst_begin15
.Lcst_begin15:
	.word	.Ltmp432-.Lfunc_begin15         # >> Call Site 1 <<
	.word	.Ltmp433-.Ltmp432               #   Call between .Ltmp432 and .Ltmp433
	.word	.Ltmp436-.Lfunc_begin15         #     jumps to .Ltmp436
	.byte	0                               #   On action: cleanup
	.word	.Ltmp433-.Lfunc_begin15         # >> Call Site 2 <<
	.word	.Ltmp434-.Ltmp433               #   Call between .Ltmp433 and .Ltmp434
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp434-.Lfunc_begin15         # >> Call Site 3 <<
	.word	.Ltmp435-.Ltmp434               #   Call between .Ltmp434 and .Ltmp435
	.word	.Ltmp436-.Lfunc_begin15         #     jumps to .Ltmp436
	.byte	0                               #   On action: cleanup
	.word	.Ltmp435-.Lfunc_begin15         # >> Call Site 4 <<
	.word	.Lfunc_end62-.Ltmp435           #   Call between .Ltmp435 and .Lfunc_end62
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end15:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,"axG",@progbits,_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,comdat
	.weak	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb # -- Begin function _ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.p2align	1
	.type	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,@function
_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb: # @_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
.Lfunc_begin16:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception16
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	lw	a3, 8(a1)
	beqz	a3, .LBB63_4
# %bb.1:
	mv	s1, a2
	mv	s0, a0
	lw	a2, 12(a1)
	mv	a0, sp
	jalr	a2
	lw	a1, 0(sp)
	lw	a0, 4(s0)
	li	a2, 1
	sb	a2, 0(s1)
	sw	a1, 4(s0)
	sw	a0, 0(sp)
	beqz	a0, .LBB63_3
# %bb.2:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp437:
	jalr	a1
.Ltmp438:
.LBB63_3:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB63_4:
	call	_ZSt25__throw_bad_function_callv
.LBB63_5:
.Ltmp439:
	call	__clang_call_terminate
.Lfunc_end63:
	.size	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb, .Lfunc_end63-_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.cfi_endproc
	.section	.gcc_except_table._ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,"aG",@progbits,_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,comdat
	.p2align	2, 0x0
GCC_except_table63:
.Lexception16:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase4-.Lttbaseref4
.Lttbaseref4:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end16-.Lcst_begin16
.Lcst_begin16:
	.word	.Lfunc_begin16-.Lfunc_begin16   # >> Call Site 1 <<
	.word	.Ltmp437-.Lfunc_begin16         #   Call between .Lfunc_begin16 and .Ltmp437
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp437-.Lfunc_begin16         # >> Call Site 2 <<
	.word	.Ltmp438-.Ltmp437               #   Call between .Ltmp437 and .Ltmp438
	.word	.Ltmp439-.Lfunc_begin16         #     jumps to .Ltmp439
	.byte	1                               #   On action: 1
	.word	.Ltmp438-.Lfunc_begin16         # >> Call Site 3 <<
	.word	.Lfunc_end63-.Ltmp438           #   Call between .Ltmp438 and .Lfunc_end63
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end16:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase4:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,"axG",@progbits,_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,comdat
	.weak	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv # -- Begin function _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.p2align	1
	.type	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,@function
_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv: # @_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.cfi_startproc
# %bb.0:
.Lpcrel_hi2:
	auipc	a0, %tls_ie_pcrel_hi(_ZSt15__once_callable)
	lw	a0, %pcrel_lo(.Lpcrel_hi2)(a0)
	add	a0, a0, tp
	lw	a0, 0(a0)
	lw	a2, 4(a0)
	lw	a3, 0(a0)
	lw	a6, 8(a0)
	lw	a4, 0(a2)
	lw	a5, 0(a3)
	lw	a3, 4(a3)
	lw	a2, 12(a0)
	andi	a1, a5, 1
	add	a0, a4, a3
	beqz	a1, .LBB64_2
# %bb.1:
	lw	a1, 0(a0)
	add	a1, a1, a5
	lw	a5, -1(a1)
.LBB64_2:
	lw	a1, 0(a6)
	lw	a2, 0(a2)
	jr	a5
.Lfunc_end64:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv, .Lfunc_end64-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.cfi_endproc
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data: # @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data"
.Lfunc_begin17:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception17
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
	mv	s1, a1
	mv	s0, a0
.Ltmp440:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	lui	a1, %hi(.L.str.50)
	addi	a1, a1, %lo(.L.str.50)
	li	a2, 6
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp441:
.LBB65_1:
	lw	a0, 0(s1)
	lw	a1, 0(a0)
	sw	zero, 0(a0)
	sw	a1, 0(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB65_2:
.Ltmp442:
	mv	s2, a1
	call	__cxa_begin_catch
	li	a0, 2
	beq	s2, a0, .LBB65_7
# %bb.3:
	addi	a0, sp, 8
	call	_ZSt17current_exceptionv
	lw	a0, 0(s1)
	lw	a0, 0(a0)
	lw	a1, 4(a0)
	lw	a2, 8(sp)
	sw	zero, 8(sp)
	sw	a1, 12(sp)
	sw	a2, 4(a0)
	beqz	a1, .LBB65_6
# %bb.4:
	addi	a0, sp, 12
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	lw	a0, 8(sp)
	beqz	a0, .LBB65_6
# %bb.5:
	addi	a0, sp, 8
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB65_6:
	call	__cxa_end_catch
	j	.LBB65_1
.LBB65_7:
.Ltmp443:
	call	__cxa_rethrow
.Ltmp444:
# %bb.8:
.LBB65_9:
.Ltmp445:
	mv	s0, a0
.Ltmp446:
	call	__cxa_end_catch
.Ltmp447:
# %bb.10:
	mv	a0, s0
	call	_Unwind_Resume
.LBB65_11:
.Ltmp448:
	call	__clang_call_terminate
.Lfunc_end65:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data, .Lfunc_end65-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table65:
.Lexception17:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase5-.Lttbaseref5
.Lttbaseref5:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end17-.Lcst_begin17
.Lcst_begin17:
	.word	.Ltmp440-.Lfunc_begin17         # >> Call Site 1 <<
	.word	.Ltmp441-.Ltmp440               #   Call between .Ltmp440 and .Ltmp441
	.word	.Ltmp442-.Lfunc_begin17         #     jumps to .Ltmp442
	.byte	3                               #   On action: 2
	.word	.Ltmp441-.Lfunc_begin17         # >> Call Site 2 <<
	.word	.Ltmp443-.Ltmp441               #   Call between .Ltmp441 and .Ltmp443
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp443-.Lfunc_begin17         # >> Call Site 3 <<
	.word	.Ltmp444-.Ltmp443               #   Call between .Ltmp443 and .Ltmp444
	.word	.Ltmp445-.Lfunc_begin17         #     jumps to .Ltmp445
	.byte	0                               #   On action: cleanup
	.word	.Ltmp446-.Lfunc_begin17         # >> Call Site 4 <<
	.word	.Ltmp447-.Ltmp446               #   Call between .Ltmp446 and .Ltmp447
	.word	.Ltmp448-.Lfunc_begin17         #     jumps to .Ltmp448
	.byte	1                               #   On action: 1
	.word	.Ltmp447-.Lfunc_begin17         # >> Call Site 5 <<
	.word	.Lfunc_end65-.Ltmp447           #   Call between .Ltmp447 and .Lfunc_end65
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end17:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.byte	2                               # >> Action Record 2 <<
                                        #   Catch TypeInfo 2
	.byte	125                             #   Continue to action 1
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
.Ltmp499:                               # TypeInfo 2
	.word	.L_ZTIN10__cxxabiv115__forced_unwindE.DW.stub-.Ltmp499
	.word	0                               # TypeInfo 1
.Lttbase5:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation,@function
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation: # @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation"
	.cfi_startproc
# %bb.0:
	li	a3, 2
	beq	a2, a3, .LBB66_4
# %bb.1:
	li	a3, 1
	beq	a2, a3, .LBB66_5
# %bb.2:
	bnez	a2, .LBB66_6
# %bb.3:
	lui	a1, %hi(_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE)
	addi	a1, a1, %lo(_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE)
	j	.LBB66_5
.LBB66_4:
	lw	a2, 4(a1)
	lw	a1, 0(a1)
	sw	a2, 4(a0)
.LBB66_5:
	sw	a1, 0(a0)
.LBB66_6:
	li	a0, 0
	ret
.Lfunc_end66:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation, .Lfunc_end66-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,"axG",@progbits,_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,comdat
	.weak	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev # -- Begin function _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.p2align	1
	.type	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,@function
_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev: # @_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
# %bb.0:
	ret
.Lfunc_end67:
	.size	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end67-_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev"
# %bb.0:
	tail	_ZdlPv
.Lfunc_end68:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end68-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv"
.Lfunc_begin18:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception18
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 32(a0)
	beqz	a0, .LBB69_2
# %bb.1:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp449:
	jalr	a1
.Ltmp450:
.LBB69_2:
	lw	a0, 16(s0)
	sw	zero, 32(s0)
	lui	a1, %hi(_ZTVNSt13__future_base13_State_baseV2E+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base13_State_baseV2E+8)
	sw	a1, 12(s0)
	beqz	a0, .LBB69_4
# %bb.3:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp452:
	jalr	a1
.Ltmp453:
.LBB69_4:
	sw	zero, 16(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB69_5:
.Ltmp454:
	call	__clang_call_terminate
.LBB69_6:
.Ltmp451:
	call	__clang_call_terminate
.Lfunc_end69:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end69-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table69:
.Lexception18:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase6-.Lttbaseref6
.Lttbaseref6:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end18-.Lcst_begin18
.Lcst_begin18:
	.word	.Ltmp449-.Lfunc_begin18         # >> Call Site 1 <<
	.word	.Ltmp450-.Ltmp449               #   Call between .Ltmp449 and .Ltmp450
	.word	.Ltmp451-.Lfunc_begin18         #     jumps to .Ltmp451
	.byte	1                               #   On action: 1
	.word	.Ltmp452-.Lfunc_begin18         # >> Call Site 2 <<
	.word	.Ltmp453-.Ltmp452               #   Call between .Ltmp452 and .Ltmp453
	.word	.Ltmp454-.Lfunc_begin18         #     jumps to .Ltmp454
	.byte	1                               #   On action: 1
.Lcst_end18:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase6:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv"
	.cfi_startproc
# %bb.0:
	tail	_ZdlPv
.Lfunc_end70:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end70-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,@function
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info: # @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info"
# %bb.0:
	lui	a2, %hi(_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag)
	addi	a2, a2, %lo(_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag)
	addi	a0, a0, 12
	beq	a1, a2, .LBB71_5
# %bb.1:
	lw	a2, 4(a1)
	lui	a1, %hi(_ZTSSt19_Sp_make_shared_tag)
	addi	a1, a1, %lo(_ZTSSt19_Sp_make_shared_tag)
	beq	a2, a1, .LBB71_5
# %bb.2:
	lbu	a1, 0(a2)
	li	a3, 42
	beq	a1, a3, .LBB71_4
# %bb.3:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	lui	a1, %hi(_ZTSSt19_Sp_make_shared_tag)
	addi	a1, a1, %lo(_ZTSSt19_Sp_make_shared_tag)
	mv	s0, a0
	mv	a0, a2
	call	strcmp
	mv	a1, a0
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	beqz	a1, .LBB71_5
.LBB71_4:
	li	a0, 0
.LBB71_5:
	ret
.Lfunc_end71:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end71-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev
	.type	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev,@function
_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev: # @"_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev"
.Lfunc_begin19:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception19
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 20(a0)
	beqz	a0, .LBB72_2
# %bb.1:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp455:
	jalr	a1
.Ltmp456:
.LBB72_2:
	lw	a0, 4(s0)
	sw	zero, 20(s0)
	lui	a1, %hi(_ZTVNSt13__future_base13_State_baseV2E+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base13_State_baseV2E+8)
	sw	a1, 0(s0)
	beqz	a0, .LBB72_4
# %bb.3:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp458:
	jalr	a1
.Ltmp459:
.LBB72_4:
	sw	zero, 4(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB72_5:
.Ltmp460:
	call	__clang_call_terminate
.LBB72_6:
.Ltmp457:
	call	__clang_call_terminate
.Lfunc_end72:
	.size	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev, .Lfunc_end72-_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table72:
.Lexception19:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase7-.Lttbaseref7
.Lttbaseref7:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end19-.Lcst_begin19
.Lcst_begin19:
	.word	.Ltmp455-.Lfunc_begin19         # >> Call Site 1 <<
	.word	.Ltmp456-.Ltmp455               #   Call between .Ltmp455 and .Ltmp456
	.word	.Ltmp457-.Lfunc_begin19         #     jumps to .Ltmp457
	.byte	1                               #   On action: 1
	.word	.Ltmp458-.Lfunc_begin19         # >> Call Site 2 <<
	.word	.Ltmp459-.Ltmp458               #   Call between .Ltmp458 and .Ltmp459
	.word	.Ltmp460-.Lfunc_begin19         #     jumps to .Ltmp460
	.byte	1                               #   On action: 1
.Lcst_end19:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase7:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev
	.type	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev,@function
_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev: # @"_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev"
.Lfunc_begin20:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception20
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 20(a0)
	beqz	a0, .LBB73_2
# %bb.1:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp461:
	jalr	a1
.Ltmp462:
.LBB73_2:
	lw	a0, 4(s0)
	sw	zero, 20(s0)
	lui	a1, %hi(_ZTVNSt13__future_base13_State_baseV2E+8)
	addi	a1, a1, %lo(_ZTVNSt13__future_base13_State_baseV2E+8)
	sw	a1, 0(s0)
	beqz	a0, .LBB73_4
# %bb.3:
	lw	a1, 0(a0)
	lw	a1, 0(a1)
.Ltmp464:
	jalr	a1
.Ltmp465:
.LBB73_4:
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB73_5:
.Ltmp466:
	call	__clang_call_terminate
.LBB73_6:
.Ltmp463:
	call	__clang_call_terminate
.Lfunc_end73:
	.size	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev, .Lfunc_end73-_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table73:
.Lexception20:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase8-.Lttbaseref8
.Lttbaseref8:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end20-.Lcst_begin20
.Lcst_begin20:
	.word	.Ltmp461-.Lfunc_begin20         # >> Call Site 1 <<
	.word	.Ltmp462-.Ltmp461               #   Call between .Ltmp461 and .Ltmp462
	.word	.Ltmp463-.Lfunc_begin20         #     jumps to .Ltmp463
	.byte	1                               #   On action: 1
	.word	.Ltmp464-.Lfunc_begin20         # >> Call Site 2 <<
	.word	.Ltmp465-.Ltmp464               #   Call between .Ltmp464 and .Ltmp465
	.word	.Ltmp466-.Lfunc_begin20         #     jumps to .Ltmp466
	.byte	1                               #   On action: 1
.Lcst_end20:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase8:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv
	.type	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv,@function
_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv: # @"_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv"
.Lfunc_begin21:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception21
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	addi	a1, a0, 20
	addi	a2, a0, 24
	sw	a2, 12(sp)
	sw	a1, 8(sp)
	lui	a1, %hi(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data)
	addi	a1, a1, %lo(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data)
	sw	a1, 20(sp)
	lui	a1, %hi(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation)
	addi	a1, a1, %lo(_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation)
	sw	a1, 16(sp)
.Ltmp467:
	addi	a1, sp, 8
	li	a2, 1
	call	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Ltmp468:
# %bb.1:
	lw	a3, 16(sp)
	beqz	a3, .LBB74_3
# %bb.2:
.Ltmp473:
	addi	a0, sp, 8
	addi	a1, sp, 8
	li	a2, 3
	jalr	a3
.Ltmp474:
.LBB74_3:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB74_4:
.Ltmp475:
	call	__clang_call_terminate
.LBB74_5:
.Ltmp469:
	lw	a3, 16(sp)
	mv	s0, a0
	beqz	a3, .LBB74_7
# %bb.6:
.Ltmp470:
	addi	a0, sp, 8
	addi	a1, sp, 8
	li	a2, 3
	jalr	a3
.Ltmp471:
.LBB74_7:
	mv	a0, s0
	call	_Unwind_Resume
.LBB74_8:
.Ltmp472:
	call	__clang_call_terminate
.Lfunc_end74:
	.size	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv, .Lfunc_end74-_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table74:
.Lexception21:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase9-.Lttbaseref9
.Lttbaseref9:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end21-.Lcst_begin21
.Lcst_begin21:
	.word	.Ltmp467-.Lfunc_begin21         # >> Call Site 1 <<
	.word	.Ltmp468-.Ltmp467               #   Call between .Ltmp467 and .Ltmp468
	.word	.Ltmp469-.Lfunc_begin21         #     jumps to .Ltmp469
	.byte	0                               #   On action: cleanup
	.word	.Ltmp473-.Lfunc_begin21         # >> Call Site 2 <<
	.word	.Ltmp474-.Ltmp473               #   Call between .Ltmp473 and .Ltmp474
	.word	.Ltmp475-.Lfunc_begin21         #     jumps to .Ltmp475
	.byte	1                               #   On action: 1
	.word	.Ltmp470-.Lfunc_begin21         # >> Call Site 3 <<
	.word	.Ltmp471-.Ltmp470               #   Call between .Ltmp470 and .Ltmp471
	.word	.Ltmp472-.Lfunc_begin21         #     jumps to .Ltmp472
	.byte	1                               #   On action: 1
	.word	.Ltmp471-.Lfunc_begin21         # >> Call Site 4 <<
	.word	.Lfunc_end74-.Ltmp471           #   Call between .Ltmp471 and .Lfunc_end74
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end21:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase9:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv
	.type	_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv,@function
_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv: # @"_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv"
# %bb.0:
	li	a0, 1
	ret
.Lfunc_end75:
	.size	_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv, .Lfunc_end75-_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv
                                        # -- End function
	.section	.text._ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev,"axG",@progbits,_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev,comdat
	.weak	_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev # -- Begin function _ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev
	.p2align	1
	.type	_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev,@function
_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev: # @_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt19__codecvt_utf8_baseIwED2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end76:
	.size	_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev, .Lfunc_end76-_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev
                                        # -- End function
	.section	.text._ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_,"axG",@progbits,_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_,comdat
	.weak	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_ # -- Begin function _ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_
	.p2align	1
	.type	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_,@function
_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_: # @_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_
.Lfunc_begin22:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception22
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
	mv	s1, a1
	lbu	a4, 24(a1)
	mv	a1, a3
	mv	s0, a2
	mv	s2, a0
	bnez	a4, .LBB77_2
# %bb.1:
	sw	zero, 16(s1)
	sw	zero, 12(s1)
.LBB77_2:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	lw	a3, 0(s1)
	sw	a0, 8(sp)
	addi	a4, s1, 12
	addi	a5, s1, 20
.Ltmp476:
	lui	a0, %hi(_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_)
	addi	a6, a0, %lo(_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_)
	addi	a2, sp, 8
	mv	a0, s0
	li	a7, 0
	call	_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RjT3_
.Ltmp477:
# %bb.3:
	beqz	a0, .LBB77_5
# %bb.4:
	lw	a0, 8(sp)
	sw	a0, 0(s2)
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	a1, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	sw	a1, 8(sp)
	j	.LBB77_12
.LBB77_5:
	lbu	a0, 25(s1)
	beqz	a0, .LBB77_20
# %bb.6:
	lw	a0, 4(s1)
	lw	a1, -4(a0)
	addi	a2, a0, -12
	bltz	a1, .LBB77_10
# %bb.7:
	lui	a3, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a3, a3, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	beq	a2, a3, .LBB77_11
# %bb.8:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB77_19
# %bb.9:
	addi	a1, a1, 1
	sw	a1, -4(a0)
	j	.LBB77_11
.LBB77_10:
.Ltmp478:
	addi	a1, sp, 15
	mv	a0, a2
	li	a2, 0
	call	_ZNSs4_Rep8_M_cloneERKSaIcEj
.Ltmp479:
.LBB77_11:
	lw	a1, 8(sp)
	sw	a0, 0(s2)
.LBB77_12:
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, a2, .LBB77_14
.LBB77_13:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB77_14:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB77_16
# %bb.15:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB77_17
.LBB77_16:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB77_17:
	bgtz	a2, .LBB77_13
# %bb.18:
	call	_ZdlPv
	j	.LBB77_13
.LBB77_19:
	addi	a1, a0, -4
	li	a2, 1
	amoadd.w.aqrl	zero, a2, (a1)
	j	.LBB77_11
.LBB77_20:
.Ltmp480:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt19__throw_range_errorPKc
.Ltmp481:
# %bb.21:
.LBB77_22:
.Ltmp482:
	mv	s0, a0
	addi	a0, sp, 8
	call	_ZNSsD2Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end77:
	.size	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_, .Lfunc_end77-_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_,"aG",@progbits,_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_,comdat
	.p2align	2, 0x0
GCC_except_table77:
.Lexception22:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end22-.Lcst_begin22
.Lcst_begin22:
	.word	.Ltmp476-.Lfunc_begin22         # >> Call Site 1 <<
	.word	.Ltmp481-.Ltmp476               #   Call between .Ltmp476 and .Ltmp481
	.word	.Ltmp482-.Lfunc_begin22         #     jumps to .Ltmp482
	.byte	0                               #   On action: cleanup
	.word	.Ltmp481-.Lfunc_begin22         # >> Call Site 2 <<
	.word	.Lfunc_end77-.Ltmp481           #   Call between .Ltmp481 and .Lfunc_end77
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end22:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_,"axG",@progbits,_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_,comdat
	.weak	_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_ # -- Begin function _ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_
	.p2align	1
	.type	_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_,@function
_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_: # @_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_
	.cfi_startproc
# %bb.0:
	lw	t0, 0(a0)
	lw	t1, 8(t0)
	jr	t1
.Lfunc_end78:
	.size	_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_, .Lfunc_end78-_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RjT3_,"axG",@progbits,_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RjT3_,comdat
	.weak	_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RjT3_ # -- Begin function _ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RjT3_
	.p2align	1
	.type	_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RjT3_,@function
_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RjT3_: # @_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RjT3_
	.cfi_startproc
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
	sw	s8, 40(sp)                      # 4-byte Folded Spill
	sw	s9, 36(sp)                      # 4-byte Folded Spill
	sw	s10, 32(sp)                     # 4-byte Folded Spill
	sw	s11, 28(sp)                     # 4-byte Folded Spill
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
	mv	s3, a2
	beq	a0, a1, .LBB79_33
# %bb.1:
	mv	s7, a7
	mv	s5, a6
	mv	s4, a4
	mv	s8, a1
	mv	s1, a0
	sw	a5, 16(sp)                      # 4-byte Folded Spill
	lw	a0, 0(a3)
	lw	a1, 32(a0)
	sw	s1, 24(sp)
	mv	a0, a3
	mv	s2, a3
	jalr	a1
	mv	s6, a0
	li	s0, 0
	lw	a0, 0(s3)
	addi	s9, s6, 1
	add	s7, s7, s2
	andi	s10, s5, 1
	lw	a2, -12(a0)
	lui	s11, 262144
	addi	s11, s11, -3
	li	s2, -1
	sw	s1, 12(sp)                      # 4-byte Folded Spill
	mv	a3, s1
.LBB79_2:                               # =>This Inner Loop Header: Depth=1
	sub	a0, s8, a3
	srai	a0, a0, 2
	mul	a1, a0, s9
	add	a3, a1, a2
	bgeu	a3, s11, .LBB79_57
# %bb.3:                                #   in Loop: Header=BB79_2 Depth=1
	bgeu	a2, a3, .LBB79_5
# %bb.4:                                #   in Loop: Header=BB79_2 Depth=1
	mv	a0, s3
	li	a2, 0
	call	_ZNSs6appendEjc
	j	.LBB79_7
.LBB79_5:                               #   in Loop: Header=BB79_2 Depth=1
	bgeu	a3, a2, .LBB79_7
# %bb.6:                                #   in Loop: Header=BB79_2 Depth=1
	neg	a2, a1
	mv	a0, s3
	mv	a1, a3
	li	a3, 0
	call	_ZNSs9_M_mutateEjjj
.LBB79_7:                               #   in Loop: Header=BB79_2 Depth=1
	lw	a6, 0(s3)
	lw	a0, -4(a6)
	bltz	a0, .LBB79_13
# %bb.8:                                #   in Loop: Header=BB79_2 Depth=1
	lw	a1, -12(a6)
	beqz	a1, .LBB79_13
# %bb.9:                                #   in Loop: Header=BB79_2 Depth=1
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB79_31
# %bb.10:                               #   in Loop: Header=BB79_2 Depth=1
	blez	a0, .LBB79_12
.LBB79_11:                              #   in Loop: Header=BB79_2 Depth=1
	mv	a0, s3
	li	a1, 0
	li	a2, 0
	li	a3, 0
	call	_ZNSs9_M_mutateEjjj
.LBB79_12:                              #   in Loop: Header=BB79_2 Depth=1
	lw	a6, 0(s3)
	sw	s2, -4(a6)
.LBB79_13:                              #   in Loop: Header=BB79_2 Depth=1
	add	s0, s0, a6
	sw	s0, 20(sp)
	lw	s0, -12(a6)
	lw	a0, -4(a6)
	bltz	a0, .LBB79_19
# %bb.14:                               #   in Loop: Header=BB79_2 Depth=1
	beqz	s0, .LBB79_19
# %bb.15:                               #   in Loop: Header=BB79_2 Depth=1
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB79_30
# %bb.16:                               #   in Loop: Header=BB79_2 Depth=1
	blez	a0, .LBB79_18
.LBB79_17:                              #   in Loop: Header=BB79_2 Depth=1
	mv	a0, s3
	li	a1, 0
	li	a2, 0
	li	a3, 0
	call	_ZNSs9_M_mutateEjjj
.LBB79_18:                              #   in Loop: Header=BB79_2 Depth=1
	lw	a6, 0(s3)
	sw	s2, -4(a6)
.LBB79_19:                              #   in Loop: Header=BB79_2 Depth=1
	mv	s1, s5
	beqz	s10, .LBB79_21
# %bb.20:                               #   in Loop: Header=BB79_2 Depth=1
	lw	a0, 0(s7)
	add	a0, a0, s5
	lw	s1, -1(a0)
.LBB79_21:                              #   in Loop: Header=BB79_2 Depth=1
	lw	a2, 24(sp)
	lw	a5, 20(sp)
	add	a6, a6, s0
	addi	a4, sp, 24
	addi	a7, sp, 20
	mv	a0, s7
	mv	a1, s4
	mv	a3, s8
	jalr	s1
	lw	a1, 0(s3)
	lw	s0, 20(sp)
	lw	a2, -4(a1)
	bltz	a2, .LBB79_27
# %bb.22:                               #   in Loop: Header=BB79_2 Depth=1
	lw	a3, -12(a1)
	beqz	a3, .LBB79_27
# %bb.23:                               #   in Loop: Header=BB79_2 Depth=1
	lui	a3, %hi(__libc_single_threaded)
	lbu	a3, %lo(__libc_single_threaded)(a3)
	beqz	a3, .LBB79_32
# %bb.24:                               #   in Loop: Header=BB79_2 Depth=1
	blez	a2, .LBB79_26
.LBB79_25:                              #   in Loop: Header=BB79_2 Depth=1
	mv	s1, a0
	mv	a0, s3
	li	a1, 0
	li	a2, 0
	li	a3, 0
	call	_ZNSs9_M_mutateEjjj
	mv	a0, s1
.LBB79_26:                              #   in Loop: Header=BB79_2 Depth=1
	lw	a1, 0(s3)
	sw	s2, -4(a1)
.LBB79_27:                              #   in Loop: Header=BB79_2 Depth=1
	lw	a3, 24(sp)
	sub	s0, s0, a1
	li	a2, 1
	bne	a0, a2, .LBB79_37
# %bb.28:                               #   in Loop: Header=BB79_2 Depth=1
	beq	a3, s8, .LBB79_37
# %bb.29:                               #   in Loop: Header=BB79_2 Depth=1
	lw	a2, -12(a1)
	sub	a0, a2, s0
	bge	s6, a0, .LBB79_2
	j	.LBB79_40
.LBB79_30:                              #   in Loop: Header=BB79_2 Depth=1
	lw	a0, -4(a6)
	fence	r, rw
	bgtz	a0, .LBB79_17
	j	.LBB79_18
.LBB79_31:                              #   in Loop: Header=BB79_2 Depth=1
	lw	a0, -4(a6)
	fence	r, rw
	bgtz	a0, .LBB79_11
	j	.LBB79_12
.LBB79_32:                              #   in Loop: Header=BB79_2 Depth=1
	lw	a2, -4(a1)
	fence	r, rw
	bgtz	a2, .LBB79_25
	j	.LBB79_26
.LBB79_33:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	lw	a1, 0(s3)
	beqz	a0, .LBB79_47
# %bb.34:
	lw	a2, -4(a1)
	addi	a0, a1, -12
	blez	a2, .LBB79_48
.LBB79_35:
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s0, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, s0, .LBB79_51
.LBB79_36:
	addi	s0, s0, 12
	sw	s0, 0(s3)
	j	.LBB79_49
.LBB79_37:
	li	a2, 2
	bne	a0, a2, .LBB79_39
# %bb.38:
	li	a0, 0
	lw	s1, 16(sp)                      # 4-byte Folded Reload
	j	.LBB79_46
.LBB79_39:
	lw	a2, -12(a1)
.LBB79_40:
	lui	a0, 262144
	addi	a0, a0, -3
	bgeu	s0, a0, .LBB79_57
# %bb.41:
	lw	s1, 16(sp)                      # 4-byte Folded Reload
	bgeu	a2, s0, .LBB79_43
# %bb.42:
	sub	a1, s0, a2
	mv	a0, s3
	li	a2, 0
	call	_ZNSs6appendEjc
	j	.LBB79_45
.LBB79_43:
	bgeu	s0, a2, .LBB79_45
# %bb.44:
	sub	a2, a2, s0
	mv	a0, s3
	mv	a1, s0
	li	a3, 0
	call	_ZNSs9_M_mutateEjjj
.LBB79_45:
	lw	a3, 24(sp)
	li	a0, 1
.LBB79_46:
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	sub	a1, a3, a1
	srai	a1, a1, 2
	sw	a1, 0(s1)
	j	.LBB79_50
.LBB79_47:
	lw	a2, -4(a1)
	fence	r, rw
	lw	a1, 0(s3)
	addi	a0, a1, -12
	bgtz	a2, .LBB79_35
.LBB79_48:
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, a2, .LBB79_53
.LBB79_49:
	sw	zero, 0(a5)
	li	a0, 1
.LBB79_50:
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	lw	s0, 72(sp)                      # 4-byte Folded Reload
	lw	s1, 68(sp)                      # 4-byte Folded Reload
	lw	s2, 64(sp)                      # 4-byte Folded Reload
	lw	s3, 60(sp)                      # 4-byte Folded Reload
	lw	s4, 56(sp)                      # 4-byte Folded Reload
	lw	s5, 52(sp)                      # 4-byte Folded Reload
	lw	s6, 48(sp)                      # 4-byte Folded Reload
	lw	s7, 44(sp)                      # 4-byte Folded Reload
	lw	s8, 40(sp)                      # 4-byte Folded Reload
	lw	s9, 36(sp)                      # 4-byte Folded Reload
	lw	s10, 32(sp)                     # 4-byte Folded Reload
	lw	s11, 28(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 80
	ret
.LBB79_51:
	mv	a4, a5
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB79_54
# %bb.52:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB79_55
.LBB79_53:
	sw	zero, -4(a1)
	sw	zero, -12(a1)
	sb	zero, 0(a1)
	j	.LBB79_49
.LBB79_54:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB79_55:
	mv	a5, a4
	bgtz	a2, .LBB79_36
# %bb.56:
	mv	s1, a5
	call	_ZdlPv
	mv	a5, s1
	j	.LBB79_36
.LBB79_57:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end79:
	.size	_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RjT3_, .Lfunc_end79-_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RjT3_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_,"axG",@progbits,_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_,comdat
	.weak	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_ # -- Begin function _ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_
	.p2align	1
	.type	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_,@function
_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_: # @_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_
.Lfunc_begin23:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception23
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
	mv	s1, a1
	lbu	a4, 24(a1)
	mv	a1, a3
	mv	s0, a2
	mv	s2, a0
	bnez	a4, .LBB80_2
# %bb.1:
	sw	zero, 16(s1)
	sw	zero, 12(s1)
.LBB80_2:
	lui	a0, %hi(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE+12)
	addi	a0, a0, %lo(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE+12)
	lw	a3, 0(s1)
	sw	a0, 8(sp)
	addi	a4, s1, 12
	addi	a5, s1, 20
.Ltmp483:
	lui	a0, %hi(_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_)
	addi	a6, a0, %lo(_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_)
	addi	a2, sp, 8
	mv	a0, s0
	li	a7, 0
	call	_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RjT3_
.Ltmp484:
# %bb.3:
	beqz	a0, .LBB80_5
# %bb.4:
	lw	a0, 8(sp)
	sw	a0, 0(s2)
	lui	a0, %hi(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE+12)
	addi	a1, a0, %lo(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE+12)
	sw	a1, 8(sp)
	j	.LBB80_12
.LBB80_5:
	lbu	a0, 25(s1)
	beqz	a0, .LBB80_20
# %bb.6:
	lw	a0, 8(s1)
	lw	a1, -4(a0)
	addi	a2, a0, -12
	bltz	a1, .LBB80_10
# %bb.7:
	lui	a3, %hi(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	addi	a3, a3, %lo(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	beq	a2, a3, .LBB80_11
# %bb.8:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB80_19
# %bb.9:
	addi	a1, a1, 1
	sw	a1, -4(a0)
	j	.LBB80_11
.LBB80_10:
.Ltmp485:
	addi	a1, sp, 15
	mv	a0, a2
	li	a2, 0
	call	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j
.Ltmp486:
.LBB80_11:
	lw	a1, 8(sp)
	sw	a0, 0(s2)
.LBB80_12:
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	bne	a0, a2, .LBB80_14
.LBB80_13:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB80_14:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB80_16
# %bb.15:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB80_17
.LBB80_16:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB80_17:
	bgtz	a2, .LBB80_13
# %bb.18:
	call	_ZdlPv
	j	.LBB80_13
.LBB80_19:
	addi	a1, a0, -4
	li	a2, 1
	amoadd.w.aqrl	zero, a2, (a1)
	j	.LBB80_11
.LBB80_20:
.Ltmp487:
	lui	a0, %hi(.L.str.53)
	addi	a0, a0, %lo(.L.str.53)
	call	_ZSt19__throw_range_errorPKc
.Ltmp488:
# %bb.21:
.LBB80_22:
.Ltmp489:
	mv	s0, a0
	addi	a0, sp, 8
	call	_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end80:
	.size	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_, .Lfunc_end80-_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_,"aG",@progbits,_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_,comdat
	.p2align	2, 0x0
GCC_except_table80:
.Lexception23:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end23-.Lcst_begin23
.Lcst_begin23:
	.word	.Ltmp483-.Lfunc_begin23         # >> Call Site 1 <<
	.word	.Ltmp488-.Ltmp483               #   Call between .Ltmp483 and .Ltmp488
	.word	.Ltmp489-.Lfunc_begin23         #     jumps to .Ltmp489
	.byte	0                               #   On action: cleanup
	.word	.Ltmp488-.Lfunc_begin23         # >> Call Site 2 <<
	.word	.Lfunc_end80-.Ltmp488           #   Call between .Ltmp488 and .Lfunc_end80
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end23:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_,"axG",@progbits,_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_,comdat
	.weak	_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_ # -- Begin function _ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_
	.p2align	1
	.type	_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_,@function
_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_: # @_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_
	.cfi_startproc
# %bb.0:
	lw	t0, 0(a0)
	lw	t1, 16(t0)
	jr	t1
.Lfunc_end81:
	.size	_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_, .Lfunc_end81-_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RjT3_,"axG",@progbits,_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RjT3_,comdat
	.weak	_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RjT3_ # -- Begin function _ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RjT3_
	.p2align	1
	.type	_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RjT3_,@function
_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RjT3_: # @_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RjT3_
	.cfi_startproc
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
	sw	s8, 40(sp)                      # 4-byte Folded Spill
	sw	s9, 36(sp)                      # 4-byte Folded Spill
	sw	s10, 32(sp)                     # 4-byte Folded Spill
	sw	s11, 28(sp)                     # 4-byte Folded Spill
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
	mv	s3, a2
	beq	a0, a1, .LBB82_33
# %bb.1:
	mv	s7, a7
	mv	s5, a6
	mv	s4, a4
	mv	s8, a1
	mv	s1, a0
	sw	a5, 16(sp)                      # 4-byte Folded Spill
	lw	a0, 0(a3)
	lw	a1, 32(a0)
	sw	s1, 24(sp)
	mv	a0, a3
	mv	s2, a3
	jalr	a1
	mv	s6, a0
	li	s0, 0
	lw	a0, 0(s3)
	addi	s9, s6, 1
	add	s7, s7, s2
	andi	s10, s5, 1
	lw	a2, -12(a0)
	lui	s11, 65536
	addi	s11, s11, -1
	li	s2, -1
	sw	s1, 12(sp)                      # 4-byte Folded Spill
	mv	a3, s1
.LBB82_2:                               # =>This Inner Loop Header: Depth=1
	sub	a0, s8, a3
	mul	a1, a0, s9
	add	a3, a1, a2
	bgeu	a3, s11, .LBB82_57
# %bb.3:                                #   in Loop: Header=BB82_2 Depth=1
	bgeu	a2, a3, .LBB82_5
# %bb.4:                                #   in Loop: Header=BB82_2 Depth=1
	mv	a0, s3
	li	a2, 0
	call	_ZNSbIwSt11char_traitsIwESaIwEE6appendEjw
	j	.LBB82_7
.LBB82_5:                               #   in Loop: Header=BB82_2 Depth=1
	bgeu	a3, a2, .LBB82_7
# %bb.6:                                #   in Loop: Header=BB82_2 Depth=1
	neg	a2, a1
	mv	a0, s3
	mv	a1, a3
	li	a3, 0
	call	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
.LBB82_7:                               #   in Loop: Header=BB82_2 Depth=1
	lw	a6, 0(s3)
	lw	a0, -4(a6)
	bltz	a0, .LBB82_13
# %bb.8:                                #   in Loop: Header=BB82_2 Depth=1
	lw	a1, -12(a6)
	beqz	a1, .LBB82_13
# %bb.9:                                #   in Loop: Header=BB82_2 Depth=1
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB82_31
# %bb.10:                               #   in Loop: Header=BB82_2 Depth=1
	blez	a0, .LBB82_12
.LBB82_11:                              #   in Loop: Header=BB82_2 Depth=1
	mv	a0, s3
	li	a1, 0
	li	a2, 0
	li	a3, 0
	call	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
.LBB82_12:                              #   in Loop: Header=BB82_2 Depth=1
	lw	a6, 0(s3)
	sw	s2, -4(a6)
.LBB82_13:                              #   in Loop: Header=BB82_2 Depth=1
	slli	s0, s0, 2
	add	s0, s0, a6
	sw	s0, 20(sp)
	lw	s0, -12(a6)
	lw	a0, -4(a6)
	bltz	a0, .LBB82_19
# %bb.14:                               #   in Loop: Header=BB82_2 Depth=1
	beqz	s0, .LBB82_19
# %bb.15:                               #   in Loop: Header=BB82_2 Depth=1
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB82_30
# %bb.16:                               #   in Loop: Header=BB82_2 Depth=1
	blez	a0, .LBB82_18
.LBB82_17:                              #   in Loop: Header=BB82_2 Depth=1
	mv	a0, s3
	li	a1, 0
	li	a2, 0
	li	a3, 0
	call	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
.LBB82_18:                              #   in Loop: Header=BB82_2 Depth=1
	lw	a6, 0(s3)
	sw	s2, -4(a6)
.LBB82_19:                              #   in Loop: Header=BB82_2 Depth=1
	mv	s1, s5
	beqz	s10, .LBB82_21
# %bb.20:                               #   in Loop: Header=BB82_2 Depth=1
	lw	a0, 0(s7)
	add	a0, a0, s5
	lw	s1, -1(a0)
.LBB82_21:                              #   in Loop: Header=BB82_2 Depth=1
	lw	a2, 24(sp)
	lw	a5, 20(sp)
	slli	s0, s0, 2
	add	a6, a6, s0
	addi	a4, sp, 24
	addi	a7, sp, 20
	mv	a0, s7
	mv	a1, s4
	mv	a3, s8
	jalr	s1
	lw	a1, 0(s3)
	lw	s0, 20(sp)
	lw	a2, -4(a1)
	bltz	a2, .LBB82_27
# %bb.22:                               #   in Loop: Header=BB82_2 Depth=1
	lw	a3, -12(a1)
	beqz	a3, .LBB82_27
# %bb.23:                               #   in Loop: Header=BB82_2 Depth=1
	lui	a3, %hi(__libc_single_threaded)
	lbu	a3, %lo(__libc_single_threaded)(a3)
	beqz	a3, .LBB82_32
# %bb.24:                               #   in Loop: Header=BB82_2 Depth=1
	blez	a2, .LBB82_26
.LBB82_25:                              #   in Loop: Header=BB82_2 Depth=1
	mv	s1, a0
	mv	a0, s3
	li	a1, 0
	li	a2, 0
	li	a3, 0
	call	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
	mv	a0, s1
.LBB82_26:                              #   in Loop: Header=BB82_2 Depth=1
	lw	a1, 0(s3)
	sw	s2, -4(a1)
.LBB82_27:                              #   in Loop: Header=BB82_2 Depth=1
	lw	a3, 24(sp)
	sub	s0, s0, a1
	srai	s0, s0, 2
	li	a2, 1
	bne	a0, a2, .LBB82_37
# %bb.28:                               #   in Loop: Header=BB82_2 Depth=1
	beq	a3, s8, .LBB82_37
# %bb.29:                               #   in Loop: Header=BB82_2 Depth=1
	lw	a2, -12(a1)
	sub	a0, a2, s0
	bge	s6, a0, .LBB82_2
	j	.LBB82_40
.LBB82_30:                              #   in Loop: Header=BB82_2 Depth=1
	lw	a0, -4(a6)
	fence	r, rw
	bgtz	a0, .LBB82_17
	j	.LBB82_18
.LBB82_31:                              #   in Loop: Header=BB82_2 Depth=1
	lw	a0, -4(a6)
	fence	r, rw
	bgtz	a0, .LBB82_11
	j	.LBB82_12
.LBB82_32:                              #   in Loop: Header=BB82_2 Depth=1
	lw	a2, -4(a1)
	fence	r, rw
	bgtz	a2, .LBB82_25
	j	.LBB82_26
.LBB82_33:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	lw	a1, 0(s3)
	beqz	a0, .LBB82_47
# %bb.34:
	lw	a2, -4(a1)
	addi	a0, a1, -12
	blez	a2, .LBB82_48
.LBB82_35:
	lui	a2, %hi(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	addi	s0, a2, %lo(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	bne	a0, s0, .LBB82_51
.LBB82_36:
	addi	s0, s0, 12
	sw	s0, 0(s3)
	j	.LBB82_49
.LBB82_37:
	li	a2, 2
	bne	a0, a2, .LBB82_39
# %bb.38:
	li	a0, 0
	lw	s1, 16(sp)                      # 4-byte Folded Reload
	j	.LBB82_46
.LBB82_39:
	lw	a2, -12(a1)
.LBB82_40:
	lui	a0, 65536
	addi	a0, a0, -1
	bgeu	s0, a0, .LBB82_57
# %bb.41:
	lw	s1, 16(sp)                      # 4-byte Folded Reload
	bgeu	a2, s0, .LBB82_43
# %bb.42:
	sub	a1, s0, a2
	mv	a0, s3
	li	a2, 0
	call	_ZNSbIwSt11char_traitsIwESaIwEE6appendEjw
	j	.LBB82_45
.LBB82_43:
	bgeu	s0, a2, .LBB82_45
# %bb.44:
	sub	a2, a2, s0
	mv	a0, s3
	mv	a1, s0
	li	a3, 0
	call	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
.LBB82_45:
	lw	a3, 24(sp)
	li	a0, 1
.LBB82_46:
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	sub	a1, a3, a1
	sw	a1, 0(s1)
	j	.LBB82_50
.LBB82_47:
	lw	a2, -4(a1)
	fence	r, rw
	lw	a1, 0(s3)
	addi	a0, a1, -12
	bgtz	a2, .LBB82_35
.LBB82_48:
	lui	a2, %hi(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	bne	a0, a2, .LBB82_53
.LBB82_49:
	sw	zero, 0(a5)
	li	a0, 1
.LBB82_50:
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	lw	s0, 72(sp)                      # 4-byte Folded Reload
	lw	s1, 68(sp)                      # 4-byte Folded Reload
	lw	s2, 64(sp)                      # 4-byte Folded Reload
	lw	s3, 60(sp)                      # 4-byte Folded Reload
	lw	s4, 56(sp)                      # 4-byte Folded Reload
	lw	s5, 52(sp)                      # 4-byte Folded Reload
	lw	s6, 48(sp)                      # 4-byte Folded Reload
	lw	s7, 44(sp)                      # 4-byte Folded Reload
	lw	s8, 40(sp)                      # 4-byte Folded Reload
	lw	s9, 36(sp)                      # 4-byte Folded Reload
	lw	s10, 32(sp)                     # 4-byte Folded Reload
	lw	s11, 28(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 80
	ret
.LBB82_51:
	mv	a4, a5
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB82_54
# %bb.52:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB82_55
.LBB82_53:
	sw	zero, -4(a1)
	sw	zero, -12(a1)
	sw	zero, 0(a1)
	j	.LBB82_49
.LBB82_54:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB82_55:
	mv	a5, a4
	bgtz	a2, .LBB82_36
# %bb.56:
	mv	s1, a5
	call	_ZdlPv
	mv	a5, s1
	j	.LBB82_36
.LBB82_57:
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end82:
	.size	_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RjT3_, .Lfunc_end82-_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RjT3_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSbIwSt11char_traitsIwESaIwEE6appendEjw,"axG",@progbits,_ZNSbIwSt11char_traitsIwESaIwEE6appendEjw,comdat
	.weak	_ZNSbIwSt11char_traitsIwESaIwEE6appendEjw # -- Begin function _ZNSbIwSt11char_traitsIwESaIwEE6appendEjw
	.p2align	1
	.type	_ZNSbIwSt11char_traitsIwESaIwEE6appendEjw,@function
_ZNSbIwSt11char_traitsIwESaIwEE6appendEjw: # @_ZNSbIwSt11char_traitsIwESaIwEE6appendEjw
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
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	mv	s0, a0
	beqz	a1, .LBB83_18
# %bb.1:
	mv	s1, a1
	lw	a0, 0(s0)
	lw	s3, -12(a0)
	lui	a1, 65536
	addi	a1, a1, -2
	sub	a1, a1, s3
	bltu	a1, s1, .LBB83_25
# %bb.2:
	mv	s2, a2
	lw	a1, -8(a0)
	add	s3, s3, s1
	bltu	a1, s3, .LBB83_7
# %bb.3:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB83_5
# %bb.4:
	lw	a1, -4(a0)
	bgtz	a1, .LBB83_6
	j	.LBB83_14
.LBB83_5:
	lw	a1, -4(a0)
	fence	r, rw
	lw	a0, 0(s0)
	blez	a1, .LBB83_14
.LBB83_6:
	lw	a1, -8(a0)
.LBB83_7:
	bgeu	a1, s3, .LBB83_9
# %bb.8:
	mv	a1, s3
	j	.LBB83_12
.LBB83_9:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB83_11
# %bb.10:
	lw	a2, -4(a0)
	bgtz	a2, .LBB83_12
	j	.LBB83_14
.LBB83_11:
	lw	a2, -4(a0)
	fence	r, rw
	lw	a0, 0(s0)
	blez	a2, .LBB83_14
.LBB83_12:
	lw	a2, -12(a0)
	addi	a0, a0, -12
	sub	a2, a1, a2
	addi	a1, sp, 7
	call	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j
	lw	a2, 0(s0)
	addi	a1, a2, -12
	lui	a3, %hi(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	addi	a3, a3, %lo(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	bne	a1, a3, .LBB83_20
.LBB83_13:
	sw	a0, 0(s0)
.LBB83_14:
	lw	a1, -12(a0)
	slli	a1, a1, 2
	li	a2, 1
	add	a1, a1, a0
	bne	s1, a2, .LBB83_16
# %bb.15:
	sw	s2, 0(a1)
	j	.LBB83_17
.LBB83_16:
	mv	a0, a1
	mv	a1, s2
	mv	a2, s1
	call	wmemset
	lw	a0, 0(s0)
.LBB83_17:
	addi	a1, a0, -12
	lui	a2, %hi(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	bne	a1, a2, .LBB83_19
.LBB83_18:
	mv	a0, s0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB83_19:
	sw	zero, -4(a0)
	sw	s3, -12(a0)
	slli	s3, s3, 2
	add	a0, a0, s3
	sw	zero, 0(a0)
	j	.LBB83_18
.LBB83_20:
	lui	a3, %hi(__libc_single_threaded)
	lbu	a3, %lo(__libc_single_threaded)(a3)
	beqz	a3, .LBB83_22
# %bb.21:
	lw	a3, -4(a2)
	addi	a4, a3, -1
	sw	a4, -4(a2)
	j	.LBB83_23
.LBB83_22:
	addi	a2, a2, -4
	li	a3, -1
	amoadd.w.aqrl	a3, a3, (a2)
.LBB83_23:
	bgtz	a3, .LBB83_13
# %bb.24:
	mv	s4, a0
	mv	a0, a1
	call	_ZdlPv
	mv	a0, s4
	j	.LBB83_13
.LBB83_25:
	lui	a0, %hi(.L.str.35)
	addi	a0, a0, %lo(.L.str.35)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end83:
	.size	_ZNSbIwSt11char_traitsIwESaIwEE6appendEjw, .Lfunc_end83-_ZNSbIwSt11char_traitsIwESaIwEE6appendEjw
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j,"axG",@progbits,_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j,comdat
	.weak	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j # -- Begin function _ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j
	.p2align	1
	.type	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j,@function
_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j: # @_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j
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
	lw	s1, 0(a0)
	add	a2, a2, s1
	lui	a0, 65536
	addi	a0, a0, -1
	bgeu	a2, a0, .LBB84_19
# %bb.1:
	lw	a1, 4(s2)
	slli	s0, a1, 1
	bgeu	a2, s0, .LBB84_4
# %bb.2:
	bgeu	a1, a2, .LBB84_5
.LBB84_3:
	slli	a0, s0, 2
	bltu	a1, s0, .LBB84_6
	j	.LBB84_10
.LBB84_4:
	mv	s0, a2
	bltu	a1, a2, .LBB84_3
.LBB84_5:
	mv	s0, a2
	slli	a0, a2, 2
	bgeu	a1, a2, .LBB84_10
.LBB84_6:
	addi	a1, a0, 32
	lui	a2, 1
	addi	a3, a2, 1
	bltu	a1, a3, .LBB84_10
# %bb.7:
	addi	a0, a2, -4
	and	a0, a0, a1
	sub	a2, a2, a0
	srli	a2, a2, 2
	add	s0, s0, a2
	lui	a0, 65536
	addi	a0, a0, -2
	bltu	s0, a0, .LBB84_9
# %bb.8:
	mv	s0, a0
.LBB84_9:
	slli	a0, s0, 2
.LBB84_10:
	addi	a0, a0, 16
	bltz	a0, .LBB84_17
# %bb.11:
	call	_Znwj
	sw	s0, 4(a0)
	sw	zero, 8(a0)
	addi	s0, a0, 12
	beqz	s1, .LBB84_15
# %bb.12:
	li	a3, 1
	addi	a1, s2, 12
	bne	s1, a3, .LBB84_14
# %bb.13:
	lw	a1, 0(a1)
	sw	a1, 0(s0)
	j	.LBB84_15
.LBB84_14:
	mv	s3, a0
	mv	a0, s0
	mv	a2, s1
	call	wmemcpy
	mv	a0, s3
.LBB84_15:
	lui	a1, %hi(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	addi	a1, a1, %lo(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	bne	a0, a1, .LBB84_18
.LBB84_16:
	mv	a0, s0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB84_17:
	call	_ZSt17__throw_bad_allocv
.LBB84_18:
	lw	a1, 0(s2)
	sw	zero, 8(a0)
	sw	a1, 0(a0)
	slli	a1, a1, 2
	add	a0, a0, a1
	sw	zero, 12(a0)
	j	.LBB84_16
.LBB84_19:
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end84:
	.size	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j, .Lfunc_end84-_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j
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
	bltu	a0, s7, .LBB85_4
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB85_23
# %bb.2:
	lw	a0, -4(s1)
	blez	a0, .LBB85_24
.LBB85_3:
	lw	s1, 0(s3)
.LBB85_4:
	lui	a0, 65536
	addi	a0, a0, -1
	bgeu	s7, a0, .LBB85_42
# %bb.5:
	lw	a1, -8(s1)
	slli	s0, a1, 1
	bgeu	s7, s0, .LBB85_8
# %bb.6:
	bgeu	a1, s7, .LBB85_9
.LBB85_7:
	slli	a0, s0, 2
	bltu	a1, s0, .LBB85_10
	j	.LBB85_14
.LBB85_8:
	mv	s0, s7
	bltu	a1, s7, .LBB85_7
.LBB85_9:
	mv	s0, s7
	slli	a0, s7, 2
	bgeu	a1, s7, .LBB85_14
.LBB85_10:
	addi	a1, a0, 32
	lui	a2, 1
	addi	a3, a2, 1
	bltu	a1, a3, .LBB85_14
# %bb.11:
	addi	a0, a2, -4
	and	a0, a0, a1
	sub	a2, a2, a0
	srli	a2, a2, 2
	add	s0, s0, a2
	lui	a0, 65536
	addi	a0, a0, -2
	bltu	s0, a0, .LBB85_13
# %bb.12:
	mv	s0, a0
.LBB85_13:
	slli	a0, s0, 2
.LBB85_14:
	addi	a0, a0, 16
	bltz	a0, .LBB85_36
# %bb.15:
	call	_Znwj
	sw	s0, 4(a0)
	sw	zero, 8(a0)
	addi	s6, a0, 12
	beqz	s8, .LBB85_18
# %bb.16:
	li	a1, 1
	bne	s8, a1, .LBB85_19
# %bb.17:
	lw	a1, 0(s1)
	sw	a1, 0(s6)
.LBB85_18:
	bne	s10, s9, .LBB85_20
	j	.LBB85_30
.LBB85_19:
	mv	s0, a0
	mv	a0, s6
	mv	a1, s1
	mv	a2, s8
	call	wmemcpy
	mv	a0, s0
	lw	s1, 0(s3)
	beq	s10, s9, .LBB85_30
.LBB85_20:
	beqz	s2, .LBB85_30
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
	bne	s2, a2, .LBB85_29
# %bb.22:
	lw	a1, 0(a1)
	sw	a1, 0(a0)
	j	.LBB85_30
.LBB85_23:
	lw	a0, -4(s1)
	fence	r, rw
	bgtz	a0, .LBB85_3
.LBB85_24:
	lw	s6, 0(s3)
	beq	s4, s5, .LBB85_32
# %bb.25:
	beq	s10, s9, .LBB85_32
# %bb.26:
	beqz	s2, .LBB85_32
# %bb.27:
	slli	s8, s8, 2
	add	a1, s6, s8
	slli	a0, s4, 2
	add	a0, a0, a1
	slli	s5, s5, 2
	li	a2, 1
	add	a1, a1, s5
	bne	s2, a2, .LBB85_34
# %bb.28:
	lw	a1, 0(a1)
	sw	a1, 0(a0)
	j	.LBB85_32
.LBB85_29:
	mv	a2, s2
	call	wmemcpy
	lw	s1, 0(s3)
.LBB85_30:
	addi	a0, s1, -12
	lui	a1, %hi(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	addi	a1, a1, %lo(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	bne	a0, a1, .LBB85_37
.LBB85_31:
	sw	s6, 0(s3)
.LBB85_32:
	addi	a0, s6, -12
	lui	a1, %hi(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	addi	a1, a1, %lo(_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE)
	bne	a0, a1, .LBB85_35
.LBB85_33:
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
.LBB85_34:
	mv	a2, s2
	call	wmemmove
	lw	s6, 0(s3)
	j	.LBB85_32
.LBB85_35:
	sw	zero, -4(s6)
	sw	s7, -12(s6)
	slli	s7, s7, 2
	add	s6, s6, s7
	sw	zero, 0(s6)
	j	.LBB85_33
.LBB85_36:
	call	_ZSt17__throw_bad_allocv
.LBB85_37:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB85_39
# %bb.38:
	lw	a1, -4(s1)
	addi	a2, a1, -1
	sw	a2, -4(s1)
	j	.LBB85_40
.LBB85_39:
	addi	s1, s1, -4
	li	a1, -1
	amoadd.w.aqrl	a1, a1, (s1)
.LBB85_40:
	bgtz	a1, .LBB85_31
# %bb.41:
	call	_ZdlPv
	j	.LBB85_31
.LBB85_42:
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end85:
	.size	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj, .Lfunc_end85-_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt9to_stringi,"axG",@progbits,_ZSt9to_stringi,comdat
	.weak	_ZSt9to_stringi                 # -- Begin function _ZSt9to_stringi
	.p2align	1
	.type	_ZSt9to_stringi,@function
_ZSt9to_stringi:                        # @_ZSt9to_stringi
.Lfunc_begin24:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception24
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
	mv	s2, a0
	srai	a0, a1, 31
	xor	s0, a1, a0
	sub	s8, s0, a0
	li	a0, 10
	li	s7, 1
	bltu	s8, a0, .LBB86_9
# %bb.1:
	li	s7, 4
	li	a0, 99
	li	a2, 999
	li	a6, 625
	lui	a3, 858993
	addi	a4, a3, 1881
	lui	a3, 24
	addi	a5, a3, 1695
	mv	a3, s8
.LBB86_2:                               # =>This Inner Loop Header: Depth=1
	bgeu	a0, a3, .LBB86_7
# %bb.3:                                #   in Loop: Header=BB86_2 Depth=1
	mv	s1, a3
	bgeu	a2, a3, .LBB86_8
# %bb.4:                                #   in Loop: Header=BB86_2 Depth=1
	srli	a3, s1, 4
	bltu	a3, a6, .LBB86_9
# %bb.5:                                #   in Loop: Header=BB86_2 Depth=1
	mulhu	a3, s1, a4
	srli	a3, a3, 13
	addi	s7, s7, 4
	bltu	a5, s1, .LBB86_2
# %bb.6:
	addi	s7, s7, -3
	j	.LBB86_9
.LBB86_7:
	addi	s7, s7, -2
	j	.LBB86_9
.LBB86_8:
	addi	s7, s7, -1
.LBB86_9:
	srli	s6, a1, 31
	add	s5, s7, s6
	beqz	s5, .LBB86_16
# %bb.10:
	lui	a0, 262144
	addi	a0, a0, -3
	bgeu	s5, a0, .LBB86_35
# %bb.11:
	srli	a0, s5, 2
	li	a1, 1017
	mv	s3, s5
	bltu	a0, a1, .LBB86_14
# %bb.12:
	addi	a0, s5, 29
	slli	a0, a0, 20
	srli	a0, a0, 20
	lui	a1, 1
	add	a1, a1, s5
	sub	s3, a1, a0
	lui	a0, 262144
	addi	a0, a0, -4
	bltu	s3, a0, .LBB86_14
# %bb.13:
	mv	s3, a0
.LBB86_14:
	addi	a0, s3, 13
	call	_Znwj
	mv	s4, a0
	sw	s3, 4(a0)
	sw	zero, 8(a0)
	li	a0, 1
	addi	s3, s4, 12
	bne	s5, a0, .LBB86_17
# %bb.15:
	li	a0, 45
	sb	a0, 0(s3)
	j	.LBB86_18
.LBB86_16:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	s3, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	j	.LBB86_19
.LBB86_17:
	li	a1, 45
	mv	a0, s3
	mv	a2, s5
	call	memset
.LBB86_18:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	s4, a0, .LBB86_34
.LBB86_19:
	sw	s3, 0(s2)
	lw	a0, -4(s3)
	bltz	a0, .LBB86_26
# %bb.20:
	lw	a1, -12(s3)
	beqz	a1, .LBB86_26
# %bb.21:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB86_23
# %bb.22:
	bgtz	a0, .LBB86_24
	j	.LBB86_25
.LBB86_23:
	lw	a0, -4(s3)
	fence	r, rw
	blez	a0, .LBB86_25
.LBB86_24:
.Ltmp490:
	mv	a0, s2
	li	a1, 0
	li	a2, 0
	li	a3, 0
	call	_ZNSs9_M_mutateEjjj
.Ltmp491:
.LBB86_25:
	lw	s3, 0(s2)
	li	a0, -1
	sw	a0, -4(s3)
.LBB86_26:
	li	a0, 100
	bltu	s8, a0, .LBB86_29
# %bb.27:
	add	s7, s7, s6
	add	a1, s7, s3
	addi	a1, a1, -1
	lui	a2, 335544
	addi	a3, a2, 1311
	lui	a2, %hi(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	addi	a4, a2, %lo(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	li	a5, 624
.LBB86_28:                              # =>This Inner Loop Header: Depth=1
	mulhu	a2, s8, a3
	srli	a2, a2, 5
	mul	s1, a2, a0
	sub	s0, s8, s1
	slli	s0, s0, 1
	add	s0, s0, a4
	lbu	s1, 1(s0)
	sb	s1, 0(a1)
	lbu	s1, 0(s0)
	sb	s1, -1(a1)
	srli	s1, s8, 4
	addi	a1, a1, -2
	mv	s8, a2
	bltu	a5, s1, .LBB86_28
	j	.LBB86_30
.LBB86_29:
	mv	a2, s8
.LBB86_30:
	li	a0, 10
	add	s3, s3, s6
	bltu	a2, a0, .LBB86_32
# %bb.31:
	slli	a2, a2, 1
	lui	a0, %hi(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	addi	a0, a0, %lo(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	add	a0, a0, a2
	lbu	a1, 1(a0)
	sb	a1, 1(s3)
	lbu	a0, 0(a0)
	j	.LBB86_33
.LBB86_32:
	ori	a0, a2, 48
.LBB86_33:
	sb	a0, 0(s3)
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
	addi	sp, sp, 48
	ret
.LBB86_34:
	sw	zero, 8(s4)
	sw	s5, 0(s4)
	add	s5, s5, s3
	sb	zero, 0(s5)
	j	.LBB86_19
.LBB86_35:
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	call	_ZSt20__throw_length_errorPKc
.LBB86_36:
.Ltmp492:
	mv	s0, a0
	mv	a0, s2
	call	_ZNSsD2Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end86:
	.size	_ZSt9to_stringi, .Lfunc_end86-_ZSt9to_stringi
	.cfi_endproc
	.section	.gcc_except_table._ZSt9to_stringi,"aG",@progbits,_ZSt9to_stringi,comdat
	.p2align	2, 0x0
GCC_except_table86:
.Lexception24:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end24-.Lcst_begin24
.Lcst_begin24:
	.word	.Lfunc_begin24-.Lfunc_begin24   # >> Call Site 1 <<
	.word	.Ltmp490-.Lfunc_begin24         #   Call between .Lfunc_begin24 and .Ltmp490
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp490-.Lfunc_begin24         # >> Call Site 2 <<
	.word	.Ltmp491-.Ltmp490               #   Call between .Ltmp490 and .Ltmp491
	.word	.Ltmp492-.Lfunc_begin24         #     jumps to .Ltmp492
	.byte	0                               #   On action: cleanup
	.word	.Ltmp491-.Lfunc_begin24         # >> Call Site 3 <<
	.word	.Lfunc_end86-.Ltmp491           #   Call between .Ltmp491 and .Lfunc_end86
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end24:
	.p2align	2, 0x0
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d "
	.size	.L.str, 4

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"yz"
	.size	.L.str.1, 3

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"%s %s %zu\n"
	.size	.L.str.2, 11

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"q"
	.size	.L.str.3, 2

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"rs"
	.size	.L.str.4, 3

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"s"
	.size	.L.str.5, 2

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"/none/x"
	.size	.L.str.6, 8

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"failure "
	.size	.L.str.7, 9

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"a"
	.size	.L.str.8, 2

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"exception "
	.size	.L.str.9, 11

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"own"
	.size	.L.str.10, 4

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"disk"
	.size	.L.str.11, 5

	.type	_ZZ4mainE3cat,@object           # @_ZZ4mainE3cat
	.section	.sdata,"aw",@progbits
	.p2align	2, 0x0
_ZZ4mainE3cat:
	.word	_ZTV3Cat+8
	.size	_ZZ4mainE3cat, 4

	.type	_ZTV3Cat,@object                # @_ZTV3Cat
	.section	.rodata._ZTV3Cat,"aG",@progbits,_ZTV3Cat,comdat
	.weak	_ZTV3Cat
	.p2align	2, 0x0
_ZTV3Cat:
	.word	0
	.word	_ZTI3Cat
	.word	_ZNSt3_V214error_categoryD2Ev
	.word	_ZN3CatD0Ev
	.word	_ZNK3Cat4nameEv
	.word	_ZNK3Cat7messageEi
	.word	_ZNKSt3_V214error_category10_M_messageEi
	.word	_ZNKSt3_V214error_category23default_error_conditionEi
	.word	_ZNKSt3_V214error_category10equivalentEiRKSt15error_condition
	.word	_ZNKSt3_V214error_category10equivalentERKSt10error_codei
	.size	_ZTV3Cat, 40

	.type	_ZGVZ4mainE3cat,@object         # @_ZGVZ4mainE3cat
	.section	.sbss,"aw",@nobits
	.p2align	3, 0x0
_ZGVZ4mainE3cat:
	.quad	0                               # 0x0
	.size	_ZGVZ4mainE3cat, 8

	.hidden	__dso_handle
	.type	.L.str.12,@object               # @.str.12
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.12:
	.asciz	"bad "
	.size	.L.str.12, 5

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"arg"
	.size	.L.str.13, 4

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"zz"
	.size	.L.str.14, 3

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"abc"
	.size	.L.str.15, 4

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"one\ntwo words\n\nend"
	.size	.L.str.16, 19

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"["
	.size	.L.str.17, 2

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"]"
	.size	.L.str.18, 2

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"old.txt"
	.size	.L.str.19, 8

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"hi "
	.size	.L.str.20, 4

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"2.5"
	.size	.L.str.21, 4

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"a\"b"
	.size	.L.str.22, 4

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"10110"
	.size	.L.str.23, 6

	.type	.L.str.24,@object               # @.str.24
	.section	.rodata.str2.2,"aMS",@progbits,2
	.p2align	1, 0x0
.L.str.24:
	.half	97                              # 0x61
	.half	98                              # 0x62
	.half	0                               # 0x0
	.size	.L.str.24, 6

	.type	.L.str.25,@object               # @.str.25
	.p2align	1, 0x0
.L.str.25:
	.half	99                              # 0x63
	.half	0                               # 0x0
	.size	.L.str.25, 4

	.type	.L.str.26,@object               # @.str.26
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.26:
	.word	120                             # 0x78
	.word	120                             # 0x78
	.word	120                             # 0x78
	.word	0                               # 0x0
	.size	.L.str.26, 16

	.type	.L.str.27,@object               # @.str.27
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.27:
	.asciz	"later"
	.size	.L.str.27, 6

	.type	.L.str.28,@object               # @.str.28
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.28:
	.word	233                             # 0xe9
	.word	0                               # 0x0
	.size	.L.str.28, 8

	.type	.L.str.29,@object               # @.str.29
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.29:
	.asciz	"\303\251"
	.size	.L.str.29, 3

	.type	_ZTS3Cat,@object                # @_ZTS3Cat
	.section	.rodata._ZTS3Cat,"aG",@progbits,_ZTS3Cat,comdat
	.weak	_ZTS3Cat
_ZTS3Cat:
	.asciz	"3Cat"
	.size	_ZTS3Cat, 5

	.type	_ZTI3Cat,@object                # @_ZTI3Cat
	.section	.rodata._ZTI3Cat,"aG",@progbits,_ZTI3Cat,comdat
	.weak	_ZTI3Cat
	.p2align	2, 0x0
_ZTI3Cat:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTS3Cat
	.word	_ZTINSt3_V214error_categoryE
	.size	_ZTI3Cat, 12

	.type	.L.str.30,@object               # @.str.30
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.30:
	.asciz	"basic_string::_S_construct null not valid"
	.size	.L.str.30, 42

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"basic_string::_S_create"
	.size	.L.str.31, 24

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	": "
	.size	.L.str.32, 3

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"basic_string::insert"
	.size	.L.str.33, 21

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"%s: __pos (which is %zu) > this->size() (which is %zu)"
	.size	.L.str.34, 55

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"basic_string::append"
	.size	.L.str.35, 21

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"stoi"
	.size	.L.str.36, 5

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"%f"
	.size	.L.str.37, 3

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"stod"
	.size	.L.str.38, 5

	.type	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE,@object # @_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE
	.section	.bss._ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE,"awG",@nobits,_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE,comdat
	.weak	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE
	.p2align	2, 0x0
_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE:
	.zero	16
	.size	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE, 16

	.type	_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE,@object # @_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE
	.section	.bss._ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE,"awG",@nobits,_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE,comdat
	.weak	_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE
	.p2align	2, 0x0
_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE:
	.zero	16
	.size	_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE, 16

	.type	.L.str.41,@object               # @.str.41
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.41:
	.asciz	"basic_string::substr"
	.size	.L.str.41, 21

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	"basic_string::basic_string"
	.size	.L.str.42, 27

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"basic_string::assign"
	.size	.L.str.43, 21

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"basic_string::_M_replace_aux"
	.size	.L.str.44, 29

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"basic_string::resize"
	.size	.L.str.45, 21

	.type	.L.str.49,@object               # @.str.49
.L.str.49:
	.asciz	"bitset::_M_copy_from_ptr"
	.size	.L.str.49, 25

	.type	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,@object # @_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE, 52

	.type	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,@object # @_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE, 47

	.type	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,@object # @_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.p2align	2, 0x0
_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE, 8

	.type	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,@object # @_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,"aG",@progbits,_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.p2align	2, 0x0
_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.word	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE, 12

	.type	_ZTSNSt13__future_base13_State_baseV2E,@object # @_ZTSNSt13__future_base13_State_baseV2E
	.section	.rodata._ZTSNSt13__future_base13_State_baseV2E,"aG",@progbits,_ZTSNSt13__future_base13_State_baseV2E,comdat
	.weak	_ZTSNSt13__future_base13_State_baseV2E
_ZTSNSt13__future_base13_State_baseV2E:
	.asciz	"NSt13__future_base13_State_baseV2E"
	.size	_ZTSNSt13__future_base13_State_baseV2E, 35

	.type	_ZTINSt13__future_base13_State_baseV2E,@object # @_ZTINSt13__future_base13_State_baseV2E
	.section	.rodata._ZTINSt13__future_base13_State_baseV2E,"aG",@progbits,_ZTINSt13__future_base13_State_baseV2E,comdat
	.weak	_ZTINSt13__future_base13_State_baseV2E
	.p2align	2, 0x0
_ZTINSt13__future_base13_State_baseV2E:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTSNSt13__future_base13_State_baseV2E
	.size	_ZTINSt13__future_base13_State_baseV2E, 8

	.type	_ZTVNSt13__future_base13_State_baseV2E,@object # @_ZTVNSt13__future_base13_State_baseV2E
	.section	.rodata._ZTVNSt13__future_base13_State_baseV2E,"aG",@progbits,_ZTVNSt13__future_base13_State_baseV2E,comdat
	.weak	_ZTVNSt13__future_base13_State_baseV2E
	.p2align	2, 0x0
_ZTVNSt13__future_base13_State_baseV2E:
	.word	0
	.word	_ZTINSt13__future_base13_State_baseV2E
	.word	_ZNSt13__future_base13_State_baseV2D2Ev
	.word	_ZNSt13__future_base13_State_baseV2D0Ev
	.word	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.word	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base13_State_baseV2E, 24

	.type	_ZTVNSt13__future_base7_ResultIvEE,@object # @_ZTVNSt13__future_base7_ResultIvEE
	.section	.rodata._ZTVNSt13__future_base7_ResultIvEE,"aG",@progbits,_ZTVNSt13__future_base7_ResultIvEE,comdat
	.weak	_ZTVNSt13__future_base7_ResultIvEE
	.p2align	2, 0x0
_ZTVNSt13__future_base7_ResultIvEE:
	.word	0
	.word	_ZTINSt13__future_base7_ResultIvEE
	.word	_ZNSt13__future_base7_ResultIvE10_M_destroyEv
	.word	_ZNSt13__future_base12_Result_baseD2Ev
	.word	_ZNSt13__future_base7_ResultIvED0Ev
	.size	_ZTVNSt13__future_base7_ResultIvEE, 20

	.type	_ZTSNSt13__future_base7_ResultIvEE,@object # @_ZTSNSt13__future_base7_ResultIvEE
	.section	.rodata._ZTSNSt13__future_base7_ResultIvEE,"aG",@progbits,_ZTSNSt13__future_base7_ResultIvEE,comdat
	.weak	_ZTSNSt13__future_base7_ResultIvEE
_ZTSNSt13__future_base7_ResultIvEE:
	.asciz	"NSt13__future_base7_ResultIvEE"
	.size	_ZTSNSt13__future_base7_ResultIvEE, 31

	.type	_ZTINSt13__future_base7_ResultIvEE,@object # @_ZTINSt13__future_base7_ResultIvEE
	.section	.rodata._ZTINSt13__future_base7_ResultIvEE,"aG",@progbits,_ZTINSt13__future_base7_ResultIvEE,comdat
	.weak	_ZTINSt13__future_base7_ResultIvEE
	.p2align	2, 0x0
_ZTINSt13__future_base7_ResultIvEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt13__future_base7_ResultIvEE
	.word	_ZTINSt13__future_base12_Result_baseE
	.size	_ZTINSt13__future_base7_ResultIvEE, 12

	.type	.L.str.50,@object               # @.str.50
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.50:
	.asciz	"async\n"
	.size	.L.str.50, 7

	.type	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE,@object # @"_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
	.section	.rodata,"a",@progbits
_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE:
	.asciz	"NSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
	.size	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE, 140

	.type	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE,@object # @"_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
	.p2align	2, 0x0
_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE
	.size	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE, 8

	.type	_ZTSSt19_Sp_make_shared_tag,@object # @_ZTSSt19_Sp_make_shared_tag
	.section	.rodata._ZTSSt19_Sp_make_shared_tag,"aG",@progbits,_ZTSSt19_Sp_make_shared_tag,comdat
	.weak	_ZTSSt19_Sp_make_shared_tag
_ZTSSt19_Sp_make_shared_tag:
	.asciz	"St19_Sp_make_shared_tag"
	.size	_ZTSSt19_Sp_make_shared_tag, 24

	.type	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag,@object # @_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	.section	.rodata._ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag,"aG",@progbits,_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag,comdat
	.weak	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	.p2align	2, 0x0
_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag:
	.zero	8
	.size	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag, 8

	.type	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object # @"_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.word	0
	.word	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.word	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.word	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 28

	.type	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object # @"_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 148

	.type	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE,@object # @"_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.p2align	2, 0x0
_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.word	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 12

	.type	_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE,@object # @"_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
	.p2align	2, 0x0
_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE:
	.word	0
	.word	_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE
	.word	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev
	.word	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev
	.word	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv
	.word	_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE, 24

	.type	_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE,@object # @"_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE:
	.asciz	"NSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
	.size	_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE, 85

	.type	_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE,@object # @"_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
	.p2align	2, 0x0
_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE
	.word	_ZTINSt13__future_base13_State_baseV2E
	.size	_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE, 12

	.type	_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,@object # @_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.section	.rodata._ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,"aG",@progbits,_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,comdat
	.weak	_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.p2align	2, 0x0
_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE:
	.word	0
	.word	_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.word	_ZNSt19__codecvt_utf8_baseIwED2Ev
	.word	_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev
	.word	_ZNKSt19__codecvt_utf8_baseIwE6do_outER11__mbstate_tPKwS4_RS4_PcS6_RS6_
	.word	_ZNKSt19__codecvt_utf8_baseIwE10do_unshiftER11__mbstate_tPcS3_RS3_
	.word	_ZNKSt19__codecvt_utf8_baseIwE5do_inER11__mbstate_tPKcS4_RS4_PwS6_RS6_
	.word	_ZNKSt19__codecvt_utf8_baseIwE11do_encodingEv
	.word	_ZNKSt19__codecvt_utf8_baseIwE16do_always_noconvEv
	.word	_ZNKSt19__codecvt_utf8_baseIwE9do_lengthER11__mbstate_tPKcS4_j
	.word	_ZNKSt19__codecvt_utf8_baseIwE13do_max_lengthEv
	.size	_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE, 44

	.type	_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,@object # @_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.section	.rodata._ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,"aG",@progbits,_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,comdat
	.weak	_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE:
	.asciz	"St12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE"
	.size	_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE, 49

	.type	_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,@object # @_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.section	.rodata._ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,"aG",@progbits,_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,comdat
	.weak	_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.p2align	2, 0x0
_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.word	_ZTISt19__codecvt_utf8_baseIwE
	.size	_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE, 12

	.type	.L.str.52,@object               # @.str.52
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.52:
	.asciz	"wstring_convert::to_bytes"
	.size	.L.str.52, 26

	.type	.L.str.53,@object               # @.str.53
.L.str.53:
	.asciz	"wstring_convert::from_bytes"
	.size	.L.str.53, 28

	.type	.L.str.54,@object               # @.str.54
.L.str.54:
	.asciz	"mine"
	.size	.L.str.54, 5

	.type	.L.str.55,@object               # @.str.55
.L.str.55:
	.asciz	"code "
	.size	.L.str.55, 6

	.type	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits,@object # @__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits:
	.asciz	"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.size	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits, 201

	.section	".linker-options","e",@llvm_linker_options
	.data
	.p2align	2, 0x0
.L_ZTIN10__cxxabiv115__forced_unwindE.DW.stub:
	.word	_ZTIN10__cxxabiv115__forced_unwindE
.L_ZTINSt8ios_base7failureE.DW.stub:
	.word	_ZTINSt8ios_base7failureE
.L_ZTISt11logic_error.DW.stub:
	.word	_ZTISt11logic_error
.L_ZTISt12out_of_range.DW.stub:
	.word	_ZTISt12out_of_range
.L_ZTISt12system_error.DW.stub:
	.word	_ZTISt12system_error
.L_ZTISt13runtime_error.DW.stub:
	.word	_ZTISt13runtime_error
.L_ZTISt9exception.DW.stub:
	.word	_ZTISt9exception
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
	.addrsig_sym vsnprintf
	.addrsig_sym _ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv
	.addrsig_sym _ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.addrsig_sym __once_proxy
	.addrsig_sym _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.addrsig_sym _ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_
	.addrsig_sym _ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_
	.addrsig_sym _Unwind_Resume
	.addrsig_sym _ZSt4cout
	.addrsig_sym _ZTINSt8ios_base7failureE
	.addrsig_sym _ZTISt9exception
	.addrsig_sym _ZTISt12system_error
	.addrsig_sym _ZZ4mainE3cat
	.addrsig_sym _ZGVZ4mainE3cat
	.addrsig_sym __dso_handle
	.addrsig_sym _ZTISt11logic_error
	.addrsig_sym _ZTISt16invalid_argument
	.addrsig_sym _ZTISt12out_of_range
	.addrsig_sym _ZTISt13runtime_error
	.addrsig_sym _ZTVN10__cxxabiv120__si_class_type_infoE
	.addrsig_sym _ZTS3Cat
	.addrsig_sym _ZTINSt3_V214error_categoryE
	.addrsig_sym _ZTI3Cat
	.addrsig_sym _ZNSs4_Rep20_S_empty_rep_storageE
	.addrsig_sym _ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE
	.addrsig_sym _ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE
	.addrsig_sym _ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE
	.addrsig_sym _ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTVN10__cxxabiv117__class_type_infoE
	.addrsig_sym _ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTSNSt13__future_base13_State_baseV2E
	.addrsig_sym _ZTINSt13__future_base13_State_baseV2E
	.addrsig_sym _ZTSNSt13__future_base7_ResultIvEE
	.addrsig_sym _ZTINSt13__future_base12_Result_baseE
	.addrsig_sym _ZTINSt13__future_base7_ResultIvEE
	.addrsig_sym _ZTIN10__cxxabiv115__forced_unwindE
	.addrsig_sym _ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE
	.addrsig_sym _ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE
	.addrsig_sym _ZTSSt19_Sp_make_shared_tag
	.addrsig_sym _ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	.addrsig_sym _ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE
	.addrsig_sym _ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE
	.addrsig_sym _ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.addrsig_sym _ZTISt19__codecvt_utf8_baseIwE
	.addrsig_sym _ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE

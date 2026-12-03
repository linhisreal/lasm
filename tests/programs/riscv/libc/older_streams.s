	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"older_streams.cpp"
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
	addi	sp, sp, -1488
	.cfi_def_cfa_offset 1488
	sw	ra, 1484(sp)                    # 4-byte Folded Spill
	sw	s0, 1480(sp)                    # 4-byte Folded Spill
	sw	s1, 1476(sp)                    # 4-byte Folded Spill
	sw	s2, 1472(sp)                    # 4-byte Folded Spill
	sw	s3, 1468(sp)                    # 4-byte Folded Spill
	sw	s4, 1464(sp)                    # 4-byte Folded Spill
	sw	s5, 1460(sp)                    # 4-byte Folded Spill
	sw	s6, 1456(sp)                    # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	addi	a0, sp, 1272
	call	_ZNSt10ostrstreamC1Ev
.Ltmp0:
	lui	a0, %hi(.L.str)
	addi	a1, a0, %lo(.L.str)
	addi	a0, sp, 1272
	li	a2, 8
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp1:
# %bb.1:
.Ltmp2:
	addi	a0, sp, 1272
	li	a1, 42
	call	_ZNSolsEi
.Ltmp3:
# %bb.2:
	li	a1, 32
	sb	a1, 232(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	beqz	a1, .LBB0_4
# %bb.3:
.Ltmp4:
	addi	a1, sp, 232
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp5:
	j	.LBB0_5
.LBB0_4:
.Ltmp6:
	li	a1, 32
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
.Ltmp7:
.LBB0_5:
.Ltmp8:
	lui	a2, 262208
	li	a1, 0
	call	_ZNSo9_M_insertIdEERSoT_
.Ltmp9:
# %bb.6:
.Ltmp10:
	mv	s0, a0
	lui	a0, %hi(.L.str.1)
	addi	a1, a0, %lo(.L.str.1)
	li	a2, 41
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp11:
# %bb.7:
.Ltmp12:
	mv	a0, s0
	li	a1, 0
	call	_ZNSo3putEc
.Ltmp13:
# %bb.8:
	addi	a0, sp, 1272
	call	_ZNSt10ostrstream3strEv
	beqz	a0, .LBB0_10
# %bb.9:
	mv	s0, a0
	call	strlen
	mv	a2, a0
.Ltmp14:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	mv	a1, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp15:
	j	.LBB0_11
.LBB0_10:
	lui	a0, %hi(_ZSt4cout)
	lw	a1, %lo(_ZSt4cout)(a0)
	lw	a1, -12(a1)
	addi	a0, a0, %lo(_ZSt4cout)
	add	a0, a0, a1
	lw	a1, 20(a0)
	ori	a1, a1, 1
.Ltmp16:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.Ltmp17:
.LBB0_11:
.Ltmp18:
	lui	a0, %hi(_ZSt4cout)
	addi	s0, a0, %lo(_ZSt4cout)
	lui	a0, %hi(.L.str.2)
	addi	a1, a0, %lo(.L.str.2)
	li	a2, 3
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp19:
# %bb.12:
	addi	a0, sp, 1272
	call	_ZNKSt10ostrstream6pcountEv
	mv	a1, a0
.Ltmp20:
	mv	a0, s0
	call	_ZNSolsEi
.Ltmp21:
# %bb.13:
.Ltmp22:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp23:
# %bb.14:
	addi	a0, sp, 1272
	li	a1, 0
	call	_ZNSt10ostrstream6freezeEb
.Ltmp25:
	addi	a0, sp, 1076
	addi	a1, sp, 1260
	li	a2, 12
	li	a3, 16
	call	_ZNSt10ostrstreamC1EPciSt13_Ios_Openmode
.Ltmp26:
# %bb.15:
.Ltmp28:
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	addi	a0, sp, 1076
	li	a2, 16
	addi	s0, sp, 1076
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp29:
# %bb.16:
	lw	a0, 1076(sp)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a0, 20(a0)
	seqz	a1, a0
.Ltmp30:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp31:
# %bb.17:
	lw	a1, 1076(sp)
	lw	a1, -12(a1)
	addi	a2, sp, 1076
	add	a1, a1, a2
	lw	a1, 20(a1)
	andi	a1, a1, 1
.Ltmp32:
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp33:
# %bb.18:
	mv	s0, a0
	addi	a0, sp, 1076
	call	_ZNKSt10ostrstream6pcountEv
	mv	a1, a0
.Ltmp34:
	mv	a0, s0
	call	_ZNSolsEi
.Ltmp35:
# %bb.19:
	mv	s2, a0
	addi	a0, sp, 1076
	call	_ZNKSt10ostrstream6pcountEv
	mv	s1, a0
	addi	s3, sp, 240
	li	a0, 16
	sw	s3, 232(sp)
	mv	s0, s3
	bltu	s1, a0, .LBB0_24
# %bb.20:
	bltz	s1, .LBB0_167
# %bb.21:
	addi	a0, s1, 1
	bltz	a0, .LBB0_164
# %bb.22:
.Ltmp37:
	call	_Znwj
.Ltmp38:
# %bb.23:
	mv	s0, a0
	sw	a0, 232(sp)
	sw	s1, 240(sp)
.LBB0_24:
	beqz	s1, .LBB0_28
# %bb.25:
	li	a0, 1
	bne	s1, a0, .LBB0_27
# %bb.26:
	lbu	a0, 1260(sp)
	sb	a0, 0(s0)
	j	.LBB0_28
.LBB0_27:
	addi	a1, sp, 1260
	mv	a0, s0
	mv	a2, s1
	call	memcpy
.LBB0_28:
	sw	s1, 236(sp)
	add	s0, s0, s1
	sb	zero, 0(s0)
	lw	a1, 232(sp)
	lw	a2, 236(sp)
.Ltmp39:
	mv	a0, s2
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp40:
# %bb.29:
.Ltmp41:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp42:
# %bb.30:
	lw	a0, 232(sp)
	beq	a0, s3, .LBB0_32
# %bb.31:
	call	_ZdlPv
.LBB0_32:
	sw	zero, 1072(sp)
	sw	zero, 1068(sp)
	sw	zero, 1064(sp)
	lui	a0, 6
	addi	a0, a0, 609
	sw	a0, 1060(sp)
.Ltmp44:
	addi	a0, sp, 876
	addi	a1, sp, 1060
	li	a2, 14
	li	a3, 1
	call	_ZNSt10ostrstreamC1EPciSt13_Ios_Openmode
.Ltmp45:
# %bb.33:
.Ltmp47:
	lui	a0, %hi(.L.str.5)
	addi	a1, a0, %lo(.L.str.5)
	addi	a0, sp, 876
	li	a2, 2
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp48:
# %bb.34:
.Ltmp49:
	addi	a0, sp, 876
	li	a1, 0
	call	_ZNSo3putEc
.Ltmp50:
# %bb.35:
	addi	a0, sp, 1060
	call	strlen
	mv	a2, a0
.Ltmp51:
	lui	a0, %hi(_ZSt4cout)
	addi	s0, a0, %lo(_ZSt4cout)
	addi	a1, sp, 1060
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp52:
# %bb.36:
	addi	a0, sp, 876
	call	_ZNKSt10ostrstream6pcountEv
	mv	a1, a0
.Ltmp53:
	mv	a0, s0
	call	_ZNSolsEi
.Ltmp54:
# %bb.37:
.Ltmp55:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp56:
# %bb.38:
.Ltmp58:
	lui	a0, %hi(.L.str.6)
	addi	a1, a0, %lo(.L.str.6)
	addi	a0, sp, 688
	call	_ZNSt10istrstreamC1EPKc
.Ltmp59:
# %bb.39:
	addi	s4, sp, 664
	sw	s4, 656(sp)
	sw	zero, 660(sp)
	sb	zero, 664(sp)
.Ltmp61:
	addi	a0, sp, 688
	addi	a1, sp, 684
	call	_ZNSirsERi
.Ltmp62:
# %bb.40:
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a2, 12(a1)
	andi	a2, a2, -75
	addi	a2, a2, 8
	sw	a2, 12(a1)
.Ltmp63:
	addi	a1, sp, 680
	call	_ZNSirsERi
.Ltmp64:
# %bb.41:
.Ltmp65:
	addi	a1, sp, 656
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp66:
# %bb.42:
	lw	a1, 684(sp)
.Ltmp67:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSolsEi
.Ltmp68:
# %bb.43:
.Ltmp69:
	mv	s0, a0
	lui	a0, %hi(.L.str.7)
	addi	a1, a0, %lo(.L.str.7)
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp70:
# %bb.44:
	lw	a1, 680(sp)
.Ltmp71:
	mv	a0, s0
	call	_ZNSolsEi
.Ltmp72:
# %bb.45:
.Ltmp73:
	mv	s0, a0
	lui	a0, %hi(.L.str.7)
	addi	a1, a0, %lo(.L.str.7)
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp74:
# %bb.46:
	lw	a1, 656(sp)
	lw	a2, 660(sp)
.Ltmp75:
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp76:
# %bb.47:
.Ltmp77:
	mv	s0, a0
	addi	a0, sp, 232
	addi	a1, sp, 688
	call	_ZNSi5tellgEv
.Ltmp78:
# %bb.48:
	lw	a2, 236(sp)
	lw	a1, 232(sp)
.Ltmp79:
	mv	a0, s0
	call	_ZNSo9_M_insertIxEERSoT_
.Ltmp80:
# %bb.49:
	sw	zero, 644(sp)
	li	a0, 3
	sw	a0, 640(sp)
	sw	zero, 652(sp)
	sw	zero, 648(sp)
.Ltmp82:
	addi	a0, sp, 688
	addi	a1, sp, 640
	call	_ZNSi5seekgESt4fposI11__mbstate_tE
.Ltmp83:
# %bb.50:
.Ltmp84:
	addi	a0, sp, 688
	addi	a1, sp, 656
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp85:
# %bb.51:
.Ltmp86:
	addi	a0, sp, 688
	li	a1, -4
	li	a2, -1
	li	a3, 2
	call	_ZNSi5seekgExSt12_Ios_Seekdir
.Ltmp87:
# %bb.52:
	addi	s5, sp, 624
	sw	s5, 616(sp)
	sw	zero, 620(sp)
	sb	zero, 624(sp)
.Ltmp89:
	addi	a0, sp, 688
	addi	a1, sp, 616
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp90:
# %bb.53:
	lw	a1, 656(sp)
	lw	a2, 660(sp)
.Ltmp91:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp92:
# %bb.54:
	lw	a1, 616(sp)
	lw	a2, 620(sp)
.Ltmp93:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp94:
# %bb.55:
	lw	a1, 688(sp)
	lw	a1, -12(a1)
	addi	a2, sp, 688
	add	a1, a1, a2
	lw	a1, 20(a1)
	slli	a1, a1, 30
	srli	a1, a1, 31
.Ltmp95:
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp96:
# %bb.56:
.Ltmp97:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp98:
# %bb.57:
.Ltmp100:
	lui	a0, %hi(.L.str.8)
	addi	a1, a0, %lo(.L.str.8)
	addi	a0, sp, 428
	li	a2, 3
	call	_ZNSt10istrstreamC1EPKci
.Ltmp101:
# %bb.58:
.Ltmp103:
	addi	a0, sp, 428
	addi	a1, sp, 656
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp104:
# %bb.59:
	lw	a1, 656(sp)
	lw	a2, 660(sp)
.Ltmp105:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp106:
# %bb.60:
.Ltmp107:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp108:
# %bb.61:
.Ltmp110:
	addi	a0, sp, 232
	call	_ZNSt9strstreamC1Ev
.Ltmp111:
# %bb.62:
	addi	s0, sp, 240
.Ltmp113:
	lui	a0, %hi(.L.str.9)
	addi	a1, a0, %lo(.L.str.9)
	li	a2, 8
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp114:
# %bb.63:
.Ltmp115:
	li	a1, 3
	mv	a0, s0
	call	_ZNSolsEi
.Ltmp116:
# %bb.64:
.Ltmp117:
	addi	a0, sp, 232
	addi	a1, sp, 656
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp118:
# %bb.65:
	lw	a1, 656(sp)
	lw	a2, 660(sp)
.Ltmp119:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp120:
# %bb.66:
	mv	s1, a0
	addi	a0, sp, 232
	call	_ZNKSt9strstream6pcountEv
	mv	a1, a0
.Ltmp121:
	mv	a0, s1
	call	_ZNSolsEi
.Ltmp122:
# %bb.67:
.Ltmp123:
	addi	a0, sp, 232
	addi	a1, sp, 656
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp124:
# %bb.68:
.Ltmp125:
	addi	a1, sp, 684
	call	_ZNSirsERi
.Ltmp126:
# %bb.69:
	lw	a1, 656(sp)
	lw	a2, 660(sp)
.Ltmp127:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp128:
# %bb.70:
	lw	a1, 684(sp)
.Ltmp129:
	call	_ZNSolsEi
.Ltmp130:
# %bb.71:
	lw	a1, 232(sp)
	lw	a1, -12(a1)
	addi	s1, sp, 232
	add	a1, a1, s1
	lw	a1, 20(a1)
	slli	a1, a1, 30
	srli	a1, a1, 31
.Ltmp131:
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp132:
# %bb.72:
	lw	a0, 232(sp)
	lw	a0, -12(a0)
	add	a0, a0, s1
.Ltmp133:
	li	a1, 0
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.Ltmp134:
# %bb.73:
	sw	zero, 220(sp)
	li	a0, 4
	sw	a0, 216(sp)
	sw	zero, 228(sp)
	sw	zero, 224(sp)
.Ltmp135:
	addi	a1, sp, 216
	mv	a0, s0
	call	_ZNSo5seekpESt4fposI11__mbstate_tE
.Ltmp136:
# %bb.74:
.Ltmp137:
	lui	a0, %hi(.L.str.10)
	addi	a1, a0, %lo(.L.str.10)
	li	a2, 3
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp138:
# %bb.75:
	sw	zero, 212(sp)
	sw	zero, 208(sp)
	sw	zero, 204(sp)
	sw	zero, 200(sp)
.Ltmp139:
	addi	a0, sp, 232
	addi	a1, sp, 200
	call	_ZNSi5seekgESt4fposI11__mbstate_tE
.Ltmp140:
# %bb.76:
.Ltmp141:
	addi	a0, sp, 232
	addi	a1, sp, 656
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp142:
# %bb.77:
.Ltmp143:
	addi	a1, sp, 656
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp144:
# %bb.78:
	lw	a1, 656(sp)
	lw	a2, 660(sp)
.Ltmp145:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp146:
# %bb.79:
.Ltmp147:
	mv	s1, a0
	addi	a0, sp, 8
	addi	a1, sp, 232
	call	_ZNSi5tellgEv
.Ltmp148:
# %bb.80:
	lw	a2, 12(sp)
	lw	a1, 8(sp)
.Ltmp149:
	mv	a0, s1
	call	_ZNSo9_M_insertIxEERSoT_
.Ltmp150:
# %bb.81:
.Ltmp152:
	mv	s1, a0
	addi	a0, sp, 152
	mv	a1, s0
	call	_ZNSo5tellpEv
.Ltmp153:
# %bb.82:
	lw	a2, 156(sp)
	lw	a1, 152(sp)
.Ltmp154:
	mv	a0, s1
	call	_ZNSo9_M_insertIxEERSoT_
.Ltmp155:
# %bb.83:
.Ltmp156:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp157:
# %bb.84:
.Ltmp159:
	mv	a0, s0
	li	a1, 0
	call	_ZNSo3putEc
.Ltmp160:
# %bb.85:
.Ltmp161:
	lui	a0, %hi(_ZL4makej)
	addi	a1, a0, %lo(_ZL4makej)
	lui	a0, %hi(_ZL4dropPv)
	addi	a2, a0, %lo(_ZL4dropPv)
	addi	a0, sp, 152
	call	_ZNSt12strstreambufC1EPFPvjEPFvS0_E
.Ltmp162:
# %bb.86:
	addi	s0, sp, 12
	mv	a0, s0
	call	_ZNSt8ios_baseC2Ev
	sw	zero, 124(sp)
	sh	zero, 128(sp)
	sw	zero, 132(sp)
	sw	zero, 136(sp)
	sw	zero, 140(sp)
	sw	zero, 144(sp)
	lui	a0, %hi(_ZTVSo)
	addi	a1, a0, %lo(_ZTVSo)
	addi	a2, a1, 12
	sw	a2, 8(sp)
	lw	a0, %lo(_ZTVSo)(a0)
	addi	a1, a1, 32
	sw	a1, 12(sp)
	addi	a1, sp, 8
	add	a0, a0, a1
.Ltmp164:
	addi	a1, sp, 152
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.Ltmp165:
# %bb.87:
.Ltmp167:
	addi	a0, sp, 8
	li	a1, 0
	call	_ZNSolsEi
.Ltmp168:
# %bb.88:
.Ltmp169:
	addi	a0, sp, 8
	li	a1, 1
	call	_ZNSolsEi
.Ltmp170:
# %bb.89:
.Ltmp171:
	addi	a0, sp, 8
	li	a1, 2
	call	_ZNSolsEi
.Ltmp172:
# %bb.90:
.Ltmp173:
	addi	a0, sp, 8
	li	a1, 3
	call	_ZNSolsEi
.Ltmp174:
# %bb.91:
.Ltmp175:
	addi	a0, sp, 8
	li	a1, 4
	call	_ZNSolsEi
.Ltmp176:
# %bb.92:
.Ltmp177:
	addi	a0, sp, 8
	li	a1, 5
	call	_ZNSolsEi
.Ltmp178:
# %bb.93:
.Ltmp179:
	addi	a0, sp, 8
	li	a1, 6
	call	_ZNSolsEi
.Ltmp180:
# %bb.94:
.Ltmp181:
	addi	a0, sp, 8
	li	a1, 7
	call	_ZNSolsEi
.Ltmp182:
# %bb.95:
.Ltmp183:
	addi	a0, sp, 8
	li	a1, 8
	call	_ZNSolsEi
.Ltmp184:
# %bb.96:
.Ltmp185:
	addi	a0, sp, 8
	li	a1, 9
	call	_ZNSolsEi
.Ltmp186:
# %bb.97:
.Ltmp187:
	addi	a0, sp, 8
	li	a1, 10
	call	_ZNSolsEi
.Ltmp188:
# %bb.98:
.Ltmp189:
	addi	a0, sp, 8
	li	a1, 11
	call	_ZNSolsEi
.Ltmp190:
# %bb.99:
.Ltmp191:
	addi	a0, sp, 8
	li	a1, 12
	call	_ZNSolsEi
.Ltmp192:
# %bb.100:
.Ltmp193:
	addi	a0, sp, 8
	li	a1, 13
	call	_ZNSolsEi
.Ltmp194:
# %bb.101:
.Ltmp195:
	addi	a0, sp, 8
	li	a1, 14
	call	_ZNSolsEi
.Ltmp196:
# %bb.102:
.Ltmp197:
	addi	a0, sp, 8
	li	a1, 15
	call	_ZNSolsEi
.Ltmp198:
# %bb.103:
.Ltmp199:
	addi	a0, sp, 8
	li	a1, 16
	call	_ZNSolsEi
.Ltmp200:
# %bb.104:
.Ltmp201:
	addi	a0, sp, 8
	li	a1, 17
	call	_ZNSolsEi
.Ltmp202:
# %bb.105:
.Ltmp203:
	addi	a0, sp, 8
	li	a1, 18
	call	_ZNSolsEi
.Ltmp204:
# %bb.106:
.Ltmp205:
	addi	a0, sp, 8
	li	a1, 19
	call	_ZNSolsEi
.Ltmp206:
# %bb.107:
.Ltmp207:
	addi	a0, sp, 8
	li	a1, 20
	call	_ZNSolsEi
.Ltmp208:
# %bb.108:
.Ltmp209:
	addi	a0, sp, 8
	li	a1, 21
	call	_ZNSolsEi
.Ltmp210:
# %bb.109:
.Ltmp211:
	addi	a0, sp, 8
	li	a1, 22
	call	_ZNSolsEi
.Ltmp212:
# %bb.110:
.Ltmp213:
	addi	a0, sp, 8
	li	a1, 23
	call	_ZNSolsEi
.Ltmp214:
# %bb.111:
.Ltmp215:
	addi	a0, sp, 8
	li	a1, 24
	call	_ZNSolsEi
.Ltmp216:
# %bb.112:
.Ltmp217:
	addi	a0, sp, 8
	li	a1, 25
	call	_ZNSolsEi
.Ltmp218:
# %bb.113:
.Ltmp219:
	addi	a0, sp, 8
	li	a1, 26
	call	_ZNSolsEi
.Ltmp220:
# %bb.114:
.Ltmp221:
	addi	a0, sp, 8
	li	a1, 27
	call	_ZNSolsEi
.Ltmp222:
# %bb.115:
.Ltmp223:
	addi	a0, sp, 8
	li	a1, 28
	call	_ZNSolsEi
.Ltmp224:
# %bb.116:
.Ltmp225:
	addi	a0, sp, 8
	li	a1, 29
	call	_ZNSolsEi
.Ltmp226:
# %bb.117:
	addi	a0, sp, 152
	call	_ZNKSt12strstreambuf6pcountEv
	mv	a1, a0
.Ltmp228:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSolsEi
.Ltmp229:
# %bb.118:
.Ltmp230:
	mv	s1, a0
	lui	a0, %hi(.L.str.7)
	addi	a1, a0, %lo(.L.str.7)
	li	a2, 1
	mv	a0, s1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp231:
# %bb.119:
	lui	a0, %hi(_ZL4made)
	lw	a1, %lo(_ZL4made)(a0)
.Ltmp232:
	mv	a0, s1
	call	_ZNSolsEi
.Ltmp233:
# %bb.120:
	lui	a1, %hi(_ZL7dropped)
	lw	a1, %lo(_ZL7dropped)(a1)
.Ltmp234:
	call	_ZNSolsEi
.Ltmp235:
# %bb.121:
	mv	a0, s0
	call	_ZNSt8ios_baseD2Ev
	addi	a0, sp, 152
	call	_ZNSt12strstreambufD1Ev
.Ltmp237:
	lui	a0, %hi(_ZSt4cout)
	addi	s0, a0, %lo(_ZSt4cout)
	lui	a0, %hi(.L.str.7)
	addi	a1, a0, %lo(.L.str.7)
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp238:
# %bb.122:
	lui	a0, %hi(_ZL4made)
	lw	a1, %lo(_ZL4made)(a0)
.Ltmp239:
	mv	a0, s0
	call	_ZNSolsEi
.Ltmp240:
# %bb.123:
	lui	a1, %hi(_ZL7dropped)
	lw	a1, %lo(_ZL7dropped)(a1)
.Ltmp241:
	call	_ZNSolsEi
.Ltmp242:
# %bb.124:
.Ltmp243:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp244:
# %bb.125:
	lui	a0, %hi(.L.str.11)
	addi	a1, a0, %lo(.L.str.11)
	addi	a0, sp, 8
	li	a2, 0
	call	_ZNSt12strstreambufC2EPKci
	lw	a0, 16(sp)
	lw	a1, 20(sp)
	lui	a2, %hi(_ZTV11open_buffer+8)
	addi	a2, a2, %lo(_ZTV11open_buffer+8)
	sw	a2, 8(sp)
	bgeu	a0, a1, .LBB0_159
.LBB0_126:
	lbu	a1, 0(a0)
	addi	a0, a0, 1
	sw	a0, 16(sp)
.LBB0_127:
	lui	a0, %hi(_ZSt4cout)
	lw	a2, %lo(_ZSt4cout)(a0)
	sb	a1, 152(sp)
	lw	a2, -12(a2)
	addi	a0, a0, %lo(_ZSt4cout)
	add	a2, a2, a0
	lw	a2, 8(a2)
	beqz	a2, .LBB0_129
# %bb.128:
.Ltmp248:
	addi	a1, sp, 152
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp249:
	j	.LBB0_130
.LBB0_129:
.Ltmp250:
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
.Ltmp251:
.LBB0_130:
	lw	a2, 16(sp)
	lw	a1, 20(sp)
	bgeu	a2, a1, .LBB0_162
# %bb.131:
	lbu	a1, 0(a2)
	addi	a2, a2, 1
	sw	a2, 16(sp)
.LBB0_132:
	sb	a1, 152(sp)
	lw	a2, 0(a0)
	lw	a2, -12(a2)
	add	a2, a2, a0
	lw	a2, 8(a2)
	beqz	a2, .LBB0_134
# %bb.133:
.Ltmp254:
	addi	a1, sp, 152
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp255:
	j	.LBB0_135
.LBB0_134:
.Ltmp256:
	andi	a1, a1, 255
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
.Ltmp257:
.LBB0_135:
	lw	a2, 12(sp)
	lw	a1, 16(sp)
	bgeu	a2, a1, .LBB0_157
# %bb.136:
	lbu	a2, -1(a1)
	li	a3, 120
	bne	a2, a3, .LBB0_157
# %bb.137:
	addi	a1, a1, -1
	sw	a1, 16(sp)
	lbu	a1, 0(a1)
.LBB0_138:
.Ltmp260:
	call	_ZNSolsEi
.Ltmp261:
# %bb.139:
	lw	a2, 12(sp)
	lw	a1, 16(sp)
	bgeu	a2, a1, .LBB0_158
# %bb.140:
	lbu	a2, -1(a1)
	li	a3, 101
	bne	a2, a3, .LBB0_158
# %bb.141:
	addi	a1, a1, -1
	sw	a1, 16(sp)
	lbu	a1, 0(a1)
.LBB0_142:
	sb	a1, 152(sp)
	lw	a2, 0(a0)
	lw	a2, -12(a2)
	add	a2, a2, a0
	lw	a2, 8(a2)
	beqz	a2, .LBB0_144
# %bb.143:
.Ltmp264:
	addi	a1, sp, 152
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp265:
	j	.LBB0_145
.LBB0_144:
.Ltmp266:
	andi	a1, a1, 255
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
.Ltmp267:
.LBB0_145:
	lw	a2, 28(sp)
	lw	a1, 32(sp)
	bgeu	a2, a1, .LBB0_163
# %bb.146:
	li	a1, 122
	sb	a1, 0(a2)
	lw	a2, 28(sp)
	addi	a2, a2, 1
	sw	a2, 28(sp)
.LBB0_147:
.Ltmp270:
	call	_ZNSolsEi
.Ltmp271:
# %bb.148:
	lw	a1, 20(sp)
	lw	a2, 16(sp)
	sub	a1, a1, a2
	bnez	a1, .LBB0_150
# %bb.149:
	lw	a1, 8(sp)
	lw	a1, 28(a1)
.Ltmp272:
	mv	s0, a0
	addi	a0, sp, 8
	jalr	a1
	mv	a1, a0
	mv	a0, s0
.Ltmp273:
.LBB0_150:
.Ltmp274:
	call	_ZNSolsEi
.Ltmp275:
# %bb.151:
.Ltmp276:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp277:
# %bb.152:
	lui	a0, 253132
	call	_ZL4halff
	lui	a0, 292862
	call	_ZL4halff
	lui	a0, 210944
	call	_ZL4halff
	lui	a0, 787600
	call	_ZL4halff
	lui	a0, 253136
	call	_ZL5brainf
	lui	a0, 989552
	call	_ZL5brainf
	lui	a0, 16
	call	_ZL5brainf
	lui	s6, 270976
	sw	s6, 152(sp)
	lui	a0, %hi(.L.str.12)
	addi	s1, a0, %lo(.L.str.12)
	addi	a1, s1, 8
	addi	a2, sp, 152
	li	a3, 3
	mv	a0, s1
	call	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	mv	s3, a1
	sub	s0, a0, s1
	lw	a0, 152(sp)
	call	__extendsfdf2
	mv	a4, a0
	mv	a5, a1
	lui	a0, %hi(.L.str.28)
	addi	s2, a0, %lo(.L.str.28)
	mv	a0, s2
	mv	a1, s1
	mv	a2, s0
	mv	a3, s3
	call	printf
	sw	s6, 152(sp)
	lui	a0, %hi(.L.str.13)
	addi	s0, a0, %lo(.L.str.13)
	addi	a1, s0, 5
	addi	a2, sp, 152
	li	a3, 3
	mv	a0, s0
	call	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	mv	s3, a1
	sub	s1, a0, s0
	lw	a0, 152(sp)
	call	__extendsfdf2
	mv	a4, a0
	mv	a5, a1
	mv	a0, s2
	mv	a1, s0
	mv	a2, s1
	mv	a3, s3
	call	printf
	sw	s6, 152(sp)
	lui	a0, %hi(.L.str.14)
	addi	s0, a0, %lo(.L.str.14)
	addi	a1, s0, 13
	addi	a2, sp, 152
	li	a3, 3
	mv	a0, s0
	call	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	mv	s3, a1
	sub	s1, a0, s0
	lw	a0, 152(sp)
	call	__extendsfdf2
	mv	a4, a0
	mv	a5, a1
	mv	a0, s2
	mv	a1, s0
	mv	a2, s1
	mv	a3, s3
	call	printf
	sw	s6, 152(sp)
	lui	a0, %hi(.L.str.15)
	addi	s0, a0, %lo(.L.str.15)
	addi	a1, s0, 38
	addi	a2, sp, 152
	li	a3, 3
	mv	a0, s0
	call	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	mv	s3, a1
	sub	s1, a0, s0
	lw	a0, 152(sp)
	call	__extendsfdf2
	mv	a4, a0
	mv	a5, a1
	mv	a0, s2
	mv	a1, s0
	mv	a2, s1
	mv	a3, s3
	call	printf
	sw	s6, 152(sp)
	lui	a0, %hi(.L.str.16)
	addi	s0, a0, %lo(.L.str.16)
	addi	a1, s0, 7
	addi	a2, sp, 152
	li	a3, 4
	mv	a0, s0
	call	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	mv	s3, a1
	sub	s1, a0, s0
	lw	a0, 152(sp)
	call	__extendsfdf2
	mv	a4, a0
	mv	a5, a1
	mv	a0, s2
	mv	a1, s0
	mv	a2, s1
	mv	a3, s3
	call	printf
	sw	s6, 152(sp)
	lui	a0, %hi(.L.str.17)
	addi	s0, a0, %lo(.L.str.17)
	addi	a1, s0, 23
	addi	a2, sp, 152
	li	a3, 4
	mv	a0, s0
	call	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	mv	s3, a1
	sub	s1, a0, s0
	lw	a0, 152(sp)
	call	__extendsfdf2
	mv	a4, a0
	mv	a5, a1
	mv	a0, s2
	mv	a1, s0
	mv	a2, s1
	mv	a3, s3
	call	printf
	sw	s6, 152(sp)
	lui	a0, %hi(.L.str.18)
	addi	s0, a0, %lo(.L.str.18)
	addi	a1, s0, 4
	addi	a2, sp, 152
	li	a3, 3
	mv	a0, s0
	call	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	mv	s3, a1
	sub	s1, a0, s0
	lw	a0, 152(sp)
	call	__extendsfdf2
	mv	a4, a0
	mv	a5, a1
	mv	a0, s2
	mv	a1, s0
	mv	a2, s1
	mv	a3, s3
	call	printf
	sw	s6, 152(sp)
	lui	a0, %hi(.L.str.19)
	addi	s0, a0, %lo(.L.str.19)
	addi	a1, s0, 6
	addi	a2, sp, 152
	li	a3, 3
	mv	a0, s0
	call	_ZSt23__from_chars_bfloat16_tPKcS0_RfSt12chars_format
	mv	s3, a1
	sub	s1, a0, s0
	lw	a0, 152(sp)
	call	__extendsfdf2
	mv	a4, a0
	mv	a5, a1
	mv	a0, s2
	mv	a1, s0
	mv	a2, s1
	mv	a3, s3
	call	printf
	sw	s6, 152(sp)
	lui	a0, %hi(.L.str.20)
	addi	s0, a0, %lo(.L.str.20)
	addi	a1, s0, 10
	addi	a2, sp, 152
	li	a3, 3
	mv	a0, s0
	call	_ZSt23__from_chars_bfloat16_tPKcS0_RfSt12chars_format
	mv	s3, a1
	sub	s1, a0, s0
	lw	a0, 152(sp)
	call	__extendsfdf2
	mv	a4, a0
	mv	a5, a1
	mv	a0, s2
	mv	a1, s0
	mv	a2, s1
	mv	a3, s3
	call	printf
	sw	s6, 152(sp)
	lui	a0, %hi(.L.str.21)
	addi	s0, a0, %lo(.L.str.21)
	addi	a1, s0, 36
	addi	a2, sp, 152
	li	a3, 3
	mv	a0, s0
	call	_ZSt23__from_chars_bfloat16_tPKcS0_RfSt12chars_format
	mv	s3, a1
	sub	s1, a0, s0
	lw	a0, 152(sp)
	call	__extendsfdf2
	mv	a4, a0
	mv	a5, a1
	mv	a0, s2
	mv	a1, s0
	mv	a2, s1
	mv	a3, s3
	call	printf
	sw	s6, 152(sp)
	lui	a0, %hi(.L.str.22)
	addi	s0, a0, %lo(.L.str.22)
	addi	a1, s0, 4
	addi	a2, sp, 152
	li	a3, 3
	mv	a0, s0
	call	_ZSt23__from_chars_bfloat16_tPKcS0_RfSt12chars_format
	mv	s3, a1
	sub	s1, a0, s0
	lw	a0, 152(sp)
	call	__extendsfdf2
	mv	a4, a0
	mv	a5, a1
	mv	a0, s2
	mv	a1, s0
	mv	a2, s1
	mv	a3, s3
	call	printf
	addi	a0, sp, 8
	call	_ZNSt12strstreambufD2Ev
	addi	a0, sp, 232
	call	_ZNSt9strstreamD1Ev
	addi	a0, sp, 428
	call	_ZNSt10istrstreamD1Ev
	lw	a0, 616(sp)
	beq	a0, s5, .LBB0_154
# %bb.153:
	call	_ZdlPv
.LBB0_154:
	lw	a0, 656(sp)
	beq	a0, s4, .LBB0_156
# %bb.155:
	call	_ZdlPv
.LBB0_156:
	addi	a0, sp, 688
	call	_ZNSt10istrstreamD1Ev
	addi	a0, sp, 876
	call	_ZNSt10ostrstreamD1Ev
	addi	a0, sp, 1076
	call	_ZNSt10ostrstreamD1Ev
	addi	a0, sp, 1272
	call	_ZNSt10ostrstreamD1Ev
	li	a0, 0
	lw	ra, 1484(sp)                    # 4-byte Folded Reload
	lw	s0, 1480(sp)                    # 4-byte Folded Reload
	lw	s1, 1476(sp)                    # 4-byte Folded Reload
	lw	s2, 1472(sp)                    # 4-byte Folded Reload
	lw	s3, 1468(sp)                    # 4-byte Folded Reload
	lw	s4, 1464(sp)                    # 4-byte Folded Reload
	lw	s5, 1460(sp)                    # 4-byte Folded Reload
	lw	s6, 1456(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 1488
	ret
.LBB0_157:
	lw	a1, 8(sp)
	lw	a2, 44(a1)
.Ltmp258:
	mv	s0, a0
	addi	a0, sp, 8
	li	a1, 120
	jalr	a2
	mv	a1, a0
	mv	a0, s0
.Ltmp259:
	j	.LBB0_138
.LBB0_158:
	lw	a1, 8(sp)
	lw	a2, 44(a1)
.Ltmp262:
	mv	s0, a0
	addi	a0, sp, 8
	li	a1, 101
	jalr	a2
	mv	a1, a0
	mv	a0, s0
.Ltmp263:
	j	.LBB0_142
.LBB0_159:
.Ltmp246:
	addi	a0, sp, 8
	call	_ZNSt12strstreambuf9underflowEv
.Ltmp247:
# %bb.160:
	li	a1, -1
	beq	a0, a1, .LBB0_166
# %bb.161:
	lw	a0, 16(sp)
	j	.LBB0_126
.LBB0_162:
	lw	a1, 8(sp)
	lw	a1, 40(a1)
.Ltmp252:
	mv	s0, a0
	addi	a0, sp, 8
	jalr	a1
	mv	a1, a0
	mv	a0, s0
.Ltmp253:
	j	.LBB0_132
.LBB0_163:
	lw	a1, 8(sp)
	lw	a2, 52(a1)
.Ltmp268:
	mv	s0, a0
	addi	a0, sp, 8
	li	a1, 122
	jalr	a2
	mv	a1, a0
	mv	a0, s0
.Ltmp269:
	j	.LBB0_147
.LBB0_164:
.Ltmp279:
	call	_ZSt17__throw_bad_allocv
.Ltmp280:
# %bb.165:
.LBB0_166:
	li	a1, 255
	j	.LBB0_127
.LBB0_167:
.Ltmp281:
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	call	_ZSt20__throw_length_errorPKc
.Ltmp282:
# %bb.168:
.LBB0_169:
.Ltmp166:
	j	.LBB0_191
.LBB0_170:
.Ltmp163:
	mv	s1, a0
	j	.LBB0_192
.LBB0_171:
.Ltmp112:
	mv	s1, a0
	j	.LBB0_193
.LBB0_172:
.Ltmp102:
	mv	s1, a0
	j	.LBB0_194
.LBB0_173:
.Ltmp60:
	mv	s1, a0
	j	.LBB0_199
.LBB0_174:
.Ltmp46:
	j	.LBB0_201
.LBB0_175:
.Ltmp27:
	mv	s1, a0
	j	.LBB0_203
.LBB0_176:
.Ltmp151:
	mv	s1, a0
	j	.LBB0_192
.LBB0_177:
.Ltmp81:
	mv	s1, a0
	j	.LBB0_196
.LBB0_178:
.Ltmp43:
	lw	a1, 232(sp)
	mv	s1, a0
	beq	a1, s3, .LBB0_202
# %bb.179:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB0_202
.LBB0_180:
.Ltmp158:
	mv	s1, a0
	j	.LBB0_192
.LBB0_181:
.Ltmp109:
	mv	s1, a0
	j	.LBB0_193
.LBB0_182:
.Ltmp236:
	j	.LBB0_191
.LBB0_183:
.Ltmp36:
	j	.LBB0_201
.LBB0_184:
.Ltmp99:
	mv	s1, a0
	j	.LBB0_194
.LBB0_185:
.Ltmp57:
	mv	s1, a0
	j	.LBB0_199
.LBB0_186:
.Ltmp278:
	mv	s1, a0
	addi	a0, sp, 8
	call	_ZNSt12strstreambufD2Ev
	j	.LBB0_192
.LBB0_187:
.Ltmp24:
	mv	s1, a0
	j	.LBB0_203
.LBB0_188:
.Ltmp88:
	mv	s1, a0
	j	.LBB0_196
.LBB0_189:
.Ltmp245:
	mv	s1, a0
	j	.LBB0_192
.LBB0_190:
.Ltmp227:
.LBB0_191:
	mv	s1, a0
	mv	a0, s0
	call	_ZNSt8ios_baseD2Ev
	addi	a0, sp, 152
	call	_ZNSt12strstreambufD1Ev
.LBB0_192:
	addi	a0, sp, 232
	call	_ZNSt9strstreamD1Ev
.LBB0_193:
	addi	a0, sp, 428
	call	_ZNSt10istrstreamD1Ev
.LBB0_194:
	lw	a0, 616(sp)
	beq	a0, s5, .LBB0_196
# %bb.195:
	call	_ZdlPv
.LBB0_196:
	lw	a0, 656(sp)
	beq	a0, s4, .LBB0_198
# %bb.197:
	call	_ZdlPv
.LBB0_198:
	addi	a0, sp, 688
	call	_ZNSt10istrstreamD1Ev
.LBB0_199:
	addi	a0, sp, 876
	call	_ZNSt10ostrstreamD1Ev
	j	.LBB0_202
.LBB0_200:
.Ltmp283:
.LBB0_201:
	mv	s1, a0
.LBB0_202:
	addi	a0, sp, 1076
	call	_ZNSt10ostrstreamD1Ev
.LBB0_203:
	addi	a0, sp, 1272
	call	_ZNSt10ostrstreamD1Ev
	mv	a0, s1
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
	.word	.Lfunc_begin0-.Lfunc_begin0     # >> Call Site 1 <<
	.word	.Ltmp0-.Lfunc_begin0            #   Call between .Lfunc_begin0 and .Ltmp0
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp0-.Lfunc_begin0            # >> Call Site 2 <<
	.word	.Ltmp23-.Ltmp0                  #   Call between .Ltmp0 and .Ltmp23
	.word	.Ltmp24-.Lfunc_begin0           #     jumps to .Ltmp24
	.byte	0                               #   On action: cleanup
	.word	.Ltmp25-.Lfunc_begin0           # >> Call Site 3 <<
	.word	.Ltmp26-.Ltmp25                 #   Call between .Ltmp25 and .Ltmp26
	.word	.Ltmp27-.Lfunc_begin0           #     jumps to .Ltmp27
	.byte	0                               #   On action: cleanup
	.word	.Ltmp28-.Lfunc_begin0           # >> Call Site 4 <<
	.word	.Ltmp35-.Ltmp28                 #   Call between .Ltmp28 and .Ltmp35
	.word	.Ltmp36-.Lfunc_begin0           #     jumps to .Ltmp36
	.byte	0                               #   On action: cleanup
	.word	.Ltmp37-.Lfunc_begin0           # >> Call Site 5 <<
	.word	.Ltmp38-.Ltmp37                 #   Call between .Ltmp37 and .Ltmp38
	.word	.Ltmp283-.Lfunc_begin0          #     jumps to .Ltmp283
	.byte	0                               #   On action: cleanup
	.word	.Ltmp38-.Lfunc_begin0           # >> Call Site 6 <<
	.word	.Ltmp39-.Ltmp38                 #   Call between .Ltmp38 and .Ltmp39
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp39-.Lfunc_begin0           # >> Call Site 7 <<
	.word	.Ltmp42-.Ltmp39                 #   Call between .Ltmp39 and .Ltmp42
	.word	.Ltmp43-.Lfunc_begin0           #     jumps to .Ltmp43
	.byte	0                               #   On action: cleanup
	.word	.Ltmp44-.Lfunc_begin0           # >> Call Site 8 <<
	.word	.Ltmp45-.Ltmp44                 #   Call between .Ltmp44 and .Ltmp45
	.word	.Ltmp46-.Lfunc_begin0           #     jumps to .Ltmp46
	.byte	0                               #   On action: cleanup
	.word	.Ltmp47-.Lfunc_begin0           # >> Call Site 9 <<
	.word	.Ltmp56-.Ltmp47                 #   Call between .Ltmp47 and .Ltmp56
	.word	.Ltmp57-.Lfunc_begin0           #     jumps to .Ltmp57
	.byte	0                               #   On action: cleanup
	.word	.Ltmp58-.Lfunc_begin0           # >> Call Site 10 <<
	.word	.Ltmp59-.Ltmp58                 #   Call between .Ltmp58 and .Ltmp59
	.word	.Ltmp60-.Lfunc_begin0           #     jumps to .Ltmp60
	.byte	0                               #   On action: cleanup
	.word	.Ltmp61-.Lfunc_begin0           # >> Call Site 11 <<
	.word	.Ltmp76-.Ltmp61                 #   Call between .Ltmp61 and .Ltmp76
	.word	.Ltmp88-.Lfunc_begin0           #     jumps to .Ltmp88
	.byte	0                               #   On action: cleanup
	.word	.Ltmp77-.Lfunc_begin0           # >> Call Site 12 <<
	.word	.Ltmp80-.Ltmp77                 #   Call between .Ltmp77 and .Ltmp80
	.word	.Ltmp81-.Lfunc_begin0           #     jumps to .Ltmp81
	.byte	0                               #   On action: cleanup
	.word	.Ltmp82-.Lfunc_begin0           # >> Call Site 13 <<
	.word	.Ltmp87-.Ltmp82                 #   Call between .Ltmp82 and .Ltmp87
	.word	.Ltmp88-.Lfunc_begin0           #     jumps to .Ltmp88
	.byte	0                               #   On action: cleanup
	.word	.Ltmp89-.Lfunc_begin0           # >> Call Site 14 <<
	.word	.Ltmp98-.Ltmp89                 #   Call between .Ltmp89 and .Ltmp98
	.word	.Ltmp99-.Lfunc_begin0           #     jumps to .Ltmp99
	.byte	0                               #   On action: cleanup
	.word	.Ltmp100-.Lfunc_begin0          # >> Call Site 15 <<
	.word	.Ltmp101-.Ltmp100               #   Call between .Ltmp100 and .Ltmp101
	.word	.Ltmp102-.Lfunc_begin0          #     jumps to .Ltmp102
	.byte	0                               #   On action: cleanup
	.word	.Ltmp103-.Lfunc_begin0          # >> Call Site 16 <<
	.word	.Ltmp108-.Ltmp103               #   Call between .Ltmp103 and .Ltmp108
	.word	.Ltmp109-.Lfunc_begin0          #     jumps to .Ltmp109
	.byte	0                               #   On action: cleanup
	.word	.Ltmp110-.Lfunc_begin0          # >> Call Site 17 <<
	.word	.Ltmp111-.Ltmp110               #   Call between .Ltmp110 and .Ltmp111
	.word	.Ltmp112-.Lfunc_begin0          #     jumps to .Ltmp112
	.byte	0                               #   On action: cleanup
	.word	.Ltmp113-.Lfunc_begin0          # >> Call Site 18 <<
	.word	.Ltmp146-.Ltmp113               #   Call between .Ltmp113 and .Ltmp146
	.word	.Ltmp245-.Lfunc_begin0          #     jumps to .Ltmp245
	.byte	0                               #   On action: cleanup
	.word	.Ltmp147-.Lfunc_begin0          # >> Call Site 19 <<
	.word	.Ltmp150-.Ltmp147               #   Call between .Ltmp147 and .Ltmp150
	.word	.Ltmp151-.Lfunc_begin0          #     jumps to .Ltmp151
	.byte	0                               #   On action: cleanup
	.word	.Ltmp152-.Lfunc_begin0          # >> Call Site 20 <<
	.word	.Ltmp157-.Ltmp152               #   Call between .Ltmp152 and .Ltmp157
	.word	.Ltmp158-.Lfunc_begin0          #     jumps to .Ltmp158
	.byte	0                               #   On action: cleanup
	.word	.Ltmp159-.Lfunc_begin0          # >> Call Site 21 <<
	.word	.Ltmp160-.Ltmp159               #   Call between .Ltmp159 and .Ltmp160
	.word	.Ltmp245-.Lfunc_begin0          #     jumps to .Ltmp245
	.byte	0                               #   On action: cleanup
	.word	.Ltmp161-.Lfunc_begin0          # >> Call Site 22 <<
	.word	.Ltmp162-.Ltmp161               #   Call between .Ltmp161 and .Ltmp162
	.word	.Ltmp163-.Lfunc_begin0          #     jumps to .Ltmp163
	.byte	0                               #   On action: cleanup
	.word	.Ltmp164-.Lfunc_begin0          # >> Call Site 23 <<
	.word	.Ltmp165-.Ltmp164               #   Call between .Ltmp164 and .Ltmp165
	.word	.Ltmp166-.Lfunc_begin0          #     jumps to .Ltmp166
	.byte	0                               #   On action: cleanup
	.word	.Ltmp167-.Lfunc_begin0          # >> Call Site 24 <<
	.word	.Ltmp226-.Ltmp167               #   Call between .Ltmp167 and .Ltmp226
	.word	.Ltmp227-.Lfunc_begin0          #     jumps to .Ltmp227
	.byte	0                               #   On action: cleanup
	.word	.Ltmp228-.Lfunc_begin0          # >> Call Site 25 <<
	.word	.Ltmp235-.Ltmp228               #   Call between .Ltmp228 and .Ltmp235
	.word	.Ltmp236-.Lfunc_begin0          #     jumps to .Ltmp236
	.byte	0                               #   On action: cleanup
	.word	.Ltmp237-.Lfunc_begin0          # >> Call Site 26 <<
	.word	.Ltmp244-.Ltmp237               #   Call between .Ltmp237 and .Ltmp244
	.word	.Ltmp245-.Lfunc_begin0          #     jumps to .Ltmp245
	.byte	0                               #   On action: cleanup
	.word	.Ltmp248-.Lfunc_begin0          # >> Call Site 27 <<
	.word	.Ltmp277-.Ltmp248               #   Call between .Ltmp248 and .Ltmp277
	.word	.Ltmp278-.Lfunc_begin0          #     jumps to .Ltmp278
	.byte	0                               #   On action: cleanup
	.word	.Ltmp277-.Lfunc_begin0          # >> Call Site 28 <<
	.word	.Ltmp258-.Ltmp277               #   Call between .Ltmp277 and .Ltmp258
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp258-.Lfunc_begin0          # >> Call Site 29 <<
	.word	.Ltmp269-.Ltmp258               #   Call between .Ltmp258 and .Ltmp269
	.word	.Ltmp278-.Lfunc_begin0          #     jumps to .Ltmp278
	.byte	0                               #   On action: cleanup
	.word	.Ltmp279-.Lfunc_begin0          # >> Call Site 30 <<
	.word	.Ltmp282-.Ltmp279               #   Call between .Ltmp279 and .Ltmp282
	.word	.Ltmp283-.Lfunc_begin0          #     jumps to .Ltmp283
	.byte	0                               #   On action: cleanup
	.word	.Ltmp282-.Lfunc_begin0          # >> Call Site 31 <<
	.word	.Lfunc_end0-.Ltmp282            #   Call between .Ltmp282 and .Lfunc_end0
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZL4makej
	.type	_ZL4makej,@function
_ZL4makej:                              # @_ZL4makej
# %bb.0:
	lui	a1, %hi(_ZL4made)
	lw	a2, %lo(_ZL4made)(a1)
	addi	a2, a2, 1
	sw	a2, %lo(_ZL4made)(a1)
	tail	malloc
.Lfunc_end1:
	.size	_ZL4makej, .Lfunc_end1-_ZL4makej
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4dropPv
	.type	_ZL4dropPv,@function
_ZL4dropPv:                             # @_ZL4dropPv
# %bb.0:
	lui	a1, %hi(_ZL7dropped)
	lw	a2, %lo(_ZL7dropped)(a1)
	addi	a2, a2, 1
	sw	a2, %lo(_ZL7dropped)(a1)
	tail	free
.Lfunc_end2:
	.size	_ZL4dropPv, .Lfunc_end2-_ZL4dropPv
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4halff
	.type	_ZL4halff,@function
_ZL4halff:                              # @_ZL4halff
# %bb.0:
	addi	sp, sp, -96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	s0, 88(sp)                      # 4-byte Folded Spill
	sw	s1, 84(sp)                      # 4-byte Folded Spill
	sw	s2, 80(sp)                      # 4-byte Folded Spill
	mv	s0, a0
	addi	s2, sp, 80
	addi	a0, sp, 16
	mv	a1, s2
	mv	a2, s0
	li	a3, 0
	call	_ZSt20__to_chars_float16_tPcS_fSt12chars_format
	mv	s1, a0
	sw	zero, 12(sp)
	addi	a0, sp, 16
	addi	a2, sp, 12
	li	a3, 3
	mv	a1, s1
	call	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	sb	zero, 0(s1)
	lw	a0, 12(sp)
	mv	s1, a1
	mv	a1, s0
	call	__eqsf2
	seqz	a2, a0
	seqz	a3, s1
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	addi	a1, sp, 16
	call	printf
	addi	a0, sp, 16
	li	a3, 1
	mv	a1, s2
	mv	a2, s0
	call	_ZSt20__to_chars_float16_tPcS_fSt12chars_format
	sb	zero, 0(a0)
	lui	a0, %hi(.L.str.26)
	addi	a0, a0, %lo(.L.str.26)
	addi	a1, sp, 16
	call	printf
	addi	a0, sp, 16
	li	a3, 4
	mv	a1, s2
	mv	a2, s0
	call	_ZSt20__to_chars_float16_tPcS_fSt12chars_format
	sb	zero, 0(a0)
	lui	a0, %hi(.L.str.27)
	addi	a0, a0, %lo(.L.str.27)
	addi	a1, sp, 16
	call	printf
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	lw	s0, 88(sp)                      # 4-byte Folded Reload
	lw	s1, 84(sp)                      # 4-byte Folded Reload
	lw	s2, 80(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 96
	ret
.Lfunc_end3:
	.size	_ZL4halff, .Lfunc_end3-_ZL4halff
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL5brainf
	.type	_ZL5brainf,@function
_ZL5brainf:                             # @_ZL5brainf
# %bb.0:
	addi	sp, sp, -96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	s0, 88(sp)                      # 4-byte Folded Spill
	sw	s1, 84(sp)                      # 4-byte Folded Spill
	sw	s2, 80(sp)                      # 4-byte Folded Spill
	mv	s0, a0
	addi	s2, sp, 80
	addi	a0, sp, 16
	mv	a1, s2
	mv	a2, s0
	li	a3, 0
	call	_ZSt21__to_chars_bfloat16_tPcS_fSt12chars_format
	mv	s1, a0
	sw	zero, 12(sp)
	addi	a0, sp, 16
	addi	a2, sp, 12
	li	a3, 3
	mv	a1, s1
	call	_ZSt23__from_chars_bfloat16_tPKcS0_RfSt12chars_format
	sb	zero, 0(s1)
	lw	a0, 12(sp)
	mv	s1, a1
	mv	a1, s0
	call	__eqsf2
	seqz	a2, a0
	seqz	a3, s1
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	addi	a1, sp, 16
	call	printf
	addi	a0, sp, 16
	li	a3, 1
	mv	a1, s2
	mv	a2, s0
	call	_ZSt21__to_chars_bfloat16_tPcS_fSt12chars_format
	sb	zero, 0(a0)
	lui	a0, %hi(.L.str.26)
	addi	a0, a0, %lo(.L.str.26)
	addi	a1, sp, 16
	call	printf
	addi	a0, sp, 16
	li	a3, 4
	mv	a1, s2
	mv	a2, s0
	call	_ZSt21__to_chars_bfloat16_tPcS_fSt12chars_format
	sb	zero, 0(a0)
	lui	a0, %hi(.L.str.27)
	addi	a0, a0, %lo(.L.str.27)
	addi	a1, sp, 16
	call	printf
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	lw	s0, 88(sp)                      # 4-byte Folded Reload
	lw	s1, 84(sp)                      # 4-byte Folded Reload
	lw	s2, 80(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 96
	ret
.Lfunc_end4:
	.size	_ZL5brainf, .Lfunc_end4-_ZL5brainf
                                        # -- End function
	.section	.text._ZN11open_bufferD0Ev,"axG",@progbits,_ZN11open_bufferD0Ev,comdat
	.weak	_ZN11open_bufferD0Ev            # -- Begin function _ZN11open_bufferD0Ev
	.p2align	1
	.type	_ZN11open_bufferD0Ev,@function
_ZN11open_bufferD0Ev:                   # @_ZN11open_bufferD0Ev
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt12strstreambufD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end5:
	.size	_ZN11open_bufferD0Ev, .Lfunc_end5-_ZN11open_bufferD0Ev
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"numbers "
	.size	.L.str, 9

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	" and enough text to grow the buffer twice"
	.size	.L.str.1, 42

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	" | "
	.size	.L.str.2, 4

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"\n"
	.size	.L.str.3, 2

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"0123456789abcdef"
	.size	.L.str.4, 17

	.type	.L__const.main.more,@object     # @__const.main.more
	.section	.rodata.cst16,"aM",@progbits,16
.L__const.main.more:
	.asciz	"ab\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.size	.L__const.main.more, 16

	.type	.L.str.5,@object                # @.str.5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.5:
	.asciz	"cd"
	.size	.L.str.5, 3

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"12 0x1f word rest"
	.size	.L.str.6, 18

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	" "
	.size	.L.str.7, 2

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"abcdef"
	.size	.L.str.8, 7

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"one two "
	.size	.L.str.9, 9

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"TWO"
	.size	.L.str.10, 4

	.type	_ZL4made,@object                # @_ZL4made
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
_ZL4made:
	.word	0                               # 0x0
	.size	_ZL4made, 4

	.type	_ZL7dropped,@object             # @_ZL7dropped
	.p2align	2, 0x0
_ZL7dropped:
	.word	0                               # 0x0
	.size	_ZL7dropped, 4

	.type	.L.str.11,@object               # @.str.11
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.11:
	.asciz	"read"
	.size	.L.str.11, 5

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"65519.99"
	.size	.L.str.12, 9

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"65520"
	.size	.L.str.13, 6

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"1.00048828125"
	.size	.L.str.14, 14

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"1.000488281250000000000000000000000001"
	.size	.L.str.15, 39

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"1.001p3"
	.size	.L.str.16, 8

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"1.0020000000000000001p3"
	.size	.L.str.17, 24

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"1e-9"
	.size	.L.str.18, 5

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"3.4e38"
	.size	.L.str.19, 7

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"1.00390625"
	.size	.L.str.20, 11

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"1.0039062500000000000000000000000001"
	.size	.L.str.21, 37

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"-inf"
	.size	.L.str.22, 5

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"basic_string::_M_create"
	.size	.L.str.24, 24

	.type	_ZTV11open_buffer,@object       # @_ZTV11open_buffer
	.section	.rodata._ZTV11open_buffer,"aG",@progbits,_ZTV11open_buffer,comdat
	.weak	_ZTV11open_buffer
	.p2align	2, 0x0
_ZTV11open_buffer:
	.word	0
	.word	_ZTI11open_buffer
	.word	_ZNSt12strstreambufD2Ev
	.word	_ZN11open_bufferD0Ev
	.word	_ZNSt15basic_streambufIcSt11char_traitsIcEE5imbueERKSt6locale
	.word	_ZNSt12strstreambuf6setbufEPci
	.word	_ZNSt12strstreambuf7seekoffExSt12_Ios_SeekdirSt13_Ios_Openmode
	.word	_ZNSt12strstreambuf7seekposESt4fposI11__mbstate_tESt13_Ios_Openmode
	.word	_ZNSt15basic_streambufIcSt11char_traitsIcEE4syncEv
	.word	_ZNSt15basic_streambufIcSt11char_traitsIcEE9showmanycEv
	.word	_ZNSt15basic_streambufIcSt11char_traitsIcEE6xsgetnEPci
	.word	_ZNSt12strstreambuf9underflowEv
	.word	_ZNSt15basic_streambufIcSt11char_traitsIcEE5uflowEv
	.word	_ZNSt12strstreambuf9pbackfailEi
	.word	_ZNSt15basic_streambufIcSt11char_traitsIcEE6xsputnEPKci
	.word	_ZNSt12strstreambuf8overflowEi
	.size	_ZTV11open_buffer, 64

	.type	_ZTS11open_buffer,@object       # @_ZTS11open_buffer
	.section	.rodata._ZTS11open_buffer,"aG",@progbits,_ZTS11open_buffer,comdat
	.weak	_ZTS11open_buffer
_ZTS11open_buffer:
	.asciz	"11open_buffer"
	.size	_ZTS11open_buffer, 14

	.type	_ZTI11open_buffer,@object       # @_ZTI11open_buffer
	.section	.rodata._ZTI11open_buffer,"aG",@progbits,_ZTI11open_buffer,comdat
	.weak	_ZTI11open_buffer
	.p2align	2, 0x0
_ZTI11open_buffer:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTS11open_buffer
	.word	_ZTISt12strstreambuf
	.size	_ZTI11open_buffer, 12

	.type	.L.str.25,@object               # @.str.25
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.25:
	.asciz	"%s %d %d"
	.size	.L.str.25, 9

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	" %s"
	.size	.L.str.26, 4

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	" %s\n"
	.size	.L.str.27, 5

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"%s: %d %d %a\n"
	.size	.L.str.28, 14

	.section	".linker-options","e",@llvm_linker_options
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
	.addrsig_sym _ZL4makej
	.addrsig_sym _ZL4dropPv
	.addrsig_sym _Unwind_Resume
	.addrsig_sym _ZSt4cout
	.addrsig_sym _ZTVN10__cxxabiv120__si_class_type_infoE
	.addrsig_sym _ZTS11open_buffer
	.addrsig_sym _ZTISt12strstreambuf
	.addrsig_sym _ZTI11open_buffer

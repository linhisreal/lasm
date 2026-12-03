	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"folders_cpp.cpp"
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
	addi	sp, sp, -928
	.cfi_def_cfa_offset 928
	sw	ra, 924(sp)                     # 4-byte Folded Spill
	sw	s0, 920(sp)                     # 4-byte Folded Spill
	sw	s1, 916(sp)                     # 4-byte Folded Spill
	sw	s2, 912(sp)                     # 4-byte Folded Spill
	sw	s3, 908(sp)                     # 4-byte Folded Spill
	sw	s4, 904(sp)                     # 4-byte Folded Spill
	sw	s5, 900(sp)                     # 4-byte Folded Spill
	sw	s6, 896(sp)                     # 4-byte Folded Spill
	sw	s7, 892(sp)                     # 4-byte Folded Spill
	sw	s8, 888(sp)                     # 4-byte Folded Spill
	sw	s9, 884(sp)                     # 4-byte Folded Spill
	sw	s10, 880(sp)                    # 4-byte Folded Spill
	sw	s11, 876(sp)                    # 4-byte Folded Spill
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
	addi	a0, sp, 392
	call	_ZNSt10filesystem19temp_directory_pathB5cxx11Ev
.Ltmp0:
	lui	a0, %hi(.L.str)
	addi	a1, a0, %lo(.L.str)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE
.Ltmp1:
# %bb.1:
.Ltmp3:
	addi	a0, sp, 364
	addi	a1, sp, 392
	call	_ZNSt10filesystem7__cxx114pathC2ERKS1_
.Ltmp4:
# %bb.2:
.Ltmp6:
	addi	a0, sp, 364
	addi	a1, sp, 104
	call	_ZNSt10filesystem7__cxx114pathdVERKS1_
.Ltmp7:
# %bb.3:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_5
# %bb.4:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_5:
	lw	a0, 104(sp)
	addi	s2, sp, 112
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_7
# %bb.6:
	call	_ZdlPv
.LBB0_7:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_9
# %bb.8:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_9:
	lw	a0, 392(sp)
	addi	s7, sp, 400
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_11
# %bb.10:
	call	_ZdlPv
.LBB0_11:
	sw	zero, 356(sp)
	call	_ZNSt3_V215system_categoryEv
	sw	a0, 360(sp)
.Ltmp9:
	addi	a0, sp, 364
	call	_ZNSt10filesystem10remove_allERKNS_7__cxx114pathE
.Ltmp10:
# %bb.12:
.Ltmp11:
	addi	a0, sp, 364
	call	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp12:
# %bb.13:
	andi	a0, a0, 255
	snez	a1, a0
	addi	a0, a0, -255
	snez	a0, a0
	and	a1, a1, a0
.Ltmp13:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp14:
# %bb.14:
.Ltmp15:
	mv	s0, a0
	addi	a0, sp, 364
	call	_ZNSt10filesystem16create_directoryERKNS_7__cxx114pathE
	mv	a1, a0
.Ltmp16:
# %bb.15:
.Ltmp17:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp18:
# %bb.16:
.Ltmp19:
	mv	s0, a0
	addi	a0, sp, 364
	call	_ZNSt10filesystem16create_directoryERKNS_7__cxx114pathE
	mv	a1, a0
.Ltmp20:
# %bb.17:
.Ltmp21:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp22:
# %bb.18:
.Ltmp23:
	mv	s0, a0
	lui	a0, %hi(.L.str.1)
	addi	a1, a0, %lo(.L.str.1)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
.Ltmp24:
# %bb.19:
.Ltmp26:
	addi	a0, sp, 392
	addi	a1, sp, 364
	call	_ZNSt10filesystem7__cxx114pathC2ERKS1_
.Ltmp27:
# %bb.20:
.Ltmp29:
	addi	a0, sp, 392
	addi	a1, sp, 104
	call	_ZNSt10filesystem7__cxx114pathdVERKS1_
.Ltmp30:
# %bb.21:
.Ltmp32:
	addi	a0, sp, 392
	call	_ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathE
	mv	a1, a0
.Ltmp33:
# %bb.22:
.Ltmp34:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp35:
# %bb.23:
.Ltmp36:
	lui	a1, %hi(.L.str.2)
	addi	a1, a1, %lo(.L.str.2)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp37:
# %bb.24:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_26
# %bb.25:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_26:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_28
# %bb.27:
	call	_ZdlPv
.LBB0_28:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_30
# %bb.29:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_30:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_32
# %bb.31:
	call	_ZdlPv
.LBB0_32:
.Ltmp39:
	addi	a0, sp, 364
	call	_ZNSt10filesystem12current_pathERKNS_7__cxx114pathE
.Ltmp40:
# %bb.33:
.Ltmp41:
	addi	a0, sp, 392
	call	_ZNSt10filesystem12current_pathB5cxx11Ev
.Ltmp42:
# %bb.34:
.Ltmp44:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	addi	a1, sp, 392
	call	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp45:
# %bb.35:
.Ltmp47:
	mv	s0, a0
	lui	a0, %hi(.L.str.3)
	addi	a1, a0, %lo(.L.str.3)
	addi	a0, sp, 72
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp48:
# %bb.36:
.Ltmp50:
	addi	a0, sp, 104
	addi	a1, sp, 72
	call	_ZNSt10filesystem8absoluteERKNS_7__cxx114pathE
.Ltmp51:
# %bb.37:
.Ltmp53:
	addi	a1, sp, 104
	mv	a0, s0
	call	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp54:
# %bb.38:
.Ltmp55:
	lui	a1, %hi(.L.str.2)
	addi	a1, a1, %lo(.L.str.2)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp56:
# %bb.39:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_41
# %bb.40:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_41:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_43
# %bb.42:
	call	_ZdlPv
.LBB0_43:
	lw	a1, 96(sp)
	beqz	a1, .LBB0_45
# %bb.44:
	addi	a0, sp, 96
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_45:
	lw	a0, 72(sp)
	addi	a1, sp, 80
	sw	zero, 96(sp)
	beq	a0, a1, .LBB0_47
# %bb.46:
	call	_ZdlPv
.LBB0_47:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_49
# %bb.48:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_49:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_51
# %bb.50:
	call	_ZdlPv
.LBB0_51:
.Ltmp58:
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp59:
# %bb.52:
	addi	s1, sp, 340
	sw	s1, 332(sp)
	li	a0, 111
	sh	a0, 344(sp)
	lui	a0, 444102
	addi	a0, a0, 1384
	lw	a1, 104(sp)
	sw	a0, 340(sp)
	li	a0, 5
	sw	a0, 336(sp)
.Ltmp61:
	addi	a0, sp, 392
	li	a2, 16
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode
.Ltmp62:
# %bb.53:
	lw	a1, 332(sp)
	lw	a2, 336(sp)
.Ltmp64:
	addi	a0, sp, 392
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp65:
# %bb.54:
	addi	a0, sp, 392
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	lw	a0, 332(sp)
	beq	a0, s1, .LBB0_56
# %bb.55:
	call	_ZdlPv
.LBB0_56:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_58
# %bb.57:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_58:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_60
# %bb.59:
	call	_ZdlPv
.LBB0_60:
.Ltmp67:
	lui	a0, %hi(.L.str.6)
	addi	a1, a0, %lo(.L.str.6)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp68:
# %bb.61:
	addi	s1, sp, 316
	sw	s1, 308(sp)
	lui	a0, 476919
	addi	a0, a0, 1908
	sw	a0, 316(sp)
	lui	a0, 7
	addi	a0, a0, -137
	sh	a0, 320(sp)
	lw	a1, 104(sp)
	li	a0, 6
	sw	a0, 312(sp)
	sb	zero, 322(sp)
.Ltmp70:
	addi	a0, sp, 392
	li	a2, 16
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode
.Ltmp71:
# %bb.62:
	lw	a1, 308(sp)
	lw	a2, 312(sp)
.Ltmp73:
	addi	a0, sp, 392
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp74:
# %bb.63:
	addi	a0, sp, 392
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	lw	a0, 308(sp)
	beq	a0, s1, .LBB0_65
# %bb.64:
	call	_ZdlPv
.LBB0_65:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_67
# %bb.66:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_67:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_69
# %bb.68:
	call	_ZdlPv
.LBB0_69:
.Ltmp76:
	lui	a0, %hi(.L.str.8)
	addi	a1, a0, %lo(.L.str.8)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp77:
# %bb.70:
	addi	s1, sp, 292
	lw	a1, 104(sp)
	sw	s1, 284(sp)
	sw	zero, 288(sp)
	sb	zero, 292(sp)
.Ltmp79:
	addi	a0, sp, 392
	li	a2, 16
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode
.Ltmp80:
# %bb.71:
	lw	a1, 284(sp)
	lw	a2, 288(sp)
.Ltmp82:
	addi	a0, sp, 392
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp83:
# %bb.72:
	addi	a0, sp, 392
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	lw	a0, 284(sp)
	beq	a0, s1, .LBB0_74
# %bb.73:
	call	_ZdlPv
.LBB0_74:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_76
# %bb.75:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_76:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_78
# %bb.77:
	call	_ZdlPv
.LBB0_78:
.Ltmp85:
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp86:
# %bb.79:
.Ltmp88:
	lui	a0, %hi(.L.str.10)
	addi	a1, a0, %lo(.L.str.10)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp89:
# %bb.80:
.Ltmp91:
	addi	a0, sp, 392
	addi	a1, sp, 104
	call	_ZNSt10filesystem14create_symlinkERKNS_7__cxx114pathES3_
.Ltmp92:
# %bb.81:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_83
# %bb.82:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_83:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_85
# %bb.84:
	call	_ZdlPv
.LBB0_85:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_87
# %bb.86:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_87:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_89
# %bb.88:
	call	_ZdlPv
.LBB0_89:
.Ltmp94:
	lui	a0, %hi(.L.str.11)
	addi	a1, a0, %lo(.L.str.11)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp95:
# %bb.90:
.Ltmp97:
	lui	a0, %hi(.L.str.12)
	addi	a1, a0, %lo(.L.str.12)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
.Ltmp98:
# %bb.91:
.Ltmp100:
	addi	a0, sp, 392
	addi	a1, sp, 104
	call	_ZNSt10filesystem24create_directory_symlinkERKNS_7__cxx114pathES3_
.Ltmp101:
# %bb.92:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_94
# %bb.93:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_94:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_96
# %bb.95:
	call	_ZdlPv
.LBB0_96:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_98
# %bb.97:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_98:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_100
# %bb.99:
	call	_ZdlPv
.LBB0_100:
.Ltmp103:
	lui	a0, %hi(.L.str.13)
	addi	a1, a0, %lo(.L.str.13)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp104:
# %bb.101:
.Ltmp106:
	lui	a0, %hi(.L.str.14)
	addi	a1, a0, %lo(.L.str.14)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp107:
# %bb.102:
.Ltmp109:
	addi	a0, sp, 392
	addi	a1, sp, 104
	call	_ZNSt10filesystem14create_symlinkERKNS_7__cxx114pathES3_
.Ltmp110:
# %bb.103:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_105
# %bb.104:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_105:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_107
# %bb.106:
	call	_ZdlPv
.LBB0_107:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_109
# %bb.108:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_109:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_111
# %bb.110:
	call	_ZdlPv
.LBB0_111:
.Ltmp112:
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp113:
# %bb.112:
.Ltmp115:
	lui	a0, %hi(.L.str.15)
	addi	a1, a0, %lo(.L.str.15)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp116:
# %bb.113:
.Ltmp118:
	addi	a0, sp, 392
	addi	a1, sp, 104
	call	_ZNSt10filesystem16create_hard_linkERKNS_7__cxx114pathES3_
.Ltmp119:
# %bb.114:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_116
# %bb.115:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_116:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_118
# %bb.117:
	call	_ZdlPv
.LBB0_118:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_120
# %bb.119:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_120:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_122
# %bb.121:
	call	_ZdlPv
.LBB0_122:
.Ltmp121:
	lui	a0, %hi(.L.str.16)
	addi	a1, a0, %lo(.L.str.16)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp122:
# %bb.123:
.Ltmp124:
	addi	a0, sp, 392
	li	a1, 0
	call	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
.Ltmp125:
# %bb.124:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_126
# %bb.125:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_126:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_128
# %bb.127:
	call	_ZdlPv
.LBB0_128:
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
	call	puts
.Ltmp127:
	lui	a0, %hi(.L.str.16)
	addi	a1, a0, %lo(.L.str.16)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp128:
# %bb.129:
.Ltmp130:
	addi	a0, sp, 392
	li	a1, 1
	call	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
.Ltmp131:
# %bb.130:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_132
# %bb.131:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_132:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_134
# %bb.133:
	call	_ZdlPv
.LBB0_134:
.Ltmp133:
	lui	a0, %hi(.L.str.10)
	addi	a1, a0, %lo(.L.str.10)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp134:
# %bb.135:
.Ltmp136:
	addi	a0, sp, 392
	call	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp137:
# %bb.136:
.Ltmp139:
	mv	s3, a0
	lui	a0, %hi(.L.str.10)
	addi	a1, a0, %lo(.L.str.10)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp140:
# %bb.137:
.Ltmp142:
	addi	a0, sp, 104
	call	_ZNSt10filesystem14symlink_statusERKNS_7__cxx114pathE
.Ltmp143:
# %bb.138:
.Ltmp145:
	mv	s1, a0
	lui	a0, %hi(.L.str.14)
	addi	a1, a0, %lo(.L.str.14)
	addi	a0, sp, 72
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp146:
# %bb.139:
.Ltmp148:
	addi	a0, sp, 72
	call	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp149:
# %bb.140:
.Ltmp151:
	mv	s0, a0
	lui	a0, %hi(.L.str.11)
	addi	a1, a0, %lo(.L.str.11)
	addi	a0, sp, 848
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp152:
# %bb.141:
.Ltmp154:
	addi	a0, sp, 848
	call	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp155:
# %bb.142:
	slli	a1, s3, 24
	srai	a1, a1, 24
	slli	a2, s1, 24
	srai	a2, a2, 24
	slli	a3, s0, 24
	srai	a3, a3, 24
	slli	a0, a0, 24
	srai	a4, a0, 24
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	call	printf
	lw	a1, 872(sp)
	beqz	a1, .LBB0_144
# %bb.143:
	addi	a0, sp, 872
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_144:
	lw	a0, 848(sp)
	addi	s8, sp, 856
	sw	zero, 872(sp)
	beq	a0, s8, .LBB0_146
# %bb.145:
	call	_ZdlPv
.LBB0_146:
	lw	a1, 96(sp)
	beqz	a1, .LBB0_148
# %bb.147:
	addi	a0, sp, 96
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_148:
	lw	a0, 72(sp)
	sw	zero, 96(sp)
	addi	a1, sp, 80
	beq	a0, a1, .LBB0_150
# %bb.149:
	call	_ZdlPv
.LBB0_150:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_152
# %bb.151:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_152:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_154
# %bb.153:
	call	_ZdlPv
.LBB0_154:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_156
# %bb.155:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_156:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_158
# %bb.157:
	call	_ZdlPv
.LBB0_158:
.Ltmp157:
	lui	a0, %hi(.L.str.20)
	addi	a1, a0, %lo(.L.str.20)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
.Ltmp158:
# %bb.159:
.Ltmp160:
	addi	a0, sp, 392
	call	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathE
.Ltmp161:
# %bb.160:
.Ltmp163:
	mv	s3, a0
	mv	s4, a1
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp164:
# %bb.161:
.Ltmp166:
	addi	a0, sp, 104
	call	_ZNSt10filesystem15hard_link_countERKNS_7__cxx114pathE
.Ltmp167:
# %bb.162:
.Ltmp169:
	mv	s5, a0
	mv	s6, a1
	lui	a0, %hi(.L.str.8)
	addi	a1, a0, %lo(.L.str.8)
	addi	a0, sp, 72
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp170:
# %bb.163:
.Ltmp172:
	addi	a0, sp, 72
	call	_ZNSt10filesystem8is_emptyERKNS_7__cxx114pathE
.Ltmp173:
# %bb.164:
.Ltmp175:
	mv	s0, a0
	lui	a0, %hi(.L.str.21)
	addi	a1, a0, %lo(.L.str.21)
	addi	a0, sp, 848
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
.Ltmp176:
# %bb.165:
.Ltmp178:
	addi	a0, sp, 848
	call	_ZNSt10filesystem8is_emptyERKNS_7__cxx114pathE
.Ltmp179:
# %bb.166:
.Ltmp181:
	mv	s1, a0
	lui	a0, %hi(.L.str.11)
	addi	a1, a0, %lo(.L.str.11)
	addi	a0, sp, 820
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp182:
# %bb.167:
.Ltmp184:
	addi	a0, sp, 820
	call	_ZNSt10filesystem8is_emptyERKNS_7__cxx114pathE
.Ltmp185:
# %bb.168:
	lui	a1, %hi(.L.str.19)
	addi	a1, a1, %lo(.L.str.19)
	sw	a0, 0(sp)
	mv	a0, a1
	mv	a2, s3
	mv	a3, s4
	mv	a4, s5
	mv	a5, s6
	mv	a6, s0
	mv	a7, s1
	call	printf
	lw	a1, 844(sp)
	beqz	a1, .LBB0_170
# %bb.169:
	addi	a0, sp, 844
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_170:
	lw	a0, 820(sp)
	addi	s9, sp, 828
	sw	zero, 844(sp)
	beq	a0, s9, .LBB0_172
# %bb.171:
	call	_ZdlPv
.LBB0_172:
	lw	a1, 872(sp)
	beqz	a1, .LBB0_174
# %bb.173:
	addi	a0, sp, 872
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_174:
	lw	a0, 848(sp)
	sw	zero, 872(sp)
	beq	a0, s8, .LBB0_176
# %bb.175:
	call	_ZdlPv
.LBB0_176:
	lw	a1, 96(sp)
	beqz	a1, .LBB0_178
# %bb.177:
	addi	a0, sp, 96
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_178:
	lw	a0, 72(sp)
	sw	zero, 96(sp)
	addi	a1, sp, 80
	beq	a0, a1, .LBB0_180
# %bb.179:
	call	_ZdlPv
.LBB0_180:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_182
# %bb.181:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_182:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_184
# %bb.183:
	call	_ZdlPv
.LBB0_184:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_186
# %bb.185:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_186:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_188
# %bb.187:
	call	_ZdlPv
.LBB0_188:
.Ltmp187:
	lui	a0, %hi(.L.str.12)
	addi	a1, a0, %lo(.L.str.12)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
.Ltmp188:
# %bb.189:
.Ltmp190:
	addi	a0, sp, 392
	addi	a1, sp, 104
	call	_ZNSt10filesystem12read_symlinkERKNS_7__cxx114pathE
.Ltmp191:
# %bb.190:
.Ltmp193:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	addi	a1, sp, 392
	call	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp194:
# %bb.191:
.Ltmp196:
	mv	s0, a0
	lui	a0, %hi(.L.str.10)
	addi	a1, a0, %lo(.L.str.10)
	addi	a0, sp, 72
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp197:
# %bb.192:
.Ltmp199:
	lui	a0, %hi(.L.str.15)
	addi	a1, a0, %lo(.L.str.15)
	addi	a0, sp, 848
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp200:
# %bb.193:
.Ltmp202:
	addi	a0, sp, 72
	addi	a1, sp, 848
	call	_ZNSt10filesystem10equivalentERKNS_7__cxx114pathES3_
	mv	a1, a0
.Ltmp203:
# %bb.194:
.Ltmp204:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp205:
# %bb.195:
.Ltmp207:
	mv	s0, a0
	lui	a0, %hi(.L.str.11)
	addi	a1, a0, %lo(.L.str.11)
	addi	a0, sp, 820
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp208:
# %bb.196:
.Ltmp210:
	lui	a0, %hi(.L.str.22)
	addi	a1, a0, %lo(.L.str.22)
	addi	a0, sp, 792
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
.Ltmp211:
# %bb.197:
.Ltmp213:
	addi	a0, sp, 820
	addi	a1, sp, 792
	call	_ZNSt10filesystem10equivalentERKNS_7__cxx114pathES3_
	mv	a1, a0
.Ltmp214:
# %bb.198:
.Ltmp215:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp216:
# %bb.199:
.Ltmp218:
	mv	s0, a0
	lui	a0, %hi(.L.str.11)
	addi	a1, a0, %lo(.L.str.11)
	addi	a0, sp, 756
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp219:
# %bb.200:
.Ltmp221:
	lui	a0, %hi(.L.str.23)
	addi	a1, a0, %lo(.L.str.23)
	addi	a0, sp, 728
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp222:
# %bb.201:
	addi	a0, sp, 756
	addi	a1, sp, 728
	addi	a2, sp, 356
	call	_ZNSt10filesystem10equivalentERKNS_7__cxx114pathES3_RSt10error_code
	mv	a1, a0
.Ltmp224:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp225:
# %bb.202:
	lw	a1, 356(sp)
.Ltmp226:
	call	_ZNSolsEi
.Ltmp227:
# %bb.203:
.Ltmp228:
	lui	a1, %hi(.L.str.2)
	addi	a1, a1, %lo(.L.str.2)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp229:
# %bb.204:
	lw	a1, 752(sp)
	beqz	a1, .LBB0_206
# %bb.205:
	addi	a0, sp, 752
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_206:
	lw	a0, 728(sp)
	addi	s11, sp, 736
	sw	zero, 752(sp)
	beq	a0, s11, .LBB0_208
# %bb.207:
	call	_ZdlPv
.LBB0_208:
	lw	a1, 780(sp)
	beqz	a1, .LBB0_210
# %bb.209:
	addi	a0, sp, 780
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_210:
	lw	a0, 756(sp)
	addi	s6, sp, 764
	sw	zero, 780(sp)
	beq	a0, s6, .LBB0_212
# %bb.211:
	call	_ZdlPv
.LBB0_212:
	lw	a1, 816(sp)
	beqz	a1, .LBB0_214
# %bb.213:
	addi	a0, sp, 816
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_214:
	lw	a0, 792(sp)
	addi	s5, sp, 800
	sw	zero, 816(sp)
	beq	a0, s5, .LBB0_216
# %bb.215:
	call	_ZdlPv
.LBB0_216:
	lw	a1, 844(sp)
	beqz	a1, .LBB0_218
# %bb.217:
	addi	a0, sp, 844
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_218:
	lw	a0, 820(sp)
	sw	zero, 844(sp)
	beq	a0, s9, .LBB0_220
# %bb.219:
	call	_ZdlPv
.LBB0_220:
	lw	a1, 872(sp)
	beqz	a1, .LBB0_222
# %bb.221:
	addi	a0, sp, 872
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_222:
	lw	a0, 848(sp)
	sw	zero, 872(sp)
	beq	a0, s8, .LBB0_224
# %bb.223:
	call	_ZdlPv
.LBB0_224:
	lw	a1, 96(sp)
	beqz	a1, .LBB0_226
# %bb.225:
	addi	a0, sp, 96
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_226:
	lw	a0, 72(sp)
	sw	zero, 96(sp)
	addi	a1, sp, 80
	beq	a0, a1, .LBB0_228
# %bb.227:
	call	_ZdlPv
.LBB0_228:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_230
# %bb.229:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_230:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_232
# %bb.231:
	call	_ZdlPv
.LBB0_232:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_234
# %bb.233:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_234:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_236
# %bb.235:
	call	_ZdlPv
.LBB0_236:
.Ltmp231:
	lui	a0, %hi(.L.str.24)
	addi	a1, a0, %lo(.L.str.24)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE
.Ltmp232:
# %bb.237:
.Ltmp234:
	addi	a0, sp, 392
	addi	a1, sp, 104
	call	_ZNSt10filesystem9canonicalERKNS_7__cxx114pathE
.Ltmp235:
# %bb.238:
.Ltmp237:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	addi	a1, sp, 392
	call	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp238:
# %bb.239:
.Ltmp240:
	mv	s0, a0
	lui	a0, %hi(.L.str.25)
	addi	a1, a0, %lo(.L.str.25)
	addi	a0, sp, 848
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
.Ltmp241:
# %bb.240:
.Ltmp243:
	addi	a0, sp, 72
	addi	a1, sp, 848
	call	_ZNSt10filesystem16weakly_canonicalERKNS_7__cxx114pathE
.Ltmp244:
# %bb.241:
.Ltmp246:
	addi	a1, sp, 72
	mv	a0, s0
	call	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp247:
# %bb.242:
.Ltmp249:
	mv	s0, a0
	lui	a0, %hi(.L.str.20)
	addi	a1, a0, %lo(.L.str.20)
	addi	a0, sp, 792
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
.Ltmp250:
# %bb.243:
.Ltmp252:
	lui	a0, %hi(.L.str.26)
	addi	a1, a0, %lo(.L.str.26)
	addi	a0, sp, 756
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
.Ltmp253:
# %bb.244:
.Ltmp255:
	addi	a0, sp, 820
	addi	a1, sp, 792
	addi	a2, sp, 756
	call	_ZNSt10filesystem8relativeERKNS_7__cxx114pathES3_
.Ltmp256:
# %bb.245:
.Ltmp258:
	addi	a1, sp, 820
	mv	a0, s0
	call	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp259:
# %bb.246:
.Ltmp261:
	mv	s0, a0
	lui	a0, %hi(.L.str.11)
	addi	a1, a0, %lo(.L.str.11)
	addi	a0, sp, 700
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp262:
# %bb.247:
.Ltmp264:
	lui	a0, %hi(.L.str.21)
	addi	a1, a0, %lo(.L.str.21)
	addi	a0, sp, 672
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
.Ltmp265:
# %bb.248:
.Ltmp267:
	addi	a0, sp, 728
	addi	a1, sp, 700
	addi	a2, sp, 672
	call	_ZNSt10filesystem9proximateERKNS_7__cxx114pathES3_
.Ltmp268:
# %bb.249:
.Ltmp270:
	addi	a1, sp, 728
	mv	a0, s0
	call	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp271:
# %bb.250:
.Ltmp272:
	lui	a1, %hi(.L.str.2)
	addi	a1, a1, %lo(.L.str.2)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp273:
# %bb.251:
	lw	a1, 752(sp)
	beqz	a1, .LBB0_253
# %bb.252:
	addi	a0, sp, 752
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_253:
	lw	a0, 728(sp)
	sw	zero, 752(sp)
	beq	a0, s11, .LBB0_255
# %bb.254:
	call	_ZdlPv
.LBB0_255:
	lw	a1, 696(sp)
	beqz	a1, .LBB0_257
# %bb.256:
	addi	a0, sp, 696
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_257:
	lw	a0, 672(sp)
	addi	s1, sp, 680
	sw	zero, 696(sp)
	beq	a0, s1, .LBB0_259
# %bb.258:
	call	_ZdlPv
.LBB0_259:
	lw	a1, 724(sp)
	beqz	a1, .LBB0_261
# %bb.260:
	addi	a0, sp, 724
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_261:
	lw	a0, 700(sp)
	addi	s3, sp, 708
	sw	zero, 724(sp)
	beq	a0, s3, .LBB0_263
# %bb.262:
	call	_ZdlPv
.LBB0_263:
	lw	a1, 844(sp)
	beqz	a1, .LBB0_265
# %bb.264:
	addi	a0, sp, 844
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_265:
	lw	a0, 820(sp)
	sw	zero, 844(sp)
	beq	a0, s9, .LBB0_267
# %bb.266:
	call	_ZdlPv
.LBB0_267:
	lw	a1, 780(sp)
	beqz	a1, .LBB0_269
# %bb.268:
	addi	a0, sp, 780
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_269:
	lw	a0, 756(sp)
	sw	zero, 780(sp)
	beq	a0, s6, .LBB0_271
# %bb.270:
	call	_ZdlPv
.LBB0_271:
	lw	a1, 816(sp)
	beqz	a1, .LBB0_273
# %bb.272:
	addi	a0, sp, 816
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_273:
	lw	a0, 792(sp)
	sw	zero, 816(sp)
	beq	a0, s5, .LBB0_275
# %bb.274:
	call	_ZdlPv
.LBB0_275:
	lw	a1, 96(sp)
	beqz	a1, .LBB0_277
# %bb.276:
	addi	a0, sp, 96
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_277:
	lw	a0, 72(sp)
	sw	zero, 96(sp)
	addi	a1, sp, 80
	beq	a0, a1, .LBB0_279
# %bb.278:
	call	_ZdlPv
.LBB0_279:
	lw	a1, 872(sp)
	beqz	a1, .LBB0_281
# %bb.280:
	addi	a0, sp, 872
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_281:
	lw	a0, 848(sp)
	sw	zero, 872(sp)
	beq	a0, s8, .LBB0_283
# %bb.282:
	call	_ZdlPv
.LBB0_283:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_285
# %bb.284:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_285:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_287
# %bb.286:
	call	_ZdlPv
.LBB0_287:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_289
# %bb.288:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_289:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_291
# %bb.290:
	call	_ZdlPv
.LBB0_291:
.Ltmp275:
	lui	a0, %hi(.L.str.11)
	addi	a1, a0, %lo(.L.str.11)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp276:
# %bb.292:
	addi	a0, sp, 392
	addi	a1, sp, 356
	call	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathERSt10error_code
	lw	s0, 356(sp)
	beqz	s0, .LBB0_349
# %bb.293:
	lw	a1, 360(sp)
	lw	a0, 0(a1)
	lw	a3, 16(a0)
.Ltmp278:
	addi	a0, sp, 104
	mv	a2, s0
	jalr	a3
.Ltmp279:
# %bb.294:
	lw	a3, 104(sp)
	lui	a0, %hi(.L.str.62)
	addi	a0, a0, %lo(.L.str.62)
	lui	a1, %hi(.L.str.27)
	addi	a1, a1, %lo(.L.str.27)
	mv	a2, s0
	call	printf
	lw	a0, 104(sp)
	beq	a0, s2, .LBB0_296
# %bb.295:
	call	_ZdlPv
.LBB0_296:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_298
.LBB0_297:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_298:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_300
# %bb.299:
	call	_ZdlPv
.LBB0_300:
.Ltmp281:
	lui	a0, %hi(.L.str.23)
	addi	a1, a0, %lo(.L.str.23)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp282:
# %bb.301:
	addi	a0, sp, 392
	addi	a1, sp, 356
	call	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathERSt10error_code
	lw	s0, 356(sp)
	beqz	s0, .LBB0_350
# %bb.302:
	lw	a1, 360(sp)
	lw	a0, 0(a1)
	lw	a3, 16(a0)
.Ltmp284:
	addi	a0, sp, 104
	mv	a2, s0
	jalr	a3
.Ltmp285:
# %bb.303:
	lw	a3, 104(sp)
	lui	a0, %hi(.L.str.62)
	addi	a0, a0, %lo(.L.str.62)
	lui	a1, %hi(.L.str.28)
	addi	a1, a1, %lo(.L.str.28)
	mv	a2, s0
	call	printf
	lw	a0, 104(sp)
	beq	a0, s2, .LBB0_305
# %bb.304:
	call	_ZdlPv
.LBB0_305:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_307
.LBB0_306:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_307:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_309
# %bb.308:
	call	_ZdlPv
.LBB0_309:
.Ltmp287:
	lui	a0, %hi(.L.str.29)
	addi	a1, a0, %lo(.L.str.29)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp288:
# %bb.310:
.Ltmp290:
	addi	a0, sp, 392
	addi	a1, sp, 356
	call	_ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathERSt10error_code
.Ltmp291:
# %bb.311:
	lw	s0, 356(sp)
	beqz	s0, .LBB0_351
# %bb.312:
	lw	a1, 360(sp)
	lw	a0, 0(a1)
	lw	a3, 16(a0)
.Ltmp292:
	addi	a0, sp, 104
	mv	a2, s0
	jalr	a3
.Ltmp293:
# %bb.313:
	lw	a3, 104(sp)
	lui	a0, %hi(.L.str.62)
	addi	a0, a0, %lo(.L.str.62)
	lui	a1, %hi(.L.str.30)
	addi	a1, a1, %lo(.L.str.30)
	mv	a2, s0
	call	printf
	lw	a0, 104(sp)
	beq	a0, s2, .LBB0_315
# %bb.314:
	call	_ZdlPv
.LBB0_315:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_317
.LBB0_316:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_317:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_319
# %bb.318:
	call	_ZdlPv
.LBB0_319:
.Ltmp295:
	lui	a0, %hi(.L.str.11)
	addi	a1, a0, %lo(.L.str.11)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp296:
# %bb.320:
	addi	a0, sp, 392
	addi	a1, sp, 356
	call	_ZNSt10filesystem6removeERKNS_7__cxx114pathERSt10error_code
	lw	s0, 356(sp)
	beqz	s0, .LBB0_352
# %bb.321:
	lw	a1, 360(sp)
	lw	a0, 0(a1)
	lw	a3, 16(a0)
.Ltmp298:
	addi	a0, sp, 104
	mv	a2, s0
	jalr	a3
.Ltmp299:
# %bb.322:
	lw	a3, 104(sp)
	lui	a0, %hi(.L.str.62)
	addi	a0, a0, %lo(.L.str.62)
	lui	a1, %hi(.L.str.31)
	addi	a1, a1, %lo(.L.str.31)
	mv	a2, s0
	call	printf
	lw	a0, 104(sp)
	beq	a0, s2, .LBB0_324
# %bb.323:
	call	_ZdlPv
.LBB0_324:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_326
.LBB0_325:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_326:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_328
# %bb.327:
	call	_ZdlPv
.LBB0_328:
.Ltmp301:
	lui	a0, %hi(.L.str.23)
	addi	a1, a0, %lo(.L.str.23)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp302:
# %bb.329:
	addi	a0, sp, 392
	addi	a1, sp, 356
	call	_ZNSt10filesystem6removeERKNS_7__cxx114pathERSt10error_code
	mv	a1, a0
.Ltmp304:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp305:
# %bb.330:
.Ltmp307:
	mv	s0, a0
	lui	a0, %hi(.L.str.14)
	addi	a1, a0, %lo(.L.str.14)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp308:
# %bb.331:
.Ltmp310:
	addi	a0, sp, 104
	call	_ZNSt10filesystem6removeERKNS_7__cxx114pathE
	mv	a1, a0
.Ltmp311:
# %bb.332:
.Ltmp312:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp313:
# %bb.333:
.Ltmp314:
	lui	a1, %hi(.L.str.2)
	addi	a1, a1, %lo(.L.str.2)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp315:
# %bb.334:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_336
# %bb.335:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_336:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_338
# %bb.337:
	call	_ZdlPv
.LBB0_338:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_340
# %bb.339:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_340:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_342
# %bb.341:
	call	_ZdlPv
.LBB0_342:
.Ltmp317:
	lui	a0, %hi(.L.str.23)
	addi	a1, a0, %lo(.L.str.23)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp318:
# %bb.343:
.Ltmp320:
	addi	a0, sp, 276
	addi	a1, sp, 392
	addi	a3, sp, 356
	li	a2, 0
	call	_ZNSt10filesystem7__cxx1118directory_iteratorC2ERKNS0_4pathENS_17directory_optionsEPSt10error_code
.Ltmp321:
# %bb.344:
	lw	s0, 356(sp)
	beqz	s0, .LBB0_353
# %bb.345:
	lw	a1, 360(sp)
	lw	a0, 0(a1)
	lw	a3, 16(a0)
.Ltmp323:
	addi	a0, sp, 104
	mv	a2, s0
	jalr	a3
.Ltmp324:
# %bb.346:
	lw	a3, 104(sp)
	lui	a0, %hi(.L.str.62)
	addi	a0, a0, %lo(.L.str.62)
	lui	a1, %hi(.L.str.32)
	addi	a1, a1, %lo(.L.str.32)
	mv	a2, s0
	call	printf
	lw	a0, 104(sp)
	beq	a0, s2, .LBB0_348
# %bb.347:
	call	_ZdlPv
.LBB0_348:
	lw	s0, 280(sp)
	bnez	s0, .LBB0_354
	j	.LBB0_360
.LBB0_349:
	lui	a0, %hi(.L.str.62)
	addi	a0, a0, %lo(.L.str.62)
	lui	a1, %hi(.L.str.27)
	addi	a1, a1, %lo(.L.str.27)
	lui	a2, %hi(.L.str.63)
	addi	a3, a2, %lo(.L.str.63)
	li	a2, 0
	call	printf
	lw	a1, 416(sp)
	bnez	a1, .LBB0_297
	j	.LBB0_298
.LBB0_350:
	lui	a0, %hi(.L.str.62)
	addi	a0, a0, %lo(.L.str.62)
	lui	a1, %hi(.L.str.28)
	addi	a1, a1, %lo(.L.str.28)
	lui	a2, %hi(.L.str.63)
	addi	a3, a2, %lo(.L.str.63)
	li	a2, 0
	call	printf
	lw	a1, 416(sp)
	bnez	a1, .LBB0_306
	j	.LBB0_307
.LBB0_351:
	lui	a0, %hi(.L.str.62)
	addi	a0, a0, %lo(.L.str.62)
	lui	a1, %hi(.L.str.30)
	addi	a1, a1, %lo(.L.str.30)
	lui	a2, %hi(.L.str.63)
	addi	a3, a2, %lo(.L.str.63)
	li	a2, 0
	call	printf
	lw	a1, 416(sp)
	bnez	a1, .LBB0_316
	j	.LBB0_317
.LBB0_352:
	lui	a0, %hi(.L.str.62)
	addi	a0, a0, %lo(.L.str.62)
	lui	a1, %hi(.L.str.31)
	addi	a1, a1, %lo(.L.str.31)
	lui	a2, %hi(.L.str.63)
	addi	a3, a2, %lo(.L.str.63)
	li	a2, 0
	call	printf
	lw	a1, 416(sp)
	bnez	a1, .LBB0_325
	j	.LBB0_326
.LBB0_353:
	lui	a0, %hi(.L.str.62)
	addi	a0, a0, %lo(.L.str.62)
	lui	a1, %hi(.L.str.32)
	addi	a1, a1, %lo(.L.str.32)
	lui	a2, %hi(.L.str.63)
	addi	a3, a2, %lo(.L.str.63)
	li	a2, 0
	call	printf
	lw	s0, 280(sp)
	beqz	s0, .LBB0_360
.LBB0_354:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB0_356
# %bb.355:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB0_357
	j	.LBB0_360
.LBB0_356:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB0_360
.LBB0_357:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	bnez	a0, .LBB0_358
	j	.LBB0_891
.LBB0_358:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB0_360
.LBB0_359:
	lw	a0, 0(s0)
	lw	a1, 12(a0)
	mv	a0, s0
	jalr	a1
.LBB0_360:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_362
# %bb.361:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_362:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_364
# %bb.363:
	call	_ZdlPv
.LBB0_364:
.Ltmp326:
	lui	a0, %hi(.L.str.11)
	addi	a1, a0, %lo(.L.str.11)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp327:
# %bb.365:
.Ltmp329:
	addi	a0, sp, 248
	addi	a1, sp, 392
	addi	a2, sp, 356
	call	_ZNSt10filesystem12read_symlinkERKNS_7__cxx114pathERSt10error_code
.Ltmp330:
# %bb.366:
	lw	s0, 356(sp)
	beqz	s0, .LBB0_414
# %bb.367:
	lw	a1, 360(sp)
	lw	a0, 0(a1)
	lw	a3, 16(a0)
.Ltmp332:
	addi	a0, sp, 104
	mv	a2, s0
	jalr	a3
.Ltmp333:
# %bb.368:
	lw	a3, 104(sp)
	lui	a0, %hi(.L.str.62)
	addi	a0, a0, %lo(.L.str.62)
	lui	a1, %hi(.L.str.33)
	addi	a1, a1, %lo(.L.str.33)
	mv	a2, s0
	call	printf
	lw	a0, 104(sp)
	beq	a0, s2, .LBB0_370
# %bb.369:
	call	_ZdlPv
.LBB0_370:
	lw	a1, 272(sp)
	beqz	a1, .LBB0_372
.LBB0_371:
	addi	a0, sp, 272
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_372:
	lw	a0, 248(sp)
	addi	a1, sp, 256
	sw	zero, 272(sp)
	beq	a0, a1, .LBB0_374
# %bb.373:
	call	_ZdlPv
.LBB0_374:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_376
# %bb.375:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_376:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_378
# %bb.377:
	call	_ZdlPv
.LBB0_378:
.Ltmp335:
	lui	a0, %hi(.L.str.23)
	addi	a1, a0, %lo(.L.str.23)
	addi	a0, sp, 672
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp336:
# %bb.379:
.Ltmp338:
	lui	a0, %hi(.L.str.66)
	addi	a1, a0, %lo(.L.str.66)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
.Ltmp339:
# %bb.380:
.Ltmp341:
	addi	a0, sp, 672
	addi	a1, sp, 392
	call	_ZNSt10filesystem6renameERKNS_7__cxx114pathES3_
.Ltmp342:
# %bb.381:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_383
# %bb.382:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_383:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_385
# %bb.384:
	call	_ZdlPv
.LBB0_385:
	lw	a1, 696(sp)
	beqz	a1, .LBB0_387
# %bb.386:
	addi	a0, sp, 696
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_387:
	lw	a0, 672(sp)
	sw	zero, 696(sp)
	beq	a0, s1, .LBB0_389
# %bb.388:
	call	_ZdlPv
.LBB0_389:
	lui	a0, %hi(.L.str.64)
	addi	a0, a0, %lo(.L.str.64)
	call	puts
.LBB0_390:
.Ltmp346:
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	addi	a0, sp, 700
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp347:
# %bb.391:
.Ltmp349:
	lui	a0, %hi(.L.str.6)
	addi	a1, a0, %lo(.L.str.6)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp350:
# %bb.392:
.Ltmp352:
	addi	a0, sp, 700
	addi	a1, sp, 392
	li	a2, 0
	call	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp353:
# %bb.393:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_395
# %bb.394:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_395:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_397
# %bb.396:
	call	_ZdlPv
.LBB0_397:
	lw	a1, 724(sp)
	beqz	a1, .LBB0_399
# %bb.398:
	addi	a0, sp, 724
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_399:
	lw	a0, 700(sp)
	sw	zero, 724(sp)
	beq	a0, s3, .LBB0_401
# %bb.400:
	call	_ZdlPv
.LBB0_401:
	lui	a0, %hi(.L.str.64)
	addi	a0, a0, %lo(.L.str.64)
	call	puts
.LBB0_402:
.Ltmp357:
	lui	a0, %hi(.L.str.67)
	addi	a1, a0, %lo(.L.str.67)
	addi	a0, sp, 728
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp358:
# %bb.403:
.Ltmp360:
	addi	a0, sp, 728
	call	_ZNSt10filesystem16create_directoryERKNS_7__cxx114pathE
.Ltmp361:
# %bb.404:
	lw	a1, 752(sp)
	beqz	a1, .LBB0_406
# %bb.405:
	addi	a0, sp, 752
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_406:
	lw	a0, 728(sp)
	sw	zero, 752(sp)
	beq	a0, s11, .LBB0_408
# %bb.407:
	call	_ZdlPv
.LBB0_408:
	lui	a0, %hi(.L.str.64)
	addi	a0, a0, %lo(.L.str.64)
	call	puts
.LBB0_409:
.Ltmp365:
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	addi	a0, sp, 756
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp366:
# %bb.410:
.Ltmp368:
	addi	a0, sp, 784
	addi	a1, sp, 756
	li	a2, 0
	li	a3, 0
	call	_ZNSt10filesystem7__cxx1118directory_iteratorC2ERKNS0_4pathENS_17directory_optionsEPSt10error_code
.Ltmp369:
# %bb.411:
	lw	s0, 788(sp)
	beqz	s0, .LBB0_419
# %bb.412:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB0_415
# %bb.413:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB0_416
	j	.LBB0_419
.LBB0_414:
	lui	a0, %hi(.L.str.62)
	addi	a0, a0, %lo(.L.str.62)
	lui	a1, %hi(.L.str.33)
	addi	a1, a1, %lo(.L.str.33)
	lui	a2, %hi(.L.str.63)
	addi	a3, a2, %lo(.L.str.63)
	li	a2, 0
	call	printf
	lw	a1, 272(sp)
	bnez	a1, .LBB0_371
	j	.LBB0_372
.LBB0_415:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB0_419
.LBB0_416:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	bnez	a0, .LBB0_417
	j	.LBB0_892
.LBB0_417:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB0_419
.LBB0_418:
	lw	a0, 0(s0)
	lw	a1, 12(a0)
	mv	a0, s0
	jalr	a1
.LBB0_419:
	lw	a1, 780(sp)
	beqz	a1, .LBB0_421
# %bb.420:
	addi	a0, sp, 780
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_421:
	lw	a0, 756(sp)
	sw	zero, 780(sp)
	beq	a0, s6, .LBB0_423
# %bb.422:
	call	_ZdlPv
.LBB0_423:
	lui	a0, %hi(.L.str.64)
	addi	a0, a0, %lo(.L.str.64)
	call	puts
.LBB0_424:
.Ltmp373:
	lui	a0, %hi(.L.str.23)
	addi	a1, a0, %lo(.L.str.23)
	addi	a0, sp, 792
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp374:
# %bb.425:
.Ltmp376:
	addi	a0, sp, 820
	addi	a1, sp, 792
	call	_ZNSt10filesystem9canonicalERKNS_7__cxx114pathE
.Ltmp377:
# %bb.426:
	lw	a1, 844(sp)
	beqz	a1, .LBB0_428
# %bb.427:
	addi	a0, sp, 844
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_428:
	lw	a0, 820(sp)
	sw	zero, 844(sp)
	beq	a0, s9, .LBB0_430
# %bb.429:
	call	_ZdlPv
.LBB0_430:
	lw	a1, 816(sp)
	beqz	a1, .LBB0_432
# %bb.431:
	addi	a0, sp, 816
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_432:
	lw	a0, 792(sp)
	sw	zero, 816(sp)
	beq	a0, s5, .LBB0_434
# %bb.433:
	call	_ZdlPv
.LBB0_434:
	lui	a0, %hi(.L.str.64)
	addi	a0, a0, %lo(.L.str.64)
	call	puts
.LBB0_435:
.Ltmp381:
	lui	a0, %hi(.L.str.11)
	addi	a1, a0, %lo(.L.str.11)
	addi	a0, sp, 848
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp382:
# %bb.436:
.Ltmp384:
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp385:
# %bb.437:
.Ltmp387:
	addi	a0, sp, 848
	addi	a1, sp, 392
	li	a2, 0
	call	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp388:
# %bb.438:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_440
# %bb.439:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_440:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_442
# %bb.441:
	call	_ZdlPv
.LBB0_442:
	lw	a1, 872(sp)
	beqz	a1, .LBB0_444
# %bb.443:
	addi	a0, sp, 872
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_444:
	lw	a0, 848(sp)
	sw	zero, 872(sp)
	beq	a0, s8, .LBB0_446
# %bb.445:
	call	_ZdlPv
.LBB0_446:
	lui	a0, %hi(.L.str.64)
	addi	a0, a0, %lo(.L.str.64)
	call	puts
.LBB0_447:
.Ltmp393:
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp394:
# %bb.448:
.Ltmp396:
	lui	a0, %hi(.L.str.34)
	addi	a1, a0, %lo(.L.str.34)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp397:
# %bb.449:
.Ltmp399:
	addi	a0, sp, 392
	addi	a1, sp, 104
	li	a2, 0
	call	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE
	mv	a1, a0
.Ltmp400:
# %bb.450:
.Ltmp401:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp402:
# %bb.451:
.Ltmp404:
	mv	s0, a0
	lui	a0, %hi(.L.str.6)
	addi	a1, a0, %lo(.L.str.6)
	addi	a0, sp, 72
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp405:
# %bb.452:
.Ltmp407:
	lui	a0, %hi(.L.str.34)
	addi	a1, a0, %lo(.L.str.34)
	addi	a0, sp, 220
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp408:
# %bb.453:
.Ltmp410:
	addi	a0, sp, 72
	addi	a1, sp, 220
	li	a2, 1
	call	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE
	mv	a1, a0
.Ltmp411:
# %bb.454:
.Ltmp412:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp413:
# %bb.455:
.Ltmp415:
	mv	s0, a0
	lui	a0, %hi(.L.str.34)
	addi	a1, a0, %lo(.L.str.34)
	addi	a0, sp, 192
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp416:
# %bb.456:
.Ltmp418:
	addi	a0, sp, 44
	addi	a1, sp, 192
	call	_ZL3getRKNSt10filesystem7__cxx114pathE
.Ltmp419:
# %bb.457:
	lw	a1, 44(sp)
	lw	a2, 48(sp)
.Ltmp421:
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp422:
# %bb.458:
	lw	a0, 44(sp)
	addi	a1, sp, 52
	beq	a0, a1, .LBB0_460
# %bb.459:
	call	_ZdlPv
.LBB0_460:
	lw	a1, 216(sp)
	beqz	a1, .LBB0_462
# %bb.461:
	addi	a0, sp, 216
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_462:
	lw	a0, 192(sp)
	addi	a1, sp, 200
	sw	zero, 216(sp)
	beq	a0, a1, .LBB0_464
# %bb.463:
	call	_ZdlPv
.LBB0_464:
	lw	a1, 244(sp)
	beqz	a1, .LBB0_466
# %bb.465:
	addi	a0, sp, 244
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_466:
	lw	a0, 220(sp)
	addi	s1, sp, 228
	sw	zero, 244(sp)
	beq	a0, s1, .LBB0_468
# %bb.467:
	call	_ZdlPv
.LBB0_468:
	lw	a1, 96(sp)
	beqz	a1, .LBB0_470
# %bb.469:
	addi	a0, sp, 96
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_470:
	lw	a0, 72(sp)
	sw	zero, 96(sp)
	addi	a1, sp, 80
	beq	a0, a1, .LBB0_472
# %bb.471:
	call	_ZdlPv
.LBB0_472:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_474
# %bb.473:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_474:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_476
# %bb.475:
	call	_ZdlPv
.LBB0_476:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_478
# %bb.477:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_478:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_480
# %bb.479:
	call	_ZdlPv
.LBB0_480:
.Ltmp424:
	lui	a0, %hi(.L.str.6)
	addi	a1, a0, %lo(.L.str.6)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp425:
# %bb.481:
.Ltmp427:
	lui	a0, %hi(.L.str.34)
	addi	a1, a0, %lo(.L.str.34)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp428:
# %bb.482:
.Ltmp430:
	addi	a0, sp, 392
	addi	a1, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE
	mv	a1, a0
.Ltmp431:
# %bb.483:
.Ltmp432:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp433:
# %bb.484:
.Ltmp435:
	mv	s0, a0
	lui	a0, %hi(.L.str.34)
	addi	a1, a0, %lo(.L.str.34)
	addi	a0, sp, 72
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp436:
# %bb.485:
.Ltmp438:
	addi	a0, sp, 220
	addi	a1, sp, 72
	call	_ZL3getRKNSt10filesystem7__cxx114pathE
.Ltmp439:
# %bb.486:
	lw	a1, 220(sp)
	lw	a2, 224(sp)
.Ltmp441:
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp442:
# %bb.487:
.Ltmp443:
	lui	a1, %hi(.L.str.2)
	addi	a1, a1, %lo(.L.str.2)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp444:
# %bb.488:
	lw	a0, 220(sp)
	beq	a0, s1, .LBB0_490
# %bb.489:
	call	_ZdlPv
.LBB0_490:
	lw	a1, 96(sp)
	beqz	a1, .LBB0_492
# %bb.491:
	addi	a0, sp, 96
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_492:
	lw	a0, 72(sp)
	sw	zero, 96(sp)
	addi	a1, sp, 80
	beq	a0, a1, .LBB0_494
# %bb.493:
	call	_ZdlPv
.LBB0_494:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_496
# %bb.495:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_496:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_498
# %bb.497:
	call	_ZdlPv
.LBB0_498:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_500
# %bb.499:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_500:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_502
# %bb.501:
	call	_ZdlPv
.LBB0_502:
.Ltmp446:
	lui	a0, %hi(.L.str.11)
	addi	a1, a0, %lo(.L.str.11)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp447:
# %bb.503:
.Ltmp449:
	lui	a0, %hi(.L.str.35)
	addi	a1, a0, %lo(.L.str.35)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp450:
# %bb.504:
.Ltmp452:
	addi	a0, sp, 392
	addi	a1, sp, 104
	li	a2, 0
	call	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp453:
# %bb.505:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_507
# %bb.506:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_507:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_509
# %bb.508:
	call	_ZdlPv
.LBB0_509:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_511
# %bb.510:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_511:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_513
# %bb.512:
	call	_ZdlPv
.LBB0_513:
.Ltmp455:
	lui	a0, %hi(.L.str.11)
	addi	a1, a0, %lo(.L.str.11)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp456:
# %bb.514:
.Ltmp458:
	lui	a0, %hi(.L.str.36)
	addi	a1, a0, %lo(.L.str.36)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp459:
# %bb.515:
.Ltmp461:
	addi	a0, sp, 392
	addi	a1, sp, 104
	li	a2, 8
	call	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp462:
# %bb.516:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_518
# %bb.517:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_518:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_520
# %bb.519:
	call	_ZdlPv
.LBB0_520:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_522
# %bb.521:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_522:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_524
# %bb.523:
	call	_ZdlPv
.LBB0_524:
.Ltmp464:
	lui	a0, %hi(.L.str.10)
	addi	a1, a0, %lo(.L.str.10)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp465:
# %bb.525:
.Ltmp467:
	lui	a0, %hi(.L.str.37)
	addi	a1, a0, %lo(.L.str.37)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp468:
# %bb.526:
.Ltmp470:
	addi	a0, sp, 392
	addi	a1, sp, 104
	li	a2, 16
	call	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp471:
# %bb.527:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_529
# %bb.528:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_529:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_531
# %bb.530:
	call	_ZdlPv
.LBB0_531:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_533
# %bb.532:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_533:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_535
# %bb.534:
	call	_ZdlPv
.LBB0_535:
.Ltmp473:
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp474:
# %bb.536:
.Ltmp476:
	lui	a0, %hi(.L.str.38)
	addi	a1, a0, %lo(.L.str.38)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp477:
# %bb.537:
.Ltmp479:
	addi	a0, sp, 392
	addi	a1, sp, 104
	li	a2, 0
	call	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp480:
# %bb.538:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_540
# %bb.539:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_540:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_542
# %bb.541:
	call	_ZdlPv
.LBB0_542:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_544
# %bb.543:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_544:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_546
# %bb.545:
	call	_ZdlPv
.LBB0_546:
	lui	a0, %hi(.L.str.39)
	addi	a0, a0, %lo(.L.str.39)
	call	puts
.Ltmp482:
	lui	a0, %hi(.L.str.35)
	addi	a1, a0, %lo(.L.str.35)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp483:
# %bb.547:
.Ltmp485:
	addi	a0, sp, 392
	li	a1, 0
	call	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
.Ltmp486:
# %bb.548:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_550
# %bb.549:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_550:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_552
# %bb.551:
	call	_ZdlPv
.LBB0_552:
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	call	puts
.Ltmp488:
	lui	a0, %hi(.L.str.36)
	addi	a1, a0, %lo(.L.str.36)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp489:
# %bb.553:
.Ltmp491:
	addi	a0, sp, 392
	li	a1, 0
	call	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
.Ltmp492:
# %bb.554:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_556
# %bb.555:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_556:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_558
# %bb.557:
	call	_ZdlPv
.LBB0_558:
.Ltmp494:
	lui	a0, %hi(.L.str.38)
	addi	a1, a0, %lo(.L.str.38)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp495:
# %bb.559:
.Ltmp497:
	lui	a0, %hi(.L.str.41)
	addi	a1, a0, %lo(.L.str.41)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
.Ltmp498:
# %bb.560:
.Ltmp500:
	addi	a0, sp, 392
	addi	a1, sp, 104
	call	_ZNSt10filesystem6renameERKNS_7__cxx114pathES3_
.Ltmp501:
# %bb.561:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_563
# %bb.562:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_563:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_565
# %bb.564:
	call	_ZdlPv
.LBB0_565:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_567
# %bb.566:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_567:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_569
# %bb.568:
	call	_ZdlPv
.LBB0_569:
.Ltmp503:
	lui	a0, %hi(.L.str.34)
	addi	a1, a0, %lo(.L.str.34)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp504:
# %bb.570:
.Ltmp506:
	addi	a0, sp, 392
	li	a1, 9
	li	a2, 0
	call	_ZNSt10filesystem11resize_fileERKNS_7__cxx114pathEy
.Ltmp507:
# %bb.571:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_573
# %bb.572:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_573:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_575
# %bb.574:
	call	_ZdlPv
.LBB0_575:
.Ltmp509:
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp510:
# %bb.576:
.Ltmp512:
	addi	a0, sp, 392
	li	a1, 2
	li	a2, 0
	call	_ZNSt10filesystem11resize_fileERKNS_7__cxx114pathEy
.Ltmp513:
# %bb.577:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_579
# %bb.578:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_579:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_581
# %bb.580:
	call	_ZdlPv
.LBB0_581:
.Ltmp515:
	lui	a0, %hi(.L.str.34)
	addi	a1, a0, %lo(.L.str.34)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp516:
# %bb.582:
.Ltmp518:
	addi	a0, sp, 220
	addi	a1, sp, 392
	call	_ZL3getRKNSt10filesystem7__cxx114pathE
.Ltmp519:
# %bb.583:
	lw	s0, 224(sp)
.Ltmp521:
	lui	a0, %hi(.L.str.15)
	addi	a1, a0, %lo(.L.str.15)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp522:
# %bb.584:
.Ltmp524:
	addi	a0, sp, 192
	addi	a1, sp, 104
	call	_ZL3getRKNSt10filesystem7__cxx114pathE
.Ltmp525:
# %bb.585:
	lw	s1, 192(sp)
.Ltmp527:
	lui	a0, %hi(.L.str.43)
	addi	a1, a0, %lo(.L.str.43)
	addi	a0, sp, 72
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp528:
# %bb.586:
.Ltmp530:
	addi	a0, sp, 44
	addi	a1, sp, 72
	call	_ZL3getRKNSt10filesystem7__cxx114pathE
.Ltmp531:
# %bb.587:
	lw	a3, 44(sp)
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	mv	a1, s0
	mv	a2, s1
	call	printf
	lw	a0, 44(sp)
	addi	a1, sp, 52
	beq	a0, a1, .LBB0_589
# %bb.588:
	call	_ZdlPv
.LBB0_589:
	lw	a1, 96(sp)
	addi	s1, sp, 228
	beqz	a1, .LBB0_591
# %bb.590:
	addi	a0, sp, 96
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_591:
	lw	a0, 72(sp)
	sw	zero, 96(sp)
	addi	a1, sp, 80
	beq	a0, a1, .LBB0_593
# %bb.592:
	call	_ZdlPv
.LBB0_593:
	lw	a0, 192(sp)
	addi	a1, sp, 200
	beq	a0, a1, .LBB0_595
# %bb.594:
	call	_ZdlPv
.LBB0_595:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_597
# %bb.596:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_597:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_599
# %bb.598:
	call	_ZdlPv
.LBB0_599:
	lw	a0, 220(sp)
	beq	a0, s1, .LBB0_601
# %bb.600:
	call	_ZdlPv
.LBB0_601:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_603
# %bb.602:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_603:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_605
# %bb.604:
	call	_ZdlPv
.LBB0_605:
.Ltmp533:
	lui	a0, %hi(.L.str.34)
	addi	a1, a0, %lo(.L.str.34)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp534:
# %bb.606:
.Ltmp536:
	addi	a0, sp, 392
	li	a1, 384
	li	a2, 1
	call	_ZNSt10filesystem11permissionsERKNS_7__cxx114pathENS_5permsENS_12perm_optionsE
.Ltmp537:
# %bb.607:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_609
# %bb.608:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_609:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_611
# %bb.610:
	call	_ZdlPv
.LBB0_611:
.Ltmp539:
	lui	a0, %hi(.L.str.34)
	addi	a1, a0, %lo(.L.str.34)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp540:
# %bb.612:
.Ltmp542:
	addi	a0, sp, 392
	li	a1, 33
	li	a2, 2
	call	_ZNSt10filesystem11permissionsERKNS_7__cxx114pathENS_5permsENS_12perm_optionsE
.Ltmp543:
# %bb.613:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_615
# %bb.614:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_615:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_617
# %bb.616:
	call	_ZdlPv
.LBB0_617:
.Ltmp545:
	lui	a0, %hi(.L.str.34)
	addi	a1, a0, %lo(.L.str.34)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp546:
# %bb.618:
.Ltmp548:
	addi	a0, sp, 392
	li	a1, 128
	li	a2, 4
	call	_ZNSt10filesystem11permissionsERKNS_7__cxx114pathENS_5permsENS_12perm_optionsE
.Ltmp549:
# %bb.619:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_621
# %bb.620:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_621:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_623
# %bb.622:
	call	_ZdlPv
.LBB0_623:
.Ltmp551:
	lui	a0, %hi(.L.str.34)
	addi	a1, a0, %lo(.L.str.34)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp552:
# %bb.624:
.Ltmp554:
	addi	a0, sp, 392
	call	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp555:
# %bb.625:
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	lw	a1, 416(sp)
	beqz	a1, .LBB0_627
# %bb.626:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_627:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_629
# %bb.628:
	call	_ZdlPv
.LBB0_629:
.Ltmp557:
	lui	a0, %hi(.L.str.34)
	addi	a1, a0, %lo(.L.str.34)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp558:
# %bb.630:
.Ltmp560:
	addi	a0, sp, 392
	li	a1, 448
	li	a2, 1
	call	_ZNSt10filesystem11permissionsERKNS_7__cxx114pathENS_5permsENS_12perm_optionsE
.Ltmp561:
# %bb.631:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_633
# %bb.632:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_633:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_635
# %bb.634:
	call	_ZdlPv
.LBB0_635:
.Ltmp563:
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp564:
# %bb.636:
.Ltmp566:
	lui	a0, 718871
	addi	a1, a0, -747
	lui	a0, 772617
	addi	a2, a0, -916
	addi	a0, sp, 392
	call	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathENSt6chrono10time_pointINS_12__file_clockENS4_8durationIxSt5ratioILx1ELx1000000000EEEEEE
.Ltmp567:
# %bb.637:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_639
# %bb.638:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_639:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_641
# %bb.640:
	call	_ZdlPv
.LBB0_641:
.Ltmp569:
	lui	a0, %hi(.L.str.15)
	addi	a1, a0, %lo(.L.str.15)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp570:
# %bb.642:
.Ltmp572:
	addi	a0, sp, 392
	call	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathE
.Ltmp573:
# %bb.643:
	lui	a2, 772617
	addi	a2, a2, -916
	xor	a1, a1, a2
	lui	a2, 718871
	addi	a2, a2, -747
	xor	a0, a0, a2
	or	a0, a0, a1
	seqz	a1, a0
.Ltmp574:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp575:
# %bb.644:
.Ltmp577:
	mv	s0, a0
	lui	a0, %hi(.L.str.34)
	addi	a1, a0, %lo(.L.str.34)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp578:
# %bb.645:
.Ltmp580:
	addi	a0, sp, 104
	call	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathE
.Ltmp581:
# %bb.646:
	lui	a2, 772617
	addi	a2, a2, -916
	beq	a1, a2, .LBB0_648
# %bb.647:
	slt	a1, a2, a1
	j	.LBB0_649
.LBB0_648:
	lui	a1, 718871
	addi	a1, a1, -747
	sltu	a1, a1, a0
.LBB0_649:
.Ltmp582:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp583:
# %bb.650:
	mv	s0, a0
	call	_ZNSt6chrono3_V212system_clock3nowEv
	lui	a2, 264928
	add	a2, a2, a0
	sltu	a0, a2, a0
	lui	a3, 682637
	addi	a3, a3, 691
	add	a1, a1, a3
	add	a0, a0, a1
	lui	a1, 772617
	addi	a1, a1, -916
	beq	a0, a1, .LBB0_652
# %bb.651:
	slt	a1, a1, a0
	j	.LBB0_653
.LBB0_652:
	lui	a0, 718871
	addi	a0, a0, -747
	sltu	a1, a0, a2
.LBB0_653:
.Ltmp585:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp586:
# %bb.654:
.Ltmp587:
	lui	a1, %hi(.L.str.2)
	addi	a1, a1, %lo(.L.str.2)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp588:
# %bb.655:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_657
# %bb.656:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_657:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_659
# %bb.658:
	call	_ZdlPv
.LBB0_659:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_661
# %bb.660:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_661:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_663
# %bb.662:
	call	_ZdlPv
.LBB0_663:
.Ltmp590:
	lui	a0, %hi(.L.str.34)
	addi	a1, a0, %lo(.L.str.34)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp591:
# %bb.664:
.Ltmp593:
	lui	a0, 646760
	addi	a2, a0, 1356
	addi	a0, sp, 392
	lui	a1, 890480
	call	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathENSt6chrono10time_pointINS_12__file_clockENS4_8durationIxSt5ratioILx1ELx1000000000EEEEEE
.Ltmp594:
# %bb.665:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_667
# %bb.666:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_667:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_669
# %bb.668:
	call	_ZdlPv
.LBB0_669:
.Ltmp596:
	lui	a0, %hi(.L.str.34)
	addi	a1, a0, %lo(.L.str.34)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp597:
# %bb.670:
.Ltmp599:
	addi	a0, sp, 392
	call	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathE
.Ltmp600:
# %bb.671:
	lui	a2, 890480
	xor	a0, a0, a2
	lui	a2, 646760
	addi	a2, a2, 1356
	xor	a1, a1, a2
	or	a0, a0, a1
	seqz	a1, a0
.Ltmp601:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp602:
# %bb.672:
.Ltmp604:
	mv	s0, a0
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp605:
# %bb.673:
.Ltmp607:
	lui	a0, %hi(.L.str.34)
	addi	a1, a0, %lo(.L.str.34)
	addi	a0, sp, 72
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp608:
# %bb.674:
.Ltmp610:
	addi	a0, sp, 104
	addi	a1, sp, 72
	li	a2, 4
	call	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE
	mv	a1, a0
.Ltmp611:
# %bb.675:
.Ltmp612:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp613:
# %bb.676:
.Ltmp615:
	mv	s0, a0
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	addi	a0, sp, 220
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp616:
# %bb.677:
.Ltmp618:
	lui	a0, %hi(.L.str.34)
	addi	a1, a0, %lo(.L.str.34)
	addi	a0, sp, 192
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp619:
# %bb.678:
.Ltmp621:
	addi	a0, sp, 220
	addi	a1, sp, 192
	li	a2, 4
	call	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE
	mv	a1, a0
.Ltmp622:
# %bb.679:
.Ltmp623:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp624:
# %bb.680:
.Ltmp625:
	lui	a1, %hi(.L.str.2)
	addi	a1, a1, %lo(.L.str.2)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp626:
# %bb.681:
	lw	a1, 216(sp)
	beqz	a1, .LBB0_683
# %bb.682:
	addi	a0, sp, 216
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_683:
	lw	a0, 192(sp)
	sw	zero, 216(sp)
	addi	a1, sp, 200
	beq	a0, a1, .LBB0_685
# %bb.684:
	call	_ZdlPv
.LBB0_685:
	lw	a1, 244(sp)
	beqz	a1, .LBB0_687
# %bb.686:
	addi	a0, sp, 244
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_687:
	lw	a0, 220(sp)
	sw	zero, 244(sp)
	beq	a0, s1, .LBB0_689
# %bb.688:
	call	_ZdlPv
.LBB0_689:
	lw	a1, 96(sp)
	beqz	a1, .LBB0_691
# %bb.690:
	addi	a0, sp, 96
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_691:
	lw	a0, 72(sp)
	sw	zero, 96(sp)
	addi	a1, sp, 80
	beq	a0, a1, .LBB0_693
# %bb.692:
	call	_ZdlPv
.LBB0_693:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_695
# %bb.694:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_695:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_697
# %bb.696:
	call	_ZdlPv
.LBB0_697:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_699
# %bb.698:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_699:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_701
# %bb.700:
	call	_ZdlPv
.LBB0_701:
.Ltmp628:
	lui	a0, %hi(.L.str.16)
	addi	a1, a0, %lo(.L.str.16)
	addi	a0, sp, 392
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp629:
# %bb.702:
.Ltmp631:
	addi	a0, sp, 168
	addi	a1, sp, 392
	call	_ZNSt10filesystem5spaceERKNS_7__cxx114pathE
.Ltmp632:
# %bb.703:
	lw	a1, 416(sp)
	beqz	a1, .LBB0_705
# %bb.704:
	addi	a0, sp, 416
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_705:
	lw	a0, 392(sp)
	sw	zero, 416(sp)
	beq	a0, s7, .LBB0_707
# %bb.706:
	call	_ZdlPv
.LBB0_707:
	lw	a0, 172(sp)
	lw	a1, 180(sp)
	bne	a0, a1, .LBB0_709
# %bb.708:
	lw	a0, 168(sp)
	lw	a1, 176(sp)
.LBB0_709:
	sltu	a0, a0, a1
	xori	a1, a0, 1
.Ltmp634:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp635:
# %bb.710:
	lw	a1, 180(sp)
	lw	a2, 188(sp)
	bne	a1, a2, .LBB0_712
# %bb.711:
	lw	a1, 176(sp)
	lw	a2, 184(sp)
.LBB0_712:
	sltu	a1, a1, a2
	xori	a1, a1, 1
.Ltmp636:
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp637:
# %bb.713:
	lw	a1, 188(sp)
	lw	a2, 184(sp)
	or	a1, a1, a2
	snez	a1, a1
.Ltmp638:
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp639:
# %bb.714:
	mv	s0, a0
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	addi	a1, sp, 392
	call	statvfs64
	mv	a1, a0
.Ltmp640:
	mv	a0, s0
	call	_ZNSolsEi
.Ltmp641:
# %bb.715:
	lw	a1, 404(sp)
	lw	a2, 396(sp)
	lw	a3, 400(sp)
	mul	a1, a1, a2
	mulhu	a4, a3, a2
	lw	a5, 172(sp)
	lw	s1, 168(sp)
	add	a1, a1, a4
	mul	a2, a3, a2
	xor	a1, a1, a5
	xor	a2, a2, s1
	or	a1, a1, a2
	seqz	a1, a1
.Ltmp642:
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp643:
# %bb.716:
	lw	a1, 460(sp)
.Ltmp644:
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp645:
# %bb.717:
.Ltmp646:
	lui	a1, %hi(.L.str.2)
	addi	a1, a1, %lo(.L.str.2)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp647:
# %bb.718:
	sw	zero, 156(sp)
	sw	zero, 160(sp)
	sw	zero, 164(sp)
.Ltmp649:
	lui	a0, %hi(.L.str.16)
	addi	a1, a0, %lo(.L.str.16)
	addi	a0, sp, 104
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp650:
# %bb.719:
.Ltmp652:
	addi	a0, sp, 220
	addi	a1, sp, 104
	li	a2, 0
	li	a3, 0
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorC2ERKNS0_4pathENS_17directory_optionsEPSt10error_code
.Ltmp653:
# %bb.720:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_722
# %bb.721:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_722:
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	beq	a0, s2, .LBB0_724
# %bb.723:
	call	_ZdlPv
.LBB0_724:
	addi	s3, sp, 96
	addi	s4, sp, 128
	addi	s5, sp, 96
	addi	s6, sp, 128
	lui	a0, %hi(.L.str.35)
	addi	s7, a0, %lo(.L.str.35)
	lui	a0, %hi(.L.str.45)
	addi	s8, a0, %lo(.L.str.45)
	li	s11, 16
	lui	s10, %hi(__libc_single_threaded)
	li	s2, 1
	j	.LBB0_728
.LBB0_725:                              #   in Loop: Header=BB0_728 Depth=1
	addi	s0, s0, 4
	amoadd.w.aqrl	zero, s2, (s0)
	lw	s0, 224(sp)
.LBB0_726:                              #   in Loop: Header=BB0_728 Depth=1
	sw	zero, 108(sp)
	sw	zero, 104(sp)
	addi	a0, sp, 104
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	addi	a0, sp, 140
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	beqz	s0, .LBB0_779
.LBB0_727:                              #   in Loop: Header=BB0_728 Depth=1
.Ltmp675:
	addi	a0, sp, 220
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorppEv
.Ltmp676:
.LBB0_728:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 220(sp)
	lw	s0, 224(sp)
	sw	a0, 148(sp)
	sw	s0, 152(sp)
	beqz	s0, .LBB0_732
# %bb.729:                              #   in Loop: Header=BB0_728 Depth=1
	lbu	a0, %lo(__libc_single_threaded)(s10)
	beqz	a0, .LBB0_731
# %bb.730:                              #   in Loop: Header=BB0_728 Depth=1
	lw	a0, 4(s0)
	addi	a0, a0, 1
	sw	a0, 4(s0)
	j	.LBB0_732
.LBB0_731:                              #   in Loop: Header=BB0_728 Depth=1
	addi	s0, s0, 4
	amoadd.w.aqrl	zero, s2, (s0)
	lw	s0, 224(sp)
.LBB0_732:                              #   in Loop: Header=BB0_728 Depth=1
	sw	zero, 108(sp)
	sw	zero, 104(sp)
	addi	a0, sp, 104
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	addi	a0, sp, 148
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	beqz	s0, .LBB0_779
# %bb.733:                              #   in Loop: Header=BB0_728 Depth=1
	addi	a0, sp, 220
	call	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
	mv	a1, a0
.Ltmp655:
	addi	a0, sp, 104
	call	_ZNKSt10filesystem7__cxx114path8filenameEv
.Ltmp656:
# %bb.734:                              #   in Loop: Header=BB0_728 Depth=1
.Ltmp658:
	addi	a0, sp, 72
	li	a2, 2
	mv	a1, s7
	call	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp659:
# %bb.735:                              #   in Loop: Header=BB0_728 Depth=1
	addi	a0, sp, 104
	addi	a1, sp, 72
	call	_ZNKSt10filesystem7__cxx114path7compareERKS1_
	lw	a1, 96(sp)
	mv	s1, a0
	beqz	a1, .LBB0_737
# %bb.736:                              #   in Loop: Header=BB0_728 Depth=1
	mv	a0, s3
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_737:                              #   in Loop: Header=BB0_728 Depth=1
	lw	a0, 72(sp)
	sw	zero, 96(sp)
	addi	a1, sp, 80
	beq	a0, a1, .LBB0_739
# %bb.738:                              #   in Loop: Header=BB0_728 Depth=1
	call	_ZdlPv
.LBB0_739:                              #   in Loop: Header=BB0_728 Depth=1
	lw	a1, 128(sp)
	beqz	a1, .LBB0_741
# %bb.740:                              #   in Loop: Header=BB0_728 Depth=1
	mv	a0, s4
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_741:                              #   in Loop: Header=BB0_728 Depth=1
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	addi	a1, sp, 112
	beq	a0, a1, .LBB0_743
# %bb.742:                              #   in Loop: Header=BB0_728 Depth=1
	call	_ZdlPv
.LBB0_743:                              #   in Loop: Header=BB0_728 Depth=1
	bnez	s1, .LBB0_745
# %bb.744:                              #   in Loop: Header=BB0_728 Depth=1
	addi	a0, sp, 220
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iterator25disable_recursion_pendingEv
.LBB0_745:                              #   in Loop: Header=BB0_728 Depth=1
	addi	a0, sp, 220
	call	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
	mv	a1, a0
.Ltmp661:
	addi	a0, sp, 104
	call	_ZNKSt10filesystem7__cxx114path8filenameEv
.Ltmp662:
# %bb.746:                              #   in Loop: Header=BB0_728 Depth=1
.Ltmp664:
	addi	a0, sp, 72
	li	a2, 2
	mv	a1, s8
	call	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp665:
# %bb.747:                              #   in Loop: Header=BB0_728 Depth=1
	addi	a0, sp, 104
	addi	a1, sp, 72
	call	_ZNKSt10filesystem7__cxx114path7compareERKS1_
	lw	a1, 96(sp)
	mv	s1, a0
	beqz	a1, .LBB0_749
# %bb.748:                              #   in Loop: Header=BB0_728 Depth=1
	mv	a0, s5
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_749:                              #   in Loop: Header=BB0_728 Depth=1
	lw	a0, 72(sp)
	sw	zero, 96(sp)
	addi	a1, sp, 80
	beq	a0, a1, .LBB0_751
# %bb.750:                              #   in Loop: Header=BB0_728 Depth=1
	call	_ZdlPv
.LBB0_751:                              #   in Loop: Header=BB0_728 Depth=1
	lw	a1, 128(sp)
	beqz	a1, .LBB0_753
# %bb.752:                              #   in Loop: Header=BB0_728 Depth=1
	mv	a0, s6
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_753:                              #   in Loop: Header=BB0_728 Depth=1
	lw	a0, 104(sp)
	sw	zero, 128(sp)
	addi	a1, sp, 112
	beq	a0, a1, .LBB0_755
# %bb.754:                              #   in Loop: Header=BB0_728 Depth=1
	call	_ZdlPv
.LBB0_755:                              #   in Loop: Header=BB0_728 Depth=1
	bnez	s1, .LBB0_727
# %bb.756:                              #   in Loop: Header=BB0_728 Depth=1
	addi	a0, sp, 220
	call	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
	lw	s0, 0(a0)
	lw	s1, 4(a0)
	addi	a0, sp, 112
	sw	a0, 104(sp)
	bnez	s0, .LBB0_758
# %bb.757:                              #   in Loop: Header=BB0_728 Depth=1
	bnez	s1, .LBB0_895
.LBB0_758:                              #   in Loop: Header=BB0_728 Depth=1
	addi	s9, sp, 112
	bltu	s1, s11, .LBB0_763
# %bb.759:                              #   in Loop: Header=BB0_728 Depth=1
	bltz	s1, .LBB0_897
# %bb.760:                              #   in Loop: Header=BB0_728 Depth=1
	addi	a0, s1, 1
	bltz	a0, .LBB0_893
# %bb.761:                              #   in Loop: Header=BB0_728 Depth=1
.Ltmp667:
	call	_Znwj
.Ltmp668:
# %bb.762:                              #   in Loop: Header=BB0_728 Depth=1
	mv	s9, a0
	sw	a0, 104(sp)
	sw	s1, 112(sp)
.LBB0_763:                              #   in Loop: Header=BB0_728 Depth=1
	beqz	s1, .LBB0_767
# %bb.764:                              #   in Loop: Header=BB0_728 Depth=1
	bne	s1, s2, .LBB0_766
# %bb.765:                              #   in Loop: Header=BB0_728 Depth=1
	lbu	a0, 0(s0)
	sb	a0, 0(s9)
	j	.LBB0_767
.LBB0_766:                              #   in Loop: Header=BB0_728 Depth=1
	mv	a0, s9
	mv	a1, s0
	mv	a2, s1
	call	memcpy
.LBB0_767:                              #   in Loop: Header=BB0_728 Depth=1
	lw	s0, 160(sp)
	lw	a0, 164(sp)
	sw	s1, 108(sp)
	add	s1, s1, s9
	sb	zero, 0(s1)
	beq	s0, a0, .LBB0_770
# %bb.768:                              #   in Loop: Header=BB0_728 Depth=1
	addi	a0, s0, 8
	sw	a0, 0(s0)
	lw	a1, 104(sp)
	addi	s9, sp, 112
	beq	a1, s9, .LBB0_773
# %bb.769:                              #   in Loop: Header=BB0_728 Depth=1
	sw	a1, 0(s0)
	lw	a0, 112(sp)
	lw	s1, 108(sp)
	sw	a0, 8(s0)
	j	.LBB0_774
.LBB0_770:                              #   in Loop: Header=BB0_728 Depth=1
.Ltmp670:
	addi	a0, sp, 156
	addi	a2, sp, 104
	mv	a1, s0
	call	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.Ltmp671:
# %bb.771:                              #   in Loop: Header=BB0_728 Depth=1
	lw	a0, 104(sp)
	addi	a1, sp, 112
	beq	a0, a1, .LBB0_775
# %bb.772:                              #   in Loop: Header=BB0_728 Depth=1
	call	_ZdlPv
	j	.LBB0_775
.LBB0_773:                              #   in Loop: Header=BB0_728 Depth=1
	lw	s1, 108(sp)
	addi	a2, s1, 1
	mv	a1, s9
	call	memcpy
.LBB0_774:                              #   in Loop: Header=BB0_728 Depth=1
	sw	s1, 4(s0)
	sw	s9, 104(sp)
	sw	zero, 108(sp)
	addi	s0, s0, 24
	sw	s0, 160(sp)
.LBB0_775:                              #   in Loop: Header=BB0_728 Depth=1
.Ltmp673:
	addi	a0, sp, 220
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iterator3popEv
.Ltmp674:
# %bb.776:                              #   in Loop: Header=BB0_728 Depth=1
	lw	a0, 220(sp)
	lw	s0, 224(sp)
	sw	a0, 140(sp)
	sw	s0, 144(sp)
	beqz	s0, .LBB0_726
# %bb.777:                              #   in Loop: Header=BB0_728 Depth=1
	lbu	a0, %lo(__libc_single_threaded)(s10)
	beqz	a0, .LBB0_725
# %bb.778:                              #   in Loop: Header=BB0_728 Depth=1
	lw	a0, 4(s0)
	addi	a0, a0, 1
	sw	a0, 4(s0)
	j	.LBB0_726
.LBB0_779:
	addi	a0, sp, 220
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	lw	a0, 160(sp)
	lw	a1, 156(sp)
	sub	a0, a0, a1
	srai	a0, a0, 3
	lui	a1, 699051
	addi	a1, a1, -1365
	mul	a1, a0, a1
.Ltmp685:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp686:
# %bb.780:
.Ltmp687:
	lui	a1, %hi(.L.str.2)
	addi	a1, a1, %lo(.L.str.2)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp688:
# %bb.781:
.Ltmp690:
	lui	a0, %hi(.L.str.6)
	addi	a1, a0, %lo(.L.str.6)
	addi	a0, sp, 72
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp691:
	addi	s1, sp, 228
# %bb.782:
.Ltmp693:
	addi	a0, sp, 104
	addi	a1, sp, 72
	call	_ZNSt10filesystem7__cxx114pathC2ERKS1_
.Ltmp694:
# %bb.783:
	sb	zero, 132(sp)
.Ltmp696:
	addi	a0, sp, 104
	call	_ZNSt10filesystem14symlink_statusERKNS_7__cxx114pathE
.Ltmp697:
# %bb.784:
	lw	a1, 96(sp)
	sb	a0, 132(sp)
	beqz	a1, .LBB0_786
# %bb.785:
	addi	a0, sp, 96
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_786:
	lw	a0, 72(sp)
	sw	zero, 96(sp)
	addi	a1, sp, 80
	beq	a0, a1, .LBB0_788
# %bb.787:
	call	_ZdlPv
.LBB0_788:
.Ltmp699:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	addi	a1, sp, 104
	call	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp700:
# %bb.789:
	mv	s0, a0
	lbu	a0, 132(sp)
	li	a1, 3
	beq	a0, a1, .LBB0_791
# %bb.790:
	bnez	a0, .LBB0_792
.LBB0_791:
.Ltmp701:
	addi	a0, sp, 104
	call	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp702:
.LBB0_792:
	addi	a0, a0, -1
	andi	a0, a0, 255
	sltiu	a1, a0, 254
.Ltmp703:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp704:
# %bb.793:
	mv	s0, a0
	lbu	a0, 132(sp)
	li	a1, 3
	beq	a0, a1, .LBB0_795
# %bb.794:
	bnez	a0, .LBB0_796
.LBB0_795:
.Ltmp705:
	addi	a0, sp, 104
	call	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp706:
.LBB0_796:
	andi	a0, a0, 255
	addi	a0, a0, -1
	seqz	a1, a0
.Ltmp707:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp708:
# %bb.797:
.Ltmp709:
	mv	s0, a0
	addi	a0, sp, 104
	call	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathE
.Ltmp710:
# %bb.798:
.Ltmp711:
	mv	a2, a0
	mv	a3, a1
	mv	a0, s0
	mv	a1, a2
	mv	a2, a3
	call	_ZNSo9_M_insertIyEERSoT_
.Ltmp712:
# %bb.799:
.Ltmp713:
	mv	s0, a0
	lui	a0, %hi(.L.str.46)
	addi	a1, a0, %lo(.L.str.46)
	addi	a0, sp, 220
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp714:
# %bb.800:
.Ltmp716:
	addi	a0, sp, 72
	addi	a1, sp, 220
	call	_ZNSt10filesystem7__cxx114pathC2ERKS1_
.Ltmp717:
# %bb.801:
	sb	zero, 100(sp)
.Ltmp719:
	addi	a0, sp, 72
	call	_ZNSt10filesystem14symlink_statusERKNS_7__cxx114pathE
.Ltmp720:
# %bb.802:
	sb	a0, 100(sp)
	addi	a0, sp, 104
	addi	a1, sp, 72
	call	_ZNKSt10filesystem7__cxx114path7compareERKS1_
	srli	a1, a0, 31
.Ltmp722:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp723:
# %bb.803:
.Ltmp724:
	lui	a1, %hi(.L.str.2)
	addi	a1, a1, %lo(.L.str.2)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp725:
# %bb.804:
	lw	a1, 96(sp)
	beqz	a1, .LBB0_806
# %bb.805:
	addi	a0, sp, 96
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_806:
	lw	a0, 72(sp)
	sw	zero, 96(sp)
	addi	a1, sp, 80
	beq	a0, a1, .LBB0_808
# %bb.807:
	call	_ZdlPv
.LBB0_808:
	lw	a1, 244(sp)
	beqz	a1, .LBB0_810
# %bb.809:
	addi	a0, sp, 244
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_810:
	lw	a0, 220(sp)
	sw	zero, 244(sp)
	beq	a0, s1, .LBB0_812
# %bb.811:
	call	_ZdlPv
.LBB0_812:
.Ltmp727:
	lui	a0, %hi(.L.str.36)
	addi	a1, a0, %lo(.L.str.36)
	addi	a0, sp, 72
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp728:
# %bb.813:
.Ltmp730:
	addi	a0, sp, 72
	call	_ZNSt10filesystem10remove_allERKNS_7__cxx114pathE
.Ltmp731:
# %bb.814:
.Ltmp732:
	mv	a2, a0
	mv	a3, a1
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	mv	a1, a2
	mv	a2, a3
	call	_ZNSo9_M_insertIyEERSoT_
.Ltmp733:
# %bb.815:
.Ltmp734:
	mv	s0, a0
	lui	a0, %hi(.L.str.47)
	addi	a1, a0, %lo(.L.str.47)
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp735:
# %bb.816:
.Ltmp737:
	lui	a0, %hi(.L.str.23)
	addi	a1, a0, %lo(.L.str.23)
	addi	a0, sp, 220
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp738:
# %bb.817:
.Ltmp740:
	addi	a0, sp, 220
	call	_ZNSt10filesystem10remove_allERKNS_7__cxx114pathE
.Ltmp741:
# %bb.818:
.Ltmp742:
	mv	a2, a0
	mv	a3, a1
	mv	a0, s0
	mv	a1, a2
	mv	a2, a3
	call	_ZNSo9_M_insertIyEERSoT_
.Ltmp743:
# %bb.819:
.Ltmp744:
	mv	s0, a0
	lui	a0, %hi(.L.str.47)
	addi	a1, a0, %lo(.L.str.47)
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp745:
# %bb.820:
.Ltmp747:
	lui	a0, %hi(.L.str.36)
	addi	a1, a0, %lo(.L.str.36)
	addi	a0, sp, 192
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp748:
# %bb.821:
.Ltmp750:
	addi	a0, sp, 192
	call	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp751:
# %bb.822:
	andi	a0, a0, 255
	snez	a1, a0
	addi	a0, a0, -255
	snez	a0, a0
	and	a1, a1, a0
.Ltmp752:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp753:
# %bb.823:
.Ltmp754:
	lui	a1, %hi(.L.str.2)
	addi	a1, a1, %lo(.L.str.2)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp755:
# %bb.824:
	lw	a1, 216(sp)
	beqz	a1, .LBB0_826
# %bb.825:
	addi	a0, sp, 216
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_826:
	lw	a0, 192(sp)
	sw	zero, 216(sp)
	addi	a1, sp, 200
	beq	a0, a1, .LBB0_828
# %bb.827:
	call	_ZdlPv
.LBB0_828:
	lw	a1, 244(sp)
	beqz	a1, .LBB0_830
# %bb.829:
	addi	a0, sp, 244
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_830:
	lw	a0, 220(sp)
	sw	zero, 244(sp)
	beq	a0, s1, .LBB0_832
# %bb.831:
	call	_ZdlPv
.LBB0_832:
	lw	a1, 96(sp)
	beqz	a1, .LBB0_834
# %bb.833:
	addi	a0, sp, 96
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_834:
	lw	a0, 72(sp)
	sw	zero, 96(sp)
	addi	a1, sp, 80
	beq	a0, a1, .LBB0_836
# %bb.835:
	call	_ZdlPv
.LBB0_836:
.Ltmp757:
	lui	a0, %hi(.L.str.48)
	addi	a1, a0, %lo(.L.str.48)
	addi	a0, sp, 72
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp758:
# %bb.837:
.Ltmp760:
	addi	a0, sp, 72
	call	_ZNSt10filesystem12current_pathERKNS_7__cxx114pathE
.Ltmp761:
# %bb.838:
	lw	a1, 96(sp)
	beqz	a1, .LBB0_840
# %bb.839:
	addi	a0, sp, 96
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_840:
	lw	a0, 72(sp)
	sw	zero, 96(sp)
	addi	a1, sp, 80
	beq	a0, a1, .LBB0_842
# %bb.841:
	call	_ZdlPv
.LBB0_842:
.Ltmp763:
	addi	a0, sp, 364
	call	_ZNSt10filesystem10remove_allERKNS_7__cxx114pathE
.Ltmp764:
# %bb.843:
	snez	a1, a1
	sltiu	a0, a0, 11
	xori	a0, a0, 1
	or	a1, a1, a0
.Ltmp765:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp766:
# %bb.844:
.Ltmp767:
	mv	s0, a0
	addi	a0, sp, 364
	call	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp768:
# %bb.845:
	andi	a0, a0, 255
	snez	a1, a0
	addi	a0, a0, -255
	snez	a0, a0
	and	a1, a1, a0
.Ltmp769:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp770:
# %bb.846:
.Ltmp771:
	lui	a1, %hi(.L.str.2)
	addi	a1, a1, %lo(.L.str.2)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp772:
# %bb.847:
.Ltmp774:
	lui	a0, %hi(.L.str.49)
	addi	a1, a0, %lo(.L.str.49)
	addi	a0, sp, 220
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
.Ltmp775:
# %bb.848:
.Ltmp777:
	addi	a0, sp, 72
	addi	a1, sp, 220
	call	_ZNKSt10filesystem7__cxx114path16lexically_normalEv
.Ltmp778:
# %bb.849:
.Ltmp780:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	addi	a1, sp, 72
	call	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp781:
# %bb.850:
.Ltmp783:
	mv	s0, a0
	lui	a0, %hi(.L.str.50)
	addi	a1, a0, %lo(.L.str.50)
	addi	a0, sp, 44
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp784:
# %bb.851:
.Ltmp786:
	lui	a0, %hi(.L.str.51)
	addi	a1, a0, %lo(.L.str.51)
	addi	a0, sp, 16
	li	a2, 2
	call	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp787:
# %bb.852:
.Ltmp789:
	addi	a0, sp, 192
	addi	a1, sp, 44
	addi	a2, sp, 16
	call	_ZNKSt10filesystem7__cxx114path18lexically_relativeERKS1_
.Ltmp790:
# %bb.853:
.Ltmp792:
	addi	a1, sp, 192
	mv	a0, s0
	call	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp793:
# %bb.854:
.Ltmp794:
	lui	a1, %hi(.L.str.2)
	addi	a1, a1, %lo(.L.str.2)
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp795:
# %bb.855:
	lw	a1, 216(sp)
	beqz	a1, .LBB0_857
# %bb.856:
	addi	a0, sp, 216
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_857:
	lw	a0, 192(sp)
	sw	zero, 216(sp)
	addi	a1, sp, 200
	beq	a0, a1, .LBB0_859
# %bb.858:
	call	_ZdlPv
.LBB0_859:
	lw	a1, 40(sp)
	beqz	a1, .LBB0_861
# %bb.860:
	addi	a0, sp, 40
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_861:
	lw	a0, 16(sp)
	addi	a1, sp, 24
	sw	zero, 40(sp)
	beq	a0, a1, .LBB0_863
# %bb.862:
	call	_ZdlPv
.LBB0_863:
	lw	a1, 68(sp)
	beqz	a1, .LBB0_865
# %bb.864:
	addi	a0, sp, 68
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_865:
	lw	a0, 44(sp)
	sw	zero, 68(sp)
	addi	a1, sp, 52
	beq	a0, a1, .LBB0_867
# %bb.866:
	call	_ZdlPv
.LBB0_867:
	lw	a1, 96(sp)
	beqz	a1, .LBB0_869
# %bb.868:
	addi	a0, sp, 96
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_869:
	lw	a0, 72(sp)
	sw	zero, 96(sp)
	addi	a1, sp, 80
	beq	a0, a1, .LBB0_871
# %bb.870:
	call	_ZdlPv
.LBB0_871:
	lw	a1, 244(sp)
	beqz	a1, .LBB0_873
# %bb.872:
	addi	a0, sp, 244
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_873:
	lw	a0, 220(sp)
	sw	zero, 244(sp)
	beq	a0, s1, .LBB0_875
# %bb.874:
	call	_ZdlPv
.LBB0_875:
	lw	a1, 128(sp)
	beqz	a1, .LBB0_877
# %bb.876:
	addi	a0, sp, 128
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_877:
	lw	a0, 104(sp)
	addi	a1, sp, 112
	sw	zero, 128(sp)
	beq	a0, a1, .LBB0_879
# %bb.878:
	call	_ZdlPv
.LBB0_879:
	lw	a0, 156(sp)
	lw	s0, 160(sp)
	bne	a0, s0, .LBB0_888
# %bb.880:
	beqz	a0, .LBB0_882
.LBB0_881:
	call	_ZdlPv
.LBB0_882:
	lw	a1, 388(sp)
	beqz	a1, .LBB0_884
# %bb.883:
	addi	a0, sp, 388
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_884:
	lw	a0, 364(sp)
	addi	a1, sp, 372
	sw	zero, 388(sp)
	beq	a0, a1, .LBB0_886
# %bb.885:
	call	_ZdlPv
.LBB0_886:
	li	a0, 0
	lw	ra, 924(sp)                     # 4-byte Folded Reload
	lw	s0, 920(sp)                     # 4-byte Folded Reload
	lw	s1, 916(sp)                     # 4-byte Folded Reload
	lw	s2, 912(sp)                     # 4-byte Folded Reload
	lw	s3, 908(sp)                     # 4-byte Folded Reload
	lw	s4, 904(sp)                     # 4-byte Folded Reload
	lw	s5, 900(sp)                     # 4-byte Folded Reload
	lw	s6, 896(sp)                     # 4-byte Folded Reload
	lw	s7, 892(sp)                     # 4-byte Folded Reload
	lw	s8, 888(sp)                     # 4-byte Folded Reload
	lw	s9, 884(sp)                     # 4-byte Folded Reload
	lw	s10, 880(sp)                    # 4-byte Folded Reload
	lw	s11, 876(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 928
	ret
.LBB0_887:                              #   in Loop: Header=BB0_888 Depth=1
	addi	a0, s1, 16
	beq	a0, s0, .LBB0_890
.LBB0_888:                              # =>This Inner Loop Header: Depth=1
	lw	a1, 0(a0)
	addi	s1, a0, 8
	beq	a1, s1, .LBB0_887
# %bb.889:                              #   in Loop: Header=BB0_888 Depth=1
	mv	a0, a1
	call	_ZdlPv
	j	.LBB0_887
.LBB0_890:
	lw	a0, 156(sp)
	bnez	a0, .LBB0_881
	j	.LBB0_882
.LBB0_891:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB0_1196
	j	.LBB0_359
.LBB0_1196:
	j	.LBB0_360
.LBB0_892:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB0_1197
	j	.LBB0_418
.LBB0_1197:
	j	.LBB0_419
.LBB0_893:
.Ltmp678:
	call	_ZSt17__throw_bad_allocv
.Ltmp679:
# %bb.894:
.LBB0_895:
.Ltmp682:
	lui	a0, %hi(.L.str.53)
	addi	a0, a0, %lo(.L.str.53)
	call	_ZSt19__throw_logic_errorPKc
.Ltmp683:
# %bb.896:
.LBB0_897:
.Ltmp680:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.Ltmp681:
# %bb.898:
.LBB0_899:
.Ltmp334:
	mv	s0, a0
	addi	a0, sp, 248
	j	.LBB0_1164
.LBB0_900:
.Ltmp325:
	mv	s0, a0
	addi	a0, sp, 276
	call	_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev
	j	.LBB0_1165
.LBB0_901:
.Ltmp300:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_902:
.Ltmp286:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_903:
.Ltmp280:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_904:
.Ltmp791:
	mv	s0, a0
	j	.LBB0_1118
.LBB0_905:
.Ltmp788:
	mv	s0, a0
	j	.LBB0_1119
.LBB0_906:
.Ltmp785:
	mv	s0, a0
	j	.LBB0_1120
.LBB0_907:
.Ltmp782:
	mv	s0, a0
	j	.LBB0_1120
.LBB0_908:
.Ltmp779:
	mv	s0, a0
	j	.LBB0_1122
.LBB0_909:
.Ltmp776:
	j	.LBB0_1182
.LBB0_910:
.Ltmp762:
	j	.LBB0_1152
.LBB0_911:
.Ltmp759:
	j	.LBB0_1182
.LBB0_912:
.Ltmp749:
	j	.LBB0_1149
.LBB0_913:
.Ltmp739:
	j	.LBB0_1152
.LBB0_914:
.Ltmp729:
	j	.LBB0_1182
.LBB0_915:
.Ltmp721:
	mv	s0, a0
	j	.LBB0_1120
.LBB0_916:
.Ltmp718:
	mv	s0, a0
	j	.LBB0_1122
.LBB0_917:
.Ltmp715:
	j	.LBB0_1182
.LBB0_918:
.Ltmp698:
	mv	s0, a0
	addi	a0, sp, 104
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_920
.LBB0_919:
.Ltmp695:
	mv	s0, a0
.LBB0_920:
	addi	a0, sp, 72
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1193
.LBB0_921:
.Ltmp692:
	mv	s0, a0
	j	.LBB0_1193
.LBB0_922:
.Ltmp654:
	mv	s0, a0
	addi	a0, sp, 104
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1193
.LBB0_923:
.Ltmp651:
	mv	s0, a0
	j	.LBB0_1193
.LBB0_924:
.Ltmp633:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_925:
.Ltmp630:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_926:
.Ltmp620:
	j	.LBB0_1133
.LBB0_927:
.Ltmp617:
	mv	s0, a0
	j	.LBB0_1160
.LBB0_928:
.Ltmp609:
	j	.LBB0_1162
.LBB0_929:
.Ltmp606:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_930:
.Ltmp598:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_931:
.Ltmp595:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_932:
.Ltmp592:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_933:
.Ltmp579:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_934:
.Ltmp571:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_935:
.Ltmp568:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_936:
.Ltmp565:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_937:
.Ltmp562:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_938:
.Ltmp559:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_939:
.Ltmp556:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_940:
.Ltmp553:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_941:
.Ltmp550:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_942:
.Ltmp547:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_943:
.Ltmp544:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_944:
.Ltmp541:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_945:
.Ltmp538:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_946:
.Ltmp535:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_947:
.Ltmp532:
	mv	s0, a0
	addi	a0, sp, 72
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_949
.LBB0_948:
.Ltmp529:
	mv	s0, a0
.LBB0_949:
	lw	a0, 192(sp)
	addi	a1, sp, 200
	beq	a0, a1, .LBB0_952
# %bb.950:
	call	_ZdlPv
	j	.LBB0_952
.LBB0_951:
.Ltmp526:
	mv	s0, a0
.LBB0_952:
	addi	a0, sp, 104
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_954
.LBB0_953:
.Ltmp523:
	mv	s0, a0
.LBB0_954:
	lw	a0, 220(sp)
	addi	a1, sp, 228
	beq	a0, a1, .LBB0_1165
# %bb.955:
	call	_ZdlPv
	j	.LBB0_1165
.LBB0_956:
.Ltmp520:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_957:
.Ltmp517:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_958:
.Ltmp514:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_959:
.Ltmp511:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_960:
.Ltmp508:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_961:
.Ltmp505:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_962:
.Ltmp502:
	j	.LBB0_1162
.LBB0_963:
.Ltmp499:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_964:
.Ltmp496:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_965:
.Ltmp493:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_966:
.Ltmp490:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_967:
.Ltmp487:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_968:
.Ltmp484:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_969:
.Ltmp481:
	j	.LBB0_1162
.LBB0_970:
.Ltmp478:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_971:
.Ltmp475:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_972:
.Ltmp472:
	j	.LBB0_1162
.LBB0_973:
.Ltmp469:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_974:
.Ltmp466:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_975:
.Ltmp463:
	j	.LBB0_1162
.LBB0_976:
.Ltmp460:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_977:
.Ltmp457:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_978:
.Ltmp454:
	j	.LBB0_1162
.LBB0_979:
.Ltmp451:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_980:
.Ltmp448:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_981:
.Ltmp440:
	mv	s0, a0
	j	.LBB0_1160
.LBB0_982:
.Ltmp437:
	j	.LBB0_1162
.LBB0_983:
.Ltmp429:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_984:
.Ltmp426:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_985:
.Ltmp423:
	lw	a1, 44(sp)
	addi	a2, sp, 52
	mv	s0, a0
	beq	a1, a2, .LBB0_1157
# %bb.986:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB0_1157
.LBB0_987:
.Ltmp420:
	j	.LBB0_1156
.LBB0_988:
.Ltmp417:
	j	.LBB0_1133
.LBB0_989:
.Ltmp409:
	mv	s0, a0
	j	.LBB0_1160
.LBB0_990:
.Ltmp406:
	j	.LBB0_1162
.LBB0_991:
.Ltmp389:
	mv	s1, a1
	mv	s0, a0
	addi	a0, sp, 392
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_996
.LBB0_992:
.Ltmp354:
	mv	s3, a1
	mv	s0, a0
	addi	a0, sp, 392
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1001
.LBB0_993:
.Ltmp343:
	mv	s1, a1
	mv	s0, a0
	addi	a0, sp, 392
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1003
.LBB0_994:
.Ltmp398:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_995:
.Ltmp386:
	mv	s1, a1
	mv	s0, a0
.LBB0_996:
	addi	a0, sp, 848
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1006
.LBB0_997:
.Ltmp378:
	mv	s1, a1
	mv	s0, a0
	addi	a0, sp, 792
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1009
.LBB0_998:
.Ltmp370:
	mv	s3, a1
	mv	s0, a0
	addi	a0, sp, 756
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1012
.LBB0_999:
.Ltmp362:
	mv	s3, a1
	mv	s0, a0
	addi	a0, sp, 728
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1015
.LBB0_1000:
.Ltmp351:
	mv	s3, a1
	mv	s0, a0
.LBB0_1001:
	addi	a0, sp, 700
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1018
.LBB0_1002:
.Ltmp340:
	mv	s1, a1
	mv	s0, a0
.LBB0_1003:
	addi	a0, sp, 672
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1021
.LBB0_1004:
.Ltmp395:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1005:
.Ltmp383:
	mv	s1, a1
	mv	s0, a0
.LBB0_1006:
	li	a0, 1
	bne	s1, a0, .LBB0_1194
# %bb.1007:
	mv	a0, s0
	call	__cxa_begin_catch
	mv	s0, a0
	lw	a0, 0(a0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	mv	s3, a0
	mv	a0, s0
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev
	lw	s1, 0(a0)
	mv	a0, s0
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev
	lw	a3, 0(a0)
	lw	a4, 8(s0)
	lui	a0, %hi(.L.str.65)
	addi	a0, a0, %lo(.L.str.65)
	mv	a1, s3
	mv	a2, s1
	call	printf
.Ltmp390:
	call	__cxa_end_catch
.Ltmp391:
	addi	s2, sp, 112
	j	.LBB0_447
.LBB0_1008:
.Ltmp375:
	mv	s1, a1
	mv	s0, a0
.LBB0_1009:
	li	a0, 1
	bne	s1, a0, .LBB0_1194
# %bb.1010:
	mv	a0, s0
	call	__cxa_begin_catch
	mv	s0, a0
	lw	a0, 0(a0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	mv	s3, a0
	mv	a0, s0
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev
	lw	s1, 0(a0)
	mv	a0, s0
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev
	lw	a3, 0(a0)
	lw	a4, 8(s0)
	lui	a0, %hi(.L.str.65)
	addi	a0, a0, %lo(.L.str.65)
	mv	a1, s3
	mv	a2, s1
	call	printf
.Ltmp379:
	call	__cxa_end_catch
.Ltmp380:
	addi	s2, sp, 112
	j	.LBB0_435
.LBB0_1011:
.Ltmp367:
	mv	s3, a1
	mv	s0, a0
.LBB0_1012:
	li	a0, 1
	bne	s3, a0, .LBB0_1194
# %bb.1013:
	mv	a0, s0
	call	__cxa_begin_catch
	mv	s0, a0
	lw	a0, 0(a0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	mv	s3, a0
	mv	a0, s0
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev
	lw	s4, 0(a0)
	mv	a0, s0
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev
	lw	a3, 0(a0)
	lw	a4, 8(s0)
	lui	a0, %hi(.L.str.65)
	addi	a0, a0, %lo(.L.str.65)
	mv	a1, s3
	mv	a2, s4
	call	printf
.Ltmp371:
	call	__cxa_end_catch
.Ltmp372:
	addi	s2, sp, 112
	j	.LBB0_424
.LBB0_1014:
.Ltmp359:
	mv	s3, a1
	mv	s0, a0
.LBB0_1015:
	li	a0, 1
	bne	s3, a0, .LBB0_1194
# %bb.1016:
	mv	a0, s0
	call	__cxa_begin_catch
	mv	s0, a0
	lw	a0, 0(a0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	mv	s3, a0
	mv	a0, s0
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev
	lw	s4, 0(a0)
	mv	a0, s0
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev
	lw	a3, 0(a0)
	lw	a4, 8(s0)
	lui	a0, %hi(.L.str.65)
	addi	a0, a0, %lo(.L.str.65)
	mv	a1, s3
	mv	a2, s4
	call	printf
.Ltmp363:
	call	__cxa_end_catch
.Ltmp364:
	addi	s2, sp, 112
	j	.LBB0_409
.LBB0_1017:
.Ltmp348:
	mv	s3, a1
	mv	s0, a0
.LBB0_1018:
	li	a0, 1
	bne	s3, a0, .LBB0_1194
# %bb.1019:
	mv	a0, s0
	call	__cxa_begin_catch
	mv	s0, a0
	lw	a0, 0(a0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	mv	s3, a0
	mv	a0, s0
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev
	lw	s4, 0(a0)
	mv	a0, s0
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev
	lw	a3, 0(a0)
	lw	a4, 8(s0)
	lui	a0, %hi(.L.str.65)
	addi	a0, a0, %lo(.L.str.65)
	mv	a1, s3
	mv	a2, s4
	call	printf
.Ltmp355:
	call	__cxa_end_catch
.Ltmp356:
	addi	s2, sp, 112
	j	.LBB0_402
.LBB0_1020:
.Ltmp337:
	mv	s1, a1
	mv	s0, a0
.LBB0_1021:
	li	a0, 1
	bne	s1, a0, .LBB0_1194
# %bb.1022:
	mv	a0, s0
	call	__cxa_begin_catch
	mv	s0, a0
	lw	a0, 0(a0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	mv	s1, a0
	mv	a0, s0
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev
	lw	s4, 0(a0)
	mv	a0, s0
	call	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev
	lw	a3, 0(a0)
	lw	a4, 8(s0)
	lui	a0, %hi(.L.str.65)
	addi	a0, a0, %lo(.L.str.65)
	mv	a1, s1
	mv	a2, s4
	call	printf
.Ltmp344:
	call	__cxa_end_catch
.Ltmp345:
	addi	s2, sp, 112
	j	.LBB0_390
.LBB0_1023:
.Ltmp331:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_1024:
.Ltmp328:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1025:
.Ltmp322:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_1026:
.Ltmp319:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1027:
.Ltmp309:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_1028:
.Ltmp306:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_1029:
.Ltmp303:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1030:
.Ltmp297:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1031:
.Ltmp289:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1032:
.Ltmp283:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1033:
.Ltmp277:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1034:
.Ltmp269:
	mv	s0, a0
	j	.LBB0_1136
.LBB0_1035:
.Ltmp266:
	mv	s0, a0
	j	.LBB0_1137
.LBB0_1036:
.Ltmp263:
	mv	s0, a0
	j	.LBB0_1138
.LBB0_1037:
.Ltmp260:
	mv	s0, a0
	j	.LBB0_1138
.LBB0_1038:
.Ltmp257:
	mv	s0, a0
	j	.LBB0_1139
.LBB0_1039:
.Ltmp254:
	mv	s0, a0
	j	.LBB0_1140
.LBB0_1040:
.Ltmp251:
	mv	s0, a0
	j	.LBB0_1141
.LBB0_1041:
.Ltmp248:
	mv	s0, a0
	j	.LBB0_1141
.LBB0_1042:
.Ltmp245:
	mv	s0, a0
	j	.LBB0_1142
.LBB0_1043:
.Ltmp242:
	j	.LBB0_1173
.LBB0_1044:
.Ltmp239:
	j	.LBB0_1173
.LBB0_1045:
.Ltmp236:
	mv	s0, a0
	j	.LBB0_1175
.LBB0_1046:
.Ltmp233:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1047:
.Ltmp223:
	mv	s0, a0
	j	.LBB0_1167
.LBB0_1048:
.Ltmp220:
	mv	s0, a0
	j	.LBB0_1168
.LBB0_1049:
.Ltmp212:
	mv	s0, a0
	j	.LBB0_1169
.LBB0_1050:
.Ltmp209:
	mv	s0, a0
	j	.LBB0_1170
.LBB0_1051:
.Ltmp201:
	mv	s0, a0
	j	.LBB0_1171
.LBB0_1052:
.Ltmp198:
	j	.LBB0_1173
.LBB0_1053:
.Ltmp195:
	j	.LBB0_1173
.LBB0_1054:
.Ltmp192:
	mv	s0, a0
	j	.LBB0_1175
.LBB0_1055:
.Ltmp189:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1056:
.Ltmp186:
	mv	s0, a0
	addi	a0, sp, 820
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1068
.LBB0_1057:
.Ltmp183:
	j	.LBB0_1067
.LBB0_1058:
.Ltmp180:
	j	.LBB0_1067
.LBB0_1059:
.Ltmp177:
	mv	s0, a0
	j	.LBB0_1160
.LBB0_1060:
.Ltmp174:
	mv	s0, a0
	j	.LBB0_1160
.LBB0_1061:
.Ltmp171:
	j	.LBB0_1162
.LBB0_1062:
.Ltmp168:
	j	.LBB0_1162
.LBB0_1063:
.Ltmp165:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_1064:
.Ltmp162:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_1065:
.Ltmp159:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1066:
.Ltmp156:
.LBB0_1067:
	mv	s0, a0
.LBB0_1068:
	addi	a0, sp, 848
	j	.LBB0_1159
.LBB0_1069:
.Ltmp153:
	mv	s0, a0
	j	.LBB0_1160
.LBB0_1070:
.Ltmp150:
	mv	s0, a0
	j	.LBB0_1160
.LBB0_1071:
.Ltmp147:
	j	.LBB0_1162
.LBB0_1072:
.Ltmp144:
	j	.LBB0_1162
.LBB0_1073:
.Ltmp141:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_1074:
.Ltmp138:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_1075:
.Ltmp135:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1076:
.Ltmp132:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_1077:
.Ltmp129:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1078:
.Ltmp126:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_1079:
.Ltmp123:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1080:
.Ltmp120:
	j	.LBB0_1162
.LBB0_1081:
.Ltmp117:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_1082:
.Ltmp114:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1083:
.Ltmp111:
	j	.LBB0_1162
.LBB0_1084:
.Ltmp108:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_1085:
.Ltmp105:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1086:
.Ltmp102:
	j	.LBB0_1162
.LBB0_1087:
.Ltmp99:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_1088:
.Ltmp96:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1089:
.Ltmp93:
	j	.LBB0_1162
.LBB0_1090:
.Ltmp90:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_1091:
.Ltmp87:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1092:
.Ltmp84:
	mv	s0, a0
	addi	a0, sp, 392
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	j	.LBB0_1094
.LBB0_1093:
.Ltmp81:
	mv	s0, a0
.LBB0_1094:
	lw	a0, 284(sp)
	bne	a0, s1, .LBB0_1103
	j	.LBB0_1175
.LBB0_1095:
.Ltmp78:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1096:
.Ltmp75:
	mv	s0, a0
	addi	a0, sp, 392
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	j	.LBB0_1098
.LBB0_1097:
.Ltmp72:
	mv	s0, a0
.LBB0_1098:
	lw	a0, 308(sp)
	bne	a0, s1, .LBB0_1103
	j	.LBB0_1175
.LBB0_1099:
.Ltmp69:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1100:
.Ltmp66:
	mv	s0, a0
	addi	a0, sp, 392
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	j	.LBB0_1102
.LBB0_1101:
.Ltmp63:
	mv	s0, a0
.LBB0_1102:
	lw	a0, 332(sp)
	beq	a0, s1, .LBB0_1175
.LBB0_1103:
	call	_ZdlPv
	j	.LBB0_1175
.LBB0_1104:
.Ltmp60:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1105:
.Ltmp52:
	mv	s0, a0
	j	.LBB0_1146
.LBB0_1106:
.Ltmp49:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_1107:
.Ltmp46:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_1108:
.Ltmp43:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1109:
.Ltmp31:
	j	.LBB0_1173
.LBB0_1110:
.Ltmp28:
	mv	s0, a0
	j	.LBB0_1175
.LBB0_1111:
.Ltmp25:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1112:
.Ltmp8:
	mv	s0, a0
	addi	a0, sp, 364
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1114
.LBB0_1113:
.Ltmp5:
	mv	s0, a0
.LBB0_1114:
	addi	a0, sp, 104
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	addi	a0, sp, 392
	j	.LBB0_1195
.LBB0_1115:
.Ltmp2:
	mv	s0, a0
	addi	a0, sp, 392
	j	.LBB0_1195
.LBB0_1116:
.Ltmp294:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_1117:
.Ltmp796:
	mv	s0, a0
	addi	a0, sp, 192
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1118:
	addi	a0, sp, 16
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1119:
	addi	a0, sp, 44
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1120:
	addi	a0, sp, 72
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1122
.LBB0_1121:
.Ltmp726:
	mv	s0, a0
	addi	a0, sp, 72
	call	_ZNSt10filesystem7__cxx1115directory_entryD2Ev
.LBB0_1122:
	addi	a0, sp, 220
	j	.LBB0_1154
.LBB0_1123:
.Ltmp689:
	mv	s0, a0
	j	.LBB0_1193
.LBB0_1124:
.Ltmp614:
	mv	s0, a0
	j	.LBB0_1160
.LBB0_1125:
.Ltmp603:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_1126:
.Ltmp589:
	j	.LBB0_1162
.LBB0_1127:
.Ltmp584:
	j	.LBB0_1162
.LBB0_1128:
.Ltmp576:
	mv	s0, a0
	j	.LBB0_1165
.LBB0_1129:
.Ltmp445:
	lw	a1, 220(sp)
	mv	s0, a0
	beq	a1, s1, .LBB0_1160
# %bb.1130:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB0_1160
.LBB0_1131:
.Ltmp434:
	j	.LBB0_1162
.LBB0_1132:
.Ltmp414:
.LBB0_1133:
	mv	s0, a0
	j	.LBB0_1158
.LBB0_1134:
.Ltmp403:
	j	.LBB0_1162
.LBB0_1135:
.Ltmp274:
	mv	s0, a0
	addi	a0, sp, 728
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1136:
	addi	a0, sp, 672
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1137:
	addi	a0, sp, 700
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1138:
	addi	a0, sp, 820
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1139:
	addi	a0, sp, 756
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1140:
	addi	a0, sp, 792
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1141:
	addi	a0, sp, 72
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1142:
	addi	a0, sp, 848
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1174
.LBB0_1143:
.Ltmp217:
	mv	s0, a0
	j	.LBB0_1168
.LBB0_1144:
.Ltmp206:
	mv	s0, a0
	j	.LBB0_1170
.LBB0_1145:
.Ltmp57:
	mv	s0, a0
	addi	a0, sp, 104
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1146:
	addi	a0, sp, 72
	j	.LBB0_1164
.LBB0_1147:
.Ltmp756:
	mv	s0, a0
	addi	a0, sp, 192
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1150
.LBB0_1148:
.Ltmp746:
.LBB0_1149:
	mv	s0, a0
.LBB0_1150:
	addi	a0, sp, 220
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1153
.LBB0_1151:
.Ltmp736:
.LBB0_1152:
	mv	s0, a0
.LBB0_1153:
	addi	a0, sp, 72
.LBB0_1154:
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1183
.LBB0_1155:
.Ltmp627:
.LBB0_1156:
	mv	s0, a0
.LBB0_1157:
	addi	a0, sp, 192
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1158:
	addi	a0, sp, 220
.LBB0_1159:
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1160:
	addi	a0, sp, 72
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1163
.LBB0_1161:
.Ltmp316:
.LBB0_1162:
	mv	s0, a0
.LBB0_1163:
	addi	a0, sp, 104
.LBB0_1164:
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1165:
	addi	a0, sp, 392
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1194
.LBB0_1166:
.Ltmp230:
	mv	s0, a0
	addi	a0, sp, 728
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1167:
	addi	a0, sp, 756
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1168:
	addi	a0, sp, 792
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1169:
	addi	a0, sp, 820
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1170:
	addi	a0, sp, 848
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1171:
	addi	a0, sp, 72
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1174
.LBB0_1172:
.Ltmp38:
.LBB0_1173:
	mv	s0, a0
.LBB0_1174:
	addi	a0, sp, 392
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1175:
	addi	a0, sp, 104
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1194
.LBB0_1176:
.Ltmp672:
	lw	a1, 104(sp)
	mv	s0, a0
	addi	a0, sp, 112
	beq	a1, a0, .LBB0_1192
# %bb.1177:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB0_1192
.LBB0_1178:
.Ltmp669:
	j	.LBB0_1191
.LBB0_1179:
.Ltmp648:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1180:
.Ltmp392:
	mv	s0, a0
	j	.LBB0_1194
.LBB0_1181:
.Ltmp773:
.LBB0_1182:
	mv	s0, a0
.LBB0_1183:
	addi	a0, sp, 104
	call	_ZNSt10filesystem7__cxx1115directory_entryD2Ev
	j	.LBB0_1193
.LBB0_1184:
.Ltmp666:
	j	.LBB0_1187
.LBB0_1185:
.Ltmp663:
	j	.LBB0_1191
.LBB0_1186:
.Ltmp660:
.LBB0_1187:
	mv	s0, a0
	addi	a0, sp, 104
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	j	.LBB0_1192
.LBB0_1188:
.Ltmp657:
	j	.LBB0_1191
.LBB0_1189:
.Ltmp677:
	j	.LBB0_1191
.LBB0_1190:
.Ltmp684:
.LBB0_1191:
	mv	s0, a0
.LBB0_1192:
	addi	a0, sp, 220
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
.LBB0_1193:
	addi	a0, sp, 156
	call	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
.LBB0_1194:
	addi	a0, sp, 364
.LBB0_1195:
	call	_ZNSt10filesystem7__cxx114pathD2Ev
	mv	a0, s0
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
	.word	.Lfunc_begin0-.Lfunc_begin0     # >> Call Site 1 <<
	.word	.Ltmp0-.Lfunc_begin0            #   Call between .Lfunc_begin0 and .Ltmp0
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp0-.Lfunc_begin0            # >> Call Site 2 <<
	.word	.Ltmp1-.Ltmp0                   #   Call between .Ltmp0 and .Ltmp1
	.word	.Ltmp2-.Lfunc_begin0            #     jumps to .Ltmp2
	.byte	0                               #   On action: cleanup
	.word	.Ltmp3-.Lfunc_begin0            # >> Call Site 3 <<
	.word	.Ltmp4-.Ltmp3                   #   Call between .Ltmp3 and .Ltmp4
	.word	.Ltmp5-.Lfunc_begin0            #     jumps to .Ltmp5
	.byte	0                               #   On action: cleanup
	.word	.Ltmp6-.Lfunc_begin0            # >> Call Site 4 <<
	.word	.Ltmp7-.Ltmp6                   #   Call between .Ltmp6 and .Ltmp7
	.word	.Ltmp8-.Lfunc_begin0            #     jumps to .Ltmp8
	.byte	0                               #   On action: cleanup
	.word	.Ltmp9-.Lfunc_begin0            # >> Call Site 5 <<
	.word	.Ltmp22-.Ltmp9                  #   Call between .Ltmp9 and .Ltmp22
	.word	.Ltmp392-.Lfunc_begin0          #     jumps to .Ltmp392
	.byte	0                               #   On action: cleanup
	.word	.Ltmp23-.Lfunc_begin0           # >> Call Site 6 <<
	.word	.Ltmp24-.Ltmp23                 #   Call between .Ltmp23 and .Ltmp24
	.word	.Ltmp25-.Lfunc_begin0           #     jumps to .Ltmp25
	.byte	0                               #   On action: cleanup
	.word	.Ltmp26-.Lfunc_begin0           # >> Call Site 7 <<
	.word	.Ltmp27-.Ltmp26                 #   Call between .Ltmp26 and .Ltmp27
	.word	.Ltmp28-.Lfunc_begin0           #     jumps to .Ltmp28
	.byte	0                               #   On action: cleanup
	.word	.Ltmp29-.Lfunc_begin0           # >> Call Site 8 <<
	.word	.Ltmp30-.Ltmp29                 #   Call between .Ltmp29 and .Ltmp30
	.word	.Ltmp31-.Lfunc_begin0           #     jumps to .Ltmp31
	.byte	0                               #   On action: cleanup
	.word	.Ltmp32-.Lfunc_begin0           # >> Call Site 9 <<
	.word	.Ltmp37-.Ltmp32                 #   Call between .Ltmp32 and .Ltmp37
	.word	.Ltmp38-.Lfunc_begin0           #     jumps to .Ltmp38
	.byte	0                               #   On action: cleanup
	.word	.Ltmp39-.Lfunc_begin0           # >> Call Site 10 <<
	.word	.Ltmp40-.Ltmp39                 #   Call between .Ltmp39 and .Ltmp40
	.word	.Ltmp392-.Lfunc_begin0          #     jumps to .Ltmp392
	.byte	0                               #   On action: cleanup
	.word	.Ltmp41-.Lfunc_begin0           # >> Call Site 11 <<
	.word	.Ltmp42-.Ltmp41                 #   Call between .Ltmp41 and .Ltmp42
	.word	.Ltmp43-.Lfunc_begin0           #     jumps to .Ltmp43
	.byte	0                               #   On action: cleanup
	.word	.Ltmp44-.Lfunc_begin0           # >> Call Site 12 <<
	.word	.Ltmp45-.Ltmp44                 #   Call between .Ltmp44 and .Ltmp45
	.word	.Ltmp46-.Lfunc_begin0           #     jumps to .Ltmp46
	.byte	0                               #   On action: cleanup
	.word	.Ltmp47-.Lfunc_begin0           # >> Call Site 13 <<
	.word	.Ltmp48-.Ltmp47                 #   Call between .Ltmp47 and .Ltmp48
	.word	.Ltmp49-.Lfunc_begin0           #     jumps to .Ltmp49
	.byte	0                               #   On action: cleanup
	.word	.Ltmp50-.Lfunc_begin0           # >> Call Site 14 <<
	.word	.Ltmp51-.Ltmp50                 #   Call between .Ltmp50 and .Ltmp51
	.word	.Ltmp52-.Lfunc_begin0           #     jumps to .Ltmp52
	.byte	0                               #   On action: cleanup
	.word	.Ltmp53-.Lfunc_begin0           # >> Call Site 15 <<
	.word	.Ltmp56-.Ltmp53                 #   Call between .Ltmp53 and .Ltmp56
	.word	.Ltmp57-.Lfunc_begin0           #     jumps to .Ltmp57
	.byte	0                               #   On action: cleanup
	.word	.Ltmp58-.Lfunc_begin0           # >> Call Site 16 <<
	.word	.Ltmp59-.Ltmp58                 #   Call between .Ltmp58 and .Ltmp59
	.word	.Ltmp60-.Lfunc_begin0           #     jumps to .Ltmp60
	.byte	0                               #   On action: cleanup
	.word	.Ltmp61-.Lfunc_begin0           # >> Call Site 17 <<
	.word	.Ltmp62-.Ltmp61                 #   Call between .Ltmp61 and .Ltmp62
	.word	.Ltmp63-.Lfunc_begin0           #     jumps to .Ltmp63
	.byte	0                               #   On action: cleanup
	.word	.Ltmp64-.Lfunc_begin0           # >> Call Site 18 <<
	.word	.Ltmp65-.Ltmp64                 #   Call between .Ltmp64 and .Ltmp65
	.word	.Ltmp66-.Lfunc_begin0           #     jumps to .Ltmp66
	.byte	0                               #   On action: cleanup
	.word	.Ltmp67-.Lfunc_begin0           # >> Call Site 19 <<
	.word	.Ltmp68-.Ltmp67                 #   Call between .Ltmp67 and .Ltmp68
	.word	.Ltmp69-.Lfunc_begin0           #     jumps to .Ltmp69
	.byte	0                               #   On action: cleanup
	.word	.Ltmp70-.Lfunc_begin0           # >> Call Site 20 <<
	.word	.Ltmp71-.Ltmp70                 #   Call between .Ltmp70 and .Ltmp71
	.word	.Ltmp72-.Lfunc_begin0           #     jumps to .Ltmp72
	.byte	0                               #   On action: cleanup
	.word	.Ltmp73-.Lfunc_begin0           # >> Call Site 21 <<
	.word	.Ltmp74-.Ltmp73                 #   Call between .Ltmp73 and .Ltmp74
	.word	.Ltmp75-.Lfunc_begin0           #     jumps to .Ltmp75
	.byte	0                               #   On action: cleanup
	.word	.Ltmp76-.Lfunc_begin0           # >> Call Site 22 <<
	.word	.Ltmp77-.Ltmp76                 #   Call between .Ltmp76 and .Ltmp77
	.word	.Ltmp78-.Lfunc_begin0           #     jumps to .Ltmp78
	.byte	0                               #   On action: cleanup
	.word	.Ltmp79-.Lfunc_begin0           # >> Call Site 23 <<
	.word	.Ltmp80-.Ltmp79                 #   Call between .Ltmp79 and .Ltmp80
	.word	.Ltmp81-.Lfunc_begin0           #     jumps to .Ltmp81
	.byte	0                               #   On action: cleanup
	.word	.Ltmp82-.Lfunc_begin0           # >> Call Site 24 <<
	.word	.Ltmp83-.Ltmp82                 #   Call between .Ltmp82 and .Ltmp83
	.word	.Ltmp84-.Lfunc_begin0           #     jumps to .Ltmp84
	.byte	0                               #   On action: cleanup
	.word	.Ltmp85-.Lfunc_begin0           # >> Call Site 25 <<
	.word	.Ltmp86-.Ltmp85                 #   Call between .Ltmp85 and .Ltmp86
	.word	.Ltmp87-.Lfunc_begin0           #     jumps to .Ltmp87
	.byte	0                               #   On action: cleanup
	.word	.Ltmp88-.Lfunc_begin0           # >> Call Site 26 <<
	.word	.Ltmp89-.Ltmp88                 #   Call between .Ltmp88 and .Ltmp89
	.word	.Ltmp90-.Lfunc_begin0           #     jumps to .Ltmp90
	.byte	0                               #   On action: cleanup
	.word	.Ltmp91-.Lfunc_begin0           # >> Call Site 27 <<
	.word	.Ltmp92-.Ltmp91                 #   Call between .Ltmp91 and .Ltmp92
	.word	.Ltmp93-.Lfunc_begin0           #     jumps to .Ltmp93
	.byte	0                               #   On action: cleanup
	.word	.Ltmp94-.Lfunc_begin0           # >> Call Site 28 <<
	.word	.Ltmp95-.Ltmp94                 #   Call between .Ltmp94 and .Ltmp95
	.word	.Ltmp96-.Lfunc_begin0           #     jumps to .Ltmp96
	.byte	0                               #   On action: cleanup
	.word	.Ltmp97-.Lfunc_begin0           # >> Call Site 29 <<
	.word	.Ltmp98-.Ltmp97                 #   Call between .Ltmp97 and .Ltmp98
	.word	.Ltmp99-.Lfunc_begin0           #     jumps to .Ltmp99
	.byte	0                               #   On action: cleanup
	.word	.Ltmp100-.Lfunc_begin0          # >> Call Site 30 <<
	.word	.Ltmp101-.Ltmp100               #   Call between .Ltmp100 and .Ltmp101
	.word	.Ltmp102-.Lfunc_begin0          #     jumps to .Ltmp102
	.byte	0                               #   On action: cleanup
	.word	.Ltmp103-.Lfunc_begin0          # >> Call Site 31 <<
	.word	.Ltmp104-.Ltmp103               #   Call between .Ltmp103 and .Ltmp104
	.word	.Ltmp105-.Lfunc_begin0          #     jumps to .Ltmp105
	.byte	0                               #   On action: cleanup
	.word	.Ltmp106-.Lfunc_begin0          # >> Call Site 32 <<
	.word	.Ltmp107-.Ltmp106               #   Call between .Ltmp106 and .Ltmp107
	.word	.Ltmp108-.Lfunc_begin0          #     jumps to .Ltmp108
	.byte	0                               #   On action: cleanup
	.word	.Ltmp109-.Lfunc_begin0          # >> Call Site 33 <<
	.word	.Ltmp110-.Ltmp109               #   Call between .Ltmp109 and .Ltmp110
	.word	.Ltmp111-.Lfunc_begin0          #     jumps to .Ltmp111
	.byte	0                               #   On action: cleanup
	.word	.Ltmp112-.Lfunc_begin0          # >> Call Site 34 <<
	.word	.Ltmp113-.Ltmp112               #   Call between .Ltmp112 and .Ltmp113
	.word	.Ltmp114-.Lfunc_begin0          #     jumps to .Ltmp114
	.byte	0                               #   On action: cleanup
	.word	.Ltmp115-.Lfunc_begin0          # >> Call Site 35 <<
	.word	.Ltmp116-.Ltmp115               #   Call between .Ltmp115 and .Ltmp116
	.word	.Ltmp117-.Lfunc_begin0          #     jumps to .Ltmp117
	.byte	0                               #   On action: cleanup
	.word	.Ltmp118-.Lfunc_begin0          # >> Call Site 36 <<
	.word	.Ltmp119-.Ltmp118               #   Call between .Ltmp118 and .Ltmp119
	.word	.Ltmp120-.Lfunc_begin0          #     jumps to .Ltmp120
	.byte	0                               #   On action: cleanup
	.word	.Ltmp121-.Lfunc_begin0          # >> Call Site 37 <<
	.word	.Ltmp122-.Ltmp121               #   Call between .Ltmp121 and .Ltmp122
	.word	.Ltmp123-.Lfunc_begin0          #     jumps to .Ltmp123
	.byte	0                               #   On action: cleanup
	.word	.Ltmp124-.Lfunc_begin0          # >> Call Site 38 <<
	.word	.Ltmp125-.Ltmp124               #   Call between .Ltmp124 and .Ltmp125
	.word	.Ltmp126-.Lfunc_begin0          #     jumps to .Ltmp126
	.byte	0                               #   On action: cleanup
	.word	.Ltmp127-.Lfunc_begin0          # >> Call Site 39 <<
	.word	.Ltmp128-.Ltmp127               #   Call between .Ltmp127 and .Ltmp128
	.word	.Ltmp129-.Lfunc_begin0          #     jumps to .Ltmp129
	.byte	0                               #   On action: cleanup
	.word	.Ltmp130-.Lfunc_begin0          # >> Call Site 40 <<
	.word	.Ltmp131-.Ltmp130               #   Call between .Ltmp130 and .Ltmp131
	.word	.Ltmp132-.Lfunc_begin0          #     jumps to .Ltmp132
	.byte	0                               #   On action: cleanup
	.word	.Ltmp133-.Lfunc_begin0          # >> Call Site 41 <<
	.word	.Ltmp134-.Ltmp133               #   Call between .Ltmp133 and .Ltmp134
	.word	.Ltmp135-.Lfunc_begin0          #     jumps to .Ltmp135
	.byte	0                               #   On action: cleanup
	.word	.Ltmp136-.Lfunc_begin0          # >> Call Site 42 <<
	.word	.Ltmp137-.Ltmp136               #   Call between .Ltmp136 and .Ltmp137
	.word	.Ltmp138-.Lfunc_begin0          #     jumps to .Ltmp138
	.byte	0                               #   On action: cleanup
	.word	.Ltmp139-.Lfunc_begin0          # >> Call Site 43 <<
	.word	.Ltmp140-.Ltmp139               #   Call between .Ltmp139 and .Ltmp140
	.word	.Ltmp141-.Lfunc_begin0          #     jumps to .Ltmp141
	.byte	0                               #   On action: cleanup
	.word	.Ltmp142-.Lfunc_begin0          # >> Call Site 44 <<
	.word	.Ltmp143-.Ltmp142               #   Call between .Ltmp142 and .Ltmp143
	.word	.Ltmp144-.Lfunc_begin0          #     jumps to .Ltmp144
	.byte	0                               #   On action: cleanup
	.word	.Ltmp145-.Lfunc_begin0          # >> Call Site 45 <<
	.word	.Ltmp146-.Ltmp145               #   Call between .Ltmp145 and .Ltmp146
	.word	.Ltmp147-.Lfunc_begin0          #     jumps to .Ltmp147
	.byte	0                               #   On action: cleanup
	.word	.Ltmp148-.Lfunc_begin0          # >> Call Site 46 <<
	.word	.Ltmp149-.Ltmp148               #   Call between .Ltmp148 and .Ltmp149
	.word	.Ltmp150-.Lfunc_begin0          #     jumps to .Ltmp150
	.byte	0                               #   On action: cleanup
	.word	.Ltmp151-.Lfunc_begin0          # >> Call Site 47 <<
	.word	.Ltmp152-.Ltmp151               #   Call between .Ltmp151 and .Ltmp152
	.word	.Ltmp153-.Lfunc_begin0          #     jumps to .Ltmp153
	.byte	0                               #   On action: cleanup
	.word	.Ltmp154-.Lfunc_begin0          # >> Call Site 48 <<
	.word	.Ltmp155-.Ltmp154               #   Call between .Ltmp154 and .Ltmp155
	.word	.Ltmp156-.Lfunc_begin0          #     jumps to .Ltmp156
	.byte	0                               #   On action: cleanup
	.word	.Ltmp157-.Lfunc_begin0          # >> Call Site 49 <<
	.word	.Ltmp158-.Ltmp157               #   Call between .Ltmp157 and .Ltmp158
	.word	.Ltmp159-.Lfunc_begin0          #     jumps to .Ltmp159
	.byte	0                               #   On action: cleanup
	.word	.Ltmp160-.Lfunc_begin0          # >> Call Site 50 <<
	.word	.Ltmp161-.Ltmp160               #   Call between .Ltmp160 and .Ltmp161
	.word	.Ltmp162-.Lfunc_begin0          #     jumps to .Ltmp162
	.byte	0                               #   On action: cleanup
	.word	.Ltmp163-.Lfunc_begin0          # >> Call Site 51 <<
	.word	.Ltmp164-.Ltmp163               #   Call between .Ltmp163 and .Ltmp164
	.word	.Ltmp165-.Lfunc_begin0          #     jumps to .Ltmp165
	.byte	0                               #   On action: cleanup
	.word	.Ltmp166-.Lfunc_begin0          # >> Call Site 52 <<
	.word	.Ltmp167-.Ltmp166               #   Call between .Ltmp166 and .Ltmp167
	.word	.Ltmp168-.Lfunc_begin0          #     jumps to .Ltmp168
	.byte	0                               #   On action: cleanup
	.word	.Ltmp169-.Lfunc_begin0          # >> Call Site 53 <<
	.word	.Ltmp170-.Ltmp169               #   Call between .Ltmp169 and .Ltmp170
	.word	.Ltmp171-.Lfunc_begin0          #     jumps to .Ltmp171
	.byte	0                               #   On action: cleanup
	.word	.Ltmp172-.Lfunc_begin0          # >> Call Site 54 <<
	.word	.Ltmp173-.Ltmp172               #   Call between .Ltmp172 and .Ltmp173
	.word	.Ltmp174-.Lfunc_begin0          #     jumps to .Ltmp174
	.byte	0                               #   On action: cleanup
	.word	.Ltmp175-.Lfunc_begin0          # >> Call Site 55 <<
	.word	.Ltmp176-.Ltmp175               #   Call between .Ltmp175 and .Ltmp176
	.word	.Ltmp177-.Lfunc_begin0          #     jumps to .Ltmp177
	.byte	0                               #   On action: cleanup
	.word	.Ltmp178-.Lfunc_begin0          # >> Call Site 56 <<
	.word	.Ltmp179-.Ltmp178               #   Call between .Ltmp178 and .Ltmp179
	.word	.Ltmp180-.Lfunc_begin0          #     jumps to .Ltmp180
	.byte	0                               #   On action: cleanup
	.word	.Ltmp181-.Lfunc_begin0          # >> Call Site 57 <<
	.word	.Ltmp182-.Ltmp181               #   Call between .Ltmp181 and .Ltmp182
	.word	.Ltmp183-.Lfunc_begin0          #     jumps to .Ltmp183
	.byte	0                               #   On action: cleanup
	.word	.Ltmp184-.Lfunc_begin0          # >> Call Site 58 <<
	.word	.Ltmp185-.Ltmp184               #   Call between .Ltmp184 and .Ltmp185
	.word	.Ltmp186-.Lfunc_begin0          #     jumps to .Ltmp186
	.byte	0                               #   On action: cleanup
	.word	.Ltmp187-.Lfunc_begin0          # >> Call Site 59 <<
	.word	.Ltmp188-.Ltmp187               #   Call between .Ltmp187 and .Ltmp188
	.word	.Ltmp189-.Lfunc_begin0          #     jumps to .Ltmp189
	.byte	0                               #   On action: cleanup
	.word	.Ltmp190-.Lfunc_begin0          # >> Call Site 60 <<
	.word	.Ltmp191-.Ltmp190               #   Call between .Ltmp190 and .Ltmp191
	.word	.Ltmp192-.Lfunc_begin0          #     jumps to .Ltmp192
	.byte	0                               #   On action: cleanup
	.word	.Ltmp193-.Lfunc_begin0          # >> Call Site 61 <<
	.word	.Ltmp194-.Ltmp193               #   Call between .Ltmp193 and .Ltmp194
	.word	.Ltmp195-.Lfunc_begin0          #     jumps to .Ltmp195
	.byte	0                               #   On action: cleanup
	.word	.Ltmp196-.Lfunc_begin0          # >> Call Site 62 <<
	.word	.Ltmp197-.Ltmp196               #   Call between .Ltmp196 and .Ltmp197
	.word	.Ltmp198-.Lfunc_begin0          #     jumps to .Ltmp198
	.byte	0                               #   On action: cleanup
	.word	.Ltmp199-.Lfunc_begin0          # >> Call Site 63 <<
	.word	.Ltmp200-.Ltmp199               #   Call between .Ltmp199 and .Ltmp200
	.word	.Ltmp201-.Lfunc_begin0          #     jumps to .Ltmp201
	.byte	0                               #   On action: cleanup
	.word	.Ltmp202-.Lfunc_begin0          # >> Call Site 64 <<
	.word	.Ltmp205-.Ltmp202               #   Call between .Ltmp202 and .Ltmp205
	.word	.Ltmp206-.Lfunc_begin0          #     jumps to .Ltmp206
	.byte	0                               #   On action: cleanup
	.word	.Ltmp207-.Lfunc_begin0          # >> Call Site 65 <<
	.word	.Ltmp208-.Ltmp207               #   Call between .Ltmp207 and .Ltmp208
	.word	.Ltmp209-.Lfunc_begin0          #     jumps to .Ltmp209
	.byte	0                               #   On action: cleanup
	.word	.Ltmp210-.Lfunc_begin0          # >> Call Site 66 <<
	.word	.Ltmp211-.Ltmp210               #   Call between .Ltmp210 and .Ltmp211
	.word	.Ltmp212-.Lfunc_begin0          #     jumps to .Ltmp212
	.byte	0                               #   On action: cleanup
	.word	.Ltmp213-.Lfunc_begin0          # >> Call Site 67 <<
	.word	.Ltmp216-.Ltmp213               #   Call between .Ltmp213 and .Ltmp216
	.word	.Ltmp217-.Lfunc_begin0          #     jumps to .Ltmp217
	.byte	0                               #   On action: cleanup
	.word	.Ltmp218-.Lfunc_begin0          # >> Call Site 68 <<
	.word	.Ltmp219-.Ltmp218               #   Call between .Ltmp218 and .Ltmp219
	.word	.Ltmp220-.Lfunc_begin0          #     jumps to .Ltmp220
	.byte	0                               #   On action: cleanup
	.word	.Ltmp221-.Lfunc_begin0          # >> Call Site 69 <<
	.word	.Ltmp222-.Ltmp221               #   Call between .Ltmp221 and .Ltmp222
	.word	.Ltmp223-.Lfunc_begin0          #     jumps to .Ltmp223
	.byte	0                               #   On action: cleanup
	.word	.Ltmp224-.Lfunc_begin0          # >> Call Site 70 <<
	.word	.Ltmp229-.Ltmp224               #   Call between .Ltmp224 and .Ltmp229
	.word	.Ltmp230-.Lfunc_begin0          #     jumps to .Ltmp230
	.byte	0                               #   On action: cleanup
	.word	.Ltmp231-.Lfunc_begin0          # >> Call Site 71 <<
	.word	.Ltmp232-.Ltmp231               #   Call between .Ltmp231 and .Ltmp232
	.word	.Ltmp233-.Lfunc_begin0          #     jumps to .Ltmp233
	.byte	0                               #   On action: cleanup
	.word	.Ltmp234-.Lfunc_begin0          # >> Call Site 72 <<
	.word	.Ltmp235-.Ltmp234               #   Call between .Ltmp234 and .Ltmp235
	.word	.Ltmp236-.Lfunc_begin0          #     jumps to .Ltmp236
	.byte	0                               #   On action: cleanup
	.word	.Ltmp237-.Lfunc_begin0          # >> Call Site 73 <<
	.word	.Ltmp238-.Ltmp237               #   Call between .Ltmp237 and .Ltmp238
	.word	.Ltmp239-.Lfunc_begin0          #     jumps to .Ltmp239
	.byte	0                               #   On action: cleanup
	.word	.Ltmp240-.Lfunc_begin0          # >> Call Site 74 <<
	.word	.Ltmp241-.Ltmp240               #   Call between .Ltmp240 and .Ltmp241
	.word	.Ltmp242-.Lfunc_begin0          #     jumps to .Ltmp242
	.byte	0                               #   On action: cleanup
	.word	.Ltmp243-.Lfunc_begin0          # >> Call Site 75 <<
	.word	.Ltmp244-.Ltmp243               #   Call between .Ltmp243 and .Ltmp244
	.word	.Ltmp245-.Lfunc_begin0          #     jumps to .Ltmp245
	.byte	0                               #   On action: cleanup
	.word	.Ltmp246-.Lfunc_begin0          # >> Call Site 76 <<
	.word	.Ltmp247-.Ltmp246               #   Call between .Ltmp246 and .Ltmp247
	.word	.Ltmp248-.Lfunc_begin0          #     jumps to .Ltmp248
	.byte	0                               #   On action: cleanup
	.word	.Ltmp249-.Lfunc_begin0          # >> Call Site 77 <<
	.word	.Ltmp250-.Ltmp249               #   Call between .Ltmp249 and .Ltmp250
	.word	.Ltmp251-.Lfunc_begin0          #     jumps to .Ltmp251
	.byte	0                               #   On action: cleanup
	.word	.Ltmp252-.Lfunc_begin0          # >> Call Site 78 <<
	.word	.Ltmp253-.Ltmp252               #   Call between .Ltmp252 and .Ltmp253
	.word	.Ltmp254-.Lfunc_begin0          #     jumps to .Ltmp254
	.byte	0                               #   On action: cleanup
	.word	.Ltmp255-.Lfunc_begin0          # >> Call Site 79 <<
	.word	.Ltmp256-.Ltmp255               #   Call between .Ltmp255 and .Ltmp256
	.word	.Ltmp257-.Lfunc_begin0          #     jumps to .Ltmp257
	.byte	0                               #   On action: cleanup
	.word	.Ltmp258-.Lfunc_begin0          # >> Call Site 80 <<
	.word	.Ltmp259-.Ltmp258               #   Call between .Ltmp258 and .Ltmp259
	.word	.Ltmp260-.Lfunc_begin0          #     jumps to .Ltmp260
	.byte	0                               #   On action: cleanup
	.word	.Ltmp261-.Lfunc_begin0          # >> Call Site 81 <<
	.word	.Ltmp262-.Ltmp261               #   Call between .Ltmp261 and .Ltmp262
	.word	.Ltmp263-.Lfunc_begin0          #     jumps to .Ltmp263
	.byte	0                               #   On action: cleanup
	.word	.Ltmp264-.Lfunc_begin0          # >> Call Site 82 <<
	.word	.Ltmp265-.Ltmp264               #   Call between .Ltmp264 and .Ltmp265
	.word	.Ltmp266-.Lfunc_begin0          #     jumps to .Ltmp266
	.byte	0                               #   On action: cleanup
	.word	.Ltmp267-.Lfunc_begin0          # >> Call Site 83 <<
	.word	.Ltmp268-.Ltmp267               #   Call between .Ltmp267 and .Ltmp268
	.word	.Ltmp269-.Lfunc_begin0          #     jumps to .Ltmp269
	.byte	0                               #   On action: cleanup
	.word	.Ltmp270-.Lfunc_begin0          # >> Call Site 84 <<
	.word	.Ltmp273-.Ltmp270               #   Call between .Ltmp270 and .Ltmp273
	.word	.Ltmp274-.Lfunc_begin0          #     jumps to .Ltmp274
	.byte	0                               #   On action: cleanup
	.word	.Ltmp275-.Lfunc_begin0          # >> Call Site 85 <<
	.word	.Ltmp276-.Ltmp275               #   Call between .Ltmp275 and .Ltmp276
	.word	.Ltmp277-.Lfunc_begin0          #     jumps to .Ltmp277
	.byte	0                               #   On action: cleanup
	.word	.Ltmp278-.Lfunc_begin0          # >> Call Site 86 <<
	.word	.Ltmp279-.Ltmp278               #   Call between .Ltmp278 and .Ltmp279
	.word	.Ltmp280-.Lfunc_begin0          #     jumps to .Ltmp280
	.byte	0                               #   On action: cleanup
	.word	.Ltmp281-.Lfunc_begin0          # >> Call Site 87 <<
	.word	.Ltmp282-.Ltmp281               #   Call between .Ltmp281 and .Ltmp282
	.word	.Ltmp283-.Lfunc_begin0          #     jumps to .Ltmp283
	.byte	0                               #   On action: cleanup
	.word	.Ltmp284-.Lfunc_begin0          # >> Call Site 88 <<
	.word	.Ltmp285-.Ltmp284               #   Call between .Ltmp284 and .Ltmp285
	.word	.Ltmp286-.Lfunc_begin0          #     jumps to .Ltmp286
	.byte	0                               #   On action: cleanup
	.word	.Ltmp287-.Lfunc_begin0          # >> Call Site 89 <<
	.word	.Ltmp288-.Ltmp287               #   Call between .Ltmp287 and .Ltmp288
	.word	.Ltmp289-.Lfunc_begin0          #     jumps to .Ltmp289
	.byte	0                               #   On action: cleanup
	.word	.Ltmp290-.Lfunc_begin0          # >> Call Site 90 <<
	.word	.Ltmp293-.Ltmp290               #   Call between .Ltmp290 and .Ltmp293
	.word	.Ltmp294-.Lfunc_begin0          #     jumps to .Ltmp294
	.byte	0                               #   On action: cleanup
	.word	.Ltmp295-.Lfunc_begin0          # >> Call Site 91 <<
	.word	.Ltmp296-.Ltmp295               #   Call between .Ltmp295 and .Ltmp296
	.word	.Ltmp297-.Lfunc_begin0          #     jumps to .Ltmp297
	.byte	0                               #   On action: cleanup
	.word	.Ltmp298-.Lfunc_begin0          # >> Call Site 92 <<
	.word	.Ltmp299-.Ltmp298               #   Call between .Ltmp298 and .Ltmp299
	.word	.Ltmp300-.Lfunc_begin0          #     jumps to .Ltmp300
	.byte	0                               #   On action: cleanup
	.word	.Ltmp301-.Lfunc_begin0          # >> Call Site 93 <<
	.word	.Ltmp302-.Ltmp301               #   Call between .Ltmp301 and .Ltmp302
	.word	.Ltmp303-.Lfunc_begin0          #     jumps to .Ltmp303
	.byte	0                               #   On action: cleanup
	.word	.Ltmp304-.Lfunc_begin0          # >> Call Site 94 <<
	.word	.Ltmp305-.Ltmp304               #   Call between .Ltmp304 and .Ltmp305
	.word	.Ltmp306-.Lfunc_begin0          #     jumps to .Ltmp306
	.byte	0                               #   On action: cleanup
	.word	.Ltmp307-.Lfunc_begin0          # >> Call Site 95 <<
	.word	.Ltmp308-.Ltmp307               #   Call between .Ltmp307 and .Ltmp308
	.word	.Ltmp309-.Lfunc_begin0          #     jumps to .Ltmp309
	.byte	0                               #   On action: cleanup
	.word	.Ltmp310-.Lfunc_begin0          # >> Call Site 96 <<
	.word	.Ltmp315-.Ltmp310               #   Call between .Ltmp310 and .Ltmp315
	.word	.Ltmp316-.Lfunc_begin0          #     jumps to .Ltmp316
	.byte	0                               #   On action: cleanup
	.word	.Ltmp317-.Lfunc_begin0          # >> Call Site 97 <<
	.word	.Ltmp318-.Ltmp317               #   Call between .Ltmp317 and .Ltmp318
	.word	.Ltmp319-.Lfunc_begin0          #     jumps to .Ltmp319
	.byte	0                               #   On action: cleanup
	.word	.Ltmp320-.Lfunc_begin0          # >> Call Site 98 <<
	.word	.Ltmp321-.Ltmp320               #   Call between .Ltmp320 and .Ltmp321
	.word	.Ltmp322-.Lfunc_begin0          #     jumps to .Ltmp322
	.byte	0                               #   On action: cleanup
	.word	.Ltmp323-.Lfunc_begin0          # >> Call Site 99 <<
	.word	.Ltmp324-.Ltmp323               #   Call between .Ltmp323 and .Ltmp324
	.word	.Ltmp325-.Lfunc_begin0          #     jumps to .Ltmp325
	.byte	0                               #   On action: cleanup
	.word	.Ltmp324-.Lfunc_begin0          # >> Call Site 100 <<
	.word	.Ltmp326-.Ltmp324               #   Call between .Ltmp324 and .Ltmp326
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp326-.Lfunc_begin0          # >> Call Site 101 <<
	.word	.Ltmp327-.Ltmp326               #   Call between .Ltmp326 and .Ltmp327
	.word	.Ltmp328-.Lfunc_begin0          #     jumps to .Ltmp328
	.byte	0                               #   On action: cleanup
	.word	.Ltmp329-.Lfunc_begin0          # >> Call Site 102 <<
	.word	.Ltmp330-.Ltmp329               #   Call between .Ltmp329 and .Ltmp330
	.word	.Ltmp331-.Lfunc_begin0          #     jumps to .Ltmp331
	.byte	0                               #   On action: cleanup
	.word	.Ltmp332-.Lfunc_begin0          # >> Call Site 103 <<
	.word	.Ltmp333-.Ltmp332               #   Call between .Ltmp332 and .Ltmp333
	.word	.Ltmp334-.Lfunc_begin0          #     jumps to .Ltmp334
	.byte	0                               #   On action: cleanup
	.word	.Ltmp335-.Lfunc_begin0          # >> Call Site 104 <<
	.word	.Ltmp336-.Ltmp335               #   Call between .Ltmp335 and .Ltmp336
	.word	.Ltmp337-.Lfunc_begin0          #     jumps to .Ltmp337
	.byte	3                               #   On action: 2
	.word	.Ltmp338-.Lfunc_begin0          # >> Call Site 105 <<
	.word	.Ltmp339-.Ltmp338               #   Call between .Ltmp338 and .Ltmp339
	.word	.Ltmp340-.Lfunc_begin0          #     jumps to .Ltmp340
	.byte	3                               #   On action: 2
	.word	.Ltmp341-.Lfunc_begin0          # >> Call Site 106 <<
	.word	.Ltmp342-.Ltmp341               #   Call between .Ltmp341 and .Ltmp342
	.word	.Ltmp343-.Lfunc_begin0          #     jumps to .Ltmp343
	.byte	3                               #   On action: 2
	.word	.Ltmp346-.Lfunc_begin0          # >> Call Site 107 <<
	.word	.Ltmp347-.Ltmp346               #   Call between .Ltmp346 and .Ltmp347
	.word	.Ltmp348-.Lfunc_begin0          #     jumps to .Ltmp348
	.byte	3                               #   On action: 2
	.word	.Ltmp349-.Lfunc_begin0          # >> Call Site 108 <<
	.word	.Ltmp350-.Ltmp349               #   Call between .Ltmp349 and .Ltmp350
	.word	.Ltmp351-.Lfunc_begin0          #     jumps to .Ltmp351
	.byte	3                               #   On action: 2
	.word	.Ltmp352-.Lfunc_begin0          # >> Call Site 109 <<
	.word	.Ltmp353-.Ltmp352               #   Call between .Ltmp352 and .Ltmp353
	.word	.Ltmp354-.Lfunc_begin0          #     jumps to .Ltmp354
	.byte	3                               #   On action: 2
	.word	.Ltmp357-.Lfunc_begin0          # >> Call Site 110 <<
	.word	.Ltmp358-.Ltmp357               #   Call between .Ltmp357 and .Ltmp358
	.word	.Ltmp359-.Lfunc_begin0          #     jumps to .Ltmp359
	.byte	3                               #   On action: 2
	.word	.Ltmp360-.Lfunc_begin0          # >> Call Site 111 <<
	.word	.Ltmp361-.Ltmp360               #   Call between .Ltmp360 and .Ltmp361
	.word	.Ltmp362-.Lfunc_begin0          #     jumps to .Ltmp362
	.byte	3                               #   On action: 2
	.word	.Ltmp365-.Lfunc_begin0          # >> Call Site 112 <<
	.word	.Ltmp366-.Ltmp365               #   Call between .Ltmp365 and .Ltmp366
	.word	.Ltmp367-.Lfunc_begin0          #     jumps to .Ltmp367
	.byte	3                               #   On action: 2
	.word	.Ltmp368-.Lfunc_begin0          # >> Call Site 113 <<
	.word	.Ltmp369-.Ltmp368               #   Call between .Ltmp368 and .Ltmp369
	.word	.Ltmp370-.Lfunc_begin0          #     jumps to .Ltmp370
	.byte	3                               #   On action: 2
	.word	.Ltmp369-.Lfunc_begin0          # >> Call Site 114 <<
	.word	.Ltmp373-.Ltmp369               #   Call between .Ltmp369 and .Ltmp373
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp373-.Lfunc_begin0          # >> Call Site 115 <<
	.word	.Ltmp374-.Ltmp373               #   Call between .Ltmp373 and .Ltmp374
	.word	.Ltmp375-.Lfunc_begin0          #     jumps to .Ltmp375
	.byte	3                               #   On action: 2
	.word	.Ltmp376-.Lfunc_begin0          # >> Call Site 116 <<
	.word	.Ltmp377-.Ltmp376               #   Call between .Ltmp376 and .Ltmp377
	.word	.Ltmp378-.Lfunc_begin0          #     jumps to .Ltmp378
	.byte	3                               #   On action: 2
	.word	.Ltmp381-.Lfunc_begin0          # >> Call Site 117 <<
	.word	.Ltmp382-.Ltmp381               #   Call between .Ltmp381 and .Ltmp382
	.word	.Ltmp383-.Lfunc_begin0          #     jumps to .Ltmp383
	.byte	3                               #   On action: 2
	.word	.Ltmp384-.Lfunc_begin0          # >> Call Site 118 <<
	.word	.Ltmp385-.Ltmp384               #   Call between .Ltmp384 and .Ltmp385
	.word	.Ltmp386-.Lfunc_begin0          #     jumps to .Ltmp386
	.byte	3                               #   On action: 2
	.word	.Ltmp387-.Lfunc_begin0          # >> Call Site 119 <<
	.word	.Ltmp388-.Ltmp387               #   Call between .Ltmp387 and .Ltmp388
	.word	.Ltmp389-.Lfunc_begin0          #     jumps to .Ltmp389
	.byte	3                               #   On action: 2
	.word	.Ltmp393-.Lfunc_begin0          # >> Call Site 120 <<
	.word	.Ltmp394-.Ltmp393               #   Call between .Ltmp393 and .Ltmp394
	.word	.Ltmp395-.Lfunc_begin0          #     jumps to .Ltmp395
	.byte	0                               #   On action: cleanup
	.word	.Ltmp396-.Lfunc_begin0          # >> Call Site 121 <<
	.word	.Ltmp397-.Ltmp396               #   Call between .Ltmp396 and .Ltmp397
	.word	.Ltmp398-.Lfunc_begin0          #     jumps to .Ltmp398
	.byte	0                               #   On action: cleanup
	.word	.Ltmp399-.Lfunc_begin0          # >> Call Site 122 <<
	.word	.Ltmp402-.Ltmp399               #   Call between .Ltmp399 and .Ltmp402
	.word	.Ltmp403-.Lfunc_begin0          #     jumps to .Ltmp403
	.byte	0                               #   On action: cleanup
	.word	.Ltmp404-.Lfunc_begin0          # >> Call Site 123 <<
	.word	.Ltmp405-.Ltmp404               #   Call between .Ltmp404 and .Ltmp405
	.word	.Ltmp406-.Lfunc_begin0          #     jumps to .Ltmp406
	.byte	0                               #   On action: cleanup
	.word	.Ltmp407-.Lfunc_begin0          # >> Call Site 124 <<
	.word	.Ltmp408-.Ltmp407               #   Call between .Ltmp407 and .Ltmp408
	.word	.Ltmp409-.Lfunc_begin0          #     jumps to .Ltmp409
	.byte	0                               #   On action: cleanup
	.word	.Ltmp410-.Lfunc_begin0          # >> Call Site 125 <<
	.word	.Ltmp413-.Ltmp410               #   Call between .Ltmp410 and .Ltmp413
	.word	.Ltmp414-.Lfunc_begin0          #     jumps to .Ltmp414
	.byte	0                               #   On action: cleanup
	.word	.Ltmp415-.Lfunc_begin0          # >> Call Site 126 <<
	.word	.Ltmp416-.Ltmp415               #   Call between .Ltmp415 and .Ltmp416
	.word	.Ltmp417-.Lfunc_begin0          #     jumps to .Ltmp417
	.byte	0                               #   On action: cleanup
	.word	.Ltmp418-.Lfunc_begin0          # >> Call Site 127 <<
	.word	.Ltmp419-.Ltmp418               #   Call between .Ltmp418 and .Ltmp419
	.word	.Ltmp420-.Lfunc_begin0          #     jumps to .Ltmp420
	.byte	0                               #   On action: cleanup
	.word	.Ltmp421-.Lfunc_begin0          # >> Call Site 128 <<
	.word	.Ltmp422-.Ltmp421               #   Call between .Ltmp421 and .Ltmp422
	.word	.Ltmp423-.Lfunc_begin0          #     jumps to .Ltmp423
	.byte	0                               #   On action: cleanup
	.word	.Ltmp424-.Lfunc_begin0          # >> Call Site 129 <<
	.word	.Ltmp425-.Ltmp424               #   Call between .Ltmp424 and .Ltmp425
	.word	.Ltmp426-.Lfunc_begin0          #     jumps to .Ltmp426
	.byte	0                               #   On action: cleanup
	.word	.Ltmp427-.Lfunc_begin0          # >> Call Site 130 <<
	.word	.Ltmp428-.Ltmp427               #   Call between .Ltmp427 and .Ltmp428
	.word	.Ltmp429-.Lfunc_begin0          #     jumps to .Ltmp429
	.byte	0                               #   On action: cleanup
	.word	.Ltmp430-.Lfunc_begin0          # >> Call Site 131 <<
	.word	.Ltmp433-.Ltmp430               #   Call between .Ltmp430 and .Ltmp433
	.word	.Ltmp434-.Lfunc_begin0          #     jumps to .Ltmp434
	.byte	0                               #   On action: cleanup
	.word	.Ltmp435-.Lfunc_begin0          # >> Call Site 132 <<
	.word	.Ltmp436-.Ltmp435               #   Call between .Ltmp435 and .Ltmp436
	.word	.Ltmp437-.Lfunc_begin0          #     jumps to .Ltmp437
	.byte	0                               #   On action: cleanup
	.word	.Ltmp438-.Lfunc_begin0          # >> Call Site 133 <<
	.word	.Ltmp439-.Ltmp438               #   Call between .Ltmp438 and .Ltmp439
	.word	.Ltmp440-.Lfunc_begin0          #     jumps to .Ltmp440
	.byte	0                               #   On action: cleanup
	.word	.Ltmp441-.Lfunc_begin0          # >> Call Site 134 <<
	.word	.Ltmp444-.Ltmp441               #   Call between .Ltmp441 and .Ltmp444
	.word	.Ltmp445-.Lfunc_begin0          #     jumps to .Ltmp445
	.byte	0                               #   On action: cleanup
	.word	.Ltmp446-.Lfunc_begin0          # >> Call Site 135 <<
	.word	.Ltmp447-.Ltmp446               #   Call between .Ltmp446 and .Ltmp447
	.word	.Ltmp448-.Lfunc_begin0          #     jumps to .Ltmp448
	.byte	0                               #   On action: cleanup
	.word	.Ltmp449-.Lfunc_begin0          # >> Call Site 136 <<
	.word	.Ltmp450-.Ltmp449               #   Call between .Ltmp449 and .Ltmp450
	.word	.Ltmp451-.Lfunc_begin0          #     jumps to .Ltmp451
	.byte	0                               #   On action: cleanup
	.word	.Ltmp452-.Lfunc_begin0          # >> Call Site 137 <<
	.word	.Ltmp453-.Ltmp452               #   Call between .Ltmp452 and .Ltmp453
	.word	.Ltmp454-.Lfunc_begin0          #     jumps to .Ltmp454
	.byte	0                               #   On action: cleanup
	.word	.Ltmp455-.Lfunc_begin0          # >> Call Site 138 <<
	.word	.Ltmp456-.Ltmp455               #   Call between .Ltmp455 and .Ltmp456
	.word	.Ltmp457-.Lfunc_begin0          #     jumps to .Ltmp457
	.byte	0                               #   On action: cleanup
	.word	.Ltmp458-.Lfunc_begin0          # >> Call Site 139 <<
	.word	.Ltmp459-.Ltmp458               #   Call between .Ltmp458 and .Ltmp459
	.word	.Ltmp460-.Lfunc_begin0          #     jumps to .Ltmp460
	.byte	0                               #   On action: cleanup
	.word	.Ltmp461-.Lfunc_begin0          # >> Call Site 140 <<
	.word	.Ltmp462-.Ltmp461               #   Call between .Ltmp461 and .Ltmp462
	.word	.Ltmp463-.Lfunc_begin0          #     jumps to .Ltmp463
	.byte	0                               #   On action: cleanup
	.word	.Ltmp464-.Lfunc_begin0          # >> Call Site 141 <<
	.word	.Ltmp465-.Ltmp464               #   Call between .Ltmp464 and .Ltmp465
	.word	.Ltmp466-.Lfunc_begin0          #     jumps to .Ltmp466
	.byte	0                               #   On action: cleanup
	.word	.Ltmp467-.Lfunc_begin0          # >> Call Site 142 <<
	.word	.Ltmp468-.Ltmp467               #   Call between .Ltmp467 and .Ltmp468
	.word	.Ltmp469-.Lfunc_begin0          #     jumps to .Ltmp469
	.byte	0                               #   On action: cleanup
	.word	.Ltmp470-.Lfunc_begin0          # >> Call Site 143 <<
	.word	.Ltmp471-.Ltmp470               #   Call between .Ltmp470 and .Ltmp471
	.word	.Ltmp472-.Lfunc_begin0          #     jumps to .Ltmp472
	.byte	0                               #   On action: cleanup
	.word	.Ltmp473-.Lfunc_begin0          # >> Call Site 144 <<
	.word	.Ltmp474-.Ltmp473               #   Call between .Ltmp473 and .Ltmp474
	.word	.Ltmp475-.Lfunc_begin0          #     jumps to .Ltmp475
	.byte	0                               #   On action: cleanup
	.word	.Ltmp476-.Lfunc_begin0          # >> Call Site 145 <<
	.word	.Ltmp477-.Ltmp476               #   Call between .Ltmp476 and .Ltmp477
	.word	.Ltmp478-.Lfunc_begin0          #     jumps to .Ltmp478
	.byte	0                               #   On action: cleanup
	.word	.Ltmp479-.Lfunc_begin0          # >> Call Site 146 <<
	.word	.Ltmp480-.Ltmp479               #   Call between .Ltmp479 and .Ltmp480
	.word	.Ltmp481-.Lfunc_begin0          #     jumps to .Ltmp481
	.byte	0                               #   On action: cleanup
	.word	.Ltmp482-.Lfunc_begin0          # >> Call Site 147 <<
	.word	.Ltmp483-.Ltmp482               #   Call between .Ltmp482 and .Ltmp483
	.word	.Ltmp484-.Lfunc_begin0          #     jumps to .Ltmp484
	.byte	0                               #   On action: cleanup
	.word	.Ltmp485-.Lfunc_begin0          # >> Call Site 148 <<
	.word	.Ltmp486-.Ltmp485               #   Call between .Ltmp485 and .Ltmp486
	.word	.Ltmp487-.Lfunc_begin0          #     jumps to .Ltmp487
	.byte	0                               #   On action: cleanup
	.word	.Ltmp488-.Lfunc_begin0          # >> Call Site 149 <<
	.word	.Ltmp489-.Ltmp488               #   Call between .Ltmp488 and .Ltmp489
	.word	.Ltmp490-.Lfunc_begin0          #     jumps to .Ltmp490
	.byte	0                               #   On action: cleanup
	.word	.Ltmp491-.Lfunc_begin0          # >> Call Site 150 <<
	.word	.Ltmp492-.Ltmp491               #   Call between .Ltmp491 and .Ltmp492
	.word	.Ltmp493-.Lfunc_begin0          #     jumps to .Ltmp493
	.byte	0                               #   On action: cleanup
	.word	.Ltmp494-.Lfunc_begin0          # >> Call Site 151 <<
	.word	.Ltmp495-.Ltmp494               #   Call between .Ltmp494 and .Ltmp495
	.word	.Ltmp496-.Lfunc_begin0          #     jumps to .Ltmp496
	.byte	0                               #   On action: cleanup
	.word	.Ltmp497-.Lfunc_begin0          # >> Call Site 152 <<
	.word	.Ltmp498-.Ltmp497               #   Call between .Ltmp497 and .Ltmp498
	.word	.Ltmp499-.Lfunc_begin0          #     jumps to .Ltmp499
	.byte	0                               #   On action: cleanup
	.word	.Ltmp500-.Lfunc_begin0          # >> Call Site 153 <<
	.word	.Ltmp501-.Ltmp500               #   Call between .Ltmp500 and .Ltmp501
	.word	.Ltmp502-.Lfunc_begin0          #     jumps to .Ltmp502
	.byte	0                               #   On action: cleanup
	.word	.Ltmp503-.Lfunc_begin0          # >> Call Site 154 <<
	.word	.Ltmp504-.Ltmp503               #   Call between .Ltmp503 and .Ltmp504
	.word	.Ltmp505-.Lfunc_begin0          #     jumps to .Ltmp505
	.byte	0                               #   On action: cleanup
	.word	.Ltmp506-.Lfunc_begin0          # >> Call Site 155 <<
	.word	.Ltmp507-.Ltmp506               #   Call between .Ltmp506 and .Ltmp507
	.word	.Ltmp508-.Lfunc_begin0          #     jumps to .Ltmp508
	.byte	0                               #   On action: cleanup
	.word	.Ltmp509-.Lfunc_begin0          # >> Call Site 156 <<
	.word	.Ltmp510-.Ltmp509               #   Call between .Ltmp509 and .Ltmp510
	.word	.Ltmp511-.Lfunc_begin0          #     jumps to .Ltmp511
	.byte	0                               #   On action: cleanup
	.word	.Ltmp512-.Lfunc_begin0          # >> Call Site 157 <<
	.word	.Ltmp513-.Ltmp512               #   Call between .Ltmp512 and .Ltmp513
	.word	.Ltmp514-.Lfunc_begin0          #     jumps to .Ltmp514
	.byte	0                               #   On action: cleanup
	.word	.Ltmp515-.Lfunc_begin0          # >> Call Site 158 <<
	.word	.Ltmp516-.Ltmp515               #   Call between .Ltmp515 and .Ltmp516
	.word	.Ltmp517-.Lfunc_begin0          #     jumps to .Ltmp517
	.byte	0                               #   On action: cleanup
	.word	.Ltmp518-.Lfunc_begin0          # >> Call Site 159 <<
	.word	.Ltmp519-.Ltmp518               #   Call between .Ltmp518 and .Ltmp519
	.word	.Ltmp520-.Lfunc_begin0          #     jumps to .Ltmp520
	.byte	0                               #   On action: cleanup
	.word	.Ltmp521-.Lfunc_begin0          # >> Call Site 160 <<
	.word	.Ltmp522-.Ltmp521               #   Call between .Ltmp521 and .Ltmp522
	.word	.Ltmp523-.Lfunc_begin0          #     jumps to .Ltmp523
	.byte	0                               #   On action: cleanup
	.word	.Ltmp524-.Lfunc_begin0          # >> Call Site 161 <<
	.word	.Ltmp525-.Ltmp524               #   Call between .Ltmp524 and .Ltmp525
	.word	.Ltmp526-.Lfunc_begin0          #     jumps to .Ltmp526
	.byte	0                               #   On action: cleanup
	.word	.Ltmp527-.Lfunc_begin0          # >> Call Site 162 <<
	.word	.Ltmp528-.Ltmp527               #   Call between .Ltmp527 and .Ltmp528
	.word	.Ltmp529-.Lfunc_begin0          #     jumps to .Ltmp529
	.byte	0                               #   On action: cleanup
	.word	.Ltmp530-.Lfunc_begin0          # >> Call Site 163 <<
	.word	.Ltmp531-.Ltmp530               #   Call between .Ltmp530 and .Ltmp531
	.word	.Ltmp532-.Lfunc_begin0          #     jumps to .Ltmp532
	.byte	0                               #   On action: cleanup
	.word	.Ltmp533-.Lfunc_begin0          # >> Call Site 164 <<
	.word	.Ltmp534-.Ltmp533               #   Call between .Ltmp533 and .Ltmp534
	.word	.Ltmp535-.Lfunc_begin0          #     jumps to .Ltmp535
	.byte	0                               #   On action: cleanup
	.word	.Ltmp536-.Lfunc_begin0          # >> Call Site 165 <<
	.word	.Ltmp537-.Ltmp536               #   Call between .Ltmp536 and .Ltmp537
	.word	.Ltmp538-.Lfunc_begin0          #     jumps to .Ltmp538
	.byte	0                               #   On action: cleanup
	.word	.Ltmp539-.Lfunc_begin0          # >> Call Site 166 <<
	.word	.Ltmp540-.Ltmp539               #   Call between .Ltmp539 and .Ltmp540
	.word	.Ltmp541-.Lfunc_begin0          #     jumps to .Ltmp541
	.byte	0                               #   On action: cleanup
	.word	.Ltmp542-.Lfunc_begin0          # >> Call Site 167 <<
	.word	.Ltmp543-.Ltmp542               #   Call between .Ltmp542 and .Ltmp543
	.word	.Ltmp544-.Lfunc_begin0          #     jumps to .Ltmp544
	.byte	0                               #   On action: cleanup
	.word	.Ltmp545-.Lfunc_begin0          # >> Call Site 168 <<
	.word	.Ltmp546-.Ltmp545               #   Call between .Ltmp545 and .Ltmp546
	.word	.Ltmp547-.Lfunc_begin0          #     jumps to .Ltmp547
	.byte	0                               #   On action: cleanup
	.word	.Ltmp548-.Lfunc_begin0          # >> Call Site 169 <<
	.word	.Ltmp549-.Ltmp548               #   Call between .Ltmp548 and .Ltmp549
	.word	.Ltmp550-.Lfunc_begin0          #     jumps to .Ltmp550
	.byte	0                               #   On action: cleanup
	.word	.Ltmp551-.Lfunc_begin0          # >> Call Site 170 <<
	.word	.Ltmp552-.Ltmp551               #   Call between .Ltmp551 and .Ltmp552
	.word	.Ltmp553-.Lfunc_begin0          #     jumps to .Ltmp553
	.byte	0                               #   On action: cleanup
	.word	.Ltmp554-.Lfunc_begin0          # >> Call Site 171 <<
	.word	.Ltmp555-.Ltmp554               #   Call between .Ltmp554 and .Ltmp555
	.word	.Ltmp556-.Lfunc_begin0          #     jumps to .Ltmp556
	.byte	0                               #   On action: cleanup
	.word	.Ltmp557-.Lfunc_begin0          # >> Call Site 172 <<
	.word	.Ltmp558-.Ltmp557               #   Call between .Ltmp557 and .Ltmp558
	.word	.Ltmp559-.Lfunc_begin0          #     jumps to .Ltmp559
	.byte	0                               #   On action: cleanup
	.word	.Ltmp560-.Lfunc_begin0          # >> Call Site 173 <<
	.word	.Ltmp561-.Ltmp560               #   Call between .Ltmp560 and .Ltmp561
	.word	.Ltmp562-.Lfunc_begin0          #     jumps to .Ltmp562
	.byte	0                               #   On action: cleanup
	.word	.Ltmp563-.Lfunc_begin0          # >> Call Site 174 <<
	.word	.Ltmp564-.Ltmp563               #   Call between .Ltmp563 and .Ltmp564
	.word	.Ltmp565-.Lfunc_begin0          #     jumps to .Ltmp565
	.byte	0                               #   On action: cleanup
	.word	.Ltmp566-.Lfunc_begin0          # >> Call Site 175 <<
	.word	.Ltmp567-.Ltmp566               #   Call between .Ltmp566 and .Ltmp567
	.word	.Ltmp568-.Lfunc_begin0          #     jumps to .Ltmp568
	.byte	0                               #   On action: cleanup
	.word	.Ltmp569-.Lfunc_begin0          # >> Call Site 176 <<
	.word	.Ltmp570-.Ltmp569               #   Call between .Ltmp569 and .Ltmp570
	.word	.Ltmp571-.Lfunc_begin0          #     jumps to .Ltmp571
	.byte	0                               #   On action: cleanup
	.word	.Ltmp572-.Lfunc_begin0          # >> Call Site 177 <<
	.word	.Ltmp575-.Ltmp572               #   Call between .Ltmp572 and .Ltmp575
	.word	.Ltmp576-.Lfunc_begin0          #     jumps to .Ltmp576
	.byte	0                               #   On action: cleanup
	.word	.Ltmp577-.Lfunc_begin0          # >> Call Site 178 <<
	.word	.Ltmp578-.Ltmp577               #   Call between .Ltmp577 and .Ltmp578
	.word	.Ltmp579-.Lfunc_begin0          #     jumps to .Ltmp579
	.byte	0                               #   On action: cleanup
	.word	.Ltmp580-.Lfunc_begin0          # >> Call Site 179 <<
	.word	.Ltmp583-.Ltmp580               #   Call between .Ltmp580 and .Ltmp583
	.word	.Ltmp584-.Lfunc_begin0          #     jumps to .Ltmp584
	.byte	0                               #   On action: cleanup
	.word	.Ltmp585-.Lfunc_begin0          # >> Call Site 180 <<
	.word	.Ltmp588-.Ltmp585               #   Call between .Ltmp585 and .Ltmp588
	.word	.Ltmp589-.Lfunc_begin0          #     jumps to .Ltmp589
	.byte	0                               #   On action: cleanup
	.word	.Ltmp590-.Lfunc_begin0          # >> Call Site 181 <<
	.word	.Ltmp591-.Ltmp590               #   Call between .Ltmp590 and .Ltmp591
	.word	.Ltmp592-.Lfunc_begin0          #     jumps to .Ltmp592
	.byte	0                               #   On action: cleanup
	.word	.Ltmp593-.Lfunc_begin0          # >> Call Site 182 <<
	.word	.Ltmp594-.Ltmp593               #   Call between .Ltmp593 and .Ltmp594
	.word	.Ltmp595-.Lfunc_begin0          #     jumps to .Ltmp595
	.byte	0                               #   On action: cleanup
	.word	.Ltmp596-.Lfunc_begin0          # >> Call Site 183 <<
	.word	.Ltmp597-.Ltmp596               #   Call between .Ltmp596 and .Ltmp597
	.word	.Ltmp598-.Lfunc_begin0          #     jumps to .Ltmp598
	.byte	0                               #   On action: cleanup
	.word	.Ltmp599-.Lfunc_begin0          # >> Call Site 184 <<
	.word	.Ltmp602-.Ltmp599               #   Call between .Ltmp599 and .Ltmp602
	.word	.Ltmp603-.Lfunc_begin0          #     jumps to .Ltmp603
	.byte	0                               #   On action: cleanup
	.word	.Ltmp604-.Lfunc_begin0          # >> Call Site 185 <<
	.word	.Ltmp605-.Ltmp604               #   Call between .Ltmp604 and .Ltmp605
	.word	.Ltmp606-.Lfunc_begin0          #     jumps to .Ltmp606
	.byte	0                               #   On action: cleanup
	.word	.Ltmp607-.Lfunc_begin0          # >> Call Site 186 <<
	.word	.Ltmp608-.Ltmp607               #   Call between .Ltmp607 and .Ltmp608
	.word	.Ltmp609-.Lfunc_begin0          #     jumps to .Ltmp609
	.byte	0                               #   On action: cleanup
	.word	.Ltmp610-.Lfunc_begin0          # >> Call Site 187 <<
	.word	.Ltmp613-.Ltmp610               #   Call between .Ltmp610 and .Ltmp613
	.word	.Ltmp614-.Lfunc_begin0          #     jumps to .Ltmp614
	.byte	0                               #   On action: cleanup
	.word	.Ltmp615-.Lfunc_begin0          # >> Call Site 188 <<
	.word	.Ltmp616-.Ltmp615               #   Call between .Ltmp615 and .Ltmp616
	.word	.Ltmp617-.Lfunc_begin0          #     jumps to .Ltmp617
	.byte	0                               #   On action: cleanup
	.word	.Ltmp618-.Lfunc_begin0          # >> Call Site 189 <<
	.word	.Ltmp619-.Ltmp618               #   Call between .Ltmp618 and .Ltmp619
	.word	.Ltmp620-.Lfunc_begin0          #     jumps to .Ltmp620
	.byte	0                               #   On action: cleanup
	.word	.Ltmp621-.Lfunc_begin0          # >> Call Site 190 <<
	.word	.Ltmp626-.Ltmp621               #   Call between .Ltmp621 and .Ltmp626
	.word	.Ltmp627-.Lfunc_begin0          #     jumps to .Ltmp627
	.byte	0                               #   On action: cleanup
	.word	.Ltmp628-.Lfunc_begin0          # >> Call Site 191 <<
	.word	.Ltmp629-.Ltmp628               #   Call between .Ltmp628 and .Ltmp629
	.word	.Ltmp630-.Lfunc_begin0          #     jumps to .Ltmp630
	.byte	0                               #   On action: cleanup
	.word	.Ltmp631-.Lfunc_begin0          # >> Call Site 192 <<
	.word	.Ltmp632-.Ltmp631               #   Call between .Ltmp631 and .Ltmp632
	.word	.Ltmp633-.Lfunc_begin0          #     jumps to .Ltmp633
	.byte	0                               #   On action: cleanup
	.word	.Ltmp634-.Lfunc_begin0          # >> Call Site 193 <<
	.word	.Ltmp647-.Ltmp634               #   Call between .Ltmp634 and .Ltmp647
	.word	.Ltmp648-.Lfunc_begin0          #     jumps to .Ltmp648
	.byte	0                               #   On action: cleanup
	.word	.Ltmp649-.Lfunc_begin0          # >> Call Site 194 <<
	.word	.Ltmp650-.Ltmp649               #   Call between .Ltmp649 and .Ltmp650
	.word	.Ltmp651-.Lfunc_begin0          #     jumps to .Ltmp651
	.byte	0                               #   On action: cleanup
	.word	.Ltmp652-.Lfunc_begin0          # >> Call Site 195 <<
	.word	.Ltmp653-.Ltmp652               #   Call between .Ltmp652 and .Ltmp653
	.word	.Ltmp654-.Lfunc_begin0          #     jumps to .Ltmp654
	.byte	0                               #   On action: cleanup
	.word	.Ltmp675-.Lfunc_begin0          # >> Call Site 196 <<
	.word	.Ltmp676-.Ltmp675               #   Call between .Ltmp675 and .Ltmp676
	.word	.Ltmp677-.Lfunc_begin0          #     jumps to .Ltmp677
	.byte	0                               #   On action: cleanup
	.word	.Ltmp655-.Lfunc_begin0          # >> Call Site 197 <<
	.word	.Ltmp656-.Ltmp655               #   Call between .Ltmp655 and .Ltmp656
	.word	.Ltmp657-.Lfunc_begin0          #     jumps to .Ltmp657
	.byte	0                               #   On action: cleanup
	.word	.Ltmp658-.Lfunc_begin0          # >> Call Site 198 <<
	.word	.Ltmp659-.Ltmp658               #   Call between .Ltmp658 and .Ltmp659
	.word	.Ltmp660-.Lfunc_begin0          #     jumps to .Ltmp660
	.byte	0                               #   On action: cleanup
	.word	.Ltmp661-.Lfunc_begin0          # >> Call Site 199 <<
	.word	.Ltmp662-.Ltmp661               #   Call between .Ltmp661 and .Ltmp662
	.word	.Ltmp663-.Lfunc_begin0          #     jumps to .Ltmp663
	.byte	0                               #   On action: cleanup
	.word	.Ltmp664-.Lfunc_begin0          # >> Call Site 200 <<
	.word	.Ltmp665-.Ltmp664               #   Call between .Ltmp664 and .Ltmp665
	.word	.Ltmp666-.Lfunc_begin0          #     jumps to .Ltmp666
	.byte	0                               #   On action: cleanup
	.word	.Ltmp667-.Lfunc_begin0          # >> Call Site 201 <<
	.word	.Ltmp668-.Ltmp667               #   Call between .Ltmp667 and .Ltmp668
	.word	.Ltmp669-.Lfunc_begin0          #     jumps to .Ltmp669
	.byte	0                               #   On action: cleanup
	.word	.Ltmp668-.Lfunc_begin0          # >> Call Site 202 <<
	.word	.Ltmp670-.Ltmp668               #   Call between .Ltmp668 and .Ltmp670
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp670-.Lfunc_begin0          # >> Call Site 203 <<
	.word	.Ltmp671-.Ltmp670               #   Call between .Ltmp670 and .Ltmp671
	.word	.Ltmp672-.Lfunc_begin0          #     jumps to .Ltmp672
	.byte	0                               #   On action: cleanup
	.word	.Ltmp671-.Lfunc_begin0          # >> Call Site 204 <<
	.word	.Ltmp673-.Ltmp671               #   Call between .Ltmp671 and .Ltmp673
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp673-.Lfunc_begin0          # >> Call Site 205 <<
	.word	.Ltmp674-.Ltmp673               #   Call between .Ltmp673 and .Ltmp674
	.word	.Ltmp677-.Lfunc_begin0          #     jumps to .Ltmp677
	.byte	0                               #   On action: cleanup
	.word	.Ltmp685-.Lfunc_begin0          # >> Call Site 206 <<
	.word	.Ltmp688-.Ltmp685               #   Call between .Ltmp685 and .Ltmp688
	.word	.Ltmp689-.Lfunc_begin0          #     jumps to .Ltmp689
	.byte	0                               #   On action: cleanup
	.word	.Ltmp690-.Lfunc_begin0          # >> Call Site 207 <<
	.word	.Ltmp691-.Ltmp690               #   Call between .Ltmp690 and .Ltmp691
	.word	.Ltmp692-.Lfunc_begin0          #     jumps to .Ltmp692
	.byte	0                               #   On action: cleanup
	.word	.Ltmp693-.Lfunc_begin0          # >> Call Site 208 <<
	.word	.Ltmp694-.Ltmp693               #   Call between .Ltmp693 and .Ltmp694
	.word	.Ltmp695-.Lfunc_begin0          #     jumps to .Ltmp695
	.byte	0                               #   On action: cleanup
	.word	.Ltmp696-.Lfunc_begin0          # >> Call Site 209 <<
	.word	.Ltmp697-.Ltmp696               #   Call between .Ltmp696 and .Ltmp697
	.word	.Ltmp698-.Lfunc_begin0          #     jumps to .Ltmp698
	.byte	0                               #   On action: cleanup
	.word	.Ltmp699-.Lfunc_begin0          # >> Call Site 210 <<
	.word	.Ltmp712-.Ltmp699               #   Call between .Ltmp699 and .Ltmp712
	.word	.Ltmp773-.Lfunc_begin0          #     jumps to .Ltmp773
	.byte	0                               #   On action: cleanup
	.word	.Ltmp713-.Lfunc_begin0          # >> Call Site 211 <<
	.word	.Ltmp714-.Ltmp713               #   Call between .Ltmp713 and .Ltmp714
	.word	.Ltmp715-.Lfunc_begin0          #     jumps to .Ltmp715
	.byte	0                               #   On action: cleanup
	.word	.Ltmp716-.Lfunc_begin0          # >> Call Site 212 <<
	.word	.Ltmp717-.Ltmp716               #   Call between .Ltmp716 and .Ltmp717
	.word	.Ltmp718-.Lfunc_begin0          #     jumps to .Ltmp718
	.byte	0                               #   On action: cleanup
	.word	.Ltmp719-.Lfunc_begin0          # >> Call Site 213 <<
	.word	.Ltmp720-.Ltmp719               #   Call between .Ltmp719 and .Ltmp720
	.word	.Ltmp721-.Lfunc_begin0          #     jumps to .Ltmp721
	.byte	0                               #   On action: cleanup
	.word	.Ltmp722-.Lfunc_begin0          # >> Call Site 214 <<
	.word	.Ltmp725-.Ltmp722               #   Call between .Ltmp722 and .Ltmp725
	.word	.Ltmp726-.Lfunc_begin0          #     jumps to .Ltmp726
	.byte	0                               #   On action: cleanup
	.word	.Ltmp727-.Lfunc_begin0          # >> Call Site 215 <<
	.word	.Ltmp728-.Ltmp727               #   Call between .Ltmp727 and .Ltmp728
	.word	.Ltmp729-.Lfunc_begin0          #     jumps to .Ltmp729
	.byte	0                               #   On action: cleanup
	.word	.Ltmp730-.Lfunc_begin0          # >> Call Site 216 <<
	.word	.Ltmp735-.Ltmp730               #   Call between .Ltmp730 and .Ltmp735
	.word	.Ltmp736-.Lfunc_begin0          #     jumps to .Ltmp736
	.byte	0                               #   On action: cleanup
	.word	.Ltmp737-.Lfunc_begin0          # >> Call Site 217 <<
	.word	.Ltmp738-.Ltmp737               #   Call between .Ltmp737 and .Ltmp738
	.word	.Ltmp739-.Lfunc_begin0          #     jumps to .Ltmp739
	.byte	0                               #   On action: cleanup
	.word	.Ltmp740-.Lfunc_begin0          # >> Call Site 218 <<
	.word	.Ltmp745-.Ltmp740               #   Call between .Ltmp740 and .Ltmp745
	.word	.Ltmp746-.Lfunc_begin0          #     jumps to .Ltmp746
	.byte	0                               #   On action: cleanup
	.word	.Ltmp747-.Lfunc_begin0          # >> Call Site 219 <<
	.word	.Ltmp748-.Ltmp747               #   Call between .Ltmp747 and .Ltmp748
	.word	.Ltmp749-.Lfunc_begin0          #     jumps to .Ltmp749
	.byte	0                               #   On action: cleanup
	.word	.Ltmp750-.Lfunc_begin0          # >> Call Site 220 <<
	.word	.Ltmp755-.Ltmp750               #   Call between .Ltmp750 and .Ltmp755
	.word	.Ltmp756-.Lfunc_begin0          #     jumps to .Ltmp756
	.byte	0                               #   On action: cleanup
	.word	.Ltmp757-.Lfunc_begin0          # >> Call Site 221 <<
	.word	.Ltmp758-.Ltmp757               #   Call between .Ltmp757 and .Ltmp758
	.word	.Ltmp759-.Lfunc_begin0          #     jumps to .Ltmp759
	.byte	0                               #   On action: cleanup
	.word	.Ltmp760-.Lfunc_begin0          # >> Call Site 222 <<
	.word	.Ltmp761-.Ltmp760               #   Call between .Ltmp760 and .Ltmp761
	.word	.Ltmp762-.Lfunc_begin0          #     jumps to .Ltmp762
	.byte	0                               #   On action: cleanup
	.word	.Ltmp763-.Lfunc_begin0          # >> Call Site 223 <<
	.word	.Ltmp772-.Ltmp763               #   Call between .Ltmp763 and .Ltmp772
	.word	.Ltmp773-.Lfunc_begin0          #     jumps to .Ltmp773
	.byte	0                               #   On action: cleanup
	.word	.Ltmp774-.Lfunc_begin0          # >> Call Site 224 <<
	.word	.Ltmp775-.Ltmp774               #   Call between .Ltmp774 and .Ltmp775
	.word	.Ltmp776-.Lfunc_begin0          #     jumps to .Ltmp776
	.byte	0                               #   On action: cleanup
	.word	.Ltmp777-.Lfunc_begin0          # >> Call Site 225 <<
	.word	.Ltmp778-.Ltmp777               #   Call between .Ltmp777 and .Ltmp778
	.word	.Ltmp779-.Lfunc_begin0          #     jumps to .Ltmp779
	.byte	0                               #   On action: cleanup
	.word	.Ltmp780-.Lfunc_begin0          # >> Call Site 226 <<
	.word	.Ltmp781-.Ltmp780               #   Call between .Ltmp780 and .Ltmp781
	.word	.Ltmp782-.Lfunc_begin0          #     jumps to .Ltmp782
	.byte	0                               #   On action: cleanup
	.word	.Ltmp783-.Lfunc_begin0          # >> Call Site 227 <<
	.word	.Ltmp784-.Ltmp783               #   Call between .Ltmp783 and .Ltmp784
	.word	.Ltmp785-.Lfunc_begin0          #     jumps to .Ltmp785
	.byte	0                               #   On action: cleanup
	.word	.Ltmp786-.Lfunc_begin0          # >> Call Site 228 <<
	.word	.Ltmp787-.Ltmp786               #   Call between .Ltmp786 and .Ltmp787
	.word	.Ltmp788-.Lfunc_begin0          #     jumps to .Ltmp788
	.byte	0                               #   On action: cleanup
	.word	.Ltmp789-.Lfunc_begin0          # >> Call Site 229 <<
	.word	.Ltmp790-.Ltmp789               #   Call between .Ltmp789 and .Ltmp790
	.word	.Ltmp791-.Lfunc_begin0          #     jumps to .Ltmp791
	.byte	0                               #   On action: cleanup
	.word	.Ltmp792-.Lfunc_begin0          # >> Call Site 230 <<
	.word	.Ltmp795-.Ltmp792               #   Call between .Ltmp792 and .Ltmp795
	.word	.Ltmp796-.Lfunc_begin0          #     jumps to .Ltmp796
	.byte	0                               #   On action: cleanup
	.word	.Ltmp678-.Lfunc_begin0          # >> Call Site 231 <<
	.word	.Ltmp681-.Ltmp678               #   Call between .Ltmp678 and .Ltmp681
	.word	.Ltmp684-.Lfunc_begin0          #     jumps to .Ltmp684
	.byte	0                               #   On action: cleanup
	.word	.Ltmp681-.Lfunc_begin0          # >> Call Site 232 <<
	.word	.Ltmp390-.Ltmp681               #   Call between .Ltmp681 and .Ltmp390
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp390-.Lfunc_begin0          # >> Call Site 233 <<
	.word	.Ltmp391-.Ltmp390               #   Call between .Ltmp390 and .Ltmp391
	.word	.Ltmp392-.Lfunc_begin0          #     jumps to .Ltmp392
	.byte	0                               #   On action: cleanup
	.word	.Ltmp391-.Lfunc_begin0          # >> Call Site 234 <<
	.word	.Ltmp379-.Ltmp391               #   Call between .Ltmp391 and .Ltmp379
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp379-.Lfunc_begin0          # >> Call Site 235 <<
	.word	.Ltmp380-.Ltmp379               #   Call between .Ltmp379 and .Ltmp380
	.word	.Ltmp392-.Lfunc_begin0          #     jumps to .Ltmp392
	.byte	0                               #   On action: cleanup
	.word	.Ltmp380-.Lfunc_begin0          # >> Call Site 236 <<
	.word	.Ltmp371-.Ltmp380               #   Call between .Ltmp380 and .Ltmp371
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp371-.Lfunc_begin0          # >> Call Site 237 <<
	.word	.Ltmp372-.Ltmp371               #   Call between .Ltmp371 and .Ltmp372
	.word	.Ltmp392-.Lfunc_begin0          #     jumps to .Ltmp392
	.byte	0                               #   On action: cleanup
	.word	.Ltmp372-.Lfunc_begin0          # >> Call Site 238 <<
	.word	.Ltmp363-.Ltmp372               #   Call between .Ltmp372 and .Ltmp363
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp363-.Lfunc_begin0          # >> Call Site 239 <<
	.word	.Ltmp364-.Ltmp363               #   Call between .Ltmp363 and .Ltmp364
	.word	.Ltmp392-.Lfunc_begin0          #     jumps to .Ltmp392
	.byte	0                               #   On action: cleanup
	.word	.Ltmp364-.Lfunc_begin0          # >> Call Site 240 <<
	.word	.Ltmp355-.Ltmp364               #   Call between .Ltmp364 and .Ltmp355
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp355-.Lfunc_begin0          # >> Call Site 241 <<
	.word	.Ltmp356-.Ltmp355               #   Call between .Ltmp355 and .Ltmp356
	.word	.Ltmp392-.Lfunc_begin0          #     jumps to .Ltmp392
	.byte	0                               #   On action: cleanup
	.word	.Ltmp356-.Lfunc_begin0          # >> Call Site 242 <<
	.word	.Ltmp344-.Ltmp356               #   Call between .Ltmp356 and .Ltmp344
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp344-.Lfunc_begin0          # >> Call Site 243 <<
	.word	.Ltmp345-.Ltmp344               #   Call between .Ltmp344 and .Ltmp345
	.word	.Ltmp392-.Lfunc_begin0          #     jumps to .Ltmp392
	.byte	0                               #   On action: cleanup
	.word	.Ltmp345-.Lfunc_begin0          # >> Call Site 244 <<
	.word	.Lfunc_end0-.Ltmp345            #   Call between .Ltmp345 and .Lfunc_end0
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end0:
	.byte	0                               # >> Action Record 1 <<
                                        #   Cleanup
	.byte	0                               #   No further actions
	.byte	1                               # >> Action Record 2 <<
                                        #   Catch TypeInfo 1
	.byte	125                             #   Continue to action 1
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
.Ltmp1027:                              # TypeInfo 1
	.word	.L_ZTINSt10filesystem7__cxx1116filesystem_errorE.DW.stub-.Ltmp1027
.Lttbase0:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE # -- Begin function _ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE
	.p2align	1
	.type	_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE: # @_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception1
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
	mv	s3, a0
	mv	a0, a1
	call	strlen
	mv	s1, a0
	addi	s4, s3, 8
	li	a0, 16
	sw	s4, 0(s3)
	mv	s0, s4
	bltu	s1, a0, .LBB1_4
# %bb.1:
	bltz	s1, .LBB1_12
# %bb.2:
	addi	a0, s1, 1
	bltz	a0, .LBB1_11
# %bb.3:
	call	_Znwj
	mv	s0, a0
	sw	a0, 0(s3)
	sw	s1, 8(s3)
.LBB1_4:
	beqz	s1, .LBB1_8
# %bb.5:
	li	a0, 1
	bne	s1, a0, .LBB1_7
# %bb.6:
	lbu	a0, 0(s2)
	sb	a0, 0(s0)
	j	.LBB1_8
.LBB1_7:
	mv	a0, s0
	mv	a1, s2
	mv	a2, s1
	call	memcpy
.LBB1_8:
	sw	s1, 4(s3)
	add	s0, s0, s1
	sb	zero, 0(s0)
	addi	s1, s3, 24
.Ltmp797:
	mv	a0, s1
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp798:
# %bb.9:
.Ltmp800:
	mv	a0, s3
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp801:
# %bb.10:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB1_11:
	call	_ZSt17__throw_bad_allocv
.LBB1_12:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.LBB1_13:
.Ltmp802:
	lw	a1, 0(s1)
	mv	s2, a0
	beqz	a1, .LBB1_15
# %bb.14:
	mv	a0, s1
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB1_15:
	sw	zero, 0(s1)
	j	.LBB1_17
.LBB1_16:
.Ltmp799:
	mv	s2, a0
.LBB1_17:
	lw	a0, 0(s3)
	beq	a0, s4, .LBB1_19
# %bb.18:
	call	_ZdlPv
.LBB1_19:
	mv	a0, s2
	call	_Unwind_Resume
.Lfunc_end1:
	.size	_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE, .Lfunc_end1-_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table1:
.Lexception1:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.word	.Lfunc_begin1-.Lfunc_begin1     # >> Call Site 1 <<
	.word	.Ltmp797-.Lfunc_begin1          #   Call between .Lfunc_begin1 and .Ltmp797
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp797-.Lfunc_begin1          # >> Call Site 2 <<
	.word	.Ltmp798-.Ltmp797               #   Call between .Ltmp797 and .Ltmp798
	.word	.Ltmp799-.Lfunc_begin1          #     jumps to .Ltmp799
	.byte	0                               #   On action: cleanup
	.word	.Ltmp800-.Lfunc_begin1          # >> Call Site 3 <<
	.word	.Ltmp801-.Ltmp800               #   Call between .Ltmp800 and .Ltmp801
	.word	.Ltmp802-.Lfunc_begin1          #     jumps to .Ltmp802
	.byte	0                               #   On action: cleanup
	.word	.Ltmp801-.Lfunc_begin1          # >> Call Site 4 <<
	.word	.Lfunc_end1-.Ltmp801            #   Call between .Ltmp801 and .Lfunc_end1
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end1:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathD2Ev,"axG",@progbits,_ZNSt10filesystem7__cxx114pathD2Ev,comdat
	.weak	_ZNSt10filesystem7__cxx114pathD2Ev # -- Begin function _ZNSt10filesystem7__cxx114pathD2Ev
	.p2align	1
	.type	_ZNSt10filesystem7__cxx114pathD2Ev,@function
_ZNSt10filesystem7__cxx114pathD2Ev:     # @_ZNSt10filesystem7__cxx114pathD2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a1, 24(a0)
	beqz	a1, .LBB2_2
# %bb.1:
	addi	a0, s0, 24
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB2_2:
	lw	a0, 0(s0)
	addi	a1, s0, 8
	sw	zero, 24(s0)
	beq	a0, a1, .LBB2_4
# %bb.3:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB2_4:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end2:
	.size	_ZNSt10filesystem7__cxx114pathD2Ev, .Lfunc_end2-_ZNSt10filesystem7__cxx114pathD2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE # -- Begin function _ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
	.p2align	1
	.type	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE: # @_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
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
	mv	s2, a1
	mv	s3, a0
	mv	a0, a1
	call	strlen
	mv	s1, a0
	addi	s4, s3, 8
	li	a0, 16
	sw	s4, 0(s3)
	mv	s0, s4
	bltu	s1, a0, .LBB3_4
# %bb.1:
	bltz	s1, .LBB3_12
# %bb.2:
	addi	a0, s1, 1
	bltz	a0, .LBB3_11
# %bb.3:
	call	_Znwj
	mv	s0, a0
	sw	a0, 0(s3)
	sw	s1, 8(s3)
.LBB3_4:
	beqz	s1, .LBB3_8
# %bb.5:
	li	a0, 1
	bne	s1, a0, .LBB3_7
# %bb.6:
	lbu	a0, 0(s2)
	sb	a0, 0(s0)
	j	.LBB3_8
.LBB3_7:
	mv	a0, s0
	mv	a1, s2
	mv	a2, s1
	call	memcpy
.LBB3_8:
	sw	s1, 4(s3)
	add	s0, s0, s1
	sb	zero, 0(s0)
	addi	s1, s3, 24
.Ltmp803:
	mv	a0, s1
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp804:
# %bb.9:
.Ltmp806:
	mv	a0, s3
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp807:
# %bb.10:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB3_11:
	call	_ZSt17__throw_bad_allocv
.LBB3_12:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.LBB3_13:
.Ltmp808:
	lw	a1, 0(s1)
	mv	s2, a0
	beqz	a1, .LBB3_15
# %bb.14:
	mv	a0, s1
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB3_15:
	sw	zero, 0(s1)
	j	.LBB3_17
.LBB3_16:
.Ltmp805:
	mv	s2, a0
.LBB3_17:
	lw	a0, 0(s3)
	beq	a0, s4, .LBB3_19
# %bb.18:
	call	_ZdlPv
.LBB3_19:
	mv	a0, s2
	call	_Unwind_Resume
.Lfunc_end3:
	.size	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE, .Lfunc_end3-_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table3:
.Lexception2:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.word	.Lfunc_begin2-.Lfunc_begin2     # >> Call Site 1 <<
	.word	.Ltmp803-.Lfunc_begin2          #   Call between .Lfunc_begin2 and .Ltmp803
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp803-.Lfunc_begin2          # >> Call Site 2 <<
	.word	.Ltmp804-.Ltmp803               #   Call between .Ltmp803 and .Ltmp804
	.word	.Ltmp805-.Lfunc_begin2          #     jumps to .Ltmp805
	.byte	0                               #   On action: cleanup
	.word	.Ltmp806-.Lfunc_begin2          # >> Call Site 3 <<
	.word	.Ltmp807-.Ltmp806               #   Call between .Ltmp806 and .Ltmp807
	.word	.Ltmp808-.Lfunc_begin2          #     jumps to .Ltmp808
	.byte	0                               #   On action: cleanup
	.word	.Ltmp807-.Lfunc_begin2          # >> Call Site 4 <<
	.word	.Lfunc_end3-.Ltmp807            #   Call between .Ltmp807 and .Lfunc_end3
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end2:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,"axG",@progbits,_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,comdat
	.weak	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE # -- Begin function _ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
	.p2align	1
	.type	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,@function
_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE: # @_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception3
# %bb.0:
	addi	sp, sp, -64
	.cfi_def_cfa_offset 64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	sw	s4, 40(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	lw	s3, 0(a1)
	lw	s1, 4(a1)
	mv	s2, a0
	addi	s4, sp, 16
	sw	s4, 8(sp)
	bnez	s3, .LBB4_2
# %bb.1:
	bnez	s1, .LBB4_15
.LBB4_2:
	li	a0, 16
	mv	s0, s4
	bltu	s1, a0, .LBB4_6
# %bb.3:
	bltz	s1, .LBB4_16
# %bb.4:
	addi	a0, s1, 1
	bltz	a0, .LBB4_14
# %bb.5:
	call	_Znwj
	mv	s0, a0
	sw	a0, 8(sp)
	sw	s1, 16(sp)
.LBB4_6:
	beqz	s1, .LBB4_10
# %bb.7:
	li	a0, 1
	bne	s1, a0, .LBB4_9
# %bb.8:
	lbu	a0, 0(s3)
	sb	a0, 0(s0)
	j	.LBB4_10
.LBB4_9:
	mv	a0, s0
	mv	a1, s3
	mv	a2, s1
	call	memcpy
.LBB4_10:
	sw	s1, 12(sp)
	add	s0, s0, s1
	sb	zero, 0(s0)
	addi	a0, sp, 8
	sw	a0, 32(sp)
	lui	a0, 6
	addi	a0, a0, -990
	sw	a0, 36(sp)
.Ltmp809:
	addi	a1, sp, 32
	mv	a0, s2
	call	_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE
.Ltmp810:
# %bb.11:
	lw	a0, 8(sp)
	beq	a0, s4, .LBB4_13
# %bb.12:
	call	_ZdlPv
.LBB4_13:
	mv	a0, s2
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB4_14:
	call	_ZSt17__throw_bad_allocv
.LBB4_15:
	lui	a0, %hi(.L.str.53)
	addi	a0, a0, %lo(.L.str.53)
	call	_ZSt19__throw_logic_errorPKc
.LBB4_16:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.LBB4_17:
.Ltmp811:
	lw	a1, 8(sp)
	mv	s0, a0
	beq	a1, s4, .LBB4_19
# %bb.18:
	mv	a0, a1
	call	_ZdlPv
.LBB4_19:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end4:
	.size	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE, .Lfunc_end4-_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,"aG",@progbits,_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,comdat
	.p2align	2, 0x0
GCC_except_table4:
.Lexception3:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.word	.Lfunc_begin3-.Lfunc_begin3     # >> Call Site 1 <<
	.word	.Ltmp809-.Lfunc_begin3          #   Call between .Lfunc_begin3 and .Ltmp809
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp809-.Lfunc_begin3          # >> Call Site 2 <<
	.word	.Ltmp810-.Ltmp809               #   Call between .Ltmp809 and .Ltmp810
	.word	.Ltmp811-.Lfunc_begin3          #     jumps to .Ltmp811
	.byte	0                               #   On action: cleanup
	.word	.Ltmp810-.Lfunc_begin3          # >> Call Site 3 <<
	.word	.Lfunc_end4-.Ltmp810            #   Call between .Ltmp810 and .Lfunc_end4
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end3:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE # -- Begin function _ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
	.p2align	1
	.type	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE: # @_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception4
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
	mv	s3, a0
	mv	a0, a1
	call	strlen
	mv	s1, a0
	addi	s4, s3, 8
	li	a0, 16
	sw	s4, 0(s3)
	mv	s0, s4
	bltu	s1, a0, .LBB5_4
# %bb.1:
	bltz	s1, .LBB5_12
# %bb.2:
	addi	a0, s1, 1
	bltz	a0, .LBB5_11
# %bb.3:
	call	_Znwj
	mv	s0, a0
	sw	a0, 0(s3)
	sw	s1, 8(s3)
.LBB5_4:
	beqz	s1, .LBB5_8
# %bb.5:
	li	a0, 1
	bne	s1, a0, .LBB5_7
# %bb.6:
	lbu	a0, 0(s2)
	sb	a0, 0(s0)
	j	.LBB5_8
.LBB5_7:
	mv	a0, s0
	mv	a1, s2
	mv	a2, s1
	call	memcpy
.LBB5_8:
	sw	s1, 4(s3)
	add	s0, s0, s1
	sb	zero, 0(s0)
	addi	s1, s3, 24
.Ltmp812:
	mv	a0, s1
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp813:
# %bb.9:
.Ltmp815:
	mv	a0, s3
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp816:
# %bb.10:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB5_11:
	call	_ZSt17__throw_bad_allocv
.LBB5_12:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.LBB5_13:
.Ltmp817:
	lw	a1, 0(s1)
	mv	s2, a0
	beqz	a1, .LBB5_15
# %bb.14:
	mv	a0, s1
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB5_15:
	sw	zero, 0(s1)
	j	.LBB5_17
.LBB5_16:
.Ltmp814:
	mv	s2, a0
.LBB5_17:
	lw	a0, 0(s3)
	beq	a0, s4, .LBB5_19
# %bb.18:
	call	_ZdlPv
.LBB5_19:
	mv	a0, s2
	call	_Unwind_Resume
.Lfunc_end5:
	.size	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE, .Lfunc_end5-_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table5:
.Lexception4:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.word	.Lfunc_begin4-.Lfunc_begin4     # >> Call Site 1 <<
	.word	.Ltmp812-.Lfunc_begin4          #   Call between .Lfunc_begin4 and .Ltmp812
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp812-.Lfunc_begin4          # >> Call Site 2 <<
	.word	.Ltmp813-.Ltmp812               #   Call between .Ltmp812 and .Ltmp813
	.word	.Ltmp814-.Lfunc_begin4          #     jumps to .Ltmp814
	.byte	0                               #   On action: cleanup
	.word	.Ltmp815-.Lfunc_begin4          # >> Call Site 3 <<
	.word	.Ltmp816-.Ltmp815               #   Call between .Ltmp815 and .Ltmp816
	.word	.Ltmp817-.Lfunc_begin4          #     jumps to .Ltmp817
	.byte	0                               #   On action: cleanup
	.word	.Ltmp816-.Lfunc_begin4          # >> Call Site 4 <<
	.word	.Lfunc_end5-.Ltmp816            #   Call between .Ltmp816 and .Lfunc_end5
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end4:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE # -- Begin function _ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
	.p2align	1
	.type	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE: # @_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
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
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	mv	s2, a1
	mv	s3, a0
	mv	a0, a1
	call	strlen
	mv	s1, a0
	addi	s4, s3, 8
	li	a0, 16
	sw	s4, 0(s3)
	mv	s0, s4
	bltu	s1, a0, .LBB6_4
# %bb.1:
	bltz	s1, .LBB6_12
# %bb.2:
	addi	a0, s1, 1
	bltz	a0, .LBB6_11
# %bb.3:
	call	_Znwj
	mv	s0, a0
	sw	a0, 0(s3)
	sw	s1, 8(s3)
.LBB6_4:
	beqz	s1, .LBB6_8
# %bb.5:
	li	a0, 1
	bne	s1, a0, .LBB6_7
# %bb.6:
	lbu	a0, 0(s2)
	sb	a0, 0(s0)
	j	.LBB6_8
.LBB6_7:
	mv	a0, s0
	mv	a1, s2
	mv	a2, s1
	call	memcpy
.LBB6_8:
	sw	s1, 4(s3)
	add	s0, s0, s1
	sb	zero, 0(s0)
	addi	s1, s3, 24
.Ltmp818:
	mv	a0, s1
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp819:
# %bb.9:
.Ltmp821:
	mv	a0, s3
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp822:
# %bb.10:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB6_11:
	call	_ZSt17__throw_bad_allocv
.LBB6_12:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.LBB6_13:
.Ltmp823:
	lw	a1, 0(s1)
	mv	s2, a0
	beqz	a1, .LBB6_15
# %bb.14:
	mv	a0, s1
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB6_15:
	sw	zero, 0(s1)
	j	.LBB6_17
.LBB6_16:
.Ltmp820:
	mv	s2, a0
.LBB6_17:
	lw	a0, 0(s3)
	beq	a0, s4, .LBB6_19
# %bb.18:
	call	_ZdlPv
.LBB6_19:
	mv	a0, s2
	call	_Unwind_Resume
.Lfunc_end6:
	.size	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE, .Lfunc_end6-_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table6:
.Lexception5:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.word	.Lfunc_begin5-.Lfunc_begin5     # >> Call Site 1 <<
	.word	.Ltmp818-.Lfunc_begin5          #   Call between .Lfunc_begin5 and .Ltmp818
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp818-.Lfunc_begin5          # >> Call Site 2 <<
	.word	.Ltmp819-.Ltmp818               #   Call between .Ltmp818 and .Ltmp819
	.word	.Ltmp820-.Lfunc_begin5          #     jumps to .Ltmp820
	.byte	0                               #   On action: cleanup
	.word	.Ltmp821-.Lfunc_begin5          # >> Call Site 3 <<
	.word	.Ltmp822-.Ltmp821               #   Call between .Ltmp821 and .Ltmp822
	.word	.Ltmp823-.Lfunc_begin5          #     jumps to .Ltmp823
	.byte	0                               #   On action: cleanup
	.word	.Ltmp822-.Lfunc_begin5          # >> Call Site 4 <<
	.word	.Lfunc_end6-.Ltmp822            #   Call between .Ltmp822 and .Lfunc_end6
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end5:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE # -- Begin function _ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
	.p2align	1
	.type	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE: # @_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception6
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
	mv	s3, a0
	mv	a0, a1
	call	strlen
	mv	s1, a0
	addi	s4, s3, 8
	li	a0, 16
	sw	s4, 0(s3)
	mv	s0, s4
	bltu	s1, a0, .LBB7_4
# %bb.1:
	bltz	s1, .LBB7_12
# %bb.2:
	addi	a0, s1, 1
	bltz	a0, .LBB7_11
# %bb.3:
	call	_Znwj
	mv	s0, a0
	sw	a0, 0(s3)
	sw	s1, 8(s3)
.LBB7_4:
	beqz	s1, .LBB7_8
# %bb.5:
	li	a0, 1
	bne	s1, a0, .LBB7_7
# %bb.6:
	lbu	a0, 0(s2)
	sb	a0, 0(s0)
	j	.LBB7_8
.LBB7_7:
	mv	a0, s0
	mv	a1, s2
	mv	a2, s1
	call	memcpy
.LBB7_8:
	sw	s1, 4(s3)
	add	s0, s0, s1
	sb	zero, 0(s0)
	addi	s1, s3, 24
.Ltmp824:
	mv	a0, s1
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp825:
# %bb.9:
.Ltmp827:
	mv	a0, s3
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp828:
# %bb.10:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB7_11:
	call	_ZSt17__throw_bad_allocv
.LBB7_12:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.LBB7_13:
.Ltmp829:
	lw	a1, 0(s1)
	mv	s2, a0
	beqz	a1, .LBB7_15
# %bb.14:
	mv	a0, s1
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB7_15:
	sw	zero, 0(s1)
	j	.LBB7_17
.LBB7_16:
.Ltmp826:
	mv	s2, a0
.LBB7_17:
	lw	a0, 0(s3)
	beq	a0, s4, .LBB7_19
# %bb.18:
	call	_ZdlPv
.LBB7_19:
	mv	a0, s2
	call	_Unwind_Resume
.Lfunc_end7:
	.size	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE, .Lfunc_end7-_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table7:
.Lexception6:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.word	.Lfunc_begin6-.Lfunc_begin6     # >> Call Site 1 <<
	.word	.Ltmp824-.Lfunc_begin6          #   Call between .Lfunc_begin6 and .Ltmp824
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp824-.Lfunc_begin6          # >> Call Site 2 <<
	.word	.Ltmp825-.Ltmp824               #   Call between .Ltmp824 and .Ltmp825
	.word	.Ltmp826-.Lfunc_begin6          #     jumps to .Ltmp826
	.byte	0                               #   On action: cleanup
	.word	.Ltmp827-.Lfunc_begin6          # >> Call Site 3 <<
	.word	.Ltmp828-.Ltmp827               #   Call between .Ltmp827 and .Ltmp828
	.word	.Ltmp829-.Lfunc_begin6          #     jumps to .Ltmp829
	.byte	0                               #   On action: cleanup
	.word	.Ltmp828-.Lfunc_begin6          # >> Call Site 4 <<
	.word	.Lfunc_end7-.Ltmp828            #   Call between .Ltmp828 and .Lfunc_end7
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end6:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE # -- Begin function _ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
	.p2align	1
	.type	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE: # @_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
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
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	mv	s2, a1
	mv	s3, a0
	mv	a0, a1
	call	strlen
	mv	s1, a0
	addi	s4, s3, 8
	li	a0, 16
	sw	s4, 0(s3)
	mv	s0, s4
	bltu	s1, a0, .LBB8_4
# %bb.1:
	bltz	s1, .LBB8_12
# %bb.2:
	addi	a0, s1, 1
	bltz	a0, .LBB8_11
# %bb.3:
	call	_Znwj
	mv	s0, a0
	sw	a0, 0(s3)
	sw	s1, 8(s3)
.LBB8_4:
	beqz	s1, .LBB8_8
# %bb.5:
	li	a0, 1
	bne	s1, a0, .LBB8_7
# %bb.6:
	lbu	a0, 0(s2)
	sb	a0, 0(s0)
	j	.LBB8_8
.LBB8_7:
	mv	a0, s0
	mv	a1, s2
	mv	a2, s1
	call	memcpy
.LBB8_8:
	sw	s1, 4(s3)
	add	s0, s0, s1
	sb	zero, 0(s0)
	addi	s1, s3, 24
.Ltmp830:
	mv	a0, s1
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp831:
# %bb.9:
.Ltmp833:
	mv	a0, s3
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp834:
# %bb.10:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB8_11:
	call	_ZSt17__throw_bad_allocv
.LBB8_12:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.LBB8_13:
.Ltmp835:
	lw	a1, 0(s1)
	mv	s2, a0
	beqz	a1, .LBB8_15
# %bb.14:
	mv	a0, s1
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB8_15:
	sw	zero, 0(s1)
	j	.LBB8_17
.LBB8_16:
.Ltmp832:
	mv	s2, a0
.LBB8_17:
	lw	a0, 0(s3)
	beq	a0, s4, .LBB8_19
# %bb.18:
	call	_ZdlPv
.LBB8_19:
	mv	a0, s2
	call	_Unwind_Resume
.Lfunc_end8:
	.size	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE, .Lfunc_end8-_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table8:
.Lexception7:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end7-.Lcst_begin7
.Lcst_begin7:
	.word	.Lfunc_begin7-.Lfunc_begin7     # >> Call Site 1 <<
	.word	.Ltmp830-.Lfunc_begin7          #   Call between .Lfunc_begin7 and .Ltmp830
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp830-.Lfunc_begin7          # >> Call Site 2 <<
	.word	.Ltmp831-.Ltmp830               #   Call between .Ltmp830 and .Ltmp831
	.word	.Ltmp832-.Lfunc_begin7          #     jumps to .Ltmp832
	.byte	0                               #   On action: cleanup
	.word	.Ltmp833-.Lfunc_begin7          # >> Call Site 3 <<
	.word	.Ltmp834-.Ltmp833               #   Call between .Ltmp833 and .Ltmp834
	.word	.Ltmp835-.Lfunc_begin7          #     jumps to .Ltmp835
	.byte	0                               #   On action: cleanup
	.word	.Ltmp834-.Lfunc_begin7          # >> Call Site 4 <<
	.word	.Lfunc_end8-.Ltmp834            #   Call between .Ltmp834 and .Lfunc_end8
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end7:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE # -- Begin function _ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
	.p2align	1
	.type	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE: # @_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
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
	mv	s2, a1
	mv	s3, a0
	mv	a0, a1
	call	strlen
	mv	s1, a0
	addi	s4, s3, 8
	li	a0, 16
	sw	s4, 0(s3)
	mv	s0, s4
	bltu	s1, a0, .LBB9_4
# %bb.1:
	bltz	s1, .LBB9_12
# %bb.2:
	addi	a0, s1, 1
	bltz	a0, .LBB9_11
# %bb.3:
	call	_Znwj
	mv	s0, a0
	sw	a0, 0(s3)
	sw	s1, 8(s3)
.LBB9_4:
	beqz	s1, .LBB9_8
# %bb.5:
	li	a0, 1
	bne	s1, a0, .LBB9_7
# %bb.6:
	lbu	a0, 0(s2)
	sb	a0, 0(s0)
	j	.LBB9_8
.LBB9_7:
	mv	a0, s0
	mv	a1, s2
	mv	a2, s1
	call	memcpy
.LBB9_8:
	sw	s1, 4(s3)
	add	s0, s0, s1
	sb	zero, 0(s0)
	addi	s1, s3, 24
.Ltmp836:
	mv	a0, s1
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp837:
# %bb.9:
.Ltmp839:
	mv	a0, s3
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp840:
# %bb.10:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB9_11:
	call	_ZSt17__throw_bad_allocv
.LBB9_12:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.LBB9_13:
.Ltmp841:
	lw	a1, 0(s1)
	mv	s2, a0
	beqz	a1, .LBB9_15
# %bb.14:
	mv	a0, s1
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB9_15:
	sw	zero, 0(s1)
	j	.LBB9_17
.LBB9_16:
.Ltmp838:
	mv	s2, a0
.LBB9_17:
	lw	a0, 0(s3)
	beq	a0, s4, .LBB9_19
# %bb.18:
	call	_ZdlPv
.LBB9_19:
	mv	a0, s2
	call	_Unwind_Resume
.Lfunc_end9:
	.size	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE, .Lfunc_end9-_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table9:
.Lexception8:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end8-.Lcst_begin8
.Lcst_begin8:
	.word	.Lfunc_begin8-.Lfunc_begin8     # >> Call Site 1 <<
	.word	.Ltmp836-.Lfunc_begin8          #   Call between .Lfunc_begin8 and .Ltmp836
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp836-.Lfunc_begin8          # >> Call Site 2 <<
	.word	.Ltmp837-.Ltmp836               #   Call between .Ltmp836 and .Ltmp837
	.word	.Ltmp838-.Lfunc_begin8          #     jumps to .Ltmp838
	.byte	0                               #   On action: cleanup
	.word	.Ltmp839-.Lfunc_begin8          # >> Call Site 3 <<
	.word	.Ltmp840-.Ltmp839               #   Call between .Ltmp839 and .Ltmp840
	.word	.Ltmp841-.Lfunc_begin8          #     jumps to .Ltmp841
	.byte	0                               #   On action: cleanup
	.word	.Ltmp840-.Lfunc_begin8          # >> Call Site 4 <<
	.word	.Lfunc_end9-.Ltmp840            #   Call between .Ltmp840 and .Lfunc_end9
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end8:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE # -- Begin function _ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
	.p2align	1
	.type	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE: # @_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
.Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception9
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
	mv	s3, a0
	mv	a0, a1
	call	strlen
	mv	s1, a0
	addi	s4, s3, 8
	li	a0, 16
	sw	s4, 0(s3)
	mv	s0, s4
	bltu	s1, a0, .LBB10_4
# %bb.1:
	bltz	s1, .LBB10_12
# %bb.2:
	addi	a0, s1, 1
	bltz	a0, .LBB10_11
# %bb.3:
	call	_Znwj
	mv	s0, a0
	sw	a0, 0(s3)
	sw	s1, 8(s3)
.LBB10_4:
	beqz	s1, .LBB10_8
# %bb.5:
	li	a0, 1
	bne	s1, a0, .LBB10_7
# %bb.6:
	lbu	a0, 0(s2)
	sb	a0, 0(s0)
	j	.LBB10_8
.LBB10_7:
	mv	a0, s0
	mv	a1, s2
	mv	a2, s1
	call	memcpy
.LBB10_8:
	sw	s1, 4(s3)
	add	s0, s0, s1
	sb	zero, 0(s0)
	addi	s1, s3, 24
.Ltmp842:
	mv	a0, s1
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp843:
# %bb.9:
.Ltmp845:
	mv	a0, s3
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp846:
# %bb.10:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB10_11:
	call	_ZSt17__throw_bad_allocv
.LBB10_12:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.LBB10_13:
.Ltmp847:
	lw	a1, 0(s1)
	mv	s2, a0
	beqz	a1, .LBB10_15
# %bb.14:
	mv	a0, s1
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB10_15:
	sw	zero, 0(s1)
	j	.LBB10_17
.LBB10_16:
.Ltmp844:
	mv	s2, a0
.LBB10_17:
	lw	a0, 0(s3)
	beq	a0, s4, .LBB10_19
# %bb.18:
	call	_ZdlPv
.LBB10_19:
	mv	a0, s2
	call	_Unwind_Resume
.Lfunc_end10:
	.size	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE, .Lfunc_end10-_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table10:
.Lexception9:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end9-.Lcst_begin9
.Lcst_begin9:
	.word	.Lfunc_begin9-.Lfunc_begin9     # >> Call Site 1 <<
	.word	.Ltmp842-.Lfunc_begin9          #   Call between .Lfunc_begin9 and .Ltmp842
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp842-.Lfunc_begin9          # >> Call Site 2 <<
	.word	.Ltmp843-.Ltmp842               #   Call between .Ltmp842 and .Ltmp843
	.word	.Ltmp844-.Lfunc_begin9          #     jumps to .Ltmp844
	.byte	0                               #   On action: cleanup
	.word	.Ltmp845-.Lfunc_begin9          # >> Call Site 3 <<
	.word	.Ltmp846-.Ltmp845               #   Call between .Ltmp845 and .Ltmp846
	.word	.Ltmp847-.Lfunc_begin9          #     jumps to .Ltmp847
	.byte	0                               #   On action: cleanup
	.word	.Ltmp846-.Lfunc_begin9          # >> Call Site 4 <<
	.word	.Lfunc_end10-.Ltmp846           #   Call between .Ltmp846 and .Lfunc_end10
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end9:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
	.type	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE,@function
_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE: # @_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
.Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception10
# %bb.0:
	addi	sp, sp, -240
	.cfi_def_cfa_offset 240
	sw	ra, 236(sp)                     # 4-byte Folded Spill
	sw	s0, 232(sp)                     # 4-byte Folded Spill
	sw	s1, 228(sp)                     # 4-byte Folded Spill
	sw	s2, 224(sp)                     # 4-byte Folded Spill
	sw	s3, 220(sp)                     # 4-byte Folded Spill
	sw	s4, 216(sp)                     # 4-byte Folded Spill
	sw	s5, 212(sp)                     # 4-byte Folded Spill
	sw	s6, 208(sp)                     # 4-byte Folded Spill
	sw	s7, 204(sp)                     # 4-byte Folded Spill
	sw	s8, 200(sp)                     # 4-byte Folded Spill
	sw	s9, 196(sp)                     # 4-byte Folded Spill
	sw	s10, 192(sp)                    # 4-byte Folded Spill
	sw	s11, 188(sp)                    # 4-byte Folded Spill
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
	mv	a2, a1
	mv	s3, a0
	sw	zero, 176(sp)
	sw	zero, 180(sp)
	sw	zero, 184(sp)
.Ltmp848:
	addi	a0, sp, 168
	mv	a1, s3
	li	a3, 0
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorC2ERKNS0_4pathENS_17directory_optionsEPSt10error_code
.Ltmp849:
# %bb.1:
	sw	zero, 160(sp)
	sw	zero, 164(sp)
	addi	s7, sp, 96
	addi	s2, sp, 120
	addi	s11, sp, 72
	addi	s8, sp, 44
	addi	s10, sp, 144
	lui	s6, 524288
	addi	s6, s6, -1
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	sw	a0, 8(sp)                       # 4-byte Folded Spill
	li	s4, 3
	li	s5, 32
	lui	a0, %hi(.L.str.56)
	addi	a0, a0, %lo(.L.str.56)
	sw	a0, 4(sp)                       # 4-byte Folded Spill
	j	.LBB11_3
.LBB11_2:                               #   in Loop: Header=BB11_3 Depth=1
.Ltmp883:
	addi	a0, sp, 168
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorppEv
.Ltmp884:
.LBB11_3:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 164(sp)
	lw	a1, 172(sp)
	beq	a1, a0, .LBB11_69
# %bb.4:                                #   in Loop: Header=BB11_3 Depth=1
	addi	a0, sp, 168
	call	_ZNKSt10filesystem7__cxx1128recursive_directory_iterator5depthEv
	mv	a1, a0
	addi	a0, sp, 88
	call	_ZNSt7__cxx119to_stringEi
	lw	a1, 92(sp)
	beq	a1, s6, .LBB11_93
# %bb.5:                                #   in Loop: Header=BB11_3 Depth=1
	lw	a0, 88(sp)
	bne	a0, s7, .LBB11_8
# %bb.6:                                #   in Loop: Header=BB11_3 Depth=1
	li	a2, 15
	addi	s0, a1, 1
	bltu	a2, s0, .LBB11_9
.LBB11_7:                               #   in Loop: Header=BB11_3 Depth=1
	add	a0, a0, a1
	sb	s5, 0(a0)
	j	.LBB11_10
.LBB11_8:                               #   in Loop: Header=BB11_3 Depth=1
	lw	a2, 96(sp)
	addi	s0, a1, 1
	bgeu	a2, s0, .LBB11_7
.LBB11_9:                               #   in Loop: Header=BB11_3 Depth=1
.Ltmp851:
	addi	a0, sp, 88
	li	a4, 1
	li	a2, 0
	lw	a3, 8(sp)                       # 4-byte Folded Reload
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
.Ltmp852:
.LBB11_10:                              #   in Loop: Header=BB11_3 Depth=1
	lw	a0, 88(sp)
	sw	s0, 92(sp)
	add	a0, a0, s0
	sb	zero, 0(a0)
	lw	a0, 88(sp)
	sw	s2, 112(sp)
	beq	a0, s7, .LBB11_12
# %bb.11:                               #   in Loop: Header=BB11_3 Depth=1
	lw	a1, 96(sp)
	lw	s0, 92(sp)
	sw	a0, 112(sp)
	sw	a1, 120(sp)
	j	.LBB11_13
.LBB11_12:                              #   in Loop: Header=BB11_3 Depth=1
	lw	s0, 92(sp)
	addi	a2, s0, 1
	mv	a0, s2
	mv	a1, s7
	call	memcpy
.LBB11_13:                              #   in Loop: Header=BB11_3 Depth=1
	sw	s0, 116(sp)
	sw	s7, 88(sp)
	sw	zero, 92(sp)
	sb	zero, 96(sp)
	addi	a0, sp, 168
	call	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
	mv	a1, a0
.Ltmp854:
	addi	a0, sp, 36
	mv	a2, s3
	call	_ZNKSt10filesystem7__cxx114path18lexically_relativeERKS1_
.Ltmp855:
# %bb.14:                               #   in Loop: Header=BB11_3 Depth=1
	lw	s9, 36(sp)
	lw	s0, 40(sp)
	sw	s11, 64(sp)
	bnez	s9, .LBB11_16
# %bb.15:                               #   in Loop: Header=BB11_3 Depth=1
	bnez	s0, .LBB11_95
.LBB11_16:                              #   in Loop: Header=BB11_3 Depth=1
	mv	s1, s11
	li	a0, 16
	bltu	s0, a0, .LBB11_21
# %bb.17:                               #   in Loop: Header=BB11_3 Depth=1
	bltz	s0, .LBB11_99
# %bb.18:                               #   in Loop: Header=BB11_3 Depth=1
	addi	a0, s0, 1
	bltz	a0, .LBB11_91
# %bb.19:                               #   in Loop: Header=BB11_3 Depth=1
.Ltmp857:
	call	_Znwj
.Ltmp858:
# %bb.20:                               #   in Loop: Header=BB11_3 Depth=1
	mv	s1, a0
	sw	a0, 64(sp)
	sw	s0, 72(sp)
.LBB11_21:                              #   in Loop: Header=BB11_3 Depth=1
	beqz	s0, .LBB11_25
# %bb.22:                               #   in Loop: Header=BB11_3 Depth=1
	li	a0, 1
	bne	s0, a0, .LBB11_24
# %bb.23:                               #   in Loop: Header=BB11_3 Depth=1
	lbu	a0, 0(s9)
	sb	a0, 0(s1)
	j	.LBB11_25
.LBB11_24:                              #   in Loop: Header=BB11_3 Depth=1
	mv	a0, s1
	mv	a1, s9
	mv	a2, s0
	call	memcpy
.LBB11_25:                              #   in Loop: Header=BB11_3 Depth=1
	sw	s0, 68(sp)
	add	s0, s0, s1
	sb	zero, 0(s0)
.Ltmp860:
	addi	a0, sp, 136
	addi	a1, sp, 112
	addi	a2, sp, 64
	call	_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_
.Ltmp861:
# %bb.26:                               #   in Loop: Header=BB11_3 Depth=1
	lw	a0, 64(sp)
	beq	a0, s11, .LBB11_28
# %bb.27:                               #   in Loop: Header=BB11_3 Depth=1
	call	_ZdlPv
.LBB11_28:                              #   in Loop: Header=BB11_3 Depth=1
	lw	a1, 60(sp)
	beqz	a1, .LBB11_30
# %bb.29:                               #   in Loop: Header=BB11_3 Depth=1
	addi	a0, sp, 60
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB11_30:                              #   in Loop: Header=BB11_3 Depth=1
	lw	a0, 36(sp)
	sw	zero, 60(sp)
	beq	a0, s8, .LBB11_32
# %bb.31:                               #   in Loop: Header=BB11_3 Depth=1
	call	_ZdlPv
.LBB11_32:                              #   in Loop: Header=BB11_3 Depth=1
	lw	a0, 112(sp)
	beq	a0, s2, .LBB11_34
# %bb.33:                               #   in Loop: Header=BB11_3 Depth=1
	call	_ZdlPv
.LBB11_34:                              #   in Loop: Header=BB11_3 Depth=1
	lw	a0, 88(sp)
	beq	a0, s7, .LBB11_36
# %bb.35:                               #   in Loop: Header=BB11_3 Depth=1
	call	_ZdlPv
.LBB11_36:                              #   in Loop: Header=BB11_3 Depth=1
	addi	a0, sp, 168
	call	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
	mv	a1, a0
	lbu	a0, 28(a0)
	bnez	a0, .LBB11_38
# %bb.37:                               #   in Loop: Header=BB11_3 Depth=1
.Ltmp863:
	mv	a0, a1
	call	_ZNSt10filesystem14symlink_statusERKNS_7__cxx114pathE
.Ltmp864:
.LBB11_38:                              #   in Loop: Header=BB11_3 Depth=1
	andi	a0, a0, 255
	bne	a0, s4, .LBB11_40
# %bb.39:                               #   in Loop: Header=BB11_3 Depth=1
	li	s0, 0
	sw	s8, 36(sp)
	sb	s5, 0(s8)
	li	a0, 108
	sb	a0, 1(s8)
	li	a0, 105
	sb	a0, 2(s8)
	li	a0, 110
	sb	a0, 3(s8)
	li	a0, 107
	sb	a0, 4(s8)
	li	a4, 5
	sw	a4, 40(sp)
	sb	zero, 49(sp)
	mv	a3, s8
	j	.LBB11_52
.LBB11_40:                              #   in Loop: Header=BB11_3 Depth=1
	addi	a0, sp, 168
	call	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
	mv	a1, a0
	lbu	a0, 28(a0)
	beq	a0, s4, .LBB11_42
# %bb.41:                               #   in Loop: Header=BB11_3 Depth=1
	bnez	a0, .LBB11_43
.LBB11_42:                              #   in Loop: Header=BB11_3 Depth=1
.Ltmp866:
	mv	a0, a1
	call	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp867:
.LBB11_43:                              #   in Loop: Header=BB11_3 Depth=1
	andi	a0, a0, 255
	li	a1, 2
	bne	a0, a1, .LBB11_45
# %bb.44:                               #   in Loop: Header=BB11_3 Depth=1
	li	s0, 0
	sw	s8, 36(sp)
	sb	s5, 0(s8)
	li	a0, 102
	sb	a0, 1(s8)
	li	a0, 111
	sb	a0, 2(s8)
	li	a0, 108
	sb	a0, 3(s8)
	li	a0, 100
	sb	a0, 4(s8)
	li	a0, 101
	sb	a0, 5(s8)
	li	a0, 114
	sb	a0, 6(s8)
	li	a4, 7
	sw	a4, 40(sp)
	sb	zero, 51(sp)
	mv	a3, s8
	j	.LBB11_52
.LBB11_45:                              #   in Loop: Header=BB11_3 Depth=1
	addi	a0, sp, 168
	call	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
.Ltmp869:
	call	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathE
.Ltmp870:
# %bb.46:                               #   in Loop: Header=BB11_3 Depth=1
.Ltmp871:
	mv	a2, a0
	mv	a3, a1
	addi	a0, sp, 12
	mv	a1, a2
	mv	a2, a3
	call	_ZNSt7__cxx119to_stringEy
.Ltmp872:
# %bb.47:                               #   in Loop: Header=BB11_3 Depth=1
.Ltmp874:
	addi	a0, sp, 12
	li	a4, 6
	li	a1, 0
	li	a2, 0
	lw	a3, 4(sp)                       # 4-byte Folded Reload
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp875:
# %bb.48:                               #   in Loop: Header=BB11_3 Depth=1
	sw	s8, 36(sp)
	lw	a1, 0(a0)
	addi	s0, a0, 8
	beq	a1, s0, .LBB11_50
# %bb.49:                               #   in Loop: Header=BB11_3 Depth=1
	lw	a2, 8(a0)
	sw	a2, 44(sp)
	lw	s1, 4(a0)
	sw	a1, 36(sp)
	j	.LBB11_51
.LBB11_50:                              #   in Loop: Header=BB11_3 Depth=1
	lw	s1, 4(a0)
	addi	a2, s1, 1
	mv	s9, a0
	mv	a0, s8
	call	memcpy
	mv	a0, s9
.LBB11_51:                              #   in Loop: Header=BB11_3 Depth=1
	sw	s1, 40(sp)
	sw	s0, 0(a0)
	sw	zero, 4(a0)
	lw	a3, 36(sp)
	lw	a4, 40(sp)
	sb	zero, 8(a0)
	li	s0, 1
.LBB11_52:                              #   in Loop: Header=BB11_3 Depth=1
	lw	a1, 140(sp)
	xor	a0, a1, s6
	bltu	a0, a4, .LBB11_97
# %bb.53:                               #   in Loop: Header=BB11_3 Depth=1
	lw	a0, 136(sp)
	bne	a0, s10, .LBB11_58
# %bb.54:                               #   in Loop: Header=BB11_3 Depth=1
	li	a2, 15
	add	s1, a1, a4
	bltu	a2, s1, .LBB11_59
.LBB11_55:                              #   in Loop: Header=BB11_3 Depth=1
	beqz	a4, .LBB11_61
# %bb.56:                               #   in Loop: Header=BB11_3 Depth=1
	add	a0, a0, a1
	li	a1, 1
	bne	a4, a1, .LBB11_60
# %bb.57:                               #   in Loop: Header=BB11_3 Depth=1
	lbu	a1, 0(a3)
	sb	a1, 0(a0)
	j	.LBB11_61
.LBB11_58:                              #   in Loop: Header=BB11_3 Depth=1
	lw	a2, 144(sp)
	add	s1, a1, a4
	bgeu	a2, s1, .LBB11_55
.LBB11_59:                              #   in Loop: Header=BB11_3 Depth=1
.Ltmp877:
	addi	a0, sp, 136
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
.Ltmp878:
	j	.LBB11_61
.LBB11_60:                              #   in Loop: Header=BB11_3 Depth=1
	mv	a1, a3
	mv	a2, a4
	call	memcpy
.LBB11_61:                              #   in Loop: Header=BB11_3 Depth=1
	lw	a0, 136(sp)
	sw	s1, 140(sp)
	add	a0, a0, s1
	sb	zero, 0(a0)
	lw	a0, 36(sp)
	beq	a0, s8, .LBB11_63
# %bb.62:                               #   in Loop: Header=BB11_3 Depth=1
	call	_ZdlPv
.LBB11_63:                              #   in Loop: Header=BB11_3 Depth=1
	beqz	s0, .LBB11_66
# %bb.64:                               #   in Loop: Header=BB11_3 Depth=1
	lw	a0, 12(sp)
	addi	a1, sp, 20
	beq	a0, a1, .LBB11_66
# %bb.65:                               #   in Loop: Header=BB11_3 Depth=1
	call	_ZdlPv
.LBB11_66:                              #   in Loop: Header=BB11_3 Depth=1
.Ltmp880:
	addi	a0, sp, 176
	addi	a1, sp, 136
	call	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_
.Ltmp881:
# %bb.67:                               #   in Loop: Header=BB11_3 Depth=1
	lw	a0, 136(sp)
	beq	a0, s10, .LBB11_2
# %bb.68:                               #   in Loop: Header=BB11_3 Depth=1
	call	_ZdlPv
	j	.LBB11_2
.LBB11_69:
	addi	a0, sp, 160
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	addi	a0, sp, 168
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	lw	s2, 176(sp)
	lw	s3, 180(sp)
	beq	s2, s3, .LBB11_81
# %bb.70:
	sub	s0, s3, s2
	srai	a0, s0, 3
	lui	a1, 699051
	addi	a1, a1, -1365
	mul	a0, a0, a1
	beqz	a0, .LBB11_72
# %bb.71:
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
	j	.LBB11_73
.LBB11_72:
	li	a0, 32
.LBB11_73:
	slli	a0, a0, 1
	li	a2, 62
	sub	a2, a2, a0
.Ltmp899:
	mv	a0, s2
	mv	a1, s3
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
.Ltmp900:
# %bb.74:
	li	a0, 385
	blt	s0, a0, .LBB11_80
# %bb.75:
	addi	s1, s2, 384
.Ltmp903:
	mv	a0, s2
	mv	a1, s1
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
.Ltmp904:
# %bb.76:
	beq	s1, s3, .LBB11_81
# %bb.77:
	addi	s0, s2, 384
.LBB11_78:                              # =>This Inner Loop Header: Depth=1
.Ltmp906:
	mv	a0, s0
	call	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
.Ltmp907:
# %bb.79:                               #   in Loop: Header=BB11_78 Depth=1
	addi	s1, s1, 24
	addi	s0, s0, 24
	bne	s1, s3, .LBB11_78
	j	.LBB11_81
.LBB11_80:
.Ltmp901:
	mv	a0, s2
	mv	a1, s3
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
.Ltmp902:
.LBB11_81:
	lw	s0, 176(sp)
	lw	s1, 180(sp)
	beq	s0, s1, .LBB11_88
.LBB11_82:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	call	puts
	addi	s0, s0, 24
	bne	s0, s1, .LBB11_82
# %bb.83:
	lw	a1, 176(sp)
	lw	s0, 180(sp)
	bne	a1, s0, .LBB11_85
	j	.LBB11_88
.LBB11_84:                              #   in Loop: Header=BB11_85 Depth=1
	addi	a1, s1, 16
	beq	a1, s0, .LBB11_87
.LBB11_85:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(a1)
	addi	s1, a1, 8
	beq	a0, s1, .LBB11_84
# %bb.86:                               #   in Loop: Header=BB11_85 Depth=1
	call	_ZdlPv
	j	.LBB11_84
.LBB11_87:
	lw	s0, 176(sp)
.LBB11_88:
	beqz	s0, .LBB11_90
# %bb.89:
	mv	a0, s0
	call	_ZdlPv
.LBB11_90:
	lw	ra, 236(sp)                     # 4-byte Folded Reload
	lw	s0, 232(sp)                     # 4-byte Folded Reload
	lw	s1, 228(sp)                     # 4-byte Folded Reload
	lw	s2, 224(sp)                     # 4-byte Folded Reload
	lw	s3, 220(sp)                     # 4-byte Folded Reload
	lw	s4, 216(sp)                     # 4-byte Folded Reload
	lw	s5, 212(sp)                     # 4-byte Folded Reload
	lw	s6, 208(sp)                     # 4-byte Folded Reload
	lw	s7, 204(sp)                     # 4-byte Folded Reload
	lw	s8, 200(sp)                     # 4-byte Folded Reload
	lw	s9, 196(sp)                     # 4-byte Folded Reload
	lw	s10, 192(sp)                    # 4-byte Folded Reload
	lw	s11, 188(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 240
	ret
.LBB11_91:
.Ltmp889:
	call	_ZSt17__throw_bad_allocv
.Ltmp890:
# %bb.92:
.LBB11_93:
.Ltmp896:
	lui	a0, %hi(.L.str.60)
	addi	a0, a0, %lo(.L.str.60)
	call	_ZSt20__throw_length_errorPKc
.Ltmp897:
# %bb.94:
.LBB11_95:
.Ltmp893:
	lui	a0, %hi(.L.str.53)
	addi	a0, a0, %lo(.L.str.53)
	call	_ZSt19__throw_logic_errorPKc
.Ltmp894:
# %bb.96:
.LBB11_97:
.Ltmp886:
	lui	a0, %hi(.L.str.60)
	addi	a0, a0, %lo(.L.str.60)
	call	_ZSt20__throw_length_errorPKc
.Ltmp887:
# %bb.98:
.LBB11_99:
.Ltmp891:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.Ltmp892:
# %bb.100:
.LBB11_101:
.Ltmp850:
	j	.LBB11_104
.LBB11_102:
.Ltmp905:
	j	.LBB11_104
.LBB11_103:
.Ltmp908:
.LBB11_104:
	mv	s3, a0
	j	.LBB11_135
.LBB11_105:
.Ltmp876:
	lw	a1, 12(sp)
	mv	s3, a0
	addi	a0, sp, 20
	beq	a1, a0, .LBB11_117
# %bb.106:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB11_117
.LBB11_107:
.Ltmp868:
	j	.LBB11_116
.LBB11_108:
.Ltmp865:
	j	.LBB11_116
.LBB11_109:
.Ltmp859:
	j	.LBB11_128
.LBB11_110:
.Ltmp873:
	j	.LBB11_116
.LBB11_111:
.Ltmp879:
	j	.LBB11_120
.LBB11_112:
.Ltmp853:
	mv	s3, a0
	j	.LBB11_132
.LBB11_113:
.Ltmp862:
	lw	a1, 64(sp)
	mv	s3, a0
	beq	a1, s11, .LBB11_129
# %bb.114:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB11_129
.LBB11_115:
.Ltmp882:
.LBB11_116:
	mv	s3, a0
.LBB11_117:
	lw	a0, 136(sp)
	bne	a0, s10, .LBB11_133
	j	.LBB11_134
.LBB11_118:
.Ltmp885:
	mv	s3, a0
	j	.LBB11_134
.LBB11_119:
.Ltmp888:
.LBB11_120:
	mv	s3, a0
	lw	a0, 36(sp)
	bne	a0, s8, .LBB11_122
# %bb.121:
	beqz	s0, .LBB11_117
	j	.LBB11_123
.LBB11_122:
	call	_ZdlPv
	beqz	s0, .LBB11_117
.LBB11_123:
	lw	a0, 12(sp)
	addi	a1, sp, 20
	beq	a0, a1, .LBB11_117
# %bb.124:
	call	_ZdlPv
	j	.LBB11_117
.LBB11_125:
.Ltmp898:
	mv	s3, a0
	j	.LBB11_132
.LBB11_126:
.Ltmp856:
	mv	s3, a0
	j	.LBB11_130
.LBB11_127:
.Ltmp895:
.LBB11_128:
	mv	s3, a0
.LBB11_129:
	addi	a0, sp, 36
	call	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB11_130:
	lw	a0, 112(sp)
	beq	a0, s2, .LBB11_132
# %bb.131:
	call	_ZdlPv
.LBB11_132:
	lw	a0, 88(sp)
	beq	a0, s7, .LBB11_134
.LBB11_133:
	call	_ZdlPv
.LBB11_134:
	addi	a0, sp, 160
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	addi	a0, sp, 168
	call	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
.LBB11_135:
	addi	a0, sp, 176
	call	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	mv	a0, s3
	call	_Unwind_Resume
.Lfunc_end11:
	.size	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE, .Lfunc_end11-_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table11:
.Lexception10:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end10-.Lcst_begin10
.Lcst_begin10:
	.word	.Ltmp848-.Lfunc_begin10         # >> Call Site 1 <<
	.word	.Ltmp849-.Ltmp848               #   Call between .Ltmp848 and .Ltmp849
	.word	.Ltmp850-.Lfunc_begin10         #     jumps to .Ltmp850
	.byte	0                               #   On action: cleanup
	.word	.Ltmp883-.Lfunc_begin10         # >> Call Site 2 <<
	.word	.Ltmp884-.Ltmp883               #   Call between .Ltmp883 and .Ltmp884
	.word	.Ltmp885-.Lfunc_begin10         #     jumps to .Ltmp885
	.byte	0                               #   On action: cleanup
	.word	.Ltmp851-.Lfunc_begin10         # >> Call Site 3 <<
	.word	.Ltmp852-.Ltmp851               #   Call between .Ltmp851 and .Ltmp852
	.word	.Ltmp853-.Lfunc_begin10         #     jumps to .Ltmp853
	.byte	0                               #   On action: cleanup
	.word	.Ltmp852-.Lfunc_begin10         # >> Call Site 4 <<
	.word	.Ltmp854-.Ltmp852               #   Call between .Ltmp852 and .Ltmp854
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp854-.Lfunc_begin10         # >> Call Site 5 <<
	.word	.Ltmp855-.Ltmp854               #   Call between .Ltmp854 and .Ltmp855
	.word	.Ltmp856-.Lfunc_begin10         #     jumps to .Ltmp856
	.byte	0                               #   On action: cleanup
	.word	.Ltmp857-.Lfunc_begin10         # >> Call Site 6 <<
	.word	.Ltmp858-.Ltmp857               #   Call between .Ltmp857 and .Ltmp858
	.word	.Ltmp859-.Lfunc_begin10         #     jumps to .Ltmp859
	.byte	0                               #   On action: cleanup
	.word	.Ltmp858-.Lfunc_begin10         # >> Call Site 7 <<
	.word	.Ltmp860-.Ltmp858               #   Call between .Ltmp858 and .Ltmp860
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp860-.Lfunc_begin10         # >> Call Site 8 <<
	.word	.Ltmp861-.Ltmp860               #   Call between .Ltmp860 and .Ltmp861
	.word	.Ltmp862-.Lfunc_begin10         #     jumps to .Ltmp862
	.byte	0                               #   On action: cleanup
	.word	.Ltmp863-.Lfunc_begin10         # >> Call Site 9 <<
	.word	.Ltmp864-.Ltmp863               #   Call between .Ltmp863 and .Ltmp864
	.word	.Ltmp865-.Lfunc_begin10         #     jumps to .Ltmp865
	.byte	0                               #   On action: cleanup
	.word	.Ltmp866-.Lfunc_begin10         # >> Call Site 10 <<
	.word	.Ltmp867-.Ltmp866               #   Call between .Ltmp866 and .Ltmp867
	.word	.Ltmp868-.Lfunc_begin10         #     jumps to .Ltmp868
	.byte	0                               #   On action: cleanup
	.word	.Ltmp869-.Lfunc_begin10         # >> Call Site 11 <<
	.word	.Ltmp872-.Ltmp869               #   Call between .Ltmp869 and .Ltmp872
	.word	.Ltmp873-.Lfunc_begin10         #     jumps to .Ltmp873
	.byte	0                               #   On action: cleanup
	.word	.Ltmp874-.Lfunc_begin10         # >> Call Site 12 <<
	.word	.Ltmp875-.Ltmp874               #   Call between .Ltmp874 and .Ltmp875
	.word	.Ltmp876-.Lfunc_begin10         #     jumps to .Ltmp876
	.byte	0                               #   On action: cleanup
	.word	.Ltmp875-.Lfunc_begin10         # >> Call Site 13 <<
	.word	.Ltmp877-.Ltmp875               #   Call between .Ltmp875 and .Ltmp877
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp877-.Lfunc_begin10         # >> Call Site 14 <<
	.word	.Ltmp878-.Ltmp877               #   Call between .Ltmp877 and .Ltmp878
	.word	.Ltmp879-.Lfunc_begin10         #     jumps to .Ltmp879
	.byte	0                               #   On action: cleanup
	.word	.Ltmp878-.Lfunc_begin10         # >> Call Site 15 <<
	.word	.Ltmp880-.Ltmp878               #   Call between .Ltmp878 and .Ltmp880
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp880-.Lfunc_begin10         # >> Call Site 16 <<
	.word	.Ltmp881-.Ltmp880               #   Call between .Ltmp880 and .Ltmp881
	.word	.Ltmp882-.Lfunc_begin10         #     jumps to .Ltmp882
	.byte	0                               #   On action: cleanup
	.word	.Ltmp899-.Lfunc_begin10         # >> Call Site 17 <<
	.word	.Ltmp904-.Ltmp899               #   Call between .Ltmp899 and .Ltmp904
	.word	.Ltmp905-.Lfunc_begin10         #     jumps to .Ltmp905
	.byte	0                               #   On action: cleanup
	.word	.Ltmp906-.Lfunc_begin10         # >> Call Site 18 <<
	.word	.Ltmp907-.Ltmp906               #   Call between .Ltmp906 and .Ltmp907
	.word	.Ltmp908-.Lfunc_begin10         #     jumps to .Ltmp908
	.byte	0                               #   On action: cleanup
	.word	.Ltmp901-.Lfunc_begin10         # >> Call Site 19 <<
	.word	.Ltmp902-.Ltmp901               #   Call between .Ltmp901 and .Ltmp902
	.word	.Ltmp905-.Lfunc_begin10         #     jumps to .Ltmp905
	.byte	0                               #   On action: cleanup
	.word	.Ltmp889-.Lfunc_begin10         # >> Call Site 20 <<
	.word	.Ltmp890-.Ltmp889               #   Call between .Ltmp889 and .Ltmp890
	.word	.Ltmp895-.Lfunc_begin10         #     jumps to .Ltmp895
	.byte	0                               #   On action: cleanup
	.word	.Ltmp896-.Lfunc_begin10         # >> Call Site 21 <<
	.word	.Ltmp897-.Ltmp896               #   Call between .Ltmp896 and .Ltmp897
	.word	.Ltmp898-.Lfunc_begin10         #     jumps to .Ltmp898
	.byte	0                               #   On action: cleanup
	.word	.Ltmp893-.Lfunc_begin10         # >> Call Site 22 <<
	.word	.Ltmp894-.Ltmp893               #   Call between .Ltmp893 and .Ltmp894
	.word	.Ltmp895-.Lfunc_begin10         #     jumps to .Ltmp895
	.byte	0                               #   On action: cleanup
	.word	.Ltmp886-.Lfunc_begin10         # >> Call Site 23 <<
	.word	.Ltmp887-.Ltmp886               #   Call between .Ltmp886 and .Ltmp887
	.word	.Ltmp888-.Lfunc_begin10         #     jumps to .Ltmp888
	.byte	0                               #   On action: cleanup
	.word	.Ltmp891-.Lfunc_begin10         # >> Call Site 24 <<
	.word	.Ltmp892-.Ltmp891               #   Call between .Ltmp891 and .Ltmp892
	.word	.Ltmp895-.Lfunc_begin10         #     jumps to .Ltmp895
	.byte	0                               #   On action: cleanup
	.word	.Ltmp892-.Lfunc_begin10         # >> Call Site 25 <<
	.word	.Lfunc_end11-.Ltmp892           #   Call between .Ltmp892 and .Lfunc_end11
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end10:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE # -- Begin function _ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
	.p2align	1
	.type	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE: # @_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
.Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception11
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
	mv	s3, a0
	mv	a0, a1
	call	strlen
	mv	s1, a0
	addi	s4, s3, 8
	li	a0, 16
	sw	s4, 0(s3)
	mv	s0, s4
	bltu	s1, a0, .LBB12_4
# %bb.1:
	bltz	s1, .LBB12_12
# %bb.2:
	addi	a0, s1, 1
	bltz	a0, .LBB12_11
# %bb.3:
	call	_Znwj
	mv	s0, a0
	sw	a0, 0(s3)
	sw	s1, 8(s3)
.LBB12_4:
	beqz	s1, .LBB12_8
# %bb.5:
	li	a0, 1
	bne	s1, a0, .LBB12_7
# %bb.6:
	lbu	a0, 0(s2)
	sb	a0, 0(s0)
	j	.LBB12_8
.LBB12_7:
	mv	a0, s0
	mv	a1, s2
	mv	a2, s1
	call	memcpy
.LBB12_8:
	sw	s1, 4(s3)
	add	s0, s0, s1
	sb	zero, 0(s0)
	addi	s1, s3, 24
.Ltmp909:
	mv	a0, s1
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp910:
# %bb.9:
.Ltmp912:
	mv	a0, s3
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp913:
# %bb.10:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB12_11:
	call	_ZSt17__throw_bad_allocv
.LBB12_12:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.LBB12_13:
.Ltmp914:
	lw	a1, 0(s1)
	mv	s2, a0
	beqz	a1, .LBB12_15
# %bb.14:
	mv	a0, s1
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB12_15:
	sw	zero, 0(s1)
	j	.LBB12_17
.LBB12_16:
.Ltmp911:
	mv	s2, a0
.LBB12_17:
	lw	a0, 0(s3)
	beq	a0, s4, .LBB12_19
# %bb.18:
	call	_ZdlPv
.LBB12_19:
	mv	a0, s2
	call	_Unwind_Resume
.Lfunc_end12:
	.size	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE, .Lfunc_end12-_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table12:
.Lexception11:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end11-.Lcst_begin11
.Lcst_begin11:
	.word	.Lfunc_begin11-.Lfunc_begin11   # >> Call Site 1 <<
	.word	.Ltmp909-.Lfunc_begin11         #   Call between .Lfunc_begin11 and .Ltmp909
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp909-.Lfunc_begin11         # >> Call Site 2 <<
	.word	.Ltmp910-.Ltmp909               #   Call between .Ltmp909 and .Ltmp910
	.word	.Ltmp911-.Lfunc_begin11         #     jumps to .Ltmp911
	.byte	0                               #   On action: cleanup
	.word	.Ltmp912-.Lfunc_begin11         # >> Call Site 3 <<
	.word	.Ltmp913-.Ltmp912               #   Call between .Ltmp912 and .Ltmp913
	.word	.Ltmp914-.Lfunc_begin11         #     jumps to .Ltmp914
	.byte	0                               #   On action: cleanup
	.word	.Ltmp913-.Lfunc_begin11         # >> Call Site 4 <<
	.word	.Lfunc_end12-.Ltmp913           #   Call between .Ltmp913 and .Lfunc_end12
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end11:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE # -- Begin function _ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
	.p2align	1
	.type	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE: # @_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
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
	mv	s2, a1
	mv	s3, a0
	mv	a0, a1
	call	strlen
	mv	s1, a0
	addi	s4, s3, 8
	li	a0, 16
	sw	s4, 0(s3)
	mv	s0, s4
	bltu	s1, a0, .LBB13_4
# %bb.1:
	bltz	s1, .LBB13_12
# %bb.2:
	addi	a0, s1, 1
	bltz	a0, .LBB13_11
# %bb.3:
	call	_Znwj
	mv	s0, a0
	sw	a0, 0(s3)
	sw	s1, 8(s3)
.LBB13_4:
	beqz	s1, .LBB13_8
# %bb.5:
	li	a0, 1
	bne	s1, a0, .LBB13_7
# %bb.6:
	lbu	a0, 0(s2)
	sb	a0, 0(s0)
	j	.LBB13_8
.LBB13_7:
	mv	a0, s0
	mv	a1, s2
	mv	a2, s1
	call	memcpy
.LBB13_8:
	sw	s1, 4(s3)
	add	s0, s0, s1
	sb	zero, 0(s0)
	addi	s1, s3, 24
.Ltmp915:
	mv	a0, s1
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp916:
# %bb.9:
.Ltmp918:
	mv	a0, s3
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp919:
# %bb.10:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB13_11:
	call	_ZSt17__throw_bad_allocv
.LBB13_12:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.LBB13_13:
.Ltmp920:
	lw	a1, 0(s1)
	mv	s2, a0
	beqz	a1, .LBB13_15
# %bb.14:
	mv	a0, s1
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB13_15:
	sw	zero, 0(s1)
	j	.LBB13_17
.LBB13_16:
.Ltmp917:
	mv	s2, a0
.LBB13_17:
	lw	a0, 0(s3)
	beq	a0, s4, .LBB13_19
# %bb.18:
	call	_ZdlPv
.LBB13_19:
	mv	a0, s2
	call	_Unwind_Resume
.Lfunc_end13:
	.size	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE, .Lfunc_end13-_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table13:
.Lexception12:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end12-.Lcst_begin12
.Lcst_begin12:
	.word	.Lfunc_begin12-.Lfunc_begin12   # >> Call Site 1 <<
	.word	.Ltmp915-.Lfunc_begin12         #   Call between .Lfunc_begin12 and .Ltmp915
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp915-.Lfunc_begin12         # >> Call Site 2 <<
	.word	.Ltmp916-.Ltmp915               #   Call between .Ltmp915 and .Ltmp916
	.word	.Ltmp917-.Lfunc_begin12         #     jumps to .Ltmp917
	.byte	0                               #   On action: cleanup
	.word	.Ltmp918-.Lfunc_begin12         # >> Call Site 3 <<
	.word	.Ltmp919-.Ltmp918               #   Call between .Ltmp918 and .Ltmp919
	.word	.Ltmp920-.Lfunc_begin12         #     jumps to .Ltmp920
	.byte	0                               #   On action: cleanup
	.word	.Ltmp919-.Lfunc_begin12         # >> Call Site 4 <<
	.word	.Lfunc_end13-.Ltmp919           #   Call between .Ltmp919 and .Lfunc_end13
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end12:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE # -- Begin function _ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE
	.p2align	1
	.type	_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE: # @_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE
.Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception13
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
	mv	s3, a0
	mv	a0, a1
	call	strlen
	mv	s1, a0
	addi	s4, s3, 8
	li	a0, 16
	sw	s4, 0(s3)
	mv	s0, s4
	bltu	s1, a0, .LBB14_4
# %bb.1:
	bltz	s1, .LBB14_12
# %bb.2:
	addi	a0, s1, 1
	bltz	a0, .LBB14_11
# %bb.3:
	call	_Znwj
	mv	s0, a0
	sw	a0, 0(s3)
	sw	s1, 8(s3)
.LBB14_4:
	beqz	s1, .LBB14_8
# %bb.5:
	li	a0, 1
	bne	s1, a0, .LBB14_7
# %bb.6:
	lbu	a0, 0(s2)
	sb	a0, 0(s0)
	j	.LBB14_8
.LBB14_7:
	mv	a0, s0
	mv	a1, s2
	mv	a2, s1
	call	memcpy
.LBB14_8:
	sw	s1, 4(s3)
	add	s0, s0, s1
	sb	zero, 0(s0)
	addi	s1, s3, 24
.Ltmp921:
	mv	a0, s1
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp922:
# %bb.9:
.Ltmp924:
	mv	a0, s3
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp925:
# %bb.10:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB14_11:
	call	_ZSt17__throw_bad_allocv
.LBB14_12:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.LBB14_13:
.Ltmp926:
	lw	a1, 0(s1)
	mv	s2, a0
	beqz	a1, .LBB14_15
# %bb.14:
	mv	a0, s1
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB14_15:
	sw	zero, 0(s1)
	j	.LBB14_17
.LBB14_16:
.Ltmp923:
	mv	s2, a0
.LBB14_17:
	lw	a0, 0(s3)
	beq	a0, s4, .LBB14_19
# %bb.18:
	call	_ZdlPv
.LBB14_19:
	mv	a0, s2
	call	_Unwind_Resume
.Lfunc_end14:
	.size	_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE, .Lfunc_end14-_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table14:
.Lexception13:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end13-.Lcst_begin13
.Lcst_begin13:
	.word	.Lfunc_begin13-.Lfunc_begin13   # >> Call Site 1 <<
	.word	.Ltmp921-.Lfunc_begin13         #   Call between .Lfunc_begin13 and .Ltmp921
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp921-.Lfunc_begin13         # >> Call Site 2 <<
	.word	.Ltmp922-.Ltmp921               #   Call between .Ltmp921 and .Ltmp922
	.word	.Ltmp923-.Lfunc_begin13         #     jumps to .Ltmp923
	.byte	0                               #   On action: cleanup
	.word	.Ltmp924-.Lfunc_begin13         # >> Call Site 3 <<
	.word	.Ltmp925-.Ltmp924               #   Call between .Ltmp924 and .Ltmp925
	.word	.Ltmp926-.Lfunc_begin13         #     jumps to .Ltmp926
	.byte	0                               #   On action: cleanup
	.word	.Ltmp925-.Lfunc_begin13         # >> Call Site 4 <<
	.word	.Lfunc_end14-.Ltmp925           #   Call between .Ltmp925 and .Lfunc_end14
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end13:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE # -- Begin function _ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
	.p2align	1
	.type	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE: # @_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
.Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception14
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
	mv	s3, a0
	mv	a0, a1
	call	strlen
	mv	s1, a0
	addi	s4, s3, 8
	li	a0, 16
	sw	s4, 0(s3)
	mv	s0, s4
	bltu	s1, a0, .LBB15_4
# %bb.1:
	bltz	s1, .LBB15_12
# %bb.2:
	addi	a0, s1, 1
	bltz	a0, .LBB15_11
# %bb.3:
	call	_Znwj
	mv	s0, a0
	sw	a0, 0(s3)
	sw	s1, 8(s3)
.LBB15_4:
	beqz	s1, .LBB15_8
# %bb.5:
	li	a0, 1
	bne	s1, a0, .LBB15_7
# %bb.6:
	lbu	a0, 0(s2)
	sb	a0, 0(s0)
	j	.LBB15_8
.LBB15_7:
	mv	a0, s0
	mv	a1, s2
	mv	a2, s1
	call	memcpy
.LBB15_8:
	sw	s1, 4(s3)
	add	s0, s0, s1
	sb	zero, 0(s0)
	addi	s1, s3, 24
.Ltmp927:
	mv	a0, s1
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp928:
# %bb.9:
.Ltmp930:
	mv	a0, s3
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp931:
# %bb.10:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB15_11:
	call	_ZSt17__throw_bad_allocv
.LBB15_12:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.LBB15_13:
.Ltmp932:
	lw	a1, 0(s1)
	mv	s2, a0
	beqz	a1, .LBB15_15
# %bb.14:
	mv	a0, s1
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB15_15:
	sw	zero, 0(s1)
	j	.LBB15_17
.LBB15_16:
.Ltmp929:
	mv	s2, a0
.LBB15_17:
	lw	a0, 0(s3)
	beq	a0, s4, .LBB15_19
# %bb.18:
	call	_ZdlPv
.LBB15_19:
	mv	a0, s2
	call	_Unwind_Resume
.Lfunc_end15:
	.size	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE, .Lfunc_end15-_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table15:
.Lexception14:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end14-.Lcst_begin14
.Lcst_begin14:
	.word	.Lfunc_begin14-.Lfunc_begin14   # >> Call Site 1 <<
	.word	.Ltmp927-.Lfunc_begin14         #   Call between .Lfunc_begin14 and .Ltmp927
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp927-.Lfunc_begin14         # >> Call Site 2 <<
	.word	.Ltmp928-.Ltmp927               #   Call between .Ltmp927 and .Ltmp928
	.word	.Ltmp929-.Lfunc_begin14         #     jumps to .Ltmp929
	.byte	0                               #   On action: cleanup
	.word	.Ltmp930-.Lfunc_begin14         # >> Call Site 3 <<
	.word	.Ltmp931-.Ltmp930               #   Call between .Ltmp930 and .Ltmp931
	.word	.Ltmp932-.Lfunc_begin14         #     jumps to .Ltmp932
	.byte	0                               #   On action: cleanup
	.word	.Ltmp931-.Lfunc_begin14         # >> Call Site 4 <<
	.word	.Lfunc_end15-.Ltmp931           #   Call between .Ltmp931 and .Lfunc_end15
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end14:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem7__cxx1118directory_iteratorD2Ev,"axG",@progbits,_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev,comdat
	.weak	_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev # -- Begin function _ZNSt10filesystem7__cxx1118directory_iteratorD2Ev
	.p2align	1
	.type	_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev,@function
_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev: # @_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	s0, 4(a0)
	beqz	s0, .LBB16_8
# %bb.1:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB16_3
# %bb.2:
	lw	a0, 4(s0)
	addi	a1, a0, -1
	sw	a1, 4(s0)
	li	a1, 1
	beq	a0, a1, .LBB16_4
	j	.LBB16_8
.LBB16_3:
	addi	a0, s0, 4
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	bne	a0, a1, .LBB16_8
.LBB16_4:
	lw	a0, 0(s0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB16_7
# %bb.5:
	lw	a0, 8(s0)
	addi	a1, a0, -1
	sw	a1, 8(s0)
	li	a1, 1
	bne	a0, a1, .LBB16_8
.LBB16_6:
	lw	a0, 0(s0)
	lw	a5, 12(a0)
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	jr	a5
.LBB16_7:
	addi	a0, s0, 8
	li	a1, -1
	amoadd.w.aqrl	a0, a1, (a0)
	li	a1, 1
	beq	a0, a1, .LBB16_6
.LBB16_8:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end16:
	.size	_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev, .Lfunc_end16-_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE # -- Begin function _ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
	.p2align	1
	.type	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE,@function
_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE: # @_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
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
	mv	s2, a1
	mv	s3, a0
	mv	a0, a1
	call	strlen
	mv	s1, a0
	addi	s4, s3, 8
	li	a0, 16
	sw	s4, 0(s3)
	mv	s0, s4
	bltu	s1, a0, .LBB17_4
# %bb.1:
	bltz	s1, .LBB17_12
# %bb.2:
	addi	a0, s1, 1
	bltz	a0, .LBB17_11
# %bb.3:
	call	_Znwj
	mv	s0, a0
	sw	a0, 0(s3)
	sw	s1, 8(s3)
.LBB17_4:
	beqz	s1, .LBB17_8
# %bb.5:
	li	a0, 1
	bne	s1, a0, .LBB17_7
# %bb.6:
	lbu	a0, 0(s2)
	sb	a0, 0(s0)
	j	.LBB17_8
.LBB17_7:
	mv	a0, s0
	mv	a1, s2
	mv	a2, s1
	call	memcpy
.LBB17_8:
	sw	s1, 4(s3)
	add	s0, s0, s1
	sb	zero, 0(s0)
	addi	s1, s3, 24
.Ltmp933:
	mv	a0, s1
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp934:
# %bb.9:
.Ltmp936:
	mv	a0, s3
	call	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp937:
# %bb.10:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB17_11:
	call	_ZSt17__throw_bad_allocv
.LBB17_12:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.LBB17_13:
.Ltmp938:
	lw	a1, 0(s1)
	mv	s2, a0
	beqz	a1, .LBB17_15
# %bb.14:
	mv	a0, s1
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB17_15:
	sw	zero, 0(s1)
	j	.LBB17_17
.LBB17_16:
.Ltmp935:
	mv	s2, a0
.LBB17_17:
	lw	a0, 0(s3)
	beq	a0, s4, .LBB17_19
# %bb.18:
	call	_ZdlPv
.LBB17_19:
	mv	a0, s2
	call	_Unwind_Resume
.Lfunc_end17:
	.size	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE, .Lfunc_end17-_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table17:
.Lexception15:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end15-.Lcst_begin15
.Lcst_begin15:
	.word	.Lfunc_begin15-.Lfunc_begin15   # >> Call Site 1 <<
	.word	.Ltmp933-.Lfunc_begin15         #   Call between .Lfunc_begin15 and .Ltmp933
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp933-.Lfunc_begin15         # >> Call Site 2 <<
	.word	.Ltmp934-.Ltmp933               #   Call between .Ltmp933 and .Ltmp934
	.word	.Ltmp935-.Lfunc_begin15         #     jumps to .Ltmp935
	.byte	0                               #   On action: cleanup
	.word	.Ltmp936-.Lfunc_begin15         # >> Call Site 3 <<
	.word	.Ltmp937-.Ltmp936               #   Call between .Ltmp936 and .Ltmp937
	.word	.Ltmp938-.Lfunc_begin15         #     jumps to .Ltmp938
	.byte	0                               #   On action: cleanup
	.word	.Ltmp937-.Lfunc_begin15         # >> Call Site 4 <<
	.word	.Lfunc_end17-.Ltmp937           #   Call between .Ltmp937 and .Lfunc_end17
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end15:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZL3getRKNSt10filesystem7__cxx114pathE
	.type	_ZL3getRKNSt10filesystem7__cxx114pathE,@function
_ZL3getRKNSt10filesystem7__cxx114pathE: # @_ZL3getRKNSt10filesystem7__cxx114pathE
.Lfunc_begin16:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception16
# %bb.0:
	addi	sp, sp, -304
	.cfi_def_cfa_offset 304
	sw	ra, 300(sp)                     # 4-byte Folded Spill
	sw	s0, 296(sp)                     # 4-byte Folded Spill
	sw	s1, 292(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	lw	a1, 0(a1)
	mv	s0, a0
	addi	a0, sp, 12
	li	a2, 8
	addi	s1, sp, 12
	call	_ZNSt14basic_ifstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode
	lw	a0, 12(sp)
	lw	a0, -12(a0)
	add	a0, a0, s1
	lw	a1, 120(a0)
	addi	a0, s0, 8
	sw	a0, 0(s0)
	sw	zero, 4(s0)
.Ltmp939:
	li	a2, -1
	li	a4, -1
	mv	a0, s0
	li	a3, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag
.Ltmp940:
# %bb.1:
	lui	a0, %hi(_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE)
	addi	a1, a0, %lo(_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE)
	addi	a0, sp, 12
	call	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED2Ev
	addi	a0, sp, 156
	call	_ZNSt8ios_baseD2Ev
	lw	ra, 300(sp)                     # 4-byte Folded Reload
	lw	s0, 296(sp)                     # 4-byte Folded Reload
	lw	s1, 292(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 304
	ret
.LBB18_2:
.Ltmp941:
	mv	s0, a0
	lui	a0, %hi(_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE)
	addi	a1, a0, %lo(_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE)
	addi	a0, sp, 12
	call	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED2Ev
	addi	a0, sp, 156
	call	_ZNSt8ios_baseD2Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end18:
	.size	_ZL3getRKNSt10filesystem7__cxx114pathE, .Lfunc_end18-_ZL3getRKNSt10filesystem7__cxx114pathE
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table18:
.Lexception16:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end16-.Lcst_begin16
.Lcst_begin16:
	.word	.Lfunc_begin16-.Lfunc_begin16   # >> Call Site 1 <<
	.word	.Ltmp939-.Lfunc_begin16         #   Call between .Lfunc_begin16 and .Ltmp939
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp939-.Lfunc_begin16         # >> Call Site 2 <<
	.word	.Ltmp940-.Ltmp939               #   Call between .Ltmp939 and .Ltmp940
	.word	.Ltmp941-.Lfunc_begin16         #     jumps to .Ltmp941
	.byte	0                               #   On action: cleanup
	.word	.Ltmp940-.Lfunc_begin16         # >> Call Site 3 <<
	.word	.Lfunc_end18-.Ltmp940           #   Call between .Ltmp940 and .Lfunc_end18
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end16:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNKSt10filesystem7__cxx114path8filenameEv,"axG",@progbits,_ZNKSt10filesystem7__cxx114path8filenameEv,comdat
	.weak	_ZNKSt10filesystem7__cxx114path8filenameEv # -- Begin function _ZNKSt10filesystem7__cxx114path8filenameEv
	.p2align	1
	.type	_ZNKSt10filesystem7__cxx114path8filenameEv,@function
_ZNKSt10filesystem7__cxx114path8filenameEv: # @_ZNKSt10filesystem7__cxx114path8filenameEv
.Lfunc_begin17:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception17
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	lw	a2, 4(a1)
	beqz	a2, .LBB19_5
# %bb.1:
	lw	a3, 24(a1)
	andi	a3, a3, 3
	li	a4, 3
	beq	a3, a4, .LBB19_12
# %bb.2:
	bnez	a3, .LBB19_13
# %bb.3:
	lw	a4, 0(a1)
	add	a2, a2, a4
	lbu	a2, -1(a2)
	li	a4, 47
	bne	a2, a4, .LBB19_6
# %bb.4:
	addi	a1, a0, 8
	sw	a1, 0(a0)
	sw	zero, 4(a0)
	sb	zero, 8(a0)
	addi	a0, a0, 24
.Ltmp942:
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp943:
	j	.LBB19_14
.LBB19_5:
	addi	a1, a0, 8
	sw	a1, 0(a0)
	sw	zero, 4(a0)
	sb	zero, 8(a0)
	addi	a0, a0, 24
.Ltmp948:
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp949:
	j	.LBB19_14
.LBB19_6:
	bnez	a3, .LBB19_11
# %bb.7:
	mv	s0, a0
	addi	a0, a1, 24
	mv	s1, a1
	call	_ZNKSt10filesystem7__cxx114path5_List3endEv
	lw	a2, 24(s1)
	andi	a2, a2, 3
	beqz	a2, .LBB19_9
# %bb.8:
	mv	a1, s1
	j	.LBB19_10
.LBB19_9:
	snez	a1, a2
	slli	a1, a1, 5
	add	a0, a0, a1
	addi	a1, a0, -32
.LBB19_10:
	mv	a0, s0
.LBB19_11:
	lw	a2, 24(a1)
	andi	a2, a2, 3
	li	a3, 3
	bne	a2, a3, .LBB19_13
.LBB19_12:
	call	_ZNSt10filesystem7__cxx114pathC2ERKS1_
	j	.LBB19_14
.LBB19_13:
	addi	a1, a0, 8
	sw	a1, 0(a0)
	sw	zero, 4(a0)
	sb	zero, 8(a0)
	addi	a0, a0, 24
.Ltmp945:
	call	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp946:
.LBB19_14:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB19_15:
.Ltmp944:
	call	__clang_call_terminate
.LBB19_16:
.Ltmp947:
	call	__clang_call_terminate
.LBB19_17:
.Ltmp950:
	call	__clang_call_terminate
.Lfunc_end19:
	.size	_ZNKSt10filesystem7__cxx114path8filenameEv, .Lfunc_end19-_ZNKSt10filesystem7__cxx114path8filenameEv
	.cfi_endproc
	.section	.gcc_except_table._ZNKSt10filesystem7__cxx114path8filenameEv,"aG",@progbits,_ZNKSt10filesystem7__cxx114path8filenameEv,comdat
	.p2align	2, 0x0
GCC_except_table19:
.Lexception17:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end17-.Lcst_begin17
.Lcst_begin17:
	.word	.Ltmp942-.Lfunc_begin17         # >> Call Site 1 <<
	.word	.Ltmp943-.Ltmp942               #   Call between .Ltmp942 and .Ltmp943
	.word	.Ltmp944-.Lfunc_begin17         #     jumps to .Ltmp944
	.byte	1                               #   On action: 1
	.word	.Ltmp948-.Lfunc_begin17         # >> Call Site 2 <<
	.word	.Ltmp949-.Ltmp948               #   Call between .Ltmp948 and .Ltmp949
	.word	.Ltmp950-.Lfunc_begin17         #     jumps to .Ltmp950
	.byte	1                               #   On action: 1
	.word	.Ltmp949-.Lfunc_begin17         # >> Call Site 3 <<
	.word	.Ltmp945-.Ltmp949               #   Call between .Ltmp949 and .Ltmp945
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp945-.Lfunc_begin17         # >> Call Site 4 <<
	.word	.Ltmp946-.Ltmp945               #   Call between .Ltmp945 and .Ltmp946
	.word	.Ltmp947-.Lfunc_begin17         #     jumps to .Ltmp947
	.byte	1                               #   On action: 1
.Lcst_end17:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase1:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem7__cxx1115directory_entryD2Ev,"axG",@progbits,_ZNSt10filesystem7__cxx1115directory_entryD2Ev,comdat
	.weak	_ZNSt10filesystem7__cxx1115directory_entryD2Ev # -- Begin function _ZNSt10filesystem7__cxx1115directory_entryD2Ev
	.p2align	1
	.type	_ZNSt10filesystem7__cxx1115directory_entryD2Ev,@function
_ZNSt10filesystem7__cxx1115directory_entryD2Ev: # @_ZNSt10filesystem7__cxx1115directory_entryD2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a1, 24(a0)
	beqz	a1, .LBB20_2
# %bb.1:
	addi	a0, s0, 24
	call	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB20_2:
	lw	a0, 0(s0)
	addi	a1, s0, 8
	sw	zero, 24(s0)
	beq	a0, a1, .LBB20_4
# %bb.3:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB20_4:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end20:
	.size	_ZNSt10filesystem7__cxx1115directory_entryD2Ev, .Lfunc_end20-_ZNSt10filesystem7__cxx1115directory_entryD2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,"axG",@progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,comdat
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev # -- Begin function _ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.p2align	1
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,@function
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev: # @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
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
	mv	s2, a0
	lw	a0, 0(a0)
	lw	s1, 4(s2)
	bne	a0, s1, .LBB21_4
# %bb.1:
	beqz	a0, .LBB21_7
.LBB21_2:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB21_3:                               #   in Loop: Header=BB21_4 Depth=1
	addi	a0, s0, 16
	beq	a0, s1, .LBB21_6
.LBB21_4:                               # =>This Inner Loop Header: Depth=1
	lw	a1, 0(a0)
	addi	s0, a0, 8
	beq	a1, s0, .LBB21_3
# %bb.5:                                #   in Loop: Header=BB21_4 Depth=1
	mv	a0, a1
	call	_ZdlPv
	j	.LBB21_3
.LBB21_6:
	lw	a0, 0(s2)
	bnez	a0, .LBB21_2
.LBB21_7:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end21:
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev, .Lfunc_end21-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2ERKS1_,"axG",@progbits,_ZNSt10filesystem7__cxx114pathC2ERKS1_,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2ERKS1_ # -- Begin function _ZNSt10filesystem7__cxx114pathC2ERKS1_
	.p2align	1
	.type	_ZNSt10filesystem7__cxx114pathC2ERKS1_,@function
_ZNSt10filesystem7__cxx114pathC2ERKS1_: # @_ZNSt10filesystem7__cxx114pathC2ERKS1_
.Lfunc_begin18:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception18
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
	mv	s2, a1
	mv	s4, a0
	addi	s5, a0, 8
	sw	s5, 0(a0)
	lw	s1, 4(a1)
	lw	s3, 0(a1)
	li	a0, 16
	mv	s0, s5
	bltu	s1, a0, .LBB22_4
# %bb.1:
	bltz	s1, .LBB22_11
# %bb.2:
	addi	a0, s1, 1
	bltz	a0, .LBB22_10
# %bb.3:
	call	_Znwj
	mv	s0, a0
	sw	a0, 0(s4)
	sw	s1, 8(s4)
.LBB22_4:
	beqz	s1, .LBB22_8
# %bb.5:
	li	a0, 1
	bne	s1, a0, .LBB22_7
# %bb.6:
	lbu	a0, 0(s3)
	sb	a0, 0(s0)
	j	.LBB22_8
.LBB22_7:
	mv	a0, s0
	mv	a1, s3
	mv	a2, s1
	call	memcpy
.LBB22_8:
	sw	s1, 4(s4)
	add	s0, s0, s1
	sb	zero, 0(s0)
	addi	a0, s4, 24
	addi	a1, s2, 24
.Ltmp951:
	call	_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_
.Ltmp952:
# %bb.9:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB22_10:
	call	_ZSt17__throw_bad_allocv
.LBB22_11:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.LBB22_12:
.Ltmp953:
	lw	a1, 0(s4)
	mv	s0, a0
	beq	a1, s5, .LBB22_14
# %bb.13:
	mv	a0, a1
	call	_ZdlPv
.LBB22_14:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end22:
	.size	_ZNSt10filesystem7__cxx114pathC2ERKS1_, .Lfunc_end22-_ZNSt10filesystem7__cxx114pathC2ERKS1_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem7__cxx114pathC2ERKS1_,"aG",@progbits,_ZNSt10filesystem7__cxx114pathC2ERKS1_,comdat
	.p2align	2, 0x0
GCC_except_table22:
.Lexception18:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end18-.Lcst_begin18
.Lcst_begin18:
	.word	.Lfunc_begin18-.Lfunc_begin18   # >> Call Site 1 <<
	.word	.Ltmp951-.Lfunc_begin18         #   Call between .Lfunc_begin18 and .Ltmp951
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp951-.Lfunc_begin18         # >> Call Site 2 <<
	.word	.Ltmp952-.Ltmp951               #   Call between .Ltmp951 and .Ltmp952
	.word	.Ltmp953-.Lfunc_begin18         #     jumps to .Ltmp953
	.byte	0                               #   On action: cleanup
	.word	.Ltmp952-.Lfunc_begin18         # >> Call Site 3 <<
	.word	.Lfunc_end22-.Ltmp952           #   Call between .Ltmp952 and .Lfunc_end22
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end18:
	.p2align	2, 0x0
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
.Lfunc_end23:
	.size	__clang_call_terminate, .Lfunc_end23-__clang_call_terminate
                                        # -- End function
	.section	.text._ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_,"axG",@progbits,_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_,comdat
	.weak	_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_ # -- Begin function _ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_
	.p2align	1
	.type	_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_,@function
_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_: # @_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_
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
	mv	s1, a1
	lw	a5, 4(a1)
	lw	a4, 4(a2)
	lw	a3, 0(a1)
	mv	s2, a0
	addi	s3, a1, 8
	add	s0, a4, a5
	bne	a3, s3, .LBB24_2
# %bb.1:
	li	a0, 15
	lw	a6, 0(a2)
	bltu	a0, s0, .LBB24_3
	j	.LBB24_8
.LBB24_2:
	lw	a0, 8(s1)
	lw	a6, 0(a2)
	bgeu	a0, s0, .LBB24_8
.LBB24_3:
	addi	a1, a2, 8
	bne	a6, a1, .LBB24_7
# %bb.4:
	li	a1, 15
	bltu	a1, s0, .LBB24_8
.LBB24_5:
	mv	a0, a2
	li	a1, 0
	li	a2, 0
	mv	a4, a5
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
	mv	s1, a0
	addi	a0, s2, 8
	sw	a0, 0(s2)
	lw	a1, 0(s1)
	addi	s3, s1, 8
	beq	a1, s3, .LBB24_19
# %bb.6:
	sw	a1, 0(s2)
	lw	a0, 0(s3)
	sw	a0, 8(s2)
	j	.LBB24_20
.LBB24_7:
	lw	a1, 8(a2)
	bgeu	a1, s0, .LBB24_5
.LBB24_8:
	lui	a1, 524288
	addi	a1, a1, -1
	xor	a1, a1, a5
	bltu	a1, a4, .LBB24_22
# %bb.9:
	bgeu	a0, s0, .LBB24_11
# %bb.10:
	mv	a0, s1
	mv	a1, a5
	li	a2, 0
	mv	a3, a6
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	j	.LBB24_15
.LBB24_11:
	beqz	a4, .LBB24_15
# %bb.12:
	li	a1, 1
	add	a0, a3, a5
	bne	a4, a1, .LBB24_14
# %bb.13:
	lbu	a1, 0(a6)
	sb	a1, 0(a0)
	j	.LBB24_15
.LBB24_14:
	mv	a1, a6
	mv	a2, a4
	call	memcpy
.LBB24_15:
	lw	a0, 0(s1)
	sw	s0, 4(s1)
	add	a0, a0, s0
	sb	zero, 0(a0)
	lw	a1, 0(s1)
	addi	s4, s1, 4
	addi	a0, s2, 8
	sw	a0, 0(s2)
	beq	a1, s3, .LBB24_17
# %bb.16:
	lw	a0, 0(s3)
	lw	s0, 0(s4)
	sw	a1, 0(s2)
	sw	a0, 8(s2)
	j	.LBB24_18
.LBB24_17:
	lw	s0, 0(s4)
	addi	a2, s0, 1
	mv	a1, s3
	call	memcpy
.LBB24_18:
	sw	s0, 4(s2)
	j	.LBB24_21
.LBB24_19:
	lw	a2, 4(s1)
	addi	a2, a2, 1
	call	memcpy
.LBB24_20:
	lw	a0, 4(s1)
	addi	s4, s1, 4
	sw	a0, 4(s2)
.LBB24_21:
	sw	s3, 0(s1)
	sw	zero, 0(s4)
	sb	zero, 0(s3)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB24_22:
	lui	a0, %hi(.L.str.60)
	addi	a0, a0, %lo(.L.str.60)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end24:
	.size	_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_, .Lfunc_end24-_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt7__cxx119to_stringEi,"axG",@progbits,_ZNSt7__cxx119to_stringEi,comdat
	.weak	_ZNSt7__cxx119to_stringEi       # -- Begin function _ZNSt7__cxx119to_stringEi
	.p2align	1
	.type	_ZNSt7__cxx119to_stringEi,@function
_ZNSt7__cxx119to_stringEi:              # @_ZNSt7__cxx119to_stringEi
.Lfunc_begin19:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception19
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
	srai	a0, a1, 31
	xor	s0, a1, a0
	sub	s0, s0, a0
	li	a0, 10
	li	s1, 1
	bltu	s0, a0, .LBB25_9
# %bb.1:
	li	s1, 4
	li	a0, 99
	li	a7, 999
	li	a6, 625
	lui	a2, 858993
	addi	a4, a2, 1881
	lui	a2, 24
	addi	a5, a2, 1695
	mv	a2, s0
.LBB25_2:                               # =>This Inner Loop Header: Depth=1
	bgeu	a0, a2, .LBB25_7
# %bb.3:                                #   in Loop: Header=BB25_2 Depth=1
	mv	a3, a2
	bgeu	a7, a2, .LBB25_8
# %bb.4:                                #   in Loop: Header=BB25_2 Depth=1
	srli	a2, a3, 4
	bltu	a2, a6, .LBB25_9
# %bb.5:                                #   in Loop: Header=BB25_2 Depth=1
	mulhu	a2, a3, a4
	srli	a2, a2, 13
	addi	s1, s1, 4
	bltu	a5, a3, .LBB25_2
# %bb.6:
	addi	s1, s1, -3
	j	.LBB25_9
.LBB25_7:
	addi	s1, s1, -2
	j	.LBB25_9
.LBB25_8:
	addi	s1, s1, -1
.LBB25_9:
	srli	s4, a1, 31
	add	s1, s1, s4
	addi	s3, s2, 8
	li	a0, 16
	sw	s3, 0(s2)
	bltu	s1, a0, .LBB25_14
# %bb.10:
	bltz	s1, .LBB25_28
# %bb.11:
	addi	a0, s1, 1
	bltz	a0, .LBB25_26
# %bb.12:
.Ltmp954:
	call	_Znwj
.Ltmp955:
# %bb.13:
	mv	s3, a0
	sw	a0, 0(s2)
	sw	s1, 8(s2)
	j	.LBB25_17
.LBB25_14:
	beqz	s1, .LBB25_18
# %bb.15:
	li	a0, 1
	bne	s1, a0, .LBB25_17
# %bb.16:
	li	a0, 45
	sb	a0, 0(s3)
	j	.LBB25_18
.LBB25_17:
	li	a1, 45
	mv	a0, s3
	mv	a2, s1
	call	memset
.LBB25_18:
	sw	s1, 4(s2)
	add	s3, s3, s1
	sb	zero, 0(s3)
	lw	a6, 0(s2)
	li	a7, 100
	bltu	s0, a7, .LBB25_21
# %bb.19:
	add	a2, s1, a6
	addi	a2, a2, -1
	lui	a3, 335544
	addi	a4, a3, 1311
	lui	a3, %hi(.L__const._ZNSt8__detail18__to_chars_10_implIyEEvPcjT_.__digits)
	addi	a5, a3, %lo(.L__const._ZNSt8__detail18__to_chars_10_implIyEEvPcjT_.__digits)
	li	s1, 624
.LBB25_20:                              # =>This Inner Loop Header: Depth=1
	mulhu	a3, s0, a4
	srli	a3, a3, 5
	mul	a0, a3, a7
	sub	a0, s0, a0
	slli	a0, a0, 1
	add	a0, a0, a5
	lbu	a1, 1(a0)
	sb	a1, 0(a2)
	lbu	a0, 0(a0)
	sb	a0, -1(a2)
	srli	a0, s0, 4
	addi	a2, a2, -2
	mv	s0, a3
	bltu	s1, a0, .LBB25_20
	j	.LBB25_22
.LBB25_21:
	mv	a3, s0
.LBB25_22:
	li	a1, 10
	add	a0, a6, s4
	bltu	a3, a1, .LBB25_24
# %bb.23:
	slli	a3, a3, 1
	lui	a1, %hi(.L__const._ZNSt8__detail18__to_chars_10_implIyEEvPcjT_.__digits)
	addi	a1, a1, %lo(.L__const._ZNSt8__detail18__to_chars_10_implIyEEvPcjT_.__digits)
	add	a1, a1, a3
	lbu	a2, 1(a1)
	sb	a2, 1(a0)
	lbu	a1, 0(a1)
	j	.LBB25_25
.LBB25_24:
	ori	a1, a3, 48
.LBB25_25:
	sb	a1, 0(a0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB25_26:
.Ltmp956:
	call	_ZSt17__throw_bad_allocv
.Ltmp957:
# %bb.27:
.LBB25_28:
.Ltmp958:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.Ltmp959:
# %bb.29:
.LBB25_30:
.Ltmp960:
	call	__clang_call_terminate
.Lfunc_end25:
	.size	_ZNSt7__cxx119to_stringEi, .Lfunc_end25-_ZNSt7__cxx119to_stringEi
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7__cxx119to_stringEi,"aG",@progbits,_ZNSt7__cxx119to_stringEi,comdat
	.p2align	2, 0x0
GCC_except_table25:
.Lexception19:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end19-.Lcst_begin19
.Lcst_begin19:
	.word	.Ltmp954-.Lfunc_begin19         # >> Call Site 1 <<
	.word	.Ltmp955-.Ltmp954               #   Call between .Ltmp954 and .Ltmp955
	.word	.Ltmp960-.Lfunc_begin19         #     jumps to .Ltmp960
	.byte	1                               #   On action: 1
	.word	.Ltmp955-.Lfunc_begin19         # >> Call Site 2 <<
	.word	.Ltmp956-.Ltmp955               #   Call between .Ltmp955 and .Ltmp956
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp956-.Lfunc_begin19         # >> Call Site 3 <<
	.word	.Ltmp959-.Ltmp956               #   Call between .Ltmp956 and .Ltmp959
	.word	.Ltmp960-.Lfunc_begin19         #     jumps to .Ltmp960
	.byte	1                               #   On action: 1
.Lcst_end19:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase2:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt7__cxx119to_stringEy,"axG",@progbits,_ZNSt7__cxx119to_stringEy,comdat
	.weak	_ZNSt7__cxx119to_stringEy       # -- Begin function _ZNSt7__cxx119to_stringEy
	.p2align	1
	.type	_ZNSt7__cxx119to_stringEy,@function
_ZNSt7__cxx119to_stringEy:              # @_ZNSt7__cxx119to_stringEy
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
	mv	s5, a2
	mv	s6, a1
	sltiu	a1, a1, 10
	seqz	s7, a2
	and	a1, s7, a1
	mv	s2, a0
	beqz	a1, .LBB26_3
# %bb.1:
	addi	s4, s2, 8
	sw	s4, 0(s2)
.LBB26_2:
	sb	zero, 0(s4)
	li	s3, 1
	j	.LBB26_18
.LBB26_3:
	li	s3, 4
	lui	a0, 2
	addi	s4, a0, 1808
	lui	a0, 24
	addi	s8, a0, 1695
	mv	s1, s6
	mv	s0, s5
.LBB26_4:                               # =>This Inner Loop Header: Depth=1
	sltiu	a1, s1, 100
	seqz	a0, s0
	and	a1, a1, a0
	bnez	a1, .LBB26_9
# %bb.5:                                #   in Loop: Header=BB26_4 Depth=1
	sltiu	a1, s1, 1000
	and	a0, a0, a1
	bnez	a0, .LBB26_10
# %bb.6:                                #   in Loop: Header=BB26_4 Depth=1
	srli	a0, s1, 4
	slli	a1, s0, 28
	or	a0, a0, a1
	sltiu	a0, a0, 625
	srli	a1, s0, 4
	seqz	a1, a1
	and	a0, a0, a1
	bnez	a0, .LBB26_11
# %bb.7:                                #   in Loop: Header=BB26_4 Depth=1
	mv	a0, s1
	mv	a1, s0
	mv	a2, s4
	li	a3, 0
	call	__udivdi3
	sltu	a2, s8, s1
	snez	a3, s0
	or	a2, a2, a3
	addi	s3, s3, 4
	mv	s1, a0
	mv	s0, a1
	bnez	a2, .LBB26_4
# %bb.8:
	addi	s3, s3, -3
	j	.LBB26_11
.LBB26_9:
	addi	s3, s3, -2
	j	.LBB26_11
.LBB26_10:
	addi	s3, s3, -1
.LBB26_11:
	addi	s4, s2, 8
	li	a0, 16
	sw	s4, 0(s2)
	bltu	s3, a0, .LBB26_15
# %bb.12:
	bltz	s3, .LBB26_27
# %bb.13:
	addi	a0, s3, 1
	bltz	a0, .LBB26_26
# %bb.14:
	call	_Znwj
	mv	s4, a0
	sw	a0, 0(s2)
	sw	s3, 8(s2)
	j	.LBB26_17
.LBB26_15:
	beqz	s3, .LBB26_18
# %bb.16:
	li	a0, 1
	beq	s3, a0, .LBB26_2
.LBB26_17:
	mv	a0, s4
	li	a1, 0
	mv	a2, s3
	call	memset
.LBB26_18:
	sw	s3, 4(s2)
	add	s3, s3, s4
	sb	zero, 0(s3)
	lw	s3, 0(s2)
	sltiu	a0, s6, 100
	and	a0, s7, a0
	bnez	a0, .LBB26_21
# %bb.19:
	lw	a0, 4(s2)
	add	a0, a0, s3
	addi	s1, a0, -1
	li	s2, 100
	lui	a0, %hi(.L__const._ZNSt8__detail18__to_chars_10_implIyEEvPcjT_.__digits)
	addi	s0, a0, %lo(.L__const._ZNSt8__detail18__to_chars_10_implIyEEvPcjT_.__digits)
.LBB26_20:                              # =>This Inner Loop Header: Depth=1
	li	a2, 100
	mv	a0, s6
	mv	a1, s5
	li	a3, 0
	call	__udivdi3
	mul	a2, a0, s2
	sub	a2, s6, a2
	slli	a2, a2, 1
	add	a2, a2, s0
	lbu	a3, 1(a2)
	sb	a3, 0(s1)
	lbu	a2, 0(a2)
	sb	a2, -1(s1)
	srli	a2, s6, 4
	slli	a3, s5, 28
	or	a2, a2, a3
	sltiu	a2, a2, 625
	srli	a3, s5, 4
	seqz	a3, a3
	and	a2, a2, a3
	addi	s1, s1, -2
	mv	s6, a0
	mv	s5, a1
	beqz	a2, .LBB26_20
	j	.LBB26_22
.LBB26_21:
	mv	a0, s6
	mv	a1, s5
.LBB26_22:
	sltiu	a2, a0, 10
	seqz	a1, a1
	and	a1, a1, a2
	bnez	a1, .LBB26_24
# %bb.23:
	slli	a0, a0, 1
	lui	a1, %hi(.L__const._ZNSt8__detail18__to_chars_10_implIyEEvPcjT_.__digits)
	addi	a1, a1, %lo(.L__const._ZNSt8__detail18__to_chars_10_implIyEEvPcjT_.__digits)
	add	a0, a0, a1
	lbu	a1, 1(a0)
	sb	a1, 1(s3)
	lbu	a0, 0(a0)
	j	.LBB26_25
.LBB26_24:
	ori	a0, a0, 48
.LBB26_25:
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
.LBB26_26:
	call	_ZSt17__throw_bad_allocv
.LBB26_27:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end26:
	.size	_ZNSt7__cxx119to_stringEy, .Lfunc_end26-_ZNSt7__cxx119to_stringEy
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_,"axG",@progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_,comdat
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_ # -- Begin function _ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_
	.p2align	1
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_,@function
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_: # @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_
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
	mv	s2, a0
	lw	s1, 4(a0)
	lw	a0, 8(a0)
	mv	a2, a1
	beq	s1, a0, .LBB27_8
# %bb.1:
	addi	s3, s1, 8
	sw	s3, 0(s1)
	lw	s0, 4(a2)
	lw	s4, 0(a2)
	li	a0, 16
	bltu	s0, a0, .LBB27_5
# %bb.2:
	bltz	s0, .LBB27_12
# %bb.3:
	addi	a0, s0, 1
	bltz	a0, .LBB27_11
# %bb.4:
	call	_Znwj
	mv	s3, a0
	sw	a0, 0(s1)
	sw	s0, 8(s1)
.LBB27_5:
	beqz	s0, .LBB27_10
# %bb.6:
	li	a0, 1
	bne	s0, a0, .LBB27_9
# %bb.7:
	lbu	a0, 0(s4)
	sb	a0, 0(s3)
	j	.LBB27_10
.LBB27_8:
	mv	a0, s2
	mv	a1, s1
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	tail	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.LBB27_9:
	mv	a0, s3
	mv	a1, s4
	mv	a2, s0
	call	memcpy
.LBB27_10:
	sw	s0, 4(s1)
	add	s0, s0, s3
	sb	zero, 0(s0)
	lw	a0, 4(s2)
	addi	a0, a0, 24
	sw	a0, 4(s2)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB27_11:
	call	_ZSt17__throw_bad_allocv
.LBB27_12:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end27:
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_, .Lfunc_end27-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj # -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
	.p2align	1
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj: # @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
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
	mv	s5, a0
	lw	a0, 4(a0)
	lui	a5, 524288
	addi	a5, a5, -1
	add	a5, a5, a2
	sub	a5, a5, a0
	bltu	a5, a4, .LBB28_19
# %bb.1:
	lw	a5, 0(s5)
	sub	s3, a4, a2
	addi	s0, s5, 8
	add	s3, s3, a0
	bne	a5, s0, .LBB28_13
# %bb.2:
	li	s1, 15
	bltu	s1, s3, .LBB28_14
.LBB28_3:
	add	s2, a5, a1
	add	a1, a1, a2
	sub	a6, a0, a1
	bltu	a3, a5, .LBB28_5
# %bb.4:
	add	a5, a5, a0
	bgeu	a5, a3, .LBB28_18
.LBB28_5:
	beq	a4, a2, .LBB28_10
# %bb.6:
	beq	a0, a1, .LBB28_10
# %bb.7:
	beqz	a6, .LBB28_10
# %bb.8:
	add	a0, s2, a4
	li	a5, 1
	add	a1, s2, a2
	bne	a6, a5, .LBB28_17
# %bb.9:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
.LBB28_10:
	beqz	a4, .LBB28_16
.LBB28_11:
	li	a0, 1
	bne	a4, a0, .LBB28_15
# %bb.12:
	lbu	a0, 0(a3)
	sb	a0, 0(s2)
	j	.LBB28_16
.LBB28_13:
	lw	s1, 8(s5)
	bgeu	s1, s3, .LBB28_3
.LBB28_14:
	mv	a0, s5
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	j	.LBB28_16
.LBB28_15:
	mv	a0, s2
	mv	a1, a3
	mv	a2, a4
	call	memcpy
.LBB28_16:
	lw	a0, 0(s5)
	sw	s3, 4(s5)
	add	a0, a0, s3
	sb	zero, 0(a0)
	mv	a0, s5
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB28_17:
	mv	a2, a6
	mv	s4, a4
	mv	s1, a3
	call	memmove
	mv	a3, s1
	mv	a4, s4
	bnez	s4, .LBB28_11
	j	.LBB28_16
.LBB28_18:
	mv	a0, s5
	mv	a1, s2
	mv	a5, a6
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE15_M_replace_coldEPcjPKcjj
	j	.LBB28_16
.LBB28_19:
	lui	a0, %hi(.L.str.58)
	addi	a0, a0, %lo(.L.str.58)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end28:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj, .Lfunc_end28-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj # -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	.p2align	1
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj: # @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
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
	mv	s7, a0
	lw	s9, 4(a0)
	lw	s4, 0(a0)
	mv	s3, a4
	mv	s5, a3
	mv	s2, a2
	mv	s10, a1
	sub	s0, a4, a2
	addi	s8, a0, 8
	add	s0, s0, s9
	bne	s4, s8, .LBB29_2
# %bb.1:
	li	a0, 15
	j	.LBB29_3
.LBB29_2:
	lw	a0, 8(s7)
.LBB29_3:
	bltz	s0, .LBB29_29
# %bb.4:
	bgeu	a0, s0, .LBB29_10
# %bb.5:
	slli	a0, a0, 1
	lui	a2, 524288
	addi	a2, a2, -1
	mv	a1, a0
	bltu	a0, a2, .LBB29_7
# %bb.6:
	mv	a1, a2
.LBB29_7:
	bltu	s0, a0, .LBB29_9
# %bb.8:
	mv	a1, s0
.LBB29_9:
	mv	s0, a1
.LBB29_10:
	addi	a0, s0, 1
	bltz	a0, .LBB29_28
# %bb.11:
	call	_Znwj
	mv	s6, a0
	beqz	s10, .LBB29_14
# %bb.12:
	li	a0, 1
	bne	s10, a0, .LBB29_15
# %bb.13:
	lbu	a0, 0(s4)
	sb	a0, 0(s6)
.LBB29_14:
	add	s1, s2, s10
	bnez	s5, .LBB29_16
	j	.LBB29_19
.LBB29_15:
	mv	a0, s6
	mv	a1, s4
	mv	a2, s10
	call	memcpy
	add	s1, s2, s10
	beqz	s5, .LBB29_19
.LBB29_16:
	beqz	s3, .LBB29_19
# %bb.17:
	li	a1, 1
	add	a0, s6, s10
	bne	s3, a1, .LBB29_23
# %bb.18:
	lbu	a1, 0(s5)
	sb	a1, 0(a0)
.LBB29_19:
	beq	s9, s1, .LBB29_24
.LBB29_20:
	sub	a2, s9, s1
	beqz	a2, .LBB29_24
# %bb.21:
	add	a0, s6, s10
	add	a0, a0, s3
	add	a1, s4, s10
	li	a3, 1
	add	a1, a1, s2
	bne	a2, a3, .LBB29_27
# %bb.22:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	bne	s4, s8, .LBB29_25
	j	.LBB29_26
.LBB29_23:
	mv	a1, s5
	mv	a2, s3
	call	memcpy
	bne	s9, s1, .LBB29_20
.LBB29_24:
	beq	s4, s8, .LBB29_26
.LBB29_25:
	mv	a0, s4
	call	_ZdlPv
.LBB29_26:
	sw	s6, 0(s7)
	sw	s0, 8(s7)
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
.LBB29_27:
	call	memcpy
	bne	s4, s8, .LBB29_25
	j	.LBB29_26
.LBB29_28:
	call	_ZSt17__throw_bad_allocv
.LBB29_29:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end29:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj, .Lfunc_end29-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,"axG",@progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,comdat
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_ # -- Begin function _ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.p2align	1
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,@function
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_: # @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.Lfunc_begin20:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception20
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
	sw	s11, 12(sp)                     # 4-byte Folded Spill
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
	mv	s2, a0
	lw	s8, 4(a0)
	lw	s10, 0(a0)
	sub	a0, s8, s10
	lui	a3, 524288
	addi	a3, a3, -8
	beq	a0, a3, .LBB30_36
# %bb.1:
	mv	s5, a2
	mv	s11, a1
	srai	a1, a0, 3
	lui	a0, 699051
	addi	a0, a0, -1365
	mul	a2, a1, a0
	seqz	a1, a2
	add	a1, a1, a2
	add	a2, a2, a1
	lui	a3, 21845
	addi	s7, a3, 1365
	mv	a3, a2
	bltu	a2, s7, .LBB30_3
# %bb.2:
	mv	a3, s7
.LBB30_3:
	bltu	a2, a1, .LBB30_5
# %bb.4:
	mv	s7, a3
.LBB30_5:
	sub	a1, s11, s10
	srai	a1, a1, 3
	mul	s9, a1, a0
	beqz	s7, .LBB30_7
# %bb.6:
	li	a0, 24
	mul	a0, s7, a0
	call	_Znwj
	mv	s3, a0
	j	.LBB30_8
.LBB30_7:
	li	s3, 0
.LBB30_8:
	li	a0, 24
	mul	s0, s9, a0
	add	s0, s0, s3
	lw	s4, 4(s5)
	lw	s6, 0(s5)
	addi	s5, s0, 8
	li	a0, 16
	sw	s5, 0(s0)
	bltu	s4, a0, .LBB30_13
# %bb.9:
	bltz	s4, .LBB30_37
# %bb.10:
	addi	a0, s4, 1
	bltz	a0, .LBB30_34
# %bb.11:
.Ltmp961:
	call	_Znwj
.Ltmp962:
# %bb.12:
	sw	a0, 0(s0)
	sw	s4, 0(s5)
	mv	s5, a0
.LBB30_13:
	beqz	s4, .LBB30_17
# %bb.14:
	li	a0, 1
	bne	s4, a0, .LBB30_16
# %bb.15:
	lbu	a0, 0(s6)
	sb	a0, 0(s5)
	j	.LBB30_17
.LBB30_16:
	mv	a0, s5
	mv	a1, s6
	mv	a2, s4
	call	memcpy
.LBB30_17:
	li	a0, 24
	mul	a0, s9, a0
	add	a0, a0, s3
	sw	s4, 4(a0)
	add	s4, s4, s5
	sb	zero, 0(s4)
	mv	s4, s3
	beq	s10, s11, .LBB30_24
# %bb.18:
	li	s1, 0
	j	.LBB30_21
.LBB30_19:                              #   in Loop: Header=BB30_21 Depth=1
	lw	a0, 0(s4)
	lw	s6, 4(s0)
	sw	a1, 0(s5)
	sw	a0, 8(s5)
.LBB30_20:                              #   in Loop: Header=BB30_21 Depth=1
	sw	s6, 4(s5)
	sw	s4, 0(s0)
	sw	zero, 4(s0)
	addi	s1, s1, 24
	add	a0, s10, s1
	sb	zero, 0(s4)
	beq	a0, s11, .LBB30_23
.LBB30_21:                              # =>This Inner Loop Header: Depth=1
	add	s0, s10, s1
	lw	a1, 0(s0)
	add	s5, s3, s1
	addi	a0, s5, 8
	addi	s4, s0, 8
	sw	a0, 0(s5)
	bne	s4, a1, .LBB30_19
# %bb.22:                               #   in Loop: Header=BB30_21 Depth=1
	lw	s6, 4(s0)
	addi	a2, s6, 1
	call	memcpy
	j	.LBB30_20
.LBB30_23:
	add	s4, s3, s1
.LBB30_24:
	beq	s8, s11, .LBB30_33
# %bb.25:
	li	s0, 0
	j	.LBB30_28
.LBB30_26:                              #   in Loop: Header=BB30_28 Depth=1
	lw	a0, 0(s5)
	lw	s9, 4(s1)
	sw	a1, 24(s6)
	sw	a0, 32(s6)
.LBB30_27:                              #   in Loop: Header=BB30_28 Depth=1
	sw	s9, 28(s6)
	sw	s5, 0(s1)
	sw	zero, 4(s1)
	addi	s0, s0, 24
	add	a0, s11, s0
	sb	zero, 0(s5)
	beq	a0, s8, .LBB30_30
.LBB30_28:                              # =>This Inner Loop Header: Depth=1
	add	s1, s11, s0
	lw	a1, 0(s1)
	add	s6, s4, s0
	addi	a0, s6, 32
	addi	s5, s1, 8
	sw	a0, 24(s6)
	bne	s5, a1, .LBB30_26
# %bb.29:                               #   in Loop: Header=BB30_28 Depth=1
	lw	s9, 4(s1)
	addi	a2, s9, 1
	call	memcpy
	j	.LBB30_27
.LBB30_30:
	add	s0, s0, s4
	addi	s4, s0, 24
	beqz	s10, .LBB30_32
.LBB30_31:
	mv	a0, s10
	call	_ZdlPv
.LBB30_32:
	sw	s3, 0(s2)
	sw	s4, 4(s2)
	li	a0, 24
	mul	a0, s7, a0
	add	a0, a0, s3
	sw	a0, 8(s2)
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
	lw	s11, 12(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB30_33:
	addi	s4, s4, 24
	bnez	s10, .LBB30_31
	j	.LBB30_32
.LBB30_34:
.Ltmp963:
	call	_ZSt17__throw_bad_allocv
.Ltmp964:
# %bb.35:
.LBB30_36:
	lui	a0, %hi(.L.str.61)
	addi	a0, a0, %lo(.L.str.61)
	call	_ZSt20__throw_length_errorPKc
.LBB30_37:
.Ltmp965:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.Ltmp966:
# %bb.38:
.LBB30_39:
.Ltmp967:
	call	__cxa_begin_catch
	mv	a0, s3
	call	_ZdlPv
.Ltmp968:
	call	__cxa_rethrow
.Ltmp969:
# %bb.40:
.LBB30_41:
.Ltmp970:
	mv	s0, a0
.Ltmp971:
	call	__cxa_end_catch
.Ltmp972:
# %bb.42:
	mv	a0, s0
	call	_Unwind_Resume
.LBB30_43:
.Ltmp973:
	call	__clang_call_terminate
.Lfunc_end30:
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_, .Lfunc_end30-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,"aG",@progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,comdat
	.p2align	2, 0x0
GCC_except_table30:
.Lexception20:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase3-.Lttbaseref3
.Lttbaseref3:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end20-.Lcst_begin20
.Lcst_begin20:
	.word	.Lfunc_begin20-.Lfunc_begin20   # >> Call Site 1 <<
	.word	.Ltmp961-.Lfunc_begin20         #   Call between .Lfunc_begin20 and .Ltmp961
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp961-.Lfunc_begin20         # >> Call Site 2 <<
	.word	.Ltmp962-.Ltmp961               #   Call between .Ltmp961 and .Ltmp962
	.word	.Ltmp967-.Lfunc_begin20         #     jumps to .Ltmp967
	.byte	1                               #   On action: 1
	.word	.Ltmp962-.Lfunc_begin20         # >> Call Site 3 <<
	.word	.Ltmp963-.Ltmp962               #   Call between .Ltmp962 and .Ltmp963
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp963-.Lfunc_begin20         # >> Call Site 4 <<
	.word	.Ltmp964-.Ltmp963               #   Call between .Ltmp963 and .Ltmp964
	.word	.Ltmp967-.Lfunc_begin20         #     jumps to .Ltmp967
	.byte	1                               #   On action: 1
	.word	.Ltmp964-.Lfunc_begin20         # >> Call Site 5 <<
	.word	.Ltmp965-.Ltmp964               #   Call between .Ltmp964 and .Ltmp965
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp965-.Lfunc_begin20         # >> Call Site 6 <<
	.word	.Ltmp966-.Ltmp965               #   Call between .Ltmp965 and .Ltmp966
	.word	.Ltmp967-.Lfunc_begin20         #     jumps to .Ltmp967
	.byte	1                               #   On action: 1
	.word	.Ltmp966-.Lfunc_begin20         # >> Call Site 7 <<
	.word	.Ltmp968-.Ltmp966               #   Call between .Ltmp966 and .Ltmp968
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp968-.Lfunc_begin20         # >> Call Site 8 <<
	.word	.Ltmp969-.Ltmp968               #   Call between .Ltmp968 and .Ltmp969
	.word	.Ltmp970-.Lfunc_begin20         #     jumps to .Ltmp970
	.byte	0                               #   On action: cleanup
	.word	.Ltmp971-.Lfunc_begin20         # >> Call Site 9 <<
	.word	.Ltmp972-.Ltmp971               #   Call between .Ltmp971 and .Ltmp972
	.word	.Ltmp973-.Lfunc_begin20         #     jumps to .Ltmp973
	.byte	1                               #   On action: 1
	.word	.Ltmp972-.Lfunc_begin20         # >> Call Site 10 <<
	.word	.Lfunc_end30-.Ltmp972           #   Call between .Ltmp972 and .Lfunc_end30
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end20:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase3:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_,"axG",@progbits,_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_,comdat
	.weak	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_ # -- Begin function _ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
	.p2align	1
	.type	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_,@function
_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_: # @_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
	.cfi_startproc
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
	sw	s11, 12(sp)                     # 4-byte Folded Spill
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
	mv	s2, a1
	mv	s5, a0
	sub	a0, a1, a0
	li	a1, 385
	blt	a0, a1, .LBB31_23
# %bb.1:
	mv	s4, a2
	addi	s3, s5, 24
	neg	s7, s5
	lui	a1, 699051
	addi	s8, a1, -1365
	j	.LBB31_3
.LBB31_2:                               #   in Loop: Header=BB31_3 Depth=1
	addi	s4, s4, -1
	mv	a0, s11
	mv	a1, s2
	mv	a2, s4
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
	add	a0, s7, s11
	mv	s2, s11
	li	a1, 384
	bge	a1, a0, .LBB31_23
.LBB31_3:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB31_5 Depth 2
                                        #       Child Loop BB31_8 Depth 3
                                        #       Child Loop BB31_15 Depth 3
	beqz	s4, .LBB31_21
# %bb.4:                                #   in Loop: Header=BB31_3 Depth=1
	mulhu	a0, a0, s8
	srli	a0, a0, 5
	li	a1, 24
	mul	a2, a0, a1
	add	a2, a2, s5
	addi	a3, s2, -24
	mv	a0, s5
	mv	a1, s3
	call	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_
	mv	s0, s3
	mv	s1, s2
.LBB31_5:                               #   Parent Loop BB31_3 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB31_8 Depth 3
                                        #       Child Loop BB31_15 Depth 3
	lw	s9, 4(s5)
	addi	s11, s0, -24
	j	.LBB31_8
.LBB31_6:                               #   in Loop: Header=BB31_8 Depth=3
	sub	a0, s6, s9
.LBB31_7:                               #   in Loop: Header=BB31_8 Depth=3
	addi	s0, s0, 24
	addi	s11, s11, 24
	bgez	a0, .LBB31_12
.LBB31_8:                               #   Parent Loop BB31_3 Depth=1
                                        #     Parent Loop BB31_5 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lw	s6, 4(s0)
	mv	a2, s9
	bltu	s9, s6, .LBB31_10
# %bb.9:                                #   in Loop: Header=BB31_8 Depth=3
	mv	a2, s6
.LBB31_10:                              #   in Loop: Header=BB31_8 Depth=3
	beqz	a2, .LBB31_6
# %bb.11:                               #   in Loop: Header=BB31_8 Depth=3
	lw	a1, 0(s5)
	lw	a0, 0(s0)
	call	memcmp
	bnez	a0, .LBB31_7
	j	.LBB31_6
.LBB31_12:                              #   in Loop: Header=BB31_5 Depth=2
	addi	s6, s0, -24
	j	.LBB31_15
.LBB31_13:                              #   in Loop: Header=BB31_15 Depth=3
	sub	a0, s9, s10
.LBB31_14:                              #   in Loop: Header=BB31_15 Depth=3
	addi	s1, s1, -24
	bgez	a0, .LBB31_19
.LBB31_15:                              #   Parent Loop BB31_3 Depth=1
                                        #     Parent Loop BB31_5 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lw	s10, -20(s1)
	mv	a2, s10
	bltu	s10, s9, .LBB31_17
# %bb.16:                               #   in Loop: Header=BB31_15 Depth=3
	mv	a2, s9
.LBB31_17:                              #   in Loop: Header=BB31_15 Depth=3
	beqz	a2, .LBB31_13
# %bb.18:                               #   in Loop: Header=BB31_15 Depth=3
	lw	a1, -24(s1)
	lw	a0, 0(s5)
	call	memcmp
	bnez	a0, .LBB31_14
	j	.LBB31_13
.LBB31_19:                              #   in Loop: Header=BB31_5 Depth=2
	bgeu	s6, s1, .LBB31_2
# %bb.20:                               #   in Loop: Header=BB31_5 Depth=2
	mv	a0, s6
	mv	a1, s1
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	j	.LBB31_5
.LBB31_21:
	addi	a2, sp, 11
	mv	a0, s5
	mv	a1, s2
	call	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
	sub	s0, s2, s5
	addi	s2, s2, -24
	li	s1, 24
.LBB31_22:                              # =>This Inner Loop Header: Depth=1
	addi	a3, sp, 10
	mv	a0, s5
	mv	a1, s2
	mv	a2, s2
	call	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
	addi	s0, s0, -24
	addi	s2, s2, -24
	blt	s1, s0, .LBB31_22
.LBB31_23:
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
	lw	s11, 12(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.Lfunc_end31:
	.size	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_, .Lfunc_end31-_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,"axG",@progbits,_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,comdat
	.weak	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_ # -- Begin function _ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
	.p2align	1
	.type	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,@function
_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_: # @_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
.Lfunc_begin21:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception21
# %bb.0:
	addi	sp, sp, -96
	.cfi_def_cfa_offset 96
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
	sub	a0, a1, a0
	li	a1, 48
	bge	a0, a1, .LBB32_2
.LBB32_1:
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
	addi	sp, sp, 96
	ret
.LBB32_2:
	srai	a0, a0, 3
	lui	a1, 699051
	addi	a1, a1, -1365
	mul	s3, a0, a1
	addi	s1, s3, -2
	srli	s1, s1, 1
	addi	s5, sp, 40
	addi	s4, sp, 16
	li	a0, 24
	mul	a0, s1, a0
	add	a0, a0, s2
	addi	s0, a0, 4
	li	s6, -1
	j	.LBB32_4
.LBB32_3:                               #   in Loop: Header=BB32_4 Depth=1
	addi	s1, s1, -1
	addi	s0, s0, -24
	beq	s1, s6, .LBB32_1
.LBB32_4:                               # =>This Inner Loop Header: Depth=1
	sw	s5, 32(sp)
	lw	a1, -4(s0)
	addi	s8, s0, 4
	beq	s8, a1, .LBB32_6
# %bb.5:                                #   in Loop: Header=BB32_4 Depth=1
	sw	a1, 32(sp)
	lw	a0, 4(s0)
	sw	a0, 40(sp)
	lw	s7, 0(s0)
	j	.LBB32_7
.LBB32_6:                               #   in Loop: Header=BB32_4 Depth=1
	lw	s7, 0(s0)
	addi	a2, s7, 1
	mv	a0, s5
	call	memcpy
	mv	a1, s5
.LBB32_7:                               #   in Loop: Header=BB32_4 Depth=1
	sw	s8, -4(s0)
	sw	zero, 0(s0)
	sb	zero, 4(s0)
	sw	s4, 8(sp)
	beq	a1, s5, .LBB32_9
# %bb.8:                                #   in Loop: Header=BB32_4 Depth=1
	lw	a0, 40(sp)
	sw	a1, 8(sp)
	sw	a0, 16(sp)
	j	.LBB32_10
.LBB32_9:                               #   in Loop: Header=BB32_4 Depth=1
	addi	a2, s7, 1
	mv	a0, s4
	mv	a1, s5
	call	memcpy
.LBB32_10:                              #   in Loop: Header=BB32_4 Depth=1
	sw	s7, 12(sp)
	sw	s5, 32(sp)
	sw	zero, 36(sp)
	sb	zero, 40(sp)
.Ltmp974:
	addi	a3, sp, 8
	mv	a0, s2
	mv	a1, s1
	mv	a2, s3
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
.Ltmp975:
# %bb.11:                               #   in Loop: Header=BB32_4 Depth=1
	lw	a0, 8(sp)
	beq	a0, s4, .LBB32_13
# %bb.12:                               #   in Loop: Header=BB32_4 Depth=1
	call	_ZdlPv
.LBB32_13:                              #   in Loop: Header=BB32_4 Depth=1
	lw	a0, 32(sp)
	beq	a0, s5, .LBB32_3
# %bb.14:                               #   in Loop: Header=BB32_4 Depth=1
	call	_ZdlPv
	j	.LBB32_3
.LBB32_15:
.Ltmp976:
	lw	a1, 8(sp)
	mv	s1, a0
	bne	a1, s4, .LBB32_18
# %bb.16:
	lw	a0, 32(sp)
	bne	a0, s5, .LBB32_19
.LBB32_17:
	mv	a0, s1
	call	_Unwind_Resume
.LBB32_18:
	mv	a0, a1
	call	_ZdlPv
	lw	a0, 32(sp)
	beq	a0, s5, .LBB32_17
.LBB32_19:
	call	_ZdlPv
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end32:
	.size	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_, .Lfunc_end32-_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
	.cfi_endproc
	.section	.gcc_except_table._ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,"aG",@progbits,_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,comdat
	.p2align	2, 0x0
GCC_except_table32:
.Lexception21:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end21-.Lcst_begin21
.Lcst_begin21:
	.word	.Lfunc_begin21-.Lfunc_begin21   # >> Call Site 1 <<
	.word	.Ltmp974-.Lfunc_begin21         #   Call between .Lfunc_begin21 and .Ltmp974
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp974-.Lfunc_begin21         # >> Call Site 2 <<
	.word	.Ltmp975-.Ltmp974               #   Call between .Ltmp974 and .Ltmp975
	.word	.Ltmp976-.Lfunc_begin21         #     jumps to .Ltmp976
	.byte	0                               #   On action: cleanup
	.word	.Ltmp975-.Lfunc_begin21         # >> Call Site 3 <<
	.word	.Lfunc_end32-.Ltmp975           #   Call between .Ltmp975 and .Lfunc_end32
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end21:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,"axG",@progbits,_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,comdat
	.weak	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_ # -- Begin function _ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
	.p2align	1
	.type	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,@function
_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_: # @_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
.Lfunc_begin22:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception22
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
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	mv	s0, a2
	addi	s2, sp, 36
	sw	s2, 28(sp)
	lw	a3, 0(a2)
	addi	s4, a2, 8
	mv	s3, a1
	mv	s1, a0
	beq	a3, s4, .LBB33_2
# %bb.1:
	lw	a0, 8(s0)
	sw	a0, 36(sp)
	lw	s5, 4(s0)
	sw	a3, 28(sp)
	j	.LBB33_3
.LBB33_2:
	lw	s5, 4(s0)
	addi	a2, s5, 1
	mv	a0, s2
	mv	a1, a3
	call	memcpy
.LBB33_3:
	sw	s4, 0(s0)
	sb	zero, 8(s0)
	lw	a1, 0(s1)
	sw	s5, 32(sp)
	addi	a0, s1, 8
	sw	zero, 4(s0)
	beq	a1, a0, .LBB33_5
# %bb.4:
	lw	a2, 4(s1)
	sw	a1, 0(s0)
	sw	a2, 4(s0)
	lw	a1, 8(s1)
	sw	a1, 8(s0)
	sw	a0, 0(s1)
	j	.LBB33_11
.LBB33_5:
	beq	s1, s0, .LBB33_20
# %bb.6:
	lw	a2, 4(s1)
	beqz	a2, .LBB33_10
# %bb.7:
	li	a0, 1
	bne	a2, a0, .LBB33_9
# %bb.8:
	lbu	a0, 0(a1)
	sb	a0, 0(s4)
	j	.LBB33_10
.LBB33_9:
	mv	a0, s4
	call	memcpy
.LBB33_10:
	lw	a0, 4(s1)
	sw	a0, 4(s0)
	add	a0, a0, s4
	sb	zero, 0(a0)
	lw	a0, 0(s1)
.LBB33_11:
	sw	zero, 4(s1)
	sb	zero, 0(a0)
	sub	a0, s3, s1
	srai	a1, a0, 3
	lui	a2, 699051
	lw	a0, 28(sp)
	addi	a2, a2, -1365
	mul	s4, a1, a2
	addi	s3, sp, 12
	sw	s3, 4(sp)
	beq	a0, s2, .LBB33_13
# %bb.12:
	lw	a1, 36(sp)
	lw	s0, 32(sp)
	sw	a0, 4(sp)
	sw	a1, 12(sp)
	j	.LBB33_14
.LBB33_13:
	lw	s0, 32(sp)
	addi	a2, s0, 1
	mv	a0, s3
	mv	a1, s2
	call	memcpy
.LBB33_14:
	sw	s0, 8(sp)
	sw	s2, 28(sp)
	sw	zero, 32(sp)
	sb	zero, 36(sp)
.Ltmp977:
	addi	a3, sp, 4
	mv	a0, s1
	li	a1, 0
	mv	a2, s4
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
.Ltmp978:
# %bb.15:
	lw	a0, 4(sp)
	beq	a0, s3, .LBB33_17
# %bb.16:
	call	_ZdlPv
.LBB33_17:
	lw	a0, 28(sp)
	beq	a0, s2, .LBB33_19
# %bb.18:
	call	_ZdlPv
.LBB33_19:
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	lw	s0, 72(sp)                      # 4-byte Folded Reload
	lw	s1, 68(sp)                      # 4-byte Folded Reload
	lw	s2, 64(sp)                      # 4-byte Folded Reload
	lw	s3, 60(sp)                      # 4-byte Folded Reload
	lw	s4, 56(sp)                      # 4-byte Folded Reload
	lw	s5, 52(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 80
	ret
.LBB33_20:
	mv	a0, a1
	j	.LBB33_11
.LBB33_21:
.Ltmp979:
	lw	a1, 4(sp)
	mv	s0, a0
	bne	a1, s3, .LBB33_24
# %bb.22:
	lw	a0, 28(sp)
	bne	a0, s2, .LBB33_25
.LBB33_23:
	mv	a0, s0
	call	_Unwind_Resume
.LBB33_24:
	mv	a0, a1
	call	_ZdlPv
	lw	a0, 28(sp)
	beq	a0, s2, .LBB33_23
.LBB33_25:
	call	_ZdlPv
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end33:
	.size	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_, .Lfunc_end33-_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
	.cfi_endproc
	.section	.gcc_except_table._ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,"aG",@progbits,_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,comdat
	.p2align	2, 0x0
GCC_except_table33:
.Lexception22:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end22-.Lcst_begin22
.Lcst_begin22:
	.word	.Lfunc_begin22-.Lfunc_begin22   # >> Call Site 1 <<
	.word	.Ltmp977-.Lfunc_begin22         #   Call between .Lfunc_begin22 and .Ltmp977
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp977-.Lfunc_begin22         # >> Call Site 2 <<
	.word	.Ltmp978-.Ltmp977               #   Call between .Ltmp977 and .Ltmp978
	.word	.Ltmp979-.Lfunc_begin22         #     jumps to .Ltmp979
	.byte	0                               #   On action: cleanup
	.word	.Ltmp978-.Lfunc_begin22         # >> Call Site 3 <<
	.word	.Lfunc_end33-.Ltmp978           #   Call between .Ltmp978 and .Lfunc_end33
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end22:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,"axG",@progbits,_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,comdat
	.weak	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_ # -- Begin function _ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
	.p2align	1
	.type	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,@function
_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_: # @_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
.Lfunc_begin23:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception23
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
	addi	a2, a2, -1
	srli	a4, a2, 31
	add	a2, a2, a4
	srai	s4, a2, 1
	mv	s5, a3
	mv	s2, a1
	mv	s8, a0
	mv	s9, a1
	bge	a1, s4, .LBB34_25
# %bb.1:
	li	s6, 24
	li	s7, 1
	mv	s9, s2
	j	.LBB34_5
.LBB34_2:                               #   in Loop: Header=BB34_5 Depth=1
	call	memcpy
.LBB34_3:                               #   in Loop: Header=BB34_5 Depth=1
	addi	a0, s1, 4
	lw	a0, 0(a0)
	lw	a1, 0(s0)
	sw	a0, 4(s0)
	add	a0, a0, a1
	sb	zero, 0(a0)
	lw	a0, 0(s1)
.LBB34_4:                               #   in Loop: Header=BB34_5 Depth=1
	sw	zero, 4(s1)
	sb	zero, 0(a0)
	bge	s9, s4, .LBB34_25
.LBB34_5:                               # =>This Inner Loop Header: Depth=1
	mv	s10, s9
	slli	s9, s9, 1
	addi	s11, s9, 2
	addi	s9, s9, 1
	mul	a0, s11, s6
	add	a0, a0, s8
	lw	s1, 4(a0)
	mul	a1, s9, s6
	add	a1, a1, s8
	lw	s0, 4(a1)
	mv	a2, s0
	bltu	s0, s1, .LBB34_7
# %bb.6:                                #   in Loop: Header=BB34_5 Depth=1
	mv	a2, s1
.LBB34_7:                               #   in Loop: Header=BB34_5 Depth=1
	beqz	a2, .LBB34_9
# %bb.8:                                #   in Loop: Header=BB34_5 Depth=1
	lw	a1, 0(a1)
	lw	a0, 0(a0)
	call	memcmp
	bnez	a0, .LBB34_10
.LBB34_9:                               #   in Loop: Header=BB34_5 Depth=1
	sub	a0, s1, s0
.LBB34_10:                              #   in Loop: Header=BB34_5 Depth=1
	bltz	a0, .LBB34_12
# %bb.11:                               #   in Loop: Header=BB34_5 Depth=1
	mv	s9, s11
.LBB34_12:                              #   in Loop: Header=BB34_5 Depth=1
	mul	s0, s10, s6
	add	s0, s0, s8
	lw	a0, 0(s0)
	mul	s1, s9, s6
	addi	a2, s0, 8
	add	s1, s1, s8
	beq	a0, a2, .LBB34_16
# %bb.13:                               #   in Loop: Header=BB34_5 Depth=1
	lw	a1, 0(s1)
	addi	a3, s1, 8
	beq	a1, a3, .LBB34_18
# %bb.14:                               #   in Loop: Header=BB34_5 Depth=1
	lw	a5, 4(s1)
	lw	a4, 0(a2)
	sw	a1, 0(s0)
	sw	a5, 4(s0)
	lw	a1, 0(a3)
	sw	a1, 0(a2)
	beqz	a0, .LBB34_22
# %bb.15:                               #   in Loop: Header=BB34_5 Depth=1
	sw	a0, 0(s1)
	sw	a4, 0(a3)
	j	.LBB34_4
.LBB34_16:                              #   in Loop: Header=BB34_5 Depth=1
	lw	a2, 0(s1)
	addi	a1, s1, 8
	beq	a2, a1, .LBB34_18
# %bb.17:                               #   in Loop: Header=BB34_5 Depth=1
	sw	a2, 0(s0)
	lw	a2, 4(s1)
	lw	a3, 0(a1)
	addi	s0, s0, 4
	sw	a2, 0(s0)
	sw	a3, 0(a0)
	j	.LBB34_23
.LBB34_18:                              #   in Loop: Header=BB34_5 Depth=1
	beq	s9, s10, .LBB34_24
# %bb.19:                               #   in Loop: Header=BB34_5 Depth=1
	lw	a2, 4(s1)
	beqz	a2, .LBB34_3
# %bb.20:                               #   in Loop: Header=BB34_5 Depth=1
	bne	a2, s7, .LBB34_2
# %bb.21:                               #   in Loop: Header=BB34_5 Depth=1
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	j	.LBB34_3
.LBB34_22:                              #   in Loop: Header=BB34_5 Depth=1
	mv	a1, a3
.LBB34_23:                              #   in Loop: Header=BB34_5 Depth=1
	sw	a1, 0(s1)
.LBB34_24:                              #   in Loop: Header=BB34_5 Depth=1
	mv	a0, a1
	j	.LBB34_4
.LBB34_25:
	andi	a0, s3, 1
	bnez	a0, .LBB34_31
# %bb.26:
	addi	s3, s3, -2
	srai	a0, s3, 1
	bne	s9, a0, .LBB34_31
# %bb.27:
	slli	s3, s9, 1
	li	a1, 24
	mul	s1, s9, a1
	add	s1, s1, s8
	lw	a0, 0(s1)
	addi	s3, s3, 1
	mul	s4, s3, a1
	addi	a2, s1, 8
	add	s4, s4, s8
	beq	a0, a2, .LBB34_32
# %bb.28:
	lw	a1, 0(s4)
	addi	a3, s4, 8
	beq	a1, a3, .LBB34_34
# %bb.29:
	lw	a4, 0(a2)
	li	a5, 24
	mul	s0, s3, a5
	add	s0, s0, s8
	lw	s0, 4(s0)
	sw	a1, 0(s1)
	mul	a1, s9, a5
	add	a1, a1, s8
	sw	s0, 4(a1)
	lw	a1, 0(a3)
	sw	a1, 0(a2)
	beqz	a0, .LBB34_38
# %bb.30:
	sw	a0, 0(s4)
	sw	a4, 0(a3)
	j	.LBB34_43
.LBB34_31:
	mv	s3, s9
	j	.LBB34_44
.LBB34_32:
	lw	a2, 0(s4)
	addi	a1, s4, 8
	beq	a2, a1, .LBB34_34
# %bb.33:
	sw	a2, 0(s1)
	li	a2, 24
	mul	a2, s3, a2
	add	a2, a2, s8
	lw	a2, 4(a2)
	lw	a3, 0(a1)
	addi	s1, s1, 4
	sw	a2, 0(s1)
	sw	a3, 0(a0)
	j	.LBB34_39
.LBB34_34:
	beq	s3, s9, .LBB34_40
# %bb.35:
	li	a2, 24
	mul	a2, s3, a2
	add	s0, s8, a2
	lw	a2, 4(s0)
	addi	s0, s0, 4
	beqz	a2, .LBB34_42
# %bb.36:
	li	a3, 1
	bne	a2, a3, .LBB34_41
# %bb.37:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	j	.LBB34_42
.LBB34_38:
	mv	a1, a3
.LBB34_39:
	sw	a1, 0(s4)
.LBB34_40:
	mv	a0, a1
	j	.LBB34_43
.LBB34_41:
	call	memcpy
.LBB34_42:
	lw	a0, 0(s0)
	li	a1, 24
	lw	a2, 0(s1)
	mul	a1, s9, a1
	add	a1, a1, s8
	sw	a0, 4(a1)
	add	a0, a0, a2
	sb	zero, 0(a0)
	lw	a0, 0(s4)
.LBB34_43:
	li	a1, 24
	mul	a1, s3, a1
	add	a1, a1, s8
	sw	zero, 4(a1)
	sb	zero, 0(a0)
.LBB34_44:
	lw	a1, 0(s5)
	addi	s4, sp, 8
	addi	s0, s5, 8
	sw	s4, 0(sp)
	beq	a1, s0, .LBB34_46
# %bb.45:
	lw	a0, 8(s5)
	lw	s1, 4(s5)
	sw	a1, 0(sp)
	sw	a0, 8(sp)
	j	.LBB34_47
.LBB34_46:
	lw	s1, 4(s5)
	addi	a2, s1, 1
	mv	a0, s4
	call	memcpy
.LBB34_47:
	sw	s1, 4(sp)
	sw	s0, 0(s5)
	sw	zero, 4(s5)
	sb	zero, 8(s5)
.Ltmp980:
	mv	a3, sp
	addi	a4, sp, 27
	mv	a0, s8
	mv	a1, s3
	mv	a2, s2
	call	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_
.Ltmp981:
# %bb.48:
	lw	a0, 0(sp)
	beq	a0, s4, .LBB34_50
# %bb.49:
	call	_ZdlPv
.LBB34_50:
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
.LBB34_51:
.Ltmp982:
	lw	a1, 0(sp)
	mv	s0, a0
	beq	a1, s4, .LBB34_53
# %bb.52:
	mv	a0, a1
	call	_ZdlPv
.LBB34_53:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end34:
	.size	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_, .Lfunc_end34-_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
	.cfi_endproc
	.section	.gcc_except_table._ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,"aG",@progbits,_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,comdat
	.p2align	2, 0x0
GCC_except_table34:
.Lexception23:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end23-.Lcst_begin23
.Lcst_begin23:
	.word	.Lfunc_begin23-.Lfunc_begin23   # >> Call Site 1 <<
	.word	.Ltmp980-.Lfunc_begin23         #   Call between .Lfunc_begin23 and .Ltmp980
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp980-.Lfunc_begin23         # >> Call Site 2 <<
	.word	.Ltmp981-.Ltmp980               #   Call between .Ltmp980 and .Ltmp981
	.word	.Ltmp982-.Lfunc_begin23         #     jumps to .Ltmp982
	.byte	0                               #   On action: cleanup
	.word	.Ltmp981-.Lfunc_begin23         # >> Call Site 3 <<
	.word	.Lfunc_end34-.Ltmp981           #   Call between .Ltmp981 and .Lfunc_end34
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end23:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_,"axG",@progbits,_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_,comdat
	.weak	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_ # -- Begin function _ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_
	.p2align	1
	.type	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_,@function
_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_: # @_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_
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
	mv	s2, a3
	mv	s7, a1
	mv	s4, a0
	bge	a2, a1, .LBB35_25
# %bb.1:
	mv	s3, a2
	li	s5, 24
	li	s6, 1
	j	.LBB35_5
.LBB35_2:                               #   in Loop: Header=BB35_5 Depth=1
	mv	a2, s10
	call	memcpy
.LBB35_3:                               #   in Loop: Header=BB35_5 Depth=1
	lw	a0, 0(s8)
	lw	a1, 0(s1)
	sw	a0, 4(s1)
	add	a0, a0, a1
	sb	zero, 0(a0)
	lw	a0, 0(s0)
.LBB35_4:                               #   in Loop: Header=BB35_5 Depth=1
	sw	zero, 0(s8)
	sb	zero, 0(a0)
	bge	s3, s7, .LBB35_25
.LBB35_5:                               # =>This Inner Loop Header: Depth=1
	mv	s9, s7
	addi	a0, s7, -1
	srli	a1, a0, 31
	add	a0, a0, a1
	srai	s7, a0, 1
	mul	s0, s7, s5
	add	s0, s0, s4
	lw	s10, 4(s0)
	lw	s1, 4(s2)
	mv	a2, s1
	bltu	s1, s10, .LBB35_7
# %bb.6:                                #   in Loop: Header=BB35_5 Depth=1
	mv	a2, s10
.LBB35_7:                               #   in Loop: Header=BB35_5 Depth=1
	beqz	a2, .LBB35_9
# %bb.8:                                #   in Loop: Header=BB35_5 Depth=1
	lw	a1, 0(s2)
	lw	a0, 0(s0)
	call	memcmp
	bnez	a0, .LBB35_10
.LBB35_9:                               #   in Loop: Header=BB35_5 Depth=1
	sub	a0, s10, s1
.LBB35_10:                              #   in Loop: Header=BB35_5 Depth=1
	bgez	a0, .LBB35_24
# %bb.11:                               #   in Loop: Header=BB35_5 Depth=1
	mul	s1, s9, s5
	add	s1, s1, s4
	lw	a0, 0(s1)
	addi	a2, s1, 8
	addi	s8, s0, 4
	beq	a0, a2, .LBB35_15
# %bb.12:                               #   in Loop: Header=BB35_5 Depth=1
	lw	a1, 0(s0)
	addi	a3, s0, 8
	beq	a1, a3, .LBB35_17
# %bb.13:                               #   in Loop: Header=BB35_5 Depth=1
	lw	a4, 0(a2)
	sw	a1, 0(s1)
	sw	s10, 4(s1)
	lw	a1, 0(a3)
	sw	a1, 0(a2)
	beqz	a0, .LBB35_21
# %bb.14:                               #   in Loop: Header=BB35_5 Depth=1
	sw	a0, 0(s0)
	sw	a4, 0(a3)
	j	.LBB35_4
.LBB35_15:                              #   in Loop: Header=BB35_5 Depth=1
	lw	a2, 0(s0)
	addi	a1, s0, 8
	beq	a2, a1, .LBB35_17
# %bb.16:                               #   in Loop: Header=BB35_5 Depth=1
	sw	a2, 0(s1)
	lw	a2, 0(a1)
	addi	s1, s1, 4
	sw	s10, 0(s1)
	sw	a2, 0(a0)
	j	.LBB35_22
.LBB35_17:                              #   in Loop: Header=BB35_5 Depth=1
	beq	s7, s9, .LBB35_23
# %bb.18:                               #   in Loop: Header=BB35_5 Depth=1
	beqz	s10, .LBB35_3
# %bb.19:                               #   in Loop: Header=BB35_5 Depth=1
	bne	s10, s6, .LBB35_2
# %bb.20:                               #   in Loop: Header=BB35_5 Depth=1
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	j	.LBB35_3
.LBB35_21:                              #   in Loop: Header=BB35_5 Depth=1
	mv	a1, a3
.LBB35_22:                              #   in Loop: Header=BB35_5 Depth=1
	sw	a1, 0(s0)
.LBB35_23:                              #   in Loop: Header=BB35_5 Depth=1
	mv	a0, a1
	j	.LBB35_4
.LBB35_24:
	mv	s7, s9
.LBB35_25:
	li	a0, 24
	mul	s0, s7, a0
	add	s0, s0, s4
	lw	a0, 0(s0)
	addi	a3, s0, 8
	beq	a0, a3, .LBB35_29
# %bb.26:
	lw	a1, 0(s2)
	addi	a2, s2, 8
	beq	a1, a2, .LBB35_33
# %bb.27:
	lw	a4, 0(a3)
	sw	a1, 0(s0)
	lw	a1, 4(s2)
	li	a5, 24
	mul	a5, s7, a5
	add	a5, a5, s4
	sw	a1, 4(a5)
	lw	a1, 8(s2)
	sw	a1, 0(a3)
	beqz	a0, .LBB35_31
# %bb.28:
	sw	a0, 0(s2)
	sw	a4, 8(s2)
	j	.LBB35_39
.LBB35_29:
	lw	a1, 0(s2)
	addi	a2, s2, 8
	beq	a1, a2, .LBB35_32
# %bb.30:
	lw	a3, 4(s2)
	addi	a4, s0, 4
	sw	a1, 0(s0)
	sw	a3, 0(a4)
	lw	a1, 8(s2)
	sw	a1, 0(a0)
.LBB35_31:
	sw	a2, 0(s2)
	mv	a0, a2
	j	.LBB35_39
.LBB35_32:
	mv	a1, a2
.LBB35_33:
	beq	s0, s2, .LBB35_40
# %bb.34:
	lw	a2, 4(s2)
	beqz	a2, .LBB35_38
# %bb.35:
	li	a3, 1
	bne	a2, a3, .LBB35_37
# %bb.36:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	j	.LBB35_38
.LBB35_37:
	call	memcpy
.LBB35_38:
	lw	a0, 4(s2)
	li	a1, 24
	lw	a2, 0(s0)
	mul	a1, s7, a1
	add	a1, a1, s4
	sw	a0, 4(a1)
	add	a0, a0, a2
	sb	zero, 0(a0)
	lw	a0, 0(s2)
.LBB35_39:
	sw	zero, 4(s2)
	sb	zero, 0(a0)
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
.LBB35_40:
	mv	a0, a1
	j	.LBB35_39
.Lfunc_end35:
	.size	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_, .Lfunc_end35-_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_,"axG",@progbits,_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_,comdat
	.weak	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_ # -- Begin function _ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_
	.p2align	1
	.type	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_,@function
_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_: # @_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_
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
	mv	s4, a2
	mv	s5, a1
	lw	s6, 4(a1)
	lw	s1, 4(a2)
	mv	s3, a3
	mv	s2, a0
	mv	a2, s1
	bltu	s1, s6, .LBB36_2
# %bb.1:
	mv	a2, s6
.LBB36_2:
	beqz	a2, .LBB36_4
# %bb.3:
	lw	a1, 0(s4)
	lw	a0, 0(s5)
	call	memcmp
	bnez	a0, .LBB36_5
.LBB36_4:
	sub	a0, s6, s1
.LBB36_5:
	lw	s0, 4(s3)
	mv	a2, s0
	bltz	a0, .LBB36_17
# %bb.6:
	bltu	s0, s6, .LBB36_8
# %bb.7:
	mv	a2, s6
.LBB36_8:
	beqz	a2, .LBB36_11
# %bb.9:
	lw	a1, 0(s3)
	lw	a0, 0(s5)
	call	memcmp
	beqz	a0, .LBB36_11
# %bb.10:
	bgez	a0, .LBB36_12
	j	.LBB36_30
.LBB36_11:
	sub	a0, s6, s0
	bltz	a0, .LBB36_30
.LBB36_12:
	mv	a2, s0
	bltu	s0, s1, .LBB36_14
# %bb.13:
	mv	a2, s1
.LBB36_14:
	beqz	a2, .LBB36_22
# %bb.15:
	lw	a1, 0(s3)
	lw	a0, 0(s4)
	call	memcmp
	beqz	a0, .LBB36_22
# %bb.16:
	bgez	a0, .LBB36_31
	j	.LBB36_32
.LBB36_17:
	bltu	s0, s1, .LBB36_19
# %bb.18:
	mv	a2, s1
.LBB36_19:
	beqz	a2, .LBB36_23
# %bb.20:
	lw	a1, 0(s3)
	lw	a0, 0(s4)
	call	memcmp
	beqz	a0, .LBB36_23
# %bb.21:
	bgez	a0, .LBB36_24
	j	.LBB36_31
.LBB36_22:
	sub	a0, s1, s0
	bgez	a0, .LBB36_31
	j	.LBB36_32
.LBB36_23:
	sub	a0, s1, s0
	bltz	a0, .LBB36_31
.LBB36_24:
	mv	a2, s0
	bltu	s0, s6, .LBB36_26
# %bb.25:
	mv	a2, s6
.LBB36_26:
	beqz	a2, .LBB36_28
# %bb.27:
	lw	a1, 0(s3)
	lw	a0, 0(s5)
	call	memcmp
	bnez	a0, .LBB36_29
.LBB36_28:
	sub	a0, s6, s0
.LBB36_29:
	bltz	a0, .LBB36_32
.LBB36_30:
	mv	a0, s2
	mv	a1, s5
	j	.LBB36_33
.LBB36_31:
	mv	a0, s2
	mv	a1, s4
	j	.LBB36_33
.LBB36_32:
	mv	a0, s2
	mv	a1, s3
.LBB36_33:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	lw	s6, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	tail	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
.Lfunc_end36:
	.size	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_, .Lfunc_end36-_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_ # -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	.p2align	1
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_: # @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	.cfi_startproc
# %bb.0:
	beq	a0, a1, .LBB37_10
# %bb.1:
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
	lw	s6, 0(a0)
	addi	s1, a0, 8
	beq	s6, s1, .LBB37_4
# %bb.2:
	lw	a3, 0(a1)
	lw	s2, 0(s1)
	addi	s0, a1, 8
	beq	a3, s0, .LBB37_6
# %bb.3:
	sw	a3, 0(a0)
	lw	a2, 8(a1)
	sw	s6, 0(a1)
	sw	a2, 8(a0)
	j	.LBB37_7
.LBB37_4:
	lw	s0, 0(a1)
	lw	s5, 4(a0)
	addi	s1, a1, 8
	beq	s0, s1, .LBB37_11
# %bb.5:
	lw	s4, 8(a1)
	addi	a2, s5, 1
	mv	s2, a0
	mv	a0, s1
	mv	s3, a1
	mv	a1, s6
	call	memcpy
	mv	a0, s2
	mv	a1, s3
	sw	s0, 0(s2)
	sw	s1, 0(s3)
	sw	s4, 0(s6)
	j	.LBB37_8
.LBB37_6:
	lw	a2, 4(a1)
	addi	a2, a2, 1
	mv	s3, a0
	mv	a0, s1
	mv	s4, a1
	mv	a1, a3
	call	memcpy
	mv	a0, s3
	mv	a1, s4
	sw	s6, 0(s4)
	sw	s1, 0(s3)
.LBB37_7:
	sw	s2, 0(s0)
.LBB37_8:
	lw	a2, 4(a1)
	lw	a3, 4(a0)
	sw	a2, 4(a0)
	sw	a3, 4(a1)
.LBB37_9:
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
.LBB37_10:
	ret
.LBB37_11:
	lw	a2, 4(a1)
	beqz	s5, .LBB37_14
# %bb.12:
	mv	s4, a0
	mv	s3, a1
	beqz	a2, .LBB37_16
# %bb.13:
	addi	s2, a2, 1
	mv	a0, sp
	mv	a1, s1
	mv	a2, s2
	call	memcpy
	addi	a2, s5, 1
	mv	a0, s1
	mv	a1, s6
	call	memcpy
	mv	a1, sp
	mv	a0, s6
	mv	a2, s2
	call	memcpy
	mv	a1, s3
	mv	a0, s4
	j	.LBB37_8
.LBB37_14:
	beqz	a2, .LBB37_8
# %bb.15:
	addi	a2, a2, 1
	mv	s2, a0
	mv	a0, s6
	mv	s0, a1
	mv	a1, s1
	call	memcpy
	lw	a0, 4(s0)
	lw	a1, 0(s0)
	sw	a0, 4(s2)
	sw	zero, 4(s0)
	j	.LBB37_17
.LBB37_16:
	addi	a2, s5, 1
	mv	a0, s1
	mv	a1, s6
	call	memcpy
	lw	a0, 4(s4)
	lw	a1, 0(s4)
	sw	a0, 4(s3)
	sw	zero, 4(s4)
.LBB37_17:
	sb	zero, 0(a1)
	j	.LBB37_9
.Lfunc_end37:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_, .Lfunc_end37-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_,"axG",@progbits,_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_,comdat
	.weak	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_ # -- Begin function _ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
	.p2align	1
	.type	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_,@function
_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_: # @_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
	.cfi_startproc
# %bb.0:
	beq	a0, a1, .LBB38_48
# %bb.1:
	addi	sp, sp, -96
	.cfi_def_cfa_offset 96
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
	mv	s3, a1
	mv	s4, a0
	addi	a0, a0, 24
	beq	a0, a1, .LBB38_47
# %bb.2:
	li	s9, 0
	addi	a1, s4, 8
	sw	a1, 12(sp)                      # 4-byte Folded Spill
	li	s6, 24
	addi	s2, s4, 32
	lui	a1, 699051
	addi	a1, a1, -1365
	sw	a1, 16(sp)                      # 4-byte Folded Spill
	mv	s0, s4
	j	.LBB38_5
.LBB38_3:                               #   in Loop: Header=BB38_5 Depth=1
	mv	a0, s10
	call	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
.LBB38_4:                               #   in Loop: Header=BB38_5 Depth=1
	addi	a0, s10, 24
	addi	s2, s2, 24
	addi	s9, s9, 1
	mv	s0, s10
	beq	a0, s3, .LBB38_47
.LBB38_5:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB38_21 Depth 2
	mul	s5, s9, s6
	add	a1, s6, s5
	lw	a2, 16(sp)                      # 4-byte Folded Reload
	mulhu	a1, a1, a2
	srli	s11, a1, 4
	mv	s10, a0
	mv	s7, s11
	blez	s11, .LBB38_7
# %bb.6:                                #   in Loop: Header=BB38_5 Depth=1
	li	s7, 1
.LBB38_7:                               #   in Loop: Header=BB38_5 Depth=1
	lw	s1, 28(s0)
	lw	s8, 4(s4)
	mv	a2, s8
	bltu	s8, s1, .LBB38_9
# %bb.8:                                #   in Loop: Header=BB38_5 Depth=1
	mv	a2, s1
.LBB38_9:                               #   in Loop: Header=BB38_5 Depth=1
	beqz	a2, .LBB38_12
# %bb.10:                               #   in Loop: Header=BB38_5 Depth=1
	lw	a1, 0(s4)
	lw	a0, 0(s10)
	call	memcmp
	beqz	a0, .LBB38_12
# %bb.11:                               #   in Loop: Header=BB38_5 Depth=1
	bgez	a0, .LBB38_3
	j	.LBB38_13
.LBB38_12:                              #   in Loop: Header=BB38_5 Depth=1
	sub	a0, s1, s8
	bgez	a0, .LBB38_3
.LBB38_13:                              #   in Loop: Header=BB38_5 Depth=1
	addi	a0, sp, 28
	sw	a0, 20(sp)
	lw	a1, 0(s10)
	addi	s8, s0, 32
	beq	a1, s8, .LBB38_15
# %bb.14:                               #   in Loop: Header=BB38_5 Depth=1
	lw	a0, 0(s8)
	sw	a1, 20(sp)
	sw	a0, 28(sp)
	j	.LBB38_16
.LBB38_15:                              #   in Loop: Header=BB38_5 Depth=1
	addi	a2, s1, 1
	call	memcpy
	lw	s1, 28(s0)
.LBB38_16:                              #   in Loop: Header=BB38_5 Depth=1
	sw	s1, 24(sp)
	sw	s8, 0(s10)
	sw	zero, 28(s0)
	sub	a0, s10, s4
	sb	zero, 32(s0)
	blez	a0, .LBB38_32
# %bb.17:                               #   in Loop: Header=BB38_5 Depth=1
	add	s5, s5, s4
	mul	a0, s7, s6
	mul	a1, s11, s6
	sub	a0, a0, a1
	add	a0, a0, s5
	addi	s0, a0, 8
	mv	s5, s2
	mv	s7, s10
	j	.LBB38_21
.LBB38_18:                              #   in Loop: Header=BB38_21 Depth=2
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
.LBB38_19:                              #   in Loop: Header=BB38_21 Depth=2
	lw	a0, -28(s11)
	lw	a1, -8(s11)
	sw	a0, -4(s11)
	add	a0, a0, a1
	sb	zero, 0(a0)
	lw	a0, -32(s11)
.LBB38_20:                              #   in Loop: Header=BB38_21 Depth=2
	addi	s7, s7, -24
	sw	zero, -28(s11)
	sb	zero, 0(a0)
	beq	s5, s0, .LBB38_32
.LBB38_21:                              #   Parent Loop BB38_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	mv	s11, s5
	lw	a0, -8(s5)
	addi	s5, s5, -24
	beq	s11, a0, .LBB38_25
# %bb.22:                               #   in Loop: Header=BB38_21 Depth=2
	lw	a1, -32(s11)
	beq	s5, a1, .LBB38_27
# %bb.23:                               #   in Loop: Header=BB38_21 Depth=2
	lw	a3, -28(s11)
	lw	a4, -24(s11)
	lw	a2, 0(s11)
	sw	a1, -8(s11)
	sw	a3, -4(s11)
	sw	a4, 0(s11)
	beqz	a0, .LBB38_30
# %bb.24:                               #   in Loop: Header=BB38_21 Depth=2
	sw	a0, -32(s11)
	sw	a2, -24(s11)
	j	.LBB38_20
.LBB38_25:                              #   in Loop: Header=BB38_21 Depth=2
	lw	a2, -32(s11)
	addi	a1, s11, -24
	beq	a1, a2, .LBB38_27
# %bb.26:                               #   in Loop: Header=BB38_21 Depth=2
	lw	a3, -28(s11)
	lw	a4, -24(s11)
	sw	a2, -8(s11)
	sw	a3, -4(s11)
	sw	a4, 0(a0)
	j	.LBB38_31
.LBB38_27:                              #   in Loop: Header=BB38_21 Depth=2
	lw	a2, -28(s11)
	beqz	a2, .LBB38_19
# %bb.28:                               #   in Loop: Header=BB38_21 Depth=2
	li	a3, 1
	beq	a2, a3, .LBB38_18
# %bb.29:                               #   in Loop: Header=BB38_21 Depth=2
	call	memcpy
	j	.LBB38_19
.LBB38_30:                              #   in Loop: Header=BB38_21 Depth=2
	addi	a1, s7, -16
.LBB38_31:                              #   in Loop: Header=BB38_21 Depth=2
	sw	a1, -32(s11)
	mv	a0, a1
	j	.LBB38_20
.LBB38_32:                              #   in Loop: Header=BB38_5 Depth=1
	lw	a0, 0(s4)
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	beq	a0, a1, .LBB38_36
# %bb.33:                               #   in Loop: Header=BB38_5 Depth=1
	lw	a1, 20(sp)
	lw	a2, 24(sp)
	addi	s0, sp, 28
	beq	a1, s0, .LBB38_39
# %bb.34:                               #   in Loop: Header=BB38_5 Depth=1
	sw	a1, 0(s4)
	sw	a2, 4(s4)
	lw	a2, 28(sp)
	lw	a1, 8(s4)
	sw	a2, 8(s4)
	beqz	a0, .LBB38_38
# %bb.35:                               #   in Loop: Header=BB38_5 Depth=1
	sw	a0, 20(sp)
	sw	a1, 28(sp)
	mv	a1, a0
	j	.LBB38_45
.LBB38_36:                              #   in Loop: Header=BB38_5 Depth=1
	lw	a1, 20(sp)
	lw	a2, 24(sp)
	addi	s0, sp, 28
	beq	a1, s0, .LBB38_39
# %bb.37:                               #   in Loop: Header=BB38_5 Depth=1
	sw	a1, 0(s4)
	sw	a2, 4(s4)
	lw	a0, 28(sp)
	sw	a0, 8(s4)
.LBB38_38:                              #   in Loop: Header=BB38_5 Depth=1
	sw	s0, 20(sp)
	mv	a1, s0
	j	.LBB38_45
.LBB38_39:                              #   in Loop: Header=BB38_5 Depth=1
	mv	a1, s0
	addi	a3, sp, 20
	beq	a3, s4, .LBB38_45
# %bb.40:                               #   in Loop: Header=BB38_5 Depth=1
	beqz	a2, .LBB38_44
# %bb.41:                               #   in Loop: Header=BB38_5 Depth=1
	li	a1, 1
	bne	a2, a1, .LBB38_43
# %bb.42:                               #   in Loop: Header=BB38_5 Depth=1
	lbu	a1, 28(sp)
	sb	a1, 0(a0)
	j	.LBB38_44
.LBB38_43:                              #   in Loop: Header=BB38_5 Depth=1
	mv	a1, s0
	call	memcpy
.LBB38_44:                              #   in Loop: Header=BB38_5 Depth=1
	lw	a0, 24(sp)
	lw	a1, 0(s4)
	sw	a0, 4(s4)
	add	a0, a0, a1
	sb	zero, 0(a0)
	lw	a1, 20(sp)
.LBB38_45:                              #   in Loop: Header=BB38_5 Depth=1
	sw	zero, 24(sp)
	sb	zero, 0(a1)
	lw	a0, 20(sp)
	beq	a0, s0, .LBB38_4
# %bb.46:                               #   in Loop: Header=BB38_5 Depth=1
	call	_ZdlPv
	j	.LBB38_4
.LBB38_47:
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
	addi	sp, sp, 96
.LBB38_48:
	ret
.Lfunc_end38:
	.size	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_, .Lfunc_end38-_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_,"axG",@progbits,_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_,comdat
	.weak	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_ # -- Begin function _ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
	.p2align	1
	.type	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_,@function
_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_: # @_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
	.cfi_startproc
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
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	mv	s3, a0
	addi	s2, sp, 16
	sw	s2, 8(sp)
	lw	a1, 0(a0)
	addi	s0, a0, 8
	beq	a1, s0, .LBB39_2
# %bb.1:
	lw	a0, 8(s3)
	sw	a0, 16(sp)
	lw	s4, 4(s3)
	sw	a1, 8(sp)
	j	.LBB39_3
.LBB39_2:
	lw	s4, 4(s3)
	addi	a2, s4, 1
	mv	a0, s2
	call	memcpy
.LBB39_3:
	sw	s4, 12(sp)
	sw	s0, 0(s3)
	sw	zero, 4(s3)
	sb	zero, 8(s3)
	li	s5, 1
	j	.LBB39_7
.LBB39_4:                               #   in Loop: Header=BB39_7 Depth=1
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
.LBB39_5:                               #   in Loop: Header=BB39_7 Depth=1
	lw	a0, -28(s0)
	lw	a1, -8(s0)
	sw	a0, -4(s0)
	add	a0, a0, a1
	sb	zero, 0(a0)
	lw	a0, -32(s0)
.LBB39_6:                               #   in Loop: Header=BB39_7 Depth=1
	sw	zero, -28(s0)
	sb	zero, 0(a0)
	lw	s4, 12(sp)
	addi	s3, s3, -24
	mv	s0, s6
.LBB39_7:                               # =>This Inner Loop Header: Depth=1
	lw	s1, -28(s0)
	mv	a2, s1
	bltu	s1, s4, .LBB39_9
# %bb.8:                                #   in Loop: Header=BB39_7 Depth=1
	mv	a2, s4
.LBB39_9:                               #   in Loop: Header=BB39_7 Depth=1
	beqz	a2, .LBB39_11
# %bb.10:                               #   in Loop: Header=BB39_7 Depth=1
	lw	a1, -32(s0)
	lw	a0, 8(sp)
	call	memcmp
	mv	a1, a0
	bnez	a0, .LBB39_12
.LBB39_11:                              #   in Loop: Header=BB39_7 Depth=1
	sub	a1, s4, s1
.LBB39_12:                              #   in Loop: Header=BB39_7 Depth=1
	lw	a0, -8(s0)
	bgez	a1, .LBB39_24
# %bb.13:                               #   in Loop: Header=BB39_7 Depth=1
	addi	s6, s0, -24
	beq	s0, a0, .LBB39_17
# %bb.14:                               #   in Loop: Header=BB39_7 Depth=1
	lw	a1, -32(s0)
	beq	s6, a1, .LBB39_19
# %bb.15:                               #   in Loop: Header=BB39_7 Depth=1
	lw	a3, -24(s0)
	lw	a2, 0(s0)
	sw	a1, -8(s0)
	sw	s1, -4(s0)
	sw	a3, 0(s0)
	beqz	a0, .LBB39_22
# %bb.16:                               #   in Loop: Header=BB39_7 Depth=1
	sw	a0, -32(s0)
	sw	a2, -24(s0)
	j	.LBB39_6
.LBB39_17:                              #   in Loop: Header=BB39_7 Depth=1
	lw	a2, -32(s0)
	addi	a1, s0, -24
	beq	a1, a2, .LBB39_19
# %bb.18:                               #   in Loop: Header=BB39_7 Depth=1
	lw	a0, -24(s0)
	sw	a2, -8(s0)
	sw	s1, -4(s0)
	sw	a0, 0(s0)
	j	.LBB39_23
.LBB39_19:                              #   in Loop: Header=BB39_7 Depth=1
	beqz	s1, .LBB39_5
# %bb.20:                               #   in Loop: Header=BB39_7 Depth=1
	beq	s1, s5, .LBB39_4
# %bb.21:                               #   in Loop: Header=BB39_7 Depth=1
	mv	a2, s1
	call	memcpy
	j	.LBB39_5
.LBB39_22:                              #   in Loop: Header=BB39_7 Depth=1
	addi	a1, s3, -16
.LBB39_23:                              #   in Loop: Header=BB39_7 Depth=1
	sw	a1, -32(s0)
	mv	a0, a1
	j	.LBB39_6
.LBB39_24:
	beq	s0, a0, .LBB39_28
# %bb.25:
	lw	a1, 8(sp)
	beq	a1, s2, .LBB39_31
# %bb.26:
	sw	a1, -8(s0)
	sw	s4, -4(s0)
	lw	a2, 16(sp)
	lw	a1, 0(s0)
	sw	a2, 0(s0)
	beqz	a0, .LBB39_30
# %bb.27:
	sw	a0, 8(sp)
	sw	a1, 16(sp)
	mv	a1, a0
	j	.LBB39_37
.LBB39_28:
	lw	a1, 8(sp)
	beq	a1, s2, .LBB39_31
# %bb.29:
	sw	a1, -8(s0)
	sw	s4, -4(s0)
	lw	a1, 16(sp)
	sw	a1, 0(a0)
.LBB39_30:
	sw	s2, 8(sp)
	mv	a1, s2
	j	.LBB39_37
.LBB39_31:
	addi	a2, s0, -8
	addi	a3, sp, 8
	mv	a1, s2
	beq	a2, a3, .LBB39_37
# %bb.32:
	beqz	s4, .LBB39_36
# %bb.33:
	li	a1, 1
	bne	s4, a1, .LBB39_35
# %bb.34:
	lbu	a1, 16(sp)
	sb	a1, 0(a0)
	j	.LBB39_36
.LBB39_35:
	mv	a1, s2
	mv	a2, s4
	call	memcpy
.LBB39_36:
	lw	a0, 12(sp)
	lw	a1, -8(s0)
	sw	a0, -4(s0)
	add	a0, a0, a1
	sb	zero, 0(a0)
	lw	a1, 8(sp)
.LBB39_37:
	sw	zero, 12(sp)
	sb	zero, 0(a1)
	lw	a0, 8(sp)
	beq	a0, s2, .LBB39_39
# %bb.38:
	call	_ZdlPv
.LBB39_39:
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	lw	s5, 36(sp)                      # 4-byte Folded Reload
	lw	s6, 32(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.Lfunc_end39:
	.size	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_, .Lfunc_end39-_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag # -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag
	.p2align	1
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag: # @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag
.Lfunc_begin24:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception24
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
	sw	s11, 12(sp)                     # 4-byte Folded Spill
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
	mv	s2, a4
	mv	s4, a3
	mv	s5, a2
	mv	s6, a1
	mv	s3, a0
	beqz	a1, .LBB40_4
# %bb.1:
	li	a0, -1
	mv	s0, s5
	bne	s5, a0, .LBB40_5
# %bb.2:
	lw	a0, 8(s6)
	lw	a1, 12(s6)
	bgeu	a0, a1, .LBB40_83
# %bb.3:
	lbu	s0, 0(a0)
	j	.LBB40_5
.LBB40_4:
	mv	s0, s5
.LBB40_5:
	addi	a0, s3, 8
	sw	a0, 8(sp)                       # 4-byte Folded Spill
	beqz	s4, .LBB40_53
# %bb.6:
	li	a1, -1
	mv	a0, s2
	bne	s2, a1, .LBB40_54
# %bb.7:
	lw	a0, 8(s4)
	lw	a1, 12(s4)
	bgeu	a0, a1, .LBB40_84
# %bb.8:
	li	a0, -1
	beq	s0, a0, .LBB40_55
.LBB40_9:
	li	s9, 0
.LBB40_10:
	li	s7, 15
	li	s10, -1
	lui	s8, 524288
	addi	s8, s8, -1
	bnez	s6, .LBB40_12
.LBB40_11:
	mv	s0, s5
	bnez	s4, .LBB40_15
	j	.LBB40_20
.LBB40_12:
	bne	s5, s10, .LBB40_11
# %bb.13:
	lw	a0, 8(s6)
	lw	a1, 12(s6)
	bgeu	a0, a1, .LBB40_18
# %bb.14:
	lbu	s0, 0(a0)
	beqz	s4, .LBB40_20
.LBB40_15:
	bne	s2, s10, .LBB40_20
# %bb.16:
	lw	a0, 8(s4)
	lw	a1, 12(s4)
	bgeu	a0, a1, .LBB40_38
.LBB40_17:
	beq	s0, s10, .LBB40_21
	j	.LBB40_52
.LBB40_18:
	lw	a0, 0(s6)
	lw	a1, 36(a0)
.Ltmp983:
	mv	a0, s6
	jalr	a1
.Ltmp984:
# %bb.19:
	mv	s0, a0
	addi	a0, a0, 1
	seqz	a0, a0
	addi	a0, a0, -1
	and	s6, a0, s6
	bnez	s4, .LBB40_15
.LBB40_20:
	sltiu	a0, s2, -1
	addi	s0, s0, 1
	seqz	a1, s0
	bne	a0, a1, .LBB40_52
.LBB40_21:
	bne	s9, s7, .LBB40_42
.LBB40_22:
	addi	a0, s7, 1
	bltz	a0, .LBB40_87
# %bb.23:
	beq	s7, s10, .LBB40_29
# %bb.24:
	slli	a1, s7, 1
	mv	s11, a1
	bltu	a1, s8, .LBB40_27
# %bb.25:
	mv	s11, s8
	bgeu	a0, a1, .LBB40_28
.LBB40_26:
	addi	a0, s11, 1
	bgez	a0, .LBB40_30
	j	.LBB40_81
.LBB40_27:
	bltu	a0, a1, .LBB40_26
.LBB40_28:
	mv	s11, a0
	addi	a0, a0, 1
	bgez	a0, .LBB40_30
	j	.LBB40_81
.LBB40_29:
	li	s11, 0
	li	a0, 1
.LBB40_30:
.Ltmp989:
	call	_Znwj
.Ltmp990:
# %bb.31:
	mv	s0, a0
	lw	s1, 0(s3)
	beqz	s7, .LBB40_34
# %bb.32:
	li	a0, 1
	bne	s7, a0, .LBB40_37
# %bb.33:
	lbu	a0, 0(s1)
	sb	a0, 0(s0)
.LBB40_34:
	lw	a0, 8(sp)                       # 4-byte Folded Reload
	beq	s1, a0, .LBB40_36
.LBB40_35:
	mv	a0, s1
	call	_ZdlPv
.LBB40_36:
	sw	s0, 0(s3)
	sw	s11, 8(s3)
	bnez	s6, .LBB40_43
	j	.LBB40_46
.LBB40_37:
	mv	a0, s0
	mv	a1, s1
	mv	a2, s7
	call	memcpy
	lw	a0, 8(sp)                       # 4-byte Folded Reload
	bne	s1, a0, .LBB40_35
	j	.LBB40_36
.LBB40_38:
	lw	a0, 0(s4)
	lw	a1, 36(a0)
.Ltmp985:
	mv	a0, s4
	jalr	a1
.Ltmp986:
# %bb.39:
	bne	a0, s10, .LBB40_17
# %bb.40:
	beq	s0, s10, .LBB40_52
# %bb.41:
	li	s4, 0
	beq	s9, s7, .LBB40_22
.LBB40_42:
	lw	s0, 0(s3)
	mv	s11, s7
	beqz	s6, .LBB40_46
.LBB40_43:
	bne	s5, s10, .LBB40_46
# %bb.44:
	lw	a0, 8(s6)
	lw	a1, 12(s6)
	bgeu	a0, a1, .LBB40_50
# %bb.45:
	lbu	s5, 0(a0)
.LBB40_46:
	add	s0, s0, s9
	sb	s5, 0(s0)
	lw	a0, 8(s6)
	lw	a1, 12(s6)
	bgeu	a0, a1, .LBB40_49
# %bb.47:
	addi	a0, a0, 1
	sw	a0, 8(s6)
.LBB40_48:
	addi	s9, s9, 1
	li	s5, -1
	mv	s7, s11
	bnez	s6, .LBB40_12
	j	.LBB40_11
.LBB40_49:
	lw	a0, 0(s6)
	lw	a1, 40(a0)
.Ltmp995:
	mv	a0, s6
	jalr	a1
.Ltmp996:
	j	.LBB40_48
.LBB40_50:
	lw	a0, 0(s6)
	lw	a1, 36(a0)
.Ltmp992:
	mv	a0, s6
	jalr	a1
.Ltmp993:
# %bb.51:
	mv	s5, a0
	addi	a0, a0, 1
	seqz	a0, a0
	addi	a0, a0, -1
	and	s6, a0, s6
	j	.LBB40_46
.LBB40_52:
	lw	a0, 0(s3)
	sw	s9, 4(s3)
	add	a0, a0, s9
	sb	zero, 0(a0)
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
	lw	s11, 12(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB40_53:
	mv	a0, s2
.LBB40_54:
	addi	s0, s0, 1
	seqz	a1, s0
	addi	a0, a0, 1
	seqz	a0, a0
	beq	a1, a0, .LBB40_9
.LBB40_55:
	beqz	s6, .LBB40_59
# %bb.56:
	li	a0, -1
	bne	s5, a0, .LBB40_59
# %bb.57:
	lw	a0, 8(s6)
	lw	a1, 12(s6)
	bgeu	a0, a1, .LBB40_86
# %bb.58:
	lbu	s5, 0(a0)
.LBB40_59:
	lw	a0, 8(sp)                       # 4-byte Folded Reload
	sb	s5, 0(a0)
	lw	a0, 8(s6)
	lw	a1, 12(s6)
	bgeu	a0, a1, .LBB40_85
# %bb.60:
	addi	a0, a0, 1
	sw	a0, 8(s6)
.LBB40_61:
	addi	s1, s3, 9
	li	s9, 1
	li	s7, -1
	li	s10, 15
	li	s5, -1
.LBB40_62:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 8(s6)
	lw	a1, 12(s6)
	bgeu	a0, a1, .LBB40_67
# %bb.63:                               #   in Loop: Header=BB40_62 Depth=1
	lbu	s0, 0(a0)
	beqz	s4, .LBB40_68
.LBB40_64:                              #   in Loop: Header=BB40_62 Depth=1
	bne	s2, s7, .LBB40_68
# %bb.65:                               #   in Loop: Header=BB40_62 Depth=1
	lw	a0, 8(s4)
	lw	a1, 12(s4)
	bgeu	a0, a1, .LBB40_80
# %bb.66:                               #   in Loop: Header=BB40_62 Depth=1
	lbu	a0, 0(a0)
	j	.LBB40_69
.LBB40_67:                              #   in Loop: Header=BB40_62 Depth=1
	lw	a0, 0(s6)
	lw	a1, 36(a0)
	mv	a0, s6
	jalr	a1
	mv	s0, a0
	addi	a0, a0, 1
	seqz	a0, a0
	addi	a0, a0, -1
	and	s6, a0, s6
	bnez	s4, .LBB40_64
.LBB40_68:                              #   in Loop: Header=BB40_62 Depth=1
	mv	a0, s2
.LBB40_69:                              #   in Loop: Header=BB40_62 Depth=1
	addi	s0, s0, 1
	seqz	a1, s0
	addi	a0, a0, 1
	seqz	a0, a0
	beq	a1, a0, .LBB40_10
# %bb.70:                               #   in Loop: Header=BB40_62 Depth=1
	bgeu	s9, s10, .LBB40_10
# %bb.71:                               #   in Loop: Header=BB40_62 Depth=1
	beqz	s6, .LBB40_74
# %bb.72:                               #   in Loop: Header=BB40_62 Depth=1
	lw	a0, 8(s6)
	lw	a1, 12(s6)
	bgeu	a0, a1, .LBB40_79
# %bb.73:                               #   in Loop: Header=BB40_62 Depth=1
	lbu	a0, 0(a0)
	j	.LBB40_75
.LBB40_74:                              #   in Loop: Header=BB40_62 Depth=1
	li	a0, -1
.LBB40_75:                              #   in Loop: Header=BB40_62 Depth=1
	sb	a0, 0(s1)
	lw	a0, 8(s6)
	lw	a1, 12(s6)
	bgeu	a0, a1, .LBB40_78
# %bb.76:                               #   in Loop: Header=BB40_62 Depth=1
	addi	a0, a0, 1
	sw	a0, 8(s6)
.LBB40_77:                              #   in Loop: Header=BB40_62 Depth=1
	addi	s1, s1, 1
	addi	s9, s9, 1
	j	.LBB40_62
.LBB40_78:                              #   in Loop: Header=BB40_62 Depth=1
	lw	a0, 0(s6)
	lw	a1, 40(a0)
	mv	a0, s6
	jalr	a1
	j	.LBB40_77
.LBB40_79:                              #   in Loop: Header=BB40_62 Depth=1
	lw	a0, 0(s6)
	lw	a1, 36(a0)
	mv	a0, s6
	jalr	a1
	addi	a1, a0, 1
	seqz	a1, a1
	addi	a1, a1, -1
	and	s6, a1, s6
	j	.LBB40_75
.LBB40_80:                              #   in Loop: Header=BB40_62 Depth=1
	lw	a0, 0(s4)
	lw	a1, 36(a0)
	mv	a0, s4
	jalr	a1
	addi	a1, a0, 1
	seqz	a1, a1
	addi	a1, a1, -1
	and	s4, a1, s4
	j	.LBB40_69
.LBB40_81:
.Ltmp987:
	call	_ZSt17__throw_bad_allocv
.Ltmp988:
# %bb.82:
.LBB40_83:
	lw	a0, 0(s6)
	lw	a1, 36(a0)
	mv	a0, s6
	jalr	a1
	mv	s0, a0
	addi	a0, a0, 1
	seqz	a0, a0
	addi	a0, a0, -1
	and	s6, a0, s6
	j	.LBB40_5
.LBB40_84:
	lw	a0, 0(s4)
	lw	a1, 36(a0)
	mv	a0, s4
	jalr	a1
	addi	a1, a0, 1
	seqz	a1, a1
	addi	a1, a1, -1
	and	s4, a1, s4
	j	.LBB40_54
.LBB40_85:
	lw	a0, 0(s6)
	lw	a1, 40(a0)
	mv	a0, s6
	jalr	a1
	j	.LBB40_61
.LBB40_86:
	lw	a0, 0(s6)
	lw	a1, 36(a0)
	mv	a0, s6
	jalr	a1
	mv	s5, a0
	addi	a0, a0, 1
	seqz	a0, a0
	addi	a0, a0, -1
	and	s6, a0, s6
	j	.LBB40_59
.LBB40_87:
.Ltmp998:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.Ltmp999:
# %bb.88:
.LBB40_89:
.Ltmp994:
	j	.LBB40_93
.LBB40_90:
.Ltmp997:
	j	.LBB40_93
.LBB40_91:
.Ltmp991:
	j	.LBB40_93
.LBB40_92:
.Ltmp1000:
.LBB40_93:
	lw	a1, 0(s3)
	lw	a2, 8(sp)                       # 4-byte Folded Reload
	beq	a1, a2, .LBB40_95
# %bb.94:
	mv	s0, a0
	mv	a0, a1
	call	_ZdlPv
	mv	a0, s0
.LBB40_95:
	call	_Unwind_Resume
.Lfunc_end40:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag, .Lfunc_end40-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag
	.cfi_endproc
	.section	.gcc_except_table._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag,"aG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag,comdat
	.p2align	2, 0x0
GCC_except_table40:
.Lexception24:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end24-.Lcst_begin24
.Lcst_begin24:
	.word	.Ltmp983-.Lfunc_begin24         # >> Call Site 1 <<
	.word	.Ltmp984-.Ltmp983               #   Call between .Ltmp983 and .Ltmp984
	.word	.Ltmp997-.Lfunc_begin24         #     jumps to .Ltmp997
	.byte	0                               #   On action: cleanup
	.word	.Ltmp989-.Lfunc_begin24         # >> Call Site 2 <<
	.word	.Ltmp990-.Ltmp989               #   Call between .Ltmp989 and .Ltmp990
	.word	.Ltmp991-.Lfunc_begin24         #     jumps to .Ltmp991
	.byte	0                               #   On action: cleanup
	.word	.Ltmp990-.Lfunc_begin24         # >> Call Site 3 <<
	.word	.Ltmp985-.Ltmp990               #   Call between .Ltmp990 and .Ltmp985
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp985-.Lfunc_begin24         # >> Call Site 4 <<
	.word	.Ltmp996-.Ltmp985               #   Call between .Ltmp985 and .Ltmp996
	.word	.Ltmp997-.Lfunc_begin24         #     jumps to .Ltmp997
	.byte	0                               #   On action: cleanup
	.word	.Ltmp992-.Lfunc_begin24         # >> Call Site 5 <<
	.word	.Ltmp993-.Ltmp992               #   Call between .Ltmp992 and .Ltmp993
	.word	.Ltmp994-.Lfunc_begin24         #     jumps to .Ltmp994
	.byte	0                               #   On action: cleanup
	.word	.Ltmp993-.Lfunc_begin24         # >> Call Site 6 <<
	.word	.Ltmp987-.Ltmp993               #   Call between .Ltmp993 and .Ltmp987
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp987-.Lfunc_begin24         # >> Call Site 7 <<
	.word	.Ltmp988-.Ltmp987               #   Call between .Ltmp987 and .Ltmp988
	.word	.Ltmp1000-.Lfunc_begin24        #     jumps to .Ltmp1000
	.byte	0                               #   On action: cleanup
	.word	.Ltmp988-.Lfunc_begin24         # >> Call Site 8 <<
	.word	.Ltmp998-.Ltmp988               #   Call between .Ltmp988 and .Ltmp998
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp998-.Lfunc_begin24         # >> Call Site 9 <<
	.word	.Ltmp999-.Ltmp998               #   Call between .Ltmp998 and .Ltmp999
	.word	.Ltmp1000-.Lfunc_begin24        #     jumps to .Ltmp1000
	.byte	0                               #   On action: cleanup
	.word	.Ltmp999-.Lfunc_begin24         # >> Call Site 10 <<
	.word	.Lfunc_end40-.Ltmp999           #   Call between .Ltmp999 and .Lfunc_end40
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end24:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,"axG",@progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,comdat
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_ # -- Begin function _ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.p2align	1
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,@function
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_: # @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.cfi_startproc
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
	sw	s11, 12(sp)                     # 4-byte Folded Spill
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
	mv	s2, a0
	lw	s6, 4(a0)
	lw	s7, 0(a0)
	sub	a0, s6, s7
	lui	a3, 524288
	addi	a3, a3, -8
	beq	a0, a3, .LBB41_28
# %bb.1:
	mv	s4, a2
	mv	s8, a1
	srai	a1, a0, 3
	lui	a0, 699051
	addi	a0, a0, -1365
	mul	a2, a1, a0
	seqz	a1, a2
	add	a1, a1, a2
	add	a2, a2, a1
	lui	a3, 21845
	addi	s5, a3, 1365
	mv	a3, a2
	bltu	a2, s5, .LBB41_3
# %bb.2:
	mv	a3, s5
.LBB41_3:
	bltu	a2, a1, .LBB41_5
# %bb.4:
	mv	s5, a3
.LBB41_5:
	sub	a1, s8, s7
	srai	a1, a1, 3
	mul	s9, a1, a0
	beqz	s5, .LBB41_7
# %bb.6:
	li	a0, 24
	mul	a0, s5, a0
	call	_Znwj
	mv	s3, a0
	j	.LBB41_8
.LBB41_7:
	li	s3, 0
.LBB41_8:
	li	a0, 24
	mul	a2, s9, a0
	lw	a1, 0(s4)
	add	a2, a2, s3
	addi	a0, a2, 8
	addi	s0, s4, 8
	sw	a0, 0(a2)
	beq	a1, s0, .LBB41_10
# %bb.9:
	lw	a3, 8(s4)
	lw	s1, 4(s4)
	sw	a1, 0(a2)
	sw	a3, 0(a0)
	j	.LBB41_11
.LBB41_10:
	lw	s1, 4(s4)
	addi	a2, s1, 1
	call	memcpy
.LBB41_11:
	li	a0, 24
	mul	a0, s9, a0
	add	a0, a0, s3
	sw	s1, 4(a0)
	sw	s0, 0(s4)
	sw	zero, 4(s4)
	sb	zero, 8(s4)
	mv	s4, s3
	beq	s7, s8, .LBB41_18
# %bb.12:
	li	s1, 0
	j	.LBB41_15
.LBB41_13:                              #   in Loop: Header=BB41_15 Depth=1
	lw	a0, 0(s4)
	lw	s10, 4(s0)
	sw	a1, 0(s9)
	sw	a0, 8(s9)
.LBB41_14:                              #   in Loop: Header=BB41_15 Depth=1
	sw	s10, 4(s9)
	sw	s4, 0(s0)
	sw	zero, 4(s0)
	addi	s1, s1, 24
	add	a0, s7, s1
	sb	zero, 0(s4)
	beq	a0, s8, .LBB41_17
.LBB41_15:                              # =>This Inner Loop Header: Depth=1
	add	s0, s7, s1
	lw	a1, 0(s0)
	add	s9, s3, s1
	addi	a0, s9, 8
	addi	s4, s0, 8
	sw	a0, 0(s9)
	bne	s4, a1, .LBB41_13
# %bb.16:                               #   in Loop: Header=BB41_15 Depth=1
	lw	s10, 4(s0)
	addi	a2, s10, 1
	call	memcpy
	j	.LBB41_14
.LBB41_17:
	add	s4, s3, s1
.LBB41_18:
	beq	s6, s8, .LBB41_27
# %bb.19:
	li	s1, 0
	j	.LBB41_22
.LBB41_20:                              #   in Loop: Header=BB41_22 Depth=1
	lw	a0, 0(s9)
	lw	s11, 4(s0)
	sw	a1, 24(s10)
	sw	a0, 32(s10)
.LBB41_21:                              #   in Loop: Header=BB41_22 Depth=1
	sw	s11, 28(s10)
	sw	s9, 0(s0)
	sw	zero, 4(s0)
	addi	s1, s1, 24
	add	a0, s8, s1
	sb	zero, 0(s9)
	beq	a0, s6, .LBB41_24
.LBB41_22:                              # =>This Inner Loop Header: Depth=1
	add	s0, s8, s1
	lw	a1, 0(s0)
	add	s10, s4, s1
	addi	a0, s10, 32
	addi	s9, s0, 8
	sw	a0, 24(s10)
	bne	s9, a1, .LBB41_20
# %bb.23:                               #   in Loop: Header=BB41_22 Depth=1
	lw	s11, 4(s0)
	addi	a2, s11, 1
	call	memcpy
	j	.LBB41_21
.LBB41_24:
	add	s1, s1, s4
	addi	s4, s1, 24
	beqz	s7, .LBB41_26
.LBB41_25:
	mv	a0, s7
	call	_ZdlPv
.LBB41_26:
	sw	s3, 0(s2)
	sw	s4, 4(s2)
	li	a0, 24
	mul	a0, s5, a0
	add	a0, a0, s3
	sw	a0, 8(s2)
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
	lw	s11, 12(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB41_27:
	addi	s4, s4, 24
	bnez	s7, .LBB41_25
	j	.LBB41_26
.LBB41_28:
	lui	a0, %hi(.L.str.61)
	addi	a0, a0, %lo(.L.str.61)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end41:
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_, .Lfunc_end41-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE,"axG",@progbits,_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE,comdat
	.weak	_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE # -- Begin function _ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE
	.p2align	1
	.type	_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE,@function
_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE: # @_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE
.Lfunc_begin25:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception25
# %bb.0:
	addi	sp, sp, -256
	.cfi_def_cfa_offset 256
	sw	ra, 252(sp)                     # 4-byte Folded Spill
	sw	s0, 248(sp)                     # 4-byte Folded Spill
	sw	s1, 244(sp)                     # 4-byte Folded Spill
	sw	s2, 240(sp)                     # 4-byte Folded Spill
	sw	s3, 236(sp)                     # 4-byte Folded Spill
	sw	s4, 232(sp)                     # 4-byte Folded Spill
	sw	s5, 228(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	mv	s3, a1
	mv	s2, a0
	addi	a0, sp, 28
	addi	s0, sp, 28
	call	_ZNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEC1Ev
	lbu	a1, 4(s3)
	lw	a0, 28(sp)
	sb	a1, 4(sp)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a0, 8(a0)
	beqz	a0, .LBB42_2
# %bb.1:
.Ltmp1001:
	addi	a0, sp, 28
	addi	a1, sp, 4
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp1002:
	j	.LBB42_3
.LBB42_2:
.Ltmp1003:
	addi	a0, sp, 28
	call	_ZNSo3putEc
.Ltmp1004:
.LBB42_3:
	lw	a0, 0(s3)
	lw	s1, 4(a0)
	beqz	s1, .LBB42_14
# %bb.4:
	lw	s0, 0(a0)
	addi	s5, sp, 36
	j	.LBB42_7
.LBB42_5:                               #   in Loop: Header=BB42_7 Depth=1
.Ltmp1011:
	addi	a0, sp, 28
	mv	a1, s4
	call	_ZNSo3putEc
.Ltmp1012:
.LBB42_6:                               #   in Loop: Header=BB42_7 Depth=1
	addi	s1, s1, -1
	addi	s0, s0, 1
	beqz	s1, .LBB42_14
.LBB42_7:                               # =>This Inner Loop Header: Depth=1
	lbu	s4, 0(s0)
	lbu	a0, 4(s3)
	lbu	a1, 5(s3)
	beq	s4, a0, .LBB42_9
# %bb.8:                                #   in Loop: Header=BB42_7 Depth=1
	bne	s4, a1, .LBB42_12
.LBB42_9:                               #   in Loop: Header=BB42_7 Depth=1
	lw	a0, 28(sp)
	sb	a1, 4(sp)
	lw	a0, -12(a0)
	add	a0, a0, s5
	lw	a0, 0(a0)
	beqz	a0, .LBB42_11
# %bb.10:                               #   in Loop: Header=BB42_7 Depth=1
.Ltmp1005:
	addi	a0, sp, 28
	addi	a1, sp, 4
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp1006:
	j	.LBB42_12
.LBB42_11:                              #   in Loop: Header=BB42_7 Depth=1
.Ltmp1007:
	addi	a0, sp, 28
	call	_ZNSo3putEc
.Ltmp1008:
.LBB42_12:                              #   in Loop: Header=BB42_7 Depth=1
	lw	a0, 28(sp)
	sb	s4, 4(sp)
	lw	a0, -12(a0)
	add	a0, a0, s5
	lw	a0, 0(a0)
	beqz	a0, .LBB42_5
# %bb.13:                               #   in Loop: Header=BB42_7 Depth=1
.Ltmp1009:
	addi	a0, sp, 28
	addi	a1, sp, 4
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp1010:
	j	.LBB42_6
.LBB42_14:
	lbu	a1, 4(s3)
	lw	a0, 28(sp)
	sb	a1, 4(sp)
	lw	a0, -12(a0)
	addi	a2, sp, 28
	add	a0, a0, a2
	lw	a0, 8(a0)
	beqz	a0, .LBB42_16
# %bb.15:
.Ltmp1014:
	addi	a0, sp, 28
	addi	a1, sp, 4
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp1015:
	j	.LBB42_17
.LBB42_16:
.Ltmp1016:
	addi	a0, sp, 28
	call	_ZNSo3putEc
.Ltmp1017:
.LBB42_17:
	lw	a0, 52(sp)
	lw	a1, 44(sp)
	addi	s1, sp, 12
	sw	s1, 4(sp)
	sw	zero, 8(sp)
	sb	zero, 12(sp)
	mv	a4, a0
	bltu	a1, a0, .LBB42_19
# %bb.18:
	mv	a4, a1
.LBB42_19:
	beqz	a0, .LBB42_22
# %bb.20:
	beqz	a4, .LBB42_22
# %bb.21:
	lw	a3, 48(sp)
	sub	a4, a4, a3
.Ltmp1019:
	addi	a0, sp, 4
	li	a1, 0
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp1020:
	j	.LBB42_23
.LBB42_22:
	addi	a1, sp, 68
.Ltmp1021:
	addi	a0, sp, 4
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
.Ltmp1022:
.LBB42_23:
	lw	a1, 4(sp)
	lw	a2, 8(sp)
.Ltmp1024:
	mv	a0, s2
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp1025:
# %bb.24:
	mv	s0, a0
	lw	a0, 4(sp)
	beq	a0, s1, .LBB42_26
# %bb.25:
	call	_ZdlPv
.LBB42_26:
	lui	a0, %hi(_ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE)
	lw	a1, %lo(_ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE)(a0)
	addi	a0, a0, %lo(_ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE)
	sw	a1, 28(sp)
	lw	a1, -12(a1)
	lw	a0, 12(a0)
	addi	a2, sp, 28
	add	a1, a1, a2
	sw	a0, 0(a1)
	lw	a0, 68(sp)
	lui	a1, %hi(_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE+8)
	addi	a1, a1, %lo(_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE+8)
	addi	a2, sp, 76
	sw	a1, 32(sp)
	beq	a0, a2, .LBB42_28
# %bb.27:
	call	_ZdlPv
.LBB42_28:
	lui	a0, %hi(_ZTVSt15basic_streambufIcSt11char_traitsIcEE+8)
	addi	a0, a0, %lo(_ZTVSt15basic_streambufIcSt11char_traitsIcEE+8)
	sw	a0, 32(sp)
	addi	a0, sp, 60
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 92
	call	_ZNSt8ios_baseD2Ev
	mv	a0, s0
	lw	ra, 252(sp)                     # 4-byte Folded Reload
	lw	s0, 248(sp)                     # 4-byte Folded Reload
	lw	s1, 244(sp)                     # 4-byte Folded Reload
	lw	s2, 240(sp)                     # 4-byte Folded Reload
	lw	s3, 236(sp)                     # 4-byte Folded Reload
	lw	s4, 232(sp)                     # 4-byte Folded Reload
	lw	s5, 228(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 256
	ret
.LBB42_29:
.Ltmp1026:
	j	.LBB42_31
.LBB42_30:
.Ltmp1023:
.LBB42_31:
	lw	a1, 4(sp)
	mv	s0, a0
	beq	a1, s1, .LBB42_36
# %bb.32:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB42_36
.LBB42_33:
.Ltmp1018:
	j	.LBB42_35
.LBB42_34:
.Ltmp1013:
.LBB42_35:
	mv	s0, a0
.LBB42_36:
	addi	a0, sp, 28
	call	_ZNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEED1Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end42:
	.size	_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE, .Lfunc_end42-_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE,"aG",@progbits,_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE,comdat
	.p2align	2, 0x0
GCC_except_table42:
.Lexception25:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end25-.Lcst_begin25
.Lcst_begin25:
	.word	.Lfunc_begin25-.Lfunc_begin25   # >> Call Site 1 <<
	.word	.Ltmp1001-.Lfunc_begin25        #   Call between .Lfunc_begin25 and .Ltmp1001
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp1001-.Lfunc_begin25        # >> Call Site 2 <<
	.word	.Ltmp1004-.Ltmp1001             #   Call between .Ltmp1001 and .Ltmp1004
	.word	.Ltmp1018-.Lfunc_begin25        #     jumps to .Ltmp1018
	.byte	0                               #   On action: cleanup
	.word	.Ltmp1011-.Lfunc_begin25        # >> Call Site 3 <<
	.word	.Ltmp1010-.Ltmp1011             #   Call between .Ltmp1011 and .Ltmp1010
	.word	.Ltmp1013-.Lfunc_begin25        #     jumps to .Ltmp1013
	.byte	0                               #   On action: cleanup
	.word	.Ltmp1014-.Lfunc_begin25        # >> Call Site 4 <<
	.word	.Ltmp1017-.Ltmp1014             #   Call between .Ltmp1014 and .Ltmp1017
	.word	.Ltmp1018-.Lfunc_begin25        #     jumps to .Ltmp1018
	.byte	0                               #   On action: cleanup
	.word	.Ltmp1019-.Lfunc_begin25        # >> Call Site 5 <<
	.word	.Ltmp1022-.Ltmp1019             #   Call between .Ltmp1019 and .Ltmp1022
	.word	.Ltmp1023-.Lfunc_begin25        #     jumps to .Ltmp1023
	.byte	0                               #   On action: cleanup
	.word	.Ltmp1024-.Lfunc_begin25        # >> Call Site 6 <<
	.word	.Ltmp1025-.Ltmp1024             #   Call between .Ltmp1024 and .Ltmp1025
	.word	.Ltmp1026-.Lfunc_begin25        #     jumps to .Ltmp1026
	.byte	0                               #   On action: cleanup
	.word	.Ltmp1025-.Lfunc_begin25        # >> Call Site 7 <<
	.word	.Lfunc_end42-.Ltmp1025          #   Call between .Ltmp1025 and .Lfunc_end42
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end25:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_ # -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
	.p2align	1
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_: # @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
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
	beq	a0, a1, .LBB43_16
# %bb.1:
	mv	s0, a0
	lw	s2, 0(a0)
	lw	s1, 4(a1)
	addi	s3, a0, 8
	bne	s2, s3, .LBB43_4
# %bb.2:
	li	a0, 15
	bltu	a0, s1, .LBB43_5
.LBB43_3:
	mv	a0, s2
	bnez	s1, .LBB43_12
	j	.LBB43_15
.LBB43_4:
	lw	a0, 8(s0)
	bgeu	a0, s1, .LBB43_3
.LBB43_5:
	bltz	s1, .LBB43_20
# %bb.6:
	slli	a0, a0, 1
	lui	a2, 524288
	addi	a2, a2, -1
	mv	s4, a0
	bgeu	a0, a2, .LBB43_17
# %bb.7:
	bgeu	s1, a0, .LBB43_18
.LBB43_8:
	addi	a0, s4, 1
	bltz	a0, .LBB43_19
.LBB43_9:
	mv	s5, a1
	call	_Znwj
	beq	s2, s3, .LBB43_11
# %bb.10:
	mv	s3, a0
	mv	a0, s2
	call	_ZdlPv
	mv	a0, s3
.LBB43_11:
	sw	a0, 0(s0)
	sw	s4, 8(s0)
	mv	a1, s5
.LBB43_12:
	lw	a1, 0(a1)
	li	a2, 1
	bne	s1, a2, .LBB43_14
# %bb.13:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	j	.LBB43_15
.LBB43_14:
	mv	a2, s1
	call	memcpy
.LBB43_15:
	lw	a0, 0(s0)
	sw	s1, 4(s0)
	add	a0, a0, s1
	sb	zero, 0(a0)
.LBB43_16:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB43_17:
	mv	s4, a2
	bltu	s1, a0, .LBB43_8
.LBB43_18:
	mv	s4, s1
	addi	a0, s1, 1
	bgez	a0, .LBB43_9
.LBB43_19:
	call	_ZSt17__throw_bad_allocv
.LBB43_20:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end43:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_, .Lfunc_end43-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
	.cfi_endproc
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"lasm_folders"
	.size	.L.str, 13

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"a/b/../c/d"
	.size	.L.str.1, 11

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"\n"
	.size	.L.str.2, 2

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"x/../y"
	.size	.L.str.3, 7

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"one.txt"
	.size	.L.str.4, 8

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"hello"
	.size	.L.str.5, 6

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"a/two.txt"
	.size	.L.str.6, 10

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"twotwo"
	.size	.L.str.7, 7

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"a/c/three"
	.size	.L.str.8, 10

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"link"
	.size	.L.str.10, 5

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"a"
	.size	.L.str.11, 2

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"way"
	.size	.L.str.12, 4

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"nowhere"
	.size	.L.str.13, 8

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"broken"
	.size	.L.str.14, 7

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"a/same"
	.size	.L.str.15, 7

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"."
	.size	.L.str.16, 2

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"-- following"
	.size	.L.str.17, 13

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.18, 13

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"%ju %ju %d %d %d\n"
	.size	.L.str.19, 18

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"way/two.txt"
	.size	.L.str.20, 12

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"a/c/d"
	.size	.L.str.21, 6

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"way/."
	.size	.L.str.22, 6

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"none"
	.size	.L.str.23, 5

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"way/c/../same"
	.size	.L.str.24, 14

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"way/c/../new/./x"
	.size	.L.str.25, 17

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"a/c"
	.size	.L.str.26, 4

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"size of a folder"
	.size	.L.str.27, 17

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"size of nothing"
	.size	.L.str.28, 16

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"one.txt/x"
	.size	.L.str.29, 10

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"folder in a file"
	.size	.L.str.30, 17

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"remove full"
	.size	.L.str.31, 12

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"open nothing"
	.size	.L.str.32, 13

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"read no link"
	.size	.L.str.33, 13

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"copy.txt"
	.size	.L.str.34, 9

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"flat"
	.size	.L.str.35, 5

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"deep"
	.size	.L.str.36, 5

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"deep/link"
	.size	.L.str.37, 10

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"deep/c"
	.size	.L.str.38, 7

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	"-- flat"
	.size	.L.str.39, 8

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"-- deep"
	.size	.L.str.40, 8

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"flat/moved"
	.size	.L.str.41, 11

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	"%zu %s %s\n"
	.size	.L.str.42, 11

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"flat/same"
	.size	.L.str.43, 10

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"%o\n"
	.size	.L.str.44, 4

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"d"
	.size	.L.str.45, 2

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	"b"
	.size	.L.str.46, 2

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	" "
	.size	.L.str.47, 2

	.type	.L.str.48,@object               # @.str.48
.L.str.48:
	.asciz	"/"
	.size	.L.str.48, 2

	.type	.L.str.49,@object               # @.str.49
.L.str.49:
	.asciz	"a//b/../c.tar.gz"
	.size	.L.str.49, 17

	.type	.L.str.50,@object               # @.str.50
.L.str.50:
	.asciz	"/x/y"
	.size	.L.str.50, 5

	.type	.L.str.51,@object               # @.str.51
.L.str.51:
	.asciz	"/x/z/w"
	.size	.L.str.51, 7

	.type	.L.str.52,@object               # @.str.52
.L.str.52:
	.asciz	"basic_string::_M_create"
	.size	.L.str.52, 24

	.type	.L.str.53,@object               # @.str.53
.L.str.53:
	.asciz	"basic_string: construction from null is not valid"
	.size	.L.str.53, 50

	.type	.L.str.54,@object               # @.str.54
.L.str.54:
	.asciz	" link"
	.size	.L.str.54, 6

	.type	.L.str.55,@object               # @.str.55
.L.str.55:
	.asciz	" folder"
	.size	.L.str.55, 8

	.type	.L.str.56,@object               # @.str.56
.L.str.56:
	.asciz	" file "
	.size	.L.str.56, 7

	.type	.L.str.58,@object               # @.str.58
.L.str.58:
	.asciz	"basic_string::_M_replace"
	.size	.L.str.58, 25

	.type	.L.str.60,@object               # @.str.60
.L.str.60:
	.asciz	"basic_string::append"
	.size	.L.str.60, 21

	.type	.L__const._ZNSt8__detail18__to_chars_10_implIyEEvPcjT_.__digits,@object # @__const._ZNSt8__detail18__to_chars_10_implIyEEvPcjT_.__digits
.L__const._ZNSt8__detail18__to_chars_10_implIyEEvPcjT_.__digits:
	.asciz	"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.size	.L__const._ZNSt8__detail18__to_chars_10_implIyEEvPcjT_.__digits, 201

	.type	.L.str.61,@object               # @.str.61
.L.str.61:
	.asciz	"vector::_M_realloc_insert"
	.size	.L.str.61, 26

	.type	.L.str.62,@object               # @.str.62
.L.str.62:
	.asciz	"%s: %d %s\n"
	.size	.L.str.62, 11

	.type	.L.str.63,@object               # @.str.63
.L.str.63:
	.asciz	"ok"
	.size	.L.str.63, 3

	.type	.L.str.64,@object               # @.str.64
.L.str.64:
	.asciz	"nothing thrown"
	.size	.L.str.64, 15

	.type	.L.str.65,@object               # @.str.65
.L.str.65:
	.asciz	"%s | %s | %s | %d\n"
	.size	.L.str.65, 19

	.type	.L.str.66,@object               # @.str.66
.L.str.66:
	.asciz	"other"
	.size	.L.str.66, 6

	.type	.L.str.67,@object               # @.str.67
.L.str.67:
	.asciz	"no/where"
	.size	.L.str.67, 9

	.section	".linker-options","e",@llvm_linker_options
	.data
	.p2align	2, 0x0
.L_ZTINSt10filesystem7__cxx1116filesystem_errorE.DW.stub:
	.word	_ZTINSt10filesystem7__cxx1116filesystem_errorE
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
	.addrsig_sym _ZTINSt10filesystem7__cxx1116filesystem_errorE

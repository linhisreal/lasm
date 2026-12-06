	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"older_folders.cpp"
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
	addi	sp, sp, -432
	.cfi_def_cfa_offset 432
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
	lui	a0, %hi(.L.str)
	addi	a1, a0, %lo(.L.str)
	addi	a0, sp, 368
	li	a2, 2
	call	_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE
.Ltmp0:
	addi	a0, sp, 368
	call	_ZNSt10filesystem10remove_allERKNS_4pathE
.Ltmp1:
# %bb.1:
.Ltmp3:
	lui	a0, %hi(.L.str.1)
	addi	a1, a0, %lo(.L.str.1)
	addi	a0, sp, 352
	li	a2, 2
	call	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
.Ltmp4:
# %bb.2:
.Ltmp6:
	addi	a0, sp, 360
	addi	a1, sp, 368
	addi	a2, sp, 352
	call	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp7:
# %bb.3:
.Ltmp9:
	lui	a0, %hi(.L.str.2)
	addi	a1, a0, %lo(.L.str.2)
	addi	a0, sp, 344
	li	a2, 2
	call	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
.Ltmp10:
# %bb.4:
.Ltmp12:
	addi	a0, sp, 68
	addi	a1, sp, 360
	addi	a2, sp, 344
	call	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp13:
# %bb.5:
.Ltmp15:
	addi	a0, sp, 68
	call	_ZNSt10filesystem18create_directoriesERKNS_4pathE
.Ltmp16:
# %bb.6:
	lw	a1, 72(sp)
	addi	s2, sp, 72
	beqz	a1, .LBB0_8
# %bb.7:
	mv	a0, s2
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_8:
	lw	a1, 68(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	zero, 72(sp)
	bne	a0, a2, .LBB0_135
.LBB0_9:
	lw	a1, 348(sp)
	beqz	a1, .LBB0_11
# %bb.10:
	addi	a0, sp, 348
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_11:
	lw	a1, 344(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	zero, 348(sp)
	bne	a0, a2, .LBB0_137
.LBB0_12:
	lw	a1, 364(sp)
	beqz	a1, .LBB0_14
# %bb.13:
	addi	a0, sp, 364
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_14:
	lw	a1, 360(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	zero, 364(sp)
	bne	a0, a2, .LBB0_139
.LBB0_15:
	lw	a1, 356(sp)
	beqz	a1, .LBB0_17
# %bb.16:
	addi	a0, sp, 356
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_17:
	lw	a1, 352(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	zero, 356(sp)
	bne	a0, a2, .LBB0_141
.LBB0_18:
.Ltmp18:
	lui	a0, %hi(.L.str.1)
	addi	a1, a0, %lo(.L.str.1)
	addi	a0, sp, 344
	li	a2, 2
	call	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
.Ltmp19:
# %bb.19:
.Ltmp21:
	addi	a0, sp, 352
	addi	a1, sp, 368
	addi	a2, sp, 344
	call	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp22:
# %bb.20:
.Ltmp24:
	lui	a0, %hi(.L.str.3)
	addi	a1, a0, %lo(.L.str.3)
	addi	a0, sp, 60
	li	a2, 2
	call	_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE
.Ltmp25:
# %bb.21:
.Ltmp27:
	addi	a0, sp, 360
	addi	a1, sp, 352
	addi	a2, sp, 60
	call	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp28:
# %bb.22:
	lw	a1, 360(sp)
.Ltmp30:
	addi	a0, sp, 68
	li	a2, 16
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode
.Ltmp31:
# %bb.23:
.Ltmp33:
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	addi	a0, sp, 68
	li	a2, 4
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp34:
# %bb.24:
	addi	a0, sp, 68
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	lw	a1, 364(sp)
	beqz	a1, .LBB0_26
# %bb.25:
	addi	a0, sp, 364
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_26:
	lw	a1, 360(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	zero, 364(sp)
	bne	a0, a2, .LBB0_143
.LBB0_27:
	lw	a1, 64(sp)
	beqz	a1, .LBB0_29
# %bb.28:
	addi	a0, sp, 64
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_29:
	lw	a1, 60(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	zero, 64(sp)
	bne	a0, a2, .LBB0_145
.LBB0_30:
	lw	a1, 356(sp)
	beqz	a1, .LBB0_32
# %bb.31:
	addi	a0, sp, 356
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_32:
	lw	a1, 352(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	zero, 356(sp)
	bne	a0, a2, .LBB0_147
.LBB0_33:
	lw	a1, 348(sp)
	beqz	a1, .LBB0_35
# %bb.34:
	addi	a0, sp, 348
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_35:
	lw	a1, 344(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	zero, 348(sp)
	bne	a0, a2, .LBB0_149
.LBB0_36:
	sw	zero, 72(sp)
	sw	zero, 76(sp)
	sw	s2, 80(sp)
	sw	s2, 84(sp)
	sw	zero, 88(sp)
.Ltmp36:
	addi	a0, sp, 360
	addi	a1, sp, 368
	li	a2, 0
	li	a3, 0
	call	_ZNSt10filesystem28recursive_directory_iteratorC2ERKNS_4pathENS_17directory_optionsEPSt10error_code
.Ltmp37:
# %bb.37:
	lw	a0, 360(sp)
	lw	a1, 364(sp)
	sw	a0, 52(sp)
	sw	a1, 56(sp)
	beqz	a1, .LBB0_41
# %bb.38:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_40
# %bb.39:
	lw	a2, 4(a1)
	addi	a2, a2, 1
	sw	a2, 4(a1)
	j	.LBB0_41
.LBB0_40:
	addi	a1, a1, 4
	li	a0, 1
	amoadd.w.aqrl	zero, a0, (a1)
	lw	a0, 52(sp)
	lw	a1, 56(sp)
.LBB0_41:
	sw	a0, 352(sp)
	sw	zero, 56(sp)
	sw	a1, 356(sp)
	sw	zero, 52(sp)
	addi	a0, sp, 52
	call	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	lw	a1, 360(sp)
	lw	a0, 364(sp)
	sw	a1, 44(sp)
	sw	a0, 48(sp)
	beqz	a0, .LBB0_45
# %bb.42:
	lui	a1, %hi(__libc_single_threaded)
	lbu	a1, %lo(__libc_single_threaded)(a1)
	beqz	a1, .LBB0_44
# %bb.43:
	lw	a1, 4(a0)
	addi	a1, a1, 1
	sw	a1, 4(a0)
	j	.LBB0_45
.LBB0_44:
	addi	a0, a0, 4
	li	a1, 1
	amoadd.w.aqrl	zero, a1, (a0)
.LBB0_45:
	sw	zero, 348(sp)
	sw	zero, 344(sp)
	addi	a0, sp, 44
	call	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s5, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s6, s5, 12
	lui	s8, 262144
	addi	s9, s8, -3
	li	s10, 1017
	lui	s11, 1
	addi	s8, s8, -4
	li	s7, 1
.LBB0_46:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 348(sp)
	lw	a1, 356(sp)
	beq	a1, a0, .LBB0_66
# %bb.47:                               #   in Loop: Header=BB0_46 Depth=1
	addi	a0, sp, 352
	call	_ZNKSt10filesystem28recursive_directory_iteratordeEv
	lw	s3, 0(a0)
	lw	s1, -12(s3)
	mv	s4, s6
	beqz	s1, .LBB0_57
# %bb.48:                               #   in Loop: Header=BB0_46 Depth=1
	bgeu	s1, s9, .LBB0_230
# %bb.49:                               #   in Loop: Header=BB0_46 Depth=1
	srli	a0, s1, 2
	mv	s4, s1
	bltu	a0, s10, .LBB0_52
# %bb.50:                               #   in Loop: Header=BB0_46 Depth=1
	addi	a0, s1, 29
	slli	a0, a0, 20
	srli	a0, a0, 20
	add	a1, s1, s11
	sub	s4, a1, a0
	bltu	s4, s8, .LBB0_52
# %bb.51:                               #   in Loop: Header=BB0_46 Depth=1
	mv	s4, s8
.LBB0_52:                               #   in Loop: Header=BB0_46 Depth=1
	addi	a0, s4, 13
.Ltmp39:
	call	_Znwj
.Ltmp40:
# %bb.53:                               #   in Loop: Header=BB0_46 Depth=1
	mv	s0, a0
	sw	s4, 4(a0)
	sw	zero, 8(a0)
	addi	s4, a0, 12
	bne	s1, s7, .LBB0_55
# %bb.54:                               #   in Loop: Header=BB0_46 Depth=1
	lbu	a0, 0(s3)
	sb	a0, 0(s4)
	j	.LBB0_56
.LBB0_55:                               #   in Loop: Header=BB0_46 Depth=1
	mv	a0, s4
	mv	a1, s3
	mv	a2, s1
	call	memcpy
.LBB0_56:                               #   in Loop: Header=BB0_46 Depth=1
	bne	s0, s5, .LBB0_62
.LBB0_57:                               #   in Loop: Header=BB0_46 Depth=1
	sw	s4, 60(sp)
.Ltmp45:
	addi	a0, sp, 68
	addi	a1, sp, 60
	call	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_
.Ltmp46:
# %bb.58:                               #   in Loop: Header=BB0_46 Depth=1
	lw	a1, 60(sp)
	addi	a0, a1, -12
	bne	a0, s5, .LBB0_60
.LBB0_59:                               #   in Loop: Header=BB0_46 Depth=1
.Ltmp48:
	addi	a0, sp, 352
	call	_ZNSt10filesystem28recursive_directory_iteratorppEv
.Ltmp49:
	j	.LBB0_46
.LBB0_60:                               #   in Loop: Header=BB0_46 Depth=1
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_63
# %bb.61:                               #   in Loop: Header=BB0_46 Depth=1
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_64
.LBB0_62:                               #   in Loop: Header=BB0_46 Depth=1
	sw	zero, 8(s0)
	sw	s1, 0(s0)
	add	s1, s1, s4
	sb	zero, 0(s1)
	j	.LBB0_57
.LBB0_63:                               #   in Loop: Header=BB0_46 Depth=1
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_64:                               #   in Loop: Header=BB0_46 Depth=1
	bgtz	a2, .LBB0_59
# %bb.65:                               #   in Loop: Header=BB0_46 Depth=1
	call	_ZdlPv
	j	.LBB0_59
.LBB0_66:
	addi	a0, sp, 344
	call	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	addi	a0, sp, 352
	call	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	addi	a0, sp, 360
	call	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	lw	s1, 80(sp)
	beq	s1, s2, .LBB0_73
# %bb.67:
	lui	a0, %hi(_ZSt4cout)
	addi	s0, a0, %lo(_ZSt4cout)
	li	s3, 32
	j	.LBB0_70
.LBB0_68:                               #   in Loop: Header=BB0_70 Depth=1
.Ltmp55:
	li	a1, 32
	call	_ZNSo3putEc
.Ltmp56:
.LBB0_69:                               #   in Loop: Header=BB0_70 Depth=1
	mv	a0, s1
	call	_ZSt18_Rb_tree_incrementPKSt18_Rb_tree_node_base
	mv	s1, a0
	beq	a0, s2, .LBB0_73
.LBB0_70:                               # =>This Inner Loop Header: Depth=1
	lw	a1, 16(s1)
	lw	a2, -12(a1)
.Ltmp51:
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp52:
# %bb.71:                               #   in Loop: Header=BB0_70 Depth=1
	sb	s3, 360(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	beqz	a1, .LBB0_68
# %bb.72:                               #   in Loop: Header=BB0_70 Depth=1
.Ltmp53:
	addi	a1, sp, 360
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp54:
	j	.LBB0_69
.LBB0_73:
.Ltmp58:
	lui	a0, %hi(.L.str.5)
	addi	a1, a0, %lo(.L.str.5)
	addi	a0, sp, 344
	li	a2, 2
	call	_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE
.Ltmp59:
# %bb.74:
.Ltmp61:
	addi	a0, sp, 352
	addi	a1, sp, 368
	addi	a2, sp, 344
	call	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp62:
# %bb.75:
.Ltmp64:
	addi	a0, sp, 360
	addi	a1, sp, 352
	call	_ZNKSt10filesystem4path16lexically_normalEv
.Ltmp65:
# %bb.76:
.Ltmp67:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	addi	a1, sp, 360
	call	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
.Ltmp68:
# %bb.77:
.Ltmp70:
	mv	s0, a0
	lui	a0, %hi(.L.str.6)
	addi	a1, a0, %lo(.L.str.6)
	addi	a0, sp, 36
	li	a2, 2
	call	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
.Ltmp71:
# %bb.78:
.Ltmp73:
	addi	a0, sp, 60
	addi	a1, sp, 368
	addi	a2, sp, 36
	call	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp74:
# %bb.79:
.Ltmp76:
	addi	a0, sp, 60
	call	_ZNSt10filesystem9file_sizeERKNS_4pathE
.Ltmp77:
# %bb.80:
.Ltmp78:
	mv	a2, a0
	mv	a3, a1
	mv	a0, s0
	mv	a1, a2
	mv	a2, a3
	call	_ZNSo9_M_insertIyEERSoT_
.Ltmp79:
# %bb.81:
	mv	s0, a0
	li	a0, 32
	sb	a0, 28(sp)
	lw	a0, 0(s0)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a0, 8(a0)
	beqz	a0, .LBB0_84
# %bb.82:
.Ltmp80:
	addi	a1, sp, 28
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp81:
# %bb.83:
	mv	s0, a0
	j	.LBB0_85
.LBB0_84:
.Ltmp82:
	li	a1, 32
	mv	a0, s0
	call	_ZNSo3putEc
.Ltmp83:
.LBB0_85:
.Ltmp85:
	lui	a0, %hi(.L.str.6)
	addi	a1, a0, %lo(.L.str.6)
	addi	a0, sp, 12
	li	a2, 2
	call	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
.Ltmp86:
# %bb.86:
.Ltmp88:
	addi	a0, sp, 20
	addi	a1, sp, 368
	addi	a2, sp, 12
	call	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp89:
# %bb.87:
.Ltmp91:
	addi	a0, sp, 28
	addi	a1, sp, 20
	call	_ZNKSt10filesystem4path9extensionEv
.Ltmp92:
# %bb.88:
.Ltmp94:
	addi	a1, sp, 28
	mv	a0, s0
	call	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
.Ltmp95:
# %bb.89:
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	li	a2, 10
	sb	a2, 379(sp)
	beqz	a1, .LBB0_91
# %bb.90:
.Ltmp96:
	addi	a1, sp, 379
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp97:
	j	.LBB0_92
.LBB0_91:
.Ltmp98:
	li	a1, 10
	call	_ZNSo3putEc
.Ltmp99:
.LBB0_92:
	lw	a1, 32(sp)
	beqz	a1, .LBB0_94
# %bb.93:
	addi	a0, sp, 32
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_94:
	lw	a1, 28(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	zero, 32(sp)
	bne	a0, a2, .LBB0_151
.LBB0_95:
	lw	a1, 24(sp)
	beqz	a1, .LBB0_97
# %bb.96:
	addi	a0, sp, 24
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_97:
	lw	a1, 20(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	zero, 24(sp)
	bne	a0, a2, .LBB0_153
.LBB0_98:
	lw	a1, 16(sp)
	beqz	a1, .LBB0_100
# %bb.99:
	addi	a0, sp, 16
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_100:
	lw	a1, 12(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	zero, 16(sp)
	bne	a0, a2, .LBB0_155
.LBB0_101:
	lw	a1, 64(sp)
	beqz	a1, .LBB0_103
# %bb.102:
	addi	a0, sp, 64
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_103:
	lw	a1, 60(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	zero, 64(sp)
	bne	a0, a2, .LBB0_157
.LBB0_104:
	lw	a1, 40(sp)
	beqz	a1, .LBB0_106
# %bb.105:
	addi	a0, sp, 40
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_106:
	lw	a1, 36(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	zero, 40(sp)
	bne	a0, a2, .LBB0_159
.LBB0_107:
	lw	a1, 364(sp)
	beqz	a1, .LBB0_109
# %bb.108:
	addi	a0, sp, 364
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_109:
	lw	a1, 360(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	zero, 364(sp)
	bne	a0, a2, .LBB0_161
.LBB0_110:
	lw	a1, 356(sp)
	beqz	a1, .LBB0_112
# %bb.111:
	addi	a0, sp, 356
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_112:
	lw	a1, 352(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	zero, 356(sp)
	bne	a0, a2, .LBB0_163
.LBB0_113:
	lw	a1, 348(sp)
	beqz	a1, .LBB0_115
# %bb.114:
	addi	a0, sp, 348
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_115:
	lw	a1, 344(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	zero, 348(sp)
	bne	a0, a2, .LBB0_165
.LBB0_116:
.Ltmp101:
	lui	a0, %hi(.L.str.7)
	addi	a1, a0, %lo(.L.str.7)
	addi	a0, sp, 352
	li	a2, 2
	call	_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE
.Ltmp102:
# %bb.117:
.Ltmp104:
	addi	a0, sp, 360
	addi	a1, sp, 368
	addi	a2, sp, 352
	call	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp105:
# %bb.118:
.Ltmp107:
	addi	a0, sp, 360
	call	_ZNSt10filesystem9file_sizeERKNS_4pathE
.Ltmp108:
# %bb.119:
	lw	a1, 364(sp)
	beqz	a1, .LBB0_121
# %bb.120:
	addi	a0, sp, 364
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_121:
	lw	a1, 360(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	zero, 364(sp)
	bne	a0, a2, .LBB0_167
.LBB0_122:
	lw	a1, 356(sp)
	beqz	a1, .LBB0_124
# %bb.123:
	addi	a0, sp, 356
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_124:
	lw	a1, 352(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	zero, 356(sp)
	bne	a0, a2, .LBB0_169
.LBB0_125:
.Ltmp123:
	addi	a0, sp, 368
	call	_ZNSt10filesystem10remove_allERKNS_4pathE
.Ltmp124:
# %bb.126:
.Ltmp125:
	mv	a2, a0
	mv	a3, a1
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	mv	a1, a2
	mv	a2, a3
	call	_ZNSo9_M_insertIyEERSoT_
.Ltmp126:
# %bb.127:
	li	a1, 10
	sb	a1, 360(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	beqz	a1, .LBB0_129
# %bb.128:
.Ltmp127:
	addi	a1, sp, 360
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp128:
	j	.LBB0_130
.LBB0_129:
.Ltmp129:
	li	a1, 10
	call	_ZNSo3putEc
.Ltmp130:
.LBB0_130:
	lw	a1, 76(sp)
.Ltmp132:
	addi	a0, sp, 68
	call	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE
.Ltmp133:
# %bb.131:
	lw	a1, 372(sp)
	beqz	a1, .LBB0_133
# %bb.132:
	addi	a0, sp, 372
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_133:
	lw	a1, 368(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	zero, 372(sp)
	bne	a0, a2, .LBB0_171
.LBB0_134:
	li	a0, 0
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
	addi	sp, sp, 432
	ret
.LBB0_135:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_173
# %bb.136:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_174
.LBB0_137:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_176
# %bb.138:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_177
.LBB0_139:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_179
# %bb.140:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_180
.LBB0_141:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_182
# %bb.142:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_183
.LBB0_143:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_185
# %bb.144:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_186
.LBB0_145:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_188
# %bb.146:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_189
.LBB0_147:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_191
# %bb.148:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_192
.LBB0_149:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_194
# %bb.150:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_195
.LBB0_151:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_197
# %bb.152:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_198
.LBB0_153:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_200
# %bb.154:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_201
.LBB0_155:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_203
# %bb.156:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_204
.LBB0_157:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_206
# %bb.158:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_207
.LBB0_159:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_209
# %bb.160:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_210
.LBB0_161:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_212
# %bb.162:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_213
.LBB0_163:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_215
# %bb.164:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_216
.LBB0_165:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_218
# %bb.166:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_219
.LBB0_167:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_221
# %bb.168:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_222
.LBB0_169:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_224
# %bb.170:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_225
.LBB0_171:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB0_227
# %bb.172:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB0_228
.LBB0_173:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_174:
	bgtz	a2, .LBB0_9
# %bb.175:
	call	_ZdlPv
	j	.LBB0_9
.LBB0_176:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_177:
	bgtz	a2, .LBB0_12
# %bb.178:
	call	_ZdlPv
	j	.LBB0_12
.LBB0_179:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_180:
	bgtz	a2, .LBB0_15
# %bb.181:
	call	_ZdlPv
	j	.LBB0_15
.LBB0_182:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_183:
	bgtz	a2, .LBB0_18
# %bb.184:
	call	_ZdlPv
	j	.LBB0_18
.LBB0_185:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_186:
	bgtz	a2, .LBB0_27
# %bb.187:
	call	_ZdlPv
	j	.LBB0_27
.LBB0_188:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_189:
	bgtz	a2, .LBB0_30
# %bb.190:
	call	_ZdlPv
	j	.LBB0_30
.LBB0_191:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_192:
	bgtz	a2, .LBB0_33
# %bb.193:
	call	_ZdlPv
	j	.LBB0_33
.LBB0_194:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_195:
	bgtz	a2, .LBB0_36
# %bb.196:
	call	_ZdlPv
	j	.LBB0_36
.LBB0_197:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_198:
	bgtz	a2, .LBB0_95
# %bb.199:
	call	_ZdlPv
	j	.LBB0_95
.LBB0_200:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_201:
	bgtz	a2, .LBB0_98
# %bb.202:
	call	_ZdlPv
	j	.LBB0_98
.LBB0_203:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_204:
	bgtz	a2, .LBB0_101
# %bb.205:
	call	_ZdlPv
	j	.LBB0_101
.LBB0_206:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_207:
	bgtz	a2, .LBB0_104
# %bb.208:
	call	_ZdlPv
	j	.LBB0_104
.LBB0_209:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_210:
	bgtz	a2, .LBB0_107
# %bb.211:
	call	_ZdlPv
	j	.LBB0_107
.LBB0_212:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_213:
	bgtz	a2, .LBB0_110
# %bb.214:
	call	_ZdlPv
	j	.LBB0_110
.LBB0_215:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_216:
	bgtz	a2, .LBB0_113
# %bb.217:
	call	_ZdlPv
	j	.LBB0_113
.LBB0_218:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_219:
	bgtz	a2, .LBB0_116
# %bb.220:
	call	_ZdlPv
	j	.LBB0_116
.LBB0_221:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_222:
	bgtz	a2, .LBB0_122
# %bb.223:
	call	_ZdlPv
	j	.LBB0_122
.LBB0_224:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_225:
	bgtz	a2, .LBB0_125
# %bb.226:
	call	_ZdlPv
	j	.LBB0_125
.LBB0_227:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB0_228:
	bgtz	a2, .LBB0_134
# %bb.229:
	call	_ZdlPv
	j	.LBB0_134
.LBB0_230:
.Ltmp42:
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	_ZSt20__throw_length_errorPKc
.Ltmp43:
# %bb.231:
.LBB0_232:
.Ltmp134:
	call	__clang_call_terminate
.LBB0_233:
.Ltmp109:
	mv	s1, a1
	mv	s0, a0
	addi	a0, sp, 360
	call	_ZNSt10filesystem4pathD2Ev
	j	.LBB0_235
.LBB0_234:
.Ltmp106:
	mv	s1, a1
	mv	s0, a0
.LBB0_235:
	addi	a0, sp, 352
	call	_ZNSt10filesystem4pathD2Ev
	j	.LBB0_237
.LBB0_236:
.Ltmp103:
	mv	s1, a1
	mv	s0, a0
.LBB0_237:
	li	a0, 1
	bne	s1, a0, .LBB0_293
# %bb.238:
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
# %bb.239:
	mv	s1, a0
	mv	a0, s0
	call	_ZNKSt10filesystem16filesystem_error5path1Ev
	mv	a1, a0
.Ltmp112:
	mv	a0, s1
	call	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
.Ltmp113:
# %bb.240:
.Ltmp114:
	li	a1, 10
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp115:
# %bb.241:
.Ltmp120:
	call	__cxa_end_catch
.Ltmp121:
	j	.LBB0_125
.LBB0_242:
.Ltmp122:
	j	.LBB0_292
.LBB0_243:
.Ltmp116:
	mv	s0, a0
.Ltmp117:
	call	__cxa_end_catch
.Ltmp118:
	j	.LBB0_293
.LBB0_244:
.Ltmp119:
	call	__clang_call_terminate
.LBB0_245:
.Ltmp93:
	mv	s0, a0
	j	.LBB0_275
.LBB0_246:
.Ltmp90:
	mv	s0, a0
	j	.LBB0_276
.LBB0_247:
.Ltmp87:
	j	.LBB0_279
.LBB0_248:
.Ltmp75:
	mv	s0, a0
	j	.LBB0_281
.LBB0_249:
.Ltmp72:
	mv	s0, a0
	j	.LBB0_282
.LBB0_250:
.Ltmp69:
	mv	s0, a0
	j	.LBB0_282
.LBB0_251:
.Ltmp66:
	mv	s0, a0
	j	.LBB0_283
.LBB0_252:
.Ltmp63:
	mv	s0, a0
	j	.LBB0_284
.LBB0_253:
.Ltmp60:
	j	.LBB0_292
.LBB0_254:
.Ltmp38:
	j	.LBB0_292
.LBB0_255:
.Ltmp35:
	mv	s0, a0
	addi	a0, sp, 68
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	j	.LBB0_257
.LBB0_256:
.Ltmp32:
	mv	s0, a0
.LBB0_257:
	addi	a0, sp, 360
	call	_ZNSt10filesystem4pathD2Ev
	j	.LBB0_259
.LBB0_258:
.Ltmp29:
	mv	s0, a0
.LBB0_259:
	addi	a0, sp, 60
	call	_ZNSt10filesystem4pathD2Ev
	j	.LBB0_261
.LBB0_260:
.Ltmp26:
	mv	s0, a0
.LBB0_261:
	addi	a0, sp, 352
	call	_ZNSt10filesystem4pathD2Ev
	j	.LBB0_263
.LBB0_262:
.Ltmp23:
	mv	s0, a0
.LBB0_263:
	addi	a0, sp, 344
	call	_ZNSt10filesystem4pathD2Ev
	j	.LBB0_294
.LBB0_264:
.Ltmp20:
	mv	s0, a0
	j	.LBB0_294
.LBB0_265:
.Ltmp17:
	mv	s0, a0
	addi	a0, sp, 68
	call	_ZNSt10filesystem4pathD2Ev
	j	.LBB0_267
.LBB0_266:
.Ltmp14:
	mv	s0, a0
.LBB0_267:
	addi	a0, sp, 344
	call	_ZNSt10filesystem4pathD2Ev
	j	.LBB0_269
.LBB0_268:
.Ltmp11:
	mv	s0, a0
.LBB0_269:
	addi	a0, sp, 360
	call	_ZNSt10filesystem4pathD2Ev
	j	.LBB0_271
.LBB0_270:
.Ltmp8:
	mv	s0, a0
.LBB0_271:
	addi	a0, sp, 352
	call	_ZNSt10filesystem4pathD2Ev
	j	.LBB0_294
.LBB0_272:
.Ltmp5:
	mv	s0, a0
	j	.LBB0_294
.LBB0_273:
.Ltmp2:
	mv	s0, a0
	j	.LBB0_294
.LBB0_274:
.Ltmp100:
	mv	s0, a0
	addi	a0, sp, 28
	call	_ZNSt10filesystem4pathD2Ev
.LBB0_275:
	addi	a0, sp, 20
	call	_ZNSt10filesystem4pathD2Ev
.LBB0_276:
	addi	a0, sp, 12
	call	_ZNSt10filesystem4pathD2Ev
	j	.LBB0_280
.LBB0_277:
.Ltmp131:
	j	.LBB0_292
.LBB0_278:
.Ltmp84:
.LBB0_279:
	mv	s0, a0
.LBB0_280:
	addi	a0, sp, 60
	call	_ZNSt10filesystem4pathD2Ev
.LBB0_281:
	addi	a0, sp, 36
	call	_ZNSt10filesystem4pathD2Ev
.LBB0_282:
	addi	a0, sp, 360
	call	_ZNSt10filesystem4pathD2Ev
.LBB0_283:
	addi	a0, sp, 352
	call	_ZNSt10filesystem4pathD2Ev
.LBB0_284:
	addi	a0, sp, 344
	call	_ZNSt10filesystem4pathD2Ev
	j	.LBB0_293
.LBB0_285:
.Ltmp41:
	j	.LBB0_289
.LBB0_286:
.Ltmp44:
	j	.LBB0_289
.LBB0_287:
.Ltmp47:
	mv	s0, a0
	addi	a0, sp, 60
	call	_ZNSsD2Ev
	j	.LBB0_290
.LBB0_288:
.Ltmp50:
.LBB0_289:
	mv	s0, a0
.LBB0_290:
	addi	a0, sp, 344
	call	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	addi	a0, sp, 352
	call	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	addi	a0, sp, 360
	call	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	j	.LBB0_293
.LBB0_291:
.Ltmp57:
.LBB0_292:
	mv	s0, a0
.LBB0_293:
	addi	a0, sp, 68
	call	_ZNSt3setISsSt4lessISsESaISsEED2Ev
.LBB0_294:
	addi	a0, sp, 368
	call	_ZNSt10filesystem4pathD2Ev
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
	.word	.Ltmp10-.Ltmp9                  #   Call between .Ltmp9 and .Ltmp10
	.word	.Ltmp11-.Lfunc_begin0           #     jumps to .Ltmp11
	.byte	0                               #   On action: cleanup
	.word	.Ltmp12-.Lfunc_begin0           # >> Call Site 6 <<
	.word	.Ltmp13-.Ltmp12                 #   Call between .Ltmp12 and .Ltmp13
	.word	.Ltmp14-.Lfunc_begin0           #     jumps to .Ltmp14
	.byte	0                               #   On action: cleanup
	.word	.Ltmp15-.Lfunc_begin0           # >> Call Site 7 <<
	.word	.Ltmp16-.Ltmp15                 #   Call between .Ltmp15 and .Ltmp16
	.word	.Ltmp17-.Lfunc_begin0           #     jumps to .Ltmp17
	.byte	0                               #   On action: cleanup
	.word	.Ltmp18-.Lfunc_begin0           # >> Call Site 8 <<
	.word	.Ltmp19-.Ltmp18                 #   Call between .Ltmp18 and .Ltmp19
	.word	.Ltmp20-.Lfunc_begin0           #     jumps to .Ltmp20
	.byte	0                               #   On action: cleanup
	.word	.Ltmp21-.Lfunc_begin0           # >> Call Site 9 <<
	.word	.Ltmp22-.Ltmp21                 #   Call between .Ltmp21 and .Ltmp22
	.word	.Ltmp23-.Lfunc_begin0           #     jumps to .Ltmp23
	.byte	0                               #   On action: cleanup
	.word	.Ltmp24-.Lfunc_begin0           # >> Call Site 10 <<
	.word	.Ltmp25-.Ltmp24                 #   Call between .Ltmp24 and .Ltmp25
	.word	.Ltmp26-.Lfunc_begin0           #     jumps to .Ltmp26
	.byte	0                               #   On action: cleanup
	.word	.Ltmp27-.Lfunc_begin0           # >> Call Site 11 <<
	.word	.Ltmp28-.Ltmp27                 #   Call between .Ltmp27 and .Ltmp28
	.word	.Ltmp29-.Lfunc_begin0           #     jumps to .Ltmp29
	.byte	0                               #   On action: cleanup
	.word	.Ltmp30-.Lfunc_begin0           # >> Call Site 12 <<
	.word	.Ltmp31-.Ltmp30                 #   Call between .Ltmp30 and .Ltmp31
	.word	.Ltmp32-.Lfunc_begin0           #     jumps to .Ltmp32
	.byte	0                               #   On action: cleanup
	.word	.Ltmp33-.Lfunc_begin0           # >> Call Site 13 <<
	.word	.Ltmp34-.Ltmp33                 #   Call between .Ltmp33 and .Ltmp34
	.word	.Ltmp35-.Lfunc_begin0           #     jumps to .Ltmp35
	.byte	0                               #   On action: cleanup
	.word	.Ltmp36-.Lfunc_begin0           # >> Call Site 14 <<
	.word	.Ltmp37-.Ltmp36                 #   Call between .Ltmp36 and .Ltmp37
	.word	.Ltmp38-.Lfunc_begin0           #     jumps to .Ltmp38
	.byte	0                               #   On action: cleanup
	.word	.Ltmp39-.Lfunc_begin0           # >> Call Site 15 <<
	.word	.Ltmp40-.Ltmp39                 #   Call between .Ltmp39 and .Ltmp40
	.word	.Ltmp41-.Lfunc_begin0           #     jumps to .Ltmp41
	.byte	0                               #   On action: cleanup
	.word	.Ltmp40-.Lfunc_begin0           # >> Call Site 16 <<
	.word	.Ltmp45-.Ltmp40                 #   Call between .Ltmp40 and .Ltmp45
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp45-.Lfunc_begin0           # >> Call Site 17 <<
	.word	.Ltmp46-.Ltmp45                 #   Call between .Ltmp45 and .Ltmp46
	.word	.Ltmp47-.Lfunc_begin0           #     jumps to .Ltmp47
	.byte	0                               #   On action: cleanup
	.word	.Ltmp48-.Lfunc_begin0           # >> Call Site 18 <<
	.word	.Ltmp49-.Ltmp48                 #   Call between .Ltmp48 and .Ltmp49
	.word	.Ltmp50-.Lfunc_begin0           #     jumps to .Ltmp50
	.byte	0                               #   On action: cleanup
	.word	.Ltmp55-.Lfunc_begin0           # >> Call Site 19 <<
	.word	.Ltmp54-.Ltmp55                 #   Call between .Ltmp55 and .Ltmp54
	.word	.Ltmp57-.Lfunc_begin0           #     jumps to .Ltmp57
	.byte	0                               #   On action: cleanup
	.word	.Ltmp58-.Lfunc_begin0           # >> Call Site 20 <<
	.word	.Ltmp59-.Ltmp58                 #   Call between .Ltmp58 and .Ltmp59
	.word	.Ltmp60-.Lfunc_begin0           #     jumps to .Ltmp60
	.byte	0                               #   On action: cleanup
	.word	.Ltmp61-.Lfunc_begin0           # >> Call Site 21 <<
	.word	.Ltmp62-.Ltmp61                 #   Call between .Ltmp61 and .Ltmp62
	.word	.Ltmp63-.Lfunc_begin0           #     jumps to .Ltmp63
	.byte	0                               #   On action: cleanup
	.word	.Ltmp64-.Lfunc_begin0           # >> Call Site 22 <<
	.word	.Ltmp65-.Ltmp64                 #   Call between .Ltmp64 and .Ltmp65
	.word	.Ltmp66-.Lfunc_begin0           #     jumps to .Ltmp66
	.byte	0                               #   On action: cleanup
	.word	.Ltmp67-.Lfunc_begin0           # >> Call Site 23 <<
	.word	.Ltmp68-.Ltmp67                 #   Call between .Ltmp67 and .Ltmp68
	.word	.Ltmp69-.Lfunc_begin0           #     jumps to .Ltmp69
	.byte	0                               #   On action: cleanup
	.word	.Ltmp70-.Lfunc_begin0           # >> Call Site 24 <<
	.word	.Ltmp71-.Ltmp70                 #   Call between .Ltmp70 and .Ltmp71
	.word	.Ltmp72-.Lfunc_begin0           #     jumps to .Ltmp72
	.byte	0                               #   On action: cleanup
	.word	.Ltmp73-.Lfunc_begin0           # >> Call Site 25 <<
	.word	.Ltmp74-.Ltmp73                 #   Call between .Ltmp73 and .Ltmp74
	.word	.Ltmp75-.Lfunc_begin0           #     jumps to .Ltmp75
	.byte	0                               #   On action: cleanup
	.word	.Ltmp76-.Lfunc_begin0           # >> Call Site 26 <<
	.word	.Ltmp83-.Ltmp76                 #   Call between .Ltmp76 and .Ltmp83
	.word	.Ltmp84-.Lfunc_begin0           #     jumps to .Ltmp84
	.byte	0                               #   On action: cleanup
	.word	.Ltmp85-.Lfunc_begin0           # >> Call Site 27 <<
	.word	.Ltmp86-.Ltmp85                 #   Call between .Ltmp85 and .Ltmp86
	.word	.Ltmp87-.Lfunc_begin0           #     jumps to .Ltmp87
	.byte	0                               #   On action: cleanup
	.word	.Ltmp88-.Lfunc_begin0           # >> Call Site 28 <<
	.word	.Ltmp89-.Ltmp88                 #   Call between .Ltmp88 and .Ltmp89
	.word	.Ltmp90-.Lfunc_begin0           #     jumps to .Ltmp90
	.byte	0                               #   On action: cleanup
	.word	.Ltmp91-.Lfunc_begin0           # >> Call Site 29 <<
	.word	.Ltmp92-.Ltmp91                 #   Call between .Ltmp91 and .Ltmp92
	.word	.Ltmp93-.Lfunc_begin0           #     jumps to .Ltmp93
	.byte	0                               #   On action: cleanup
	.word	.Ltmp94-.Lfunc_begin0           # >> Call Site 30 <<
	.word	.Ltmp99-.Ltmp94                 #   Call between .Ltmp94 and .Ltmp99
	.word	.Ltmp100-.Lfunc_begin0          #     jumps to .Ltmp100
	.byte	0                               #   On action: cleanup
	.word	.Ltmp101-.Lfunc_begin0          # >> Call Site 31 <<
	.word	.Ltmp102-.Ltmp101               #   Call between .Ltmp101 and .Ltmp102
	.word	.Ltmp103-.Lfunc_begin0          #     jumps to .Ltmp103
	.byte	3                               #   On action: 2
	.word	.Ltmp104-.Lfunc_begin0          # >> Call Site 32 <<
	.word	.Ltmp105-.Ltmp104               #   Call between .Ltmp104 and .Ltmp105
	.word	.Ltmp106-.Lfunc_begin0          #     jumps to .Ltmp106
	.byte	3                               #   On action: 2
	.word	.Ltmp107-.Lfunc_begin0          # >> Call Site 33 <<
	.word	.Ltmp108-.Ltmp107               #   Call between .Ltmp107 and .Ltmp108
	.word	.Ltmp109-.Lfunc_begin0          #     jumps to .Ltmp109
	.byte	3                               #   On action: 2
	.word	.Ltmp123-.Lfunc_begin0          # >> Call Site 34 <<
	.word	.Ltmp130-.Ltmp123               #   Call between .Ltmp123 and .Ltmp130
	.word	.Ltmp131-.Lfunc_begin0          #     jumps to .Ltmp131
	.byte	0                               #   On action: cleanup
	.word	.Ltmp132-.Lfunc_begin0          # >> Call Site 35 <<
	.word	.Ltmp133-.Ltmp132               #   Call between .Ltmp132 and .Ltmp133
	.word	.Ltmp134-.Lfunc_begin0          #     jumps to .Ltmp134
	.byte	5                               #   On action: 3
	.word	.Ltmp42-.Lfunc_begin0           # >> Call Site 36 <<
	.word	.Ltmp43-.Ltmp42                 #   Call between .Ltmp42 and .Ltmp43
	.word	.Ltmp44-.Lfunc_begin0           #     jumps to .Ltmp44
	.byte	0                               #   On action: cleanup
	.word	.Ltmp43-.Lfunc_begin0           # >> Call Site 37 <<
	.word	.Ltmp110-.Ltmp43                #   Call between .Ltmp43 and .Ltmp110
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp110-.Lfunc_begin0          # >> Call Site 38 <<
	.word	.Ltmp115-.Ltmp110               #   Call between .Ltmp110 and .Ltmp115
	.word	.Ltmp116-.Lfunc_begin0          #     jumps to .Ltmp116
	.byte	0                               #   On action: cleanup
	.word	.Ltmp120-.Lfunc_begin0          # >> Call Site 39 <<
	.word	.Ltmp121-.Ltmp120               #   Call between .Ltmp120 and .Ltmp121
	.word	.Ltmp122-.Lfunc_begin0          #     jumps to .Ltmp122
	.byte	0                               #   On action: cleanup
	.word	.Ltmp117-.Lfunc_begin0          # >> Call Site 40 <<
	.word	.Ltmp118-.Ltmp117               #   Call between .Ltmp117 and .Ltmp118
	.word	.Ltmp119-.Lfunc_begin0          #     jumps to .Ltmp119
	.byte	5                               #   On action: 3
	.word	.Ltmp118-.Lfunc_begin0          # >> Call Site 41 <<
	.word	.Lfunc_end0-.Ltmp118            #   Call between .Ltmp118 and .Lfunc_end0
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
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 2
.Ltmp216:                               # TypeInfo 1
	.word	.L_ZTINSt10filesystem16filesystem_errorE.DW.stub-.Ltmp216
.Lttbase0:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE,"axG",@progbits,_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE,comdat
	.weak	_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE # -- Begin function _ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE
	.p2align	1
	.type	_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE,@function
_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE: # @_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE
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
	mv	s3, a1
	mv	s2, a0
	mv	a0, a1
	call	strlen
	beqz	a0, .LBB1_7
# %bb.1:
	mv	s1, a0
	lui	a0, 262144
	addi	a0, a0, -3
	bgeu	s1, a0, .LBB1_14
# %bb.2:
	srli	a0, s1, 2
	li	a1, 1017
	mv	s4, s1
	bltu	a0, a1, .LBB1_5
# %bb.3:
	addi	a0, s1, 29
	slli	a0, a0, 20
	srli	a0, a0, 20
	lui	a1, 1
	add	a1, a1, s1
	sub	s4, a1, a0
	lui	a0, 262144
	addi	a0, a0, -4
	bltu	s4, a0, .LBB1_5
# %bb.4:
	mv	s4, a0
.LBB1_5:
	addi	a0, s4, 13
	call	_Znwj
	mv	s0, a0
	sw	s4, 4(a0)
	sw	zero, 8(a0)
	li	a0, 1
	addi	s4, s0, 12
	bne	s1, a0, .LBB1_8
# %bb.6:
	lbu	a0, 0(s3)
	sb	a0, 0(s4)
	j	.LBB1_9
.LBB1_7:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	s4, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	j	.LBB1_10
.LBB1_8:
	mv	a0, s4
	mv	a1, s3
	mv	a2, s1
	call	memcpy
.LBB1_9:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	s0, a0, .LBB1_13
.LBB1_10:
	sw	s4, 0(s2)
	addi	s0, s2, 4
.Ltmp135:
	mv	a0, s0
	call	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp136:
# %bb.11:
.Ltmp138:
	mv	a0, s2
	call	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp139:
# %bb.12:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB1_13:
	sw	zero, 8(s0)
	sw	s1, 0(s0)
	add	s1, s1, s4
	sb	zero, 0(s1)
	j	.LBB1_10
.LBB1_14:
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	_ZSt20__throw_length_errorPKc
.LBB1_15:
.Ltmp140:
	lw	a1, 0(s0)
	mv	s1, a0
	beqz	a1, .LBB1_17
# %bb.16:
	mv	a0, s0
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB1_17:
	sw	zero, 0(s0)
	j	.LBB1_19
.LBB1_18:
.Ltmp137:
	mv	s1, a0
.LBB1_19:
	mv	a0, s2
	call	_ZNSsD2Ev
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end1:
	.size	_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE, .Lfunc_end1-_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE,"aG",@progbits,_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table1:
.Lexception1:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.word	.Lfunc_begin1-.Lfunc_begin1     # >> Call Site 1 <<
	.word	.Ltmp135-.Lfunc_begin1          #   Call between .Lfunc_begin1 and .Ltmp135
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp135-.Lfunc_begin1          # >> Call Site 2 <<
	.word	.Ltmp136-.Ltmp135               #   Call between .Ltmp135 and .Ltmp136
	.word	.Ltmp137-.Lfunc_begin1          #     jumps to .Ltmp137
	.byte	0                               #   On action: cleanup
	.word	.Ltmp138-.Lfunc_begin1          # >> Call Site 3 <<
	.word	.Ltmp139-.Ltmp138               #   Call between .Ltmp138 and .Ltmp139
	.word	.Ltmp140-.Lfunc_begin1          #     jumps to .Ltmp140
	.byte	0                               #   On action: cleanup
	.word	.Ltmp139-.Lfunc_begin1          # >> Call Site 4 <<
	.word	.Lfunc_end1-.Ltmp139            #   Call between .Ltmp139 and .Lfunc_end1
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end1:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystemdvERKNS_4pathES2_,"axG",@progbits,_ZNSt10filesystemdvERKNS_4pathES2_,comdat
	.weak	_ZNSt10filesystemdvERKNS_4pathES2_ # -- Begin function _ZNSt10filesystemdvERKNS_4pathES2_
	.p2align	1
	.type	_ZNSt10filesystemdvERKNS_4pathES2_,@function
_ZNSt10filesystemdvERKNS_4pathES2_:     # @_ZNSt10filesystemdvERKNS_4pathES2_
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
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	mv	s1, a1
	lw	a1, 0(a1)
	lw	a3, -4(a1)
	mv	s2, a2
	mv	s0, a0
	addi	a0, a1, -12
	bltz	a3, .LBB2_4
# %bb.1:
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	beq	a0, a2, .LBB2_5
# %bb.2:
	lui	a0, %hi(__libc_single_threaded)
	lbu	a0, %lo(__libc_single_threaded)(a0)
	beqz	a0, .LBB2_8
# %bb.3:
	addi	a3, a3, 1
	sw	a3, -4(a1)
	j	.LBB2_5
.LBB2_4:
	addi	a1, sp, 15
	li	a2, 0
	call	_ZNSs4_Rep8_M_cloneERKSaIcEj
	mv	a1, a0
.LBB2_5:
	sw	a1, 0(s0)
	addi	a0, s0, 4
	addi	a1, s1, 4
.Ltmp141:
	call	_ZNSt10filesystem4path5_ListC1ERKS1_
.Ltmp142:
# %bb.6:
.Ltmp144:
	mv	a0, s0
	mv	a1, s2
	call	_ZNSt10filesystem4pathdVERKS0_
.Ltmp145:
# %bb.7:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB2_8:
	addi	a0, a1, -4
	li	a2, 1
	amoadd.w.aqrl	zero, a2, (a0)
	j	.LBB2_5
.LBB2_9:
.Ltmp146:
	mv	s1, a0
	mv	a0, s0
	call	_ZNSt10filesystem4pathD2Ev
	mv	a0, s1
	call	_Unwind_Resume
.LBB2_10:
.Ltmp143:
	mv	s1, a0
	mv	a0, s0
	call	_ZNSsD2Ev
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end2:
	.size	_ZNSt10filesystemdvERKNS_4pathES2_, .Lfunc_end2-_ZNSt10filesystemdvERKNS_4pathES2_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystemdvERKNS_4pathES2_,"aG",@progbits,_ZNSt10filesystemdvERKNS_4pathES2_,comdat
	.p2align	2, 0x0
GCC_except_table2:
.Lexception2:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.word	.Lfunc_begin2-.Lfunc_begin2     # >> Call Site 1 <<
	.word	.Ltmp141-.Lfunc_begin2          #   Call between .Lfunc_begin2 and .Ltmp141
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp141-.Lfunc_begin2          # >> Call Site 2 <<
	.word	.Ltmp142-.Ltmp141               #   Call between .Ltmp141 and .Ltmp142
	.word	.Ltmp143-.Lfunc_begin2          #     jumps to .Ltmp143
	.byte	0                               #   On action: cleanup
	.word	.Ltmp144-.Lfunc_begin2          # >> Call Site 3 <<
	.word	.Ltmp145-.Ltmp144               #   Call between .Ltmp144 and .Ltmp145
	.word	.Ltmp146-.Lfunc_begin2          #     jumps to .Ltmp146
	.byte	0                               #   On action: cleanup
	.word	.Ltmp145-.Lfunc_begin2          # >> Call Site 4 <<
	.word	.Lfunc_end2-.Ltmp145            #   Call between .Ltmp145 and .Lfunc_end2
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end2:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE,"axG",@progbits,_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE,comdat
	.weak	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE # -- Begin function _ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
	.p2align	1
	.type	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE,@function
_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE: # @_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
.Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception3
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
	mv	s3, a1
	mv	s2, a0
	mv	a0, a1
	call	strlen
	beqz	a0, .LBB3_7
# %bb.1:
	mv	s1, a0
	lui	a0, 262144
	addi	a0, a0, -3
	bgeu	s1, a0, .LBB3_14
# %bb.2:
	srli	a0, s1, 2
	li	a1, 1017
	mv	s4, s1
	bltu	a0, a1, .LBB3_5
# %bb.3:
	addi	a0, s1, 29
	slli	a0, a0, 20
	srli	a0, a0, 20
	lui	a1, 1
	add	a1, a1, s1
	sub	s4, a1, a0
	lui	a0, 262144
	addi	a0, a0, -4
	bltu	s4, a0, .LBB3_5
# %bb.4:
	mv	s4, a0
.LBB3_5:
	addi	a0, s4, 13
	call	_Znwj
	mv	s0, a0
	sw	s4, 4(a0)
	sw	zero, 8(a0)
	li	a0, 1
	addi	s4, s0, 12
	bne	s1, a0, .LBB3_8
# %bb.6:
	lbu	a0, 0(s3)
	sb	a0, 0(s4)
	j	.LBB3_9
.LBB3_7:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	s4, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	j	.LBB3_10
.LBB3_8:
	mv	a0, s4
	mv	a1, s3
	mv	a2, s1
	call	memcpy
.LBB3_9:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	s0, a0, .LBB3_13
.LBB3_10:
	sw	s4, 0(s2)
	addi	s0, s2, 4
.Ltmp147:
	mv	a0, s0
	call	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp148:
# %bb.11:
.Ltmp150:
	mv	a0, s2
	call	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp151:
# %bb.12:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB3_13:
	sw	zero, 8(s0)
	sw	s1, 0(s0)
	add	s1, s1, s4
	sb	zero, 0(s1)
	j	.LBB3_10
.LBB3_14:
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	_ZSt20__throw_length_errorPKc
.LBB3_15:
.Ltmp152:
	lw	a1, 0(s0)
	mv	s1, a0
	beqz	a1, .LBB3_17
# %bb.16:
	mv	a0, s0
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB3_17:
	sw	zero, 0(s0)
	j	.LBB3_19
.LBB3_18:
.Ltmp149:
	mv	s1, a0
.LBB3_19:
	mv	a0, s2
	call	_ZNSsD2Ev
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end3:
	.size	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE, .Lfunc_end3-_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE,"aG",@progbits,_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table3:
.Lexception3:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.word	.Lfunc_begin3-.Lfunc_begin3     # >> Call Site 1 <<
	.word	.Ltmp147-.Lfunc_begin3          #   Call between .Lfunc_begin3 and .Ltmp147
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp147-.Lfunc_begin3          # >> Call Site 2 <<
	.word	.Ltmp148-.Ltmp147               #   Call between .Ltmp147 and .Ltmp148
	.word	.Ltmp149-.Lfunc_begin3          #     jumps to .Ltmp149
	.byte	0                               #   On action: cleanup
	.word	.Ltmp150-.Lfunc_begin3          # >> Call Site 3 <<
	.word	.Ltmp151-.Ltmp150               #   Call between .Ltmp150 and .Ltmp151
	.word	.Ltmp152-.Lfunc_begin3          #     jumps to .Ltmp152
	.byte	0                               #   On action: cleanup
	.word	.Ltmp151-.Lfunc_begin3          # >> Call Site 4 <<
	.word	.Lfunc_end3-.Ltmp151            #   Call between .Ltmp151 and .Lfunc_end3
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end3:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem4pathD2Ev,"axG",@progbits,_ZNSt10filesystem4pathD2Ev,comdat
	.weak	_ZNSt10filesystem4pathD2Ev      # -- Begin function _ZNSt10filesystem4pathD2Ev
	.p2align	1
	.type	_ZNSt10filesystem4pathD2Ev,@function
_ZNSt10filesystem4pathD2Ev:             # @_ZNSt10filesystem4pathD2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a1, 4(a0)
	beqz	a1, .LBB4_2
# %bb.1:
	addi	a0, s0, 4
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB4_2:
	lw	a1, 0(s0)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	sw	zero, 4(s0)
	bne	a0, a2, .LBB4_4
.LBB4_3:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB4_4:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB4_6
# %bb.5:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB4_7
.LBB4_6:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB4_7:
	bgtz	a2, .LBB4_3
# %bb.8:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end4:
	.size	_ZNSt10filesystem4pathD2Ev, .Lfunc_end4-_ZNSt10filesystem4pathD2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE,"axG",@progbits,_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE,comdat
	.weak	_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE # -- Begin function _ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE
	.p2align	1
	.type	_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE,@function
_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE: # @_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE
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
	mv	s3, a1
	mv	s2, a0
	mv	a0, a1
	call	strlen
	beqz	a0, .LBB5_7
# %bb.1:
	mv	s1, a0
	lui	a0, 262144
	addi	a0, a0, -3
	bgeu	s1, a0, .LBB5_14
# %bb.2:
	srli	a0, s1, 2
	li	a1, 1017
	mv	s4, s1
	bltu	a0, a1, .LBB5_5
# %bb.3:
	addi	a0, s1, 29
	slli	a0, a0, 20
	srli	a0, a0, 20
	lui	a1, 1
	add	a1, a1, s1
	sub	s4, a1, a0
	lui	a0, 262144
	addi	a0, a0, -4
	bltu	s4, a0, .LBB5_5
# %bb.4:
	mv	s4, a0
.LBB5_5:
	addi	a0, s4, 13
	call	_Znwj
	mv	s0, a0
	sw	s4, 4(a0)
	sw	zero, 8(a0)
	li	a0, 1
	addi	s4, s0, 12
	bne	s1, a0, .LBB5_8
# %bb.6:
	lbu	a0, 0(s3)
	sb	a0, 0(s4)
	j	.LBB5_9
.LBB5_7:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	s4, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	j	.LBB5_10
.LBB5_8:
	mv	a0, s4
	mv	a1, s3
	mv	a2, s1
	call	memcpy
.LBB5_9:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	s0, a0, .LBB5_13
.LBB5_10:
	sw	s4, 0(s2)
	addi	s0, s2, 4
.Ltmp153:
	mv	a0, s0
	call	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp154:
# %bb.11:
.Ltmp156:
	mv	a0, s2
	call	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp157:
# %bb.12:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB5_13:
	sw	zero, 8(s0)
	sw	s1, 0(s0)
	add	s1, s1, s4
	sb	zero, 0(s1)
	j	.LBB5_10
.LBB5_14:
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	_ZSt20__throw_length_errorPKc
.LBB5_15:
.Ltmp158:
	lw	a1, 0(s0)
	mv	s1, a0
	beqz	a1, .LBB5_17
# %bb.16:
	mv	a0, s0
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB5_17:
	sw	zero, 0(s0)
	j	.LBB5_19
.LBB5_18:
.Ltmp155:
	mv	s1, a0
.LBB5_19:
	mv	a0, s2
	call	_ZNSsD2Ev
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end5:
	.size	_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE, .Lfunc_end5-_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE,"aG",@progbits,_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table5:
.Lexception4:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.word	.Lfunc_begin4-.Lfunc_begin4     # >> Call Site 1 <<
	.word	.Ltmp153-.Lfunc_begin4          #   Call between .Lfunc_begin4 and .Ltmp153
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp153-.Lfunc_begin4          # >> Call Site 2 <<
	.word	.Ltmp154-.Ltmp153               #   Call between .Ltmp153 and .Ltmp154
	.word	.Ltmp155-.Lfunc_begin4          #     jumps to .Ltmp155
	.byte	0                               #   On action: cleanup
	.word	.Ltmp156-.Lfunc_begin4          # >> Call Site 3 <<
	.word	.Ltmp157-.Ltmp156               #   Call between .Ltmp156 and .Ltmp157
	.word	.Ltmp158-.Lfunc_begin4          #     jumps to .Ltmp158
	.byte	0                               #   On action: cleanup
	.word	.Ltmp157-.Lfunc_begin4          # >> Call Site 4 <<
	.word	.Lfunc_end5-.Ltmp157            #   Call between .Ltmp157 and .Lfunc_end5
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end4:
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
	bne	a0, a2, .LBB6_2
.LBB6_1:
	ret
.LBB6_2:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB6_4
# %bb.3:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB6_5
.LBB6_4:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB6_5:
	bgtz	a2, .LBB6_1
# %bb.6:
	tail	_ZdlPv
.Lfunc_end6:
	.size	_ZNSsD2Ev, .Lfunc_end6-_ZNSsD2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,"axG",@progbits,_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,comdat
	.weak	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE # -- Begin function _ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
	.p2align	1
	.type	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,@function
_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE: # @_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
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
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	lw	s3, 0(a1)
	lw	s1, -12(s3)
	mv	s2, a0
	beqz	s1, .LBB7_7
# %bb.1:
	lui	a0, 262144
	addi	a0, a0, -3
	bgeu	s1, a0, .LBB7_19
# %bb.2:
	srli	a0, s1, 2
	li	a1, 1017
	mv	s4, s1
	bltu	a0, a1, .LBB7_5
# %bb.3:
	addi	a0, s1, 29
	slli	a0, a0, 20
	srli	a0, a0, 20
	lui	a1, 1
	add	a1, a1, s1
	sub	s4, a1, a0
	lui	a0, 262144
	addi	a0, a0, -4
	bltu	s4, a0, .LBB7_5
# %bb.4:
	mv	s4, a0
.LBB7_5:
	addi	a0, s4, 13
	call	_Znwj
	mv	s0, a0
	sw	s4, 4(a0)
	sw	zero, 8(a0)
	li	a0, 1
	addi	s4, s0, 12
	bne	s1, a0, .LBB7_8
# %bb.6:
	lbu	a0, 0(s3)
	sb	a0, 0(s4)
	j	.LBB7_9
.LBB7_7:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	s4, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	j	.LBB7_10
.LBB7_8:
	mv	a0, s4
	mv	a1, s3
	mv	a2, s1
	call	memcpy
.LBB7_9:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	s0, a0, .LBB7_15
.LBB7_10:
	sw	s4, 12(sp)
	addi	a0, sp, 12
	sw	a0, 16(sp)
	lui	a0, 6
	addi	a0, a0, -990
	sw	a0, 20(sp)
.Ltmp159:
	addi	a1, sp, 16
	mv	a0, s2
	call	_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE
.Ltmp160:
# %bb.11:
	lw	a1, 12(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, a2, .LBB7_13
.LBB7_12:
	mv	a0, s2
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB7_13:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB7_16
# %bb.14:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB7_17
.LBB7_15:
	sw	zero, 8(s0)
	sw	s1, 0(s0)
	add	s1, s1, s4
	sb	zero, 0(s1)
	j	.LBB7_10
.LBB7_16:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB7_17:
	bgtz	a2, .LBB7_12
# %bb.18:
	call	_ZdlPv
	j	.LBB7_12
.LBB7_19:
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	_ZSt20__throw_length_errorPKc
.LBB7_20:
.Ltmp161:
	mv	s0, a0
	addi	a0, sp, 12
	call	_ZNSsD2Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end7:
	.size	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE, .Lfunc_end7-_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,"aG",@progbits,_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,comdat
	.p2align	2, 0x0
GCC_except_table7:
.Lexception5:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.word	.Lfunc_begin5-.Lfunc_begin5     # >> Call Site 1 <<
	.word	.Ltmp159-.Lfunc_begin5          #   Call between .Lfunc_begin5 and .Ltmp159
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp159-.Lfunc_begin5          # >> Call Site 2 <<
	.word	.Ltmp160-.Ltmp159               #   Call between .Ltmp159 and .Ltmp160
	.word	.Ltmp161-.Lfunc_begin5          #     jumps to .Ltmp161
	.byte	0                               #   On action: cleanup
	.word	.Ltmp160-.Lfunc_begin5          # >> Call Site 3 <<
	.word	.Lfunc_end7-.Ltmp160            #   Call between .Ltmp160 and .Lfunc_end7
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end5:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE,"axG",@progbits,_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE,comdat
	.weak	_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE # -- Begin function _ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE
	.p2align	1
	.type	_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE,@function
_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE: # @_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE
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
	mv	s3, a1
	mv	s2, a0
	mv	a0, a1
	call	strlen
	beqz	a0, .LBB8_7
# %bb.1:
	mv	s1, a0
	lui	a0, 262144
	addi	a0, a0, -3
	bgeu	s1, a0, .LBB8_14
# %bb.2:
	srli	a0, s1, 2
	li	a1, 1017
	mv	s4, s1
	bltu	a0, a1, .LBB8_5
# %bb.3:
	addi	a0, s1, 29
	slli	a0, a0, 20
	srli	a0, a0, 20
	lui	a1, 1
	add	a1, a1, s1
	sub	s4, a1, a0
	lui	a0, 262144
	addi	a0, a0, -4
	bltu	s4, a0, .LBB8_5
# %bb.4:
	mv	s4, a0
.LBB8_5:
	addi	a0, s4, 13
	call	_Znwj
	mv	s0, a0
	sw	s4, 4(a0)
	sw	zero, 8(a0)
	li	a0, 1
	addi	s4, s0, 12
	bne	s1, a0, .LBB8_8
# %bb.6:
	lbu	a0, 0(s3)
	sb	a0, 0(s4)
	j	.LBB8_9
.LBB8_7:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	s4, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	j	.LBB8_10
.LBB8_8:
	mv	a0, s4
	mv	a1, s3
	mv	a2, s1
	call	memcpy
.LBB8_9:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	s0, a0, .LBB8_13
.LBB8_10:
	sw	s4, 0(s2)
	addi	s0, s2, 4
.Ltmp162:
	mv	a0, s0
	call	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp163:
# %bb.11:
.Ltmp165:
	mv	a0, s2
	call	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp166:
# %bb.12:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB8_13:
	sw	zero, 8(s0)
	sw	s1, 0(s0)
	add	s1, s1, s4
	sb	zero, 0(s1)
	j	.LBB8_10
.LBB8_14:
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	_ZSt20__throw_length_errorPKc
.LBB8_15:
.Ltmp167:
	lw	a1, 0(s0)
	mv	s1, a0
	beqz	a1, .LBB8_17
# %bb.16:
	mv	a0, s0
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB8_17:
	sw	zero, 0(s0)
	j	.LBB8_19
.LBB8_18:
.Ltmp164:
	mv	s1, a0
.LBB8_19:
	mv	a0, s2
	call	_ZNSsD2Ev
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end8:
	.size	_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE, .Lfunc_end8-_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE,"aG",@progbits,_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table8:
.Lexception6:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.word	.Lfunc_begin6-.Lfunc_begin6     # >> Call Site 1 <<
	.word	.Ltmp162-.Lfunc_begin6          #   Call between .Lfunc_begin6 and .Ltmp162
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp162-.Lfunc_begin6          # >> Call Site 2 <<
	.word	.Ltmp163-.Ltmp162               #   Call between .Ltmp162 and .Ltmp163
	.word	.Ltmp164-.Lfunc_begin6          #     jumps to .Ltmp164
	.byte	0                               #   On action: cleanup
	.word	.Ltmp165-.Lfunc_begin6          # >> Call Site 3 <<
	.word	.Ltmp166-.Ltmp165               #   Call between .Ltmp165 and .Ltmp166
	.word	.Ltmp167-.Lfunc_begin6          #     jumps to .Ltmp167
	.byte	0                               #   On action: cleanup
	.word	.Ltmp166-.Lfunc_begin6          # >> Call Site 4 <<
	.word	.Lfunc_end8-.Ltmp166            #   Call between .Ltmp166 and .Lfunc_end8
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end6:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE,"axG",@progbits,_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE,comdat
	.weak	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE # -- Begin function _ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
	.p2align	1
	.type	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE,@function
_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE: # @_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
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
	mv	s3, a1
	mv	s2, a0
	mv	a0, a1
	call	strlen
	beqz	a0, .LBB9_7
# %bb.1:
	mv	s1, a0
	lui	a0, 262144
	addi	a0, a0, -3
	bgeu	s1, a0, .LBB9_14
# %bb.2:
	srli	a0, s1, 2
	li	a1, 1017
	mv	s4, s1
	bltu	a0, a1, .LBB9_5
# %bb.3:
	addi	a0, s1, 29
	slli	a0, a0, 20
	srli	a0, a0, 20
	lui	a1, 1
	add	a1, a1, s1
	sub	s4, a1, a0
	lui	a0, 262144
	addi	a0, a0, -4
	bltu	s4, a0, .LBB9_5
# %bb.4:
	mv	s4, a0
.LBB9_5:
	addi	a0, s4, 13
	call	_Znwj
	mv	s0, a0
	sw	s4, 4(a0)
	sw	zero, 8(a0)
	li	a0, 1
	addi	s4, s0, 12
	bne	s1, a0, .LBB9_8
# %bb.6:
	lbu	a0, 0(s3)
	sb	a0, 0(s4)
	j	.LBB9_9
.LBB9_7:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	s4, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	j	.LBB9_10
.LBB9_8:
	mv	a0, s4
	mv	a1, s3
	mv	a2, s1
	call	memcpy
.LBB9_9:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	s0, a0, .LBB9_13
.LBB9_10:
	sw	s4, 0(s2)
	addi	s0, s2, 4
.Ltmp168:
	mv	a0, s0
	call	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp169:
# %bb.11:
.Ltmp171:
	mv	a0, s2
	call	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp172:
# %bb.12:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB9_13:
	sw	zero, 8(s0)
	sw	s1, 0(s0)
	add	s1, s1, s4
	sb	zero, 0(s1)
	j	.LBB9_10
.LBB9_14:
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	_ZSt20__throw_length_errorPKc
.LBB9_15:
.Ltmp173:
	lw	a1, 0(s0)
	mv	s1, a0
	beqz	a1, .LBB9_17
# %bb.16:
	mv	a0, s0
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB9_17:
	sw	zero, 0(s0)
	j	.LBB9_19
.LBB9_18:
.Ltmp170:
	mv	s1, a0
.LBB9_19:
	mv	a0, s2
	call	_ZNSsD2Ev
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end9:
	.size	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE, .Lfunc_end9-_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE,"aG",@progbits,_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table9:
.Lexception7:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end7-.Lcst_begin7
.Lcst_begin7:
	.word	.Lfunc_begin7-.Lfunc_begin7     # >> Call Site 1 <<
	.word	.Ltmp168-.Lfunc_begin7          #   Call between .Lfunc_begin7 and .Ltmp168
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp168-.Lfunc_begin7          # >> Call Site 2 <<
	.word	.Ltmp169-.Ltmp168               #   Call between .Ltmp168 and .Ltmp169
	.word	.Ltmp170-.Lfunc_begin7          #     jumps to .Ltmp170
	.byte	0                               #   On action: cleanup
	.word	.Ltmp171-.Lfunc_begin7          # >> Call Site 3 <<
	.word	.Ltmp172-.Ltmp171               #   Call between .Ltmp171 and .Ltmp172
	.word	.Ltmp173-.Lfunc_begin7          #     jumps to .Ltmp173
	.byte	0                               #   On action: cleanup
	.word	.Ltmp172-.Lfunc_begin7          # >> Call Site 4 <<
	.word	.Lfunc_end9-.Ltmp172            #   Call between .Ltmp172 and .Lfunc_end9
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end7:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNKSt10filesystem4path9extensionEv,"axG",@progbits,_ZNKSt10filesystem4path9extensionEv,comdat
	.weak	_ZNKSt10filesystem4path9extensionEv # -- Begin function _ZNKSt10filesystem4path9extensionEv
	.p2align	1
	.type	_ZNKSt10filesystem4path9extensionEv,@function
_ZNKSt10filesystem4path9extensionEv:    # @_ZNKSt10filesystem4path9extensionEv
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
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	mv	s0, a0
	mv	a0, a1
	call	_ZNKSt10filesystem4path17_M_find_extensionEv
	beqz	a0, .LBB10_8
# %bb.1:
	mv	a4, a0
	mv	a2, a1
	li	a0, -1
	beq	a1, a0, .LBB10_8
# %bb.2:
	lw	a0, 0(a4)
	lw	a3, -12(a0)
	bltu	a3, a2, .LBB10_13
# %bb.3:
	addi	a0, sp, 12
	li	a3, -1
	mv	a1, a4
	call	_ZNSsC2ERKSsjj
	lw	a0, 12(sp)
	sw	a0, 0(s0)
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	sw	a0, 12(sp)
	addi	s1, s0, 4
.Ltmp177:
	mv	a0, s1
	call	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp178:
# %bb.4:
.Ltmp180:
	mv	a0, s0
	call	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp181:
# %bb.5:
	lw	a1, 12(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	beq	a0, a2, .LBB10_9
# %bb.6:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB10_10
# %bb.7:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB10_11
.LBB10_8:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	sw	a0, 0(s0)
	addi	a0, s0, 4
.Ltmp174:
	call	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp175:
.LBB10_9:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB10_10:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB10_11:
	bgtz	a2, .LBB10_9
# %bb.12:
	call	_ZdlPv
	j	.LBB10_9
.LBB10_13:
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	lui	a1, %hi(.L.str.10)
	addi	a1, a1, %lo(.L.str.10)
	call	_ZSt24__throw_out_of_range_fmtPKcz
.LBB10_14:
.Ltmp182:
	lw	a1, 0(s1)
	mv	s2, a0
	beqz	a1, .LBB10_16
# %bb.15:
	mv	a0, s1
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB10_16:
	sw	zero, 0(s1)
	j	.LBB10_18
.LBB10_17:
.Ltmp179:
	mv	s2, a0
.LBB10_18:
	mv	a0, s0
	call	_ZNSsD2Ev
	addi	a0, sp, 12
	call	_ZNSsD2Ev
	mv	a0, s2
	call	_Unwind_Resume
.LBB10_19:
.Ltmp176:
	call	__clang_call_terminate
.Lfunc_end10:
	.size	_ZNKSt10filesystem4path9extensionEv, .Lfunc_end10-_ZNKSt10filesystem4path9extensionEv
	.cfi_endproc
	.section	.gcc_except_table._ZNKSt10filesystem4path9extensionEv,"aG",@progbits,_ZNKSt10filesystem4path9extensionEv,comdat
	.p2align	2, 0x0
GCC_except_table10:
.Lexception8:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end8-.Lcst_begin8
.Lcst_begin8:
	.word	.Lfunc_begin8-.Lfunc_begin8     # >> Call Site 1 <<
	.word	.Ltmp177-.Lfunc_begin8          #   Call between .Lfunc_begin8 and .Ltmp177
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp177-.Lfunc_begin8          # >> Call Site 2 <<
	.word	.Ltmp178-.Ltmp177               #   Call between .Ltmp177 and .Ltmp178
	.word	.Ltmp179-.Lfunc_begin8          #     jumps to .Ltmp179
	.byte	0                               #   On action: cleanup
	.word	.Ltmp180-.Lfunc_begin8          # >> Call Site 3 <<
	.word	.Ltmp181-.Ltmp180               #   Call between .Ltmp180 and .Ltmp181
	.word	.Ltmp182-.Lfunc_begin8          #     jumps to .Ltmp182
	.byte	0                               #   On action: cleanup
	.word	.Ltmp174-.Lfunc_begin8          # >> Call Site 4 <<
	.word	.Ltmp175-.Ltmp174               #   Call between .Ltmp174 and .Ltmp175
	.word	.Ltmp176-.Lfunc_begin8          #     jumps to .Ltmp176
	.byte	1                               #   On action: 1
	.word	.Ltmp175-.Lfunc_begin8          # >> Call Site 5 <<
	.word	.Lfunc_end10-.Ltmp175           #   Call between .Ltmp175 and .Lfunc_end10
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end8:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase1:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE,"axG",@progbits,_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE,comdat
	.weak	_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE # -- Begin function _ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE
	.p2align	1
	.type	_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE,@function
_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE: # @_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE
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
	mv	s3, a1
	mv	s2, a0
	mv	a0, a1
	call	strlen
	beqz	a0, .LBB11_7
# %bb.1:
	mv	s1, a0
	lui	a0, 262144
	addi	a0, a0, -3
	bgeu	s1, a0, .LBB11_14
# %bb.2:
	srli	a0, s1, 2
	li	a1, 1017
	mv	s4, s1
	bltu	a0, a1, .LBB11_5
# %bb.3:
	addi	a0, s1, 29
	slli	a0, a0, 20
	srli	a0, a0, 20
	lui	a1, 1
	add	a1, a1, s1
	sub	s4, a1, a0
	lui	a0, 262144
	addi	a0, a0, -4
	bltu	s4, a0, .LBB11_5
# %bb.4:
	mv	s4, a0
.LBB11_5:
	addi	a0, s4, 13
	call	_Znwj
	mv	s0, a0
	sw	s4, 4(a0)
	sw	zero, 8(a0)
	li	a0, 1
	addi	s4, s0, 12
	bne	s1, a0, .LBB11_8
# %bb.6:
	lbu	a0, 0(s3)
	sb	a0, 0(s4)
	j	.LBB11_9
.LBB11_7:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	s4, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	j	.LBB11_10
.LBB11_8:
	mv	a0, s4
	mv	a1, s3
	mv	a2, s1
	call	memcpy
.LBB11_9:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	s0, a0, .LBB11_13
.LBB11_10:
	sw	s4, 0(s2)
	addi	s0, s2, 4
.Ltmp183:
	mv	a0, s0
	call	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp184:
# %bb.11:
.Ltmp186:
	mv	a0, s2
	call	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp187:
# %bb.12:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB11_13:
	sw	zero, 8(s0)
	sw	s1, 0(s0)
	add	s1, s1, s4
	sb	zero, 0(s1)
	j	.LBB11_10
.LBB11_14:
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	_ZSt20__throw_length_errorPKc
.LBB11_15:
.Ltmp188:
	lw	a1, 0(s0)
	mv	s1, a0
	beqz	a1, .LBB11_17
# %bb.16:
	mv	a0, s0
	call	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB11_17:
	sw	zero, 0(s0)
	j	.LBB11_19
.LBB11_18:
.Ltmp185:
	mv	s1, a0
.LBB11_19:
	mv	a0, s2
	call	_ZNSsD2Ev
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end11:
	.size	_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE, .Lfunc_end11-_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE,"aG",@progbits,_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE,comdat
	.p2align	2, 0x0
GCC_except_table11:
.Lexception9:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end9-.Lcst_begin9
.Lcst_begin9:
	.word	.Lfunc_begin9-.Lfunc_begin9     # >> Call Site 1 <<
	.word	.Ltmp183-.Lfunc_begin9          #   Call between .Lfunc_begin9 and .Ltmp183
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp183-.Lfunc_begin9          # >> Call Site 2 <<
	.word	.Ltmp184-.Ltmp183               #   Call between .Ltmp183 and .Ltmp184
	.word	.Ltmp185-.Lfunc_begin9          #     jumps to .Ltmp185
	.byte	0                               #   On action: cleanup
	.word	.Ltmp186-.Lfunc_begin9          # >> Call Site 3 <<
	.word	.Ltmp187-.Ltmp186               #   Call between .Ltmp186 and .Ltmp187
	.word	.Ltmp188-.Lfunc_begin9          #     jumps to .Ltmp188
	.byte	0                               #   On action: cleanup
	.word	.Ltmp187-.Lfunc_begin9          # >> Call Site 4 <<
	.word	.Lfunc_end11-.Ltmp187           #   Call between .Ltmp187 and .Lfunc_end11
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end9:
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
.Lfunc_end12:
	.size	__clang_call_terminate, .Lfunc_end12-__clang_call_terminate
                                        # -- End function
	.section	.text._ZNSt3setISsSt4lessISsESaISsEED2Ev,"axG",@progbits,_ZNSt3setISsSt4lessISsESaISsEED2Ev,comdat
	.weak	_ZNSt3setISsSt4lessISsESaISsEED2Ev # -- Begin function _ZNSt3setISsSt4lessISsESaISsEED2Ev
	.p2align	1
	.type	_ZNSt3setISsSt4lessISsESaISsEED2Ev,@function
_ZNSt3setISsSt4lessISsESaISsEED2Ev:     # @_ZNSt3setISsSt4lessISsESaISsEED2Ev
.Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception10
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	lw	a1, 8(a0)
.Ltmp189:
	call	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE
.Ltmp190:
# %bb.1:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB13_2:
.Ltmp191:
	call	__clang_call_terminate
.Lfunc_end13:
	.size	_ZNSt3setISsSt4lessISsESaISsEED2Ev, .Lfunc_end13-_ZNSt3setISsSt4lessISsESaISsEED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt3setISsSt4lessISsESaISsEED2Ev,"aG",@progbits,_ZNSt3setISsSt4lessISsESaISsEED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table13:
.Lexception10:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end10-.Lcst_begin10
.Lcst_begin10:
	.word	.Ltmp189-.Lfunc_begin10         # >> Call Site 1 <<
	.word	.Ltmp190-.Ltmp189               #   Call between .Ltmp189 and .Ltmp190
	.word	.Ltmp191-.Lfunc_begin10         #     jumps to .Ltmp191
	.byte	1                               #   On action: 1
.Lcst_end10:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase2:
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
	bgeu	a2, a0, .LBB14_18
# %bb.1:
	lw	a0, 4(s1)
	slli	s0, a0, 1
	bltu	a2, s0, .LBB14_3
# %bb.2:
	mv	s0, a2
.LBB14_3:
	bltu	a0, a2, .LBB14_5
# %bb.4:
	mv	s0, a2
.LBB14_5:
	srli	a1, s0, 2
	li	a2, 1017
	bltu	a1, a2, .LBB14_9
# %bb.6:
	bgeu	a0, s0, .LBB14_9
# %bb.7:
	addi	a0, s0, 29
	slli	a0, a0, 20
	srli	a0, a0, 20
	lui	a1, 1
	add	a1, a1, s0
	sub	s0, a1, a0
	lui	a0, 262144
	addi	a0, a0, -4
	bltu	s0, a0, .LBB14_9
# %bb.8:
	mv	s0, a0
.LBB14_9:
	addi	a0, s0, 13
	bltz	a0, .LBB14_16
# %bb.10:
	call	_Znwj
	sw	s0, 4(a0)
	sw	zero, 8(a0)
	addi	s2, a0, 12
	beqz	s3, .LBB14_14
# %bb.11:
	li	a2, 1
	addi	s1, s1, 12
	bne	s3, a2, .LBB14_13
# %bb.12:
	lbu	a2, 0(s1)
	sb	a2, 0(s2)
	j	.LBB14_14
.LBB14_13:
	mv	s0, a0
	mv	a0, s2
	mv	a1, s1
	mv	a2, s3
	call	memcpy
	mv	a0, s0
.LBB14_14:
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a2, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, a2, .LBB14_17
.LBB14_15:
	mv	a0, s2
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB14_16:
	call	_ZSt17__throw_bad_allocv
.LBB14_17:
	sw	zero, 8(a0)
	sw	s3, 0(a0)
	add	a0, a0, s3
	sb	zero, 12(a0)
	j	.LBB14_15
.LBB14_18:
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end14:
	.size	_ZNSs4_Rep8_M_cloneERKSaIcEj, .Lfunc_end14-_ZNSs4_Rep8_M_cloneERKSaIcEj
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
	bltu	a4, a2, .LBB15_16
# %bb.1:
	mv	s2, a0
	sub	a4, a4, a2
	bltu	a4, a3, .LBB15_3
# %bb.2:
	mv	a4, a3
.LBB15_3:
	beqz	a4, .LBB15_11
# %bb.4:
	add	s3, a1, a2
	add	a1, a1, a4
	sub	s1, a2, s3
	add	s1, s1, a1
	lui	a0, 262144
	addi	a0, a0, -3
	bgeu	s1, a0, .LBB15_17
# %bb.5:
	srli	a0, s1, 2
	li	a1, 1017
	mv	s0, s1
	bltu	a0, a1, .LBB15_8
# %bb.6:
	addi	a0, s1, 29
	slli	a0, a0, 20
	srli	a0, a0, 20
	lui	a1, 1
	add	a1, a1, s1
	sub	s0, a1, a0
	lui	a0, 262144
	addi	a0, a0, -4
	bltu	s0, a0, .LBB15_8
# %bb.7:
	mv	s0, a0
.LBB15_8:
	addi	a0, s0, 13
	call	_Znwj
	sw	s0, 4(a0)
	sw	zero, 8(a0)
	addi	s0, a0, 12
	beqz	s1, .LBB15_13
# %bb.9:
	li	a1, 1
	bne	s1, a1, .LBB15_12
# %bb.10:
	lbu	a1, 0(s3)
	sb	a1, 0(s0)
	j	.LBB15_13
.LBB15_11:
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	s0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	j	.LBB15_14
.LBB15_12:
	mv	s4, a0
	mv	a0, s0
	mv	a1, s3
	mv	a2, s1
	call	memcpy
	mv	a0, s4
.LBB15_13:
	lui	a1, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	a1, a1, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, a1, .LBB15_15
.LBB15_14:
	sw	s0, 0(s2)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB15_15:
	sw	zero, 8(a0)
	sw	s1, 0(a0)
	add	s1, s1, s0
	sb	zero, 0(s1)
	j	.LBB15_14
.LBB15_16:
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	lui	a1, %hi(.L.str.12)
	addi	a1, a1, %lo(.L.str.12)
	mv	a3, a4
	call	_ZSt24__throw_out_of_range_fmtPKcz
.LBB15_17:
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end15:
	.size	_ZNSsC2ERKSsjj, .Lfunc_end15-_ZNSsC2ERKSsjj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE,"axG",@progbits,_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE,comdat
	.weak	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE # -- Begin function _ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE
	.p2align	1
	.type	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE,@function
_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE: # @_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE
	.cfi_startproc
# %bb.0:
	beqz	a1, .LBB16_10
# %bb.1:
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
	mv	s0, a1
	mv	s2, a0
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s3, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	lui	s4, %hi(__libc_single_threaded)
	li	s5, -1
.LBB16_2:                               # =>This Inner Loop Header: Depth=1
	mv	s1, s0
	lw	a1, 12(s0)
	mv	a0, s2
	call	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE
	lw	a1, 16(s0)
	lw	s0, 8(s0)
	addi	a0, a1, -12
	bne	a0, s3, .LBB16_4
.LBB16_3:                               #   in Loop: Header=BB16_2 Depth=1
	mv	a0, s1
	call	_ZdlPv
	bnez	s0, .LBB16_2
	j	.LBB16_9
.LBB16_4:                               #   in Loop: Header=BB16_2 Depth=1
	lbu	a2, %lo(__libc_single_threaded)(s4)
	beqz	a2, .LBB16_6
# %bb.5:                                #   in Loop: Header=BB16_2 Depth=1
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB16_7
.LBB16_6:                               #   in Loop: Header=BB16_2 Depth=1
	addi	a1, a1, -4
	amoadd.w.aqrl	a2, s5, (a1)
.LBB16_7:                               #   in Loop: Header=BB16_2 Depth=1
	bgtz	a2, .LBB16_3
# %bb.8:                                #   in Loop: Header=BB16_2 Depth=1
	call	_ZdlPv
	j	.LBB16_3
.LBB16_9:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
.LBB16_10:
	ret
.Lfunc_end16:
	.size	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE, .Lfunc_end16-_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_,"axG",@progbits,_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_,comdat
	.weak	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_ # -- Begin function _ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_
	.p2align	1
	.type	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_,@function
_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_: # @_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_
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
	mv	s3, a1
	mv	s6, a0
	call	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs
	beqz	a1, .LBB17_10
# %bb.1:
	mv	s7, a1
	lw	s5, 0(s3)
	addi	s4, s6, 4
	li	s2, 1
	li	s0, 1
	bnez	a0, .LBB17_9
# %bb.2:
	li	s0, 1
	beq	s4, s7, .LBB17_9
# %bb.3:
	lw	a1, 16(s7)
	lw	s0, -12(s5)
	lw	s1, -12(a1)
	mv	a2, s1
	bltu	s1, s0, .LBB17_5
# %bb.4:
	mv	a2, s0
.LBB17_5:
	beqz	a2, .LBB17_7
# %bb.6:
	mv	a0, s5
	call	memcmp
	bnez	a0, .LBB17_8
.LBB17_7:
	sub	a0, s0, s1
.LBB17_8:
	srli	s0, a0, 31
.LBB17_9:
	li	a0, 20
	call	_Znwj
	mv	s1, a0
	sw	s5, 16(a0)
	lui	a0, %hi(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	addi	a0, a0, %lo(_ZNSs4_Rep20_S_empty_rep_storageE+12)
	sw	a0, 0(s3)
	mv	a0, s0
	mv	a1, s1
	mv	a2, s7
	mv	a3, s4
	call	_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_
	mv	a0, s1
	lw	a1, 20(s6)
	addi	a1, a1, 1
	sw	a1, 20(s6)
	j	.LBB17_11
.LBB17_10:
	li	s2, 0
.LBB17_11:
	mv	a1, s2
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
.Lfunc_end17:
	.size	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_, .Lfunc_end17-_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs,"axG",@progbits,_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs,comdat
	.weak	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs # -- Begin function _ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs
	.p2align	1
	.type	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs,@function
_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs: # @_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs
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
	mv	s3, a0
	lw	a2, 8(a0)
	mv	s2, a1
	beqz	a2, .LBB18_17
# %bb.1:
	lw	s4, 0(s2)
	lw	s1, -12(s4)
	j	.LBB18_4
.LBB18_2:                               #   in Loop: Header=BB18_4 Depth=1
	sub	a0, s1, s0
.LBB18_3:                               #   in Loop: Header=BB18_4 Depth=1
	srai	a1, a0, 31
	andi	a1, a1, -4
	add	a1, a1, s5
	lw	a2, 12(a1)
	beqz	a2, .LBB18_8
.LBB18_4:                               # =>This Inner Loop Header: Depth=1
	mv	s5, a2
	lw	a1, 16(a2)
	lw	s0, -12(a1)
	mv	a2, s0
	bltu	s0, s1, .LBB18_6
# %bb.5:                                #   in Loop: Header=BB18_4 Depth=1
	mv	a2, s1
.LBB18_6:                               #   in Loop: Header=BB18_4 Depth=1
	beqz	a2, .LBB18_2
# %bb.7:                                #   in Loop: Header=BB18_4 Depth=1
	mv	a0, s4
	call	memcmp
	bnez	a0, .LBB18_3
	j	.LBB18_2
.LBB18_8:
	mv	s4, s5
	bgez	a0, .LBB18_11
# %bb.9:
	lw	a0, 12(s3)
	beq	s5, a0, .LBB18_18
.LBB18_10:
	mv	a0, s5
	call	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base
	mv	s4, a0
.LBB18_11:
	lw	a0, 16(s4)
	lw	a1, 0(s2)
	lw	s1, -12(a0)
	lw	s0, -12(a1)
	mv	a2, s0
	bltu	s0, s1, .LBB18_13
# %bb.12:
	mv	a2, s1
.LBB18_13:
	beqz	a2, .LBB18_15
# %bb.14:
	call	memcmp
	bnez	a0, .LBB18_16
.LBB18_15:
	sub	a0, s1, s0
.LBB18_16:
	slti	a1, a0, 0
	srai	a0, a0, 31
	and	s5, a0, s5
	addi	a1, a1, -1
	and	a0, a1, s4
	j	.LBB18_19
.LBB18_17:
	addi	s5, s3, 4
	lw	a0, 12(s3)
	bne	s5, a0, .LBB18_10
.LBB18_18:
	li	a0, 0
.LBB18_19:
	mv	a1, s5
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end18:
	.size	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs, .Lfunc_end18-_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE,"axG",@progbits,_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE,comdat
	.weak	_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE # -- Begin function _ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE
	.p2align	1
	.type	_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE,@function
_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE: # @_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE
.Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception11
# %bb.0:
	addi	sp, sp, -224
	.cfi_def_cfa_offset 224
	sw	ra, 220(sp)                     # 4-byte Folded Spill
	sw	s0, 216(sp)                     # 4-byte Folded Spill
	sw	s1, 212(sp)                     # 4-byte Folded Spill
	sw	s2, 208(sp)                     # 4-byte Folded Spill
	sw	s3, 204(sp)                     # 4-byte Folded Spill
	sw	s4, 200(sp)                     # 4-byte Folded Spill
	sw	s5, 196(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	mv	s3, a1
	mv	s2, a0
	addi	a0, sp, 16
	addi	s0, sp, 16
	call	_ZNSt19basic_ostringstreamIcSt11char_traitsIcESaIcEEC1Ev
	lbu	a1, 4(s3)
	lw	a0, 16(sp)
	sb	a1, 12(sp)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a0, 8(a0)
	beqz	a0, .LBB19_2
# %bb.1:
.Ltmp192:
	addi	a0, sp, 16
	addi	a1, sp, 12
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp193:
	j	.LBB19_3
.LBB19_2:
.Ltmp194:
	addi	a0, sp, 16
	call	_ZNSo3putEc
.Ltmp195:
.LBB19_3:
	lw	a0, 0(s3)
	lw	s1, 0(a0)
	lw	s0, -12(s1)
	beqz	s0, .LBB19_14
# %bb.4:
	addi	s5, sp, 24
	j	.LBB19_7
.LBB19_5:                               #   in Loop: Header=BB19_7 Depth=1
.Ltmp202:
	addi	a0, sp, 16
	mv	a1, s4
	call	_ZNSo3putEc
.Ltmp203:
.LBB19_6:                               #   in Loop: Header=BB19_7 Depth=1
	addi	s0, s0, -1
	addi	s1, s1, 1
	beqz	s0, .LBB19_14
.LBB19_7:                               # =>This Inner Loop Header: Depth=1
	lbu	s4, 0(s1)
	lbu	a0, 4(s3)
	lbu	a1, 5(s3)
	beq	s4, a0, .LBB19_9
# %bb.8:                                #   in Loop: Header=BB19_7 Depth=1
	bne	s4, a1, .LBB19_12
.LBB19_9:                               #   in Loop: Header=BB19_7 Depth=1
	lw	a0, 16(sp)
	sb	a1, 12(sp)
	lw	a0, -12(a0)
	add	a0, a0, s5
	lw	a0, 0(a0)
	beqz	a0, .LBB19_11
# %bb.10:                               #   in Loop: Header=BB19_7 Depth=1
.Ltmp196:
	addi	a0, sp, 16
	addi	a1, sp, 12
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp197:
	j	.LBB19_12
.LBB19_11:                              #   in Loop: Header=BB19_7 Depth=1
.Ltmp198:
	addi	a0, sp, 16
	call	_ZNSo3putEc
.Ltmp199:
.LBB19_12:                              #   in Loop: Header=BB19_7 Depth=1
	lw	a0, 16(sp)
	sb	s4, 12(sp)
	lw	a0, -12(a0)
	add	a0, a0, s5
	lw	a0, 0(a0)
	beqz	a0, .LBB19_5
# %bb.13:                               #   in Loop: Header=BB19_7 Depth=1
.Ltmp200:
	addi	a0, sp, 16
	addi	a1, sp, 12
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp201:
	j	.LBB19_6
.LBB19_14:
	lbu	a1, 4(s3)
	lw	a0, 16(sp)
	sb	a1, 12(sp)
	lw	a0, -12(a0)
	addi	a2, sp, 16
	add	a0, a0, a2
	lw	a0, 8(a0)
	beqz	a0, .LBB19_16
# %bb.15:
.Ltmp205:
	addi	a0, sp, 16
	addi	a1, sp, 12
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp206:
	j	.LBB19_17
.LBB19_16:
.Ltmp207:
	addi	a0, sp, 16
	call	_ZNSo3putEc
.Ltmp208:
.LBB19_17:
	addi	a1, sp, 20
.Ltmp210:
	addi	a0, sp, 12
	call	_ZNKSt15basic_stringbufIcSt11char_traitsIcESaIcEE3strEv
.Ltmp211:
# %bb.18:
	lw	a1, 12(sp)
	lw	a2, -12(a1)
.Ltmp213:
	mv	a0, s2
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp214:
# %bb.19:
	mv	s0, a0
	lw	a1, 12(sp)
	addi	a0, a1, -12
	lui	a2, %hi(_ZNSs4_Rep20_S_empty_rep_storageE)
	addi	s1, a2, %lo(_ZNSs4_Rep20_S_empty_rep_storageE)
	bne	a0, s1, .LBB19_22
.LBB19_20:
	lui	a0, %hi(_ZTTSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE)
	lw	a1, %lo(_ZTTSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE)(a0)
	sw	a1, 16(sp)
	lw	a1, -12(a1)
	addi	a0, a0, %lo(_ZTTSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE)
	lw	a0, 12(a0)
	addi	a2, sp, 16
	add	a2, a2, a1
	lw	a1, 56(sp)
	sw	a0, 0(a2)
	lui	a0, %hi(_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE+8)
	addi	a2, a0, %lo(_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE+8)
	addi	a0, a1, -12
	sw	a2, 20(sp)
	bne	a0, s1, .LBB19_24
.LBB19_21:
	lui	a0, %hi(_ZTVSt15basic_streambufIcSt11char_traitsIcEE+8)
	addi	a0, a0, %lo(_ZTVSt15basic_streambufIcSt11char_traitsIcEE+8)
	sw	a0, 20(sp)
	addi	a0, sp, 48
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 60
	call	_ZNSt8ios_baseD2Ev
	mv	a0, s0
	lw	ra, 220(sp)                     # 4-byte Folded Reload
	lw	s0, 216(sp)                     # 4-byte Folded Reload
	lw	s1, 212(sp)                     # 4-byte Folded Reload
	lw	s2, 208(sp)                     # 4-byte Folded Reload
	lw	s3, 204(sp)                     # 4-byte Folded Reload
	lw	s4, 200(sp)                     # 4-byte Folded Reload
	lw	s5, 196(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 224
	ret
.LBB19_22:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB19_26
# %bb.23:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB19_27
.LBB19_24:
	lui	a2, %hi(__libc_single_threaded)
	lbu	a2, %lo(__libc_single_threaded)(a2)
	beqz	a2, .LBB19_29
# %bb.25:
	lw	a2, -4(a1)
	addi	a3, a2, -1
	sw	a3, -4(a1)
	j	.LBB19_30
.LBB19_26:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB19_27:
	bgtz	a2, .LBB19_20
# %bb.28:
	call	_ZdlPv
	j	.LBB19_20
.LBB19_29:
	addi	a1, a1, -4
	li	a2, -1
	amoadd.w.aqrl	a2, a2, (a1)
.LBB19_30:
	bgtz	a2, .LBB19_21
# %bb.31:
	call	_ZdlPv
	j	.LBB19_21
.LBB19_32:
.Ltmp215:
	mv	s0, a0
	addi	a0, sp, 12
	call	_ZNSsD2Ev
	j	.LBB19_37
.LBB19_33:
.Ltmp212:
	j	.LBB19_36
.LBB19_34:
.Ltmp209:
	j	.LBB19_36
.LBB19_35:
.Ltmp204:
.LBB19_36:
	mv	s0, a0
.LBB19_37:
	addi	a0, sp, 16
	call	_ZNSt19basic_ostringstreamIcSt11char_traitsIcESaIcEED1Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end19:
	.size	_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE, .Lfunc_end19-_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE,"aG",@progbits,_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE,comdat
	.p2align	2, 0x0
GCC_except_table19:
.Lexception11:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end11-.Lcst_begin11
.Lcst_begin11:
	.word	.Lfunc_begin11-.Lfunc_begin11   # >> Call Site 1 <<
	.word	.Ltmp192-.Lfunc_begin11         #   Call between .Lfunc_begin11 and .Ltmp192
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp192-.Lfunc_begin11         # >> Call Site 2 <<
	.word	.Ltmp195-.Ltmp192               #   Call between .Ltmp192 and .Ltmp195
	.word	.Ltmp209-.Lfunc_begin11         #     jumps to .Ltmp209
	.byte	0                               #   On action: cleanup
	.word	.Ltmp202-.Lfunc_begin11         # >> Call Site 3 <<
	.word	.Ltmp201-.Ltmp202               #   Call between .Ltmp202 and .Ltmp201
	.word	.Ltmp204-.Lfunc_begin11         #     jumps to .Ltmp204
	.byte	0                               #   On action: cleanup
	.word	.Ltmp205-.Lfunc_begin11         # >> Call Site 4 <<
	.word	.Ltmp208-.Ltmp205               #   Call between .Ltmp205 and .Ltmp208
	.word	.Ltmp209-.Lfunc_begin11         #     jumps to .Ltmp209
	.byte	0                               #   On action: cleanup
	.word	.Ltmp210-.Lfunc_begin11         # >> Call Site 5 <<
	.word	.Ltmp211-.Ltmp210               #   Call between .Ltmp210 and .Ltmp211
	.word	.Ltmp212-.Lfunc_begin11         #     jumps to .Ltmp212
	.byte	0                               #   On action: cleanup
	.word	.Ltmp213-.Lfunc_begin11         # >> Call Site 6 <<
	.word	.Ltmp214-.Ltmp213               #   Call between .Ltmp213 and .Ltmp214
	.word	.Ltmp215-.Lfunc_begin11         #     jumps to .Ltmp215
	.byte	0                               #   On action: cleanup
	.word	.Ltmp214-.Lfunc_begin11         # >> Call Site 7 <<
	.word	.Lfunc_end19-.Ltmp214           #   Call between .Ltmp214 and .Lfunc_end19
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end11:
	.p2align	2, 0x0
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"old"
	.size	.L.str, 4

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"a"
	.size	.L.str.1, 2

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"b"
	.size	.L.str.2, 2

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"f.txt"
	.size	.L.str.3, 6

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"text"
	.size	.L.str.4, 5

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"a/../x"
	.size	.L.str.5, 7

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"a/f.txt"
	.size	.L.str.6, 8

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"no"
	.size	.L.str.7, 3

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"basic_string::_S_create"
	.size	.L.str.8, 24

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"basic_string::substr"
	.size	.L.str.10, 21

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"%s: __pos (which is %zu) > this->size() (which is %zu)"
	.size	.L.str.11, 55

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"basic_string::basic_string"
	.size	.L.str.12, 27

	.section	".linker-options","e",@llvm_linker_options
	.data
	.p2align	2, 0x0
.L_ZTINSt10filesystem16filesystem_errorE.DW.stub:
	.word	_ZTINSt10filesystem16filesystem_errorE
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
	.addrsig_sym _ZTINSt10filesystem16filesystem_errorE
	.addrsig_sym _ZNSs4_Rep20_S_empty_rep_storageE

	.text
	.syntax unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.eabi_attribute	6, 10	@ Tag_CPU_arch
	.eabi_attribute	7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
	.eabi_attribute	34, 1	@ Tag_CPU_unaligned_access
	.eabi_attribute	15, 1	@ Tag_ABI_PCS_RW_data
	.eabi_attribute	16, 1	@ Tag_ABI_PCS_RO_data
	.eabi_attribute	17, 2	@ Tag_ABI_PCS_GOT_use
	.eabi_attribute	20, 1	@ Tag_ABI_FP_denormal
	.eabi_attribute	21, 0	@ Tag_ABI_FP_exceptions
	.eabi_attribute	23, 3	@ Tag_ABI_FP_number_model
	.eabi_attribute	24, 1	@ Tag_ABI_align_needed
	.eabi_attribute	25, 1	@ Tag_ABI_align_preserved
	.eabi_attribute	38, 1	@ Tag_ABI_FP_16bit_format
	.eabi_attribute	18, 4	@ Tag_ABI_PCS_wchar_t
	.eabi_attribute	26, 2	@ Tag_ABI_enum_size
	.eabi_attribute	14, 0	@ Tag_ABI_PCS_R9_use
	.file	"older_folders.cpp"
                                        @ Start of file scope inline assembly
	.globl	_ZSt21ios_base_library_initv

                                        @ End of file scope inline assembly
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
.Lfunc_begin0:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#380
	sub	sp, sp, #380
	ldr	r1, .LCPI0_59
	add	r0, sp, #360
	mov	r2, #2
.LPC0_0:
	add	r1, pc, r1
	bl	_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE
.Ltmp0:
	bl	_ZNSt10filesystem10remove_allERKNS_4pathE
.Ltmp1:
@ %bb.1:
.Ltmp3:
	ldr	r1, .LCPI0_60
	add	r0, sp, #352
	mov	r2, #2
.LPC0_1:
	add	r1, pc, r1
	bl	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
.Ltmp4:
@ %bb.2:
.Ltmp6:
	add	r4, sp, #352
	add	r0, sp, #368
	add	r1, sp, #360
	mov	r2, r4
	bl	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp7:
@ %bb.3:
.Ltmp9:
	ldr	r1, .LCPI0_61
	add	r0, sp, #344
	mov	r2, #2
.LPC0_2:
	add	r1, pc, r1
	bl	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
.Ltmp10:
@ %bb.4:
.Ltmp12:
	add	r5, sp, #368
	add	r6, sp, #344
	add	r0, sp, #68
	mov	r1, r5
	mov	r2, r6
	bl	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp13:
@ %bb.5:
.Ltmp15:
	add	r7, sp, #68
	mov	r0, r7
	bl	_ZNSt10filesystem18create_directoriesERKNS_4pathE
.Ltmp16:
@ %bb.6:
	ldr	r1, [sp, #72]
	cmp	r1, #0
	beq	.LBB0_8
@ %bb.7:
	add	r0, r7, #4
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_8:
	mov	r0, #0
	ldr	r1, [sp, #68]
	str	r0, [sp, #72]
	ldr	r2, .LCPI0_62
	sub	r0, r1, #12
.LPC0_3:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB0_142
.LBB0_9:
	ldr	r1, [sp, #348]
	cmp	r1, #0
	beq	.LBB0_11
@ %bb.10:
	add	r0, r6, #4
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_11:
	mov	r0, #0
	ldr	r1, [sp, #344]
	str	r0, [sp, #348]
	ldr	r2, .LCPI0_63
	sub	r0, r1, #12
.LPC0_5:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB0_144
.LBB0_12:
	ldr	r1, [sp, #372]
	cmp	r1, #0
	beq	.LBB0_14
@ %bb.13:
	add	r0, r5, #4
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_14:
	mov	r0, #0
	ldr	r1, [sp, #368]
	str	r0, [sp, #372]
	ldr	r2, .LCPI0_64
	sub	r0, r1, #12
.LPC0_7:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB0_146
.LBB0_15:
	ldr	r1, [sp, #356]
	cmp	r1, #0
	beq	.LBB0_17
@ %bb.16:
	add	r0, r4, #4
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_17:
	mov	r0, #0
	ldr	r1, [sp, #352]
	str	r0, [sp, #356]
	ldr	r2, .LCPI0_65
	sub	r0, r1, #12
.LPC0_9:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB0_148
.LBB0_18:
.Ltmp18:
	ldr	r1, .LCPI0_66
	add	r0, sp, #344
	mov	r2, #2
.LPC0_11:
	add	r1, pc, r1
	bl	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
.Ltmp19:
@ %bb.19:
.Ltmp21:
	add	r8, sp, #344
	add	r0, sp, #352
	add	r1, sp, #360
	mov	r2, r8
	bl	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp22:
@ %bb.20:
.Ltmp24:
	ldr	r1, .LCPI0_67
	add	r0, sp, #56
	mov	r2, #2
.LPC0_12:
	add	r1, pc, r1
	bl	_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE
.Ltmp25:
@ %bb.21:
.Ltmp27:
	add	r4, sp, #368
	add	r6, sp, #352
	add	r7, sp, #56
	mov	r0, r4
	mov	r1, r6
	mov	r2, r7
	bl	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp28:
@ %bb.22:
	ldr	r1, [sp, #368]
.Ltmp30:
	add	r0, sp, #68
	mov	r2, #16
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode
.Ltmp31:
@ %bb.23:
.Ltmp33:
	ldr	r1, .LCPI0_68
	add	r0, sp, #68
	mov	r2, #4
.LPC0_13:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp34:
@ %bb.24:
	add	r5, sp, #68
	mov	r0, r5
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	ldr	r1, [sp, #372]
	cmp	r1, #0
	beq	.LBB0_26
@ %bb.25:
	add	r0, r4, #4
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_26:
	mov	r0, #0
	ldr	r1, [sp, #368]
	str	r0, [sp, #372]
	ldr	r2, .LCPI0_69
	sub	r0, r1, #12
.LPC0_14:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB0_150
.LBB0_27:
	ldr	r1, [sp, #60]
	cmp	r1, #0
	beq	.LBB0_29
@ %bb.28:
	add	r0, r7, #4
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_29:
	mov	r0, #0
	ldr	r1, [sp, #56]
	str	r0, [sp, #60]
	ldr	r2, .LCPI0_70
	sub	r0, r1, #12
.LPC0_16:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB0_152
.LBB0_30:
	ldr	r1, [sp, #356]
	cmp	r1, #0
	beq	.LBB0_32
@ %bb.31:
	add	r0, r6, #4
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_32:
	mov	r0, #0
	ldr	r1, [sp, #352]
	str	r0, [sp, #356]
	ldr	r2, .LCPI0_71
	sub	r0, r1, #12
.LPC0_18:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB0_154
.LBB0_33:
	ldr	r1, [sp, #348]
	cmp	r1, #0
	beq	.LBB0_35
@ %bb.34:
	add	r0, r8, #4
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_35:
	mov	r4, #0
	ldr	r1, [sp, #344]
	str	r4, [sp, #348]
	ldr	r2, .LCPI0_20
	sub	r0, r1, #12
.LPC0_20:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB0_156
.LBB0_36:
	add	r5, r5, #4
	str	r4, [sp, #88]
	str	r5, [sp, #84]
	str	r5, [sp, #80]
	str	r4, [sp, #76]
	str	r4, [sp, #72]
.Ltmp36:
	add	r0, sp, #352
	add	r1, sp, #360
	mov	r2, #0
	mov	r3, #0
	bl	_ZNSt10filesystem28recursive_directory_iteratorC2ERKNS_4pathENS_17directory_optionsEPSt10error_code
.Ltmp37:
@ %bb.37:
	ldr	r2, [sp, #356]
	mov	r0, #0
	ldr	r1, [sp, #352]
	cmp	r2, #0
	str	r1, [sp, #48]
	str	r2, [sp, #52]
	beq	.LBB0_40
@ %bb.38:
	ldr	r7, .LCPI0_22
	add	r3, r2, #4
.LPC0_22:
	ldr	r7, [pc, r7]
	ldrb	r7, [r7]
	cmp	r7, #0
	beq	.LBB0_41
@ %bb.39:
	ldr	r7, [r3]
	add	r7, r7, #1
	str	r7, [r3]
	b	.LBB0_44
.LBB0_40:
	mov	r2, #0
	b	.LBB0_44
.LBB0_41:
	dmb	ish
.LBB0_42:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r3]
	add	r1, r1, #1
	strex	r2, r1, [r3]
	cmp	r2, #0
	bne	.LBB0_42
@ %bb.43:
	dmb	ish
	ldr	r1, [sp, #48]
	ldr	r2, [sp, #52]
.LBB0_44:
	str	r0, [sp, #52]
	str	r0, [sp, #48]
	add	r0, sp, #48
	str	r1, [sp, #344]
	str	r2, [sp, #348]
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	ldr	r0, [sp, #356]
	ldr	r1, [sp, #352]
	cmp	r0, #0
	str	r1, [sp, #40]
	str	r0, [sp, #44]
	beq	.LBB0_50
@ %bb.45:
	ldr	r1, .LCPI0_23
	add	r0, r0, #4
.LPC0_23:
	ldr	r1, [pc, r1]
	ldrb	r1, [r1]
	cmp	r1, #0
	beq	.LBB0_47
@ %bb.46:
	ldr	r1, [r0]
	add	r1, r1, #1
	str	r1, [r0]
	b	.LBB0_50
.LBB0_47:
	dmb	ish
.LBB0_48:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	add	r1, r1, #1
	strex	r2, r1, [r0]
	cmp	r2, #0
	bne	.LBB0_48
@ %bb.49:
	dmb	ish
.LBB0_50:
	mov	r0, #0
	str	r5, [sp, #4]                    @ 4-byte Spill
	str	r0, [sp, #60]
	mov	r8, #0
	str	r0, [sp, #56]
	add	r0, sp, #40
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	add	r11, sp, #344
	add	r9, sp, #68
	add	r10, sp, #32
.LBB0_51:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_69 Depth 2
	ldr	r0, [sp, #60]
	ldr	r1, [sp, #348]
	cmp	r1, r0
	beq	.LBB0_73
@ %bb.52:                               @   in Loop: Header=BB0_51 Depth=1
	mov	r0, r11
	bl	_ZNKSt10filesystem28recursive_directory_iteratordeEv
	ldr	r6, [r0]
	ldr	r5, [r6, #-12]
	cmp	r5, #0
	beq	.LBB0_59
@ %bb.53:                               @   in Loop: Header=BB0_51 Depth=1
	cmn	r5, #-1073741821
	bhs	.LBB0_278
@ %bb.54:                               @   in Loop: Header=BB0_51 Depth=1
	movw	r0, #4068
	cmp	r5, r0
	mov	r7, r5
	blo	.LBB0_56
@ %bb.55:                               @   in Loop: Header=BB0_51 Depth=1
	add	r0, r5, #29
	bfc	r0, #12, #20
	sub	r0, r5, r0
	add	r7, r0, #4096
	cmn	r7, #-1073741820
	mvnhs	r7, #-1073741821
.LBB0_56:                               @   in Loop: Header=BB0_51 Depth=1
.Ltmp39:
	add	r0, r7, #13
	bl	_Znwj
.Ltmp40:
@ %bb.57:                               @   in Loop: Header=BB0_51 Depth=1
	mov	r4, r0
	cmp	r5, #1
	str	r7, [r4, #4]
	add	r7, r0, #12
	str	r8, [r4, #8]
	bne	.LBB0_60
@ %bb.58:                               @   in Loop: Header=BB0_51 Depth=1
	ldrb	r0, [r6]
	strb	r0, [r7]
	b	.LBB0_61
.LBB0_59:                               @   in Loop: Header=BB0_51 Depth=1
	ldr	r0, .LCPI0_25
.LPC0_25:
	ldr	r0, [pc, r0]
	add	r7, r0, #12
	b	.LBB0_62
.LBB0_60:                               @   in Loop: Header=BB0_51 Depth=1
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
.LBB0_61:                               @   in Loop: Header=BB0_51 Depth=1
	ldr	r0, .LCPI0_27
.LPC0_27:
	ldr	r0, [pc, r0]
	cmp	r4, r0
	bne	.LBB0_67
.LBB0_62:                               @   in Loop: Header=BB0_51 Depth=1
	str	r7, [sp, #32]
.Ltmp45:
	add	r0, sp, #368
	mov	r1, r9
	mov	r2, r10
	bl	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_
.Ltmp46:
@ %bb.63:                               @   in Loop: Header=BB0_51 Depth=1
	ldr	r1, [sp, #32]
	ldr	r2, .LCPI0_28
	sub	r0, r1, #12
.LPC0_28:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB0_65
.LBB0_64:                               @   in Loop: Header=BB0_51 Depth=1
.Ltmp48:
	mov	r0, r11
	bl	_ZNSt10filesystem28recursive_directory_iteratorppEv
.Ltmp49:
	b	.LBB0_51
.LBB0_65:                               @   in Loop: Header=BB0_51 Depth=1
	ldr	r2, .LCPI0_29
	sub	r1, r1, #4
.LPC0_29:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_68
@ %bb.66:                               @   in Loop: Header=BB0_51 Depth=1
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_71
.LBB0_67:                               @   in Loop: Header=BB0_51 Depth=1
	mov	r0, #0
	mov	r8, #0
	str	r5, [r4]
	str	r0, [r4, #8]
	strb	r0, [r7, r5]
	b	.LBB0_62
.LBB0_68:                               @   in Loop: Header=BB0_51 Depth=1
	dmb	ish
.LBB0_69:                               @   Parent Loop BB0_51 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_69
@ %bb.70:                               @   in Loop: Header=BB0_51 Depth=1
	dmb	ish
.LBB0_71:                               @   in Loop: Header=BB0_51 Depth=1
	cmp	r2, #0
	bgt	.LBB0_64
@ %bb.72:                               @   in Loop: Header=BB0_51 Depth=1
	bl	_ZdlPv
	b	.LBB0_64
.LBB0_73:
	add	r0, sp, #56
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	add	r0, sp, #344
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	add	r0, sp, #352
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	ldr	r4, [sp, #80]
	ldr	r6, [sp, #4]                    @ 4-byte Reload
	cmp	r4, r6
	beq	.LBB0_80
@ %bb.74:
	ldr	r5, .LCPI0_24
	add	r8, sp, #368
	mov	r7, #32
.LPC0_24:
	ldr	r5, [pc, r5]
	b	.LBB0_77
.LBB0_75:                               @   in Loop: Header=BB0_77 Depth=1
.Ltmp55:
	mov	r1, #32
	bl	_ZNSo3putEc
.Ltmp56:
.LBB0_76:                               @   in Loop: Header=BB0_77 Depth=1
	mov	r0, r4
	bl	_ZSt18_Rb_tree_incrementPKSt18_Rb_tree_node_base
	mov	r4, r0
	cmp	r0, r6
	beq	.LBB0_80
.LBB0_77:                               @ =>This Inner Loop Header: Depth=1
	ldr	r1, [r4, #16]
	ldr	r2, [r1, #-12]
.Ltmp51:
	mov	r0, r5
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp52:
@ %bb.78:                               @   in Loop: Header=BB0_77 Depth=1
	strb	r7, [sp, #368]
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r1, r0, r1
	ldr	r1, [r1, #8]
	cmp	r1, #0
	beq	.LBB0_75
@ %bb.79:                               @   in Loop: Header=BB0_77 Depth=1
.Ltmp53:
	mov	r1, r8
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp54:
	b	.LBB0_76
.LBB0_80:
.Ltmp58:
	ldr	r1, .LCPI0_30
	add	r0, sp, #344
	mov	r2, #2
.LPC0_30:
	add	r1, pc, r1
	bl	_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE
.Ltmp59:
@ %bb.81:
.Ltmp61:
	add	r0, sp, #352
	add	r1, sp, #360
	add	r2, sp, #344
	bl	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp62:
@ %bb.82:
.Ltmp64:
	add	r9, sp, #352
	add	r0, sp, #368
	mov	r1, r9
	bl	_ZNKSt10filesystem4path16lexically_normalEv
.Ltmp65:
@ %bb.83:
.Ltmp67:
	ldr	r0, .LCPI0_31
	add	r10, sp, #368
	mov	r1, r10
.LPC0_31:
	ldr	r0, [pc, r0]
	bl	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
.Ltmp68:
@ %bb.84:
.Ltmp70:
	ldr	r1, .LCPI0_32
	mov	r5, r0
	add	r0, sp, #32
	mov	r2, #2
.LPC0_32:
	add	r1, pc, r1
	bl	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
.Ltmp71:
@ %bb.85:
.Ltmp73:
	add	r11, sp, #32
	add	r0, sp, #56
	add	r1, sp, #360
	mov	r2, r11
	bl	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp74:
@ %bb.86:
.Ltmp76:
	add	r4, sp, #56
	mov	r0, r4
	bl	_ZNSt10filesystem9file_sizeERKNS_4pathE
.Ltmp77:
@ %bb.87:
.Ltmp78:
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	_ZNSo9_M_insertIyEERSoT_
.Ltmp79:
@ %bb.88:
	mov	r7, r0
	mov	r0, #32
	strb	r0, [sp, #24]
	ldr	r0, [r7]
	ldr	r0, [r0, #-12]
	add	r0, r7, r0
	ldr	r0, [r0, #8]
	cmp	r0, #0
	beq	.LBB0_91
@ %bb.89:
.Ltmp80:
	add	r1, sp, #24
	mov	r0, r7
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp81:
@ %bb.90:
	mov	r7, r0
	b	.LBB0_92
.LBB0_91:
.Ltmp82:
	mov	r0, r7
	mov	r1, #32
	bl	_ZNSo3putEc
.Ltmp83:
.LBB0_92:
.Ltmp85:
	ldr	r1, .LCPI0_33
	add	r0, sp, #8
	mov	r2, #2
.LPC0_33:
	add	r1, pc, r1
	bl	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
.Ltmp86:
@ %bb.93:
.Ltmp88:
	add	r5, sp, #8
	add	r0, sp, #16
	add	r1, sp, #360
	mov	r2, r5
	bl	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp89:
@ %bb.94:
.Ltmp91:
	add	r6, sp, #16
	add	r0, sp, #24
	mov	r1, r6
	bl	_ZNKSt10filesystem4path9extensionEv
.Ltmp92:
@ %bb.95:
.Ltmp94:
	add	r8, sp, #24
	mov	r0, r7
	mov	r1, r8
	bl	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
.Ltmp95:
@ %bb.96:
	mov	r1, #10
	strb	r1, [sp, #379]
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r1, r0, r1
	ldr	r1, [r1, #8]
	cmp	r1, #0
	beq	.LBB0_98
@ %bb.97:
.Ltmp96:
	add	lr, sp, #256
	mov	r2, #1
	add	r1, lr, #123
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp97:
	b	.LBB0_99
.LBB0_98:
.Ltmp98:
	mov	r1, #10
	bl	_ZNSo3putEc
.Ltmp99:
.LBB0_99:
	ldr	r1, [sp, #28]
	cmp	r1, #0
	beq	.LBB0_101
@ %bb.100:
	add	r0, r8, #4
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_101:
	mov	r0, #0
	ldr	r1, [sp, #24]
	str	r0, [sp, #28]
	ldr	r2, .LCPI0_34
	sub	r0, r1, #12
.LPC0_34:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB0_158
.LBB0_102:
	ldr	r1, [sp, #20]
	cmp	r1, #0
	beq	.LBB0_104
@ %bb.103:
	add	r0, r6, #4
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_104:
	mov	r0, #0
	ldr	r1, [sp, #16]
	str	r0, [sp, #20]
	ldr	r2, .LCPI0_36
	sub	r0, r1, #12
.LPC0_36:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB0_160
.LBB0_105:
	ldr	r1, [sp, #12]
	cmp	r1, #0
	beq	.LBB0_107
@ %bb.106:
	add	r0, r5, #4
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_107:
	mov	r0, #0
	ldr	r1, [sp, #8]
	str	r0, [sp, #12]
	ldr	r2, .LCPI0_38
	sub	r0, r1, #12
.LPC0_38:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB0_162
.LBB0_108:
	ldr	r1, [sp, #60]
	cmp	r1, #0
	beq	.LBB0_110
@ %bb.109:
	add	r0, r4, #4
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_110:
	mov	r0, #0
	ldr	r1, [sp, #56]
	str	r0, [sp, #60]
	ldr	r2, .LCPI0_40
	sub	r0, r1, #12
.LPC0_40:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB0_164
.LBB0_111:
	ldr	r1, [sp, #36]
	cmp	r1, #0
	beq	.LBB0_113
@ %bb.112:
	add	r0, r11, #4
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_113:
	mov	r0, #0
	ldr	r1, [sp, #32]
	str	r0, [sp, #36]
	ldr	r2, .LCPI0_42
	sub	r0, r1, #12
.LPC0_42:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB0_166
.LBB0_114:
	ldr	r1, [sp, #372]
	cmp	r1, #0
	beq	.LBB0_116
@ %bb.115:
	add	r0, r10, #4
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_116:
	mov	r0, #0
	ldr	r1, [sp, #368]
	str	r0, [sp, #372]
	ldr	r2, .LCPI0_44
	sub	r0, r1, #12
.LPC0_44:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB0_168
.LBB0_117:
	ldr	r1, [sp, #356]
	cmp	r1, #0
	beq	.LBB0_119
@ %bb.118:
	add	r0, r9, #4
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_119:
	mov	r0, #0
	ldr	r1, [sp, #352]
	str	r0, [sp, #356]
	ldr	r2, .LCPI0_46
	sub	r0, r1, #12
.LPC0_46:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB0_170
.LBB0_120:
	ldr	r1, [sp, #348]
	cmp	r1, #0
	beq	.LBB0_122
@ %bb.121:
	add	r0, sp, #344
	add	r0, r0, #4
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_122:
	mov	r0, #0
	ldr	r1, [sp, #344]
	str	r0, [sp, #348]
	ldr	r2, .LCPI0_48
	sub	r0, r1, #12
.LPC0_48:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB0_172
.LBB0_123:
.Ltmp101:
	ldr	r1, .LCPI0_50
	add	r0, sp, #352
	mov	r2, #2
.LPC0_50:
	add	r1, pc, r1
	bl	_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE
.Ltmp102:
@ %bb.124:
.Ltmp104:
	add	r4, sp, #352
	add	r0, sp, #368
	add	r1, sp, #360
	mov	r2, r4
	bl	_ZNSt10filesystemdvERKNS_4pathES2_
.Ltmp105:
@ %bb.125:
.Ltmp107:
	add	r5, sp, #368
	mov	r0, r5
	bl	_ZNSt10filesystem9file_sizeERKNS_4pathE
.Ltmp108:
@ %bb.126:
	ldr	r1, [sp, #372]
	cmp	r1, #0
	beq	.LBB0_128
@ %bb.127:
	add	r0, r5, #4
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_128:
	mov	r0, #0
	ldr	r1, [sp, #368]
	str	r0, [sp, #372]
	ldr	r2, .LCPI0_51
	sub	r0, r1, #12
.LPC0_51:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB0_174
.LBB0_129:
	ldr	r1, [sp, #356]
	cmp	r1, #0
	beq	.LBB0_131
@ %bb.130:
	add	r0, r4, #4
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_131:
	mov	r0, #0
	ldr	r1, [sp, #352]
	str	r0, [sp, #356]
	ldr	r2, .LCPI0_53
	sub	r0, r1, #12
.LPC0_53:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB0_176
.LBB0_132:
.Ltmp123:
	add	r4, sp, #360
	mov	r0, r4
	bl	_ZNSt10filesystem10remove_allERKNS_4pathE
.Ltmp124:
@ %bb.133:
.Ltmp125:
	mov	r2, r0
	ldr	r0, .LCPI0_56
	mov	r3, r1
.LPC0_56:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertIyEERSoT_
.Ltmp126:
@ %bb.134:
	mov	r1, #10
	strb	r1, [sp, #368]
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r1, r0, r1
	ldr	r1, [r1, #8]
	cmp	r1, #0
	beq	.LBB0_136
@ %bb.135:
.Ltmp127:
	add	r1, sp, #368
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp128:
	b	.LBB0_137
.LBB0_136:
.Ltmp129:
	mov	r1, #10
	bl	_ZNSo3putEc
.Ltmp130:
.LBB0_137:
	ldr	r1, [sp, #76]
.Ltmp132:
	add	r0, sp, #68
	bl	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE
.Ltmp133:
@ %bb.138:
	ldr	r1, [sp, #364]
	cmp	r1, #0
	beq	.LBB0_140
@ %bb.139:
	add	r0, r4, #4
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB0_140:
	mov	r0, #0
	ldr	r1, [sp, #360]
	str	r0, [sp, #364]
	ldr	r2, .LCPI0_57
	sub	r0, r1, #12
.LPC0_57:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB0_178
.LBB0_141:
	mov	r0, #0
	add	sp, sp, #380
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB0_142:
	ldr	r2, .LCPI0_4
	sub	r1, r1, #4
.LPC0_4:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_180
@ %bb.143:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_183
.LBB0_144:
	ldr	r2, .LCPI0_6
	sub	r1, r1, #4
.LPC0_6:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_185
@ %bb.145:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_188
.LBB0_146:
	ldr	r2, .LCPI0_8
	sub	r1, r1, #4
.LPC0_8:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_190
@ %bb.147:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_193
.LBB0_148:
	ldr	r2, .LCPI0_10
	sub	r1, r1, #4
.LPC0_10:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_195
@ %bb.149:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_198
.LBB0_150:
	ldr	r2, .LCPI0_15
	sub	r1, r1, #4
.LPC0_15:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_200
@ %bb.151:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_203
.LBB0_152:
	ldr	r2, .LCPI0_17
	sub	r1, r1, #4
.LPC0_17:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_205
@ %bb.153:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_208
.LBB0_154:
	ldr	r2, .LCPI0_19
	sub	r1, r1, #4
.LPC0_19:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_210
@ %bb.155:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_213
.LBB0_156:
	ldr	r2, .LCPI0_21
	sub	r1, r1, #4
.LPC0_21:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_215
@ %bb.157:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_218
.LBB0_158:
	ldr	r2, .LCPI0_35
	sub	r1, r1, #4
.LPC0_35:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_220
@ %bb.159:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_223
.LBB0_160:
	ldr	r2, .LCPI0_37
	sub	r1, r1, #4
.LPC0_37:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_225
@ %bb.161:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_228
.LBB0_162:
	ldr	r2, .LCPI0_39
	sub	r1, r1, #4
.LPC0_39:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_230
@ %bb.163:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_233
.LBB0_164:
	ldr	r2, .LCPI0_41
	sub	r1, r1, #4
.LPC0_41:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_235
@ %bb.165:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_238
.LBB0_166:
	ldr	r2, .LCPI0_43
	sub	r1, r1, #4
.LPC0_43:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_240
@ %bb.167:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_243
.LBB0_168:
	ldr	r2, .LCPI0_45
	sub	r1, r1, #4
.LPC0_45:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_245
@ %bb.169:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_248
.LBB0_170:
	ldr	r2, .LCPI0_47
	sub	r1, r1, #4
.LPC0_47:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_250
@ %bb.171:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_253
.LBB0_172:
	ldr	r2, .LCPI0_49
	sub	r1, r1, #4
.LPC0_49:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_255
@ %bb.173:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_258
.LBB0_174:
	ldr	r2, .LCPI0_52
	sub	r1, r1, #4
.LPC0_52:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_260
@ %bb.175:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_263
.LBB0_176:
	ldr	r2, .LCPI0_54
	sub	r1, r1, #4
.LPC0_54:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_266
@ %bb.177:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_269
.LBB0_178:
	ldr	r2, .LCPI0_58
	sub	r1, r1, #4
.LPC0_58:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_273
@ %bb.179:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_276
.LBB0_180:
	dmb	ish
.LBB0_181:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_181
@ %bb.182:
	dmb	ish
.LBB0_183:
	cmp	r2, #0
	bgt	.LBB0_9
@ %bb.184:
	bl	_ZdlPv
	b	.LBB0_9
.LBB0_185:
	dmb	ish
.LBB0_186:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_186
@ %bb.187:
	dmb	ish
.LBB0_188:
	cmp	r2, #0
	bgt	.LBB0_12
@ %bb.189:
	bl	_ZdlPv
	b	.LBB0_12
.LBB0_190:
	dmb	ish
.LBB0_191:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_191
@ %bb.192:
	dmb	ish
.LBB0_193:
	cmp	r2, #0
	bgt	.LBB0_15
@ %bb.194:
	bl	_ZdlPv
	b	.LBB0_15
.LBB0_195:
	dmb	ish
.LBB0_196:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_196
@ %bb.197:
	dmb	ish
.LBB0_198:
	cmp	r2, #0
	bgt	.LBB0_18
@ %bb.199:
	bl	_ZdlPv
	b	.LBB0_18
.LBB0_200:
	dmb	ish
.LBB0_201:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r4, r3, [r1]
	cmp	r4, #0
	bne	.LBB0_201
@ %bb.202:
	dmb	ish
.LBB0_203:
	cmp	r2, #0
	bgt	.LBB0_27
@ %bb.204:
	bl	_ZdlPv
	b	.LBB0_27
.LBB0_205:
	dmb	ish
.LBB0_206:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_206
@ %bb.207:
	dmb	ish
.LBB0_208:
	cmp	r2, #0
	bgt	.LBB0_30
@ %bb.209:
	bl	_ZdlPv
	b	.LBB0_30
.LBB0_210:
	dmb	ish
.LBB0_211:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_211
@ %bb.212:
	dmb	ish
.LBB0_213:
	cmp	r2, #0
	bgt	.LBB0_33
@ %bb.214:
	bl	_ZdlPv
	b	.LBB0_33
.LBB0_215:
	dmb	ish
.LBB0_216:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_216
@ %bb.217:
	dmb	ish
.LBB0_218:
	cmp	r2, #0
	bgt	.LBB0_36
@ %bb.219:
	bl	_ZdlPv
	b	.LBB0_36
.LBB0_220:
	dmb	ish
.LBB0_221:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_221
@ %bb.222:
	dmb	ish
.LBB0_223:
	cmp	r2, #0
	bgt	.LBB0_102
@ %bb.224:
	bl	_ZdlPv
	b	.LBB0_102
.LBB0_225:
	dmb	ish
.LBB0_226:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_226
@ %bb.227:
	dmb	ish
.LBB0_228:
	cmp	r2, #0
	bgt	.LBB0_105
@ %bb.229:
	bl	_ZdlPv
	b	.LBB0_105
.LBB0_230:
	dmb	ish
.LBB0_231:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_231
@ %bb.232:
	dmb	ish
.LBB0_233:
	cmp	r2, #0
	bgt	.LBB0_108
@ %bb.234:
	bl	_ZdlPv
	b	.LBB0_108
.LBB0_235:
	dmb	ish
.LBB0_236:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_236
@ %bb.237:
	dmb	ish
.LBB0_238:
	cmp	r2, #0
	bgt	.LBB0_111
@ %bb.239:
	bl	_ZdlPv
	b	.LBB0_111
.LBB0_240:
	dmb	ish
.LBB0_241:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_241
@ %bb.242:
	dmb	ish
.LBB0_243:
	cmp	r2, #0
	bgt	.LBB0_114
@ %bb.244:
	bl	_ZdlPv
	b	.LBB0_114
.LBB0_245:
	dmb	ish
.LBB0_246:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_246
@ %bb.247:
	dmb	ish
.LBB0_248:
	cmp	r2, #0
	bgt	.LBB0_117
@ %bb.249:
	bl	_ZdlPv
	b	.LBB0_117
.LBB0_250:
	dmb	ish
.LBB0_251:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_251
@ %bb.252:
	dmb	ish
.LBB0_253:
	cmp	r2, #0
	bgt	.LBB0_120
@ %bb.254:
	bl	_ZdlPv
	b	.LBB0_120
.LBB0_255:
	dmb	ish
.LBB0_256:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_256
@ %bb.257:
	dmb	ish
.LBB0_258:
	cmp	r2, #0
	bgt	.LBB0_123
@ %bb.259:
	bl	_ZdlPv
	b	.LBB0_123
.LBB0_260:
	dmb	ish
.LBB0_261:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_261
@ %bb.262:
	dmb	ish
.LBB0_263:
	cmp	r2, #0
	bgt	.LBB0_129
@ %bb.264:
	bl	_ZdlPv
	b	.LBB0_129
	.p2align	2
@ %bb.265:
.LCPI0_59:
	.long	.L.str-(.LPC0_0+8)
	.p2align	2
.LBB0_266:
	dmb	ish
.LBB0_267:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_267
@ %bb.268:
	dmb	ish
.LBB0_269:
	cmp	r2, #0
	bgt	.LBB0_132
@ %bb.270:
	bl	_ZdlPv
	b	.LBB0_132
	.p2align	2
@ %bb.271:
.LCPI0_60:
	.long	.L.str.1-(.LPC0_1+8)
	.p2align	2
@ %bb.272:
.LCPI0_61:
	.long	.L.str.2-(.LPC0_2+8)
	.p2align	2
.LBB0_273:
	dmb	ish
.LBB0_274:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_274
@ %bb.275:
	dmb	ish
.LBB0_276:
	cmp	r2, #0
	bgt	.LBB0_141
@ %bb.277:
	bl	_ZdlPv
	b	.LBB0_141
.LBB0_278:
.Ltmp42:
	ldr	r0, .LCPI0_26
.LPC0_26:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp43:
@ %bb.279:
.LBB0_280:
.Ltmp134:
	bl	__clang_call_terminate
.LBB0_281:
.Ltmp109:
	mov	r4, r0
	add	r0, sp, #368
	mov	r5, r1
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_283
.LBB0_282:
.Ltmp106:
	mov	r5, r1
	mov	r4, r0
.LBB0_283:
	add	r0, sp, #352
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_287
	.p2align	2
@ %bb.284:
.LCPI0_62:
.Ltmp216:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_3+8)-.Ltmp216)
	.p2align	2
@ %bb.285:
.LCPI0_63:
.Ltmp217:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_5+8)-.Ltmp217)
	.p2align	2
.LBB0_286:
.Ltmp103:
	mov	r5, r1
	mov	r4, r0
.LBB0_287:
	cmp	r5, #1
	bne	.LBB0_347
@ %bb.288:
	mov	r0, r4
	bl	__cxa_begin_catch
	mov	r4, r0
	ldr	r0, [r0]
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	mov	r1, r0
.Ltmp110:
	ldr	r0, .LCPI0_55
.LPC0_55:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp111:
@ %bb.289:
	mov	r5, r0
	mov	r0, r4
	bl	_ZNKSt10filesystem16filesystem_error5path1Ev
	mov	r1, r0
.Ltmp112:
	mov	r0, r5
	bl	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
.Ltmp113:
@ %bb.290:
.Ltmp114:
	mov	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp115:
@ %bb.291:
.Ltmp120:
	bl	__cxa_end_catch
.Ltmp121:
	b	.LBB0_132
.LBB0_292:
.Ltmp122:
	b	.LBB0_347
.LBB0_293:
.Ltmp116:
.Ltmp117:
	bl	__cxa_end_catch
.Ltmp118:
	b	.LBB0_347
.LBB0_294:
.Ltmp119:
	bl	__clang_call_terminate
.LBB0_295:
.Ltmp93:
	b	.LBB0_330
	.p2align	2
@ %bb.296:
.LCPI0_64:
.Ltmp218:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_7+8)-.Ltmp218)
	.p2align	2
.LBB0_297:
.Ltmp90:
	b	.LBB0_331
.LBB0_298:
.Ltmp87:
	b	.LBB0_335
.LBB0_299:
.Ltmp75:
	b	.LBB0_336
.LBB0_300:
.Ltmp72:
	b	.LBB0_337
.LBB0_301:
.Ltmp69:
	b	.LBB0_337
.LBB0_302:
.Ltmp66:
	b	.LBB0_338
.LBB0_303:
.Ltmp63:
	b	.LBB0_339
.LBB0_304:
.Ltmp60:
	b	.LBB0_347
.LBB0_305:
.Ltmp38:
	b	.LBB0_347
.LBB0_306:
.Ltmp35:
	add	r0, sp, #68
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	b	.LBB0_309
	.p2align	2
@ %bb.307:
.LCPI0_65:
.Ltmp219:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_9+8)-.Ltmp219)
	.p2align	2
.LBB0_308:
.Ltmp32:
.LBB0_309:
	add	r0, sp, #368
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_312
	.p2align	2
@ %bb.310:
.LCPI0_66:
	.long	.L.str.1-(.LPC0_11+8)
	.p2align	2
.LBB0_311:
.Ltmp29:
.LBB0_312:
	add	r0, sp, #56
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_314
.LBB0_313:
.Ltmp26:
.LBB0_314:
	add	r0, sp, #352
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_316
.LBB0_315:
.Ltmp23:
.LBB0_316:
	add	r0, sp, #344
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_348
.LBB0_317:
.Ltmp20:
	b	.LBB0_348
	.p2align	2
@ %bb.318:
.LCPI0_67:
	.long	.L.str.3-(.LPC0_12+8)
	.p2align	2
.LBB0_319:
.Ltmp17:
	add	r0, sp, #68
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_321
.LBB0_320:
.Ltmp14:
.LBB0_321:
	add	r0, sp, #344
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_323
.LBB0_322:
.Ltmp11:
.LBB0_323:
	add	r0, sp, #368
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_325
.LBB0_324:
.Ltmp8:
.LBB0_325:
	add	r0, sp, #352
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_348
.LBB0_326:
.Ltmp5:
	b	.LBB0_348
.LBB0_327:
.Ltmp2:
	b	.LBB0_348
	.p2align	2
@ %bb.328:
.LCPI0_68:
	.long	.L.str.4-(.LPC0_13+8)
	.p2align	2
.LBB0_329:
.Ltmp100:
	add	r0, sp, #24
	bl	_ZNSt10filesystem4pathD2Ev
.LBB0_330:
	add	r0, sp, #16
	bl	_ZNSt10filesystem4pathD2Ev
.LBB0_331:
	add	r0, sp, #8
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_335
.LBB0_332:
.Ltmp131:
	b	.LBB0_347
	.p2align	2
@ %bb.333:
.LCPI0_69:
.Ltmp220:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_14+8)-.Ltmp220)
	.p2align	2
.LBB0_334:
.Ltmp84:
.LBB0_335:
	add	r0, sp, #56
	bl	_ZNSt10filesystem4pathD2Ev
.LBB0_336:
	add	r0, sp, #32
	bl	_ZNSt10filesystem4pathD2Ev
.LBB0_337:
	add	r0, sp, #368
	bl	_ZNSt10filesystem4pathD2Ev
.LBB0_338:
	add	r0, sp, #352
	bl	_ZNSt10filesystem4pathD2Ev
.LBB0_339:
	add	r0, sp, #344
	bl	_ZNSt10filesystem4pathD2Ev
	b	.LBB0_347
.LBB0_340:
.Ltmp41:
	b	.LBB0_345
.LBB0_341:
.Ltmp44:
	b	.LBB0_345
.LBB0_342:
.Ltmp47:
	add	r0, sp, #32
	bl	_ZNSsD2Ev
	b	.LBB0_345
	.p2align	2
@ %bb.343:
.LCPI0_70:
.Ltmp221:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_16+8)-.Ltmp221)
	.p2align	2
.LBB0_344:
.Ltmp50:
.LBB0_345:
	add	r0, sp, #56
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	add	r0, sp, #344
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	add	r0, sp, #352
	bl	_ZNSt10filesystem28recursive_directory_iteratorD1Ev
	b	.LBB0_347
.LBB0_346:
.Ltmp57:
.LBB0_347:
	add	r0, sp, #68
	bl	_ZNSt3setISsSt4lessISsESaISsEED2Ev
.LBB0_348:
	add	r0, sp, #360
	bl	_ZNSt10filesystem4pathD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.349:
.LCPI0_71:
.Ltmp222:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_18+8)-.Ltmp222)
	.p2align	2
@ %bb.350:
.LCPI0_4:
.Ltmp223:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_4+8)-.Ltmp223)
.LCPI0_6:
.Ltmp224:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_6+8)-.Ltmp224)
.LCPI0_8:
.Ltmp225:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_8+8)-.Ltmp225)
.LCPI0_10:
.Ltmp226:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_10+8)-.Ltmp226)
.LCPI0_15:
.Ltmp227:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_15+8)-.Ltmp227)
.LCPI0_17:
.Ltmp228:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_17+8)-.Ltmp228)
.LCPI0_19:
.Ltmp229:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_19+8)-.Ltmp229)
.LCPI0_20:
.Ltmp230:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_20+8)-.Ltmp230)
.LCPI0_21:
.Ltmp231:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_21+8)-.Ltmp231)
.LCPI0_22:
.Ltmp232:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_22+8)-.Ltmp232)
.LCPI0_23:
.Ltmp233:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_23+8)-.Ltmp233)
.LCPI0_24:
.Ltmp234:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_24+8)-.Ltmp234)
.LCPI0_25:
.Ltmp235:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_25+8)-.Ltmp235)
.LCPI0_26:
	.long	.L.str.8-(.LPC0_26+8)
.LCPI0_27:
.Ltmp236:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_27+8)-.Ltmp236)
.LCPI0_28:
.Ltmp237:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_28+8)-.Ltmp237)
.LCPI0_29:
.Ltmp238:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_29+8)-.Ltmp238)
.LCPI0_30:
	.long	.L.str.5-(.LPC0_30+8)
.LCPI0_31:
.Ltmp239:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_31+8)-.Ltmp239)
.LCPI0_32:
	.long	.L.str.6-(.LPC0_32+8)
.LCPI0_33:
	.long	.L.str.6-(.LPC0_33+8)
.LCPI0_34:
.Ltmp240:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_34+8)-.Ltmp240)
.LCPI0_35:
.Ltmp241:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_35+8)-.Ltmp241)
.LCPI0_36:
.Ltmp242:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_36+8)-.Ltmp242)
.LCPI0_37:
.Ltmp243:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_37+8)-.Ltmp243)
.LCPI0_38:
.Ltmp244:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_38+8)-.Ltmp244)
.LCPI0_39:
.Ltmp245:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_39+8)-.Ltmp245)
.LCPI0_40:
.Ltmp246:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_40+8)-.Ltmp246)
.LCPI0_41:
.Ltmp247:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_41+8)-.Ltmp247)
.LCPI0_42:
.Ltmp248:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_42+8)-.Ltmp248)
.LCPI0_43:
.Ltmp249:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_43+8)-.Ltmp249)
.LCPI0_44:
.Ltmp250:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_44+8)-.Ltmp250)
.LCPI0_45:
.Ltmp251:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_45+8)-.Ltmp251)
.LCPI0_46:
.Ltmp252:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_46+8)-.Ltmp252)
.LCPI0_47:
.Ltmp253:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_47+8)-.Ltmp253)
.LCPI0_48:
.Ltmp254:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_48+8)-.Ltmp254)
.LCPI0_49:
.Ltmp255:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_49+8)-.Ltmp255)
.LCPI0_50:
	.long	.L.str.7-(.LPC0_50+8)
.LCPI0_51:
.Ltmp256:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_51+8)-.Ltmp256)
.LCPI0_52:
.Ltmp257:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_52+8)-.Ltmp257)
.LCPI0_53:
.Ltmp258:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_53+8)-.Ltmp258)
.LCPI0_54:
.Ltmp259:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_54+8)-.Ltmp259)
.LCPI0_55:
.Ltmp260:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_55+8)-.Ltmp260)
.LCPI0_56:
.Ltmp261:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_56+8)-.Ltmp261)
.LCPI0_57:
.Ltmp262:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_57+8)-.Ltmp262)
.LCPI0_58:
.Ltmp263:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_58+8)-.Ltmp263)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table0:
.Lexception0:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.uleb128 .Lfunc_begin0-.Lfunc_begin0    @ >> Call Site 1 <<
	.uleb128 .Ltmp0-.Lfunc_begin0           @   Call between .Lfunc_begin0 and .Ltmp0
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp0-.Lfunc_begin0           @ >> Call Site 2 <<
	.uleb128 .Ltmp1-.Ltmp0                  @   Call between .Ltmp0 and .Ltmp1
	.uleb128 .Ltmp2-.Lfunc_begin0           @     jumps to .Ltmp2
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp3-.Lfunc_begin0           @ >> Call Site 3 <<
	.uleb128 .Ltmp4-.Ltmp3                  @   Call between .Ltmp3 and .Ltmp4
	.uleb128 .Ltmp5-.Lfunc_begin0           @     jumps to .Ltmp5
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp6-.Lfunc_begin0           @ >> Call Site 4 <<
	.uleb128 .Ltmp7-.Ltmp6                  @   Call between .Ltmp6 and .Ltmp7
	.uleb128 .Ltmp8-.Lfunc_begin0           @     jumps to .Ltmp8
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin0           @ >> Call Site 5 <<
	.uleb128 .Ltmp10-.Ltmp9                 @   Call between .Ltmp9 and .Ltmp10
	.uleb128 .Ltmp11-.Lfunc_begin0          @     jumps to .Ltmp11
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp12-.Lfunc_begin0          @ >> Call Site 6 <<
	.uleb128 .Ltmp13-.Ltmp12                @   Call between .Ltmp12 and .Ltmp13
	.uleb128 .Ltmp14-.Lfunc_begin0          @     jumps to .Ltmp14
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp15-.Lfunc_begin0          @ >> Call Site 7 <<
	.uleb128 .Ltmp16-.Ltmp15                @   Call between .Ltmp15 and .Ltmp16
	.uleb128 .Ltmp17-.Lfunc_begin0          @     jumps to .Ltmp17
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp18-.Lfunc_begin0          @ >> Call Site 8 <<
	.uleb128 .Ltmp19-.Ltmp18                @   Call between .Ltmp18 and .Ltmp19
	.uleb128 .Ltmp20-.Lfunc_begin0          @     jumps to .Ltmp20
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp21-.Lfunc_begin0          @ >> Call Site 9 <<
	.uleb128 .Ltmp22-.Ltmp21                @   Call between .Ltmp21 and .Ltmp22
	.uleb128 .Ltmp23-.Lfunc_begin0          @     jumps to .Ltmp23
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp24-.Lfunc_begin0          @ >> Call Site 10 <<
	.uleb128 .Ltmp25-.Ltmp24                @   Call between .Ltmp24 and .Ltmp25
	.uleb128 .Ltmp26-.Lfunc_begin0          @     jumps to .Ltmp26
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp27-.Lfunc_begin0          @ >> Call Site 11 <<
	.uleb128 .Ltmp28-.Ltmp27                @   Call between .Ltmp27 and .Ltmp28
	.uleb128 .Ltmp29-.Lfunc_begin0          @     jumps to .Ltmp29
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp30-.Lfunc_begin0          @ >> Call Site 12 <<
	.uleb128 .Ltmp31-.Ltmp30                @   Call between .Ltmp30 and .Ltmp31
	.uleb128 .Ltmp32-.Lfunc_begin0          @     jumps to .Ltmp32
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp33-.Lfunc_begin0          @ >> Call Site 13 <<
	.uleb128 .Ltmp34-.Ltmp33                @   Call between .Ltmp33 and .Ltmp34
	.uleb128 .Ltmp35-.Lfunc_begin0          @     jumps to .Ltmp35
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp36-.Lfunc_begin0          @ >> Call Site 14 <<
	.uleb128 .Ltmp37-.Ltmp36                @   Call between .Ltmp36 and .Ltmp37
	.uleb128 .Ltmp38-.Lfunc_begin0          @     jumps to .Ltmp38
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp39-.Lfunc_begin0          @ >> Call Site 15 <<
	.uleb128 .Ltmp40-.Ltmp39                @   Call between .Ltmp39 and .Ltmp40
	.uleb128 .Ltmp41-.Lfunc_begin0          @     jumps to .Ltmp41
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp40-.Lfunc_begin0          @ >> Call Site 16 <<
	.uleb128 .Ltmp45-.Ltmp40                @   Call between .Ltmp40 and .Ltmp45
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp45-.Lfunc_begin0          @ >> Call Site 17 <<
	.uleb128 .Ltmp46-.Ltmp45                @   Call between .Ltmp45 and .Ltmp46
	.uleb128 .Ltmp47-.Lfunc_begin0          @     jumps to .Ltmp47
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp48-.Lfunc_begin0          @ >> Call Site 18 <<
	.uleb128 .Ltmp49-.Ltmp48                @   Call between .Ltmp48 and .Ltmp49
	.uleb128 .Ltmp50-.Lfunc_begin0          @     jumps to .Ltmp50
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp55-.Lfunc_begin0          @ >> Call Site 19 <<
	.uleb128 .Ltmp54-.Ltmp55                @   Call between .Ltmp55 and .Ltmp54
	.uleb128 .Ltmp57-.Lfunc_begin0          @     jumps to .Ltmp57
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp58-.Lfunc_begin0          @ >> Call Site 20 <<
	.uleb128 .Ltmp59-.Ltmp58                @   Call between .Ltmp58 and .Ltmp59
	.uleb128 .Ltmp60-.Lfunc_begin0          @     jumps to .Ltmp60
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp61-.Lfunc_begin0          @ >> Call Site 21 <<
	.uleb128 .Ltmp62-.Ltmp61                @   Call between .Ltmp61 and .Ltmp62
	.uleb128 .Ltmp63-.Lfunc_begin0          @     jumps to .Ltmp63
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp64-.Lfunc_begin0          @ >> Call Site 22 <<
	.uleb128 .Ltmp65-.Ltmp64                @   Call between .Ltmp64 and .Ltmp65
	.uleb128 .Ltmp66-.Lfunc_begin0          @     jumps to .Ltmp66
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp67-.Lfunc_begin0          @ >> Call Site 23 <<
	.uleb128 .Ltmp68-.Ltmp67                @   Call between .Ltmp67 and .Ltmp68
	.uleb128 .Ltmp69-.Lfunc_begin0          @     jumps to .Ltmp69
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp70-.Lfunc_begin0          @ >> Call Site 24 <<
	.uleb128 .Ltmp71-.Ltmp70                @   Call between .Ltmp70 and .Ltmp71
	.uleb128 .Ltmp72-.Lfunc_begin0          @     jumps to .Ltmp72
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp73-.Lfunc_begin0          @ >> Call Site 25 <<
	.uleb128 .Ltmp74-.Ltmp73                @   Call between .Ltmp73 and .Ltmp74
	.uleb128 .Ltmp75-.Lfunc_begin0          @     jumps to .Ltmp75
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp76-.Lfunc_begin0          @ >> Call Site 26 <<
	.uleb128 .Ltmp83-.Ltmp76                @   Call between .Ltmp76 and .Ltmp83
	.uleb128 .Ltmp84-.Lfunc_begin0          @     jumps to .Ltmp84
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp85-.Lfunc_begin0          @ >> Call Site 27 <<
	.uleb128 .Ltmp86-.Ltmp85                @   Call between .Ltmp85 and .Ltmp86
	.uleb128 .Ltmp87-.Lfunc_begin0          @     jumps to .Ltmp87
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp88-.Lfunc_begin0          @ >> Call Site 28 <<
	.uleb128 .Ltmp89-.Ltmp88                @   Call between .Ltmp88 and .Ltmp89
	.uleb128 .Ltmp90-.Lfunc_begin0          @     jumps to .Ltmp90
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp91-.Lfunc_begin0          @ >> Call Site 29 <<
	.uleb128 .Ltmp92-.Ltmp91                @   Call between .Ltmp91 and .Ltmp92
	.uleb128 .Ltmp93-.Lfunc_begin0          @     jumps to .Ltmp93
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp94-.Lfunc_begin0          @ >> Call Site 30 <<
	.uleb128 .Ltmp99-.Ltmp94                @   Call between .Ltmp94 and .Ltmp99
	.uleb128 .Ltmp100-.Lfunc_begin0         @     jumps to .Ltmp100
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp101-.Lfunc_begin0         @ >> Call Site 31 <<
	.uleb128 .Ltmp102-.Ltmp101              @   Call between .Ltmp101 and .Ltmp102
	.uleb128 .Ltmp103-.Lfunc_begin0         @     jumps to .Ltmp103
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp104-.Lfunc_begin0         @ >> Call Site 32 <<
	.uleb128 .Ltmp105-.Ltmp104              @   Call between .Ltmp104 and .Ltmp105
	.uleb128 .Ltmp106-.Lfunc_begin0         @     jumps to .Ltmp106
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp107-.Lfunc_begin0         @ >> Call Site 33 <<
	.uleb128 .Ltmp108-.Ltmp107              @   Call between .Ltmp107 and .Ltmp108
	.uleb128 .Ltmp109-.Lfunc_begin0         @     jumps to .Ltmp109
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp123-.Lfunc_begin0         @ >> Call Site 34 <<
	.uleb128 .Ltmp130-.Ltmp123              @   Call between .Ltmp123 and .Ltmp130
	.uleb128 .Ltmp131-.Lfunc_begin0         @     jumps to .Ltmp131
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp132-.Lfunc_begin0         @ >> Call Site 35 <<
	.uleb128 .Ltmp133-.Ltmp132              @   Call between .Ltmp132 and .Ltmp133
	.uleb128 .Ltmp134-.Lfunc_begin0         @     jumps to .Ltmp134
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp42-.Lfunc_begin0          @ >> Call Site 36 <<
	.uleb128 .Ltmp43-.Ltmp42                @   Call between .Ltmp42 and .Ltmp43
	.uleb128 .Ltmp44-.Lfunc_begin0          @     jumps to .Ltmp44
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp43-.Lfunc_begin0          @ >> Call Site 37 <<
	.uleb128 .Ltmp110-.Ltmp43               @   Call between .Ltmp43 and .Ltmp110
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp110-.Lfunc_begin0         @ >> Call Site 38 <<
	.uleb128 .Ltmp115-.Ltmp110              @   Call between .Ltmp110 and .Ltmp115
	.uleb128 .Ltmp116-.Lfunc_begin0         @     jumps to .Ltmp116
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp120-.Lfunc_begin0         @ >> Call Site 39 <<
	.uleb128 .Ltmp121-.Ltmp120              @   Call between .Ltmp120 and .Ltmp121
	.uleb128 .Ltmp122-.Lfunc_begin0         @     jumps to .Ltmp122
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp117-.Lfunc_begin0         @ >> Call Site 40 <<
	.uleb128 .Ltmp118-.Ltmp117              @   Call between .Ltmp117 and .Ltmp118
	.uleb128 .Ltmp119-.Lfunc_begin0         @     jumps to .Ltmp119
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp118-.Lfunc_begin0         @ >> Call Site 41 <<
	.uleb128 .Lfunc_end0-.Ltmp118           @   Call between .Ltmp118 and .Lfunc_end0
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end0:
	.byte	0                               @ >> Action Record 1 <<
                                        @   Cleanup
	.byte	0                               @   No further actions
	.byte	1                               @ >> Action Record 2 <<
                                        @   Catch TypeInfo 1
	.byte	125                             @   Continue to action 1
	.byte	2                               @ >> Action Record 3 <<
                                        @   Catch TypeInfo 2
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 2
	.long	_ZTINSt10filesystem16filesystem_errorE(target2) @ TypeInfo 1
.Lttbase0:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE,"axG",%progbits,_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE,comdat
	.weak	_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE @ -- Begin function _ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE
	.p2align	2
	.type	_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE,%function
	.code	32                              @ @_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE
_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE:
.Lfunc_begin1:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	mov	r8, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	ldr	r9, .LCPI1_0
	cmp	r0, #0
.LPC1_0:
	ldr	r9, [pc, r9]
	beq	.LBB1_6
@ %bb.1:
	mov	r5, r0
	cmn	r0, #-1073741821
	bhs	.LBB1_12
@ %bb.2:
	movw	r0, #4068
	cmp	r5, r0
	mov	r10, r5
	blo	.LBB1_4
@ %bb.3:
	add	r0, r5, #29
	bfc	r0, #12, #20
	sub	r0, r5, r0
	add	r10, r0, #4096
	cmn	r10, #-1073741820
	mvnhs	r10, #-1073741821
.LBB1_4:
	add	r0, r10, #13
	bl	_Znwj
	add	r7, r0, #12
	mov	r4, r0
	mov	r11, #0
	cmp	r5, #1
	strd	r10, r11, [r4, #4]
	bne	.LBB1_7
@ %bb.5:
	ldrb	r0, [r6]
	strb	r0, [r7]
	cmp	r4, r9
	beq	.LBB1_8
	b	.LBB1_11
.LBB1_6:
	add	r7, r9, #12
	b	.LBB1_8
.LBB1_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
	cmp	r4, r9
	bne	.LBB1_11
.LBB1_8:
	mov	r5, r8
	str	r7, [r5], #4
.Ltmp135:
	mov	r0, r5
	bl	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp136:
@ %bb.9:
.Ltmp138:
	mov	r0, r8
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp139:
@ %bb.10:
	mov	r0, r8
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB1_11:
	mov	r0, #0
	str	r5, [r4]
	str	r0, [r4, #8]
	strb	r0, [r7, r5]
	b	.LBB1_8
.LBB1_12:
	ldr	r0, .LCPI1_1
.LPC1_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB1_13:
.Ltmp140:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.LBB1_15
@ %bb.14:
	mov	r0, r5
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB1_15:
	mov	r0, #0
	str	r0, [r5]
	b	.LBB1_17
.LBB1_16:
.Ltmp137:
.LBB1_17:
	mov	r0, r8
	bl	_ZNSsD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.18:
.LCPI1_0:
.Ltmp264:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC1_0+8)-.Ltmp264)
.LCPI1_1:
	.long	.L.str.8-(.LPC1_1+8)
.Lfunc_end1:
	.size	_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE, .Lfunc_end1-_ZNSt10filesystem4pathC2IA4_cS0_EERKT_NS0_6formatE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table1:
.Lexception1:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Lfunc_begin1-.Lfunc_begin1    @ >> Call Site 1 <<
	.uleb128 .Ltmp135-.Lfunc_begin1         @   Call between .Lfunc_begin1 and .Ltmp135
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp135-.Lfunc_begin1         @ >> Call Site 2 <<
	.uleb128 .Ltmp136-.Ltmp135              @   Call between .Ltmp135 and .Ltmp136
	.uleb128 .Ltmp137-.Lfunc_begin1         @     jumps to .Ltmp137
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp138-.Lfunc_begin1         @ >> Call Site 3 <<
	.uleb128 .Ltmp139-.Ltmp138              @   Call between .Ltmp138 and .Ltmp139
	.uleb128 .Ltmp140-.Lfunc_begin1         @     jumps to .Ltmp140
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp139-.Lfunc_begin1         @ >> Call Site 4 <<
	.uleb128 .Lfunc_end1-.Ltmp139           @   Call between .Ltmp139 and .Lfunc_end1
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end1:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystemdvERKNS_4pathES2_,"axG",%progbits,_ZNSt10filesystemdvERKNS_4pathES2_,comdat
	.weak	_ZNSt10filesystemdvERKNS_4pathES2_ @ -- Begin function _ZNSt10filesystemdvERKNS_4pathES2_
	.p2align	2
	.type	_ZNSt10filesystemdvERKNS_4pathES2_,%function
	.code	32                              @ @_ZNSt10filesystemdvERKNS_4pathES2_
_ZNSt10filesystemdvERKNS_4pathES2_:
.Lfunc_begin2:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r0
	ldr	r0, [r1]
	mov	r5, r2
	mov	r6, r1
	sub	r2, r0, #12
	ldr	r3, [r0, #-4]
	cmp	r3, #0
	bmi	.LBB2_4
@ %bb.1:
	ldr	r1, .LCPI2_0
.LPC2_0:
	ldr	r1, [pc, r1]
	cmp	r2, r1
	beq	.LBB2_5
@ %bb.2:
	ldr	r2, .LCPI2_1
	sub	r1, r0, #4
.LPC2_1:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB2_8
@ %bb.3:
	add	r2, r3, #1
	str	r2, [r1]
	b	.LBB2_5
.LBB2_4:
	add	r1, sp, #7
	mov	r0, r2
	mov	r2, #0
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEj
.LBB2_5:
	mov	r2, r4
	str	r0, [r2], #4
.Ltmp141:
	add	r1, r6, #4
	mov	r0, r2
	bl	_ZNSt10filesystem4path5_ListC1ERKS1_
.Ltmp142:
@ %bb.6:
.Ltmp144:
	mov	r0, r4
	mov	r1, r5
	bl	_ZNSt10filesystem4pathdVERKS0_
.Ltmp145:
@ %bb.7:
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}
.LBB2_8:
	dmb	ish
.LBB2_9:                                @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	add	r2, r2, #1
	strex	r3, r2, [r1]
	cmp	r3, #0
	bne	.LBB2_9
@ %bb.10:
	dmb	ish
	b	.LBB2_5
.LBB2_11:
.Ltmp146:
	mov	r0, r4
	bl	_ZNSt10filesystem4pathD2Ev
	bl	__cxa_end_cleanup
.LBB2_12:
.Ltmp143:
	mov	r0, r4
	bl	_ZNSsD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.13:
.LCPI2_0:
.Ltmp265:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC2_0+8)-.Ltmp265)
.LCPI2_1:
.Ltmp266:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC2_1+8)-.Ltmp266)
.Lfunc_end2:
	.size	_ZNSt10filesystemdvERKNS_4pathES2_, .Lfunc_end2-_ZNSt10filesystemdvERKNS_4pathES2_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table2:
.Lexception2:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.uleb128 .Lfunc_begin2-.Lfunc_begin2    @ >> Call Site 1 <<
	.uleb128 .Ltmp141-.Lfunc_begin2         @   Call between .Lfunc_begin2 and .Ltmp141
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp141-.Lfunc_begin2         @ >> Call Site 2 <<
	.uleb128 .Ltmp142-.Ltmp141              @   Call between .Ltmp141 and .Ltmp142
	.uleb128 .Ltmp143-.Lfunc_begin2         @     jumps to .Ltmp143
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp144-.Lfunc_begin2         @ >> Call Site 3 <<
	.uleb128 .Ltmp145-.Ltmp144              @   Call between .Ltmp144 and .Ltmp145
	.uleb128 .Ltmp146-.Lfunc_begin2         @     jumps to .Ltmp146
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp145-.Lfunc_begin2         @ >> Call Site 4 <<
	.uleb128 .Lfunc_end2-.Ltmp145           @   Call between .Ltmp145 and .Lfunc_end2
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end2:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE,"axG",%progbits,_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE,comdat
	.weak	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE @ -- Begin function _ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
	.p2align	2
	.type	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE,%function
	.code	32                              @ @_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE:
.Lfunc_begin3:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	mov	r8, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	ldr	r9, .LCPI3_0
	cmp	r0, #0
.LPC3_0:
	ldr	r9, [pc, r9]
	beq	.LBB3_6
@ %bb.1:
	mov	r5, r0
	cmn	r0, #-1073741821
	bhs	.LBB3_12
@ %bb.2:
	movw	r0, #4068
	cmp	r5, r0
	mov	r10, r5
	blo	.LBB3_4
@ %bb.3:
	add	r0, r5, #29
	bfc	r0, #12, #20
	sub	r0, r5, r0
	add	r10, r0, #4096
	cmn	r10, #-1073741820
	mvnhs	r10, #-1073741821
.LBB3_4:
	add	r0, r10, #13
	bl	_Znwj
	add	r7, r0, #12
	mov	r4, r0
	mov	r11, #0
	cmp	r5, #1
	strd	r10, r11, [r4, #4]
	bne	.LBB3_7
@ %bb.5:
	ldrb	r0, [r6]
	strb	r0, [r7]
	cmp	r4, r9
	beq	.LBB3_8
	b	.LBB3_11
.LBB3_6:
	add	r7, r9, #12
	b	.LBB3_8
.LBB3_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
	cmp	r4, r9
	bne	.LBB3_11
.LBB3_8:
	mov	r5, r8
	str	r7, [r5], #4
.Ltmp147:
	mov	r0, r5
	bl	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp148:
@ %bb.9:
.Ltmp150:
	mov	r0, r8
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp151:
@ %bb.10:
	mov	r0, r8
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB3_11:
	mov	r0, #0
	str	r5, [r4]
	str	r0, [r4, #8]
	strb	r0, [r7, r5]
	b	.LBB3_8
.LBB3_12:
	ldr	r0, .LCPI3_1
.LPC3_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB3_13:
.Ltmp152:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.LBB3_15
@ %bb.14:
	mov	r0, r5
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB3_15:
	mov	r0, #0
	str	r0, [r5]
	b	.LBB3_17
.LBB3_16:
.Ltmp149:
.LBB3_17:
	mov	r0, r8
	bl	_ZNSsD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.18:
.LCPI3_0:
.Ltmp267:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC3_0+8)-.Ltmp267)
.LCPI3_1:
	.long	.L.str.8-(.LPC3_1+8)
.Lfunc_end3:
	.size	_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE, .Lfunc_end3-_ZNSt10filesystem4pathC2IA2_cS0_EERKT_NS0_6formatE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table3:
.Lexception3:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.uleb128 .Lfunc_begin3-.Lfunc_begin3    @ >> Call Site 1 <<
	.uleb128 .Ltmp147-.Lfunc_begin3         @   Call between .Lfunc_begin3 and .Ltmp147
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp147-.Lfunc_begin3         @ >> Call Site 2 <<
	.uleb128 .Ltmp148-.Ltmp147              @   Call between .Ltmp147 and .Ltmp148
	.uleb128 .Ltmp149-.Lfunc_begin3         @     jumps to .Ltmp149
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp150-.Lfunc_begin3         @ >> Call Site 3 <<
	.uleb128 .Ltmp151-.Ltmp150              @   Call between .Ltmp150 and .Ltmp151
	.uleb128 .Ltmp152-.Lfunc_begin3         @     jumps to .Ltmp152
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp151-.Lfunc_begin3         @ >> Call Site 4 <<
	.uleb128 .Lfunc_end3-.Ltmp151           @   Call between .Ltmp151 and .Lfunc_end3
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end3:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem4pathD2Ev,"axG",%progbits,_ZNSt10filesystem4pathD2Ev,comdat
	.weak	_ZNSt10filesystem4pathD2Ev      @ -- Begin function _ZNSt10filesystem4pathD2Ev
	.p2align	2
	.type	_ZNSt10filesystem4pathD2Ev,%function
	.code	32                              @ @_ZNSt10filesystem4pathD2Ev
_ZNSt10filesystem4pathD2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r2, r0
	ldr	r1, [r2, #4]!
	cmp	r1, #0
	beq	.LBB4_2
@ %bb.1:
	mov	r4, r0
	mov	r0, r2
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
	mov	r0, r4
.LBB4_2:
	mov	r1, #0
	ldr	r2, [r0]
	str	r1, [r0, #4]
	ldr	r3, .LCPI4_0
	sub	r1, r2, #12
.LPC4_0:
	ldr	r3, [pc, r3]
	cmp	r1, r3
	bne	.LBB4_4
@ %bb.3:
	pop	{r4, pc}
.LBB4_4:
	ldr	r3, .LCPI4_1
	sub	r12, r2, #4
.LPC4_1:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB4_6
@ %bb.5:
	ldr	r3, [r12]
	sub	r4, r3, #1
	str	r4, [r12]
	b	.LBB4_9
.LBB4_6:
	dmb	ish
.LBB4_7:                                @ =>This Inner Loop Header: Depth=1
	ldrex	r3, [r12]
	sub	r4, r3, #1
	strex	r2, r4, [r12]
	cmp	r2, #0
	bne	.LBB4_7
@ %bb.8:
	dmb	ish
.LBB4_9:
	cmp	r3, #0
	popgt	{r4, pc}
.LBB4_10:
	mov	r4, r0
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r4
	pop	{r4, pc}
	.p2align	2
@ %bb.11:
.LCPI4_0:
.Ltmp268:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC4_0+8)-.Ltmp268)
.LCPI4_1:
.Ltmp269:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC4_1+8)-.Ltmp269)
.Lfunc_end4:
	.size	_ZNSt10filesystem4pathD2Ev, .Lfunc_end4-_ZNSt10filesystem4pathD2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE,"axG",%progbits,_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE,comdat
	.weak	_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE @ -- Begin function _ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE
	.p2align	2
	.type	_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE,%function
	.code	32                              @ @_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE
_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE:
.Lfunc_begin4:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	mov	r8, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	ldr	r9, .LCPI5_0
	cmp	r0, #0
.LPC5_0:
	ldr	r9, [pc, r9]
	beq	.LBB5_6
@ %bb.1:
	mov	r5, r0
	cmn	r0, #-1073741821
	bhs	.LBB5_12
@ %bb.2:
	movw	r0, #4068
	cmp	r5, r0
	mov	r10, r5
	blo	.LBB5_4
@ %bb.3:
	add	r0, r5, #29
	bfc	r0, #12, #20
	sub	r0, r5, r0
	add	r10, r0, #4096
	cmn	r10, #-1073741820
	mvnhs	r10, #-1073741821
.LBB5_4:
	add	r0, r10, #13
	bl	_Znwj
	add	r7, r0, #12
	mov	r4, r0
	mov	r11, #0
	cmp	r5, #1
	strd	r10, r11, [r4, #4]
	bne	.LBB5_7
@ %bb.5:
	ldrb	r0, [r6]
	strb	r0, [r7]
	cmp	r4, r9
	beq	.LBB5_8
	b	.LBB5_11
.LBB5_6:
	add	r7, r9, #12
	b	.LBB5_8
.LBB5_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
	cmp	r4, r9
	bne	.LBB5_11
.LBB5_8:
	mov	r5, r8
	str	r7, [r5], #4
.Ltmp153:
	mov	r0, r5
	bl	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp154:
@ %bb.9:
.Ltmp156:
	mov	r0, r8
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp157:
@ %bb.10:
	mov	r0, r8
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB5_11:
	mov	r0, #0
	str	r5, [r4]
	str	r0, [r4, #8]
	strb	r0, [r7, r5]
	b	.LBB5_8
.LBB5_12:
	ldr	r0, .LCPI5_1
.LPC5_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB5_13:
.Ltmp158:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.LBB5_15
@ %bb.14:
	mov	r0, r5
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB5_15:
	mov	r0, #0
	str	r0, [r5]
	b	.LBB5_17
.LBB5_16:
.Ltmp155:
.LBB5_17:
	mov	r0, r8
	bl	_ZNSsD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.18:
.LCPI5_0:
.Ltmp270:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC5_0+8)-.Ltmp270)
.LCPI5_1:
	.long	.L.str.8-(.LPC5_1+8)
.Lfunc_end5:
	.size	_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE, .Lfunc_end5-_ZNSt10filesystem4pathC2IA6_cS0_EERKT_NS0_6formatE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table5:
.Lexception4:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.uleb128 .Lfunc_begin4-.Lfunc_begin4    @ >> Call Site 1 <<
	.uleb128 .Ltmp153-.Lfunc_begin4         @   Call between .Lfunc_begin4 and .Ltmp153
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp153-.Lfunc_begin4         @ >> Call Site 2 <<
	.uleb128 .Ltmp154-.Ltmp153              @   Call between .Ltmp153 and .Ltmp154
	.uleb128 .Ltmp155-.Lfunc_begin4         @     jumps to .Ltmp155
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp156-.Lfunc_begin4         @ >> Call Site 3 <<
	.uleb128 .Ltmp157-.Ltmp156              @   Call between .Ltmp156 and .Ltmp157
	.uleb128 .Ltmp158-.Lfunc_begin4         @     jumps to .Ltmp158
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp157-.Lfunc_begin4         @ >> Call Site 4 <<
	.uleb128 .Lfunc_end5-.Ltmp157           @   Call between .Ltmp157 and .Lfunc_end5
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end4:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSsD2Ev,"axG",%progbits,_ZNSsD2Ev,comdat
	.weak	_ZNSsD2Ev                       @ -- Begin function _ZNSsD2Ev
	.p2align	2
	.type	_ZNSsD2Ev,%function
	.code	32                              @ @_ZNSsD2Ev
_ZNSsD2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r2, [r0]
	ldr	r3, .LCPI6_0
	sub	r1, r2, #12
.LPC6_0:
	ldr	r3, [pc, r3]
	cmp	r1, r3
	bne	.LBB6_2
@ %bb.1:
	pop	{r4, pc}
.LBB6_2:
	ldr	r3, .LCPI6_1
	sub	r12, r2, #4
.LPC6_1:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB6_4
@ %bb.3:
	ldr	r3, [r12]
	sub	r4, r3, #1
	str	r4, [r12]
	b	.LBB6_7
.LBB6_4:
	dmb	ish
.LBB6_5:                                @ =>This Inner Loop Header: Depth=1
	ldrex	r3, [r12]
	sub	r4, r3, #1
	strex	r2, r4, [r12]
	cmp	r2, #0
	bne	.LBB6_5
@ %bb.6:
	dmb	ish
.LBB6_7:
	cmp	r3, #0
	popgt	{r4, pc}
.LBB6_8:
	mov	r4, r0
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r4
	pop	{r4, pc}
	.p2align	2
@ %bb.9:
.LCPI6_0:
.Ltmp271:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC6_0+8)-.Ltmp271)
.LCPI6_1:
.Ltmp272:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC6_1+8)-.Ltmp272)
.Lfunc_end6:
	.size	_ZNSsD2Ev, .Lfunc_end6-_ZNSsD2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,"axG",%progbits,_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,comdat
	.weak	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE @ -- Begin function _ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
	.p2align	2
	.type	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE,%function
	.code	32                              @ @_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE:
.Lfunc_begin5:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#12
	sub	sp, sp, #12
	ldr	r9, .LCPI7_0
	mov	r8, r0
.LPC7_0:
	ldr	r9, [pc, r9]
	ldr	r6, [r1]
	ldr	r5, [r6, #-12]
	cmp	r5, #0
	beq	.LBB7_6
@ %bb.1:
	cmn	r5, #-1073741821
	bhs	.LBB7_19
@ %bb.2:
	movw	r0, #4068
	cmp	r5, r0
	mov	r10, r5
	blo	.LBB7_4
@ %bb.3:
	add	r0, r5, #29
	bfc	r0, #12, #20
	sub	r0, r5, r0
	add	r10, r0, #4096
	cmn	r10, #-1073741820
	mvnhs	r10, #-1073741821
.LBB7_4:
	add	r0, r10, #13
	bl	_Znwj
	add	r7, r0, #12
	mov	r4, r0
	mov	r11, #0
	cmp	r5, #1
	strd	r10, r11, [r4, #4]
	bne	.LBB7_7
@ %bb.5:
	ldrb	r0, [r6]
	strb	r0, [r7]
	cmp	r4, r9
	beq	.LBB7_8
	b	.LBB7_13
.LBB7_6:
	add	r7, r9, #12
	b	.LBB7_8
.LBB7_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
	cmp	r4, r9
	bne	.LBB7_13
.LBB7_8:
	movw	r0, #23586
	str	r7, [sp]
	strh	r0, [sp, #8]
	mov	r0, sp
	str	r0, [sp, #4]
.Ltmp159:
	add	r1, sp, #4
	mov	r0, r8
	bl	_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE
.Ltmp160:
@ %bb.9:
	ldr	r1, [sp]
	sub	r0, r1, #12
	cmp	r0, r9
	bne	.LBB7_11
.LBB7_10:
	mov	r0, r8
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB7_11:
	ldr	r2, .LCPI7_1
	sub	r1, r1, #4
.LPC7_1:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB7_14
@ %bb.12:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB7_17
.LBB7_13:
	mov	r0, #0
	str	r5, [r4]
	str	r0, [r4, #8]
	strb	r0, [r7, r5]
	b	.LBB7_8
.LBB7_14:
	dmb	ish
.LBB7_15:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB7_15
@ %bb.16:
	dmb	ish
.LBB7_17:
	cmp	r2, #0
	bgt	.LBB7_10
@ %bb.18:
	bl	_ZdlPv
	b	.LBB7_10
.LBB7_19:
	ldr	r0, .LCPI7_2
.LPC7_2:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB7_20:
.Ltmp161:
	mov	r0, sp
	bl	_ZNSsD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.21:
.LCPI7_0:
.Ltmp273:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC7_0+8)-.Ltmp273)
.LCPI7_1:
.Ltmp274:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC7_1+8)-.Ltmp274)
.LCPI7_2:
	.long	.L.str.8-(.LPC7_2+8)
.Lfunc_end7:
	.size	_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE, .Lfunc_end7-_ZNSt10filesystemlsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_4pathE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table7:
.Lexception5:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.uleb128 .Lfunc_begin5-.Lfunc_begin5    @ >> Call Site 1 <<
	.uleb128 .Ltmp159-.Lfunc_begin5         @   Call between .Lfunc_begin5 and .Ltmp159
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp159-.Lfunc_begin5         @ >> Call Site 2 <<
	.uleb128 .Ltmp160-.Ltmp159              @   Call between .Ltmp159 and .Ltmp160
	.uleb128 .Ltmp161-.Lfunc_begin5         @     jumps to .Ltmp161
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp160-.Lfunc_begin5         @ >> Call Site 3 <<
	.uleb128 .Lfunc_end7-.Ltmp160           @   Call between .Ltmp160 and .Lfunc_end7
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end5:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE,"axG",%progbits,_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE,comdat
	.weak	_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE @ -- Begin function _ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE
	.p2align	2
	.type	_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE,%function
	.code	32                              @ @_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE
_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE:
.Lfunc_begin6:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	mov	r8, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	ldr	r9, .LCPI8_0
	cmp	r0, #0
.LPC8_0:
	ldr	r9, [pc, r9]
	beq	.LBB8_6
@ %bb.1:
	mov	r5, r0
	cmn	r0, #-1073741821
	bhs	.LBB8_12
@ %bb.2:
	movw	r0, #4068
	cmp	r5, r0
	mov	r10, r5
	blo	.LBB8_4
@ %bb.3:
	add	r0, r5, #29
	bfc	r0, #12, #20
	sub	r0, r5, r0
	add	r10, r0, #4096
	cmn	r10, #-1073741820
	mvnhs	r10, #-1073741821
.LBB8_4:
	add	r0, r10, #13
	bl	_Znwj
	add	r7, r0, #12
	mov	r4, r0
	mov	r11, #0
	cmp	r5, #1
	strd	r10, r11, [r4, #4]
	bne	.LBB8_7
@ %bb.5:
	ldrb	r0, [r6]
	strb	r0, [r7]
	cmp	r4, r9
	beq	.LBB8_8
	b	.LBB8_11
.LBB8_6:
	add	r7, r9, #12
	b	.LBB8_8
.LBB8_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
	cmp	r4, r9
	bne	.LBB8_11
.LBB8_8:
	mov	r5, r8
	str	r7, [r5], #4
.Ltmp162:
	mov	r0, r5
	bl	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp163:
@ %bb.9:
.Ltmp165:
	mov	r0, r8
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp166:
@ %bb.10:
	mov	r0, r8
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB8_11:
	mov	r0, #0
	str	r5, [r4]
	str	r0, [r4, #8]
	strb	r0, [r7, r5]
	b	.LBB8_8
.LBB8_12:
	ldr	r0, .LCPI8_1
.LPC8_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB8_13:
.Ltmp167:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.LBB8_15
@ %bb.14:
	mov	r0, r5
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB8_15:
	mov	r0, #0
	str	r0, [r5]
	b	.LBB8_17
.LBB8_16:
.Ltmp164:
.LBB8_17:
	mov	r0, r8
	bl	_ZNSsD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.18:
.LCPI8_0:
.Ltmp275:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC8_0+8)-.Ltmp275)
.LCPI8_1:
	.long	.L.str.8-(.LPC8_1+8)
.Lfunc_end8:
	.size	_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE, .Lfunc_end8-_ZNSt10filesystem4pathC2IA7_cS0_EERKT_NS0_6formatE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table8:
.Lexception6:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.uleb128 .Lfunc_begin6-.Lfunc_begin6    @ >> Call Site 1 <<
	.uleb128 .Ltmp162-.Lfunc_begin6         @   Call between .Lfunc_begin6 and .Ltmp162
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp162-.Lfunc_begin6         @ >> Call Site 2 <<
	.uleb128 .Ltmp163-.Ltmp162              @   Call between .Ltmp162 and .Ltmp163
	.uleb128 .Ltmp164-.Lfunc_begin6         @     jumps to .Ltmp164
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp165-.Lfunc_begin6         @ >> Call Site 3 <<
	.uleb128 .Ltmp166-.Ltmp165              @   Call between .Ltmp165 and .Ltmp166
	.uleb128 .Ltmp167-.Lfunc_begin6         @     jumps to .Ltmp167
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp166-.Lfunc_begin6         @ >> Call Site 4 <<
	.uleb128 .Lfunc_end8-.Ltmp166           @   Call between .Ltmp166 and .Lfunc_end8
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end6:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE,"axG",%progbits,_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE,comdat
	.weak	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE @ -- Begin function _ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
	.p2align	2
	.type	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE,%function
	.code	32                              @ @_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE:
.Lfunc_begin7:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	mov	r8, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	ldr	r9, .LCPI9_0
	cmp	r0, #0
.LPC9_0:
	ldr	r9, [pc, r9]
	beq	.LBB9_6
@ %bb.1:
	mov	r5, r0
	cmn	r0, #-1073741821
	bhs	.LBB9_12
@ %bb.2:
	movw	r0, #4068
	cmp	r5, r0
	mov	r10, r5
	blo	.LBB9_4
@ %bb.3:
	add	r0, r5, #29
	bfc	r0, #12, #20
	sub	r0, r5, r0
	add	r10, r0, #4096
	cmn	r10, #-1073741820
	mvnhs	r10, #-1073741821
.LBB9_4:
	add	r0, r10, #13
	bl	_Znwj
	add	r7, r0, #12
	mov	r4, r0
	mov	r11, #0
	cmp	r5, #1
	strd	r10, r11, [r4, #4]
	bne	.LBB9_7
@ %bb.5:
	ldrb	r0, [r6]
	strb	r0, [r7]
	cmp	r4, r9
	beq	.LBB9_8
	b	.LBB9_11
.LBB9_6:
	add	r7, r9, #12
	b	.LBB9_8
.LBB9_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
	cmp	r4, r9
	bne	.LBB9_11
.LBB9_8:
	mov	r5, r8
	str	r7, [r5], #4
.Ltmp168:
	mov	r0, r5
	bl	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp169:
@ %bb.9:
.Ltmp171:
	mov	r0, r8
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp172:
@ %bb.10:
	mov	r0, r8
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB9_11:
	mov	r0, #0
	str	r5, [r4]
	str	r0, [r4, #8]
	strb	r0, [r7, r5]
	b	.LBB9_8
.LBB9_12:
	ldr	r0, .LCPI9_1
.LPC9_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB9_13:
.Ltmp173:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.LBB9_15
@ %bb.14:
	mov	r0, r5
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB9_15:
	mov	r0, #0
	str	r0, [r5]
	b	.LBB9_17
.LBB9_16:
.Ltmp170:
.LBB9_17:
	mov	r0, r8
	bl	_ZNSsD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.18:
.LCPI9_0:
.Ltmp276:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC9_0+8)-.Ltmp276)
.LCPI9_1:
	.long	.L.str.8-(.LPC9_1+8)
.Lfunc_end9:
	.size	_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE, .Lfunc_end9-_ZNSt10filesystem4pathC2IA8_cS0_EERKT_NS0_6formatE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table9:
.Lexception7:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end7-.Lcst_begin7
.Lcst_begin7:
	.uleb128 .Lfunc_begin7-.Lfunc_begin7    @ >> Call Site 1 <<
	.uleb128 .Ltmp168-.Lfunc_begin7         @   Call between .Lfunc_begin7 and .Ltmp168
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp168-.Lfunc_begin7         @ >> Call Site 2 <<
	.uleb128 .Ltmp169-.Ltmp168              @   Call between .Ltmp168 and .Ltmp169
	.uleb128 .Ltmp170-.Lfunc_begin7         @     jumps to .Ltmp170
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp171-.Lfunc_begin7         @ >> Call Site 3 <<
	.uleb128 .Ltmp172-.Ltmp171              @   Call between .Ltmp171 and .Ltmp172
	.uleb128 .Ltmp173-.Lfunc_begin7         @     jumps to .Ltmp173
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp172-.Lfunc_begin7         @ >> Call Site 4 <<
	.uleb128 .Lfunc_end9-.Ltmp172           @   Call between .Ltmp172 and .Lfunc_end9
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end7:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNKSt10filesystem4path9extensionEv,"axG",%progbits,_ZNKSt10filesystem4path9extensionEv,comdat
	.weak	_ZNKSt10filesystem4path9extensionEv @ -- Begin function _ZNKSt10filesystem4path9extensionEv
	.p2align	2
	.type	_ZNKSt10filesystem4path9extensionEv,%function
	.code	32                              @ @_ZNKSt10filesystem4path9extensionEv
_ZNKSt10filesystem4path9extensionEv:
.Lfunc_begin8:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#16
	sub	sp, sp, #16
	mov	r4, r0
	add	r0, sp, #8
	bl	_ZNKSt10filesystem4path17_M_find_extensionEv
	ldr	r1, [sp, #8]
	cmp	r1, #0
	ldrne	r2, [sp, #12]
	cmnne	r2, #1
	bne	.LBB10_2
@ %bb.1:
	ldr	r0, .LCPI10_2
.LPC10_2:
	ldr	r0, [pc, r0]
	add	r0, r0, #12
	str	r0, [r4], #4
.Ltmp174:
	mov	r0, r4
	bl	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp175:
	b	.LBB10_6
.LBB10_2:
	ldr	r0, [r1]
	ldr	r3, [r0, #-12]
	cmp	r3, r2
	blo	.LBB10_14
@ %bb.3:
	add	r0, sp, #4
	mvn	r3, #0
	bl	_ZNSsC2ERKSsjj
	ldr	r6, .LCPI10_0
	mov	r5, r4
.LPC10_0:
	ldr	r6, [pc, r6]
	ldr	r1, [sp, #4]
	add	r0, r6, #12
	str	r1, [r5], #4
	str	r0, [sp, #4]
.Ltmp177:
	mov	r0, r5
	bl	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp178:
@ %bb.4:
.Ltmp180:
	mov	r0, r4
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp181:
@ %bb.5:
	ldr	r1, [sp, #4]
	sub	r0, r1, #12
	cmp	r0, r6
	bne	.LBB10_7
.LBB10_6:
	add	sp, sp, #16
	pop	{r4, r5, r6, pc}
.LBB10_7:
	ldr	r2, .LCPI10_1
	sub	r1, r1, #4
.LPC10_1:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB10_9
@ %bb.8:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB10_12
.LBB10_9:
	dmb	ish
.LBB10_10:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r6, r3, [r1]
	cmp	r6, #0
	bne	.LBB10_10
@ %bb.11:
	dmb	ish
.LBB10_12:
	cmp	r2, #0
	bgt	.LBB10_6
@ %bb.13:
	bl	_ZdlPv
	add	sp, sp, #16
	pop	{r4, r5, r6, pc}
.LBB10_14:
	ldr	r0, .LCPI10_3
	ldr	r1, .LCPI10_4
.LPC10_3:
	add	r0, pc, r0
.LPC10_4:
	add	r1, pc, r1
	bl	_ZSt24__throw_out_of_range_fmtPKcz
.LBB10_15:
.Ltmp182:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.LBB10_17
@ %bb.16:
	mov	r0, r5
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB10_17:
	mov	r0, #0
	str	r0, [r5]
	b	.LBB10_19
.LBB10_18:
.Ltmp179:
.LBB10_19:
	mov	r0, r4
	bl	_ZNSsD2Ev
	add	r0, sp, #4
	bl	_ZNSsD2Ev
	bl	__cxa_end_cleanup
.LBB10_20:
.Ltmp176:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.21:
.LCPI10_0:
.Ltmp277:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC10_0+8)-.Ltmp277)
.LCPI10_1:
.Ltmp278:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC10_1+8)-.Ltmp278)
.LCPI10_2:
.Ltmp279:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC10_2+8)-.Ltmp279)
.LCPI10_3:
	.long	.L.str.11-(.LPC10_3+8)
.LCPI10_4:
	.long	.L.str.10-(.LPC10_4+8)
.Lfunc_end10:
	.size	_ZNKSt10filesystem4path9extensionEv, .Lfunc_end10-_ZNKSt10filesystem4path9extensionEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table10:
.Lexception8:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end8-.Lcst_begin8
.Lcst_begin8:
	.uleb128 .Ltmp174-.Lfunc_begin8         @ >> Call Site 1 <<
	.uleb128 .Ltmp175-.Ltmp174              @   Call between .Ltmp174 and .Ltmp175
	.uleb128 .Ltmp176-.Lfunc_begin8         @     jumps to .Ltmp176
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp175-.Lfunc_begin8         @ >> Call Site 2 <<
	.uleb128 .Ltmp177-.Ltmp175              @   Call between .Ltmp175 and .Ltmp177
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp177-.Lfunc_begin8         @ >> Call Site 3 <<
	.uleb128 .Ltmp178-.Ltmp177              @   Call between .Ltmp177 and .Ltmp178
	.uleb128 .Ltmp179-.Lfunc_begin8         @     jumps to .Ltmp179
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp180-.Lfunc_begin8         @ >> Call Site 4 <<
	.uleb128 .Ltmp181-.Ltmp180              @   Call between .Ltmp180 and .Ltmp181
	.uleb128 .Ltmp182-.Lfunc_begin8         @     jumps to .Ltmp182
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp181-.Lfunc_begin8         @ >> Call Site 5 <<
	.uleb128 .Lfunc_end10-.Ltmp181          @   Call between .Ltmp181 and .Lfunc_end10
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end8:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase1:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE,"axG",%progbits,_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE,comdat
	.weak	_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE @ -- Begin function _ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE
	.p2align	2
	.type	_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE,%function
	.code	32                              @ @_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE
_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE:
.Lfunc_begin9:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	mov	r8, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	ldr	r9, .LCPI11_0
	cmp	r0, #0
.LPC11_0:
	ldr	r9, [pc, r9]
	beq	.LBB11_6
@ %bb.1:
	mov	r5, r0
	cmn	r0, #-1073741821
	bhs	.LBB11_12
@ %bb.2:
	movw	r0, #4068
	cmp	r5, r0
	mov	r10, r5
	blo	.LBB11_4
@ %bb.3:
	add	r0, r5, #29
	bfc	r0, #12, #20
	sub	r0, r5, r0
	add	r10, r0, #4096
	cmn	r10, #-1073741820
	mvnhs	r10, #-1073741821
.LBB11_4:
	add	r0, r10, #13
	bl	_Znwj
	add	r7, r0, #12
	mov	r4, r0
	mov	r11, #0
	cmp	r5, #1
	strd	r10, r11, [r4, #4]
	bne	.LBB11_7
@ %bb.5:
	ldrb	r0, [r6]
	strb	r0, [r7]
	cmp	r4, r9
	beq	.LBB11_8
	b	.LBB11_11
.LBB11_6:
	add	r7, r9, #12
	b	.LBB11_8
.LBB11_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
	cmp	r4, r9
	bne	.LBB11_11
.LBB11_8:
	mov	r5, r8
	str	r7, [r5], #4
.Ltmp183:
	mov	r0, r5
	bl	_ZNSt10filesystem4path5_ListC1Ev
.Ltmp184:
@ %bb.9:
.Ltmp186:
	mov	r0, r8
	bl	_ZNSt10filesystem4path14_M_split_cmptsEv
.Ltmp187:
@ %bb.10:
	mov	r0, r8
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB11_11:
	mov	r0, #0
	str	r5, [r4]
	str	r0, [r4, #8]
	strb	r0, [r7, r5]
	b	.LBB11_8
.LBB11_12:
	ldr	r0, .LCPI11_1
.LPC11_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB11_13:
.Ltmp188:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.LBB11_15
@ %bb.14:
	mov	r0, r5
	bl	_ZNKSt10filesystem4path5_List13_Impl_deleterclEPNS1_5_ImplE
.LBB11_15:
	mov	r0, #0
	str	r0, [r5]
	b	.LBB11_17
.LBB11_16:
.Ltmp185:
.LBB11_17:
	mov	r0, r8
	bl	_ZNSsD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.18:
.LCPI11_0:
.Ltmp280:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC11_0+8)-.Ltmp280)
.LCPI11_1:
	.long	.L.str.8-(.LPC11_1+8)
.Lfunc_end11:
	.size	_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE, .Lfunc_end11-_ZNSt10filesystem4pathC2IA3_cS0_EERKT_NS0_6formatE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table11:
.Lexception9:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end9-.Lcst_begin9
.Lcst_begin9:
	.uleb128 .Lfunc_begin9-.Lfunc_begin9    @ >> Call Site 1 <<
	.uleb128 .Ltmp183-.Lfunc_begin9         @   Call between .Lfunc_begin9 and .Ltmp183
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp183-.Lfunc_begin9         @ >> Call Site 2 <<
	.uleb128 .Ltmp184-.Ltmp183              @   Call between .Ltmp183 and .Ltmp184
	.uleb128 .Ltmp185-.Lfunc_begin9         @     jumps to .Ltmp185
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp186-.Lfunc_begin9         @ >> Call Site 3 <<
	.uleb128 .Ltmp187-.Ltmp186              @   Call between .Ltmp186 and .Ltmp187
	.uleb128 .Ltmp188-.Lfunc_begin9         @     jumps to .Ltmp188
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp187-.Lfunc_begin9         @ >> Call Site 4 <<
	.uleb128 .Lfunc_end11-.Ltmp187          @   Call between .Ltmp187 and .Lfunc_end11
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end9:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text.__clang_call_terminate,"axG",%progbits,__clang_call_terminate,comdat
	.hidden	__clang_call_terminate          @ -- Begin function __clang_call_terminate
	.weak	__clang_call_terminate
	.p2align	2
	.type	__clang_call_terminate,%function
	.code	32                              @ @__clang_call_terminate
__clang_call_terminate:
	.fnstart
@ %bb.0:
	bl	__cxa_begin_catch
	bl	_ZSt9terminatev
.Lfunc_end12:
	.size	__clang_call_terminate, .Lfunc_end12-__clang_call_terminate
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt3setISsSt4lessISsESaISsEED2Ev,"axG",%progbits,_ZNSt3setISsSt4lessISsESaISsEED2Ev,comdat
	.weak	_ZNSt3setISsSt4lessISsESaISsEED2Ev @ -- Begin function _ZNSt3setISsSt4lessISsESaISsEED2Ev
	.p2align	2
	.type	_ZNSt3setISsSt4lessISsESaISsEED2Ev,%function
	.code	32                              @ @_ZNSt3setISsSt4lessISsESaISsEED2Ev
_ZNSt3setISsSt4lessISsESaISsEED2Ev:
.Lfunc_begin10:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r1, [r0, #8]
	mov	r4, r0
.Ltmp189:
	bl	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE
.Ltmp190:
@ %bb.1:
	mov	r0, r4
	pop	{r4, pc}
.LBB13_2:
.Ltmp191:
	bl	__clang_call_terminate
.Lfunc_end13:
	.size	_ZNSt3setISsSt4lessISsESaISsEED2Ev, .Lfunc_end13-_ZNSt3setISsSt4lessISsESaISsEED2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table13:
.Lexception10:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end10-.Lcst_begin10
.Lcst_begin10:
	.uleb128 .Ltmp189-.Lfunc_begin10        @ >> Call Site 1 <<
	.uleb128 .Ltmp190-.Ltmp189              @   Call between .Ltmp189 and .Ltmp190
	.uleb128 .Ltmp191-.Lfunc_begin10        @     jumps to .Ltmp191
	.byte	1                               @   On action: 1
.Lcst_end10:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase2:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSs4_Rep8_M_cloneERKSaIcEj,"axG",%progbits,_ZNSs4_Rep8_M_cloneERKSaIcEj,comdat
	.weak	_ZNSs4_Rep8_M_cloneERKSaIcEj    @ -- Begin function _ZNSs4_Rep8_M_cloneERKSaIcEj
	.p2align	2
	.type	_ZNSs4_Rep8_M_cloneERKSaIcEj,%function
	.code	32                              @ @_ZNSs4_Rep8_M_cloneERKSaIcEj
_ZNSs4_Rep8_M_cloneERKSaIcEj:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	ldr	r4, [r0]
	mov	r5, r0
	add	r0, r4, r2
	cmn	r0, #-1073741821
	bhs	.LBB14_12
@ %bb.1:
	ldr	r1, [r5, #4]
	mov	r6, r0
	cmp	r0, r1, lsl #1
	lsllo	r6, r1, #1
	cmp	r0, r1
	movls	r6, r0
	movw	r0, #4068
	cmp	r6, r0
	cmphs	r6, r1
	bls	.LBB14_3
@ %bb.2:
	add	r0, r6, #29
	bfc	r0, #12, #20
	sub	r0, r6, r0
	add	r6, r0, #4096
	cmn	r6, #-1073741820
	mvnhs	r6, #-1073741821
.LBB14_3:
	add	r0, r6, #13
	cmn	r0, #1
	ble	.LBB14_10
@ %bb.4:
	bl	_Znwj
	mov	r7, #0
	cmp	r4, #0
	strd	r6, r7, [r0, #4]
	beq	.LBB14_8
@ %bb.5:
	add	r1, r5, #12
	add	r2, r0, #12
	cmp	r4, #1
	bne	.LBB14_7
@ %bb.6:
	ldrb	r1, [r1]
	strb	r1, [r2]
	b	.LBB14_8
.LBB14_7:
	mov	r5, r0
	mov	r0, r2
	mov	r2, r4
	bl	memcpy
	mov	r0, r5
.LBB14_8:
	ldr	r1, .LCPI14_0
.LPC14_0:
	ldr	r1, [pc, r1]
	cmp	r0, r1
	bne	.LBB14_11
@ %bb.9:
	add	r0, r0, #12
	pop	{r4, r5, r6, r7, r11, pc}
.LBB14_10:
	bl	_ZSt17__throw_bad_allocv
.LBB14_11:
	add	r2, r0, r4
	mov	r1, #0
	str	r4, [r0]
	str	r1, [r0, #8]
	strb	r1, [r2, #12]
	add	r0, r0, #12
	pop	{r4, r5, r6, r7, r11, pc}
.LBB14_12:
	ldr	r0, .LCPI14_1
.LPC14_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.13:
.LCPI14_0:
.Ltmp281:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC14_0+8)-.Ltmp281)
.LCPI14_1:
	.long	.L.str.8-(.LPC14_1+8)
.Lfunc_end14:
	.size	_ZNSs4_Rep8_M_cloneERKSaIcEj, .Lfunc_end14-_ZNSs4_Rep8_M_cloneERKSaIcEj
	.fnend
                                        @ -- End function
	.section	.text._ZNSsC2ERKSsjj,"axG",%progbits,_ZNSsC2ERKSsjj,comdat
	.weak	_ZNSsC2ERKSsjj                  @ -- Begin function _ZNSsC2ERKSsjj
	.p2align	2
	.type	_ZNSsC2ERKSsjj,%function
	.code	32                              @ @_ZNSsC2ERKSsjj
_ZNSsC2ERKSsjj:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	mov	r4, r0
	ldr	r0, [r1]
	ldr	r7, [r0, #-12]
	cmp	r7, r2
	blo	.LBB15_13
@ %bb.1:
	ldr	r8, .LCPI15_0
	sub	r1, r7, r2
	cmp	r1, r3
	movlo	r3, r1
	cmp	r3, #0
.LPC15_0:
	ldr	r8, [pc, r8]
	beq	.LBB15_9
@ %bb.2:
	add	r6, r0, r2
	add	r0, r0, r3
	add	r0, r0, r2
	sub	r5, r0, r6
	cmn	r5, #-1073741821
	bhs	.LBB15_14
@ %bb.3:
	movw	r0, #4068
	cmp	r5, r0
	mov	r10, r5
	blo	.LBB15_5
@ %bb.4:
	add	r0, r5, #29
	bfc	r0, #12, #20
	sub	r0, r5, r0
	add	r10, r0, #4096
	cmn	r10, #-1073741820
	mvnhs	r10, #-1073741821
.LBB15_5:
	add	r0, r10, #13
	bl	_Znwj
	add	r7, r0, #12
	mov	r11, #0
	cmp	r5, #0
	strd	r10, r11, [r0, #4]
	beq	.LBB15_8
@ %bb.6:
	cmp	r5, #1
	bne	.LBB15_10
@ %bb.7:
	ldrb	r1, [r6]
	strb	r1, [r7]
.LBB15_8:
	cmp	r0, r8
	beq	.LBB15_11
	b	.LBB15_12
.LBB15_9:
	add	r7, r8, #12
	b	.LBB15_11
.LBB15_10:
	mov	r9, r0
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
	mov	r0, r9
	cmp	r0, r8
	bne	.LBB15_12
.LBB15_11:
	str	r7, [r4]
	mov	r0, r4
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB15_12:
	mov	r1, #0
	str	r5, [r0]
	str	r1, [r0, #8]
	strb	r1, [r7, r5]
	b	.LBB15_11
.LBB15_13:
	ldr	r0, .LCPI15_1
	mov	r3, r7
	ldr	r1, .LCPI15_2
.LPC15_1:
	add	r0, pc, r0
.LPC15_2:
	add	r1, pc, r1
	bl	_ZSt24__throw_out_of_range_fmtPKcz
.LBB15_14:
	ldr	r0, .LCPI15_3
.LPC15_3:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.15:
.LCPI15_0:
.Ltmp282:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC15_0+8)-.Ltmp282)
.LCPI15_1:
	.long	.L.str.11-(.LPC15_1+8)
.LCPI15_2:
	.long	.L.str.12-(.LPC15_2+8)
.LCPI15_3:
	.long	.L.str.8-(.LPC15_3+8)
.Lfunc_end15:
	.size	_ZNSsC2ERKSsjj, .Lfunc_end15-_ZNSsC2ERKSsjj
	.fnend
                                        @ -- End function
	.section	.text._ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE,"axG",%progbits,_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE,comdat
	.weak	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE @ -- Begin function _ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE
	.p2align	2
	.type	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE,%function
	.code	32                              @ @_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE
_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE:
	.fnstart
@ %bb.0:
	cmp	r1, #0
	bxeq	lr
.LBB16_1:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r7, .LCPI16_0
	mov	r5, r1
	mov	r4, r0
.LPC16_0:
	ldr	r7, [pc, r7]
	ldr	r8, .LCPI16_1
.LPC16_1:
	ldr	r8, [pc, r8]
.LBB16_2:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB16_7 Depth 2
	ldr	r1, [r5, #12]
	mov	r0, r4
	mov	r6, r5
	bl	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE
	ldr	r1, [r6, #16]
	ldr	r5, [r5, #8]
	sub	r0, r1, #12
	cmp	r0, r7
	bne	.LBB16_4
.LBB16_3:                               @   in Loop: Header=BB16_2 Depth=1
	mov	r0, r6
	bl	_ZdlPv
	cmp	r5, #0
	bne	.LBB16_2
	b	.LBB16_11
.LBB16_4:                               @   in Loop: Header=BB16_2 Depth=1
	ldrb	r2, [r8]
	sub	r12, r1, #4
	cmp	r2, #0
	beq	.LBB16_6
@ %bb.5:                                @   in Loop: Header=BB16_2 Depth=1
	ldr	r2, [r12]
	sub	r3, r2, #1
	str	r3, [r12]
	b	.LBB16_9
.LBB16_6:                               @   in Loop: Header=BB16_2 Depth=1
	dmb	ish
.LBB16_7:                               @   Parent Loop BB16_2 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r2, [r12]
	sub	r3, r2, #1
	strex	r1, r3, [r12]
	cmp	r1, #0
	bne	.LBB16_7
@ %bb.8:                                @   in Loop: Header=BB16_2 Depth=1
	dmb	ish
.LBB16_9:                               @   in Loop: Header=BB16_2 Depth=1
	cmp	r2, #0
	bgt	.LBB16_3
@ %bb.10:                               @   in Loop: Header=BB16_2 Depth=1
	bl	_ZdlPv
	b	.LBB16_3
.LBB16_11:
	pop	{r4, r5, r6, r7, r8, lr}
	bx	lr
	.p2align	2
@ %bb.12:
.LCPI16_0:
.Ltmp283:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC16_0+8)-.Ltmp283)
.LCPI16_1:
.Ltmp284:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC16_1+8)-.Ltmp284)
.Lfunc_end16:
	.size	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE, .Lfunc_end16-_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE8_M_eraseEPSt13_Rb_tree_nodeISsE
	.fnend
                                        @ -- End function
	.section	.text._ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_,"axG",%progbits,_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_,comdat
	.weak	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_ @ -- Begin function _ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_
	.p2align	2
	.type	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_,%function
	.code	32                              @ @_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_
_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#12
	sub	sp, sp, #12
	mov	r10, r0
	add	r0, sp, #4
	mov	r11, r2
	mov	r5, r1
	bl	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs
	ldmib	sp, {r4, r7}
	cmp	r7, #0
	beq	.LBB17_5
@ %bb.1:
	ldr	r9, [r11]
	add	r8, r5, #4
	cmp	r4, #0
	mov	r6, #1
	bne	.LBB17_8
@ %bb.2:
	cmp	r8, r7
	beq	.LBB17_8
@ %bb.3:
	ldr	r1, [r7, #16]
	ldr	r4, [r9, #-12]
	ldr	r6, [r1, #-12]
	mov	r2, r4
	cmp	r6, r4
	movlo	r2, r6
	cmp	r2, #0
	beq	.LBB17_6
@ %bb.4:
	mov	r0, r9
	bl	memcmp
	cmp	r0, #0
	subeq	r0, r4, r6
	b	.LBB17_7
.LBB17_5:
	mov	r0, #0
	b	.LBB17_9
.LBB17_6:
	sub	r0, r4, r6
.LBB17_7:
	lsr	r6, r0, #31
.LBB17_8:
	mov	r0, #20
	bl	_Znwj
	str	r9, [r0, #16]
	mov	r4, r0
	ldr	r0, .LCPI17_0
	mov	r1, r4
	mov	r2, r7
	mov	r3, r8
.LPC17_0:
	ldr	r0, [pc, r0]
	add	r0, r0, #12
	str	r0, [r11]
	mov	r0, r6
	bl	_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_
	ldr	r0, [r5, #20]
	add	r0, r0, #1
	str	r0, [r5, #20]
	mov	r0, #1
.LBB17_9:
	strb	r0, [r10, #4]
	str	r4, [r10]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.10:
.LCPI17_0:
.Ltmp285:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC17_0+8)-.Ltmp285)
.Lfunc_end17:
	.size	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_, .Lfunc_end17-_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE16_M_insert_uniqueISsEESt4pairISt17_Rb_tree_iteratorISsEbEOT_
	.fnend
                                        @ -- End function
	.section	.text._ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs,"axG",%progbits,_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs,comdat
	.weak	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs @ -- Begin function _ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs
	.p2align	2
	.type	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs,%function
	.code	32                              @ @_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs
_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	mov	r6, r1
	ldr	r1, [r1, #8]
	mov	r11, r2
	mov	r10, r0
	cmp	r1, #0
	beq	.LBB18_7
@ %bb.1:
	ldr	r7, [r11]
	ldr	r4, [r7, #-12]
	b	.LBB18_4
.LBB18_2:                               @   in Loop: Header=BB18_4 Depth=1
	sub	r0, r4, r5
.LBB18_3:                               @   in Loop: Header=BB18_4 Depth=1
	cmp	r0, #0
	mov	r1, #12
	movwmi	r1, #8
	ldr	r1, [r9, r1]
	cmp	r1, #0
	beq	.LBB18_6
.LBB18_4:                               @ =>This Inner Loop Header: Depth=1
	mov	r9, r1
	ldr	r1, [r1, #16]
	mov	r2, r4
	ldr	r5, [r1, #-12]
	cmp	r5, r4
	movlo	r2, r5
	cmp	r2, #0
	beq	.LBB18_2
@ %bb.5:                                @   in Loop: Header=BB18_4 Depth=1
	mov	r0, r7
	bl	memcmp
	cmp	r0, #0
	subeq	r0, r4, r5
	b	.LBB18_3
.LBB18_6:
	cmn	r0, #1
	mov	r8, r9
	bgt	.LBB18_10
	b	.LBB18_8
.LBB18_7:
	add	r9, r6, #4
.LBB18_8:
	ldr	r0, [r6, #12]
	cmp	r9, r0
	beq	.LBB18_14
@ %bb.9:
	mov	r0, r9
	bl	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base
	mov	r8, r0
.LBB18_10:
	ldr	r0, [r8, #16]
	ldr	r1, [r11]
	ldr	r5, [r0, #-12]
	ldr	r4, [r1, #-12]
	cmp	r4, r5
	mov	r2, r5
	movlo	r2, r4
	cmp	r2, #0
	beq	.LBB18_13
@ %bb.11:
	bl	memcmp
	cmp	r0, #0
	subeq	r0, r5, r4
	cmn	r0, #1
	ble	.LBB18_14
.LBB18_12:
	mov	r9, #0
	b	.LBB18_15
.LBB18_13:
	sub	r0, r5, r4
	cmn	r0, #1
	bgt	.LBB18_12
.LBB18_14:
	mov	r8, #0
.LBB18_15:
	strd	r8, r9, [r10]
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.Lfunc_end18:
	.size	_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs, .Lfunc_end18-_ZNSt8_Rb_treeISsSsSt9_IdentityISsESt4lessISsESaISsEE24_M_get_insert_unique_posERKSs
	.fnend
                                        @ -- End function
	.section	.text._ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE,"axG",%progbits,_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE,comdat
	.weak	_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE @ -- Begin function _ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE
	.p2align	2
	.type	_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE,%function
	.code	32                              @ @_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE
_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE:
.Lfunc_begin11:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#188
	sub	sp, sp, #188
	add	r9, sp, #8
	str	r0, [sp]                        @ 4-byte Spill
	mov	r6, r1
	mov	r0, r9
	bl	_ZNSt19basic_ostringstreamIcSt11char_traitsIcESaIcEEC1Ev
	ldr	r0, [sp, #8]
	ldrb	r1, [r6, #4]
	strb	r1, [sp, #4]
	ldr	r0, [r0, #-12]
	add	r0, r9, r0
	ldr	r0, [r0, #8]
	cmp	r0, #0
	beq	.LBB19_2
@ %bb.1:
.Ltmp192:
	add	r0, sp, #8
	add	r1, sp, #4
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp193:
	b	.LBB19_3
.LBB19_2:
.Ltmp194:
	add	r0, sp, #8
	bl	_ZNSo3putEc
.Ltmp195:
.LBB19_3:
	ldr	r0, [r6]
	ldr	r5, [r0]
	ldr	r7, [r5, #-12]
	cmp	r7, #0
	beq	.LBB19_13
@ %bb.4:
	add	r8, r9, #8
	add	r11, sp, #8
	add	r10, sp, #4
	b	.LBB19_7
.LBB19_5:                               @   in Loop: Header=BB19_7 Depth=1
.Ltmp202:
	mov	r0, r11
	mov	r1, r4
	bl	_ZNSo3putEc
.Ltmp203:
.LBB19_6:                               @   in Loop: Header=BB19_7 Depth=1
	subs	r7, r7, #1
	add	r5, r5, #1
	beq	.LBB19_13
.LBB19_7:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r0, [r6, #4]
	ldrb	r4, [r5]
	ldrb	r1, [r6, #5]
	cmp	r4, r0
	cmpne	r4, r1
	bne	.LBB19_11
@ %bb.8:                                @   in Loop: Header=BB19_7 Depth=1
	ldr	r0, [sp, #8]
	strb	r1, [sp, #4]
	ldr	r0, [r0, #-12]
	ldr	r0, [r8, r0]
	cmp	r0, #0
	beq	.LBB19_10
@ %bb.9:                                @   in Loop: Header=BB19_7 Depth=1
.Ltmp196:
	mov	r0, r11
	mov	r1, r10
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp197:
	b	.LBB19_11
.LBB19_10:                              @   in Loop: Header=BB19_7 Depth=1
.Ltmp198:
	mov	r0, r11
	bl	_ZNSo3putEc
.Ltmp199:
.LBB19_11:                              @   in Loop: Header=BB19_7 Depth=1
	ldr	r0, [sp, #8]
	strb	r4, [sp, #4]
	ldr	r0, [r0, #-12]
	ldr	r0, [r8, r0]
	cmp	r0, #0
	beq	.LBB19_5
@ %bb.12:                               @   in Loop: Header=BB19_7 Depth=1
.Ltmp200:
	mov	r0, r11
	mov	r1, r10
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp201:
	b	.LBB19_6
.LBB19_13:
	ldr	r0, [sp, #8]
	ldrb	r1, [r6, #4]
	strb	r1, [sp, #4]
	ldr	r0, [r0, #-12]
	add	r0, r9, r0
	ldr	r0, [r0, #8]
	cmp	r0, #0
	beq	.LBB19_15
@ %bb.14:
.Ltmp205:
	add	r0, sp, #8
	add	r1, sp, #4
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp206:
	b	.LBB19_16
.LBB19_15:
.Ltmp207:
	add	r0, sp, #8
	bl	_ZNSo3putEc
.Ltmp208:
.LBB19_16:
.Ltmp210:
	add	r1, r9, #4
	add	r0, sp, #4
	bl	_ZNKSt15basic_stringbufIcSt11char_traitsIcESaIcEE3strEv
.Ltmp211:
@ %bb.17:
	ldr	r1, [sp, #4]
	ldr	r2, [r1, #-12]
.Ltmp213:
	ldr	r0, [sp]                        @ 4-byte Reload
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp214:
@ %bb.18:
	ldr	r1, [sp, #4]
	mov	r5, r0
	ldr	r4, .LCPI19_0
	sub	r0, r1, #12
.LPC19_0:
	ldr	r4, [pc, r4]
	cmp	r0, r4
	bne	.LBB19_21
.LBB19_19:
	ldr	r0, .LCPI19_2
.LPC19_2:
	ldr	r0, [pc, r0]
	ldr	r1, [r0]
	str	r1, [sp, #8]
	ldr	r0, [r0, #12]
	ldr	r1, [r1, #-12]
	str	r0, [r9, r1]
	ldr	r0, .LCPI19_3
.LPC19_3:
	ldr	r0, [pc, r0]
	ldr	r1, [sp, #48]
	add	r0, r0, #8
	str	r0, [sp, #12]
	sub	r0, r1, #12
	cmp	r0, r4
	bne	.LBB19_23
.LBB19_20:
	ldr	r0, .LCPI19_5
.LPC19_5:
	ldr	r0, [pc, r0]
	add	r0, r0, #8
	str	r0, [sp, #12]
	add	r0, r9, #32
	bl	_ZNSt6localeD1Ev
	add	r0, r9, #44
	bl	_ZNSt8ios_baseD2Ev
	mov	r0, r5
	add	sp, sp, #188
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB19_21:
	ldr	r2, .LCPI19_1
	sub	r1, r1, #4
.LPC19_1:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB19_25
@ %bb.22:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB19_28
.LBB19_23:
	ldr	r2, .LCPI19_4
	sub	r1, r1, #4
.LPC19_4:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB19_30
@ %bb.24:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB19_33
.LBB19_25:
	dmb	ish
.LBB19_26:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB19_26
@ %bb.27:
	dmb	ish
.LBB19_28:
	cmp	r2, #0
	bgt	.LBB19_19
@ %bb.29:
	bl	_ZdlPv
	b	.LBB19_19
.LBB19_30:
	dmb	ish
.LBB19_31:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB19_31
@ %bb.32:
	dmb	ish
.LBB19_33:
	cmp	r2, #0
	bgt	.LBB19_20
@ %bb.34:
	bl	_ZdlPv
	b	.LBB19_20
.LBB19_35:
.Ltmp215:
	add	r0, sp, #4
	bl	_ZNSsD2Ev
	b	.LBB19_39
.LBB19_36:
.Ltmp212:
	b	.LBB19_39
.LBB19_37:
.Ltmp209:
	b	.LBB19_39
.LBB19_38:
.Ltmp204:
.LBB19_39:
	add	r0, sp, #8
	bl	_ZNSt19basic_ostringstreamIcSt11char_traitsIcESaIcEED1Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.40:
.LCPI19_0:
.Ltmp286:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC19_0+8)-.Ltmp286)
.LCPI19_1:
.Ltmp287:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC19_1+8)-.Ltmp287)
.LCPI19_2:
.Ltmp288:
	.long	_ZTTSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE(GOT_PREL)-((.LPC19_2+8)-.Ltmp288)
.LCPI19_3:
.Ltmp289:
	.long	_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE(GOT_PREL)-((.LPC19_3+8)-.Ltmp289)
.LCPI19_4:
.Ltmp290:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC19_4+8)-.Ltmp290)
.LCPI19_5:
.Ltmp291:
	.long	_ZTVSt15basic_streambufIcSt11char_traitsIcEE(GOT_PREL)-((.LPC19_5+8)-.Ltmp291)
.Lfunc_end19:
	.size	_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE, .Lfunc_end19-_ZNSt8__detaillsIcSt11char_traitsIcERKSsEERSt13basic_ostreamIT_T0_ES9_RKNS_14_Quoted_stringIT1_S6_EE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table19:
.Lexception11:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end11-.Lcst_begin11
.Lcst_begin11:
	.uleb128 .Lfunc_begin11-.Lfunc_begin11  @ >> Call Site 1 <<
	.uleb128 .Ltmp192-.Lfunc_begin11        @   Call between .Lfunc_begin11 and .Ltmp192
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp192-.Lfunc_begin11        @ >> Call Site 2 <<
	.uleb128 .Ltmp195-.Ltmp192              @   Call between .Ltmp192 and .Ltmp195
	.uleb128 .Ltmp209-.Lfunc_begin11        @     jumps to .Ltmp209
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp202-.Lfunc_begin11        @ >> Call Site 3 <<
	.uleb128 .Ltmp201-.Ltmp202              @   Call between .Ltmp202 and .Ltmp201
	.uleb128 .Ltmp204-.Lfunc_begin11        @     jumps to .Ltmp204
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp205-.Lfunc_begin11        @ >> Call Site 4 <<
	.uleb128 .Ltmp208-.Ltmp205              @   Call between .Ltmp205 and .Ltmp208
	.uleb128 .Ltmp209-.Lfunc_begin11        @     jumps to .Ltmp209
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp210-.Lfunc_begin11        @ >> Call Site 5 <<
	.uleb128 .Ltmp211-.Ltmp210              @   Call between .Ltmp210 and .Ltmp211
	.uleb128 .Ltmp212-.Lfunc_begin11        @     jumps to .Ltmp212
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp213-.Lfunc_begin11        @ >> Call Site 6 <<
	.uleb128 .Ltmp214-.Ltmp213              @   Call between .Ltmp213 and .Ltmp214
	.uleb128 .Ltmp215-.Lfunc_begin11        @     jumps to .Ltmp215
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp214-.Lfunc_begin11        @ >> Call Site 7 <<
	.uleb128 .Lfunc_end19-.Ltmp214          @   Call between .Ltmp214 and .Lfunc_end19
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end11:
	.p2align	2
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"old"
	.size	.L.str, 4

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"a"
	.size	.L.str.1, 2

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"b"
	.size	.L.str.2, 2

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"f.txt"
	.size	.L.str.3, 6

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"text"
	.size	.L.str.4, 5

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"a/../x"
	.size	.L.str.5, 7

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"a/f.txt"
	.size	.L.str.6, 8

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"no"
	.size	.L.str.7, 3

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"basic_string::_S_create"
	.size	.L.str.8, 24

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"basic_string::substr"
	.size	.L.str.10, 21

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"%s: __pos (which is %zu) > this->size() (which is %zu)"
	.size	.L.str.11, 55

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"basic_string::basic_string"
	.size	.L.str.12, 27

	.section	".linker-options","e",%llvm_linker_options
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym __cxa_end_cleanup
	.addrsig_sym _ZSt4cout
	.addrsig_sym _ZTINSt10filesystem16filesystem_errorE
	.addrsig_sym _ZNSs4_Rep20_S_empty_rep_storageE
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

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
	.file	"folders_cpp.cpp"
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
	.pad	#908
	sub	sp, sp, #908
	add	r0, sp, #424
	bl	_ZNSt10filesystem19temp_directory_pathB5cxx11Ev
.Ltmp0:
	ldr	r1, .LCPI0_194
	add	r0, sp, #128
	mov	r2, #2
.LPC0_0:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE
.Ltmp1:
	b	.LBB0_5
	.p2align	2
@ %bb.1:
.LCPI0_194:
	.long	.L.str-(.LPC0_0+8)
	.p2align	2
@ %bb.2:
.LCPI0_195:
.Ltmp1027:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_1+8)-.Ltmp1027)
	.p2align	2
@ %bb.3:
.LCPI0_196:
	.long	.L.str.1-(.LPC0_2+8)
	.p2align	2
@ %bb.4:
.LCPI0_197:
	.long	.L.str.2-(.LPC0_3+8)
	.p2align	2
.LBB0_5:
.Ltmp3:
	add	r4, sp, #424
	add	r0, sp, #396
	mov	r1, r4
	bl	_ZNSt10filesystem7__cxx114pathC2ERKS1_
.Ltmp4:
@ %bb.6:
.Ltmp6:
	add	r5, sp, #128
	add	r0, sp, #396
	mov	r1, r5
	bl	_ZNSt10filesystem7__cxx114pathdVERKS1_
.Ltmp7:
@ %bb.7:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_9
@ %bb.8:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_9:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_11
@ %bb.10:
	bl	_ZdlPv
.LBB0_11:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_13
@ %bb.12:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_13:
	ldr	r0, [sp, #424]
	add	r1, r4, #8
	mov	r5, #0
	cmp	r0, r1
	str	r5, [sp, #448]
	beq	.LBB0_15
@ %bb.14:
	bl	_ZdlPv
.LBB0_15:
	str	r5, [sp, #388]
	bl	_ZNSt3_V215system_categoryEv
	str	r0, [sp, #392]
.Ltmp9:
	add	r0, sp, #396
	bl	_ZNSt10filesystem10remove_allERKNS_7__cxx114pathE
.Ltmp10:
@ %bb.16:
.Ltmp11:
	add	r0, sp, #424
	add	r1, sp, #396
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp12:
@ %bb.17:
	ldrb	r0, [sp, #424]
	subs	r1, r0, #255
	movwne	r1, #1
	cmp	r0, #0
	movwne	r0, #1
	and	r1, r0, r1
.Ltmp13:
	ldr	r0, .LCPI0_195
.LPC0_1:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp14:
@ %bb.18:
.Ltmp15:
	mov	r4, r0
	add	r0, sp, #396
	bl	_ZNSt10filesystem16create_directoryERKNS_7__cxx114pathE
	mov	r1, r0
.Ltmp16:
@ %bb.19:
.Ltmp17:
	mov	r0, r4
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp18:
@ %bb.20:
.Ltmp19:
	mov	r4, r0
	add	r0, sp, #396
	bl	_ZNSt10filesystem16create_directoryERKNS_7__cxx114pathE
	mov	r1, r0
.Ltmp20:
@ %bb.21:
.Ltmp21:
	mov	r0, r4
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp22:
@ %bb.22:
.Ltmp23:
	ldr	r1, .LCPI0_196
	mov	r5, r0
	add	r0, sp, #128
	mov	r2, #2
.LPC0_2:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
.Ltmp24:
@ %bb.23:
.Ltmp26:
	add	r0, sp, #424
	add	r1, sp, #396
	bl	_ZNSt10filesystem7__cxx114pathC2ERKS1_
.Ltmp27:
@ %bb.24:
.Ltmp29:
	add	r4, sp, #128
	add	r0, sp, #424
	mov	r1, r4
	bl	_ZNSt10filesystem7__cxx114pathdVERKS1_
.Ltmp30:
@ %bb.25:
.Ltmp32:
	add	r6, sp, #424
	mov	r0, r6
	bl	_ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathE
	mov	r1, r0
.Ltmp33:
@ %bb.26:
.Ltmp34:
	mov	r0, r5
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp35:
@ %bb.27:
.Ltmp36:
	ldr	r1, .LCPI0_197
	mov	r2, #1
.LPC0_3:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp37:
@ %bb.28:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_30
@ %bb.29:
	add	r0, r6, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_30:
	mov	r0, #0
	add	r1, r6, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_32
@ %bb.31:
	bl	_ZdlPv
.LBB0_32:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_34
@ %bb.33:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_34:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_36
@ %bb.35:
	bl	_ZdlPv
.LBB0_36:
.Ltmp39:
	add	r0, sp, #396
	bl	_ZNSt10filesystem12current_pathERKNS_7__cxx114pathE
.Ltmp40:
@ %bb.37:
.Ltmp41:
	add	r0, sp, #424
	bl	_ZNSt10filesystem12current_pathB5cxx11Ev
.Ltmp42:
@ %bb.38:
.Ltmp44:
	ldr	r0, .LCPI0_198
	add	r4, sp, #424
	mov	r1, r4
.LPC0_4:
	ldr	r0, [pc, r0]
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp45:
@ %bb.39:
.Ltmp47:
	ldr	r1, .LCPI0_199
	mov	r7, r0
	add	r0, sp, #96
	mov	r2, #2
.LPC0_5:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp48:
@ %bb.40:
.Ltmp50:
	add	r5, sp, #96
	add	r0, sp, #128
	mov	r1, r5
	bl	_ZNSt10filesystem8absoluteERKNS_7__cxx114pathE
.Ltmp51:
@ %bb.41:
.Ltmp53:
	add	r6, sp, #128
	mov	r0, r7
	mov	r1, r6
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp54:
@ %bb.42:
.Ltmp55:
	ldr	r1, .LCPI0_200
	mov	r2, #1
.LPC0_6:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp56:
@ %bb.43:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_45
@ %bb.44:
	add	r0, r6, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_45:
	mov	r0, #0
	add	r1, r6, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_47
@ %bb.46:
	bl	_ZdlPv
.LBB0_47:
	ldr	r1, [sp, #120]
	cmp	r1, #0
	beq	.LBB0_49
@ %bb.48:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_49:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #120]
	ldr	r0, [sp, #96]
	cmp	r0, r1
	beq	.LBB0_51
@ %bb.50:
	bl	_ZdlPv
.LBB0_51:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_53
@ %bb.52:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_53:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_55
@ %bb.54:
	bl	_ZdlPv
.LBB0_55:
.Ltmp58:
	ldr	r1, .LCPI0_201
	add	r4, sp, #128
	mov	r2, #2
.LPC0_7:
	add	r1, pc, r1
	mov	r0, r4
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp59:
@ %bb.56:
	movw	r0, #25960
	add	r5, sp, #348
	movt	r0, #27756
	ldr	r1, [sp, #128]
	str	r0, [sp, #368]
	mov	r0, #111
	strh	r0, [r5, #24]
	mov	r0, #5
	str	r0, [sp, #364]
	add	r0, sp, #360
	add	r6, r0, #8
	str	r6, [sp, #360]
.Ltmp61:
	add	r0, sp, #424
	mov	r2, #16
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode
.Ltmp62:
@ %bb.57:
	ldr	r1, [sp, #360]
	ldr	r2, [sp, #364]
.Ltmp64:
	add	r0, sp, #424
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp65:
@ %bb.58:
	add	r0, sp, #424
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	ldr	r0, [sp, #360]
	cmp	r0, r6
	beq	.LBB0_60
@ %bb.59:
	bl	_ZdlPv
.LBB0_60:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_62
@ %bb.61:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_62:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_64
@ %bb.63:
	bl	_ZdlPv
.LBB0_64:
.Ltmp67:
	ldr	r1, .LCPI0_202
	add	r4, sp, #128
	mov	r2, #2
.LPC0_8:
	add	r1, pc, r1
	mov	r0, r4
	bl	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp68:
@ %bb.65:
	movw	r0, #30580
	ldr	r1, [sp, #128]
	movt	r0, #29807
	str	r0, [sp, #344]
	movw	r0, #28535
	strh	r0, [r5]
	mov	r0, #0
	strb	r0, [sp, #350]
	mov	r0, #6
	str	r0, [sp, #340]
	add	r0, sp, #336
	add	r5, r0, #8
	str	r5, [sp, #336]
.Ltmp70:
	add	r0, sp, #424
	mov	r2, #16
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode
.Ltmp71:
@ %bb.66:
	ldr	r1, [sp, #336]
	ldr	r2, [sp, #340]
.Ltmp73:
	add	r0, sp, #424
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp74:
@ %bb.67:
	add	r0, sp, #424
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	ldr	r0, [sp, #336]
	cmp	r0, r5
	beq	.LBB0_69
@ %bb.68:
	bl	_ZdlPv
.LBB0_69:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_71
@ %bb.70:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_71:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_73
@ %bb.72:
	bl	_ZdlPv
.LBB0_73:
.Ltmp76:
	ldr	r1, .LCPI0_203
	add	r4, sp, #128
	mov	r2, #2
.LPC0_9:
	add	r1, pc, r1
	mov	r0, r4
	bl	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp77:
@ %bb.74:
	mov	r0, #0
	ldr	r1, [sp, #128]
	strb	r0, [sp, #320]
	str	r0, [sp, #316]
	add	r0, sp, #312
	add	r5, r0, #8
	str	r5, [sp, #312]
.Ltmp79:
	add	r0, sp, #424
	mov	r2, #16
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode
.Ltmp80:
@ %bb.75:
	ldr	r1, [sp, #312]
	ldr	r2, [sp, #316]
.Ltmp82:
	add	r0, sp, #424
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp83:
@ %bb.76:
	add	r0, sp, #424
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	ldr	r0, [sp, #312]
	cmp	r0, r5
	beq	.LBB0_78
@ %bb.77:
	bl	_ZdlPv
.LBB0_78:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_80
@ %bb.79:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_80:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_82
@ %bb.81:
	bl	_ZdlPv
.LBB0_82:
.Ltmp85:
	ldr	r1, .LCPI0_204
	add	r0, sp, #424
	mov	r2, #2
.LPC0_10:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp86:
@ %bb.83:
.Ltmp88:
	ldr	r1, .LCPI0_205
	add	r0, sp, #128
	mov	r2, #2
.LPC0_11:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp89:
@ %bb.84:
.Ltmp91:
	add	r4, sp, #424
	add	r5, sp, #128
	mov	r0, r4
	mov	r1, r5
	bl	_ZNSt10filesystem14create_symlinkERKNS_7__cxx114pathES3_
.Ltmp92:
@ %bb.85:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_87
@ %bb.86:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_87:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_89
@ %bb.88:
	bl	_ZdlPv
.LBB0_89:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_91
@ %bb.90:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_91:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_93
@ %bb.92:
	bl	_ZdlPv
.LBB0_93:
.Ltmp94:
	ldr	r1, .LCPI0_206
	add	r0, sp, #424
	mov	r2, #2
.LPC0_12:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp95:
@ %bb.94:
.Ltmp97:
	ldr	r1, .LCPI0_207
	add	r0, sp, #128
	mov	r2, #2
.LPC0_13:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
.Ltmp98:
@ %bb.95:
.Ltmp100:
	add	r4, sp, #424
	add	r5, sp, #128
	mov	r0, r4
	mov	r1, r5
	bl	_ZNSt10filesystem24create_directory_symlinkERKNS_7__cxx114pathES3_
.Ltmp101:
@ %bb.96:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_98
@ %bb.97:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_98:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_100
@ %bb.99:
	bl	_ZdlPv
.LBB0_100:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_102
@ %bb.101:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_102:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_104
@ %bb.103:
	bl	_ZdlPv
.LBB0_104:
.Ltmp103:
	ldr	r1, .LCPI0_208
	add	r0, sp, #424
	mov	r2, #2
.LPC0_14:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp104:
@ %bb.105:
.Ltmp106:
	ldr	r1, .LCPI0_209
	add	r0, sp, #128
	mov	r2, #2
.LPC0_15:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp107:
@ %bb.106:
.Ltmp109:
	add	r4, sp, #424
	add	r5, sp, #128
	mov	r0, r4
	mov	r1, r5
	bl	_ZNSt10filesystem14create_symlinkERKNS_7__cxx114pathES3_
.Ltmp110:
@ %bb.107:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_109
@ %bb.108:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_109:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_111
@ %bb.110:
	bl	_ZdlPv
.LBB0_111:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_113
@ %bb.112:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_113:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_115
@ %bb.114:
	bl	_ZdlPv
.LBB0_115:
.Ltmp112:
	ldr	r1, .LCPI0_210
	add	r0, sp, #424
	mov	r2, #2
.LPC0_16:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp113:
@ %bb.116:
.Ltmp115:
	ldr	r1, .LCPI0_211
	add	r0, sp, #128
	mov	r2, #2
.LPC0_17:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp116:
@ %bb.117:
.Ltmp118:
	add	r4, sp, #424
	add	r5, sp, #128
	mov	r0, r4
	mov	r1, r5
	bl	_ZNSt10filesystem16create_hard_linkERKNS_7__cxx114pathES3_
.Ltmp119:
@ %bb.118:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_120
@ %bb.119:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_120:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_122
@ %bb.121:
	bl	_ZdlPv
.LBB0_122:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_124
@ %bb.123:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_124:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_126
@ %bb.125:
	bl	_ZdlPv
.LBB0_126:
.Ltmp121:
	ldr	r1, .LCPI0_212
	add	r0, sp, #424
	mov	r2, #2
.LPC0_18:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp122:
@ %bb.127:
.Ltmp124:
	add	r4, sp, #424
	mov	r1, #0
	mov	r0, r4
	bl	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
.Ltmp125:
@ %bb.128:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_130
@ %bb.129:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_130:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_132
@ %bb.131:
	bl	_ZdlPv
.LBB0_132:
	ldr	r0, .LCPI0_213
.LPC0_19:
	add	r0, pc, r0
	bl	puts
.Ltmp127:
	ldr	r1, .LCPI0_214
	add	r0, sp, #424
	mov	r2, #2
.LPC0_20:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp128:
@ %bb.133:
.Ltmp130:
	add	r4, sp, #424
	mov	r1, #1
	mov	r0, r4
	bl	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
.Ltmp131:
@ %bb.134:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_136
@ %bb.135:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_136:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_138
@ %bb.137:
	bl	_ZdlPv
.LBB0_138:
.Ltmp133:
	ldr	r1, .LCPI0_215
	add	r0, sp, #424
	mov	r2, #2
.LPC0_21:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp134:
@ %bb.139:
.Ltmp136:
	add	r8, sp, #424
	add	r0, sp, #848
	mov	r1, r8
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp137:
@ %bb.140:
	add	lr, sp, #768
	ldrsb	r7, [lr, #80]
.Ltmp139:
	ldr	r1, .LCPI0_216
	add	r0, sp, #128
	mov	r2, #2
.LPC0_22:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp140:
@ %bb.141:
.Ltmp142:
	add	r9, sp, #128
	add	r0, sp, #820
	mov	r1, r9
	bl	_ZNSt10filesystem14symlink_statusERKNS_7__cxx114pathE
.Ltmp143:
@ %bb.142:
	add	lr, sp, #768
	ldrsb	r4, [lr, #52]
.Ltmp145:
	ldr	r1, .LCPI0_217
	add	r0, sp, #96
	mov	r2, #2
.LPC0_23:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp146:
@ %bb.143:
.Ltmp148:
	add	r10, sp, #96
	add	r0, sp, #784
	mov	r1, r10
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp149:
@ %bb.144:
	add	lr, sp, #768
	ldrsb	r5, [lr, #16]
.Ltmp151:
	ldr	r1, .LCPI0_218
	add	r0, sp, #876
	mov	r2, #2
.LPC0_24:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp152:
@ %bb.145:
.Ltmp154:
	add	r6, sp, #876
	add	r0, sp, #756
	mov	r1, r6
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp155:
@ %bb.146:
	add	lr, sp, #512
	mov	r1, r7
	mov	r2, r4
	mov	r3, r5
	ldrsb	r0, [lr, #244]
	str	r0, [sp]
	ldr	r0, .LCPI0_219
.LPC0_25:
	add	r0, pc, r0
	bl	printf
	ldr	r1, [sp, #900]
	cmp	r1, #0
	beq	.LBB0_148
@ %bb.147:
	add	r0, r6, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_148:
	mov	r0, #0
	add	r1, r6, #8
	str	r0, [sp, #900]
	ldr	r0, [sp, #876]
	cmp	r0, r1
	beq	.LBB0_150
@ %bb.149:
	bl	_ZdlPv
.LBB0_150:
	ldr	r1, [sp, #120]
	cmp	r1, #0
	beq	.LBB0_152
@ %bb.151:
	add	r0, r10, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_152:
	mov	r0, #0
	add	r1, r10, #8
	str	r0, [sp, #120]
	ldr	r0, [sp, #96]
	cmp	r0, r1
	beq	.LBB0_154
@ %bb.153:
	bl	_ZdlPv
.LBB0_154:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_156
@ %bb.155:
	add	r0, r9, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_156:
	mov	r0, #0
	add	r1, r9, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_158
@ %bb.157:
	bl	_ZdlPv
.LBB0_158:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_160
@ %bb.159:
	add	r0, r8, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_160:
	mov	r0, #0
	add	r1, r8, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_162
@ %bb.161:
	bl	_ZdlPv
.LBB0_162:
.Ltmp157:
	ldr	r1, .LCPI0_220
	add	r0, sp, #424
	mov	r2, #2
.LPC0_26:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
.Ltmp158:
@ %bb.163:
.Ltmp160:
	add	r0, sp, #424
	bl	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathE
.Ltmp161:
@ %bb.164:
.Ltmp163:
	mov	r11, r1
	ldr	r1, .LCPI0_221
	mov	r7, r0
	add	r0, sp, #128
.LPC0_27:
	add	r1, pc, r1
	mov	r2, #2
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp164:
@ %bb.165:
.Ltmp166:
	add	r0, sp, #128
	bl	_ZNSt10filesystem15hard_link_countERKNS_7__cxx114pathE
.Ltmp167:
@ %bb.166:
.Ltmp169:
	mov	r4, r1
	ldr	r1, .LCPI0_222
	mov	r6, r0
	add	r0, sp, #96
.LPC0_28:
	add	r1, pc, r1
	mov	r2, #2
	bl	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp170:
@ %bb.167:
.Ltmp172:
	add	r0, sp, #96
	bl	_ZNSt10filesystem8is_emptyERKNS_7__cxx114pathE
.Ltmp173:
@ %bb.168:
.Ltmp175:
	ldr	r1, .LCPI0_223
	mov	r8, r0
	add	r0, sp, #876
	mov	r2, #2
.LPC0_29:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
.Ltmp176:
@ %bb.169:
.Ltmp178:
	add	r5, sp, #876
	mov	r0, r5
	bl	_ZNSt10filesystem8is_emptyERKNS_7__cxx114pathE
.Ltmp179:
@ %bb.170:
.Ltmp181:
	ldr	r1, .LCPI0_224
	mov	r10, r0
	add	r0, sp, #848
	mov	r2, #2
.LPC0_30:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp182:
@ %bb.171:
.Ltmp184:
	add	r9, sp, #848
	mov	r0, r9
	bl	_ZNSt10filesystem8is_emptyERKNS_7__cxx114pathE
.Ltmp185:
@ %bb.172:
	str	r6, [sp]
	mov	r2, r7
	stmib	sp, {r4, r8, r10}
	mov	r3, r11
	str	r0, [sp, #16]
	ldr	r0, .LCPI0_225
.LPC0_31:
	add	r0, pc, r0
	bl	printf
	ldr	r1, [sp, #872]
	cmp	r1, #0
	beq	.LBB0_174
@ %bb.173:
	add	r0, r9, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_174:
	mov	r0, #0
	add	r1, r9, #8
	str	r0, [sp, #872]
	add	r4, sp, #424
	ldr	r0, [sp, #848]
	add	r6, sp, #128
	add	r7, sp, #96
	cmp	r0, r1
	beq	.LBB0_176
@ %bb.175:
	bl	_ZdlPv
.LBB0_176:
	ldr	r1, [sp, #900]
	cmp	r1, #0
	beq	.LBB0_178
@ %bb.177:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_178:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #900]
	ldr	r0, [sp, #876]
	cmp	r0, r1
	beq	.LBB0_180
@ %bb.179:
	bl	_ZdlPv
.LBB0_180:
	ldr	r1, [sp, #120]
	cmp	r1, #0
	beq	.LBB0_182
@ %bb.181:
	add	r0, r7, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_182:
	mov	r0, #0
	add	r1, r7, #8
	str	r0, [sp, #120]
	ldr	r0, [sp, #96]
	cmp	r0, r1
	beq	.LBB0_184
@ %bb.183:
	bl	_ZdlPv
.LBB0_184:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_186
@ %bb.185:
	add	r0, r6, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_186:
	mov	r0, #0
	add	r1, r6, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_188
@ %bb.187:
	bl	_ZdlPv
.LBB0_188:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_190
@ %bb.189:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_190:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_192
@ %bb.191:
	bl	_ZdlPv
.LBB0_192:
.Ltmp187:
	ldr	r1, .LCPI0_226
	add	r0, sp, #128
	mov	r2, #2
.LPC0_32:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
.Ltmp188:
@ %bb.193:
.Ltmp190:
	add	r9, sp, #128
	add	r0, sp, #424
	mov	r1, r9
	bl	_ZNSt10filesystem12read_symlinkERKNS_7__cxx114pathE
.Ltmp191:
@ %bb.194:
.Ltmp193:
	ldr	r0, .LCPI0_227
	add	r1, sp, #424
.LPC0_33:
	ldr	r0, [pc, r0]
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp194:
@ %bb.195:
.Ltmp196:
	ldr	r1, .LCPI0_228
	mov	r4, r0
	add	r0, sp, #96
	mov	r2, #2
.LPC0_34:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp197:
@ %bb.196:
.Ltmp199:
	ldr	r1, .LCPI0_229
	add	r0, sp, #876
	mov	r2, #2
.LPC0_35:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp200:
@ %bb.197:
.Ltmp202:
	add	r10, sp, #96
	add	r11, sp, #876
	mov	r0, r10
	mov	r1, r11
	bl	_ZNSt10filesystem10equivalentERKNS_7__cxx114pathES3_
	mov	r1, r0
.Ltmp203:
@ %bb.198:
.Ltmp204:
	mov	r0, r4
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp205:
@ %bb.199:
.Ltmp207:
	ldr	r1, .LCPI0_230
	mov	r6, r0
	add	r0, sp, #848
	mov	r2, #2
.LPC0_36:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp208:
@ %bb.200:
.Ltmp210:
	ldr	r1, .LCPI0_231
	add	r0, sp, #820
	mov	r2, #2
.LPC0_37:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
.Ltmp211:
@ %bb.201:
.Ltmp213:
	add	r4, sp, #848
	add	r5, sp, #820
	mov	r0, r4
	mov	r1, r5
	bl	_ZNSt10filesystem10equivalentERKNS_7__cxx114pathES3_
	mov	r1, r0
.Ltmp214:
@ %bb.202:
.Ltmp215:
	mov	r0, r6
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp216:
@ %bb.203:
.Ltmp218:
	ldr	r1, .LCPI0_232
	mov	r8, r0
	add	r0, sp, #784
	mov	r2, #2
.LPC0_38:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp219:
@ %bb.204:
.Ltmp221:
	ldr	r1, .LCPI0_233
	add	r0, sp, #756
	mov	r2, #2
.LPC0_39:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp222:
@ %bb.205:
	add	r6, sp, #784
	add	r7, sp, #756
	add	r2, sp, #388
	mov	r0, r6
	mov	r1, r7
	bl	_ZNSt10filesystem10equivalentERKNS_7__cxx114pathES3_RSt10error_code
	mov	r1, r0
.Ltmp224:
	mov	r0, r8
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp225:
@ %bb.206:
	ldr	r1, [sp, #388]
.Ltmp226:
	bl	_ZNSolsEi
.Ltmp227:
@ %bb.207:
.Ltmp228:
	ldr	r1, .LCPI0_234
	mov	r2, #1
.LPC0_40:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp229:
@ %bb.208:
	ldr	r1, [sp, #780]
	cmp	r1, #0
	beq	.LBB0_210
@ %bb.209:
	add	r0, r7, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_210:
	mov	r0, #0
	add	r1, r7, #8
	str	r0, [sp, #780]
	ldr	r0, [sp, #756]
	cmp	r0, r1
	beq	.LBB0_212
@ %bb.211:
	bl	_ZdlPv
.LBB0_212:
	ldr	r1, [sp, #808]
	cmp	r1, #0
	beq	.LBB0_214
@ %bb.213:
	add	r0, r6, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_214:
	mov	r0, #0
	add	r1, r6, #8
	str	r0, [sp, #808]
	ldr	r0, [sp, #784]
	cmp	r0, r1
	beq	.LBB0_216
@ %bb.215:
	bl	_ZdlPv
.LBB0_216:
	ldr	r1, [sp, #844]
	cmp	r1, #0
	beq	.LBB0_218
@ %bb.217:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_218:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #844]
	ldr	r0, [sp, #820]
	cmp	r0, r1
	beq	.LBB0_220
@ %bb.219:
	bl	_ZdlPv
.LBB0_220:
	ldr	r1, [sp, #872]
	cmp	r1, #0
	beq	.LBB0_222
@ %bb.221:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_222:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #872]
	ldr	r0, [sp, #848]
	cmp	r0, r1
	beq	.LBB0_224
@ %bb.223:
	bl	_ZdlPv
.LBB0_224:
	ldr	r1, [sp, #900]
	add	r4, sp, #424
	cmp	r1, #0
	beq	.LBB0_226
@ %bb.225:
	add	r0, r11, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_226:
	mov	r0, #0
	add	r1, r11, #8
	str	r0, [sp, #900]
	ldr	r0, [sp, #876]
	cmp	r0, r1
	beq	.LBB0_228
@ %bb.227:
	bl	_ZdlPv
.LBB0_228:
	ldr	r1, [sp, #120]
	cmp	r1, #0
	beq	.LBB0_230
@ %bb.229:
	add	r0, r10, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_230:
	mov	r0, #0
	add	r1, r10, #8
	str	r0, [sp, #120]
	ldr	r0, [sp, #96]
	cmp	r0, r1
	beq	.LBB0_232
@ %bb.231:
	bl	_ZdlPv
.LBB0_232:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_234
@ %bb.233:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_234:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_236
@ %bb.235:
	bl	_ZdlPv
.LBB0_236:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_238
@ %bb.237:
	add	r0, r9, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_238:
	mov	r0, #0
	add	r1, r9, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_240
@ %bb.239:
	bl	_ZdlPv
.LBB0_240:
.Ltmp231:
	ldr	r1, .LCPI0_235
	add	r0, sp, #128
	mov	r2, #2
.LPC0_41:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE
.Ltmp232:
@ %bb.241:
.Ltmp234:
	add	r0, sp, #424
	add	r1, sp, #128
	bl	_ZNSt10filesystem9canonicalERKNS_7__cxx114pathE
.Ltmp235:
@ %bb.242:
.Ltmp237:
	ldr	r0, .LCPI0_236
	add	r1, sp, #424
.LPC0_42:
	ldr	r0, [pc, r0]
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp238:
@ %bb.243:
.Ltmp240:
	ldr	r1, .LCPI0_237
	mov	r4, r0
	add	r0, sp, #876
	mov	r2, #2
.LPC0_43:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
.Ltmp241:
@ %bb.244:
.Ltmp243:
	add	r0, sp, #96
	add	r1, sp, #876
	bl	_ZNSt10filesystem16weakly_canonicalERKNS_7__cxx114pathE
.Ltmp244:
@ %bb.245:
.Ltmp246:
	add	r11, sp, #96
	mov	r0, r4
	mov	r1, r11
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp247:
@ %bb.246:
.Ltmp249:
	ldr	r1, .LCPI0_238
	mov	r7, r0
	add	r0, sp, #820
	mov	r2, #2
.LPC0_44:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
.Ltmp250:
@ %bb.247:
.Ltmp252:
	ldr	r1, .LCPI0_239
	add	r0, sp, #784
	mov	r2, #2
.LPC0_45:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
.Ltmp253:
@ %bb.248:
.Ltmp255:
	add	r4, sp, #820
	add	r5, sp, #784
	add	r0, sp, #848
	mov	r1, r4
	mov	r2, r5
	bl	_ZNSt10filesystem8relativeERKNS_7__cxx114pathES3_
.Ltmp256:
@ %bb.249:
.Ltmp258:
	add	r6, sp, #848
	mov	r0, r7
	mov	r1, r6
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp259:
@ %bb.250:
.Ltmp261:
	ldr	r1, .LCPI0_240
	mov	r9, r0
	add	r0, sp, #728
	mov	r2, #2
.LPC0_46:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp262:
@ %bb.251:
.Ltmp264:
	ldr	r1, .LCPI0_241
	add	r0, sp, #700
	mov	r2, #2
.LPC0_47:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
.Ltmp265:
@ %bb.252:
.Ltmp267:
	add	r7, sp, #728
	add	r8, sp, #700
	add	r0, sp, #756
	mov	r1, r7
	mov	r2, r8
	bl	_ZNSt10filesystem9proximateERKNS_7__cxx114pathES3_
.Ltmp268:
@ %bb.253:
.Ltmp270:
	add	r10, sp, #756
	mov	r0, r9
	mov	r1, r10
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp271:
@ %bb.254:
.Ltmp272:
	ldr	r1, .LCPI0_242
	mov	r2, #1
.LPC0_48:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp273:
@ %bb.255:
	ldr	r1, [sp, #780]
	cmp	r1, #0
	beq	.LBB0_257
@ %bb.256:
	add	r0, r10, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_257:
	mov	r0, #0
	add	r1, r10, #8
	str	r0, [sp, #780]
	ldr	r0, [sp, #756]
	cmp	r0, r1
	beq	.LBB0_259
@ %bb.258:
	bl	_ZdlPv
.LBB0_259:
	ldr	r1, [sp, #724]
	cmp	r1, #0
	beq	.LBB0_261
@ %bb.260:
	add	r0, r8, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_261:
	mov	r0, #0
	add	r1, r8, #8
	str	r0, [sp, #724]
	ldr	r0, [sp, #700]
	cmp	r0, r1
	beq	.LBB0_263
@ %bb.262:
	bl	_ZdlPv
.LBB0_263:
	ldr	r1, [sp, #752]
	cmp	r1, #0
	beq	.LBB0_265
@ %bb.264:
	add	r0, r7, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_265:
	mov	r0, #0
	add	r1, r7, #8
	str	r0, [sp, #752]
	ldr	r0, [sp, #728]
	cmp	r0, r1
	beq	.LBB0_267
@ %bb.266:
	bl	_ZdlPv
.LBB0_267:
	ldr	r1, [sp, #872]
	cmp	r1, #0
	beq	.LBB0_269
@ %bb.268:
	add	r0, r6, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_269:
	mov	r0, #0
	add	r1, r6, #8
	str	r0, [sp, #872]
	ldr	r0, [sp, #848]
	cmp	r0, r1
	beq	.LBB0_271
@ %bb.270:
	bl	_ZdlPv
.LBB0_271:
	ldr	r1, [sp, #808]
	cmp	r1, #0
	beq	.LBB0_273
@ %bb.272:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_273:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #808]
	ldr	r0, [sp, #784]
	cmp	r0, r1
	beq	.LBB0_275
@ %bb.274:
	bl	_ZdlPv
.LBB0_275:
	ldr	r1, [sp, #844]
	cmp	r1, #0
	beq	.LBB0_277
@ %bb.276:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_277:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #844]
	ldr	r0, [sp, #820]
	cmp	r0, r1
	beq	.LBB0_279
@ %bb.278:
	bl	_ZdlPv
.LBB0_279:
	ldr	r1, [sp, #120]
	add	r4, sp, #424
	cmp	r1, #0
	beq	.LBB0_281
@ %bb.280:
	add	r0, r11, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_281:
	mov	r0, #0
	add	r1, r11, #8
	str	r0, [sp, #120]
	ldr	r0, [sp, #96]
	cmp	r0, r1
	beq	.LBB0_283
@ %bb.282:
	bl	_ZdlPv
.LBB0_283:
	ldr	r1, [sp, #900]
	add	r5, sp, #876
	cmp	r1, #0
	beq	.LBB0_285
@ %bb.284:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_285:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #900]
	ldr	r0, [sp, #876]
	cmp	r0, r1
	beq	.LBB0_287
@ %bb.286:
	bl	_ZdlPv
.LBB0_287:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_289
@ %bb.288:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_289:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_291
@ %bb.290:
	bl	_ZdlPv
.LBB0_291:
	ldr	r1, [sp, #152]
	add	r4, sp, #128
	cmp	r1, #0
	beq	.LBB0_293
@ %bb.292:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_293:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_295
@ %bb.294:
	bl	_ZdlPv
.LBB0_295:
.Ltmp275:
	ldr	r1, .LCPI0_243
	add	r0, sp, #424
	mov	r2, #2
.LPC0_49:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp276:
@ %bb.296:
	add	r4, sp, #424
	add	r1, sp, #388
	mov	r0, r4
	bl	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathERSt10error_code
	ldr	r5, [sp, #388]
	cmp	r5, #0
	beq	.LBB0_303
@ %bb.297:
	ldr	r1, [sp, #392]
	ldr	r0, [r1]
	ldr	r3, [r0, #16]
.Ltmp278:
	add	r6, sp, #128
	mov	r2, r5
	mov	r0, r6
	blx	r3
.Ltmp279:
@ %bb.298:
	ldr	r3, [sp, #128]
	mov	r2, r5
	ldr	r0, .LCPI0_244
	ldr	r1, .LCPI0_245
.LPC0_50:
	add	r0, pc, r0
.LPC0_51:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #128]
	add	r1, r6, #8
	cmp	r0, r1
	beq	.LBB0_304
@ %bb.299:
	bl	_ZdlPv
	b	.LBB0_304
	.p2align	2
@ %bb.300:
.LCPI0_198:
.Ltmp1028:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_4+8)-.Ltmp1028)
	.p2align	2
@ %bb.301:
.LCPI0_199:
	.long	.L.str.3-(.LPC0_5+8)
	.p2align	2
@ %bb.302:
.LCPI0_200:
	.long	.L.str.2-(.LPC0_6+8)
	.p2align	2
.LBB0_303:
	ldr	r0, .LCPI0_246
	mov	r2, #0
	ldr	r1, .LCPI0_247
	ldr	r3, .LCPI0_248
.LPC0_176:
	add	r0, pc, r0
.LPC0_177:
	add	r1, pc, r1
.LPC0_178:
	add	r3, pc, r3
	bl	printf
.LBB0_304:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_306
@ %bb.305:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_306:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_308
@ %bb.307:
	bl	_ZdlPv
.LBB0_308:
.Ltmp281:
	ldr	r1, .LCPI0_249
	add	r0, sp, #424
	mov	r2, #2
.LPC0_52:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp282:
@ %bb.309:
	add	r4, sp, #424
	add	r1, sp, #388
	mov	r0, r4
	bl	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathERSt10error_code
	ldr	r5, [sp, #388]
	cmp	r5, #0
	beq	.LBB0_314
@ %bb.310:
	ldr	r1, [sp, #392]
	ldr	r0, [r1]
	ldr	r3, [r0, #16]
.Ltmp284:
	add	r6, sp, #128
	mov	r2, r5
	mov	r0, r6
	blx	r3
.Ltmp285:
@ %bb.311:
	ldr	r3, [sp, #128]
	mov	r2, r5
	ldr	r0, .LCPI0_250
	ldr	r1, .LCPI0_251
.LPC0_53:
	add	r0, pc, r0
.LPC0_54:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #128]
	add	r1, r6, #8
	cmp	r0, r1
	beq	.LBB0_315
@ %bb.312:
	bl	_ZdlPv
	b	.LBB0_315
	.p2align	2
@ %bb.313:
.LCPI0_201:
	.long	.L.str.4-(.LPC0_7+8)
	.p2align	2
.LBB0_314:
	ldr	r0, .LCPI0_252
	mov	r2, #0
	ldr	r1, .LCPI0_253
	ldr	r3, .LCPI0_254
.LPC0_179:
	add	r0, pc, r0
.LPC0_180:
	add	r1, pc, r1
.LPC0_181:
	add	r3, pc, r3
	bl	printf
.LBB0_315:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_317
@ %bb.316:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_317:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_319
@ %bb.318:
	bl	_ZdlPv
.LBB0_319:
.Ltmp287:
	ldr	r1, .LCPI0_255
	add	r0, sp, #424
	mov	r2, #2
.LPC0_55:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp288:
@ %bb.320:
.Ltmp290:
	add	r4, sp, #424
	add	r1, sp, #388
	mov	r0, r4
	bl	_ZNSt10filesystem18create_directoriesERKNS_7__cxx114pathERSt10error_code
.Ltmp291:
@ %bb.321:
	ldr	r5, [sp, #388]
	cmp	r5, #0
	beq	.LBB0_326
@ %bb.322:
	ldr	r1, [sp, #392]
	ldr	r0, [r1]
	ldr	r3, [r0, #16]
.Ltmp292:
	add	r6, sp, #128
	mov	r2, r5
	mov	r0, r6
	blx	r3
.Ltmp293:
@ %bb.323:
	ldr	r3, [sp, #128]
	mov	r2, r5
	ldr	r0, .LCPI0_256
	ldr	r1, .LCPI0_257
.LPC0_56:
	add	r0, pc, r0
.LPC0_57:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #128]
	add	r1, r6, #8
	cmp	r0, r1
	beq	.LBB0_327
@ %bb.324:
	bl	_ZdlPv
	b	.LBB0_327
	.p2align	2
@ %bb.325:
.LCPI0_202:
	.long	.L.str.6-(.LPC0_8+8)
	.p2align	2
.LBB0_326:
	ldr	r0, .LCPI0_258
	mov	r2, #0
	ldr	r1, .LCPI0_259
	ldr	r3, .LCPI0_260
.LPC0_182:
	add	r0, pc, r0
.LPC0_183:
	add	r1, pc, r1
.LPC0_184:
	add	r3, pc, r3
	bl	printf
.LBB0_327:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_329
@ %bb.328:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_329:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_331
@ %bb.330:
	bl	_ZdlPv
.LBB0_331:
.Ltmp295:
	ldr	r1, .LCPI0_261
	add	r0, sp, #424
	mov	r2, #2
.LPC0_58:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp296:
@ %bb.332:
	add	r4, sp, #424
	add	r1, sp, #388
	mov	r0, r4
	bl	_ZNSt10filesystem6removeERKNS_7__cxx114pathERSt10error_code
	ldr	r5, [sp, #388]
	cmp	r5, #0
	beq	.LBB0_341
@ %bb.333:
	ldr	r1, [sp, #392]
	ldr	r0, [r1]
	ldr	r3, [r0, #16]
.Ltmp298:
	add	r6, sp, #128
	mov	r2, r5
	mov	r0, r6
	blx	r3
.Ltmp299:
@ %bb.334:
	ldr	r3, [sp, #128]
	mov	r2, r5
	ldr	r0, .LCPI0_262
	ldr	r1, .LCPI0_263
.LPC0_59:
	add	r0, pc, r0
.LPC0_60:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #128]
	add	r1, r6, #8
	cmp	r0, r1
	beq	.LBB0_342
@ %bb.335:
	bl	_ZdlPv
	b	.LBB0_342
	.p2align	2
@ %bb.336:
.LCPI0_203:
	.long	.L.str.8-(.LPC0_9+8)
	.p2align	2
@ %bb.337:
.LCPI0_204:
	.long	.L.str.4-(.LPC0_10+8)
	.p2align	2
@ %bb.338:
.LCPI0_205:
	.long	.L.str.10-(.LPC0_11+8)
	.p2align	2
@ %bb.339:
.LCPI0_206:
	.long	.L.str.11-(.LPC0_12+8)
	.p2align	2
@ %bb.340:
.LCPI0_207:
	.long	.L.str.12-(.LPC0_13+8)
	.p2align	2
.LBB0_341:
	ldr	r0, .LCPI0_264
	mov	r2, #0
	ldr	r1, .LCPI0_265
	ldr	r3, .LCPI0_266
.LPC0_185:
	add	r0, pc, r0
.LPC0_186:
	add	r1, pc, r1
.LPC0_187:
	add	r3, pc, r3
	bl	printf
.LBB0_342:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_344
@ %bb.343:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_344:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_346
@ %bb.345:
	bl	_ZdlPv
.LBB0_346:
.Ltmp301:
	ldr	r1, .LCPI0_267
	add	r0, sp, #424
	mov	r2, #2
.LPC0_61:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp302:
@ %bb.347:
	add	r4, sp, #424
	add	r1, sp, #388
	mov	r0, r4
	bl	_ZNSt10filesystem6removeERKNS_7__cxx114pathERSt10error_code
	mov	r1, r0
.Ltmp304:
	ldr	r0, .LCPI0_268
.LPC0_62:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp305:
@ %bb.348:
.Ltmp307:
	ldr	r1, .LCPI0_269
	mov	r6, r0
	add	r0, sp, #128
	mov	r2, #2
.LPC0_63:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp308:
@ %bb.349:
.Ltmp310:
	add	r5, sp, #128
	mov	r0, r5
	bl	_ZNSt10filesystem6removeERKNS_7__cxx114pathE
	mov	r1, r0
.Ltmp311:
@ %bb.350:
.Ltmp312:
	mov	r0, r6
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp313:
@ %bb.351:
.Ltmp314:
	ldr	r1, .LCPI0_270
	mov	r2, #1
.LPC0_64:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp315:
@ %bb.352:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_354
@ %bb.353:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_354:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_356
@ %bb.355:
	bl	_ZdlPv
.LBB0_356:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_358
@ %bb.357:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_358:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_360
@ %bb.359:
	bl	_ZdlPv
.LBB0_360:
.Ltmp317:
	ldr	r1, .LCPI0_271
	add	r0, sp, #424
	mov	r2, #2
.LPC0_65:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp318:
@ %bb.361:
.Ltmp320:
	add	r4, sp, #424
	add	r0, sp, #304
	add	r3, sp, #388
	mov	r2, #0
	mov	r1, r4
	bl	_ZNSt10filesystem7__cxx1118directory_iteratorC2ERKNS0_4pathENS_17directory_optionsEPSt10error_code
.Ltmp321:
@ %bb.362:
	ldr	r5, [sp, #388]
	cmp	r5, #0
	beq	.LBB0_368
@ %bb.363:
	ldr	r1, [sp, #392]
	ldr	r0, [r1]
	ldr	r3, [r0, #16]
.Ltmp323:
	add	r6, sp, #128
	mov	r2, r5
	mov	r0, r6
	blx	r3
.Ltmp324:
@ %bb.364:
	ldr	r3, [sp, #128]
	mov	r2, r5
	ldr	r0, .LCPI0_272
	ldr	r1, .LCPI0_273
.LPC0_66:
	add	r0, pc, r0
.LPC0_67:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #128]
	add	r1, r6, #8
	cmp	r0, r1
	beq	.LBB0_369
@ %bb.365:
	bl	_ZdlPv
	b	.LBB0_369
	.p2align	2
@ %bb.366:
.LCPI0_208:
	.long	.L.str.13-(.LPC0_14+8)
	.p2align	2
@ %bb.367:
.LCPI0_209:
	.long	.L.str.14-(.LPC0_15+8)
	.p2align	2
.LBB0_368:
	ldr	r0, .LCPI0_274
	mov	r2, #0
	ldr	r1, .LCPI0_275
	ldr	r3, .LCPI0_276
.LPC0_188:
	add	r0, pc, r0
.LPC0_189:
	add	r1, pc, r1
.LPC0_190:
	add	r3, pc, r3
	bl	printf
.LBB0_369:
	ldr	r5, [sp, #308]
	cmp	r5, #0
	beq	.LBB0_381
@ %bb.370:
	ldr	r6, .LCPI0_277
	add	r0, r5, #4
.LPC0_68:
	ldr	r6, [pc, r6]
	ldrb	r1, [r6]
	cmp	r1, #0
	beq	.LBB0_375
@ %bb.371:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB0_378
	b	.LBB0_381
	.p2align	2
@ %bb.372:
.LCPI0_210:
	.long	.L.str.4-(.LPC0_16+8)
	.p2align	2
@ %bb.373:
.LCPI0_211:
	.long	.L.str.15-(.LPC0_17+8)
	.p2align	2
@ %bb.374:
.LCPI0_212:
	.long	.L.str.16-(.LPC0_18+8)
	.p2align	2
.LBB0_375:
	dmb	ish
.LBB0_376:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB0_376
@ %bb.377:
	dmb	ish
	cmp	r1, #1
	bne	.LBB0_381
.LBB0_378:
	mov	r7, r5
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r5
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB0_1038
@ %bb.379:
	ldr	r0, [r7]
	sub	r1, r0, #1
	str	r1, [r7]
	cmp	r0, #1
	bne	.LBB0_381
.LBB0_380:
	ldr	r0, [r5]
	ldr	r1, [r0, #12]
	mov	r0, r5
	blx	r1
.LBB0_381:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_383
@ %bb.382:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_383:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_385
@ %bb.384:
	bl	_ZdlPv
.LBB0_385:
.Ltmp326:
	ldr	r1, .LCPI0_278
	add	r0, sp, #424
	mov	r2, #2
.LPC0_69:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp327:
@ %bb.386:
.Ltmp329:
	add	r5, sp, #276
	add	r4, sp, #424
	add	r2, sp, #388
	mov	r0, r5
	mov	r1, r4
	bl	_ZNSt10filesystem12read_symlinkERKNS_7__cxx114pathERSt10error_code
.Ltmp330:
@ %bb.387:
	ldr	r6, [sp, #388]
	cmp	r6, #0
	beq	.LBB0_403
@ %bb.388:
	ldr	r1, [sp, #392]
	ldr	r0, [r1]
	ldr	r3, [r0, #16]
.Ltmp332:
	add	r7, sp, #128
	mov	r2, r6
	mov	r0, r7
	blx	r3
.Ltmp333:
@ %bb.389:
	ldr	r3, [sp, #128]
	mov	r2, r6
	ldr	r0, .LCPI0_279
	ldr	r1, .LCPI0_280
.LPC0_70:
	add	r0, pc, r0
.LPC0_71:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [sp, #128]
	add	r1, r7, #8
	cmp	r0, r1
	beq	.LBB0_404
@ %bb.390:
	bl	_ZdlPv
	b	.LBB0_404
	.p2align	2
@ %bb.391:
.LCPI0_213:
	.long	.L.str.17-(.LPC0_19+8)
	.p2align	2
@ %bb.392:
.LCPI0_214:
	.long	.L.str.16-(.LPC0_20+8)
	.p2align	2
@ %bb.393:
.LCPI0_215:
	.long	.L.str.10-(.LPC0_21+8)
	.p2align	2
@ %bb.394:
.LCPI0_216:
	.long	.L.str.10-(.LPC0_22+8)
	.p2align	2
@ %bb.395:
.LCPI0_217:
	.long	.L.str.14-(.LPC0_23+8)
	.p2align	2
@ %bb.396:
.LCPI0_218:
	.long	.L.str.11-(.LPC0_24+8)
	.p2align	2
@ %bb.397:
.LCPI0_219:
	.long	.L.str.18-(.LPC0_25+8)
	.p2align	2
@ %bb.398:
.LCPI0_220:
	.long	.L.str.20-(.LPC0_26+8)
	.p2align	2
@ %bb.399:
.LCPI0_221:
	.long	.L.str.4-(.LPC0_27+8)
	.p2align	2
@ %bb.400:
.LCPI0_222:
	.long	.L.str.8-(.LPC0_28+8)
	.p2align	2
@ %bb.401:
.LCPI0_223:
	.long	.L.str.21-(.LPC0_29+8)
	.p2align	2
@ %bb.402:
.LCPI0_224:
	.long	.L.str.11-(.LPC0_30+8)
	.p2align	2
.LBB0_403:
	ldr	r0, .LCPI0_281
	mov	r2, #0
	ldr	r1, .LCPI0_282
	ldr	r3, .LCPI0_283
.LPC0_191:
	add	r0, pc, r0
.LPC0_192:
	add	r1, pc, r1
.LPC0_193:
	add	r3, pc, r3
	bl	printf
.LBB0_404:
	ldr	r1, [sp, #300]
	cmp	r1, #0
	beq	.LBB0_406
@ %bb.405:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_406:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #300]
	ldr	r0, [sp, #276]
	cmp	r0, r1
	beq	.LBB0_408
@ %bb.407:
	bl	_ZdlPv
.LBB0_408:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_410
@ %bb.409:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_410:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_412
@ %bb.411:
	bl	_ZdlPv
.LBB0_412:
.Ltmp335:
	ldr	r1, .LCPI0_284
	add	r0, sp, #700
	mov	r2, #2
.LPC0_72:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp336:
@ %bb.413:
.Ltmp338:
	ldr	r1, .LCPI0_285
	add	r0, sp, #424
	mov	r2, #2
.LPC0_73:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
.Ltmp339:
@ %bb.414:
.Ltmp341:
	add	r4, sp, #700
	add	r5, sp, #424
	mov	r0, r4
	mov	r1, r5
	bl	_ZNSt10filesystem6renameERKNS_7__cxx114pathES3_
.Ltmp342:
@ %bb.415:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_417
@ %bb.416:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_417:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_419
@ %bb.418:
	bl	_ZdlPv
.LBB0_419:
	ldr	r1, [sp, #724]
	cmp	r1, #0
	beq	.LBB0_421
@ %bb.420:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_421:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #724]
	ldr	r0, [sp, #700]
	cmp	r0, r1
	beq	.LBB0_423
@ %bb.422:
	bl	_ZdlPv
.LBB0_423:
	ldr	r0, .LCPI0_286
.LPC0_74:
	add	r0, pc, r0
	bl	puts
.LBB0_424:
.Ltmp346:
	ldr	r1, .LCPI0_287
	add	r0, sp, #728
	mov	r2, #2
.LPC0_76:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp347:
@ %bb.425:
.Ltmp349:
	ldr	r1, .LCPI0_288
	add	r0, sp, #424
	mov	r2, #2
.LPC0_77:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp350:
@ %bb.426:
.Ltmp352:
	add	r4, sp, #728
	add	r5, sp, #424
	mov	r2, #0
	mov	r0, r4
	mov	r1, r5
	bl	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp353:
@ %bb.427:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_429
@ %bb.428:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_429:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_431
@ %bb.430:
	bl	_ZdlPv
.LBB0_431:
	ldr	r1, [sp, #752]
	cmp	r1, #0
	beq	.LBB0_433
@ %bb.432:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_433:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #752]
	ldr	r0, [sp, #728]
	cmp	r0, r1
	beq	.LBB0_435
@ %bb.434:
	bl	_ZdlPv
.LBB0_435:
	ldr	r0, .LCPI0_289
.LPC0_78:
	add	r0, pc, r0
	bl	puts
.LBB0_436:
.Ltmp357:
	ldr	r1, .LCPI0_290
	add	r0, sp, #756
	mov	r2, #2
.LPC0_80:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp358:
@ %bb.437:
.Ltmp360:
	add	r4, sp, #756
	mov	r0, r4
	bl	_ZNSt10filesystem16create_directoryERKNS_7__cxx114pathE
.Ltmp361:
@ %bb.438:
	ldr	r1, [sp, #780]
	cmp	r1, #0
	beq	.LBB0_440
@ %bb.439:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_440:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #780]
	ldr	r0, [sp, #756]
	cmp	r0, r1
	beq	.LBB0_442
@ %bb.441:
	bl	_ZdlPv
.LBB0_442:
	ldr	r0, .LCPI0_291
.LPC0_81:
	add	r0, pc, r0
	bl	puts
.LBB0_443:
.Ltmp365:
	ldr	r1, .LCPI0_292
	add	r0, sp, #784
	mov	r2, #2
.LPC0_83:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp366:
@ %bb.444:
.Ltmp368:
	add	r4, sp, #784
	add	r0, sp, #812
	mov	r2, #0
	mov	r3, #0
	mov	r1, r4
	bl	_ZNSt10filesystem7__cxx1118directory_iteratorC2ERKNS0_4pathENS_17directory_optionsEPSt10error_code
.Ltmp369:
@ %bb.445:
	ldr	r5, [sp, #816]
	cmp	r5, #0
	beq	.LBB0_534
@ %bb.446:
	ldr	r6, .LCPI0_293
	add	r0, r5, #4
.LPC0_84:
	ldr	r6, [pc, r6]
	ldrb	r1, [r6]
	cmp	r1, #0
	beq	.LBB0_528
@ %bb.447:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB0_531
	b	.LBB0_534
	.p2align	2
@ %bb.448:
.LCPI0_225:
	.long	.L.str.19-(.LPC0_31+8)
	.p2align	2
@ %bb.449:
.LCPI0_226:
	.long	.L.str.12-(.LPC0_32+8)
	.p2align	2
@ %bb.450:
.LCPI0_227:
.Ltmp1029:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_33+8)-.Ltmp1029)
	.p2align	2
@ %bb.451:
.LCPI0_228:
	.long	.L.str.10-(.LPC0_34+8)
	.p2align	2
@ %bb.452:
.LCPI0_229:
	.long	.L.str.15-(.LPC0_35+8)
	.p2align	2
@ %bb.453:
.LCPI0_230:
	.long	.L.str.11-(.LPC0_36+8)
	.p2align	2
@ %bb.454:
.LCPI0_231:
	.long	.L.str.22-(.LPC0_37+8)
	.p2align	2
@ %bb.455:
.LCPI0_232:
	.long	.L.str.11-(.LPC0_38+8)
	.p2align	2
@ %bb.456:
.LCPI0_233:
	.long	.L.str.23-(.LPC0_39+8)
	.p2align	2
@ %bb.457:
.LCPI0_234:
	.long	.L.str.2-(.LPC0_40+8)
	.p2align	2
@ %bb.458:
.LCPI0_235:
	.long	.L.str.24-(.LPC0_41+8)
	.p2align	2
@ %bb.459:
.LCPI0_236:
.Ltmp1030:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_42+8)-.Ltmp1030)
	.p2align	2
@ %bb.460:
.LCPI0_237:
	.long	.L.str.25-(.LPC0_43+8)
	.p2align	2
@ %bb.461:
.LCPI0_238:
	.long	.L.str.20-(.LPC0_44+8)
	.p2align	2
@ %bb.462:
.LCPI0_239:
	.long	.L.str.26-(.LPC0_45+8)
	.p2align	2
@ %bb.463:
.LCPI0_240:
	.long	.L.str.11-(.LPC0_46+8)
	.p2align	2
@ %bb.464:
.LCPI0_241:
	.long	.L.str.21-(.LPC0_47+8)
	.p2align	2
@ %bb.465:
.LCPI0_242:
	.long	.L.str.2-(.LPC0_48+8)
	.p2align	2
@ %bb.466:
.LCPI0_243:
	.long	.L.str.11-(.LPC0_49+8)
	.p2align	2
@ %bb.467:
.LCPI0_244:
	.long	.L.str.62-(.LPC0_50+8)
	.p2align	2
@ %bb.468:
.LCPI0_245:
	.long	.L.str.27-(.LPC0_51+8)
	.p2align	2
@ %bb.469:
.LCPI0_246:
	.long	.L.str.62-(.LPC0_176+8)
	.p2align	2
@ %bb.470:
.LCPI0_247:
	.long	.L.str.27-(.LPC0_177+8)
	.p2align	2
@ %bb.471:
.LCPI0_248:
	.long	.L.str.63-(.LPC0_178+8)
	.p2align	2
@ %bb.472:
.LCPI0_249:
	.long	.L.str.23-(.LPC0_52+8)
	.p2align	2
@ %bb.473:
.LCPI0_250:
	.long	.L.str.62-(.LPC0_53+8)
	.p2align	2
@ %bb.474:
.LCPI0_251:
	.long	.L.str.28-(.LPC0_54+8)
	.p2align	2
@ %bb.475:
.LCPI0_252:
	.long	.L.str.62-(.LPC0_179+8)
	.p2align	2
@ %bb.476:
.LCPI0_253:
	.long	.L.str.28-(.LPC0_180+8)
	.p2align	2
@ %bb.477:
.LCPI0_254:
	.long	.L.str.63-(.LPC0_181+8)
	.p2align	2
@ %bb.478:
.LCPI0_255:
	.long	.L.str.29-(.LPC0_55+8)
	.p2align	2
@ %bb.479:
.LCPI0_256:
	.long	.L.str.62-(.LPC0_56+8)
	.p2align	2
@ %bb.480:
.LCPI0_257:
	.long	.L.str.30-(.LPC0_57+8)
	.p2align	2
@ %bb.481:
.LCPI0_258:
	.long	.L.str.62-(.LPC0_182+8)
	.p2align	2
@ %bb.482:
.LCPI0_259:
	.long	.L.str.30-(.LPC0_183+8)
	.p2align	2
@ %bb.483:
.LCPI0_260:
	.long	.L.str.63-(.LPC0_184+8)
	.p2align	2
@ %bb.484:
.LCPI0_261:
	.long	.L.str.11-(.LPC0_58+8)
	.p2align	2
@ %bb.485:
.LCPI0_262:
	.long	.L.str.62-(.LPC0_59+8)
	.p2align	2
@ %bb.486:
.LCPI0_263:
	.long	.L.str.31-(.LPC0_60+8)
	.p2align	2
@ %bb.487:
.LCPI0_264:
	.long	.L.str.62-(.LPC0_185+8)
	.p2align	2
@ %bb.488:
.LCPI0_265:
	.long	.L.str.31-(.LPC0_186+8)
	.p2align	2
@ %bb.489:
.LCPI0_266:
	.long	.L.str.63-(.LPC0_187+8)
	.p2align	2
@ %bb.490:
.LCPI0_267:
	.long	.L.str.23-(.LPC0_61+8)
	.p2align	2
@ %bb.491:
.LCPI0_268:
.Ltmp1031:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_62+8)-.Ltmp1031)
	.p2align	2
@ %bb.492:
.LCPI0_269:
	.long	.L.str.14-(.LPC0_63+8)
	.p2align	2
@ %bb.493:
.LCPI0_270:
	.long	.L.str.2-(.LPC0_64+8)
	.p2align	2
@ %bb.494:
.LCPI0_271:
	.long	.L.str.23-(.LPC0_65+8)
	.p2align	2
@ %bb.495:
.LCPI0_272:
	.long	.L.str.62-(.LPC0_66+8)
	.p2align	2
@ %bb.496:
.LCPI0_273:
	.long	.L.str.32-(.LPC0_67+8)
	.p2align	2
@ %bb.497:
.LCPI0_274:
	.long	.L.str.62-(.LPC0_188+8)
	.p2align	2
@ %bb.498:
.LCPI0_275:
	.long	.L.str.32-(.LPC0_189+8)
	.p2align	2
@ %bb.499:
.LCPI0_276:
	.long	.L.str.63-(.LPC0_190+8)
	.p2align	2
@ %bb.500:
.LCPI0_277:
.Ltmp1032:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_68+8)-.Ltmp1032)
	.p2align	2
@ %bb.501:
.LCPI0_278:
	.long	.L.str.11-(.LPC0_69+8)
	.p2align	2
@ %bb.502:
.LCPI0_279:
	.long	.L.str.62-(.LPC0_70+8)
	.p2align	2
@ %bb.503:
.LCPI0_280:
	.long	.L.str.33-(.LPC0_71+8)
	.p2align	2
@ %bb.504:
.LCPI0_281:
	.long	.L.str.62-(.LPC0_191+8)
	.p2align	2
@ %bb.505:
.LCPI0_282:
	.long	.L.str.33-(.LPC0_192+8)
	.p2align	2
@ %bb.506:
.LCPI0_283:
	.long	.L.str.63-(.LPC0_193+8)
	.p2align	2
@ %bb.507:
.LCPI0_284:
	.long	.L.str.23-(.LPC0_72+8)
	.p2align	2
@ %bb.508:
.LCPI0_285:
	.long	.L.str.66-(.LPC0_73+8)
	.p2align	2
@ %bb.509:
.LCPI0_286:
	.long	.L.str.64-(.LPC0_74+8)
	.p2align	2
@ %bb.510:
.LCPI0_287:
	.long	.L.str.4-(.LPC0_76+8)
	.p2align	2
@ %bb.511:
.LCPI0_288:
	.long	.L.str.6-(.LPC0_77+8)
	.p2align	2
@ %bb.512:
.LCPI0_289:
	.long	.L.str.64-(.LPC0_78+8)
	.p2align	2
@ %bb.513:
.LCPI0_290:
	.long	.L.str.67-(.LPC0_80+8)
	.p2align	2
@ %bb.514:
.LCPI0_291:
	.long	.L.str.64-(.LPC0_81+8)
	.p2align	2
@ %bb.515:
.LCPI0_292:
	.long	.L.str.4-(.LPC0_83+8)
	.p2align	2
@ %bb.516:
.LCPI0_293:
.Ltmp1033:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_84+8)-.Ltmp1033)
	.p2align	2
@ %bb.517:
.LCPI0_294:
	.long	.L.str.64-(.LPC0_85+8)
	.p2align	2
@ %bb.518:
.LCPI0_295:
	.long	.L.str.23-(.LPC0_87+8)
	.p2align	2
@ %bb.519:
.LCPI0_296:
	.long	.L.str.64-(.LPC0_88+8)
	.p2align	2
@ %bb.520:
.LCPI0_297:
	.long	.L.str.11-(.LPC0_90+8)
	.p2align	2
@ %bb.521:
.LCPI0_298:
	.long	.L.str.4-(.LPC0_91+8)
	.p2align	2
@ %bb.522:
.LCPI0_299:
	.long	.L.str.64-(.LPC0_92+8)
	.p2align	2
@ %bb.523:
.LCPI0_300:
	.long	.L.str.4-(.LPC0_94+8)
	.p2align	2
@ %bb.524:
.LCPI0_301:
	.long	.L.str.34-(.LPC0_95+8)
	.p2align	2
@ %bb.525:
.LCPI0_302:
.Ltmp1034:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_96+8)-.Ltmp1034)
	.p2align	2
@ %bb.526:
.LCPI0_303:
	.long	.L.str.6-(.LPC0_97+8)
	.p2align	2
@ %bb.527:
.LCPI0_304:
	.long	.L.str.34-(.LPC0_98+8)
	.p2align	2
.LBB0_528:
	dmb	ish
.LBB0_529:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB0_529
@ %bb.530:
	dmb	ish
	cmp	r1, #1
	bne	.LBB0_534
.LBB0_531:
	mov	r7, r5
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r5
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB0_1041
@ %bb.532:
	ldr	r0, [r7]
	sub	r1, r0, #1
	str	r1, [r7]
	cmp	r0, #1
	bne	.LBB0_534
.LBB0_533:
	ldr	r0, [r5]
	ldr	r1, [r0, #12]
	mov	r0, r5
	blx	r1
.LBB0_534:
	ldr	r1, [sp, #808]
	cmp	r1, #0
	beq	.LBB0_536
@ %bb.535:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_536:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #808]
	ldr	r0, [sp, #784]
	cmp	r0, r1
	beq	.LBB0_538
@ %bb.537:
	bl	_ZdlPv
.LBB0_538:
	ldr	r0, .LCPI0_294
.LPC0_85:
	add	r0, pc, r0
	bl	puts
.LBB0_539:
.Ltmp373:
	ldr	r1, .LCPI0_295
	add	r0, sp, #820
	mov	r2, #2
.LPC0_87:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp374:
@ %bb.540:
.Ltmp376:
	add	r5, sp, #848
	add	r4, sp, #820
	mov	r0, r5
	mov	r1, r4
	bl	_ZNSt10filesystem9canonicalERKNS_7__cxx114pathE
.Ltmp377:
@ %bb.541:
	ldr	r1, [sp, #872]
	cmp	r1, #0
	beq	.LBB0_543
@ %bb.542:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_543:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #872]
	ldr	r0, [sp, #848]
	cmp	r0, r1
	beq	.LBB0_545
@ %bb.544:
	bl	_ZdlPv
.LBB0_545:
	ldr	r1, [sp, #844]
	cmp	r1, #0
	beq	.LBB0_547
@ %bb.546:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_547:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #844]
	ldr	r0, [sp, #820]
	cmp	r0, r1
	beq	.LBB0_549
@ %bb.548:
	bl	_ZdlPv
.LBB0_549:
	ldr	r0, .LCPI0_296
.LPC0_88:
	add	r0, pc, r0
	bl	puts
.LBB0_550:
.Ltmp381:
	ldr	r1, .LCPI0_297
	add	r0, sp, #876
	mov	r2, #2
.LPC0_90:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp382:
@ %bb.551:
.Ltmp384:
	ldr	r1, .LCPI0_298
	add	r0, sp, #424
	mov	r2, #2
.LPC0_91:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp385:
@ %bb.552:
.Ltmp387:
	add	r4, sp, #876
	add	r5, sp, #424
	mov	r2, #0
	mov	r0, r4
	mov	r1, r5
	bl	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp388:
@ %bb.553:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_555
@ %bb.554:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_555:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_557
@ %bb.556:
	bl	_ZdlPv
.LBB0_557:
	ldr	r1, [sp, #900]
	cmp	r1, #0
	beq	.LBB0_559
@ %bb.558:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_559:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #900]
	ldr	r0, [sp, #876]
	cmp	r0, r1
	beq	.LBB0_561
@ %bb.560:
	bl	_ZdlPv
.LBB0_561:
	ldr	r0, .LCPI0_299
.LPC0_92:
	add	r0, pc, r0
	bl	puts
.LBB0_562:
.Ltmp393:
	ldr	r1, .LCPI0_300
	add	r0, sp, #424
	mov	r2, #2
.LPC0_94:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp394:
@ %bb.563:
.Ltmp396:
	ldr	r1, .LCPI0_301
	add	r0, sp, #128
	mov	r2, #2
.LPC0_95:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp397:
@ %bb.564:
.Ltmp399:
	add	r8, sp, #424
	add	r9, sp, #128
	mov	r2, #0
	mov	r0, r8
	mov	r1, r9
	bl	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE
	mov	r1, r0
.Ltmp400:
@ %bb.565:
.Ltmp401:
	ldr	r0, .LCPI0_302
.LPC0_96:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp402:
@ %bb.566:
.Ltmp404:
	ldr	r1, .LCPI0_303
	mov	r4, r0
	add	r0, sp, #96
	mov	r2, #2
.LPC0_97:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp405:
@ %bb.567:
.Ltmp407:
	ldr	r1, .LCPI0_304
	add	r0, sp, #248
	mov	r2, #2
.LPC0_98:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp408:
@ %bb.568:
.Ltmp410:
	add	r10, sp, #96
	add	r7, sp, #248
	mov	r2, #1
	mov	r0, r10
	mov	r1, r7
	bl	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE
	mov	r1, r0
.Ltmp411:
@ %bb.569:
.Ltmp412:
	mov	r0, r4
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp413:
@ %bb.570:
.Ltmp415:
	ldr	r1, .LCPI0_305
	mov	r5, r0
	add	r0, sp, #216
	mov	r2, #2
.LPC0_99:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp416:
@ %bb.571:
.Ltmp418:
	add	r6, sp, #64
	add	r4, sp, #216
	mov	r0, r6
	mov	r1, r4
	bl	_ZL3getRKNSt10filesystem7__cxx114pathE
.Ltmp419:
@ %bb.572:
	ldr	r1, [sp, #64]
	ldr	r2, [sp, #68]
.Ltmp421:
	mov	r0, r5
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp422:
@ %bb.573:
	ldr	r0, [sp, #64]
	add	r1, r6, #8
	cmp	r0, r1
	beq	.LBB0_575
@ %bb.574:
	bl	_ZdlPv
.LBB0_575:
	ldr	r1, [sp, #240]
	cmp	r1, #0
	beq	.LBB0_577
@ %bb.576:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_577:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #240]
	ldr	r0, [sp, #216]
	cmp	r0, r1
	beq	.LBB0_579
@ %bb.578:
	bl	_ZdlPv
.LBB0_579:
	ldr	r1, [sp, #272]
	cmp	r1, #0
	beq	.LBB0_581
@ %bb.580:
	add	r0, r7, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_581:
	mov	r0, #0
	add	r1, r7, #8
	str	r0, [sp, #272]
	ldr	r0, [sp, #248]
	cmp	r0, r1
	beq	.LBB0_583
@ %bb.582:
	bl	_ZdlPv
.LBB0_583:
	ldr	r1, [sp, #120]
	cmp	r1, #0
	beq	.LBB0_585
@ %bb.584:
	add	r0, r10, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_585:
	mov	r0, #0
	add	r1, r10, #8
	str	r0, [sp, #120]
	ldr	r0, [sp, #96]
	cmp	r0, r1
	beq	.LBB0_587
@ %bb.586:
	bl	_ZdlPv
.LBB0_587:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_589
@ %bb.588:
	add	r0, r9, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_589:
	mov	r0, #0
	add	r1, r9, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_591
@ %bb.590:
	bl	_ZdlPv
.LBB0_591:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_593
@ %bb.592:
	add	r0, r8, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_593:
	mov	r0, #0
	add	r1, r8, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_595
@ %bb.594:
	bl	_ZdlPv
.LBB0_595:
.Ltmp424:
	ldr	r1, .LCPI0_306
	add	r0, sp, #424
	mov	r2, #2
.LPC0_100:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp425:
@ %bb.596:
.Ltmp427:
	ldr	r1, .LCPI0_307
	add	r0, sp, #128
	mov	r2, #2
.LPC0_101:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp428:
@ %bb.597:
.Ltmp430:
	add	r8, sp, #424
	add	r5, sp, #128
	mov	r2, #2
	mov	r0, r8
	mov	r1, r5
	bl	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE
	mov	r1, r0
.Ltmp431:
@ %bb.598:
.Ltmp432:
	ldr	r0, .LCPI0_308
.LPC0_102:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp433:
@ %bb.599:
.Ltmp435:
	ldr	r1, .LCPI0_309
	mov	r4, r0
	add	r0, sp, #96
	mov	r2, #2
.LPC0_103:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp436:
@ %bb.600:
.Ltmp438:
	add	r7, sp, #248
	add	r6, sp, #96
	mov	r0, r7
	mov	r1, r6
	bl	_ZL3getRKNSt10filesystem7__cxx114pathE
.Ltmp439:
@ %bb.601:
	ldr	r1, [sp, #248]
	ldr	r2, [sp, #252]
.Ltmp441:
	mov	r0, r4
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp442:
@ %bb.602:
.Ltmp443:
	ldr	r1, .LCPI0_310
	mov	r2, #1
.LPC0_104:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp444:
@ %bb.603:
	ldr	r0, [sp, #248]
	add	r1, r7, #8
	cmp	r0, r1
	beq	.LBB0_605
@ %bb.604:
	bl	_ZdlPv
.LBB0_605:
	ldr	r1, [sp, #120]
	cmp	r1, #0
	beq	.LBB0_607
@ %bb.606:
	add	r0, r6, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_607:
	mov	r0, #0
	add	r1, r6, #8
	str	r0, [sp, #120]
	ldr	r0, [sp, #96]
	cmp	r0, r1
	beq	.LBB0_609
@ %bb.608:
	bl	_ZdlPv
.LBB0_609:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_611
@ %bb.610:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_611:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_613
@ %bb.612:
	bl	_ZdlPv
.LBB0_613:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_615
@ %bb.614:
	add	r0, r8, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_615:
	mov	r0, #0
	add	r1, r8, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_617
@ %bb.616:
	bl	_ZdlPv
.LBB0_617:
.Ltmp446:
	ldr	r1, .LCPI0_311
	add	r0, sp, #424
	mov	r2, #2
.LPC0_105:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp447:
@ %bb.618:
.Ltmp449:
	ldr	r1, .LCPI0_312
	add	r0, sp, #128
	mov	r2, #2
.LPC0_106:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp450:
@ %bb.619:
.Ltmp452:
	add	r4, sp, #424
	add	r5, sp, #128
	mov	r2, #0
	mov	r0, r4
	mov	r1, r5
	bl	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp453:
@ %bb.620:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_622
@ %bb.621:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_622:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_624
@ %bb.623:
	bl	_ZdlPv
.LBB0_624:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_626
@ %bb.625:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_626:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_628
@ %bb.627:
	bl	_ZdlPv
.LBB0_628:
.Ltmp455:
	ldr	r1, .LCPI0_313
	add	r0, sp, #424
	mov	r2, #2
.LPC0_107:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp456:
@ %bb.629:
.Ltmp458:
	ldr	r1, .LCPI0_314
	add	r0, sp, #128
	mov	r2, #2
.LPC0_108:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp459:
@ %bb.630:
.Ltmp461:
	add	r4, sp, #424
	add	r5, sp, #128
	mov	r2, #8
	mov	r0, r4
	mov	r1, r5
	bl	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp462:
@ %bb.631:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_633
@ %bb.632:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_633:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_635
@ %bb.634:
	bl	_ZdlPv
.LBB0_635:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_637
@ %bb.636:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_637:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_639
@ %bb.638:
	bl	_ZdlPv
.LBB0_639:
.Ltmp464:
	ldr	r1, .LCPI0_315
	add	r0, sp, #424
	mov	r2, #2
.LPC0_109:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp465:
@ %bb.640:
.Ltmp467:
	ldr	r1, .LCPI0_316
	add	r0, sp, #128
	mov	r2, #2
.LPC0_110:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp468:
@ %bb.641:
.Ltmp470:
	add	r4, sp, #424
	add	r5, sp, #128
	mov	r2, #16
	mov	r0, r4
	mov	r1, r5
	bl	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp471:
@ %bb.642:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_644
@ %bb.643:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_644:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_646
@ %bb.645:
	bl	_ZdlPv
.LBB0_646:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_648
@ %bb.647:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_648:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_650
@ %bb.649:
	bl	_ZdlPv
.LBB0_650:
.Ltmp473:
	ldr	r1, .LCPI0_317
	add	r0, sp, #424
	mov	r2, #2
.LPC0_111:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp474:
@ %bb.651:
.Ltmp476:
	ldr	r1, .LCPI0_318
	add	r0, sp, #128
	mov	r2, #2
.LPC0_112:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp477:
@ %bb.652:
.Ltmp479:
	add	r4, sp, #424
	add	r5, sp, #128
	mov	r2, #0
	mov	r0, r4
	mov	r1, r5
	bl	_ZNSt10filesystem4copyERKNS_7__cxx114pathES3_NS_12copy_optionsE
.Ltmp480:
@ %bb.653:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_655
@ %bb.654:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_655:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_657
@ %bb.656:
	bl	_ZdlPv
.LBB0_657:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_659
@ %bb.658:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_659:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_661
@ %bb.660:
	bl	_ZdlPv
.LBB0_661:
	ldr	r0, .LCPI0_319
.LPC0_113:
	add	r0, pc, r0
	bl	puts
.Ltmp482:
	ldr	r1, .LCPI0_320
	add	r0, sp, #424
	mov	r2, #2
.LPC0_114:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp483:
@ %bb.662:
.Ltmp485:
	add	r4, sp, #424
	mov	r1, #0
	mov	r0, r4
	bl	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
.Ltmp486:
@ %bb.663:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_665
@ %bb.664:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_665:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_667
@ %bb.666:
	bl	_ZdlPv
.LBB0_667:
	ldr	r0, .LCPI0_321
.LPC0_115:
	add	r0, pc, r0
	bl	puts
.Ltmp488:
	ldr	r1, .LCPI0_322
	add	r0, sp, #424
	mov	r2, #2
.LPC0_116:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp489:
@ %bb.668:
.Ltmp491:
	add	r4, sp, #424
	mov	r1, #0
	mov	r0, r4
	bl	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
.Ltmp492:
@ %bb.669:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_671
@ %bb.670:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_671:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_673
@ %bb.672:
	bl	_ZdlPv
.LBB0_673:
.Ltmp494:
	ldr	r1, .LCPI0_323
	add	r0, sp, #424
	mov	r2, #2
.LPC0_117:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp495:
@ %bb.674:
.Ltmp497:
	ldr	r1, .LCPI0_324
	add	r0, sp, #128
	mov	r2, #2
.LPC0_118:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
.Ltmp498:
@ %bb.675:
.Ltmp500:
	add	r4, sp, #424
	add	r5, sp, #128
	mov	r0, r4
	mov	r1, r5
	bl	_ZNSt10filesystem6renameERKNS_7__cxx114pathES3_
.Ltmp501:
@ %bb.676:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_678
@ %bb.677:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_678:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_680
@ %bb.679:
	bl	_ZdlPv
.LBB0_680:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_682
@ %bb.681:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_682:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_684
@ %bb.683:
	bl	_ZdlPv
.LBB0_684:
.Ltmp503:
	ldr	r1, .LCPI0_325
	add	r0, sp, #424
	mov	r2, #2
.LPC0_119:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp504:
@ %bb.685:
.Ltmp506:
	add	r4, sp, #424
	mov	r2, #9
	mov	r3, #0
	mov	r0, r4
	bl	_ZNSt10filesystem11resize_fileERKNS_7__cxx114pathEy
.Ltmp507:
@ %bb.686:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_688
@ %bb.687:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_688:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_690
@ %bb.689:
	bl	_ZdlPv
.LBB0_690:
.Ltmp509:
	ldr	r1, .LCPI0_326
	add	r0, sp, #424
	mov	r2, #2
.LPC0_120:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp510:
@ %bb.691:
.Ltmp512:
	add	r4, sp, #424
	mov	r2, #2
	mov	r3, #0
	mov	r0, r4
	bl	_ZNSt10filesystem11resize_fileERKNS_7__cxx114pathEy
.Ltmp513:
@ %bb.692:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_694
@ %bb.693:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_694:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_696
@ %bb.695:
	bl	_ZdlPv
.LBB0_696:
.Ltmp515:
	ldr	r1, .LCPI0_327
	add	r0, sp, #424
	mov	r2, #2
.LPC0_121:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp516:
@ %bb.697:
.Ltmp518:
	add	r8, sp, #248
	add	r9, sp, #424
	mov	r0, r8
	mov	r1, r9
	bl	_ZL3getRKNSt10filesystem7__cxx114pathE
.Ltmp519:
@ %bb.698:
	ldr	r4, [sp, #252]
.Ltmp521:
	ldr	r1, .LCPI0_328
	add	r0, sp, #128
	mov	r2, #2
.LPC0_122:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp522:
@ %bb.699:
.Ltmp524:
	add	r10, sp, #216
	add	r11, sp, #128
	mov	r0, r10
	mov	r1, r11
	bl	_ZL3getRKNSt10filesystem7__cxx114pathE
.Ltmp525:
@ %bb.700:
	ldr	r7, [sp, #216]
.Ltmp527:
	ldr	r1, .LCPI0_329
	add	r0, sp, #96
	mov	r2, #2
.LPC0_123:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp528:
@ %bb.701:
.Ltmp530:
	add	r6, sp, #64
	add	r5, sp, #96
	mov	r0, r6
	mov	r1, r5
	bl	_ZL3getRKNSt10filesystem7__cxx114pathE
.Ltmp531:
@ %bb.702:
	ldr	r3, [sp, #64]
	mov	r1, r4
	ldr	r0, .LCPI0_330
	mov	r2, r7
.LPC0_124:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #64]
	add	r1, r6, #8
	cmp	r0, r1
	beq	.LBB0_704
@ %bb.703:
	bl	_ZdlPv
.LBB0_704:
	ldr	r1, [sp, #120]
	cmp	r1, #0
	beq	.LBB0_706
@ %bb.705:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_706:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #120]
	ldr	r0, [sp, #96]
	cmp	r0, r1
	beq	.LBB0_708
@ %bb.707:
	bl	_ZdlPv
.LBB0_708:
	ldr	r0, [sp, #216]
	add	r1, r10, #8
	cmp	r0, r1
	beq	.LBB0_710
@ %bb.709:
	bl	_ZdlPv
.LBB0_710:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_712
@ %bb.711:
	add	r0, r11, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_712:
	mov	r0, #0
	add	r1, r11, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_714
@ %bb.713:
	bl	_ZdlPv
.LBB0_714:
	ldr	r0, [sp, #248]
	add	r1, r8, #8
	cmp	r0, r1
	beq	.LBB0_716
@ %bb.715:
	bl	_ZdlPv
.LBB0_716:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_718
@ %bb.717:
	add	r0, r9, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_718:
	mov	r0, #0
	add	r1, r9, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_720
@ %bb.719:
	bl	_ZdlPv
.LBB0_720:
.Ltmp533:
	ldr	r1, .LCPI0_331
	add	r0, sp, #424
	mov	r2, #2
.LPC0_125:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp534:
@ %bb.721:
.Ltmp536:
	add	r4, sp, #424
	mov	r1, #384
	mov	r2, #1
	mov	r0, r4
	bl	_ZNSt10filesystem11permissionsERKNS_7__cxx114pathENS_5permsENS_12perm_optionsE
.Ltmp537:
@ %bb.722:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_724
@ %bb.723:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_724:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_726
@ %bb.725:
	bl	_ZdlPv
.LBB0_726:
.Ltmp539:
	ldr	r1, .LCPI0_332
	add	r0, sp, #424
	mov	r2, #2
.LPC0_126:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp540:
@ %bb.727:
.Ltmp542:
	add	r4, sp, #424
	mov	r1, #33
	mov	r2, #2
	mov	r0, r4
	bl	_ZNSt10filesystem11permissionsERKNS_7__cxx114pathENS_5permsENS_12perm_optionsE
.Ltmp543:
@ %bb.728:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_730
@ %bb.729:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_730:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_732
@ %bb.731:
	bl	_ZdlPv
.LBB0_732:
.Ltmp545:
	ldr	r1, .LCPI0_333
	add	r0, sp, #424
	mov	r2, #2
.LPC0_127:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp546:
@ %bb.733:
.Ltmp548:
	add	r4, sp, #424
	mov	r1, #128
	mov	r2, #4
	mov	r0, r4
	bl	_ZNSt10filesystem11permissionsERKNS_7__cxx114pathENS_5permsENS_12perm_optionsE
.Ltmp549:
@ %bb.734:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_736
@ %bb.735:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_736:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_738
@ %bb.737:
	bl	_ZdlPv
.LBB0_738:
.Ltmp551:
	ldr	r1, .LCPI0_334
	add	r0, sp, #424
	mov	r2, #2
.LPC0_128:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp552:
@ %bb.739:
.Ltmp554:
	add	r4, sp, #424
	add	r0, sp, #128
	mov	r1, r4
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp555:
@ %bb.740:
	ldr	r1, [sp, #132]
	ldr	r0, .LCPI0_335
.LPC0_129:
	add	r0, pc, r0
	bl	printf
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_742
@ %bb.741:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_742:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_744
@ %bb.743:
	bl	_ZdlPv
.LBB0_744:
.Ltmp557:
	ldr	r1, .LCPI0_336
	add	r0, sp, #424
	mov	r2, #2
.LPC0_130:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp558:
@ %bb.745:
.Ltmp560:
	add	r4, sp, #424
	mov	r1, #448
	mov	r2, #1
	mov	r0, r4
	bl	_ZNSt10filesystem11permissionsERKNS_7__cxx114pathENS_5permsENS_12perm_optionsE
.Ltmp561:
@ %bb.746:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_748
@ %bb.747:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_748:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_750
@ %bb.749:
	bl	_ZdlPv
.LBB0_750:
.Ltmp563:
	ldr	r1, .LCPI0_337
	add	r0, sp, #424
	mov	r2, #2
.LPC0_131:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp564:
@ %bb.751:
.Ltmp566:
	movw	r9, #27925
	movw	r6, #35948
	add	r4, sp, #424
	movt	r9, #44929
	movt	r6, #48288
	mov	r2, r9
	mov	r0, r4
	mov	r3, r6
	bl	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathENSt6chrono10time_pointINS_12__file_clockENS4_8durationIxSt5ratioILx1ELx1000000000EEEEEE
.Ltmp567:
@ %bb.752:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_754
@ %bb.753:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_754:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_756
@ %bb.755:
	bl	_ZdlPv
.LBB0_756:
.Ltmp569:
	ldr	r1, .LCPI0_338
	add	r0, sp, #424
	mov	r2, #2
.LPC0_132:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp570:
@ %bb.757:
.Ltmp572:
	add	r8, sp, #424
	add	r0, sp, #248
	mov	r1, r8
	bl	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathE
.Ltmp573:
@ %bb.758:
	ldr	r0, [sp, #248]
	ldr	r1, [sp, #252]
	eor	r0, r0, r9
	eor	r1, r1, r6
	orr	r0, r0, r1
	clz	r0, r0
	lsr	r1, r0, #5
.Ltmp574:
	ldr	r0, .LCPI0_339
.LPC0_133:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp575:
@ %bb.759:
.Ltmp577:
	ldr	r1, .LCPI0_340
	mov	r4, r0
	add	r0, sp, #128
	mov	r2, #2
.LPC0_134:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp578:
@ %bb.760:
.Ltmp580:
	add	r7, sp, #128
	add	r0, sp, #216
	mov	r1, r7
	bl	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathE
.Ltmp581:
@ %bb.761:
	ldr	r0, [sp, #216]
	mov	r5, #0
	ldr	r1, [sp, #220]
	subs	r0, r9, r0
	sbcs	r0, r6, r1
	mov	r1, #0
	movwlt	r1, #1
.Ltmp582:
	mov	r0, r4
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp583:
@ %bb.762:
	mov	r4, r0
	add	r0, sp, #96
	bl	_ZNSt6chrono3_V212system_clock3nowEv
	movw	r1, #0
	ldr	r2, [sp, #96]
	movw	r0, #53939
	movt	r1, #16558
	ldr	r3, [sp, #100]
	movt	r0, #42664
	adds	r1, r2, r1
	adc	r0, r3, r0
	subs	r1, r9, r1
	sbcs	r0, r6, r0
	movwlt	r5, #1
.Ltmp585:
	mov	r0, r4
	mov	r1, r5
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp586:
@ %bb.763:
.Ltmp587:
	ldr	r1, .LCPI0_341
	mov	r2, #1
.LPC0_135:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp588:
@ %bb.764:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_766
@ %bb.765:
	add	r0, r7, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_766:
	mov	r0, #0
	add	r1, r7, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_768
@ %bb.767:
	bl	_ZdlPv
.LBB0_768:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_770
@ %bb.769:
	add	r0, r8, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_770:
	mov	r0, #0
	add	r1, r8, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_772
@ %bb.771:
	bl	_ZdlPv
.LBB0_772:
.Ltmp590:
	ldr	r1, .LCPI0_342
	add	r0, sp, #424
	mov	r2, #2
.LPC0_136:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp591:
@ %bb.773:
.Ltmp593:
	movw	r5, #0
	movw	r6, #34124
	add	r4, sp, #424
	movt	r5, #55655
	movt	r6, #40422
	mov	r2, r5
	mov	r0, r4
	mov	r3, r6
	bl	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathENSt6chrono10time_pointINS_12__file_clockENS4_8durationIxSt5ratioILx1ELx1000000000EEEEEE
.Ltmp594:
@ %bb.774:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_776
@ %bb.775:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_776:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_778
@ %bb.777:
	bl	_ZdlPv
.LBB0_778:
.Ltmp596:
	ldr	r1, .LCPI0_343
	add	r0, sp, #424
	mov	r2, #2
.LPC0_137:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp597:
@ %bb.779:
.Ltmp599:
	add	r9, sp, #424
	add	r0, sp, #64
	mov	r1, r9
	bl	_ZNSt10filesystem15last_write_timeERKNS_7__cxx114pathE
.Ltmp600:
@ %bb.780:
	ldr	r0, [sp, #64]
	ldr	r1, [sp, #68]
	eor	r0, r0, r5
	eor	r1, r1, r6
	orr	r0, r0, r1
	clz	r0, r0
	lsr	r1, r0, #5
.Ltmp601:
	ldr	r0, .LCPI0_344
.LPC0_138:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp602:
@ %bb.781:
.Ltmp604:
	ldr	r1, .LCPI0_345
	mov	r6, r0
	add	r0, sp, #128
	mov	r2, #2
.LPC0_139:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp605:
@ %bb.782:
.Ltmp607:
	ldr	r1, .LCPI0_346
	add	r0, sp, #96
	mov	r2, #2
.LPC0_140:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp608:
@ %bb.783:
.Ltmp610:
	add	r5, sp, #128
	add	r1, sp, #96
	mov	r2, #4
	mov	r0, r5
	bl	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE
	mov	r1, r0
.Ltmp611:
@ %bb.784:
.Ltmp612:
	mov	r0, r6
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp613:
@ %bb.785:
.Ltmp615:
	ldr	r1, .LCPI0_347
	mov	r4, r0
	add	r0, sp, #248
	mov	r2, #2
.LPC0_141:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
.Ltmp616:
@ %bb.786:
.Ltmp618:
	ldr	r1, .LCPI0_348
	add	r0, sp, #216
	mov	r2, #2
.LPC0_142:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
.Ltmp619:
@ %bb.787:
.Ltmp621:
	add	r6, sp, #248
	add	r7, sp, #216
	mov	r2, #4
	mov	r0, r6
	mov	r1, r7
	bl	_ZNSt10filesystem9copy_fileERKNS_7__cxx114pathES3_NS_12copy_optionsE
	mov	r1, r0
.Ltmp622:
@ %bb.788:
.Ltmp623:
	mov	r0, r4
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp624:
@ %bb.789:
.Ltmp625:
	ldr	r1, .LCPI0_349
	mov	r2, #1
.LPC0_143:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp626:
@ %bb.790:
	ldr	r1, [sp, #240]
	cmp	r1, #0
	beq	.LBB0_792
@ %bb.791:
	add	r0, r7, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_792:
	mov	r0, #0
	add	r1, r7, #8
	str	r0, [sp, #240]
	ldr	r0, [sp, #216]
	cmp	r0, r1
	beq	.LBB0_794
@ %bb.793:
	bl	_ZdlPv
.LBB0_794:
	ldr	r1, [sp, #272]
	cmp	r1, #0
	beq	.LBB0_796
@ %bb.795:
	add	r0, r6, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_796:
	mov	r0, #0
	add	r1, r6, #8
	str	r0, [sp, #272]
	ldr	r0, [sp, #248]
	cmp	r0, r1
	beq	.LBB0_798
@ %bb.797:
	bl	_ZdlPv
.LBB0_798:
	add	r0, sp, #96
	ldr	r1, [sp, #120]
	add	r11, r0, #24
	cmp	r1, #0
	beq	.LBB0_800
@ %bb.799:
	mov	r0, r11
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_800:
	mov	r0, #0
	str	r0, [sp, #120]
	add	r0, sp, #96
	add	r1, r0, #8
	ldr	r0, [sp, #96]
	str	r1, [sp, #32]                   @ 4-byte Spill
	cmp	r0, r1
	beq	.LBB0_802
@ %bb.801:
	bl	_ZdlPv
.LBB0_802:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_804
@ %bb.803:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_804:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_806
@ %bb.805:
	bl	_ZdlPv
.LBB0_806:
	ldr	r1, [sp, #448]
	cmp	r1, #0
	beq	.LBB0_808
@ %bb.807:
	add	r0, r9, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_808:
	mov	r0, #0
	add	r1, r9, #8
	str	r0, [sp, #448]
	ldr	r0, [sp, #424]
	cmp	r0, r1
	beq	.LBB0_810
@ %bb.809:
	bl	_ZdlPv
.LBB0_810:
.Ltmp628:
	ldr	r1, .LCPI0_350
	add	r0, sp, #424
	mov	r2, #2
.LPC0_144:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp629:
@ %bb.811:
.Ltmp631:
	add	r4, sp, #424
	add	r0, sp, #192
	mov	r1, r4
	bl	_ZNSt10filesystem5spaceERKNS_7__cxx114pathE
.Ltmp632:
@ %bb.812:
	ldr	r1, [sp, #448]
	add	r6, sp, #192
	cmp	r1, #0
	beq	.LBB0_814
@ %bb.813:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_814:
	ldr	r0, [sp, #424]
	add	r1, r4, #8
	add	r7, r6, #8
	mov	r5, #0
	cmp	r0, r1
	str	r5, [sp, #448]
	beq	.LBB0_816
@ %bb.815:
	bl	_ZdlPv
.LBB0_816:
	ldrd	r0, r1, [r7]
	ldr	r2, [sp, #192]
	ldr	r3, [sp, #196]
	subs	r0, r2, r0
	sbcs	r0, r3, r1
	movwhs	r5, #1
.Ltmp634:
	ldr	r0, .LCPI0_351
	mov	r1, r5
.LPC0_145:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp635:
@ %bb.817:
	add	r4, r6, #16
	ldrd	r6, r7, [r7]
	mov	r1, #0
	ldrd	r2, r3, [r4]
	subs	r2, r6, r2
	sbcs	r2, r7, r3
	movwhs	r1, #1
.Ltmp636:
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp637:
@ %bb.818:
	ldrd	r2, r3, [r4]
.Ltmp638:
	orrs	r1, r2, r3
	movwne	r1, #1
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp639:
@ %bb.819:
	mov	r4, r0
	ldr	r0, .LCPI0_352
	add	r1, sp, #424
.LPC0_146:
	add	r0, pc, r0
	bl	statvfs
	mov	r1, r0
.Ltmp640:
	mov	r0, r4
	bl	_ZNSolsEi
.Ltmp641:
@ %bb.820:
	ldr	r1, [sp, #428]
	ldr	r2, [sp, #432]
	ldr	r3, [sp, #192]
	ldr	r7, [sp, #196]
	umull	r1, r2, r1, r2
	eor	r2, r2, r7
	eor	r1, r1, r3
	orr	r1, r1, r2
	clz	r1, r1
	lsr	r1, r1, #5
.Ltmp642:
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp643:
@ %bb.821:
	ldr	r1, [sp, #468]
.Ltmp644:
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp645:
@ %bb.822:
.Ltmp646:
	ldr	r1, .LCPI0_353
	mov	r2, #1
.LPC0_147:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp647:
@ %bb.823:
	mov	r0, #0
	str	r0, [sp, #188]
	str	r0, [sp, #184]
	str	r0, [sp, #180]
.Ltmp649:
	ldr	r1, .LCPI0_354
	add	r0, sp, #128
	mov	r2, #2
.LPC0_148:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp650:
	add	r5, sp, #96
@ %bb.824:
.Ltmp652:
	add	r9, sp, #128
	add	r0, sp, #248
	mov	r2, #0
	mov	r3, #0
	mov	r1, r9
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorC2ERKNS0_4pathENS_17directory_optionsEPSt10error_code
.Ltmp653:
@ %bb.825:
	ldr	r1, [sp, #152]
	add	r4, r9, #24
	cmp	r1, #0
	beq	.LBB0_827
@ %bb.826:
	mov	r0, r4
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_827:
	mov	r0, #0
	str	r4, [sp, #24]                   @ 4-byte Spill
	str	r0, [sp, #152]
	add	r4, r9, #8
	ldr	r0, [sp, #128]
	cmp	r0, r4
	beq	.LBB0_829
@ %bb.828:
	bl	_ZdlPv
.LBB0_829:
	add	r6, sp, #248
	add	r0, r9, #8
	str	r0, [sp, #28]                   @ 4-byte Spill
	b	.LBB0_834
	.p2align	2
@ %bb.830:
.LCPI0_305:
	.long	.L.str.34-(.LPC0_99+8)
	.p2align	2
.LBB0_831:                              @   in Loop: Header=BB0_834 Depth=1
	mov	r7, #0
.LBB0_832:                              @   in Loop: Header=BB0_834 Depth=1
	mov	r0, #0
	str	r0, [sp, #132]
	str	r0, [sp, #128]
	mov	r0, r9
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	add	r0, sp, #164
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	cmp	r7, #0
	beq	.LBB0_923
.LBB0_833:                              @   in Loop: Header=BB0_834 Depth=1
.Ltmp675:
	mov	r0, r6
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorppEv
.Ltmp676:
.LBB0_834:                              @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_845 Depth 2
                                        @     Child Loop BB0_899 Depth 2
	ldr	r7, [sp, #252]
	ldr	r0, [sp, #248]
	cmp	r7, #0
	str	r0, [sp, #172]
	str	r7, [sp, #176]
	beq	.LBB0_837
@ %bb.835:                              @   in Loop: Header=BB0_834 Depth=1
	ldr	r1, .LCPI0_355
	add	r0, r7, #4
.LPC0_149:
	ldr	r1, [pc, r1]
	ldrb	r1, [r1]
	cmp	r1, #0
	beq	.LBB0_844
@ %bb.836:                              @   in Loop: Header=BB0_834 Depth=1
	ldr	r1, [r0]
	add	r1, r1, #1
	str	r1, [r0]
	b	.LBB0_847
.LBB0_837:                              @   in Loop: Header=BB0_834 Depth=1
	mov	r7, #0
	b	.LBB0_847
	.p2align	2
@ %bb.838:
.LCPI0_306:
	.long	.L.str.6-(.LPC0_100+8)
	.p2align	2
@ %bb.839:
.LCPI0_307:
	.long	.L.str.34-(.LPC0_101+8)
	.p2align	2
@ %bb.840:
.LCPI0_308:
.Ltmp1035:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_102+8)-.Ltmp1035)
	.p2align	2
@ %bb.841:
.LCPI0_309:
	.long	.L.str.34-(.LPC0_103+8)
	.p2align	2
@ %bb.842:
.LCPI0_310:
	.long	.L.str.2-(.LPC0_104+8)
	.p2align	2
@ %bb.843:
.LCPI0_311:
	.long	.L.str.11-(.LPC0_105+8)
	.p2align	2
.LBB0_844:                              @   in Loop: Header=BB0_834 Depth=1
	dmb	ish
.LBB0_845:                              @   Parent Loop BB0_834 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r1, [r0]
	add	r1, r1, #1
	strex	r2, r1, [r0]
	cmp	r2, #0
	bne	.LBB0_845
@ %bb.846:                              @   in Loop: Header=BB0_834 Depth=1
	dmb	ish
	ldr	r7, [sp, #252]
.LBB0_847:                              @   in Loop: Header=BB0_834 Depth=1
	mov	r0, #0
	str	r0, [sp, #132]
	str	r0, [sp, #128]
	mov	r0, r9
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	add	r0, sp, #172
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	cmp	r7, #0
	beq	.LBB0_923
@ %bb.848:                              @   in Loop: Header=BB0_834 Depth=1
	mov	r0, r6
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
	mov	r1, r0
.Ltmp655:
	mov	r0, r9
	bl	_ZNKSt10filesystem7__cxx114path8filenameEv
.Ltmp656:
@ %bb.849:                              @   in Loop: Header=BB0_834 Depth=1
.Ltmp658:
	ldr	r1, .LCPI0_356
	mov	r0, r5
	mov	r2, #2
	mov	r7, r11
.LPC0_150:
	add	r1, pc, r1
	mov	r10, r6
	mov	r8, r4
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp659:
@ %bb.850:                              @   in Loop: Header=BB0_834 Depth=1
	mov	r0, r9
	mov	r1, r5
	bl	_ZNKSt10filesystem7__cxx114path7compareERKS1_
	ldr	r1, [sp, #120]
	mov	r11, r0
	cmp	r1, #0
	beq	.LBB0_852
@ %bb.851:                              @   in Loop: Header=BB0_834 Depth=1
	mov	r0, r7
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_852:                              @   in Loop: Header=BB0_834 Depth=1
	mov	r0, #0
	ldr	r1, [sp, #32]                   @ 4-byte Reload
	str	r0, [sp, #120]
	ldr	r0, [sp, #96]
	cmp	r0, r1
	beq	.LBB0_854
@ %bb.853:                              @   in Loop: Header=BB0_834 Depth=1
	bl	_ZdlPv
.LBB0_854:                              @   in Loop: Header=BB0_834 Depth=1
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_856
@ %bb.855:                              @   in Loop: Header=BB0_834 Depth=1
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_856:                              @   in Loop: Header=BB0_834 Depth=1
	mov	r0, #0
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_858
@ %bb.857:                              @   in Loop: Header=BB0_834 Depth=1
	bl	_ZdlPv
.LBB0_858:                              @   in Loop: Header=BB0_834 Depth=1
	cmp	r11, #0
	mov	r6, r10
	bne	.LBB0_860
@ %bb.859:                              @   in Loop: Header=BB0_834 Depth=1
	mov	r0, r6
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iterator25disable_recursion_pendingEv
.LBB0_860:                              @   in Loop: Header=BB0_834 Depth=1
	mov	r0, r6
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
	mov	r1, r0
.Ltmp661:
	mov	r0, r9
	bl	_ZNKSt10filesystem7__cxx114path8filenameEv
.Ltmp662:
	add	r5, sp, #96
@ %bb.861:                              @   in Loop: Header=BB0_834 Depth=1
.Ltmp664:
	ldr	r1, .LCPI0_357
	mov	r0, r5
	mov	r2, #2
	mov	r4, r8
.LPC0_151:
	add	r1, pc, r1
	mov	r11, r7
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp665:
@ %bb.862:                              @   in Loop: Header=BB0_834 Depth=1
	mov	r0, r9
	mov	r1, r5
	bl	_ZNKSt10filesystem7__cxx114path7compareERKS1_
	ldr	r1, [sp, #120]
	mov	r7, r0
	cmp	r1, #0
	beq	.LBB0_864
@ %bb.863:                              @   in Loop: Header=BB0_834 Depth=1
	mov	r0, r11
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_864:                              @   in Loop: Header=BB0_834 Depth=1
	mov	r0, #0
	ldr	r1, [sp, #32]                   @ 4-byte Reload
	str	r0, [sp, #120]
	ldr	r0, [sp, #96]
	cmp	r0, r1
	beq	.LBB0_866
@ %bb.865:                              @   in Loop: Header=BB0_834 Depth=1
	bl	_ZdlPv
.LBB0_866:                              @   in Loop: Header=BB0_834 Depth=1
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_868
@ %bb.867:                              @   in Loop: Header=BB0_834 Depth=1
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_868:                              @   in Loop: Header=BB0_834 Depth=1
	mov	r0, #0
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_870
@ %bb.869:                              @   in Loop: Header=BB0_834 Depth=1
	bl	_ZdlPv
.LBB0_870:                              @   in Loop: Header=BB0_834 Depth=1
	cmp	r7, #0
	bne	.LBB0_833
@ %bb.871:                              @   in Loop: Header=BB0_834 Depth=1
	mov	r0, r6
	mov	r9, r11
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
	str	r4, [sp, #128]
	ldm	r0, {r4, r11}
	cmp	r4, #0
	bne	.LBB0_873
@ %bb.872:                              @   in Loop: Header=BB0_834 Depth=1
	cmp	r11, #0
	bne	.LBB0_1046
.LBB0_873:                              @   in Loop: Header=BB0_834 Depth=1
	cmp	r11, #16
	mov	r7, r8
	blo	.LBB0_878
@ %bb.874:                              @   in Loop: Header=BB0_834 Depth=1
	cmn	r11, #1
	ble	.LBB0_1048
@ %bb.875:                              @   in Loop: Header=BB0_834 Depth=1
	add	r0, r11, #1
	cmn	r0, #1
	ble	.LBB0_1044
@ %bb.876:                              @   in Loop: Header=BB0_834 Depth=1
.Ltmp667:
	bl	_Znwj
.Ltmp668:
@ %bb.877:                              @   in Loop: Header=BB0_834 Depth=1
	mov	r7, r0
	str	r11, [sp, #136]
	str	r0, [sp, #128]
.LBB0_878:                              @   in Loop: Header=BB0_834 Depth=1
	cmp	r11, #0
	beq	.LBB0_883
@ %bb.879:                              @   in Loop: Header=BB0_834 Depth=1
	cmp	r11, #1
	bne	.LBB0_882
@ %bb.880:                              @   in Loop: Header=BB0_834 Depth=1
	ldrb	r0, [r4]
	strb	r0, [r7]
	b	.LBB0_883
	.p2align	2
@ %bb.881:
.LCPI0_312:
	.long	.L.str.35-(.LPC0_106+8)
	.p2align	2
.LBB0_882:                              @   in Loop: Header=BB0_834 Depth=1
	mov	r0, r7
	mov	r1, r4
	mov	r2, r11
	bl	memcpy
.LBB0_883:                              @   in Loop: Header=BB0_834 Depth=1
	mov	r0, #0
	str	r11, [sp, #132]
	strb	r0, [r7, r11]
	ldr	r7, [sp, #184]
	ldr	r0, [sp, #188]
	cmp	r7, r0
	beq	.LBB0_887
@ %bb.884:                              @   in Loop: Header=BB0_834 Depth=1
	add	r0, r7, #8
	str	r0, [r7]
	ldr	r1, [sp, #128]
	mov	r4, r8
	mov	r11, r9
	mov	r6, r10
	cmp	r1, r8
	beq	.LBB0_891
@ %bb.885:                              @   in Loop: Header=BB0_834 Depth=1
	str	r1, [r7]
	ldr	r5, [sp, #132]
	ldr	r0, [sp, #136]
	str	r0, [r7, #8]
	b	.LBB0_892
	.p2align	2
@ %bb.886:
.LCPI0_313:
	.long	.L.str.11-(.LPC0_107+8)
	.p2align	2
.LBB0_887:                              @   in Loop: Header=BB0_834 Depth=1
.Ltmp670:
	add	r0, sp, #180
	add	r2, sp, #128
	mov	r1, r7
	mov	r4, r8
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.Ltmp671:
@ %bb.888:                              @   in Loop: Header=BB0_834 Depth=1
	ldr	r0, [sp, #128]
	mov	r11, r9
	add	r9, sp, #128
	add	r5, sp, #96
	mov	r6, r10
	cmp	r0, r4
	beq	.LBB0_893
@ %bb.889:                              @   in Loop: Header=BB0_834 Depth=1
	bl	_ZdlPv
	b	.LBB0_893
	.p2align	2
@ %bb.890:
.LCPI0_314:
	.long	.L.str.36-(.LPC0_108+8)
	.p2align	2
.LBB0_891:                              @   in Loop: Header=BB0_834 Depth=1
	ldr	r5, [sp, #132]
	mov	r1, r4
	add	r2, r5, #1
	bl	memcpy
.LBB0_892:                              @   in Loop: Header=BB0_834 Depth=1
	mov	r0, #0
	str	r5, [r7, #4]
	str	r0, [sp, #132]
	add	r0, r7, #24
	add	r9, sp, #128
	str	r4, [sp, #128]
	str	r0, [sp, #184]
	add	r5, sp, #96
.LBB0_893:                              @   in Loop: Header=BB0_834 Depth=1
.Ltmp673:
	mov	r0, r6
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iterator3popEv
.Ltmp674:
@ %bb.894:                              @   in Loop: Header=BB0_834 Depth=1
	ldr	r7, [sp, #252]
	ldr	r0, [sp, #248]
	cmp	r7, #0
	str	r0, [sp, #164]
	str	r7, [sp, #168]
	beq	.LBB0_831
@ %bb.895:                              @   in Loop: Header=BB0_834 Depth=1
	ldr	r1, .LCPI0_358
	add	r0, r7, #4
.LPC0_154:
	ldr	r1, [pc, r1]
	ldrb	r1, [r1]
	cmp	r1, #0
	beq	.LBB0_898
@ %bb.896:                              @   in Loop: Header=BB0_834 Depth=1
	ldr	r1, [r0]
	add	r1, r1, #1
	str	r1, [r0]
	b	.LBB0_832
	.p2align	2
@ %bb.897:
.LCPI0_315:
	.long	.L.str.10-(.LPC0_109+8)
	.p2align	2
.LBB0_898:                              @   in Loop: Header=BB0_834 Depth=1
	dmb	ish
.LBB0_899:                              @   Parent Loop BB0_834 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r1, [r0]
	add	r1, r1, #1
	strex	r2, r1, [r0]
	cmp	r2, #0
	bne	.LBB0_899
@ %bb.900:                              @   in Loop: Header=BB0_834 Depth=1
	dmb	ish
	ldr	r7, [sp, #252]
	b	.LBB0_832
	.p2align	2
@ %bb.901:
.LCPI0_316:
	.long	.L.str.37-(.LPC0_110+8)
	.p2align	2
@ %bb.902:
.LCPI0_317:
	.long	.L.str.4-(.LPC0_111+8)
	.p2align	2
@ %bb.903:
.LCPI0_318:
	.long	.L.str.38-(.LPC0_112+8)
	.p2align	2
@ %bb.904:
.LCPI0_319:
	.long	.L.str.39-(.LPC0_113+8)
	.p2align	2
@ %bb.905:
.LCPI0_320:
	.long	.L.str.35-(.LPC0_114+8)
	.p2align	2
@ %bb.906:
.LCPI0_321:
	.long	.L.str.40-(.LPC0_115+8)
	.p2align	2
@ %bb.907:
.LCPI0_322:
	.long	.L.str.36-(.LPC0_116+8)
	.p2align	2
@ %bb.908:
.LCPI0_323:
	.long	.L.str.38-(.LPC0_117+8)
	.p2align	2
@ %bb.909:
.LCPI0_324:
	.long	.L.str.41-(.LPC0_118+8)
	.p2align	2
@ %bb.910:
.LCPI0_325:
	.long	.L.str.34-(.LPC0_119+8)
	.p2align	2
@ %bb.911:
.LCPI0_326:
	.long	.L.str.4-(.LPC0_120+8)
	.p2align	2
@ %bb.912:
.LCPI0_327:
	.long	.L.str.34-(.LPC0_121+8)
	.p2align	2
@ %bb.913:
.LCPI0_328:
	.long	.L.str.15-(.LPC0_122+8)
	.p2align	2
@ %bb.914:
.LCPI0_329:
	.long	.L.str.43-(.LPC0_123+8)
	.p2align	2
@ %bb.915:
.LCPI0_330:
	.long	.L.str.42-(.LPC0_124+8)
	.p2align	2
@ %bb.916:
.LCPI0_331:
	.long	.L.str.34-(.LPC0_125+8)
	.p2align	2
@ %bb.917:
.LCPI0_332:
	.long	.L.str.34-(.LPC0_126+8)
	.p2align	2
@ %bb.918:
.LCPI0_333:
	.long	.L.str.34-(.LPC0_127+8)
	.p2align	2
@ %bb.919:
.LCPI0_334:
	.long	.L.str.34-(.LPC0_128+8)
	.p2align	2
@ %bb.920:
.LCPI0_335:
	.long	.L.str.44-(.LPC0_129+8)
	.p2align	2
@ %bb.921:
.LCPI0_336:
	.long	.L.str.34-(.LPC0_130+8)
	.p2align	2
@ %bb.922:
.LCPI0_337:
	.long	.L.str.4-(.LPC0_131+8)
	.p2align	2
.LBB0_923:
	add	r0, sp, #248
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	ldr	r0, [sp, #180]
	ldr	r1, [sp, #184]
	sub	r0, r1, r0
	movw	r1, #43691
	movt	r1, #43690
	asr	r0, r0, #3
	mul	r1, r0, r1
.Ltmp685:
	ldr	r0, .LCPI0_155
.LPC0_155:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp686:
@ %bb.924:
.Ltmp687:
	ldr	r1, .LCPI0_156
	mov	r2, #1
.LPC0_156:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp688:
@ %bb.925:
.Ltmp690:
	ldr	r1, .LCPI0_157
	add	r0, sp, #96
	mov	r2, #2
.LPC0_157:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
.Ltmp691:
@ %bb.926:
.Ltmp693:
	add	r4, sp, #96
	add	r0, sp, #128
	mov	r1, r4
	bl	_ZNSt10filesystem7__cxx114pathC2ERKS1_
.Ltmp694:
@ %bb.927:
	mov	r0, #0
	strb	r0, [sp, #156]
.Ltmp696:
	add	r0, sp, #248
	add	r1, sp, #128
	bl	_ZNSt10filesystem14symlink_statusERKNS_7__cxx114pathE
.Ltmp697:
@ %bb.928:
	ldr	r1, [sp, #120]
	ldrb	r0, [sp, #248]
	cmp	r1, #0
	strb	r0, [sp, #156]
	beq	.LBB0_930
@ %bb.929:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_930:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #120]
	ldr	r0, [sp, #96]
	cmp	r0, r1
	beq	.LBB0_932
@ %bb.931:
	bl	_ZdlPv
.LBB0_932:
.Ltmp699:
	ldr	r0, .LCPI0_158
	add	r1, sp, #128
.LPC0_158:
	ldr	r0, [pc, r0]
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp700:
@ %bb.933:
	mov	r4, r0
	ldrb	r0, [sp, #156]
	cmp	r0, #3
	cmpne	r0, #0
	bne	.LBB0_936
@ %bb.934:
.Ltmp701:
	add	r0, sp, #96
	add	r1, sp, #128
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp702:
@ %bb.935:
	ldrb	r0, [sp, #96]
.LBB0_936:
	sub	r0, r0, #1
	mov	r1, #0
	cmp	r0, #254
	movwlo	r1, #1
.Ltmp703:
	mov	r0, r4
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp704:
@ %bb.937:
	mov	r4, r0
	ldrb	r0, [sp, #156]
	cmp	r0, #3
	cmpne	r0, #0
	bne	.LBB0_940
@ %bb.938:
.Ltmp705:
	add	r0, sp, #96
	add	r1, sp, #128
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp706:
@ %bb.939:
	ldrb	r0, [sp, #96]
.LBB0_940:
.Ltmp707:
	sub	r0, r0, #1
	clz	r0, r0
	lsr	r1, r0, #5
	mov	r0, r4
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp708:
@ %bb.941:
.Ltmp709:
	mov	r4, r0
	add	r0, sp, #128
	bl	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathE
.Ltmp710:
@ %bb.942:
.Ltmp711:
	mov	r2, r0
	mov	r0, r4
	mov	r3, r1
	bl	_ZNSo9_M_insertIyEERSoT_
.Ltmp712:
@ %bb.943:
.Ltmp713:
	ldr	r1, .LCPI0_159
	mov	r5, r0
	add	r0, sp, #248
	mov	r2, #2
.LPC0_159:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp714:
@ %bb.944:
.Ltmp716:
	add	r4, sp, #248
	add	r0, sp, #96
	mov	r1, r4
	bl	_ZNSt10filesystem7__cxx114pathC2ERKS1_
.Ltmp717:
@ %bb.945:
	mov	r0, #0
	strb	r0, [sp, #124]
.Ltmp719:
	add	r0, sp, #216
	add	r1, sp, #96
	bl	_ZNSt10filesystem14symlink_statusERKNS_7__cxx114pathE
.Ltmp720:
@ %bb.946:
	add	r6, sp, #96
	add	r8, sp, #128
	ldrb	r0, [sp, #216]
	strb	r0, [sp, #124]
	mov	r0, r8
	mov	r1, r6
	bl	_ZNKSt10filesystem7__cxx114path7compareERKS1_
	lsr	r1, r0, #31
.Ltmp722:
	mov	r0, r5
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp723:
@ %bb.947:
.Ltmp724:
	ldr	r1, .LCPI0_160
	mov	r2, #1
.LPC0_160:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp725:
@ %bb.948:
	ldr	r1, [sp, #120]
	cmp	r1, #0
	beq	.LBB0_950
@ %bb.949:
	add	r0, r6, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_950:
	mov	r0, #0
	add	r1, r6, #8
	str	r0, [sp, #120]
	ldr	r0, [sp, #96]
	cmp	r0, r1
	beq	.LBB0_952
@ %bb.951:
	bl	_ZdlPv
.LBB0_952:
	ldr	r1, [sp, #272]
	cmp	r1, #0
	beq	.LBB0_954
@ %bb.953:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_954:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #272]
	ldr	r0, [sp, #248]
	cmp	r0, r1
	beq	.LBB0_956
@ %bb.955:
	bl	_ZdlPv
.LBB0_956:
.Ltmp727:
	ldr	r1, .LCPI0_161
	add	r0, sp, #96
	mov	r2, #2
.LPC0_161:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp728:
@ %bb.957:
.Ltmp730:
	add	r5, sp, #96
	mov	r0, r5
	bl	_ZNSt10filesystem10remove_allERKNS_7__cxx114pathE
.Ltmp731:
@ %bb.958:
.Ltmp732:
	mov	r2, r0
	ldr	r0, .LCPI0_162
	mov	r3, r1
.LPC0_162:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertIyEERSoT_
.Ltmp733:
@ %bb.959:
.Ltmp734:
	ldr	r1, .LCPI0_163
	mov	r2, #1
	mov	r4, r0
.LPC0_163:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp735:
@ %bb.960:
.Ltmp737:
	ldr	r1, .LCPI0_164
	add	r0, sp, #248
	mov	r2, #2
.LPC0_164:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp738:
@ %bb.961:
.Ltmp740:
	add	r6, sp, #248
	mov	r0, r6
	bl	_ZNSt10filesystem10remove_allERKNS_7__cxx114pathE
.Ltmp741:
@ %bb.962:
.Ltmp742:
	mov	r2, r0
	mov	r0, r4
	mov	r3, r1
	bl	_ZNSo9_M_insertIyEERSoT_
.Ltmp743:
@ %bb.963:
.Ltmp744:
	ldr	r1, .LCPI0_165
	mov	r2, #1
	mov	r7, r0
.LPC0_165:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp745:
@ %bb.964:
.Ltmp747:
	ldr	r1, .LCPI0_166
	add	r0, sp, #216
	mov	r2, #2
.LPC0_166:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp748:
@ %bb.965:
.Ltmp750:
	add	r4, sp, #216
	add	r0, sp, #64
	mov	r1, r4
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp751:
@ %bb.966:
	ldrb	r0, [sp, #64]
	subs	r1, r0, #255
	movwne	r1, #1
	cmp	r0, #0
	movwne	r0, #1
	and	r1, r0, r1
.Ltmp752:
	mov	r0, r7
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp753:
@ %bb.967:
.Ltmp754:
	ldr	r1, .LCPI0_167
	mov	r2, #1
.LPC0_167:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp755:
@ %bb.968:
	ldr	r1, [sp, #240]
	cmp	r1, #0
	beq	.LBB0_970
@ %bb.969:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_970:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #240]
	ldr	r0, [sp, #216]
	cmp	r0, r1
	beq	.LBB0_972
@ %bb.971:
	bl	_ZdlPv
.LBB0_972:
	ldr	r1, [sp, #272]
	cmp	r1, #0
	beq	.LBB0_974
@ %bb.973:
	add	r0, r6, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_974:
	mov	r0, #0
	add	r1, r6, #8
	str	r0, [sp, #272]
	ldr	r0, [sp, #248]
	cmp	r0, r1
	beq	.LBB0_976
@ %bb.975:
	bl	_ZdlPv
.LBB0_976:
	ldr	r1, [sp, #120]
	cmp	r1, #0
	beq	.LBB0_978
@ %bb.977:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_978:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #120]
	ldr	r0, [sp, #96]
	cmp	r0, r1
	beq	.LBB0_980
@ %bb.979:
	bl	_ZdlPv
.LBB0_980:
.Ltmp757:
	ldr	r1, .LCPI0_168
	add	r0, sp, #96
	mov	r2, #2
.LPC0_168:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
.Ltmp758:
@ %bb.981:
.Ltmp760:
	add	r4, sp, #96
	mov	r0, r4
	bl	_ZNSt10filesystem12current_pathERKNS_7__cxx114pathE
.Ltmp761:
@ %bb.982:
	ldr	r1, [sp, #120]
	cmp	r1, #0
	beq	.LBB0_984
@ %bb.983:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_984:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #120]
	ldr	r0, [sp, #96]
	cmp	r0, r1
	beq	.LBB0_986
@ %bb.985:
	bl	_ZdlPv
.LBB0_986:
.Ltmp763:
	add	r0, sp, #396
	bl	_ZNSt10filesystem10remove_allERKNS_7__cxx114pathE
.Ltmp764:
@ %bb.987:
	rsbs	r0, r0, #10
	mov	r2, #0
	rscs	r0, r1, #0
	movwlo	r2, #1
.Ltmp765:
	ldr	r0, .LCPI0_169
	mov	r1, r2
.LPC0_169:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp766:
@ %bb.988:
.Ltmp767:
	add	r9, sp, #396
	mov	r4, r0
	add	r0, sp, #96
	mov	r1, r9
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp768:
@ %bb.989:
	ldrb	r0, [sp, #96]
	subs	r1, r0, #255
	movwne	r1, #1
	cmp	r0, #0
	movwne	r0, #1
	and	r1, r0, r1
.Ltmp769:
	mov	r0, r4
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp770:
@ %bb.990:
.Ltmp771:
	ldr	r1, .LCPI0_170
	mov	r2, #1
.LPC0_170:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp772:
@ %bb.991:
.Ltmp774:
	ldr	r1, .LCPI0_171
	add	r0, sp, #248
	mov	r2, #2
.LPC0_171:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
.Ltmp775:
@ %bb.992:
.Ltmp777:
	add	r10, sp, #248
	add	r0, sp, #96
	mov	r1, r10
	bl	_ZNKSt10filesystem7__cxx114path16lexically_normalEv
.Ltmp778:
@ %bb.993:
.Ltmp780:
	ldr	r0, .LCPI0_172
	add	r11, sp, #96
	mov	r1, r11
.LPC0_172:
	ldr	r0, [pc, r0]
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp781:
@ %bb.994:
.Ltmp783:
	ldr	r1, .LCPI0_173
	mov	r6, r0
	add	r0, sp, #64
	mov	r2, #2
.LPC0_173:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
.Ltmp784:
@ %bb.995:
.Ltmp786:
	ldr	r1, .LCPI0_174
	add	r0, sp, #36
	mov	r2, #2
.LPC0_174:
	add	r1, pc, r1
	bl	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
.Ltmp787:
@ %bb.996:
.Ltmp789:
	add	r4, sp, #64
	add	r5, sp, #36
	add	r0, sp, #216
	mov	r1, r4
	mov	r2, r5
	bl	_ZNKSt10filesystem7__cxx114path18lexically_relativeERKS1_
.Ltmp790:
@ %bb.997:
.Ltmp792:
	add	r7, sp, #216
	mov	r0, r6
	mov	r1, r7
	bl	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
.Ltmp793:
@ %bb.998:
.Ltmp794:
	ldr	r1, .LCPI0_175
	mov	r2, #1
.LPC0_175:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp795:
@ %bb.999:
	ldr	r1, [sp, #240]
	cmp	r1, #0
	beq	.LBB0_1001
@ %bb.1000:
	add	r0, r7, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_1001:
	mov	r0, #0
	add	r1, r7, #8
	str	r0, [sp, #240]
	ldr	r0, [sp, #216]
	cmp	r0, r1
	beq	.LBB0_1003
@ %bb.1002:
	bl	_ZdlPv
.LBB0_1003:
	ldr	r1, [sp, #60]
	cmp	r1, #0
	beq	.LBB0_1005
@ %bb.1004:
	add	r0, r5, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_1005:
	mov	r0, #0
	add	r1, r5, #8
	str	r0, [sp, #60]
	ldr	r0, [sp, #36]
	cmp	r0, r1
	beq	.LBB0_1007
@ %bb.1006:
	bl	_ZdlPv
.LBB0_1007:
	ldr	r1, [sp, #88]
	cmp	r1, #0
	beq	.LBB0_1009
@ %bb.1008:
	add	r0, r4, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_1009:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [sp, #88]
	ldr	r0, [sp, #64]
	cmp	r0, r1
	beq	.LBB0_1011
@ %bb.1010:
	bl	_ZdlPv
.LBB0_1011:
	ldr	r1, [sp, #120]
	cmp	r1, #0
	beq	.LBB0_1013
@ %bb.1012:
	add	r0, r11, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_1013:
	mov	r0, #0
	add	r1, r11, #8
	str	r0, [sp, #120]
	ldr	r0, [sp, #96]
	cmp	r0, r1
	beq	.LBB0_1015
@ %bb.1014:
	bl	_ZdlPv
.LBB0_1015:
	ldr	r1, [sp, #272]
	cmp	r1, #0
	beq	.LBB0_1017
@ %bb.1016:
	add	r0, r10, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_1017:
	mov	r0, #0
	add	r1, r10, #8
	str	r0, [sp, #272]
	ldr	r0, [sp, #248]
	cmp	r0, r1
	beq	.LBB0_1019
@ %bb.1018:
	bl	_ZdlPv
.LBB0_1019:
	ldr	r1, [sp, #152]
	cmp	r1, #0
	beq	.LBB0_1021
@ %bb.1020:
	add	r0, r8, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_1021:
	mov	r0, #0
	add	r1, r8, #8
	str	r0, [sp, #152]
	ldr	r0, [sp, #128]
	cmp	r0, r1
	beq	.LBB0_1023
@ %bb.1022:
	bl	_ZdlPv
.LBB0_1023:
	ldr	r4, [sp, #180]
	ldr	r5, [sp, #184]
	cmp	r4, r5
	bne	.LBB0_1033
@ %bb.1024:
	cmp	r4, #0
	beq	.LBB0_1026
.LBB0_1025:
	mov	r0, r4
	bl	_ZdlPv
.LBB0_1026:
	ldr	r1, [sp, #420]
	cmp	r1, #0
	beq	.LBB0_1028
@ %bb.1027:
	add	r0, r9, #24
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB0_1028:
	mov	r0, #0
	add	r1, r9, #8
	str	r0, [sp, #420]
	ldr	r0, [sp, #396]
	cmp	r0, r1
	beq	.LBB0_1030
@ %bb.1029:
	bl	_ZdlPv
.LBB0_1030:
	mov	r0, #0
	add	sp, sp, #908
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.1031:
.LCPI0_338:
	.long	.L.str.15-(.LPC0_132+8)
	.p2align	2
.LBB0_1032:                             @   in Loop: Header=BB0_1033 Depth=1
	add	r4, r4, #16
	cmp	r4, r5
	beq	.LBB0_1035
.LBB0_1033:                             @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r4], #8
	cmp	r0, r4
	beq	.LBB0_1032
@ %bb.1034:                             @   in Loop: Header=BB0_1033 Depth=1
	bl	_ZdlPv
	b	.LBB0_1032
.LBB0_1035:
	ldr	r4, [sp, #180]
	cmp	r4, #0
	bne	.LBB0_1025
	b	.LBB0_1026
	.p2align	2
@ %bb.1036:
.LCPI0_339:
.Ltmp1036:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_133+8)-.Ltmp1036)
	.p2align	2
@ %bb.1037:
.LCPI0_340:
	.long	.L.str.34-(.LPC0_134+8)
	.p2align	2
.LBB0_1038:
	dmb	ish
.LBB0_1039:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r7]
	sub	r1, r0, #1
	strex	r2, r1, [r7]
	cmp	r2, #0
	bne	.LBB0_1039
@ %bb.1040:
	dmb	ish
	cmp	r0, #1
	beq	.LBB0_380
	b	.LBB0_381
.LBB0_1041:
	dmb	ish
.LBB0_1042:                             @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r7]
	sub	r1, r0, #1
	strex	r2, r1, [r7]
	cmp	r2, #0
	bne	.LBB0_1042
@ %bb.1043:
	dmb	ish
	cmp	r0, #1
	beq	.LBB0_533
	b	.LBB0_534
.LBB0_1044:
.Ltmp678:
	bl	_ZSt17__throw_bad_allocv
.Ltmp679:
@ %bb.1045:
.LBB0_1046:
.Ltmp682:
	ldr	r0, .LCPI0_152
.LPC0_152:
	add	r0, pc, r0
	bl	_ZSt19__throw_logic_errorPKc
.Ltmp683:
@ %bb.1047:
.LBB0_1048:
.Ltmp680:
	ldr	r0, .LCPI0_153
.LPC0_153:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp681:
@ %bb.1049:
.LBB0_1050:
.Ltmp334:
	add	r0, sp, #276
	b	.LBB0_1326
.LBB0_1051:
.Ltmp325:
	add	r0, sp, #304
	bl	_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev
	b	.LBB0_1327
.LBB0_1052:
.Ltmp300:
	b	.LBB0_1327
.LBB0_1053:
.Ltmp286:
	b	.LBB0_1327
.LBB0_1054:
.Ltmp280:
	b	.LBB0_1327
.LBB0_1055:
.Ltmp791:
	b	.LBB0_1286
.LBB0_1056:
.Ltmp788:
	b	.LBB0_1287
.LBB0_1057:
.Ltmp785:
	b	.LBB0_1288
.LBB0_1058:
.Ltmp782:
	b	.LBB0_1288
.LBB0_1059:
.Ltmp779:
	b	.LBB0_1290
.LBB0_1060:
.Ltmp776:
	b	.LBB0_1345
.LBB0_1061:
.Ltmp762:
	b	.LBB0_1318
	.p2align	2
@ %bb.1062:
.LCPI0_341:
	.long	.L.str.2-(.LPC0_135+8)
	.p2align	2
.LBB0_1063:
.Ltmp759:
	b	.LBB0_1345
.LBB0_1064:
.Ltmp749:
	b	.LBB0_1316
.LBB0_1065:
.Ltmp739:
	b	.LBB0_1318
.LBB0_1066:
.Ltmp729:
	b	.LBB0_1345
.LBB0_1067:
.Ltmp721:
	b	.LBB0_1288
.LBB0_1068:
.Ltmp718:
	b	.LBB0_1290
.LBB0_1069:
.Ltmp715:
	b	.LBB0_1345
.LBB0_1070:
.Ltmp698:
	add	r0, sp, #128
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1072
.LBB0_1071:
.Ltmp695:
.LBB0_1072:
	add	r0, sp, #96
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1354
.LBB0_1073:
.Ltmp692:
	b	.LBB0_1354
.LBB0_1074:
.Ltmp654:
	add	r0, sp, #128
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1354
.LBB0_1075:
.Ltmp651:
	b	.LBB0_1354
.LBB0_1076:
.Ltmp633:
	b	.LBB0_1327
.LBB0_1077:
.Ltmp630:
	b	.LBB0_1355
.LBB0_1078:
.Ltmp620:
	b	.LBB0_1322
.LBB0_1079:
.Ltmp617:
	b	.LBB0_1324
.LBB0_1080:
.Ltmp609:
	b	.LBB0_1325
.LBB0_1081:
.Ltmp606:
	b	.LBB0_1327
.LBB0_1082:
.Ltmp598:
	b	.LBB0_1355
.LBB0_1083:
.Ltmp595:
	b	.LBB0_1327
.LBB0_1084:
.Ltmp592:
	b	.LBB0_1355
	.p2align	2
@ %bb.1085:
.LCPI0_342:
	.long	.L.str.34-(.LPC0_136+8)
	.p2align	2
.LBB0_1086:
.Ltmp579:
	b	.LBB0_1327
.LBB0_1087:
.Ltmp571:
	b	.LBB0_1355
.LBB0_1088:
.Ltmp568:
	b	.LBB0_1327
.LBB0_1089:
.Ltmp565:
	b	.LBB0_1355
.LBB0_1090:
.Ltmp562:
	b	.LBB0_1327
.LBB0_1091:
.Ltmp559:
	b	.LBB0_1355
.LBB0_1092:
.Ltmp556:
	b	.LBB0_1327
.LBB0_1093:
.Ltmp553:
	b	.LBB0_1355
.LBB0_1094:
.Ltmp550:
	b	.LBB0_1327
.LBB0_1095:
.Ltmp547:
	b	.LBB0_1355
.LBB0_1096:
.Ltmp544:
	b	.LBB0_1327
.LBB0_1097:
.Ltmp541:
	b	.LBB0_1355
.LBB0_1098:
.Ltmp538:
	b	.LBB0_1327
.LBB0_1099:
.Ltmp535:
	b	.LBB0_1355
.LBB0_1100:
.Ltmp532:
	add	r0, sp, #96
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1102
.LBB0_1101:
.Ltmp529:
.LBB0_1102:
	ldr	r0, [sp, #216]
	add	r1, r10, #8
	cmp	r0, r1
	beq	.LBB0_1106
@ %bb.1103:
	bl	_ZdlPv
	b	.LBB0_1106
	.p2align	2
@ %bb.1104:
.LCPI0_343:
	.long	.L.str.34-(.LPC0_137+8)
	.p2align	2
.LBB0_1105:
.Ltmp526:
.LBB0_1106:
	add	r0, sp, #128
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1108
.LBB0_1107:
.Ltmp523:
.LBB0_1108:
	ldr	r0, [sp, #248]
	add	r1, r8, #8
	cmp	r0, r1
	beq	.LBB0_1327
@ %bb.1109:
	bl	_ZdlPv
	b	.LBB0_1327
.LBB0_1110:
.Ltmp520:
	b	.LBB0_1327
.LBB0_1111:
.Ltmp517:
	b	.LBB0_1355
.LBB0_1112:
.Ltmp514:
	b	.LBB0_1327
.LBB0_1113:
.Ltmp511:
	b	.LBB0_1355
.LBB0_1114:
.Ltmp508:
	b	.LBB0_1327
.LBB0_1115:
.Ltmp505:
	b	.LBB0_1355
.LBB0_1116:
.Ltmp502:
	b	.LBB0_1325
.LBB0_1117:
.Ltmp499:
	b	.LBB0_1327
	.p2align	2
@ %bb.1118:
.LCPI0_344:
.Ltmp1037:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_138+8)-.Ltmp1037)
	.p2align	2
.LBB0_1119:
.Ltmp496:
	b	.LBB0_1355
.LBB0_1120:
.Ltmp493:
	b	.LBB0_1327
	.p2align	2
@ %bb.1121:
.LCPI0_345:
	.long	.L.str.4-(.LPC0_139+8)
	.p2align	2
.LBB0_1122:
.Ltmp490:
	b	.LBB0_1355
.LBB0_1123:
.Ltmp487:
	b	.LBB0_1327
.LBB0_1124:
.Ltmp484:
	b	.LBB0_1355
.LBB0_1125:
.Ltmp481:
	b	.LBB0_1325
.LBB0_1126:
.Ltmp478:
	b	.LBB0_1327
	.p2align	2
@ %bb.1127:
.LCPI0_346:
	.long	.L.str.34-(.LPC0_140+8)
	.p2align	2
.LBB0_1128:
.Ltmp475:
	b	.LBB0_1355
.LBB0_1129:
.Ltmp472:
	b	.LBB0_1325
.LBB0_1130:
.Ltmp469:
	b	.LBB0_1327
.LBB0_1131:
.Ltmp466:
	b	.LBB0_1355
.LBB0_1132:
.Ltmp463:
	b	.LBB0_1325
.LBB0_1133:
.Ltmp460:
	b	.LBB0_1327
.LBB0_1134:
.Ltmp457:
	b	.LBB0_1355
.LBB0_1135:
.Ltmp454:
	b	.LBB0_1325
.LBB0_1136:
.Ltmp451:
	b	.LBB0_1327
.LBB0_1137:
.Ltmp448:
	b	.LBB0_1355
.LBB0_1138:
.Ltmp440:
	b	.LBB0_1324
.LBB0_1139:
.Ltmp437:
	b	.LBB0_1325
	.p2align	2
@ %bb.1140:
.LCPI0_347:
	.long	.L.str.4-(.LPC0_141+8)
	.p2align	2
.LBB0_1141:
.Ltmp429:
	b	.LBB0_1327
.LBB0_1142:
.Ltmp426:
	b	.LBB0_1355
	.p2align	2
@ %bb.1143:
.LCPI0_348:
	.long	.L.str.34-(.LPC0_142+8)
	.p2align	2
.LBB0_1144:
.Ltmp423:
	ldr	r0, [sp, #64]
	add	r1, r6, #8
	cmp	r0, r1
	beq	.LBB0_1321
@ %bb.1145:
	bl	_ZdlPv
	b	.LBB0_1321
.LBB0_1146:
.Ltmp420:
	b	.LBB0_1321
.LBB0_1147:
.Ltmp417:
	b	.LBB0_1322
.LBB0_1148:
.Ltmp409:
	b	.LBB0_1324
.LBB0_1149:
.Ltmp406:
	b	.LBB0_1325
.LBB0_1150:
.Ltmp389:
	mov	r4, r0
	add	r0, sp, #424
	mov	r5, r1
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1156
	.p2align	2
@ %bb.1151:
.LCPI0_349:
	.long	.L.str.2-(.LPC0_143+8)
	.p2align	2
.LBB0_1152:
.Ltmp354:
	mov	r4, r0
	add	r0, sp, #424
	mov	r5, r1
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1161
.LBB0_1153:
.Ltmp343:
	mov	r4, r0
	add	r0, sp, #424
	mov	r5, r1
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1163
.LBB0_1154:
.Ltmp398:
	b	.LBB0_1327
.LBB0_1155:
.Ltmp386:
	mov	r5, r1
	mov	r4, r0
.LBB0_1156:
	add	r0, sp, #876
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1167
.LBB0_1157:
.Ltmp378:
	mov	r4, r0
	add	r0, sp, #820
	mov	r5, r1
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1170
.LBB0_1158:
.Ltmp370:
	mov	r4, r0
	add	r0, sp, #784
	mov	r5, r1
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1175
.LBB0_1159:
.Ltmp362:
	mov	r4, r0
	add	r0, sp, #756
	mov	r5, r1
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1180
.LBB0_1160:
.Ltmp351:
	mov	r5, r1
	mov	r4, r0
.LBB0_1161:
	add	r0, sp, #728
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1183
.LBB0_1162:
.Ltmp340:
	mov	r5, r1
	mov	r4, r0
.LBB0_1163:
	add	r0, sp, #700
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1187
.LBB0_1164:
.Ltmp395:
	b	.LBB0_1355
	.p2align	2
@ %bb.1165:
.LCPI0_350:
	.long	.L.str.16-(.LPC0_144+8)
	.p2align	2
.LBB0_1166:
.Ltmp383:
	mov	r5, r1
	mov	r4, r0
.LBB0_1167:
	cmp	r5, #1
	bne	.LBB0_1355
@ %bb.1168:
	mov	r0, r4
	bl	__cxa_begin_catch
	mov	r4, r0
	ldr	r0, [r0]
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	mov	r5, r0
	mov	r0, r4
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev
	ldr	r6, [r0]
	mov	r0, r4
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev
	ldr	r3, [r0]
	mov	r1, r5
	ldr	r0, [r4, #8]
	mov	r2, r6
	str	r0, [sp]
	ldr	r0, .LCPI0_93
.LPC0_93:
	add	r0, pc, r0
	bl	printf
.Ltmp390:
	bl	__cxa_end_catch
.Ltmp391:
	b	.LBB0_562
.LBB0_1169:
.Ltmp375:
	mov	r5, r1
	mov	r4, r0
.LBB0_1170:
	cmp	r5, #1
	bne	.LBB0_1355
@ %bb.1171:
	mov	r0, r4
	bl	__cxa_begin_catch
	mov	r4, r0
	ldr	r0, [r0]
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	mov	r5, r0
	mov	r0, r4
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev
	ldr	r6, [r0]
	mov	r0, r4
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev
	ldr	r3, [r0]
	mov	r1, r5
	ldr	r0, [r4, #8]
	mov	r2, r6
	str	r0, [sp]
	ldr	r0, .LCPI0_89
.LPC0_89:
	add	r0, pc, r0
	bl	printf
.Ltmp379:
	bl	__cxa_end_catch
.Ltmp380:
	b	.LBB0_550
	.p2align	2
@ %bb.1172:
.LCPI0_351:
.Ltmp1038:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_145+8)-.Ltmp1038)
	.p2align	2
@ %bb.1173:
.LCPI0_352:
	.long	.L.str.16-(.LPC0_146+8)
	.p2align	2
.LBB0_1174:
.Ltmp367:
	mov	r5, r1
	mov	r4, r0
.LBB0_1175:
	cmp	r5, #1
	bne	.LBB0_1355
@ %bb.1176:
	mov	r0, r4
	bl	__cxa_begin_catch
	mov	r4, r0
	ldr	r0, [r0]
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	mov	r5, r0
	mov	r0, r4
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev
	ldr	r6, [r0]
	mov	r0, r4
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev
	ldr	r3, [r0]
	mov	r1, r5
	ldr	r0, [r4, #8]
	mov	r2, r6
	str	r0, [sp]
	ldr	r0, .LCPI0_86
.LPC0_86:
	add	r0, pc, r0
	bl	printf
.Ltmp371:
	bl	__cxa_end_catch
.Ltmp372:
	b	.LBB0_539
	.p2align	2
@ %bb.1177:
.LCPI0_353:
	.long	.L.str.2-(.LPC0_147+8)
	.p2align	2
@ %bb.1178:
.LCPI0_354:
	.long	.L.str.16-(.LPC0_148+8)
	.p2align	2
.LBB0_1179:
.Ltmp359:
	mov	r5, r1
	mov	r4, r0
.LBB0_1180:
	cmp	r5, #1
	bne	.LBB0_1355
@ %bb.1181:
	mov	r0, r4
	bl	__cxa_begin_catch
	mov	r4, r0
	ldr	r0, [r0]
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	mov	r5, r0
	mov	r0, r4
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev
	ldr	r6, [r0]
	mov	r0, r4
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev
	ldr	r3, [r0]
	mov	r1, r5
	ldr	r0, [r4, #8]
	mov	r2, r6
	str	r0, [sp]
	ldr	r0, .LCPI0_82
.LPC0_82:
	add	r0, pc, r0
	bl	printf
.Ltmp363:
	bl	__cxa_end_catch
.Ltmp364:
	b	.LBB0_443
.LBB0_1182:
.Ltmp348:
	mov	r5, r1
	mov	r4, r0
.LBB0_1183:
	cmp	r5, #1
	bne	.LBB0_1355
@ %bb.1184:
	mov	r0, r4
	bl	__cxa_begin_catch
	mov	r4, r0
	ldr	r0, [r0]
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	mov	r5, r0
	mov	r0, r4
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev
	ldr	r6, [r0]
	mov	r0, r4
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev
	ldr	r3, [r0]
	mov	r1, r5
	ldr	r0, [r4, #8]
	mov	r2, r6
	str	r0, [sp]
	ldr	r0, .LCPI0_79
.LPC0_79:
	add	r0, pc, r0
	bl	printf
.Ltmp355:
	bl	__cxa_end_catch
.Ltmp356:
	b	.LBB0_436
	.p2align	2
@ %bb.1185:
.LCPI0_355:
.Ltmp1039:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_149+8)-.Ltmp1039)
	.p2align	2
.LBB0_1186:
.Ltmp337:
	mov	r5, r1
	mov	r4, r0
.LBB0_1187:
	cmp	r5, #1
	bne	.LBB0_1355
@ %bb.1188:
	mov	r0, r4
	bl	__cxa_begin_catch
	mov	r4, r0
	ldr	r0, [r0]
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	mov	r5, r0
	mov	r0, r4
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path1Ev
	ldr	r6, [r0]
	mov	r0, r4
	bl	_ZNKSt10filesystem7__cxx1116filesystem_error5path2Ev
	ldr	r3, [r0]
	mov	r1, r5
	ldr	r0, [r4, #8]
	mov	r2, r6
	str	r0, [sp]
	ldr	r0, .LCPI0_75
.LPC0_75:
	add	r0, pc, r0
	bl	printf
.Ltmp344:
	bl	__cxa_end_catch
.Ltmp345:
	b	.LBB0_424
.LBB0_1189:
.Ltmp331:
	b	.LBB0_1327
.LBB0_1190:
.Ltmp328:
	b	.LBB0_1355
.LBB0_1191:
.Ltmp322:
	b	.LBB0_1327
.LBB0_1192:
.Ltmp319:
	b	.LBB0_1355
.LBB0_1193:
.Ltmp309:
	b	.LBB0_1327
.LBB0_1194:
.Ltmp306:
	b	.LBB0_1327
.LBB0_1195:
.Ltmp303:
	b	.LBB0_1355
.LBB0_1196:
.Ltmp297:
	b	.LBB0_1355
.LBB0_1197:
.Ltmp289:
	b	.LBB0_1355
.LBB0_1198:
.Ltmp283:
	b	.LBB0_1355
.LBB0_1199:
.Ltmp277:
	b	.LBB0_1355
.LBB0_1200:
.Ltmp269:
	b	.LBB0_1303
.LBB0_1201:
.Ltmp266:
	b	.LBB0_1304
.LBB0_1202:
.Ltmp263:
	b	.LBB0_1305
.LBB0_1203:
.Ltmp260:
	b	.LBB0_1305
.LBB0_1204:
.Ltmp257:
	b	.LBB0_1306
.LBB0_1205:
.Ltmp254:
	b	.LBB0_1307
.LBB0_1206:
.Ltmp251:
	b	.LBB0_1308
.LBB0_1207:
.Ltmp248:
	b	.LBB0_1308
.LBB0_1208:
.Ltmp245:
	b	.LBB0_1309
.LBB0_1209:
.Ltmp242:
	b	.LBB0_1337
	.p2align	2
@ %bb.1210:
.LCPI0_356:
	.long	.L.str.35-(.LPC0_150+8)
	.p2align	2
.LBB0_1211:
.Ltmp239:
	b	.LBB0_1337
.LBB0_1212:
.Ltmp236:
	b	.LBB0_1338
.LBB0_1213:
.Ltmp233:
	b	.LBB0_1355
.LBB0_1214:
.Ltmp223:
	b	.LBB0_1331
.LBB0_1215:
.Ltmp220:
	b	.LBB0_1332
.LBB0_1216:
.Ltmp212:
	b	.LBB0_1333
.LBB0_1217:
.Ltmp209:
	b	.LBB0_1334
.LBB0_1218:
.Ltmp201:
	b	.LBB0_1335
.LBB0_1219:
.Ltmp198:
	b	.LBB0_1337
.LBB0_1220:
.Ltmp195:
	b	.LBB0_1337
.LBB0_1221:
.Ltmp192:
	b	.LBB0_1338
.LBB0_1222:
.Ltmp189:
	b	.LBB0_1355
.LBB0_1223:
.Ltmp186:
	add	r0, sp, #848
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1234
.LBB0_1224:
.Ltmp183:
	b	.LBB0_1234
.LBB0_1225:
.Ltmp180:
	b	.LBB0_1234
.LBB0_1226:
.Ltmp177:
	b	.LBB0_1324
.LBB0_1227:
.Ltmp174:
	b	.LBB0_1324
.LBB0_1228:
.Ltmp171:
	b	.LBB0_1325
.LBB0_1229:
.Ltmp168:
	b	.LBB0_1325
.LBB0_1230:
.Ltmp165:
	b	.LBB0_1327
.LBB0_1231:
.Ltmp162:
	b	.LBB0_1327
.LBB0_1232:
.Ltmp159:
	b	.LBB0_1355
.LBB0_1233:
.Ltmp156:
.LBB0_1234:
	add	r0, sp, #876
	b	.LBB0_1323
.LBB0_1235:
.Ltmp153:
	b	.LBB0_1324
.LBB0_1236:
.Ltmp150:
	b	.LBB0_1324
.LBB0_1237:
.Ltmp147:
	b	.LBB0_1325
.LBB0_1238:
.Ltmp144:
	b	.LBB0_1325
.LBB0_1239:
.Ltmp141:
	b	.LBB0_1327
.LBB0_1240:
.Ltmp138:
	b	.LBB0_1327
.LBB0_1241:
.Ltmp135:
	b	.LBB0_1355
.LBB0_1242:
.Ltmp132:
	b	.LBB0_1327
.LBB0_1243:
.Ltmp129:
	b	.LBB0_1355
.LBB0_1244:
.Ltmp126:
	b	.LBB0_1327
.LBB0_1245:
.Ltmp123:
	b	.LBB0_1355
.LBB0_1246:
.Ltmp120:
	b	.LBB0_1325
.LBB0_1247:
.Ltmp117:
	b	.LBB0_1327
.LBB0_1248:
.Ltmp114:
	b	.LBB0_1355
.LBB0_1249:
.Ltmp111:
	b	.LBB0_1325
.LBB0_1250:
.Ltmp108:
	b	.LBB0_1327
.LBB0_1251:
.Ltmp105:
	b	.LBB0_1355
.LBB0_1252:
.Ltmp102:
	b	.LBB0_1325
.LBB0_1253:
.Ltmp99:
	b	.LBB0_1327
.LBB0_1254:
.Ltmp96:
	b	.LBB0_1355
	.p2align	2
@ %bb.1255:
.LCPI0_357:
	.long	.L.str.45-(.LPC0_151+8)
	.p2align	2
.LBB0_1256:
.Ltmp93:
	b	.LBB0_1325
.LBB0_1257:
.Ltmp90:
	b	.LBB0_1327
.LBB0_1258:
.Ltmp87:
	b	.LBB0_1355
.LBB0_1259:
.Ltmp84:
	add	r0, sp, #424
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	b	.LBB0_1261
.LBB0_1260:
.Ltmp81:
.LBB0_1261:
	ldr	r0, [sp, #312]
	cmp	r0, r5
	bne	.LBB0_1270
	b	.LBB0_1338
.LBB0_1262:
.Ltmp78:
	b	.LBB0_1355
.LBB0_1263:
.Ltmp75:
	add	r0, sp, #424
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	b	.LBB0_1265
.LBB0_1264:
.Ltmp72:
.LBB0_1265:
	ldr	r0, [sp, #336]
	cmp	r0, r5
	bne	.LBB0_1270
	b	.LBB0_1338
.LBB0_1266:
.Ltmp69:
	b	.LBB0_1355
.LBB0_1267:
.Ltmp66:
	add	r0, sp, #424
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	b	.LBB0_1269
.LBB0_1268:
.Ltmp63:
.LBB0_1269:
	ldr	r0, [sp, #360]
	cmp	r0, r6
	beq	.LBB0_1338
.LBB0_1270:
	bl	_ZdlPv
	b	.LBB0_1338
.LBB0_1271:
.Ltmp60:
	b	.LBB0_1355
.LBB0_1272:
.Ltmp52:
	b	.LBB0_1313
.LBB0_1273:
.Ltmp49:
	b	.LBB0_1327
.LBB0_1274:
.Ltmp46:
	b	.LBB0_1327
.LBB0_1275:
.Ltmp43:
	b	.LBB0_1355
.LBB0_1276:
.Ltmp31:
	b	.LBB0_1337
.LBB0_1277:
.Ltmp28:
	b	.LBB0_1338
.LBB0_1278:
.Ltmp25:
	b	.LBB0_1355
.LBB0_1279:
.Ltmp8:
	add	r0, sp, #396
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1281
.LBB0_1280:
.Ltmp5:
.LBB0_1281:
	add	r0, sp, #128
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1283
.LBB0_1282:
.Ltmp2:
.LBB0_1283:
	add	r0, sp, #424
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	bl	__cxa_end_cleanup
.LBB0_1284:
.Ltmp294:
	b	.LBB0_1327
.LBB0_1285:
.Ltmp796:
	add	r0, sp, #216
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1286:
	add	r0, sp, #36
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1287:
	add	r0, sp, #64
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1288:
	add	r0, sp, #96
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1290
.LBB0_1289:
.Ltmp726:
	add	r0, sp, #96
	bl	_ZNSt10filesystem7__cxx1115directory_entryD2Ev
.LBB0_1290:
	add	r0, sp, #248
	b	.LBB0_1319
.LBB0_1291:
.Ltmp689:
	b	.LBB0_1354
.LBB0_1292:
.Ltmp614:
	b	.LBB0_1324
.LBB0_1293:
.Ltmp603:
	b	.LBB0_1327
.LBB0_1294:
.Ltmp589:
	b	.LBB0_1325
.LBB0_1295:
.Ltmp584:
	b	.LBB0_1325
.LBB0_1296:
.Ltmp576:
	b	.LBB0_1327
.LBB0_1297:
.Ltmp445:
	ldr	r0, [sp, #248]
	add	r1, r7, #8
	cmp	r0, r1
	beq	.LBB0_1324
@ %bb.1298:
	bl	_ZdlPv
	b	.LBB0_1324
.LBB0_1299:
.Ltmp434:
	b	.LBB0_1325
.LBB0_1300:
.Ltmp414:
	b	.LBB0_1322
.LBB0_1301:
.Ltmp403:
	b	.LBB0_1325
.LBB0_1302:
.Ltmp274:
	add	r0, sp, #756
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1303:
	add	r0, sp, #700
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1304:
	add	r0, sp, #728
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1305:
	add	r0, sp, #848
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1306:
	add	r0, sp, #784
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1307:
	add	r0, sp, #820
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1308:
	add	r0, sp, #96
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1309:
	add	r0, sp, #876
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1337
.LBB0_1310:
.Ltmp217:
	b	.LBB0_1332
.LBB0_1311:
.Ltmp206:
	b	.LBB0_1334
.LBB0_1312:
.Ltmp57:
	add	r0, sp, #128
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1313:
	add	r0, sp, #96
	b	.LBB0_1326
.LBB0_1314:
.Ltmp756:
	add	r0, sp, #216
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1316
.LBB0_1315:
.Ltmp746:
.LBB0_1316:
	add	r0, sp, #248
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1318
.LBB0_1317:
.Ltmp736:
.LBB0_1318:
	add	r0, sp, #96
.LBB0_1319:
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1345
.LBB0_1320:
.Ltmp627:
.LBB0_1321:
	add	r0, sp, #216
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1322:
	add	r0, sp, #248
.LBB0_1323:
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1324:
	add	r0, sp, #96
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1325:
	add	r0, sp, #128
.LBB0_1326:
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1327:
	add	r0, sp, #424
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1355
.LBB0_1328:
.Ltmp316:
	b	.LBB0_1325
	.p2align	2
@ %bb.1329:
.LCPI0_358:
.Ltmp1040:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_154+8)-.Ltmp1040)
	.p2align	2
.LBB0_1330:
.Ltmp230:
	add	r0, sp, #756
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1331:
	add	r0, sp, #784
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1332:
	add	r0, sp, #820
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1333:
	add	r0, sp, #848
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1334:
	add	r0, sp, #876
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1335:
	add	r0, sp, #96
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1337
.LBB0_1336:
.Ltmp38:
.LBB0_1337:
	add	r0, sp, #424
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB0_1338:
	add	r0, sp, #128
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1355
.LBB0_1339:
.Ltmp672:
	ldr	r0, [sp, #128]
	cmp	r0, r4
	beq	.LBB0_1353
@ %bb.1340:
	bl	_ZdlPv
	b	.LBB0_1353
.LBB0_1341:
.Ltmp669:
	b	.LBB0_1353
.LBB0_1342:
.Ltmp648:
	b	.LBB0_1355
.LBB0_1343:
.Ltmp392:
	b	.LBB0_1355
.LBB0_1344:
.Ltmp773:
.LBB0_1345:
	add	r0, sp, #128
	bl	_ZNSt10filesystem7__cxx1115directory_entryD2Ev
	b	.LBB0_1354
.LBB0_1346:
.Ltmp666:
	b	.LBB0_1349
.LBB0_1347:
.Ltmp663:
	b	.LBB0_1353
.LBB0_1348:
.Ltmp660:
.LBB0_1349:
	add	r0, sp, #128
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	b	.LBB0_1353
.LBB0_1350:
.Ltmp657:
	b	.LBB0_1353
.LBB0_1351:
.Ltmp677:
	b	.LBB0_1353
.LBB0_1352:
.Ltmp684:
.LBB0_1353:
	add	r0, sp, #248
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
.LBB0_1354:
	add	r0, sp, #180
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
.LBB0_1355:
	add	r0, sp, #396
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.1356:
.LCPI0_75:
	.long	.L.str.65-(.LPC0_75+8)
.LCPI0_79:
	.long	.L.str.65-(.LPC0_79+8)
.LCPI0_82:
	.long	.L.str.65-(.LPC0_82+8)
.LCPI0_86:
	.long	.L.str.65-(.LPC0_86+8)
.LCPI0_89:
	.long	.L.str.65-(.LPC0_89+8)
.LCPI0_93:
	.long	.L.str.65-(.LPC0_93+8)
.LCPI0_152:
	.long	.L.str.53-(.LPC0_152+8)
.LCPI0_153:
	.long	.L.str.52-(.LPC0_153+8)
.LCPI0_155:
.Ltmp1041:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_155+8)-.Ltmp1041)
.LCPI0_156:
	.long	.L.str.2-(.LPC0_156+8)
.LCPI0_157:
	.long	.L.str.6-(.LPC0_157+8)
.LCPI0_158:
.Ltmp1042:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_158+8)-.Ltmp1042)
.LCPI0_159:
	.long	.L.str.46-(.LPC0_159+8)
.LCPI0_160:
	.long	.L.str.2-(.LPC0_160+8)
.LCPI0_161:
	.long	.L.str.36-(.LPC0_161+8)
.LCPI0_162:
.Ltmp1043:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_162+8)-.Ltmp1043)
.LCPI0_163:
	.long	.L.str.47-(.LPC0_163+8)
.LCPI0_164:
	.long	.L.str.23-(.LPC0_164+8)
.LCPI0_165:
	.long	.L.str.47-(.LPC0_165+8)
.LCPI0_166:
	.long	.L.str.36-(.LPC0_166+8)
.LCPI0_167:
	.long	.L.str.2-(.LPC0_167+8)
.LCPI0_168:
	.long	.L.str.48-(.LPC0_168+8)
.LCPI0_169:
.Ltmp1044:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_169+8)-.Ltmp1044)
.LCPI0_170:
	.long	.L.str.2-(.LPC0_170+8)
.LCPI0_171:
	.long	.L.str.49-(.LPC0_171+8)
.LCPI0_172:
.Ltmp1045:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_172+8)-.Ltmp1045)
.LCPI0_173:
	.long	.L.str.50-(.LPC0_173+8)
.LCPI0_174:
	.long	.L.str.51-(.LPC0_174+8)
.LCPI0_175:
	.long	.L.str.2-(.LPC0_175+8)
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
	.uleb128 .Ltmp22-.Ltmp9                 @   Call between .Ltmp9 and .Ltmp22
	.uleb128 .Ltmp392-.Lfunc_begin0         @     jumps to .Ltmp392
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp23-.Lfunc_begin0          @ >> Call Site 6 <<
	.uleb128 .Ltmp24-.Ltmp23                @   Call between .Ltmp23 and .Ltmp24
	.uleb128 .Ltmp25-.Lfunc_begin0          @     jumps to .Ltmp25
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp26-.Lfunc_begin0          @ >> Call Site 7 <<
	.uleb128 .Ltmp27-.Ltmp26                @   Call between .Ltmp26 and .Ltmp27
	.uleb128 .Ltmp28-.Lfunc_begin0          @     jumps to .Ltmp28
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp29-.Lfunc_begin0          @ >> Call Site 8 <<
	.uleb128 .Ltmp30-.Ltmp29                @   Call between .Ltmp29 and .Ltmp30
	.uleb128 .Ltmp31-.Lfunc_begin0          @     jumps to .Ltmp31
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp32-.Lfunc_begin0          @ >> Call Site 9 <<
	.uleb128 .Ltmp37-.Ltmp32                @   Call between .Ltmp32 and .Ltmp37
	.uleb128 .Ltmp38-.Lfunc_begin0          @     jumps to .Ltmp38
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp39-.Lfunc_begin0          @ >> Call Site 10 <<
	.uleb128 .Ltmp40-.Ltmp39                @   Call between .Ltmp39 and .Ltmp40
	.uleb128 .Ltmp392-.Lfunc_begin0         @     jumps to .Ltmp392
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp41-.Lfunc_begin0          @ >> Call Site 11 <<
	.uleb128 .Ltmp42-.Ltmp41                @   Call between .Ltmp41 and .Ltmp42
	.uleb128 .Ltmp43-.Lfunc_begin0          @     jumps to .Ltmp43
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp44-.Lfunc_begin0          @ >> Call Site 12 <<
	.uleb128 .Ltmp45-.Ltmp44                @   Call between .Ltmp44 and .Ltmp45
	.uleb128 .Ltmp46-.Lfunc_begin0          @     jumps to .Ltmp46
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp47-.Lfunc_begin0          @ >> Call Site 13 <<
	.uleb128 .Ltmp48-.Ltmp47                @   Call between .Ltmp47 and .Ltmp48
	.uleb128 .Ltmp49-.Lfunc_begin0          @     jumps to .Ltmp49
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp50-.Lfunc_begin0          @ >> Call Site 14 <<
	.uleb128 .Ltmp51-.Ltmp50                @   Call between .Ltmp50 and .Ltmp51
	.uleb128 .Ltmp52-.Lfunc_begin0          @     jumps to .Ltmp52
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp53-.Lfunc_begin0          @ >> Call Site 15 <<
	.uleb128 .Ltmp56-.Ltmp53                @   Call between .Ltmp53 and .Ltmp56
	.uleb128 .Ltmp57-.Lfunc_begin0          @     jumps to .Ltmp57
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp58-.Lfunc_begin0          @ >> Call Site 16 <<
	.uleb128 .Ltmp59-.Ltmp58                @   Call between .Ltmp58 and .Ltmp59
	.uleb128 .Ltmp60-.Lfunc_begin0          @     jumps to .Ltmp60
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp61-.Lfunc_begin0          @ >> Call Site 17 <<
	.uleb128 .Ltmp62-.Ltmp61                @   Call between .Ltmp61 and .Ltmp62
	.uleb128 .Ltmp63-.Lfunc_begin0          @     jumps to .Ltmp63
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp64-.Lfunc_begin0          @ >> Call Site 18 <<
	.uleb128 .Ltmp65-.Ltmp64                @   Call between .Ltmp64 and .Ltmp65
	.uleb128 .Ltmp66-.Lfunc_begin0          @     jumps to .Ltmp66
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp67-.Lfunc_begin0          @ >> Call Site 19 <<
	.uleb128 .Ltmp68-.Ltmp67                @   Call between .Ltmp67 and .Ltmp68
	.uleb128 .Ltmp69-.Lfunc_begin0          @     jumps to .Ltmp69
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp70-.Lfunc_begin0          @ >> Call Site 20 <<
	.uleb128 .Ltmp71-.Ltmp70                @   Call between .Ltmp70 and .Ltmp71
	.uleb128 .Ltmp72-.Lfunc_begin0          @     jumps to .Ltmp72
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp73-.Lfunc_begin0          @ >> Call Site 21 <<
	.uleb128 .Ltmp74-.Ltmp73                @   Call between .Ltmp73 and .Ltmp74
	.uleb128 .Ltmp75-.Lfunc_begin0          @     jumps to .Ltmp75
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp76-.Lfunc_begin0          @ >> Call Site 22 <<
	.uleb128 .Ltmp77-.Ltmp76                @   Call between .Ltmp76 and .Ltmp77
	.uleb128 .Ltmp78-.Lfunc_begin0          @     jumps to .Ltmp78
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp79-.Lfunc_begin0          @ >> Call Site 23 <<
	.uleb128 .Ltmp80-.Ltmp79                @   Call between .Ltmp79 and .Ltmp80
	.uleb128 .Ltmp81-.Lfunc_begin0          @     jumps to .Ltmp81
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp82-.Lfunc_begin0          @ >> Call Site 24 <<
	.uleb128 .Ltmp83-.Ltmp82                @   Call between .Ltmp82 and .Ltmp83
	.uleb128 .Ltmp84-.Lfunc_begin0          @     jumps to .Ltmp84
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp85-.Lfunc_begin0          @ >> Call Site 25 <<
	.uleb128 .Ltmp86-.Ltmp85                @   Call between .Ltmp85 and .Ltmp86
	.uleb128 .Ltmp87-.Lfunc_begin0          @     jumps to .Ltmp87
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp88-.Lfunc_begin0          @ >> Call Site 26 <<
	.uleb128 .Ltmp89-.Ltmp88                @   Call between .Ltmp88 and .Ltmp89
	.uleb128 .Ltmp90-.Lfunc_begin0          @     jumps to .Ltmp90
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp91-.Lfunc_begin0          @ >> Call Site 27 <<
	.uleb128 .Ltmp92-.Ltmp91                @   Call between .Ltmp91 and .Ltmp92
	.uleb128 .Ltmp93-.Lfunc_begin0          @     jumps to .Ltmp93
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp94-.Lfunc_begin0          @ >> Call Site 28 <<
	.uleb128 .Ltmp95-.Ltmp94                @   Call between .Ltmp94 and .Ltmp95
	.uleb128 .Ltmp96-.Lfunc_begin0          @     jumps to .Ltmp96
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp97-.Lfunc_begin0          @ >> Call Site 29 <<
	.uleb128 .Ltmp98-.Ltmp97                @   Call between .Ltmp97 and .Ltmp98
	.uleb128 .Ltmp99-.Lfunc_begin0          @     jumps to .Ltmp99
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp100-.Lfunc_begin0         @ >> Call Site 30 <<
	.uleb128 .Ltmp101-.Ltmp100              @   Call between .Ltmp100 and .Ltmp101
	.uleb128 .Ltmp102-.Lfunc_begin0         @     jumps to .Ltmp102
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp103-.Lfunc_begin0         @ >> Call Site 31 <<
	.uleb128 .Ltmp104-.Ltmp103              @   Call between .Ltmp103 and .Ltmp104
	.uleb128 .Ltmp105-.Lfunc_begin0         @     jumps to .Ltmp105
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp106-.Lfunc_begin0         @ >> Call Site 32 <<
	.uleb128 .Ltmp107-.Ltmp106              @   Call between .Ltmp106 and .Ltmp107
	.uleb128 .Ltmp108-.Lfunc_begin0         @     jumps to .Ltmp108
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp109-.Lfunc_begin0         @ >> Call Site 33 <<
	.uleb128 .Ltmp110-.Ltmp109              @   Call between .Ltmp109 and .Ltmp110
	.uleb128 .Ltmp111-.Lfunc_begin0         @     jumps to .Ltmp111
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp112-.Lfunc_begin0         @ >> Call Site 34 <<
	.uleb128 .Ltmp113-.Ltmp112              @   Call between .Ltmp112 and .Ltmp113
	.uleb128 .Ltmp114-.Lfunc_begin0         @     jumps to .Ltmp114
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp115-.Lfunc_begin0         @ >> Call Site 35 <<
	.uleb128 .Ltmp116-.Ltmp115              @   Call between .Ltmp115 and .Ltmp116
	.uleb128 .Ltmp117-.Lfunc_begin0         @     jumps to .Ltmp117
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp118-.Lfunc_begin0         @ >> Call Site 36 <<
	.uleb128 .Ltmp119-.Ltmp118              @   Call between .Ltmp118 and .Ltmp119
	.uleb128 .Ltmp120-.Lfunc_begin0         @     jumps to .Ltmp120
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp121-.Lfunc_begin0         @ >> Call Site 37 <<
	.uleb128 .Ltmp122-.Ltmp121              @   Call between .Ltmp121 and .Ltmp122
	.uleb128 .Ltmp123-.Lfunc_begin0         @     jumps to .Ltmp123
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp124-.Lfunc_begin0         @ >> Call Site 38 <<
	.uleb128 .Ltmp125-.Ltmp124              @   Call between .Ltmp124 and .Ltmp125
	.uleb128 .Ltmp126-.Lfunc_begin0         @     jumps to .Ltmp126
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp127-.Lfunc_begin0         @ >> Call Site 39 <<
	.uleb128 .Ltmp128-.Ltmp127              @   Call between .Ltmp127 and .Ltmp128
	.uleb128 .Ltmp129-.Lfunc_begin0         @     jumps to .Ltmp129
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp130-.Lfunc_begin0         @ >> Call Site 40 <<
	.uleb128 .Ltmp131-.Ltmp130              @   Call between .Ltmp130 and .Ltmp131
	.uleb128 .Ltmp132-.Lfunc_begin0         @     jumps to .Ltmp132
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp133-.Lfunc_begin0         @ >> Call Site 41 <<
	.uleb128 .Ltmp134-.Ltmp133              @   Call between .Ltmp133 and .Ltmp134
	.uleb128 .Ltmp135-.Lfunc_begin0         @     jumps to .Ltmp135
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp136-.Lfunc_begin0         @ >> Call Site 42 <<
	.uleb128 .Ltmp137-.Ltmp136              @   Call between .Ltmp136 and .Ltmp137
	.uleb128 .Ltmp138-.Lfunc_begin0         @     jumps to .Ltmp138
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp139-.Lfunc_begin0         @ >> Call Site 43 <<
	.uleb128 .Ltmp140-.Ltmp139              @   Call between .Ltmp139 and .Ltmp140
	.uleb128 .Ltmp141-.Lfunc_begin0         @     jumps to .Ltmp141
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp142-.Lfunc_begin0         @ >> Call Site 44 <<
	.uleb128 .Ltmp143-.Ltmp142              @   Call between .Ltmp142 and .Ltmp143
	.uleb128 .Ltmp144-.Lfunc_begin0         @     jumps to .Ltmp144
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp145-.Lfunc_begin0         @ >> Call Site 45 <<
	.uleb128 .Ltmp146-.Ltmp145              @   Call between .Ltmp145 and .Ltmp146
	.uleb128 .Ltmp147-.Lfunc_begin0         @     jumps to .Ltmp147
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp148-.Lfunc_begin0         @ >> Call Site 46 <<
	.uleb128 .Ltmp149-.Ltmp148              @   Call between .Ltmp148 and .Ltmp149
	.uleb128 .Ltmp150-.Lfunc_begin0         @     jumps to .Ltmp150
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp151-.Lfunc_begin0         @ >> Call Site 47 <<
	.uleb128 .Ltmp152-.Ltmp151              @   Call between .Ltmp151 and .Ltmp152
	.uleb128 .Ltmp153-.Lfunc_begin0         @     jumps to .Ltmp153
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp154-.Lfunc_begin0         @ >> Call Site 48 <<
	.uleb128 .Ltmp155-.Ltmp154              @   Call between .Ltmp154 and .Ltmp155
	.uleb128 .Ltmp156-.Lfunc_begin0         @     jumps to .Ltmp156
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp157-.Lfunc_begin0         @ >> Call Site 49 <<
	.uleb128 .Ltmp158-.Ltmp157              @   Call between .Ltmp157 and .Ltmp158
	.uleb128 .Ltmp159-.Lfunc_begin0         @     jumps to .Ltmp159
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp160-.Lfunc_begin0         @ >> Call Site 50 <<
	.uleb128 .Ltmp161-.Ltmp160              @   Call between .Ltmp160 and .Ltmp161
	.uleb128 .Ltmp162-.Lfunc_begin0         @     jumps to .Ltmp162
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp163-.Lfunc_begin0         @ >> Call Site 51 <<
	.uleb128 .Ltmp164-.Ltmp163              @   Call between .Ltmp163 and .Ltmp164
	.uleb128 .Ltmp165-.Lfunc_begin0         @     jumps to .Ltmp165
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp166-.Lfunc_begin0         @ >> Call Site 52 <<
	.uleb128 .Ltmp167-.Ltmp166              @   Call between .Ltmp166 and .Ltmp167
	.uleb128 .Ltmp168-.Lfunc_begin0         @     jumps to .Ltmp168
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp169-.Lfunc_begin0         @ >> Call Site 53 <<
	.uleb128 .Ltmp170-.Ltmp169              @   Call between .Ltmp169 and .Ltmp170
	.uleb128 .Ltmp171-.Lfunc_begin0         @     jumps to .Ltmp171
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp172-.Lfunc_begin0         @ >> Call Site 54 <<
	.uleb128 .Ltmp173-.Ltmp172              @   Call between .Ltmp172 and .Ltmp173
	.uleb128 .Ltmp174-.Lfunc_begin0         @     jumps to .Ltmp174
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp175-.Lfunc_begin0         @ >> Call Site 55 <<
	.uleb128 .Ltmp176-.Ltmp175              @   Call between .Ltmp175 and .Ltmp176
	.uleb128 .Ltmp177-.Lfunc_begin0         @     jumps to .Ltmp177
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp178-.Lfunc_begin0         @ >> Call Site 56 <<
	.uleb128 .Ltmp179-.Ltmp178              @   Call between .Ltmp178 and .Ltmp179
	.uleb128 .Ltmp180-.Lfunc_begin0         @     jumps to .Ltmp180
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp181-.Lfunc_begin0         @ >> Call Site 57 <<
	.uleb128 .Ltmp182-.Ltmp181              @   Call between .Ltmp181 and .Ltmp182
	.uleb128 .Ltmp183-.Lfunc_begin0         @     jumps to .Ltmp183
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp184-.Lfunc_begin0         @ >> Call Site 58 <<
	.uleb128 .Ltmp185-.Ltmp184              @   Call between .Ltmp184 and .Ltmp185
	.uleb128 .Ltmp186-.Lfunc_begin0         @     jumps to .Ltmp186
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp187-.Lfunc_begin0         @ >> Call Site 59 <<
	.uleb128 .Ltmp188-.Ltmp187              @   Call between .Ltmp187 and .Ltmp188
	.uleb128 .Ltmp189-.Lfunc_begin0         @     jumps to .Ltmp189
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp190-.Lfunc_begin0         @ >> Call Site 60 <<
	.uleb128 .Ltmp191-.Ltmp190              @   Call between .Ltmp190 and .Ltmp191
	.uleb128 .Ltmp192-.Lfunc_begin0         @     jumps to .Ltmp192
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp193-.Lfunc_begin0         @ >> Call Site 61 <<
	.uleb128 .Ltmp194-.Ltmp193              @   Call between .Ltmp193 and .Ltmp194
	.uleb128 .Ltmp195-.Lfunc_begin0         @     jumps to .Ltmp195
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp196-.Lfunc_begin0         @ >> Call Site 62 <<
	.uleb128 .Ltmp197-.Ltmp196              @   Call between .Ltmp196 and .Ltmp197
	.uleb128 .Ltmp198-.Lfunc_begin0         @     jumps to .Ltmp198
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp199-.Lfunc_begin0         @ >> Call Site 63 <<
	.uleb128 .Ltmp200-.Ltmp199              @   Call between .Ltmp199 and .Ltmp200
	.uleb128 .Ltmp201-.Lfunc_begin0         @     jumps to .Ltmp201
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp202-.Lfunc_begin0         @ >> Call Site 64 <<
	.uleb128 .Ltmp205-.Ltmp202              @   Call between .Ltmp202 and .Ltmp205
	.uleb128 .Ltmp206-.Lfunc_begin0         @     jumps to .Ltmp206
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp207-.Lfunc_begin0         @ >> Call Site 65 <<
	.uleb128 .Ltmp208-.Ltmp207              @   Call between .Ltmp207 and .Ltmp208
	.uleb128 .Ltmp209-.Lfunc_begin0         @     jumps to .Ltmp209
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp210-.Lfunc_begin0         @ >> Call Site 66 <<
	.uleb128 .Ltmp211-.Ltmp210              @   Call between .Ltmp210 and .Ltmp211
	.uleb128 .Ltmp212-.Lfunc_begin0         @     jumps to .Ltmp212
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp213-.Lfunc_begin0         @ >> Call Site 67 <<
	.uleb128 .Ltmp216-.Ltmp213              @   Call between .Ltmp213 and .Ltmp216
	.uleb128 .Ltmp217-.Lfunc_begin0         @     jumps to .Ltmp217
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp218-.Lfunc_begin0         @ >> Call Site 68 <<
	.uleb128 .Ltmp219-.Ltmp218              @   Call between .Ltmp218 and .Ltmp219
	.uleb128 .Ltmp220-.Lfunc_begin0         @     jumps to .Ltmp220
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp221-.Lfunc_begin0         @ >> Call Site 69 <<
	.uleb128 .Ltmp222-.Ltmp221              @   Call between .Ltmp221 and .Ltmp222
	.uleb128 .Ltmp223-.Lfunc_begin0         @     jumps to .Ltmp223
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp224-.Lfunc_begin0         @ >> Call Site 70 <<
	.uleb128 .Ltmp229-.Ltmp224              @   Call between .Ltmp224 and .Ltmp229
	.uleb128 .Ltmp230-.Lfunc_begin0         @     jumps to .Ltmp230
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp231-.Lfunc_begin0         @ >> Call Site 71 <<
	.uleb128 .Ltmp232-.Ltmp231              @   Call between .Ltmp231 and .Ltmp232
	.uleb128 .Ltmp233-.Lfunc_begin0         @     jumps to .Ltmp233
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp234-.Lfunc_begin0         @ >> Call Site 72 <<
	.uleb128 .Ltmp235-.Ltmp234              @   Call between .Ltmp234 and .Ltmp235
	.uleb128 .Ltmp236-.Lfunc_begin0         @     jumps to .Ltmp236
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp237-.Lfunc_begin0         @ >> Call Site 73 <<
	.uleb128 .Ltmp238-.Ltmp237              @   Call between .Ltmp237 and .Ltmp238
	.uleb128 .Ltmp239-.Lfunc_begin0         @     jumps to .Ltmp239
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp240-.Lfunc_begin0         @ >> Call Site 74 <<
	.uleb128 .Ltmp241-.Ltmp240              @   Call between .Ltmp240 and .Ltmp241
	.uleb128 .Ltmp242-.Lfunc_begin0         @     jumps to .Ltmp242
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp243-.Lfunc_begin0         @ >> Call Site 75 <<
	.uleb128 .Ltmp244-.Ltmp243              @   Call between .Ltmp243 and .Ltmp244
	.uleb128 .Ltmp245-.Lfunc_begin0         @     jumps to .Ltmp245
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp246-.Lfunc_begin0         @ >> Call Site 76 <<
	.uleb128 .Ltmp247-.Ltmp246              @   Call between .Ltmp246 and .Ltmp247
	.uleb128 .Ltmp248-.Lfunc_begin0         @     jumps to .Ltmp248
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp249-.Lfunc_begin0         @ >> Call Site 77 <<
	.uleb128 .Ltmp250-.Ltmp249              @   Call between .Ltmp249 and .Ltmp250
	.uleb128 .Ltmp251-.Lfunc_begin0         @     jumps to .Ltmp251
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp252-.Lfunc_begin0         @ >> Call Site 78 <<
	.uleb128 .Ltmp253-.Ltmp252              @   Call between .Ltmp252 and .Ltmp253
	.uleb128 .Ltmp254-.Lfunc_begin0         @     jumps to .Ltmp254
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp255-.Lfunc_begin0         @ >> Call Site 79 <<
	.uleb128 .Ltmp256-.Ltmp255              @   Call between .Ltmp255 and .Ltmp256
	.uleb128 .Ltmp257-.Lfunc_begin0         @     jumps to .Ltmp257
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp258-.Lfunc_begin0         @ >> Call Site 80 <<
	.uleb128 .Ltmp259-.Ltmp258              @   Call between .Ltmp258 and .Ltmp259
	.uleb128 .Ltmp260-.Lfunc_begin0         @     jumps to .Ltmp260
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp261-.Lfunc_begin0         @ >> Call Site 81 <<
	.uleb128 .Ltmp262-.Ltmp261              @   Call between .Ltmp261 and .Ltmp262
	.uleb128 .Ltmp263-.Lfunc_begin0         @     jumps to .Ltmp263
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp264-.Lfunc_begin0         @ >> Call Site 82 <<
	.uleb128 .Ltmp265-.Ltmp264              @   Call between .Ltmp264 and .Ltmp265
	.uleb128 .Ltmp266-.Lfunc_begin0         @     jumps to .Ltmp266
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp267-.Lfunc_begin0         @ >> Call Site 83 <<
	.uleb128 .Ltmp268-.Ltmp267              @   Call between .Ltmp267 and .Ltmp268
	.uleb128 .Ltmp269-.Lfunc_begin0         @     jumps to .Ltmp269
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp270-.Lfunc_begin0         @ >> Call Site 84 <<
	.uleb128 .Ltmp273-.Ltmp270              @   Call between .Ltmp270 and .Ltmp273
	.uleb128 .Ltmp274-.Lfunc_begin0         @     jumps to .Ltmp274
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp275-.Lfunc_begin0         @ >> Call Site 85 <<
	.uleb128 .Ltmp276-.Ltmp275              @   Call between .Ltmp275 and .Ltmp276
	.uleb128 .Ltmp277-.Lfunc_begin0         @     jumps to .Ltmp277
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp278-.Lfunc_begin0         @ >> Call Site 86 <<
	.uleb128 .Ltmp279-.Ltmp278              @   Call between .Ltmp278 and .Ltmp279
	.uleb128 .Ltmp280-.Lfunc_begin0         @     jumps to .Ltmp280
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp281-.Lfunc_begin0         @ >> Call Site 87 <<
	.uleb128 .Ltmp282-.Ltmp281              @   Call between .Ltmp281 and .Ltmp282
	.uleb128 .Ltmp283-.Lfunc_begin0         @     jumps to .Ltmp283
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp284-.Lfunc_begin0         @ >> Call Site 88 <<
	.uleb128 .Ltmp285-.Ltmp284              @   Call between .Ltmp284 and .Ltmp285
	.uleb128 .Ltmp286-.Lfunc_begin0         @     jumps to .Ltmp286
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp287-.Lfunc_begin0         @ >> Call Site 89 <<
	.uleb128 .Ltmp288-.Ltmp287              @   Call between .Ltmp287 and .Ltmp288
	.uleb128 .Ltmp289-.Lfunc_begin0         @     jumps to .Ltmp289
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp290-.Lfunc_begin0         @ >> Call Site 90 <<
	.uleb128 .Ltmp293-.Ltmp290              @   Call between .Ltmp290 and .Ltmp293
	.uleb128 .Ltmp294-.Lfunc_begin0         @     jumps to .Ltmp294
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp295-.Lfunc_begin0         @ >> Call Site 91 <<
	.uleb128 .Ltmp296-.Ltmp295              @   Call between .Ltmp295 and .Ltmp296
	.uleb128 .Ltmp297-.Lfunc_begin0         @     jumps to .Ltmp297
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp298-.Lfunc_begin0         @ >> Call Site 92 <<
	.uleb128 .Ltmp299-.Ltmp298              @   Call between .Ltmp298 and .Ltmp299
	.uleb128 .Ltmp300-.Lfunc_begin0         @     jumps to .Ltmp300
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp301-.Lfunc_begin0         @ >> Call Site 93 <<
	.uleb128 .Ltmp302-.Ltmp301              @   Call between .Ltmp301 and .Ltmp302
	.uleb128 .Ltmp303-.Lfunc_begin0         @     jumps to .Ltmp303
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp304-.Lfunc_begin0         @ >> Call Site 94 <<
	.uleb128 .Ltmp305-.Ltmp304              @   Call between .Ltmp304 and .Ltmp305
	.uleb128 .Ltmp306-.Lfunc_begin0         @     jumps to .Ltmp306
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp307-.Lfunc_begin0         @ >> Call Site 95 <<
	.uleb128 .Ltmp308-.Ltmp307              @   Call between .Ltmp307 and .Ltmp308
	.uleb128 .Ltmp309-.Lfunc_begin0         @     jumps to .Ltmp309
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp310-.Lfunc_begin0         @ >> Call Site 96 <<
	.uleb128 .Ltmp315-.Ltmp310              @   Call between .Ltmp310 and .Ltmp315
	.uleb128 .Ltmp316-.Lfunc_begin0         @     jumps to .Ltmp316
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp317-.Lfunc_begin0         @ >> Call Site 97 <<
	.uleb128 .Ltmp318-.Ltmp317              @   Call between .Ltmp317 and .Ltmp318
	.uleb128 .Ltmp319-.Lfunc_begin0         @     jumps to .Ltmp319
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp320-.Lfunc_begin0         @ >> Call Site 98 <<
	.uleb128 .Ltmp321-.Ltmp320              @   Call between .Ltmp320 and .Ltmp321
	.uleb128 .Ltmp322-.Lfunc_begin0         @     jumps to .Ltmp322
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp323-.Lfunc_begin0         @ >> Call Site 99 <<
	.uleb128 .Ltmp324-.Ltmp323              @   Call between .Ltmp323 and .Ltmp324
	.uleb128 .Ltmp325-.Lfunc_begin0         @     jumps to .Ltmp325
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp324-.Lfunc_begin0         @ >> Call Site 100 <<
	.uleb128 .Ltmp326-.Ltmp324              @   Call between .Ltmp324 and .Ltmp326
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp326-.Lfunc_begin0         @ >> Call Site 101 <<
	.uleb128 .Ltmp327-.Ltmp326              @   Call between .Ltmp326 and .Ltmp327
	.uleb128 .Ltmp328-.Lfunc_begin0         @     jumps to .Ltmp328
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp329-.Lfunc_begin0         @ >> Call Site 102 <<
	.uleb128 .Ltmp330-.Ltmp329              @   Call between .Ltmp329 and .Ltmp330
	.uleb128 .Ltmp331-.Lfunc_begin0         @     jumps to .Ltmp331
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp332-.Lfunc_begin0         @ >> Call Site 103 <<
	.uleb128 .Ltmp333-.Ltmp332              @   Call between .Ltmp332 and .Ltmp333
	.uleb128 .Ltmp334-.Lfunc_begin0         @     jumps to .Ltmp334
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp335-.Lfunc_begin0         @ >> Call Site 104 <<
	.uleb128 .Ltmp336-.Ltmp335              @   Call between .Ltmp335 and .Ltmp336
	.uleb128 .Ltmp337-.Lfunc_begin0         @     jumps to .Ltmp337
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp338-.Lfunc_begin0         @ >> Call Site 105 <<
	.uleb128 .Ltmp339-.Ltmp338              @   Call between .Ltmp338 and .Ltmp339
	.uleb128 .Ltmp340-.Lfunc_begin0         @     jumps to .Ltmp340
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp341-.Lfunc_begin0         @ >> Call Site 106 <<
	.uleb128 .Ltmp342-.Ltmp341              @   Call between .Ltmp341 and .Ltmp342
	.uleb128 .Ltmp343-.Lfunc_begin0         @     jumps to .Ltmp343
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp346-.Lfunc_begin0         @ >> Call Site 107 <<
	.uleb128 .Ltmp347-.Ltmp346              @   Call between .Ltmp346 and .Ltmp347
	.uleb128 .Ltmp348-.Lfunc_begin0         @     jumps to .Ltmp348
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp349-.Lfunc_begin0         @ >> Call Site 108 <<
	.uleb128 .Ltmp350-.Ltmp349              @   Call between .Ltmp349 and .Ltmp350
	.uleb128 .Ltmp351-.Lfunc_begin0         @     jumps to .Ltmp351
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp352-.Lfunc_begin0         @ >> Call Site 109 <<
	.uleb128 .Ltmp353-.Ltmp352              @   Call between .Ltmp352 and .Ltmp353
	.uleb128 .Ltmp354-.Lfunc_begin0         @     jumps to .Ltmp354
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp357-.Lfunc_begin0         @ >> Call Site 110 <<
	.uleb128 .Ltmp358-.Ltmp357              @   Call between .Ltmp357 and .Ltmp358
	.uleb128 .Ltmp359-.Lfunc_begin0         @     jumps to .Ltmp359
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp360-.Lfunc_begin0         @ >> Call Site 111 <<
	.uleb128 .Ltmp361-.Ltmp360              @   Call between .Ltmp360 and .Ltmp361
	.uleb128 .Ltmp362-.Lfunc_begin0         @     jumps to .Ltmp362
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp365-.Lfunc_begin0         @ >> Call Site 112 <<
	.uleb128 .Ltmp366-.Ltmp365              @   Call between .Ltmp365 and .Ltmp366
	.uleb128 .Ltmp367-.Lfunc_begin0         @     jumps to .Ltmp367
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp368-.Lfunc_begin0         @ >> Call Site 113 <<
	.uleb128 .Ltmp369-.Ltmp368              @   Call between .Ltmp368 and .Ltmp369
	.uleb128 .Ltmp370-.Lfunc_begin0         @     jumps to .Ltmp370
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp369-.Lfunc_begin0         @ >> Call Site 114 <<
	.uleb128 .Ltmp373-.Ltmp369              @   Call between .Ltmp369 and .Ltmp373
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp373-.Lfunc_begin0         @ >> Call Site 115 <<
	.uleb128 .Ltmp374-.Ltmp373              @   Call between .Ltmp373 and .Ltmp374
	.uleb128 .Ltmp375-.Lfunc_begin0         @     jumps to .Ltmp375
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp376-.Lfunc_begin0         @ >> Call Site 116 <<
	.uleb128 .Ltmp377-.Ltmp376              @   Call between .Ltmp376 and .Ltmp377
	.uleb128 .Ltmp378-.Lfunc_begin0         @     jumps to .Ltmp378
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp381-.Lfunc_begin0         @ >> Call Site 117 <<
	.uleb128 .Ltmp382-.Ltmp381              @   Call between .Ltmp381 and .Ltmp382
	.uleb128 .Ltmp383-.Lfunc_begin0         @     jumps to .Ltmp383
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp384-.Lfunc_begin0         @ >> Call Site 118 <<
	.uleb128 .Ltmp385-.Ltmp384              @   Call between .Ltmp384 and .Ltmp385
	.uleb128 .Ltmp386-.Lfunc_begin0         @     jumps to .Ltmp386
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp387-.Lfunc_begin0         @ >> Call Site 119 <<
	.uleb128 .Ltmp388-.Ltmp387              @   Call between .Ltmp387 and .Ltmp388
	.uleb128 .Ltmp389-.Lfunc_begin0         @     jumps to .Ltmp389
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp393-.Lfunc_begin0         @ >> Call Site 120 <<
	.uleb128 .Ltmp394-.Ltmp393              @   Call between .Ltmp393 and .Ltmp394
	.uleb128 .Ltmp395-.Lfunc_begin0         @     jumps to .Ltmp395
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp396-.Lfunc_begin0         @ >> Call Site 121 <<
	.uleb128 .Ltmp397-.Ltmp396              @   Call between .Ltmp396 and .Ltmp397
	.uleb128 .Ltmp398-.Lfunc_begin0         @     jumps to .Ltmp398
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp399-.Lfunc_begin0         @ >> Call Site 122 <<
	.uleb128 .Ltmp402-.Ltmp399              @   Call between .Ltmp399 and .Ltmp402
	.uleb128 .Ltmp403-.Lfunc_begin0         @     jumps to .Ltmp403
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp404-.Lfunc_begin0         @ >> Call Site 123 <<
	.uleb128 .Ltmp405-.Ltmp404              @   Call between .Ltmp404 and .Ltmp405
	.uleb128 .Ltmp406-.Lfunc_begin0         @     jumps to .Ltmp406
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp407-.Lfunc_begin0         @ >> Call Site 124 <<
	.uleb128 .Ltmp408-.Ltmp407              @   Call between .Ltmp407 and .Ltmp408
	.uleb128 .Ltmp409-.Lfunc_begin0         @     jumps to .Ltmp409
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp410-.Lfunc_begin0         @ >> Call Site 125 <<
	.uleb128 .Ltmp413-.Ltmp410              @   Call between .Ltmp410 and .Ltmp413
	.uleb128 .Ltmp414-.Lfunc_begin0         @     jumps to .Ltmp414
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp415-.Lfunc_begin0         @ >> Call Site 126 <<
	.uleb128 .Ltmp416-.Ltmp415              @   Call between .Ltmp415 and .Ltmp416
	.uleb128 .Ltmp417-.Lfunc_begin0         @     jumps to .Ltmp417
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp418-.Lfunc_begin0         @ >> Call Site 127 <<
	.uleb128 .Ltmp419-.Ltmp418              @   Call between .Ltmp418 and .Ltmp419
	.uleb128 .Ltmp420-.Lfunc_begin0         @     jumps to .Ltmp420
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp421-.Lfunc_begin0         @ >> Call Site 128 <<
	.uleb128 .Ltmp422-.Ltmp421              @   Call between .Ltmp421 and .Ltmp422
	.uleb128 .Ltmp423-.Lfunc_begin0         @     jumps to .Ltmp423
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp424-.Lfunc_begin0         @ >> Call Site 129 <<
	.uleb128 .Ltmp425-.Ltmp424              @   Call between .Ltmp424 and .Ltmp425
	.uleb128 .Ltmp426-.Lfunc_begin0         @     jumps to .Ltmp426
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp427-.Lfunc_begin0         @ >> Call Site 130 <<
	.uleb128 .Ltmp428-.Ltmp427              @   Call between .Ltmp427 and .Ltmp428
	.uleb128 .Ltmp429-.Lfunc_begin0         @     jumps to .Ltmp429
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp430-.Lfunc_begin0         @ >> Call Site 131 <<
	.uleb128 .Ltmp433-.Ltmp430              @   Call between .Ltmp430 and .Ltmp433
	.uleb128 .Ltmp434-.Lfunc_begin0         @     jumps to .Ltmp434
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp435-.Lfunc_begin0         @ >> Call Site 132 <<
	.uleb128 .Ltmp436-.Ltmp435              @   Call between .Ltmp435 and .Ltmp436
	.uleb128 .Ltmp437-.Lfunc_begin0         @     jumps to .Ltmp437
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp438-.Lfunc_begin0         @ >> Call Site 133 <<
	.uleb128 .Ltmp439-.Ltmp438              @   Call between .Ltmp438 and .Ltmp439
	.uleb128 .Ltmp440-.Lfunc_begin0         @     jumps to .Ltmp440
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp441-.Lfunc_begin0         @ >> Call Site 134 <<
	.uleb128 .Ltmp444-.Ltmp441              @   Call between .Ltmp441 and .Ltmp444
	.uleb128 .Ltmp445-.Lfunc_begin0         @     jumps to .Ltmp445
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp446-.Lfunc_begin0         @ >> Call Site 135 <<
	.uleb128 .Ltmp447-.Ltmp446              @   Call between .Ltmp446 and .Ltmp447
	.uleb128 .Ltmp448-.Lfunc_begin0         @     jumps to .Ltmp448
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp449-.Lfunc_begin0         @ >> Call Site 136 <<
	.uleb128 .Ltmp450-.Ltmp449              @   Call between .Ltmp449 and .Ltmp450
	.uleb128 .Ltmp451-.Lfunc_begin0         @     jumps to .Ltmp451
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp452-.Lfunc_begin0         @ >> Call Site 137 <<
	.uleb128 .Ltmp453-.Ltmp452              @   Call between .Ltmp452 and .Ltmp453
	.uleb128 .Ltmp454-.Lfunc_begin0         @     jumps to .Ltmp454
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp455-.Lfunc_begin0         @ >> Call Site 138 <<
	.uleb128 .Ltmp456-.Ltmp455              @   Call between .Ltmp455 and .Ltmp456
	.uleb128 .Ltmp457-.Lfunc_begin0         @     jumps to .Ltmp457
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp458-.Lfunc_begin0         @ >> Call Site 139 <<
	.uleb128 .Ltmp459-.Ltmp458              @   Call between .Ltmp458 and .Ltmp459
	.uleb128 .Ltmp460-.Lfunc_begin0         @     jumps to .Ltmp460
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp461-.Lfunc_begin0         @ >> Call Site 140 <<
	.uleb128 .Ltmp462-.Ltmp461              @   Call between .Ltmp461 and .Ltmp462
	.uleb128 .Ltmp463-.Lfunc_begin0         @     jumps to .Ltmp463
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp464-.Lfunc_begin0         @ >> Call Site 141 <<
	.uleb128 .Ltmp465-.Ltmp464              @   Call between .Ltmp464 and .Ltmp465
	.uleb128 .Ltmp466-.Lfunc_begin0         @     jumps to .Ltmp466
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp467-.Lfunc_begin0         @ >> Call Site 142 <<
	.uleb128 .Ltmp468-.Ltmp467              @   Call between .Ltmp467 and .Ltmp468
	.uleb128 .Ltmp469-.Lfunc_begin0         @     jumps to .Ltmp469
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp470-.Lfunc_begin0         @ >> Call Site 143 <<
	.uleb128 .Ltmp471-.Ltmp470              @   Call between .Ltmp470 and .Ltmp471
	.uleb128 .Ltmp472-.Lfunc_begin0         @     jumps to .Ltmp472
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp473-.Lfunc_begin0         @ >> Call Site 144 <<
	.uleb128 .Ltmp474-.Ltmp473              @   Call between .Ltmp473 and .Ltmp474
	.uleb128 .Ltmp475-.Lfunc_begin0         @     jumps to .Ltmp475
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp476-.Lfunc_begin0         @ >> Call Site 145 <<
	.uleb128 .Ltmp477-.Ltmp476              @   Call between .Ltmp476 and .Ltmp477
	.uleb128 .Ltmp478-.Lfunc_begin0         @     jumps to .Ltmp478
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp479-.Lfunc_begin0         @ >> Call Site 146 <<
	.uleb128 .Ltmp480-.Ltmp479              @   Call between .Ltmp479 and .Ltmp480
	.uleb128 .Ltmp481-.Lfunc_begin0         @     jumps to .Ltmp481
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp482-.Lfunc_begin0         @ >> Call Site 147 <<
	.uleb128 .Ltmp483-.Ltmp482              @   Call between .Ltmp482 and .Ltmp483
	.uleb128 .Ltmp484-.Lfunc_begin0         @     jumps to .Ltmp484
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp485-.Lfunc_begin0         @ >> Call Site 148 <<
	.uleb128 .Ltmp486-.Ltmp485              @   Call between .Ltmp485 and .Ltmp486
	.uleb128 .Ltmp487-.Lfunc_begin0         @     jumps to .Ltmp487
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp488-.Lfunc_begin0         @ >> Call Site 149 <<
	.uleb128 .Ltmp489-.Ltmp488              @   Call between .Ltmp488 and .Ltmp489
	.uleb128 .Ltmp490-.Lfunc_begin0         @     jumps to .Ltmp490
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp491-.Lfunc_begin0         @ >> Call Site 150 <<
	.uleb128 .Ltmp492-.Ltmp491              @   Call between .Ltmp491 and .Ltmp492
	.uleb128 .Ltmp493-.Lfunc_begin0         @     jumps to .Ltmp493
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp494-.Lfunc_begin0         @ >> Call Site 151 <<
	.uleb128 .Ltmp495-.Ltmp494              @   Call between .Ltmp494 and .Ltmp495
	.uleb128 .Ltmp496-.Lfunc_begin0         @     jumps to .Ltmp496
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp497-.Lfunc_begin0         @ >> Call Site 152 <<
	.uleb128 .Ltmp498-.Ltmp497              @   Call between .Ltmp497 and .Ltmp498
	.uleb128 .Ltmp499-.Lfunc_begin0         @     jumps to .Ltmp499
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp500-.Lfunc_begin0         @ >> Call Site 153 <<
	.uleb128 .Ltmp501-.Ltmp500              @   Call between .Ltmp500 and .Ltmp501
	.uleb128 .Ltmp502-.Lfunc_begin0         @     jumps to .Ltmp502
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp503-.Lfunc_begin0         @ >> Call Site 154 <<
	.uleb128 .Ltmp504-.Ltmp503              @   Call between .Ltmp503 and .Ltmp504
	.uleb128 .Ltmp505-.Lfunc_begin0         @     jumps to .Ltmp505
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp506-.Lfunc_begin0         @ >> Call Site 155 <<
	.uleb128 .Ltmp507-.Ltmp506              @   Call between .Ltmp506 and .Ltmp507
	.uleb128 .Ltmp508-.Lfunc_begin0         @     jumps to .Ltmp508
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp509-.Lfunc_begin0         @ >> Call Site 156 <<
	.uleb128 .Ltmp510-.Ltmp509              @   Call between .Ltmp509 and .Ltmp510
	.uleb128 .Ltmp511-.Lfunc_begin0         @     jumps to .Ltmp511
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp512-.Lfunc_begin0         @ >> Call Site 157 <<
	.uleb128 .Ltmp513-.Ltmp512              @   Call between .Ltmp512 and .Ltmp513
	.uleb128 .Ltmp514-.Lfunc_begin0         @     jumps to .Ltmp514
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp515-.Lfunc_begin0         @ >> Call Site 158 <<
	.uleb128 .Ltmp516-.Ltmp515              @   Call between .Ltmp515 and .Ltmp516
	.uleb128 .Ltmp517-.Lfunc_begin0         @     jumps to .Ltmp517
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp518-.Lfunc_begin0         @ >> Call Site 159 <<
	.uleb128 .Ltmp519-.Ltmp518              @   Call between .Ltmp518 and .Ltmp519
	.uleb128 .Ltmp520-.Lfunc_begin0         @     jumps to .Ltmp520
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp521-.Lfunc_begin0         @ >> Call Site 160 <<
	.uleb128 .Ltmp522-.Ltmp521              @   Call between .Ltmp521 and .Ltmp522
	.uleb128 .Ltmp523-.Lfunc_begin0         @     jumps to .Ltmp523
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp524-.Lfunc_begin0         @ >> Call Site 161 <<
	.uleb128 .Ltmp525-.Ltmp524              @   Call between .Ltmp524 and .Ltmp525
	.uleb128 .Ltmp526-.Lfunc_begin0         @     jumps to .Ltmp526
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp527-.Lfunc_begin0         @ >> Call Site 162 <<
	.uleb128 .Ltmp528-.Ltmp527              @   Call between .Ltmp527 and .Ltmp528
	.uleb128 .Ltmp529-.Lfunc_begin0         @     jumps to .Ltmp529
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp530-.Lfunc_begin0         @ >> Call Site 163 <<
	.uleb128 .Ltmp531-.Ltmp530              @   Call between .Ltmp530 and .Ltmp531
	.uleb128 .Ltmp532-.Lfunc_begin0         @     jumps to .Ltmp532
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp533-.Lfunc_begin0         @ >> Call Site 164 <<
	.uleb128 .Ltmp534-.Ltmp533              @   Call between .Ltmp533 and .Ltmp534
	.uleb128 .Ltmp535-.Lfunc_begin0         @     jumps to .Ltmp535
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp536-.Lfunc_begin0         @ >> Call Site 165 <<
	.uleb128 .Ltmp537-.Ltmp536              @   Call between .Ltmp536 and .Ltmp537
	.uleb128 .Ltmp538-.Lfunc_begin0         @     jumps to .Ltmp538
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp539-.Lfunc_begin0         @ >> Call Site 166 <<
	.uleb128 .Ltmp540-.Ltmp539              @   Call between .Ltmp539 and .Ltmp540
	.uleb128 .Ltmp541-.Lfunc_begin0         @     jumps to .Ltmp541
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp542-.Lfunc_begin0         @ >> Call Site 167 <<
	.uleb128 .Ltmp543-.Ltmp542              @   Call between .Ltmp542 and .Ltmp543
	.uleb128 .Ltmp544-.Lfunc_begin0         @     jumps to .Ltmp544
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp545-.Lfunc_begin0         @ >> Call Site 168 <<
	.uleb128 .Ltmp546-.Ltmp545              @   Call between .Ltmp545 and .Ltmp546
	.uleb128 .Ltmp547-.Lfunc_begin0         @     jumps to .Ltmp547
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp548-.Lfunc_begin0         @ >> Call Site 169 <<
	.uleb128 .Ltmp549-.Ltmp548              @   Call between .Ltmp548 and .Ltmp549
	.uleb128 .Ltmp550-.Lfunc_begin0         @     jumps to .Ltmp550
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp551-.Lfunc_begin0         @ >> Call Site 170 <<
	.uleb128 .Ltmp552-.Ltmp551              @   Call between .Ltmp551 and .Ltmp552
	.uleb128 .Ltmp553-.Lfunc_begin0         @     jumps to .Ltmp553
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp554-.Lfunc_begin0         @ >> Call Site 171 <<
	.uleb128 .Ltmp555-.Ltmp554              @   Call between .Ltmp554 and .Ltmp555
	.uleb128 .Ltmp556-.Lfunc_begin0         @     jumps to .Ltmp556
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp557-.Lfunc_begin0         @ >> Call Site 172 <<
	.uleb128 .Ltmp558-.Ltmp557              @   Call between .Ltmp557 and .Ltmp558
	.uleb128 .Ltmp559-.Lfunc_begin0         @     jumps to .Ltmp559
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp560-.Lfunc_begin0         @ >> Call Site 173 <<
	.uleb128 .Ltmp561-.Ltmp560              @   Call between .Ltmp560 and .Ltmp561
	.uleb128 .Ltmp562-.Lfunc_begin0         @     jumps to .Ltmp562
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp563-.Lfunc_begin0         @ >> Call Site 174 <<
	.uleb128 .Ltmp564-.Ltmp563              @   Call between .Ltmp563 and .Ltmp564
	.uleb128 .Ltmp565-.Lfunc_begin0         @     jumps to .Ltmp565
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp566-.Lfunc_begin0         @ >> Call Site 175 <<
	.uleb128 .Ltmp567-.Ltmp566              @   Call between .Ltmp566 and .Ltmp567
	.uleb128 .Ltmp568-.Lfunc_begin0         @     jumps to .Ltmp568
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp569-.Lfunc_begin0         @ >> Call Site 176 <<
	.uleb128 .Ltmp570-.Ltmp569              @   Call between .Ltmp569 and .Ltmp570
	.uleb128 .Ltmp571-.Lfunc_begin0         @     jumps to .Ltmp571
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp572-.Lfunc_begin0         @ >> Call Site 177 <<
	.uleb128 .Ltmp575-.Ltmp572              @   Call between .Ltmp572 and .Ltmp575
	.uleb128 .Ltmp576-.Lfunc_begin0         @     jumps to .Ltmp576
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp577-.Lfunc_begin0         @ >> Call Site 178 <<
	.uleb128 .Ltmp578-.Ltmp577              @   Call between .Ltmp577 and .Ltmp578
	.uleb128 .Ltmp579-.Lfunc_begin0         @     jumps to .Ltmp579
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp580-.Lfunc_begin0         @ >> Call Site 179 <<
	.uleb128 .Ltmp583-.Ltmp580              @   Call between .Ltmp580 and .Ltmp583
	.uleb128 .Ltmp584-.Lfunc_begin0         @     jumps to .Ltmp584
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp585-.Lfunc_begin0         @ >> Call Site 180 <<
	.uleb128 .Ltmp588-.Ltmp585              @   Call between .Ltmp585 and .Ltmp588
	.uleb128 .Ltmp589-.Lfunc_begin0         @     jumps to .Ltmp589
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp590-.Lfunc_begin0         @ >> Call Site 181 <<
	.uleb128 .Ltmp591-.Ltmp590              @   Call between .Ltmp590 and .Ltmp591
	.uleb128 .Ltmp592-.Lfunc_begin0         @     jumps to .Ltmp592
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp593-.Lfunc_begin0         @ >> Call Site 182 <<
	.uleb128 .Ltmp594-.Ltmp593              @   Call between .Ltmp593 and .Ltmp594
	.uleb128 .Ltmp595-.Lfunc_begin0         @     jumps to .Ltmp595
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp596-.Lfunc_begin0         @ >> Call Site 183 <<
	.uleb128 .Ltmp597-.Ltmp596              @   Call between .Ltmp596 and .Ltmp597
	.uleb128 .Ltmp598-.Lfunc_begin0         @     jumps to .Ltmp598
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp599-.Lfunc_begin0         @ >> Call Site 184 <<
	.uleb128 .Ltmp602-.Ltmp599              @   Call between .Ltmp599 and .Ltmp602
	.uleb128 .Ltmp603-.Lfunc_begin0         @     jumps to .Ltmp603
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp604-.Lfunc_begin0         @ >> Call Site 185 <<
	.uleb128 .Ltmp605-.Ltmp604              @   Call between .Ltmp604 and .Ltmp605
	.uleb128 .Ltmp606-.Lfunc_begin0         @     jumps to .Ltmp606
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp607-.Lfunc_begin0         @ >> Call Site 186 <<
	.uleb128 .Ltmp608-.Ltmp607              @   Call between .Ltmp607 and .Ltmp608
	.uleb128 .Ltmp609-.Lfunc_begin0         @     jumps to .Ltmp609
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp610-.Lfunc_begin0         @ >> Call Site 187 <<
	.uleb128 .Ltmp613-.Ltmp610              @   Call between .Ltmp610 and .Ltmp613
	.uleb128 .Ltmp614-.Lfunc_begin0         @     jumps to .Ltmp614
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp615-.Lfunc_begin0         @ >> Call Site 188 <<
	.uleb128 .Ltmp616-.Ltmp615              @   Call between .Ltmp615 and .Ltmp616
	.uleb128 .Ltmp617-.Lfunc_begin0         @     jumps to .Ltmp617
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp618-.Lfunc_begin0         @ >> Call Site 189 <<
	.uleb128 .Ltmp619-.Ltmp618              @   Call between .Ltmp618 and .Ltmp619
	.uleb128 .Ltmp620-.Lfunc_begin0         @     jumps to .Ltmp620
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp621-.Lfunc_begin0         @ >> Call Site 190 <<
	.uleb128 .Ltmp626-.Ltmp621              @   Call between .Ltmp621 and .Ltmp626
	.uleb128 .Ltmp627-.Lfunc_begin0         @     jumps to .Ltmp627
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp628-.Lfunc_begin0         @ >> Call Site 191 <<
	.uleb128 .Ltmp629-.Ltmp628              @   Call between .Ltmp628 and .Ltmp629
	.uleb128 .Ltmp630-.Lfunc_begin0         @     jumps to .Ltmp630
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp631-.Lfunc_begin0         @ >> Call Site 192 <<
	.uleb128 .Ltmp632-.Ltmp631              @   Call between .Ltmp631 and .Ltmp632
	.uleb128 .Ltmp633-.Lfunc_begin0         @     jumps to .Ltmp633
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp634-.Lfunc_begin0         @ >> Call Site 193 <<
	.uleb128 .Ltmp647-.Ltmp634              @   Call between .Ltmp634 and .Ltmp647
	.uleb128 .Ltmp648-.Lfunc_begin0         @     jumps to .Ltmp648
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp649-.Lfunc_begin0         @ >> Call Site 194 <<
	.uleb128 .Ltmp650-.Ltmp649              @   Call between .Ltmp649 and .Ltmp650
	.uleb128 .Ltmp651-.Lfunc_begin0         @     jumps to .Ltmp651
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp652-.Lfunc_begin0         @ >> Call Site 195 <<
	.uleb128 .Ltmp653-.Ltmp652              @   Call between .Ltmp652 and .Ltmp653
	.uleb128 .Ltmp654-.Lfunc_begin0         @     jumps to .Ltmp654
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp675-.Lfunc_begin0         @ >> Call Site 196 <<
	.uleb128 .Ltmp676-.Ltmp675              @   Call between .Ltmp675 and .Ltmp676
	.uleb128 .Ltmp677-.Lfunc_begin0         @     jumps to .Ltmp677
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp655-.Lfunc_begin0         @ >> Call Site 197 <<
	.uleb128 .Ltmp656-.Ltmp655              @   Call between .Ltmp655 and .Ltmp656
	.uleb128 .Ltmp657-.Lfunc_begin0         @     jumps to .Ltmp657
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp658-.Lfunc_begin0         @ >> Call Site 198 <<
	.uleb128 .Ltmp659-.Ltmp658              @   Call between .Ltmp658 and .Ltmp659
	.uleb128 .Ltmp660-.Lfunc_begin0         @     jumps to .Ltmp660
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp661-.Lfunc_begin0         @ >> Call Site 199 <<
	.uleb128 .Ltmp662-.Ltmp661              @   Call between .Ltmp661 and .Ltmp662
	.uleb128 .Ltmp663-.Lfunc_begin0         @     jumps to .Ltmp663
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp664-.Lfunc_begin0         @ >> Call Site 200 <<
	.uleb128 .Ltmp665-.Ltmp664              @   Call between .Ltmp664 and .Ltmp665
	.uleb128 .Ltmp666-.Lfunc_begin0         @     jumps to .Ltmp666
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp667-.Lfunc_begin0         @ >> Call Site 201 <<
	.uleb128 .Ltmp668-.Ltmp667              @   Call between .Ltmp667 and .Ltmp668
	.uleb128 .Ltmp669-.Lfunc_begin0         @     jumps to .Ltmp669
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp668-.Lfunc_begin0         @ >> Call Site 202 <<
	.uleb128 .Ltmp670-.Ltmp668              @   Call between .Ltmp668 and .Ltmp670
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp670-.Lfunc_begin0         @ >> Call Site 203 <<
	.uleb128 .Ltmp671-.Ltmp670              @   Call between .Ltmp670 and .Ltmp671
	.uleb128 .Ltmp672-.Lfunc_begin0         @     jumps to .Ltmp672
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp671-.Lfunc_begin0         @ >> Call Site 204 <<
	.uleb128 .Ltmp673-.Ltmp671              @   Call between .Ltmp671 and .Ltmp673
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp673-.Lfunc_begin0         @ >> Call Site 205 <<
	.uleb128 .Ltmp674-.Ltmp673              @   Call between .Ltmp673 and .Ltmp674
	.uleb128 .Ltmp677-.Lfunc_begin0         @     jumps to .Ltmp677
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp685-.Lfunc_begin0         @ >> Call Site 206 <<
	.uleb128 .Ltmp688-.Ltmp685              @   Call between .Ltmp685 and .Ltmp688
	.uleb128 .Ltmp689-.Lfunc_begin0         @     jumps to .Ltmp689
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp690-.Lfunc_begin0         @ >> Call Site 207 <<
	.uleb128 .Ltmp691-.Ltmp690              @   Call between .Ltmp690 and .Ltmp691
	.uleb128 .Ltmp692-.Lfunc_begin0         @     jumps to .Ltmp692
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp693-.Lfunc_begin0         @ >> Call Site 208 <<
	.uleb128 .Ltmp694-.Ltmp693              @   Call between .Ltmp693 and .Ltmp694
	.uleb128 .Ltmp695-.Lfunc_begin0         @     jumps to .Ltmp695
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp696-.Lfunc_begin0         @ >> Call Site 209 <<
	.uleb128 .Ltmp697-.Ltmp696              @   Call between .Ltmp696 and .Ltmp697
	.uleb128 .Ltmp698-.Lfunc_begin0         @     jumps to .Ltmp698
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp699-.Lfunc_begin0         @ >> Call Site 210 <<
	.uleb128 .Ltmp712-.Ltmp699              @   Call between .Ltmp699 and .Ltmp712
	.uleb128 .Ltmp773-.Lfunc_begin0         @     jumps to .Ltmp773
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp713-.Lfunc_begin0         @ >> Call Site 211 <<
	.uleb128 .Ltmp714-.Ltmp713              @   Call between .Ltmp713 and .Ltmp714
	.uleb128 .Ltmp715-.Lfunc_begin0         @     jumps to .Ltmp715
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp716-.Lfunc_begin0         @ >> Call Site 212 <<
	.uleb128 .Ltmp717-.Ltmp716              @   Call between .Ltmp716 and .Ltmp717
	.uleb128 .Ltmp718-.Lfunc_begin0         @     jumps to .Ltmp718
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp719-.Lfunc_begin0         @ >> Call Site 213 <<
	.uleb128 .Ltmp720-.Ltmp719              @   Call between .Ltmp719 and .Ltmp720
	.uleb128 .Ltmp721-.Lfunc_begin0         @     jumps to .Ltmp721
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp722-.Lfunc_begin0         @ >> Call Site 214 <<
	.uleb128 .Ltmp725-.Ltmp722              @   Call between .Ltmp722 and .Ltmp725
	.uleb128 .Ltmp726-.Lfunc_begin0         @     jumps to .Ltmp726
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp727-.Lfunc_begin0         @ >> Call Site 215 <<
	.uleb128 .Ltmp728-.Ltmp727              @   Call between .Ltmp727 and .Ltmp728
	.uleb128 .Ltmp729-.Lfunc_begin0         @     jumps to .Ltmp729
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp730-.Lfunc_begin0         @ >> Call Site 216 <<
	.uleb128 .Ltmp735-.Ltmp730              @   Call between .Ltmp730 and .Ltmp735
	.uleb128 .Ltmp736-.Lfunc_begin0         @     jumps to .Ltmp736
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp737-.Lfunc_begin0         @ >> Call Site 217 <<
	.uleb128 .Ltmp738-.Ltmp737              @   Call between .Ltmp737 and .Ltmp738
	.uleb128 .Ltmp739-.Lfunc_begin0         @     jumps to .Ltmp739
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp740-.Lfunc_begin0         @ >> Call Site 218 <<
	.uleb128 .Ltmp745-.Ltmp740              @   Call between .Ltmp740 and .Ltmp745
	.uleb128 .Ltmp746-.Lfunc_begin0         @     jumps to .Ltmp746
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp747-.Lfunc_begin0         @ >> Call Site 219 <<
	.uleb128 .Ltmp748-.Ltmp747              @   Call between .Ltmp747 and .Ltmp748
	.uleb128 .Ltmp749-.Lfunc_begin0         @     jumps to .Ltmp749
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp750-.Lfunc_begin0         @ >> Call Site 220 <<
	.uleb128 .Ltmp755-.Ltmp750              @   Call between .Ltmp750 and .Ltmp755
	.uleb128 .Ltmp756-.Lfunc_begin0         @     jumps to .Ltmp756
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp757-.Lfunc_begin0         @ >> Call Site 221 <<
	.uleb128 .Ltmp758-.Ltmp757              @   Call between .Ltmp757 and .Ltmp758
	.uleb128 .Ltmp759-.Lfunc_begin0         @     jumps to .Ltmp759
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp760-.Lfunc_begin0         @ >> Call Site 222 <<
	.uleb128 .Ltmp761-.Ltmp760              @   Call between .Ltmp760 and .Ltmp761
	.uleb128 .Ltmp762-.Lfunc_begin0         @     jumps to .Ltmp762
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp763-.Lfunc_begin0         @ >> Call Site 223 <<
	.uleb128 .Ltmp772-.Ltmp763              @   Call between .Ltmp763 and .Ltmp772
	.uleb128 .Ltmp773-.Lfunc_begin0         @     jumps to .Ltmp773
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp774-.Lfunc_begin0         @ >> Call Site 224 <<
	.uleb128 .Ltmp775-.Ltmp774              @   Call between .Ltmp774 and .Ltmp775
	.uleb128 .Ltmp776-.Lfunc_begin0         @     jumps to .Ltmp776
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp777-.Lfunc_begin0         @ >> Call Site 225 <<
	.uleb128 .Ltmp778-.Ltmp777              @   Call between .Ltmp777 and .Ltmp778
	.uleb128 .Ltmp779-.Lfunc_begin0         @     jumps to .Ltmp779
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp780-.Lfunc_begin0         @ >> Call Site 226 <<
	.uleb128 .Ltmp781-.Ltmp780              @   Call between .Ltmp780 and .Ltmp781
	.uleb128 .Ltmp782-.Lfunc_begin0         @     jumps to .Ltmp782
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp783-.Lfunc_begin0         @ >> Call Site 227 <<
	.uleb128 .Ltmp784-.Ltmp783              @   Call between .Ltmp783 and .Ltmp784
	.uleb128 .Ltmp785-.Lfunc_begin0         @     jumps to .Ltmp785
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp786-.Lfunc_begin0         @ >> Call Site 228 <<
	.uleb128 .Ltmp787-.Ltmp786              @   Call between .Ltmp786 and .Ltmp787
	.uleb128 .Ltmp788-.Lfunc_begin0         @     jumps to .Ltmp788
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp789-.Lfunc_begin0         @ >> Call Site 229 <<
	.uleb128 .Ltmp790-.Ltmp789              @   Call between .Ltmp789 and .Ltmp790
	.uleb128 .Ltmp791-.Lfunc_begin0         @     jumps to .Ltmp791
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp792-.Lfunc_begin0         @ >> Call Site 230 <<
	.uleb128 .Ltmp795-.Ltmp792              @   Call between .Ltmp792 and .Ltmp795
	.uleb128 .Ltmp796-.Lfunc_begin0         @     jumps to .Ltmp796
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp678-.Lfunc_begin0         @ >> Call Site 231 <<
	.uleb128 .Ltmp681-.Ltmp678              @   Call between .Ltmp678 and .Ltmp681
	.uleb128 .Ltmp684-.Lfunc_begin0         @     jumps to .Ltmp684
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp681-.Lfunc_begin0         @ >> Call Site 232 <<
	.uleb128 .Ltmp390-.Ltmp681              @   Call between .Ltmp681 and .Ltmp390
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp390-.Lfunc_begin0         @ >> Call Site 233 <<
	.uleb128 .Ltmp391-.Ltmp390              @   Call between .Ltmp390 and .Ltmp391
	.uleb128 .Ltmp392-.Lfunc_begin0         @     jumps to .Ltmp392
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp391-.Lfunc_begin0         @ >> Call Site 234 <<
	.uleb128 .Ltmp379-.Ltmp391              @   Call between .Ltmp391 and .Ltmp379
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp379-.Lfunc_begin0         @ >> Call Site 235 <<
	.uleb128 .Ltmp380-.Ltmp379              @   Call between .Ltmp379 and .Ltmp380
	.uleb128 .Ltmp392-.Lfunc_begin0         @     jumps to .Ltmp392
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp380-.Lfunc_begin0         @ >> Call Site 236 <<
	.uleb128 .Ltmp371-.Ltmp380              @   Call between .Ltmp380 and .Ltmp371
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp371-.Lfunc_begin0         @ >> Call Site 237 <<
	.uleb128 .Ltmp372-.Ltmp371              @   Call between .Ltmp371 and .Ltmp372
	.uleb128 .Ltmp392-.Lfunc_begin0         @     jumps to .Ltmp392
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp372-.Lfunc_begin0         @ >> Call Site 238 <<
	.uleb128 .Ltmp363-.Ltmp372              @   Call between .Ltmp372 and .Ltmp363
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp363-.Lfunc_begin0         @ >> Call Site 239 <<
	.uleb128 .Ltmp364-.Ltmp363              @   Call between .Ltmp363 and .Ltmp364
	.uleb128 .Ltmp392-.Lfunc_begin0         @     jumps to .Ltmp392
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp364-.Lfunc_begin0         @ >> Call Site 240 <<
	.uleb128 .Ltmp355-.Ltmp364              @   Call between .Ltmp364 and .Ltmp355
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp355-.Lfunc_begin0         @ >> Call Site 241 <<
	.uleb128 .Ltmp356-.Ltmp355              @   Call between .Ltmp355 and .Ltmp356
	.uleb128 .Ltmp392-.Lfunc_begin0         @     jumps to .Ltmp392
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp356-.Lfunc_begin0         @ >> Call Site 242 <<
	.uleb128 .Ltmp344-.Ltmp356              @   Call between .Ltmp356 and .Ltmp344
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp344-.Lfunc_begin0         @ >> Call Site 243 <<
	.uleb128 .Ltmp345-.Ltmp344              @   Call between .Ltmp344 and .Ltmp345
	.uleb128 .Ltmp392-.Lfunc_begin0         @     jumps to .Ltmp392
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp345-.Lfunc_begin0         @ >> Call Site 244 <<
	.uleb128 .Lfunc_end0-.Ltmp345           @   Call between .Ltmp345 and .Lfunc_end0
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end0:
	.byte	0                               @ >> Action Record 1 <<
                                        @   Cleanup
	.byte	0                               @   No further actions
	.byte	1                               @ >> Action Record 2 <<
                                        @   Catch TypeInfo 1
	.byte	125                             @   Continue to action 1
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	_ZTINSt10filesystem7__cxx1116filesystem_errorE(target2) @ TypeInfo 1
.Lttbase0:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE @ -- Begin function _ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE,%function
	.code	32                              @ @_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE
_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE:
.Lfunc_begin1:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	add	r8, r4, #8
	mov	r5, r0
	cmp	r0, #16
	str	r8, [r4]
	mov	r7, r8
	blo	.LBB1_4
@ %bb.1:
	cmn	r5, #1
	ble	.LBB1_12
@ %bb.2:
	add	r0, r5, #1
	cmn	r0, #1
	ble	.LBB1_11
@ %bb.3:
	bl	_Znwj
	mov	r7, r0
	str	r5, [r4, #8]
	str	r0, [r4]
.LBB1_4:
	cmp	r5, #0
	beq	.LBB1_8
@ %bb.5:
	cmp	r5, #1
	bne	.LBB1_7
@ %bb.6:
	ldrb	r0, [r6]
	strb	r0, [r7]
	b	.LBB1_8
.LBB1_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
.LBB1_8:
	mov	r0, #0
	str	r5, [r4, #4]
	strb	r0, [r7, r5]
	add	r5, r4, #24
.Ltmp797:
	mov	r0, r5
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp798:
@ %bb.9:
.Ltmp800:
	mov	r0, r4
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp801:
@ %bb.10:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.LBB1_11:
	bl	_ZSt17__throw_bad_allocv
.LBB1_12:
	ldr	r0, .LCPI1_0
.LPC1_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB1_13:
.Ltmp802:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.LBB1_15
@ %bb.14:
	mov	r0, r5
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB1_15:
	mov	r0, #0
	str	r0, [r5]
	b	.LBB1_17
.LBB1_16:
.Ltmp799:
.LBB1_17:
	ldr	r0, [r4]
	cmp	r0, r8
	beq	.LBB1_19
@ %bb.18:
	bl	_ZdlPv
.LBB1_19:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.20:
.LCPI1_0:
	.long	.L.str.52-(.LPC1_0+8)
.Lfunc_end1:
	.size	_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE, .Lfunc_end1-_ZNSt10filesystem7__cxx114pathC2IA13_cS1_EERKT_NS1_6formatE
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
	.uleb128 .Ltmp797-.Lfunc_begin1         @   Call between .Lfunc_begin1 and .Ltmp797
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp797-.Lfunc_begin1         @ >> Call Site 2 <<
	.uleb128 .Ltmp798-.Ltmp797              @   Call between .Ltmp797 and .Ltmp798
	.uleb128 .Ltmp799-.Lfunc_begin1         @     jumps to .Ltmp799
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp800-.Lfunc_begin1         @ >> Call Site 3 <<
	.uleb128 .Ltmp801-.Ltmp800              @   Call between .Ltmp800 and .Ltmp801
	.uleb128 .Ltmp802-.Lfunc_begin1         @     jumps to .Ltmp802
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp801-.Lfunc_begin1         @ >> Call Site 4 <<
	.uleb128 .Lfunc_end1-.Ltmp801           @   Call between .Ltmp801 and .Lfunc_end1
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end1:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathD2Ev,"axG",%progbits,_ZNSt10filesystem7__cxx114pathD2Ev,comdat
	.weak	_ZNSt10filesystem7__cxx114pathD2Ev @ -- Begin function _ZNSt10filesystem7__cxx114pathD2Ev
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathD2Ev,%function
	.code	32                              @ @_ZNSt10filesystem7__cxx114pathD2Ev
_ZNSt10filesystem7__cxx114pathD2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r1, [r0, #24]!
	cmp	r1, #0
	beq	.LBB2_2
@ %bb.1:
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB2_2:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [r4, #24]
	ldr	r0, [r4]
	cmp	r0, r1
	beq	.LBB2_4
@ %bb.3:
	bl	_ZdlPv
.LBB2_4:
	mov	r0, r4
	pop	{r4, pc}
.Lfunc_end2:
	.size	_ZNSt10filesystem7__cxx114pathD2Ev, .Lfunc_end2-_ZNSt10filesystem7__cxx114pathD2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE @ -- Begin function _ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE,%function
	.code	32                              @ @_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE:
.Lfunc_begin2:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	add	r8, r4, #8
	mov	r5, r0
	cmp	r0, #16
	str	r8, [r4]
	mov	r7, r8
	blo	.LBB3_4
@ %bb.1:
	cmn	r5, #1
	ble	.LBB3_12
@ %bb.2:
	add	r0, r5, #1
	cmn	r0, #1
	ble	.LBB3_11
@ %bb.3:
	bl	_Znwj
	mov	r7, r0
	str	r5, [r4, #8]
	str	r0, [r4]
.LBB3_4:
	cmp	r5, #0
	beq	.LBB3_8
@ %bb.5:
	cmp	r5, #1
	bne	.LBB3_7
@ %bb.6:
	ldrb	r0, [r6]
	strb	r0, [r7]
	b	.LBB3_8
.LBB3_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
.LBB3_8:
	mov	r0, #0
	str	r5, [r4, #4]
	strb	r0, [r7, r5]
	add	r5, r4, #24
.Ltmp803:
	mov	r0, r5
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp804:
@ %bb.9:
.Ltmp806:
	mov	r0, r4
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp807:
@ %bb.10:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.LBB3_11:
	bl	_ZSt17__throw_bad_allocv
.LBB3_12:
	ldr	r0, .LCPI3_0
.LPC3_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB3_13:
.Ltmp808:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.LBB3_15
@ %bb.14:
	mov	r0, r5
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB3_15:
	mov	r0, #0
	str	r0, [r5]
	b	.LBB3_17
.LBB3_16:
.Ltmp805:
.LBB3_17:
	ldr	r0, [r4]
	cmp	r0, r8
	beq	.LBB3_19
@ %bb.18:
	bl	_ZdlPv
.LBB3_19:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.20:
.LCPI3_0:
	.long	.L.str.52-(.LPC3_0+8)
.Lfunc_end3:
	.size	_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE, .Lfunc_end3-_ZNSt10filesystem7__cxx114pathC2IA11_cS1_EERKT_NS1_6formatE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table3:
.Lexception2:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.uleb128 .Lfunc_begin2-.Lfunc_begin2    @ >> Call Site 1 <<
	.uleb128 .Ltmp803-.Lfunc_begin2         @   Call between .Lfunc_begin2 and .Ltmp803
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp803-.Lfunc_begin2         @ >> Call Site 2 <<
	.uleb128 .Ltmp804-.Ltmp803              @   Call between .Ltmp803 and .Ltmp804
	.uleb128 .Ltmp805-.Lfunc_begin2         @     jumps to .Ltmp805
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp806-.Lfunc_begin2         @ >> Call Site 3 <<
	.uleb128 .Ltmp807-.Ltmp806              @   Call between .Ltmp806 and .Ltmp807
	.uleb128 .Ltmp808-.Lfunc_begin2         @     jumps to .Ltmp808
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp807-.Lfunc_begin2         @ >> Call Site 4 <<
	.uleb128 .Lfunc_end3-.Ltmp807           @   Call between .Ltmp807 and .Lfunc_end3
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end2:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,"axG",%progbits,_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,comdat
	.weak	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE @ -- Begin function _ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE,%function
	.code	32                              @ @_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE:
.Lfunc_begin3:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	.pad	#32
	sub	sp, sp, #32
	ldrd	r8, r9, [r1]
	mov	r7, sp
	add	r6, r7, #8
	mov	r4, r0
	cmp	r8, #0
	str	r6, [sp]
	bne	.LBB4_2
@ %bb.1:
	cmp	r9, #0
	bne	.LBB4_15
.LBB4_2:
	cmp	r9, #16
	mov	r5, r6
	blo	.LBB4_6
@ %bb.3:
	cmn	r9, #1
	ble	.LBB4_16
@ %bb.4:
	add	r0, r9, #1
	cmn	r0, #1
	ble	.LBB4_14
@ %bb.5:
	bl	_Znwj
	mov	r5, r0
	str	r9, [sp, #8]
	str	r0, [sp]
.LBB4_6:
	cmp	r9, #0
	beq	.LBB4_10
@ %bb.7:
	cmp	r9, #1
	bne	.LBB4_9
@ %bb.8:
	ldrb	r0, [r8]
	strb	r0, [r5]
	b	.LBB4_10
.LBB4_9:
	mov	r0, r5
	mov	r1, r8
	mov	r2, r9
	bl	memcpy
.LBB4_10:
	mov	r0, #0
	str	r9, [sp, #4]
	strb	r0, [r5, r9]
	movw	r0, #23586
	strh	r0, [sp, #28]
	str	r7, [sp, #24]
.Ltmp809:
	add	r1, sp, #24
	mov	r0, r4
	bl	_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE
.Ltmp810:
@ %bb.11:
	ldr	r0, [sp]
	cmp	r0, r6
	beq	.LBB4_13
@ %bb.12:
	bl	_ZdlPv
.LBB4_13:
	mov	r0, r4
	add	sp, sp, #32
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB4_14:
	bl	_ZSt17__throw_bad_allocv
.LBB4_15:
	ldr	r0, .LCPI4_0
.LPC4_0:
	add	r0, pc, r0
	bl	_ZSt19__throw_logic_errorPKc
.LBB4_16:
	ldr	r0, .LCPI4_1
.LPC4_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB4_17:
.Ltmp811:
	ldr	r0, [sp]
	cmp	r0, r6
	beq	.LBB4_19
@ %bb.18:
	bl	_ZdlPv
.LBB4_19:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.20:
.LCPI4_0:
	.long	.L.str.53-(.LPC4_0+8)
.LCPI4_1:
	.long	.L.str.52-(.LPC4_1+8)
.Lfunc_end4:
	.size	_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE, .Lfunc_end4-_ZNSt10filesystem7__cxx11lsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES8_RKNS0_4pathE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table4:
.Lexception3:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.uleb128 .Lfunc_begin3-.Lfunc_begin3    @ >> Call Site 1 <<
	.uleb128 .Ltmp809-.Lfunc_begin3         @   Call between .Lfunc_begin3 and .Ltmp809
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp809-.Lfunc_begin3         @ >> Call Site 2 <<
	.uleb128 .Ltmp810-.Ltmp809              @   Call between .Ltmp809 and .Ltmp810
	.uleb128 .Ltmp811-.Lfunc_begin3         @     jumps to .Ltmp811
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp810-.Lfunc_begin3         @ >> Call Site 3 <<
	.uleb128 .Lfunc_end4-.Ltmp810           @   Call between .Ltmp810 and .Lfunc_end4
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end3:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE @ -- Begin function _ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE,%function
	.code	32                              @ @_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE:
.Lfunc_begin4:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	add	r8, r4, #8
	mov	r5, r0
	cmp	r0, #16
	str	r8, [r4]
	mov	r7, r8
	blo	.LBB5_4
@ %bb.1:
	cmn	r5, #1
	ble	.LBB5_12
@ %bb.2:
	add	r0, r5, #1
	cmn	r0, #1
	ble	.LBB5_11
@ %bb.3:
	bl	_Znwj
	mov	r7, r0
	str	r5, [r4, #8]
	str	r0, [r4]
.LBB5_4:
	cmp	r5, #0
	beq	.LBB5_8
@ %bb.5:
	cmp	r5, #1
	bne	.LBB5_7
@ %bb.6:
	ldrb	r0, [r6]
	strb	r0, [r7]
	b	.LBB5_8
.LBB5_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
.LBB5_8:
	mov	r0, #0
	str	r5, [r4, #4]
	strb	r0, [r7, r5]
	add	r5, r4, #24
.Ltmp812:
	mov	r0, r5
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp813:
@ %bb.9:
.Ltmp815:
	mov	r0, r4
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp816:
@ %bb.10:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.LBB5_11:
	bl	_ZSt17__throw_bad_allocv
.LBB5_12:
	ldr	r0, .LCPI5_0
.LPC5_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB5_13:
.Ltmp817:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.LBB5_15
@ %bb.14:
	mov	r0, r5
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB5_15:
	mov	r0, #0
	str	r0, [r5]
	b	.LBB5_17
.LBB5_16:
.Ltmp814:
.LBB5_17:
	ldr	r0, [r4]
	cmp	r0, r8
	beq	.LBB5_19
@ %bb.18:
	bl	_ZdlPv
.LBB5_19:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.20:
.LCPI5_0:
	.long	.L.str.52-(.LPC5_0+8)
.Lfunc_end5:
	.size	_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE, .Lfunc_end5-_ZNSt10filesystem7__cxx114pathC2IA7_cS1_EERKT_NS1_6formatE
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
	.uleb128 .Ltmp812-.Lfunc_begin4         @   Call between .Lfunc_begin4 and .Ltmp812
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp812-.Lfunc_begin4         @ >> Call Site 2 <<
	.uleb128 .Ltmp813-.Ltmp812              @   Call between .Ltmp812 and .Ltmp813
	.uleb128 .Ltmp814-.Lfunc_begin4         @     jumps to .Ltmp814
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp815-.Lfunc_begin4         @ >> Call Site 3 <<
	.uleb128 .Ltmp816-.Ltmp815              @   Call between .Ltmp815 and .Ltmp816
	.uleb128 .Ltmp817-.Lfunc_begin4         @     jumps to .Ltmp817
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp816-.Lfunc_begin4         @ >> Call Site 4 <<
	.uleb128 .Lfunc_end5-.Ltmp816           @   Call between .Ltmp816 and .Lfunc_end5
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end4:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE @ -- Begin function _ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE,%function
	.code	32                              @ @_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE:
.Lfunc_begin5:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	add	r8, r4, #8
	mov	r5, r0
	cmp	r0, #16
	str	r8, [r4]
	mov	r7, r8
	blo	.LBB6_4
@ %bb.1:
	cmn	r5, #1
	ble	.LBB6_12
@ %bb.2:
	add	r0, r5, #1
	cmn	r0, #1
	ble	.LBB6_11
@ %bb.3:
	bl	_Znwj
	mov	r7, r0
	str	r5, [r4, #8]
	str	r0, [r4]
.LBB6_4:
	cmp	r5, #0
	beq	.LBB6_8
@ %bb.5:
	cmp	r5, #1
	bne	.LBB6_7
@ %bb.6:
	ldrb	r0, [r6]
	strb	r0, [r7]
	b	.LBB6_8
.LBB6_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
.LBB6_8:
	mov	r0, #0
	str	r5, [r4, #4]
	strb	r0, [r7, r5]
	add	r5, r4, #24
.Ltmp818:
	mov	r0, r5
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp819:
@ %bb.9:
.Ltmp821:
	mov	r0, r4
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp822:
@ %bb.10:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.LBB6_11:
	bl	_ZSt17__throw_bad_allocv
.LBB6_12:
	ldr	r0, .LCPI6_0
.LPC6_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB6_13:
.Ltmp823:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.LBB6_15
@ %bb.14:
	mov	r0, r5
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB6_15:
	mov	r0, #0
	str	r0, [r5]
	b	.LBB6_17
.LBB6_16:
.Ltmp820:
.LBB6_17:
	ldr	r0, [r4]
	cmp	r0, r8
	beq	.LBB6_19
@ %bb.18:
	bl	_ZdlPv
.LBB6_19:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.20:
.LCPI6_0:
	.long	.L.str.52-(.LPC6_0+8)
.Lfunc_end6:
	.size	_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE, .Lfunc_end6-_ZNSt10filesystem7__cxx114pathC2IA8_cS1_EERKT_NS1_6formatE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table6:
.Lexception5:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.uleb128 .Lfunc_begin5-.Lfunc_begin5    @ >> Call Site 1 <<
	.uleb128 .Ltmp818-.Lfunc_begin5         @   Call between .Lfunc_begin5 and .Ltmp818
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp818-.Lfunc_begin5         @ >> Call Site 2 <<
	.uleb128 .Ltmp819-.Ltmp818              @   Call between .Ltmp818 and .Ltmp819
	.uleb128 .Ltmp820-.Lfunc_begin5         @     jumps to .Ltmp820
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp821-.Lfunc_begin5         @ >> Call Site 3 <<
	.uleb128 .Ltmp822-.Ltmp821              @   Call between .Ltmp821 and .Ltmp822
	.uleb128 .Ltmp823-.Lfunc_begin5         @     jumps to .Ltmp823
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp822-.Lfunc_begin5         @ >> Call Site 4 <<
	.uleb128 .Lfunc_end6-.Ltmp822           @   Call between .Ltmp822 and .Lfunc_end6
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end5:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE @ -- Begin function _ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE,%function
	.code	32                              @ @_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE:
.Lfunc_begin6:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	add	r8, r4, #8
	mov	r5, r0
	cmp	r0, #16
	str	r8, [r4]
	mov	r7, r8
	blo	.LBB7_4
@ %bb.1:
	cmn	r5, #1
	ble	.LBB7_12
@ %bb.2:
	add	r0, r5, #1
	cmn	r0, #1
	ble	.LBB7_11
@ %bb.3:
	bl	_Znwj
	mov	r7, r0
	str	r5, [r4, #8]
	str	r0, [r4]
.LBB7_4:
	cmp	r5, #0
	beq	.LBB7_8
@ %bb.5:
	cmp	r5, #1
	bne	.LBB7_7
@ %bb.6:
	ldrb	r0, [r6]
	strb	r0, [r7]
	b	.LBB7_8
.LBB7_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
.LBB7_8:
	mov	r0, #0
	str	r5, [r4, #4]
	strb	r0, [r7, r5]
	add	r5, r4, #24
.Ltmp824:
	mov	r0, r5
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp825:
@ %bb.9:
.Ltmp827:
	mov	r0, r4
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp828:
@ %bb.10:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.LBB7_11:
	bl	_ZSt17__throw_bad_allocv
.LBB7_12:
	ldr	r0, .LCPI7_0
.LPC7_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB7_13:
.Ltmp829:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.LBB7_15
@ %bb.14:
	mov	r0, r5
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB7_15:
	mov	r0, #0
	str	r0, [r5]
	b	.LBB7_17
.LBB7_16:
.Ltmp826:
.LBB7_17:
	ldr	r0, [r4]
	cmp	r0, r8
	beq	.LBB7_19
@ %bb.18:
	bl	_ZdlPv
.LBB7_19:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.20:
.LCPI7_0:
	.long	.L.str.52-(.LPC7_0+8)
.Lfunc_end7:
	.size	_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE, .Lfunc_end7-_ZNSt10filesystem7__cxx114pathC2IA10_cS1_EERKT_NS1_6formatE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table7:
.Lexception6:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.uleb128 .Lfunc_begin6-.Lfunc_begin6    @ >> Call Site 1 <<
	.uleb128 .Ltmp824-.Lfunc_begin6         @   Call between .Lfunc_begin6 and .Ltmp824
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp824-.Lfunc_begin6         @ >> Call Site 2 <<
	.uleb128 .Ltmp825-.Ltmp824              @   Call between .Ltmp824 and .Ltmp825
	.uleb128 .Ltmp826-.Lfunc_begin6         @     jumps to .Ltmp826
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp827-.Lfunc_begin6         @ >> Call Site 3 <<
	.uleb128 .Ltmp828-.Ltmp827              @   Call between .Ltmp827 and .Ltmp828
	.uleb128 .Ltmp829-.Lfunc_begin6         @     jumps to .Ltmp829
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp828-.Lfunc_begin6         @ >> Call Site 4 <<
	.uleb128 .Lfunc_end7-.Ltmp828           @   Call between .Ltmp828 and .Lfunc_end7
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end6:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE @ -- Begin function _ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE,%function
	.code	32                              @ @_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE:
.Lfunc_begin7:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	add	r8, r4, #8
	mov	r5, r0
	cmp	r0, #16
	str	r8, [r4]
	mov	r7, r8
	blo	.LBB8_4
@ %bb.1:
	cmn	r5, #1
	ble	.LBB8_12
@ %bb.2:
	add	r0, r5, #1
	cmn	r0, #1
	ble	.LBB8_11
@ %bb.3:
	bl	_Znwj
	mov	r7, r0
	str	r5, [r4, #8]
	str	r0, [r4]
.LBB8_4:
	cmp	r5, #0
	beq	.LBB8_8
@ %bb.5:
	cmp	r5, #1
	bne	.LBB8_7
@ %bb.6:
	ldrb	r0, [r6]
	strb	r0, [r7]
	b	.LBB8_8
.LBB8_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
.LBB8_8:
	mov	r0, #0
	str	r5, [r4, #4]
	strb	r0, [r7, r5]
	add	r5, r4, #24
.Ltmp830:
	mov	r0, r5
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp831:
@ %bb.9:
.Ltmp833:
	mov	r0, r4
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp834:
@ %bb.10:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.LBB8_11:
	bl	_ZSt17__throw_bad_allocv
.LBB8_12:
	ldr	r0, .LCPI8_0
.LPC8_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB8_13:
.Ltmp835:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.LBB8_15
@ %bb.14:
	mov	r0, r5
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB8_15:
	mov	r0, #0
	str	r0, [r5]
	b	.LBB8_17
.LBB8_16:
.Ltmp832:
.LBB8_17:
	ldr	r0, [r4]
	cmp	r0, r8
	beq	.LBB8_19
@ %bb.18:
	bl	_ZdlPv
.LBB8_19:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.20:
.LCPI8_0:
	.long	.L.str.52-(.LPC8_0+8)
.Lfunc_end8:
	.size	_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE, .Lfunc_end8-_ZNSt10filesystem7__cxx114pathC2IA5_cS1_EERKT_NS1_6formatE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table8:
.Lexception7:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end7-.Lcst_begin7
.Lcst_begin7:
	.uleb128 .Lfunc_begin7-.Lfunc_begin7    @ >> Call Site 1 <<
	.uleb128 .Ltmp830-.Lfunc_begin7         @   Call between .Lfunc_begin7 and .Ltmp830
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp830-.Lfunc_begin7         @ >> Call Site 2 <<
	.uleb128 .Ltmp831-.Ltmp830              @   Call between .Ltmp830 and .Ltmp831
	.uleb128 .Ltmp832-.Lfunc_begin7         @     jumps to .Ltmp832
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp833-.Lfunc_begin7         @ >> Call Site 3 <<
	.uleb128 .Ltmp834-.Ltmp833              @   Call between .Ltmp833 and .Ltmp834
	.uleb128 .Ltmp835-.Lfunc_begin7         @     jumps to .Ltmp835
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp834-.Lfunc_begin7         @ >> Call Site 4 <<
	.uleb128 .Lfunc_end8-.Ltmp834           @   Call between .Ltmp834 and .Lfunc_end8
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end7:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE @ -- Begin function _ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE,%function
	.code	32                              @ @_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE:
.Lfunc_begin8:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	add	r8, r4, #8
	mov	r5, r0
	cmp	r0, #16
	str	r8, [r4]
	mov	r7, r8
	blo	.LBB9_4
@ %bb.1:
	cmn	r5, #1
	ble	.LBB9_12
@ %bb.2:
	add	r0, r5, #1
	cmn	r0, #1
	ble	.LBB9_11
@ %bb.3:
	bl	_Znwj
	mov	r7, r0
	str	r5, [r4, #8]
	str	r0, [r4]
.LBB9_4:
	cmp	r5, #0
	beq	.LBB9_8
@ %bb.5:
	cmp	r5, #1
	bne	.LBB9_7
@ %bb.6:
	ldrb	r0, [r6]
	strb	r0, [r7]
	b	.LBB9_8
.LBB9_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
.LBB9_8:
	mov	r0, #0
	str	r5, [r4, #4]
	strb	r0, [r7, r5]
	add	r5, r4, #24
.Ltmp836:
	mov	r0, r5
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp837:
@ %bb.9:
.Ltmp839:
	mov	r0, r4
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp840:
@ %bb.10:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.LBB9_11:
	bl	_ZSt17__throw_bad_allocv
.LBB9_12:
	ldr	r0, .LCPI9_0
.LPC9_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB9_13:
.Ltmp841:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.LBB9_15
@ %bb.14:
	mov	r0, r5
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB9_15:
	mov	r0, #0
	str	r0, [r5]
	b	.LBB9_17
.LBB9_16:
.Ltmp838:
.LBB9_17:
	ldr	r0, [r4]
	cmp	r0, r8
	beq	.LBB9_19
@ %bb.18:
	bl	_ZdlPv
.LBB9_19:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.20:
.LCPI9_0:
	.long	.L.str.52-(.LPC9_0+8)
.Lfunc_end9:
	.size	_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE, .Lfunc_end9-_ZNSt10filesystem7__cxx114pathC2IA2_cS1_EERKT_NS1_6formatE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table9:
.Lexception8:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end8-.Lcst_begin8
.Lcst_begin8:
	.uleb128 .Lfunc_begin8-.Lfunc_begin8    @ >> Call Site 1 <<
	.uleb128 .Ltmp836-.Lfunc_begin8         @   Call between .Lfunc_begin8 and .Ltmp836
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp836-.Lfunc_begin8         @ >> Call Site 2 <<
	.uleb128 .Ltmp837-.Ltmp836              @   Call between .Ltmp836 and .Ltmp837
	.uleb128 .Ltmp838-.Lfunc_begin8         @     jumps to .Ltmp838
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp839-.Lfunc_begin8         @ >> Call Site 3 <<
	.uleb128 .Ltmp840-.Ltmp839              @   Call between .Ltmp839 and .Ltmp840
	.uleb128 .Ltmp841-.Lfunc_begin8         @     jumps to .Ltmp841
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp840-.Lfunc_begin8         @ >> Call Site 4 <<
	.uleb128 .Lfunc_end9-.Ltmp840           @   Call between .Ltmp840 and .Lfunc_end9
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end8:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE @ -- Begin function _ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE,%function
	.code	32                              @ @_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE:
.Lfunc_begin9:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	add	r8, r4, #8
	mov	r5, r0
	cmp	r0, #16
	str	r8, [r4]
	mov	r7, r8
	blo	.LBB10_4
@ %bb.1:
	cmn	r5, #1
	ble	.LBB10_12
@ %bb.2:
	add	r0, r5, #1
	cmn	r0, #1
	ble	.LBB10_11
@ %bb.3:
	bl	_Znwj
	mov	r7, r0
	str	r5, [r4, #8]
	str	r0, [r4]
.LBB10_4:
	cmp	r5, #0
	beq	.LBB10_8
@ %bb.5:
	cmp	r5, #1
	bne	.LBB10_7
@ %bb.6:
	ldrb	r0, [r6]
	strb	r0, [r7]
	b	.LBB10_8
.LBB10_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
.LBB10_8:
	mov	r0, #0
	str	r5, [r4, #4]
	strb	r0, [r7, r5]
	add	r5, r4, #24
.Ltmp842:
	mov	r0, r5
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp843:
@ %bb.9:
.Ltmp845:
	mov	r0, r4
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp846:
@ %bb.10:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.LBB10_11:
	bl	_ZSt17__throw_bad_allocv
.LBB10_12:
	ldr	r0, .LCPI10_0
.LPC10_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB10_13:
.Ltmp847:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.LBB10_15
@ %bb.14:
	mov	r0, r5
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB10_15:
	mov	r0, #0
	str	r0, [r5]
	b	.LBB10_17
.LBB10_16:
.Ltmp844:
.LBB10_17:
	ldr	r0, [r4]
	cmp	r0, r8
	beq	.LBB10_19
@ %bb.18:
	bl	_ZdlPv
.LBB10_19:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.20:
.LCPI10_0:
	.long	.L.str.52-(.LPC10_0+8)
.Lfunc_end10:
	.size	_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE, .Lfunc_end10-_ZNSt10filesystem7__cxx114pathC2IA4_cS1_EERKT_NS1_6formatE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table10:
.Lexception9:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end9-.Lcst_begin9
.Lcst_begin9:
	.uleb128 .Lfunc_begin9-.Lfunc_begin9    @ >> Call Site 1 <<
	.uleb128 .Ltmp842-.Lfunc_begin9         @   Call between .Lfunc_begin9 and .Ltmp842
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp842-.Lfunc_begin9         @ >> Call Site 2 <<
	.uleb128 .Ltmp843-.Ltmp842              @   Call between .Ltmp842 and .Ltmp843
	.uleb128 .Ltmp844-.Lfunc_begin9         @     jumps to .Ltmp844
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp845-.Lfunc_begin9         @ >> Call Site 3 <<
	.uleb128 .Ltmp846-.Ltmp845              @   Call between .Ltmp845 and .Ltmp846
	.uleb128 .Ltmp847-.Lfunc_begin9         @     jumps to .Ltmp847
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp846-.Lfunc_begin9         @ >> Call Site 4 <<
	.uleb128 .Lfunc_end10-.Ltmp846          @   Call between .Ltmp846 and .Lfunc_end10
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end9:
	.p2align	2
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
	.type	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE,%function
	.code	32                              @ @_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE:
.Lfunc_begin10:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#228
	sub	sp, sp, #228
	mov	r10, #0
	mov	r2, r1
	mov	r1, r0
	str	r10, [sp, #224]
	str	r10, [sp, #220]
	str	r10, [sp, #216]
.Ltmp848:
	add	r0, sp, #208
	mov	r3, #0
	str	r1, [sp, #44]                   @ 4-byte Spill
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorC2ERKNS0_4pathENS_17directory_optionsEPSt10error_code
.Ltmp849:
@ %bb.1:
	add	r11, sp, #48
	add	r1, sp, #72
	add	r0, r11, #8
	str	r0, [sp, #12]                   @ 4-byte Spill
	add	r0, sp, #176
	add	r5, sp, #208
	add	r9, r0, #8
	add	r0, r1, #8
	str	r0, [sp, #36]                   @ 4-byte Spill
	add	r0, r1, #8
	str	r0, [sp, #32]                   @ 4-byte Spill
	add	r0, r1, #24
	str	r0, [sp, #16]                   @ 4-byte Spill
	add	r0, sp, #104
	add	r7, r0, #8
	add	r0, sp, #152
	add	r6, r0, #8
	add	r0, sp, #128
	add	r4, r0, #8
	str	r10, [sp, #204]
	str	r10, [sp, #200]
	str	r4, [sp, #28]                   @ 4-byte Spill
	str	r6, [sp, #24]                   @ 4-byte Spill
	str	r9, [sp, #40]                   @ 4-byte Spill
	str	r7, [sp, #20]                   @ 4-byte Spill
	b	.LBB11_3
.LBB11_2:                               @   in Loop: Header=BB11_3 Depth=1
.Ltmp883:
	mov	r0, r5
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorppEv
.Ltmp884:
.LBB11_3:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #204]
	ldr	r1, [sp, #212]
	cmp	r1, r0
	beq	.LBB11_67
@ %bb.4:                                @   in Loop: Header=BB11_3 Depth=1
	mov	r0, r5
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iterator5depthEv
	mov	r1, r0
	add	r0, sp, #128
	bl	_ZNSt7__cxx119to_stringEi
	ldr	r1, [sp, #132]
	cmn	r1, #-2147483647
	beq	.LBB11_88
@ %bb.5:                                @   in Loop: Header=BB11_3 Depth=1
	ldr	r0, [sp, #128]
	add	r5, r1, #1
	ldr	r2, [sp, #136]
	cmp	r0, r4
	movweq	r2, #15
	cmp	r5, r2
	bls	.LBB11_7
@ %bb.6:                                @   in Loop: Header=BB11_3 Depth=1
.Ltmp851:
	mov	r0, #1
	mov	r2, #0
	str	r0, [sp]
	add	r0, sp, #128
	ldr	r3, .LCPI11_1
.LPC11_1:
	add	r3, pc, r3
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
.Ltmp852:
	b	.LBB11_8
.LBB11_7:                               @   in Loop: Header=BB11_3 Depth=1
	mov	r2, #32
	strb	r2, [r0, r1]
.LBB11_8:                               @   in Loop: Header=BB11_3 Depth=1
	ldr	r0, [sp, #128]
	str	r5, [sp, #132]
	strb	r10, [r0, r5]
	ldr	r0, [sp, #128]
	str	r6, [sp, #152]
	cmp	r0, r4
	beq	.LBB11_10
@ %bb.9:                                @   in Loop: Header=BB11_3 Depth=1
	ldr	r5, [sp, #132]
	str	r0, [sp, #152]
	ldr	r0, [sp, #136]
	str	r0, [sp, #160]
	b	.LBB11_11
.LBB11_10:                              @   in Loop: Header=BB11_3 Depth=1
	ldr	r5, [sp, #132]
	mov	r0, r6
	mov	r1, r4
	add	r2, r5, #1
	bl	memcpy
.LBB11_11:                              @   in Loop: Header=BB11_3 Depth=1
	str	r5, [sp, #156]
	add	r5, sp, #208
	strb	r10, [sp, #136]
	mov	r0, r5
	str	r10, [sp, #132]
	str	r4, [sp, #128]
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
	mov	r1, r0
.Ltmp854:
	ldr	r2, [sp, #44]                   @ 4-byte Reload
	add	r0, sp, #72
	bl	_ZNKSt10filesystem7__cxx114path18lexically_relativeERKS1_
.Ltmp855:
@ %bb.12:                               @   in Loop: Header=BB11_3 Depth=1
	ldr	r8, [sp, #72]
	ldr	r10, [sp, #76]
	cmp	r8, #0
	str	r7, [sp, #104]
	bne	.LBB11_14
@ %bb.13:                               @   in Loop: Header=BB11_3 Depth=1
	cmp	r10, #0
	bne	.LBB11_90
.LBB11_14:                              @   in Loop: Header=BB11_3 Depth=1
	cmp	r10, #16
	mov	r9, r7
	blo	.LBB11_19
@ %bb.15:                               @   in Loop: Header=BB11_3 Depth=1
	cmn	r10, #1
	ble	.LBB11_94
@ %bb.16:                               @   in Loop: Header=BB11_3 Depth=1
	add	r0, r10, #1
	cmn	r0, #1
	ble	.LBB11_86
@ %bb.17:                               @   in Loop: Header=BB11_3 Depth=1
.Ltmp857:
	bl	_Znwj
.Ltmp858:
@ %bb.18:                               @   in Loop: Header=BB11_3 Depth=1
	mov	r9, r0
	str	r10, [sp, #112]
	str	r0, [sp, #104]
.LBB11_19:                              @   in Loop: Header=BB11_3 Depth=1
	cmp	r10, #0
	beq	.LBB11_23
@ %bb.20:                               @   in Loop: Header=BB11_3 Depth=1
	cmp	r10, #1
	bne	.LBB11_22
@ %bb.21:                               @   in Loop: Header=BB11_3 Depth=1
	ldrb	r0, [r8]
	strb	r0, [r9]
	b	.LBB11_23
.LBB11_22:                              @   in Loop: Header=BB11_3 Depth=1
	mov	r0, r9
	mov	r1, r8
	mov	r2, r10
	bl	memcpy
.LBB11_23:                              @   in Loop: Header=BB11_3 Depth=1
	mov	r0, #0
	str	r10, [sp, #108]
	strb	r0, [r9, r10]
	mov	r10, #0
.Ltmp860:
	add	r8, sp, #176
	add	r1, sp, #152
	add	r2, sp, #104
	mov	r0, r8
	bl	_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_
.Ltmp861:
@ %bb.24:                               @   in Loop: Header=BB11_3 Depth=1
	ldr	r0, [sp, #104]
	ldr	r9, [sp, #40]                   @ 4-byte Reload
	cmp	r0, r7
	beq	.LBB11_26
@ %bb.25:                               @   in Loop: Header=BB11_3 Depth=1
	bl	_ZdlPv
.LBB11_26:                              @   in Loop: Header=BB11_3 Depth=1
	ldr	r1, [sp, #96]
	ldr	r7, [sp, #36]                   @ 4-byte Reload
	cmp	r1, #0
	beq	.LBB11_28
@ %bb.27:                               @   in Loop: Header=BB11_3 Depth=1
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB11_28:                              @   in Loop: Header=BB11_3 Depth=1
	ldr	r0, [sp, #72]
	ldr	r1, [sp, #32]                   @ 4-byte Reload
	str	r10, [sp, #96]
	cmp	r0, r1
	beq	.LBB11_30
@ %bb.29:                               @   in Loop: Header=BB11_3 Depth=1
	bl	_ZdlPv
.LBB11_30:                              @   in Loop: Header=BB11_3 Depth=1
	ldr	r0, [sp, #152]
	cmp	r0, r6
	beq	.LBB11_32
@ %bb.31:                               @   in Loop: Header=BB11_3 Depth=1
	bl	_ZdlPv
.LBB11_32:                              @   in Loop: Header=BB11_3 Depth=1
	ldr	r0, [sp, #128]
	cmp	r0, r4
	beq	.LBB11_34
@ %bb.33:                               @   in Loop: Header=BB11_3 Depth=1
	bl	_ZdlPv
.LBB11_34:                              @   in Loop: Header=BB11_3 Depth=1
	mov	r0, r5
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
	mov	r1, r0
	ldrb	r0, [r0, #28]
	cmp	r0, #0
	beq	.LBB11_37
@ %bb.35:                               @   in Loop: Header=BB11_3 Depth=1
	cmp	r0, #3
	bne	.LBB11_39
.LBB11_36:                              @   in Loop: Header=BB11_3 Depth=1
	movw	r0, #27680
	mov	r5, #0
	movt	r0, #28265
	mov	r2, #5
	str	r0, [r7]
	mov	r0, #107
	strb	r0, [r7, #4]
	str	r7, [sp, #72]
	strb	r5, [sp, #85]
	b	.LBB11_44
.LBB11_37:                              @   in Loop: Header=BB11_3 Depth=1
.Ltmp863:
	add	r0, sp, #152
	bl	_ZNSt10filesystem14symlink_statusERKNS_7__cxx114pathE
.Ltmp864:
@ %bb.38:                               @   in Loop: Header=BB11_3 Depth=1
	ldrb	r0, [sp, #152]
	cmp	r0, #3
	beq	.LBB11_36
.LBB11_39:                              @   in Loop: Header=BB11_3 Depth=1
	mov	r0, r5
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
	mov	r1, r0
	ldrb	r0, [r0, #28]
	cmp	r0, #3
	cmpne	r0, #0
	bne	.LBB11_42
@ %bb.40:                               @   in Loop: Header=BB11_3 Depth=1
.Ltmp866:
	add	r0, sp, #152
	bl	_ZNSt10filesystem6statusERKNS_7__cxx114pathE
.Ltmp867:
@ %bb.41:                               @   in Loop: Header=BB11_3 Depth=1
	ldrb	r0, [sp, #152]
.LBB11_42:                              @   in Loop: Header=BB11_3 Depth=1
	cmp	r0, #2
	bne	.LBB11_45
@ %bb.43:                               @   in Loop: Header=BB11_3 Depth=1
	movw	r0, #26144
	mov	r5, #0
	movt	r0, #27759
	str	r7, [sp, #72]
	str	r0, [r7]
	movw	r0, #25708
	movt	r0, #29285
	strb	r5, [sp, #87]
	str	r0, [r7, #3]
	mov	r2, #7
.LBB11_44:                              @   in Loop: Header=BB11_3 Depth=1
	str	r2, [sp, #76]
	mov	r3, r7
	b	.LBB11_52
.LBB11_45:                              @   in Loop: Header=BB11_3 Depth=1
	mov	r0, r5
	bl	_ZNKSt10filesystem7__cxx1128recursive_directory_iteratordeEv
.Ltmp869:
	bl	_ZNSt10filesystem9file_sizeERKNS_7__cxx114pathE
.Ltmp870:
@ %bb.46:                               @   in Loop: Header=BB11_3 Depth=1
.Ltmp871:
	mov	r2, r0
	mov	r0, r11
	mov	r3, r1
	bl	_ZNSt7__cxx119to_stringEy
.Ltmp872:
@ %bb.47:                               @   in Loop: Header=BB11_3 Depth=1
.Ltmp874:
	mov	r0, #6
	mov	r1, #0
	str	r0, [sp]
	mov	r0, r11
	ldr	r3, .LCPI11_4
	mov	r2, #0
.LPC11_4:
	add	r3, pc, r3
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp875:
@ %bb.48:                               @   in Loop: Header=BB11_3 Depth=1
	str	r7, [sp, #72]
	mov	r5, r0
	ldr	r1, [r5], #8
	cmp	r1, r5
	beq	.LBB11_50
@ %bb.49:                               @   in Loop: Header=BB11_3 Depth=1
	ldr	r2, [r0, #8]
	str	r2, [sp, #80]
	ldr	r6, [r0, #4]
	str	r1, [sp, #72]
	b	.LBB11_51
.LBB11_50:                              @   in Loop: Header=BB11_3 Depth=1
	ldr	r6, [r0, #4]
	mov	r8, r0
	mov	r0, r7
	add	r2, r6, #1
	bl	memcpy
	mov	r0, r8
	add	r8, sp, #176
.LBB11_51:                              @   in Loop: Header=BB11_3 Depth=1
	str	r5, [r0]
	mov	r5, #1
	str	r6, [sp, #76]
	str	r10, [r0, #4]
	ldr	r3, [sp, #72]
	ldr	r2, [sp, #76]
	strb	r10, [r0, #8]
.LBB11_52:                              @   in Loop: Header=BB11_3 Depth=1
	ldr	r1, [sp, #180]
	mvn	r0, #-2147483648
	eor	r0, r1, r0
	cmp	r0, r2
	blo	.LBB11_92
@ %bb.53:                               @   in Loop: Header=BB11_3 Depth=1
	ldr	r0, [sp, #176]
	add	r6, r1, r2
	ldr	r4, [sp, #184]
	cmp	r0, r9
	movweq	r4, #15
	cmp	r6, r4
	bls	.LBB11_55
@ %bb.54:                               @   in Loop: Header=BB11_3 Depth=1
.Ltmp877:
	str	r2, [sp]
	mov	r0, r8
	mov	r2, #0
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
.Ltmp878:
	ldr	r4, [sp, #28]                   @ 4-byte Reload
	b	.LBB11_59
.LBB11_55:                              @   in Loop: Header=BB11_3 Depth=1
	ldr	r4, [sp, #28]                   @ 4-byte Reload
	cmp	r2, #0
	beq	.LBB11_59
@ %bb.56:                               @   in Loop: Header=BB11_3 Depth=1
	add	r0, r0, r1
	cmp	r2, #1
	bne	.LBB11_58
@ %bb.57:                               @   in Loop: Header=BB11_3 Depth=1
	ldrb	r1, [r3]
	strb	r1, [r0]
	b	.LBB11_59
.LBB11_58:                              @   in Loop: Header=BB11_3 Depth=1
	mov	r1, r3
	bl	memcpy
.LBB11_59:                              @   in Loop: Header=BB11_3 Depth=1
	ldr	r0, [sp, #176]
	str	r6, [sp, #180]
	strb	r10, [r0, r6]
	ldr	r0, [sp, #72]
	cmp	r0, r7
	beq	.LBB11_61
@ %bb.60:                               @   in Loop: Header=BB11_3 Depth=1
	bl	_ZdlPv
.LBB11_61:                              @   in Loop: Header=BB11_3 Depth=1
	ldr	r6, [sp, #24]                   @ 4-byte Reload
	cmp	r5, #0
	ldr	r7, [sp, #20]                   @ 4-byte Reload
	add	r5, sp, #208
	beq	.LBB11_64
@ %bb.62:                               @   in Loop: Header=BB11_3 Depth=1
	ldr	r0, [sp, #48]
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB11_64
@ %bb.63:                               @   in Loop: Header=BB11_3 Depth=1
	bl	_ZdlPv
.LBB11_64:                              @   in Loop: Header=BB11_3 Depth=1
.Ltmp880:
	add	r0, sp, #216
	mov	r1, r8
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_
.Ltmp881:
@ %bb.65:                               @   in Loop: Header=BB11_3 Depth=1
	ldr	r0, [sp, #176]
	cmp	r0, r9
	beq	.LBB11_2
@ %bb.66:                               @   in Loop: Header=BB11_3 Depth=1
	bl	_ZdlPv
	b	.LBB11_2
.LBB11_67:
	add	r0, sp, #200
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	add	r0, sp, #208
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	ldr	r5, [sp, #216]
	ldr	r4, [sp, #220]
	cmp	r5, r4
	beq	.LBB11_76
@ %bb.68:
	sub	r6, r4, r5
	movw	r1, #43691
	movt	r1, #43690
	asr	r0, r6, #3
	mul	r0, r0, r1
	mov	r1, #62
	clz	r0, r0
	sub	r2, r1, r0, lsl #1
.Ltmp899:
	mov	r0, r5
	mov	r1, r4
	bl	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
.Ltmp900:
@ %bb.69:
	cmp	r6, #384
	ble	.LBB11_75
@ %bb.70:
	add	r6, r5, #384
.Ltmp903:
	mov	r0, r5
	mov	r1, r6
	bl	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
.Ltmp904:
@ %bb.71:
	cmp	r6, r4
	beq	.LBB11_76
@ %bb.72:
	add	r5, r5, #384
.LBB11_73:                              @ =>This Inner Loop Header: Depth=1
.Ltmp906:
	mov	r0, r5
	bl	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
.Ltmp907:
@ %bb.74:                               @   in Loop: Header=BB11_73 Depth=1
	add	r6, r6, #24
	add	r5, r5, #24
	cmp	r6, r4
	bne	.LBB11_73
	b	.LBB11_76
.LBB11_75:
.Ltmp901:
	mov	r0, r5
	mov	r1, r4
	bl	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
.Ltmp902:
.LBB11_76:
	ldr	r4, [sp, #216]
	ldr	r5, [sp, #220]
	cmp	r4, r5
	beq	.LBB11_83
.LBB11_77:                              @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r4], #24
	bl	puts
	cmp	r4, r5
	bne	.LBB11_77
@ %bb.78:
	ldr	r5, [sp, #216]
	ldr	r4, [sp, #220]
	cmp	r5, r4
	bne	.LBB11_80
	b	.LBB11_83
.LBB11_79:                              @   in Loop: Header=BB11_80 Depth=1
	add	r5, r5, #16
	cmp	r5, r4
	beq	.LBB11_82
.LBB11_80:                              @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r5], #8
	cmp	r0, r5
	beq	.LBB11_79
@ %bb.81:                               @   in Loop: Header=BB11_80 Depth=1
	bl	_ZdlPv
	b	.LBB11_79
.LBB11_82:
	ldr	r4, [sp, #216]
.LBB11_83:
	cmp	r4, #0
	beq	.LBB11_85
@ %bb.84:
	mov	r0, r4
	bl	_ZdlPv
.LBB11_85:
	add	sp, sp, #228
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB11_86:
.Ltmp889:
	bl	_ZSt17__throw_bad_allocv
.Ltmp890:
@ %bb.87:
.LBB11_88:
.Ltmp896:
	ldr	r0, .LCPI11_0
.LPC11_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp897:
@ %bb.89:
.LBB11_90:
.Ltmp893:
	ldr	r0, .LCPI11_2
.LPC11_2:
	add	r0, pc, r0
	bl	_ZSt19__throw_logic_errorPKc
.Ltmp894:
@ %bb.91:
.LBB11_92:
.Ltmp886:
	ldr	r0, .LCPI11_5
.LPC11_5:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp887:
@ %bb.93:
.LBB11_94:
.Ltmp891:
	ldr	r0, .LCPI11_3
.LPC11_3:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp892:
@ %bb.95:
.LBB11_96:
.Ltmp850:
	b	.LBB11_127
.LBB11_97:
.Ltmp905:
	b	.LBB11_127
.LBB11_98:
.Ltmp908:
	b	.LBB11_127
.LBB11_99:
.Ltmp876:
	b	.LBB11_114
.LBB11_100:
.Ltmp868:
	b	.LBB11_117
.LBB11_101:
.Ltmp865:
	b	.LBB11_117
.LBB11_102:
.Ltmp859:
	b	.LBB11_121
.LBB11_103:
.Ltmp873:
	b	.LBB11_117
.LBB11_104:
.Ltmp879:
	b	.LBB11_111
.LBB11_105:
.Ltmp853:
	b	.LBB11_124
.LBB11_106:
.Ltmp862:
	ldr	r0, [sp, #104]
	cmp	r0, r7
	beq	.LBB11_121
@ %bb.107:
	bl	_ZdlPv
	b	.LBB11_121
.LBB11_108:
.Ltmp882:
	b	.LBB11_117
.LBB11_109:
.Ltmp885:
	b	.LBB11_126
.LBB11_110:
.Ltmp888:
.LBB11_111:
	ldr	r0, [sp, #72]
	ldr	r1, [sp, #36]                   @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB11_113
@ %bb.112:
	bl	_ZdlPv
.LBB11_113:
	ldr	r9, [sp, #40]                   @ 4-byte Reload
	cmp	r5, #0
	beq	.LBB11_117
.LBB11_114:
	ldr	r0, [sp, #48]
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB11_116
@ %bb.115:
	bl	_ZdlPv
.LBB11_116:
	ldr	r9, [sp, #40]                   @ 4-byte Reload
.LBB11_117:
	ldr	r0, [sp, #176]
	cmp	r0, r9
	bne	.LBB11_125
	b	.LBB11_126
.LBB11_118:
.Ltmp898:
	ldr	r4, [sp, #28]                   @ 4-byte Reload
	b	.LBB11_124
.LBB11_119:
.Ltmp856:
	b	.LBB11_122
.LBB11_120:
.Ltmp895:
.LBB11_121:
	add	r0, sp, #72
	bl	_ZNSt10filesystem7__cxx114pathD2Ev
.LBB11_122:
	ldr	r0, [sp, #152]
	cmp	r0, r6
	beq	.LBB11_124
@ %bb.123:
	bl	_ZdlPv
.LBB11_124:
	ldr	r0, [sp, #128]
	cmp	r0, r4
	beq	.LBB11_126
.LBB11_125:
	bl	_ZdlPv
.LBB11_126:
	add	r0, sp, #200
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
	add	r0, sp, #208
	bl	_ZNSt10filesystem7__cxx1128recursive_directory_iteratorD1Ev
.LBB11_127:
	add	r0, sp, #216
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.128:
.LCPI11_0:
	.long	.L.str.60-(.LPC11_0+8)
.LCPI11_1:
	.long	.L.str.47-(.LPC11_1+8)
.LCPI11_2:
	.long	.L.str.53-(.LPC11_2+8)
.LCPI11_3:
	.long	.L.str.52-(.LPC11_3+8)
.LCPI11_4:
	.long	.L.str.56-(.LPC11_4+8)
.LCPI11_5:
	.long	.L.str.60-(.LPC11_5+8)
.Lfunc_end11:
	.size	_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE, .Lfunc_end11-_ZL4treeRKNSt10filesystem7__cxx114pathENS_17directory_optionsE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table11:
.Lexception10:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end10-.Lcst_begin10
.Lcst_begin10:
	.uleb128 .Ltmp848-.Lfunc_begin10        @ >> Call Site 1 <<
	.uleb128 .Ltmp849-.Ltmp848              @   Call between .Ltmp848 and .Ltmp849
	.uleb128 .Ltmp850-.Lfunc_begin10        @     jumps to .Ltmp850
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp883-.Lfunc_begin10        @ >> Call Site 2 <<
	.uleb128 .Ltmp884-.Ltmp883              @   Call between .Ltmp883 and .Ltmp884
	.uleb128 .Ltmp885-.Lfunc_begin10        @     jumps to .Ltmp885
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp851-.Lfunc_begin10        @ >> Call Site 3 <<
	.uleb128 .Ltmp852-.Ltmp851              @   Call between .Ltmp851 and .Ltmp852
	.uleb128 .Ltmp853-.Lfunc_begin10        @     jumps to .Ltmp853
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp852-.Lfunc_begin10        @ >> Call Site 4 <<
	.uleb128 .Ltmp854-.Ltmp852              @   Call between .Ltmp852 and .Ltmp854
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp854-.Lfunc_begin10        @ >> Call Site 5 <<
	.uleb128 .Ltmp855-.Ltmp854              @   Call between .Ltmp854 and .Ltmp855
	.uleb128 .Ltmp856-.Lfunc_begin10        @     jumps to .Ltmp856
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp857-.Lfunc_begin10        @ >> Call Site 6 <<
	.uleb128 .Ltmp858-.Ltmp857              @   Call between .Ltmp857 and .Ltmp858
	.uleb128 .Ltmp859-.Lfunc_begin10        @     jumps to .Ltmp859
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp858-.Lfunc_begin10        @ >> Call Site 7 <<
	.uleb128 .Ltmp860-.Ltmp858              @   Call between .Ltmp858 and .Ltmp860
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp860-.Lfunc_begin10        @ >> Call Site 8 <<
	.uleb128 .Ltmp861-.Ltmp860              @   Call between .Ltmp860 and .Ltmp861
	.uleb128 .Ltmp862-.Lfunc_begin10        @     jumps to .Ltmp862
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp863-.Lfunc_begin10        @ >> Call Site 9 <<
	.uleb128 .Ltmp864-.Ltmp863              @   Call between .Ltmp863 and .Ltmp864
	.uleb128 .Ltmp865-.Lfunc_begin10        @     jumps to .Ltmp865
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp866-.Lfunc_begin10        @ >> Call Site 10 <<
	.uleb128 .Ltmp867-.Ltmp866              @   Call between .Ltmp866 and .Ltmp867
	.uleb128 .Ltmp868-.Lfunc_begin10        @     jumps to .Ltmp868
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp869-.Lfunc_begin10        @ >> Call Site 11 <<
	.uleb128 .Ltmp872-.Ltmp869              @   Call between .Ltmp869 and .Ltmp872
	.uleb128 .Ltmp873-.Lfunc_begin10        @     jumps to .Ltmp873
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp874-.Lfunc_begin10        @ >> Call Site 12 <<
	.uleb128 .Ltmp875-.Ltmp874              @   Call between .Ltmp874 and .Ltmp875
	.uleb128 .Ltmp876-.Lfunc_begin10        @     jumps to .Ltmp876
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp875-.Lfunc_begin10        @ >> Call Site 13 <<
	.uleb128 .Ltmp877-.Ltmp875              @   Call between .Ltmp875 and .Ltmp877
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp877-.Lfunc_begin10        @ >> Call Site 14 <<
	.uleb128 .Ltmp878-.Ltmp877              @   Call between .Ltmp877 and .Ltmp878
	.uleb128 .Ltmp879-.Lfunc_begin10        @     jumps to .Ltmp879
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp878-.Lfunc_begin10        @ >> Call Site 15 <<
	.uleb128 .Ltmp880-.Ltmp878              @   Call between .Ltmp878 and .Ltmp880
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp880-.Lfunc_begin10        @ >> Call Site 16 <<
	.uleb128 .Ltmp881-.Ltmp880              @   Call between .Ltmp880 and .Ltmp881
	.uleb128 .Ltmp882-.Lfunc_begin10        @     jumps to .Ltmp882
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp899-.Lfunc_begin10        @ >> Call Site 17 <<
	.uleb128 .Ltmp904-.Ltmp899              @   Call between .Ltmp899 and .Ltmp904
	.uleb128 .Ltmp905-.Lfunc_begin10        @     jumps to .Ltmp905
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp906-.Lfunc_begin10        @ >> Call Site 18 <<
	.uleb128 .Ltmp907-.Ltmp906              @   Call between .Ltmp906 and .Ltmp907
	.uleb128 .Ltmp908-.Lfunc_begin10        @     jumps to .Ltmp908
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp901-.Lfunc_begin10        @ >> Call Site 19 <<
	.uleb128 .Ltmp902-.Ltmp901              @   Call between .Ltmp901 and .Ltmp902
	.uleb128 .Ltmp905-.Lfunc_begin10        @     jumps to .Ltmp905
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp889-.Lfunc_begin10        @ >> Call Site 20 <<
	.uleb128 .Ltmp890-.Ltmp889              @   Call between .Ltmp889 and .Ltmp890
	.uleb128 .Ltmp895-.Lfunc_begin10        @     jumps to .Ltmp895
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp896-.Lfunc_begin10        @ >> Call Site 21 <<
	.uleb128 .Ltmp897-.Ltmp896              @   Call between .Ltmp896 and .Ltmp897
	.uleb128 .Ltmp898-.Lfunc_begin10        @     jumps to .Ltmp898
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp893-.Lfunc_begin10        @ >> Call Site 22 <<
	.uleb128 .Ltmp894-.Ltmp893              @   Call between .Ltmp893 and .Ltmp894
	.uleb128 .Ltmp895-.Lfunc_begin10        @     jumps to .Ltmp895
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp886-.Lfunc_begin10        @ >> Call Site 23 <<
	.uleb128 .Ltmp887-.Ltmp886              @   Call between .Ltmp886 and .Ltmp887
	.uleb128 .Ltmp888-.Lfunc_begin10        @     jumps to .Ltmp888
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp891-.Lfunc_begin10        @ >> Call Site 24 <<
	.uleb128 .Ltmp892-.Ltmp891              @   Call between .Ltmp891 and .Ltmp892
	.uleb128 .Ltmp895-.Lfunc_begin10        @     jumps to .Ltmp895
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp892-.Lfunc_begin10        @ >> Call Site 25 <<
	.uleb128 .Lfunc_end11-.Ltmp892          @   Call between .Ltmp892 and .Lfunc_end11
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end10:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE @ -- Begin function _ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE,%function
	.code	32                              @ @_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE:
.Lfunc_begin11:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	add	r8, r4, #8
	mov	r5, r0
	cmp	r0, #16
	str	r8, [r4]
	mov	r7, r8
	blo	.LBB12_4
@ %bb.1:
	cmn	r5, #1
	ble	.LBB12_12
@ %bb.2:
	add	r0, r5, #1
	cmn	r0, #1
	ble	.LBB12_11
@ %bb.3:
	bl	_Znwj
	mov	r7, r0
	str	r5, [r4, #8]
	str	r0, [r4]
.LBB12_4:
	cmp	r5, #0
	beq	.LBB12_8
@ %bb.5:
	cmp	r5, #1
	bne	.LBB12_7
@ %bb.6:
	ldrb	r0, [r6]
	strb	r0, [r7]
	b	.LBB12_8
.LBB12_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
.LBB12_8:
	mov	r0, #0
	str	r5, [r4, #4]
	strb	r0, [r7, r5]
	add	r5, r4, #24
.Ltmp909:
	mov	r0, r5
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp910:
@ %bb.9:
.Ltmp912:
	mov	r0, r4
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp913:
@ %bb.10:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.LBB12_11:
	bl	_ZSt17__throw_bad_allocv
.LBB12_12:
	ldr	r0, .LCPI12_0
.LPC12_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB12_13:
.Ltmp914:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.LBB12_15
@ %bb.14:
	mov	r0, r5
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB12_15:
	mov	r0, #0
	str	r0, [r5]
	b	.LBB12_17
.LBB12_16:
.Ltmp911:
.LBB12_17:
	ldr	r0, [r4]
	cmp	r0, r8
	beq	.LBB12_19
@ %bb.18:
	bl	_ZdlPv
.LBB12_19:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.20:
.LCPI12_0:
	.long	.L.str.52-(.LPC12_0+8)
.Lfunc_end12:
	.size	_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE, .Lfunc_end12-_ZNSt10filesystem7__cxx114pathC2IA12_cS1_EERKT_NS1_6formatE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table12:
.Lexception11:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end11-.Lcst_begin11
.Lcst_begin11:
	.uleb128 .Lfunc_begin11-.Lfunc_begin11  @ >> Call Site 1 <<
	.uleb128 .Ltmp909-.Lfunc_begin11        @   Call between .Lfunc_begin11 and .Ltmp909
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp909-.Lfunc_begin11        @ >> Call Site 2 <<
	.uleb128 .Ltmp910-.Ltmp909              @   Call between .Ltmp909 and .Ltmp910
	.uleb128 .Ltmp911-.Lfunc_begin11        @     jumps to .Ltmp911
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp912-.Lfunc_begin11        @ >> Call Site 3 <<
	.uleb128 .Ltmp913-.Ltmp912              @   Call between .Ltmp912 and .Ltmp913
	.uleb128 .Ltmp914-.Lfunc_begin11        @     jumps to .Ltmp914
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp913-.Lfunc_begin11        @ >> Call Site 4 <<
	.uleb128 .Lfunc_end12-.Ltmp913          @   Call between .Ltmp913 and .Lfunc_end12
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end11:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE @ -- Begin function _ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE,%function
	.code	32                              @ @_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE:
.Lfunc_begin12:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	add	r8, r4, #8
	mov	r5, r0
	cmp	r0, #16
	str	r8, [r4]
	mov	r7, r8
	blo	.LBB13_4
@ %bb.1:
	cmn	r5, #1
	ble	.LBB13_12
@ %bb.2:
	add	r0, r5, #1
	cmn	r0, #1
	ble	.LBB13_11
@ %bb.3:
	bl	_Znwj
	mov	r7, r0
	str	r5, [r4, #8]
	str	r0, [r4]
.LBB13_4:
	cmp	r5, #0
	beq	.LBB13_8
@ %bb.5:
	cmp	r5, #1
	bne	.LBB13_7
@ %bb.6:
	ldrb	r0, [r6]
	strb	r0, [r7]
	b	.LBB13_8
.LBB13_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
.LBB13_8:
	mov	r0, #0
	str	r5, [r4, #4]
	strb	r0, [r7, r5]
	add	r5, r4, #24
.Ltmp915:
	mov	r0, r5
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp916:
@ %bb.9:
.Ltmp918:
	mov	r0, r4
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp919:
@ %bb.10:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.LBB13_11:
	bl	_ZSt17__throw_bad_allocv
.LBB13_12:
	ldr	r0, .LCPI13_0
.LPC13_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB13_13:
.Ltmp920:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.LBB13_15
@ %bb.14:
	mov	r0, r5
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB13_15:
	mov	r0, #0
	str	r0, [r5]
	b	.LBB13_17
.LBB13_16:
.Ltmp917:
.LBB13_17:
	ldr	r0, [r4]
	cmp	r0, r8
	beq	.LBB13_19
@ %bb.18:
	bl	_ZdlPv
.LBB13_19:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.20:
.LCPI13_0:
	.long	.L.str.52-(.LPC13_0+8)
.Lfunc_end13:
	.size	_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE, .Lfunc_end13-_ZNSt10filesystem7__cxx114pathC2IA6_cS1_EERKT_NS1_6formatE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table13:
.Lexception12:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end12-.Lcst_begin12
.Lcst_begin12:
	.uleb128 .Lfunc_begin12-.Lfunc_begin12  @ >> Call Site 1 <<
	.uleb128 .Ltmp915-.Lfunc_begin12        @   Call between .Lfunc_begin12 and .Ltmp915
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp915-.Lfunc_begin12        @ >> Call Site 2 <<
	.uleb128 .Ltmp916-.Ltmp915              @   Call between .Ltmp915 and .Ltmp916
	.uleb128 .Ltmp917-.Lfunc_begin12        @     jumps to .Ltmp917
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp918-.Lfunc_begin12        @ >> Call Site 3 <<
	.uleb128 .Ltmp919-.Ltmp918              @   Call between .Ltmp918 and .Ltmp919
	.uleb128 .Ltmp920-.Lfunc_begin12        @     jumps to .Ltmp920
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp919-.Lfunc_begin12        @ >> Call Site 4 <<
	.uleb128 .Lfunc_end13-.Ltmp919          @   Call between .Ltmp919 and .Lfunc_end13
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end12:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE @ -- Begin function _ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE,%function
	.code	32                              @ @_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE
_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE:
.Lfunc_begin13:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	add	r8, r4, #8
	mov	r5, r0
	cmp	r0, #16
	str	r8, [r4]
	mov	r7, r8
	blo	.LBB14_4
@ %bb.1:
	cmn	r5, #1
	ble	.LBB14_12
@ %bb.2:
	add	r0, r5, #1
	cmn	r0, #1
	ble	.LBB14_11
@ %bb.3:
	bl	_Znwj
	mov	r7, r0
	str	r5, [r4, #8]
	str	r0, [r4]
.LBB14_4:
	cmp	r5, #0
	beq	.LBB14_8
@ %bb.5:
	cmp	r5, #1
	bne	.LBB14_7
@ %bb.6:
	ldrb	r0, [r6]
	strb	r0, [r7]
	b	.LBB14_8
.LBB14_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
.LBB14_8:
	mov	r0, #0
	str	r5, [r4, #4]
	strb	r0, [r7, r5]
	add	r5, r4, #24
.Ltmp921:
	mov	r0, r5
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp922:
@ %bb.9:
.Ltmp924:
	mov	r0, r4
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp925:
@ %bb.10:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.LBB14_11:
	bl	_ZSt17__throw_bad_allocv
.LBB14_12:
	ldr	r0, .LCPI14_0
.LPC14_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB14_13:
.Ltmp926:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.LBB14_15
@ %bb.14:
	mov	r0, r5
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB14_15:
	mov	r0, #0
	str	r0, [r5]
	b	.LBB14_17
.LBB14_16:
.Ltmp923:
.LBB14_17:
	ldr	r0, [r4]
	cmp	r0, r8
	beq	.LBB14_19
@ %bb.18:
	bl	_ZdlPv
.LBB14_19:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.20:
.LCPI14_0:
	.long	.L.str.52-(.LPC14_0+8)
.Lfunc_end14:
	.size	_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE, .Lfunc_end14-_ZNSt10filesystem7__cxx114pathC2IA14_cS1_EERKT_NS1_6formatE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table14:
.Lexception13:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end13-.Lcst_begin13
.Lcst_begin13:
	.uleb128 .Lfunc_begin13-.Lfunc_begin13  @ >> Call Site 1 <<
	.uleb128 .Ltmp921-.Lfunc_begin13        @   Call between .Lfunc_begin13 and .Ltmp921
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp921-.Lfunc_begin13        @ >> Call Site 2 <<
	.uleb128 .Ltmp922-.Ltmp921              @   Call between .Ltmp921 and .Ltmp922
	.uleb128 .Ltmp923-.Lfunc_begin13        @     jumps to .Ltmp923
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp924-.Lfunc_begin13        @ >> Call Site 3 <<
	.uleb128 .Ltmp925-.Ltmp924              @   Call between .Ltmp924 and .Ltmp925
	.uleb128 .Ltmp926-.Lfunc_begin13        @     jumps to .Ltmp926
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp925-.Lfunc_begin13        @ >> Call Site 4 <<
	.uleb128 .Lfunc_end14-.Ltmp925          @   Call between .Ltmp925 and .Lfunc_end14
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end13:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE @ -- Begin function _ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE,%function
	.code	32                              @ @_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE:
.Lfunc_begin14:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	add	r8, r4, #8
	mov	r5, r0
	cmp	r0, #16
	str	r8, [r4]
	mov	r7, r8
	blo	.LBB15_4
@ %bb.1:
	cmn	r5, #1
	ble	.LBB15_12
@ %bb.2:
	add	r0, r5, #1
	cmn	r0, #1
	ble	.LBB15_11
@ %bb.3:
	bl	_Znwj
	mov	r7, r0
	str	r5, [r4, #8]
	str	r0, [r4]
.LBB15_4:
	cmp	r5, #0
	beq	.LBB15_8
@ %bb.5:
	cmp	r5, #1
	bne	.LBB15_7
@ %bb.6:
	ldrb	r0, [r6]
	strb	r0, [r7]
	b	.LBB15_8
.LBB15_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
.LBB15_8:
	mov	r0, #0
	str	r5, [r4, #4]
	strb	r0, [r7, r5]
	add	r5, r4, #24
.Ltmp927:
	mov	r0, r5
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp928:
@ %bb.9:
.Ltmp930:
	mov	r0, r4
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp931:
@ %bb.10:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.LBB15_11:
	bl	_ZSt17__throw_bad_allocv
.LBB15_12:
	ldr	r0, .LCPI15_0
.LPC15_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB15_13:
.Ltmp932:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.LBB15_15
@ %bb.14:
	mov	r0, r5
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB15_15:
	mov	r0, #0
	str	r0, [r5]
	b	.LBB15_17
.LBB15_16:
.Ltmp929:
.LBB15_17:
	ldr	r0, [r4]
	cmp	r0, r8
	beq	.LBB15_19
@ %bb.18:
	bl	_ZdlPv
.LBB15_19:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.20:
.LCPI15_0:
	.long	.L.str.52-(.LPC15_0+8)
.Lfunc_end15:
	.size	_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE, .Lfunc_end15-_ZNSt10filesystem7__cxx114pathC2IA17_cS1_EERKT_NS1_6formatE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table15:
.Lexception14:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end14-.Lcst_begin14
.Lcst_begin14:
	.uleb128 .Lfunc_begin14-.Lfunc_begin14  @ >> Call Site 1 <<
	.uleb128 .Ltmp927-.Lfunc_begin14        @   Call between .Lfunc_begin14 and .Ltmp927
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp927-.Lfunc_begin14        @ >> Call Site 2 <<
	.uleb128 .Ltmp928-.Ltmp927              @   Call between .Ltmp927 and .Ltmp928
	.uleb128 .Ltmp929-.Lfunc_begin14        @     jumps to .Ltmp929
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp930-.Lfunc_begin14        @ >> Call Site 3 <<
	.uleb128 .Ltmp931-.Ltmp930              @   Call between .Ltmp930 and .Ltmp931
	.uleb128 .Ltmp932-.Lfunc_begin14        @     jumps to .Ltmp932
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp931-.Lfunc_begin14        @ >> Call Site 4 <<
	.uleb128 .Lfunc_end15-.Ltmp931          @   Call between .Ltmp931 and .Lfunc_end15
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end14:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem7__cxx1118directory_iteratorD2Ev,"axG",%progbits,_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev,comdat
	.weak	_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev @ -- Begin function _ZNSt10filesystem7__cxx1118directory_iteratorD2Ev
	.p2align	2
	.type	_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev,%function
	.code	32                              @ @_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev
_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	ldr	r4, [r0, #4]
	cmp	r4, #0
	beq	.LBB16_3
@ %bb.1:
	ldr	r6, .LCPI16_0
	add	r1, r4, #4
.LPC16_0:
	ldr	r6, [pc, r6]
	ldrb	r2, [r6]
	cmp	r2, #0
	beq	.LBB16_4
@ %bb.2:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	cmp	r2, #1
	beq	.LBB16_7
.LBB16_3:
	pop	{r4, r5, r6, r7, r11, pc}
.LBB16_4:
	dmb	ish
.LBB16_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB16_5
@ %bb.6:
	dmb	ish
	cmp	r2, #1
	bne	.LBB16_3
.LBB16_7:
	mov	r7, r4
	mov	r5, r0
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB16_9
@ %bb.8:
	ldr	r1, [r7]
	sub	r0, r1, #1
	str	r0, [r7]
	b	.LBB16_12
.LBB16_9:
	dmb	ish
.LBB16_10:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r7]
	sub	r0, r1, #1
	strex	r2, r0, [r7]
	cmp	r2, #0
	bne	.LBB16_10
@ %bb.11:
	dmb	ish
.LBB16_12:
	mov	r0, r5
	cmp	r1, #1
	bne	.LBB16_3
@ %bb.13:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
	mov	r0, r5
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.14:
.LCPI16_0:
.Ltmp1046:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC16_0+8)-.Ltmp1046)
.Lfunc_end16:
	.size	_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev, .Lfunc_end16-_ZNSt10filesystem7__cxx1118directory_iteratorD2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE @ -- Begin function _ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE,%function
	.code	32                              @ @_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE:
.Lfunc_begin15:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	add	r8, r4, #8
	mov	r5, r0
	cmp	r0, #16
	str	r8, [r4]
	mov	r7, r8
	blo	.LBB17_4
@ %bb.1:
	cmn	r5, #1
	ble	.LBB17_12
@ %bb.2:
	add	r0, r5, #1
	cmn	r0, #1
	ble	.LBB17_11
@ %bb.3:
	bl	_Znwj
	mov	r7, r0
	str	r5, [r4, #8]
	str	r0, [r4]
.LBB17_4:
	cmp	r5, #0
	beq	.LBB17_8
@ %bb.5:
	cmp	r5, #1
	bne	.LBB17_7
@ %bb.6:
	ldrb	r0, [r6]
	strb	r0, [r7]
	b	.LBB17_8
.LBB17_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
.LBB17_8:
	mov	r0, #0
	str	r5, [r4, #4]
	strb	r0, [r7, r5]
	add	r5, r4, #24
.Ltmp933:
	mov	r0, r5
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp934:
@ %bb.9:
.Ltmp936:
	mov	r0, r4
	bl	_ZNSt10filesystem7__cxx114path14_M_split_cmptsEv
.Ltmp937:
@ %bb.10:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.LBB17_11:
	bl	_ZSt17__throw_bad_allocv
.LBB17_12:
	ldr	r0, .LCPI17_0
.LPC17_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB17_13:
.Ltmp938:
	ldr	r1, [r5]
	cmp	r1, #0
	beq	.LBB17_15
@ %bb.14:
	mov	r0, r5
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB17_15:
	mov	r0, #0
	str	r0, [r5]
	b	.LBB17_17
.LBB17_16:
.Ltmp935:
.LBB17_17:
	ldr	r0, [r4]
	cmp	r0, r8
	beq	.LBB17_19
@ %bb.18:
	bl	_ZdlPv
.LBB17_19:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.20:
.LCPI17_0:
	.long	.L.str.52-(.LPC17_0+8)
.Lfunc_end17:
	.size	_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE, .Lfunc_end17-_ZNSt10filesystem7__cxx114pathC2IA9_cS1_EERKT_NS1_6formatE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table17:
.Lexception15:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end15-.Lcst_begin15
.Lcst_begin15:
	.uleb128 .Lfunc_begin15-.Lfunc_begin15  @ >> Call Site 1 <<
	.uleb128 .Ltmp933-.Lfunc_begin15        @   Call between .Lfunc_begin15 and .Ltmp933
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp933-.Lfunc_begin15        @ >> Call Site 2 <<
	.uleb128 .Ltmp934-.Ltmp933              @   Call between .Ltmp933 and .Ltmp934
	.uleb128 .Ltmp935-.Lfunc_begin15        @     jumps to .Ltmp935
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp936-.Lfunc_begin15        @ >> Call Site 3 <<
	.uleb128 .Ltmp937-.Ltmp936              @   Call between .Ltmp936 and .Ltmp937
	.uleb128 .Ltmp938-.Lfunc_begin15        @     jumps to .Ltmp938
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp937-.Lfunc_begin15        @ >> Call Site 4 <<
	.uleb128 .Lfunc_end17-.Ltmp937          @   Call between .Ltmp937 and .Lfunc_end17
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end15:
	.p2align	2
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZL3getRKNSt10filesystem7__cxx114pathE
	.type	_ZL3getRKNSt10filesystem7__cxx114pathE,%function
	.code	32                              @ @_ZL3getRKNSt10filesystem7__cxx114pathE
_ZL3getRKNSt10filesystem7__cxx114pathE:
.Lfunc_begin16:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#288
	sub	sp, sp, #288
	ldr	r1, [r1]
	add	r4, sp, #8
	mov	r5, r0
	mov	r2, #8
	mov	r0, r4
	bl	_ZNSt14basic_ifstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode
	ldr	r0, [sp, #8]
	mov	r1, #0
	add	r2, r5, #8
	ldr	r0, [r0, #-12]
	str	r2, [r5]
	add	r0, r4, r0
	str	r1, [r5, #4]
	ldr	r1, [r0, #120]
.Ltmp939:
	mvn	r0, #0
	mvn	r2, #0
	str	r0, [sp]
	mov	r0, r5
	mov	r3, #0
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag
.Ltmp940:
@ %bb.1:
	ldr	r1, .LCPI18_0
	mov	r0, r4
.LPC18_0:
	ldr	r1, [pc, r1]
	bl	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED2Ev
	add	r0, r4, #144
	bl	_ZNSt8ios_baseD2Ev
	add	sp, sp, #288
	pop	{r4, r5, r11, pc}
.LBB18_2:
.Ltmp941:
	ldr	r1, .LCPI18_1
	mov	r0, r4
.LPC18_1:
	ldr	r1, [pc, r1]
	bl	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED2Ev
	add	r0, r4, #144
	bl	_ZNSt8ios_baseD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.3:
.LCPI18_0:
.Ltmp1047:
	.long	_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE(GOT_PREL)-((.LPC18_0+8)-.Ltmp1047)
.LCPI18_1:
.Ltmp1048:
	.long	_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE(GOT_PREL)-((.LPC18_1+8)-.Ltmp1048)
.Lfunc_end18:
	.size	_ZL3getRKNSt10filesystem7__cxx114pathE, .Lfunc_end18-_ZL3getRKNSt10filesystem7__cxx114pathE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table18:
.Lexception16:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end16-.Lcst_begin16
.Lcst_begin16:
	.uleb128 .Lfunc_begin16-.Lfunc_begin16  @ >> Call Site 1 <<
	.uleb128 .Ltmp939-.Lfunc_begin16        @   Call between .Lfunc_begin16 and .Ltmp939
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp939-.Lfunc_begin16        @ >> Call Site 2 <<
	.uleb128 .Ltmp940-.Ltmp939              @   Call between .Ltmp939 and .Ltmp940
	.uleb128 .Ltmp941-.Lfunc_begin16        @     jumps to .Ltmp941
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp940-.Lfunc_begin16        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end18-.Ltmp940          @   Call between .Ltmp940 and .Lfunc_end18
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end16:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNKSt10filesystem7__cxx114path8filenameEv,"axG",%progbits,_ZNKSt10filesystem7__cxx114path8filenameEv,comdat
	.weak	_ZNKSt10filesystem7__cxx114path8filenameEv @ -- Begin function _ZNKSt10filesystem7__cxx114path8filenameEv
	.p2align	2
	.type	_ZNKSt10filesystem7__cxx114path8filenameEv,%function
	.code	32                              @ @_ZNKSt10filesystem7__cxx114path8filenameEv
_ZNKSt10filesystem7__cxx114path8filenameEv:
.Lfunc_begin17:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	ldr	r3, [r1, #4]
	cmp	r3, #0
	beq	.LBB19_6
@ %bb.1:
	mov	lr, r1
	ldr	r12, [lr, #24]!
	and	r2, r12, #3
	cmp	r2, #3
	beq	.LBB19_10
@ %bb.2:
	cmp	r2, #0
	bne	.LBB19_11
@ %bb.3:
	ldr	r2, [r1]
	add	r2, r2, r3
	ldrb	r2, [r2, #-1]
	cmp	r2, #47
	bne	.LBB19_7
@ %bb.4:
	mov	r1, #0
	mov	r2, r0
	strb	r1, [r2, #8]!
	str	r2, [r0]
	str	r1, [r0, #4]
.Ltmp942:
	add	r0, r0, #24
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp943:
.LBB19_5:
	pop	{r4, r5, r11, pc}
.LBB19_6:
	mov	r1, #0
	mov	r2, r0
	strb	r1, [r2, #8]!
	str	r2, [r0]
	str	r1, [r0, #4]
.Ltmp948:
	add	r0, r0, #24
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp949:
	b	.LBB19_5
.LBB19_7:
	tst	r12, #3
	bne	.LBB19_9
@ %bb.8:
	mov	r4, r0
	mov	r0, lr
	mov	r5, r1
	bl	_ZNKSt10filesystem7__cxx114path5_List3endEv
	ldr	r3, [r5, #24]
	mov	r1, r5
	mov	r2, r0
	mov	r0, r4
	ands	r3, r3, #3
	mov	r3, #0
	mvneq	r3, #0
	addeq	r1, r2, r3, lsl #5
.LBB19_9:
	ldr	r2, [r1, #24]
	and	r2, r2, #3
	cmp	r2, #3
	bne	.LBB19_11
.LBB19_10:
	bl	_ZNSt10filesystem7__cxx114pathC2ERKS1_
	pop	{r4, r5, r11, pc}
.LBB19_11:
	mov	r1, #0
	mov	r2, r0
	strb	r1, [r2, #8]!
	str	r2, [r0]
	str	r1, [r0, #4]
.Ltmp945:
	add	r0, r0, #24
	bl	_ZNSt10filesystem7__cxx114path5_ListC1Ev
.Ltmp946:
	b	.LBB19_5
.LBB19_12:
.Ltmp944:
	bl	__clang_call_terminate
.LBB19_13:
.Ltmp947:
	bl	__clang_call_terminate
.LBB19_14:
.Ltmp950:
	bl	__clang_call_terminate
.Lfunc_end19:
	.size	_ZNKSt10filesystem7__cxx114path8filenameEv, .Lfunc_end19-_ZNKSt10filesystem7__cxx114path8filenameEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table19:
.Lexception17:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end17-.Lcst_begin17
.Lcst_begin17:
	.uleb128 .Ltmp942-.Lfunc_begin17        @ >> Call Site 1 <<
	.uleb128 .Ltmp943-.Ltmp942              @   Call between .Ltmp942 and .Ltmp943
	.uleb128 .Ltmp944-.Lfunc_begin17        @     jumps to .Ltmp944
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp948-.Lfunc_begin17        @ >> Call Site 2 <<
	.uleb128 .Ltmp949-.Ltmp948              @   Call between .Ltmp948 and .Ltmp949
	.uleb128 .Ltmp950-.Lfunc_begin17        @     jumps to .Ltmp950
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp949-.Lfunc_begin17        @ >> Call Site 3 <<
	.uleb128 .Ltmp945-.Ltmp949              @   Call between .Ltmp949 and .Ltmp945
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp945-.Lfunc_begin17        @ >> Call Site 4 <<
	.uleb128 .Ltmp946-.Ltmp945              @   Call between .Ltmp945 and .Ltmp946
	.uleb128 .Ltmp947-.Lfunc_begin17        @     jumps to .Ltmp947
	.byte	1                               @   On action: 1
.Lcst_end17:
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
	.section	.text._ZNSt10filesystem7__cxx1115directory_entryD2Ev,"axG",%progbits,_ZNSt10filesystem7__cxx1115directory_entryD2Ev,comdat
	.weak	_ZNSt10filesystem7__cxx1115directory_entryD2Ev @ -- Begin function _ZNSt10filesystem7__cxx1115directory_entryD2Ev
	.p2align	2
	.type	_ZNSt10filesystem7__cxx1115directory_entryD2Ev,%function
	.code	32                              @ @_ZNSt10filesystem7__cxx1115directory_entryD2Ev
_ZNSt10filesystem7__cxx1115directory_entryD2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r1, [r0, #24]!
	cmp	r1, #0
	beq	.LBB20_2
@ %bb.1:
	bl	_ZNKSt10filesystem7__cxx114path5_List13_Impl_deleterclEPNS2_5_ImplE
.LBB20_2:
	mov	r0, #0
	add	r1, r4, #8
	str	r0, [r4, #24]
	ldr	r0, [r4]
	cmp	r0, r1
	beq	.LBB20_4
@ %bb.3:
	bl	_ZdlPv
.LBB20_4:
	mov	r0, r4
	pop	{r4, pc}
.Lfunc_end20:
	.size	_ZNSt10filesystem7__cxx1115directory_entryD2Ev, .Lfunc_end20-_ZNSt10filesystem7__cxx1115directory_entryD2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,"axG",%progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,comdat
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev @ -- Begin function _ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.p2align	2
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,%function
	.code	32                              @ @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, r6, r7, lr}
	push	{r4, r6, r7, lr}
	ldrd	r6, r7, [r0]
	mov	r4, r0
	cmp	r6, r7
	bne	.LBB21_5
@ %bb.1:
	cmp	r6, #0
	beq	.LBB21_3
.LBB21_2:
	mov	r0, r6
	bl	_ZdlPv
.LBB21_3:
	mov	r0, r4
	pop	{r4, r6, r7, pc}
.LBB21_4:                               @   in Loop: Header=BB21_5 Depth=1
	add	r6, r6, #16
	cmp	r6, r7
	beq	.LBB21_7
.LBB21_5:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r6], #8
	cmp	r0, r6
	beq	.LBB21_4
@ %bb.6:                                @   in Loop: Header=BB21_5 Depth=1
	bl	_ZdlPv
	b	.LBB21_4
.LBB21_7:
	ldr	r6, [r4]
	cmp	r6, #0
	bne	.LBB21_2
	b	.LBB21_3
.Lfunc_end21:
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev, .Lfunc_end21-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10filesystem7__cxx114pathC2ERKS1_,"axG",%progbits,_ZNSt10filesystem7__cxx114pathC2ERKS1_,comdat
	.weak	_ZNSt10filesystem7__cxx114pathC2ERKS1_ @ -- Begin function _ZNSt10filesystem7__cxx114pathC2ERKS1_
	.p2align	2
	.type	_ZNSt10filesystem7__cxx114pathC2ERKS1_,%function
	.code	32                              @ @_ZNSt10filesystem7__cxx114pathC2ERKS1_
_ZNSt10filesystem7__cxx114pathC2ERKS1_:
.Lfunc_begin18:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	add	r7, r0, #8
	str	r7, [r0]
	ldrd	r8, r9, [r1]
	mov	r5, r1
	mov	r4, r0
	cmp	r9, #16
	mov	r6, r7
	blo	.LBB22_4
@ %bb.1:
	cmn	r9, #1
	ble	.LBB22_11
@ %bb.2:
	add	r0, r9, #1
	cmn	r0, #1
	ble	.LBB22_10
@ %bb.3:
	bl	_Znwj
	mov	r6, r0
	str	r9, [r4, #8]
	str	r0, [r4]
.LBB22_4:
	cmp	r9, #0
	beq	.LBB22_8
@ %bb.5:
	cmp	r9, #1
	bne	.LBB22_7
@ %bb.6:
	ldrb	r0, [r8]
	strb	r0, [r6]
	b	.LBB22_8
.LBB22_7:
	mov	r0, r6
	mov	r1, r8
	mov	r2, r9
	bl	memcpy
.LBB22_8:
	mov	r0, #0
	str	r9, [r4, #4]
	strb	r0, [r6, r9]
.Ltmp951:
	add	r0, r4, #24
	add	r1, r5, #24
	bl	_ZNSt10filesystem7__cxx114path5_ListC1ERKS2_
.Ltmp952:
@ %bb.9:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB22_10:
	bl	_ZSt17__throw_bad_allocv
.LBB22_11:
	ldr	r0, .LCPI22_0
.LPC22_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB22_12:
.Ltmp953:
	ldr	r0, [r4]
	cmp	r0, r7
	beq	.LBB22_14
@ %bb.13:
	bl	_ZdlPv
.LBB22_14:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.15:
.LCPI22_0:
	.long	.L.str.52-(.LPC22_0+8)
.Lfunc_end22:
	.size	_ZNSt10filesystem7__cxx114pathC2ERKS1_, .Lfunc_end22-_ZNSt10filesystem7__cxx114pathC2ERKS1_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table22:
.Lexception18:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end18-.Lcst_begin18
.Lcst_begin18:
	.uleb128 .Lfunc_begin18-.Lfunc_begin18  @ >> Call Site 1 <<
	.uleb128 .Ltmp951-.Lfunc_begin18        @   Call between .Lfunc_begin18 and .Ltmp951
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp951-.Lfunc_begin18        @ >> Call Site 2 <<
	.uleb128 .Ltmp952-.Ltmp951              @   Call between .Ltmp951 and .Ltmp952
	.uleb128 .Ltmp953-.Lfunc_begin18        @     jumps to .Ltmp953
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp952-.Lfunc_begin18        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end22-.Ltmp952          @   Call between .Ltmp952 and .Lfunc_end22
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end18:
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
.Lfunc_end23:
	.size	__clang_call_terminate, .Lfunc_end23-__clang_call_terminate
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_,"axG",%progbits,_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_,comdat
	.weak	_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_ @ -- Begin function _ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_
	.p2align	2
	.type	_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_,%function
	.code	32                              @ @_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_
_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	mov	r9, r1
	mov	r7, r1
	ldr	r3, [r1]
	mov	r5, r1
	ldr	r1, [r9, #4]!
	mov	r8, r0
	ldr	r11, [r2, #4]
	ldr	r0, [r5, #8]!
	ldr	r12, [r2]
	cmp	r3, r5
	add	r10, r11, r1
	movweq	r0, #15
	cmp	r10, r0
	bls	.LBB24_2
@ %bb.1:
	mov	r6, r2
	ldr	r4, [r6, #8]!
	cmp	r12, r6
	movweq	r4, #15
	cmp	r10, r4
	bls	.LBB24_8
.LBB24_2:
	mvn	r2, #-2147483648
	eor	r2, r1, r2
	cmp	r2, r11
	blo	.LBB24_18
@ %bb.3:
	cmp	r10, r0
	bls	.LBB24_5
@ %bb.4:
	mov	r0, r7
	mov	r2, #0
	mov	r3, r12
	str	r11, [sp]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	b	.LBB24_11
.LBB24_5:
	cmp	r11, #0
	beq	.LBB24_11
@ %bb.6:
	add	r0, r3, r1
	cmp	r11, #1
	bne	.LBB24_10
@ %bb.7:
	ldrb	r1, [r12]
	strb	r1, [r0]
	b	.LBB24_11
.LBB24_8:
	str	r1, [sp]
	mov	r0, r2
	mov	r1, #0
	mov	r2, #0
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
	mov	r9, r0
	add	r0, r8, #8
	str	r0, [r8]
	mov	r5, r9
	ldr	r1, [r5], #8
	cmp	r1, r5
	beq	.LBB24_15
@ %bb.9:
	str	r1, [r8]
	ldr	r0, [r5]
	str	r0, [r8, #8]
	b	.LBB24_16
.LBB24_10:
	mov	r1, r12
	mov	r2, r11
	bl	memcpy
.LBB24_11:
	ldr	r0, [r7]
	mov	r1, #0
	str	r10, [r7, #4]
	strb	r1, [r0, r10]
	add	r0, r8, #8
	ldr	r1, [r7]
	str	r0, [r8]
	cmp	r1, r5
	beq	.LBB24_13
@ %bb.12:
	ldr	r4, [r9]
	ldr	r0, [r5]
	str	r1, [r8]
	str	r0, [r8, #8]
	b	.LBB24_14
.LBB24_13:
	ldr	r4, [r9]
	mov	r1, r5
	add	r2, r4, #1
	bl	memcpy
.LBB24_14:
	str	r5, [r7]
	str	r4, [r8, #4]
	b	.LBB24_17
.LBB24_15:
	ldr	r2, [r9, #4]
	add	r2, r2, #1
	bl	memcpy
.LBB24_16:
	str	r5, [r9]
	ldr	r0, [r9, #4]!
	str	r0, [r8, #4]
.LBB24_17:
	mov	r0, #0
	strb	r0, [r5]
	str	r0, [r9]
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB24_18:
	ldr	r0, .LCPI24_0
.LPC24_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.19:
.LCPI24_0:
	.long	.L.str.60-(.LPC24_0+8)
.Lfunc_end24:
	.size	_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_, .Lfunc_end24-_ZStplIcSt11char_traitsIcESaIcEENSt7__cxx1112basic_stringIT_T0_T1_EEOS8_S9_
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx119to_stringEi,"axG",%progbits,_ZNSt7__cxx119to_stringEi,comdat
	.weak	_ZNSt7__cxx119to_stringEi       @ -- Begin function _ZNSt7__cxx119to_stringEi
	.p2align	2
	.type	_ZNSt7__cxx119to_stringEi,%function
	.code	32                              @ @_ZNSt7__cxx119to_stringEi
_ZNSt7__cxx119to_stringEi:
.Lfunc_begin19:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	cmp	r1, #0
	mov	r5, r1
	mov	r8, r1
	rsbmi	r5, r8, #0
	mov	r9, r0
	mov	r4, #1
	cmp	r5, #10
	blo	.LBB25_9
@ %bb.1:
	movw	r1, #5977
	movw	r2, #34463
	mov	r4, #4
	movw	r0, #10000
	movt	r1, #53687
	movt	r2, #1
	mov	r3, r5
.LBB25_2:                               @ =>This Inner Loop Header: Depth=1
	cmp	r3, #99
	bls	.LBB25_7
@ %bb.3:                                @   in Loop: Header=BB25_2 Depth=1
	lsr	r7, r3, #3
	cmp	r7, #124
	bls	.LBB25_8
@ %bb.4:                                @   in Loop: Header=BB25_2 Depth=1
	cmp	r3, r0
	blo	.LBB25_9
@ %bb.5:                                @   in Loop: Header=BB25_2 Depth=1
	umull	r7, r6, r3, r1
	add	r4, r4, #4
	cmp	r3, r2
	lsr	r7, r6, #13
	mov	r3, r7
	bhi	.LBB25_2
@ %bb.6:
	sub	r4, r4, #3
	b	.LBB25_9
.LBB25_7:
	sub	r4, r4, #2
	b	.LBB25_9
.LBB25_8:
	sub	r4, r4, #1
.LBB25_9:
	add	r7, r9, #8
	add	r6, r4, r8, lsr #31
	cmp	r6, #16
	str	r7, [r9]
	blo	.LBB25_14
@ %bb.10:
	cmn	r6, #1
	ble	.LBB25_25
@ %bb.11:
	add	r0, r6, #1
	cmn	r0, #1
	ble	.LBB25_23
@ %bb.12:
.Ltmp954:
	bl	_Znwj
.Ltmp955:
@ %bb.13:
	mov	r7, r0
	str	r6, [r9, #8]
	str	r0, [r9]
	b	.LBB25_17
.LBB25_14:
	cmp	r6, #0
	beq	.LBB25_18
@ %bb.15:
	cmp	r6, #1
	bne	.LBB25_17
@ %bb.16:
	mov	r0, #45
	strb	r0, [r7]
	b	.LBB25_18
.LBB25_17:
	mov	r0, r7
	mov	r1, #45
	mov	r2, r6
	bl	memset
.LBB25_18:
	mov	r0, #0
	str	r6, [r9, #4]
	strb	r0, [r7, r6]
	lsr	r12, r8, #31
	cmp	r5, #100
	ldr	lr, [r9]
	ldr	r0, .LCPI25_1
.LPC25_1:
	add	r0, pc, r0
	blo	.LBB25_21
@ %bb.19:
	add	r1, r4, r12
	movw	r6, #34079
	add	r1, r1, lr
	movt	r6, #20971
	sub	r7, r1, #1
	mov	r4, #100
	movw	r1, #9999
.LBB25_20:                              @ =>This Inner Loop Header: Depth=1
	umull	r3, r2, r5, r6
	cmp	r5, r1
	lsr	r3, r2, #5
	mls	r2, r3, r4, r5
	mov	r5, r3
	add	r2, r0, r2, lsl #1
	ldrh	r2, [r2]
	strh	r2, [r7, #-1]
	sub	r7, r7, #2
	bhi	.LBB25_20
	b	.LBB25_22
.LBB25_21:
	mov	r3, r5
.LBB25_22:
	cmp	r3, #10
	add	r1, lr, r12
	orrlo	r2, r3, #48
	ldrbhs	r2, [r0, r3, lsl #1]!
	ldrbhs	r0, [r0, #1]
	strbhs	r0, [r1, #1]
	strb	r2, [r1]
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB25_23:
.Ltmp956:
	bl	_ZSt17__throw_bad_allocv
.Ltmp957:
@ %bb.24:
.LBB25_25:
.Ltmp958:
	ldr	r0, .LCPI25_0
.LPC25_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp959:
@ %bb.26:
.LBB25_27:
.Ltmp960:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.28:
.LCPI25_0:
	.long	.L.str.52-(.LPC25_0+8)
.LCPI25_1:
	.long	.L__const._ZNSt8__detail18__to_chars_10_implIyEEvPcjT_.__digits-(.LPC25_1+8)
.Lfunc_end25:
	.size	_ZNSt7__cxx119to_stringEi, .Lfunc_end25-_ZNSt7__cxx119to_stringEi
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table25:
.Lexception19:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end19-.Lcst_begin19
.Lcst_begin19:
	.uleb128 .Ltmp954-.Lfunc_begin19        @ >> Call Site 1 <<
	.uleb128 .Ltmp955-.Ltmp954              @   Call between .Ltmp954 and .Ltmp955
	.uleb128 .Ltmp960-.Lfunc_begin19        @     jumps to .Ltmp960
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp955-.Lfunc_begin19        @ >> Call Site 2 <<
	.uleb128 .Ltmp956-.Ltmp955              @   Call between .Ltmp955 and .Ltmp956
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp956-.Lfunc_begin19        @ >> Call Site 3 <<
	.uleb128 .Ltmp959-.Ltmp956              @   Call between .Ltmp956 and .Ltmp959
	.uleb128 .Ltmp960-.Lfunc_begin19        @     jumps to .Ltmp960
	.byte	1                               @   On action: 1
.Lcst_end19:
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
	.section	.text._ZNSt7__cxx119to_stringEy,"axG",%progbits,_ZNSt7__cxx119to_stringEy,comdat
	.weak	_ZNSt7__cxx119to_stringEy       @ -- Begin function _ZNSt7__cxx119to_stringEy
	.p2align	2
	.type	_ZNSt7__cxx119to_stringEy,%function
	.code	32                              @ @_ZNSt7__cxx119to_stringEy
_ZNSt7__cxx119to_stringEy:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	mov	r8, r0
	subs	r0, r2, #10
	mov	r7, r3
	mov	r5, r2
	sbcs	r0, r3, #0
	bhs	.LBB26_3
@ %bb.1:
	add	r6, r8, #8
	str	r6, [r8]
.LBB26_2:
	mov	r0, #0
	mov	r9, #1
	strb	r0, [r6]
	b	.LBB26_18
.LBB26_3:
	mov	r9, #4
	mov	r10, #0
	movw	r11, #10000
	mov	r6, r5
	mov	r4, r7
.LBB26_4:                               @ =>This Inner Loop Header: Depth=1
	rsbs	r0, r6, #99
	rscs	r0, r4, #0
	bhs	.LBB26_9
@ %bb.5:                                @   in Loop: Header=BB26_4 Depth=1
	lsr	r0, r6, #3
	orr	r0, r0, r4, lsl #29
	rsbs	r0, r0, #124
	sbcs	r0, r10, r4, lsr #3
	bhs	.LBB26_10
@ %bb.6:                                @   in Loop: Header=BB26_4 Depth=1
	subs	r0, r6, r11
	sbcs	r0, r4, #0
	blo	.LBB26_11
@ %bb.7:                                @   in Loop: Header=BB26_4 Depth=1
	mov	r0, r6
	mov	r1, r4
	movw	r2, #10000
	mov	r3, #0
	bl	__aeabi_uldivmod
	movw	r2, #34463
	add	r9, r9, #4
	movt	r2, #1
	subs	r2, r2, r6
	mov	r6, r0
	rscs	r2, r4, #0
	mov	r4, r1
	blo	.LBB26_4
@ %bb.8:
	sub	r9, r9, #3
	b	.LBB26_11
.LBB26_9:
	sub	r9, r9, #2
	b	.LBB26_11
.LBB26_10:
	sub	r9, r9, #1
.LBB26_11:
	add	r6, r8, #8
	cmp	r9, #16
	str	r6, [r8]
	blo	.LBB26_15
@ %bb.12:
	cmn	r9, #1
	ble	.LBB26_27
@ %bb.13:
	add	r0, r9, #1
	cmn	r0, #1
	ble	.LBB26_26
@ %bb.14:
	bl	_Znwj
	mov	r6, r0
	str	r9, [r8, #8]
	str	r0, [r8]
	b	.LBB26_17
.LBB26_15:
	cmp	r9, #0
	beq	.LBB26_18
@ %bb.16:
	cmp	r9, #1
	beq	.LBB26_2
.LBB26_17:
	mov	r0, r6
	mov	r1, #0
	mov	r2, r9
	bl	memset
.LBB26_18:
	mov	r0, #0
	str	r9, [r8, #4]
	strb	r0, [r6, r9]
	subs	r0, r5, #100
	sbcs	r0, r7, #0
	ldr	r9, [r8]
	ldr	r6, .LCPI26_0
.LPC26_0:
	add	r6, pc, r6
	blo	.LBB26_21
@ %bb.19:
	ldr	r0, [r8, #4]
	mov	r8, #100
	movw	r10, #9999
	add	r0, r0, r9
	sub	r4, r0, #1
.LBB26_20:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r7
	mov	r2, #100
	mov	r3, #0
	bl	__aeabi_uldivmod
	mls	r2, r0, r8, r5
	add	r2, r6, r2, lsl #1
	ldrh	r2, [r2]
	strh	r2, [r4, #-1]
	subs	r2, r10, r5
	sub	r4, r4, #2
	rscs	r2, r7, #0
	mov	r5, r0
	mov	r7, r1
	blo	.LBB26_20
	b	.LBB26_22
.LBB26_21:
	mov	r0, r5
	mov	r1, r7
.LBB26_22:
	subs	r2, r0, #10
	sbcs	r1, r1, #0
	blo	.LBB26_24
@ %bb.23:
	ldrb	r0, [r6, r0, lsl #1]!
	ldrb	r1, [r6, #1]
	strb	r1, [r9, #1]
	b	.LBB26_25
.LBB26_24:
	orr	r0, r0, #48
.LBB26_25:
	strb	r0, [r9]
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB26_26:
	bl	_ZSt17__throw_bad_allocv
.LBB26_27:
	ldr	r0, .LCPI26_1
.LPC26_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.28:
.LCPI26_0:
	.long	.L__const._ZNSt8__detail18__to_chars_10_implIyEEvPcjT_.__digits-(.LPC26_0+8)
.LCPI26_1:
	.long	.L.str.52-(.LPC26_1+8)
.Lfunc_end26:
	.size	_ZNSt7__cxx119to_stringEy, .Lfunc_end26-_ZNSt7__cxx119to_stringEy
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_,"axG",%progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_,comdat
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_ @ -- Begin function _ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_
	.p2align	2
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_,%function
	.code	32                              @ @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	ldrd	r6, r7, [r0, #4]
	mov	r2, r1
	mov	r4, r0
	cmp	r6, r7
	beq	.LBB27_8
@ %bb.1:
	add	r5, r6, #8
	str	r5, [r6]
	ldr	r7, [r2, #4]
	ldr	r8, [r2]
	cmp	r7, #16
	blo	.LBB27_5
@ %bb.2:
	cmn	r7, #1
	ble	.LBB27_12
@ %bb.3:
	add	r0, r7, #1
	cmn	r0, #1
	ble	.LBB27_11
@ %bb.4:
	bl	_Znwj
	mov	r5, r0
	str	r7, [r6, #8]
	str	r0, [r6]
.LBB27_5:
	cmp	r7, #0
	beq	.LBB27_10
@ %bb.6:
	cmp	r7, #1
	bne	.LBB27_9
@ %bb.7:
	ldrb	r0, [r8]
	strb	r0, [r5]
	b	.LBB27_10
.LBB27_8:
	mov	r0, r4
	mov	r1, r6
	pop	{r4, r5, r6, r7, r8, lr}
	b	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.LBB27_9:
	mov	r0, r5
	mov	r1, r8
	mov	r2, r7
	bl	memcpy
.LBB27_10:
	mov	r0, #0
	str	r7, [r6, #4]
	strb	r0, [r5, r7]
	ldr	r0, [r4, #4]
	add	r0, r0, #24
	str	r0, [r4, #4]
	pop	{r4, r5, r6, r7, r8, pc}
.LBB27_11:
	bl	_ZSt17__throw_bad_allocv
.LBB27_12:
	ldr	r0, .LCPI27_0
.LPC27_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.13:
.LCPI27_0:
	.long	.L.str.52-(.LPC27_0+8)
.Lfunc_end27:
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_, .Lfunc_end27-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE9push_backERKS5_
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj,"axG",%progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj @ -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj,%function
	.code	32                              @ @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r6, r0
	ldr	r0, [r0, #4]
	ldr	r8, [sp, #40]
	sub	r7, r2, r0
	sub	r7, r7, #-2147483647
	cmp	r7, r8
	blo	.LBB28_16
@ %bb.1:
	sub	r7, r8, r2
	ldr	r5, [r6]
	mov	r4, r6
	add	r10, r7, r0
	ldr	r7, [r4, #8]!
	cmp	r5, r4
	movweq	r7, #15
	cmp	r10, r7
	bls	.LBB28_3
@ %bb.2:
	mov	r0, r6
	str	r8, [sp]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	b	.LBB28_11
.LBB28_3:
	add	r4, r5, r1
	add	r1, r2, r1
	sub	r9, r0, r1
	cmp	r5, r3
	bhi	.LBB28_5
@ %bb.4:
	add	r7, r5, r0
	cmp	r7, r3
	bhs	.LBB28_15
.LBB28_5:
	cmp	r8, r2
	beq	.LBB28_7
@ %bb.6:
	cmp	r0, r1
	cmpne	r9, #0
	bne	.LBB28_12
.LBB28_7:
	cmp	r8, #0
	beq	.LBB28_11
@ %bb.8:
	cmp	r8, #1
	bne	.LBB28_10
@ %bb.9:
	ldrb	r0, [r3]
	strb	r0, [r4]
	b	.LBB28_11
.LBB28_10:
	mov	r0, r4
	mov	r1, r3
	mov	r2, r8
	bl	memcpy
.LBB28_11:
	ldr	r0, [r6]
	mov	r1, #0
	str	r10, [r6, #4]
	strb	r1, [r0, r10]
	mov	r0, r6
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.LBB28_12:
	add	r1, r4, r2
	add	r0, r4, r8
	cmp	r9, #1
	bne	.LBB28_14
@ %bb.13:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB28_7
.LBB28_14:
	mov	r2, r9
	mov	r5, r3
	bl	memmove
	mov	r3, r5
	b	.LBB28_7
.LBB28_15:
	mov	r0, r6
	mov	r1, r4
	strd	r8, r9, [sp]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE15_M_replace_coldEPcjPKcjj
	b	.LBB28_11
.LBB28_16:
	ldr	r0, .LCPI28_0
.LPC28_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.17:
.LCPI28_0:
	.long	.L.str.58-(.LPC28_0+8)
.Lfunc_end28:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj, .Lfunc_end28-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj,"axG",%progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj @ -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj,%function
	.code	32                              @ @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#12
	sub	sp, sp, #12
	mov	r5, r1
	ldr	r1, [sp, #48]
	str	r3, [sp, #8]                    @ 4-byte Spill
	mov	r4, r0
	ldr	r10, [r0]
	mov	r6, r0
	ldr	r3, [r0, #4]
	sub	r1, r1, r2
	ldr	r0, [r4, #8]!
	cmp	r10, r4
	add	r1, r1, r3
	movweq	r0, #15
	cmn	r1, #1
	ble	.LBB29_21
@ %bb.1:
	mov	r11, r2
	cmp	r1, r0
	bls	.LBB29_3
@ %bb.2:
	lsl	r2, r0, #1
	mvn	r8, #-2147483648
	cmn	r2, #-2147483647
	lsllo	r8, r0, #1
	cmp	r1, r0, lsl #1
	movhs	r8, r1
	b	.LBB29_4
.LBB29_3:
	mov	r8, r1
.LBB29_4:
	add	r0, r8, #1
	cmn	r0, #1
	ble	.LBB29_20
@ %bb.5:
	str	r3, [sp, #4]                    @ 4-byte Spill
	bl	_Znwj
	ldr	r3, [sp, #48]
	mov	r7, r0
	cmp	r5, #0
	beq	.LBB29_9
@ %bb.6:
	cmp	r5, #1
	bne	.LBB29_8
@ %bb.7:
	ldrb	r0, [r10]
	strb	r0, [r7]
	b	.LBB29_9
.LBB29_8:
	mov	r0, r7
	mov	r1, r10
	mov	r2, r5
	bl	memcpy
	ldr	r3, [sp, #48]
.LBB29_9:
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	add	r9, r11, r5
	cmp	r0, #0
	cmpne	r3, #0
	bne	.LBB29_14
.LBB29_10:
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	subs	r2, r0, r9
	cmpne	r2, #0
	bne	.LBB29_16
.LBB29_11:
	cmp	r10, r4
	beq	.LBB29_13
@ %bb.12:
	mov	r0, r10
	bl	_ZdlPv
.LBB29_13:
	str	r8, [r6, #8]
	str	r7, [r6]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB29_14:
	add	r0, r7, r5
	cmp	r3, #1
	bne	.LBB29_18
@ %bb.15:
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB29_10
.LBB29_16:
	add	r0, r10, r5
	cmp	r2, #1
	add	r1, r0, r11
	add	r0, r7, r5
	add	r0, r0, r3
	bne	.LBB29_19
@ %bb.17:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB29_11
.LBB29_18:
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	mov	r2, r3
	bl	memcpy
	ldr	r3, [sp, #48]
	b	.LBB29_10
.LBB29_19:
	bl	memcpy
	b	.LBB29_11
.LBB29_20:
	bl	_ZSt17__throw_bad_allocv
.LBB29_21:
	ldr	r0, .LCPI29_0
.LPC29_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.22:
.LCPI29_0:
	.long	.L.str.52-(.LPC29_0+8)
.Lfunc_end29:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj, .Lfunc_end29-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,"axG",%progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,comdat
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_ @ -- Begin function _ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.p2align	2
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,%function
	.code	32                              @ @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_:
.Lfunc_begin20:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#20
	sub	sp, sp, #20
	mov	r10, r1
	ldr	r1, [r0, #4]
	ldr	r8, [r0]
	str	r1, [sp, #16]                   @ 4-byte Spill
	sub	r1, r1, r8
	cmn	r1, #-2147483640
	beq	.LBB30_33
@ %bb.1:
	mov	r7, r2
	asr	r2, r1, #3
	movw	r1, #43691
	movw	r5, #21845
	movt	r1, #43690
	movt	r5, #1365
	mul	r3, r2, r1
	str	r0, [sp, #12]                   @ 4-byte Spill
	cmp	r3, #1
	mov	r2, r3
	movls	r2, #1
	add	r6, r2, r3
	cmp	r6, r5
	mov	r3, r5
	movlo	r3, r6
	cmp	r6, r2
	sub	r2, r10, r8
	movlo	r3, r5
	cmp	r3, #0
	str	r3, [sp, #8]                    @ 4-byte Spill
	asr	r2, r2, #3
	mul	r4, r2, r1
	beq	.LBB30_3
@ %bb.2:
	add	r0, r3, r3, lsl #1
	lsl	r0, r0, #3
	bl	_Znwj
	mov	r6, r0
	b	.LBB30_4
.LBB30_3:
	mov	r6, #0
.LBB30_4:
	add	r0, r4, r4, lsl #1
	ldr	r11, [r7]
	ldr	r7, [r7, #4]
	add	r4, r6, r0, lsl #3
	add	r5, r4, #8
	cmp	r7, #16
	str	r5, [r6, r0, lsl #3]
	blo	.LBB30_9
@ %bb.5:
	cmn	r7, #1
	ble	.LBB30_34
@ %bb.6:
	add	r0, r7, #1
	cmn	r0, #1
	ble	.LBB30_31
@ %bb.7:
.Ltmp961:
	bl	_Znwj
.Ltmp962:
@ %bb.8:
	mov	r9, r0
	str	r7, [r5]
	str	r0, [r4]
	cmp	r7, #0
	bne	.LBB30_10
	b	.LBB30_13
.LBB30_9:
	mov	r9, r5
	cmp	r7, #0
	beq	.LBB30_13
.LBB30_10:
	cmp	r7, #1
	bne	.LBB30_12
@ %bb.11:
	ldrb	r0, [r11]
	strb	r0, [r9]
	b	.LBB30_13
.LBB30_12:
	mov	r0, r9
	mov	r1, r11
	mov	r2, r7
	bl	memcpy
.LBB30_13:
	mov	r11, #0
	str	r7, [r4, #4]
	strb	r11, [r9, r7]
	cmp	r8, r10
	mov	r9, r6
	beq	.LBB30_20
@ %bb.14:
	mov	r7, #0
	b	.LBB30_17
.LBB30_15:                              @   in Loop: Header=BB30_17 Depth=1
	ldr	r6, [r2, #4]
	ldr	r0, [r4]
	str	r1, [r5]
	str	r0, [r5, #8]
.LBB30_16:                              @   in Loop: Header=BB30_17 Depth=1
	mov	r0, r8
	strb	r11, [r4]
	str	r4, [r0, r7]!
	add	r7, r7, #24
	str	r6, [r5, #4]
	mov	r6, r9
	str	r11, [r0, #4]
	add	r0, r8, r7
	cmp	r0, r10
	beq	.LBB30_19
.LBB30_17:                              @ =>This Inner Loop Header: Depth=1
	mov	r2, r8
	add	r5, r6, r7
	ldr	r1, [r2, r7]!
	add	r0, r5, #8
	add	r4, r2, #8
	add	r2, r8, r7
	mov	r9, r6
	cmp	r4, r1
	str	r0, [r6, r7]
	bne	.LBB30_15
@ %bb.18:                               @   in Loop: Header=BB30_17 Depth=1
	ldr	r6, [r2, #4]
	add	r2, r6, #1
	bl	memcpy
	b	.LBB30_16
.LBB30_19:
	add	r9, r6, r7
.LBB30_20:
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	cmp	r0, r10
	beq	.LBB30_27
@ %bb.21:
	mov	r5, #0
	mov	r4, #0
	str	r6, [sp, #4]                    @ 4-byte Spill
	b	.LBB30_24
.LBB30_22:                              @   in Loop: Header=BB30_24 Depth=1
	ldr	r6, [r2, #4]
	ldr	r0, [r11]
	str	r1, [r7, #24]
	str	r0, [r7, #32]
.LBB30_23:                              @   in Loop: Header=BB30_24 Depth=1
	mov	r0, r10
	str	r11, [r0, r4]!
	add	r4, r4, #24
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	str	r5, [r0, #4]
	add	r0, r10, r4
	cmp	r0, r1
	str	r6, [r7, #28]
	strb	r5, [r11]
	beq	.LBB30_26
.LBB30_24:                              @ =>This Inner Loop Header: Depth=1
	mov	r2, r10
	add	r7, r9, r4
	ldr	r1, [r2, r4]!
	add	r0, r7, #32
	add	r11, r2, #8
	add	r2, r10, r4
	cmp	r11, r1
	str	r0, [r7, #24]
	bne	.LBB30_22
@ %bb.25:                               @   in Loop: Header=BB30_24 Depth=1
	ldr	r6, [r2, #4]
	add	r2, r6, #1
	bl	memcpy
	b	.LBB30_23
.LBB30_26:
	add	r0, r9, r4
	ldr	r6, [sp, #4]                    @ 4-byte Reload
	add	r4, r0, #24
	b	.LBB30_28
.LBB30_27:
	add	r4, r9, #24
.LBB30_28:
	ldr	r5, [sp, #12]                   @ 4-byte Reload
	cmp	r8, #0
	beq	.LBB30_30
@ %bb.29:
	mov	r0, r8
	bl	_ZdlPv
.LBB30_30:
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	str	r6, [r5]
	str	r4, [r5, #4]
	add	r0, r0, r0, lsl #1
	add	r0, r6, r0, lsl #3
	str	r0, [r5, #8]
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB30_31:
.Ltmp963:
	bl	_ZSt17__throw_bad_allocv
.Ltmp964:
@ %bb.32:
.LBB30_33:
	ldr	r0, .LCPI30_1
.LPC30_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB30_34:
.Ltmp965:
	ldr	r0, .LCPI30_0
.LPC30_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp966:
@ %bb.35:
.LBB30_36:
.Ltmp967:
	bl	__cxa_begin_catch
	mov	r0, r6
	bl	_ZdlPv
.Ltmp968:
	bl	__cxa_rethrow
.Ltmp969:
@ %bb.37:
.LBB30_38:
.Ltmp970:
.Ltmp971:
	bl	__cxa_end_catch
.Ltmp972:
@ %bb.39:
	bl	__cxa_end_cleanup
.LBB30_40:
.Ltmp973:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.41:
.LCPI30_0:
	.long	.L.str.52-(.LPC30_0+8)
.LCPI30_1:
	.long	.L.str.61-(.LPC30_1+8)
.Lfunc_end30:
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_, .Lfunc_end30-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJRKS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table30:
.Lexception20:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase3-.Lttbaseref3
.Lttbaseref3:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end20-.Lcst_begin20
.Lcst_begin20:
	.uleb128 .Lfunc_begin20-.Lfunc_begin20  @ >> Call Site 1 <<
	.uleb128 .Ltmp961-.Lfunc_begin20        @   Call between .Lfunc_begin20 and .Ltmp961
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp961-.Lfunc_begin20        @ >> Call Site 2 <<
	.uleb128 .Ltmp962-.Ltmp961              @   Call between .Ltmp961 and .Ltmp962
	.uleb128 .Ltmp967-.Lfunc_begin20        @     jumps to .Ltmp967
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp962-.Lfunc_begin20        @ >> Call Site 3 <<
	.uleb128 .Ltmp963-.Ltmp962              @   Call between .Ltmp962 and .Ltmp963
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp963-.Lfunc_begin20        @ >> Call Site 4 <<
	.uleb128 .Ltmp964-.Ltmp963              @   Call between .Ltmp963 and .Ltmp964
	.uleb128 .Ltmp967-.Lfunc_begin20        @     jumps to .Ltmp967
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp964-.Lfunc_begin20        @ >> Call Site 5 <<
	.uleb128 .Ltmp965-.Ltmp964              @   Call between .Ltmp964 and .Ltmp965
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp965-.Lfunc_begin20        @ >> Call Site 6 <<
	.uleb128 .Ltmp966-.Ltmp965              @   Call between .Ltmp965 and .Ltmp966
	.uleb128 .Ltmp967-.Lfunc_begin20        @     jumps to .Ltmp967
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp966-.Lfunc_begin20        @ >> Call Site 7 <<
	.uleb128 .Ltmp968-.Ltmp966              @   Call between .Ltmp966 and .Ltmp968
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp968-.Lfunc_begin20        @ >> Call Site 8 <<
	.uleb128 .Ltmp969-.Ltmp968              @   Call between .Ltmp968 and .Ltmp969
	.uleb128 .Ltmp970-.Lfunc_begin20        @     jumps to .Ltmp970
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp971-.Lfunc_begin20        @ >> Call Site 9 <<
	.uleb128 .Ltmp972-.Ltmp971              @   Call between .Ltmp971 and .Ltmp972
	.uleb128 .Ltmp973-.Lfunc_begin20        @     jumps to .Ltmp973
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp972-.Lfunc_begin20        @ >> Call Site 10 <<
	.uleb128 .Lfunc_end30-.Ltmp972          @   Call between .Ltmp972 and .Lfunc_end30
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end20:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase3:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_,"axG",%progbits,_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_,comdat
	.weak	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_ @ -- Begin function _ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
	.p2align	2
	.type	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_,%function
	.code	32                              @ @_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#20
	sub	sp, sp, #20
	mov	r4, r0
	sub	r0, r1, r0
	cmp	r0, #384
	ble	.LBB31_19
@ %bb.1:
	rsb	r6, r4, #0
	mov	r10, r1
	mov	r5, r2
	add	r1, r4, #24
	stmib	sp, {r1, r6}                    @ 8-byte Folded Spill
	b	.LBB31_3
.LBB31_2:                               @   in Loop: Header=BB31_3 Depth=1
	ldr	r5, [sp, #12]                   @ 4-byte Reload
	mov	r0, r7
	mov	r1, r10
	sub	r5, r5, #1
	mov	r2, r5
	bl	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
	ldr	r6, [sp, #8]                    @ 4-byte Reload
	mov	r10, r7
	add	r0, r6, r7
	cmp	r0, #384
	ble	.LBB31_19
.LBB31_3:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB31_5 Depth 2
                                        @       Child Loop BB31_8 Depth 3
                                        @       Child Loop BB31_13 Depth 3
	cmp	r5, #0
	beq	.LBB31_17
@ %bb.4:                                @   in Loop: Header=BB31_3 Depth=1
	movw	r1, #43691
	ldr	r8, [sp, #4]                    @ 4-byte Reload
	movt	r1, #43690
	sub	r3, r10, #24
	umull	r0, r1, r0, r1
	str	r5, [sp, #12]                   @ 4-byte Spill
	lsr	r0, r1, #5
	mov	r1, r8
	add	r0, r0, r0, lsl #1
	add	r2, r4, r0, lsl #3
	mov	r0, r4
	bl	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_
	mov	r5, r10
.LBB31_5:                               @   Parent Loop BB31_3 Depth=1
                                        @ =>  This Loop Header: Depth=2
                                        @       Child Loop BB31_8 Depth 3
                                        @       Child Loop BB31_13 Depth 3
	ldr	r11, [r4, #4]
	sub	r7, r8, #24
	b	.LBB31_8
.LBB31_6:                               @   in Loop: Header=BB31_8 Depth=3
	sub	r0, r6, r11
.LBB31_7:                               @   in Loop: Header=BB31_8 Depth=3
	add	r7, r7, #24
	add	r8, r8, #24
	cmp	r0, #0
	bpl	.LBB31_10
.LBB31_8:                               @   Parent Loop BB31_3 Depth=1
                                        @     Parent Loop BB31_5 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	ldr	r6, [r8, #4]
	cmp	r11, r6
	mov	r2, r6
	movlo	r2, r11
	cmp	r2, #0
	beq	.LBB31_6
@ %bb.9:                                @   in Loop: Header=BB31_8 Depth=3
	ldr	r0, [r8]
	ldr	r1, [r4]
	bl	memcmp
	cmp	r0, #0
	subeq	r0, r6, r11
	b	.LBB31_7
.LBB31_10:                              @   in Loop: Header=BB31_5 Depth=2
	sub	r6, r8, #24
	b	.LBB31_13
.LBB31_11:                              @   in Loop: Header=BB31_13 Depth=3
	sub	r0, r11, r9
.LBB31_12:                              @   in Loop: Header=BB31_13 Depth=3
	sub	r5, r5, #24
	cmp	r0, #0
	bpl	.LBB31_15
.LBB31_13:                              @   Parent Loop BB31_3 Depth=1
                                        @     Parent Loop BB31_5 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	ldr	r9, [r5, #-20]
	mov	r2, r11
	cmp	r9, r11
	movlo	r2, r9
	cmp	r2, #0
	beq	.LBB31_11
@ %bb.14:                               @   in Loop: Header=BB31_13 Depth=3
	ldr	r0, [r4]
	ldr	r1, [r5, #-24]
	bl	memcmp
	cmp	r0, #0
	subeq	r0, r11, r9
	b	.LBB31_12
.LBB31_15:                              @   in Loop: Header=BB31_5 Depth=2
	cmp	r6, r5
	bhs	.LBB31_2
@ %bb.16:                               @   in Loop: Header=BB31_5 Depth=2
	mov	r0, r6
	mov	r1, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	b	.LBB31_5
.LBB31_17:
	add	r2, sp, #19
	mov	r0, r4
	mov	r1, r10
	bl	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
	add	r5, sp, #18
.LBB31_18:                              @ =>This Inner Loop Header: Depth=1
	sub	r10, r10, #24
	mov	r0, r4
	mov	r3, r5
	mov	r1, r10
	mov	r2, r10
	bl	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
	add	r0, r6, r10
	cmp	r0, #24
	bgt	.LBB31_18
.LBB31_19:
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.Lfunc_end31:
	.size	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_, .Lfunc_end31-_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
	.fnend
                                        @ -- End function
	.section	.text._ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,"axG",%progbits,_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,comdat
	.weak	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_ @ -- Begin function _ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
	.p2align	2
	.type	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,%function
	.code	32                              @ @_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_:
.Lfunc_begin21:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#60
	sub	sp, sp, #60
	mov	r8, r0
	sub	r0, r1, r0
	cmp	r0, #48
	bge	.LBB32_2
.LBB32_1:
	add	sp, sp, #60
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB32_2:
	movw	r1, #43691
	asr	r0, r0, #3
	movt	r1, #43690
	mov	r11, #0
	mul	r0, r0, r1
	str	r0, [sp, #4]                    @ 4-byte Spill
	sub	r0, r0, #2
	lsr	r7, r0, #1
	add	r0, r7, r7, lsl #1
	add	r0, r8, r0, lsl #3
	add	r4, r0, #4
	add	r0, sp, #8
	add	r6, r0, #8
	add	r0, sp, #32
	add	r5, r0, #8
	b	.LBB32_4
.LBB32_3:                               @   in Loop: Header=BB32_4 Depth=1
	sub	r7, r7, #1
	sub	r4, r4, #24
	cmn	r7, #1
	beq	.LBB32_1
.LBB32_4:                               @ =>This Inner Loop Header: Depth=1
	str	r5, [sp, #32]
	add	r10, r4, #4
	ldr	r1, [r4, #-4]
	cmp	r10, r1
	beq	.LBB32_6
@ %bb.5:                                @   in Loop: Header=BB32_4 Depth=1
	str	r1, [sp, #32]
	ldr	r0, [r4, #4]
	str	r0, [sp, #40]
	ldr	r9, [r4]
	b	.LBB32_7
.LBB32_6:                               @   in Loop: Header=BB32_4 Depth=1
	ldr	r9, [r4]
	mov	r0, r5
	add	r2, r9, #1
	bl	memcpy
	mov	r1, r5
.LBB32_7:                               @   in Loop: Header=BB32_4 Depth=1
	cmp	r1, r5
	strb	r11, [r4, #4]
	strd	r10, r11, [r4, #-4]
	str	r6, [sp, #8]
	beq	.LBB32_9
@ %bb.8:                                @   in Loop: Header=BB32_4 Depth=1
	ldr	r0, [sp, #40]
	str	r1, [sp, #8]
	str	r0, [sp, #16]
	b	.LBB32_10
.LBB32_9:                               @   in Loop: Header=BB32_4 Depth=1
	add	r2, r9, #1
	mov	r0, r6
	mov	r1, r5
	bl	memcpy
.LBB32_10:                              @   in Loop: Header=BB32_4 Depth=1
	strb	r11, [sp, #40]
	str	r11, [sp, #36]
	str	r5, [sp, #32]
	str	r9, [sp, #12]
.Ltmp974:
	ldr	r2, [sp, #4]                    @ 4-byte Reload
	add	r3, sp, #8
	mov	r0, r8
	mov	r1, r7
	bl	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
.Ltmp975:
@ %bb.11:                               @   in Loop: Header=BB32_4 Depth=1
	ldr	r0, [sp, #8]
	cmp	r0, r6
	beq	.LBB32_13
@ %bb.12:                               @   in Loop: Header=BB32_4 Depth=1
	bl	_ZdlPv
.LBB32_13:                              @   in Loop: Header=BB32_4 Depth=1
	ldr	r0, [sp, #32]
	cmp	r0, r5
	beq	.LBB32_3
@ %bb.14:                               @   in Loop: Header=BB32_4 Depth=1
	bl	_ZdlPv
	b	.LBB32_3
.LBB32_15:
.Ltmp976:
	ldr	r0, [sp, #8]
	cmp	r0, r6
	beq	.LBB32_17
@ %bb.16:
	bl	_ZdlPv
.LBB32_17:
	ldr	r0, [sp, #32]
	cmp	r0, r5
	beq	.LBB32_19
@ %bb.18:
	bl	_ZdlPv
.LBB32_19:
	bl	__cxa_end_cleanup
.Lfunc_end32:
	.size	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_, .Lfunc_end32-_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table32:
.Lexception21:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end21-.Lcst_begin21
.Lcst_begin21:
	.uleb128 .Lfunc_begin21-.Lfunc_begin21  @ >> Call Site 1 <<
	.uleb128 .Ltmp974-.Lfunc_begin21        @   Call between .Lfunc_begin21 and .Ltmp974
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp974-.Lfunc_begin21        @ >> Call Site 2 <<
	.uleb128 .Ltmp975-.Ltmp974              @   Call between .Ltmp974 and .Ltmp975
	.uleb128 .Ltmp976-.Lfunc_begin21        @     jumps to .Ltmp976
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp975-.Lfunc_begin21        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end32-.Ltmp975          @   Call between .Ltmp975 and .Lfunc_end32
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end21:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,"axG",%progbits,_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,comdat
	.weak	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_ @ -- Begin function _ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
	.p2align	2
	.type	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,%function
	.code	32                              @ @_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_:
.Lfunc_begin22:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	.pad	#48
	sub	sp, sp, #48
	mov	r5, r0
	add	r0, sp, #24
	add	r9, r0, #8
	str	r9, [sp, #24]
	mov	r6, r2
	mov	r8, r1
	ldr	r1, [r6], #8
	mov	r7, r2
	cmp	r1, r6
	beq	.LBB33_2
@ %bb.1:
	ldr	r0, [r7, #8]
	str	r0, [sp, #32]
	ldr	r4, [r7, #4]
	str	r1, [sp, #24]
	b	.LBB33_3
.LBB33_2:
	ldr	r4, [r7, #4]
	mov	r0, r9
	add	r2, r4, #1
	bl	memcpy
.LBB33_3:
	mov	r0, #0
	str	r4, [sp, #28]
	strb	r0, [r7, #8]
	str	r0, [r7, #4]
	mov	r0, r5
	str	r6, [r7]
	ldr	r1, [r0], #8
	cmp	r1, r0
	beq	.LBB33_5
@ %bb.4:
	str	r1, [r7]
	ldr	r1, [r5, #4]
	str	r1, [r7, #4]
	ldr	r1, [r5, #8]
	str	r1, [r7, #8]
	str	r0, [r5]
	b	.LBB33_11
.LBB33_5:
	cmp	r5, r7
	beq	.LBB33_20
@ %bb.6:
	ldr	r2, [r5, #4]
	cmp	r2, #0
	beq	.LBB33_10
@ %bb.7:
	cmp	r2, #1
	bne	.LBB33_9
@ %bb.8:
	ldrb	r0, [r1]
	strb	r0, [r6]
	b	.LBB33_10
.LBB33_9:
	mov	r0, r6
	bl	memcpy
.LBB33_10:
	ldr	r0, [r5, #4]
	mov	r1, #0
	str	r0, [r7, #4]
	strb	r1, [r6, r0]
	ldr	r0, [r5]
.LBB33_11:
	mov	r1, #0
	str	r1, [r5, #4]
	strb	r1, [r0]
	mov	r0, sp
	add	r6, r0, #8
	sub	r0, r8, r5
	movw	r1, #43691
	str	r6, [sp]
	asr	r0, r0, #3
	movt	r1, #43690
	mul	r7, r0, r1
	ldr	r0, [sp, #24]
	cmp	r0, r9
	beq	.LBB33_13
@ %bb.12:
	ldr	r4, [sp, #28]
	str	r0, [sp]
	ldr	r0, [sp, #32]
	str	r0, [sp, #8]
	b	.LBB33_14
.LBB33_13:
	ldr	r4, [sp, #28]
	mov	r0, r6
	mov	r1, r9
	add	r2, r4, #1
	bl	memcpy
.LBB33_14:
	mov	r0, #0
	str	r9, [sp, #24]
	strb	r0, [sp, #32]
	str	r0, [sp, #28]
	str	r4, [sp, #4]
.Ltmp977:
	mov	r3, sp
	mov	r0, r5
	mov	r1, #0
	mov	r2, r7
	bl	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
.Ltmp978:
@ %bb.15:
	ldr	r0, [sp]
	cmp	r0, r6
	beq	.LBB33_17
@ %bb.16:
	bl	_ZdlPv
.LBB33_17:
	ldr	r0, [sp, #24]
	cmp	r0, r9
	beq	.LBB33_19
@ %bb.18:
	bl	_ZdlPv
.LBB33_19:
	add	sp, sp, #48
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB33_20:
	mov	r0, r1
	b	.LBB33_11
.LBB33_21:
.Ltmp979:
	ldr	r0, [sp]
	cmp	r0, r6
	beq	.LBB33_23
@ %bb.22:
	bl	_ZdlPv
.LBB33_23:
	ldr	r0, [sp, #24]
	cmp	r0, r9
	beq	.LBB33_25
@ %bb.24:
	bl	_ZdlPv
.LBB33_25:
	bl	__cxa_end_cleanup
.Lfunc_end33:
	.size	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_, .Lfunc_end33-_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table33:
.Lexception22:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end22-.Lcst_begin22
.Lcst_begin22:
	.uleb128 .Lfunc_begin22-.Lfunc_begin22  @ >> Call Site 1 <<
	.uleb128 .Ltmp977-.Lfunc_begin22        @   Call between .Lfunc_begin22 and .Ltmp977
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp977-.Lfunc_begin22        @ >> Call Site 2 <<
	.uleb128 .Ltmp978-.Ltmp977              @   Call between .Ltmp977 and .Ltmp978
	.uleb128 .Ltmp979-.Lfunc_begin22        @     jumps to .Ltmp979
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp978-.Lfunc_begin22        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end33-.Ltmp978          @   Call between .Ltmp978 and .Lfunc_end33
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end22:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,"axG",%progbits,_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,comdat
	.weak	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_ @ -- Begin function _ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
	.p2align	2
	.type	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,%function
	.code	32                              @ @_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_:
.Lfunc_begin23:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#52
	sub	sp, sp, #52
	mov	r11, r0
	sub	r0, r2, #1
	mov	r8, r1
	mov	r9, r11
	add	r0, r0, r0, lsr #31
	str	r3, [sp, #12]                   @ 4-byte Spill
	str	r2, [sp, #8]                    @ 4-byte Spill
	cmp	r1, r0, asr #1
	str	r1, [sp, #16]                   @ 4-byte Spill
	bge	.LBB34_20
@ %bb.1:
	ldr	r8, [sp, #16]                   @ 4-byte Reload
	asr	r0, r0, #1
	mov	r12, #0
	str	r0, [sp, #20]                   @ 4-byte Spill
	b	.LBB34_5
.LBB34_2:                               @   in Loop: Header=BB34_5 Depth=1
	bl	memcpy
	mov	r12, #0
.LBB34_3:                               @   in Loop: Header=BB34_5 Depth=1
	add	r0, r11, r6, lsl #3
	ldr	r1, [r5]
	str	r1, [r0, #4]
	ldr	r0, [r4]
	strb	r12, [r0, r1]
	ldr	r1, [r10]
.LBB34_4:                               @   in Loop: Header=BB34_5 Depth=1
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	str	r12, [r10, #4]
	cmp	r8, r0
	strb	r12, [r1]
	bge	.LBB34_20
.LBB34_5:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, #1
	orr	r4, r0, r8, lsl #1
	mov	r7, r8
	add	r1, r4, r4, lsl #1
	add	r0, r11, r1, lsl #3
	ldr	r6, [r0, #4]
	mov	r0, #2
	add	r8, r0, r8, lsl #1
	add	r0, r8, r8, lsl #1
	add	r2, r11, r0, lsl #3
	ldr	r5, [r2, #4]
	cmp	r6, r5
	mov	r2, r5
	movlo	r2, r6
	cmp	r2, #0
	beq	.LBB34_7
@ %bb.6:                                @   in Loop: Header=BB34_5 Depth=1
	ldr	r0, [r9, r0, lsl #3]
	ldr	r1, [r9, r1, lsl #3]
	bl	memcmp
	cmp	r0, #0
	mov	r12, #0
	subeq	r0, r5, r6
	b	.LBB34_8
.LBB34_7:                               @   in Loop: Header=BB34_5 Depth=1
	sub	r0, r5, r6
.LBB34_8:                               @   in Loop: Header=BB34_5 Depth=1
	cmp	r0, #0
	add	r6, r7, r7, lsl #1
	movmi	r8, r4
	mov	r4, r9
	add	r0, r8, r8, lsl #1
	add	r10, r11, r0, lsl #3
	ldr	r0, [r4, r6, lsl #3]!
	add	r3, r4, #8
	cmp	r0, r3
	beq	.LBB34_12
@ %bb.9:                                @   in Loop: Header=BB34_5 Depth=1
	ldr	r1, [r10]
	add	r2, r10, #8
	cmp	r1, r2
	beq	.LBB34_14
@ %bb.10:                               @   in Loop: Header=BB34_5 Depth=1
	add	r7, r11, r6, lsl #3
	str	r1, [r4]
	ldr	r6, [r10, #4]
	cmp	r0, #0
	ldr	r1, [r3]
	str	r6, [r7, #4]
	ldr	r7, [r2]
	str	r7, [r3]
	beq	.LBB34_18
@ %bb.11:                               @   in Loop: Header=BB34_5 Depth=1
	str	r0, [r10]
	str	r1, [r2]
	mov	r1, r0
	b	.LBB34_4
.LBB34_12:                              @   in Loop: Header=BB34_5 Depth=1
	ldr	r2, [r10]
	add	r1, r10, #8
	cmp	r2, r1
	beq	.LBB34_14
@ %bb.13:                               @   in Loop: Header=BB34_5 Depth=1
	add	r3, r11, r6, lsl #3
	str	r2, [r4]
	add	r3, r3, #4
	ldr	r2, [r10, #4]
	str	r2, [r3]
	ldr	r2, [r1]
	str	r2, [r0]
	b	.LBB34_19
.LBB34_14:                              @   in Loop: Header=BB34_5 Depth=1
	cmp	r8, r7
	beq	.LBB34_4
@ %bb.15:                               @   in Loop: Header=BB34_5 Depth=1
	mov	r5, r10
	ldr	r2, [r5, #4]!
	cmp	r2, #0
	beq	.LBB34_3
@ %bb.16:                               @   in Loop: Header=BB34_5 Depth=1
	cmp	r2, #1
	bne	.LBB34_2
@ %bb.17:                               @   in Loop: Header=BB34_5 Depth=1
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB34_3
.LBB34_18:                              @   in Loop: Header=BB34_5 Depth=1
	mov	r1, r2
.LBB34_19:                              @   in Loop: Header=BB34_5 Depth=1
	str	r1, [r10]
	b	.LBB34_4
.LBB34_20:
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	tst	r0, #1
	bne	.LBB34_27
@ %bb.21:
	sub	r0, r0, #2
	ldr	r7, [sp, #12]                   @ 4-byte Reload
	asr	r0, r0, #1
	cmp	r8, r0
	bne	.LBB34_26
@ %bb.22:
	mov	r0, #1
	orr	r10, r0, r8, lsl #1
	add	r4, r8, r8, lsl #1
	add	r0, r10, r10, lsl #1
	add	r6, r11, r0, lsl #3
	ldr	r0, [r9, r4, lsl #3]!
	add	r3, r9, #8
	cmp	r0, r3
	beq	.LBB34_28
@ %bb.23:
	ldr	r1, [r6]
	add	r2, r6, #8
	cmp	r1, r2
	beq	.LBB34_30
@ %bb.24:
	add	r5, r11, r4, lsl #3
	str	r1, [r9]
	ldr	r4, [r6, #4]
	cmp	r0, #0
	ldr	r1, [r3]
	str	r4, [r5, #4]
	ldr	r5, [r2]
	str	r5, [r3]
	beq	.LBB34_34
@ %bb.25:
	str	r0, [r6]
	str	r1, [r2]
	mov	r1, r0
	b	.LBB34_38
.LBB34_26:
	mov	r10, r8
	b	.LBB34_39
.LBB34_27:
	mov	r10, r8
	ldr	r7, [sp, #12]                   @ 4-byte Reload
	b	.LBB34_39
.LBB34_28:
	ldr	r2, [r6]
	add	r1, r6, #8
	cmp	r2, r1
	beq	.LBB34_30
@ %bb.29:
	add	r3, r11, r4, lsl #3
	str	r2, [r9]
	add	r3, r3, #4
	ldr	r2, [r6, #4]
	str	r2, [r3]
	ldr	r2, [r1]
	str	r2, [r0]
	b	.LBB34_35
.LBB34_30:
	cmp	r10, r8
	beq	.LBB34_38
@ %bb.31:
	mov	r5, r6
	ldr	r2, [r5, #4]!
	cmp	r2, #0
	beq	.LBB34_37
@ %bb.32:
	cmp	r2, #1
	bne	.LBB34_36
@ %bb.33:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB34_37
.LBB34_34:
	mov	r1, r2
.LBB34_35:
	str	r1, [r6]
	b	.LBB34_38
.LBB34_36:
	bl	memcpy
.LBB34_37:
	add	r0, r11, r4, lsl #3
	ldr	r1, [r5]
	mov	r2, #0
	str	r1, [r0, #4]
	ldr	r0, [r9]
	strb	r2, [r0, r1]
	ldr	r1, [r6]
.LBB34_38:
	mov	r0, #0
	str	r0, [r6, #4]
	strb	r0, [r1]
.LBB34_39:
	mov	r6, r7
	add	r0, sp, #24
	ldr	r1, [r6], #8
	add	r4, r0, #8
	str	r4, [sp, #24]
	cmp	r1, r6
	beq	.LBB34_41
@ %bb.40:
	ldrd	r8, r9, [r7, #4]
	str	r1, [sp, #24]
	str	r9, [sp, #32]
	b	.LBB34_42
.LBB34_41:
	ldr	r8, [r7, #4]
	mov	r0, r4
	add	r2, r8, #1
	bl	memcpy
.LBB34_42:
	mov	r1, #0
	str	r6, [r7]
	strb	r1, [r7, #8]
	str	r1, [r7, #4]
	str	r8, [sp, #28]
.Ltmp980:
	ldr	r2, [sp, #16]                   @ 4-byte Reload
	add	r0, sp, #51
	add	r3, sp, #24
	str	r0, [sp]
	mov	r0, r11
	mov	r1, r10
	bl	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_
.Ltmp981:
@ %bb.43:
	ldr	r0, [sp, #24]
	cmp	r0, r4
	beq	.LBB34_45
@ %bb.44:
	bl	_ZdlPv
.LBB34_45:
	add	sp, sp, #52
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB34_46:
.Ltmp982:
	ldr	r0, [sp, #24]
	cmp	r0, r4
	beq	.LBB34_48
@ %bb.47:
	bl	_ZdlPv
.LBB34_48:
	bl	__cxa_end_cleanup
.Lfunc_end34:
	.size	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_, .Lfunc_end34-_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table34:
.Lexception23:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end23-.Lcst_begin23
.Lcst_begin23:
	.uleb128 .Lfunc_begin23-.Lfunc_begin23  @ >> Call Site 1 <<
	.uleb128 .Ltmp980-.Lfunc_begin23        @   Call between .Lfunc_begin23 and .Ltmp980
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp980-.Lfunc_begin23        @ >> Call Site 2 <<
	.uleb128 .Ltmp981-.Ltmp980              @   Call between .Ltmp980 and .Ltmp981
	.uleb128 .Ltmp982-.Lfunc_begin23        @     jumps to .Ltmp982
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp981-.Lfunc_begin23        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end34-.Ltmp981          @   Call between .Ltmp981 and .Lfunc_end34
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end23:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_,"axG",%progbits,_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_,comdat
	.weak	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_ @ -- Begin function _ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_
	.p2align	2
	.type	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_,%function
	.code	32                              @ @_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_
_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#20
	sub	sp, sp, #20
	mov	r8, r1
	mov	r12, r0
	cmp	r1, r2
	str	r0, [sp, #16]                   @ 4-byte Spill
	str	r2, [sp, #12]                   @ 4-byte Spill
	stmib	sp, {r0, r3}                    @ 8-byte Folded Spill
	ble	.LBB35_21
@ %bb.1:
	mov	lr, #0
	b	.LBB35_5
.LBB35_2:                               @   in Loop: Header=BB35_5 Depth=1
	mov	r2, r7
	bl	memcpy
	ldr	r12, [sp, #4]                   @ 4-byte Reload
	mov	lr, #0
	ldr	r3, [sp, #8]                    @ 4-byte Reload
.LBB35_3:                               @   in Loop: Header=BB35_5 Depth=1
	add	r0, r12, r11, lsl #3
	ldr	r1, [r9]
	str	r1, [r0, #4]
	ldr	r0, [r10]
	strb	lr, [r0, r1]
	ldr	r1, [r4]
.LBB35_4:                               @   in Loop: Header=BB35_5 Depth=1
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	str	lr, [r9]
	cmp	r8, r0
	strb	lr, [r1]
	ble	.LBB35_21
.LBB35_5:                               @ =>This Inner Loop Header: Depth=1
	sub	r0, r8, #1
	mov	r6, r8
	ldr	r5, [r3, #4]
	add	r0, r0, r0, lsr #31
	asr	r8, r0, #1
	add	r0, r8, r8, lsl #1
	add	r4, r12, r0, lsl #3
	mov	r9, r4
	ldr	r7, [r9, #4]!
	cmp	r5, r7
	mov	r2, r7
	movlo	r2, r5
	cmp	r2, #0
	beq	.LBB35_7
@ %bb.6:                                @   in Loop: Header=BB35_5 Depth=1
	ldr	r0, [r4]
	ldr	r1, [r3]
	bl	memcmp
	cmp	r0, #0
	mov	lr, #0
	ldr	r12, [sp, #4]                   @ 4-byte Reload
	subeq	r0, r7, r5
	ldr	r3, [sp, #8]                    @ 4-byte Reload
	cmn	r0, #1
	ble	.LBB35_8
	b	.LBB35_20
.LBB35_7:                               @   in Loop: Header=BB35_5 Depth=1
	sub	r0, r7, r5
	cmn	r0, #1
	bgt	.LBB35_20
.LBB35_8:                               @   in Loop: Header=BB35_5 Depth=1
	ldr	r10, [sp, #16]                  @ 4-byte Reload
	add	r11, r6, r6, lsl #1
	ldr	r0, [r10, r11, lsl #3]!
	add	r5, r10, #8
	cmp	r0, r5
	beq	.LBB35_12
@ %bb.9:                                @   in Loop: Header=BB35_5 Depth=1
	ldr	r1, [r4]
	add	r2, r4, #8
	cmp	r1, r2
	beq	.LBB35_14
@ %bb.10:                               @   in Loop: Header=BB35_5 Depth=1
	add	r6, r12, r11, lsl #3
	str	r1, [r10]
	ldr	r1, [r5]
	cmp	r0, #0
	str	r7, [r6, #4]
	ldr	r7, [r2]
	str	r7, [r5]
	beq	.LBB35_18
@ %bb.11:                               @   in Loop: Header=BB35_5 Depth=1
	str	r0, [r4]
	str	r1, [r2]
	mov	r1, r0
	b	.LBB35_4
.LBB35_12:                              @   in Loop: Header=BB35_5 Depth=1
	ldr	r2, [r4]
	add	r1, r4, #8
	cmp	r2, r1
	beq	.LBB35_14
@ %bb.13:                               @   in Loop: Header=BB35_5 Depth=1
	add	r6, r12, r11, lsl #3
	str	r2, [r10]
	add	r6, r6, #4
	ldr	r2, [r1]
	str	r7, [r6]
	str	r2, [r0]
	b	.LBB35_19
.LBB35_14:                              @   in Loop: Header=BB35_5 Depth=1
	cmp	r8, r6
	beq	.LBB35_4
@ %bb.15:                               @   in Loop: Header=BB35_5 Depth=1
	cmp	r7, #0
	beq	.LBB35_3
@ %bb.16:                               @   in Loop: Header=BB35_5 Depth=1
	cmp	r7, #1
	bne	.LBB35_2
@ %bb.17:                               @   in Loop: Header=BB35_5 Depth=1
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB35_3
.LBB35_18:                              @   in Loop: Header=BB35_5 Depth=1
	mov	r1, r2
.LBB35_19:                              @   in Loop: Header=BB35_5 Depth=1
	str	r1, [r4]
	b	.LBB35_4
.LBB35_20:
	mov	r8, r6
.LBB35_21:
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	add	r4, r8, r8, lsl #1
	mov	r2, r3
	ldr	r0, [r1, r4, lsl #3]!
	add	r5, r1, #8
	mov	r6, r1
	cmp	r0, r5
	beq	.LBB35_25
@ %bb.22:
	ldr	r1, [r2], #8
	cmp	r1, r2
	beq	.LBB35_29
@ %bb.23:
	add	r7, r12, r4, lsl #3
	str	r1, [r6]
	ldr	r1, [r5]
	cmp	r0, #0
	ldr	r6, [r3, #4]
	str	r6, [r7, #4]
	ldr	r7, [r3, #8]
	str	r7, [r5]
	beq	.LBB35_27
@ %bb.24:
	str	r1, [r3, #8]
	mov	r2, r0
	str	r0, [r3]
	b	.LBB35_35
.LBB35_25:
	ldr	r1, [r2], #8
	cmp	r1, r2
	beq	.LBB35_28
@ %bb.26:
	add	r7, r12, r4, lsl #3
	str	r1, [r6]
	add	r7, r7, #4
	ldr	r1, [r3, #4]
	str	r1, [r7]
	ldr	r1, [r3, #8]
	str	r1, [r0]
.LBB35_27:
	str	r2, [r3]
	b	.LBB35_35
.LBB35_28:
	mov	r1, r2
.LBB35_29:
	cmp	r6, r3
	beq	.LBB35_36
@ %bb.30:
	ldr	r2, [r3, #4]
	cmp	r2, #0
	beq	.LBB35_34
@ %bb.31:
	cmp	r2, #1
	bne	.LBB35_33
@ %bb.32:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB35_34
.LBB35_33:
	bl	memcpy
	ldr	r12, [sp, #4]                   @ 4-byte Reload
	ldr	r3, [sp, #8]                    @ 4-byte Reload
.LBB35_34:
	add	r0, r12, r4, lsl #3
	ldr	r1, [r3, #4]
	mov	r2, #0
	str	r1, [r0, #4]
	ldr	r0, [r6]
	strb	r2, [r0, r1]
	ldr	r2, [r3]
.LBB35_35:
	mov	r0, #0
	str	r0, [r3, #4]
	strb	r0, [r2]
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB35_36:
	mov	r2, r1
	b	.LBB35_35
.Lfunc_end35:
	.size	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_, .Lfunc_end35-_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_
	.fnend
                                        @ -- End function
	.section	.text._ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_,"axG",%progbits,_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_,comdat
	.weak	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_ @ -- Begin function _ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_
	.p2align	2
	.type	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_,%function
	.code	32                              @ @_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_
_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r6, [r1, #4]
	mov	r10, r2
	ldr	r5, [r2, #4]
	mov	r9, r3
	mov	r7, r1
	mov	r8, r0
	cmp	r5, r6
	mov	r2, r6
	movlo	r2, r5
	cmp	r2, #0
	beq	.LBB36_2
@ %bb.1:
	ldr	r0, [r7]
	ldr	r1, [r10]
	bl	memcmp
	cmp	r0, #0
	subeq	r0, r6, r5
	b	.LBB36_3
.LBB36_2:
	sub	r0, r6, r5
.LBB36_3:
	ldr	r4, [r9, #4]
	cmn	r0, #1
	ble	.LBB36_6
@ %bb.4:
	cmp	r4, r6
	mov	r2, r6
	movlo	r2, r4
	cmp	r2, #0
	beq	.LBB36_8
@ %bb.5:
	ldr	r0, [r7]
	ldr	r1, [r9]
	bl	memcmp
	cmp	r0, #0
	subeq	r0, r6, r4
	cmn	r0, #1
	bgt	.LBB36_9
	b	.LBB36_15
.LBB36_6:
	cmp	r4, r5
	mov	r2, r5
	movlo	r2, r4
	cmp	r2, #0
	beq	.LBB36_12
@ %bb.7:
	ldr	r0, [r10]
	ldr	r1, [r9]
	bl	memcmp
	cmp	r0, #0
	subeq	r0, r5, r4
	cmn	r0, #1
	bgt	.LBB36_13
	b	.LBB36_16
.LBB36_8:
	sub	r0, r6, r4
	cmn	r0, #1
	ble	.LBB36_15
.LBB36_9:
	cmp	r4, r5
	mov	r2, r5
	movlo	r2, r4
	cmp	r2, #0
	beq	.LBB36_11
@ %bb.10:
	ldr	r0, [r10]
	ldr	r1, [r9]
	bl	memcmp
	cmp	r0, #0
	subeq	r0, r5, r4
	cmn	r0, #1
	bgt	.LBB36_16
	b	.LBB36_18
.LBB36_11:
	sub	r0, r5, r4
	cmn	r0, #1
	bgt	.LBB36_16
	b	.LBB36_18
.LBB36_12:
	sub	r0, r5, r4
	cmn	r0, #1
	ble	.LBB36_16
.LBB36_13:
	cmp	r4, r6
	mov	r2, r6
	movlo	r2, r4
	cmp	r2, #0
	beq	.LBB36_17
@ %bb.14:
	ldr	r0, [r7]
	ldr	r1, [r9]
	bl	memcmp
	cmp	r0, #0
	subeq	r0, r6, r4
	cmn	r0, #1
	ble	.LBB36_18
.LBB36_15:
	mov	r0, r8
	mov	r1, r7
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
.LBB36_16:
	mov	r0, r8
	mov	r1, r10
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
.LBB36_17:
	sub	r0, r6, r4
	cmn	r0, #1
	bgt	.LBB36_15
.LBB36_18:
	mov	r0, r8
	mov	r1, r9
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
.Lfunc_end36:
	.size	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_, .Lfunc_end36-_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_,"axG",%progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_ @ -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_,%function
	.code	32                              @ @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_:
	.fnstart
@ %bb.0:
	cmp	r0, r1
	bxeq	lr
.LBB37_1:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#16
	sub	sp, sp, #16
	mov	r5, r0
	ldr	r4, [r5], #8
	cmp	r4, r5
	beq	.LBB37_4
@ %bb.2:
	mov	r6, r1
	ldr	r7, [r5]
	ldr	r3, [r6], #8
	cmp	r3, r6
	beq	.LBB37_6
@ %bb.3:
	str	r3, [r0]
	ldr	r2, [r1, #8]
	str	r4, [r1]
	str	r2, [r0, #8]
	b	.LBB37_7
.LBB37_4:
	mov	r5, r1
	ldr	r7, [r0, #4]
	ldr	r6, [r5], #8
	cmp	r6, r5
	beq	.LBB37_10
@ %bb.5:
	add	r2, r7, #1
	mov	r8, r0
	ldr	r9, [r1, #8]
	mov	r7, r1
	mov	r0, r5
	mov	r1, r4
	bl	memcpy
	str	r6, [r8]
	mov	r0, r8
	str	r5, [r7]
	mov	r1, r7
	str	r9, [r4]
	b	.LBB37_8
.LBB37_6:
	ldr	r2, [r1, #4]
	mov	r8, r0
	mov	r9, r1
	mov	r0, r5
	add	r2, r2, #1
	mov	r1, r3
	bl	memcpy
	str	r4, [r9]
	mov	r0, r8
	mov	r1, r9
	str	r5, [r8]
.LBB37_7:
	str	r7, [r6]
.LBB37_8:
	ldr	r2, [r0, #4]
	ldr	r3, [r1, #4]
	str	r3, [r0, #4]
	str	r2, [r1, #4]
.LBB37_9:
	add	sp, sp, #16
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	bx	lr
.LBB37_10:
	ldr	r2, [r1, #4]
	cmp	r7, #0
	beq	.LBB37_13
@ %bb.11:
	mov	r10, r0
	mov	r9, r1
	cmp	r2, #0
	beq	.LBB37_15
@ %bb.12:
	add	r6, r2, #1
	mov	r8, sp
	mov	r0, r8
	mov	r1, r5
	mov	r2, r6
	bl	memcpy
	add	r2, r7, #1
	mov	r0, r5
	mov	r1, r4
	bl	memcpy
	mov	r0, r4
	mov	r1, r8
	mov	r2, r6
	bl	memcpy
	mov	r1, r9
	mov	r0, r10
	b	.LBB37_8
.LBB37_13:
	cmp	r2, #0
	beq	.LBB37_8
@ %bb.14:
	add	r2, r2, #1
	mov	r6, r0
	mov	r0, r4
	mov	r4, r1
	mov	r1, r5
	bl	memcpy
	ldrd	r0, r1, [r4]
	str	r1, [r6, #4]
	mov	r1, #0
	str	r1, [r4, #4]
	b	.LBB37_16
.LBB37_15:
	add	r2, r7, #1
	mov	r0, r5
	mov	r1, r4
	bl	memcpy
	ldrd	r0, r1, [r10]
	str	r1, [r9, #4]
	mov	r1, #0
	str	r1, [r10, #4]
.LBB37_16:
	strb	r1, [r0]
	b	.LBB37_9
.Lfunc_end37:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_, .Lfunc_end37-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	.fnend
                                        @ -- End function
	.section	.text._ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_,"axG",%progbits,_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_,comdat
	.weak	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_ @ -- Begin function _ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
	.p2align	2
	.type	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_,%function
	.code	32                              @ @_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#52
	sub	sp, sp, #52
	mov	r10, r1
	str	r0, [sp, #20]                   @ 4-byte Spill
	cmp	r0, r10
	mov	r1, r0
	ldrne	r0, [sp, #20]                   @ 4-byte Reload
	addne	r0, r0, #24
	cmpne	r0, r10
	bne	.LBB38_2
.LBB38_1:
	add	sp, sp, #52
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB38_2:
	ldr	r4, [sp, #20]                   @ 4-byte Reload
	mov	r6, #24
	mov	r9, #0
	str	r10, [sp, #4]                   @ 4-byte Spill
	add	r8, r4, #32
	add	r1, r4, #8
	str	r1, [sp]                        @ 4-byte Spill
	add	r1, sp, #24
	add	r1, r1, #8
	str	r1, [sp, #8]                    @ 4-byte Spill
	b	.LBB38_5
.LBB38_3:                               @   in Loop: Header=BB38_5 Depth=1
	mov	r0, r1
	mov	r4, r1
	bl	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
.LBB38_4:                               @   in Loop: Header=BB38_5 Depth=1
	add	r0, r4, #24
	add	r8, r8, #24
	add	r6, r6, #24
	cmp	r0, r10
	beq	.LBB38_1
.LBB38_5:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB38_16 Depth 2
	mov	r1, r0
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	ldr	r7, [r4, #28]
	ldr	r5, [r0, #4]
	movw	r0, #43691
	movt	r0, #43690
	mov	r2, r7
	umull	r0, r3, r6, r0
	cmp	r5, r7
	movlo	r2, r5
	cmp	r2, #0
	str	r3, [sp, #12]                   @ 4-byte Spill
	beq	.LBB38_7
@ %bb.6:                                @   in Loop: Header=BB38_5 Depth=1
	ldr	r0, [r1]
	mov	r11, r1
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	ldr	r1, [r1]
	bl	memcmp
	cmp	r0, #0
	mov	r1, r11
	subeq	r0, r7, r5
	cmn	r0, #1
	bgt	.LBB38_3
	b	.LBB38_8
.LBB38_7:                               @   in Loop: Header=BB38_5 Depth=1
	sub	r0, r7, r5
	cmn	r0, #1
	bgt	.LBB38_3
.LBB38_8:                               @   in Loop: Header=BB38_5 Depth=1
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	add	r5, r4, #32
	str	r0, [sp, #24]
	str	r1, [sp, #16]                   @ 4-byte Spill
	ldr	r1, [r1]
	cmp	r1, r5
	beq	.LBB38_10
@ %bb.9:                                @   in Loop: Header=BB38_5 Depth=1
	ldr	r0, [r5]
	str	r1, [sp, #24]
	str	r0, [sp, #32]
	b	.LBB38_11
.LBB38_10:                              @   in Loop: Header=BB38_5 Depth=1
	add	r2, r7, #1
	bl	memcpy
	ldr	r7, [r4, #28]
.LBB38_11:                              @   in Loop: Header=BB38_5 Depth=1
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	str	r9, [r4, #28]
	str	r7, [sp, #28]
	str	r5, [r0], -r1
	cmp	r0, #1
	strb	r9, [r4, #32]
	blt	.LBB38_27
@ %bb.12:                               @   in Loop: Header=BB38_5 Depth=1
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	mov	r0, #1
	ldr	r7, [sp, #16]                   @ 4-byte Reload
	mov	r11, r8
	add	r10, r0, r1, lsr #4
	b	.LBB38_16
.LBB38_13:                              @   in Loop: Header=BB38_16 Depth=2
	ldrb	r1, [r1]
	strb	r1, [r0]
.LBB38_14:                              @   in Loop: Header=BB38_16 Depth=2
	ldr	r0, [r4, #-28]
	ldr	r1, [r4, #-8]
	str	r0, [r4, #-4]
	strb	r9, [r1, r0]
	ldr	r1, [r4, #-32]
.LBB38_15:                              @   in Loop: Header=BB38_16 Depth=2
	sub	r10, r10, #1
	sub	r7, r7, #24
	cmp	r10, #1
	str	r9, [r4, #-28]
	strb	r9, [r1]
	ble	.LBB38_27
.LBB38_16:                              @   Parent Loop BB38_5 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldr	r0, [r11, #-8]
	mov	r4, r11
	cmp	r11, r0
	sub	r11, r11, #24
	beq	.LBB38_20
@ %bb.17:                               @   in Loop: Header=BB38_16 Depth=2
	ldr	r1, [r4, #-32]
	cmp	r11, r1
	beq	.LBB38_22
@ %bb.18:                               @   in Loop: Header=BB38_16 Depth=2
	str	r1, [r4, #-8]
	cmp	r0, #0
	ldr	r1, [r4]
	ldrd	r2, r3, [r4, #-28]
	stmda	r4, {r2, r3}
	beq	.LBB38_25
@ %bb.19:                               @   in Loop: Header=BB38_16 Depth=2
	str	r1, [r4, #-24]
	mov	r1, r0
	str	r0, [r4, #-32]
	b	.LBB38_15
.LBB38_20:                              @   in Loop: Header=BB38_16 Depth=2
	ldr	r2, [r4, #-32]
	sub	r1, r4, #24
	cmp	r1, r2
	beq	.LBB38_22
@ %bb.21:                               @   in Loop: Header=BB38_16 Depth=2
	ldr	r3, [r4, #-28]
	ldr	r5, [r4, #-24]
	strd	r2, r3, [r4, #-8]
	str	r5, [r0]
	b	.LBB38_26
.LBB38_22:                              @   in Loop: Header=BB38_16 Depth=2
	ldr	r2, [r4, #-28]
	cmp	r2, #0
	beq	.LBB38_14
@ %bb.23:                               @   in Loop: Header=BB38_16 Depth=2
	cmp	r2, #1
	beq	.LBB38_13
@ %bb.24:                               @   in Loop: Header=BB38_16 Depth=2
	bl	memcpy
	b	.LBB38_14
.LBB38_25:                              @   in Loop: Header=BB38_16 Depth=2
	sub	r1, r7, #16
.LBB38_26:                              @   in Loop: Header=BB38_16 Depth=2
	str	r1, [r4, #-32]
	b	.LBB38_15
.LBB38_27:                              @   in Loop: Header=BB38_5 Depth=1
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	ldr	r1, [sp]                        @ 4-byte Reload
	ldr	r0, [r0]
	cmp	r0, r1
	beq	.LBB38_31
@ %bb.28:                               @   in Loop: Header=BB38_5 Depth=1
	ldr	r1, [sp, #24]
	ldr	r4, [sp, #8]                    @ 4-byte Reload
	ldr	r2, [sp, #28]
	ldr	r10, [sp, #4]                   @ 4-byte Reload
	cmp	r1, r4
	beq	.LBB38_34
@ %bb.29:                               @   in Loop: Header=BB38_5 Depth=1
	ldr	r3, [sp, #20]                   @ 4-byte Reload
	cmp	r0, #0
	stm	r3, {r1, r2}
	ldr	r1, [r3, #8]
	ldr	r2, [sp, #32]
	str	r2, [r3, #8]
	beq	.LBB38_33
@ %bb.30:                               @   in Loop: Header=BB38_5 Depth=1
	str	r1, [sp, #32]
	mov	r1, r0
	str	r0, [sp, #24]
	b	.LBB38_40
.LBB38_31:                              @   in Loop: Header=BB38_5 Depth=1
	ldr	r1, [sp, #24]
	ldr	r4, [sp, #8]                    @ 4-byte Reload
	ldr	r2, [sp, #28]
	ldr	r10, [sp, #4]                   @ 4-byte Reload
	cmp	r1, r4
	beq	.LBB38_34
@ %bb.32:                               @   in Loop: Header=BB38_5 Depth=1
	ldr	r3, [sp, #20]                   @ 4-byte Reload
	stm	r3, {r1, r2}
	ldr	r0, [sp, #32]
	str	r0, [r3, #8]
.LBB38_33:                              @   in Loop: Header=BB38_5 Depth=1
	str	r4, [sp, #24]
	mov	r1, r4
	b	.LBB38_40
.LBB38_34:                              @   in Loop: Header=BB38_5 Depth=1
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	add	r3, sp, #24
	cmp	r3, r1
	mov	r1, r4
	beq	.LBB38_40
@ %bb.35:                               @   in Loop: Header=BB38_5 Depth=1
	cmp	r2, #0
	beq	.LBB38_39
@ %bb.36:                               @   in Loop: Header=BB38_5 Depth=1
	cmp	r2, #1
	bne	.LBB38_38
@ %bb.37:                               @   in Loop: Header=BB38_5 Depth=1
	ldrb	r1, [sp, #32]
	strb	r1, [r0]
	b	.LBB38_39
.LBB38_38:                              @   in Loop: Header=BB38_5 Depth=1
	mov	r1, r4
	bl	memcpy
.LBB38_39:                              @   in Loop: Header=BB38_5 Depth=1
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	ldr	r0, [sp, #28]
	str	r0, [r1, #4]
	ldr	r1, [r1]
	strb	r9, [r1, r0]
	ldr	r1, [sp, #24]
.LBB38_40:                              @   in Loop: Header=BB38_5 Depth=1
	str	r9, [sp, #28]
	strb	r9, [r1]
	ldr	r0, [sp, #24]
	cmp	r0, r4
	beq	.LBB38_42
@ %bb.41:                               @   in Loop: Header=BB38_5 Depth=1
	bl	_ZdlPv
.LBB38_42:                              @   in Loop: Header=BB38_5 Depth=1
	ldr	r4, [sp, #16]                   @ 4-byte Reload
	b	.LBB38_4
.Lfunc_end38:
	.size	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_, .Lfunc_end38-_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
	.fnend
                                        @ -- End function
	.section	.text._ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_,"axG",%progbits,_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_,comdat
	.weak	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_ @ -- Begin function _ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
	.p2align	2
	.type	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_,%function
	.code	32                              @ @_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#28
	sub	sp, sp, #28
	mov	r8, sp
	add	r9, r8, #8
	str	r9, [sp]
	mov	r4, r0
	ldr	r1, [r4], #8
	mov	r7, r0
	cmp	r1, r4
	beq	.LBB39_2
@ %bb.1:
	ldr	r0, [r7, #8]
	str	r0, [sp, #8]
	ldr	r11, [r7, #4]
	str	r1, [sp]
	b	.LBB39_3
.LBB39_2:
	ldr	r11, [r7, #4]
	mov	r0, r9
	add	r2, r11, #1
	bl	memcpy
.LBB39_3:
	mov	r10, #0
	mov	r5, r7
	str	r11, [sp, #4]
	str	r4, [r7]
	str	r10, [r7, #4]
	strb	r10, [r5, #8]!
	b	.LBB39_7
.LBB39_4:                               @   in Loop: Header=BB39_7 Depth=1
	ldrb	r1, [r1]
	strb	r1, [r0]
.LBB39_5:                               @   in Loop: Header=BB39_7 Depth=1
	ldr	r0, [r5, #-28]
	ldr	r1, [r5, #-8]
	str	r0, [r5, #-4]
	strb	r10, [r1, r0]
	ldr	r1, [r5, #-32]
.LBB39_6:                               @   in Loop: Header=BB39_7 Depth=1
	str	r10, [r5, #-28]
	sub	r7, r7, #24
	strb	r10, [r1]
	mov	r5, r4
	ldr	r11, [sp, #4]
.LBB39_7:                               @ =>This Inner Loop Header: Depth=1
	ldr	r6, [r5, #-28]
	mov	r2, r11
	cmp	r6, r11
	movlo	r2, r6
	cmp	r2, #0
	beq	.LBB39_9
@ %bb.8:                                @   in Loop: Header=BB39_7 Depth=1
	ldr	r1, [r5, #-32]
	ldr	r0, [sp]
	bl	memcmp
	mov	r1, r0
	cmp	r0, #0
	subeq	r1, r11, r6
	b	.LBB39_10
.LBB39_9:                               @   in Loop: Header=BB39_7 Depth=1
	sub	r1, r11, r6
.LBB39_10:                              @   in Loop: Header=BB39_7 Depth=1
	ldr	r0, [r5, #-8]
	cmn	r1, #1
	bgt	.LBB39_22
@ %bb.11:                               @   in Loop: Header=BB39_7 Depth=1
	sub	r4, r5, #24
	cmp	r5, r0
	beq	.LBB39_15
@ %bb.12:                               @   in Loop: Header=BB39_7 Depth=1
	ldr	r1, [r5, #-32]
	cmp	r4, r1
	beq	.LBB39_17
@ %bb.13:                               @   in Loop: Header=BB39_7 Depth=1
	stmdb	r5, {r1, r6}
	cmp	r0, #0
	ldr	r1, [r5]
	ldr	r2, [r5, #-24]
	str	r2, [r5]
	beq	.LBB39_20
@ %bb.14:                               @   in Loop: Header=BB39_7 Depth=1
	str	r1, [r5, #-24]
	mov	r1, r0
	str	r0, [r5, #-32]
	b	.LBB39_6
.LBB39_15:                              @   in Loop: Header=BB39_7 Depth=1
	ldr	r2, [r5, #-32]
	sub	r1, r5, #24
	cmp	r1, r2
	beq	.LBB39_17
@ %bb.16:                               @   in Loop: Header=BB39_7 Depth=1
	ldr	r0, [r5, #-24]
	stmdb	r5, {r2, r6}
	str	r0, [r5]
	b	.LBB39_21
.LBB39_17:                              @   in Loop: Header=BB39_7 Depth=1
	cmp	r6, #0
	beq	.LBB39_5
@ %bb.18:                               @   in Loop: Header=BB39_7 Depth=1
	cmp	r6, #1
	beq	.LBB39_4
@ %bb.19:                               @   in Loop: Header=BB39_7 Depth=1
	mov	r2, r6
	bl	memcpy
	b	.LBB39_5
.LBB39_20:                              @   in Loop: Header=BB39_7 Depth=1
	sub	r1, r7, #16
.LBB39_21:                              @   in Loop: Header=BB39_7 Depth=1
	str	r1, [r5, #-32]
	b	.LBB39_6
.LBB39_22:
	cmp	r5, r0
	beq	.LBB39_26
@ %bb.23:
	ldr	r1, [sp]
	cmp	r1, r9
	beq	.LBB39_29
@ %bb.24:
	stmdb	r5, {r1, r11}
	cmp	r0, #0
	ldr	r1, [r5]
	ldr	r2, [sp, #8]
	str	r2, [r5]
	beq	.LBB39_28
@ %bb.25:
	str	r1, [sp, #8]
	mov	r1, r0
	str	r0, [sp]
	b	.LBB39_35
.LBB39_26:
	ldr	r10, [sp]
	cmp	r10, r9
	beq	.LBB39_29
@ %bb.27:
	strd	r10, r11, [r5, #-8]
	ldr	r1, [sp, #8]
	str	r1, [r0]
.LBB39_28:
	str	r9, [sp]
	mov	r1, r9
	b	.LBB39_35
.LBB39_29:
	sub	r1, r5, #8
	cmp	r1, r8
	mov	r1, r9
	beq	.LBB39_35
@ %bb.30:
	cmp	r11, #0
	beq	.LBB39_34
@ %bb.31:
	cmp	r11, #1
	bne	.LBB39_33
@ %bb.32:
	ldrb	r1, [sp, #8]
	strb	r1, [r0]
	b	.LBB39_34
.LBB39_33:
	mov	r1, r9
	mov	r2, r11
	bl	memcpy
.LBB39_34:
	ldr	r0, [sp, #4]
	mov	r2, #0
	ldr	r1, [r5, #-8]
	str	r0, [r5, #-4]
	strb	r2, [r1, r0]
	ldr	r1, [sp]
.LBB39_35:
	mov	r0, #0
	str	r0, [sp, #4]
	strb	r0, [r1]
	ldr	r0, [sp]
	cmp	r0, r9
	beq	.LBB39_37
@ %bb.36:
	bl	_ZdlPv
.LBB39_37:
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.Lfunc_end39:
	.size	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_, .Lfunc_end39-_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag,"axG",%progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag @ -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag,%function
	.code	32                              @ @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag:
.Lfunc_begin24:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#12
	sub	sp, sp, #12
	mov	r10, r2
	mov	r9, r0
	cmp	r1, #0
	str	r3, [sp, #8]                    @ 4-byte Spill
	beq	.LBB40_4
@ %bb.1:
	cmn	r10, #1
	mov	r4, r10
	bne	.LBB40_5
@ %bb.2:
	ldr	r0, [r1, #8]
	ldr	r3, [r1, #12]
	cmp	r0, r3
	bhs	.LBB40_81
@ %bb.3:
	ldrb	r4, [r0]
	b	.LBB40_5
.LBB40_4:
	mov	r4, r10
.LBB40_5:
	add	r0, r9, #8
	str	r0, [sp, #4]                    @ 4-byte Spill
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	ldr	r7, [sp, #48]
	cmp	r0, #0
	beq	.LBB40_10
@ %bb.6:
	cmn	r7, #1
	mov	r0, r7
	bne	.LBB40_11
@ %bb.7:
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	ldr	r3, [r0, #12]
	ldr	r0, [r0, #8]
	cmp	r0, r3
	bhs	.LBB40_82
@ %bb.8:
	mov	r11, #0
	cmn	r4, #1
	beq	.LBB40_12
.LBB40_9:
	mov	r6, r1
	b	.LBB40_40
.LBB40_10:
	mov	r0, r7
.LBB40_11:
	add	r0, r0, #1
	add	r2, r4, #1
	clz	r0, r0
	clz	r2, r2
	mov	r11, #0
	lsr	r0, r0, #5
	lsr	r2, r2, #5
	cmp	r2, r0
	beq	.LBB40_9
.LBB40_12:
	cmp	r1, #0
	beq	.LBB40_16
@ %bb.13:
	cmn	r10, #1
	bne	.LBB40_16
@ %bb.14:
	ldr	r0, [r1, #8]
	ldr	r3, [r1, #12]
	cmp	r0, r3
	bhs	.LBB40_84
@ %bb.15:
	ldrb	r10, [r0]
.LBB40_16:
	mov	r6, r1
.LBB40_17:
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	strb	r10, [r0]
	ldrd	r0, r1, [r6, #8]
	cmp	r0, r1
	bhs	.LBB40_83
@ %bb.18:
	add	r0, r0, #1
	str	r0, [r6, #8]
.LBB40_19:
	mov	r5, #9
	mvn	r7, #0
.LBB40_20:                              @ =>This Inner Loop Header: Depth=1
	ldrd	r0, r1, [r6, #8]
	cmp	r0, r1
	bhs	.LBB40_35
@ %bb.21:                               @   in Loop: Header=BB40_20 Depth=1
	ldrb	r4, [r0]
.LBB40_22:                              @   in Loop: Header=BB40_20 Depth=1
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	cmp	r0, #0
	beq	.LBB40_26
@ %bb.23:                               @   in Loop: Header=BB40_20 Depth=1
	ldr	r0, [sp, #48]
	cmn	r0, #1
	bne	.LBB40_27
@ %bb.24:                               @   in Loop: Header=BB40_20 Depth=1
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	ldrd	r0, r1, [r0, #8]
	cmp	r0, r1
	bhs	.LBB40_38
@ %bb.25:                               @   in Loop: Header=BB40_20 Depth=1
	ldrb	r0, [r0]
	b	.LBB40_27
.LBB40_26:                              @   in Loop: Header=BB40_20 Depth=1
	ldr	r0, [sp, #48]
.LBB40_27:                              @   in Loop: Header=BB40_20 Depth=1
	add	r0, r0, #1
	add	r1, r4, #1
	clz	r0, r0
	clz	r1, r1
	sub	r11, r5, #8
	lsr	r0, r0, #5
	lsr	r1, r1, #5
	cmp	r1, r0
	beq	.LBB40_39
@ %bb.28:                               @   in Loop: Header=BB40_20 Depth=1
	cmp	r11, #15
	bhs	.LBB40_39
@ %bb.29:                               @   in Loop: Header=BB40_20 Depth=1
	cmp	r6, #0
	beq	.LBB40_32
@ %bb.30:                               @   in Loop: Header=BB40_20 Depth=1
	ldrd	r0, r1, [r6, #8]
	cmp	r0, r1
	bhs	.LBB40_37
@ %bb.31:                               @   in Loop: Header=BB40_20 Depth=1
	ldrb	r0, [r0]
	b	.LBB40_33
.LBB40_32:                              @   in Loop: Header=BB40_20 Depth=1
	mvn	r0, #0
	mov	r6, #0
.LBB40_33:                              @   in Loop: Header=BB40_20 Depth=1
	strb	r0, [r9, r5]
	ldrd	r0, r1, [r6, #8]
	cmp	r0, r1
	bhs	.LBB40_36
@ %bb.34:                               @   in Loop: Header=BB40_20 Depth=1
	add	r0, r0, #1
	str	r0, [r6, #8]
	add	r5, r5, #1
	b	.LBB40_20
.LBB40_35:                              @   in Loop: Header=BB40_20 Depth=1
	ldr	r0, [r6]
	ldr	r1, [r0, #36]
	mov	r0, r6
	blx	r1
	mov	r4, r0
	subs	r0, r0, r7
	moveq	r6, r0
	b	.LBB40_22
.LBB40_36:                              @   in Loop: Header=BB40_20 Depth=1
	ldr	r0, [r6]
	ldr	r1, [r0, #40]
	mov	r0, r6
	blx	r1
	add	r5, r5, #1
	b	.LBB40_20
.LBB40_37:                              @   in Loop: Header=BB40_20 Depth=1
	ldr	r0, [r6]
	ldr	r1, [r0, #36]
	mov	r0, r6
	blx	r1
	subs	r1, r0, r7
	moveq	r6, r1
	b	.LBB40_33
.LBB40_38:                              @   in Loop: Header=BB40_20 Depth=1
	ldr	r8, [sp, #8]                    @ 4-byte Reload
	ldr	r0, [r8]
	ldr	r1, [r0, #36]
	mov	r0, r8
	blx	r1
	subs	r1, r0, r7
	moveq	r8, r1
	str	r8, [sp, #8]                    @ 4-byte Spill
	b	.LBB40_27
.LBB40_39:
	ldr	r7, [sp, #48]
	mvn	r10, #0
.LBB40_40:
	mov	r8, #15
	cmp	r6, #0
	bne	.LBB40_42
.LBB40_41:
	mov	r4, r10
	b	.LBB40_45
.LBB40_42:
	cmn	r10, #1
	bne	.LBB40_41
@ %bb.43:
	ldrd	r0, r1, [r6, #8]
	cmp	r0, r1
	bhs	.LBB40_71
@ %bb.44:
	ldrb	r4, [r0]
.LBB40_45:
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	cmp	r0, #0
	beq	.LBB40_49
@ %bb.46:
	cmn	r7, #1
	bne	.LBB40_49
@ %bb.47:
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	ldrd	r0, r1, [r0, #8]
	cmp	r0, r1
	bhs	.LBB40_73
.LBB40_48:
	cmn	r4, #1
	beq	.LBB40_50
	b	.LBB40_78
.LBB40_49:
	add	r1, r4, #1
	mvn	r0, #0
	clz	r1, r1
	subs	r0, r7, r0
	movwne	r0, #1
	lsr	r1, r1, #5
	teq	r0, r1
	bne	.LBB40_78
.LBB40_50:
	cmp	r11, r8
	bne	.LBB40_54
@ %bb.51:
	add	r0, r8, #1
	cmn	r0, #1
	ble	.LBB40_85
@ %bb.52:
	cmn	r8, #1
	beq	.LBB40_55
@ %bb.53:
	lsl	r1, r8, #1
	cmn	r1, #-2147483647
	mvn	r5, #-2147483648
	lsllo	r5, r8, #1
	cmp	r0, r8, lsl #1
	movhs	r5, r0
	add	r0, r5, #1
	cmn	r0, #1
	bgt	.LBB40_56
	b	.LBB40_79
.LBB40_54:
	ldr	r4, [r9]
	mov	r5, r8
	cmp	r6, #0
	bne	.LBB40_64
	b	.LBB40_67
.LBB40_55:
	mov	r5, #0
	mov	r0, #1
.LBB40_56:
.Ltmp989:
	bl	_Znwj
.Ltmp990:
@ %bb.57:
	ldr	r7, [r9]
	mov	r4, r0
	cmp	r8, #0
	beq	.LBB40_61
@ %bb.58:
	cmp	r8, #1
	bne	.LBB40_60
@ %bb.59:
	ldrb	r0, [r7]
	strb	r0, [r4]
	b	.LBB40_61
.LBB40_60:
	mov	r0, r4
	mov	r1, r7
	mov	r2, r8
	bl	memcpy
.LBB40_61:
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	cmp	r7, r0
	beq	.LBB40_63
@ %bb.62:
	mov	r0, r7
	bl	_ZdlPv
.LBB40_63:
	str	r5, [r9, #8]
	str	r4, [r9]
	ldr	r7, [sp, #48]
	cmp	r6, #0
	beq	.LBB40_67
.LBB40_64:
	cmn	r10, #1
	bne	.LBB40_67
@ %bb.65:
	ldrd	r0, r1, [r6, #8]
	cmp	r0, r1
	bhs	.LBB40_76
@ %bb.66:
	ldrb	r10, [r0]
.LBB40_67:
	strb	r10, [r4, r11]
	ldrd	r0, r1, [r6, #8]
	cmp	r0, r1
	bhs	.LBB40_70
@ %bb.68:
	add	r0, r0, #1
	str	r0, [r6, #8]
.LBB40_69:
	add	r11, r11, #1
	mvn	r10, #0
	mov	r8, r5
	cmp	r6, #0
	bne	.LBB40_42
	b	.LBB40_41
.LBB40_70:
	ldr	r0, [r6]
	ldr	r1, [r0, #40]
.Ltmp995:
	mov	r0, r6
	blx	r1
.Ltmp996:
	b	.LBB40_69
.LBB40_71:
	ldr	r0, [r6]
	ldr	r1, [r0, #36]
.Ltmp983:
	mov	r0, r6
	blx	r1
.Ltmp984:
@ %bb.72:
	mov	r4, r0
	mvn	r0, #0
	subs	r0, r4, r0
	moveq	r6, r0
	b	.LBB40_45
.LBB40_73:
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	ldr	r1, [r0]
	ldr	r1, [r1, #36]
.Ltmp985:
	blx	r1
.Ltmp986:
@ %bb.74:
	cmn	r0, #1
	bne	.LBB40_48
@ %bb.75:
	mov	r0, #0
	cmn	r4, #1
	str	r0, [sp, #8]                    @ 4-byte Spill
	bne	.LBB40_50
	b	.LBB40_78
.LBB40_76:
	ldr	r0, [r6]
	ldr	r1, [r0, #36]
.Ltmp992:
	mov	r0, r6
	blx	r1
.Ltmp993:
@ %bb.77:
	mov	r10, r0
	mvn	r0, #0
	subs	r0, r10, r0
	moveq	r6, r0
	b	.LBB40_67
.LBB40_78:
	ldr	r0, [r9]
	mov	r1, #0
	str	r11, [r9, #4]
	strb	r1, [r0, r11]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB40_79:
.Ltmp987:
	bl	_ZSt17__throw_bad_allocv
.Ltmp988:
@ %bb.80:
.LBB40_81:
	ldr	r0, [r1]
	mov	r4, r1
	ldr	r2, [r0, #36]
	mov	r0, r1
	blx	r2
	mov	r1, r4
	mov	r4, r0
	mvn	r0, #0
	subs	r0, r4, r0
	moveq	r1, r0
	b	.LBB40_5
.LBB40_82:
	ldr	r6, [sp, #8]                    @ 4-byte Reload
	mov	r5, r1
	ldr	r0, [r6]
	ldr	r2, [r0, #36]
	mov	r0, r6
	blx	r2
	mvn	r2, #0
	mov	r1, r5
	subs	r2, r0, r2
	moveq	r6, r2
	str	r6, [sp, #8]                    @ 4-byte Spill
	b	.LBB40_11
.LBB40_83:
	ldr	r0, [r6]
	ldr	r1, [r0, #40]
	mov	r0, r6
	blx	r1
	b	.LBB40_19
.LBB40_84:
	ldr	r0, [r1]
	mov	r4, r1
	ldr	r2, [r0, #36]
	mov	r0, r1
	blx	r2
	mov	r10, r0
	mvn	r0, #0
	subs	r6, r10, r0
	movne	r6, r4
	b	.LBB40_17
.LBB40_85:
.Ltmp998:
	ldr	r0, .LCPI40_0
.LPC40_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp999:
@ %bb.86:
.LBB40_87:
.Ltmp994:
	b	.LBB40_91
.LBB40_88:
.Ltmp997:
	b	.LBB40_91
.LBB40_89:
.Ltmp991:
	b	.LBB40_91
.LBB40_90:
.Ltmp1000:
.LBB40_91:
	ldr	r0, [r9]
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB40_93
@ %bb.92:
	bl	_ZdlPv
.LBB40_93:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.94:
.LCPI40_0:
	.long	.L.str.52-(.LPC40_0+8)
.Lfunc_end40:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag, .Lfunc_end40-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructISt19istreambuf_iteratorIcS2_EEEvT_S8_St18input_iterator_tag
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table40:
.Lexception24:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end24-.Lcst_begin24
.Lcst_begin24:
	.uleb128 .Lfunc_begin24-.Lfunc_begin24  @ >> Call Site 1 <<
	.uleb128 .Ltmp989-.Lfunc_begin24        @   Call between .Lfunc_begin24 and .Ltmp989
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp989-.Lfunc_begin24        @ >> Call Site 2 <<
	.uleb128 .Ltmp990-.Ltmp989              @   Call between .Ltmp989 and .Ltmp990
	.uleb128 .Ltmp991-.Lfunc_begin24        @     jumps to .Ltmp991
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp990-.Lfunc_begin24        @ >> Call Site 3 <<
	.uleb128 .Ltmp995-.Ltmp990              @   Call between .Ltmp990 and .Ltmp995
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp995-.Lfunc_begin24        @ >> Call Site 4 <<
	.uleb128 .Ltmp986-.Ltmp995              @   Call between .Ltmp995 and .Ltmp986
	.uleb128 .Ltmp997-.Lfunc_begin24        @     jumps to .Ltmp997
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp992-.Lfunc_begin24        @ >> Call Site 5 <<
	.uleb128 .Ltmp993-.Ltmp992              @   Call between .Ltmp992 and .Ltmp993
	.uleb128 .Ltmp994-.Lfunc_begin24        @     jumps to .Ltmp994
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp987-.Lfunc_begin24        @ >> Call Site 6 <<
	.uleb128 .Ltmp988-.Ltmp987              @   Call between .Ltmp987 and .Ltmp988
	.uleb128 .Ltmp1000-.Lfunc_begin24       @     jumps to .Ltmp1000
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp988-.Lfunc_begin24        @ >> Call Site 7 <<
	.uleb128 .Ltmp998-.Ltmp988              @   Call between .Ltmp988 and .Ltmp998
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp998-.Lfunc_begin24        @ >> Call Site 8 <<
	.uleb128 .Ltmp999-.Ltmp998              @   Call between .Ltmp998 and .Ltmp999
	.uleb128 .Ltmp1000-.Lfunc_begin24       @     jumps to .Ltmp1000
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp999-.Lfunc_begin24        @ >> Call Site 9 <<
	.uleb128 .Lfunc_end40-.Ltmp999          @   Call between .Ltmp999 and .Lfunc_end40
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end24:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,"axG",%progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,comdat
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_ @ -- Begin function _ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.p2align	2
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,%function
	.code	32                              @ @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#20
	sub	sp, sp, #20
	mov	r4, r0
	ldr	r8, [r0]
	ldr	r0, [r0, #4]
	str	r0, [sp, #16]                   @ 4-byte Spill
	sub	r0, r0, r8
	cmn	r0, #-2147483640
	beq	.LBB41_25
@ %bb.1:
	mov	r10, r1
	movw	r1, #43691
	asr	r0, r0, #3
	movt	r1, #43690
	mul	r0, r0, r1
	movw	r7, #21845
	mov	r11, r2
	movt	r7, #1365
	mov	r3, r7
	cmp	r0, #1
	mov	r2, r0
	movls	r2, #1
	add	r0, r2, r0
	cmp	r0, r7
	movlo	r3, r0
	cmp	r0, r2
	sub	r0, r10, r8
	movlo	r3, r7
	cmp	r3, #0
	str	r3, [sp, #4]                    @ 4-byte Spill
	asr	r0, r0, #3
	mul	r6, r0, r1
	beq	.LBB41_3
@ %bb.2:
	add	r0, r3, r3, lsl #1
	lsl	r0, r0, #3
	bl	_Znwj
	mov	r2, r0
	b	.LBB41_4
.LBB41_3:
	mov	r2, #0
.LBB41_4:
	add	r1, r6, r6, lsl #1
	mov	r7, r11
	str	r4, [sp, #8]                    @ 4-byte Spill
	add	r6, r2, r1, lsl #3
	str	r2, [sp, #12]                   @ 4-byte Spill
	add	r0, r6, #8
	str	r0, [r2, r1, lsl #3]
	ldr	r1, [r7], #8
	cmp	r1, r7
	beq	.LBB41_6
@ %bb.5:
	ldrd	r4, r5, [r11, #4]
	str	r1, [r6]
	str	r5, [r0]
	b	.LBB41_7
.LBB41_6:
	ldr	r4, [r11, #4]
	add	r2, r4, #1
	bl	memcpy
.LBB41_7:
	mov	r9, #0
	stm	r11, {r7, r9}
	cmp	r8, r10
	strb	r9, [r11, #8]
	ldr	r11, [sp, #12]                  @ 4-byte Reload
	str	r4, [r6, #4]
	mov	r4, r11
	beq	.LBB41_14
@ %bb.8:
	mov	r4, #0
	b	.LBB41_11
.LBB41_9:                               @   in Loop: Header=BB41_11 Depth=1
	ldr	r5, [r2, #4]
	ldr	r0, [r7]
	str	r1, [r6]
	str	r0, [r6, #8]
.LBB41_10:                              @   in Loop: Header=BB41_11 Depth=1
	mov	r0, r8
	strb	r9, [r7]
	str	r7, [r0, r4]!
	add	r4, r4, #24
	str	r5, [r6, #4]
	str	r9, [r0, #4]
	add	r0, r8, r4
	cmp	r0, r10
	beq	.LBB41_13
.LBB41_11:                              @ =>This Inner Loop Header: Depth=1
	mov	r2, r8
	add	r6, r11, r4
	ldr	r1, [r2, r4]!
	add	r0, r6, #8
	add	r7, r2, #8
	add	r2, r8, r4
	cmp	r7, r1
	str	r0, [r11, r4]
	bne	.LBB41_9
@ %bb.12:                               @   in Loop: Header=BB41_11 Depth=1
	ldr	r5, [r2, #4]
	add	r2, r5, #1
	bl	memcpy
	b	.LBB41_10
.LBB41_13:
	add	r4, r11, r4
.LBB41_14:
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	cmp	r0, r10
	beq	.LBB41_21
@ %bb.15:
	mov	r9, #0
	mov	r7, #0
	b	.LBB41_18
.LBB41_16:                              @   in Loop: Header=BB41_18 Depth=1
	ldr	r5, [r2, #4]
	ldr	r0, [r11]
	str	r1, [r6, #24]
	str	r0, [r6, #32]
.LBB41_17:                              @   in Loop: Header=BB41_18 Depth=1
	mov	r0, r10
	str	r11, [r0, r7]!
	add	r7, r7, #24
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	str	r9, [r0, #4]
	add	r0, r10, r7
	cmp	r0, r1
	str	r5, [r6, #28]
	strb	r9, [r11]
	beq	.LBB41_20
.LBB41_18:                              @ =>This Inner Loop Header: Depth=1
	mov	r2, r10
	add	r6, r4, r7
	ldr	r1, [r2, r7]!
	add	r0, r6, #32
	add	r11, r2, #8
	add	r2, r10, r7
	cmp	r11, r1
	str	r0, [r6, #24]
	bne	.LBB41_16
@ %bb.19:                               @   in Loop: Header=BB41_18 Depth=1
	ldr	r5, [r2, #4]
	add	r2, r5, #1
	bl	memcpy
	b	.LBB41_17
.LBB41_20:
	add	r0, r4, r7
	ldr	r11, [sp, #12]                  @ 4-byte Reload
	add	r4, r0, #24
	b	.LBB41_22
.LBB41_21:
	add	r4, r4, #24
.LBB41_22:
	ldr	r5, [sp, #4]                    @ 4-byte Reload
	cmp	r8, #0
	beq	.LBB41_24
@ %bb.23:
	mov	r0, r8
	bl	_ZdlPv
.LBB41_24:
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	add	r0, r5, r5, lsl #1
	add	r0, r11, r0, lsl #3
	str	r11, [r1]
	str	r4, [r1, #4]
	str	r0, [r1, #8]
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB41_25:
	ldr	r0, .LCPI41_0
.LPC41_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.26:
.LCPI41_0:
	.long	.L.str.61-(.LPC41_0+8)
.Lfunc_end41:
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_, .Lfunc_end41-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.fnend
                                        @ -- End function
	.section	.text._ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE,"axG",%progbits,_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE,comdat
	.weak	_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE @ -- Begin function _ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE
	.p2align	2
	.type	_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE,%function
	.code	32                              @ @_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE
_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE:
.Lfunc_begin25:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#236
	sub	sp, sp, #236
	add	r9, sp, #36
	mov	r4, r0
	mov	r6, r1
	mov	r0, r9
	bl	_ZNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEC1Ev
	ldr	r0, [sp, #36]
	ldrb	r1, [r6, #4]
	strb	r1, [sp, #12]
	ldr	r0, [r0, #-12]
	str	r4, [sp, #8]                    @ 4-byte Spill
	add	r0, r9, r0
	ldr	r0, [r0, #8]
	cmp	r0, #0
	beq	.LBB42_2
@ %bb.1:
.Ltmp1001:
	add	r0, sp, #36
	add	r1, sp, #12
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp1002:
	b	.LBB42_3
.LBB42_2:
.Ltmp1003:
	add	r0, sp, #36
	bl	_ZNSo3putEc
.Ltmp1004:
.LBB42_3:
	ldr	r0, [r6]
	ldr	r5, [r0, #4]
	cmp	r5, #0
	beq	.LBB42_13
@ %bb.4:
	ldr	r8, [r0]
	add	r7, r9, #8
	add	r11, sp, #36
	add	r10, sp, #12
	b	.LBB42_7
.LBB42_5:                               @   in Loop: Header=BB42_7 Depth=1
.Ltmp1011:
	mov	r0, r11
	mov	r1, r4
	bl	_ZNSo3putEc
.Ltmp1012:
.LBB42_6:                               @   in Loop: Header=BB42_7 Depth=1
	subs	r5, r5, #1
	add	r8, r8, #1
	beq	.LBB42_13
.LBB42_7:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r0, [r6, #4]
	ldrb	r4, [r8]
	ldrb	r1, [r6, #5]
	cmp	r4, r0
	cmpne	r4, r1
	bne	.LBB42_11
@ %bb.8:                                @   in Loop: Header=BB42_7 Depth=1
	ldr	r0, [sp, #36]
	strb	r1, [sp, #12]
	ldr	r0, [r0, #-12]
	ldr	r0, [r7, r0]
	cmp	r0, #0
	beq	.LBB42_10
@ %bb.9:                                @   in Loop: Header=BB42_7 Depth=1
.Ltmp1005:
	mov	r0, r11
	mov	r1, r10
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp1006:
	b	.LBB42_11
.LBB42_10:                              @   in Loop: Header=BB42_7 Depth=1
.Ltmp1007:
	mov	r0, r11
	bl	_ZNSo3putEc
.Ltmp1008:
.LBB42_11:                              @   in Loop: Header=BB42_7 Depth=1
	ldr	r0, [sp, #36]
	strb	r4, [sp, #12]
	ldr	r0, [r0, #-12]
	ldr	r0, [r7, r0]
	cmp	r0, #0
	beq	.LBB42_5
@ %bb.12:                               @   in Loop: Header=BB42_7 Depth=1
.Ltmp1009:
	mov	r0, r11
	mov	r1, r10
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp1010:
	b	.LBB42_6
.LBB42_13:
	ldr	r0, [sp, #36]
	ldrb	r1, [r6, #4]
	strb	r1, [sp, #12]
	ldr	r0, [r0, #-12]
	add	r0, r9, r0
	ldr	r0, [r0, #8]
	cmp	r0, #0
	beq	.LBB42_15
@ %bb.14:
.Ltmp1014:
	add	r0, sp, #36
	add	r1, sp, #12
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp1015:
	b	.LBB42_16
.LBB42_15:
.Ltmp1016:
	add	r0, sp, #36
	bl	_ZNSo3putEc
.Ltmp1017:
.LBB42_16:
	mov	r0, #0
	ldr	r1, [sp, #60]
	strb	r0, [sp, #20]
	str	r0, [sp, #16]
	add	r0, sp, #12
	add	r5, r0, #8
	ldr	r0, [sp, #52]
	str	r5, [sp, #12]
	cmp	r1, r0
	movhi	r0, r1
	cmp	r1, #0
	cmpne	r0, #0
	bne	.LBB42_18
@ %bb.17:
.Ltmp1021:
	add	r1, r9, #40
	add	r0, sp, #12
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
.Ltmp1022:
	b	.LBB42_19
.LBB42_18:
	ldr	r3, [sp, #56]
	sub	r0, r0, r3
.Ltmp1019:
	str	r0, [sp]
	add	r0, sp, #12
	mov	r1, #0
	mov	r2, #0
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp1020:
.LBB42_19:
	ldr	r1, [sp, #12]
	ldr	r2, [sp, #16]
.Ltmp1024:
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp1025:
@ %bb.20:
	mov	r4, r0
	ldr	r0, [sp, #12]
	cmp	r0, r5
	beq	.LBB42_22
@ %bb.21:
	bl	_ZdlPv
.LBB42_22:
	ldr	r0, .LCPI42_0
.LPC42_0:
	ldr	r0, [pc, r0]
	ldr	r1, [r0]
	str	r1, [sp, #36]
	ldr	r0, [r0, #12]
	ldr	r1, [r1, #-12]
	str	r0, [r9, r1]
	add	r1, r9, #48
	ldr	r0, .LCPI42_1
.LPC42_1:
	ldr	r0, [pc, r0]
	add	r0, r0, #8
	str	r0, [sp, #40]
	ldr	r0, [sp, #76]
	cmp	r0, r1
	beq	.LBB42_24
@ %bb.23:
	bl	_ZdlPv
.LBB42_24:
	ldr	r0, .LCPI42_2
.LPC42_2:
	ldr	r0, [pc, r0]
	add	r0, r0, #8
	str	r0, [sp, #40]
	add	r0, r9, #32
	bl	_ZNSt6localeD1Ev
	add	r0, r9, #64
	bl	_ZNSt8ios_baseD2Ev
	mov	r0, r4
	add	sp, sp, #236
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB42_25:
.Ltmp1026:
	b	.LBB42_27
.LBB42_26:
.Ltmp1023:
.LBB42_27:
	ldr	r0, [sp, #12]
	cmp	r0, r5
	beq	.LBB42_31
@ %bb.28:
	bl	_ZdlPv
	b	.LBB42_31
.LBB42_29:
.Ltmp1018:
	b	.LBB42_31
.LBB42_30:
.Ltmp1013:
.LBB42_31:
	add	r0, sp, #36
	bl	_ZNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEED1Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.32:
.LCPI42_0:
.Ltmp1049:
	.long	_ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE(GOT_PREL)-((.LPC42_0+8)-.Ltmp1049)
.LCPI42_1:
.Ltmp1050:
	.long	_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE(GOT_PREL)-((.LPC42_1+8)-.Ltmp1050)
.LCPI42_2:
.Ltmp1051:
	.long	_ZTVSt15basic_streambufIcSt11char_traitsIcEE(GOT_PREL)-((.LPC42_2+8)-.Ltmp1051)
.Lfunc_end42:
	.size	_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE, .Lfunc_end42-_ZNSt8__detaillsIcSt11char_traitsIcERKNSt7__cxx1112basic_stringIcS2_SaIcEEEEERSt13basic_ostreamIT_T0_ESD_RKNS_14_Quoted_stringIT1_SA_EE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table42:
.Lexception25:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end25-.Lcst_begin25
.Lcst_begin25:
	.uleb128 .Lfunc_begin25-.Lfunc_begin25  @ >> Call Site 1 <<
	.uleb128 .Ltmp1001-.Lfunc_begin25       @   Call between .Lfunc_begin25 and .Ltmp1001
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp1001-.Lfunc_begin25       @ >> Call Site 2 <<
	.uleb128 .Ltmp1004-.Ltmp1001            @   Call between .Ltmp1001 and .Ltmp1004
	.uleb128 .Ltmp1018-.Lfunc_begin25       @     jumps to .Ltmp1018
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp1011-.Lfunc_begin25       @ >> Call Site 3 <<
	.uleb128 .Ltmp1010-.Ltmp1011            @   Call between .Ltmp1011 and .Ltmp1010
	.uleb128 .Ltmp1013-.Lfunc_begin25       @     jumps to .Ltmp1013
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp1014-.Lfunc_begin25       @ >> Call Site 4 <<
	.uleb128 .Ltmp1017-.Ltmp1014            @   Call between .Ltmp1014 and .Ltmp1017
	.uleb128 .Ltmp1018-.Lfunc_begin25       @     jumps to .Ltmp1018
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp1021-.Lfunc_begin25       @ >> Call Site 5 <<
	.uleb128 .Ltmp1020-.Ltmp1021            @   Call between .Ltmp1021 and .Ltmp1020
	.uleb128 .Ltmp1023-.Lfunc_begin25       @     jumps to .Ltmp1023
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp1024-.Lfunc_begin25       @ >> Call Site 6 <<
	.uleb128 .Ltmp1025-.Ltmp1024            @   Call between .Ltmp1024 and .Ltmp1025
	.uleb128 .Ltmp1026-.Lfunc_begin25       @     jumps to .Ltmp1026
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp1025-.Lfunc_begin25       @ >> Call Site 7 <<
	.uleb128 .Lfunc_end42-.Ltmp1025         @   Call between .Ltmp1025 and .Lfunc_end42
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end25:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_,"axG",%progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_ @ -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_,%function
	.code	32                              @ @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	cmp	r0, r1
	beq	.LBB43_12
@ %bb.1:
	ldr	r8, [r0]
	mov	r7, r0
	mov	r4, r0
	ldr	r0, [r7, #8]!
	ldr	r5, [r1, #4]
	cmp	r8, r7
	movweq	r0, #15
	cmp	r5, r0
	bls	.LBB43_7
@ %bb.2:
	cmn	r5, #1
	ble	.LBB43_14
@ %bb.3:
	lsl	r2, r0, #1
	mvn	r6, #-2147483648
	cmn	r2, #-2147483647
	lsllo	r6, r0, #1
	cmp	r5, r0, lsl #1
	movhs	r6, r5
	add	r0, r6, #1
	cmn	r0, #1
	ble	.LBB43_13
@ %bb.4:
	mov	r9, r1
	bl	_Znwj
	cmp	r8, r7
	beq	.LBB43_6
@ %bb.5:
	mov	r7, r0
	mov	r0, r8
	bl	_ZdlPv
	mov	r0, r7
.LBB43_6:
	str	r6, [r4, #8]
	mov	r1, r9
	str	r0, [r4]
	b	.LBB43_8
.LBB43_7:
	cmp	r5, #0
	mov	r0, r8
	beq	.LBB43_11
.LBB43_8:
	ldr	r1, [r1]
	cmp	r5, #1
	bne	.LBB43_10
@ %bb.9:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB43_11
.LBB43_10:
	mov	r2, r5
	bl	memcpy
.LBB43_11:
	ldr	r0, [r4]
	mov	r1, #0
	str	r5, [r4, #4]
	strb	r1, [r0, r5]
.LBB43_12:
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB43_13:
	bl	_ZSt17__throw_bad_allocv
.LBB43_14:
	ldr	r0, .LCPI43_0
.LPC43_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.15:
.LCPI43_0:
	.long	.L.str.52-(.LPC43_0+8)
.Lfunc_end43:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_, .Lfunc_end43-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"lasm_folders"
	.size	.L.str, 13

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"a/b/../c/d"
	.size	.L.str.1, 11

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"\n"
	.size	.L.str.2, 2

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"x/../y"
	.size	.L.str.3, 7

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"one.txt"
	.size	.L.str.4, 8

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"hello"
	.size	.L.str.5, 6

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"a/two.txt"
	.size	.L.str.6, 10

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"twotwo"
	.size	.L.str.7, 7

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"a/c/three"
	.size	.L.str.8, 10

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"link"
	.size	.L.str.10, 5

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"a"
	.size	.L.str.11, 2

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"way"
	.size	.L.str.12, 4

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"nowhere"
	.size	.L.str.13, 8

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"broken"
	.size	.L.str.14, 7

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"a/same"
	.size	.L.str.15, 7

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"."
	.size	.L.str.16, 2

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"-- following"
	.size	.L.str.17, 13

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.18, 13

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"%ju %ju %d %d %d\n"
	.size	.L.str.19, 18

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"way/two.txt"
	.size	.L.str.20, 12

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"a/c/d"
	.size	.L.str.21, 6

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"way/."
	.size	.L.str.22, 6

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"none"
	.size	.L.str.23, 5

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"way/c/../same"
	.size	.L.str.24, 14

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"way/c/../new/./x"
	.size	.L.str.25, 17

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"a/c"
	.size	.L.str.26, 4

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"size of a folder"
	.size	.L.str.27, 17

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"size of nothing"
	.size	.L.str.28, 16

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"one.txt/x"
	.size	.L.str.29, 10

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"folder in a file"
	.size	.L.str.30, 17

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"remove full"
	.size	.L.str.31, 12

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"open nothing"
	.size	.L.str.32, 13

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"read no link"
	.size	.L.str.33, 13

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"copy.txt"
	.size	.L.str.34, 9

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"flat"
	.size	.L.str.35, 5

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"deep"
	.size	.L.str.36, 5

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"deep/link"
	.size	.L.str.37, 10

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"deep/c"
	.size	.L.str.38, 7

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	"-- flat"
	.size	.L.str.39, 8

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"-- deep"
	.size	.L.str.40, 8

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"flat/moved"
	.size	.L.str.41, 11

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"%zu %s %s\n"
	.size	.L.str.42, 11

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"flat/same"
	.size	.L.str.43, 10

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"%o\n"
	.size	.L.str.44, 4

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"d"
	.size	.L.str.45, 2

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	"b"
	.size	.L.str.46, 2

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	" "
	.size	.L.str.47, 2

	.type	.L.str.48,%object               @ @.str.48
.L.str.48:
	.asciz	"/"
	.size	.L.str.48, 2

	.type	.L.str.49,%object               @ @.str.49
.L.str.49:
	.asciz	"a//b/../c.tar.gz"
	.size	.L.str.49, 17

	.type	.L.str.50,%object               @ @.str.50
.L.str.50:
	.asciz	"/x/y"
	.size	.L.str.50, 5

	.type	.L.str.51,%object               @ @.str.51
.L.str.51:
	.asciz	"/x/z/w"
	.size	.L.str.51, 7

	.type	.L.str.52,%object               @ @.str.52
.L.str.52:
	.asciz	"basic_string::_M_create"
	.size	.L.str.52, 24

	.type	.L.str.53,%object               @ @.str.53
.L.str.53:
	.asciz	"basic_string: construction from null is not valid"
	.size	.L.str.53, 50

	.type	.L.str.54,%object               @ @.str.54
.L.str.54:
	.asciz	" link"
	.size	.L.str.54, 6

	.type	.L.str.55,%object               @ @.str.55
	.section	.rodata.str1.8,"aMS",%progbits,1
	.p2align	3, 0x0
.L.str.55:
	.asciz	" folder"
	.size	.L.str.55, 8

	.type	.L.str.56,%object               @ @.str.56
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.56:
	.asciz	" file "
	.size	.L.str.56, 7

	.type	.L.str.58,%object               @ @.str.58
.L.str.58:
	.asciz	"basic_string::_M_replace"
	.size	.L.str.58, 25

	.type	.L.str.60,%object               @ @.str.60
.L.str.60:
	.asciz	"basic_string::append"
	.size	.L.str.60, 21

	.type	.L__const._ZNSt8__detail18__to_chars_10_implIyEEvPcjT_.__digits,%object @ @__const._ZNSt8__detail18__to_chars_10_implIyEEvPcjT_.__digits
.L__const._ZNSt8__detail18__to_chars_10_implIyEEvPcjT_.__digits:
	.asciz	"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.size	.L__const._ZNSt8__detail18__to_chars_10_implIyEEvPcjT_.__digits, 201

	.type	.L.str.61,%object               @ @.str.61
.L.str.61:
	.asciz	"vector::_M_realloc_insert"
	.size	.L.str.61, 26

	.type	.L.str.62,%object               @ @.str.62
.L.str.62:
	.asciz	"%s: %d %s\n"
	.size	.L.str.62, 11

	.type	.L.str.63,%object               @ @.str.63
.L.str.63:
	.asciz	"ok"
	.size	.L.str.63, 3

	.type	.L.str.64,%object               @ @.str.64
.L.str.64:
	.asciz	"nothing thrown"
	.size	.L.str.64, 15

	.type	.L.str.65,%object               @ @.str.65
.L.str.65:
	.asciz	"%s | %s | %s | %d\n"
	.size	.L.str.65, 19

	.type	.L.str.66,%object               @ @.str.66
.L.str.66:
	.asciz	"other"
	.size	.L.str.66, 6

	.type	.L.str.67,%object               @ @.str.67
.L.str.67:
	.asciz	"no/where"
	.size	.L.str.67, 9

	.section	".linker-options","e",%llvm_linker_options
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym __cxa_end_cleanup
	.addrsig_sym _ZSt4cout
	.addrsig_sym _ZTINSt10filesystem7__cxx1116filesystem_errorE
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

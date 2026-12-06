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
	.file	"older_locales.cpp"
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
	.pad	#868
	sub	sp, sp, #868
	ldr	r4, .LCPI0_43
.LPC0_0:
	ldr	r4, [pc, r4]
	ldr	r0, [r4]
	ldr	r6, [r0, #-12]
	add	r0, sp, #680
	bl	_ZNSt6localeC1Ev
.Ltmp0:
	mov	r0, #12
	bl	_Znwj
.Ltmp1:
@ %bb.1:
	ldr	r1, .LCPI0_44
	mov	r5, r0
	mov	r0, #0
.LPC0_1:
	ldr	r1, [pc, r1]
	str	r0, [r5, #4]
	add	r1, r1, #8
	str	r1, [r5]
	str	r0, [r5, #8]
.Ltmp2:
	mov	r0, r5
	mov	r1, #0
	bl	_ZNSt8numpunctIcE22_M_initialize_numpunctEP15__locale_struct
.Ltmp3:
@ %bb.2:
	ldr	r0, .LCPI0_45
.LPC0_2:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r5]
.Ltmp5:
	add	r0, sp, #252
	add	r1, sp, #680
	mov	r2, r5
	bl	_ZNSt6localeC2I1PIcEEERKS_PT_
.Ltmp6:
@ %bb.3:
.Ltmp8:
	add	r1, r4, r6
	add	r0, sp, #864
	add	r2, sp, #252
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5imbueERKSt6locale
.Ltmp9:
@ %bb.4:
	add	r0, sp, #864
	bl	_ZNSt6localeD1Ev
	add	r0, sp, #252
	bl	_ZNSt6localeD1Ev
	add	r0, sp, #680
	bl	_ZNSt6localeD1Ev
	ldr	r0, [r4]
	movw	r3, #54919
	movt	r3, #16690
	mov	r2, #-2147483648
	ldr	r0, [r0, #-12]
	add	r0, r4, r0
	ldr	r1, [r0, #12]
	orr	r1, r1, #1
	str	r1, [r0, #12]
	mov	r0, r4
	bl	_ZNSo9_M_insertIdEERSoT_
	mov	r1, #32
	strb	r1, [sp, #252]
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r1, r0, r1
	ldr	r1, [r1, #8]
	cmp	r1, #0
	beq	.LBB0_6
@ %bb.5:
	add	r1, sp, #252
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	b	.LBB0_7
.LBB0_6:
	mov	r1, #32
	mov	r5, r0
	bl	_ZNSo3putEc
	mov	r0, r5
.LBB0_7:
	mov	r1, #1
	bl	_ZNSo9_M_insertIbEERSoT_
	mov	r1, #32
	strb	r1, [sp, #252]
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r1, r0, r1
	ldr	r1, [r1, #8]
	cmp	r1, #0
	beq	.LBB0_9
@ %bb.8:
	add	r1, sp, #252
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	b	.LBB0_10
.LBB0_9:
	mov	r1, #32
	mov	r5, r0
	bl	_ZNSo3putEc
	mov	r0, r5
.LBB0_10:
	movw	r1, #46143
	movt	r1, #150
	bl	_ZNSolsEi
	mov	r1, #10
	strb	r1, [sp, #252]
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r1, r0, r1
	ldr	r1, [r1, #8]
	cmp	r1, #0
	beq	.LBB0_12
@ %bb.11:
	add	r1, sp, #252
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	b	.LBB0_13
.LBB0_12:
	mov	r1, #10
	bl	_ZNSo3putEc
.LBB0_13:
.Ltmp11:
	mov	r0, #30
	bl	_Znwj
.Ltmp12:
@ %bb.14:
	mov	r5, r0
	mov	r8, #17
	mov	r7, #0
	str	r8, [r5, #4]
	str	r7, [r5, #8]
	add	r6, r0, #12
	ldr	r1, .LCPI0_46
	mov	r2, #17
	mov	r0, r6
.LPC0_3:
	add	r1, pc, r1
	bl	memcpy
	ldr	r9, .LCPI0_47
.LPC0_4:
	ldr	r9, [pc, r9]
	cmp	r5, r9
	bne	.LBB0_132
.LBB0_15:
	str	r6, [sp, #252]
.Ltmp14:
	add	r5, sp, #680
	add	r1, sp, #252
	mov	r2, #8
	mov	r0, r5
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKSsSt13_Ios_Openmode
.Ltmp15:
@ %bb.16:
	ldr	r1, [sp, #252]
	sub	r0, r1, #12
	cmp	r0, r9
	bne	.LBB0_133
.LBB0_17:
	ldr	r0, [sp, #680]
	ldr	r6, [r0, #-12]
	ldr	r0, [r4]
	ldr	r0, [r0, #-12]
	add	r0, r4, r0
	add	r4, sp, #252
	add	r1, r0, #108
	mov	r0, r4
	bl	_ZNSt6localeC1ERKS_
	add	r1, r5, r6
.Ltmp17:
	add	r0, sp, #676
	mov	r2, r4
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5imbueERKSt6locale
.Ltmp18:
@ %bb.18:
	add	r0, sp, #676
	bl	_ZNSt6localeD1Ev
	add	r0, sp, #252
	bl	_ZNSt6localeD1Ev
.Ltmp20:
	add	r4, sp, #680
	add	r1, sp, #672
	mov	r0, r4
	bl	_ZNSi10_M_extractIlEERSiRT_
.Ltmp21:
@ %bb.19:
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r1, r0, r1
	ldr	r2, [r1, #12]
	orr	r2, r2, #1
	str	r2, [r1, #12]
.Ltmp22:
	add	lr, sp, #512
	add	r1, lr, #159
	bl	_ZNSi10_M_extractIbEERSiRT_
.Ltmp23:
@ %bb.20:
.Ltmp24:
	add	r1, sp, #656
	bl	_ZNSi10_M_extractIdEERSiRT_
.Ltmp25:
@ %bb.21:
	ldr	r1, [sp, #672]
.Ltmp26:
	ldr	r6, .LCPI0_6
.LPC0_6:
	ldr	r6, [pc, r6]
	mov	r0, r6
	bl	_ZNSo9_M_insertIlEERSoT_
.Ltmp27:
@ %bb.22:
	ldrb	r1, [sp, #671]
.Ltmp28:
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp29:
@ %bb.23:
	ldr	r2, [sp, #656]
	ldr	r3, [sp, #660]
.Ltmp30:
	bl	_ZNSo9_M_insertIdEERSoT_
.Ltmp31:
@ %bb.24:
	ldr	r1, [sp, #680]
	ldr	r1, [r1, #-12]
	add	r1, r4, r1
	ldr	r1, [r1, #20]
	ands	r1, r1, #5
	movwne	r1, #1
.Ltmp32:
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp33:
@ %bb.25:
	mov	r1, #10
	strb	r1, [sp, #252]
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r1, r0, r1
	ldr	r1, [r1, #8]
	cmp	r1, #0
	beq	.LBB0_27
@ %bb.26:
.Ltmp34:
	add	r1, sp, #252
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp35:
	b	.LBB0_28
.LBB0_27:
.Ltmp36:
	mov	r1, #10
	bl	_ZNSo3putEc
.Ltmp37:
.LBB0_28:
.Ltmp39:
	add	r5, sp, #472
	mov	r0, r5
	bl	_ZNSt19basic_ostringstreamIwSt11char_traitsIwESaIwEEC1Ev
.Ltmp40:
@ %bb.29:
	ldr	r0, [sp, #472]
	ldr	r4, [r0, #-12]
	add	r0, sp, #24
	bl	_ZNSt6localeC1Ev
.Ltmp42:
	mov	r0, #12
	bl	_Znwj
.Ltmp43:
@ %bb.30:
	ldr	r1, .LCPI0_7
	mov	r7, r0
	mov	r0, #0
.LPC0_7:
	ldr	r1, [pc, r1]
	str	r0, [r7, #4]
	add	r1, r1, #8
	str	r1, [r7]
	str	r0, [r7, #8]
.Ltmp44:
	mov	r0, r7
	mov	r1, #0
	bl	_ZNSt8numpunctIwE22_M_initialize_numpunctEP15__locale_struct
.Ltmp45:
@ %bb.31:
	ldr	r0, .LCPI0_8
.LPC0_8:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r7]
.Ltmp47:
	add	r0, sp, #252
	add	r1, sp, #24
	mov	r2, r7
	bl	_ZNSt6localeC2I1PIwEEERKS_PT_
.Ltmp48:
@ %bb.32:
.Ltmp50:
	add	r1, r5, r4
	add	r0, sp, #468
	add	r2, sp, #252
	bl	_ZNSt9basic_iosIwSt11char_traitsIwEE5imbueERKSt6locale
.Ltmp51:
@ %bb.33:
	add	r0, sp, #468
	bl	_ZNSt6localeD1Ev
	add	r0, sp, #252
	bl	_ZNSt6localeD1Ev
	add	r0, sp, #24
	bl	_ZNSt6localeD1Ev
.Ltmp53:
	add	r5, sp, #472
	movw	r1, #16960
	movt	r1, #15
	mov	r0, r5
	bl	_ZNSt13basic_ostreamIwSt11char_traitsIwEElsEi
.Ltmp54:
@ %bb.34:
.Ltmp55:
	ldr	r1, .LCPI0_9
	mov	r2, #1
	mov	r4, r0
.LPC0_9:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIwSt11char_traitsIwEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp56:
@ %bb.35:
.Ltmp57:
	movw	r3, #0
	mov	r0, r4
	movt	r3, #16394
	mov	r2, #0
	bl	_ZNSt13basic_ostreamIwSt11char_traitsIwEE9_M_insertIdEERS2_T_
.Ltmp58:
@ %bb.36:
.Ltmp60:
	add	r1, r5, #4
	add	r0, sp, #464
	bl	_ZNKSt15basic_stringbufIwSt11char_traitsIwESaIwEE3strEv
.Ltmp61:
@ %bb.37:
	ldr	r4, [sp, #464]
	ldr	r0, [r4, #-4]
	cmp	r0, #0
	bmi	.LBB0_44
@ %bb.38:
	ldr	r1, [r4, #-12]
	cmp	r1, #0
	beq	.LBB0_44
@ %bb.39:
	ldr	r1, .LCPI0_10
.LPC0_10:
	ldr	r1, [pc, r1]
	ldrb	r1, [r1]
	cmp	r1, #0
	beq	.LBB0_41
@ %bb.40:
	cmp	r0, #1
	bge	.LBB0_42
	b	.LBB0_43
.LBB0_41:
	ldr	r0, [r4, #-4]
	dmb	ish
	cmp	r0, #1
	blt	.LBB0_43
.LBB0_42:
.Ltmp63:
	add	r0, sp, #464
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	bl	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
.Ltmp64:
.LBB0_43:
	ldr	r4, [sp, #464]
	mvn	r0, #0
	str	r0, [r4, #-4]
.LBB0_44:
	ldr	r0, [r4, #-4]
	mov	r1, r4
	cmp	r0, #0
	bmi	.LBB0_51
@ %bb.45:
	ldr	r1, [r4, #-12]
	cmp	r1, #0
	mov	r1, r4
	beq	.LBB0_51
@ %bb.46:
	ldr	r1, .LCPI0_11
.LPC0_11:
	ldr	r1, [pc, r1]
	ldrb	r1, [r1]
	cmp	r1, #0
	beq	.LBB0_48
@ %bb.47:
	cmp	r0, #1
	bge	.LBB0_49
	b	.LBB0_50
.LBB0_48:
	ldr	r0, [r4, #-4]
	dmb	ish
	cmp	r0, #1
	blt	.LBB0_50
.LBB0_49:
.Ltmp66:
	add	r0, sp, #464
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	bl	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
.Ltmp67:
.LBB0_50:
	ldr	r1, [sp, #464]
	mvn	r0, #0
	str	r0, [r1, #-4]
.LBB0_51:
	ldr	r0, [r1, #-12]
	add	r5, r1, r0, lsl #2
	cmp	r4, r5
	beq	.LBB0_57
@ %bb.52:
	add	r7, sp, #252
	b	.LBB0_55
.LBB0_53:                               @   in Loop: Header=BB0_55 Depth=1
.Ltmp71:
	uxtb	r1, r0
	mov	r0, r6
	bl	_ZNSo3putEc
.Ltmp72:
.LBB0_54:                               @   in Loop: Header=BB0_55 Depth=1
	add	r4, r4, #4
	cmp	r4, r5
	beq	.LBB0_57
.LBB0_55:                               @ =>This Inner Loop Header: Depth=1
	ldr	r1, [r6]
	ldr	r0, [r4]
	strb	r0, [sp, #252]
	ldr	r1, [r1, #-12]
	add	r1, r6, r1
	ldr	r1, [r1, #8]
	cmp	r1, #0
	beq	.LBB0_53
@ %bb.56:                               @   in Loop: Header=BB0_55 Depth=1
.Ltmp69:
	mov	r0, r6
	mov	r1, r7
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp70:
	b	.LBB0_54
.LBB0_57:
	mov	r0, #10
	strb	r0, [sp, #252]
	ldr	r0, [r6]
	ldr	r0, [r0, #-12]
	add	r0, r6, r0
	ldr	r0, [r0, #8]
	cmp	r0, #0
	beq	.LBB0_59
@ %bb.58:
.Ltmp74:
	ldr	r0, .LCPI0_12
	add	r1, sp, #252
	mov	r2, #1
.LPC0_12:
	ldr	r0, [pc, r0]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp75:
	b	.LBB0_60
.LBB0_59:
.Ltmp76:
	ldr	r0, .LCPI0_13
	mov	r1, #10
.LPC0_13:
	ldr	r0, [pc, r0]
	bl	_ZNSo3putEc
.Ltmp77:
.LBB0_60:
	add	r0, sp, #252
	bl	_ZNSt6localeC1Ev
.Ltmp79:
	mov	r0, #12
	bl	_Znwj
.Ltmp80:
@ %bb.61:
	mov	r6, r0
	ldr	r0, .LCPI0_14
	mov	r1, #0
.LPC0_14:
	ldr	r0, [pc, r0]
	add	r0, r0, #8
	strd	r0, r1, [r6]
.Ltmp81:
	bl	_ZNSt6locale5facet15_S_get_c_localeEv
.Ltmp82:
@ %bb.62:
	str	r0, [r6, #8]
	ldr	r0, .LCPI0_15
.LPC0_15:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r6]
.Ltmp84:
	add	r0, sp, #460
	add	r1, sp, #252
	mov	r2, r6
	bl	_ZNSt6localeC2I2UpEERKS_PT_
.Ltmp85:
@ %bb.63:
	add	r6, sp, #252
	mov	r0, r6
	bl	_ZNSt6localeD1Ev
.Ltmp87:
	mov	r0, #14
	bl	_Znwj
.Ltmp88:
@ %bb.64:
	mov	r3, #98
	mov	r2, r0
	strb	r3, [r2, #12]!
	mov	r4, #1
	mov	r1, #0
	cmp	r0, r9
	str	r4, [r0, #4]
	str	r1, [r0, #8]
	bne	.LBB0_135
.LBB0_65:
	add	r7, r6, #4
	str	r2, [sp, #252]
.Ltmp90:
	mov	r0, #14
	bl	_Znwj
.Ltmp91:
@ %bb.66:
	mov	r3, #99
	mov	r2, r0
	strb	r3, [r2, #12]!
	mov	r4, #1
	mov	r1, #0
	cmp	r0, r9
	str	r4, [r0, #4]
	str	r1, [r0, #8]
	bne	.LBB0_136
.LBB0_67:
	add	r7, r6, #8
	str	r2, [sp, #256]
.Ltmp93:
	mov	r0, #14
	bl	_Znwj
.Ltmp94:
@ %bb.68:
	mov	r3, #97
	mov	r2, r0
	strb	r3, [r2, #12]!
	mov	r4, #1
	mov	r1, #0
	cmp	r0, r9
	str	r4, [r0, #4]
	str	r1, [r0, #8]
	bne	.LBB0_137
.LBB0_69:
	str	r2, [sp, #260]
.Ltmp96:
	mov	r0, #12
	bl	_Znwj
.Ltmp97:
@ %bb.70:
	mov	r7, r0
	str	r0, [sp, #448]
	add	r0, r0, #12
	str	r0, [sp, #456]
.Ltmp99:
	add	r1, r6, #12
	mov	r0, r6
	mov	r2, r7
	bl	_ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_
.Ltmp100:
@ %bb.71:
	ldr	r1, [sp, #260]
	str	r0, [sp, #452]
	sub	r0, r1, #12
	cmp	r0, r9
	bne	.LBB0_138
.LBB0_72:
	ldr	r1, [sp, #256]
	sub	r0, r1, #12
	cmp	r0, r9
	bne	.LBB0_140
.LBB0_73:
	ldr	r1, [sp, #252]
	sub	r0, r1, #12
	cmp	r0, r9
	bne	.LBB0_142
.LBB0_74:
	add	r4, sp, #444
	add	r1, sp, #460
	ldr	r6, [sp, #448]
	mov	r0, r4
	ldr	r7, [sp, #452]
	bl	_ZNSt6localeC1ERKS_
.Ltmp102:
	mov	r0, r6
	mov	r1, r7
	mov	r2, r4
	bl	_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_
.Ltmp103:
@ %bb.75:
	add	r0, sp, #444
	bl	_ZNSt6localeD1Ev
	cmp	r6, r7
	beq	.LBB0_79
@ %bb.76:
	ldr	r4, .LCPI0_19
.LPC0_19:
	ldr	r4, [pc, r4]
.LBB0_77:                               @ =>This Inner Loop Header: Depth=1
	ldr	r1, [r6]
	ldr	r2, [r1, #-12]
.Ltmp105:
	mov	r0, r4
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp106:
@ %bb.78:                               @   in Loop: Header=BB0_77 Depth=1
	add	r6, r6, #4
	cmp	r6, r7
	bne	.LBB0_77
.LBB0_79:
	add	r4, sp, #24
	mov	r0, r4
	bl	_ZNSt6localeC1Ev
.Ltmp108:
	add	r0, sp, #252
	mov	r1, r4
	bl	_ZNKSt6locale4nameEv
.Ltmp109:
@ %bb.80:
	ldr	r1, [sp, #252]
	ldr	r2, [r1, #-12]
.Ltmp111:
	ldr	r0, .LCPI0_20
.LPC0_20:
	ldr	r0, [pc, r0]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp112:
@ %bb.81:
.Ltmp114:
	mov	r4, r0
	add	r0, sp, #208
	add	r1, sp, #460
	bl	_ZNKSt6locale4nameEv
.Ltmp115:
@ %bb.82:
	ldr	r1, [sp, #208]
	ldr	r2, [r1, #-12]
.Ltmp117:
	mov	r0, r4
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp118:
@ %bb.83:
	mov	r1, #10
	strb	r1, [sp, #440]
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r1, r0, r1
	ldr	r1, [r1, #8]
	cmp	r1, #0
	beq	.LBB0_85
@ %bb.84:
.Ltmp119:
	add	r1, sp, #440
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp120:
	b	.LBB0_86
.LBB0_85:
.Ltmp121:
	mov	r1, #10
	bl	_ZNSo3putEc
.Ltmp122:
.LBB0_86:
	ldr	r1, [sp, #208]
	sub	r0, r1, #12
	cmp	r0, r9
	bne	.LBB0_144
.LBB0_87:
	ldr	r1, [sp, #252]
	sub	r0, r1, #12
	cmp	r0, r9
	bne	.LBB0_146
.LBB0_88:
	add	r0, sp, #24
	bl	_ZNSt6localeD1Ev
	movw	r0, #13184
	movt	r0, #481
	str	r0, [sp, #440]
.Ltmp124:
	add	r6, sp, #252
	mov	r0, r6
	bl	_ZNSt18basic_stringstreamIcSt11char_traitsIcESaIcEEC1Ev
.Ltmp125:
@ %bb.89:
	movw	r0, #12345
	str	r0, [sp, #24]
.Ltmp127:
	add	r0, r6, #8
	add	r1, sp, #24
	mov	r2, #0
	bl	_ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E
.Ltmp128:
@ %bb.90:
	mov	r7, r0
	mov	r0, #32
	strb	r0, [sp, #208]
	ldr	r0, [r7]
	ldr	r0, [r0, #-12]
	add	r0, r7, r0
	ldr	r0, [r0, #8]
	cmp	r0, #0
	beq	.LBB0_93
@ %bb.91:
.Ltmp129:
	add	r1, sp, #208
	mov	r0, r7
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp130:
@ %bb.92:
	mov	r7, r0
	b	.LBB0_94
.LBB0_93:
.Ltmp131:
	mov	r0, r7
	mov	r1, #32
	bl	_ZNSo3putEc
.Ltmp132:
.LBB0_94:
	add	r0, sp, #440
	bl	gmtime
	mov	r1, r0
.Ltmp133:
	ldr	r2, .LCPI0_23
	mov	r0, r7
.LPC0_23:
	add	r2, pc, r2
	bl	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E
.Ltmp134:
@ %bb.95:
.Ltmp136:
	add	r1, r6, #12
	add	r0, sp, #24
	bl	_ZNKSt15basic_stringbufIcSt11char_traitsIcESaIcEE3strEv
.Ltmp137:
@ %bb.96:
	ldr	r1, [sp, #24]
	ldr	r2, [r1, #-12]
.Ltmp139:
	ldr	r0, .LCPI0_24
.LPC0_24:
	ldr	r0, [pc, r0]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp140:
@ %bb.97:
	mov	r1, #10
	strb	r1, [sp, #208]
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r1, r0, r1
	ldr	r1, [r1, #8]
	cmp	r1, #0
	beq	.LBB0_99
@ %bb.98:
.Ltmp141:
	add	r1, sp, #208
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp142:
	b	.LBB0_100
.LBB0_99:
.Ltmp143:
	mov	r1, #10
	bl	_ZNSo3putEc
.Ltmp144:
.LBB0_100:
	ldr	r1, [sp, #24]
	sub	r0, r1, #12
	cmp	r0, r9
	bne	.LBB0_148
.LBB0_101:
	add	r0, sp, #208
	mov	r1, #0
	mov	r2, #44
	mov	r5, #0
	bl	memset
.Ltmp146:
	mov	r0, #23
	bl	_Znwj
.Ltmp147:
@ %bb.102:
	movw	r1, #12333
	movw	r2, #12338
	movt	r1, #11570
	movt	r2, #13362
	str	r1, [r0, #16]
	movw	r1, #14642
	strh	r1, [r0, #20]
	mov	r1, r0
	str	r2, [r1, #12]!
	mov	r4, #10
	cmp	r0, r9
	strd	r4, r5, [r0, #4]
	bne	.LBB0_150
.LBB0_103:
	str	r1, [sp, #20]
.Ltmp149:
	add	r0, sp, #24
	add	r1, sp, #20
	mov	r2, #8
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKSsSt13_Ios_Openmode
.Ltmp150:
@ %bb.104:
.Ltmp152:
	ldr	r2, .LCPI0_26
	add	r7, sp, #24
	add	r1, sp, #208
	mov	r5, r6
.LPC0_26:
	add	r2, pc, r2
	mov	r0, r7
	bl	_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E
.Ltmp153:
@ %bb.105:
	ldr	r6, .LCPI0_27
.LPC0_27:
	ldr	r6, [pc, r6]
	ldr	r4, [r6]
	str	r4, [sp, #24]
	ldr	r1, [r6, #12]
	ldr	r0, [r4, #-12]
	str	r1, [sp, #16]                   @ 4-byte Spill
	str	r1, [r7, r0]
	ldr	r0, .LCPI0_28
.LPC0_28:
	ldr	r0, [pc, r0]
	ldr	r1, [sp, #68]
	add	r11, r0, #8
	str	r11, [sp, #32]
	sub	r0, r1, #12
	cmp	r0, r9
	bne	.LBB0_151
.LBB0_106:
	ldr	r0, .LCPI0_30
.LPC0_30:
	ldr	r0, [pc, r0]
	add	r8, r0, #8
	add	r0, r7, #36
	str	r8, [sp, #32]
	bl	_ZNSt6localeD1Ev
	ldr	r10, [r6, #4]
	str	r10, [sp, #24]
	ldr	r1, [r6, #8]
	ldr	r0, [r10, #-12]
	str	r1, [sp, #12]                   @ 4-byte Spill
	str	r1, [r7, r0]
	mov	r0, #0
	str	r0, [sp, #28]
	add	r0, r7, #48
	bl	_ZNSt8ios_baseD2Ev
	ldr	r1, [sp, #20]
	sub	r0, r1, #12
	cmp	r0, r9
	bne	.LBB0_153
.LBB0_107:
	ldr	r1, [sp, #228]
.Ltmp155:
	ldr	r0, .LCPI0_32
.LPC0_32:
	ldr	r0, [pc, r0]
	bl	_ZNSolsEi
.Ltmp156:
@ %bb.108:
	ldr	r1, [sp, #224]
.Ltmp157:
	bl	_ZNSolsEi
.Ltmp158:
@ %bb.109:
	ldr	r1, [sp, #220]
.Ltmp159:
	bl	_ZNSolsEi
.Ltmp160:
@ %bb.110:
	mov	r1, #10
	strb	r1, [sp, #24]
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r1, r0, r1
	ldr	r1, [r1, #8]
	cmp	r1, #0
	beq	.LBB0_112
@ %bb.111:
.Ltmp161:
	add	r1, sp, #24
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp162:
	b	.LBB0_113
.LBB0_112:
.Ltmp163:
	mov	r1, #10
	bl	_ZNSo3putEc
.Ltmp164:
.LBB0_113:
	ldr	r7, .LCPI0_33
.LPC0_33:
	ldr	r7, [pc, r7]
	ldr	r0, [r7]
	str	r0, [sp, #252]
	ldrd	r2, r3, [r7, #32]
	ldr	r0, [r0, #-12]
	str	r2, [r5, r0]
	ldr	r1, [sp, #300]
	str	r11, [sp, #264]
	sub	r0, r1, #12
	str	r3, [sp, #260]
	cmp	r0, r9
	bne	.LBB0_155
.LBB0_114:
	add	r0, r5, #40
	str	r8, [sp, #264]
	bl	_ZNSt6localeD1Ev
	ldrd	r0, r1, [r7, #8]
	str	r0, [sp, #252]
	ldr	r0, [r0, #-12]
	str	r1, [r5, r0]
	mov	r0, #0
	str	r0, [sp, #256]
	add	r0, r5, #52
	bl	_ZNSt8ios_baseD2Ev
	ldr	r0, [sp, #448]
	ldr	r7, [sp, #452]
	cmp	r0, r7
	beq	.LBB0_126
@ %bb.115:
	ldr	r5, .LCPI0_35
.LPC0_35:
	ldr	r5, [pc, r5]
.LBB0_116:                              @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_121 Depth 2
	ldr	r2, [r0]
	sub	r1, r2, #12
	cmp	r1, r9
	bne	.LBB0_118
.LBB0_117:                              @   in Loop: Header=BB0_116 Depth=1
	add	r0, r0, #4
	cmp	r0, r7
	bne	.LBB0_116
	b	.LBB0_125
.LBB0_118:                              @   in Loop: Header=BB0_116 Depth=1
	ldrb	r3, [r5]
	sub	r12, r2, #4
	cmp	r3, #0
	beq	.LBB0_120
@ %bb.119:                              @   in Loop: Header=BB0_116 Depth=1
	ldr	r3, [r12]
	sub	r2, r3, #1
	str	r2, [r12]
	b	.LBB0_123
.LBB0_120:                              @   in Loop: Header=BB0_116 Depth=1
	dmb	ish
.LBB0_121:                              @   Parent Loop BB0_116 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r3, [r12]
	sub	r2, r3, #1
	strex	r6, r2, [r12]
	cmp	r6, #0
	bne	.LBB0_121
@ %bb.122:                              @   in Loop: Header=BB0_116 Depth=1
	dmb	ish
.LBB0_123:                              @   in Loop: Header=BB0_116 Depth=1
	cmp	r3, #0
	bgt	.LBB0_117
@ %bb.124:                              @   in Loop: Header=BB0_116 Depth=1
	str	r0, [sp, #8]                    @ 4-byte Spill
	mov	r0, r1
	bl	_ZdlPv
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	b	.LBB0_117
.LBB0_125:
	ldr	r0, [sp, #448]
.LBB0_126:
	add	r5, sp, #680
	cmp	r0, #0
	beq	.LBB0_128
@ %bb.127:
	bl	_ZdlPv
.LBB0_128:
	add	r0, sp, #460
	bl	_ZNSt6localeD1Ev
	ldr	r1, [sp, #464]
	ldr	r7, .LCPI0_36
	sub	r0, r1, #12
.LPC0_36:
	ldr	r7, [pc, r7]
	cmp	r0, r7
	bne	.LBB0_157
.LBB0_129:
	ldr	r0, .LCPI0_38
	add	r6, sp, #472
.LPC0_38:
	ldr	r0, [pc, r0]
	ldr	r1, [r0]
	str	r1, [sp, #472]
	ldr	r0, [r0, #12]
	ldr	r1, [r1, #-12]
	str	r0, [r6, r1]
	ldr	r0, .LCPI0_39
.LPC0_39:
	ldr	r0, [pc, r0]
	ldr	r1, [sp, #512]
	add	r0, r0, #8
	str	r0, [sp, #476]
	sub	r0, r1, #12
	cmp	r0, r7
	bne	.LBB0_159
.LBB0_130:
	ldr	r0, .LCPI0_41
.LPC0_41:
	ldr	r0, [pc, r0]
	add	r0, r0, #8
	str	r0, [sp, #476]
	add	r0, r6, #32
	bl	_ZNSt6localeD1Ev
	add	r0, r6, #44
	bl	_ZNSt8ios_baseD2Ev
	str	r4, [sp, #680]
	ldr	r0, [r4, #-12]
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	str	r1, [r5, r0]
	ldr	r1, [sp, #724]
	str	r11, [sp, #688]
	sub	r0, r1, #12
	cmp	r0, r9
	bne	.LBB0_161
.LBB0_131:
	add	r0, r5, #36
	str	r8, [sp, #688]
	bl	_ZNSt6localeD1Ev
	str	r10, [sp, #680]
	ldr	r0, [r10, #-12]
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	str	r1, [r5, r0]
	mov	r0, #0
	str	r0, [sp, #684]
	add	r0, r5, #48
	bl	_ZNSt8ios_baseD2Ev
	mov	r0, #0
	add	sp, sp, #868
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB0_132:
	strb	r7, [r5, #29]
	str	r8, [r5]
	str	r7, [r5, #8]
	b	.LBB0_15
.LBB0_133:
	ldr	r2, .LCPI0_5
	sub	r1, r1, #4
.LPC0_5:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_163
@ %bb.134:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_166
.LBB0_135:
	strb	r1, [r0, #13]
	str	r4, [r0]
	str	r1, [r0, #8]
	b	.LBB0_65
.LBB0_136:
	strb	r1, [r0, #13]
	str	r4, [r0]
	str	r1, [r0, #8]
	b	.LBB0_67
.LBB0_137:
	strb	r1, [r0, #13]
	str	r4, [r0]
	str	r1, [r0, #8]
	b	.LBB0_69
.LBB0_138:
	ldr	r2, .LCPI0_16
	sub	r1, r1, #4
.LPC0_16:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_168
@ %bb.139:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_171
.LBB0_140:
	ldr	r2, .LCPI0_17
	sub	r1, r1, #4
.LPC0_17:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_173
@ %bb.141:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_176
.LBB0_142:
	ldr	r2, .LCPI0_18
	sub	r1, r1, #4
.LPC0_18:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_178
@ %bb.143:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_181
.LBB0_144:
	ldr	r2, .LCPI0_21
	sub	r1, r1, #4
.LPC0_21:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_183
@ %bb.145:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_186
.LBB0_146:
	ldr	r2, .LCPI0_22
	sub	r1, r1, #4
.LPC0_22:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_188
@ %bb.147:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_191
.LBB0_148:
	ldr	r2, .LCPI0_25
	sub	r1, r1, #4
.LPC0_25:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_193
@ %bb.149:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_196
.LBB0_150:
	mov	r2, #0
	str	r4, [r0]
	strb	r2, [r0, #22]
	str	r2, [r0, #8]
	b	.LBB0_103
.LBB0_151:
	ldr	r2, .LCPI0_29
	sub	r12, r1, #4
.LPC0_29:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_198
@ %bb.152:
	ldr	r2, [r12]
	sub	r3, r2, #1
	str	r3, [r12]
	b	.LBB0_201
.LBB0_153:
	ldr	r2, .LCPI0_31
	sub	r1, r1, #4
.LPC0_31:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_203
@ %bb.154:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_206
.LBB0_155:
	ldr	r2, .LCPI0_34
	sub	r12, r1, #4
.LPC0_34:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_209
@ %bb.156:
	ldr	r2, [r12]
	sub	r3, r2, #1
	str	r3, [r12]
	b	.LBB0_212
.LBB0_157:
	ldr	r2, .LCPI0_37
	sub	r1, r1, #4
.LPC0_37:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_215
@ %bb.158:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_218
.LBB0_159:
	ldr	r2, .LCPI0_40
	sub	r1, r1, #4
.LPC0_40:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_221
@ %bb.160:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_224
.LBB0_161:
	ldr	r2, .LCPI0_42
	sub	r1, r1, #4
.LPC0_42:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB0_226
@ %bb.162:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB0_229
.LBB0_163:
	dmb	ish
.LBB0_164:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_164
@ %bb.165:
	dmb	ish
.LBB0_166:
	cmp	r2, #0
	bgt	.LBB0_17
@ %bb.167:
	bl	_ZdlPv
	b	.LBB0_17
.LBB0_168:
	dmb	ish
.LBB0_169:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_169
@ %bb.170:
	dmb	ish
.LBB0_171:
	cmp	r2, #0
	bgt	.LBB0_72
@ %bb.172:
	bl	_ZdlPv
	b	.LBB0_72
.LBB0_173:
	dmb	ish
.LBB0_174:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_174
@ %bb.175:
	dmb	ish
.LBB0_176:
	cmp	r2, #0
	bgt	.LBB0_73
@ %bb.177:
	bl	_ZdlPv
	b	.LBB0_73
.LBB0_178:
	dmb	ish
.LBB0_179:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_179
@ %bb.180:
	dmb	ish
.LBB0_181:
	cmp	r2, #0
	bgt	.LBB0_74
@ %bb.182:
	bl	_ZdlPv
	b	.LBB0_74
.LBB0_183:
	dmb	ish
.LBB0_184:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_184
@ %bb.185:
	dmb	ish
.LBB0_186:
	cmp	r2, #0
	bgt	.LBB0_87
@ %bb.187:
	bl	_ZdlPv
	b	.LBB0_87
.LBB0_188:
	dmb	ish
.LBB0_189:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_189
@ %bb.190:
	dmb	ish
.LBB0_191:
	cmp	r2, #0
	bgt	.LBB0_88
@ %bb.192:
	bl	_ZdlPv
	b	.LBB0_88
.LBB0_193:
	dmb	ish
.LBB0_194:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_194
@ %bb.195:
	dmb	ish
.LBB0_196:
	cmp	r2, #0
	bgt	.LBB0_101
@ %bb.197:
	bl	_ZdlPv
	b	.LBB0_101
.LBB0_198:
	dmb	ish
.LBB0_199:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r12]
	sub	r3, r2, #1
	strex	r1, r3, [r12]
	cmp	r1, #0
	bne	.LBB0_199
@ %bb.200:
	dmb	ish
.LBB0_201:
	cmp	r2, #0
	bgt	.LBB0_106
@ %bb.202:
	bl	_ZdlPv
	b	.LBB0_106
.LBB0_203:
	dmb	ish
.LBB0_204:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_204
@ %bb.205:
	dmb	ish
.LBB0_206:
	cmp	r2, #0
	bgt	.LBB0_107
@ %bb.207:
	bl	_ZdlPv
	b	.LBB0_107
	.p2align	2
@ %bb.208:
.LCPI0_43:
.Ltmp347:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_0+8)-.Ltmp347)
	.p2align	2
.LBB0_209:
	dmb	ish
.LBB0_210:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r12]
	sub	r3, r2, #1
	strex	r1, r3, [r12]
	cmp	r1, #0
	bne	.LBB0_210
@ %bb.211:
	dmb	ish
.LBB0_212:
	cmp	r2, #0
	bgt	.LBB0_114
@ %bb.213:
	bl	_ZdlPv
	b	.LBB0_114
	.p2align	2
@ %bb.214:
.LCPI0_44:
.Ltmp348:
	.long	_ZTVSt8numpunctIcE(GOT_PREL)-((.LPC0_1+8)-.Ltmp348)
	.p2align	2
.LBB0_215:
	dmb	ish
.LBB0_216:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r6, r3, [r1]
	cmp	r6, #0
	bne	.LBB0_216
@ %bb.217:
	dmb	ish
.LBB0_218:
	cmp	r2, #0
	bgt	.LBB0_129
@ %bb.219:
	bl	_ZdlPv
	b	.LBB0_129
	.p2align	2
@ %bb.220:
.LCPI0_45:
	.long	_ZTV1PIcE-(.LPC0_2+8)
	.p2align	2
.LBB0_221:
	dmb	ish
.LBB0_222:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_222
@ %bb.223:
	dmb	ish
.LBB0_224:
	add	r6, sp, #472
	cmp	r2, #0
	bgt	.LBB0_130
@ %bb.225:
	bl	_ZdlPv
	b	.LBB0_130
.LBB0_226:
	dmb	ish
.LBB0_227:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_227
@ %bb.228:
	dmb	ish
.LBB0_229:
	cmp	r2, #0
	bgt	.LBB0_131
@ %bb.230:
	bl	_ZdlPv
	b	.LBB0_131
.LBB0_231:
.Ltmp68:
	b	.LBB0_282
.LBB0_232:
.Ltmp65:
	b	.LBB0_282
.LBB0_233:
.Ltmp154:
	add	r0, sp, #24
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev
	b	.LBB0_235
.LBB0_234:
.Ltmp151:
.LBB0_235:
	add	r0, sp, #20
	bl	_ZNSsD2Ev
	b	.LBB0_275
.LBB0_236:
.Ltmp148:
	b	.LBB0_275
.LBB0_237:
.Ltmp138:
	b	.LBB0_275
.LBB0_238:
.Ltmp126:
	b	.LBB0_278
.LBB0_239:
.Ltmp116:
	b	.LBB0_265
.LBB0_240:
.Ltmp113:
	b	.LBB0_265
.LBB0_241:
.Ltmp110:
	b	.LBB0_266
.LBB0_242:
.Ltmp104:
	add	r0, sp, #444
	bl	_ZNSt6localeD1Ev
	b	.LBB0_278
.LBB0_243:
.Ltmp101:
	mov	r0, r7
	bl	_ZdlPv
	b	.LBB0_245
.LBB0_244:
.Ltmp98:
.LBB0_245:
	add	r0, r6, #8
	bl	_ZNSsD2Ev
	add	r0, r6, #4
	bl	_ZNSsD2Ev
	mov	r0, r6
	bl	_ZNSsD2Ev
	b	.LBB0_279
.LBB0_246:
.Ltmp95:
	b	.LBB0_248
.LBB0_247:
.Ltmp92:
.LBB0_248:                              @ =>This Inner Loop Header: Depth=1
	sub	r7, r7, #4
	mov	r0, r7
	bl	_ZNSsD2Ev
	cmp	r7, r6
	bne	.LBB0_248
	b	.LBB0_279
.LBB0_249:
.Ltmp89:
	b	.LBB0_279
.LBB0_250:
.Ltmp83:
	mov	r0, r6
	bl	_ZNSt6locale5facetD2Ev
	bl	_ZdlPv
	add	r0, sp, #252
	b	.LBB0_280
.LBB0_251:
.Ltmp78:
	b	.LBB0_282
.LBB0_252:
.Ltmp62:
	b	.LBB0_283
.LBB0_253:
.Ltmp52:
	add	r0, sp, #252
	bl	_ZNSt6localeD1Ev
	b	.LBB0_269
.LBB0_254:
.Ltmp46:
	mov	r0, r7
	bl	_ZNSt6locale5facetD2Ev
	bl	_ZdlPv
	b	.LBB0_269
.LBB0_255:
.Ltmp41:
	b	.LBB0_284
.LBB0_256:
.Ltmp19:
	add	r0, sp, #252
	bl	_ZNSt6localeD1Ev
	b	.LBB0_284
.LBB0_257:
.Ltmp16:
	add	r0, sp, #252
	bl	_ZNSsD2Ev
	bl	__cxa_end_cleanup
.LBB0_258:
.Ltmp13:
	bl	__cxa_end_cleanup
.LBB0_259:
.Ltmp10:
	add	r0, sp, #252
	bl	_ZNSt6localeD1Ev
	b	.LBB0_271
.LBB0_260:
.Ltmp4:
	mov	r0, r5
	bl	_ZNSt6locale5facetD2Ev
	bl	_ZdlPv
	b	.LBB0_271
.LBB0_261:
.Ltmp145:
	add	r0, sp, #24
	bl	_ZNSsD2Ev
	b	.LBB0_275
	.p2align	2
@ %bb.262:
.LCPI0_46:
	.long	.L.str-(.LPC0_3+8)
	.p2align	2
@ %bb.263:
.LCPI0_47:
.Ltmp349:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_4+8)-.Ltmp349)
	.p2align	2
.LBB0_264:
.Ltmp123:
	add	r0, sp, #208
	bl	_ZNSsD2Ev
.LBB0_265:
	add	r0, sp, #252
	bl	_ZNSsD2Ev
.LBB0_266:
	add	r0, sp, #24
	bl	_ZNSt6localeD1Ev
	b	.LBB0_278
.LBB0_267:
.Ltmp86:
	add	r0, sp, #252
	b	.LBB0_280
.LBB0_268:
.Ltmp49:
.LBB0_269:
	add	r0, sp, #24
	bl	_ZNSt6localeD1Ev
	b	.LBB0_283
.LBB0_270:
.Ltmp7:
.LBB0_271:
	add	r0, sp, #680
	bl	_ZNSt6localeD1Ev
	bl	__cxa_end_cleanup
.LBB0_272:
.Ltmp135:
	b	.LBB0_275
.LBB0_273:
.Ltmp59:
	b	.LBB0_283
.LBB0_274:
.Ltmp165:
.LBB0_275:
	add	r0, sp, #252
	bl	_ZNSt18basic_stringstreamIcSt11char_traitsIcESaIcEED1Ev
	b	.LBB0_278
.LBB0_276:
.Ltmp38:
	b	.LBB0_284
.LBB0_277:
.Ltmp107:
.LBB0_278:
	add	r0, sp, #448
	bl	_ZNSt6vectorISsSaISsEED2Ev
.LBB0_279:
	add	r0, sp, #460
.LBB0_280:
	bl	_ZNSt6localeD1Ev
	b	.LBB0_282
.LBB0_281:
.Ltmp73:
.LBB0_282:
	add	r0, sp, #464
	bl	_ZNSbIwSt11char_traitsIwESaIwEED2Ev
.LBB0_283:
	add	r0, sp, #472
	bl	_ZNSt19basic_ostringstreamIwSt11char_traitsIwESaIwEED1Ev
.LBB0_284:
	add	r0, sp, #680
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.285:
.LCPI0_5:
.Ltmp350:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_5+8)-.Ltmp350)
.LCPI0_6:
.Ltmp351:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_6+8)-.Ltmp351)
.LCPI0_7:
.Ltmp352:
	.long	_ZTVSt8numpunctIwE(GOT_PREL)-((.LPC0_7+8)-.Ltmp352)
.LCPI0_8:
	.long	_ZTV1PIwE-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.1-(.LPC0_9+8)
.LCPI0_10:
.Ltmp353:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_10+8)-.Ltmp353)
.LCPI0_11:
.Ltmp354:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_11+8)-.Ltmp354)
.LCPI0_12:
.Ltmp355:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_12+8)-.Ltmp355)
.LCPI0_13:
.Ltmp356:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_13+8)-.Ltmp356)
.LCPI0_14:
.Ltmp357:
	.long	_ZTVSt7collateIcE(GOT_PREL)-((.LPC0_14+8)-.Ltmp357)
.LCPI0_15:
	.long	_ZTV2Up-(.LPC0_15+8)
.LCPI0_16:
.Ltmp358:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_16+8)-.Ltmp358)
.LCPI0_17:
.Ltmp359:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_17+8)-.Ltmp359)
.LCPI0_18:
.Ltmp360:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_18+8)-.Ltmp360)
.LCPI0_19:
.Ltmp361:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_19+8)-.Ltmp361)
.LCPI0_20:
.Ltmp362:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_20+8)-.Ltmp362)
.LCPI0_21:
.Ltmp363:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_21+8)-.Ltmp363)
.LCPI0_22:
.Ltmp364:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_22+8)-.Ltmp364)
.LCPI0_23:
	.long	.L.str.5-(.LPC0_23+8)
.LCPI0_24:
.Ltmp365:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_24+8)-.Ltmp365)
.LCPI0_25:
.Ltmp366:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_25+8)-.Ltmp366)
.LCPI0_26:
	.long	.L.str.7-(.LPC0_26+8)
.LCPI0_27:
.Ltmp367:
	.long	_ZTTSt19basic_istringstreamIcSt11char_traitsIcESaIcEE(GOT_PREL)-((.LPC0_27+8)-.Ltmp367)
.LCPI0_28:
.Ltmp368:
	.long	_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE(GOT_PREL)-((.LPC0_28+8)-.Ltmp368)
.LCPI0_29:
.Ltmp369:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_29+8)-.Ltmp369)
.LCPI0_30:
.Ltmp370:
	.long	_ZTVSt15basic_streambufIcSt11char_traitsIcEE(GOT_PREL)-((.LPC0_30+8)-.Ltmp370)
.LCPI0_31:
.Ltmp371:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_31+8)-.Ltmp371)
.LCPI0_32:
.Ltmp372:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_32+8)-.Ltmp372)
.LCPI0_33:
.Ltmp373:
	.long	_ZTTSt18basic_stringstreamIcSt11char_traitsIcESaIcEE(GOT_PREL)-((.LPC0_33+8)-.Ltmp373)
.LCPI0_34:
.Ltmp374:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_34+8)-.Ltmp374)
.LCPI0_35:
.Ltmp375:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_35+8)-.Ltmp375)
.LCPI0_36:
.Ltmp376:
	.long	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_36+8)-.Ltmp376)
.LCPI0_37:
.Ltmp377:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_37+8)-.Ltmp377)
.LCPI0_38:
.Ltmp378:
	.long	_ZTTSt19basic_ostringstreamIwSt11char_traitsIwESaIwEE(GOT_PREL)-((.LPC0_38+8)-.Ltmp378)
.LCPI0_39:
.Ltmp379:
	.long	_ZTVSt15basic_stringbufIwSt11char_traitsIwESaIwEE(GOT_PREL)-((.LPC0_39+8)-.Ltmp379)
.LCPI0_40:
.Ltmp380:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_40+8)-.Ltmp380)
.LCPI0_41:
.Ltmp381:
	.long	_ZTVSt15basic_streambufIwSt11char_traitsIwEE(GOT_PREL)-((.LPC0_41+8)-.Ltmp381)
.LCPI0_42:
.Ltmp382:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_42+8)-.Ltmp382)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table0:
.Lexception0:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.uleb128 .Ltmp0-.Lfunc_begin0           @ >> Call Site 1 <<
	.uleb128 .Ltmp1-.Ltmp0                  @   Call between .Ltmp0 and .Ltmp1
	.uleb128 .Ltmp7-.Lfunc_begin0           @     jumps to .Ltmp7
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp2-.Lfunc_begin0           @ >> Call Site 2 <<
	.uleb128 .Ltmp3-.Ltmp2                  @   Call between .Ltmp2 and .Ltmp3
	.uleb128 .Ltmp4-.Lfunc_begin0           @     jumps to .Ltmp4
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp5-.Lfunc_begin0           @ >> Call Site 3 <<
	.uleb128 .Ltmp6-.Ltmp5                  @   Call between .Ltmp5 and .Ltmp6
	.uleb128 .Ltmp7-.Lfunc_begin0           @     jumps to .Ltmp7
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp8-.Lfunc_begin0           @ >> Call Site 4 <<
	.uleb128 .Ltmp9-.Ltmp8                  @   Call between .Ltmp8 and .Ltmp9
	.uleb128 .Ltmp10-.Lfunc_begin0          @     jumps to .Ltmp10
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin0           @ >> Call Site 5 <<
	.uleb128 .Ltmp11-.Ltmp9                 @   Call between .Ltmp9 and .Ltmp11
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp11-.Lfunc_begin0          @ >> Call Site 6 <<
	.uleb128 .Ltmp12-.Ltmp11                @   Call between .Ltmp11 and .Ltmp12
	.uleb128 .Ltmp13-.Lfunc_begin0          @     jumps to .Ltmp13
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp12-.Lfunc_begin0          @ >> Call Site 7 <<
	.uleb128 .Ltmp14-.Ltmp12                @   Call between .Ltmp12 and .Ltmp14
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp14-.Lfunc_begin0          @ >> Call Site 8 <<
	.uleb128 .Ltmp15-.Ltmp14                @   Call between .Ltmp14 and .Ltmp15
	.uleb128 .Ltmp16-.Lfunc_begin0          @     jumps to .Ltmp16
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp17-.Lfunc_begin0          @ >> Call Site 9 <<
	.uleb128 .Ltmp18-.Ltmp17                @   Call between .Ltmp17 and .Ltmp18
	.uleb128 .Ltmp19-.Lfunc_begin0          @     jumps to .Ltmp19
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp20-.Lfunc_begin0          @ >> Call Site 10 <<
	.uleb128 .Ltmp37-.Ltmp20                @   Call between .Ltmp20 and .Ltmp37
	.uleb128 .Ltmp38-.Lfunc_begin0          @     jumps to .Ltmp38
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp39-.Lfunc_begin0          @ >> Call Site 11 <<
	.uleb128 .Ltmp40-.Ltmp39                @   Call between .Ltmp39 and .Ltmp40
	.uleb128 .Ltmp41-.Lfunc_begin0          @     jumps to .Ltmp41
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp42-.Lfunc_begin0          @ >> Call Site 12 <<
	.uleb128 .Ltmp43-.Ltmp42                @   Call between .Ltmp42 and .Ltmp43
	.uleb128 .Ltmp49-.Lfunc_begin0          @     jumps to .Ltmp49
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp44-.Lfunc_begin0          @ >> Call Site 13 <<
	.uleb128 .Ltmp45-.Ltmp44                @   Call between .Ltmp44 and .Ltmp45
	.uleb128 .Ltmp46-.Lfunc_begin0          @     jumps to .Ltmp46
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp47-.Lfunc_begin0          @ >> Call Site 14 <<
	.uleb128 .Ltmp48-.Ltmp47                @   Call between .Ltmp47 and .Ltmp48
	.uleb128 .Ltmp49-.Lfunc_begin0          @     jumps to .Ltmp49
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp50-.Lfunc_begin0          @ >> Call Site 15 <<
	.uleb128 .Ltmp51-.Ltmp50                @   Call between .Ltmp50 and .Ltmp51
	.uleb128 .Ltmp52-.Lfunc_begin0          @     jumps to .Ltmp52
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp53-.Lfunc_begin0          @ >> Call Site 16 <<
	.uleb128 .Ltmp58-.Ltmp53                @   Call between .Ltmp53 and .Ltmp58
	.uleb128 .Ltmp59-.Lfunc_begin0          @     jumps to .Ltmp59
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp60-.Lfunc_begin0          @ >> Call Site 17 <<
	.uleb128 .Ltmp61-.Ltmp60                @   Call between .Ltmp60 and .Ltmp61
	.uleb128 .Ltmp62-.Lfunc_begin0          @     jumps to .Ltmp62
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp63-.Lfunc_begin0          @ >> Call Site 18 <<
	.uleb128 .Ltmp64-.Ltmp63                @   Call between .Ltmp63 and .Ltmp64
	.uleb128 .Ltmp65-.Lfunc_begin0          @     jumps to .Ltmp65
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp66-.Lfunc_begin0          @ >> Call Site 19 <<
	.uleb128 .Ltmp67-.Ltmp66                @   Call between .Ltmp66 and .Ltmp67
	.uleb128 .Ltmp68-.Lfunc_begin0          @     jumps to .Ltmp68
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp71-.Lfunc_begin0          @ >> Call Site 20 <<
	.uleb128 .Ltmp70-.Ltmp71                @   Call between .Ltmp71 and .Ltmp70
	.uleb128 .Ltmp73-.Lfunc_begin0          @     jumps to .Ltmp73
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp74-.Lfunc_begin0          @ >> Call Site 21 <<
	.uleb128 .Ltmp77-.Ltmp74                @   Call between .Ltmp74 and .Ltmp77
	.uleb128 .Ltmp78-.Lfunc_begin0          @     jumps to .Ltmp78
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp79-.Lfunc_begin0          @ >> Call Site 22 <<
	.uleb128 .Ltmp80-.Ltmp79                @   Call between .Ltmp79 and .Ltmp80
	.uleb128 .Ltmp86-.Lfunc_begin0          @     jumps to .Ltmp86
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp81-.Lfunc_begin0          @ >> Call Site 23 <<
	.uleb128 .Ltmp82-.Ltmp81                @   Call between .Ltmp81 and .Ltmp82
	.uleb128 .Ltmp83-.Lfunc_begin0          @     jumps to .Ltmp83
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp84-.Lfunc_begin0          @ >> Call Site 24 <<
	.uleb128 .Ltmp85-.Ltmp84                @   Call between .Ltmp84 and .Ltmp85
	.uleb128 .Ltmp86-.Lfunc_begin0          @     jumps to .Ltmp86
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp87-.Lfunc_begin0          @ >> Call Site 25 <<
	.uleb128 .Ltmp88-.Ltmp87                @   Call between .Ltmp87 and .Ltmp88
	.uleb128 .Ltmp89-.Lfunc_begin0          @     jumps to .Ltmp89
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp90-.Lfunc_begin0          @ >> Call Site 26 <<
	.uleb128 .Ltmp91-.Ltmp90                @   Call between .Ltmp90 and .Ltmp91
	.uleb128 .Ltmp92-.Lfunc_begin0          @     jumps to .Ltmp92
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp93-.Lfunc_begin0          @ >> Call Site 27 <<
	.uleb128 .Ltmp94-.Ltmp93                @   Call between .Ltmp93 and .Ltmp94
	.uleb128 .Ltmp95-.Lfunc_begin0          @     jumps to .Ltmp95
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp96-.Lfunc_begin0          @ >> Call Site 28 <<
	.uleb128 .Ltmp97-.Ltmp96                @   Call between .Ltmp96 and .Ltmp97
	.uleb128 .Ltmp98-.Lfunc_begin0          @     jumps to .Ltmp98
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp99-.Lfunc_begin0          @ >> Call Site 29 <<
	.uleb128 .Ltmp100-.Ltmp99               @   Call between .Ltmp99 and .Ltmp100
	.uleb128 .Ltmp101-.Lfunc_begin0         @     jumps to .Ltmp101
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp102-.Lfunc_begin0         @ >> Call Site 30 <<
	.uleb128 .Ltmp103-.Ltmp102              @   Call between .Ltmp102 and .Ltmp103
	.uleb128 .Ltmp104-.Lfunc_begin0         @     jumps to .Ltmp104
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp105-.Lfunc_begin0         @ >> Call Site 31 <<
	.uleb128 .Ltmp106-.Ltmp105              @   Call between .Ltmp105 and .Ltmp106
	.uleb128 .Ltmp107-.Lfunc_begin0         @     jumps to .Ltmp107
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp108-.Lfunc_begin0         @ >> Call Site 32 <<
	.uleb128 .Ltmp109-.Ltmp108              @   Call between .Ltmp108 and .Ltmp109
	.uleb128 .Ltmp110-.Lfunc_begin0         @     jumps to .Ltmp110
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp111-.Lfunc_begin0         @ >> Call Site 33 <<
	.uleb128 .Ltmp112-.Ltmp111              @   Call between .Ltmp111 and .Ltmp112
	.uleb128 .Ltmp113-.Lfunc_begin0         @     jumps to .Ltmp113
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp114-.Lfunc_begin0         @ >> Call Site 34 <<
	.uleb128 .Ltmp115-.Ltmp114              @   Call between .Ltmp114 and .Ltmp115
	.uleb128 .Ltmp116-.Lfunc_begin0         @     jumps to .Ltmp116
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp117-.Lfunc_begin0         @ >> Call Site 35 <<
	.uleb128 .Ltmp122-.Ltmp117              @   Call between .Ltmp117 and .Ltmp122
	.uleb128 .Ltmp123-.Lfunc_begin0         @     jumps to .Ltmp123
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp124-.Lfunc_begin0         @ >> Call Site 36 <<
	.uleb128 .Ltmp125-.Ltmp124              @   Call between .Ltmp124 and .Ltmp125
	.uleb128 .Ltmp126-.Lfunc_begin0         @     jumps to .Ltmp126
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp127-.Lfunc_begin0         @ >> Call Site 37 <<
	.uleb128 .Ltmp134-.Ltmp127              @   Call between .Ltmp127 and .Ltmp134
	.uleb128 .Ltmp135-.Lfunc_begin0         @     jumps to .Ltmp135
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp136-.Lfunc_begin0         @ >> Call Site 38 <<
	.uleb128 .Ltmp137-.Ltmp136              @   Call between .Ltmp136 and .Ltmp137
	.uleb128 .Ltmp138-.Lfunc_begin0         @     jumps to .Ltmp138
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp139-.Lfunc_begin0         @ >> Call Site 39 <<
	.uleb128 .Ltmp144-.Ltmp139              @   Call between .Ltmp139 and .Ltmp144
	.uleb128 .Ltmp145-.Lfunc_begin0         @     jumps to .Ltmp145
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp144-.Lfunc_begin0         @ >> Call Site 40 <<
	.uleb128 .Ltmp146-.Ltmp144              @   Call between .Ltmp144 and .Ltmp146
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp146-.Lfunc_begin0         @ >> Call Site 41 <<
	.uleb128 .Ltmp147-.Ltmp146              @   Call between .Ltmp146 and .Ltmp147
	.uleb128 .Ltmp148-.Lfunc_begin0         @     jumps to .Ltmp148
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp149-.Lfunc_begin0         @ >> Call Site 42 <<
	.uleb128 .Ltmp150-.Ltmp149              @   Call between .Ltmp149 and .Ltmp150
	.uleb128 .Ltmp151-.Lfunc_begin0         @     jumps to .Ltmp151
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp152-.Lfunc_begin0         @ >> Call Site 43 <<
	.uleb128 .Ltmp153-.Ltmp152              @   Call between .Ltmp152 and .Ltmp153
	.uleb128 .Ltmp154-.Lfunc_begin0         @     jumps to .Ltmp154
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp155-.Lfunc_begin0         @ >> Call Site 44 <<
	.uleb128 .Ltmp164-.Ltmp155              @   Call between .Ltmp155 and .Ltmp164
	.uleb128 .Ltmp165-.Lfunc_begin0         @     jumps to .Ltmp165
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp164-.Lfunc_begin0         @ >> Call Site 45 <<
	.uleb128 .Lfunc_end0-.Ltmp164           @   Call between .Ltmp164 and .Lfunc_end0
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end0:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6localeC2I1PIcEEERKS_PT_,"axG",%progbits,_ZNSt6localeC2I1PIcEEERKS_PT_,comdat
	.weak	_ZNSt6localeC2I1PIcEEERKS_PT_   @ -- Begin function _ZNSt6localeC2I1PIcEEERKS_PT_
	.p2align	2
	.type	_ZNSt6localeC2I1PIcEEERKS_PT_,%function
	.code	32                              @ @_ZNSt6localeC2I1PIcEEERKS_PT_
_ZNSt6localeC2I1PIcEEERKS_PT_:
.Lfunc_begin1:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	mov	r4, r0
	mov	r0, #20
	mov	r5, r2
	mov	r7, r1
	bl	_Znwj
	ldr	r1, [r7]
	mov	r6, r0
.Ltmp166:
	mov	r2, #1
	bl	_ZNSt6locale5_ImplC1ERKS0_j
.Ltmp167:
@ %bb.1:
	str	r6, [r4]
.Ltmp169:
	ldr	r1, .LCPI1_0
	mov	r0, r6
	mov	r2, r5
.LPC1_0:
	ldr	r1, [pc, r1]
	bl	_ZNSt6locale5_Impl16_M_install_facetEPKNS_2idEPKNS_5facetE
.Ltmp170:
@ %bb.2:
	ldr	r0, [r4]
	ldr	r1, [r0, #16]
	ldr	r0, [r1]
	cmp	r0, #0
	beq	.LBB1_4
@ %bb.3:
	bl	_ZdaPv
	ldr	r0, [r4]
	ldr	r1, [r0, #16]
.LBB1_4:
	mov	r0, #0
	str	r0, [r1]
	mov	r0, r4
	pop	{r4, r5, r6, r7, r11, pc}
.LBB1_5:
.Ltmp171:
	bl	__cxa_begin_catch
	ldr	r0, [r4]
	bl	_ZNSt6locale5_Impl19_M_remove_referenceEv
.Ltmp172:
	bl	__cxa_rethrow
.Ltmp173:
@ %bb.6:
.LBB1_7:
.Ltmp174:
.Ltmp175:
	bl	__cxa_end_catch
.Ltmp176:
	b	.LBB1_10
.LBB1_8:
.Ltmp177:
	bl	__clang_call_terminate
.LBB1_9:
.Ltmp168:
	mov	r0, r6
	bl	_ZdlPv
.LBB1_10:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.11:
.LCPI1_0:
.Ltmp383:
	.long	_ZNSt8numpunctIcE2idE(GOT_PREL)-((.LPC1_0+8)-.Ltmp383)
.Lfunc_end1:
	.size	_ZNSt6localeC2I1PIcEEERKS_PT_, .Lfunc_end1-_ZNSt6localeC2I1PIcEEERKS_PT_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table1:
.Lexception1:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Lfunc_begin1-.Lfunc_begin1    @ >> Call Site 1 <<
	.uleb128 .Ltmp166-.Lfunc_begin1         @   Call between .Lfunc_begin1 and .Ltmp166
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp166-.Lfunc_begin1         @ >> Call Site 2 <<
	.uleb128 .Ltmp167-.Ltmp166              @   Call between .Ltmp166 and .Ltmp167
	.uleb128 .Ltmp168-.Lfunc_begin1         @     jumps to .Ltmp168
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp169-.Lfunc_begin1         @ >> Call Site 3 <<
	.uleb128 .Ltmp170-.Ltmp169              @   Call between .Ltmp169 and .Ltmp170
	.uleb128 .Ltmp171-.Lfunc_begin1         @     jumps to .Ltmp171
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp170-.Lfunc_begin1         @ >> Call Site 4 <<
	.uleb128 .Ltmp172-.Ltmp170              @   Call between .Ltmp170 and .Ltmp172
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp172-.Lfunc_begin1         @ >> Call Site 5 <<
	.uleb128 .Ltmp173-.Ltmp172              @   Call between .Ltmp172 and .Ltmp173
	.uleb128 .Ltmp174-.Lfunc_begin1         @     jumps to .Ltmp174
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp175-.Lfunc_begin1         @ >> Call Site 6 <<
	.uleb128 .Ltmp176-.Ltmp175              @   Call between .Ltmp175 and .Ltmp176
	.uleb128 .Ltmp177-.Lfunc_begin1         @     jumps to .Ltmp177
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp176-.Lfunc_begin1         @ >> Call Site 7 <<
	.uleb128 .Lfunc_end1-.Ltmp176           @   Call between .Ltmp176 and .Lfunc_end1
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end1:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase0:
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
	ldr	r3, .LCPI2_0
	sub	r1, r2, #12
.LPC2_0:
	ldr	r3, [pc, r3]
	cmp	r1, r3
	bne	.LBB2_2
@ %bb.1:
	pop	{r4, pc}
.LBB2_2:
	ldr	r3, .LCPI2_1
	sub	r12, r2, #4
.LPC2_1:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB2_4
@ %bb.3:
	ldr	r3, [r12]
	sub	r4, r3, #1
	str	r4, [r12]
	b	.LBB2_7
.LBB2_4:
	dmb	ish
.LBB2_5:                                @ =>This Inner Loop Header: Depth=1
	ldrex	r3, [r12]
	sub	r4, r3, #1
	strex	r2, r4, [r12]
	cmp	r2, #0
	bne	.LBB2_5
@ %bb.6:
	dmb	ish
.LBB2_7:
	cmp	r3, #0
	popgt	{r4, pc}
.LBB2_8:
	mov	r4, r0
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r4
	pop	{r4, pc}
	.p2align	2
@ %bb.9:
.LCPI2_0:
.Ltmp384:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC2_0+8)-.Ltmp384)
.LCPI2_1:
.Ltmp385:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC2_1+8)-.Ltmp385)
.Lfunc_end2:
	.size	_ZNSsD2Ev, .Lfunc_end2-_ZNSsD2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6localeC2I1PIwEEERKS_PT_,"axG",%progbits,_ZNSt6localeC2I1PIwEEERKS_PT_,comdat
	.weak	_ZNSt6localeC2I1PIwEEERKS_PT_   @ -- Begin function _ZNSt6localeC2I1PIwEEERKS_PT_
	.p2align	2
	.type	_ZNSt6localeC2I1PIwEEERKS_PT_,%function
	.code	32                              @ @_ZNSt6localeC2I1PIwEEERKS_PT_
_ZNSt6localeC2I1PIwEEERKS_PT_:
.Lfunc_begin2:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	mov	r4, r0
	mov	r0, #20
	mov	r5, r2
	mov	r7, r1
	bl	_Znwj
	ldr	r1, [r7]
	mov	r6, r0
.Ltmp178:
	mov	r2, #1
	bl	_ZNSt6locale5_ImplC1ERKS0_j
.Ltmp179:
@ %bb.1:
	str	r6, [r4]
.Ltmp181:
	ldr	r1, .LCPI3_0
	mov	r0, r6
	mov	r2, r5
.LPC3_0:
	ldr	r1, [pc, r1]
	bl	_ZNSt6locale5_Impl16_M_install_facetEPKNS_2idEPKNS_5facetE
.Ltmp182:
@ %bb.2:
	ldr	r0, [r4]
	ldr	r1, [r0, #16]
	ldr	r0, [r1]
	cmp	r0, #0
	beq	.LBB3_4
@ %bb.3:
	bl	_ZdaPv
	ldr	r0, [r4]
	ldr	r1, [r0, #16]
.LBB3_4:
	mov	r0, #0
	str	r0, [r1]
	mov	r0, r4
	pop	{r4, r5, r6, r7, r11, pc}
.LBB3_5:
.Ltmp183:
	bl	__cxa_begin_catch
	ldr	r0, [r4]
	bl	_ZNSt6locale5_Impl19_M_remove_referenceEv
.Ltmp184:
	bl	__cxa_rethrow
.Ltmp185:
@ %bb.6:
.LBB3_7:
.Ltmp186:
.Ltmp187:
	bl	__cxa_end_catch
.Ltmp188:
	b	.LBB3_10
.LBB3_8:
.Ltmp189:
	bl	__clang_call_terminate
.LBB3_9:
.Ltmp180:
	mov	r0, r6
	bl	_ZdlPv
.LBB3_10:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.11:
.LCPI3_0:
.Ltmp386:
	.long	_ZNSt8numpunctIwE2idE(GOT_PREL)-((.LPC3_0+8)-.Ltmp386)
.Lfunc_end3:
	.size	_ZNSt6localeC2I1PIwEEERKS_PT_, .Lfunc_end3-_ZNSt6localeC2I1PIwEEERKS_PT_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table3:
.Lexception2:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.uleb128 .Lfunc_begin2-.Lfunc_begin2    @ >> Call Site 1 <<
	.uleb128 .Ltmp178-.Lfunc_begin2         @   Call between .Lfunc_begin2 and .Ltmp178
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp178-.Lfunc_begin2         @ >> Call Site 2 <<
	.uleb128 .Ltmp179-.Ltmp178              @   Call between .Ltmp178 and .Ltmp179
	.uleb128 .Ltmp180-.Lfunc_begin2         @     jumps to .Ltmp180
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp181-.Lfunc_begin2         @ >> Call Site 3 <<
	.uleb128 .Ltmp182-.Ltmp181              @   Call between .Ltmp181 and .Ltmp182
	.uleb128 .Ltmp183-.Lfunc_begin2         @     jumps to .Ltmp183
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp182-.Lfunc_begin2         @ >> Call Site 4 <<
	.uleb128 .Ltmp184-.Ltmp182              @   Call between .Ltmp182 and .Ltmp184
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp184-.Lfunc_begin2         @ >> Call Site 5 <<
	.uleb128 .Ltmp185-.Ltmp184              @   Call between .Ltmp184 and .Ltmp185
	.uleb128 .Ltmp186-.Lfunc_begin2         @     jumps to .Ltmp186
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp187-.Lfunc_begin2         @ >> Call Site 6 <<
	.uleb128 .Ltmp188-.Ltmp187              @   Call between .Ltmp187 and .Ltmp188
	.uleb128 .Ltmp189-.Lfunc_begin2         @     jumps to .Ltmp189
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp188-.Lfunc_begin2         @ >> Call Site 7 <<
	.uleb128 .Lfunc_end3-.Ltmp188           @   Call between .Ltmp188 and .Lfunc_end3
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end2:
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
	.section	.text._ZNSt6localeC2I2UpEERKS_PT_,"axG",%progbits,_ZNSt6localeC2I2UpEERKS_PT_,comdat
	.weak	_ZNSt6localeC2I2UpEERKS_PT_     @ -- Begin function _ZNSt6localeC2I2UpEERKS_PT_
	.p2align	2
	.type	_ZNSt6localeC2I2UpEERKS_PT_,%function
	.code	32                              @ @_ZNSt6localeC2I2UpEERKS_PT_
_ZNSt6localeC2I2UpEERKS_PT_:
.Lfunc_begin3:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	mov	r4, r0
	mov	r0, #20
	mov	r5, r2
	mov	r7, r1
	bl	_Znwj
	ldr	r1, [r7]
	mov	r6, r0
.Ltmp190:
	mov	r2, #1
	bl	_ZNSt6locale5_ImplC1ERKS0_j
.Ltmp191:
@ %bb.1:
	str	r6, [r4]
.Ltmp193:
	ldr	r1, .LCPI4_0
	mov	r0, r6
	mov	r2, r5
.LPC4_0:
	ldr	r1, [pc, r1]
	bl	_ZNSt6locale5_Impl16_M_install_facetEPKNS_2idEPKNS_5facetE
.Ltmp194:
@ %bb.2:
	ldr	r0, [r4]
	ldr	r1, [r0, #16]
	ldr	r0, [r1]
	cmp	r0, #0
	beq	.LBB4_4
@ %bb.3:
	bl	_ZdaPv
	ldr	r0, [r4]
	ldr	r1, [r0, #16]
.LBB4_4:
	mov	r0, #0
	str	r0, [r1]
	mov	r0, r4
	pop	{r4, r5, r6, r7, r11, pc}
.LBB4_5:
.Ltmp195:
	bl	__cxa_begin_catch
	ldr	r0, [r4]
	bl	_ZNSt6locale5_Impl19_M_remove_referenceEv
.Ltmp196:
	bl	__cxa_rethrow
.Ltmp197:
@ %bb.6:
.LBB4_7:
.Ltmp198:
.Ltmp199:
	bl	__cxa_end_catch
.Ltmp200:
	b	.LBB4_10
.LBB4_8:
.Ltmp201:
	bl	__clang_call_terminate
.LBB4_9:
.Ltmp192:
	mov	r0, r6
	bl	_ZdlPv
.LBB4_10:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.11:
.LCPI4_0:
.Ltmp387:
	.long	_ZNSt7collateIcE2idE(GOT_PREL)-((.LPC4_0+8)-.Ltmp387)
.Lfunc_end4:
	.size	_ZNSt6localeC2I2UpEERKS_PT_, .Lfunc_end4-_ZNSt6localeC2I2UpEERKS_PT_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table4:
.Lexception3:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.uleb128 .Lfunc_begin3-.Lfunc_begin3    @ >> Call Site 1 <<
	.uleb128 .Ltmp190-.Lfunc_begin3         @   Call between .Lfunc_begin3 and .Ltmp190
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp190-.Lfunc_begin3         @ >> Call Site 2 <<
	.uleb128 .Ltmp191-.Ltmp190              @   Call between .Ltmp190 and .Ltmp191
	.uleb128 .Ltmp192-.Lfunc_begin3         @     jumps to .Ltmp192
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp193-.Lfunc_begin3         @ >> Call Site 3 <<
	.uleb128 .Ltmp194-.Ltmp193              @   Call between .Ltmp193 and .Ltmp194
	.uleb128 .Ltmp195-.Lfunc_begin3         @     jumps to .Ltmp195
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp194-.Lfunc_begin3         @ >> Call Site 4 <<
	.uleb128 .Ltmp196-.Ltmp194              @   Call between .Ltmp194 and .Ltmp196
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp196-.Lfunc_begin3         @ >> Call Site 5 <<
	.uleb128 .Ltmp197-.Ltmp196              @   Call between .Ltmp196 and .Ltmp197
	.uleb128 .Ltmp198-.Lfunc_begin3         @     jumps to .Ltmp198
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp199-.Lfunc_begin3         @ >> Call Site 6 <<
	.uleb128 .Ltmp200-.Ltmp199              @   Call between .Ltmp199 and .Ltmp200
	.uleb128 .Ltmp201-.Lfunc_begin3         @     jumps to .Ltmp201
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp200-.Lfunc_begin3         @ >> Call Site 7 <<
	.uleb128 .Lfunc_end4-.Ltmp200           @   Call between .Ltmp200 and .Lfunc_end4
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end3:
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
	.section	.text._ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_,"axG",%progbits,_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_,comdat
	.weak	_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_ @ -- Begin function _ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_
	.p2align	2
	.type	_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_,%function
	.code	32                              @ @_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_
_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_:
.Lfunc_begin4:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#16
	sub	sp, sp, #16
	mov	r6, sp
	mov	r4, r1
	mov	r5, r0
	mov	r0, r6
	mov	r1, r2
	bl	_ZNSt6localeC1ERKS_
	add	r7, sp, #12
	mov	r1, r6
	mov	r0, r7
	bl	_ZNSt6localeC1ERKS_
	add	r0, sp, #4
	mov	r1, r7
	bl	_ZNSt6localeC1ERKS_
	mov	r0, r7
	bl	_ZNSt6localeD1Ev
	cmp	r5, r4
	beq	.LBB5_4
@ %bb.1:
	add	r6, sp, #12
	add	r1, sp, #4
	mov	r0, r6
	bl	_ZNSt6localeC1ERKS_
	sub	r0, r4, r5
	mov	r1, #62
	asr	r0, r0, #2
	clz	r0, r0
	sub	r2, r1, r0, lsl #1
.Ltmp202:
	mov	r0, r5
	mov	r1, r4
	mov	r3, r6
	bl	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_
.Ltmp203:
@ %bb.2:
	add	r0, sp, #12
	bl	_ZNSt6localeD1Ev
	add	r6, sp, #8
	add	r1, sp, #4
	mov	r0, r6
	bl	_ZNSt6localeC1ERKS_
.Ltmp205:
	mov	r0, r5
	mov	r1, r4
	mov	r2, r6
	bl	_ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
.Ltmp206:
@ %bb.3:
	add	r0, sp, #8
	bl	_ZNSt6localeD1Ev
.LBB5_4:
	add	r0, sp, #4
	bl	_ZNSt6localeD1Ev
	mov	r0, sp
	bl	_ZNSt6localeD1Ev
	add	sp, sp, #16
	pop	{r4, r5, r6, r7, r11, pc}
.LBB5_5:
.Ltmp207:
	b	.LBB5_7
.LBB5_6:
.Ltmp204:
.LBB5_7:
	mov	r0, r6
	bl	_ZNSt6localeD1Ev
	add	r0, sp, #4
	bl	_ZNSt6localeD1Ev
	mov	r0, sp
	bl	_ZNSt6localeD1Ev
	bl	__cxa_end_cleanup
.Lfunc_end5:
	.size	_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_, .Lfunc_end5-_ZSt4sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEESt6localeEvT_S8_T0_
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
	.uleb128 .Ltmp202-.Lfunc_begin4         @ >> Call Site 1 <<
	.uleb128 .Ltmp203-.Ltmp202              @   Call between .Ltmp202 and .Ltmp203
	.uleb128 .Ltmp204-.Lfunc_begin4         @     jumps to .Ltmp204
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp205-.Lfunc_begin4         @ >> Call Site 2 <<
	.uleb128 .Ltmp206-.Ltmp205              @   Call between .Ltmp205 and .Ltmp206
	.uleb128 .Ltmp207-.Lfunc_begin4         @     jumps to .Ltmp207
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp206-.Lfunc_begin4         @ >> Call Site 3 <<
	.uleb128 .Lfunc_end5-.Ltmp206           @   Call between .Ltmp206 and .Lfunc_end5
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end4:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E,"axG",%progbits,_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E,comdat
	.weak	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E @ -- Begin function _ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E
	.p2align	2
	.type	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E,%function
	.code	32                              @ @_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E
_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E:
.Lfunc_begin5:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#36
	sub	sp, sp, #36
	mov	r4, r0
	add	r0, sp, #28
	mov	r9, r1
	mov	r1, r4
	mov	r5, r2
	bl	_ZNSo6sentryC1ERSo
	ldrb	r0, [sp, #28]
	cmp	r0, #0
	beq	.LBB6_13
@ %bb.1:
	mov	r0, r5
	bl	strlen
	mov	r8, r0
	ldr	r0, [r4]
	ldr	r0, [r0, #-12]
	add	r0, r4, r0
	add	r1, r0, #108
	add	r0, sp, #20
	bl	_ZNSt6localeC1ERKS_
	ldr	r0, .LCPI6_0
.LPC6_0:
	ldr	r0, [pc, r0]
	bl	_ZNKSt6locale2id5_M_idEv
	ldr	r1, [sp, #20]
	ldr	r1, [r1, #4]
	ldr	r10, [r1, r0, lsl #2]
	cmp	r10, #0
	beq	.LBB6_20
@ %bb.2:
	add	r0, sp, #20
	bl	_ZNSt6localeD1Ev
	ldr	r0, [r4]
	ldr	r0, [r0, #-12]
	add	r6, r4, r0
	ldrb	r0, [r6, #117]
	ldr	r11, [r6, #120]
	cmp	r0, #0
	beq	.LBB6_4
@ %bb.3:
	ldrb	r0, [r6, #116]
	b	.LBB6_10
.LBB6_4:
	ldr	r7, [r6, #124]
	cmp	r7, #0
	beq	.LBB6_22
@ %bb.5:
	ldrb	r0, [r7, #28]
	cmp	r0, #0
	beq	.LBB6_7
@ %bb.6:
	ldrb	r0, [r7, #61]
	b	.LBB6_9
.LBB6_7:
.Ltmp208:
	mov	r0, r7
	bl	_ZNKSt5ctypeIcE13_M_widen_initEv
.Ltmp209:
@ %bb.8:
	ldr	r0, [r7]
	ldr	r2, [r0, #24]
.Ltmp210:
	mov	r0, r7
	mov	r1, #32
	blx	r2
.Ltmp211:
.LBB6_9:
	mov	r1, #1
	strb	r0, [r6, #116]
	strb	r1, [r6, #117]
.LBB6_10:
.Ltmp212:
	stmib	sp, {r0, r9}
	clz	r0, r11
	add	r1, r5, r8
	lsr	r3, r0, #5
	add	r0, sp, #20
	str	r1, [sp, #16]
	mov	r1, r10
	mov	r2, r11
	str	r6, [sp]
	str	r5, [sp, #12]
	bl	_ZNKSt8time_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE3putES3_RSt8ios_basecPK2tmPKcSB_
.Ltmp213:
@ %bb.11:
	ldrb	r0, [sp, #24]
	cmp	r0, #0
	beq	.LBB6_13
@ %bb.12:
	ldr	r0, [r4]
	ldr	r0, [r0, #-12]
	add	r0, r4, r0
	ldr	r1, [r0, #20]
	orr	r1, r1, #1
.Ltmp214:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.Ltmp215:
.LBB6_13:
	ldr	r0, [sp, #32]
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r5, r0, r1
	ldrb	r0, [r5, #13]
	tst	r0, #32
	beq	.LBB6_19
@ %bb.14:
	bl	_ZSt18uncaught_exceptionv
	cmp	r0, #0
	bne	.LBB6_19
@ %bb.15:
	ldr	r0, [r5, #120]
	cmp	r0, #0
	beq	.LBB6_19
@ %bb.16:
	ldr	r1, [r0]
	ldr	r1, [r1, #24]
.Ltmp236:
	blx	r1
.Ltmp237:
@ %bb.17:
	cmn	r0, #1
	bne	.LBB6_19
@ %bb.18:
	ldr	r0, [sp, #32]
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r0, r0, r1
	ldr	r1, [r0, #20]
	orr	r1, r1, #1
.Ltmp238:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.Ltmp239:
.LBB6_19:
	mov	r0, r4
	add	sp, sp, #36
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB6_20:
.Ltmp219:
	bl	_ZSt16__throw_bad_castv
.Ltmp220:
@ %bb.21:
.LBB6_22:
.Ltmp216:
	bl	_ZSt16__throw_bad_castv
.Ltmp217:
@ %bb.23:
.LBB6_24:
.Ltmp240:
	bl	__clang_call_terminate
.LBB6_25:
.Ltmp221:
	mov	r6, r0
	add	r0, sp, #20
	mov	r5, r1
	bl	_ZNSt6localeD1Ev
	b	.LBB6_27
.LBB6_26:
.Ltmp218:
	mov	r5, r1
	mov	r6, r0
.LBB6_27:
	mov	r0, r6
	bl	__cxa_begin_catch
	ldr	r0, [r4]
	cmp	r5, #2
	ldr	r0, [r0, #-12]
	add	r0, r4, r0
	ldr	r1, [r0, #20]
	orr	r1, r1, #1
	str	r1, [r0, #20]
	beq	.LBB6_30
@ %bb.28:
	ldrb	r0, [r0, #16]
	tst	r0, #1
	bne	.LBB6_32
@ %bb.29:
.Ltmp227:
	bl	__cxa_end_catch
.Ltmp228:
	b	.LBB6_13
.LBB6_30:
.Ltmp230:
	bl	__cxa_rethrow
.Ltmp231:
@ %bb.31:
.LBB6_32:
.Ltmp222:
	bl	__cxa_rethrow
.Ltmp223:
@ %bb.33:
.LBB6_34:
.Ltmp224:
.Ltmp225:
	bl	__cxa_end_catch
.Ltmp226:
	b	.LBB6_38
.LBB6_35:
.Ltmp232:
.Ltmp233:
	bl	__cxa_end_catch
.Ltmp234:
	b	.LBB6_38
.LBB6_36:
.Ltmp235:
	bl	__clang_call_terminate
.LBB6_37:
.Ltmp229:
.LBB6_38:
	add	r0, sp, #28
	bl	_ZNSo6sentryD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.39:
.LCPI6_0:
.Ltmp388:
	.long	_ZNSt8time_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE2idE(GOT_PREL)-((.LPC6_0+8)-.Ltmp388)
.Lfunc_end6:
	.size	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E, .Lfunc_end6-_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_St9_Put_timeIS3_E
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table6:
.Lexception5:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase3-.Lttbaseref3
.Lttbaseref3:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.uleb128 .Lfunc_begin5-.Lfunc_begin5    @ >> Call Site 1 <<
	.uleb128 .Ltmp208-.Lfunc_begin5         @   Call between .Lfunc_begin5 and .Ltmp208
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp208-.Lfunc_begin5         @ >> Call Site 2 <<
	.uleb128 .Ltmp213-.Ltmp208              @   Call between .Ltmp208 and .Ltmp213
	.uleb128 .Ltmp218-.Lfunc_begin5         @     jumps to .Ltmp218
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp214-.Lfunc_begin5         @ >> Call Site 3 <<
	.uleb128 .Ltmp215-.Ltmp214              @   Call between .Ltmp214 and .Ltmp215
	.uleb128 .Ltmp229-.Lfunc_begin5         @     jumps to .Ltmp229
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp236-.Lfunc_begin5         @ >> Call Site 4 <<
	.uleb128 .Ltmp239-.Ltmp236              @   Call between .Ltmp236 and .Ltmp239
	.uleb128 .Ltmp240-.Lfunc_begin5         @     jumps to .Ltmp240
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp219-.Lfunc_begin5         @ >> Call Site 5 <<
	.uleb128 .Ltmp220-.Ltmp219              @   Call between .Ltmp219 and .Ltmp220
	.uleb128 .Ltmp221-.Lfunc_begin5         @     jumps to .Ltmp221
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp216-.Lfunc_begin5         @ >> Call Site 6 <<
	.uleb128 .Ltmp217-.Ltmp216              @   Call between .Ltmp216 and .Ltmp217
	.uleb128 .Ltmp218-.Lfunc_begin5         @     jumps to .Ltmp218
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp217-.Lfunc_begin5         @ >> Call Site 7 <<
	.uleb128 .Ltmp227-.Ltmp217              @   Call between .Ltmp217 and .Ltmp227
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp227-.Lfunc_begin5         @ >> Call Site 8 <<
	.uleb128 .Ltmp228-.Ltmp227              @   Call between .Ltmp227 and .Ltmp228
	.uleb128 .Ltmp229-.Lfunc_begin5         @     jumps to .Ltmp229
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp230-.Lfunc_begin5         @ >> Call Site 9 <<
	.uleb128 .Ltmp231-.Ltmp230              @   Call between .Ltmp230 and .Ltmp231
	.uleb128 .Ltmp232-.Lfunc_begin5         @     jumps to .Ltmp232
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp222-.Lfunc_begin5         @ >> Call Site 10 <<
	.uleb128 .Ltmp223-.Ltmp222              @   Call between .Ltmp222 and .Ltmp223
	.uleb128 .Ltmp224-.Lfunc_begin5         @     jumps to .Ltmp224
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp225-.Lfunc_begin5         @ >> Call Site 11 <<
	.uleb128 .Ltmp234-.Ltmp225              @   Call between .Ltmp225 and .Ltmp234
	.uleb128 .Ltmp235-.Lfunc_begin5         @     jumps to .Ltmp235
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp234-.Lfunc_begin5         @ >> Call Site 12 <<
	.uleb128 .Lfunc_end6-.Ltmp234           @   Call between .Ltmp234 and .Lfunc_end6
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end5:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.byte	2                               @ >> Action Record 2 <<
                                        @   Catch TypeInfo 2
	.byte	125                             @   Continue to action 1
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	_ZTIN10__cxxabiv115__forced_unwindE(target2) @ TypeInfo 2
	.long	0                               @ TypeInfo 1
.Lttbase3:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E,"axG",%progbits,_ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E,comdat
	.weak	_ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E @ -- Begin function _ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E
	.p2align	2
	.type	_ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E,%function
	.code	32                              @ @_ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E
_ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E:
.Lfunc_begin6:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#44
	sub	sp, sp, #44
	mov	r4, r0
	add	r0, sp, #36
	mov	r9, r1
	mov	r1, r4
	mov	r8, r2
	bl	_ZNSo6sentryC1ERSo
	ldrb	r0, [sp, #36]
	cmp	r0, #0
	beq	.LBB7_14
@ %bb.1:
	ldr	r0, [r4]
	ldr	r0, [r0, #-12]
	add	r0, r4, r0
	add	r1, r0, #108
	add	r0, sp, #28
	bl	_ZNSt6localeC1ERKS_
	ldr	r0, .LCPI7_0
.LPC7_0:
	ldr	r0, [pc, r0]
	bl	_ZNKSt6locale2id5_M_idEv
	ldr	r1, [sp, #28]
	ldr	r1, [r1, #4]
	ldr	r11, [r1, r0, lsl #2]
	cmp	r11, #0
	beq	.LBB7_21
@ %bb.2:
	add	r0, sp, #28
	bl	_ZNSt6localeD1Ev
	ldr	r0, [r4]
	ldr	r0, [r0, #-12]
	add	r5, r4, r0
	ldrb	r0, [r5, #117]
	ldr	r10, [r5, #120]
	cmp	r0, #0
	beq	.LBB7_4
@ %bb.3:
	ldrb	r6, [r5, #116]
	b	.LBB7_11
.LBB7_4:
	ldr	r6, [r5, #124]
	cmp	r6, #0
	beq	.LBB7_23
@ %bb.5:
	ldrb	r0, [r6, #28]
	cmp	r0, #0
	beq	.LBB7_7
@ %bb.6:
	ldrb	r6, [r6, #61]
	b	.LBB7_10
.LBB7_7:
.Ltmp241:
	mov	r0, r6
	bl	_ZNKSt5ctypeIcE13_M_widen_initEv
.Ltmp242:
@ %bb.8:
	ldr	r0, [r6]
	ldr	r2, [r0, #24]
.Ltmp243:
	mov	r0, r6
	mov	r1, #32
	blx	r2
.Ltmp244:
@ %bb.9:
	mov	r6, r0
.LBB7_10:
	mov	r0, #1
	strb	r6, [r5, #116]
	strb	r0, [r5, #117]
.LBB7_11:
	ldr	r0, [r9]
	bl	__aeabi_i2d
	ldr	r2, [r11]
	ldr	r7, [r2, #8]
.Ltmp245:
	strd	r0, r1, [sp, #16]
	and	r0, r8, #1
	stm	sp, {r0, r5, r6}
	clz	r0, r10
	mov	r1, r11
	lsr	r3, r0, #5
	add	r0, sp, #28
	mov	r2, r10
	blx	r7
.Ltmp246:
@ %bb.12:
	ldrb	r0, [sp, #32]
	cmp	r0, #0
	beq	.LBB7_14
@ %bb.13:
	ldr	r0, [r4]
	ldr	r0, [r0, #-12]
	add	r0, r4, r0
	ldr	r1, [r0, #20]
	orr	r1, r1, #1
.Ltmp247:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.Ltmp248:
.LBB7_14:
	ldr	r0, [sp, #40]
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r5, r0, r1
	ldrb	r0, [r5, #13]
	tst	r0, #32
	beq	.LBB7_20
@ %bb.15:
	bl	_ZSt18uncaught_exceptionv
	cmp	r0, #0
	bne	.LBB7_20
@ %bb.16:
	ldr	r0, [r5, #120]
	cmp	r0, #0
	beq	.LBB7_20
@ %bb.17:
	ldr	r1, [r0]
	ldr	r1, [r1, #24]
.Ltmp269:
	blx	r1
.Ltmp270:
@ %bb.18:
	cmn	r0, #1
	bne	.LBB7_20
@ %bb.19:
	ldr	r0, [sp, #40]
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r0, r0, r1
	ldr	r1, [r0, #20]
	orr	r1, r1, #1
.Ltmp271:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.Ltmp272:
.LBB7_20:
	mov	r0, r4
	add	sp, sp, #44
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB7_21:
.Ltmp252:
	bl	_ZSt16__throw_bad_castv
.Ltmp253:
@ %bb.22:
.LBB7_23:
.Ltmp249:
	bl	_ZSt16__throw_bad_castv
.Ltmp250:
@ %bb.24:
.LBB7_25:
.Ltmp273:
	bl	__clang_call_terminate
.LBB7_26:
.Ltmp254:
	mov	r6, r0
	add	r0, sp, #28
	mov	r5, r1
	bl	_ZNSt6localeD1Ev
	b	.LBB7_28
.LBB7_27:
.Ltmp251:
	mov	r5, r1
	mov	r6, r0
.LBB7_28:
	mov	r0, r6
	bl	__cxa_begin_catch
	ldr	r0, [r4]
	cmp	r5, #2
	ldr	r0, [r0, #-12]
	add	r0, r4, r0
	ldr	r1, [r0, #20]
	orr	r1, r1, #1
	str	r1, [r0, #20]
	beq	.LBB7_31
@ %bb.29:
	ldrb	r0, [r0, #16]
	tst	r0, #1
	bne	.LBB7_33
@ %bb.30:
.Ltmp260:
	bl	__cxa_end_catch
.Ltmp261:
	b	.LBB7_14
.LBB7_31:
.Ltmp263:
	bl	__cxa_rethrow
.Ltmp264:
@ %bb.32:
.LBB7_33:
.Ltmp255:
	bl	__cxa_rethrow
.Ltmp256:
@ %bb.34:
.LBB7_35:
.Ltmp257:
.Ltmp258:
	bl	__cxa_end_catch
.Ltmp259:
	b	.LBB7_39
.LBB7_36:
.Ltmp265:
.Ltmp266:
	bl	__cxa_end_catch
.Ltmp267:
	b	.LBB7_39
.LBB7_37:
.Ltmp268:
	bl	__clang_call_terminate
.LBB7_38:
.Ltmp262:
.LBB7_39:
	add	r0, sp, #36
	bl	_ZNSo6sentryD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.40:
.LCPI7_0:
.Ltmp389:
	.long	_ZNSt9money_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE2idE(GOT_PREL)-((.LPC7_0+8)-.Ltmp389)
.Lfunc_end7:
	.size	_ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E, .Lfunc_end7-_ZStlsIcSt11char_traitsIcEiERSt13basic_ostreamIT_T0_ES6_St10_Put_moneyIT1_E
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table7:
.Lexception6:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase4-.Lttbaseref4
.Lttbaseref4:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.uleb128 .Lfunc_begin6-.Lfunc_begin6    @ >> Call Site 1 <<
	.uleb128 .Ltmp241-.Lfunc_begin6         @   Call between .Lfunc_begin6 and .Ltmp241
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp241-.Lfunc_begin6         @ >> Call Site 2 <<
	.uleb128 .Ltmp244-.Ltmp241              @   Call between .Ltmp241 and .Ltmp244
	.uleb128 .Ltmp251-.Lfunc_begin6         @     jumps to .Ltmp251
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp244-.Lfunc_begin6         @ >> Call Site 3 <<
	.uleb128 .Ltmp245-.Ltmp244              @   Call between .Ltmp244 and .Ltmp245
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp245-.Lfunc_begin6         @ >> Call Site 4 <<
	.uleb128 .Ltmp246-.Ltmp245              @   Call between .Ltmp245 and .Ltmp246
	.uleb128 .Ltmp251-.Lfunc_begin6         @     jumps to .Ltmp251
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp247-.Lfunc_begin6         @ >> Call Site 5 <<
	.uleb128 .Ltmp248-.Ltmp247              @   Call between .Ltmp247 and .Ltmp248
	.uleb128 .Ltmp262-.Lfunc_begin6         @     jumps to .Ltmp262
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp269-.Lfunc_begin6         @ >> Call Site 6 <<
	.uleb128 .Ltmp272-.Ltmp269              @   Call between .Ltmp269 and .Ltmp272
	.uleb128 .Ltmp273-.Lfunc_begin6         @     jumps to .Ltmp273
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp252-.Lfunc_begin6         @ >> Call Site 7 <<
	.uleb128 .Ltmp253-.Ltmp252              @   Call between .Ltmp252 and .Ltmp253
	.uleb128 .Ltmp254-.Lfunc_begin6         @     jumps to .Ltmp254
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp249-.Lfunc_begin6         @ >> Call Site 8 <<
	.uleb128 .Ltmp250-.Ltmp249              @   Call between .Ltmp249 and .Ltmp250
	.uleb128 .Ltmp251-.Lfunc_begin6         @     jumps to .Ltmp251
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp250-.Lfunc_begin6         @ >> Call Site 9 <<
	.uleb128 .Ltmp260-.Ltmp250              @   Call between .Ltmp250 and .Ltmp260
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp260-.Lfunc_begin6         @ >> Call Site 10 <<
	.uleb128 .Ltmp261-.Ltmp260              @   Call between .Ltmp260 and .Ltmp261
	.uleb128 .Ltmp262-.Lfunc_begin6         @     jumps to .Ltmp262
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp263-.Lfunc_begin6         @ >> Call Site 11 <<
	.uleb128 .Ltmp264-.Ltmp263              @   Call between .Ltmp263 and .Ltmp264
	.uleb128 .Ltmp265-.Lfunc_begin6         @     jumps to .Ltmp265
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp255-.Lfunc_begin6         @ >> Call Site 12 <<
	.uleb128 .Ltmp256-.Ltmp255              @   Call between .Ltmp255 and .Ltmp256
	.uleb128 .Ltmp257-.Lfunc_begin6         @     jumps to .Ltmp257
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp258-.Lfunc_begin6         @ >> Call Site 13 <<
	.uleb128 .Ltmp267-.Ltmp258              @   Call between .Ltmp258 and .Ltmp267
	.uleb128 .Ltmp268-.Lfunc_begin6         @     jumps to .Ltmp268
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp267-.Lfunc_begin6         @ >> Call Site 14 <<
	.uleb128 .Lfunc_end7-.Ltmp267           @   Call between .Ltmp267 and .Lfunc_end7
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end6:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.byte	2                               @ >> Action Record 2 <<
                                        @   Catch TypeInfo 2
	.byte	125                             @   Continue to action 1
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	_ZTIN10__cxxabiv115__forced_unwindE(target2) @ TypeInfo 2
	.long	0                               @ TypeInfo 1
.Lttbase4:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6vectorISsSaISsEED2Ev,"axG",%progbits,_ZNSt6vectorISsSaISsEED2Ev,comdat
	.weak	_ZNSt6vectorISsSaISsEED2Ev      @ -- Begin function _ZNSt6vectorISsSaISsEED2Ev
	.p2align	2
	.type	_ZNSt6vectorISsSaISsEED2Ev,%function
	.code	32                              @ @_ZNSt6vectorISsSaISsEED2Ev
_ZNSt6vectorISsSaISsEED2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	ldrd	r4, r5, [r0]
	cmp	r4, r5
	beq	.LBB8_12
@ %bb.1:
	ldr	r6, .LCPI8_0
.LPC8_0:
	ldr	r6, [pc, r6]
	ldr	r9, .LCPI8_1
.LPC8_1:
	ldr	r9, [pc, r9]
.LBB8_2:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB8_7 Depth 2
	ldr	r2, [r4]
	sub	r1, r2, #12
	cmp	r1, r6
	bne	.LBB8_4
.LBB8_3:                                @   in Loop: Header=BB8_2 Depth=1
	add	r4, r4, #4
	cmp	r4, r5
	bne	.LBB8_2
	b	.LBB8_11
.LBB8_4:                                @   in Loop: Header=BB8_2 Depth=1
	ldrb	r3, [r9]
	sub	r12, r2, #4
	cmp	r3, #0
	beq	.LBB8_6
@ %bb.5:                                @   in Loop: Header=BB8_2 Depth=1
	ldr	r3, [r12]
	sub	r7, r3, #1
	str	r7, [r12]
	b	.LBB8_9
.LBB8_6:                                @   in Loop: Header=BB8_2 Depth=1
	dmb	ish
.LBB8_7:                                @   Parent Loop BB8_2 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r3, [r12]
	sub	r7, r3, #1
	strex	r2, r7, [r12]
	cmp	r2, #0
	bne	.LBB8_7
@ %bb.8:                                @   in Loop: Header=BB8_2 Depth=1
	dmb	ish
.LBB8_9:                                @   in Loop: Header=BB8_2 Depth=1
	cmp	r3, #0
	bgt	.LBB8_3
@ %bb.10:                               @   in Loop: Header=BB8_2 Depth=1
	mov	r8, r0
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r8
	b	.LBB8_3
.LBB8_11:
	ldr	r4, [r0]
.LBB8_12:
	cmp	r4, #0
	beq	.LBB8_14
@ %bb.13:
	mov	r5, r0
	mov	r0, r4
	bl	_ZdlPv
	mov	r0, r5
.LBB8_14:
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
	.p2align	2
@ %bb.15:
.LCPI8_0:
.Ltmp390:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC8_0+8)-.Ltmp390)
.LCPI8_1:
.Ltmp391:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC8_1+8)-.Ltmp391)
.Lfunc_end8:
	.size	_ZNSt6vectorISsSaISsEED2Ev, .Lfunc_end8-_ZNSt6vectorISsSaISsEED2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSbIwSt11char_traitsIwESaIwEED2Ev,"axG",%progbits,_ZNSbIwSt11char_traitsIwESaIwEED2Ev,comdat
	.weak	_ZNSbIwSt11char_traitsIwESaIwEED2Ev @ -- Begin function _ZNSbIwSt11char_traitsIwESaIwEED2Ev
	.p2align	2
	.type	_ZNSbIwSt11char_traitsIwESaIwEED2Ev,%function
	.code	32                              @ @_ZNSbIwSt11char_traitsIwESaIwEED2Ev
_ZNSbIwSt11char_traitsIwESaIwEED2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r2, [r0]
	ldr	r3, .LCPI9_0
	sub	r1, r2, #12
.LPC9_0:
	ldr	r3, [pc, r3]
	cmp	r1, r3
	bne	.LBB9_2
@ %bb.1:
	pop	{r4, pc}
.LBB9_2:
	ldr	r3, .LCPI9_1
	sub	r12, r2, #4
.LPC9_1:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB9_4
@ %bb.3:
	ldr	r3, [r12]
	sub	r4, r3, #1
	str	r4, [r12]
	b	.LBB9_7
.LBB9_4:
	dmb	ish
.LBB9_5:                                @ =>This Inner Loop Header: Depth=1
	ldrex	r3, [r12]
	sub	r4, r3, #1
	strex	r2, r4, [r12]
	cmp	r2, #0
	bne	.LBB9_5
@ %bb.6:
	dmb	ish
.LBB9_7:
	cmp	r3, #0
	popgt	{r4, pc}
.LBB9_8:
	mov	r4, r0
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r4
	pop	{r4, pc}
	.p2align	2
@ %bb.9:
.LCPI9_0:
.Ltmp392:
	.long	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC9_0+8)-.Ltmp392)
.LCPI9_1:
.Ltmp393:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC9_1+8)-.Ltmp393)
.Lfunc_end9:
	.size	_ZNSbIwSt11char_traitsIwESaIwEED2Ev, .Lfunc_end9-_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZN1PIcED0Ev,"axG",%progbits,_ZN1PIcED0Ev,comdat
	.weak	_ZN1PIcED0Ev                    @ -- Begin function _ZN1PIcED0Ev
	.p2align	2
	.type	_ZN1PIcED0Ev,%function
	.code	32                              @ @_ZN1PIcED0Ev
_ZN1PIcED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt8numpunctIcED2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end10:
	.size	_ZN1PIcED0Ev, .Lfunc_end10-_ZN1PIcED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNK1PIcE16do_decimal_pointEv,"axG",%progbits,_ZNK1PIcE16do_decimal_pointEv,comdat
	.weak	_ZNK1PIcE16do_decimal_pointEv   @ -- Begin function _ZNK1PIcE16do_decimal_pointEv
	.p2align	2
	.type	_ZNK1PIcE16do_decimal_pointEv,%function
	.code	32                              @ @_ZNK1PIcE16do_decimal_pointEv
_ZNK1PIcE16do_decimal_pointEv:
	.fnstart
@ %bb.0:
	mov	r0, #44
	bx	lr
.Lfunc_end11:
	.size	_ZNK1PIcE16do_decimal_pointEv, .Lfunc_end11-_ZNK1PIcE16do_decimal_pointEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNK1PIcE16do_thousands_sepEv,"axG",%progbits,_ZNK1PIcE16do_thousands_sepEv,comdat
	.weak	_ZNK1PIcE16do_thousands_sepEv   @ -- Begin function _ZNK1PIcE16do_thousands_sepEv
	.p2align	2
	.type	_ZNK1PIcE16do_thousands_sepEv,%function
	.code	32                              @ @_ZNK1PIcE16do_thousands_sepEv
_ZNK1PIcE16do_thousands_sepEv:
	.fnstart
@ %bb.0:
	mov	r0, #39
	bx	lr
.Lfunc_end12:
	.size	_ZNK1PIcE16do_thousands_sepEv, .Lfunc_end12-_ZNK1PIcE16do_thousands_sepEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNK1PIcE11do_groupingEv,"axG",%progbits,_ZNK1PIcE11do_groupingEv,comdat
	.weak	_ZNK1PIcE11do_groupingEv        @ -- Begin function _ZNK1PIcE11do_groupingEv
	.p2align	2
	.type	_ZNK1PIcE11do_groupingEv,%function
	.code	32                              @ @_ZNK1PIcE11do_groupingEv
_ZNK1PIcE11do_groupingEv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r4, r0
	mov	r0, #14
	bl	_Znwj
	mov	r2, #1
	mov	r5, #0
	mov	r1, #3
	mov	r3, r0
	str	r2, [r0, #4]
	str	r5, [r0, #8]
	strb	r1, [r3, #12]!
	ldr	r1, .LCPI13_0
.LPC13_0:
	ldr	r1, [pc, r1]
	str	r3, [r4]
	cmp	r0, r1
	strbne	r5, [r0, #13]
	strne	r2, [r0]
	pop	{r4, r5, r11, pc}
	.p2align	2
@ %bb.1:
.LCPI13_0:
.Ltmp394:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC13_0+8)-.Ltmp394)
.Lfunc_end13:
	.size	_ZNK1PIcE11do_groupingEv, .Lfunc_end13-_ZNK1PIcE11do_groupingEv
	.fnend
                                        @ -- End function
	.section	.text._ZNK1PIcE11do_truenameEv,"axG",%progbits,_ZNK1PIcE11do_truenameEv,comdat
	.weak	_ZNK1PIcE11do_truenameEv        @ -- Begin function _ZNK1PIcE11do_truenameEv
	.p2align	2
	.type	_ZNK1PIcE11do_truenameEv,%function
	.code	32                              @ @_ZNK1PIcE11do_truenameEv
_ZNK1PIcE11do_truenameEv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r4, r0
	mov	r0, #16
	bl	_Znwj
	mov	r3, #121
	mov	r2, #3
	strb	r3, [r0, #14]
	mov	r5, #0
	movw	r1, #31097
	mov	r3, r0
	str	r2, [r0, #4]
	str	r5, [r0, #8]
	strh	r1, [r3, #12]!
	ldr	r1, .LCPI14_0
.LPC14_0:
	ldr	r1, [pc, r1]
	str	r3, [r4]
	cmp	r0, r1
	strbne	r5, [r0, #15]
	strne	r2, [r0]
	pop	{r4, r5, r11, pc}
	.p2align	2
@ %bb.1:
.LCPI14_0:
.Ltmp395:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC14_0+8)-.Ltmp395)
.Lfunc_end14:
	.size	_ZNK1PIcE11do_truenameEv, .Lfunc_end14-_ZNK1PIcE11do_truenameEv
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
.Lfunc_end15:
	.size	__clang_call_terminate, .Lfunc_end15-__clang_call_terminate
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN1PIwED0Ev,"axG",%progbits,_ZN1PIwED0Ev,comdat
	.weak	_ZN1PIwED0Ev                    @ -- Begin function _ZN1PIwED0Ev
	.p2align	2
	.type	_ZN1PIwED0Ev,%function
	.code	32                              @ @_ZN1PIwED0Ev
_ZN1PIwED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt8numpunctIwED2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end16:
	.size	_ZN1PIwED0Ev, .Lfunc_end16-_ZN1PIwED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNK1PIwE16do_decimal_pointEv,"axG",%progbits,_ZNK1PIwE16do_decimal_pointEv,comdat
	.weak	_ZNK1PIwE16do_decimal_pointEv   @ -- Begin function _ZNK1PIwE16do_decimal_pointEv
	.p2align	2
	.type	_ZNK1PIwE16do_decimal_pointEv,%function
	.code	32                              @ @_ZNK1PIwE16do_decimal_pointEv
_ZNK1PIwE16do_decimal_pointEv:
	.fnstart
@ %bb.0:
	mov	r0, #44
	bx	lr
.Lfunc_end17:
	.size	_ZNK1PIwE16do_decimal_pointEv, .Lfunc_end17-_ZNK1PIwE16do_decimal_pointEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNK1PIwE16do_thousands_sepEv,"axG",%progbits,_ZNK1PIwE16do_thousands_sepEv,comdat
	.weak	_ZNK1PIwE16do_thousands_sepEv   @ -- Begin function _ZNK1PIwE16do_thousands_sepEv
	.p2align	2
	.type	_ZNK1PIwE16do_thousands_sepEv,%function
	.code	32                              @ @_ZNK1PIwE16do_thousands_sepEv
_ZNK1PIwE16do_thousands_sepEv:
	.fnstart
@ %bb.0:
	mov	r0, #39
	bx	lr
.Lfunc_end18:
	.size	_ZNK1PIwE16do_thousands_sepEv, .Lfunc_end18-_ZNK1PIwE16do_thousands_sepEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNK1PIwE11do_groupingEv,"axG",%progbits,_ZNK1PIwE11do_groupingEv,comdat
	.weak	_ZNK1PIwE11do_groupingEv        @ -- Begin function _ZNK1PIwE11do_groupingEv
	.p2align	2
	.type	_ZNK1PIwE11do_groupingEv,%function
	.code	32                              @ @_ZNK1PIwE11do_groupingEv
_ZNK1PIwE11do_groupingEv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r4, r0
	mov	r0, #14
	bl	_Znwj
	mov	r2, #1
	mov	r5, #0
	mov	r1, #3
	mov	r3, r0
	str	r2, [r0, #4]
	str	r5, [r0, #8]
	strb	r1, [r3, #12]!
	ldr	r1, .LCPI19_0
.LPC19_0:
	ldr	r1, [pc, r1]
	str	r3, [r4]
	cmp	r0, r1
	strbne	r5, [r0, #13]
	strne	r2, [r0]
	pop	{r4, r5, r11, pc}
	.p2align	2
@ %bb.1:
.LCPI19_0:
.Ltmp396:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC19_0+8)-.Ltmp396)
.Lfunc_end19:
	.size	_ZNK1PIwE11do_groupingEv, .Lfunc_end19-_ZNK1PIwE11do_groupingEv
	.fnend
                                        @ -- End function
	.section	.text._ZNK1PIwE11do_truenameEv,"axG",%progbits,_ZNK1PIwE11do_truenameEv,comdat
	.weak	_ZNK1PIwE11do_truenameEv        @ -- Begin function _ZNK1PIwE11do_truenameEv
	.p2align	2
	.type	_ZNK1PIwE11do_truenameEv,%function
	.code	32                              @ @_ZNK1PIwE11do_truenameEv
_ZNK1PIwE11do_truenameEv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r0, #28
	bl	_Znwj
	add	r6, r0, #12
	mov	r5, r0
	mov	r8, #3
	mov	r7, #0
	mov	r0, r6
	mov	r1, #121
	mov	r2, #3
	str	r8, [r5, #4]
	str	r7, [r5, #8]
	bl	wmemset
	ldr	r0, .LCPI20_0
.LPC20_0:
	ldr	r0, [pc, r0]
	cmp	r5, r0
	bne	.LBB20_2
@ %bb.1:
	str	r6, [r4]
	pop	{r4, r5, r6, r7, r8, pc}
.LBB20_2:
	str	r7, [r5, #24]
	str	r8, [r5]
	str	r7, [r5, #8]
	str	r6, [r4]
	pop	{r4, r5, r6, r7, r8, pc}
	.p2align	2
@ %bb.3:
.LCPI20_0:
.Ltmp397:
	.long	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC20_0+8)-.Ltmp397)
.Lfunc_end20:
	.size	_ZNK1PIwE11do_truenameEv, .Lfunc_end20-_ZNK1PIwE11do_truenameEv
	.fnend
                                        @ -- End function
	.section	.text._ZN2UpD0Ev,"axG",%progbits,_ZN2UpD0Ev,comdat
	.weak	_ZN2UpD0Ev                      @ -- Begin function _ZN2UpD0Ev
	.p2align	2
	.type	_ZN2UpD0Ev,%function
	.code	32                              @ @_ZN2UpD0Ev
_ZN2UpD0Ev:
.Lfunc_begin7:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .LCPI21_0
.LPC21_0:
	ldr	r0, [pc, r0]
	add	r1, r0, #8
	mov	r0, r4
	str	r1, [r0], #8
.Ltmp274:
	bl	_ZNSt6locale5facet19_S_destroy_c_localeERP15__locale_struct
.Ltmp275:
@ %bb.1:
	mov	r0, r4
	bl	_ZNSt6locale5facetD2Ev
	pop	{r4, lr}
	b	_ZdlPv
.LBB21_2:
.Ltmp276:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.3:
.LCPI21_0:
.Ltmp398:
	.long	_ZTVSt7collateIcE(GOT_PREL)-((.LPC21_0+8)-.Ltmp398)
.Lfunc_end21:
	.size	_ZN2UpD0Ev, .Lfunc_end21-_ZN2UpD0Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table21:
.Lexception7:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase5-.Lttbaseref5
.Lttbaseref5:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end7-.Lcst_begin7
.Lcst_begin7:
	.uleb128 .Ltmp274-.Lfunc_begin7         @ >> Call Site 1 <<
	.uleb128 .Ltmp275-.Ltmp274              @   Call between .Ltmp274 and .Ltmp275
	.uleb128 .Ltmp276-.Lfunc_begin7         @     jumps to .Ltmp276
	.byte	1                               @   On action: 1
.Lcst_end7:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase5:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNK2Up10do_compareEPKcS1_S1_S1_,"axG",%progbits,_ZNK2Up10do_compareEPKcS1_S1_S1_,comdat
	.weak	_ZNK2Up10do_compareEPKcS1_S1_S1_ @ -- Begin function _ZNK2Up10do_compareEPKcS1_S1_S1_
	.p2align	2
	.type	_ZNK2Up10do_compareEPKcS1_S1_S1_,%function
	.code	32                              @ @_ZNK2Up10do_compareEPKcS1_S1_S1_
_ZNK2Up10do_compareEPKcS1_S1_S1_:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.pad	#8
	sub	sp, sp, #8
	ldr	r12, [sp, #16]
	str	r12, [sp]
	bl	_ZNKSt7collateIcE10do_compareEPKcS2_S2_S2_
	rsb	r0, r0, #0
	add	sp, sp, #8
	pop	{r11, pc}
.Lfunc_end22:
	.size	_ZNK2Up10do_compareEPKcS1_S1_S1_, .Lfunc_end22-_ZNK2Up10do_compareEPKcS1_S1_S1_
	.fnend
                                        @ -- End function
	.section	.text._ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_,"axG",%progbits,_ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_,comdat
	.weak	_ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_ @ -- Begin function _ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_
	.p2align	2
	.type	_ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_,%function
	.code	32                              @ @_ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_
_ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_:
.Lfunc_begin8:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r8, r2
	cmp	r0, r1
	beq	.LBB23_11
@ %bb.1:
	ldr	r4, .LCPI23_0
	add	r9, sp, #7
	mov	r6, r1
	mov	r7, r0
	mov	r5, r8
.LPC23_0:
	ldr	r4, [pc, r4]
	ldr	r10, .LCPI23_1
.LPC23_1:
	ldr	r10, [pc, r10]
	b	.LBB23_4
.LBB23_2:                               @   in Loop: Header=BB23_4 Depth=1
.Ltmp277:
	mov	r0, r1
	mov	r1, r9
	mov	r2, #0
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEj
.Ltmp278:
.LBB23_3:                               @   in Loop: Header=BB23_4 Depth=1
	add	r7, r7, #4
	str	r0, [r5], #4
	cmp	r7, r6
	beq	.LBB23_12
.LBB23_4:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB23_9 Depth 2
	ldr	r0, [r7]
	sub	r1, r0, #12
	ldr	r2, [r0, #-4]
	cmp	r2, #0
	bmi	.LBB23_2
@ %bb.5:                                @   in Loop: Header=BB23_4 Depth=1
	cmp	r1, r4
	beq	.LBB23_3
@ %bb.6:                                @   in Loop: Header=BB23_4 Depth=1
	ldrb	r3, [r10]
	sub	r1, r0, #4
	cmp	r3, #0
	beq	.LBB23_8
@ %bb.7:                                @   in Loop: Header=BB23_4 Depth=1
	add	r2, r2, #1
	str	r2, [r1]
	b	.LBB23_3
.LBB23_8:                               @   in Loop: Header=BB23_4 Depth=1
	dmb	ish
.LBB23_9:                               @   Parent Loop BB23_4 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r2, [r1]
	add	r2, r2, #1
	strex	r3, r2, [r1]
	cmp	r3, #0
	bne	.LBB23_9
@ %bb.10:                               @   in Loop: Header=BB23_4 Depth=1
	dmb	ish
	b	.LBB23_3
.LBB23_11:
	mov	r5, r8
.LBB23_12:
	mov	r0, r5
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.LBB23_13:
.Ltmp279:
	bl	__cxa_begin_catch
.Ltmp280:
	mov	r0, r8
	mov	r1, r5
	bl	_ZSt8_DestroyIPSsEvT_S1_
.Ltmp281:
@ %bb.14:
.Ltmp282:
	bl	__cxa_rethrow
.Ltmp283:
@ %bb.15:
.LBB23_16:
.Ltmp284:
.Ltmp285:
	bl	__cxa_end_catch
.Ltmp286:
@ %bb.17:
	bl	__cxa_end_cleanup
.LBB23_18:
.Ltmp287:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.19:
.LCPI23_0:
.Ltmp399:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC23_0+8)-.Ltmp399)
.LCPI23_1:
.Ltmp400:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC23_1+8)-.Ltmp400)
.Lfunc_end23:
	.size	_ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_, .Lfunc_end23-_ZSt16__do_uninit_copyIPKSsPSsET0_T_S4_S3_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table23:
.Lexception8:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase6-.Lttbaseref6
.Lttbaseref6:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end8-.Lcst_begin8
.Lcst_begin8:
	.uleb128 .Ltmp277-.Lfunc_begin8         @ >> Call Site 1 <<
	.uleb128 .Ltmp278-.Ltmp277              @   Call between .Ltmp277 and .Ltmp278
	.uleb128 .Ltmp279-.Lfunc_begin8         @     jumps to .Ltmp279
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp278-.Lfunc_begin8         @ >> Call Site 2 <<
	.uleb128 .Ltmp280-.Ltmp278              @   Call between .Ltmp278 and .Ltmp280
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp280-.Lfunc_begin8         @ >> Call Site 3 <<
	.uleb128 .Ltmp283-.Ltmp280              @   Call between .Ltmp280 and .Ltmp283
	.uleb128 .Ltmp284-.Lfunc_begin8         @     jumps to .Ltmp284
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp285-.Lfunc_begin8         @ >> Call Site 4 <<
	.uleb128 .Ltmp286-.Ltmp285              @   Call between .Ltmp285 and .Ltmp286
	.uleb128 .Ltmp287-.Lfunc_begin8         @     jumps to .Ltmp287
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp286-.Lfunc_begin8         @ >> Call Site 5 <<
	.uleb128 .Lfunc_end23-.Ltmp286          @   Call between .Ltmp286 and .Lfunc_end23
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end8:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase6:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZSt8_DestroyIPSsEvT_S1_,"axG",%progbits,_ZSt8_DestroyIPSsEvT_S1_,comdat
	.weak	_ZSt8_DestroyIPSsEvT_S1_        @ -- Begin function _ZSt8_DestroyIPSsEvT_S1_
	.p2align	2
	.type	_ZSt8_DestroyIPSsEvT_S1_,%function
	.code	32                              @ @_ZSt8_DestroyIPSsEvT_S1_
_ZSt8_DestroyIPSsEvT_S1_:
	.fnstart
@ %bb.0:
	cmp	r0, r1
	bxeq	lr
.LBB24_1:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r4, .LCPI24_0
.LPC24_0:
	ldr	r4, [pc, r4]
	ldr	r8, .LCPI24_1
.LPC24_1:
	ldr	r8, [pc, r8]
.LBB24_2:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB24_7 Depth 2
	ldr	r3, [r0]
	sub	r2, r3, #12
	cmp	r2, r4
	bne	.LBB24_4
.LBB24_3:                               @   in Loop: Header=BB24_2 Depth=1
	add	r0, r0, #4
	cmp	r0, r1
	bne	.LBB24_2
	b	.LBB24_11
.LBB24_4:                               @   in Loop: Header=BB24_2 Depth=1
	ldrb	r7, [r8]
	sub	r3, r3, #4
	cmp	r7, #0
	beq	.LBB24_6
@ %bb.5:                                @   in Loop: Header=BB24_2 Depth=1
	ldr	r5, [r3]
	sub	r7, r5, #1
	str	r7, [r3]
	b	.LBB24_9
.LBB24_6:                               @   in Loop: Header=BB24_2 Depth=1
	dmb	ish
.LBB24_7:                               @   Parent Loop BB24_2 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r5, [r3]
	sub	r7, r5, #1
	strex	r6, r7, [r3]
	cmp	r6, #0
	bne	.LBB24_7
@ %bb.8:                                @   in Loop: Header=BB24_2 Depth=1
	dmb	ish
.LBB24_9:                               @   in Loop: Header=BB24_2 Depth=1
	cmp	r5, #0
	bgt	.LBB24_3
@ %bb.10:                               @   in Loop: Header=BB24_2 Depth=1
	mov	r5, r0
	mov	r0, r2
	mov	r7, r1
	bl	_ZdlPv
	mov	r0, r5
	mov	r1, r7
	b	.LBB24_3
.LBB24_11:
	pop	{r4, r5, r6, r7, r8, lr}
	bx	lr
	.p2align	2
@ %bb.12:
.LCPI24_0:
.Ltmp401:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC24_0+8)-.Ltmp401)
.LCPI24_1:
.Ltmp402:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC24_1+8)-.Ltmp402)
.Lfunc_end24:
	.size	_ZSt8_DestroyIPSsEvT_S1_, .Lfunc_end24-_ZSt8_DestroyIPSsEvT_S1_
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
	bhs	.LBB25_12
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
	bls	.LBB25_3
@ %bb.2:
	add	r0, r6, #29
	bfc	r0, #12, #20
	sub	r0, r6, r0
	add	r6, r0, #4096
	cmn	r6, #-1073741820
	mvnhs	r6, #-1073741821
.LBB25_3:
	add	r0, r6, #13
	cmn	r0, #1
	ble	.LBB25_10
@ %bb.4:
	bl	_Znwj
	mov	r7, #0
	cmp	r4, #0
	strd	r6, r7, [r0, #4]
	beq	.LBB25_8
@ %bb.5:
	add	r1, r5, #12
	add	r2, r0, #12
	cmp	r4, #1
	bne	.LBB25_7
@ %bb.6:
	ldrb	r1, [r1]
	strb	r1, [r2]
	b	.LBB25_8
.LBB25_7:
	mov	r5, r0
	mov	r0, r2
	mov	r2, r4
	bl	memcpy
	mov	r0, r5
.LBB25_8:
	ldr	r1, .LCPI25_0
.LPC25_0:
	ldr	r1, [pc, r1]
	cmp	r0, r1
	bne	.LBB25_11
@ %bb.9:
	add	r0, r0, #12
	pop	{r4, r5, r6, r7, r11, pc}
.LBB25_10:
	bl	_ZSt17__throw_bad_allocv
.LBB25_11:
	add	r2, r0, r4
	mov	r1, #0
	str	r4, [r0]
	str	r1, [r0, #8]
	strb	r1, [r2, #12]
	add	r0, r0, #12
	pop	{r4, r5, r6, r7, r11, pc}
.LBB25_12:
	ldr	r0, .LCPI25_1
.LPC25_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.13:
.LCPI25_0:
.Ltmp403:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC25_0+8)-.Ltmp403)
.LCPI25_1:
	.long	.L.str.9-(.LPC25_1+8)
.Lfunc_end25:
	.size	_ZNSs4_Rep8_M_cloneERKSaIcEj, .Lfunc_end25-_ZNSs4_Rep8_M_cloneERKSaIcEj
	.fnend
                                        @ -- End function
	.section	.text._ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_,"axG",%progbits,_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_,comdat
	.weak	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_ @ -- Begin function _ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_
	.p2align	2
	.type	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_,%function
	.code	32                              @ @_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_
_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_:
.Lfunc_begin9:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#36
	sub	sp, sp, #36
	str	r0, [sp, #8]                    @ 4-byte Spill
	sub	r0, r1, r0
	str	r3, [sp, #12]                   @ 4-byte Spill
	asr	r8, r0, #2
	cmp	r8, #17
	blt	.LBB26_7
@ %bb.1:
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	sub	r9, r2, #1
	ldr	r7, [sp, #8]                    @ 4-byte Reload
	add	r5, sp, #20
	add	r6, r0, #4
	add	r4, sp, #32
	mov	r11, r1
	str	r6, [sp, #4]                    @ 4-byte Spill
.LBB26_2:                               @ =>This Inner Loop Header: Depth=1
	cmn	r9, #1
	beq	.LBB26_8
@ %bb.3:                                @   in Loop: Header=BB26_2 Depth=1
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	mov	r0, r5
	bl	_ZNSt6localeC1ERKS_
	mov	r0, r4
	mov	r1, r5
	bl	_ZNSt6localeC1ERKS_
.Ltmp288:
	mvn	r0, #2
	sub	r3, r11, #4
	and	r0, r0, r8, lsl #1
	mov	r1, r6
	add	r2, r7, r0
	mov	r0, r7
	str	r4, [sp]
	bl	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_SB_T0_
.Ltmp289:
@ %bb.4:                                @   in Loop: Header=BB26_2 Depth=1
	mov	r0, r4
	bl	_ZNSt6localeD1Ev
	add	r4, sp, #28
	mov	r1, r5
	mov	r0, r4
	bl	_ZNSt6localeC1ERKS_
.Ltmp291:
	mov	r0, r6
	mov	r1, r11
	mov	r2, r7
	mov	r3, r4
	bl	_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEET_SB_SB_SB_T0_
.Ltmp292:
@ %bb.5:                                @   in Loop: Header=BB26_2 Depth=1
	mov	r6, r0
	mov	r0, r4
	bl	_ZNSt6localeD1Ev
	mov	r0, r5
	mov	r10, r5
	bl	_ZNSt6localeD1Ev
	add	r5, sp, #16
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	mov	r0, r5
	bl	_ZNSt6localeC1ERKS_
.Ltmp294:
	mov	r0, r6
	mov	r1, r11
	mov	r2, r9
	mov	r3, r5
	bl	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_
.Ltmp295:
@ %bb.6:                                @   in Loop: Header=BB26_2 Depth=1
	mov	r0, r5
	bl	_ZNSt6localeD1Ev
	sub	r0, r6, r7
	mov	r11, r6
	ldr	r6, [sp, #4]                    @ 4-byte Reload
	sub	r9, r9, #1
	add	r4, sp, #32
	asr	r8, r0, #2
	cmp	r8, #16
	mov	r5, r10
	bgt	.LBB26_2
.LBB26_7:
	add	sp, sp, #36
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB26_8:
	add	r5, sp, #24
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	mov	r0, r5
	bl	_ZNSt6localeC1ERKS_
	add	r6, sp, #32
	mov	r1, r5
	mov	r0, r6
	bl	_ZNSt6localeC1ERKS_
.Ltmp297:
	ldr	r4, [sp, #8]                    @ 4-byte Reload
	mov	r1, r11
	mov	r2, r11
	mov	r3, r6
	mov	r0, r4
	bl	_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_T0_
.Ltmp298:
@ %bb.9:
	add	r0, sp, #32
	bl	_ZNSt6localeD1Ev
	rsb	r6, r4, #0
	add	r5, sp, #24
.LBB26_10:                              @ =>This Inner Loop Header: Depth=1
.Ltmp300:
	sub	r11, r11, #4
	mov	r0, r4
	mov	r3, r5
	mov	r1, r11
	mov	r2, r11
	bl	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_
.Ltmp301:
@ %bb.11:                               @   in Loop: Header=BB26_10 Depth=1
	add	r0, r6, r11
	cmp	r0, #4
	bgt	.LBB26_10
@ %bb.12:
	add	r0, sp, #24
	bl	_ZNSt6localeD1Ev
	add	sp, sp, #36
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB26_13:
.Ltmp299:
	add	r0, sp, #32
	b	.LBB26_18
.LBB26_14:
.Ltmp290:
	b	.LBB26_17
.LBB26_15:
.Ltmp296:
	b	.LBB26_20
.LBB26_16:
.Ltmp293:
.LBB26_17:
	mov	r0, r4
.LBB26_18:
	bl	_ZNSt6localeD1Ev
	b	.LBB26_20
.LBB26_19:
.Ltmp302:
.LBB26_20:
	mov	r0, r5
	bl	_ZNSt6localeD1Ev
	bl	__cxa_end_cleanup
.Lfunc_end26:
	.size	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_, .Lfunc_end26-_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_T1_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table26:
.Lexception9:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end9-.Lcst_begin9
.Lcst_begin9:
	.uleb128 .Ltmp288-.Lfunc_begin9         @ >> Call Site 1 <<
	.uleb128 .Ltmp289-.Ltmp288              @   Call between .Ltmp288 and .Ltmp289
	.uleb128 .Ltmp290-.Lfunc_begin9         @     jumps to .Ltmp290
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp291-.Lfunc_begin9         @ >> Call Site 2 <<
	.uleb128 .Ltmp292-.Ltmp291              @   Call between .Ltmp291 and .Ltmp292
	.uleb128 .Ltmp293-.Lfunc_begin9         @     jumps to .Ltmp293
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp294-.Lfunc_begin9         @ >> Call Site 3 <<
	.uleb128 .Ltmp295-.Ltmp294              @   Call between .Ltmp294 and .Ltmp295
	.uleb128 .Ltmp296-.Lfunc_begin9         @     jumps to .Ltmp296
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp297-.Lfunc_begin9         @ >> Call Site 4 <<
	.uleb128 .Ltmp298-.Ltmp297              @   Call between .Ltmp297 and .Ltmp298
	.uleb128 .Ltmp299-.Lfunc_begin9         @     jumps to .Ltmp299
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp300-.Lfunc_begin9         @ >> Call Site 5 <<
	.uleb128 .Ltmp301-.Ltmp300              @   Call between .Ltmp300 and .Ltmp301
	.uleb128 .Ltmp302-.Lfunc_begin9         @     jumps to .Ltmp302
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp301-.Lfunc_begin9         @ >> Call Site 6 <<
	.uleb128 .Lfunc_end26-.Ltmp301          @   Call between .Ltmp301 and .Lfunc_end26
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end9:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,"axG",%progbits,_ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,comdat
	.weak	_ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_ @ -- Begin function _ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
	.p2align	2
	.type	_ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,%function
	.code	32                              @ @_ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
_ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_:
.Lfunc_begin10:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#24
	sub	sp, sp, #24
	mov	r6, r0
	sub	r0, r1, r0
	mov	r4, r2
	mov	r9, r1
	cmp	r0, #65
	blt	.LBB27_6
@ %bb.1:
	add	r10, sp, #12
	mov	r1, r4
	mov	r0, r10
	bl	_ZNSt6localeC1ERKS_
	add	r7, r6, #64
.Ltmp306:
	mov	r0, r6
	mov	r1, r7
	mov	r2, r10
	bl	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
.Ltmp307:
@ %bb.2:
	add	r0, sp, #12
	bl	_ZNSt6localeD1Ev
	add	r8, sp, #8
	mov	r1, r4
	mov	r0, r8
	bl	_ZNSt6localeC1ERKS_
	cmp	r7, r9
	beq	.LBB27_7
@ %bb.3:
	add	r6, r6, #64
	add	r4, sp, #16
	add	r10, sp, #8
	add	r5, sp, #20
.LBB27_4:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r10
	bl	_ZNSt6localeC1ERKS_
	mov	r0, r5
	mov	r1, r4
	bl	_ZNSt6localeC1ERKS_
.Ltmp309:
	mov	r0, r6
	mov	r1, r5
	bl	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_
.Ltmp310:
@ %bb.5:                                @   in Loop: Header=BB27_4 Depth=1
	mov	r0, r5
	bl	_ZNSt6localeD1Ev
	mov	r0, r4
	bl	_ZNSt6localeD1Ev
	add	r7, r7, #4
	add	r6, r6, #4
	cmp	r7, r9
	bne	.LBB27_4
	b	.LBB27_7
.LBB27_6:
	add	r8, sp, #4
	mov	r1, r4
	mov	r0, r8
	bl	_ZNSt6localeC1ERKS_
.Ltmp303:
	mov	r0, r6
	mov	r1, r9
	mov	r2, r8
	bl	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
.Ltmp304:
.LBB27_7:
	mov	r0, r8
	bl	_ZNSt6localeD1Ev
	add	sp, sp, #24
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.LBB27_8:
.Ltmp305:
	add	r10, sp, #4
	b	.LBB27_11
.LBB27_9:
.Ltmp308:
	b	.LBB27_11
.LBB27_10:
.Ltmp311:
	add	r0, sp, #20
	bl	_ZNSt6localeD1Ev
	add	r0, sp, #16
	bl	_ZNSt6localeD1Ev
.LBB27_11:
	mov	r0, r10
	bl	_ZNSt6localeD1Ev
	bl	__cxa_end_cleanup
.Lfunc_end27:
	.size	_ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_, .Lfunc_end27-_ZSt22__final_insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table27:
.Lexception10:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end10-.Lcst_begin10
.Lcst_begin10:
	.uleb128 .Ltmp306-.Lfunc_begin10        @ >> Call Site 1 <<
	.uleb128 .Ltmp307-.Ltmp306              @   Call between .Ltmp306 and .Ltmp307
	.uleb128 .Ltmp308-.Lfunc_begin10        @     jumps to .Ltmp308
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp309-.Lfunc_begin10        @ >> Call Site 2 <<
	.uleb128 .Ltmp310-.Ltmp309              @   Call between .Ltmp309 and .Ltmp310
	.uleb128 .Ltmp311-.Lfunc_begin10        @     jumps to .Ltmp311
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp303-.Lfunc_begin10        @ >> Call Site 3 <<
	.uleb128 .Ltmp304-.Ltmp303              @   Call between .Ltmp303 and .Ltmp304
	.uleb128 .Ltmp305-.Lfunc_begin10        @     jumps to .Ltmp305
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp304-.Lfunc_begin10        @ >> Call Site 4 <<
	.uleb128 .Lfunc_end27-.Ltmp304          @   Call between .Ltmp304 and .Lfunc_end27
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end10:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_T0_,"axG",%progbits,_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_T0_,comdat
	.weak	_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_T0_ @ -- Begin function _ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_T0_
	.p2align	2
	.type	_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_T0_,%function
	.code	32                              @ @_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_T0_
_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_T0_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	mov	r10, r2
	mov	r2, r3
	mov	r11, r3
	mov	r9, r1
	mov	r8, r0
	bl	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_
	cmp	r9, r10
	bhs	.LBB28_6
@ %bb.1:
	mov	r6, r9
	mov	r5, r9
	b	.LBB28_3
.LBB28_2:                               @   in Loop: Header=BB28_3 Depth=1
	add	r5, r5, #4
	add	r6, r6, #4
	cmp	r5, r10
	bhs	.LBB28_6
.LBB28_3:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI28_0
.LPC28_0:
	ldr	r0, [pc, r0]
	bl	_ZNKSt6locale2id5_M_idEv
	ldr	r1, [r11]
	ldr	r1, [r1, #4]
	ldr	r0, [r1, r0, lsl #2]
	cmp	r0, #0
	beq	.LBB28_7
@ %bb.4:                                @   in Loop: Header=BB28_3 Depth=1
	ldr	r3, [r8]
	ldr	r1, [r3, #-12]
	add	r2, r3, r1
	ldr	r1, [r0]
	ldr	r4, [r1, #8]
	ldr	r1, [r5]
	ldr	r7, [r1, #-12]
	str	r2, [sp]
	add	r2, r1, r7
	blx	r4
	cmn	r0, #1
	bgt	.LBB28_2
@ %bb.5:                                @   in Loop: Header=BB28_3 Depth=1
	mov	r0, r8
	mov	r1, r9
	mov	r2, r6
	mov	r3, r11
	bl	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_
	b	.LBB28_2
.LBB28_6:
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB28_7:
	bl	_ZSt16__throw_bad_castv
	.p2align	2
@ %bb.8:
.LCPI28_0:
.Ltmp404:
	.long	_ZNSt7collateIcE2idE(GOT_PREL)-((.LPC28_0+8)-.Ltmp404)
.Lfunc_end28:
	.size	_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_T0_, .Lfunc_end28-_ZSt13__heap_selectIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_T0_
	.fnend
                                        @ -- End function
	.section	.text._ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_,"axG",%progbits,_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_,comdat
	.weak	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_ @ -- Begin function _ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_
	.p2align	2
	.type	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_,%function
	.code	32                              @ @_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_
_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_:
.Lfunc_begin11:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#20
	sub	sp, sp, #20
	mov	r5, r0
	sub	r0, r1, r0
	asr	r11, r0, #2
	cmp	r11, #2
	bge	.LBB29_2
.LBB29_1:
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB29_2:
	ldr	r10, .LCPI29_0
	sub	r0, r11, #2
	add	r7, sp, #8
	add	r8, sp, #12
	mov	r9, r2
	lsr	r0, r0, #1
.LPC29_0:
	ldr	r10, [pc, r10]
	add	r6, r10, #12
.LBB29_3:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB29_12 Depth 2
                                        @     Child Loop BB29_17 Depth 2
	mov	r4, r0
	ldr	r0, [r5, r0, lsl #2]
	str	r6, [r5, r4, lsl #2]
	mov	r1, r9
	str	r0, [sp, #12]
	mov	r0, r7
	str	r6, [sp, #16]
	bl	_ZNSt6localeC1ERKS_
.Ltmp312:
	mov	r0, r5
	mov	r1, r4
	mov	r2, r11
	mov	r3, r8
	str	r7, [sp]
	bl	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_
.Ltmp313:
@ %bb.4:                                @   in Loop: Header=BB29_3 Depth=1
	mov	r0, r7
	bl	_ZNSt6localeD1Ev
	ldr	r1, [sp, #12]
	sub	r0, r1, #12
	cmp	r0, r10
	bne	.LBB29_7
.LBB29_5:                               @   in Loop: Header=BB29_3 Depth=1
	ldr	r1, [sp, #16]
	sub	r0, r1, #12
	cmp	r0, r10
	bne	.LBB29_9
.LBB29_6:                               @   in Loop: Header=BB29_3 Depth=1
	sub	r0, r4, #1
	cmp	r4, #0
	bne	.LBB29_3
	b	.LBB29_1
.LBB29_7:                               @   in Loop: Header=BB29_3 Depth=1
	sub	r12, r1, #4
	ldr	r1, .LCPI29_1
.LPC29_1:
	ldr	r1, [pc, r1]
	ldrb	r2, [r1]
	cmp	r2, #0
	beq	.LBB29_11
@ %bb.8:                                @   in Loop: Header=BB29_3 Depth=1
	ldr	r2, [r12]
	sub	r3, r2, #1
	str	r3, [r12]
	b	.LBB29_14
.LBB29_9:                               @   in Loop: Header=BB29_3 Depth=1
	sub	r12, r1, #4
	ldr	r1, .LCPI29_2
.LPC29_2:
	ldr	r1, [pc, r1]
	ldrb	r2, [r1]
	cmp	r2, #0
	beq	.LBB29_16
@ %bb.10:                               @   in Loop: Header=BB29_3 Depth=1
	ldr	r2, [r12]
	sub	r3, r2, #1
	str	r3, [r12]
	b	.LBB29_19
.LBB29_11:                              @   in Loop: Header=BB29_3 Depth=1
	dmb	ish
.LBB29_12:                              @   Parent Loop BB29_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r2, [r12]
	sub	r3, r2, #1
	strex	r1, r3, [r12]
	cmp	r1, #0
	bne	.LBB29_12
@ %bb.13:                               @   in Loop: Header=BB29_3 Depth=1
	dmb	ish
.LBB29_14:                              @   in Loop: Header=BB29_3 Depth=1
	cmp	r2, #0
	bgt	.LBB29_5
@ %bb.15:                               @   in Loop: Header=BB29_3 Depth=1
	bl	_ZdlPv
	b	.LBB29_5
.LBB29_16:                              @   in Loop: Header=BB29_3 Depth=1
	dmb	ish
.LBB29_17:                              @   Parent Loop BB29_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r2, [r12]
	sub	r3, r2, #1
	strex	r1, r3, [r12]
	cmp	r1, #0
	bne	.LBB29_17
@ %bb.18:                               @   in Loop: Header=BB29_3 Depth=1
	dmb	ish
.LBB29_19:                              @   in Loop: Header=BB29_3 Depth=1
	cmp	r2, #0
	bgt	.LBB29_6
@ %bb.20:                               @   in Loop: Header=BB29_3 Depth=1
	bl	_ZdlPv
	b	.LBB29_6
.LBB29_21:
.Ltmp314:
	add	r0, sp, #8
	bl	_ZNSt6localeD1Ev
	add	r0, sp, #12
	bl	_ZNSsD2Ev
	add	r0, sp, #16
	bl	_ZNSsD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.22:
.LCPI29_0:
.Ltmp405:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC29_0+8)-.Ltmp405)
.LCPI29_1:
.Ltmp406:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC29_1+8)-.Ltmp406)
.LCPI29_2:
.Ltmp407:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC29_2+8)-.Ltmp407)
.Lfunc_end29:
	.size	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_, .Lfunc_end29-_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_RT0_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table29:
.Lexception11:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end11-.Lcst_begin11
.Lcst_begin11:
	.uleb128 .Ltmp312-.Lfunc_begin11        @ >> Call Site 1 <<
	.uleb128 .Ltmp313-.Ltmp312              @   Call between .Ltmp312 and .Ltmp313
	.uleb128 .Ltmp314-.Lfunc_begin11        @     jumps to .Ltmp314
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp313-.Lfunc_begin11        @ >> Call Site 2 <<
	.uleb128 .Lfunc_end29-.Ltmp313          @   Call between .Ltmp313 and .Lfunc_end29
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end11:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_,"axG",%progbits,_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_,comdat
	.weak	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_ @ -- Begin function _ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_
	.p2align	2
	.type	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_,%function
	.code	32                              @ @_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_
_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_:
.Lfunc_begin12:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.pad	#16
	sub	sp, sp, #16
	mov	r4, r1
	ldr	r1, [r2]
	str	r1, [sp, #12]
	ldr	r8, .LCPI30_0
.LPC30_0:
	ldr	r8, [pc, r8]
	add	r6, r8, #12
	str	r6, [r2]
	ldr	r5, [r8, #8]
	cmn	r5, #1
	movle	r5, #0
	strle	r5, [r8, #8]
	ldr	r5, [r0]
	ldr	r7, [r5, #-4]
	str	r5, [r2]
	cmn	r7, #1
	str	r6, [r0]
	movle	r7, #0
	str	r6, [sp, #12]
	strle	r7, [r5, #-4]
	add	r5, sp, #4
	str	r1, [sp, #8]
	mov	r6, r0
	mov	r0, r5
	mov	r1, r3
	bl	_ZNSt6localeC1ERKS_
.Ltmp315:
	sub	r0, r4, r6
	add	r3, sp, #8
	mov	r1, #0
	str	r5, [sp]
	asr	r2, r0, #2
	mov	r0, r6
	bl	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_
.Ltmp316:
@ %bb.1:
	add	r0, sp, #4
	bl	_ZNSt6localeD1Ev
	ldr	r1, [sp, #8]
	sub	r0, r1, #12
	cmp	r0, r8
	bne	.LBB30_4
.LBB30_2:
	ldr	r1, [sp, #12]
	sub	r0, r1, #12
	cmp	r0, r8
	bne	.LBB30_6
.LBB30_3:
	add	sp, sp, #16
	pop	{r4, r5, r6, r7, r8, pc}
.LBB30_4:
	ldr	r2, .LCPI30_1
	sub	r1, r1, #4
.LPC30_1:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB30_8
@ %bb.5:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB30_11
.LBB30_6:
	ldr	r2, .LCPI30_2
	sub	r1, r1, #4
.LPC30_2:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB30_13
@ %bb.7:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB30_16
.LBB30_8:
	dmb	ish
.LBB30_9:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB30_9
@ %bb.10:
	dmb	ish
.LBB30_11:
	cmp	r2, #0
	bgt	.LBB30_2
@ %bb.12:
	bl	_ZdlPv
	b	.LBB30_2
.LBB30_13:
	dmb	ish
.LBB30_14:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB30_14
@ %bb.15:
	dmb	ish
.LBB30_16:
	cmp	r2, #0
	bgt	.LBB30_3
@ %bb.17:
	bl	_ZdlPv
	add	sp, sp, #16
	pop	{r4, r5, r6, r7, r8, pc}
.LBB30_18:
.Ltmp317:
	add	r0, sp, #4
	bl	_ZNSt6localeD1Ev
	add	r0, sp, #8
	bl	_ZNSsD2Ev
	add	r0, sp, #12
	bl	_ZNSsD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.19:
.LCPI30_0:
.Ltmp408:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC30_0+8)-.Ltmp408)
.LCPI30_1:
.Ltmp409:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC30_1+8)-.Ltmp409)
.LCPI30_2:
.Ltmp410:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC30_2+8)-.Ltmp410)
.Lfunc_end30:
	.size	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_, .Lfunc_end30-_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_RT0_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table30:
.Lexception12:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end12-.Lcst_begin12
.Lcst_begin12:
	.uleb128 .Ltmp315-.Lfunc_begin12        @ >> Call Site 1 <<
	.uleb128 .Ltmp316-.Ltmp315              @   Call between .Ltmp315 and .Ltmp316
	.uleb128 .Ltmp317-.Lfunc_begin12        @     jumps to .Ltmp317
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp316-.Lfunc_begin12        @ >> Call Site 2 <<
	.uleb128 .Lfunc_end30-.Ltmp316          @   Call between .Ltmp316 and .Lfunc_end30
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end12:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_,"axG",%progbits,_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_,comdat
	.weak	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_ @ -- Begin function _ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_
	.p2align	2
	.type	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_,%function
	.code	32                              @ @_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_
_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_:
.Lfunc_begin13:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#28
	sub	sp, sp, #28
	mov	r8, r0
	sub	r0, r2, #1
	mov	r6, r1
	str	r3, [sp, #12]                   @ 4-byte Spill
	add	r0, r0, r0, lsr #31
	str	r2, [sp, #8]                    @ 4-byte Spill
	str	r1, [sp, #16]                   @ 4-byte Spill
	cmp	r1, r0, asr #1
	bge	.LBB31_4
@ %bb.1:
	ldr	r4, [sp, #16]                   @ 4-byte Reload
	asr	r11, r0, #1
	mov	r9, #2
.LBB31_2:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI31_0
.LPC31_0:
	ldr	r0, [pc, r0]
	bl	_ZNKSt6locale2id5_M_idEv
	ldr	r1, [sp, #64]
	ldr	r1, [r1]
	ldr	r1, [r1, #4]
	ldr	r0, [r1, r0, lsl #2]
	cmp	r0, #0
	beq	.LBB31_17
@ %bb.3:                                @   in Loop: Header=BB31_2 Depth=1
	mov	r1, #1
	orr	r10, r1, r4, lsl #1
	add	r6, r9, r4, lsl #1
	ldr	r5, [r0]
	ldr	r3, [r8, r10, lsl #2]
	ldr	r5, [r5, #8]
	ldr	r1, [r3, #-12]
	add	r2, r3, r1
	ldr	r1, [r8, r6, lsl #2]
	ldr	r7, [r1, #-12]
	str	r2, [sp]
	add	r2, r1, r7
	blx	r5
	cmp	r0, #0
	ldr	r0, [r8, r4, lsl #2]
	movmi	r6, r10
	ldr	r1, [r0, #-4]
	cmn	r1, #1
	movle	r1, #0
	strle	r1, [r0, #-4]
	ldr	r1, [r8, r6, lsl #2]
	ldr	r2, [r1, #-4]
	str	r1, [r8, r4, lsl #2]
	mov	r4, r6
	cmn	r2, #1
	movle	r2, #0
	str	r0, [r8, r6, lsl #2]
	strle	r2, [r1, #-4]
	cmp	r6, r11
	blt	.LBB31_2
.LBB31_4:
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	tst	r0, #1
	subeq	r0, r0, #2
	asreq	r0, r0, #1
	cmpeq	r6, r0
	beq	.LBB31_6
@ %bb.5:
	mov	r4, r6
	ldr	r5, [sp, #12]                   @ 4-byte Reload
	b	.LBB31_7
.LBB31_6:
	mov	r0, #1
	orr	r4, r0, r6, lsl #1
	ldr	r0, [r8, r6, lsl #2]
	ldr	r1, [r0, #-4]
	ldr	r5, [sp, #12]                   @ 4-byte Reload
	cmn	r1, #1
	movle	r1, #0
	strle	r1, [r0, #-4]
	ldr	r1, [r8, r4, lsl #2]
	ldr	r2, [r1, #-4]
	str	r1, [r8, r6, lsl #2]
	cmn	r2, #1
	movle	r2, #0
	str	r0, [r8, r4, lsl #2]
	strle	r2, [r1, #-4]
.LBB31_7:
	ldr	r1, [sp, #64]
	add	r0, sp, #24
	bl	_ZNSt6localeC1ERKS_
	ldr	r1, [r5]
	ldr	r6, .LCPI31_1
.LPC31_1:
	ldr	r6, [pc, r6]
	str	r1, [sp, #20]
	add	r2, r6, #12
	str	r2, [r5]
.Ltmp318:
	ldr	r2, [sp, #16]                   @ 4-byte Reload
	add	r3, sp, #20
	str	r0, [sp]
	mov	r0, r8
	mov	r1, r4
	bl	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops14_Iter_comp_valISt6localeEEEvT_T0_SC_T1_RT2_
.Ltmp319:
@ %bb.8:
	ldr	r1, [sp, #20]
	sub	r0, r1, #12
	cmp	r0, r6
	bne	.LBB31_10
.LBB31_9:
	add	r0, sp, #24
	bl	_ZNSt6localeD1Ev
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB31_10:
	ldr	r2, .LCPI31_2
	sub	r1, r1, #4
.LPC31_2:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB31_12
@ %bb.11:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB31_15
.LBB31_12:
	dmb	ish
.LBB31_13:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB31_13
@ %bb.14:
	dmb	ish
.LBB31_15:
	cmp	r2, #0
	bgt	.LBB31_9
@ %bb.16:
	bl	_ZdlPv
	b	.LBB31_9
.LBB31_17:
	bl	_ZSt16__throw_bad_castv
.LBB31_18:
.Ltmp320:
	add	r0, sp, #20
	bl	_ZNSsD2Ev
	add	r0, sp, #24
	bl	_ZNSt6localeD1Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.19:
.LCPI31_0:
.Ltmp411:
	.long	_ZNSt7collateIcE2idE(GOT_PREL)-((.LPC31_0+8)-.Ltmp411)
.LCPI31_1:
.Ltmp412:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC31_1+8)-.Ltmp412)
.LCPI31_2:
.Ltmp413:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC31_2+8)-.Ltmp413)
.Lfunc_end31:
	.size	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_, .Lfunc_end31-_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops15_Iter_comp_iterISt6localeEEEvT_T0_SC_T1_T2_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table31:
.Lexception13:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end13-.Lcst_begin13
.Lcst_begin13:
	.uleb128 .Lfunc_begin13-.Lfunc_begin13  @ >> Call Site 1 <<
	.uleb128 .Ltmp318-.Lfunc_begin13        @   Call between .Lfunc_begin13 and .Ltmp318
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp318-.Lfunc_begin13        @ >> Call Site 2 <<
	.uleb128 .Ltmp319-.Ltmp318              @   Call between .Ltmp318 and .Ltmp319
	.uleb128 .Ltmp320-.Lfunc_begin13        @     jumps to .Ltmp320
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp319-.Lfunc_begin13        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end31-.Ltmp319          @   Call between .Ltmp319 and .Lfunc_end31
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end13:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops14_Iter_comp_valISt6localeEEEvT_T0_SC_T1_RT2_,"axG",%progbits,_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops14_Iter_comp_valISt6localeEEEvT_T0_SC_T1_RT2_,comdat
	.weak	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops14_Iter_comp_valISt6localeEEEvT_T0_SC_T1_RT2_ @ -- Begin function _ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops14_Iter_comp_valISt6localeEEEvT_T0_SC_T1_RT2_
	.p2align	2
	.type	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops14_Iter_comp_valISt6localeEEEvT_T0_SC_T1_RT2_,%function
	.code	32                              @ @_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops14_Iter_comp_valISt6localeEEEvT_T0_SC_T1_RT2_
_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops14_Iter_comp_valISt6localeEEEvT_T0_SC_T1_RT2_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	mov	r9, r3
	mov	r4, r1
	mov	r10, r0
	cmp	r1, r2
	ble	.LBB32_5
@ %bb.1:
	ldr	r8, .LCPI32_0
	mov	r11, r2
.LPC32_0:
	ldr	r8, [pc, r8]
.LBB32_2:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r8
	bl	_ZNKSt6locale2id5_M_idEv
	ldr	r1, [sp, #40]
	ldr	r1, [r1]
	ldr	r1, [r1, #4]
	ldr	r0, [r1, r0, lsl #2]
	cmp	r0, #0
	beq	.LBB32_7
@ %bb.3:                                @   in Loop: Header=BB32_2 Depth=1
	sub	r1, r4, #1
	ldr	r5, [r0]
	ldr	r3, [r9]
	add	r1, r1, r1, lsr #31
	ldr	r5, [r5, #8]
	asr	r7, r1, #1
	ldr	r6, [r3, #-12]
	ldr	r1, [r10, r7, lsl #2]
	add	r6, r3, r6
	ldr	r2, [r1, #-12]
	str	r6, [sp]
	add	r2, r1, r2
	blx	r5
	cmn	r0, #1
	bgt	.LBB32_5
@ %bb.4:                                @   in Loop: Header=BB32_2 Depth=1
	ldr	r0, [r10, r4, lsl #2]
	ldr	r1, [r0, #-4]
	cmn	r1, #1
	movle	r1, #0
	strle	r1, [r0, #-4]
	ldr	r1, [r10, r7, lsl #2]
	ldr	r2, [r1, #-4]
	str	r1, [r10, r4, lsl #2]
	mov	r4, r7
	cmn	r2, #1
	movle	r2, #0
	str	r0, [r10, r7, lsl #2]
	strle	r2, [r1, #-4]
	cmp	r7, r11
	bgt	.LBB32_2
	b	.LBB32_6
.LBB32_5:
	mov	r7, r4
.LBB32_6:
	ldr	r0, [r10, r7, lsl #2]
	ldr	r1, [r0, #-4]
	cmn	r1, #1
	movle	r1, #0
	strle	r1, [r0, #-4]
	ldr	r1, [r9]
	ldr	r2, [r1, #-4]
	str	r1, [r10, r7, lsl #2]
	cmn	r2, #1
	movle	r2, #0
	str	r0, [r9]
	strle	r2, [r1, #-4]
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB32_7:
	bl	_ZSt16__throw_bad_castv
	.p2align	2
@ %bb.8:
.LCPI32_0:
.Ltmp414:
	.long	_ZNSt7collateIcE2idE(GOT_PREL)-((.LPC32_0+8)-.Ltmp414)
.Lfunc_end32:
	.size	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops14_Iter_comp_valISt6localeEEEvT_T0_SC_T1_RT2_, .Lfunc_end32-_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEEiSsNS0_5__ops14_Iter_comp_valISt6localeEEEvT_T0_SC_T1_RT2_
	.fnend
                                        @ -- End function
	.section	.text._ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_SB_T0_,"axG",%progbits,_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_SB_T0_,comdat
	.weak	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_SB_T0_ @ -- Begin function _ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_SB_T0_
	.p2align	2
	.type	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_SB_T0_,%function
	.code	32                              @ @_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_SB_T0_
_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_SB_T0_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r8, r0
	ldr	r0, .LCPI33_0
	mov	r9, r3
	mov	r6, r2
	mov	r7, r1
.LPC33_0:
	ldr	r0, [pc, r0]
	bl	_ZNKSt6locale2id5_M_idEv
	ldr	r10, [sp, #40]
	ldr	r1, [r10]
	ldr	r1, [r1, #4]
	ldr	r0, [r1, r0, lsl #2]
	cmp	r0, #0
	beq	.LBB33_17
@ %bb.1:
	ldr	r3, [r6]
	ldr	r1, [r3, #-12]
	add	r2, r3, r1
	ldr	r1, [r0]
	ldr	r4, [r1, #8]
	ldr	r1, [r7]
	ldr	r5, [r1, #-12]
	str	r2, [sp]
	add	r2, r1, r5
	blx	r4
	mov	r4, r0
	ldr	r0, .LCPI33_1
.LPC33_1:
	ldr	r0, [pc, r0]
	bl	_ZNKSt6locale2id5_M_idEv
	ldr	r1, [r10]
	cmn	r4, #1
	ldr	r1, [r1, #4]
	ldr	r0, [r1, r0, lsl #2]
	ble	.LBB33_7
@ %bb.2:
	cmp	r0, #0
	beq	.LBB33_17
@ %bb.3:
	ldr	r3, [r9]
	ldr	r1, [r3, #-12]
	add	r2, r3, r1
	ldr	r1, [r0]
	ldr	r5, [r1, #8]
	ldr	r1, [r7]
	ldr	r4, [r1, #-12]
	str	r2, [sp]
	add	r2, r1, r4
	blx	r5
	cmn	r0, #1
	ble	.LBB33_12
@ %bb.4:
	ldr	r0, .LCPI33_3
.LPC33_3:
	ldr	r0, [pc, r0]
	bl	_ZNKSt6locale2id5_M_idEv
	ldr	r1, [r10]
	ldr	r1, [r1, #4]
	ldr	r0, [r1, r0, lsl #2]
	cmp	r0, #0
	beq	.LBB33_17
@ %bb.5:
	ldr	r3, [r9]
	ldr	r1, [r3, #-12]
	add	r2, r3, r1
	ldr	r1, [r0]
	ldr	r7, [r1, #8]
	ldr	r1, [r6]
	ldr	r5, [r1, #-12]
	str	r2, [sp]
	add	r2, r1, r5
	blx	r7
	ldr	r1, [r8]
	cmn	r0, #1
	ldr	r2, [r1, #-4]
	ble	.LBB33_13
@ %bb.6:
	cmn	r2, #1
	movle	r0, #0
	strle	r0, [r1, #-4]
	ldr	r0, [r6]
	ldr	r2, [r0, #-4]
	str	r0, [r8]
	cmn	r2, #1
	str	r1, [r6]
	b	.LBB33_14
.LBB33_7:
	cmp	r0, #0
	beq	.LBB33_17
@ %bb.8:
	ldr	r3, [r9]
	ldr	r1, [r3, #-12]
	add	r2, r3, r1
	ldr	r1, [r0]
	ldr	r5, [r1, #8]
	ldr	r1, [r6]
	ldr	r4, [r1, #-12]
	str	r2, [sp]
	add	r2, r1, r4
	blx	r5
	cmn	r0, #1
	ble	.LBB33_15
@ %bb.9:
	ldr	r0, .LCPI33_2
.LPC33_2:
	ldr	r0, [pc, r0]
	bl	_ZNKSt6locale2id5_M_idEv
	ldr	r1, [r10]
	ldr	r1, [r1, #4]
	ldr	r0, [r1, r0, lsl #2]
	cmp	r0, #0
	beq	.LBB33_17
@ %bb.10:
	ldr	r3, [r9]
	ldr	r1, [r3, #-12]
	add	r2, r3, r1
	ldr	r1, [r0]
	ldr	r6, [r1, #8]
	ldr	r1, [r7]
	ldr	r5, [r1, #-12]
	str	r2, [sp]
	add	r2, r1, r5
	blx	r6
	ldr	r1, [r8]
	cmn	r0, #1
	ldr	r2, [r1, #-4]
	ble	.LBB33_13
@ %bb.11:
	cmn	r2, #1
	movle	r0, #0
	strle	r0, [r1, #-4]
	ldr	r0, [r7]
	ldr	r2, [r0, #-4]
	str	r0, [r8]
	cmn	r2, #1
	str	r1, [r7]
	b	.LBB33_14
.LBB33_12:
	ldr	r0, [r8]
	ldr	r1, [r0, #-4]
	cmn	r1, #1
	movle	r1, #0
	strle	r1, [r0, #-4]
	ldr	r1, [r7]
	ldr	r2, [r1, #-4]
	str	r1, [r8]
	cmn	r2, #1
	str	r0, [r7]
	b	.LBB33_16
.LBB33_13:
	cmn	r2, #1
	movle	r0, #0
	strle	r0, [r1, #-4]
	ldr	r0, [r9]
	ldr	r2, [r0, #-4]
	str	r0, [r8]
	cmn	r2, #1
	str	r1, [r9]
.LBB33_14:
	movle	r2, #0
	strle	r2, [r0, #-4]
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.LBB33_15:
	ldr	r0, [r8]
	ldr	r1, [r0, #-4]
	cmn	r1, #1
	movle	r1, #0
	strle	r1, [r0, #-4]
	ldr	r1, [r6]
	ldr	r2, [r1, #-4]
	str	r1, [r8]
	cmn	r2, #1
	str	r0, [r6]
.LBB33_16:
	movle	r2, #0
	strle	r2, [r1, #-4]
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.LBB33_17:
	bl	_ZSt16__throw_bad_castv
	.p2align	2
@ %bb.18:
.LCPI33_0:
.Ltmp415:
	.long	_ZNSt7collateIcE2idE(GOT_PREL)-((.LPC33_0+8)-.Ltmp415)
.LCPI33_1:
.Ltmp416:
	.long	_ZNSt7collateIcE2idE(GOT_PREL)-((.LPC33_1+8)-.Ltmp416)
.LCPI33_2:
.Ltmp417:
	.long	_ZNSt7collateIcE2idE(GOT_PREL)-((.LPC33_2+8)-.Ltmp417)
.LCPI33_3:
.Ltmp418:
	.long	_ZNSt7collateIcE2idE(GOT_PREL)-((.LPC33_3+8)-.Ltmp418)
.Lfunc_end33:
	.size	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_SB_T0_, .Lfunc_end33-_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_SB_SB_T0_
	.fnend
                                        @ -- End function
	.section	.text._ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEET_SB_SB_SB_T0_,"axG",%progbits,_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEET_SB_SB_SB_T0_,comdat
	.weak	_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEET_SB_SB_SB_T0_ @ -- Begin function _ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEET_SB_SB_SB_T0_
	.p2align	2
	.type	_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEET_SB_SB_SB_T0_,%function
	.code	32                              @ @_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEET_SB_SB_SB_T0_
_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEET_SB_SB_SB_T0_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	mov	r4, r0
	ldr	r0, .LCPI34_0
	mov	r9, r3
	mov	r11, r2
	mov	r10, r1
.LPC34_0:
	ldr	r0, [pc, r0]
	bl	_ZNKSt6locale2id5_M_idEv
	ldr	r1, [r9]
	ldr	r1, [r1, #4]
	ldr	r0, [r1, r0, lsl #2]
	cmp	r0, #0
	beq	.LBB34_9
@ %bb.1:
	ldr	r8, .LCPI34_1
.LPC34_1:
	ldr	r8, [pc, r8]
.LBB34_2:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB34_3 Depth 2
                                        @     Child Loop BB34_5 Depth 2
	mov	r7, r4
.LBB34_3:                               @   Parent Loop BB34_2 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldr	r3, [r11]
	ldr	r1, [r3, #-12]
	add	r2, r3, r1
	ldr	r1, [r0]
	ldr	r5, [r1, #8]
	ldr	r1, [r4]
	ldr	r6, [r1, #-12]
	str	r2, [sp]
	add	r2, r1, r6
	blx	r5
	cmp	r0, #0
	bpl	.LBB34_5
@ %bb.4:                                @   in Loop: Header=BB34_3 Depth=2
	mov	r0, r8
	bl	_ZNKSt6locale2id5_M_idEv
	ldr	r1, [r9]
	add	r7, r7, #4
	add	r4, r4, #4
	ldr	r1, [r1, #4]
	ldr	r0, [r1, r0, lsl #2]
	cmp	r0, #0
	bne	.LBB34_3
	b	.LBB34_9
.LBB34_5:                               @   Parent Loop BB34_2 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	mov	r0, r8
	bl	_ZNKSt6locale2id5_M_idEv
	ldr	r1, [r9]
	ldr	r1, [r1, #4]
	ldr	r0, [r1, r0, lsl #2]
	cmp	r0, #0
	beq	.LBB34_9
@ %bb.6:                                @   in Loop: Header=BB34_5 Depth=2
	ldr	r3, [r10, #-4]!
	ldr	r1, [r3, #-12]
	add	r2, r3, r1
	ldr	r1, [r0]
	ldr	r6, [r1, #8]
	ldr	r1, [r11]
	ldr	r5, [r1, #-12]
	str	r2, [sp]
	add	r2, r1, r5
	blx	r6
	cmp	r0, #0
	bmi	.LBB34_5
@ %bb.7:                                @   in Loop: Header=BB34_2 Depth=1
	cmp	r4, r10
	bhs	.LBB34_10
@ %bb.8:                                @   in Loop: Header=BB34_2 Depth=1
	ldr	r0, [r4]
	ldr	r1, [r0, #-4]
	cmn	r1, #1
	movle	r1, #0
	strle	r1, [r0, #-4]
	ldr	r1, [r10]
	ldr	r2, [r1, #-4]
	str	r1, [r4], #4
	cmn	r2, #1
	str	r0, [r10]
	movle	r2, #0
	mov	r0, r8
	strle	r2, [r1, #-4]
	bl	_ZNKSt6locale2id5_M_idEv
	ldr	r1, [r9]
	ldr	r1, [r1, #4]
	ldr	r0, [r1, r0, lsl #2]
	cmp	r0, #0
	bne	.LBB34_2
.LBB34_9:
	bl	_ZSt16__throw_bad_castv
.LBB34_10:
	mov	r0, r7
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.11:
.LCPI34_0:
.Ltmp419:
	.long	_ZNSt7collateIcE2idE(GOT_PREL)-((.LPC34_0+8)-.Ltmp419)
.LCPI34_1:
.Ltmp420:
	.long	_ZNSt7collateIcE2idE(GOT_PREL)-((.LPC34_1+8)-.Ltmp420)
.Lfunc_end34:
	.size	_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEET_SB_SB_SB_T0_, .Lfunc_end34-_ZSt21__unguarded_partitionIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEET_SB_SB_SB_T0_
	.fnend
                                        @ -- End function
	.section	.text._ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,"axG",%progbits,_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,comdat
	.weak	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_ @ -- Begin function _ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
	.p2align	2
	.type	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_,%function
	.code	32                              @ @_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_:
.Lfunc_begin14:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#20
	sub	sp, sp, #20
	cmp	r0, r1
	str	r1, [sp, #8]                    @ 4-byte Spill
	movne	r8, r0
	addne	r7, r0, #4
	ldrne	r0, [sp, #8]                    @ 4-byte Reload
	cmpne	r7, r0
	bne	.LBB35_2
.LBB35_1:
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB35_2:
	ldr	r0, .LCPI35_0
	add	r4, sp, #12
	mov	r10, r2
	mov	r11, #0
	mov	r6, r8
.LPC35_0:
	ldr	r0, [pc, r0]
	add	r0, r0, #12
	str	r0, [sp, #4]                    @ 4-byte Spill
	b	.LBB35_5
.LBB35_3:                               @   in Loop: Header=BB35_5 Depth=1
	ldr	r2, [r8]
	mov	r4, r9
	sub	r1, r2, #4
	ldr	r3, [r2, #-4]
	cmn	r3, #1
	strle	r11, [r1]
	ldr	r3, [r0, #-4]
	str	r0, [r8]
	cmn	r3, #1
	strle	r11, [r0, #-4]
	sub	r0, r2, #12
	ldr	r2, .LCPI35_2
.LPC35_2:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB35_12
.LBB35_4:                               @   in Loop: Header=BB35_5 Depth=1
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	add	r7, r7, #4
	add	r6, r6, #4
	cmp	r7, r0
	beq	.LBB35_1
.LBB35_5:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB35_11 Depth 2
                                        @     Child Loop BB35_15 Depth 2
	ldr	r0, .LCPI35_1
	mov	r9, r4
.LPC35_1:
	ldr	r0, [pc, r0]
	bl	_ZNKSt6locale2id5_M_idEv
	ldr	r1, [r10]
	ldr	r1, [r1, #4]
	ldr	r0, [r1, r0, lsl #2]
	cmp	r0, #0
	beq	.LBB35_19
@ %bb.6:                                @   in Loop: Header=BB35_5 Depth=1
	ldr	r3, [r8]
	ldr	r1, [r3, #-12]
	add	r2, r3, r1
	ldr	r1, [r0]
	ldr	r5, [r1, #8]
	ldr	r1, [r7]
	ldr	r4, [r1, #-12]
	str	r2, [sp]
	add	r2, r1, r4
	blx	r5
	cmn	r0, #1
	ble	.LBB35_9
@ %bb.7:                                @   in Loop: Header=BB35_5 Depth=1
	mov	r0, r9
	mov	r1, r10
	mov	r4, r9
	bl	_ZNSt6localeC1ERKS_
	add	r5, sp, #16
	mov	r1, r9
	mov	r0, r5
	bl	_ZNSt6localeC1ERKS_
.Ltmp321:
	mov	r0, r7
	mov	r1, r5
	bl	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_
.Ltmp322:
@ %bb.8:                                @   in Loop: Header=BB35_5 Depth=1
	mov	r0, r5
	bl	_ZNSt6localeD1Ev
	mov	r0, r4
	bl	_ZNSt6localeD1Ev
	b	.LBB35_4
.LBB35_9:                               @   in Loop: Header=BB35_5 Depth=1
	mov	r1, r7
	ldr	r2, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [r7]
	str	r2, [r1], -r8
	asr	r1, r1, #2
	cmp	r1, #1
	blt	.LBB35_3
@ %bb.10:                               @   in Loop: Header=BB35_5 Depth=1
	add	r1, r1, #1
	mov	r2, #0
.LBB35_11:                              @   Parent Loop BB35_5 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldr	r3, [r7, r2, lsl #2]
	ldr	r5, [r3, #-4]
	cmn	r5, #1
	ldr	r5, [r6, r2, lsl #2]
	strle	r11, [r3, #-4]
	ldr	r4, [r5, #-4]
	str	r5, [r7, r2, lsl #2]
	cmn	r4, #1
	str	r3, [r6, r2, lsl #2]
	sub	r2, r2, #1
	add	r3, r1, r2
	strle	r11, [r5, #-4]
	cmp	r3, #1
	bgt	.LBB35_11
	b	.LBB35_3
.LBB35_12:                              @   in Loop: Header=BB35_5 Depth=1
	ldr	r2, .LCPI35_3
.LPC35_3:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB35_14
@ %bb.13:                               @   in Loop: Header=BB35_5 Depth=1
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB35_17
.LBB35_14:                              @   in Loop: Header=BB35_5 Depth=1
	dmb	ish
.LBB35_15:                              @   Parent Loop BB35_5 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r5, r3, [r1]
	cmp	r5, #0
	bne	.LBB35_15
@ %bb.16:                               @   in Loop: Header=BB35_5 Depth=1
	mov	r4, r9
	dmb	ish
.LBB35_17:                              @   in Loop: Header=BB35_5 Depth=1
	cmp	r2, #0
	bgt	.LBB35_4
@ %bb.18:                               @   in Loop: Header=BB35_5 Depth=1
	bl	_ZdlPv
	b	.LBB35_4
.LBB35_19:
	bl	_ZSt16__throw_bad_castv
.LBB35_20:
.Ltmp323:
	add	r0, sp, #16
	bl	_ZNSt6localeD1Ev
	add	r0, sp, #12
	bl	_ZNSt6localeD1Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.21:
.LCPI35_0:
.Ltmp421:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC35_0+8)-.Ltmp421)
.LCPI35_1:
.Ltmp422:
	.long	_ZNSt7collateIcE2idE(GOT_PREL)-((.LPC35_1+8)-.Ltmp422)
.LCPI35_2:
.Ltmp423:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC35_2+8)-.Ltmp423)
.LCPI35_3:
.Ltmp424:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC35_3+8)-.Ltmp424)
.Lfunc_end35:
	.size	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_, .Lfunc_end35-_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops15_Iter_comp_iterISt6localeEEEvT_SB_T0_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table35:
.Lexception14:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end14-.Lcst_begin14
.Lcst_begin14:
	.uleb128 .Lfunc_begin14-.Lfunc_begin14  @ >> Call Site 1 <<
	.uleb128 .Ltmp321-.Lfunc_begin14        @   Call between .Lfunc_begin14 and .Ltmp321
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp321-.Lfunc_begin14        @ >> Call Site 2 <<
	.uleb128 .Ltmp322-.Ltmp321              @   Call between .Ltmp321 and .Ltmp322
	.uleb128 .Ltmp323-.Lfunc_begin14        @     jumps to .Ltmp323
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp322-.Lfunc_begin14        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end35-.Ltmp322          @   Call between .Ltmp322 and .Lfunc_end35
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end14:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_,"axG",%progbits,_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_,comdat
	.weak	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_ @ -- Begin function _ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_
	.p2align	2
	.type	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_,%function
	.code	32                              @ @_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_
_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_:
.Lfunc_begin15:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#12
	sub	sp, sp, #12
	ldr	r4, [r0]
	mov	r7, r0
	str	r4, [sp, #8]
	mov	r11, r1
	ldr	r8, .LCPI36_0
.LPC36_0:
	ldr	r8, [pc, r8]
	add	r0, r8, #12
	str	r0, [r7]
	ldr	r0, .LCPI36_1
.LPC36_1:
	ldr	r0, [pc, r0]
	bl	_ZNKSt6locale2id5_M_idEv
	ldr	r1, [r11]
	ldr	r1, [r1, #4]
	ldr	r0, [r1, r0, lsl #2]
	cmp	r0, #0
	beq	.LBB36_5
@ %bb.1:
	ldr	r10, .LCPI36_2
	mov	r9, #0
	mov	r5, r7
.LPC36_2:
	ldr	r10, [pc, r10]
.LBB36_2:                               @ =>This Inner Loop Header: Depth=1
	ldr	r3, [r5, #-4]!
	ldr	r2, [r0]
	ldr	r1, [r3, #-12]
	ldr	r6, [r2, #8]
	add	r1, r3, r1
	ldr	r2, [r4, #-12]
.Ltmp324:
	add	r2, r4, r2
	str	r1, [sp]
	mov	r1, r4
	blx	r6
.Ltmp325:
@ %bb.3:                                @   in Loop: Header=BB36_2 Depth=1
	ldr	r2, [r7]
	cmn	r0, #1
	sub	r1, r2, #4
	ldr	r3, [r2, #-4]
	bgt	.LBB36_7
@ %bb.4:                                @   in Loop: Header=BB36_2 Depth=1
	cmn	r3, #1
	ldr	r3, [r7, #-4]
	strle	r9, [r1]
	ldr	r0, [r3, #-4]
	strd	r2, r3, [r7, #-4]
	cmn	r0, #1
	mov	r0, r10
	strle	r9, [r3, #-4]
	bl	_ZNKSt6locale2id5_M_idEv
	ldr	r1, [r11]
	mov	r7, r5
	ldr	r1, [r1, #4]
	ldr	r0, [r1, r0, lsl #2]
	cmp	r0, #0
	bne	.LBB36_2
.LBB36_5:
.Ltmp327:
	bl	_ZSt16__throw_bad_castv
.Ltmp328:
@ %bb.6:
.LBB36_7:
	cmn	r3, #1
	movle	r0, #0
	strle	r0, [r1]
	ldr	r0, [r4, #-4]
	str	r4, [r7]
	cmn	r0, #1
	str	r2, [sp, #8]
	movle	r0, #0
	strle	r0, [r4, #-4]
	sub	r0, r2, #12
	cmp	r0, r8
	bne	.LBB36_9
.LBB36_8:
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB36_9:
	ldr	r2, .LCPI36_3
.LPC36_3:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB36_11
@ %bb.10:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB36_14
.LBB36_11:
	dmb	ish
.LBB36_12:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB36_12
@ %bb.13:
	dmb	ish
.LBB36_14:
	cmp	r2, #0
	bgt	.LBB36_8
@ %bb.15:
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	b	_ZdlPv
.LBB36_16:
.Ltmp326:
	b	.LBB36_18
.LBB36_17:
.Ltmp329:
.LBB36_18:
	add	r0, sp, #8
	bl	_ZNSsD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.19:
.LCPI36_0:
.Ltmp425:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC36_0+8)-.Ltmp425)
.LCPI36_1:
.Ltmp426:
	.long	_ZNSt7collateIcE2idE(GOT_PREL)-((.LPC36_1+8)-.Ltmp426)
.LCPI36_2:
.Ltmp427:
	.long	_ZNSt7collateIcE2idE(GOT_PREL)-((.LPC36_2+8)-.Ltmp427)
.LCPI36_3:
.Ltmp428:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC36_3+8)-.Ltmp428)
.Lfunc_end36:
	.size	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_, .Lfunc_end36-_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPSsSt6vectorISsSaISsEEEENS0_5__ops14_Val_comp_iterISt6localeEEEvT_T0_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table36:
.Lexception15:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end15-.Lcst_begin15
.Lcst_begin15:
	.uleb128 .Ltmp324-.Lfunc_begin15        @ >> Call Site 1 <<
	.uleb128 .Ltmp325-.Ltmp324              @   Call between .Ltmp324 and .Ltmp325
	.uleb128 .Ltmp326-.Lfunc_begin15        @     jumps to .Ltmp326
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp327-.Lfunc_begin15        @ >> Call Site 2 <<
	.uleb128 .Ltmp328-.Ltmp327              @   Call between .Ltmp327 and .Ltmp328
	.uleb128 .Ltmp329-.Lfunc_begin15        @     jumps to .Ltmp329
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp328-.Lfunc_begin15        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end36-.Ltmp328          @   Call between .Ltmp328 and .Lfunc_end36
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end15:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6locale5_Impl19_M_remove_referenceEv,"axG",%progbits,_ZNSt6locale5_Impl19_M_remove_referenceEv,comdat
	.weak	_ZNSt6locale5_Impl19_M_remove_referenceEv @ -- Begin function _ZNSt6locale5_Impl19_M_remove_referenceEv
	.p2align	2
	.type	_ZNSt6locale5_Impl19_M_remove_referenceEv,%function
	.code	32                              @ @_ZNSt6locale5_Impl19_M_remove_referenceEv
_ZNSt6locale5_Impl19_M_remove_referenceEv:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r1, .LCPI37_0
.LPC37_0:
	ldr	r1, [pc, r1]
	ldrb	r1, [r1]
	cmp	r1, #0
	beq	.LBB37_2
@ %bb.1:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	b	.LBB37_5
.LBB37_2:
	dmb	ish
.LBB37_3:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB37_3
@ %bb.4:
	dmb	ish
.LBB37_5:
	cmp	r1, #1
	popne	{r11, pc}
.LBB37_6:
	bl	_ZNSt6locale5_ImplD1Ev
	pop	{r11, lr}
	b	_ZdlPv
	.p2align	2
@ %bb.7:
.LCPI37_0:
.Ltmp429:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC37_0+8)-.Ltmp429)
.Lfunc_end37:
	.size	_ZNSt6locale5_Impl19_M_remove_referenceEv, .Lfunc_end37-_ZNSt6locale5_Impl19_M_remove_referenceEv
	.fnend
                                        @ -- End function
	.section	.text._ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj,"axG",%progbits,_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj,comdat
	.weak	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj @ -- Begin function _ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
	.p2align	2
	.type	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj,%function
	.code	32                              @ @_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#12
	sub	sp, sp, #12
	ldr	r6, [r0]
	add	r10, r2, r1
	mov	r4, r0
	mov	r11, r2
	mov	r5, r1
	str	r3, [sp]                        @ 4-byte Spill
	ldrd	r8, r9, [r6, #-12]
	sub	r0, r8, r10
	str	r0, [sp, #4]                    @ 4-byte Spill
	sub	r0, r3, r2
	add	r7, r0, r8
	cmp	r7, r9
	bhi	.LBB38_4
@ %bb.1:
	ldr	r0, .LCPI38_0
.LPC38_0:
	ldr	r0, [pc, r0]
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.LBB38_20
@ %bb.2:
	ldr	r0, [r6, #-4]
	cmp	r0, #1
	blt	.LBB38_21
.LBB38_3:
	ldr	r6, [r4]
.LBB38_4:
	cmn	r7, #-268435455
	str	r4, [sp, #8]                    @ 4-byte Spill
	bhs	.LBB38_36
@ %bb.5:
	ldr	r1, [r6, #-8]
	mov	r4, r7
	cmp	r7, r1, lsl #1
	lsllo	r4, r1, #1
	cmp	r7, r1
	movls	r4, r7
	cmp	r4, r1
	movhi	r1, #32
	lsl	r0, r4, #2
	addhi	r1, r1, r4, lsl #2
	cmphi	r1, #4096
	bls	.LBB38_7
@ %bb.6:
	movw	r0, #4092
	and	r0, r1, r0
	rsb	r0, r0, #4096
	add	r4, r4, r0, lsr #2
	cmn	r4, #-268435454
	mvnhs	r4, #-268435455
	lsl	r0, r4, #2
.LBB38_7:
	add	r0, r0, #16
	cmn	r0, #1
	ble	.LBB38_28
@ %bb.8:
	bl	_Znwj
	mov	r9, r0
	cmp	r5, #0
	mov	r1, #0
	str	r4, [r9, #4]
	str	r1, [r9, #8]
	beq	.LBB38_11
@ %bb.9:
	ldr	r4, [sp, #8]                    @ 4-byte Reload
	add	r0, r9, #12
	cmp	r5, #1
	bne	.LBB38_12
@ %bb.10:
	ldr	r1, [r6]
	str	r1, [r0]
	b	.LBB38_13
.LBB38_11:
	ldr	r4, [sp, #8]                    @ 4-byte Reload
	b	.LBB38_13
.LBB38_12:
	mov	r1, r6
	mov	r2, r5
	bl	wmemcpy
	ldr	r6, [r4]
.LBB38_13:
	cmp	r8, r10
	ldrne	r2, [sp, #4]                    @ 4-byte Reload
	cmpne	r2, #0
	bne	.LBB38_18
.LBB38_14:
	ldr	r1, .LCPI38_1
	sub	r0, r6, #12
.LPC38_1:
	ldr	r1, [pc, r1]
	cmp	r0, r1
	bne	.LBB38_29
.LBB38_15:
	add	r3, r9, #12
	str	r3, [r4]
.LBB38_16:
	ldr	r1, .LCPI38_3
	sub	r0, r3, #12
.LPC38_3:
	ldr	r1, [pc, r1]
	cmp	r0, r1
	bne	.LBB38_27
@ %bb.17:
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB38_18:
	ldr	r3, [sp]                        @ 4-byte Reload
	add	r0, r6, r5, lsl #2
	add	r1, r0, r11, lsl #2
	add	r0, r9, r5, lsl #2
	cmp	r2, #1
	add	r0, r0, r3, lsl #2
	add	r0, r0, #12
	bne	.LBB38_25
@ %bb.19:
	ldr	r1, [r1]
	str	r1, [r0]
	b	.LBB38_14
.LBB38_20:
	ldr	r0, [r6, #-4]
	dmb	ish
	cmp	r0, #1
	bge	.LBB38_3
.LBB38_21:
	ldr	r6, [sp]                        @ 4-byte Reload
	ldr	r3, [r4]
	cmp	r6, r11
	beq	.LBB38_16
@ %bb.22:
	cmp	r8, r10
	ldrne	r2, [sp, #4]                    @ 4-byte Reload
	cmpne	r2, #0
	beq	.LBB38_16
@ %bb.23:
	add	r0, r3, r5, lsl #2
	cmp	r2, #1
	add	r1, r0, r11, lsl #2
	add	r0, r0, r6, lsl #2
	bne	.LBB38_26
@ %bb.24:
	ldr	r1, [r1]
	str	r1, [r0]
	b	.LBB38_16
.LBB38_25:
	bl	wmemcpy
	ldr	r6, [r4]
	b	.LBB38_14
.LBB38_26:
	bl	wmemmove
	ldr	r3, [r4]
	b	.LBB38_16
.LBB38_27:
	mov	r0, #0
	str	r7, [r3, #-12]
	str	r0, [r3, r7, lsl #2]
	str	r0, [r3, #-4]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB38_28:
	bl	_ZSt17__throw_bad_allocv
.LBB38_29:
	ldr	r2, .LCPI38_2
	sub	r1, r6, #4
.LPC38_2:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB38_31
@ %bb.30:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB38_34
.LBB38_31:
	dmb	ish
.LBB38_32:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r6, r3, [r1]
	cmp	r6, #0
	bne	.LBB38_32
@ %bb.33:
	dmb	ish
.LBB38_34:
	cmp	r2, #0
	bgt	.LBB38_15
@ %bb.35:
	bl	_ZdlPv
	b	.LBB38_15
.LBB38_36:
	ldr	r0, .LCPI38_4
.LPC38_4:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.37:
.LCPI38_0:
.Ltmp430:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC38_0+8)-.Ltmp430)
.LCPI38_1:
.Ltmp431:
	.long	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC38_1+8)-.Ltmp431)
.LCPI38_2:
.Ltmp432:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC38_2+8)-.Ltmp432)
.LCPI38_3:
.Ltmp433:
	.long	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC38_3+8)-.Ltmp433)
.LCPI38_4:
	.long	.L.str.9-(.LPC38_4+8)
.Lfunc_end38:
	.size	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj, .Lfunc_end38-_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
	.fnend
                                        @ -- End function
	.section	.text._ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E,"axG",%progbits,_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E,comdat
	.weak	_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E @ -- Begin function _ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E
	.p2align	2
	.type	_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E,%function
	.code	32                              @ @_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E
_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E:
.Lfunc_begin16:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.pad	#48
	sub	sp, sp, #48
	mov	r4, r0
	add	r0, sp, #47
	mov	r5, r2
	mov	r8, r1
	mov	r1, r4
	mov	r2, #0
	mov	r6, #0
	bl	_ZNSi6sentryC1ERSib
	ldrb	r0, [sp, #47]
	cmp	r0, #0
	beq	.LBB39_5
@ %bb.1:
	mov	r0, r5
	str	r6, [sp, #40]
	bl	strlen
	mov	r7, r0
	ldr	r0, [r4]
	ldr	r0, [r0, #-12]
	add	r0, r4, r0
	add	r1, r0, #108
	add	r0, sp, #32
	bl	_ZNSt6localeC1ERKS_
	ldr	r0, .LCPI39_0
.LPC39_0:
	ldr	r0, [pc, r0]
	bl	_ZNKSt6locale2id5_M_idEv
	ldr	r1, [sp, #32]
	ldr	r1, [r1, #4]
	ldr	r6, [r1, r0, lsl #2]
	cmp	r6, #0
	beq	.LBB39_6
@ %bb.2:
	add	r0, sp, #32
	bl	_ZNSt6localeD1Ev
	ldr	r0, [r4]
	add	r1, r5, r7
	ldr	r0, [r0, #-12]
	add	r0, r4, r0
	ldr	r2, [r0, #120]
.Ltmp330:
	str	r0, [sp, #8]
	mov	r3, #0
	add	r0, sp, #32
	mvn	r7, #0
	stm	sp, {r3, r7}
	mvn	r3, #0
	add	r12, sp, #40
	str	r1, [sp, #24]
	mov	r1, r6
	str	r12, [sp, #12]
	str	r8, [sp, #16]
	str	r5, [sp, #20]
	bl	_ZNKSt8time_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE3getES3_S3_RSt8ios_baseRSt12_Ios_IostateP2tmPKcSC_
.Ltmp331:
.LBB39_3:
	ldr	r1, [sp, #40]
	cmp	r1, #0
	beq	.LBB39_5
@ %bb.4:
	ldr	r0, [r4]
	ldr	r0, [r0, #-12]
	add	r0, r4, r0
	ldr	r2, [r0, #20]
	orr	r1, r2, r1
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LBB39_5:
	mov	r0, r4
	add	sp, sp, #48
	pop	{r4, r5, r6, r7, r8, pc}
.LBB39_6:
.Ltmp333:
	bl	_ZSt16__throw_bad_castv
.Ltmp334:
@ %bb.7:
.LBB39_8:
.Ltmp332:
	mov	r5, r1
	mov	r6, r0
	b	.LBB39_10
.LBB39_9:
.Ltmp335:
	mov	r6, r0
	add	r0, sp, #32
	mov	r5, r1
	bl	_ZNSt6localeD1Ev
.LBB39_10:
	mov	r0, r6
	bl	__cxa_begin_catch
	ldr	r0, [r4]
	cmp	r5, #2
	ldr	r0, [r0, #-12]
	add	r0, r4, r0
	ldr	r1, [r0, #20]
	orr	r1, r1, #1
	str	r1, [r0, #20]
	beq	.LBB39_13
@ %bb.11:
	ldrb	r0, [r0, #16]
	tst	r0, #1
	bne	.LBB39_15
@ %bb.12:
	bl	__cxa_end_catch
	b	.LBB39_3
.LBB39_13:
.Ltmp341:
	bl	__cxa_rethrow
.Ltmp342:
@ %bb.14:
.LBB39_15:
.Ltmp336:
	bl	__cxa_rethrow
.Ltmp337:
@ %bb.16:
.LBB39_17:
.Ltmp338:
.Ltmp339:
	bl	__cxa_end_catch
.Ltmp340:
	b	.LBB39_19
.LBB39_18:
.Ltmp343:
.Ltmp344:
	bl	__cxa_end_catch
.Ltmp345:
.LBB39_19:
	bl	__cxa_end_cleanup
.LBB39_20:
.Ltmp346:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.21:
.LCPI39_0:
.Ltmp434:
	.long	_ZNSt8time_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE2idE(GOT_PREL)-((.LPC39_0+8)-.Ltmp434)
.Lfunc_end39:
	.size	_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E, .Lfunc_end39-_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_St9_Get_timeIS3_E
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table39:
.Lexception16:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase7-.Lttbaseref7
.Lttbaseref7:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end16-.Lcst_begin16
.Lcst_begin16:
	.uleb128 .Lfunc_begin16-.Lfunc_begin16  @ >> Call Site 1 <<
	.uleb128 .Ltmp330-.Lfunc_begin16        @   Call between .Lfunc_begin16 and .Ltmp330
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp330-.Lfunc_begin16        @ >> Call Site 2 <<
	.uleb128 .Ltmp331-.Ltmp330              @   Call between .Ltmp330 and .Ltmp331
	.uleb128 .Ltmp332-.Lfunc_begin16        @     jumps to .Ltmp332
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp331-.Lfunc_begin16        @ >> Call Site 3 <<
	.uleb128 .Ltmp333-.Ltmp331              @   Call between .Ltmp331 and .Ltmp333
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp333-.Lfunc_begin16        @ >> Call Site 4 <<
	.uleb128 .Ltmp334-.Ltmp333              @   Call between .Ltmp333 and .Ltmp334
	.uleb128 .Ltmp335-.Lfunc_begin16        @     jumps to .Ltmp335
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp334-.Lfunc_begin16        @ >> Call Site 5 <<
	.uleb128 .Ltmp341-.Ltmp334              @   Call between .Ltmp334 and .Ltmp341
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp341-.Lfunc_begin16        @ >> Call Site 6 <<
	.uleb128 .Ltmp342-.Ltmp341              @   Call between .Ltmp341 and .Ltmp342
	.uleb128 .Ltmp343-.Lfunc_begin16        @     jumps to .Ltmp343
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp336-.Lfunc_begin16        @ >> Call Site 7 <<
	.uleb128 .Ltmp337-.Ltmp336              @   Call between .Ltmp336 and .Ltmp337
	.uleb128 .Ltmp338-.Lfunc_begin16        @     jumps to .Ltmp338
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp339-.Lfunc_begin16        @ >> Call Site 8 <<
	.uleb128 .Ltmp345-.Ltmp339              @   Call between .Ltmp339 and .Ltmp345
	.uleb128 .Ltmp346-.Lfunc_begin16        @     jumps to .Ltmp346
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp345-.Lfunc_begin16        @ >> Call Site 9 <<
	.uleb128 .Lfunc_end39-.Ltmp345          @   Call between .Ltmp345 and .Lfunc_end39
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end16:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.byte	2                               @ >> Action Record 2 <<
                                        @   Catch TypeInfo 2
	.byte	125                             @   Continue to action 1
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	_ZTIN10__cxxabiv115__forced_unwindE(target2) @ TypeInfo 2
	.long	0                               @ TypeInfo 1
.Lttbase7:
	.p2align	2
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.8,"aMS",%progbits,1
	.p2align	3, 0x0
.L.str:
	.asciz	"1'234'567 yyy 2,5"
	.size	.L.str, 18

	.type	.L.str.1,%object                @ @.str.1
	.section	.rodata.str4.4,"aMS",%progbits,4
	.p2align	2, 0x0
.L.str.1:
	.long	32                              @ 0x20
	.long	0                               @ 0x0
	.size	.L.str.1, 8

	.type	.L.str.5,%object                @ @.str.5
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.5:
	.asciz	"%Y-%m-%d %A"
	.size	.L.str.5, 12

	.type	.L.str.6,%object                @ @.str.6
	.section	.rodata.str1.8,"aMS",%progbits,1
	.p2align	3, 0x0
.L.str.6:
	.asciz	"2024-02-29"
	.size	.L.str.6, 11

	.type	.L.str.7,%object                @ @.str.7
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.7:
	.asciz	"%Y-%m-%d"
	.size	.L.str.7, 9

	.type	_ZTV1PIcE,%object               @ @_ZTV1PIcE
	.section	.data.rel.ro._ZTV1PIcE,"awG",%progbits,_ZTV1PIcE,comdat
	.weak	_ZTV1PIcE
	.p2align	2, 0x0
_ZTV1PIcE:
	.long	0
	.long	_ZTI1PIcE
	.long	_ZNSt8numpunctIcED2Ev
	.long	_ZN1PIcED0Ev
	.long	_ZNK1PIcE16do_decimal_pointEv
	.long	_ZNK1PIcE16do_thousands_sepEv
	.long	_ZNK1PIcE11do_groupingEv
	.long	_ZNK1PIcE11do_truenameEv
	.long	_ZNKSt8numpunctIcE12do_falsenameEv
	.size	_ZTV1PIcE, 36

	.type	_ZTS1PIcE,%object               @ @_ZTS1PIcE
	.section	.rodata._ZTS1PIcE,"aG",%progbits,_ZTS1PIcE,comdat
	.weak	_ZTS1PIcE
_ZTS1PIcE:
	.asciz	"1PIcE"
	.size	_ZTS1PIcE, 6

	.type	_ZTI1PIcE,%object               @ @_ZTI1PIcE
	.section	.data.rel.ro._ZTI1PIcE,"awG",%progbits,_ZTI1PIcE,comdat
	.weak	_ZTI1PIcE
	.p2align	2, 0x0
_ZTI1PIcE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTS1PIcE
	.long	_ZTISt8numpunctIcE
	.size	_ZTI1PIcE, 12

	.type	.L.str.9,%object                @ @.str.9
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.9:
	.asciz	"basic_string::_S_create"
	.size	.L.str.9, 24

	.type	_ZTV1PIwE,%object               @ @_ZTV1PIwE
	.section	.data.rel.ro._ZTV1PIwE,"awG",%progbits,_ZTV1PIwE,comdat
	.weak	_ZTV1PIwE
	.p2align	2, 0x0
_ZTV1PIwE:
	.long	0
	.long	_ZTI1PIwE
	.long	_ZNSt8numpunctIwED2Ev
	.long	_ZN1PIwED0Ev
	.long	_ZNK1PIwE16do_decimal_pointEv
	.long	_ZNK1PIwE16do_thousands_sepEv
	.long	_ZNK1PIwE11do_groupingEv
	.long	_ZNK1PIwE11do_truenameEv
	.long	_ZNKSt8numpunctIwE12do_falsenameEv
	.size	_ZTV1PIwE, 36

	.type	_ZTS1PIwE,%object               @ @_ZTS1PIwE
	.section	.rodata._ZTS1PIwE,"aG",%progbits,_ZTS1PIwE,comdat
	.weak	_ZTS1PIwE
_ZTS1PIwE:
	.asciz	"1PIwE"
	.size	_ZTS1PIwE, 6

	.type	_ZTI1PIwE,%object               @ @_ZTI1PIwE
	.section	.data.rel.ro._ZTI1PIwE,"awG",%progbits,_ZTI1PIwE,comdat
	.weak	_ZTI1PIwE
	.p2align	2, 0x0
_ZTI1PIwE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTS1PIwE
	.long	_ZTISt8numpunctIwE
	.size	_ZTI1PIwE, 12

	.type	_ZTV2Up,%object                 @ @_ZTV2Up
	.section	.data.rel.ro._ZTV2Up,"awG",%progbits,_ZTV2Up,comdat
	.weak	_ZTV2Up
	.p2align	2, 0x0
_ZTV2Up:
	.long	0
	.long	_ZTI2Up
	.long	_ZNSt7collateIcED2Ev
	.long	_ZN2UpD0Ev
	.long	_ZNK2Up10do_compareEPKcS1_S1_S1_
	.long	_ZNKSt7collateIcE12do_transformEPKcS2_
	.long	_ZNKSt7collateIcE7do_hashEPKcS2_
	.size	_ZTV2Up, 28

	.type	_ZTS2Up,%object                 @ @_ZTS2Up
	.section	.rodata._ZTS2Up,"aG",%progbits,_ZTS2Up,comdat
	.weak	_ZTS2Up
_ZTS2Up:
	.asciz	"2Up"
	.size	_ZTS2Up, 4

	.type	_ZTI2Up,%object                 @ @_ZTI2Up
	.section	.data.rel.ro._ZTI2Up,"awG",%progbits,_ZTI2Up,comdat
	.weak	_ZTI2Up
	.p2align	2, 0x0
_ZTI2Up:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTS2Up
	.long	_ZTISt7collateIcE
	.size	_ZTI2Up, 12

	.section	".linker-options","e",%llvm_linker_options
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym __cxa_end_cleanup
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
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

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
	.file	"older_strings.cpp"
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
	.pad	#876
	sub	sp, sp, #876
.Ltmp0:
	mov	r0, #16
	bl	_Znwj
.Ltmp1:
@ %bb.1:
	mov	r3, #3
	mov	r2, r0
	str	r3, [r0, #4]
	mov	r0, #120
	strb	r0, [r2, #14]
	movw	r1, #30840
	mov	r0, r2
	mov	r6, #0
	strh	r1, [r0, #12]!
	mov	r1, r2
	str	r6, [r1, #8]!
	ldr	r7, .LCPI0_78
.LPC0_0:
	ldr	r7, [pc, r7]
	cmp	r2, r7
	bne	.LBB0_46
@ %bb.2:
	str	r0, [sp, #872]
	ldr	r1, [r1]
	cmp	r1, #0
	bpl	.LBB0_4
.LBB0_3:
.Ltmp3:
	add	r1, sp, #100
	mov	r0, r2
	mov	r2, #0
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEj
.Ltmp4:
.LBB0_4:
	ldr	r1, [sp, #872]
	str	r0, [sp, #868]
	sub	r0, r1, r0
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_79
.LPC0_2:
	add	r0, pc, r0
	bl	printf
.Ltmp6:
	ldr	r1, .LCPI0_80
	add	r0, sp, #868
	mov	r2, #2
.LPC0_3:
	add	r1, pc, r1
	bl	_ZNSs6appendEPKcj
.Ltmp7:
@ %bb.5:
	ldr	r2, [sp, #868]
	mov	r3, #0
	ldr	r1, [sp, #872]
	ldr	r0, [r2, #-8]
	cmp	r0, #5
	ldrhs	r3, [r2, #-12]
	ldr	r0, .LCPI0_81
.LPC0_4:
	add	r0, pc, r0
	bl	printf
	ldr	r1, [r7, #4]
	add	r0, r7, #12
	mov	r2, #40
	str	r0, [sp, #864]
	cmp	r1, #40
	blo	.LBB0_10
@ %bb.6:
	ldr	r0, .LCPI0_82
.LPC0_5:
	ldr	r0, [pc, r0]
	ldrb	r0, [r0]
	cmp	r0, #0
	bne	.LBB0_8
@ %bb.7:
	ldr	r0, [r7, #8]
	dmb	ish
	cmp	r0, #1
	bge	.LBB0_9
	b	.LBB0_13
.LBB0_8:
	ldr	r0, [r7, #8]
	cmp	r0, #1
	blt	.LBB0_13
.LBB0_9:
	ldr	r0, [sp, #864]
	mov	r2, r1
.LBB0_10:
	ldr	r1, [r0, #-12]!
	sub	r2, r2, r1
.Ltmp9:
	add	r1, sp, #100
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEj
	mov	r1, r0
.Ltmp10:
@ %bb.11:
	ldr	r2, [sp, #864]
	sub	r0, r2, #12
	cmp	r0, r7
	bne	.LBB0_52
.LBB0_12:
	str	r1, [sp, #864]
.LBB0_13:
	ldr	r0, [sp, #868]
	ldr	r1, [r0, #-12]
	cmp	r1, #0
	bne	.LBB0_16
@ %bb.14:
.Ltmp338:
	ldr	r0, .LCPI0_83
	mov	r2, #1
	ldr	r1, .LCPI0_84
	mov	r3, #0
.LPC0_7:
	add	r0, pc, r0
.LPC0_8:
	add	r1, pc, r1
	bl	_ZSt24__throw_out_of_range_fmtPKcz
.Ltmp339:
@ %bb.15:
.LBB0_16:
	sub	r2, r1, #1
	cmp	r2, #3
	movhs	r2, #3
.Ltmp11:
	add	r1, r0, #1
	add	r0, sp, #864
	bl	_ZNSs6assignEPKcj
.Ltmp12:
@ %bb.17:
	ldr	r4, [sp, #864]
	ldr	r0, [r4, #-4]
	cmp	r0, #0
	bmi	.LBB0_24
@ %bb.18:
	ldr	r1, [r4, #-12]
	cmp	r1, #0
	beq	.LBB0_24
@ %bb.19:
	ldr	r1, .LCPI0_85
.LPC0_9:
	ldr	r1, [pc, r1]
	ldrb	r1, [r1]
	cmp	r1, #0
	bne	.LBB0_21
@ %bb.20:
	ldr	r0, [r4, #-4]
	dmb	ish
.LBB0_21:
	cmp	r0, #1
	blt	.LBB0_23
@ %bb.22:
.Ltmp13:
	add	r0, sp, #864
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	bl	_ZNSs9_M_mutateEjjj
.Ltmp14:
.LBB0_23:
	ldr	r4, [sp, #864]
	mvn	r0, #0
	str	r0, [r4, #-4]
.LBB0_24:
.Ltmp15:
	add	r0, sp, #864
	bl	_ZNSs3endEv
.Ltmp16:
@ %bb.25:
.Ltmp17:
	mov	r2, r0
	mov	r0, #113
	str	r0, [sp]
	add	r0, sp, #864
	mov	r1, r4
	mov	r3, #5
	bl	_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_jc
.Ltmp18:
@ %bb.26:
.Ltmp19:
	add	r0, sp, #864
	mov	r1, #7
	mov	r2, #114
	bl	_ZNSs6resizeEjc
.Ltmp20:
@ %bb.27:
.Ltmp21:
	add	r0, sp, #864
	mov	r1, #115
	bl	_ZNSs9push_backEc
.Ltmp22:
@ %bb.28:
	ldr	r0, [sp, #872]
	ldr	r1, [r0, #-4]
	cmn	r1, #1
	movle	r1, #0
	strle	r1, [r0, #-4]
	ldr	r1, [sp, #864]
	ldr	r2, [r1, #-4]
	cmn	r2, #1
	movle	r2, #0
	strle	r2, [r1, #-4]
	str	r0, [sp, #864]
	str	r1, [sp, #872]
	ldr	r2, [r1, #-12]
.Ltmp23:
	ldr	r0, .LCPI0_86
.LPC0_10:
	ldr	r0, [pc, r0]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp24:
@ %bb.29:
.Ltmp25:
	mov	r1, #124
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp26:
@ %bb.30:
	ldr	r1, [sp, #864]
	ldr	r2, [r1, #-12]
.Ltmp27:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp28:
@ %bb.31:
.Ltmp29:
	mov	r1, #124
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp30:
@ %bb.32:
	ldr	r1, .LCPI0_87
	mov	r4, r0
	add	r0, sp, #872
	mvn	r2, #0
.LPC0_11:
	add	r1, pc, r1
	bl	_ZNKSs5rfindEPKcj
	mov	r1, r0
.Ltmp31:
	mov	r0, r4
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp32:
@ %bb.33:
	ldr	r1, .LCPI0_88
	mov	r4, r0
	add	r0, sp, #872
	mov	r2, #0
.LPC0_12:
	add	r1, pc, r1
	bl	_ZNKSs13find_first_ofEPKcj
	mov	r1, r0
.Ltmp33:
	mov	r0, r4
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp34:
@ %bb.34:
	ldr	r1, .LCPI0_89
	mov	r4, r0
	add	r0, sp, #872
	mvn	r2, #0
.LPC0_13:
	add	r1, pc, r1
	bl	_ZNKSs16find_last_not_ofEPKcj
	mov	r1, r0
.Ltmp35:
	mov	r0, r4
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp36:
@ %bb.35:
	mov	r4, r0
	add	r0, sp, #872
	add	r1, sp, #864
	bl	_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_
	uxtb	r0, r0
	lsr	r1, r0, #7
.Ltmp37:
	mov	r0, r4
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp38:
@ %bb.36:
.Ltmp39:
	mov	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp40:
@ %bb.37:
.Ltmp41:
	add	r4, sp, #100
	mov	r0, r4
	bl	_ZNSt14basic_ifstreamIcSt11char_traitsIcEEC1Ev
.Ltmp42:
@ %bb.38:
	ldr	r0, [sp, #100]
	mov	r1, #4
	ldr	r0, [r0, #-12]
	add	r0, r4, r0
	str	r1, [r0, #16]
	ldr	r1, [r0, #20]
.Ltmp44:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.Ltmp45:
@ %bb.39:
.Ltmp46:
	ldr	r1, .LCPI0_14
	add	r5, sp, #100
	mov	r2, #8
.LPC0_14:
	add	r1, pc, r1
	mov	r0, r5
	bl	_ZNSt14basic_ifstreamIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode
.Ltmp47:
@ %bb.40:
	ldr	r1, .LCPI0_15
	mov	r0, r5
.LPC0_15:
	ldr	r1, [pc, r1]
	bl	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED2Ev
	add	r0, r5, #144
	bl	_ZNSt8ios_baseD2Ev
.LBB0_41:
.Ltmp61:
	ldr	r1, .LCPI0_20
	add	r0, sp, #384
	add	r2, sp, #660
.LPC0_20:
	add	r1, pc, r1
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp62:
@ %bb.42:
.Ltmp64:
	add	r4, sp, #100
	add	r1, sp, #384
	mov	r2, #8
	mov	r0, r4
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKSsSt13_Ios_Openmode
.Ltmp65:
@ %bb.43:
	add	r0, sp, #384
	bl	_ZNSsD2Ev
	ldr	r0, [sp, #100]
	mov	r1, #4
	ldr	r0, [r0, #-12]
	add	r0, r4, r0
	str	r1, [r0, #16]
	ldr	r1, [r0, #20]
.Ltmp67:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.Ltmp68:
@ %bb.44:
.Ltmp70:
	add	r0, sp, #100
	add	r1, sp, #384
	bl	_ZNSirsERi
.Ltmp71:
@ %bb.45:
	add	r0, sp, #100
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev
	b	.LBB0_69
.LBB0_46:
	str	r3, [r2]
	mov	r3, r2
	str	r6, [r3, #8]!
	strb	r6, [r2, #15]
	str	r0, [sp, #872]
	ldr	r3, [r3]
	cmp	r3, #0
	bmi	.LBB0_3
@ %bb.47:
	ldr	r2, .LCPI0_1
.LPC0_1:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	bne	.LBB0_51
@ %bb.48:
	dmb	ish
.LBB0_49:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	add	r2, r2, #1
	strex	r3, r2, [r1]
	cmp	r3, #0
	bne	.LBB0_49
@ %bb.50:
	dmb	ish
	b	.LBB0_4
.LBB0_51:
	add	r2, r3, #1
	str	r2, [r1]
	b	.LBB0_4
.LBB0_52:
	mov	r4, r1
	sub	r1, r2, #4
	ldr	r2, .LCPI0_6
.LPC0_6:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	bne	.LBB0_56
@ %bb.53:
	dmb	ish
.LBB0_54:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r6, r3, [r1]
	cmp	r6, #0
	bne	.LBB0_54
@ %bb.55:
	dmb	ish
	b	.LBB0_57
.LBB0_56:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
.LBB0_57:
	cmp	r2, #0
	mov	r1, r4
	bgt	.LBB0_12
@ %bb.58:
	bl	_ZdlPv
	mov	r1, r4
	b	.LBB0_12
.LBB0_59:
.Ltmp72:
	b	.LBB0_61
.LBB0_60:
.Ltmp69:
.LBB0_61:
	mov	r4, r0
	add	r0, sp, #100
	mov	r5, r1
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev
	b	.LBB0_64
.LBB0_62:
.Ltmp66:
	mov	r4, r0
	add	r0, sp, #384
	mov	r5, r1
	bl	_ZNSsD2Ev
	b	.LBB0_64
.LBB0_63:
.Ltmp63:
	mov	r5, r1
	mov	r4, r0
.LBB0_64:
	cmp	r5, #2
	bne	.LBB0_291
@ %bb.65:
	mov	r0, r4
	bl	__cxa_begin_catch
	mov	r4, r0
.Ltmp73:
	ldr	r0, .LCPI0_21
	mov	r2, #10
.LPC0_21:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI0_22
.LPC0_22:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp74:
@ %bb.66:
	ldr	r0, [r4]
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	mov	r1, r0
.Ltmp75:
	ldr	r0, .LCPI0_23
.LPC0_23:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp76:
@ %bb.67:
.Ltmp77:
	mov	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp78:
@ %bb.68:
.Ltmp82:
	bl	__cxa_end_catch
.Ltmp83:
.LBB0_69:
	mov	r0, #8
	bl	__cxa_allocate_exception
	mov	r4, r0
	mov	r0, #0
	str	r0, [sp, #100]
	bl	_ZNSt3_V215system_categoryEv
	str	r0, [sp, #104]
.Ltmp85:
	ldr	r1, .LCPI0_24
	add	r2, sp, #100
	mov	r0, r4
.LPC0_24:
	add	r1, pc, r1
	bl	_ZNSt8ios_base7failureC2EPKcRKSt10error_code
.Ltmp86:
@ %bb.70:
.Ltmp88:
	ldr	r1, .LCPI0_25
	mov	r0, r4
.LPC0_25:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI0_26
.LPC0_26:
	ldr	r2, [pc, r2]
	bl	__cxa_throw
.Ltmp89:
	b	.LBB0_105
.LBB0_71:
.Ltmp84:
	b	.LBB0_291
.LBB0_72:
.Ltmp90:
	mov	r6, r1
	mov	r5, r0
	b	.LBB0_74
.LBB0_73:
.Ltmp87:
	mov	r5, r0
	mov	r0, r4
	mov	r6, r1
	bl	__cxa_free_exception
.LBB0_74:
	cmp	r6, #1
	bne	.LBB0_291
@ %bb.75:
	mov	r0, r5
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
.Ltmp91:
	ldr	r0, .LCPI0_27
.LPC0_27:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp92:
@ %bb.76:
.Ltmp93:
	mov	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp94:
@ %bb.77:
.Ltmp98:
	bl	__cxa_end_catch
.Ltmp99:
@ %bb.78:
	mov	r0, #16
	bl	__cxa_allocate_exception
	mov	r5, r0
	bl	_ZNSt3_V216generic_categoryEv
	mov	r8, r0
.Ltmp101:
	ldr	r1, .LCPI0_28
	add	r0, sp, #100
	add	r2, sp, #384
.LPC0_28:
	add	r1, pc, r1
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp102:
@ %bb.79:
.Ltmp104:
	add	r3, sp, #100
	mov	r0, r5
	mov	r1, #5
	mov	r2, r8
	bl	_ZNSt12system_errorC2ESt10error_codeRKSs
.Ltmp105:
@ %bb.80:
.Ltmp107:
	ldr	r1, .LCPI0_29
	mov	r0, r5
.LPC0_29:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI0_30
.LPC0_30:
	ldr	r2, [pc, r2]
	bl	__cxa_throw
.Ltmp108:
	b	.LBB0_105
.LBB0_81:
.Ltmp109:
	mov	r6, r0
	add	r0, sp, #100
	mov	r4, r1
	bl	_ZNSsD2Ev
	b	.LBB0_85
.LBB0_82:
.Ltmp106:
	mov	r6, r0
	add	r0, sp, #100
	mov	r4, r1
	bl	_ZNSsD2Ev
	b	.LBB0_84
.LBB0_83:
.Ltmp103:
	mov	r4, r1
	mov	r6, r0
.LBB0_84:
	mov	r0, r5
	bl	__cxa_free_exception
.LBB0_85:
	cmp	r4, #3
	bne	.LBB0_291
@ %bb.86:
	mov	r0, r6
	bl	__cxa_begin_catch
	mov	r5, r0
	ldr	r0, [r0]
	ldr	r1, [r0, #8]
	mov	r0, r5
	blx	r1
	mov	r1, r0
.Ltmp110:
	ldr	r0, .LCPI0_31
.LPC0_31:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp111:
@ %bb.87:
.Ltmp112:
	mov	r1, #124
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp113:
@ %bb.88:
	ldrd	r2, r3, [r5, #8]
	mov	r6, r0
	ldr	r0, [r3]
	ldr	r5, [r0, #12]
.Ltmp115:
	add	r0, sp, #100
	mov	r1, r3
	blx	r5
.Ltmp116:
@ %bb.89:
	ldr	r1, [sp, #100]
	ldr	r2, [r1, #-12]
.Ltmp118:
	mov	r0, r6
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp119:
@ %bb.90:
.Ltmp120:
	mov	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp121:
@ %bb.91:
	add	r0, sp, #100
	bl	_ZNSsD2Ev
.Ltmp125:
	bl	__cxa_end_catch
.Ltmp126:
@ %bb.92:
	ldr	r0, .LCPI0_32
.LPC0_32:
	add	r0, pc, r0
	ldrb	r0, [r0]
	dmb	ish
	tst	r0, #1
	beq	.LBB0_106
.LBB0_93:
	ldr	r0, .LCPI0_38
.LPC0_38:
	add	r0, pc, r0
	str	r0, [sp, #860]
	mov	r0, #7
	str	r0, [sp, #856]
.Ltmp128:
	ldr	r0, .LCPI0_39
	add	r1, sp, #856
.LPC0_39:
	ldr	r0, [pc, r0]
	bl	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
.Ltmp129:
@ %bb.94:
.Ltmp130:
	mov	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp131:
@ %bb.95:
	ldr	r1, [sp, #860]
	mov	r5, r0
	ldr	r2, [sp, #856]
	ldr	r0, [r1]
	ldr	r3, [r0, #12]
.Ltmp133:
	add	r0, sp, #100
	blx	r3
.Ltmp134:
@ %bb.96:
	ldr	r1, [sp, #100]
	ldr	r2, [r1, #-12]
.Ltmp136:
	mov	r0, r5
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp137:
@ %bb.97:
.Ltmp138:
	mov	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp139:
@ %bb.98:
	mov	r5, r0
	ldr	r0, [r8]
	ldr	r3, [r0, #12]
.Ltmp141:
	add	r0, sp, #384
	mov	r1, r8
	mov	r2, #2
	blx	r3
.Ltmp142:
@ %bb.99:
	ldr	r1, [sp, #384]
	ldr	r2, [r1, #-12]
.Ltmp144:
	mov	r0, r5
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp145:
@ %bb.100:
.Ltmp146:
	mov	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp147:
@ %bb.101:
	add	r0, sp, #384
	bl	_ZNSsD2Ev
	add	r0, sp, #100
	bl	_ZNSsD2Ev
	mov	r0, #8
	bl	__cxa_allocate_exception
	mov	r4, r0
.Ltmp149:
	ldr	r1, .LCPI0_40
	add	r0, sp, #384
	add	r2, sp, #660
.LPC0_40:
	add	r1, pc, r1
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp150:
@ %bb.102:
.Ltmp152:
	ldr	r2, .LCPI0_41
	add	r0, sp, #100
	add	r1, sp, #384
.LPC0_41:
	add	r2, pc, r2
	bl	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_
.Ltmp153:
@ %bb.103:
	mov	r8, #1
.Ltmp155:
	add	r1, sp, #100
	mov	r0, r4
	bl	_ZNSt16invalid_argumentC1ERKSs
.Ltmp156:
@ %bb.104:
	mov	r8, #0
.Ltmp157:
	ldr	r1, .LCPI0_42
	mov	r0, r4
.LPC0_42:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI0_43
.LPC0_43:
	ldr	r2, [pc, r2]
	bl	__cxa_throw
.Ltmp158:
.LBB0_105:
.LBB0_106:
	ldr	r0, .LCPI0_33
.LPC0_33:
	add	r0, pc, r0
	bl	__cxa_guard_acquire
	cmp	r0, #0
	beq	.LBB0_93
@ %bb.107:
	ldr	r0, .LCPI0_34
.LPC0_34:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI0_35
	ldr	r2, .LCPI0_36
.LPC0_35:
	add	r1, pc, r1
.LPC0_36:
	add	r2, pc, r2
	bl	__cxa_atexit
	ldr	r0, .LCPI0_37
.LPC0_37:
	add	r0, pc, r0
	bl	__cxa_guard_release
	b	.LBB0_93
.LBB0_108:
.Ltmp159:
	mov	r5, r0
	add	r0, sp, #100
	mov	r6, r1
	bl	_ZNSsD2Ev
	add	r0, sp, #384
	bl	_ZNSsD2Ev
	cmp	r8, #0
	bne	.LBB0_111
	b	.LBB0_112
.LBB0_109:
.Ltmp154:
	mov	r5, r0
	add	r0, sp, #384
	mov	r6, r1
	bl	_ZNSsD2Ev
	b	.LBB0_111
.LBB0_110:
.Ltmp151:
	mov	r6, r1
	mov	r5, r0
.LBB0_111:
	mov	r0, r4
	bl	__cxa_free_exception
.LBB0_112:
	cmp	r6, #4
	bne	.LBB0_291
@ %bb.113:
	mov	r0, r5
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
.Ltmp160:
	add	r0, sp, #100
	add	r2, sp, #384
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp161:
@ %bb.114:
	ldr	r1, [sp, #100]
	ldr	r2, [r1, #-12]
.Ltmp163:
	ldr	r0, .LCPI0_44
.LPC0_44:
	ldr	r0, [pc, r0]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp164:
@ %bb.115:
.Ltmp165:
	mov	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp166:
@ %bb.116:
	add	r0, sp, #100
	bl	_ZNSsD2Ev
.Ltmp170:
	bl	__cxa_end_catch
.Ltmp171:
@ %bb.117:
.Ltmp173:
	ldr	r1, .LCPI0_45
	add	r0, sp, #100
	add	r2, sp, #384
.LPC0_45:
	add	r1, pc, r1
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp174:
@ %bb.118:
.Ltmp176:
	add	r0, sp, #100
	mov	r1, #0
	mov	r2, #10
	bl	_ZSt4stoiRKSsPji
.Ltmp177:
@ %bb.119:
	add	r0, sp, #100
	bl	_ZNSsD2Ev
	b	.LBB0_126
.LBB0_120:
.Ltmp178:
	mov	r4, r0
	add	r0, sp, #100
	mov	r5, r1
	bl	_ZNSsD2Ev
	b	.LBB0_122
.LBB0_121:
.Ltmp175:
	mov	r5, r1
	mov	r4, r0
.LBB0_122:
	cmp	r5, #2
	bne	.LBB0_291
@ %bb.123:
	mov	r0, r4
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
.Ltmp179:
	ldr	r0, .LCPI0_46
.LPC0_46:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp180:
@ %bb.124:
.Ltmp181:
	mov	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp182:
@ %bb.125:
.Ltmp186:
	bl	__cxa_end_catch
.Ltmp187:
.LBB0_126:
.Ltmp189:
	ldr	r1, .LCPI0_47
	add	r0, sp, #100
	add	r2, sp, #384
.LPC0_47:
	add	r1, pc, r1
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp190:
@ %bb.127:
.Ltmp192:
	add	r0, sp, #852
	add	r1, sp, #100
	mov	r2, #9
	mvn	r3, #0
	bl	_ZNKSs6substrEjj
.Ltmp193:
@ %bb.128:
	add	r0, sp, #852
	bl	_ZNSsD2Ev
	add	r0, sp, #100
	bl	_ZNSsD2Ev
	b	.LBB0_135
.LBB0_129:
.Ltmp194:
	mov	r4, r0
	add	r0, sp, #100
	mov	r5, r1
	bl	_ZNSsD2Ev
	b	.LBB0_131
.LBB0_130:
.Ltmp191:
	mov	r5, r1
	mov	r4, r0
.LBB0_131:
	cmp	r5, #5
	bne	.LBB0_291
@ %bb.132:
	mov	r0, r4
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
.Ltmp195:
	ldr	r0, .LCPI0_48
.LPC0_48:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp196:
@ %bb.133:
.Ltmp197:
	mov	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp198:
@ %bb.134:
.Ltmp202:
	bl	__cxa_end_catch
.Ltmp203:
.LBB0_135:
	add	r0, r7, #12
	str	r0, [sp, #848]
	str	r0, [sp, #16]                   @ 4-byte Spill
	str	r0, [sp, #844]
.Ltmp205:
	ldr	r1, .LCPI0_49
	add	r0, sp, #100
	add	r2, sp, #384
.LPC0_49:
	add	r1, pc, r1
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp206:
@ %bb.136:
.Ltmp208:
	add	r0, sp, #660
	add	r1, sp, #100
	mov	r2, #8
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKSsSt13_Ios_Openmode
.Ltmp209:
@ %bb.137:
	add	r4, sp, #100
	mov	r0, r4
	bl	_ZNSsD2Ev
	ldr	r9, .LCPI0_50
	add	r8, sp, #660
	ldr	r10, .LCPI0_51
	add	r6, sp, #848
	add	r5, sp, #384
.LPC0_50:
	add	r9, pc, r9
.LPC0_51:
	add	r10, pc, r10
	add	r11, sp, #844
.LBB0_138:                              @ =>This Inner Loop Header: Depth=1
.Ltmp211:
	mov	r0, r8
	mov	r1, r6
	bl	_ZSt7getlineIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RSbIS4_S5_T1_E
.Ltmp212:
@ %bb.139:                              @   in Loop: Header=BB0_138 Depth=1
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r0, r0, r1
	ldrb	r0, [r0, #20]
	tst	r0, #5
	bne	.LBB0_144
@ %bb.140:                              @   in Loop: Header=BB0_138 Depth=1
.Ltmp329:
	mov	r0, r5
	mov	r1, r9
	mov	r2, r6
	bl	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_
.Ltmp330:
@ %bb.141:                              @   in Loop: Header=BB0_138 Depth=1
.Ltmp332:
	mov	r0, r4
	mov	r1, r5
	mov	r2, r10
	bl	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_
.Ltmp333:
@ %bb.142:                              @   in Loop: Header=BB0_138 Depth=1
.Ltmp335:
	mov	r0, r11
	mov	r1, r4
	bl	_ZNSs6appendERKSs
.Ltmp336:
@ %bb.143:                              @   in Loop: Header=BB0_138 Depth=1
	mov	r0, r4
	bl	_ZNSsD2Ev
	mov	r0, r5
	bl	_ZNSsD2Ev
	b	.LBB0_138
.LBB0_144:
	ldr	r1, [sp, #844]
	ldr	r2, [r1, #-12]
.Ltmp214:
	ldr	r0, .LCPI0_52
.LPC0_52:
	ldr	r0, [pc, r0]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp215:
@ %bb.145:
.Ltmp216:
	mov	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp217:
@ %bb.146:
.Ltmp219:
	ldr	r1, .LCPI0_53
	add	r0, sp, #100
	add	r2, sp, #20
.LPC0_53:
	add	r1, pc, r1
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp220:
@ %bb.147:
	ldr	r1, [sp, #100]
.Ltmp222:
	add	r0, sp, #384
	mov	r2, #16
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEEC1EPKcSt13_Ios_Openmode
.Ltmp223:
@ %bb.148:
	add	r0, sp, #100
	bl	_ZNSsD2Ev
.Ltmp225:
	ldr	r1, .LCPI0_54
	add	r0, sp, #384
	mov	r2, #3
.LPC0_54:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp226:
@ %bb.149:
.Ltmp227:
	add	r0, sp, #384
	mov	r1, #5
	bl	_ZNSolsEi
.Ltmp228:
@ %bb.150:
.Ltmp229:
	add	r0, sp, #384
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEE5closeEv
.Ltmp230:
@ %bb.151:
.Ltmp232:
	ldr	r1, .LCPI0_55
	add	r0, sp, #20
	add	r2, sp, #96
.LPC0_55:
	add	r1, pc, r1
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp233:
@ %bb.152:
.Ltmp235:
	add	r0, sp, #100
	add	r1, sp, #20
	mov	r2, #24
	bl	_ZNSt13basic_fstreamIcSt11char_traitsIcEEC1ERKSsSt13_Ios_Openmode
.Ltmp236:
@ %bb.153:
	add	r0, sp, #20
	bl	_ZNSsD2Ev
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	str	r0, [sp, #96]
.Ltmp238:
	add	r4, sp, #100
	add	r1, sp, #96
	mov	r0, r4
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RSbIS4_S5_T1_E
.Ltmp239:
@ %bb.154:
	ldr	r1, [sp, #96]
	ldr	r2, [r1, #-12]
.Ltmp240:
	ldr	r0, .LCPI0_56
.LPC0_56:
	ldr	r0, [pc, r0]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp241:
@ %bb.155:
.Ltmp242:
	mov	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp243:
@ %bb.156:
	ldr	r0, .LCPI0_57
.LPC0_57:
	add	r0, pc, r0
	bl	remove
.Ltmp245:
	movw	r1, #0
	mov	r0, #0
	movt	r1, #16396
	mov	r2, #328
	strd	r0, r1, [sp]
	add	r0, sp, #92
	ldr	r1, .LCPI0_58
.LPC0_58:
	ldr	r1, [pc, r1]
	ldr	r3, .LCPI0_59
.LPC0_59:
	add	r3, pc, r3
	bl	_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_jPKS2_St9__va_listEjS5_z
.Ltmp246:
@ %bb.157:
	ldr	r1, [sp, #92]
	ldr	r2, [r1, #-12]
.Ltmp248:
	ldr	r0, .LCPI0_60
.LPC0_60:
	ldr	r0, [pc, r0]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp249:
@ %bb.158:
.Ltmp251:
	ldr	r1, .LCPI0_61
	mov	r5, r0
	add	r0, sp, #88
	add	r2, sp, #87
.LPC0_61:
	add	r1, pc, r1
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
.Ltmp252:
@ %bb.159:
.Ltmp254:
	add	r0, sp, #88
	mov	r1, #0
	bl	_ZSt4stodRKSsPj
.Ltmp255:
@ %bb.160:
.Ltmp256:
	mov	r2, r0
	mov	r0, r5
	mov	r3, r1
	bl	_ZNSo9_M_insertIdEERSoT_
.Ltmp257:
@ %bb.161:
	movw	r1, #23586
	strh	r1, [sp, #24]
	ldr	r1, .LCPI0_62
.LPC0_62:
	add	r1, pc, r1
	str	r1, [sp, #20]
.Ltmp259:
	add	r1, sp, #20
	bl	_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE
.Ltmp260:
@ %bb.162:
.Ltmp262:
	mov	r5, r0
	mov	r0, #49
	str	r0, [sp]
	add	r0, sp, #76
	ldr	r1, .LCPI0_63
	mvn	r2, #0
	mov	r3, #48
.LPC0_63:
	add	r1, pc, r1
	bl	_ZNSt6bitsetILj5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
.Ltmp263:
@ %bb.163:
.Ltmp264:
	add	r0, sp, #80
	add	r1, sp, #76
	bl	_ZNKSt6bitsetILj5EE9to_stringEv
.Ltmp265:
@ %bb.164:
	ldr	r1, [sp, #80]
	ldr	r2, [r1, #-12]
.Ltmp267:
	mov	r0, r5
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp268:
@ %bb.165:
.Ltmp269:
	mov	r1, #32
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp270:
@ %bb.166:
.Ltmp272:
	mov	r5, r0
	ldr	r0, .LCPI0_64
	add	r2, sp, #67
.LPC0_64:
	add	r0, pc, r0
	add	r1, r0, #4
	bl	_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag
.Ltmp273:
@ %bb.167:
	str	r0, [sp, #68]
.Ltmp275:
	ldr	r1, .LCPI0_65
	add	r0, sp, #68
	mov	r2, #1
.LPC0_65:
	add	r1, pc, r1
	bl	_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsj
.Ltmp276:
@ %bb.168:
	ldr	r1, [r0]
	ldr	r2, .LCPI0_66
.LPC0_66:
	add	r2, pc, r2
	add	r2, r2, #12
	str	r2, [r0]
	str	r1, [sp, #72]
	ldr	r1, [r1, #-12]
.Ltmp278:
	mov	r0, r5
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp279:
@ %bb.169:
.Ltmp281:
	mov	r5, r0
	mov	r0, #28
	bl	_Znwj
.Ltmp282:
@ %bb.170:
	mov	r6, #120
	mov	r1, r0
	mov	r3, #0
	mov	r2, #3
	str	r6, [r0, #16]
	str	r6, [r0, #20]
	strd	r2, r3, [r0, #4]
	str	r6, [r1, #12]!
	ldr	r6, .LCPI0_67
.LPC0_67:
	add	r6, pc, r6
	cmp	r0, r6
	beq	.LBB0_172
@ %bb.171:
	str	r3, [r0, #24]
	str	r2, [r0]
	str	r3, [r0, #8]
.LBB0_172:
	str	r1, [sp, #60]
	ldr	r1, [r1]
	subs	r1, r1, #120
	ldreq	r1, [r0, #16]
	subseq	r1, r1, #120
	beq	.LBB0_174
@ %bb.173:
	clz	r0, r1
	b	.LBB0_175
.LBB0_174:
	ldr	r0, [r0, #20]
	sub	r0, r0, #120
	clz	r0, r0
.LBB0_175:
	lsr	r1, r0, #5
.Ltmp284:
	mov	r0, r5
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp285:
@ %bb.176:
.Ltmp286:
	mov	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp287:
@ %bb.177:
	add	r0, sp, #60
	bl	_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev
	add	r0, sp, #72
	bl	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
	add	r0, sp, #68
	bl	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
	add	r0, sp, #80
	bl	_ZNSsD2Ev
	add	r0, sp, #88
	bl	_ZNSsD2Ev
	add	r0, sp, #92
	bl	_ZNSsD2Ev
.Ltmp289:
	ldr	r1, .LCPI0_68
	add	r0, sp, #52
.LPC0_68:
	add	r1, pc, r1
	bl	_ZNSt13runtime_errorC1EPKc
.Ltmp290:
@ %bb.178:
	add	r5, sp, #52
	add	r0, sp, #92
	mov	r1, r5
	bl	_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_
	mov	r0, r5
	bl	_ZNSt13runtime_errorD1Ev
	ldr	r0, [sp, #92]
	str	r0, [sp, #48]
	cmp	r0, #0
	beq	.LBB0_180
@ %bb.179:
	add	r0, sp, #48
	bl	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.LBB0_180:
.Ltmp292:
	add	r0, sp, #48
	bl	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp293:
@ %bb.181:
.LBB0_182:
.Ltmp294:
	mov	r5, r0
	ldr	r0, [sp, #48]
	mov	r6, r1
	cmp	r0, #0
	beq	.LBB0_184
@ %bb.183:
	add	r0, sp, #48
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB0_184:
	cmp	r6, #6
	bne	.LBB0_210
@ %bb.185:
	mov	r0, r5
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	mov	r1, r0
.Ltmp295:
	ldr	r0, .LCPI0_69
.LPC0_69:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp296:
@ %bb.186:
.Ltmp297:
	mov	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp298:
@ %bb.187:
.Ltmp303:
	bl	__cxa_end_catch
.Ltmp304:
@ %bb.188:
.Ltmp306:
	add	r0, sp, #20
	bl	_ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_
.Ltmp307:
@ %bb.189:
.Ltmp309:
	add	r0, sp, #20
	bl	_ZNSt6futureIvE3getEv
.Ltmp310:
@ %bb.190:
	add	r0, sp, #20
	bl	_ZNSt14__basic_futureIvED2Ev
.Ltmp312:
	add	r0, sp, #20
	bl	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev
.Ltmp313:
@ %bb.191:
.Ltmp315:
	ldr	r2, .LCPI0_70
	add	r0, sp, #88
	add	r1, sp, #20
.LPC0_70:
	add	r2, pc, r2
	add	r3, r2, #4
	bl	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_
.Ltmp316:
@ %bb.192:
	ldr	r1, [sp, #88]
	ldr	r2, [r1, #-12]
.Ltmp318:
	ldr	r0, .LCPI0_71
.LPC0_71:
	ldr	r0, [pc, r0]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp319:
@ %bb.193:
.Ltmp321:
	ldr	r2, .LCPI0_72
	mov	r5, r0
	add	r0, sp, #80
	add	r1, sp, #20
.LPC0_72:
	add	r2, pc, r2
	add	r3, r2, #2
	bl	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_
.Ltmp322:
@ %bb.194:
	ldr	r0, [sp, #80]
	ldr	r1, [r0, #-12]
.Ltmp324:
	mov	r0, r5
	bl	_ZNSo9_M_insertImEERSoT_
.Ltmp325:
@ %bb.195:
.Ltmp326:
	mov	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp327:
@ %bb.196:
	add	r0, sp, #80
	bl	_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	add	r0, sp, #88
	bl	_ZNSsD2Ev
	add	r0, sp, #20
	bl	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev
	ldr	r0, [sp, #92]
	cmp	r0, #0
	beq	.LBB0_198
@ %bb.197:
	add	r0, sp, #92
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB0_198:
	add	r0, sp, #96
	bl	_ZNSsD2Ev
	ldr	r1, .LCPI0_73
	mov	r0, r4
.LPC0_73:
	ldr	r1, [pc, r1]
	bl	_ZNSt13basic_fstreamIcSt11char_traitsIcEED2Ev
	add	r0, r4, #148
	bl	_ZNSt8ios_baseD2Ev
	add	r0, sp, #384
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	add	r0, sp, #660
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev
	add	r0, sp, #844
	bl	_ZNSsD2Ev
	add	r0, sp, #848
	bl	_ZNSsD2Ev
	add	r0, sp, #864
	bl	_ZNSsD2Ev
	add	r0, sp, #868
	bl	_ZNSsD2Ev
	add	r0, sp, #872
	bl	_ZNSsD2Ev
	mov	r0, #0
	add	sp, sp, #876
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB0_199:
.Ltmp328:
	add	r0, sp, #80
	bl	_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	b	.LBB0_202
.LBB0_200:
.Ltmp323:
	b	.LBB0_202
.LBB0_201:
.Ltmp320:
.LBB0_202:
	add	r0, sp, #88
	bl	_ZNSsD2Ev
	b	.LBB0_204
.LBB0_203:
.Ltmp317:
.LBB0_204:
	add	r0, sp, #20
	bl	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev
	b	.LBB0_210
.LBB0_205:
.Ltmp314:
	b	.LBB0_210
.LBB0_206:
.Ltmp311:
	add	r0, sp, #20
	bl	_ZNSt14__basic_futureIvED2Ev
	b	.LBB0_210
.LBB0_207:
.Ltmp308:
	b	.LBB0_210
.LBB0_208:
.Ltmp305:
	b	.LBB0_210
.LBB0_209:
.Ltmp299:
.Ltmp300:
	bl	__cxa_end_catch
.Ltmp301:
.LBB0_210:
	ldr	r0, [sp, #92]
	cmp	r0, #0
	beq	.LBB0_231
@ %bb.211:
	add	r0, sp, #92
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	b	.LBB0_231
.LBB0_212:
.Ltmp291:
	b	.LBB0_231
.LBB0_213:
.Ltmp288:
	add	r0, sp, #60
	bl	_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev
	b	.LBB0_216
.LBB0_214:
.Ltmp283:
	b	.LBB0_216
.LBB0_215:
.Ltmp280:
.LBB0_216:
	add	r0, sp, #72
	bl	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
	b	.LBB0_218
.LBB0_217:
.Ltmp277:
.LBB0_218:
	add	r0, sp, #68
	bl	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
	b	.LBB0_221
.LBB0_219:
.Ltmp274:
	b	.LBB0_221
.LBB0_220:
.Ltmp271:
.LBB0_221:
	add	r0, sp, #80
	bl	_ZNSsD2Ev
	b	.LBB0_225
.LBB0_222:
.Ltmp266:
	b	.LBB0_225
.LBB0_223:
.Ltmp261:
	b	.LBB0_225
.LBB0_224:
.Ltmp258:
.LBB0_225:
	add	r0, sp, #88
	bl	_ZNSsD2Ev
	b	.LBB0_228
.LBB0_226:
.Ltmp253:
	b	.LBB0_228
.LBB0_227:
.Ltmp250:
.LBB0_228:
	add	r0, sp, #92
	bl	_ZNSsD2Ev
	b	.LBB0_231
.LBB0_229:
.Ltmp247:
	b	.LBB0_231
.LBB0_230:
.Ltmp244:
.LBB0_231:
	add	r0, sp, #96
	bl	_ZNSsD2Ev
	ldr	r1, .LCPI0_74
	mov	r0, r4
.LPC0_74:
	ldr	r1, [pc, r1]
	bl	_ZNSt13basic_fstreamIcSt11char_traitsIcEED2Ev
	add	r0, r4, #148
	bl	_ZNSt8ios_baseD2Ev
	b	.LBB0_235
.LBB0_232:
.Ltmp237:
	add	r0, sp, #20
	bl	_ZNSsD2Ev
	b	.LBB0_235
.LBB0_233:
.Ltmp234:
	b	.LBB0_235
.LBB0_234:
.Ltmp231:
.LBB0_235:
	add	r0, sp, #384
	bl	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
	b	.LBB0_245
.LBB0_236:
.Ltmp224:
	add	r0, sp, #100
	bl	_ZNSsD2Ev
	b	.LBB0_245
.LBB0_237:
.Ltmp221:
	b	.LBB0_245
.LBB0_238:
.Ltmp218:
	b	.LBB0_245
.LBB0_239:
.Ltmp337:
	add	r0, sp, #100
	bl	_ZNSsD2Ev
	b	.LBB0_241
.LBB0_240:
.Ltmp334:
.LBB0_241:
	add	r0, sp, #384
	bl	_ZNSsD2Ev
	b	.LBB0_245
.LBB0_242:
.Ltmp331:
	b	.LBB0_245
	.p2align	2
@ %bb.243:
.LCPI0_78:
.Ltmp491:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC0_0+8)-.Ltmp491)
	.p2align	2
.LBB0_244:
.Ltmp213:
.LBB0_245:
	add	r0, sp, #660
	bl	_ZNSt19basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev
	b	.LBB0_248
.LBB0_246:
.Ltmp210:
	add	r0, sp, #100
	bl	_ZNSsD2Ev
	b	.LBB0_248
.LBB0_247:
.Ltmp207:
.LBB0_248:
	add	r0, sp, #844
	bl	_ZNSsD2Ev
	add	r0, sp, #848
	b	.LBB0_263
.LBB0_249:
.Ltmp204:
	b	.LBB0_291
.LBB0_250:
.Ltmp199:
.Ltmp200:
	bl	__cxa_end_catch
.Ltmp201:
	b	.LBB0_291
.LBB0_251:
.Ltmp188:
	b	.LBB0_291
.LBB0_252:
.Ltmp183:
.Ltmp184:
	bl	__cxa_end_catch
.Ltmp185:
	b	.LBB0_291
.LBB0_253:
.Ltmp172:
	b	.LBB0_291
	.p2align	2
@ %bb.254:
.LCPI0_79:
	.long	.L.str-(.LPC0_2+8)
	.p2align	2
.LBB0_255:
.Ltmp167:
	add	r0, sp, #100
	bl	_ZNSsD2Ev
	b	.LBB0_258
	.p2align	2
@ %bb.256:
.LCPI0_80:
	.long	.L.str.1-(.LPC0_3+8)
	.p2align	2
.LBB0_257:
.Ltmp162:
.LBB0_258:
.Ltmp168:
	bl	__cxa_end_catch
.Ltmp169:
	b	.LBB0_291
.LBB0_259:
.Ltmp148:
	add	r0, sp, #384
	bl	_ZNSsD2Ev
	b	.LBB0_262
.LBB0_260:
.Ltmp143:
	b	.LBB0_262
.LBB0_261:
.Ltmp140:
.LBB0_262:
	add	r0, sp, #100
.LBB0_263:
	bl	_ZNSsD2Ev
	b	.LBB0_291
.LBB0_264:
.Ltmp135:
	b	.LBB0_291
	.p2align	2
@ %bb.265:
.LCPI0_81:
	.long	.L.str.2-(.LPC0_4+8)
	.p2align	2
.LBB0_266:
.Ltmp132:
	b	.LBB0_291
.LBB0_267:
.Ltmp127:
	b	.LBB0_291
.LBB0_268:
.Ltmp122:
	add	r0, sp, #100
	bl	_ZNSsD2Ev
	b	.LBB0_271
.LBB0_269:
.Ltmp117:
	b	.LBB0_271
.LBB0_270:
.Ltmp114:
.LBB0_271:
.Ltmp123:
	bl	__cxa_end_catch
.Ltmp124:
	b	.LBB0_291
	.p2align	2
@ %bb.272:
.LCPI0_82:
.Ltmp492:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_5+8)-.Ltmp492)
	.p2align	2
.LBB0_273:
.Ltmp100:
	b	.LBB0_291
.LBB0_274:
.Ltmp95:
.Ltmp96:
	bl	__cxa_end_catch
.Ltmp97:
	b	.LBB0_291
.LBB0_275:
.Ltmp79:
.Ltmp80:
	bl	__cxa_end_catch
.Ltmp81:
	b	.LBB0_291
.LBB0_276:
.Ltmp48:
	mov	r6, r1
	ldr	r1, .LCPI0_16
	mov	r5, r0
	mov	r0, r4
.LPC0_16:
	ldr	r1, [pc, r1]
	bl	_ZNSt14basic_ifstreamIcSt11char_traitsIcEED2Ev
	add	r0, r4, #144
	bl	_ZNSt8ios_baseD2Ev
	b	.LBB0_280
	.p2align	2
@ %bb.277:
.LCPI0_83:
	.long	.L.str.34-(.LPC0_7+8)
	.p2align	2
@ %bb.278:
.LCPI0_84:
	.long	.L.str.43-(.LPC0_8+8)
	.p2align	2
.LBB0_279:
.Ltmp43:
	mov	r6, r1
	mov	r5, r0
.LBB0_280:
	cmp	r6, #1
	bne	.LBB0_291
@ %bb.281:
	mov	r0, r5
	bl	__cxa_begin_catch
	mov	r4, r0
.Ltmp49:
	ldr	r0, .LCPI0_17
	mov	r2, #8
.LPC0_17:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI0_18
.LPC0_18:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp50:
@ %bb.282:
	ldr	r0, [r4]
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	mov	r1, r0
.Ltmp51:
	ldr	r0, .LCPI0_19
.LPC0_19:
	ldr	r0, [pc, r0]
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp52:
@ %bb.283:
.Ltmp53:
	mov	r1, #10
	bl	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp54:
@ %bb.284:
.Ltmp58:
	bl	__cxa_end_catch
.Ltmp59:
	b	.LBB0_41
.LBB0_285:
.Ltmp60:
	b	.LBB0_291
.LBB0_286:
.Ltmp55:
.Ltmp56:
	bl	__cxa_end_catch
.Ltmp57:
	b	.LBB0_291
.LBB0_287:
.Ltmp302:
	bl	__clang_call_terminate
.LBB0_288:
.Ltmp5:
	b	.LBB0_301
	.p2align	2
@ %bb.289:
.LCPI0_85:
.Ltmp493:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_9+8)-.Ltmp493)
	.p2align	2
.LBB0_290:
.Ltmp340:
.LBB0_291:
	ldr	r1, [sp, #864]
	sub	r0, r1, #12
	cmp	r0, r7
	beq	.LBB0_300
@ %bb.292:
	ldr	r2, .LCPI0_75
	sub	r1, r1, #4
.LPC0_75:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	bne	.LBB0_296
@ %bb.293:
	dmb	ish
.LBB0_294:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r6, r3, [r1]
	cmp	r6, #0
	bne	.LBB0_294
@ %bb.295:
	dmb	ish
	b	.LBB0_297
.LBB0_296:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
.LBB0_297:
	cmp	r2, #0
	bgt	.LBB0_300
@ %bb.298:
	bl	_ZdlPv
	b	.LBB0_300
.LBB0_299:
.Ltmp8:
.LBB0_300:
	ldr	r1, [sp, #868]
	sub	r0, r1, #12
	cmp	r0, r7
	bne	.LBB0_309
.LBB0_301:
	ldr	r1, [sp, #872]
	sub	r0, r1, #12
	cmp	r0, r7
	bne	.LBB0_304
.LBB0_302:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.303:
.LCPI0_86:
.Ltmp494:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_10+8)-.Ltmp494)
	.p2align	2
.LBB0_304:
	ldr	r2, .LCPI0_77
	sub	r1, r1, #4
.LPC0_77:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	bne	.LBB0_314
@ %bb.305:
	dmb	ish
.LBB0_306:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB0_306
@ %bb.307:
	dmb	ish
	b	.LBB0_315
	.p2align	2
@ %bb.308:
.LCPI0_87:
	.long	.L.str.3-(.LPC0_11+8)
	.p2align	2
.LBB0_309:
	ldr	r2, .LCPI0_76
	sub	r1, r1, #4
.LPC0_76:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	bne	.LBB0_318
@ %bb.310:
	dmb	ish
.LBB0_311:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r6, r3, [r1]
	cmp	r6, #0
	bne	.LBB0_311
@ %bb.312:
	dmb	ish
	b	.LBB0_319
	.p2align	2
@ %bb.313:
.LCPI0_88:
	.long	.L.str.4-(.LPC0_12+8)
	.p2align	2
.LBB0_314:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
.LBB0_315:
	cmp	r2, #0
	bgt	.LBB0_302
@ %bb.316:
	bl	_ZdlPv
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.317:
.LCPI0_89:
	.long	.L.str.5-(.LPC0_13+8)
	.p2align	2
.LBB0_318:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
.LBB0_319:
	cmp	r2, #0
	bgt	.LBB0_301
@ %bb.320:
	bl	_ZdlPv
	b	.LBB0_301
.LBB0_321:
.Ltmp2:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.322:
.LCPI0_1:
.Ltmp495:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_1+8)-.Ltmp495)
.LCPI0_6:
.Ltmp496:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_6+8)-.Ltmp496)
.LCPI0_14:
	.long	.L.str.6-(.LPC0_14+8)
.LCPI0_15:
.Ltmp497:
	.long	_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE(GOT_PREL)-((.LPC0_15+8)-.Ltmp497)
.LCPI0_16:
.Ltmp498:
	.long	_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE(GOT_PREL)-((.LPC0_16+8)-.Ltmp498)
.LCPI0_17:
.Ltmp499:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_17+8)-.Ltmp499)
.LCPI0_18:
	.long	.L.str.7-(.LPC0_18+8)
.LCPI0_19:
.Ltmp500:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_19+8)-.Ltmp500)
.LCPI0_20:
	.long	.L.str.8-(.LPC0_20+8)
.LCPI0_21:
.Ltmp501:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_21+8)-.Ltmp501)
.LCPI0_22:
	.long	.L.str.9-(.LPC0_22+8)
.LCPI0_23:
.Ltmp502:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_23+8)-.Ltmp502)
.LCPI0_24:
	.long	.L.str.10-(.LPC0_24+8)
.LCPI0_25:
.Ltmp503:
	.long	_ZTINSt8ios_base7failureE(GOT_PREL)-((.LPC0_25+8)-.Ltmp503)
.LCPI0_26:
.Ltmp504:
	.long	_ZNSt8ios_base7failureD1Ev(GOT_PREL)-((.LPC0_26+8)-.Ltmp504)
.LCPI0_27:
.Ltmp505:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_27+8)-.Ltmp505)
.LCPI0_28:
	.long	.L.str.11-(.LPC0_28+8)
.LCPI0_29:
.Ltmp506:
	.long	_ZTISt12system_error(GOT_PREL)-((.LPC0_29+8)-.Ltmp506)
.LCPI0_30:
.Ltmp507:
	.long	_ZNSt12system_errorD1Ev(GOT_PREL)-((.LPC0_30+8)-.Ltmp507)
.LCPI0_31:
.Ltmp508:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_31+8)-.Ltmp508)
.LCPI0_32:
	.long	_ZGVZ4mainE3cat-(.LPC0_32+8)
.LCPI0_33:
	.long	_ZGVZ4mainE3cat-(.LPC0_33+8)
.LCPI0_34:
.Ltmp509:
	.long	_ZNSt3_V214error_categoryD2Ev(GOT_PREL)-((.LPC0_34+8)-.Ltmp509)
.LCPI0_35:
	.long	_ZZ4mainE3cat-(.LPC0_35+8)
.LCPI0_36:
	.long	__dso_handle-(.LPC0_36+8)
.LCPI0_37:
	.long	_ZGVZ4mainE3cat-(.LPC0_37+8)
.LCPI0_38:
	.long	_ZZ4mainE3cat-(.LPC0_38+8)
.LCPI0_39:
.Ltmp510:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_39+8)-.Ltmp510)
.LCPI0_40:
	.long	.L.str.12-(.LPC0_40+8)
.LCPI0_41:
	.long	.L.str.13-(.LPC0_41+8)
.LCPI0_42:
.Ltmp511:
	.long	_ZTISt16invalid_argument(GOT_PREL)-((.LPC0_42+8)-.Ltmp511)
.LCPI0_43:
.Ltmp512:
	.long	_ZNSt16invalid_argumentD1Ev(GOT_PREL)-((.LPC0_43+8)-.Ltmp512)
.LCPI0_44:
.Ltmp513:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_44+8)-.Ltmp513)
.LCPI0_45:
	.long	.L.str.14-(.LPC0_45+8)
.LCPI0_46:
.Ltmp514:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_46+8)-.Ltmp514)
.LCPI0_47:
	.long	.L.str.15-(.LPC0_47+8)
.LCPI0_48:
.Ltmp515:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_48+8)-.Ltmp515)
.LCPI0_49:
	.long	.L.str.16-(.LPC0_49+8)
.LCPI0_50:
	.long	.L.str.17-(.LPC0_50+8)
.LCPI0_51:
	.long	.L.str.18-(.LPC0_51+8)
.LCPI0_52:
.Ltmp516:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_52+8)-.Ltmp516)
.LCPI0_53:
	.long	.L.str.19-(.LPC0_53+8)
.LCPI0_54:
	.long	.L.str.20-(.LPC0_54+8)
.LCPI0_55:
	.long	.L.str.19-(.LPC0_55+8)
.LCPI0_56:
.Ltmp517:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_56+8)-.Ltmp517)
.LCPI0_57:
	.long	.L.str.19-(.LPC0_57+8)
.LCPI0_58:
.Ltmp518:
	.long	vsnprintf(GOT_PREL)-((.LPC0_58+8)-.Ltmp518)
.LCPI0_59:
	.long	.L.str.37-(.LPC0_59+8)
.LCPI0_60:
.Ltmp519:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_60+8)-.Ltmp519)
.LCPI0_61:
	.long	.L.str.21-(.LPC0_61+8)
.LCPI0_62:
	.long	.L.str.22-(.LPC0_62+8)
.LCPI0_63:
	.long	.L.str.23-(.LPC0_63+8)
.LCPI0_64:
	.long	.L.str.24-(.LPC0_64+8)
.LCPI0_65:
	.long	.L.str.25-(.LPC0_65+8)
.LCPI0_66:
	.long	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE-(.LPC0_66+8)
.LCPI0_67:
	.long	_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE-(.LPC0_67+8)
.LCPI0_68:
	.long	.L.str.27-(.LPC0_68+8)
.LCPI0_69:
.Ltmp520:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_69+8)-.Ltmp520)
.LCPI0_70:
	.long	.L.str.28-(.LPC0_70+8)
.LCPI0_71:
.Ltmp521:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_71+8)-.Ltmp521)
.LCPI0_72:
	.long	.L.str.29-(.LPC0_72+8)
.LCPI0_73:
.Ltmp522:
	.long	_ZTTSt13basic_fstreamIcSt11char_traitsIcEE(GOT_PREL)-((.LPC0_73+8)-.Ltmp522)
.LCPI0_74:
.Ltmp523:
	.long	_ZTTSt13basic_fstreamIcSt11char_traitsIcEE(GOT_PREL)-((.LPC0_74+8)-.Ltmp523)
.LCPI0_75:
.Ltmp524:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_75+8)-.Ltmp524)
.LCPI0_76:
.Ltmp525:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_76+8)-.Ltmp525)
.LCPI0_77:
.Ltmp526:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC0_77+8)-.Ltmp526)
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
	.uleb128 .Ltmp0-.Lfunc_begin0           @ >> Call Site 1 <<
	.uleb128 .Ltmp1-.Ltmp0                  @   Call between .Ltmp0 and .Ltmp1
	.uleb128 .Ltmp2-.Lfunc_begin0           @     jumps to .Ltmp2
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp3-.Lfunc_begin0           @ >> Call Site 2 <<
	.uleb128 .Ltmp4-.Ltmp3                  @   Call between .Ltmp3 and .Ltmp4
	.uleb128 .Ltmp5-.Lfunc_begin0           @     jumps to .Ltmp5
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp6-.Lfunc_begin0           @ >> Call Site 3 <<
	.uleb128 .Ltmp7-.Ltmp6                  @   Call between .Ltmp6 and .Ltmp7
	.uleb128 .Ltmp8-.Lfunc_begin0           @     jumps to .Ltmp8
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin0           @ >> Call Site 4 <<
	.uleb128 .Ltmp40-.Ltmp9                 @   Call between .Ltmp9 and .Ltmp40
	.uleb128 .Ltmp340-.Lfunc_begin0         @     jumps to .Ltmp340
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp41-.Lfunc_begin0          @ >> Call Site 5 <<
	.uleb128 .Ltmp42-.Ltmp41                @   Call between .Ltmp41 and .Ltmp42
	.uleb128 .Ltmp43-.Lfunc_begin0          @     jumps to .Ltmp43
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp44-.Lfunc_begin0          @ >> Call Site 6 <<
	.uleb128 .Ltmp47-.Ltmp44                @   Call between .Ltmp44 and .Ltmp47
	.uleb128 .Ltmp48-.Lfunc_begin0          @     jumps to .Ltmp48
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp61-.Lfunc_begin0          @ >> Call Site 7 <<
	.uleb128 .Ltmp62-.Ltmp61                @   Call between .Ltmp61 and .Ltmp62
	.uleb128 .Ltmp63-.Lfunc_begin0          @     jumps to .Ltmp63
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp64-.Lfunc_begin0          @ >> Call Site 8 <<
	.uleb128 .Ltmp65-.Ltmp64                @   Call between .Ltmp64 and .Ltmp65
	.uleb128 .Ltmp66-.Lfunc_begin0          @     jumps to .Ltmp66
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp67-.Lfunc_begin0          @ >> Call Site 9 <<
	.uleb128 .Ltmp68-.Ltmp67                @   Call between .Ltmp67 and .Ltmp68
	.uleb128 .Ltmp69-.Lfunc_begin0          @     jumps to .Ltmp69
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp70-.Lfunc_begin0          @ >> Call Site 10 <<
	.uleb128 .Ltmp71-.Ltmp70                @   Call between .Ltmp70 and .Ltmp71
	.uleb128 .Ltmp72-.Lfunc_begin0          @     jumps to .Ltmp72
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp71-.Lfunc_begin0          @ >> Call Site 11 <<
	.uleb128 .Ltmp73-.Ltmp71                @   Call between .Ltmp71 and .Ltmp73
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp73-.Lfunc_begin0          @ >> Call Site 12 <<
	.uleb128 .Ltmp74-.Ltmp73                @   Call between .Ltmp73 and .Ltmp74
	.uleb128 .Ltmp79-.Lfunc_begin0          @     jumps to .Ltmp79
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp74-.Lfunc_begin0          @ >> Call Site 13 <<
	.uleb128 .Ltmp75-.Ltmp74                @   Call between .Ltmp74 and .Ltmp75
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp75-.Lfunc_begin0          @ >> Call Site 14 <<
	.uleb128 .Ltmp78-.Ltmp75                @   Call between .Ltmp75 and .Ltmp78
	.uleb128 .Ltmp79-.Lfunc_begin0          @     jumps to .Ltmp79
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp82-.Lfunc_begin0          @ >> Call Site 15 <<
	.uleb128 .Ltmp83-.Ltmp82                @   Call between .Ltmp82 and .Ltmp83
	.uleb128 .Ltmp84-.Lfunc_begin0          @     jumps to .Ltmp84
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp83-.Lfunc_begin0          @ >> Call Site 16 <<
	.uleb128 .Ltmp85-.Ltmp83                @   Call between .Ltmp83 and .Ltmp85
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp85-.Lfunc_begin0          @ >> Call Site 17 <<
	.uleb128 .Ltmp86-.Ltmp85                @   Call between .Ltmp85 and .Ltmp86
	.uleb128 .Ltmp87-.Lfunc_begin0          @     jumps to .Ltmp87
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp88-.Lfunc_begin0          @ >> Call Site 18 <<
	.uleb128 .Ltmp89-.Ltmp88                @   Call between .Ltmp88 and .Ltmp89
	.uleb128 .Ltmp90-.Lfunc_begin0          @     jumps to .Ltmp90
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp89-.Lfunc_begin0          @ >> Call Site 19 <<
	.uleb128 .Ltmp91-.Ltmp89                @   Call between .Ltmp89 and .Ltmp91
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp91-.Lfunc_begin0          @ >> Call Site 20 <<
	.uleb128 .Ltmp94-.Ltmp91                @   Call between .Ltmp91 and .Ltmp94
	.uleb128 .Ltmp95-.Lfunc_begin0          @     jumps to .Ltmp95
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp98-.Lfunc_begin0          @ >> Call Site 21 <<
	.uleb128 .Ltmp99-.Ltmp98                @   Call between .Ltmp98 and .Ltmp99
	.uleb128 .Ltmp100-.Lfunc_begin0         @     jumps to .Ltmp100
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp99-.Lfunc_begin0          @ >> Call Site 22 <<
	.uleb128 .Ltmp101-.Ltmp99               @   Call between .Ltmp99 and .Ltmp101
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp101-.Lfunc_begin0         @ >> Call Site 23 <<
	.uleb128 .Ltmp102-.Ltmp101              @   Call between .Ltmp101 and .Ltmp102
	.uleb128 .Ltmp103-.Lfunc_begin0         @     jumps to .Ltmp103
	.byte	7                               @   On action: 4
	.uleb128 .Ltmp104-.Lfunc_begin0         @ >> Call Site 24 <<
	.uleb128 .Ltmp105-.Ltmp104              @   Call between .Ltmp104 and .Ltmp105
	.uleb128 .Ltmp106-.Lfunc_begin0         @     jumps to .Ltmp106
	.byte	7                               @   On action: 4
	.uleb128 .Ltmp107-.Lfunc_begin0         @ >> Call Site 25 <<
	.uleb128 .Ltmp108-.Ltmp107              @   Call between .Ltmp107 and .Ltmp108
	.uleb128 .Ltmp109-.Lfunc_begin0         @     jumps to .Ltmp109
	.byte	7                               @   On action: 4
	.uleb128 .Ltmp108-.Lfunc_begin0         @ >> Call Site 26 <<
	.uleb128 .Ltmp110-.Ltmp108              @   Call between .Ltmp108 and .Ltmp110
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp110-.Lfunc_begin0         @ >> Call Site 27 <<
	.uleb128 .Ltmp113-.Ltmp110              @   Call between .Ltmp110 and .Ltmp113
	.uleb128 .Ltmp114-.Lfunc_begin0         @     jumps to .Ltmp114
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp115-.Lfunc_begin0         @ >> Call Site 28 <<
	.uleb128 .Ltmp116-.Ltmp115              @   Call between .Ltmp115 and .Ltmp116
	.uleb128 .Ltmp117-.Lfunc_begin0         @     jumps to .Ltmp117
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp118-.Lfunc_begin0         @ >> Call Site 29 <<
	.uleb128 .Ltmp121-.Ltmp118              @   Call between .Ltmp118 and .Ltmp121
	.uleb128 .Ltmp122-.Lfunc_begin0         @     jumps to .Ltmp122
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp125-.Lfunc_begin0         @ >> Call Site 30 <<
	.uleb128 .Ltmp126-.Ltmp125              @   Call between .Ltmp125 and .Ltmp126
	.uleb128 .Ltmp127-.Lfunc_begin0         @     jumps to .Ltmp127
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp128-.Lfunc_begin0         @ >> Call Site 31 <<
	.uleb128 .Ltmp131-.Ltmp128              @   Call between .Ltmp128 and .Ltmp131
	.uleb128 .Ltmp132-.Lfunc_begin0         @     jumps to .Ltmp132
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp133-.Lfunc_begin0         @ >> Call Site 32 <<
	.uleb128 .Ltmp134-.Ltmp133              @   Call between .Ltmp133 and .Ltmp134
	.uleb128 .Ltmp135-.Lfunc_begin0         @     jumps to .Ltmp135
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp136-.Lfunc_begin0         @ >> Call Site 33 <<
	.uleb128 .Ltmp139-.Ltmp136              @   Call between .Ltmp136 and .Ltmp139
	.uleb128 .Ltmp140-.Lfunc_begin0         @     jumps to .Ltmp140
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp141-.Lfunc_begin0         @ >> Call Site 34 <<
	.uleb128 .Ltmp142-.Ltmp141              @   Call between .Ltmp141 and .Ltmp142
	.uleb128 .Ltmp143-.Lfunc_begin0         @     jumps to .Ltmp143
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp144-.Lfunc_begin0         @ >> Call Site 35 <<
	.uleb128 .Ltmp147-.Ltmp144              @   Call between .Ltmp144 and .Ltmp147
	.uleb128 .Ltmp148-.Lfunc_begin0         @     jumps to .Ltmp148
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp147-.Lfunc_begin0         @ >> Call Site 36 <<
	.uleb128 .Ltmp149-.Ltmp147              @   Call between .Ltmp147 and .Ltmp149
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp149-.Lfunc_begin0         @ >> Call Site 37 <<
	.uleb128 .Ltmp150-.Ltmp149              @   Call between .Ltmp149 and .Ltmp150
	.uleb128 .Ltmp151-.Lfunc_begin0         @     jumps to .Ltmp151
	.byte	9                               @   On action: 5
	.uleb128 .Ltmp152-.Lfunc_begin0         @ >> Call Site 38 <<
	.uleb128 .Ltmp153-.Ltmp152              @   Call between .Ltmp152 and .Ltmp153
	.uleb128 .Ltmp154-.Lfunc_begin0         @     jumps to .Ltmp154
	.byte	9                               @   On action: 5
	.uleb128 .Ltmp155-.Lfunc_begin0         @ >> Call Site 39 <<
	.uleb128 .Ltmp158-.Ltmp155              @   Call between .Ltmp155 and .Ltmp158
	.uleb128 .Ltmp159-.Lfunc_begin0         @     jumps to .Ltmp159
	.byte	9                               @   On action: 5
	.uleb128 .Ltmp158-.Lfunc_begin0         @ >> Call Site 40 <<
	.uleb128 .Ltmp160-.Ltmp158              @   Call between .Ltmp158 and .Ltmp160
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp160-.Lfunc_begin0         @ >> Call Site 41 <<
	.uleb128 .Ltmp161-.Ltmp160              @   Call between .Ltmp160 and .Ltmp161
	.uleb128 .Ltmp162-.Lfunc_begin0         @     jumps to .Ltmp162
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp163-.Lfunc_begin0         @ >> Call Site 42 <<
	.uleb128 .Ltmp166-.Ltmp163              @   Call between .Ltmp163 and .Ltmp166
	.uleb128 .Ltmp167-.Lfunc_begin0         @     jumps to .Ltmp167
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp170-.Lfunc_begin0         @ >> Call Site 43 <<
	.uleb128 .Ltmp171-.Ltmp170              @   Call between .Ltmp170 and .Ltmp171
	.uleb128 .Ltmp172-.Lfunc_begin0         @     jumps to .Ltmp172
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp173-.Lfunc_begin0         @ >> Call Site 44 <<
	.uleb128 .Ltmp174-.Ltmp173              @   Call between .Ltmp173 and .Ltmp174
	.uleb128 .Ltmp175-.Lfunc_begin0         @     jumps to .Ltmp175
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp176-.Lfunc_begin0         @ >> Call Site 45 <<
	.uleb128 .Ltmp177-.Ltmp176              @   Call between .Ltmp176 and .Ltmp177
	.uleb128 .Ltmp178-.Lfunc_begin0         @     jumps to .Ltmp178
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp177-.Lfunc_begin0         @ >> Call Site 46 <<
	.uleb128 .Ltmp179-.Ltmp177              @   Call between .Ltmp177 and .Ltmp179
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp179-.Lfunc_begin0         @ >> Call Site 47 <<
	.uleb128 .Ltmp182-.Ltmp179              @   Call between .Ltmp179 and .Ltmp182
	.uleb128 .Ltmp183-.Lfunc_begin0         @     jumps to .Ltmp183
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp186-.Lfunc_begin0         @ >> Call Site 48 <<
	.uleb128 .Ltmp187-.Ltmp186              @   Call between .Ltmp186 and .Ltmp187
	.uleb128 .Ltmp188-.Lfunc_begin0         @     jumps to .Ltmp188
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp189-.Lfunc_begin0         @ >> Call Site 49 <<
	.uleb128 .Ltmp190-.Ltmp189              @   Call between .Ltmp189 and .Ltmp190
	.uleb128 .Ltmp191-.Lfunc_begin0         @     jumps to .Ltmp191
	.byte	11                              @   On action: 6
	.uleb128 .Ltmp192-.Lfunc_begin0         @ >> Call Site 50 <<
	.uleb128 .Ltmp193-.Ltmp192              @   Call between .Ltmp192 and .Ltmp193
	.uleb128 .Ltmp194-.Lfunc_begin0         @     jumps to .Ltmp194
	.byte	11                              @   On action: 6
	.uleb128 .Ltmp193-.Lfunc_begin0         @ >> Call Site 51 <<
	.uleb128 .Ltmp195-.Ltmp193              @   Call between .Ltmp193 and .Ltmp195
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp195-.Lfunc_begin0         @ >> Call Site 52 <<
	.uleb128 .Ltmp198-.Ltmp195              @   Call between .Ltmp195 and .Ltmp198
	.uleb128 .Ltmp199-.Lfunc_begin0         @     jumps to .Ltmp199
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp202-.Lfunc_begin0         @ >> Call Site 53 <<
	.uleb128 .Ltmp203-.Ltmp202              @   Call between .Ltmp202 and .Ltmp203
	.uleb128 .Ltmp204-.Lfunc_begin0         @     jumps to .Ltmp204
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp205-.Lfunc_begin0         @ >> Call Site 54 <<
	.uleb128 .Ltmp206-.Ltmp205              @   Call between .Ltmp205 and .Ltmp206
	.uleb128 .Ltmp207-.Lfunc_begin0         @     jumps to .Ltmp207
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp208-.Lfunc_begin0         @ >> Call Site 55 <<
	.uleb128 .Ltmp209-.Ltmp208              @   Call between .Ltmp208 and .Ltmp209
	.uleb128 .Ltmp210-.Lfunc_begin0         @     jumps to .Ltmp210
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp211-.Lfunc_begin0         @ >> Call Site 56 <<
	.uleb128 .Ltmp212-.Ltmp211              @   Call between .Ltmp211 and .Ltmp212
	.uleb128 .Ltmp213-.Lfunc_begin0         @     jumps to .Ltmp213
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp329-.Lfunc_begin0         @ >> Call Site 57 <<
	.uleb128 .Ltmp330-.Ltmp329              @   Call between .Ltmp329 and .Ltmp330
	.uleb128 .Ltmp331-.Lfunc_begin0         @     jumps to .Ltmp331
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp332-.Lfunc_begin0         @ >> Call Site 58 <<
	.uleb128 .Ltmp333-.Ltmp332              @   Call between .Ltmp332 and .Ltmp333
	.uleb128 .Ltmp334-.Lfunc_begin0         @     jumps to .Ltmp334
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp335-.Lfunc_begin0         @ >> Call Site 59 <<
	.uleb128 .Ltmp336-.Ltmp335              @   Call between .Ltmp335 and .Ltmp336
	.uleb128 .Ltmp337-.Lfunc_begin0         @     jumps to .Ltmp337
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp214-.Lfunc_begin0         @ >> Call Site 60 <<
	.uleb128 .Ltmp217-.Ltmp214              @   Call between .Ltmp214 and .Ltmp217
	.uleb128 .Ltmp218-.Lfunc_begin0         @     jumps to .Ltmp218
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp219-.Lfunc_begin0         @ >> Call Site 61 <<
	.uleb128 .Ltmp220-.Ltmp219              @   Call between .Ltmp219 and .Ltmp220
	.uleb128 .Ltmp221-.Lfunc_begin0         @     jumps to .Ltmp221
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp222-.Lfunc_begin0         @ >> Call Site 62 <<
	.uleb128 .Ltmp223-.Ltmp222              @   Call between .Ltmp222 and .Ltmp223
	.uleb128 .Ltmp224-.Lfunc_begin0         @     jumps to .Ltmp224
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp225-.Lfunc_begin0         @ >> Call Site 63 <<
	.uleb128 .Ltmp230-.Ltmp225              @   Call between .Ltmp225 and .Ltmp230
	.uleb128 .Ltmp231-.Lfunc_begin0         @     jumps to .Ltmp231
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp232-.Lfunc_begin0         @ >> Call Site 64 <<
	.uleb128 .Ltmp233-.Ltmp232              @   Call between .Ltmp232 and .Ltmp233
	.uleb128 .Ltmp234-.Lfunc_begin0         @     jumps to .Ltmp234
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp235-.Lfunc_begin0         @ >> Call Site 65 <<
	.uleb128 .Ltmp236-.Ltmp235              @   Call between .Ltmp235 and .Ltmp236
	.uleb128 .Ltmp237-.Lfunc_begin0         @     jumps to .Ltmp237
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp238-.Lfunc_begin0         @ >> Call Site 66 <<
	.uleb128 .Ltmp243-.Ltmp238              @   Call between .Ltmp238 and .Ltmp243
	.uleb128 .Ltmp244-.Lfunc_begin0         @     jumps to .Ltmp244
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp245-.Lfunc_begin0         @ >> Call Site 67 <<
	.uleb128 .Ltmp246-.Ltmp245              @   Call between .Ltmp245 and .Ltmp246
	.uleb128 .Ltmp247-.Lfunc_begin0         @     jumps to .Ltmp247
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp248-.Lfunc_begin0         @ >> Call Site 68 <<
	.uleb128 .Ltmp249-.Ltmp248              @   Call between .Ltmp248 and .Ltmp249
	.uleb128 .Ltmp250-.Lfunc_begin0         @     jumps to .Ltmp250
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp251-.Lfunc_begin0         @ >> Call Site 69 <<
	.uleb128 .Ltmp252-.Ltmp251              @   Call between .Ltmp251 and .Ltmp252
	.uleb128 .Ltmp253-.Lfunc_begin0         @     jumps to .Ltmp253
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp254-.Lfunc_begin0         @ >> Call Site 70 <<
	.uleb128 .Ltmp257-.Ltmp254              @   Call between .Ltmp254 and .Ltmp257
	.uleb128 .Ltmp258-.Lfunc_begin0         @     jumps to .Ltmp258
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp259-.Lfunc_begin0         @ >> Call Site 71 <<
	.uleb128 .Ltmp260-.Ltmp259              @   Call between .Ltmp259 and .Ltmp260
	.uleb128 .Ltmp261-.Lfunc_begin0         @     jumps to .Ltmp261
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp262-.Lfunc_begin0         @ >> Call Site 72 <<
	.uleb128 .Ltmp265-.Ltmp262              @   Call between .Ltmp262 and .Ltmp265
	.uleb128 .Ltmp266-.Lfunc_begin0         @     jumps to .Ltmp266
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp267-.Lfunc_begin0         @ >> Call Site 73 <<
	.uleb128 .Ltmp270-.Ltmp267              @   Call between .Ltmp267 and .Ltmp270
	.uleb128 .Ltmp271-.Lfunc_begin0         @     jumps to .Ltmp271
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp272-.Lfunc_begin0         @ >> Call Site 74 <<
	.uleb128 .Ltmp273-.Ltmp272              @   Call between .Ltmp272 and .Ltmp273
	.uleb128 .Ltmp274-.Lfunc_begin0         @     jumps to .Ltmp274
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp275-.Lfunc_begin0         @ >> Call Site 75 <<
	.uleb128 .Ltmp276-.Ltmp275              @   Call between .Ltmp275 and .Ltmp276
	.uleb128 .Ltmp277-.Lfunc_begin0         @     jumps to .Ltmp277
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp278-.Lfunc_begin0         @ >> Call Site 76 <<
	.uleb128 .Ltmp279-.Ltmp278              @   Call between .Ltmp278 and .Ltmp279
	.uleb128 .Ltmp280-.Lfunc_begin0         @     jumps to .Ltmp280
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp281-.Lfunc_begin0         @ >> Call Site 77 <<
	.uleb128 .Ltmp282-.Ltmp281              @   Call between .Ltmp281 and .Ltmp282
	.uleb128 .Ltmp283-.Lfunc_begin0         @     jumps to .Ltmp283
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp284-.Lfunc_begin0         @ >> Call Site 78 <<
	.uleb128 .Ltmp287-.Ltmp284              @   Call between .Ltmp284 and .Ltmp287
	.uleb128 .Ltmp288-.Lfunc_begin0         @     jumps to .Ltmp288
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp289-.Lfunc_begin0         @ >> Call Site 79 <<
	.uleb128 .Ltmp290-.Ltmp289              @   Call between .Ltmp289 and .Ltmp290
	.uleb128 .Ltmp291-.Lfunc_begin0         @     jumps to .Ltmp291
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp292-.Lfunc_begin0         @ >> Call Site 80 <<
	.uleb128 .Ltmp293-.Ltmp292              @   Call between .Ltmp292 and .Ltmp293
	.uleb128 .Ltmp294-.Lfunc_begin0         @     jumps to .Ltmp294
	.byte	13                              @   On action: 7
	.uleb128 .Ltmp293-.Lfunc_begin0         @ >> Call Site 81 <<
	.uleb128 .Ltmp295-.Ltmp293              @   Call between .Ltmp293 and .Ltmp295
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp295-.Lfunc_begin0         @ >> Call Site 82 <<
	.uleb128 .Ltmp298-.Ltmp295              @   Call between .Ltmp295 and .Ltmp298
	.uleb128 .Ltmp299-.Lfunc_begin0         @     jumps to .Ltmp299
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp303-.Lfunc_begin0         @ >> Call Site 83 <<
	.uleb128 .Ltmp304-.Ltmp303              @   Call between .Ltmp303 and .Ltmp304
	.uleb128 .Ltmp305-.Lfunc_begin0         @     jumps to .Ltmp305
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp306-.Lfunc_begin0         @ >> Call Site 84 <<
	.uleb128 .Ltmp307-.Ltmp306              @   Call between .Ltmp306 and .Ltmp307
	.uleb128 .Ltmp308-.Lfunc_begin0         @     jumps to .Ltmp308
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp309-.Lfunc_begin0         @ >> Call Site 85 <<
	.uleb128 .Ltmp310-.Ltmp309              @   Call between .Ltmp309 and .Ltmp310
	.uleb128 .Ltmp311-.Lfunc_begin0         @     jumps to .Ltmp311
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp312-.Lfunc_begin0         @ >> Call Site 86 <<
	.uleb128 .Ltmp313-.Ltmp312              @   Call between .Ltmp312 and .Ltmp313
	.uleb128 .Ltmp314-.Lfunc_begin0         @     jumps to .Ltmp314
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp315-.Lfunc_begin0         @ >> Call Site 87 <<
	.uleb128 .Ltmp316-.Ltmp315              @   Call between .Ltmp315 and .Ltmp316
	.uleb128 .Ltmp317-.Lfunc_begin0         @     jumps to .Ltmp317
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp318-.Lfunc_begin0         @ >> Call Site 88 <<
	.uleb128 .Ltmp319-.Ltmp318              @   Call between .Ltmp318 and .Ltmp319
	.uleb128 .Ltmp320-.Lfunc_begin0         @     jumps to .Ltmp320
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp321-.Lfunc_begin0         @ >> Call Site 89 <<
	.uleb128 .Ltmp322-.Ltmp321              @   Call between .Ltmp321 and .Ltmp322
	.uleb128 .Ltmp323-.Lfunc_begin0         @     jumps to .Ltmp323
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp324-.Lfunc_begin0         @ >> Call Site 90 <<
	.uleb128 .Ltmp327-.Ltmp324              @   Call between .Ltmp324 and .Ltmp327
	.uleb128 .Ltmp328-.Lfunc_begin0         @     jumps to .Ltmp328
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp300-.Lfunc_begin0         @ >> Call Site 91 <<
	.uleb128 .Ltmp81-.Ltmp300               @   Call between .Ltmp300 and .Ltmp81
	.uleb128 .Ltmp302-.Lfunc_begin0         @     jumps to .Ltmp302
	.byte	15                              @   On action: 8
	.uleb128 .Ltmp81-.Lfunc_begin0          @ >> Call Site 92 <<
	.uleb128 .Ltmp49-.Ltmp81                @   Call between .Ltmp81 and .Ltmp49
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp49-.Lfunc_begin0          @ >> Call Site 93 <<
	.uleb128 .Ltmp50-.Ltmp49                @   Call between .Ltmp49 and .Ltmp50
	.uleb128 .Ltmp55-.Lfunc_begin0          @     jumps to .Ltmp55
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp50-.Lfunc_begin0          @ >> Call Site 94 <<
	.uleb128 .Ltmp51-.Ltmp50                @   Call between .Ltmp50 and .Ltmp51
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp51-.Lfunc_begin0          @ >> Call Site 95 <<
	.uleb128 .Ltmp54-.Ltmp51                @   Call between .Ltmp51 and .Ltmp54
	.uleb128 .Ltmp55-.Lfunc_begin0          @     jumps to .Ltmp55
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp58-.Lfunc_begin0          @ >> Call Site 96 <<
	.uleb128 .Ltmp59-.Ltmp58                @   Call between .Ltmp58 and .Ltmp59
	.uleb128 .Ltmp60-.Lfunc_begin0          @     jumps to .Ltmp60
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp56-.Lfunc_begin0          @ >> Call Site 97 <<
	.uleb128 .Ltmp57-.Ltmp56                @   Call between .Ltmp56 and .Ltmp57
	.uleb128 .Ltmp302-.Lfunc_begin0         @     jumps to .Ltmp302
	.byte	15                              @   On action: 8
	.uleb128 .Ltmp57-.Lfunc_begin0          @ >> Call Site 98 <<
	.uleb128 .Lfunc_end0-.Ltmp57            @   Call between .Ltmp57 and .Lfunc_end0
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
	.byte	123                             @   Continue to action 1
	.byte	3                               @ >> Action Record 4 <<
                                        @   Catch TypeInfo 3
	.byte	121                             @   Continue to action 1
	.byte	4                               @ >> Action Record 5 <<
                                        @   Catch TypeInfo 4
	.byte	119                             @   Continue to action 1
	.byte	5                               @ >> Action Record 6 <<
                                        @   Catch TypeInfo 5
	.byte	117                             @   Continue to action 1
	.byte	6                               @ >> Action Record 7 <<
                                        @   Catch TypeInfo 6
	.byte	115                             @   Continue to action 1
	.byte	7                               @ >> Action Record 8 <<
                                        @   Catch TypeInfo 7
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 7
	.long	_ZTISt13runtime_error(target2)  @ TypeInfo 6
	.long	_ZTISt12out_of_range(target2)   @ TypeInfo 5
	.long	_ZTISt11logic_error(target2)    @ TypeInfo 4
	.long	_ZTISt12system_error(target2)   @ TypeInfo 3
	.long	_ZTISt9exception(target2)       @ TypeInfo 2
	.long	_ZTINSt8ios_base7failureE(target2) @ TypeInfo 1
.Lttbase0:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_jc,"axG",%progbits,_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_jc,comdat
	.weak	_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_jc @ -- Begin function _ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_jc
	.p2align	2
	.type	_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_jc,%function
	.code	32                              @ @_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_jc
_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_jc:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r3
	sub	r2, r2, r1
	ldr	r3, [r0, #-12]
	sub	r3, r2, r3
	sub	r3, r3, #-1073741820
	cmp	r3, r5
	blo	.LBB1_6
@ %bb.1:
	sub	r6, r1, r0
	mov	r0, r4
	mov	r3, r5
	mov	r1, r6
	bl	_ZNSs9_M_mutateEjjj
	cmp	r5, #0
	beq	.LBB1_5
@ %bb.2:
	ldr	r0, [r4]
	cmp	r5, #1
	ldr	r1, [sp, #16]
	add	r0, r0, r6
	bne	.LBB1_4
@ %bb.3:
	strb	r1, [r0]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.LBB1_4:
	mov	r2, r5
	bl	memset
.LBB1_5:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.LBB1_6:
	ldr	r0, .LCPI1_0
.LPC1_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.7:
.LCPI1_0:
	.long	.L.str.44-(.LPC1_0+8)
.Lfunc_end1:
	.size	_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_jc, .Lfunc_end1-_ZNSs7replaceEN9__gnu_cxx17__normal_iteratorIPcSsEES2_jc
	.fnend
                                        @ -- End function
	.section	.text._ZNSs3endEv,"axG",%progbits,_ZNSs3endEv,comdat
	.weak	_ZNSs3endEv                     @ -- Begin function _ZNSs3endEv
	.p2align	2
	.type	_ZNSs3endEv,%function
	.code	32                              @ @_ZNSs3endEv
_ZNSs3endEv:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r1, [r0]
	ldr	r2, [r1, #-4]
	cmp	r2, #0
	bmi	.LBB2_7
@ %bb.1:
	ldr	r3, [r1, #-12]
	cmp	r3, #0
	beq	.LBB2_7
@ %bb.2:
	ldr	r3, .LCPI2_0
.LPC2_0:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	bne	.LBB2_4
@ %bb.3:
	ldr	r2, [r1, #-4]
	dmb	ish
.LBB2_4:
	cmp	r2, #1
	blt	.LBB2_6
@ %bb.5:
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	mov	r4, r0
	bl	_ZNSs9_M_mutateEjjj
	mov	r0, r4
.LBB2_6:
	ldr	r1, [r0]
	mvn	r0, #0
	str	r0, [r1, #-4]
.LBB2_7:
	ldr	r0, [r1, #-12]
	add	r0, r1, r0
	pop	{r4, pc}
	.p2align	2
@ %bb.8:
.LCPI2_0:
.Ltmp527:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC2_0+8)-.Ltmp527)
.Lfunc_end2:
	.size	_ZNSs3endEv, .Lfunc_end2-_ZNSs3endEv
	.fnend
                                        @ -- End function
	.section	.text._ZNSs6resizeEjc,"axG",%progbits,_ZNSs6resizeEjc,comdat
	.weak	_ZNSs6resizeEjc                 @ -- Begin function _ZNSs6resizeEjc
	.p2align	2
	.type	_ZNSs6resizeEjc,%function
	.code	32                              @ @_ZNSs6resizeEjc
_ZNSs6resizeEjc:
	.fnstart
@ %bb.0:
	cmn	r1, #-1073741821
	bhs	.LBB3_5
@ %bb.1:
	ldr	r3, [r0]
	ldr	r3, [r3, #-12]
	cmp	r3, r1
	bhs	.LBB3_3
@ %bb.2:
	sub	r1, r1, r3
	b	_ZNSs6appendEjc
.LBB3_3:
	bxls	lr
.LBB3_4:
	sub	r2, r3, r1
	mov	r3, #0
	b	_ZNSs9_M_mutateEjjj
.LBB3_5:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r0, .LCPI3_0
.LPC3_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.6:
.LCPI3_0:
	.long	.L.str.45-(.LPC3_0+8)
.Lfunc_end3:
	.size	_ZNSs6resizeEjc, .Lfunc_end3-_ZNSs6resizeEjc
	.fnend
                                        @ -- End function
	.section	.text._ZNSs9push_backEc,"axG",%progbits,_ZNSs9push_backEc,comdat
	.weak	_ZNSs9push_backEc               @ -- Begin function _ZNSs9push_backEc
	.p2align	2
	.type	_ZNSs9push_backEc,%function
	.code	32                              @ @_ZNSs9push_backEc
_ZNSs9push_backEc:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r1
	ldr	r2, [r0, #-12]
	ldr	r1, [r0, #-8]
	add	r6, r2, #1
	cmp	r6, r1
	bhi	.LBB4_5
@ %bb.1:
	ldr	r1, .LCPI4_0
.LPC4_0:
	ldr	r1, [pc, r1]
	ldrb	r1, [r1]
	cmp	r1, #0
	beq	.LBB4_3
@ %bb.2:
	ldr	r1, [r0, #-4]
	cmp	r1, #1
	bge	.LBB4_4
	b	.LBB4_12
.LBB4_3:
	ldr	r1, [r0, #-4]
	dmb	ish
	ldr	r0, [r4]
	cmp	r1, #1
	blt	.LBB4_12
.LBB4_4:
	ldr	r1, [r0, #-8]
.LBB4_5:
	cmp	r1, r6
	bhs	.LBB4_7
@ %bb.6:
	mov	r1, r6
	b	.LBB4_10
.LBB4_7:
	ldr	r2, .LCPI4_1
.LPC4_1:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB4_9
@ %bb.8:
	ldr	r2, [r0, #-4]
	cmp	r2, #1
	bge	.LBB4_10
	b	.LBB4_12
.LBB4_9:
	ldr	r2, [r0, #-4]
	dmb	ish
	ldr	r0, [r4]
	cmp	r2, #1
	blt	.LBB4_12
.LBB4_10:
	ldr	r2, [r0, #-12]!
	sub	r2, r1, r2
	add	r1, sp, #7
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEj
	ldr	r2, [r4]
	ldr	r3, .LCPI4_2
	sub	r1, r2, #12
.LPC4_2:
	ldr	r3, [pc, r3]
	cmp	r1, r3
	bne	.LBB4_15
.LBB4_11:
	str	r0, [r4]
.LBB4_12:
	ldr	r1, [r0, #-12]
	strb	r5, [r0, r1]
	ldr	r0, [r4]
	ldr	r2, .LCPI4_4
	sub	r1, r0, #12
.LPC4_4:
	ldr	r2, [pc, r2]
	cmp	r1, r2
	bne	.LBB4_14
@ %bb.13:
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
.LBB4_14:
	mov	r1, #0
	str	r6, [r0, #-12]
	str	r1, [r0, #-4]
	strb	r1, [r0, r6]
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
.LBB4_15:
	ldr	r3, .LCPI4_3
	sub	r12, r2, #4
.LPC4_3:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB4_17
@ %bb.16:
	ldr	r3, [r12]
	sub	r7, r3, #1
	str	r7, [r12]
	b	.LBB4_20
.LBB4_17:
	dmb	ish
.LBB4_18:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r3, [r12]
	sub	r7, r3, #1
	strex	r2, r7, [r12]
	cmp	r2, #0
	bne	.LBB4_18
@ %bb.19:
	dmb	ish
.LBB4_20:
	cmp	r3, #0
	bgt	.LBB4_11
@ %bb.21:
	mov	r7, r0
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r7
	b	.LBB4_11
	.p2align	2
@ %bb.22:
.LCPI4_0:
.Ltmp528:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC4_0+8)-.Ltmp528)
.LCPI4_1:
.Ltmp529:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC4_1+8)-.Ltmp529)
.LCPI4_2:
.Ltmp530:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC4_2+8)-.Ltmp530)
.LCPI4_3:
.Ltmp531:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC4_3+8)-.Ltmp531)
.LCPI4_4:
.Ltmp532:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC4_4+8)-.Ltmp532)
.Lfunc_end4:
	.size	_ZNSs9push_backEc, .Lfunc_end4-_ZNSs9push_backEc
	.fnend
                                        @ -- End function
	.section	.text._ZNKSs5rfindEPKcj,"axG",%progbits,_ZNKSs5rfindEPKcj,comdat
	.weak	_ZNKSs5rfindEPKcj               @ -- Begin function _ZNKSs5rfindEPKcj
	.p2align	2
	.type	_ZNKSs5rfindEPKcj,%function
	.code	32                              @ @_ZNKSs5rfindEPKcj
_ZNKSs5rfindEPKcj:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	mov	r7, r0
	mov	r0, r1
	mov	r4, r2
	mov	r5, r1
	bl	strlen
	ldr	r7, [r7]
	mov	r6, r0
	mvn	r0, #0
	ldr	r1, [r7, #-12]
	cmp	r1, r6
	blo	.LBB5_5
@ %bb.1:
	sub	r0, r1, r6
	cmp	r0, r4
	movlo	r4, r0
	cmp	r6, #0
	beq	.LBB5_6
.LBB5_2:                                @ =>This Inner Loop Header: Depth=1
	add	r0, r7, r4
	mov	r1, r5
	mov	r2, r6
	bl	bcmp
	cmp	r0, #0
	beq	.LBB5_6
@ %bb.3:                                @   in Loop: Header=BB5_2 Depth=1
	sub	r4, r4, #1
	cmn	r4, #1
	bne	.LBB5_2
@ %bb.4:
	mvn	r0, #0
.LBB5_5:
	pop	{r4, r5, r6, r7, r11, pc}
.LBB5_6:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r11, pc}
.Lfunc_end5:
	.size	_ZNKSs5rfindEPKcj, .Lfunc_end5-_ZNKSs5rfindEPKcj
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNKSs13find_first_ofEPKcj,"axG",%progbits,_ZNKSs13find_first_ofEPKcj,comdat
	.weak	_ZNKSs13find_first_ofEPKcj      @ -- Begin function _ZNKSs13find_first_ofEPKcj
	.p2align	2
	.type	_ZNKSs13find_first_ofEPKcj,%function
	.code	32                              @ @_ZNKSs13find_first_ofEPKcj
_ZNKSs13find_first_ofEPKcj:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	mov	r0, r1
	mov	r4, r2
	mov	r8, r1
	bl	strlen
	mov	r6, r0
	mvn	r0, #0
	cmp	r6, #0
	beq	.LBB6_5
@ %bb.1:
	ldr	r7, [r7]
	ldr	r5, [r7, #-12]
	cmp	r5, r4
	movls	r5, r4
	bls	.LBB6_5
.LBB6_2:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r1, [r7, r4]
	mov	r0, r8
	mov	r2, r6
	bl	memchr
	cmp	r0, #0
	bne	.LBB6_6
@ %bb.3:                                @   in Loop: Header=BB6_2 Depth=1
	add	r4, r4, #1
	cmp	r5, r4
	bne	.LBB6_2
@ %bb.4:
	mvn	r0, #0
.LBB6_5:
	pop	{r4, r5, r6, r7, r8, pc}
.LBB6_6:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.Lfunc_end6:
	.size	_ZNKSs13find_first_ofEPKcj, .Lfunc_end6-_ZNKSs13find_first_ofEPKcj
	.fnend
                                        @ -- End function
	.section	.text._ZNKSs16find_last_not_ofEPKcj,"axG",%progbits,_ZNKSs16find_last_not_ofEPKcj,comdat
	.weak	_ZNKSs16find_last_not_ofEPKcj   @ -- Begin function _ZNKSs16find_last_not_ofEPKcj
	.p2align	2
	.type	_ZNKSs16find_last_not_ofEPKcj,%function
	.code	32                              @ @_ZNKSs16find_last_not_ofEPKcj
_ZNKSs16find_last_not_ofEPKcj:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	mov	r7, r0
	mov	r0, r1
	mov	r4, r2
	mov	r5, r1
	bl	strlen
	ldr	r7, [r7]
	mov	r6, r0
	mvn	r0, #0
	ldr	r1, [r7, #-12]
	cmp	r1, #0
	beq	.LBB7_5
@ %bb.1:
	sub	r0, r1, #1
	cmp	r0, r4
	movlo	r4, r0
	cmp	r6, #0
	beq	.LBB7_6
.LBB7_2:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r1, [r7, r4]
	mov	r0, r5
	mov	r2, r6
	bl	memchr
	cmp	r0, #0
	beq	.LBB7_6
@ %bb.3:                                @   in Loop: Header=BB7_2 Depth=1
	sub	r4, r4, #1
	cmn	r4, #1
	bne	.LBB7_2
@ %bb.4:
	mvn	r0, #0
.LBB7_5:
	pop	{r4, r5, r6, r7, r11, pc}
.LBB7_6:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r11, pc}
.Lfunc_end7:
	.size	_ZNKSs16find_last_not_ofEPKcj, .Lfunc_end7-_ZNKSs16find_last_not_ofEPKcj
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_,"axG",%progbits,_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_,comdat
	.weak	_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_ @ -- Begin function _ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_
	.p2align	2
	.type	_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_,%function
	.code	32                              @ @_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_
_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	ldr	r0, [r0]
	ldr	r1, [r1]
	ldr	r5, [r0, #-12]
	ldr	r4, [r1, #-12]
	cmp	r4, r5
	mov	r2, r5
	movlo	r2, r4
	cmp	r2, #0
	beq	.LBB8_2
@ %bb.1:
	bl	memcmp
	cmp	r0, #0
	subeq	r0, r5, r4
	b	.LBB8_3
.LBB8_2:
	sub	r0, r5, r4
.LBB8_3:
	mov	r1, #1
	cmp	r0, #0
	mvnmi	r1, #0
	moveq	r1, r0
	mov	r0, r1
	pop	{r4, r5, r11, pc}
.Lfunc_end8:
	.size	_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_, .Lfunc_end8-_ZStssIcSt11char_traitsIcESaIcEEDTclsr8__detailE21__char_traits_cmp_catIT0_ELi0EEERKSbIT_S3_T1_ES9_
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
.Lfunc_end9:
	.size	__clang_call_terminate, .Lfunc_end9-__clang_call_terminate
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSsC2ISaIcEEEPKcRKS0_,"axG",%progbits,_ZNSsC2ISaIcEEEPKcRKS0_,comdat
	.weak	_ZNSsC2ISaIcEEEPKcRKS0_         @ -- Begin function _ZNSsC2ISaIcEEEPKcRKS0_
	.p2align	2
	.type	_ZNSsC2ISaIcEEEPKcRKS0_,%function
	.code	32                              @ @_ZNSsC2ISaIcEEEPKcRKS0_
_ZNSsC2ISaIcEEEPKcRKS0_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	cmp	r1, #0
	beq	.LBB10_11
@ %bb.1:
	mov	r8, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	ldr	r9, .LCPI10_0
	cmp	r0, #0
.LPC10_0:
	ldr	r9, [pc, r9]
	beq	.LBB10_7
@ %bb.2:
	mov	r5, r0
	cmn	r0, #-1073741821
	bhs	.LBB10_12
@ %bb.3:
	movw	r0, #4068
	cmp	r5, r0
	mov	r10, r5
	blo	.LBB10_5
@ %bb.4:
	add	r0, r5, #29
	bfc	r0, #12, #20
	sub	r0, r5, r0
	add	r10, r0, #4096
	cmn	r10, #-1073741820
	mvnhs	r10, #-1073741821
.LBB10_5:
	add	r0, r10, #13
	bl	_Znwj
	add	r7, r0, #12
	mov	r4, r0
	mov	r11, #0
	cmp	r5, #1
	strd	r10, r11, [r4, #4]
	bne	.LBB10_8
@ %bb.6:
	ldrb	r0, [r6]
	strb	r0, [r7]
	cmp	r4, r9
	beq	.LBB10_9
	b	.LBB10_10
.LBB10_7:
	add	r7, r9, #12
	b	.LBB10_9
.LBB10_8:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
	cmp	r4, r9
	bne	.LBB10_10
.LBB10_9:
	str	r7, [r8]
	mov	r0, r8
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB10_10:
	mov	r0, #0
	str	r5, [r4]
	str	r0, [r4, #8]
	strb	r0, [r7, r5]
	b	.LBB10_9
.LBB10_11:
	ldr	r0, .LCPI10_1
.LPC10_1:
	add	r0, pc, r0
	bl	_ZSt19__throw_logic_errorPKc
.LBB10_12:
	ldr	r0, .LCPI10_2
.LPC10_2:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.13:
.LCPI10_0:
.Ltmp533:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC10_0+8)-.Ltmp533)
.LCPI10_1:
	.long	.L.str.30-(.LPC10_1+8)
.LCPI10_2:
	.long	.L.str.31-(.LPC10_2+8)
.Lfunc_end10:
	.size	_ZNSsC2ISaIcEEEPKcRKS0_, .Lfunc_end10-_ZNSsC2ISaIcEEEPKcRKS0_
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
	ldr	r3, .LCPI11_0
	sub	r1, r2, #12
.LPC11_0:
	ldr	r3, [pc, r3]
	cmp	r1, r3
	bne	.LBB11_2
@ %bb.1:
	pop	{r4, pc}
.LBB11_2:
	ldr	r3, .LCPI11_1
	sub	r12, r2, #4
.LPC11_1:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB11_4
@ %bb.3:
	ldr	r3, [r12]
	sub	r4, r3, #1
	str	r4, [r12]
	b	.LBB11_7
.LBB11_4:
	dmb	ish
.LBB11_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r3, [r12]
	sub	r4, r3, #1
	strex	r2, r4, [r12]
	cmp	r2, #0
	bne	.LBB11_5
@ %bb.6:
	dmb	ish
.LBB11_7:
	cmp	r3, #0
	popgt	{r4, pc}
.LBB11_8:
	mov	r4, r0
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r4
	pop	{r4, pc}
	.p2align	2
@ %bb.9:
.LCPI11_0:
.Ltmp534:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC11_0+8)-.Ltmp534)
.LCPI11_1:
.Ltmp535:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC11_1+8)-.Ltmp535)
.Lfunc_end11:
	.size	_ZNSsD2Ev, .Lfunc_end11-_ZNSsD2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt8ios_base7failureC2EPKcRKSt10error_code,"axG",%progbits,_ZNSt8ios_base7failureC2EPKcRKSt10error_code,comdat
	.weak	_ZNSt8ios_base7failureC2EPKcRKSt10error_code @ -- Begin function _ZNSt8ios_base7failureC2EPKcRKSt10error_code
	.p2align	2
	.type	_ZNSt8ios_base7failureC2EPKcRKSt10error_code,%function
	.code	32                              @ @_ZNSt8ios_base7failureC2EPKcRKSt10error_code
_ZNSt8ios_base7failureC2EPKcRKSt10error_code:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	add	r5, sp, #4
	add	r2, sp, #3
	mov	r4, r0
	mov	r0, r5
	bl	_ZNSsC2ISaIcEEEPKcRKS0_
	mov	r0, r4
	mov	r1, r5
	bl	_ZNSt8ios_base7failureC2ERKSs
	ldr	r1, [sp, #4]
	ldr	r2, .LCPI12_0
	sub	r0, r1, #12
.LPC12_0:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB12_2
.LBB12_1:
	mov	r0, r4
	add	sp, sp, #8
	pop	{r4, r5, r11, pc}
.LBB12_2:
	ldr	r2, .LCPI12_1
	sub	r1, r1, #4
.LPC12_1:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB12_4
@ %bb.3:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB12_7
.LBB12_4:
	dmb	ish
.LBB12_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r5, r3, [r1]
	cmp	r5, #0
	bne	.LBB12_5
@ %bb.6:
	dmb	ish
.LBB12_7:
	cmp	r2, #0
	bgt	.LBB12_1
@ %bb.8:
	bl	_ZdlPv
	b	.LBB12_1
	.p2align	2
@ %bb.9:
.LCPI12_0:
.Ltmp536:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC12_0+8)-.Ltmp536)
.LCPI12_1:
.Ltmp537:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC12_1+8)-.Ltmp537)
.Lfunc_end12:
	.size	_ZNSt8ios_base7failureC2EPKcRKSt10error_code, .Lfunc_end12-_ZNSt8ios_base7failureC2EPKcRKSt10error_code
	.fnend
                                        @ -- End function
	.section	.text._ZNSt12system_errorC2ESt10error_codeRKSs,"axG",%progbits,_ZNSt12system_errorC2ESt10error_codeRKSs,comdat
	.weak	_ZNSt12system_errorC2ESt10error_codeRKSs @ -- Begin function _ZNSt12system_errorC2ESt10error_codeRKSs
	.p2align	2
	.type	_ZNSt12system_errorC2ESt10error_codeRKSs,%function
	.code	32                              @ @_ZNSt12system_errorC2ESt10error_codeRKSs
_ZNSt12system_errorC2ESt10error_codeRKSs:
.Lfunc_begin1:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	.pad	#16
	sub	sp, sp, #16
	mov	r4, r0
	ldr	r0, [r2]
	mov	r5, r3
	add	r6, sp, #4
	mov	r8, r1
	mov	r7, r2
	ldr	r3, [r0, #12]
	mov	r1, r2
	mov	r0, r6
	mov	r2, r8
	blx	r3
.Ltmp341:
	ldr	r2, .LCPI13_0
	mov	r0, r6
	mov	r1, #0
	mov	r3, #2
.LPC13_0:
	add	r2, pc, r2
	bl	_ZNSs6insertEjPKcj
.Ltmp342:
@ %bb.1:
	ldr	r1, [r0]
	ldr	r9, .LCPI13_1
.LPC13_1:
	ldr	r9, [pc, r9]
	str	r1, [sp, #8]
	add	r6, r9, #12
	str	r6, [r0]
	ldr	r2, [r5]
	ldr	r3, [r2, #-12]
.Ltmp344:
	add	r0, sp, #8
	mov	r1, #0
	bl	_ZNSs6insertEjPKcj
.Ltmp345:
@ %bb.2:
	ldr	r1, [r0]
	str	r6, [r0]
	str	r1, [sp, #12]
.Ltmp347:
	add	r1, sp, #12
	mov	r0, r4
	bl	_ZNSt13runtime_errorC2ERKSs
.Ltmp348:
@ %bb.3:
	ldr	r1, [sp, #12]
	sub	r0, r1, #12
	cmp	r0, r9
	bne	.LBB13_7
.LBB13_4:
	ldr	r1, [sp, #8]
	sub	r0, r1, #12
	cmp	r0, r9
	bne	.LBB13_9
.LBB13_5:
	ldr	r1, [sp, #4]
	sub	r0, r1, #12
	cmp	r0, r9
	bne	.LBB13_11
.LBB13_6:
	str	r8, [r4, #8]
	str	r7, [r4, #12]
	ldr	r0, .LCPI13_5
.LPC13_5:
	ldr	r0, [pc, r0]
	add	r0, r0, #8
	str	r0, [r4]
	mov	r0, r4
	add	sp, sp, #16
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB13_7:
	ldr	r2, .LCPI13_2
	sub	r1, r1, #4
.LPC13_2:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB13_13
@ %bb.8:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB13_16
.LBB13_9:
	ldr	r2, .LCPI13_3
	sub	r1, r1, #4
.LPC13_3:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB13_18
@ %bb.10:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB13_21
.LBB13_11:
	ldr	r2, .LCPI13_4
	sub	r1, r1, #4
.LPC13_4:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB13_23
@ %bb.12:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB13_26
.LBB13_13:
	dmb	ish
.LBB13_14:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r6, r3, [r1]
	cmp	r6, #0
	bne	.LBB13_14
@ %bb.15:
	dmb	ish
.LBB13_16:
	cmp	r2, #0
	bgt	.LBB13_4
@ %bb.17:
	bl	_ZdlPv
	b	.LBB13_4
.LBB13_18:
	dmb	ish
.LBB13_19:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r6, r3, [r1]
	cmp	r6, #0
	bne	.LBB13_19
@ %bb.20:
	dmb	ish
.LBB13_21:
	cmp	r2, #0
	bgt	.LBB13_5
@ %bb.22:
	bl	_ZdlPv
	b	.LBB13_5
.LBB13_23:
	dmb	ish
.LBB13_24:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r6, r3, [r1]
	cmp	r6, #0
	bne	.LBB13_24
@ %bb.25:
	dmb	ish
.LBB13_26:
	cmp	r2, #0
	bgt	.LBB13_6
@ %bb.27:
	bl	_ZdlPv
	b	.LBB13_6
.LBB13_28:
.Ltmp349:
	add	r0, sp, #12
	bl	_ZNSsD2Ev
	b	.LBB13_30
.LBB13_29:
.Ltmp346:
.LBB13_30:
	add	r0, sp, #8
	bl	_ZNSsD2Ev
	b	.LBB13_32
.LBB13_31:
.Ltmp343:
.LBB13_32:
	add	r0, sp, #4
	bl	_ZNSsD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.33:
.LCPI13_0:
	.long	.L.str.32-(.LPC13_0+8)
.LCPI13_1:
.Ltmp538:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC13_1+8)-.Ltmp538)
.LCPI13_2:
.Ltmp539:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC13_2+8)-.Ltmp539)
.LCPI13_3:
.Ltmp540:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC13_3+8)-.Ltmp540)
.LCPI13_4:
.Ltmp541:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC13_4+8)-.Ltmp541)
.LCPI13_5:
.Ltmp542:
	.long	_ZTVSt12system_error(GOT_PREL)-((.LPC13_5+8)-.Ltmp542)
.Lfunc_end13:
	.size	_ZNSt12system_errorC2ESt10error_codeRKSs, .Lfunc_end13-_ZNSt12system_errorC2ESt10error_codeRKSs
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table13:
.Lexception1:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Lfunc_begin1-.Lfunc_begin1    @ >> Call Site 1 <<
	.uleb128 .Ltmp341-.Lfunc_begin1         @   Call between .Lfunc_begin1 and .Ltmp341
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp341-.Lfunc_begin1         @ >> Call Site 2 <<
	.uleb128 .Ltmp342-.Ltmp341              @   Call between .Ltmp341 and .Ltmp342
	.uleb128 .Ltmp343-.Lfunc_begin1         @     jumps to .Ltmp343
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp344-.Lfunc_begin1         @ >> Call Site 3 <<
	.uleb128 .Ltmp345-.Ltmp344              @   Call between .Ltmp344 and .Ltmp345
	.uleb128 .Ltmp346-.Lfunc_begin1         @     jumps to .Ltmp346
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp347-.Lfunc_begin1         @ >> Call Site 4 <<
	.uleb128 .Ltmp348-.Ltmp347              @   Call between .Ltmp347 and .Ltmp348
	.uleb128 .Ltmp349-.Lfunc_begin1         @     jumps to .Ltmp349
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp348-.Lfunc_begin1         @ >> Call Site 5 <<
	.uleb128 .Lfunc_end13-.Ltmp348          @   Call between .Ltmp348 and .Lfunc_end13
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end1:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code,"axG",%progbits,_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code,comdat
	.weak	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code @ -- Begin function _ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
	.p2align	2
	.type	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code,%function
	.code	32                              @ @_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r5, r0
	ldr	r0, [r1, #4]
	mov	r4, r1
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	cmp	r0, #0
	beq	.LBB14_2
@ %bb.1:
	mov	r6, r0
	bl	strlen
	mov	r2, r0
	mov	r0, r5
	mov	r1, r6
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	b	.LBB14_3
.LBB14_2:
	ldr	r0, [r5]
	ldr	r0, [r0, #-12]
	add	r0, r5, r0
	ldr	r1, [r0, #20]
	orr	r1, r1, #1
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LBB14_3:
	mov	r0, #58
	strb	r0, [sp, #7]
	ldr	r0, [r5]
	ldr	r0, [r0, #-12]
	add	r0, r5, r0
	ldr	r0, [r0, #8]
	cmp	r0, #0
	beq	.LBB14_5
@ %bb.4:
	add	r1, sp, #7
	mov	r0, r5
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	mov	r5, r0
	b	.LBB14_6
.LBB14_5:
	mov	r0, r5
	mov	r1, #58
	bl	_ZNSo3putEc
.LBB14_6:
	ldr	r1, [r4]
	mov	r0, r5
	bl	_ZNSolsEi
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}
.Lfunc_end14:
	.size	_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code, .Lfunc_end14-_ZStlsIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_RKSt10error_code
	.fnend
                                        @ -- End function
	.section	.text._ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_,"axG",%progbits,_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_,comdat
	.weak	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_ @ -- Begin function _ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_
	.p2align	2
	.type	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_,%function
	.code	32                              @ @_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_
_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	mov	r6, r0
	mov	r0, r2
	mov	r4, r2
	mov	r5, r1
	bl	strlen
	mov	r2, r0
	mov	r0, r5
	mov	r1, r4
	bl	_ZNSs6appendEPKcj
	ldr	r1, [r0]
	ldr	r2, .LCPI15_0
.LPC15_0:
	ldr	r2, [pc, r2]
	str	r1, [r6]
	add	r2, r2, #12
	str	r2, [r0]
	pop	{r4, r5, r6, pc}
	.p2align	2
@ %bb.1:
.LCPI15_0:
.Ltmp543:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC15_0+8)-.Ltmp543)
.Lfunc_end15:
	.size	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_, .Lfunc_end15-_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EOS6_PKS3_
	.fnend
                                        @ -- End function
	.section	.text._ZSt4stoiRKSsPji,"axG",%progbits,_ZSt4stoiRKSsPji,comdat
	.weak	_ZSt4stoiRKSsPji                @ -- Begin function _ZSt4stoiRKSsPji
	.p2align	2
	.type	_ZSt4stoiRKSsPji,%function
	.code	32                              @ @_ZSt4stoiRKSsPji
_ZSt4stoiRKSsPji:
.Lfunc_begin2:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r7, r2
	mov	r5, r1
	ldr	r6, [r0]
	bl	__errno_location
	mov	r4, r0
	ldr	r8, [r0]
	mov	r0, #0
	add	r1, sp, #4
	str	r0, [r4]
	mov	r0, r6
	mov	r2, r7
	bl	__isoc23_strtol
	ldr	r1, [sp, #4]
	cmp	r1, r6
	beq	.LBB16_3
@ %bb.1:
	ldr	r2, [r4]
	cmp	r2, #34
	beq	.LBB16_5
@ %bb.2:
	cmp	r5, #0
	subne	r1, r1, r6
	strne	r1, [r5]
	ldrne	r2, [r4]
	cmp	r2, #0
	streq	r8, [r4]
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}
.LBB16_3:
.Ltmp352:
	ldr	r0, .LCPI16_0
.LPC16_0:
	add	r0, pc, r0
	bl	_ZSt24__throw_invalid_argumentPKc
.Ltmp353:
@ %bb.4:
.LBB16_5:
.Ltmp350:
	ldr	r0, .LCPI16_1
.LPC16_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_out_of_rangePKc
.Ltmp351:
@ %bb.6:
.LBB16_7:
.Ltmp354:
	ldr	r0, [r4]
	cmp	r0, #0
	streq	r8, [r4]
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.8:
.LCPI16_0:
	.long	.L.str.36-(.LPC16_0+8)
.LCPI16_1:
	.long	.L.str.36-(.LPC16_1+8)
.Lfunc_end16:
	.size	_ZSt4stoiRKSsPji, .Lfunc_end16-_ZSt4stoiRKSsPji
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table16:
.Lexception2:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.uleb128 .Ltmp352-.Lfunc_begin2         @ >> Call Site 1 <<
	.uleb128 .Ltmp351-.Ltmp352              @   Call between .Ltmp352 and .Ltmp351
	.uleb128 .Ltmp354-.Lfunc_begin2         @     jumps to .Ltmp354
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp351-.Lfunc_begin2         @ >> Call Site 2 <<
	.uleb128 .Lfunc_end16-.Ltmp351          @   Call between .Ltmp351 and .Lfunc_end16
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end2:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNKSs6substrEjj,"axG",%progbits,_ZNKSs6substrEjj,comdat
	.weak	_ZNKSs6substrEjj                @ -- Begin function _ZNKSs6substrEjj
	.p2align	2
	.type	_ZNKSs6substrEjj,%function
	.code	32                              @ @_ZNKSs6substrEjj
_ZNKSs6substrEjj:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r12, [r1]
	ldr	r12, [r12, #-12]
	cmp	r12, r2
	blo	.LBB17_2
@ %bb.1:
	bl	_ZNSsC2ERKSsjj
	pop	{r11, pc}
.LBB17_2:
	ldr	r0, .LCPI17_0
	mov	r3, r12
	ldr	r1, .LCPI17_1
.LPC17_0:
	add	r0, pc, r0
.LPC17_1:
	add	r1, pc, r1
	bl	_ZSt24__throw_out_of_range_fmtPKcz
	.p2align	2
@ %bb.3:
.LCPI17_0:
	.long	.L.str.34-(.LPC17_0+8)
.LCPI17_1:
	.long	.L.str.41-(.LPC17_1+8)
.Lfunc_end17:
	.size	_ZNKSs6substrEjj, .Lfunc_end17-_ZNKSs6substrEjj
	.fnend
                                        @ -- End function
	.section	.text._ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_,"axG",%progbits,_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_,comdat
	.weak	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_ @ -- Begin function _ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_
	.p2align	2
	.type	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_,%function
	.code	32                              @ @_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_
_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_:
.Lfunc_begin3:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	mov	r4, r0
	mov	r0, r1
	mov	r6, r2
	mov	r10, r1
	bl	strlen
	ldr	r7, .LCPI18_0
	mov	r11, r0
	mov	r1, #0
.LPC18_0:
	ldr	r7, [pc, r7]
	ldr	r8, [r6]
	add	r5, r7, #12
	str	r5, [r4]
	ldr	r9, [r8, #-12]
	add	r2, r9, r0
	ldr	r0, [r7, #4]
	cmp	r0, r2
	blo	.LBB18_5
@ %bb.1:
	ldr	r1, .LCPI18_1
.LPC18_1:
	ldr	r1, [pc, r1]
	ldrb	r1, [r1]
	cmp	r1, #0
	beq	.LBB18_3
@ %bb.2:
	ldr	r1, [r7, #8]
	cmp	r1, #1
	bge	.LBB18_4
	b	.LBB18_8
.LBB18_3:
	ldr	r1, [r7, #8]
	dmb	ish
	cmp	r1, #1
	blt	.LBB18_8
.LBB18_4:
	ldr	r5, [r4]
	mov	r2, r0
	ldr	r1, [r5, #-12]
.LBB18_5:
	sub	r6, r5, #12
	sub	r2, r2, r1
.Ltmp355:
	add	r1, sp, #3
	mov	r0, r6
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEj
.Ltmp356:
@ %bb.6:
	cmp	r6, r7
	bne	.LBB18_11
.LBB18_7:
	str	r0, [r4]
.LBB18_8:
.Ltmp357:
	mov	r0, r4
	mov	r1, r10
	mov	r2, r11
	bl	_ZNSs6appendEPKcj
.Ltmp358:
@ %bb.9:
.Ltmp359:
	mov	r0, r4
	mov	r1, r8
	mov	r2, r9
	bl	_ZNSs6appendEPKcj
.Ltmp360:
@ %bb.10:
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB18_11:
	ldr	r2, .LCPI18_2
	sub	r1, r5, #4
.LPC18_2:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB18_13
@ %bb.12:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB18_16
.LBB18_13:
	dmb	ish
.LBB18_14:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB18_14
@ %bb.15:
	dmb	ish
.LBB18_16:
	cmp	r2, #0
	bgt	.LBB18_7
@ %bb.17:
	mov	r5, r0
	mov	r0, r6
	bl	_ZdlPv
	mov	r0, r5
	b	.LBB18_7
.LBB18_18:
.Ltmp361:
	mov	r0, r4
	bl	_ZNSsD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.19:
.LCPI18_0:
.Ltmp544:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC18_0+8)-.Ltmp544)
.LCPI18_1:
.Ltmp545:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC18_1+8)-.Ltmp545)
.LCPI18_2:
.Ltmp546:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC18_2+8)-.Ltmp546)
.Lfunc_end18:
	.size	_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_, .Lfunc_end18-_ZStplIcSt11char_traitsIcESaIcEESbIT_T0_T1_EPKS3_RKS6_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table18:
.Lexception3:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.uleb128 .Ltmp355-.Lfunc_begin3         @ >> Call Site 1 <<
	.uleb128 .Ltmp360-.Ltmp355              @   Call between .Ltmp355 and .Ltmp360
	.uleb128 .Ltmp361-.Lfunc_begin3         @     jumps to .Ltmp361
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp360-.Lfunc_begin3         @ >> Call Site 2 <<
	.uleb128 .Lfunc_end18-.Ltmp360          @   Call between .Ltmp360 and .Lfunc_end18
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end3:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE,"axG",%progbits,_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE,comdat
	.weak	_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE @ -- Begin function _ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE
	.p2align	2
	.type	_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE,%function
	.code	32                              @ @_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE
_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE:
.Lfunc_begin4:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#184
	sub	sp, sp, #184
	add	r9, sp, #4
	mov	r8, r0
	mov	r6, r1
	mov	r0, r9
	bl	_ZNSt19basic_ostringstreamIcSt11char_traitsIcESaIcEEC1Ev
	ldr	r0, [sp, #4]
	ldrb	r1, [r6, #4]
	strb	r1, [sp]
	ldr	r0, [r0, #-12]
	add	r0, r9, r0
	ldr	r0, [r0, #8]
	cmp	r0, #0
	beq	.LBB19_2
@ %bb.1:
.Ltmp362:
	add	r0, sp, #4
	mov	r1, sp
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp363:
	b	.LBB19_3
.LBB19_2:
.Ltmp364:
	add	r0, sp, #4
	bl	_ZNSo3putEc
.Ltmp365:
.LBB19_3:
	ldr	r1, [r6]
	ldrb	r0, [r1]
	cmp	r0, #0
	beq	.LBB19_14
@ %bb.4:
	add	r4, r9, #8
	add	r5, r1, #1
	add	r7, sp, #4
	mov	r10, sp
	b	.LBB19_7
.LBB19_5:                               @   in Loop: Header=BB19_7 Depth=1
.Ltmp372:
	uxtb	r1, r0
	mov	r0, r7
	bl	_ZNSo3putEc
.Ltmp373:
.LBB19_6:                               @   in Loop: Header=BB19_7 Depth=1
	ldrb	r0, [r5], #1
	cmp	r0, #0
	beq	.LBB19_14
.LBB19_7:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r3, [r6, #4]
	uxtb	r2, r0
	ldrb	r1, [r6, #5]
	cmp	r2, r3
	cmpne	r2, r1
	bne	.LBB19_12
@ %bb.8:                                @   in Loop: Header=BB19_7 Depth=1
	ldr	r0, [sp, #4]
	strb	r1, [sp]
	ldr	r0, [r0, #-12]
	ldr	r0, [r4, r0]
	cmp	r0, #0
	beq	.LBB19_10
@ %bb.9:                                @   in Loop: Header=BB19_7 Depth=1
.Ltmp366:
	mov	r0, r7
	mov	r1, r10
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp367:
	b	.LBB19_11
.LBB19_10:                              @   in Loop: Header=BB19_7 Depth=1
.Ltmp368:
	mov	r0, r7
	bl	_ZNSo3putEc
.Ltmp369:
.LBB19_11:                              @   in Loop: Header=BB19_7 Depth=1
	ldrb	r0, [r5, #-1]
.LBB19_12:                              @   in Loop: Header=BB19_7 Depth=1
	ldr	r1, [sp, #4]
	strb	r0, [sp]
	ldr	r1, [r1, #-12]
	ldr	r1, [r4, r1]
	cmp	r1, #0
	beq	.LBB19_5
@ %bb.13:                               @   in Loop: Header=BB19_7 Depth=1
.Ltmp370:
	mov	r0, r7
	mov	r1, r10
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp371:
	b	.LBB19_6
.LBB19_14:
	ldr	r0, [sp, #4]
	ldrb	r1, [r6, #4]
	strb	r1, [sp]
	ldr	r0, [r0, #-12]
	add	r0, r9, r0
	ldr	r0, [r0, #8]
	cmp	r0, #0
	beq	.LBB19_16
@ %bb.15:
.Ltmp375:
	add	r0, sp, #4
	mov	r1, sp
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp376:
	b	.LBB19_17
.LBB19_16:
.Ltmp377:
	add	r0, sp, #4
	bl	_ZNSo3putEc
.Ltmp378:
.LBB19_17:
.Ltmp380:
	add	r1, r9, #4
	mov	r0, sp
	bl	_ZNKSt15basic_stringbufIcSt11char_traitsIcESaIcEE3strEv
.Ltmp381:
@ %bb.18:
	ldr	r1, [sp]
	ldr	r2, [r1, #-12]
.Ltmp383:
	mov	r0, r8
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp384:
@ %bb.19:
	ldr	r1, [sp]
	mov	r5, r0
	ldr	r4, .LCPI19_0
	sub	r0, r1, #12
.LPC19_0:
	ldr	r4, [pc, r4]
	cmp	r0, r4
	bne	.LBB19_22
.LBB19_20:
	ldr	r0, .LCPI19_2
.LPC19_2:
	ldr	r0, [pc, r0]
	ldr	r1, [r0]
	str	r1, [sp, #4]
	ldr	r0, [r0, #12]
	ldr	r1, [r1, #-12]
	str	r0, [r9, r1]
	ldr	r0, .LCPI19_3
.LPC19_3:
	ldr	r0, [pc, r0]
	ldr	r1, [sp, #44]
	add	r0, r0, #8
	str	r0, [sp, #8]
	sub	r0, r1, #12
	cmp	r0, r4
	bne	.LBB19_24
.LBB19_21:
	ldr	r0, .LCPI19_5
.LPC19_5:
	ldr	r0, [pc, r0]
	add	r0, r0, #8
	str	r0, [sp, #8]
	add	r0, r9, #32
	bl	_ZNSt6localeD1Ev
	add	r0, r9, #44
	bl	_ZNSt8ios_baseD2Ev
	mov	r0, r5
	add	sp, sp, #184
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.LBB19_22:
	ldr	r2, .LCPI19_1
	sub	r1, r1, #4
.LPC19_1:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB19_26
@ %bb.23:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB19_29
.LBB19_24:
	ldr	r2, .LCPI19_4
	sub	r1, r1, #4
.LPC19_4:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB19_31
@ %bb.25:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB19_34
.LBB19_26:
	dmb	ish
.LBB19_27:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB19_27
@ %bb.28:
	dmb	ish
.LBB19_29:
	cmp	r2, #0
	bgt	.LBB19_20
@ %bb.30:
	bl	_ZdlPv
	b	.LBB19_20
.LBB19_31:
	dmb	ish
.LBB19_32:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB19_32
@ %bb.33:
	dmb	ish
.LBB19_34:
	cmp	r2, #0
	bgt	.LBB19_21
@ %bb.35:
	bl	_ZdlPv
	b	.LBB19_21
.LBB19_36:
.Ltmp385:
	mov	r0, sp
	bl	_ZNSsD2Ev
	b	.LBB19_40
.LBB19_37:
.Ltmp382:
	b	.LBB19_40
.LBB19_38:
.Ltmp379:
	b	.LBB19_40
.LBB19_39:
.Ltmp374:
.LBB19_40:
	add	r0, sp, #4
	bl	_ZNSt19basic_ostringstreamIcSt11char_traitsIcESaIcEED1Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.41:
.LCPI19_0:
.Ltmp547:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC19_0+8)-.Ltmp547)
.LCPI19_1:
.Ltmp548:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC19_1+8)-.Ltmp548)
.LCPI19_2:
.Ltmp549:
	.long	_ZTTSt19basic_ostringstreamIcSt11char_traitsIcESaIcEE(GOT_PREL)-((.LPC19_2+8)-.Ltmp549)
.LCPI19_3:
.Ltmp550:
	.long	_ZTVSt15basic_stringbufIcSt11char_traitsIcESaIcEE(GOT_PREL)-((.LPC19_3+8)-.Ltmp550)
.LCPI19_4:
.Ltmp551:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC19_4+8)-.Ltmp551)
.LCPI19_5:
.Ltmp552:
	.long	_ZTVSt15basic_streambufIcSt11char_traitsIcEE(GOT_PREL)-((.LPC19_5+8)-.Ltmp552)
.Lfunc_end19:
	.size	_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE, .Lfunc_end19-_ZNSt8__detaillsIcSt11char_traitsIcEEERSt13basic_ostreamIT_T0_ES7_RKNS_14_Quoted_stringIPKS4_S4_EE
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table19:
.Lexception4:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.uleb128 .Lfunc_begin4-.Lfunc_begin4    @ >> Call Site 1 <<
	.uleb128 .Ltmp362-.Lfunc_begin4         @   Call between .Lfunc_begin4 and .Ltmp362
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp362-.Lfunc_begin4         @ >> Call Site 2 <<
	.uleb128 .Ltmp365-.Ltmp362              @   Call between .Ltmp362 and .Ltmp365
	.uleb128 .Ltmp379-.Lfunc_begin4         @     jumps to .Ltmp379
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp372-.Lfunc_begin4         @ >> Call Site 3 <<
	.uleb128 .Ltmp371-.Ltmp372              @   Call between .Ltmp372 and .Ltmp371
	.uleb128 .Ltmp374-.Lfunc_begin4         @     jumps to .Ltmp374
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp375-.Lfunc_begin4         @ >> Call Site 4 <<
	.uleb128 .Ltmp378-.Ltmp375              @   Call between .Ltmp375 and .Ltmp378
	.uleb128 .Ltmp379-.Lfunc_begin4         @     jumps to .Ltmp379
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp380-.Lfunc_begin4         @ >> Call Site 5 <<
	.uleb128 .Ltmp381-.Ltmp380              @   Call between .Ltmp380 and .Ltmp381
	.uleb128 .Ltmp382-.Lfunc_begin4         @     jumps to .Ltmp382
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp383-.Lfunc_begin4         @ >> Call Site 6 <<
	.uleb128 .Ltmp384-.Ltmp383              @   Call between .Ltmp383 and .Ltmp384
	.uleb128 .Ltmp385-.Lfunc_begin4         @     jumps to .Ltmp385
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp384-.Lfunc_begin4         @ >> Call Site 7 <<
	.uleb128 .Lfunc_end19-.Ltmp384          @   Call between .Ltmp384 and .Lfunc_end19
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end4:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZSt4stodRKSsPj,"axG",%progbits,_ZSt4stodRKSsPj,comdat
	.weak	_ZSt4stodRKSsPj                 @ -- Begin function _ZSt4stodRKSsPj
	.p2align	2
	.type	_ZSt4stodRKSsPj,%function
	.code	32                              @ @_ZSt4stodRKSsPj
_ZSt4stodRKSsPj:
.Lfunc_begin5:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r5, r1
	ldr	r6, [r0]
	bl	__errno_location
	mov	r4, r0
	ldr	r7, [r0]
	mov	r0, #0
	add	r1, sp, #4
	str	r0, [r4]
	mov	r0, r6
	bl	strtod
	ldr	r2, [sp, #4]
	cmp	r2, r6
	beq	.LBB20_3
@ %bb.1:
	ldr	r3, [r4]
	cmp	r3, #34
	beq	.LBB20_5
@ %bb.2:
	cmp	r5, #0
	subne	r2, r2, r6
	strne	r2, [r5]
	ldrne	r3, [r4]
	cmp	r3, #0
	streq	r7, [r4]
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
.LBB20_3:
.Ltmp388:
	ldr	r0, .LCPI20_0
.LPC20_0:
	add	r0, pc, r0
	bl	_ZSt24__throw_invalid_argumentPKc
.Ltmp389:
@ %bb.4:
.LBB20_5:
.Ltmp386:
	ldr	r0, .LCPI20_1
.LPC20_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_out_of_rangePKc
.Ltmp387:
@ %bb.6:
.LBB20_7:
.Ltmp390:
	ldr	r0, [r4]
	cmp	r0, #0
	streq	r7, [r4]
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.8:
.LCPI20_0:
	.long	.L.str.38-(.LPC20_0+8)
.LCPI20_1:
	.long	.L.str.38-(.LPC20_1+8)
.Lfunc_end20:
	.size	_ZSt4stodRKSsPj, .Lfunc_end20-_ZSt4stodRKSsPj
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table20:
.Lexception5:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.uleb128 .Ltmp388-.Lfunc_begin5         @ >> Call Site 1 <<
	.uleb128 .Ltmp387-.Ltmp388              @   Call between .Ltmp388 and .Ltmp387
	.uleb128 .Ltmp390-.Lfunc_begin5         @     jumps to .Ltmp390
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp387-.Lfunc_begin5         @ >> Call Site 2 <<
	.uleb128 .Lfunc_end20-.Ltmp387          @   Call between .Ltmp387 and .Lfunc_end20
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end5:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6bitsetILj5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_,"axG",%progbits,_ZNSt6bitsetILj5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_,comdat
	.weak	_ZNSt6bitsetILj5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_ @ -- Begin function _ZNSt6bitsetILj5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
	.p2align	2
	.type	_ZNSt6bitsetILj5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_,%function
	.code	32                              @ @_ZNSt6bitsetILj5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
_ZNSt6bitsetILj5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r1, #0
	mov	r6, r3
	cmn	r2, #1
	str	r1, [r0]
	beq	.LBB21_3
@ %bb.1:
	cmp	r2, #0
	bne	.LBB21_4
.LBB21_2:
	pop	{r4, r5, r6, pc}
.LBB21_3:
	mov	r4, r0
	mov	r0, r5
	bl	strlen
	mov	r2, r0
	mov	r0, r4
	cmp	r2, #0
	beq	.LBB21_2
.LBB21_4:
	ldr	r12, [sp, #16]
	cmp	r2, #5
	ldrb	r4, [r5]
	mov	r1, r2
	movhs	r1, #5
	mov	r3, #0
	cmp	r4, r6
	beq	.LBB21_7
@ %bb.5:
	cmp	r4, r12
	bne	.LBB21_22
@ %bb.6:
	sub	r3, r1, #1
	mov	r4, #1
	and	r3, r3, #31
	lsl	r3, r4, r3
	str	r3, [r0]
.LBB21_7:
	cmp	r2, #1
	beq	.LBB21_2
@ %bb.8:
	ldrb	r4, [r5, #1]
	cmp	r4, r6
	beq	.LBB21_11
@ %bb.9:
	cmp	r4, r12
	bne	.LBB21_22
@ %bb.10:
	add	r4, r1, #30
	and	lr, r4, #31
	mov	r4, #1
	orr	r3, r3, r4, lsl lr
	str	r3, [r0]
.LBB21_11:
	cmp	r2, #2
	beq	.LBB21_2
@ %bb.12:
	ldrb	r4, [r5, #2]
	cmp	r4, r6
	beq	.LBB21_15
@ %bb.13:
	cmp	r4, r12
	bne	.LBB21_22
@ %bb.14:
	add	r4, r1, #29
	and	lr, r4, #31
	mov	r4, #1
	orr	r3, r3, r4, lsl lr
	str	r3, [r0]
.LBB21_15:
	cmp	r2, #3
	beq	.LBB21_2
@ %bb.16:
	ldrb	r4, [r5, #3]
	cmp	r4, r6
	beq	.LBB21_19
@ %bb.17:
	cmp	r4, r12
	bne	.LBB21_22
@ %bb.18:
	add	r4, r1, #28
	and	lr, r4, #31
	mov	r4, #1
	orr	r3, r3, r4, lsl lr
	str	r3, [r0]
.LBB21_19:
	cmp	r2, #4
	ldrbne	r2, [r5, #4]
	cmpne	r2, r6
	beq	.LBB21_2
@ %bb.20:
	cmp	r2, r12
	bne	.LBB21_22
@ %bb.21:
	add	r1, r1, #27
	mov	r2, #1
	and	r1, r1, #31
	orr	r1, r3, r2, lsl r1
	str	r1, [r0]
	pop	{r4, r5, r6, pc}
.LBB21_22:
	ldr	r0, .LCPI21_0
.LPC21_0:
	add	r0, pc, r0
	bl	_ZSt24__throw_invalid_argumentPKc
	.p2align	2
@ %bb.23:
.LCPI21_0:
	.long	.L.str.49-(.LPC21_0+8)
.Lfunc_end21:
	.size	_ZNSt6bitsetILj5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_, .Lfunc_end21-_ZNSt6bitsetILj5EEC2IcEEPKT_NSbIS2_St11char_traitsIS2_ESaIS2_EE9size_typeES2_S2_
	.fnend
                                        @ -- End function
	.section	.text._ZNKSt6bitsetILj5EE9to_stringEv,"axG",%progbits,_ZNKSt6bitsetILj5EE9to_stringEv,comdat
	.weak	_ZNKSt6bitsetILj5EE9to_stringEv @ -- Begin function _ZNKSt6bitsetILj5EE9to_stringEv
	.p2align	2
	.type	_ZNKSt6bitsetILj5EE9to_stringEv,%function
	.code	32                              @ @_ZNKSt6bitsetILj5EE9to_stringEv
_ZNKSt6bitsetILj5EE9to_stringEv:
.Lfunc_begin6:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .LCPI22_0
.LPC22_0:
	ldr	r0, [pc, r0]
	add	r0, r0, #12
	str	r0, [r4]
.Ltmp391:
	mov	r0, r1
	mov	r1, r4
	mov	r2, #48
	mov	r3, #49
	bl	_ZNKSt6bitsetILj5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_
.Ltmp392:
@ %bb.1:
	pop	{r4, pc}
.LBB22_2:
.Ltmp393:
	mov	r0, r4
	bl	_ZNSsD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.3:
.LCPI22_0:
.Ltmp553:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC22_0+8)-.Ltmp553)
.Lfunc_end22:
	.size	_ZNKSt6bitsetILj5EE9to_stringEv, .Lfunc_end22-_ZNKSt6bitsetILj5EE9to_stringEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table22:
.Lexception6:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.uleb128 .Ltmp391-.Lfunc_begin6         @ >> Call Site 1 <<
	.uleb128 .Ltmp392-.Ltmp391              @   Call between .Ltmp391 and .Ltmp392
	.uleb128 .Ltmp393-.Lfunc_begin6         @     jumps to .Ltmp393
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp392-.Lfunc_begin6         @ >> Call Site 2 <<
	.uleb128 .Lfunc_end22-.Ltmp392          @   Call between .Ltmp392 and .Lfunc_end22
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end6:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev,"axG",%progbits,_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev,comdat
	.weak	_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev @ -- Begin function _ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev
	.p2align	2
	.type	_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev,%function
	.code	32                              @ @_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev
_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev:
	.fnstart
@ %bb.0:
	ldr	r2, [r0]
	ldr	r3, .LCPI23_0
	sub	r1, r2, #12
.LPC23_0:
	add	r3, pc, r3
	cmp	r1, r3
	bxeq	lr
.LBB23_1:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r3, .LCPI23_1
	sub	r12, r2, #4
.LPC23_1:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB23_4
@ %bb.2:
	ldr	r3, [r12]
	sub	r4, r3, #1
	str	r4, [r12]
	cmp	r3, #0
	ble	.LBB23_7
.LBB23_3:
	pop	{r4, lr}
	bx	lr
.LBB23_4:
	dmb	ish
.LBB23_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r3, [r12]
	sub	r4, r3, #1
	strex	r2, r4, [r12]
	cmp	r2, #0
	bne	.LBB23_5
@ %bb.6:
	dmb	ish
	cmp	r3, #0
	bgt	.LBB23_3
.LBB23_7:
	mov	r4, r0
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r4
	pop	{r4, lr}
	bx	lr
	.p2align	2
@ %bb.8:
.LCPI23_0:
	.long	_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE-(.LPC23_0+8)
.LCPI23_1:
.Ltmp554:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC23_1+8)-.Ltmp554)
.Lfunc_end23:
	.size	_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev, .Lfunc_end23-_ZNSbIDiSt11char_traitsIDiESaIDiEED2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev,"axG",%progbits,_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev,comdat
	.weak	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev @ -- Begin function _ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
	.p2align	2
	.type	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev,%function
	.code	32                              @ @_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev:
	.fnstart
@ %bb.0:
	ldr	r2, [r0]
	ldr	r3, .LCPI24_0
	sub	r1, r2, #12
.LPC24_0:
	add	r3, pc, r3
	cmp	r1, r3
	bxeq	lr
.LBB24_1:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r3, .LCPI24_1
	sub	r12, r2, #4
.LPC24_1:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB24_4
@ %bb.2:
	ldr	r3, [r12]
	sub	r4, r3, #1
	str	r4, [r12]
	cmp	r3, #0
	ble	.LBB24_7
.LBB24_3:
	pop	{r4, lr}
	bx	lr
.LBB24_4:
	dmb	ish
.LBB24_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r3, [r12]
	sub	r4, r3, #1
	strex	r2, r4, [r12]
	cmp	r2, #0
	bne	.LBB24_5
@ %bb.6:
	dmb	ish
	cmp	r3, #0
	bgt	.LBB24_3
.LBB24_7:
	mov	r4, r0
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r4
	pop	{r4, lr}
	bx	lr
	.p2align	2
@ %bb.8:
.LCPI24_0:
	.long	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE-(.LPC24_0+8)
.LCPI24_1:
.Ltmp555:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC24_1+8)-.Ltmp555)
.Lfunc_end24:
	.size	_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev, .Lfunc_end24-_ZNSbIDsSt11char_traitsIDsESaIDsEED2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_,"axG",%progbits,_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_,comdat
	.weak	_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_ @ -- Begin function _ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_
	.p2align	2
	.type	_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_,%function
	.code	32                              @ @_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_
_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_:
.Lfunc_begin7:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r0
	mov	r0, #8
	mov	r6, r1
	bl	__cxa_allocate_exception
	ldr	r1, .LCPI25_0
	mov	r5, r0
.LPC25_0:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI25_1
.LPC25_1:
	add	r2, pc, r2
	bl	__cxa_init_primary_exception
	ldr	r0, .LCPI25_2
.LPC25_2:
	ldr	r0, [pc, r0]
	add	r0, r0, #8
	str	r0, [r5]
	ldr	r0, [r6, #4]
	sub	r2, r0, #12
	ldr	r3, [r0, #-4]
	cmp	r3, #0
	bmi	.LBB25_4
@ %bb.1:
	ldr	r1, .LCPI25_3
.LPC25_3:
	ldr	r1, [pc, r1]
	cmp	r2, r1
	beq	.LBB25_5
@ %bb.2:
	ldr	r2, .LCPI25_4
	sub	r1, r0, #4
.LPC25_4:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB25_7
@ %bb.3:
	add	r2, r3, #1
	str	r2, [r1]
	b	.LBB25_5
.LBB25_4:
.Ltmp394:
	add	r1, sp, #7
	mov	r0, r2
	mov	r2, #0
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEj
.Ltmp395:
.LBB25_5:
	str	r0, [r5, #4]
	mov	r0, r4
	mov	r1, r5
	bl	_ZNSt15__exception_ptr13exception_ptrC1EPv
.LBB25_6:
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}
.LBB25_7:
	dmb	ish
.LBB25_8:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	add	r2, r2, #1
	strex	r3, r2, [r1]
	cmp	r3, #0
	bne	.LBB25_8
@ %bb.9:
	dmb	ish
	b	.LBB25_5
.LBB25_10:
.Ltmp396:
	mov	r6, r0
	mov	r0, r5
	bl	_ZNSt9exceptionD2Ev
	mov	r0, r6
	bl	__cxa_begin_catch
	mov	r0, r5
	bl	__cxa_free_exception
	mov	r0, r4
	bl	_ZSt17current_exceptionv
.Ltmp397:
	bl	__cxa_end_catch
.Ltmp398:
	b	.LBB25_6
.LBB25_11:
.Ltmp399:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.12:
.LCPI25_0:
.Ltmp556:
	.long	_ZTISt13runtime_error(GOT_PREL)-((.LPC25_0+8)-.Ltmp556)
.LCPI25_1:
	.long	_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv-(.LPC25_1+8)
.LCPI25_2:
.Ltmp557:
	.long	_ZTVSt13runtime_error(GOT_PREL)-((.LPC25_2+8)-.Ltmp557)
.LCPI25_3:
.Ltmp558:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC25_3+8)-.Ltmp558)
.LCPI25_4:
.Ltmp559:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC25_4+8)-.Ltmp559)
.Lfunc_end25:
	.size	_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_, .Lfunc_end25-_ZSt18make_exception_ptrISt13runtime_errorENSt15__exception_ptr13exception_ptrET_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table25:
.Lexception7:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end7-.Lcst_begin7
.Lcst_begin7:
	.uleb128 .Lfunc_begin7-.Lfunc_begin7    @ >> Call Site 1 <<
	.uleb128 .Ltmp394-.Lfunc_begin7         @   Call between .Lfunc_begin7 and .Ltmp394
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp394-.Lfunc_begin7         @ >> Call Site 2 <<
	.uleb128 .Ltmp395-.Ltmp394              @   Call between .Ltmp394 and .Ltmp395
	.uleb128 .Ltmp396-.Lfunc_begin7         @     jumps to .Ltmp396
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp395-.Lfunc_begin7         @ >> Call Site 3 <<
	.uleb128 .Ltmp397-.Ltmp395              @   Call between .Ltmp395 and .Ltmp397
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp397-.Lfunc_begin7         @ >> Call Site 4 <<
	.uleb128 .Ltmp398-.Ltmp397              @   Call between .Ltmp397 and .Ltmp398
	.uleb128 .Ltmp399-.Lfunc_begin7         @     jumps to .Ltmp399
	.byte	1                               @   On action: 1
.Lcst_end7:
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
	.text
	.p2align	2                               @ -- Begin function _ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_
	.type	_ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_,%function
	.code	32                              @ @"_ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_"
_ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_:
.Lfunc_begin8:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r9, lr}
	push	{r4, r5, r6, r7, r9, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r5, #0
	mov	r4, r0
	str	r5, [sp, #4]
	str	r5, [sp]
.Ltmp400:
	mov	r0, #40
	bl	_Znwj
.Ltmp401:
@ %bb.1:
	mov	r9, r0
	mov	r0, #1
	str	r0, [r9, #8]
	mov	r7, r9
	str	r5, [r9, #28]
	mov	r6, r9
	strb	r5, [r9, #24]
	str	r5, [r9, #16]
	str	r5, [r9, #20]
	ldr	r1, .LCPI26_0
	str	r0, [r7, #4]!
.LPC26_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r9]
	ldr	r0, .LCPI26_1
.LPC26_1:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r6, #12]!
.Ltmp403:
	mov	r0, #8
	bl	_Znwj
.Ltmp404:
@ %bb.2:
	mov	r5, r0
	mov	r0, #0
	str	r0, [r5]
	str	r0, [r5, #4]
.Ltmp406:
	mov	r0, r5
	bl	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp407:
@ %bb.3:
	str	r5, [r9, #32]
	stm	r4, {r6, r9}
	ldr	r0, .LCPI26_2
	stm	sp, {r6, r9}
.LPC26_2:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r5]
	ldr	r5, .LCPI26_3
.LPC26_3:
	ldr	r5, [pc, r5]
	ldrb	r0, [r5]
	cmp	r0, #0
	beq	.LBB26_5
@ %bb.4:
	ldr	r0, [r7]
	add	r0, r0, #1
	str	r0, [r7]
	b	.LBB26_8
.LBB26_5:
	dmb	ish
.LBB26_6:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r7]
	add	r0, r0, #1
	strex	r1, r0, [r7]
	cmp	r1, #0
	bne	.LBB26_6
@ %bb.7:
	dmb	ish
	ldr	r6, [r4]
	cmp	r6, #0
	beq	.LBB26_25
.LBB26_8:
	add	r0, r6, #12
	mov	r2, #1
	dmb	ish
.LBB26_9:                               @ =>This Inner Loop Header: Depth=1
	ldrexb	r1, [r0]
	strexb	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB26_9
@ %bb.10:
	cmp	r1, #0
	dmb	ish
	bne	.LBB26_24
@ %bb.11:
	ldr	r4, [sp, #4]
	cmp	r4, #0
	beq	.LBB26_14
@ %bb.12:
	ldrb	r1, [r5]
	add	r0, r4, #4
	cmp	r1, #0
	beq	.LBB26_15
@ %bb.13:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB26_18
.LBB26_14:
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r9, pc}
.LBB26_15:
	dmb	ish
.LBB26_16:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB26_16
@ %bb.17:
	dmb	ish
	cmp	r1, #1
	bne	.LBB26_14
.LBB26_18:
	mov	r6, r4
	ldr	r0, [r6], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r5]
	cmp	r0, #0
	beq	.LBB26_20
@ %bb.19:
	ldr	r0, [r6]
	sub	r1, r0, #1
	str	r1, [r6]
	cmp	r0, #1
	bne	.LBB26_14
	b	.LBB26_23
.LBB26_20:
	dmb	ish
.LBB26_21:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r6]
	sub	r1, r0, #1
	strex	r2, r1, [r6]
	cmp	r2, #0
	bne	.LBB26_21
@ %bb.22:
	dmb	ish
	cmp	r0, #1
	bne	.LBB26_14
.LBB26_23:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r9, pc}
.LBB26_24:
	mov	r0, #1
	b	.LBB26_26
.LBB26_25:
	mov	r0, #3
.LBB26_26:
.Ltmp409:
	bl	_ZSt20__throw_future_errori
.Ltmp410:
@ %bb.27:
.LBB26_28:
.Ltmp408:
	mov	r0, r5
	bl	_ZdlPv
	b	.LBB26_30
.LBB26_29:
.Ltmp405:
.LBB26_30:
	mov	r0, r6
	bl	_ZNSt13__future_base13_State_baseV2D2Ev
	mov	r0, r9
	bl	_ZdlPv
	b	.LBB26_33
.LBB26_31:
.Ltmp402:
	b	.LBB26_33
.LBB26_32:
.Ltmp411:
	mov	r0, r4
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
.LBB26_33:
	mov	r0, sp
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.34:
.LCPI26_0:
	.long	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE-(.LPC26_0+8)
.LCPI26_1:
	.long	_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE-(.LPC26_1+8)
.LCPI26_2:
	.long	_ZTVNSt13__future_base7_ResultIvEE-(.LPC26_2+8)
.LCPI26_3:
.Ltmp560:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC26_3+8)-.Ltmp560)
.Lfunc_end26:
	.size	_ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_, .Lfunc_end26-_ZSt5asyncIZ4mainE3$_0JEESt6futureINSt15__invoke_resultINSt5decayIT_E4typeEJDpNS3_IT0_E4typeEEE4typeEESt6launchOS4_DpOS7_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table26:
.Lexception8:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end8-.Lcst_begin8
.Lcst_begin8:
	.uleb128 .Ltmp400-.Lfunc_begin8         @ >> Call Site 1 <<
	.uleb128 .Ltmp401-.Ltmp400              @   Call between .Ltmp400 and .Ltmp401
	.uleb128 .Ltmp402-.Lfunc_begin8         @     jumps to .Ltmp402
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp403-.Lfunc_begin8         @ >> Call Site 2 <<
	.uleb128 .Ltmp404-.Ltmp403              @   Call between .Ltmp403 and .Ltmp404
	.uleb128 .Ltmp405-.Lfunc_begin8         @     jumps to .Ltmp405
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp406-.Lfunc_begin8         @ >> Call Site 3 <<
	.uleb128 .Ltmp407-.Ltmp406              @   Call between .Ltmp406 and .Ltmp407
	.uleb128 .Ltmp408-.Lfunc_begin8         @     jumps to .Ltmp408
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp407-.Lfunc_begin8         @ >> Call Site 4 <<
	.uleb128 .Ltmp409-.Ltmp407              @   Call between .Ltmp407 and .Ltmp409
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp409-.Lfunc_begin8         @ >> Call Site 5 <<
	.uleb128 .Ltmp410-.Ltmp409              @   Call between .Ltmp409 and .Ltmp410
	.uleb128 .Ltmp411-.Lfunc_begin8         @     jumps to .Ltmp411
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp410-.Lfunc_begin8         @ >> Call Site 6 <<
	.uleb128 .Lfunc_end26-.Ltmp410          @   Call between .Ltmp410 and .Lfunc_end26
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end8:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6futureIvE3getEv,"axG",%progbits,_ZNSt6futureIvE3getEv,comdat
	.weak	_ZNSt6futureIvE3getEv           @ -- Begin function _ZNSt6futureIvE3getEv
	.p2align	2
	.type	_ZNSt6futureIvE3getEv,%function
	.code	32                              @ @_ZNSt6futureIvE3getEv
_ZNSt6futureIvE3getEv:
.Lfunc_begin9:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r5, r0
	str	r0, [sp, #4]
.Ltmp412:
	bl	_ZNKSt14__basic_futureIvE13_M_get_resultEv
.Ltmp413:
@ %bb.1:
	ldr	r4, [r5, #4]
	mov	r0, #0
	str	r0, [r5]
	cmp	r4, #0
	str	r0, [r5, #4]
	beq	.LBB27_13
@ %bb.2:
	ldr	r5, .LCPI27_0
	add	r0, r4, #4
.LPC27_0:
	ldr	r5, [pc, r5]
	ldrb	r1, [r5]
	cmp	r1, #0
	beq	.LBB27_4
@ %bb.3:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB27_7
	b	.LBB27_13
.LBB27_4:
	dmb	ish
.LBB27_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB27_5
@ %bb.6:
	dmb	ish
	cmp	r1, #1
	bne	.LBB27_13
.LBB27_7:
	mov	r6, r4
	ldr	r0, [r6], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r5]
	cmp	r0, #0
	beq	.LBB27_10
@ %bb.8:
	ldr	r0, [r6]
	sub	r1, r0, #1
	str	r1, [r6]
	cmp	r0, #1
	bne	.LBB27_13
.LBB27_9:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	add	sp, sp, #8
	pop	{r4, r5, r6, lr}
	bx	r1
.LBB27_10:
	dmb	ish
.LBB27_11:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r6]
	sub	r1, r0, #1
	strex	r2, r1, [r6]
	cmp	r2, #0
	bne	.LBB27_11
@ %bb.12:
	dmb	ish
	cmp	r0, #1
	beq	.LBB27_9
.LBB27_13:
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}
.LBB27_14:
.Ltmp414:
	add	r0, sp, #4
	bl	_ZNSt14__basic_futureIvE6_ResetD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.15:
.LCPI27_0:
.Ltmp561:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC27_0+8)-.Ltmp561)
.Lfunc_end27:
	.size	_ZNSt6futureIvE3getEv, .Lfunc_end27-_ZNSt6futureIvE3getEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table27:
.Lexception9:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end9-.Lcst_begin9
.Lcst_begin9:
	.uleb128 .Ltmp412-.Lfunc_begin9         @ >> Call Site 1 <<
	.uleb128 .Ltmp413-.Ltmp412              @   Call between .Ltmp412 and .Ltmp413
	.uleb128 .Ltmp414-.Lfunc_begin9         @     jumps to .Ltmp414
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp413-.Lfunc_begin9         @ >> Call Site 2 <<
	.uleb128 .Lfunc_end27-.Ltmp413          @   Call between .Ltmp413 and .Lfunc_end27
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end9:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt14__basic_futureIvED2Ev,"axG",%progbits,_ZNSt14__basic_futureIvED2Ev,comdat
	.weak	_ZNSt14__basic_futureIvED2Ev    @ -- Begin function _ZNSt14__basic_futureIvED2Ev
	.p2align	2
	.type	_ZNSt14__basic_futureIvED2Ev,%function
	.code	32                              @ @_ZNSt14__basic_futureIvED2Ev
_ZNSt14__basic_futureIvED2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	ldr	r4, [r0, #4]
	cmp	r4, #0
	beq	.LBB28_3
@ %bb.1:
	ldr	r6, .LCPI28_0
	add	r1, r4, #4
.LPC28_0:
	ldr	r6, [pc, r6]
	ldrb	r2, [r6]
	cmp	r2, #0
	beq	.LBB28_4
@ %bb.2:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	cmp	r2, #1
	beq	.LBB28_7
.LBB28_3:
	pop	{r4, r5, r6, r7, r11, pc}
.LBB28_4:
	dmb	ish
.LBB28_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB28_5
@ %bb.6:
	dmb	ish
	cmp	r2, #1
	bne	.LBB28_3
.LBB28_7:
	mov	r7, r4
	mov	r5, r0
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB28_9
@ %bb.8:
	ldr	r1, [r7]
	sub	r0, r1, #1
	str	r0, [r7]
	b	.LBB28_12
.LBB28_9:
	dmb	ish
.LBB28_10:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r7]
	sub	r0, r1, #1
	strex	r2, r0, [r7]
	cmp	r2, #0
	bne	.LBB28_10
@ %bb.11:
	dmb	ish
.LBB28_12:
	mov	r0, r5
	cmp	r1, #1
	bne	.LBB28_3
@ %bb.13:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
	mov	r0, r5
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.14:
.LCPI28_0:
.Ltmp562:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC28_0+8)-.Ltmp562)
.Lfunc_end28:
	.size	_ZNSt14__basic_futureIvED2Ev, .Lfunc_end28-_ZNSt14__basic_futureIvED2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev,"axG",%progbits,_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev,comdat
	.weak	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev @ -- Begin function _ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev
	.p2align	2
	.type	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev,%function
	.code	32                              @ @_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev
_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev:
.Lfunc_begin10:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	mov	r4, r0
	mov	r0, #20
	bl	_Znwj
	mov	r5, r0
.Ltmp415:
	mov	r1, #0
	mov	r7, #0
	bl	_ZNSt7codecvtIwc11__mbstate_tEC2Ej
.Ltmp416:
@ %bb.1:
	movw	r6, #65535
	strh	r7, [r4, #24]
	movt	r6, #16
	strd	r6, r7, [r5, #12]
	ldr	r0, .LCPI29_0
.LPC29_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r5]
	ldr	r0, .LCPI29_1
.LPC29_1:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI29_2
	add	r0, r0, #12
.LPC29_2:
	ldr	r1, [pc, r1]
	str	r0, [r4, #8]
	mov	r0, r4
	add	r1, r1, #12
	str	r5, [r4]
	str	r1, [r4, #4]
	str	r7, [r4, #12]
	str	r7, [r4, #16]
	str	r7, [r4, #20]
	pop	{r4, r5, r6, r7, r11, pc}
.LBB29_2:
.Ltmp417:
	mov	r0, r5
	bl	_ZdlPv
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.3:
.LCPI29_0:
	.long	_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE-(.LPC29_0+8)
.LCPI29_1:
.Ltmp563:
	.long	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC29_1+8)-.Ltmp563)
.LCPI29_2:
.Ltmp564:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC29_2+8)-.Ltmp564)
.Lfunc_end29:
	.size	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev, .Lfunc_end29-_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEEC2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table29:
.Lexception10:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end10-.Lcst_begin10
.Lcst_begin10:
	.uleb128 .Lfunc_begin10-.Lfunc_begin10  @ >> Call Site 1 <<
	.uleb128 .Ltmp415-.Lfunc_begin10        @   Call between .Lfunc_begin10 and .Ltmp415
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp415-.Lfunc_begin10        @ >> Call Site 2 <<
	.uleb128 .Ltmp416-.Ltmp415              @   Call between .Ltmp415 and .Ltmp416
	.uleb128 .Ltmp417-.Lfunc_begin10        @     jumps to .Ltmp417
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp416-.Lfunc_begin10        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end29-.Ltmp416          @   Call between .Ltmp416 and .Lfunc_end29
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end10:
	.p2align	2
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
	ldr	r3, .LCPI30_0
	sub	r1, r2, #12
.LPC30_0:
	ldr	r3, [pc, r3]
	cmp	r1, r3
	bne	.LBB30_2
@ %bb.1:
	pop	{r4, pc}
.LBB30_2:
	ldr	r3, .LCPI30_1
	sub	r12, r2, #4
.LPC30_1:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB30_4
@ %bb.3:
	ldr	r3, [r12]
	sub	r4, r3, #1
	str	r4, [r12]
	b	.LBB30_7
.LBB30_4:
	dmb	ish
.LBB30_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r3, [r12]
	sub	r4, r3, #1
	strex	r2, r4, [r12]
	cmp	r2, #0
	bne	.LBB30_5
@ %bb.6:
	dmb	ish
.LBB30_7:
	cmp	r3, #0
	popgt	{r4, pc}
.LBB30_8:
	mov	r4, r0
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r4
	pop	{r4, pc}
	.p2align	2
@ %bb.9:
.LCPI30_0:
.Ltmp565:
	.long	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC30_0+8)-.Ltmp565)
.LCPI30_1:
.Ltmp566:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC30_1+8)-.Ltmp566)
.Lfunc_end30:
	.size	_ZNSbIwSt11char_traitsIwESaIwEED2Ev, .Lfunc_end30-_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev,"axG",%progbits,_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev,comdat
	.weak	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev @ -- Begin function _ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev
	.p2align	2
	.type	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev,%function
	.code	32                              @ @_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev
_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r2, [r0, #8]
	ldr	r3, .LCPI31_0
	sub	r1, r2, #12
.LPC31_0:
	ldr	r3, [pc, r3]
	cmp	r1, r3
	bne	.LBB31_4
.LBB31_1:
	ldr	r2, [r0, #4]
	ldr	r3, .LCPI31_2
	sub	r1, r2, #12
.LPC31_2:
	ldr	r3, [pc, r3]
	cmp	r1, r3
	bne	.LBB31_6
.LBB31_2:
	ldr	r1, [r0]
	cmp	r1, #0
	popeq	{r4, pc}
.LBB31_3:
	ldr	r2, [r1]
	mov	r4, r0
	mov	r0, r1
	ldr	r2, [r2, #4]
	blx	r2
	mov	r0, r4
	pop	{r4, pc}
.LBB31_4:
	ldr	r3, .LCPI31_1
	sub	r12, r2, #4
.LPC31_1:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB31_8
@ %bb.5:
	ldr	r3, [r12]
	sub	r4, r3, #1
	str	r4, [r12]
	b	.LBB31_11
.LBB31_6:
	ldr	r3, .LCPI31_3
	sub	r12, r2, #4
.LPC31_3:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB31_13
@ %bb.7:
	ldr	r3, [r12]
	sub	r4, r3, #1
	str	r4, [r12]
	b	.LBB31_16
.LBB31_8:
	dmb	ish
.LBB31_9:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r3, [r12]
	sub	r4, r3, #1
	strex	r2, r4, [r12]
	cmp	r2, #0
	bne	.LBB31_9
@ %bb.10:
	dmb	ish
.LBB31_11:
	cmp	r3, #0
	bgt	.LBB31_1
@ %bb.12:
	mov	r4, r0
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r4
	b	.LBB31_1
.LBB31_13:
	dmb	ish
.LBB31_14:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r3, [r12]
	sub	r4, r3, #1
	strex	r2, r4, [r12]
	cmp	r2, #0
	bne	.LBB31_14
@ %bb.15:
	dmb	ish
.LBB31_16:
	cmp	r3, #0
	bgt	.LBB31_2
@ %bb.17:
	mov	r4, r0
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r4
	b	.LBB31_2
	.p2align	2
@ %bb.18:
.LCPI31_0:
.Ltmp567:
	.long	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC31_0+8)-.Ltmp567)
.LCPI31_1:
.Ltmp568:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC31_1+8)-.Ltmp568)
.LCPI31_2:
.Ltmp569:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC31_2+8)-.Ltmp569)
.LCPI31_3:
.Ltmp570:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC31_3+8)-.Ltmp570)
.Lfunc_end31:
	.size	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev, .Lfunc_end31-_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEED2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZN3CatD0Ev,"axG",%progbits,_ZN3CatD0Ev,comdat
	.weak	_ZN3CatD0Ev                     @ -- Begin function _ZN3CatD0Ev
	.p2align	2
	.type	_ZN3CatD0Ev,%function
	.code	32                              @ @_ZN3CatD0Ev
_ZN3CatD0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt3_V214error_categoryD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end32:
	.size	_ZN3CatD0Ev, .Lfunc_end32-_ZN3CatD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNK3Cat4nameEv,"axG",%progbits,_ZNK3Cat4nameEv,comdat
	.weak	_ZNK3Cat4nameEv                 @ -- Begin function _ZNK3Cat4nameEv
	.p2align	2
	.type	_ZNK3Cat4nameEv,%function
	.code	32                              @ @_ZNK3Cat4nameEv
_ZNK3Cat4nameEv:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI33_0
.LPC33_0:
	add	r0, pc, r0
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI33_0:
	.long	.L.str.54-(.LPC33_0+8)
.Lfunc_end33:
	.size	_ZNK3Cat4nameEv, .Lfunc_end33-_ZNK3Cat4nameEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNK3Cat7messageEi,"axG",%progbits,_ZNK3Cat7messageEi,comdat
	.weak	_ZNK3Cat7messageEi              @ -- Begin function _ZNK3Cat7messageEi
	.p2align	2
	.type	_ZNK3Cat7messageEi,%function
	.code	32                              @ @_ZNK3Cat7messageEi
_ZNK3Cat7messageEi:
.Lfunc_begin11:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	add	r5, sp, #4
	mov	r4, r0
	mov	r1, r2
	mov	r0, r5
	bl	_ZSt9to_stringi
.Ltmp418:
	ldr	r2, .LCPI34_0
	mov	r0, r5
	mov	r1, #0
	mov	r3, #5
.LPC34_0:
	add	r2, pc, r2
	bl	_ZNSs6insertEjPKcj
.Ltmp419:
@ %bb.1:
	ldr	r1, [r0]
	ldr	r2, .LCPI34_1
.LPC34_1:
	ldr	r2, [pc, r2]
	str	r1, [r4]
	add	r3, r2, #12
	str	r3, [r0]
	ldr	r1, [sp, #4]
	sub	r0, r1, #12
	cmp	r0, r2
	bne	.LBB34_3
.LBB34_2:
	add	sp, sp, #8
	pop	{r4, r5, r11, pc}
.LBB34_3:
	ldr	r2, .LCPI34_2
	sub	r1, r1, #4
.LPC34_2:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB34_5
@ %bb.4:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB34_8
.LBB34_5:
	dmb	ish
.LBB34_6:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r5, r3, [r1]
	cmp	r5, #0
	bne	.LBB34_6
@ %bb.7:
	dmb	ish
.LBB34_8:
	cmp	r2, #0
	bgt	.LBB34_2
@ %bb.9:
	bl	_ZdlPv
	add	sp, sp, #8
	pop	{r4, r5, r11, pc}
.LBB34_10:
.Ltmp420:
	add	r0, sp, #4
	bl	_ZNSsD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.11:
.LCPI34_0:
	.long	.L.str.55-(.LPC34_0+8)
.LCPI34_1:
.Ltmp571:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC34_1+8)-.Ltmp571)
.LCPI34_2:
.Ltmp572:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC34_2+8)-.Ltmp572)
.Lfunc_end34:
	.size	_ZNK3Cat7messageEi, .Lfunc_end34-_ZNK3Cat7messageEi
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table34:
.Lexception11:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end11-.Lcst_begin11
.Lcst_begin11:
	.uleb128 .Lfunc_begin11-.Lfunc_begin11  @ >> Call Site 1 <<
	.uleb128 .Ltmp418-.Lfunc_begin11        @   Call between .Lfunc_begin11 and .Ltmp418
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp418-.Lfunc_begin11        @ >> Call Site 2 <<
	.uleb128 .Ltmp419-.Ltmp418              @   Call between .Ltmp418 and .Ltmp419
	.uleb128 .Ltmp420-.Lfunc_begin11        @     jumps to .Ltmp420
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp419-.Lfunc_begin11        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end34-.Ltmp419          @   Call between .Ltmp419 and .Lfunc_end34
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end11:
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
	bhs	.LBB35_12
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
	bls	.LBB35_3
@ %bb.2:
	add	r0, r6, #29
	bfc	r0, #12, #20
	sub	r0, r6, r0
	add	r6, r0, #4096
	cmn	r6, #-1073741820
	mvnhs	r6, #-1073741821
.LBB35_3:
	add	r0, r6, #13
	cmn	r0, #1
	ble	.LBB35_10
@ %bb.4:
	bl	_Znwj
	mov	r7, #0
	cmp	r4, #0
	strd	r6, r7, [r0, #4]
	beq	.LBB35_8
@ %bb.5:
	add	r1, r5, #12
	add	r2, r0, #12
	cmp	r4, #1
	bne	.LBB35_7
@ %bb.6:
	ldrb	r1, [r1]
	strb	r1, [r2]
	b	.LBB35_8
.LBB35_7:
	mov	r5, r0
	mov	r0, r2
	mov	r2, r4
	bl	memcpy
	mov	r0, r5
.LBB35_8:
	ldr	r1, .LCPI35_0
.LPC35_0:
	ldr	r1, [pc, r1]
	cmp	r0, r1
	bne	.LBB35_11
@ %bb.9:
	add	r0, r0, #12
	pop	{r4, r5, r6, r7, r11, pc}
.LBB35_10:
	bl	_ZSt17__throw_bad_allocv
.LBB35_11:
	add	r2, r0, r4
	mov	r1, #0
	str	r4, [r0]
	str	r1, [r0, #8]
	strb	r1, [r2, #12]
	add	r0, r0, #12
	pop	{r4, r5, r6, r7, r11, pc}
.LBB35_12:
	ldr	r0, .LCPI35_1
.LPC35_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.13:
.LCPI35_0:
.Ltmp573:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC35_0+8)-.Ltmp573)
.LCPI35_1:
	.long	.L.str.31-(.LPC35_1+8)
.Lfunc_end35:
	.size	_ZNSs4_Rep8_M_cloneERKSaIcEj, .Lfunc_end35-_ZNSs4_Rep8_M_cloneERKSaIcEj
	.fnend
                                        @ -- End function
	.section	.text._ZNSs6insertEjPKcj,"axG",%progbits,_ZNSs6insertEjPKcj,comdat
	.weak	_ZNSs6insertEjPKcj              @ -- Begin function _ZNSs6insertEjPKcj
	.p2align	2
	.type	_ZNSs6insertEjPKcj,%function
	.code	32                              @ @_ZNSs6insertEjPKcj
_ZNSs6insertEjPKcj:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r3
	mov	r6, r1
	ldr	r3, [r0, #-12]
	cmp	r3, r1
	blo	.LBB36_30
@ %bb.1:
	mvn	r1, #-1073741821
	sub	r1, r1, r3
	cmp	r1, r5
	blo	.LBB36_31
@ %bb.2:
	mov	r7, r2
	cmp	r0, r2
	bhi	.LBB36_6
@ %bb.3:
	add	r1, r0, r3
	cmp	r1, r7
	blo	.LBB36_6
@ %bb.4:
	ldr	r1, .LCPI36_0
.LPC36_0:
	ldr	r1, [pc, r1]
	ldrb	r1, [r1]
	cmp	r1, #0
	beq	.LBB36_14
@ %bb.5:
	ldr	r0, [r0, #-4]
	cmp	r0, #1
	blt	.LBB36_15
.LBB36_6:
	mov	r0, r4
	mov	r1, r6
	mov	r2, #0
	mov	r3, r5
	bl	_ZNSs9_M_mutateEjjj
	cmp	r5, #0
	beq	.LBB36_13
@ %bb.7:
	ldr	r0, [r4]
	cmp	r5, #1
	add	r0, r0, r6
	bne	.LBB36_10
@ %bb.8:
	ldrb	r1, [r7]
.LBB36_9:
	strb	r1, [r0]
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.LBB36_10:
	mov	r1, r7
.LBB36_11:
	mov	r2, r5
.LBB36_12:
	bl	memcpy
.LBB36_13:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.LBB36_14:
	ldr	r0, [r0, #-4]
	dmb	ish
	cmp	r0, #1
	bge	.LBB36_6
.LBB36_15:
	mov	r0, r4
	mov	r1, r6
	mov	r2, #0
	mov	r3, r5
	ldr	r8, [r4]
	bl	_ZNSs9_M_mutateEjjj
	ldr	r1, [r4]
	sub	r3, r7, r8
	add	r0, r1, r6
	add	r1, r1, r3
	add	r2, r1, r5
	cmp	r2, r0
	bls	.LBB36_20
@ %bb.16:
	cmp	r3, r6
	bge	.LBB36_22
@ %bb.17:
	subs	r6, r0, r1
	beq	.LBB36_26
@ %bb.18:
	cmp	r6, #1
	bne	.LBB36_25
@ %bb.19:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB36_26
.LBB36_20:
	cmp	r5, #0
	beq	.LBB36_13
@ %bb.21:
	cmp	r5, #1
	beq	.LBB36_28
	b	.LBB36_11
.LBB36_22:
	cmp	r5, #0
	beq	.LBB36_13
@ %bb.23:
	cmp	r5, #1
	bne	.LBB36_29
@ %bb.24:
	ldrb	r1, [r2]
	b	.LBB36_9
.LBB36_25:
	mov	r2, r6
	mov	r7, r0
	bl	memcpy
	mov	r0, r7
.LBB36_26:
	subs	r2, r5, r6
	beq	.LBB36_13
@ %bb.27:
	add	r1, r0, r5
	add	r0, r0, r6
	cmp	r2, #1
	bne	.LBB36_12
.LBB36_28:
	ldrb	r1, [r1]
	b	.LBB36_9
.LBB36_29:
	mov	r1, r2
	b	.LBB36_11
.LBB36_30:
	ldr	r0, .LCPI36_1
	mov	r2, r6
	ldr	r1, .LCPI36_2
.LPC36_1:
	add	r0, pc, r0
.LPC36_2:
	add	r1, pc, r1
	bl	_ZSt24__throw_out_of_range_fmtPKcz
.LBB36_31:
	ldr	r0, .LCPI36_3
.LPC36_3:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.32:
.LCPI36_0:
.Ltmp574:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC36_0+8)-.Ltmp574)
.LCPI36_1:
	.long	.L.str.34-(.LPC36_1+8)
.LCPI36_2:
	.long	.L.str.33-(.LPC36_2+8)
.LCPI36_3:
	.long	.L.str.33-(.LPC36_3+8)
.Lfunc_end36:
	.size	_ZNSs6insertEjPKcj, .Lfunc_end36-_ZNSs6insertEjPKcj
	.fnend
                                        @ -- End function
	.section	.text._ZNSs9_M_mutateEjjj,"axG",%progbits,_ZNSs9_M_mutateEjjj,comdat
	.weak	_ZNSs9_M_mutateEjjj             @ -- Begin function _ZNSs9_M_mutateEjjj
	.p2align	2
	.type	_ZNSs9_M_mutateEjjj,%function
	.code	32                              @ @_ZNSs9_M_mutateEjjj
_ZNSs9_M_mutateEjjj:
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
	str	r0, [sp, #8]                    @ 4-byte Spill
	sub	r0, r3, r2
	add	r7, r0, r8
	cmp	r7, r9
	bhi	.LBB37_4
@ %bb.1:
	ldr	r0, .LCPI37_0
.LPC37_0:
	ldr	r0, [pc, r0]
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.LBB37_19
@ %bb.2:
	ldr	r0, [r6, #-4]
	cmp	r0, #1
	blt	.LBB37_20
.LBB37_3:
	ldr	r6, [r4]
.LBB37_4:
	cmn	r7, #-1073741821
	str	r4, [sp, #4]                    @ 4-byte Spill
	bhs	.LBB37_35
@ %bb.5:
	ldr	r0, [r6, #-8]
	mov	r4, r7
	movw	r1, #4068
	cmp	r7, r0, lsl #1
	lsllo	r4, r0, #1
	cmp	r7, r0
	movls	r4, r7
	cmp	r4, r1
	cmphs	r4, r0
	bls	.LBB37_7
@ %bb.6:
	add	r0, r4, #29
	bfc	r0, #12, #20
	sub	r0, r4, r0
	add	r4, r0, #4096
	cmn	r4, #-1073741820
	mvnhs	r4, #-1073741821
.LBB37_7:
	add	r0, r4, #13
	cmn	r0, #1
	ble	.LBB37_27
@ %bb.8:
	bl	_Znwj
	mov	r9, r0
	mov	r1, #0
	str	r4, [r9, #4]
	cmp	r5, #0
	ldr	r4, [sp, #4]                    @ 4-byte Reload
	str	r1, [r9, #8]
	beq	.LBB37_12
@ %bb.9:
	add	r0, r9, #12
	cmp	r5, #1
	bne	.LBB37_11
@ %bb.10:
	ldrb	r1, [r6]
	strb	r1, [r0]
	b	.LBB37_12
.LBB37_11:
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
.LBB37_12:
	ldr	r2, [sp, #8]                    @ 4-byte Reload
	cmp	r8, r10
	cmpne	r2, #0
	bne	.LBB37_17
.LBB37_13:
	ldr	r1, .LCPI37_1
	sub	r0, r6, #12
.LPC37_1:
	ldr	r1, [pc, r1]
	cmp	r0, r1
	bne	.LBB37_28
.LBB37_14:
	add	r0, r9, #12
	str	r0, [r4]
.LBB37_15:
	ldr	r0, [r4]
	ldr	r2, .LCPI37_3
	sub	r1, r0, #12
.LPC37_3:
	ldr	r2, [pc, r2]
	cmp	r1, r2
	bne	.LBB37_26
@ %bb.16:
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB37_17:
	add	r0, r6, r5
	ldr	r3, [sp]                        @ 4-byte Reload
	add	r1, r0, r11
	add	r0, r9, r5
	add	r0, r0, r3
	cmp	r2, #1
	add	r0, r0, #12
	bne	.LBB37_24
@ %bb.18:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB37_13
.LBB37_19:
	ldr	r0, [r6, #-4]
	dmb	ish
	cmp	r0, #1
	bge	.LBB37_3
.LBB37_20:
	ldr	r2, [sp]                        @ 4-byte Reload
	cmp	r2, r11
	beq	.LBB37_15
@ %bb.21:
	cmp	r8, r10
	ldrne	r0, [sp, #8]                    @ 4-byte Reload
	cmpne	r0, #0
	beq	.LBB37_15
@ %bb.22:
	ldr	r0, [r4]
	add	r0, r0, r5
	add	r1, r0, r11
	add	r0, r0, r2
	ldr	r2, [sp, #8]                    @ 4-byte Reload
	cmp	r2, #1
	bne	.LBB37_25
@ %bb.23:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB37_15
.LBB37_24:
	bl	memcpy
	b	.LBB37_13
.LBB37_25:
	bl	memmove
	b	.LBB37_15
.LBB37_26:
	mov	r1, #0
	str	r7, [r0, #-12]
	str	r1, [r0, #-4]
	strb	r1, [r0, r7]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB37_27:
	bl	_ZSt17__throw_bad_allocv
.LBB37_28:
	ldr	r2, .LCPI37_2
	sub	r1, r6, #4
.LPC37_2:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB37_30
@ %bb.29:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB37_33
.LBB37_30:
	dmb	ish
.LBB37_31:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r6, r3, [r1]
	cmp	r6, #0
	bne	.LBB37_31
@ %bb.32:
	dmb	ish
.LBB37_33:
	cmp	r2, #0
	bgt	.LBB37_14
@ %bb.34:
	bl	_ZdlPv
	b	.LBB37_14
.LBB37_35:
	ldr	r0, .LCPI37_4
.LPC37_4:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.36:
.LCPI37_0:
.Ltmp575:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC37_0+8)-.Ltmp575)
.LCPI37_1:
.Ltmp576:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC37_1+8)-.Ltmp576)
.LCPI37_2:
.Ltmp577:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC37_2+8)-.Ltmp577)
.LCPI37_3:
.Ltmp578:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC37_3+8)-.Ltmp578)
.LCPI37_4:
	.long	.L.str.31-(.LPC37_4+8)
.Lfunc_end37:
	.size	_ZNSs9_M_mutateEjjj, .Lfunc_end37-_ZNSs9_M_mutateEjjj
	.fnend
                                        @ -- End function
	.section	.text._ZNSs6appendEPKcj,"axG",%progbits,_ZNSs6appendEPKcj,comdat
	.weak	_ZNSs6appendEPKcj               @ -- Begin function _ZNSs6appendEPKcj
	.p2align	2
	.type	_ZNSs6appendEPKcj,%function
	.code	32                              @ @_ZNSs6appendEPKcj
_ZNSs6appendEPKcj:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r0
	cmp	r2, #0
	beq	.LBB38_29
@ %bb.1:
	ldr	r0, [r4]
	mov	r5, r2
	mvn	r3, #-1073741821
	ldr	r2, [r0, #-12]
	sub	r3, r3, r2
	cmp	r3, r5
	blo	.LBB38_45
@ %bb.2:
	add	r6, r2, r5
	ldr	r2, [r0, #-8]
	cmp	r6, r2
	bhi	.LBB38_6
@ %bb.3:
	ldr	r2, .LCPI38_0
.LPC38_0:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB38_5
@ %bb.4:
	ldr	r2, [r0, #-4]
	cmp	r2, #1
	bge	.LBB38_6
	b	.LBB38_25
.LBB38_5:
	ldr	r2, [r0, #-4]
	dmb	ish
	ldr	r0, [r4]
	cmp	r2, #1
	blt	.LBB38_25
.LBB38_6:
	cmp	r0, r1
	bhi	.LBB38_8
@ %bb.7:
	ldr	r2, [r0, #-12]
	add	r3, r0, r2
	cmp	r3, r1
	bhs	.LBB38_14
.LBB38_8:
	ldr	r2, [r0, #-8]
	cmp	r2, r6
	bhs	.LBB38_10
@ %bb.9:
	mov	r7, r1
	mov	r2, r6
	b	.LBB38_12
.LBB38_10:
	ldr	r3, .LCPI38_3
	mov	r7, r1
.LPC38_3:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB38_16
@ %bb.11:
	ldr	r1, [r0, #-4]
	cmp	r1, #1
	blt	.LBB38_17
.LBB38_12:
	ldr	r1, [r0, #-12]!
	sub	r2, r2, r1
	add	r1, sp, #6
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEj
	ldr	r3, [r4]
	ldr	r1, .LCPI38_1
	sub	r2, r3, #12
.LPC38_1:
	ldr	r1, [pc, r1]
	cmp	r2, r1
	mov	r1, r7
	bne	.LBB38_31
.LBB38_13:
	str	r0, [r4]
	b	.LBB38_25
.LBB38_14:
	sub	r7, r1, r0
	ldr	r1, [r0, #-8]
	cmp	r1, r6
	bhs	.LBB38_18
@ %bb.15:
	mov	r1, r6
	b	.LBB38_22
.LBB38_16:
	ldr	r1, [r0, #-4]
	dmb	ish
	ldr	r0, [r4]
	cmp	r1, #1
	bge	.LBB38_12
.LBB38_17:
	mov	r1, r7
	b	.LBB38_25
.LBB38_18:
	ldr	r2, .LCPI38_4
.LPC38_4:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB38_20
@ %bb.19:
	ldr	r2, [r0, #-4]
	cmp	r2, #1
	bge	.LBB38_21
	b	.LBB38_24
.LBB38_20:
	ldr	r2, [r0, #-4]
	dmb	ish
	ldr	r0, [r4]
	cmp	r2, #1
	blt	.LBB38_24
.LBB38_21:
	ldr	r2, [r0, #-12]
.LBB38_22:
	sub	r2, r1, r2
	sub	r0, r0, #12
	add	r1, sp, #7
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEj
	ldr	r2, [r4]
	ldr	r3, .LCPI38_5
	sub	r1, r2, #12
.LPC38_5:
	ldr	r3, [pc, r3]
	cmp	r1, r3
	bne	.LBB38_38
.LBB38_23:
	str	r0, [r4]
.LBB38_24:
	add	r1, r0, r7
.LBB38_25:
	ldr	r2, [r0, #-12]
	cmp	r5, #1
	add	r0, r0, r2
	bne	.LBB38_27
@ %bb.26:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB38_28
.LBB38_27:
	mov	r2, r5
	bl	memcpy
.LBB38_28:
	ldr	r0, [r4]
	ldr	r2, .LCPI38_7
	sub	r1, r0, #12
.LPC38_7:
	ldr	r2, [pc, r2]
	cmp	r1, r2
	bne	.LBB38_30
.LBB38_29:
	mov	r0, r4
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}
.LBB38_30:
	mov	r1, #0
	str	r6, [r0, #-12]
	str	r1, [r0, #-4]
	strb	r1, [r0, r6]
	b	.LBB38_29
.LBB38_31:
	ldr	r7, .LCPI38_2
	sub	r12, r3, #4
.LPC38_2:
	ldr	r7, [pc, r7]
	ldrb	r7, [r7]
	cmp	r7, #0
	beq	.LBB38_33
@ %bb.32:
	ldr	lr, [r12]
	sub	r3, lr, #1
	str	r3, [r12]
	b	.LBB38_36
.LBB38_33:
	dmb	ish
.LBB38_34:                              @ =>This Inner Loop Header: Depth=1
	ldrex	lr, [r12]
	sub	r3, lr, #1
	strex	r7, r3, [r12]
	cmp	r7, #0
	bne	.LBB38_34
@ %bb.35:
	dmb	ish
.LBB38_36:
	cmp	lr, #0
	bgt	.LBB38_13
@ %bb.37:
	mov	r8, r0
	mov	r0, r2
	mov	r7, r1
	bl	_ZdlPv
	mov	r1, r7
	mov	r0, r8
	b	.LBB38_13
.LBB38_38:
	sub	r12, r2, #4
	ldr	r2, .LCPI38_6
	mov	r8, r0
.LPC38_6:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB38_40
@ %bb.39:
	ldr	r2, [r12]
	sub	r3, r2, #1
	str	r3, [r12]
	b	.LBB38_43
.LBB38_40:
	dmb	ish
.LBB38_41:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r12]
	sub	r3, r2, #1
	strex	r0, r3, [r12]
	cmp	r0, #0
	bne	.LBB38_41
@ %bb.42:
	dmb	ish
.LBB38_43:
	cmp	r2, #0
	mov	r0, r8
	bgt	.LBB38_23
@ %bb.44:
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r8
	b	.LBB38_23
.LBB38_45:
	ldr	r0, .LCPI38_8
.LPC38_8:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.46:
.LCPI38_0:
.Ltmp579:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC38_0+8)-.Ltmp579)
.LCPI38_1:
.Ltmp580:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC38_1+8)-.Ltmp580)
.LCPI38_2:
.Ltmp581:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC38_2+8)-.Ltmp581)
.LCPI38_3:
.Ltmp582:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC38_3+8)-.Ltmp582)
.LCPI38_4:
.Ltmp583:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC38_4+8)-.Ltmp583)
.LCPI38_5:
.Ltmp584:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC38_5+8)-.Ltmp584)
.LCPI38_6:
.Ltmp585:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC38_6+8)-.Ltmp585)
.LCPI38_7:
.Ltmp586:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC38_7+8)-.Ltmp586)
.LCPI38_8:
	.long	.L.str.35-(.LPC38_8+8)
.Lfunc_end38:
	.size	_ZNSs6appendEPKcj, .Lfunc_end38-_ZNSs6appendEPKcj
	.fnend
                                        @ -- End function
	.section	.text._ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_jPKS2_St9__va_listEjS5_z,"axG",%progbits,_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_jPKS2_St9__va_listEjS5_z,comdat
	.weak	_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_jPKS2_St9__va_listEjS5_z @ -- Begin function _ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_jPKS2_St9__va_listEjS5_z
	.p2align	2
	.type	_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_jPKS2_St9__va_listEjS5_z,%function
	.code	32                              @ @_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_jPKS2_St9__va_listEjS5_z
_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_jPKS2_St9__va_listEjS5_z:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	.setfp	r11, sp, #24
	add	r11, sp, #24
	.pad	#8
	sub	sp, sp, #8
	mov	r8, r0
	add	r0, r2, #7
	bic	r0, r0, #7
	mov	r5, r3
	sub	r6, sp, r0
	mov	r7, r1
	mov	sp, r6
	add	r3, r11, #8
	mov	r1, r2
	mov	r0, r6
	mov	r2, r5
	str	r3, [r11, #-32]
	blx	r7
	ldr	r9, .LCPI39_0
	cmp	r0, #0
.LPC39_0:
	ldr	r9, [pc, r9]
	beq	.LBB39_6
@ %bb.1:
	mov	r5, r0
	cmn	r0, #-1073741821
	bhs	.LBB39_10
@ %bb.2:
	movw	r0, #4068
	cmp	r5, r0
	mov	r7, r5
	blo	.LBB39_4
@ %bb.3:
	add	r0, r5, #29
	bfc	r0, #12, #20
	sub	r0, r5, r0
	add	r7, r0, #4096
	cmn	r7, #-1073741820
	mvnhs	r7, #-1073741821
.LBB39_4:
	add	r0, r7, #13
	bl	_Znwj
	mov	r4, r0
	mov	r1, #0
	str	r7, [r4, #4]
	add	r7, r0, #12
	cmp	r5, #1
	str	r1, [r4, #8]
	bne	.LBB39_7
@ %bb.5:
	ldrb	r0, [r6]
	strb	r0, [r7]
	cmp	r4, r9
	beq	.LBB39_8
	b	.LBB39_9
.LBB39_6:
	add	r7, r9, #12
	b	.LBB39_8
.LBB39_7:
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
	cmp	r4, r9
	bne	.LBB39_9
.LBB39_8:
	str	r7, [r8]
	sub	sp, r11, #24
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB39_9:
	mov	r0, #0
	str	r5, [r4]
	str	r0, [r4, #8]
	strb	r0, [r7, r5]
	b	.LBB39_8
.LBB39_10:
	ldr	r0, .LCPI39_1
.LPC39_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.11:
.LCPI39_0:
.Ltmp587:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC39_0+8)-.Ltmp587)
.LCPI39_1:
	.long	.L.str.31-(.LPC39_1+8)
.Lfunc_end39:
	.size	_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_jPKS2_St9__va_listEjS5_z, .Lfunc_end39-_ZN9__gnu_cxx12__to_xstringISscEET_PFiPT0_jPKS2_St9__va_listEjS5_z
	.fnend
                                        @ -- End function
	.section	.text._ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsj,"axG",%progbits,_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsj,comdat
	.weak	_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsj @ -- Begin function _ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsj
	.p2align	2
	.type	_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsj,%function
	.code	32                              @ @_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsj
_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsj:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r0
	cmp	r2, #0
	beq	.LBB40_29
@ %bb.1:
	ldr	r0, [r4]
	mov	r5, r2
	mvn	r3, #-536870911
	ldr	r2, [r0, #-12]
	sub	r3, r3, r2
	cmp	r3, r5
	blo	.LBB40_45
@ %bb.2:
	add	r6, r2, r5
	ldr	r2, [r0, #-8]
	ldr	r9, .LCPI40_0
	cmp	r6, r2
.LPC40_0:
	add	r9, pc, r9
	bhi	.LBB40_6
@ %bb.3:
	ldr	r2, .LCPI40_1
.LPC40_1:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB40_5
@ %bb.4:
	ldr	r2, [r0, #-4]
	cmp	r2, #1
	bge	.LBB40_6
	b	.LBB40_25
.LBB40_5:
	ldr	r2, [r0, #-4]
	dmb	ish
	ldr	r0, [r4]
	cmp	r2, #1
	blt	.LBB40_25
.LBB40_6:
	cmp	r0, r1
	bhi	.LBB40_8
@ %bb.7:
	ldr	r2, [r0, #-12]
	add	r3, r0, r2, lsl #1
	cmp	r3, r1
	bhs	.LBB40_14
.LBB40_8:
	ldr	r2, [r0, #-8]
	cmp	r2, r6
	bhs	.LBB40_10
@ %bb.9:
	mov	r7, r1
	mov	r2, r6
	b	.LBB40_12
.LBB40_10:
	ldr	r3, .LCPI40_3
	mov	r7, r1
.LPC40_3:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB40_16
@ %bb.11:
	ldr	r1, [r0, #-4]
	cmp	r1, #1
	blt	.LBB40_17
.LBB40_12:
	ldr	r1, [r0, #-12]!
	sub	r2, r2, r1
	add	r1, sp, #6
	bl	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j
	ldr	r3, [r4]
	mov	r1, r7
	sub	r2, r3, #12
	cmp	r2, r9
	bne	.LBB40_31
.LBB40_13:
	str	r0, [r4]
	b	.LBB40_25
.LBB40_14:
	sub	r8, r1, r0
	ldr	r1, [r0, #-8]
	cmp	r1, r6
	bhs	.LBB40_18
@ %bb.15:
	mov	r1, r6
	b	.LBB40_22
.LBB40_16:
	ldr	r1, [r0, #-4]
	dmb	ish
	ldr	r0, [r4]
	cmp	r1, #1
	bge	.LBB40_12
.LBB40_17:
	mov	r1, r7
	b	.LBB40_25
.LBB40_18:
	ldr	r2, .LCPI40_4
.LPC40_4:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB40_20
@ %bb.19:
	ldr	r2, [r0, #-4]
	cmp	r2, #1
	bge	.LBB40_21
	b	.LBB40_24
.LBB40_20:
	ldr	r2, [r0, #-4]
	dmb	ish
	ldr	r0, [r4]
	cmp	r2, #1
	blt	.LBB40_24
.LBB40_21:
	ldr	r2, [r0, #-12]
.LBB40_22:
	sub	r2, r1, r2
	sub	r0, r0, #12
	add	r1, sp, #7
	bl	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j
	ldr	r2, [r4]
	sub	r1, r2, #12
	cmp	r1, r9
	bne	.LBB40_38
.LBB40_23:
	str	r0, [r4]
.LBB40_24:
	add	r1, r0, r8
.LBB40_25:
	ldr	r2, [r0, #-12]
	cmp	r5, #1
	add	r3, r0, r2, lsl #1
	bne	.LBB40_27
@ %bb.26:
	ldrh	r1, [r1]
	strh	r1, [r3]
	b	.LBB40_28
.LBB40_27:
	lsl	r2, r5, #1
	mov	r0, r3
	bl	memcpy
	ldr	r0, [r4]
.LBB40_28:
	sub	r1, r0, #12
	cmp	r1, r9
	bne	.LBB40_30
.LBB40_29:
	mov	r0, r4
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.LBB40_30:
	mov	r1, #0
	str	r6, [r0, #-12]
	str	r1, [r0, #-4]
	add	r0, r0, r6, lsl #1
	strh	r1, [r0]
	b	.LBB40_29
.LBB40_31:
	ldr	r7, .LCPI40_2
	sub	r12, r3, #4
.LPC40_2:
	ldr	r7, [pc, r7]
	ldrb	r7, [r7]
	cmp	r7, #0
	beq	.LBB40_33
@ %bb.32:
	ldr	lr, [r12]
	sub	r3, lr, #1
	str	r3, [r12]
	b	.LBB40_36
.LBB40_33:
	dmb	ish
.LBB40_34:                              @ =>This Inner Loop Header: Depth=1
	ldrex	lr, [r12]
	sub	r3, lr, #1
	strex	r7, r3, [r12]
	cmp	r7, #0
	bne	.LBB40_34
@ %bb.35:
	dmb	ish
.LBB40_36:
	cmp	lr, #0
	bgt	.LBB40_13
@ %bb.37:
	mov	r8, r0
	mov	r0, r2
	mov	r7, r1
	bl	_ZdlPv
	mov	r1, r7
	mov	r0, r8
	b	.LBB40_13
.LBB40_38:
	mov	r10, r0
	sub	r0, r2, #4
	ldr	r2, .LCPI40_5
.LPC40_5:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB40_40
@ %bb.39:
	ldr	r2, [r0]
	sub	r3, r2, #1
	str	r3, [r0]
	b	.LBB40_43
.LBB40_40:
	dmb	ish
.LBB40_41:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r0]
	sub	r3, r2, #1
	strex	r7, r3, [r0]
	cmp	r7, #0
	bne	.LBB40_41
@ %bb.42:
	dmb	ish
.LBB40_43:
	cmp	r2, #0
	mov	r0, r10
	bgt	.LBB40_23
@ %bb.44:
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r10
	b	.LBB40_23
.LBB40_45:
	ldr	r0, .LCPI40_6
.LPC40_6:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.46:
.LCPI40_0:
	.long	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE-(.LPC40_0+8)
.LCPI40_1:
.Ltmp588:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC40_1+8)-.Ltmp588)
.LCPI40_2:
.Ltmp589:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC40_2+8)-.Ltmp589)
.LCPI40_3:
.Ltmp590:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC40_3+8)-.Ltmp590)
.LCPI40_4:
.Ltmp591:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC40_4+8)-.Ltmp591)
.LCPI40_5:
.Ltmp592:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC40_5+8)-.Ltmp592)
.LCPI40_6:
	.long	.L.str.35-(.LPC40_6+8)
.Lfunc_end40:
	.size	_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsj, .Lfunc_end40-_ZNSbIDsSt11char_traitsIDsESaIDsEE6appendEPKDsj
	.fnend
                                        @ -- End function
	.section	.text._ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j,"axG",%progbits,_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j,comdat
	.weak	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j @ -- Begin function _ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j
	.p2align	2
	.type	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j,%function
	.code	32                              @ @_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j
_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	ldr	r5, [r0]
	mov	r4, r0
	add	r0, r5, r2
	cmn	r0, #-536870911
	bhs	.LBB41_12
@ %bb.1:
	ldr	r1, [r4, #4]
	mov	r6, r0
	cmp	r0, r1, lsl #1
	lsllo	r6, r1, #1
	cmp	r0, r1
	movls	r6, r0
	cmp	r6, r1
	movhi	r1, #30
	lsl	r0, r6, #1
	addhi	r1, r1, r6, lsl #1
	cmphi	r1, #4096
	bls	.LBB41_3
@ %bb.2:
	movw	r0, #4094
	and	r0, r1, r0
	rsb	r0, r0, #4096
	add	r6, r6, r0, lsr #1
	cmn	r6, #-536870910
	mvnhs	r6, #-536870911
	lsl	r0, r6, #1
.LBB41_3:
	add	r0, r0, #14
	cmn	r0, #1
	ble	.LBB41_10
@ %bb.4:
	bl	_Znwj
	mov	r7, #0
	cmp	r5, #0
	strd	r6, r7, [r0, #4]
	beq	.LBB41_8
@ %bb.5:
	add	r1, r4, #12
	add	r3, r0, #12
	cmp	r5, #1
	bne	.LBB41_7
@ %bb.6:
	ldrh	r1, [r1]
	strh	r1, [r3]
	b	.LBB41_8
.LBB41_7:
	mov	r4, r0
	lsl	r2, r5, #1
	mov	r0, r3
	bl	memcpy
	mov	r0, r4
.LBB41_8:
	ldr	r1, .LCPI41_0
.LPC41_0:
	add	r1, pc, r1
	cmp	r0, r1
	bne	.LBB41_11
@ %bb.9:
	add	r0, r0, #12
	pop	{r4, r5, r6, r7, r11, pc}
.LBB41_10:
	bl	_ZSt17__throw_bad_allocv
.LBB41_11:
	add	r2, r0, r5, lsl #1
	mov	r1, #0
	str	r5, [r0]
	str	r1, [r0, #8]
	strh	r1, [r2, #12]
	add	r0, r0, #12
	pop	{r4, r5, r6, r7, r11, pc}
.LBB41_12:
	ldr	r0, .LCPI41_1
.LPC41_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.13:
.LCPI41_0:
	.long	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE-(.LPC41_0+8)
.LCPI41_1:
	.long	.L.str.31-(.LPC41_1+8)
.Lfunc_end41:
	.size	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j, .Lfunc_end41-_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep8_M_cloneERKS1_j
	.fnend
                                        @ -- End function
	.section	.text._ZNKSt14__basic_futureIvE13_M_get_resultEv,"axG",%progbits,_ZNKSt14__basic_futureIvE13_M_get_resultEv,comdat
	.weak	_ZNKSt14__basic_futureIvE13_M_get_resultEv @ -- Begin function _ZNKSt14__basic_futureIvE13_M_get_resultEv
	.p2align	2
	.type	_ZNKSt14__basic_futureIvE13_M_get_resultEv,%function
	.code	32                              @ @_ZNKSt14__basic_futureIvE13_M_get_resultEv
_ZNKSt14__basic_futureIvE13_M_get_resultEv:
.Lfunc_begin12:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#24
	sub	sp, sp, #24
	ldr	r4, [r0]
	cmp	r4, #0
	beq	.LBB42_8
@ %bb.1:
	mov	r5, r4
	ldr	r0, [r5], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldr	r0, [r5]
	dmb	ish
	bic	r0, r0, #-2147483648
	cmp	r0, #1
	beq	.LBB42_5
@ %bb.2:
	mov	r6, #0
.LBB42_3:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r5]
	orr	r1, r1, #-2147483648
	strex	r2, r1, [r5]
	cmp	r2, #0
	bne	.LBB42_3
@ %bb.4:                                @   in Loop: Header=BB42_3 Depth=1
	orr	r2, r0, #-2147483648
	mov	r0, r5
	mov	r1, r5
	mov	r3, #0
	str	r6, [sp]
	str	r6, [sp, #4]
	str	r6, [sp, #8]
	str	r6, [sp, #12]
	bl	_ZNSt28__atomic_futex_unsigned_base19_M_futex_wait_untilEPjjbNSt6chrono8durationIxSt5ratioILx1ELx1EEEENS2_IxS3_ILx1ELx1000000000EEEE
	ldr	r1, [r5]
	cmp	r0, #0
	dmb	ish
	bicne	r0, r1, #-2147483648
	cmpne	r0, #1
	bne	.LBB42_3
.LBB42_5:
	ldr	r0, [r4, #4]
	ldr	r1, [r0, #4]
	cmp	r1, #0
	addeq	sp, sp, #24
	popeq	{r4, r5, r6, pc}
.LBB42_6:
	add	r4, sp, #20
	str	r1, [sp, #20]
	mov	r0, r4
	bl	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.Ltmp421:
	mov	r0, r4
	bl	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp422:
@ %bb.7:
.LBB42_8:
	mov	r0, #3
	bl	_ZSt20__throw_future_errori
.LBB42_9:
.Ltmp423:
	ldr	r0, [sp, #20]
	cmp	r0, #0
	beq	.LBB42_11
@ %bb.10:
	add	r0, sp, #20
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB42_11:
	bl	__cxa_end_cleanup
.Lfunc_end42:
	.size	_ZNKSt14__basic_futureIvE13_M_get_resultEv, .Lfunc_end42-_ZNKSt14__basic_futureIvE13_M_get_resultEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table42:
.Lexception12:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end12-.Lcst_begin12
.Lcst_begin12:
	.uleb128 .Lfunc_begin12-.Lfunc_begin12  @ >> Call Site 1 <<
	.uleb128 .Ltmp421-.Lfunc_begin12        @   Call between .Lfunc_begin12 and .Ltmp421
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp421-.Lfunc_begin12        @ >> Call Site 2 <<
	.uleb128 .Ltmp422-.Ltmp421              @   Call between .Ltmp421 and .Ltmp422
	.uleb128 .Ltmp423-.Lfunc_begin12        @     jumps to .Ltmp423
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp422-.Lfunc_begin12        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end42-.Ltmp422          @   Call between .Ltmp422 and .Lfunc_end42
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end12:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt14__basic_futureIvE6_ResetD2Ev,"axG",%progbits,_ZNSt14__basic_futureIvE6_ResetD2Ev,comdat
	.weak	_ZNSt14__basic_futureIvE6_ResetD2Ev @ -- Begin function _ZNSt14__basic_futureIvE6_ResetD2Ev
	.p2align	2
	.type	_ZNSt14__basic_futureIvE6_ResetD2Ev,%function
	.code	32                              @ @_ZNSt14__basic_futureIvE6_ResetD2Ev
_ZNSt14__basic_futureIvE6_ResetD2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	ldr	r1, [r0]
	mov	r2, #0
	ldr	r4, [r1, #4]
	str	r2, [r1]
	cmp	r4, #0
	str	r2, [r1, #4]
	beq	.LBB43_3
@ %bb.1:
	ldr	r6, .LCPI43_0
	add	r1, r4, #4
.LPC43_0:
	ldr	r6, [pc, r6]
	ldrb	r2, [r6]
	cmp	r2, #0
	beq	.LBB43_4
@ %bb.2:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	cmp	r2, #1
	beq	.LBB43_7
.LBB43_3:
	pop	{r4, r5, r6, r7, r11, pc}
.LBB43_4:
	dmb	ish
.LBB43_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB43_5
@ %bb.6:
	dmb	ish
	cmp	r2, #1
	bne	.LBB43_3
.LBB43_7:
	mov	r7, r4
	mov	r5, r0
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB43_9
@ %bb.8:
	ldr	r1, [r7]
	sub	r0, r1, #1
	str	r0, [r7]
	b	.LBB43_12
.LBB43_9:
	dmb	ish
.LBB43_10:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r7]
	sub	r0, r1, #1
	strex	r2, r0, [r7]
	cmp	r2, #0
	bne	.LBB43_10
@ %bb.11:
	dmb	ish
.LBB43_12:
	mov	r0, r5
	cmp	r1, #1
	bne	.LBB43_3
@ %bb.13:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
	mov	r0, r5
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.14:
.LCPI43_0:
.Ltmp593:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC43_0+8)-.Ltmp593)
.Lfunc_end43:
	.size	_ZNSt14__basic_futureIvE6_ResetD2Ev, .Lfunc_end43-_ZNSt14__basic_futureIvE6_ResetD2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev,"axG",%progbits,_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev,comdat
	.weak	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev @ -- Begin function _ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	.p2align	2
	.type	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev,%function
	.code	32                              @ @_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	ldr	r4, [r0, #4]
	cmp	r4, #0
	beq	.LBB44_3
@ %bb.1:
	ldr	r6, .LCPI44_0
	add	r1, r4, #4
.LPC44_0:
	ldr	r6, [pc, r6]
	ldrb	r2, [r6]
	cmp	r2, #0
	beq	.LBB44_4
@ %bb.2:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	cmp	r2, #1
	beq	.LBB44_7
.LBB44_3:
	pop	{r4, r5, r6, r7, r11, pc}
.LBB44_4:
	dmb	ish
.LBB44_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB44_5
@ %bb.6:
	dmb	ish
	cmp	r2, #1
	bne	.LBB44_3
.LBB44_7:
	mov	r7, r4
	mov	r5, r0
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB44_9
@ %bb.8:
	ldr	r1, [r7]
	sub	r0, r1, #1
	str	r0, [r7]
	b	.LBB44_12
.LBB44_9:
	dmb	ish
.LBB44_10:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r7]
	sub	r0, r1, #1
	strex	r2, r0, [r7]
	cmp	r2, #0
	bne	.LBB44_10
@ %bb.11:
	dmb	ish
.LBB44_12:
	mov	r0, r5
	cmp	r1, #1
	bne	.LBB44_3
@ %bb.13:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
	mov	r0, r5
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.14:
.LCPI44_0:
.Ltmp594:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC44_0+8)-.Ltmp594)
.Lfunc_end44:
	.size	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end44-_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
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
	blo	.LBB45_13
@ %bb.1:
	ldr	r8, .LCPI45_0
	sub	r1, r7, r2
	cmp	r1, r3
	movlo	r3, r1
	cmp	r3, #0
.LPC45_0:
	ldr	r8, [pc, r8]
	beq	.LBB45_9
@ %bb.2:
	add	r6, r0, r2
	add	r0, r0, r3
	add	r0, r0, r2
	sub	r5, r0, r6
	cmn	r5, #-1073741821
	bhs	.LBB45_14
@ %bb.3:
	movw	r0, #4068
	cmp	r5, r0
	mov	r10, r5
	blo	.LBB45_5
@ %bb.4:
	add	r0, r5, #29
	bfc	r0, #12, #20
	sub	r0, r5, r0
	add	r10, r0, #4096
	cmn	r10, #-1073741820
	mvnhs	r10, #-1073741821
.LBB45_5:
	add	r0, r10, #13
	bl	_Znwj
	add	r7, r0, #12
	mov	r11, #0
	cmp	r5, #0
	strd	r10, r11, [r0, #4]
	beq	.LBB45_8
@ %bb.6:
	cmp	r5, #1
	bne	.LBB45_10
@ %bb.7:
	ldrb	r1, [r6]
	strb	r1, [r7]
.LBB45_8:
	cmp	r0, r8
	beq	.LBB45_11
	b	.LBB45_12
.LBB45_9:
	add	r7, r8, #12
	b	.LBB45_11
.LBB45_10:
	mov	r9, r0
	mov	r0, r7
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
	mov	r0, r9
	cmp	r0, r8
	bne	.LBB45_12
.LBB45_11:
	str	r7, [r4]
	mov	r0, r4
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB45_12:
	mov	r1, #0
	str	r5, [r0]
	str	r1, [r0, #8]
	strb	r1, [r7, r5]
	b	.LBB45_11
.LBB45_13:
	ldr	r0, .LCPI45_1
	mov	r3, r7
	ldr	r1, .LCPI45_2
.LPC45_1:
	add	r0, pc, r0
.LPC45_2:
	add	r1, pc, r1
	bl	_ZSt24__throw_out_of_range_fmtPKcz
.LBB45_14:
	ldr	r0, .LCPI45_3
.LPC45_3:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.15:
.LCPI45_0:
.Ltmp595:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC45_0+8)-.Ltmp595)
.LCPI45_1:
	.long	.L.str.34-(.LPC45_1+8)
.LCPI45_2:
	.long	.L.str.42-(.LPC45_2+8)
.LCPI45_3:
	.long	.L.str.31-(.LPC45_3+8)
.Lfunc_end45:
	.size	_ZNSsC2ERKSsjj, .Lfunc_end45-_ZNSsC2ERKSsjj
	.fnend
                                        @ -- End function
	.section	.text._ZNSs6assignEPKcj,"axG",%progbits,_ZNSs6assignEPKcj,comdat
	.weak	_ZNSs6assignEPKcj               @ -- Begin function _ZNSs6assignEPKcj
	.p2align	2
	.type	_ZNSs6assignEPKcj,%function
	.code	32                              @ @_ZNSs6assignEPKcj
_ZNSs6assignEPKcj:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	cmn	r2, #-1073741821
	bhs	.LBB46_22
@ %bb.1:
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r2
	mov	r6, r1
	cmp	r0, r1
	ldr	r2, [r0, #-12]
	bhi	.LBB46_6
@ %bb.2:
	add	r1, r0, r2
	cmp	r1, r6
	blo	.LBB46_6
@ %bb.3:
	ldr	r1, .LCPI46_0
.LPC46_0:
	ldr	r1, [pc, r1]
	ldrb	r1, [r1]
	cmp	r1, #0
	beq	.LBB46_10
@ %bb.4:
	ldr	r0, [r0, #-4]
	cmp	r0, #1
	blt	.LBB46_11
.LBB46_5:
	ldr	r0, [r4]
	ldr	r2, [r0, #-12]
.LBB46_6:
	mov	r0, r4
	mov	r1, #0
	mov	r3, r5
	bl	_ZNSs9_M_mutateEjjj
	cmp	r5, #0
	beq	.LBB46_20
@ %bb.7:
	ldr	r0, [r4]
	cmp	r5, #1
	bne	.LBB46_9
@ %bb.8:
	ldrb	r1, [r6]
	strb	r1, [r0]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.LBB46_9:
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.LBB46_10:
	ldr	r0, [r0, #-4]
	dmb	ish
	cmp	r0, #1
	bge	.LBB46_5
.LBB46_11:
	ldr	r0, [r4]
	sub	r1, r6, r0
	cmp	r1, r5
	bhs	.LBB46_15
@ %bb.12:
	cmp	r0, r6
	beq	.LBB46_19
@ %bb.13:
	cmp	r5, #1
	beq	.LBB46_17
@ %bb.14:
	mov	r1, r6
	mov	r2, r5
	bl	memmove
	b	.LBB46_19
.LBB46_15:
	cmp	r5, #0
	beq	.LBB46_19
@ %bb.16:
	cmp	r5, #1
	bne	.LBB46_18
.LBB46_17:
	ldrb	r1, [r6]
	strb	r1, [r0]
	b	.LBB46_19
.LBB46_18:
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
.LBB46_19:
	ldr	r0, [r4]
	ldr	r2, .LCPI46_1
	sub	r1, r0, #12
.LPC46_1:
	ldr	r2, [pc, r2]
	cmp	r1, r2
	bne	.LBB46_21
.LBB46_20:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.LBB46_21:
	mov	r1, #0
	str	r5, [r0, #-12]
	str	r1, [r0, #-4]
	strb	r1, [r0, r5]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.LBB46_22:
	ldr	r0, .LCPI46_2
.LPC46_2:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.23:
.LCPI46_0:
.Ltmp596:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC46_0+8)-.Ltmp596)
.LCPI46_1:
.Ltmp597:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC46_1+8)-.Ltmp597)
.LCPI46_2:
	.long	.L.str.43-(.LPC46_2+8)
.Lfunc_end46:
	.size	_ZNSs6assignEPKcj, .Lfunc_end46-_ZNSs6assignEPKcj
	.fnend
                                        @ -- End function
	.section	.text._ZNSs6appendEjc,"axG",%progbits,_ZNSs6appendEjc,comdat
	.weak	_ZNSs6appendEjc                 @ -- Begin function _ZNSs6appendEjc
	.p2align	2
	.type	_ZNSs6appendEjc,%function
	.code	32                              @ @_ZNSs6appendEjc
_ZNSs6appendEjc:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.pad	#8
	sub	sp, sp, #8
	cmp	r1, #0
	beq	.LBB47_18
@ %bb.1:
	ldr	r6, [r0]
	mov	r5, r1
	mov	r8, r2
	mvn	r2, #-1073741821
	ldr	r1, [r6, #-12]
	sub	r2, r2, r1
	cmp	r2, r5
	blo	.LBB47_27
@ %bb.2:
	add	r7, r1, r5
	ldr	r1, [r6, #-8]
	cmp	r7, r1
	bhi	.LBB47_7
@ %bb.3:
	ldr	r1, .LCPI47_0
.LPC47_0:
	ldr	r1, [pc, r1]
	ldrb	r1, [r1]
	cmp	r1, #0
	beq	.LBB47_5
@ %bb.4:
	ldr	r1, [r6, #-4]
	cmp	r1, #1
	bge	.LBB47_6
	b	.LBB47_14
.LBB47_5:
	ldr	r1, [r6, #-4]
	dmb	ish
	ldr	r6, [r0]
	cmp	r1, #1
	blt	.LBB47_14
.LBB47_6:
	ldr	r1, [r6, #-8]
.LBB47_7:
	cmp	r1, r7
	bhs	.LBB47_9
@ %bb.8:
	mov	r1, r7
	b	.LBB47_12
.LBB47_9:
	ldr	r2, .LCPI47_1
.LPC47_1:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB47_11
@ %bb.10:
	ldr	r2, [r6, #-4]
	cmp	r2, #1
	bge	.LBB47_12
	b	.LBB47_14
.LBB47_11:
	ldr	r2, [r6, #-4]
	dmb	ish
	ldr	r6, [r0]
	cmp	r2, #1
	blt	.LBB47_14
.LBB47_12:
	ldr	r2, [r6, #-12]!
	mov	r4, r0
	sub	r2, r1, r2
	add	r1, sp, #7
	mov	r0, r6
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEj
	ldr	r2, [r4]
	mov	r6, r0
	ldr	r3, .LCPI47_2
	mov	r0, r4
	sub	r1, r2, #12
.LPC47_2:
	ldr	r3, [pc, r3]
	cmp	r1, r3
	bne	.LBB47_20
.LBB47_13:
	str	r6, [r0]
.LBB47_14:
	ldr	r1, [r6, #-12]
	cmp	r5, #1
	add	r1, r6, r1
	bne	.LBB47_16
@ %bb.15:
	strb	r8, [r1]
	b	.LBB47_17
.LBB47_16:
	mov	r4, r0
	mov	r0, r1
	mov	r1, r8
	mov	r2, r5
	bl	memset
	mov	r0, r4
.LBB47_17:
	ldr	r1, [r0]
	ldr	r3, .LCPI47_4
	sub	r2, r1, #12
.LPC47_4:
	ldr	r3, [pc, r3]
	cmp	r2, r3
	bne	.LBB47_19
.LBB47_18:
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}
.LBB47_19:
	mov	r2, #0
	str	r7, [r1, #-12]
	str	r2, [r1, #-4]
	strb	r2, [r1, r7]
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}
.LBB47_20:
	ldr	r3, .LCPI47_3
	sub	r12, r2, #4
.LPC47_3:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB47_22
@ %bb.21:
	ldr	lr, [r12]
	sub	r2, lr, #1
	str	r2, [r12]
	b	.LBB47_25
.LBB47_22:
	dmb	ish
.LBB47_23:                              @ =>This Inner Loop Header: Depth=1
	ldrex	lr, [r12]
	sub	r2, lr, #1
	strex	r3, r2, [r12]
	cmp	r3, #0
	bne	.LBB47_23
@ %bb.24:
	dmb	ish
.LBB47_25:
	cmp	lr, #0
	bgt	.LBB47_13
@ %bb.26:
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r4
	b	.LBB47_13
.LBB47_27:
	ldr	r0, .LCPI47_5
.LPC47_5:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.28:
.LCPI47_0:
.Ltmp598:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC47_0+8)-.Ltmp598)
.LCPI47_1:
.Ltmp599:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC47_1+8)-.Ltmp599)
.LCPI47_2:
.Ltmp600:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC47_2+8)-.Ltmp600)
.LCPI47_3:
.Ltmp601:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC47_3+8)-.Ltmp601)
.LCPI47_4:
.Ltmp602:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC47_4+8)-.Ltmp602)
.LCPI47_5:
	.long	.L.str.35-(.LPC47_5+8)
.Lfunc_end47:
	.size	_ZNSs6appendEjc, .Lfunc_end47-_ZNSs6appendEjc
	.fnend
                                        @ -- End function
	.section	.text._ZNSs6appendERKSs,"axG",%progbits,_ZNSs6appendERKSs,comdat
	.weak	_ZNSs6appendERKSs               @ -- Begin function _ZNSs6appendERKSs
	.p2align	2
	.type	_ZNSs6appendERKSs,%function
	.code	32                              @ @_ZNSs6appendERKSs
_ZNSs6appendERKSs:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r5, r1
	ldr	r1, [r1]
	ldr	r4, [r1, #-12]
	cmp	r4, #0
	beq	.LBB48_17
@ %bb.1:
	ldr	r6, [r0]
	ldr	r2, [r6, #-12]
	ldr	r1, [r6, #-8]
	add	r8, r2, r4
	cmp	r8, r1
	bhi	.LBB48_6
@ %bb.2:
	ldr	r1, .LCPI48_0
.LPC48_0:
	ldr	r1, [pc, r1]
	ldrb	r1, [r1]
	cmp	r1, #0
	beq	.LBB48_4
@ %bb.3:
	ldr	r1, [r6, #-4]
	cmp	r1, #1
	bge	.LBB48_5
	b	.LBB48_13
.LBB48_4:
	ldr	r1, [r6, #-4]
	dmb	ish
	ldr	r6, [r0]
	cmp	r1, #1
	blt	.LBB48_13
.LBB48_5:
	ldr	r1, [r6, #-8]
.LBB48_6:
	cmp	r1, r8
	bhs	.LBB48_8
@ %bb.7:
	mov	r1, r8
	b	.LBB48_11
.LBB48_8:
	ldr	r2, .LCPI48_1
.LPC48_1:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB48_10
@ %bb.9:
	ldr	r2, [r6, #-4]
	cmp	r2, #1
	bge	.LBB48_11
	b	.LBB48_13
.LBB48_10:
	ldr	r2, [r6, #-4]
	dmb	ish
	ldr	r6, [r0]
	cmp	r2, #1
	blt	.LBB48_13
.LBB48_11:
	ldr	r2, [r6, #-12]!
	mov	r7, r0
	sub	r2, r1, r2
	add	r1, sp, #7
	mov	r0, r6
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEj
	ldr	r2, [r7]
	mov	r6, r0
	ldr	r3, .LCPI48_2
	mov	r0, r7
	sub	r1, r2, #12
.LPC48_2:
	ldr	r3, [pc, r3]
	cmp	r1, r3
	bne	.LBB48_19
.LBB48_12:
	str	r6, [r0]
.LBB48_13:
	ldr	r1, [r6, #-12]
	cmp	r4, #1
	add	r2, r6, r1
	ldr	r1, [r5]
	bne	.LBB48_15
@ %bb.14:
	ldrb	r1, [r1]
	strb	r1, [r2]
	b	.LBB48_16
.LBB48_15:
	mov	r5, r0
	mov	r0, r2
	mov	r2, r4
	bl	memcpy
	mov	r0, r5
.LBB48_16:
	ldr	r1, [r0]
	ldr	r3, .LCPI48_4
	sub	r2, r1, #12
.LPC48_4:
	ldr	r3, [pc, r3]
	cmp	r2, r3
	bne	.LBB48_18
.LBB48_17:
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}
.LBB48_18:
	mov	r2, #0
	str	r8, [r1, #-12]
	str	r2, [r1, #-4]
	strb	r2, [r1, r8]
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}
.LBB48_19:
	ldr	r3, .LCPI48_3
	sub	r12, r2, #4
.LPC48_3:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB48_21
@ %bb.20:
	ldr	lr, [r12]
	sub	r2, lr, #1
	str	r2, [r12]
	b	.LBB48_24
.LBB48_21:
	dmb	ish
.LBB48_22:                              @ =>This Inner Loop Header: Depth=1
	ldrex	lr, [r12]
	sub	r2, lr, #1
	strex	r3, r2, [r12]
	cmp	r3, #0
	bne	.LBB48_22
@ %bb.23:
	dmb	ish
.LBB48_24:
	cmp	lr, #0
	bgt	.LBB48_12
@ %bb.25:
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r7
	b	.LBB48_12
	.p2align	2
@ %bb.26:
.LCPI48_0:
.Ltmp603:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC48_0+8)-.Ltmp603)
.LCPI48_1:
.Ltmp604:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC48_1+8)-.Ltmp604)
.LCPI48_2:
.Ltmp605:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC48_2+8)-.Ltmp605)
.LCPI48_3:
.Ltmp606:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC48_3+8)-.Ltmp606)
.LCPI48_4:
.Ltmp607:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC48_4+8)-.Ltmp607)
.Lfunc_end48:
	.size	_ZNSs6appendERKSs, .Lfunc_end48-_ZNSs6appendERKSs
	.fnend
                                        @ -- End function
	.section	.text._ZNKSt6bitsetILj5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_,"axG",%progbits,_ZNKSt6bitsetILj5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_,comdat
	.weak	_ZNKSt6bitsetILj5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_ @ -- Begin function _ZNKSt6bitsetILj5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_
	.p2align	2
	.type	_ZNKSt6bitsetILj5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_,%function
	.code	32                              @ @_ZNKSt6bitsetILj5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_
_ZNKSt6bitsetILj5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	mov	r6, r0
	ldr	r0, [r1]
	mov	r7, r2
	mov	r4, r3
	mov	r5, r1
	mov	r3, #5
	ldr	r2, [r0, #-12]
	mov	r0, r1
	mov	r1, #0
	bl	_ZNSs9_M_mutateEjjj
	movw	r1, #257
	ldr	r0, [r5]
	movt	r1, #257
	mul	r1, r7, r1
	strb	r7, [r0, #4]
	str	r1, [r0]
	ldr	r0, [r6]
	cmp	r0, #0
	beq	.LBB49_12
@ %bb.1:
	rbit	r0, r0
	clz	r7, r0
	cmp	r7, #4
	bhi	.LBB49_12
@ %bb.2:
	ldr	r8, .LCPI49_0
	mvn	r9, #0
.LPC49_0:
	ldr	r8, [pc, r8]
.LBB49_3:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r5]
	ldr	r1, [r0, #-4]
	cmp	r1, #0
	bmi	.LBB49_9
@ %bb.4:                                @   in Loop: Header=BB49_3 Depth=1
	ldr	r2, [r0, #-12]
	cmp	r2, #0
	beq	.LBB49_9
@ %bb.5:                                @   in Loop: Header=BB49_3 Depth=1
	ldrb	r2, [r8]
	cmp	r2, #0
	beq	.LBB49_11
@ %bb.6:                                @   in Loop: Header=BB49_3 Depth=1
	cmp	r1, #1
	blt	.LBB49_8
.LBB49_7:                               @   in Loop: Header=BB49_3 Depth=1
	mov	r0, r5
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	bl	_ZNSs9_M_mutateEjjj
.LBB49_8:                               @   in Loop: Header=BB49_3 Depth=1
	ldr	r0, [r5]
	str	r9, [r0, #-4]
.LBB49_9:                               @   in Loop: Header=BB49_3 Depth=1
	rsb	r1, r7, #4
	strb	r4, [r0, r1]
	add	r0, r7, #1
	ldr	r1, [r6]
	lsrs	r1, r1, r0
	beq	.LBB49_12
@ %bb.10:                               @   in Loop: Header=BB49_3 Depth=1
	rbit	r1, r1
	clz	r1, r1
	add	r7, r1, r0
	cmp	r7, #5
	blo	.LBB49_3
	b	.LBB49_12
.LBB49_11:                              @   in Loop: Header=BB49_3 Depth=1
	ldr	r1, [r0, #-4]
	dmb	ish
	cmp	r1, #1
	bge	.LBB49_7
	b	.LBB49_8
.LBB49_12:
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
	.p2align	2
@ %bb.13:
.LCPI49_0:
.Ltmp608:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC49_0+8)-.Ltmp608)
.Lfunc_end49:
	.size	_ZNKSt6bitsetILj5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_, .Lfunc_end49-_ZNKSt6bitsetILj5EE17_M_copy_to_stringIcSt11char_traitsIcESaIcEEEvRSbIT_T0_T1_ES5_S5_
	.fnend
                                        @ -- End function
	.section	.text._ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag,"axG",%progbits,_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag,comdat
	.weak	_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag @ -- Begin function _ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag
	.p2align	2
	.type	_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag,%function
	.code	32                              @ @_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag
_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	ldr	r8, .LCPI50_0
	cmp	r0, r1
.LPC50_0:
	add	r8, pc, r8
	beq	.LBB50_9
@ %bb.1:
	mov	r5, r0
	cmp	r0, #0
	beq	.LBB50_15
@ %bb.2:
	sub	r4, r1, r5
	asr	r7, r4, #1
	cmn	r7, #-536870911
	bhs	.LBB50_16
@ %bb.3:
	add	r1, r4, #30
	mov	r0, r4
	cmp	r1, #4096
	mov	r10, r7
	bls	.LBB50_5
@ %bb.4:
	movw	r0, #4094
	and	r0, r1, r0
	rsb	r0, r0, #4096
	add	r10, r7, r0, lsr #1
	cmn	r10, #-536870910
	mvnhs	r10, #-536870911
	lsl	r0, r10, #1
.LBB50_5:
	cmn	r0, #15
	ble	.LBB50_13
@ %bb.6:
	add	r0, r0, #14
	bl	_Znwj
	mov	r6, r0
	add	r0, r0, #12
	mov	r11, #0
	cmp	r7, #0
	strd	r10, r11, [r6, #4]
	beq	.LBB50_11
@ %bb.7:
	cmp	r7, #1
	bne	.LBB50_10
@ %bb.8:
	ldrh	r1, [r5]
	strh	r1, [r0]
	b	.LBB50_11
.LBB50_9:
	add	r0, r8, #12
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB50_10:
	mov	r1, r5
	mov	r2, r4
	mov	r9, r0
	bl	memcpy
	mov	r0, r9
.LBB50_11:
	cmp	r6, r8
	bne	.LBB50_14
@ %bb.12:
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB50_13:
	bl	_ZSt17__throw_bad_allocv
.LBB50_14:
	add	r2, r0, r4
	mov	r1, #0
	str	r7, [r6]
	str	r1, [r6, #8]
	strh	r1, [r2]
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB50_15:
	ldr	r0, .LCPI50_1
.LPC50_1:
	add	r0, pc, r0
	bl	_ZSt19__throw_logic_errorPKc
.LBB50_16:
	ldr	r0, .LCPI50_2
.LPC50_2:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.17:
.LCPI50_0:
	.long	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE-(.LPC50_0+8)
.LCPI50_1:
	.long	.L.str.30-(.LPC50_1+8)
.LCPI50_2:
	.long	.L.str.31-(.LPC50_2+8)
.Lfunc_end50:
	.size	_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag, .Lfunc_end50-_ZNSbIDsSt11char_traitsIDsESaIDsEE12_S_constructIPKDsEEPDsT_S7_RKS1_St20forward_iterator_tag
	.fnend
                                        @ -- End function
	.section	.text._ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv,"axG",%progbits,_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv,comdat
	.weak	_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv @ -- Begin function _ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv
	.p2align	2
	.type	_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv,%function
	.code	32                              @ @_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv
_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv:
	.fnstart
@ %bb.0:
	ldr	r1, [r0]
	ldr	r1, [r1]
	bx	r1
.Lfunc_end51:
	.size	_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv, .Lfunc_end51-_ZNSt15__exception_ptr12__dest_thunkISt13runtime_errorEEvPv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,"axG",%progbits,_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,comdat
	.weak	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv @ -- Begin function _ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.p2align	2
	.type	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv,%function
	.code	32                              @ @_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv:
	.fnstart
@ %bb.0:
	mov	r0, #0
	bx	lr
.Lfunc_end52:
	.size	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv, .Lfunc_end52-_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base13_State_baseV2D2Ev,"axG",%progbits,_ZNSt13__future_base13_State_baseV2D2Ev,comdat
	.weak	_ZNSt13__future_base13_State_baseV2D2Ev @ -- Begin function _ZNSt13__future_base13_State_baseV2D2Ev
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV2D2Ev,%function
	.code	32                              @ @_ZNSt13__future_base13_State_baseV2D2Ev
_ZNSt13__future_base13_State_baseV2D2Ev:
.Lfunc_begin13:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r1, .LCPI53_0
.LPC53_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	ldr	r1, [r0, #4]
	cmp	r1, #0
	beq	.LBB53_2
@ %bb.1:
	ldr	r2, [r1]
	ldr	r2, [r2]
.Ltmp424:
	mov	r4, r0
	mov	r0, r1
	blx	r2
	mov	r0, r4
.Ltmp425:
.LBB53_2:
	mov	r1, #0
	str	r1, [r0, #4]
	pop	{r4, pc}
.LBB53_3:
.Ltmp426:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.4:
.LCPI53_0:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC53_0+8)
.Lfunc_end53:
	.size	_ZNSt13__future_base13_State_baseV2D2Ev, .Lfunc_end53-_ZNSt13__future_base13_State_baseV2D2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table53:
.Lexception13:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end13-.Lcst_begin13
.Lcst_begin13:
	.uleb128 .Ltmp424-.Lfunc_begin13        @ >> Call Site 1 <<
	.uleb128 .Ltmp425-.Ltmp424              @   Call between .Ltmp424 and .Ltmp425
	.uleb128 .Ltmp426-.Lfunc_begin13        @     jumps to .Ltmp426
	.byte	1                               @   On action: 1
.Lcst_end13:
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
	.section	.text._ZNSt13__future_base13_State_baseV2D0Ev,"axG",%progbits,_ZNSt13__future_base13_State_baseV2D0Ev,comdat
	.weak	_ZNSt13__future_base13_State_baseV2D0Ev @ -- Begin function _ZNSt13__future_base13_State_baseV2D0Ev
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV2D0Ev,%function
	.code	32                              @ @_ZNSt13__future_base13_State_baseV2D0Ev
_ZNSt13__future_base13_State_baseV2D0Ev:
.Lfunc_begin14:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r1, .LCPI54_0
.LPC54_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	ldr	r1, [r0, #4]
	cmp	r1, #0
	beq	.LBB54_2
@ %bb.1:
	ldr	r2, [r1]
	ldr	r2, [r2]
.Ltmp427:
	mov	r4, r0
	mov	r0, r1
	blx	r2
	mov	r0, r4
.Ltmp428:
.LBB54_2:
	pop	{r4, lr}
	b	_ZdlPv
.LBB54_3:
.Ltmp429:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.4:
.LCPI54_0:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC54_0+8)
.Lfunc_end54:
	.size	_ZNSt13__future_base13_State_baseV2D0Ev, .Lfunc_end54-_ZNSt13__future_base13_State_baseV2D0Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table54:
.Lexception14:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase3-.Lttbaseref3
.Lttbaseref3:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end14-.Lcst_begin14
.Lcst_begin14:
	.uleb128 .Ltmp427-.Lfunc_begin14        @ >> Call Site 1 <<
	.uleb128 .Ltmp428-.Ltmp427              @   Call between .Ltmp427 and .Ltmp428
	.uleb128 .Ltmp429-.Lfunc_begin14        @     jumps to .Ltmp429
	.byte	1                               @   On action: 1
.Lcst_end14:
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
	.section	.text._ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,"axG",%progbits,_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,comdat
	.weak	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv @ -- Begin function _ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv,%function
	.code	32                              @ @_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end55:
	.size	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv, .Lfunc_end55-_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base7_ResultIvE10_M_destroyEv,"axG",%progbits,_ZNSt13__future_base7_ResultIvE10_M_destroyEv,comdat
	.weak	_ZNSt13__future_base7_ResultIvE10_M_destroyEv @ -- Begin function _ZNSt13__future_base7_ResultIvE10_M_destroyEv
	.p2align	2
	.type	_ZNSt13__future_base7_ResultIvE10_M_destroyEv,%function
	.code	32                              @ @_ZNSt13__future_base7_ResultIvE10_M_destroyEv
_ZNSt13__future_base7_ResultIvE10_M_destroyEv:
	.fnstart
@ %bb.0:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	bx	r1
.Lfunc_end56:
	.size	_ZNSt13__future_base7_ResultIvE10_M_destroyEv, .Lfunc_end56-_ZNSt13__future_base7_ResultIvE10_M_destroyEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base7_ResultIvED0Ev,"axG",%progbits,_ZNSt13__future_base7_ResultIvED0Ev,comdat
	.weak	_ZNSt13__future_base7_ResultIvED0Ev @ -- Begin function _ZNSt13__future_base7_ResultIvED0Ev
	.p2align	2
	.type	_ZNSt13__future_base7_ResultIvED0Ev,%function
	.code	32                              @ @_ZNSt13__future_base7_ResultIvED0Ev
_ZNSt13__future_base7_ResultIvED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt13__future_base12_Result_baseD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end57:
	.size	_ZNSt13__future_base7_ResultIvED0Ev, .Lfunc_end57-_ZNSt13__future_base7_ResultIvED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,"axG",%progbits,_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,comdat
	.weak	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb @ -- Begin function _ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,%function
	.code	32                              @ @_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb:
.Lfunc_begin15:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.pad	#40
	sub	sp, sp, #40
	mov	r7, #0
	mov	r5, r0
	strb	r7, [sp, #23]
	mov	r8, r2
	str	r7, [sp, #16]
	ldr	r0, .LCPI58_2
	stmib	sp, {r1, r5}
.LPC58_2:
	add	r0, pc, r0
	str	r0, [sp, #12]
	add	r0, sp, #23
	str	r0, [sp]
	mov	r0, sp
	str	r0, [sp, #36]
	add	r0, sp, #4
	str	r0, [sp, #32]
	add	r0, sp, #8
	str	r0, [sp, #28]
	add	r0, sp, #12
	str	r0, [sp, #24]
	ldr	r0, .LCPI58_0
	ldr	r2, .LCPI58_3
.LPC58_0:
	ldr	r1, [pc, r0]
.LPC58_3:
	add	r2, pc, r2
	bl	__aeabi_read_tp
	mov	r4, r0
	mov	r6, r0
	ldr	r0, .LCPI58_1
	str	r2, [r4, r1]!
	add	r1, sp, #24
.LPC58_1:
	ldr	r0, [pc, r0]
	str	r1, [r6, r0]!
.Ltmp430:
	ldr	r1, .LCPI58_4
	add	r0, r5, #16
.LPC58_4:
	ldr	r1, [pc, r1]
	bl	pthread_once
.Ltmp431:
@ %bb.1:
	cmp	r0, #0
	bne	.LBB58_9
@ %bb.2:
	mov	r0, #0
	str	r0, [r6]
	str	r0, [r4]
	ldrb	r0, [sp, #23]
	cmp	r0, #0
	beq	.LBB58_7
@ %bb.3:
	add	r0, r5, #8
	mov	r1, #1
	dmb	ish
.LBB58_4:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r0]
	strex	r3, r1, [r0]
	cmp	r3, #0
	bne	.LBB58_4
@ %bb.5:
	cmn	r2, #1
	bgt	.LBB58_8
@ %bb.6:
	bl	_ZNSt28__atomic_futex_unsigned_base19_M_futex_notify_allEPj
	add	sp, sp, #40
	pop	{r4, r5, r6, r7, r8, pc}
.LBB58_7:
	cmp	r8, #0
	beq	.LBB58_11
.LBB58_8:
	add	sp, sp, #40
	pop	{r4, r5, r6, r7, r8, pc}
.LBB58_9:
.Ltmp432:
	bl	_ZSt20__throw_system_errori
.Ltmp433:
@ %bb.10:
.LBB58_11:
	mov	r0, #2
	bl	_ZSt20__throw_future_errori
.LBB58_12:
.Ltmp434:
	str	r7, [r6]
	str	r7, [r4]
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.13:
.LCPI58_0:
.Ltmp609:
	.long	_ZSt11__once_call(GOTTPOFF)-((.LPC58_0+8)-.Ltmp609)
.LCPI58_1:
.Ltmp610:
	.long	_ZSt15__once_callable(GOTTPOFF)-((.LPC58_1+8)-.Ltmp610)
.LCPI58_2:
	.long	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb-(.LPC58_2+8)
.LCPI58_3:
	.long	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv-(.LPC58_3+8)
.LCPI58_4:
.Ltmp611:
	.long	__once_proxy(GOT_PREL)-((.LPC58_4+8)-.Ltmp611)
.Lfunc_end58:
	.size	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb, .Lfunc_end58-_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table58:
.Lexception15:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end15-.Lcst_begin15
.Lcst_begin15:
	.uleb128 .Lfunc_begin15-.Lfunc_begin15  @ >> Call Site 1 <<
	.uleb128 .Ltmp430-.Lfunc_begin15        @   Call between .Lfunc_begin15 and .Ltmp430
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp430-.Lfunc_begin15        @ >> Call Site 2 <<
	.uleb128 .Ltmp431-.Ltmp430              @   Call between .Ltmp430 and .Ltmp431
	.uleb128 .Ltmp434-.Lfunc_begin15        @     jumps to .Ltmp434
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp431-.Lfunc_begin15        @ >> Call Site 3 <<
	.uleb128 .Ltmp432-.Ltmp431              @   Call between .Ltmp431 and .Ltmp432
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp432-.Lfunc_begin15        @ >> Call Site 4 <<
	.uleb128 .Ltmp433-.Ltmp432              @   Call between .Ltmp432 and .Ltmp433
	.uleb128 .Ltmp434-.Lfunc_begin15        @     jumps to .Ltmp434
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp433-.Lfunc_begin15        @ >> Call Site 5 <<
	.uleb128 .Lfunc_end58-.Ltmp433          @   Call between .Ltmp433 and .Lfunc_end58
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end15:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,"axG",%progbits,_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,comdat
	.weak	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb @ -- Begin function _ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,%function
	.code	32                              @ @_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb:
.Lfunc_begin16:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r0
	ldr	r0, [r1, #8]
	cmp	r0, #0
	beq	.LBB59_4
@ %bb.1:
	mov	r5, r2
	ldr	r2, [r1, #12]
	add	r0, sp, #4
	blx	r2
	mov	r0, #1
	ldr	r1, [sp, #4]
	strb	r0, [r5]
	ldr	r0, [r4, #4]
	str	r1, [r4, #4]
	cmp	r0, #0
	str	r0, [sp, #4]
	beq	.LBB59_3
@ %bb.2:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp435:
	blx	r1
.Ltmp436:
.LBB59_3:
	add	sp, sp, #8
	pop	{r4, r5, r11, pc}
.LBB59_4:
	bl	_ZSt25__throw_bad_function_callv
.LBB59_5:
.Ltmp437:
	bl	__clang_call_terminate
.Lfunc_end59:
	.size	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb, .Lfunc_end59-_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table59:
.Lexception16:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase4-.Lttbaseref4
.Lttbaseref4:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end16-.Lcst_begin16
.Lcst_begin16:
	.uleb128 .Lfunc_begin16-.Lfunc_begin16  @ >> Call Site 1 <<
	.uleb128 .Ltmp435-.Lfunc_begin16        @   Call between .Lfunc_begin16 and .Ltmp435
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp435-.Lfunc_begin16        @ >> Call Site 2 <<
	.uleb128 .Ltmp436-.Ltmp435              @   Call between .Ltmp435 and .Ltmp436
	.uleb128 .Ltmp437-.Lfunc_begin16        @     jumps to .Ltmp437
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp436-.Lfunc_begin16        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end59-.Ltmp436          @   Call between .Ltmp436 and .Lfunc_end59
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end16:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase4:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,"axG",%progbits,_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,comdat
	.weak	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv @ -- Begin function _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.p2align	2
	.type	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv,%function
	.code	32                              @ @_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv:
	.fnstart
@ %bb.0:
	.save	{r5, lr}
	push	{r5, lr}
	ldr	r0, .LCPI60_0
.LPC60_0:
	ldr	r1, [pc, r0]
	bl	__aeabi_read_tp
	ldr	r0, [r0, r1]
	ldmib	r0, {r1, r12}
	ldr	r3, [r0]
	ldr	r2, [r0, #12]
	ldr	r0, [r1]
	ldm	r3, {r3, r5}
	tst	r5, #1
	add	r0, r0, r5, asr #1
	ldr	r2, [r2]
	ldrne	r1, [r0]
	ldrne	r3, [r1, r3]
	ldr	r1, [r12]
	pop	{r5, lr}
	bx	r3
	.p2align	2
@ %bb.1:
.LCPI60_0:
.Ltmp612:
	.long	_ZSt15__once_callable(GOTTPOFF)-((.LPC60_0+8)-.Ltmp612)
.Lfunc_end60:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv, .Lfunc_end60-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data,%function
	.code	32                              @ @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data"
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data:
.Lfunc_begin17:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r5, r1
	mov	r4, r0
.Ltmp438:
	ldr	r0, .LCPI61_0
	mov	r2, #6
.LPC61_0:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI61_1
.LPC61_1:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp439:
.LBB61_1:
	ldr	r0, [r5]
	ldr	r1, [r0]
	str	r1, [r4]
	mov	r1, #0
	str	r1, [r0]
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}
.LBB61_2:
.Ltmp440:
	mov	r6, r1
	bl	__cxa_begin_catch
	cmp	r6, #2
	beq	.LBB61_7
@ %bb.3:
	mov	r0, sp
	bl	_ZSt17current_exceptionv
	ldr	r0, [r5]
	ldr	r2, [sp]
	ldr	r0, [r0]
	ldr	r1, [r0, #4]
	str	r2, [r0, #4]
	mov	r0, #0
	cmp	r1, #0
	stm	sp, {r0, r1}
	beq	.LBB61_6
@ %bb.4:
	add	r0, sp, #4
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	ldr	r0, [sp]
	cmp	r0, #0
	beq	.LBB61_6
@ %bb.5:
	mov	r0, sp
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB61_6:
	bl	__cxa_end_catch
	b	.LBB61_1
.LBB61_7:
.Ltmp441:
	bl	__cxa_rethrow
.Ltmp442:
@ %bb.8:
.LBB61_9:
.Ltmp443:
.Ltmp444:
	bl	__cxa_end_catch
.Ltmp445:
@ %bb.10:
	bl	__cxa_end_cleanup
.LBB61_11:
.Ltmp446:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.12:
.LCPI61_0:
.Ltmp613:
	.long	_ZSt4cout(GOT_PREL)-((.LPC61_0+8)-.Ltmp613)
.LCPI61_1:
	.long	.L.str.50-(.LPC61_1+8)
.Lfunc_end61:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data, .Lfunc_end61-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table61:
.Lexception17:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase5-.Lttbaseref5
.Lttbaseref5:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end17-.Lcst_begin17
.Lcst_begin17:
	.uleb128 .Ltmp438-.Lfunc_begin17        @ >> Call Site 1 <<
	.uleb128 .Ltmp439-.Ltmp438              @   Call between .Ltmp438 and .Ltmp439
	.uleb128 .Ltmp440-.Lfunc_begin17        @     jumps to .Ltmp440
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp439-.Lfunc_begin17        @ >> Call Site 2 <<
	.uleb128 .Ltmp441-.Ltmp439              @   Call between .Ltmp439 and .Ltmp441
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp441-.Lfunc_begin17        @ >> Call Site 3 <<
	.uleb128 .Ltmp442-.Ltmp441              @   Call between .Ltmp441 and .Ltmp442
	.uleb128 .Ltmp443-.Lfunc_begin17        @     jumps to .Ltmp443
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp444-.Lfunc_begin17        @ >> Call Site 4 <<
	.uleb128 .Ltmp445-.Ltmp444              @   Call between .Ltmp444 and .Ltmp445
	.uleb128 .Ltmp446-.Lfunc_begin17        @     jumps to .Ltmp446
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp445-.Lfunc_begin17        @ >> Call Site 5 <<
	.uleb128 .Lfunc_end61-.Ltmp445          @   Call between .Ltmp445 and .Lfunc_end61
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end17:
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
.Lttbase5:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation,%function
	.code	32                              @ @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation"
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation:
	.fnstart
@ %bb.0:
	cmp	r2, #2
	beq	.LBB62_5
@ %bb.1:
	cmp	r2, #1
	beq	.LBB62_4
@ %bb.2:
	cmp	r2, #0
	bne	.LBB62_6
@ %bb.3:
	ldr	r1, .LCPI62_0
.LPC62_0:
	add	r1, pc, r1
.LBB62_4:
	str	r1, [r0]
	mov	r0, #0
	bx	lr
.LBB62_5:
	ldrd	r2, r3, [r1]
	strd	r2, r3, [r0]
.LBB62_6:
	mov	r0, #0
	bx	lr
	.p2align	2
@ %bb.7:
.LCPI62_0:
	.long	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE-(.LPC62_0+8)
.Lfunc_end62:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation, .Lfunc_end62-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.fnend
                                        @ -- End function
	.section	.text._ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,"axG",%progbits,_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,comdat
	.weak	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev @ -- Begin function _ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.p2align	2
	.type	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev,%function
	.code	32                              @ @_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end63:
	.size	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end63-_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end64:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end64-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv:
.Lfunc_begin18:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r4, r0
	ldr	r0, [r0, #32]
	cmp	r0, #0
	beq	.LBB65_2
@ %bb.1:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp447:
	blx	r1
.Ltmp448:
.LBB65_2:
	mov	r5, #0
	str	r5, [r4, #32]
	ldr	r0, .LCPI65_0
.LPC65_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4, #12]
	ldr	r0, [r4, #16]
	cmp	r0, #0
	beq	.LBB65_4
@ %bb.3:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp450:
	blx	r1
.Ltmp451:
.LBB65_4:
	str	r5, [r4, #16]
	pop	{r4, r5, r11, pc}
.LBB65_5:
.Ltmp452:
	bl	__clang_call_terminate
.LBB65_6:
.Ltmp449:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.7:
.LCPI65_0:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC65_0+8)
.Lfunc_end65:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end65-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table65:
.Lexception18:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase6-.Lttbaseref6
.Lttbaseref6:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end18-.Lcst_begin18
.Lcst_begin18:
	.uleb128 .Ltmp447-.Lfunc_begin18        @ >> Call Site 1 <<
	.uleb128 .Ltmp448-.Ltmp447              @   Call between .Ltmp447 and .Ltmp448
	.uleb128 .Ltmp449-.Lfunc_begin18        @     jumps to .Ltmp449
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp450-.Lfunc_begin18        @ >> Call Site 2 <<
	.uleb128 .Ltmp451-.Ltmp450              @   Call between .Ltmp450 and .Ltmp451
	.uleb128 .Ltmp452-.Lfunc_begin18        @     jumps to .Ltmp452
	.byte	1                               @   On action: 1
.Lcst_end18:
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
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end66:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end66-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	add	r4, r0, #12
	ldr	r0, .LCPI67_0
.LPC67_0:
	add	r0, pc, r0
	cmp	r1, r0
	beq	.LBB67_4
@ %bb.1:
	ldr	r2, [r1, #4]
	ldr	r0, .LCPI67_1
.LPC67_1:
	add	r0, pc, r0
	cmp	r2, r0
	beq	.LBB67_4
@ %bb.2:
	ldrb	r1, [r2]
	mov	r0, #0
	cmp	r1, #42
	popeq	{r4, pc}
.LBB67_3:
	ldr	r1, .LCPI67_2
	mov	r0, r2
.LPC67_2:
	add	r1, pc, r1
	bl	strcmp
	mov	r1, r0
	mov	r0, #0
	cmp	r1, #0
	moveq	r0, r4
	pop	{r4, pc}
.LBB67_4:
	mov	r0, r4
	pop	{r4, pc}
	.p2align	2
@ %bb.5:
.LCPI67_0:
	.long	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag-(.LPC67_0+8)
.LCPI67_1:
	.long	_ZTSSt19_Sp_make_shared_tag-(.LPC67_1+8)
.LCPI67_2:
	.long	_ZTSSt19_Sp_make_shared_tag-(.LPC67_2+8)
.Lfunc_end67:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end67-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev
	.type	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev,%function
	.code	32                              @ @"_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev"
_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev:
.Lfunc_begin19:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	cmp	r0, #0
	beq	.LBB68_2
@ %bb.1:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp453:
	blx	r1
.Ltmp454:
.LBB68_2:
	mov	r5, #0
	str	r5, [r4, #20]
	ldr	r0, .LCPI68_0
.LPC68_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq	.LBB68_4
@ %bb.3:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp456:
	blx	r1
.Ltmp457:
.LBB68_4:
	mov	r0, r4
	str	r5, [r4, #4]
	pop	{r4, r5, r11, pc}
.LBB68_5:
.Ltmp458:
	bl	__clang_call_terminate
.LBB68_6:
.Ltmp455:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.7:
.LCPI68_0:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC68_0+8)
.Lfunc_end68:
	.size	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev, .Lfunc_end68-_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table68:
.Lexception19:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase7-.Lttbaseref7
.Lttbaseref7:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end19-.Lcst_begin19
.Lcst_begin19:
	.uleb128 .Ltmp453-.Lfunc_begin19        @ >> Call Site 1 <<
	.uleb128 .Ltmp454-.Ltmp453              @   Call between .Ltmp453 and .Ltmp454
	.uleb128 .Ltmp455-.Lfunc_begin19        @     jumps to .Ltmp455
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp456-.Lfunc_begin19        @ >> Call Site 2 <<
	.uleb128 .Ltmp457-.Ltmp456              @   Call between .Ltmp456 and .Ltmp457
	.uleb128 .Ltmp458-.Lfunc_begin19        @     jumps to .Ltmp458
	.byte	1                               @   On action: 1
.Lcst_end19:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase7:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev
	.type	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev,%function
	.code	32                              @ @"_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev"
_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev:
.Lfunc_begin20:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	cmp	r0, #0
	beq	.LBB69_2
@ %bb.1:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp459:
	blx	r1
.Ltmp460:
.LBB69_2:
	mov	r0, #0
	str	r0, [r4, #20]
	ldr	r0, .LCPI69_0
.LPC69_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq	.LBB69_4
@ %bb.3:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp462:
	blx	r1
.Ltmp463:
.LBB69_4:
	mov	r0, r4
	pop	{r4, lr}
	b	_ZdlPv
.LBB69_5:
.Ltmp464:
	bl	__clang_call_terminate
.LBB69_6:
.Ltmp461:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.7:
.LCPI69_0:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC69_0+8)
.Lfunc_end69:
	.size	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev, .Lfunc_end69-_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table69:
.Lexception20:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase8-.Lttbaseref8
.Lttbaseref8:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end20-.Lcst_begin20
.Lcst_begin20:
	.uleb128 .Ltmp459-.Lfunc_begin20        @ >> Call Site 1 <<
	.uleb128 .Ltmp460-.Ltmp459              @   Call between .Ltmp459 and .Ltmp460
	.uleb128 .Ltmp461-.Lfunc_begin20        @     jumps to .Ltmp461
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp462-.Lfunc_begin20        @ >> Call Site 2 <<
	.uleb128 .Ltmp463-.Ltmp462              @   Call between .Ltmp462 and .Ltmp463
	.uleb128 .Ltmp464-.Lfunc_begin20        @     jumps to .Ltmp464
	.byte	1                               @   On action: 1
.Lcst_end20:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase8:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv
	.type	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv,%function
	.code	32                              @ @"_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv"
_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv:
.Lfunc_begin21:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.pad	#16
	sub	sp, sp, #16
	ldr	r1, .LCPI70_0
.LPC70_0:
	add	r1, pc, r1
	str	r1, [sp, #12]
	ldr	r1, .LCPI70_1
.LPC70_1:
	add	r1, pc, r1
	str	r1, [sp, #8]
	add	r1, r0, #24
	str	r1, [sp, #4]
	add	r1, r0, #20
	str	r1, [sp]
.Ltmp465:
	mov	r1, sp
	mov	r2, #1
	bl	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Ltmp466:
@ %bb.1:
	ldr	r3, [sp, #8]
	cmp	r3, #0
	beq	.LBB70_3
@ %bb.2:
.Ltmp471:
	mov	r0, sp
	mov	r2, #3
	mov	r1, r0
	blx	r3
.Ltmp472:
.LBB70_3:
	add	sp, sp, #16
	pop	{r11, pc}
.LBB70_4:
.Ltmp473:
	bl	__clang_call_terminate
.LBB70_5:
.Ltmp467:
	ldr	r3, [sp, #8]
	cmp	r3, #0
	beq	.LBB70_7
@ %bb.6:
.Ltmp468:
	mov	r0, sp
	mov	r2, #3
	mov	r1, r0
	blx	r3
.Ltmp469:
.LBB70_7:
	bl	__cxa_end_cleanup
.LBB70_8:
.Ltmp470:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.9:
.LCPI70_0:
	.long	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE9_M_invokeERKSt9_Any_data-(.LPC70_0+8)
.LCPI70_1:
	.long	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIvEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation-(.LPC70_1+8)
.Lfunc_end70:
	.size	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv, .Lfunc_end70-_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table70:
.Lexception21:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase9-.Lttbaseref9
.Lttbaseref9:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end21-.Lcst_begin21
.Lcst_begin21:
	.uleb128 .Ltmp465-.Lfunc_begin21        @ >> Call Site 1 <<
	.uleb128 .Ltmp466-.Ltmp465              @   Call between .Ltmp465 and .Ltmp466
	.uleb128 .Ltmp467-.Lfunc_begin21        @     jumps to .Ltmp467
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp471-.Lfunc_begin21        @ >> Call Site 2 <<
	.uleb128 .Ltmp472-.Ltmp471              @   Call between .Ltmp471 and .Ltmp472
	.uleb128 .Ltmp473-.Lfunc_begin21        @     jumps to .Ltmp473
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp468-.Lfunc_begin21        @ >> Call Site 3 <<
	.uleb128 .Ltmp469-.Ltmp468              @   Call between .Ltmp468 and .Ltmp469
	.uleb128 .Ltmp470-.Lfunc_begin21        @     jumps to .Ltmp470
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp469-.Lfunc_begin21        @ >> Call Site 4 <<
	.uleb128 .Lfunc_end70-.Ltmp469          @   Call between .Ltmp469 and .Lfunc_end70
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end21:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase9:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv
	.type	_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv,%function
	.code	32                              @ @"_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv"
_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv:
	.fnstart
@ %bb.0:
	mov	r0, #1
	bx	lr
.Lfunc_end71:
	.size	_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv, .Lfunc_end71-_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev,"axG",%progbits,_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev,comdat
	.weak	_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev @ -- Begin function _ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev
	.p2align	2
	.type	_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev,%function
	.code	32                              @ @_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev
_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt19__codecvt_utf8_baseIwED2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end72:
	.size	_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev, .Lfunc_end72-_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_,"axG",%progbits,_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_,comdat
	.weak	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_ @ -- Begin function _ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_
	.p2align	2
	.type	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_,%function
	.code	32                              @ @_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_
_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_:
.Lfunc_begin22:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	.pad	#24
	sub	sp, sp, #24
	mov	r9, r0
	ldrb	r0, [r1, #24]
	mov	r5, r1
	mov	r4, r3
	cmp	r0, #0
	mov	r6, r2
	moveq	r0, #0
	streq	r0, [r5, #12]
	streq	r0, [r5, #16]
	mov	r0, r5
	ldr	r8, .LCPI73_0
.LPC73_0:
	ldr	r8, [pc, r8]
	ldr	r3, [r0], #20
	add	r7, r8, #12
	str	r7, [sp, #16]
.Ltmp474:
	ldr	r2, .LCPI73_1
	add	r1, r5, #12
	mov	r12, #0
	str	r1, [sp]
.LPC73_1:
	add	r2, pc, r2
	stmib	sp, {r0, r2, r12}
	add	r2, sp, #16
	mov	r0, r6
	mov	r1, r4
	bl	_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RjT3_
.Ltmp475:
@ %bb.1:
	cmp	r0, #0
	beq	.LBB73_3
@ %bb.2:
	ldr	r0, [sp, #16]
	str	r0, [r9]
	str	r7, [sp, #16]
	b	.LBB73_10
.LBB73_3:
	ldrb	r0, [r5, #25]
	cmp	r0, #0
	beq	.LBB73_22
@ %bb.4:
	ldr	r0, [r5, #4]
	sub	r2, r0, #12
	ldr	r3, [r0, #-4]
	cmp	r3, #0
	bmi	.LBB73_8
@ %bb.5:
	cmp	r2, r8
	beq	.LBB73_9
@ %bb.6:
	ldr	r2, .LCPI73_2
	sub	r1, r0, #4
.LPC73_2:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB73_19
@ %bb.7:
	add	r2, r3, #1
	str	r2, [r1]
	b	.LBB73_9
.LBB73_8:
.Ltmp476:
	add	r1, sp, #23
	mov	r0, r2
	mov	r2, #0
	bl	_ZNSs4_Rep8_M_cloneERKSaIcEj
.Ltmp477:
.LBB73_9:
	ldr	r7, [sp, #16]
	str	r0, [r9]
.LBB73_10:
	sub	r0, r7, #12
	cmp	r0, r8
	bne	.LBB73_12
.LBB73_11:
	add	sp, sp, #24
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB73_12:
	ldr	r2, .LCPI73_3
	sub	r1, r7, #4
.LPC73_3:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB73_14
@ %bb.13:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB73_17
.LBB73_14:
	dmb	ish
.LBB73_15:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB73_15
@ %bb.16:
	dmb	ish
.LBB73_17:
	cmp	r2, #0
	bgt	.LBB73_11
@ %bb.18:
	bl	_ZdlPv
	add	sp, sp, #24
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB73_19:
	dmb	ish
.LBB73_20:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	add	r2, r2, #1
	strex	r3, r2, [r1]
	cmp	r3, #0
	bne	.LBB73_20
@ %bb.21:
	dmb	ish
	b	.LBB73_9
.LBB73_22:
.Ltmp478:
	ldr	r0, .LCPI73_4
.LPC73_4:
	add	r0, pc, r0
	bl	_ZSt19__throw_range_errorPKc
.Ltmp479:
@ %bb.23:
.LBB73_24:
.Ltmp480:
	add	r0, sp, #16
	bl	_ZNSsD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.25:
.LCPI73_0:
.Ltmp614:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC73_0+8)-.Ltmp614)
.LCPI73_1:
	.long	_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_-(.LPC73_1+8)
.LCPI73_2:
.Ltmp615:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC73_2+8)-.Ltmp615)
.LCPI73_3:
.Ltmp616:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC73_3+8)-.Ltmp616)
.LCPI73_4:
	.long	.L.str.52-(.LPC73_4+8)
.Lfunc_end73:
	.size	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_, .Lfunc_end73-_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE8to_bytesEPKwS7_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table73:
.Lexception22:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end22-.Lcst_begin22
.Lcst_begin22:
	.uleb128 .Ltmp474-.Lfunc_begin22        @ >> Call Site 1 <<
	.uleb128 .Ltmp479-.Ltmp474              @   Call between .Ltmp474 and .Ltmp479
	.uleb128 .Ltmp480-.Lfunc_begin22        @     jumps to .Ltmp480
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp479-.Lfunc_begin22        @ >> Call Site 2 <<
	.uleb128 .Lfunc_end73-.Ltmp479          @   Call between .Ltmp479 and .Lfunc_end73
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end22:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_,"axG",%progbits,_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_,comdat
	.weak	_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_ @ -- Begin function _ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_
	.p2align	2
	.type	_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_,%function
	.code	32                              @ @_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_
_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r12, [r0]
	ldr	lr, [sp, #8]
	ldr	r12, [r12, #8]
	str	lr, [sp, #8]
	ldr	lr, [sp, #12]
	str	lr, [sp, #12]
	ldr	lr, [sp, #16]
	str	lr, [sp, #16]
	ldr	lr, [sp, #20]
	str	lr, [sp, #20]
	pop	{r11, lr}
	bx	r12
.Lfunc_end74:
	.size	_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_, .Lfunc_end74-_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE3outERS0_PKwS4_RS4_PcS6_RS6_
	.fnend
                                        @ -- End function
	.section	.text._ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RjT3_,"axG",%progbits,_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RjT3_,comdat
	.weak	_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RjT3_ @ -- Begin function _ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RjT3_
	.p2align	2
	.type	_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RjT3_,%function
	.code	32                              @ @_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RjT3_
_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RjT3_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#28
	sub	sp, sp, #28
	ldr	r7, [sp, #68]
	mov	r4, r2
	cmp	r0, r1
	beq	.LBB75_31
@ %bb.1:
	mov	r6, r1
	ldr	r1, [sp, #76]
	mov	r11, r3
	str	r0, [sp, #24]
	mov	r5, r0
	ldr	r8, [sp, #72]
	ldr	r0, [r11], r1, asr #1
	ldr	r1, [r0, #32]
	mov	r0, r3
	blx	r1
	mov	r10, r0
	add	r9, r0, #1
	ldr	r0, [r4]
	mov	r7, #0
	mov	r2, r5
	str	r5, [sp, #16]                   @ 4-byte Spill
	ldr	r0, [r0, #-12]
.LBB75_2:                               @ =>This Inner Loop Header: Depth=1
	sub	r1, r6, r2
	asr	r2, r1, #2
	mla	r1, r2, r9, r0
	cmn	r1, #-1073741821
	bhs	.LBB75_56
@ %bb.3:                                @   in Loop: Header=BB75_2 Depth=1
	mul	r2, r2, r9
	cmp	r0, r1
	bhs	.LBB75_5
@ %bb.4:                                @   in Loop: Header=BB75_2 Depth=1
	mov	r1, r2
	mov	r0, r4
	mov	r2, #0
	bl	_ZNSs6appendEjc
	b	.LBB75_7
.LBB75_5:                               @   in Loop: Header=BB75_2 Depth=1
	bls	.LBB75_7
@ %bb.6:                                @   in Loop: Header=BB75_2 Depth=1
	rsb	r2, r2, #0
	mov	r0, r4
	mov	r3, #0
	bl	_ZNSs9_M_mutateEjjj
.LBB75_7:                               @   in Loop: Header=BB75_2 Depth=1
	ldr	r0, [r4]
	ldr	r1, [r0, #-4]
	cmp	r1, #0
	bmi	.LBB75_13
@ %bb.8:                                @   in Loop: Header=BB75_2 Depth=1
	ldr	r2, [r0, #-12]
	cmp	r2, #0
	beq	.LBB75_13
@ %bb.9:                                @   in Loop: Header=BB75_2 Depth=1
	ldr	r2, .LCPI75_3
.LPC75_3:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB75_29
@ %bb.10:                               @   in Loop: Header=BB75_2 Depth=1
	cmp	r1, #1
	blt	.LBB75_12
.LBB75_11:                              @   in Loop: Header=BB75_2 Depth=1
	mov	r0, r4
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	bl	_ZNSs9_M_mutateEjjj
.LBB75_12:                              @   in Loop: Header=BB75_2 Depth=1
	ldr	r0, [r4]
	mvn	r1, #0
	str	r1, [r0, #-4]
.LBB75_13:                              @   in Loop: Header=BB75_2 Depth=1
	add	r1, r0, r7
	str	r1, [sp, #20]
	ldr	r7, [r0, #-12]
	ldr	r1, [r0, #-4]
	cmp	r1, #0
	bmi	.LBB75_19
@ %bb.14:                               @   in Loop: Header=BB75_2 Depth=1
	cmp	r7, #0
	beq	.LBB75_19
@ %bb.15:                               @   in Loop: Header=BB75_2 Depth=1
	ldr	r2, .LCPI75_4
.LPC75_4:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB75_28
@ %bb.16:                               @   in Loop: Header=BB75_2 Depth=1
	cmp	r1, #1
	blt	.LBB75_18
.LBB75_17:                              @   in Loop: Header=BB75_2 Depth=1
	mov	r0, r4
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	bl	_ZNSs9_M_mutateEjjj
.LBB75_18:                              @   in Loop: Header=BB75_2 Depth=1
	ldr	r0, [r4]
	mvn	r1, #0
	str	r1, [r0, #-4]
.LBB75_19:                              @   in Loop: Header=BB75_2 Depth=1
	ldr	r1, [sp, #76]
	mov	r5, r8
	add	r0, r7, r0
	ldr	r2, [sp, #24]
	tst	r1, #1
	add	r3, sp, #24
	ldrne	r1, [r11]
	ldrne	r5, [r1, r8]
	ldr	r1, [sp, #20]
	str	r1, [sp, #4]
	ldr	r1, [sp, #64]
	str	r0, [sp, #8]
	add	r0, sp, #20
	str	r3, [sp]
	mov	r3, r6
	str	r0, [sp, #12]
	mov	r0, r11
	blx	r5
	ldr	r1, [r4]
	ldr	r7, [sp, #20]
	ldr	r2, [r1, #-4]
	cmp	r2, #0
	bmi	.LBB75_25
@ %bb.20:                               @   in Loop: Header=BB75_2 Depth=1
	ldr	r3, [r1, #-12]
	cmp	r3, #0
	beq	.LBB75_25
@ %bb.21:                               @   in Loop: Header=BB75_2 Depth=1
	ldr	r3, .LCPI75_5
.LPC75_5:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB75_30
@ %bb.22:                               @   in Loop: Header=BB75_2 Depth=1
	cmp	r2, #1
	blt	.LBB75_24
.LBB75_23:                              @   in Loop: Header=BB75_2 Depth=1
	mov	r5, r0
	mov	r0, r4
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	bl	_ZNSs9_M_mutateEjjj
	mov	r0, r5
.LBB75_24:                              @   in Loop: Header=BB75_2 Depth=1
	ldr	r1, [r4]
	mvn	r2, #0
	str	r2, [r1, #-4]
.LBB75_25:                              @   in Loop: Header=BB75_2 Depth=1
	ldr	r2, [sp, #24]
	sub	r7, r7, r1
	cmp	r0, #1
	bne	.LBB75_33
@ %bb.26:                               @   in Loop: Header=BB75_2 Depth=1
	cmp	r2, r6
	beq	.LBB75_33
@ %bb.27:                               @   in Loop: Header=BB75_2 Depth=1
	ldr	r0, [r1, #-12]
	sub	r1, r0, r7
	cmp	r1, r10
	ble	.LBB75_2
	b	.LBB75_35
.LBB75_28:                              @   in Loop: Header=BB75_2 Depth=1
	ldr	r1, [r0, #-4]
	dmb	ish
	cmp	r1, #1
	bge	.LBB75_17
	b	.LBB75_18
.LBB75_29:                              @   in Loop: Header=BB75_2 Depth=1
	ldr	r1, [r0, #-4]
	dmb	ish
	cmp	r1, #1
	bge	.LBB75_11
	b	.LBB75_12
.LBB75_30:                              @   in Loop: Header=BB75_2 Depth=1
	ldr	r2, [r1, #-4]
	dmb	ish
	cmp	r2, #1
	bge	.LBB75_23
	b	.LBB75_24
.LBB75_31:
	ldr	r1, [r4]
	ldr	r2, .LCPI75_0
.LPC75_0:
	ldr	r2, [pc, r2]
	ldrb	r0, [r2]
	cmp	r0, #0
	beq	.LBB75_42
@ %bb.32:
	ldr	r3, [r1, #-4]
	b	.LBB75_43
.LBB75_33:
	cmp	r0, #2
	mov	r0, #0
	beq	.LBB75_41
@ %bb.34:
	ldr	r0, [r1, #-12]
.LBB75_35:
	cmn	r7, #-1073741821
	bhs	.LBB75_56
@ %bb.36:
	cmp	r0, r7
	bhs	.LBB75_38
@ %bb.37:
	sub	r1, r7, r0
	mov	r0, r4
	mov	r2, #0
	bl	_ZNSs6appendEjc
	b	.LBB75_40
.LBB75_38:
	bls	.LBB75_40
@ %bb.39:
	sub	r2, r0, r7
	mov	r0, r4
	mov	r1, r7
	mov	r3, #0
	bl	_ZNSs9_M_mutateEjjj
.LBB75_40:
	ldr	r2, [sp, #24]
	mov	r0, #1
.LBB75_41:
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	sub	r1, r2, r1
	ldr	r2, [sp, #68]
	asr	r1, r1, #2
	str	r1, [r2]
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB75_42:
	ldr	r3, [r1, #-4]
	dmb	ish
	ldr	r1, [r4]
.LBB75_43:
	sub	r0, r1, #12
	cmp	r3, #1
	blt	.LBB75_46
@ %bb.44:
	ldr	r5, .LCPI75_1
.LPC75_1:
	ldr	r5, [pc, r5]
	cmp	r0, r5
	bne	.LBB75_48
.LBB75_45:
	add	r0, r5, #12
	str	r0, [r4]
	b	.LBB75_47
.LBB75_46:
	ldr	r2, .LCPI75_2
.LPC75_2:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB75_50
.LBB75_47:
	mov	r0, #0
	str	r0, [r7]
	mov	r0, #1
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB75_48:
	ldrb	r2, [r2]
	sub	r1, r1, #4
	mov	r6, r7
	cmp	r2, #0
	beq	.LBB75_51
@ %bb.49:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB75_54
.LBB75_50:
	mov	r0, #0
	strb	r0, [r1]
	str	r0, [r1, #-12]
	str	r0, [r1, #-4]
	b	.LBB75_47
.LBB75_51:
	dmb	ish
.LBB75_52:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB75_52
@ %bb.53:
	dmb	ish
.LBB75_54:
	cmp	r2, #0
	mov	r7, r6
	bgt	.LBB75_45
@ %bb.55:
	bl	_ZdlPv
	b	.LBB75_45
.LBB75_56:
	ldr	r0, .LCPI75_6
.LPC75_6:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.57:
.LCPI75_0:
.Ltmp617:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC75_0+8)-.Ltmp617)
.LCPI75_1:
.Ltmp618:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC75_1+8)-.Ltmp618)
.LCPI75_2:
.Ltmp619:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC75_2+8)-.Ltmp619)
.LCPI75_3:
.Ltmp620:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC75_3+8)-.Ltmp620)
.LCPI75_4:
.Ltmp621:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC75_4+8)-.Ltmp621)
.LCPI75_5:
.Ltmp622:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC75_5+8)-.Ltmp622)
.LCPI75_6:
	.long	.L.str.45-(.LPC75_6+8)
.Lfunc_end75:
	.size	_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RjT3_, .Lfunc_end75-_ZSt16__do_str_codecvtISswSt7codecvtIwc11__mbstate_tES1_MS2_KFNSt12codecvt_base6resultERS1_PKwS7_RS7_PcS9_RS9_EEbPKT0_SF_RT_RKT1_RT2_RjT3_
	.fnend
                                        @ -- End function
	.section	.text._ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_,"axG",%progbits,_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_,comdat
	.weak	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_ @ -- Begin function _ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_
	.p2align	2
	.type	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_,%function
	.code	32                              @ @_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_
_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_:
.Lfunc_begin23:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	.pad	#24
	sub	sp, sp, #24
	mov	r9, r0
	ldrb	r0, [r1, #24]
	mov	r5, r1
	mov	r4, r3
	cmp	r0, #0
	mov	r6, r2
	moveq	r0, #0
	streq	r0, [r5, #12]
	streq	r0, [r5, #16]
	mov	r0, r5
	ldr	r8, .LCPI76_0
.LPC76_0:
	ldr	r8, [pc, r8]
	ldr	r3, [r0], #20
	add	r7, r8, #12
	str	r7, [sp, #16]
.Ltmp481:
	ldr	r2, .LCPI76_1
	add	r1, r5, #12
	mov	r12, #0
	str	r1, [sp]
.LPC76_1:
	add	r2, pc, r2
	stmib	sp, {r0, r2, r12}
	add	r2, sp, #16
	mov	r0, r6
	mov	r1, r4
	bl	_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RjT3_
.Ltmp482:
@ %bb.1:
	cmp	r0, #0
	beq	.LBB76_3
@ %bb.2:
	ldr	r0, [sp, #16]
	str	r0, [r9]
	str	r7, [sp, #16]
	b	.LBB76_10
.LBB76_3:
	ldrb	r0, [r5, #25]
	cmp	r0, #0
	beq	.LBB76_22
@ %bb.4:
	ldr	r0, [r5, #8]
	sub	r2, r0, #12
	ldr	r3, [r0, #-4]
	cmp	r3, #0
	bmi	.LBB76_8
@ %bb.5:
	cmp	r2, r8
	beq	.LBB76_9
@ %bb.6:
	ldr	r2, .LCPI76_2
	sub	r1, r0, #4
.LPC76_2:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB76_19
@ %bb.7:
	add	r2, r3, #1
	str	r2, [r1]
	b	.LBB76_9
.LBB76_8:
.Ltmp483:
	add	r1, sp, #23
	mov	r0, r2
	mov	r2, #0
	bl	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j
.Ltmp484:
.LBB76_9:
	ldr	r7, [sp, #16]
	str	r0, [r9]
.LBB76_10:
	sub	r0, r7, #12
	cmp	r0, r8
	bne	.LBB76_12
.LBB76_11:
	add	sp, sp, #24
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB76_12:
	ldr	r2, .LCPI76_3
	sub	r1, r7, #4
.LPC76_3:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB76_14
@ %bb.13:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB76_17
.LBB76_14:
	dmb	ish
.LBB76_15:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB76_15
@ %bb.16:
	dmb	ish
.LBB76_17:
	cmp	r2, #0
	bgt	.LBB76_11
@ %bb.18:
	bl	_ZdlPv
	add	sp, sp, #24
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB76_19:
	dmb	ish
.LBB76_20:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	add	r2, r2, #1
	strex	r3, r2, [r1]
	cmp	r3, #0
	bne	.LBB76_20
@ %bb.21:
	dmb	ish
	b	.LBB76_9
.LBB76_22:
.Ltmp485:
	ldr	r0, .LCPI76_4
.LPC76_4:
	add	r0, pc, r0
	bl	_ZSt19__throw_range_errorPKc
.Ltmp486:
@ %bb.23:
.LBB76_24:
.Ltmp487:
	add	r0, sp, #16
	bl	_ZNSbIwSt11char_traitsIwESaIwEED2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.25:
.LCPI76_0:
.Ltmp623:
	.long	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC76_0+8)-.Ltmp623)
.LCPI76_1:
	.long	_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_-(.LPC76_1+8)
.LCPI76_2:
.Ltmp624:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC76_2+8)-.Ltmp624)
.LCPI76_3:
.Ltmp625:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC76_3+8)-.Ltmp625)
.LCPI76_4:
	.long	.L.str.53-(.LPC76_4+8)
.Lfunc_end76:
	.size	_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_, .Lfunc_end76-_ZNSt15wstring_convertISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EEwSaIwESaIcEE10from_bytesEPKcS7_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table76:
.Lexception23:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end23-.Lcst_begin23
.Lcst_begin23:
	.uleb128 .Ltmp481-.Lfunc_begin23        @ >> Call Site 1 <<
	.uleb128 .Ltmp486-.Ltmp481              @   Call between .Ltmp481 and .Ltmp486
	.uleb128 .Ltmp487-.Lfunc_begin23        @     jumps to .Ltmp487
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp486-.Lfunc_begin23        @ >> Call Site 2 <<
	.uleb128 .Lfunc_end76-.Ltmp486          @   Call between .Ltmp486 and .Lfunc_end76
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end23:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_,"axG",%progbits,_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_,comdat
	.weak	_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_ @ -- Begin function _ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_
	.p2align	2
	.type	_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_,%function
	.code	32                              @ @_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_
_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r12, [r0]
	ldr	lr, [sp, #8]
	ldr	r12, [r12, #16]
	str	lr, [sp, #8]
	ldr	lr, [sp, #12]
	str	lr, [sp, #12]
	ldr	lr, [sp, #16]
	str	lr, [sp, #16]
	ldr	lr, [sp, #20]
	str	lr, [sp, #20]
	pop	{r11, lr}
	bx	r12
.Lfunc_end77:
	.size	_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_, .Lfunc_end77-_ZNKSt23__codecvt_abstract_baseIwc11__mbstate_tE2inERS0_PKcS4_RS4_PwS6_RS6_
	.fnend
                                        @ -- End function
	.section	.text._ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RjT3_,"axG",%progbits,_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RjT3_,comdat
	.weak	_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RjT3_ @ -- Begin function _ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RjT3_
	.p2align	2
	.type	_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RjT3_,%function
	.code	32                              @ @_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RjT3_
_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RjT3_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#28
	sub	sp, sp, #28
	ldr	r7, [sp, #68]
	mov	r4, r2
	cmp	r0, r1
	beq	.LBB78_31
@ %bb.1:
	mov	r6, r1
	ldr	r1, [sp, #76]
	mov	r11, r3
	str	r0, [sp, #24]
	mov	r5, r0
	ldr	r8, [sp, #72]
	ldr	r0, [r11], r1, asr #1
	ldr	r1, [r0, #32]
	mov	r0, r3
	blx	r1
	mov	r10, r0
	add	r9, r0, #1
	ldr	r0, [r4]
	mov	r7, #0
	mov	r2, r5
	str	r5, [sp, #16]                   @ 4-byte Spill
	ldr	r0, [r0, #-12]
.LBB78_2:                               @ =>This Inner Loop Header: Depth=1
	sub	r2, r6, r2
	mla	r1, r2, r9, r0
	cmn	r1, #-268435455
	bhs	.LBB78_56
@ %bb.3:                                @   in Loop: Header=BB78_2 Depth=1
	mul	r2, r2, r9
	cmp	r0, r1
	bhs	.LBB78_5
@ %bb.4:                                @   in Loop: Header=BB78_2 Depth=1
	mov	r1, r2
	mov	r0, r4
	mov	r2, #0
	bl	_ZNSbIwSt11char_traitsIwESaIwEE6appendEjw
	b	.LBB78_7
.LBB78_5:                               @   in Loop: Header=BB78_2 Depth=1
	bls	.LBB78_7
@ %bb.6:                                @   in Loop: Header=BB78_2 Depth=1
	rsb	r2, r2, #0
	mov	r0, r4
	mov	r3, #0
	bl	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
.LBB78_7:                               @   in Loop: Header=BB78_2 Depth=1
	ldr	r0, [r4]
	ldr	r1, [r0, #-4]
	cmp	r1, #0
	bmi	.LBB78_13
@ %bb.8:                                @   in Loop: Header=BB78_2 Depth=1
	ldr	r2, [r0, #-12]
	cmp	r2, #0
	beq	.LBB78_13
@ %bb.9:                                @   in Loop: Header=BB78_2 Depth=1
	ldr	r2, .LCPI78_3
.LPC78_3:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB78_29
@ %bb.10:                               @   in Loop: Header=BB78_2 Depth=1
	cmp	r1, #1
	blt	.LBB78_12
.LBB78_11:                              @   in Loop: Header=BB78_2 Depth=1
	mov	r0, r4
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	bl	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
.LBB78_12:                              @   in Loop: Header=BB78_2 Depth=1
	ldr	r0, [r4]
	mvn	r1, #0
	str	r1, [r0, #-4]
.LBB78_13:                              @   in Loop: Header=BB78_2 Depth=1
	add	r1, r0, r7, lsl #2
	str	r1, [sp, #20]
	ldr	r7, [r0, #-12]
	ldr	r1, [r0, #-4]
	cmp	r1, #0
	bmi	.LBB78_19
@ %bb.14:                               @   in Loop: Header=BB78_2 Depth=1
	cmp	r7, #0
	beq	.LBB78_19
@ %bb.15:                               @   in Loop: Header=BB78_2 Depth=1
	ldr	r2, .LCPI78_4
.LPC78_4:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB78_28
@ %bb.16:                               @   in Loop: Header=BB78_2 Depth=1
	cmp	r1, #1
	blt	.LBB78_18
.LBB78_17:                              @   in Loop: Header=BB78_2 Depth=1
	mov	r0, r4
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	bl	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
.LBB78_18:                              @   in Loop: Header=BB78_2 Depth=1
	ldr	r0, [r4]
	mvn	r1, #0
	str	r1, [r0, #-4]
.LBB78_19:                              @   in Loop: Header=BB78_2 Depth=1
	ldr	r1, [sp, #76]
	mov	r5, r8
	add	r0, r0, r7, lsl #2
	ldr	r2, [sp, #24]
	tst	r1, #1
	add	r3, sp, #24
	ldrne	r1, [r11]
	ldrne	r5, [r1, r8]
	ldr	r1, [sp, #20]
	str	r1, [sp, #4]
	ldr	r1, [sp, #64]
	str	r0, [sp, #8]
	add	r0, sp, #20
	str	r3, [sp]
	mov	r3, r6
	str	r0, [sp, #12]
	mov	r0, r11
	blx	r5
	ldr	r1, [r4]
	ldr	r7, [sp, #20]
	ldr	r2, [r1, #-4]
	cmp	r2, #0
	bmi	.LBB78_25
@ %bb.20:                               @   in Loop: Header=BB78_2 Depth=1
	ldr	r3, [r1, #-12]
	cmp	r3, #0
	beq	.LBB78_25
@ %bb.21:                               @   in Loop: Header=BB78_2 Depth=1
	ldr	r3, .LCPI78_5
.LPC78_5:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB78_30
@ %bb.22:                               @   in Loop: Header=BB78_2 Depth=1
	cmp	r2, #1
	blt	.LBB78_24
.LBB78_23:                              @   in Loop: Header=BB78_2 Depth=1
	mov	r5, r0
	mov	r0, r4
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	bl	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
	mov	r0, r5
.LBB78_24:                              @   in Loop: Header=BB78_2 Depth=1
	ldr	r1, [r4]
	mvn	r2, #0
	str	r2, [r1, #-4]
.LBB78_25:                              @   in Loop: Header=BB78_2 Depth=1
	sub	r2, r7, r1
	cmp	r0, #1
	asr	r7, r2, #2
	ldr	r2, [sp, #24]
	bne	.LBB78_33
@ %bb.26:                               @   in Loop: Header=BB78_2 Depth=1
	cmp	r2, r6
	beq	.LBB78_33
@ %bb.27:                               @   in Loop: Header=BB78_2 Depth=1
	ldr	r0, [r1, #-12]
	sub	r1, r0, r7
	cmp	r1, r10
	ble	.LBB78_2
	b	.LBB78_35
.LBB78_28:                              @   in Loop: Header=BB78_2 Depth=1
	ldr	r1, [r0, #-4]
	dmb	ish
	cmp	r1, #1
	bge	.LBB78_17
	b	.LBB78_18
.LBB78_29:                              @   in Loop: Header=BB78_2 Depth=1
	ldr	r1, [r0, #-4]
	dmb	ish
	cmp	r1, #1
	bge	.LBB78_11
	b	.LBB78_12
.LBB78_30:                              @   in Loop: Header=BB78_2 Depth=1
	ldr	r2, [r1, #-4]
	dmb	ish
	cmp	r2, #1
	bge	.LBB78_23
	b	.LBB78_24
.LBB78_31:
	ldr	r1, [r4]
	ldr	r2, .LCPI78_0
.LPC78_0:
	ldr	r2, [pc, r2]
	ldrb	r0, [r2]
	cmp	r0, #0
	beq	.LBB78_42
@ %bb.32:
	ldr	r3, [r1, #-4]
	b	.LBB78_43
.LBB78_33:
	cmp	r0, #2
	mov	r0, #0
	beq	.LBB78_41
@ %bb.34:
	ldr	r0, [r1, #-12]
.LBB78_35:
	cmn	r7, #-268435455
	bhs	.LBB78_56
@ %bb.36:
	cmp	r0, r7
	bhs	.LBB78_38
@ %bb.37:
	sub	r1, r7, r0
	mov	r0, r4
	mov	r2, #0
	bl	_ZNSbIwSt11char_traitsIwESaIwEE6appendEjw
	b	.LBB78_40
.LBB78_38:
	bls	.LBB78_40
@ %bb.39:
	sub	r2, r0, r7
	mov	r0, r4
	mov	r1, r7
	mov	r3, #0
	bl	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
.LBB78_40:
	ldr	r2, [sp, #24]
	mov	r0, #1
.LBB78_41:
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	sub	r1, r2, r1
	ldr	r2, [sp, #68]
	str	r1, [r2]
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB78_42:
	ldr	r3, [r1, #-4]
	dmb	ish
	ldr	r1, [r4]
.LBB78_43:
	sub	r0, r1, #12
	cmp	r3, #1
	blt	.LBB78_46
@ %bb.44:
	ldr	r5, .LCPI78_1
.LPC78_1:
	ldr	r5, [pc, r5]
	cmp	r0, r5
	bne	.LBB78_48
.LBB78_45:
	add	r0, r5, #12
	str	r0, [r4]
	b	.LBB78_47
.LBB78_46:
	ldr	r2, .LCPI78_2
.LPC78_2:
	ldr	r2, [pc, r2]
	cmp	r0, r2
	bne	.LBB78_50
.LBB78_47:
	mov	r0, #0
	str	r0, [r7]
	mov	r0, #1
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB78_48:
	ldrb	r2, [r2]
	sub	r1, r1, #4
	mov	r6, r7
	cmp	r2, #0
	beq	.LBB78_51
@ %bb.49:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB78_54
.LBB78_50:
	mov	r0, #0
	str	r0, [r1, #-12]
	str	r0, [r1, #-4]
	str	r0, [r1]
	b	.LBB78_47
.LBB78_51:
	dmb	ish
.LBB78_52:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB78_52
@ %bb.53:
	dmb	ish
.LBB78_54:
	cmp	r2, #0
	mov	r7, r6
	bgt	.LBB78_45
@ %bb.55:
	bl	_ZdlPv
	b	.LBB78_45
.LBB78_56:
	ldr	r0, .LCPI78_6
.LPC78_6:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.57:
.LCPI78_0:
.Ltmp626:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC78_0+8)-.Ltmp626)
.LCPI78_1:
.Ltmp627:
	.long	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC78_1+8)-.Ltmp627)
.LCPI78_2:
.Ltmp628:
	.long	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC78_2+8)-.Ltmp628)
.LCPI78_3:
.Ltmp629:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC78_3+8)-.Ltmp629)
.LCPI78_4:
.Ltmp630:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC78_4+8)-.Ltmp630)
.LCPI78_5:
.Ltmp631:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC78_5+8)-.Ltmp631)
.LCPI78_6:
	.long	.L.str.45-(.LPC78_6+8)
.Lfunc_end78:
	.size	_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RjT3_, .Lfunc_end78-_ZSt16__do_str_codecvtISbIwSt11char_traitsIwESaIwEEcSt7codecvtIwc11__mbstate_tES5_MS6_KFNSt12codecvt_base6resultERS5_PKcSB_RSB_PwSD_RSD_EEbPKT0_SJ_RT_RKT1_RT2_RjT3_
	.fnend
                                        @ -- End function
	.section	.text._ZNSbIwSt11char_traitsIwESaIwEE6appendEjw,"axG",%progbits,_ZNSbIwSt11char_traitsIwESaIwEE6appendEjw,comdat
	.weak	_ZNSbIwSt11char_traitsIwESaIwEE6appendEjw @ -- Begin function _ZNSbIwSt11char_traitsIwESaIwEE6appendEjw
	.p2align	2
	.type	_ZNSbIwSt11char_traitsIwESaIwEE6appendEjw,%function
	.code	32                              @ @_ZNSbIwSt11char_traitsIwESaIwEE6appendEjw
_ZNSbIwSt11char_traitsIwESaIwEE6appendEjw:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.pad	#8
	sub	sp, sp, #8
	cmp	r1, #0
	beq	.LBB79_18
@ %bb.1:
	ldr	r6, [r0]
	mov	r5, r1
	mov	r8, r2
	mvn	r2, #-268435455
	ldr	r1, [r6, #-12]
	sub	r2, r2, r1
	cmp	r2, r5
	blo	.LBB79_27
@ %bb.2:
	add	r7, r1, r5
	ldr	r1, [r6, #-8]
	cmp	r7, r1
	bhi	.LBB79_7
@ %bb.3:
	ldr	r1, .LCPI79_0
.LPC79_0:
	ldr	r1, [pc, r1]
	ldrb	r1, [r1]
	cmp	r1, #0
	beq	.LBB79_5
@ %bb.4:
	ldr	r1, [r6, #-4]
	cmp	r1, #1
	bge	.LBB79_6
	b	.LBB79_14
.LBB79_5:
	ldr	r1, [r6, #-4]
	dmb	ish
	ldr	r6, [r0]
	cmp	r1, #1
	blt	.LBB79_14
.LBB79_6:
	ldr	r1, [r6, #-8]
.LBB79_7:
	cmp	r1, r7
	bhs	.LBB79_9
@ %bb.8:
	mov	r1, r7
	b	.LBB79_12
.LBB79_9:
	ldr	r2, .LCPI79_1
.LPC79_1:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB79_11
@ %bb.10:
	ldr	r2, [r6, #-4]
	cmp	r2, #1
	bge	.LBB79_12
	b	.LBB79_14
.LBB79_11:
	ldr	r2, [r6, #-4]
	dmb	ish
	ldr	r6, [r0]
	cmp	r2, #1
	blt	.LBB79_14
.LBB79_12:
	ldr	r2, [r6, #-12]!
	mov	r4, r0
	sub	r2, r1, r2
	add	r1, sp, #7
	mov	r0, r6
	bl	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j
	ldr	r2, [r4]
	mov	r6, r0
	ldr	r3, .LCPI79_2
	mov	r0, r4
	sub	r1, r2, #12
.LPC79_2:
	ldr	r3, [pc, r3]
	cmp	r1, r3
	bne	.LBB79_20
.LBB79_13:
	str	r6, [r0]
.LBB79_14:
	ldr	r1, [r6, #-12]
	cmp	r5, #1
	add	r1, r6, r1, lsl #2
	bne	.LBB79_16
@ %bb.15:
	str	r8, [r1]
	b	.LBB79_17
.LBB79_16:
	mov	r4, r0
	mov	r0, r1
	mov	r1, r8
	mov	r2, r5
	bl	wmemset
	ldr	r6, [r4]
	mov	r0, r4
.LBB79_17:
	ldr	r2, .LCPI79_4
	sub	r1, r6, #12
.LPC79_4:
	ldr	r2, [pc, r2]
	cmp	r1, r2
	bne	.LBB79_19
.LBB79_18:
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}
.LBB79_19:
	mov	r1, #0
	str	r7, [r6, #-12]
	str	r1, [r6, r7, lsl #2]
	str	r1, [r6, #-4]
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}
.LBB79_20:
	ldr	r3, .LCPI79_3
	sub	r12, r2, #4
.LPC79_3:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB79_22
@ %bb.21:
	ldr	lr, [r12]
	sub	r2, lr, #1
	str	r2, [r12]
	b	.LBB79_25
.LBB79_22:
	dmb	ish
.LBB79_23:                              @ =>This Inner Loop Header: Depth=1
	ldrex	lr, [r12]
	sub	r2, lr, #1
	strex	r3, r2, [r12]
	cmp	r3, #0
	bne	.LBB79_23
@ %bb.24:
	dmb	ish
.LBB79_25:
	cmp	lr, #0
	bgt	.LBB79_13
@ %bb.26:
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r4
	b	.LBB79_13
.LBB79_27:
	ldr	r0, .LCPI79_5
.LPC79_5:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.28:
.LCPI79_0:
.Ltmp632:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC79_0+8)-.Ltmp632)
.LCPI79_1:
.Ltmp633:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC79_1+8)-.Ltmp633)
.LCPI79_2:
.Ltmp634:
	.long	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC79_2+8)-.Ltmp634)
.LCPI79_3:
.Ltmp635:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC79_3+8)-.Ltmp635)
.LCPI79_4:
.Ltmp636:
	.long	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC79_4+8)-.Ltmp636)
.LCPI79_5:
	.long	.L.str.35-(.LPC79_5+8)
.Lfunc_end79:
	.size	_ZNSbIwSt11char_traitsIwESaIwEE6appendEjw, .Lfunc_end79-_ZNSbIwSt11char_traitsIwESaIwEE6appendEjw
	.fnend
                                        @ -- End function
	.section	.text._ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j,"axG",%progbits,_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j,comdat
	.weak	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j @ -- Begin function _ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j
	.p2align	2
	.type	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j,%function
	.code	32                              @ @_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j
_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	ldr	r5, [r0]
	mov	r4, r0
	add	r0, r5, r2
	cmn	r0, #-268435455
	bhs	.LBB80_12
@ %bb.1:
	ldr	r1, [r4, #4]
	mov	r6, r0
	cmp	r0, r1, lsl #1
	lsllo	r6, r1, #1
	cmp	r0, r1
	movls	r6, r0
	cmp	r6, r1
	movhi	r1, #32
	lsl	r0, r6, #2
	addhi	r1, r1, r6, lsl #2
	cmphi	r1, #4096
	bls	.LBB80_3
@ %bb.2:
	movw	r0, #4092
	and	r0, r1, r0
	rsb	r0, r0, #4096
	add	r6, r6, r0, lsr #2
	cmn	r6, #-268435454
	mvnhs	r6, #-268435455
	lsl	r0, r6, #2
.LBB80_3:
	add	r0, r0, #16
	cmn	r0, #1
	ble	.LBB80_10
@ %bb.4:
	bl	_Znwj
	mov	r7, #0
	cmp	r5, #0
	strd	r6, r7, [r0, #4]
	beq	.LBB80_8
@ %bb.5:
	add	r1, r4, #12
	add	r2, r0, #12
	cmp	r5, #1
	bne	.LBB80_7
@ %bb.6:
	ldr	r1, [r1]
	str	r1, [r2]
	b	.LBB80_8
.LBB80_7:
	mov	r6, r0
	mov	r0, r2
	mov	r2, r5
	bl	wmemcpy
	mov	r0, r6
.LBB80_8:
	ldr	r1, .LCPI80_0
.LPC80_0:
	ldr	r1, [pc, r1]
	cmp	r0, r1
	bne	.LBB80_11
@ %bb.9:
	add	r0, r0, #12
	pop	{r4, r5, r6, r7, r11, pc}
.LBB80_10:
	bl	_ZSt17__throw_bad_allocv
.LBB80_11:
	ldr	r2, [r4]
	mov	r1, #0
	str	r2, [r0]
	str	r1, [r0, #8]
	add	r2, r0, r2, lsl #2
	str	r1, [r2, #12]
	add	r0, r0, #12
	pop	{r4, r5, r6, r7, r11, pc}
.LBB80_12:
	ldr	r0, .LCPI80_1
.LPC80_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.13:
.LCPI80_0:
.Ltmp637:
	.long	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC80_0+8)-.Ltmp637)
.LCPI80_1:
	.long	.L.str.31-(.LPC80_1+8)
.Lfunc_end80:
	.size	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j, .Lfunc_end80-_ZNSbIwSt11char_traitsIwESaIwEE4_Rep8_M_cloneERKS1_j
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
	bhi	.LBB81_4
@ %bb.1:
	ldr	r0, .LCPI81_0
.LPC81_0:
	ldr	r0, [pc, r0]
	ldrb	r0, [r0]
	cmp	r0, #0
	beq	.LBB81_20
@ %bb.2:
	ldr	r0, [r6, #-4]
	cmp	r0, #1
	blt	.LBB81_21
.LBB81_3:
	ldr	r6, [r4]
.LBB81_4:
	cmn	r7, #-268435455
	str	r4, [sp, #8]                    @ 4-byte Spill
	bhs	.LBB81_36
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
	bls	.LBB81_7
@ %bb.6:
	movw	r0, #4092
	and	r0, r1, r0
	rsb	r0, r0, #4096
	add	r4, r4, r0, lsr #2
	cmn	r4, #-268435454
	mvnhs	r4, #-268435455
	lsl	r0, r4, #2
.LBB81_7:
	add	r0, r0, #16
	cmn	r0, #1
	ble	.LBB81_28
@ %bb.8:
	bl	_Znwj
	mov	r9, r0
	cmp	r5, #0
	mov	r1, #0
	str	r4, [r9, #4]
	str	r1, [r9, #8]
	beq	.LBB81_11
@ %bb.9:
	ldr	r4, [sp, #8]                    @ 4-byte Reload
	add	r0, r9, #12
	cmp	r5, #1
	bne	.LBB81_12
@ %bb.10:
	ldr	r1, [r6]
	str	r1, [r0]
	b	.LBB81_13
.LBB81_11:
	ldr	r4, [sp, #8]                    @ 4-byte Reload
	b	.LBB81_13
.LBB81_12:
	mov	r1, r6
	mov	r2, r5
	bl	wmemcpy
	ldr	r6, [r4]
.LBB81_13:
	cmp	r8, r10
	ldrne	r2, [sp, #4]                    @ 4-byte Reload
	cmpne	r2, #0
	bne	.LBB81_18
.LBB81_14:
	ldr	r1, .LCPI81_1
	sub	r0, r6, #12
.LPC81_1:
	ldr	r1, [pc, r1]
	cmp	r0, r1
	bne	.LBB81_29
.LBB81_15:
	add	r3, r9, #12
	str	r3, [r4]
.LBB81_16:
	ldr	r1, .LCPI81_3
	sub	r0, r3, #12
.LPC81_3:
	ldr	r1, [pc, r1]
	cmp	r0, r1
	bne	.LBB81_27
@ %bb.17:
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB81_18:
	ldr	r3, [sp]                        @ 4-byte Reload
	add	r0, r6, r5, lsl #2
	add	r1, r0, r11, lsl #2
	add	r0, r9, r5, lsl #2
	cmp	r2, #1
	add	r0, r0, r3, lsl #2
	add	r0, r0, #12
	bne	.LBB81_25
@ %bb.19:
	ldr	r1, [r1]
	str	r1, [r0]
	b	.LBB81_14
.LBB81_20:
	ldr	r0, [r6, #-4]
	dmb	ish
	cmp	r0, #1
	bge	.LBB81_3
.LBB81_21:
	ldr	r6, [sp]                        @ 4-byte Reload
	ldr	r3, [r4]
	cmp	r6, r11
	beq	.LBB81_16
@ %bb.22:
	cmp	r8, r10
	ldrne	r2, [sp, #4]                    @ 4-byte Reload
	cmpne	r2, #0
	beq	.LBB81_16
@ %bb.23:
	add	r0, r3, r5, lsl #2
	cmp	r2, #1
	add	r1, r0, r11, lsl #2
	add	r0, r0, r6, lsl #2
	bne	.LBB81_26
@ %bb.24:
	ldr	r1, [r1]
	str	r1, [r0]
	b	.LBB81_16
.LBB81_25:
	bl	wmemcpy
	ldr	r6, [r4]
	b	.LBB81_14
.LBB81_26:
	bl	wmemmove
	ldr	r3, [r4]
	b	.LBB81_16
.LBB81_27:
	mov	r0, #0
	str	r7, [r3, #-12]
	str	r0, [r3, r7, lsl #2]
	str	r0, [r3, #-4]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB81_28:
	bl	_ZSt17__throw_bad_allocv
.LBB81_29:
	ldr	r2, .LCPI81_2
	sub	r1, r6, #4
.LPC81_2:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB81_31
@ %bb.30:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	b	.LBB81_34
.LBB81_31:
	dmb	ish
.LBB81_32:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r6, r3, [r1]
	cmp	r6, #0
	bne	.LBB81_32
@ %bb.33:
	dmb	ish
.LBB81_34:
	cmp	r2, #0
	bgt	.LBB81_15
@ %bb.35:
	bl	_ZdlPv
	b	.LBB81_15
.LBB81_36:
	ldr	r0, .LCPI81_4
.LPC81_4:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.37:
.LCPI81_0:
.Ltmp638:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC81_0+8)-.Ltmp638)
.LCPI81_1:
.Ltmp639:
	.long	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC81_1+8)-.Ltmp639)
.LCPI81_2:
.Ltmp640:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC81_2+8)-.Ltmp640)
.LCPI81_3:
.Ltmp641:
	.long	_ZNSbIwSt11char_traitsIwESaIwEE4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC81_3+8)-.Ltmp641)
.LCPI81_4:
	.long	.L.str.31-(.LPC81_4+8)
.Lfunc_end81:
	.size	_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj, .Lfunc_end81-_ZNSbIwSt11char_traitsIwESaIwEE9_M_mutateEjjj
	.fnend
                                        @ -- End function
	.section	.text._ZSt9to_stringi,"axG",%progbits,_ZSt9to_stringi,comdat
	.weak	_ZSt9to_stringi                 @ -- Begin function _ZSt9to_stringi
	.p2align	2
	.type	_ZSt9to_stringi,%function
	.code	32                              @ @_ZSt9to_stringi
_ZSt9to_stringi:
.Lfunc_begin24:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	cmp	r1, #0
	mov	r4, r1
	mov	r9, r1
	rsbmi	r4, r9, #0
	mov	r8, r0
	mov	r5, #1
	cmp	r4, #10
	blo	.LBB82_9
@ %bb.1:
	movw	r1, #5977
	movw	r2, #34463
	mov	r5, #4
	movw	r0, #10000
	movt	r1, #53687
	movt	r2, #1
	mov	r3, r4
.LBB82_2:                               @ =>This Inner Loop Header: Depth=1
	cmp	r3, #99
	bls	.LBB82_7
@ %bb.3:                                @   in Loop: Header=BB82_2 Depth=1
	lsr	r7, r3, #3
	cmp	r7, #124
	bls	.LBB82_8
@ %bb.4:                                @   in Loop: Header=BB82_2 Depth=1
	cmp	r3, r0
	blo	.LBB82_9
@ %bb.5:                                @   in Loop: Header=BB82_2 Depth=1
	umull	r7, r6, r3, r1
	add	r5, r5, #4
	cmp	r3, r2
	lsr	r7, r6, #13
	mov	r3, r7
	bhi	.LBB82_2
@ %bb.6:
	sub	r5, r5, #3
	b	.LBB82_9
.LBB82_7:
	sub	r5, r5, #2
	b	.LBB82_9
.LBB82_8:
	sub	r5, r5, #1
.LBB82_9:
	ldr	r0, .LCPI82_0
	add	r7, r5, r9, lsr #31
	cmp	r7, #0
.LPC82_0:
	ldr	r0, [pc, r0]
	beq	.LBB82_15
@ %bb.10:
	cmn	r7, #-1073741821
	bhs	.LBB82_34
@ %bb.11:
	movw	r0, #4068
	cmp	r7, r0
	mov	r6, r7
	blo	.LBB82_13
@ %bb.12:
	add	r0, r7, #29
	bfc	r0, #12, #20
	sub	r0, r7, r0
	add	r6, r0, #4096
	cmn	r6, #-1073741820
	mvnhs	r6, #-1073741821
.LBB82_13:
	add	r0, r6, #13
	bl	_Znwj
	add	r11, r0, #12
	mov	r10, r0
	cmp	r7, #1
	mov	r1, #0
	str	r6, [r10, #4]
	str	r1, [r10, #8]
	bne	.LBB82_16
@ %bb.14:
	mov	r0, #45
	strb	r0, [r11]
	b	.LBB82_17
.LBB82_15:
	add	r11, r0, #12
	b	.LBB82_18
.LBB82_16:
	mov	r0, r11
	mov	r1, #45
	mov	r2, r7
	bl	memset
.LBB82_17:
	ldr	r0, .LCPI82_1
.LPC82_1:
	ldr	r0, [pc, r0]
	cmp	r10, r0
	bne	.LBB82_33
.LBB82_18:
	str	r11, [r8]
	ldr	r0, [r11, #-4]
	cmp	r0, #0
	bmi	.LBB82_25
@ %bb.19:
	ldr	r1, [r11, #-12]
	cmp	r1, #0
	beq	.LBB82_25
@ %bb.20:
	ldr	r1, .LCPI82_2
.LPC82_2:
	ldr	r1, [pc, r1]
	ldrb	r1, [r1]
	cmp	r1, #0
	beq	.LBB82_22
@ %bb.21:
	cmp	r0, #1
	bge	.LBB82_23
	b	.LBB82_24
.LBB82_22:
	ldr	r0, [r11, #-4]
	dmb	ish
	cmp	r0, #1
	blt	.LBB82_24
.LBB82_23:
.Ltmp488:
	mov	r0, r8
	mov	r1, #0
	mov	r2, #0
	mov	r3, #0
	bl	_ZNSs9_M_mutateEjjj
.Ltmp489:
.LBB82_24:
	ldr	r11, [r8]
	mvn	r0, #0
	str	r0, [r11, #-4]
.LBB82_25:
	ldr	r0, .LCPI82_3
	lsr	r12, r9, #31
	cmp	r4, #100
.LPC82_3:
	add	r0, pc, r0
	blo	.LBB82_28
@ %bb.26:
	add	r1, r5, r12
	movw	r7, #34079
	add	r1, r1, r11
	movt	r7, #20971
	sub	r3, r1, #1
	mov	r5, #100
	movw	r1, #9999
.LBB82_27:                              @ =>This Inner Loop Header: Depth=1
	umull	r2, r6, r4, r7
	cmp	r4, r1
	lsr	r2, r6, #5
	mls	r6, r2, r5, r4
	mov	r4, r2
	add	r6, r0, r6, lsl #1
	ldrh	r6, [r6]
	strh	r6, [r3, #-1]
	sub	r3, r3, #2
	bhi	.LBB82_27
	b	.LBB82_29
.LBB82_28:
	mov	r2, r4
.LBB82_29:
	add	r1, r11, r12
	cmp	r2, #10
	blo	.LBB82_31
@ %bb.30:
	ldrb	r2, [r0, r2, lsl #1]!
	ldrb	r0, [r0, #1]
	strb	r0, [r1, #1]
	b	.LBB82_32
.LBB82_31:
	orr	r2, r2, #48
.LBB82_32:
	strb	r2, [r1]
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB82_33:
	mov	r0, #0
	str	r7, [r10]
	str	r0, [r10, #8]
	strb	r0, [r11, r7]
	b	.LBB82_18
.LBB82_34:
	ldr	r0, .LCPI82_4
.LPC82_4:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.LBB82_35:
.Ltmp490:
	mov	r0, r8
	bl	_ZNSsD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.36:
.LCPI82_0:
.Ltmp642:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC82_0+8)-.Ltmp642)
.LCPI82_1:
.Ltmp643:
	.long	_ZNSs4_Rep20_S_empty_rep_storageE(GOT_PREL)-((.LPC82_1+8)-.Ltmp643)
.LCPI82_2:
.Ltmp644:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC82_2+8)-.Ltmp644)
.LCPI82_3:
	.long	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits-(.LPC82_3+8)
.LCPI82_4:
	.long	.L.str.31-(.LPC82_4+8)
.Lfunc_end82:
	.size	_ZSt9to_stringi, .Lfunc_end82-_ZSt9to_stringi
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table82:
.Lexception24:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end24-.Lcst_begin24
.Lcst_begin24:
	.uleb128 .Lfunc_begin24-.Lfunc_begin24  @ >> Call Site 1 <<
	.uleb128 .Ltmp488-.Lfunc_begin24        @   Call between .Lfunc_begin24 and .Ltmp488
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp488-.Lfunc_begin24        @ >> Call Site 2 <<
	.uleb128 .Ltmp489-.Ltmp488              @   Call between .Ltmp488 and .Ltmp489
	.uleb128 .Ltmp490-.Lfunc_begin24        @     jumps to .Ltmp490
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp489-.Lfunc_begin24        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end82-.Ltmp489          @   Call between .Ltmp489 and .Lfunc_end82
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end24:
	.p2align	2
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%d "
	.size	.L.str, 4

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"yz"
	.size	.L.str.1, 3

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"%s %s %zu\n"
	.size	.L.str.2, 11

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"q"
	.size	.L.str.3, 2

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"rs"
	.size	.L.str.4, 3

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"s"
	.size	.L.str.5, 2

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"/none/x"
	.size	.L.str.6, 8

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"failure "
	.size	.L.str.7, 9

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"a"
	.size	.L.str.8, 2

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"exception "
	.size	.L.str.9, 11

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"own"
	.size	.L.str.10, 4

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"disk"
	.size	.L.str.11, 5

	.type	_ZZ4mainE3cat,%object           @ @_ZZ4mainE3cat
	.data
	.p2align	2, 0x0
_ZZ4mainE3cat:
	.long	_ZTV3Cat+8
	.size	_ZZ4mainE3cat, 4

	.type	_ZTV3Cat,%object                @ @_ZTV3Cat
	.section	.data.rel.ro._ZTV3Cat,"awG",%progbits,_ZTV3Cat,comdat
	.weak	_ZTV3Cat
	.p2align	2, 0x0
_ZTV3Cat:
	.long	0
	.long	_ZTI3Cat
	.long	_ZNSt3_V214error_categoryD2Ev
	.long	_ZN3CatD0Ev
	.long	_ZNK3Cat4nameEv
	.long	_ZNK3Cat7messageEi
	.long	_ZNKSt3_V214error_category10_M_messageEi
	.long	_ZNKSt3_V214error_category23default_error_conditionEi
	.long	_ZNKSt3_V214error_category10equivalentEiRKSt15error_condition
	.long	_ZNKSt3_V214error_category10equivalentERKSt10error_codei
	.size	_ZTV3Cat, 40

	.type	_ZGVZ4mainE3cat,%object         @ @_ZGVZ4mainE3cat
	.local	_ZGVZ4mainE3cat
	.comm	_ZGVZ4mainE3cat,4,4
	.hidden	__dso_handle
	.type	.L.str.12,%object               @ @.str.12
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.12:
	.asciz	"bad "
	.size	.L.str.12, 5

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"arg"
	.size	.L.str.13, 4

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"zz"
	.size	.L.str.14, 3

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"abc"
	.size	.L.str.15, 4

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"one\ntwo words\n\nend"
	.size	.L.str.16, 19

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"["
	.size	.L.str.17, 2

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"]"
	.size	.L.str.18, 2

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"old.txt"
	.size	.L.str.19, 8

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"hi "
	.size	.L.str.20, 4

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"2.5"
	.size	.L.str.21, 4

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"a\"b"
	.size	.L.str.22, 4

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"10110"
	.size	.L.str.23, 6

	.type	.L.str.24,%object               @ @.str.24
	.section	.rodata.str2.2,"aMS",%progbits,2
	.p2align	1, 0x0
.L.str.24:
	.short	97                              @ 0x61
	.short	98                              @ 0x62
	.short	0                               @ 0x0
	.size	.L.str.24, 6

	.type	.L.str.25,%object               @ @.str.25
	.p2align	1, 0x0
.L.str.25:
	.short	99                              @ 0x63
	.short	0                               @ 0x0
	.size	.L.str.25, 4

	.type	.L.str.27,%object               @ @.str.27
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.27:
	.asciz	"later"
	.size	.L.str.27, 6

	.type	.L.str.28,%object               @ @.str.28
	.section	.rodata.str4.4,"aMS",%progbits,4
	.p2align	2, 0x0
.L.str.28:
	.long	233                             @ 0xe9
	.long	0                               @ 0x0
	.size	.L.str.28, 8

	.type	.L.str.29,%object               @ @.str.29
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.29:
	.asciz	"\303\251"
	.size	.L.str.29, 3

	.type	_ZTS3Cat,%object                @ @_ZTS3Cat
	.section	.rodata._ZTS3Cat,"aG",%progbits,_ZTS3Cat,comdat
	.weak	_ZTS3Cat
_ZTS3Cat:
	.asciz	"3Cat"
	.size	_ZTS3Cat, 5

	.type	_ZTI3Cat,%object                @ @_ZTI3Cat
	.section	.data.rel.ro._ZTI3Cat,"awG",%progbits,_ZTI3Cat,comdat
	.weak	_ZTI3Cat
	.p2align	2, 0x0
_ZTI3Cat:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTS3Cat
	.long	_ZTINSt3_V214error_categoryE
	.size	_ZTI3Cat, 12

	.type	.L.str.30,%object               @ @.str.30
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.30:
	.asciz	"basic_string::_S_construct null not valid"
	.size	.L.str.30, 42

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"basic_string::_S_create"
	.size	.L.str.31, 24

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	": "
	.size	.L.str.32, 3

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"basic_string::insert"
	.size	.L.str.33, 21

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"%s: __pos (which is %zu) > this->size() (which is %zu)"
	.size	.L.str.34, 55

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"basic_string::append"
	.size	.L.str.35, 21

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"stoi"
	.size	.L.str.36, 5

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"%f"
	.size	.L.str.37, 3

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"stod"
	.size	.L.str.38, 5

	.type	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE,%object @ @_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE
	.section	.bss._ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE,"awG",%nobits,_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE,comdat
	.weak	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE
	.p2align	2, 0x0
_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE:
	.zero	16
	.size	_ZNSbIDsSt11char_traitsIDsESaIDsEE4_Rep20_S_empty_rep_storageE, 16

	.type	_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE,%object @ @_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE
	.section	.bss._ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE,"awG",%nobits,_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE,comdat
	.weak	_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE
	.p2align	2, 0x0
_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE:
	.zero	16
	.size	_ZNSbIDiSt11char_traitsIDiESaIDiEE4_Rep20_S_empty_rep_storageE, 16

	.type	.L.str.41,%object               @ @.str.41
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.41:
	.asciz	"basic_string::substr"
	.size	.L.str.41, 21

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"basic_string::basic_string"
	.size	.L.str.42, 27

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"basic_string::assign"
	.size	.L.str.43, 21

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"basic_string::_M_replace_aux"
	.size	.L.str.44, 29

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"basic_string::resize"
	.size	.L.str.45, 21

	.type	.L.str.49,%object               @ @.str.49
.L.str.49:
	.asciz	"bitset::_M_copy_from_ptr"
	.size	.L.str.49, 25

	.type	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,%object @ @_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,"aG",%progbits,_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE, 52

	.type	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,%object @ @_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,"aG",%progbits,_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE, 47

	.type	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,%object @ @_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.data.rel.ro._ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,"awG",%progbits,_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.p2align	2, 0x0
_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.long	_ZTVN10__cxxabiv117__class_type_infoE+8
	.long	_ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE, 8

	.type	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,%object @ @_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.section	.data.rel.ro._ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,"awG",%progbits,_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.p2align	2, 0x0
_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.long	_ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE, 12

	.type	_ZTSNSt13__future_base13_State_baseV2E,%object @ @_ZTSNSt13__future_base13_State_baseV2E
	.section	.rodata._ZTSNSt13__future_base13_State_baseV2E,"aG",%progbits,_ZTSNSt13__future_base13_State_baseV2E,comdat
	.weak	_ZTSNSt13__future_base13_State_baseV2E
_ZTSNSt13__future_base13_State_baseV2E:
	.asciz	"NSt13__future_base13_State_baseV2E"
	.size	_ZTSNSt13__future_base13_State_baseV2E, 35

	.type	_ZTINSt13__future_base13_State_baseV2E,%object @ @_ZTINSt13__future_base13_State_baseV2E
	.section	.data.rel.ro._ZTINSt13__future_base13_State_baseV2E,"awG",%progbits,_ZTINSt13__future_base13_State_baseV2E,comdat
	.weak	_ZTINSt13__future_base13_State_baseV2E
	.p2align	2, 0x0
_ZTINSt13__future_base13_State_baseV2E:
	.long	_ZTVN10__cxxabiv117__class_type_infoE+8
	.long	_ZTSNSt13__future_base13_State_baseV2E
	.size	_ZTINSt13__future_base13_State_baseV2E, 8

	.type	_ZTVNSt13__future_base13_State_baseV2E,%object @ @_ZTVNSt13__future_base13_State_baseV2E
	.section	.data.rel.ro._ZTVNSt13__future_base13_State_baseV2E,"awG",%progbits,_ZTVNSt13__future_base13_State_baseV2E,comdat
	.weak	_ZTVNSt13__future_base13_State_baseV2E
	.p2align	2, 0x0
_ZTVNSt13__future_base13_State_baseV2E:
	.long	0
	.long	_ZTINSt13__future_base13_State_baseV2E
	.long	_ZNSt13__future_base13_State_baseV2D2Ev
	.long	_ZNSt13__future_base13_State_baseV2D0Ev
	.long	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.long	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base13_State_baseV2E, 24

	.type	_ZTVNSt13__future_base7_ResultIvEE,%object @ @_ZTVNSt13__future_base7_ResultIvEE
	.section	.data.rel.ro._ZTVNSt13__future_base7_ResultIvEE,"awG",%progbits,_ZTVNSt13__future_base7_ResultIvEE,comdat
	.weak	_ZTVNSt13__future_base7_ResultIvEE
	.p2align	2, 0x0
_ZTVNSt13__future_base7_ResultIvEE:
	.long	0
	.long	_ZTINSt13__future_base7_ResultIvEE
	.long	_ZNSt13__future_base7_ResultIvE10_M_destroyEv
	.long	_ZNSt13__future_base12_Result_baseD2Ev
	.long	_ZNSt13__future_base7_ResultIvED0Ev
	.size	_ZTVNSt13__future_base7_ResultIvEE, 20

	.type	_ZTSNSt13__future_base7_ResultIvEE,%object @ @_ZTSNSt13__future_base7_ResultIvEE
	.section	.rodata._ZTSNSt13__future_base7_ResultIvEE,"aG",%progbits,_ZTSNSt13__future_base7_ResultIvEE,comdat
	.weak	_ZTSNSt13__future_base7_ResultIvEE
_ZTSNSt13__future_base7_ResultIvEE:
	.asciz	"NSt13__future_base7_ResultIvEE"
	.size	_ZTSNSt13__future_base7_ResultIvEE, 31

	.type	_ZTINSt13__future_base7_ResultIvEE,%object @ @_ZTINSt13__future_base7_ResultIvEE
	.section	.data.rel.ro._ZTINSt13__future_base7_ResultIvEE,"awG",%progbits,_ZTINSt13__future_base7_ResultIvEE,comdat
	.weak	_ZTINSt13__future_base7_ResultIvEE
	.p2align	2, 0x0
_ZTINSt13__future_base7_ResultIvEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt13__future_base7_ResultIvEE
	.long	_ZTINSt13__future_base12_Result_baseE
	.size	_ZTINSt13__future_base7_ResultIvEE, 12

	.type	.L.str.50,%object               @ @.str.50
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.50:
	.asciz	"async\n"
	.size	.L.str.50, 7

	.type	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE,%object @ @"_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
	.section	.rodata,"a",%progbits
_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE:
	.asciz	"NSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
	.size	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE, 140

	.type	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE,%object @ @"_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE:
	.long	_ZTVN10__cxxabiv117__class_type_infoE+8
	.long	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE
	.size	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIvEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE, 8

	.type	_ZTSSt19_Sp_make_shared_tag,%object @ @_ZTSSt19_Sp_make_shared_tag
	.section	.rodata._ZTSSt19_Sp_make_shared_tag,"aG",%progbits,_ZTSSt19_Sp_make_shared_tag,comdat
	.weak	_ZTSSt19_Sp_make_shared_tag
_ZTSSt19_Sp_make_shared_tag:
	.asciz	"St19_Sp_make_shared_tag"
	.size	_ZTSSt19_Sp_make_shared_tag, 24

	.type	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag,%object @ @_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	.section	.rodata._ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag,"aG",%progbits,_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag,comdat
	.weak	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	.p2align	2, 0x0
_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag:
	.zero	8
	.size	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag, 8

	.type	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @"_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.long	0
	.long	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.long	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 28

	.type	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @"_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.rodata,"a",%progbits
_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 148

	.type	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @"_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.long	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 12

	.type	_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE,%object @ @"_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
	.p2align	2, 0x0
_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE:
	.long	0
	.long	_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE
	.long	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED2Ev
	.long	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvED0Ev
	.long	_ZNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE17_M_complete_asyncEv
	.long	_ZNKSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvE21_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE, 24

	.type	_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE,%object @ @"_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
	.section	.rodata,"a",%progbits
_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE:
	.asciz	"NSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
	.size	_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE, 85

	.type	_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE,%object @ @"_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE
	.long	_ZTINSt13__future_base13_State_baseV2E
	.size	_ZTINSt13__future_base15_Deferred_stateINSt6thread8_InvokerISt5tupleIJZ4mainE3$_0EEEEvEE, 12

	.type	_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,%object @ @_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.section	.data.rel.ro._ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,"awG",%progbits,_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,comdat
	.weak	_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.p2align	2, 0x0
_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE:
	.long	0
	.long	_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.long	_ZNSt19__codecvt_utf8_baseIwED2Ev
	.long	_ZNSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EED0Ev
	.long	_ZNKSt19__codecvt_utf8_baseIwE6do_outER11__mbstate_tPKwS4_RS4_PcS6_RS6_
	.long	_ZNKSt19__codecvt_utf8_baseIwE10do_unshiftER11__mbstate_tPcS3_RS3_
	.long	_ZNKSt19__codecvt_utf8_baseIwE5do_inER11__mbstate_tPKcS4_RS4_PwS6_RS6_
	.long	_ZNKSt19__codecvt_utf8_baseIwE11do_encodingEv
	.long	_ZNKSt19__codecvt_utf8_baseIwE16do_always_noconvEv
	.long	_ZNKSt19__codecvt_utf8_baseIwE9do_lengthER11__mbstate_tPKcS4_j
	.long	_ZNKSt19__codecvt_utf8_baseIwE13do_max_lengthEv
	.size	_ZTVSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE, 44

	.type	_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,%object @ @_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.section	.rodata._ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,"aG",%progbits,_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,comdat
	.weak	_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE:
	.asciz	"St12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE"
	.size	_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE, 49

	.type	_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,%object @ @_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.section	.data.rel.ro._ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,"awG",%progbits,_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE,comdat
	.weak	_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.p2align	2, 0x0
_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSSt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE
	.long	_ZTISt19__codecvt_utf8_baseIwE
	.size	_ZTISt12codecvt_utf8IwLm1114111ELSt12codecvt_mode0EE, 12

	.type	.L.str.52,%object               @ @.str.52
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.52:
	.asciz	"wstring_convert::to_bytes"
	.size	.L.str.52, 26

	.type	.L.str.53,%object               @ @.str.53
.L.str.53:
	.asciz	"wstring_convert::from_bytes"
	.size	.L.str.53, 28

	.type	.L.str.54,%object               @ @.str.54
.L.str.54:
	.asciz	"mine"
	.size	.L.str.54, 5

	.type	.L.str.55,%object               @ @.str.55
.L.str.55:
	.asciz	"code "
	.size	.L.str.55, 6

	.type	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits,%object @ @__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits:
	.asciz	"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.size	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits, 201

	.section	".linker-options","e",%llvm_linker_options
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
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
	.addrsig_sym __cxa_end_cleanup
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
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

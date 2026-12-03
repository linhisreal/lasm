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
	.file	"older_streams.cpp"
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
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#392
	sub	sp, sp, #392
	.pad	#1024
	sub	sp, sp, #1024
	add	lr, sp, #1024
	add	r0, lr, #204
	bl	_ZNSt10ostrstreamC1Ev
.Ltmp0:
	ldr	r1, .LCPI0_60
	mov	r2, #8
.LPC0_0:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp1:
@ %bb.1:
.Ltmp2:
	add	lr, sp, #1024
	mov	r1, #42
	add	r0, lr, #204
	bl	_ZNSolsEi
.Ltmp3:
@ %bb.2:
	mov	r1, #32
	strb	r1, [sp, #208]
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r1, r0, r1
	ldr	r1, [r1, #8]
	cmp	r1, #0
	beq	.LBB0_4
@ %bb.3:
.Ltmp4:
	add	r1, sp, #208
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp5:
	b	.LBB0_5
.LBB0_4:
.Ltmp6:
	mov	r1, #32
	mov	r4, r0
	bl	_ZNSo3putEc
	mov	r0, r4
.Ltmp7:
.LBB0_5:
.Ltmp8:
	movw	r3, #0
	mov	r2, #0
	movt	r3, #16388
	bl	_ZNSo9_M_insertIdEERSoT_
.Ltmp9:
@ %bb.6:
.Ltmp10:
	ldr	r1, .LCPI0_1
	mov	r2, #41
	mov	r4, r0
.LPC0_1:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp11:
@ %bb.7:
.Ltmp12:
	mov	r0, r4
	mov	r1, #0
	bl	_ZNSo3putEc
.Ltmp13:
@ %bb.8:
	add	lr, sp, #1024
	add	r0, lr, #204
	bl	_ZNSt10ostrstream3strEv
	cmp	r0, #0
	beq	.LBB0_10
@ %bb.9:
	mov	r4, r0
	bl	strlen
	mov	r2, r0
.Ltmp14:
	ldr	r0, .LCPI0_3
	mov	r1, r4
.LPC0_3:
	ldr	r0, [pc, r0]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp15:
	b	.LBB0_11
.LBB0_10:
	ldr	r0, .LCPI0_2
.LPC0_2:
	ldr	r0, [pc, r0]
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r0, r0, r1
	ldr	r1, [r0, #20]
	orr	r1, r1, #1
.Ltmp16:
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.Ltmp17:
.LBB0_11:
.Ltmp18:
	ldr	r0, .LCPI0_4
	mov	r2, #3
.LPC0_4:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI0_5
.LPC0_5:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp19:
@ %bb.12:
	add	lr, sp, #1024
	add	r0, lr, #204
	bl	_ZNKSt10ostrstream6pcountEv
	mov	r1, r0
.Ltmp20:
	ldr	r0, .LCPI0_6
.LPC0_6:
	ldr	r0, [pc, r0]
	bl	_ZNSolsEi
.Ltmp21:
@ %bb.13:
.Ltmp22:
	ldr	r1, .LCPI0_7
	mov	r2, #1
.LPC0_7:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp23:
@ %bb.14:
	add	lr, sp, #1024
	mov	r1, #0
	add	r0, lr, #204
	bl	_ZNSt10ostrstream6freezeEb
.Ltmp25:
	add	lr, sp, #1024
	add	r1, sp, #1216
	add	r0, lr, #8
	mov	r2, #12
	mov	r3, #16
	bl	_ZNSt10ostrstreamC1EPciSt13_Ios_Openmode
.Ltmp26:
@ %bb.15:
.Ltmp28:
	ldr	r1, .LCPI0_8
	add	lr, sp, #1024
	add	r4, lr, #8
	mov	r2, #16
.LPC0_8:
	add	r1, pc, r1
	mov	r0, r4
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp29:
@ %bb.16:
	ldr	r0, [sp, #1032]
	ldr	r0, [r0, #-12]
	add	r0, r4, r0
	ldr	r0, [r0, #20]
	clz	r0, r0
	lsr	r1, r0, #5
.Ltmp30:
	ldr	r0, .LCPI0_9
.LPC0_9:
	ldr	r0, [pc, r0]
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp31:
@ %bb.17:
	ldr	r1, [sp, #1032]
	ldr	r1, [r1, #-12]
	add	r1, r4, r1
	ldr	r1, [r1, #20]
	and	r1, r1, #1
.Ltmp32:
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp33:
@ %bb.18:
	add	lr, sp, #1024
	mov	r4, r0
	add	r0, lr, #8
	bl	_ZNKSt10ostrstream6pcountEv
	mov	r1, r0
.Ltmp34:
	mov	r0, r4
	bl	_ZNSolsEi
.Ltmp35:
@ %bb.19:
	add	lr, sp, #1024
	mov	r4, r0
	add	r0, lr, #8
	bl	_ZNKSt10ostrstream6pcountEv
	mov	r5, r0
	add	r0, sp, #208
	add	r7, r0, #8
	cmp	r5, #16
	str	r7, [sp, #208]
	mov	r6, r7
	blo	.LBB0_24
@ %bb.20:
	cmn	r5, #1
	ble	.LBB0_169
@ %bb.21:
	add	r0, r5, #1
	cmn	r0, #1
	ble	.LBB0_166
@ %bb.22:
.Ltmp37:
	bl	_Znwj
.Ltmp38:
@ %bb.23:
	mov	r6, r0
	str	r5, [sp, #216]
	str	r0, [sp, #208]
.LBB0_24:
	cmp	r5, #0
	beq	.LBB0_28
@ %bb.25:
	cmp	r5, #1
	bne	.LBB0_27
@ %bb.26:
	ldrb	r0, [sp, #1216]
	strb	r0, [r6]
	b	.LBB0_28
.LBB0_27:
	add	r1, sp, #1216
	mov	r0, r6
	mov	r2, r5
	bl	memcpy
.LBB0_28:
	mov	r0, #0
	str	r5, [sp, #212]
	strb	r0, [r6, r5]
	ldr	r1, [sp, #208]
	ldr	r2, [sp, #212]
.Ltmp39:
	mov	r0, r4
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp40:
@ %bb.29:
.Ltmp41:
	ldr	r1, .LCPI0_11
	mov	r2, #1
.LPC0_11:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp42:
@ %bb.30:
	ldr	r0, [sp, #208]
	cmp	r0, r7
	beq	.LBB0_32
@ %bb.31:
	bl	_ZdlPv
.LBB0_32:
	mov	r0, #0
	str	r0, [sp, #1028]
	str	r0, [sp, #1024]
	str	r0, [sp, #1020]
	movw	r0, #25185
	str	r0, [sp, #1016]
.Ltmp44:
	add	r0, sp, #832
	add	r1, sp, #1016
	mov	r2, #14
	mov	r3, #1
	bl	_ZNSt10ostrstreamC1EPciSt13_Ios_Openmode
.Ltmp45:
@ %bb.33:
.Ltmp47:
	ldr	r1, .LCPI0_12
	add	r0, sp, #832
	mov	r2, #2
.LPC0_12:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp48:
@ %bb.34:
.Ltmp49:
	add	r0, sp, #832
	mov	r1, #0
	bl	_ZNSo3putEc
.Ltmp50:
@ %bb.35:
	add	r4, sp, #1016
	mov	r0, r4
	bl	strlen
	mov	r2, r0
.Ltmp51:
	ldr	r0, .LCPI0_13
	mov	r1, r4
.LPC0_13:
	ldr	r0, [pc, r0]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp52:
@ %bb.36:
	add	r0, sp, #832
	bl	_ZNKSt10ostrstream6pcountEv
	mov	r1, r0
.Ltmp53:
	ldr	r0, .LCPI0_14
.LPC0_14:
	ldr	r0, [pc, r0]
	bl	_ZNSolsEi
.Ltmp54:
@ %bb.37:
.Ltmp55:
	ldr	r1, .LCPI0_15
	mov	r2, #1
.LPC0_15:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp56:
@ %bb.38:
.Ltmp58:
	ldr	r1, .LCPI0_16
	add	r0, sp, #644
.LPC0_16:
	add	r1, pc, r1
	bl	_ZNSt10istrstreamC1EPKc
.Ltmp59:
@ %bb.39:
	mov	r0, #0
	strb	r0, [sp, #620]
	str	r0, [sp, #616]
	add	r0, sp, #612
	add	r8, r0, #8
	str	r8, [sp, #612]
.Ltmp61:
	add	r0, sp, #644
	add	r1, sp, #640
	bl	_ZNSirsERi
.Ltmp62:
@ %bb.40:
	ldr	r1, [r0]
	ldr	r1, [r1, #-12]
	add	r1, r0, r1
	ldr	r2, [r1, #12]
	orr	r2, r2, #8
	bic	r2, r2, #66
	str	r2, [r1, #12]
.Ltmp63:
	add	r1, sp, #636
	bl	_ZNSirsERi
.Ltmp64:
@ %bb.41:
.Ltmp65:
	add	r1, sp, #612
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp66:
@ %bb.42:
	ldr	r1, [sp, #640]
.Ltmp67:
	ldr	r0, .LCPI0_17
.LPC0_17:
	ldr	r0, [pc, r0]
	bl	_ZNSolsEi
.Ltmp68:
@ %bb.43:
.Ltmp69:
	ldr	r1, .LCPI0_18
	mov	r2, #1
	mov	r4, r0
.LPC0_18:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp70:
@ %bb.44:
	ldr	r1, [sp, #636]
.Ltmp71:
	mov	r0, r4
	bl	_ZNSolsEi
.Ltmp72:
@ %bb.45:
.Ltmp73:
	ldr	r1, .LCPI0_19
	mov	r2, #1
	mov	r4, r0
.LPC0_19:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp74:
@ %bb.46:
	ldr	r1, [sp, #612]
	ldr	r2, [sp, #616]
.Ltmp75:
	mov	r0, r4
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp76:
@ %bb.47:
.Ltmp77:
	mov	r4, r0
	add	r0, sp, #208
	add	r1, sp, #644
	bl	_ZNSi5tellgEv
.Ltmp78:
@ %bb.48:
	ldr	r2, [sp, #208]
	ldr	r3, [sp, #212]
.Ltmp79:
	mov	r0, r4
	bl	_ZNSo9_M_insertIxEERSoT_
.Ltmp80:
@ %bb.49:
.Ltmp82:
	mov	r0, #0
	mov	r2, #3
	str	r0, [sp]
	mov	r3, #0
	str	r0, [sp, #4]
	add	r0, sp, #644
	bl	_ZNSi5seekgESt4fposI11__mbstate_tE
.Ltmp83:
@ %bb.50:
.Ltmp84:
	add	r0, sp, #644
	add	r1, sp, #612
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp85:
@ %bb.51:
.Ltmp86:
	mov	r0, #2
	mvn	r2, #3
	str	r0, [sp]
	add	r0, sp, #644
	mvn	r3, #0
	bl	_ZNSi5seekgExSt12_Ios_Seekdir
.Ltmp87:
@ %bb.52:
	add	r1, sp, #588
	mov	r0, #0
	add	r9, r1, #8
	strb	r0, [sp, #596]
	str	r0, [sp, #592]
	str	r9, [sp, #588]
.Ltmp89:
	add	r4, sp, #644
	mov	r0, r4
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp90:
@ %bb.53:
	ldr	r1, [sp, #612]
	ldr	r2, [sp, #616]
.Ltmp91:
	ldr	r0, .LCPI0_20
.LPC0_20:
	ldr	r0, [pc, r0]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp92:
@ %bb.54:
	ldr	r1, [sp, #588]
	ldr	r2, [sp, #592]
.Ltmp93:
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp94:
@ %bb.55:
	ldr	r1, [sp, #644]
	ldr	r1, [r1, #-12]
	add	r1, r4, r1
	ldr	r1, [r1, #20]
	ubfx	r1, r1, #1, #1
.Ltmp95:
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp96:
@ %bb.56:
.Ltmp97:
	ldr	r1, .LCPI0_21
	mov	r2, #1
.LPC0_21:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp98:
@ %bb.57:
.Ltmp100:
	ldr	r1, .LCPI0_22
	add	r0, sp, #400
	mov	r2, #3
.LPC0_22:
	add	r1, pc, r1
	bl	_ZNSt10istrstreamC1EPKci
.Ltmp101:
@ %bb.58:
.Ltmp103:
	add	r0, sp, #400
	add	r1, sp, #612
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp104:
@ %bb.59:
	ldr	r1, [sp, #612]
	ldr	r2, [sp, #616]
.Ltmp105:
	ldr	r0, .LCPI0_23
.LPC0_23:
	ldr	r0, [pc, r0]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp106:
@ %bb.60:
.Ltmp107:
	ldr	r1, .LCPI0_24
	mov	r2, #1
.LPC0_24:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp108:
@ %bb.61:
.Ltmp110:
	add	r0, sp, #208
	bl	_ZNSt9strstreamC1Ev
.Ltmp111:
@ %bb.62:
	add	r4, r0, #8
.Ltmp113:
	ldr	r1, .LCPI0_25
	mov	r0, r4
	mov	r2, #8
.LPC0_25:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp114:
@ %bb.63:
.Ltmp115:
	mov	r0, r4
	mov	r1, #3
	bl	_ZNSolsEi
.Ltmp116:
@ %bb.64:
.Ltmp117:
	add	r0, sp, #208
	add	r1, sp, #612
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp118:
@ %bb.65:
	ldr	r1, [sp, #612]
	ldr	r2, [sp, #616]
.Ltmp119:
	ldr	r0, .LCPI0_26
.LPC0_26:
	ldr	r0, [pc, r0]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp120:
@ %bb.66:
	mov	r5, r0
	add	r0, sp, #208
	bl	_ZNKSt9strstream6pcountEv
	mov	r1, r0
.Ltmp121:
	mov	r0, r5
	bl	_ZNSolsEi
.Ltmp122:
@ %bb.67:
.Ltmp123:
	add	r5, sp, #208
	add	r1, sp, #612
	mov	r0, r5
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp124:
@ %bb.68:
.Ltmp125:
	add	r1, sp, #640
	bl	_ZNSirsERi
.Ltmp126:
@ %bb.69:
	ldr	r1, [sp, #612]
	ldr	r2, [sp, #616]
.Ltmp127:
	ldr	r0, .LCPI0_27
.LPC0_27:
	ldr	r0, [pc, r0]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp128:
@ %bb.70:
	ldr	r1, [sp, #640]
.Ltmp129:
	bl	_ZNSolsEi
.Ltmp130:
@ %bb.71:
	ldr	r1, [sp, #208]
	ldr	r1, [r1, #-12]
	add	r1, r5, r1
	ldr	r1, [r1, #20]
	ubfx	r1, r1, #1, #1
.Ltmp131:
	bl	_ZNSo9_M_insertIbEERSoT_
.Ltmp132:
@ %bb.72:
	ldr	r0, [sp, #208]
	ldr	r0, [r0, #-12]
	add	r0, r5, r0
.Ltmp133:
	mov	r1, #0
	mov	r5, #0
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.Ltmp134:
@ %bb.73:
.Ltmp135:
	mov	r0, r4
	mov	r2, #4
	mov	r3, #0
	str	r5, [sp]
	str	r5, [sp, #4]
	bl	_ZNSo5seekpESt4fposI11__mbstate_tE
.Ltmp136:
@ %bb.74:
.Ltmp137:
	ldr	r1, .LCPI0_28
	mov	r0, r4
	mov	r2, #3
.LPC0_28:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp138:
@ %bb.75:
.Ltmp139:
	mov	r0, #0
	mov	r2, #0
	str	r0, [sp]
	mov	r3, #0
	str	r0, [sp, #4]
	add	r0, sp, #208
	bl	_ZNSi5seekgESt4fposI11__mbstate_tE
.Ltmp140:
@ %bb.76:
.Ltmp141:
	add	r0, sp, #208
	add	r1, sp, #612
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp142:
@ %bb.77:
.Ltmp143:
	add	r1, sp, #612
	bl	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp144:
@ %bb.78:
	ldr	r1, [sp, #612]
	ldr	r2, [sp, #616]
.Ltmp145:
	ldr	r0, .LCPI0_29
.LPC0_29:
	ldr	r0, [pc, r0]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp146:
@ %bb.79:
.Ltmp147:
	add	r5, sp, #16
	add	r1, sp, #208
	mov	r6, r0
	mov	r0, r5
	bl	_ZNSi5tellgEv
.Ltmp148:
@ %bb.80:
	ldr	r2, [sp, #16]
	ldr	r3, [sp, #20]
.Ltmp149:
	mov	r0, r6
	bl	_ZNSo9_M_insertIxEERSoT_
.Ltmp150:
@ %bb.81:
.Ltmp152:
	mov	r6, r0
	add	r0, sp, #160
	mov	r1, r4
	bl	_ZNSo5tellpEv
.Ltmp153:
@ %bb.82:
	ldr	r2, [sp, #160]
	ldr	r3, [sp, #164]
.Ltmp154:
	mov	r0, r6
	bl	_ZNSo9_M_insertIxEERSoT_
.Ltmp155:
@ %bb.83:
.Ltmp156:
	ldr	r1, .LCPI0_30
	mov	r2, #1
.LPC0_30:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp157:
@ %bb.84:
.Ltmp159:
	mov	r0, r4
	mov	r1, #0
	bl	_ZNSo3putEc
.Ltmp160:
@ %bb.85:
.Ltmp161:
	ldr	r1, .LCPI0_31
	add	r0, sp, #160
	ldr	r2, .LCPI0_32
.LPC0_31:
	add	r1, pc, r1
.LPC0_32:
	add	r2, pc, r2
	bl	_ZNSt12strstreambufC1EPFPvjEPFvS0_E
.Ltmp162:
@ %bb.86:
	add	r4, r5, #4
	mov	r0, r4
	bl	_ZNSt8ios_baseC2Ev
	mov	r0, #0
	str	r0, [sp, #140]
	strh	r0, [sp, #136]
	str	r0, [sp, #132]
	str	r0, [sp, #144]
	str	r0, [sp, #148]
	str	r0, [sp, #152]
	ldr	r0, .LCPI0_33
.LPC0_33:
	ldr	r0, [pc, r0]
	add	r1, r0, #32
	str	r1, [sp, #20]
	ldr	r1, [r0], #12
	str	r0, [sp, #16]
	add	r0, r5, r1
.Ltmp164:
	add	r1, sp, #160
	bl	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.Ltmp165:
@ %bb.87:
.Ltmp167:
	add	r0, sp, #16
	mov	r1, #0
	bl	_ZNSolsEi
.Ltmp168:
@ %bb.88:
.Ltmp169:
	add	r0, sp, #16
	mov	r1, #1
	bl	_ZNSolsEi
.Ltmp170:
@ %bb.89:
.Ltmp171:
	add	r0, sp, #16
	mov	r1, #2
	bl	_ZNSolsEi
.Ltmp172:
@ %bb.90:
.Ltmp173:
	add	r0, sp, #16
	mov	r1, #3
	bl	_ZNSolsEi
.Ltmp174:
@ %bb.91:
.Ltmp175:
	add	r0, sp, #16
	mov	r1, #4
	bl	_ZNSolsEi
.Ltmp176:
@ %bb.92:
.Ltmp177:
	add	r0, sp, #16
	mov	r1, #5
	bl	_ZNSolsEi
.Ltmp178:
@ %bb.93:
.Ltmp179:
	add	r0, sp, #16
	mov	r1, #6
	bl	_ZNSolsEi
.Ltmp180:
@ %bb.94:
.Ltmp181:
	add	r0, sp, #16
	mov	r1, #7
	bl	_ZNSolsEi
.Ltmp182:
@ %bb.95:
.Ltmp183:
	add	r0, sp, #16
	mov	r1, #8
	bl	_ZNSolsEi
.Ltmp184:
@ %bb.96:
.Ltmp185:
	add	r0, sp, #16
	mov	r1, #9
	bl	_ZNSolsEi
.Ltmp186:
@ %bb.97:
.Ltmp187:
	add	r0, sp, #16
	mov	r1, #10
	bl	_ZNSolsEi
.Ltmp188:
@ %bb.98:
.Ltmp189:
	add	r0, sp, #16
	mov	r1, #11
	bl	_ZNSolsEi
.Ltmp190:
@ %bb.99:
.Ltmp191:
	add	r0, sp, #16
	mov	r1, #12
	bl	_ZNSolsEi
.Ltmp192:
@ %bb.100:
.Ltmp193:
	add	r0, sp, #16
	mov	r1, #13
	bl	_ZNSolsEi
.Ltmp194:
@ %bb.101:
.Ltmp195:
	add	r0, sp, #16
	mov	r1, #14
	bl	_ZNSolsEi
.Ltmp196:
@ %bb.102:
.Ltmp197:
	add	r0, sp, #16
	mov	r1, #15
	bl	_ZNSolsEi
.Ltmp198:
@ %bb.103:
.Ltmp199:
	add	r0, sp, #16
	mov	r1, #16
	bl	_ZNSolsEi
.Ltmp200:
@ %bb.104:
.Ltmp201:
	add	r0, sp, #16
	mov	r1, #17
	bl	_ZNSolsEi
.Ltmp202:
@ %bb.105:
.Ltmp203:
	add	r0, sp, #16
	mov	r1, #18
	bl	_ZNSolsEi
.Ltmp204:
@ %bb.106:
.Ltmp205:
	add	r0, sp, #16
	mov	r1, #19
	bl	_ZNSolsEi
.Ltmp206:
@ %bb.107:
.Ltmp207:
	add	r0, sp, #16
	mov	r1, #20
	bl	_ZNSolsEi
.Ltmp208:
@ %bb.108:
.Ltmp209:
	add	r0, sp, #16
	mov	r1, #21
	bl	_ZNSolsEi
.Ltmp210:
@ %bb.109:
.Ltmp211:
	add	r0, sp, #16
	mov	r1, #22
	bl	_ZNSolsEi
.Ltmp212:
@ %bb.110:
.Ltmp213:
	add	r0, sp, #16
	mov	r1, #23
	bl	_ZNSolsEi
.Ltmp214:
@ %bb.111:
.Ltmp215:
	add	r0, sp, #16
	mov	r1, #24
	bl	_ZNSolsEi
.Ltmp216:
@ %bb.112:
.Ltmp217:
	add	r0, sp, #16
	mov	r1, #25
	bl	_ZNSolsEi
.Ltmp218:
@ %bb.113:
.Ltmp219:
	add	r0, sp, #16
	mov	r1, #26
	bl	_ZNSolsEi
.Ltmp220:
@ %bb.114:
.Ltmp221:
	add	r0, sp, #16
	mov	r1, #27
	bl	_ZNSolsEi
.Ltmp222:
@ %bb.115:
.Ltmp223:
	add	r0, sp, #16
	mov	r1, #28
	bl	_ZNSolsEi
.Ltmp224:
@ %bb.116:
.Ltmp225:
	add	r0, sp, #16
	mov	r1, #29
	bl	_ZNSolsEi
.Ltmp226:
@ %bb.117:
	add	r0, sp, #160
	bl	_ZNKSt12strstreambuf6pcountEv
	mov	r1, r0
.Ltmp228:
	ldr	r0, .LCPI0_34
.LPC0_34:
	ldr	r0, [pc, r0]
	bl	_ZNSolsEi
.Ltmp229:
@ %bb.118:
.Ltmp230:
	ldr	r1, .LCPI0_35
	mov	r2, #1
	mov	r5, r0
.LPC0_35:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp231:
@ %bb.119:
	ldr	r1, .LCPI0_36
.LPC0_36:
	ldr	r1, [pc, r1]
.Ltmp232:
	mov	r0, r5
	bl	_ZNSolsEi
.Ltmp233:
@ %bb.120:
	ldr	r1, .LCPI0_37
.LPC0_37:
	ldr	r1, [pc, r1]
.Ltmp234:
	bl	_ZNSolsEi
.Ltmp235:
@ %bb.121:
	mov	r0, r4
	bl	_ZNSt8ios_baseD2Ev
	add	r0, sp, #160
	bl	_ZNSt12strstreambufD1Ev
.Ltmp237:
	ldr	r0, .LCPI0_38
	mov	r2, #1
.LPC0_38:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI0_39
.LPC0_39:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp238:
@ %bb.122:
	ldr	r1, .LCPI0_40
.LPC0_40:
	ldr	r1, [pc, r1]
.Ltmp239:
	ldr	r4, .LCPI0_41
.LPC0_41:
	ldr	r4, [pc, r4]
	mov	r0, r4
	bl	_ZNSolsEi
.Ltmp240:
@ %bb.123:
	ldr	r1, .LCPI0_42
.LPC0_42:
	ldr	r1, [pc, r1]
.Ltmp241:
	bl	_ZNSolsEi
.Ltmp242:
@ %bb.124:
.Ltmp243:
	ldr	r1, .LCPI0_43
	mov	r2, #1
.LPC0_43:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp244:
@ %bb.125:
	ldr	r1, .LCPI0_44
	add	r0, sp, #16
	mov	r2, #0
.LPC0_44:
	add	r1, pc, r1
	bl	_ZNSt12strstreambufC2EPKci
	ldr	r0, .LCPI0_45
	ldr	r1, [sp, #28]
.LPC0_45:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [sp, #16]
	ldr	r0, [sp, #24]
	cmp	r0, r1
	bhs	.LBB0_161
.LBB0_126:
	ldrb	r1, [r0], #1
	str	r0, [sp, #24]
.LBB0_127:
	ldr	r0, [r4]
	strb	r1, [sp, #160]
	ldr	r0, [r0, #-12]
	add	r0, r4, r0
	ldr	r0, [r0, #8]
	cmp	r0, #0
	beq	.LBB0_130
@ %bb.128:
.Ltmp248:
	ldr	r0, .LCPI0_46
	add	r1, sp, #160
	mov	r2, #1
.LPC0_46:
	ldr	r0, [pc, r0]
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp249:
@ %bb.129:
	mov	r4, r0
	b	.LBB0_131
.LBB0_130:
.Ltmp250:
	mov	r0, r4
	bl	_ZNSo3putEc
.Ltmp251:
.LBB0_131:
	ldr	r1, [sp, #24]
	ldr	r0, [sp, #28]
	cmp	r1, r0
	bhs	.LBB0_164
@ %bb.132:
	ldrb	r0, [r1], #1
	str	r1, [sp, #24]
.LBB0_133:
	strb	r0, [sp, #160]
	ldr	r1, [r4]
	ldr	r1, [r1, #-12]
	add	r1, r4, r1
	ldr	r1, [r1, #8]
	cmp	r1, #0
	beq	.LBB0_136
@ %bb.134:
.Ltmp254:
	add	r1, sp, #160
	mov	r0, r4
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp255:
@ %bb.135:
	mov	r4, r0
	b	.LBB0_137
.LBB0_136:
.Ltmp256:
	uxtb	r1, r0
	mov	r0, r4
	bl	_ZNSo3putEc
.Ltmp257:
.LBB0_137:
	ldr	r1, [sp, #20]
	ldr	r0, [sp, #24]
	cmp	r1, r0
	bhs	.LBB0_159
@ %bb.138:
	ldrb	r1, [r0, #-1]!
	cmp	r1, #120
	bne	.LBB0_159
@ %bb.139:
	str	r0, [sp, #24]
	ldrb	r1, [r0]
.LBB0_140:
.Ltmp260:
	mov	r0, r4
	bl	_ZNSolsEi
.Ltmp261:
@ %bb.141:
	ldr	r2, [sp, #20]
	ldr	r1, [sp, #24]
	cmp	r2, r1
	bhs	.LBB0_160
@ %bb.142:
	ldrb	r2, [r1, #-1]!
	cmp	r2, #101
	bne	.LBB0_160
@ %bb.143:
	str	r1, [sp, #24]
	ldrb	r1, [r1]
.LBB0_144:
	strb	r1, [sp, #160]
	ldr	r2, [r0]
	ldr	r2, [r2, #-12]
	add	r2, r0, r2
	ldr	r2, [r2, #8]
	cmp	r2, #0
	beq	.LBB0_146
@ %bb.145:
.Ltmp264:
	add	r1, sp, #160
	mov	r2, #1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp265:
	b	.LBB0_147
.LBB0_146:
.Ltmp266:
	uxtb	r1, r1
	mov	r4, r0
	bl	_ZNSo3putEc
	mov	r0, r4
.Ltmp267:
.LBB0_147:
	ldr	r2, [sp, #36]
	ldr	r1, [sp, #40]
	cmp	r2, r1
	bhs	.LBB0_165
@ %bb.148:
	mov	r1, #122
	strb	r1, [r2]
	ldr	r2, [sp, #36]
	add	r2, r2, #1
	str	r2, [sp, #36]
.LBB0_149:
.Ltmp270:
	bl	_ZNSolsEi
.Ltmp271:
@ %bb.150:
	ldr	r1, [sp, #24]
	ldr	r2, [sp, #28]
	subs	r1, r2, r1
	bne	.LBB0_152
@ %bb.151:
	ldr	r1, [sp, #16]
	ldr	r2, [r1, #28]
.Ltmp272:
	add	r1, sp, #16
	mov	r4, r0
	mov	r0, r1
	blx	r2
	mov	r1, r0
	mov	r0, r4
.Ltmp273:
.LBB0_152:
.Ltmp274:
	bl	_ZNSolsEi
.Ltmp275:
@ %bb.153:
.Ltmp276:
	ldr	r1, .LCPI0_47
	mov	r2, #1
.LPC0_47:
	add	r1, pc, r1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp277:
@ %bb.154:
	movw	r0, #49152
	movt	r0, #15820
	bl	_ZL4halff
	movw	r0, #57344
	movt	r0, #18303
	bl	_ZL4halff
	mov	r0, #864026624
	bl	_ZL4halff
	movw	r0, #0
	movt	r0, #49225
	bl	_ZL4halff
	movw	r0, #0
	movt	r0, #15821
	bl	_ZL5brainf
	movw	r0, #0
	movt	r0, #61847
	bl	_ZL5brainf
	mov	r0, #65536
	bl	_ZL5brainf
	movw	r6, #0
	mov	r10, #3
	movt	r6, #16936
	str	r10, [sp]
	str	r6, [sp, #1412]
	add	lr, sp, #1024
	ldr	r5, .LCPI0_48
	add	r0, sp, #160
	add	r3, lr, #388
.LPC0_48:
	add	r5, pc, r5
	add	r2, r5, #8
	mov	r1, r5
	bl	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	ldr	r0, [sp, #1412]
	bl	__aeabi_f2d
	strd	r0, r1, [sp]
	mov	r1, r5
	ldr	r2, [sp, #160]
	ldr	r3, [sp, #164]
	ldr	r4, .LCPI0_49
	sub	r2, r2, r5
.LPC0_49:
	add	r4, pc, r4
	mov	r0, r4
	bl	printf
	str	r6, [sp, #1412]
	add	lr, sp, #1024
	str	r10, [sp]
	add	r0, sp, #160
	ldr	r5, .LCPI0_50
	add	r3, lr, #388
.LPC0_50:
	add	r5, pc, r5
	add	r2, r5, #5
	mov	r1, r5
	bl	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	ldr	r0, [sp, #1412]
	bl	__aeabi_f2d
	ldr	r2, [sp, #160]
	ldr	r3, [sp, #164]
	sub	r2, r2, r5
	strd	r0, r1, [sp]
	mov	r0, r4
	mov	r1, r5
	bl	printf
	str	r6, [sp, #1412]
	add	lr, sp, #1024
	str	r10, [sp]
	add	r0, sp, #160
	ldr	r5, .LCPI0_51
	add	r3, lr, #388
.LPC0_51:
	add	r5, pc, r5
	add	r2, r5, #13
	mov	r1, r5
	bl	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	ldr	r0, [sp, #1412]
	bl	__aeabi_f2d
	ldr	r2, [sp, #160]
	ldr	r3, [sp, #164]
	sub	r2, r2, r5
	strd	r0, r1, [sp]
	mov	r0, r4
	mov	r1, r5
	bl	printf
	str	r6, [sp, #1412]
	add	lr, sp, #1024
	str	r10, [sp]
	add	r0, sp, #160
	ldr	r5, .LCPI0_52
	add	r3, lr, #388
.LPC0_52:
	add	r5, pc, r5
	add	r2, r5, #38
	mov	r1, r5
	bl	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	ldr	r0, [sp, #1412]
	bl	__aeabi_f2d
	ldr	r2, [sp, #160]
	ldr	r3, [sp, #164]
	sub	r2, r2, r5
	strd	r0, r1, [sp]
	mov	r0, r4
	mov	r1, r5
	bl	printf
	mov	r7, #4
	str	r6, [sp, #1412]
	str	r7, [sp]
	add	lr, sp, #1024
	ldr	r5, .LCPI0_53
	add	r0, sp, #160
	add	r3, lr, #388
.LPC0_53:
	add	r5, pc, r5
	add	r2, r5, #7
	mov	r1, r5
	bl	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	ldr	r0, [sp, #1412]
	bl	__aeabi_f2d
	ldr	r2, [sp, #160]
	ldr	r3, [sp, #164]
	sub	r2, r2, r5
	strd	r0, r1, [sp]
	mov	r0, r4
	mov	r1, r5
	bl	printf
	str	r6, [sp, #1412]
	add	lr, sp, #1024
	str	r7, [sp]
	add	r0, sp, #160
	ldr	r5, .LCPI0_54
	add	r3, lr, #388
.LPC0_54:
	add	r5, pc, r5
	add	r2, r5, #23
	mov	r1, r5
	bl	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	ldr	r0, [sp, #1412]
	bl	__aeabi_f2d
	ldr	r2, [sp, #160]
	ldr	r3, [sp, #164]
	sub	r2, r2, r5
	strd	r0, r1, [sp]
	mov	r0, r4
	mov	r1, r5
	bl	printf
	str	r6, [sp, #1412]
	add	lr, sp, #1024
	str	r10, [sp]
	add	r0, sp, #160
	ldr	r5, .LCPI0_55
	add	r3, lr, #388
.LPC0_55:
	add	r5, pc, r5
	add	r2, r5, #4
	mov	r1, r5
	bl	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	ldr	r0, [sp, #1412]
	bl	__aeabi_f2d
	ldr	r2, [sp, #160]
	ldr	r3, [sp, #164]
	sub	r2, r2, r5
	strd	r0, r1, [sp]
	mov	r0, r4
	mov	r1, r5
	bl	printf
	str	r6, [sp, #1412]
	add	lr, sp, #1024
	str	r10, [sp]
	add	r0, sp, #160
	ldr	r5, .LCPI0_56
	add	r3, lr, #388
.LPC0_56:
	add	r5, pc, r5
	add	r2, r5, #6
	mov	r1, r5
	bl	_ZSt23__from_chars_bfloat16_tPKcS0_RfSt12chars_format
	ldr	r0, [sp, #1412]
	bl	__aeabi_f2d
	ldr	r2, [sp, #160]
	ldr	r3, [sp, #164]
	sub	r2, r2, r5
	strd	r0, r1, [sp]
	mov	r0, r4
	mov	r1, r5
	bl	printf
	str	r6, [sp, #1412]
	add	lr, sp, #1024
	str	r10, [sp]
	add	r0, sp, #160
	ldr	r5, .LCPI0_57
	add	r3, lr, #388
.LPC0_57:
	add	r5, pc, r5
	add	r2, r5, #10
	mov	r1, r5
	bl	_ZSt23__from_chars_bfloat16_tPKcS0_RfSt12chars_format
	ldr	r0, [sp, #1412]
	bl	__aeabi_f2d
	ldr	r2, [sp, #160]
	ldr	r3, [sp, #164]
	sub	r2, r2, r5
	strd	r0, r1, [sp]
	mov	r0, r4
	mov	r1, r5
	bl	printf
	str	r6, [sp, #1412]
	add	lr, sp, #1024
	str	r10, [sp]
	add	r0, sp, #160
	ldr	r5, .LCPI0_58
	add	r3, lr, #388
.LPC0_58:
	add	r5, pc, r5
	add	r2, r5, #36
	mov	r1, r5
	bl	_ZSt23__from_chars_bfloat16_tPKcS0_RfSt12chars_format
	ldr	r0, [sp, #1412]
	bl	__aeabi_f2d
	ldr	r2, [sp, #160]
	ldr	r3, [sp, #164]
	sub	r2, r2, r5
	strd	r0, r1, [sp]
	mov	r0, r4
	mov	r1, r5
	bl	printf
	str	r6, [sp, #1412]
	add	lr, sp, #1024
	str	r10, [sp]
	add	r0, sp, #160
	ldr	r5, .LCPI0_59
	add	r3, lr, #388
.LPC0_59:
	add	r5, pc, r5
	add	r2, r5, #4
	mov	r1, r5
	bl	_ZSt23__from_chars_bfloat16_tPKcS0_RfSt12chars_format
	ldr	r0, [sp, #1412]
	bl	__aeabi_f2d
	ldr	r2, [sp, #160]
	ldr	r3, [sp, #164]
	sub	r2, r2, r5
	strd	r0, r1, [sp]
	mov	r0, r4
	mov	r1, r5
	bl	printf
	add	r0, sp, #16
	bl	_ZNSt12strstreambufD2Ev
	add	r0, sp, #208
	bl	_ZNSt9strstreamD1Ev
	add	r0, sp, #400
	bl	_ZNSt10istrstreamD1Ev
	ldr	r0, [sp, #588]
	cmp	r0, r9
	beq	.LBB0_156
@ %bb.155:
	bl	_ZdlPv
.LBB0_156:
	ldr	r0, [sp, #612]
	cmp	r0, r8
	beq	.LBB0_158
@ %bb.157:
	bl	_ZdlPv
.LBB0_158:
	add	r0, sp, #644
	bl	_ZNSt10istrstreamD1Ev
	add	r0, sp, #832
	bl	_ZNSt10ostrstreamD1Ev
	add	lr, sp, #1024
	add	r0, lr, #8
	bl	_ZNSt10ostrstreamD1Ev
	add	lr, sp, #1024
	add	r0, lr, #204
	bl	_ZNSt10ostrstreamD1Ev
	mov	r0, #0
	add	sp, sp, #392
	add	sp, sp, #1024
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.LBB0_159:
	ldr	r0, [sp, #16]
	ldr	r2, [r0, #44]
.Ltmp258:
	add	r0, sp, #16
	mov	r1, #120
	blx	r2
	mov	r1, r0
.Ltmp259:
	b	.LBB0_140
.LBB0_160:
	ldr	r1, [sp, #16]
	ldr	r2, [r1, #44]
.Ltmp262:
	add	r1, sp, #16
	mov	r4, r0
	mov	r0, r1
	mov	r1, #101
	blx	r2
	mov	r1, r0
	mov	r0, r4
.Ltmp263:
	b	.LBB0_144
.LBB0_161:
.Ltmp246:
	add	r0, sp, #16
	bl	_ZNSt12strstreambuf9underflowEv
.Ltmp247:
@ %bb.162:
	cmn	r0, #1
	beq	.LBB0_168
@ %bb.163:
	ldr	r0, [sp, #24]
	b	.LBB0_126
.LBB0_164:
	ldr	r0, [sp, #16]
	ldr	r1, [r0, #40]
.Ltmp252:
	add	r0, sp, #16
	blx	r1
.Ltmp253:
	b	.LBB0_133
.LBB0_165:
	ldr	r1, [sp, #16]
	ldr	r2, [r1, #52]
.Ltmp268:
	add	r1, sp, #16
	mov	r4, r0
	mov	r0, r1
	mov	r1, #122
	blx	r2
	mov	r1, r0
	mov	r0, r4
.Ltmp269:
	b	.LBB0_149
.LBB0_166:
.Ltmp279:
	bl	_ZSt17__throw_bad_allocv
.Ltmp280:
@ %bb.167:
.LBB0_168:
	mov	r1, #255
	b	.LBB0_127
.LBB0_169:
.Ltmp281:
	ldr	r0, .LCPI0_10
.LPC0_10:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp282:
@ %bb.170:
.LBB0_171:
.Ltmp166:
	b	.LBB0_194
.LBB0_172:
.Ltmp163:
	b	.LBB0_195
.LBB0_173:
.Ltmp112:
	b	.LBB0_196
.LBB0_174:
.Ltmp102:
	b	.LBB0_197
.LBB0_175:
.Ltmp60:
	b	.LBB0_202
.LBB0_176:
.Ltmp46:
	b	.LBB0_204
.LBB0_177:
.Ltmp27:
	b	.LBB0_205
.LBB0_178:
.Ltmp151:
	b	.LBB0_195
.LBB0_179:
.Ltmp81:
	b	.LBB0_199
.LBB0_180:
.Ltmp43:
	ldr	r0, [sp, #208]
	cmp	r0, r7
	beq	.LBB0_204
@ %bb.181:
	bl	_ZdlPv
	b	.LBB0_204
.LBB0_182:
.Ltmp158:
	b	.LBB0_195
.LBB0_183:
.Ltmp109:
	b	.LBB0_196
.LBB0_184:
.Ltmp236:
	b	.LBB0_194
.LBB0_185:
.Ltmp36:
	b	.LBB0_204
.LBB0_186:
.Ltmp99:
	b	.LBB0_197
.LBB0_187:
.Ltmp57:
	b	.LBB0_202
.LBB0_188:
.Ltmp278:
	add	r0, sp, #16
	bl	_ZNSt12strstreambufD2Ev
	b	.LBB0_195
.LBB0_189:
.Ltmp24:
	b	.LBB0_205
.LBB0_190:
.Ltmp88:
	b	.LBB0_199
.LBB0_191:
.Ltmp245:
	b	.LBB0_195
	.p2align	2
@ %bb.192:
.LCPI0_60:
	.long	.L.str-(.LPC0_0+8)
	.p2align	2
.LBB0_193:
.Ltmp227:
.LBB0_194:
	mov	r0, r4
	bl	_ZNSt8ios_baseD2Ev
	add	r0, sp, #160
	bl	_ZNSt12strstreambufD1Ev
.LBB0_195:
	add	r0, sp, #208
	bl	_ZNSt9strstreamD1Ev
.LBB0_196:
	add	r0, sp, #400
	bl	_ZNSt10istrstreamD1Ev
.LBB0_197:
	ldr	r0, [sp, #588]
	cmp	r0, r9
	beq	.LBB0_199
@ %bb.198:
	bl	_ZdlPv
.LBB0_199:
	ldr	r0, [sp, #612]
	cmp	r0, r8
	beq	.LBB0_201
@ %bb.200:
	bl	_ZdlPv
.LBB0_201:
	add	r0, sp, #644
	bl	_ZNSt10istrstreamD1Ev
.LBB0_202:
	add	r0, sp, #832
	bl	_ZNSt10ostrstreamD1Ev
	b	.LBB0_204
.LBB0_203:
.Ltmp283:
.LBB0_204:
	add	lr, sp, #1024
	add	r0, lr, #8
	bl	_ZNSt10ostrstreamD1Ev
.LBB0_205:
	add	lr, sp, #1024
	add	r0, lr, #204
	bl	_ZNSt10ostrstreamD1Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.206:
.LCPI0_1:
	.long	.L.str.1-(.LPC0_1+8)
.LCPI0_2:
.Ltmp284:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_2+8)-.Ltmp284)
.LCPI0_3:
.Ltmp285:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_3+8)-.Ltmp285)
.LCPI0_4:
.Ltmp286:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_4+8)-.Ltmp286)
.LCPI0_5:
	.long	.L.str.2-(.LPC0_5+8)
.LCPI0_6:
.Ltmp287:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_6+8)-.Ltmp287)
.LCPI0_7:
	.long	.L.str.3-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.4-(.LPC0_8+8)
.LCPI0_9:
.Ltmp288:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_9+8)-.Ltmp288)
.LCPI0_10:
	.long	.L.str.24-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.3-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.5-(.LPC0_12+8)
.LCPI0_13:
.Ltmp289:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_13+8)-.Ltmp289)
.LCPI0_14:
.Ltmp290:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_14+8)-.Ltmp290)
.LCPI0_15:
	.long	.L.str.3-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str.6-(.LPC0_16+8)
.LCPI0_17:
.Ltmp291:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_17+8)-.Ltmp291)
.LCPI0_18:
	.long	.L.str.7-(.LPC0_18+8)
.LCPI0_19:
	.long	.L.str.7-(.LPC0_19+8)
.LCPI0_20:
.Ltmp292:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_20+8)-.Ltmp292)
.LCPI0_21:
	.long	.L.str.3-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str.8-(.LPC0_22+8)
.LCPI0_23:
.Ltmp293:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_23+8)-.Ltmp293)
.LCPI0_24:
	.long	.L.str.3-(.LPC0_24+8)
.LCPI0_25:
	.long	.L.str.9-(.LPC0_25+8)
.LCPI0_26:
.Ltmp294:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_26+8)-.Ltmp294)
.LCPI0_27:
.Ltmp295:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_27+8)-.Ltmp295)
.LCPI0_28:
	.long	.L.str.10-(.LPC0_28+8)
.LCPI0_29:
.Ltmp296:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_29+8)-.Ltmp296)
.LCPI0_30:
	.long	.L.str.3-(.LPC0_30+8)
.LCPI0_31:
	.long	_ZL4makej-(.LPC0_31+8)
.LCPI0_32:
	.long	_ZL4dropPv-(.LPC0_32+8)
.LCPI0_33:
.Ltmp297:
	.long	_ZTVSo(GOT_PREL)-((.LPC0_33+8)-.Ltmp297)
.LCPI0_34:
.Ltmp298:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_34+8)-.Ltmp298)
.LCPI0_35:
	.long	.L.str.7-(.LPC0_35+8)
.LCPI0_36:
	.long	_ZL4made-(.LPC0_36+8)
.LCPI0_37:
	.long	_ZL7dropped-(.LPC0_37+8)
.LCPI0_38:
.Ltmp299:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_38+8)-.Ltmp299)
.LCPI0_39:
	.long	.L.str.7-(.LPC0_39+8)
.LCPI0_40:
	.long	_ZL4made-(.LPC0_40+8)
.LCPI0_41:
.Ltmp300:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_41+8)-.Ltmp300)
.LCPI0_42:
	.long	_ZL7dropped-(.LPC0_42+8)
.LCPI0_43:
	.long	.L.str.3-(.LPC0_43+8)
.LCPI0_44:
	.long	.L.str.11-(.LPC0_44+8)
.LCPI0_45:
	.long	_ZTV11open_buffer-(.LPC0_45+8)
.LCPI0_46:
.Ltmp301:
	.long	_ZSt4cout(GOT_PREL)-((.LPC0_46+8)-.Ltmp301)
.LCPI0_47:
	.long	.L.str.3-(.LPC0_47+8)
.LCPI0_48:
	.long	.L.str.12-(.LPC0_48+8)
.LCPI0_49:
	.long	.L.str.28-(.LPC0_49+8)
.LCPI0_50:
	.long	.L.str.13-(.LPC0_50+8)
.LCPI0_51:
	.long	.L.str.14-(.LPC0_51+8)
.LCPI0_52:
	.long	.L.str.15-(.LPC0_52+8)
.LCPI0_53:
	.long	.L.str.16-(.LPC0_53+8)
.LCPI0_54:
	.long	.L.str.17-(.LPC0_54+8)
.LCPI0_55:
	.long	.L.str.18-(.LPC0_55+8)
.LCPI0_56:
	.long	.L.str.19-(.LPC0_56+8)
.LCPI0_57:
	.long	.L.str.20-(.LPC0_57+8)
.LCPI0_58:
	.long	.L.str.21-(.LPC0_58+8)
.LCPI0_59:
	.long	.L.str.22-(.LPC0_59+8)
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
	.uleb128 .Lfunc_begin0-.Lfunc_begin0    @ >> Call Site 1 <<
	.uleb128 .Ltmp0-.Lfunc_begin0           @   Call between .Lfunc_begin0 and .Ltmp0
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp0-.Lfunc_begin0           @ >> Call Site 2 <<
	.uleb128 .Ltmp23-.Ltmp0                 @   Call between .Ltmp0 and .Ltmp23
	.uleb128 .Ltmp24-.Lfunc_begin0          @     jumps to .Ltmp24
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp25-.Lfunc_begin0          @ >> Call Site 3 <<
	.uleb128 .Ltmp26-.Ltmp25                @   Call between .Ltmp25 and .Ltmp26
	.uleb128 .Ltmp27-.Lfunc_begin0          @     jumps to .Ltmp27
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp28-.Lfunc_begin0          @ >> Call Site 4 <<
	.uleb128 .Ltmp35-.Ltmp28                @   Call between .Ltmp28 and .Ltmp35
	.uleb128 .Ltmp36-.Lfunc_begin0          @     jumps to .Ltmp36
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp37-.Lfunc_begin0          @ >> Call Site 5 <<
	.uleb128 .Ltmp38-.Ltmp37                @   Call between .Ltmp37 and .Ltmp38
	.uleb128 .Ltmp283-.Lfunc_begin0         @     jumps to .Ltmp283
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp38-.Lfunc_begin0          @ >> Call Site 6 <<
	.uleb128 .Ltmp39-.Ltmp38                @   Call between .Ltmp38 and .Ltmp39
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp39-.Lfunc_begin0          @ >> Call Site 7 <<
	.uleb128 .Ltmp42-.Ltmp39                @   Call between .Ltmp39 and .Ltmp42
	.uleb128 .Ltmp43-.Lfunc_begin0          @     jumps to .Ltmp43
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp44-.Lfunc_begin0          @ >> Call Site 8 <<
	.uleb128 .Ltmp45-.Ltmp44                @   Call between .Ltmp44 and .Ltmp45
	.uleb128 .Ltmp46-.Lfunc_begin0          @     jumps to .Ltmp46
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp47-.Lfunc_begin0          @ >> Call Site 9 <<
	.uleb128 .Ltmp56-.Ltmp47                @   Call between .Ltmp47 and .Ltmp56
	.uleb128 .Ltmp57-.Lfunc_begin0          @     jumps to .Ltmp57
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp58-.Lfunc_begin0          @ >> Call Site 10 <<
	.uleb128 .Ltmp59-.Ltmp58                @   Call between .Ltmp58 and .Ltmp59
	.uleb128 .Ltmp60-.Lfunc_begin0          @     jumps to .Ltmp60
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp61-.Lfunc_begin0          @ >> Call Site 11 <<
	.uleb128 .Ltmp76-.Ltmp61                @   Call between .Ltmp61 and .Ltmp76
	.uleb128 .Ltmp88-.Lfunc_begin0          @     jumps to .Ltmp88
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp77-.Lfunc_begin0          @ >> Call Site 12 <<
	.uleb128 .Ltmp80-.Ltmp77                @   Call between .Ltmp77 and .Ltmp80
	.uleb128 .Ltmp81-.Lfunc_begin0          @     jumps to .Ltmp81
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp82-.Lfunc_begin0          @ >> Call Site 13 <<
	.uleb128 .Ltmp87-.Ltmp82                @   Call between .Ltmp82 and .Ltmp87
	.uleb128 .Ltmp88-.Lfunc_begin0          @     jumps to .Ltmp88
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp89-.Lfunc_begin0          @ >> Call Site 14 <<
	.uleb128 .Ltmp98-.Ltmp89                @   Call between .Ltmp89 and .Ltmp98
	.uleb128 .Ltmp99-.Lfunc_begin0          @     jumps to .Ltmp99
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp100-.Lfunc_begin0         @ >> Call Site 15 <<
	.uleb128 .Ltmp101-.Ltmp100              @   Call between .Ltmp100 and .Ltmp101
	.uleb128 .Ltmp102-.Lfunc_begin0         @     jumps to .Ltmp102
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp103-.Lfunc_begin0         @ >> Call Site 16 <<
	.uleb128 .Ltmp108-.Ltmp103              @   Call between .Ltmp103 and .Ltmp108
	.uleb128 .Ltmp109-.Lfunc_begin0         @     jumps to .Ltmp109
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp110-.Lfunc_begin0         @ >> Call Site 17 <<
	.uleb128 .Ltmp111-.Ltmp110              @   Call between .Ltmp110 and .Ltmp111
	.uleb128 .Ltmp112-.Lfunc_begin0         @     jumps to .Ltmp112
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp113-.Lfunc_begin0         @ >> Call Site 18 <<
	.uleb128 .Ltmp146-.Ltmp113              @   Call between .Ltmp113 and .Ltmp146
	.uleb128 .Ltmp245-.Lfunc_begin0         @     jumps to .Ltmp245
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp147-.Lfunc_begin0         @ >> Call Site 19 <<
	.uleb128 .Ltmp150-.Ltmp147              @   Call between .Ltmp147 and .Ltmp150
	.uleb128 .Ltmp151-.Lfunc_begin0         @     jumps to .Ltmp151
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp152-.Lfunc_begin0         @ >> Call Site 20 <<
	.uleb128 .Ltmp157-.Ltmp152              @   Call between .Ltmp152 and .Ltmp157
	.uleb128 .Ltmp158-.Lfunc_begin0         @     jumps to .Ltmp158
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp159-.Lfunc_begin0         @ >> Call Site 21 <<
	.uleb128 .Ltmp160-.Ltmp159              @   Call between .Ltmp159 and .Ltmp160
	.uleb128 .Ltmp245-.Lfunc_begin0         @     jumps to .Ltmp245
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp161-.Lfunc_begin0         @ >> Call Site 22 <<
	.uleb128 .Ltmp162-.Ltmp161              @   Call between .Ltmp161 and .Ltmp162
	.uleb128 .Ltmp163-.Lfunc_begin0         @     jumps to .Ltmp163
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp164-.Lfunc_begin0         @ >> Call Site 23 <<
	.uleb128 .Ltmp165-.Ltmp164              @   Call between .Ltmp164 and .Ltmp165
	.uleb128 .Ltmp166-.Lfunc_begin0         @     jumps to .Ltmp166
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp167-.Lfunc_begin0         @ >> Call Site 24 <<
	.uleb128 .Ltmp226-.Ltmp167              @   Call between .Ltmp167 and .Ltmp226
	.uleb128 .Ltmp227-.Lfunc_begin0         @     jumps to .Ltmp227
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp228-.Lfunc_begin0         @ >> Call Site 25 <<
	.uleb128 .Ltmp235-.Ltmp228              @   Call between .Ltmp228 and .Ltmp235
	.uleb128 .Ltmp236-.Lfunc_begin0         @     jumps to .Ltmp236
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp237-.Lfunc_begin0         @ >> Call Site 26 <<
	.uleb128 .Ltmp244-.Ltmp237              @   Call between .Ltmp237 and .Ltmp244
	.uleb128 .Ltmp245-.Lfunc_begin0         @     jumps to .Ltmp245
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp248-.Lfunc_begin0         @ >> Call Site 27 <<
	.uleb128 .Ltmp277-.Ltmp248              @   Call between .Ltmp248 and .Ltmp277
	.uleb128 .Ltmp278-.Lfunc_begin0         @     jumps to .Ltmp278
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp277-.Lfunc_begin0         @ >> Call Site 28 <<
	.uleb128 .Ltmp258-.Ltmp277              @   Call between .Ltmp277 and .Ltmp258
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp258-.Lfunc_begin0         @ >> Call Site 29 <<
	.uleb128 .Ltmp269-.Ltmp258              @   Call between .Ltmp258 and .Ltmp269
	.uleb128 .Ltmp278-.Lfunc_begin0         @     jumps to .Ltmp278
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp279-.Lfunc_begin0         @ >> Call Site 30 <<
	.uleb128 .Ltmp282-.Ltmp279              @   Call between .Ltmp279 and .Ltmp282
	.uleb128 .Ltmp283-.Lfunc_begin0         @     jumps to .Ltmp283
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp282-.Lfunc_begin0         @ >> Call Site 31 <<
	.uleb128 .Lfunc_end0-.Ltmp282           @   Call between .Ltmp282 and .Lfunc_end0
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end0:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4makej
	.type	_ZL4makej,%function
	.code	32                              @ @_ZL4makej
_ZL4makej:
	.fnstart
@ %bb.0:
	ldr	r1, .LCPI1_0
.LPC1_0:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI1_1
	add	r1, r1, #1
.LPC1_1:
	add	r2, pc, r2
	str	r1, [r2]
	b	malloc
	.p2align	2
@ %bb.1:
.LCPI1_0:
	.long	_ZL4made-(.LPC1_0+8)
.LCPI1_1:
	.long	_ZL4made-(.LPC1_1+8)
.Lfunc_end1:
	.size	_ZL4makej, .Lfunc_end1-_ZL4makej
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4dropPv
	.type	_ZL4dropPv,%function
	.code	32                              @ @_ZL4dropPv
_ZL4dropPv:
	.fnstart
@ %bb.0:
	ldr	r1, .LCPI2_0
.LPC2_0:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI2_1
	add	r1, r1, #1
.LPC2_1:
	add	r2, pc, r2
	str	r1, [r2]
	b	free
	.p2align	2
@ %bb.1:
.LCPI2_0:
	.long	_ZL7dropped-(.LPC2_0+8)
.LCPI2_1:
	.long	_ZL7dropped-(.LPC2_1+8)
.Lfunc_end2:
	.size	_ZL4dropPv, .Lfunc_end2-_ZL4dropPv
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4halff
	.type	_ZL4halff,%function
	.code	32                              @ @_ZL4halff
_ZL4halff:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#96
	sub	sp, sp, #96
	add	r4, sp, #32
	mov	r5, r0
	add	r6, r4, #64
	add	r0, sp, #24
	mov	r7, #0
	mov	r1, r4
	mov	r2, r6
	mov	r3, r5
	str	r7, [sp]
	bl	_ZSt20__to_chars_float16_tPcS_fSt12chars_format
	mov	r0, #3
	ldr	r2, [sp, #24]
	str	r0, [sp]
	add	r0, sp, #12
	add	r3, sp, #20
	mov	r1, r4
	str	r7, [sp, #20]
	bl	_ZSt22__from_chars_float16_tPKcS0_RfSt12chars_format
	ldr	r0, [sp, #24]
	mov	r1, r5
	strb	r7, [r0]
	ldr	r0, [sp, #20]
	bl	__aeabi_fcmpeq
	mov	r2, r0
	cmp	r0, #0
	ldr	r0, [sp, #16]
	movwne	r2, #1
	mov	r1, r4
	clz	r0, r0
	lsr	r3, r0, #5
	ldr	r0, .LCPI3_0
.LPC3_0:
	add	r0, pc, r0
	bl	printf
	mov	r0, #1
	mov	r1, r4
	str	r0, [sp]
	add	r0, sp, #4
	mov	r2, r6
	mov	r3, r5
	bl	_ZSt20__to_chars_float16_tPcS_fSt12chars_format
	ldr	r0, [sp, #4]
	mov	r1, r4
	strb	r7, [r0]
	ldr	r0, .LCPI3_1
.LPC3_1:
	add	r0, pc, r0
	bl	printf
	mov	r0, #4
	mov	r1, r4
	str	r0, [sp]
	add	r0, sp, #4
	mov	r2, r6
	mov	r3, r5
	bl	_ZSt20__to_chars_float16_tPcS_fSt12chars_format
	ldr	r0, [sp, #4]
	mov	r1, r4
	strb	r7, [r0]
	ldr	r0, .LCPI3_2
.LPC3_2:
	add	r0, pc, r0
	bl	printf
	add	sp, sp, #96
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.1:
.LCPI3_0:
	.long	.L.str.25-(.LPC3_0+8)
.LCPI3_1:
	.long	.L.str.26-(.LPC3_1+8)
.LCPI3_2:
	.long	.L.str.27-(.LPC3_2+8)
.Lfunc_end3:
	.size	_ZL4halff, .Lfunc_end3-_ZL4halff
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL5brainf
	.type	_ZL5brainf,%function
	.code	32                              @ @_ZL5brainf
_ZL5brainf:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#96
	sub	sp, sp, #96
	add	r4, sp, #32
	mov	r5, r0
	add	r6, r4, #64
	add	r0, sp, #24
	mov	r7, #0
	mov	r1, r4
	mov	r2, r6
	mov	r3, r5
	str	r7, [sp]
	bl	_ZSt21__to_chars_bfloat16_tPcS_fSt12chars_format
	mov	r0, #3
	ldr	r2, [sp, #24]
	str	r0, [sp]
	add	r0, sp, #12
	add	r3, sp, #20
	mov	r1, r4
	str	r7, [sp, #20]
	bl	_ZSt23__from_chars_bfloat16_tPKcS0_RfSt12chars_format
	ldr	r0, [sp, #24]
	mov	r1, r5
	strb	r7, [r0]
	ldr	r0, [sp, #20]
	bl	__aeabi_fcmpeq
	mov	r2, r0
	cmp	r0, #0
	ldr	r0, [sp, #16]
	movwne	r2, #1
	mov	r1, r4
	clz	r0, r0
	lsr	r3, r0, #5
	ldr	r0, .LCPI4_0
.LPC4_0:
	add	r0, pc, r0
	bl	printf
	mov	r0, #1
	mov	r1, r4
	str	r0, [sp]
	add	r0, sp, #4
	mov	r2, r6
	mov	r3, r5
	bl	_ZSt21__to_chars_bfloat16_tPcS_fSt12chars_format
	ldr	r0, [sp, #4]
	mov	r1, r4
	strb	r7, [r0]
	ldr	r0, .LCPI4_1
.LPC4_1:
	add	r0, pc, r0
	bl	printf
	mov	r0, #4
	mov	r1, r4
	str	r0, [sp]
	add	r0, sp, #4
	mov	r2, r6
	mov	r3, r5
	bl	_ZSt21__to_chars_bfloat16_tPcS_fSt12chars_format
	ldr	r0, [sp, #4]
	mov	r1, r4
	strb	r7, [r0]
	ldr	r0, .LCPI4_2
.LPC4_2:
	add	r0, pc, r0
	bl	printf
	add	sp, sp, #96
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.1:
.LCPI4_0:
	.long	.L.str.25-(.LPC4_0+8)
.LCPI4_1:
	.long	.L.str.26-(.LPC4_1+8)
.LCPI4_2:
	.long	.L.str.27-(.LPC4_2+8)
.Lfunc_end4:
	.size	_ZL5brainf, .Lfunc_end4-_ZL5brainf
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZN11open_bufferD0Ev,"axG",%progbits,_ZN11open_bufferD0Ev,comdat
	.weak	_ZN11open_bufferD0Ev            @ -- Begin function _ZN11open_bufferD0Ev
	.p2align	2
	.type	_ZN11open_bufferD0Ev,%function
	.code	32                              @ @_ZN11open_bufferD0Ev
_ZN11open_bufferD0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt12strstreambufD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end5:
	.size	_ZN11open_bufferD0Ev, .Lfunc_end5-_ZN11open_bufferD0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"numbers "
	.size	.L.str, 9

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	" and enough text to grow the buffer twice"
	.size	.L.str.1, 42

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	" | "
	.size	.L.str.2, 4

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"\n"
	.size	.L.str.3, 2

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"0123456789abcdef"
	.size	.L.str.4, 17

	.type	.L__const.main.more,%object     @ @__const.main.more
	.section	.rodata.cst16,"aM",%progbits,16
	.p2align	3, 0x0
.L__const.main.more:
	.asciz	"ab\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.size	.L__const.main.more, 16

	.type	.L.str.5,%object                @ @.str.5
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.5:
	.asciz	"cd"
	.size	.L.str.5, 3

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"12 0x1f word rest"
	.size	.L.str.6, 18

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	" "
	.size	.L.str.7, 2

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"abcdef"
	.size	.L.str.8, 7

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"one two "
	.size	.L.str.9, 9

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"TWO"
	.size	.L.str.10, 4

	.type	_ZL4made,%object                @ @_ZL4made
	.local	_ZL4made
	.comm	_ZL4made,4,4
	.type	_ZL7dropped,%object             @ @_ZL7dropped
	.local	_ZL7dropped
	.comm	_ZL7dropped,4,4
	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"read"
	.size	.L.str.11, 5

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"65519.99"
	.size	.L.str.12, 9

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"65520"
	.size	.L.str.13, 6

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"1.00048828125"
	.size	.L.str.14, 14

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"1.000488281250000000000000000000000001"
	.size	.L.str.15, 39

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"1.001p3"
	.size	.L.str.16, 8

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"1.0020000000000000001p3"
	.size	.L.str.17, 24

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"1e-9"
	.size	.L.str.18, 5

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"3.4e38"
	.size	.L.str.19, 7

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"1.00390625"
	.size	.L.str.20, 11

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"1.0039062500000000000000000000000001"
	.size	.L.str.21, 37

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"-inf"
	.size	.L.str.22, 5

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"basic_string::_M_create"
	.size	.L.str.24, 24

	.type	_ZTV11open_buffer,%object       @ @_ZTV11open_buffer
	.section	.data.rel.ro._ZTV11open_buffer,"awG",%progbits,_ZTV11open_buffer,comdat
	.weak	_ZTV11open_buffer
	.p2align	2, 0x0
_ZTV11open_buffer:
	.long	0
	.long	_ZTI11open_buffer
	.long	_ZNSt12strstreambufD2Ev
	.long	_ZN11open_bufferD0Ev
	.long	_ZNSt15basic_streambufIcSt11char_traitsIcEE5imbueERKSt6locale
	.long	_ZNSt12strstreambuf6setbufEPci
	.long	_ZNSt12strstreambuf7seekoffExSt12_Ios_SeekdirSt13_Ios_Openmode
	.long	_ZNSt12strstreambuf7seekposESt4fposI11__mbstate_tESt13_Ios_Openmode
	.long	_ZNSt15basic_streambufIcSt11char_traitsIcEE4syncEv
	.long	_ZNSt15basic_streambufIcSt11char_traitsIcEE9showmanycEv
	.long	_ZNSt15basic_streambufIcSt11char_traitsIcEE6xsgetnEPci
	.long	_ZNSt12strstreambuf9underflowEv
	.long	_ZNSt15basic_streambufIcSt11char_traitsIcEE5uflowEv
	.long	_ZNSt12strstreambuf9pbackfailEi
	.long	_ZNSt15basic_streambufIcSt11char_traitsIcEE6xsputnEPKci
	.long	_ZNSt12strstreambuf8overflowEi
	.size	_ZTV11open_buffer, 64

	.type	_ZTS11open_buffer,%object       @ @_ZTS11open_buffer
	.section	.rodata._ZTS11open_buffer,"aG",%progbits,_ZTS11open_buffer,comdat
	.weak	_ZTS11open_buffer
_ZTS11open_buffer:
	.asciz	"11open_buffer"
	.size	_ZTS11open_buffer, 14

	.type	_ZTI11open_buffer,%object       @ @_ZTI11open_buffer
	.section	.data.rel.ro._ZTI11open_buffer,"awG",%progbits,_ZTI11open_buffer,comdat
	.weak	_ZTI11open_buffer
	.p2align	2, 0x0
_ZTI11open_buffer:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTS11open_buffer
	.long	_ZTISt12strstreambuf
	.size	_ZTI11open_buffer, 12

	.type	.L.str.25,%object               @ @.str.25
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.25:
	.asciz	"%s %d %d"
	.size	.L.str.25, 9

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	" %s"
	.size	.L.str.26, 4

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	" %s\n"
	.size	.L.str.27, 5

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"%s: %d %d %a\n"
	.size	.L.str.28, 14

	.section	".linker-options","e",%llvm_linker_options
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym _ZL4makej
	.addrsig_sym _ZL4dropPv
	.addrsig_sym __cxa_end_cleanup
	.addrsig_sym _ZSt4cout
	.addrsig_sym _ZTVN10__cxxabiv120__si_class_type_infoE
	.addrsig_sym _ZTS11open_buffer
	.addrsig_sym _ZTISt12strstreambuf
	.addrsig_sym _ZTI11open_buffer
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

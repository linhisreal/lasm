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
	.file	"tasks.cpp"
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev,"axG",%progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev @ -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	.p2align	2
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev,%function
	.code	32                              @ @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev:
	.fnstart
@ %bb.0:
	mov	r2, r0
	ldr	r1, [r2], #8
	cmp	r1, r2
	bxeq	lr
.LBB0_1:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r4
	pop	{r4, lr}
	bx	lr
.Lfunc_end0:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev, .Lfunc_end0-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZN4LoudD2Ev,"axG",%progbits,_ZN4LoudD2Ev,comdat
	.weak	_ZN4LoudD2Ev                    @ -- Begin function _ZN4LoudD2Ev
	.p2align	2
	.type	_ZN4LoudD2Ev,%function
	.code	32                              @ @_ZN4LoudD2Ev
_ZN4LoudD2Ev:
	.fnstart
@ %bb.0:
	ldr	r1, [r0]
	cmp	r1, #0
	bxeq	lr
.LBB1_1:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r2, .LCPI1_0
	mov	r4, r0
.LPC1_0:
	add	r2, pc, r2
	mov	r0, r2
	bl	printf
	mov	r0, r4
	pop	{r4, lr}
	bx	lr
	.p2align	2
@ %bb.2:
.LCPI1_0:
	.long	.L.str.9-(.LPC1_0+8)
.Lfunc_end1:
	.size	_ZN4LoudD2Ev, .Lfunc_end1-_ZN4LoudD2Ev
	.fnend
                                        @ -- End function
	.text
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
	.pad	#428
	sub	sp, sp, #428
	ldr	r0, .LCPI2_60
	mov	r1, #0
	mov	r2, #2
	mov	r3, #0
	mov	r6, #0
.LPC2_0:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	setvbuf
	str	r6, [sp, #424]
	mov	r4, #0
	str	r6, [sp, #420]
	mov	r8, #0
	str	r6, [sp, #412]
	str	r6, [sp, #408]
	str	r6, [sp, #404]
	str	r6, [sp, #400]
	str	r6, [sp, #396]
	str	r6, [sp, #392]
	str	r6, [sp, #232]
	str	r6, [sp, #228]
	str	r6, [sp, #224]
	ldr	r0, .LCPI2_61
.LPC2_1:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [sp, #16]                   @ 4-byte Spill
	b	.LBB2_3
.LBB2_1:                                @   in Loop: Header=BB2_3 Depth=1
	ldr	r0, [sp, #228]
	add	r4, r0, #4
	str	r4, [sp, #228]
.LBB2_2:                                @   in Loop: Header=BB2_3 Depth=1
	add	r8, r8, #1
	cmp	r8, #4
	beq	.LBB2_23
.LBB2_3:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB2_19 Depth 2
	ldr	r0, [sp, #232]
	cmp	r4, r0
	beq	.LBB2_8
@ %bb.4:                                @   in Loop: Header=BB2_3 Depth=1
	str	r6, [r4]
.Ltmp0:
	mov	r0, #20
	bl	_Znwj
.Ltmp1:
@ %bb.5:                                @   in Loop: Header=BB2_3 Depth=1
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	str	r0, [sp, #48]
	stm	r0, {r1, r8}
	add	r1, sp, #424
	str	r1, [r0, #8]
	add	r1, sp, #392
	str	r1, [r0, #12]
	add	r1, sp, #420
	str	r1, [r0, #16]
.Ltmp2:
	ldr	r2, .LCPI2_62
	add	r1, sp, #48
	mov	r0, r4
.LPC2_2:
	add	r2, pc, r2
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp3:
@ %bb.6:                                @   in Loop: Header=BB2_3 Depth=1
	ldr	r0, [sp, #48]
	cmp	r0, #0
	beq	.LBB2_1
@ %bb.7:                                @   in Loop: Header=BB2_3 Depth=1
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
	b	.LBB2_1
.LBB2_8:                                @   in Loop: Header=BB2_3 Depth=1
	ldr	r5, [sp, #224]
	sub	r0, r4, r5
	cmn	r0, #-2147483644
	beq	.LBB2_337
@ %bb.9:                                @   in Loop: Header=BB2_3 Depth=1
	asr	r10, r0, #2
	cmp	r10, #1
	mov	r1, #1
	mvn	r9, #-536870912
	asrhi	r1, r0, #2
	add	r0, r1, r0, asr #2
	cmn	r0, #-536870911
	movlo	r9, r0
	cmp	r0, r1
	mvn	r0, #-536870912
	movlo	r9, r0
	cmp	r9, #0
	beq	.LBB2_12
@ %bb.10:                               @   in Loop: Header=BB2_3 Depth=1
.Ltmp5:
	lsl	r0, r9, #2
	bl	_Znwj
.Ltmp6:
@ %bb.11:                               @   in Loop: Header=BB2_3 Depth=1
	mov	r11, r0
	b	.LBB2_13
.LBB2_12:                               @   in Loop: Header=BB2_3 Depth=1
	mov	r11, #0
.LBB2_13:                               @   in Loop: Header=BB2_3 Depth=1
	mov	r7, r11
	str	r6, [r7, r10, lsl #2]!
.Ltmp8:
	mov	r0, #20
	bl	_Znwj
.Ltmp9:
@ %bb.14:                               @   in Loop: Header=BB2_3 Depth=1
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	str	r0, [sp, #48]
	stm	r0, {r1, r8}
	add	r1, sp, #424
	str	r1, [r0, #8]
	add	r1, sp, #392
	str	r1, [r0, #12]
	add	r1, sp, #420
	str	r1, [r0, #16]
.Ltmp11:
	ldr	r2, .LCPI2_63
	add	r1, sp, #48
	mov	r0, r7
.LPC2_4:
	add	r2, pc, r2
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp12:
@ %bb.15:                               @   in Loop: Header=BB2_3 Depth=1
	ldr	r0, [sp, #48]
	cmp	r0, #0
	beq	.LBB2_17
@ %bb.16:                               @   in Loop: Header=BB2_3 Depth=1
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
.LBB2_17:                               @   in Loop: Header=BB2_3 Depth=1
	cmp	r5, r4
	mov	r7, r11
	beq	.LBB2_20
@ %bb.18:                               @   in Loop: Header=BB2_3 Depth=1
	mov	r7, r11
	mov	r0, r5
.LBB2_19:                               @   Parent Loop BB2_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldr	r1, [r0]
	str	r1, [r7], #4
	str	r6, [r0], #4
	cmp	r0, r4
	bne	.LBB2_19
.LBB2_20:                               @   in Loop: Header=BB2_3 Depth=1
	cmp	r5, #0
	beq	.LBB2_22
@ %bb.21:                               @   in Loop: Header=BB2_3 Depth=1
	mov	r0, r5
	bl	_ZdlPv
.LBB2_22:                               @   in Loop: Header=BB2_3 Depth=1
	add	r4, r7, #4
	add	r0, r11, r9, lsl #2
	str	r4, [sp, #228]
	str	r11, [sp, #224]
	str	r0, [sp, #232]
	b	.LBB2_2
.LBB2_23:
	ldr	r5, [sp, #224]
	cmp	r5, r4
	beq	.LBB2_31
@ %bb.24:
	mov	r6, r5
.LBB2_25:                               @ =>This Inner Loop Header: Depth=1
.Ltmp20:
	mov	r0, r6
	bl	_ZNSt6thread4joinEv
.Ltmp21:
@ %bb.26:                               @   in Loop: Header=BB2_25 Depth=1
	add	r6, r6, #4
	cmp	r6, r4
	bne	.LBB2_25
@ %bb.27:
	cmp	r5, r4
	beq	.LBB2_31
@ %bb.28:
	mov	r0, r5
.LBB2_29:                               @ =>This Inner Loop Header: Depth=1
	ldr	r1, [r0]
	cmp	r1, #0
	bne	.LBB2_279
@ %bb.30:                               @   in Loop: Header=BB2_29 Depth=1
	add	r0, r0, #4
	cmp	r0, r4
	bne	.LBB2_29
.LBB2_31:
	cmp	r5, #0
	beq	.LBB2_33
@ %bb.32:
	mov	r0, r5
	bl	_ZdlPv
.LBB2_33:
	ldr	r1, [sp, #424]
	dmb	ish
	ldr	r2, .LCPI2_64
	bl	__aeabi_read_tp
	ldr	r5, .LCPI2_65
	ldr	r3, [r0, r2]
	ldr	r2, [sp, #420]
	ldrb	r0, [r0, r5]
	cmp	r0, #0
	beq	.LBB2_334
.LBB2_34:
	ldr	r4, .LCPI2_66
	bl	__aeabi_read_tp
	ldr	r0, [r0, r4]
	str	r0, [sp]
	ldr	r0, .LCPI2_67
.LPC2_8:
	add	r0, pc, r0
	bl	printf
	add	r4, sp, #224
	mov	r5, #0
	add	r11, r4, #24
	str	r5, [sp, #244]
	str	r5, [sp, #240]
	mov	r0, r11
	str	r5, [sp, #236]
	str	r5, [sp, #232]
	str	r5, [sp, #228]
	str	r5, [sp, #224]
	bl	_ZNSt18condition_variableC1Ev
	add	r0, r4, #72
	str	r0, [sp, #12]                   @ 4-byte Spill
	bl	_ZNSt18condition_variableC1Ev
	add	r6, r4, #120
	mov	r1, #0
	mov	r2, #40
	mov	r0, r6
	bl	memset
.Ltmp23:
	mov	r0, r6
	mov	r1, #0
	str	r6, [sp, #8]                    @ 4-byte Spill
	bl	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj
.Ltmp24:
@ %bb.35:
	strb	r5, [sp, #384]
	str	r5, [sp, #220]
	str	r5, [sp, #216]
.Ltmp26:
	mov	r0, #12
	bl	_Znwj
.Ltmp27:
@ %bb.36:
	ldr	r2, .LCPI2_68
	add	r1, sp, #220
	str	r1, [r0, #8]
.LPC2_9:
	add	r2, pc, r2
	str	r0, [sp, #48]
	add	r2, r2, #8
	stm	r0, {r2, r4}
.Ltmp29:
	ldr	r2, .LCPI2_69
	add	r0, sp, #216
	add	r1, sp, #48
.LPC2_10:
	add	r2, pc, r2
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp30:
@ %bb.37:
	ldr	r0, [sp, #48]
	cmp	r0, #0
	beq	.LBB2_39
@ %bb.38:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
.LBB2_39:
	add	r8, sp, #192
	add	r5, sp, #224
	add	r4, r8, #8
	mov	r9, #0
	mov	r10, #120
	mov	r6, #0
	b	.LBB2_41
.LBB2_40:                               @   in Loop: Header=BB2_41 Depth=1
	add	r6, r6, #1
	cmp	r6, #100
	beq	.LBB2_51
.LBB2_41:                               @ =>This Inner Loop Header: Depth=1
	cmp	r6, #16
	str	r4, [sp, #192]
	blo	.LBB2_44
@ %bb.42:                               @   in Loop: Header=BB2_41 Depth=1
.Ltmp32:
	add	r0, r6, #1
	bl	_Znwj
.Ltmp33:
@ %bb.43:                               @   in Loop: Header=BB2_41 Depth=1
	mov	r7, r0
	str	r6, [sp, #200]
	str	r0, [sp, #192]
	b	.LBB2_47
.LBB2_44:                               @   in Loop: Header=BB2_41 Depth=1
	cmp	r6, #0
	mov	r7, r4
	beq	.LBB2_48
@ %bb.45:                               @   in Loop: Header=BB2_41 Depth=1
	cmp	r6, #1
	mov	r7, r4
	bne	.LBB2_47
@ %bb.46:                               @   in Loop: Header=BB2_41 Depth=1
	mov	r7, r4
	strb	r10, [sp, #200]
	b	.LBB2_48
.LBB2_47:                               @   in Loop: Header=BB2_41 Depth=1
	mov	r0, r7
	mov	r1, #120
	mov	r2, r6
	bl	memset
.LBB2_48:                               @   in Loop: Header=BB2_41 Depth=1
	str	r6, [sp, #196]
	strb	r9, [r7, r6]
.Ltmp35:
	mov	r0, r5
	mov	r1, r8
	bl	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_
.Ltmp36:
@ %bb.49:                               @   in Loop: Header=BB2_41 Depth=1
	ldr	r0, [sp, #192]
	cmp	r0, r4
	beq	.LBB2_40
@ %bb.50:                               @   in Loop: Header=BB2_41 Depth=1
	bl	_ZdlPv
	b	.LBB2_40
.LBB2_51:
	add	r0, sp, #224
	bl	pthread_mutex_lock
	cmp	r0, #0
	bne	.LBB2_341
@ %bb.52:
	mov	r0, #1
	strb	r0, [sp, #384]
	mov	r0, r11
	bl	_ZNSt18condition_variable10notify_allEv
	add	r0, sp, #224
	bl	pthread_mutex_unlock
.Ltmp40:
	add	r0, sp, #216
	bl	_ZNSt6thread4joinEv
.Ltmp41:
@ %bb.53:
	ldr	r1, [sp, #220]
	ldr	r0, .LCPI2_70
.LPC2_11:
	add	r0, pc, r0
	bl	printf
	mov	r4, #0
	str	r4, [sp, #52]
	str	r4, [sp, #48]
.Ltmp43:
	mov	r0, #48
	bl	_Znwj
.Ltmp44:
@ %bb.54:
	mov	r7, r0
	mov	r0, #1
	str	r0, [r7, #8]
	mov	r5, r7
	str	r4, [r7, #28]
	str	r4, [r7, #32]
	str	r4, [r7, #36]
	strb	r4, [r7, #24]
	str	r4, [r7, #16]
	str	r4, [r7, #20]
	mov	r4, r7
	ldr	r1, .LCPI2_71
	str	r0, [r4, #4]!
.LPC2_12:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r7]
	ldr	r0, .LCPI2_72
.LPC2_13:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r5, #12]!
.Ltmp46:
	mov	r0, #16
	bl	_Znwj
.Ltmp47:
@ %bb.55:
.Ltmp49:
	bl	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp50:
@ %bb.56:
	mov	r6, #0
	mov	r1, #21
	strb	r6, [r0, #12]
	strd	r0, r1, [r7, #40]
	ldr	r1, .LCPI2_73
	str	r6, [sp, #104]
.LPC2_14:
	add	r1, pc, r1
	add	r8, r1, #8
	str	r8, [r0]
.Ltmp52:
	mov	r0, #16
	bl	_Znwj
.Ltmp53:
@ %bb.57:
	ldr	r1, .LCPI2_74
	ldr	r2, .LCPI2_75
.LPC2_15:
	add	r1, pc, r1
	str	r1, [r0, #8]
.LPC2_16:
	add	r2, pc, r2
	str	r6, [r0, #12]
	add	r2, r2, #8
	str	r0, [sp, #164]
	stm	r0, {r2, r5}
.Ltmp55:
	ldr	r2, .LCPI2_76
	add	r0, sp, #104
	add	r1, sp, #164
.LPC2_17:
	add	r2, pc, r2
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp56:
@ %bb.58:
	ldr	r0, [sp, #164]
	cmp	r0, #0
	beq	.LBB2_60
@ %bb.59:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
.LBB2_60:
	ldr	r0, [r7, #32]
	cmp	r0, #0
	bne	.LBB2_279
@ %bb.61:
	ldr	r0, [sp, #104]
	str	r0, [r7, #32]
	str	r7, [sp, #52]
	str	r5, [sp, #48]
	str	r7, [sp, #188]
	str	r5, [sp, #184]
	ldr	r6, .LCPI2_77
.LPC2_18:
	ldr	r6, [pc, r6]
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB2_63
@ %bb.62:
	ldr	r0, [r4]
	add	r0, r0, #1
	str	r0, [r4]
	b	.LBB2_66
.LBB2_63:
	dmb	ish
.LBB2_64:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r4]
	add	r0, r0, #1
	strex	r1, r0, [r4]
	cmp	r1, #0
	bne	.LBB2_64
@ %bb.65:
	dmb	ish
	ldr	r5, [sp, #184]
	cmp	r5, #0
	beq	.LBB2_350
.LBB2_66:
	add	r0, r5, #12
	mov	r2, #1
	dmb	ish
.LBB2_67:                               @ =>This Inner Loop Header: Depth=1
	ldrexb	r1, [r0]
	strexb	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB2_67
@ %bb.68:
	cmp	r1, #0
	dmb	ish
	bne	.LBB2_343
@ %bb.69:
	ldr	r4, [sp, #52]
	cmp	r4, #0
	beq	.LBB2_78
@ %bb.70:
	ldrb	r1, [r6]
	add	r0, r4, #4
	cmp	r1, #0
	beq	.LBB2_72
@ %bb.71:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB2_75
	b	.LBB2_78
.LBB2_72:
	dmb	ish
.LBB2_73:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB2_73
@ %bb.74:
	dmb	ish
	cmp	r1, #1
	bne	.LBB2_78
.LBB2_75:
	mov	r5, r4
	ldr	r0, [r5], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB2_122
@ %bb.76:
	ldr	r0, [r5]
	sub	r1, r0, #1
	str	r1, [r5]
	cmp	r0, #1
	bne	.LBB2_78
.LBB2_77:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
.LBB2_78:
	mov	r4, #0
	str	r4, [sp, #52]
	str	r4, [sp, #48]
.Ltmp64:
	mov	r0, #48
	bl	_Znwj
.Ltmp65:
@ %bb.79:
	mov	r5, r0
	mov	r0, #1
	str	r0, [r5, #8]
	mov	r7, r5
	str	r4, [r5, #28]
	mov	r6, r5
	str	r4, [r5, #32]
	str	r4, [r5, #36]
	strb	r4, [r5, #24]
	str	r4, [r5, #16]
	str	r4, [r5, #20]
	ldr	r1, .LCPI2_78
	str	r0, [r7, #4]!
.LPC2_19:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r5]
	ldr	r0, .LCPI2_79
.LPC2_20:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r6, #12]!
.Ltmp67:
	mov	r0, #16
	bl	_Znwj
.Ltmp68:
@ %bb.80:
.Ltmp70:
	bl	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp71:
@ %bb.81:
	add	r10, r5, #40
	mov	r4, #0
	strb	r4, [r0, #12]
	str	r0, [r10]
	str	r8, [r0]
	str	r4, [sp, #104]
.Ltmp73:
	mov	r0, #16
	bl	_Znwj
.Ltmp74:
@ %bb.82:
	ldr	r1, .LCPI2_80
	ldr	r2, .LCPI2_81
.LPC2_21:
	add	r1, pc, r1
	str	r1, [r0, #8]
.LPC2_22:
	add	r2, pc, r2
	str	r4, [r0, #12]
	add	r2, r2, #8
	str	r0, [sp, #164]
	stm	r0, {r2, r6}
.Ltmp76:
	ldr	r2, .LCPI2_82
	add	r9, sp, #164
	add	r0, sp, #104
.LPC2_23:
	add	r2, pc, r2
	mov	r1, r9
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp77:
@ %bb.83:
	ldr	r0, [sp, #164]
	cmp	r0, #0
	beq	.LBB2_85
@ %bb.84:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
.LBB2_85:
	ldr	r0, [r5, #32]
	ldr	r10, .LCPI2_83
	cmp	r0, #0
.LPC2_24:
	ldr	r10, [pc, r10]
	bne	.LBB2_279
@ %bb.86:
	ldr	r0, [sp, #104]
	str	r0, [r5, #32]
	ldrb	r0, [r10]
	str	r5, [sp, #52]
	cmp	r0, #0
	str	r6, [sp, #48]
	str	r5, [sp, #180]
	str	r6, [sp, #176]
	beq	.LBB2_88
@ %bb.87:
	ldr	r0, [r7]
	add	r0, r0, #1
	str	r0, [r7]
	b	.LBB2_91
.LBB2_88:
	dmb	ish
.LBB2_89:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r7]
	add	r0, r0, #1
	strex	r1, r0, [r7]
	cmp	r1, #0
	bne	.LBB2_89
@ %bb.90:
	dmb	ish
	ldr	r6, [sp, #176]
	cmp	r6, #0
	beq	.LBB2_353
.LBB2_91:
	add	r0, r6, #12
	mov	r2, #1
	dmb	ish
.LBB2_92:                               @ =>This Inner Loop Header: Depth=1
	ldrexb	r1, [r0]
	strexb	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB2_92
@ %bb.93:
	cmp	r1, #0
	dmb	ish
	bne	.LBB2_344
@ %bb.94:
	ldr	r4, [sp, #52]
	cmp	r4, #0
	beq	.LBB2_103
@ %bb.95:
	ldrb	r1, [r10]
	add	r0, r4, #4
	cmp	r1, #0
	beq	.LBB2_97
@ %bb.96:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB2_100
	b	.LBB2_103
.LBB2_97:
	dmb	ish
.LBB2_98:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB2_98
@ %bb.99:
	dmb	ish
	cmp	r1, #1
	bne	.LBB2_103
.LBB2_100:
	mov	r5, r4
	ldr	r0, [r5], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r10]
	cmp	r0, #0
	beq	.LBB2_125
@ %bb.101:
	ldr	r0, [r5]
	sub	r1, r0, #1
	str	r1, [r5]
	cmp	r0, #1
	bne	.LBB2_103
.LBB2_102:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
.LBB2_103:
	add	r0, sp, #184
	str	r0, [sp, #48]
.Ltmp85:
	bl	_ZNKSt14__basic_futureIiE13_M_get_resultEv
.Ltmp86:
@ %bb.104:
	ldr	r5, [sp, #188]
	mov	r1, #0
	ldr	r4, [r0, #8]
	cmp	r5, #0
	str	r1, [sp, #184]
	str	r1, [sp, #188]
	beq	.LBB2_113
@ %bb.105:
	ldrb	r1, [r10]
	add	r0, r5, #4
	cmp	r1, #0
	beq	.LBB2_107
@ %bb.106:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB2_110
	b	.LBB2_113
.LBB2_107:
	dmb	ish
.LBB2_108:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB2_108
@ %bb.109:
	dmb	ish
	cmp	r1, #1
	bne	.LBB2_113
.LBB2_110:
	mov	r6, r5
	ldr	r0, [r6], #8
	ldr	r1, [r0, #8]
	mov	r0, r5
	blx	r1
	ldrb	r0, [r10]
	cmp	r0, #0
	beq	.LBB2_128
@ %bb.111:
	ldr	r0, [r6]
	sub	r1, r0, #1
	str	r1, [r6]
	cmp	r0, #1
	bne	.LBB2_113
.LBB2_112:
	ldr	r0, [r5]
	ldr	r1, [r0, #12]
	mov	r0, r5
	blx	r1
.LBB2_113:
	ldr	r0, .LCPI2_84
	mov	r1, r4
.LPC2_25:
	add	r0, pc, r0
	bl	printf
	add	r0, sp, #176
	str	r0, [sp, #48]
.Ltmp88:
	bl	_ZNKSt14__basic_futureIiE13_M_get_resultEv
.Ltmp89:
@ %bb.114:
	ldr	r4, [sp, #180]
	mov	r0, #0
	str	r0, [sp, #176]
	cmp	r4, #0
	str	r0, [sp, #180]
	beq	.LBB2_135
@ %bb.115:
	ldrb	r1, [r10]
	add	r0, r4, #4
	cmp	r1, #0
	beq	.LBB2_117
@ %bb.116:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB2_120
	b	.LBB2_135
.LBB2_117:
	dmb	ish
.LBB2_118:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB2_118
@ %bb.119:
	dmb	ish
	cmp	r1, #1
	bne	.LBB2_135
.LBB2_120:
	mov	r5, r4
	ldr	r0, [r5], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r10]
	cmp	r0, #0
	beq	.LBB2_131
@ %bb.121:
	ldr	r0, [r5]
	sub	r1, r0, #1
	str	r1, [r5]
	cmp	r0, #1
	beq	.LBB2_134
	b	.LBB2_135
.LBB2_122:
	dmb	ish
.LBB2_123:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r5]
	sub	r1, r0, #1
	strex	r2, r1, [r5]
	cmp	r2, #0
	bne	.LBB2_123
@ %bb.124:
	dmb	ish
	cmp	r0, #1
	beq	.LBB2_77
	b	.LBB2_78
.LBB2_125:
	dmb	ish
.LBB2_126:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r5]
	sub	r1, r0, #1
	strex	r2, r1, [r5]
	cmp	r2, #0
	bne	.LBB2_126
@ %bb.127:
	dmb	ish
	cmp	r0, #1
	beq	.LBB2_102
	b	.LBB2_103
.LBB2_128:
	dmb	ish
.LBB2_129:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r6]
	sub	r1, r0, #1
	strex	r2, r1, [r6]
	cmp	r2, #0
	bne	.LBB2_129
@ %bb.130:
	dmb	ish
	cmp	r0, #1
	beq	.LBB2_112
	b	.LBB2_113
.LBB2_131:
	dmb	ish
.LBB2_132:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r5]
	sub	r1, r0, #1
	strex	r2, r1, [r5]
	cmp	r2, #0
	bne	.LBB2_132
@ %bb.133:
	dmb	ish
	cmp	r0, #1
	bne	.LBB2_135
.LBB2_134:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
.LBB2_135:
.Ltmp94:
	mov	r0, #32
	bl	_Znwj
.Ltmp95:
@ %bb.136:
	mov	r2, #0
	mov	r1, #1
	str	r2, [r0, #28]
	strb	r2, [r0, #24]
	str	r2, [r0, #16]
	str	r2, [r0, #20]
	ldr	r2, .LCPI2_85
	str	r1, [r0, #4]
.LPC2_27:
	add	r2, pc, r2
	str	r1, [r0, #8]
	add	r2, r2, #8
	str	r2, [r0]
	str	r0, [sp, #168]
	ldr	r1, .LCPI2_86
.LPC2_28:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0, #12]!
	str	r0, [sp, #164]
.Ltmp97:
	mov	r0, #16
	bl	_Znwj
.Ltmp98:
@ %bb.137:
.Ltmp100:
	bl	_ZNSt13__future_base12_Result_baseC2Ev
.Ltmp101:
@ %bb.138:
	mov	r1, #0
	str	r8, [r0]
	strb	r1, [r0, #12]
	ldr	r1, [sp, #168]
	str	r0, [sp, #172]
	ldr	r0, [sp, #164]
	cmp	r1, #0
	str	r0, [sp, #156]
	str	r1, [sp, #160]
	beq	.LBB2_141
@ %bb.139:
	ldrb	r2, [r10]
	add	r1, r1, #4
	cmp	r2, #0
	beq	.LBB2_157
@ %bb.140:
	ldr	r2, [r1]
	add	r2, r2, #1
	str	r2, [r1]
.LBB2_141:
	cmp	r0, #0
	beq	.LBB2_160
.LBB2_142:
	add	r0, r0, #12
	mov	r2, #1
	dmb	ish
.LBB2_143:                              @ =>This Inner Loop Header: Depth=1
	ldrexb	r1, [r0]
	strexb	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB2_143
@ %bb.144:
	cmp	r1, #0
	dmb	ish
	bne	.LBB2_345
@ %bb.145:
	mov	r0, #0
	str	r0, [sp, #52]
	mov	r0, #5
	str	r0, [sp, #48]
	ldr	r0, [sp, #156]
	cmp	r0, #0
	beq	.LBB2_348
@ %bb.146:
.Ltmp103:
	add	r1, sp, #48
	bl	_ZNSt13__future_base13_State_baseV28wait_forIxSt5ratioILx1ELx1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE
.Ltmp104:
@ %bb.147:
	sub	r0, r0, #1
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI2_87
.LPC2_29:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	str	r0, [sp, #104]
.Ltmp105:
	mov	r0, #8
	bl	_Znwj
.Ltmp106:
@ %bb.148:
	ldr	r1, .LCPI2_88
	str	r0, [sp, #48]
.LPC2_30:
	add	r1, pc, r1
	add	r8, r1, #8
	strd	r8, r9, [r0]
.Ltmp108:
	ldr	r2, .LCPI2_89
	add	r0, sp, #104
	add	r1, sp, #48
.LPC2_31:
	add	r2, pc, r2
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp109:
@ %bb.149:
	ldr	r0, [sp, #48]
	cmp	r0, #0
	beq	.LBB2_151
@ %bb.150:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
.LBB2_151:
.Ltmp111:
	add	r9, sp, #104
	mov	r0, r9
	bl	_ZNSt6thread4joinEv
.Ltmp112:
@ %bb.152:
	ldr	r0, [sp, #104]
	cmp	r0, #0
	bne	.LBB2_279
@ %bb.153:
	add	r0, sp, #156
	str	r0, [sp, #48]
.Ltmp114:
	bl	_ZNKSt14__basic_futureIiE13_M_get_resultEv
.Ltmp115:
@ %bb.154:
	ldr	r5, [sp, #160]
	mov	r6, #0
	ldr	r4, [r0, #8]
	cmp	r5, #0
	str	r6, [sp, #156]
	str	r6, [sp, #160]
	beq	.LBB2_167
@ %bb.155:
	ldrb	r1, [r10]
	add	r0, r5, #4
	cmp	r1, #0
	beq	.LBB2_161
@ %bb.156:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB2_164
	b	.LBB2_167
.LBB2_157:
	dmb	ish
.LBB2_158:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r1]
	add	r0, r0, #1
	strex	r2, r0, [r1]
	cmp	r2, #0
	bne	.LBB2_158
@ %bb.159:
	dmb	ish
	ldr	r0, [sp, #156]
	cmp	r0, #0
	bne	.LBB2_142
.LBB2_160:
	mov	r0, #3
	b	.LBB2_346
.LBB2_161:
	dmb	ish
.LBB2_162:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB2_162
@ %bb.163:
	dmb	ish
	cmp	r1, #1
	bne	.LBB2_167
.LBB2_164:
	mov	r7, r5
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r5
	blx	r1
	ldrb	r0, [r10]
	cmp	r0, #0
	beq	.LBB2_286
@ %bb.165:
	ldr	r0, [r7]
	sub	r1, r0, #1
	str	r1, [r7]
	cmp	r0, #1
	bne	.LBB2_167
.LBB2_166:
	ldr	r0, [r5]
	ldr	r1, [r0, #12]
	mov	r0, r5
	blx	r1
.LBB2_167:
	ldr	r0, .LCPI2_90
	mov	r1, r4
.LPC2_32:
	add	r0, pc, r0
	bl	printf
	add	r0, sp, #148
	str	r6, [sp, #152]
	str	r6, [sp, #148]
	str	r0, [sp, #144]
	str	r6, [sp, #140]
.Ltmp117:
	mov	r0, #12
	bl	_Znwj
.Ltmp118:
@ %bb.168:
	ldr	r1, .LCPI2_91
	add	r4, sp, #144
	add	r5, sp, #152
	str	r4, [r0, #8]
.LPC2_33:
	add	r1, pc, r1
	str	r0, [sp, #48]
	add	r1, r1, #8
	stm	r0, {r1, r5}
.Ltmp120:
	ldr	r2, .LCPI2_92
	add	r0, sp, #140
	add	r1, sp, #48
.LPC2_34:
	add	r2, pc, r2
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp121:
@ %bb.169:
	ldr	r0, [sp, #48]
	cmp	r0, #0
	beq	.LBB2_171
@ %bb.170:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
.LBB2_171:
	mov	r0, #0
	str	r0, [sp, #136]
.Ltmp123:
	mov	r0, #12
	bl	_Znwj
.Ltmp124:
@ %bb.172:
	ldr	r1, .LCPI2_93
	str	r4, [r0, #8]
.LPC2_35:
	add	r1, pc, r1
	str	r0, [sp, #48]
	add	r1, r1, #8
	stm	r0, {r1, r5}
.Ltmp126:
	ldr	r2, .LCPI2_94
	add	r0, sp, #136
	add	r1, sp, #48
.LPC2_36:
	add	r2, pc, r2
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp127:
@ %bb.173:
	ldr	r0, [sp, #48]
	cmp	r0, #0
	beq	.LBB2_175
@ %bb.174:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
.LBB2_175:
.Ltmp129:
	add	r0, sp, #140
	str	r11, [sp, #16]                  @ 4-byte Spill
	bl	_ZNSt6thread4joinEv
.Ltmp130:
@ %bb.176:
.Ltmp131:
	add	r0, sp, #136
	bl	_ZNSt6thread4joinEv
.Ltmp132:
@ %bb.177:
	ldr	r1, [sp, #148]
	ldr	r0, .LCPI2_95
.LPC2_37:
	add	r0, pc, r0
	bl	printf
	add	r1, sp, #124
	mov	r11, #0
	mov	r0, #3
	str	r11, [sp, #128]
	str	r0, [sp, #132]
	str	r11, [sp, #124]
	strb	r11, [sp, #120]
	str	r1, [sp, #116]
	str	r11, [sp, #112]
	str	r0, [sp, #104]
.Ltmp134:
	mov	r0, #128
	mov	r1, #64
	bl	_ZnajSt11align_val_t
.Ltmp135:
@ %bb.178:
	mov	r1, #0
	mov	r2, #128
	mov	r4, r0
	bl	memset
	mov	r10, #1
	mov	r6, #0
	str	r4, [sp, #108]
	str	r11, [sp, #100]
	str	r11, [sp, #96]
	str	r11, [sp, #92]
	str	r11, [sp, #88]
	b	.LBB2_181
.LBB2_179:                              @   in Loop: Header=BB2_181 Depth=1
	add	r6, r5, #8
	add	r0, r8, r4, lsl #3
	str	r6, [sp, #92]
	str	r8, [sp, #88]
	str	r0, [sp, #96]
.LBB2_180:                              @   in Loop: Header=BB2_181 Depth=1
	add	r10, r10, #1
	cmp	r10, #4
	beq	.LBB2_209
.LBB2_181:                              @ =>This Loop Header: Depth=1
                                        @     Child Loop BB2_192 Depth 2
	add	r0, sp, #124
	str	r0, [sp, #64]
	add	r0, sp, #100
	str	r0, [sp, #60]
	add	r0, sp, #128
	str	r0, [sp, #56]
	add	r0, sp, #132
	str	r0, [sp, #52]
	ldr	r0, [sp, #96]
	str	r9, [sp, #68]
	cmp	r6, r0
	str	r10, [sp, #48]
	beq	.LBB2_184
@ %bb.182:                              @   in Loop: Header=BB2_181 Depth=1
.Ltmp137:
	add	r1, sp, #48
	mov	r0, r6
	bl	_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_
.Ltmp138:
@ %bb.183:                              @   in Loop: Header=BB2_181 Depth=1
	ldr	r0, [sp, #92]
	add	r6, r0, #8
	str	r6, [sp, #92]
	b	.LBB2_180
.LBB2_184:                              @   in Loop: Header=BB2_181 Depth=1
	ldr	r7, [sp, #88]
	sub	r0, r6, r7
	cmn	r0, #-2147483640
	beq	.LBB2_339
@ %bb.185:                              @   in Loop: Header=BB2_181 Depth=1
	asr	r5, r0, #3
	cmp	r5, #1
	mov	r1, #1
	mvn	r4, #-268435456
	asrhi	r1, r0, #3
	add	r0, r1, r0, asr #3
	cmn	r0, #-268435455
	movlo	r4, r0
	cmp	r0, r1
	mvn	r0, #-268435456
	movlo	r4, r0
	cmp	r4, #0
	beq	.LBB2_188
@ %bb.186:                              @   in Loop: Header=BB2_181 Depth=1
.Ltmp139:
	lsl	r0, r4, #3
	bl	_Znwj
.Ltmp140:
@ %bb.187:                              @   in Loop: Header=BB2_181 Depth=1
	mov	r8, r0
	b	.LBB2_189
.LBB2_188:                              @   in Loop: Header=BB2_181 Depth=1
	mov	r8, #0
.LBB2_189:                              @   in Loop: Header=BB2_181 Depth=1
	add	r9, r8, r5, lsl #3
.Ltmp142:
	add	r1, sp, #48
	mov	r0, r9
	bl	_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_
.Ltmp143:
@ %bb.190:                              @   in Loop: Header=BB2_181 Depth=1
	add	r9, sp, #104
	cmp	r7, r6
	mov	r5, r8
	beq	.LBB2_193
@ %bb.191:                              @   in Loop: Header=BB2_181 Depth=1
	mov	r5, r8
	mov	r0, r7
.LBB2_192:                              @   Parent Loop BB2_181 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrd	r2, r3, [r0]
	str	r2, [r5]
	str	r11, [r0]
	str	r11, [r0, #4]
	str	r3, [r5, #4]
	bl	_ZNSt7jthreadD2Ev
	add	r0, r0, #8
	add	r5, r5, #8
	cmp	r0, r6
	bne	.LBB2_192
.LBB2_193:                              @   in Loop: Header=BB2_181 Depth=1
	cmp	r7, #0
	beq	.LBB2_179
@ %bb.194:                              @   in Loop: Header=BB2_181 Depth=1
	mov	r0, r7
	bl	_ZdlPv
	b	.LBB2_179
	.p2align	2
@ %bb.195:
.LCPI2_60:
.Ltmp463:
	.long	stdout(GOT_PREL)-((.LPC2_0+8)-.Ltmp463)
	.p2align	2
@ %bb.196:
.LCPI2_61:
	.long	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE-(.LPC2_1+8)
	.p2align	2
@ %bb.197:
.LCPI2_62:
	.long	_ZNSt6thread24_M_thread_deps_never_runEv-(.LPC2_2+8)
	.p2align	2
@ %bb.198:
.LCPI2_63:
	.long	_ZNSt6thread24_M_thread_deps_never_runEv-(.LPC2_4+8)
	.p2align	2
@ %bb.199:
.LCPI2_64:
	.long	own(TPOFF)
	.p2align	2
@ %bb.200:
.LCPI2_65:
	.long	__tls_guard(TPOFF)
	.p2align	2
@ %bb.201:
.LCPI2_66:
	.long	_Z4textB5cxx11(TPOFF)
	.p2align	2
@ %bb.202:
.LCPI2_67:
	.long	.L.str.2-(.LPC2_8+8)
	.p2align	2
@ %bb.203:
.LCPI2_68:
	.long	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE-(.LPC2_9+8)
	.p2align	2
@ %bb.204:
.LCPI2_69:
	.long	_ZNSt6thread24_M_thread_deps_never_runEv-(.LPC2_10+8)
	.p2align	2
@ %bb.205:
.LCPI2_70:
	.long	.L.str.3-(.LPC2_11+8)
	.p2align	2
@ %bb.206:
.LCPI2_71:
	.long	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE-(.LPC2_12+8)
	.p2align	2
@ %bb.207:
.LCPI2_72:
	.long	_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE-(.LPC2_13+8)
	.p2align	2
@ %bb.208:
.LCPI2_73:
	.long	_ZTVNSt13__future_base7_ResultIiEE-(.LPC2_14+8)
	.p2align	2
.LBB2_209:
	add	r0, sp, #132
	str	r0, [sp, #52]
	ldr	r6, .LCPI2_42
	and	r0, r0, #60
.LPC2_38:
	add	r6, pc, r6
	add	r0, r6, r0, lsl #5
	str	r0, [sp, #48]
	dmb	ish
.LBB2_210:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	add	r1, r1, #1
	strex	r2, r1, [r0]
	cmp	r2, #0
	bne	.LBB2_210
@ %bb.211:
	add	r0, sp, #48
	add	r1, sp, #132
	dmb	ish
	bl	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
	ldr	r0, [sp, #48]
	dmb	ish
	ldr	r8, [sp, #16]                   @ 4-byte Reload
	add	r3, sp, #128
	ldr	r7, .LCPI2_43
.LPC2_39:
	ldr	r7, [pc, r7]
.LBB2_212:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r1, r1, #1
	strex	r2, r1, [r0]
	cmp	r2, #0
	bne	.LBB2_212
@ %bb.213:
	dmb	ish
.LBB2_214:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r3]
	add	r1, r0, #3
	strex	r2, r1, [r3]
	cmp	r2, #0
	bne	.LBB2_214
@ %bb.215:
	cmp	r0, #0
	bgt	.LBB2_217
@ %bb.216:
	add	r1, sp, #128
	mov	r0, #240
	mov	r2, #1
	mvn	r3, #-2147483648
	bl	syscall
.LBB2_217:
	ldr	r4, [sp, #88]
	ldr	r5, [sp, #92]
	cmp	r4, r5
	beq	.LBB2_220
@ %bb.218:
	mov	r0, r4
.LBB2_219:                              @ =>This Inner Loop Header: Depth=1
	bl	_ZNSt7jthreadD2Ev
	add	r0, r0, #8
	cmp	r0, r5
	bne	.LBB2_219
.LBB2_220:
	cmp	r4, #0
	beq	.LBB2_222
@ %bb.221:
	mov	r0, r4
	bl	_ZdlPv
.LBB2_222:
	ldr	r1, [sp, #100]
	dmb	ish
	ldr	r2, [sp, #124]
	ldr	r0, .LCPI2_44
.LPC2_40:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	str	r0, [sp, #84]
	str	r0, [sp, #80]
.Ltmp151:
	mov	r0, #8
	bl	_Znwj
.Ltmp152:
@ %bb.223:
	ldr	r1, .LCPI2_45
	add	r5, sp, #84
	str	r0, [sp, #48]
.LPC2_41:
	add	r1, pc, r1
	add	r4, r1, #8
	strd	r4, r5, [r0]
.Ltmp154:
	ldr	r2, .LCPI2_46
	add	r0, sp, #80
	add	r1, sp, #48
.LPC2_42:
	add	r2, pc, r2
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp155:
@ %bb.224:
	ldr	r0, [sp, #48]
	cmp	r0, #0
	beq	.LBB2_226
@ %bb.225:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
.LBB2_226:
	movw	r0, #50880
	add	r4, sp, #48
	movt	r0, #45
	str	r0, [sp, #52]
	mov	r0, #0
	str	r0, [sp, #48]
.LBB2_227:                              @ =>This Inner Loop Header: Depth=1
.Ltmp157:
	mov	r0, r4
	mov	r1, r4
	bl	nanosleep
.Ltmp158:
@ %bb.228:                              @   in Loop: Header=BB2_227 Depth=1
	cmn	r0, #1
	bne	.LBB2_230
@ %bb.229:                              @   in Loop: Header=BB2_227 Depth=1
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	beq	.LBB2_227
.LBB2_230:
	mov	r0, #9
	dmb	ish
	str	r0, [sp, #84]
	ubfx	r1, r5, #2, #4
	dmb	ish
	add	r0, r6, r1, lsl #7
	add	r0, r0, #64
	cmp	r0, r5
	bne	.LBB2_234
@ %bb.231:
	dmb	ish
.LBB2_232:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r5]
	add	r2, r2, #1
	strex	r3, r2, [r5]
	cmp	r3, #0
	bne	.LBB2_232
@ %bb.233:
	dmb	ish
.LBB2_234:
	ldr	r1, [r6, r1, lsl #7]
	dmb	ish
	cmp	r1, #0
	beq	.LBB2_236
@ %bb.235:
	cmp	r0, r5
	mov	r3, #1
	mvneq	r3, #-2147483648
	mov	r0, #240
	mov	r1, r5
	mov	r2, #1
	bl	syscall
.LBB2_236:
.Ltmp160:
	add	r0, sp, #80
	bl	_ZNSt6thread4joinEv
.Ltmp161:
@ %bb.237:
	mov	r0, #0
	str	r0, [sp, #76]
	str	r0, [sp, #72]
	str	r0, [sp, #68]
	str	r0, [sp, #64]
	str	r0, [sp, #60]
	str	r0, [sp, #56]
	str	r0, [sp, #52]
	str	r0, [sp, #48]
	str	r0, [sp, #44]
	str	r0, [sp, #40]
.Ltmp163:
	mov	r0, #16
	bl	_Znwj
.Ltmp164:
@ %bb.238:
	ldr	r2, .LCPI2_47
	add	r1, sp, #44
	str	r1, [r0, #8]
	add	r1, sp, #420
.LPC2_43:
	add	r2, pc, r2
	str	r1, [r0, #12]
	add	r2, r2, #8
	str	r0, [sp, #88]
	stm	r0, {r2, r4}
.Ltmp166:
	ldr	r2, .LCPI2_48
	add	r0, sp, #40
	add	r1, sp, #88
.LPC2_44:
	add	r2, pc, r2
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp167:
@ %bb.239:
	ldr	r0, [sp, #88]
	cmp	r0, #0
	beq	.LBB2_241
@ %bb.240:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
.LBB2_241:
	add	r4, sp, #48
	mov	r5, #50
.LBB2_242:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	bl	pthread_rwlock_wrlock
	cmp	r0, #35
	beq	.LBB2_335
@ %bb.243:                              @   in Loop: Header=BB2_242 Depth=1
	mov	r0, r4
	bl	pthread_rwlock_unlock
	subs	r5, r5, #1
	bne	.LBB2_242
@ %bb.244:
.Ltmp169:
	add	r0, sp, #40
	bl	_ZNSt6thread4joinEv
.Ltmp170:
@ %bb.245:
	ldr	r1, [sp, #44]
	ldr	r0, .LCPI2_50
.LPC2_46:
	add	r0, pc, r0
	bl	printf
.Ltmp172:
	mov	r0, #16
	bl	_Znwj
.Ltmp173:
@ %bb.246:
	mov	r5, r0
	mov	r0, #0
	str	r0, [r5, #8]
	mov	r1, #4
	str	r0, [r5, #12]
	add	r0, sp, #32
	add	r4, r0, #4
	mov	r2, #1
	str	r2, [r5]
	str	r1, [r5, #4]
	str	r5, [sp, #32]
.LBB2_247:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r5]
	add	r0, r0, #1
	strex	r1, r0, [r5]
	cmp	r1, #0
	bne	.LBB2_247
@ %bb.248:
	mov	r0, #0
	str	r0, [sp, #36]
.Ltmp175:
	mov	r0, #8
	bl	_Znwj
.Ltmp176:
@ %bb.249:
	ldr	r1, .LCPI2_51
	str	r0, [sp, #88]
.LPC2_47:
	add	r1, pc, r1
	add	r2, r1, #8
	stm	r0, {r2, r5}
.Ltmp178:
	ldr	r2, .LCPI2_52
	add	r1, sp, #88
	mov	r0, r4
.LPC2_48:
	add	r2, pc, r2
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp179:
@ %bb.250:
	ldr	r0, [sp, #88]
	cmp	r0, #0
	beq	.LBB2_252
@ %bb.251:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
.LBB2_252:
	movw	r0, #33920
	add	r5, sp, #88
	movt	r0, #30
	str	r0, [sp, #92]
	mov	r0, #0
	str	r0, [sp, #88]
.LBB2_253:                              @ =>This Inner Loop Header: Depth=1
.Ltmp181:
	mov	r0, r5
	mov	r1, r5
	bl	nanosleep
.Ltmp182:
@ %bb.254:                              @   in Loop: Header=BB2_253 Depth=1
	cmn	r0, #1
	bne	.LBB2_256
@ %bb.255:                              @   in Loop: Header=BB2_253 Depth=1
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	beq	.LBB2_253
.LBB2_256:
	ldr	r0, [sp, #32]
	cmp	r0, #0
	beq	.LBB2_258
@ %bb.257:
	bl	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
.LBB2_258:
.Ltmp184:
	mov	r0, r4
	bl	_ZNSt6thread4joinEv
.Ltmp185:
@ %bb.259:
	mov	r0, #0
	str	r0, [sp, #28]
	str	r0, [sp, #24]
.Ltmp187:
	mov	r0, #8
	bl	_Znwj
.Ltmp188:
@ %bb.260:
	ldr	r2, .LCPI2_53
	add	r1, sp, #28
	str	r0, [sp, #88]
.LPC2_49:
	add	r2, pc, r2
	add	r2, r2, #8
	str	r2, [r0]
	str	r1, [r0, #4]
.Ltmp190:
	ldr	r2, .LCPI2_54
	add	r0, sp, #24
	add	r1, sp, #88
.LPC2_50:
	add	r2, pc, r2
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp191:
@ %bb.261:
	ldr	r0, [sp, #88]
	cmp	r0, #0
	beq	.LBB2_263
@ %bb.262:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
.LBB2_263:
	movw	r0, #16960
	add	r4, sp, #88
	movt	r0, #15
	str	r0, [sp, #92]
	mov	r0, #0
	str	r0, [sp, #88]
.LBB2_264:                              @ =>This Inner Loop Header: Depth=1
.Ltmp193:
	mov	r0, r4
	mov	r1, r4
	bl	nanosleep
.Ltmp194:
@ %bb.265:                              @   in Loop: Header=BB2_264 Depth=1
	cmn	r0, #1
	bne	.LBB2_267
@ %bb.266:                              @   in Loop: Header=BB2_264 Depth=1
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	beq	.LBB2_264
.LBB2_267:
	mov	r0, #1
	dmb	ish
	str	r0, [sp, #28]
.Ltmp196:
	add	r0, sp, #24
	bl	_ZNSt6thread4joinEv
.Ltmp197:
@ %bb.268:
	mov	r0, #0
	str	r0, [sp, #20]
.Ltmp199:
	mov	r0, #8
	bl	_Znwj
.Ltmp200:
@ %bb.269:
	ldr	r1, .LCPI2_55
	str	r0, [sp, #88]
.LPC2_51:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
.Ltmp202:
	ldr	r2, .LCPI2_56
	add	r0, sp, #20
	add	r1, sp, #88
.LPC2_52:
	add	r2, pc, r2
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp203:
@ %bb.270:
	ldr	r0, [sp, #88]
	cmp	r0, #0
	beq	.LBB2_272
@ %bb.271:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
.LBB2_272:
.Ltmp205:
	add	r0, sp, #20
	bl	_ZNSt6thread6detachEv
.Ltmp206:
@ %bb.273:
.Ltmp208:
	add	r0, sp, #20
	bl	_ZNSt6thread4joinEv
.Ltmp209:
.LBB2_274:
	bl	pthread_self
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI2_59
	movwne	r1, #1
.LPC2_55:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #20]
	cmp	r0, #0
	ldreq	r0, [sp, #24]
	cmpeq	r0, #0
	bne	.LBB2_279
@ %bb.275:
	add	r0, sp, #32
	bl	_ZNSt7jthreadD2Ev
	ldr	r0, [sp, #40]
	cmp	r0, #0
	ldreq	r0, [sp, #80]
	cmpeq	r0, #0
	bne	.LBB2_279
@ %bb.276:
	ldr	r0, [sp, #108]
	cmp	r0, #0
	beq	.LBB2_278
@ %bb.277:
	mov	r1, #64
	bl	_ZdaPvSt11align_val_t
.LBB2_278:
	ldr	r0, [sp, #136]
	cmp	r0, #0
	ldreq	r0, [sp, #140]
	cmpeq	r0, #0
	beq	.LBB2_283
.LBB2_279:
	bl	_ZSt9terminatev
	.p2align	2
@ %bb.280:
.LCPI2_74:
	.long	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv-(.LPC2_15+8)
	.p2align	2
@ %bb.281:
.LCPI2_75:
	.long	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE-(.LPC2_16+8)
	.p2align	2
@ %bb.282:
.LCPI2_76:
	.long	_ZNSt6thread24_M_thread_deps_never_runEv-(.LPC2_17+8)
	.p2align	2
.LBB2_283:
	ldr	r4, [sp, #160]
	cmp	r4, #0
	beq	.LBB2_300
@ %bb.284:
	ldrb	r1, [r7]
	add	r0, r4, #4
	cmp	r1, #0
	beq	.LBB2_290
@ %bb.285:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB2_293
	b	.LBB2_300
.LBB2_286:
	dmb	ish
.LBB2_287:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r7]
	sub	r1, r0, #1
	strex	r2, r1, [r7]
	cmp	r2, #0
	bne	.LBB2_287
@ %bb.288:
	dmb	ish
	cmp	r0, #1
	beq	.LBB2_166
	b	.LBB2_167
	.p2align	2
@ %bb.289:
.LCPI2_77:
.Ltmp464:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC2_18+8)-.Ltmp464)
	.p2align	2
.LBB2_290:
	dmb	ish
.LBB2_291:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB2_291
@ %bb.292:
	dmb	ish
	cmp	r1, #1
	bne	.LBB2_300
.LBB2_293:
	mov	r5, r4
	ldr	r0, [r5], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r7]
	cmp	r0, #0
	beq	.LBB2_295
@ %bb.294:
	ldr	r0, [r5]
	sub	r1, r0, #1
	str	r1, [r5]
	b	.LBB2_298
.LBB2_295:
	dmb	ish
.LBB2_296:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r5]
	sub	r1, r0, #1
	strex	r2, r1, [r5]
	cmp	r2, #0
	bne	.LBB2_296
@ %bb.297:
	dmb	ish
.LBB2_298:
	cmp	r0, #1
	bne	.LBB2_300
@ %bb.299:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
.LBB2_300:
	add	r0, sp, #164
	bl	_ZNSt7promiseIiED2Ev
	ldr	r4, [sp, #180]
	cmp	r4, #0
	beq	.LBB2_315
@ %bb.301:
	ldrb	r1, [r7]
	add	r0, r4, #4
	cmp	r1, #0
	beq	.LBB2_303
@ %bb.302:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB2_306
	b	.LBB2_315
.LBB2_303:
	dmb	ish
.LBB2_304:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB2_304
@ %bb.305:
	dmb	ish
	cmp	r1, #1
	bne	.LBB2_315
.LBB2_306:
	mov	r5, r4
	ldr	r0, [r5], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r7]
	cmp	r0, #0
	beq	.LBB2_310
@ %bb.307:
	ldr	r0, [r5]
	sub	r1, r0, #1
	str	r1, [r5]
	b	.LBB2_313
	.p2align	2
@ %bb.308:
.LCPI2_78:
	.long	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE-(.LPC2_19+8)
	.p2align	2
@ %bb.309:
.LCPI2_79:
	.long	_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE-(.LPC2_20+8)
	.p2align	2
.LBB2_310:
	dmb	ish
.LBB2_311:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r5]
	sub	r1, r0, #1
	strex	r2, r1, [r5]
	cmp	r2, #0
	bne	.LBB2_311
@ %bb.312:
	dmb	ish
.LBB2_313:
	cmp	r0, #1
	bne	.LBB2_315
@ %bb.314:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
.LBB2_315:
	ldr	r4, [sp, #188]
	cmp	r4, #0
	beq	.LBB2_332
@ %bb.316:
	ldrb	r1, [r7]
	add	r0, r4, #4
	cmp	r1, #0
	beq	.LBB2_321
@ %bb.317:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB2_324
	b	.LBB2_332
	.p2align	2
@ %bb.318:
.LCPI2_80:
	.long	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv-(.LPC2_21+8)
	.p2align	2
@ %bb.319:
.LCPI2_81:
	.long	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE-(.LPC2_22+8)
	.p2align	2
@ %bb.320:
.LCPI2_82:
	.long	_ZNSt6thread24_M_thread_deps_never_runEv-(.LPC2_23+8)
	.p2align	2
.LBB2_321:
	dmb	ish
.LBB2_322:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB2_322
@ %bb.323:
	dmb	ish
	cmp	r1, #1
	bne	.LBB2_332
.LBB2_324:
	mov	r5, r4
	ldr	r0, [r5], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r7]
	cmp	r0, #0
	beq	.LBB2_327
@ %bb.325:
	ldr	r0, [r5]
	sub	r1, r0, #1
	str	r1, [r5]
	b	.LBB2_330
	.p2align	2
@ %bb.326:
.LCPI2_83:
.Ltmp465:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC2_24+8)-.Ltmp465)
	.p2align	2
.LBB2_327:
	dmb	ish
.LBB2_328:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r5]
	sub	r1, r0, #1
	strex	r2, r1, [r5]
	cmp	r2, #0
	bne	.LBB2_328
@ %bb.329:
	dmb	ish
.LBB2_330:
	cmp	r0, #1
	bne	.LBB2_332
@ %bb.331:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
.LBB2_332:
	ldr	r0, [sp, #216]
	cmp	r0, #0
	bne	.LBB2_279
@ %bb.333:
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	bl	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	bl	_ZNSt18condition_variableD1Ev
	mov	r0, r8
	bl	_ZNSt18condition_variableD1Ev
	mov	r0, #0
	add	sp, sp, #428
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB2_334:
	mov	r6, #1
	bl	__aeabi_read_tp
	strb	r6, [r0, r5]
	mov	r4, r0
	movw	r6, #29811
	ldr	r0, .LCPI2_2
	movt	r6, #29281
	add	r5, r4, r0
	mov	r7, r5
	str	r6, [r7, #8]!
	mov	r6, r1
	str	r7, [r4, r0]
	mov	r0, #116
	mov	r1, r5
	strh	r0, [r5, #12]
	mov	r0, #5
	str	r0, [r5, #4]
	mov	r7, r2
	ldr	r0, .LCPI2_9
	mov	r5, r3
	ldr	r8, .LCPI2_10
.LPC2_5:
	add	r0, pc, r0
.LPC2_6:
	add	r8, pc, r8
	mov	r2, r8
	bl	__cxa_thread_atexit
	ldr	r0, .LCPI2_3
	mov	r2, r8
	add	r1, r4, r0
	ldr	r0, .LCPI2_11
.LPC2_7:
	add	r0, pc, r0
	bl	__cxa_thread_atexit
	mov	r2, r7
	mov	r3, r5
	mov	r1, r6
	b	.LBB2_34
.LBB2_335:
.Ltmp214:
	mov	r0, #35
	bl	_ZSt20__throw_system_errori
.Ltmp215:
@ %bb.336:
.LBB2_337:
.Ltmp232:
	ldr	r0, .LCPI2_7
.LPC2_3:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp233:
@ %bb.338:
.LBB2_339:
.Ltmp217:
	ldr	r0, .LCPI2_49
.LPC2_45:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp218:
@ %bb.340:
.LBB2_341:
.Ltmp38:
	bl	_ZSt20__throw_system_errori
.Ltmp39:
@ %bb.342:
.LBB2_343:
	mov	r0, #1
	b	.LBB2_351
.LBB2_344:
	mov	r0, #1
	b	.LBB2_354
.LBB2_345:
	mov	r0, #1
.LBB2_346:
.Ltmp223:
	bl	_ZSt20__throw_future_errori
.Ltmp224:
@ %bb.347:
.LBB2_348:
.Ltmp220:
	mov	r0, #3
	bl	_ZSt20__throw_future_errori
.Ltmp221:
@ %bb.349:
.LBB2_350:
	mov	r0, #3
.LBB2_351:
.Ltmp229:
	bl	_ZSt20__throw_future_errori
.Ltmp230:
@ %bb.352:
.LBB2_353:
	mov	r0, #3
.LBB2_354:
.Ltmp226:
	bl	_ZSt20__throw_future_errori
.Ltmp227:
@ %bb.355:
.LBB2_356:
.Ltmp210:
	cmp	r1, #2
	bne	.LBB2_360
@ %bb.357:
	bl	__cxa_begin_catch
	ldr	r1, [r0, #8]
	ldr	r0, .LCPI2_57
.LPC2_53:
	add	r0, pc, r0
	bl	printf
.Ltmp211:
	bl	__cxa_end_catch
.Ltmp212:
	ldr	r8, [sp, #16]                   @ 4-byte Reload
	ldr	r7, .LCPI2_58
.LPC2_54:
	ldr	r7, [pc, r7]
	b	.LBB2_274
.LBB2_358:
.Ltmp213:
	b	.LBB2_360
.LBB2_359:
.Ltmp207:
.LBB2_360:
	ldr	r0, [sp, #20]
	cmp	r0, #0
	bne	.LBB2_279
	b	.LBB2_472
.LBB2_361:
.Ltmp204:
	ldr	r0, [sp, #88]
	cmp	r0, #0
	beq	.LBB2_472
@ %bb.362:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
	b	.LBB2_472
.LBB2_363:
.Ltmp201:
	b	.LBB2_472
.LBB2_364:
.Ltmp198:
	b	.LBB2_472
.LBB2_365:
.Ltmp192:
	ldr	r0, [sp, #88]
	cmp	r0, #0
	beq	.LBB2_474
@ %bb.366:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
	b	.LBB2_474
.LBB2_367:
.Ltmp189:
	b	.LBB2_474
.LBB2_368:
.Ltmp186:
	b	.LBB2_474
.LBB2_369:
.Ltmp180:
	ldr	r0, [sp, #88]
	cmp	r0, #0
	beq	.LBB2_376
@ %bb.370:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
	b	.LBB2_376
	.p2align	2
@ %bb.371:
.LCPI2_84:
	.long	.L.str.4-(.LPC2_25+8)
	.p2align	2
.LBB2_372:
.Ltmp177:
	dmb	ish
.LBB2_373:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r5]
	sub	r1, r0, #1
	strex	r2, r1, [r5]
	cmp	r2, #0
	bne	.LBB2_373
@ %bb.374:
	cmp	r0, #1
	dmb	ish
	bne	.LBB2_376
@ %bb.375:
	mov	r0, r5
	bl	_ZdlPv
.LBB2_376:
	ldr	r0, [sp, #32]
	cmp	r0, #0
	beq	.LBB2_490
@ %bb.377:
	add	r0, r0, #4
	dmb	ish
.LBB2_378:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r1, r1, #4
	strex	r2, r1, [r0]
	cmp	r2, #0
	bne	.LBB2_378
@ %bb.379:
	ldr	r0, [sp, #32]
	cmp	r0, #0
	beq	.LBB2_490
@ %bb.380:
	dmb	ish
.LBB2_381:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB2_381
@ %bb.382:
	cmp	r1, #1
	dmb	ish
	bne	.LBB2_490
@ %bb.383:
	bl	_ZdlPv
	b	.LBB2_490
.LBB2_384:
.Ltmp174:
	b	.LBB2_490
.LBB2_385:
.Ltmp171:
	b	.LBB2_490
.LBB2_386:
.Ltmp168:
	ldr	r0, [sp, #88]
	cmp	r0, #0
	beq	.LBB2_491
@ %bb.387:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
	b	.LBB2_491
.LBB2_388:
.Ltmp165:
	b	.LBB2_491
.LBB2_389:
.Ltmp162:
	b	.LBB2_491
.LBB2_390:
.Ltmp156:
	ldr	r0, [sp, #48]
	cmp	r0, #0
	beq	.LBB2_492
@ %bb.391:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
	b	.LBB2_492
.LBB2_392:
.Ltmp153:
	b	.LBB2_492
.LBB2_393:
.Ltmp136:
	b	.LBB2_494
.LBB2_394:
.Ltmp128:
	ldr	r0, [sp, #48]
	cmp	r0, #0
	beq	.LBB2_495
@ %bb.395:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
	b	.LBB2_495
.LBB2_396:
.Ltmp125:
	b	.LBB2_495
.LBB2_397:
.Ltmp122:
	b	.LBB2_402
.LBB2_398:
.Ltmp119:
	b	.LBB2_497
.LBB2_399:
.Ltmp116:
	add	r0, sp, #48
	bl	_ZNSt14__basic_futureIiE6_ResetD2Ev
	b	.LBB2_497
.LBB2_400:
.Ltmp113:
	ldr	r0, [sp, #104]
	b	.LBB2_496
.LBB2_401:
.Ltmp110:
.LBB2_402:
	ldr	r0, [sp, #48]
	cmp	r0, #0
	beq	.LBB2_497
@ %bb.403:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
	b	.LBB2_497
.LBB2_404:
.Ltmp107:
	b	.LBB2_497
.LBB2_405:
.Ltmp102:
	bl	__clang_call_terminate
.LBB2_406:
.Ltmp99:
	add	r0, sp, #164
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	b	.LBB2_499
.LBB2_407:
.Ltmp96:
	b	.LBB2_499
.LBB2_408:
.Ltmp90:
	mov	r4, r0
	add	r0, sp, #48
	mov	r5, r1
	bl	_ZNSt14__basic_futureIiE6_ResetD2Ev
	cmp	r5, #3
	bne	.LBB2_499
@ %bb.409:
	mov	r0, r4
	bl	__cxa_begin_catch
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	blx	r1
	bl	puts
.Ltmp91:
	bl	__cxa_end_catch
.Ltmp92:
	ldr	r10, .LCPI2_30
.LPC2_26:
	ldr	r10, [pc, r10]
	b	.LBB2_135
.LBB2_410:
.Ltmp93:
	b	.LBB2_499
.LBB2_411:
.Ltmp87:
	add	r0, sp, #48
	bl	_ZNSt14__basic_futureIiE6_ResetD2Ev
	b	.LBB2_499
	.p2align	2
@ %bb.412:
.LCPI2_85:
	.long	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE-(.LPC2_27+8)
	.p2align	2
@ %bb.413:
.LCPI2_86:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC2_28+8)
	.p2align	2
.LBB2_414:
.Ltmp78:
	mov	r8, r0
	ldr	r0, [sp, #164]
	mov	r7, r1
	cmp	r0, #0
	beq	.LBB2_417
@ %bb.415:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
	b	.LBB2_417
.LBB2_416:
.Ltmp75:
	mov	r7, r1
	mov	r8, r0
.LBB2_417:
	mov	r0, r10
	bl	_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev
	b	.LBB2_420
.LBB2_418:
.Ltmp72:
	bl	__clang_call_terminate
.LBB2_419:
.Ltmp69:
	mov	r7, r1
	mov	r8, r0
.LBB2_420:
	mov	r0, r6
	bl	_ZNSt13__future_base21_Async_state_commonV2D2Ev
	mov	r0, r5
	bl	_ZdlPv
	b	.LBB2_422
.LBB2_421:
.Ltmp66:
	mov	r7, r1
	mov	r8, r0
.LBB2_422:
	cmp	r7, #2
	bne	.LBB2_449
@ %bb.423:
	mov	r0, r8
	bl	__cxa_begin_catch
	mov	r4, r0
	bl	_ZNSt3_V216generic_categoryEv
	str	r0, [sp, #108]
	mov	r0, #11
	str	r0, [sp, #104]
	add	r0, r4, #8
	add	r1, sp, #104
	bl	_ZSteqRKSt10error_codeRKSt15error_condition
.Ltmp79:
	bl	__cxa_rethrow
.Ltmp80:
@ %bb.424:
.LBB2_425:
.Ltmp57:
	mov	r4, r0
	ldr	r0, [sp, #164]
	mov	r6, r1
	cmp	r0, #0
	beq	.LBB2_428
@ %bb.426:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
	b	.LBB2_428
.LBB2_427:
.Ltmp54:
	mov	r6, r1
	mov	r4, r0
.LBB2_428:
	add	r0, r7, #40
	bl	_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev
	b	.LBB2_432
.LBB2_429:
.Ltmp51:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.430:
.LCPI2_87:
	.long	.L.str.4-(.LPC2_29+8)
	.p2align	2
.LBB2_431:
.Ltmp48:
	mov	r6, r1
	mov	r4, r0
.LBB2_432:
	mov	r0, r5
	bl	_ZNSt13__future_base21_Async_state_commonV2D2Ev
	mov	r0, r7
	bl	_ZdlPv
	b	.LBB2_436
	.p2align	2
@ %bb.433:
.LCPI2_88:
	.long	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE-(.LPC2_30+8)
	.p2align	2
@ %bb.434:
.LCPI2_89:
	.long	_ZNSt6thread24_M_thread_deps_never_runEv-(.LPC2_31+8)
	.p2align	2
.LBB2_435:
.Ltmp45:
	mov	r6, r1
	mov	r4, r0
.LBB2_436:
	cmp	r6, #2
	bne	.LBB2_452
@ %bb.437:
	mov	r0, r4
	bl	__cxa_begin_catch
	mov	r4, r0
	bl	_ZNSt3_V216generic_categoryEv
	str	r0, [sp, #108]
	mov	r0, #11
	str	r0, [sp, #104]
	add	r0, r4, #8
	add	r1, sp, #104
	bl	_ZSteqRKSt10error_codeRKSt15error_condition
.Ltmp58:
	bl	__cxa_rethrow
.Ltmp59:
@ %bb.438:
.LBB2_439:
.Ltmp31:
	ldr	r0, [sp, #48]
	cmp	r0, #0
	beq	.LBB2_505
@ %bb.440:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
	b	.LBB2_505
.LBB2_441:
.Ltmp28:
	b	.LBB2_505
.LBB2_442:
.Ltmp25:
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	bl	_ZNSt18condition_variableD1Ev
	mov	r0, r11
	bl	_ZNSt18condition_variableD1Ev
	bl	__cxa_end_cleanup
.LBB2_443:
.Ltmp228:
	add	r0, sp, #176
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	b	.LBB2_449
.LBB2_444:
.Ltmp231:
	add	r0, sp, #184
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	b	.LBB2_452
.LBB2_445:
.Ltmp133:
	b	.LBB2_494
.LBB2_446:
.Ltmp222:
	b	.LBB2_497
.LBB2_447:
.Ltmp225:
	add	r0, sp, #156
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	b	.LBB2_498
.LBB2_448:
.Ltmp81:
.Ltmp82:
	bl	__cxa_end_catch
.Ltmp83:
.LBB2_449:
	add	r0, sp, #48
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	b	.LBB2_500
.LBB2_450:
.Ltmp84:
	bl	__clang_call_terminate
.LBB2_451:
.Ltmp60:
.Ltmp61:
	bl	__cxa_end_catch
.Ltmp62:
.LBB2_452:
	add	r0, sp, #48
	bl	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	b	.LBB2_504
.LBB2_453:
.Ltmp63:
	bl	__clang_call_terminate
.LBB2_454:
.Ltmp42:
	b	.LBB2_504
.LBB2_455:
.Ltmp144:
	bl	__cxa_begin_catch
	cmp	r8, #0
	bne	.LBB2_457
@ %bb.456:
	mov	r0, r9
	bl	_ZNSt7jthreadD2Ev
	b	.LBB2_458
.LBB2_457:
	mov	r0, r8
	bl	_ZdlPv
.LBB2_458:
.Ltmp145:
	bl	__cxa_rethrow
.Ltmp146:
@ %bb.459:
.LBB2_460:
.Ltmp147:
.Ltmp148:
	bl	__cxa_end_catch
.Ltmp149:
	b	.LBB2_484
.LBB2_461:
.Ltmp150:
	bl	__clang_call_terminate
.LBB2_462:
.Ltmp219:
	b	.LBB2_484
.LBB2_463:
.Ltmp13:
	mov	r4, r0
	ldr	r0, [sp, #48]
	cmp	r0, #0
	beq	.LBB2_466
@ %bb.464:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
	b	.LBB2_466
.LBB2_465:
.Ltmp10:
	mov	r4, r0
.LBB2_466:
	mov	r0, r4
	bl	__cxa_begin_catch
	mov	r0, r11
	bl	_ZdlPv
.Ltmp14:
	bl	__cxa_rethrow
.Ltmp15:
@ %bb.467:
.LBB2_468:
.Ltmp234:
	b	.LBB2_486
.LBB2_469:
.Ltmp34:
	b	.LBB2_504
	.p2align	2
@ %bb.470:
.LCPI2_90:
	.long	.L.str.4-(.LPC2_32+8)
	.p2align	2
.LBB2_471:
.Ltmp195:
.LBB2_472:
	ldr	r0, [sp, #24]
	cmp	r0, #0
	bne	.LBB2_279
	b	.LBB2_474
.LBB2_473:
.Ltmp183:
.LBB2_474:
	add	r0, sp, #32
	bl	_ZNSt7jthreadD2Ev
	b	.LBB2_490
.LBB2_475:
.Ltmp159:
	b	.LBB2_491
.LBB2_476:
.Ltmp22:
	b	.LBB2_486
	.p2align	2
@ %bb.477:
.LCPI2_91:
	.long	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE-(.LPC2_33+8)
	.p2align	2
.LBB2_478:
.Ltmp4:
	ldr	r0, [sp, #48]
	cmp	r0, #0
	beq	.LBB2_486
@ %bb.479:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
	b	.LBB2_486
	.p2align	2
@ %bb.480:
.LCPI2_92:
	.long	_ZNSt6thread24_M_thread_deps_never_runEv-(.LPC2_34+8)
	.p2align	2
.LBB2_481:
.Ltmp16:
.Ltmp17:
	bl	__cxa_end_catch
.Ltmp18:
	b	.LBB2_486
.LBB2_482:
.Ltmp19:
	bl	__clang_call_terminate
.LBB2_483:
.Ltmp141:
.LBB2_484:
	add	r0, sp, #88
	bl	_ZNSt6vectorISt7jthreadSaIS0_EED2Ev
	b	.LBB2_492
.LBB2_485:
.Ltmp7:
.LBB2_486:
	add	r0, sp, #224
	bl	_ZNSt6vectorISt6threadSaIS0_EED2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.487:
.LCPI2_93:
	.long	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE-(.LPC2_35+8)
	.p2align	2
@ %bb.488:
.LCPI2_94:
	.long	_ZNSt6thread24_M_thread_deps_never_runEv-(.LPC2_36+8)
	.p2align	2
.LBB2_489:
.Ltmp216:
.LBB2_490:
	ldr	r0, [sp, #40]
	cmp	r0, #0
	bne	.LBB2_279
.LBB2_491:
	ldr	r0, [sp, #80]
	cmp	r0, #0
	bne	.LBB2_279
.LBB2_492:
	ldr	r0, [sp, #108]
	cmp	r0, #0
	beq	.LBB2_494
@ %bb.493:
	mov	r1, #64
	bl	_ZdaPvSt11align_val_t
.LBB2_494:
	ldr	r0, [sp, #136]
	cmp	r0, #0
	bne	.LBB2_279
.LBB2_495:
	ldr	r0, [sp, #140]
.LBB2_496:
	cmp	r0, #0
	bne	.LBB2_279
.LBB2_497:
	add	r0, sp, #156
	bl	_ZNSt14__basic_futureIiED2Ev
.LBB2_498:
	add	r0, sp, #164
	bl	_ZNSt7promiseIiED2Ev
.LBB2_499:
	add	r0, sp, #176
	bl	_ZNSt14__basic_futureIiED2Ev
.LBB2_500:
	add	r0, sp, #184
	bl	_ZNSt14__basic_futureIiED2Ev
	b	.LBB2_504
	.p2align	2
@ %bb.501:
.LCPI2_95:
	.long	.L.str.4-(.LPC2_37+8)
	.p2align	2
.LBB2_502:
.Ltmp37:
	ldr	r0, [sp, #192]
	cmp	r0, r4
	beq	.LBB2_504
@ %bb.503:
	bl	_ZdlPv
.LBB2_504:
	ldr	r0, [sp, #216]
	cmp	r0, #0
	bne	.LBB2_279
.LBB2_505:
	add	r0, sp, #224
	bl	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.506:
.LCPI2_2:
	.long	_Z4textB5cxx11(TPOFF)
.LCPI2_3:
	.long	loud(TPOFF)
.LCPI2_7:
	.long	.L.str.15-(.LPC2_3+8)
.LCPI2_9:
	.long	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev-(.LPC2_5+8)
.LCPI2_10:
	.long	__dso_handle-(.LPC2_6+8)
.LCPI2_11:
	.long	_ZN4LoudD2Ev-(.LPC2_7+8)
.LCPI2_30:
.Ltmp466:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC2_26+8)-.Ltmp466)
.LCPI2_42:
	.long	_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w-(.LPC2_38+8)
.LCPI2_43:
.Ltmp467:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC2_39+8)-.Ltmp467)
.LCPI2_44:
	.long	.L.str.6-(.LPC2_40+8)
.LCPI2_45:
	.long	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE-(.LPC2_41+8)
.LCPI2_46:
	.long	_ZNSt6thread24_M_thread_deps_never_runEv-(.LPC2_42+8)
.LCPI2_47:
	.long	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE-(.LPC2_43+8)
.LCPI2_48:
	.long	_ZNSt6thread24_M_thread_deps_never_runEv-(.LPC2_44+8)
.LCPI2_49:
	.long	.L.str.15-(.LPC2_45+8)
.LCPI2_50:
	.long	.L.str.4-(.LPC2_46+8)
.LCPI2_51:
	.long	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE-(.LPC2_47+8)
.LCPI2_52:
	.long	_ZNSt6thread24_M_thread_deps_never_runEv-(.LPC2_48+8)
.LCPI2_53:
	.long	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE-(.LPC2_49+8)
.LCPI2_54:
	.long	_ZNSt6thread24_M_thread_deps_never_runEv-(.LPC2_50+8)
.LCPI2_55:
	.long	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE-(.LPC2_51+8)
.LCPI2_56:
	.long	_ZNSt6thread24_M_thread_deps_never_runEv-(.LPC2_52+8)
.LCPI2_57:
	.long	.L.str.4-(.LPC2_53+8)
.LCPI2_58:
.Ltmp468:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC2_54+8)-.Ltmp468)
.LCPI2_59:
	.long	.L.str.4-(.LPC2_55+8)
.Lfunc_end2:
	.size	main, .Lfunc_end2-main
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table2:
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
	.uleb128 .Ltmp7-.Lfunc_begin0           @     jumps to .Ltmp7
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp2-.Lfunc_begin0           @ >> Call Site 2 <<
	.uleb128 .Ltmp3-.Ltmp2                  @   Call between .Ltmp2 and .Ltmp3
	.uleb128 .Ltmp4-.Lfunc_begin0           @     jumps to .Ltmp4
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp3-.Lfunc_begin0           @ >> Call Site 3 <<
	.uleb128 .Ltmp5-.Ltmp3                  @   Call between .Ltmp3 and .Ltmp5
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp5-.Lfunc_begin0           @ >> Call Site 4 <<
	.uleb128 .Ltmp6-.Ltmp5                  @   Call between .Ltmp5 and .Ltmp6
	.uleb128 .Ltmp7-.Lfunc_begin0           @     jumps to .Ltmp7
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp8-.Lfunc_begin0           @ >> Call Site 5 <<
	.uleb128 .Ltmp9-.Ltmp8                  @   Call between .Ltmp8 and .Ltmp9
	.uleb128 .Ltmp10-.Lfunc_begin0          @     jumps to .Ltmp10
	.byte	7                               @   On action: 4
	.uleb128 .Ltmp11-.Lfunc_begin0          @ >> Call Site 6 <<
	.uleb128 .Ltmp12-.Ltmp11                @   Call between .Ltmp11 and .Ltmp12
	.uleb128 .Ltmp13-.Lfunc_begin0          @     jumps to .Ltmp13
	.byte	7                               @   On action: 4
	.uleb128 .Ltmp12-.Lfunc_begin0          @ >> Call Site 7 <<
	.uleb128 .Ltmp20-.Ltmp12                @   Call between .Ltmp12 and .Ltmp20
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp20-.Lfunc_begin0          @ >> Call Site 8 <<
	.uleb128 .Ltmp21-.Ltmp20                @   Call between .Ltmp20 and .Ltmp21
	.uleb128 .Ltmp22-.Lfunc_begin0          @     jumps to .Ltmp22
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp21-.Lfunc_begin0          @ >> Call Site 9 <<
	.uleb128 .Ltmp23-.Ltmp21                @   Call between .Ltmp21 and .Ltmp23
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp23-.Lfunc_begin0          @ >> Call Site 10 <<
	.uleb128 .Ltmp24-.Ltmp23                @   Call between .Ltmp23 and .Ltmp24
	.uleb128 .Ltmp25-.Lfunc_begin0          @     jumps to .Ltmp25
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp26-.Lfunc_begin0          @ >> Call Site 11 <<
	.uleb128 .Ltmp27-.Ltmp26                @   Call between .Ltmp26 and .Ltmp27
	.uleb128 .Ltmp28-.Lfunc_begin0          @     jumps to .Ltmp28
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp29-.Lfunc_begin0          @ >> Call Site 12 <<
	.uleb128 .Ltmp30-.Ltmp29                @   Call between .Ltmp29 and .Ltmp30
	.uleb128 .Ltmp31-.Lfunc_begin0          @     jumps to .Ltmp31
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp30-.Lfunc_begin0          @ >> Call Site 13 <<
	.uleb128 .Ltmp32-.Ltmp30                @   Call between .Ltmp30 and .Ltmp32
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp32-.Lfunc_begin0          @ >> Call Site 14 <<
	.uleb128 .Ltmp33-.Ltmp32                @   Call between .Ltmp32 and .Ltmp33
	.uleb128 .Ltmp34-.Lfunc_begin0          @     jumps to .Ltmp34
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp33-.Lfunc_begin0          @ >> Call Site 15 <<
	.uleb128 .Ltmp35-.Ltmp33                @   Call between .Ltmp33 and .Ltmp35
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp35-.Lfunc_begin0          @ >> Call Site 16 <<
	.uleb128 .Ltmp36-.Ltmp35                @   Call between .Ltmp35 and .Ltmp36
	.uleb128 .Ltmp37-.Lfunc_begin0          @     jumps to .Ltmp37
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp40-.Lfunc_begin0          @ >> Call Site 17 <<
	.uleb128 .Ltmp41-.Ltmp40                @   Call between .Ltmp40 and .Ltmp41
	.uleb128 .Ltmp42-.Lfunc_begin0          @     jumps to .Ltmp42
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp43-.Lfunc_begin0          @ >> Call Site 18 <<
	.uleb128 .Ltmp44-.Ltmp43                @   Call between .Ltmp43 and .Ltmp44
	.uleb128 .Ltmp45-.Lfunc_begin0          @     jumps to .Ltmp45
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp46-.Lfunc_begin0          @ >> Call Site 19 <<
	.uleb128 .Ltmp47-.Ltmp46                @   Call between .Ltmp46 and .Ltmp47
	.uleb128 .Ltmp48-.Lfunc_begin0          @     jumps to .Ltmp48
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp49-.Lfunc_begin0          @ >> Call Site 20 <<
	.uleb128 .Ltmp50-.Ltmp49                @   Call between .Ltmp49 and .Ltmp50
	.uleb128 .Ltmp51-.Lfunc_begin0          @     jumps to .Ltmp51
	.byte	7                               @   On action: 4
	.uleb128 .Ltmp52-.Lfunc_begin0          @ >> Call Site 21 <<
	.uleb128 .Ltmp53-.Ltmp52                @   Call between .Ltmp52 and .Ltmp53
	.uleb128 .Ltmp54-.Lfunc_begin0          @     jumps to .Ltmp54
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp55-.Lfunc_begin0          @ >> Call Site 22 <<
	.uleb128 .Ltmp56-.Ltmp55                @   Call between .Ltmp55 and .Ltmp56
	.uleb128 .Ltmp57-.Lfunc_begin0          @     jumps to .Ltmp57
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp56-.Lfunc_begin0          @ >> Call Site 23 <<
	.uleb128 .Ltmp64-.Ltmp56                @   Call between .Ltmp56 and .Ltmp64
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp64-.Lfunc_begin0          @ >> Call Site 24 <<
	.uleb128 .Ltmp65-.Ltmp64                @   Call between .Ltmp64 and .Ltmp65
	.uleb128 .Ltmp66-.Lfunc_begin0          @     jumps to .Ltmp66
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp67-.Lfunc_begin0          @ >> Call Site 25 <<
	.uleb128 .Ltmp68-.Ltmp67                @   Call between .Ltmp67 and .Ltmp68
	.uleb128 .Ltmp69-.Lfunc_begin0          @     jumps to .Ltmp69
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp70-.Lfunc_begin0          @ >> Call Site 26 <<
	.uleb128 .Ltmp71-.Ltmp70                @   Call between .Ltmp70 and .Ltmp71
	.uleb128 .Ltmp72-.Lfunc_begin0          @     jumps to .Ltmp72
	.byte	7                               @   On action: 4
	.uleb128 .Ltmp73-.Lfunc_begin0          @ >> Call Site 27 <<
	.uleb128 .Ltmp74-.Ltmp73                @   Call between .Ltmp73 and .Ltmp74
	.uleb128 .Ltmp75-.Lfunc_begin0          @     jumps to .Ltmp75
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp76-.Lfunc_begin0          @ >> Call Site 28 <<
	.uleb128 .Ltmp77-.Ltmp76                @   Call between .Ltmp76 and .Ltmp77
	.uleb128 .Ltmp78-.Lfunc_begin0          @     jumps to .Ltmp78
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp77-.Lfunc_begin0          @ >> Call Site 29 <<
	.uleb128 .Ltmp85-.Ltmp77                @   Call between .Ltmp77 and .Ltmp85
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp85-.Lfunc_begin0          @ >> Call Site 30 <<
	.uleb128 .Ltmp86-.Ltmp85                @   Call between .Ltmp85 and .Ltmp86
	.uleb128 .Ltmp87-.Lfunc_begin0          @     jumps to .Ltmp87
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp86-.Lfunc_begin0          @ >> Call Site 31 <<
	.uleb128 .Ltmp88-.Ltmp86                @   Call between .Ltmp86 and .Ltmp88
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp88-.Lfunc_begin0          @ >> Call Site 32 <<
	.uleb128 .Ltmp89-.Ltmp88                @   Call between .Ltmp88 and .Ltmp89
	.uleb128 .Ltmp90-.Lfunc_begin0          @     jumps to .Ltmp90
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp89-.Lfunc_begin0          @ >> Call Site 33 <<
	.uleb128 .Ltmp94-.Ltmp89                @   Call between .Ltmp89 and .Ltmp94
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp94-.Lfunc_begin0          @ >> Call Site 34 <<
	.uleb128 .Ltmp95-.Ltmp94                @   Call between .Ltmp94 and .Ltmp95
	.uleb128 .Ltmp96-.Lfunc_begin0          @     jumps to .Ltmp96
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp97-.Lfunc_begin0          @ >> Call Site 35 <<
	.uleb128 .Ltmp98-.Ltmp97                @   Call between .Ltmp97 and .Ltmp98
	.uleb128 .Ltmp99-.Lfunc_begin0          @     jumps to .Ltmp99
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp100-.Lfunc_begin0         @ >> Call Site 36 <<
	.uleb128 .Ltmp101-.Ltmp100              @   Call between .Ltmp100 and .Ltmp101
	.uleb128 .Ltmp102-.Lfunc_begin0         @     jumps to .Ltmp102
	.byte	7                               @   On action: 4
	.uleb128 .Ltmp103-.Lfunc_begin0         @ >> Call Site 37 <<
	.uleb128 .Ltmp104-.Ltmp103              @   Call between .Ltmp103 and .Ltmp104
	.uleb128 .Ltmp222-.Lfunc_begin0         @     jumps to .Ltmp222
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp105-.Lfunc_begin0         @ >> Call Site 38 <<
	.uleb128 .Ltmp106-.Ltmp105              @   Call between .Ltmp105 and .Ltmp106
	.uleb128 .Ltmp107-.Lfunc_begin0         @     jumps to .Ltmp107
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp108-.Lfunc_begin0         @ >> Call Site 39 <<
	.uleb128 .Ltmp109-.Ltmp108              @   Call between .Ltmp108 and .Ltmp109
	.uleb128 .Ltmp110-.Lfunc_begin0         @     jumps to .Ltmp110
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp109-.Lfunc_begin0         @ >> Call Site 40 <<
	.uleb128 .Ltmp111-.Ltmp109              @   Call between .Ltmp109 and .Ltmp111
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp111-.Lfunc_begin0         @ >> Call Site 41 <<
	.uleb128 .Ltmp112-.Ltmp111              @   Call between .Ltmp111 and .Ltmp112
	.uleb128 .Ltmp113-.Lfunc_begin0         @     jumps to .Ltmp113
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp114-.Lfunc_begin0         @ >> Call Site 42 <<
	.uleb128 .Ltmp115-.Ltmp114              @   Call between .Ltmp114 and .Ltmp115
	.uleb128 .Ltmp116-.Lfunc_begin0         @     jumps to .Ltmp116
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp115-.Lfunc_begin0         @ >> Call Site 43 <<
	.uleb128 .Ltmp117-.Ltmp115              @   Call between .Ltmp115 and .Ltmp117
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp117-.Lfunc_begin0         @ >> Call Site 44 <<
	.uleb128 .Ltmp118-.Ltmp117              @   Call between .Ltmp117 and .Ltmp118
	.uleb128 .Ltmp119-.Lfunc_begin0         @     jumps to .Ltmp119
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp120-.Lfunc_begin0         @ >> Call Site 45 <<
	.uleb128 .Ltmp121-.Ltmp120              @   Call between .Ltmp120 and .Ltmp121
	.uleb128 .Ltmp122-.Lfunc_begin0         @     jumps to .Ltmp122
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp121-.Lfunc_begin0         @ >> Call Site 46 <<
	.uleb128 .Ltmp123-.Ltmp121              @   Call between .Ltmp121 and .Ltmp123
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp123-.Lfunc_begin0         @ >> Call Site 47 <<
	.uleb128 .Ltmp124-.Ltmp123              @   Call between .Ltmp123 and .Ltmp124
	.uleb128 .Ltmp125-.Lfunc_begin0         @     jumps to .Ltmp125
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp126-.Lfunc_begin0         @ >> Call Site 48 <<
	.uleb128 .Ltmp127-.Ltmp126              @   Call between .Ltmp126 and .Ltmp127
	.uleb128 .Ltmp128-.Lfunc_begin0         @     jumps to .Ltmp128
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp127-.Lfunc_begin0         @ >> Call Site 49 <<
	.uleb128 .Ltmp129-.Ltmp127              @   Call between .Ltmp127 and .Ltmp129
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp129-.Lfunc_begin0         @ >> Call Site 50 <<
	.uleb128 .Ltmp132-.Ltmp129              @   Call between .Ltmp129 and .Ltmp132
	.uleb128 .Ltmp133-.Lfunc_begin0         @     jumps to .Ltmp133
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp134-.Lfunc_begin0         @ >> Call Site 51 <<
	.uleb128 .Ltmp135-.Ltmp134              @   Call between .Ltmp134 and .Ltmp135
	.uleb128 .Ltmp136-.Lfunc_begin0         @     jumps to .Ltmp136
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp135-.Lfunc_begin0         @ >> Call Site 52 <<
	.uleb128 .Ltmp137-.Ltmp135              @   Call between .Ltmp135 and .Ltmp137
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp137-.Lfunc_begin0         @ >> Call Site 53 <<
	.uleb128 .Ltmp140-.Ltmp137              @   Call between .Ltmp137 and .Ltmp140
	.uleb128 .Ltmp141-.Lfunc_begin0         @     jumps to .Ltmp141
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp142-.Lfunc_begin0         @ >> Call Site 54 <<
	.uleb128 .Ltmp143-.Ltmp142              @   Call between .Ltmp142 and .Ltmp143
	.uleb128 .Ltmp144-.Lfunc_begin0         @     jumps to .Ltmp144
	.byte	7                               @   On action: 4
	.uleb128 .Ltmp151-.Lfunc_begin0         @ >> Call Site 55 <<
	.uleb128 .Ltmp152-.Ltmp151              @   Call between .Ltmp151 and .Ltmp152
	.uleb128 .Ltmp153-.Lfunc_begin0         @     jumps to .Ltmp153
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp154-.Lfunc_begin0         @ >> Call Site 56 <<
	.uleb128 .Ltmp155-.Ltmp154              @   Call between .Ltmp154 and .Ltmp155
	.uleb128 .Ltmp156-.Lfunc_begin0         @     jumps to .Ltmp156
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp155-.Lfunc_begin0         @ >> Call Site 57 <<
	.uleb128 .Ltmp157-.Ltmp155              @   Call between .Ltmp155 and .Ltmp157
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp157-.Lfunc_begin0         @ >> Call Site 58 <<
	.uleb128 .Ltmp158-.Ltmp157              @   Call between .Ltmp157 and .Ltmp158
	.uleb128 .Ltmp159-.Lfunc_begin0         @     jumps to .Ltmp159
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp160-.Lfunc_begin0         @ >> Call Site 59 <<
	.uleb128 .Ltmp161-.Ltmp160              @   Call between .Ltmp160 and .Ltmp161
	.uleb128 .Ltmp162-.Lfunc_begin0         @     jumps to .Ltmp162
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp163-.Lfunc_begin0         @ >> Call Site 60 <<
	.uleb128 .Ltmp164-.Ltmp163              @   Call between .Ltmp163 and .Ltmp164
	.uleb128 .Ltmp165-.Lfunc_begin0         @     jumps to .Ltmp165
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp166-.Lfunc_begin0         @ >> Call Site 61 <<
	.uleb128 .Ltmp167-.Ltmp166              @   Call between .Ltmp166 and .Ltmp167
	.uleb128 .Ltmp168-.Lfunc_begin0         @     jumps to .Ltmp168
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp167-.Lfunc_begin0         @ >> Call Site 62 <<
	.uleb128 .Ltmp169-.Ltmp167              @   Call between .Ltmp167 and .Ltmp169
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp169-.Lfunc_begin0         @ >> Call Site 63 <<
	.uleb128 .Ltmp170-.Ltmp169              @   Call between .Ltmp169 and .Ltmp170
	.uleb128 .Ltmp171-.Lfunc_begin0         @     jumps to .Ltmp171
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp172-.Lfunc_begin0         @ >> Call Site 64 <<
	.uleb128 .Ltmp173-.Ltmp172              @   Call between .Ltmp172 and .Ltmp173
	.uleb128 .Ltmp174-.Lfunc_begin0         @     jumps to .Ltmp174
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp175-.Lfunc_begin0         @ >> Call Site 65 <<
	.uleb128 .Ltmp176-.Ltmp175              @   Call between .Ltmp175 and .Ltmp176
	.uleb128 .Ltmp177-.Lfunc_begin0         @     jumps to .Ltmp177
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp178-.Lfunc_begin0         @ >> Call Site 66 <<
	.uleb128 .Ltmp179-.Ltmp178              @   Call between .Ltmp178 and .Ltmp179
	.uleb128 .Ltmp180-.Lfunc_begin0         @     jumps to .Ltmp180
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp179-.Lfunc_begin0         @ >> Call Site 67 <<
	.uleb128 .Ltmp181-.Ltmp179              @   Call between .Ltmp179 and .Ltmp181
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp181-.Lfunc_begin0         @ >> Call Site 68 <<
	.uleb128 .Ltmp182-.Ltmp181              @   Call between .Ltmp181 and .Ltmp182
	.uleb128 .Ltmp183-.Lfunc_begin0         @     jumps to .Ltmp183
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp184-.Lfunc_begin0         @ >> Call Site 69 <<
	.uleb128 .Ltmp185-.Ltmp184              @   Call between .Ltmp184 and .Ltmp185
	.uleb128 .Ltmp186-.Lfunc_begin0         @     jumps to .Ltmp186
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp187-.Lfunc_begin0         @ >> Call Site 70 <<
	.uleb128 .Ltmp188-.Ltmp187              @   Call between .Ltmp187 and .Ltmp188
	.uleb128 .Ltmp189-.Lfunc_begin0         @     jumps to .Ltmp189
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp190-.Lfunc_begin0         @ >> Call Site 71 <<
	.uleb128 .Ltmp191-.Ltmp190              @   Call between .Ltmp190 and .Ltmp191
	.uleb128 .Ltmp192-.Lfunc_begin0         @     jumps to .Ltmp192
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp191-.Lfunc_begin0         @ >> Call Site 72 <<
	.uleb128 .Ltmp193-.Ltmp191              @   Call between .Ltmp191 and .Ltmp193
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp193-.Lfunc_begin0         @ >> Call Site 73 <<
	.uleb128 .Ltmp194-.Ltmp193              @   Call between .Ltmp193 and .Ltmp194
	.uleb128 .Ltmp195-.Lfunc_begin0         @     jumps to .Ltmp195
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp196-.Lfunc_begin0         @ >> Call Site 74 <<
	.uleb128 .Ltmp197-.Ltmp196              @   Call between .Ltmp196 and .Ltmp197
	.uleb128 .Ltmp198-.Lfunc_begin0         @     jumps to .Ltmp198
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp199-.Lfunc_begin0         @ >> Call Site 75 <<
	.uleb128 .Ltmp200-.Ltmp199              @   Call between .Ltmp199 and .Ltmp200
	.uleb128 .Ltmp201-.Lfunc_begin0         @     jumps to .Ltmp201
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp202-.Lfunc_begin0         @ >> Call Site 76 <<
	.uleb128 .Ltmp203-.Ltmp202              @   Call between .Ltmp202 and .Ltmp203
	.uleb128 .Ltmp204-.Lfunc_begin0         @     jumps to .Ltmp204
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp203-.Lfunc_begin0         @ >> Call Site 77 <<
	.uleb128 .Ltmp205-.Ltmp203              @   Call between .Ltmp203 and .Ltmp205
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp205-.Lfunc_begin0         @ >> Call Site 78 <<
	.uleb128 .Ltmp206-.Ltmp205              @   Call between .Ltmp205 and .Ltmp206
	.uleb128 .Ltmp207-.Lfunc_begin0         @     jumps to .Ltmp207
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp208-.Lfunc_begin0         @ >> Call Site 79 <<
	.uleb128 .Ltmp209-.Ltmp208              @   Call between .Ltmp208 and .Ltmp209
	.uleb128 .Ltmp210-.Lfunc_begin0         @     jumps to .Ltmp210
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp209-.Lfunc_begin0         @ >> Call Site 80 <<
	.uleb128 .Ltmp214-.Ltmp209              @   Call between .Ltmp209 and .Ltmp214
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp214-.Lfunc_begin0         @ >> Call Site 81 <<
	.uleb128 .Ltmp215-.Ltmp214              @   Call between .Ltmp214 and .Ltmp215
	.uleb128 .Ltmp216-.Lfunc_begin0         @     jumps to .Ltmp216
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp232-.Lfunc_begin0         @ >> Call Site 82 <<
	.uleb128 .Ltmp233-.Ltmp232              @   Call between .Ltmp232 and .Ltmp233
	.uleb128 .Ltmp234-.Lfunc_begin0         @     jumps to .Ltmp234
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp217-.Lfunc_begin0         @ >> Call Site 83 <<
	.uleb128 .Ltmp218-.Ltmp217              @   Call between .Ltmp217 and .Ltmp218
	.uleb128 .Ltmp219-.Lfunc_begin0         @     jumps to .Ltmp219
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp38-.Lfunc_begin0          @ >> Call Site 84 <<
	.uleb128 .Ltmp39-.Ltmp38                @   Call between .Ltmp38 and .Ltmp39
	.uleb128 .Ltmp42-.Lfunc_begin0          @     jumps to .Ltmp42
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp223-.Lfunc_begin0         @ >> Call Site 85 <<
	.uleb128 .Ltmp224-.Ltmp223              @   Call between .Ltmp223 and .Ltmp224
	.uleb128 .Ltmp225-.Lfunc_begin0         @     jumps to .Ltmp225
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp220-.Lfunc_begin0         @ >> Call Site 86 <<
	.uleb128 .Ltmp221-.Ltmp220              @   Call between .Ltmp220 and .Ltmp221
	.uleb128 .Ltmp222-.Lfunc_begin0         @     jumps to .Ltmp222
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp229-.Lfunc_begin0         @ >> Call Site 87 <<
	.uleb128 .Ltmp230-.Ltmp229              @   Call between .Ltmp229 and .Ltmp230
	.uleb128 .Ltmp231-.Lfunc_begin0         @     jumps to .Ltmp231
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp226-.Lfunc_begin0         @ >> Call Site 88 <<
	.uleb128 .Ltmp227-.Ltmp226              @   Call between .Ltmp226 and .Ltmp227
	.uleb128 .Ltmp228-.Lfunc_begin0         @     jumps to .Ltmp228
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp227-.Lfunc_begin0         @ >> Call Site 89 <<
	.uleb128 .Ltmp211-.Ltmp227              @   Call between .Ltmp227 and .Ltmp211
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp211-.Lfunc_begin0         @ >> Call Site 90 <<
	.uleb128 .Ltmp212-.Ltmp211              @   Call between .Ltmp211 and .Ltmp212
	.uleb128 .Ltmp213-.Lfunc_begin0         @     jumps to .Ltmp213
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp212-.Lfunc_begin0         @ >> Call Site 91 <<
	.uleb128 .Ltmp91-.Ltmp212               @   Call between .Ltmp212 and .Ltmp91
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp91-.Lfunc_begin0          @ >> Call Site 92 <<
	.uleb128 .Ltmp92-.Ltmp91                @   Call between .Ltmp91 and .Ltmp92
	.uleb128 .Ltmp93-.Lfunc_begin0          @     jumps to .Ltmp93
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp92-.Lfunc_begin0          @ >> Call Site 93 <<
	.uleb128 .Ltmp79-.Ltmp92                @   Call between .Ltmp92 and .Ltmp79
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp79-.Lfunc_begin0          @ >> Call Site 94 <<
	.uleb128 .Ltmp80-.Ltmp79                @   Call between .Ltmp79 and .Ltmp80
	.uleb128 .Ltmp81-.Lfunc_begin0          @     jumps to .Ltmp81
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp80-.Lfunc_begin0          @ >> Call Site 95 <<
	.uleb128 .Ltmp58-.Ltmp80                @   Call between .Ltmp80 and .Ltmp58
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp58-.Lfunc_begin0          @ >> Call Site 96 <<
	.uleb128 .Ltmp59-.Ltmp58                @   Call between .Ltmp58 and .Ltmp59
	.uleb128 .Ltmp60-.Lfunc_begin0          @     jumps to .Ltmp60
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp59-.Lfunc_begin0          @ >> Call Site 97 <<
	.uleb128 .Ltmp82-.Ltmp59                @   Call between .Ltmp59 and .Ltmp82
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp82-.Lfunc_begin0          @ >> Call Site 98 <<
	.uleb128 .Ltmp83-.Ltmp82                @   Call between .Ltmp82 and .Ltmp83
	.uleb128 .Ltmp84-.Lfunc_begin0          @     jumps to .Ltmp84
	.byte	7                               @   On action: 4
	.uleb128 .Ltmp61-.Lfunc_begin0          @ >> Call Site 99 <<
	.uleb128 .Ltmp62-.Ltmp61                @   Call between .Ltmp61 and .Ltmp62
	.uleb128 .Ltmp63-.Lfunc_begin0          @     jumps to .Ltmp63
	.byte	7                               @   On action: 4
	.uleb128 .Ltmp62-.Lfunc_begin0          @ >> Call Site 100 <<
	.uleb128 .Ltmp145-.Ltmp62               @   Call between .Ltmp62 and .Ltmp145
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp145-.Lfunc_begin0         @ >> Call Site 101 <<
	.uleb128 .Ltmp146-.Ltmp145              @   Call between .Ltmp145 and .Ltmp146
	.uleb128 .Ltmp147-.Lfunc_begin0         @     jumps to .Ltmp147
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp148-.Lfunc_begin0         @ >> Call Site 102 <<
	.uleb128 .Ltmp149-.Ltmp148              @   Call between .Ltmp148 and .Ltmp149
	.uleb128 .Ltmp150-.Lfunc_begin0         @     jumps to .Ltmp150
	.byte	7                               @   On action: 4
	.uleb128 .Ltmp149-.Lfunc_begin0         @ >> Call Site 103 <<
	.uleb128 .Ltmp14-.Ltmp149               @   Call between .Ltmp149 and .Ltmp14
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp14-.Lfunc_begin0          @ >> Call Site 104 <<
	.uleb128 .Ltmp15-.Ltmp14                @   Call between .Ltmp14 and .Ltmp15
	.uleb128 .Ltmp16-.Lfunc_begin0          @     jumps to .Ltmp16
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp15-.Lfunc_begin0          @ >> Call Site 105 <<
	.uleb128 .Ltmp17-.Ltmp15                @   Call between .Ltmp15 and .Ltmp17
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp17-.Lfunc_begin0          @ >> Call Site 106 <<
	.uleb128 .Ltmp18-.Ltmp17                @   Call between .Ltmp17 and .Ltmp18
	.uleb128 .Ltmp19-.Lfunc_begin0          @     jumps to .Ltmp19
	.byte	7                               @   On action: 4
	.uleb128 .Ltmp18-.Lfunc_begin0          @ >> Call Site 107 <<
	.uleb128 .Lfunc_end2-.Ltmp18            @   Call between .Ltmp18 and .Lfunc_end2
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end0:
	.byte	0                               @ >> Action Record 1 <<
                                        @   Cleanup
	.byte	0                               @   No further actions
	.byte	2                               @ >> Action Record 2 <<
                                        @   Catch TypeInfo 2
	.byte	125                             @   Continue to action 1
	.byte	3                               @ >> Action Record 3 <<
                                        @   Catch TypeInfo 3
	.byte	123                             @   Continue to action 1
	.byte	1                               @ >> Action Record 4 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	_ZTISt9exception(target2)       @ TypeInfo 3
	.long	_ZTISt12system_error(target2)   @ TypeInfo 2
	.long	0                               @ TypeInfo 1
.Lttbase0:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6vectorISt6threadSaIS0_EED2Ev,"axG",%progbits,_ZNSt6vectorISt6threadSaIS0_EED2Ev,comdat
	.weak	_ZNSt6vectorISt6threadSaIS0_EED2Ev @ -- Begin function _ZNSt6vectorISt6threadSaIS0_EED2Ev
	.p2align	2
	.type	_ZNSt6vectorISt6threadSaIS0_EED2Ev,%function
	.code	32                              @ @_ZNSt6vectorISt6threadSaIS0_EED2Ev
_ZNSt6vectorISt6threadSaIS0_EED2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldrd	r2, r3, [r0]
	cmp	r2, r3
	beq	.LBB3_4
@ %bb.1:
	mov	r1, r2
.LBB3_2:                                @ =>This Inner Loop Header: Depth=1
	ldr	r4, [r1]
	cmp	r4, #0
	bne	.LBB3_6
@ %bb.3:                                @   in Loop: Header=BB3_2 Depth=1
	add	r1, r1, #4
	cmp	r1, r3
	bne	.LBB3_2
.LBB3_4:
	cmp	r2, #0
	popeq	{r4, pc}
.LBB3_5:
	mov	r4, r0
	mov	r0, r2
	bl	_ZdlPv
	mov	r0, r4
	pop	{r4, pc}
.LBB3_6:
	bl	_ZSt9terminatev
.Lfunc_end3:
	.size	_ZNSt6vectorISt6threadSaIS0_EED2Ev, .Lfunc_end3-_ZNSt6vectorISt6threadSaIS0_EED2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZTW4textB5cxx11,"axG",%progbits,_ZTW4textB5cxx11,comdat
	.hidden	_ZTW4textB5cxx11                @ -- Begin function _ZTW4textB5cxx11
	.weak	_ZTW4textB5cxx11
	.p2align	2
	.type	_ZTW4textB5cxx11,%function
	.code	32                              @ @_ZTW4textB5cxx11
_ZTW4textB5cxx11:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	ldr	r1, .LCPI4_0
	bl	__aeabi_read_tp
	ldrb	r0, [r0, r1]
	cmp	r0, #0
	beq	.LBB4_2
.LBB4_1:
	ldr	r1, .LCPI4_1
	bl	__aeabi_read_tp
	add	r0, r0, r1
	pop	{r4, r5, r11, pc}
.LBB4_2:
	mov	r2, #1
	bl	__aeabi_read_tp
	strb	r2, [r0, r1]
	mov	r4, r0
	movw	r2, #29811
	ldr	r0, .LCPI4_1
	movt	r2, #29281
	add	r1, r4, r0
	mov	r3, r1
	str	r2, [r3, #8]!
	str	r3, [r4, r0]
	mov	r0, #116
	strh	r0, [r1, #12]
	mov	r0, #5
	str	r0, [r1, #4]
	ldr	r0, .LCPI4_3
	ldr	r5, .LCPI4_4
.LPC4_0:
	add	r0, pc, r0
.LPC4_1:
	add	r5, pc, r5
	mov	r2, r5
	bl	__cxa_thread_atexit
	ldr	r0, .LCPI4_2
	mov	r2, r5
	add	r1, r4, r0
	ldr	r0, .LCPI4_5
.LPC4_2:
	add	r0, pc, r0
	bl	__cxa_thread_atexit
	b	.LBB4_1
	.p2align	2
@ %bb.3:
.LCPI4_0:
	.long	__tls_guard(TPOFF)
.LCPI4_1:
	.long	_Z4textB5cxx11(TPOFF)
.LCPI4_2:
	.long	loud(TPOFF)
.LCPI4_3:
	.long	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev-(.LPC4_0+8)
.LCPI4_4:
	.long	__dso_handle-(.LPC4_1+8)
.LCPI4_5:
	.long	_ZN4LoudD2Ev-(.LPC4_2+8)
.Lfunc_end4:
	.size	_ZTW4textB5cxx11, .Lfunc_end4-_ZTW4textB5cxx11
	.fnend
                                        @ -- End function
	.section	.text._ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_,"axG",%progbits,_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_,comdat
	.weak	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_ @ -- Begin function _ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_
	.p2align	2
	.type	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_,%function
	.code	32                              @ @_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_
_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_:
.Lfunc_begin1:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#12
	sub	sp, sp, #12
	str	r1, [sp]                        @ 4-byte Spill
	mov	r4, r0
	str	r0, [sp, #4]
	bl	pthread_mutex_lock
	cmp	r0, #0
	bne	.LBB5_13
@ %bb.1:
	movw	r9, #43691
	add	r8, r4, #72
	add	r10, sp, #4
	mov	r0, #1
	movt	r9, #43690
	mov	r11, #21
	strb	r0, [sp, #8]
.LBB5_2:                                @ =>This Inner Loop Header: Depth=1
	add	r5, r4, #136
	ldr	r6, [r4, #156]
	ldr	r3, [r4, #148]
	ldm	r5, {r1, r2, r5}
	cmp	r6, #0
	sub	r2, r6, r2
	mvn	r6, #0
	ldr	r0, [r4, #128]
	asr	r7, r2, #2
	addne	r7, r6, r2, asr #2
	sub	r2, r5, r3
	sub	r0, r1, r0
	asr	r2, r2, #3
	mul	r2, r2, r9
	asr	r0, r0, #3
	mla	r2, r7, r11, r2
	mla	r0, r0, r9, r2
	cmp	r0, #4
	blo	.LBB5_4
@ %bb.3:                                @   in Loop: Header=BB5_2 Depth=1
.Ltmp235:
	mov	r0, r8
	mov	r1, r10
	bl	_ZNSt18condition_variable4waitERSt11unique_lockISt5mutexE
.Ltmp236:
	b	.LBB5_2
.LBB5_4:
	ldr	r0, [r4, #152]
	ldr	r7, [sp]                        @ 4-byte Reload
	sub	r0, r0, #24
	cmp	r5, r0
	beq	.LBB5_7
@ %bb.5:
	add	r0, r5, #8
	str	r0, [r5]
	mov	r6, r7
	ldr	r1, [r6], #8
	cmp	r1, r6
	beq	.LBB5_8
@ %bb.6:
	str	r1, [r5]
	ldr	r0, [r6]
	str	r0, [r5, #8]
	b	.LBB5_9
.LBB5_7:
.Ltmp238:
	add	r0, r4, #120
	mov	r1, r7
	bl	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_
.Ltmp239:
	b	.LBB5_10
.LBB5_8:
	ldr	r2, [r7, #4]
	add	r2, r2, #1
	bl	memcpy
.LBB5_9:
	ldr	r0, [r7, #4]
	str	r0, [r5, #4]
	mov	r0, r7
	mov	r7, #0
	strb	r7, [r0, #8]
	strd	r6, r7, [r0]
	ldr	r0, [r4, #144]
	add	r0, r0, #24
	str	r0, [r4, #144]
.LBB5_10:
	add	r0, r4, #24
	bl	_ZNSt18condition_variable10notify_oneEv
	ldrb	r0, [sp, #8]
	cmp	r0, #0
	ldrne	r0, [sp, #4]
	cmpne	r0, #0
	bne	.LBB5_12
@ %bb.11:
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB5_12:
	bl	pthread_mutex_unlock
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB5_13:
	bl	_ZSt20__throw_system_errori
.LBB5_14:
.Ltmp240:
	b	.LBB5_16
.LBB5_15:
.Ltmp237:
.LBB5_16:
	ldrb	r0, [sp, #8]
	cmp	r0, #0
	ldrne	r0, [sp, #4]
	cmpne	r0, #0
	bne	.LBB5_18
@ %bb.17:
	bl	__cxa_end_cleanup
.LBB5_18:
	bl	pthread_mutex_unlock
	bl	__cxa_end_cleanup
.Lfunc_end5:
	.size	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_, .Lfunc_end5-_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3putES5_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table5:
.Lexception1:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Ltmp235-.Lfunc_begin1         @ >> Call Site 1 <<
	.uleb128 .Ltmp236-.Ltmp235              @   Call between .Ltmp235 and .Ltmp236
	.uleb128 .Ltmp237-.Lfunc_begin1         @     jumps to .Ltmp237
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp238-.Lfunc_begin1         @ >> Call Site 2 <<
	.uleb128 .Ltmp239-.Ltmp238              @   Call between .Ltmp238 and .Ltmp239
	.uleb128 .Ltmp240-.Lfunc_begin1         @     jumps to .Ltmp240
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp239-.Lfunc_begin1         @ >> Call Site 3 <<
	.uleb128 .Lfunc_end5-.Ltmp239           @   Call between .Ltmp239 and .Lfunc_end5
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end1:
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
.Lfunc_end6:
	.size	__clang_call_terminate, .Lfunc_end6-__clang_call_terminate
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6vectorISt7jthreadSaIS0_EED2Ev,"axG",%progbits,_ZNSt6vectorISt7jthreadSaIS0_EED2Ev,comdat
	.weak	_ZNSt6vectorISt7jthreadSaIS0_EED2Ev @ -- Begin function _ZNSt6vectorISt7jthreadSaIS0_EED2Ev
	.p2align	2
	.type	_ZNSt6vectorISt7jthreadSaIS0_EED2Ev,%function
	.code	32                              @ @_ZNSt6vectorISt7jthreadSaIS0_EED2Ev
_ZNSt6vectorISt7jthreadSaIS0_EED2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r4, r0
	ldm	r0, {r0, r5}
	cmp	r0, r5
	beq	.LBB7_3
.LBB7_1:                                @ =>This Inner Loop Header: Depth=1
	bl	_ZNSt7jthreadD2Ev
	add	r0, r0, #8
	cmp	r0, r5
	bne	.LBB7_1
@ %bb.2:
	ldr	r0, [r4]
.LBB7_3:
	cmp	r0, #0
	beq	.LBB7_5
@ %bb.4:
	bl	_ZdlPv
.LBB7_5:
	mov	r0, r4
	pop	{r4, r5, r11, pc}
.Lfunc_end7:
	.size	_ZNSt6vectorISt7jthreadSaIS0_EED2Ev, .Lfunc_end7-_ZNSt6vectorISt7jthreadSaIS0_EED2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7jthreadD2Ev,"axG",%progbits,_ZNSt7jthreadD2Ev,comdat
	.weak	_ZNSt7jthreadD2Ev               @ -- Begin function _ZNSt7jthreadD2Ev
	.p2align	2
	.type	_ZNSt7jthreadD2Ev,%function
	.code	32                              @ @_ZNSt7jthreadD2Ev
_ZNSt7jthreadD2Ev:
.Lfunc_begin2:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r5, r0
	mov	r4, r0
	ldr	r0, [r5, #4]!
	cmp	r0, #0
	beq	.LBB8_5
@ %bb.1:
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.LBB8_3
@ %bb.2:
	bl	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
.LBB8_3:
.Ltmp241:
	mov	r0, r5
	bl	_ZNSt6thread4joinEv
.Ltmp242:
@ %bb.4:
	ldr	r0, [r5]
	cmp	r0, #0
	bne	.LBB8_14
.LBB8_5:
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.LBB8_13
@ %bb.6:
	add	r0, r0, #4
	dmb	ish
.LBB8_7:                                @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r1, r1, #4
	strex	r2, r1, [r0]
	cmp	r2, #0
	bne	.LBB8_7
@ %bb.8:
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.LBB8_13
@ %bb.9:
	dmb	ish
.LBB8_10:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB8_10
@ %bb.11:
	cmp	r1, #1
	dmb	ish
	bne	.LBB8_13
@ %bb.12:
	bl	_ZdlPv
.LBB8_13:
	mov	r0, r4
	pop	{r4, r5, r11, pc}
.LBB8_14:
	bl	_ZSt9terminatev
.LBB8_15:
.Ltmp243:
	bl	__clang_call_terminate
.Lfunc_end8:
	.size	_ZNSt7jthreadD2Ev, .Lfunc_end8-_ZNSt7jthreadD2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table8:
.Lexception2:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.uleb128 .Ltmp241-.Lfunc_begin2         @ >> Call Site 1 <<
	.uleb128 .Ltmp242-.Ltmp241              @   Call between .Ltmp241 and .Ltmp242
	.uleb128 .Ltmp243-.Lfunc_begin2         @     jumps to .Ltmp243
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp242-.Lfunc_begin2         @ >> Call Site 2 <<
	.uleb128 .Lfunc_end8-.Ltmp242           @   Call between .Ltmp242 and .Lfunc_end8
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
	.section	.text._ZNSt14__basic_futureIiED2Ev,"axG",%progbits,_ZNSt14__basic_futureIiED2Ev,comdat
	.weak	_ZNSt14__basic_futureIiED2Ev    @ -- Begin function _ZNSt14__basic_futureIiED2Ev
	.p2align	2
	.type	_ZNSt14__basic_futureIiED2Ev,%function
	.code	32                              @ @_ZNSt14__basic_futureIiED2Ev
_ZNSt14__basic_futureIiED2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	ldr	r4, [r0, #4]
	cmp	r4, #0
	beq	.LBB9_3
@ %bb.1:
	ldr	r6, .LCPI9_0
	add	r1, r4, #4
.LPC9_0:
	ldr	r6, [pc, r6]
	ldrb	r2, [r6]
	cmp	r2, #0
	beq	.LBB9_4
@ %bb.2:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	cmp	r2, #1
	beq	.LBB9_7
.LBB9_3:
	pop	{r4, r5, r6, r7, r11, pc}
.LBB9_4:
	dmb	ish
.LBB9_5:                                @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB9_5
@ %bb.6:
	dmb	ish
	cmp	r2, #1
	bne	.LBB9_3
.LBB9_7:
	mov	r7, r4
	mov	r5, r0
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB9_9
@ %bb.8:
	ldr	r1, [r7]
	sub	r0, r1, #1
	str	r0, [r7]
	b	.LBB9_12
.LBB9_9:
	dmb	ish
.LBB9_10:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r7]
	sub	r0, r1, #1
	strex	r2, r0, [r7]
	cmp	r2, #0
	bne	.LBB9_10
@ %bb.11:
	dmb	ish
.LBB9_12:
	mov	r0, r5
	cmp	r1, #1
	bne	.LBB9_3
@ %bb.13:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
	mov	r0, r5
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.14:
.LCPI9_0:
.Ltmp469:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC9_0+8)-.Ltmp469)
.Lfunc_end9:
	.size	_ZNSt14__basic_futureIiED2Ev, .Lfunc_end9-_ZNSt14__basic_futureIiED2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7promiseIiED2Ev,"axG",%progbits,_ZNSt7promiseIiED2Ev,comdat
	.weak	_ZNSt7promiseIiED2Ev            @ -- Begin function _ZNSt7promiseIiED2Ev
	.p2align	2
	.type	_ZNSt7promiseIiED2Ev,%function
	.code	32                              @ @_ZNSt7promiseIiED2Ev
_ZNSt7promiseIiED2Ev:
.Lfunc_begin3:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r0
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.LBB10_7
@ %bb.1:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	beq	.LBB10_3
@ %bb.2:
	ldr	r1, [r1, #4]
	cmp	r1, #1
	beq	.LBB10_7
.LBB10_3:
	ldr	r1, [r4, #8]
	mov	r2, #0
	str	r2, [r4, #8]
	str	r1, [sp, #4]
.Ltmp244:
	add	r1, sp, #4
	bl	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
.Ltmp245:
@ %bb.4:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB10_6
@ %bb.5:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp247:
	blx	r1
.Ltmp248:
.LBB10_6:
	mov	r0, #0
	str	r0, [sp, #4]
.LBB10_7:
	ldr	r0, [r4, #8]
	cmp	r0, #0
	beq	.LBB10_9
@ %bb.8:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp250:
	blx	r1
.Ltmp251:
.LBB10_9:
	ldr	r5, [r4, #4]
	mov	r0, #0
	str	r0, [r4, #8]
	cmp	r5, #0
	beq	.LBB10_18
@ %bb.10:
	ldr	r6, .LCPI10_0
	add	r0, r5, #4
.LPC10_0:
	ldr	r6, [pc, r6]
	ldrb	r1, [r6]
	cmp	r1, #0
	beq	.LBB10_12
@ %bb.11:
	ldr	r1, [r0]
	sub	r2, r1, #1
	str	r2, [r0]
	cmp	r1, #1
	beq	.LBB10_15
	b	.LBB10_18
.LBB10_12:
	dmb	ish
.LBB10_13:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB10_13
@ %bb.14:
	dmb	ish
	cmp	r1, #1
	bne	.LBB10_18
.LBB10_15:
	mov	r7, r5
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r5
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB10_19
@ %bb.16:
	ldr	r0, [r7]
	sub	r1, r0, #1
	str	r1, [r7]
	cmp	r0, #1
	bne	.LBB10_18
.LBB10_17:
	ldr	r0, [r5]
	ldr	r1, [r0, #12]
	mov	r0, r5
	blx	r1
.LBB10_18:
	mov	r0, r4
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
.LBB10_19:
	dmb	ish
.LBB10_20:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r7]
	sub	r1, r0, #1
	strex	r2, r1, [r7]
	cmp	r2, #0
	bne	.LBB10_20
@ %bb.21:
	dmb	ish
	cmp	r0, #1
	beq	.LBB10_17
	b	.LBB10_18
.LBB10_22:
.Ltmp249:
	bl	__clang_call_terminate
.LBB10_23:
.Ltmp246:
	bl	__clang_call_terminate
.LBB10_24:
.Ltmp252:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.25:
.LCPI10_0:
.Ltmp470:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC10_0+8)-.Ltmp470)
.Lfunc_end10:
	.size	_ZNSt7promiseIiED2Ev, .Lfunc_end10-_ZNSt7promiseIiED2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table10:
.Lexception3:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.uleb128 .Ltmp244-.Lfunc_begin3         @ >> Call Site 1 <<
	.uleb128 .Ltmp245-.Ltmp244              @   Call between .Ltmp244 and .Ltmp245
	.uleb128 .Ltmp246-.Lfunc_begin3         @     jumps to .Ltmp246
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp247-.Lfunc_begin3         @ >> Call Site 2 <<
	.uleb128 .Ltmp248-.Ltmp247              @   Call between .Ltmp247 and .Ltmp248
	.uleb128 .Ltmp249-.Lfunc_begin3         @     jumps to .Ltmp249
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp250-.Lfunc_begin3         @ >> Call Site 3 <<
	.uleb128 .Ltmp251-.Ltmp250              @   Call between .Ltmp250 and .Ltmp251
	.uleb128 .Ltmp252-.Lfunc_begin3         @     jumps to .Ltmp252
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp251-.Lfunc_begin3         @ >> Call Site 4 <<
	.uleb128 .Lfunc_end10-.Ltmp251          @   Call between .Ltmp251 and .Lfunc_end10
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
	.section	.text._ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,"axG",%progbits,_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,comdat
	.weak	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev @ -- Begin function _ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.p2align	2
	.type	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev,%function
	.code	32                              @ @_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	add	r0, r0, #120
	bl	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	add	r0, r4, #72
	bl	_ZNSt18condition_variableD1Ev
	add	r0, r4, #24
	bl	_ZNSt18condition_variableD1Ev
	mov	r0, r4
	pop	{r4, pc}
.Lfunc_end11:
	.size	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev, .Lfunc_end11-_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt6thread24_M_thread_deps_never_runEv,"axG",%progbits,_ZNSt6thread24_M_thread_deps_never_runEv,comdat
	.weak	_ZNSt6thread24_M_thread_deps_never_runEv @ -- Begin function _ZNSt6thread24_M_thread_deps_never_runEv
	.p2align	2
	.type	_ZNSt6thread24_M_thread_deps_never_runEv,%function
	.code	32                              @ @_ZNSt6thread24_M_thread_deps_never_runEv
_ZNSt6thread24_M_thread_deps_never_runEv:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end12:
	.size	_ZNSt6thread24_M_thread_deps_never_runEv, .Lfunc_end12-_ZNSt6thread24_M_thread_deps_never_runEv
	.cantunwind
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt6thread6_StateD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end13:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev, .Lfunc_end13-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv:
.Lfunc_begin4:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#60
	sub	sp, sp, #60
	mov	r4, r0
	ldr	r1, .LCPI14_0
	bl	__aeabi_read_tp
	mov	r10, r0
	mov	r5, r0
	ldr	r0, [r10, r1]!
	add	r11, sp, #32
	ldr	r1, [r4, #4]
	add	r0, r0, r1
	str	r0, [r10]
	ldr	r1, [r4, #4]
	mov	r0, r11
	bl	_ZNSt7__cxx119to_stringEi
	ldr	r8, .LCPI14_1
	ldrb	r0, [r5, r8]
	cmp	r0, #0
	beq	.LBB14_32
.LBB14_1:
	ldr	r1, .LCPI14_2
	bl	__aeabi_read_tp
	add	r9, r0, r1
	mvn	r0, #-2147483648
	ldr	r2, [sp, #36]
	ldr	r1, [r9, #4]
	eor	r0, r1, r0
	cmp	r0, r2
	blo	.LBB14_35
@ %bb.2:
	mov	r5, r9
	ldr	r0, [r9]
	ldr	r7, [r5, #8]!
	add	r6, r1, r2
	ldr	r3, [sp, #32]
	cmp	r0, r5
	movweq	r7, #15
	cmp	r6, r7
	bls	.LBB14_4
@ %bb.3:
.Ltmp253:
	str	r2, [sp]
	mov	r0, r9
	mov	r2, #0
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
.Ltmp254:
	b	.LBB14_8
.LBB14_4:
	cmp	r2, #0
	beq	.LBB14_8
@ %bb.5:
	add	r0, r0, r1
	cmp	r2, #1
	bne	.LBB14_7
@ %bb.6:
	ldrb	r1, [r3]
	strb	r1, [r0]
	b	.LBB14_8
.LBB14_7:
	mov	r1, r3
	bl	memcpy
.LBB14_8:
	ldr	r0, [r9]
	mov	r7, r8
	mov	r8, #0
	str	r6, [r9, #4]
	add	r5, r11, #8
	strb	r8, [r0, r6]
	ldr	r0, [sp, #32]
	cmp	r0, r5
	beq	.LBB14_10
@ %bb.9:
	bl	_ZdlPv
.LBB14_10:
	ldr	r6, [r4, #4]
	bl	__errno_location
	movw	r11, #5000
	str	r0, [sp, #4]                    @ 4-byte Spill
	str	r6, [r0]
.LBB14_11:                              @ =>This Loop Header: Depth=1
                                        @     Child Loop BB14_12 Depth 2
	ldr	r0, [r4, #8]
	dmb	ish
.LBB14_12:                              @   Parent Loop BB14_11 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r1, [r0]
	add	r1, r1, #1
	strex	r2, r1, [r0]
	cmp	r2, #0
	bne	.LBB14_12
@ %bb.13:                               @   in Loop: Header=BB14_11 Depth=1
	dmb	ish
	ldr	r6, [r4, #12]
	mov	r0, r6
	bl	pthread_mutex_lock
	cmp	r0, #0
	bne	.LBB14_34
@ %bb.14:                               @   in Loop: Header=BB14_11 Depth=1
	ldr	r1, [r4, #16]
	ldr	r0, [r4, #4]
	ldr	r2, [r1]
	add	r0, r2, r0
	str	r0, [r1]
	mov	r0, r6
	bl	pthread_mutex_unlock
	add	r8, r8, #1
	cmp	r8, r11
	bne	.LBB14_11
@ %bb.15:
	ldr	r1, [r4, #4]
	ldr	r0, [r10]
	add	r2, r1, #7
	cmp	r0, r2
	bne	.LBB14_30
@ %bb.16:
	bl	__aeabi_read_tp
	ldrb	r0, [r0, r7]
	cmp	r0, #0
	beq	.LBB14_33
.LBB14_17:
	add	r8, sp, #8
	mov	r0, r8
	bl	_ZNSt7__cxx119to_stringEi
.Ltmp255:
	mov	r0, #5
	mov	r1, #0
	str	r0, [sp]
	mov	r0, r8
	ldr	r3, .LCPI14_11
	mov	r2, #0
.LPC14_7:
	add	r3, pc, r3
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp256:
@ %bb.18:
	str	r5, [sp, #32]
	mov	r6, r0
	ldr	r10, [r6], #8
	cmp	r10, r6
	beq	.LBB14_20
@ %bb.19:
	ldr	r1, [r0, #8]
	str	r1, [sp, #40]
	ldr	r7, [r0, #4]
	str	r10, [sp, #32]
	b	.LBB14_21
.LBB14_20:
	ldr	r7, [r0, #4]
	mov	r11, r0
	mov	r0, r5
	mov	r1, r10
	add	r2, r7, #1
	bl	memcpy
	mov	r0, r11
	mov	r10, r5
.LBB14_21:
	mov	r1, #0
	str	r7, [sp, #36]
	str	r6, [r0]
	mov	r11, #1
	strb	r1, [r0, #8]
	str	r1, [r0, #4]
	ldr	r0, [r9, #4]
	cmp	r0, r7
	bne	.LBB14_25
@ %bb.22:
	cmp	r7, #0
	beq	.LBB14_24
@ %bb.23:
	ldr	r0, [r9]
	mov	r1, r10
	mov	r2, r7
	bl	bcmp
	cmp	r0, #0
	bne	.LBB14_25
.LBB14_24:
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	ldr	r0, [r4, #4]
	ldr	r1, [r1]
	subs	r11, r1, r0
	movwne	r11, #1
.LBB14_25:
	cmp	r10, r5
	beq	.LBB14_27
@ %bb.26:
	mov	r0, r10
	bl	_ZdlPv
.LBB14_27:
	ldr	r0, [sp, #8]
	add	r1, r8, #8
	cmp	r0, r1
	beq	.LBB14_29
@ %bb.28:
	bl	_ZdlPv
.LBB14_29:
	cmp	r11, #0
	beq	.LBB14_31
.LBB14_30:
	ldr	r0, .LCPI14_12
.LPC14_8:
	add	r0, pc, r0
	bl	puts
.LBB14_31:
	add	sp, sp, #60
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB14_32:
	mov	r1, #1
	bl	__aeabi_read_tp
	mov	r5, r0
	strb	r1, [r0, r8]
	movw	r2, #29811
	ldr	r0, .LCPI14_2
	movt	r2, #29281
	mov	r6, r8
	add	r1, r5, r0
	mov	r3, r1
	str	r2, [r3, #8]!
	str	r3, [r5, r0]
	mov	r0, #116
	strh	r0, [r1, #12]
	mov	r0, #5
	str	r0, [r1, #4]
	ldr	r0, .LCPI14_4
	ldr	r8, .LCPI14_5
.LPC14_0:
	add	r0, pc, r0
.LPC14_1:
	add	r8, pc, r8
	mov	r2, r8
	bl	__cxa_thread_atexit
	ldr	r0, .LCPI14_3
	mov	r2, r8
	mov	r8, r6
	add	r1, r5, r0
	ldr	r0, .LCPI14_6
.LPC14_2:
	add	r0, pc, r0
	bl	__cxa_thread_atexit
	b	.LBB14_1
.LBB14_33:
	mov	r1, #1
	bl	__aeabi_read_tp
	ldr	r3, .LCPI14_2
	mov	r6, r0
	strb	r1, [r0, r7]
	add	r1, r0, r3
	movw	r0, #29811
	movt	r0, #29281
	mov	r2, r1
	str	r0, [r2, #8]!
	mov	r0, #116
	strh	r0, [r1, #12]
	mov	r0, #5
	str	r2, [r6, r3]
	str	r0, [r1, #4]
	ldr	r0, .LCPI14_8
	ldr	r7, .LCPI14_9
.LPC14_4:
	add	r0, pc, r0
.LPC14_5:
	add	r7, pc, r7
	mov	r2, r7
	bl	__cxa_thread_atexit
	ldr	r0, .LCPI14_3
	mov	r2, r7
	add	r1, r6, r0
	ldr	r0, .LCPI14_10
.LPC14_6:
	add	r0, pc, r0
	bl	__cxa_thread_atexit
	ldr	r1, [r4, #4]
	b	.LBB14_17
.LBB14_34:
	bl	_ZSt20__throw_system_errori
.LBB14_35:
.Ltmp258:
	ldr	r0, .LCPI14_7
.LPC14_3:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp259:
@ %bb.36:
.LBB14_37:
.Ltmp257:
	ldr	r0, [sp, #8]
	add	r1, r8, #8
	b	.LBB14_39
.LBB14_38:
.Ltmp260:
	add	r1, r11, #8
	ldr	r0, [sp, #32]
.LBB14_39:
	cmp	r0, r1
	beq	.LBB14_41
@ %bb.40:
	bl	_ZdlPv
.LBB14_41:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.42:
.LCPI14_0:
	.long	own(TPOFF)
.LCPI14_1:
	.long	__tls_guard(TPOFF)
.LCPI14_2:
	.long	_Z4textB5cxx11(TPOFF)
.LCPI14_3:
	.long	loud(TPOFF)
.LCPI14_4:
	.long	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev-(.LPC14_0+8)
.LCPI14_5:
	.long	__dso_handle-(.LPC14_1+8)
.LCPI14_6:
	.long	_ZN4LoudD2Ev-(.LPC14_2+8)
.LCPI14_7:
	.long	.L.str.11-(.LPC14_3+8)
.LCPI14_8:
	.long	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev-(.LPC14_4+8)
.LCPI14_9:
	.long	__dso_handle-(.LPC14_5+8)
.LCPI14_10:
	.long	_ZN4LoudD2Ev-(.LPC14_6+8)
.LCPI14_11:
	.long	.L.str-(.LPC14_7+8)
.LCPI14_12:
	.long	.Lstr-(.LPC14_8+8)
.Lfunc_end14:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv, .Lfunc_end14-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table14:
.Lexception4:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.uleb128 .Lfunc_begin4-.Lfunc_begin4    @ >> Call Site 1 <<
	.uleb128 .Ltmp253-.Lfunc_begin4         @   Call between .Lfunc_begin4 and .Ltmp253
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp253-.Lfunc_begin4         @ >> Call Site 2 <<
	.uleb128 .Ltmp254-.Ltmp253              @   Call between .Ltmp253 and .Ltmp254
	.uleb128 .Ltmp260-.Lfunc_begin4         @     jumps to .Ltmp260
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp254-.Lfunc_begin4         @ >> Call Site 3 <<
	.uleb128 .Ltmp255-.Ltmp254              @   Call between .Ltmp254 and .Ltmp255
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp255-.Lfunc_begin4         @ >> Call Site 4 <<
	.uleb128 .Ltmp256-.Ltmp255              @   Call between .Ltmp255 and .Ltmp256
	.uleb128 .Ltmp257-.Lfunc_begin4         @     jumps to .Ltmp257
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp256-.Lfunc_begin4         @ >> Call Site 5 <<
	.uleb128 .Ltmp258-.Ltmp256              @   Call between .Ltmp256 and .Ltmp258
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp258-.Lfunc_begin4         @ >> Call Site 6 <<
	.uleb128 .Ltmp259-.Ltmp258              @   Call between .Ltmp258 and .Ltmp259
	.uleb128 .Ltmp260-.Lfunc_begin4         @     jumps to .Ltmp260
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp259-.Lfunc_begin4         @ >> Call Site 7 <<
	.uleb128 .Lfunc_end14-.Ltmp259          @   Call between .Ltmp259 and .Lfunc_end14
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end4:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7__cxx119to_stringEi,"axG",%progbits,_ZNSt7__cxx119to_stringEi,comdat
	.weak	_ZNSt7__cxx119to_stringEi       @ -- Begin function _ZNSt7__cxx119to_stringEi
	.p2align	2
	.type	_ZNSt7__cxx119to_stringEi,%function
	.code	32                              @ @_ZNSt7__cxx119to_stringEi
_ZNSt7__cxx119to_stringEi:
.Lfunc_begin5:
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
	blo	.LBB15_9
@ %bb.1:
	movw	r1, #5977
	movw	r2, #34463
	mov	r4, #4
	movw	r0, #10000
	movt	r1, #53687
	movt	r2, #1
	mov	r3, r5
.LBB15_2:                               @ =>This Inner Loop Header: Depth=1
	cmp	r3, #99
	bls	.LBB15_7
@ %bb.3:                                @   in Loop: Header=BB15_2 Depth=1
	lsr	r7, r3, #3
	cmp	r7, #124
	bls	.LBB15_8
@ %bb.4:                                @   in Loop: Header=BB15_2 Depth=1
	cmp	r3, r0
	blo	.LBB15_9
@ %bb.5:                                @   in Loop: Header=BB15_2 Depth=1
	umull	r7, r6, r3, r1
	add	r4, r4, #4
	cmp	r3, r2
	lsr	r7, r6, #13
	mov	r3, r7
	bhi	.LBB15_2
@ %bb.6:
	sub	r4, r4, #3
	b	.LBB15_9
.LBB15_7:
	sub	r4, r4, #2
	b	.LBB15_9
.LBB15_8:
	sub	r4, r4, #1
.LBB15_9:
	add	r7, r9, #8
	add	r6, r4, r8, lsr #31
	cmp	r6, #16
	str	r7, [r9]
	blo	.LBB15_14
@ %bb.10:
	cmn	r6, #1
	ble	.LBB15_25
@ %bb.11:
	add	r0, r6, #1
	cmn	r0, #1
	ble	.LBB15_23
@ %bb.12:
.Ltmp261:
	bl	_Znwj
.Ltmp262:
@ %bb.13:
	mov	r7, r0
	str	r6, [r9, #8]
	str	r0, [r9]
	b	.LBB15_17
.LBB15_14:
	cmp	r6, #0
	beq	.LBB15_18
@ %bb.15:
	cmp	r6, #1
	bne	.LBB15_17
@ %bb.16:
	mov	r0, #45
	strb	r0, [r7]
	b	.LBB15_18
.LBB15_17:
	mov	r0, r7
	mov	r1, #45
	mov	r2, r6
	bl	memset
.LBB15_18:
	mov	r0, #0
	str	r6, [r9, #4]
	strb	r0, [r7, r6]
	lsr	r12, r8, #31
	cmp	r5, #100
	ldr	lr, [r9]
	ldr	r0, .LCPI15_1
.LPC15_1:
	add	r0, pc, r0
	blo	.LBB15_21
@ %bb.19:
	add	r1, r4, r12
	movw	r6, #34079
	add	r1, r1, lr
	movt	r6, #20971
	sub	r7, r1, #1
	mov	r4, #100
	movw	r1, #9999
.LBB15_20:                              @ =>This Inner Loop Header: Depth=1
	umull	r3, r2, r5, r6
	cmp	r5, r1
	lsr	r3, r2, #5
	mls	r2, r3, r4, r5
	mov	r5, r3
	add	r2, r0, r2, lsl #1
	ldrh	r2, [r2]
	strh	r2, [r7, #-1]
	sub	r7, r7, #2
	bhi	.LBB15_20
	b	.LBB15_22
.LBB15_21:
	mov	r3, r5
.LBB15_22:
	cmp	r3, #10
	add	r1, lr, r12
	orrlo	r2, r3, #48
	ldrbhs	r2, [r0, r3, lsl #1]!
	ldrbhs	r0, [r0, #1]
	strbhs	r0, [r1, #1]
	strb	r2, [r1]
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB15_23:
.Ltmp263:
	bl	_ZSt17__throw_bad_allocv
.Ltmp264:
@ %bb.24:
.LBB15_25:
.Ltmp265:
	ldr	r0, .LCPI15_0
.LPC15_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp266:
@ %bb.26:
.LBB15_27:
.Ltmp267:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.28:
.LCPI15_0:
	.long	.L.str.8-(.LPC15_0+8)
.LCPI15_1:
	.long	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits-(.LPC15_1+8)
.Lfunc_end15:
	.size	_ZNSt7__cxx119to_stringEi, .Lfunc_end15-_ZNSt7__cxx119to_stringEi
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table15:
.Lexception5:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase3-.Lttbaseref3
.Lttbaseref3:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.uleb128 .Ltmp261-.Lfunc_begin5         @ >> Call Site 1 <<
	.uleb128 .Ltmp262-.Ltmp261              @   Call between .Ltmp261 and .Ltmp262
	.uleb128 .Ltmp267-.Lfunc_begin5         @     jumps to .Ltmp267
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp262-.Lfunc_begin5         @ >> Call Site 2 <<
	.uleb128 .Ltmp263-.Ltmp262              @   Call between .Ltmp262 and .Ltmp263
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp263-.Lfunc_begin5         @ >> Call Site 3 <<
	.uleb128 .Ltmp266-.Ltmp263              @   Call between .Ltmp263 and .Ltmp266
	.uleb128 .Ltmp267-.Lfunc_begin5         @     jumps to .Ltmp267
	.byte	1                               @   On action: 1
.Lcst_end5:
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
	ble	.LBB16_21
@ %bb.1:
	mov	r11, r2
	cmp	r1, r0
	bls	.LBB16_3
@ %bb.2:
	lsl	r2, r0, #1
	mvn	r8, #-2147483648
	cmn	r2, #-2147483647
	lsllo	r8, r0, #1
	cmp	r1, r0, lsl #1
	movhs	r8, r1
	b	.LBB16_4
.LBB16_3:
	mov	r8, r1
.LBB16_4:
	add	r0, r8, #1
	cmn	r0, #1
	ble	.LBB16_20
@ %bb.5:
	str	r3, [sp, #4]                    @ 4-byte Spill
	bl	_Znwj
	ldr	r3, [sp, #48]
	mov	r7, r0
	cmp	r5, #0
	beq	.LBB16_9
@ %bb.6:
	cmp	r5, #1
	bne	.LBB16_8
@ %bb.7:
	ldrb	r0, [r10]
	strb	r0, [r7]
	b	.LBB16_9
.LBB16_8:
	mov	r0, r7
	mov	r1, r10
	mov	r2, r5
	bl	memcpy
	ldr	r3, [sp, #48]
.LBB16_9:
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	add	r9, r11, r5
	cmp	r0, #0
	cmpne	r3, #0
	bne	.LBB16_14
.LBB16_10:
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	subs	r2, r0, r9
	cmpne	r2, #0
	bne	.LBB16_16
.LBB16_11:
	cmp	r10, r4
	beq	.LBB16_13
@ %bb.12:
	mov	r0, r10
	bl	_ZdlPv
.LBB16_13:
	str	r8, [r6, #8]
	str	r7, [r6]
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB16_14:
	add	r0, r7, r5
	cmp	r3, #1
	bne	.LBB16_18
@ %bb.15:
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB16_10
.LBB16_16:
	add	r0, r10, r5
	cmp	r2, #1
	add	r1, r0, r11
	add	r0, r7, r5
	add	r0, r0, r3
	bne	.LBB16_19
@ %bb.17:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB16_11
.LBB16_18:
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	mov	r2, r3
	bl	memcpy
	ldr	r3, [sp, #48]
	b	.LBB16_10
.LBB16_19:
	bl	memcpy
	b	.LBB16_11
.LBB16_20:
	bl	_ZSt17__throw_bad_allocv
.LBB16_21:
	ldr	r0, .LCPI16_0
.LPC16_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.22:
.LCPI16_0:
	.long	.L.str.8-(.LPC16_0+8)
.Lfunc_end16:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj, .Lfunc_end16-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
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
	blo	.LBB17_16
@ %bb.1:
	sub	r7, r8, r2
	ldr	r5, [r6]
	mov	r4, r6
	add	r10, r7, r0
	ldr	r7, [r4, #8]!
	cmp	r5, r4
	movweq	r7, #15
	cmp	r10, r7
	bls	.LBB17_3
@ %bb.2:
	mov	r0, r6
	str	r8, [sp]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	b	.LBB17_11
.LBB17_3:
	add	r4, r5, r1
	add	r1, r2, r1
	sub	r9, r0, r1
	cmp	r5, r3
	bhi	.LBB17_5
@ %bb.4:
	add	r7, r5, r0
	cmp	r7, r3
	bhs	.LBB17_15
.LBB17_5:
	cmp	r8, r2
	beq	.LBB17_7
@ %bb.6:
	cmp	r0, r1
	cmpne	r9, #0
	bne	.LBB17_12
.LBB17_7:
	cmp	r8, #0
	beq	.LBB17_11
@ %bb.8:
	cmp	r8, #1
	bne	.LBB17_10
@ %bb.9:
	ldrb	r0, [r3]
	strb	r0, [r4]
	b	.LBB17_11
.LBB17_10:
	mov	r0, r4
	mov	r1, r3
	mov	r2, r8
	bl	memcpy
.LBB17_11:
	ldr	r0, [r6]
	mov	r1, #0
	str	r10, [r6, #4]
	strb	r1, [r0, r10]
	mov	r0, r6
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.LBB17_12:
	add	r1, r4, r2
	add	r0, r4, r8
	cmp	r9, #1
	bne	.LBB17_14
@ %bb.13:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB17_7
.LBB17_14:
	mov	r2, r9
	mov	r5, r3
	bl	memmove
	mov	r3, r5
	b	.LBB17_7
.LBB17_15:
	mov	r0, r6
	mov	r1, r4
	strd	r8, r9, [sp]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE15_M_replace_coldEPcjPKcjj
	b	.LBB17_11
.LBB17_16:
	ldr	r0, .LCPI17_0
.LPC17_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.17:
.LCPI17_0:
	.long	.L.str.13-(.LPC17_0+8)
.Lfunc_end17:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj, .Lfunc_end17-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
	.fnend
                                        @ -- End function
	.section	.text._ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj,"axG",%progbits,_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj,comdat
	.weak	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj @ -- Begin function _ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj
	.p2align	2
	.type	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj,%function
	.code	32                              @ @_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj
_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj:
.Lfunc_begin6:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	movw	r0, #24967
	movt	r0, #34328
	mov	r8, r1
	umull	r0, r1, r1, r0
	sub	r0, r8, r1
	add	r6, r1, r0, lsr #1
	mov	r0, #5
	lsr	r7, r6, #4
	cmp	r7, #5
	lsrhi	r0, r6, #4
	add	r5, r0, #3
	str	r5, [r4, #4]
	lsl	r0, r5, #2
	bl	_Znwj
	mov	r1, #1
	mvn	r3, #2
	add	r1, r1, r6, lsr #4
	str	r0, [r4]
	sub	r2, r5, r1
	and	r2, r3, r2, lsl #1
	add	r6, r0, r2
	add	r2, r6, r1, lsl #2
.Ltmp268:
	mov	r0, r4
	mov	r1, r6
	bl	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_
.Ltmp269:
@ %bb.1:
	mov	r0, r6
	mov	r5, #21
	ldr	r1, [r0, r7, lsl #2]!
	mls	r7, r7, r5, r8
	ldr	r2, [r6]
	add	lr, r4, #12
	add	r12, r1, #504
	add	r3, r2, #504
	str	r2, [r4, #8]
	str	r1, [r4, #28]
	str	r12, [r4, #32]
	add	r7, r7, r7, lsl #1
	str	r0, [r4, #36]
	add	r7, r1, r7, lsl #3
	stm	lr, {r2, r3, r6, r7}
	pop	{r4, r5, r6, r7, r8, pc}
.LBB18_2:
.Ltmp270:
	bl	__cxa_begin_catch
	ldr	r0, [r4]
	bl	_ZdlPv
	mov	r0, #0
	str	r0, [r4]
	str	r0, [r4, #4]
.Ltmp271:
	bl	__cxa_rethrow
.Ltmp272:
@ %bb.3:
.LBB18_4:
.Ltmp273:
.Ltmp274:
	bl	__cxa_end_catch
.Ltmp275:
@ %bb.5:
	bl	__cxa_end_cleanup
.LBB18_6:
.Ltmp276:
	bl	__clang_call_terminate
.Lfunc_end18:
	.size	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj, .Lfunc_end18-_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_initialize_mapEj
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table18:
.Lexception6:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase4-.Lttbaseref4
.Lttbaseref4:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.uleb128 .Lfunc_begin6-.Lfunc_begin6    @ >> Call Site 1 <<
	.uleb128 .Ltmp268-.Lfunc_begin6         @   Call between .Lfunc_begin6 and .Ltmp268
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp268-.Lfunc_begin6         @ >> Call Site 2 <<
	.uleb128 .Ltmp269-.Ltmp268              @   Call between .Ltmp268 and .Ltmp269
	.uleb128 .Ltmp270-.Lfunc_begin6         @     jumps to .Ltmp270
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp269-.Lfunc_begin6         @ >> Call Site 3 <<
	.uleb128 .Ltmp271-.Ltmp269              @   Call between .Ltmp269 and .Ltmp271
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp271-.Lfunc_begin6         @ >> Call Site 4 <<
	.uleb128 .Ltmp272-.Ltmp271              @   Call between .Ltmp271 and .Ltmp272
	.uleb128 .Ltmp273-.Lfunc_begin6         @     jumps to .Ltmp273
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp274-.Lfunc_begin6         @ >> Call Site 5 <<
	.uleb128 .Ltmp275-.Ltmp274              @   Call between .Ltmp274 and .Ltmp275
	.uleb128 .Ltmp276-.Lfunc_begin6         @     jumps to .Ltmp276
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp275-.Lfunc_begin6         @ >> Call Site 6 <<
	.uleb128 .Lfunc_end18-.Ltmp275          @   Call between .Ltmp275 and .Lfunc_end18
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end6:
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
	.section	.text._ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_,"axG",%progbits,_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_,comdat
	.weak	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_ @ -- Begin function _ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_
	.p2align	2
	.type	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_,%function
	.code	32                              @ @_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_
_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_:
.Lfunc_begin7:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	cmp	r1, r2
	pophs	{r4, r5, r6, pc}
.LBB19_1:
	mov	r5, r2
	mov	r4, r1
	mov	r6, r1
.LBB19_2:                               @ =>This Inner Loop Header: Depth=1
.Ltmp277:
	mov	r0, #504
	bl	_Znwj
.Ltmp278:
@ %bb.3:                                @   in Loop: Header=BB19_2 Depth=1
	str	r0, [r6], #4
	cmp	r6, r5
	blo	.LBB19_2
@ %bb.4:
	pop	{r4, r5, r6, pc}
.LBB19_5:
.Ltmp279:
	bl	__cxa_begin_catch
	cmp	r6, r4
	bls	.LBB19_7
.LBB19_6:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r4], #4
	bl	_ZdlPv
	cmp	r4, r6
	blo	.LBB19_6
.LBB19_7:
.Ltmp280:
	bl	__cxa_rethrow
.Ltmp281:
@ %bb.8:
.LBB19_9:
.Ltmp282:
.Ltmp283:
	bl	__cxa_end_catch
.Ltmp284:
@ %bb.10:
	bl	__cxa_end_cleanup
.LBB19_11:
.Ltmp285:
	bl	__clang_call_terminate
.Lfunc_end19:
	.size	_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_, .Lfunc_end19-_ZNSt11_Deque_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE15_M_create_nodesEPPS5_S9_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table19:
.Lexception7:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase5-.Lttbaseref5
.Lttbaseref5:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end7-.Lcst_begin7
.Lcst_begin7:
	.uleb128 .Ltmp277-.Lfunc_begin7         @ >> Call Site 1 <<
	.uleb128 .Ltmp278-.Ltmp277              @   Call between .Ltmp277 and .Ltmp278
	.uleb128 .Ltmp279-.Lfunc_begin7         @     jumps to .Ltmp279
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp278-.Lfunc_begin7         @ >> Call Site 2 <<
	.uleb128 .Ltmp280-.Ltmp278              @   Call between .Ltmp278 and .Ltmp280
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp280-.Lfunc_begin7         @ >> Call Site 3 <<
	.uleb128 .Ltmp281-.Ltmp280              @   Call between .Ltmp280 and .Ltmp281
	.uleb128 .Ltmp282-.Lfunc_begin7         @     jumps to .Ltmp282
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp283-.Lfunc_begin7         @ >> Call Site 4 <<
	.uleb128 .Ltmp284-.Ltmp283              @   Call between .Ltmp283 and .Ltmp284
	.uleb128 .Ltmp285-.Lfunc_begin7         @     jumps to .Ltmp285
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp284-.Lfunc_begin7         @ >> Call Site 5 <<
	.uleb128 .Lfunc_end19-.Ltmp284          @   Call between .Ltmp284 and .Lfunc_end19
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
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
	.text
	.p2align	2                               @ -- Begin function _ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_
	.type	_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_,%function
	.code	32                              @ @"_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_"
_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_:
.Lfunc_begin8:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r8, r0
	mov	r0, #16
	mov	r9, r1
	bl	_Znwj
	mov	r1, #0
	mov	r10, r8
	str	r1, [r10, #4]!
	mov	r2, #4
	mov	r3, #1
	str	r2, [r0, #4]
	str	r3, [r0]
	str	r1, [r0, #8]
	str	r1, [r0, #12]
	str	r0, [r8]
.Ltmp286:
	mov	r0, #28
	bl	_Znwj
.Ltmp287:
@ %bb.1:
	ldr	r1, .LCPI20_0
.LPC20_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	ldm	r9, {r2, r3, r4, r5, r6, r7}
	add	r1, r0, #4
	stm	r1, {r2, r3, r4, r5, r6, r7}
	str	r0, [sp, #4]
.Ltmp289:
	ldr	r2, .LCPI20_1
	add	r1, sp, #4
	mov	r0, r10
.LPC20_1:
	add	r2, pc, r2
	bl	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp290:
@ %bb.2:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB20_4
@ %bb.3:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
.LBB20_4:
	mov	r0, r8
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.LBB20_5:
.Ltmp291:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB20_8
@ %bb.6:
	ldr	r1, [r0]
	ldr	r1, [r1, #4]
	blx	r1
	b	.LBB20_8
.LBB20_7:
.Ltmp288:
.LBB20_8:
	mov	r0, r8
	bl	_ZNSt11stop_sourceD2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.9:
.LCPI20_0:
	.long	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE-(.LPC20_0+8)
.LCPI20_1:
	.long	_ZNSt6thread24_M_thread_deps_never_runEv-(.LPC20_1+8)
.Lfunc_end20:
	.size	_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_, .Lfunc_end20-_ZSt12construct_atISt7jthreadJZ4mainE3$_2EEDTgsnwcvPvLi0E_T_pispclsr3stdE7declvalIT0_EEEEPS3_DpOS4_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table20:
.Lexception8:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end8-.Lcst_begin8
.Lcst_begin8:
	.uleb128 .Lfunc_begin8-.Lfunc_begin8    @ >> Call Site 1 <<
	.uleb128 .Ltmp286-.Lfunc_begin8         @   Call between .Lfunc_begin8 and .Ltmp286
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp286-.Lfunc_begin8         @ >> Call Site 2 <<
	.uleb128 .Ltmp287-.Ltmp286              @   Call between .Ltmp286 and .Ltmp287
	.uleb128 .Ltmp288-.Lfunc_begin8         @     jumps to .Ltmp288
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp289-.Lfunc_begin8         @ >> Call Site 3 <<
	.uleb128 .Ltmp290-.Ltmp289              @   Call between .Ltmp289 and .Ltmp290
	.uleb128 .Ltmp291-.Lfunc_begin8         @     jumps to .Ltmp291
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp290-.Lfunc_begin8         @ >> Call Site 4 <<
	.uleb128 .Lfunc_end20-.Ltmp290          @   Call between .Ltmp290 and .Lfunc_end20
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end8:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt11stop_sourceD2Ev,"axG",%progbits,_ZNSt11stop_sourceD2Ev,comdat
	.weak	_ZNSt11stop_sourceD2Ev          @ -- Begin function _ZNSt11stop_sourceD2Ev
	.p2align	2
	.type	_ZNSt11stop_sourceD2Ev,%function
	.code	32                              @ @_ZNSt11stop_sourceD2Ev
_ZNSt11stop_sourceD2Ev:
	.fnstart
@ %bb.0:
	ldr	r1, [r0]
	cmp	r1, #0
	bxeq	lr
.LBB21_1:
	.save	{r4, lr}
	push	{r4, lr}
	add	r1, r1, #4
	dmb	ish
.LBB21_2:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r2, r2, #4
	strex	r3, r2, [r1]
	cmp	r3, #0
	bne	.LBB21_2
@ %bb.3:
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.LBB21_8
@ %bb.4:
	dmb	ish
.LBB21_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r4, r3, [r1]
	cmp	r4, #0
	bne	.LBB21_5
@ %bb.6:
	cmp	r2, #1
	dmb	ish
	bne	.LBB21_8
@ %bb.7:
	mov	r4, r0
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r4
.LBB21_8:
	pop	{r4, lr}
	bx	lr
.Lfunc_end21:
	.size	_ZNSt11stop_sourceD2Ev, .Lfunc_end21-_ZNSt11stop_sourceD2Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt6thread6_StateD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end22:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev, .Lfunc_end22-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv:
.Lfunc_begin9:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#20
	sub	sp, sp, #20
	ldr	r1, [r0, #8]
	mov	r4, r0
	dmb	ish
.LBB23_1:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r1]
	sub	r2, r0, #1
	strex	r3, r2, [r1]
	cmp	r3, #0
	bne	.LBB23_1
@ %bb.2:
	ldr	r7, .LCPI23_0
	cmp	r0, #1
.LPC23_0:
	add	r7, pc, r7
	bne	.LBB23_9
@ %bb.3:
	ubfx	r0, r1, #2, #4
	add	r2, r7, r0, lsl #7
	add	r2, r2, #64
	cmp	r2, r1
	bne	.LBB23_7
@ %bb.4:
	dmb	ish
.LBB23_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	add	r2, r2, #1
	strex	r3, r2, [r1]
	cmp	r3, #0
	bne	.LBB23_5
@ %bb.6:
	dmb	ish
.LBB23_7:
	ldr	r0, [r7, r0, lsl #7]
	dmb	ish
	cmp	r0, #0
	beq	.LBB23_9
@ %bb.8:
	mov	r0, #240
	mov	r2, #1
	mvn	r3, #-2147483648
	bl	syscall
.LBB23_9:
	ldr	r0, [r4, #12]
	mov	r1, r0
	bl	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
	bl	pthread_self
	str	r0, [sp, #8]                    @ 4-byte Spill
	mov	r0, #0
	str	r4, [sp, #4]                    @ 4-byte Spill
.LBB23_10:                              @ =>This Loop Header: Depth=1
                                        @     Child Loop BB23_11 Depth 2
                                        @     Child Loop BB23_21 Depth 2
                                        @       Child Loop BB23_24 Depth 3
                                        @         Child Loop BB23_28 Depth 4
                                        @         Child Loop BB23_32 Depth 4
                                        @         Child Loop BB23_40 Depth 4
                                        @     Child Loop BB23_15 Depth 2
                                        @     Child Loop BB23_44 Depth 2
                                        @     Child Loop BB23_46 Depth 2
                                        @     Child Loop BB23_66 Depth 2
	ldr	r3, [r4, #20]
	ldr	r1, [r4, #4]
	str	r0, [sp, #12]                   @ 4-byte Spill
	ldr	r2, [r3]
	ldr	r0, [r4, #16]
	dmb	ish
	mul	r1, r2, r1
.LBB23_11:                              @   Parent Loop BB23_10 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r2, [r0]
	add	r2, r2, r1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB23_11
@ %bb.12:                               @   in Loop: Header=BB23_10 Depth=1
	dmb	ish
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	ldr	r9, [r4, #24]
	str	r0, [sp, #16]
.Ltmp292:
	movw	r2, #26887
	add	r0, sp, #16
	mov	r1, #4
	movt	r2, #50959
	bl	_ZSt11_Hash_bytesPKvjj
.Ltmp293:
@ %bb.13:                               @   in Loop: Header=BB23_10 Depth=1
	ldrb	r11, [r9, #16]
	add	r10, r9, #16
	ldr	r4, [r9]
	add	r6, r11, #2
	cmp	r4, #2
	bhs	.LBB23_18
.LBB23_14:                              @   in Loop: Header=BB23_10 Depth=1
	ldr	r0, [r9, #12]
	mov	r8, #0
	ldr	r1, [r0]
	add	r1, r1, #1
	str	r1, [r0]
	ldr	r0, [r9, #8]
	ldr	r1, [r9]
	add	r0, r1, r0
	str	r0, [r9]
	str	r8, [r9, #8]
	dmb	ish
	strb	r6, [r9, #16]
	ubfx	r4, r10, #2, #4
	ldr	r5, .LCPI23_1
	dmb	ish
.LPC23_1:
	add	r5, pc, r5
	add	r0, r5, r4, lsl #7
	add	r1, r0, #64
.LBB23_15:                              @   Parent Loop BB23_10 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r0, [r1]
	add	r0, r0, #1
	strex	r2, r0, [r1]
	cmp	r2, #0
	bne	.LBB23_15
@ %bb.16:                               @   in Loop: Header=BB23_10 Depth=1
	dmb	ish
	ldr	r0, [r5, r4, lsl #7]
	dmb	ish
	cmp	r0, #0
	beq	.LBB23_43
@ %bb.17:                               @   in Loop: Header=BB23_10 Depth=1
	mov	r0, #240
	mov	r2, #1
	mvn	r3, #-2147483648
	bl	syscall
	b	.LBB23_43
.LBB23_18:                              @   in Loop: Header=BB23_10 Depth=1
	add	r1, r4, #1
	add	r8, r11, #1
	asr	r1, r1, #1
	bl	__aeabi_uidivmod
	mov	r0, #0
	b	.LBB23_21
.LBB23_19:                              @   in Loop: Header=BB23_21 Depth=2
	mov	lr, r3
.LBB23_20:                              @   in Loop: Header=BB23_21 Depth=2
	add	r0, r0, #1
	lsr	r1, lr, #1
	cmp	r12, #3
	dmb	ish
	bls	.LBB23_14
.LBB23_21:                              @   Parent Loop BB23_10 Depth=1
                                        @ =>  This Loop Header: Depth=2
                                        @       Child Loop BB23_24 Depth 3
                                        @         Child Loop BB23_28 Depth 4
                                        @         Child Loop BB23_32 Depth 4
                                        @         Child Loop BB23_40 Depth 4
	add	r12, r4, #1
	mvn	r2, #0
	mov	r7, r4
	add	lr, r2, r12, lsr #1
	lsr	r4, r12, #1
	b	.LBB23_24
.LBB23_22:                              @   in Loop: Header=BB23_24 Depth=3
	clrex
	dmb	ish
.LBB23_23:                              @   in Loop: Header=BB23_24 Depth=3
	add	r1, r3, #1
.LBB23_24:                              @   Parent Loop BB23_10 Depth=1
                                        @     Parent Loop BB23_21 Depth=2
                                        @ =>    This Loop Header: Depth=3
                                        @         Child Loop BB23_28 Depth 4
                                        @         Child Loop BB23_32 Depth 4
                                        @         Child Loop BB23_40 Depth 4
	subs	r3, r1, r4
	movne	r3, r1
	ldr	r1, [r9, #4]
	tst	r7, #1
	add	r1, r1, r3, lsl #6
	add	r1, r1, r0
	ldrexb	r5, [r1]
	beq	.LBB23_30
@ %bb.25:                               @   in Loop: Header=BB23_24 Depth=3
	cmp	r3, lr
	bne	.LBB23_30
@ %bb.26:                               @   in Loop: Header=BB23_24 Depth=3
	cmp	r5, r11
	bne	.LBB23_22
@ %bb.27:                               @   in Loop: Header=BB23_24 Depth=3
	dmb	ish
.LBB23_28:                              @   Parent Loop BB23_10 Depth=1
                                        @     Parent Loop BB23_21 Depth=2
                                        @       Parent Loop BB23_24 Depth=3
                                        @ =>      This Inner Loop Header: Depth=4
	strexb	r2, r6, [r1]
	cmp	r2, #0
	beq	.LBB23_20
@ %bb.29:                               @   in Loop: Header=BB23_28 Depth=4
	ldrexb	r2, [r1]
	cmp	r2, r11
	beq	.LBB23_28
	b	.LBB23_22
.LBB23_30:                              @   in Loop: Header=BB23_24 Depth=3
	cmp	r5, r11
	bne	.LBB23_34
@ %bb.31:                               @   in Loop: Header=BB23_24 Depth=3
	dmb	ish
.LBB23_32:                              @   Parent Loop BB23_10 Depth=1
                                        @     Parent Loop BB23_21 Depth=2
                                        @       Parent Loop BB23_24 Depth=3
                                        @ =>      This Inner Loop Header: Depth=4
	strexb	r2, r8, [r1]
	cmp	r2, #0
	beq	.LBB23_35
@ %bb.33:                               @   in Loop: Header=BB23_32 Depth=4
	ldrexb	r5, [r1]
	cmp	r5, r11
	beq	.LBB23_32
.LBB23_34:                              @   in Loop: Header=BB23_24 Depth=3
	mov	r2, #0
	clrex
	b	.LBB23_36
.LBB23_35:                              @   in Loop: Header=BB23_24 Depth=3
	mov	r2, #1
.LBB23_36:                              @   in Loop: Header=BB23_24 Depth=3
	cmp	r2, #0
	dmb	ish
	bne	.LBB23_42
@ %bb.37:                               @   in Loop: Header=BB23_24 Depth=3
	uxtb	r2, r8
	uxtb	r5, r5
	cmp	r5, r2
	bne	.LBB23_23
@ %bb.38:                               @   in Loop: Header=BB23_24 Depth=3
	ldrexb	r5, [r1]
	cmp	r5, r2
	bne	.LBB23_22
@ %bb.39:                               @   in Loop: Header=BB23_24 Depth=3
	dmb	ish
.LBB23_40:                              @   Parent Loop BB23_10 Depth=1
                                        @     Parent Loop BB23_21 Depth=2
                                        @       Parent Loop BB23_24 Depth=3
                                        @ =>      This Inner Loop Header: Depth=4
	strexb	r5, r6, [r1]
	cmp	r5, #0
	beq	.LBB23_19
@ %bb.41:                               @   in Loop: Header=BB23_40 Depth=4
	ldrexb	r5, [r1]
	cmp	r5, r2
	beq	.LBB23_40
	b	.LBB23_22
.LBB23_42:                              @   in Loop: Header=BB23_10 Depth=1
	ubfx	r4, r10, #2, #4
	ldr	r5, .LCPI23_2
	mov	r8, #0
.LPC23_2:
	add	r5, pc, r5
.LBB23_43:                              @   in Loop: Header=BB23_10 Depth=1
	add	r5, r5, r4, lsl #7
	dmb	ish
	add	r6, r5, #64
.LBB23_44:                              @   Parent Loop BB23_10 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r0, [r5]
	add	r0, r0, #1
	strex	r1, r0, [r5]
	cmp	r1, #0
	bne	.LBB23_44
@ %bb.45:                               @   in Loop: Header=BB23_10 Depth=1
	dmb	ish
.LBB23_46:                              @   Parent Loop BB23_10 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldr	r7, [r6]
	dmb	ish
	ldrb	r0, [r10]
	dmb	ish
	cmp	r0, r11
	bne	.LBB23_65
@ %bb.47:                               @   in Loop: Header=BB23_46 Depth=2
	bl	sched_yield
	ldrb	r0, [r10]
	dmb	ish
	cmp	r0, r11
	bne	.LBB23_65
@ %bb.48:                               @   in Loop: Header=BB23_46 Depth=2
	bl	sched_yield
	ldrb	r0, [r10]
	dmb	ish
	cmp	r0, r11
	bne	.LBB23_65
@ %bb.49:                               @   in Loop: Header=BB23_46 Depth=2
	bl	sched_yield
	ldrb	r0, [r10]
	dmb	ish
	cmp	r0, r11
	bne	.LBB23_65
@ %bb.50:                               @   in Loop: Header=BB23_46 Depth=2
	bl	sched_yield
	ldrb	r0, [r10]
	dmb	ish
	cmp	r0, r11
	bne	.LBB23_65
@ %bb.51:                               @   in Loop: Header=BB23_46 Depth=2
	bl	sched_yield
	ldrb	r0, [r10]
	dmb	ish
	cmp	r0, r11
	bne	.LBB23_65
@ %bb.52:                               @   in Loop: Header=BB23_46 Depth=2
	bl	sched_yield
	ldrb	r0, [r10]
	dmb	ish
	cmp	r0, r11
	bne	.LBB23_65
@ %bb.53:                               @   in Loop: Header=BB23_46 Depth=2
	bl	sched_yield
	ldrb	r0, [r10]
	dmb	ish
	cmp	r0, r11
	bne	.LBB23_65
@ %bb.54:                               @   in Loop: Header=BB23_46 Depth=2
	bl	sched_yield
	ldrb	r0, [r10]
	dmb	ish
	cmp	r0, r11
	bne	.LBB23_65
@ %bb.55:                               @   in Loop: Header=BB23_46 Depth=2
	bl	sched_yield
	ldrb	r0, [r10]
	dmb	ish
	cmp	r0, r11
	bne	.LBB23_65
@ %bb.56:                               @   in Loop: Header=BB23_46 Depth=2
	bl	sched_yield
	ldrb	r0, [r10]
	dmb	ish
	cmp	r0, r11
	bne	.LBB23_65
@ %bb.57:                               @   in Loop: Header=BB23_46 Depth=2
	bl	sched_yield
	ldrb	r0, [r10]
	dmb	ish
	cmp	r0, r11
	bne	.LBB23_65
@ %bb.58:                               @   in Loop: Header=BB23_46 Depth=2
	bl	sched_yield
	ldrb	r0, [r10]
	dmb	ish
	cmp	r0, r11
	bne	.LBB23_65
@ %bb.59:                               @   in Loop: Header=BB23_46 Depth=2
	bl	sched_yield
	ldrb	r0, [r10]
	dmb	ish
	cmp	r0, r11
	bne	.LBB23_65
@ %bb.60:                               @   in Loop: Header=BB23_46 Depth=2
	bl	sched_yield
	ldrb	r0, [r10]
	dmb	ish
	cmp	r0, r11
	bne	.LBB23_65
@ %bb.61:                               @   in Loop: Header=BB23_46 Depth=2
	bl	sched_yield
	ldrb	r0, [r10]
	dmb	ish
	cmp	r0, r11
	bne	.LBB23_65
@ %bb.62:                               @   in Loop: Header=BB23_46 Depth=2
	bl	sched_yield
	mov	r0, #240
	mov	r1, r6
	mov	r2, #0
	mov	r3, r7
	str	r8, [sp]
	bl	syscall
	cmp	r0, #0
	beq	.LBB23_64
@ %bb.63:                               @   in Loop: Header=BB23_46 Depth=2
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	cmpne	r0, #11
	bne	.LBB23_69
.LBB23_64:                              @   in Loop: Header=BB23_46 Depth=2
	ldrb	r0, [r10]
	dmb	ish
	cmp	r0, r11
	beq	.LBB23_46
.LBB23_65:                              @   in Loop: Header=BB23_10 Depth=1
	dmb	ish
.LBB23_66:                              @   Parent Loop BB23_10 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r0, [r5]
	sub	r0, r0, #1
	strex	r1, r0, [r5]
	cmp	r1, #0
	bne	.LBB23_66
@ %bb.67:                               @   in Loop: Header=BB23_10 Depth=1
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	ldr	r4, [sp, #4]                    @ 4-byte Reload
	add	r0, r0, #1
	cmp	r0, #3
	bne	.LBB23_10
@ %bb.68:
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB23_69:
.Ltmp295:
	bl	_ZSt20__throw_system_errori
.Ltmp296:
@ %bb.70:
.LBB23_71:
.Ltmp297:
	bl	__clang_call_terminate
.LBB23_72:
.Ltmp294:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.73:
.LCPI23_0:
	.long	_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w-(.LPC23_0+8)
.LCPI23_1:
	.long	_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w-(.LPC23_1+8)
.LCPI23_2:
	.long	_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w-(.LPC23_2+8)
.Lfunc_end23:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv, .Lfunc_end23-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table23:
.Lexception9:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase6-.Lttbaseref6
.Lttbaseref6:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end9-.Lcst_begin9
.Lcst_begin9:
	.uleb128 .Ltmp292-.Lfunc_begin9         @ >> Call Site 1 <<
	.uleb128 .Ltmp293-.Ltmp292              @   Call between .Ltmp292 and .Ltmp293
	.uleb128 .Ltmp294-.Lfunc_begin9         @     jumps to .Ltmp294
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp293-.Lfunc_begin9         @ >> Call Site 2 <<
	.uleb128 .Ltmp295-.Ltmp293              @   Call between .Ltmp293 and .Ltmp295
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp295-.Lfunc_begin9         @ >> Call Site 3 <<
	.uleb128 .Ltmp296-.Ltmp295              @   Call between .Ltmp295 and .Ltmp296
	.uleb128 .Ltmp297-.Lfunc_begin9         @     jumps to .Ltmp297
	.byte	1                               @   On action: 1
.Lcst_end9:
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
	.section	.text._ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,"axG",%progbits,_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,comdat
	.weak	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_ @ -- Begin function _ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
	.p2align	2
	.type	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_,%function
	.code	32                              @ @_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_:
.Lfunc_begin10:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	add	r2, sp, #4
	mov	r4, r1
	mov	r5, r0
	bl	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	cmp	r0, #0
	beq	.LBB24_2
.LBB24_1:
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
.LBB24_2:
	add	r6, sp, #4
	mov	r7, #0
	b	.LBB24_5
.LBB24_3:                               @   in Loop: Header=BB24_5 Depth=1
	clrex
.LBB24_4:                               @   in Loop: Header=BB24_5 Depth=1
	mov	r0, r5
	mov	r1, r4
	mov	r2, r6
	bl	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	cmp	r0, #0
	bne	.LBB24_1
.LBB24_5:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB24_9 Depth 2
	ldr	r3, [sp, #4]
	mov	r0, #240
	mov	r1, r5
	mov	r2, #0
	str	r7, [sp]
	bl	syscall
	cmp	r0, #0
	beq	.LBB24_7
@ %bb.6:                                @   in Loop: Header=BB24_5 Depth=1
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	cmpne	r0, #11
	bne	.LBB24_12
.LBB24_7:                               @   in Loop: Header=BB24_5 Depth=1
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB24_4
@ %bb.8:                                @   in Loop: Header=BB24_5 Depth=1
	sub	r1, r0, #1
.LBB24_9:                               @   Parent Loop BB24_5 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB24_3
@ %bb.10:                               @   in Loop: Header=BB24_9 Depth=2
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB24_9
@ %bb.11:
	dmb	ish
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
.LBB24_12:
.Ltmp298:
	bl	_ZSt20__throw_system_errori
.Ltmp299:
@ %bb.13:
.LBB24_14:
.Ltmp300:
	bl	__clang_call_terminate
.Lfunc_end24:
	.size	_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_, .Lfunc_end24-_ZSt26__atomic_wait_address_bareIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_EvPKiT_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table24:
.Lexception10:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase7-.Lttbaseref7
.Lttbaseref7:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end10-.Lcst_begin10
.Lcst_begin10:
	.uleb128 .Ltmp298-.Lfunc_begin10        @ >> Call Site 1 <<
	.uleb128 .Ltmp299-.Ltmp298              @   Call between .Ltmp298 and .Ltmp299
	.uleb128 .Ltmp300-.Lfunc_begin10        @     jumps to .Ltmp300
	.byte	1                               @   On action: 1
.Lcst_end10:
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
	.section	.text._ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,"axG",%progbits,_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,comdat
	.weak	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_ @ -- Begin function _ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.p2align	2
	.type	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,%function
	.code	32                              @ @_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r0, [r0]
	dmb	ish
	str	r0, [r2]
	mov	r4, r1
	ldr	r0, [r1]
	dmb	ish
	cmp	r0, #0
	beq	.LBB25_5
@ %bb.1:
	sub	r1, r0, #1
.LBB25_2:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB25_4
@ %bb.3:                                @   in Loop: Header=BB25_2 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB25_2
	b	.LBB25_79
.LBB25_4:
	clrex
.LBB25_5:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB25_10
@ %bb.6:
	sub	r1, r0, #1
.LBB25_7:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB25_9
@ %bb.8:                                @   in Loop: Header=BB25_7 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB25_7
	b	.LBB25_79
.LBB25_9:
	clrex
.LBB25_10:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB25_15
@ %bb.11:
	sub	r1, r0, #1
.LBB25_12:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB25_14
@ %bb.13:                               @   in Loop: Header=BB25_12 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB25_12
	b	.LBB25_79
.LBB25_14:
	clrex
.LBB25_15:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB25_20
@ %bb.16:
	sub	r1, r0, #1
.LBB25_17:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB25_19
@ %bb.18:                               @   in Loop: Header=BB25_17 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB25_17
	b	.LBB25_79
.LBB25_19:
	clrex
.LBB25_20:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB25_25
@ %bb.21:
	sub	r1, r0, #1
.LBB25_22:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB25_24
@ %bb.23:                               @   in Loop: Header=BB25_22 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB25_22
	b	.LBB25_79
.LBB25_24:
	clrex
.LBB25_25:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB25_30
@ %bb.26:
	sub	r1, r0, #1
.LBB25_27:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB25_29
@ %bb.28:                               @   in Loop: Header=BB25_27 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB25_27
	b	.LBB25_79
.LBB25_29:
	clrex
.LBB25_30:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB25_35
@ %bb.31:
	sub	r1, r0, #1
.LBB25_32:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB25_34
@ %bb.33:                               @   in Loop: Header=BB25_32 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB25_32
	b	.LBB25_79
.LBB25_34:
	clrex
.LBB25_35:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB25_40
@ %bb.36:
	sub	r1, r0, #1
.LBB25_37:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB25_39
@ %bb.38:                               @   in Loop: Header=BB25_37 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB25_37
	b	.LBB25_79
.LBB25_39:
	clrex
.LBB25_40:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB25_45
@ %bb.41:
	sub	r1, r0, #1
.LBB25_42:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB25_44
@ %bb.43:                               @   in Loop: Header=BB25_42 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB25_42
	b	.LBB25_79
.LBB25_44:
	clrex
.LBB25_45:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB25_50
@ %bb.46:
	sub	r1, r0, #1
.LBB25_47:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB25_49
@ %bb.48:                               @   in Loop: Header=BB25_47 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB25_47
	b	.LBB25_79
.LBB25_49:
	clrex
.LBB25_50:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB25_55
@ %bb.51:
	sub	r1, r0, #1
.LBB25_52:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB25_54
@ %bb.53:                               @   in Loop: Header=BB25_52 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB25_52
	b	.LBB25_79
.LBB25_54:
	clrex
.LBB25_55:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB25_60
@ %bb.56:
	sub	r1, r0, #1
.LBB25_57:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB25_59
@ %bb.58:                               @   in Loop: Header=BB25_57 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB25_57
	b	.LBB25_79
.LBB25_59:
	clrex
.LBB25_60:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB25_65
@ %bb.61:
	sub	r1, r0, #1
.LBB25_62:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB25_64
@ %bb.63:                               @   in Loop: Header=BB25_62 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB25_62
	b	.LBB25_79
.LBB25_64:
	clrex
.LBB25_65:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB25_70
@ %bb.66:
	sub	r1, r0, #1
.LBB25_67:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB25_69
@ %bb.68:                               @   in Loop: Header=BB25_67 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB25_67
	b	.LBB25_79
.LBB25_69:
	clrex
.LBB25_70:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB25_75
@ %bb.71:
	sub	r1, r0, #1
.LBB25_72:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB25_74
@ %bb.73:                               @   in Loop: Header=BB25_72 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB25_72
	b	.LBB25_79
.LBB25_74:
	clrex
.LBB25_75:
	bl	sched_yield
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB25_81
@ %bb.76:
	sub	r1, r0, #1
.LBB25_77:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r4]
	cmp	r2, r0
	bne	.LBB25_80
@ %bb.78:                               @   in Loop: Header=BB25_77 Depth=1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB25_77
.LBB25_79:
	mov	r0, #1
	dmb	ish
	pop	{r4, pc}
.LBB25_80:
	clrex
.LBB25_81:
	bl	sched_yield
	mov	r0, #0
	pop	{r4, pc}
.Lfunc_end25:
	.size	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_, .Lfunc_end25-_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNSt18__atomic_semaphore10_M_acquireEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.fnend
                                        @ -- End function
	.section	.text._ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,"axG",%progbits,_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,comdat
	.weak	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_ @ -- Begin function _ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
	.p2align	2
	.type	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_,%function
	.code	32                              @ @_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_:
.Lfunc_begin11:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	add	r6, sp, #4
	mov	r4, r1
	mov	r5, r0
	mov	r7, #0
	b	.LBB26_2
.LBB26_1:                               @   in Loop: Header=BB26_2 Depth=1
	ldr	r0, [r4]
	dmb	ish
	cmp	r0, #0
	beq	.LBB26_7
.LBB26_2:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r5, #4]
	mov	r1, r4
	mov	r2, r6
	bl	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	cmp	r0, #0
	bne	.LBB26_7
@ %bb.3:                                @   in Loop: Header=BB26_2 Depth=1
	ldr	r1, [r5, #4]
	mov	r0, #240
	ldr	r3, [sp, #4]
	mov	r2, #0
	str	r7, [sp]
	bl	syscall
	cmp	r0, #0
	beq	.LBB26_1
@ %bb.4:                                @   in Loop: Header=BB26_2 Depth=1
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	cmpne	r0, #11
	beq	.LBB26_1
@ %bb.5:
.Ltmp301:
	bl	_ZSt20__throw_system_errori
.Ltmp302:
@ %bb.6:
.LBB26_7:
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
.LBB26_8:
.Ltmp303:
	bl	__clang_call_terminate
.Lfunc_end26:
	.size	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_, .Lfunc_end26-_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE10_M_do_waitIZNKSt5latch4waitEvEUlvE_EEvT_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table26:
.Lexception11:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase8-.Lttbaseref8
.Lttbaseref8:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end11-.Lcst_begin11
.Lcst_begin11:
	.uleb128 .Ltmp301-.Lfunc_begin11        @ >> Call Site 1 <<
	.uleb128 .Ltmp302-.Ltmp301              @   Call between .Ltmp301 and .Ltmp302
	.uleb128 .Ltmp303-.Lfunc_begin11        @     jumps to .Ltmp303
	.byte	1                               @   On action: 1
.Lcst_end11:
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
	.section	.text._ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,"axG",%progbits,_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,comdat
	.weak	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_ @ -- Begin function _ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.p2align	2
	.type	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_,%function
	.code	32                              @ @_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	ldr	r0, [r0]
	dmb	ish
	str	r0, [r2]
	mov	r4, #1
	ldr	r0, [r1]
	dmb	ish
	cmp	r0, #0
	beq	.LBB27_17
@ %bb.1:
	mov	r5, r1
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB27_17
@ %bb.2:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB27_17
@ %bb.3:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB27_17
@ %bb.4:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB27_17
@ %bb.5:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB27_17
@ %bb.6:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB27_17
@ %bb.7:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB27_17
@ %bb.8:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB27_17
@ %bb.9:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB27_17
@ %bb.10:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB27_17
@ %bb.11:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB27_17
@ %bb.12:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB27_17
@ %bb.13:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB27_17
@ %bb.14:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB27_17
@ %bb.15:
	bl	sched_yield
	ldr	r0, [r5]
	dmb	ish
	cmp	r0, #0
	beq	.LBB27_17
@ %bb.16:
	bl	sched_yield
	mov	r4, #0
.LBB27_17:
	mov	r0, r4
	pop	{r4, r5, r11, pc}
.Lfunc_end27:
	.size	_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_, .Lfunc_end27-_ZNSt8__detail13__waiter_baseINS_13__waiter_poolEE10_S_do_spinIZNKSt5latch4waitEvEUlvE_NS_21__default_spin_policyEEEbPKiT_RiT0_
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10stop_token13_Stop_state_t15_M_request_stopEv,"axG",%progbits,_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv,comdat
	.weak	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv @ -- Begin function _ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
	.p2align	2
	.type	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv,%function
	.code	32                              @ @_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#8
	sub	sp, sp, #8
	ldr	r1, [r0, #4]
	mov	r4, r0
	mov	r0, #0
	dmb	ish
	tst	r1, #1
	bne	.LBB28_32
@ %bb.1:
	add	r6, r4, #4
	b	.LBB28_4
.LBB28_2:                               @   in Loop: Header=BB28_4 Depth=1
	bl	sched_yield
	ldr	r0, [r6]
	dmb	ish
.LBB28_3:                               @   in Loop: Header=BB28_4 Depth=1
	tst	r0, #1
	mov	r1, r0
	bne	.LBB28_33
.LBB28_4:                               @ =>This Inner Loop Header: Depth=1
	tst	r1, #2
	bne	.LBB28_2
@ %bb.5:                                @   in Loop: Header=BB28_4 Depth=1
	ldrex	r0, [r6]
	cmp	r0, r1
	bne	.LBB28_7
@ %bb.6:                                @   in Loop: Header=BB28_4 Depth=1
	orr	r1, r1, #3
	dmb	ish
	strex	r2, r1, [r6]
	mov	r1, #0
	cmp	r2, #0
	mvneq	r1, #0
	b	.LBB28_8
.LBB28_7:                               @   in Loop: Header=BB28_4 Depth=1
	mov	r1, #0
	clrex
.LBB28_8:                               @   in Loop: Header=BB28_4 Depth=1
	tst	r1, #1
	dmb	ish
	beq	.LBB28_3
@ %bb.9:
	bl	pthread_self
	ldr	r5, [r4, #8]
	str	r0, [r4, #12]
	cmp	r5, #0
	beq	.LBB28_29
@ %bb.10:
	ldr	r9, .LCPI28_0
	add	r8, sp, #7
	mov	r10, #0
.LPC28_0:
	ldr	r9, [pc, r9]
.LBB28_11:                              @ =>This Loop Header: Depth=1
                                        @     Child Loop BB28_12 Depth 2
                                        @     Child Loop BB28_16 Depth 2
                                        @     Child Loop BB28_21 Depth 2
                                        @       Child Loop BB28_22 Depth 3
	ldr	r7, [r5, #8]
	str	r7, [r4, #8]
	cmp	r7, #0
	strne	r10, [r7, #4]
	dmb	ish
.LBB28_12:                              @   Parent Loop BB28_11 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r0, [r6]
	sub	r0, r0, #2
	strex	r1, r0, [r6]
	cmp	r1, #0
	bne	.LBB28_12
@ %bb.13:                               @   in Loop: Header=BB28_11 Depth=1
	ldr	r1, [r5]
	mov	r0, r5
	str	r8, [r5, #12]
	strb	r10, [sp, #7]
	blx	r1
	ldrb	r0, [sp, #7]
	cmp	r0, #0
	bne	.LBB28_18
@ %bb.14:                               @   in Loop: Header=BB28_11 Depth=1
	ldrb	r0, [r9]
	str	r10, [r5, #12]
	cmp	r0, #0
	bne	.LBB28_18
@ %bb.15:                               @   in Loop: Header=BB28_11 Depth=1
	add	r1, r5, #16
	dmb	ish
.LBB28_16:                              @   Parent Loop BB28_11 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrex	r0, [r1]
	add	r2, r0, #1
	strex	r3, r2, [r1]
	cmp	r3, #0
	bne	.LBB28_16
@ %bb.17:                               @   in Loop: Header=BB28_11 Depth=1
	cmp	r0, #0
	ble	.LBB28_19
.LBB28_18:                              @   in Loop: Header=BB28_11 Depth=1
	cmp	r7, #0
	bne	.LBB28_21
	b	.LBB28_31
.LBB28_19:                              @   in Loop: Header=BB28_11 Depth=1
	mov	r0, #240
	mov	r2, #1
	mvn	r3, #-2147483648
	bl	syscall
	cmp	r7, #0
	bne	.LBB28_21
	b	.LBB28_31
.LBB28_20:                              @   in Loop: Header=BB28_21 Depth=2
	bl	sched_yield
.LBB28_21:                              @   Parent Loop BB28_11 Depth=1
                                        @ =>  This Loop Header: Depth=2
                                        @       Child Loop BB28_22 Depth 3
	ldr	r1, [r6]
.LBB28_22:                              @   Parent Loop BB28_11 Depth=1
                                        @     Parent Loop BB28_21 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	tst	r1, #2
	bne	.LBB28_20
@ %bb.23:                               @   in Loop: Header=BB28_22 Depth=3
	ldrex	r0, [r6]
	cmp	r0, r1
	bne	.LBB28_26
@ %bb.24:                               @   in Loop: Header=BB28_22 Depth=3
	orr	r1, r1, #2
	strex	r2, r1, [r6]
	mov	r1, #0
	cmp	r2, #0
	bne	.LBB28_27
@ %bb.25:                               @   in Loop: Header=BB28_22 Depth=3
	dmb	ish
	mov	r1, #1
	b	.LBB28_27
.LBB28_26:                              @   in Loop: Header=BB28_22 Depth=3
	mov	r1, #0
	clrex
.LBB28_27:                              @   in Loop: Header=BB28_22 Depth=3
	cmp	r1, #0
	mov	r1, r0
	beq	.LBB28_22
@ %bb.28:                               @   in Loop: Header=BB28_11 Depth=1
	ldr	r5, [r4, #8]
	cmp	r5, #0
	bne	.LBB28_11
.LBB28_29:
	dmb	ish
.LBB28_30:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r6]
	sub	r0, r0, #2
	strex	r1, r0, [r6]
	cmp	r1, #0
	bne	.LBB28_30
.LBB28_31:
	mov	r0, #1
.LBB28_32:
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.LBB28_33:
	mov	r0, #0
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.p2align	2
@ %bb.34:
.LCPI28_0:
.Ltmp471:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC28_0+8)-.Ltmp471)
.Lfunc_end28:
	.size	_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv, .Lfunc_end28-_ZNSt10stop_token13_Stop_state_t15_M_request_stopEv
	.fnend
                                        @ -- End function
	.section	.text._ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,"axG",%progbits,_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,comdat
	.weak	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev @ -- Begin function _ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.p2align	2
	.type	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,%function
	.code	32                              @ @_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev:
.Lfunc_begin12:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#32
	sub	sp, sp, #32
	add	lr, r0, #12
	mov	r4, r0
	ldr	r5, [r0, #28]
	ldm	lr, {r1, r2, r3, lr}
	ldr	r12, [r0, #8]
	ldr	r0, [r0, #32]
	str	r1, [sp, #20]
	add	r1, sp, #8
	ldr	r6, [r4, #36]
	str	r3, [sp, #28]
	str	r2, [sp, #24]
	stm	r1, {r0, r6, r12}
	str	r5, [sp, #4]
	str	lr, [sp]
.Ltmp304:
	add	r1, sp, #16
	mov	r2, sp
	mov	r0, r4
	bl	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_
.Ltmp305:
@ %bb.1:
	ldr	r0, [r4]
	cmp	r0, #0
	beq	.LBB29_7
@ %bb.2:
	ldr	r5, [r4, #36]
	ldr	r1, [r4, #20]
	add	r2, r5, #4
	cmp	r1, r2
	bhs	.LBB29_6
@ %bb.3:
	sub	r6, r1, #4
.LBB29_4:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r6, #4]!
	bl	_ZdlPv
	cmp	r6, r5
	blo	.LBB29_4
@ %bb.5:
	ldr	r0, [r4]
.LBB29_6:
	bl	_ZdlPv
.LBB29_7:
	mov	r0, r4
	add	sp, sp, #32
	pop	{r4, r5, r6, pc}
.LBB29_8:
.Ltmp306:
	bl	__clang_call_terminate
.Lfunc_end29:
	.size	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev, .Lfunc_end29-_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table29:
.Lexception12:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase9-.Lttbaseref9
.Lttbaseref9:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end12-.Lcst_begin12
.Lcst_begin12:
	.uleb128 .Ltmp304-.Lfunc_begin12        @ >> Call Site 1 <<
	.uleb128 .Ltmp305-.Ltmp304              @   Call between .Ltmp304 and .Ltmp305
	.uleb128 .Ltmp306-.Lfunc_begin12        @     jumps to .Ltmp306
	.byte	1                               @   On action: 1
.Lcst_end12:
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
	.section	.text._ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_,"axG",%progbits,_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_,comdat
	.weak	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_ @ -- Begin function _ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_
	.p2align	2
	.type	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_,%function
	.code	32                              @ @_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_
_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r1
	ldr	r1, [r1, #12]
	ldr	r0, [r2, #12]
	mov	r4, r2
	add	r6, r1, #4
	cmp	r6, r0
	blo	.LBB30_2
	b	.LBB30_7
.LBB30_1:                               @   in Loop: Header=BB30_2 Depth=1
	ldr	r0, [r4, #12]
	add	r6, r6, #4
	cmp	r6, r0
	bhs	.LBB30_6
.LBB30_2:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB30_4 Depth 2
	ldr	r7, [r6]
	mov	r5, #0
	b	.LBB30_4
.LBB30_3:                               @   in Loop: Header=BB30_4 Depth=2
	add	r5, r5, #24
	cmp	r5, #504
	beq	.LBB30_1
.LBB30_4:                               @   Parent Loop BB30_2 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	mov	r1, r7
	ldr	r0, [r1, r5]!
	add	r1, r1, #8
	cmp	r1, r0
	beq	.LBB30_3
@ %bb.5:                                @   in Loop: Header=BB30_4 Depth=2
	bl	_ZdlPv
	b	.LBB30_3
.LBB30_6:
	ldr	r1, [r8, #12]
.LBB30_7:
	ldr	r6, [r8]
	cmp	r1, r0
	beq	.LBB30_18
@ %bb.8:
	ldr	r5, [r8, #8]
	b	.LBB30_10
.LBB30_9:                               @   in Loop: Header=BB30_10 Depth=1
	add	r6, r6, #16
.LBB30_10:                              @ =>This Inner Loop Header: Depth=1
	cmp	r6, r5
	beq	.LBB30_13
@ %bb.11:                               @   in Loop: Header=BB30_10 Depth=1
	ldr	r0, [r6], #8
	cmp	r0, r6
	beq	.LBB30_9
@ %bb.12:                               @   in Loop: Header=BB30_10 Depth=1
	bl	_ZdlPv
	b	.LBB30_9
.LBB30_13:
	ldrd	r4, r5, [r4]
	b	.LBB30_15
.LBB30_14:                              @   in Loop: Header=BB30_15 Depth=1
	add	r5, r5, #16
.LBB30_15:                              @ =>This Inner Loop Header: Depth=1
	cmp	r5, r4
	beq	.LBB30_23
@ %bb.16:                               @   in Loop: Header=BB30_15 Depth=1
	ldr	r0, [r5], #8
	cmp	r0, r5
	beq	.LBB30_14
@ %bb.17:                               @   in Loop: Header=BB30_15 Depth=1
	bl	_ZdlPv
	b	.LBB30_14
.LBB30_18:
	ldr	r4, [r4]
	b	.LBB30_20
.LBB30_19:                              @   in Loop: Header=BB30_20 Depth=1
	add	r6, r6, #16
.LBB30_20:                              @ =>This Inner Loop Header: Depth=1
	cmp	r6, r4
	beq	.LBB30_23
@ %bb.21:                               @   in Loop: Header=BB30_20 Depth=1
	ldr	r0, [r6], #8
	cmp	r0, r6
	beq	.LBB30_19
@ %bb.22:                               @   in Loop: Header=BB30_20 Depth=1
	bl	_ZdlPv
	b	.LBB30_19
.LBB30_23:
	pop	{r4, r5, r6, r7, r8, pc}
.Lfunc_end30:
	.size	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_, .Lfunc_end30-_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_destroy_data_auxESt15_Deque_iteratorIS5_RS5_PS5_ESB_
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt6thread6_StateD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end31:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev, .Lfunc_end31-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv:
.Lfunc_begin13:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#24
	sub	sp, sp, #24
	mov	r5, sp
	add	r6, r5, #8
	mov	r4, r0
	mov	r0, #0
	strb	r0, [sp, #8]
	str	r0, [sp, #4]
	str	r6, [sp]
.LBB32_1:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r4, #4]
.Ltmp307:
	mov	r1, r5
	bl	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_
.Ltmp308:
@ %bb.2:                                @   in Loop: Header=BB32_1 Depth=1
	cmp	r0, #0
	beq	.LBB32_4
@ %bb.3:                                @   in Loop: Header=BB32_1 Depth=1
	ldr	r0, [r4, #8]
	ldr	r2, [sp, #4]
	ldr	r1, [r0]
	add	r1, r1, r2
	str	r1, [r0]
	b	.LBB32_1
.LBB32_4:
	ldr	r0, [sp]
	cmp	r0, r6
	beq	.LBB32_6
@ %bb.5:
	bl	_ZdlPv
.LBB32_6:
	add	sp, sp, #24
	pop	{r4, r5, r6, pc}
.LBB32_7:
.Ltmp309:
	ldr	r0, [sp]
	cmp	r0, r6
	beq	.LBB32_9
@ %bb.8:
	bl	_ZdlPv
.LBB32_9:
	bl	__cxa_end_cleanup
.Lfunc_end32:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv, .Lfunc_end32-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table32:
.Lexception13:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end13-.Lcst_begin13
.Lcst_begin13:
	.uleb128 .Ltmp307-.Lfunc_begin13        @ >> Call Site 1 <<
	.uleb128 .Ltmp308-.Ltmp307              @   Call between .Ltmp307 and .Ltmp308
	.uleb128 .Ltmp309-.Lfunc_begin13        @     jumps to .Ltmp309
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp308-.Lfunc_begin13        @ >> Call Site 2 <<
	.uleb128 .Lfunc_end32-.Ltmp308          @   Call between .Ltmp308 and .Lfunc_end32
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end13:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_,"axG",%progbits,_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_,comdat
	.weak	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_ @ -- Begin function _ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_
	.p2align	2
	.type	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_,%function
	.code	32                              @ @_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_
_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_:
.Lfunc_begin14:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r8, r1
	mov	r4, r0
	str	r0, [sp]
	bl	pthread_mutex_lock
	cmp	r0, #0
	bne	.LBB33_32
@ %bb.1:
	ldr	r5, [r4, #128]
	mov	r0, #1
	ldr	r7, [r4, #144]
	strb	r0, [sp, #4]
	cmp	r7, r5
	ldrbeq	r0, [r4, #160]
	cmpeq	r0, #0
	bne	.LBB33_5
@ %bb.2:
	add	r6, r4, #24
	mov	r9, sp
.LBB33_3:                               @ =>This Inner Loop Header: Depth=1
.Ltmp310:
	mov	r0, r6
	mov	r1, r9
	bl	_ZNSt18condition_variable4waitERSt11unique_lockISt5mutexE
.Ltmp311:
@ %bb.4:                                @   in Loop: Header=BB33_3 Depth=1
	ldr	r5, [r4, #128]
	ldr	r7, [r4, #144]
	cmp	r7, r5
	ldrbeq	r0, [r4, #160]
	cmpeq	r0, #0
	beq	.LBB33_3
.LBB33_5:
	cmp	r7, r5
	beq	.LBB33_28
@ %bb.6:
	mov	r1, r8
	mov	r2, r5
	ldr	r0, [r1], #8
	cmp	r0, r1
	beq	.LBB33_10
@ %bb.7:
	ldr	r1, [r2], #8
	cmp	r1, r2
	beq	.LBB33_14
@ %bb.8:
	str	r1, [r8]
	cmp	r0, #0
	ldr	r1, [r5, #4]
	str	r1, [r8, #4]
	ldr	r1, [r8, #8]
	ldr	r3, [r5, #8]
	str	r3, [r8, #8]
	beq	.LBB33_12
@ %bb.9:
	str	r1, [r5, #8]
	mov	r2, r0
	str	r0, [r5]
	b	.LBB33_20
.LBB33_10:
	ldr	r1, [r2], #8
	cmp	r1, r2
	beq	.LBB33_13
@ %bb.11:
	str	r1, [r8]
	ldr	r1, [r5, #4]
	str	r1, [r8, #4]
	ldr	r1, [r5, #8]
	str	r1, [r0]
.LBB33_12:
	str	r2, [r5]
	b	.LBB33_20
.LBB33_13:
	mov	r1, r2
.LBB33_14:
	cmp	r5, r8
	beq	.LBB33_31
@ %bb.15:
	ldr	r2, [r5, #4]
	cmp	r2, #0
	beq	.LBB33_19
@ %bb.16:
	cmp	r2, #1
	bne	.LBB33_18
@ %bb.17:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB33_19
.LBB33_18:
	bl	memcpy
.LBB33_19:
	ldr	r0, [r5, #4]
	mov	r2, #0
	ldr	r1, [r8]
	str	r0, [r8, #4]
	strb	r2, [r1, r0]
	ldr	r2, [r5]
.LBB33_20:
	mov	r0, #0
	str	r0, [r5, #4]
	strb	r0, [r2]
	ldr	r1, [r4, #128]
	ldr	r3, [r4, #136]
	mov	r2, r1
	sub	r3, r3, #24
	ldr	r0, [r2], #8
	cmp	r1, r3
	beq	.LBB33_24
@ %bb.21:
	cmp	r0, r2
	beq	.LBB33_23
@ %bb.22:
	bl	_ZdlPv
	ldr	r1, [r4, #128]
.LBB33_23:
	add	r0, r1, #24
	b	.LBB33_27
.LBB33_24:
	cmp	r0, r2
	beq	.LBB33_26
@ %bb.25:
	bl	_ZdlPv
.LBB33_26:
	ldr	r0, [r4, #132]
	bl	_ZdlPv
	ldr	r0, [r4, #140]
	add	r1, r0, #4
	str	r1, [r4, #140]
	ldr	r0, [r0, #4]
	str	r0, [r4, #132]
	add	r1, r0, #504
	str	r1, [r4, #136]
.LBB33_27:
	str	r0, [r4, #128]
	add	r0, r4, #72
	bl	_ZNSt18condition_variable10notify_oneEv
.LBB33_28:
	ldrb	r0, [sp, #4]
	cmp	r0, #0
	ldrne	r0, [sp]
	cmpne	r0, #0
	beq	.LBB33_30
@ %bb.29:
	bl	pthread_mutex_unlock
.LBB33_30:
	subs	r0, r7, r5
	movwne	r0, #1
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB33_31:
	mov	r2, r1
	b	.LBB33_20
.LBB33_32:
	bl	_ZSt20__throw_system_errori
.LBB33_33:
.Ltmp312:
	ldrb	r0, [sp, #4]
	cmp	r0, #0
	ldrne	r0, [sp]
	cmpne	r0, #0
	bne	.LBB33_35
@ %bb.34:
	bl	__cxa_end_cleanup
.LBB33_35:
	bl	pthread_mutex_unlock
	bl	__cxa_end_cleanup
.Lfunc_end33:
	.size	_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_, .Lfunc_end33-_ZN7ChannelINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4takeERS5_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table33:
.Lexception14:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end14-.Lcst_begin14
.Lcst_begin14:
	.uleb128 .Ltmp310-.Lfunc_begin14        @ >> Call Site 1 <<
	.uleb128 .Ltmp311-.Ltmp310              @   Call between .Ltmp310 and .Ltmp311
	.uleb128 .Ltmp312-.Lfunc_begin14        @     jumps to .Ltmp312
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp311-.Lfunc_begin14        @ >> Call Site 2 <<
	.uleb128 .Lfunc_end33-.Ltmp311          @   Call between .Ltmp311 and .Lfunc_end33
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end14:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_,"axG",%progbits,_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_,comdat
	.weak	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_ @ -- Begin function _ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_
	.p2align	2
	.type	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_,%function
	.code	32                              @ @_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_
_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	add	r7, r0, #16
	ldr	r6, [r0, #36]
	mov	r5, r1
	mov	r4, r0
	ldm	r7, {r1, r2, r3, r7}
	cmp	r6, #0
	sub	r2, r6, r2
	ldr	lr, [r0, #8]
	mvn	r12, #0
	asr	r0, r2, #2
	addne	r0, r12, r2, asr #2
	sub	r2, r3, r7
	movw	r3, #43691
	mov	r7, #21
	asr	r2, r2, #3
	movt	r3, #43690
	mul	r2, r2, r3
	sub	r1, r1, lr
	asr	r1, r1, #3
	mla	r0, r0, r7, r2
	mla	r0, r1, r3, r0
	movw	r1, #43690
	movt	r1, #2730
	cmp	r0, r1
	beq	.LBB34_7
@ %bb.1:
	ldrd	r0, r1, [r4]
	sub	r0, r6, r0
	sub	r0, r1, r0, asr #2
	cmp	r0, #1
	bhi	.LBB34_3
@ %bb.2:
	mov	r0, r4
	mov	r1, #1
	mov	r2, #0
	bl	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEjb
	ldr	r6, [r4, #36]
.LBB34_3:
	mov	r0, #504
	bl	_Znwj
	str	r0, [r6, #4]
	mov	r7, r5
	ldr	r6, [r4, #24]
	add	r0, r6, #8
	str	r0, [r6]
	ldr	r1, [r7], #8
	cmp	r1, r7
	beq	.LBB34_5
@ %bb.4:
	str	r1, [r6]
	ldr	r0, [r7]
	str	r0, [r6, #8]
	b	.LBB34_6
.LBB34_5:
	ldr	r2, [r5, #4]
	add	r2, r2, #1
	bl	memcpy
.LBB34_6:
	ldr	r0, [r5, #4]
	str	r0, [r6, #4]
	mov	r0, #0
	strb	r0, [r5, #8]
	ldr	r1, [r4, #36]
	str	r7, [r5]
	add	r2, r1, #4
	str	r2, [r4, #36]
	str	r0, [r5, #4]
	ldr	r0, [r1, #4]
	str	r0, [r4, #28]
	str	r0, [r4, #24]
	add	r0, r0, #504
	str	r0, [r4, #32]
	pop	{r4, r5, r6, r7, r11, pc}
.LBB34_7:
	ldr	r0, .LCPI34_0
.LPC34_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.8:
.LCPI34_0:
	.long	.L.str.16-(.LPC34_0+8)
.Lfunc_end34:
	.size	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_, .Lfunc_end34-_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE16_M_push_back_auxIJS5_EEEvDpOT_
	.fnend
                                        @ -- End function
	.section	.text._ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEjb,"axG",%progbits,_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEjb,comdat
	.weak	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEjb @ -- Begin function _ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEjb
	.p2align	2
	.type	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEjb,%function
	.code	32                              @ @_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEjb
_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEjb:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	mov	r4, r0
	ldr	r3, [r0, #4]
	ldr	r6, [r0, #20]
	ldr	r0, [r0, #36]
	sub	r7, r0, r6
	mov	r0, #1
	add	r8, r0, r7, asr #2
	add	r0, r8, r1
	cmp	r3, r0, lsl #1
	bls	.LBB35_4
@ %bb.1:
	cmp	r2, #0
	sub	r0, r3, r0
	moveq	r1, r2
	mvn	r2, #2
	and	r0, r2, r0, lsl #1
	ldr	r2, [r4]
	add	r0, r2, r0
	add	r2, r7, #4
	add	r5, r0, r1, lsl #2
	cmp	r5, r6
	bhs	.LBB35_8
@ %bb.2:
	cmp	r2, #5
	blt	.LBB35_15
@ %bb.3:
	mov	r0, r5
	b	.LBB35_10
.LBB35_4:
	cmp	r3, r1
	mov	r5, r1
	movhi	r5, r3
	add	r3, r3, r5
	add	r9, r3, #2
	cmp	r9, #536870912
	bhs	.LBB35_12
@ %bb.5:
	sub	r0, r9, r0
	cmp	r2, #0
	moveq	r1, r2
	mvn	r2, #2
	and	r11, r2, r0, lsl #1
	lsl	r0, r9, #2
	mov	r5, r1
	bl	_Znwj
	mov	r10, r0
	add	r0, r0, r11
	add	r2, r7, #4
	add	r5, r0, r5, lsl #2
	cmp	r2, #5
	blt	.LBB35_14
@ %bb.6:
	mov	r0, r5
	mov	r1, r6
	bl	memmove
.LBB35_7:
	ldr	r0, [r4]
	bl	_ZdlPv
	str	r10, [r4]
	str	r9, [r4, #4]
	b	.LBB35_11
.LBB35_8:
	asr	r0, r2, #2
	cmp	r0, #2
	blt	.LBB35_16
@ %bb.9:
	add	r1, r5, r8, lsl #2
	sub	r0, r1, r0, lsl #2
.LBB35_10:
	mov	r1, r6
	bl	memmove
.LBB35_11:
	str	r5, [r4, #20]
	ldr	r0, [r5], r8, lsl #2
	str	r0, [r4, #12]
	sub	r1, r5, #4
	add	r0, r0, #504
	str	r1, [r4, #36]
	str	r0, [r4, #16]
	ldr	r0, [r5, #-4]
	str	r0, [r4, #28]
	add	r0, r0, #504
	str	r0, [r4, #32]
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB35_12:
	cmp	r9, #1073741824
	blo	.LBB35_17
@ %bb.13:
	bl	_ZSt28__throw_bad_array_new_lengthv
.LBB35_14:
	cmp	r2, #4
	ldreq	r0, [r6]
	streq	r0, [r5]
	b	.LBB35_7
.LBB35_15:
	cmp	r2, #4
	ldreq	r0, [r6]
	streq	r0, [r5]
	b	.LBB35_11
.LBB35_16:
	cmp	r2, #4
	ldreq	r0, [r6]
	streq	r0, [r5, r7]
	b	.LBB35_11
.LBB35_17:
	bl	_ZSt17__throw_bad_allocv
.Lfunc_end35:
	.size	_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEjb, .Lfunc_end35-_ZNSt5dequeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_reallocate_mapEjb
	.fnend
                                        @ -- End function
	.section	.text._ZSteqRKSt10error_codeRKSt15error_condition,"axG",%progbits,_ZSteqRKSt10error_codeRKSt15error_condition,comdat
	.weak	_ZSteqRKSt10error_codeRKSt15error_condition @ -- Begin function _ZSteqRKSt10error_codeRKSt15error_condition
	.p2align	2
	.type	_ZSteqRKSt10error_codeRKSt15error_condition,%function
	.code	32                              @ @_ZSteqRKSt10error_codeRKSt15error_condition
_ZSteqRKSt10error_codeRKSt15error_condition:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	ldrd	r2, r3, [r0]
	mov	r6, r0
	ldr	r0, [r3]
	mov	r5, r1
	mov	r1, r2
	mov	r2, r5
	ldr	r4, [r0, #24]
	mov	r0, r3
	blx	r4
	cmp	r0, #0
	beq	.LBB36_2
@ %bb.1:
	mov	r0, #1
	pop	{r4, r5, r6, pc}
.LBB36_2:
	ldrd	r2, r3, [r5]
	mov	r1, r6
	ldr	r0, [r3]
	ldr	r12, [r0, #28]
	mov	r0, r3
	pop	{r4, r5, r6, lr}
	bx	r12
.Lfunc_end36:
	.size	_ZSteqRKSt10error_codeRKSt15error_condition, .Lfunc_end36-_ZSteqRKSt10error_codeRKSt15error_condition
	.cantunwind
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end37:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end37-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv:
	.fnstart
@ %bb.0:
	add	r0, r0, #12
	b	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev
.Lfunc_end38:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end38-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end39:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end39-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	add	r4, r0, #12
	ldr	r0, .LCPI40_0
.LPC40_0:
	add	r0, pc, r0
	cmp	r1, r0
	beq	.LBB40_4
@ %bb.1:
	ldr	r2, [r1, #4]
	ldr	r0, .LCPI40_1
.LPC40_1:
	add	r0, pc, r0
	cmp	r2, r0
	beq	.LBB40_4
@ %bb.2:
	ldrb	r1, [r2]
	mov	r0, #0
	cmp	r1, #42
	popeq	{r4, pc}
.LBB40_3:
	ldr	r1, .LCPI40_2
	mov	r0, r2
.LPC40_2:
	add	r1, pc, r1
	bl	strcmp
	mov	r1, r0
	mov	r0, #0
	cmp	r1, #0
	moveq	r0, r4
	pop	{r4, pc}
.LBB40_4:
	mov	r0, r4
	pop	{r4, pc}
	.p2align	2
@ %bb.5:
.LCPI40_0:
	.long	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag-(.LPC40_0+8)
.LCPI40_1:
	.long	_ZTSSt19_Sp_make_shared_tag-(.LPC40_1+8)
.LCPI40_2:
	.long	_ZTSSt19_Sp_make_shared_tag-(.LPC40_2+8)
.Lfunc_end40:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end40-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv
	.type	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv,%function
	.code	32                              @ @"_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv"
_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv:
.Lfunc_begin15:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#24
	sub	sp, sp, #24
	mov	r4, r0
	ldr	r0, .LCPI41_0
	add	r7, r4, #28
.LPC41_0:
	add	r0, pc, r0
	str	r0, [sp, #20]
	ldr	r0, .LCPI41_1
	str	r7, [sp, #8]
.LPC41_1:
	add	r0, pc, r0
	str	r0, [sp, #16]
	add	r0, r4, #32
	str	r0, [sp, #12]
.Ltmp313:
	add	r1, sp, #8
	mov	r0, r4
	mov	r2, #0
	bl	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Ltmp314:
@ %bb.1:
	ldr	r3, [sp, #16]
	cmp	r3, #0
	beq	.LBB41_3
@ %bb.2:
.Ltmp334:
	add	r0, sp, #8
	mov	r2, #3
	mov	r1, r0
	blx	r3
.Ltmp335:
.LBB41_3:
	add	sp, sp, #24
	pop	{r4, r5, r6, r7, r11, pc}
.LBB41_4:
.Ltmp336:
	bl	__clang_call_terminate
.LBB41_5:
.Ltmp315:
	ldr	r3, [sp, #16]
	mov	r6, r1
	mov	r5, r0
	cmp	r3, #0
	beq	.LBB41_7
@ %bb.6:
.Ltmp316:
	add	r0, sp, #8
	mov	r2, #3
	mov	r1, r0
	blx	r3
.Ltmp317:
.LBB41_7:
	cmp	r6, #1
	bne	.LBB41_23
@ %bb.8:
	mov	r0, r5
	bl	__cxa_begin_catch
	ldr	r0, [r7]
	cmp	r0, #0
	beq	.LBB41_13
@ %bb.9:
	mov	r1, #0
	str	r0, [sp, #4]
	str	r1, [r4, #28]
.Ltmp319:
	add	r1, sp, #4
	mov	r0, r4
	bl	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
.Ltmp320:
@ %bb.10:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB41_12
@ %bb.11:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp325:
	blx	r1
.Ltmp326:
.LBB41_12:
	mov	r0, #0
	str	r0, [sp, #4]
.LBB41_13:
.Ltmp328:
	bl	__cxa_rethrow
.Ltmp329:
@ %bb.14:
.LBB41_15:
.Ltmp327:
	bl	__clang_call_terminate
.LBB41_16:
.Ltmp321:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB41_18
@ %bb.17:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp322:
	blx	r1
.Ltmp323:
.LBB41_18:
	mov	r0, #0
	str	r0, [sp, #4]
	b	.LBB41_22
.LBB41_19:
.Ltmp324:
	bl	__clang_call_terminate
.LBB41_20:
.Ltmp318:
	bl	__clang_call_terminate
.LBB41_21:
.Ltmp330:
.LBB41_22:
.Ltmp331:
	bl	__cxa_end_catch
.Ltmp332:
.LBB41_23:
	bl	__cxa_end_cleanup
.LBB41_24:
.Ltmp333:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.25:
.LCPI41_0:
	.long	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data-(.LPC41_0+8)
.LCPI41_1:
	.long	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation-(.LPC41_1+8)
.Lfunc_end41:
	.size	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv, .Lfunc_end41-_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table41:
.Lexception15:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase10-.Lttbaseref10
.Lttbaseref10:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end15-.Lcst_begin15
.Lcst_begin15:
	.uleb128 .Ltmp313-.Lfunc_begin15        @ >> Call Site 1 <<
	.uleb128 .Ltmp314-.Ltmp313              @   Call between .Ltmp313 and .Ltmp314
	.uleb128 .Ltmp315-.Lfunc_begin15        @     jumps to .Ltmp315
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp334-.Lfunc_begin15        @ >> Call Site 2 <<
	.uleb128 .Ltmp335-.Ltmp334              @   Call between .Ltmp334 and .Ltmp335
	.uleb128 .Ltmp336-.Lfunc_begin15        @     jumps to .Ltmp336
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp316-.Lfunc_begin15        @ >> Call Site 3 <<
	.uleb128 .Ltmp317-.Ltmp316              @   Call between .Ltmp316 and .Ltmp317
	.uleb128 .Ltmp318-.Lfunc_begin15        @     jumps to .Ltmp318
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp317-.Lfunc_begin15        @ >> Call Site 4 <<
	.uleb128 .Ltmp319-.Ltmp317              @   Call between .Ltmp317 and .Ltmp319
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp319-.Lfunc_begin15        @ >> Call Site 5 <<
	.uleb128 .Ltmp320-.Ltmp319              @   Call between .Ltmp319 and .Ltmp320
	.uleb128 .Ltmp321-.Lfunc_begin15        @     jumps to .Ltmp321
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp325-.Lfunc_begin15        @ >> Call Site 6 <<
	.uleb128 .Ltmp326-.Ltmp325              @   Call between .Ltmp325 and .Ltmp326
	.uleb128 .Ltmp327-.Lfunc_begin15        @     jumps to .Ltmp327
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp328-.Lfunc_begin15        @ >> Call Site 7 <<
	.uleb128 .Ltmp329-.Ltmp328              @   Call between .Ltmp328 and .Ltmp329
	.uleb128 .Ltmp330-.Lfunc_begin15        @     jumps to .Ltmp330
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp322-.Lfunc_begin15        @ >> Call Site 8 <<
	.uleb128 .Ltmp323-.Ltmp322              @   Call between .Ltmp322 and .Ltmp323
	.uleb128 .Ltmp324-.Lfunc_begin15        @     jumps to .Ltmp324
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp331-.Lfunc_begin15        @ >> Call Site 9 <<
	.uleb128 .Ltmp332-.Ltmp331              @   Call between .Ltmp331 and .Ltmp332
	.uleb128 .Ltmp333-.Lfunc_begin15        @     jumps to .Ltmp333
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp332-.Lfunc_begin15        @ >> Call Site 10 <<
	.uleb128 .Lfunc_end41-.Ltmp332          @   Call between .Ltmp332 and .Lfunc_end41
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end15:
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
	.long	_ZTIN10__cxxabiv115__forced_unwindE(target2) @ TypeInfo 1
.Lttbase10:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev,"axG",%progbits,_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev,comdat
	.weak	_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev @ -- Begin function _ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev
	.p2align	2
	.type	_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev,%function
	.code	32                              @ @_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev
_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev:
.Lfunc_begin16:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r1, [r0]
	cmp	r1, #0
	beq	.LBB42_2
@ %bb.1:
	ldr	r2, [r1]
	ldr	r2, [r2]
.Ltmp337:
	mov	r4, r0
	mov	r0, r1
	blx	r2
	mov	r0, r4
.Ltmp338:
.LBB42_2:
	mov	r1, #0
	str	r1, [r0]
	pop	{r4, pc}
.LBB42_3:
.Ltmp339:
	bl	__clang_call_terminate
.Lfunc_end42:
	.size	_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev, .Lfunc_end42-_ZNSt10unique_ptrINSt13__future_base7_ResultIiEENS0_12_Result_base8_DeleterEED2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table42:
.Lexception16:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase11-.Lttbaseref11
.Lttbaseref11:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end16-.Lcst_begin16
.Lcst_begin16:
	.uleb128 .Ltmp337-.Lfunc_begin16        @ >> Call Site 1 <<
	.uleb128 .Ltmp338-.Ltmp337              @   Call between .Ltmp337 and .Ltmp338
	.uleb128 .Ltmp339-.Lfunc_begin16        @     jumps to .Ltmp339
	.byte	1                               @   On action: 1
.Lcst_end16:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase11:
	.p2align	2
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev
	.type	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev,%function
	.code	32                              @ @"_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev"
_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev:
.Lfunc_begin17:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r1, [r0, #20]!
	cmp	r1, #0
	beq	.LBB43_2
@ %bb.1:
.Ltmp340:
	bl	_ZNSt6thread4joinEv
.Ltmp341:
.LBB43_2:
	ldr	r0, [r4, #28]
	cmp	r0, #0
	beq	.LBB43_4
@ %bb.3:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp343:
	blx	r1
.Ltmp344:
.LBB43_4:
	mov	r0, #0
	str	r0, [r4, #28]
	ldr	r0, .LCPI43_0
.LPC43_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldr	r0, [r4, #20]
	cmp	r0, #0
	bne	.LBB43_8
@ %bb.5:
	ldr	r0, .LCPI43_1
.LPC43_1:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq	.LBB43_7
@ %bb.6:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp346:
	blx	r1
.Ltmp347:
.LBB43_7:
	mov	r0, #0
	str	r0, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.LBB43_8:
	bl	_ZSt9terminatev
.LBB43_9:
.Ltmp348:
	bl	__clang_call_terminate
.LBB43_10:
.Ltmp345:
	bl	__clang_call_terminate
.LBB43_11:
.Ltmp342:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.12:
.LCPI43_0:
	.long	_ZTVNSt13__future_base21_Async_state_commonV2E-(.LPC43_0+8)
.LCPI43_1:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC43_1+8)
.Lfunc_end43:
	.size	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev, .Lfunc_end43-_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table43:
.Lexception17:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase12-.Lttbaseref12
.Lttbaseref12:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end17-.Lcst_begin17
.Lcst_begin17:
	.uleb128 .Ltmp340-.Lfunc_begin17        @ >> Call Site 1 <<
	.uleb128 .Ltmp341-.Ltmp340              @   Call between .Ltmp340 and .Ltmp341
	.uleb128 .Ltmp342-.Lfunc_begin17        @     jumps to .Ltmp342
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp343-.Lfunc_begin17        @ >> Call Site 2 <<
	.uleb128 .Ltmp344-.Ltmp343              @   Call between .Ltmp343 and .Ltmp344
	.uleb128 .Ltmp345-.Lfunc_begin17        @     jumps to .Ltmp345
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp346-.Lfunc_begin17        @ >> Call Site 3 <<
	.uleb128 .Ltmp347-.Ltmp346              @   Call between .Ltmp346 and .Ltmp347
	.uleb128 .Ltmp348-.Lfunc_begin17        @     jumps to .Ltmp348
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp347-.Lfunc_begin17        @ >> Call Site 4 <<
	.uleb128 .Lfunc_end43-.Ltmp347          @   Call between .Ltmp347 and .Lfunc_end43
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end17:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase12:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev
	.type	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev,%function
	.code	32                              @ @"_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev"
_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end44:
	.size	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev, .Lfunc_end44-_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv,"axG",%progbits,_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv,comdat
	.weak	_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv @ -- Begin function _ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv
	.p2align	2
	.type	_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv,%function
	.code	32                              @ @_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv
_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv:
.Lfunc_begin18:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#24
	sub	sp, sp, #24
	mov	r5, #0
	mov	r1, r0
	str	r5, [sp, #12]
	ldr	r0, .LCPI45_2
.LPC45_2:
	ldr	r0, [pc, r0]
	str	r0, [sp, #8]
	add	r0, r1, #20
	str	r0, [sp, #4]
	add	r0, sp, #4
	str	r0, [sp, #20]
	add	r0, sp, #8
	str	r0, [sp, #16]
	ldr	r0, .LCPI45_0
	ldr	r3, .LCPI45_3
.LPC45_0:
	ldr	r2, [pc, r0]
.LPC45_3:
	add	r3, pc, r3
	bl	__aeabi_read_tp
	mov	r6, r0
	mov	r4, r0
	ldr	r0, .LCPI45_1
	str	r3, [r6, r2]!
	add	r2, sp, #16
.LPC45_1:
	ldr	r0, [pc, r0]
	str	r2, [r4, r0]!
.Ltmp349:
	add	r0, r1, #24
	ldr	r1, .LCPI45_4
.LPC45_4:
	ldr	r1, [pc, r1]
	bl	pthread_once
.Ltmp350:
@ %bb.1:
	cmp	r0, #0
	moveq	r0, #0
	streq	r0, [r4]
	streq	r0, [r6]
	addeq	sp, sp, #24
	popeq	{r4, r5, r6, pc}
.LBB45_2:
.Ltmp351:
	bl	_ZSt20__throw_system_errori
.Ltmp352:
@ %bb.3:
.LBB45_4:
.Ltmp353:
	str	r5, [r4]
	str	r5, [r6]
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.5:
.LCPI45_0:
.Ltmp472:
	.long	_ZSt11__once_call(GOTTPOFF)-((.LPC45_0+8)-.Ltmp472)
.LCPI45_1:
.Ltmp473:
	.long	_ZSt15__once_callable(GOTTPOFF)-((.LPC45_1+8)-.Ltmp473)
.LCPI45_2:
.Ltmp474:
	.long	_ZNSt6thread4joinEv(GOT_PREL)-((.LPC45_2+8)-.Ltmp474)
.LCPI45_3:
	.long	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv-(.LPC45_3+8)
.LCPI45_4:
.Ltmp475:
	.long	__once_proxy(GOT_PREL)-((.LPC45_4+8)-.Ltmp475)
.Lfunc_end45:
	.size	_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv, .Lfunc_end45-_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table45:
.Lexception18:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end18-.Lcst_begin18
.Lcst_begin18:
	.uleb128 .Lfunc_begin18-.Lfunc_begin18  @ >> Call Site 1 <<
	.uleb128 .Ltmp349-.Lfunc_begin18        @   Call between .Lfunc_begin18 and .Ltmp349
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp349-.Lfunc_begin18        @ >> Call Site 2 <<
	.uleb128 .Ltmp352-.Ltmp349              @   Call between .Ltmp349 and .Ltmp352
	.uleb128 .Ltmp353-.Lfunc_begin18        @     jumps to .Ltmp353
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp352-.Lfunc_begin18        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end45-.Ltmp352          @   Call between .Ltmp352 and .Lfunc_end45
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end18:
	.p2align	2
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
.Lfunc_end46:
	.size	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv, .Lfunc_end46-_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base21_Async_state_commonV2D2Ev,"axG",%progbits,_ZNSt13__future_base21_Async_state_commonV2D2Ev,comdat
	.weak	_ZNSt13__future_base21_Async_state_commonV2D2Ev @ -- Begin function _ZNSt13__future_base21_Async_state_commonV2D2Ev
	.p2align	2
	.type	_ZNSt13__future_base21_Async_state_commonV2D2Ev,%function
	.code	32                              @ @_ZNSt13__future_base21_Async_state_commonV2D2Ev
_ZNSt13__future_base21_Async_state_commonV2D2Ev:
.Lfunc_begin19:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r1, .LCPI47_0
.LPC47_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	ldr	r1, [r0, #20]
	cmp	r1, #0
	bne	.LBB47_4
@ %bb.1:
	ldr	r1, .LCPI47_1
.LPC47_1:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	ldr	r1, [r0, #4]
	cmp	r1, #0
	beq	.LBB47_3
@ %bb.2:
	ldr	r2, [r1]
	ldr	r2, [r2]
.Ltmp354:
	mov	r4, r0
	mov	r0, r1
	blx	r2
	mov	r0, r4
.Ltmp355:
.LBB47_3:
	mov	r1, #0
	str	r1, [r0, #4]
	pop	{r4, pc}
.LBB47_4:
	bl	_ZSt9terminatev
.LBB47_5:
.Ltmp356:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.6:
.LCPI47_0:
	.long	_ZTVNSt13__future_base21_Async_state_commonV2E-(.LPC47_0+8)
.LCPI47_1:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC47_1+8)
.Lfunc_end47:
	.size	_ZNSt13__future_base21_Async_state_commonV2D2Ev, .Lfunc_end47-_ZNSt13__future_base21_Async_state_commonV2D2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table47:
.Lexception19:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase13-.Lttbaseref13
.Lttbaseref13:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end19-.Lcst_begin19
.Lcst_begin19:
	.uleb128 .Ltmp354-.Lfunc_begin19        @ >> Call Site 1 <<
	.uleb128 .Ltmp355-.Ltmp354              @   Call between .Ltmp354 and .Ltmp355
	.uleb128 .Ltmp356-.Lfunc_begin19        @     jumps to .Ltmp356
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp355-.Lfunc_begin19        @ >> Call Site 2 <<
	.uleb128 .Lfunc_end47-.Ltmp355          @   Call between .Ltmp355 and .Lfunc_end47
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end19:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase13:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base21_Async_state_commonV2D0Ev,"axG",%progbits,_ZNSt13__future_base21_Async_state_commonV2D0Ev,comdat
	.weak	_ZNSt13__future_base21_Async_state_commonV2D0Ev @ -- Begin function _ZNSt13__future_base21_Async_state_commonV2D0Ev
	.p2align	2
	.type	_ZNSt13__future_base21_Async_state_commonV2D0Ev,%function
	.code	32                              @ @_ZNSt13__future_base21_Async_state_commonV2D0Ev
_ZNSt13__future_base21_Async_state_commonV2D0Ev:
.Lfunc_begin20:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r1, .LCPI48_0
.LPC48_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	ldr	r1, [r0, #20]
	cmp	r1, #0
	bne	.LBB48_4
@ %bb.1:
	ldr	r1, .LCPI48_1
.LPC48_1:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	ldr	r1, [r0, #4]
	cmp	r1, #0
	beq	.LBB48_3
@ %bb.2:
	ldr	r2, [r1]
	ldr	r2, [r2]
.Ltmp357:
	mov	r4, r0
	mov	r0, r1
	blx	r2
	mov	r0, r4
.Ltmp358:
.LBB48_3:
	pop	{r4, lr}
	b	_ZdlPv
.LBB48_4:
	bl	_ZSt9terminatev
.LBB48_5:
.Ltmp359:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.6:
.LCPI48_0:
	.long	_ZTVNSt13__future_base21_Async_state_commonV2E-(.LPC48_0+8)
.LCPI48_1:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC48_1+8)
.Lfunc_end48:
	.size	_ZNSt13__future_base21_Async_state_commonV2D0Ev, .Lfunc_end48-_ZNSt13__future_base21_Async_state_commonV2D0Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table48:
.Lexception20:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase14-.Lttbaseref14
.Lttbaseref14:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end20-.Lcst_begin20
.Lcst_begin20:
	.uleb128 .Ltmp357-.Lfunc_begin20        @ >> Call Site 1 <<
	.uleb128 .Ltmp358-.Ltmp357              @   Call between .Ltmp357 and .Ltmp358
	.uleb128 .Ltmp359-.Lfunc_begin20        @     jumps to .Ltmp359
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp358-.Lfunc_begin20        @ >> Call Site 2 <<
	.uleb128 .Lfunc_end48-.Ltmp358          @   Call between .Ltmp358 and .Lfunc_end48
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end20:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase14:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base13_State_baseV2D2Ev,"axG",%progbits,_ZNSt13__future_base13_State_baseV2D2Ev,comdat
	.weak	_ZNSt13__future_base13_State_baseV2D2Ev @ -- Begin function _ZNSt13__future_base13_State_baseV2D2Ev
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV2D2Ev,%function
	.code	32                              @ @_ZNSt13__future_base13_State_baseV2D2Ev
_ZNSt13__future_base13_State_baseV2D2Ev:
.Lfunc_begin21:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r1, .LCPI49_0
.LPC49_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	ldr	r1, [r0, #4]
	cmp	r1, #0
	beq	.LBB49_2
@ %bb.1:
	ldr	r2, [r1]
	ldr	r2, [r2]
.Ltmp360:
	mov	r4, r0
	mov	r0, r1
	blx	r2
	mov	r0, r4
.Ltmp361:
.LBB49_2:
	mov	r1, #0
	str	r1, [r0, #4]
	pop	{r4, pc}
.LBB49_3:
.Ltmp362:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.4:
.LCPI49_0:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC49_0+8)
.Lfunc_end49:
	.size	_ZNSt13__future_base13_State_baseV2D2Ev, .Lfunc_end49-_ZNSt13__future_base13_State_baseV2D2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table49:
.Lexception21:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase15-.Lttbaseref15
.Lttbaseref15:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end21-.Lcst_begin21
.Lcst_begin21:
	.uleb128 .Ltmp360-.Lfunc_begin21        @ >> Call Site 1 <<
	.uleb128 .Ltmp361-.Ltmp360              @   Call between .Ltmp360 and .Ltmp361
	.uleb128 .Ltmp362-.Lfunc_begin21        @     jumps to .Ltmp362
	.byte	1                               @   On action: 1
.Lcst_end21:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase15:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base13_State_baseV2D0Ev,"axG",%progbits,_ZNSt13__future_base13_State_baseV2D0Ev,comdat
	.weak	_ZNSt13__future_base13_State_baseV2D0Ev @ -- Begin function _ZNSt13__future_base13_State_baseV2D0Ev
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV2D0Ev,%function
	.code	32                              @ @_ZNSt13__future_base13_State_baseV2D0Ev
_ZNSt13__future_base13_State_baseV2D0Ev:
.Lfunc_begin22:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r1, .LCPI50_0
.LPC50_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	ldr	r1, [r0, #4]
	cmp	r1, #0
	beq	.LBB50_2
@ %bb.1:
	ldr	r2, [r1]
	ldr	r2, [r2]
.Ltmp363:
	mov	r4, r0
	mov	r0, r1
	blx	r2
	mov	r0, r4
.Ltmp364:
.LBB50_2:
	pop	{r4, lr}
	b	_ZdlPv
.LBB50_3:
.Ltmp365:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.4:
.LCPI50_0:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC50_0+8)
.Lfunc_end50:
	.size	_ZNSt13__future_base13_State_baseV2D0Ev, .Lfunc_end50-_ZNSt13__future_base13_State_baseV2D0Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table50:
.Lexception22:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase16-.Lttbaseref16
.Lttbaseref16:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end22-.Lcst_begin22
.Lcst_begin22:
	.uleb128 .Ltmp363-.Lfunc_begin22        @ >> Call Site 1 <<
	.uleb128 .Ltmp364-.Ltmp363              @   Call between .Ltmp363 and .Ltmp364
	.uleb128 .Ltmp365-.Lfunc_begin22        @     jumps to .Ltmp365
	.byte	1                               @   On action: 1
.Lcst_end22:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase16:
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
.Lfunc_end51:
	.size	_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv, .Lfunc_end51-_ZNSt13__future_base13_State_baseV217_M_complete_asyncEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base7_ResultIiE10_M_destroyEv,"axG",%progbits,_ZNSt13__future_base7_ResultIiE10_M_destroyEv,comdat
	.weak	_ZNSt13__future_base7_ResultIiE10_M_destroyEv @ -- Begin function _ZNSt13__future_base7_ResultIiE10_M_destroyEv
	.p2align	2
	.type	_ZNSt13__future_base7_ResultIiE10_M_destroyEv,%function
	.code	32                              @ @_ZNSt13__future_base7_ResultIiE10_M_destroyEv
_ZNSt13__future_base7_ResultIiE10_M_destroyEv:
	.fnstart
@ %bb.0:
	ldr	r1, [r0]
	ldr	r1, [r1, #8]
	bx	r1
.Lfunc_end52:
	.size	_ZNSt13__future_base7_ResultIiE10_M_destroyEv, .Lfunc_end52-_ZNSt13__future_base7_ResultIiE10_M_destroyEv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base7_ResultIiED2Ev,"axG",%progbits,_ZNSt13__future_base7_ResultIiED2Ev,comdat
	.weak	_ZNSt13__future_base7_ResultIiED2Ev @ -- Begin function _ZNSt13__future_base7_ResultIiED2Ev
	.p2align	2
	.type	_ZNSt13__future_base7_ResultIiED2Ev,%function
	.code	32                              @ @_ZNSt13__future_base7_ResultIiED2Ev
_ZNSt13__future_base7_ResultIiED2Ev:
	.fnstart
@ %bb.0:
	ldr	r1, .LCPI53_0
.LPC53_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	b	_ZNSt13__future_base12_Result_baseD2Ev
	.p2align	2
@ %bb.1:
.LCPI53_0:
	.long	_ZTVNSt13__future_base7_ResultIiEE-(.LPC53_0+8)
.Lfunc_end53:
	.size	_ZNSt13__future_base7_ResultIiED2Ev, .Lfunc_end53-_ZNSt13__future_base7_ResultIiED2Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base7_ResultIiED0Ev,"axG",%progbits,_ZNSt13__future_base7_ResultIiED0Ev,comdat
	.weak	_ZNSt13__future_base7_ResultIiED0Ev @ -- Begin function _ZNSt13__future_base7_ResultIiED0Ev
	.p2align	2
	.type	_ZNSt13__future_base7_ResultIiED0Ev,%function
	.code	32                              @ @_ZNSt13__future_base7_ResultIiED0Ev
_ZNSt13__future_base7_ResultIiED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r1, .LCPI54_0
.LPC54_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	bl	_ZNSt13__future_base12_Result_baseD2Ev
	pop	{r11, lr}
	b	_ZdlPv
	.p2align	2
@ %bb.1:
.LCPI54_0:
	.long	_ZTVNSt13__future_base7_ResultIiEE-(.LPC54_0+8)
.Lfunc_end54:
	.size	_ZNSt13__future_base7_ResultIiED0Ev, .Lfunc_end54-_ZNSt13__future_base7_ResultIiED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,"axG",%progbits,_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,comdat
	.weak	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb @ -- Begin function _ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb,%function
	.code	32                              @ @_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb:
.Lfunc_begin23:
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
	ldr	r0, .LCPI55_2
	stmib	sp, {r1, r5}
.LPC55_2:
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
	ldr	r0, .LCPI55_0
	ldr	r2, .LCPI55_3
.LPC55_0:
	ldr	r1, [pc, r0]
.LPC55_3:
	add	r2, pc, r2
	bl	__aeabi_read_tp
	mov	r4, r0
	mov	r6, r0
	ldr	r0, .LCPI55_1
	str	r2, [r4, r1]!
	add	r1, sp, #24
.LPC55_1:
	ldr	r0, [pc, r0]
	str	r1, [r6, r0]!
.Ltmp366:
	ldr	r1, .LCPI55_4
	add	r0, r5, #16
.LPC55_4:
	ldr	r1, [pc, r1]
	bl	pthread_once
.Ltmp367:
@ %bb.1:
	cmp	r0, #0
	bne	.LBB55_9
@ %bb.2:
	mov	r0, #0
	str	r0, [r6]
	str	r0, [r4]
	ldrb	r0, [sp, #23]
	cmp	r0, #0
	beq	.LBB55_7
@ %bb.3:
	add	r0, r5, #8
	mov	r1, #1
	dmb	ish
.LBB55_4:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r0]
	strex	r3, r1, [r0]
	cmp	r3, #0
	bne	.LBB55_4
@ %bb.5:
	cmn	r2, #1
	bgt	.LBB55_8
@ %bb.6:
	bl	_ZNSt28__atomic_futex_unsigned_base19_M_futex_notify_allEPj
	add	sp, sp, #40
	pop	{r4, r5, r6, r7, r8, pc}
.LBB55_7:
	cmp	r8, #0
	beq	.LBB55_11
.LBB55_8:
	add	sp, sp, #40
	pop	{r4, r5, r6, r7, r8, pc}
.LBB55_9:
.Ltmp368:
	bl	_ZSt20__throw_system_errori
.Ltmp369:
@ %bb.10:
.LBB55_11:
	mov	r0, #2
	bl	_ZSt20__throw_future_errori
.LBB55_12:
.Ltmp370:
	str	r7, [r6]
	str	r7, [r4]
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.13:
.LCPI55_0:
.Ltmp476:
	.long	_ZSt11__once_call(GOTTPOFF)-((.LPC55_0+8)-.Ltmp476)
.LCPI55_1:
.Ltmp477:
	.long	_ZSt15__once_callable(GOTTPOFF)-((.LPC55_1+8)-.Ltmp477)
.LCPI55_2:
	.long	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb-(.LPC55_2+8)
.LCPI55_3:
	.long	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv-(.LPC55_3+8)
.LCPI55_4:
.Ltmp478:
	.long	__once_proxy(GOT_PREL)-((.LPC55_4+8)-.Ltmp478)
.Lfunc_end55:
	.size	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb, .Lfunc_end55-_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table55:
.Lexception23:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end23-.Lcst_begin23
.Lcst_begin23:
	.uleb128 .Lfunc_begin23-.Lfunc_begin23  @ >> Call Site 1 <<
	.uleb128 .Ltmp366-.Lfunc_begin23        @   Call between .Lfunc_begin23 and .Ltmp366
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp366-.Lfunc_begin23        @ >> Call Site 2 <<
	.uleb128 .Ltmp367-.Ltmp366              @   Call between .Ltmp366 and .Ltmp367
	.uleb128 .Ltmp370-.Lfunc_begin23        @     jumps to .Ltmp370
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp367-.Lfunc_begin23        @ >> Call Site 3 <<
	.uleb128 .Ltmp368-.Ltmp367              @   Call between .Ltmp367 and .Ltmp368
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp368-.Lfunc_begin23        @ >> Call Site 4 <<
	.uleb128 .Ltmp369-.Ltmp368              @   Call between .Ltmp368 and .Ltmp369
	.uleb128 .Ltmp370-.Lfunc_begin23        @     jumps to .Ltmp370
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp369-.Lfunc_begin23        @ >> Call Site 5 <<
	.uleb128 .Lfunc_end55-.Ltmp369          @   Call between .Ltmp369 and .Lfunc_end55
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end23:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE,"axG",%progbits,_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE,comdat
	.weak	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE @ -- Begin function _ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE,%function
	.code	32                              @ @_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#24
	sub	sp, sp, #24
	mov	r4, r0
	ldr	r0, [r1]
	cmp	r0, #0
	beq	.LBB56_7
@ %bb.1:
	mov	r5, r1
	bl	_ZSt15future_categoryv
	mov	r6, sp
	mov	r2, r0
	mov	r0, r6
	mov	r1, #4
	bl	_ZNSt12future_errorC2ESt10error_code
	mov	r0, #16
	bl	__cxa_allocate_exception
	ldr	r1, .LCPI56_0
	mov	r7, r0
.LPC56_0:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI56_1
.LPC56_1:
	add	r2, pc, r2
	bl	__cxa_init_primary_exception
	mov	r0, r7
	mov	r1, r6
	bl	_ZNSt11logic_errorC2ERKS_
	ldr	r0, .LCPI56_2
.LPC56_2:
	ldr	r0, [pc, r0]
	add	r0, r0, #8
	str	r0, [r7]
	ldr	r1, [sp, #12]
	ldr	r0, [sp, #8]
	strd	r0, r1, [r7, #8]
	add	r0, sp, #16
	mov	r1, r7
	bl	_ZNSt15__exception_ptr13exception_ptrC1EPv
	ldr	r0, [r5]
	ldr	r2, [sp, #16]
	ldr	r1, [r0, #4]
	str	r2, [r0, #4]
	mov	r0, #0
	cmp	r1, #0
	str	r0, [sp, #16]
	str	r1, [sp, #20]
	beq	.LBB56_4
@ %bb.2:
	add	r0, sp, #20
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	ldr	r0, [sp, #16]
	cmp	r0, #0
	beq	.LBB56_4
@ %bb.3:
	add	r0, sp, #16
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB56_4:
	mov	r0, sp
	bl	_ZNSt12future_errorD1Ev
	ldr	r0, [r4, #4]
	ldr	r1, [r5]
	str	r1, [r4, #4]
	mov	r1, #1
	str	r0, [r5]
	add	r0, r4, #8
	dmb	ish
.LBB56_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r0]
	strex	r3, r1, [r0]
	cmp	r3, #0
	bne	.LBB56_5
@ %bb.6:
	cmn	r2, #1
	ble	.LBB56_8
.LBB56_7:
	add	sp, sp, #24
	pop	{r4, r5, r6, r7, r11, pc}
.LBB56_8:
	bl	_ZNSt28__atomic_futex_unsigned_base19_M_futex_notify_allEPj
	add	sp, sp, #24
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.9:
.LCPI56_0:
.Ltmp479:
	.long	_ZTISt12future_error(GOT_PREL)-((.LPC56_0+8)-.Ltmp479)
.LCPI56_1:
	.long	_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv-(.LPC56_1+8)
.LCPI56_2:
.Ltmp480:
	.long	_ZTVSt12future_error(GOT_PREL)-((.LPC56_2+8)-.Ltmp480)
.Lfunc_end56:
	.size	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE, .Lfunc_end56-_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,"axG",%progbits,_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,comdat
	.weak	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb @ -- Begin function _ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb,%function
	.code	32                              @ @_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb:
.Lfunc_begin24:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r0
	ldr	r0, [r1, #8]
	cmp	r0, #0
	beq	.LBB57_4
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
	beq	.LBB57_3
@ %bb.2:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp371:
	blx	r1
.Ltmp372:
.LBB57_3:
	add	sp, sp, #8
	pop	{r4, r5, r11, pc}
.LBB57_4:
	bl	_ZSt25__throw_bad_function_callv
.LBB57_5:
.Ltmp373:
	bl	__clang_call_terminate
.Lfunc_end57:
	.size	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb, .Lfunc_end57-_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table57:
.Lexception24:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase17-.Lttbaseref17
.Lttbaseref17:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end24-.Lcst_begin24
.Lcst_begin24:
	.uleb128 .Lfunc_begin24-.Lfunc_begin24  @ >> Call Site 1 <<
	.uleb128 .Ltmp371-.Lfunc_begin24        @   Call between .Lfunc_begin24 and .Ltmp371
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp371-.Lfunc_begin24        @ >> Call Site 2 <<
	.uleb128 .Ltmp372-.Ltmp371              @   Call between .Ltmp371 and .Ltmp372
	.uleb128 .Ltmp373-.Lfunc_begin24        @     jumps to .Ltmp373
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp372-.Lfunc_begin24        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end57-.Ltmp372          @   Call between .Ltmp372 and .Lfunc_end57
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end24:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase17:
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
	ldr	r0, .LCPI58_0
.LPC58_0:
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
.LCPI58_0:
.Ltmp481:
	.long	_ZSt15__once_callable(GOTTPOFF)-((.LPC58_0+8)-.Ltmp481)
.Lfunc_end58:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv, .Lfunc_end58-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data,%function
	.code	32                              @ @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data"
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data:
	.fnstart
@ %bb.0:
	.save	{r5, lr}
	push	{r5, lr}
	ldm	r1, {r2, r5}
	mov	r3, #1
	ldr	r1, [r2]
	str	r1, [r0]
	ldr	r0, [r5]
	strb	r3, [r1, #12]
	mov	r3, #0
	str	r3, [r2]
	lsl	r0, r0, #1
	str	r0, [r1, #8]
	pop	{r5, pc}
.Lfunc_end59:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data, .Lfunc_end59-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation,%function
	.code	32                              @ @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation"
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation:
	.fnstart
@ %bb.0:
	cmp	r2, #2
	beq	.LBB60_5
@ %bb.1:
	cmp	r2, #1
	beq	.LBB60_4
@ %bb.2:
	cmp	r2, #0
	bne	.LBB60_6
@ %bb.3:
	ldr	r1, .LCPI60_0
.LPC60_0:
	add	r1, pc, r1
.LBB60_4:
	str	r1, [r0]
	mov	r0, #0
	bx	lr
.LBB60_5:
	ldrd	r2, r3, [r1]
	strd	r2, r3, [r0]
.LBB60_6:
	mov	r0, #0
	bx	lr
	.p2align	2
@ %bb.7:
.LCPI60_0:
	.long	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE-(.LPC60_0+8)
.Lfunc_end60:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation, .Lfunc_end60-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.fnend
                                        @ -- End function
	.section	.text._ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv,"axG",%progbits,_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv,comdat
	.weak	_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv @ -- Begin function _ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv
	.p2align	2
	.type	_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv,%function
	.code	32                              @ @_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv
_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv:
	.fnstart
@ %bb.0:
	ldr	r1, [r0]
	ldr	r1, [r1]
	bx	r1
.Lfunc_end61:
	.size	_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv, .Lfunc_end61-_ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt12future_errorC2ESt10error_code,"axG",%progbits,_ZNSt12future_errorC2ESt10error_code,comdat
	.weak	_ZNSt12future_errorC2ESt10error_code @ -- Begin function _ZNSt12future_errorC2ESt10error_code
	.p2align	2
	.type	_ZNSt12future_errorC2ESt10error_code,%function
	.code	32                              @ @_ZNSt12future_errorC2ESt10error_code
_ZNSt12future_errorC2ESt10error_code:
.Lfunc_begin25:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#60
	sub	sp, sp, #60
	mov	r4, r0
	ldr	r0, [r2]
	add	r9, sp, #8
	mov	r8, r1
	mov	r11, r2
	mov	r1, r2
	ldr	r3, [r0, #16]
	mov	r0, r9
	mov	r2, r8
	blx	r3
.Ltmp374:
	mov	r0, #19
	mov	r1, #0
	str	r0, [sp]
	mov	r0, r9
	ldr	r3, .LCPI62_0
	mov	r2, #0
.LPC62_0:
	add	r3, pc, r3
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp375:
@ %bb.1:
	add	r1, sp, #32
	mov	r5, r0
	add	r6, r1, #8
	str	r6, [sp, #32]
	ldr	r1, [r5], #8
	cmp	r1, r5
	beq	.LBB62_3
@ %bb.2:
	ldr	r2, [r0, #8]
	str	r2, [sp, #40]
	ldr	r7, [r0, #4]
	str	r1, [sp, #32]
	b	.LBB62_4
.LBB62_3:
	ldr	r7, [r0, #4]
	mov	r10, r0
	mov	r0, r6
	add	r2, r7, #1
	bl	memcpy
	mov	r0, r10
.LBB62_4:
	mov	r1, #0
	str	r7, [sp, #36]
	strb	r1, [r0, #8]
	str	r5, [r0]
	str	r1, [r0, #4]
.Ltmp377:
	add	r1, sp, #32
	mov	r0, r4
	bl	_ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.Ltmp378:
@ %bb.5:
	ldr	r0, [sp, #32]
	cmp	r0, r6
	beq	.LBB62_7
@ %bb.6:
	bl	_ZdlPv
.LBB62_7:
	ldr	r0, [sp, #8]
	add	r1, r9, #8
	cmp	r0, r1
	beq	.LBB62_9
@ %bb.8:
	bl	_ZdlPv
.LBB62_9:
	str	r8, [r4, #8]
	str	r11, [r4, #12]
	ldr	r0, .LCPI62_1
.LPC62_1:
	ldr	r0, [pc, r0]
	add	r0, r0, #8
	str	r0, [r4]
	mov	r0, r4
	add	sp, sp, #60
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB62_10:
.Ltmp379:
	ldr	r0, [sp, #32]
	cmp	r0, r6
	beq	.LBB62_13
@ %bb.11:
	bl	_ZdlPv
	b	.LBB62_13
.LBB62_12:
.Ltmp376:
.LBB62_13:
	ldr	r0, [sp, #8]
	add	r1, r9, #8
	cmp	r0, r1
	beq	.LBB62_15
@ %bb.14:
	bl	_ZdlPv
.LBB62_15:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.16:
.LCPI62_0:
	.long	.L.str.17-(.LPC62_0+8)
.LCPI62_1:
.Ltmp482:
	.long	_ZTVSt12future_error(GOT_PREL)-((.LPC62_1+8)-.Ltmp482)
.Lfunc_end62:
	.size	_ZNSt12future_errorC2ESt10error_code, .Lfunc_end62-_ZNSt12future_errorC2ESt10error_code
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table62:
.Lexception25:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end25-.Lcst_begin25
.Lcst_begin25:
	.uleb128 .Lfunc_begin25-.Lfunc_begin25  @ >> Call Site 1 <<
	.uleb128 .Ltmp374-.Lfunc_begin25        @   Call between .Lfunc_begin25 and .Ltmp374
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp374-.Lfunc_begin25        @ >> Call Site 2 <<
	.uleb128 .Ltmp375-.Ltmp374              @   Call between .Ltmp374 and .Ltmp375
	.uleb128 .Ltmp376-.Lfunc_begin25        @     jumps to .Ltmp376
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp375-.Lfunc_begin25        @ >> Call Site 3 <<
	.uleb128 .Ltmp377-.Ltmp375              @   Call between .Ltmp375 and .Ltmp377
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp377-.Lfunc_begin25        @ >> Call Site 4 <<
	.uleb128 .Ltmp378-.Ltmp377              @   Call between .Ltmp377 and .Ltmp378
	.uleb128 .Ltmp379-.Lfunc_begin25        @     jumps to .Ltmp379
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp378-.Lfunc_begin25        @ >> Call Site 5 <<
	.uleb128 .Lfunc_end62-.Ltmp378          @   Call between .Ltmp378 and .Lfunc_end62
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end25:
	.p2align	2
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt6thread6_StateD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end63:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev, .Lfunc_end63-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv:
	.fnstart
@ %bb.0:
	ldr	r3, [r0, #12]
	ldr	r2, [r0, #4]
	ldr	r1, [r0, #8]
	tst	r3, #1
	add	r0, r2, r3, asr #1
	ldrne	r2, [r0]
	ldrne	r1, [r2, r1]
	bx	r1
.Lfunc_end64:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv, .Lfunc_end64-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv
	.fnend
                                        @ -- End function
	.section	.text._ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv,"axG",%progbits,_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv,comdat
	.weak	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv @ -- Begin function _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv
	.p2align	2
	.type	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv,%function
	.code	32                              @ @_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv
_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r0, .LCPI65_0
.LPC65_0:
	ldr	r1, [pc, r0]
	bl	__aeabi_read_tp
	ldr	r0, [r0, r1]
	ldrd	r0, r1, [r0]
	ldrd	r2, r3, [r0]
	tst	r3, #1
	ldr	r0, [r1]
	add	r0, r0, r3, asr #1
	ldrne	r1, [r0]
	ldrne	r2, [r1, r2]
	pop	{r11, lr}
	bx	r2
	.p2align	2
@ %bb.1:
.LCPI65_0:
.Ltmp483:
	.long	_ZSt15__once_callable(GOTTPOFF)-((.LPC65_0+8)-.Ltmp483)
.Lfunc_end65:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv, .Lfunc_end65-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv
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
	beq	.LBB66_3
@ %bb.1:
	ldr	r6, .LCPI66_0
	add	r1, r4, #4
.LPC66_0:
	ldr	r6, [pc, r6]
	ldrb	r2, [r6]
	cmp	r2, #0
	beq	.LBB66_4
@ %bb.2:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	cmp	r2, #1
	beq	.LBB66_7
.LBB66_3:
	pop	{r4, r5, r6, r7, r11, pc}
.LBB66_4:
	dmb	ish
.LBB66_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB66_5
@ %bb.6:
	dmb	ish
	cmp	r2, #1
	bne	.LBB66_3
.LBB66_7:
	mov	r7, r4
	mov	r5, r0
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB66_9
@ %bb.8:
	ldr	r1, [r7]
	sub	r0, r1, #1
	str	r0, [r7]
	b	.LBB66_12
.LBB66_9:
	dmb	ish
.LBB66_10:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r7]
	sub	r0, r1, #1
	strex	r2, r0, [r7]
	cmp	r2, #0
	bne	.LBB66_10
@ %bb.11:
	dmb	ish
.LBB66_12:
	mov	r0, r5
	cmp	r1, #1
	bne	.LBB66_3
@ %bb.13:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
	mov	r0, r5
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.14:
.LCPI66_0:
.Ltmp484:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC66_0+8)-.Ltmp484)
.Lfunc_end66:
	.size	_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end66-_ZNSt12__shared_ptrINSt13__future_base13_State_baseV2ELN9__gnu_cxx12_Lock_policyE2EED2Ev
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end67:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end67-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv:
	.fnstart
@ %bb.0:
	add	r0, r0, #12
	b	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev
.Lfunc_end68:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end68-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end69:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end69-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,%function
	.code	32                              @ @"_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info"
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	add	r4, r0, #12
	ldr	r0, .LCPI70_0
.LPC70_0:
	add	r0, pc, r0
	cmp	r1, r0
	beq	.LBB70_4
@ %bb.1:
	ldr	r2, [r1, #4]
	ldr	r0, .LCPI70_1
.LPC70_1:
	add	r0, pc, r0
	cmp	r2, r0
	beq	.LBB70_4
@ %bb.2:
	ldrb	r1, [r2]
	mov	r0, #0
	cmp	r1, #42
	popeq	{r4, pc}
.LBB70_3:
	ldr	r1, .LCPI70_2
	mov	r0, r2
.LPC70_2:
	add	r1, pc, r1
	bl	strcmp
	mov	r1, r0
	mov	r0, #0
	cmp	r1, #0
	moveq	r0, r4
	pop	{r4, pc}
.LBB70_4:
	mov	r0, r4
	pop	{r4, pc}
	.p2align	2
@ %bb.5:
.LCPI70_0:
	.long	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag-(.LPC70_0+8)
.LCPI70_1:
	.long	_ZTSSt19_Sp_make_shared_tag-(.LPC70_1+8)
.LCPI70_2:
	.long	_ZTSSt19_Sp_make_shared_tag-(.LPC70_2+8)
.Lfunc_end70:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end70-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv
	.type	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv,%function
	.code	32                              @ @"_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv"
_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv:
.Lfunc_begin26:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#24
	sub	sp, sp, #24
	mov	r4, r0
	ldr	r0, .LCPI71_0
	add	r7, r4, #28
.LPC71_0:
	add	r0, pc, r0
	str	r0, [sp, #20]
	ldr	r0, .LCPI71_1
	str	r7, [sp, #8]
.LPC71_1:
	add	r0, pc, r0
	str	r0, [sp, #16]
	add	r0, r4, #32
	str	r0, [sp, #12]
.Ltmp380:
	add	r1, sp, #8
	mov	r0, r4
	mov	r2, #0
	bl	_ZNSt13__future_base13_State_baseV213_M_set_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEb
.Ltmp381:
@ %bb.1:
	ldr	r3, [sp, #16]
	cmp	r3, #0
	beq	.LBB71_3
@ %bb.2:
.Ltmp401:
	add	r0, sp, #8
	mov	r2, #3
	mov	r1, r0
	blx	r3
.Ltmp402:
.LBB71_3:
	add	sp, sp, #24
	pop	{r4, r5, r6, r7, r11, pc}
.LBB71_4:
.Ltmp403:
	bl	__clang_call_terminate
.LBB71_5:
.Ltmp382:
	ldr	r3, [sp, #16]
	mov	r6, r1
	mov	r5, r0
	cmp	r3, #0
	beq	.LBB71_7
@ %bb.6:
.Ltmp383:
	add	r0, sp, #8
	mov	r2, #3
	mov	r1, r0
	blx	r3
.Ltmp384:
.LBB71_7:
	cmp	r6, #1
	bne	.LBB71_23
@ %bb.8:
	mov	r0, r5
	bl	__cxa_begin_catch
	ldr	r0, [r7]
	cmp	r0, #0
	beq	.LBB71_13
@ %bb.9:
	mov	r1, #0
	str	r0, [sp, #4]
	str	r1, [r4, #28]
.Ltmp386:
	add	r1, sp, #4
	mov	r0, r4
	bl	_ZNSt13__future_base13_State_baseV216_M_break_promiseESt10unique_ptrINS_12_Result_baseENS2_8_DeleterEE
.Ltmp387:
@ %bb.10:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB71_12
@ %bb.11:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp392:
	blx	r1
.Ltmp393:
.LBB71_12:
	mov	r0, #0
	str	r0, [sp, #4]
.LBB71_13:
.Ltmp395:
	bl	__cxa_rethrow
.Ltmp396:
@ %bb.14:
.LBB71_15:
.Ltmp394:
	bl	__clang_call_terminate
.LBB71_16:
.Ltmp388:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB71_18
@ %bb.17:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp389:
	blx	r1
.Ltmp390:
.LBB71_18:
	mov	r0, #0
	str	r0, [sp, #4]
	b	.LBB71_22
.LBB71_19:
.Ltmp391:
	bl	__clang_call_terminate
.LBB71_20:
.Ltmp385:
	bl	__clang_call_terminate
.LBB71_21:
.Ltmp397:
.LBB71_22:
.Ltmp398:
	bl	__cxa_end_catch
.Ltmp399:
.LBB71_23:
	bl	__cxa_end_cleanup
.LBB71_24:
.Ltmp400:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.25:
.LCPI71_0:
	.long	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data-(.LPC71_0+8)
.LCPI71_1:
	.long	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation-(.LPC71_1+8)
.Lfunc_end71:
	.size	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv, .Lfunc_end71-_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table71:
.Lexception26:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase18-.Lttbaseref18
.Lttbaseref18:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end26-.Lcst_begin26
.Lcst_begin26:
	.uleb128 .Ltmp380-.Lfunc_begin26        @ >> Call Site 1 <<
	.uleb128 .Ltmp381-.Ltmp380              @   Call between .Ltmp380 and .Ltmp381
	.uleb128 .Ltmp382-.Lfunc_begin26        @     jumps to .Ltmp382
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp401-.Lfunc_begin26        @ >> Call Site 2 <<
	.uleb128 .Ltmp402-.Ltmp401              @   Call between .Ltmp401 and .Ltmp402
	.uleb128 .Ltmp403-.Lfunc_begin26        @     jumps to .Ltmp403
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp383-.Lfunc_begin26        @ >> Call Site 3 <<
	.uleb128 .Ltmp384-.Ltmp383              @   Call between .Ltmp383 and .Ltmp384
	.uleb128 .Ltmp385-.Lfunc_begin26        @     jumps to .Ltmp385
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp384-.Lfunc_begin26        @ >> Call Site 4 <<
	.uleb128 .Ltmp386-.Ltmp384              @   Call between .Ltmp384 and .Ltmp386
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp386-.Lfunc_begin26        @ >> Call Site 5 <<
	.uleb128 .Ltmp387-.Ltmp386              @   Call between .Ltmp386 and .Ltmp387
	.uleb128 .Ltmp388-.Lfunc_begin26        @     jumps to .Ltmp388
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp392-.Lfunc_begin26        @ >> Call Site 6 <<
	.uleb128 .Ltmp393-.Ltmp392              @   Call between .Ltmp392 and .Ltmp393
	.uleb128 .Ltmp394-.Lfunc_begin26        @     jumps to .Ltmp394
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp395-.Lfunc_begin26        @ >> Call Site 7 <<
	.uleb128 .Ltmp396-.Ltmp395              @   Call between .Ltmp395 and .Ltmp396
	.uleb128 .Ltmp397-.Lfunc_begin26        @     jumps to .Ltmp397
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp389-.Lfunc_begin26        @ >> Call Site 8 <<
	.uleb128 .Ltmp390-.Ltmp389              @   Call between .Ltmp389 and .Ltmp390
	.uleb128 .Ltmp391-.Lfunc_begin26        @     jumps to .Ltmp391
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp398-.Lfunc_begin26        @ >> Call Site 9 <<
	.uleb128 .Ltmp399-.Ltmp398              @   Call between .Ltmp398 and .Ltmp399
	.uleb128 .Ltmp400-.Lfunc_begin26        @     jumps to .Ltmp400
	.byte	5                               @   On action: 3
	.uleb128 .Ltmp399-.Lfunc_begin26        @ >> Call Site 10 <<
	.uleb128 .Lfunc_end71-.Ltmp399          @   Call between .Ltmp399 and .Lfunc_end71
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end26:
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
	.long	_ZTIN10__cxxabiv115__forced_unwindE(target2) @ TypeInfo 1
.Lttbase18:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev
	.type	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev,%function
	.code	32                              @ @"_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev"
_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev:
.Lfunc_begin27:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r1, [r0, #20]!
	cmp	r1, #0
	beq	.LBB72_2
@ %bb.1:
.Ltmp404:
	bl	_ZNSt6thread4joinEv
.Ltmp405:
.LBB72_2:
	ldr	r0, [r4, #28]
	cmp	r0, #0
	beq	.LBB72_4
@ %bb.3:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp407:
	blx	r1
.Ltmp408:
.LBB72_4:
	mov	r0, #0
	str	r0, [r4, #28]
	ldr	r0, .LCPI72_0
.LPC72_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldr	r0, [r4, #20]
	cmp	r0, #0
	bne	.LBB72_8
@ %bb.5:
	ldr	r0, .LCPI72_1
.LPC72_1:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq	.LBB72_7
@ %bb.6:
	ldr	r1, [r0]
	ldr	r1, [r1]
.Ltmp410:
	blx	r1
.Ltmp411:
.LBB72_7:
	mov	r0, #0
	str	r0, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.LBB72_8:
	bl	_ZSt9terminatev
.LBB72_9:
.Ltmp412:
	bl	__clang_call_terminate
.LBB72_10:
.Ltmp409:
	bl	__clang_call_terminate
.LBB72_11:
.Ltmp406:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.12:
.LCPI72_0:
	.long	_ZTVNSt13__future_base21_Async_state_commonV2E-(.LPC72_0+8)
.LCPI72_1:
	.long	_ZTVNSt13__future_base13_State_baseV2E-(.LPC72_1+8)
.Lfunc_end72:
	.size	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev, .Lfunc_end72-_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table72:
.Lexception27:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase19-.Lttbaseref19
.Lttbaseref19:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end27-.Lcst_begin27
.Lcst_begin27:
	.uleb128 .Ltmp404-.Lfunc_begin27        @ >> Call Site 1 <<
	.uleb128 .Ltmp405-.Ltmp404              @   Call between .Ltmp404 and .Ltmp405
	.uleb128 .Ltmp406-.Lfunc_begin27        @     jumps to .Ltmp406
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp407-.Lfunc_begin27        @ >> Call Site 2 <<
	.uleb128 .Ltmp408-.Ltmp407              @   Call between .Ltmp407 and .Ltmp408
	.uleb128 .Ltmp409-.Lfunc_begin27        @     jumps to .Ltmp409
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp410-.Lfunc_begin27        @ >> Call Site 3 <<
	.uleb128 .Ltmp411-.Ltmp410              @   Call between .Ltmp410 and .Ltmp411
	.uleb128 .Ltmp412-.Lfunc_begin27        @     jumps to .Ltmp412
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp411-.Lfunc_begin27        @ >> Call Site 4 <<
	.uleb128 .Lfunc_end72-.Ltmp411          @   Call between .Ltmp411 and .Lfunc_end72
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end27:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase19:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev
	.type	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev,%function
	.code	32                              @ @"_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev"
_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end73:
	.size	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev, .Lfunc_end73-_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data,%function
	.code	32                              @ @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data"
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data:
.Lfunc_begin28:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r8, r0
	mov	r0, #8
	mov	r5, r1
	bl	__cxa_allocate_exception
	mov	r7, r0
.Ltmp413:
	ldr	r1, .LCPI74_0
.LPC74_0:
	add	r1, pc, r1
	bl	_ZNSt13runtime_errorC1EPKc
.Ltmp414:
@ %bb.1:
.Ltmp416:
	ldr	r1, .LCPI74_1
	mov	r0, r7
.LPC74_1:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI74_2
.LPC74_2:
	ldr	r2, [pc, r2]
	bl	__cxa_throw
.Ltmp417:
@ %bb.2:
.LBB74_3:
.Ltmp418:
	mov	r6, r1
	b	.LBB74_5
.LBB74_4:
.Ltmp415:
	mov	r4, r0
	mov	r0, r7
	mov	r6, r1
	bl	__cxa_free_exception
	mov	r0, r4
.LBB74_5:
	bl	__cxa_begin_catch
	cmp	r6, #2
	beq	.LBB74_10
@ %bb.6:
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
	beq	.LBB74_9
@ %bb.7:
	add	r0, sp, #4
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	ldr	r0, [sp]
	cmp	r0, #0
	beq	.LBB74_9
@ %bb.8:
	mov	r0, sp
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB74_9:
	bl	__cxa_end_catch
	ldr	r0, [r5]
	ldr	r1, [r0]
	str	r1, [r8]
	mov	r1, #0
	str	r1, [r0]
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}
.LBB74_10:
.Ltmp419:
	bl	__cxa_rethrow
.Ltmp420:
@ %bb.11:
.LBB74_12:
.Ltmp421:
.Ltmp422:
	bl	__cxa_end_catch
.Ltmp423:
@ %bb.13:
	bl	__cxa_end_cleanup
.LBB74_14:
.Ltmp424:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.15:
.LCPI74_0:
	.long	.L.str.18-(.LPC74_0+8)
.LCPI74_1:
.Ltmp485:
	.long	_ZTISt13runtime_error(GOT_PREL)-((.LPC74_1+8)-.Ltmp485)
.LCPI74_2:
.Ltmp486:
	.long	_ZNSt13runtime_errorD1Ev(GOT_PREL)-((.LPC74_2+8)-.Ltmp486)
.Lfunc_end74:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data, .Lfunc_end74-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table74:
.Lexception28:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase20-.Lttbaseref20
.Lttbaseref20:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end28-.Lcst_begin28
.Lcst_begin28:
	.uleb128 .Ltmp413-.Lfunc_begin28        @ >> Call Site 1 <<
	.uleb128 .Ltmp414-.Ltmp413              @   Call between .Ltmp413 and .Ltmp414
	.uleb128 .Ltmp415-.Lfunc_begin28        @     jumps to .Ltmp415
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp416-.Lfunc_begin28        @ >> Call Site 2 <<
	.uleb128 .Ltmp417-.Ltmp416              @   Call between .Ltmp416 and .Ltmp417
	.uleb128 .Ltmp418-.Lfunc_begin28        @     jumps to .Ltmp418
	.byte	3                               @   On action: 2
	.uleb128 .Ltmp417-.Lfunc_begin28        @ >> Call Site 3 <<
	.uleb128 .Ltmp419-.Ltmp417              @   Call between .Ltmp417 and .Ltmp419
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp419-.Lfunc_begin28        @ >> Call Site 4 <<
	.uleb128 .Ltmp420-.Ltmp419              @   Call between .Ltmp419 and .Ltmp420
	.uleb128 .Ltmp421-.Lfunc_begin28        @     jumps to .Ltmp421
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp422-.Lfunc_begin28        @ >> Call Site 5 <<
	.uleb128 .Ltmp423-.Ltmp422              @   Call between .Ltmp422 and .Ltmp423
	.uleb128 .Ltmp424-.Lfunc_begin28        @     jumps to .Ltmp424
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp423-.Lfunc_begin28        @ >> Call Site 6 <<
	.uleb128 .Lfunc_end74-.Ltmp423          @   Call between .Ltmp423 and .Lfunc_end74
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end28:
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
.Lttbase20:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation,%function
	.code	32                              @ @"_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation"
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation:
	.fnstart
@ %bb.0:
	cmp	r2, #2
	beq	.LBB75_5
@ %bb.1:
	cmp	r2, #1
	beq	.LBB75_4
@ %bb.2:
	cmp	r2, #0
	bne	.LBB75_6
@ %bb.3:
	ldr	r1, .LCPI75_0
.LPC75_0:
	add	r1, pc, r1
.LBB75_4:
	str	r1, [r0]
	mov	r0, #0
	bx	lr
.LBB75_5:
	ldrd	r2, r3, [r1]
	strd	r2, r3, [r0]
.LBB75_6:
	mov	r0, #0
	bx	lr
	.p2align	2
@ %bb.7:
.LCPI75_0:
	.long	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE-(.LPC75_0+8)
.Lfunc_end75:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation, .Lfunc_end75-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt6thread6_StateD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end76:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev, .Lfunc_end76-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv:
	.fnstart
@ %bb.0:
	ldr	r3, [r0, #12]
	ldr	r2, [r0, #4]
	ldr	r1, [r0, #8]
	tst	r3, #1
	add	r0, r2, r3, asr #1
	ldrne	r2, [r0]
	ldrne	r1, [r2, r1]
	bx	r1
.Lfunc_end77:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv, .Lfunc_end77-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv
	.fnend
                                        @ -- End function
	.section	.text._ZNKSt14__basic_futureIiE13_M_get_resultEv,"axG",%progbits,_ZNKSt14__basic_futureIiE13_M_get_resultEv,comdat
	.weak	_ZNKSt14__basic_futureIiE13_M_get_resultEv @ -- Begin function _ZNKSt14__basic_futureIiE13_M_get_resultEv
	.p2align	2
	.type	_ZNKSt14__basic_futureIiE13_M_get_resultEv,%function
	.code	32                              @ @_ZNKSt14__basic_futureIiE13_M_get_resultEv
_ZNKSt14__basic_futureIiE13_M_get_resultEv:
.Lfunc_begin29:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#24
	sub	sp, sp, #24
	ldr	r4, [r0]
	cmp	r4, #0
	beq	.LBB78_8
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
	beq	.LBB78_5
@ %bb.2:
	mov	r6, #0
.LBB78_3:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r5]
	orr	r1, r1, #-2147483648
	strex	r2, r1, [r5]
	cmp	r2, #0
	bne	.LBB78_3
@ %bb.4:                                @   in Loop: Header=BB78_3 Depth=1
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
	bne	.LBB78_3
.LBB78_5:
	ldr	r0, [r4, #4]
	ldr	r1, [r0, #4]
	cmp	r1, #0
	addeq	sp, sp, #24
	popeq	{r4, r5, r6, pc}
.LBB78_6:
	add	r4, sp, #20
	str	r1, [sp, #20]
	mov	r0, r4
	bl	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.Ltmp425:
	mov	r0, r4
	bl	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp426:
@ %bb.7:
.LBB78_8:
	mov	r0, #3
	bl	_ZSt20__throw_future_errori
.LBB78_9:
.Ltmp427:
	ldr	r0, [sp, #20]
	cmp	r0, #0
	beq	.LBB78_11
@ %bb.10:
	add	r0, sp, #20
	bl	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB78_11:
	bl	__cxa_end_cleanup
.Lfunc_end78:
	.size	_ZNKSt14__basic_futureIiE13_M_get_resultEv, .Lfunc_end78-_ZNKSt14__basic_futureIiE13_M_get_resultEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table78:
.Lexception29:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end29-.Lcst_begin29
.Lcst_begin29:
	.uleb128 .Lfunc_begin29-.Lfunc_begin29  @ >> Call Site 1 <<
	.uleb128 .Ltmp425-.Lfunc_begin29        @   Call between .Lfunc_begin29 and .Ltmp425
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp425-.Lfunc_begin29        @ >> Call Site 2 <<
	.uleb128 .Ltmp426-.Ltmp425              @   Call between .Ltmp425 and .Ltmp426
	.uleb128 .Ltmp427-.Lfunc_begin29        @     jumps to .Ltmp427
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp426-.Lfunc_begin29        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end78-.Ltmp426          @   Call between .Ltmp426 and .Lfunc_end78
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end29:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt14__basic_futureIiE6_ResetD2Ev,"axG",%progbits,_ZNSt14__basic_futureIiE6_ResetD2Ev,comdat
	.weak	_ZNSt14__basic_futureIiE6_ResetD2Ev @ -- Begin function _ZNSt14__basic_futureIiE6_ResetD2Ev
	.p2align	2
	.type	_ZNSt14__basic_futureIiE6_ResetD2Ev,%function
	.code	32                              @ @_ZNSt14__basic_futureIiE6_ResetD2Ev
_ZNSt14__basic_futureIiE6_ResetD2Ev:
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
	beq	.LBB79_3
@ %bb.1:
	ldr	r6, .LCPI79_0
	add	r1, r4, #4
.LPC79_0:
	ldr	r6, [pc, r6]
	ldrb	r2, [r6]
	cmp	r2, #0
	beq	.LBB79_4
@ %bb.2:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	cmp	r2, #1
	beq	.LBB79_7
.LBB79_3:
	pop	{r4, r5, r6, r7, r11, pc}
.LBB79_4:
	dmb	ish
.LBB79_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB79_5
@ %bb.6:
	dmb	ish
	cmp	r2, #1
	bne	.LBB79_3
.LBB79_7:
	mov	r7, r4
	mov	r5, r0
	ldr	r0, [r7], #8
	ldr	r1, [r0, #8]
	mov	r0, r4
	blx	r1
	ldrb	r0, [r6]
	cmp	r0, #0
	beq	.LBB79_9
@ %bb.8:
	ldr	r1, [r7]
	sub	r0, r1, #1
	str	r0, [r7]
	b	.LBB79_12
.LBB79_9:
	dmb	ish
.LBB79_10:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r7]
	sub	r0, r1, #1
	strex	r2, r0, [r7]
	cmp	r2, #0
	bne	.LBB79_10
@ %bb.11:
	dmb	ish
.LBB79_12:
	mov	r0, r5
	cmp	r1, #1
	bne	.LBB79_3
@ %bb.13:
	ldr	r0, [r4]
	ldr	r1, [r0, #12]
	mov	r0, r4
	blx	r1
	mov	r0, r5
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.14:
.LCPI79_0:
.Ltmp487:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC79_0+8)-.Ltmp487)
.Lfunc_end79:
	.size	_ZNSt14__basic_futureIiE6_ResetD2Ev, .Lfunc_end79-_ZNSt14__basic_futureIiE6_ResetD2Ev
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
.Lfunc_end80:
	.size	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev, .Lfunc_end80-_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,"axG",%progbits,_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.p2align	2
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev,%function
	.code	32                              @ @_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end81:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev, .Lfunc_end81-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,"axG",%progbits,_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.p2align	2
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv,%function
	.code	32                              @ @_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv:
	.fnstart
@ %bb.0:
	ldr	r1, [r0, #12]!
	ldr	r1, [r1]
	bx	r1
.Lfunc_end82:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv, .Lfunc_end82-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.fnend
                                        @ -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,"axG",%progbits,_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.p2align	2
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv,%function
	.code	32                              @ @_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv:
	.fnstart
@ %bb.0:
	b	_ZdlPv
.Lfunc_end83:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv, .Lfunc_end83-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.fnend
                                        @ -- End function
	.section	.text._ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,"axG",%progbits,_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,comdat
	.weak	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info @ -- Begin function _ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.p2align	2
	.type	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info,%function
	.code	32                              @ @_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	add	r4, r0, #12
	ldr	r0, .LCPI84_0
.LPC84_0:
	add	r0, pc, r0
	cmp	r1, r0
	beq	.LBB84_4
@ %bb.1:
	ldr	r2, [r1, #4]
	ldr	r0, .LCPI84_1
.LPC84_1:
	add	r0, pc, r0
	cmp	r2, r0
	beq	.LBB84_4
@ %bb.2:
	ldrb	r1, [r2]
	mov	r0, #0
	cmp	r1, #42
	popeq	{r4, pc}
.LBB84_3:
	ldr	r1, .LCPI84_2
	mov	r0, r2
.LPC84_2:
	add	r1, pc, r1
	bl	strcmp
	mov	r1, r0
	mov	r0, #0
	cmp	r1, #0
	moveq	r0, r4
	pop	{r4, pc}
.LBB84_4:
	mov	r0, r4
	pop	{r4, pc}
	.p2align	2
@ %bb.5:
.LCPI84_0:
	.long	_ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag-(.LPC84_0+8)
.LCPI84_1:
	.long	_ZTSSt19_Sp_make_shared_tag-(.LPC84_1+8)
.LCPI84_2:
	.long	_ZTSSt19_Sp_make_shared_tag-(.LPC84_2+8)
.Lfunc_end84:
	.size	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info, .Lfunc_end84-_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base13_State_baseV28wait_forIxSt5ratioILx1ELx1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE,"axG",%progbits,_ZNSt13__future_base13_State_baseV28wait_forIxSt5ratioILx1ELx1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE,comdat
	.weak	_ZNSt13__future_base13_State_baseV28wait_forIxSt5ratioILx1ELx1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE @ -- Begin function _ZNSt13__future_base13_State_baseV28wait_forIxSt5ratioILx1ELx1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV28wait_forIxSt5ratioILx1ELx1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE,%function
	.code	32                              @ @_ZNSt13__future_base13_State_baseV28wait_forIxSt5ratioILx1ELx1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE
_ZNSt13__future_base13_State_baseV28wait_forIxSt5ratioILx1ELx1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#28
	sub	sp, sp, #28
	mov	r10, r0
	ldr	r0, [r0, #8]
	mov	r6, r1
	dmb	ish
	bic	r1, r0, #-2147483648
	mov	r0, #0
	cmp	r1, #1
	beq	.LBB85_9
@ %bb.1:
	ldr	r0, [r10]
	ldr	r1, [r0, #12]
	mov	r0, r10
	blx	r1
	mov	r1, r0
	mov	r0, #2
	cmp	r1, #0
	bne	.LBB85_9
@ %bb.2:
	ldrd	r0, r1, [r6]
	subs	r0, r0, #1
	sbcs	r0, r1, #0
	blt	.LBB85_10
@ %bb.3:
	add	r0, sp, #16
	add	r5, r10, #8
	bl	_ZNSt6chrono3_V212steady_clock3nowEv
	ldr	r1, [r6, #4]
	ldr	r6, [r6]
	ldr	r0, [sp, #16]
	ldr	r2, [sp, #20]
	ldr	r3, [r5]
	dmb	ish
	bic	r4, r3, #-2147483648
	cmp	r4, #1
	beq	.LBB85_8
@ %bb.4:
	movw	r3, #16960
	movt	r3, #15
	umull	r7, r6, r6, r3
	mla	r1, r1, r3, r6
	mov	r3, #0
	adds	r6, r7, r0
	mov	r0, r6
	adc	r9, r1, r2
	movw	r2, #51712
	movt	r2, #15258
	mov	r1, r9
	bl	__aeabi_ldivmod
	mov	r8, r0
	movw	r0, #13824
	movt	r0, #50277
	mov	r11, r1
	umull	r1, r2, r8, r0
	sub	r2, r2, r8
	adds	r7, r1, r6
	mla	r0, r11, r0, r2
	adc	r6, r0, r9
.LBB85_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r5]
	orr	r0, r0, #-2147483648
	strex	r1, r0, [r5]
	cmp	r1, #0
	bne	.LBB85_5
@ %bb.6:                                @   in Loop: Header=BB85_5 Depth=1
	orr	r2, r4, #-2147483648
	mov	r0, r5
	mov	r1, r5
	mov	r3, #1
	stm	sp, {r8, r11}
	str	r7, [sp, #8]
	str	r6, [sp, #12]
	bl	_ZNSt28__atomic_futex_unsigned_base26_M_futex_wait_until_steadyEPjjbNSt6chrono8durationIxSt5ratioILx1ELx1EEEENS2_IxS3_ILx1ELx1000000000EEEE
	ldr	r1, [r5]
	cmp	r0, #0
	dmb	ish
	bic	r4, r1, #-2147483648
	cmpne	r4, #1
	bne	.LBB85_5
@ %bb.7:
	mov	r0, #1
	cmp	r4, #1
	bne	.LBB85_9
.LBB85_8:
	ldr	r0, [r10]
	ldr	r1, [r0, #8]
	mov	r0, r10
	blx	r1
	mov	r0, #0
.LBB85_9:
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB85_10:
	mov	r0, #1
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.Lfunc_end85:
	.size	_ZNSt13__future_base13_State_baseV28wait_forIxSt5ratioILx1ELx1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE, .Lfunc_end85-_ZNSt13__future_base13_State_baseV28wait_forIxSt5ratioILx1ELx1000EEEESt13future_statusRKNSt6chrono8durationIT_T0_EE
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt6thread6_StateD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end86:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev, .Lfunc_end86-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r0
	ldr	r1, .LCPI87_0
	bl	__aeabi_read_tp
	ldrb	r0, [r0, r1]
	cmp	r0, #0
	beq	.LBB87_2
.LBB87_1:
	ldr	r1, .LCPI87_2
	mov	r2, #3
	bl	__aeabi_read_tp
	str	r2, [r0, r1]
	mov	r1, #5
	ldr	r0, [r4, #4]
	str	r1, [sp, #4]
	add	r1, sp, #4
	bl	_ZNSt7promiseIiE24set_value_at_thread_exitEOi
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}
.LBB87_2:
	mov	r2, #1
	bl	__aeabi_read_tp
	strb	r2, [r0, r1]
	mov	r5, r0
	movw	r2, #29811
	ldr	r0, .LCPI87_1
	movt	r2, #29281
	add	r1, r5, r0
	mov	r3, r1
	str	r2, [r3, #8]!
	str	r3, [r5, r0]
	mov	r0, #116
	strh	r0, [r1, #12]
	mov	r0, #5
	str	r0, [r1, #4]
	ldr	r0, .LCPI87_3
	ldr	r6, .LCPI87_4
.LPC87_0:
	add	r0, pc, r0
.LPC87_1:
	add	r6, pc, r6
	mov	r2, r6
	bl	__cxa_thread_atexit
	ldr	r0, .LCPI87_2
	mov	r2, r6
	add	r1, r5, r0
	ldr	r0, .LCPI87_5
.LPC87_2:
	add	r0, pc, r0
	bl	__cxa_thread_atexit
	b	.LBB87_1
	.p2align	2
@ %bb.3:
.LCPI87_0:
	.long	__tls_guard(TPOFF)
.LCPI87_1:
	.long	_Z4textB5cxx11(TPOFF)
.LCPI87_2:
	.long	loud(TPOFF)
.LCPI87_3:
	.long	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev-(.LPC87_0+8)
.LCPI87_4:
	.long	__dso_handle-(.LPC87_1+8)
.LCPI87_5:
	.long	_ZN4LoudD2Ev-(.LPC87_2+8)
.Lfunc_end87:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv, .Lfunc_end87-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv
	.fnend
                                        @ -- End function
	.section	.text._ZTW4loud,"axG",%progbits,_ZTW4loud,comdat
	.hidden	_ZTW4loud                       @ -- Begin function _ZTW4loud
	.weak	_ZTW4loud
	.p2align	2
	.type	_ZTW4loud,%function
	.code	32                              @ @_ZTW4loud
_ZTW4loud:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	ldr	r1, .LCPI88_0
	bl	__aeabi_read_tp
	ldrb	r0, [r0, r1]
	cmp	r0, #0
	beq	.LBB88_2
.LBB88_1:
	ldr	r1, .LCPI88_2
	bl	__aeabi_read_tp
	add	r0, r0, r1
	pop	{r4, r5, r11, pc}
.LBB88_2:
	mov	r2, #1
	bl	__aeabi_read_tp
	strb	r2, [r0, r1]
	mov	r4, r0
	movw	r2, #29811
	ldr	r0, .LCPI88_1
	movt	r2, #29281
	add	r1, r4, r0
	mov	r3, r1
	str	r2, [r3, #8]!
	str	r3, [r4, r0]
	mov	r0, #116
	strh	r0, [r1, #12]
	mov	r0, #5
	str	r0, [r1, #4]
	ldr	r0, .LCPI88_3
	ldr	r5, .LCPI88_4
.LPC88_0:
	add	r0, pc, r0
.LPC88_1:
	add	r5, pc, r5
	mov	r2, r5
	bl	__cxa_thread_atexit
	ldr	r0, .LCPI88_2
	mov	r2, r5
	add	r1, r4, r0
	ldr	r0, .LCPI88_5
.LPC88_2:
	add	r0, pc, r0
	bl	__cxa_thread_atexit
	b	.LBB88_1
	.p2align	2
@ %bb.3:
.LCPI88_0:
	.long	__tls_guard(TPOFF)
.LCPI88_1:
	.long	_Z4textB5cxx11(TPOFF)
.LCPI88_2:
	.long	loud(TPOFF)
.LCPI88_3:
	.long	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev-(.LPC88_0+8)
.LCPI88_4:
	.long	__dso_handle-(.LPC88_1+8)
.LCPI88_5:
	.long	_ZN4LoudD2Ev-(.LPC88_2+8)
.Lfunc_end88:
	.size	_ZTW4loud, .Lfunc_end88-_ZTW4loud
	.fnend
                                        @ -- End function
	.section	.text._ZNSt7promiseIiE24set_value_at_thread_exitEOi,"axG",%progbits,_ZNSt7promiseIiE24set_value_at_thread_exitEOi,comdat
	.weak	_ZNSt7promiseIiE24set_value_at_thread_exitEOi @ -- Begin function _ZNSt7promiseIiE24set_value_at_thread_exitEOi
	.p2align	2
	.type	_ZNSt7promiseIiE24set_value_at_thread_exitEOi,%function
	.code	32                              @ @_ZNSt7promiseIiE24set_value_at_thread_exitEOi
_ZNSt7promiseIiE24set_value_at_thread_exitEOi:
.Lfunc_begin30:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.pad	#24
	sub	sp, sp, #24
	mov	r2, r0
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.LBB89_18
@ %bb.1:
	ldr	r3, .LCPI89_0
	str	r1, [sp, #12]
.LPC89_0:
	add	r3, pc, r3
	str	r3, [sp, #20]
	ldr	r1, .LCPI89_1
	str	r0, [sp]
.LPC89_1:
	add	r1, pc, r1
	str	r1, [sp, #16]
	ldr	r1, [r2, #4]
	str	r2, [sp, #8]
	cmp	r1, #0
	str	r1, [sp, #4]
	beq	.LBB89_7
@ %bb.2:
	ldr	r2, .LCPI89_2
	add	r1, r1, #8
.LPC89_2:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB89_4
@ %bb.3:
	ldr	r2, [r1]
	add	r2, r2, #1
	str	r2, [r1]
	b	.LBB89_7
.LBB89_4:
	dmb	ish
.LBB89_5:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	add	r2, r2, #1
	strex	r3, r2, [r1]
	cmp	r3, #0
	bne	.LBB89_5
@ %bb.6:
	dmb	ish
.LBB89_7:
.Ltmp428:
	add	r1, sp, #8
	mov	r2, sp
	bl	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
.Ltmp429:
@ %bb.8:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB89_12
@ %bb.9:
	ldr	r2, .LCPI89_3
	add	r12, r0, #8
.LPC89_3:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB89_15
@ %bb.10:
	ldr	r2, [r12]
	sub	r3, r2, #1
	str	r3, [r12]
	cmp	r2, #1
	bne	.LBB89_12
.LBB89_11:
	ldr	r1, [r0]
	ldr	r1, [r1, #12]
	blx	r1
.LBB89_12:
	ldr	r3, [sp, #16]
	cmp	r3, #0
	beq	.LBB89_14
@ %bb.13:
.Ltmp434:
	add	r0, sp, #8
	mov	r2, #3
	mov	r1, r0
	blx	r3
.Ltmp435:
.LBB89_14:
	add	sp, sp, #24
	pop	{r11, pc}
.LBB89_15:
	dmb	ish
.LBB89_16:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r12]
	sub	r3, r2, #1
	strex	r1, r3, [r12]
	cmp	r1, #0
	bne	.LBB89_16
@ %bb.17:
	dmb	ish
	cmp	r2, #1
	beq	.LBB89_11
	b	.LBB89_12
.LBB89_18:
	mov	r0, #3
	bl	_ZSt20__throw_future_errori
.LBB89_19:
.Ltmp436:
	bl	__clang_call_terminate
.LBB89_20:
.Ltmp430:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB89_28
@ %bb.21:
	ldr	r2, .LCPI89_4
	add	r12, r0, #8
.LPC89_4:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	bne	.LBB89_25
@ %bb.22:
	dmb	ish
.LBB89_23:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r12]
	sub	r3, r2, #1
	strex	r1, r3, [r12]
	cmp	r1, #0
	bne	.LBB89_23
@ %bb.24:
	dmb	ish
	b	.LBB89_26
.LBB89_25:
	ldr	r2, [r12]
	sub	r3, r2, #1
	str	r3, [r12]
.LBB89_26:
	cmp	r2, #1
	bne	.LBB89_28
@ %bb.27:
	ldr	r1, [r0]
	ldr	r1, [r1, #12]
	blx	r1
.LBB89_28:
	ldr	r3, [sp, #16]
	cmp	r3, #0
	beq	.LBB89_30
@ %bb.29:
.Ltmp431:
	add	r0, sp, #8
	mov	r2, #3
	mov	r1, r0
	blx	r3
.Ltmp432:
.LBB89_30:
	bl	__cxa_end_cleanup
.LBB89_31:
.Ltmp433:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.32:
.LCPI89_0:
	.long	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data-(.LPC89_0+8)
.LCPI89_1:
	.long	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation-(.LPC89_1+8)
.LCPI89_2:
.Ltmp488:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC89_2+8)-.Ltmp488)
.LCPI89_3:
.Ltmp489:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC89_3+8)-.Ltmp489)
.LCPI89_4:
.Ltmp490:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC89_4+8)-.Ltmp490)
.Lfunc_end89:
	.size	_ZNSt7promiseIiE24set_value_at_thread_exitEOi, .Lfunc_end89-_ZNSt7promiseIiE24set_value_at_thread_exitEOi
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table89:
.Lexception30:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase21-.Lttbaseref21
.Lttbaseref21:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end30-.Lcst_begin30
.Lcst_begin30:
	.uleb128 .Ltmp428-.Lfunc_begin30        @ >> Call Site 1 <<
	.uleb128 .Ltmp429-.Ltmp428              @   Call between .Ltmp428 and .Ltmp429
	.uleb128 .Ltmp430-.Lfunc_begin30        @     jumps to .Ltmp430
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp429-.Lfunc_begin30        @ >> Call Site 2 <<
	.uleb128 .Ltmp434-.Ltmp429              @   Call between .Ltmp429 and .Ltmp434
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp434-.Lfunc_begin30        @ >> Call Site 3 <<
	.uleb128 .Ltmp435-.Ltmp434              @   Call between .Ltmp434 and .Ltmp435
	.uleb128 .Ltmp436-.Lfunc_begin30        @     jumps to .Ltmp436
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp435-.Lfunc_begin30        @ >> Call Site 4 <<
	.uleb128 .Ltmp431-.Ltmp435              @   Call between .Ltmp435 and .Ltmp431
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp431-.Lfunc_begin30        @ >> Call Site 5 <<
	.uleb128 .Ltmp432-.Ltmp431              @   Call between .Ltmp431 and .Ltmp432
	.uleb128 .Ltmp433-.Lfunc_begin30        @     jumps to .Ltmp433
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp432-.Lfunc_begin30        @ >> Call Site 6 <<
	.uleb128 .Lfunc_end89-.Ltmp432          @   Call between .Ltmp432 and .Lfunc_end89
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end30:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase21:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,"axG",%progbits,_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,comdat
	.weak	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E @ -- Begin function _ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
	.p2align	2
	.type	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E,%function
	.code	32                              @ @_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E:
.Lfunc_begin31:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	.pad	#48
	sub	sp, sp, #48
	mov	r6, r0
	mov	r8, #0
	mov	r0, #16
	mov	r9, r2
	mov	r7, r1
	strb	r8, [sp, #31]
	bl	_Znwj
	str	r8, [r0, #8]
	mov	r5, r0
	str	r8, [r0, #12]
	str	r0, [sp, #24]
	str	r8, [sp, #20]
	ldr	r0, .LCPI90_2
	str	r6, [sp, #12]
.LPC90_2:
	add	r0, pc, r0
	str	r0, [sp, #16]
	add	r0, sp, #31
	str	r0, [sp, #4]
	add	r0, sp, #4
	str	r0, [sp, #44]
	add	r0, sp, #8
	str	r0, [sp, #40]
	add	r0, sp, #12
	str	r0, [sp, #36]
	add	r0, sp, #16
	str	r0, [sp, #32]
	str	r7, [sp, #8]
	ldr	r0, .LCPI90_0
	ldr	r2, .LCPI90_3
.LPC90_0:
	ldr	r1, [pc, r0]
.LPC90_3:
	add	r2, pc, r2
	bl	__aeabi_read_tp
	mov	r4, r0
	mov	r7, r0
	ldr	r0, .LCPI90_1
	str	r2, [r4, r1]!
	add	r1, sp, #32
.LPC90_1:
	ldr	r0, [pc, r0]
	str	r1, [r7, r0]!
.Ltmp437:
	ldr	r1, .LCPI90_4
	add	r0, r6, #16
.LPC90_4:
	ldr	r1, [pc, r1]
	bl	pthread_once
.Ltmp438:
@ %bb.1:
	cmp	r0, #0
	bne	.LBB90_12
@ %bb.2:
	ldrb	r1, [sp, #31]
	mov	r0, #0
	str	r0, [r7]
	cmp	r1, #0
	str	r0, [r4]
	beq	.LBB90_14
@ %bb.3:
	ldrd	r2, r3, [r9]
	str	r0, [r9]
	str	r0, [r9, #4]
	ldr	r0, [r5, #12]
	str	r2, [r5, #8]
	cmp	r0, #0
	str	r3, [r5, #12]
	beq	.LBB90_7
@ %bb.4:
	ldr	r2, .LCPI90_5
	add	r1, r0, #8
.LPC90_5:
	ldr	r2, [pc, r2]
	ldrb	r2, [r2]
	cmp	r2, #0
	beq	.LBB90_9
@ %bb.5:
	ldr	r2, [r1]
	sub	r3, r2, #1
	str	r3, [r1]
	cmp	r2, #1
	bne	.LBB90_7
.LBB90_6:
	ldr	r1, [r0]
	ldr	r1, [r1, #12]
	blx	r1
.LBB90_7:
	ldr	r0, [sp, #24]
.Ltmp442:
	bl	_ZNSt13__future_base13_State_baseV211_Make_ready6_M_setEv
.Ltmp443:
@ %bb.8:
	add	sp, sp, #48
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB90_9:
	dmb	ish
.LBB90_10:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r7, r3, [r1]
	cmp	r7, #0
	bne	.LBB90_10
@ %bb.11:
	dmb	ish
	cmp	r2, #1
	beq	.LBB90_6
	b	.LBB90_7
.LBB90_12:
.Ltmp439:
	bl	_ZSt20__throw_system_errori
.Ltmp440:
@ %bb.13:
.LBB90_14:
.Ltmp444:
	mov	r0, #2
	bl	_ZSt20__throw_future_errori
.Ltmp445:
@ %bb.15:
.LBB90_16:
.Ltmp446:
	b	.LBB90_18
.LBB90_17:
.Ltmp441:
	str	r8, [r7]
	str	r8, [r4]
.LBB90_18:
	add	r0, sp, #24
	bl	_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.19:
.LCPI90_0:
.Ltmp491:
	.long	_ZSt11__once_call(GOTTPOFF)-((.LPC90_0+8)-.Ltmp491)
.LCPI90_1:
.Ltmp492:
	.long	_ZSt15__once_callable(GOTTPOFF)-((.LPC90_1+8)-.Ltmp492)
.LCPI90_2:
	.long	_ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb-(.LPC90_2+8)
.LCPI90_3:
	.long	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv-(.LPC90_3+8)
.LCPI90_4:
.Ltmp493:
	.long	__once_proxy(GOT_PREL)-((.LPC90_4+8)-.Ltmp493)
.LCPI90_5:
.Ltmp494:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC90_5+8)-.Ltmp494)
.Lfunc_end90:
	.size	_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E, .Lfunc_end90-_ZNSt13__future_base13_State_baseV221_M_set_delayed_resultESt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEESt8weak_ptrIS0_E
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table90:
.Lexception31:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end31-.Lcst_begin31
.Lcst_begin31:
	.uleb128 .Lfunc_begin31-.Lfunc_begin31  @ >> Call Site 1 <<
	.uleb128 .Ltmp437-.Lfunc_begin31        @   Call between .Lfunc_begin31 and .Ltmp437
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp437-.Lfunc_begin31        @ >> Call Site 2 <<
	.uleb128 .Ltmp438-.Ltmp437              @   Call between .Ltmp437 and .Ltmp438
	.uleb128 .Ltmp441-.Lfunc_begin31        @     jumps to .Ltmp441
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp438-.Lfunc_begin31        @ >> Call Site 3 <<
	.uleb128 .Ltmp442-.Ltmp438              @   Call between .Ltmp438 and .Ltmp442
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp442-.Lfunc_begin31        @ >> Call Site 4 <<
	.uleb128 .Ltmp443-.Ltmp442              @   Call between .Ltmp442 and .Ltmp443
	.uleb128 .Ltmp446-.Lfunc_begin31        @     jumps to .Ltmp446
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp439-.Lfunc_begin31        @ >> Call Site 5 <<
	.uleb128 .Ltmp440-.Ltmp439              @   Call between .Ltmp439 and .Ltmp440
	.uleb128 .Ltmp441-.Lfunc_begin31        @     jumps to .Ltmp441
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp444-.Lfunc_begin31        @ >> Call Site 6 <<
	.uleb128 .Ltmp445-.Ltmp444              @   Call between .Ltmp444 and .Ltmp445
	.uleb128 .Ltmp446-.Lfunc_begin31        @     jumps to .Ltmp446
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp445-.Lfunc_begin31        @ >> Call Site 7 <<
	.uleb128 .Lfunc_end90-.Ltmp445          @   Call between .Ltmp445 and .Lfunc_end90
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end31:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev,"axG",%progbits,_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev,comdat
	.weak	_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev @ -- Begin function _ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev
	.p2align	2
	.type	_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev,%function
	.code	32                              @ @_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev
_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev:
	.fnstart
@ %bb.0:
	mov	r1, r0
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.LBB91_6
@ %bb.1:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	mov	r6, r1
	ldr	r1, [r0, #12]
	cmp	r1, #0
	beq	.LBB91_5
@ %bb.2:
	ldr	r3, .LCPI91_0
	add	r2, r1, #8
.LPC91_0:
	ldr	r3, [pc, r3]
	ldrb	r3, [r3]
	cmp	r3, #0
	beq	.LBB91_7
@ %bb.3:
	ldr	r3, [r2]
	sub	r5, r3, #1
	str	r5, [r2]
	cmp	r3, #1
	bne	.LBB91_5
.LBB91_4:
	ldr	r2, [r1]
	mov	r5, r0
	mov	r0, r1
	ldr	r2, [r2, #12]
	blx	r2
	mov	r0, r5
.LBB91_5:
	bl	_ZdlPv
	mov	r1, r6
	pop	{r4, r5, r6, lr}
.LBB91_6:
	mov	r0, #0
	str	r0, [r1]
	mov	r0, r1
	bx	lr
.LBB91_7:
	dmb	ish
.LBB91_8:                               @ =>This Inner Loop Header: Depth=1
	ldrex	r3, [r2]
	sub	r5, r3, #1
	strex	r4, r5, [r2]
	cmp	r4, #0
	bne	.LBB91_8
@ %bb.9:
	dmb	ish
	cmp	r3, #1
	beq	.LBB91_4
	b	.LBB91_5
	.p2align	2
@ %bb.10:
.LCPI91_0:
.Ltmp495:
	.long	__libc_single_threaded(GOT_PREL)-((.LPC91_0+8)-.Ltmp495)
.Lfunc_end91:
	.size	_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev, .Lfunc_end91-_ZNSt10unique_ptrINSt13__future_base13_State_baseV211_Make_readyESt14default_deleteIS2_EED2Ev
	.fnend
                                        @ -- End function
	.section	.text._ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data,"axG",%progbits,_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data,comdat
	.weak	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data @ -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data
	.p2align	2
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data,%function
	.code	32                              @ @_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data:
	.fnstart
@ %bb.0:
	.save	{r5, lr}
	push	{r5, lr}
	ldm	r1, {r2, r5}
	mov	r3, #1
	ldr	r1, [r2, #8]
	str	r1, [r0]
	strb	r3, [r1, #12]
	ldr	r3, [r5]
	str	r3, [r1, #8]
	mov	r3, #0
	str	r3, [r2, #8]
	pop	{r5, pc}
.Lfunc_end92:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data, .Lfunc_end92-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data
	.fnend
                                        @ -- End function
	.section	.text._ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation,"axG",%progbits,_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation,comdat
	.weak	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation @ -- Begin function _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation
	.p2align	2
	.type	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation,%function
	.code	32                              @ @_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation
_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation:
	.fnstart
@ %bb.0:
	cmp	r2, #2
	beq	.LBB93_5
@ %bb.1:
	cmp	r2, #1
	beq	.LBB93_4
@ %bb.2:
	cmp	r2, #0
	bne	.LBB93_6
@ %bb.3:
	ldr	r1, .LCPI93_0
.LPC93_0:
	add	r1, pc, r1
.LBB93_4:
	str	r1, [r0]
	mov	r0, #0
	bx	lr
.LBB93_5:
	ldrd	r2, r3, [r1]
	strd	r2, r3, [r0]
.LBB93_6:
	mov	r0, #0
	bx	lr
	.p2align	2
@ %bb.7:
.LCPI93_0:
	.long	_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE-(.LPC93_0+8)
.Lfunc_end93:
	.size	_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation, .Lfunc_end93-_ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt6thread6_StateD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end94:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev, .Lfunc_end94-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv:
.Lfunc_begin32:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	ldrd	r2, r3, [r0, #4]
	ldr	r0, .LCPI95_0
	str	r3, [sp, #4]
	ldr	r3, .LCPI95_2
.LPC95_0:
	ldr	r1, [pc, r0]
.LPC95_2:
	add	r3, pc, r3
	bl	__aeabi_read_tp
	mov	r5, r0
	mov	r4, r0
	ldr	r0, .LCPI95_1
	str	r3, [r5, r1]!
	add	r1, sp, #4
.LPC95_1:
	ldr	r0, [pc, r0]
	str	r1, [r4, r0]!
.Ltmp447:
	ldr	r1, .LCPI95_3
	mov	r0, r2
.LPC95_3:
	ldr	r1, [pc, r1]
	bl	pthread_once
.Ltmp448:
@ %bb.1:
	cmp	r0, #0
	moveq	r0, #0
	streq	r0, [r4]
	streq	r0, [r5]
	addeq	sp, sp, #8
	popeq	{r4, r5, r11, pc}
.LBB95_2:
.Ltmp449:
	bl	_ZSt20__throw_system_errori
.Ltmp450:
@ %bb.3:
.LBB95_4:
.Ltmp451:
	mov	r0, #0
	str	r0, [r4]
	str	r0, [r5]
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.5:
.LCPI95_0:
.Ltmp496:
	.long	_ZSt11__once_call(GOTTPOFF)-((.LPC95_0+8)-.Ltmp496)
.LCPI95_1:
.Ltmp497:
	.long	_ZSt15__once_callable(GOTTPOFF)-((.LPC95_1+8)-.Ltmp497)
.LCPI95_2:
	.long	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv-(.LPC95_2+8)
.LCPI95_3:
.Ltmp498:
	.long	__once_proxy(GOT_PREL)-((.LPC95_3+8)-.Ltmp498)
.Lfunc_end95:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv, .Lfunc_end95-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table95:
.Lexception32:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end32-.Lcst_begin32
.Lcst_begin32:
	.uleb128 .Lfunc_begin32-.Lfunc_begin32  @ >> Call Site 1 <<
	.uleb128 .Ltmp447-.Lfunc_begin32        @   Call between .Lfunc_begin32 and .Ltmp447
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp447-.Lfunc_begin32        @ >> Call Site 2 <<
	.uleb128 .Ltmp450-.Ltmp447              @   Call between .Ltmp447 and .Ltmp450
	.uleb128 .Ltmp451-.Lfunc_begin32        @     jumps to .Ltmp451
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp450-.Lfunc_begin32        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end95-.Ltmp450          @   Call between .Ltmp450 and .Lfunc_end95
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end32:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv
	.type	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv,%function
	.code	32                              @ @"_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv"
_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	ldr	r0, .LCPI96_0
.LPC96_0:
	ldr	r1, [pc, r0]
	bl	__aeabi_read_tp
	ldr	r0, [r0, r1]
	mov	r4, sp
	ldr	r5, [r0]
	movw	r0, #33920
	movt	r0, #30
	str	r0, [sp, #4]
	mov	r0, #0
	str	r0, [sp]
.LBB96_1:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r4
	bl	nanosleep
	cmn	r0, #1
	bne	.LBB96_3
@ %bb.2:                                @   in Loop: Header=BB96_1 Depth=1
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	beq	.LBB96_1
.LBB96_3:
	ldr	r0, [r5]
	ldr	r1, [r0]
	add	r1, r1, #1
	str	r1, [r0]
	add	sp, sp, #8
	pop	{r4, r5, r11, pc}
	.p2align	2
@ %bb.4:
.LCPI96_0:
.Ltmp499:
	.long	_ZSt15__once_callable(GOTTPOFF)-((.LPC96_0+8)-.Ltmp499)
.Lfunc_end96:
	.size	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv, .Lfunc_end96-_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt6thread6_StateD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end97:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev, .Lfunc_end97-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv:
.Lfunc_begin33:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	ldrd	r2, r3, [r0, #4]
	ldr	r0, .LCPI98_0
	str	r3, [sp, #4]
	ldr	r3, .LCPI98_2
.LPC98_0:
	ldr	r1, [pc, r0]
.LPC98_2:
	add	r3, pc, r3
	bl	__aeabi_read_tp
	mov	r5, r0
	mov	r4, r0
	ldr	r0, .LCPI98_1
	str	r3, [r5, r1]!
	add	r1, sp, #4
.LPC98_1:
	ldr	r0, [pc, r0]
	str	r1, [r4, r0]!
.Ltmp452:
	ldr	r1, .LCPI98_3
	mov	r0, r2
.LPC98_3:
	ldr	r1, [pc, r1]
	bl	pthread_once
.Ltmp453:
@ %bb.1:
	cmp	r0, #0
	moveq	r0, #0
	streq	r0, [r4]
	streq	r0, [r5]
	addeq	sp, sp, #8
	popeq	{r4, r5, r11, pc}
.LBB98_2:
.Ltmp454:
	bl	_ZSt20__throw_system_errori
.Ltmp455:
@ %bb.3:
.LBB98_4:
.Ltmp456:
	mov	r0, #0
	str	r0, [r4]
	str	r0, [r5]
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.5:
.LCPI98_0:
.Ltmp500:
	.long	_ZSt11__once_call(GOTTPOFF)-((.LPC98_0+8)-.Ltmp500)
.LCPI98_1:
.Ltmp501:
	.long	_ZSt15__once_callable(GOTTPOFF)-((.LPC98_1+8)-.Ltmp501)
.LCPI98_2:
	.long	_ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv-(.LPC98_2+8)
.LCPI98_3:
.Ltmp502:
	.long	__once_proxy(GOT_PREL)-((.LPC98_3+8)-.Ltmp502)
.Lfunc_end98:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv, .Lfunc_end98-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table98:
.Lexception33:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end33-.Lcst_begin33
.Lcst_begin33:
	.uleb128 .Lfunc_begin33-.Lfunc_begin33  @ >> Call Site 1 <<
	.uleb128 .Ltmp452-.Lfunc_begin33        @   Call between .Lfunc_begin33 and .Ltmp452
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp452-.Lfunc_begin33        @ >> Call Site 2 <<
	.uleb128 .Ltmp455-.Ltmp452              @   Call between .Ltmp452 and .Ltmp455
	.uleb128 .Ltmp456-.Lfunc_begin33        @     jumps to .Ltmp456
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp455-.Lfunc_begin33        @ >> Call Site 3 <<
	.uleb128 .Lfunc_end98-.Ltmp455          @   Call between .Ltmp455 and .Lfunc_end98
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end33:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt6thread6_StateD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end99:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev, .Lfunc_end99-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv:
.Lfunc_begin34:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	.pad	#8
	sub	sp, sp, #8
	ldr	r3, [r0, #4]
	mov	r4, r0
	str	r3, [sp, #4]
	ldr	r1, .LCPI100_0
	and	r0, r3, #60
.LPC100_0:
	add	r1, pc, r1
	add	r0, r1, r0, lsl #5
	str	r0, [sp]
	dmb	ish
.LBB100_1:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	add	r1, r1, #1
	strex	r2, r1, [r0]
	cmp	r2, #0
	bne	.LBB100_1
@ %bb.2:
	dmb	ish
.Ltmp457:
	mov	r0, sp
	mov	r1, #0
	mov	r2, #5
	bl	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_
.Ltmp458:
@ %bb.3:
	ldr	r0, [sp]
	dmb	ish
.LBB100_4:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r1, r1, #1
	strex	r2, r1, [r0]
	cmp	r2, #0
	bne	.LBB100_4
@ %bb.5:
	ldr	r0, [r4, #4]
	ldr	r1, [r0]
	dmb	ish
	ldr	r0, .LCPI100_1
.LPC100_1:
	add	r0, pc, r0
	bl	printf
	add	sp, sp, #8
	pop	{r4, pc}
.LBB100_6:
.Ltmp459:
	bl	__clang_call_terminate
	.p2align	2
@ %bb.7:
.LCPI100_0:
	.long	_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w-(.LPC100_0+8)
.LCPI100_1:
	.long	.L.str.19-(.LPC100_1+8)
.Lfunc_end100:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv, .Lfunc_end100-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table100:
.Lexception34:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase22-.Lttbaseref22
.Lttbaseref22:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end34-.Lcst_begin34
.Lcst_begin34:
	.uleb128 .Ltmp457-.Lfunc_begin34        @ >> Call Site 1 <<
	.uleb128 .Ltmp458-.Ltmp457              @   Call between .Ltmp457 and .Ltmp458
	.uleb128 .Ltmp459-.Lfunc_begin34        @     jumps to .Ltmp459
	.byte	1                               @   On action: 1
.Lcst_end34:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase22:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_,"axG",%progbits,_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_,comdat
	.weak	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_ @ -- Begin function _ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_
	.p2align	2
	.type	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_,%function
	.code	32                              @ @_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_
_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_:
.Lfunc_begin35:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	mov	r10, r3
	mov	r11, r2
	mov	r6, r1
	mov	r9, r0
	mov	r8, #0
	mov	r4, #1
	mov	r5, #0
	b	.LBB101_3
.LBB101_1:                              @   in Loop: Header=BB101_3 Depth=1
	ldr	r0, [r10]
	dmb	ish
.LBB101_2:                              @   in Loop: Header=BB101_3 Depth=1
	cmp	r0, r6
	mov	r4, #1
	mov	r5, #0
	bne	.LBB101_14
.LBB101_3:                              @ =>This Inner Loop Header: Depth=1
	sub	r7, r11, #1
	cmp	r7, #2
	blo	.LBB101_5
@ %bb.4:                                @   in Loop: Header=BB101_3 Depth=1
	cmp	r11, #5
	bne	.LBB101_6
.LBB101_5:                              @   in Loop: Header=BB101_3 Depth=1
	ldr	r0, [r10]
	dmb	ish
	cmp	r0, r6
	beq	.LBB101_7
	b	.LBB101_8
.LBB101_6:                              @   in Loop: Header=BB101_3 Depth=1
	ldr	r0, [r10]
	cmp	r0, r6
	bne	.LBB101_8
.LBB101_7:                              @   in Loop: Header=BB101_3 Depth=1
	cmp	r5, #15
	mov	r4, #0
	movwlo	r4, #1
	bl	sched_yield
	add	r5, r5, #1
	cmp	r5, #16
	bne	.LBB101_3
.LBB101_8:                              @   in Loop: Header=BB101_3 Depth=1
	tst	r4, #1
	bne	.LBB101_14
@ %bb.9:                                @   in Loop: Header=BB101_3 Depth=1
	ldr	r1, [r9, #4]
	mov	r0, #240
	mov	r2, #0
	mov	r3, r6
	str	r8, [sp]
	bl	syscall
	cmp	r0, #0
	beq	.LBB101_11
@ %bb.10:                               @   in Loop: Header=BB101_3 Depth=1
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	cmpne	r0, #11
	bne	.LBB101_15
.LBB101_11:                             @   in Loop: Header=BB101_3 Depth=1
	cmp	r7, #2
	blo	.LBB101_1
@ %bb.12:                               @   in Loop: Header=BB101_3 Depth=1
	cmp	r11, #5
	beq	.LBB101_1
@ %bb.13:                               @   in Loop: Header=BB101_3 Depth=1
	ldr	r0, [r10]
	b	.LBB101_2
.LBB101_14:
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB101_15:
.Ltmp460:
	bl	_ZSt20__throw_system_errori
.Ltmp461:
@ %bb.16:
.LBB101_17:
.Ltmp462:
	bl	__clang_call_terminate
.Lfunc_end101:
	.size	_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_, .Lfunc_end101-_ZNSt8__detail8__waiterISt17integral_constantIbLb1EEE12_M_do_wait_vIiZNKSt13__atomic_baseIiE4waitEiSt12memory_orderEUlvE_EEvT_T0_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table101:
.Lexception35:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase23-.Lttbaseref23
.Lttbaseref23:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end35-.Lcst_begin35
.Lcst_begin35:
	.uleb128 .Ltmp460-.Lfunc_begin35        @ >> Call Site 1 <<
	.uleb128 .Ltmp461-.Ltmp460              @   Call between .Ltmp460 and .Ltmp461
	.uleb128 .Ltmp462-.Lfunc_begin35        @     jumps to .Ltmp462
	.byte	1                               @   On action: 1
.Lcst_end35:
	.byte	1                               @ >> Action Record 1 <<
                                        @   Catch TypeInfo 1
	.byte	0                               @   No further actions
	.p2align	2
                                        @ >> Catch TypeInfos <<
	.long	0                               @ TypeInfo 1
.Lttbase23:
	.p2align	2
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt6thread6_StateD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end102:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev, .Lfunc_end102-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	mov	r4, r0
	mov	r6, #0
	movw	r7, #30000
.LBB103_1:                              @ =>This Loop Header: Depth=1
                                        @     Child Loop BB103_2 Depth 2
	ldr	r5, [r4, #4]
.LBB103_2:                              @   Parent Loop BB103_1 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	mov	r0, r5
	bl	pthread_rwlock_rdlock
	cmp	r0, #11
	beq	.LBB103_2
@ %bb.3:                                @   in Loop: Header=BB103_1 Depth=1
	cmp	r0, #35
	beq	.LBB103_6
@ %bb.4:                                @   in Loop: Header=BB103_1 Depth=1
	ldrd	r0, r1, [r4, #8]
	ldr	r1, [r1]
	ldr	r2, [r0]
	cmp	r1, r7
	orreq	r2, r2, #1
	str	r2, [r0]
	mov	r0, r5
	bl	pthread_rwlock_unlock
	add	r6, r6, #1
	cmp	r6, #200
	bne	.LBB103_1
@ %bb.5:
	pop	{r4, r5, r6, r7, r11, pc}
.LBB103_6:
	mov	r0, #35
	bl	_ZSt20__throw_system_errori
.Lfunc_end103:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv, .Lfunc_end103-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev:
	.fnstart
@ %bb.0:
	ldr	r1, .LCPI104_0
.LPC104_0:
	add	r1, pc, r1
	add	r1, r1, #8
	str	r1, [r0]
	ldr	r1, [r0, #4]
	cmp	r1, #0
	beq	.LBB104_6
@ %bb.1:
	.save	{r4, lr}
	push	{r4, lr}
	dmb	ish
.LBB104_2:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r2, [r1]
	sub	r3, r2, #1
	strex	r4, r3, [r1]
	cmp	r4, #0
	bne	.LBB104_2
@ %bb.3:
	cmp	r2, #1
	dmb	ish
	bne	.LBB104_5
@ %bb.4:
	mov	r4, r0
	mov	r0, r1
	bl	_ZdlPv
	mov	r0, r4
.LBB104_5:
	pop	{r4, lr}
.LBB104_6:
	b	_ZNSt6thread6_StateD2Ev
	.p2align	2
@ %bb.7:
.LCPI104_0:
	.long	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE-(.LPC104_0+8)
.Lfunc_end104:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev, .Lfunc_end104-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .LCPI105_0
.LPC105_0:
	add	r0, pc, r0
	add	r0, r0, #8
	str	r0, [r4]
	ldr	r0, [r4, #4]
	cmp	r0, #0
	beq	.LBB105_5
@ %bb.1:
	dmb	ish
.LBB105_2:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r1, [r0]
	sub	r2, r1, #1
	strex	r3, r2, [r0]
	cmp	r3, #0
	bne	.LBB105_2
@ %bb.3:
	cmp	r1, #1
	dmb	ish
	bne	.LBB105_5
@ %bb.4:
	bl	_ZdlPv
.LBB105_5:
	mov	r0, r4
	bl	_ZNSt6thread6_StateD2Ev
	pop	{r4, lr}
	b	_ZdlPv
	.p2align	2
@ %bb.6:
.LCPI105_0:
	.long	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE-(.LPC105_0+8)
.Lfunc_end105:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev, .Lfunc_end105-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	ldr	r4, [r0, #4]
	mov	r1, #0
	str	r1, [r0, #4]
	b	.LBB106_2
.LBB106_1:                              @   in Loop: Header=BB106_2 Depth=1
	bl	sched_yield
.LBB106_2:                              @ =>This Inner Loop Header: Depth=1
	cmp	r4, #0
	beq	.LBB106_1
@ %bb.3:                                @   in Loop: Header=BB106_2 Depth=1
	ldr	r0, [r4, #4]
	dmb	ish
	tst	r0, #1
	beq	.LBB106_1
@ %bb.4:
	ldr	r0, .LCPI106_0
.LPC106_0:
	add	r0, pc, r0
	bl	puts
	dmb	ish
.LBB106_5:                              @ =>This Inner Loop Header: Depth=1
	ldrex	r0, [r4]
	sub	r1, r0, #1
	strex	r2, r1, [r4]
	cmp	r2, #0
	bne	.LBB106_5
@ %bb.6:
	cmp	r0, #1
	dmb	ish
	popne	{r4, pc}
.LBB106_7:
	mov	r0, r4
	pop	{r4, lr}
	b	_ZdlPv
	.p2align	2
@ %bb.8:
.LCPI106_0:
	.long	.Lstr.22-(.LPC106_0+8)
.Lfunc_end106:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv, .Lfunc_end106-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt6thread6_StateD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end107:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev, .Lfunc_end107-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv:
	.fnstart
@ %bb.0:
.LBB108_1:                              @ =>This Inner Loop Header: Depth=1
	ldr	r1, [r0, #4]
	ldr	r1, [r1]
	dmb	ish
	cmp	r1, #0
	beq	.LBB108_1
@ %bb.2:
	ldr	r0, .LCPI108_0
.LPC108_0:
	add	r0, pc, r0
	b	puts
	.p2align	2
@ %bb.3:
.LCPI108_0:
	.long	.Lstr.23-(.LPC108_0+8)
.Lfunc_end108:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv, .Lfunc_end108-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZNSt6thread6_StateD2Ev
	pop	{r11, lr}
	b	_ZdlPv
.Lfunc_end109:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev, .Lfunc_end109-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv,%function
	.code	32                              @ @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv"
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv:
	.fnstart
@ %bb.0:
	bx	lr
.Lfunc_end110:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv, .Lfunc_end110-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	_ZTH4textB5cxx11                @ -- Begin function _ZTH4textB5cxx11
	.p2align	2
	.type	_ZTH4textB5cxx11,%function
	.code	32                              @ @_ZTH4textB5cxx11
_ZTH4textB5cxx11:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	ldr	r1, .LCPI111_0
	bl	__aeabi_read_tp
	ldrb	r0, [r0, r1]
	cmp	r0, #0
	popne	{r4, r5, r11, pc}
.LBB111_1:
	mov	r2, #1
	bl	__aeabi_read_tp
	strb	r2, [r0, r1]
	mov	r4, r0
	movw	r2, #29811
	ldr	r0, .LCPI111_1
	movt	r2, #29281
	add	r1, r4, r0
	mov	r3, r1
	str	r2, [r3, #8]!
	str	r3, [r4, r0]
	mov	r0, #116
	strh	r0, [r1, #12]
	mov	r0, #5
	str	r0, [r1, #4]
	ldr	r0, .LCPI111_3
	ldr	r5, .LCPI111_4
.LPC111_0:
	add	r0, pc, r0
.LPC111_1:
	add	r5, pc, r5
	mov	r2, r5
	bl	__cxa_thread_atexit
	ldr	r0, .LCPI111_2
	mov	r2, r5
	add	r1, r4, r0
	ldr	r0, .LCPI111_5
.LPC111_2:
	add	r0, pc, r0
	pop	{r4, r5, r11, lr}
	b	__cxa_thread_atexit
	.p2align	2
@ %bb.2:
.LCPI111_0:
	.long	__tls_guard(TPOFF)
.LCPI111_1:
	.long	_Z4textB5cxx11(TPOFF)
.LCPI111_2:
	.long	loud(TPOFF)
.LCPI111_3:
	.long	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev-(.LPC111_0+8)
.LCPI111_4:
	.long	__dso_handle-(.LPC111_1+8)
.LCPI111_5:
	.long	_ZN4LoudD2Ev-(.LPC111_2+8)
.Lfunc_end111:
	.size	_ZTH4textB5cxx11, .Lfunc_end111-_ZTH4textB5cxx11
	.fnend
                                        @ -- End function
	.section	.text._ZTW3own,"axG",%progbits,_ZTW3own,comdat
	.hidden	_ZTW3own                        @ -- Begin function _ZTW3own
	.weak	_ZTW3own
	.p2align	2
	.type	_ZTW3own,%function
	.code	32                              @ @_ZTW3own
_ZTW3own:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r1, .LCPI112_0
	bl	__aeabi_read_tp
	add	r0, r0, r1
	pop	{r11, pc}
	.p2align	2
@ %bb.1:
.LCPI112_0:
	.long	own(TPOFF)
.Lfunc_end112:
	.size	_ZTW3own, .Lfunc_end112-_ZTW3own
	.fnend
                                        @ -- End function
	.type	own,%object                     @ @own
	.section	.tdata,"awT",%progbits
	.globl	own
	.p2align	2, 0x0
own:
	.long	7                               @ 0x7
	.size	own, 4

	.type	_Z4textB5cxx11,%object          @ @_Z4textB5cxx11
	.section	.tbss,"awT",%nobits
	.globl	_Z4textB5cxx11
	.p2align	3, 0x0
_Z4textB5cxx11:
	.zero	24
	.size	_Z4textB5cxx11, 24

	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"start"
	.size	.L.str, 6

	.hidden	__dso_handle
	.type	loud,%object                    @ @loud
	.section	.tbss,"awT",%nobits
	.globl	loud
	.p2align	2, 0x0
loud:
	.zero	4
	.size	loud, 4

	.type	.L.str.2,%object                @ @.str.2
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.2:
	.asciz	"%d %ld %d %s\n"
	.size	.L.str.2, 14

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"%zu\n"
	.size	.L.str.3, 5

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"%d\n"
	.size	.L.str.4, 4

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"%d %d\n"
	.size	.L.str.6, 7

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"basic_string::_M_create"
	.size	.L.str.8, 24

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"gone %d\n"
	.size	.L.str.9, 9

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE,%object @ @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE:
	.long	0
	.long	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE
	.long	_ZNSt6thread6_StateD2Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE,%object @ @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE"
	.section	.rodata,"a",%progbits
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE, 65

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE,%object @ @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE
	.long	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE, 12

	.type	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits,%object @ @__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
	.section	.rodata.str1.1,"aMS",%progbits,1
.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits:
	.asciz	"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.size	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits, 201

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"basic_string::append"
	.size	.L.str.11, 21

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"basic_string::_M_replace"
	.size	.L.str.13, 25

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"vector::_M_realloc_insert"
	.size	.L.str.15, 26

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE,%object @ @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE:
	.long	0
	.long	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE
	.long	_ZNSt6thread6_StateD2Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEED0Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE,%object @ @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE"
	.section	.rodata,"a",%progbits
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE, 65

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE,%object @ @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE
	.long	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE, 12

	.type	_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w,%object @ @_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	.section	.bss._ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w,"awG",%nobits,_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w,comdat
	.weak	_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	.p2align	6, 0x0
_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w:
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.long	0                               @ 0x0
	.zero	60
	.size	_ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w, 2048

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE,%object @ @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE:
	.long	0
	.long	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE
	.long	_ZNSt6thread6_StateD2Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEED0Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE,%object @ @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE"
	.section	.rodata,"a",%progbits
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE, 65

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE,%object @ @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE
	.long	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE, 12

	.type	.L.str.16,%object               @ @.str.16
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.16:
	.asciz	"cannot create std::deque larger than max_size()"
	.size	.L.str.16, 48

	.type	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @"_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.long	0
	.long	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.long	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 28

	.type	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @"_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.rodata,"a",%progbits
_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 151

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

	.type	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @"_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.long	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 12

	.type	_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE,%object @ @"_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
	.p2align	2, 0x0
_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE:
	.long	0
	.long	_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE
	.long	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED2Ev
	.long	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiED0Ev
	.long	_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv
	.long	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE, 24

	.type	_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE,%object @ @"_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
	.section	.rodata,"a",%progbits
_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE:
	.asciz	"NSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
	.size	_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE, 88

	.type	_ZTSNSt13__future_base21_Async_state_commonV2E,%object @ @_ZTSNSt13__future_base21_Async_state_commonV2E
	.section	.rodata._ZTSNSt13__future_base21_Async_state_commonV2E,"aG",%progbits,_ZTSNSt13__future_base21_Async_state_commonV2E,comdat
	.weak	_ZTSNSt13__future_base21_Async_state_commonV2E
_ZTSNSt13__future_base21_Async_state_commonV2E:
	.asciz	"NSt13__future_base21_Async_state_commonV2E"
	.size	_ZTSNSt13__future_base21_Async_state_commonV2E, 43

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

	.type	_ZTINSt13__future_base21_Async_state_commonV2E,%object @ @_ZTINSt13__future_base21_Async_state_commonV2E
	.section	.data.rel.ro._ZTINSt13__future_base21_Async_state_commonV2E,"awG",%progbits,_ZTINSt13__future_base21_Async_state_commonV2E,comdat
	.weak	_ZTINSt13__future_base21_Async_state_commonV2E
	.p2align	2, 0x0
_ZTINSt13__future_base21_Async_state_commonV2E:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt13__future_base21_Async_state_commonV2E
	.long	_ZTINSt13__future_base13_State_baseV2E
	.size	_ZTINSt13__future_base21_Async_state_commonV2E, 12

	.type	_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE,%object @ @"_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE
	.long	_ZTINSt13__future_base21_Async_state_commonV2E
	.size	_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE, 12

	.type	_ZTVNSt13__future_base21_Async_state_commonV2E,%object @ @_ZTVNSt13__future_base21_Async_state_commonV2E
	.section	.data.rel.ro._ZTVNSt13__future_base21_Async_state_commonV2E,"awG",%progbits,_ZTVNSt13__future_base21_Async_state_commonV2E,comdat
	.weak	_ZTVNSt13__future_base21_Async_state_commonV2E
	.p2align	2, 0x0
_ZTVNSt13__future_base21_Async_state_commonV2E:
	.long	0
	.long	_ZTINSt13__future_base21_Async_state_commonV2E
	.long	_ZNSt13__future_base21_Async_state_commonV2D2Ev
	.long	_ZNSt13__future_base21_Async_state_commonV2D0Ev
	.long	_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv
	.long	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base21_Async_state_commonV2E, 24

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

	.type	_ZTVNSt13__future_base7_ResultIiEE,%object @ @_ZTVNSt13__future_base7_ResultIiEE
	.section	.data.rel.ro._ZTVNSt13__future_base7_ResultIiEE,"awG",%progbits,_ZTVNSt13__future_base7_ResultIiEE,comdat
	.weak	_ZTVNSt13__future_base7_ResultIiEE
	.p2align	2, 0x0
_ZTVNSt13__future_base7_ResultIiEE:
	.long	0
	.long	_ZTINSt13__future_base7_ResultIiEE
	.long	_ZNSt13__future_base7_ResultIiE10_M_destroyEv
	.long	_ZNSt13__future_base7_ResultIiED2Ev
	.long	_ZNSt13__future_base7_ResultIiED0Ev
	.size	_ZTVNSt13__future_base7_ResultIiEE, 20

	.type	_ZTSNSt13__future_base7_ResultIiEE,%object @ @_ZTSNSt13__future_base7_ResultIiEE
	.section	.rodata._ZTSNSt13__future_base7_ResultIiEE,"aG",%progbits,_ZTSNSt13__future_base7_ResultIiEE,comdat
	.weak	_ZTSNSt13__future_base7_ResultIiEE
_ZTSNSt13__future_base7_ResultIiEE:
	.asciz	"NSt13__future_base7_ResultIiEE"
	.size	_ZTSNSt13__future_base7_ResultIiEE, 31

	.type	_ZTINSt13__future_base7_ResultIiEE,%object @ @_ZTINSt13__future_base7_ResultIiEE
	.section	.data.rel.ro._ZTINSt13__future_base7_ResultIiEE,"awG",%progbits,_ZTINSt13__future_base7_ResultIiEE,comdat
	.weak	_ZTINSt13__future_base7_ResultIiEE
	.p2align	2, 0x0
_ZTINSt13__future_base7_ResultIiEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt13__future_base7_ResultIiEE
	.long	_ZTINSt13__future_base12_Result_baseE
	.size	_ZTINSt13__future_base7_ResultIiEE, 12

	.type	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE,%object @ @"_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
	.section	.rodata,"a",%progbits
_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE:
	.asciz	"NSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
	.size	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE, 141

	.type	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE,%object @ @"_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE:
	.long	_ZTVN10__cxxabiv117__class_type_infoE+8
	.long	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE
	.size	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE, 8

	.type	.L.str.17,%object               @ @.str.17
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.17:
	.asciz	"std::future_error: "
	.size	.L.str.17, 20

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE,%object @ @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE:
	.long	0
	.long	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE
	.long	_ZNSt6thread6_StateD2Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEED0Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE,%object @ @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE"
	.section	.rodata,"a",%progbits
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE, 130

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE,%object @ @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE
	.long	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE, 12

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

	.type	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @"_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.long	0
	.long	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.long	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 28

	.type	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @"_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.rodata,"a",%progbits
_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 150

	.type	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @"_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.long	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE, 12

	.type	_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE,%object @ @"_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
	.p2align	2, 0x0
_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE:
	.long	0
	.long	_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE
	.long	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED2Ev
	.long	_ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiED0Ev
	.long	_ZNSt13__future_base21_Async_state_commonV217_M_complete_asyncEv
	.long	_ZNKSt13__future_base13_State_baseV221_M_is_deferred_futureEv
	.size	_ZTVNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE, 24

	.type	_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE,%object @ @"_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
	.section	.rodata,"a",%progbits
_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE:
	.asciz	"NSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
	.size	_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE, 87

	.type	_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE,%object @ @"_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE
	.long	_ZTINSt13__future_base21_Async_state_commonV2E
	.size	_ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE, 12

	.type	.L.str.18,%object               @ @.str.18
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.18:
	.asciz	"no luck"
	.size	.L.str.18, 8

	.type	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE,%object @ @"_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
	.section	.rodata,"a",%progbits
_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE:
	.asciz	"NSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
	.size	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE, 140

	.type	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE,%object @ @"_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE:
	.long	_ZTVN10__cxxabiv117__class_type_infoE+8
	.long	_ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE
	.size	_ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE, 8

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE,%object @ @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE"
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE:
	.long	0
	.long	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE
	.long	_ZNSt6thread6_StateD2Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEED0Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE,%object @ @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE"
	.section	.rodata,"a",%progbits
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE, 129

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE,%object @ @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE
	.long	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE, 12

	.type	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.data.rel.ro._ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,"awG",%progbits,_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.p2align	2, 0x0
_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.long	0
	.long	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.long	_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EED2Ev
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EED0Ev
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_disposeEv
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE10_M_destroyEv
	.long	_ZNSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE14_M_get_deleterERKSt9type_info
	.size	_ZTVSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE, 28

	.type	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.rodata._ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,"aG",%progbits,_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.asciz	"St23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE"
	.size	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE, 98

	.type	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,%object @ @_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.section	.data.rel.ro._ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,"awG",%progbits,_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE,comdat
	.weak	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.p2align	2, 0x0
_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.long	_ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.size	_ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE, 12

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE,%object @ @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE:
	.long	0
	.long	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE
	.long	_ZNSt6thread6_StateD2Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEED0Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE,%object @ @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE"
	.section	.rodata,"a",%progbits
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE, 65

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE,%object @ @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE
	.long	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE, 12

	.type	_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE,%object @ @_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE
	.section	.rodata._ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE,"aG",%progbits,_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE,comdat
	.weak	_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE
_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE:
	.asciz	"NSt13__future_base13_State_baseV27_SetterIiOiEE"
	.size	_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE, 48

	.type	_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE,%object @ @_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE
	.section	.data.rel.ro._ZTINSt13__future_base13_State_baseV27_SetterIiOiEE,"awG",%progbits,_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE,comdat
	.weak	_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE
	.p2align	2, 0x0
_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE:
	.long	_ZTVN10__cxxabiv117__class_type_infoE+8
	.long	_ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE
	.size	_ZTINSt13__future_base13_State_baseV27_SetterIiOiEE, 8

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE,%object @ @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE:
	.long	0
	.long	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE
	.long	_ZNSt6thread6_StateD2Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEED0Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE,%object @ @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE"
	.section	.rodata,"a",%progbits
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE, 65

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE,%object @ @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE
	.long	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE, 12

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE,%object @ @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE"
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE:
	.long	0
	.long	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE
	.long	_ZNSt6thread6_StateD2Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEED0Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE,%object @ @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE"
	.section	.rodata,"a",%progbits
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE, 66

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE,%object @ @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE
	.long	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE, 12

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE,%object @ @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE"
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE:
	.long	0
	.long	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE
	.long	_ZNSt6thread6_StateD2Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEED0Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE,%object @ @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE"
	.section	.rodata,"a",%progbits
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE, 66

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE,%object @ @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE
	.long	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE, 12

	.type	.L.str.19,%object               @ @.str.19
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.19:
	.asciz	"woke %d\n"
	.size	.L.str.19, 9

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE,%object @ @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE:
	.long	0
	.long	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE
	.long	_ZNSt6thread6_StateD2Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEED0Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE,%object @ @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE"
	.section	.rodata,"a",%progbits
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE, 66

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE,%object @ @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE
	.long	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE, 12

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE,%object @ @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE"
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE:
	.long	0
	.long	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED2Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEED0Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE,%object @ @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE"
	.section	.rodata,"a",%progbits
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE, 79

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE,%object @ @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE
	.long	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE, 12

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE,%object @ @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE"
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE:
	.long	0
	.long	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE
	.long	_ZNSt6thread6_StateD2Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEED0Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE,%object @ @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE"
	.section	.rodata,"a",%progbits
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE, 66

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE,%object @ @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE
	.long	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE, 12

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE,%object @ @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE"
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE:
	.long	0
	.long	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE
	.long	_ZNSt6thread6_StateD2Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEED0Ev
	.long	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE,%object @ @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE"
	.section	.rodata,"a",%progbits
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE, 66

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE,%object @ @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE"
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE:
	.long	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.long	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE
	.long	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE, 12

	.type	__tls_guard,%object             @ @__tls_guard
	.section	.tbss,"awT",%nobits
__tls_guard:
	.byte	0                               @ 0x0
	.size	__tls_guard, 1

	.type	.Lstr,%object                   @ @str
	.section	.rodata.str1.1,"aMS",%progbits,1
.Lstr:
	.asciz	"mixed up"
	.size	.Lstr, 9

	.type	.Lstr.22,%object                @ @str.22
.Lstr.22:
	.asciz	"stopped"
	.size	.Lstr.22, 8

	.type	.Lstr.23,%object                @ @str.23
.Lstr.23:
	.asciz	"spun"
	.size	.Lstr.23, 5

	.section	".linker-options","e",%llvm_linker_options
	.globl	_ZTH4loud
	.type	_ZTH4loud,%function
.set _ZTH4loud, _ZTH4textB5cxx11
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym _ZNSt6thread4joinEv
	.addrsig_sym _ZNSt6thread24_M_thread_deps_never_runEv
	.addrsig_sym _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiE6_M_runEv
	.addrsig_sym _ZNSt13__future_base13_State_baseV29_M_do_setEPSt8functionIFSt10unique_ptrINS_12_Result_baseENS3_8_DeleterEEvEEPb
	.addrsig_sym __once_proxy
	.addrsig_sym _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMNSt13__future_base13_State_baseV2EFvPSt8functionIFSt10unique_ptrINS3_12_Result_baseENS7_8_DeleterEEvEEPbEJPS4_SC_SD_EEvRS_OT_DpOT0_EUlvE_EERSI_ENUlvE_8__invokeEv
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE9_M_invokeERKSt9_Any_data
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.addrsig_sym _ZNSt15__exception_ptr12__dest_thunkISt12future_errorEEvPv
	.addrsig_sym _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIMSt6threadFvvEJPS3_EEvRS_OT_DpOT0_EUlvE_EERS8_ENUlvE_8__invokeEv
	.addrsig_sym _ZNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiE6_M_runEv
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE9_M_invokeERKSt9_Any_data
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_12_Task_setterIS0_INS1_7_ResultIiEES3_ENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEEE10_M_managerERSt9_Any_dataRKSI_St18_Manager_operation
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE9_M_invokeERKSt9_Any_data
	.addrsig_sym _ZNSt17_Function_handlerIFSt10unique_ptrINSt13__future_base12_Result_baseENS2_8_DeleterEEvENS1_13_State_baseV27_SetterIiOiEEE10_M_managerERSt9_Any_dataRKSB_St18_Manager_operation
	.addrsig_sym _ZZNSt9once_flag18_Prepare_executionC1IZSt9call_onceIRZ4mainE3$_8JEEvRS_OT_DpOT0_EUlvE_EERS6_ENUlvE_8__invokeEv
	.addrsig_sym _ZTH4textB5cxx11
	.addrsig_sym __cxa_end_cleanup
	.addrsig_sym __dso_handle
	.addrsig_sym _ZTISt9exception
	.addrsig_sym _ZTISt12system_error
	.addrsig_sym _ZTVN10__cxxabiv120__si_class_type_infoE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE
	.addrsig_sym _ZTINSt6thread6_StateE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_2EEEEEE
	.addrsig_sym _ZZNSt8__detail18__waiter_pool_base6_S_forEPKvE3__w
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_4EEEEEE
	.addrsig_sym _ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTSSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTVN10__cxxabiv117__class_type_infoE
	.addrsig_sym _ZTSSt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt11_Mutex_baseILN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE
	.addrsig_sym _ZTSNSt13__future_base21_Async_state_commonV2E
	.addrsig_sym _ZTSNSt13__future_base13_State_baseV2E
	.addrsig_sym _ZTINSt13__future_base13_State_baseV2E
	.addrsig_sym _ZTINSt13__future_base21_Async_state_commonV2E
	.addrsig_sym _ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE
	.addrsig_sym _ZTSNSt13__future_base7_ResultIiEE
	.addrsig_sym _ZTINSt13__future_base12_Result_baseE
	.addrsig_sym _ZTINSt13__future_base7_ResultIiEE
	.addrsig_sym _ZTIN10__cxxabiv115__forced_unwindE
	.addrsig_sym _ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE
	.addrsig_sym _ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_5iEEEEiEE
	.addrsig_sym _ZTISt12future_error
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_5iEEEEiEEFvvEPS8_EEEEEE
	.addrsig_sym _ZTSSt19_Sp_make_shared_tag
	.addrsig_sym _ZZNSt19_Sp_make_shared_tag5_S_tiEvE5__tag
	.addrsig_sym _ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTSNSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE
	.addrsig_sym _ZTINSt13__future_base17_Async_state_implINSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE
	.addrsig_sym _ZTISt13runtime_error
	.addrsig_sym _ZTSNSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE
	.addrsig_sym _ZTINSt13__future_base12_Task_setterISt10unique_ptrINS_7_ResultIiEENS_12_Result_base8_DeleterEENSt6thread8_InvokerISt5tupleIJZ4mainE3$_6EEEEiEE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJMNSt13__future_base17_Async_state_implINS1_IS2_IJZ4mainE3$_6EEEEiEEFvvEPS8_EEEEEE
	.addrsig_sym _ZTSSt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTISt23_Sp_counted_ptr_inplaceINSt13__future_base13_State_baseV2ESaIvELN9__gnu_cxx12_Lock_policyE2EE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_7EEEEEE
	.addrsig_sym _ZTSNSt13__future_base13_State_baseV27_SetterIiOiEE
	.addrsig_sym _ZTINSt13__future_base13_State_baseV27_SetterIiOiEE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_9EEEEEE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_10EEEEEE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_11EEEEEE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_12EEEEEE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_3St10stop_tokenEEEEEE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_13EEEEEE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE4$_14EEEEEE
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

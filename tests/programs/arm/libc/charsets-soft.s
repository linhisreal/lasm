# exit: 0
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
	.file	"charsets.cpp"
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
	.pad	#620
	sub	sp, sp, #620
	add	r0, sp, #588
	mov	r1, #0
	add	r0, r0, #8
	str	r0, [sp, #20]                   @ 4-byte Spill
	add	r0, sp, #488
	add	r0, r0, #8
	str	r0, [sp, #12]                   @ 4-byte Spill
	add	r0, sp, #464
	add	r0, r0, #8
	str	r0, [sp, #16]                   @ 4-byte Spill
	add	r0, sp, #512
	add	r10, r0, #8
	add	r0, sp, #560
	add	r4, r0, #8
	add	r0, sp, #536
	add	r0, r0, #8
	str	r0, [sp, #24]                   @ 4-byte Spill
	ldr	r6, .LCPI0_0
.LPC0_0:
	add	r6, pc, r6
	b	.LBB0_2
.LBB0_1:                                @   in Loop: Header=BB0_2 Depth=1
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	add	r1, r1, #4
	cmp	r1, #124
	beq	.LBB0_48
.LBB0_2:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_4 Depth 2
	ldr	r0, .LCPI0_1
	mov	r8, #0
	str	r1, [sp, #8]                    @ 4-byte Spill
.LPC0_1:
	add	r0, pc, r0
	ldr	r0, [r0, r1]
	str	r0, [sp, #28]                   @ 4-byte Spill
	b	.LBB0_4
.LBB0_3:                                @   in Loop: Header=BB0_4 Depth=2
	ldr	r6, .LCPI0_30
	add	r8, r8, #4
	cmp	r8, #32
.LPC0_30:
	add	r6, pc, r6
	beq	.LBB0_1
.LBB0_4:                                @   Parent Loop BB0_2 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldr	r0, .LCPI0_2
	ldr	r7, [sp, #28]                   @ 4-byte Reload
.LPC0_2:
	add	r0, pc, r0
	ldr	r11, [r0, r8]
	mov	r0, r7
	ldr	r1, .LCPI0_3
.LPC0_3:
	add	r1, pc, r1
	bl	strcmp
	cmp	r0, #0
	mov	r5, r6
	beq	.LBB0_6
@ %bb.5:                                @   in Loop: Header=BB0_4 Depth=2
	ldr	r1, .LCPI0_4
	mov	r0, r7
.LPC0_4:
	add	r1, pc, r1
	bl	strcmp
	ldr	r5, .LCPI0_5
	cmp	r0, #0
.LPC0_5:
	add	r5, pc, r5
	moveq	r5, r6
.LBB0_6:                                @   in Loop: Header=BB0_4 Depth=2
	ldr	r6, [sp, #24]                   @ 4-byte Reload
	mov	r0, r5
	str	r6, [sp, #536]
	bl	strlen
	mov	r9, r0
	str	r0, [sp, #612]
	cmp	r0, #16
	mov	r0, r6
	blo	.LBB0_9
@ %bb.7:                                @   in Loop: Header=BB0_4 Depth=2
.Ltmp0:
	add	r0, sp, #536
	add	r1, sp, #612
	mov	r2, #0
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj
.Ltmp1:
@ %bb.8:                                @   in Loop: Header=BB0_4 Depth=2
	ldr	r1, [sp, #612]
	str	r0, [sp, #536]
	str	r1, [sp, #544]
.LBB0_9:                                @   in Loop: Header=BB0_4 Depth=2
	cmp	r9, #0
	beq	.LBB0_13
@ %bb.10:                               @   in Loop: Header=BB0_4 Depth=2
	cmp	r9, #1
	bne	.LBB0_12
@ %bb.11:                               @   in Loop: Header=BB0_4 Depth=2
	ldrb	r1, [r5]
	strb	r1, [r0]
	b	.LBB0_13
.LBB0_12:                               @   in Loop: Header=BB0_4 Depth=2
	mov	r1, r5
	mov	r2, r9
	bl	memcpy
.LBB0_13:                               @   in Loop: Header=BB0_4 Depth=2
	ldr	r0, [sp, #612]
	mov	r9, #0
	ldr	r1, [sp, #536]
	str	r0, [sp, #540]
	strb	r9, [r1, r0]
	mov	r0, r7
	bl	strlen
.Ltmp3:
	str	r0, [sp]
	add	r0, sp, #536
	mov	r1, #0
	mov	r2, #0
	mov	r3, r7
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp4:
@ %bb.14:                               @   in Loop: Header=BB0_4 Depth=2
	str	r4, [sp, #560]
	mov	r5, r0
	ldr	r1, [r5], #8
	cmp	r1, r5
	beq	.LBB0_16
@ %bb.15:                               @   in Loop: Header=BB0_4 Depth=2
	ldr	r2, [r0, #8]
	str	r2, [sp, #568]
	ldr	r6, [r0, #4]
	str	r1, [sp, #560]
	b	.LBB0_17
.LBB0_16:                               @   in Loop: Header=BB0_4 Depth=2
	ldr	r6, [r0, #4]
	mov	r7, r0
	mov	r0, r4
	add	r2, r6, #1
	bl	memcpy
	mov	r0, r7
.LBB0_17:                               @   in Loop: Header=BB0_4 Depth=2
	cmp	r11, #0
	str	r5, [r0]
	str	r6, [sp, #564]
	strb	r9, [r0, #8]
	str	r9, [r0, #4]
	str	r10, [sp, #512]
	beq	.LBB0_96
@ %bb.18:                               @   in Loop: Header=BB0_4 Depth=2
	mov	r0, r11
	ldr	r5, [sp, #560]
	bl	strlen
	mov	r6, r0
	str	r0, [sp, #612]
	cmp	r0, #16
	mov	r0, r10
	blo	.LBB0_21
@ %bb.19:                               @   in Loop: Header=BB0_4 Depth=2
.Ltmp6:
	add	r0, sp, #512
	add	r1, sp, #612
	mov	r2, #0
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj
.Ltmp7:
@ %bb.20:                               @   in Loop: Header=BB0_4 Depth=2
	ldr	r1, [sp, #612]
	str	r0, [sp, #512]
	str	r1, [sp, #520]
.LBB0_21:                               @   in Loop: Header=BB0_4 Depth=2
	cmp	r6, #0
	beq	.LBB0_25
@ %bb.22:                               @   in Loop: Header=BB0_4 Depth=2
	cmp	r6, #1
	bne	.LBB0_24
@ %bb.23:                               @   in Loop: Header=BB0_4 Depth=2
	ldrb	r1, [r11]
	strb	r1, [r0]
	b	.LBB0_25
.LBB0_24:                               @   in Loop: Header=BB0_4 Depth=2
	mov	r1, r11
	mov	r2, r6
	bl	memcpy
.LBB0_25:                               @   in Loop: Header=BB0_4 Depth=2
	ldr	r0, [sp, #612]
	ldr	r1, [sp, #512]
	str	r0, [sp, #516]
	strb	r9, [r1, r0]
.Ltmp9:
	mov	r0, #200
	add	r3, sp, #512
	str	r0, [sp]
	add	r0, sp, #588
	ldr	r2, .LCPI0_26
	mov	r1, r5
.LPC0_26:
	add	r2, pc, r2
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp10:
@ %bb.26:                               @   in Loop: Header=BB0_4 Depth=2
	ldr	r0, [sp, #512]
	cmp	r0, r10
	beq	.LBB0_28
@ %bb.27:                               @   in Loop: Header=BB0_4 Depth=2
	bl	_ZdlPv
.LBB0_28:                               @   in Loop: Header=BB0_4 Depth=2
	ldr	r0, [sp, #560]
	cmp	r0, r4
	beq	.LBB0_30
@ %bb.29:                               @   in Loop: Header=BB0_4 Depth=2
	bl	_ZdlPv
.LBB0_30:                               @   in Loop: Header=BB0_4 Depth=2
	ldr	r0, [sp, #536]
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB0_32
@ %bb.31:                               @   in Loop: Header=BB0_4 Depth=2
	bl	_ZdlPv
.LBB0_32:                               @   in Loop: Header=BB0_4 Depth=2
	ldr	r5, [sp, #592]
	cmp	r5, #0
	beq	.LBB0_46
@ %bb.33:                               @   in Loop: Header=BB0_4 Depth=2
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	mov	r2, #5
	ldr	r1, .LCPI0_27
.LPC0_27:
	add	r1, pc, r1
	bl	strncmp
	cmp	r0, #0
	beq	.LBB0_46
@ %bb.34:                               @   in Loop: Header=BB0_4 Depth=2
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	mov	r2, #11
	ldr	r1, .LCPI0_28
.LPC0_28:
	add	r1, pc, r1
	bl	strncmp
	cmp	r0, #0
	beq	.LBB0_46
@ %bb.35:                               @   in Loop: Header=BB0_4 Depth=2
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	cmp	r5, #16
	ldr	r6, [sp, #588]
	str	r0, [sp, #464]
	str	r5, [sp, #560]
	blo	.LBB0_38
@ %bb.36:                               @   in Loop: Header=BB0_4 Depth=2
.Ltmp12:
	add	r0, sp, #464
	add	r1, sp, #560
	mov	r2, #0
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj
.Ltmp13:
@ %bb.37:                               @   in Loop: Header=BB0_4 Depth=2
	ldr	r1, [sp, #560]
	str	r0, [sp, #464]
	str	r1, [sp, #472]
	b	.LBB0_40
.LBB0_38:                               @   in Loop: Header=BB0_4 Depth=2
	cmp	r5, #1
	bne	.LBB0_40
@ %bb.39:                               @   in Loop: Header=BB0_4 Depth=2
	ldrb	r0, [r6]
	strb	r0, [sp, #472]
	b	.LBB0_41
.LBB0_40:                               @   in Loop: Header=BB0_4 Depth=2
	mov	r1, r6
	mov	r2, r5
	bl	memcpy
.LBB0_41:                               @   in Loop: Header=BB0_4 Depth=2
	ldr	r0, [sp, #560]
	ldr	r1, [sp, #464]
	str	r0, [sp, #468]
	strb	r9, [r1, r0]
.Ltmp15:
	mov	r0, #7
	add	r3, sp, #464
	str	r0, [sp]
	add	r0, sp, #488
	ldr	r1, .LCPI0_29
	ldr	r2, [sp, #28]                   @ 4-byte Reload
.LPC0_29:
	add	r1, pc, r1
	ldr	r5, [sp, #16]                   @ 4-byte Reload
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp16:
@ %bb.42:                               @   in Loop: Header=BB0_4 Depth=2
	ldr	r0, [sp, #488]
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB0_44
@ %bb.43:                               @   in Loop: Header=BB0_4 Depth=2
	bl	_ZdlPv
.LBB0_44:                               @   in Loop: Header=BB0_4 Depth=2
	ldr	r0, [sp, #464]
	cmp	r0, r5
	beq	.LBB0_46
@ %bb.45:                               @   in Loop: Header=BB0_4 Depth=2
	bl	_ZdlPv
.LBB0_46:                               @   in Loop: Header=BB0_4 Depth=2
	ldr	r0, [sp, #588]
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB0_3
@ %bb.47:                               @   in Loop: Header=BB0_4 Depth=2
	bl	_ZdlPv
	b	.LBB0_3
.LBB0_48:
	add	r3, sp, #416
	add	r6, sp, #332
	mov	r0, #130
	add	r5, r3, #8
	strh	r0, [r6, #92]
	mov	r0, #1
	str	r0, [sp, #420]
	str	r5, [sp, #416]
.Ltmp18:
	mov	r0, #200
	add	r4, sp, #440
	str	r0, [sp]
	ldr	r1, .LCPI0_6
	mov	r0, r4
	ldr	r2, .LCPI0_7
.LPC0_6:
	add	r1, pc, r1
.LPC0_7:
	add	r2, pc, r2
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp19:
@ %bb.49:
	ldr	r0, [sp, #440]
	add	r1, r4, #8
	cmp	r0, r1
	beq	.LBB0_51
@ %bb.50:
	bl	_ZdlPv
.LBB0_51:
	ldr	r0, [sp, #416]
	cmp	r0, r5
	beq	.LBB0_53
@ %bb.52:
	bl	_ZdlPv
.LBB0_53:
	movw	r0, #65377
	add	r3, sp, #368
	movt	r0, #98
	add	r5, r3, #8
	str	r0, [sp, #376]
	mov	r0, #3
	str	r0, [sp, #372]
	str	r5, [sp, #368]
.Ltmp21:
	mov	r0, #200
	add	r4, sp, #392
	str	r0, [sp]
	ldr	r1, .LCPI0_8
	mov	r0, r4
	ldr	r2, .LCPI0_9
.LPC0_8:
	add	r1, pc, r1
.LPC0_9:
	add	r2, pc, r2
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp22:
@ %bb.54:
	ldr	r0, [sp, #392]
	add	r1, r4, #8
	cmp	r0, r1
	beq	.LBB0_56
@ %bb.55:
	bl	_ZdlPv
.LBB0_56:
	ldr	r0, [sp, #368]
	cmp	r0, r5
	beq	.LBB0_58
@ %bb.57:
	bl	_ZdlPv
.LBB0_58:
	movw	r0, #42081
	add	r3, sp, #320
	movt	r0, #25120
	add	r5, r3, #8
	str	r0, [sp, #328]
	movw	r0, #41636
	strh	r0, [r6]
	mov	r0, #0
	strb	r0, [sp, #334]
	mov	r0, #6
	str	r0, [sp, #324]
	str	r5, [sp, #320]
.Ltmp24:
	mov	r0, #200
	add	r4, sp, #344
	str	r0, [sp]
	ldr	r1, .LCPI0_10
	mov	r0, r4
	ldr	r2, .LCPI0_11
.LPC0_10:
	add	r1, pc, r1
.LPC0_11:
	add	r2, pc, r2
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp25:
@ %bb.59:
	ldr	r0, [sp, #344]
	add	r1, r4, #8
	cmp	r0, r1
	beq	.LBB0_61
@ %bb.60:
	bl	_ZdlPv
.LBB0_61:
	ldr	r0, [sp, #320]
	cmp	r0, r5
	beq	.LBB0_63
@ %bb.62:
	bl	_ZdlPv
.LBB0_63:
	movw	r0, #14740
	add	r3, sp, #272
	movt	r0, #13274
	add	r5, r3, #8
	str	r0, [sp, #284]
	movw	r0, #12417
	movt	r0, #12417
	str	r5, [sp, #272]
	str	r0, [sp, #280]
	mov	r0, #0
	strb	r0, [sp, #288]
	mov	r0, #8
	str	r0, [sp, #276]
.Ltmp27:
	mov	r0, #200
	add	r4, sp, #296
	str	r0, [sp]
	ldr	r1, .LCPI0_12
	mov	r0, r4
	ldr	r2, .LCPI0_13
.LPC0_12:
	add	r1, pc, r1
.LPC0_13:
	add	r2, pc, r2
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp28:
@ %bb.64:
	ldr	r0, [sp, #296]
	add	r1, r4, #8
	cmp	r0, r1
	beq	.LBB0_66
@ %bb.65:
	bl	_ZdlPv
.LBB0_66:
	ldr	r0, [sp, #272]
	cmp	r0, r5
	beq	.LBB0_68
@ %bb.67:
	bl	_ZdlPv
.LBB0_68:
	movw	r0, #38886
	add	r3, sp, #224
	movt	r0, #165
	add	r5, r3, #8
	str	r0, [sp, #232]
	mov	r0, #3
	str	r0, [sp, #228]
	str	r5, [sp, #224]
.Ltmp30:
	mov	r0, #200
	add	r4, sp, #248
	str	r0, [sp]
	ldr	r1, .LCPI0_14
	mov	r0, r4
	ldr	r2, .LCPI0_15
.LPC0_14:
	add	r1, pc, r1
.LPC0_15:
	add	r2, pc, r2
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp31:
@ %bb.69:
	ldr	r0, [sp, #248]
	add	r1, r4, #8
	cmp	r0, r1
	beq	.LBB0_71
@ %bb.70:
	bl	_ZdlPv
.LBB0_71:
	ldr	r0, [sp, #224]
	cmp	r0, r5
	beq	.LBB0_73
@ %bb.72:
	bl	_ZdlPv
.LBB0_73:
	add	r3, sp, #176
	mov	r0, #0
	add	r5, r3, #8
	strb	r0, [sp, #184]
	str	r0, [sp, #180]
	str	r5, [sp, #176]
.Ltmp33:
	mov	r0, #200
	add	r4, sp, #200
	str	r0, [sp]
	ldr	r1, .LCPI0_16
	mov	r0, r4
	ldr	r2, .LCPI0_17
.LPC0_16:
	add	r1, pc, r1
.LPC0_17:
	add	r2, pc, r2
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp34:
@ %bb.74:
	ldr	r0, [sp, #200]
	add	r1, r4, #8
	cmp	r0, r1
	beq	.LBB0_76
@ %bb.75:
	bl	_ZdlPv
.LBB0_76:
	ldr	r0, [sp, #176]
	cmp	r0, r5
	beq	.LBB0_78
@ %bb.77:
	bl	_ZdlPv
.LBB0_78:
	add	r0, sp, #56
	mov	r5, #0
	add	r0, r0, #8
	str	r0, [sp, #20]                   @ 4-byte Spill
	add	r0, sp, #32
	add	r7, r0, #8
	add	r0, sp, #104
	add	r0, r0, #8
	str	r0, [sp, #24]                   @ 4-byte Spill
	add	r0, sp, #80
	add	r9, r0, #8
	add	r0, sp, #152
	add	r0, r0, #8
	str	r0, [sp, #28]                   @ 4-byte Spill
	ldr	r4, .LCPI0_18
	add	r0, sp, #128
	add	r8, r0, #8
.LPC0_18:
	add	r4, pc, r4
	b	.LBB0_80
.LBB0_79:                               @   in Loop: Header=BB0_80 Depth=1
	sub	r5, r5, #4
	cmn	r5, #24
	beq	.LBB0_95
.LBB0_80:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI0_19
.LPC0_19:
	add	r0, pc, r0
	ldr	r6, [r0, -r5]
	mov	r0, #6
	mov	r1, r6
	bl	setlocale
	mov	r2, r0
	cmp	r0, #0
	ldr	r0, .LCPI0_20
	movwne	r2, #1
	mov	r1, r6
.LPC0_20:
	add	r0, pc, r0
	bl	printf
	mov	r10, r8
	str	r8, [sp, #128]
	add	r8, sp, #128
	mov	r0, #53
	add	r1, sp, #588
	str	r0, [sp, #588]
	mov	r0, r8
	mov	r2, #0
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj
	ldr	r11, [sp, #588]
	mov	r2, #53
	str	r0, [sp, #128]
	mov	r6, r0
	str	r11, [sp, #136]
	ldr	r1, .LCPI0_21
.LPC0_21:
	add	r1, pc, r1
	bl	memcpy
	mov	r0, #0
	str	r11, [sp, #132]
	strb	r0, [r6, r11]
	mov	r6, #200
	mov	r11, #0
.Ltmp36:
	str	r6, [sp]
	add	r0, sp, #152
	ldr	r1, .LCPI0_22
	mov	r2, r4
	mov	r3, r8
.LPC0_22:
	add	r1, pc, r1
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp37:
@ %bb.81:                               @   in Loop: Header=BB0_80 Depth=1
	ldr	r0, [sp, #152]
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB0_83
@ %bb.82:                               @   in Loop: Header=BB0_80 Depth=1
	bl	_ZdlPv
.LBB0_83:                               @   in Loop: Header=BB0_80 Depth=1
	ldr	r0, [sp, #128]
	mov	r8, r10
	cmp	r0, r10
	beq	.LBB0_85
@ %bb.84:                               @   in Loop: Header=BB0_80 Depth=1
	bl	_ZdlPv
.LBB0_85:                               @   in Loop: Header=BB0_80 Depth=1
	movw	r0, #47083
	movw	r1, #37346
	movt	r0, #8321
	movt	r1, #8352
	strd	r0, r1, [r9]
	movw	r0, #58144
	movt	r0, #36750
	str	r9, [sp, #80]
	str	r0, [r9, #7]
	mov	r0, #11
	strb	r11, [sp, #99]
	str	r0, [sp, #84]
.Ltmp39:
	str	r6, [sp]
	add	r0, sp, #104
	ldr	r1, .LCPI0_23
	add	r3, sp, #80
	mov	r2, r4
.LPC0_23:
	add	r1, pc, r1
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp40:
@ %bb.86:                               @   in Loop: Header=BB0_80 Depth=1
	ldr	r0, [sp, #104]
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB0_88
@ %bb.87:                               @   in Loop: Header=BB0_80 Depth=1
	bl	_ZdlPv
.LBB0_88:                               @   in Loop: Header=BB0_80 Depth=1
	ldr	r0, [sp, #80]
	cmp	r0, r9
	beq	.LBB0_90
@ %bb.89:                               @   in Loop: Header=BB0_80 Depth=1
	bl	_ZdlPv
.LBB0_90:                               @   in Loop: Header=BB0_80 Depth=1
	movw	r0, #35301
	str	r7, [sp, #32]
	movt	r0, #58789
	strb	r11, [sp, #54]
	str	r0, [r7]
	movw	r0, #46244
	movt	r0, #57888
	str	r0, [r7, #4]
	movw	r0, #39040
	movt	r0, #57976
	str	r0, [r7, #8]
	movw	r0, #39296
	strh	r0, [r7, #12]
	mov	r0, #14
	str	r0, [sp, #36]
.Ltmp42:
	str	r6, [sp]
	add	r0, sp, #56
	ldr	r1, .LCPI0_24
	add	r3, sp, #32
	mov	r2, r4
.LPC0_24:
	add	r1, pc, r1
	bl	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
.Ltmp43:
@ %bb.91:                               @   in Loop: Header=BB0_80 Depth=1
	ldr	r0, [sp, #56]
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB0_93
@ %bb.92:                               @   in Loop: Header=BB0_80 Depth=1
	bl	_ZdlPv
.LBB0_93:                               @   in Loop: Header=BB0_80 Depth=1
	ldr	r0, [sp, #32]
	cmp	r0, r7
	beq	.LBB0_79
@ %bb.94:                               @   in Loop: Header=BB0_80 Depth=1
	bl	_ZdlPv
	b	.LBB0_79
.LBB0_95:
	mov	r0, #0
	add	sp, sp, #620
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB0_96:
.Ltmp45:
	ldr	r0, .LCPI0_25
.LPC0_25:
	add	r0, pc, r0
	bl	_ZSt19__throw_logic_errorPKc
.Ltmp46:
@ %bb.97:
.LBB0_98:
.Ltmp35:
	ldr	r0, [sp, #176]
	b	.LBB0_104
.LBB0_99:
.Ltmp32:
	ldr	r0, [sp, #224]
	b	.LBB0_104
.LBB0_100:
.Ltmp29:
	ldr	r0, [sp, #272]
	b	.LBB0_104
.LBB0_101:
.Ltmp26:
	ldr	r0, [sp, #320]
	b	.LBB0_104
.LBB0_102:
.Ltmp23:
	ldr	r0, [sp, #368]
	b	.LBB0_104
.LBB0_103:
.Ltmp20:
	ldr	r0, [sp, #416]
.LBB0_104:
	cmp	r0, r5
	bne	.LBB0_122
	b	.LBB0_123
.LBB0_105:
.Ltmp38:
	ldr	r0, [sp, #128]
	cmp	r0, r10
	bne	.LBB0_122
	b	.LBB0_123
.LBB0_106:
.Ltmp41:
	ldr	r0, [sp, #80]
	cmp	r0, r9
	bne	.LBB0_122
	b	.LBB0_123
.LBB0_107:
.Ltmp44:
	ldr	r0, [sp, #32]
	cmp	r0, r7
	bne	.LBB0_122
	b	.LBB0_123
.LBB0_108:
.Ltmp14:
	b	.LBB0_111
.LBB0_109:
.Ltmp17:
	ldr	r0, [sp, #464]
	cmp	r0, r5
	beq	.LBB0_111
@ %bb.110:
	bl	_ZdlPv
.LBB0_111:
	ldr	r0, [sp, #588]
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	b	.LBB0_121
.LBB0_112:
.Ltmp8:
	b	.LBB0_118
.LBB0_113:
.Ltmp2:
	bl	__cxa_end_cleanup
.LBB0_114:
.Ltmp47:
	b	.LBB0_118
.LBB0_115:
.Ltmp5:
	b	.LBB0_120
.LBB0_116:
.Ltmp11:
	ldr	r0, [sp, #512]
	cmp	r0, r10
	beq	.LBB0_118
@ %bb.117:
	bl	_ZdlPv
.LBB0_118:
	ldr	r0, [sp, #560]
	cmp	r0, r4
	beq	.LBB0_120
@ %bb.119:
	bl	_ZdlPv
.LBB0_120:
	ldr	r0, [sp, #536]
	ldr	r1, [sp, #24]                   @ 4-byte Reload
.LBB0_121:
	cmp	r0, r1
	beq	.LBB0_123
.LBB0_122:
	bl	_ZdlPv
.LBB0_123:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.124:
.LCPI0_0:
	.long	.L.str.40-(.LPC0_0+8)
.LCPI0_1:
	.long	.L__const.main.all-(.LPC0_1+8)
.LCPI0_2:
	.long	.L__const.main.texts-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.13-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.27-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.39-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.41-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.41-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.46-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.2-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.41-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.16-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.49-(.LPC0_14+8)
.LCPI0_15:
	.long	.L.str.41-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str.51-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str.41-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.41-(.LPC0_18+8)
.LCPI0_19:
	.long	.Lconstinit-(.LPC0_19+8)
.LCPI0_20:
	.long	.L.str.58-(.LPC0_20+8)
.LCPI0_21:
	.long	.L.str.60-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str.59-(.LPC0_22+8)
.LCPI0_23:
	.long	.L.str.61-(.LPC0_23+8)
.LCPI0_24:
	.long	.L.str.63-(.LPC0_24+8)
.LCPI0_25:
	.long	.L.str.70-(.LPC0_25+8)
.LCPI0_26:
	.long	.L.str.41-(.LPC0_26+8)
.LCPI0_27:
	.long	.L.str.42-(.LPC0_27+8)
.LCPI0_28:
	.long	.L.str.43-(.LPC0_28+8)
.LCPI0_29:
	.long	.L.str.41-(.LPC0_29+8)
.LCPI0_30:
	.long	.L.str.40-(.LPC0_30+8)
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
	.uleb128 .Ltmp2-.Lfunc_begin0           @     jumps to .Ltmp2
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp1-.Lfunc_begin0           @ >> Call Site 2 <<
	.uleb128 .Ltmp3-.Ltmp1                  @   Call between .Ltmp1 and .Ltmp3
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp3-.Lfunc_begin0           @ >> Call Site 3 <<
	.uleb128 .Ltmp4-.Ltmp3                  @   Call between .Ltmp3 and .Ltmp4
	.uleb128 .Ltmp5-.Lfunc_begin0           @     jumps to .Ltmp5
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp4-.Lfunc_begin0           @ >> Call Site 4 <<
	.uleb128 .Ltmp6-.Ltmp4                  @   Call between .Ltmp4 and .Ltmp6
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp6-.Lfunc_begin0           @ >> Call Site 5 <<
	.uleb128 .Ltmp7-.Ltmp6                  @   Call between .Ltmp6 and .Ltmp7
	.uleb128 .Ltmp8-.Lfunc_begin0           @     jumps to .Ltmp8
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp7-.Lfunc_begin0           @ >> Call Site 6 <<
	.uleb128 .Ltmp9-.Ltmp7                  @   Call between .Ltmp7 and .Ltmp9
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin0           @ >> Call Site 7 <<
	.uleb128 .Ltmp10-.Ltmp9                 @   Call between .Ltmp9 and .Ltmp10
	.uleb128 .Ltmp11-.Lfunc_begin0          @     jumps to .Ltmp11
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp12-.Lfunc_begin0          @ >> Call Site 8 <<
	.uleb128 .Ltmp13-.Ltmp12                @   Call between .Ltmp12 and .Ltmp13
	.uleb128 .Ltmp14-.Lfunc_begin0          @     jumps to .Ltmp14
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp13-.Lfunc_begin0          @ >> Call Site 9 <<
	.uleb128 .Ltmp15-.Ltmp13                @   Call between .Ltmp13 and .Ltmp15
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp15-.Lfunc_begin0          @ >> Call Site 10 <<
	.uleb128 .Ltmp16-.Ltmp15                @   Call between .Ltmp15 and .Ltmp16
	.uleb128 .Ltmp17-.Lfunc_begin0          @     jumps to .Ltmp17
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp18-.Lfunc_begin0          @ >> Call Site 11 <<
	.uleb128 .Ltmp19-.Ltmp18                @   Call between .Ltmp18 and .Ltmp19
	.uleb128 .Ltmp20-.Lfunc_begin0          @     jumps to .Ltmp20
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp21-.Lfunc_begin0          @ >> Call Site 12 <<
	.uleb128 .Ltmp22-.Ltmp21                @   Call between .Ltmp21 and .Ltmp22
	.uleb128 .Ltmp23-.Lfunc_begin0          @     jumps to .Ltmp23
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp24-.Lfunc_begin0          @ >> Call Site 13 <<
	.uleb128 .Ltmp25-.Ltmp24                @   Call between .Ltmp24 and .Ltmp25
	.uleb128 .Ltmp26-.Lfunc_begin0          @     jumps to .Ltmp26
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp27-.Lfunc_begin0          @ >> Call Site 14 <<
	.uleb128 .Ltmp28-.Ltmp27                @   Call between .Ltmp27 and .Ltmp28
	.uleb128 .Ltmp29-.Lfunc_begin0          @     jumps to .Ltmp29
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp30-.Lfunc_begin0          @ >> Call Site 15 <<
	.uleb128 .Ltmp31-.Ltmp30                @   Call between .Ltmp30 and .Ltmp31
	.uleb128 .Ltmp32-.Lfunc_begin0          @     jumps to .Ltmp32
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp33-.Lfunc_begin0          @ >> Call Site 16 <<
	.uleb128 .Ltmp34-.Ltmp33                @   Call between .Ltmp33 and .Ltmp34
	.uleb128 .Ltmp35-.Lfunc_begin0          @     jumps to .Ltmp35
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp34-.Lfunc_begin0          @ >> Call Site 17 <<
	.uleb128 .Ltmp36-.Ltmp34                @   Call between .Ltmp34 and .Ltmp36
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp36-.Lfunc_begin0          @ >> Call Site 18 <<
	.uleb128 .Ltmp37-.Ltmp36                @   Call between .Ltmp36 and .Ltmp37
	.uleb128 .Ltmp38-.Lfunc_begin0          @     jumps to .Ltmp38
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp39-.Lfunc_begin0          @ >> Call Site 19 <<
	.uleb128 .Ltmp40-.Ltmp39                @   Call between .Ltmp39 and .Ltmp40
	.uleb128 .Ltmp41-.Lfunc_begin0          @     jumps to .Ltmp41
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp42-.Lfunc_begin0          @ >> Call Site 20 <<
	.uleb128 .Ltmp43-.Ltmp42                @   Call between .Ltmp42 and .Ltmp43
	.uleb128 .Ltmp44-.Lfunc_begin0          @     jumps to .Ltmp44
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp45-.Lfunc_begin0          @ >> Call Site 21 <<
	.uleb128 .Ltmp46-.Ltmp45                @   Call between .Ltmp45 and .Ltmp46
	.uleb128 .Ltmp47-.Lfunc_begin0          @     jumps to .Ltmp47
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp46-.Lfunc_begin0          @ >> Call Site 22 <<
	.uleb128 .Lfunc_end0-.Ltmp46            @   Call between .Ltmp46 and .Lfunc_end0
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end0:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
	.type	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj,%function
	.code	32                              @ @_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj:
.Lfunc_begin1:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#292
	sub	sp, sp, #292
	mov	r11, r0
	mov	r6, r1
	mov	r0, r1
	mov	r1, r2
	mov	r4, r3
	mov	r5, r2
	bl	iconv_open
	cmn	r0, #1
	beq	.LBB1_15
@ %bb.1:
	mov	r10, r0
	mov	r1, #0
	mov	r0, r11
	str	r6, [sp, #12]                   @ 4-byte Spill
	strb	r1, [r0, #8]!
	str	r0, [sp, #8]                    @ 4-byte Spill
	strd	r0, r1, [r11]
	ldrd	r0, r1, [r4]
	str	r5, [sp, #16]                   @ 4-byte Spill
	str	r0, [sp, #288]
	str	r1, [sp, #284]
	bl	__errno_location
	add	r5, sp, #28
	mov	r4, r0
	mvn	r9, #-1073741824
	mov	r8, #0
.LBB1_2:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #328]
	str	r0, [sp, #20]
	mov	r0, #0
	str	r5, [sp, #24]
	str	r0, [r4]
.Ltmp48:
	add	r0, sp, #20
	add	r1, sp, #288
	add	r2, sp, #284
	add	r3, sp, #24
	str	r0, [sp]
	mov	r0, r10
	bl	iconv
.Ltmp49:
@ %bb.3:                                @   in Loop: Header=BB1_2 Depth=1
	mov	r7, r0
	cmn	r0, #1
	ldr	r0, [sp, #24]
	mov	r6, #0
	ldreq	r6, [r4]
	sub	r2, r0, r5
	ldr	r0, [r11, #4]
	sub	r0, r9, r0
	cmp	r0, r2
	blo	.LBB1_16
@ %bb.4:                                @   in Loop: Header=BB1_2 Depth=1
.Ltmp50:
	mov	r0, r11
	mov	r1, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj
.Ltmp51:
@ %bb.5:                                @   in Loop: Header=BB1_2 Depth=1
	cmp	r6, #7
	bne	.LBB1_7
@ %bb.6:                                @   in Loop: Header=BB1_2 Depth=1
	add	r0, r8, #1
	cmp	r8, #49
	mov	r8, r0
	blo	.LBB1_2
.LBB1_7:
	mov	r0, #256
	str	r5, [sp, #24]
	str	r0, [sp, #20]
.Ltmp53:
	add	r0, sp, #20
	add	r3, sp, #24
	str	r0, [sp]
	mov	r0, r10
	mov	r1, #0
	mov	r2, #0
	bl	iconv
.Ltmp54:
@ %bb.8:
	ldr	r0, [sp, #24]
	mvn	r1, #-1073741824
	sub	r2, r0, r5
	ldr	r0, [r11, #4]
	sub	r0, r1, r0
	cmp	r0, r2
	blo	.LBB1_18
@ %bb.9:
.Ltmp55:
	add	r1, sp, #28
	mov	r0, r11
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj
.Ltmp56:
@ %bb.10:
.Ltmp57:
	mov	r0, r10
	bl	iconv_close
.Ltmp58:
@ %bb.11:
	ldr	r0, .LCPI1_3
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	ldr	r2, [sp, #16]                   @ 4-byte Reload
.LPC1_3:
	add	r0, pc, r0
	bl	printf
	ldr	r5, [r11, #4]
	cmp	r5, #0
	beq	.LBB1_14
@ %bb.12:
	ldr	r4, [r11]
	ldr	r8, .LCPI1_4
.LPC1_4:
	add	r8, pc, r8
.LBB1_13:                               @ =>This Inner Loop Header: Depth=1
	ldrb	r1, [r4], #1
	mov	r0, r8
	bl	printf
	subs	r5, r5, #1
	bne	.LBB1_13
.LBB1_14:
	ldr	r2, [sp, #284]
	mov	r1, r7
	ldr	r0, .LCPI1_5
	mov	r3, r6
.LPC1_5:
	add	r0, pc, r0
	bl	printf
	add	sp, sp, #292
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB1_15:
	bl	__errno_location
	ldr	r3, [r0]
	mov	r1, r6
	ldr	r0, .LCPI1_0
	mov	r2, r5
.LPC1_0:
	add	r0, pc, r0
	bl	printf
	mov	r1, #0
	mov	r0, r11
	strb	r1, [r0, #8]!
	strd	r0, r1, [r11]
	add	sp, sp, #292
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB1_16:
.Ltmp62:
	ldr	r0, .LCPI1_1
.LPC1_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp63:
@ %bb.17:
.LBB1_18:
.Ltmp59:
	ldr	r0, .LCPI1_2
.LPC1_2:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp60:
@ %bb.19:
.LBB1_20:
.Ltmp61:
	b	.LBB1_23
.LBB1_21:
.Ltmp64:
	b	.LBB1_23
.LBB1_22:
.Ltmp52:
.LBB1_23:
	ldr	r0, [r11]
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB1_25
@ %bb.24:
	bl	_ZdlPv
.LBB1_25:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.26:
.LCPI1_0:
	.long	.L.str.65-(.LPC1_0+8)
.LCPI1_1:
	.long	.L.str.68-(.LPC1_1+8)
.LCPI1_2:
	.long	.L.str.68-(.LPC1_2+8)
.LCPI1_3:
	.long	.L.str.66-(.LPC1_3+8)
.LCPI1_4:
	.long	.L.str.69-(.LPC1_4+8)
.LCPI1_5:
	.long	.L.str.67-(.LPC1_5+8)
.Lfunc_end1:
	.size	_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj, .Lfunc_end1-_ZL7convertPKcS0_NSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEj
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
	.uleb128 .Ltmp48-.Lfunc_begin1          @   Call between .Lfunc_begin1 and .Ltmp48
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp48-.Lfunc_begin1          @ >> Call Site 2 <<
	.uleb128 .Ltmp51-.Ltmp48                @   Call between .Ltmp48 and .Ltmp51
	.uleb128 .Ltmp52-.Lfunc_begin1          @     jumps to .Ltmp52
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp53-.Lfunc_begin1          @ >> Call Site 3 <<
	.uleb128 .Ltmp58-.Ltmp53                @   Call between .Ltmp53 and .Ltmp58
	.uleb128 .Ltmp61-.Lfunc_begin1          @     jumps to .Ltmp61
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp62-.Lfunc_begin1          @ >> Call Site 4 <<
	.uleb128 .Ltmp63-.Ltmp62                @   Call between .Ltmp62 and .Ltmp63
	.uleb128 .Ltmp64-.Lfunc_begin1          @     jumps to .Ltmp64
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp59-.Lfunc_begin1          @ >> Call Site 5 <<
	.uleb128 .Ltmp60-.Ltmp59                @   Call between .Ltmp59 and .Ltmp60
	.uleb128 .Ltmp61-.Lfunc_begin1          @     jumps to .Ltmp61
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp60-.Lfunc_begin1          @ >> Call Site 6 <<
	.uleb128 .Lfunc_end1-.Ltmp60            @   Call between .Ltmp60 and .Lfunc_end1
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end1:
	.p2align	2
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"SJIS"
	.size	.L.str, 5

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"CP932"
	.size	.L.str.1, 6

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"EUC-JP"
	.size	.L.str.2, 7

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"EUC-JP-MS"
	.size	.L.str.3, 10

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"ISO-2022-JP"
	.size	.L.str.4, 12

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"ISO-2022-JP-2"
	.size	.L.str.5, 14

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"ISO-2022-JP-3"
	.size	.L.str.6, 14

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"EUC-JISX0213"
	.size	.L.str.7, 13

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"SHIFT_JISX0213"
	.size	.L.str.8, 15

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"EUC-KR"
	.size	.L.str.9, 7

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"UHC"
	.size	.L.str.10, 4

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"CP949"
	.size	.L.str.11, 6

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"JOHAB"
	.size	.L.str.12, 6

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"ISO-2022-KR"
	.size	.L.str.13, 12

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"GB2312"
	.size	.L.str.14, 7

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"GBK"
	.size	.L.str.15, 4

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"GB18030"
	.size	.L.str.16, 8

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"BIG5"
	.size	.L.str.17, 5

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"BIG5-HKSCS"
	.size	.L.str.18, 11

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"EUC-TW"
	.size	.L.str.19, 7

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"ISO-2022-CN-EXT"
	.size	.L.str.20, 16

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"UTF-7"
	.size	.L.str.21, 6

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"UTF-7-IMAP"
	.size	.L.str.22, 11

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"CP1255"
	.size	.L.str.23, 7

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"CP1258"
	.size	.L.str.24, 7

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"TCVN"
	.size	.L.str.25, 5

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"IBM037"
	.size	.L.str.26, 7

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"IBM1390"
	.size	.L.str.27, 8

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"ISO_6937"
	.size	.L.str.28, 9

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"MACINTOSH"
	.size	.L.str.29, 10

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"KOI8-R"
	.size	.L.str.30, 7

	.type	.L__const.main.all,%object      @ @__const.main.all
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
.L__const.main.all:
	.long	.L.str
	.long	.L.str.1
	.long	.L.str.2
	.long	.L.str.3
	.long	.L.str.4
	.long	.L.str.5
	.long	.L.str.6
	.long	.L.str.7
	.long	.L.str.8
	.long	.L.str.9
	.long	.L.str.10
	.long	.L.str.11
	.long	.L.str.12
	.long	.L.str.13
	.long	.L.str.14
	.long	.L.str.15
	.long	.L.str.16
	.long	.L.str.17
	.long	.L.str.18
	.long	.L.str.19
	.long	.L.str.20
	.long	.L.str.21
	.long	.L.str.22
	.long	.L.str.23
	.long	.L.str.24
	.long	.L.str.25
	.long	.L.str.26
	.long	.L.str.27
	.long	.L.str.28
	.long	.L.str.29
	.long	.L.str.30
	.size	.L__const.main.all, 124

	.type	.L.str.31,%object               @ @.str.31
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.31:
	.asciz	"A\303\251~1\\"
	.size	.L.str.31, 7

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"\346\227\245\346\234\254\350\252\236\343\203\206\343\202\255\343\202\271\343\203\210\343\200\201\357\276\203\357\275\275\357\276\204"
	.size	.L.str.32, 34

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"\355\225\234\352\265\255\354\226\264 \352\260\200\352\260\201\355\236\243"
	.size	.L.str.33, 20

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"\347\256\200\344\275\223\344\270\255\346\226\207"
	.size	.L.str.34, 13

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"\347\271\201\351\253\224\344\270\255\346\226\207\357\274\214\350\207\272\347\201\243"
	.size	.L.str.35, 22

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"Ti\341\272\277ng Vi\341\273\207t"
	.size	.L.str.36, 15

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"\327\251\326\270\327\201\327\234\327\225\326\271\327\235"
	.size	.L.str.37, 15

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"\320\237\321\200\320\270\320\262\320\265\321\202"
	.size	.L.str.38, 13

	.type	.L__const.main.texts,%object    @ @__const.main.texts
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
.L__const.main.texts:
	.long	.L.str.31
	.long	.L.str.32
	.long	.L.str.33
	.long	.L.str.34
	.long	.L.str.35
	.long	.L.str.36
	.long	.L.str.37
	.long	.L.str.38
	.size	.L__const.main.texts, 32

	.type	.L.str.39,%object               @ @.str.39
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.39:
	.asciz	"//TRANSLIT"
	.size	.L.str.39, 11

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.zero	1
	.size	.L.str.40, 1

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"UTF-8"
	.size	.L.str.41, 6

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"IBM13"
	.size	.L.str.42, 6

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"ISO-2022-CN"
	.size	.L.str.43, 12

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"a\377b"
	.size	.L.str.45, 4

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	"UTF-8//IGNORE"
	.size	.L.str.46, 14

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	"a\244 b\244\242"
	.size	.L.str.47, 7

	.type	.L.str.49,%object               @ @.str.49
.L.str.49:
	.asciz	"ASCII"
	.size	.L.str.49, 6

	.type	.L.str.50,%object               @ @.str.50
.L.str.50:
	.asciz	"\346\227\245"
	.size	.L.str.50, 4

	.type	.L.str.51,%object               @ @.str.51
.L.str.51:
	.asciz	"EUC-XX"
	.size	.L.str.51, 7

	.type	.L.str.52,%object               @ @.str.52
.L.str.52:
	.asciz	"C"
	.size	.L.str.52, 2

	.type	.L.str.53,%object               @ @.str.53
.L.str.53:
	.asciz	"de_DE.UTF-8"
	.size	.L.str.53, 12

	.type	.L.str.54,%object               @ @.str.54
.L.str.54:
	.asciz	"da_DK.UTF-8"
	.size	.L.str.54, 12

	.type	.L.str.55,%object               @ @.str.55
.L.str.55:
	.asciz	"ja_JP.UTF-8"
	.size	.L.str.55, 12

	.type	.L.str.56,%object               @ @.str.56
.L.str.56:
	.asciz	"ko_KR.UTF-8"
	.size	.L.str.56, 12

	.type	.L.str.57,%object               @ @.str.57
.L.str.57:
	.asciz	"tr_TR.UTF-8"
	.size	.L.str.57, 12

	.type	.Lconstinit,%object             @ @constinit
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
.Lconstinit:
	.long	.L.str.52
	.long	.L.str.53
	.long	.L.str.54
	.long	.L.str.55
	.long	.L.str.56
	.long	.L.str.57
	.size	.Lconstinit, 24

	.type	.L.str.58,%object               @ @.str.58
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.58:
	.asciz	"%s %d\n"
	.size	.L.str.58, 7

	.type	.L.str.59,%object               @ @.str.59
.L.str.59:
	.asciz	"ASCII//TRANSLIT"
	.size	.L.str.59, 16

	.type	.L.str.60,%object               @ @.str.60
	.section	.rodata.str1.8,"aMS",%progbits,1
	.p2align	3, 0x0
.L.str.60:
	.asciz	"\303\204pfel, \303\226l f\303\274r 5 \342\202\254 \342\200\223 \342\200\236Stra\303\237e\342\200\234 \303\205 \303\246 \302\275 \342\200\246"
	.size	.L.str.60, 54

	.type	.L.str.61,%object               @ @.str.61
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.61:
	.asciz	"EUC-KR//TRANSLIT"
	.size	.L.str.61, 17

	.type	.L.str.62,%object               @ @.str.62
	.section	.rodata.str1.8,"aMS",%progbits,1
	.p2align	3, 0x0
.L.str.62:
	.asciz	"\353\267\201 \342\221\240 \343\216\217"
	.size	.L.str.62, 12

	.type	.L.str.63,%object               @ @.str.63
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.63:
	.asciz	"SJIS//TRANSLIT"
	.size	.L.str.63, 15

	.type	.L.str.64,%object               @ @.str.64
	.section	.rodata.str1.8,"aMS",%progbits,1
	.p2align	3, 0x0
.L.str.64:
	.asciz	"\345\211\245\345\244\264 \342\200\230x\342\200\231"
	.size	.L.str.64, 15

	.type	.L.str.65,%object               @ @.str.65
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.65:
	.asciz	"%s from %s: error %d\n"
	.size	.L.str.65, 22

	.type	.L.str.66,%object               @ @.str.66
.L.str.66:
	.asciz	"%s from %s: "
	.size	.L.str.66, 13

	.type	.L.str.67,%object               @ @.str.67
.L.str.67:
	.asciz	" (%d, left %zu, error %d)\n"
	.size	.L.str.67, 27

	.type	.L.str.68,%object               @ @.str.68
.L.str.68:
	.asciz	"basic_string::append"
	.size	.L.str.68, 21

	.type	.L.str.69,%object               @ @.str.69
.L.str.69:
	.asciz	"%02x"
	.size	.L.str.69, 5

	.type	.L.str.70,%object               @ @.str.70
.L.str.70:
	.asciz	"basic_string: construction from null is not valid"
	.size	.L.str.70, 50

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym __cxa_end_cleanup
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

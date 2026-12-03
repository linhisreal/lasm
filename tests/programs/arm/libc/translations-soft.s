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
	.file	"translations.cpp"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r0, #5
	mov	r9, #0
	stm	sp, {r0, r9}
	ldr	r4, .LCPI0_0
	ldr	r5, .LCPI0_1
	ldr	r6, .LCPI0_2
.LPC0_0:
	add	r4, pc, r4
	ldr	r3, .LCPI0_3
.LPC0_1:
	add	r5, pc, r5
.LPC0_2:
	add	r6, pc, r6
	mov	r0, r4
.LPC0_3:
	add	r3, pc, r3
	mov	r1, r5
	mov	r2, r6
	bl	_ZL9cataloguePKcS0_S0_S0_PK4textii
	mov	r8, #2
	mov	r0, r4
	strd	r8, r9, [sp]
	mov	r2, r6
	ldr	r1, .LCPI0_4
	ldr	r7, .LCPI0_5
.LPC0_4:
	add	r1, pc, r1
.LPC0_5:
	add	r7, pc, r7
	mov	r3, r7
	bl	_ZL9cataloguePKcS0_S0_S0_PK4textii
	strd	r8, r9, [sp]
	mov	r0, r4
	ldr	r2, .LCPI0_6
	mov	r1, r5
	ldr	r3, .LCPI0_7
.LPC0_6:
	add	r2, pc, r2
.LPC0_7:
	add	r3, pc, r3
	bl	_ZL9cataloguePKcS0_S0_S0_PK4textii
	mov	r1, #1
	str	r8, [sp]
	str	r1, [sp, #4]
	mov	r0, r4
	ldr	r1, .LCPI0_8
	mov	r2, r6
	ldr	r3, .LCPI0_9
.LPC0_8:
	add	r1, pc, r1
.LPC0_9:
	add	r3, pc, r3
	bl	_ZL9cataloguePKcS0_S0_S0_PK4textii
	mov	r0, #3
	mov	r2, r6
	stm	sp, {r0, r9}
	mov	r0, r4
	ldr	r1, .LCPI0_10
	ldr	r3, .LCPI0_11
.LPC0_10:
	add	r1, pc, r1
.LPC0_11:
	add	r3, pc, r3
	bl	_ZL9cataloguePKcS0_S0_S0_PK4textii
	strd	r8, r9, [sp]
	mov	r1, r5
	ldr	r0, .LCPI0_12
	mov	r2, r6
	mov	r3, r7
.LPC0_12:
	add	r0, pc, r0
	bl	_ZL9cataloguePKcS0_S0_S0_PK4textii
	mov	r0, #0
	bl	textdomain
	ldr	r6, .LCPI0_13
	mov	r1, r0
.LPC0_13:
	add	r6, pc, r6
	mov	r0, r6
	bl	printf
	ldr	r5, .LCPI0_14
	mov	r1, #0
.LPC0_14:
	add	r5, pc, r5
	mov	r0, r5
	bl	bindtextdomain
	bl	puts
	mov	r0, r5
	mov	r1, r4
	bl	bindtextdomain
	mov	r1, r0
	mov	r0, r6
	bl	printf
	mov	r0, r5
	mov	r1, #0
	bl	bindtextdomain
	bl	puts
	mov	r0, r5
	bl	textdomain
	mov	r1, r0
	mov	r0, r6
	bl	printf
	mov	r0, #0
	bl	textdomain
	bl	puts
	mov	r0, r5
	mov	r1, #0
	bl	bind_textdomain_codeset
	ldr	r2, .LCPI0_15
	cmp	r0, #0
	ldr	r1, .LCPI0_16
	ldr	r0, .LCPI0_17
.LPC0_15:
	add	r2, pc, r2
.LPC0_16:
	add	r1, pc, r1
.LPC0_17:
	add	r0, pc, r0
	moveq	r1, r2
	bl	printf
	ldr	r1, .LCPI0_18
	mov	r0, r5
.LPC0_18:
	add	r1, pc, r1
	bl	bind_textdomain_codeset
	bl	puts
	ldr	r4, .LCPI0_19
.LPC0_19:
	add	r4, pc, r4
	mov	r0, r4
	bl	gettext
	sub	r0, r0, r4
	clz	r0, r0
	lsr	r5, r0, #5
	mov	r0, r4
	bl	gettext
	mov	r2, r0
	ldr	r0, .LCPI0_20
	mov	r1, r5
.LPC0_20:
	add	r0, pc, r0
	bl	printf
	ldr	r10, .LCPI0_21
	ldr	r4, .LCPI0_22
	ldr	r5, .LCPI0_23
.LPC0_21:
	add	r10, pc, r10
.LPC0_22:
	add	r4, pc, r4
.LPC0_23:
	add	r5, pc, r5
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r6, [r10, -r9, lsl #2]
	mov	r0, r4
	mov	r1, r5
	mov	r2, r6
	bl	ngettext
	mov	r1, r6
	bl	printf
	mov	r0, #124
	bl	putchar
	sub	r9, r9, #1
	cmn	r9, #15
	bne	.LBB0_1
@ %bb.2:
	mov	r0, #10
	bl	putchar
	ldr	r1, .LCPI0_24
	mov	r0, #6
.LPC0_24:
	add	r1, pc, r1
	bl	setlocale
	cmp	r0, #0
	bne	.LBB0_4
@ %bb.3:
	ldr	r0, .LCPI0_25
.LPC0_25:
	add	r0, pc, r0
	bl	puts
.LBB0_4:
	bl	__errno_location
	mov	r5, r0
	mov	r0, #5
	str	r0, [r5]
	ldr	r8, .LCPI0_26
.LPC0_26:
	add	r8, pc, r8
	mov	r0, r8
	bl	gettext
	mov	r6, r0
	ldr	r0, .LCPI0_27
.LPC0_27:
	add	r0, pc, r0
	bl	gettext
	mov	r4, r0
	ldr	r0, .LCPI0_28
.LPC0_28:
	add	r0, pc, r0
	bl	gettext
	mov	r3, r0
	ldr	r0, [r5]
	str	r0, [sp]
	mov	r1, r6
	ldr	r0, .LCPI0_29
	mov	r2, r4
.LPC0_29:
	add	r0, pc, r0
	bl	printf
	ldr	r5, .LCPI0_30
	mov	r1, r8
.LPC0_30:
	add	r5, pc, r5
	mov	r0, r5
	bl	dgettext
	mov	r6, r0
	ldr	r0, .LCPI0_31
	mov	r1, r8
.LPC0_31:
	add	r0, pc, r0
	bl	dgettext
	mov	r4, r0
	mov	r0, r5
	mov	r1, r8
	mov	r2, #2
	bl	dcgettext
	mov	r3, r0
	ldr	r0, .LCPI0_32
	mov	r1, r6
	mov	r2, r4
.LPC0_32:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_33
.LPC0_33:
	add	r0, pc, r0
	bl	gettext
	bl	puts
	ldr	r0, .LCPI0_34
.LPC0_34:
	add	r0, pc, r0
	bl	gettext
	mov	r7, #0
	cmp	r0, #0
	mov	r1, #0
	beq	.LBB0_6
@ %bb.5:
	ldr	r0, .LCPI0_35
.LPC0_35:
	add	r0, pc, r0
	bl	gettext
	ldr	r1, .LCPI0_36
.LPC0_36:
	add	r1, pc, r1
	bl	strstr
	mov	r1, r0
	cmp	r0, #0
	movwne	r1, #1
.LBB0_6:
	ldr	r0, .LCPI0_37
.LPC0_37:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_38
	ldr	r5, .LCPI0_39
.LPC0_38:
	add	r4, pc, r4
.LPC0_39:
	add	r5, pc, r5
.LBB0_7:                                @ =>This Inner Loop Header: Depth=1
	ldr	r6, [r10, -r7, lsl #2]
	mov	r0, r4
	mov	r1, r5
	mov	r2, r6
	bl	ngettext
	mov	r1, r6
	bl	printf
	mov	r0, #124
	bl	putchar
	sub	r7, r7, #1
	cmn	r7, #15
	bne	.LBB0_7
@ %bb.8:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_40
	mov	r3, #2
	ldr	r1, .LCPI0_41
	ldr	r2, .LCPI0_42
.LPC0_40:
	add	r0, pc, r0
.LPC0_41:
	add	r1, pc, r1
.LPC0_42:
	add	r2, pc, r2
	bl	dngettext
	bl	puts
	ldr	r1, .LCPI0_43
	mov	r0, #5
.LPC0_43:
	add	r1, pc, r1
	bl	setlocale
	cmp	r0, #0
	bne	.LBB0_10
@ %bb.9:
	ldr	r0, .LCPI0_44
.LPC0_44:
	add	r0, pc, r0
	bl	puts
.LBB0_10:
	ldr	r0, .LCPI0_45
.LPC0_45:
	add	r0, pc, r0
	bl	gettext
	mov	r4, r0
	ldr	r0, .LCPI0_46
.LPC0_46:
	add	r0, pc, r0
	bl	gettext
	mov	r2, r0
	ldr	r0, .LCPI0_47
	mov	r1, r4
.LPC0_47:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_48
	mov	r0, #5
.LPC0_48:
	add	r1, pc, r1
	bl	setlocale
	cmp	r0, #0
	bne	.LBB0_12
@ %bb.11:
	ldr	r0, .LCPI0_49
.LPC0_49:
	add	r0, pc, r0
	bl	puts
.LBB0_12:
	ldr	r4, .LCPI0_50
	mov	r7, #0
	ldr	r5, .LCPI0_51
.LPC0_50:
	add	r4, pc, r4
.LPC0_51:
	add	r5, pc, r5
.LBB0_13:                               @ =>This Inner Loop Header: Depth=1
	ldr	r6, [r10, -r7, lsl #2]
	mov	r0, r4
	mov	r1, r5
	mov	r2, r6
	bl	ngettext
	mov	r1, r6
	bl	printf
	mov	r0, #124
	bl	putchar
	sub	r7, r7, #1
	cmn	r7, #15
	bne	.LBB0_13
@ %bb.14:
	mov	r0, #10
	bl	putchar
	ldr	r1, .LCPI0_52
	mov	r0, #5
.LPC0_52:
	add	r1, pc, r1
	bl	setlocale
	cmp	r0, #0
	bne	.LBB0_16
@ %bb.15:
	ldr	r0, .LCPI0_53
.LPC0_53:
	add	r0, pc, r0
	bl	puts
.LBB0_16:
	ldr	r4, .LCPI0_54
	mov	r7, #0
	ldr	r5, .LCPI0_55
.LPC0_54:
	add	r4, pc, r4
.LPC0_55:
	add	r5, pc, r5
.LBB0_17:                               @ =>This Inner Loop Header: Depth=1
	ldr	r6, [r10, -r7, lsl #2]
	mov	r0, r4
	mov	r1, r5
	mov	r2, r6
	bl	ngettext
	mov	r1, r6
	bl	printf
	mov	r0, #124
	bl	putchar
	sub	r7, r7, #1
	cmn	r7, #15
	bne	.LBB0_17
@ %bb.18:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_56
	mov	r2, #1
	ldr	r1, .LCPI0_57
.LPC0_56:
	add	r0, pc, r0
.LPC0_57:
	add	r1, pc, r1
	bl	setenv
	ldr	r1, .LCPI0_58
	mov	r0, #5
.LPC0_58:
	add	r1, pc, r1
	bl	setlocale
	ldr	r0, .LCPI0_59
.LPC0_59:
	add	r0, pc, r0
	bl	gettext
	mov	r4, r0
	ldr	r0, .LCPI0_60
.LPC0_60:
	add	r0, pc, r0
	bl	gettext
	mov	r5, r0
	ldr	r0, .LCPI0_61
.LPC0_61:
	add	r0, pc, r0
	bl	gettext
	mov	r3, r0
	ldr	r0, .LCPI0_62
	mov	r1, r4
	mov	r2, r5
.LPC0_62:
	add	r0, pc, r0
	bl	printf
	ldr	r4, .LCPI0_63
	mov	r7, #0
	ldr	r5, .LCPI0_64
.LPC0_63:
	add	r4, pc, r4
.LPC0_64:
	add	r5, pc, r5
.LBB0_19:                               @ =>This Inner Loop Header: Depth=1
	ldr	r6, [r10, -r7, lsl #2]
	mov	r0, r4
	mov	r1, r5
	mov	r2, r6
	bl	ngettext
	mov	r1, r6
	bl	printf
	mov	r0, #124
	bl	putchar
	sub	r7, r7, #1
	cmn	r7, #15
	bne	.LBB0_19
@ %bb.20:
	mov	r0, #10
	bl	putchar
	ldr	r8, .LCPI0_65
	mov	r2, #1
	ldr	r1, .LCPI0_66
.LPC0_65:
	add	r8, pc, r8
.LPC0_66:
	add	r1, pc, r1
	mov	r0, r8
	bl	setenv
	ldr	r6, .LCPI0_67
	ldr	r7, .LCPI0_68
.LPC0_67:
	add	r6, pc, r6
.LPC0_68:
	add	r7, pc, r7
	mov	r0, r6
	mov	r1, r7
	bl	bindtextdomain
	ldr	r1, .LCPI0_69
	mov	r0, r6
.LPC0_69:
	add	r1, pc, r1
	bl	bindtextdomain
	ldr	r5, .LCPI0_70
	mov	r0, #5
.LPC0_70:
	add	r5, pc, r5
	mov	r1, r5
	bl	setlocale
	ldr	r4, .LCPI0_71
.LPC0_71:
	add	r4, pc, r4
	mov	r0, r4
	bl	gettext
	bl	puts
	mov	r0, r8
	bl	unsetenv
	mov	r0, #5
	mov	r1, r5
	bl	setlocale
	mov	r0, r6
	mov	r1, r7
	bl	bindtextdomain
	mov	r0, r4
	bl	gettext
	bl	puts
	ldr	r1, .LCPI0_72
	mov	r0, #6
.LPC0_72:
	add	r1, pc, r1
	bl	setlocale
	mov	r0, r4
	bl	gettext
	bl	puts
	mov	r0, #0
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.p2align	2
@ %bb.21:
.LCPI0_0:
	.long	.L.str-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str.1-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.2-(.LPC0_2+8)
.LCPI0_3:
	.long	_ZL6french-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.4-(.LPC0_4+8)
.LCPI0_5:
	.long	_ZL8canadian-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.5-(.LPC0_6+8)
.LCPI0_7:
	.long	_ZL5times-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.6-(.LPC0_8+8)
.LCPI0_9:
	.long	_ZL6polish-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.7-(.LPC0_10+8)
.LCPI0_11:
	.long	_ZL7slovene-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.8-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.9-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.3-(.LPC0_14+8)
.LCPI0_15:
	.long	.L.str.13-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str.12-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str.11-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.14-(.LPC0_18+8)
.LCPI0_19:
	.long	.L.str.15-(.LPC0_19+8)
.LCPI0_20:
	.long	.L.str.16-(.LPC0_20+8)
.LCPI0_21:
	.long	_ZZL6countsvE3all-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str.60-(.LPC0_22+8)
.LCPI0_23:
	.long	.L.str.61-(.LPC0_23+8)
.LCPI0_24:
	.long	.L.str.17-(.LPC0_24+8)
.LCPI0_25:
	.long	.L.str.18-(.LPC0_25+8)
.LCPI0_26:
	.long	.L.str.15-(.LPC0_26+8)
.LCPI0_27:
	.long	.L.str.20-(.LPC0_27+8)
.LCPI0_28:
	.long	.L.str.21-(.LPC0_28+8)
.LCPI0_29:
	.long	.L.str.19-(.LPC0_29+8)
.LCPI0_30:
	.long	.L.str.3-(.LPC0_30+8)
.LCPI0_31:
	.long	.L.str.23-(.LPC0_31+8)
.LCPI0_32:
	.long	.L.str.22-(.LPC0_32+8)
.LCPI0_33:
	.long	.L.str.24-(.LPC0_33+8)
.LCPI0_34:
	.long	.L.str.26-(.LPC0_34+8)
.LCPI0_35:
	.long	.L.str.26-(.LPC0_35+8)
.LCPI0_36:
	.long	.L.str.27-(.LPC0_36+8)
.LCPI0_37:
	.long	.L.str.25-(.LPC0_37+8)
.LCPI0_38:
	.long	.L.str.60-(.LPC0_38+8)
.LCPI0_39:
	.long	.L.str.61-(.LPC0_39+8)
.LCPI0_40:
	.long	.L.str.23-(.LPC0_40+8)
.LCPI0_41:
	.long	.L.str.28-(.LPC0_41+8)
.LCPI0_42:
	.long	.L.str.29-(.LPC0_42+8)
.LCPI0_43:
	.long	.L.str.30-(.LPC0_43+8)
.LCPI0_44:
	.long	.L.str.31-(.LPC0_44+8)
.LCPI0_45:
	.long	.L.str.15-(.LPC0_45+8)
.LCPI0_46:
	.long	.L.str.21-(.LPC0_46+8)
.LCPI0_47:
	.long	.L.str.32-(.LPC0_47+8)
.LCPI0_48:
	.long	.L.str.33-(.LPC0_48+8)
.LCPI0_49:
	.long	.L.str.34-(.LPC0_49+8)
.LCPI0_50:
	.long	.L.str.60-(.LPC0_50+8)
.LCPI0_51:
	.long	.L.str.61-(.LPC0_51+8)
.LCPI0_52:
	.long	.L.str.35-(.LPC0_52+8)
.LCPI0_53:
	.long	.L.str.36-(.LPC0_53+8)
.LCPI0_54:
	.long	.L.str.60-(.LPC0_54+8)
.LCPI0_55:
	.long	.L.str.61-(.LPC0_55+8)
.LCPI0_56:
	.long	.L.str.37-(.LPC0_56+8)
.LCPI0_57:
	.long	.L.str.38-(.LPC0_57+8)
.LCPI0_58:
	.long	.L.str.17-(.LPC0_58+8)
.LCPI0_59:
	.long	.L.str.15-(.LPC0_59+8)
.LCPI0_60:
	.long	.L.str.20-(.LPC0_60+8)
.LCPI0_61:
	.long	.L.str.21-(.LPC0_61+8)
.LCPI0_62:
	.long	.L.str.39-(.LPC0_62+8)
.LCPI0_63:
	.long	.L.str.60-(.LPC0_63+8)
.LCPI0_64:
	.long	.L.str.61-(.LPC0_64+8)
.LCPI0_65:
	.long	.L.str.37-(.LPC0_65+8)
.LCPI0_66:
	.long	.L.str.40-(.LPC0_66+8)
.LCPI0_67:
	.long	.L.str.3-(.LPC0_67+8)
.LCPI0_68:
	.long	.L.str.8-(.LPC0_68+8)
.LCPI0_69:
	.long	.L.str-(.LPC0_69+8)
.LCPI0_70:
	.long	.L.str.17-(.LPC0_70+8)
.LCPI0_71:
	.long	.L.str.15-(.LPC0_71+8)
.LCPI0_72:
	.long	.L.str.41-(.LPC0_72+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL9cataloguePKcS0_S0_S0_PK4textii
	.type	_ZL9cataloguePKcS0_S0_S0_PK4textii,%function
	.code	32                              @ @_ZL9cataloguePKcS0_S0_S0_PK4textii
_ZL9cataloguePKcS0_S0_S0_PK4textii:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#252
	sub	sp, sp, #252
	mov	r5, r1
	movw	r1, #493
	mov	r8, r3
	mov	r4, r2
	mov	r6, r0
	bl	mkdir
	ldr	r1, .LCPI1_0
	add	r7, sp, #52
	mov	r2, r6
	mov	r3, r5
.LPC1_0:
	add	r1, pc, r1
	mov	r0, r7
	bl	sprintf
	mov	r0, r7
	movw	r1, #493
	bl	mkdir
	str	r4, [sp]
	mov	r0, r7
	ldr	r1, .LCPI1_1
	mov	r2, r6
	mov	r3, r5
.LPC1_1:
	add	r1, pc, r1
	bl	sprintf
	mov	r0, r7
	movw	r1, #493
	bl	mkdir
	ldr	r1, .LCPI1_2
	mov	r0, r7
	str	r4, [sp]
	mov	r2, r6
.LPC1_2:
	add	r1, pc, r1
	str	r1, [sp, #4]
	ldr	r1, .LCPI1_3
	mov	r3, r5
.LPC1_3:
	add	r1, pc, r1
	bl	sprintf
	ldr	r1, .LCPI1_4
	mov	r0, r7
.LPC1_4:
	add	r1, pc, r1
	bl	fopen
	ldr	r10, [sp, #288]
	mov	r1, #28
	ldr	r9, [sp, #292]
	mov	r11, r0
	add	r6, r1, r10, lsl #4
	add	r0, r1, r10, lsl #3
	cmp	r9, #0
	beq	.LBB1_2
@ %bb.1:
	mov	r1, #0
	rev	r0, r0
	str	r1, [sp, #44]
	mov	r2, #469762048
	str	r1, [sp, #28]
	movw	r1, #1173
	movt	r1, #56850
	str	r0, [sp, #40]
	rev	r0, r10
	str	r0, [sp, #32]
	str	r2, [sp, #36]
	rev	r0, r6
	str	r1, [sp, #24]
	b	.LBB1_3
.LBB1_2:
	str	r0, [sp, #40]
	movw	r0, #4830
	movt	r0, #38148
	mov	r2, #0
	str	r0, [sp, #24]
	mov	r0, r6
	str	r2, [sp, #44]
	str	r1, [sp, #36]
	str	r10, [sp, #32]
	str	r2, [sp, #28]
.LBB1_3:
	str	r0, [sp, #48]
	add	r0, sp, #24
	mov	r1, #4
	mov	r2, #7
	mov	r3, r11
	bl	fwrite
	cmp	r10, #1
	blt	.LBB1_15
@ %bb.4:
	str	r8, [sp, #12]                   @ 4-byte Spill
	add	r7, r8, #8
	add	r8, sp, #16
	mov	r5, r10
.LBB1_5:                                @ =>This Inner Loop Header: Depth=1
	ldr	r4, [r7], #16
	cmp	r9, #0
	mov	r0, r6
	mov	r1, #4
	revne	r0, r0
	str	r0, [sp, #20]
	mov	r0, r4
	mov	r2, #2
	revne	r0, r0
	str	r0, [sp, #16]
	mov	r0, r8
	mov	r3, r11
	bl	fwrite
	add	r0, r6, r4
	subs	r5, r5, #1
	add	r6, r0, #1
	bne	.LBB1_5
@ %bb.6:
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	cmp	r10, #1
	blt	.LBB1_15
@ %bb.7:
	add	r7, r0, #12
	add	r4, sp, #16
	mov	r5, r10
.LBB1_8:                                @ =>This Inner Loop Header: Depth=1
	ldr	r8, [r7], #16
	cmp	r9, #0
	mov	r0, r6
	mov	r1, #4
	revne	r0, r0
	str	r0, [sp, #20]
	mov	r0, r8
	mov	r2, #2
	revne	r0, r0
	str	r0, [sp, #16]
	mov	r0, r4
	mov	r3, r11
	bl	fwrite
	add	r0, r6, r8
	subs	r5, r5, #1
	add	r6, r0, #1
	bne	.LBB1_8
@ %bb.9:
	ldr	r6, [sp, #12]                   @ 4-byte Reload
	cmp	r10, #1
	blt	.LBB1_15
@ %bb.10:
	add	r4, r6, #8
	mov	r5, r10
.LBB1_11:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r4, #-8]
	mov	r3, r11
	ldr	r1, [r4], #16
	add	r2, r1, #1
	mov	r1, #1
	bl	fwrite
	subs	r5, r5, #1
	bne	.LBB1_11
@ %bb.12:
	cmp	r10, #1
	blt	.LBB1_15
@ %bb.13:
	add	r4, r6, #12
.LBB1_14:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r4, #-8]
	mov	r3, r11
	ldr	r1, [r4], #16
	add	r2, r1, #1
	mov	r1, #1
	bl	fwrite
	subs	r10, r10, #1
	bne	.LBB1_14
.LBB1_15:
	mov	r0, r11
	add	sp, sp, #252
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	b	fclose
	.p2align	2
@ %bb.16:
.LCPI1_0:
	.long	.L.str.42-(.LPC1_0+8)
.LCPI1_1:
	.long	.L.str.43-(.LPC1_1+8)
.LCPI1_2:
	.long	.L.str.3-(.LPC1_2+8)
.LCPI1_3:
	.long	.L.str.44-(.LPC1_3+8)
.LCPI1_4:
	.long	.L.str.45-(.LPC1_4+8)
.Lfunc_end1:
	.size	_ZL9cataloguePKcS0_S0_S0_PK4textii, .Lfunc_end1-_ZL9cataloguePKcS0_S0_S0_PK4textii
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"texts"
	.size	.L.str, 6

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"fr"
	.size	.L.str.1, 3

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"LC_MESSAGES"
	.size	.L.str.2, 12

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"tool"
	.size	.L.str.3, 5

	.type	_ZL6french,%object              @ @_ZL6french
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZL6french:
	.long	.L.str.26
	.long	.L.str.46
	.long	0                               @ 0x0
	.long	82                              @ 0x52
	.long	.L.str.21
	.long	.L.str.47
	.long	11                              @ 0xb
	.long	17                              @ 0x11
	.long	.L.str.15
	.long	.L.str.48
	.long	4                               @ 0x4
	.long	6                               @ 0x6
	.long	.L.str.24
	.long	.L.str.49
	.long	9                               @ 0x9
	.long	7                               @ 0x7
	.long	.L.str.50
	.long	.L.str.51
	.long	17                              @ 0x11
	.long	22                              @ 0x16
	.size	_ZL6french, 80

	.type	.L.str.4,%object                @ @.str.4
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.4:
	.asciz	"fr_CA"
	.size	.L.str.4, 6

	.type	_ZL8canadian,%object            @ @_ZL8canadian
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZL8canadian:
	.long	.L.str.26
	.long	.L.str.52
	.long	0                               @ 0x0
	.long	40                              @ 0x28
	.long	.L.str.15
	.long	.L.str.53
	.long	4                               @ 0x4
	.long	11                              @ 0xb
	.size	_ZL8canadian, 32

	.type	.L.str.5,%object                @ @.str.5
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.5:
	.asciz	"LC_TIME"
	.size	.L.str.5, 8

	.type	_ZL5times,%object               @ @_ZL5times
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZL5times:
	.long	.L.str.26
	.long	.L.str.52
	.long	0                               @ 0x0
	.long	40                              @ 0x28
	.long	.L.str.15
	.long	.L.str.54
	.long	4                               @ 0x4
	.long	5                               @ 0x5
	.size	_ZL5times, 32

	.type	.L.str.6,%object                @ @.str.6
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.6:
	.asciz	"pl.utf8"
	.size	.L.str.6, 8

	.type	_ZL6polish,%object              @ @_ZL6polish
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZL6polish:
	.long	.L.str.26
	.long	.L.str.55
	.long	0                               @ 0x0
	.long	141                             @ 0x8d
	.long	.L.str.50
	.long	.L.str.56
	.long	17                              @ 0x11
	.long	24                              @ 0x18
	.size	_ZL6polish, 32

	.type	.L.str.7,%object                @ @.str.7
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.7:
	.asciz	"sl_SI"
	.size	.L.str.7, 6

	.type	_ZL7slovene,%object             @ @_ZL7slovene
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
_ZL7slovene:
	.long	.L.str.26
	.long	.L.str.57
	.long	0                               @ 0x0
	.long	135                             @ 0x87
	.long	.L.str.20
	.long	.L.str.58
	.long	5                               @ 0x5
	.long	5                               @ 0x5
	.long	.L.str.50
	.long	.L.str.59
	.long	17                              @ 0x11
	.long	46                              @ 0x2e
	.size	_ZL7slovene, 48

	.type	.L.str.8,%object                @ @.str.8
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.8:
	.asciz	"others"
	.size	.L.str.8, 7

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"%s, "
	.size	.L.str.9, 5

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"%s "
	.size	.L.str.11, 4

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"a set"
	.size	.L.str.12, 6

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"no set"
	.size	.L.str.13, 7

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"UTF-8"
	.size	.L.str.14, 6

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"Open"
	.size	.L.str.15, 5

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"%d %s\n"
	.size	.L.str.16, 7

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"fr_FR.UTF-8"
	.size	.L.str.17, 12

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"no French"
	.size	.L.str.18, 10

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"%s, %s, %s%d\n"
	.size	.L.str.19, 14

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"Close"
	.size	.L.str.20, 6

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"Good \"day\"\n"
	.size	.L.str.21, 12

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"%s, %s, %s\n"
	.size	.L.str.22, 12

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"none"
	.size	.L.str.23, 5

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"door\004Open"
	.size	.L.str.24, 10

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"%d\n"
	.size	.L.str.25, 4

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.zero	1
	.size	.L.str.26, 1

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"Plural-Forms"
	.size	.L.str.27, 13

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"one"
	.size	.L.str.28, 4

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"many"
	.size	.L.str.29, 5

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"fr_CA.UTF-8"
	.size	.L.str.30, 12

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"no Canadian French"
	.size	.L.str.31, 19

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"%s, %s"
	.size	.L.str.32, 7

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"pl_PL.UTF-8"
	.size	.L.str.33, 12

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"no Polish"
	.size	.L.str.34, 10

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"sl_SI.UTF-8"
	.size	.L.str.35, 12

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"no Slovene"
	.size	.L.str.36, 11

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"LANGUAGE"
	.size	.L.str.37, 9

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"xx:pl:sl_SI:fr"
	.size	.L.str.38, 15

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	"%s, %s, %s"
	.size	.L.str.39, 11

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"C:fr"
	.size	.L.str.40, 5

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"C"
	.size	.L.str.41, 2

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"%s/%s"
	.size	.L.str.42, 6

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"%s/%s/%s"
	.size	.L.str.43, 9

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"%s/%s/%s/%s.mo"
	.size	.L.str.44, 15

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"w"
	.size	.L.str.45, 2

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	"Content-Type: text/plain; charset=UTF-8\nPlural-Forms: nplurals=2; plural=(n > 1);\n"
	.size	.L.str.46, 83

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	"Bonne \"journ\303\251e\"\n"
	.size	.L.str.47, 18

	.type	.L.str.48,%object               @ @.str.48
.L.str.48:
	.asciz	"Ouvrir"
	.size	.L.str.48, 7

	.type	.L.str.49,%object               @ @.str.49
.L.str.49:
	.asciz	"Ouverte"
	.size	.L.str.49, 8

	.type	.L.str.50,%object               @ @.str.50
	.section	.rodata,"a",%progbits
.L.str.50:
	.asciz	"one file\000%d files"
	.size	.L.str.50, 18

	.type	.L.str.51,%object               @ @.str.51
.L.str.51:
	.asciz	"un fichier\000%d fichiers"
	.size	.L.str.51, 23

	.type	.L.str.52,%object               @ @.str.52
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.52:
	.asciz	"Content-Type: text/plain; charset=UTF-8\n"
	.size	.L.str.52, 41

	.type	.L.str.53,%object               @ @.str.53
.L.str.53:
	.asciz	"Ouvrir (CA)"
	.size	.L.str.53, 12

	.type	.L.str.54,%object               @ @.str.54
.L.str.54:
	.asciz	"Heure"
	.size	.L.str.54, 6

	.type	.L.str.55,%object               @ @.str.55
.L.str.55:
	.asciz	"Content-Type: text/plain; charset=UTF-8\nPlural-Forms: nplurals=3; plural=(n==1 ? 0 : n%10>=2 && n%10<=4 && (n%100<10 || n%100>=20) ? 1 : 2);\n"
	.size	.L.str.55, 142

	.type	.L.str.56,%object               @ @.str.56
	.section	.rodata,"a",%progbits
.L.str.56:
	.asciz	"plik\000%d pliki\000%d plik\303\263w"
	.size	.L.str.56, 25

	.type	.L.str.57,%object               @ @.str.57
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.57:
	.asciz	"Content-Type: text/plain; charset=UTF-8\nPlural-Forms: nplurals=4; plural=(n%100==1 ? 1 : n%100==2 ? 2 : n%100==3 || n%100==4 ? 3 : 0);\n"
	.size	.L.str.57, 136

	.type	.L.str.58,%object               @ @.str.58
.L.str.58:
	.asciz	"Zapri"
	.size	.L.str.58, 6

	.type	.L.str.59,%object               @ @.str.59
	.section	.rodata,"a",%progbits
.L.str.59:
	.asciz	"%d datotek\000%d datoteka\000%d datoteki\000%d datoteke"
	.size	.L.str.59, 47

	.type	_ZZL6countsvE3all,%object       @ @_ZZL6countsvE3all
	.p2align	2, 0x0
_ZZL6countsvE3all:
	.long	0                               @ 0x0
	.long	1                               @ 0x1
	.long	2                               @ 0x2
	.long	3                               @ 0x3
	.long	4                               @ 0x4
	.long	5                               @ 0x5
	.long	11                              @ 0xb
	.long	12                              @ 0xc
	.long	21                              @ 0x15
	.long	22                              @ 0x16
	.long	25                              @ 0x19
	.long	101                             @ 0x65
	.long	103                             @ 0x67
	.long	112                             @ 0x70
	.long	122                             @ 0x7a
	.size	_ZZL6countsvE3all, 60

	.type	.L.str.60,%object               @ @.str.60
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.60:
	.asciz	"one file"
	.size	.L.str.60, 9

	.type	.L.str.61,%object               @ @.str.61
.L.str.61:
	.asciz	"%d files"
	.size	.L.str.61, 9

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym _ZL6french
	.addrsig_sym _ZL8canadian
	.addrsig_sym _ZL5times
	.addrsig_sym _ZL6polish
	.addrsig_sym _ZL7slovene
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

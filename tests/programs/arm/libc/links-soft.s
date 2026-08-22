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
	.file	"links.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#104
	sub	sp, sp, #104
	mvn	r4, #0
.LBB0_1:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	bl	strerror
	bl	puts
	add	r4, r4, #1
	cmp	r4, #136
	bne	.LBB0_1
@ %bb.2:
	ldr	r1, .LCPI0_206
	add	r0, sp, #16
.LPC0_0:
	add	r1, pc, r1
	mov	r2, r0
	ldm	r1!, {r3, r5, r6, r7}
	stm	r2!, {r3, r5, r6, r7}
	ldrb	r1, [r1]
	strb	r1, [r2]
	movw	r1, #11822
	movt	r1, #46
	str	r1, [sp, #12]
	bl	mkdtemp
	mov	r4, #1
	cmp	r0, #0
	beq	.LBB0_121
@ %bb.3:
	add	r0, sp, #16
	bl	chdir
	cmp	r0, #0
	bmi	.LBB0_121
@ %bb.4:
	ldr	r0, .LCPI0_207
	mov	r1, #4096
.LPC0_1:
	add	r0, pc, r0
	bl	getcwd
	cmp	r0, #0
	beq	.LBB0_121
@ %bb.5:
	ldr	r0, .LCPI0_208
	ldr	r1, .LCPI0_209
.LPC0_2:
	add	r0, pc, r0
.LPC0_3:
	add	r1, pc, r1
	bl	fopen
	cmp	r0, #0
	beq	.LBB0_7
@ %bb.6:
	mov	r4, r0
	ldr	r0, .LCPI0_210
	mov	r1, #5
	mov	r2, #1
.LPC0_6:
	add	r0, pc, r0
	mov	r3, r4
	bl	fwrite
	mov	r0, r4
	bl	fclose
	b	.LBB0_8
.LBB0_7:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	ldr	r0, .LCPI0_211
	ldr	r1, .LCPI0_212
	mvn	r2, #0
.LPC0_4:
	add	r0, pc, r0
.LPC0_5:
	add	r1, pc, r1
	bl	printf
.LBB0_8:
	ldr	r0, .LCPI0_213
	ldr	r1, .LCPI0_214
.LPC0_7:
	add	r0, pc, r0
.LPC0_8:
	add	r1, pc, r1
	bl	link
	ldr	r4, .LCPI0_215
	mov	r2, r0
	cmn	r0, #1
.LPC0_9:
	add	r4, pc, r4
	mov	r3, r4
	bgt	.LBB0_10
@ %bb.9:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_10:
	ldr	r0, .LCPI0_10
	ldr	r1, .LCPI0_11
.LPC0_10:
	add	r0, pc, r0
.LPC0_11:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_12
	ldr	r1, .LCPI0_13
.LPC0_12:
	add	r0, pc, r0
.LPC0_13:
	add	r1, pc, r1
	bl	link
	mov	r2, r0
	cmn	r0, #1
	bgt	.LBB0_12
@ %bb.11:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r4, r0
	mvn	r2, #0
.LBB0_12:
	ldr	r0, .LCPI0_14
	mov	r3, r4
	ldr	r1, .LCPI0_15
.LPC0_14:
	add	r0, pc, r0
.LPC0_15:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_16
.LPC0_16:
	add	r0, pc, r0
	bl	kind
	ldr	r0, .LCPI0_17
	ldr	r1, .LCPI0_18
.LPC0_17:
	add	r0, pc, r0
.LPC0_18:
	add	r1, pc, r1
	bl	fopen
	cmp	r0, #0
	beq	.LBB0_14
@ %bb.13:
	mov	r4, r0
	ldr	r0, .LCPI0_21
	mov	r1, #6
	mov	r2, #1
.LPC0_21:
	add	r0, pc, r0
	mov	r3, r4
	bl	fwrite
	mov	r0, r4
	bl	fclose
	b	.LBB0_15
.LBB0_14:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	ldr	r0, .LCPI0_19
	ldr	r1, .LCPI0_20
	mvn	r2, #0
.LPC0_19:
	add	r0, pc, r0
.LPC0_20:
	add	r1, pc, r1
	bl	printf
.LBB0_15:
	ldr	r4, .LCPI0_22
.LPC0_22:
	add	r4, pc, r4
	mov	r0, r4
	bl	get
	mov	r0, r4
	bl	unlink
	ldr	r4, .LCPI0_23
	mov	r2, r0
	cmn	r0, #1
.LPC0_23:
	add	r4, pc, r4
	mov	r3, r4
	bgt	.LBB0_17
@ %bb.16:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_17:
	ldr	r0, .LCPI0_24
	ldr	r1, .LCPI0_25
.LPC0_24:
	add	r0, pc, r0
.LPC0_25:
	add	r1, pc, r1
	bl	printf
	ldr	r5, .LCPI0_26
.LPC0_26:
	add	r5, pc, r5
	mov	r0, r5
	bl	kind
	mov	r0, r5
	bl	get
	ldr	r0, .LCPI0_27
	ldr	r1, .LCPI0_28
.LPC0_27:
	add	r0, pc, r0
.LPC0_28:
	add	r1, pc, r1
	bl	link
	mov	r2, r0
	cmn	r0, #1
	mov	r3, r4
	bgt	.LBB0_19
@ %bb.18:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_19:
	ldr	r0, .LCPI0_29
	ldr	r1, .LCPI0_30
.LPC0_29:
	add	r0, pc, r0
.LPC0_30:
	add	r1, pc, r1
	bl	printf
	ldr	r5, .LCPI0_31
	movw	r1, #493
.LPC0_31:
	add	r5, pc, r5
	mov	r0, r5
	bl	mkdir
	ldr	r1, .LCPI0_32
	mov	r0, r5
.LPC0_32:
	add	r1, pc, r1
	bl	link
	mov	r2, r0
	cmn	r0, #1
	mov	r3, r4
	bgt	.LBB0_21
@ %bb.20:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_21:
	ldr	r0, .LCPI0_33
	ldr	r1, .LCPI0_34
.LPC0_33:
	add	r0, pc, r0
.LPC0_34:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	mvn	r2, #99
	str	r0, [sp]
	mvn	r0, #99
	ldr	r1, .LCPI0_35
	ldr	r3, .LCPI0_36
.LPC0_35:
	add	r1, pc, r1
.LPC0_36:
	add	r3, pc, r3
	bl	linkat
	mov	r2, r0
	cmn	r0, #1
	mov	r3, r4
	bgt	.LBB0_23
@ %bb.22:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_23:
	ldr	r0, .LCPI0_37
	ldr	r1, .LCPI0_38
.LPC0_37:
	add	r0, pc, r0
.LPC0_38:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_39
	ldr	r1, .LCPI0_40
.LPC0_39:
	add	r0, pc, r0
.LPC0_40:
	add	r1, pc, r1
	bl	rename
	mov	r2, r0
	cmn	r0, #1
	mov	r3, r4
	bgt	.LBB0_25
@ %bb.24:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_25:
	ldr	r0, .LCPI0_41
	ldr	r1, .LCPI0_42
.LPC0_41:
	add	r0, pc, r0
.LPC0_42:
	add	r1, pc, r1
	bl	printf
	ldr	r5, .LCPI0_43
.LPC0_43:
	add	r5, pc, r5
	mov	r0, r5
	bl	kind
	ldr	r1, .LCPI0_44
	mov	r0, r5
.LPC0_44:
	add	r1, pc, r1
	bl	symlink
	mov	r2, r0
	cmn	r0, #1
	mov	r3, r4
	bgt	.LBB0_27
@ %bb.26:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_27:
	ldr	r0, .LCPI0_45
	ldr	r1, .LCPI0_46
.LPC0_45:
	add	r0, pc, r0
.LPC0_46:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_47
	ldr	r1, .LCPI0_48
.LPC0_47:
	add	r0, pc, r0
.LPC0_48:
	add	r1, pc, r1
	bl	symlink
	mov	r2, r0
	cmn	r0, #1
	mov	r3, r4
	bgt	.LBB0_29
@ %bb.28:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_29:
	ldr	r0, .LCPI0_49
	ldr	r1, .LCPI0_50
.LPC0_49:
	add	r0, pc, r0
.LPC0_50:
	add	r1, pc, r1
	bl	printf
	ldr	r1, .LCPI0_51
	mov	r0, r4
.LPC0_51:
	add	r1, pc, r1
	bl	symlink
	mov	r2, r0
	cmn	r0, #1
	mov	r3, r4
	bgt	.LBB0_31
@ %bb.30:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_31:
	ldr	r0, .LCPI0_52
	ldr	r1, .LCPI0_53
.LPC0_52:
	add	r0, pc, r0
.LPC0_53:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_54
	ldr	r1, .LCPI0_55
.LPC0_54:
	add	r0, pc, r0
.LPC0_55:
	add	r1, pc, r1
	bl	symlink
	mov	r2, r0
	cmn	r0, #1
	mov	r3, r4
	bgt	.LBB0_33
@ %bb.32:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_33:
	ldr	r0, .LCPI0_56
	ldr	r1, .LCPI0_57
.LPC0_56:
	add	r0, pc, r0
.LPC0_57:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_58
	ldr	r1, .LCPI0_59
.LPC0_58:
	add	r0, pc, r0
.LPC0_59:
	add	r1, pc, r1
	bl	symlink
	mov	r2, r0
	cmn	r0, #1
	mov	r3, r4
	bgt	.LBB0_35
@ %bb.34:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_35:
	ldr	r0, .LCPI0_60
	ldr	r1, .LCPI0_61
.LPC0_60:
	add	r0, pc, r0
.LPC0_61:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_62
.LPC0_62:
	add	r0, pc, r0
	mov	r1, r0
	bl	symlink
	mov	r2, r0
	cmn	r0, #1
	mov	r3, r4
	bgt	.LBB0_37
@ %bb.36:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_37:
	ldr	r0, .LCPI0_63
	ldr	r1, .LCPI0_64
.LPC0_63:
	add	r0, pc, r0
.LPC0_64:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_65
	ldr	r1, .LCPI0_66
.LPC0_65:
	add	r0, pc, r0
.LPC0_66:
	add	r1, pc, r1
	bl	symlink
	mov	r2, r0
	cmn	r0, #1
	bgt	.LBB0_39
@ %bb.38:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r4, r0
	mvn	r2, #0
.LBB0_39:
	ldr	r0, .LCPI0_67
	mov	r3, r4
	ldr	r1, .LCPI0_68
.LPC0_67:
	add	r0, pc, r0
.LPC0_68:
	add	r1, pc, r1
	bl	printf
	ldr	r4, .LCPI0_69
.LPC0_69:
	add	r4, pc, r4
	mov	r0, r4
	bl	kind
	ldr	r0, .LCPI0_70
.LPC0_70:
	add	r0, pc, r0
	bl	kind
	ldr	r0, .LCPI0_71
.LPC0_71:
	add	r0, pc, r0
	bl	kind
	ldr	r0, .LCPI0_72
.LPC0_72:
	add	r0, pc, r0
	bl	kind
	ldr	r5, .LCPI0_73
.LPC0_73:
	add	r5, pc, r5
	mov	r0, r5
	bl	kind
	ldr	r6, .LCPI0_74
.LPC0_74:
	add	r6, pc, r6
	mov	r0, r6
	bl	kind
	mov	r0, r4
	bl	get
	ldr	r0, .LCPI0_75
.LPC0_75:
	add	r0, pc, r0
	bl	get
	ldr	r0, .LCPI0_76
.LPC0_76:
	add	r0, pc, r0
	bl	get
	mov	r0, r5
	bl	get
	mov	r0, r6
	bl	get
	add	r1, sp, #40
	mov	r0, r4
	mov	r2, #64
	bl	readlink
	cmn	r0, #1
	ble	.LBB0_41
@ %bb.40:
	mov	r2, r0
	ldr	r0, .LCPI0_79
	ldr	r1, .LCPI0_80
	add	r3, sp, #40
.LPC0_79:
	add	r0, pc, r0
.LPC0_80:
	add	r1, pc, r1
	b	.LBB0_42
.LBB0_41:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	ldr	r0, .LCPI0_77
	ldr	r1, .LCPI0_78
	mvn	r2, #0
.LPC0_77:
	add	r0, pc, r0
.LPC0_78:
	add	r1, pc, r1
.LBB0_42:
	bl	printf
	ldr	r0, .LCPI0_81
	add	r1, sp, #40
	mov	r2, #64
.LPC0_81:
	add	r0, pc, r0
	bl	readlink
	cmn	r0, #1
	ble	.LBB0_44
@ %bb.43:
	mov	r2, r0
	ldr	r0, .LCPI0_84
	ldr	r1, .LCPI0_85
	add	r3, sp, #40
.LPC0_84:
	add	r0, pc, r0
.LPC0_85:
	add	r1, pc, r1
	b	.LBB0_45
.LBB0_44:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	ldr	r0, .LCPI0_82
	ldr	r1, .LCPI0_83
	mvn	r2, #0
.LPC0_82:
	add	r0, pc, r0
.LPC0_83:
	add	r1, pc, r1
.LBB0_45:
	bl	printf
	ldr	r0, .LCPI0_86
	add	r1, sp, #40
	mov	r2, #64
.LPC0_86:
	add	r0, pc, r0
	bl	readlink
	cmn	r0, #1
	ble	.LBB0_47
@ %bb.46:
	mov	r2, r0
	ldr	r0, .LCPI0_89
	ldr	r1, .LCPI0_90
	add	r3, sp, #40
.LPC0_89:
	add	r0, pc, r0
.LPC0_90:
	add	r1, pc, r1
	b	.LBB0_48
.LBB0_47:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	ldr	r0, .LCPI0_87
	ldr	r1, .LCPI0_88
	mvn	r2, #0
.LPC0_87:
	add	r0, pc, r0
.LPC0_88:
	add	r1, pc, r1
.LBB0_48:
	bl	printf
	ldr	r0, .LCPI0_91
	add	r1, sp, #40
	mov	r2, #64
.LPC0_91:
	add	r0, pc, r0
	bl	readlink
	cmn	r0, #1
	ble	.LBB0_50
@ %bb.49:
	mov	r2, r0
	ldr	r0, .LCPI0_94
	ldr	r1, .LCPI0_95
	add	r3, sp, #40
.LPC0_94:
	add	r0, pc, r0
.LPC0_95:
	add	r1, pc, r1
	b	.LBB0_51
.LBB0_50:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	ldr	r0, .LCPI0_92
	ldr	r1, .LCPI0_93
	mvn	r2, #0
.LPC0_92:
	add	r0, pc, r0
.LPC0_93:
	add	r1, pc, r1
.LBB0_51:
	bl	printf
	ldr	r0, .LCPI0_96
	add	r1, sp, #40
	mov	r2, #64
.LPC0_96:
	add	r0, pc, r0
	bl	readlink
	cmn	r0, #1
	ble	.LBB0_53
@ %bb.52:
	mov	r2, r0
	ldr	r0, .LCPI0_99
	ldr	r1, .LCPI0_100
	add	r3, sp, #40
.LPC0_99:
	add	r0, pc, r0
.LPC0_100:
	add	r1, pc, r1
	b	.LBB0_54
.LBB0_53:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	ldr	r0, .LCPI0_97
	ldr	r1, .LCPI0_98
	mvn	r2, #0
.LPC0_97:
	add	r0, pc, r0
.LPC0_98:
	add	r1, pc, r1
.LBB0_54:
	bl	printf
	ldr	r0, .LCPI0_101
	add	r1, sp, #40
	mov	r2, #64
.LPC0_101:
	add	r0, pc, r0
	bl	readlink
	cmn	r0, #1
	ble	.LBB0_56
@ %bb.55:
	mov	r2, r0
	ldr	r0, .LCPI0_104
	ldr	r1, .LCPI0_105
	add	r3, sp, #40
.LPC0_104:
	add	r0, pc, r0
.LPC0_105:
	add	r1, pc, r1
	b	.LBB0_57
.LBB0_56:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	ldr	r0, .LCPI0_102
	ldr	r1, .LCPI0_103
	mvn	r2, #0
.LPC0_102:
	add	r0, pc, r0
.LPC0_103:
	add	r1, pc, r1
.LBB0_57:
	bl	printf
	ldr	r0, .LCPI0_106
	add	r1, sp, #12
	mov	r2, #3
.LPC0_106:
	add	r0, pc, r0
	bl	readlink
	ldr	r4, .LCPI0_107
	mov	r2, r0
	cmn	r0, #1
.LPC0_107:
	add	r4, pc, r4
	mov	r3, r4
	bgt	.LBB0_59
@ %bb.58:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_59:
	ldr	r0, .LCPI0_108
	ldr	r1, .LCPI0_109
.LPC0_108:
	add	r0, pc, r0
.LPC0_109:
	add	r1, pc, r1
	bl	printf
	add	r5, sp, #12
	mov	r0, r5
	bl	puts
	ldr	r0, .LCPI0_110
	mov	r1, r5
	mov	r2, #0
.LPC0_110:
	add	r0, pc, r0
	bl	readlink
	mov	r2, r0
	cmn	r0, #1
	bgt	.LBB0_61
@ %bb.60:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r4, r0
	mvn	r2, #0
.LBB0_61:
	ldr	r0, .LCPI0_111
	mov	r3, r4
	ldr	r1, .LCPI0_112
.LPC0_111:
	add	r0, pc, r0
.LPC0_112:
	add	r1, pc, r1
	bl	printf
	ldr	r5, .LCPI0_113
.LPC0_113:
	add	r5, pc, r5
	mov	r0, r5
	bl	where
	ldr	r0, .LCPI0_114
.LPC0_114:
	add	r0, pc, r0
	bl	where
	ldr	r0, .LCPI0_115
.LPC0_115:
	add	r0, pc, r0
	bl	where
	ldr	r0, .LCPI0_116
.LPC0_116:
	add	r0, pc, r0
	bl	where
	ldr	r0, .LCPI0_117
.LPC0_117:
	add	r0, pc, r0
	bl	where
	ldr	r0, .LCPI0_118
.LPC0_118:
	add	r0, pc, r0
	bl	where
	ldr	r0, .LCPI0_119
.LPC0_119:
	add	r0, pc, r0
	bl	where
	ldr	r0, .LCPI0_120
.LPC0_120:
	add	r0, pc, r0
	bl	where
	ldr	r0, .LCPI0_121
.LPC0_121:
	add	r0, pc, r0
	bl	where
	ldr	r4, .LCPI0_122
.LPC0_122:
	add	r4, pc, r4
	mov	r0, r4
	bl	where
	ldr	r0, .LCPI0_123
.LPC0_123:
	add	r0, pc, r0
	bl	where
	ldr	r0, .LCPI0_124
.LPC0_124:
	add	r0, pc, r0
	bl	where
	ldr	r1, .LCPI0_125
	mov	r0, r5
.LPC0_125:
	add	r1, pc, r1
	bl	fopen
	cmp	r0, #0
	beq	.LBB0_63
@ %bb.62:
	mov	r5, r0
	ldr	r0, .LCPI0_128
	mov	r1, #5
	mov	r2, #1
.LPC0_128:
	add	r0, pc, r0
	mov	r3, r5
	bl	fwrite
	mov	r0, r5
	bl	fclose
	b	.LBB0_64
.LBB0_63:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	ldr	r0, .LCPI0_126
	ldr	r1, .LCPI0_127
	mvn	r2, #0
.LPC0_126:
	add	r0, pc, r0
.LPC0_127:
	add	r1, pc, r1
	bl	printf
.LBB0_64:
	ldr	r0, .LCPI0_129
.LPC0_129:
	add	r0, pc, r0
	bl	get
	ldr	r0, .LCPI0_130
	mov	r1, #193
	mov	r2, #420
.LPC0_130:
	add	r0, pc, r0
	bl	open
	mov	r2, r0
	cmn	r0, #1
	bgt	.LBB0_66
@ %bb.65:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r4, r0
	mvn	r2, #0
.LBB0_66:
	ldr	r0, .LCPI0_131
	mov	r3, r4
	ldr	r1, .LCPI0_132
.LPC0_131:
	add	r0, pc, r0
.LPC0_132:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_133
	ldr	r1, .LCPI0_134
.LPC0_133:
	add	r0, pc, r0
.LPC0_134:
	add	r1, pc, r1
	bl	fopen
	cmp	r0, #0
	beq	.LBB0_68
@ %bb.67:
	mov	r4, r0
	ldr	r0, .LCPI0_137
	mov	r1, #7
	mov	r2, #1
.LPC0_137:
	add	r0, pc, r0
	mov	r3, r4
	bl	fwrite
	mov	r0, r4
	bl	fclose
	b	.LBB0_69
.LBB0_68:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	ldr	r0, .LCPI0_135
	ldr	r1, .LCPI0_136
	mvn	r2, #0
.LPC0_135:
	add	r0, pc, r0
.LPC0_136:
	add	r1, pc, r1
	bl	printf
.LBB0_69:
	ldr	r0, .LCPI0_138
.LPC0_138:
	add	r0, pc, r0
	bl	get
	ldr	r0, .LCPI0_139
	mov	r1, #32768
.LPC0_139:
	add	r0, pc, r0
	bl	open
	ldr	r4, .LCPI0_140
	mov	r2, r0
	cmn	r0, #1
.LPC0_140:
	add	r4, pc, r4
	mov	r3, r4
	bgt	.LBB0_71
@ %bb.70:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_71:
	ldr	r0, .LCPI0_141
	ldr	r1, .LCPI0_142
.LPC0_141:
	add	r0, pc, r0
.LPC0_142:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_143
	mov	r1, #49152
.LPC0_143:
	add	r0, pc, r0
	bl	open
	mov	r2, r0
	cmn	r0, #1
	mov	r3, r4
	bgt	.LBB0_73
@ %bb.72:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_73:
	ldr	r0, .LCPI0_144
	ldr	r1, .LCPI0_145
.LPC0_144:
	add	r0, pc, r0
.LPC0_145:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_146
	movw	r1, #493
.LPC0_146:
	add	r0, pc, r0
	bl	mkdir
	mov	r2, r0
	cmn	r0, #1
	mov	r3, r4
	bgt	.LBB0_75
@ %bb.74:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_75:
	ldr	r0, .LCPI0_147
	ldr	r1, .LCPI0_148
.LPC0_147:
	add	r0, pc, r0
.LPC0_148:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_149
.LPC0_149:
	add	r0, pc, r0
	bl	rmdir
	mov	r2, r0
	cmn	r0, #1
	mov	r3, r4
	bgt	.LBB0_77
@ %bb.76:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_77:
	ldr	r0, .LCPI0_150
	ldr	r1, .LCPI0_151
.LPC0_150:
	add	r0, pc, r0
.LPC0_151:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_152
.LPC0_152:
	add	r0, pc, r0
	bl	rmdir
	mov	r2, r0
	cmn	r0, #1
	mov	r3, r4
	bgt	.LBB0_79
@ %bb.78:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_79:
	ldr	r0, .LCPI0_153
	ldr	r1, .LCPI0_154
.LPC0_153:
	add	r0, pc, r0
.LPC0_154:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_155
.LPC0_155:
	add	r0, pc, r0
	bl	unlink
	mov	r2, r0
	cmn	r0, #1
	mov	r3, r4
	bgt	.LBB0_81
@ %bb.80:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_81:
	ldr	r0, .LCPI0_156
	ldr	r1, .LCPI0_157
.LPC0_156:
	add	r0, pc, r0
.LPC0_157:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_158
	ldr	r1, .LCPI0_159
.LPC0_158:
	add	r0, pc, r0
.LPC0_159:
	add	r1, pc, r1
	bl	rename
	mov	r2, r0
	cmn	r0, #1
	bgt	.LBB0_83
@ %bb.82:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r4, r0
	mvn	r2, #0
.LBB0_83:
	ldr	r0, .LCPI0_160
	mov	r3, r4
	ldr	r1, .LCPI0_161
.LPC0_160:
	add	r0, pc, r0
.LPC0_161:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_162
	add	r1, sp, #40
	mov	r2, #64
.LPC0_162:
	add	r0, pc, r0
	bl	readlink
	cmn	r0, #1
	ble	.LBB0_85
@ %bb.84:
	mov	r2, r0
	ldr	r0, .LCPI0_165
	ldr	r1, .LCPI0_166
	add	r3, sp, #40
.LPC0_165:
	add	r0, pc, r0
.LPC0_166:
	add	r1, pc, r1
	b	.LBB0_86
.LBB0_85:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	ldr	r0, .LCPI0_163
	ldr	r1, .LCPI0_164
	mvn	r2, #0
.LPC0_163:
	add	r0, pc, r0
.LPC0_164:
	add	r1, pc, r1
.LBB0_86:
	bl	printf
	ldr	r0, .LCPI0_167
.LPC0_167:
	add	r0, pc, r0
	bl	get
	ldr	r0, .LCPI0_168
	ldr	r1, .LCPI0_169
.LPC0_168:
	add	r0, pc, r0
.LPC0_169:
	add	r1, pc, r1
	bl	link
	cmn	r0, #1
	ble	.LBB0_88
@ %bb.87:
	ldr	r3, .LCPI0_170
	mov	r2, r0
.LPC0_170:
	add	r3, pc, r3
	b	.LBB0_89
.LBB0_88:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_89:
	ldr	r0, .LCPI0_171
	ldr	r1, .LCPI0_172
.LPC0_171:
	add	r0, pc, r0
.LPC0_172:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_173
	add	r1, sp, #40
	mov	r2, #64
.LPC0_173:
	add	r0, pc, r0
	bl	readlink
	cmn	r0, #1
	ble	.LBB0_92
@ %bb.90:
	mov	r2, r0
	ldr	r0, .LCPI0_176
	ldr	r1, .LCPI0_177
	add	r3, sp, #40
.LPC0_176:
	add	r0, pc, r0
.LPC0_177:
	add	r1, pc, r1
	b	.LBB0_93
	.p2align	2
@ %bb.91:
.LCPI0_206:
	.long	.L__const.main.name-(.LPC0_0+8)
	.p2align	2
.LBB0_92:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	ldr	r0, .LCPI0_174
	ldr	r1, .LCPI0_175
	mvn	r2, #0
.LPC0_174:
	add	r0, pc, r0
.LPC0_175:
	add	r1, pc, r1
.LBB0_93:
	bl	printf
	ldr	r0, .LCPI0_178
.LPC0_178:
	add	r0, pc, r0
	bl	kind
	mov	r0, #1024
	mvn	r2, #99
	str	r0, [sp]
	mvn	r0, #99
	ldr	r1, .LCPI0_179
	ldr	r3, .LCPI0_180
.LPC0_179:
	add	r1, pc, r1
.LPC0_180:
	add	r3, pc, r3
	bl	linkat
	ldr	r4, .LCPI0_181
	mov	r2, r0
	cmn	r0, #1
.LPC0_181:
	add	r4, pc, r4
	mov	r3, r4
	bgt	.LBB0_95
@ %bb.94:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_95:
	ldr	r0, .LCPI0_182
	ldr	r1, .LCPI0_183
.LPC0_182:
	add	r0, pc, r0
.LPC0_183:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_184
.LPC0_184:
	add	r0, pc, r0
	bl	kind
	ldr	r0, .LCPI0_185
.LPC0_185:
	add	r0, pc, r0
	bl	chdir
	mov	r2, r0
	cmn	r0, #1
	bgt	.LBB0_97
@ %bb.96:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r4, r0
	mvn	r2, #0
.LBB0_97:
	ldr	r0, .LCPI0_186
	mov	r3, r4
	ldr	r1, .LCPI0_187
.LPC0_186:
	add	r0, pc, r0
.LPC0_187:
	add	r1, pc, r1
	bl	printf
	ldr	r5, .LCPI0_188
.LPC0_188:
	add	r5, pc, r5
	mov	r0, r5
	bl	where
	mov	r0, r5
	bl	opendir
	ldr	r3, .LCPI0_189
	add	r1, sp, #8
	mov	r4, r0
	mov	r0, r5
	mov	r2, #0
	mov	r7, #0
.LPC0_189:
	ldr	r3, [pc, r3]
	bl	scandir64
	cmp	r0, #1
	blt	.LBB0_100
@ %bb.98:
	ldr	r6, .LCPI0_190
	mov	r5, r0
.LPC0_190:
	add	r6, pc, r6
.LBB0_99:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #8]
	ldr	r0, [r0, r7, lsl #2]
	add	r1, r0, #19
	ldrb	r2, [r0, #18]
	mov	r0, r6
	bl	printf
	add	r7, r7, #1
	cmp	r5, r7
	bne	.LBB0_99
.LBB0_100:
	mov	r0, r4
	bl	dirfd
	ldr	r1, .LCPI0_191
	add	r2, sp, #12
	mov	r3, #3
.LPC0_191:
	add	r1, pc, r1
	bl	readlinkat
	ldr	r5, .LCPI0_192
	mov	r2, r0
	cmn	r0, #1
.LPC0_192:
	add	r5, pc, r5
	mov	r3, r5
	bgt	.LBB0_102
@ %bb.101:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mvn	r2, #0
.LBB0_102:
	ldr	r0, .LCPI0_193
	ldr	r1, .LCPI0_194
.LPC0_193:
	add	r0, pc, r0
.LPC0_194:
	add	r1, pc, r1
	bl	printf
	mov	r0, r4
	bl	dirfd
	mov	r1, r0
	ldr	r0, .LCPI0_195
	ldr	r2, .LCPI0_196
.LPC0_195:
	add	r0, pc, r0
.LPC0_196:
	add	r2, pc, r2
	bl	symlinkat
	mov	r2, r0
	cmn	r0, #1
	bgt	.LBB0_104
@ %bb.103:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r5, r0
	mvn	r2, #0
.LBB0_104:
	ldr	r0, .LCPI0_197
	mov	r3, r5
	ldr	r1, .LCPI0_198
.LPC0_197:
	add	r0, pc, r0
.LPC0_198:
	add	r1, pc, r1
	bl	printf
	ldr	r0, .LCPI0_199
	add	r1, sp, #40
	mov	r2, #64
.LPC0_199:
	add	r0, pc, r0
	bl	readlink
	cmn	r0, #1
	ble	.LBB0_109
@ %bb.105:
	mov	r2, r0
	ldr	r0, .LCPI0_202
	ldr	r1, .LCPI0_203
	add	r3, sp, #40
.LPC0_202:
	add	r0, pc, r0
.LPC0_203:
	add	r1, pc, r1
	b	.LBB0_110
	.p2align	2
@ %bb.106:
.LCPI0_207:
	.long	base-(.LPC0_1+8)
	.p2align	2
@ %bb.107:
.LCPI0_208:
	.long	.L.str-(.LPC0_2+8)
	.p2align	2
@ %bb.108:
.LCPI0_209:
	.long	.L.str.77-(.LPC0_3+8)
	.p2align	2
.LBB0_109:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	ldr	r0, .LCPI0_200
	ldr	r1, .LCPI0_201
	mvn	r2, #0
.LPC0_200:
	add	r0, pc, r0
.LPC0_201:
	add	r1, pc, r1
.LBB0_110:
	bl	printf
	mov	r0, r4
	bl	closedir
	ldr	r7, .LCPI0_204
	mov	r6, #0
	ldr	r4, .LCPI0_205
.LPC0_204:
	add	r7, pc, r7
.LPC0_205:
	add	r4, pc, r4
	b	.LBB0_117
	.p2align	2
@ %bb.111:
.LCPI0_210:
	.long	.L.str.1-(.LPC0_6+8)
	.p2align	2
@ %bb.112:
.LCPI0_211:
	.long	.L.str.78-(.LPC0_4+8)
	.p2align	2
@ %bb.113:
.LCPI0_212:
	.long	.L.str-(.LPC0_5+8)
	.p2align	2
@ %bb.114:
.LCPI0_213:
	.long	.L.str-(.LPC0_7+8)
	.p2align	2
@ %bb.115:
.LCPI0_214:
	.long	.L.str.3-(.LPC0_8+8)
	.p2align	2
.LBB0_116:                              @   in Loop: Header=BB0_117 Depth=1
	sub	r6, r6, #1
	cmn	r6, #12
	beq	.LBB0_120
.LBB0_117:                              @ =>This Inner Loop Header: Depth=1
	ldr	r5, [r7, -r6, lsl #2]
	mov	r0, r5
	bl	remove
	cmn	r0, #1
	bgt	.LBB0_116
@ %bb.118:                              @   in Loop: Header=BB0_117 Depth=1
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	mov	r0, r4
	mov	r1, r5
	mvn	r2, #0
	bl	printf
	b	.LBB0_116
	.p2align	2
@ %bb.119:
.LCPI0_215:
	.long	.L.str.19-(.LPC0_9+8)
	.p2align	2
.LBB0_120:
	add	r0, sp, #16
	bl	rmdir
	lsr	r4, r0, #31
.LBB0_121:
	mov	r0, r4
	add	sp, sp, #104
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.122:
.LCPI0_10:
	.long	.L.str.78-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.2-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.3-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.78-(.LPC0_14+8)
.LCPI0_15:
	.long	.L.str.4-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str.3-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.77-(.LPC0_18+8)
.LCPI0_19:
	.long	.L.str.78-(.LPC0_19+8)
.LCPI0_20:
	.long	.L.str.3-(.LPC0_20+8)
.LCPI0_21:
	.long	.L.str.5-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str-(.LPC0_22+8)
.LCPI0_23:
	.long	.L.str.19-(.LPC0_23+8)
.LCPI0_24:
	.long	.L.str.78-(.LPC0_24+8)
.LCPI0_25:
	.long	.L.str.6-(.LPC0_25+8)
.LCPI0_26:
	.long	.L.str.3-(.LPC0_26+8)
.LCPI0_27:
	.long	.L.str-(.LPC0_27+8)
.LCPI0_28:
	.long	.L.str.8-(.LPC0_28+8)
.LCPI0_29:
	.long	.L.str.78-(.LPC0_29+8)
.LCPI0_30:
	.long	.L.str.7-(.LPC0_30+8)
.LCPI0_31:
	.long	.L.str.9-(.LPC0_31+8)
.LCPI0_32:
	.long	.L.str.11-(.LPC0_32+8)
.LCPI0_33:
	.long	.L.str.78-(.LPC0_33+8)
.LCPI0_34:
	.long	.L.str.10-(.LPC0_34+8)
.LCPI0_35:
	.long	.L.str.3-(.LPC0_35+8)
.LCPI0_36:
	.long	.L.str.13-(.LPC0_36+8)
.LCPI0_37:
	.long	.L.str.78-(.LPC0_37+8)
.LCPI0_38:
	.long	.L.str.12-(.LPC0_38+8)
.LCPI0_39:
	.long	.L.str.3-(.LPC0_39+8)
.LCPI0_40:
	.long	.L.str.13-(.LPC0_40+8)
.LCPI0_41:
	.long	.L.str.78-(.LPC0_41+8)
.LCPI0_42:
	.long	.L.str.14-(.LPC0_42+8)
.LCPI0_43:
	.long	.L.str.3-(.LPC0_43+8)
.LCPI0_44:
	.long	.L.str.16-(.LPC0_44+8)
.LCPI0_45:
	.long	.L.str.78-(.LPC0_45+8)
.LCPI0_46:
	.long	.L.str.15-(.LPC0_46+8)
.LCPI0_47:
	.long	.L.str.3-(.LPC0_47+8)
.LCPI0_48:
	.long	.L.str.16-(.LPC0_48+8)
.LCPI0_49:
	.long	.L.str.78-(.LPC0_49+8)
.LCPI0_50:
	.long	.L.str.17-(.LPC0_50+8)
.LCPI0_51:
	.long	.L.str.20-(.LPC0_51+8)
.LCPI0_52:
	.long	.L.str.78-(.LPC0_52+8)
.LCPI0_53:
	.long	.L.str.18-(.LPC0_53+8)
.LCPI0_54:
	.long	.L.str.9-(.LPC0_54+8)
.LCPI0_55:
	.long	.L.str.22-(.LPC0_55+8)
.LCPI0_56:
	.long	.L.str.78-(.LPC0_56+8)
.LCPI0_57:
	.long	.L.str.21-(.LPC0_57+8)
.LCPI0_58:
	.long	.L.str.24-(.LPC0_58+8)
.LCPI0_59:
	.long	.L.str.25-(.LPC0_59+8)
.LCPI0_60:
	.long	.L.str.78-(.LPC0_60+8)
.LCPI0_61:
	.long	.L.str.23-(.LPC0_61+8)
.LCPI0_62:
	.long	.L.str.27-(.LPC0_62+8)
.LCPI0_63:
	.long	.L.str.78-(.LPC0_63+8)
.LCPI0_64:
	.long	.L.str.26-(.LPC0_64+8)
.LCPI0_65:
	.long	.L.str.29-(.LPC0_65+8)
.LCPI0_66:
	.long	.L.str.30-(.LPC0_66+8)
.LCPI0_67:
	.long	.L.str.78-(.LPC0_67+8)
.LCPI0_68:
	.long	.L.str.28-(.LPC0_68+8)
.LCPI0_69:
	.long	.L.str.16-(.LPC0_69+8)
.LCPI0_70:
	.long	.L.str.22-(.LPC0_70+8)
.LCPI0_71:
	.long	.L.str.31-(.LPC0_71+8)
.LCPI0_72:
	.long	.L.str.25-(.LPC0_72+8)
.LCPI0_73:
	.long	.L.str.27-(.LPC0_73+8)
.LCPI0_74:
	.long	.L.str.30-(.LPC0_74+8)
.LCPI0_75:
	.long	.L.str.32-(.LPC0_75+8)
.LCPI0_76:
	.long	.L.str.33-(.LPC0_76+8)
.LCPI0_77:
	.long	.L.str.78-(.LPC0_77+8)
.LCPI0_78:
	.long	.L.str.16-(.LPC0_78+8)
.LCPI0_79:
	.long	.L.str.84-(.LPC0_79+8)
.LCPI0_80:
	.long	.L.str.16-(.LPC0_80+8)
.LCPI0_81:
	.long	.L.str.22-(.LPC0_81+8)
.LCPI0_82:
	.long	.L.str.78-(.LPC0_82+8)
.LCPI0_83:
	.long	.L.str.22-(.LPC0_83+8)
.LCPI0_84:
	.long	.L.str.84-(.LPC0_84+8)
.LCPI0_85:
	.long	.L.str.22-(.LPC0_85+8)
.LCPI0_86:
	.long	.L.str.25-(.LPC0_86+8)
.LCPI0_87:
	.long	.L.str.78-(.LPC0_87+8)
.LCPI0_88:
	.long	.L.str.25-(.LPC0_88+8)
.LCPI0_89:
	.long	.L.str.84-(.LPC0_89+8)
.LCPI0_90:
	.long	.L.str.25-(.LPC0_90+8)
.LCPI0_91:
	.long	.L.str.3-(.LPC0_91+8)
.LCPI0_92:
	.long	.L.str.78-(.LPC0_92+8)
.LCPI0_93:
	.long	.L.str.3-(.LPC0_93+8)
.LCPI0_94:
	.long	.L.str.84-(.LPC0_94+8)
.LCPI0_95:
	.long	.L.str.3-(.LPC0_95+8)
.LCPI0_96:
	.long	.L.str.31-(.LPC0_96+8)
.LCPI0_97:
	.long	.L.str.78-(.LPC0_97+8)
.LCPI0_98:
	.long	.L.str.31-(.LPC0_98+8)
.LCPI0_99:
	.long	.L.str.84-(.LPC0_99+8)
.LCPI0_100:
	.long	.L.str.31-(.LPC0_100+8)
.LCPI0_101:
	.long	.L.str.34-(.LPC0_101+8)
.LCPI0_102:
	.long	.L.str.78-(.LPC0_102+8)
.LCPI0_103:
	.long	.L.str.34-(.LPC0_103+8)
.LCPI0_104:
	.long	.L.str.84-(.LPC0_104+8)
.LCPI0_105:
	.long	.L.str.34-(.LPC0_105+8)
.LCPI0_106:
	.long	.L.str.25-(.LPC0_106+8)
.LCPI0_107:
	.long	.L.str.19-(.LPC0_107+8)
.LCPI0_108:
	.long	.L.str.78-(.LPC0_108+8)
.LCPI0_109:
	.long	.L.str.35-(.LPC0_109+8)
.LCPI0_110:
	.long	.L.str.25-(.LPC0_110+8)
.LCPI0_111:
	.long	.L.str.78-(.LPC0_111+8)
.LCPI0_112:
	.long	.L.str.36-(.LPC0_112+8)
.LCPI0_113:
	.long	.L.str.16-(.LPC0_113+8)
.LCPI0_114:
	.long	.L.str.33-(.LPC0_114+8)
.LCPI0_115:
	.long	.L.str.37-(.LPC0_115+8)
.LCPI0_116:
	.long	.L.str.27-(.LPC0_116+8)
.LCPI0_117:
	.long	.L.str.30-(.LPC0_117+8)
.LCPI0_118:
	.long	.L.str.38-(.LPC0_118+8)
.LCPI0_119:
	.long	.L.str.39-(.LPC0_119+8)
.LCPI0_120:
	.long	.L.str.40-(.LPC0_120+8)
.LCPI0_121:
	.long	.L.str.41-(.LPC0_121+8)
.LCPI0_122:
	.long	.L.str.19-(.LPC0_122+8)
.LCPI0_123:
	.long	.L.str.42-(.LPC0_123+8)
.LCPI0_124:
	.long	.L.str.43-(.LPC0_124+8)
.LCPI0_125:
	.long	.L.str.77-(.LPC0_125+8)
.LCPI0_126:
	.long	.L.str.78-(.LPC0_126+8)
.LCPI0_127:
	.long	.L.str.16-(.LPC0_127+8)
.LCPI0_128:
	.long	.L.str.44-(.LPC0_128+8)
.LCPI0_129:
	.long	.L.str.3-(.LPC0_129+8)
.LCPI0_130:
	.long	.L.str.30-(.LPC0_130+8)
.LCPI0_131:
	.long	.L.str.78-(.LPC0_131+8)
.LCPI0_132:
	.long	.L.str.45-(.LPC0_132+8)
.LCPI0_133:
	.long	.L.str.30-(.LPC0_133+8)
.LCPI0_134:
	.long	.L.str.77-(.LPC0_134+8)
.LCPI0_135:
	.long	.L.str.78-(.LPC0_135+8)
.LCPI0_136:
	.long	.L.str.30-(.LPC0_136+8)
.LCPI0_137:
	.long	.L.str.46-(.LPC0_137+8)
.LCPI0_138:
	.long	.L.str.29-(.LPC0_138+8)
.LCPI0_139:
	.long	.L.str.16-(.LPC0_139+8)
.LCPI0_140:
	.long	.L.str.19-(.LPC0_140+8)
.LCPI0_141:
	.long	.L.str.78-(.LPC0_141+8)
.LCPI0_142:
	.long	.L.str.47-(.LPC0_142+8)
.LCPI0_143:
	.long	.L.str.22-(.LPC0_143+8)
.LCPI0_144:
	.long	.L.str.78-(.LPC0_144+8)
.LCPI0_145:
	.long	.L.str.48-(.LPC0_145+8)
.LCPI0_146:
	.long	.L.str.22-(.LPC0_146+8)
.LCPI0_147:
	.long	.L.str.78-(.LPC0_147+8)
.LCPI0_148:
	.long	.L.str.49-(.LPC0_148+8)
.LCPI0_149:
	.long	.L.str.22-(.LPC0_149+8)
.LCPI0_150:
	.long	.L.str.78-(.LPC0_150+8)
.LCPI0_151:
	.long	.L.str.50-(.LPC0_151+8)
.LCPI0_152:
	.long	.L.str.31-(.LPC0_152+8)
.LCPI0_153:
	.long	.L.str.78-(.LPC0_153+8)
.LCPI0_154:
	.long	.L.str.51-(.LPC0_154+8)
.LCPI0_155:
	.long	.L.str.31-(.LPC0_155+8)
.LCPI0_156:
	.long	.L.str.78-(.LPC0_156+8)
.LCPI0_157:
	.long	.L.str.52-(.LPC0_157+8)
.LCPI0_158:
	.long	.L.str.16-(.LPC0_158+8)
.LCPI0_159:
	.long	.L.str.54-(.LPC0_159+8)
.LCPI0_160:
	.long	.L.str.78-(.LPC0_160+8)
.LCPI0_161:
	.long	.L.str.53-(.LPC0_161+8)
.LCPI0_162:
	.long	.L.str.55-(.LPC0_162+8)
.LCPI0_163:
	.long	.L.str.78-(.LPC0_163+8)
.LCPI0_164:
	.long	.L.str.55-(.LPC0_164+8)
.LCPI0_165:
	.long	.L.str.84-(.LPC0_165+8)
.LCPI0_166:
	.long	.L.str.55-(.LPC0_166+8)
.LCPI0_167:
	.long	.L.str.55-(.LPC0_167+8)
.LCPI0_168:
	.long	.L.str.22-(.LPC0_168+8)
.LCPI0_169:
	.long	.L.str.57-(.LPC0_169+8)
.LCPI0_170:
	.long	.L.str.19-(.LPC0_170+8)
.LCPI0_171:
	.long	.L.str.78-(.LPC0_171+8)
.LCPI0_172:
	.long	.L.str.56-(.LPC0_172+8)
.LCPI0_173:
	.long	.L.str.57-(.LPC0_173+8)
.LCPI0_174:
	.long	.L.str.78-(.LPC0_174+8)
.LCPI0_175:
	.long	.L.str.57-(.LPC0_175+8)
.LCPI0_176:
	.long	.L.str.84-(.LPC0_176+8)
.LCPI0_177:
	.long	.L.str.57-(.LPC0_177+8)
.LCPI0_178:
	.long	.L.str.57-(.LPC0_178+8)
.LCPI0_179:
	.long	.L.str.30-(.LPC0_179+8)
.LCPI0_180:
	.long	.L.str.59-(.LPC0_180+8)
.LCPI0_181:
	.long	.L.str.19-(.LPC0_181+8)
.LCPI0_182:
	.long	.L.str.78-(.LPC0_182+8)
.LCPI0_183:
	.long	.L.str.58-(.LPC0_183+8)
.LCPI0_184:
	.long	.L.str.59-(.LPC0_184+8)
.LCPI0_185:
	.long	.L.str.22-(.LPC0_185+8)
.LCPI0_186:
	.long	.L.str.78-(.LPC0_186+8)
.LCPI0_187:
	.long	.L.str.60-(.LPC0_187+8)
.LCPI0_188:
	.long	.L.str.61-(.LPC0_188+8)
.LCPI0_189:
.Ltmp0:
	.long	alphasort64(GOT_PREL)-((.LPC0_189+8)-.Ltmp0)
.LCPI0_190:
	.long	.L.str.62-(.LPC0_190+8)
.LCPI0_191:
	.long	.L.str.64-(.LPC0_191+8)
.LCPI0_192:
	.long	.L.str.19-(.LPC0_192+8)
.LCPI0_193:
	.long	.L.str.78-(.LPC0_193+8)
.LCPI0_194:
	.long	.L.str.63-(.LPC0_194+8)
.LCPI0_195:
	.long	.L.str.66-(.LPC0_195+8)
.LCPI0_196:
	.long	.L.str.67-(.LPC0_196+8)
.LCPI0_197:
	.long	.L.str.78-(.LPC0_197+8)
.LCPI0_198:
	.long	.L.str.65-(.LPC0_198+8)
.LCPI0_199:
	.long	.L.str.67-(.LPC0_199+8)
.LCPI0_200:
	.long	.L.str.78-(.LPC0_200+8)
.LCPI0_201:
	.long	.L.str.67-(.LPC0_201+8)
.LCPI0_202:
	.long	.L.str.84-(.LPC0_202+8)
.LCPI0_203:
	.long	.L.str.67-(.LPC0_203+8)
.LCPI0_204:
	.long	.L__const.main.made-(.LPC0_204+8)
.LCPI0_205:
	.long	.L.str.78-(.LPC0_205+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function kind
	.type	kind,%function
	.code	32                              @ @kind
kind:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#184
	sub	sp, sp, #184
	add	r1, sp, #96
	mov	r4, r0
	bl	stat
	add	r1, sp, #8
	mov	r5, r0
	mov	r0, r4
	bl	lstat
	cmn	r0, #1
	ble	.LBB1_3
@ %bb.1:
	ldr	r0, [sp, #24]
	ldr	r1, [sp, #52]
	and	r2, r0, #61440
	ldr	r3, [sp, #28]
	subs	r0, r2, #16384
	moveq	r1, r0
	moveq	r3, r0
	str	r1, [sp]
	mov	r1, r4
	ldr	r0, .LCPI1_0
.LPC1_0:
	add	r0, pc, r0
	bl	printf
	cmp	r5, #0
	beq	.LBB1_4
@ %bb.2:
	ldr	r0, .LCPI1_1
.LPC1_1:
	add	r0, pc, r0
	add	sp, sp, #184
	pop	{r4, r5, r11, lr}
	b	puts
.LBB1_3:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	ldr	r0, .LCPI1_2
	mov	r1, r4
	mvn	r2, #0
.LPC1_2:
	add	r0, pc, r0
	add	sp, sp, #184
	pop	{r4, r5, r11, lr}
	b	printf
.LBB1_4:
	ldr	r0, [sp, #20]
	ldr	r1, [sp, #108]
	ldr	r3, [sp, #112]
	sub	r0, r1, r0
	clz	r0, r0
	and	r1, r3, #61440
	lsr	r2, r0, #5
	ldr	r0, .LCPI1_3
.LPC1_3:
	add	r0, pc, r0
	add	sp, sp, #184
	pop	{r4, r5, r11, lr}
	b	printf
	.p2align	2
@ %bb.5:
.LCPI1_0:
	.long	.L.str.79-(.LPC1_0+8)
.LCPI1_1:
	.long	.Lstr-(.LPC1_1+8)
.LCPI1_2:
	.long	.L.str.78-(.LPC1_2+8)
.LCPI1_3:
	.long	.L.str.80-(.LPC1_3+8)
.Lfunc_end1:
	.size	kind, .Lfunc_end1-kind
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function get
	.type	get,%function
	.code	32                              @ @get
get:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#64
	sub	sp, sp, #64
	mov	r4, r0
	mov	r0, sp
	mov	r1, #0
	mov	r2, #64
	bl	memset
	ldr	r1, .LCPI2_0
	mov	r0, r4
.LPC2_0:
	add	r1, pc, r1
	bl	fopen
	cmp	r0, #0
	beq	.LBB2_2
@ %bb.1:
	mov	r5, r0
	mov	r6, sp
	mov	r0, r6
	mov	r1, #64
	mov	r2, r5
	bl	fgets
	mov	r0, r5
	bl	fclose
	ldr	r0, .LCPI2_1
	mov	r1, r4
	mov	r2, r6
.LPC2_1:
	add	r0, pc, r0
	bl	printf
	add	sp, sp, #64
	pop	{r4, r5, r6, pc}
.LBB2_2:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	ldr	r0, .LCPI2_2
	mov	r1, r4
	mvn	r2, #0
.LPC2_2:
	add	r0, pc, r0
	add	sp, sp, #64
	pop	{r4, r5, r6, lr}
	b	printf
	.p2align	2
@ %bb.3:
.LCPI2_0:
	.long	.L.str.82-(.LPC2_0+8)
.LCPI2_1:
	.long	.L.str.83-(.LPC2_1+8)
.LCPI2_2:
	.long	.L.str.78-(.LPC2_2+8)
.Lfunc_end2:
	.size	get, .Lfunc_end2-get
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function where
	.type	where,%function
	.code	32                              @ @where
where:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	mov	r1, #0
	mov	r4, r0
	bl	realpath
	cmp	r0, #0
	beq	.LBB3_2
@ %bb.1:
	ldr	r6, .LCPI3_1
	mov	r5, r0
.LPC3_1:
	add	r6, pc, r6
	mov	r0, r6
	bl	strlen
	mov	r7, r0
	mov	r0, r5
	mov	r1, r6
	mov	r2, r7
	bl	strncmp
	cmp	r0, #0
	ldr	r0, .LCPI3_2
	mov	r2, r5
	mov	r1, r4
	addeq	r2, r2, r7
.LPC3_2:
	add	r0, pc, r0
	bl	printf
	mov	r0, r5
	pop	{r4, r5, r6, r7, r11, lr}
	b	free
.LBB3_2:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r3, r0
	ldr	r0, .LCPI3_0
	mov	r1, r4
	mvn	r2, #0
.LPC3_0:
	add	r0, pc, r0
	pop	{r4, r5, r6, r7, r11, lr}
	b	printf
	.p2align	2
@ %bb.3:
.LCPI3_0:
	.long	.L.str.78-(.LPC3_0+8)
.LCPI3_1:
	.long	base-(.LPC3_1+8)
.LCPI3_2:
	.long	.L.str.85-(.LPC3_2+8)
.Lfunc_end3:
	.size	where, .Lfunc_end3-where
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L__const.main.name,%object     @ @__const.main.name
	.section	.rodata.str1.8,"aMS",%progbits,1
	.p2align	3, 0x0
.L__const.main.name:
	.asciz	"/tmp/linksXXXXXX"
	.size	.L__const.main.name, 17

	.type	base,%object                    @ @base
	.local	base
	.comm	base,4096,1
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"one"
	.size	.L.str, 4

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"first"
	.size	.L.str.1, 6

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"link"
	.size	.L.str.2, 5

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"two"
	.size	.L.str.3, 4

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"link again"
	.size	.L.str.4, 11

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"second"
	.size	.L.str.5, 7

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"unlink"
	.size	.L.str.6, 7

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"link gone"
	.size	.L.str.7, 10

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"three"
	.size	.L.str.8, 6

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"dir"
	.size	.L.str.9, 4

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"link a folder"
	.size	.L.str.10, 14

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"other"
	.size	.L.str.11, 6

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"link into"
	.size	.L.str.12, 10

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"dir/inner"
	.size	.L.str.13, 10

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"rename onto itself"
	.size	.L.str.14, 19

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"symlink"
	.size	.L.str.15, 8

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"soft"
	.size	.L.str.16, 5

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"symlink again"
	.size	.L.str.17, 14

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"symlink nothing"
	.size	.L.str.18, 16

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.zero	1
	.size	.L.str.19, 1

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"empty"
	.size	.L.str.20, 6

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"symlink folder"
	.size	.L.str.21, 15

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"way"
	.size	.L.str.22, 4

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"symlink up"
	.size	.L.str.23, 11

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"../way/./inner"
	.size	.L.str.24, 15

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"dir/up"
	.size	.L.str.25, 7

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"symlink round"
	.size	.L.str.26, 14

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"round"
	.size	.L.str.27, 6

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"symlink nowhere"
	.size	.L.str.28, 16

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"made"
	.size	.L.str.29, 5

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"nowhere"
	.size	.L.str.30, 8

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"way/"
	.size	.L.str.31, 5

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"way/inner"
	.size	.L.str.32, 10

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"way/up"
	.size	.L.str.33, 7

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"none"
	.size	.L.str.34, 5

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"readlink short"
	.size	.L.str.35, 15

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"readlink none"
	.size	.L.str.36, 14

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"way/../soft"
	.size	.L.str.37, 12

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"two/"
	.size	.L.str.38, 5

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	"two/."
	.size	.L.str.39, 6

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"/"
	.size	.L.str.40, 2

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"//tmp/../"
	.size	.L.str.41, 10

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"way//"
	.size	.L.str.42, 6

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"none/.."
	.size	.L.str.43, 8

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"third"
	.size	.L.str.44, 6

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"exclusive"
	.size	.L.str.45, 10

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	"through"
	.size	.L.str.46, 8

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	"open link itself"
	.size	.L.str.47, 17

	.type	.L.str.48,%object               @ @.str.48
.L.str.48:
	.asciz	"open link as folder"
	.size	.L.str.48, 20

	.type	.L.str.49,%object               @ @.str.49
.L.str.49:
	.asciz	"mkdir on a link"
	.size	.L.str.49, 16

	.type	.L.str.50,%object               @ @.str.50
.L.str.50:
	.asciz	"rmdir a link"
	.size	.L.str.50, 13

	.type	.L.str.51,%object               @ @.str.51
.L.str.51:
	.asciz	"rmdir through"
	.size	.L.str.51, 14

	.type	.L.str.52,%object               @ @.str.52
.L.str.52:
	.asciz	"unlink through"
	.size	.L.str.52, 15

	.type	.L.str.53,%object               @ @.str.53
.L.str.53:
	.asciz	"rename a link"
	.size	.L.str.53, 14

	.type	.L.str.54,%object               @ @.str.54
.L.str.54:
	.asciz	"way/moved"
	.size	.L.str.54, 10

	.type	.L.str.55,%object               @ @.str.55
.L.str.55:
	.asciz	"dir/moved"
	.size	.L.str.55, 10

	.type	.L.str.56,%object               @ @.str.56
.L.str.56:
	.asciz	"hard link to a link"
	.size	.L.str.56, 20

	.type	.L.str.57,%object               @ @.str.57
.L.str.57:
	.asciz	"copy"
	.size	.L.str.57, 5

	.type	.L.str.58,%object               @ @.str.58
.L.str.58:
	.asciz	"hard link through"
	.size	.L.str.58, 18

	.type	.L.str.59,%object               @ @.str.59
.L.str.59:
	.asciz	"real"
	.size	.L.str.59, 5

	.type	.L.str.60,%object               @ @.str.60
.L.str.60:
	.asciz	"chdir"
	.size	.L.str.60, 6

	.type	.L.str.61,%object               @ @.str.61
.L.str.61:
	.asciz	"."
	.size	.L.str.61, 2

	.type	.L.str.62,%object               @ @.str.62
.L.str.62:
	.asciz	"%s %d\n"
	.size	.L.str.62, 7

	.type	.L.str.63,%object               @ @.str.63
.L.str.63:
	.asciz	"readlinkat"
	.size	.L.str.63, 11

	.type	.L.str.64,%object               @ @.str.64
.L.str.64:
	.asciz	"moved"
	.size	.L.str.64, 6

	.type	.L.str.65,%object               @ @.str.65
.L.str.65:
	.asciz	"symlinkat"
	.size	.L.str.65, 10

	.type	.L.str.66,%object               @ @.str.66
.L.str.66:
	.asciz	"up"
	.size	.L.str.66, 3

	.type	.L.str.67,%object               @ @.str.67
.L.str.67:
	.asciz	"more"
	.size	.L.str.67, 5

	.type	.L.str.68,%object               @ @.str.68
.L.str.68:
	.asciz	"inner"
	.size	.L.str.68, 6

	.type	.L.str.69,%object               @ @.str.69
.L.str.69:
	.asciz	"../way"
	.size	.L.str.69, 7

	.type	.L.str.70,%object               @ @.str.70
.L.str.70:
	.asciz	"../copy"
	.size	.L.str.70, 8

	.type	.L.str.71,%object               @ @.str.71
.L.str.71:
	.asciz	"../nowhere"
	.size	.L.str.71, 11

	.type	.L.str.72,%object               @ @.str.72
.L.str.72:
	.asciz	"../made"
	.size	.L.str.72, 8

	.type	.L.str.73,%object               @ @.str.73
.L.str.73:
	.asciz	"../real"
	.size	.L.str.73, 8

	.type	.L.str.74,%object               @ @.str.74
.L.str.74:
	.asciz	"../round"
	.size	.L.str.74, 9

	.type	.L.str.75,%object               @ @.str.75
.L.str.75:
	.asciz	"../two"
	.size	.L.str.75, 7

	.type	.L.str.76,%object               @ @.str.76
.L.str.76:
	.asciz	"../dir"
	.size	.L.str.76, 7

	.type	.L__const.main.made,%object     @ @__const.main.made
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
.L__const.main.made:
	.long	.L.str.67
	.long	.L.str.64
	.long	.L.str.66
	.long	.L.str.68
	.long	.L.str.69
	.long	.L.str.70
	.long	.L.str.71
	.long	.L.str.72
	.long	.L.str.73
	.long	.L.str.74
	.long	.L.str.75
	.long	.L.str.76
	.size	.L__const.main.made, 48

	.type	.L.str.77,%object               @ @.str.77
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.77:
	.asciz	"w"
	.size	.L.str.77, 2

	.type	.L.str.78,%object               @ @.str.78
.L.str.78:
	.asciz	"%s: %ld %s\n"
	.size	.L.str.78, 12

	.type	.L.str.79,%object               @ @.str.79
.L.str.79:
	.asciz	"%s: %o, links %d, size %d"
	.size	.L.str.79, 26

	.type	.L.str.80,%object               @ @.str.80
.L.str.80:
	.asciz	", leads to %o, same %d\n"
	.size	.L.str.80, 24

	.type	.L.str.82,%object               @ @.str.82
.L.str.82:
	.asciz	"r"
	.size	.L.str.82, 2

	.type	.L.str.83,%object               @ @.str.83
.L.str.83:
	.asciz	"%s holds \"%s\"\n"
	.size	.L.str.83, 15

	.type	.L.str.84,%object               @ @.str.84
.L.str.84:
	.asciz	"%s -> %.*s\n"
	.size	.L.str.84, 12

	.type	.L.str.85,%object               @ @.str.85
.L.str.85:
	.asciz	"%s is %s\n"
	.size	.L.str.85, 10

	.type	.Lstr,%object                   @ @str
.Lstr:
	.asciz	", leads nowhere"
	.size	.Lstr, 16

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym alphasort64
	.addrsig_sym base
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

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
	.file	"patterns.cpp"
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
	bne	.LBB0_5
@ %bb.1:
	cmp	r6, #0
	beq	.LBB0_3
.LBB0_2:
	mov	r0, r6
	bl	_ZdlPv
.LBB0_3:
	mov	r0, r4
	pop	{r4, r6, r7, pc}
.LBB0_4:                                @   in Loop: Header=BB0_5 Depth=1
	add	r6, r6, #16
	cmp	r6, r7
	beq	.LBB0_7
.LBB0_5:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r6], #8
	cmp	r0, r6
	beq	.LBB0_4
@ %bb.6:                                @   in Loop: Header=BB0_5 Depth=1
	bl	_ZdlPv
	b	.LBB0_4
.LBB0_7:
	ldr	r6, [r4]
	cmp	r6, #0
	bne	.LBB0_2
	b	.LBB0_3
.Lfunc_end0:
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev, .Lfunc_end0-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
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
	.pad	#92
	sub	sp, sp, #92
	ldr	r0, .LCPI1_0
	mov	r1, #0
	mov	r2, #2
	mov	r3, #0
	mov	r9, #2
.LPC1_0:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	setvbuf
	ldr	r0, .LCPI1_1
	add	r11, sp, #40
.LPC1_1:
	add	r0, pc, r0
	mov	r1, r11
	ldm	r0!, {r2, r3, r4, r5, r6, r7}
	stm	r1!, {r2, r3, r4, r5, r6, r7}
	ldrb	r0, [r0]
	strb	r0, [r1]
	mov	r0, r11
	bl	mkdtemp
	mov	r0, r11
	bl	chdir
	ldr	r5, .LCPI1_2
	mov	r0, r11
.LPC1_2:
	add	r5, pc, r5
	ldr	r6, [r5, #4]
	bl	strlen
	str	r0, [sp]
	mov	r0, r5
	mov	r1, #0
	mov	r2, r6
	mov	r3, r11
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
	ldr	r5, .LCPI1_3
	movw	r1, #493
.LPC1_3:
	add	r5, pc, r5
	mov	r0, r5
	bl	mkdir
	ldr	r0, .LCPI1_4
	movw	r1, #493
.LPC1_4:
	add	r0, pc, r0
	bl	mkdir
	ldr	r8, .LCPI1_5
	movw	r1, #493
.LPC1_5:
	add	r8, pc, r8
	mov	r0, r8
	bl	mkdir
	ldr	r0, .LCPI1_6
	movw	r1, #493
.LPC1_6:
	add	r0, pc, r0
	bl	mkdir
	ldr	r0, .LCPI1_7
	movw	r1, #493
.LPC1_7:
	add	r0, pc, r0
	bl	mkdir
	ldr	r0, .LCPI1_8
	mov	r1, #65
	mov	r2, #420
.LPC1_8:
	add	r0, pc, r0
	bl	open
	bl	close
	ldr	r0, .LCPI1_9
	mov	r1, #65
	mov	r2, #420
.LPC1_9:
	add	r0, pc, r0
	bl	open
	bl	close
	ldr	r0, .LCPI1_10
	mov	r1, #65
	mov	r2, #420
.LPC1_10:
	add	r0, pc, r0
	bl	open
	bl	close
	ldr	r0, .LCPI1_11
	mov	r1, #65
	mov	r2, #420
.LPC1_11:
	add	r0, pc, r0
	bl	open
	bl	close
	ldr	r0, .LCPI1_12
	mov	r1, #65
	mov	r2, #420
.LPC1_12:
	add	r0, pc, r0
	bl	open
	bl	close
	ldr	r0, .LCPI1_13
	mov	r1, #65
	mov	r2, #420
.LPC1_13:
	add	r0, pc, r0
	bl	open
	bl	close
	ldr	r6, .LCPI1_14
	mov	r1, #65
	mov	r2, #420
.LPC1_14:
	add	r6, pc, r6
	mov	r0, r6
	bl	open
	bl	close
	ldr	r0, .LCPI1_15
	mov	r1, #65
	mov	r2, #420
.LPC1_15:
	add	r0, pc, r0
	bl	open
	bl	close
	ldr	r0, .LCPI1_16
	mov	r1, #65
	mov	r2, #420
.LPC1_16:
	add	r0, pc, r0
	bl	open
	bl	close
	ldr	r0, .LCPI1_17
	mov	r1, #65
	mov	r2, #420
.LPC1_17:
	add	r0, pc, r0
	bl	open
	bl	close
	ldr	r10, .LCPI1_18
	mov	r0, r5
.LPC1_18:
	add	r10, pc, r10
	mov	r1, r10
	bl	symlink
	ldr	r0, .LCPI1_19
	ldr	r7, .LCPI1_20
.LPC1_19:
	add	r0, pc, r0
.LPC1_20:
	add	r7, pc, r7
	mov	r1, r7
	bl	symlink
	ldr	r1, .LCPI1_21
	mov	r0, r6
.LPC1_21:
	add	r1, pc, r1
	bl	fopen
	mov	r6, r0
	ldr	r0, .LCPI1_22
	mov	r1, #10
	mov	r2, #1
.LPC1_22:
	add	r0, pc, r0
	mov	r3, r6
	bl	fwrite
	mov	r0, r6
	bl	fclose
	ldr	r6, .LCPI1_23
	mov	r1, #0
.LPC1_23:
	add	r6, pc, r6
	mov	r0, r6
	bl	_ZL5globsPKci
	mov	r0, r6
	mov	r1, #2
	bl	_ZL5globsPKci
	ldr	r0, .LCPI1_24
	mov	r1, #0
.LPC1_24:
	add	r0, pc, r0
	bl	_ZL5globsPKci
	ldr	r0, .LCPI1_25
	mov	r1, #0
.LPC1_25:
	add	r0, pc, r0
	bl	_ZL5globsPKci
	ldr	r0, .LCPI1_26
	mov	r1, #0
.LPC1_26:
	add	r0, pc, r0
	bl	_ZL5globsPKci
	ldr	r0, .LCPI1_27
	mov	r1, #0
.LPC1_27:
	add	r0, pc, r0
	bl	_ZL5globsPKci
	ldr	r0, .LCPI1_28
	mov	r1, #1024
.LPC1_28:
	add	r0, pc, r0
	bl	_ZL5globsPKci
	ldr	r0, .LCPI1_29
	mov	r1, #1024
.LPC1_29:
	add	r0, pc, r0
	bl	_ZL5globsPKci
	ldr	r6, .LCPI1_30
	mov	r1, #0
.LPC1_30:
	add	r6, pc, r6
	mov	r0, r6
	bl	_ZL5globsPKci
	mov	r0, r6
	mov	r1, #16
	bl	_ZL5globsPKci
	ldr	r0, .LCPI1_31
	mov	r1, #2048
.LPC1_31:
	add	r0, pc, r0
	bl	_ZL5globsPKci
	ldr	r0, .LCPI1_32
	mov	r1, #0
.LPC1_32:
	add	r0, pc, r0
	bl	_ZL5globsPKci
	ldr	r0, .LCPI1_33
	mov	r1, #0
.LPC1_33:
	add	r0, pc, r0
	bl	_ZL5globsPKci
	ldr	r0, .LCPI1_34
	mov	r2, #1
	ldr	r1, .LCPI1_35
.LPC1_34:
	add	r0, pc, r0
.LPC1_35:
	add	r1, pc, r1
	bl	setenv
	ldr	r0, .LCPI1_36
	movw	r1, #4112
.LPC1_36:
	add	r0, pc, r0
	bl	_ZL5globsPKci
	str	r9, [sp, #12]
	add	r6, sp, #4
	ldr	r0, .LCPI1_37
	mov	r1, #8
	mov	r2, #0
	mov	r3, r6
.LPC1_37:
	add	r0, pc, r0
	bl	glob
	ldr	r0, .LCPI1_38
	mov	r1, #40
	mov	r2, #0
	mov	r3, r6
.LPC1_38:
	add	r0, pc, r0
	bl	glob
	ldr	r0, [sp, #8]
	ldr	r1, [sp, #4]
	ldr	r2, [r0]
	ldr	r3, [r0, #8]
	ldr	r0, [r0, #16]
	str	r0, [sp]
	clz	r0, r2
	lsr	r2, r0, #5
	ldr	r0, .LCPI1_39
.LPC1_39:
	add	r0, pc, r0
	bl	printf
	mov	r0, r6
	bl	globfree
	ldr	r0, .LCPI1_40
	mov	r2, #1
	ldr	r1, .LCPI1_41
.LPC1_40:
	add	r0, pc, r0
.LPC1_41:
	add	r1, pc, r1
	bl	setenv
	ldr	r0, .LCPI1_42
.LPC1_42:
	add	r0, pc, r0
	bl	unsetenv
	ldr	r0, .LCPI1_43
	mov	r1, #0
.LPC1_43:
	add	r0, pc, r0
	bl	_ZL5wordsPKci
	ldr	r0, .LCPI1_44
	mov	r1, #0
.LPC1_44:
	add	r0, pc, r0
	bl	_ZL5wordsPKci
	ldr	r0, .LCPI1_45
	mov	r1, #0
.LPC1_45:
	add	r0, pc, r0
	bl	_ZL5wordsPKci
	ldr	r0, .LCPI1_46
	mov	r1, #0
.LPC1_46:
	add	r0, pc, r0
	bl	_ZL5wordsPKci
	ldr	r0, .LCPI1_47
	mov	r1, #4
.LPC1_47:
	add	r0, pc, r0
	bl	_ZL5wordsPKci
	ldr	r0, .LCPI1_48
	mov	r1, #32
.LPC1_48:
	add	r0, pc, r0
	bl	_ZL5wordsPKci
	ldr	r0, .LCPI1_49
	mov	r1, #0
.LPC1_49:
	add	r0, pc, r0
	bl	_ZL5wordsPKci
	ldr	r0, .LCPI1_50
	mov	r1, #0
.LPC1_50:
	add	r0, pc, r0
	bl	_ZL5wordsPKci
	ldr	r9, .LCPI1_51
	mov	r1, #0
.LPC1_51:
	add	r9, pc, r9
	mov	r0, r9
	bl	_ZL5wordsPKci
	ldr	r0, .LCPI1_52
	ldr	r1, .LCPI1_53
.LPC1_52:
	add	r0, pc, r0
.LPC1_53:
	add	r1, pc, r1
	bl	symlink
	ldr	r6, .LCPI1_54
	mov	r0, r5
	mov	r2, #8
	mov	r3, #1
.LPC1_54:
	add	r6, pc, r6
	mov	r1, r6
	bl	nftw
	mov	r1, r0
	ldr	r0, .LCPI1_55
.LPC1_55:
	add	r0, pc, r0
	bl	_ZL4showPKci
	ldr	r0, .LCPI1_56
	mov	r1, r6
	mov	r2, #8
	mov	r3, #13
.LPC1_56:
	add	r0, pc, r0
	bl	nftw
	mov	r1, r0
	ldr	r0, .LCPI1_57
.LPC1_57:
	add	r0, pc, r0
	bl	_ZL4showPKci
	mov	r0, r5
	mov	r1, r6
	mov	r2, #8
	mov	r3, #5
	bl	nftw
	mov	r1, r0
	ldr	r0, .LCPI1_58
.LPC1_58:
	add	r0, pc, r0
	bl	_ZL4showPKci
	mov	r0, r7
	mov	r1, r6
	mov	r2, #8
	mov	r3, #0
	bl	nftw
	mov	r1, r0
	ldr	r0, .LCPI1_59
.LPC1_59:
	add	r0, pc, r0
	bl	_ZL4showPKci
	ldr	r1, .LCPI1_60
	mov	r0, r5
	mov	r2, #8
	mov	r3, #17
.LPC1_60:
	add	r1, pc, r1
	bl	nftw
	mov	r1, r0
	ldr	r0, .LCPI1_61
.LPC1_61:
	add	r0, pc, r0
	bl	_ZL4showPKci
	ldr	r6, .LCPI1_62
	mov	r0, r8
	mov	r2, #8
.LPC1_62:
	add	r6, pc, r6
	mov	r1, r6
	bl	ftw
	mov	r1, r0
	ldr	r0, .LCPI1_63
.LPC1_63:
	add	r0, pc, r0
	bl	_ZL4showPKci
	mov	r0, r10
	mov	r1, r6
	mov	r2, #8
	bl	ftw
	mov	r1, r0
	ldr	r0, .LCPI1_64
.LPC1_64:
	add	r0, pc, r0
	bl	_ZL4showPKci
	ldr	r6, .LCPI1_65
	mov	r0, r5
	mov	r2, #8
.LPC1_65:
	add	r6, pc, r6
	mov	r1, r6
	bl	ftw
	mov	r1, r0
	ldr	r0, .LCPI1_66
.LPC1_66:
	add	r0, pc, r0
	bl	_ZL4showPKci
	ldr	r8, .LCPI1_67
	mov	r1, r6
	mov	r2, #8
.LPC1_67:
	add	r8, pc, r8
	mov	r0, r8
	bl	ftw
	mov	r1, r0
	ldr	r0, .LCPI1_68
.LPC1_68:
	add	r0, pc, r0
	bl	_ZL4showPKci
	ldr	r0, .LCPI1_69
.LPC1_69:
	add	r0, pc, r0
	bl	chdir
	ldr	r1, .LCPI1_70
	mov	r0, r11
	mov	r2, #8
	mov	r3, #9
.LPC1_70:
	add	r1, pc, r1
	bl	nftw
	mov	r1, r0
	ldr	r0, .LCPI1_71
.LPC1_71:
	add	r0, pc, r0
	bl	printf
	mov	r0, r11
	mov	r1, #0
	bl	access
	mov	r1, r0
	ldr	r0, .LCPI1_72
.LPC1_72:
	add	r0, pc, r0
	bl	printf
	mov	r6, #100
	mov	r3, #4
	str	r6, [sp]
	ldr	r4, .LCPI1_73
	ldr	r1, .LCPI1_74
	ldr	r2, .LCPI1_75
.LPC1_73:
	add	r4, pc, r4
.LPC1_74:
	add	r1, pc, r1
.LPC1_75:
	add	r2, pc, r2
	mov	r0, r4
	bl	_ZL7convertPKcS0_S0_jj
	str	r6, [sp]
	mov	r1, r4
	ldr	r0, .LCPI1_76
	mov	r3, #5
	ldr	r10, .LCPI1_77
.LPC1_76:
	add	r0, pc, r0
.LPC1_77:
	add	r10, pc, r10
	mov	r2, r10
	bl	_ZL7convertPKcS0_S0_jj
	str	r6, [sp]
	mov	r1, r4
	ldr	r7, .LCPI1_78
	mov	r3, #5
	ldr	r2, .LCPI1_79
.LPC1_78:
	add	r7, pc, r7
.LPC1_79:
	add	r2, pc, r2
	mov	r0, r7
	bl	_ZL7convertPKcS0_S0_jj
	str	r6, [sp]
	mov	r0, r4
	ldr	r2, .LCPI1_80
	mov	r1, r7
	mov	r3, #8
.LPC1_80:
	add	r2, pc, r2
	bl	_ZL7convertPKcS0_S0_jj
	str	r6, [sp]
	mov	r1, r4
	ldr	r0, .LCPI1_81
	mov	r3, #3
	ldr	r2, .LCPI1_82
.LPC1_81:
	add	r0, pc, r0
.LPC1_82:
	add	r2, pc, r2
	bl	_ZL7convertPKcS0_S0_jj
	str	r6, [sp]
	mov	r1, r4
	ldr	r0, .LCPI1_83
	mov	r3, #6
	ldr	r2, .LCPI1_84
.LPC1_83:
	add	r0, pc, r0
.LPC1_84:
	add	r2, pc, r2
	bl	_ZL7convertPKcS0_S0_jj
	str	r6, [sp]
	mov	r0, r4
	ldr	r1, .LCPI1_85
	mov	r3, #3
	ldr	r2, .LCPI1_86
.LPC1_85:
	add	r1, pc, r1
.LPC1_86:
	add	r2, pc, r2
	bl	_ZL7convertPKcS0_S0_jj
	str	r6, [sp]
	mov	r1, r4
	ldr	r0, .LCPI1_87
	mov	r3, #6
	ldr	r2, .LCPI1_88
.LPC1_87:
	add	r0, pc, r0
.LPC1_88:
	add	r2, pc, r2
	bl	_ZL7convertPKcS0_S0_jj
	str	r6, [sp]
	mov	r1, r4
	ldr	r7, .LCPI1_89
	mov	r3, #15
	ldr	r2, .LCPI1_90
.LPC1_89:
	add	r7, pc, r7
.LPC1_90:
	add	r2, pc, r2
	mov	r0, r7
	bl	_ZL7convertPKcS0_S0_jj
	str	r6, [sp]
	mov	r1, r4
	ldr	r0, .LCPI1_91
	mov	r3, #5
	ldr	r2, .LCPI1_92
.LPC1_91:
	add	r0, pc, r0
.LPC1_92:
	add	r2, pc, r2
	bl	_ZL7convertPKcS0_S0_jj
	str	r6, [sp]
	mov	r1, r4
	ldr	r5, .LCPI1_93
	mov	r3, #3
	ldr	r2, .LCPI1_94
.LPC1_93:
	add	r5, pc, r5
.LPC1_94:
	add	r2, pc, r2
	mov	r0, r5
	bl	_ZL7convertPKcS0_S0_jj
	str	r6, [sp]
	mov	r0, r5
	ldr	r2, .LCPI1_95
	mov	r1, r4
	mov	r3, #2
.LPC1_95:
	add	r2, pc, r2
	bl	_ZL7convertPKcS0_S0_jj
	mov	r0, #5
	mov	r1, r4
	str	r0, [sp]
	mov	r0, r5
	ldr	r2, .LCPI1_96
	mov	r3, #6
.LPC1_96:
	add	r2, pc, r2
	bl	_ZL7convertPKcS0_S0_jj
	str	r6, [sp]
	mov	r3, #1
	ldr	r0, .LCPI1_97
	ldr	r1, .LCPI1_98
	ldr	r2, .LCPI1_99
.LPC1_97:
	add	r0, pc, r0
.LPC1_98:
	add	r1, pc, r1
.LPC1_99:
	add	r2, pc, r2
	bl	_ZL7convertPKcS0_S0_jj
	mov	r0, r8
	mov	r1, r4
	mov	r2, r9
	mov	r3, #0
	str	r6, [sp]
	bl	_ZL7convertPKcS0_S0_jj
	ldr	r1, .LCPI1_100
	mov	r0, #6
.LPC1_100:
	add	r1, pc, r1
	bl	setlocale
	mov	r0, r7
	mov	r1, r4
	mov	r2, r10
	mov	r3, #5
	str	r6, [sp]
	bl	_ZL7convertPKcS0_S0_jj
	ldr	r0, .LCPI1_101
	mov	r1, #32
	mov	r2, #8
.LPC1_101:
	add	r0, pc, r0
	bl	openlog
	mov	r0, #1
	mov	r1, #2
	bl	dup2
	ldr	r1, .LCPI1_102
	mov	r0, #6
	mov	r2, #5
.LPC1_102:
	add	r1, pc, r1
	bl	syslog
	mov	r0, #31
	bl	setlogmask
	mov	r1, r0
	ldr	r0, .LCPI1_103
.LPC1_103:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI1_104
	mov	r0, #6
.LPC1_104:
	add	r1, pc, r1
	bl	syslog
	bl	__errno_location
	mov	r1, #2
	str	r1, [r0]
	mov	r0, #3
	ldr	r1, .LCPI1_105
.LPC1_105:
	add	r1, pc, r1
	bl	syslog
	add	r0, sp, #68
	movw	r1, #1500
	mov	r2, #120
	add	r4, r0, #8
	str	r4, [sp, #68]
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc
	ldr	r2, [sp, #68]
	mov	r0, #33
	strb	r0, [r2, #1499]
.Ltmp0:
	ldr	r1, .LCPI1_106
	mov	r0, #3
.LPC1_106:
	add	r1, pc, r1
	bl	syslog
.Ltmp1:
@ %bb.1:
.Ltmp2:
	bl	closelog
.Ltmp3:
@ %bb.2:
	ldr	r0, [sp, #68]
	cmp	r0, r4
	beq	.LBB1_4
@ %bb.3:
	bl	_ZdlPv
.LBB1_4:
	mov	r0, #0
	add	sp, sp, #92
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB1_5:
.Ltmp4:
	ldr	r0, [sp, #68]
	cmp	r0, r4
	beq	.LBB1_7
@ %bb.6:
	bl	_ZdlPv
.LBB1_7:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.8:
.LCPI1_0:
.Ltmp53:
	.long	stdout(GOT_PREL)-((.LPC1_0+8)-.Ltmp53)
.LCPI1_1:
	.long	.L__const.main.folder-(.LPC1_1+8)
.LCPI1_2:
	.long	_ZL3topB5cxx11-(.LPC1_2+8)
.LCPI1_3:
	.long	.L.str-(.LPC1_3+8)
.LCPI1_4:
	.long	.L.str.2-(.LPC1_4+8)
.LCPI1_5:
	.long	.L.str.3-(.LPC1_5+8)
.LCPI1_6:
	.long	.L.str.4-(.LPC1_6+8)
.LCPI1_7:
	.long	.L.str.5-(.LPC1_7+8)
.LCPI1_8:
	.long	.L.str.6-(.LPC1_8+8)
.LCPI1_9:
	.long	.L.str.7-(.LPC1_9+8)
.LCPI1_10:
	.long	.L.str.8-(.LPC1_10+8)
.LCPI1_11:
	.long	.L.str.9-(.LPC1_11+8)
.LCPI1_12:
	.long	.L.str.10-(.LPC1_12+8)
.LCPI1_13:
	.long	.L.str.11-(.LPC1_13+8)
.LCPI1_14:
	.long	.L.str.12-(.LPC1_14+8)
.LCPI1_15:
	.long	.L.str.13-(.LPC1_15+8)
.LCPI1_16:
	.long	.L.str.14-(.LPC1_16+8)
.LCPI1_17:
	.long	.L.str.15-(.LPC1_17+8)
.LCPI1_18:
	.long	.L.str.17-(.LPC1_18+8)
.LCPI1_19:
	.long	.L.str.18-(.LPC1_19+8)
.LCPI1_20:
	.long	.L.str.19-(.LPC1_20+8)
.LCPI1_21:
	.long	.L.str.20-(.LPC1_21+8)
.LCPI1_22:
	.long	.L.str.21-(.LPC1_22+8)
.LCPI1_23:
	.long	.L.str.22-(.LPC1_23+8)
.LCPI1_24:
	.long	.L.str.23-(.LPC1_24+8)
.LCPI1_25:
	.long	.L.str.24-(.LPC1_25+8)
.LCPI1_26:
	.long	.L.str.25-(.LPC1_26+8)
.LCPI1_27:
	.long	.L.str.26-(.LPC1_27+8)
.LCPI1_28:
	.long	.L.str.27-(.LPC1_28+8)
.LCPI1_29:
	.long	.L.str.28-(.LPC1_29+8)
.LCPI1_30:
	.long	.L.str.29-(.LPC1_30+8)
.LCPI1_31:
	.long	.L.str.30-(.LPC1_31+8)
.LCPI1_32:
	.long	.L.str.31-(.LPC1_32+8)
.LCPI1_33:
	.long	.L.str.32-(.LPC1_33+8)
.LCPI1_34:
	.long	.L.str.33-(.LPC1_34+8)
.LCPI1_35:
	.long	.L.str.34-(.LPC1_35+8)
.LCPI1_36:
	.long	.L.str.35-(.LPC1_36+8)
.LCPI1_37:
	.long	.L.str.36-(.LPC1_37+8)
.LCPI1_38:
	.long	.L.str.37-(.LPC1_38+8)
.LCPI1_39:
	.long	.L.str.38-(.LPC1_39+8)
.LCPI1_40:
	.long	.L.str.39-(.LPC1_40+8)
.LCPI1_41:
	.long	.L.str.40-(.LPC1_41+8)
.LCPI1_42:
	.long	.L.str.41-(.LPC1_42+8)
.LCPI1_43:
	.long	.L.str.42-(.LPC1_43+8)
.LCPI1_44:
	.long	.L.str.43-(.LPC1_44+8)
.LCPI1_45:
	.long	.L.str.44-(.LPC1_45+8)
.LCPI1_46:
	.long	.L.str.45-(.LPC1_46+8)
.LCPI1_47:
	.long	.L.str.46-(.LPC1_47+8)
.LCPI1_48:
	.long	.L.str.47-(.LPC1_48+8)
.LCPI1_49:
	.long	.L.str.48-(.LPC1_49+8)
.LCPI1_50:
	.long	.L.str.49-(.LPC1_50+8)
.LCPI1_51:
	.long	.L.str.50-(.LPC1_51+8)
.LCPI1_52:
	.long	.L.str.51-(.LPC1_52+8)
.LCPI1_53:
	.long	.L.str.52-(.LPC1_53+8)
.LCPI1_54:
	.long	_ZL4tellPKcPK4statiP3FTW-(.LPC1_54+8)
.LCPI1_55:
	.long	.L.str.53-(.LPC1_55+8)
.LCPI1_56:
	.long	.L.str.55-(.LPC1_56+8)
.LCPI1_57:
	.long	.L.str.54-(.LPC1_57+8)
.LCPI1_58:
	.long	.L.str.56-(.LPC1_58+8)
.LCPI1_59:
	.long	.L.str.57-(.LPC1_59+8)
.LCPI1_60:
	.long	_ZL4skipPKcPK4statiP3FTW-(.LPC1_60+8)
.LCPI1_61:
	.long	.L.str.58-(.LPC1_61+8)
.LCPI1_62:
	.long	_ZL5olderPKcPK4stati-(.LPC1_62+8)
.LCPI1_63:
	.long	.L.str.59-(.LPC1_63+8)
.LCPI1_64:
	.long	.L.str.60-(.LPC1_64+8)
.LCPI1_65:
	.long	_ZL5stopsPKcPK4stati-(.LPC1_65+8)
.LCPI1_66:
	.long	.L.str.61-(.LPC1_66+8)
.LCPI1_67:
	.long	.L.str.63-(.LPC1_67+8)
.LCPI1_68:
	.long	.L.str.62-(.LPC1_68+8)
.LCPI1_69:
	.long	.L.str.64-(.LPC1_69+8)
.LCPI1_70:
	.long	_ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW-(.LPC1_70+8)
.LCPI1_71:
	.long	.L.str.65-(.LPC1_71+8)
.LCPI1_72:
	.long	.L.str.66-(.LPC1_72+8)
.LCPI1_73:
	.long	.L.str.67-(.LPC1_73+8)
.LCPI1_74:
	.long	.L.str.68-(.LPC1_74+8)
.LCPI1_75:
	.long	.L.str.69-(.LPC1_75+8)
.LCPI1_76:
	.long	.L.str.70-(.LPC1_76+8)
.LCPI1_77:
	.long	.L.str.71-(.LPC1_77+8)
.LCPI1_78:
	.long	.L.str.72-(.LPC1_78+8)
.LCPI1_79:
	.long	.L.str.73-(.LPC1_79+8)
.LCPI1_80:
	.long	.L.str.74-(.LPC1_80+8)
.LCPI1_81:
	.long	.L.str.75-(.LPC1_81+8)
.LCPI1_82:
	.long	.L.str.76-(.LPC1_82+8)
.LCPI1_83:
	.long	.L.str.77-(.LPC1_83+8)
.LCPI1_84:
	.long	.L.str.78-(.LPC1_84+8)
.LCPI1_85:
	.long	.L.str.79-(.LPC1_85+8)
.LCPI1_86:
	.long	.L.str.80-(.LPC1_86+8)
.LCPI1_87:
	.long	.L.str.81-(.LPC1_87+8)
.LCPI1_88:
	.long	.L.str.82-(.LPC1_88+8)
.LCPI1_89:
	.long	.L.str.83-(.LPC1_89+8)
.LCPI1_90:
	.long	.L.str.84-(.LPC1_90+8)
.LCPI1_91:
	.long	.L.str.85-(.LPC1_91+8)
.LCPI1_92:
	.long	.L.str.86-(.LPC1_92+8)
.LCPI1_93:
	.long	.L.str.87-(.LPC1_93+8)
.LCPI1_94:
	.long	.L.str.88-(.LPC1_94+8)
.LCPI1_95:
	.long	.L.str.89-(.LPC1_95+8)
.LCPI1_96:
	.long	.L.str.90-(.LPC1_96+8)
.LCPI1_97:
	.long	.L.str.91-(.LPC1_97+8)
.LCPI1_98:
	.long	.L.str.92-(.LPC1_98+8)
.LCPI1_99:
	.long	.L.str.93-(.LPC1_99+8)
.LCPI1_100:
	.long	.L.str.94-(.LPC1_100+8)
.LCPI1_101:
	.long	.L.str.114-(.LPC1_101+8)
.LCPI1_102:
	.long	.L.str.115-(.LPC1_102+8)
.LCPI1_103:
	.long	.L.str.116-(.LPC1_103+8)
.LCPI1_104:
	.long	.L.str.117-(.LPC1_104+8)
.LCPI1_105:
	.long	.L.str.118-(.LPC1_105+8)
.LCPI1_106:
	.long	.L.str.119-(.LPC1_106+8)
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table1:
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
	.uleb128 .Ltmp3-.Ltmp0                  @   Call between .Ltmp0 and .Ltmp3
	.uleb128 .Ltmp4-.Lfunc_begin0           @     jumps to .Ltmp4
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp3-.Lfunc_begin0           @ >> Call Site 3 <<
	.uleb128 .Lfunc_end1-.Ltmp3             @   Call between .Ltmp3 and .Lfunc_end1
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end0:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL5globsPKci
	.type	_ZL5globsPKci,%function
	.code	32                              @ @_ZL5globsPKci
_ZL5globsPKci:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#40
	sub	sp, sp, #40
	mov	r6, sp
	mov	r4, r1
	mov	r5, r0
	mov	r0, r6
	mov	r1, #0
	mov	r2, #36
	bl	memset
	mov	r0, r5
	mov	r1, r4
	mov	r2, #0
	mov	r3, r6
	bl	glob
	mov	r4, r0
	ldr	r0, .LCPI2_0
	mov	r1, r5
	mov	r2, r4
.LPC2_0:
	add	r0, pc, r0
	bl	printf
	cmp	r4, #0
	bne	.LBB2_4
@ %bb.1:
	ldr	r0, [sp]
	cmp	r0, #0
	beq	.LBB2_4
@ %bb.2:
	ldr	r5, .LCPI2_1
	mov	r6, #0
.LPC2_1:
	add	r5, pc, r5
.LBB2_3:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #4]
	ldr	r1, [r0, r6, lsl #2]
	mov	r0, r5
	bl	printf
	ldr	r0, [sp]
	add	r6, r6, #1
	cmp	r6, r0
	blo	.LBB2_3
.LBB2_4:
	mov	r0, #10
	bl	putchar
	cmp	r4, #0
	beq	.LBB2_6
@ %bb.5:
	add	sp, sp, #40
	pop	{r4, r5, r6, pc}
.LBB2_6:
	mov	r0, sp
	bl	globfree
	add	sp, sp, #40
	pop	{r4, r5, r6, pc}
	.p2align	2
@ %bb.7:
.LCPI2_0:
	.long	.L.str.95-(.LPC2_0+8)
.LCPI2_1:
	.long	.L.str.96-(.LPC2_1+8)
.Lfunc_end2:
	.size	_ZL5globsPKci, .Lfunc_end2-_ZL5globsPKci
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL5wordsPKci
	.type	_ZL5wordsPKci,%function
	.code	32                              @ @_ZL5wordsPKci
_ZL5wordsPKci:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#16
	sub	sp, sp, #16
	mov	r2, r1
	add	r1, sp, #4
	mov	r5, r0
	bl	wordexp
	mov	r4, r0
	ldr	r0, .LCPI3_0
	mov	r1, r5
	mov	r2, r4
.LPC3_0:
	add	r0, pc, r0
	bl	printf
	cmp	r4, #0
	bne	.LBB3_4
@ %bb.1:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.LBB3_4
@ %bb.2:
	ldr	r5, .LCPI3_1
	mov	r6, #0
.LPC3_1:
	add	r5, pc, r5
.LBB3_3:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #8]
	ldr	r1, [r0, r6, lsl #2]
	mov	r0, r5
	bl	printf
	ldr	r0, [sp, #4]
	add	r6, r6, #1
	cmp	r6, r0
	blo	.LBB3_3
.LBB3_4:
	mov	r0, #10
	bl	putchar
	cmp	r4, #0
	beq	.LBB3_6
@ %bb.5:
	add	sp, sp, #16
	pop	{r4, r5, r6, pc}
.LBB3_6:
	add	r0, sp, #4
	bl	wordfree
	add	sp, sp, #16
	pop	{r4, r5, r6, pc}
	.p2align	2
@ %bb.7:
.LCPI3_0:
	.long	.L.str.95-(.LPC3_0+8)
.LCPI3_1:
	.long	.L.str.98-(.LPC3_1+8)
.Lfunc_end3:
	.size	_ZL5wordsPKci, .Lfunc_end3-_ZL5wordsPKci
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4showPKci
	.type	_ZL4showPKci,%function
	.code	32                              @ @_ZL4showPKci
_ZL4showPKci:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	mov	r2, r1
	mov	r1, r0
	ldr	r0, .LCPI4_0
.LPC4_0:
	add	r0, pc, r0
	bl	printf
	ldr	r7, .LCPI4_1
.LPC4_1:
	add	r7, pc, r7
	ldr	r4, [r7, #4]
	ldr	r5, .LCPI4_2
.LPC4_2:
	ldr	r5, [pc, r5]
	cmp	r5, r4
	beq	.LBB4_6
@ %bb.1:
	sub	r6, r4, r5
	movw	r1, #43691
	movt	r1, #43690
	asr	r0, r6, #3
	mul	r0, r0, r1
	mov	r1, #62
	clz	r0, r0
	sub	r2, r1, r0, lsl #1
	mov	r0, r5
	mov	r1, r4
	bl	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
	cmp	r6, #384
	ble	.LBB4_5
@ %bb.2:
	add	r6, r5, #384
	mov	r0, r5
	mov	r1, r6
	bl	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
	cmp	r6, r4
	beq	.LBB4_6
@ %bb.3:
	add	r5, r5, #384
.LBB4_4:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	bl	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
	add	r6, r6, #24
	add	r5, r5, #24
	cmp	r6, r4
	bne	.LBB4_4
	b	.LBB4_6
.LBB4_5:
	mov	r0, r5
	mov	r1, r4
	bl	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
.LBB4_6:
	ldr	r5, [r7, #4]
	ldr	r6, .LCPI4_3
.LPC4_3:
	ldr	r6, [pc, r6]
	cmp	r6, r5
	beq	.LBB4_15
@ %bb.7:
	ldr	r4, .LCPI4_4
.LPC4_4:
	add	r4, pc, r4
.LBB4_8:                                @ =>This Inner Loop Header: Depth=1
	ldr	r1, [r6], #24
	mov	r0, r4
	bl	printf
	cmp	r6, r5
	bne	.LBB4_8
@ %bb.9:
	ldr	r5, [r7, #4]
	ldr	r4, .LCPI4_5
.LPC4_5:
	ldr	r4, [pc, r4]
	cmp	r5, r4
	beq	.LBB4_15
@ %bb.10:
	mov	r6, r4
	b	.LBB4_12
.LBB4_11:                               @   in Loop: Header=BB4_12 Depth=1
	add	r6, r6, #16
	cmp	r6, r5
	beq	.LBB4_14
.LBB4_12:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r6], #8
	cmp	r0, r6
	beq	.LBB4_11
@ %bb.13:                               @   in Loop: Header=BB4_12 Depth=1
	bl	_ZdlPv
	b	.LBB4_11
.LBB4_14:
	str	r4, [r7, #4]
.LBB4_15:
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.16:
.LCPI4_0:
	.long	.L.str.99-(.LPC4_0+8)
.LCPI4_1:
	.long	_ZL4seenB5cxx11-(.LPC4_1+8)
.LCPI4_2:
	.long	_ZL4seenB5cxx11-(.LPC4_2+8)
.LCPI4_3:
	.long	_ZL4seenB5cxx11-(.LPC4_3+8)
.LCPI4_4:
	.long	.L.str.100-(.LPC4_4+8)
.LCPI4_5:
	.long	_ZL4seenB5cxx11-(.LPC4_5+8)
.Lfunc_end4:
	.size	_ZL4showPKci, .Lfunc_end4-_ZL4showPKci
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4tellPKcPK4statiP3FTW
	.type	_ZL4tellPKcPK4statiP3FTW,%function
	.code	32                              @ @_ZL4tellPKcPK4statiP3FTW
_ZL4tellPKcPK4statiP3FTW:
.Lfunc_begin1:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	.pad	#552
	sub	sp, sp, #552
	add	r4, sp, #48
	mov	r7, r1
	mov	r8, r0
	mov	r1, #200
	mov	r0, r4
	mov	r5, r3
	mov	r6, r2
	bl	getcwd
	ldr	r0, .LCPI5_0
	ldr	r1, [r7, #16]
.LPC5_0:
	add	r0, pc, r0
	ldrd	r2, r3, [r5]
	and	r1, r1, #61440
	str	r6, [sp]
	sub	r1, r1, #16384
	ldr	r0, [r0, #4]
	clz	r1, r1
	stmib	sp, {r2, r3}
	add	r0, r4, r0
	lsr	r1, r1, #5
	str	r0, [sp, #16]
	str	r1, [sp, #12]
	add	r5, sp, #248
	ldr	r2, .LCPI5_1
	mov	r1, #300
	mov	r0, r5
	mov	r3, r8
.LPC5_1:
	add	r2, pc, r2
	bl	snprintf
	add	r0, sp, #24
	add	r4, r0, #8
	mov	r0, r5
	str	r4, [sp, #24]
	bl	strlen
	mov	r5, r0
	str	r0, [sp, #548]
	cmp	r0, #16
	mov	r0, r4
	blo	.LBB5_2
@ %bb.1:
	add	r0, sp, #24
	add	r1, sp, #548
	mov	r2, #0
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj
	ldr	r1, [sp, #548]
	str	r0, [sp, #24]
	str	r1, [sp, #32]
.LBB5_2:
	cmp	r5, #0
	beq	.LBB5_6
@ %bb.3:
	cmp	r5, #1
	bne	.LBB5_5
@ %bb.4:
	ldrb	r1, [sp, #248]
	strb	r1, [r0]
	b	.LBB5_6
.LBB5_5:
	add	r1, sp, #248
	mov	r2, r5
	bl	memcpy
.LBB5_6:
	ldr	r0, [sp, #548]
	mov	r2, #0
	ldr	r1, [sp, #24]
	str	r0, [sp, #28]
	strb	r2, [r1, r0]
	ldr	r5, .LCPI5_2
.LPC5_2:
	add	r5, pc, r5
	ldrd	r6, r7, [r5, #4]
	cmp	r6, r7
	beq	.LBB5_9
@ %bb.7:
	add	r0, r6, #8
	str	r0, [r6]
	ldr	r1, [sp, #24]
	cmp	r1, r4
	beq	.LBB5_12
@ %bb.8:
	ldr	r7, [sp, #28]
	str	r1, [r6]
	ldr	r0, [sp, #32]
	str	r0, [r6, #8]
	b	.LBB5_13
.LBB5_9:
.Ltmp5:
	ldr	r0, .LCPI5_3
	add	r2, sp, #24
	mov	r1, r6
.LPC5_3:
	add	r0, pc, r0
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.Ltmp6:
@ %bb.10:
	ldr	r0, [sp, #24]
	cmp	r0, r4
	beq	.LBB5_14
@ %bb.11:
	bl	_ZdlPv
	b	.LBB5_14
.LBB5_12:
	ldr	r7, [sp, #28]
	mov	r1, r4
	add	r2, r7, #1
	bl	memcpy
.LBB5_13:
	add	r0, r6, #24
	str	r0, [r5, #4]
	mov	r0, #0
	str	r7, [r6, #4]
	str	r0, [sp, #28]
.LBB5_14:
	mov	r0, #0
	add	sp, sp, #552
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.LBB5_15:
.Ltmp7:
	ldr	r0, [sp, #24]
	cmp	r0, r4
	beq	.LBB5_17
@ %bb.16:
	bl	_ZdlPv
.LBB5_17:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.18:
.LCPI5_0:
	.long	_ZL3topB5cxx11-(.LPC5_0+8)
.LCPI5_1:
	.long	.L.str.101-(.LPC5_1+8)
.LCPI5_2:
	.long	_ZL4seenB5cxx11-(.LPC5_2+8)
.LCPI5_3:
	.long	_ZL4seenB5cxx11-(.LPC5_3+8)
.Lfunc_end5:
	.size	_ZL4tellPKcPK4statiP3FTW, .Lfunc_end5-_ZL4tellPKcPK4statiP3FTW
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
	.uleb128 .Lfunc_begin1-.Lfunc_begin1    @ >> Call Site 1 <<
	.uleb128 .Ltmp5-.Lfunc_begin1           @   Call between .Lfunc_begin1 and .Ltmp5
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp5-.Lfunc_begin1           @ >> Call Site 2 <<
	.uleb128 .Ltmp6-.Ltmp5                  @   Call between .Ltmp5 and .Ltmp6
	.uleb128 .Ltmp7-.Lfunc_begin1           @     jumps to .Ltmp7
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp6-.Lfunc_begin1           @ >> Call Site 3 <<
	.uleb128 .Lfunc_end5-.Ltmp6             @   Call between .Ltmp6 and .Lfunc_end5
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end1:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4skipPKcPK4statiP3FTW
	.type	_ZL4skipPKcPK4statiP3FTW,%function
	.code	32                              @ @_ZL4skipPKcPK4statiP3FTW
_ZL4skipPKcPK4statiP3FTW:
.Lfunc_begin2:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	.pad	#32
	sub	sp, sp, #32
	mov	r4, r0
	mov	r0, sp
	add	r6, r0, #8
	cmp	r4, #0
	str	r6, [sp]
	beq	.LBB6_16
@ %bb.1:
	mov	r0, r4
	mov	r9, r3
	bl	strlen
	mov	r7, r0
	str	r0, [sp, #28]
	cmp	r0, #16
	mov	r0, r6
	blo	.LBB6_3
@ %bb.2:
	add	r1, sp, #28
	mov	r0, sp
	mov	r2, #0
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj
	ldr	r1, [sp, #28]
	str	r0, [sp]
	str	r1, [sp, #8]
.LBB6_3:
	cmp	r7, #0
	beq	.LBB6_7
@ %bb.4:
	cmp	r7, #1
	bne	.LBB6_6
@ %bb.5:
	ldrb	r1, [r4]
	strb	r1, [r0]
	b	.LBB6_7
.LBB6_6:
	mov	r1, r4
	mov	r2, r7
	bl	memcpy
.LBB6_7:
	ldr	r0, [sp, #28]
	mov	r2, #0
	ldr	r1, [sp]
	str	r0, [sp, #4]
	strb	r2, [r1, r0]
	ldr	r7, .LCPI6_0
.LPC6_0:
	add	r7, pc, r7
	ldr	r8, [r7, #4]
	ldr	r1, [r7, #8]
	cmp	r8, r1
	beq	.LBB6_10
@ %bb.8:
	add	r0, r8, #8
	str	r0, [r8]
	ldr	r1, [sp]
	cmp	r1, r6
	beq	.LBB6_13
@ %bb.9:
	ldr	r5, [sp, #4]
	str	r1, [r8]
	ldr	r0, [sp, #8]
	str	r0, [r8, #8]
	b	.LBB6_14
.LBB6_10:
.Ltmp8:
	ldr	r0, .LCPI6_1
	mov	r2, sp
	mov	r1, r8
.LPC6_1:
	add	r0, pc, r0
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.Ltmp9:
@ %bb.11:
	ldr	r0, [sp]
	cmp	r0, r6
	beq	.LBB6_15
@ %bb.12:
	bl	_ZdlPv
	b	.LBB6_15
.LBB6_13:
	ldr	r5, [sp, #4]
	mov	r1, r6
	add	r2, r5, #1
	bl	memcpy
.LBB6_14:
	add	r0, r8, #24
	str	r0, [r7, #4]
	mov	r0, #0
	str	r5, [r8, #4]
	str	r0, [sp, #4]
.LBB6_15:
	ldr	r0, [r9]
	ldr	r1, .LCPI6_2
	add	r0, r4, r0
.LPC6_2:
	add	r1, pc, r1
	bl	strcmp
	clz	r0, r0
	lsr	r0, r0, #5
	lsl	r0, r0, #1
	add	sp, sp, #32
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB6_16:
	ldr	r0, .LCPI6_3
.LPC6_3:
	add	r0, pc, r0
	bl	_ZSt19__throw_logic_errorPKc
.LBB6_17:
.Ltmp10:
	ldr	r0, [sp]
	cmp	r0, r6
	beq	.LBB6_19
@ %bb.18:
	bl	_ZdlPv
.LBB6_19:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.20:
.LCPI6_0:
	.long	_ZL4seenB5cxx11-(.LPC6_0+8)
.LCPI6_1:
	.long	_ZL4seenB5cxx11-(.LPC6_1+8)
.LCPI6_2:
	.long	.L.str.104-(.LPC6_2+8)
.LCPI6_3:
	.long	.L.str.103-(.LPC6_3+8)
.Lfunc_end6:
	.size	_ZL4skipPKcPK4statiP3FTW, .Lfunc_end6-_ZL4skipPKcPK4statiP3FTW
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table6:
.Lexception2:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.uleb128 .Lfunc_begin2-.Lfunc_begin2    @ >> Call Site 1 <<
	.uleb128 .Ltmp8-.Lfunc_begin2           @   Call between .Lfunc_begin2 and .Ltmp8
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp8-.Lfunc_begin2           @ >> Call Site 2 <<
	.uleb128 .Ltmp9-.Ltmp8                  @   Call between .Ltmp8 and .Ltmp9
	.uleb128 .Ltmp10-.Lfunc_begin2          @     jumps to .Ltmp10
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin2           @ >> Call Site 3 <<
	.uleb128 .Lfunc_end6-.Ltmp9             @   Call between .Ltmp9 and .Lfunc_end6
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end2:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL5olderPKcPK4stati
	.type	_ZL5olderPKcPK4stati,%function
	.code	32                              @ @_ZL5olderPKcPK4stati
_ZL5olderPKcPK4stati:
.Lfunc_begin3:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#196
	sub	sp, sp, #196
	mov	r4, r0
	add	r0, sp, #72
	add	r9, r0, #8
	cmp	r4, #0
	str	r9, [sp, #72]
	beq	.LBB7_88
@ %bb.1:
	mov	r0, r4
	mov	r10, r2
	mov	r11, r1
	bl	strlen
	mov	r5, r0
	str	r0, [sp, #48]
	cmp	r0, #16
	mov	r0, r9
	blo	.LBB7_3
@ %bb.2:
	add	r0, sp, #72
	add	r1, sp, #48
	mov	r2, #0
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj
	ldr	r1, [sp, #48]
	str	r0, [sp, #72]
	str	r1, [sp, #80]
.LBB7_3:
	cmp	r5, #0
	beq	.LBB7_7
@ %bb.4:
	cmp	r5, #1
	bne	.LBB7_6
@ %bb.5:
	ldrb	r1, [r4]
	strb	r1, [r0]
	b	.LBB7_7
.LBB7_6:
	mov	r1, r4
	mov	r2, r5
	bl	memcpy
.LBB7_7:
	ldr	r0, [sp, #48]
	mov	r2, #0
	ldr	r1, [sp, #72]
	str	r0, [sp, #76]
	str	r9, [sp, #20]                   @ 4-byte Spill
	strb	r2, [r1, r0]
	ldr	r0, [sp, #76]
	cmn	r0, #-1073741823
	beq	.LBB7_89
@ %bb.8:
.Ltmp11:
	ldr	r1, .LCPI7_1
	add	r0, sp, #72
	mov	r2, #1
.LPC7_1:
	add	r1, pc, r1
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj
.Ltmp12:
@ %bb.9:
	add	r1, sp, #96
	mov	r4, r0
	add	r8, r1, #8
	str	r8, [sp, #96]
	ldr	r1, [r4], #8
	cmp	r1, r4
	beq	.LBB7_11
@ %bb.10:
	ldr	r2, [r0, #8]
	str	r2, [sp, #104]
	ldr	r5, [r0, #4]
	str	r1, [sp, #96]
	b	.LBB7_12
.LBB7_11:
	ldr	r5, [r0, #4]
	mov	r6, r0
	mov	r0, r8
	add	r2, r5, #1
	bl	memcpy
	mov	r0, r6
.LBB7_12:
	str	r4, [r0]
	cmp	r10, #0
	str	r5, [sp, #100]
	mov	r5, r10
	rsbmi	r5, r10, #0
	mov	r1, #0
	mov	r7, #1
	cmp	r5, #10
	strb	r1, [r0, #8]
	str	r1, [r0, #4]
	blo	.LBB7_21
@ %bb.13:
	movw	r0, #34464
	movw	r2, #5977
	mov	r7, #4
	movt	r0, #1
	movw	r1, #10000
	movt	r2, #53687
	mov	r3, r5
.LBB7_14:                               @ =>This Inner Loop Header: Depth=1
	cmp	r3, #99
	bls	.LBB7_19
@ %bb.15:                               @   in Loop: Header=BB7_14 Depth=1
	lsr	r6, r3, #3
	cmp	r6, #124
	bls	.LBB7_20
@ %bb.16:                               @   in Loop: Header=BB7_14 Depth=1
	cmp	r3, r1
	blo	.LBB7_21
@ %bb.17:                               @   in Loop: Header=BB7_14 Depth=1
	umull	r6, r4, r3, r2
	add	r7, r7, #4
	cmp	r3, r0
	lsr	r6, r4, #13
	mov	r3, r6
	bhs	.LBB7_14
@ %bb.18:
	sub	r7, r7, #3
	b	.LBB7_21
.LBB7_19:
	sub	r7, r7, #2
	b	.LBB7_21
.LBB7_20:
	sub	r7, r7, #1
.LBB7_21:
	add	r0, sp, #48
	str	r11, [sp, #8]                   @ 4-byte Spill
	add	r11, r0, #8
	add	r1, r7, r10, lsr #31
	str	r11, [sp, #48]
.Ltmp13:
	mov	r2, #45
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc
.Ltmp14:
@ %bb.22:
	ldr	lr, [sp, #48]
	lsr	r12, r10, #31
	cmp	r5, #100
	blo	.LBB7_25
@ %bb.23:
	add	r0, r7, r12
	ldr	r6, .LCPI7_2
	add	r0, r0, lr
	movw	r7, #34079
	sub	r3, r0, #1
.LPC7_2:
	add	r6, pc, r6
	movt	r7, #20971
	mov	r4, #100
	movw	r0, #9999
.LBB7_24:                               @ =>This Inner Loop Header: Depth=1
	umull	r2, r1, r5, r7
	cmp	r5, r0
	lsr	r2, r1, #5
	mls	r1, r2, r4, r5
	mov	r5, r2
	add	r1, r6, r1, lsl #1
	ldrh	r1, [r1]
	strh	r1, [r3, #-1]
	sub	r3, r3, #2
	bhi	.LBB7_24
	b	.LBB7_26
.LBB7_25:
	mov	r2, r5
.LBB7_26:
	add	r0, lr, r12
	cmp	r2, #10
	blo	.LBB7_28
@ %bb.27:
	ldr	r3, .LCPI7_3
.LPC7_3:
	add	r3, pc, r3
	ldrb	r1, [r3, r2, lsl #1]!
	ldrb	r2, [r3, #1]
	strb	r2, [r0, #1]
	b	.LBB7_29
.LBB7_28:
	orr	r1, r2, #48
.LBB7_29:
	strb	r1, [r0]
	ldr	r3, [sp, #96]
	ldr	r0, [sp, #100]
	ldr	r2, [sp, #52]
	cmp	r3, r8
	ldr	r7, [sp, #104]
	add	r1, r2, r0
	movweq	r7, #15
	cmp	r1, r7
	str	r8, [sp, #16]                   @ 4-byte Spill
	str	r11, [sp, #12]                  @ 4-byte Spill
	bls	.LBB7_31
@ %bb.30:
	ldr	r7, [sp, #48]
	ldr	r6, [sp, #56]
	cmp	r7, r11
	movweq	r6, #15
	cmp	r1, r6
	bls	.LBB7_33
.LBB7_31:
	mvn	r1, #-1073741824
	sub	r0, r1, r0
	cmp	r0, r2
	blo	.LBB7_93
@ %bb.32:
	ldr	r1, [sp, #48]
.Ltmp18:
	add	r0, sp, #96
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj
.Ltmp19:
	b	.LBB7_34
.LBB7_33:
.Ltmp16:
	str	r0, [sp]
	add	r0, sp, #48
	mov	r1, #0
	mov	r2, #0
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp17:
.LBB7_34:
	add	r1, sp, #120
	mov	r5, r0
	add	r3, r1, #8
	str	r3, [sp, #120]
	ldr	r1, [r5], #8
	cmp	r1, r5
	beq	.LBB7_36
@ %bb.35:
	str	r1, [sp, #120]
	ldr	r1, [r5]
	str	r1, [sp, #128]
	b	.LBB7_37
.LBB7_36:
	ldr	r2, [r0, #4]
	mov	r4, r0
	mov	r0, r3
	add	r2, r2, #1
	bl	memcpy
	mov	r0, r4
.LBB7_37:
	str	r5, [r0]
	ldr	r1, [r0, #4]!
	str	r1, [sp, #124]
	mov	r1, #0
	str	r1, [r0]
	ldr	r0, [sp, #124]
	strb	r1, [r5]
	cmn	r0, #-1073741823
	beq	.LBB7_91
@ %bb.38:
.Ltmp20:
	ldr	r1, .LCPI7_6
	add	r0, sp, #120
	mov	r2, #1
.LPC7_6:
	add	r1, pc, r1
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj
.Ltmp21:
@ %bb.39:
	add	r1, sp, #144
	mov	r4, r0
	add	r11, r1, #8
	str	r11, [sp, #144]
	ldr	r1, [r4], #8
	cmp	r1, r4
	beq	.LBB7_41
@ %bb.40:
	ldr	r2, [r0, #8]
	str	r2, [sp, #152]
	ldr	r5, [r0, #4]
	str	r1, [sp, #144]
	b	.LBB7_42
.LBB7_41:
	ldr	r5, [r0, #4]
	mov	r6, r0
	mov	r0, r11
	add	r2, r5, #1
	bl	memcpy
	mov	r0, r6
.LBB7_42:
	mov	r8, #0
	cmp	r10, #0
	str	r4, [r0]
	mov	r10, #1
	str	r5, [sp, #148]
	strb	r8, [r0, #8]
	str	r8, [r0, #4]
	ldreq	r0, [sp, #8]                    @ 4-byte Reload
	ldreq	r8, [r0, #44]
	cmp	r8, #0
	mov	r6, r8
	rsbmi	r6, r8, #0
	cmp	r6, #10
	blo	.LBB7_51
@ %bb.43:
	movw	r0, #34464
	movw	r2, #5977
	mov	r10, #4
	movt	r0, #1
	movw	r1, #10000
	movt	r2, #53687
	mov	r3, r6
.LBB7_44:                               @ =>This Inner Loop Header: Depth=1
	cmp	r3, #99
	bls	.LBB7_49
@ %bb.45:                               @   in Loop: Header=BB7_44 Depth=1
	lsr	r7, r3, #3
	cmp	r7, #124
	bls	.LBB7_50
@ %bb.46:                               @   in Loop: Header=BB7_44 Depth=1
	cmp	r3, r1
	blo	.LBB7_51
@ %bb.47:                               @   in Loop: Header=BB7_44 Depth=1
	umull	r7, r5, r3, r2
	add	r10, r10, #4
	cmp	r3, r0
	lsr	r7, r5, #13
	mov	r3, r7
	bhs	.LBB7_44
@ %bb.48:
	sub	r10, r10, #3
	b	.LBB7_51
.LBB7_49:
	sub	r10, r10, #2
	b	.LBB7_51
.LBB7_50:
	sub	r10, r10, #1
.LBB7_51:
	add	r0, sp, #24
	add	r1, r10, r8, lsr #31
	add	r9, r0, #8
	str	r9, [sp, #24]
.Ltmp22:
	mov	r2, #45
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc
.Ltmp23:
@ %bb.52:
	ldr	lr, [sp, #24]
	lsr	r12, r8, #31
	cmp	r6, #100
	blo	.LBB7_55
@ %bb.53:
	add	r0, r10, r12
	ldr	r5, .LCPI7_7
	add	r0, r0, lr
	movw	r4, #34079
	sub	r3, r0, #1
.LPC7_7:
	add	r5, pc, r5
	movt	r4, #20971
	mov	r7, #100
	movw	r0, #9999
.LBB7_54:                               @ =>This Inner Loop Header: Depth=1
	umull	r2, r1, r6, r4
	cmp	r6, r0
	lsr	r2, r1, #5
	mls	r1, r2, r7, r6
	mov	r6, r2
	add	r1, r5, r1, lsl #1
	ldrh	r1, [r1]
	strh	r1, [r3, #-1]
	sub	r3, r3, #2
	bhi	.LBB7_54
	b	.LBB7_56
.LBB7_55:
	mov	r2, r6
.LBB7_56:
	add	r0, lr, r12
	cmp	r2, #10
	blo	.LBB7_58
@ %bb.57:
	ldr	r3, .LCPI7_8
.LPC7_8:
	add	r3, pc, r3
	ldrb	r1, [r3, r2, lsl #1]!
	ldrb	r2, [r3, #1]
	strb	r2, [r0, #1]
	b	.LBB7_59
.LBB7_58:
	orr	r1, r2, #48
.LBB7_59:
	strb	r1, [r0]
	ldr	r3, [sp, #144]
	ldr	r0, [sp, #148]
	ldr	r2, [sp, #28]
	cmp	r3, r11
	ldr	r7, [sp, #152]
	add	r1, r2, r0
	movweq	r7, #15
	cmp	r1, r7
	bls	.LBB7_61
@ %bb.60:
	ldr	r7, [sp, #24]
	ldr	r6, [sp, #32]
	cmp	r7, r9
	movweq	r6, #15
	cmp	r1, r6
	bls	.LBB7_63
.LBB7_61:
	mvn	r1, #-1073741824
	sub	r0, r1, r0
	cmp	r0, r2
	blo	.LBB7_95
@ %bb.62:
	ldr	r1, [sp, #24]
.Ltmp27:
	add	r0, sp, #144
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj
.Ltmp28:
	b	.LBB7_64
.LBB7_63:
.Ltmp25:
	str	r0, [sp]
	add	r0, sp, #24
	mov	r1, #0
	mov	r2, #0
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp26:
.LBB7_64:
	add	r1, sp, #168
	mov	r6, r0
	add	r3, r1, #8
	str	r3, [sp, #168]
	ldr	r1, [r6], #8
	cmp	r1, r6
	beq	.LBB7_66
@ %bb.65:
	str	r1, [sp, #168]
	ldr	r1, [r6]
	str	r1, [sp, #176]
	b	.LBB7_67
.LBB7_66:
	ldr	r2, [r0, #4]
	mov	r4, r0
	mov	r0, r3
	add	r2, r2, #1
	bl	memcpy
	mov	r0, r4
.LBB7_67:
	str	r6, [r0]
	ldr	r1, [r0, #4]!
	str	r1, [sp, #172]
	mov	r1, #0
	strb	r1, [r6]
	str	r1, [r0]
	ldr	r4, .LCPI7_10
.LPC7_10:
	add	r4, pc, r4
	ldr	r8, [r4, #4]
	ldr	r1, [r4, #8]
	cmp	r8, r1
	beq	.LBB7_70
@ %bb.68:
	add	r0, r8, #8
	add	r1, sp, #168
	str	r0, [r8]
	add	r6, r1, #8
	ldr	r1, [sp, #168]
	cmp	r1, r6
	beq	.LBB7_73
@ %bb.69:
	str	r1, [r8]
	ldr	r5, [sp, #172]
	ldr	r0, [sp, #176]
	str	r0, [r8, #8]
	b	.LBB7_74
.LBB7_70:
.Ltmp29:
	ldr	r0, .LCPI7_11
	add	r6, sp, #168
	mov	r1, r8
.LPC7_11:
	add	r0, pc, r0
	mov	r2, r6
	bl	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.Ltmp30:
@ %bb.71:
	ldr	r0, [sp, #168]
	add	r1, r6, #8
	cmp	r0, r1
	beq	.LBB7_75
@ %bb.72:
	bl	_ZdlPv
	b	.LBB7_75
.LBB7_73:
	ldr	r5, [sp, #172]
	mov	r1, r6
	add	r2, r5, #1
	bl	memcpy
.LBB7_74:
	add	r0, r8, #24
	str	r5, [r8, #4]
	str	r0, [r4, #4]
	mov	r0, #0
	str	r6, [sp, #168]
	strb	r0, [sp, #176]
	str	r0, [sp, #172]
.LBB7_75:
	ldr	r0, [sp, #24]
	cmp	r0, r9
	beq	.LBB7_77
@ %bb.76:
	bl	_ZdlPv
.LBB7_77:
	ldr	r0, [sp, #144]
	ldr	r4, [sp, #20]                   @ 4-byte Reload
	cmp	r0, r11
	beq	.LBB7_79
@ %bb.78:
	bl	_ZdlPv
.LBB7_79:
	add	r0, sp, #120
	ldr	r5, [sp, #16]                   @ 4-byte Reload
	add	r1, r0, #8
	ldr	r0, [sp, #120]
	ldr	r6, [sp, #12]                   @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB7_81
@ %bb.80:
	bl	_ZdlPv
.LBB7_81:
	ldr	r0, [sp, #48]
	cmp	r0, r6
	beq	.LBB7_83
@ %bb.82:
	bl	_ZdlPv
.LBB7_83:
	ldr	r0, [sp, #96]
	cmp	r0, r5
	beq	.LBB7_85
@ %bb.84:
	bl	_ZdlPv
.LBB7_85:
	ldr	r0, [sp, #72]
	cmp	r0, r4
	beq	.LBB7_87
@ %bb.86:
	bl	_ZdlPv
.LBB7_87:
	mov	r0, #0
	add	sp, sp, #196
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB7_88:
	ldr	r0, .LCPI7_12
.LPC7_12:
	add	r0, pc, r0
	bl	_ZSt19__throw_logic_errorPKc
.LBB7_89:
.Ltmp41:
	ldr	r0, .LCPI7_0
.LPC7_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp42:
@ %bb.90:
.LBB7_91:
.Ltmp35:
	ldr	r0, .LCPI7_5
.LPC7_5:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp36:
@ %bb.92:
.LBB7_93:
.Ltmp38:
	ldr	r0, .LCPI7_4
.LPC7_4:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp39:
@ %bb.94:
.LBB7_95:
.Ltmp32:
	ldr	r0, .LCPI7_9
.LPC7_9:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp33:
@ %bb.96:
.LBB7_97:
.Ltmp31:
	ldr	r0, [sp, #168]
	add	r1, r6, #8
	cmp	r0, r1
	beq	.LBB7_102
@ %bb.98:
	bl	_ZdlPv
	b	.LBB7_102
.LBB7_99:
.Ltmp24:
	bl	__clang_call_terminate
.LBB7_100:
.Ltmp15:
	bl	__clang_call_terminate
.LBB7_101:
.Ltmp34:
.LBB7_102:
	ldr	r0, [sp, #24]
	cmp	r0, r9
	beq	.LBB7_104
@ %bb.103:
	bl	_ZdlPv
.LBB7_104:
	ldr	r0, [sp, #144]
	cmp	r0, r11
	beq	.LBB7_108
@ %bb.105:
	bl	_ZdlPv
	b	.LBB7_108
.LBB7_106:
.Ltmp40:
	b	.LBB7_110
.LBB7_107:
.Ltmp37:
.LBB7_108:
	add	r0, sp, #120
	add	r1, r0, #8
	ldr	r0, [sp, #120]
	cmp	r0, r1
	beq	.LBB7_110
@ %bb.109:
	bl	_ZdlPv
.LBB7_110:
	ldr	r0, [sp, #48]
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB7_112
@ %bb.111:
	bl	_ZdlPv
.LBB7_112:
	ldr	r0, [sp, #96]
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB7_115
@ %bb.113:
	bl	_ZdlPv
	b	.LBB7_115
.LBB7_114:
.Ltmp43:
.LBB7_115:
	ldr	r0, [sp, #72]
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB7_117
@ %bb.116:
	bl	_ZdlPv
.LBB7_117:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.118:
.LCPI7_0:
	.long	.L.str.108-(.LPC7_0+8)
.LCPI7_1:
	.long	.L.str.105-(.LPC7_1+8)
.LCPI7_2:
	.long	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits-(.LPC7_2+8)
.LCPI7_3:
	.long	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits-(.LPC7_3+8)
.LCPI7_4:
	.long	.L.str.108-(.LPC7_4+8)
.LCPI7_5:
	.long	.L.str.108-(.LPC7_5+8)
.LCPI7_6:
	.long	.L.str.105-(.LPC7_6+8)
.LCPI7_7:
	.long	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits-(.LPC7_7+8)
.LCPI7_8:
	.long	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits-(.LPC7_8+8)
.LCPI7_9:
	.long	.L.str.108-(.LPC7_9+8)
.LCPI7_10:
	.long	_ZL4seenB5cxx11-(.LPC7_10+8)
.LCPI7_11:
	.long	_ZL4seenB5cxx11-(.LPC7_11+8)
.LCPI7_12:
	.long	.L.str.103-(.LPC7_12+8)
.Lfunc_end7:
	.size	_ZL5olderPKcPK4stati, .Lfunc_end7-_ZL5olderPKcPK4stati
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table7:
.Lexception3:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.uleb128 .Lfunc_begin3-.Lfunc_begin3    @ >> Call Site 1 <<
	.uleb128 .Ltmp11-.Lfunc_begin3          @   Call between .Lfunc_begin3 and .Ltmp11
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp11-.Lfunc_begin3          @ >> Call Site 2 <<
	.uleb128 .Ltmp12-.Ltmp11                @   Call between .Ltmp11 and .Ltmp12
	.uleb128 .Ltmp43-.Lfunc_begin3          @     jumps to .Ltmp43
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp12-.Lfunc_begin3          @ >> Call Site 3 <<
	.uleb128 .Ltmp13-.Ltmp12                @   Call between .Ltmp12 and .Ltmp13
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp13-.Lfunc_begin3          @ >> Call Site 4 <<
	.uleb128 .Ltmp14-.Ltmp13                @   Call between .Ltmp13 and .Ltmp14
	.uleb128 .Ltmp15-.Lfunc_begin3          @     jumps to .Ltmp15
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp18-.Lfunc_begin3          @ >> Call Site 5 <<
	.uleb128 .Ltmp17-.Ltmp18                @   Call between .Ltmp18 and .Ltmp17
	.uleb128 .Ltmp40-.Lfunc_begin3          @     jumps to .Ltmp40
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp17-.Lfunc_begin3          @ >> Call Site 6 <<
	.uleb128 .Ltmp20-.Ltmp17                @   Call between .Ltmp17 and .Ltmp20
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp20-.Lfunc_begin3          @ >> Call Site 7 <<
	.uleb128 .Ltmp21-.Ltmp20                @   Call between .Ltmp20 and .Ltmp21
	.uleb128 .Ltmp37-.Lfunc_begin3          @     jumps to .Ltmp37
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp21-.Lfunc_begin3          @ >> Call Site 8 <<
	.uleb128 .Ltmp22-.Ltmp21                @   Call between .Ltmp21 and .Ltmp22
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp22-.Lfunc_begin3          @ >> Call Site 9 <<
	.uleb128 .Ltmp23-.Ltmp22                @   Call between .Ltmp22 and .Ltmp23
	.uleb128 .Ltmp24-.Lfunc_begin3          @     jumps to .Ltmp24
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp27-.Lfunc_begin3          @ >> Call Site 10 <<
	.uleb128 .Ltmp26-.Ltmp27                @   Call between .Ltmp27 and .Ltmp26
	.uleb128 .Ltmp34-.Lfunc_begin3          @     jumps to .Ltmp34
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp26-.Lfunc_begin3          @ >> Call Site 11 <<
	.uleb128 .Ltmp29-.Ltmp26                @   Call between .Ltmp26 and .Ltmp29
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp29-.Lfunc_begin3          @ >> Call Site 12 <<
	.uleb128 .Ltmp30-.Ltmp29                @   Call between .Ltmp29 and .Ltmp30
	.uleb128 .Ltmp31-.Lfunc_begin3          @     jumps to .Ltmp31
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp30-.Lfunc_begin3          @ >> Call Site 13 <<
	.uleb128 .Ltmp41-.Ltmp30                @   Call between .Ltmp30 and .Ltmp41
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp41-.Lfunc_begin3          @ >> Call Site 14 <<
	.uleb128 .Ltmp42-.Ltmp41                @   Call between .Ltmp41 and .Ltmp42
	.uleb128 .Ltmp43-.Lfunc_begin3          @     jumps to .Ltmp43
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp35-.Lfunc_begin3          @ >> Call Site 15 <<
	.uleb128 .Ltmp36-.Ltmp35                @   Call between .Ltmp35 and .Ltmp36
	.uleb128 .Ltmp37-.Lfunc_begin3          @     jumps to .Ltmp37
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp38-.Lfunc_begin3          @ >> Call Site 16 <<
	.uleb128 .Ltmp39-.Ltmp38                @   Call between .Ltmp38 and .Ltmp39
	.uleb128 .Ltmp40-.Lfunc_begin3          @     jumps to .Ltmp40
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp32-.Lfunc_begin3          @ >> Call Site 17 <<
	.uleb128 .Ltmp33-.Ltmp32                @   Call between .Ltmp32 and .Ltmp33
	.uleb128 .Ltmp34-.Lfunc_begin3          @     jumps to .Ltmp34
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp33-.Lfunc_begin3          @ >> Call Site 18 <<
	.uleb128 .Lfunc_end7-.Ltmp33            @   Call between .Ltmp33 and .Lfunc_end7
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end3:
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
	.p2align	2                               @ -- Begin function _ZL5stopsPKcPK4stati
	.type	_ZL5stopsPKcPK4stati,%function
	.code	32                              @ @_ZL5stopsPKcPK4stati
_ZL5stopsPKcPK4stati:
	.fnstart
@ %bb.0:
	mov	r0, #0
	cmp	r2, #0
	movweq	r0, #42
	bx	lr
.Lfunc_end8:
	.size	_ZL5stopsPKcPK4stati, .Lfunc_end8-_ZL5stopsPKcPK4stati
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL7convertPKcS0_S0_jj
	.type	_ZL7convertPKcS0_S0_jj,%function
	.code	32                              @ @_ZL7convertPKcS0_S0_jj
_ZL7convertPKcS0_S0_jj:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#120
	sub	sp, sp, #120
	mov	r5, r2
	mov	r6, r1
	mov	r7, r0
	str	r3, [sp, #116]
	bl	iconv_open
	mov	r4, r0
	ldr	r0, .LCPI9_0
	mov	r1, r6
	mov	r2, r7
.LPC9_0:
	add	r0, pc, r0
	bl	printf
	cmn	r4, #1
	beq	.LBB9_8
@ %bb.1:
	add	r0, sp, #144
	add	r1, sp, #12
	add	r2, sp, #116
	add	r3, sp, #8
	add	r7, sp, #16
	str	r5, [sp, #12]
	str	r7, [sp, #8]
	str	r0, [sp]
	mov	r0, r4
	bl	iconv
	ldr	r6, .LCPI9_1
	mov	r5, r0
	cmn	r0, #1
.LPC9_1:
	add	r6, pc, r6
	bne	.LBB9_4
@ %bb.2:
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.LBB9_4
@ %bb.3:
	bl	strerror
	mov	r6, r0
.LBB9_4:
	ldr	r3, [sp, #116]
	mov	r1, r5
	ldr	r0, .LCPI9_2
	mov	r2, r6
.LPC9_2:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #8]
	cmp	r7, r0
	bhs	.LBB9_7
@ %bb.5:
	ldr	r5, .LCPI9_3
.LPC9_3:
	add	r5, pc, r5
.LBB9_6:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r1, [r7], #1
	mov	r0, r5
	bl	printf
	ldr	r0, [sp, #8]
	cmp	r7, r0
	blo	.LBB9_6
.LBB9_7:
	mov	r0, #10
	bl	putchar
	mov	r0, r4
	bl	iconv_close
	add	sp, sp, #120
	pop	{r4, r5, r6, r7, r11, pc}
.LBB9_8:
	bl	__errno_location
	ldr	r0, [r0]
	bl	strerror
	mov	r1, r0
	ldr	r0, .LCPI9_4
.LPC9_4:
	add	r0, pc, r0
	add	sp, sp, #120
	pop	{r4, r5, r6, r7, r11, lr}
	b	printf
	.p2align	2
@ %bb.9:
.LCPI9_0:
	.long	.L.str.109-(.LPC9_0+8)
.LCPI9_1:
	.long	.L.str.112-(.LPC9_1+8)
.LCPI9_2:
	.long	.L.str.111-(.LPC9_2+8)
.LCPI9_3:
	.long	.L.str.113-(.LPC9_3+8)
.LCPI9_4:
	.long	.L.str.110-(.LPC9_4+8)
.Lfunc_end9:
	.size	_ZL7convertPKcS0_S0_jj, .Lfunc_end9-_ZL7convertPKcS0_S0_jj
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
	ble	.LBB10_19
@ %bb.1:
	rsb	r6, r4, #0
	mov	r10, r1
	mov	r5, r2
	add	r1, r4, #24
	stmib	sp, {r1, r6}                    @ 8-byte Folded Spill
	b	.LBB10_3
.LBB10_2:                               @   in Loop: Header=BB10_3 Depth=1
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
	ble	.LBB10_19
.LBB10_3:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB10_5 Depth 2
                                        @       Child Loop BB10_8 Depth 3
                                        @       Child Loop BB10_13 Depth 3
	cmp	r5, #0
	beq	.LBB10_17
@ %bb.4:                                @   in Loop: Header=BB10_3 Depth=1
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
.LBB10_5:                               @   Parent Loop BB10_3 Depth=1
                                        @ =>  This Loop Header: Depth=2
                                        @       Child Loop BB10_8 Depth 3
                                        @       Child Loop BB10_13 Depth 3
	ldr	r11, [r4, #4]
	sub	r7, r8, #24
	b	.LBB10_8
.LBB10_6:                               @   in Loop: Header=BB10_8 Depth=3
	sub	r0, r6, r11
.LBB10_7:                               @   in Loop: Header=BB10_8 Depth=3
	add	r7, r7, #24
	add	r8, r8, #24
	cmp	r0, #0
	bpl	.LBB10_10
.LBB10_8:                               @   Parent Loop BB10_3 Depth=1
                                        @     Parent Loop BB10_5 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	ldr	r6, [r8, #4]
	cmp	r11, r6
	mov	r2, r6
	movlo	r2, r11
	cmp	r2, #0
	beq	.LBB10_6
@ %bb.9:                                @   in Loop: Header=BB10_8 Depth=3
	ldr	r0, [r8]
	ldr	r1, [r4]
	bl	memcmp
	cmp	r0, #0
	subeq	r0, r6, r11
	b	.LBB10_7
.LBB10_10:                              @   in Loop: Header=BB10_5 Depth=2
	sub	r6, r8, #24
	b	.LBB10_13
.LBB10_11:                              @   in Loop: Header=BB10_13 Depth=3
	sub	r0, r11, r9
.LBB10_12:                              @   in Loop: Header=BB10_13 Depth=3
	sub	r5, r5, #24
	cmp	r0, #0
	bpl	.LBB10_15
.LBB10_13:                              @   Parent Loop BB10_3 Depth=1
                                        @     Parent Loop BB10_5 Depth=2
                                        @ =>    This Inner Loop Header: Depth=3
	ldr	r9, [r5, #-20]
	mov	r2, r11
	cmp	r9, r11
	movlo	r2, r9
	cmp	r2, #0
	beq	.LBB10_11
@ %bb.14:                               @   in Loop: Header=BB10_13 Depth=3
	ldr	r0, [r4]
	ldr	r1, [r5, #-24]
	bl	memcmp
	cmp	r0, #0
	subeq	r0, r11, r9
	b	.LBB10_12
.LBB10_15:                              @   in Loop: Header=BB10_5 Depth=2
	cmp	r6, r5
	bhs	.LBB10_2
@ %bb.16:                               @   in Loop: Header=BB10_5 Depth=2
	mov	r0, r6
	mov	r1, r5
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	b	.LBB10_5
.LBB10_17:
	add	r2, sp, #19
	mov	r0, r4
	mov	r1, r10
	bl	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
	add	r5, sp, #18
.LBB10_18:                              @ =>This Inner Loop Header: Depth=1
	sub	r10, r10, #24
	mov	r0, r4
	mov	r3, r5
	mov	r1, r10
	mov	r2, r10
	bl	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
	add	r0, r6, r10
	cmp	r0, #24
	bgt	.LBB10_18
.LBB10_19:
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.Lfunc_end10:
	.size	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_, .Lfunc_end10-_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
	.fnend
                                        @ -- End function
	.section	.text._ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,"axG",%progbits,_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,comdat
	.weak	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_ @ -- Begin function _ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
	.p2align	2
	.type	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,%function
	.code	32                              @ @_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_:
.Lfunc_begin4:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#60
	sub	sp, sp, #60
	mov	r8, r0
	sub	r0, r1, r0
	cmp	r0, #48
	bge	.LBB11_2
.LBB11_1:
	add	sp, sp, #60
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB11_2:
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
	b	.LBB11_4
.LBB11_3:                               @   in Loop: Header=BB11_4 Depth=1
	sub	r7, r7, #1
	sub	r4, r4, #24
	cmn	r7, #1
	beq	.LBB11_1
.LBB11_4:                               @ =>This Inner Loop Header: Depth=1
	str	r5, [sp, #32]
	add	r10, r4, #4
	ldr	r1, [r4, #-4]
	cmp	r10, r1
	beq	.LBB11_6
@ %bb.5:                                @   in Loop: Header=BB11_4 Depth=1
	str	r1, [sp, #32]
	ldr	r0, [r4, #4]
	str	r0, [sp, #40]
	ldr	r9, [r4]
	b	.LBB11_7
.LBB11_6:                               @   in Loop: Header=BB11_4 Depth=1
	ldr	r9, [r4]
	mov	r0, r5
	add	r2, r9, #1
	bl	memcpy
	mov	r1, r5
.LBB11_7:                               @   in Loop: Header=BB11_4 Depth=1
	cmp	r1, r5
	strb	r11, [r4, #4]
	strd	r10, r11, [r4, #-4]
	str	r6, [sp, #8]
	beq	.LBB11_9
@ %bb.8:                                @   in Loop: Header=BB11_4 Depth=1
	ldr	r0, [sp, #40]
	str	r1, [sp, #8]
	str	r0, [sp, #16]
	b	.LBB11_10
.LBB11_9:                               @   in Loop: Header=BB11_4 Depth=1
	add	r2, r9, #1
	mov	r0, r6
	mov	r1, r5
	bl	memcpy
.LBB11_10:                              @   in Loop: Header=BB11_4 Depth=1
	strb	r11, [sp, #40]
	str	r11, [sp, #36]
	str	r5, [sp, #32]
	str	r9, [sp, #12]
.Ltmp44:
	ldr	r2, [sp, #4]                    @ 4-byte Reload
	add	r3, sp, #8
	mov	r0, r8
	mov	r1, r7
	bl	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
.Ltmp45:
@ %bb.11:                               @   in Loop: Header=BB11_4 Depth=1
	ldr	r0, [sp, #8]
	cmp	r0, r6
	beq	.LBB11_13
@ %bb.12:                               @   in Loop: Header=BB11_4 Depth=1
	bl	_ZdlPv
.LBB11_13:                              @   in Loop: Header=BB11_4 Depth=1
	ldr	r0, [sp, #32]
	cmp	r0, r5
	beq	.LBB11_3
@ %bb.14:                               @   in Loop: Header=BB11_4 Depth=1
	bl	_ZdlPv
	b	.LBB11_3
.LBB11_15:
.Ltmp46:
	ldr	r0, [sp, #8]
	cmp	r0, r6
	beq	.LBB11_17
@ %bb.16:
	bl	_ZdlPv
.LBB11_17:
	ldr	r0, [sp, #32]
	cmp	r0, r5
	beq	.LBB11_19
@ %bb.18:
	bl	_ZdlPv
.LBB11_19:
	bl	__cxa_end_cleanup
.Lfunc_end11:
	.size	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_, .Lfunc_end11-_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table11:
.Lexception4:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.uleb128 .Lfunc_begin4-.Lfunc_begin4    @ >> Call Site 1 <<
	.uleb128 .Ltmp44-.Lfunc_begin4          @   Call between .Lfunc_begin4 and .Ltmp44
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp44-.Lfunc_begin4          @ >> Call Site 2 <<
	.uleb128 .Ltmp45-.Ltmp44                @   Call between .Ltmp44 and .Ltmp45
	.uleb128 .Ltmp46-.Lfunc_begin4          @     jumps to .Ltmp46
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp45-.Lfunc_begin4          @ >> Call Site 3 <<
	.uleb128 .Lfunc_end11-.Ltmp45           @   Call between .Ltmp45 and .Lfunc_end11
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end4:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,"axG",%progbits,_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,comdat
	.weak	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_ @ -- Begin function _ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
	.p2align	2
	.type	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,%function
	.code	32                              @ @_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_:
.Lfunc_begin5:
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
	beq	.LBB12_2
@ %bb.1:
	ldr	r0, [r7, #8]
	str	r0, [sp, #32]
	ldr	r4, [r7, #4]
	str	r1, [sp, #24]
	b	.LBB12_3
.LBB12_2:
	ldr	r4, [r7, #4]
	mov	r0, r9
	add	r2, r4, #1
	bl	memcpy
.LBB12_3:
	mov	r0, #0
	str	r4, [sp, #28]
	strb	r0, [r7, #8]
	str	r0, [r7, #4]
	mov	r0, r5
	str	r6, [r7]
	ldr	r1, [r0], #8
	cmp	r1, r0
	beq	.LBB12_5
@ %bb.4:
	str	r1, [r7]
	ldr	r1, [r5, #4]
	str	r1, [r7, #4]
	ldr	r1, [r5, #8]
	str	r1, [r7, #8]
	str	r0, [r5]
	b	.LBB12_11
.LBB12_5:
	cmp	r5, r7
	beq	.LBB12_20
@ %bb.6:
	ldr	r2, [r5, #4]
	cmp	r2, #0
	beq	.LBB12_10
@ %bb.7:
	cmp	r2, #1
	bne	.LBB12_9
@ %bb.8:
	ldrb	r0, [r1]
	strb	r0, [r6]
	b	.LBB12_10
.LBB12_9:
	mov	r0, r6
	bl	memcpy
.LBB12_10:
	ldr	r0, [r5, #4]
	mov	r1, #0
	str	r0, [r7, #4]
	strb	r1, [r6, r0]
	ldr	r0, [r5]
.LBB12_11:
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
	beq	.LBB12_13
@ %bb.12:
	ldr	r4, [sp, #28]
	str	r0, [sp]
	ldr	r0, [sp, #32]
	str	r0, [sp, #8]
	b	.LBB12_14
.LBB12_13:
	ldr	r4, [sp, #28]
	mov	r0, r6
	mov	r1, r9
	add	r2, r4, #1
	bl	memcpy
.LBB12_14:
	mov	r0, #0
	str	r9, [sp, #24]
	strb	r0, [sp, #32]
	str	r0, [sp, #28]
	str	r4, [sp, #4]
.Ltmp47:
	mov	r3, sp
	mov	r0, r5
	mov	r1, #0
	mov	r2, r7
	bl	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
.Ltmp48:
@ %bb.15:
	ldr	r0, [sp]
	cmp	r0, r6
	beq	.LBB12_17
@ %bb.16:
	bl	_ZdlPv
.LBB12_17:
	ldr	r0, [sp, #24]
	cmp	r0, r9
	beq	.LBB12_19
@ %bb.18:
	bl	_ZdlPv
.LBB12_19:
	add	sp, sp, #48
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB12_20:
	mov	r0, r1
	b	.LBB12_11
.LBB12_21:
.Ltmp49:
	ldr	r0, [sp]
	cmp	r0, r6
	beq	.LBB12_23
@ %bb.22:
	bl	_ZdlPv
.LBB12_23:
	ldr	r0, [sp, #24]
	cmp	r0, r9
	beq	.LBB12_25
@ %bb.24:
	bl	_ZdlPv
.LBB12_25:
	bl	__cxa_end_cleanup
.Lfunc_end12:
	.size	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_, .Lfunc_end12-_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table12:
.Lexception5:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.uleb128 .Lfunc_begin5-.Lfunc_begin5    @ >> Call Site 1 <<
	.uleb128 .Ltmp47-.Lfunc_begin5          @   Call between .Lfunc_begin5 and .Ltmp47
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp47-.Lfunc_begin5          @ >> Call Site 2 <<
	.uleb128 .Ltmp48-.Ltmp47                @   Call between .Ltmp47 and .Ltmp48
	.uleb128 .Ltmp49-.Lfunc_begin5          @     jumps to .Ltmp49
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp48-.Lfunc_begin5          @ >> Call Site 3 <<
	.uleb128 .Lfunc_end12-.Ltmp48           @   Call between .Ltmp48 and .Lfunc_end12
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end5:
	.p2align	2
	.fnend
                                        @ -- End function
	.section	.text._ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,"axG",%progbits,_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,comdat
	.weak	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_ @ -- Begin function _ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
	.p2align	2
	.type	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,%function
	.code	32                              @ @_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_:
.Lfunc_begin6:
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
	bge	.LBB13_20
@ %bb.1:
	ldr	r8, [sp, #16]                   @ 4-byte Reload
	asr	r0, r0, #1
	mov	r12, #0
	str	r0, [sp, #20]                   @ 4-byte Spill
	b	.LBB13_5
.LBB13_2:                               @   in Loop: Header=BB13_5 Depth=1
	bl	memcpy
	mov	r12, #0
.LBB13_3:                               @   in Loop: Header=BB13_5 Depth=1
	add	r0, r11, r6, lsl #3
	ldr	r1, [r5]
	str	r1, [r0, #4]
	ldr	r0, [r4]
	strb	r12, [r0, r1]
	ldr	r1, [r10]
.LBB13_4:                               @   in Loop: Header=BB13_5 Depth=1
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	str	r12, [r10, #4]
	cmp	r8, r0
	strb	r12, [r1]
	bge	.LBB13_20
.LBB13_5:                               @ =>This Inner Loop Header: Depth=1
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
	beq	.LBB13_7
@ %bb.6:                                @   in Loop: Header=BB13_5 Depth=1
	ldr	r0, [r9, r0, lsl #3]
	ldr	r1, [r9, r1, lsl #3]
	bl	memcmp
	cmp	r0, #0
	mov	r12, #0
	subeq	r0, r5, r6
	b	.LBB13_8
.LBB13_7:                               @   in Loop: Header=BB13_5 Depth=1
	sub	r0, r5, r6
.LBB13_8:                               @   in Loop: Header=BB13_5 Depth=1
	cmp	r0, #0
	add	r6, r7, r7, lsl #1
	movmi	r8, r4
	mov	r4, r9
	add	r0, r8, r8, lsl #1
	add	r10, r11, r0, lsl #3
	ldr	r0, [r4, r6, lsl #3]!
	add	r3, r4, #8
	cmp	r0, r3
	beq	.LBB13_12
@ %bb.9:                                @   in Loop: Header=BB13_5 Depth=1
	ldr	r1, [r10]
	add	r2, r10, #8
	cmp	r1, r2
	beq	.LBB13_14
@ %bb.10:                               @   in Loop: Header=BB13_5 Depth=1
	add	r7, r11, r6, lsl #3
	str	r1, [r4]
	ldr	r6, [r10, #4]
	cmp	r0, #0
	ldr	r1, [r3]
	str	r6, [r7, #4]
	ldr	r7, [r2]
	str	r7, [r3]
	beq	.LBB13_18
@ %bb.11:                               @   in Loop: Header=BB13_5 Depth=1
	str	r0, [r10]
	str	r1, [r2]
	mov	r1, r0
	b	.LBB13_4
.LBB13_12:                              @   in Loop: Header=BB13_5 Depth=1
	ldr	r2, [r10]
	add	r1, r10, #8
	cmp	r2, r1
	beq	.LBB13_14
@ %bb.13:                               @   in Loop: Header=BB13_5 Depth=1
	add	r3, r11, r6, lsl #3
	str	r2, [r4]
	add	r3, r3, #4
	ldr	r2, [r10, #4]
	str	r2, [r3]
	ldr	r2, [r1]
	str	r2, [r0]
	b	.LBB13_19
.LBB13_14:                              @   in Loop: Header=BB13_5 Depth=1
	cmp	r8, r7
	beq	.LBB13_4
@ %bb.15:                               @   in Loop: Header=BB13_5 Depth=1
	mov	r5, r10
	ldr	r2, [r5, #4]!
	cmp	r2, #0
	beq	.LBB13_3
@ %bb.16:                               @   in Loop: Header=BB13_5 Depth=1
	cmp	r2, #1
	bne	.LBB13_2
@ %bb.17:                               @   in Loop: Header=BB13_5 Depth=1
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB13_3
.LBB13_18:                              @   in Loop: Header=BB13_5 Depth=1
	mov	r1, r2
.LBB13_19:                              @   in Loop: Header=BB13_5 Depth=1
	str	r1, [r10]
	b	.LBB13_4
.LBB13_20:
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	tst	r0, #1
	bne	.LBB13_27
@ %bb.21:
	sub	r0, r0, #2
	ldr	r7, [sp, #12]                   @ 4-byte Reload
	asr	r0, r0, #1
	cmp	r8, r0
	bne	.LBB13_26
@ %bb.22:
	mov	r0, #1
	orr	r10, r0, r8, lsl #1
	add	r4, r8, r8, lsl #1
	add	r0, r10, r10, lsl #1
	add	r6, r11, r0, lsl #3
	ldr	r0, [r9, r4, lsl #3]!
	add	r3, r9, #8
	cmp	r0, r3
	beq	.LBB13_28
@ %bb.23:
	ldr	r1, [r6]
	add	r2, r6, #8
	cmp	r1, r2
	beq	.LBB13_30
@ %bb.24:
	add	r5, r11, r4, lsl #3
	str	r1, [r9]
	ldr	r4, [r6, #4]
	cmp	r0, #0
	ldr	r1, [r3]
	str	r4, [r5, #4]
	ldr	r5, [r2]
	str	r5, [r3]
	beq	.LBB13_34
@ %bb.25:
	str	r0, [r6]
	str	r1, [r2]
	mov	r1, r0
	b	.LBB13_38
.LBB13_26:
	mov	r10, r8
	b	.LBB13_39
.LBB13_27:
	mov	r10, r8
	ldr	r7, [sp, #12]                   @ 4-byte Reload
	b	.LBB13_39
.LBB13_28:
	ldr	r2, [r6]
	add	r1, r6, #8
	cmp	r2, r1
	beq	.LBB13_30
@ %bb.29:
	add	r3, r11, r4, lsl #3
	str	r2, [r9]
	add	r3, r3, #4
	ldr	r2, [r6, #4]
	str	r2, [r3]
	ldr	r2, [r1]
	str	r2, [r0]
	b	.LBB13_35
.LBB13_30:
	cmp	r10, r8
	beq	.LBB13_38
@ %bb.31:
	mov	r5, r6
	ldr	r2, [r5, #4]!
	cmp	r2, #0
	beq	.LBB13_37
@ %bb.32:
	cmp	r2, #1
	bne	.LBB13_36
@ %bb.33:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB13_37
.LBB13_34:
	mov	r1, r2
.LBB13_35:
	str	r1, [r6]
	b	.LBB13_38
.LBB13_36:
	bl	memcpy
.LBB13_37:
	add	r0, r11, r4, lsl #3
	ldr	r1, [r5]
	mov	r2, #0
	str	r1, [r0, #4]
	ldr	r0, [r9]
	strb	r2, [r0, r1]
	ldr	r1, [r6]
.LBB13_38:
	mov	r0, #0
	str	r0, [r6, #4]
	strb	r0, [r1]
.LBB13_39:
	mov	r6, r7
	add	r0, sp, #24
	ldr	r1, [r6], #8
	add	r4, r0, #8
	str	r4, [sp, #24]
	cmp	r1, r6
	beq	.LBB13_41
@ %bb.40:
	ldrd	r8, r9, [r7, #4]
	str	r1, [sp, #24]
	str	r9, [sp, #32]
	b	.LBB13_42
.LBB13_41:
	ldr	r8, [r7, #4]
	mov	r0, r4
	add	r2, r8, #1
	bl	memcpy
.LBB13_42:
	mov	r1, #0
	str	r6, [r7]
	strb	r1, [r7, #8]
	str	r1, [r7, #4]
	str	r8, [sp, #28]
.Ltmp50:
	ldr	r2, [sp, #16]                   @ 4-byte Reload
	add	r0, sp, #51
	add	r3, sp, #24
	str	r0, [sp]
	mov	r0, r11
	mov	r1, r10
	bl	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_
.Ltmp51:
@ %bb.43:
	ldr	r0, [sp, #24]
	cmp	r0, r4
	beq	.LBB13_45
@ %bb.44:
	bl	_ZdlPv
.LBB13_45:
	add	sp, sp, #52
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB13_46:
.Ltmp52:
	ldr	r0, [sp, #24]
	cmp	r0, r4
	beq	.LBB13_48
@ %bb.47:
	bl	_ZdlPv
.LBB13_48:
	bl	__cxa_end_cleanup
.Lfunc_end13:
	.size	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_, .Lfunc_end13-_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table13:
.Lexception6:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	255                             @ @TType Encoding = omit
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.uleb128 .Lfunc_begin6-.Lfunc_begin6    @ >> Call Site 1 <<
	.uleb128 .Ltmp50-.Lfunc_begin6          @   Call between .Lfunc_begin6 and .Ltmp50
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp50-.Lfunc_begin6          @ >> Call Site 2 <<
	.uleb128 .Ltmp51-.Ltmp50                @   Call between .Ltmp50 and .Ltmp51
	.uleb128 .Ltmp52-.Lfunc_begin6          @     jumps to .Ltmp52
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp51-.Lfunc_begin6          @ >> Call Site 3 <<
	.uleb128 .Lfunc_end13-.Ltmp51           @   Call between .Ltmp51 and .Lfunc_end13
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end6:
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
.Lfunc_end14:
	.size	__clang_call_terminate, .Lfunc_end14-__clang_call_terminate
	.cantunwind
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
	ble	.LBB15_21
@ %bb.1:
	mov	lr, #0
	b	.LBB15_5
.LBB15_2:                               @   in Loop: Header=BB15_5 Depth=1
	mov	r2, r7
	bl	memcpy
	ldr	r12, [sp, #4]                   @ 4-byte Reload
	mov	lr, #0
	ldr	r3, [sp, #8]                    @ 4-byte Reload
.LBB15_3:                               @   in Loop: Header=BB15_5 Depth=1
	add	r0, r12, r11, lsl #3
	ldr	r1, [r9]
	str	r1, [r0, #4]
	ldr	r0, [r10]
	strb	lr, [r0, r1]
	ldr	r1, [r4]
.LBB15_4:                               @   in Loop: Header=BB15_5 Depth=1
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	str	lr, [r9]
	cmp	r8, r0
	strb	lr, [r1]
	ble	.LBB15_21
.LBB15_5:                               @ =>This Inner Loop Header: Depth=1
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
	beq	.LBB15_7
@ %bb.6:                                @   in Loop: Header=BB15_5 Depth=1
	ldr	r0, [r4]
	ldr	r1, [r3]
	bl	memcmp
	cmp	r0, #0
	mov	lr, #0
	ldr	r12, [sp, #4]                   @ 4-byte Reload
	subeq	r0, r7, r5
	ldr	r3, [sp, #8]                    @ 4-byte Reload
	cmn	r0, #1
	ble	.LBB15_8
	b	.LBB15_20
.LBB15_7:                               @   in Loop: Header=BB15_5 Depth=1
	sub	r0, r7, r5
	cmn	r0, #1
	bgt	.LBB15_20
.LBB15_8:                               @   in Loop: Header=BB15_5 Depth=1
	ldr	r10, [sp, #16]                  @ 4-byte Reload
	add	r11, r6, r6, lsl #1
	ldr	r0, [r10, r11, lsl #3]!
	add	r5, r10, #8
	cmp	r0, r5
	beq	.LBB15_12
@ %bb.9:                                @   in Loop: Header=BB15_5 Depth=1
	ldr	r1, [r4]
	add	r2, r4, #8
	cmp	r1, r2
	beq	.LBB15_14
@ %bb.10:                               @   in Loop: Header=BB15_5 Depth=1
	add	r6, r12, r11, lsl #3
	str	r1, [r10]
	ldr	r1, [r5]
	cmp	r0, #0
	str	r7, [r6, #4]
	ldr	r7, [r2]
	str	r7, [r5]
	beq	.LBB15_18
@ %bb.11:                               @   in Loop: Header=BB15_5 Depth=1
	str	r0, [r4]
	str	r1, [r2]
	mov	r1, r0
	b	.LBB15_4
.LBB15_12:                              @   in Loop: Header=BB15_5 Depth=1
	ldr	r2, [r4]
	add	r1, r4, #8
	cmp	r2, r1
	beq	.LBB15_14
@ %bb.13:                               @   in Loop: Header=BB15_5 Depth=1
	add	r6, r12, r11, lsl #3
	str	r2, [r10]
	add	r6, r6, #4
	ldr	r2, [r1]
	str	r7, [r6]
	str	r2, [r0]
	b	.LBB15_19
.LBB15_14:                              @   in Loop: Header=BB15_5 Depth=1
	cmp	r8, r6
	beq	.LBB15_4
@ %bb.15:                               @   in Loop: Header=BB15_5 Depth=1
	cmp	r7, #0
	beq	.LBB15_3
@ %bb.16:                               @   in Loop: Header=BB15_5 Depth=1
	cmp	r7, #1
	bne	.LBB15_2
@ %bb.17:                               @   in Loop: Header=BB15_5 Depth=1
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB15_3
.LBB15_18:                              @   in Loop: Header=BB15_5 Depth=1
	mov	r1, r2
.LBB15_19:                              @   in Loop: Header=BB15_5 Depth=1
	str	r1, [r4]
	b	.LBB15_4
.LBB15_20:
	mov	r8, r6
.LBB15_21:
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	add	r4, r8, r8, lsl #1
	mov	r2, r3
	ldr	r0, [r1, r4, lsl #3]!
	add	r5, r1, #8
	mov	r6, r1
	cmp	r0, r5
	beq	.LBB15_25
@ %bb.22:
	ldr	r1, [r2], #8
	cmp	r1, r2
	beq	.LBB15_29
@ %bb.23:
	add	r7, r12, r4, lsl #3
	str	r1, [r6]
	ldr	r1, [r5]
	cmp	r0, #0
	ldr	r6, [r3, #4]
	str	r6, [r7, #4]
	ldr	r7, [r3, #8]
	str	r7, [r5]
	beq	.LBB15_27
@ %bb.24:
	str	r1, [r3, #8]
	mov	r2, r0
	str	r0, [r3]
	b	.LBB15_35
.LBB15_25:
	ldr	r1, [r2], #8
	cmp	r1, r2
	beq	.LBB15_28
@ %bb.26:
	add	r7, r12, r4, lsl #3
	str	r1, [r6]
	add	r7, r7, #4
	ldr	r1, [r3, #4]
	str	r1, [r7]
	ldr	r1, [r3, #8]
	str	r1, [r0]
.LBB15_27:
	str	r2, [r3]
	b	.LBB15_35
.LBB15_28:
	mov	r1, r2
.LBB15_29:
	cmp	r6, r3
	beq	.LBB15_36
@ %bb.30:
	ldr	r2, [r3, #4]
	cmp	r2, #0
	beq	.LBB15_34
@ %bb.31:
	cmp	r2, #1
	bne	.LBB15_33
@ %bb.32:
	ldrb	r1, [r1]
	strb	r1, [r0]
	b	.LBB15_34
.LBB15_33:
	bl	memcpy
	ldr	r12, [sp, #4]                   @ 4-byte Reload
	ldr	r3, [sp, #8]                    @ 4-byte Reload
.LBB15_34:
	add	r0, r12, r4, lsl #3
	ldr	r1, [r3, #4]
	mov	r2, #0
	str	r1, [r0, #4]
	ldr	r0, [r6]
	strb	r2, [r0, r1]
	ldr	r2, [r3]
.LBB15_35:
	mov	r0, #0
	str	r0, [r3, #4]
	strb	r0, [r2]
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB15_36:
	mov	r2, r1
	b	.LBB15_35
.Lfunc_end15:
	.size	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_, .Lfunc_end15-_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_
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
	beq	.LBB16_2
@ %bb.1:
	ldr	r0, [r7]
	ldr	r1, [r10]
	bl	memcmp
	cmp	r0, #0
	subeq	r0, r6, r5
	b	.LBB16_3
.LBB16_2:
	sub	r0, r6, r5
.LBB16_3:
	ldr	r4, [r9, #4]
	cmn	r0, #1
	ble	.LBB16_6
@ %bb.4:
	cmp	r4, r6
	mov	r2, r6
	movlo	r2, r4
	cmp	r2, #0
	beq	.LBB16_8
@ %bb.5:
	ldr	r0, [r7]
	ldr	r1, [r9]
	bl	memcmp
	cmp	r0, #0
	subeq	r0, r6, r4
	cmn	r0, #1
	bgt	.LBB16_9
	b	.LBB16_15
.LBB16_6:
	cmp	r4, r5
	mov	r2, r5
	movlo	r2, r4
	cmp	r2, #0
	beq	.LBB16_12
@ %bb.7:
	ldr	r0, [r10]
	ldr	r1, [r9]
	bl	memcmp
	cmp	r0, #0
	subeq	r0, r5, r4
	cmn	r0, #1
	bgt	.LBB16_13
	b	.LBB16_16
.LBB16_8:
	sub	r0, r6, r4
	cmn	r0, #1
	ble	.LBB16_15
.LBB16_9:
	cmp	r4, r5
	mov	r2, r5
	movlo	r2, r4
	cmp	r2, #0
	beq	.LBB16_11
@ %bb.10:
	ldr	r0, [r10]
	ldr	r1, [r9]
	bl	memcmp
	cmp	r0, #0
	subeq	r0, r5, r4
	cmn	r0, #1
	bgt	.LBB16_16
	b	.LBB16_18
.LBB16_11:
	sub	r0, r5, r4
	cmn	r0, #1
	bgt	.LBB16_16
	b	.LBB16_18
.LBB16_12:
	sub	r0, r5, r4
	cmn	r0, #1
	ble	.LBB16_16
.LBB16_13:
	cmp	r4, r6
	mov	r2, r6
	movlo	r2, r4
	cmp	r2, #0
	beq	.LBB16_17
@ %bb.14:
	ldr	r0, [r7]
	ldr	r1, [r9]
	bl	memcmp
	cmp	r0, #0
	subeq	r0, r6, r4
	cmn	r0, #1
	ble	.LBB16_18
.LBB16_15:
	mov	r0, r8
	mov	r1, r7
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
.LBB16_16:
	mov	r0, r8
	mov	r1, r10
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
.LBB16_17:
	sub	r0, r6, r4
	cmn	r0, #1
	bgt	.LBB16_15
.LBB16_18:
	mov	r0, r8
	mov	r1, r9
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
.Lfunc_end16:
	.size	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_, .Lfunc_end16-_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_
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
	bne	.LBB17_2
.LBB17_1:
	add	sp, sp, #52
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB17_2:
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
	b	.LBB17_5
.LBB17_3:                               @   in Loop: Header=BB17_5 Depth=1
	mov	r0, r1
	mov	r4, r1
	bl	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
.LBB17_4:                               @   in Loop: Header=BB17_5 Depth=1
	add	r0, r4, #24
	add	r8, r8, #24
	add	r6, r6, #24
	cmp	r0, r10
	beq	.LBB17_1
.LBB17_5:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB17_16 Depth 2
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
	beq	.LBB17_7
@ %bb.6:                                @   in Loop: Header=BB17_5 Depth=1
	ldr	r0, [r1]
	mov	r11, r1
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	ldr	r1, [r1]
	bl	memcmp
	cmp	r0, #0
	mov	r1, r11
	subeq	r0, r7, r5
	cmn	r0, #1
	bgt	.LBB17_3
	b	.LBB17_8
.LBB17_7:                               @   in Loop: Header=BB17_5 Depth=1
	sub	r0, r7, r5
	cmn	r0, #1
	bgt	.LBB17_3
.LBB17_8:                               @   in Loop: Header=BB17_5 Depth=1
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	add	r5, r4, #32
	str	r0, [sp, #24]
	str	r1, [sp, #16]                   @ 4-byte Spill
	ldr	r1, [r1]
	cmp	r1, r5
	beq	.LBB17_10
@ %bb.9:                                @   in Loop: Header=BB17_5 Depth=1
	ldr	r0, [r5]
	str	r1, [sp, #24]
	str	r0, [sp, #32]
	b	.LBB17_11
.LBB17_10:                              @   in Loop: Header=BB17_5 Depth=1
	add	r2, r7, #1
	bl	memcpy
	ldr	r7, [r4, #28]
.LBB17_11:                              @   in Loop: Header=BB17_5 Depth=1
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	str	r9, [r4, #28]
	str	r7, [sp, #28]
	str	r5, [r0], -r1
	cmp	r0, #1
	strb	r9, [r4, #32]
	blt	.LBB17_27
@ %bb.12:                               @   in Loop: Header=BB17_5 Depth=1
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	mov	r0, #1
	ldr	r7, [sp, #16]                   @ 4-byte Reload
	mov	r11, r8
	add	r10, r0, r1, lsr #4
	b	.LBB17_16
.LBB17_13:                              @   in Loop: Header=BB17_16 Depth=2
	ldrb	r1, [r1]
	strb	r1, [r0]
.LBB17_14:                              @   in Loop: Header=BB17_16 Depth=2
	ldr	r0, [r4, #-28]
	ldr	r1, [r4, #-8]
	str	r0, [r4, #-4]
	strb	r9, [r1, r0]
	ldr	r1, [r4, #-32]
.LBB17_15:                              @   in Loop: Header=BB17_16 Depth=2
	sub	r10, r10, #1
	sub	r7, r7, #24
	cmp	r10, #1
	str	r9, [r4, #-28]
	strb	r9, [r1]
	ble	.LBB17_27
.LBB17_16:                              @   Parent Loop BB17_5 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldr	r0, [r11, #-8]
	mov	r4, r11
	cmp	r11, r0
	sub	r11, r11, #24
	beq	.LBB17_20
@ %bb.17:                               @   in Loop: Header=BB17_16 Depth=2
	ldr	r1, [r4, #-32]
	cmp	r11, r1
	beq	.LBB17_22
@ %bb.18:                               @   in Loop: Header=BB17_16 Depth=2
	str	r1, [r4, #-8]
	cmp	r0, #0
	ldr	r1, [r4]
	ldrd	r2, r3, [r4, #-28]
	stmda	r4, {r2, r3}
	beq	.LBB17_25
@ %bb.19:                               @   in Loop: Header=BB17_16 Depth=2
	str	r1, [r4, #-24]
	mov	r1, r0
	str	r0, [r4, #-32]
	b	.LBB17_15
.LBB17_20:                              @   in Loop: Header=BB17_16 Depth=2
	ldr	r2, [r4, #-32]
	sub	r1, r4, #24
	cmp	r1, r2
	beq	.LBB17_22
@ %bb.21:                               @   in Loop: Header=BB17_16 Depth=2
	ldr	r3, [r4, #-28]
	ldr	r5, [r4, #-24]
	strd	r2, r3, [r4, #-8]
	str	r5, [r0]
	b	.LBB17_26
.LBB17_22:                              @   in Loop: Header=BB17_16 Depth=2
	ldr	r2, [r4, #-28]
	cmp	r2, #0
	beq	.LBB17_14
@ %bb.23:                               @   in Loop: Header=BB17_16 Depth=2
	cmp	r2, #1
	beq	.LBB17_13
@ %bb.24:                               @   in Loop: Header=BB17_16 Depth=2
	bl	memcpy
	b	.LBB17_14
.LBB17_25:                              @   in Loop: Header=BB17_16 Depth=2
	sub	r1, r7, #16
.LBB17_26:                              @   in Loop: Header=BB17_16 Depth=2
	str	r1, [r4, #-32]
	b	.LBB17_15
.LBB17_27:                              @   in Loop: Header=BB17_5 Depth=1
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	ldr	r1, [sp]                        @ 4-byte Reload
	ldr	r0, [r0]
	cmp	r0, r1
	beq	.LBB17_31
@ %bb.28:                               @   in Loop: Header=BB17_5 Depth=1
	ldr	r1, [sp, #24]
	ldr	r4, [sp, #8]                    @ 4-byte Reload
	ldr	r2, [sp, #28]
	ldr	r10, [sp, #4]                   @ 4-byte Reload
	cmp	r1, r4
	beq	.LBB17_34
@ %bb.29:                               @   in Loop: Header=BB17_5 Depth=1
	ldr	r3, [sp, #20]                   @ 4-byte Reload
	cmp	r0, #0
	stm	r3, {r1, r2}
	ldr	r1, [r3, #8]
	ldr	r2, [sp, #32]
	str	r2, [r3, #8]
	beq	.LBB17_33
@ %bb.30:                               @   in Loop: Header=BB17_5 Depth=1
	str	r1, [sp, #32]
	mov	r1, r0
	str	r0, [sp, #24]
	b	.LBB17_40
.LBB17_31:                              @   in Loop: Header=BB17_5 Depth=1
	ldr	r1, [sp, #24]
	ldr	r4, [sp, #8]                    @ 4-byte Reload
	ldr	r2, [sp, #28]
	ldr	r10, [sp, #4]                   @ 4-byte Reload
	cmp	r1, r4
	beq	.LBB17_34
@ %bb.32:                               @   in Loop: Header=BB17_5 Depth=1
	ldr	r3, [sp, #20]                   @ 4-byte Reload
	stm	r3, {r1, r2}
	ldr	r0, [sp, #32]
	str	r0, [r3, #8]
.LBB17_33:                              @   in Loop: Header=BB17_5 Depth=1
	str	r4, [sp, #24]
	mov	r1, r4
	b	.LBB17_40
.LBB17_34:                              @   in Loop: Header=BB17_5 Depth=1
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	add	r3, sp, #24
	cmp	r3, r1
	mov	r1, r4
	beq	.LBB17_40
@ %bb.35:                               @   in Loop: Header=BB17_5 Depth=1
	cmp	r2, #0
	beq	.LBB17_39
@ %bb.36:                               @   in Loop: Header=BB17_5 Depth=1
	cmp	r2, #1
	bne	.LBB17_38
@ %bb.37:                               @   in Loop: Header=BB17_5 Depth=1
	ldrb	r1, [sp, #32]
	strb	r1, [r0]
	b	.LBB17_39
.LBB17_38:                              @   in Loop: Header=BB17_5 Depth=1
	mov	r1, r4
	bl	memcpy
.LBB17_39:                              @   in Loop: Header=BB17_5 Depth=1
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	ldr	r0, [sp, #28]
	str	r0, [r1, #4]
	ldr	r1, [r1]
	strb	r9, [r1, r0]
	ldr	r1, [sp, #24]
.LBB17_40:                              @   in Loop: Header=BB17_5 Depth=1
	str	r9, [sp, #28]
	strb	r9, [r1]
	ldr	r0, [sp, #24]
	cmp	r0, r4
	beq	.LBB17_42
@ %bb.41:                               @   in Loop: Header=BB17_5 Depth=1
	bl	_ZdlPv
.LBB17_42:                              @   in Loop: Header=BB17_5 Depth=1
	ldr	r4, [sp, #16]                   @ 4-byte Reload
	b	.LBB17_4
.Lfunc_end17:
	.size	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_, .Lfunc_end17-_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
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
	beq	.LBB18_2
@ %bb.1:
	ldr	r0, [r7, #8]
	str	r0, [sp, #8]
	ldr	r11, [r7, #4]
	str	r1, [sp]
	b	.LBB18_3
.LBB18_2:
	ldr	r11, [r7, #4]
	mov	r0, r9
	add	r2, r11, #1
	bl	memcpy
.LBB18_3:
	mov	r10, #0
	mov	r5, r7
	str	r11, [sp, #4]
	str	r4, [r7]
	str	r10, [r7, #4]
	strb	r10, [r5, #8]!
	b	.LBB18_7
.LBB18_4:                               @   in Loop: Header=BB18_7 Depth=1
	ldrb	r1, [r1]
	strb	r1, [r0]
.LBB18_5:                               @   in Loop: Header=BB18_7 Depth=1
	ldr	r0, [r5, #-28]
	ldr	r1, [r5, #-8]
	str	r0, [r5, #-4]
	strb	r10, [r1, r0]
	ldr	r1, [r5, #-32]
.LBB18_6:                               @   in Loop: Header=BB18_7 Depth=1
	str	r10, [r5, #-28]
	sub	r7, r7, #24
	strb	r10, [r1]
	mov	r5, r4
	ldr	r11, [sp, #4]
.LBB18_7:                               @ =>This Inner Loop Header: Depth=1
	ldr	r6, [r5, #-28]
	mov	r2, r11
	cmp	r6, r11
	movlo	r2, r6
	cmp	r2, #0
	beq	.LBB18_9
@ %bb.8:                                @   in Loop: Header=BB18_7 Depth=1
	ldr	r1, [r5, #-32]
	ldr	r0, [sp]
	bl	memcmp
	mov	r1, r0
	cmp	r0, #0
	subeq	r1, r11, r6
	b	.LBB18_10
.LBB18_9:                               @   in Loop: Header=BB18_7 Depth=1
	sub	r1, r11, r6
.LBB18_10:                              @   in Loop: Header=BB18_7 Depth=1
	ldr	r0, [r5, #-8]
	cmn	r1, #1
	bgt	.LBB18_22
@ %bb.11:                               @   in Loop: Header=BB18_7 Depth=1
	sub	r4, r5, #24
	cmp	r5, r0
	beq	.LBB18_15
@ %bb.12:                               @   in Loop: Header=BB18_7 Depth=1
	ldr	r1, [r5, #-32]
	cmp	r4, r1
	beq	.LBB18_17
@ %bb.13:                               @   in Loop: Header=BB18_7 Depth=1
	stmdb	r5, {r1, r6}
	cmp	r0, #0
	ldr	r1, [r5]
	ldr	r2, [r5, #-24]
	str	r2, [r5]
	beq	.LBB18_20
@ %bb.14:                               @   in Loop: Header=BB18_7 Depth=1
	str	r1, [r5, #-24]
	mov	r1, r0
	str	r0, [r5, #-32]
	b	.LBB18_6
.LBB18_15:                              @   in Loop: Header=BB18_7 Depth=1
	ldr	r2, [r5, #-32]
	sub	r1, r5, #24
	cmp	r1, r2
	beq	.LBB18_17
@ %bb.16:                               @   in Loop: Header=BB18_7 Depth=1
	ldr	r0, [r5, #-24]
	stmdb	r5, {r2, r6}
	str	r0, [r5]
	b	.LBB18_21
.LBB18_17:                              @   in Loop: Header=BB18_7 Depth=1
	cmp	r6, #0
	beq	.LBB18_5
@ %bb.18:                               @   in Loop: Header=BB18_7 Depth=1
	cmp	r6, #1
	beq	.LBB18_4
@ %bb.19:                               @   in Loop: Header=BB18_7 Depth=1
	mov	r2, r6
	bl	memcpy
	b	.LBB18_5
.LBB18_20:                              @   in Loop: Header=BB18_7 Depth=1
	sub	r1, r7, #16
.LBB18_21:                              @   in Loop: Header=BB18_7 Depth=1
	str	r1, [r5, #-32]
	b	.LBB18_6
.LBB18_22:
	cmp	r5, r0
	beq	.LBB18_26
@ %bb.23:
	ldr	r1, [sp]
	cmp	r1, r9
	beq	.LBB18_29
@ %bb.24:
	stmdb	r5, {r1, r11}
	cmp	r0, #0
	ldr	r1, [r5]
	ldr	r2, [sp, #8]
	str	r2, [r5]
	beq	.LBB18_28
@ %bb.25:
	str	r1, [sp, #8]
	mov	r1, r0
	str	r0, [sp]
	b	.LBB18_35
.LBB18_26:
	ldr	r10, [sp]
	cmp	r10, r9
	beq	.LBB18_29
@ %bb.27:
	strd	r10, r11, [r5, #-8]
	ldr	r1, [sp, #8]
	str	r1, [r0]
.LBB18_28:
	str	r9, [sp]
	mov	r1, r9
	b	.LBB18_35
.LBB18_29:
	sub	r1, r5, #8
	cmp	r1, r8
	mov	r1, r9
	beq	.LBB18_35
@ %bb.30:
	cmp	r11, #0
	beq	.LBB18_34
@ %bb.31:
	cmp	r11, #1
	bne	.LBB18_33
@ %bb.32:
	ldrb	r1, [sp, #8]
	strb	r1, [r0]
	b	.LBB18_34
.LBB18_33:
	mov	r1, r9
	mov	r2, r11
	bl	memcpy
.LBB18_34:
	ldr	r0, [sp, #4]
	mov	r2, #0
	ldr	r1, [r5, #-8]
	str	r0, [r5, #-4]
	strb	r2, [r1, r0]
	ldr	r1, [sp]
.LBB18_35:
	mov	r0, #0
	str	r0, [sp, #4]
	strb	r0, [r1]
	ldr	r0, [sp]
	cmp	r0, r9
	beq	.LBB18_37
@ %bb.36:
	bl	_ZdlPv
.LBB18_37:
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.Lfunc_end18:
	.size	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_, .Lfunc_end18-_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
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
	beq	.LBB19_25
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
	beq	.LBB19_3
@ %bb.2:
	add	r0, r3, r3, lsl #1
	lsl	r0, r0, #3
	bl	_Znwj
	mov	r2, r0
	b	.LBB19_4
.LBB19_3:
	mov	r2, #0
.LBB19_4:
	add	r1, r6, r6, lsl #1
	mov	r7, r11
	str	r4, [sp, #8]                    @ 4-byte Spill
	add	r6, r2, r1, lsl #3
	str	r2, [sp, #12]                   @ 4-byte Spill
	add	r0, r6, #8
	str	r0, [r2, r1, lsl #3]
	ldr	r1, [r7], #8
	cmp	r1, r7
	beq	.LBB19_6
@ %bb.5:
	ldrd	r4, r5, [r11, #4]
	str	r1, [r6]
	str	r5, [r0]
	b	.LBB19_7
.LBB19_6:
	ldr	r4, [r11, #4]
	add	r2, r4, #1
	bl	memcpy
.LBB19_7:
	mov	r9, #0
	stm	r11, {r7, r9}
	cmp	r8, r10
	strb	r9, [r11, #8]
	ldr	r11, [sp, #12]                  @ 4-byte Reload
	str	r4, [r6, #4]
	mov	r4, r11
	beq	.LBB19_14
@ %bb.8:
	mov	r4, #0
	b	.LBB19_11
.LBB19_9:                               @   in Loop: Header=BB19_11 Depth=1
	ldr	r5, [r2, #4]
	ldr	r0, [r7]
	str	r1, [r6]
	str	r0, [r6, #8]
.LBB19_10:                              @   in Loop: Header=BB19_11 Depth=1
	mov	r0, r8
	strb	r9, [r7]
	str	r7, [r0, r4]!
	add	r4, r4, #24
	str	r5, [r6, #4]
	str	r9, [r0, #4]
	add	r0, r8, r4
	cmp	r0, r10
	beq	.LBB19_13
.LBB19_11:                              @ =>This Inner Loop Header: Depth=1
	mov	r2, r8
	add	r6, r11, r4
	ldr	r1, [r2, r4]!
	add	r0, r6, #8
	add	r7, r2, #8
	add	r2, r8, r4
	cmp	r7, r1
	str	r0, [r11, r4]
	bne	.LBB19_9
@ %bb.12:                               @   in Loop: Header=BB19_11 Depth=1
	ldr	r5, [r2, #4]
	add	r2, r5, #1
	bl	memcpy
	b	.LBB19_10
.LBB19_13:
	add	r4, r11, r4
.LBB19_14:
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	cmp	r0, r10
	beq	.LBB19_21
@ %bb.15:
	mov	r9, #0
	mov	r7, #0
	b	.LBB19_18
.LBB19_16:                              @   in Loop: Header=BB19_18 Depth=1
	ldr	r5, [r2, #4]
	ldr	r0, [r11]
	str	r1, [r6, #24]
	str	r0, [r6, #32]
.LBB19_17:                              @   in Loop: Header=BB19_18 Depth=1
	mov	r0, r10
	str	r11, [r0, r7]!
	add	r7, r7, #24
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	str	r9, [r0, #4]
	add	r0, r10, r7
	cmp	r0, r1
	str	r5, [r6, #28]
	strb	r9, [r11]
	beq	.LBB19_20
.LBB19_18:                              @ =>This Inner Loop Header: Depth=1
	mov	r2, r10
	add	r6, r4, r7
	ldr	r1, [r2, r7]!
	add	r0, r6, #32
	add	r11, r2, #8
	add	r2, r10, r7
	cmp	r11, r1
	str	r0, [r6, #24]
	bne	.LBB19_16
@ %bb.19:                               @   in Loop: Header=BB19_18 Depth=1
	ldr	r5, [r2, #4]
	add	r2, r5, #1
	bl	memcpy
	b	.LBB19_17
.LBB19_20:
	add	r0, r4, r7
	ldr	r11, [sp, #12]                  @ 4-byte Reload
	add	r4, r0, #24
	b	.LBB19_22
.LBB19_21:
	add	r4, r4, #24
.LBB19_22:
	ldr	r5, [sp, #4]                    @ 4-byte Reload
	cmp	r8, #0
	beq	.LBB19_24
@ %bb.23:
	mov	r0, r8
	bl	_ZdlPv
.LBB19_24:
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	add	r0, r5, r5, lsl #1
	add	r0, r11, r0, lsl #3
	str	r11, [r1]
	str	r4, [r1, #4]
	str	r0, [r1, #8]
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB19_25:
	ldr	r0, .LCPI19_0
.LPC19_0:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
	.p2align	2
@ %bb.26:
.LCPI19_0:
	.long	.L.str.102-(.LPC19_0+8)
.Lfunc_end19:
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_, .Lfunc_end19-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW
	.type	_ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW,%function
	.code	32                              @ @"_ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW"
_ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW:
	.fnstart
@ %bb.0:
	b	remove
.Lfunc_end20:
	.size	_ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW, .Lfunc_end20-_ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW
	.cantunwind
	.fnend
                                        @ -- End function
	.section	.text.startup,"ax",%progbits
	.p2align	2                               @ -- Begin function _GLOBAL__sub_I_patterns.cpp
	.type	_GLOBAL__sub_I_patterns.cpp,%function
	.code	32                              @ @_GLOBAL__sub_I_patterns.cpp
_GLOBAL__sub_I_patterns.cpp:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	ldr	r1, .LCPI21_0
	mov	r5, #0
.LPC21_0:
	add	r1, pc, r1
	str	r5, [r1]
	str	r5, [r1, #4]
	str	r5, [r1, #8]
	ldr	r0, .LCPI21_1
	ldr	r4, .LCPI21_2
.LPC21_1:
	add	r0, pc, r0
.LPC21_2:
	add	r4, pc, r4
	mov	r2, r4
	bl	__cxa_atexit
	ldr	r1, .LCPI21_3
	mov	r2, r4
.LPC21_3:
	add	r1, pc, r1
	mov	r0, r1
	strb	r5, [r0, #8]!
	stm	r1, {r0, r5}
	ldr	r0, .LCPI21_4
.LPC21_4:
	ldr	r0, [pc, r0]
	pop	{r4, r5, r11, lr}
	b	__cxa_atexit
	.p2align	2
@ %bb.1:
.LCPI21_0:
	.long	_ZL4seenB5cxx11-(.LPC21_0+8)
.LCPI21_1:
	.long	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev-(.LPC21_1+8)
.LCPI21_2:
	.long	__dso_handle-(.LPC21_2+8)
.LCPI21_3:
	.long	_ZL3topB5cxx11-(.LPC21_3+8)
.LCPI21_4:
.Ltmp54:
	.long	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(GOT_PREL)-((.LPC21_4+8)-.Ltmp54)
.Lfunc_end21:
	.size	_GLOBAL__sub_I_patterns.cpp, .Lfunc_end21-_GLOBAL__sub_I_patterns.cpp
	.fnend
                                        @ -- End function
	.type	_ZL4seenB5cxx11,%object         @ @_ZL4seenB5cxx11
	.local	_ZL4seenB5cxx11
	.comm	_ZL4seenB5cxx11,12,4
	.hidden	__dso_handle
	.type	_ZL3topB5cxx11,%object          @ @_ZL3topB5cxx11
	.local	_ZL3topB5cxx11
	.comm	_ZL3topB5cxx11,24,4
	.type	.L__const.main.folder,%object   @ @__const.main.folder
	.section	.rodata.str1.8,"aMS",%progbits,1
	.p2align	3, 0x0
.L__const.main.folder:
	.asciz	"/tmp/lasm-patternsXXXXXX"
	.size	.L__const.main.folder, 25

	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"a"
	.size	.L.str, 2

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"a/x"
	.size	.L.str.2, 4

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"a/x/y"
	.size	.L.str.3, 6

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"b"
	.size	.L.str.4, 2

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	".hid"
	.size	.L.str.5, 5

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"a/f1"
	.size	.L.str.6, 5

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"a/f2.c"
	.size	.L.str.7, 7

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"a/x/f1"
	.size	.L.str.8, 7

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"a/x/y/z"
	.size	.L.str.9, 8

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"b/f1"
	.size	.L.str.10, 5

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	".dot"
	.size	.L.str.11, 5

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"c.c"
	.size	.L.str.12, 4

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"d.c"
	.size	.L.str.13, 4

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"q s"
	.size	.L.str.14, 4

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"[x]"
	.size	.L.str.15, 4

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"la"
	.size	.L.str.17, 3

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"nowhere"
	.size	.L.str.18, 8

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"dang"
	.size	.L.str.19, 5

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"w"
	.size	.L.str.20, 2

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"int main;\n"
	.size	.L.str.21, 11

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"*"
	.size	.L.str.22, 2

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	".*"
	.size	.L.str.23, 3

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"*/f?"
	.size	.L.str.24, 5

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"*/*/"
	.size	.L.str.25, 5

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"[a-c]*.c"
	.size	.L.str.26, 9

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"{d,c}.c"
	.size	.L.str.27, 8

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"{a,b}/{f1,x/*}"
	.size	.L.str.28, 15

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"none*"
	.size	.L.str.29, 6

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"none"
	.size	.L.str.30, 5

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"\\[x\\]"
	.size	.L.str.31, 6

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"./a/../b/*"
	.size	.L.str.32, 11

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"HOME"
	.size	.L.str.33, 5

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"/tmp/home"
	.size	.L.str.34, 10

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"~/nothing"
	.size	.L.str.35, 10

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"*.c"
	.size	.L.str.36, 4

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"b/*"
	.size	.L.str.37, 4

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"append %d %d %s %s\n"
	.size	.L.str.38, 20

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	"X"
	.size	.L.str.39, 2

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"one two"
	.size	.L.str.40, 8

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"NO"
	.size	.L.str.41, 3

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"a 'b c' \"$X\" $X"
	.size	.L.str.42, 16

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"*.c \"*.c\""
	.size	.L.str.43, 10

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"~/bin ${NO:-other} ${X%% *} ${#X} $((2 * (3 + 4)))"
	.size	.L.str.44, 51

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"$(echo from; echo shell) `echo old`"
	.size	.L.str.45, 36

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	"$(echo no)"
	.size	.L.str.46, 11

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	"$NO"
	.size	.L.str.47, 4

	.type	.L.str.48,%object               @ @.str.48
.L.str.48:
	.asciz	"a | b"
	.size	.L.str.48, 6

	.type	.L.str.49,%object               @ @.str.49
.L.str.49:
	.asciz	"'open"
	.size	.L.str.49, 6

	.type	.L.str.50,%object               @ @.str.50
.L.str.50:
	.zero	1
	.size	.L.str.50, 1

	.type	.L.str.51,%object               @ @.str.51
.L.str.51:
	.asciz	"../.."
	.size	.L.str.51, 6

	.type	.L.str.52,%object               @ @.str.52
.L.str.52:
	.asciz	"a/x/up"
	.size	.L.str.52, 7

	.type	.L.str.53,%object               @ @.str.53
.L.str.53:
	.asciz	"nftw"
	.size	.L.str.53, 5

	.type	.L.str.54,%object               @ @.str.54
.L.str.54:
	.asciz	"depth"
	.size	.L.str.54, 6

	.type	.L.str.55,%object               @ @.str.55
.L.str.55:
	.asciz	"./a/"
	.size	.L.str.55, 5

	.type	.L.str.56,%object               @ @.str.56
.L.str.56:
	.asciz	"moves"
	.size	.L.str.56, 6

	.type	.L.str.57,%object               @ @.str.57
.L.str.57:
	.asciz	"follows"
	.size	.L.str.57, 8

	.type	.L.str.58,%object               @ @.str.58
.L.str.58:
	.asciz	"skips"
	.size	.L.str.58, 6

	.type	.L.str.59,%object               @ @.str.59
.L.str.59:
	.asciz	"ftw"
	.size	.L.str.59, 4

	.type	.L.str.60,%object               @ @.str.60
.L.str.60:
	.asciz	"through links"
	.size	.L.str.60, 14

	.type	.L.str.61,%object               @ @.str.61
.L.str.61:
	.asciz	"stops"
	.size	.L.str.61, 6

	.type	.L.str.62,%object               @ @.str.62
.L.str.62:
	.asciz	"missing"
	.size	.L.str.62, 8

	.type	.L.str.63,%object               @ @.str.63
.L.str.63:
	.asciz	"nothing"
	.size	.L.str.63, 8

	.type	.L.str.64,%object               @ @.str.64
.L.str.64:
	.asciz	"/"
	.size	.L.str.64, 2

	.type	.L.str.65,%object               @ @.str.65
.L.str.65:
	.asciz	"%d\n"
	.size	.L.str.65, 4

	.type	.L.str.66,%object               @ @.str.66
.L.str.66:
	.asciz	"removed %d\n"
	.size	.L.str.66, 12

	.type	.L.str.67,%object               @ @.str.67
.L.str.67:
	.asciz	"UTF-8"
	.size	.L.str.67, 6

	.type	.L.str.68,%object               @ @.str.68
.L.str.68:
	.asciz	"ISO-8859-1"
	.size	.L.str.68, 11

	.type	.L.str.69,%object               @ @.str.69
.L.str.69:
	.asciz	"caf\351"
	.size	.L.str.69, 5

	.type	.L.str.70,%object               @ @.str.70
.L.str.70:
	.asciz	"latin1"
	.size	.L.str.70, 7

	.type	.L.str.71,%object               @ @.str.71
.L.str.71:
	.asciz	"caf\303\251"
	.size	.L.str.71, 6

	.type	.L.str.72,%object               @ @.str.72
.L.str.72:
	.asciz	"UTF-16"
	.size	.L.str.72, 7

	.type	.L.str.73,%object               @ @.str.73
.L.str.73:
	.asciz	"a\360\237\230\200"
	.size	.L.str.73, 6

	.type	.L.str.74,%object               @ @.str.74
	.section	.rodata,"a",%progbits
.L.str.74:
	.asciz	"\376\377\000a\330=\336\000"
	.size	.L.str.74, 9

	.type	.L.str.75,%object               @ @.str.75
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.75:
	.asciz	"UTF-32LE"
	.size	.L.str.75, 9

	.type	.L.str.76,%object               @ @.str.76
.L.str.76:
	.asciz	"\342\202\254"
	.size	.L.str.76, 4

	.type	.L.str.77,%object               @ @.str.77
.L.str.77:
	.asciz	"CP1251"
	.size	.L.str.77, 7

	.type	.L.str.78,%object               @ @.str.78
.L.str.78:
	.asciz	"\320\237\321\200\320\270"
	.size	.L.str.78, 7

	.type	.L.str.79,%object               @ @.str.79
.L.str.79:
	.asciz	"KOI8-R"
	.size	.L.str.79, 7

	.type	.L.str.80,%object               @ @.str.80
.L.str.80:
	.asciz	"\360\322\311"
	.size	.L.str.80, 4

	.type	.L.str.81,%object               @ @.str.81
.L.str.81:
	.asciz	"ASCII"
	.size	.L.str.81, 6

	.type	.L.str.82,%object               @ @.str.82
.L.str.82:
	.asciz	"caf\303\251!"
	.size	.L.str.82, 7

	.type	.L.str.83,%object               @ @.str.83
.L.str.83:
	.asciz	"ASCII//TRANSLIT"
	.size	.L.str.83, 16

	.type	.L.str.84,%object               @ @.str.84
.L.str.84:
	.asciz	"\342\200\234x\342\200\235 \342\202\254 \344\270\200"
	.size	.L.str.84, 16

	.type	.L.str.85,%object               @ @.str.85
.L.str.85:
	.asciz	"ASCII//IGNORE"
	.size	.L.str.85, 14

	.type	.L.str.86,%object               @ @.str.86
.L.str.86:
	.asciz	"a\344\270\200z"
	.size	.L.str.86, 6

	.type	.L.str.87,%object               @ @.str.87
.L.str.87:
	.asciz	"UTF-16LE"
	.size	.L.str.87, 9

	.type	.L.str.88,%object               @ @.str.88
.L.str.88:
	.asciz	"a\342\202"
	.size	.L.str.88, 4

	.type	.L.str.89,%object               @ @.str.89
.L.str.89:
	.asciz	"a\377"
	.size	.L.str.89, 3

	.type	.L.str.90,%object               @ @.str.90
.L.str.90:
	.asciz	"abcdef"
	.size	.L.str.90, 7

	.type	.L.str.91,%object               @ @.str.91
.L.str.91:
	.asciz	"WCHAR_T"
	.size	.L.str.91, 8

	.type	.L.str.92,%object               @ @.str.92
.L.str.92:
	.asciz	"WINDOWS-1252"
	.size	.L.str.92, 13

	.type	.L.str.93,%object               @ @.str.93
.L.str.93:
	.asciz	"\200"
	.size	.L.str.93, 2

	.type	.L.str.94,%object               @ @.str.94
.L.str.94:
	.asciz	"C.UTF-8"
	.size	.L.str.94, 8

	.type	.L.str.95,%object               @ @.str.95
.L.str.95:
	.asciz	"%s %d:"
	.size	.L.str.95, 7

	.type	.L.str.96,%object               @ @.str.96
.L.str.96:
	.asciz	" %s"
	.size	.L.str.96, 4

	.type	.L.str.98,%object               @ @.str.98
.L.str.98:
	.asciz	" [%s]"
	.size	.L.str.98, 6

	.type	.L.str.99,%object               @ @.str.99
.L.str.99:
	.asciz	"%s %d\n"
	.size	.L.str.99, 7

	.type	.L.str.100,%object              @ @.str.100
.L.str.100:
	.asciz	"  %s\n"
	.size	.L.str.100, 6

	.type	.L.str.101,%object              @ @.str.101
.L.str.101:
	.asciz	"%s kind %d base %d level %d folder %d in %s"
	.size	.L.str.101, 44

	.type	.L.str.102,%object              @ @.str.102
.L.str.102:
	.asciz	"vector::_M_realloc_insert"
	.size	.L.str.102, 26

	.type	.L.str.103,%object              @ @.str.103
.L.str.103:
	.asciz	"basic_string: construction from null is not valid"
	.size	.L.str.103, 50

	.type	.L.str.104,%object              @ @.str.104
.L.str.104:
	.asciz	"x"
	.size	.L.str.104, 2

	.type	.L.str.105,%object              @ @.str.105
.L.str.105:
	.asciz	" "
	.size	.L.str.105, 2

	.type	.L.str.108,%object              @ @.str.108
.L.str.108:
	.asciz	"basic_string::append"
	.size	.L.str.108, 21

	.type	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits,%object @ @__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits:
	.asciz	"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.size	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits, 201

	.type	.L.str.109,%object              @ @.str.109
.L.str.109:
	.asciz	"%s>%s"
	.size	.L.str.109, 6

	.type	.L.str.110,%object              @ @.str.110
.L.str.110:
	.asciz	" %s\n"
	.size	.L.str.110, 5

	.type	.L.str.111,%object              @ @.str.111
.L.str.111:
	.asciz	" %d %s left %d:"
	.size	.L.str.111, 16

	.type	.L.str.112,%object              @ @.str.112
.L.str.112:
	.asciz	"-"
	.size	.L.str.112, 2

	.type	.L.str.113,%object              @ @.str.113
.L.str.113:
	.asciz	" %02x"
	.size	.L.str.113, 6

	.type	.L.str.114,%object              @ @.str.114
.L.str.114:
	.asciz	"lasm"
	.size	.L.str.114, 5

	.type	.L.str.115,%object              @ @.str.115
.L.str.115:
	.asciz	"hello %d"
	.size	.L.str.115, 9

	.type	.L.str.116,%object              @ @.str.116
.L.str.116:
	.asciz	"mask %d\n"
	.size	.L.str.116, 9

	.type	.L.str.117,%object              @ @.str.117
.L.str.117:
	.asciz	"not this"
	.size	.L.str.117, 9

	.type	.L.str.118,%object              @ @.str.118
.L.str.118:
	.asciz	"why: %m"
	.size	.L.str.118, 8

	.type	.L.str.119,%object              @ @.str.119
.L.str.119:
	.asciz	"%s"
	.size	.L.str.119, 3

	.section	.init_array,"aw",%init_array
	.p2align	2, 0x0
	.long	_GLOBAL__sub_I_patterns.cpp(target1)
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym _ZL4tellPKcPK4statiP3FTW
	.addrsig_sym _ZL4skipPKcPK4statiP3FTW
	.addrsig_sym _ZL5olderPKcPK4stati
	.addrsig_sym _ZL5stopsPKcPK4stati
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym _ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW
	.addrsig_sym _GLOBAL__sub_I_patterns.cpp
	.addrsig_sym __cxa_end_cleanup
	.addrsig_sym _ZL4seenB5cxx11
	.addrsig_sym __dso_handle
	.addrsig_sym _ZL3topB5cxx11
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

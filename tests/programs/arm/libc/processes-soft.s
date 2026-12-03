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
	.file	"processes.cpp"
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
	.pad	#132
	sub	sp, sp, #132
	bl	getpid
	str	r0, [sp, #112]
	add	r0, sp, #112
	str	r0, [sp, #32]
	ldr	r11, .LCPI0_0
.LPC0_0:
	ldr	r11, [pc, r11]
	ldr	r0, [r11]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_79
@ %bb.1:
	add	r1, sp, #116
	mov	r2, #0
	mov	r4, r0
	bl	waitpid
	sub	r0, r0, r4
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_1
.LPC0_1:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #116]
	ands	r2, r0, #127
	beq	.LBB0_3
@ %bb.2:
	ldr	r0, .LCPI0_3
.LPC0_3:
	add	r0, pc, r0
	b	.LBB0_4
.LBB0_3:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_2
.LPC0_2:
	add	r0, pc, r0
.LBB0_4:
	ldr	r1, .LCPI0_4
.LPC0_4:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r11]
	bl	fflush
	ldr	r1, .LCPI0_5
.LPC0_5:
	ldr	r1, [pc, r1]
	ldr	r0, .LCPI0_6
.LPC0_6:
	add	r0, pc, r0
	bl	printf
	add	r0, sp, #116
	bl	wait
	mov	r4, r0
	bl	__errno_location
	mov	r8, r0
	ldr	r0, [r0]
	mov	r1, r4
	sub	r0, r0, #10
	clz	r0, r0
	lsr	r2, r0, #5
	ldr	r0, .LCPI0_7
.LPC0_7:
	add	r0, pc, r0
	bl	printf
	add	r9, sp, #104
	mov	r0, r9
	bl	pipe
	add	r4, sp, #96
	mov	r0, r4
	bl	pipe
	ldr	r0, [r11]
	str	r4, [sp, #36]
	str	r9, [sp, #32]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_80
@ %bb.5:
	mov	r7, r0
	ldr	r0, [sp, #104]
	bl	close
	ldr	r0, [sp, #100]
	bl	close
	movw	r4, #3392
	movt	r4, #3
	mov	r0, r4
	bl	_Znwj
	mov	r1, #0
	mov	r2, r4
	mov	r6, r0
	mov	r5, #0
	bl	memset
	mov	r0, #0
.LBB0_6:                                @ =>This Inner Loop Header: Depth=1
	add	r1, r5, r0, lsr #8
	strb	r1, [r6, r0]
	add	r0, r0, #1
	add	r5, r5, #7
	cmp	r4, r0
	bne	.LBB0_6
@ %bb.7:
	ldr	r0, [sp, #108]
.Ltmp0:
	mov	r1, r6
	mov	r2, r4
	str	r6, [sp, #12]                   @ 4-byte Spill
	bl	write
	mov	r1, r0
.Ltmp1:
@ %bb.8:
	ldr	r0, .LCPI0_8
.LPC0_8:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #108]
.Ltmp2:
	bl	close
.Ltmp3:
@ %bb.9:
	ldr	r0, [sp, #96]
.Ltmp5:
	add	r1, sp, #32
	mov	r2, #64
	bl	read
	mov	r1, r0
.Ltmp6:
@ %bb.10:
	ldr	r0, .LCPI0_9
	add	r4, sp, #32
.LPC0_9:
	add	r0, pc, r0
	mov	r2, r4
	bl	printf
	ldr	r0, [sp, #96]
.Ltmp7:
	mov	r1, r4
	mov	r2, #64
	bl	read
	mov	r1, r0
.Ltmp8:
@ %bb.11:
	ldr	r0, .LCPI0_10
.LPC0_10:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #96]
.Ltmp9:
	bl	close
.Ltmp10:
@ %bb.12:
.Ltmp11:
	add	r1, sp, #116
	mov	r0, r7
	mov	r2, #0
	bl	waitpid
.Ltmp12:
@ %bb.13:
	ldr	r0, [sp, #116]
	ands	r2, r0, #127
	beq	.LBB0_15
@ %bb.14:
	ldr	r0, .LCPI0_12
.LPC0_12:
	add	r0, pc, r0
	b	.LBB0_16
.LBB0_15:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_11
.LPC0_11:
	add	r0, pc, r0
.LBB0_16:
	ldr	r1, .LCPI0_13
.LPC0_13:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r11]
	bl	fflush
	mov	r0, r9
	bl	pipe
	ldr	r0, [r11]
	str	r9, [sp, #120]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_81
@ %bb.17:
	mov	r7, r0
	ldr	r0, [r11]
	str	r9, [sp, #120]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_84
@ %bb.18:
	mov	r5, r0
	ldr	r0, [sp, #104]
.Ltmp14:
	bl	close
.Ltmp15:
@ %bb.19:
	ldr	r0, [sp, #108]
.Ltmp16:
	bl	close
.Ltmp17:
@ %bb.20:
.Ltmp18:
	mov	r0, r7
	mov	r1, #0
	mov	r2, #0
	bl	waitpid
.Ltmp19:
@ %bb.21:
.Ltmp20:
	mov	r0, r5
	mov	r1, #0
	mov	r2, #0
	bl	waitpid
.Ltmp21:
@ %bb.22:
	ldr	r0, [r11]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_85
@ %bb.23:
.Ltmp22:
	add	r1, sp, #116
	mov	r2, #0
	bl	waitpid
.Ltmp23:
@ %bb.24:
	ldr	r0, [sp, #116]
	ands	r2, r0, #127
	beq	.LBB0_26
@ %bb.25:
	ldr	r0, .LCPI0_15
.LPC0_15:
	add	r0, pc, r0
	b	.LBB0_27
.LBB0_26:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_14
.LPC0_14:
	add	r0, pc, r0
.LBB0_27:
	ldr	r1, .LCPI0_16
.LPC0_16:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r11]
	bl	fflush
	ldr	r0, [r11]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_86
@ %bb.28:
.Ltmp24:
	add	r1, sp, #116
	mov	r2, #0
	bl	waitpid
.Ltmp25:
@ %bb.29:
	ldr	r0, [sp, #116]
	ands	r2, r0, #127
	beq	.LBB0_31
@ %bb.30:
	ldr	r0, .LCPI0_18
.LPC0_18:
	add	r0, pc, r0
	b	.LBB0_32
.LBB0_31:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_17
.LPC0_17:
	add	r0, pc, r0
.LBB0_32:
	ldr	r1, .LCPI0_19
.LPC0_19:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r11]
	bl	fflush
	ldr	r0, [r11]
	bl	fflush
	bl	fork
	mov	r7, r0
.Ltmp26:
	add	r1, sp, #116
	mov	r2, #1
	bl	waitpid
	mov	r1, r0
.Ltmp27:
@ %bb.33:
	ldr	r4, .LCPI0_20
.LPC0_20:
	add	r4, pc, r4
	mov	r0, r4
	bl	printf
	mov	r0, r7
	mov	r1, #0
	bl	kill
	mov	r1, r0
	mov	r0, r4
	bl	printf
	mov	r0, r7
	mov	r1, #9
	bl	kill
	mov	r1, r0
	mov	r0, r4
	bl	printf
.Ltmp28:
	add	r1, sp, #116
	mov	r0, r7
	mov	r2, #0
	bl	waitpid
.Ltmp29:
@ %bb.34:
	ldr	r0, [sp, #116]
	ands	r2, r0, #127
	beq	.LBB0_36
@ %bb.35:
	ldr	r0, .LCPI0_22
.LPC0_22:
	add	r0, pc, r0
	b	.LBB0_37
.LBB0_36:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_21
.LPC0_21:
	add	r0, pc, r0
.LBB0_37:
	ldr	r1, .LCPI0_23
.LPC0_23:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r11]
	bl	fflush
	mov	r0, r7
	mov	r1, #9
	bl	kill
	mov	r1, r0
	ldr	r0, [r8]
	sub	r0, r0, #3
	clz	r0, r0
	lsr	r2, r0, #5
	ldr	r0, .LCPI0_24
.LPC0_24:
	add	r0, pc, r0
	bl	printf
	mov	r0, r9
	bl	pipe
	ldr	r0, [r11]
	str	r9, [sp, #120]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_87
@ %bb.38:
	mov	r4, r0
	ldr	r0, [sp, #104]
.Ltmp30:
	bl	close
.Ltmp31:
@ %bb.39:
.Ltmp32:
	add	r1, sp, #116
	mov	r0, r4
	mov	r2, #0
	bl	waitpid
.Ltmp33:
@ %bb.40:
	ldr	r0, [sp, #116]
	ands	r2, r0, #127
	beq	.LBB0_42
@ %bb.41:
	ldr	r0, .LCPI0_26
.LPC0_26:
	add	r0, pc, r0
	b	.LBB0_43
.LBB0_42:
	ubfx	r2, r0, #8, #8
	ldr	r0, .LCPI0_25
.LPC0_25:
	add	r0, pc, r0
.LBB0_43:
	ldr	r1, .LCPI0_27
.LPC0_27:
	add	r1, pc, r1
	bl	printf
	ldr	r0, [r11]
	bl	fflush
	mov	r0, #13
	mov	r1, #1
	bl	signal
	ldr	r0, [sp, #108]
.Ltmp34:
	ldr	r1, .LCPI0_28
	mov	r2, #1
.LPC0_28:
	add	r1, pc, r1
	bl	write
	mov	r1, r0
.Ltmp35:
@ %bb.44:
	ldr	r0, [r8]
	sub	r0, r0, #32
	clz	r0, r0
	lsr	r2, r0, #5
	ldr	r0, .LCPI0_29
.LPC0_29:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #108]
.Ltmp36:
	bl	close
.Ltmp37:
@ %bb.45:
	add	r0, sp, #104
	mov	r1, #2048
	bl	pipe2
	ldr	r0, [sp, #104]
.Ltmp38:
	add	r1, sp, #32
	mov	r2, #1
	bl	read
	mov	r1, r0
.Ltmp39:
@ %bb.46:
	ldr	r0, [r8]
	sub	r0, r0, #11
	clz	r0, r0
	lsr	r2, r0, #5
	ldr	r0, .LCPI0_30
.LPC0_30:
	add	r0, pc, r0
	bl	printf
.Ltmp40:
	ldr	r0, .LCPI0_31
	movw	r1, #578
	mov	r2, #384
.LPC0_31:
	add	r0, pc, r0
	bl	open
.Ltmp41:
@ %bb.47:
	str	r0, [sp, #28]
	ldr	r0, .LCPI0_32
.LPC0_32:
	add	r0, pc, r0
	bl	strdup
	str	r0, [sp, #24]
	mov	r1, #0
	mvn	r0, #0
	mov	r2, #3
	strd	r0, r1, [sp]
	mov	r0, #0
	mov	r1, #4096
	mov	r3, #34
	bl	mmap
	movw	r1, #25968
	str	r0, [sp, #20]
	movt	r1, #100
	str	r1, [r0, #3]
	movw	r1, #24941
	movt	r1, #28784
	str	r1, [r0]
	add	r0, sp, #28
	str	r0, [sp, #128]
	add	r0, sp, #20
	str	r0, [sp, #124]
	add	r0, sp, #24
	str	r0, [sp, #120]
	ldr	r0, [r11]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_90
@ %bb.48:
.Ltmp43:
	mov	r1, #0
	mov	r2, #0
	bl	waitpid
.Ltmp44:
@ %bb.49:
	ldr	r0, [sp, #28]
.Ltmp45:
	ldr	r1, .LCPI0_33
	mov	r2, #6
.LPC0_33:
	add	r1, pc, r1
	bl	write
.Ltmp46:
@ %bb.50:
	add	r0, sp, #32
	mov	r1, #0
	mov	r2, #64
	bl	memset
	ldr	r0, [sp, #28]
.Ltmp47:
	bl	close
.Ltmp48:
@ %bb.51:
.Ltmp49:
	ldr	r0, .LCPI0_34
	mov	r1, #0
.LPC0_34:
	add	r0, pc, r0
	bl	open
.Ltmp50:
@ %bb.52:
	str	r0, [sp, #28]
.Ltmp51:
	add	r1, sp, #32
	mov	r2, #64
	bl	read
.Ltmp52:
@ %bb.53:
	ldr	r2, [sp, #20]
	add	r3, sp, #32
	ldr	r1, [sp, #24]
	ldr	r0, .LCPI0_35
.LPC0_35:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_36
.LPC0_36:
	add	r0, pc, r0
	bl	unlink
	add	r8, sp, #16
	mov	r9, #0
	mov	r6, #0
	mov	r10, #0
	str	r9, [sp, #16]
	b	.LBB0_56
.LBB0_54:                               @   in Loop: Header=BB0_56 Depth=1
	str	r7, [r6]
.LBB0_55:                               @   in Loop: Header=BB0_56 Depth=1
	ldr	r0, [sp, #16]
	add	r6, r6, #4
	cmp	r0, #4
	add	r1, r0, #1
	str	r1, [sp, #16]
	bge	.LBB0_68
.LBB0_56:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [r11]
	str	r8, [sp, #120]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_75
@ %bb.57:                               @   in Loop: Header=BB0_56 Depth=1
	mov	r7, r0
	cmp	r6, r10
	bne	.LBB0_54
@ %bb.58:                               @   in Loop: Header=BB0_56 Depth=1
	sub	r6, r6, r9
	cmn	r6, #-2147483644
	beq	.LBB0_77
@ %bb.59:                               @   in Loop: Header=BB0_56 Depth=1
	asr	r10, r6, #2
	cmp	r10, #1
	mov	r0, #1
	mvn	r4, #-536870912
	asrhi	r0, r6, #2
	add	r1, r0, r6, asr #2
	cmn	r1, #-536870911
	movlo	r4, r1
	cmp	r1, r0
	mvn	r0, #-536870912
	movlo	r4, r0
	cmp	r4, #0
	beq	.LBB0_62
@ %bb.60:                               @   in Loop: Header=BB0_56 Depth=1
.Ltmp53:
	lsl	r0, r4, #2
	bl	_Znwj
.Ltmp54:
@ %bb.61:                               @   in Loop: Header=BB0_56 Depth=1
	mov	r5, r0
	b	.LBB0_63
.LBB0_62:                               @   in Loop: Header=BB0_56 Depth=1
	mov	r5, #0
.LBB0_63:                               @   in Loop: Header=BB0_56 Depth=1
	cmp	r6, #1
	str	r7, [r5, r10, lsl #2]
	blt	.LBB0_65
@ %bb.64:                               @   in Loop: Header=BB0_56 Depth=1
	mov	r0, r5
	mov	r1, r9
	mov	r2, r6
	bl	memmove
.LBB0_65:                               @   in Loop: Header=BB0_56 Depth=1
	cmp	r9, #0
	beq	.LBB0_67
@ %bb.66:                               @   in Loop: Header=BB0_56 Depth=1
	mov	r0, r9
	bl	_ZdlPv
.LBB0_67:                               @   in Loop: Header=BB0_56 Depth=1
	add	r6, r5, r6
	add	r10, r5, r4, lsl #2
	mov	r9, r5
	b	.LBB0_55
.LBB0_68:
	add	r6, sp, #116
	mov	r5, #0
.LBB0_69:                               @ =>This Inner Loop Header: Depth=1
.Ltmp56:
	mov	r0, r6
	bl	wait
.Ltmp57:
@ %bb.70:                               @   in Loop: Header=BB0_69 Depth=1
	cmp	r0, #1
	blt	.LBB0_72
@ %bb.71:                               @   in Loop: Header=BB0_69 Depth=1
	ldrb	r0, [sp, #117]
	add	r5, r0, r5
	b	.LBB0_69
.LBB0_72:
	ldr	r0, .LCPI0_38
	mov	r1, r5
.LPC0_38:
	add	r0, pc, r0
	bl	printf
	cmp	r9, #0
	beq	.LBB0_74
@ %bb.73:
	mov	r0, r9
	bl	_ZdlPv
.LBB0_74:
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	bl	_ZdlPv
	mov	r0, #0
	add	sp, sp, #132
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB0_75:
.Ltmp61:
	add	r0, sp, #120
	bl	_ZZ4mainENK3$_9clEv
.Ltmp62:
@ %bb.76:
.LBB0_77:
.Ltmp59:
	ldr	r0, .LCPI0_37
.LPC0_37:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp60:
@ %bb.78:
.LBB0_79:
	add	r0, sp, #32
	bl	_ZZ4mainENK3$_0clEv
.LBB0_80:
	add	r0, sp, #32
	bl	_ZZ4mainENK3$_1clEv
	ldr	r0, [r11]
	bl	fflush
	mov	r0, #0
	bl	_exit
.LBB0_81:
.Ltmp76:
	add	r0, sp, #120
	bl	_ZZ4mainENK3$_2clEv
.Ltmp77:
@ %bb.82:
	ldr	r0, [r11]
	bl	fflush
.Ltmp78:
	mov	r0, #0
	bl	_exit
.Ltmp79:
@ %bb.83:
.LBB0_84:
.Ltmp71:
	add	r0, sp, #120
	bl	_ZZ4mainENK3$_3clEv
.Ltmp72:
	b	.LBB0_88
.LBB0_85:
	bl	abort
.LBB0_86:
	mov	r0, #16
	mov	r1, #1
	str	r1, [r0]
	b	.LBB0_88
.LBB0_87:
.Ltmp69:
	add	r0, sp, #120
	bl	_ZZ4mainENK3$_7clEv
.Ltmp70:
.LBB0_88:
	ldr	r0, [r11]
	bl	fflush
.Ltmp73:
	mov	r0, #0
	bl	_exit
.Ltmp74:
@ %bb.89:
.LBB0_90:
.Ltmp64:
	add	r0, sp, #120
	bl	_ZZ4mainENK3$_8clEv
.Ltmp65:
@ %bb.91:
	ldr	r0, [r11]
	bl	fflush
.Ltmp66:
	mov	r0, #0
	bl	_exit
.Ltmp67:
@ %bb.92:
.LBB0_93:
.Ltmp42:
	b	.LBB0_104
.LBB0_94:
.Ltmp80:
	b	.LBB0_104
.LBB0_95:
.Ltmp4:
	b	.LBB0_104
.LBB0_96:
.Ltmp13:
	b	.LBB0_104
.LBB0_97:
.Ltmp68:
	b	.LBB0_104
.LBB0_98:
.Ltmp55:
	b	.LBB0_102
.LBB0_99:
.Ltmp75:
	b	.LBB0_104
.LBB0_100:
.Ltmp58:
	b	.LBB0_102
.LBB0_101:
.Ltmp63:
.LBB0_102:
	cmp	r9, #0
	beq	.LBB0_104
@ %bb.103:
	mov	r0, r9
	bl	_ZdlPv
.LBB0_104:
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	bl	_ZdlPv
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.105:
.LCPI0_0:
.Ltmp102:
	.long	stdout(GOT_PREL)-((.LPC0_0+8)-.Ltmp102)
.LCPI0_1:
	.long	.L.str-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.17-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.18-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.1-(.LPC0_4+8)
.LCPI0_5:
	.long	_ZL6shared-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.2-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.19-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.3-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.4-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.5-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.17-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.18-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.6-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.17-(.LPC0_14+8)
.LCPI0_15:
	.long	.L.str.18-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str.7-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str.17-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.18-(.LPC0_18+8)
.LCPI0_19:
	.long	.L.str.8-(.LPC0_19+8)
.LCPI0_20:
	.long	.L.str-(.LPC0_20+8)
.LCPI0_21:
	.long	.L.str.17-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str.18-(.LPC0_22+8)
.LCPI0_23:
	.long	.L.str.9-(.LPC0_23+8)
.LCPI0_24:
	.long	.L.str.19-(.LPC0_24+8)
.LCPI0_25:
	.long	.L.str.17-(.LPC0_25+8)
.LCPI0_26:
	.long	.L.str.18-(.LPC0_26+8)
.LCPI0_27:
	.long	.L.str.10-(.LPC0_27+8)
.LCPI0_28:
	.long	.L.str.11-(.LPC0_28+8)
.LCPI0_29:
	.long	.L.str.19-(.LPC0_29+8)
.LCPI0_30:
	.long	.L.str.19-(.LPC0_30+8)
.LCPI0_31:
	.long	.L.str.12-(.LPC0_31+8)
.LCPI0_32:
	.long	.L.str.13-(.LPC0_32+8)
.LCPI0_33:
	.long	.L.str.15-(.LPC0_33+8)
.LCPI0_34:
	.long	.L.str.12-(.LPC0_34+8)
.LCPI0_35:
	.long	.L.str.16-(.LPC0_35+8)
.LCPI0_36:
	.long	.L.str.12-(.LPC0_36+8)
.LCPI0_37:
	.long	.L.str.32-(.LPC0_37+8)
.LCPI0_38:
	.long	.L.str-(.LPC0_38+8)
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
	.uleb128 .Ltmp3-.Ltmp0                  @   Call between .Ltmp0 and .Ltmp3
	.uleb128 .Ltmp4-.Lfunc_begin0           @     jumps to .Ltmp4
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp5-.Lfunc_begin0           @ >> Call Site 3 <<
	.uleb128 .Ltmp12-.Ltmp5                 @   Call between .Ltmp5 and .Ltmp12
	.uleb128 .Ltmp13-.Lfunc_begin0          @     jumps to .Ltmp13
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp14-.Lfunc_begin0          @ >> Call Site 4 <<
	.uleb128 .Ltmp39-.Ltmp14                @   Call between .Ltmp14 and .Ltmp39
	.uleb128 .Ltmp75-.Lfunc_begin0          @     jumps to .Ltmp75
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp40-.Lfunc_begin0          @ >> Call Site 5 <<
	.uleb128 .Ltmp41-.Ltmp40                @   Call between .Ltmp40 and .Ltmp41
	.uleb128 .Ltmp42-.Lfunc_begin0          @     jumps to .Ltmp42
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp43-.Lfunc_begin0          @ >> Call Site 6 <<
	.uleb128 .Ltmp46-.Ltmp43                @   Call between .Ltmp43 and .Ltmp46
	.uleb128 .Ltmp68-.Lfunc_begin0          @     jumps to .Ltmp68
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp46-.Lfunc_begin0          @ >> Call Site 7 <<
	.uleb128 .Ltmp47-.Ltmp46                @   Call between .Ltmp46 and .Ltmp47
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp47-.Lfunc_begin0          @ >> Call Site 8 <<
	.uleb128 .Ltmp52-.Ltmp47                @   Call between .Ltmp47 and .Ltmp52
	.uleb128 .Ltmp68-.Lfunc_begin0          @     jumps to .Ltmp68
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp53-.Lfunc_begin0          @ >> Call Site 9 <<
	.uleb128 .Ltmp54-.Ltmp53                @   Call between .Ltmp53 and .Ltmp54
	.uleb128 .Ltmp55-.Lfunc_begin0          @     jumps to .Ltmp55
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp54-.Lfunc_begin0          @ >> Call Site 10 <<
	.uleb128 .Ltmp56-.Ltmp54                @   Call between .Ltmp54 and .Ltmp56
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp56-.Lfunc_begin0          @ >> Call Site 11 <<
	.uleb128 .Ltmp57-.Ltmp56                @   Call between .Ltmp56 and .Ltmp57
	.uleb128 .Ltmp58-.Lfunc_begin0          @     jumps to .Ltmp58
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp61-.Lfunc_begin0          @ >> Call Site 12 <<
	.uleb128 .Ltmp60-.Ltmp61                @   Call between .Ltmp61 and .Ltmp60
	.uleb128 .Ltmp63-.Lfunc_begin0          @     jumps to .Ltmp63
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp60-.Lfunc_begin0          @ >> Call Site 13 <<
	.uleb128 .Ltmp76-.Ltmp60                @   Call between .Ltmp60 and .Ltmp76
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp76-.Lfunc_begin0          @ >> Call Site 14 <<
	.uleb128 .Ltmp79-.Ltmp76                @   Call between .Ltmp76 and .Ltmp79
	.uleb128 .Ltmp80-.Lfunc_begin0          @     jumps to .Ltmp80
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp71-.Lfunc_begin0          @ >> Call Site 15 <<
	.uleb128 .Ltmp74-.Ltmp71                @   Call between .Ltmp71 and .Ltmp74
	.uleb128 .Ltmp75-.Lfunc_begin0          @     jumps to .Ltmp75
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp64-.Lfunc_begin0          @ >> Call Site 16 <<
	.uleb128 .Ltmp67-.Ltmp64                @   Call between .Ltmp64 and .Ltmp67
	.uleb128 .Ltmp68-.Lfunc_begin0          @     jumps to .Ltmp68
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp67-.Lfunc_begin0          @ >> Call Site 17 <<
	.uleb128 .Lfunc_end0-.Ltmp67            @   Call between .Ltmp67 and .Lfunc_end0
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
.Lcst_end0:
	.p2align	2
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZZ4mainENK3$_0clEv
	.type	_ZZ4mainENK3$_0clEv,%function
	.code	32                              @ @"_ZZ4mainENK3$_0clEv"
_ZZ4mainENK3$_0clEv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r5, r0
	ldr	r0, .LCPI1_0
.LPC1_0:
	ldr	r0, [pc, r0]
	add	r4, r0, #1
	ldr	r0, .LCPI1_1
.LPC1_1:
	add	r0, pc, r0
	str	r4, [r0]
	bl	getppid
	ldr	r1, [r5]
	mov	r2, #0
	ldr	r1, [r1]
	cmp	r0, r1
	bne	.LBB1_2
@ %bb.1:
	bl	getpid
	ldr	r1, [r5]
	ldr	r1, [r1]
	subs	r2, r0, r1
	movwne	r2, #1
.LBB1_2:
	ldr	r0, .LCPI1_2
	mov	r1, r4
.LPC1_2:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI1_3
.LPC1_3:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	mov	r0, #3
	bl	_exit
	.p2align	2
@ %bb.3:
.LCPI1_0:
	.long	_ZL6shared-(.LPC1_0+8)
.LCPI1_1:
	.long	_ZL6shared-(.LPC1_1+8)
.LCPI1_2:
	.long	.L.str.20-(.LPC1_2+8)
.LCPI1_3:
.Ltmp103:
	.long	stdout(GOT_PREL)-((.LPC1_3+8)-.Ltmp103)
.Lfunc_end1:
	.size	_ZZ4mainENK3$_0clEv, .Lfunc_end1-_ZZ4mainENK3$_0clEv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZZ4mainENK3$_1clEv
	.type	_ZZ4mainENK3$_1clEv,%function
	.code	32                              @ @"_ZZ4mainENK3$_1clEv"
_ZZ4mainENK3$_1clEv:
.Lfunc_begin1:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#92
	sub	sp, sp, #92
	.pad	#1024
	sub	sp, sp, #1024
	mov	r10, r0
	ldr	r0, [r0]
	ldr	r0, [r0, #4]
	bl	close
	ldr	r0, [r10, #4]
	ldr	r0, [r0]
	bl	close
	ldr	r0, [r10]
	add	r5, sp, #116
	mov	r2, #1000
	mov	r1, r5
	ldr	r0, [r0]
	bl	read
	cmp	r0, #1
	blt	.LBB2_12
@ %bb.1:
	mov	r6, r0
	mov	r7, #0
	mov	r4, #0
.LBB2_2:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB2_3 Depth 2
	mov	r0, #0
.LBB2_3:                                @   Parent Loop BB2_2 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrb	r1, [r5, r0]
	rsb	r2, r7, r7, lsl #5
	add	r0, r0, #1
	cmp	r6, r0
	add	r7, r2, r1
	bne	.LBB2_3
@ %bb.4:                                @   in Loop: Header=BB2_2 Depth=1
	ldr	r0, [r10]
	mov	r1, r5
	mov	r2, #1000
	ldr	r0, [r0]
	bl	read
	add	r4, r6, r4
	cmp	r0, #0
	mov	r6, r0
	bgt	.LBB2_2
@ %bb.5:
	mov	r1, #1
	cmp	r4, #10
	blo	.LBB2_13
@ %bb.6:
	movw	r12, #34464
	movw	r3, #5977
	mov	r1, #4
	movt	r12, #1
	movw	r2, #10000
	movt	r3, #53687
	mov	r6, r4
.LBB2_7:                                @ =>This Inner Loop Header: Depth=1
	cmp	r6, #99
	bls	.LBB2_61
@ %bb.8:                                @   in Loop: Header=BB2_7 Depth=1
	lsr	r5, r6, #3
	cmp	r5, #124
	bls	.LBB2_62
@ %bb.9:                                @   in Loop: Header=BB2_7 Depth=1
	cmp	r6, r2
	blo	.LBB2_13
@ %bb.10:                               @   in Loop: Header=BB2_7 Depth=1
	umull	r5, r0, r6, r3
	add	r1, r1, #4
	cmp	r6, r12
	lsr	r0, r0, #13
	mov	r6, r0
	bhs	.LBB2_7
@ %bb.11:
	sub	r1, r1, #3
	b	.LBB2_13
.LBB2_12:
	mov	r1, #1
	mov	r7, #0
	mov	r4, #0
.LBB2_13:
	add	r0, sp, #40
	add	r9, r0, #8
	str	r9, [sp, #40]
.Ltmp81:
	mov	r2, #0
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc
.Ltmp82:
@ %bb.14:
	ldr	r12, [sp, #40]
	cmp	r4, #100
	ldr	r8, .LCPI2_0
.LPC2_0:
	add	r8, pc, r8
	blo	.LBB2_19
@ %bb.15:
	ldr	r0, [sp, #44]
	movw	r3, #34079
	movt	r3, #20971
	mov	r5, #100
	add	r0, r0, r12
	sub	r2, r0, #1
	movw	r0, #9999
.LBB2_16:                               @ =>This Inner Loop Header: Depth=1
	umull	r1, r6, r4, r3
	cmp	r4, r0
	lsr	r1, r6, #5
	mls	r6, r1, r5, r4
	mov	r4, r1
	add	r6, r8, r6, lsl #1
	ldrh	r6, [r6]
	strh	r6, [r2, #-1]
	sub	r2, r2, #2
	bhi	.LBB2_16
@ %bb.17:
	cmp	r1, #10
	blo	.LBB2_20
.LBB2_18:
	mov	r2, r8
	ldrb	r0, [r2, r1, lsl #1]!
	ldrb	r1, [r2, #1]
	strb	r1, [r12, #1]
	b	.LBB2_21
.LBB2_19:
	mov	r1, r4
	cmp	r1, #10
	bhs	.LBB2_18
.LBB2_20:
	orr	r0, r1, #48
.LBB2_21:
	strb	r0, [r12]
	ldr	r0, [sp, #44]
	str	r9, [sp, #12]                   @ 4-byte Spill
	bic	r0, r0, #7
	cmn	r0, #-1073741816
	beq	.LBB2_63
@ %bb.22:
.Ltmp84:
	ldr	r1, .LCPI2_2
	add	r0, sp, #40
	mov	r2, #8
.LPC2_2:
	add	r1, pc, r1
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj
.Ltmp85:
@ %bb.23:
	add	r1, sp, #64
	mov	r4, r0
	add	r9, r1, #8
	str	r9, [sp, #64]
	ldr	r1, [r4], #8
	cmp	r1, r4
	beq	.LBB2_25
@ %bb.24:
	ldr	r2, [r0, #8]
	str	r2, [sp, #72]
	ldr	r5, [r0, #4]
	str	r1, [sp, #64]
	b	.LBB2_26
.LBB2_25:
	ldr	r5, [r0, #4]
	mov	r11, r0
	mov	r0, r9
	add	r2, r5, #1
	bl	memcpy
	mov	r0, r11
.LBB2_26:
	mov	r1, #0
	str	r5, [sp, #68]
	strb	r1, [r0, #8]
	cmp	r7, #10
	str	r1, [r0, #4]
	mov	r1, #1
	str	r4, [r0]
	blo	.LBB2_35
@ %bb.27:
	movw	r0, #34464
	movw	r3, #5977
	mov	r1, #4
	movt	r0, #1
	movw	r2, #10000
	movt	r3, #53687
	mov	r5, r7
.LBB2_28:                               @ =>This Inner Loop Header: Depth=1
	cmp	r5, #99
	bls	.LBB2_33
@ %bb.29:                               @   in Loop: Header=BB2_28 Depth=1
	lsr	r6, r5, #3
	cmp	r6, #124
	bls	.LBB2_34
@ %bb.30:                               @   in Loop: Header=BB2_28 Depth=1
	cmp	r5, r2
	blo	.LBB2_35
@ %bb.31:                               @   in Loop: Header=BB2_28 Depth=1
	umull	r6, r4, r5, r3
	add	r1, r1, #4
	cmp	r5, r0
	lsr	r6, r4, #13
	mov	r5, r6
	bhs	.LBB2_28
@ %bb.32:
	sub	r1, r1, #3
	b	.LBB2_35
.LBB2_33:
	sub	r1, r1, #2
	b	.LBB2_35
.LBB2_34:
	sub	r1, r1, #1
.LBB2_35:
	add	r0, sp, #16
	add	r11, r0, #8
	str	r11, [sp, #16]
.Ltmp86:
	mov	r2, #0
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc
.Ltmp87:
@ %bb.36:
	ldr	r0, [sp, #16]
	cmp	r7, #100
	blo	.LBB2_41
@ %bb.37:
	ldr	r1, [sp, #20]
	movw	r3, #34079
	movt	r3, #20971
	mov	r4, #100
	add	r1, r1, r0
	movw	r5, #9999
	sub	r2, r1, #1
.LBB2_38:                               @ =>This Inner Loop Header: Depth=1
	umull	r1, r6, r7, r3
	cmp	r7, r5
	lsr	r1, r6, #5
	mls	r6, r1, r4, r7
	mov	r7, r1
	add	r6, r8, r6, lsl #1
	ldrh	r6, [r6]
	strh	r6, [r2, #-1]
	sub	r2, r2, #2
	bhi	.LBB2_38
@ %bb.39:
	cmp	r1, #10
	blo	.LBB2_42
.LBB2_40:
	ldrb	r1, [r8, r1, lsl #1]!
	ldrb	r2, [r8, #1]
	strb	r2, [r0, #1]
	b	.LBB2_43
.LBB2_41:
	mov	r1, r7
	cmp	r1, #10
	bhs	.LBB2_40
.LBB2_42:
	orr	r1, r1, #48
.LBB2_43:
	strb	r1, [r0]
	ldr	r3, [sp, #64]
	ldr	r0, [sp, #68]
	ldr	r2, [sp, #20]
	cmp	r3, r9
	ldr	r7, [sp, #72]
	add	r1, r2, r0
	movweq	r7, #15
	cmp	r1, r7
	bls	.LBB2_45
@ %bb.44:
	ldr	r7, [sp, #16]
	ldr	r6, [sp, #24]
	cmp	r7, r11
	movweq	r6, #15
	cmp	r1, r6
	bls	.LBB2_47
.LBB2_45:
	mvn	r1, #-1073741824
	sub	r0, r1, r0
	cmp	r0, r2
	blo	.LBB2_65
@ %bb.46:
	ldr	r1, [sp, #16]
.Ltmp91:
	add	r0, sp, #64
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj
.Ltmp92:
	b	.LBB2_48
.LBB2_47:
.Ltmp89:
	str	r0, [sp]
	add	r0, sp, #16
	mov	r1, #0
	mov	r2, #0
	bl	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp90:
.LBB2_48:
	add	r1, sp, #88
	mov	r4, r0
	add	r3, r1, #8
	str	r3, [sp, #88]
	ldr	r1, [r4], #8
	cmp	r1, r4
	beq	.LBB2_50
@ %bb.49:
	str	r1, [sp, #88]
	ldr	r1, [r4]
	str	r1, [sp, #96]
	b	.LBB2_51
.LBB2_50:
	ldr	r2, [r0, #4]
	mov	r5, r0
	mov	r0, r3
	add	r2, r2, #1
	bl	memcpy
	mov	r0, r5
.LBB2_51:
	str	r4, [r0]
	ldr	r1, [r0, #4]!
	str	r1, [sp, #92]
	mov	r1, #0
	str	r1, [r0]
	ldr	r0, [sp, #16]
	strb	r1, [r4]
	cmp	r0, r11
	beq	.LBB2_53
@ %bb.52:
	bl	_ZdlPv
.LBB2_53:
	ldr	r0, [sp, #64]
	cmp	r0, r9
	beq	.LBB2_55
@ %bb.54:
	bl	_ZdlPv
.LBB2_55:
	ldr	r0, [sp, #40]
	ldr	r1, [sp, #12]                   @ 4-byte Reload
	cmp	r0, r1
	beq	.LBB2_57
@ %bb.56:
	bl	_ZdlPv
.LBB2_57:
	ldr	r0, [r10, #4]
	ldr	r1, [sp, #88]
	ldr	r2, [sp, #92]
	ldr	r0, [r0, #4]
.Ltmp93:
	add	r2, r2, #1
	bl	write
.Ltmp94:
@ %bb.58:
	add	r0, sp, #88
	add	r1, r0, #8
	ldr	r0, [sp, #88]
	cmp	r0, r1
	beq	.LBB2_60
@ %bb.59:
	bl	_ZdlPv
.LBB2_60:
	add	sp, sp, #92
	add	sp, sp, #1024
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB2_61:
	sub	r1, r1, #2
	b	.LBB2_13
.LBB2_62:
	sub	r1, r1, #1
	b	.LBB2_13
.LBB2_63:
.Ltmp99:
	ldr	r0, .LCPI2_1
.LPC2_1:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp100:
@ %bb.64:
.LBB2_65:
.Ltmp96:
	ldr	r0, .LCPI2_3
.LPC2_3:
	add	r0, pc, r0
	bl	_ZSt20__throw_length_errorPKc
.Ltmp97:
@ %bb.66:
.LBB2_67:
.Ltmp95:
	add	r0, sp, #88
	add	r1, r0, #8
	ldr	r0, [sp, #88]
	b	.LBB2_76
.LBB2_68:
.Ltmp88:
	bl	__clang_call_terminate
.LBB2_69:
.Ltmp83:
	bl	__clang_call_terminate
.LBB2_70:
.Ltmp98:
	ldr	r0, [sp, #16]
	cmp	r0, r11
	beq	.LBB2_72
@ %bb.71:
	bl	_ZdlPv
.LBB2_72:
	ldr	r0, [sp, #64]
	cmp	r0, r9
	beq	.LBB2_75
@ %bb.73:
	bl	_ZdlPv
	b	.LBB2_75
.LBB2_74:
.Ltmp101:
.LBB2_75:
	ldr	r0, [sp, #40]
	ldr	r1, [sp, #12]                   @ 4-byte Reload
.LBB2_76:
	cmp	r0, r1
	beq	.LBB2_78
@ %bb.77:
	bl	_ZdlPv
.LBB2_78:
	bl	__cxa_end_cleanup
	.p2align	2
@ %bb.79:
.LCPI2_0:
	.long	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits-(.LPC2_0+8)
.LCPI2_1:
	.long	.L.str.24-(.LPC2_1+8)
.LCPI2_2:
	.long	.L.str.21-(.LPC2_2+8)
.LCPI2_3:
	.long	.L.str.24-(.LPC2_3+8)
.Lfunc_end2:
	.size	_ZZ4mainENK3$_1clEv, .Lfunc_end2-_ZZ4mainENK3$_1clEv
	.personality __gxx_personality_v0
	.handlerdata
	.p2align	2
GCC_except_table2:
.Lexception1:
	.byte	255                             @ @LPStart Encoding = omit
	.byte	0                               @ @TType Encoding = absptr
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	1                               @ Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Lfunc_begin1-.Lfunc_begin1    @ >> Call Site 1 <<
	.uleb128 .Ltmp81-.Lfunc_begin1          @   Call between .Lfunc_begin1 and .Ltmp81
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp81-.Lfunc_begin1          @ >> Call Site 2 <<
	.uleb128 .Ltmp82-.Ltmp81                @   Call between .Ltmp81 and .Ltmp82
	.uleb128 .Ltmp83-.Lfunc_begin1          @     jumps to .Ltmp83
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp84-.Lfunc_begin1          @ >> Call Site 3 <<
	.uleb128 .Ltmp85-.Ltmp84                @   Call between .Ltmp84 and .Ltmp85
	.uleb128 .Ltmp101-.Lfunc_begin1         @     jumps to .Ltmp101
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp85-.Lfunc_begin1          @ >> Call Site 4 <<
	.uleb128 .Ltmp86-.Ltmp85                @   Call between .Ltmp85 and .Ltmp86
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp86-.Lfunc_begin1          @ >> Call Site 5 <<
	.uleb128 .Ltmp87-.Ltmp86                @   Call between .Ltmp86 and .Ltmp87
	.uleb128 .Ltmp88-.Lfunc_begin1          @     jumps to .Ltmp88
	.byte	1                               @   On action: 1
	.uleb128 .Ltmp91-.Lfunc_begin1          @ >> Call Site 6 <<
	.uleb128 .Ltmp90-.Ltmp91                @   Call between .Ltmp91 and .Ltmp90
	.uleb128 .Ltmp98-.Lfunc_begin1          @     jumps to .Ltmp98
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp90-.Lfunc_begin1          @ >> Call Site 7 <<
	.uleb128 .Ltmp93-.Ltmp90                @   Call between .Ltmp90 and .Ltmp93
	.byte	0                               @     has no landing pad
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp93-.Lfunc_begin1          @ >> Call Site 8 <<
	.uleb128 .Ltmp94-.Ltmp93                @   Call between .Ltmp93 and .Ltmp94
	.uleb128 .Ltmp95-.Lfunc_begin1          @     jumps to .Ltmp95
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp99-.Lfunc_begin1          @ >> Call Site 9 <<
	.uleb128 .Ltmp100-.Ltmp99               @   Call between .Ltmp99 and .Ltmp100
	.uleb128 .Ltmp101-.Lfunc_begin1         @     jumps to .Ltmp101
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp96-.Lfunc_begin1          @ >> Call Site 10 <<
	.uleb128 .Ltmp97-.Ltmp96                @   Call between .Ltmp96 and .Ltmp97
	.uleb128 .Ltmp98-.Lfunc_begin1          @     jumps to .Ltmp98
	.byte	0                               @   On action: cleanup
	.uleb128 .Ltmp97-.Lfunc_begin1          @ >> Call Site 11 <<
	.uleb128 .Lfunc_end2-.Ltmp97            @   Call between .Ltmp97 and .Lfunc_end2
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
.Lfunc_end3:
	.size	__clang_call_terminate, .Lfunc_end3-__clang_call_terminate
	.cantunwind
	.fnend
                                        @ -- End function
	.text
	.p2align	2                               @ -- Begin function _ZZ4mainENK3$_2clEv
	.type	_ZZ4mainENK3$_2clEv,%function
	.code	32                              @ @"_ZZ4mainENK3$_2clEv"
_ZZ4mainENK3$_2clEv:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r1, #1
	ldr	r0, [r0, #4]
	bl	dup2
	ldr	r0, [r4]
	ldr	r0, [r0]
	bl	close
	ldr	r0, [r4]
	ldr	r0, [r0, #4]
	bl	close
	ldr	r4, .LCPI4_0
	mov	r1, #0
.LPC4_0:
	add	r4, pc, r4
	mov	r0, r4
	bl	printf
	mov	r0, r4
	mov	r1, #1
	bl	printf
	mov	r0, r4
	mov	r1, #2
	bl	printf
	mov	r0, r4
	mov	r1, #3
	bl	printf
	mov	r0, r4
	mov	r1, #4
	pop	{r4, lr}
	b	printf
	.p2align	2
@ %bb.1:
.LCPI4_0:
	.long	.L.str.26-(.LPC4_0+8)
.Lfunc_end4:
	.size	_ZZ4mainENK3$_2clEv, .Lfunc_end4-_ZZ4mainENK3$_2clEv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZZ4mainENK3$_3clEv
	.type	_ZZ4mainENK3$_3clEv,%function
	.code	32                              @ @"_ZZ4mainENK3$_3clEv"
_ZZ4mainENK3$_3clEv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#72
	sub	sp, sp, #72
	mov	r4, r0
	ldr	r0, [r0]
	mov	r1, #0
	ldr	r0, [r0]
	bl	dup2
	ldr	r0, [r4]
	ldr	r0, [r0]
	bl	close
	ldr	r0, [r4]
	ldr	r0, [r0, #4]
	bl	close
	ldr	r0, .LCPI5_0
.LPC5_0:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB5_5
@ %bb.1:
	add	r1, sp, #68
	mov	r2, #0
	bl	waitpid
	ldr	r6, .LCPI5_1
	add	r0, sp, #4
	mov	r1, #64
.LPC5_1:
	ldr	r6, [pc, r6]
	ldr	r2, [r6]
	bl	fgets
	cmp	r0, #0
	beq	.LBB5_4
@ %bb.2:
	ldr	r4, .LCPI5_2
	add	r5, sp, #4
.LPC5_2:
	add	r4, pc, r4
.LBB5_3:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r1, [sp, #69]
	mov	r0, r4
	mov	r2, r5
	bl	printf
	ldr	r2, [r6]
	mov	r0, r5
	mov	r1, #64
	bl	fgets
	cmp	r0, #0
	bne	.LBB5_3
.LBB5_4:
	add	sp, sp, #72
	pop	{r4, r5, r6, pc}
.LBB5_5:
	bl	_ZZZ4mainENK3$_3clEvENKUlvE_clEv
	.p2align	2
@ %bb.6:
.LCPI5_0:
.Ltmp104:
	.long	stdout(GOT_PREL)-((.LPC5_0+8)-.Ltmp104)
.LCPI5_1:
.Ltmp105:
	.long	stdin(GOT_PREL)-((.LPC5_1+8)-.Ltmp105)
.LCPI5_2:
	.long	.L.str.27-(.LPC5_2+8)
.Lfunc_end5:
	.size	_ZZ4mainENK3$_3clEv, .Lfunc_end5-_ZZ4mainENK3$_3clEv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZZZ4mainENK3$_3clEvENKUlvE_clEv
	.type	_ZZZ4mainENK3$_3clEvENKUlvE_clEv,%function
	.code	32                              @ @"_ZZZ4mainENK3$_3clEvENKUlvE_clEv"
_ZZZ4mainENK3$_3clEvENKUlvE_clEv:
	.fnstart
@ %bb.0:
	mov	r0, #7
	bl	exit
.Lfunc_end6:
	.size	_ZZZ4mainENK3$_3clEvENKUlvE_clEv, .Lfunc_end6-_ZZZ4mainENK3$_3clEvENKUlvE_clEv
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZZ4mainENK3$_7clEv
	.type	_ZZ4mainENK3$_7clEv,%function
	.code	32                              @ @"_ZZ4mainENK3$_7clEv"
_ZZ4mainENK3$_7clEv:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	ldr	r0, [r0]
	bl	close
	ldr	r0, [r4]
	mov	r2, #1
	ldr	r0, [r0, #4]
	ldr	r1, .LCPI7_0
.LPC7_0:
	add	r1, pc, r1
	bl	write
	ldr	r0, .LCPI7_1
.LPC7_1:
	add	r0, pc, r0
	pop	{r4, lr}
	b	puts
	.p2align	2
@ %bb.1:
.LCPI7_0:
	.long	.L.str.11-(.LPC7_0+8)
.LCPI7_1:
	.long	.L.str.28-(.LPC7_1+8)
.Lfunc_end7:
	.size	_ZZ4mainENK3$_7clEv, .Lfunc_end7-_ZZ4mainENK3$_7clEv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZZ4mainENK3$_8clEv
	.type	_ZZ4mainENK3$_8clEv,%function
	.code	32                              @ @"_ZZ4mainENK3$_8clEv"
_ZZ4mainENK3$_8clEv:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r1, #114
	mov	r3, #1
	ldr	r0, [r0]
	strh	r1, [r0, #4]
	movw	r1, #26209
	movt	r1, #25972
	str	r1, [r0]
	ldrd	r0, r1, [r4]
	ldr	r2, [r1]
	ldr	r1, [r0]
	ldr	r0, .LCPI8_0
.LPC8_0:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [r4, #8]
	mov	r2, #6
	ldr	r0, [r0]
	ldr	r1, .LCPI8_1
.LPC8_1:
	add	r1, pc, r1
	bl	write
	ldr	r0, [r4, #4]
	mov	r1, #4096
	ldr	r0, [r0]
	pop	{r4, lr}
	b	munmap
	.p2align	2
@ %bb.1:
.LCPI8_0:
	.long	.L.str.30-(.LPC8_0+8)
.LCPI8_1:
	.long	.L.str.31-(.LPC8_1+8)
.Lfunc_end8:
	.size	_ZZ4mainENK3$_8clEv, .Lfunc_end8-_ZZ4mainENK3$_8clEv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZZ4mainENK3$_9clEv
	.type	_ZZ4mainENK3$_9clEv,%function
	.code	32                              @ @"_ZZ4mainENK3$_9clEv"
_ZZ4mainENK3$_9clEv:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	ldr	r0, [r0]
	ldr	r0, [r0]
	add	r0, r0, r0, lsl #2
	lsl	r0, r0, #1
	bl	_exit
.Lfunc_end9:
	.size	_ZZ4mainENK3$_9clEv, .Lfunc_end9-_ZZ4mainENK3$_9clEv
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%d\n"
	.size	.L.str, 4

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"changed"
	.size	.L.str.1, 8

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"parent has %d\n"
	.size	.L.str.2, 15

	.type	_ZL6shared,%object              @ @_ZL6shared
	.data
	.p2align	2, 0x0
_ZL6shared:
	.long	5                               @ 0x5
	.size	_ZL6shared, 4

	.type	.L.str.3,%object                @ @.str.3
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.3:
	.asciz	"wrote %zd\n"
	.size	.L.str.3, 11

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"%zd %s\n"
	.size	.L.str.4, 8

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"then %zd\n"
	.size	.L.str.5, 10

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"sum"
	.size	.L.str.6, 4

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"abort"
	.size	.L.str.7, 6

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"fault"
	.size	.L.str.8, 6

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"loop"
	.size	.L.str.9, 5

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"broken"
	.size	.L.str.10, 7

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"x"
	.size	.L.str.11, 2

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"/tmp/lasm-processes"
	.size	.L.str.12, 20

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"before"
	.size	.L.str.13, 7

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"mapped"
	.size	.L.str.14, 7

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"parent"
	.size	.L.str.15, 7

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"%s %s %s\n"
	.size	.L.str.16, 10

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"%s: exit %d\n"
	.size	.L.str.17, 13

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"%s: signal %d\n"
	.size	.L.str.18, 15

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"%ld %d\n"
	.size	.L.str.19, 8

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"child has %d, a parent %d\n"
	.size	.L.str.20, 27

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	" bytes, "
	.size	.L.str.21, 9

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"basic_string::append"
	.size	.L.str.24, 21

	.type	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits,%object @ @__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits:
	.asciz	"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.size	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits, 201

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"line %d\n"
	.size	.L.str.26, 9

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"%d: %s"
	.size	.L.str.27, 7

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"not here"
	.size	.L.str.28, 9

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"after"
	.size	.L.str.29, 6

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"%s %s %d\n"
	.size	.L.str.30, 10

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"child "
	.size	.L.str.31, 7

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"vector::_M_realloc_insert"
	.size	.L.str.32, 26

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym __cxa_end_cleanup
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

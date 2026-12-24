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
	.file	"process.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#28
	sub	sp, sp, #28
	ldr	r0, .LCPI0_0
.LPC0_0:
	ldr	r0, [pc, r0]
	str	r0, [sp, #16]
	ldr	r0, .LCPI0_1
.LPC0_1:
	add	r0, pc, r0
	ldr	r0, [r0, #4]
	str	r0, [sp, #20]
	mov	r0, #5
	str	r0, [sp, #12]
	mov	r0, #7
	str	r0, [sp, #8]
	bl	__errno_location
	mov	r9, #0
	str	r9, [r0]
	ldr	r6, .LCPI0_2
	ldr	r1, .LCPI0_3
.LPC0_2:
	add	r6, pc, r6
.LPC0_3:
	add	r1, pc, r1
	mov	r0, r6
	bl	popen
	mov	r5, r0
	cmp	r0, #0
	movwne	r5, #1
	bl	__errno_location
	ldr	r3, [r0]
	mov	r2, r5
	ldr	r11, .LCPI0_4
	ldr	r1, .LCPI0_5
.LPC0_4:
	add	r11, pc, r11
.LPC0_5:
	add	r1, pc, r1
	mov	r0, r11
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r0, r6
	ldr	r8, .LCPI0_6
.LPC0_6:
	add	r8, pc, r8
	mov	r1, r8
	bl	popen
	mov	r7, r0
	cmp	r0, #0
	movwne	r7, #1
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_7
	mov	r2, r7
.LPC0_7:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r0, r6
	ldr	r1, .LCPI0_8
.LPC0_8:
	add	r1, pc, r1
	bl	popen
	mov	r7, r0
	cmp	r0, #0
	movwne	r7, #1
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_9
	mov	r2, r7
.LPC0_9:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r0, r6
	ldr	r1, .LCPI0_10
.LPC0_10:
	add	r1, pc, r1
	bl	popen
	mov	r7, r0
	cmp	r0, #0
	movwne	r7, #1
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_11
	mov	r2, r7
.LPC0_11:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r0, r6
	ldr	r1, .LCPI0_12
.LPC0_12:
	add	r1, pc, r1
	bl	popen
	mov	r7, r0
	cmp	r0, #0
	movwne	r7, #1
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_13
	mov	r2, r7
.LPC0_13:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r0, r6
	ldr	r1, .LCPI0_14
.LPC0_14:
	add	r1, pc, r1
	mov	r10, r1
	bl	popen
	mov	r7, r0
	cmp	r0, #0
	movwne	r7, #1
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_15
	mov	r2, r7
.LPC0_15:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r0, r6
	bl	system
	mov	r6, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_16
	mov	r2, r6
.LPC0_16:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r0, #0
	bl	system
	mov	r6, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_17
	mov	r2, r6
.LPC0_17:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	add	r6, sp, #12
	str	r9, [r0]
	mov	r0, r6
	bl	wait
	mov	r7, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_18
	mov	r2, r7
.LPC0_18:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mvn	r0, #0
	mov	r1, r6
	mov	r2, #1
	bl	waitpid
	mov	r6, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_19
	mov	r2, r6
.LPC0_19:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r0, #1
	mov	r1, #0
	mov	r2, #0
	bl	waitpid
	mov	r6, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_20
	mov	r2, r6
.LPC0_20:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	ldr	r0, .LCPI0_21
	movw	r1, #493
.LPC0_21:
	add	r0, pc, r0
	bl	mkdir
	ldr	r4, .LCPI0_22
	mov	r1, r8
.LPC0_22:
	add	r4, pc, r4
	mov	r0, r4
	bl	fopen
	ldr	r7, .LCPI0_23
	mov	r6, r0
	mov	r1, #9
	mov	r2, #1
.LPC0_23:
	add	r7, pc, r7
	mov	r3, r6
	mov	r0, r7
	bl	fwrite
	mov	r0, r6
	bl	pclose
	ldr	r6, .LCPI0_24
	mov	r1, r0
.LPC0_24:
	add	r6, pc, r6
	mov	r0, r6
	bl	printf
	mov	r0, r4
	movw	r1, #493
	bl	chmod
	ldr	r4, .LCPI0_25
	mov	r1, r8
.LPC0_25:
	add	r4, pc, r4
	mov	r0, r4
	bl	fopen
	mov	r5, r0
	mov	r0, r7
	mov	r1, #9
	mov	r2, #1
	mov	r3, r5
	bl	fwrite
	mov	r0, r5
	bl	pclose
	mov	r1, r0
	mov	r0, r6
	bl	printf
	mov	r0, r4
	mov	r1, #420
	bl	chmod
	bl	__errno_location
	str	r9, [r0]
	add	r8, sp, #16
	ldr	r4, .LCPI0_26
	mov	r1, r8
.LPC0_26:
	add	r4, pc, r4
	mov	r0, r4
	bl	execv
	mov	r5, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_27
	mov	r2, r5
.LPC0_27:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r1, r8
	ldr	r0, .LCPI0_28
.LPC0_28:
	add	r0, pc, r0
	bl	execv
	mov	r5, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_29
	mov	r2, r5
.LPC0_29:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r1, r8
	ldr	r7, .LCPI0_30
.LPC0_30:
	add	r7, pc, r7
	mov	r0, r7
	bl	execv
	mov	r5, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_31
	mov	r2, r5
.LPC0_31:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r1, r8
	ldr	r0, .LCPI0_32
.LPC0_32:
	add	r0, pc, r0
	bl	execv
	mov	r5, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_33
	mov	r2, r5
.LPC0_33:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r1, r8
	ldr	r0, .LCPI0_34
.LPC0_34:
	add	r0, pc, r0
	bl	execv
	mov	r5, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_35
	mov	r2, r5
.LPC0_35:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r0, r4
	mov	r1, r10
	mov	r2, #0
	bl	execl
	mov	r5, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_36
	mov	r2, r5
.LPC0_36:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r0, r7
	ldr	r4, .LCPI0_37
	mov	r1, r10
	mov	r2, #0
	mov	r7, r10
.LPC0_37:
	ldr	r4, [pc, r4]
	ldr	r3, [r4]
	bl	execle
	mov	r5, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_38
	mov	r2, r5
.LPC0_38:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r0, r10
	mov	r1, r8
	bl	execvp
	mov	r5, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_39
	mov	r2, r5
.LPC0_39:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r1, r8
	ldr	r0, .LCPI0_40
.LPC0_40:
	add	r0, pc, r0
	bl	execvp
	mov	r5, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_41
	mov	r2, r5
.LPC0_41:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r1, r8
	ldr	r0, .LCPI0_42
.LPC0_42:
	add	r0, pc, r0
	bl	execvp
	mov	r5, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_43
	mov	r2, r5
.LPC0_43:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r1, r8
	ldr	r0, .LCPI0_44
.LPC0_44:
	add	r0, pc, r0
	bl	execvp
	mov	r5, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_45
	mov	r2, r5
.LPC0_45:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r1, r8
	ldr	r0, .LCPI0_46
.LPC0_46:
	add	r0, pc, r0
	bl	execvp
	mov	r5, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_47
	mov	r2, r5
.LPC0_47:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r1, r8
	ldr	r10, .LCPI0_48
.LPC0_48:
	add	r10, pc, r10
	mov	r0, r10
	bl	execvp
	mov	r6, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_49
	mov	r2, r6
.LPC0_49:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r1, r7
	ldr	r0, .LCPI0_50
	mov	r2, #0
.LPC0_50:
	add	r0, pc, r0
	bl	execlp
	mov	r6, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_51
	mov	r2, r6
.LPC0_51:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	ldr	r1, [r4]
	add	r6, sp, #8
	str	r9, [r0]
	mov	r2, #0
	str	r8, [sp]
	mov	r0, r6
	str	r1, [sp, #4]
	mov	r3, #0
	ldr	r1, .LCPI0_52
.LPC0_52:
	add	r1, pc, r1
	bl	posix_spawn
	mov	r5, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_53
	mov	r2, r5
.LPC0_53:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	ldr	r1, [r4]
	mov	r2, #0
	str	r9, [r0]
	mov	r0, r6
	str	r8, [sp]
	mov	r3, #0
	str	r1, [sp, #4]
	ldr	r1, .LCPI0_54
.LPC0_54:
	add	r1, pc, r1
	bl	posix_spawn
	mov	r5, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_55
	mov	r2, r5
.LPC0_55:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	ldr	r1, [r4]
	mov	r2, #0
	str	r9, [r0]
	mov	r0, r6
	str	r8, [sp]
	mov	r3, #0
	str	r1, [sp, #4]
	mov	r1, r7
	bl	posix_spawnp
	mov	r5, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_56
	mov	r2, r5
.LPC0_56:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	ldr	r1, [r4]
	mov	r2, #0
	str	r9, [r0]
	mov	r0, r6
	str	r8, [sp]
	mov	r3, #0
	str	r1, [sp, #4]
	mov	r1, r10
	bl	posix_spawnp
	mov	r5, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_57
	mov	r2, r5
.LPC0_57:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	ldr	r6, .LCPI0_58
	mov	r2, #1
	ldr	r1, .LCPI0_59
.LPC0_58:
	add	r6, pc, r6
.LPC0_59:
	add	r1, pc, r1
	mov	r0, r6
	bl	setenv
	bl	__errno_location
	str	r9, [r0]
	mov	r1, r8
	ldr	r7, .LCPI0_60
.LPC0_60:
	add	r7, pc, r7
	mov	r0, r7
	bl	execvp
	mov	r5, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r4, .LCPI0_61
	mov	r2, r5
.LPC0_61:
	add	r4, pc, r4
	mov	r1, r4
	bl	printf
	mov	r0, #0
	bl	fflush
	bl	__errno_location
	str	r9, [r0]
	mov	r0, r10
	mov	r1, r8
	bl	execvp
	mov	r5, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_62
	mov	r2, r5
.LPC0_62:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	ldr	r1, .LCPI0_63
	mov	r0, r6
	mov	r2, #1
.LPC0_63:
	add	r1, pc, r1
	bl	setenv
	bl	__errno_location
	str	r9, [r0]
	mov	r0, r7
	mov	r1, r8
	bl	execvp
	mov	r5, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	mov	r1, r4
	mov	r2, r5
	bl	printf
	mov	r0, #0
	bl	fflush
	ldr	r1, [sp, #12]
	ldr	r2, [sp, #8]
	ldr	r0, .LCPI0_64
.LPC0_64:
	add	r0, pc, r0
	bl	printf
	bl	__errno_location
	str	r9, [r0]
	bl	fork
	mov	r5, r0
	bl	__errno_location
	ldr	r3, [r0]
	mov	r0, r11
	ldr	r1, .LCPI0_65
	mov	r2, r5
.LPC0_65:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	bl	fflush
	mov	r0, #0
	add	sp, sp, #28
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.1:
.LCPI0_0:
	.long	.L__const.main.words-(.LPC0_0+8)
.LCPI0_1:
	.long	.L__const.main.words-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.1-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.2-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.3-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.4-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.5-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.6-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.7-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.8-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.9-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.10-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.11-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.12-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str-(.LPC0_14+8)
.LCPI0_15:
	.long	.L.str.13-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str.14-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str.15-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.16-(.LPC0_18+8)
.LCPI0_19:
	.long	.L.str.17-(.LPC0_19+8)
.LCPI0_20:
	.long	.L.str.18-(.LPC0_20+8)
.LCPI0_21:
	.long	.L.str.19-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str.20-(.LPC0_22+8)
.LCPI0_23:
	.long	.L.str.52-(.LPC0_23+8)
.LCPI0_24:
	.long	.L.str.53-(.LPC0_24+8)
.LCPI0_25:
	.long	.L.str.21-(.LPC0_25+8)
.LCPI0_26:
	.long	.L.str.22-(.LPC0_26+8)
.LCPI0_27:
	.long	.L.str.23-(.LPC0_27+8)
.LCPI0_28:
	.long	.L.str.24-(.LPC0_28+8)
.LCPI0_29:
	.long	.L.str.25-(.LPC0_29+8)
.LCPI0_30:
	.long	.L.str.26-(.LPC0_30+8)
.LCPI0_31:
	.long	.L.str.27-(.LPC0_31+8)
.LCPI0_32:
	.long	.L.str.28-(.LPC0_32+8)
.LCPI0_33:
	.long	.L.str.29-(.LPC0_33+8)
.LCPI0_34:
	.long	.L.str.30-(.LPC0_34+8)
.LCPI0_35:
	.long	.L.str.31-(.LPC0_35+8)
.LCPI0_36:
	.long	.L.str.32-(.LPC0_36+8)
.LCPI0_37:
.Ltmp0:
	.long	environ(GOT_PREL)-((.LPC0_37+8)-.Ltmp0)
.LCPI0_38:
	.long	.L.str.33-(.LPC0_38+8)
.LCPI0_39:
	.long	.L.str.34-(.LPC0_39+8)
.LCPI0_40:
	.long	.L.str.35-(.LPC0_40+8)
.LCPI0_41:
	.long	.L.str.36-(.LPC0_41+8)
.LCPI0_42:
	.long	.L.str.11-(.LPC0_42+8)
.LCPI0_43:
	.long	.L.str.37-(.LPC0_43+8)
.LCPI0_44:
	.long	.L.str.21-(.LPC0_44+8)
.LCPI0_45:
	.long	.L.str.38-(.LPC0_45+8)
.LCPI0_46:
	.long	.L.str.20-(.LPC0_46+8)
.LCPI0_47:
	.long	.L.str.39-(.LPC0_47+8)
.LCPI0_48:
	.long	.L.str.40-(.LPC0_48+8)
.LCPI0_49:
	.long	.L.str.41-(.LPC0_49+8)
.LCPI0_50:
	.long	.L.str.42-(.LPC0_50+8)
.LCPI0_51:
	.long	.L.str.43-(.LPC0_51+8)
.LCPI0_52:
	.long	.L.str.22-(.LPC0_52+8)
.LCPI0_53:
	.long	.L.str.44-(.LPC0_53+8)
.LCPI0_54:
	.long	.L.str.26-(.LPC0_54+8)
.LCPI0_55:
	.long	.L.str.45-(.LPC0_55+8)
.LCPI0_56:
	.long	.L.str.46-(.LPC0_56+8)
.LCPI0_57:
	.long	.L.str.47-(.LPC0_57+8)
.LCPI0_58:
	.long	.L.str.48-(.LPC0_58+8)
.LCPI0_59:
	.long	.L.str.49-(.LPC0_59+8)
.LCPI0_60:
	.long	.L.str.35-(.LPC0_60+8)
.LCPI0_61:
	.long	.L.str.36-(.LPC0_61+8)
.LCPI0_62:
	.long	.L.str.41-(.LPC0_62+8)
.LCPI0_63:
	.long	.L.str.11-(.LPC0_63+8)
.LCPI0_64:
	.long	.L.str.50-(.LPC0_64+8)
.LCPI0_65:
	.long	.L.str.51-(.LPC0_65+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"x"
	.size	.L.str, 2

	.type	.L__const.main.words,%object    @ @__const.main.words
	.section	.data.rel.ro,"aw",%progbits
	.p2align	3, 0x0
.L__const.main.words:
	.long	.L.str
	.long	0
	.size	.L__const.main.words, 8

	.type	.L.str.1,%object                @ @.str.1
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.1:
	.asciz	"ls"
	.size	.L.str.1, 3

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"r"
	.size	.L.str.2, 2

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"%s = %d, errno %d\n"
	.size	.L.str.3, 19

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"popen(\"ls\", \"r\") != 0"
	.size	.L.str.4, 22

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"w"
	.size	.L.str.5, 2

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"popen(\"ls\", \"w\") != 0"
	.size	.L.str.6, 22

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"re"
	.size	.L.str.7, 3

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"popen(\"ls\", \"re\") != 0"
	.size	.L.str.8, 23

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"rw"
	.size	.L.str.9, 3

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"popen(\"ls\", \"rw\") != 0"
	.size	.L.str.10, 23

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.zero	1
	.size	.L.str.11, 1

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"popen(\"ls\", \"\") != 0"
	.size	.L.str.12, 21

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"popen(\"ls\", \"x\") != 0"
	.size	.L.str.13, 22

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"system(\"ls\")"
	.size	.L.str.14, 13

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"system(0)"
	.size	.L.str.15, 10

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"wait(&status)"
	.size	.L.str.16, 14

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"waitpid(-1, &status, 1)"
	.size	.L.str.17, 24

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"waitpid(1, 0, 0)"
	.size	.L.str.18, 17

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"bin"
	.size	.L.str.19, 4

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"bin/script"
	.size	.L.str.20, 11

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"bin/text"
	.size	.L.str.21, 9

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"/bin/x"
	.size	.L.str.22, 7

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"execv(\"/bin/x\", words)"
	.size	.L.str.23, 23

	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"/bin/text"
	.size	.L.str.24, 10

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"execv(\"/bin/text\", words)"
	.size	.L.str.25, 26

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"/bin/script"
	.size	.L.str.26, 12

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"execv(\"/bin/script\", words)"
	.size	.L.str.27, 28

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"/bin"
	.size	.L.str.28, 5

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"execv(\"/bin\", words)"
	.size	.L.str.29, 21

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"/bin/text/x"
	.size	.L.str.30, 12

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"execv(\"/bin/text/x\", words)"
	.size	.L.str.31, 28

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"execl(\"/bin/x\", \"x\", (char *)0)"
	.size	.L.str.32, 32

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"execle(\"/bin/script\", \"x\", (char *)0, environ)"
	.size	.L.str.33, 47

	.type	.L.str.34,%object               @ @.str.34
.L.str.34:
	.asciz	"execvp(\"x\", words)"
	.size	.L.str.34, 19

	.type	.L.str.35,%object               @ @.str.35
.L.str.35:
	.asciz	"text"
	.size	.L.str.35, 5

	.type	.L.str.36,%object               @ @.str.36
.L.str.36:
	.asciz	"execvp(\"text\", words)"
	.size	.L.str.36, 22

	.type	.L.str.37,%object               @ @.str.37
.L.str.37:
	.asciz	"execvp(\"\", words)"
	.size	.L.str.37, 18

	.type	.L.str.38,%object               @ @.str.38
.L.str.38:
	.asciz	"execvp(\"bin/text\", words)"
	.size	.L.str.38, 26

	.type	.L.str.39,%object               @ @.str.39
.L.str.39:
	.asciz	"execvp(\"bin/script\", words)"
	.size	.L.str.39, 28

	.type	.L.str.40,%object               @ @.str.40
.L.str.40:
	.asciz	"script"
	.size	.L.str.40, 7

	.type	.L.str.41,%object               @ @.str.41
.L.str.41:
	.asciz	"execvp(\"script\", words)"
	.size	.L.str.41, 24

	.type	.L.str.42,%object               @ @.str.42
.L.str.42:
	.asciz	"./x"
	.size	.L.str.42, 4

	.type	.L.str.43,%object               @ @.str.43
.L.str.43:
	.asciz	"execlp(\"./x\", \"x\", (char *)0)"
	.size	.L.str.43, 30

	.type	.L.str.44,%object               @ @.str.44
.L.str.44:
	.asciz	"posix_spawn(&id, \"/bin/x\", 0, 0, words, environ)"
	.size	.L.str.44, 49

	.type	.L.str.45,%object               @ @.str.45
.L.str.45:
	.asciz	"posix_spawn(&id, \"/bin/script\", 0, 0, words, environ)"
	.size	.L.str.45, 54

	.type	.L.str.46,%object               @ @.str.46
.L.str.46:
	.asciz	"posix_spawnp(&id, \"x\", 0, 0, words, environ)"
	.size	.L.str.46, 45

	.type	.L.str.47,%object               @ @.str.47
.L.str.47:
	.asciz	"posix_spawnp(&id, \"script\", 0, 0, words, environ)"
	.size	.L.str.47, 50

	.type	.L.str.48,%object               @ @.str.48
.L.str.48:
	.asciz	"PATH"
	.size	.L.str.48, 5

	.type	.L.str.49,%object               @ @.str.49
.L.str.49:
	.asciz	"/none::bin/"
	.size	.L.str.49, 12

	.type	.L.str.50,%object               @ @.str.50
.L.str.50:
	.asciz	"%d %d\n"
	.size	.L.str.50, 7

	.type	.L.str.51,%object               @ @.str.51
.L.str.51:
	.asciz	"fork()"
	.size	.L.str.51, 7

	.type	.L.str.52,%object               @ @.str.52
.L.str.52:
	.asciz	"a script\n"
	.size	.L.str.52, 10

	.type	.L.str.53,%object               @ @.str.53
.L.str.53:
	.asciz	"pclose %d\n"
	.size	.L.str.53, 11

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

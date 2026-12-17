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
	.file	"forks_in_handlers.cpp"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#196
	sub	sp, sp, #196
	add	r4, sp, #56
	mov	r1, #0
	add	r5, r4, #4
	mov	r2, #136
	mov	r0, r5
	bl	memset
	ldr	r0, .LCPI0_0
	mov	r1, r4
	mov	r2, #0
	mov	r4, #0
.LPC0_0:
	add	r0, pc, r0
	str	r0, [sp, #56]
	mov	r0, #10
	bl	sigaction
	ldr	r0, .LCPI0_1
.LPC0_1:
	add	r0, pc, r0
	str	r4, [r0]
	ldr	r10, .LCPI0_2
.LPC0_2:
	ldr	r10, [pc, r10]
	ldr	r0, [r10]
	bl	fflush
	bl	fork
	ldr	r1, .LCPI0_3
	cmp	r0, #0
.LPC0_3:
	add	r1, pc, r1
	str	r0, [r1]
	beq	.LBB0_29
@ %bb.1:
	str	r5, [sp, #16]                   @ 4-byte Spill
	ldr	r0, .LCPI0_4
.LPC0_4:
	ldr	r0, [pc, r0]
	cmp	r0, #0
	beq	.LBB0_3
@ %bb.2:
	movw	r7, #0
	mov	r0, #0
	movt	r7, #16368
	str	r0, [sp, #20]                   @ 4-byte Spill
	mov	r9, #0
	mov	r5, r7
	mov	r8, #0
	mov	r11, #0
	mov	r2, #0
	mov	r3, r7
	mov	r6, #0
	mov	r4, r7
	b	.LBB0_10
.LBB0_3:
	movw	r8, #0
	movw	r10, #0
	movt	r8, #16368
	mov	r4, #0
	mov	r6, #1
	movt	r10, #16412
	mov	r7, r8
	mov	r9, #0
	mov	r5, r8
	mov	r11, #0
.LBB0_4:                                @ =>This Inner Loop Header: Depth=1
	movw	r3, #0
	mov	r0, r9
	mov	r1, r5
	mov	r2, #0
	movt	r3, #16392
	bl	__aeabi_ddiv
	mov	r2, #0
	mov	r3, r8
	bl	__aeabi_dadd
	mov	r9, r0
	mov	r5, r1
	mov	r0, r4
	mov	r1, r7
	mov	r2, #0
	mov	r3, r10
	bl	__aeabi_ddiv
	add	r6, r6, #1
	mov	r7, r0
	mov	r4, r1
	mov	r0, r6
	bl	__aeabi_ui2d
	mov	r2, r0
	mov	r3, r1
	mov	r0, r7
	mov	r1, r4
	bl	__aeabi_dadd
	mov	r7, r1
	ldr	r1, .LCPI0_6
	mov	r4, r0
	rsb	r0, r11, r11, lsl #5
	add	r11, r6, r0
.LPC0_6:
	ldr	r1, [pc, r1]
	cmp	r1, #0
	beq	.LBB0_4
@ %bb.5:
	cmp	r6, #2
	add	r0, r6, r0
	str	r4, [sp, #20]                   @ 4-byte Spill
	str	r0, [sp, #12]                   @ 4-byte Spill
	bhs	.LBB0_7
@ %bb.6:
	ldr	r10, .LCPI0_5
	movw	r3, #0
	movt	r3, #16368
	mov	r11, #0
	mov	r2, #0
	mov	r6, #0
.LPC0_5:
	ldr	r10, [pc, r10]
	mov	r4, r3
	ldr	r8, [sp, #12]                   @ 4-byte Reload
	b	.LBB0_10
.LBB0_7:
	movw	r3, #0
	str	r5, [sp, #8]                    @ 4-byte Spill
	add	r5, r6, #1
	movt	r3, #16368
	cmp	r5, #3
	mov	r6, #0
	movls	r5, #3
	mov	r10, #2
	mov	r4, r3
	mov	r2, #0
	mov	r8, #0
	str	r9, [sp, #4]                    @ 4-byte Spill
.LBB0_8:                                @ =>This Inner Loop Header: Depth=1
	mov	r1, r3
	movw	r3, #0
	mov	r0, r2
	mov	r2, #0
	movt	r3, #16392
	bl	__aeabi_ddiv
	movw	r3, #0
	mov	r2, #0
	movt	r3, #16368
	bl	__aeabi_dadd
	movw	r3, #0
	mov	r9, r0
	mov	r11, r1
	mov	r0, r6
	mov	r1, r4
	mov	r2, #0
	movt	r3, #16412
	bl	__aeabi_ddiv
	mov	r6, r0
	mov	r0, r10
	mov	r4, r1
	bl	__aeabi_ui2d
	mov	r2, r0
	mov	r3, r1
	mov	r0, r6
	mov	r1, r4
	bl	__aeabi_dadd
	mov	r6, r0
	rsb	r0, r8, r8, lsl #5
	add	r8, r10, r0
	add	r10, r10, #1
	mov	r2, r9
	mov	r3, r11
	mov	r4, r1
	cmp	r5, r10
	bne	.LBB0_8
@ %bb.9:
	add	r0, r0, r10
	ldr	r10, .LCPI0_7
	sub	r11, r0, #1
.LPC0_7:
	ldr	r10, [pc, r10]
	ldr	r8, [sp, #12]                   @ 4-byte Reload
	ldr	r9, [sp, #4]                    @ 4-byte Reload
	ldr	r5, [sp, #8]                    @ 4-byte Reload
.LBB0_10:
	mov	r0, r9
	mov	r1, r5
	bl	__aeabi_dcmpeq
	mov	r5, r0
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	mov	r1, r7
	mov	r2, r6
	mov	r3, r4
	bl	__aeabi_dcmpeq
	cmp	r5, #0
	mov	r3, r0
	movwne	r5, #1
	cmp	r0, #0
	sub	r0, r8, r11
	movwne	r3, #1
	clz	r0, r0
	mov	r2, r5
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_8
.LPC0_8:
	add	r0, pc, r0
	bl	printf
	bl	_ZL4donev
	ldr	r11, .LCPI0_9
	mov	r5, #0
.LPC0_9:
	add	r11, pc, r11
	str	r5, [r11]
	ldr	r0, [r10]
	bl	fflush
	bl	fork
	ldr	r7, .LCPI0_10
	cmp	r0, #0
.LPC0_10:
	add	r7, pc, r7
	str	r0, [r7]
	beq	.LBB0_29
@ %bb.11:
	bl	pause
	mov	r4, r0
	bl	__errno_location
	mov	r8, r0
	ldr	r0, [r0]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_11
	mov	r1, r4
.LPC0_11:
	add	r0, pc, r0
	bl	printf
	bl	_ZL4donev
	str	r5, [r11]
	ldr	r0, [r10]
	bl	fflush
	bl	fork
	str	r0, [r7]
	cmp	r0, #0
	ldr	r6, [sp, #16]                   @ 4-byte Reload
	ldr	r9, .LCPI0_12
.LPC0_12:
	add	r9, pc, r9
	beq	.LBB0_29
@ %bb.12:
	mov	r0, #5
	add	r1, sp, #40
	str	r0, [sp, #48]
	add	r0, sp, #48
	mov	r5, #0
	str	r5, [sp, #52]
	str	r5, [sp, #44]
	str	r5, [sp, #40]
	bl	nanosleep
	mov	r4, r0
	ldr	r0, [r8]
	bl	strerror
	mov	r2, r0
	ldr	r0, [sp, #40]
	mov	r1, r4
	sub	r0, r0, #4
	clz	r0, r0
	lsr	r3, r0, #5
	ldr	r0, .LCPI0_13
.LPC0_13:
	add	r0, pc, r0
	bl	printf
	bl	_ZL4donev
	mov	r0, #45
	strb	r0, [sp, #31]
	add	r0, sp, #32
	bl	pipe
	str	r5, [r11]
	ldr	r0, [r10]
	bl	fflush
	bl	fork
	cmp	r0, #0
	str	r0, [r7]
	beq	.LBB0_29
@ %bb.13:
	ldr	r0, [sp, #32]
	add	r1, sp, #31
	mov	r2, #1
	bl	read
	mov	r4, r0
	ldr	r0, [r8]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_14
	mov	r1, r4
.LPC0_14:
	add	r0, pc, r0
	bl	printf
	bl	_ZL4donev
	str	r5, [r11]
	ldr	r0, [r10]
	bl	fflush
	bl	fork
	cmp	r0, #0
	str	r0, [r7]
	beq	.LBB0_29
@ %bb.14:
	ldr	r0, [sp, #36]
	movw	r4, #34464
	ldr	r1, .LCPI0_15
	movt	r4, #1
	mov	r2, r4
.LPC0_15:
	add	r1, pc, r1
	bl	write
	mov	r5, r0
	ldr	r0, .LCPI0_16
	mov	r1, r5
.LPC0_16:
	add	r0, pc, r0
	bl	printf
	bl	_ZL4donev
	cmp	r5, #1
	blt	.LBB0_17
@ %bb.15:
	ldr	r7, .LCPI0_17
.LPC0_17:
	add	r7, pc, r7
.LBB0_16:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, [sp, #32]
	mov	r1, r7
	mov	r2, r4
	bl	read
	sub	r5, r5, r0
	cmp	r5, #0
	bgt	.LBB0_16
.LBB0_17:
	mov	r0, r6
	mov	r1, #0
	mov	r2, #136
	mov	r4, #0
	bl	memset
	add	r7, sp, #56
	mov	r0, #268435456
	str	r0, [sp, #188]
	mov	r0, #10
	mov	r1, r7
	mov	r2, #0
	str	r9, [sp, #56]
	bl	sigaction
	ldr	r0, [r10]
	bl	fflush
	str	r4, [r11]
	bl	fork
	ldr	r5, .LCPI0_18
	cmp	r0, #0
.LPC0_18:
	add	r5, pc, r5
	str	r0, [r5]
	beq	.LBB0_31
@ %bb.18:
	ldr	r0, [sp, #32]
	add	r1, sp, #31
	mov	r2, #1
	bl	read
	ldrb	r2, [sp, #31]
	mov	r1, r0
	ldr	r3, .LCPI0_19
.LPC0_19:
	ldr	r3, [pc, r3]
	ldr	r0, .LCPI0_20
.LPC0_20:
	add	r0, pc, r0
	bl	printf
	bl	_ZL4donev
	str	r4, [r11]
	ldr	r0, [r10]
	bl	fflush
	bl	fork
	cmp	r0, #0
	str	r0, [r5]
	beq	.LBB0_32
@ %bb.19:
	add	r1, sp, #24
	mov	r2, #0
	mov	r5, #0
	bl	waitpid
	mov	r4, r0
	ldr	r0, .LCPI0_21
.LPC0_21:
	ldr	r0, [pc, r0]
	cmp	r0, #0
	beq	.LBB0_21
@ %bb.20:
	ldr	r0, [r8]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_22
	mov	r1, r4
.LPC0_22:
	add	r0, pc, r0
	bl	printf
	bl	_ZL4donev
.LBB0_21:
	ldr	r0, .LCPI0_23
.LPC0_23:
	ldr	r0, [pc, r0]
	ldr	r2, .LCPI0_24
	sub	r0, r4, r0
	clz	r0, r0
.LPC0_24:
	ldr	r2, [pc, r2]
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_25
.LPC0_25:
	add	r0, pc, r0
	bl	printf
	mov	r0, r6
	mov	r1, #0
	mov	r2, #136
	bl	memset
	mov	r0, #10
	mov	r1, r7
	mov	r2, #0
	str	r9, [sp, #56]
	bl	sigaction
	mov	r0, r6
	mov	r1, #0
	mov	r2, #136
	bl	memset
	ldr	r4, .LCPI0_26
	mov	r0, #10
	mov	r1, r7
	mov	r2, #0
.LPC0_26:
	add	r4, pc, r4
	str	r4, [sp, #56]
	bl	sigaction
	mov	r0, r6
	mov	r1, #0
	mov	r2, #136
	bl	memset
	mov	r0, #12
	mov	r1, r7
	mov	r2, #0
	str	r4, [sp, #56]
	bl	sigaction
	ldr	r0, .LCPI0_27
.LPC0_27:
	add	r0, pc, r0
	str	r5, [r0]
	str	r5, [r11]
	ldr	r0, [r10]
	bl	fflush
	bl	fork
	ldr	r1, .LCPI0_28
	cmp	r0, #0
.LPC0_28:
	add	r1, pc, r1
	str	r0, [r1]
	bne	.LBB0_23
	b	.LBB0_29
.LBB0_22:                               @   in Loop: Header=BB0_23 Depth=1
	bl	pause
.LBB0_23:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI0_29
.LPC0_29:
	ldr	r0, [pc, r0]
	cmp	r0, #0
	beq	.LBB0_22
@ %bb.24:                               @   in Loop: Header=BB0_23 Depth=1
	ldr	r0, .LCPI0_30
.LPC0_30:
	ldr	r0, [pc, r0]
	cmp	r0, #0
	bne	.LBB0_22
@ %bb.25:
	ldr	r1, .LCPI0_31
.LPC0_31:
	ldr	r1, [pc, r1]
	ldr	r0, .LCPI0_32
.LPC0_32:
	add	r0, pc, r0
	bl	printf
	bl	_ZL4donev
	bl	_ZL6leavesv
	mov	r0, r6
	mov	r1, #0
	mov	r2, #136
	mov	r4, #0
	bl	memset
	mov	r0, #10
	mov	r1, r7
	mov	r2, #0
	str	r9, [sp, #56]
	bl	sigaction
	str	r4, [r11]
	ldr	r0, [r10]
	bl	fflush
	bl	fork
	ldr	r1, .LCPI0_33
	cmp	r0, #0
.LPC0_33:
	add	r1, pc, r1
	str	r0, [r1]
	beq	.LBB0_29
.LBB0_26:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI0_34
.LPC0_34:
	ldr	r0, [pc, r0]
	cmp	r0, #0
	beq	.LBB0_26
@ %bb.27:
	ldr	r0, .LCPI0_35
.LPC0_35:
	ldr	r0, [pc, r0]
	cmp	r0, #0
	bne	.LBB0_33
@ %bb.28:
	ldr	r0, .LCPI0_42
.LPC0_42:
	add	r0, pc, r0
	bl	printf
	bl	_ZL4donev
	mov	r0, r6
	mov	r1, #0
	mov	r2, #136
	bl	memset
	mov	r0, #12
	mov	r1, r7
	mov	r2, #0
	str	r9, [sp, #56]
	bl	sigaction
	add	r4, sp, #56
	mov	r0, r4
	bl	sigemptyset
	mov	r0, r4
	mov	r1, #12
	bl	sigaddset
	ldr	r2, .LCPI0_43
	add	r0, sp, #48
	mov	r1, #0
	mov	r3, #0
.LPC0_43:
	add	r2, pc, r2
	bl	pthread_create
	mov	r0, #0
	mov	r1, r4
	mov	r2, #0
	bl	pthread_sigmask
	ldr	r0, [sp, #48]
	add	r1, sp, #40
	bl	pthread_join
	ldr	r0, [sp, #40]
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_44
.LPC0_44:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	add	sp, sp, #196
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB0_29:
	mov	r0, #20
	bl	_ZL3napi
	bl	getppid
	mov	r1, #10
	bl	kill
	mov	r0, #0
.LBB0_30:
	bl	_ZL3napi
	mov	r0, #0
	bl	_exit
.LBB0_31:
	mov	r0, #20
	bl	_ZL3napi
	bl	getppid
	mov	r1, #10
	bl	kill
	mov	r0, #60
	bl	_ZL3napi
	ldr	r0, [sp, #36]
	mov	r2, #2
	ldr	r1, .LCPI0_45
.LPC0_45:
	add	r1, pc, r1
	bl	write
	mov	r0, #0
	bl	_exit
.LBB0_32:
	mov	r0, #20
	bl	_ZL3napi
	bl	getppid
	mov	r1, #10
	bl	kill
	mov	r0, #60
	b	.LBB0_30
.LBB0_33:
	mov	r0, #10
	mov	r1, #0
	bl	_ZL4pokeiii
	bl	pause
	mov	r4, r0
	ldr	r0, [r8]
	bl	strerror
	ldr	r3, .LCPI0_36
	mov	r2, r0
	mov	r1, r4
.LPC0_36:
	ldr	r3, [pc, r3]
	ldr	r0, .LCPI0_37
.LPC0_37:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_38
.LPC0_38:
	ldr	r0, [pc, r0]
	cmp	r0, #2
	bleq	_ZL4donev
	ldr	r0, .LCPI0_39
.LPC0_39:
	ldr	r0, [pc, r0]
	bl	_ZL5endedi
	ldr	r1, .LCPI0_40
	mov	r2, r0
.LPC0_40:
	ldr	r1, [pc, r1]
	ldr	r0, .LCPI0_41
.LPC0_41:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [r10]
	bl	fflush
	mov	r0, #9
	bl	_exit
	.p2align	2
@ %bb.34:
.LCPI0_0:
	.long	_ZL6splitsi-(.LPC0_0+8)
.LCPI0_1:
	.long	_ZL5count-(.LPC0_1+8)
.LCPI0_2:
.Ltmp0:
	.long	stdout(GOT_PREL)-((.LPC0_2+8)-.Ltmp0)
.LCPI0_3:
	.long	_ZL5poker-(.LPC0_3+8)
.LCPI0_4:
	.long	_ZL5count-(.LPC0_4+8)
.LCPI0_5:
.Ltmp1:
	.long	stdout(GOT_PREL)-((.LPC0_5+8)-.Ltmp1)
.LCPI0_6:
	.long	_ZL5count-(.LPC0_6+8)
.LCPI0_7:
.Ltmp2:
	.long	stdout(GOT_PREL)-((.LPC0_7+8)-.Ltmp2)
.LCPI0_8:
	.long	.L.str-(.LPC0_8+8)
.LCPI0_9:
	.long	_ZL5count-(.LPC0_9+8)
.LCPI0_10:
	.long	_ZL5poker-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.3-(.LPC0_11+8)
.LCPI0_12:
	.long	_ZL6splitsi-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.4-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.5-(.LPC0_14+8)
.LCPI0_15:
	.long	_ZZL5waitsvE4many-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str.6-(.LPC0_16+8)
.LCPI0_17:
	.long	_ZZL5waitsvE4many-(.LPC0_17+8)
.LCPI0_18:
	.long	_ZL5poker-(.LPC0_18+8)
.LCPI0_19:
	.long	_ZL5count-(.LPC0_19+8)
.LCPI0_20:
	.long	.L.str.8-(.LPC0_20+8)
.LCPI0_21:
	.long	_ZL4copy-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str.9-(.LPC0_22+8)
.LCPI0_23:
	.long	_ZL5poker-(.LPC0_23+8)
.LCPI0_24:
	.long	_ZL6status-(.LPC0_24+8)
.LCPI0_25:
	.long	.L.str.10-(.LPC0_25+8)
.LCPI0_26:
	.long	_ZL6withini-(.LPC0_26+8)
.LCPI0_27:
	.long	_ZL7deepest-(.LPC0_27+8)
.LCPI0_28:
	.long	_ZL5poker-(.LPC0_28+8)
.LCPI0_29:
	.long	_ZL7deepest-(.LPC0_29+8)
.LCPI0_30:
	.long	_ZL5depth-(.LPC0_30+8)
.LCPI0_31:
	.long	_ZL5depth-(.LPC0_31+8)
.LCPI0_32:
	.long	.L.str.11-(.LPC0_32+8)
.LCPI0_33:
	.long	_ZL5poker-(.LPC0_33+8)
.LCPI0_34:
	.long	_ZL5count-(.LPC0_34+8)
.LCPI0_35:
	.long	_ZL4copy-(.LPC0_35+8)
.LCPI0_36:
	.long	_ZL4copy-(.LPC0_36+8)
.LCPI0_37:
	.long	.L.str.16-(.LPC0_37+8)
.LCPI0_38:
	.long	_ZL4copy-(.LPC0_38+8)
.LCPI0_39:
	.long	_ZL5poker-(.LPC0_39+8)
.LCPI0_40:
	.long	_ZL6status-(.LPC0_40+8)
.LCPI0_41:
	.long	.L.str.17-(.LPC0_41+8)
.LCPI0_42:
	.long	.L.str.18-(.LPC0_42+8)
.LCPI0_43:
	.long	_ZL5worksPv-(.LPC0_43+8)
.LCPI0_44:
	.long	.L.str.19-(.LPC0_44+8)
.LCPI0_45:
	.long	.L.str.7-(.LPC0_45+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL6leavesv
	.type	_ZL6leavesv,%function
	.code	32                              @ @_ZL6leavesv
_ZL6leavesv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#276
	sub	sp, sp, #276
	add	r8, sp, #136
	mov	r4, #0
	add	r6, r8, #4
	mov	r2, #136
	mov	r1, r4
	mov	r0, r6
	bl	memset
	ldr	r0, .LCPI1_0
	mov	r1, r8
	mov	r2, r4
.LPC1_0:
	add	r0, pc, r0
	str	r0, [sp, #136]
	mov	r0, #10
	bl	sigaction
	ldr	r0, .LCPI1_1
	mov	r1, #1
.LPC1_1:
	add	r0, pc, r0
	bl	__sigsetjmp
	ldr	r11, .LCPI1_2
	cmp	r0, #0
	ldr	r10, .LCPI1_3
.LPC1_2:
	add	r11, pc, r11
.LPC1_3:
	add	r10, pc, r10
	bne	.LBB1_4
@ %bb.1:
	str	r4, [r11]
	mov	r5, r0
	ldr	r0, .LCPI1_4
.LPC1_4:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	bl	fork
	cmp	r0, #0
	str	r0, [r10]
	beq	.LBB1_6
@ %bb.2:
	mov	r0, r5
.LBB1_3:                                @ =>This Inner Loop Header: Depth=1
	ldr	r1, .LCPI1_5
.LPC1_5:
	ldr	r1, [pc, r1]
	cmp	r1, #0
	beq	.LBB1_3
.LBB1_4:
	add	r5, sp, #8
	mov	r7, r0
	mov	r0, r4
	mov	r1, r4
	mov	r2, r5
	bl	sigprocmask
	mov	r9, #10
	mov	r0, r5
	mov	r1, r9
	bl	sigismember
	mov	r2, r0
	ldr	r0, .LCPI1_6
	mov	r1, r7
.LPC1_6:
	add	r0, pc, r0
	bl	printf
	bl	_ZL4donev
	mov	r5, #136
	mov	r0, r6
	mov	r1, r4
	mov	r2, r5
	bl	memset
	ldr	r0, .LCPI1_7
	mov	r1, r8
	mov	r2, r4
.LPC1_7:
	add	r0, pc, r0
	str	r0, [sp, #136]
	mov	r0, r9
	bl	sigaction
	mov	r0, r6
	mov	r1, r4
	mov	r2, r5
	bl	memset
	ldr	r0, .LCPI1_8
	mov	r1, r8
	mov	r2, r4
.LPC1_8:
	add	r0, pc, r0
	str	r0, [sp, #136]
	mov	r0, #12
	bl	sigaction
	str	r4, [r11]
	ldr	r0, .LCPI1_9
.LPC1_9:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	bl	fork
	cmp	r0, #0
	str	r0, [r10]
	beq	.LBB1_6
@ %bb.5:
	mov	r4, r0
	bl	pause
	str	r4, [r10]
	ldr	r0, .LCPI1_10
.LPC1_10:
	add	r0, pc, r0
	bl	printf
	bl	_ZL4donev
	add	sp, sp, #276
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB1_6:
	mov	r0, #20
	bl	_ZL3napi
	bl	getppid
	mov	r1, #10
	bl	kill
	mov	r4, #0
	mov	r0, r4
	bl	_ZL3napi
	mov	r0, r4
	bl	_exit
	.p2align	2
@ %bb.7:
.LCPI1_0:
	.long	_ZL5leapsi-(.LPC1_0+8)
.LCPI1_1:
	.long	_ZL7outside-(.LPC1_1+8)
.LCPI1_2:
	.long	_ZL5count-(.LPC1_2+8)
.LCPI1_3:
	.long	_ZL5poker-(.LPC1_3+8)
.LCPI1_4:
.Ltmp3:
	.long	stdout(GOT_PREL)-((.LPC1_4+8)-.Ltmp3)
.LCPI1_5:
	.long	_ZL5count-(.LPC1_5+8)
.LCPI1_6:
	.long	.L.str.13-(.LPC1_6+8)
.LCPI1_7:
	.long	_ZL5outeri-(.LPC1_7+8)
.LCPI1_8:
	.long	_ZL5inneri-(.LPC1_8+8)
.LCPI1_9:
.Ltmp4:
	.long	stdout(GOT_PREL)-((.LPC1_9+8)-.Ltmp4)
.LCPI1_10:
	.long	.L.str.14-(.LPC1_10+8)
.Lfunc_end1:
	.size	_ZL6leavesv, .Lfunc_end1-_ZL6leavesv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL6splitsi
	.type	_ZL6splitsi,%function
	.code	32                              @ @_ZL6splitsi
_ZL6splitsi:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	bl	__errno_location
	mov	r4, r0
	ldr	r7, [r0]
	ldr	r0, .LCPI2_0
.LPC2_0:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI2_1
	add	r0, r0, #1
.LPC2_1:
	add	r1, pc, r1
	str	r0, [r1]
	ldr	r0, .LCPI2_2
.LPC2_2:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB2_5
@ %bb.1:
	add	r6, sp, #4
	mov	r5, r0
.LBB2_2:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r6
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB2_6
@ %bb.3:                                @   in Loop: Header=BB2_2 Depth=1
	ldr	r0, [r4]
	cmp	r0, #4
	beq	.LBB2_2
@ %bb.4:
	rsb	r0, r0, #0
	b	.LBB2_7
.LBB2_5:
	ldr	r0, .LCPI2_3
.LPC2_3:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI2_4
	add	r0, r0, #1
.LPC2_4:
	add	r1, pc, r1
	b	.LBB2_8
.LBB2_6:
	ldr	r1, [sp, #4]
	ubfx	r0, r1, #8, #8
	ands	r1, r1, #127
	addne	r0, r1, #1000
.LBB2_7:
	ldr	r1, .LCPI2_5
.LPC2_5:
	add	r1, pc, r1
.LBB2_8:
	str	r0, [r1]
	str	r7, [r4]
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.9:
.LCPI2_0:
	.long	_ZL5count-(.LPC2_0+8)
.LCPI2_1:
	.long	_ZL5count-(.LPC2_1+8)
.LCPI2_2:
.Ltmp5:
	.long	stdout(GOT_PREL)-((.LPC2_2+8)-.Ltmp5)
.LCPI2_3:
	.long	_ZL4copy-(.LPC2_3+8)
.LCPI2_4:
	.long	_ZL4copy-(.LPC2_4+8)
.LCPI2_5:
	.long	_ZL6status-(.LPC2_5+8)
.Lfunc_end2:
	.size	_ZL6splitsi, .Lfunc_end2-_ZL6splitsi
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4pokeiii
	.type	_ZL4pokeiii,%function
	.code	32                              @ @_ZL4pokeiii
_ZL4pokeiii:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	mov	r5, r0
	ldr	r0, .LCPI3_0
	mov	r4, r1
	mov	r1, #0
.LPC3_0:
	add	r0, pc, r0
	str	r1, [r0]
	ldr	r0, .LCPI3_1
.LPC3_1:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	bl	fork
	ldr	r1, .LCPI3_2
	cmp	r0, #0
.LPC3_2:
	add	r1, pc, r1
	str	r0, [r1]
	popne	{r4, r5, r11, pc}
.LBB3_1:
	mov	r0, #20
	bl	_ZL3napi
	bl	getppid
	mov	r1, r5
	bl	kill
	mov	r0, r4
	bl	_ZL3napi
	mov	r0, #0
	bl	_exit
	.p2align	2
@ %bb.2:
.LCPI3_0:
	.long	_ZL5count-(.LPC3_0+8)
.LCPI3_1:
.Ltmp6:
	.long	stdout(GOT_PREL)-((.LPC3_1+8)-.Ltmp6)
.LCPI3_2:
	.long	_ZL5poker-(.LPC3_2+8)
.Lfunc_end3:
	.size	_ZL4pokeiii, .Lfunc_end3-_ZL4pokeiii
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4donev
	.type	_ZL4donev,%function
	.code	32                              @ @_ZL4donev
_ZL4donev:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#8
	sub	sp, sp, #8
	ldr	r0, .LCPI4_0
.LPC4_0:
	ldr	r0, [pc, r0]
	cmp	r0, #0
	bne	.LBB4_7
@ %bb.1:
	ldr	r5, .LCPI4_1
	add	r6, sp, #4
.LPC4_1:
	ldr	r5, [pc, r5]
	ldr	r4, .LCPI4_2
.LPC4_2:
	ldr	r4, [pc, r4]
.LBB4_2:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r6
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB4_5
@ %bb.3:                                @   in Loop: Header=BB4_2 Depth=1
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	beq	.LBB4_2
@ %bb.4:
	rsb	r2, r0, #0
	b	.LBB4_6
.LBB4_5:
	ldr	r0, [sp, #4]
	ubfx	r2, r0, #8, #8
	ands	r0, r0, #127
	addne	r2, r0, #1000
.LBB4_6:
	ldr	r0, .LCPI4_3
	mov	r1, r4
.LPC4_3:
	add	r0, pc, r0
	bl	printf
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}
.LBB4_7:
	ldr	r0, .LCPI4_4
.LPC4_4:
	add	r0, pc, r0
	bl	puts
	ldr	r0, .LCPI4_5
.LPC4_5:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	ldr	r0, .LCPI4_6
.LPC4_6:
	ldr	r0, [pc, r0]
	add	r0, r0, #30
	bl	_exit
	.p2align	2
@ %bb.8:
.LCPI4_0:
	.long	_ZL4copy-(.LPC4_0+8)
.LCPI4_1:
	.long	_ZL5poker-(.LPC4_1+8)
.LCPI4_2:
	.long	_ZL6status-(.LPC4_2+8)
.LCPI4_3:
	.long	.L.str.2-(.LPC4_3+8)
.LCPI4_4:
	.long	.Lstr-(.LPC4_4+8)
.LCPI4_5:
.Ltmp7:
	.long	stdout(GOT_PREL)-((.LPC4_5+8)-.Ltmp7)
.LCPI4_6:
	.long	_ZL4copy-(.LPC4_6+8)
.Lfunc_end4:
	.size	_ZL4donev, .Lfunc_end4-_ZL4donev
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL5endedi
	.type	_ZL5endedi,%function
	.code	32                              @ @_ZL5endedi
_ZL5endedi:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	add	r5, sp, #4
	mov	r4, r0
.LBB5_1:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB5_4
@ %bb.2:                                @   in Loop: Header=BB5_1 Depth=1
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	beq	.LBB5_1
@ %bb.3:
	rsb	r0, r0, #0
	add	sp, sp, #8
	pop	{r4, r5, r11, pc}
.LBB5_4:
	ldr	r1, [sp, #4]
	ubfx	r0, r1, #8, #8
	ands	r1, r1, #127
	addne	r0, r1, #1000
	add	sp, sp, #8
	pop	{r4, r5, r11, pc}
.Lfunc_end5:
	.size	_ZL5endedi, .Lfunc_end5-_ZL5endedi
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL3napi
	.type	_ZL3napi,%function
	.code	32                              @ @_ZL3napi
_ZL3napi:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r1, #0
	mov	r4, sp
	str	r1, [sp]
	movw	r1, #19923
	movt	r1, #4194
	umull	r1, r2, r0, r1
	lsr	r1, r2, #6
	mov	r2, #1000
	mls	r0, r1, r2, r0
	movw	r1, #16960
	movt	r1, #15
	mul	r0, r0, r1
	str	r0, [sp, #4]
.LBB6_1:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r4
	bl	nanosleep
	cmp	r0, #0
	beq	.LBB6_3
@ %bb.2:                                @   in Loop: Header=BB6_1 Depth=1
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	beq	.LBB6_1
.LBB6_3:
	add	sp, sp, #8
	pop	{r4, pc}
.Lfunc_end6:
	.size	_ZL3napi, .Lfunc_end6-_ZL3napi
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL6withini
	.type	_ZL6withini,%function
	.code	32                              @ @_ZL6withini
_ZL6withini:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	.pad	#16
	sub	sp, sp, #16
	ldr	r9, .LCPI7_0
	cmp	r0, #10
.LPC7_0:
	ldr	r9, [pc, r9]
	ldr	r1, .LCPI7_1
.LPC7_1:
	ldr	r1, [pc, r1]
	ldr	r8, .LCPI7_2
	add	r1, r1, #1
.LPC7_2:
	add	r8, pc, r8
	str	r1, [r8]
	bne	.LBB7_7
@ %bb.1:
	bl	fork
	cmp	r0, #0
	beq	.LBB7_16
@ %bb.2:
	mov	r5, r0
	ldr	r0, .LCPI7_3
.LPC7_3:
	ldr	r0, [pc, r0]
	cmp	r0, #0
	beq	.LBB7_11
.LBB7_3:
	add	r6, sp, #12
.LBB7_4:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r6
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB7_8
@ %bb.5:                                @   in Loop: Header=BB7_4 Depth=1
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	beq	.LBB7_4
@ %bb.6:
	rsb	r3, r0, #0
	b	.LBB7_9
.LBB7_7:
	ldr	r0, .LCPI7_9
	mov	r1, #1
.LPC7_9:
	add	r0, pc, r0
	str	r1, [r0]
	bl	_ZL6splitsi
	b	.LBB7_10
.LBB7_8:
	ldr	r0, [sp, #12]
	ubfx	r3, r0, #8, #8
	ands	r0, r0, #127
	addne	r3, r0, #1000
.LBB7_9:
	ldr	r0, .LCPI7_5
	mov	r2, r9
.LPC7_5:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI7_6
	cmp	r0, #0
.LPC7_6:
	ldr	r1, [pc, r1]
	str	r1, [sp]
	add	r1, r3, #10
	ldr	r0, .LCPI7_7
	clz	r1, r1
.LPC7_7:
	add	r0, pc, r0
	lsrne	r3, r1, #5
	mov	r1, #1
	bl	printf
	ldr	r0, .LCPI7_8
.LPC7_8:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
.LBB7_10:
	ldr	r0, .LCPI7_10
.LPC7_10:
	ldr	r0, [pc, r0]
	sub	r0, r0, #1
	str	r0, [r8]
	add	sp, sp, #16
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.LBB7_11:
	movw	r7, #19264
	add	r6, sp, #4
	movt	r7, #76
	mov	r4, #0
	b	.LBB7_13
.LBB7_12:                               @   in Loop: Header=BB7_13 Depth=1
	ldr	r0, .LCPI7_4
.LPC7_4:
	ldr	r0, [pc, r0]
	cmp	r0, #0
	bne	.LBB7_3
.LBB7_13:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB7_14 Depth 2
	stmib	sp, {r4, r7}
.LBB7_14:                               @   Parent Loop BB7_13 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	mov	r0, r6
	mov	r1, r6
	bl	nanosleep
	cmp	r0, #0
	beq	.LBB7_12
@ %bb.15:                               @   in Loop: Header=BB7_14 Depth=2
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	beq	.LBB7_14
	b	.LBB7_12
.LBB7_16:
	bl	getppid
	mov	r1, #12
	bl	kill
	mov	r0, #0
	bl	_exit
	.p2align	2
@ %bb.17:
.LCPI7_0:
	.long	_ZL5depth-(.LPC7_0+8)
.LCPI7_1:
	.long	_ZL5depth-(.LPC7_1+8)
.LCPI7_2:
	.long	_ZL5depth-(.LPC7_2+8)
.LCPI7_3:
	.long	_ZL7deepest-(.LPC7_3+8)
.LCPI7_4:
	.long	_ZL7deepest-(.LPC7_4+8)
.LCPI7_5:
	.long	_ZL4copy-(.LPC7_5+8)
.LCPI7_6:
	.long	_ZL5depth-(.LPC7_6+8)
.LCPI7_7:
	.long	.L.str.12-(.LPC7_7+8)
.LCPI7_8:
.Ltmp8:
	.long	stdout(GOT_PREL)-((.LPC7_8+8)-.Ltmp8)
.LCPI7_9:
	.long	_ZL7deepest-(.LPC7_9+8)
.LCPI7_10:
	.long	_ZL5depth-(.LPC7_10+8)
.Lfunc_end7:
	.size	_ZL6withini, .Lfunc_end7-_ZL6withini
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL5leapsi
	.type	_ZL5leapsi,%function
	.code	32                              @ @_ZL5leapsi
_ZL5leapsi:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZL6splitsi
	ldr	r0, .LCPI8_0
.LPC8_0:
	ldr	r0, [pc, r0]
	cmp	r0, #0
	popeq	{r11, pc}
.LBB8_1:
	ldr	r0, .LCPI8_1
	mov	r1, #5
.LPC8_1:
	add	r0, pc, r0
	bl	siglongjmp
	.p2align	2
@ %bb.2:
.LCPI8_0:
	.long	_ZL4copy-(.LPC8_0+8)
.LCPI8_1:
	.long	_ZL7outside-(.LPC8_1+8)
.Lfunc_end8:
	.size	_ZL5leapsi, .Lfunc_end8-_ZL5leapsi
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL5outeri
	.type	_ZL5outeri,%function
	.code	32                              @ @_ZL5outeri
_ZL5outeri:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r0, #77
	mov	r1, #1
	str	r0, [sp]
	ldr	r0, .LCPI9_0
.LPC9_0:
	add	r0, pc, r0
	bl	__sigsetjmp
	cmp	r0, #0
	bne	.LBB9_9
@ %bb.1:
	mov	r7, r0
	ldr	r0, .LCPI9_1
	mov	r1, #0
.LPC9_1:
	add	r0, pc, r0
	str	r1, [r0]
	ldr	r0, .LCPI9_2
.LPC9_2:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	bl	fork
	ldr	r1, .LCPI9_3
	cmp	r0, #0
.LPC9_3:
	add	r1, pc, r1
	str	r0, [r1]
	beq	.LBB9_10
@ %bb.2:
	ldr	r1, .LCPI9_4
	mov	r4, r0
.LPC9_4:
	ldr	r1, [pc, r1]
	cmp	r1, #0
	bne	.LBB9_5
.LBB9_3:                                @ =>This Inner Loop Header: Depth=1
	bl	pause
	ldr	r0, .LCPI9_5
.LPC9_5:
	ldr	r0, [pc, r0]
	cmp	r0, #0
	beq	.LBB9_3
@ %bb.4:
	ldr	r4, .LCPI9_6
.LPC9_6:
	ldr	r4, [pc, r4]
.LBB9_5:
	add	r5, sp, #4
	mov	r6, #0
.LBB9_6:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, r6
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB9_8
@ %bb.7:                                @   in Loop: Header=BB9_6 Depth=1
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	beq	.LBB9_6
.LBB9_8:
	mov	r0, r7
.LBB9_9:
	mov	r1, r0
	ldr	r2, [sp]
	ldr	r0, .LCPI9_7
.LPC9_7:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI9_8
.LPC9_8:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
.LBB9_10:
	mov	r0, #20
	bl	_ZL3napi
	bl	getppid
	mov	r1, #12
	bl	kill
	mov	r4, #0
	mov	r0, r4
	bl	_ZL3napi
	mov	r0, r4
	bl	_exit
	.p2align	2
@ %bb.11:
.LCPI9_0:
	.long	_ZL7between-(.LPC9_0+8)
.LCPI9_1:
	.long	_ZL5count-(.LPC9_1+8)
.LCPI9_2:
.Ltmp9:
	.long	stdout(GOT_PREL)-((.LPC9_2+8)-.Ltmp9)
.LCPI9_3:
	.long	_ZL5poker-(.LPC9_3+8)
.LCPI9_4:
	.long	_ZL5count-(.LPC9_4+8)
.LCPI9_5:
	.long	_ZL5count-(.LPC9_5+8)
.LCPI9_6:
	.long	_ZL5poker-(.LPC9_6+8)
.LCPI9_7:
	.long	.L.str.15-(.LPC9_7+8)
.LCPI9_8:
.Ltmp10:
	.long	stdout(GOT_PREL)-((.LPC9_8+8)-.Ltmp10)
.Lfunc_end9:
	.size	_ZL5outeri, .Lfunc_end9-_ZL5outeri
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL5inneri
	.type	_ZL5inneri,%function
	.code	32                              @ @_ZL5inneri
_ZL5inneri:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	bl	_ZL6splitsi
	ldr	r0, .LCPI10_0
.LPC10_0:
	ldr	r0, [pc, r0]
	cmp	r0, #0
	popeq	{r11, pc}
.LBB10_1:
	ldr	r0, .LCPI10_1
	mov	r1, #6
.LPC10_1:
	add	r0, pc, r0
	bl	siglongjmp
	.p2align	2
@ %bb.2:
.LCPI10_0:
	.long	_ZL4copy-(.LPC10_0+8)
.LCPI10_1:
	.long	_ZL7between-(.LPC10_1+8)
.Lfunc_end10:
	.size	_ZL5inneri, .Lfunc_end10-_ZL5inneri
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL5worksPv
	.type	_ZL5worksPv,%function
	.code	32                              @ @_ZL5worksPv
_ZL5worksPv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r0
	ldr	r0, .LCPI11_1
	mov	r6, #0
	ldr	r1, .LCPI11_0
.LPC11_0:
	add	r0, pc, r0
	mov	r2, #8
	str	r6, [r0]
	bl	__aeabi_read_tp
	mov	r5, r0
	str	r2, [r5, r1]!
	ldr	r0, .LCPI11_2
.LPC11_1:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	bl	fork
	ldr	r1, .LCPI11_3
	cmp	r0, #0
.LPC11_2:
	add	r1, pc, r1
	str	r0, [r1]
	beq	.LBB11_5
@ %bb.1:
	ldr	r0, .LCPI11_4
	mov	r1, #0
	mov	r2, #0
.LPC11_3:
	ldr	r0, [pc, r0]
	cmp	r0, #0
	mov	r0, #0
	bne	.LBB11_4
@ %bb.2:
	mov	r6, #0
.LBB11_3:                               @ =>This Inner Loop Header: Depth=1
	ldr	r3, .LCPI11_5
	adds	r0, r0, #1
	adc	r2, r2, #0
	adds	r6, r0, r6
	adc	r1, r2, r1
.LPC11_4:
	ldr	r3, [pc, r3]
	cmp	r3, #0
	beq	.LBB11_3
.LBB11_4:
	adds	r3, r0, #1
	umull	r4, r7, r3, r0
	mla	r3, r3, r2, r7
	adc	r2, r2, #0
	mla	r0, r2, r0, r3
	lsrs	r0, r0, #1
	rrx	r2, r4
	eor	r0, r1, r0
	eor	r1, r6, r2
	orr	r0, r1, r0
	ldr	r1, [r5]
	clz	r0, r0
	lsr	r2, r0, #5
	ldr	r0, .LCPI11_6
.LPC11_5:
	add	r0, pc, r0
	bl	printf
	bl	_ZL4donev
	mov	r0, r8
	pop	{r4, r5, r6, r7, r8, pc}
.LBB11_5:
	mov	r0, #20
	bl	_ZL3napi
	bl	getppid
	mov	r1, #12
	bl	kill
	mov	r0, #0
	bl	_ZL3napi
	mov	r0, #0
	bl	_exit
	.p2align	2
@ %bb.6:
.LCPI11_0:
	.long	_ZL3own(TPOFF)
.LCPI11_1:
	.long	_ZL5count-(.LPC11_0+8)
.LCPI11_2:
.Ltmp11:
	.long	stdout(GOT_PREL)-((.LPC11_1+8)-.Ltmp11)
.LCPI11_3:
	.long	_ZL5poker-(.LPC11_2+8)
.LCPI11_4:
	.long	_ZL5count-(.LPC11_3+8)
.LCPI11_5:
	.long	_ZL5count-(.LPC11_4+8)
.LCPI11_6:
	.long	.L.str.20-(.LPC11_5+8)
.Lfunc_end11:
	.size	_ZL5worksPv, .Lfunc_end11-_ZL5worksPv
	.fnend
                                        @ -- End function
	.type	_ZL5count,%object               @ @_ZL5count
	.local	_ZL5count
	.comm	_ZL5count,4,4
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"spin %d %d %d"
	.size	.L.str, 14

	.type	_ZL4copy,%object                @ @_ZL4copy
	.local	_ZL4copy
	.comm	_ZL4copy,4,4
	.type	_ZL6status,%object              @ @_ZL6status
	.local	_ZL6status
	.comm	_ZL6status,4,4
	.type	_ZL5poker,%object               @ @_ZL5poker
	.local	_ZL5poker
	.comm	_ZL5poker,4,4
	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	", child %d, end %d\n"
	.size	.L.str.2, 20

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"pause %d %s"
	.size	.L.str.3, 12

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"sleep %d %s, left %d"
	.size	.L.str.4, 21

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"read %d %s"
	.size	.L.str.5, 11

	.type	_ZZL5waitsvE4many,%object       @ @_ZZL5waitsvE4many
	.local	_ZZL5waitsvE4many
	.comm	_ZZL5waitsvE4many,100000,1
	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"write %d"
	.size	.L.str.6, 9

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"xy"
	.size	.L.str.7, 3

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"restarted read %d %c, count %d"
	.size	.L.str.8, 31

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"restarted wait %d %s"
	.size	.L.str.9, 21

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"restarted wait %d, child %d\n"
	.size	.L.str.10, 29

	.type	_ZL7deepest,%object             @ @_ZL7deepest
	.local	_ZL7deepest
	.comm	_ZL7deepest,4,4
	.type	_ZL5depth,%object               @ @_ZL5depth
	.local	_ZL5depth
	.comm	_ZL5depth,4,4
	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"nested %d"
	.size	.L.str.11, 10

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"middle %d %d, waited %d, depth %d\n"
	.size	.L.str.12, 35

	.type	_ZL7outside,%object             @ @_ZL7outside
	.local	_ZL7outside
	.comm	_ZL7outside,392,8
	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"leaped %d, masked %d"
	.size	.L.str.13, 21

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"out again"
	.size	.L.str.14, 10

	.type	_ZL7between,%object             @ @_ZL7between
	.local	_ZL7between
	.comm	_ZL7between,392,8
	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"between %d %d\n"
	.size	.L.str.15, 15

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"again %d %s, copies %d"
	.size	.L.str.16, 23

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	", grandchild %d, end %d\n"
	.size	.L.str.17, 25

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"first"
	.size	.L.str.18, 6

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"joined %d\n"
	.size	.L.str.19, 11

	.type	_ZL3own,%object                 @ @_ZL3own
	.section	.tbss,"awT",%nobits
	.p2align	2, 0x0
_ZL3own:
	.long	0                               @ 0x0
	.size	_ZL3own, 4

	.type	.L.str.20,%object               @ @.str.20
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.20:
	.asciz	"thread %d %d"
	.size	.L.str.20, 13

	.type	.Lstr,%object                   @ @str
.Lstr:
	.asciz	", in the child"
	.size	.Lstr, 15

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym _ZL6splitsi
	.addrsig_sym _ZL6withini
	.addrsig_sym _ZL5leapsi
	.addrsig_sym _ZL5outeri
	.addrsig_sym _ZL5inneri
	.addrsig_sym _ZL5worksPv
	.addrsig_sym _ZL5count
	.addrsig_sym _ZL4copy
	.addrsig_sym _ZL6status
	.addrsig_sym _ZZL5waitsvE4many
	.addrsig_sym _ZL7deepest
	.addrsig_sym _ZL5depth
	.addrsig_sym _ZL7outside
	.addrsig_sym _ZL7between
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

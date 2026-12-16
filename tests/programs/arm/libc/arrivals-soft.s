# exit: 138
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
	.file	"arrivals.cpp"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#564
	sub	sp, sp, #564
	add	r4, sp, #424
	mov	r1, #0
	add	r0, r4, #4
	mov	r2, #136
	str	r1, [sp, #20]                   @ 4-byte Spill
	bl	memset
	ldr	r0, .LCPI0_0
	mov	r1, r4
	mov	r2, #0
.LPC0_0:
	add	r0, pc, r0
	str	r0, [sp, #424]
	mov	r0, #10
	bl	sigaction
	ldr	r0, .LCPI0_1
.LPC0_1:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_34
@ %bb.1:
	mov	r9, r0
	ldr	r0, .LCPI0_2
.LPC0_2:
	ldr	r0, [pc, r0]
	cmp	r0, #0
	bne	.LBB0_6
@ %bb.2:
	movw	r5, #0
	movw	r6, #0
	movt	r5, #16368
	mov	r0, #0
	mov	r7, #1
	movt	r6, #16392
	mov	r1, r5
	mov	r4, #0
.LBB0_3:                                @ =>This Inner Loop Header: Depth=1
	mov	r2, #0
	mov	r3, r6
	bl	__aeabi_ddiv
	mov	r2, #0
	mov	r3, r5
	bl	__aeabi_dadd
	ldr	r3, .LCPI0_3
	rsb	r2, r4, r4, lsl #5
	add	r7, r7, #1
	add	r4, r7, r2
.LPC0_3:
	ldr	r3, [pc, r3]
	cmp	r3, #0
	beq	.LBB0_3
@ %bb.4:
	add	r6, r7, r2
	cmp	r7, #2
	str	r1, [sp, #16]                   @ 4-byte Spill
	str	r0, [sp, #20]                   @ 4-byte Spill
	bhs	.LBB0_7
@ %bb.5:
	movw	r7, #0
	mov	r10, #0
	movt	r7, #16368
	mov	r8, #0
	b	.LBB0_10
.LBB0_6:
	movw	r7, #0
	mov	r6, #0
	movt	r7, #16368
	mov	r10, #0
	mov	r8, #0
	str	r7, [sp, #16]                   @ 4-byte Spill
	b	.LBB0_10
.LBB0_7:
	add	r5, r7, #1
	movw	r8, #0
	cmp	r5, #3
	movw	r7, #0
	movt	r8, #16368
	mov	r11, r6
	movls	r5, #3
	mov	r0, #0
	mov	r6, #2
	movt	r7, #16392
	mov	r1, r8
	mov	r4, #0
.LBB0_8:                                @ =>This Inner Loop Header: Depth=1
	mov	r2, #0
	mov	r3, r7
	bl	__aeabi_ddiv
	mov	r2, #0
	mov	r3, r8
	bl	__aeabi_dadd
	rsb	r2, r4, r4, lsl #5
	add	r4, r6, r2
	add	r6, r6, #1
	cmp	r5, r6
	bne	.LBB0_8
@ %bb.9:
	mov	r8, r0
	add	r0, r2, r6
	sub	r10, r0, #1
	mov	r7, r1
	mov	r6, r11
.LBB0_10:
	ldr	r11, .LCPI0_4
	add	r5, sp, #424
.LPC0_4:
	ldr	r11, [pc, r11]
.LBB0_11:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r9
	mov	r1, r5
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB0_14
@ %bb.12:                               @   in Loop: Header=BB0_11 Depth=1
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	beq	.LBB0_11
@ %bb.13:
	rsb	r4, r0, #0
	b	.LBB0_15
.LBB0_14:
	ldr	r0, [sp, #424]
	ubfx	r4, r0, #8, #8
	ands	r0, r0, #127
	addne	r4, r0, #1000
.LBB0_15:
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	mov	r2, r8
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	mov	r3, r7
	bl	__aeabi_dcmpeq
	mov	r3, r0
	cmp	r0, #0
	sub	r0, r6, r10
	str	r4, [sp]
	clz	r0, r0
	movwne	r3, #1
	lsr	r2, r0, #5
	sub	r0, r11, #10
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_5
.LPC0_5:
	add	r0, pc, r0
	bl	printf
	ldr	r11, .LCPI0_6
	mov	r0, #0
.LPC0_6:
	add	r11, pc, r11
	str	r0, [r11]
	ldr	r10, .LCPI0_7
.LPC0_7:
	ldr	r10, [pc, r10]
	ldr	r0, [r10]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_34
@ %bb.16:
	mov	r5, r0
	bl	pause
	mov	r8, r0
	bl	__errno_location
	mov	r4, r0
	ldr	r0, [r0]
	bl	strerror
	ldr	r7, .LCPI0_8
	add	r6, sp, #424
	mov	r9, r0
.LPC0_8:
	ldr	r7, [pc, r7]
.LBB0_17:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r6
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB0_20
@ %bb.18:                               @   in Loop: Header=BB0_17 Depth=1
	ldr	r0, [r4]
	cmp	r0, #4
	beq	.LBB0_17
@ %bb.19:
	rsb	r0, r0, #0
	b	.LBB0_21
.LBB0_20:
	ldr	r1, [sp, #424]
	ubfx	r0, r1, #8, #8
	ands	r1, r1, #127
	addne	r0, r1, #1000
.LBB0_21:
	str	r0, [sp]
	mov	r1, r8
	ldr	r0, .LCPI0_9
	mov	r2, r9
	mov	r3, r7
.LPC0_9:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [r10]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_34
@ %bb.22:
	mov	r5, r0
	mov	r0, #0
	mov	r1, #5
	str	r0, [sp, #292]
	str	r1, [sp, #288]
	add	r1, sp, #160
	str	r0, [sp, #164]
	str	r0, [sp, #160]
	add	r0, sp, #288
	bl	nanosleep
	mov	r8, r0
	ldr	r0, [r4]
	bl	strerror
	mov	r9, r0
	ldr	r0, [sp, #160]
	add	r7, sp, #424
	sub	r0, r0, #4
	clz	r0, r0
	lsr	r6, r0, #5
.LBB0_23:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r7
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB0_26
@ %bb.24:                               @   in Loop: Header=BB0_23 Depth=1
	ldr	r0, [r4]
	cmp	r0, #4
	beq	.LBB0_23
@ %bb.25:
	rsb	r0, r0, #0
	b	.LBB0_27
.LBB0_26:
	ldr	r1, [sp, #424]
	ubfx	r0, r1, #8, #8
	ands	r1, r1, #127
	addne	r0, r1, #1000
.LBB0_27:
	str	r0, [sp]
	mov	r1, r8
	ldr	r0, .LCPI0_10
	mov	r2, r9
	mov	r3, r6
.LPC0_10:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [r10]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_34
@ %bb.28:
	mov	r6, r0
	mov	r0, #5
	bl	sleep
	bic	r0, r0, #1
	add	r7, sp, #424
	sub	r0, r0, #4
	clz	r0, r0
	lsr	r5, r0, #5
.LBB0_29:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r7
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB0_32
@ %bb.30:                               @   in Loop: Header=BB0_29 Depth=1
	ldr	r0, [r4]
	cmp	r0, #4
	beq	.LBB0_29
@ %bb.31:
	rsb	r2, r0, #0
	b	.LBB0_33
.LBB0_32:
	ldr	r0, [sp, #424]
	ubfx	r2, r0, #8, #8
	ands	r0, r0, #127
	addne	r2, r0, #1000
.LBB0_33:
	ldr	r0, .LCPI0_11
	mov	r1, r5
.LPC0_11:
	add	r0, pc, r0
	bl	printf
	mov	r0, #45
	strb	r0, [sp, #24]
	add	r0, sp, #32
	bl	pipe
	ldr	r0, [r10]
	bl	fflush
	bl	fork
	cmp	r0, #0
	bne	.LBB0_35
.LBB0_34:
	bl	_ZL4pokev
	mov	r0, #0
	bl	_exit
.LBB0_35:
	mov	r7, r0
	ldr	r0, [sp, #32]
	add	r1, sp, #24
	mov	r2, #1
	bl	read
	mov	r8, r0
	ldr	r0, [r4]
	bl	strerror
	add	r5, sp, #424
	mov	r6, r0
.LBB0_36:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r7
	mov	r1, r5
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB0_39
@ %bb.37:                               @   in Loop: Header=BB0_36 Depth=1
	ldr	r0, [r4]
	cmp	r0, #4
	beq	.LBB0_36
@ %bb.38:
	rsb	r3, r0, #0
	b	.LBB0_40
.LBB0_39:
	ldr	r0, [sp, #424]
	ubfx	r3, r0, #8, #8
	ands	r0, r0, #127
	addne	r3, r0, #1000
.LBB0_40:
	ldr	r0, .LCPI0_12
	mov	r1, r8
	mov	r2, r6
.LPC0_12:
	add	r0, pc, r0
	bl	printf
	add	r0, r5, #4
	mov	r1, #0
	mov	r2, #136
	mov	r7, #0
	bl	memset
	mov	r0, #268435456
	mov	r1, r5
	str	r0, [sp, #556]
	mov	r2, #0
	ldr	r0, .LCPI0_13
.LPC0_13:
	add	r0, pc, r0
	str	r0, [sp, #424]
	mov	r0, #10
	bl	sigaction
	ldr	r0, [r10]
	bl	fflush
	bl	fork
	cmp	r0, #0
	bne	.LBB0_42
@ %bb.41:
	mov	r0, #20
	bl	_ZL3napi
	bl	getppid
	mov	r1, #10
	bl	kill
	mov	r0, #20
	bl	_ZL3napi
	ldr	r0, [sp, #36]
	mov	r2, #1
	ldr	r1, .LCPI0_79
.LPC0_79:
	add	r1, pc, r1
	bl	write
	mov	r0, #3
	bl	_exit
.LBB0_42:
	str	r7, [r11]
	mov	r6, r0
	ldr	r0, [sp, #32]
	add	r1, sp, #24
	mov	r2, #1
	bl	read
	ldrb	r7, [sp, #24]
	add	r5, sp, #424
	ldr	r8, .LCPI0_14
	mov	r9, r0
.LPC0_14:
	ldr	r8, [pc, r8]
.LBB0_43:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r5
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB0_46
@ %bb.44:                               @   in Loop: Header=BB0_43 Depth=1
	ldr	r0, [r4]
	cmp	r0, #4
	beq	.LBB0_43
@ %bb.45:
	rsb	r0, r0, #0
	b	.LBB0_47
.LBB0_46:
	ldr	r1, [sp, #424]
	ubfx	r0, r1, #8, #8
	ands	r1, r1, #127
	addne	r0, r1, #1000
.LBB0_47:
	str	r0, [sp]
	mov	r1, r9
	ldr	r0, .LCPI0_15
	mov	r2, r7
	mov	r3, r8
.LPC0_15:
	add	r0, pc, r0
	bl	printf
	add	r6, r5, #4
	mov	r1, #0
	mov	r2, #136
	mov	r7, #0
	mov	r0, r6
	bl	memset
	ldr	r0, .LCPI0_16
	mov	r1, r5
	mov	r2, #0
.LPC0_16:
	add	r0, pc, r0
	str	r0, [sp, #424]
	mov	r0, #10
	bl	sigaction
	mov	r0, r6
	mov	r1, #0
	mov	r2, #136
	bl	memset
	mov	r0, #4
	mov	r1, r5
	str	r0, [sp, #556]
	mov	r2, #0
	ldr	r0, .LCPI0_17
.LPC0_17:
	add	r0, pc, r0
	str	r0, [sp, #424]
	mov	r0, #17
	bl	sigaction
	str	r7, [r11]
	ldr	r0, [r10]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_54
@ %bb.48:
	mov	r5, r0
	bl	pause
	ldr	r0, .LCPI0_18
.LPC0_18:
	ldr	r0, [pc, r0]
	ldr	r2, .LCPI0_19
	sub	r0, r0, #17
	clz	r0, r0
.LPC0_19:
	ldr	r2, [pc, r2]
	ldr	r3, .LCPI0_20
.LPC0_20:
	ldr	r3, [pc, r3]
	ldr	r1, .LCPI0_21
.LPC0_21:
	ldr	r1, [pc, r1]
	ldr	r7, .LCPI0_22
	sub	r1, r1, #1
	clz	r1, r1
.LPC0_22:
	ldr	r7, [pc, r7]
	lsr	r6, r1, #5
	lsr	r1, r0, #5
	strd	r6, r7, [sp]
	ldr	r0, .LCPI0_23
.LPC0_23:
	add	r0, pc, r0
	bl	printf
	add	r6, sp, #288
.LBB0_49:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r6
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB0_52
@ %bb.50:                               @   in Loop: Header=BB0_49 Depth=1
	ldr	r0, [r4]
	cmp	r0, #4
	beq	.LBB0_49
@ %bb.51:
	rsb	r1, r0, #0
	b	.LBB0_53
.LBB0_52:
	ldr	r0, [sp, #288]
	ubfx	r1, r0, #8, #8
	ands	r0, r0, #127
	addne	r1, r0, #1000
.LBB0_53:
	ldr	r0, .LCPI0_24
.LPC0_24:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [r10]
	bl	fflush
	bl	fork
	cmp	r0, #0
	bne	.LBB0_55
.LBB0_54:
	bl	_ZL4slowv
.LBB0_55:
	mov	r1, #15
	mov	r5, r0
	bl	kill
	ldr	r0, .LCPI0_25
.LPC0_25:
	ldr	r0, [pc, r0]
	cmp	r0, #1
	bgt	.LBB0_57
.LBB0_56:                               @ =>This Inner Loop Header: Depth=1
	bl	pause
	ldr	r0, .LCPI0_26
.LPC0_26:
	ldr	r0, [pc, r0]
	cmp	r0, #2
	blt	.LBB0_56
.LBB0_57:
	ldr	r6, .LCPI0_27
	add	r7, sp, #288
.LPC0_27:
	ldr	r6, [pc, r6]
	ldr	r8, .LCPI0_28
.LPC0_28:
	ldr	r8, [pc, r8]
.LBB0_58:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r7
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB0_61
@ %bb.59:                               @   in Loop: Header=BB0_58 Depth=1
	ldr	r0, [r4]
	cmp	r0, #4
	beq	.LBB0_58
@ %bb.60:
	rsb	r3, r0, #0
	b	.LBB0_62
.LBB0_61:
	ldr	r0, [sp, #288]
	ubfx	r3, r0, #8, #8
	ands	r0, r0, #127
	addne	r3, r0, #1000
.LBB0_62:
	sub	r0, r6, #2
	mov	r2, r8
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_29
.LPC0_29:
	add	r0, pc, r0
	bl	printf
	mov	r0, #17
	mov	r1, #0
	mov	r6, #0
	bl	signal
	add	r5, sp, #424
	mov	r0, r5
	bl	sigemptyset
	mov	r0, r5
	mov	r1, #10
	bl	sigaddset
	add	r2, sp, #288
	mov	r0, #0
	mov	r1, r5
	bl	sigprocmask
	str	r6, [r11]
	ldr	r0, [r10]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_34
@ %bb.63:
	add	r6, sp, #160
	mov	r5, r0
.LBB0_64:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r6
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB0_67
@ %bb.65:                               @   in Loop: Header=BB0_64 Depth=1
	ldr	r0, [r4]
	cmp	r0, #4
	beq	.LBB0_64
@ %bb.66:
	rsb	r1, r0, #0
	b	.LBB0_68
.LBB0_67:
	ldr	r0, [sp, #160]
	ubfx	r1, r0, #8, #8
	ands	r0, r0, #127
	addne	r1, r0, #1000
.LBB0_68:
	ldr	r2, .LCPI0_30
.LPC0_30:
	ldr	r2, [pc, r2]
	ldr	r0, .LCPI0_31
.LPC0_31:
	add	r0, pc, r0
	bl	printf
	movw	r0, #19264
	add	r5, sp, #160
	movt	r0, #76
	str	r0, [sp, #164]
	mov	r0, #0
	str	r0, [sp, #160]
.LBB0_69:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r5
	bl	nanosleep
	cmp	r0, #0
	beq	.LBB0_71
@ %bb.70:                               @   in Loop: Header=BB0_69 Depth=1
	ldr	r0, [r4]
	cmp	r0, #4
	beq	.LBB0_69
.LBB0_71:
	add	r5, sp, #160
	mov	r0, r5
	bl	sigpending
	mov	r0, r5
	mov	r1, #10
	bl	sigismember
	mov	r1, r0
	ldr	r0, .LCPI0_32
.LPC0_32:
	add	r0, pc, r0
	bl	printf
	add	r0, sp, #288
	bl	sigsuspend
	mov	r5, r0
	ldr	r0, [r4]
	bl	strerror
	ldr	r3, .LCPI0_33
	mov	r2, r0
	mov	r1, r5
.LPC0_33:
	ldr	r3, [pc, r3]
	ldr	r0, .LCPI0_34
.LPC0_34:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [r10]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_34
@ %bb.72:
	mov	r5, r0
	mov	r0, #0
	str	r0, [sp, #28]
	mov	r0, #5
	str	r0, [sp, #24]
	add	r0, sp, #424
	add	r1, sp, #32
	add	r2, sp, #24
	bl	sigtimedwait
	sub	r0, r0, #10
	ldr	r1, [sp, #44]
	clz	r0, r0
	add	r7, sp, #420
	sub	r1, r1, r5
	lsr	r8, r0, #5
	ldr	r0, [sp, #40]
	ldr	r10, .LCPI0_35
	clz	r1, r1
	clz	r0, r0
	lsr	r9, r1, #5
.LPC0_35:
	ldr	r10, [pc, r10]
	lsr	r6, r0, #5
.LBB0_73:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r7
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB0_76
@ %bb.74:                               @   in Loop: Header=BB0_73 Depth=1
	ldr	r0, [r4]
	cmp	r0, #4
	beq	.LBB0_73
@ %bb.75:
	rsb	r11, r0, #0
	b	.LBB0_77
.LBB0_76:
	ldr	r0, [sp, #420]
	ubfx	r11, r0, #8, #8
	ands	r0, r0, #127
	addne	r11, r0, #1000
.LBB0_77:
	strd	r10, r11, [sp]
	mov	r1, r8
	ldr	r0, .LCPI0_36
	mov	r2, r9
	mov	r3, r6
.LPC0_36:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	movw	r9, #16960
	str	r0, [sp, #24]
	add	r0, sp, #424
	add	r2, sp, #24
	movt	r9, #15
	mov	r1, #0
	str	r9, [sp, #28]
	bl	sigtimedwait
	mov	r5, r0
	ldr	r0, [r4]
	bl	strerror
	mov	r2, r0
	ldr	r0, .LCPI0_37
	mov	r1, r5
.LPC0_37:
	add	r0, pc, r0
	bl	printf
	ldr	r11, .LCPI0_38
.LPC0_38:
	ldr	r11, [pc, r11]
	ldr	r0, [r11]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_34
@ %bb.78:
	ldr	r1, .LCPI0_39
	add	r8, sp, #424
	mov	r7, r0
.LPC0_39:
	add	r1, pc, r1
	mov	r0, r8
	bl	sigwait
	ldr	r6, .LCPI0_40
	add	r5, sp, #420
	mov	r10, r0
.LPC0_40:
	ldr	r6, [pc, r6]
.LBB0_79:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r7
	mov	r1, r5
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB0_82
@ %bb.80:                               @   in Loop: Header=BB0_79 Depth=1
	ldr	r0, [r4]
	cmp	r0, #4
	beq	.LBB0_79
@ %bb.81:
	rsb	r3, r0, #0
	b	.LBB0_83
.LBB0_82:
	ldr	r0, [sp, #420]
	ubfx	r3, r0, #8, #8
	ands	r0, r0, #127
	addne	r3, r0, #1000
.LBB0_83:
	sub	r0, r6, #10
	mov	r1, r10
	clz	r0, r0
	lsr	r2, r0, #5
	ldr	r0, .LCPI0_41
.LPC0_41:
	add	r0, pc, r0
	bl	printf
	add	r1, sp, #288
	mov	r0, #2
	mov	r2, #0
	mov	r6, #0
	bl	sigprocmask
	bl	_ZL6leavesv
	add	r5, r8, #4
	mov	r1, #0
	mov	r2, #136
	mov	r0, r5
	bl	memset
	ldr	r7, .LCPI0_42
	mov	r0, #10
	mov	r1, r8
	mov	r2, #0
.LPC0_42:
	add	r7, pc, r7
	str	r7, [sp, #424]
	bl	sigaction
	mov	r0, r5
	mov	r1, #0
	mov	r2, #136
	bl	memset
	mov	r0, #12
	mov	r1, r8
	mov	r2, #0
	str	r7, [sp, #424]
	bl	sigaction
	ldr	r0, .LCPI0_43
.LPC0_43:
	add	r0, pc, r0
	str	r6, [r0]
	ldr	r0, [r11]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_34
@ %bb.84:
	mov	r5, r0
	ldr	r0, .LCPI0_44
.LPC0_44:
	ldr	r0, [pc, r0]
	cmp	r0, #1
	bgt	.LBB0_86
.LBB0_85:                               @ =>This Inner Loop Header: Depth=1
	bl	pause
	ldr	r0, .LCPI0_45
.LPC0_45:
	ldr	r0, [pc, r0]
	cmp	r0, #2
	blt	.LBB0_85
.LBB0_86:
	add	r6, sp, #424
	mov	r0, #0
	str	r9, [sp, #428]
	str	r0, [sp, #424]
.LBB0_87:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r6
	bl	nanosleep
	cmp	r0, #0
	beq	.LBB0_89
@ %bb.88:                               @   in Loop: Header=BB0_87 Depth=1
	ldr	r0, [r4]
	cmp	r0, #4
	beq	.LBB0_87
.LBB0_89:
	ldr	r9, .LCPI0_46
	add	r6, sp, #424
.LPC0_46:
	ldr	r9, [pc, r9]
	ldr	r7, .LCPI0_47
.LPC0_47:
	ldr	r7, [pc, r7]
	ldr	r8, .LCPI0_48
.LPC0_48:
	ldr	r8, [pc, r8]
.LBB0_90:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r6
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB0_93
@ %bb.91:                               @   in Loop: Header=BB0_90 Depth=1
	ldr	r0, [r4]
	cmp	r0, #4
	beq	.LBB0_90
@ %bb.92:
	rsb	r0, r0, #0
	b	.LBB0_94
.LBB0_93:
	ldr	r1, [sp, #424]
	ubfx	r0, r1, #8, #8
	ands	r1, r1, #127
	addne	r0, r1, #1000
.LBB0_94:
	str	r0, [sp]
	sub	r0, r7, #12
	clz	r0, r0
	mov	r1, r9
	mov	r3, r8
	lsr	r2, r0, #5
	ldr	r0, .LCPI0_49
.LPC0_49:
	add	r0, pc, r0
	bl	printf
	add	r0, r6, #4
	mov	r1, #0
	mov	r2, #136
	mov	r5, #0
	bl	memset
	ldr	r0, .LCPI0_50
	mov	r1, r6
	mov	r2, #0
.LPC0_50:
	add	r0, pc, r0
	str	r0, [sp, #424]
	mov	r0, #12
	bl	sigaction
	ldr	r0, .LCPI0_51
.LPC0_51:
	add	r0, pc, r0
	str	r5, [r0]
	ldr	r0, [r11]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_104
@ %bb.95:
	mov	r5, r0
.LBB0_96:                               @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI0_52
.LPC0_52:
	ldr	r0, [pc, r0]
	cmp	r0, #0
	bne	.LBB0_98
@ %bb.97:                               @   in Loop: Header=BB0_96 Depth=1
	bl	pause
	b	.LBB0_96
.LBB0_98:
	mov	r0, r5
	mov	r1, #15
	bl	kill
	add	r6, sp, #424
.LBB0_99:                               @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r6
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB0_102
@ %bb.100:                              @   in Loop: Header=BB0_99 Depth=1
	ldr	r0, [r4]
	cmp	r0, #4
	beq	.LBB0_99
@ %bb.101:
	rsb	r1, r0, #0
	b	.LBB0_103
.LBB0_102:
	ldr	r0, [sp, #424]
	ubfx	r1, r0, #8, #8
	ands	r0, r0, #127
	addne	r1, r0, #1000
.LBB0_103:
	ldr	r0, .LCPI0_53
.LPC0_53:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_54
	mov	r0, #0
.LPC0_54:
	add	r1, pc, r1
	str	r0, [r1]
	ldr	r0, [r11]
	bl	fflush
	bl	fork
	cmp	r0, #0
	bne	.LBB0_105
.LBB0_104:
	bl	_ZL4stayv
.LBB0_105:
	mov	r6, r0
.LBB0_106:                              @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI0_55
.LPC0_55:
	ldr	r0, [pc, r0]
	cmp	r0, #0
	bne	.LBB0_108
@ %bb.107:                              @   in Loop: Header=BB0_106 Depth=1
	bl	pause
	b	.LBB0_106
.LBB0_108:
	mov	r0, r6
	mov	r1, #9
	bl	kill
	add	r5, sp, #424
.LBB0_109:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r5
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB0_112
@ %bb.110:                              @   in Loop: Header=BB0_109 Depth=1
	ldr	r0, [r4]
	cmp	r0, #4
	beq	.LBB0_109
@ %bb.111:
	rsb	r0, r0, #0
	b	.LBB0_113
.LBB0_112:
	ldr	r1, [sp, #424]
	ubfx	r0, r1, #8, #8
	ands	r1, r1, #127
	addne	r0, r1, #1000
.LBB0_113:
	sub	r1, r0, #1000
	ldr	r0, .LCPI0_56
.LPC0_56:
	add	r0, pc, r0
	bl	printf
	ldr	r6, .LCPI0_57
	mov	r1, #0
	mov	r2, #0
	mov	r7, #0
.LPC0_57:
	add	r6, pc, r6
	mov	r0, r6
	bl	sem_init
	bl	pthread_self
	ldr	r1, .LCPI0_58
	mov	r2, #136
.LPC0_58:
	add	r1, pc, r1
	str	r0, [r1]
	add	r0, r5, #4
	mov	r1, #0
	bl	memset
	mov	r0, #268435456
	mov	r1, r5
	str	r0, [sp, #556]
	mov	r2, #0
	ldr	r0, .LCPI0_59
.LPC0_59:
	add	r0, pc, r0
	str	r0, [sp, #424]
	mov	r0, #10
	bl	sigaction
	ldr	r0, .LCPI0_60
	mov	r1, #0
	mov	r3, #0
.LPC0_60:
	add	r0, pc, r0
	str	r7, [r0]
	add	r0, sp, #160
	ldr	r2, .LCPI0_61
.LPC0_61:
	add	r2, pc, r2
	bl	pthread_create
.LBB0_114:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	bl	sem_wait
	cmp	r0, #0
	bne	.LBB0_114
@ %bb.115:
	ldr	r0, .LCPI0_62
.LPC0_62:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI0_63
.LPC0_63:
	ldr	r1, [pc, r1]
	sub	r0, r1, r0
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_64
.LPC0_64:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #160]
	mov	r1, #10
	bl	pthread_kill
	ldr	r5, .LCPI0_65
.LPC0_65:
	add	r5, pc, r5
.LBB0_116:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	bl	sem_wait
	cmp	r0, #0
	bne	.LBB0_116
@ %bb.117:
	ldr	r0, [sp, #160]
	ldr	r1, .LCPI0_66
.LPC0_66:
	ldr	r1, [pc, r1]
	sub	r0, r1, r0
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_67
.LPC0_67:
	add	r0, pc, r0
	bl	printf
	ldr	r0, [sp, #160]
	mov	r1, #0
	bl	pthread_join
	add	r5, sp, #424
	mov	r0, r5
	bl	sigemptyset
	mov	r0, r5
	mov	r1, #10
	bl	sigaddset
	mov	r0, #0
	mov	r1, r5
	mov	r2, #0
	bl	pthread_sigmask
	ldr	r2, .LCPI0_68
	add	r0, sp, #160
	mov	r1, #0
	mov	r3, r5
.LPC0_68:
	add	r2, pc, r2
	bl	pthread_create
	ldr	r0, .LCPI0_69
.LPC0_69:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_34
@ %bb.118:
	mov	r6, r0
	ldr	r0, [sp, #160]
	add	r1, sp, #32
	bl	pthread_join
	ldr	r5, [sp, #32]
	add	r7, sp, #288
	ldr	r8, .LCPI0_70
.LPC0_70:
	ldr	r8, [pc, r8]
.LBB0_119:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	mov	r1, r7
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB0_122
@ %bb.120:                              @   in Loop: Header=BB0_119 Depth=1
	ldr	r0, [r4]
	cmp	r0, #4
	beq	.LBB0_119
@ %bb.121:
	rsb	r3, r0, #0
	b	.LBB0_123
.LBB0_122:
	ldr	r0, [sp, #288]
	ubfx	r3, r0, #8, #8
	ands	r0, r0, #127
	addne	r3, r0, #1000
.LBB0_123:
	sub	r0, r5, #10
	mov	r2, r8
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_71
.LPC0_71:
	add	r0, pc, r0
	bl	printf
	add	r5, sp, #424
	mov	r0, #1
	mov	r2, #0
	mov	r6, #0
	mov	r1, r5
	bl	pthread_sigmask
	add	r0, r5, #4
	mov	r1, #0
	mov	r2, #136
	bl	memset
	ldr	r0, .LCPI0_72
	mov	r1, r5
	mov	r2, #0
.LPC0_72:
	add	r0, pc, r0
	str	r0, [sp, #424]
	mov	r0, #17
	bl	sigaction
	ldr	r0, .LCPI0_73
.LPC0_73:
	add	r0, pc, r0
	str	r6, [r0]
	ldr	r0, .LCPI0_74
.LPC0_74:
	add	r0, pc, r0
	bl	system
	asr	r1, r0, #8
	ldr	r0, .LCPI0_75
.LPC0_75:
	add	r0, pc, r0
	bl	printf
	mov	r0, #17
	mov	r1, #0
	bl	signal
	mov	r0, #10
	mov	r1, #1
	bl	signal
	ldr	r0, .LCPI0_76
.LPC0_76:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB0_34
@ %bb.124:
	add	r6, sp, #424
	mov	r5, r0
.LBB0_125:                              @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	mov	r1, r6
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB0_128
@ %bb.126:                              @   in Loop: Header=BB0_125 Depth=1
	ldr	r0, [r4]
	cmp	r0, #4
	beq	.LBB0_125
@ %bb.127:
	rsb	r1, r0, #0
	b	.LBB0_129
.LBB0_128:
	ldr	r0, [sp, #424]
	ubfx	r1, r0, #8, #8
	ands	r0, r0, #127
	addne	r1, r0, #1000
.LBB0_129:
	ldr	r0, .LCPI0_77
.LPC0_77:
	add	r0, pc, r0
	bl	printf
	mov	r0, #10
	mov	r1, #0
	bl	signal
	ldr	r0, .LCPI0_78
.LPC0_78:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	bl	fork
	bl	getppid
	mov	r1, #10
	bl	kill
	mov	r0, #0
	bl	_exit
	.p2align	2
@ %bb.130:
.LCPI0_0:
	.long	_ZL4notei-(.LPC0_0+8)
.LCPI0_1:
.Ltmp0:
	.long	stdout(GOT_PREL)-((.LPC0_1+8)-.Ltmp0)
.LCPI0_2:
	.long	_ZL5count-(.LPC0_2+8)
.LCPI0_3:
	.long	_ZL5count-(.LPC0_3+8)
.LCPI0_4:
	.long	_ZL4last-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.3-(.LPC0_5+8)
.LCPI0_6:
	.long	_ZL5count-(.LPC0_6+8)
.LCPI0_7:
.Ltmp1:
	.long	stdout(GOT_PREL)-((.LPC0_7+8)-.Ltmp1)
.LCPI0_8:
	.long	_ZL5count-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.4-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.5-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.6-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.7-(.LPC0_12+8)
.LCPI0_13:
	.long	_ZL4notei-(.LPC0_13+8)
.LCPI0_14:
	.long	_ZL5count-(.LPC0_14+8)
.LCPI0_15:
	.long	.L.str.9-(.LPC0_15+8)
.LCPI0_16:
	.long	_ZL4notei-(.LPC0_16+8)
.LCPI0_17:
	.long	_ZL4telliP9siginfo_tPv-(.LPC0_17+8)
.LCPI0_18:
	.long	_ZL4last-(.LPC0_18+8)
.LCPI0_19:
	.long	_ZL5count-(.LPC0_19+8)
.LCPI0_20:
	.long	_ZL12sender_known-(.LPC0_20+8)
.LCPI0_21:
	.long	_ZL4code-(.LPC0_21+8)
.LCPI0_22:
	.long	_ZL6status-(.LPC0_22+8)
.LCPI0_23:
	.long	.L.str.10-(.LPC0_23+8)
.LCPI0_24:
	.long	.L.str.11-(.LPC0_24+8)
.LCPI0_25:
	.long	_ZL5count-(.LPC0_25+8)
.LCPI0_26:
	.long	_ZL5count-(.LPC0_26+8)
.LCPI0_27:
	.long	_ZL4code-(.LPC0_27+8)
.LCPI0_28:
	.long	_ZL6status-(.LPC0_28+8)
.LCPI0_29:
	.long	.L.str.12-(.LPC0_29+8)
.LCPI0_30:
	.long	_ZL5count-(.LPC0_30+8)
.LCPI0_31:
	.long	.L.str.13-(.LPC0_31+8)
.LCPI0_32:
	.long	.L.str.14-(.LPC0_32+8)
.LCPI0_33:
	.long	_ZL5count-(.LPC0_33+8)
.LCPI0_34:
	.long	.L.str.15-(.LPC0_34+8)
.LCPI0_35:
	.long	_ZL5count-(.LPC0_35+8)
.LCPI0_36:
	.long	.L.str.16-(.LPC0_36+8)
.LCPI0_37:
	.long	.L.str.17-(.LPC0_37+8)
.LCPI0_38:
.Ltmp2:
	.long	stdout(GOT_PREL)-((.LPC0_38+8)-.Ltmp2)
.LCPI0_39:
	.long	_ZL6target-(.LPC0_39+8)
.LCPI0_40:
	.long	_ZL6target-(.LPC0_40+8)
.LCPI0_41:
	.long	.L.str.18-(.LPC0_41+8)
.LCPI0_42:
	.long	_ZL5outeri-(.LPC0_42+8)
.LCPI0_43:
	.long	_ZL5count-(.LPC0_43+8)
.LCPI0_44:
	.long	_ZL5count-(.LPC0_44+8)
.LCPI0_45:
	.long	_ZL5count-(.LPC0_45+8)
.LCPI0_46:
	.long	_ZL5count-(.LPC0_46+8)
.LCPI0_47:
	.long	_ZL4last-(.LPC0_47+8)
.LCPI0_48:
	.long	_ZL6status-(.LPC0_48+8)
.LCPI0_49:
	.long	.L.str.21-(.LPC0_49+8)
.LCPI0_50:
	.long	_ZL4notei-(.LPC0_50+8)
.LCPI0_51:
	.long	_ZL5count-(.LPC0_51+8)
.LCPI0_52:
	.long	_ZL5count-(.LPC0_52+8)
.LCPI0_53:
	.long	.L.str.22-(.LPC0_53+8)
.LCPI0_54:
	.long	_ZL5count-(.LPC0_54+8)
.LCPI0_55:
	.long	_ZL5count-(.LPC0_55+8)
.LCPI0_56:
	.long	.L.str.23-(.LPC0_56+8)
.LCPI0_57:
	.long	_ZL5ready-(.LPC0_57+8)
.LCPI0_58:
	.long	_ZL11main_thread-(.LPC0_58+8)
.LCPI0_59:
	.long	_ZL4posti-(.LPC0_59+8)
.LCPI0_60:
	.long	_ZL5count-(.LPC0_60+8)
.LCPI0_61:
	.long	_ZL6workerPv-(.LPC0_61+8)
.LCPI0_62:
	.long	_ZL11main_thread-(.LPC0_62+8)
.LCPI0_63:
	.long	_ZL4took-(.LPC0_63+8)
.LCPI0_64:
	.long	.L.str.24-(.LPC0_64+8)
.LCPI0_65:
	.long	_ZL5ready-(.LPC0_65+8)
.LCPI0_66:
	.long	_ZL4took-(.LPC0_66+8)
.LCPI0_67:
	.long	.L.str.25-(.LPC0_67+8)
.LCPI0_68:
	.long	_ZL5guardPv-(.LPC0_68+8)
.LCPI0_69:
.Ltmp3:
	.long	stdout(GOT_PREL)-((.LPC0_69+8)-.Ltmp3)
.LCPI0_70:
	.long	_ZL5count-(.LPC0_70+8)
.LCPI0_71:
	.long	.L.str.26-(.LPC0_71+8)
.LCPI0_72:
	.long	_ZL4notei-(.LPC0_72+8)
.LCPI0_73:
	.long	_ZL5count-(.LPC0_73+8)
.LCPI0_74:
	.long	.L.str.1-(.LPC0_74+8)
.LCPI0_75:
	.long	.L.str-(.LPC0_75+8)
.LCPI0_76:
.Ltmp4:
	.long	stdout(GOT_PREL)-((.LPC0_76+8)-.Ltmp4)
.LCPI0_77:
	.long	.L.str.2-(.LPC0_77+8)
.LCPI0_78:
.Ltmp5:
	.long	stdout(GOT_PREL)-((.LPC0_78+8)-.Ltmp5)
.LCPI0_79:
	.long	.L.str.8-(.LPC0_79+8)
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
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#144
	sub	sp, sp, #144
	add	r4, sp, #4
	mov	r6, #0
	add	r5, r4, #4
	mov	r2, #136
	mov	r1, r6
	mov	r0, r5
	bl	memset
	ldr	r0, .LCPI1_0
	mov	r1, r4
	mov	r2, r6
.LPC1_0:
	add	r0, pc, r0
	str	r0, [sp, #4]
	mov	r0, #10
	bl	sigaction
	str	r6, [sp]
	mov	r1, #1
	ldr	r0, .LCPI1_1
.LPC1_1:
	add	r0, pc, r0
	bl	__sigsetjmp
	cmp	r0, #99
	ldrle	r0, [sp]
	cmple	r0, #59
	ble	.LBB1_4
@ %bb.1:
	ldr	r1, [sp]
	ldr	r0, .LCPI1_3
.LPC1_3:
	add	r0, pc, r0
	bl	printf
	mvn	r0, #0
	mov	r6, #0
.LBB1_2:                                @ =>This Inner Loop Header: Depth=1
	mov	r7, r0
	mov	r0, r6
	bl	wait
	add	r1, r7, #1
	cmp	r0, #0
	mov	r0, r1
	bgt	.LBB1_2
@ %bb.3:
	ldr	r0, .LCPI1_4
.LPC1_4:
	add	r0, pc, r0
	bl	printf
	mov	r6, #0
	mov	r2, #136
	mov	r0, r5
	mov	r1, r6
	bl	memset
	ldr	r0, .LCPI1_5
	mov	r1, r4
	mov	r2, r6
.LPC1_5:
	add	r0, pc, r0
	str	r0, [sp, #4]
	mov	r0, #10
	bl	sigaction
	add	sp, sp, #144
	pop	{r4, r5, r6, r7, r11, pc}
.LBB1_4:
	ldr	r0, [sp]
	add	r0, r0, #1
	str	r0, [sp]
	ldr	r0, .LCPI1_2
.LPC1_2:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	fflush
	bl	fork
	cmp	r0, #0
	beq	.LBB1_7
@ %bb.5:
	ldr	r0, [sp]
.LBB1_6:                                @ =>This Inner Loop Header: Depth=1
	bl	pause
	b	.LBB1_6
.LBB1_7:
	bl	_ZL4pokev
	mov	r0, #0
	bl	_exit
	.p2align	2
@ %bb.8:
.LCPI1_0:
	.long	_ZL4leapi-(.LPC1_0+8)
.LCPI1_1:
	.long	_ZL4back-(.LPC1_1+8)
.LCPI1_2:
.Ltmp6:
	.long	stdout(GOT_PREL)-((.LPC1_2+8)-.Ltmp6)
.LCPI1_3:
	.long	.L.str.19-(.LPC1_3+8)
.LCPI1_4:
	.long	.L.str.20-(.LPC1_4+8)
.LCPI1_5:
	.long	_ZL4notei-(.LPC1_5+8)
.Lfunc_end1:
	.size	_ZL6leavesv, .Lfunc_end1-_ZL6leavesv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4notei
	.type	_ZL4notei,%function
	.code	32                              @ @_ZL4notei
_ZL4notei:
	.fnstart
@ %bb.0:
	ldr	r1, .LCPI2_0
.LPC2_0:
	add	r1, pc, r1
	str	r0, [r1]
	ldr	r0, .LCPI2_1
.LPC2_1:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI2_2
	add	r0, r0, #1
.LPC2_2:
	add	r1, pc, r1
	str	r0, [r1]
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI2_0:
	.long	_ZL4last-(.LPC2_0+8)
.LCPI2_1:
	.long	_ZL5count-(.LPC2_1+8)
.LCPI2_2:
	.long	_ZL5count-(.LPC2_2+8)
.Lfunc_end2:
	.size	_ZL4notei, .Lfunc_end2-_ZL4notei
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4pokev
	.type	_ZL4pokev,%function
	.code	32                              @ @_ZL4pokev
_ZL4pokev:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	.pad	#8
	sub	sp, sp, #8
	movw	r0, #11520
	mov	r4, sp
	movt	r0, #305
	str	r0, [sp, #4]
	mov	r0, #0
	str	r0, [sp]
.LBB3_1:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r4
	bl	nanosleep
	cmp	r0, #0
	beq	.LBB3_3
@ %bb.2:                                @   in Loop: Header=BB3_1 Depth=1
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	beq	.LBB3_1
.LBB3_3:
	bl	getppid
	mov	r1, #10
	bl	kill
	add	sp, sp, #8
	pop	{r4, pc}
.Lfunc_end3:
	.size	_ZL4pokev, .Lfunc_end3-_ZL4pokev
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
.LBB4_1:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r4
	bl	nanosleep
	cmp	r0, #0
	beq	.LBB4_3
@ %bb.2:                                @   in Loop: Header=BB4_1 Depth=1
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	beq	.LBB4_1
.LBB4_3:
	add	sp, sp, #8
	pop	{r4, pc}
.Lfunc_end4:
	.size	_ZL3napi, .Lfunc_end4-_ZL3napi
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4telliP9siginfo_tPv
	.type	_ZL4telliP9siginfo_tPv,%function
	.code	32                              @ @_ZL4telliP9siginfo_tPv
_ZL4telliP9siginfo_tPv:
	.fnstart
@ %bb.0:
	ldr	r2, .LCPI5_0
.LPC5_0:
	add	r2, pc, r2
	str	r0, [r2]
	ldr	r0, .LCPI5_1
.LPC5_1:
	ldr	r0, [pc, r0]
	ldr	r2, .LCPI5_2
	add	r0, r0, #1
.LPC5_2:
	add	r2, pc, r2
	str	r0, [r2]
	mov	r2, #0
	ldr	r3, [r1, #12]
	ldr	r0, [r1, #8]
	cmp	r3, #0
	ldr	r1, [r1, #20]
	ldr	r3, .LCPI5_3
	movwgt	r2, #1
.LPC5_3:
	add	r3, pc, r3
	str	r2, [r3]
	ldr	r2, .LCPI5_4
.LPC5_4:
	add	r2, pc, r2
	str	r0, [r2]
	ldr	r0, .LCPI5_5
.LPC5_5:
	add	r0, pc, r0
	str	r1, [r0]
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI5_0:
	.long	_ZL4last-(.LPC5_0+8)
.LCPI5_1:
	.long	_ZL5count-(.LPC5_1+8)
.LCPI5_2:
	.long	_ZL5count-(.LPC5_2+8)
.LCPI5_3:
	.long	_ZL12sender_known-(.LPC5_3+8)
.LCPI5_4:
	.long	_ZL4code-(.LPC5_4+8)
.LCPI5_5:
	.long	_ZL6status-(.LPC5_5+8)
.Lfunc_end5:
	.size	_ZL4telliP9siginfo_tPv, .Lfunc_end5-_ZL4telliP9siginfo_tPv
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4slowv
	.type	_ZL4slowv,%function
	.code	32                              @ @_ZL4slowv
_ZL4slowv:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	mov	r0, #60
	bl	_ZL3napi
	mov	r0, #4
	bl	_exit
.Lfunc_end6:
	.size	_ZL4slowv, .Lfunc_end6-_ZL4slowv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4leapi
	.type	_ZL4leapi,%function
	.code	32                              @ @_ZL4leapi
_ZL4leapi:
	.fnstart
@ %bb.0:
	mov	r1, r0
	ldr	r0, .LCPI7_0
.LPC7_0:
	add	r0, pc, r0
	bl	siglongjmp
	.p2align	2
@ %bb.1:
.LCPI7_0:
	.long	_ZL4back-(.LPC7_0+8)
.Lfunc_end7:
	.size	_ZL4leapi, .Lfunc_end7-_ZL4leapi
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL5outeri
	.type	_ZL5outeri,%function
	.code	32                              @ @_ZL5outeri
_ZL5outeri:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r11, lr}
	push	{r4, r5, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	ldr	r1, .LCPI8_0
	cmp	r0, #10
.LPC8_0:
	add	r1, pc, r1
	str	r0, [r1]
	ldr	r1, .LCPI8_1
.LPC8_1:
	ldr	r1, [pc, r1]
	ldr	r2, .LCPI8_2
	add	r1, r1, #1
.LPC8_2:
	add	r2, pc, r2
	str	r1, [r2]
	bne	.LBB8_8
@ %bb.1:
	bl	getpid
	mov	r1, #12
	bl	kill
	bl	fork
	cmp	r0, #0
	beq	.LBB8_9
@ %bb.2:
	add	r5, sp, #4
	mov	r4, r0
.LBB8_3:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r4
	mov	r1, r5
	mov	r2, #0
	bl	waitpid
	cmn	r0, #1
	bgt	.LBB8_6
@ %bb.4:                                @   in Loop: Header=BB8_3 Depth=1
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	beq	.LBB8_3
@ %bb.5:
	rsb	r0, r0, #0
	b	.LBB8_7
.LBB8_6:
	ldr	r1, [sp, #4]
	ubfx	r0, r1, #8, #8
	ands	r1, r1, #127
	addne	r0, r1, #1000
.LBB8_7:
	ldr	r1, .LCPI8_3
.LPC8_3:
	add	r1, pc, r1
	str	r0, [r1]
.LBB8_8:
	add	sp, sp, #8
	pop	{r4, r5, r11, pc}
.LBB8_9:
	mov	r0, #6
	bl	_exit
	.p2align	2
@ %bb.10:
.LCPI8_0:
	.long	_ZL4last-(.LPC8_0+8)
.LCPI8_1:
	.long	_ZL5count-(.LPC8_1+8)
.LCPI8_2:
	.long	_ZL5count-(.LPC8_2+8)
.LCPI8_3:
	.long	_ZL6status-(.LPC8_3+8)
.Lfunc_end8:
	.size	_ZL5outeri, .Lfunc_end8-_ZL5outeri
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4stayv
	.type	_ZL4stayv,%function
	.code	32                              @ @_ZL4stayv
_ZL4stayv:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	.pad	#144
	sub	sp, sp, #144
	add	r4, sp, #4
	mov	r1, #0
	add	r0, r4, #4
	mov	r2, #136
	bl	memset
	ldr	r0, .LCPI9_0
	mov	r1, r4
	mov	r2, #0
.LPC9_0:
	add	r0, pc, r0
	str	r0, [sp, #4]
	mov	r0, #15
	bl	sigaction
	bl	getppid
	mov	r1, #12
	bl	kill
.LBB9_1:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI9_1
.LPC9_1:
	ldr	r0, [pc, r0]
	cmp	r0, #0
	bne	.LBB9_3
@ %bb.2:                                @   in Loop: Header=BB9_1 Depth=1
	bl	pause
	b	.LBB9_1
.LBB9_3:
	ldr	r0, .LCPI9_2
.LPC9_2:
	ldr	r0, [pc, r0]
	add	r0, r0, #40
	bl	_exit
	.p2align	2
@ %bb.4:
.LCPI9_0:
	.long	_ZL4notei-(.LPC9_0+8)
.LCPI9_1:
	.long	_ZL5count-(.LPC9_1+8)
.LCPI9_2:
	.long	_ZL5count-(.LPC9_2+8)
.Lfunc_end9:
	.size	_ZL4stayv, .Lfunc_end9-_ZL4stayv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4posti
	.type	_ZL4posti,%function
	.code	32                              @ @_ZL4posti
_ZL4posti:
	.fnstart
@ %bb.0:
	.save	{r4, lr}
	push	{r4, lr}
	mov	r4, r0
	bl	pthread_self
	ldr	r1, .LCPI10_0
.LPC10_0:
	add	r1, pc, r1
	str	r0, [r1]
	ldr	r0, .LCPI10_1
.LPC10_1:
	add	r0, pc, r0
	str	r4, [r0]
	ldr	r0, .LCPI10_2
.LPC10_2:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI10_3
	add	r0, r0, #1
.LPC10_3:
	add	r1, pc, r1
	str	r0, [r1]
	ldr	r0, .LCPI10_4
.LPC10_4:
	add	r0, pc, r0
	pop	{r4, lr}
	b	sem_post
	.p2align	2
@ %bb.1:
.LCPI10_0:
	.long	_ZL4took-(.LPC10_0+8)
.LCPI10_1:
	.long	_ZL4last-(.LPC10_1+8)
.LCPI10_2:
	.long	_ZL5count-(.LPC10_2+8)
.LCPI10_3:
	.long	_ZL5count-(.LPC10_3+8)
.LCPI10_4:
	.long	_ZL5ready-(.LPC10_4+8)
.Lfunc_end10:
	.size	_ZL4posti, .Lfunc_end10-_ZL4posti
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL6workerPv
	.type	_ZL6workerPv,%function
	.code	32                              @ @_ZL6workerPv
_ZL6workerPv:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r4, r0
	ldr	r0, .LCPI11_0
	mov	r1, #10
.LPC11_0:
	ldr	r0, [pc, r0]
	bl	pthread_kill
	ldr	r0, .LCPI11_1
.LPC11_1:
	ldr	r0, [pc, r0]
	cmp	r0, #1
	bgt	.LBB11_6
@ %bb.1:
	movw	r6, #16960
	mov	r7, #0
	movt	r6, #15
	mov	r5, sp
	b	.LBB11_3
.LBB11_2:                               @   in Loop: Header=BB11_3 Depth=1
	ldr	r0, .LCPI11_2
.LPC11_2:
	ldr	r0, [pc, r0]
	cmp	r0, #2
	bge	.LBB11_6
.LBB11_3:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB11_4 Depth 2
	str	r6, [sp, #4]
	str	r7, [sp]
.LBB11_4:                               @   Parent Loop BB11_3 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	mov	r0, r5
	mov	r1, r5
	bl	nanosleep
	cmp	r0, #0
	beq	.LBB11_2
@ %bb.5:                                @   in Loop: Header=BB11_4 Depth=2
	bl	__errno_location
	ldr	r0, [r0]
	cmp	r0, #4
	beq	.LBB11_4
	b	.LBB11_2
.LBB11_6:
	mov	r0, r4
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r11, pc}
	.p2align	2
@ %bb.7:
.LCPI11_0:
	.long	_ZL11main_thread-(.LPC11_0+8)
.LCPI11_1:
	.long	_ZL5count-(.LPC11_1+8)
.LCPI11_2:
	.long	_ZL5count-(.LPC11_2+8)
.Lfunc_end11:
	.size	_ZL6workerPv, .Lfunc_end11-_ZL6workerPv
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL5guardPv
	.type	_ZL5guardPv,%function
	.code	32                              @ @_ZL5guardPv
_ZL5guardPv:
	.fnstart
@ %bb.0:
	.save	{r11, lr}
	push	{r11, lr}
	.pad	#8
	sub	sp, sp, #8
	add	r1, sp, #4
	bl	sigwait
	ldr	r0, [sp, #4]
	add	sp, sp, #8
	pop	{r11, pc}
.Lfunc_end12:
	.size	_ZL5guardPv, .Lfunc_end12-_ZL5guardPv
	.fnend
                                        @ -- End function
	.type	_ZL5count,%object               @ @_ZL5count
	.local	_ZL5count
	.comm	_ZL5count,4,4
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"system %d\n"
	.size	.L.str, 11

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"exit 7"
	.size	.L.str.1, 7

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"ignored end %d\n"
	.size	.L.str.2, 16

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"spin %d %d %d, end %d\n"
	.size	.L.str.3, 23

	.type	_ZL4last,%object                @ @_ZL4last
	.local	_ZL4last
	.comm	_ZL4last,4,4
	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"pause %d %s, count %d, end %d\n"
	.size	.L.str.4, 31

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"sleep %d %s, left %d, end %d\n"
	.size	.L.str.5, 30

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"rest %d, end %d\n"
	.size	.L.str.6, 17

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"read %d %s, end %d\n"
	.size	.L.str.7, 20

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"x"
	.size	.L.str.8, 2

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"restarted read %d %c, count %d, end %d\n"
	.size	.L.str.9, 40

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"child %d %d, known %d, exited %d, status %d"
	.size	.L.str.10, 44

	.type	_ZL12sender_known,%object       @ @_ZL12sender_known
	.local	_ZL12sender_known
	.comm	_ZL12sender_known,4,4
	.type	_ZL4code,%object                @ @_ZL4code
	.local	_ZL4code
	.comm	_ZL4code,4,4
	.type	_ZL6status,%object              @ @_ZL6status
	.local	_ZL6status
	.comm	_ZL6status,4,4
	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	", end %d\n"
	.size	.L.str.11, 10

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"child killed %d, status %d, end %d\n"
	.size	.L.str.12, 36

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"end %d, count %d"
	.size	.L.str.13, 17

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	", pending %d"
	.size	.L.str.14, 13

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	", suspended %d %s, count %d\n"
	.size	.L.str.15, 29

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"waited %d %d, user %d, count %d, end %d\n"
	.size	.L.str.16, 41

	.type	.L.str.17,%object               @ @.str.17
.L.str.17:
	.asciz	"nothing %d %s\n"
	.size	.L.str.17, 15

	.type	_ZL6target,%object              @ @_ZL6target
	.local	_ZL6target
	.comm	_ZL6target,4,4
	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"sigwait %d %d, end %d\n"
	.size	.L.str.18, 23

	.type	_ZL4back,%object                @ @_ZL4back
	.local	_ZL4back
	.comm	_ZL4back,392,8
	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"jumps %d"
	.size	.L.str.19, 9

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	", children %d\n"
	.size	.L.str.20, 15

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"nested %d, last %d, status %d, end %d\n"
	.size	.L.str.21, 39

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"child caught it %d\n"
	.size	.L.str.22, 20

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"nobody catches %d\n"
	.size	.L.str.23, 19

	.type	_ZL5ready,%object               @ @_ZL5ready
	.local	_ZL5ready
	.comm	_ZL5ready,16,4
	.type	_ZL11main_thread,%object        @ @_ZL11main_thread
	.local	_ZL11main_thread
	.comm	_ZL11main_thread,4,4
	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"in main %d"
	.size	.L.str.24, 11

	.type	_ZL4took,%object                @ @_ZL4took
	.local	_ZL4took
	.comm	_ZL4took,4,4
	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	", in the other %d"
	.size	.L.str.25, 18

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	", guard %d, count %d, end %d\n"
	.size	.L.str.26, 30

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym _ZL4notei
	.addrsig_sym _ZL4telliP9siginfo_tPv
	.addrsig_sym _ZL4leapi
	.addrsig_sym _ZL5outeri
	.addrsig_sym _ZL4posti
	.addrsig_sym _ZL6workerPv
	.addrsig_sym _ZL5guardPv
	.addrsig_sym _ZL5count
	.addrsig_sym _ZL4last
	.addrsig_sym _ZL12sender_known
	.addrsig_sym _ZL4code
	.addrsig_sym _ZL6status
	.addrsig_sym _ZL6target
	.addrsig_sym _ZL4back
	.addrsig_sym _ZL5ready
	.addrsig_sym _ZL4took
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

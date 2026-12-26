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
	.file	"spent.cpp"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#108
	sub	sp, sp, #108
	ldr	r0, .LCPI0_0
	mov	r1, #0
	mov	r2, #2
	mov	r3, #0
.LPC0_0:
	ldr	r0, [pc, r0]
	ldr	r0, [r0]
	bl	setvbuf
	add	r1, sp, #16
	mov	r0, #1
	bl	clock_gettime
	add	r1, sp, #16
	mov	r0, #2
	ldr	r7, [sp, #16]
	ldr	r6, [sp, #20]
	bl	clock_gettime
	ldr	r0, [sp, #20]
	ldr	r8, [sp, #16]
	str	r0, [sp, #4]                    @ 4-byte Spill
	bl	clock
	str	r0, [sp, #8]                    @ 4-byte Spill
	movw	r0, #18928
	movt	r0, #2
	bl	usleep
	add	r1, sp, #16
	mov	r0, #1
	bl	clock_gettime
	add	r1, sp, #16
	mov	r0, #2
	ldr	r5, [sp, #16]
	ldr	r11, [sp, #20]
	bl	clock_gettime
	mov	r0, r7
	bl	__aeabi_i2d
	mov	r7, r0
	mov	r0, r6
	mov	r10, r1
	bl	__aeabi_i2d
	movw	r9, #52581
	mov	r2, #0
	movt	r9, #16845
	mov	r3, r9
	bl	__aeabi_ddiv
	mov	r2, r7
	mov	r3, r10
	bl	__aeabi_dadd
	mov	r6, r0
	mov	r0, r5
	mov	r7, r1
	bl	__aeabi_i2d
	mov	r5, r0
	mov	r0, r11
	mov	r4, r1
	bl	__aeabi_i2d
	mov	r2, #0
	mov	r3, r9
	mov	r10, r9
	bl	__aeabi_ddiv
	mov	r2, r5
	mov	r3, r4
	bl	__aeabi_dadd
	mov	r2, r6
	mov	r3, r7
	bl	__aeabi_dsub
	movw	r9, #13107
	movw	r2, #13107
	movt	r9, #16323
	movt	r2, #13107
	mov	r3, r9
	bl	__aeabi_dcmpge
	mov	r4, r0
	mov	r0, r8
	bl	__aeabi_i2d
	mov	r5, r0
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	mov	r6, r1
	bl	__aeabi_i2d
	mov	r2, #0
	mov	r3, r10
	bl	__aeabi_ddiv
	mov	r2, r5
	mov	r3, r6
	bl	__aeabi_dadd
	mov	r8, r0
	ldr	r0, [sp, #16]
	mov	r11, r1
	ldr	r5, [sp, #20]
	bl	__aeabi_i2d
	mov	r6, r0
	mov	r0, r5
	mov	r7, r1
	bl	__aeabi_i2d
	mov	r2, #0
	mov	r3, r10
	bl	__aeabi_ddiv
	mov	r2, r6
	mov	r3, r7
	bl	__aeabi_dadd
	mov	r2, r8
	mov	r3, r11
	bl	__aeabi_dsub
	movw	r5, #39322
	movw	r3, #39321
	movt	r5, #39321
	movt	r3, #16313
	mov	r2, r5
	bl	__aeabi_dcmplt
	cmp	r4, #0
	mov	r6, r0
	movwne	r4, #1
	cmp	r0, #0
	movwne	r6, #1
	bl	clock
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	mov	r3, #0
	mov	r2, r6
	sub	r0, r0, r1
	movw	r1, #34464
	movt	r1, #1
	cmp	r0, r1
	ldr	r0, .LCPI0_1
	movwlt	r3, #1
	mov	r1, r4
.LPC0_1:
	add	r0, pc, r0
	bl	printf
	movw	r1, #39321
	mov	r0, r5
	movt	r1, #16297
	bl	_ZL4spind
	add	r1, sp, #16
	mov	r0, #2
	bl	clock_gettime
	ldr	r0, [sp, #16]
	ldr	r4, [sp, #20]
	bl	__aeabi_i2d
	mov	r6, r0
	mov	r0, r4
	mov	r7, r1
	bl	__aeabi_i2d
	mov	r2, #0
	mov	r3, r10
	bl	__aeabi_ddiv
	mov	r2, r6
	mov	r3, r7
	bl	__aeabi_dadd
	mov	r2, r8
	mov	r3, r11
	bl	__aeabi_dsub
	movw	r2, #20972
	movw	r3, #60293
	movt	r2, #7864
	movt	r3, #16289
	mov	r4, r0
	mov	r6, r1
	bl	__aeabi_dcmpgt
	movw	r2, #13108
	mov	r7, r0
	movt	r2, #13107
	mov	r0, r4
	mov	r1, r6
	mov	r3, r9
	bl	__aeabi_dcmplt
	ldr	r9, .LCPI0_2
	cmp	r0, #0
	ldr	r2, .LCPI0_3
	ldr	r0, .LCPI0_4
.LPC0_2:
	add	r9, pc, r9
.LPC0_3:
	add	r2, pc, r2
.LPC0_4:
	add	r0, pc, r0
	mov	r1, r2
	movne	r1, r9
	cmp	r7, #0
	moveq	r1, r2
	bl	printf
	add	r1, sp, #16
	mov	r0, #3
	bl	clock_gettime
	ldr	r0, [sp, #16]
	ldr	r4, [sp, #20]
	bl	__aeabi_i2d
	mov	r6, r0
	mov	r0, r4
	mov	r7, r1
	bl	__aeabi_i2d
	mov	r2, #0
	mov	r3, r10
	bl	__aeabi_ddiv
	mov	r2, r6
	mov	r3, r7
	bl	__aeabi_dadd
	mov	r2, r8
	mov	r3, r11
	bl	__aeabi_dsub
	movw	r3, #39321
	mov	r2, r5
	movt	r3, #16297
	bl	__aeabi_dcmpge
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI0_5
	movwne	r1, #1
.LPC0_5:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_6
	mov	r0, #26
.LPC0_6:
	add	r1, pc, r1
	bl	signal
	ldr	r1, .LCPI0_7
	mov	r0, #1
	mov	r2, #0
.LPC0_7:
	add	r1, pc, r1
	bl	setitimer
	mov	r1, r0
	ldr	r0, .LCPI0_8
.LPC0_8:
	add	r0, pc, r0
	bl	printf
	add	r5, sp, #16
	mov	r0, #1
	mov	r1, r5
	bl	getitimer
	ldr	r0, [sp, #28]
	movw	r1, #40000
	sub	r0, r0, #1
	cmp	r0, r1
	ldr	r0, .LCPI0_9
	mov	r1, #0
.LPC0_9:
	add	r0, pc, r0
	movwlo	r1, #1
	bl	printf
	movw	r0, #60000
	bl	usleep
	ldr	r4, .LCPI0_10
.LPC0_10:
	add	r4, pc, r4
	ldr	r1, [r4, #104]
	ldr	r0, .LCPI0_11
.LPC0_11:
	add	r0, pc, r0
	bl	printf
	movw	r0, #7864
	movw	r1, #47185
	movt	r0, #60293
	movt	r1, #16302
	bl	_ZL4spind
	mov	r0, #1
	mov	r1, r5
	bl	getitimer
	ldr	r1, [r4, #104]
	ldr	r2, [sp, #28]
	ldr	r0, .LCPI0_12
.LPC0_12:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	mov	r2, #0
	str	r0, [sp, #100]
	mov	r10, #0
	str	r0, [sp, #96]
	str	r0, [sp, #92]
	str	r0, [sp, #88]
	mov	r0, #1
	ldr	r1, .LCPI0_13
.LPC0_13:
	add	r1, pc, r1
	bl	setitimer
	movw	r11, #5243
	movw	r6, #31457
	movt	r11, #18350
	movt	r6, #16308
	mov	r0, r11
	mov	r1, r6
	bl	_ZL4spind
	add	r7, sp, #88
	mov	r0, #1
	mov	r2, r5
	mov	r1, r7
	bl	setitimer
	ldr	r0, [r4, #104]
	mov	r1, #0
	ldr	r2, [sp, #20]
	ldr	r8, .LCPI0_14
	cmp	r0, #3
	movwgt	r1, #1
.LPC0_14:
	add	r8, pc, r8
	mov	r0, r8
	bl	printf
	ldr	r1, .LCPI0_15
	mov	r0, #27
.LPC0_15:
	add	r1, pc, r1
	bl	signal
	ldr	r1, .LCPI0_16
	mov	r0, #2
	mov	r2, #0
.LPC0_16:
	add	r1, pc, r1
	bl	setitimer
	mov	r1, r0
	ldr	r0, .LCPI0_17
.LPC0_17:
	add	r0, pc, r0
	bl	printf
	mov	r0, #2
	mov	r1, r5
	bl	getitimer
	ldr	r0, [sp, #28]
	movw	r1, #40000
	sub	r0, r0, #1
	cmp	r0, r1
	ldr	r0, .LCPI0_18
	mov	r1, #0
.LPC0_18:
	add	r0, pc, r0
	movwlo	r1, #1
	bl	printf
	movw	r0, #60000
	bl	usleep
	ldr	r1, [r4, #108]
	ldr	r0, .LCPI0_19
.LPC0_19:
	add	r0, pc, r0
	bl	printf
	movw	r0, #7864
	movw	r1, #47185
	movt	r0, #60293
	movt	r1, #16302
	bl	_ZL4spind
	mov	r0, #2
	mov	r1, r5
	bl	getitimer
	ldr	r1, [r4, #108]
	ldr	r2, [sp, #28]
	ldr	r0, .LCPI0_20
.LPC0_20:
	add	r0, pc, r0
	bl	printf
	str	r10, [sp, #100]
	mov	r0, #2
	str	r10, [sp, #96]
	mov	r2, #0
	str	r10, [sp, #92]
	str	r10, [sp, #88]
	ldr	r1, .LCPI0_21
.LPC0_21:
	add	r1, pc, r1
	bl	setitimer
	mov	r0, r11
	mov	r1, r6
	bl	_ZL4spind
	mov	r0, #2
	mov	r1, r7
	mov	r2, r5
	bl	setitimer
	ldr	r0, [r4, #108]
	mov	r1, #0
	ldr	r2, [sp, #20]
	cmp	r0, #3
	mov	r0, r8
	movwgt	r1, #1
	bl	printf
	mov	r0, #3
	mov	r1, #0
	mov	r2, #0
	bl	setitimer
	mov	r1, r0
	ldr	r0, .LCPI0_22
.LPC0_22:
	add	r0, pc, r0
	bl	printf
	bl	__errno_location
	str	r0, [sp, #8]                    @ 4-byte Spill
	ldr	r0, [r0]
	sub	r0, r0, #22
	clz	r0, r0
	lsr	r1, r0, #5
	ldr	r0, .LCPI0_23
.LPC0_23:
	add	r0, pc, r0
	bl	printf
	bl	fork
	cmp	r0, #0
	beq	.LBB0_4
@ %bb.1:
	add	r7, sp, #16
	mvn	r0, #0
	mov	r1, r7
	bl	getrusage
	ldr	r0, [sp, #16]
	ldr	r4, [sp, #20]
	bl	__aeabi_i2d
	mov	r5, r0
	mov	r0, r4
	mov	r6, r1
	bl	__aeabi_i2d
	movw	r10, #33920
	mov	r2, #0
	movt	r10, #16686
	mov	r3, r10
	bl	__aeabi_ddiv
	mov	r2, r5
	mov	r3, r6
	bl	__aeabi_dadd
	movw	r3, #0
	mov	r2, #0
	movt	r3, #16473
	bl	__aeabi_dmul
	bl	__aeabi_d2iz
	mov	r1, r0
	ldr	r0, .LCPI0_24
.LPC0_24:
	add	r0, pc, r0
	bl	printf
	mov	r0, #0
	bl	wait
	mvn	r0, #0
	mov	r1, r7
	bl	getrusage
	ldr	r0, [sp, #16]
	ldr	r5, [sp, #20]
	ldr	r4, [sp, #24]
	ldr	r11, [sp, #28]
	bl	__aeabi_i2d
	mov	r7, r0
	mov	r0, r5
	mov	r8, r1
	bl	__aeabi_i2d
	mov	r2, #0
	mov	r3, r10
	bl	__aeabi_ddiv
	mov	r2, r7
	mov	r3, r8
	bl	__aeabi_dadd
	mov	r5, r0
	mov	r0, r4
	mov	r7, r1
	bl	__aeabi_i2d
	mov	r4, r0
	mov	r0, r11
	mov	r6, r1
	bl	__aeabi_i2d
	mov	r2, #0
	mov	r3, r10
	bl	__aeabi_ddiv
	mov	r2, r4
	mov	r3, r6
	bl	__aeabi_dadd
	mov	r2, r0
	mov	r3, r1
	mov	r0, r5
	mov	r1, r7
	bl	__aeabi_dadd
	movw	r2, #20972
	movw	r3, #60293
	movt	r2, #7864
	movt	r3, #16289
	mov	r4, r0
	mov	r5, r1
	bl	__aeabi_dcmpgt
	movw	r2, #13108
	movw	r3, #13107
	mov	r6, r0
	movt	r2, #13107
	movt	r3, #16323
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_dcmplt
	cmp	r0, #0
	ldr	r0, .LCPI0_25
.LPC0_25:
	add	r0, pc, r0
	moveq	r9, r0
	cmp	r6, #0
	moveq	r9, r0
	ldr	r0, .LCPI0_26
	mov	r1, r9
.LPC0_26:
	add	r0, pc, r0
	bl	printf
	add	r9, sp, #16
	mov	r0, #0
	mov	r1, r9
	bl	getrusage
	add	r8, sp, #16
	ldm	r8, {r0, r5, r7, r8}
	bl	__aeabi_i2d
	mov	r6, r0
	mov	r0, r5
	mov	r4, r1
	bl	__aeabi_i2d
	mov	r2, #0
	mov	r3, r10
	bl	__aeabi_ddiv
	mov	r2, r6
	mov	r3, r4
	bl	__aeabi_dadd
	mov	r5, r0
	mov	r0, r7
	mov	r6, r1
	bl	__aeabi_i2d
	mov	r4, r0
	mov	r0, r8
	mov	r7, r1
	bl	__aeabi_i2d
	mov	r2, #0
	mov	r3, r10
	bl	__aeabi_ddiv
	mov	r2, r4
	mov	r3, r7
	bl	__aeabi_dadd
	mov	r2, r0
	mov	r3, r1
	mov	r0, r5
	mov	r1, r6
	bl	__aeabi_dadd
	movw	r3, #0
	mov	r2, #0
	movt	r3, #16336
	bl	__aeabi_dcmpgt
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI0_27
	movwne	r1, #1
.LPC0_27:
	add	r0, pc, r0
	bl	printf
	add	r0, sp, #88
	bl	times
	add	r7, sp, #88
	cmp	r0, #0
	mov	r1, #0
	ldm	r7, {r0, r2, r3, r7}
	movwgt	r1, #1
	add	r0, r2, r0
	mov	r2, #0
	cmp	r0, #24
	add	r0, r7, r3
	movwgt	r2, #1
	cmp	r0, #3
	ldr	r0, .LCPI0_28
	mov	r3, #0
	movwgt	r3, #1
.LPC0_28:
	add	r0, pc, r0
	bl	printf
	mov	r0, #7
	mov	r1, r9
	bl	getrusage
	mov	r1, r0
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	ldr	r0, [r0]
	sub	r0, r0, #22
	clz	r0, r0
	lsr	r2, r0, #5
	ldr	r0, .LCPI0_29
.LPC0_29:
	add	r0, pc, r0
	bl	printf
	mov	r0, #27
	mov	r1, #0
	bl	signal
	bl	fork
	cmp	r0, #0
	bne	.LBB0_3
@ %bb.2:
	ldr	r1, .LCPI0_30
	mov	r0, #2
	mov	r2, #0
	mov	r4, #0
.LPC0_30:
	add	r1, pc, r1
	bl	setitimer
	str	r4, [sp]
	ldr	r0, .LCPI0_31
	ldr	r1, .LCPI0_32
	ldr	r2, .LCPI0_33
.LPC0_31:
	add	r0, pc, r0
	ldr	r3, .LCPI0_34
.LPC0_32:
	add	r1, pc, r1
.LPC0_33:
	add	r2, pc, r2
.LPC0_34:
	add	r3, pc, r3
	bl	execl
.LBB0_3:
	add	r0, sp, #12
	bl	wait
	ldr	r0, [sp, #12]
	ldr	r2, .LCPI0_35
	and	r0, r0, #127
	ldr	r1, .LCPI0_36
	cmp	r0, #27
	ldr	r0, .LCPI0_37
.LPC0_35:
	add	r2, pc, r2
.LPC0_36:
	add	r1, pc, r1
.LPC0_37:
	add	r0, pc, r0
	moveq	r1, r2
	bl	printf
	mov	r0, #0
	add	sp, sp, #108
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.LBB0_4:
	mov	r0, #2
	bl	_ZL2ati
	movw	r4, #39322
	movw	r5, #39321
	movt	r4, #39321
	movt	r5, #16297
	mov	r2, r4
	mov	r3, r5
	bl	__aeabi_dcmplt
	mov	r1, r0
	cmp	r0, #0
	ldr	r0, .LCPI0_38
	movwne	r1, #1
.LPC0_38:
	add	r0, pc, r0
	bl	printf
	mov	r0, r4
	mov	r1, r5
	bl	_ZL4spind
	mov	r0, #0
	bl	_exit
	.p2align	2
@ %bb.5:
.LCPI0_0:
.Ltmp0:
	.long	stdout(GOT_PREL)-((.LPC0_0+8)-.Ltmp0)
.LCPI0_1:
	.long	.L.str-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.24-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.25-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.1-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.2-(.LPC0_5+8)
.LCPI0_6:
	.long	_ZL4ringi-(.LPC0_6+8)
.LCPI0_7:
	.long	.L__const.main.once-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.3-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.4-(.LPC0_9+8)
.LCPI0_10:
	.long	_ZL4rung-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.5-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.6-(.LPC0_12+8)
.LCPI0_13:
	.long	.L__const.main.often-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.7-(.LPC0_14+8)
.LCPI0_15:
	.long	_ZL4ringi-(.LPC0_15+8)
.LCPI0_16:
	.long	.L__const.main.once-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str.3-(.LPC0_17+8)
.LCPI0_18:
	.long	.L.str.4-(.LPC0_18+8)
.LCPI0_19:
	.long	.L.str.5-(.LPC0_19+8)
.LCPI0_20:
	.long	.L.str.6-(.LPC0_20+8)
.LCPI0_21:
	.long	.L__const.main.often-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str.8-(.LPC0_22+8)
.LCPI0_23:
	.long	.L.str.9-(.LPC0_23+8)
.LCPI0_24:
	.long	.L.str.11-(.LPC0_24+8)
.LCPI0_25:
	.long	.L.str.25-(.LPC0_25+8)
.LCPI0_26:
	.long	.L.str.12-(.LPC0_26+8)
.LCPI0_27:
	.long	.L.str.13-(.LPC0_27+8)
.LCPI0_28:
	.long	.L.str.14-(.LPC0_28+8)
.LCPI0_29:
	.long	.L.str.15-(.LPC0_29+8)
.LCPI0_30:
	.long	.L__const.main.once.16-(.LPC0_30+8)
.LCPI0_31:
	.long	.L.str.17-(.LPC0_31+8)
.LCPI0_32:
	.long	.L.str.18-(.LPC0_32+8)
.LCPI0_33:
	.long	.L.str.19-(.LPC0_33+8)
.LCPI0_34:
	.long	.L.str.20-(.LPC0_34+8)
.LCPI0_35:
	.long	.L.str.22-(.LPC0_35+8)
.LCPI0_36:
	.long	.L.str.23-(.LPC0_36+8)
.LCPI0_37:
	.long	.L.str.21-(.LPC0_37+8)
.LCPI0_38:
	.long	.L.str.10-(.LPC0_38+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL2ati
	.type	_ZL2ati,%function
	.code	32                              @ @_ZL2ati
_ZL2ati:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	.pad	#8
	sub	sp, sp, #8
	mov	r1, sp
	bl	clock_gettime
	ldm	sp, {r0, r4}
	bl	__aeabi_i2d
	mov	r5, r0
	mov	r0, r4
	mov	r6, r1
	bl	__aeabi_i2d
	movw	r3, #52581
	mov	r2, #0
	movt	r3, #16845
	bl	__aeabi_ddiv
	mov	r2, r5
	mov	r3, r6
	bl	__aeabi_dadd
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}
.Lfunc_end1:
	.size	_ZL2ati, .Lfunc_end1-_ZL2ati
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4spind
	.type	_ZL4spind,%function
	.code	32                              @ @_ZL4spind
_ZL4spind:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#12
	sub	sp, sp, #12
	mov	r10, r1
	add	r1, sp, #4
	mov	r11, r0
	mov	r0, #2
	bl	clock_gettime
	add	r1, sp, #4
	ldmib	sp, {r6, r7}
	mov	r0, #2
	bl	clock_gettime
	mov	r0, r6
	bl	__aeabi_i2d
	mov	r6, r0
	mov	r0, r7
	mov	r9, r1
	bl	__aeabi_i2d
	movw	r3, #52581
	mov	r2, #0
	movt	r3, #16845
	mov	r4, #0
	bl	__aeabi_ddiv
	mov	r2, r6
	mov	r3, r9
	bl	__aeabi_dadd
	mov	r6, r0
	ldmib	sp, {r0, r9}
	mov	r7, r1
	bl	__aeabi_i2d
	mov	r8, r0
	mov	r0, r9
	mov	r5, r1
	bl	__aeabi_i2d
	movw	r3, #52581
	mov	r2, #0
	movt	r3, #16845
	bl	__aeabi_ddiv
	mov	r2, r8
	mov	r3, r5
	bl	__aeabi_dadd
	mov	r2, r6
	mov	r3, r7
	bl	__aeabi_dsub
	mov	r2, r11
	mov	r3, r10
	bl	__aeabi_dcmplt
	cmp	r0, #0
	beq	.LBB2_4
@ %bb.1:
	ldr	r9, .LCPI2_0
.LPC2_0:
	add	r9, pc, r9
.LBB2_2:                                @ =>This Inner Loop Header: Depth=1
	ldr	r0, .LCPI2_1
.LPC2_1:
	ldr	r0, [pc, r0]
	add	r0, r0, r4
	add	r4, r4, #1
	cmp	r4, #500
	str	r0, [r9]
	bne	.LBB2_2
@ %bb.3:                                @   in Loop: Header=BB2_2 Depth=1
	add	r1, sp, #4
	mov	r0, #2
	bl	clock_gettime
	ldmib	sp, {r0, r4}
	bl	__aeabi_i2d
	mov	r5, r0
	mov	r0, r4
	mov	r8, r1
	bl	__aeabi_i2d
	movw	r3, #52581
	mov	r2, #0
	movt	r3, #16845
	mov	r4, #0
	bl	__aeabi_ddiv
	mov	r2, r5
	mov	r3, r8
	bl	__aeabi_dadd
	mov	r2, r6
	mov	r3, r7
	bl	__aeabi_dsub
	mov	r2, r11
	mov	r3, r10
	bl	__aeabi_dcmplt
	cmp	r0, #0
	bne	.LBB2_2
.LBB2_4:
	add	sp, sp, #12
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.5:
.LCPI2_0:
	.long	_ZL4work-(.LPC2_0+8)
.LCPI2_1:
	.long	_ZL4work-(.LPC2_1+8)
.Lfunc_end2:
	.size	_ZL4spind, .Lfunc_end2-_ZL4spind
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function _ZL4ringi
	.type	_ZL4ringi,%function
	.code	32                              @ @_ZL4ringi
_ZL4ringi:
	.fnstart
@ %bb.0:
	ldr	r1, .LCPI3_0
.LPC3_0:
	add	r1, pc, r1
	ldr	r2, [r1, r0, lsl #2]
	add	r2, r2, #1
	str	r2, [r1, r0, lsl #2]
	bx	lr
	.p2align	2
@ %bb.1:
.LCPI3_0:
	.long	_ZL4rung-(.LPC3_0+8)
.Lfunc_end3:
	.size	_ZL4ringi, .Lfunc_end3-_ZL4ringi
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"asleep: %d, used %d, clock %d\n"
	.size	.L.str, 31

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"busy: %s\n"
	.size	.L.str.1, 10

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"thread: %d\n"
	.size	.L.str.2, 12

	.type	.L__const.main.once,%object     @ @__const.main.once
	.section	.rodata.cst16,"aM",%progbits,16
	.p2align	2, 0x0
.L__const.main.once:
	.zero	8
	.long	0                               @ 0x0
	.long	30000                           @ 0x7530
	.size	.L__const.main.once, 16

	.type	.L.str.3,%object                @ @.str.3
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.3:
	.asciz	"set: %d\n"
	.size	.L.str.3, 9

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"left: %d\n"
	.size	.L.str.4, 10

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"asleep: %d\n"
	.size	.L.str.5, 12

	.type	_ZL4rung,%object                @ @_ZL4rung
	.local	_ZL4rung
	.comm	_ZL4rung,128,4
	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"awake: %d, left %d\n"
	.size	.L.str.6, 20

	.type	.L__const.main.often,%object    @ @__const.main.often
	.section	.rodata.cst16,"aM",%progbits,16
	.p2align	2, 0x0
.L__const.main.often:
	.long	0                               @ 0x0
	.long	10000                           @ 0x2710
	.long	0                               @ 0x0
	.long	10000                           @ 0x2710
	.size	.L__const.main.often, 16

	.type	.L.str.7,%object                @ @.str.7
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.7:
	.asciz	"often: %d, every %d\n"
	.size	.L.str.7, 21

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"fourth: %d"
	.size	.L.str.8, 11

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	" %d\n"
	.size	.L.str.9, 5

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"child starts at %d\n"
	.size	.L.str.10, 20

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"before wait: %d\n"
	.size	.L.str.11, 17

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"after: %s\n"
	.size	.L.str.12, 11

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"own: %d\n"
	.size	.L.str.13, 9

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"times: %d %d %d\n"
	.size	.L.str.14, 17

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	"bad: %d %d\n"
	.size	.L.str.15, 12

	.type	.L__const.main.once.16,%object  @ @__const.main.once.16
	.section	.rodata.cst16,"aM",%progbits,16
	.p2align	2, 0x0
.L__const.main.once.16:
	.zero	8
	.long	0                               @ 0x0
	.long	20000                           @ 0x4e20
	.size	.L__const.main.once.16, 16

	.type	.L.str.17,%object               @ @.str.17
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.17:
	.asciz	"/bin/sh"
	.size	.L.str.17, 8

	.type	.L.str.18,%object               @ @.str.18
.L.str.18:
	.asciz	"sh"
	.size	.L.str.18, 3

	.type	.L.str.19,%object               @ @.str.19
.L.str.19:
	.asciz	"-c"
	.size	.L.str.19, 3

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	"while :; do :; done"
	.size	.L.str.20, 20

	.type	.L.str.21,%object               @ @.str.21
.L.str.21:
	.asciz	"ended by %s\n"
	.size	.L.str.21, 13

	.type	.L.str.22,%object               @ @.str.22
.L.str.22:
	.asciz	"SIGPROF"
	.size	.L.str.22, 8

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"something else"
	.size	.L.str.23, 15

	.type	_ZL4work,%object                @ @_ZL4work
	.local	_ZL4work
	.comm	_ZL4work,4,4
	.type	.L.str.24,%object               @ @.str.24
.L.str.24:
	.asciz	"right"
	.size	.L.str.24, 6

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"wrong"
	.size	.L.str.25, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym _ZL4ringi
	.addrsig_sym _ZL4rung
	.addrsig_sym _ZL4work
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

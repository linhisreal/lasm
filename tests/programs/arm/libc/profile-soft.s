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
	.file	"profile.cpp"
	.globl	_Z3mixdid                       @ -- Begin function _Z3mixdid
	.p2align	2
	.type	_Z3mixdid,%function
	.code	32                              @ @_Z3mixdid
_Z3mixdid:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r10, r11, lr}
	push	{r4, r5, r6, r10, r11, lr}
	.setfp	r11, sp, #16
	add	r11, sp, #16
	mov	r4, r2
	mov	r5, r1
	mov	r6, r0
	bl	mcount
	ldr	r0, .LCPI0_0
.LPC0_0:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI0_1
	add	r0, r0, #1
.LPC0_1:
	add	r1, pc, r1
	str	r0, [r1]
	mov	r0, r4
	bl	__aeabi_i2d
	mov	r2, r0
	mov	r3, r1
	mov	r0, r6
	mov	r1, r5
	bl	__aeabi_dmul
	ldr	r2, [r11, #8]
	ldr	r3, [r11, #12]
	bl	__aeabi_dadd
	pop	{r4, r5, r6, r10, r11, pc}
	.p2align	2
@ %bb.1:
.LCPI0_0:
	.long	_ZL4work-(.LPC0_0+8)
.LCPI0_1:
	.long	_ZL4work-(.LPC0_1+8)
.Lfunc_end0:
	.size	_Z3mixdid, .Lfunc_end0-_Z3mixdid
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	_Z5inneri                       @ -- Begin function _Z5inneri
	.p2align	2
	.type	_Z5inneri,%function
	.code	32                              @ @_Z5inneri
_Z5inneri:
	.fnstart
@ %bb.0:
	.save	{r4, r10, r11, lr}
	push	{r4, r10, r11, lr}
	.setfp	r11, sp, #8
	add	r11, sp, #8
	mov	r4, r0
	bl	mcount
	cmp	r4, #1
	blt	.LBB1_3
@ %bb.1:
	ldr	r1, .LCPI1_0
	mov	r0, #0
.LPC1_0:
	add	r1, pc, r1
.LBB1_2:                                @ =>This Inner Loop Header: Depth=1
	ldr	r2, .LCPI1_1
.LPC1_1:
	ldr	r2, [pc, r2]
	add	r2, r0, r2
	add	r0, r0, #1
	cmp	r4, r0
	str	r2, [r1]
	bne	.LBB1_2
.LBB1_3:
	pop	{r4, r10, r11, pc}
	.p2align	2
@ %bb.4:
.LCPI1_0:
	.long	_ZL4work-(.LPC1_0+8)
.LCPI1_1:
	.long	_ZL4work-(.LPC1_1+8)
.Lfunc_end1:
	.size	_Z5inneri, .Lfunc_end1-_Z5inneri
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	_Z5outeri                       @ -- Begin function _Z5outeri
	.p2align	2
	.type	_Z5outeri,%function
	.code	32                              @ @_Z5outeri
_Z5outeri:
	.fnstart
@ %bb.0:
	.save	{r4, r10, r11, lr}
	push	{r4, r10, r11, lr}
	.setfp	r11, sp, #8
	add	r11, sp, #8
	mov	r4, r0
	bl	mcount
	mov	r0, r4
	bl	_Z5inneri
	mov	r0, r4
	bl	_Z5inneri
	mov	r0, r4
	bl	_Z5inneri
	ldr	r0, .LCPI2_0
.LPC2_0:
	ldr	r0, [pc, r0]
	ldr	r1, .LCPI2_1
	add	r0, r0, #1
.LPC2_1:
	add	r1, pc, r1
	str	r0, [r1]
	pop	{r4, r10, r11, pc}
	.p2align	2
@ %bb.1:
.LCPI2_0:
	.long	_ZL4work-(.LPC2_0+8)
.LCPI2_1:
	.long	_ZL4work-(.LPC2_1+8)
.Lfunc_end2:
	.size	_Z5outeri, .Lfunc_end2-_Z5outeri
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	_Z4manyPKcz                     @ -- Begin function _Z4manyPKcz
	.p2align	2
	.type	_Z4manyPKcz,%function
	.code	32                              @ @_Z4manyPKcz
_Z4manyPKcz:
	.fnstart
@ %bb.0:
	.pad	#12
	sub	sp, sp, #12
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.setfp	r11, sp, #16
	add	r11, sp, #16
	.pad	#4
	sub	sp, sp, #4
	mov	r4, r0
	add	r0, r11, #8
	stm	r0, {r1, r2, r3}
	bl	mcount
	movw	r6, #0
	add	r7, r11, #8
	mov	r5, #0
	movt	r6, #16420
	str	r7, [sp]
	b	.LBB3_3
.LBB3_1:                                @   in Loop: Header=BB3_3 Depth=1
	add	r1, r7, #4
	str	r1, [sp]
	ldr	r0, [r7]
	mov	r7, r1
.LBB3_2:                                @   in Loop: Header=BB3_3 Depth=1
	add	r5, r0, r5
	add	r4, r4, #1
.LBB3_3:                                @ =>This Inner Loop Header: Depth=1
	ldrb	r0, [r4]
	cmp	r0, #100
	beq	.LBB3_1
@ %bb.4:                                @   in Loop: Header=BB3_3 Depth=1
	cmp	r0, #0
	beq	.LBB3_6
@ %bb.5:                                @   in Loop: Header=BB3_3 Depth=1
	add	r0, r7, #7
	mov	r2, #0
	bic	r1, r0, #7
	mov	r3, r6
	mov	r7, r1
	ldr	r1, [r1, #4]
	ldr	r0, [r7], #8
	str	r7, [sp]
	bl	__aeabi_dmul
	bl	__aeabi_d2iz
	b	.LBB3_2
.LBB3_6:
	mov	r0, r5
	sub	sp, r11, #16
	pop	{r4, r5, r6, r7, r11, lr}
	add	sp, sp, #12
	bx	lr
.Lfunc_end3:
	.size	_Z4manyPKcz, .Lfunc_end3-_Z4manyPKcz
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.setfp	r11, sp, #28
	add	r11, sp, #28
	.pad	#52
	sub	sp, sp, #52
	bl	mcount
	movw	r9, #0
	movw	r1, #0
	movt	r9, #16336
	mov	r8, #0
	movt	r1, #16376
	mov	r0, #0
	mov	r2, #2
	strd	r8, r9, [sp]
	bl	_Z3mixdid
	mov	r5, r1
	ldr	r1, .LCPI4_0
	movw	r3, #13107
	movw	r2, #13107
	movt	r3, #16355
	movt	r2, #13107
.LPC4_0:
	ldr	r1, [pc, r1]
	mov	r4, r0
	strd	r2, r3, [sp, #24]
	movw	r3, #39321
	movw	r2, #39322
	mov	r0, #5
	movt	r3, #16345
	movt	r2, #39321
	str	r0, [sp, #16]
	mov	r0, #3
	str	r2, [sp, #8]
	cmp	r1, #0
	str	r3, [sp, #12]
	mov	r1, #1
	str	r0, [sp]
	ldr	r3, .LCPI4_1
	ldr	r0, .LCPI4_2
.LPC4_1:
	add	r3, pc, r3
.LPC4_2:
	add	r0, pc, r0
	moveq	r0, r3
	movw	r3, #39321
	movt	r3, #16329
	bl	_Z4manyPKcz
	str	r0, [sp]
	mov	r2, r4
	ldr	r0, .LCPI4_3
	mov	r3, r5
.LPC4_3:
	add	r0, pc, r0
	bl	printf
	movw	r9, #0
	mov	r4, #0
	movt	r9, #16352
	mov	r5, #0
	mov	r6, #0
.LBB4_1:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r6
	bl	__aeabi_i2d
	mov	r2, #2
	strd	r8, r9, [sp]
	bl	_Z3mixdid
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_dadd
	add	r6, r6, #1
	mov	r4, r0
	mov	r5, r1
	cmp	r6, #1000
	bne	.LBB4_1
@ %bb.2:
	ldr	r0, .LCPI4_4
	mov	r2, r4
	mov	r3, r5
.LPC4_4:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI4_5
	movw	r4, #10000
.LPC4_5:
	ldr	r0, [pc, r0]
	bfi	r0, r4, #1, #31
	bl	_Z5outeri
	ldr	r0, .LCPI4_6
.LPC4_6:
	ldr	r0, [pc, r0]
	bfi	r0, r4, #1, #31
	bl	_Z5outeri
	ldr	r0, .LCPI4_7
.LPC4_7:
	ldr	r0, [pc, r0]
	bfi	r0, r4, #1, #31
	bl	_Z5outeri
	ldr	r0, .LCPI4_8
.LPC4_8:
	ldr	r0, [pc, r0]
	bfi	r0, r4, #1, #31
	bl	_Z5outeri
	ldr	r0, .LCPI4_9
.LPC4_9:
	ldr	r0, [pc, r0]
	bfi	r0, r4, #1, #31
	bl	_Z5outeri
	ldr	r0, .LCPI4_10
.LPC4_10:
	ldr	r0, [pc, r0]
	bfi	r0, r4, #1, #31
	bl	_Z5outeri
	ldr	r0, .LCPI4_11
.LPC4_11:
	ldr	r0, [pc, r0]
	bfi	r0, r4, #1, #31
	bl	_Z5outeri
	ldr	r0, .LCPI4_12
.LPC4_12:
	ldr	r0, [pc, r0]
	bfi	r0, r4, #1, #31
	bl	_Z5outeri
	ldr	r0, .LCPI4_13
.LPC4_13:
	ldr	r0, [pc, r0]
	bfi	r0, r4, #1, #31
	bl	_Z5outeri
	ldr	r0, .LCPI4_14
.LPC4_14:
	ldr	r0, [pc, r0]
	bfi	r0, r4, #1, #31
	bl	_Z5outeri
	ldr	r0, .LCPI4_15
.LPC4_15:
	add	r0, pc, r0
	bl	chdir
	bl	_mcleanup
	ldr	r8, .LCPI4_16
	mov	r1, #0
	mov	r6, #0
.LPC4_16:
	add	r8, pc, r8
	mov	r0, r8
	bl	open
	ldr	r4, .LCPI4_17
	mov	r2, #131072
	mov	r7, r0
.LPC4_17:
	add	r4, pc, r4
	mov	r1, r4
	bl	read
	mov	r5, r0
	mov	r0, r7
	bl	close
	mov	r0, r8
	bl	unlink
	ldrb	r2, [r4, #4]
	mov	r1, r4
	ldr	r0, .LCPI4_18
.LPC4_18:
	add	r0, pc, r0
	bl	printf
	cmp	r5, #21
	str	r6, [sp, #48]
	str	r6, [sp, #44]
	str	r6, [sp, #40]
	str	r6, [sp, #36]
	str	r6, [sp, #32]
	blt	.LBB4_32
@ %bb.3:
	add	r9, r4, r5
	ldr	r5, .LCPI4_19
	ldr	r8, .LCPI4_20
	add	r7, r4, #20
.LPC4_19:
	add	r5, pc, r5
	add	r10, sp, #32
.LPC4_20:
	add	r8, pc, r8
	b	.LBB4_8
.LBB4_4:                                @   in Loop: Header=BB4_8 Depth=1
	mov	r1, #4
.LBB4_5:                                @   in Loop: Header=BB4_8 Depth=1
	add	r7, r7, #13
.LBB4_6:                                @   in Loop: Header=BB4_8 Depth=1
	ldr	r2, [r10, r1, lsl #2]
	add	r0, r2, r0
	str	r0, [r10, r1, lsl #2]
.LBB4_7:                                @   in Loop: Header=BB4_8 Depth=1
	cmp	r7, r9
	bhs	.LBB4_32
.LBB4_8:                                @ =>This Loop Header: Depth=1
                                        @     Child Loop BB4_12 Depth 2
	ldrb	r1, [r7]
	cmp	r1, #1
	beq	.LBB4_14
@ %bb.9:                                @   in Loop: Header=BB4_8 Depth=1
	cmp	r1, #0
	bne	.LBB4_31
@ %bb.10:                               @   in Loop: Header=BB4_8 Depth=1
	ldrb	r3, [r7, #32]
	ldr	r0, [r7, #1]
	ldr	r1, [r7, #5]
	str	r3, [sp]
	add	r3, r7, #17
	cmp	r0, r1
	ldr	r4, [r7, #9]
	ldr	r2, [r7, #13]
	mov	r1, #0
	ldr	r0, .LCPI4_21
	movwlo	r1, #1
	cmp	r2, #99
	mov	r2, #0
.LPC4_21:
	add	r0, pc, r0
	movwhi	r2, #1
	bl	printf
	add	r7, r7, #33
	cmp	r4, #0
	beq	.LBB4_7
@ %bb.11:                               @   in Loop: Header=BB4_8 Depth=1
	lsl	r0, r4, #1
	mov	r1, r7
.LBB4_12:                               @   Parent Loop BB4_8 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrh	r2, [r1], #2
	subs	r4, r4, #1
	add	r6, r2, r6
	bne	.LBB4_12
@ %bb.13:                               @   in Loop: Header=BB4_8 Depth=1
	add	r7, r7, r0
	b	.LBB4_7
.LBB4_14:                               @   in Loop: Header=BB4_8 Depth=1
	ldr	r2, [r7, #5]
	ldr	r0, [r7, #9]
	ldr	r1, .LCPI4_22
.LPC4_22:
	add	r1, pc, r1
	cmp	r2, r1
	bhs	.LBB4_17
@ %bb.15:                               @   in Loop: Header=BB4_8 Depth=1
	cmp	r2, r5
	bhs	.LBB4_20
@ %bb.16:                               @   in Loop: Header=BB4_8 Depth=1
	mvn	r1, #0
	cmp	r2, r8
	bhs	.LBB4_22
	b	.LBB4_23
.LBB4_17:                               @   in Loop: Header=BB4_8 Depth=1
	mov	r1, #0
	cmp	r2, r5
	blo	.LBB4_19
@ %bb.18:                               @   in Loop: Header=BB4_8 Depth=1
	ldr	r3, .LCPI4_24
.LPC4_24:
	add	r3, pc, r3
	cmp	r3, r5
	movlo	r1, #1
.LBB4_19:                               @   in Loop: Header=BB4_8 Depth=1
	cmp	r2, r8
	bhs	.LBB4_21
	b	.LBB4_23
.LBB4_20:                               @   in Loop: Header=BB4_8 Depth=1
	mov	r1, #1
	cmp	r2, r8
	blo	.LBB4_23
.LBB4_21:                               @   in Loop: Header=BB4_8 Depth=1
	ldr	r3, .LCPI4_25
.LPC4_25:
	add	r3, pc, r3
	ldr	r3, [r3, r1, lsl #2]
	cmp	r3, r8
	bhs	.LBB4_23
.LBB4_22:                               @   in Loop: Header=BB4_8 Depth=1
	ldr	r3, .LCPI4_23
	mov	r1, #2
.LPC4_23:
	add	r3, pc, r3
	cmp	r2, r3
	bhs	.LBB4_25
	b	.LBB4_27
.LBB4_23:                               @   in Loop: Header=BB4_8 Depth=1
	ldr	r3, .LCPI4_26
.LPC4_26:
	add	r3, pc, r3
	cmp	r2, r3
	blo	.LBB4_27
@ %bb.24:                               @   in Loop: Header=BB4_8 Depth=1
	cmp	r1, #0
	bmi	.LBB4_26
.LBB4_25:                               @   in Loop: Header=BB4_8 Depth=1
	ldr	r3, .LCPI4_27
.LPC4_27:
	add	r3, pc, r3
	ldr	r3, [r3, r1, lsl #2]
	ldr	r4, .LCPI4_28
.LPC4_28:
	add	r4, pc, r4
	cmp	r3, r4
	movlo	r1, #3
	b	.LBB4_27
.LBB4_26:                               @   in Loop: Header=BB4_8 Depth=1
	mov	r1, #3
.LBB4_27:                               @   in Loop: Header=BB4_8 Depth=1
	ldr	r3, .LCPI4_29
.LPC4_29:
	add	r3, pc, r3
	cmp	r2, r3
	bhs	.LBB4_29
@ %bb.28:                               @   in Loop: Header=BB4_8 Depth=1
	add	r7, r7, #13
	cmp	r1, #0
	bpl	.LBB4_6
	b	.LBB4_7
.LBB4_29:                               @   in Loop: Header=BB4_8 Depth=1
	cmp	r1, #0
	bmi	.LBB4_4
@ %bb.30:                               @   in Loop: Header=BB4_8 Depth=1
	ldr	r2, .LCPI4_30
.LPC4_30:
	add	r2, pc, r2
	ldr	r2, [r2, r1, lsl #2]
	cmp	r2, r3
	movlo	r1, #4
	b	.LBB4_5
.LBB4_31:
	ldr	r0, .LCPI4_31
.LPC4_31:
	add	r0, pc, r0
	bl	printf
.LBB4_32:
	movw	r0, #10000
	cmp	r6, r0
	ldr	r0, .LCPI4_32
	mov	r1, #0
	movwlo	r1, #1
.LPC4_32:
	add	r0, pc, r0
	bl	printf
	ldr	r2, [sp, #32]
	ldr	r4, .LCPI4_33
	ldr	r1, .LCPI4_34
.LPC4_33:
	add	r4, pc, r4
.LPC4_34:
	add	r1, pc, r1
	mov	r0, r4
	bl	printf
	ldr	r2, [sp, #36]
	mov	r0, r4
	ldr	r1, .LCPI4_35
.LPC4_35:
	add	r1, pc, r1
	bl	printf
	ldr	r2, [sp, #40]
	mov	r0, r4
	ldr	r1, .LCPI4_36
.LPC4_36:
	add	r1, pc, r1
	bl	printf
	ldr	r2, [sp, #44]
	mov	r0, r4
	ldr	r1, .LCPI4_37
.LPC4_37:
	add	r1, pc, r1
	bl	printf
	mov	r0, #0
	sub	sp, r11, #28
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.33:
.LCPI4_0:
	.long	_ZL4work-(.LPC4_0+8)
.LCPI4_1:
	.long	.L.str.2-(.LPC4_1+8)
.LCPI4_2:
	.long	.L.str.1-(.LPC4_2+8)
.LCPI4_3:
	.long	.L.str-(.LPC4_3+8)
.LCPI4_4:
	.long	.L.str.3-(.LPC4_4+8)
.LCPI4_5:
	.long	_ZL4work-(.LPC4_5+8)
.LCPI4_6:
	.long	_ZL4work-(.LPC4_6+8)
.LCPI4_7:
	.long	_ZL4work-(.LPC4_7+8)
.LCPI4_8:
	.long	_ZL4work-(.LPC4_8+8)
.LCPI4_9:
	.long	_ZL4work-(.LPC4_9+8)
.LCPI4_10:
	.long	_ZL4work-(.LPC4_10+8)
.LCPI4_11:
	.long	_ZL4work-(.LPC4_11+8)
.LCPI4_12:
	.long	_ZL4work-(.LPC4_12+8)
.LCPI4_13:
	.long	_ZL4work-(.LPC4_13+8)
.LCPI4_14:
	.long	_ZL4work-(.LPC4_14+8)
.LCPI4_15:
	.long	.L.str.4-(.LPC4_15+8)
.LCPI4_16:
	.long	.L.str.5-(.LPC4_16+8)
.LCPI4_17:
	.long	_ZZ4mainE3all-(.LPC4_17+8)
.LCPI4_18:
	.long	.L.str.6-(.LPC4_18+8)
.LCPI4_19:
	.long	_Z5inneri-(.LPC4_19+8)
.LCPI4_20:
	.long	_Z5outeri-(.LPC4_20+8)
.LCPI4_21:
	.long	.L.str.11-(.LPC4_21+8)
.LCPI4_22:
	.long	_Z3mixdid-(.LPC4_22+8)
.LCPI4_23:
	.long	_Z4manyPKcz-(.LPC4_23+8)
.LCPI4_24:
	.long	_Z3mixdid-(.LPC4_24+8)
.LCPI4_25:
	.long	.L__const.main.starts-(.LPC4_25+8)
.LCPI4_26:
	.long	_Z4manyPKcz-(.LPC4_26+8)
.LCPI4_27:
	.long	.L__const.main.starts-(.LPC4_27+8)
.LCPI4_28:
	.long	_Z4manyPKcz-(.LPC4_28+8)
.LCPI4_29:
	.long	main-(.LPC4_29+8)
.LCPI4_30:
	.long	.L__const.main.starts-(.LPC4_30+8)
.LCPI4_31:
	.long	.L.str.12-(.LPC4_31+8)
.LCPI4_32:
	.long	.L.str.13-(.LPC4_32+8)
.LCPI4_33:
	.long	.L.str.14-(.LPC4_33+8)
.LCPI4_34:
	.long	.L.str.7-(.LPC4_34+8)
.LCPI4_35:
	.long	.L.str.8-(.LPC4_35+8)
.LCPI4_36:
	.long	.L.str.9-(.LPC4_36+8)
.LCPI4_37:
	.long	.L.str.10-(.LPC4_37+8)
.Lfunc_end4:
	.size	main, .Lfunc_end4-main
	.fnend
                                        @ -- End function
	.type	_ZL4work,%object                @ @_ZL4work
	.data
	.p2align	2, 0x0
_ZL4work:
	.long	1                               @ 0x1
	.size	_ZL4work, 4

	.type	.L.str,%object                  @ @.str
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str:
	.asciz	"%g %d\n"
	.size	.L.str, 7

	.type	.L.str.1,%object                @ @.str.1
.L.str.1:
	.asciz	"dfdfdf"
	.size	.L.str.1, 7

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"d"
	.size	.L.str.2, 2

	.type	.L.str.3,%object                @ @.str.3
.L.str.3:
	.asciz	"%g\n"
	.size	.L.str.3, 4

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"/tmp"
	.size	.L.str.4, 5

	.type	_ZZ4mainE3all,%object           @ @_ZZ4mainE3all
	.local	_ZZ4mainE3all
	.comm	_ZZ4mainE3all,131072,1
	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"gmon.out"
	.size	.L.str.5, 9

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"%.4s %d\n"
	.size	.L.str.6, 9

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"mix"
	.size	.L.str.7, 4

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"inner"
	.size	.L.str.8, 6

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"outer"
	.size	.L.str.9, 6

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"many"
	.size	.L.str.10, 5

	.type	.L__const.main.starts,%object   @ @__const.main.starts
	.section	.data.rel.ro,"aw",%progbits
	.p2align	2, 0x0
.L__const.main.starts:
	.long	_Z3mixdid
	.long	_Z5inneri
	.long	_Z5outeri
	.long	_Z4manyPKcz
	.long	main
	.size	.L__const.main.starts, 20

	.type	.L.str.11,%object               @ @.str.11
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.11:
	.asciz	"times: %d %d %.7s %c\n"
	.size	.L.str.11, 22

	.type	.L.str.12,%object               @ @.str.12
.L.str.12:
	.asciz	"bad record %d\n"
	.size	.L.str.12, 15

	.type	.L.str.13,%object               @ @.str.13
.L.str.13:
	.asciz	"ticks: %d\n"
	.size	.L.str.13, 11

	.type	.L.str.14,%object               @ @.str.14
.L.str.14:
	.asciz	"%s: %u\n"
	.size	.L.str.14, 8

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym _Z3mixdid
	.addrsig_sym _Z5inneri
	.addrsig_sym _Z5outeri
	.addrsig_sym _Z4manyPKcz
	.addrsig_sym main
	.addrsig_sym mcount
	.addrsig_sym _ZL4work
	.addrsig_sym _ZZ4mainE3all
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals

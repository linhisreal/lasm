# exit: 3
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
	.file	"stdlib.c"
	.globl	main                            @ -- Begin function main
	.p2align	2
	.type	main,%function
	.code	32                              @ @main
main:
	.fnstart
@ %bb.0:
	.save	{r4, r5}
	push	{r4, r5}
	.pad	#528
	sub	sp, sp, #528
	movw	r0, #11375
	add	r5, sp, #464
	movt	r0, #32
	str	r0, [sp, #468]
	movw	r0, #25928
	movt	r0, #27756
	str	r0, [sp, #464]
	mov	r0, r5
	bl	strlen
	movw	r1, #28503
	mov	r2, #1
	movt	r1, #27762
	str	r1, [r5, r0]
	add	r0, r5, r0
	mov	r1, #100
	strh	r1, [r0, #4]
	mov	r0, r5
	ldr	r1, .LCPI0_0
.LPC0_0:
	add	r1, pc, r1
	bl	strncat
	movw	r0, #25185
	add	lr, sp, #256
	movt	r0, #99
	mov	r4, #0
	str	r0, [sp, #400]
	mov	r0, r5
	strh	r4, [lr, #152]
	str	r4, [sp, #404]
	bl	strlen
	str	r4, [sp]
	mov	r2, r0
	ldr	r0, .LCPI0_1
	add	r8, sp, #400
	mov	r1, r5
.LPC0_1:
	add	r0, pc, r0
	mov	r3, r8
	bl	printf
	ldr	r0, .LCPI0_2
	ldr	r1, .LCPI0_3
.LPC0_2:
	add	r0, pc, r0
.LPC0_3:
	add	r1, pc, r1
	bl	strcasecmp
	mov	r1, r0
	str	r4, [sp]
	str	r1, [sp, #4]
	mov	r1, #1
	ldr	r0, .LCPI0_4
	mov	r2, #1
	mov	r3, #0
.LPC0_4:
	add	r0, pc, r0
	bl	printf
	mov	r0, r5
	mov	r1, #111
	bl	strchr
	mov	r6, r0
	mov	r0, r5
	mov	r1, #111
	bl	strrchr
	ldr	r1, .LCPI0_5
	mov	r7, r0
	mov	r0, r5
.LPC0_5:
	add	r1, pc, r1
	bl	strstr
	ldr	r1, .LCPI0_6
	mov	r4, r0
	mov	r0, r5
.LPC0_6:
	add	r1, pc, r1
	bl	strpbrk
	mov	r10, r0
	mov	r0, r5
	mov	r1, #113
	bl	strchr
	clz	r0, r0
	mov	r1, r6
	mov	r2, r7
	mov	r3, r4
	lsr	r11, r0, #5
	strd	r10, r11, [sp]
	ldr	r0, .LCPI0_7
.LPC0_7:
	add	r0, pc, r0
	bl	printf
	mov	r0, r5
	mov	r1, #44
	mov	r2, #20
	bl	memchr
	sub	r3, r0, r5
	ldr	r0, .LCPI0_8
	mov	r1, #4
	mov	r2, #4
.LPC0_8:
	add	r0, pc, r0
	bl	printf
	ldr	r1, .LCPI0_9
	mov	r0, r5
.LPC0_9:
	add	r1, pc, r1
	bl	strtok
	cmp	r0, #0
	beq	.LBB0_3
@ %bb.1:
	ldr	r5, .LCPI0_10
	mov	r1, r0
	ldr	r6, .LCPI0_11
.LPC0_10:
	add	r5, pc, r5
.LPC0_11:
	add	r6, pc, r6
.LBB0_2:                                @ =>This Inner Loop Header: Depth=1
	mov	r0, r5
	bl	printf
	mov	r0, #0
	mov	r1, r6
	bl	strtok
	mov	r1, r0
	cmp	r0, #0
	bne	.LBB0_2
.LBB0_3:
	mov	r0, #10
	bl	putchar
	ldr	r0, .LCPI0_12
	mov	r1, r8
	mov	r4, #77
.LPC0_12:
	add	r0, pc, r0
	ldm	r0!, {r2, r3, r6, r7}
	stm	r1!, {r2, r3, r6, r7}
	ldrb	r0, [r0]
	strb	r0, [r1]
	orr	r0, r8, #1
	b	.LBB0_6
.LBB0_4:                                @   in Loop: Header=BB0_6 Depth=1
	bl	toupper
.LBB0_5:                                @   in Loop: Header=BB0_6 Depth=1
	ldrb	r4, [r5]
	strb	r0, [r5, #-1]
	add	r0, r5, #1
	cmp	r4, #0
	beq	.LBB0_11
.LBB0_6:                                @ =>This Inner Loop Header: Depth=1
	mov	r5, r0
	mov	r0, r4
	bl	isalpha
	cmp	r0, #0
	beq	.LBB0_9
@ %bb.7:                                @   in Loop: Header=BB0_6 Depth=1
	mov	r0, r4
	tst	r4, #32
	bne	.LBB0_4
@ %bb.8:                                @   in Loop: Header=BB0_6 Depth=1
	bl	tolower
	b	.LBB0_5
.LBB0_9:                                @   in Loop: Header=BB0_6 Depth=1
	sub	r1, r4, #48
	mov	r0, #35
	cmp	r1, #10
	blo	.LBB0_5
@ %bb.10:                               @   in Loop: Header=BB0_6 Depth=1
	mov	r0, r4
	bl	ispunct
	cmp	r0, #0
	movne	r4, #95
	mov	r0, r4
	b	.LBB0_5
.LBB0_11:
	add	r0, sp, #400
	bl	puts
	ldr	r0, .LCPI0_13
	add	r1, sp, #396
	mov	r2, #0
	mov	r5, #0
.LPC0_13:
	add	r0, pc, r0
	bl	strtol
	mov	r4, r0
	ldr	r0, .LCPI0_14
	mov	r1, #0
	mov	r2, #10
.LPC0_14:
	add	r0, pc, r0
	bl	strtoll
	movw	r2, #1295
	stm	sp, {r0, r1, r2, r5}
	movw	r3, #10240
	ldr	r0, .LCPI0_15
	movt	r3, #61035
	mov	r1, r4
	movw	r2, #511
.LPC0_15:
	add	r0, pc, r0
	bl	printf
	ldr	r4, [sp, #396]
	ldr	r0, .LCPI0_16
.LPC0_16:
	add	r0, pc, r0
	bl	atoi
	mov	r2, r0
	ldr	r0, .LCPI0_17
	mov	r1, r4
.LPC0_17:
	add	r0, pc, r0
	bl	printf
	mov	r0, #7
	bl	srand
	movw	r6, #19923
	add	r4, sp, #156
	movt	r6, #4194
	mov	r7, #500
.LBB0_12:                               @ =>This Inner Loop Header: Depth=1
	bl	rand
	smmul	r1, r0, r6
	asr	r2, r1, #5
	add	r1, r2, r1, lsr #31
	mls	r0, r1, r7, r0
	str	r0, [r4, -r5, lsl #2]
	sub	r5, r5, #1
	cmn	r5, #60
	bne	.LBB0_12
@ %bb.13:
	ldr	r8, .LCPI0_18
	mov	r0, r4
	mov	r1, #60
	mov	r2, #4
.LPC0_18:
	add	r8, pc, r8
	mov	r3, r8
	bl	qsort
	ldr	r6, .LCPI0_19
	movw	r5, #52429
	movw	r10, #52428
	mov	r7, #0
.LPC0_19:
	add	r6, pc, r6
	mvn	r9, #18
	movt	r5, #52428
	movt	r10, #3276
.LBB0_14:                               @ =>This Inner Loop Header: Depth=1
	uxtab	r0, r9, r7
	ldr	r1, [r4, r7, lsl #2]
	mov	r2, #32
	mul	r0, r0, r5
	ror	r0, r0, #2
	cmp	r0, r10
	movwlo	r2, #10
	mov	r0, r6
	bl	printf
	add	r7, r7, #1
	cmp	r7, #60
	bne	.LBB0_14
@ %bb.15:
	ldr	r0, [sp, #288]
	add	r1, sp, #156
	str	r0, [sp, #152]
	add	r0, sp, #152
	mov	r2, #60
	mov	r3, #4
	str	r8, [sp]
	bl	bsearch
	cmp	r0, #0
	mov	r1, #0
	beq	.LBB0_17
@ %bb.16:
	ldr	r2, [sp, #152]
	movw	r1, #26215
	ldr	r0, [r0]
	movt	r1, #26214
	smmul	r2, r2, r1
	smmul	r0, r0, r1
	asr	r3, r2, #2
	add	r2, r3, r2, lsr #31
	asr	r1, r0, #2
	add	r0, r1, r0, lsr #31
	sub	r0, r0, r2
	clz	r0, r0
	lsr	r1, r0, #5
.LBB0_17:
	ldr	r0, .LCPI0_20
.LPC0_20:
	add	r0, pc, r0
	bl	printf
	add	r0, sp, #88
	mov	r1, #0
	mov	r2, #64
	bl	memset
	add	r9, sp, #24
	mov	r1, #0
	mov	r2, #64
	mov	r0, r9
	bl	memset
	mov	r7, #0
	mov	r8, #0
	b	.LBB0_20
.LBB0_18:                               @   in Loop: Header=BB0_20 Depth=1
	mov	r1, r7
	mov	r2, r4
	bl	memset
	str	r4, [r9, r11, lsl #2]
.LBB0_19:                               @   in Loop: Header=BB0_20 Depth=1
	movw	r5, #52429
	add	r7, r7, #1
	add	r8, r10, r8
	cmp	r7, #600
	movt	r5, #52428
	beq	.LBB0_34
.LBB0_20:                               @ =>This Loop Header: Depth=1
                                        @     Child Loop BB0_27 Depth 2
                                        @     Child Loop BB0_33 Depth 2
	bl	rand
	asr	r1, r0, #31
	uxth	r6, r7
	add	r1, r0, r1, lsr #28
	mov	r4, #200
	bic	r1, r1, #15
	sub	r11, r0, r1
	mul	r0, r6, r5
	movw	r1, #39322
	movt	r1, #6553
	ror	r0, r0, #1
	cmp	r0, r1
	movwlo	r4, #5000
	bl	rand
	mov	r1, r4
	bl	__aeabi_idivmod
	add	r0, sp, #88
	add	r4, r1, #1
	ldr	r5, [r0, r11, lsl #2]
	cmp	r5, #0
	beq	.LBB0_23
@ %bb.21:                               @   in Loop: Header=BB0_20 Depth=1
	bl	rand
	tst	r0, #1
	bne	.LBB0_25
@ %bb.22:                               @   in Loop: Header=BB0_20 Depth=1
	mov	r0, r5
	mov	r1, r4
	bl	realloc
	add	r1, sp, #88
	str	r0, [r1, r11, lsl #2]
	ldr	r1, [r9, r11, lsl #2]
	cmp	r4, r1
	movlo	r1, r4
	str	r1, [r9, r11, lsl #2]
	b	.LBB0_31
.LBB0_23:                               @   in Loop: Header=BB0_20 Depth=1
	movw	r0, #43691
	movw	r1, #21846
	movt	r0, #43690
	movt	r1, #21845
	mul	r0, r6, r0
	cmp	r0, r1
	blo	.LBB0_29
@ %bb.24:                               @   in Loop: Header=BB0_20 Depth=1
	mov	r0, r4
	bl	malloc
	mov	r1, #0
	b	.LBB0_30
.LBB0_25:                               @   in Loop: Header=BB0_20 Depth=1
	ldr	r0, [r9, r11, lsl #2]
	mov	r10, #0
	cmp	r0, #0
	beq	.LBB0_28
@ %bb.26:                               @   in Loop: Header=BB0_20 Depth=1
	mov	r1, r5
.LBB0_27:                               @   Parent Loop BB0_20 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrb	r2, [r1], #1
	rsb	r3, r10, r10, lsl #5
	subs	r0, r0, #1
	add	r10, r3, r2
	bne	.LBB0_27
.LBB0_28:                               @   in Loop: Header=BB0_20 Depth=1
	mov	r0, r5
	bl	free
	add	r1, sp, #88
	mov	r0, #0
	str	r0, [r1, r11, lsl #2]
	b	.LBB0_19
.LBB0_29:                               @   in Loop: Header=BB0_20 Depth=1
	mov	r0, r4
	mov	r1, #1
	bl	calloc
	mov	r1, r4
.LBB0_30:                               @   in Loop: Header=BB0_20 Depth=1
	add	r2, sp, #88
	str	r1, [r9, r11, lsl #2]
	str	r0, [r2, r11, lsl #2]
.LBB0_31:                               @   in Loop: Header=BB0_20 Depth=1
	mov	r10, #0
	cmp	r1, #0
	beq	.LBB0_18
@ %bb.32:                               @   in Loop: Header=BB0_20 Depth=1
	mov	r2, r0
.LBB0_33:                               @   Parent Loop BB0_20 Depth=1
                                        @ =>  This Inner Loop Header: Depth=2
	ldrb	r3, [r2], #1
	rsb	r6, r10, r10, lsl #5
	subs	r1, r1, #1
	add	r10, r6, r3
	bne	.LBB0_33
	b	.LBB0_18
.LBB0_34:
	ldr	r0, .LCPI0_21
	mov	r1, r8
.LPC0_21:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_22
.LPC0_22:
	add	r0, pc, r0
	bl	strdup
	mov	r2, r0
	ldr	r0, .LCPI0_23
	mov	r1, #0
.LPC0_23:
	add	r0, pc, r0
	bl	printf
	ldr	r0, .LCPI0_24
.LPC0_24:
	add	r0, pc, r0
	bl	atexit
	ldr	r0, .LCPI0_25
.LPC0_25:
	add	r0, pc, r0
	bl	atexit
	mov	r0, #3
	bl	exit
	.p2align	2
@ %bb.35:
.LCPI0_0:
	.long	.L.str.2-(.LPC0_0+8)
.LCPI0_1:
	.long	.L.str.4-(.LPC0_1+8)
.LCPI0_2:
	.long	.L.str.6-(.LPC0_2+8)
.LCPI0_3:
	.long	.L.str.7-(.LPC0_3+8)
.LCPI0_4:
	.long	.L.str.5-(.LPC0_4+8)
.LCPI0_5:
	.long	.L.str.9-(.LPC0_5+8)
.LCPI0_6:
	.long	.L.str.10-(.LPC0_6+8)
.LCPI0_7:
	.long	.L.str.8-(.LPC0_7+8)
.LCPI0_8:
	.long	.L.str.11-(.LPC0_8+8)
.LCPI0_9:
	.long	.L.str.15-(.LPC0_9+8)
.LCPI0_10:
	.long	.L.str.16-(.LPC0_10+8)
.LCPI0_11:
	.long	.L.str.15-(.LPC0_11+8)
.LCPI0_12:
	.long	.L.str.18-(.LPC0_12+8)
.LCPI0_13:
	.long	.L.str.20-(.LPC0_13+8)
.LCPI0_14:
	.long	.L.str.23-(.LPC0_14+8)
.LCPI0_15:
	.long	.L.str.19-(.LPC0_15+8)
.LCPI0_16:
	.long	.L.str.26-(.LPC0_16+8)
.LCPI0_17:
	.long	.L.str.25-(.LPC0_17+8)
.LCPI0_18:
	.long	by_value-(.LPC0_18+8)
.LCPI0_19:
	.long	.L.str.27-(.LPC0_19+8)
.LCPI0_20:
	.long	.L.str.28-(.LPC0_20+8)
.LCPI0_21:
	.long	.L.str.29-(.LPC0_21+8)
.LCPI0_22:
	.long	.L.str.30-(.LPC0_22+8)
.LCPI0_23:
	.long	.L.str.31-(.LPC0_23+8)
.LCPI0_24:
	.long	bye-(.LPC0_24+8)
.LCPI0_25:
	.long	first-(.LPC0_25+8)
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function by_value
	.type	by_value,%function
	.code	32                              @ @by_value
by_value:
	.fnstart
@ %bb.0:
	ldr	r0, [r0]
	movw	r2, #26215
	movt	r2, #26214
	ldr	r1, [r1]
	smmul	r0, r0, r2
	asr	r2, r0, #2
	add	r0, r2, r0, lsr #31
	movw	r2, #39321
	movt	r2, #39321
	smmul	r1, r1, r2
	asr	r2, r1, #2
	add	r1, r2, r1, lsr #31
	add	r0, r1, r0
	bx	lr
.Lfunc_end1:
	.size	by_value, .Lfunc_end1-by_value
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function bye
	.type	bye,%function
	.code	32                              @ @bye
bye:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI2_0
.LPC2_0:
	add	r0, pc, r0
	b	puts
	.p2align	2
@ %bb.1:
.LCPI2_0:
	.long	.L.str.32-(.LPC2_0+8)
.Lfunc_end2:
	.size	bye, .Lfunc_end2-bye
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function first
	.type	first,%function
	.code	32                              @ @first
first:
	.fnstart
@ %bb.0:
	ldr	r0, .LCPI3_0
.LPC3_0:
	add	r0, pc, r0
	b	puts
	.p2align	2
@ %bb.1:
.LCPI3_0:
	.long	.L.str.33-(.LPC3_0+8)
.Lfunc_end3:
	.size	first, .Lfunc_end3-first
	.cantunwind
	.fnend
                                        @ -- End function
	.type	.L.str.1,%object                @ @.str.1
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.1:
	.asciz	"World"
	.size	.L.str.1, 6

	.type	.L.str.2,%object                @ @.str.2
.L.str.2:
	.asciz	"!!!"
	.size	.L.str.2, 4

	.type	.L.str.4,%object                @ @.str.4
.L.str.4:
	.asciz	"%s %d %s %d\n"
	.size	.L.str.4, 13

	.type	.L.str.5,%object                @ @.str.5
.L.str.5:
	.asciz	"%d %d %d %d %d\n"
	.size	.L.str.5, 16

	.type	.L.str.6,%object                @ @.str.6
.L.str.6:
	.asciz	"HeLLo"
	.size	.L.str.6, 6

	.type	.L.str.7,%object                @ @.str.7
.L.str.7:
	.asciz	"hEllO"
	.size	.L.str.7, 6

	.type	.L.str.8,%object                @ @.str.8
.L.str.8:
	.asciz	"%s|%s|%s|%s|%d\n"
	.size	.L.str.8, 16

	.type	.L.str.9,%object                @ @.str.9
.L.str.9:
	.asciz	"Wor"
	.size	.L.str.9, 4

	.type	.L.str.10,%object               @ @.str.10
.L.str.10:
	.asciz	"xyzW"
	.size	.L.str.10, 5

	.type	.L.str.11,%object               @ @.str.11
.L.str.11:
	.asciz	"%d %d %d\n"
	.size	.L.str.11, 10

	.type	.L.str.15,%object               @ @.str.15
.L.str.15:
	.asciz	" ,!"
	.size	.L.str.15, 4

	.type	.L.str.16,%object               @ @.str.16
.L.str.16:
	.asciz	"[%s]"
	.size	.L.str.16, 5

	.type	.L.str.18,%object               @ @.str.18
	.section	.rodata.str1.8,"aMS",%progbits,1
	.p2align	3, 0x0
.L.str.18:
	.asciz	"MiXed 123, case."
	.size	.L.str.18, 17

	.type	.L.str.19,%object               @ @.str.19
	.section	.rodata.str1.1,"aMS",%progbits,1
.L.str.19:
	.asciz	"%ld %ld %lu %lld %llu\n"
	.size	.L.str.19, 23

	.type	.L.str.20,%object               @ @.str.20
.L.str.20:
	.asciz	" -0x1fz"
	.size	.L.str.20, 8

	.type	.L.str.23,%object               @ @.str.23
.L.str.23:
	.asciz	"-9223372036854775809"
	.size	.L.str.23, 21

	.type	.L.str.25,%object               @ @.str.25
.L.str.25:
	.asciz	"%s %d\n"
	.size	.L.str.25, 7

	.type	.L.str.26,%object               @ @.str.26
.L.str.26:
	.asciz	"42 is it"
	.size	.L.str.26, 9

	.type	.L.str.27,%object               @ @.str.27
.L.str.27:
	.asciz	"%d%c"
	.size	.L.str.27, 5

	.type	.L.str.28,%object               @ @.str.28
.L.str.28:
	.asciz	"%d\n"
	.size	.L.str.28, 4

	.type	.L.str.29,%object               @ @.str.29
.L.str.29:
	.asciz	"%u\n"
	.size	.L.str.29, 4

	.type	.L.str.30,%object               @ @.str.30
.L.str.30:
	.asciz	"copied"
	.size	.L.str.30, 7

	.type	.L.str.31,%object               @ @.str.31
.L.str.31:
	.asciz	"%d %s\n"
	.size	.L.str.31, 7

	.type	.L.str.32,%object               @ @.str.32
.L.str.32:
	.asciz	"bye"
	.size	.L.str.32, 4

	.type	.L.str.33,%object               @ @.str.33
.L.str.33:
	.asciz	"first"
	.size	.L.str.33, 6

	.type	.Lstr,%object                   @ @str
	.section	.rodata,"a",%progbits
	.p2align	3, 0x0
.Lstr:
	.asciz	"abc\000\000\000\000\000\000\000"
	.size	.Lstr, 11

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.addrsig_sym by_value
	.addrsig_sym bye
	.addrsig_sym first
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
